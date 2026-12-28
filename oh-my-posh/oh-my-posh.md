# Oh-my-posh

It is nice to set up oh-my-posh. To do it, just follow those instructions. First, install it
(for x86_64; `curl` is used, since `wget` is not installed on every distro).

```shell
mkdir -p ~/.local/bin
curl -fL https://github.com/JanDeDobbeleer/oh-my-posh/releases/latest/download/posh-linux-amd64 -o ~/.local/bin/oh-my-posh
chmod +x ~/.local/bin/oh-my-posh
```

Make sure `~/.local/bin` is on your `PATH`.

Link `my-theme.omp.json` from the cloned repository (run from its root directory).

```shell
mkdir -p ~/.config/poshthemes
ln -s "$PWD/oh-my-posh/my-theme.omp.json" ~/.config/poshthemes/my-theme.omp.json
```

Add the following line to the end of the `~/.bashrc` file.

```shell
eval "$(oh-my-posh init bash --config ~/.config/poshthemes/my-theme.omp.json)"
```

The terminal needs a [Nerd Font](https://www.nerdfonts.com/) to show the icons.
