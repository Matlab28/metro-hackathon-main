#!/bin/sh
set -eu

ROOT_DIR=$(CDPATH= cd -- "$(dirname -- "$0")/.." && pwd)
cd "$ROOT_DIR"

if [ ! -x ".venv/bin/python" ]; then
  echo "Missing .venv. Run: npm run setup" >&2
  exit 1
fi

if [ ! -d "frontend/node_modules" ]; then
  echo "Missing frontend/node_modules. Run: npm run setup" >&2
  exit 1
fi

mkdir -p .ultralytics
export YOLO_CONFIG_DIR="$ROOT_DIR/.ultralytics"

if [ -f "backend/.env" ]; then
  set -a
  . "backend/.env"
  set +a
fi

cleanup() {
  trap - INT TERM EXIT
  kill "$BACKEND_PID" "$FRONTEND_PID" 2>/dev/null || true
  wait "$BACKEND_PID" "$FRONTEND_PID" 2>/dev/null || true
}

trap cleanup INT TERM EXIT

.venv/bin/python -m uvicorn main:app --app-dir backend --host 127.0.0.1 --port 8000 &
BACKEND_PID=$!

npm --prefix frontend run dev &
FRONTEND_PID=$!

wait "$BACKEND_PID" "$FRONTEND_PID"
