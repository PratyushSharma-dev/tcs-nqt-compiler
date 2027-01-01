"""Judge0-compatible HTTP server for the isolated code execution engine.

Runs as a separate OS process outside Spring Boot.
Endpoints:
- GET  /health                   Service health, compiler versions, sandbox capabilities
- GET  /languages                Judge0-compatible list of supported languages
- POST /submissions              Execute single standalone program (supports ?wait=true&base64_encoded=...)
- GET  /submissions/{token}      Fetch result of a prior submission token
- POST /submissions/batch-eval   Compile once, evaluate independently across hidden test cases
"""

from __future__ import annotations

import base64
import hmac
import json
import os
import threading
import time
from collections import OrderedDict
from http import HTTPStatus
from http.server import BaseHTTPRequestHandler, ThreadingHTTPServer
from typing import Dict, Optional
from urllib.parse import parse_qs, urlparse

from runner import (
    DEFAULT_CPU_LIMIT_SEC,
    DEFAULT_MAX_PROCESSES,
    DEFAULT_MEMORY_LIMIT_KB,
    DEFAULT_WALL_LIMIT_SEC,
    LANGUAGES,
    detect_compiler_versions,
    evaluate_batch,
    execute_single,
)
from sandbox import sandbox_capabilities

HOST = os.environ.get("ENGINE_HOST", "127.0.0.1")
PORT = int(os.environ.get("ENGINE_PORT", "2358"))
ENGINE_TOKEN = os.environ.get("ENGINE_TOKEN", "").strip()
MAX_CONCURRENT_JOBS = int(os.environ.get("ENGINE_MAX_CONCURRENT", "4"))
MAX_REQUEST_BYTES = 4 * 1024 * 1024  # 4 MB (batch eval payloads)
MAX_CACHED_RESULTS = 256

JOB_SEMAPHORE = threading.BoundedSemaphore(value=MAX_CONCURRENT_JOBS)
CACHE_LOCK = threading.Lock()
RESULT_CACHE: "OrderedDict[str, tuple[float, Dict[str, object]]]" = OrderedDict()
COMPILER_VERSIONS = detect_compiler_versions()


def _store_result(token: str, payload: Dict[str, object]) -> None:
    with CACHE_LOCK:
        RESULT_CACHE[token] = (time.time(), payload)
        RESULT_CACHE.move_to_end(token)
        while len(RESULT_CACHE) > MAX_CACHED_RESULTS:
            RESULT_CACHE.popitem(last=False)


def _get_result(token: str) -> Optional[Dict[str, object]]:
    with CACHE_LOCK:
        item = RESULT_CACHE.get(token)
        if item is None:
            return None
        ts, payload = item
        if time.time() - ts > 600:
            del RESULT_CACHE[token]
            return None
        return payload


def _maybe_b64_decode(val: Optional[str], encoded: bool) -> str:
    if val is None:
        return ""
    if not encoded:
        return str(val)
    return base64.b64decode(val).decode("utf-8", errors="replace")


def _maybe_b64_encode_dict(d: Dict[str, object], encoded: bool) -> Dict[str, object]:
    if not encoded:
        return d
    out = dict(d)
    for field in ("stdout", "stderr", "compile_output", "message"):
        val = out.get(field)
        if isinstance(val, str):
            out[field] = base64.b64encode(val.encode("utf-8")).decode("ascii")
    return out


class ExecutionHandler(BaseHTTPRequestHandler):
    server_version = "TCS-NQT-ExecutionEngine/1.0"

    def log_message(self, format: str, *args) -> None:
        # Never log source code, stdin, or hidden test cases.
        print(f"[engine] {self.address_string()} - {format % args}", flush=True)

    def _send_json(self, status: int, data: object) -> None:
        body = json.dumps(data).encode("utf-8")
        self.send_response(status)
        self.send_header("Content-Type", "application/json; charset=utf-8")
        self.send_header("Content-Length", str(len(body)))
        self.end_headers()
        self.wfile.write(body)

    def _check_auth(self) -> bool:
        if not ENGINE_TOKEN:
            return True
        provided = (
            self.headers.get("X-Engine-Token")
            or self.headers.get("X-Auth-Token")
            or ""
        ).strip()
        if not hmac.compare_digest(provided, ENGINE_TOKEN):
            self._send_json(HTTPStatus.UNAUTHORIZED, {"error": "Invalid or missing execution engine token."})
            return False
        return True

    def _read_json(self) -> Optional[Dict[str, object]]:
        length_raw = self.headers.get("Content-Length", "0")
        try:
            length = int(length_raw)
        except ValueError:
            self._send_json(HTTPStatus.BAD_REQUEST, {"error": "Invalid Content-Length header."})
            return None
        if length < 0 or length > MAX_REQUEST_BYTES:
            self._send_json(HTTPStatus.REQUEST_ENTITY_TOO_LARGE, {"error": f"Payload exceeds {MAX_REQUEST_BYTES} bytes."})
            return None
        raw = self.rfile.read(length)
        try:
            parsed = json.loads(raw.decode("utf-8"))
        except Exception:
            self._send_json(HTTPStatus.BAD_REQUEST, {"error": "Invalid JSON body."})
            return None
        if not isinstance(parsed, dict):
            self._send_json(HTTPStatus.BAD_REQUEST, {"error": "JSON body must be an object."})
            return None
        return parsed

    def do_GET(self) -> None:
        parsed = urlparse(self.path)
        path = parsed.path.rstrip("/")

        if path == "/health":
            self._send_json(HTTPStatus.OK, {
                "status": "UP",
                "engine": "isolated-runner",
                "judge0Compatible": True,
                "maxConcurrentJobs": MAX_CONCURRENT_JOBS,
                "compilers": COMPILER_VERSIONS,
                "sandbox": sandbox_capabilities(),
                "languages": list(LANGUAGES.values()),
            })
            return

        if path == "/languages":
            self._send_json(HTTPStatus.OK, [
                {"id": lang["id"], "name": lang["name"]} for lang in LANGUAGES.values()
            ])
            return

        if path.startswith("/submissions/"):
            if not self._check_auth():
                return
            token = path.split("/", 2)[2]
            qs = parse_qs(parsed.query)
            b64 = qs.get("base64_encoded", ["false"])[0].lower() == "true"
            result = _get_result(token)
            if result is None:
                self._send_json(HTTPStatus.NOT_FOUND, {"error": "Submission token not found or expired."})
                return
            self._send_json(HTTPStatus.OK, _maybe_b64_encode_dict(result, b64))
            return

        self._send_json(HTTPStatus.NOT_FOUND, {"error": "Not found."})

    def do_POST(self) -> None:
        if not self._check_auth():
            return
        parsed = urlparse(self.path)
        path = parsed.path.rstrip("/")
        qs = parse_qs(parsed.query)
        b64 = qs.get("base64_encoded", ["false"])[0].lower() == "true"

        if path == "/submissions":
            body = self._read_json()
            if body is None:
                return
            acquired = JOB_SEMAPHORE.acquire(timeout=15.0)
            if not acquired:
                self._send_json(HTTPStatus.TOO_MANY_REQUESTS, {"error": "Execution engine busy. Please retry."})
                return
            try:
                source_code = _maybe_b64_decode(body.get("source_code"), b64)
                stdin_data = _maybe_b64_decode(body.get("stdin"), b64)
                lang_id = int(body["language_id"]) if body.get("language_id") is not None else None
                lang_key = str(body["language_key"]) if body.get("language_key") is not None else None
                cpu_limit = float(body.get("cpu_time_limit") or DEFAULT_CPU_LIMIT_SEC)
                wall_limit = float(body.get("wall_time_limit") or max(cpu_limit + 2.0, DEFAULT_WALL_LIMIT_SEC))
                mem_limit = int(body.get("memory_limit") or DEFAULT_MEMORY_LIMIT_KB)
                max_proc = int(body.get("max_processes_and_or_threads") or DEFAULT_MAX_PROCESSES)

                res = execute_single(
                    source_code=source_code,
                    language_key=lang_key,
                    language_id=lang_id,
                    stdin_data=stdin_data,
                    cpu_time_limit_sec=cpu_limit,
                    wall_time_limit_sec=wall_limit,
                    memory_limit_kb=mem_limit,
                    max_processes=max_proc,
                )
                payload = res.to_judge0_dict()
                _store_result(res.token, payload)
                wait_flag = qs.get("wait", ["true"])[0].lower() != "false"
                if wait_flag:
                    self._send_json(HTTPStatus.OK, _maybe_b64_encode_dict(payload, b64))
                else:
                    self._send_json(HTTPStatus.CREATED, {"token": res.token})
            except ValueError as exc:
                self._send_json(HTTPStatus.BAD_REQUEST, {"error": str(exc)})
            except Exception as exc:
                self._send_json(HTTPStatus.INTERNAL_SERVER_ERROR, {"error": f"Execution failure: {exc}"})
            finally:
                JOB_SEMAPHORE.release()
            return

        if path == "/submissions/batch-eval":
            body = self._read_json()
            if body is None:
                return
            acquired = JOB_SEMAPHORE.acquire(timeout=20.0)
            if not acquired:
                self._send_json(HTTPStatus.TOO_MANY_REQUESTS, {"error": "Execution engine busy. Please retry."})
                return
            try:
                source_code = str(body.get("source_code", ""))
                lang_id = int(body["language_id"]) if body.get("language_id") is not None else None
                lang_key = str(body["language_key"]) if body.get("language_key") is not None else None
                test_cases = body.get("test_cases")
                if not isinstance(test_cases, list) or len(test_cases) == 0:
                    raise ValueError("test_cases must be a non-empty array.")
                cpu_limit = float(body.get("cpu_time_limit") or DEFAULT_CPU_LIMIT_SEC)
                wall_limit = float(body.get("wall_time_limit") or max(cpu_limit + 2.0, DEFAULT_WALL_LIMIT_SEC))
                mem_limit = int(body.get("memory_limit") or DEFAULT_MEMORY_LIMIT_KB)
                comparison_mode = str(body.get("comparison_mode") or "TRIM_TRAILING")
                max_proc = int(body.get("max_processes_and_or_threads") or DEFAULT_MAX_PROCESSES)

                result = evaluate_batch(
                    source_code=source_code,
                    test_cases=test_cases,
                    language_key=lang_key,
                    language_id=lang_id,
                    cpu_time_limit_sec=cpu_limit,
                    wall_time_limit_sec=wall_limit,
                    memory_limit_kb=mem_limit,
                    comparison_mode=comparison_mode,
                    max_processes=max_proc,
                )
                self._send_json(HTTPStatus.OK, result)
            except ValueError as exc:
                self._send_json(HTTPStatus.BAD_REQUEST, {"error": str(exc)})
            except Exception as exc:
                self._send_json(HTTPStatus.INTERNAL_SERVER_ERROR, {"error": f"Batch evaluation failure: {exc}"})
            finally:
                JOB_SEMAPHORE.release()
            return

        self._send_json(HTTPStatus.NOT_FOUND, {"error": "Not found."})


def main() -> None:
    server = ThreadingHTTPServer((HOST, PORT), ExecutionHandler)
    print(f"[engine] Listening on http://{HOST}:{PORT} (max_concurrent={MAX_CONCURRENT_JOBS})", flush=True)
    print(f"[engine] Compilers: {COMPILER_VERSIONS}", flush=True)
    print(f"[engine] Sandbox: {sandbox_capabilities()}", flush=True)
    try:
        server.serve_forever()
    except KeyboardInterrupt:
        print("\n[engine] Shutting down...", flush=True)
    finally:
        server.server_close()


if __name__ == "__main__":
    main()
