<p align="center">
  <picture>
    <source media="(prefers-color-scheme: light)" srcset="../../assets/hero-light.png">
    <img src="../../assets/hero-dark.png" width="760" alt="Terminal macOS Tahoe pour KDE Linux">
  </picture>
</p>

<h1 align="center">Terminal macOS Tahoe pour KDE Linux</h1>

<p align="center">
  🇺🇸&nbsp;<a href="../../README.md">English</a> ·
  🇧🇷&nbsp;<a href="README.pt-BR.md">Português (Brasil)</a> ·
  🇪🇸&nbsp;<a href="README.es.md">Español</a> ·
  🇫🇷&nbsp;<b>Français</b> ·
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

<p align="center">L'apparence du Terminal de macOS pour <b>Kitty</b> sous KDE : fenêtre translucide en verre liquide, barre de titre qui suit la taille de la fenêtre en direct et icônes de dossier façon Finder.</p>

<p align="center"><a href="#preview">Aperçu</a> · <a href="#demo">Démo</a> · <a href="#features">Fonctionnalités</a> · <a href="#getting-started">Démarrage</a> · <a href="#files">Fichiers</a> · <a href="#credits">Crédits</a></p>

---

<a id="preview"></a>
## Aperçu

Le même terminal dans les deux apparences.

<table>
  <tr>
    <td align="center" width="50%"><img src="../../assets/screenshot-dark.png" alt="Sombre"><br><sub><b>Sombre</b></sub></td>
    <td align="center" width="50%"><img src="../../assets/screenshot-light.png" alt="Clair"><br><sub><b>Clair</b></sub></td>
  </tr>
</table>

<a id="demo"></a>
## Démo

<p align="center">
  <img src="../../assets/demo.gif" width="760" alt="Démo">
</p>

Faites glisser les bords de la fenêtre : la taille dans la barre de titre (colonnes × lignes) se met à jour en direct.

<a id="features"></a>
## Fonctionnalités

| | |
|---|---|
| Barre de titre à taille dynamique | Affiche l'icône, le nom du dossier, le shell et la taille actuelle (<code>88×25</code>), mis à jour pendant le redimensionnement. |
| Icônes de dossier façon Finder | Desktop, Documents, Downloads, Public, Templates, Videos, Music et Pictures ont chacun leur glyphe coloré. |
| Fenêtre en verre liquide | Kitty en <code>#1e1e1e</code> à 0,85 d'opacité, avec flou demandé à KWin. |
| Esprit Terminal macOS | Invite <code>user@host ~ %</code>, bannière <i>Last login … on console</i>, palette ANSI de macOS et curseur bloc. |
| Clair &amp; sombre | Rendu soigné avec la barre de titre dans les deux apparences. |
| <code>clear</code> comme sur macOS | Efface aussi l'historique de défilement, que le terminfo de Kitty conserverait. |
| Installeur sûr | Idempotent, basé sur des liens symboliques, sauvegarde tout ce qu'il remplace et ne modifie qu'un bloc géré de <code>~/.bashrc</code>. |
| Correctif SF Pro Bold | Une règle Fontconfig pour que la barre de titre utilise la vraie graisse Bold de SF Pro. |

<a id="getting-started"></a>
## Démarrage

### Prérequis

- KDE Plasma (testé sur KDE neon / Ubuntu et Fedora KDE)
- <code>kitty</code>, la police <code>Hack</code>, Bash et Python 3
- Facultatif : SF Pro Display pour la barre de titre (non fournie, voir Crédits)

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

Ouvrez un nouveau terminal ensuite. KWin peut nécessiter une nouvelle session pour recharger les glyphes en cache.

### Annuler

Chaque fichier remplacé est sauvegardé avec un horodatage :

```bash
ls ~/.local/state/terminal-macos-dotfiles/backups/
```

Pour finir, supprimez le bloc entre <code># &gt;&gt;&gt; terminal-macos-dotfiles</code> et <code># &lt;&lt;&lt; terminal-macos-dotfiles</code> dans <code>~/.bashrc</code> et retirez les liens symboliques créés par l'installeur.

<a id="files"></a>
## Fichiers

| Fichier | Rôle |
|---|---|
| `kitty/kitty.conf` | Police, couleurs, opacité, flou et curseur. |
| `bash/terminal-title.bash` | Invite, bannière de connexion, titre dynamique et <code>clear</code>. |
| `fontconfig/ + fonts/` | Glyphes de dossier colorés et règle SF Pro Bold. |
| `applications/kitty.desktop` | Lanceur avec l'icône <code>utilities-terminal</code>. |
| `install.sh` | Liens symboliques, sauvegardes et bloc <code>.bashrc</code>. |
| `scripts/make-gif.sh` | Convertit une capture vidéo en <code>assets/demo.gif</code>. |

<a id="credits"></a>
## Crédits

- Complément de <a href="https://github.com/lestercorderomurillo/macos-tahoe-liquid-kde/">macOS Tahoe Shell for KDE Linux</a> par @lestercorderomurillo ; l'en-tête s'inspire de ce projet.
- Art des emojis de dossier : <a href="https://github.com/twitter/twemoji">Twemoji</a>, © Twitter, Inc. et contributeurs, <a href="https://creativecommons.org/licenses/by/4.0/">CC BY 4.0</a>. Détails dans <a href="../../FONT_SOURCES.md">FONT_SOURCES.md</a>.
- Glyphes de dossier dérivés des icônes fournies avec <a href="https://github.com/lestercorderomurillo/macos-tahoe-liquid-kde/">macOS Tahoe for KDE Plasma</a>, qui cite <a href="https://github.com/vinceliuice/MacTahoe-icon-theme">MacTahoe-icon-theme</a> de vinceliuice (GPL-3.0-or-later).
- SF Pro n'est pas incluse car sa licence interdit la redistribution ; installez-la séparément.
- macOS et Finder sont des marques d'Apple Inc. Ce projet n'est ni affilié à Apple ni approuvé par Apple.

<a id="license"></a>
## Licence

Code, scripts et documentation : <a href="../../LICENSE">MIT</a>. La police <code>fonts/NotoColorEmojiFolder.ttf</code> est distribuée sous GPL-3.0-or-later ; voir <a href="../../FONT_SOURCES.md">FONT_SOURCES.md</a>.

Issues et pull requests bienvenues.
