# lazygit

## Setup

Install `lazygit` with the package manager, or from the
[release page](https://github.com/jesseduffield/lazygit/releases) into `~/.local/bin`.

## Color Theme (Catppuccin Macchiato)

```bash
git clone https://github.com/catppuccin/lazygit.git ~/.config/catppuccin-lazygit
mkdir -p ~/.config/lazygit && touch ~/.config/lazygit/config.yml
```

Add this alias to `~/.bashrc` (only once):

```bash
alias lazygit='lazygit --use-config-file="$HOME/.config/lazygit/config.yml,$HOME/.config/catppuccin-lazygit/themes-mergable/macchiato/blue.yml"'
```

Check the theme path in the cloned repo before adding the alias, as its folders may have been renamed.
