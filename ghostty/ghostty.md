# Ghostty

Terminal config in `ghostty/config`. It uses the JetBrainsMono Nerd Font (`ttf-jetbrains-mono-nerd`).

## Setup

Install `ghostty`, then (back up an existing config first):

```bash
mkdir -p ~/.config/ghostty
ln -s "$REPO/ghostty/config" ~/.config/ghostty/config
```

Reload with `Ctrl+Shift+,`.

## Check

`ghostty +validate-config` reports no errors.

## Notes

- The first line includes the Omarchy theme colors. The `?` makes it optional, so on other
  distros Ghostty starts with its default colors. There, add `theme = Catppuccin Macchiato`
  (see `ghostty +list-themes` for the exact name).
- On Omarchy, `omarchy display text size` and `omarchy font set` change this file in the repo.
