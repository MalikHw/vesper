# ✦ Nebula Linux — zsh
HISTFILE=~/.zsh_history; HISTSIZE=50000; SAVEHIST=50000
setopt AUTO_CD HIST_IGNORE_ALL_DUPS HIST_REDUCE_BLANKS SHARE_HISTORY INC_APPEND_HISTORY INTERACTIVE_COMMENTS
autoload -Uz compinit && compinit -d ~/.cache/zcompdump
zstyle ':completion:*' menu select
zstyle ':completion:*' matcher-list 'm:{a-z}={A-Za-z}'
bindkey -e
bindkey '^[[A' history-search-backward; bindkey '^[[B' history-search-forward

for f in /usr/share/zsh/plugins/zsh-autosuggestions/zsh-autosuggestions.zsh \
         /usr/share/zsh/plugins/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh; do [ -r "$f" ] && source "$f"; done
ZSH_AUTOSUGGEST_HIGHLIGHT_STYLE='fg=#4a4378'
command -v fzf >/dev/null && source <(fzf --zsh)
command -v zoxide >/dev/null && eval "$(zoxide init zsh --cmd cd)"
export FZF_DEFAULT_OPTS='--height 40% --layout=reverse --border=rounded --color=bg+:#1f1b40,fg:#e7e3ff,hl:#9b7bff,hl+:#6edcf0,pointer:#ff6eb4,prompt:#9b7bff,info:#8e88b8'
export EDITOR=nvim VISUAL=nvim BAT_THEME=ansi

alias ls='eza --icons --group-directories-first'
alias ll='eza -l --icons --git --group-directories-first'
alias la='eza -la --icons --git --group-directories-first'
alias tree='eza --tree --icons'
alias cat='bat --paging=never --style=plain'
alias grep='grep --color=auto'
alias update='sudo pacman -Syu'
alias cleanup='sudo pacman -Rns $(pacman -Qtdq) 2>/dev/null; sudo pacman -Sc'
alias ports='ss -tulpn'
alias myip='curl -s ifconfig.me; echo'
alias please='sudo $(fc -ln -1)'
alias nebula='nebula-hello'
mkcd() { mkdir -p "$1" && cd "$1"; }
extract() { case "$1" in *.tar.*|*.tgz) tar xf "$1";; *.zip) unzip "$1";; *.7z) 7z x "$1";; *.gz) gunzip "$1";; *) echo "don't know how to extract $1";; esac; }

command -v starship >/dev/null && eval "$(starship init zsh)"
[[ -o interactive && -z "$NEBULA_QUIET" ]] && command -v nebula-hello >/dev/null && nebula-hello
