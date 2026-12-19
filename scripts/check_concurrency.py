"""Run ThreadSanitizer on the C task and collection runtime on Linux/WSL."""
import argparse
import os
from pathlib import Path
import subprocess

ROOT = Path(__file__).resolve().parents[1]
LINUX = ["wsl.exe", "--"] if os.name == "nt" else []


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--disable-aslr", action="store_true",
                        help="disable ASLR for the test process only using setarch (for TSan mapping conflicts)")
    args = parser.parse_args()
    (ROOT / "target").mkdir(exist_ok=True)
    exe = "target/runtime_tasks-tsan"
    subprocess.run(LINUX + ["cc", "-Wall", "-Wextra", "-Werror", "-O1", "-g",
                            "-no-pie", "-fsanitize=thread", "tests/runtime_tasks.c",
                            "crates/locomotive/tasks.c", "-pthread", "-o", exe],
                   cwd=ROOT, check=True, timeout=120)
    prefix = ["setarch", "-R"] if args.disable_aslr else []
    subprocess.run(LINUX + prefix + ["env", "TSAN_OPTIONS=halt_on_error=1", exe],
                   cwd=ROOT, check=True, timeout=120)
    panic = subprocess.run(LINUX + prefix + ["env", "TSAN_OPTIONS=halt_on_error=1", exe, "--panic"],
                           cwd=ROOT, capture_output=True, timeout=120)
    if panic.returncode != 101 or not panic.stderr.startswith(b"train: panic: concurrent worker panic"):
        raise RuntimeError(f"Concurrent panic check failed ({panic.returncode}): {panic.stderr!r}")
    print("C task runtime ThreadSanitizer check passed")


if __name__ == "__main__":
    main()
