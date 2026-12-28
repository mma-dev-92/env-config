# nvim

No need for the introduction. The config is in `nvim/nvim`.

## Requirements

- Neovim 0.12 or newer. If the distro package is older, use the official
  [release](https://github.com/neovim/neovim/releases).
- A C compiler and `tree-sitter-cli` (for the parsers).
- `ripgrep` and `fd` (search in Telescope).
- `nodejs` and `npm` (Mason needs them for `pyright`).
- `black`, `isort`, `ruff` (Python formatting and linting; Arch: `python-black python-isort ruff`).
- `lua` and `luarocks` (for `luacheck`).

Arch:

```bash
sudo pacman -S --needed neovim tree-sitter-cli ripgrep fd nodejs npm python-black python-isort ruff lua luarocks gcc
```

## Setup

Back up existing Neovim folders (see the rules in the main README), then:

```bash
ln -s "$REPO/nvim/nvim" ~/.config/nvim

# plugins, at the versions recorded in lazy-lock.json
nvim --headless "+Lazy! restore" +qa
# language servers and formatter, then syntax parsers
nvim --headless -c "MasonInstall lua-language-server pyright stylua" \
  -c "lua require('nvim-treesitter').install({'c','lua','python','markdown'}):wait(300000)" -c qa
```

## luacheck

The Lua linter is not installed by Mason: the 1.2.0 release crashes on Lua 5.5.

If `lua -v` says 5.5, install the development version:

```bash
luarocks --lua-version=5.5 --local install --dev luacheck
ln -s ~/.luarocks/bin/luacheck ~/.local/bin/luacheck
```

On older Lua, use the distro's `luacheck` package or `luarocks --local install luacheck`.

## Check

- `luacheck --version` runs.
- `:checkhealth`, `:Lazy` and `:Mason` show no errors. Warnings about missing Perl, Ruby,
  Python providers or unused languages are fine.
- In a Python file there is syntax highlighting, and `gd` and `K` work.

Known: `luacheck` reports `vim` as an undefined global in the Neovim config files.
