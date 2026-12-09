# Vesper Linux zsh config (grml-zsh-config provides the base)
alias ll='ls -lah --color=auto'
alias ff='fastfetch'
alias install-vesper='sudo vesper-installer'
export EDITOR=nano
export BROWSER=firefox
if [[ -o interactive && -z "${VESPER_FETCH_DONE:-}" ]]; then
    export VESPER_FETCH_DONE=1
    command -v fastfetch >/dev/null 2>&1 && fastfetch
fi
