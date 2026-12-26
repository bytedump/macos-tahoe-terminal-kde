PS1='\u@\h \W % '
_f="$HOME/.last_terminal_login"
[ -f "$_f" ] && echo "Last login: $(cat "$_f") on console"
LC_ALL=C date "+%a %b %-d %H:%M:%S" > "$_f"
unset _f

shopt -s checkwinsize
_TITLE_SHELL="-bash"
# Diretórios especiais do XDG: usam os glifos Finder azul personalizados.
_XDG_USER_DIRS="$HOME/.config/user-dirs.dirs"
[ -r "$_XDG_USER_DIRS" ] && . "$_XDG_USER_DIRS"
export XDG_DESKTOP_DIR XDG_DOCUMENTS_DIR XDG_DOWNLOAD_DIR XDG_PUBLICSHARE_DIR
export XDG_TEMPLATES_DIR XDG_VIDEOS_DIR XDG_MUSIC_DIR XDG_PICTURES_DIR
unset _XDG_USER_DIRS

_title_icon() {
    case "$PWD" in
        "${XDG_DESKTOP_DIR:-$HOME/Desktop}") printf '\U0000e101' ;;
        "${XDG_DOCUMENTS_DIR:-$HOME/Documents}") printf '\U0000e102' ;;
        "${XDG_DOWNLOAD_DIR:-$HOME/Downloads}") printf '\U0000e103' ;;
        "${XDG_PUBLICSHARE_DIR:-$HOME/Public}") printf '\U0000e104' ;;
        "${XDG_TEMPLATES_DIR:-$HOME/Templates}") printf '\U0000e105' ;;
        "${XDG_VIDEOS_DIR:-$HOME/Videos}") printf '\U0000e106' ;;
        "${XDG_MUSIC_DIR:-$HOME/Music}") printf '\U0000e107' ;;
        "${XDG_PICTURES_DIR:-$HOME/Pictures}") printf '\U0000e108' ;;
        *) printf '\U0000e100' ;;
    esac
}

_title() {
    local d="${PWD##*/}" rows cols size
    if [ "$PWD" = "$HOME" ]; then d="$USER"; fi
    [ -z "$d" ] && d="/"
    if size=$(stty size 2>/dev/null) && read -r rows cols <<< "$size"; then
        COLUMNS=$cols
        LINES=$rows
    fi
    printf '\033]0;%s %s — %s — %s×%s\007' \
        "$(_title_icon)" "$d" "$_TITLE_SHELL" "${COLUMNS:-80}" "${LINES:-24}"
}

# Update the title immediately when the terminal sends SIGWINCH on resize.
trap '_title' WINCH

# Poll the tty dimensions so the title changes even while Bash is idle at its prompt.
if [[ $- == *i* ]]; then
    if [[ -n "${_TITLE_WATCH_PID-}" ]]; then
        kill "$_TITLE_WATCH_PID" 2>/dev/null || :
    fi
    _TITLE_SHELL_PID="$BASHPID"
    python3 - "$_TITLE_SHELL_PID" "$_TITLE_SHELL" >/dev/null 2>&1 <<'PY_TITLE_WATCH' &
import fcntl, os, signal, struct, sys, termios, time
shell_pid = int(sys.argv[1])
shell_name = sys.argv[2]
folder_icons = {
    os.path.normpath(os.environ.get("XDG_DESKTOP_DIR", os.path.expanduser("~/Desktop"))): "\ue101",
    os.path.normpath(os.environ.get("XDG_DOCUMENTS_DIR", os.path.expanduser("~/Documents"))): "\ue102",
    os.path.normpath(os.environ.get("XDG_DOWNLOAD_DIR", os.path.expanduser("~/Downloads"))): "\ue103",
    os.path.normpath(os.environ.get("XDG_PUBLICSHARE_DIR", os.path.expanduser("~/Public"))): "\ue104",
    os.path.normpath(os.environ.get("XDG_TEMPLATES_DIR", os.path.expanduser("~/Templates"))): "\ue105",
    os.path.normpath(os.environ.get("XDG_VIDEOS_DIR", os.path.expanduser("~/Videos"))): "\ue106",
    os.path.normpath(os.environ.get("XDG_MUSIC_DIR", os.path.expanduser("~/Music"))): "\ue107",
    os.path.normpath(os.environ.get("XDG_PICTURES_DIR", os.path.expanduser("~/Pictures"))): "\ue108",
}
try:
    tty_fd = os.open("/dev/tty", os.O_WRONLY)
except OSError:
    raise SystemExit(0)
last_size = None
while True:
    try:
        os.kill(shell_pid, 0)
        rows, cols, _, _ = struct.unpack("HHHH", fcntl.ioctl(tty_fd, termios.TIOCGWINSZ, b"\0" * 8))
        if rows and cols and os.tcgetpgrp(tty_fd) == os.getpgid(shell_pid):
            cwd = os.readlink(f"/proc/{shell_pid}/cwd")
            if cwd == os.path.expanduser("~"):
                folder = os.environ.get("USER") or os.path.basename(cwd.rstrip("/")) or "/"
            else:
                folder = os.path.basename(cwd.rstrip("/")) or "/"
            glyph = folder_icons.get(os.path.normpath(cwd), "\ue100")
            size = (rows, cols)
            if size != last_size:
                title = f"{glyph} {folder} — {shell_name} — {cols}×{rows}"
                os.write(tty_fd, b"\x1b]0;" + title.encode("utf-8") + b"\x07")
                last_size = size
    except (OSError, ProcessLookupError):
        break
    time.sleep(0.25)
PY_TITLE_WATCH
    _TITLE_WATCH_PID=$!
    disown "$_TITLE_WATCH_PID" 2>/dev/null || :
    unset _TITLE_SHELL_PID
fi

# Keep existing non-title prompt hooks (e.g. systemd OSC context), drop Fedora's
# default OSC 0 title hook from /etc/bashrc, and run _title last so nothing
# overwrites the window title.
_prompt_command_new=()
if [[ "$(declare -p PROMPT_COMMAND 2>/dev/null)" == "declare -a "* ]]; then
    for _prompt_command_part in "${PROMPT_COMMAND[@]}"; do
        _prompt_command_compact="${_prompt_command_part//[[:space:]]/}"
        if [[ -n "$_prompt_command_compact" && "$_prompt_command_compact" != "_title" && "$_prompt_command_part" != *'\033]0;'* && "$_prompt_command_part" != *'/etc/sysconfig/bash-prompt-xterm'* ]]; then
            _prompt_command_new+=("$_prompt_command_part")
        fi
    done
    _prompt_command_new+=("_title")
    PROMPT_COMMAND=("${_prompt_command_new[@]}")
else
    if [[ -z "${PROMPT_COMMAND-}" || "${PROMPT_COMMAND//[[:space:]]/}" == "_title" || "$PROMPT_COMMAND" == *'\033]0;'* || "$PROMPT_COMMAND" == *'/etc/sysconfig/bash-prompt-xterm'* ]]; then
        PROMPT_COMMAND="_title"
    else
        _prompt_command_rest=""
        IFS=';' read -r -a _prompt_command_parts <<< "${PROMPT_COMMAND-}"
        for _prompt_command_part in "${_prompt_command_parts[@]}"; do
            _prompt_command_compact="${_prompt_command_part//[[:space:]]/}"
            if [[ -n "$_prompt_command_compact" && "$_prompt_command_compact" != "_title" ]]; then
                _prompt_command_rest="${_prompt_command_rest:+$_prompt_command_rest; }${_prompt_command_part# }"
            fi
        done
        PROMPT_COMMAND="${_prompt_command_rest:+$_prompt_command_rest; }_title"
        unset _prompt_command_rest _prompt_command_parts
    fi
fi
unset _prompt_command_new _prompt_command_part _prompt_command_compact

# O terminfo do kitty não tem a capacidade E3, então o clear do ncurses
# deixa o histórico de rolagem. Envia ESC[3J para apagar como no macOS.
clear() {
    command clear "$@"
    [[ " $* " == *" -x "* ]] || printf '\033[3J'
}
