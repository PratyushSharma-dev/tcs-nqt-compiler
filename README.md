# TCS NQT Online Coding Compiler & Practice Platform

A real, full-stack online coding compiler and timed practice platform built to replicate the **TCS NQT** examination coding environment: **completely blank code editor (zero boilerplate)**, standalone **stdin/stdout** program execution, custom multiline input, separate **Run Code** and **Submit Code** workflows, hidden test-case judging, and timed multi-question sessions.

## Architecture

```
React + TypeScript + Monaco Editor (5173)
              │ HTTP /api/*
              ▼
Java 21 + Spring Boot 3.4 Backend (8088)  ──►  PostgreSQL (5433 local / 5432 docker)
              │ HTTP (never runs user code inside JVM!)
              ▼
Isolated Execution Engine (2358)  ──  OR  ──  Self-Hosted / RapidAPI Judge0
  • Compile ONCE per submission                 • docker-compose.yml included
  • Independent stdin/stdout child runs         • base64_encoded=true
  • macOS Seatbelt / POSIX rlimits              • enable_network=false
```

## Key Features

1. **Zero Boilerplate Code** — Opening any question in **Java 21**, **Python 3**, or **C++17** opens a completely empty Monaco editor. No `Main` class, no `main()` method, no imports, no comments, and no function stubs are ever auto-inserted.
2. **Per-Language Code Isolation** — Switching between Java 21, Python 3, and C++17 updates syntax highlighting and preserves each language's draft independently in memory and PostgreSQL (`user_drafts`).
3. **Verbatim Custom Input (stdin)** — Dedicated multiline Custom Input panel preserves exact spaces, tabs, newlines, arrays, strings, matrices, and multiple test cases. Sample input can be copied manually or loaded with one click.
4. **Two Independent Execution Buttons**:
   - **Run Code** (`POST /api/execute`): Compiles and runs your complete program strictly against Custom Input. Rate-limited per IP; never evaluates hidden test cases.
   - **Submit Code** (`POST /api/submissions`): Compiles your program **once** and runs it independently against all hidden test cases loaded strictly from PostgreSQL. Returns passed count, final verdict (`Accepted`, `Wrong Answer`, `Compilation Error`, `Runtime Error`, `Time Limit Exceeded`, `Memory Limit Exceeded`), and per-case verdict/time/memory **without ever exposing hidden inputs or expected outputs**.
5. **Authentic TCS NQT Exam Interface**:
   - Top exam header with question palette (`Q1`–`Q6`), live status colors, server-anchored countdown timer, theme toggle, and `Finish Exam` summary modal.
   - Resizable split workspace (mouse, touch, and keyboard accessible): problem pane on the left, empty Monaco editor on the right, and tabbed bottom console (`Custom Input`, `Output`, `Compilation Error`, `Execution Details`).
   - Strict Exam Mode toggle to disable autocomplete suggestions.
6. **Seeded Question Bank**:
   - **Q1**: Sum of Two Numbers (sample question matching `-10^9 <= A, B <= 10^9`)
   - **Q2**: Count Greater Prior Elements (array)
   - **Q3**: Push Empty Packets to End (array / two pointers)
   - **Q4**: Balanced Star and Hash String (strings)
   - **Q5**: Parking Lot Row with Max Full Slots (2D matrix stdin)
   - **Q6**: Digit Factorial Sum (multiple test cases `T`)

## Security Controls

- Spring Boot **never** invokes `Runtime.exec` or `ProcessBuilder` for candidate code.
- Candidate code executes in a **separate OS process/container** with:
  - **Network isolation** (macOS Seatbelt `(deny network*)`, or Linux `unshare -n` / Judge0 `isolate` with `enable_network: false`).
  - **Filesystem isolation** (read-only allowlist of runtime libraries + build directory; writable temp directory unique per test case so cases cannot leak files to each other; user home/project/database denied).
  - **CPU & wall-clock limits** (`RLIMIT_CPU` + monotonic wall timer killing entire process group with `SIGKILL`).
  - **Memory limits** (Java `-Xmx` + `OutOfMemoryError` detection; active process-group RSS monitoring killing with `Memory Limit Exceeded`).
  - **Process & file-size limits** (`RLIMIT_CORE=0`, `RLIMIT_FSIZE`, process-group count cap, 256 KB stream capture cap / 2 MB flood kill).
  - **Sanitized environment** (no host tokens, DB credentials, or secrets passed to candidate processes).
- Hidden test-case inputs and expected outputs are stored strictly in PostgreSQL `hidden_test_cases` and are never included in any API DTO.

## Quick Start (Local macOS Development)

```bash
chmod +x start.sh stop.sh
./start.sh
```

Then open **http://127.0.0.1:5173**. To stop all local services:

```bash
./stop.sh
```

## Production Deployment with Self-Hosted Judge0 (Docker Compose)

```bash
docker compose up --build
```

Spring Boot automatically switches to `EXECUTION_MODE=judge0` pointing at `http://judge0-server:2358`. To use **Judge0 Cloud / RapidAPI**, set:

```bash
EXECUTION_MODE=judge0
JUDGE0_BASE_URL=https://judge0-ce.p.rapidapi.com
JUDGE0_RAPIDAPI_KEY=<your-key>
JUDGE0_RAPIDAPI_HOST=judge0-ce.p.rapidapi.com
```

## Running Tests

```bash
# Isolated execution engine & sandbox security tests (Java 21, Python 3, C++17, CE/RE/TLE/MLE/network/FS block)
python3 execution-engine/test_runner.py

# Spring Boot unit tests
.tools/apache-maven-3.9.9/bin/mvn -f backend/pom.xml test

# Frontend TypeScript check & production build
cd frontend && npm run build
```

## Key API Endpoints

| Method | Path | Description |
|---|---|---|
| `GET` | `/api/languages` | Supported languages (`java`, `python`, `cpp`) & Judge0 IDs |
| `GET` | `/api/engine/health` | Active execution engine mode & sandbox capabilities |
| `GET` | `/api/questions` | List all questions (without hidden test cases) |
| `GET` | `/api/questions/{id}` | Full problem details & sample I/O |
| `POST` | `/api/exam-sessions` | Create a new timed exam session |
| `GET` | `/api/exam-sessions/{id}` | Session status, remaining seconds, per-question verdicts |
| `POST` | `/api/exam-sessions/{id}/finish` | Finish exam session and lock submissions |
| `GET/PUT` | `/api/exam-sessions/{id}/drafts` | Load/save per-question, per-language source drafts |
| `POST` | `/api/execute` | **Run Code** against custom stdin |
| `POST` | `/api/submissions` | **Submit Code** against hidden test cases |
