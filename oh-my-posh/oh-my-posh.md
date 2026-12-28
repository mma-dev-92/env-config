# Oh-my-posh

Prompt for bash, using the theme `my-theme.omp.json`. It needs a
[Nerd Font](https://www.nerdfonts.com/) in the terminal.

## Setup

Install the release binary (use `posh-linux-arm64` on ARM):

```bash
curl -fL https://github.com/JanDeDobbeleer/oh-my-posh/releases/latest/download/posh-linux-amd64 -o ~/.local/bin/oh-my-posh
chmod +x ~/.local/bin/oh-my-posh
```

Link the theme and load it at the end of `~/.bashrc` (add the line only once):

```bash
mkdir -p ~/.config/poshthemes
ln -s "$REPO/oh-my-posh/my-theme.omp.json" ~/.config/poshthemes/my-theme.omp.json

cp ~/.bashrc ~/.bashrc.bak.$(date +%s)
cat >> ~/.bashrc <<'EOT'

# oh-my-posh prompt
command -v oh-my-posh >/dev/null && eval "$(oh-my-posh init bash --config ~/.config/poshthemes/my-theme.omp.json)"
EOT
```

On Omarchy this replaces the `starship` prompt. Nothing else has to be changed.

## Check

Open a new terminal: the prompt shows user@host, the path and the git branch, with icons.
