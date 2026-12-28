# nvim

No need for the introduction.

## Installation

First, clone the github repo.

```shell
git clone git@github.com:neovim/neovim.git
```

To build from source, first install all dependencies.
```shell
sudo apt-get install ninja-build gettext cmake unzip curl build-essential
```

Navigate to the directory containing cloned neovim repo and execute the following commands
to compile it from the source.
```shell
make CMAKE_BUILD_TYPE=RelWithDebInfo
```

Now, it is time to create a deb package and install it.
```shell
cd build
sudo cpack -G DEB && sudo dpkg -i nvim-linux64.deb
nvim --version  # to check if the installation was successful
```

Remove the directory containing cloned repo, you do not need it anymore.

## Configuration files

Copy the `nvim/nvim` directory to the location for your nvmi configuration.

## Python packages:

```shell
sudo pacman -S python-black python-isort
pip install pynvim
```


## luacheck

The Lua linter is not installed by Mason: its release (1.2.0) crashes on Lua 5.5.
On a system with Lua 5.5, install the development version and put it on `PATH`:

```shell
luarocks --lua-version=5.5 --local install --dev luacheck
ln -s ~/.luarocks/bin/luacheck ~/.local/bin/luacheck
```
