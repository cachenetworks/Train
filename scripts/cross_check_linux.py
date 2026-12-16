"""Cross-compile every tests/run-pass program for x86_64 Linux on Windows,
then link and run it under WSL and compare its output with the `.out` file.

Usage (from the repository root, with a WSL distro that has `cc`):
    cargo build --release --bin trainc
    python scripts/cross_check_linux.py

Exit status is non-zero if any program fails to compile, link, run or match.
"""
import pathlib
import subprocess
import sys

ROOT = pathlib.Path(__file__).resolve().parent.parent
TRAINC = ROOT / "target" / "release" / "trainc.exe"
WORK = ROOT / "target" / "cross-linux"
TARGET = "x86_64-unknown-linux-gnu"


def wsl_path(p: pathlib.Path) -> str:
    drive, rest = p.drive.rstrip(":").lower(), p.as_posix()[2:]
    return f"/mnt/{drive}{rest}"


def cases():
    for p in sorted((ROOT / "tests" / "run-pass").iterdir()):
        if p.is_dir():
            yield p.name, p / "main.train", p / "main.out"
        elif p.suffix == ".train":
            yield p.stem, p, p.with_suffix(".out")


def main() -> int:
    WORK.mkdir(parents=True, exist_ok=True)
    failures = 0
    total = 0
    for name, src, expected in cases():
        for profile in ("debug", "release"):
            total += 1
            obj = WORK / f"{name}-{profile}.o"
            exe = WORK / f"{name}-{profile}"
            cmd = [str(TRAINC), str(src), "--target", TARGET, "--emit", "obj", "-o", str(obj), "--color", "never"]
            if profile == "release":
                cmd.append("--release")
            r = subprocess.run(cmd, capture_output=True, text=True)
            if r.returncode != 0:
                print(f"FAIL compile {name} ({profile}): {r.stderr.strip()}")
                failures += 1
                continue
            link = subprocess.run(["wsl", "--", "cc", wsl_path(obj), "-o", wsl_path(exe)], capture_output=True)
            if link.returncode != 0:
                print(f"FAIL link {name} ({profile}): {link.stderr.decode(errors='replace').strip()}")
                failures += 1
                continue
            run = subprocess.run(["wsl", "--", wsl_path(exe)], capture_output=True)
            want = expected.read_bytes().replace(b"\r\n", b"\n")
            if run.returncode != 0 or run.stdout != want:
                print(f"FAIL run {name} ({profile}): exit {run.returncode}")
                failures += 1
                continue
            print(f"ok   {name} ({profile})")
    print(f"{total - failures}/{total} passed")
    return 1 if failures else 0


if __name__ == "__main__":
    sys.exit(main())
