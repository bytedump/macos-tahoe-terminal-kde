<p align="center">
  <picture>
    <source media="(prefers-color-scheme: light)" srcset="../../assets/hero-light.png">
    <img src="../../assets/hero-dark.png" width="760" alt="macOS-Tahoe-Terminal für KDE Linux">
  </picture>
</p>

<h1 align="center">macOS-Tahoe-Terminal für KDE Linux</h1>

<p align="center">
  🇺🇸&nbsp;<a href="../../README.md">English</a> ·
  🇧🇷&nbsp;<a href="README.pt-BR.md">Português (Brasil)</a> ·
  🇪🇸&nbsp;<a href="README.es.md">Español</a> ·
  🇫🇷&nbsp;<a href="README.fr.md">Français</a> ·
  🇩🇪&nbsp;<b>Deutsch</b> ·
  🇮🇹&nbsp;<a href="README.it.md">Italiano</a> ·
  🇯🇵&nbsp;<a href="README.ja.md">日本語</a> ·
  🇨🇳&nbsp;<a href="README.zh-CN.md">简体中文</a> ·
  🇰🇷&nbsp;<a href="README.ko.md">한국어</a> ·
  🇷🇺&nbsp;<a href="README.ru.md">Русский</a>
</p>

<p align="center">
  <img alt="KDE Plasma" src="https://img.shields.io/badge/KDE-Plasma-1d99f3?logo=kde&logoColor=white">
  <img alt="Kitty" src="https://img.shields.io/badge/terminal-Kitty-7b5cff">
  <img alt="Bash" src="https://img.shields.io/badge/shell-Bash-4eaa25?logo=gnubash&logoColor=white">
  <img alt="Hack font" src="https://img.shields.io/badge/font-Hack-555555">
  <img alt="Light and Dark" src="https://img.shields.io/badge/appearance-light%20%2B%20dark-0b5cce">
  <img alt="10 languages" src="https://img.shields.io/badge/i18n-10%20languages-8957e5">
</p>
<p align="center">
  <a href="https://github.com/bytedump/macos-tahoe-terminal-kde/stargazers"><img alt="Stars" src="https://img.shields.io/github/stars/bytedump/macos-tahoe-terminal-kde?logo=github&style=flat"></a>
  <a href="https://github.com/bytedump/macos-tahoe-terminal-kde/commits"><img alt="Last commit" src="https://img.shields.io/github/last-commit/bytedump/macos-tahoe-terminal-kde?style=flat"></a>
  <a href="https://github.com/bytedump/macos-tahoe-terminal-kde/issues"><img alt="Issues" src="https://img.shields.io/github/issues/bytedump/macos-tahoe-terminal-kde?style=flat"></a>
  <a href="https://github.com/bytedump/macos-tahoe-terminal-kde/blob/main/LICENSE"><img alt="License: MIT" src="https://img.shields.io/badge/license-MIT-yellow"></a>
  <a href="https://github.com/bytedump/macos-tahoe-terminal-kde/pulls"><img alt="PRs welcome" src="https://img.shields.io/badge/PRs-welcome-brightgreen"></a>
  <a href="https://github.com/bytedump/macos-tahoe-terminal-kde/issues/new"><img alt="Report a bug" src="https://img.shields.io/badge/report-a%20bug-d73a4a?logo=github&logoColor=white"></a>
</p>

<p align="center">Der Look des macOS-Terminals für <b>Kitty</b> unter KDE: transluzentes Liquid-Glass-Fenster, eine Titelleiste mit Live-Fenstergröße und Ordnersymbole im Finder-Stil.</p>

<p align="center"><a href="#preview">Vorschau</a> · <a href="#demo">Demo</a> · <a href="#features">Funktionen</a> · <a href="#getting-started">Erste Schritte</a> · <a href="#files">Dateien</a> · <a href="#credits">Danksagung</a></p>

---

<a id="preview"></a>
## Vorschau

Dasselbe Terminal in beiden Darstellungen.

<table>
  <tr>
    <td align="center" width="50%"><img src="../../assets/screenshot-dark.png" alt="Dunkel"><br><sub><b>Dunkel</b></sub></td>
    <td align="center" width="50%"><img src="../../assets/screenshot-light.png" alt="Hell"><br><sub><b>Hell</b></sub></td>
  </tr>
</table>

<a id="demo"></a>
## Demo

<p align="center">
  <img src="../../assets/demo.gif" width="760" alt="Demo">
</p>

Ziehe an den Fensterrändern: Die Größe in der Titelleiste (Spalten × Zeilen) aktualisiert sich live.

<a id="features"></a>
## Funktionen

| | |
|---|---|
| Titelleiste mit Live-Größe | Zeigt Ordnersymbol, Ordnername, Shell und aktuelle Größe (<code>88×25</code>), aktualisiert beim Ändern der Fenstergröße. |
| Ordnersymbole im Finder-Stil | Desktop, Documents, Downloads, Public, Templates, Videos, Music und Pictures haben je ein farbiges Symbol. |
| Liquid-Glass-Fenster | Kitty mit <code>#1e1e1e</code> bei 0,85 Deckkraft und bei KWin angefordertem Weichzeichner. |
| macOS-Terminal-Gefühl | Prompt <code>user@host ~ %</code>, das <i>Last login … on console</i>-Banner, macOS-ANSI-Palette und Blockcursor. |
| Hell &amp; Dunkel | Sieht mit der Titelleiste in beiden Darstellungen gut aus. |
| <code>clear</code> wie unter macOS | Löscht auch den Scrollback, den das terminfo von Kitty sonst behielte. |
| Sicherer Installer | Idempotent, symlinkbasiert, sichert alles Ersetzte und ändert nur einen verwalteten Block in <code>~/.bashrc</code>. |
| SF-Pro-Bold-Fix | Eine Fontconfig-Regel, damit die Titelleiste SF Pro im echten Bold-Schnitt darstellt. |

<a id="getting-started"></a>
## Erste Schritte

### Voraussetzungen

- KDE Plasma (getestet unter KDE neon / Ubuntu und Fedora KDE)
- <code>kitty</code>, die Schrift <code>Hack</code>, Bash und Python 3
- Optional: SF Pro Display für die Titelleiste (nicht enthalten, siehe Danksagung)

### Installation

```bash
# KDE neon / Ubuntu
sudo apt install kitty fonts-hack

# Fedora KDE
sudo dnf install kitty source-foundry-hack-fonts

git clone https://github.com/bytedump/macos-tahoe-terminal-kde.git ~/macos-tahoe-terminal-kde
cd ~/macos-tahoe-terminal-kde
./install.sh
```

Öffne danach ein neues Terminal. KWin braucht für zwischengespeicherte Glyphen evtl. eine neue Sitzung.

### Rückgängig machen

Jede ersetzte Datei wird mit Zeitstempel gesichert:

```bash
ls ~/.local/state/terminal-macos-dotfiles/backups/
```

Lösche abschließend den Block zwischen <code># &gt;&gt;&gt; terminal-macos-dotfiles</code> und <code># &lt;&lt;&lt; terminal-macos-dotfiles</code> in <code>~/.bashrc</code> und entferne die vom Installer angelegten Symlinks.

<a id="files"></a>
## Dateien

| Datei | Aufgabe |
|---|---|
| `kitty/kitty.conf` | Schrift, Farben, Deckkraft, Weichzeichner und Cursor. |
| `bash/terminal-title.bash` | Prompt, Login-Banner, dynamischer Titel und <code>clear</code>. |
| `fontconfig/ + fonts/` | Farbige Ordnerglyphen und die SF-Pro-Bold-Regel. |
| `applications/kitty.desktop` | Starter mit dem Symbol <code>utilities-terminal</code>. |
| `install.sh` | Symlinks, Backups und der <code>.bashrc</code>-Block. |
| `scripts/make-gif.sh` | Wandelt eine Bildschirmaufnahme in <code>assets/demo.gif</code> um. |

<a id="credits"></a>
## Danksagung

- Begleitprojekt zu <a href="https://github.com/lestercorderomurillo/macos-tahoe-liquid-kde/">macOS Tahoe Shell for KDE Linux</a> von @lestercorderomurillo; der Header ist davon inspiriert.
- Ordner-Emoji-Grafik: <a href="https://github.com/twitter/twemoji">Twemoji</a>, © Twitter, Inc. und Mitwirkende, <a href="https://creativecommons.org/licenses/by/4.0/">CC BY 4.0</a>. Details in <a href="../../FONT_SOURCES.md">FONT_SOURCES.md</a>.
- Ordnerglyphen abgeleitet von den Symbolen aus <a href="https://github.com/lestercorderomurillo/macos-tahoe-liquid-kde/">macOS Tahoe for KDE Plasma</a>, das <a href="https://github.com/vinceliuice/MacTahoe-icon-theme">MacTahoe-icon-theme</a> von vinceliuice nennt (GPL-3.0-or-later).
- SF Pro ist nicht enthalten, da die Lizenz die Weitergabe untersagt; bitte separat installieren.
- macOS und Finder sind Marken von Apple Inc. Dieses Projekt steht in keiner Verbindung zu Apple und wird nicht von Apple unterstützt.

<a id="license"></a>
## Lizenz

Code, Skripte und Dokumentation: <a href="../../LICENSE">MIT</a>. Die Schrift <code>fonts/NotoColorEmojiFolder.ttf</code> wird unter GPL-3.0-or-later verteilt; siehe <a href="../../FONT_SOURCES.md">FONT_SOURCES.md</a>.

Issues und Pull Requests sind willkommen.
