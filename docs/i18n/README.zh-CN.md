<p align="center">
  <picture>
    <source media="(prefers-color-scheme: light)" srcset="../../assets/hero-light.png">
    <img src="../../assets/hero-dark.png" width="760" alt="适用于 KDE Linux 的 macOS Tahoe 终端">
  </picture>
</p>

<h1 align="center">适用于 KDE Linux 的 macOS Tahoe 终端</h1>

<p align="center">
  🇺🇸&nbsp;<a href="../../README.md">English</a> ·
  🇧🇷&nbsp;<a href="README.pt-BR.md">Português (Brasil)</a> ·
  🇪🇸&nbsp;<a href="README.es.md">Español</a> ·
  🇫🇷&nbsp;<a href="README.fr.md">Français</a> ·
  🇩🇪&nbsp;<a href="README.de.md">Deutsch</a> ·
  🇮🇹&nbsp;<a href="README.it.md">Italiano</a> ·
  🇯🇵&nbsp;<a href="README.ja.md">日本語</a> ·
  🇨🇳&nbsp;<b>简体中文</b> ·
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

<p align="center">让 KDE 上的 <b>Kitty</b> 拥有 macOS 终端的外观：半透明液态玻璃窗口、实时跟随窗口大小的标题栏，以及 Finder 风格的文件夹图标。</p>

<p align="center"><a href="#preview">预览</a> · <a href="#demo">演示</a> · <a href="#features">功能</a> · <a href="#getting-started">快速开始</a> · <a href="#files">文件</a> · <a href="#credits">致谢</a></p>

---

<a id="preview"></a>
## 预览

同一个终端，浅色与深色两种外观。

<table>
  <tr>
    <td align="center" width="50%"><img src="../../assets/screenshot-dark.png" alt="深色"><br><sub><b>深色</b></sub></td>
    <td align="center" width="50%"><img src="../../assets/screenshot-light.png" alt="浅色"><br><sub><b>浅色</b></sub></td>
  </tr>
</table>

<a id="demo"></a>
## 演示

<p align="center">
  <img src="../../assets/demo.gif" width="760" alt="演示">
</p>

拖动窗口边缘：标题栏中的尺寸（列 × 行）会实时更新。

<a id="features"></a>
## 功能

| | |
|---|---|
| 实时显示尺寸的标题栏 | 显示文件夹图标、文件夹名、Shell 和当前尺寸（<code>88×25</code>），调整窗口大小时同步更新。 |
| Finder 风格文件夹图标 | Desktop、Documents、Downloads、Public、Templates、Videos、Music 和 Pictures 各有专属彩色字形。 |
| 液态玻璃窗口 | Kitty 使用 <code>#1e1e1e</code>、0.85 不透明度，并向 KWin 请求模糊效果。 |
| macOS 终端的感觉 | <code>user@host ~ %</code> 提示符、<i>Last login … on console</i> 横幅、macOS ANSI 配色和块状光标。 |
| 浅色 &amp; 深色 | 标题栏在两种外观下都表现良好。 |
| 与 macOS 一致的 <code>clear</code> | 同时清除滚动历史（Kitty 的 terminfo 默认会保留）。 |
| 安全的安装器 | 幂等、基于符号链接，替换的文件都会备份，并且只修改 <code>~/.bashrc</code> 中的受管区块。 |
| SF Pro Bold 修复 | 一条 Fontconfig 规则，让标题栏以真正的 Bold 字重显示 SF Pro。 |

<a id="getting-started"></a>
## 快速开始

### 环境要求

- KDE Plasma（已在 KDE neon / Ubuntu 和 Fedora KDE 上测试）
- <code>kitty</code>、<code>Hack</code> 字体、Bash 和 Python 3
- 可选：用于标题栏的 SF Pro Display（未附带，见致谢）

### 安装

```bash
# KDE neon / Ubuntu
sudo apt install kitty fonts-hack

# Fedora KDE
sudo dnf install kitty source-foundry-hack-fonts

git clone https://github.com/bytedump/macos-tahoe-terminal-kde.git ~/macos-tahoe-terminal-kde
cd ~/macos-tahoe-terminal-kde
./install.sh
```

完成后请打开新的终端。KWin 可能需要新会话才能重新加载缓存的字形。

### 还原

每个被替换的文件都会带时间戳备份：

```bash
ls ~/.local/state/terminal-macos-dotfiles/backups/
```

最后，删除 <code>~/.bashrc</code> 中 <code># &gt;&gt;&gt; terminal-macos-dotfiles</code> 与 <code># &lt;&lt;&lt; terminal-macos-dotfiles</code> 之间的区块，并移除安装器创建的符号链接。

<a id="files"></a>
## 文件

| 文件 | 作用 |
|---|---|
| `kitty/kitty.conf` | 字体、颜色、不透明度、模糊和光标。 |
| `bash/terminal-title.bash` | 提示符、登录横幅、动态标题和 <code>clear</code>。 |
| `fontconfig/ + fonts/` | 彩色文件夹字形和 SF Pro Bold 规则。 |
| `applications/kitty.desktop` | 使用 <code>utilities-terminal</code> 图标的启动器。 |
| `install.sh` | 符号链接、备份和 <code>.bashrc</code> 区块。 |
| `scripts/make-gif.sh` | 把屏幕录像转换为 <code>assets/demo.gif</code>。 |

<a id="credits"></a>
## 致谢

- 本项目是 @lestercorderomurillo 的 <a href="https://github.com/lestercorderomurillo/macos-tahoe-liquid-kde/">macOS Tahoe Shell for KDE Linux</a> 的配套项目，页眉设计受其启发。
- 文件夹 emoji 图形：<a href="https://github.com/twitter/twemoji">Twemoji</a>，© Twitter, Inc. and contributors，<a href="https://creativecommons.org/licenses/by/4.0/">CC BY 4.0</a>。详情见 <a href="../../FONT_SOURCES.md">FONT_SOURCES.md</a>。
- 文件夹字形派生自 <a href="https://github.com/lestercorderomurillo/macos-tahoe-liquid-kde/">macOS Tahoe for KDE Plasma</a> 附带的图标，该项目注明来源为 vinceliuice 的 <a href="https://github.com/vinceliuice/MacTahoe-icon-theme">MacTahoe-icon-theme</a>（GPL-3.0-or-later）。
- SF Pro 的许可禁止再分发，因此未附带，请自行安装。
- macOS 和 Finder 是 Apple Inc. 的商标。本项目与 Apple 无关联，也未获 Apple 认可。

<a id="license"></a>
## 许可证

代码、脚本和文档：<a href="../../LICENSE">MIT</a>。字体 <code>fonts/NotoColorEmojiFolder.ttf</code> 以 GPL-3.0-or-later 分发，详见 <a href="../../FONT_SOURCES.md">FONT_SOURCES.md</a>。

欢迎提交 Issue 和 Pull Request。
