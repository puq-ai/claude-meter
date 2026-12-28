<p align="center">
  <b>English</b> ·
  <a href="README.tr.md">Türkçe</a> ·
  <a href="README.zh-CN.md">简体中文</a> ·
  <a href="README.ja.md">日本語</a> ·
  <a href="README.ko.md">한국어</a> ·
  <a href="README.es.md">Español</a> ·
  <a href="README.de.md">Deutsch</a> ·
  <a href="README.fr.md">Français</a> ·
  <a href="README.pt-BR.md">Português</a>
</p>

<p align="center">
  <img src=".github/assets/banner/banner-en.svg" alt="ClaudeMeter: your Claude usage limits, live in the menu bar." width="830">
</p>

<p align="center">
  <a href="https://github.com/puq-ai/claude-meter/releases/latest"><img src="https://img.shields.io/github/v/release/puq-ai/claude-meter?label=release&color=34C759" alt="Latest release"></a>
  <a href="https://github.com/puq-ai/claude-meter/releases"><img src="https://img.shields.io/github/downloads/puq-ai/claude-meter/total?color=34C759" alt="Downloads"></a>
  <img src="https://img.shields.io/badge/macOS-14%2B-141413?logo=apple" alt="macOS 14+">
  <a href="LICENSE"><img src="https://img.shields.io/github/license/puq-ai/claude-meter?color=141413" alt="MIT license"></a>
</p>

ClaudeMeter is a small macOS menu bar app that shows your Claude usage limits (the 5-hour session, the 7-day window and per-model weekly limits) and warns you before you hit them.

<p align="center">
  <a href="https://github.com/puq-ai/claude-meter/releases/latest"><picture><source media="(prefers-color-scheme: dark)" srcset=".github/assets/download/download-en-dark.svg"><img src=".github/assets/download/download-en-light.svg" alt="Download for macOS" height="48"></picture></a>
</p>

<p align="center">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset=".github/assets/screenshots/hero-dark.png">
    <img src=".github/assets/screenshots/hero-light.png" alt="ClaudeMeter open under the menu bar, showing the 5-hour and 7-day limits with reset countdowns and the 7-day breakdown" width="830">
  </picture>
</p>

## Features

- **Every limit in one place:** the 5-hour session, the 7-day window and per-model weekly limits such as Opus, each with a countdown to its reset.
- **7-day breakdown** of how your weekly usage splits between Claude Code and everything else, plus an optional card for extra usage.
- **Color at a glance:** green below 50%, yellow up to 75%, orange up to 90%, red above.
- **Notifications** at 75%, 90% and 95%, and when a limit resets.
- **Faster updates near a limit**, and a fresh reading right after each reset.
- **No CLI required:** sign in with claude.ai if you don't use Claude Code.
- **Light, dark or system theme**, an optional Dock icon and launch at login.

### Menu bar

<p align="center">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset=".github/assets/screenshots/menubar-modes-dark.png">
    <img src=".github/assets/screenshots/menubar-modes-light.png" alt="Menu bar styles: Icon Only shows a usage ring, Compact adds the percentage, Detailed shows 5h: 38% | 7d: 57%" width="830">
  </picture>
</p>

The ring follows the 5-hour limit, or the 7-day limit on plans without one. A warning triangle means ClaudeMeter needs you to sign in again.

## Install

1. Download `ClaudeMeter-<version>.dmg` from [Releases](https://github.com/puq-ai/claude-meter/releases/latest).
2. Open it and drag **ClaudeMeter** into **Applications**.
3. The app isn't notarized, so macOS blocks the first launch. Right-click the app and choose **Open**, or click **Open Anyway** in **System Settings → Privacy & Security**.

Requires macOS 14 Sonoma or later, on Apple silicon or Intel.

## Connect your account

ClaudeMeter reads your usage through either of these. With both set up, it uses Claude Code first and falls back to claude.ai.

**Claude Code CLI (recommended).** If you use [Claude Code](https://code.claude.com/docs/en/overview), sign in once with `claude auth login`. ClaudeMeter picks up that sign-in from your Keychain.

**claude.ai.** Click **Sign in with claude.ai** on the first screen and log in. ClaudeMeter keeps the session in its own Keychain item.

## Settings

| Tab           | Options                                                                                                                                                  |
| ------------- | -------------------------------------------------------------------------------------------------------------------------------------------------------- |
| General       | Launch at Login, Show Model Limits, Show Usage Breakdown, Show Extra Usage, Show in Dock, Refresh Interval (30 seconds to 5 minutes), claude.ai Fallback |
| Appearance    | Display Mode (Icon Only, Compact, Detailed), Theme (Auto, Light, Dark)                                                                                   |
| Notifications | Enable Notifications, plus a switch for each alert: 75%, 90%, 95%                                                                                        |

## Privacy

ClaudeMeter has no analytics or telemetry. It only talks to Anthropic: `api.anthropic.com` with your Claude Code sign-in, and `claude.ai` for the fallback. It reads the Claude Code credential, and the limit resets and temporary limit changes Claude Code stores in `~/.claude.json`, without ever changing them, and keeps a claude.ai session in your Keychain.

## Troubleshooting

**“Claude Code's sign-in has expired.”** Open Claude Code once; it renews the sign-in by itself. Or connect claude.ai to keep usage updating without it.

**A passkey won't finish the claude.ai sign-in.** Passkeys don't work in an embedded window. Sign in with email instead, or paste your `sessionKey` cookie under **Settings → General → claude.ai Fallback**.

## Build from source

Requires Xcode 15 or later.

```sh
git clone https://github.com/puq-ai/claude-meter.git
cd claude-meter
open ClaudeMeter.xcodeproj

# Tests
xcodebuild test -project ClaudeMeter.xcodeproj -scheme ClaudeMeter -destination 'platform=macOS'

# DMG (needs: pip install dmgbuild)
./scripts/create-dmg.sh X.Y.Z
```

To contribute, see [CONTRIBUTING.md](CONTRIBUTING.md).

## Built by puq.ai

<p>
  <a href="https://puq.ai"><picture><source media="(prefers-color-scheme: dark)" srcset=".github/assets/brand/built-by-puq-ai-dark.svg"><img src=".github/assets/brand/built-by-puq-ai-light.svg" alt="puq.ai" height="32"></picture></a><a href="https://puq.sh"><picture><source media="(prefers-color-scheme: dark)" srcset=".github/assets/brand/built-by-puq-code-dark.svg"><img src=".github/assets/brand/built-by-puq-code-light.svg" alt="puq code" height="32"></picture></a>
</p>

ClaudeMeter is made by [puq.ai](https://puq.ai), AI-powered workflows for everyday operations. We also make [puq code](https://puq.sh), a coding agent that lives in your terminal.

## License

[MIT](LICENSE). ClaudeMeter is an independent project, not affiliated with or endorsed by Anthropic.
