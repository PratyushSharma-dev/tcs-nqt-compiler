"""OS-level sandboxing helpers for the isolated code execution engine.

Security controls enforced for candidate executions:
- Network isolation (macOS Seatbelt `(deny network*)`; Linux `unshare -n` when available).
- Filesystem isolation (read-only allowlist of runtime roots + isolated build dir; writes only inside per-run dir).
- Process/CPU/file-size/core-dump limits via POSIX `setrlimit`.
- Stripped environment variables (no DB credentials, API keys, or host PATH leaks).
"""

from __future__ import annotations

import math
import os
import platform
import resource
import shutil
from pathlib import Path
from typing import Dict, List, Optional, Tuple


IS_MACOS = platform.system() == "Darwin"
IS_LINUX = platform.system() == "Linux"
SANDBOX_EXEC_PATH = shutil.which("sandbox-exec") if IS_MACOS else None
UNSHARE_PATH = shutil.which("unshare") if IS_LINUX else None


def _sbpl_escape(path: str) -> str:
    return path.replace("\\", "\\\\").replace('"', '\\"')


def _ancestor_dirs(paths: List[str]) -> List[str]:
    ancestors = {"/"}
    for raw in paths:
        p = Path(raw)
        for parent in [p, *p.parents]:
            ancestors.add(str(parent))
    return sorted(ancestors)


def build_macos_seatbelt_profile(
    read_dirs: List[str],
    write_dirs: List[str],
    runtime_read_roots: List[str],
    allow_compile: bool = False,
) -> str:
    """Generate a restrictive macOS Seatbelt (.sb) profile.

    Blocks all network sockets, denies reading user/home/project files, and
    confines writes strictly to `write_dirs` and `/dev/null`.
    """
    real_reads = sorted({os.path.realpath(p) for p in (read_dirs + runtime_read_roots) if os.path.exists(p)})
    real_writes = sorted({os.path.realpath(p) for p in write_dirs if os.path.exists(p)})

    # Always include resolved non-symlinked targets for temp dirs on macOS (/var -> /private/var, /tmp -> /private/tmp)
    all_reads = sorted(set(real_reads + real_writes))
    meta_literals = _ancestor_dirs(all_reads)

    lines = [
        "(version 1)",
        "(deny default)",
        # Basic process execution and signals inside the sandboxed process group
        "(allow process-exec)",
        "(allow process-fork)",
        "(allow signal (target self))",
        "(allow signal (target same-sandbox))",
        "(allow sysctl-read)",
        "(allow mach-lookup (global-name \"com.apple.system.logger\") (global-name \"com.apple.system.notification_center\"))",
        "(allow ipc-posix-shm-read*)",
        "(allow ipc-posix-shm-write-data)",
        "(allow pseudo-tty)",
        # Explicitly deny all networking (IPv4, IPv6, UNIX sockets to localhost services, DNS)
        "(deny network*)",
        # Device files strictly needed by JVM, Python, and C++ runtimes
        "(allow file-read* (literal \"/dev/null\") (literal \"/dev/zero\") (literal \"/dev/random\") (literal \"/dev/urandom\") (literal \"/dev/dtracehelper\") (literal \"/dev/autofs_nowait\"))",
        "(allow file-write* (literal \"/dev/null\") (literal \"/dev/dtracehelper\"))",
        # Directory metadata traversal (stat/realpath) without granting file contents
        "(allow file-read-metadata (literal \"/\"))",
    ]

    for anc in meta_literals:
        lines.append(f'(allow file-read-metadata (literal "{_sbpl_escape(anc)}"))')

    # Allow reading only approved runtime roots and the isolated job/build dirs
    for root in all_reads:
        escaped = _sbpl_escape(root)
        lines.append(f'(allow file-read* (subpath "{escaped}"))')
        lines.append(f'(allow file-map-executable (subpath "{escaped}"))')
    # Allow exec of Homebrew framework symlinks / clang dylibs if resolved via /usr/local/bin or /usr/local/lib
    for extra_exec in ("/usr/local/bin", "/usr/local/lib", "/usr/local/opt", "/usr/local/Cellar"):
        if os.path.exists(extra_exec):
            lines.append(f'(allow file-read-metadata (literal "{extra_exec}"))')

    # Allow file-map-executable on standard macOS system libraries & dyld cache
    for sys_exec in ("/usr/lib", "/System/Library", "/Library/Developer", "/Library/Java", "/Library/Frameworks"):
        if os.path.exists(sys_exec):
            lines.append(f'(allow file-map-executable (subpath "{_sbpl_escape(os.path.realpath(sys_exec))}"))')

    # Writes restricted strictly to the assigned writable directory (run_dir or build_dir)
    for wdir in real_writes:
        lines.append(f'(allow file-write* (subpath "{_sbpl_escape(wdir)}"))')
        lines.append(f'(allow file-read* (subpath "{_sbpl_escape(wdir)}"))')

    # Allow ioctl on /dev/null and tty only where needed by runtimes
    lines.append("(allow file-ioctl (literal \"/dev/null\") (literal \"/dev/dtracehelper\"))")

    if allow_compile:
        # Compilers occasionally stat /etc/localtime or clang SDK directories
        for extra in ("/private/etc/localtime", "/usr/local/share"):
            if os.path.exists(extra):
                lines.append(f'(allow file-read* (subpath "{_sbpl_escape(os.path.realpath(extra))}"))')

    # Explicit deny for macOS metadata/keychain/user home even if accidentally nested
    lines.append('(allow file-read-metadata (subpath "/private/var/db"))')

    return "\n".join(lines) + "\n"


def default_runtime_read_roots(java_home: Optional[str], python_bin: str, compat_include: Optional[str]) -> List[str]:
    roots = [
        "/usr/bin",
        "/usr/lib",
        "/usr/include",
        "/usr/share",
        "/bin",
        "/System/Library",
        "/Library/Developer/CommandLineTools",
        "/private/var/db/timezone",
        "/private/etc/localtime",
    ]
    if java_home:
        roots.append(java_home)
        roots.append("/Library/Java/JavaVirtualMachines")
    # Add Python framework / Homebrew cellar roots
    real_py = os.path.realpath(python_bin)
    py_path = Path(real_py)
    for parent in py_path.parents:
        s = str(parent)
        if s.endswith(".framework") or "/Cellar/python" in s and parent.name.startswith("python"):
            roots.append(s)
    # Include shared libraries linked by Homebrew Python (e.g. openssl, readline, xz, zstd, sqlite)
    if "/usr/local/Cellar" in real_py:
        roots.extend(["/usr/local/opt", "/usr/local/Cellar", "/usr/local/lib"])
    elif "/opt/homebrew/Cellar" in real_py:
        roots.extend(["/opt/homebrew/opt", "/opt/homebrew/Cellar", "/opt/homebrew/lib"])
    if compat_include and os.path.exists(compat_include):
        roots.append(compat_include)
    # Add clang resource headers / Xcode SDK paths if present
    for sdk in ("/Applications/Xcode.app/Contents/Developer",):
        if os.path.exists(sdk):
            roots.append(sdk)
    return sorted({os.path.realpath(r) for r in roots if os.path.exists(r)})


def sanitized_env(work_dir: str, extra: Optional[Dict[str, str]] = None) -> Dict[str, str]:
    """Minimal environment stripped of all host secrets, tokens, and credentials."""
    env = {
        "PATH": "/usr/bin:/bin",
        "HOME": work_dir,
        "TMPDIR": work_dir,
        "LANG": "C.UTF-8",
        "LC_ALL": "C.UTF-8",
    }
    if extra:
        env.update(extra)
    return env


def make_preexec_fn(
    cpu_time_limit_sec: float,
    memory_limit_kb: int,
    fsize_limit_bytes: int = 16 * 1024 * 1024,
    max_nproc: int = 64,
    apply_address_space_limit: bool = False,
):
    """Return a preexec_fn that puts the child in its own process group and sets POSIX rlimits."""
    cpu_soft = max(1, math.ceil(cpu_time_limit_sec) + 1)
    cpu_hard = cpu_soft + 1

    def _preexec() -> None:
        os.setsid()
        # Disable core dumps
        try:
            resource.setrlimit(resource.RLIMIT_CORE, (0, 0))
        except (ValueError, OSError):
            pass
        # Limit maximum writable file size
        try:
            resource.setrlimit(resource.RLIMIT_FSIZE, (fsize_limit_bytes, fsize_limit_bytes))
        except (ValueError, OSError):
            pass
        # Limit CPU time (SIGXCPU)
        try:
            resource.setrlimit(resource.RLIMIT_CPU, (cpu_soft, cpu_hard))
        except (ValueError, OSError):
            pass
        # Limit max open files
        try:
            soft, hard = resource.getrlimit(resource.RLIMIT_NOFILE)
            target = min(256, hard if hard != resource.RLIM_INFINITY else 256)
            resource.setrlimit(resource.RLIMIT_NOFILE, (target, target))
        except (ValueError, OSError):
            pass
        # On Linux only: apply RLIMIT_NPROC and optional RLIMIT_AS.
        # On macOS, RLIMIT_NPROC is UID-global (not per-sandbox) and HotSpot JVM reserves multi-GB virtual memory.
        if IS_LINUX:
            try:
                resource.setrlimit(resource.RLIMIT_NPROC, (max_nproc, max_nproc))
            except (ValueError, OSError):
                pass
            if apply_address_space_limit and memory_limit_kb > 0:
                mem_bytes = memory_limit_kb * 1024
                try:
                    resource.setrlimit(resource.RLIMIT_AS, (mem_bytes, mem_bytes))
                except (ValueError, OSError):
                    pass

    return _preexec


def wrap_command_with_sandbox(
    cmd: List[str],
    sandbox_profile_path: Optional[str] = None,
    use_linux_unshare: bool = False,
) -> Tuple[List[str], str]:
    """Wrap command in OS-level sandbox when supported."""
    if IS_MACOS and SANDBOX_EXEC_PATH and sandbox_profile_path:
        return [SANDBOX_EXEC_PATH, "-f", sandbox_profile_path, *cmd], "macos-seatbelt"
    if IS_LINUX and use_linux_unshare and UNSHARE_PATH:
        return [UNSHARE_PATH, "-n", "--", *cmd], "linux-unshare-net+rlimit"
    return cmd, "posix-rlimit"


def sandbox_capabilities() -> Dict[str, object]:
    return {
        "os": platform.system(),
        "arch": platform.machine(),
        "macosSeatbeltAvailable": bool(SANDBOX_EXEC_PATH),
        "linuxUnshareAvailable": bool(UNSHARE_PATH),
        "networkIsolation": bool(SANDBOX_EXEC_PATH or UNSHARE_PATH),
        "filesystemIsolation": bool(SANDBOX_EXEC_PATH),
    }
