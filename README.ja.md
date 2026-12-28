<p align="center">
  <a href="README.md">English</a> ·
  <a href="README.tr.md">Türkçe</a> ·
  <a href="README.zh-CN.md">简体中文</a> ·
  <b>日本語</b> ·
  <a href="README.ko.md">한국어</a> ·
  <a href="README.es.md">Español</a> ·
  <a href="README.de.md">Deutsch</a> ·
  <a href="README.fr.md">Français</a> ·
  <a href="README.pt-BR.md">Português</a>
</p>

<p align="center">
  <img src=".github/assets/banner/banner-ja.svg" alt="ClaudeMeter：Claude の使用量制限を、メニューバーでリアルタイムに確認。" width="830">
</p>

<p align="center">
  <a href="https://github.com/puq-ai/claude-meter/releases/latest"><img src="https://img.shields.io/github/v/release/puq-ai/claude-meter?label=release&color=34C759" alt="最新リリース"></a>
  <a href="https://github.com/puq-ai/claude-meter/releases"><img src="https://img.shields.io/github/downloads/puq-ai/claude-meter/total?color=34C759" alt="ダウンロード数"></a>
  <img src="https://img.shields.io/badge/macOS-14%2B-141413?logo=apple" alt="macOS 14+">
  <a href="LICENSE"><img src="https://img.shields.io/github/license/puq-ai/claude-meter?color=141413" alt="MIT ライセンス"></a>
</p>

ClaudeMeter は、Claude の使用量制限（5 時間セッション、7 日間ウィンドウ、モデルごとの週間制限）をメニューバーに表示し、上限に達する前に知らせてくれる小さな macOS アプリです。

<p align="center">
  <a href="https://github.com/puq-ai/claude-meter/releases/latest"><picture><source media="(prefers-color-scheme: dark)" srcset=".github/assets/download/download-ja-dark.svg"><img src=".github/assets/download/download-ja-light.svg" alt="macOS 版をダウンロード" height="48"></picture></a>
</p>

<p align="center">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset=".github/assets/screenshots/hero-dark.png">
    <img src=".github/assets/screenshots/hero-light.png" alt="メニューバーの下に開いた ClaudeMeter。5 時間と 7 日間の制限、リセットまでのカウントダウン、7 日間の内訳を表示" width="830">
  </picture>
</p>

## 機能

- **すべての制限をひと目で**：5 時間セッション、7 日間ウィンドウ、Opus などモデルごとの週間制限を、リセットまでのカウントダウン付きで表示。
- **7 日間の内訳**：週間使用量のうち Claude Code とそれ以外の割合。追加使用量のカードも表示できます。
- **色で状況を把握**：50% 未満は緑、75% までは黄、90% までは橙、それ以上は赤。
- **通知**：75%・90%・95% に達したとき、および制限がリセットされたとき。
- **上限に近づくほど頻繁に更新**し、リセット直後にもすぐ読み直します。
- **CLI は必須ではありません**：Claude Code を使わない場合は claude.ai でサインイン。
- **ライト／ダーク／システムに追従するテーマ**、Dock アイコン（任意）、ログイン時に起動。

### メニューバー

<p align="center">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset=".github/assets/screenshots/menubar-modes-dark.png">
    <img src=".github/assets/screenshots/menubar-modes-light.png" alt="メニューバーの表示：Icon Only は使用量リング、Compact はパーセントも表示、Detailed は 5h: 38% | 7d: 57% を表示" width="830">
  </picture>
</p>

リングは 5 時間制限を表し、5 時間制限のないプランでは 7 日間制限を表します。警告の三角形は再サインインが必要なことを示します。

## インストール

1. [Releases](https://github.com/puq-ai/claude-meter/releases/latest) から `ClaudeMeter-<バージョン>.dmg` をダウンロード。
2. 開いて **ClaudeMeter** を **アプリケーション** フォルダにドラッグ。
3. 公証されていないため、初回の起動は macOS にブロックされます。アプリを右クリックして **開く** を選ぶか、**システム設定 → プライバシーとセキュリティ** で **このまま開く** をクリックしてください。

macOS 14 Sonoma 以降が必要です。Apple シリコンと Intel に対応しています。

## アカウントを接続

ClaudeMeter は次のいずれかで使用量を読み取ります。両方を設定している場合は Claude Code を優先し、claude.ai を予備として使います。

**Claude Code CLI（推奨）**。[Claude Code](https://code.claude.com/docs/en/overview) を使っている場合は、`claude auth login` で一度サインインします。ClaudeMeter はそのサインイン情報をキーチェーンから読み取ります。

**claude.ai**。最初の画面で **Sign in with claude.ai** をクリックしてサインインします。セッションは ClaudeMeter 専用のキーチェーン項目に保存されます。

## 設定

| タブ | 項目 |
| --- | --- |
| General | Launch at Login、Show Model Limits、Show Usage Breakdown、Show Extra Usage、Show in Dock、Refresh Interval（30 秒〜5 分）、claude.ai Fallback |
| Appearance | Display Mode（Icon Only、Compact、Detailed）、Theme（Auto、Light、Dark） |
| Notifications | Enable Notifications と、75%・90%・95% それぞれの通知スイッチ |

## プライバシー

ClaudeMeter に解析やテレメトリはありません。通信先は Anthropic だけです。Claude Code のサインインでは `api.anthropic.com`、予備では `claude.ai` に接続します。Claude Code の認証情報と、Claude Code が `~/.claude.json` に保存する上限リセットや一時的な上限変更の情報は読み取るだけで変更せず、claude.ai のセッションはキーチェーンに保存します。

## トラブルシューティング

**“Claude Code's sign-in has expired.”** Claude Code を一度開いてください。サインインは自動で更新されます。Claude Code なしで更新を続けるには claude.ai を接続します。

**パスキーで claude.ai のサインインが完了しない**。パスキーは埋め込みウィンドウでは使えません。メールアドレスでサインインするか、`sessionKey` Cookie を **Settings → General → claude.ai Fallback** に貼り付けてください。

## ソースからビルド

Xcode 15 以降が必要です。

```sh
git clone https://github.com/puq-ai/claude-meter.git
cd claude-meter
open ClaudeMeter.xcodeproj

# テスト
xcodebuild test -project ClaudeMeter.xcodeproj -scheme ClaudeMeter -destination 'platform=macOS'

# DMG（必要：pip install dmgbuild）
./scripts/create-dmg.sh X.Y.Z
```

コントリビュートについては [CONTRIBUTING.md](CONTRIBUTING.md) を参照してください。

## Built by puq.ai

<p>
  <a href="https://puq.ai"><picture><source media="(prefers-color-scheme: dark)" srcset=".github/assets/brand/built-by-puq-ai-dark.svg"><img src=".github/assets/brand/built-by-puq-ai-light.svg" alt="puq.ai" height="32"></picture></a><a href="https://puq.sh"><picture><source media="(prefers-color-scheme: dark)" srcset=".github/assets/brand/built-by-puq-code-dark.svg"><img src=".github/assets/brand/built-by-puq-code-light.svg" alt="puq code" height="32"></picture></a>
</p>

ClaudeMeter は、日々の業務のための AI ワークフローを提供する [puq.ai](https://puq.ai) が開発しています。ターミナルで動くコーディングエージェント [puq code](https://puq.sh) も私たちのプロダクトです。

## ライセンス

[MIT](LICENSE)。ClaudeMeter は独立したプロジェクトであり、Anthropic とは提携しておらず、承認も受けていません。
