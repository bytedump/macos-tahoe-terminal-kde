<p align="center">
  <picture>
    <source media="(prefers-color-scheme: light)" srcset="../../assets/hero-light.png">
    <img src="../../assets/hero-dark.png" width="760" alt="Terminale macOS Tahoe per KDE Linux">
  </picture>
</p>

<h1 align="center">Terminale macOS Tahoe per KDE Linux</h1>

<p align="center">
  🇺🇸&nbsp;<a href="../../README.md">English</a> ·
  🇧🇷&nbsp;<a href="README.pt-BR.md">Português (Brasil)</a> ·
  🇪🇸&nbsp;<a href="README.es.md">Español</a> ·
  🇫🇷&nbsp;<a href="README.fr.md">Français</a> ·
  🇩🇪&nbsp;<a href="README.de.md">Deutsch</a> ·
  🇮🇹&nbsp;<b>Italiano</b> ·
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

<p align="center">L'aspetto del Terminale di macOS per <b>Kitty</b> su KDE: finestra traslucida in vetro liquido, barra del titolo che segue la dimensione della finestra in tempo reale e icone di cartella in stile Finder.</p>

<p align="center"><a href="#preview">Anteprima</a> · <a href="#demo">Demo</a> · <a href="#features">Funzionalità</a> · <a href="#getting-started">Per iniziare</a> · <a href="#files">File</a> · <a href="#credits">Crediti</a></p>

---

<a id="preview"></a>
## Anteprima

Lo stesso terminale in entrambe le modalità.

<table>
  <tr>
    <td align="center" width="50%"><img src="../../assets/screenshot-dark.png" alt="Scuro"><br><sub><b>Scuro</b></sub></td>
    <td align="center" width="50%"><img src="../../assets/screenshot-light.png" alt="Chiaro"><br><sub><b>Chiaro</b></sub></td>
  </tr>
</table>

<a id="demo"></a>
## Demo

<p align="center">
  <img src="../../assets/demo.gif" width="760" alt="Demo">
</p>

Trascina i bordi della finestra: la dimensione nella barra del titolo (colonne × righe) si aggiorna in tempo reale.

<a id="features"></a>
## Funzionalità

| | |
|---|---|
| Barra del titolo con dimensione live | Mostra icona, nome della cartella, shell e dimensione attuale (<code>88×25</code>), aggiornata mentre ridimensioni. |
| Icone di cartella in stile Finder | Desktop, Documents, Downloads, Public, Templates, Videos, Music e Pictures hanno ciascuna un glifo colorato. |
| Finestra in vetro liquido | Kitty con <code>#1e1e1e</code> a 0,85 di opacità e sfocatura richiesta a KWin. |
| Sensazione da Terminale macOS | Prompt <code>user@host ~ %</code>, banner <i>Last login … on console</i>, palette ANSI di macOS e cursore a blocco. |
| Chiaro e scuro | Resa curata con la barra del titolo in entrambe le modalità. |
| <code>clear</code> come su macOS | Cancella anche lo scrollback, che il terminfo di Kitty altrimenti manterrebbe. |
| Installer sicuro | Idempotente, basato su link simbolici, esegue il backup di ciò che sostituisce e modifica solo un blocco gestito di <code>~/.bashrc</code>. |
| Correzione SF Pro Bold | Una regola Fontconfig perché la barra del titolo usi il vero peso Bold di SF Pro. |

<a id="getting-started"></a>
## Per iniziare

### Requisiti

- KDE Plasma (testato su KDE neon / Ubuntu e Fedora KDE)
- <code>kitty</code>, il font <code>Hack</code>, Bash e Python 3
- Facoltativo: SF Pro Display per la barra del titolo (non inclusa, vedi Crediti)

### Installazione

```bash
# KDE neon / Ubuntu
sudo apt install kitty fonts-hack

# Fedora KDE
sudo dnf install kitty source-foundry-hack-fonts

git clone https://github.com/bytedump/macos-tahoe-terminal-kde.git ~/macos-tahoe-terminal-kde
cd ~/macos-tahoe-terminal-kde
./install.sh
```

Al termine apri un nuovo terminale. KWin potrebbe richiedere una nuova sessione per ricaricare i glifi in cache.

### Ripristino

Ogni file sostituito viene salvato con data e ora:

```bash
ls ~/.local/state/terminal-macos-dotfiles/backups/
```

Per finire, elimina il blocco tra <code># &gt;&gt;&gt; terminal-macos-dotfiles</code> e <code># &lt;&lt;&lt; terminal-macos-dotfiles</code> in <code>~/.bashrc</code> e rimuovi i link simbolici creati dall'installer.

<a id="files"></a>
## File

| File | Funzione |
|---|---|
| `kitty/kitty.conf` | Font, colori, opacità, sfocatura e cursore. |
| `bash/terminal-title.bash` | Prompt, banner di accesso, titolo dinamico e <code>clear</code>. |
| `fontconfig/ + fonts/` | Glifi di cartella colorati e regola SF Pro Bold. |
| `applications/kitty.desktop` | Avviatore con l'icona <code>utilities-terminal</code>. |
| `install.sh` | Link simbolici, backup e blocco <code>.bashrc</code>. |
| `scripts/make-gif.sh` | Converte una registrazione dello schermo in <code>assets/demo.gif</code>. |

<a id="credits"></a>
## Crediti

- Complemento di <a href="https://github.com/lestercorderomurillo/macos-tahoe-liquid-kde/">macOS Tahoe Shell for KDE Linux</a> di @lestercorderomurillo; l'intestazione si ispira a quel progetto.
- Grafica delle emoji di cartella: <a href="https://github.com/twitter/twemoji">Twemoji</a>, © Twitter, Inc. e collaboratori, <a href="https://creativecommons.org/licenses/by/4.0/">CC BY 4.0</a>. Dettagli in <a href="../../FONT_SOURCES.md">FONT_SOURCES.md</a>.
- Glifi di cartella derivati dalle icone incluse in <a href="https://github.com/lestercorderomurillo/macos-tahoe-liquid-kde/">macOS Tahoe for KDE Plasma</a>, che cita <a href="https://github.com/vinceliuice/MacTahoe-icon-theme">MacTahoe-icon-theme</a> di vinceliuice (GPL-3.0-or-later).
- SF Pro non è inclusa perché la licenza vieta la ridistribuzione; installala separatamente.
- macOS e Finder sono marchi di Apple Inc. Questo progetto non è affiliato né approvato da Apple.

<a id="license"></a>
## Licenza

Codice, script e documentazione: <a href="../../LICENSE">MIT</a>. Il font <code>fonts/NotoColorEmojiFolder.ttf</code> è distribuito con GPL-3.0-or-later; vedi <a href="../../FONT_SOURCES.md">FONT_SOURCES.md</a>.

Issue e pull request sono benvenute.
