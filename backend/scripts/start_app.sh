#!/usr/bin/env bash
# Start the backend API.
#
# In Cloudera AI Workbench the port comes from CDSW_APP_PORT and the app must
# bind to 127.0.0.1. Outside Workbench it falls back to port 8000.
set -euo pipefail

BACKEND_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
PORT="${CDSW_APP_PORT:-8000}"

# Locally, use backend/.venv even if it isn't activated. In Workbench
# (CDSW_APP_PORT set) or with a venv already active, use python3 from PATH.
PYTHON=python3
if [[ -z "${CDSW_APP_PORT:-}" && -z "${VIRTUAL_ENV:-}" && -x "$BACKEND_DIR/.venv/bin/python3" ]]; then
  PYTHON="$BACKEND_DIR/.venv/bin/python3"
fi

"$PYTHON" -m pip install -q -r "$BACKEND_DIR/requirements.txt"

exec "$PYTHON" -m uvicorn app.main:app \
  --app-dir "$BACKEND_DIR" \
  --host 127.0.0.1 \
  --port "$PORT"
