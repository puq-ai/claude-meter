<p align="center">
  <a href="README.md">English</a> ·
  <a href="README.tr.md">Türkçe</a> ·
  <a href="README.zh-CN.md">简体中文</a> ·
  <a href="README.ja.md">日本語</a> ·
  <a href="README.ko.md">한국어</a> ·
  <a href="README.es.md">Español</a> ·
  <b>Deutsch</b> ·
  <a href="README.fr.md">Français</a> ·
  <a href="README.pt-BR.md">Português</a>
</p>

<p align="center">
  <img src=".github/assets/banner/banner-de.svg" alt="ClaudeMeter: Deine Claude-Nutzungslimits, live in der Menüleiste." width="830">
</p>

<p align="center">
  <a href="https://github.com/puq-ai/claude-meter/releases/latest"><img src="https://img.shields.io/github/v/release/puq-ai/claude-meter?label=release&color=34C759" alt="Neueste Version"></a>
  <a href="https://github.com/puq-ai/claude-meter/releases"><img src="https://img.shields.io/github/downloads/puq-ai/claude-meter/total?color=34C759" alt="Downloads"></a>
  <img src="https://img.shields.io/badge/macOS-14%2B-141413?logo=apple" alt="macOS 14+">
  <a href="LICENSE"><img src="https://img.shields.io/github/license/puq-ai/claude-meter?color=141413" alt="MIT-Lizenz"></a>
</p>

ClaudeMeter ist eine kleine macOS-Menüleisten-App, die deine Claude-Nutzungslimits anzeigt (5-Stunden-Sitzung, 7-Tage-Fenster und wöchentliche Limits pro Modell) und dich warnt, bevor du sie erreichst.

<p align="center">
  <a href="https://github.com/puq-ai/claude-meter/releases/latest"><picture><source media="(prefers-color-scheme: dark)" srcset=".github/assets/download/download-de-dark.svg"><img src=".github/assets/download/download-de-light.svg" alt="Für macOS herunterladen" height="48"></picture></a>
</p>

<p align="center">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset=".github/assets/screenshots/hero-dark.png">
    <img src=".github/assets/screenshots/hero-light.png" alt="ClaudeMeter geöffnet unter der Menüleiste, mit 5-Stunden- und 7-Tage-Limit, Countdown bis zum Zurücksetzen und 7-Tage-Aufschlüsselung" width="830">
  </picture>
</p>

## Funktionen

- **Alle Limits an einem Ort:** 5-Stunden-Sitzung, 7-Tage-Fenster und wöchentliche Limits pro Modell wie Opus, jeweils mit Countdown bis zum Zurücksetzen.
- **7-Tage-Aufschlüsselung**, wie sich deine Wochennutzung auf Claude Code und alles andere verteilt, dazu eine optionale Karte für Zusatznutzung.
- **Farbe auf einen Blick:** grün unter 50 %, gelb bis 75 %, orange bis 90 %, darüber rot.
- **Mitteilungen** bei 75 %, 90 % und 95 % sowie beim Zurücksetzen eines Limits.
- **Häufigere Updates nahe am Limit** und eine neue Messung direkt nach jedem Zurücksetzen.
- **Keine CLI nötig:** Melde dich mit claude.ai an, wenn du Claude Code nicht nutzt.
- **Helles, dunkles oder System-Design**, optionales Dock-Symbol, Start bei der Anmeldung.

### Menüleiste

<p align="center">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset=".github/assets/screenshots/menubar-modes-dark.png">
    <img src=".github/assets/screenshots/menubar-modes-light.png" alt="Menüleisten-Stile: Icon Only zeigt einen Nutzungsring, Compact zusätzlich den Prozentwert, Detailed zeigt 5h: 38% | 7d: 57%" width="830">
  </picture>
</p>

Der Ring zeigt das 5-Stunden-Limit, bei Plänen ohne dieses das 7-Tage-Limit. Ein Warndreieck bedeutet, dass du dich erneut anmelden musst.

## Installation

1. Lade `ClaudeMeter-<version>.dmg` von [Releases](https://github.com/puq-ai/claude-meter/releases/latest) herunter.
2. Öffne sie und ziehe **ClaudeMeter** in **Programme**.
3. Die App ist nicht notarisiert, daher blockiert macOS den ersten Start. Klicke mit der rechten Maustaste auf die App und wähle **Öffnen**, oder klicke unter **Systemeinstellungen → Datenschutz & Sicherheit** auf **Trotzdem öffnen**.

Erfordert macOS 14 Sonoma oder neuer, auf Apple Silicon oder Intel.

## Konto verbinden

ClaudeMeter liest deine Nutzung über eine dieser Möglichkeiten. Sind beide eingerichtet, nutzt es zuerst Claude Code und greift bei Bedarf auf claude.ai zurück.

**Claude Code CLI (empfohlen).** Wenn du [Claude Code](https://code.claude.com/docs/en/overview) nutzt, melde dich einmal mit `claude auth login` an. ClaudeMeter liest diese Anmeldung aus deinem Schlüsselbund.

**claude.ai.** Klicke auf dem ersten Bildschirm auf **Sign in with claude.ai** und melde dich an. ClaudeMeter speichert die Sitzung in einem eigenen Schlüsselbund-Eintrag.

## Einstellungen

| Tab | Optionen |
| --- | --- |
| General | Launch at Login, Show Model Limits, Show Usage Breakdown, Show Extra Usage, Show in Dock, Refresh Interval (30 Sekunden bis 5 Minuten), claude.ai Fallback |
| Appearance | Display Mode (Icon Only, Compact, Detailed), Theme (Auto, Light, Dark) |
| Notifications | Enable Notifications und ein Schalter pro Warnung: 75 %, 90 %, 95 % |

## Datenschutz

ClaudeMeter hat keine Analyse und keine Telemetrie. Es spricht nur mit Anthropic: mit `api.anthropic.com` über deine Claude-Code-Anmeldung und mit `claude.ai` als Rückfall. Die Claude-Code-Anmeldedaten sowie die Limit-Resets und vorübergehenden Limit-Änderungen, die Claude Code in `~/.claude.json` speichert, werden nur gelesen, nie verändert; eine claude.ai-Sitzung liegt in deinem Schlüsselbund.

## Fehlerbehebung

**„Claude Code's sign-in has expired.“** Öffne Claude Code einmal; es erneuert die Anmeldung selbst. Oder verbinde claude.ai, damit die Nutzung auch ohne Claude Code aktuell bleibt.

**Die claude.ai-Anmeldung mit Passkey wird nicht abgeschlossen.** Passkeys funktionieren nicht in einem eingebetteten Fenster. Melde dich per E-Mail an oder füge dein `sessionKey`-Cookie unter **Settings → General → claude.ai Fallback** ein.

## Aus dem Quellcode bauen

Erfordert Xcode 15 oder neuer.

```sh
git clone https://github.com/puq-ai/claude-meter.git
cd claude-meter
open ClaudeMeter.xcodeproj

# Tests
xcodebuild test -project ClaudeMeter.xcodeproj -scheme ClaudeMeter -destination 'platform=macOS'

# DMG (benötigt: pip install dmgbuild)
./scripts/create-dmg.sh X.Y.Z
```

Zum Mitwirken siehe [CONTRIBUTING.md](CONTRIBUTING.md).

## Built by puq.ai

<p>
  <a href="https://puq.ai"><picture><source media="(prefers-color-scheme: dark)" srcset=".github/assets/brand/built-by-puq-ai-dark.svg"><img src=".github/assets/brand/built-by-puq-ai-light.svg" alt="puq.ai" height="32"></picture></a><a href="https://puq.sh"><picture><source media="(prefers-color-scheme: dark)" srcset=".github/assets/brand/built-by-puq-code-dark.svg"><img src=".github/assets/brand/built-by-puq-code-light.svg" alt="puq code" height="32"></picture></a>
</p>

ClaudeMeter wird von [puq.ai](https://puq.ai) entwickelt, KI-gestützten Workflows für den Arbeitsalltag. Von uns stammt auch [puq code](https://puq.sh), ein Coding-Agent für dein Terminal.

## Lizenz

[MIT](LICENSE). ClaudeMeter ist ein unabhängiges Projekt und steht in keiner Verbindung zu Anthropic.
