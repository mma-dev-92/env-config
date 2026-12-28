# yazi

Yazi is a cli file manager for linux. It is extremely fast (written in rust) and high configurable.

## Setup

Install `yazi` with the package manager. If the distro does not have it, use the official
[release binaries](https://github.com/sxyazi/yazi/releases).

```bash
mkdir -p ~/.config/yazi
ln -s "$REPO/yazi/yazi/yazi.toml" ~/.config/yazi/yazi.toml
curl -fL https://raw.githubusercontent.com/catppuccin/yazi/main/themes/macchiato/catppuccin-macchiato-green.toml \
  -o ~/.config/yazi/theme.toml
```

## Check

`yazi` starts without config errors and shows hidden files. Newer yazi versions call the
`[manager]` section of `yazi.toml` `[mgr]`: if the settings are ignored, rename it.
