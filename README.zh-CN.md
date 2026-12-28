<p align="center">
  <a href="README.md">English</a> ·
  <a href="README.tr.md">Türkçe</a> ·
  <b>简体中文</b> ·
  <a href="README.ja.md">日本語</a> ·
  <a href="README.ko.md">한국어</a> ·
  <a href="README.es.md">Español</a> ·
  <a href="README.de.md">Deutsch</a> ·
  <a href="README.fr.md">Français</a> ·
  <a href="README.pt-BR.md">Português</a>
</p>

<p align="center">
  <img src=".github/assets/banner/banner-zh-CN.svg" alt="ClaudeMeter：在菜单栏实时查看 Claude 用量限额。" width="830">
</p>

<p align="center">
  <a href="https://github.com/puq-ai/claude-meter/releases/latest"><img src="https://img.shields.io/github/v/release/puq-ai/claude-meter?label=release&color=34C759" alt="最新版本"></a>
  <a href="https://github.com/puq-ai/claude-meter/releases"><img src="https://img.shields.io/github/downloads/puq-ai/claude-meter/total?color=34C759" alt="下载量"></a>
  <img src="https://img.shields.io/badge/macOS-14%2B-141413?logo=apple" alt="macOS 14+">
  <a href="LICENSE"><img src="https://img.shields.io/github/license/puq-ai/claude-meter?color=141413" alt="MIT 许可证"></a>
</p>

ClaudeMeter 是一款小巧的 macOS 菜单栏应用，显示你的 Claude 用量限额（5 小时会话、7 天窗口以及按模型的每周限额），并在你触及限额之前提醒你。

<p align="center">
  <a href="https://github.com/puq-ai/claude-meter/releases/latest"><picture><source media="(prefers-color-scheme: dark)" srcset=".github/assets/download/download-zh-CN-dark.svg"><img src=".github/assets/download/download-zh-CN-light.svg" alt="下载 macOS 版" height="48"></picture></a>
</p>

<p align="center">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset=".github/assets/screenshots/hero-dark.png">
    <img src=".github/assets/screenshots/hero-light.png" alt="菜单栏下方打开的 ClaudeMeter，显示 5 小时和 7 天限额、重置倒计时以及 7 天用量分布" width="830">
  </picture>
</p>

## 功能

- **所有限额一目了然**：5 小时会话、7 天窗口以及 Opus 等按模型的每周限额，并显示距离重置的倒计时。
- **7 天用量分布**：每周用量在 Claude Code 与其他用途之间的占比，还可选显示额外用量卡片。
- **颜色即状态**：低于 50% 为绿色，75% 以内为黄色，90% 以内为橙色，更高为红色。
- **通知**：在 75%、90%、95% 时提醒，限额重置时也会通知。
- **越接近限额刷新越频繁**，每次重置后也会立即刷新。
- **无需 CLI**：不使用 Claude Code 也可以通过 claude.ai 登录。
- **浅色、深色或跟随系统**，可选程序坞图标，登录时启动。

### 菜单栏

<p align="center">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset=".github/assets/screenshots/menubar-modes-dark.png">
    <img src=".github/assets/screenshots/menubar-modes-light.png" alt="菜单栏样式：Icon Only 显示用量圆环，Compact 额外显示百分比，Detailed 显示 5h: 38% | 7d: 57%" width="830">
  </picture>
</p>

圆环跟踪 5 小时限额；没有 5 小时限额的套餐则跟踪 7 天限额。出现警告三角形表示需要重新登录。

## 安装

1. 从 [Releases](https://github.com/puq-ai/claude-meter/releases/latest) 下载 `ClaudeMeter-<版本>.dmg`。
2. 打开后将 **ClaudeMeter** 拖到 **应用程序** 文件夹。
3. 应用未经公证，macOS 会阻止首次启动。右键点击应用并选择 **打开**，或在 **系统设置 → 隐私与安全性** 中点击 **仍要打开**。

需要 macOS 14 Sonoma 或更高版本，支持 Apple 芯片和 Intel。

## 连接账户

ClaudeMeter 通过以下任一方式读取用量。两者都已设置时，优先使用 Claude Code，claude.ai 作为备用。

**Claude Code CLI（推荐）**。如果你使用 [Claude Code](https://code.claude.com/docs/en/overview)，用 `claude auth login` 登录一次即可。ClaudeMeter 会从钥匙串读取该登录信息。

**claude.ai**。在首屏点击 **Sign in with claude.ai** 并登录。ClaudeMeter 会把会话保存在自己的钥匙串项中。

## 设置

| 标签页        | 选项                                                                                                                                             |
| ------------- | ------------------------------------------------------------------------------------------------------------------------------------------------ |
| General       | Launch at Login、Show Model Limits、Show Usage Breakdown、Show Extra Usage、Show in Dock、Refresh Interval（30 秒至 5 分钟）、claude.ai Fallback |
| Appearance    | Display Mode（Icon Only、Compact、Detailed）、Theme（Auto、Light、Dark）                                                                         |
| Notifications | Enable Notifications，以及 75%、90%、95% 各自的提醒开关                                                                                          |

## 隐私

ClaudeMeter 没有任何分析统计或遥测。它只与 Anthropic 通信：使用 Claude Code 登录时访问 `api.anthropic.com`，备用方式访问 `claude.ai`。它只读取 Claude Code 凭据，以及 Claude Code 保存在 `~/.claude.json` 中的限额重置和临时限额调整信息，从不修改它们，claude.ai 会话则保存在你的钥匙串中。

## 故障排除

**“Claude Code's sign-in has expired.”** 打开一次 Claude Code，它会自动续期登录。也可以连接 claude.ai，在没有 Claude Code 的情况下保持用量更新。

**使用通行密钥无法完成 claude.ai 登录**。通行密钥无法在内嵌窗口中使用。请改用电子邮件登录，或将 `sessionKey` Cookie 粘贴到 **Settings → General → claude.ai Fallback**。

## 从源码构建

需要 Xcode 15 或更高版本。

```sh
git clone https://github.com/puq-ai/claude-meter.git
cd claude-meter
open ClaudeMeter.xcodeproj

# 测试
xcodebuild test -project ClaudeMeter.xcodeproj -scheme ClaudeMeter -destination 'platform=macOS'

# DMG（需要：pip install dmgbuild）
./scripts/create-dmg.sh X.Y.Z
```

如需参与贡献，请参阅 [CONTRIBUTING.md](CONTRIBUTING.md)。

## Built by puq.ai

<p>
  <a href="https://puq.ai"><picture><source media="(prefers-color-scheme: dark)" srcset=".github/assets/brand/built-by-puq-ai-dark.svg"><img src=".github/assets/brand/built-by-puq-ai-light.svg" alt="puq.ai" height="32"></picture></a><a href="https://puq.sh"><picture><source media="(prefers-color-scheme: dark)" srcset=".github/assets/brand/built-by-puq-code-dark.svg"><img src=".github/assets/brand/built-by-puq-code-light.svg" alt="puq code" height="32"></picture></a>
</p>

ClaudeMeter 由 [puq.ai](https://puq.ai) 打造，puq.ai 提供面向日常运营的 AI 工作流。我们还开发了 [puq code](https://puq.sh)，一个运行在终端里的编程智能体。

## 许可证

[MIT](LICENSE)。ClaudeMeter 是独立项目，与 Anthropic 无关联，也未获其认可。
