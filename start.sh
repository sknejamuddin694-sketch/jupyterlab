#!/usr/bin/env bash
set -euo pipefail

: "${JUPYTER_TOKEN:?Set JUPYTER_TOKEN as a secret environment variable}"

PORT="${PORT:-7860}"
exec start-notebook.py \
  --ServerApp.ip=0.0.0.0 \
  --ServerApp.port="${PORT}" \
  --ServerApp.open_browser=False \
  --ServerApp.allow_remote_access=True \
  --ServerApp.root_dir=/home/jovyan/work
