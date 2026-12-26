# History and tab completion
HISTFILE="$HOME/.zsh_history"
HISTSIZE=5000
SAVEHIST=5000
setopt APPEND_HISTORY HIST_IGNORE_DUPS HIST_IGNORE_SPACE
autoload -Uz compinit
compinit -i

PROMPT='%F{yellow}[server] %n@%m%f %~ %# '

alias x='exit'
alias lfg="echo \"Let's fucking go!\""

# Git
alias gst='git status'
alias gco='git checkout'
alias gl='git pull'
alias gp='git push'

# System
alias disk='df -h'
alias memory='free -h'
alias ports='ss -tulpn'
alias services='systemctl list-units --type=service'
alias logs='journalctl -f'

if command -v zoxide >/dev/null; then
    eval "$(zoxide init zsh)"
fi

# Older Debian packages ship fzf key bindings as a separate script.
if command -v fzf >/dev/null; then
    if fzf --zsh >/dev/null 2>&1; then
        source <(fzf --zsh)
    elif [[ -r /usr/share/doc/fzf/examples/key-bindings.zsh ]]; then
        source /usr/share/doc/fzf/examples/key-bindings.zsh
    fi
fi

# Keep syntax highlighting last.
for plugin in zsh-autosuggestions zsh-syntax-highlighting; do
    if [[ -r /usr/share/$plugin/$plugin.zsh ]]; then
        source "/usr/share/$plugin/$plugin.zsh"
    fi
done
unset plugin
