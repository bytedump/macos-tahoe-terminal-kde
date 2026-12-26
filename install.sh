#!/usr/bin/env bash
set -euo pipefail
umask 077

REPO_ROOT="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd -P)"
CONFIG_LINK="$HOME/.config/terminal-macos-dotfiles"
STAMP="$(date +%Y%m%d-%H%M%S)"
BACKUP_ROOT="$HOME/.local/state/terminal-macos-dotfiles/backups/$STAMP"

backup_target() {
    local target="$1" relative
    [[ -e "$target" || -L "$target" ]] || return 0
    relative="${target#"$HOME"/}"
    mkdir -p "$BACKUP_ROOT/$(dirname -- "$relative")"
    cp -a -- "$target" "$BACKUP_ROOT/$relative"
}

link_item() {
    local source="$1" target="$2"
    mkdir -p "$(dirname -- "$target")"
    if [[ -L "$target" ]] && [[ "$(readlink -f -- "$target")" == "$(readlink -f -- "$source")" ]]; then
        return 0
    fi
    if [[ -d "$target" && ! -L "$target" ]]; then
        printf 'Refusing to replace a directory: %s\n' "$target" >&2
        exit 1
    fi
    backup_target "$target"
    if [[ -e "$target" || -L "$target" ]]; then rm -f -- "$target"; fi
    ln -s -- "$source" "$target"
}

if [[ -e "$CONFIG_LINK" && ! -L "$CONFIG_LINK" ]]; then
    printf 'Move this existing path first: %s\n' "$CONFIG_LINK" >&2
    exit 1
fi
link_item "$REPO_ROOT" "$CONFIG_LINK"

link_item "$CONFIG_LINK/kitty/kitty.conf" "$HOME/.config/kitty/kitty.conf"
link_item "$CONFIG_LINK/fontconfig/60-mac-tahoe-sf-pro-bold.conf" "$HOME/.config/fontconfig/conf.d/60-mac-tahoe-sf-pro-bold.conf"
link_item "$CONFIG_LINK/fontconfig/99-folder-icons.conf" "$HOME/.config/fontconfig/conf.d/99-folder-icons.conf"
link_item "$CONFIG_LINK/fonts/NotoColorEmojiFolder.ttf" "$HOME/.local/share/fonts/NotoColorEmojiFolder.ttf"
link_item "$CONFIG_LINK/applications/kitty.desktop" "$HOME/.local/share/applications/kitty.desktop"

python3 - "$HOME/.bashrc" <<'PY'
from pathlib import Path
import sys
path = Path(sys.argv[1])
text = path.read_text() if path.exists() else ""
begin = "# >>> terminal-macos-dotfiles"
end = "# <<< terminal-macos-dotfiles"
block = f'{begin}\nsource "$HOME/.config/terminal-macos-dotfiles/bash/terminal-title.bash"\n{end}'
if begin in text and end in text:
    before, rest = text.split(begin, 1)
    _, after = rest.split(end, 1)
    updated = before.rstrip() + "\n\n" + block + after
else:
    legacy = "PS1='\\u@\\h \\W % '"
    if legacy in text and '_TITLE_SHELL="-bash"' in text and 'last_terminal_login' in text:
        updated = text[:text.index(legacy)].rstrip() + "\n\n" + block + "\n"
    else:
        updated = text.rstrip() + "\n\n" + block + "\n"
if updated != text:
    backup_root = Path.home() / ".local/state/terminal-macos-dotfiles/backups" / __import__("datetime").datetime.now().strftime("%Y%m%d-%H%M%S")
    backup = backup_root / path.name
    if path.exists():
        backup.parent.mkdir(parents=True, exist_ok=True)
        import shutil
        shutil.copy2(path, backup)
    path.write_text(updated)
PY

fc-cache -f "$HOME/.local/share/fonts"
if command -v kbuildsycoca6 >/dev/null 2>&1; then
    kbuildsycoca6 >/dev/null 2>&1 || :
fi
printf 'Terminal configs linked from %s\n' "$REPO_ROOT"
printf 'Backups, if any, are under %s\n' "$HOME/.local/state/terminal-macos-dotfiles/backups"
