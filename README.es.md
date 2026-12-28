<p align="center">
  <a href="README.md">English</a> ·
  <a href="README.tr.md">Türkçe</a> ·
  <a href="README.zh-CN.md">简体中文</a> ·
  <a href="README.ja.md">日本語</a> ·
  <a href="README.ko.md">한국어</a> ·
  <b>Español</b> ·
  <a href="README.de.md">Deutsch</a> ·
  <a href="README.fr.md">Français</a> ·
  <a href="README.pt-BR.md">Português</a>
</p>

<p align="center">
  <img src=".github/assets/banner/banner-es.svg" alt="ClaudeMeter: tus límites de uso de Claude, en tiempo real en la barra de menús." width="830">
</p>

<p align="center">
  <a href="https://github.com/puq-ai/claude-meter/releases/latest"><img src="https://img.shields.io/github/v/release/puq-ai/claude-meter?label=release&color=34C759" alt="Última versión"></a>
  <a href="https://github.com/puq-ai/claude-meter/releases"><img src="https://img.shields.io/github/downloads/puq-ai/claude-meter/total?color=34C759" alt="Descargas"></a>
  <img src="https://img.shields.io/badge/macOS-14%2B-141413?logo=apple" alt="macOS 14+">
  <a href="LICENSE"><img src="https://img.shields.io/github/license/puq-ai/claude-meter?color=141413" alt="Licencia MIT"></a>
</p>

ClaudeMeter es una pequeña app para la barra de menús de macOS que muestra tus límites de uso de Claude (la sesión de 5 horas, la ventana de 7 días y los límites semanales por modelo) y te avisa antes de alcanzarlos.

<p align="center">
  <a href="https://github.com/puq-ai/claude-meter/releases/latest"><picture><source media="(prefers-color-scheme: dark)" srcset=".github/assets/download/download-es-dark.svg"><img src=".github/assets/download/download-es-light.svg" alt="Descargar para macOS" height="48"></picture></a>
</p>

<p align="center">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset=".github/assets/screenshots/hero-dark.png">
    <img src=".github/assets/screenshots/hero-light.png" alt="ClaudeMeter abierto bajo la barra de menús, con los límites de 5 horas y 7 días, la cuenta atrás hasta su reinicio y el desglose de 7 días" width="830">
  </picture>
</p>

## Funciones

- **Todos los límites en un sitio:** la sesión de 5 horas, la ventana de 7 días y los límites semanales por modelo como Opus, cada uno con la cuenta atrás hasta su reinicio.
- **Desglose de 7 días** de cómo se reparte tu uso semanal entre Claude Code y lo demás, más una tarjeta opcional de uso adicional.
- **Color de un vistazo:** verde por debajo del 50 %, amarillo hasta el 75 %, naranja hasta el 90 % y rojo por encima.
- **Notificaciones** al 75 %, 90 % y 95 %, y cuando un límite se reinicia.
- **Actualiza más a menudo cerca de un límite** y vuelve a leer justo después de cada reinicio.
- **Sin CLI obligatoria:** inicia sesión con claude.ai si no usas Claude Code.
- **Tema claro, oscuro o del sistema**, icono opcional en el Dock e inicio al arrancar la sesión.

### Barra de menús

<p align="center">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset=".github/assets/screenshots/menubar-modes-dark.png">
    <img src=".github/assets/screenshots/menubar-modes-light.png" alt="Estilos de la barra de menús: Icon Only muestra un anillo de uso, Compact añade el porcentaje y Detailed muestra 5h: 38% | 7d: 57%" width="830">
  </picture>
</p>

El anillo sigue el límite de 5 horas, o el de 7 días en los planes que no lo tienen. Un triángulo de aviso significa que debes volver a iniciar sesión.

## Instalación

1. Descarga `ClaudeMeter-<versión>.dmg` desde [Releases](https://github.com/puq-ai/claude-meter/releases/latest).
2. Ábrelo y arrastra **ClaudeMeter** a **Aplicaciones**.
3. La app no está notarizada, así que macOS bloquea el primer arranque. Haz clic derecho en la app y elige **Abrir**, o pulsa **Abrir igualmente** en **Ajustes del Sistema → Privacidad y seguridad**.

Requiere macOS 14 Sonoma o posterior, en Apple silicon o Intel.

## Conecta tu cuenta

ClaudeMeter lee tu uso a través de una de estas opciones. Si tienes ambas, usa primero Claude Code y recurre a claude.ai como alternativa.

**Claude Code CLI (recomendado).** Si usas [Claude Code](https://code.claude.com/docs/en/overview), inicia sesión una vez con `claude auth login`. ClaudeMeter toma ese inicio de sesión de tu llavero.

**claude.ai.** Pulsa **Sign in with claude.ai** en la primera pantalla e inicia sesión. ClaudeMeter guarda la sesión en su propio elemento del llavero.

## Ajustes

| Pestaña | Opciones |
| --- | --- |
| General | Launch at Login, Show Model Limits, Show Usage Breakdown, Show Extra Usage, Show in Dock, Refresh Interval (de 30 segundos a 5 minutos), claude.ai Fallback |
| Appearance | Display Mode (Icon Only, Compact, Detailed), Theme (Auto, Light, Dark) |
| Notifications | Enable Notifications y un interruptor para cada aviso: 75 %, 90 %, 95 % |

## Privacidad

ClaudeMeter no tiene analítica ni telemetría. Solo se comunica con Anthropic: `api.anthropic.com` con tu inicio de sesión de Claude Code y `claude.ai` para la alternativa. Lee la credencial de Claude Code, y los restablecimientos y cambios temporales de límites que Claude Code guarda en `~/.claude.json`, sin modificarlos nunca, y guarda la sesión de claude.ai en tu llavero.

## Solución de problemas

**«Claude Code's sign-in has expired.»** Abre Claude Code una vez; renueva el inicio de sesión por sí solo. O conecta claude.ai para seguir actualizando el uso sin él.

**Una passkey no completa el inicio de sesión en claude.ai.** Las passkeys no funcionan en una ventana integrada. Inicia sesión con tu correo, o pega la cookie `sessionKey` en **Settings → General → claude.ai Fallback**.

## Compilar desde el código

Requiere Xcode 15 o posterior.

```sh
git clone https://github.com/puq-ai/claude-meter.git
cd claude-meter
open ClaudeMeter.xcodeproj

# Pruebas
xcodebuild test -project ClaudeMeter.xcodeproj -scheme ClaudeMeter -destination 'platform=macOS'

# DMG (requiere: pip install dmgbuild)
./scripts/create-dmg.sh X.Y.Z
```

Para contribuir, consulta [CONTRIBUTING.md](CONTRIBUTING.md).

## Built by puq.ai

<p>
  <a href="https://puq.ai"><picture><source media="(prefers-color-scheme: dark)" srcset=".github/assets/brand/built-by-puq-ai-dark.svg"><img src=".github/assets/brand/built-by-puq-ai-light.svg" alt="puq.ai" height="32"></picture></a><a href="https://puq.sh"><picture><source media="(prefers-color-scheme: dark)" srcset=".github/assets/brand/built-by-puq-code-dark.svg"><img src=".github/assets/brand/built-by-puq-code-light.svg" alt="puq code" height="32"></picture></a>
</p>

ClaudeMeter está hecho por [puq.ai](https://puq.ai), flujos de trabajo con IA para las operaciones del día a día. También hacemos [puq code](https://puq.sh), un agente de programación que vive en tu terminal.

## Licencia

[MIT](LICENSE). ClaudeMeter es un proyecto independiente, sin afiliación ni respaldo de Anthropic.
