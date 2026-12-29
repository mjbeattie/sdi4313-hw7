#!/usr/bin/env bash
set -euo pipefail

export PATH="$HOME/.local/bin:$PATH"

if ! command -v uv >/dev/null 2>&1; then
    echo "Installing uv..."
    curl -LsSf https://astral.sh/uv/install.sh | sh
    export PATH="$HOME/.local/bin:$PATH"
fi

echo "Installing sqlite3 CLI..."
if ! command -v sqlite3 >/dev/null 2>&1; then
    sudo rm -f /etc/apt/sources.list.d/yarn.list
    sudo apt-get update && sudo apt-get install -y sqlite3
fi
sqlite3 --version

echo "Syncing Python environment with uv..."
uv sync

echo "Checking the environment..."
uv run python --version
uv run pip check

echo "Registering the Jupyter kernel..."
uv run python -m ipykernel install \
    --user \
    --name="sdi4313-hw6" \
    --display-name="Python (sdi4313-hw6)"

# Auto-activate uv virtual environment in new interactive shells
if ! grep -q "source .*/.venv/bin/activate" ~/.bashrc; then
  echo 'source /workspaces/sdi4313-hw6/.venv/bin/activate' >> ~/.bashrc
fi
