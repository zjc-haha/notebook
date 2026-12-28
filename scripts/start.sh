#!/usr/bin/env bash
set -euo pipefail

NOTEBOOK_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$NOTEBOOK_DIR"

echo "正在启动 JupyterLab（目录: $NOTEBOOK_DIR，环境: py-learn）..."
exec conda run --no-capture-output -n py-learn jupyter lab --notebook-dir="$NOTEBOOK_DIR" "$@"
