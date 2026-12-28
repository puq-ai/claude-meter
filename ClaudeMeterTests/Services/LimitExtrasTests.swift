//
//  LimitExtrasTests.swift
//  ClaudeMeterTests
//
//  Copyright (c) 2026 puq.ai. All rights reserved.
//  Licensed under the MIT License. See LICENSE file.
//

import XCTest
@testable import ClaudeMeter

private func date(_ iso8601: String) -> Date {
    ISO8601DateFormatter().date(from: iso8601)!
}

private let holidayText = "Up to 2x usage until Jan 3, 4pm PT · Terms apply: clau.de/2x-terms"

// MARK: - Claude Code's State File

final class LimitExtrasReaderTests: XCTestCase {
    private var fileURL: URL!
    private var suiteName: String!
    private var defaults: UserDefaults!
    private var reader: LimitExtrasReader!

    override func setUp() {
        super.setUp()
        fileURL = FileManager.default.temporaryDirectory.appendingPathComponent("\(UUID().uuidString).json")
        suiteName = "LimitExtrasReaderTests-\(UUID().uuidString)"
        defaults = UserDefaults(suiteName: suiteName)
        reader = LimitExtrasReader(fileURL: fileURL, defaults: defaults)
    }

    override func tearDown() {
        defaults.removePersistentDomain(forName: suiteName)
        try? FileManager.default.removeItem(at: fileURL)
        super.tearDown()
    }

    /// Trimmed from a real `~/.claude.json`, 2026-12-25: the holiday reset has been spent, the
    /// Fable one has not. The CLI repeats a notice for every limit it prints it under.
    private static let account = #""oauthAccount": { "accountUuid": "account-1", "organizationUuid": "org-1" }"#
    private static let usage = """
    "cachedUsageUtilization": {
        "accountUuid": "account-1",
        "fetchedAtMs": 1798182187313,
        "utilization": {
            "five_hour": { "utilization": 3, "resets_at": "2026-12-25T11:40:00+00:00" },
            "cedar_ember": {
                "eligible": true,
                "grants": [
                    { "id": "full-reset-2612", "label": "One full limit reset (December 2026)",
                      "resets_total": 1, "resets_left": 0,
                      "starts_at": "2026-12-21T19:00:00+00:00", "ends_at": "2026-12-25T07:59:00+00:00",
                      "clears": ["five_hour", "seven_day", "seven_day_overage_included"],
                      "usable_now": false, "use_requires_limit": false, "type": "full" },
                    { "id": "launch-2610-fable", "label": "New model launch: one Fable reset",
                      "resets_total": 1, "resets_left": 1,
                      "starts_at": "2026-11-09T18:00:00+00:00", "ends_at": "2027-03-09T07:59:00+00:00",
                      "clears": ["five_hour", "seven_day_overage_included"],
                      "usable_now": true, "use_requires_limit": false, "type": "full" }
                ]
            }
        }
    }
    """
    private static let flags = """
    "cachedFeatureFlagsAt": 1798439341331,
    "cachedFeatureFlags": {
        "tengu_unrelated": { "enabled": true },
        "tengu_rate_limit_promo_notices": [
            { "bar": "five_hour", "text": "\(holidayText)", "variant": "suggestion" },
            { "bar": "seven_day", "text": "\(holidayText)", "variant": "suggestion" }
        ]
    }
    """

    private static func laterUsage(resets: String) -> String {
        #""cachedUsageUtilization": { "accountUuid": "account-1", "fetchedAtMs": 1798472140332, "utilization": { "cedar_ember": \#(resets) } }"#
    }

    private func read(_ parts: String...) async throws -> LimitExtras {
        try Data("{ \(parts.joined(separator: ",\n")) }".utf8).write(to: fileURL)
        return await reader.read()
    }

    func testRead_FindsUnspentResetsAndNotices() async throws {
        let extras = try await read(Self.account, Self.usage, Self.flags).current(at: date("2026-12-28T14:00:00Z"))

        XCTAssertEqual(extras.organizationId, "org-1")
        XCTAssertEqual(extras.resets.map(\.id), ["launch-2610-fable"])
        XCTAssertEqual(extras.resets.first?.title, "1 Fable reset")
        XCTAssertEqual(extras.resets.first?.refills, "5-hour limit and this week's Fable usage")
        XCTAssertEqual(try XCTUnwrap(extras.resetsCheckedAt).timeIntervalSince1970, 1_798_182_187.313, accuracy: 0.001)
        XCTAssertEqual(extras.notices.map(\.endsAt), [date("2027-01-04T00:00:00Z")])
    }

    func testRead_FollowsTheFile() async throws {
        let withoutClaudeCode = await reader.read()
        XCTAssertTrue(withoutClaudeCode.isEmpty)

        let announced = try await read(Self.account, Self.flags)
        XCTAssertEqual(announced.notices.count, 1)

        let withdrawn = try await read(Self.account, #""cachedFeatureFlagsAt": 1799200000000, "cachedFeatureFlags": {}"#)
        XCTAssertTrue(withdrawn.isEmpty)
    }

    /// `claude -p "/usage"` replaces the stored response with one that never asked about resets.
    /// Unlike an answer that lists none, that doesn't mean there are none left.
    func testRead_ResponseThatDidNotAskAboutResets_KeepsTheLastAnswer() async throws {
        let asked = try await read(Self.account, Self.usage)
        XCTAssertEqual(asked.resets.count, 2)

        // As after a relaunch of the app
        reader = LimitExtrasReader(fileURL: fileURL, defaults: defaults)
        let notAsked = try await read(Self.account, Self.laterUsage(resets: "null"))
        XCTAssertEqual(notAsked.resets, asked.resets)
        XCTAssertEqual(notAsked.resetsCheckedAt, asked.resetsCheckedAt)

        let noneLeft = try await read(Self.account, Self.laterUsage(resets: #"{ "eligible": true, "grants": [] }"#))
        XCTAssertTrue(noneLeft.resets.isEmpty)
    }

    /// After `claude auth login` the stored response, and the last answer, are the previous
    /// account's.
    func testRead_IgnoresResetsOfAnotherAccount() async throws {
        _ = try await read(Self.account, Self.usage)
        let extras = try await read(#""oauthAccount": { "accountUuid": "account-2", "organizationUuid": "org-2" }"#, Self.usage)

        XCTAssertTrue(extras.resets.isEmpty)
        XCTAssertNil(extras.resetsCheckedAt)
    }

    func testRead_UnexpectedShapeInOnePart_KeepsTheOther() async throws {
        let withoutResets = try await read(Self.account, #""cachedUsageUtilization": "moved""#, Self.flags)
        XCTAssertTrue(withoutResets.resets.isEmpty)
        XCTAssertEqual(withoutResets.notices.count, 1)

        let withoutNotices = try await read(Self.account, Self.usage, #""cachedFeatureFlags": [1, 2]"#)
        XCTAssertEqual(withoutNotices.resets.count, 2)
        XCTAssertTrue(withoutNotices.notices.isEmpty)
    }
}

// MARK: - Resets

final class ResetGrantTests: XCTestCase {
    private func grant(id: String, left: Int, endsAt: String, clears: [String]) -> ResetGrant {
        ResetGrant(
            id: id, resetsLeft: left,
            startsAt: date("2026-11-09T18:00:00Z"), endsAt: date(endsAt),
            clears: clears, useRequiresLimit: false
        )
    }

    func testCurrent_PutsTheSoonestToExpireFirstAndDropsItOnExpiry() {
        let extras = LimitExtras(resets: [
            grant(id: "fable", left: 2, endsAt: "2027-03-09T07:59:00Z",
                  clears: ["five_hour", "seven_day_overage_included"]),
            grant(id: "full", left: 1, endsAt: "2026-12-25T07:59:00Z",
                  clears: ["five_hour", "seven_day", "seven_day_overage_included"])
        ])

        let during = extras.current(at: date("2026-12-25T07:58:59Z")).resets
        XCTAssertEqual(during.map(\.title), ["1 full reset", "2 Fable resets"])
        XCTAssertEqual(during.first?.refills, "5-hour limit and 7-day limit")

        XCTAssertEqual(extras.current(at: date("2026-12-25T07:59:00Z")).resets.map(\.id), ["fable"])
    }

    /// This app never hears of a reset spent on claude.ai, so it has to say when a count is old.
    func testResetCount_IsOutdatedADayAfterTheCheck() {
        let checkedAt = date("2026-12-25T07:03:07Z")
        var extras = LimitExtras(
            resets: [grant(id: "fable", left: 1, endsAt: "2027-03-09T07:59:00Z", clears: ["five_hour"])],
            resetsCheckedAt: checkedAt
        )

        XCTAssertNil(extras.outdatedResetsCheck(at: checkedAt.addingTimeInterval(23 * 3600)))
        XCTAssertEqual(extras.outdatedResetsCheck(at: checkedAt.addingTimeInterval(25 * 3600)), checkedAt)

        extras.resets = []
        XCTAssertNil(extras.outdatedResetsCheck(at: checkedAt.addingTimeInterval(25 * 3600)))
    }
}

// MARK: - Notices

final class LimitNoticeTests: XCTestCase {

    func testDatedNotice_SplitsIntoChangeEndAndTerms() throws {
        let notice = try XCTUnwrap(LimitNotice(text: holidayText, fetchedAt: date("2026-12-28T06:29:01Z")))

        XCTAssertEqual(notice.title, "Up to 2x usage")
        XCTAssertEqual(notice.endsAt, date("2027-01-04T00:00:00Z"))
        XCTAssertEqual(notice.termsURL?.absoluteString, "https://clau.de/2x-terms")
        XCTAssertTrue(notice.isActive(at: date("2027-01-03T23:59:59Z")))
        XCTAssertFalse(notice.isActive(at: date("2027-01-04T00:00:00Z")))
    }

    /// "Jan 3" has no year. Still being served just after it ended, it must not be read as a
    /// change that runs until next January.
    func testDatedNotice_ServedAfterItEnded_IsNotMovedToNextYear() throws {
        let notice = try XCTUnwrap(LimitNotice(text: holidayText, fetchedAt: date("2027-01-05T10:00:00Z")))

        XCTAssertEqual(notice.endsAt, date("2027-01-04T00:00:00Z"))
        XCTAssertFalse(notice.isActive(at: date("2027-01-05T10:00:01Z")))
    }

    func testDayWithoutATime_LastsThatWholeDay() throws {
        let notice = try XCTUnwrap(
            LimitNotice(text: "Weekly limits are 50% higher through July 13", fetchedAt: date("2027-07-01T12:00:00Z"))
        )
        let lastDay = try XCTUnwrap(Calendar.current.date(from: DateComponents(year: 2027, month: 7, day: 13, hour: 22)))

        XCTAssertEqual(notice.title, "Weekly limits are 50% higher")
        XCTAssertTrue(notice.isActive(at: lastDay))
        XCTAssertFalse(notice.isActive(at: lastDay.addingTimeInterval(2 * 3600)))
    }

    func testUndatedNotice_ShowsOnlyWhileClaudeCodeKeepsReceivingIt() throws {
        let fetchedAt = date("2026-12-28T06:00:00Z")
        let notice = try XCTUnwrap(LimitNotice(text: "5-hour limits doubled", fetchedAt: fetchedAt))

        XCTAssertEqual(notice.title, "5-hour limits doubled")
        XCTAssertNil(notice.endsAt)
        XCTAssertTrue(notice.isActive(at: fetchedAt.addingTimeInterval(3600)))
        XCTAssertFalse(notice.isActive(at: fetchedAt.addingTimeInterval(Constants.Cache.maxAge)))
    }
}
