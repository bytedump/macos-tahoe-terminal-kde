<p align="center">
  <picture>
    <source media="(prefers-color-scheme: light)" srcset="../../assets/hero-light.png">
    <img src="../../assets/hero-dark.png" width="760" alt="Terminal macOS Tahoe para KDE Linux">
  </picture>
</p>

<h1 align="center">Terminal macOS Tahoe para KDE Linux</h1>

<p align="center">
  🇺🇸&nbsp;<a href="../../README.md">English</a> ·
  🇧🇷&nbsp;<a href="README.pt-BR.md">Português (Brasil)</a> ·
  🇪🇸&nbsp;<b>Español</b> ·
  🇫🇷&nbsp;<a href="README.fr.md">Français</a> ·
  🇩🇪&nbsp;<a href="README.de.md">Deutsch</a> ·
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

<p align="center">El aspecto de la Terminal de macOS para <b>Kitty</b> en KDE: ventana translúcida de cristal líquido, barra de título que sigue el tamaño de la ventana en vivo e iconos de carpeta al estilo Finder.</p>

<p align="center"><a href="#preview">Vista previa</a> · <a href="#demo">Demo</a> · <a href="#features">Características</a> · <a href="#getting-started">Primeros pasos</a> · <a href="#files">Archivos</a> · <a href="#credits">Créditos</a></p>

---

<a id="preview"></a>
## Vista previa

La misma terminal en ambas apariencias.

<table>
  <tr>
    <td align="center" width="50%"><img src="../../assets/screenshot-dark.png" alt="Oscuro"><br><sub><b>Oscuro</b></sub></td>
    <td align="center" width="50%"><img src="../../assets/screenshot-light.png" alt="Claro"><br><sub><b>Claro</b></sub></td>
  </tr>
</table>

<a id="demo"></a>
## Demo

<p align="center">
  <img src="../../assets/demo.gif" width="760" alt="Demo">
</p>

Arrastra los bordes de la ventana: el tamaño en la barra de título (columnas × filas) se actualiza en vivo.

<a id="features"></a>
## Características

| | |
|---|---|
| Barra de título con tamaño en vivo | Muestra icono, nombre de la carpeta, shell y el tamaño actual (<code>88×25</code>), actualizado mientras redimensionas. |
| Iconos de carpeta estilo Finder | Desktop, Documents, Downloads, Public, Templates, Videos, Music y Pictures tienen su propio glifo de color. |
| Ventana de cristal líquido | Kitty con <code>#1e1e1e</code> al 0,85 de opacidad y desenfoque solicitado a KWin. |
| Sensación de Terminal de macOS | Prompt <code>user@host ~ %</code>, el aviso <i>Last login … on console</i>, paleta ANSI de macOS y cursor de bloque. |
| Claro y oscuro | Se ve bien con la barra de título en ambas apariencias. |
| <code>clear</code> como en macOS | También borra el historial de desplazamiento, que el terminfo de Kitty conservaría. |
| Instalador seguro | Idempotente, con enlaces simbólicos, respalda todo lo que reemplaza y solo edita un bloque gestionado de <code>~/.bashrc</code>. |
| Corrección de SF Pro Bold | Una regla de Fontconfig para que la barra de título use el peso Bold real de SF Pro. |

<a id="getting-started"></a>
## Primeros pasos

### Requisitos

- KDE Plasma (probado en KDE neon / Ubuntu y Fedora KDE)
- <code>kitty</code>, la fuente <code>Hack</code>, Bash y Python 3
- Opcional: SF Pro Display para la barra de título (no incluida, ver Créditos)

### Instalar

```bash
# KDE neon / Ubuntu
sudo apt install kitty fonts-hack

# Fedora KDE
sudo dnf install kitty source-foundry-hack-fonts

git clone https://github.com/bytedump/macos-tahoe-terminal-kde.git ~/macos-tahoe-terminal-kde
cd ~/macos-tahoe-terminal-kde
./install.sh
```

Abre una terminal nueva al terminar. KWin puede necesitar una sesión nueva para recargar glifos en caché.

### Revertir

Cada archivo reemplazado se respalda con fecha y hora:

```bash
ls ~/.local/state/terminal-macos-dotfiles/backups/
```

Para terminar, borra el bloque entre <code># &gt;&gt;&gt; terminal-macos-dotfiles</code> y <code># &lt;&lt;&lt; terminal-macos-dotfiles</code> en <code>~/.bashrc</code> y elimina los enlaces simbólicos creados por el instalador.

<a id="files"></a>
## Archivos

| Archivo | Qué hace |
|---|---|
| `kitty/kitty.conf` | Fuente, colores, opacidad, desenfoque y cursor. |
| `bash/terminal-title.bash` | Prompt, aviso de inicio de sesión, título dinámico y <code>clear</code>. |
| `fontconfig/ + fonts/` | Glifos de carpeta de color y la regla de SF Pro Bold. |
| `applications/kitty.desktop` | Lanzador con el icono <code>utilities-terminal</code>. |
| `install.sh` | Enlaces simbólicos, respaldos y el bloque de <code>.bashrc</code>. |
| `scripts/make-gif.sh` | Convierte una grabación de pantalla en <code>assets/demo.gif</code>. |

<a id="credits"></a>
## Créditos

- Complemento de <a href="https://github.com/lestercorderomurillo/macos-tahoe-liquid-kde/">macOS Tahoe Shell for KDE Linux</a>, de @lestercorderomurillo; la cabecera se inspira en ese proyecto.
- Arte de los emojis de carpeta: <a href="https://github.com/twitter/twemoji">Twemoji</a>, © Twitter, Inc. y colaboradores, <a href="https://creativecommons.org/licenses/by/4.0/">CC BY 4.0</a>. Detalles en <a href="../../FONT_SOURCES.md">FONT_SOURCES.md</a>.
- Glifos de carpeta derivados de los iconos incluidos en <a href="https://github.com/lestercorderomurillo/macos-tahoe-liquid-kde/">macOS Tahoe for KDE Plasma</a>, que acredita <a href="https://github.com/vinceliuice/MacTahoe-icon-theme">MacTahoe-icon-theme</a> de vinceliuice (GPL-3.0-or-later).
- SF Pro no se incluye porque su licencia prohíbe redistribuirla; instálala por separado.
- macOS y Finder son marcas de Apple Inc. Este proyecto no está afiliado ni respaldado por Apple.

<a id="license"></a>
## Licencia

Código, scripts y documentación: <a href="../../LICENSE">MIT</a>. La fuente <code>fonts/NotoColorEmojiFolder.ttf</code> se distribuye bajo GPL-3.0-or-later; consulta <a href="../../FONT_SOURCES.md">FONT_SOURCES.md</a>.

Se agradecen issues y pull requests.
