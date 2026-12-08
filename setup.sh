#!/usr/bin/env bash
# One-time setup: install uv (if needed), sync the Python environment, and create .env.
set -euo pipefail
cd "$(dirname "$0")"

if [ -f "$HOME/.local/bin/env" ]; then
    # shellcheck disable=SC1091
    source "$HOME/.local/bin/env"
fi

if ! command -v uv >/dev/null 2>&1; then
    echo "uv not found — installing uv..."
    curl -LsSf https://astral.sh/uv/install.sh | sh
    export PATH="$HOME/.local/bin:$PATH"
fi

uv sync

if [ -f .env ]; then
    echo ".env already exists, leaving it as it is."
else
    cp .env.example .env
    read -rsp "Hugging Face token (press Enter to skip): " token
    echo
    if [ -n "$token" ]; then
        sed -i "s|^HF_TOKEN=.*|HF_TOKEN=${token}|" .env
    fi
    chmod 600 .env
    echo "Created .env"
fi

echo "Done. Start Jupyter with: uv run python -m jupyterlab cosmos-3/"
