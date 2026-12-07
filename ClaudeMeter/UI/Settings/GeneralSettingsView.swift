//
//  GeneralSettingsView.swift
//  ClaudeMeter
//
//  Copyright (c) 2026 puq.ai. All rights reserved.
//  Licensed under the MIT License. See LICENSE file.
//

import SwiftUI
import ServiceManagement

// MARK: - General Settings
struct GeneralSettingsView: View {
    @ObservedObject var appState: AppState
    /// Read from macOS, which owns this state. A stored copy drifted from it - "on" with nothing
    /// registered - and turning it off then failed on the missing registration and snapped back.
    @State private var launchAtLogin = Self.isLaunchAtLoginEnabled
    @State private var launchAtLoginError: String?

    var body: some View {
        SettingsTabContainer {
            Form {
                Section {
                    Toggle("Launch at Login", isOn: Binding(
                        get: { launchAtLogin },
                        set: { setLaunchAtLogin($0) }
                    ))
                    .help("Automatically start ClaudeMeter when you log in.")
                    .accessibilityLabel("Launch at Login")
                    .accessibilityHint("When enabled, ClaudeMeter will start automatically when you log in")
                    .onAppear { launchAtLogin = Self.isLaunchAtLoginEnabled }

                    if let error = launchAtLoginError {
                        Text(error)
                            .font(.caption)
                            .foregroundColor(ColorTheme.red)
                            .accessibilityLabel("Error: \(error)")
                    }

                    Toggle("Show Model Limits", isOn: $appState.settings.showScopedLimits)
                        .help("Display per-model weekly limits reported by the API (e.g. Fable).")
                    Toggle("Show Usage Breakdown", isOn: $appState.settings.showBreakdown)
                        .help("Display what is consuming your 7-day limit (Claude Code, Chats, Cowork).")
                    Toggle("Show Extra Usage", isOn: $appState.settings.showExtraUsage)
                        .help("Display extra usage spending information.")

                    Toggle("Show in Dock", isOn: Binding(
                        get: { appState.settings.showInDock },
                        set: { newValue in
                            appState.settings.showInDock = newValue
                            updateDockVisibility(newValue)
                        }
                    ))
                    .help("Show ClaudeMeter icon in the Dock.")
                    .accessibilityLabel("Show in Dock")
                    .accessibilityHint("When enabled, ClaudeMeter will appear in the Dock")

                    Picker("Refresh Interval", selection: $appState.settings.refreshInterval) {
                        Text("30 Seconds").tag(30)
                        Text("1 Minute").tag(60)
                        Text("2 Minutes").tag(120)
                        Text("5 Minutes").tag(300)
                    }
                    .accessibilityLabel("Refresh Interval")
                    .accessibilityHint("Choose how often to update usage data")
                }

                Section(header: Text("claude.ai Fallback")) {
                    HStack {
                        Image(systemName: isWebSessionConnected ? "checkmark.circle.fill" : "circle.dashed")
                            .foregroundColor(isWebSessionConnected ? ColorTheme.green : .secondary)
                        Text(connectionSummary)
                            .font(.caption)
                        Spacer()
                        if isWebSessionConnected {
                            Button("Sign Out") { appState.signOutOfWebSession() }
                                .controlSize(.small)
                        } else {
                            Button("Sign In…") { startWebLogin() }
                                .controlSize(.small)
                                .disabled(isSigningIn)
                        }
                    }

                    if discoveredOrganizations.count > 1 {
                        Picker("Organization", selection: organizationSelection) {
                            ForEach(discoveredOrganizations) { organization in
                                Text(organization.name).tag(organization.id)
                            }
                        }
                        .font(.caption)
                    }

                    // The fallback runs on ANY primary API failure, not just rate limiting -
                    // the old copy here said otherwise and was simply wrong.
                    Text("Used whenever the Claude Code API can't be reached. Signing in stores a claude.ai session in your Keychain.")
                        .font(.caption2)
                        .foregroundColor(.secondary)

                    DisclosureGroup("Enter a session key manually") {
                        VStack(alignment: .leading, spacing: 6) {
                            // Passkeys and some identity providers refuse to run inside an
                            // embedded web view. Pasting the cookie is the way through when
                            // the in-app sign-in can't work.
                            Text("If signing in above doesn't work, sign in to claude.ai in your browser, copy the `sessionKey` cookie, and paste it here. The organization is found for you.")
                                .font(.caption2)
                                .foregroundColor(.secondary)
                                .fixedSize(horizontal: false, vertical: true)

                            HStack {
                                SecureField("sessionKey", text: $manualSessionKey)
                                    .font(.caption)
                                Button("Connect") { connectManualSession() }
                                    .controlSize(.small)
                                    .disabled(manualSessionKey.isEmpty || isConnectingManually)
                            }

                            if isConnectingManually {
                                HStack(spacing: 4) {
                                    ProgressView().controlSize(.small)
                                    Text("Checking…").font(.caption2).foregroundColor(.secondary)
                                }
                            } else if let message = manualStatusMessage {
                                Text(message)
                                    .font(.caption2)
                                    .foregroundColor(manualStatusIsError ? ColorTheme.orange : ColorTheme.green)
                                    .fixedSize(horizontal: false, vertical: true)
                            }

                            TextField("Organization ID", text: $appState.settings.webOrganizationId)
                                .font(.caption)
                                .help("Filled in automatically. Only set this by hand if discovery fails.")
                        }
                        .padding(.top, 4)
                    }
                    .font(.caption)
                }
            }
            .formStyle(.grouped)
            .scrollIndicators(.never)

        }
    }

    // MARK: - claude.ai session

    @State private var isSigningIn = false
    @State private var discoveredOrganizations: [WebOrganization] = []
    @State private var manualSessionKey = ""
    @State private var isConnectingManually = false
    @State private var manualStatusMessage: String?
    @State private var manualStatusIsError = false

    private var isWebSessionConnected: Bool {
        appState.isWebSessionConfigured
    }

    private var connectionSummary: String {
        guard isWebSessionConnected else { return "Not connected" }
        let name = appState.settings.webOrganizationName
        return name.isEmpty ? "Connected" : "Connected as \(name)"
    }

    private var organizationSelection: Binding<String> {
        Binding(
            get: { appState.settings.webOrganizationId },
            set: { newId in
                guard let organization = discoveredOrganizations.first(where: { $0.id == newId }) else { return }
                var updated = appState.settings
                updated.webOrganizationId = organization.id
                updated.webOrganizationName = organization.name
                appState.settings = updated
            }
        )
    }

    private func connectManualSession() {
        isConnectingManually = true
        manualStatusMessage = nil
        let key = manualSessionKey

        Task {
            let result = await appState.connectWebSession(sessionKey: key)
            isConnectingManually = false

            switch result {
            case .connected(let organization):
                manualStatusIsError = false
                manualStatusMessage = "Connected as \(organization.name)."
                manualSessionKey = ""   // it is stored in the Keychain now
            case .noOrganizations:
                manualStatusIsError = true
                manualStatusMessage = "That session works but reports no organizations."
            case .failed(let reason):
                manualStatusIsError = true
                manualStatusMessage = reason
            }
        }
    }

    private func startWebLogin() {
        isSigningIn = true
        WebLoginController.shared.present { outcome in
            isSigningIn = false
            guard case .signedIn(let sessionKey, let organizations) = outcome,
                  let organization = organizations.preferredForUsage else { return }
            discoveredOrganizations = organizations
            appState.applyWebSession(sessionKey: sessionKey, organization: organization)
        }
    }

    private static var isLaunchAtLoginEnabled: Bool {
        SMAppService.mainApp.status == .enabled
    }

    private func setLaunchAtLogin(_ enabled: Bool) {
        launchAtLoginError = nil
        let service = SMAppService.mainApp
        do {
            if enabled {
                try service.register()
            } else if service.status == .enabled || service.status == .requiresApproval {
                // Unregistering what isn't registered throws, so only undo a real registration.
                try service.unregister()
            }
        } catch {
            launchAtLoginError = "Failed to update: \(error.localizedDescription)"
        }
        if enabled, service.status == .requiresApproval {
            launchAtLoginError = "Allow ClaudeMeter in System Settings → General → Login Items."
        }
        launchAtLogin = Self.isLaunchAtLoginEnabled
    }

    private func updateDockVisibility(_ showInDock: Bool) {
        if showInDock {
            NSApp.setActivationPolicy(.regular)
        } else {
            NSApp.setActivationPolicy(.accessory)
        }
    }
}
