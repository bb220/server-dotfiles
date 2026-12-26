# Server dotfiles

Lightweight Zsh configuration for Debian servers. The yellow `[server]` prompt shows your username, hostname and current directory.

## Install

Use a regular account with sudo access. Keep your current SSH session open while you test.

```bash
sudo apt update
sudo apt install -y git ca-certificates
git clone https://github.com/bb220/server-dotfiles.git ~/dotfiles
cd ~/dotfiles
./install.sh
```

The installer uses APT to install Git, Zsh, fzf, zoxide, autosuggestions and syntax highlighting. It backs up any existing `~/.zshrc`, links it to the checkout and requests Zsh as your login shell. Only APT runs with sudo.

Open a second SSH session and run `ls -l ~/.zshrc` and `alias gst`. If your account cannot use chsh, run `zsh` to try the setup manually.

## Shortcuts

| Command | Action |
| --- | --- |
| `x` | Exit the shell |
| `z NAME` | Jump to a directory zoxide has learned |
| Ctrl-R | Search history with fzf |
| `gst`, `gco`, `gl`, `gp` | Git status, checkout, pull, push |
| `disk`, `memory` | Show disk and memory usage |
| `ports` | List listening TCP and UDP sockets |
| `services` | List loaded systemd services |
| `logs` | Follow journal entries accessible to your account |

## Update or restore

Keep the checkout in place. Edits through the symlink change the tracked file, so keep secrets out of it.

```bash
cd ~/dotfiles
git pull --ff-only
exec zsh
```

Rerun `./install.sh` if dependencies change. To restore a previous configuration, verify the link with `ls -l ~/.zshrc`, then replace it with the backup using the exact path printed during installation. For example, substitute your backup directory below.

```bash
mv -i ~/.dotfiles-backup.XXXXXX/.zshrc ~/.zshrc
```

If you had no previous file, use `unlink ~/.zshrc` after verifying the link. To return to Bash if it was your previous login shell, run `chsh -s /bin/bash`. Packages remain installed.
