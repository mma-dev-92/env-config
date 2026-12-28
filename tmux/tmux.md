# TMUX

Tmux is terminal multiplexer, useful for session management. The prefix is `Ctrl+s`.

## Setup

Install `tmux` with the package manager. The config expects everything under `~/.config/tmux`,
and `~/.tmux.conf` must not exist.

```bash
mkdir -p ~/.config/tmux/plugins
ln -s "$REPO/tmux/tmux.conf" ~/.config/tmux/tmux.conf
git clone https://github.com/tmux-plugins/tpm ~/.config/tmux/plugins/tpm

# install the plugins using a temporary server
tmux -L setup new -d -s s
tmux -L setup run-shell "$HOME/.config/tmux/plugins/tpm/bin/install_plugins"
tmux -L setup kill-server
```

A tmux server that is already running keeps its old settings until it is restarted
(ask before stopping it).

## Check

- `ls ~/.config/tmux/plugins` lists `tmux` (catppuccin) and `vim-tmux-navigator`.
- In a new session the status bar is at the top, window tabs show the window name.
- `Ctrl+h/j/k/l` moves between panes and Neovim splits (needs the Neovim config from this repo).

## Notes

- `prefix j` goes up and `prefix k` goes down in the current config.
- On Omarchy, do not run `omarchy refresh tmux`: it writes the defaults through the link into this repo.
