export PATH="$HOME/.local/bin:$HOME/go/bin:$HOME/.lmstudio/bin:$PATH"

[[ -n "$SSH_CONNECTION" && "$TERM" == xterm-ghostty* ]] && export TERM="xterm-256color"

# macOS defaults config to ~/Library/Application Support; XDG-aware tools (superfile) only
# look in ~/.config when this is set. Linux already defaults to ~/.config, so keep it Darwin-only.
[[ "$OSTYPE" == darwin* ]] && export XDG_CONFIG_HOME="${XDG_CONFIG_HOME:-$HOME/.config}"

# /etc/zprofile defaults LANG to C.UTF-8; promote to Czech where generated (macOS: UTF, Linux: utf8)
[[ "$(locale -a)" == *cs_CZ.[Uu][Tt][Ff]* ]] && export LANG=cs_CZ.UTF-8 || export LANG=C.UTF-8

command_exists() { (( $+commands[$1] || $+functions[$1] )) }

if [ -d "/opt/homebrew" ]; then
   eval "$(/opt/homebrew/bin/brew shellenv)"
elif [ -d "/home/linuxbrew/.linuxbrew" ]; then
    eval "$(/home/linuxbrew/.linuxbrew/bin/brew shellenv)"
fi

if [ -d "$HOME/.oh-my-zsh" ]; then
    export ZSH="$HOME/.oh-my-zsh"
elif [ -d "/usr/share/oh-my-zsh" ]; then
    export ZSH="/usr/share/oh-my-zsh"
fi
if [ -f "$ZSH/oh-my-zsh.sh" ]; then
    HIST_STAMPS="dd.mm.yyyy"
    ZSH_CACHE_DIR="${XDG_CACHE_HOME:-$HOME/.cache}/oh-my-zsh"
    ZSH_COMPDUMP="$ZSH_CACHE_DIR/.zcompdump"
    ZOXIDE_CMD_OVERRIDE="j"

    plugins=(
        colored-man-pages
        fzf
        mise
        rust
        starship
        zoxide
    )

    source $ZSH/oh-my-zsh.sh
fi

# Syntax highlighting plugin
if [ -f "/usr/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh" ]; then
    source "/usr/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh" # Fedora
elif [ -f "/usr/share/zsh/plugins/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh" ]; then
    source "/usr/share/zsh/plugins/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh" # CachyOS
elif command_exists brew && [ -f "$(brew --prefix)/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh" ]; then
    source $(brew --prefix)/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh # macOS
fi

if command_exists nvim; then
    export EDITOR="nvim"
else
    export EDITOR="nano"
fi

if command_exists eza; then
    alias ls="eza --group-directories-first --icons=auto"
    alias ll="ls -lga --git"
else
    alias ll="ls -la"
fi

if command_exists batcat; then
    alias bat="batcat"
fi

alias lzd='lazydocker'
alias lzg='lazygit'

ZSH_ARGZERO=${commands[zsh]:-$ZSH_ARGZERO}
command_exists atuin && eval "$(atuin init zsh)"
command_exists wt && eval "$(command wt config shell init zsh)"

if ! command_exists omz; then
    autoload -Uz compinit && compinit
fi

if command_exists tmux && [[ -z "$TMUX" ]] && [[ -n "$SSH_CONNECTION" ]]; then
    tmux attach-session -t main || tmux new-session -s main
fi
