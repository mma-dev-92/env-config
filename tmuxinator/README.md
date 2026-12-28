# tmuxinator

Recreates tmux session layouts.

## Setup

Install it with the package manager if available, otherwise with Ruby:

```bash
gem install --user-install tmuxinator
```

Then make sure the gem `bin` directory is on `PATH` (the installer prints it).

`example_config.yml` is a template for a project (it uses `yazi`, `lazygit` and `nvim`).
Copy it, do not link it, and adjust `name` and `root`:

```bash
mkdir -p ~/.config/tmuxinator
cp "$REPO/tmuxinator/example_config.yml" ~/.config/tmuxinator/<project>.yml
```
