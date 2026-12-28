//
//  Constants.swift
//  ClaudeMeter
//
//  Copyright (c) 2026 puq.ai. All rights reserved.
//  Licensed under the MIT License. See LICENSE file.
//

import Foundation

/// Centralized constants for the ClaudeMeter application
enum Constants {

    // MARK: - API Configuration
    enum API {
        static let baseURL = "https://api.anthropic.com"
        static let usageEndpoint = "/api/oauth/usage"

        // Timeouts
        static let requestTimeout: TimeInterval = 30
        static let resourceTimeout: TimeInterval = 60

        // Headers
        static let userAgent = "claude-code/2.1.268"
        static let anthropicBeta = "oauth-2025-04-20"
        static let contentType = "application/json"
        static let acceptType = "application/json"

        // Web API fallback (claude.ai)
        static let webBaseURL = "https://claude.ai"
        static let webUsageEndpoint = "/api/organizations/%@/usage"
        static let sessionCookieName = "sessionKey"
        static let webOrganizationsEndpoint = "/api/organizations"
        static let webLoginURL = "https://claude.ai/login"
        /// The page a limit reset is spent on.
        static let webUsageSettingsURL = "https://claude.ai/settings/usage"
        /// The login page is loaded in a WKWebView, where the CLI's User-Agent is exactly
        /// what trips bot detection. Usage requests keep `userAgent`.
        static let webLoginUserAgent = "Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/17.4 Safari/605.1.15"
        /// Requests to claude.ai identify as a browser; it is a web front end, not the API
        /// the CLI talks to, and its bot management rejects the CLI's User-Agent.
        static let webUserAgent = webLoginUserAgent
    }

    // MARK: - Claude Code State
    enum ClaudeCode {
        /// The CLI's state file in the home directory. Only ever read from.
        static let stateFilename = ".claude.json"
        /// UserDefaults key for the last answer about limit resets found in that file.
        static let knownResetsKey = "com.claudemeter.knownResets"
    }

    // MARK: - Rate Limit Configuration
    enum RateLimit {
        static let minimumRequestInterval: TimeInterval = 15
        static let defaultCooldownDuration: TimeInterval = 60
        static let maxCooldownDuration: TimeInterval = 600
        static let stalenessThreshold: TimeInterval = 30
        static let manualRefreshDebounce: TimeInterval = 5

        /// Cooldown to honour for a 429. A missing header falls back to the default; a zero or
        /// negative one is floored at the request spacing, since a 0 s timer spins the run loop.
        static func cooldown(retryAfter: TimeInterval?) -> TimeInterval {
            let requested = retryAfter ?? defaultCooldownDuration
            return min(max(requested, minimumRequestInterval), maxCooldownDuration)
        }
    }

    // MARK: - Retry Configuration
    enum Retry {
        static let maxRetries = 3
        static let initialDelay: TimeInterval = 2.0
        static let maxDelay: TimeInterval = 30.0
        static let multiplier: Double = 2.0
        static let serverErrorMinDelay: TimeInterval = 30.0
    }

    // MARK: - Polling Configuration
    enum Polling {
        static let defaultInterval: TimeInterval = 30
        static let minInterval: TimeInterval = 30
        static let maxInterval: TimeInterval = 300

        /// Delay after a limit's `resets_at` before refreshing, so the server has rolled the
        /// window over by the time we ask.
        static let postResetRefreshDelay: TimeInterval = 5

        // Adaptive polling thresholds
        static let highUsageThreshold: Double = 75
        static let criticalUsageThreshold: Double = 90

        // Circuit breaker
        static let maxConsecutiveFailures = 3
        static let failureBackoffInterval: TimeInterval = 600  // 10 minutes

        // Hysteresis for interval changes
        static let intervalChangeThreshold: TimeInterval = 10
    }

    // MARK: - Cache Configuration
    enum Cache {
        static let directoryName = "ClaudeMeter"
        static let usageDataFilename = "usage_data.json"
        static let maxAge: TimeInterval = 3600 * 24  // 24 hours
        static let version = 1
    }

    // MARK: - Notification Configuration
    enum Notification {
        static let hysteresisBuffer: Double = 5.0

        // UserDefaults keys
        static let notificationStateKey = "com.claudemeter.notificationState"

        // Reset detection
        /// A window that rolls over is only news if a meaningful share of it had been used.
        static let resetMinimumPriorUsage: Double = 40.0
        /// `resets_at` carries fractional seconds that shift between polls; a rollover moves it by hours.
        static let resetRolloverTolerance: TimeInterval = 60
        /// Fallback for limits without `resets_at`: a large drop to a low value.
        static let resetDropThreshold: Double = 40.0
        static let resetLowThreshold: Double = 20.0
    }

    // MARK: - Keychain Configuration
    enum Keychain {
        /// The Claude Code CLI's own Keychain item. Read-only as far as this app is
        /// concerned: writing here would clobber the CLI's credentials.
        static let serviceName = "Claude Code-credentials"

        /// Secrets this app owns. Deliberately a different service so nothing we write can
        /// land in the CLI's item, and so a stray write can never be mistaken for the
        /// CLI's OAuth blob by the account-less `security -s <service> -w` read.
        static let appServiceName = "com.claudemeter.credentials"

        /// Account under `appServiceName` holding the claude.ai session cookie.
        static let webSessionAccount = "claude-ai-session"
    }

    // MARK: - App Settings
    enum Settings {
        static let userDefaultsKey = "com.claudemeter.settings"

        // Validation bounds
        static let minRefreshInterval = Int(Polling.minInterval)
        static let maxRefreshInterval = Int(Polling.maxInterval)

        // Defaults
        static let defaultRefreshInterval = 30
        static let defaultNotifyThresholds: [Int] = [75, 90, 95]
    }

    // MARK: - Credentials
    enum Credentials {
        static let defaultSubscriptionType = "pro"
        /// How long a Keychain read is reused. Short enough that switching accounts in the CLI
        /// shows up within a few polls; long enough not to spawn `security` on every tick.
        static let cacheLifetime: TimeInterval = 300
    }

    // MARK: - UI Dimensions
    enum UI {
        static let aboutLogoSize: CGFloat = 64
        static let settingsMaxWidth: CGFloat = 400
    }

    // MARK: - Wake Recovery Configuration
    enum WakeRecovery {
        static let initialDelay: TimeInterval = 2.0
        static let retryDelays: [TimeInterval] = [5, 15, 30]
        static let significantSleepDuration: TimeInterval = 300  // 5 minutes
    }
}
