#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "$0")" && pwd)"
LOCAL_DATA="$ROOT_DIR/.local-data"
PG_BIN="/Library/PostgreSQL/18/bin"
PGDATA="$LOCAL_DATA/pgdata"
PGRUN="$LOCAL_DATA/run"
LOGS="$LOCAL_DATA/logs"
PY_BIN="/usr/local/bin/python3.14"
if [[ ! -x "$PY_BIN" ]]; then PY_BIN="$(command -v python3)"; fi

mkdir -p "$PGRUN" "$LOGS"

# 1. Ensure local isolated PostgreSQL 18 cluster is running on 127.0.0.1:5433
if [[ ! -d "$PGDATA" ]]; then
  echo "[start] Initializing local PostgreSQL 18 cluster in $PGDATA..."
  "$PG_BIN/initdb" -D "$PGDATA" -U nqt_app --auth=trust --encoding=UTF8 --locale=C
fi

if ! "$PG_BIN/pg_isready" -h 127.0.0.1 -p 5433 >/dev/null 2>&1; then
  echo "[start] Starting PostgreSQL 18 on 127.0.0.1:5433..."
  "$PG_BIN/pg_ctl" -D "$PGDATA" -l "$LOGS/postgres.log" -o "-p 5433 -h 127.0.0.1 -k $PGRUN" start
  for _ in {1..20}; do
    if "$PG_BIN/pg_isready" -h 127.0.0.1 -p 5433 >/dev/null 2>&1; then break; fi
    sleep 0.5
  done
fi

if ! "$PG_BIN/psql" -h 127.0.0.1 -p 5433 -U nqt_app -d postgres -tAc "SELECT 1 FROM pg_database WHERE datname='tcs_nqt_compiler'" | grep -q 1; then
  echo "[start] Creating database tcs_nqt_compiler..."
  "$PG_BIN/createdb" -h 127.0.0.1 -p 5433 -U nqt_app tcs_nqt_compiler
fi

# 2. Start isolated execution engine microservice on 127.0.0.1:2358
if ! curl -sf http://127.0.0.1:2358/health >/dev/null 2>&1; then
  echo "[start] Starting isolated execution engine on http://127.0.0.1:2358..."
  nohup "$PY_BIN" "$ROOT_DIR/execution-engine/server.py" >"$LOGS/engine.log" 2>&1 &
  echo $! >"$LOCAL_DATA/engine.pid"
  for _ in {1..20}; do
    if curl -sf http://127.0.0.1:2358/health >/dev/null 2>&1; then break; fi
    sleep 0.3
  done
fi

# 3. Start Spring Boot backend on 127.0.0.1:8088
JAR_PATH="$ROOT_DIR/backend/target/tcs-nqt-compiler-1.0.0.jar"
if [[ ! -f "$JAR_PATH" ]]; then
  echo "[start] Building Spring Boot backend..."
  "$ROOT_DIR/.tools/apache-maven-3.9.9/bin/mvn" -f "$ROOT_DIR/backend/pom.xml" -q package -DskipTests
fi

if ! curl -sf http://127.0.0.1:8088/api/engine/health >/dev/null 2>&1; then
  echo "[start] Starting Spring Boot backend on http://127.0.0.1:8088..."
  JAVA_BIN="/Library/Java/JavaVirtualMachines/jdk-21.jdk/Contents/Home/bin/java"
  if [[ ! -x "$JAVA_BIN" ]]; then JAVA_BIN="$(command -v java)"; fi
  nohup "$JAVA_BIN" -jar "$JAR_PATH" --server.port=8088 >"$LOGS/backend.log" 2>&1 &
  echo $! >"$LOCAL_DATA/backend.pid"
  for _ in {1..40}; do
    if curl -sf http://127.0.0.1:8088/api/engine/health >/dev/null 2>&1; then break; fi
    sleep 0.5
  done
fi

# 4. Start Vite React frontend on http://127.0.0.1:5173
if ! curl -sf http://127.0.0.1:5173 >/dev/null 2>&1; then
  echo "[start] Starting React frontend on http://127.0.0.1:5173..."
  nohup "$ROOT_DIR/frontend/node_modules/.bin/vite" "$ROOT_DIR/frontend" --port 5173 --host 127.0.0.1 >"$LOGS/frontend.log" 2>&1 </dev/null &
  echo $! >"$LOCAL_DATA/frontend.pid"
  for _ in {1..30}; do
    if curl -sf http://127.0.0.1:5173 >/dev/null 2>&1; then break; fi
    sleep 0.5
  done
fi

echo ""
echo "TCS NQT Online Coding Compiler is running:"
echo "  Frontend:         http://127.0.0.1:5173"
echo "  Spring Boot API:  http://127.0.0.1:8088"
echo "  Execution Engine: http://127.0.0.1:2358/health"
echo "  PostgreSQL 18:    127.0.0.1:5433/tcs_nqt_compiler"
echo "  Logs:             $LOGS"
