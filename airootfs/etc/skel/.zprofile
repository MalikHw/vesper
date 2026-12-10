# Vesper: start the desktop automatically on tty1
if [[ -z "${WAYLAND_DISPLAY:-}" && -z "${DISPLAY:-}" && "${XDG_VTNR:-}" == 1 ]]; then
    exec vesper-session
fi
