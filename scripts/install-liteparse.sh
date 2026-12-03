#!/usr/bin/env bash
# Install the verified LiteParse release in an isolated environment.
set -euo pipefail
VENV="${LITEPARSE_VENV:-$HOME/.local/share/liteparse-venv}"
PYTHON="${PYTHON:-python3}"
"$PYTHON" -m venv "$VENV"
"$VENV/bin/python" -m pip install 'liteparse==2.21.5'
"$VENV/bin/lit" --version
printf '%s\n' 'Review model terms: https://huggingface.co/llamaindex/OCRia-nano-1/blob/main/LICENSE'
printf '%s' 'Download OCRia-nano weights and ONNX Runtime? [y/N] '
read -r answer
case "$answer" in
  y|Y|yes|YES) "$VENV/bin/lit" models pull ocria-nano; "$VENV/bin/lit" models list ;;
  *) printf '%s\n' 'Model download skipped.' ;;
esac
printf 'CLI: %s/bin/lit\n' "$VENV"
