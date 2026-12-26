#!/usr/bin/env bash
set -euo pipefail

if (( EUID == 0 )); then
    echo "Run as a regular user without sudo. Only APT needs sudo." >&2
    exit 1
fi

repo=$(cd -- "$(dirname -- "$0")" && pwd -P)
target="$repo/.zshrc"
rc="$HOME/.zshrc"
if [[ ! -f "$target" || -d "$rc" || "$target" == "$rc" ]]; then
    echo "Check the checkout and ~/.zshrc. Keep the repo in its own directory." >&2
    exit 1
fi

sudo apt-get update
sudo apt-get install -y --no-install-recommends \
    git zsh fzf zoxide zsh-autosuggestions zsh-syntax-highlighting

zsh -fn "$target"
if [[ ! -L "$rc" || $(readlink "$rc") != "$target" ]]; then
    backup=""
    if [[ -e "$rc" || -L "$rc" ]]; then
        backup=$(mktemp -d "$HOME/.dotfiles-backup.XXXXXX")
        mv "$rc" "$backup/"
        echo "Previous configuration saved to $backup/.zshrc"
    fi
    if ! ln -s "$target" "$rc"; then
        if [[ -n "$backup" ]]; then mv "$backup/.zshrc" "$rc"; fi
        exit 1
    fi
fi

shell_path=$(command -v zsh)
if [[ "${SHELL:-}" != "$shell_path" && ! "${SHELL:-}" -ef "$shell_path" ]]; then
    chsh -s "$shell_path"
fi
echo "Open a second SSH session to verify Zsh before closing this one."
