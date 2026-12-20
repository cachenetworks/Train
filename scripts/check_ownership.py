"""Sanitize the C runtime on Linux or via WSL. Run cargo build --bin trainc first."""
import os
from pathlib import Path
import subprocess

ROOT = Path(__file__).resolve().parents[1]
WIN = os.name == "nt"
TRAINC = ROOT / "target" / "debug" / ("trainc.exe" if WIN else "trainc")
LINUX = ["wsl.exe", "--"] if WIN else []


def sanitized(name, sources):
    exe = "target/" + name + "-asan"
    subprocess.run(LINUX + ["cc", "-Wall", "-Wextra", "-Werror", "-O1", "-g",
                            "-no-pie", "-fsanitize=address,undefined", *sources, "-pthread", "-o", exe],
                   cwd=ROOT, check=True)
    return subprocess.check_output(LINUX + ["env", "ASAN_OPTIONS=detect_leaks=1",
                                             "UBSAN_OPTIONS=halt_on_error=1", exe], cwd=ROOT, timeout=120)


def main():
    sanitized("runtime_ownership", ["tests/runtime_ownership.c"])
    sanitized("runtime_tasks", ["tests/runtime_tasks.c", "crates/locomotive/tasks.c"])
    print("runtime ownership and tasks ok")
    for name in ("ownership", "lifetimes", "collections", "value_semantics", "advanced", "tasks", "foreign"):
        stem = "tests/run-pass/" + name
        for profile in ([], ["--release"]):
            obj = "target/" + name + "-audit.o"
            subprocess.run([TRAINC, stem + ".train", "--target", "x86_64-unknown-linux-gnu",
                            "--emit", "obj", *profile, "-o", obj], cwd=ROOT, check=True)
            actual = sanitized(name, [obj, "crates/locomotive/collections.c", "crates/locomotive/tasks.c"])
            if actual.decode() != (ROOT / (stem + ".out")).read_text(encoding="utf8"):
                raise RuntimeError(f"{name} output mismatch: {actual!r}")
            print(name, profile or "debug", "ok")


if __name__ == "__main__":
    main()
