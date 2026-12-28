//
//  LimitExtrasReader.swift
//  ClaudeMeter
//
//  Copyright (c) 2026 puq.ai. All rights reserved.
//  Licensed under the MIT License. See LICENSE file.
//

import Foundation

/// Reads `LimitExtras` from Claude Code's state file: resets from the usage response it keeps
/// for `/usage`, notices from the feature flags Anthropic sends it.
actor LimitExtrasReader {
    private let fileURL: URL
    private let defaults: UserDefaults
    /// The file runs to hundreds of KB, so it is parsed again only once it has changed.
    private var cache: (modifiedAt: Date, extras: LimitExtras)?
    private var knownResets: KnownResets? {
        didSet {
            guard knownResets != oldValue else { return }
            defaults.set(try? JSONEncoder().encode(knownResets), forKey: Constants.ClaudeCode.knownResetsKey)
        }
    }

    init(
        fileURL: URL = FileManager.default.homeDirectoryForCurrentUser
            .appendingPathComponent(Constants.ClaudeCode.stateFilename),
        defaults: UserDefaults = .standard
    ) {
        self.fileURL = fileURL
        self.defaults = defaults
        knownResets = defaults.data(forKey: Constants.ClaudeCode.knownResetsKey)
            .flatMap { try? JSONDecoder().decode(KnownResets.self, from: $0) }
    }

    /// - Returns: The extras as Claude Code last received them, including any that have ended
    ///   since. Empty without Claude Code, or if it stops storing them this way.
    func read() -> LimitExtras {
        let attributes = try? FileManager.default.attributesOfItem(atPath: fileURL.path)
        guard let modifiedAt = attributes?[.modificationDate] as? Date else { return LimitExtras() }
        if let cache = cache, cache.modifiedAt == modifiedAt { return cache.extras }

        let extras = parse()
        cache = (modifiedAt, extras)
        return extras
    }

    private func parse() -> LimitExtras {
        guard let data = try? Data(contentsOf: fileURL),
              let state = try? APIService.usageDecoder.decode(ClaudeCodeState.self, from: data) else {
            return LimitExtras()
        }

        var extras = LimitExtras(organizationId: state.account?.organizationUuid)

        // Both the stored response and what is known from it outlive a switch to another account.
        let accountUuid = state.account?.accountUuid
        if let usage = state.usage, usage.accountUuid == accountUuid, let answer = usage.utilization.limitResets {
            knownResets = KnownResets(
                accountUuid: accountUuid,
                grants: answer.grants,
                checkedAt: Date(timeIntervalSince1970: usage.fetchedAtMs / 1000)
            )
        }
        if let known = knownResets, known.accountUuid == accountUuid {
            extras.resets = known.grants
            extras.resetsCheckedAt = known.checkedAt
        }

        if let notices = state.flags?.limitNotices, let fetchedAtMs = state.flagsFetchedAtMs {
            let fetchedAt = Date(timeIntervalSince1970: fetchedAtMs / 1000)
            // One entry per limit the CLI prints it under, so the same text can appear twice.
            var seen = Set<String>()
            extras.notices = notices
                .filter { seen.insert($0.text).inserted }
                .compactMap { LimitNotice(text: $0.text, fetchedAt: fetchedAt) }
        }

        return extras
    }
}

/// The last answer about resets, kept by this app because Claude Code's own copy loses it to any
/// refresh that doesn't ask about them. `/usage` asks, `claude -p "/usage"` doesn't.
private struct KnownResets: Codable, Equatable {
    let accountUuid: String?
    let grants: [ResetGrant]
    let checkedAt: Date
}

// MARK: - Claude Code State

/// The only parts of `~/.claude.json` this app reads. The file is internal to the CLI and can
/// change shape in any release, so a surprise in one part must not cost the others.
private struct ClaudeCodeState: Decodable {
    let account: Account?
    let usage: Usage?
    let flags: Flags?
    let flagsFetchedAtMs: Double?

    enum CodingKeys: String, CodingKey {
        case account = "oauthAccount"
        case usage = "cachedUsageUtilization"
        case flags = "cachedFeatureFlags"
        case flagsFetchedAtMs = "cachedFeatureFlagsAt"
    }

    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        account = try? container.decode(Account.self, forKey: .account)
        usage = try? container.decode(Usage.self, forKey: .usage)
        flags = try? container.decode(Flags.self, forKey: .flags)
        flagsFetchedAtMs = try? container.decode(Double.self, forKey: .flagsFetchedAtMs)
    }

    struct Account: Decodable {
        let accountUuid: String?
        let organizationUuid: String?
    }

    struct Usage: Decodable {
        let accountUuid: String?
        let fetchedAtMs: Double
        let utilization: Utilization
    }

    struct Utilization: Decodable {
        let limitResets: LimitResets?

        enum CodingKeys: String, CodingKey {
            // Server codename
            case limitResets = "cedar_ember"
        }
    }

    struct LimitResets: Decodable {
        let grants: [ResetGrant]
    }

    struct Flags: Decodable {
        let limitNotices: [Notice]

        enum CodingKeys: String, CodingKey {
            case limitNotices = "tengu_rate_limit_promo_notices"
        }
    }

    struct Notice: Decodable {
        let text: String
    }
}
