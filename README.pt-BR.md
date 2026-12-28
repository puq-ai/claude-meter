<p align="center">
  <a href="README.md">English</a> ·
  <a href="README.tr.md">Türkçe</a> ·
  <a href="README.zh-CN.md">简体中文</a> ·
  <a href="README.ja.md">日本語</a> ·
  <a href="README.ko.md">한국어</a> ·
  <a href="README.es.md">Español</a> ·
  <a href="README.de.md">Deutsch</a> ·
  <a href="README.fr.md">Français</a> ·
  <b>Português</b>
</p>

<p align="center">
  <img src=".github/assets/banner/banner-pt-BR.svg" alt="ClaudeMeter: seus limites de uso do Claude, ao vivo na barra de menus." width="830">
</p>

<p align="center">
  <a href="https://github.com/puq-ai/claude-meter/releases/latest"><img src="https://img.shields.io/github/v/release/puq-ai/claude-meter?label=release&color=34C759" alt="Versão mais recente"></a>
  <a href="https://github.com/puq-ai/claude-meter/releases"><img src="https://img.shields.io/github/downloads/puq-ai/claude-meter/total?color=34C759" alt="Downloads"></a>
  <img src="https://img.shields.io/badge/macOS-14%2B-141413?logo=apple" alt="macOS 14+">
  <a href="LICENSE"><img src="https://img.shields.io/github/license/puq-ai/claude-meter?color=141413" alt="Licença MIT"></a>
</p>

O ClaudeMeter é um pequeno app de barra de menus para macOS que mostra seus limites de uso do Claude (a sessão de 5 horas, a janela de 7 dias e os limites semanais por modelo) e avisa antes que você os atinja.

<p align="center">
  <a href="https://github.com/puq-ai/claude-meter/releases/latest"><picture><source media="(prefers-color-scheme: dark)" srcset=".github/assets/download/download-pt-BR-dark.svg"><img src=".github/assets/download/download-pt-BR-light.svg" alt="Baixar para macOS" height="48"></picture></a>
</p>

<p align="center">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset=".github/assets/screenshots/hero-dark.png">
    <img src=".github/assets/screenshots/hero-light.png" alt="ClaudeMeter aberto sob a barra de menus, com os limites de 5 horas e 7 dias, a contagem regressiva até o reinício e a divisão de 7 dias" width="830">
  </picture>
</p>

## Recursos

- **Todos os limites em um só lugar:** a sessão de 5 horas, a janela de 7 dias e os limites semanais por modelo, como o Opus, cada um com contagem regressiva até o reinício.
- **Divisão de 7 dias** do seu uso semanal entre o Claude Code e o resto, com um cartão opcional de uso extra.
- **Cor em um relance:** verde abaixo de 50%, amarelo até 75%, laranja até 90% e vermelho acima disso.
- **Notificações** em 75%, 90% e 95%, e quando um limite é reiniciado.
- **Atualiza com mais frequência perto de um limite** e faz uma nova leitura logo após cada reinício.
- **CLI opcional:** entre com o claude.ai se você não usa o Claude Code.
- **Tema claro, escuro ou do sistema**, ícone opcional no Dock e abertura ao iniciar a sessão.

### Barra de menus

<p align="center">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset=".github/assets/screenshots/menubar-modes-dark.png">
    <img src=".github/assets/screenshots/menubar-modes-light.png" alt="Estilos da barra de menus: Icon Only mostra um anel de uso, Compact acrescenta a porcentagem e Detailed mostra 5h: 38% | 7d: 57%" width="830">
  </picture>
</p>

O anel acompanha o limite de 5 horas, ou o de 7 dias nos planos sem limite de 5 horas. Um triângulo de alerta indica que você precisa entrar novamente.

## Instalação

1. Baixe `ClaudeMeter-<versão>.dmg` em [Releases](https://github.com/puq-ai/claude-meter/releases/latest).
2. Abra e arraste o **ClaudeMeter** para **Aplicativos**.
3. O app não é notarizado, então o macOS bloqueia a primeira abertura. Clique com o botão direito no app e escolha **Abrir**, ou clique em **Abrir Mesmo Assim** em **Ajustes do Sistema → Privacidade e Segurança**.

Requer macOS 14 Sonoma ou posterior, em Apple silicon ou Intel.

## Conecte sua conta

O ClaudeMeter lê seu uso por uma destas opções. Com as duas configuradas, ele usa primeiro o Claude Code e recorre ao claude.ai como alternativa.

**Claude Code CLI (recomendado).** Se você usa o [Claude Code](https://code.claude.com/docs/en/overview), entre uma vez com `claude auth login`. O ClaudeMeter lê esse login no seu Porta-Chaves.

**claude.ai.** Clique em **Sign in with claude.ai** na primeira tela e entre. O ClaudeMeter guarda a sessão em um item próprio do Porta-Chaves.

## Ajustes

| Aba | Opções |
| --- | --- |
| General | Launch at Login, Show Model Limits, Show Usage Breakdown, Show Extra Usage, Show in Dock, Refresh Interval (de 30 segundos a 5 minutos), claude.ai Fallback |
| Appearance | Display Mode (Icon Only, Compact, Detailed), Theme (Auto, Light, Dark) |
| Notifications | Enable Notifications e uma chave para cada alerta: 75%, 90%, 95% |

## Privacidade

O ClaudeMeter não tem análises nem telemetria. Ele só se comunica com a Anthropic: `api.anthropic.com` com o seu login do Claude Code e `claude.ai` para a alternativa. Ele lê a credencial do Claude Code, e as redefinições e mudanças temporárias de limites que o Claude Code guarda em `~/.claude.json`, sem nunca alterá-las, e guarda a sessão do claude.ai no seu Porta-Chaves.

## Solução de problemas

**“Claude Code's sign-in has expired.”** Abra o Claude Code uma vez; ele renova o login sozinho. Ou conecte o claude.ai para continuar atualizando o uso sem ele.

**O login no claude.ai com passkey não conclui.** Passkeys não funcionam em uma janela incorporada. Entre com e-mail ou cole o cookie `sessionKey` em **Settings → General → claude.ai Fallback**.

## Compilar a partir do código

Requer Xcode 15 ou posterior.

```sh
git clone https://github.com/puq-ai/claude-meter.git
cd claude-meter
open ClaudeMeter.xcodeproj

# Testes
xcodebuild test -project ClaudeMeter.xcodeproj -scheme ClaudeMeter -destination 'platform=macOS'

# DMG (requer: pip install dmgbuild)
./scripts/create-dmg.sh X.Y.Z
```

Para contribuir, veja [CONTRIBUTING.md](CONTRIBUTING.md).

## Built by puq.ai

<p>
  <a href="https://puq.ai"><picture><source media="(prefers-color-scheme: dark)" srcset=".github/assets/brand/built-by-puq-ai-dark.svg"><img src=".github/assets/brand/built-by-puq-ai-light.svg" alt="puq.ai" height="32"></picture></a><a href="https://puq.sh"><picture><source media="(prefers-color-scheme: dark)" srcset=".github/assets/brand/built-by-puq-code-dark.svg"><img src=".github/assets/brand/built-by-puq-code-light.svg" alt="puq code" height="32"></picture></a>
</p>

O ClaudeMeter é feito pela [puq.ai](https://puq.ai), fluxos de trabalho com IA para as operações do dia a dia. Também fazemos o [puq code](https://puq.sh), um agente de programação que vive no seu terminal.

## Licença

[MIT](LICENSE). O ClaudeMeter é um projeto independente, sem afiliação ou endosso da Anthropic.
