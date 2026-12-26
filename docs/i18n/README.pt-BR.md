<p align="center">
  <picture>
    <source media="(prefers-color-scheme: light)" srcset="../../assets/hero-light.png">
    <img src="../../assets/hero-dark.png" width="760" alt="Terminal macOS Tahoe para KDE Linux">
  </picture>
</p>

<h1 align="center">Terminal macOS Tahoe para KDE Linux</h1>

<p align="center">
  🇺🇸&nbsp;<a href="../../README.md">English</a> ·
  🇧🇷&nbsp;<b>Português (Brasil)</b> ·
  🇪🇸&nbsp;<a href="README.es.md">Español</a> ·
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

<p align="center">O visual do Terminal do macOS para o <b>Kitty</b> no KDE: janela translúcida em liquid glass, barra de título que acompanha o tamanho da janela em tempo real e ícones de pasta no estilo Finder.</p>

<p align="center"><a href="#preview">Prévia</a> · <a href="#demo">Demo</a> · <a href="#features">Recursos</a> · <a href="#getting-started">Primeiros passos</a> · <a href="#files">Arquivos</a> · <a href="#credits">Créditos</a></p>

---

<a id="preview"></a>
## Prévia

O mesmo terminal nas duas aparências.

<table>
  <tr>
    <td align="center" width="50%"><img src="../../assets/screenshot-dark.png" alt="Escuro"><br><sub><b>Escuro</b></sub></td>
    <td align="center" width="50%"><img src="../../assets/screenshot-light.png" alt="Claro"><br><sub><b>Claro</b></sub></td>
  </tr>
</table>

<a id="demo"></a>
## Demo

<p align="center">
  <img src="../../assets/demo.gif" width="760" alt="Demo">
</p>

Arraste as bordas da janela: o tamanho na barra de título (colunas × linhas) muda em tempo real.

<a id="features"></a>
## Recursos

| | |
|---|---|
| Barra de título com tamanho ao vivo | Mostra ícone, nome da pasta, shell e o tamanho atual (<code>88×25</code>), atualizado enquanto você redimensiona. |
| Ícones de pasta estilo Finder | Desktop, Documents, Downloads, Public, Templates, Videos, Music e Pictures ganham um glifo colorido próprio. |
| Janela liquid glass | Kitty com <code>#1e1e1e</code> a 0,85 de opacidade e blur solicitado ao KWin. |
| Cara de Terminal do macOS | Prompt <code>user@host ~ %</code>, banner <i>Last login … on console</i>, paleta ANSI do macOS e cursor em bloco. |
| Claro &amp; Escuro | Fica bem com a barra de título nas duas aparências. |
| <code>clear</code> como no macOS | Também apaga o histórico de rolagem, que o terminfo do Kitty manteria. |
| Instalador seguro | Idempotente, com links simbólicos, faz backup de tudo que substitui e só edita um bloco gerenciado do <code>~/.bashrc</code>. |
| Correção do SF Pro Bold | Uma regra do Fontconfig para a barra de título usar o peso Bold real da SF Pro. |

<a id="getting-started"></a>
## Primeiros passos

### Requisitos

- KDE Plasma (testado no KDE neon / Ubuntu e Fedora KDE)
- <code>kitty</code>, a fonte <code>Hack</code>, Bash e Python 3
- Opcional: SF Pro Display na barra de título (não incluída, veja Créditos)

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

Abra um terminal novo ao terminar. O KWin pode precisar de uma nova sessão para recarregar glifos em cache.

### Reverter

Cada arquivo substituído tem backup com data e hora:

```bash
ls ~/.local/state/terminal-macos-dotfiles/backups/
```

Para concluir, apague o bloco entre <code># &gt;&gt;&gt; terminal-macos-dotfiles</code> e <code># &lt;&lt;&lt; terminal-macos-dotfiles</code> no <code>~/.bashrc</code> e remova os links simbólicos criados pelo instalador.

<a id="files"></a>
## Arquivos

| Arquivo | Função |
|---|---|
| `kitty/kitty.conf` | Fonte, cores, opacidade, blur e cursor. |
| `bash/terminal-title.bash` | Prompt, banner de login, título dinâmico e <code>clear</code>. |
| `fontconfig/ + fonts/` | Glifos coloridos de pasta e a regra da SF Pro Bold. |
| `applications/kitty.desktop` | Atalho com o ícone <code>utilities-terminal</code>. |
| `install.sh` | Links simbólicos, backups e o bloco do <code>.bashrc</code>. |
| `scripts/make-gif.sh` | Converte uma gravação de tela em <code>assets/demo.gif</code>. |

<a id="credits"></a>
## Créditos

- Complemento do <a href="https://github.com/lestercorderomurillo/macos-tahoe-liquid-kde/">macOS Tahoe Shell for KDE Linux</a>, de @lestercorderomurillo; o cabeçalho é inspirado nesse projeto.
- Arte dos emojis de pasta: <a href="https://github.com/twitter/twemoji">Twemoji</a>, © Twitter, Inc. e colaboradores, <a href="https://creativecommons.org/licenses/by/4.0/">CC BY 4.0</a>. Detalhes em <a href="../../FONT_SOURCES.md">FONT_SOURCES.md</a>.
- Glifos de pasta derivados dos ícones que acompanham o <a href="https://github.com/lestercorderomurillo/macos-tahoe-liquid-kde/">macOS Tahoe for KDE Plasma</a>, que credita o <a href="https://github.com/vinceliuice/MacTahoe-icon-theme">MacTahoe-icon-theme</a> do vinceliuice (GPL-3.0-or-later).
- A SF Pro não está incluída porque a licença proíbe redistribuição; instale por conta própria.
- macOS e Finder são marcas da Apple Inc. Este projeto não é afiliado nem endossado pela Apple.

<a id="license"></a>
## Licença

Código, scripts e documentação: <a href="../../LICENSE">MIT</a>. A fonte <code>fonts/NotoColorEmojiFolder.ttf</code> é distribuída sob GPL-3.0-or-later; veja <a href="../../FONT_SOURCES.md">FONT_SOURCES.md</a>.

Issues e pull requests são bem-vindos.
