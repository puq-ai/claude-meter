<p align="center">
  <a href="README.md">English</a> ·
  <b>Türkçe</b> ·
  <a href="README.zh-CN.md">简体中文</a> ·
  <a href="README.ja.md">日本語</a> ·
  <a href="README.ko.md">한국어</a> ·
  <a href="README.es.md">Español</a> ·
  <a href="README.de.md">Deutsch</a> ·
  <a href="README.fr.md">Français</a> ·
  <a href="README.pt-BR.md">Português</a>
</p>

<p align="center">
  <img src=".github/assets/banner/banner-tr.svg" alt="ClaudeMeter: Claude kullanım limitleriniz, anlık olarak menü çubuğunda." width="830">
</p>

<p align="center">
  <a href="https://github.com/puq-ai/claude-meter/releases/latest"><img src="https://img.shields.io/github/v/release/puq-ai/claude-meter?label=release&color=34C759" alt="Son sürüm"></a>
  <a href="https://github.com/puq-ai/claude-meter/releases"><img src="https://img.shields.io/github/downloads/puq-ai/claude-meter/total?color=34C759" alt="İndirmeler"></a>
  <img src="https://img.shields.io/badge/macOS-14%2B-141413?logo=apple" alt="macOS 14+">
  <a href="LICENSE"><img src="https://img.shields.io/github/license/puq-ai/claude-meter?color=141413" alt="MIT lisansı"></a>
</p>

ClaudeMeter, Claude kullanım limitlerinizi (5 saatlik oturum, 7 günlük pencere ve model bazlı haftalık limitler) menü çubuğunda gösteren ve limite ulaşmadan sizi uyaran küçük bir macOS uygulamasıdır.

<p align="center">
  <a href="https://github.com/puq-ai/claude-meter/releases/latest"><picture><source media="(prefers-color-scheme: dark)" srcset=".github/assets/download/download-tr-dark.svg"><img src=".github/assets/download/download-tr-light.svg" alt="macOS için indir" height="48"></picture></a>
</p>

<p align="center">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset=".github/assets/screenshots/hero-dark.png">
    <img src=".github/assets/screenshots/hero-light.png" alt="Menü çubuğunun altında açık ClaudeMeter: 5 saatlik ve 7 günlük limitler, sıfırlanma geri sayımları ve 7 günlük dağılım" width="830">
  </picture>
</p>

## Özellikler

- **Tüm limitler tek yerde:** 5 saatlik oturum, 7 günlük pencere ve Opus gibi model bazlı haftalık limitler; her biri sıfırlanmaya kalan süreyle.
- **7 günlük dağılım:** haftalık kullanımınızın Claude Code ile geri kalanı arasında nasıl bölündüğü; isteğe bağlı ek kullanım kartıyla birlikte.
- **Tek bakışta renk:** %50 altı yeşil, %75'e kadar sarı, %90'a kadar turuncu, üstü kırmızı.
- **Bildirimler:** %75, %90 ve %95'te, ayrıca bir limit sıfırlandığında.
- **Limite yaklaştıkça daha sık güncelleme**, her sıfırlanmanın hemen ardından da yeni okuma.
- **CLI şart değil:** Claude Code kullanmıyorsanız claude.ai ile giriş yapın.
- **Açık, koyu ya da sistem teması**, isteğe bağlı Dock simgesi ve girişte başlatma.

### Menü çubuğu

<p align="center">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset=".github/assets/screenshots/menubar-modes-dark.png">
    <img src=".github/assets/screenshots/menubar-modes-light.png" alt="Menü çubuğu stilleri: Icon Only kullanım halkasını, Compact ayrıca yüzdeyi, Detailed ise 5h: 38% | 7d: 57% gösterir" width="830">
  </picture>
</p>

Halka 5 saatlik limiti izler; 5 saatlik limiti olmayan planlarda 7 günlük limiti. Uyarı üçgeni, yeniden giriş yapmanız gerektiği anlamına gelir.

## Kurulum

1. [Releases](https://github.com/puq-ai/claude-meter/releases/latest) sayfasından `ClaudeMeter-<sürüm>.dmg` dosyasını indirin.
2. Açın ve **ClaudeMeter**'ı **Uygulamalar** klasörüne sürükleyin.
3. Uygulama notarize edilmediği için macOS ilk açılışı engeller. Uygulamaya sağ tıklayıp **Aç**'ı seçin ya da **Sistem Ayarları → Gizlilik ve Güvenlik** bölümünde **Yine de Aç**'a tıklayın.

macOS 14 Sonoma veya üstü gerekir; Apple silicon ve Intel'de çalışır.

## Hesabınızı bağlayın

ClaudeMeter kullanımınızı bunlardan biriyle okur. İkisi de kuruluysa önce Claude Code'u kullanır, gerekirse claude.ai'ye geçer.

**Claude Code CLI (önerilen).** [Claude Code](https://code.claude.com/docs/en/overview) kullanıyorsanız `claude auth login` ile bir kez giriş yapın. ClaudeMeter bu girişi Anahtar Zinciri'nden okur.

**claude.ai.** İlk ekranda **Sign in with claude.ai**'a tıklayıp giriş yapın. ClaudeMeter oturumu kendi Anahtar Zinciri kaydında saklar.

## Ayarlar

| Sekme | Seçenekler |
| --- | --- |
| General | Launch at Login, Show Model Limits, Show Usage Breakdown, Show Extra Usage, Show in Dock, Refresh Interval (30 saniyeden 5 dakikaya), claude.ai Fallback |
| Appearance | Display Mode (Icon Only, Compact, Detailed), Theme (Auto, Light, Dark) |
| Notifications | Enable Notifications ve her uyarı için ayrı anahtar: %75, %90, %95 |

## Gizlilik

ClaudeMeter'da analitik ya da telemetri yoktur. Yalnızca Anthropic ile konuşur: Claude Code girişiyle `api.anthropic.com`, yedek yol için `claude.ai`. Claude Code kimlik bilgisini ve Claude Code'un `~/.claude.json` dosyasında sakladığı limit sıfırlama haklarıyla geçici limit değişikliklerini okur ama asla değiştirmez; claude.ai oturumunu Anahtar Zinciri'nde saklar.

## Sorun giderme

**“Claude Code's sign-in has expired.”** Claude Code'u bir kez açın; girişi kendisi yeniler. Ya da Claude Code olmadan da güncel kalmak için claude.ai'yi bağlayın.

**Passkey ile claude.ai girişi tamamlanmıyor.** Passkey'ler gömülü pencerede çalışmaz. E-postayla giriş yapın ya da `sessionKey` çerezinizi **Settings → General → claude.ai Fallback** altına yapıştırın.

## Kaynaktan derleme

Xcode 15 veya üstü gerekir.

```sh
git clone https://github.com/puq-ai/claude-meter.git
cd claude-meter
open ClaudeMeter.xcodeproj

# Testler
xcodebuild test -project ClaudeMeter.xcodeproj -scheme ClaudeMeter -destination 'platform=macOS'

# DMG (gerekli: pip install dmgbuild)
./scripts/create-dmg.sh X.Y.Z
```

Katkıda bulunmak için [CONTRIBUTING.md](CONTRIBUTING.md) dosyasına bakın.

## Built by puq.ai

<p>
  <a href="https://puq.ai"><picture><source media="(prefers-color-scheme: dark)" srcset=".github/assets/brand/built-by-puq-ai-dark.svg"><img src=".github/assets/brand/built-by-puq-ai-light.svg" alt="puq.ai" height="32"></picture></a><a href="https://puq.sh"><picture><source media="(prefers-color-scheme: dark)" srcset=".github/assets/brand/built-by-puq-code-dark.svg"><img src=".github/assets/brand/built-by-puq-code-light.svg" alt="puq code" height="32"></picture></a>
</p>

ClaudeMeter, günlük operasyonlar için yapay zekâ destekli iş akışları sunan [puq.ai](https://puq.ai) tarafından geliştirildi. Terminalinizde çalışan kodlama ajanı [puq code](https://puq.sh) da bizim.

## Lisans

[MIT](LICENSE). ClaudeMeter bağımsız bir projedir; Anthropic ile bağlantılı değildir ve Anthropic tarafından onaylanmamıştır.
