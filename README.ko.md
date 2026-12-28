<p align="center">
  <a href="README.md">English</a> ·
  <a href="README.tr.md">Türkçe</a> ·
  <a href="README.zh-CN.md">简体中文</a> ·
  <a href="README.ja.md">日本語</a> ·
  <b>한국어</b> ·
  <a href="README.es.md">Español</a> ·
  <a href="README.de.md">Deutsch</a> ·
  <a href="README.fr.md">Français</a> ·
  <a href="README.pt-BR.md">Português</a>
</p>

<p align="center">
  <img src=".github/assets/banner/banner-ko.svg" alt="ClaudeMeter: Claude 사용량 한도를 메뉴 막대에서 실시간으로 확인하세요." width="830">
</p>

<p align="center">
  <a href="https://github.com/puq-ai/claude-meter/releases/latest"><img src="https://img.shields.io/github/v/release/puq-ai/claude-meter?label=release&color=34C759" alt="최신 릴리스"></a>
  <a href="https://github.com/puq-ai/claude-meter/releases"><img src="https://img.shields.io/github/downloads/puq-ai/claude-meter/total?color=34C759" alt="다운로드 수"></a>
  <img src="https://img.shields.io/badge/macOS-14%2B-141413?logo=apple" alt="macOS 14+">
  <a href="LICENSE"><img src="https://img.shields.io/github/license/puq-ai/claude-meter?color=141413" alt="MIT 라이선스"></a>
</p>

ClaudeMeter는 Claude 사용량 한도(5시간 세션, 7일 기간, 모델별 주간 한도)를 메뉴 막대에 보여 주고 한도에 도달하기 전에 알려 주는 작은 macOS 앱입니다.

<p align="center">
  <a href="https://github.com/puq-ai/claude-meter/releases/latest"><picture><source media="(prefers-color-scheme: dark)" srcset=".github/assets/download/download-ko-dark.svg"><img src=".github/assets/download/download-ko-light.svg" alt="macOS용 다운로드" height="48"></picture></a>
</p>

<p align="center">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset=".github/assets/screenshots/hero-dark.png">
    <img src=".github/assets/screenshots/hero-light.png" alt="메뉴 막대 아래에 열린 ClaudeMeter. 5시간·7일 한도, 재설정까지 남은 시간, 7일 사용 내역 표시" width="830">
  </picture>
</p>

## 기능

- **모든 한도를 한곳에서**: 5시간 세션, 7일 기간, Opus 같은 모델별 주간 한도를 재설정까지 남은 시간과 함께 표시합니다.
- **7일 사용 내역**: 주간 사용량이 Claude Code와 그 밖의 용도에 어떻게 나뉘는지 보여 주며, 추가 사용량 카드도 켤 수 있습니다.
- **색으로 한눈에**: 50% 미만 초록, 75%까지 노랑, 90%까지 주황, 그 이상 빨강.
- **알림**: 75%, 90%, 95%에 도달할 때와 한도가 재설정될 때.
- **한도에 가까울수록 더 자주 갱신**하고, 재설정 직후에도 바로 다시 읽습니다.
- **CLI 없이도 사용 가능**: Claude Code를 쓰지 않는다면 claude.ai로 로그인하세요.
- **라이트, 다크 또는 시스템 테마**, 선택형 Dock 아이콘, 로그인 시 실행.

### 메뉴 막대

<p align="center">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset=".github/assets/screenshots/menubar-modes-dark.png">
    <img src=".github/assets/screenshots/menubar-modes-light.png" alt="메뉴 막대 스타일: Icon Only는 사용량 링, Compact는 퍼센트까지, Detailed는 5h: 38% | 7d: 57% 표시" width="830">
  </picture>
</p>

링은 5시간 한도를 나타내며, 5시간 한도가 없는 요금제에서는 7일 한도를 나타냅니다. 경고 삼각형은 다시 로그인해야 한다는 뜻입니다.

## 설치

1. [Releases](https://github.com/puq-ai/claude-meter/releases/latest)에서 `ClaudeMeter-<버전>.dmg`를 다운로드합니다.
2. 열어서 **ClaudeMeter**를 **응용 프로그램** 폴더로 드래그합니다.
3. 공증되지 않은 앱이라 macOS가 첫 실행을 차단합니다. 앱을 오른쪽 클릭해 **열기**를 선택하거나, **시스템 설정 → 개인정보 보호 및 보안**에서 **그래도 열기**를 클릭하세요.

macOS 14 Sonoma 이상이 필요하며 Apple 실리콘과 Intel에서 실행됩니다.

## 계정 연결

ClaudeMeter는 다음 중 하나로 사용량을 읽습니다. 둘 다 설정되어 있으면 Claude Code를 먼저 쓰고, claude.ai는 예비로 사용합니다.

**Claude Code CLI(권장).** [Claude Code](https://code.claude.com/docs/en/overview)를 사용한다면 `claude auth login`으로 한 번 로그인하세요. ClaudeMeter는 그 로그인 정보를 키체인에서 읽습니다.

**claude.ai.** 첫 화면에서 **Sign in with claude.ai**를 클릭해 로그인하세요. 세션은 ClaudeMeter 전용 키체인 항목에 저장됩니다.

## 설정

| 탭 | 항목 |
| --- | --- |
| General | Launch at Login, Show Model Limits, Show Usage Breakdown, Show Extra Usage, Show in Dock, Refresh Interval(30초~5분), claude.ai Fallback |
| Appearance | Display Mode(Icon Only, Compact, Detailed), Theme(Auto, Light, Dark) |
| Notifications | Enable Notifications 및 75%, 90%, 95% 알림별 스위치 |

## 개인정보 보호

ClaudeMeter에는 분석 도구나 텔레메트리가 없습니다. Anthropic과만 통신하며, Claude Code 로그인으로는 `api.anthropic.com`, 예비 경로로는 `claude.ai`에 연결합니다. Claude Code 자격 증명과 Claude Code가 `~/.claude.json`에 저장하는 한도 초기화 및 일시적인 한도 변경 정보는 읽기만 하고 바꾸지 않으며, claude.ai 세션은 키체인에 저장합니다.

## 문제 해결

**“Claude Code's sign-in has expired.”** Claude Code를 한 번 실행하면 로그인이 자동으로 갱신됩니다. Claude Code 없이 계속 갱신하려면 claude.ai를 연결하세요.

**패스키로 claude.ai 로그인이 완료되지 않음.** 패스키는 내장 창에서 작동하지 않습니다. 이메일로 로그인하거나 `sessionKey` 쿠키를 **Settings → General → claude.ai Fallback**에 붙여 넣으세요.

## 소스에서 빌드

Xcode 15 이상이 필요합니다.

```sh
git clone https://github.com/puq-ai/claude-meter.git
cd claude-meter
open ClaudeMeter.xcodeproj

# 테스트
xcodebuild test -project ClaudeMeter.xcodeproj -scheme ClaudeMeter -destination 'platform=macOS'

# DMG (필요: pip install dmgbuild)
./scripts/create-dmg.sh X.Y.Z
```

기여 방법은 [CONTRIBUTING.md](CONTRIBUTING.md)를 참고하세요.

## Built by puq.ai

<p>
  <a href="https://puq.ai"><picture><source media="(prefers-color-scheme: dark)" srcset=".github/assets/brand/built-by-puq-ai-dark.svg"><img src=".github/assets/brand/built-by-puq-ai-light.svg" alt="puq.ai" height="32"></picture></a><a href="https://puq.sh"><picture><source media="(prefers-color-scheme: dark)" srcset=".github/assets/brand/built-by-puq-code-dark.svg"><img src=".github/assets/brand/built-by-puq-code-light.svg" alt="puq code" height="32"></picture></a>
</p>

ClaudeMeter는 일상 업무를 위한 AI 워크플로를 만드는 [puq.ai](https://puq.ai)가 개발했습니다. 터미널에서 동작하는 코딩 에이전트 [puq code](https://puq.sh)도 저희가 만듭니다.

## 라이선스

[MIT](LICENSE). ClaudeMeter는 독립 프로젝트이며 Anthropic과 제휴하거나 승인을 받지 않았습니다.
