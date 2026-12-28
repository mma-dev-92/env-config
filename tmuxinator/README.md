# tmuxinator

Recreates tmux session layouts.

## Setup

Install it with the package manager if available, otherwise with Ruby:

```bash
# erb is not part of the ruby package on every distro (e.g. Arch)
gem install --user-install erb tmuxinator
ln -s "$(gem env user_gemhome)/bin/tmuxinator" ~/.local/bin/tmuxinator
```

Check with `tmuxinator version` and `tmuxinator doctor`.

`example_config.yml` is a template for a project (it uses `yazi`, `lazygit` and `nvim`).
Copy it, do not link it, and adjust `name` and `root`:

```bash
mkdir -p ~/.config/tmuxinator
cp "$REPO/tmuxinator/example_config.yml" ~/.config/tmuxinator/<project>.yml
```
