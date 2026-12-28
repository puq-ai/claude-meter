//
//  LimitExtras.swift
//  ClaudeMeter
//
//  Copyright (c) 2026 puq.ai. All rights reserved.
//  Licensed under the MIT License. See LICENSE file.
//

import Foundation

// MARK: - Limit Extras

/// What the plan has on top of its regular limits, as Claude Code last heard it from Anthropic.
/// This app can't ask for itself: the usage endpoint gives resets to Anthropic's own clients only
/// (`"ineligible_reason": "surface"`), and says nothing about temporary changes.
struct LimitExtras: Equatable {
    /// The organization Claude Code is signed in to, which all of this is about.
    var organizationId: String?
    var resets: [ResetGrant] = []
    /// When Claude Code last asked about resets. One spent on claude.ai since then is still
    /// counted as left.
    var resetsCheckedAt: Date?
    var notices: [LimitNotice] = []

    var isEmpty: Bool { resets.isEmpty && notices.isEmpty }

    /// What still applies at `now`, the reset that expires first on top.
    func current(at now: Date = Date()) -> LimitExtras {
        var current = self
        current.resets = resets
            .filter { $0.isAvailable(at: now) }
            .sorted { ($0.endsAt ?? .distantFuture) < ($1.endsAt ?? .distantFuture) }
        current.notices = notices.filter { $0.isActive(at: now) }
        return current
    }

    /// When the resets were last checked, once that is over a day ago and the count in doubt.
    func outdatedResetsCheck(at now: Date = Date()) -> Date? {
        guard !resets.isEmpty, let checkedAt = resetsCheckedAt,
              now.timeIntervalSince(checkedAt) > Constants.Cache.maxAge else { return nil }
        return checkedAt
    }
}

// MARK: - Reset Grant

/// A one-off limit reset given to the account, spent by hand on claude.ai.
struct ResetGrant: Codable, Equatable, Identifiable {
    let id: String
    let resetsLeft: Int?
    let startsAt: Date?
    let endsAt: Date?
    /// The limits it refills, e.g. `["five_hour", "seven_day_overage_included"]`.
    let clears: [String]?
    /// It can only be spent once a limit has been reached.
    let useRequiresLimit: Bool?

    enum CodingKeys: String, CodingKey {
        case id
        case resetsLeft = "resets_left"
        case startsAt = "starts_at"
        case endsAt = "ends_at"
        case clears
        case useRequiresLimit = "use_requires_limit"
    }

    private var left: Int { resetsLeft ?? 0 }

    func isAvailable(at now: Date) -> Bool {
        left > 0
            && (startsAt ?? .distantPast) <= now
            && now < (endsAt ?? .distantFuture)
    }

    private var refillsFiveHour: Bool { clears?.contains("five_hour") == true }
    private var refillsSevenDay: Bool { clears?.contains("seven_day") == true }
    /// Fable's share of the weekly limit. A reset that refills the whole week lists it too.
    private var refillsFable: Bool { clears?.contains("seven_day_overage_included") == true }

    /// How many are left and what they refill: "1 Fable reset". The server's own label is a
    /// campaign description: "New model launch: one Fable reset for …".
    var title: String {
        let kind: String
        switch (refillsFiveHour, refillsSevenDay, refillsFable) {
        case (true, true, _): kind = "full"
        case (false, true, _): kind = "7-day"
        case (_, false, true): kind = "Fable"
        case (true, false, false): kind = "5-hour"
        case (false, false, false): kind = "limit"
        }
        return "\(left) \(kind) reset\(left == 1 ? "" : "s")"
    }

    /// What spending it gives back, e.g. "5-hour limit and this week's Fable usage".
    var refills: String? {
        var parts: [String] = []
        if refillsFiveHour { parts.append("5-hour limit") }
        if refillsSevenDay {
            parts.append("7-day limit")
        } else if refillsFable {
            parts.append("this week's Fable usage")
        }
        return parts.isEmpty ? nil : parts.joined(separator: " and ")
    }
}
