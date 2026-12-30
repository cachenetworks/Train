#!/usr/bin/env python3
"""Train benchmark runner.

Builds every benches/*.train program with trainc (debug and --release
profiles), builds the Rust references in benches/reference/ with
`rustc -O -C overflow-checks=on`, runs each executable N times and reports
min / median wall-clock time, trainc compile time, and checksum verification.

With --trainself EXE (an installed Train-written compiler, for example
~/.train/toolchains/selfhost/trainself) the programs are also built with it
through clang and, on Linux x86-64, through its native back end. Where
`perf stat` works, the median number of user-mode CPU cycles is reported too:
it varies far less between runs than time does.

Usage: python benches/run.py [--runs N] [--skip-debug] [--trainself EXE]
"""

import argparse
import os
import platform
import shutil
import statistics
import subprocess
import sys
import time

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
BENCH = os.path.join(ROOT, "benches")
REF = os.path.join(BENCH, "reference")
OUT = os.path.join(ROOT, "target", "bench")
EXE = ".exe" if os.name == "nt" else ""

# Expected output of each benchmark, checked independently against the Rust
# references (which must print the same line).
EXPECTED = {
    "fib": "fib(35) = 9227465",
    "sieve": "sieve checksum = 11339997",
    "collatz": "collatz checksum = 131434424",
    "particles": "particles checksum = 6439622",
    "array_bulk": "900000000",
}


def timed(cmd):
    start = time.perf_counter()
    res = subprocess.run(cmd, capture_output=True, text=True)
    elapsed = time.perf_counter() - start
    if res.returncode != 0:
        sys.exit(f"command failed: {' '.join(cmd)}\n{res.stdout}{res.stderr}")
    return elapsed, res.stdout.strip()


def cycles(exe):
    """User-mode cycles of one run, or None where they cannot be counted."""
    perf = shutil.which("perf")
    if not perf:
        return None
    res = subprocess.run(
        [perf, "stat", "-x,", "-e", "cycles:u", exe], capture_output=True, text=True
    )
    count = res.stderr.strip().split(",")[0]
    return int(count) if res.returncode == 0 and count.isdigit() else None


def bench(exe, runs, expected):
    times, counts, ok = [], [], True
    for _ in range(runs):
        t, out = timed([exe])
        times.append(t)
        ok = ok and out == expected
        counts.append(cycles(exe))
    count = None if None in counts else statistics.median(counts)
    return min(times), statistics.median(times), count, os.path.getsize(exe), ok


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--runs", type=int, default=5)
    ap.add_argument("--skip-debug", action="store_true")
    ap.add_argument("--trainself", help="also measure this Train-written compiler")
    args = ap.parse_args()

    os.makedirs(OUT, exist_ok=True)
    print("building trainc (cargo build --release --bin trainc)...", flush=True)
    subprocess.run(
        ["cargo", "build", "--release", "--bin", "trainc"], cwd=ROOT, check=True
    )
    trainc = os.path.join(ROOT, "target", "release", "trainc" + EXE)
    rustc = shutil.which("rustc")

    profiles = [("train --release", ["--release"])]
    if not args.skip_debug:
        profiles.insert(0, ("train debug", []))

    own = []
    if args.trainself:
        own.append(("trainself, clang -O1", ["--link", "-O1"]))
        if sys.platform == "linux" and platform.machine() == "x86_64":
            own.append(("trainself --backend native", ["--backend", "native"]))

    rows = []
    for name, expected in EXPECTED.items():
        src = os.path.join(BENCH, name + ".train")
        for label, flags in profiles:
            exe = os.path.join(OUT, f"{name}-{'rel' if flags else 'dbg'}{EXE}")
            # Compile time: median of 3 builds, trainc invoked directly so
            # cargo's own startup is not counted.
            ctimes = [timed([trainc, src, "-o", exe] + flags)[0] for _ in range(3)]
            rows.append(
                (name, label, statistics.median(ctimes), *bench(exe, args.runs, expected))
            )
        for label, flags in own:
            exe = os.path.join(OUT, f"{name}-{'native' if 'native' in flags else 'clang'}{EXE}")
            ctimes = [timed([args.trainself, src, "-o", exe] + flags)[0] for _ in range(3)]
            rows.append(
                (name, label, statistics.median(ctimes), *bench(exe, args.runs, expected))
            )
        if rustc:
            exe = os.path.join(OUT, f"{name}-rust{EXE}")
            rs = os.path.join(REF, name + ".rs")
            ctime, _ = timed(
                [rustc, "-O", "-C", "overflow-checks=on", rs, "-o", exe]
            )
            label = "rust -O (overflow-checks=on)"
            rows.append((name, label, ctime, *bench(exe, args.runs, expected)))

    print()
    print(f"runs per executable: {args.runs}")
    print("| benchmark | build | compile (s) | min (s) | median (s) | Mcycles | size (bytes) | checksum |")
    print("|---|---|---:|---:|---:|---:|---:|---|")
    failed = False
    for name, label, c, mn, med, count, size, ok in rows:
        failed |= not ok
        print(
            f"| {name} | {label} | {c:.3f} | {mn:.3f} | {med:.3f} | "
            f"{'-' if count is None else round(count / 1e6)} | {size} | "
            f"{'ok' if ok else 'MISMATCH'} |"
        )
    if failed:
        sys.exit("checksum mismatch")


if __name__ == "__main__":
    main()
