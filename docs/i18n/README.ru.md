<p align="center">
  <picture>
    <source media="(prefers-color-scheme: light)" srcset="../../assets/hero-light.png">
    <img src="../../assets/hero-dark.png" width="760" alt="Терминал macOS Tahoe для KDE Linux">
  </picture>
</p>

<h1 align="center">Терминал macOS Tahoe для KDE Linux</h1>

<p align="center">
  🇺🇸&nbsp;<a href="../../README.md">English</a> ·
  🇧🇷&nbsp;<a href="README.pt-BR.md">Português (Brasil)</a> ·
  🇪🇸&nbsp;<a href="README.es.md">Español</a> ·
  🇫🇷&nbsp;<a href="README.fr.md">Français</a> ·
  🇩🇪&nbsp;<a href="README.de.md">Deutsch</a> ·
  🇮🇹&nbsp;<a href="README.it.md">Italiano</a> ·
  🇯🇵&nbsp;<a href="README.ja.md">日本語</a> ·
  🇨🇳&nbsp;<a href="README.zh-CN.md">简体中文</a> ·
  🇰🇷&nbsp;<a href="README.ko.md">한국어</a> ·
  🇷🇺&nbsp;<b>Русский</b>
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

<p align="center">Внешний вид терминала macOS для <b>Kitty</b> в KDE: полупрозрачное окно в стиле «жидкого стекла», заголовок, который в реальном времени показывает размер окна, и значки папок как в Finder.</p>

<p align="center"><a href="#preview">Превью</a> · <a href="#demo">Демо</a> · <a href="#features">Возможности</a> · <a href="#getting-started">Быстрый старт</a> · <a href="#files">Файлы</a> · <a href="#credits">Благодарности</a></p>

---

<a id="preview"></a>
## Превью

Один и тот же терминал в светлой и тёмной темах.

<table>
  <tr>
    <td align="center" width="50%"><img src="../../assets/screenshot-dark.png" alt="Тёмная"><br><sub><b>Тёмная</b></sub></td>
    <td align="center" width="50%"><img src="../../assets/screenshot-light.png" alt="Светлая"><br><sub><b>Светлая</b></sub></td>
  </tr>
</table>

<a id="demo"></a>
## Демо

<p align="center">
  <img src="../../assets/demo.gif" width="760" alt="Демо">
</p>

Потяните за края окна: размер в заголовке (столбцы × строки) обновляется на лету.

<a id="features"></a>
## Возможности

| | |
|---|---|
| Заголовок с живым размером | Показывает значок и имя папки, оболочку и текущий размер (<code>88×25</code>), обновляясь при изменении размера окна. |
| Значки папок как в Finder | У Desktop, Documents, Downloads, Public, Templates, Videos, Music и Pictures свой цветной глиф. |
| Окно из «жидкого стекла» | Kitty с <code>#1e1e1e</code> и непрозрачностью 0,85; размытие запрашивается у KWin. |
| Атмосфера терминала macOS | Приглашение <code>user@host ~ %</code>, баннер <i>Last login … on console</i>, палитра ANSI из macOS и блочный курсор. |
| Светлая &amp; тёмная | Хорошо выглядит с заголовком в обеих темах. |
| <code>clear</code> как в macOS | Очищает и буфер прокрутки, который terminfo Kitty иначе оставил бы. |
| Безопасный установщик | Идемпотентный, на символических ссылках, делает резервные копии всего заменяемого и правит только управляемый блок в <code>~/.bashrc</code>. |
| Исправление SF Pro Bold | Правило Fontconfig, чтобы заголовок отображал SF Pro настоящим жирным начертанием. |

<a id="getting-started"></a>
## Быстрый старт

### Требования

- KDE Plasma (проверено на KDE neon / Ubuntu и Fedora KDE)
- <code>kitty</code>, шрифт <code>Hack</code>, Bash и Python 3
- По желанию: SF Pro Display для заголовка (не входит в набор, см. Благодарности)

### Установка

```bash
# KDE neon / Ubuntu
sudo apt install kitty fonts-hack

# Fedora KDE
sudo dnf install kitty source-foundry-hack-fonts

git clone https://github.com/bytedump/macos-tahoe-terminal-kde.git ~/macos-tahoe-terminal-kde
cd ~/macos-tahoe-terminal-kde
./install.sh
```

После завершения откройте новый терминал. Чтобы KWin перечитал кэшированные глифы, может понадобиться новая сессия.

### Откат

Каждый заменённый файл сохраняется в резервной копии с отметкой времени:

```bash
ls ~/.local/state/terminal-macos-dotfiles/backups/
```

В конце удалите в <code>~/.bashrc</code> блок между <code># &gt;&gt;&gt; terminal-macos-dotfiles</code> и <code># &lt;&lt;&lt; terminal-macos-dotfiles</code> и уберите символические ссылки, созданные установщиком.

<a id="files"></a>
## Файлы

| Файл | Назначение |
|---|---|
| `kitty/kitty.conf` | Шрифт, цвета, непрозрачность, размытие и курсор. |
| `bash/terminal-title.bash` | Приглашение, баннер входа, динамический заголовок и <code>clear</code>. |
| `fontconfig/ + fonts/` | Цветные глифы папок и правило SF Pro Bold. |
| `applications/kitty.desktop` | Ярлык со значком <code>utilities-terminal</code>. |
| `install.sh` | Символические ссылки, резервные копии и блок в <code>.bashrc</code>. |
| `scripts/make-gif.sh` | Превращает запись экрана в <code>assets/demo.gif</code>. |

<a id="credits"></a>
## Благодарности

- Дополнение к <a href="https://github.com/lestercorderomurillo/macos-tahoe-liquid-kde/">macOS Tahoe Shell for KDE Linux</a> от @lestercorderomurillo; оформление шапки вдохновлено этим проектом.
- Графика эмодзи папок: <a href="https://github.com/twitter/twemoji">Twemoji</a>, © Twitter, Inc. и участники, <a href="https://creativecommons.org/licenses/by/4.0/">CC BY 4.0</a>. Подробности в <a href="../../FONT_SOURCES.md">FONT_SOURCES.md</a>.
- Глифы папок получены из значков, входящих в <a href="https://github.com/lestercorderomurillo/macos-tahoe-liquid-kde/">macOS Tahoe for KDE Plasma</a>; этот проект указывает источником <a href="https://github.com/vinceliuice/MacTahoe-icon-theme">MacTahoe-icon-theme</a> от vinceliuice (GPL-3.0-or-later).
- SF Pro не включён, так как лицензия запрещает распространение; установите его отдельно.
- macOS и Finder — товарные знаки Apple Inc. Проект не связан с Apple и не одобрен ею.

<a id="license"></a>
## Лицензия

Код, скрипты и документация: <a href="../../LICENSE">MIT</a>. Шрифт <code>fonts/NotoColorEmojiFolder.ttf</code> распространяется по GPL-3.0-or-later; см. <a href="../../FONT_SOURCES.md">FONT_SOURCES.md</a>.

Issues и pull request’ы приветствуются.
