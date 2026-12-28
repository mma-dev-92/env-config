# env-config

This is my personal Linux environment configuration.

I am trying to organize my dev workflow according to unix software
principle, which states that each program should be used for one
thing and one thing only.

## New machine

```shell
git clone git@github.com:mma-dev-92/env-config.git ~/Projects/env-config   # needs an SSH key on GitHub
# without a key: git clone https://github.com/mma-dev-92/env-config.git ~/Projects/env-config
cd ~/Projects/env-config && claude
```

Then tell Claude: **"Set up my environment by following README.md."**

## Instructions for the agent setting up the machine

### Rules

- The target is any Linux distribution. Check the distro, CPU architecture and what is already
  installed first, and skip finished steps.
- Install packages with the distro's package manager. Package names in these notes are Arch names.
- Ask before running anything with `sudo`, and before replacing a shell or desktop default.
- Never overwrite an existing config. Move it aside first, e.g.
  `mv ~/.config/nvim ~/.config/nvim.bak.$(date +%s)`, and tell me where it went.
  For Neovim also move `~/.local/share/nvim`, `~/.local/state/nvim` and `~/.cache/nvim`.
- Link configs into this repo (`ln -s`), do not copy them.
- The repo must stay where it is after linking. The expected place is `~/Projects/env-config`.
- After each tool, run its check and report what failed or was skipped.

The commands in the notes assume:

```bash
REPO="$HOME/Projects/env-config"
mkdir -p ~/.config ~/.local/bin
export PATH="$HOME/.local/bin:$PATH"   # make sure ~/.bashrc or the distro does this too
```

### Ask me first

1. Which terminal: the one already installed (e.g. Ghostty) or Kitty?
2. Which optional tools do I want this time?
3. Git name and email, if `git config --global user.name` is empty.

### Order

Base packages: `git curl unzip gcc make` and a [Nerd Font](https://www.nerdfonts.com/)
(`ttf-jetbrains-mono-nerd`, or `ttf-hack-nerd` for Kitty).

| Step | Tool | Notes | Required |
|------|------|-------|----------|
| 1 | Neovim (editor) | [nvim/nvim.md](nvim/nvim.md) | yes |
| 2 | tmux (terminal multiplexer) | [tmux/tmux.md](tmux/tmux.md) | yes |
| 3 | oh-my-posh (prompt) | [oh-my-posh/oh-my-posh.md](oh-my-posh/oh-my-posh.md) | yes |
| 4 | Terminal | [ghostty/ghostty.md](ghostty/ghostty.md) or [kitty/kitty.md](kitty/kitty.md) | one of them |
| 5 | yazi (file manager) | [yazi/yazi.md](yazi/yazi.md) | optional |
| 6 | lazygit (git) | [lazygit/README.md](lazygit/README.md) | optional |
| 7 | tmuxinator (tmux session layouts) | [tmuxinator/README.md](tmuxinator/README.md) | optional |
| 8 | Jupyter Lab | [jupyter/jupyter.md](jupyter/jupyter.md) | optional |

Steps 1 to 3 were tested on Omarchy (Arch) in December 2026. Steps 5 to 8 have not been
tested with these notes, so check them against each project's current documentation.

### Finally, check by hand

Ask me to confirm that `Ctrl+h/j/k/l` moves between Neovim splits and tmux panes, and that
the icons show correctly in the terminal and in the prompt.
