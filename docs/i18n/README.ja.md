<p align="center">
  <picture>
    <source media="(prefers-color-scheme: light)" srcset="../../assets/hero-light.png">
    <img src="../../assets/hero-dark.png" width="760" alt="KDE Linux 向け macOS Tahoe ターミナル">
  </picture>
</p>

<h1 align="center">KDE Linux 向け macOS Tahoe ターミナル</h1>

<p align="center">
  🇺🇸&nbsp;<a href="../../README.md">English</a> ·
  🇧🇷&nbsp;<a href="README.pt-BR.md">Português (Brasil)</a> ·
  🇪🇸&nbsp;<a href="README.es.md">Español</a> ·
  🇫🇷&nbsp;<a href="README.fr.md">Français</a> ·
  🇩🇪&nbsp;<a href="README.de.md">Deutsch</a> ·
  🇮🇹&nbsp;<a href="README.it.md">Italiano</a> ·
  🇯🇵&nbsp;<b>日本語</b> ·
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

<p align="center">KDE 上の <b>Kitty</b> を macOS のターミナル風に。半透明のリキッドグラス ウィンドウ、ウィンドウサイズにリアルタイムで追従するタイトルバー、Finder 風のフォルダアイコン。</p>

<p align="center"><a href="#preview">プレビュー</a> · <a href="#demo">デモ</a> · <a href="#features">特長</a> · <a href="#getting-started">はじめに</a> · <a href="#files">ファイル</a> · <a href="#credits">クレジット</a></p>

---

<a id="preview"></a>
## プレビュー

同じターミナルをライト／ダークの両方で。

<table>
  <tr>
    <td align="center" width="50%"><img src="../../assets/screenshot-dark.png" alt="ダーク"><br><sub><b>ダーク</b></sub></td>
    <td align="center" width="50%"><img src="../../assets/screenshot-light.png" alt="ライト"><br><sub><b>ライト</b></sub></td>
  </tr>
</table>

<a id="demo"></a>
## デモ

<p align="center">
  <img src="../../assets/demo.gif" width="760" alt="デモ">
</p>

ウィンドウの端をドラッグすると、タイトルバーのサイズ（列 × 行）がリアルタイムで更新されます。

<a id="features"></a>
## 特長

| | |
|---|---|
| サイズがリアルタイムで変わるタイトルバー | フォルダアイコン、フォルダ名、シェル、現在のサイズ（<code>88×25</code>）を表示し、リサイズ中も更新されます。 |
| Finder 風フォルダアイコン | Desktop、Documents、Downloads、Public、Templates、Videos、Music、Pictures にそれぞれ専用のカラーグリフ。 |
| リキッドグラスのウィンドウ | Kitty を <code>#1e1e1e</code>・不透明度 0.85 にし、KWin にぼかしを要求します。 |
| macOS ターミナルの雰囲気 | <code>user@host ~ %</code> のプロンプト、<i>Last login … on console</i> バナー、macOS の ANSI パレット、ブロックカーソル。 |
| ライト &amp; ダーク | どちらの外観のタイトルバーでも自然に表示されます。 |
| macOS と同じ <code>clear</code> | Kitty の terminfo では残ってしまうスクロールバックも消去します。 |
| 安全なインストーラー | 冪等でシンボリックリンク方式。置き換えるファイルはすべてバックアップし、<code>~/.bashrc</code> の管理ブロックだけを編集します。 |
| SF Pro Bold の修正 | タイトルバーで SF Pro の本物の Bold ウェイトを使うための Fontconfig ルール。 |

<a id="getting-started"></a>
## はじめに

### 必要なもの

- KDE Plasma（KDE neon / Ubuntu および Fedora KDE で動作確認済み）
- <code>kitty</code>、<code>Hack</code> フォント、Bash、Python 3
- 任意：タイトルバー用の SF Pro Display（同梱なし。クレジット参照）

### インストール

```bash
# KDE neon / Ubuntu
sudo apt install kitty fonts-hack

# Fedora KDE
sudo dnf install kitty source-foundry-hack-fonts

git clone https://github.com/bytedump/macos-tahoe-terminal-kde.git ~/macos-tahoe-terminal-kde
cd ~/macos-tahoe-terminal-kde
./install.sh
```

完了したら新しいターミナルを開いてください。キャッシュされたグリフの再読み込みには KWin の新しいセッションが必要な場合があります。

### 元に戻す

置き換えられたファイルはすべて日時付きでバックアップされます：

```bash
ls ~/.local/state/terminal-macos-dotfiles/backups/
```

最後に、<code>~/.bashrc</code> の <code># &gt;&gt;&gt; terminal-macos-dotfiles</code> と <code># &lt;&lt;&lt; terminal-macos-dotfiles</code> の間のブロックを削除し、インストーラーが作成したシンボリックリンクを削除してください。

<a id="files"></a>
## ファイル

| ファイル | 内容 |
|---|---|
| `kitty/kitty.conf` | フォント、色、不透明度、ぼかし、カーソル。 |
| `bash/terminal-title.bash` | プロンプト、ログインバナー、動的タイトル、<code>clear</code>。 |
| `fontconfig/ + fonts/` | カラーのフォルダグリフと SF Pro Bold のルール。 |
| `applications/kitty.desktop` | <code>utilities-terminal</code> アイコンを使うランチャー。 |
| `install.sh` | シンボリックリンク、バックアップ、<code>.bashrc</code> ブロック。 |
| `scripts/make-gif.sh` | 画面録画を <code>assets/demo.gif</code> に変換します。 |

<a id="credits"></a>
## クレジット

- @lestercorderomurillo の <a href="https://github.com/lestercorderomurillo/macos-tahoe-liquid-kde/">macOS Tahoe Shell for KDE Linux</a> の関連プロジェクトです。ヘッダーはそのプロジェクトに着想を得ています。
- フォルダ絵文字: <a href="https://github.com/twitter/twemoji">Twemoji</a>、© Twitter, Inc. and contributors、<a href="https://creativecommons.org/licenses/by/4.0/">CC BY 4.0</a>。詳細は <a href="../../FONT_SOURCES.md">FONT_SOURCES.md</a> を参照。
- フォルダのグリフは <a href="https://github.com/lestercorderomurillo/macos-tahoe-liquid-kde/">macOS Tahoe for KDE Plasma</a> 付属のアイコンから派生しています。同プロジェクトは vinceliuice の <a href="https://github.com/vinceliuice/MacTahoe-icon-theme">MacTahoe-icon-theme</a>（GPL-3.0-or-later）をクレジットしています。
- SF Pro はライセンス上再配布できないため同梱していません。別途インストールしてください。
- macOS と Finder は Apple Inc. の商標です。本プロジェクトは Apple と提携・承認関係にありません。

<a id="license"></a>
## ライセンス

コード、スクリプト、ドキュメント: <a href="../../LICENSE">MIT</a>。フォント <code>fonts/NotoColorEmojiFolder.ttf</code> は GPL-3.0-or-later で配布されます。詳細は <a href="../../FONT_SOURCES.md">FONT_SOURCES.md</a>。

Issue と Pull Request を歓迎します。
