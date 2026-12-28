<p align="center">
  <a href="README.md">English</a> ·
  <a href="README.tr.md">Türkçe</a> ·
  <a href="README.zh-CN.md">简体中文</a> ·
  <a href="README.ja.md">日本語</a> ·
  <a href="README.ko.md">한국어</a> ·
  <a href="README.es.md">Español</a> ·
  <a href="README.de.md">Deutsch</a> ·
  <b>Français</b> ·
  <a href="README.pt-BR.md">Português</a>
</p>

<p align="center">
  <img src=".github/assets/banner/banner-fr.svg" alt="ClaudeMeter : vos limites d’utilisation de Claude, en direct dans la barre des menus." width="830">
</p>

<p align="center">
  <a href="https://github.com/puq-ai/claude-meter/releases/latest"><img src="https://img.shields.io/github/v/release/puq-ai/claude-meter?label=release&color=34C759" alt="Dernière version"></a>
  <a href="https://github.com/puq-ai/claude-meter/releases"><img src="https://img.shields.io/github/downloads/puq-ai/claude-meter/total?color=34C759" alt="Téléchargements"></a>
  <img src="https://img.shields.io/badge/macOS-14%2B-141413?logo=apple" alt="macOS 14+">
  <a href="LICENSE"><img src="https://img.shields.io/github/license/puq-ai/claude-meter?color=141413" alt="Licence MIT"></a>
</p>

ClaudeMeter est une petite app de barre des menus pour macOS qui affiche vos limites d’utilisation de Claude (la session de 5 heures, la fenêtre de 7 jours et les limites hebdomadaires par modèle) et vous prévient avant que vous ne les atteigniez.

<p align="center">
  <a href="https://github.com/puq-ai/claude-meter/releases/latest"><picture><source media="(prefers-color-scheme: dark)" srcset=".github/assets/download/download-fr-dark.svg"><img src=".github/assets/download/download-fr-light.svg" alt="Télécharger pour macOS" height="48"></picture></a>
</p>

<p align="center">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset=".github/assets/screenshots/hero-dark.png">
    <img src=".github/assets/screenshots/hero-light.png" alt="ClaudeMeter ouvert sous la barre des menus, avec les limites de 5 heures et de 7 jours, le compte à rebours avant réinitialisation et la répartition sur 7 jours" width="830">
  </picture>
</p>

## Fonctionnalités

- **Toutes les limites au même endroit :** la session de 5 heures, la fenêtre de 7 jours et les limites hebdomadaires par modèle comme Opus, chacune avec un compte à rebours jusqu’à sa réinitialisation.
- **Répartition sur 7 jours** de votre utilisation hebdomadaire entre Claude Code et le reste, avec une carte optionnelle pour l’utilisation supplémentaire.
- **La couleur d’un coup d’œil :** vert sous 50 %, jaune jusqu’à 75 %, orange jusqu’à 90 %, rouge au-delà.
- **Notifications** à 75 %, 90 % et 95 %, et à la réinitialisation d’une limite.
- **Mises à jour plus fréquentes près d’une limite**, et une nouvelle lecture juste après chaque réinitialisation.
- **Pas besoin de la CLI :** connectez-vous avec claude.ai si vous n’utilisez pas Claude Code.
- **Thème clair, sombre ou système**, icône du Dock optionnelle, lancement à l’ouverture de session.

### Barre des menus

<p align="center">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset=".github/assets/screenshots/menubar-modes-dark.png">
    <img src=".github/assets/screenshots/menubar-modes-light.png" alt="Styles de la barre des menus : Icon Only affiche un anneau d’utilisation, Compact ajoute le pourcentage, Detailed affiche 5h: 38% | 7d: 57%" width="830">
  </picture>
</p>

L’anneau suit la limite de 5 heures, ou celle de 7 jours pour les forfaits qui n’en ont pas. Un triangle d’avertissement signifie que vous devez vous reconnecter.

## Installation

1. Téléchargez `ClaudeMeter-<version>.dmg` depuis [Releases](https://github.com/puq-ai/claude-meter/releases/latest).
2. Ouvrez-le et glissez **ClaudeMeter** dans **Applications**.
3. L’app n’est pas notarisée, donc macOS bloque le premier lancement. Faites un clic droit sur l’app et choisissez **Ouvrir**, ou cliquez sur **Ouvrir quand même** dans **Réglages Système → Confidentialité et sécurité**.

Nécessite macOS 14 Sonoma ou ultérieur, sur Apple silicon ou Intel.

## Connecter votre compte

ClaudeMeter lit votre utilisation par l’un de ces moyens. Si les deux sont configurés, il utilise d’abord Claude Code et se rabat sur claude.ai.

**Claude Code CLI (recommandé).** Si vous utilisez [Claude Code](https://code.claude.com/docs/en/overview), connectez-vous une fois avec `claude auth login`. ClaudeMeter lit cette connexion dans votre trousseau.

**claude.ai.** Cliquez sur **Sign in with claude.ai** au premier écran et connectez-vous. ClaudeMeter conserve la session dans son propre élément du trousseau.

## Réglages

| Onglet | Options |
| --- | --- |
| General | Launch at Login, Show Model Limits, Show Usage Breakdown, Show Extra Usage, Show in Dock, Refresh Interval (de 30 secondes à 5 minutes), claude.ai Fallback |
| Appearance | Display Mode (Icon Only, Compact, Detailed), Theme (Auto, Light, Dark) |
| Notifications | Enable Notifications et un interrupteur par alerte : 75 %, 90 %, 95 % |

## Confidentialité

ClaudeMeter n’a ni analyse ni télémétrie. Il ne communique qu’avec Anthropic : `api.anthropic.com` avec votre connexion Claude Code, et `claude.ai` pour le repli. Il lit l’identifiant Claude Code, ainsi que les réinitialisations et les changements temporaires de limites que Claude Code enregistre dans `~/.claude.json`, sans jamais les modifier, et conserve une session claude.ai dans votre trousseau.

## Dépannage

**« Claude Code's sign-in has expired. »** Ouvrez Claude Code une fois ; il renouvelle la connexion de lui-même. Ou connectez claude.ai pour que l’utilisation reste à jour sans lui.

**Une clé d’accès (passkey) ne termine pas la connexion claude.ai.** Les clés d’accès ne fonctionnent pas dans une fenêtre intégrée. Connectez-vous par e-mail, ou collez le cookie `sessionKey` dans **Settings → General → claude.ai Fallback**.

## Compiler depuis les sources

Nécessite Xcode 15 ou ultérieur.

```sh
git clone https://github.com/puq-ai/claude-meter.git
cd claude-meter
open ClaudeMeter.xcodeproj

# Tests
xcodebuild test -project ClaudeMeter.xcodeproj -scheme ClaudeMeter -destination 'platform=macOS'

# DMG (nécessite : pip install dmgbuild)
./scripts/create-dmg.sh X.Y.Z
```

Pour contribuer, consultez [CONTRIBUTING.md](CONTRIBUTING.md).

## Built by puq.ai

<p>
  <a href="https://puq.ai"><picture><source media="(prefers-color-scheme: dark)" srcset=".github/assets/brand/built-by-puq-ai-dark.svg"><img src=".github/assets/brand/built-by-puq-ai-light.svg" alt="puq.ai" height="32"></picture></a><a href="https://puq.sh"><picture><source media="(prefers-color-scheme: dark)" srcset=".github/assets/brand/built-by-puq-code-dark.svg"><img src=".github/assets/brand/built-by-puq-code-light.svg" alt="puq code" height="32"></picture></a>
</p>

ClaudeMeter est conçu par [puq.ai](https://puq.ai), des workflows propulsés par l’IA pour les opérations du quotidien. Nous faisons aussi [puq code](https://puq.sh), un agent de code qui vit dans votre terminal.

## Licence

[MIT](LICENSE). ClaudeMeter est un projet indépendant, ni affilié à Anthropic ni approuvé par Anthropic.
