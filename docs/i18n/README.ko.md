<p align="center">
  <picture>
    <source media="(prefers-color-scheme: light)" srcset="../../assets/hero-light.png">
    <img src="../../assets/hero-dark.png" width="760" alt="KDE Linux용 macOS Tahoe 터미널">
  </picture>
</p>

<h1 align="center">KDE Linux용 macOS Tahoe 터미널</h1>

<p align="center">
  🇺🇸&nbsp;<a href="../../README.md">English</a> ·
  🇧🇷&nbsp;<a href="README.pt-BR.md">Português (Brasil)</a> ·
  🇪🇸&nbsp;<a href="README.es.md">Español</a> ·
  🇫🇷&nbsp;<a href="README.fr.md">Français</a> ·
  🇩🇪&nbsp;<a href="README.de.md">Deutsch</a> ·
  🇮🇹&nbsp;<a href="README.it.md">Italiano</a> ·
  🇯🇵&nbsp;<a href="README.ja.md">日本語</a> ·
  🇨🇳&nbsp;<a href="README.zh-CN.md">简体中文</a> ·
  🇰🇷&nbsp;<b>한국어</b> ·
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

<p align="center">KDE의 <b>Kitty</b>를 macOS 터미널처럼: 반투명 리퀴드 글래스 창, 창 크기를 실시간으로 따라가는 제목 표시줄, Finder 스타일 폴더 아이콘.</p>

<p align="center"><a href="#preview">미리보기</a> · <a href="#demo">데모</a> · <a href="#features">기능</a> · <a href="#getting-started">시작하기</a> · <a href="#files">파일</a> · <a href="#credits">크레딧</a></p>

---

<a id="preview"></a>
## 미리보기

같은 터미널을 라이트·다크 두 가지 모습으로.

<table>
  <tr>
    <td align="center" width="50%"><img src="../../assets/screenshot-dark.png" alt="다크"><br><sub><b>다크</b></sub></td>
    <td align="center" width="50%"><img src="../../assets/screenshot-light.png" alt="라이트"><br><sub><b>라이트</b></sub></td>
  </tr>
</table>

<a id="demo"></a>
## 데모

<p align="center">
  <img src="../../assets/demo.gif" width="760" alt="데모">
</p>

창 가장자리를 끌어 보세요. 제목 표시줄의 크기(열 × 행)가 실시간으로 바뀝니다.

<a id="features"></a>
## 기능

| | |
|---|---|
| 실시간 크기 제목 표시줄 | 폴더 아이콘, 폴더 이름, 셸, 현재 크기(<code>88×25</code>)를 보여 주며 크기를 조절하는 동안에도 갱신됩니다. |
| Finder 스타일 폴더 아이콘 | Desktop, Documents, Downloads, Public, Templates, Videos, Music, Pictures마다 고유한 컬러 글리프가 있습니다. |
| 리퀴드 글래스 창 | Kitty를 <code>#1e1e1e</code>, 불투명도 0.85로 설정하고 KWin에 블러를 요청합니다. |
| macOS 터미널 느낌 | <code>user@host ~ %</code> 프롬프트, <i>Last login … on console</i> 배너, macOS ANSI 팔레트, 블록 커서. |
| 라이트 &amp; 다크 | 두 가지 모습의 제목 표시줄 모두에서 잘 어울립니다. |
| macOS와 같은 <code>clear</code> | Kitty의 terminfo가 남겨 두는 스크롤백까지 지웁니다. |
| 안전한 설치 스크립트 | 멱등적이고 심볼릭 링크 기반이며, 교체하는 모든 파일을 백업하고 <code>~/.bashrc</code>의 관리 블록만 수정합니다. |
| SF Pro Bold 수정 | 제목 표시줄이 SF Pro의 실제 Bold 굵기로 표시되도록 하는 Fontconfig 규칙. |

<a id="getting-started"></a>
## 시작하기

### 요구 사항

- KDE Plasma (KDE neon / Ubuntu 및 Fedora KDE에서 테스트됨)
- <code>kitty</code>, <code>Hack</code> 글꼴, Bash, Python 3
- 선택: 제목 표시줄용 SF Pro Display (미포함, 크레딧 참조)

### 설치

```bash
# KDE neon / Ubuntu
sudo apt install kitty fonts-hack

# Fedora KDE
sudo dnf install kitty source-foundry-hack-fonts

git clone https://github.com/bytedump/macos-tahoe-terminal-kde.git ~/macos-tahoe-terminal-kde
cd ~/macos-tahoe-terminal-kde
./install.sh
```

완료되면 새 터미널을 여세요. 캐시된 글리프를 다시 불러오려면 KWin 새 세션이 필요할 수 있습니다.

### 되돌리기

교체된 파일은 모두 타임스탬프와 함께 백업됩니다:

```bash
ls ~/.local/state/terminal-macos-dotfiles/backups/
```

마지막으로 <code>~/.bashrc</code>에서 <code># &gt;&gt;&gt; terminal-macos-dotfiles</code>와 <code># &lt;&lt;&lt; terminal-macos-dotfiles</code> 사이의 블록을 지우고, 설치 스크립트가 만든 심볼릭 링크를 삭제하세요.

<a id="files"></a>
## 파일

| 파일 | 역할 |
|---|---|
| `kitty/kitty.conf` | 글꼴, 색상, 불투명도, 블러, 커서. |
| `bash/terminal-title.bash` | 프롬프트, 로그인 배너, 동적 제목, <code>clear</code>. |
| `fontconfig/ + fonts/` | 컬러 폴더 글리프와 SF Pro Bold 규칙. |
| `applications/kitty.desktop` | <code>utilities-terminal</code> 아이콘을 쓰는 실행기. |
| `install.sh` | 심볼릭 링크, 백업, <code>.bashrc</code> 블록. |
| `scripts/make-gif.sh` | 화면 녹화를 <code>assets/demo.gif</code>로 변환합니다. |

<a id="credits"></a>
## 크레딧

- @lestercorderomurillo의 <a href="https://github.com/lestercorderomurillo/macos-tahoe-liquid-kde/">macOS Tahoe Shell for KDE Linux</a>와 함께 쓰는 프로젝트이며, 헤더는 그 프로젝트에서 영감을 받았습니다.
- 폴더 이모지 아트: <a href="https://github.com/twitter/twemoji">Twemoji</a>, © Twitter, Inc. and contributors, <a href="https://creativecommons.org/licenses/by/4.0/">CC BY 4.0</a>. 자세한 내용은 <a href="../../FONT_SOURCES.md">FONT_SOURCES.md</a>.
- 폴더 글리프는 <a href="https://github.com/lestercorderomurillo/macos-tahoe-liquid-kde/">macOS Tahoe for KDE Plasma</a>에 포함된 아이콘에서 파생되었으며, 해당 프로젝트는 vinceliuice의 <a href="https://github.com/vinceliuice/MacTahoe-icon-theme">MacTahoe-icon-theme</a>(GPL-3.0-or-later)을 출처로 밝힙니다.
- SF Pro는 라이선스상 재배포가 금지되어 포함하지 않았습니다. 별도로 설치하세요.
- macOS와 Finder는 Apple Inc.의 상표입니다. 이 프로젝트는 Apple과 제휴하거나 Apple의 보증을 받지 않았습니다.

<a id="license"></a>
## 라이선스

코드, 스크립트, 문서: <a href="../../LICENSE">MIT</a>. 글꼴 <code>fonts/NotoColorEmojiFolder.ttf</code>는 GPL-3.0-or-later로 배포됩니다. 자세한 내용은 <a href="../../FONT_SOURCES.md">FONT_SOURCES.md</a>.

Issue와 Pull Request를 환영합니다.
