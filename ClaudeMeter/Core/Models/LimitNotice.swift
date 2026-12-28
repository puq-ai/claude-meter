//
//  LimitNotice.swift
//  ClaudeMeter
//
//  Copyright (c) 2026 puq.ai. All rights reserved.
//  Licensed under the MIT License. See LICENSE file.
//

import Foundation

/// A temporary change to the plan's limits, in the words Claude Code shows in `/usage`:
/// "Up to 2x usage until Jan 3, 4pm PT · Terms apply: clau.de/2x-terms". It comes as a sentence
/// only, so the end date has to be read out of it.
struct LimitNotice: Equatable, Identifiable {
    let text: String
    /// The change alone, "Up to 2x usage"; the whole headline when no end date was found in it.
    let title: String
    let endsAt: Date?
    let termsURL: URL?
    /// When Claude Code last received the notice.
    let fetchedAt: Date

    var id: String { text }

    init?(text: String, fetchedAt: Date) {
        let headline = text.prefix { $0 != "·" }.trimmingCharacters(in: .whitespaces)
        guard !headline.isEmpty else { return nil }

        self.text = text
        self.fetchedAt = fetchedAt
        self.termsURL = Self.link(in: text)

        if let divider = headline.range(of: #"\s(until|through)\s"#, options: [.regularExpression, .caseInsensitive]),
           let end = Self.endDate(in: String(headline[divider.upperBound...]), near: fetchedAt) {
            title = String(headline[..<divider.lowerBound])
            endsAt = end
        } else {
            title = headline
            endsAt = nil
        }
    }

    func isActive(at now: Date) -> Bool {
        if let endsAt = endsAt { return now < endsAt }
        // Nothing says when it ends: believe it only while Claude Code keeps receiving it.
        return now.timeIntervalSince(fetchedAt) < Constants.Cache.maxAge
    }

    // MARK: - Parsing

    /// The text names no year, and Claude Code's copy can outlive the change. Resolving the date
    /// against `reference` rather than today keeps a finished one from coming back a year later.
    private static func endDate(in phrase: String, near reference: Date) -> Date? {
        guard let match = firstMatch(.date, in: phrase), let date = match.date else { return nil }

        var calendar = Calendar(identifier: .gregorian)
        if let timeZone = match.timeZone { calendar.timeZone = timeZone }
        let components = calendar.dateComponents([.month, .day, .hour, .minute], from: date)
        let directions: [Calendar.SearchDirection] = [.backward, .forward]
        let nearest = directions
            .compactMap {
                calendar.nextDate(after: reference, matching: components, matchingPolicy: .nextTime, direction: $0)
            }
            .min { abs($0.timeIntervalSince(reference)) < abs($1.timeIntervalSince(reference)) }

        // No time zone means no time of day either ("through July 13"): it lasts that whole day.
        return match.timeZone == nil ? nearest?.endOfDay : nearest
    }

    /// The detector reads a bare "clau.de/2x-terms" as http.
    private static func link(in text: String) -> URL? {
        guard let url = firstMatch(.link, in: text)?.url,
              var components = URLComponents(url: url, resolvingAgainstBaseURL: false),
              components.host != nil else { return nil }
        components.scheme = "https"
        return components.url
    }

    private static func firstMatch(_ type: NSTextCheckingResult.CheckingType, in text: String) -> NSTextCheckingResult? {
        let detector = try? NSDataDetector(types: type.rawValue)
        return detector?.firstMatch(in: text, range: NSRange(text.startIndex..., in: text))
    }
}
