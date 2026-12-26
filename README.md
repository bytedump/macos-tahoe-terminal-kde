<p align="center">
  <picture>
    <source media="(prefers-color-scheme: light)" srcset="assets/hero-light.png">
    <img src="assets/hero-dark.png" width="760" alt="macOS Tahoe Terminal for KDE Linux">
  </picture>
</p>

<h1 align="center">macOS Tahoe Terminal for KDE Linux</h1>

<p align="center">
  🇺🇸&nbsp;<b>English</b> ·
  🇧🇷&nbsp;<a href="docs/i18n/README.pt-BR.md">Português (Brasil)</a> ·
  🇪🇸&nbsp;<a href="docs/i18n/README.es.md">Español</a> ·
  🇫🇷&nbsp;<a href="docs/i18n/README.fr.md">Français</a> ·
  🇩🇪&nbsp;<a href="docs/i18n/README.de.md">Deutsch</a> ·
  🇮🇹&nbsp;<a href="docs/i18n/README.it.md">Italiano</a> ·
  🇯🇵&nbsp;<a href="docs/i18n/README.ja.md">日本語</a> ·
  🇨🇳&nbsp;<a href="docs/i18n/README.zh-CN.md">简体中文</a> ·
  🇰🇷&nbsp;<a href="docs/i18n/README.ko.md">한국어</a> ·
  🇷🇺&nbsp;<a href="docs/i18n/README.ru.md">Русский</a>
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

<p align="center">A macOS Terminal look for <b>Kitty</b> on KDE: a translucent liquid-glass window, a title bar that tracks the window size live, and Finder-style folder icons.</p>

<p align="center"><a href="#preview">Preview</a> · <a href="#demo">Demo</a> · <a href="#features">Features</a> · <a href="#getting-started">Getting started</a> · <a href="#files">Files</a> · <a href="#credits">Credits</a></p>

---

<a id="preview"></a>
## Preview

The same terminal in both appearances.

<table>
  <tr>
    <td align="center" width="50%"><img src="assets/screenshot-dark.png" alt="Dark"><br><sub><b>Dark</b></sub></td>
    <td align="center" width="50%"><img src="assets/screenshot-light.png" alt="Light"><br><sub><b>Light</b></sub></td>
  </tr>
</table>

<a id="demo"></a>
## Demo

<p align="center">
  <img src="assets/demo.gif" width="760" alt="Demo">
</p>

Drag the window edges: the size in the title bar (columns × rows) updates live.

<a id="features"></a>
## Features

| | |
|---|---|
| Live-size title bar | Shows folder icon, folder name, shell and the current size (<code>88×25</code>), refreshed while you resize. |
| Finder-style folder icons | Desktop, Documents, Downloads, Public, Templates, Videos, Music and Pictures get their own colored glyph. |
| Liquid-glass window | Kitty with <code>#1e1e1e</code> at 0.85 opacity and blur requested from KWin. |
| macOS Terminal feel | <code>user@host ~ %</code> prompt, the <i>Last login … on console</i> banner, macOS ANSI palette and a block cursor. |
| Light &amp; Dark | Looks right with the title bar in both appearances. |
| <code>clear</code> like on macOS | Also wipes the scrollback, which Kitty's terminfo would otherwise keep. |
| Safe installer | Idempotent, symlink-based, backs up everything it replaces and only edits a managed block in <code>~/.bashrc</code>. |
| SF Pro Bold fix | A Fontconfig rule so the title bar renders SF Pro in its real Bold weight. |

<a id="getting-started"></a>
## Getting started

### Requirements

- KDE Plasma (tested on KDE neon / Ubuntu and Fedora KDE)
- <code>kitty</code>, the <code>Hack</code> font, Bash and Python 3
- Optional: SF Pro Display for the title bar (not bundled, see Credits)

### Install

```bash
# KDE neon / Ubuntu
sudo apt install kitty fonts-hack

# Fedora KDE
sudo dnf install kitty source-foundry-hack-fonts

git clone https://github.com/bytedump/macos-tahoe-terminal-kde.git ~/macos-tahoe-terminal-kde
cd ~/macos-tahoe-terminal-kde
./install.sh
```

Open a new terminal when it finishes. KWin may need a new session to reload cached glyphs.

### Revert

Every replaced file is backed up with a timestamp:

```bash
ls ~/.local/state/terminal-macos-dotfiles/backups/
```

To finish, delete the block between <code># &gt;&gt;&gt; terminal-macos-dotfiles</code> and <code># &lt;&lt;&lt; terminal-macos-dotfiles</code> in <code>~/.bashrc</code> and remove the symlinks the installer created.

<a id="files"></a>
## Files

| File | What it does |
|---|---|
| `kitty/kitty.conf` | Font, colors, opacity, blur and cursor. |
| `bash/terminal-title.bash` | Prompt, login banner, dynamic title and <code>clear</code>. |
| `fontconfig/ + fonts/` | Colored folder glyphs and the SF Pro Bold rule. |
| `applications/kitty.desktop` | Launcher using the <code>utilities-terminal</code> icon. |
| `install.sh` | Symlinks, backups and the <code>.bashrc</code> block. |
| `scripts/make-gif.sh` | Turns a screen recording into <code>assets/demo.gif</code>. |

<a id="credits"></a>
## Credits

- Companion to <a href="https://github.com/lestercorderomurillo/macos-tahoe-liquid-kde/">macOS Tahoe Shell for KDE Linux</a> by @lestercorderomurillo; the header is inspired by that project.
- Folder emoji art: <a href="https://github.com/twitter/twemoji">Twemoji</a>, © Twitter, Inc. and contributors, <a href="https://creativecommons.org/licenses/by/4.0/">CC BY 4.0</a>. Details in <a href="FONT_SOURCES.md">FONT_SOURCES.md</a>.
- Folder glyphs derived from the icons bundled with <a href="https://github.com/lestercorderomurillo/macos-tahoe-liquid-kde/">macOS Tahoe for KDE Plasma</a>, which credits <a href="https://github.com/vinceliuice/MacTahoe-icon-theme">MacTahoe-icon-theme</a> by vinceliuice (GPL-3.0-or-later).
- SF Pro is not included because its license forbids redistribution; install it separately.
- macOS and Finder are trademarks of Apple Inc. This project is not affiliated with or endorsed by Apple.

<a id="license"></a>
## License

Code, scripts and documentation: <a href="LICENSE">MIT</a>. The font <code>fonts/NotoColorEmojiFolder.ttf</code> is distributed under GPL-3.0-or-later; see <a href="FONT_SOURCES.md">FONT_SOURCES.md</a>.

Issues and pull requests are welcome.
