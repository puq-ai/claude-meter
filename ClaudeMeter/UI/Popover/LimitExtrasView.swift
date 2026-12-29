//
//  LimitExtrasView.swift
//  ClaudeMeter
//
//  Copyright (c) 2026 puq.ai. All rights reserved.
//  Licensed under the MIT License. See LICENSE file.
//

import SwiftUI

/// What the plan has on top of its regular limits right now: resets left to spend, and temporary
/// changes to the limits. On a softly tinted card, which sets them apart from the limits below.
struct LimitExtrasView: View {
    let extras: LimitExtras

    var body: some View {
        let items = extras.resets.map(item) + extras.notices.map(item)

        // On one line where they fit, else one below the other.
        ViewThatFits(in: .horizontal) {
            HStack(spacing: 0) {
                ForEach(items) { item in
                    item
                    if item.id != items.last?.id { Spacer(minLength: 12) }
                }
            }

            VStack(alignment: .leading, spacing: 6) {
                ForEach(items) { $0 }
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        // The limit cards' own inset, so the text starts and ends on the same lines as theirs.
        .padding(.horizontal)
        .padding(.vertical, 10)
        .background(ColorTheme.accent.opacity(0.12), in: RoundedRectangle(cornerRadius: 12))
    }

    private func item(for reset: ResetGrant) -> LimitExtraItem {
        var help: [String] = []
        if let refills = reset.refills { help.append("Refills your \(refills).") }
        if reset.useRequiresLimit == true { help.append("Works only once you reach a limit.") }
        let deadline = reset.endsAt.map { " by \(Self.exact($0))" } ?? ""
        help.append("Use it\(deadline) on claude.ai, in Settings > Usage.")
        if let checkedAt = extras.resetsCheckedAt {
            help.append("Checked \(checkedAt.relativeDescription); open /usage in Claude Code to update.")
        }

        return LimitExtraItem(
            id: reset.id,
            symbol: "arrow.counterclockwise",
            title: reset.title,
            deadline: reset.endsAt,
            help: help.joined(separator: " "),
            url: URL(string: Constants.API.webUsageSettingsURL)
        )
    }

    private func item(for notice: LimitNotice) -> LimitExtraItem {
        LimitExtraItem(
            id: notice.id,
            symbol: "bolt.fill",
            title: notice.title,
            deadline: notice.endsAt,
            // The notice gives its end in Pacific time.
            help: notice.endsAt.map { "Ends \(Self.exact($0)) local time. \(notice.text)" } ?? notice.text,
            url: notice.termsURL
        )
    }

    private static func exact(_ date: Date) -> String {
        date.formatted(.dateTime.month(.abbreviated).day().hour().minute())
    }
}

// MARK: - Item

private struct LimitExtraItem: View, Identifiable {
    let id: String
    let symbol: String
    let title: String
    let deadline: Date?
    let help: String
    let url: URL?

    var body: some View {
        if let url = url {
            Button(action: { NSWorkspace.shared.open(url) }) { label }
                .buttonStyle(.plain)
                .help(help)
        } else {
            label
                .help(help)
        }
    }

    private var label: some View {
        HStack(alignment: .firstTextBaseline, spacing: 4) {
            Image(systemName: symbol)
                .foregroundColor(ColorTheme.accent)
                .frame(width: 11)
                .accessibilityHidden(true)

            (Text(title).fontWeight(.semibold) + Text(ending).foregroundColor(.secondary))
                .lineLimit(2)
        }
        .font(.caption)
        .contentShape(Rectangle())
    }

    /// " until Jan 4", or " until 03:00" over the last day, when the date alone would seem to
    /// promise all of it.
    private var ending: String {
        guard let deadline = deadline else { return "" }
        let format: Date.FormatStyle = deadline.timeIntervalSinceNow < .day
            ? .dateTime.hour().minute()
            : .dateTime.month(.abbreviated).day()
        return " until \(deadline.formatted(format))"
    }
}

// MARK: - Preview

#Preview {
    LimitExtrasView(
        extras: LimitExtras(
            resets: [
                ResetGrant(
                    id: "fable", resetsLeft: 1,
                    startsAt: nil, endsAt: Date().addingTimeInterval(86400 * 70),
                    clears: ["five_hour", "seven_day_overage_included"], useRequiresLimit: false
                )
            ],
            resetsCheckedAt: Date().addingTimeInterval(-3600),
            notices: [
                LimitNotice(text: "Up to 2x usage until Jan 3, 4pm PT · Terms apply: clau.de/2x-terms", fetchedAt: Date())
            ].compactMap { $0 }
        )
    )
    .padding()
    .frame(width: 380)
}
