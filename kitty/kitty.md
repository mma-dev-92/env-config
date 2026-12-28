# kitty

Kitty is a terminal emulator. It is fast and highly customizable.

## Setup

Install `kitty` with the package manager (or the official
[installer](https://sw.kovidgoyal.net/kitty/binary/) if the package is very old), and the
Hack Nerd Font (`ttf-hack-nerd`).

```bash
mkdir -p ~/.config/kitty
ln -s "$REPO/kitty/kitty.conf" ~/.config/kitty/kitty.conf
```

`kitty.conf` includes `current-theme.conf`, which is created by choosing the theme:

```bash
kitten themes --reload-in=all Catppuccin-Macchiato
```

This command can also edit `kitty.conf`, so check `git diff` afterwards.

Ask before making kitty the default terminal; how to do that depends on the distro.
