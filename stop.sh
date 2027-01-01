#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "$0")" && pwd)"
LOCAL_DATA="$ROOT_DIR/.local-data"
PG_BIN="/Library/PostgreSQL/18/bin"

for name in frontend backend engine; do
  pidfile="$LOCAL_DATA/${name}.pid"
  if [[ -f "$pidfile" ]]; then
    pid="$(cat "$pidfile")"
    if kill -0 "$pid" 2>/dev/null; then
      echo "[stop] Stopping $name (PID $pid)..."
      kill "$pid" 2>/dev/null || true
    fi
    rm -f "$pidfile"
  fi
done

if [[ -d "$LOCAL_DATA/pgdata" ]] && "$PG_BIN/pg_isready" -h 127.0.0.1 -p 5433 >/dev/null 2>&1; then
  echo "[stop] Stopping local PostgreSQL 18..."
  "$PG_BIN/pg_ctl" -D "$LOCAL_DATA/pgdata" stop -m fast
fi

echo "[stop] All services stopped."
