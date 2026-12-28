# Jupyter and jupyter extensions

Jupyter Lab with vim key bindings, autocompletion and the Catppuccin theme. It is installed per
virtual environment, so do this only for a project that needs it.

## Setup

In the project directory:

```bash
python3 -m venv .venv
source .venv/bin/activate
pip install --upgrade pip
pip install jupyterlab jupyterlab-vim jupyterlab-lsp python-lsp-server catppuccin-jupyterlab
```

Run it with `jupyter lab`.

## Settings (by hand, in the UI)

- Settings > Settings Editor > Code Completion: enable `continuousHinting` for suggestions while typing.
- Settings > Theme: choose Catppuccin (it is important not to get blind, right?).
