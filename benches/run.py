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

--selfhost-only skips trainc and requires both trainself and rustc.
--trainself-opt selects clang optimization levels (repeatable, default 1, 2).
--rust-release also measures Rust's normal optimized, unchecked-overflow build.

Usage: python benches/run.py [--runs N] [--skip-debug] [--trainself EXE]
       [--selfhost-only] [--rust-release]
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
    "format_int": "173388885",
    "utf8_bulk": "297500000",
    "literal_bulk": "118250000",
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


def bench_group(builds, runs, expected):
    """Interleave the compilers' executables on the same runner and workload."""
    records = {label: ([], [], []) for label, _, _ in builds}
    for n in range(runs):
        # Rotate the starting compiler so none consistently runs first.
        k = n % len(builds)
        for label, exe, _ in builds[k:] + builds[:k]:
            times, counts, checks = records[label]
            t, out = timed([exe])
            times.append(t)
            checks.append(out == expected)
            counts.append(cycles(exe))
    for label, exe, compile_time in builds:
        times, counts, checks = records[label]
        count = None if None in counts else statistics.median(counts)
        yield label, compile_time, min(times), statistics.median(times), count, os.path.getsize(exe), all(checks)


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--runs", type=int, default=5)
    ap.add_argument("--skip-debug", action="store_true")
    ap.add_argument("--trainself", help="also measure this Train-written compiler")
    ap.add_argument("--trainself-opt", type=int, choices=[0, 1, 2, 3], action="append",
                    help="clang optimization level (repeatable; default: 1 and 2)")
    ap.add_argument("--selfhost-only", action="store_true", help="compare installed trainself and Rust without building trainc")
    ap.add_argument("--rust-release", action="store_true", help="also compare Rust with its default unchecked overflow")
    args = ap.parse_args()

    if args.runs < 1:
        ap.error("--runs must be positive")
    rustc = shutil.which("rustc")
    if args.selfhost_only and not args.trainself:
        ap.error("--selfhost-only needs --trainself")
    if (args.selfhost_only or args.rust_release) and not rustc:
        ap.error("this comparison requires rustc")

    os.makedirs(OUT, exist_ok=True)
    trainc = os.path.join(ROOT, "target", "release", "trainc" + EXE)
    profiles = []
    if not args.selfhost_only:
        print("building trainc (cargo build --release --bin trainc)...", flush=True)
        subprocess.run(
            ["cargo", "build", "--release", "--bin", "trainc"], cwd=ROOT, check=True
        )
        profiles.append(("train --release", ["--release"]))
        if not args.skip_debug:
            profiles.insert(0, ("train debug", []))

    own = []
    if args.trainself:
        # trainself appends --link arguments after its default -O1. Explicit
        # O2 matches train assemble --release; O3 can be tested independently.
        for level in dict.fromkeys(args.trainself_opt or [1, 2]):
            own.append((f"trainself, clang -O{level}", f"clang-o{level}", ["--link", f"-O{level}"]))
        if sys.platform == "linux" and platform.machine() == "x86_64":
            own.append(("trainself --backend native", "native", ["--backend", "native"]))

    print(f"OS: {platform.platform()}", flush=True)
    if rustc:
        print(subprocess.check_output([rustc, "--version"], text=True).strip(), flush=True)
    rows = []
    for name, expected in EXPECTED.items():
        src = os.path.join(BENCH, name + ".train")
        builds = []
        for label, flags in profiles:
            exe = os.path.join(OUT, f"{name}-{'rel' if flags else 'dbg'}{EXE}")
            # Compile time: median of 3 builds, trainc invoked directly so
            # cargo's own startup is not counted.
            ctimes = [timed([trainc, src, "-o", exe] + flags)[0] for _ in range(3)]
            builds.append((label, exe, statistics.median(ctimes)))
        for label, suffix, flags in own:
            exe = os.path.join(OUT, f"{name}-{suffix}{EXE}")
            ctimes = [timed([args.trainself, src, "-o", exe] + flags)[0] for _ in range(3)]
            builds.append((label, exe, statistics.median(ctimes)))
        if rustc:
            exe = os.path.join(OUT, f"{name}-rust{EXE}")
            rs = os.path.join(REF, name + ".rs")
            ctime, _ = timed(
                [rustc, "-O", "-C", "overflow-checks=on", rs, "-o", exe]
            )
            label = "rust -O (overflow-checks=on)"
            builds.append((label, exe, ctime))
            if args.rust_release:
                exe = os.path.join(OUT, f"{name}-rust-release{EXE}")
                ctime, _ = timed([rustc, "-O", "-C", "overflow-checks=off", rs, "-o", exe])
                builds.append(("rust -O (overflow-checks=off)", exe, ctime))
        rows.extend((name, *row) for row in bench_group(builds, args.runs, expected))

    print()
    print(f"runs per executable: {args.runs}")
    print("| benchmark | build | compile (s) | min (s) | median (s) | Mcycles | size (bytes) | checksum | vs checked Rust |")
    print("|---|---|---:|---:|---:|---:|---:|---|---:|")
    rust_times = {name: med for name, label, _, _, med, _, _, ok in rows
                  if label == "rust -O (overflow-checks=on)" and ok}
    failed = False
    for name, label, c, mn, med, count, size, ok in rows:
        failed |= not ok
        ratio = f"{rust_times[name] / med:.2f}x" if name in rust_times and ok else "-"
        print(
            f"| {name} | {label} | {c:.3f} | {mn:.3f} | {med:.3f} | "
            f"{'-' if count is None else round(count / 1e6)} | {size} | "
            f"{'ok' if ok else 'MISMATCH'} | {ratio} |"
        )
    if failed:
        sys.exit("checksum mismatch")


if __name__ == "__main__":
    main()
