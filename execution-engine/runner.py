"""Real standalone compiler & isolated runner for Java 21, Python 3, and C++17.

Supports:
- Complete standalone programs using stdin/stdout/stderr (no boilerplate/wrappers injected).
- Exact byte-preserving stdin delivery.
- Compile-once, execute-many for hidden test-case batch evaluation.
- Per-test-case isolated writable directories (read-only compiled artifact).
- Accurate verdicts:
  Accepted (clean exit; output comparison handled by judge or batch-eval),
  Wrong Answer, Compilation Error, Runtime Error, Time Limit Exceeded, Memory Limit Exceeded.
"""

from __future__ import annotations

import os
import platform
import shutil
import signal
import subprocess
import tempfile
import threading
import time
import uuid
from dataclasses import dataclass, field
from pathlib import Path
from typing import Dict, List, Optional, Tuple

from sandbox import (
    IS_MACOS,
    SANDBOX_EXEC_PATH,
    build_macos_seatbelt_profile,
    default_runtime_read_roots,
    make_preexec_fn,
    sanitized_env,
    wrap_command_with_sandbox,
)

MAX_OUTPUT_BYTES = 256 * 1024  # 256 KB per stream
MAX_KILL_OUTPUT_BYTES = 2 * 1024 * 1024  # 2 MB hard stop against stdout bombs
MAX_SOURCE_BYTES = 64 * 1024
MAX_STDIN_BYTES = 512 * 1024
DEFAULT_CPU_LIMIT_SEC = 2.0
DEFAULT_WALL_LIMIT_SEC = 5.0
DEFAULT_MEMORY_LIMIT_KB = 262144  # 256 MB
DEFAULT_MAX_PROCESSES = 64
JAVA_BASE_OVERHEAD_KB = 96 * 1024  # Allow JVM runtime overhead above heap limit during RSS monitoring

# Judge0-compatible language registry
LANGUAGES: Dict[str, Dict[str, object]] = {
    "java": {"id": 91, "key": "java", "name": "Java 21 (OpenJDK)", "monaco": "java", "extension": ".java"},
    "python": {"id": 71, "key": "python", "name": "Python 3", "monaco": "python", "extension": ".py"},
    "cpp": {"id": 54, "key": "cpp", "name": "C++17 (GCC/Clang)", "monaco": "cpp", "extension": ".cpp"},
}

LANGUAGE_ID_TO_KEY: Dict[int, str] = {
    91: "java",
    62: "java",
    71: "python",
    92: "python",
    100: "python",
    54: "cpp",
    53: "cpp",
    52: "cpp",
}

# Judge0-compatible status codes
STATUS_ACCEPTED = {"id": 3, "description": "Accepted"}
STATUS_WRONG_ANSWER = {"id": 4, "description": "Wrong Answer"}
STATUS_TIME_LIMIT_EXCEEDED = {"id": 5, "description": "Time Limit Exceeded"}
STATUS_COMPILATION_ERROR = {"id": 6, "description": "Compilation Error"}
STATUS_RUNTIME_ERROR_NZEC = {"id": 11, "description": "Runtime Error (NZEC)"}
STATUS_RUNTIME_ERROR_SIG = {"id": 7, "description": "Runtime Error"}
STATUS_INTERNAL_ERROR = {"id": 13, "description": "Internal Error"}
STATUS_MEMORY_LIMIT_EXCEEDED = {"id": 14, "description": "Memory Limit Exceeded"}

BASE_DIR = Path(__file__).resolve().parent
COMPAT_INCLUDE_DIR = str(BASE_DIR / "compat_include")


def _detect_java_home() -> Optional[str]:
    env_home = os.environ.get("JAVA_HOME")
    if env_home and Path(env_home, "bin", "javac").exists():
        return env_home
    mac_jdk21 = Path("/Library/Java/JavaVirtualMachines/jdk-21.jdk/Contents/Home")
    if mac_jdk21.exists() and (mac_jdk21 / "bin" / "javac").exists():
        return str(mac_jdk21)
    javac = shutil.which("javac")
    if javac:
        return str(Path(os.path.realpath(javac)).parent.parent)
    return None


def _detect_python_bin() -> str:
    env_py = os.environ.get("RUNNER_PYTHON_BIN")
    if env_py and Path(env_py).exists():
        return os.path.realpath(env_py)
    for candidate in ("/usr/local/bin/python3.14", "/opt/homebrew/bin/python3", shutil.which("python3")):
        if candidate and Path(candidate).exists():
            return os.path.realpath(candidate)
    return "python3"


def _detect_cpp_bin() -> str:
    env_cpp = os.environ.get("RUNNER_CPP_BIN")
    if env_cpp and Path(env_cpp).exists():
        return env_cpp
    # On macOS, invoke CommandLineTools clang++ directly to avoid the xcrun shim reading /var/db/xcode_select_link
    clt_clangpp = "/Library/Developer/CommandLineTools/usr/bin/clang++"
    if IS_MACOS and Path(clt_clangpp).exists():
        return clt_clangpp
    return shutil.which("g++") or shutil.which("clang++") or "/usr/bin/g++"


def _detect_macos_sdk() -> Optional[str]:
    if not IS_MACOS:
        return None
    for candidate in (
        "/Library/Developer/CommandLineTools/SDKs/MacOSX.sdk",
        "/Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk",
    ):
        if Path(candidate).exists():
            return candidate
    return None


MACOS_SDK_PATH = _detect_macos_sdk()


JAVA_HOME = _detect_java_home()
JAVAC_BIN = str(Path(JAVA_HOME, "bin", "javac")) if JAVA_HOME else (shutil.which("javac") or "javac")
JAVA_BIN = str(Path(JAVA_HOME, "bin", "java")) if JAVA_HOME else (shutil.which("java") or "java")
PYTHON_BIN = _detect_python_bin()
CPP_BIN = _detect_cpp_bin()
RUNTIME_ROOTS = default_runtime_read_roots(JAVA_HOME, PYTHON_BIN, COMPAT_INCLUDE_DIR)


def _cpp_has_native_bits() -> bool:
    try:
        res = subprocess.run(
            [CPP_BIN, "-x", "c++", "-std=c++17", "-E", "-"],
            input="#include <bits/stdc++.h>\n",
            capture_output=True,
            text=True,
            timeout=5,
        )
        return res.returncode == 0
    except Exception:
        return False


CPP_HAS_NATIVE_BITS = _cpp_has_native_bits()


def resolve_language_key(language_key: Optional[str] = None, language_id: Optional[int] = None) -> str:
    if language_key:
        k = language_key.strip().lower()
        if k in LANGUAGES:
            return k
        raise ValueError(f"Unsupported language key: {language_key}")
    if language_id is not None and language_id in LANGUAGE_ID_TO_KEY:
        return LANGUAGE_ID_TO_KEY[language_id]
    raise ValueError(f"Unsupported language: key={language_key}, id={language_id}")


def detect_compiler_versions() -> Dict[str, str]:
    versions: Dict[str, str] = {}
    for name, cmd in [
        ("java", [JAVA_BIN, "-version"]),
        ("javac", [JAVAC_BIN, "-version"]),
        ("python", [PYTHON_BIN, "--version"]),
        ("cpp", [CPP_BIN, "--version"]),
    ]:
        try:
            proc = subprocess.run(cmd, capture_output=True, text=True, timeout=5)
            out = (proc.stdout or proc.stderr or "").strip().splitlines()
            versions[name] = out[0] if out else "unknown"
        except Exception as exc:
            versions[name] = f"unavailable ({exc})"
    return versions


def _read_stream_capped(stream, sink: Dict[str, object], pgid_getter, kill_flag: threading.Event) -> None:
    chunks: List[bytes] = []
    total = 0
    truncated = False
    try:
        while True:
            data = stream.read(8192)
            if not data:
                break
            total += len(data)
            if len(chunks) == 0 or sum(len(c) for c in chunks) < MAX_OUTPUT_BYTES:
                remaining = MAX_OUTPUT_BYTES - sum(len(c) for c in chunks)
                if remaining > 0:
                    chunks.append(data[:remaining])
                if total > MAX_OUTPUT_BYTES:
                    truncated = True
            if total > MAX_KILL_OUTPUT_BYTES:
                truncated = True
                kill_flag.set()
                pgid = pgid_getter()
                if pgid is not None:
                    try:
                        os.killpg(pgid, signal.SIGKILL)
                    except ProcessLookupError:
                        pass
                break
    except Exception:
        pass
    finally:
        try:
            stream.close()
        except Exception:
            pass
    raw = b"".join(chunks)
    sink["text"] = raw.decode("utf-8", errors="replace")
    sink["truncated"] = truncated
    sink["bytes"] = total


def _sample_pgroup_stats(pgid: int) -> Tuple[int, int]:
    """Return (total_rss_kb, process_count) for the process group via `ps`."""
    try:
        proc = subprocess.run(
            ["/bin/ps", "-eo", "pgid=,rss="],
            capture_output=True,
            text=True,
            timeout=1,
        )
        if proc.returncode != 0:
            return 0, 0
        total_rss = 0
        count = 0
        target = str(pgid)
        for line in proc.stdout.splitlines():
            parts = line.split()
            if len(parts) == 2 and parts[0] == target:
                try:
                    total_rss += int(parts[1])
                    count += 1
                except ValueError:
                    continue
        return total_rss, count
    except Exception:
        return 0, 0


def _kill_pgroup(pgid: int) -> None:
    try:
        os.killpg(pgid, signal.SIGKILL)
    except (ProcessLookupError, PermissionError):
        pass


def _decode_rusage_rss_kb(ru_maxrss: int) -> int:
    # macOS reports ru_maxrss in bytes; Linux reports in kilobytes.
    if IS_MACOS:
        return max(0, int(ru_maxrss // 1024))
    return max(0, int(ru_maxrss))


@dataclass
class ExecutionResult:
    token: str
    status: Dict[str, object]
    verdict: str
    stdout: str = ""
    stderr: str = ""
    compile_output: str = ""
    time_ms: float = 0.0
    wall_time_ms: float = 0.0
    compile_time_ms: float = 0.0
    memory_kb: int = 0
    exit_code: Optional[int] = None
    signal_num: Optional[int] = None
    isolation_mode: str = "posix-rlimit"
    message: str = ""
    truncated: bool = False
    extra: Dict[str, object] = field(default_factory=dict)

    def to_judge0_dict(self) -> Dict[str, object]:
        # Time is formatted in seconds string matching Judge0 CE convention
        return {
            "token": self.token,
            "status": self.status,
            "verdict": self.verdict,
            "stdout": self.stdout if self.stdout != "" else None,
            "stderr": self.stderr if self.stderr != "" else None,
            "compile_output": self.compile_output if self.compile_output != "" else None,
            "message": self.message if self.message != "" else None,
            "time": f"{self.time_ms / 1000.0:.3f}",
            "time_ms": round(self.time_ms, 2),
            "wall_time_ms": round(self.wall_time_ms, 2),
            "compile_time_ms": round(self.compile_time_ms, 2),
            "memory": self.memory_kb,
            "memory_kb": self.memory_kb,
            "exit_code": self.exit_code,
            "exit_signal": self.signal_num,
            "isolation_mode": self.isolation_mode,
            "truncated": self.truncated,
        }


def _create_job_root() -> str:
    # Place job dirs in /private/tmp/nqt-runner (outside user home so Seatbelt isolates cleanly)
    base = "/private/tmp/nqt-runner" if os.path.isdir("/private/tmp") else tempfile.gettempdir()
    os.makedirs(base, mode=0o700, exist_ok=True)
    return tempfile.mkdtemp(prefix="job_", dir=base)


def _write_profile(job_dir: str, name: str, read_dirs: List[str], write_dirs: List[str], allow_compile: bool) -> Optional[str]:
    if not (IS_MACOS and SANDBOX_EXEC_PATH):
        return None
    if os.environ.get("RUNNER_DISABLE_SEATBELT", "").lower() == "true":
        return None
    profile = build_macos_seatbelt_profile(
        read_dirs=read_dirs,
        write_dirs=write_dirs,
        runtime_read_roots=RUNTIME_ROOTS,
        allow_compile=allow_compile,
    )
    path = os.path.join(job_dir, name)
    with open(path, "w", encoding="utf-8") as fh:
        fh.write(profile)
    os.chmod(path, 0o400)
    return path


def _run_subprocess_monitored(
    cmd: List[str],
    cwd: str,
    stdin_path: Optional[str],
    env: Dict[str, str],
    cpu_limit_sec: float,
    wall_limit_sec: float,
    memory_limit_kb: int,
    rss_kill_limit_kb: int,
    max_processes: int,
    apply_address_space_limit: bool,
) -> Dict[str, object]:
    stdin_fh = open(stdin_path, "rb") if stdin_path else subprocess.DEVNULL
    start = time.monotonic()
    pgid_box: List[Optional[int]] = [None]
    kill_flag = threading.Event()
    out_sink: Dict[str, object] = {"text": "", "truncated": False, "bytes": 0}
    err_sink: Dict[str, object] = {"text": "", "truncated": False, "bytes": 0}

    timed_out = False
    oom_killed = False
    nproc_killed = False
    peak_rss_kb = 0

    try:
        proc = subprocess.Popen(
            cmd,
            cwd=cwd,
            stdin=stdin_fh,
            stdout=subprocess.PIPE,
            stderr=subprocess.PIPE,
            env=env,
            close_fds=True,
            preexec_fn=make_preexec_fn(
                cpu_time_limit_sec=cpu_limit_sec,
                memory_limit_kb=memory_limit_kb,
                max_nproc=max_processes,
                apply_address_space_limit=apply_address_space_limit,
            ),
        )
    finally:
        if stdin_path and hasattr(stdin_fh, "close"):
            stdin_fh.close()

    pgid_box[0] = proc.pid
    t_out = threading.Thread(target=_read_stream_capped, args=(proc.stdout, out_sink, lambda: pgid_box[0], kill_flag), daemon=True)
    t_err = threading.Thread(target=_read_stream_capped, args=(proc.stderr, err_sink, lambda: pgid_box[0], kill_flag), daemon=True)
    t_out.start()
    t_err.start()

    exit_code: Optional[int] = None
    sig_num: Optional[int] = None
    cpu_ms = 0.0

    try:
        while True:
            try:
                pid, status, rusage = os.wait4(proc.pid, os.WNOHANG)
            except ChildProcessError:
                pid, status, rusage = proc.pid, 0, None

            if pid == proc.pid:
                if rusage is not None:
                    cpu_ms = (rusage.ru_utime + rusage.ru_stime) * 1000.0
                    peak_rss_kb = max(peak_rss_kb, _decode_rusage_rss_kb(rusage.ru_maxrss))
                if os.WIFEXITED(status):
                    exit_code = os.WEXITSTATUS(status)
                elif os.WIFSIGNALED(status):
                    sig_num = os.WTERMSIG(status)
                    exit_code = -sig_num
                break

            elapsed = time.monotonic() - start
            if elapsed >= wall_limit_sec:
                timed_out = True
                _kill_pgroup(proc.pid)
                # Reap child
                try:
                    _, status, rusage = os.wait4(proc.pid, 0)
                    if rusage is not None:
                        cpu_ms = (rusage.ru_utime + rusage.ru_stime) * 1000.0
                        peak_rss_kb = max(peak_rss_kb, _decode_rusage_rss_kb(rusage.ru_maxrss))
                    if os.WIFSIGNALED(status):
                        sig_num = os.WTERMSIG(status)
                        exit_code = -sig_num
                except ChildProcessError:
                    pass
                break

            rss_kb, proc_count = _sample_pgroup_stats(proc.pid)
            if rss_kb > peak_rss_kb:
                peak_rss_kb = rss_kb
            if rss_kill_limit_kb > 0 and rss_kb > rss_kill_limit_kb:
                oom_killed = True
                _kill_pgroup(proc.pid)
                try:
                    _, status, rusage = os.wait4(proc.pid, 0)
                    if rusage is not None:
                        cpu_ms = (rusage.ru_utime + rusage.ru_stime) * 1000.0
                except ChildProcessError:
                    pass
                break
            if proc_count > max_processes:
                nproc_killed = True
                _kill_pgroup(proc.pid)
                try:
                    os.wait4(proc.pid, 0)
                except ChildProcessError:
                    pass
                break

            time.sleep(0.015)
    finally:
        # Guarantee no orphan descendants survive and mark Popen reaped
        _kill_pgroup(proc.pid)
        proc.returncode = exit_code if exit_code is not None else -9
        t_out.join(timeout=2)
        t_err.join(timeout=2)

    wall_ms = (time.monotonic() - start) * 1000.0
    if cpu_ms == 0.0:
        cpu_ms = wall_ms

    return {
        "stdout": str(out_sink["text"]),
        "stderr": str(err_sink["text"]),
        "truncated": bool(out_sink["truncated"] or err_sink["truncated"]),
        "output_flood": kill_flag.is_set(),
        "exit_code": exit_code,
        "signal_num": sig_num,
        "timed_out": timed_out,
        "oom_killed": oom_killed,
        "nproc_killed": nproc_killed,
        "cpu_ms": cpu_ms,
        "wall_ms": wall_ms,
        "peak_rss_kb": peak_rss_kb,
    }


def _compile_source(
    lang_key: str,
    source_code: str,
    job_dir: str,
    build_dir: str,
) -> Tuple[bool, List[str], str, float, str]:
    """Compile or syntax-check source ONCE inside `build_dir`.

    Returns: (ok, exec_cmd, compile_output, compile_time_ms, isolation_mode)
    """
    os.makedirs(build_dir, mode=0o755, exist_ok=True)
    compile_env = sanitized_env(build_dir)
    if lang_key == "java" and JAVA_HOME:
        compile_env["JAVA_HOME"] = JAVA_HOME
        compile_env["PATH"] = f"{JAVA_HOME}/bin:/usr/bin:/bin"

    if lang_key == "java":
        src_path = os.path.join(build_dir, "Main.java")
        classes_dir = os.path.join(build_dir, "classes")
        os.makedirs(classes_dir, mode=0o755, exist_ok=True)
        with open(src_path, "w", encoding="utf-8") as fh:
            fh.write(source_code)
        raw_compile_cmd = [
            JAVAC_BIN,
            "-encoding",
            "UTF-8",
            "-J-Xmx256m",
            "-J-XX:ActiveProcessorCount=1",
            "-d",
            classes_dir,
            src_path,
        ]
        # During compile, Java compiles cleanly without Seatbelt blocking macOS javac mach lookups;
        # Wait: let's wrap compile in Seatbelt too! (Falls back cleanly only if disabled via env)
        exec_cmd_factory = lambda mem_mb, run_dir: [
            JAVA_BIN,
            "-Xms16m",
            f"-Xmx{mem_mb}m",
            "-XX:MaxMetaspaceSize=64m",
            "-XX:CompressedClassSpaceSize=32m",
            "-XX:ActiveProcessorCount=1",
            "-XX:+UseSerialGC",
            "-Djava.awt.headless=true",
            f"-Duser.home={run_dir}",
            f"-Djava.io.tmpdir={run_dir}",
            "-cp",
            classes_dir,
            "Main",
        ]
    elif lang_key == "python":
        src_path = os.path.join(build_dir, "solution.py")
        with open(src_path, "w", encoding="utf-8") as fh:
            fh.write(source_code)
        raw_compile_cmd = [PYTHON_BIN, "-I", "-B", "-m", "py_compile", src_path]
        exec_cmd_factory = lambda mem_mb, run_dir: [PYTHON_BIN, "-I", "-B", "-u", src_path]
    elif lang_key == "cpp":
        src_path = os.path.join(build_dir, "solution.cpp")
        bin_path = os.path.join(build_dir, "solution")
        with open(src_path, "w", encoding="utf-8") as fh:
            fh.write(source_code)
        raw_compile_cmd = [CPP_BIN, "-std=c++17", "-O2", "-Wall", "-pipe"]
        if MACOS_SDK_PATH:
            raw_compile_cmd.extend(["-isysroot", MACOS_SDK_PATH])
        if not CPP_HAS_NATIVE_BITS and os.path.isdir(COMPAT_INCLUDE_DIR):
            raw_compile_cmd.extend(["-I", COMPAT_INCLUDE_DIR])
        raw_compile_cmd.extend([src_path, "-o", bin_path])
        exec_cmd_factory = lambda mem_mb, run_dir: [bin_path]
    else:
        raise ValueError(f"Unsupported language: {lang_key}")

    profile = _write_profile(job_dir, "compile.sb", read_dirs=[build_dir], write_dirs=[build_dir], allow_compile=True)
    compile_cmd, isolation_mode = wrap_command_with_sandbox(raw_compile_cmd, sandbox_profile_path=profile, use_linux_unshare=True)

    stats = _run_subprocess_monitored(
        cmd=compile_cmd,
        cwd=build_dir,
        stdin_path=None,
        env=compile_env,
        cpu_limit_sec=15.0,
        wall_limit_sec=20.0,
        memory_limit_kb=1024 * 1024,
        rss_kill_limit_kb=0,  # Avoid killing javac/clang compiler during compilation
        max_processes=128,
        apply_address_space_limit=False,
    )

    compile_out = str(stats["stderr"] or "")
    if stats["stdout"]:
        compile_out = (str(stats["stdout"]) + ("\n" if compile_out else "") + compile_out).strip()

    # Strip internal temp paths so error messages look clean and don't leak host layout
    compile_out = compile_out.replace(build_dir + "/", "").replace(build_dir, "")

    if stats["timed_out"]:
        return False, exec_cmd_factory, "Compilation timed out.", float(stats["wall_ms"]), isolation_mode

    if stats["exit_code"] != 0:
        if not compile_out:
            compile_out = f"Compilation failed with exit code {stats['exit_code']}."
        return False, exec_cmd_factory, compile_out, float(stats["wall_ms"]), isolation_mode

    # For Python, verify __pycache__ artifacts won't pollute read-only build_dir during runs
    if lang_key == "python":
        pycache = Path(build_dir, "__pycache__")
        if pycache.exists():
            shutil.rmtree(pycache, ignore_errors=True)

    # Make build artifacts read-only before executing candidate code
    if lang_key == "cpp":
        os.chmod(os.path.join(build_dir, "solution"), 0o555)
    return True, exec_cmd_factory, compile_out, float(stats["wall_ms"]), isolation_mode


def _execute_one(
    token: str,
    lang_key: str,
    exec_cmd_factory,
    job_dir: str,
    build_dir: str,
    stdin_data: str,
    cpu_time_limit_sec: float,
    wall_time_limit_sec: float,
    memory_limit_kb: int,
    max_processes: int,
    compile_time_ms: float,
    compile_output: str,
    run_index: int = 0,
) -> ExecutionResult:
    run_dir = os.path.join(job_dir, f"run_{run_index}")
    os.makedirs(run_dir, mode=0o700, exist_ok=True)
    stdin_path = os.path.join(job_dir, f"stdin_{run_index}.txt")
    with open(stdin_path, "wb") as fh:
        # Preserve EXACT input formatting (spaces, tabs, newlines, CRLF/LF)
        fh.write(stdin_data.encode("utf-8"))
    os.chmod(stdin_path, 0o400)

    mem_mb = max(16, memory_limit_kb // 1024)
    raw_cmd = exec_cmd_factory(mem_mb, run_dir)
    profile = _write_profile(
        job_dir,
        f"run_{run_index}.sb",
        read_dirs=[build_dir, stdin_path],
        write_dirs=[run_dir],
        allow_compile=False,
    )
    cmd, isolation_mode = wrap_command_with_sandbox(raw_cmd, sandbox_profile_path=profile, use_linux_unshare=True)

    run_env = sanitized_env(run_dir)
    if lang_key == "java" and JAVA_HOME:
        run_env["JAVA_HOME"] = JAVA_HOME
    if lang_key == "python":
        run_env["PYTHONDONTWRITEBYTECODE"] = "1"
        run_env["PYTHONUNBUFFERED"] = "1"

    # For Java, HotSpot needs baseline RSS overhead above -Xmx; heap OOM is caught via -Xmx + stderr check.
    rss_kill_kb = memory_limit_kb + JAVA_BASE_OVERHEAD_KB if lang_key == "java" else memory_limit_kb
    # Only enforce strict RLIMIT_AS on Linux C++/Python (Java reserves multi-GB virtual memory)
    apply_as = (lang_key == "cpp")

    stats = _run_subprocess_monitored(
        cmd=cmd,
        cwd=run_dir,
        stdin_path=stdin_path,
        env=run_env,
        cpu_limit_sec=cpu_time_limit_sec,
        wall_limit_sec=wall_time_limit_sec,
        memory_limit_kb=memory_limit_kb,
        rss_kill_limit_kb=rss_kill_kb,
        max_processes=max_processes if lang_key != "java" else max(max_processes, 128),
        apply_address_space_limit=apply_as,
    )

    stdout = str(stats["stdout"])
    stderr = str(stats["stderr"]).replace(build_dir + "/", "").replace(run_dir + "/", "")
    cpu_ms = float(stats["cpu_ms"])
    wall_ms = float(stats["wall_ms"])
    peak_rss_kb = int(stats["peak_rss_kb"])
    exit_code = stats["exit_code"]
    sig_num = stats["signal_num"]

    # Determine accurate verdict
    if stats["timed_out"] or sig_num == signal.SIGXCPU or cpu_ms > cpu_time_limit_sec * 1000.0 + 100.0:
        status = STATUS_TIME_LIMIT_EXCEEDED
        verdict = "Time Limit Exceeded"
        message = f"Exceeded time limit ({cpu_time_limit_sec:.2f}s CPU / {wall_time_limit_sec:.2f}s wall)."
    elif (
        stats["oom_killed"]
        or (lang_key == "java" and "OutOfMemoryError" in stderr)
        or (lang_key == "python" and "MemoryError" in stderr)
        or (lang_key == "cpp" and "std::bad_alloc" in stderr)
    ):
        status = STATUS_MEMORY_LIMIT_EXCEEDED
        verdict = "Memory Limit Exceeded"
        message = f"Exceeded memory limit ({memory_limit_kb // 1024} MB)."
    elif stats["nproc_killed"]:
        status = STATUS_RUNTIME_ERROR_SIG
        verdict = "Runtime Error"
        message = f"Process/thread limit exceeded ({max_processes})."
    elif stats["output_flood"]:
        status = STATUS_RUNTIME_ERROR_NZEC
        verdict = "Runtime Error"
        message = "Output limit exceeded (stdout/stderr exceeded 2 MB)."
    elif exit_code == 0 and sig_num is None:
        status = STATUS_ACCEPTED
        verdict = "Accepted"
        message = "Program finished cleanly."
    else:
        status = STATUS_RUNTIME_ERROR_SIG if sig_num is not None else STATUS_RUNTIME_ERROR_NZEC
        verdict = "Runtime Error"
        if sig_num is not None:
            try:
                sig_name = signal.Signals(sig_num).name
            except ValueError:
                sig_name = str(sig_num)
            message = f"Terminated by signal {sig_name} ({sig_num})."
        else:
            message = f"Exited with non-zero status {exit_code}."

    return ExecutionResult(
        token=token,
        status=status,
        verdict=verdict,
        stdout=stdout,
        stderr=stderr,
        compile_output=compile_output,
        time_ms=cpu_ms,
        wall_time_ms=wall_ms,
        compile_time_ms=compile_time_ms,
        memory_kb=peak_rss_kb,
        exit_code=exit_code,
        signal_num=sig_num,
        isolation_mode=isolation_mode,
        message=message,
        truncated=bool(stats["truncated"]),
    )


def _normalize_output(text: str, mode: str) -> str:
    if mode.upper() == "EXACT":
        return text
    # Default TCS NQT / competitive judge normalization: normalize CRLF, strip trailing whitespace per line & trailing blank lines
    normalized_lines = [line.rstrip(" \t") for line in text.replace("\r\n", "\n").replace("\r", "\n").split("\n")]
    while normalized_lines and normalized_lines[-1] == "":
        normalized_lines.pop()
    return "\n".join(normalized_lines)


def execute_single(
    source_code: str,
    language_key: Optional[str] = None,
    language_id: Optional[int] = None,
    stdin_data: str = "",
    cpu_time_limit_sec: float = DEFAULT_CPU_LIMIT_SEC,
    wall_time_limit_sec: float = DEFAULT_WALL_LIMIT_SEC,
    memory_limit_kb: int = DEFAULT_MEMORY_LIMIT_KB,
    max_processes: int = DEFAULT_MAX_PROCESSES,
) -> ExecutionResult:
    token = str(uuid.uuid4())
    lang_key = resolve_language_key(language_key, language_id)

    if len(source_code.encode("utf-8")) > MAX_SOURCE_BYTES:
        raise ValueError(f"Source code exceeds {MAX_SOURCE_BYTES} bytes.")
    if len(stdin_data.encode("utf-8")) > MAX_STDIN_BYTES:
        raise ValueError(f"Standard input exceeds {MAX_STDIN_BYTES} bytes.")

    cpu_limit = max(0.5, min(float(cpu_time_limit_sec), 10.0))
    wall_limit = max(cpu_limit + 1.5, min(float(wall_time_limit_sec), 15.0))
    mem_kb = max(16 * 1024, min(int(memory_limit_kb), 512 * 1024))
    nproc = max(8, min(int(max_processes), 128))

    job_dir = _create_job_root()
    build_dir = os.path.join(job_dir, "build")
    try:
        ok, exec_cmd_factory, compile_out, compile_ms, iso_mode = _compile_source(lang_key, source_code, job_dir, build_dir)
        if not ok:
            return ExecutionResult(
                token=token,
                status=STATUS_COMPILATION_ERROR,
                verdict="Compilation Error",
                compile_output=compile_out,
                compile_time_ms=compile_ms,
                isolation_mode=iso_mode,
                message="Compilation failed.",
            )
        return _execute_one(
            token=token,
            lang_key=lang_key,
            exec_cmd_factory=exec_cmd_factory,
            job_dir=job_dir,
            build_dir=build_dir,
            stdin_data=stdin_data,
            cpu_time_limit_sec=cpu_limit,
            wall_time_limit_sec=wall_limit,
            memory_limit_kb=mem_kb,
            max_processes=nproc,
            compile_time_ms=compile_ms,
            compile_output=compile_out,
            run_index=0,
        )
    finally:
        shutil.rmtree(job_dir, ignore_errors=True)


def evaluate_batch(
    source_code: str,
    test_cases: List[Dict[str, object]],
    language_key: Optional[str] = None,
    language_id: Optional[int] = None,
    cpu_time_limit_sec: float = DEFAULT_CPU_LIMIT_SEC,
    wall_time_limit_sec: float = DEFAULT_WALL_LIMIT_SEC,
    memory_limit_kb: int = DEFAULT_MEMORY_LIMIT_KB,
    comparison_mode: str = "TRIM_TRAILING",
    max_processes: int = DEFAULT_MAX_PROCESSES,
) -> Dict[str, object]:
    """Compile source ONCE, then execute independently against every test case."""
    lang_key = resolve_language_key(language_key, language_id)

    if len(source_code.encode("utf-8")) > MAX_SOURCE_BYTES:
        raise ValueError(f"Source code exceeds {MAX_SOURCE_BYTES} bytes.")

    cpu_limit = max(0.5, min(float(cpu_time_limit_sec), 10.0))
    wall_limit = max(cpu_limit + 1.5, min(float(wall_time_limit_sec), 15.0))
    mem_kb = max(16 * 1024, min(int(memory_limit_kb), 512 * 1024))
    nproc = max(8, min(int(max_processes), 128))

    job_dir = _create_job_root()
    build_dir = os.path.join(job_dir, "build")
    try:
        ok, exec_cmd_factory, compile_out, compile_ms, iso_mode = _compile_source(lang_key, source_code, job_dir, build_dir)
        if not ok:
            return {
                "verdict": "Compilation Error",
                "status": STATUS_COMPILATION_ERROR,
                "passed_count": 0,
                "total_count": len(test_cases),
                "compile_output": compile_out,
                "compile_time_ms": round(compile_ms, 2),
                "max_time_ms": 0.0,
                "total_time_ms": 0.0,
                "max_memory_kb": 0,
                "stderr": "",
                "isolation_mode": iso_mode,
                "reused_compilation": True,
                "results": [],
            }

        case_results = []
        passed_count = 0
        overall_verdict = "Accepted"
        first_stderr = ""
        max_time_ms = 0.0
        total_time_ms = 0.0
        max_memory_kb = 0

        for idx, tc in enumerate(test_cases):
            tc_stdin = str(tc.get("stdin", ""))
            expected = str(tc.get("expected_output", ""))
            tc_number = int(tc.get("case_number", idx + 1))

            res = _execute_one(
                token=f"{uuid.uuid4()}",
                lang_key=lang_key,
                exec_cmd_factory=exec_cmd_factory,
                job_dir=job_dir,
                build_dir=build_dir,
                stdin_data=tc_stdin,
                cpu_time_limit_sec=cpu_limit,
                wall_time_limit_sec=wall_limit,
                memory_limit_kb=mem_kb,
                max_processes=nproc,
                compile_time_ms=compile_ms,
                compile_output=compile_out,
                run_index=idx,
            )

            if res.verdict == "Accepted":
                actual_cmp = _normalize_output(res.stdout, comparison_mode)
                expected_cmp = _normalize_output(expected, comparison_mode)
                if actual_cmp == expected_cmp:
                    case_verdict = "Accepted"
                    passed_count += 1
                else:
                    case_verdict = "Wrong Answer"
            else:
                case_verdict = res.verdict

            if overall_verdict == "Accepted" and case_verdict != "Accepted":
                overall_verdict = case_verdict
            if not first_stderr and res.stderr:
                first_stderr = res.stderr

            max_time_ms = max(max_time_ms, res.time_ms)
            total_time_ms += res.time_ms
            max_memory_kb = max(max_memory_kb, res.memory_kb)

            # NEVER include hidden stdin or expected_output in returned case results
            case_results.append({
                "case_number": tc_number,
                "verdict": case_verdict,
                "time_ms": round(res.time_ms, 2),
                "memory_kb": res.memory_kb,
                "exit_code": res.exit_code,
            })

        return {
            "verdict": overall_verdict,
            "status": STATUS_ACCEPTED if overall_verdict == "Accepted" else STATUS_WRONG_ANSWER,
            "passed_count": passed_count,
            "total_count": len(test_cases),
            "compile_output": compile_out,
            "compile_time_ms": round(compile_ms, 2),
            "max_time_ms": round(max_time_ms, 2),
            "total_time_ms": round(total_time_ms, 2),
            "max_memory_kb": max_memory_kb,
            "stderr": first_stderr,
            "isolation_mode": iso_mode,
            "reused_compilation": True,
            "results": case_results,
        }
    finally:
        shutil.rmtree(job_dir, ignore_errors=True)
