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
--legacy-opt-flags uses --link -OLEVEL for compilers before typed --opt-level.
--rust-release also measures Rust's normal optimized, unchecked-overflow build.

Usage: python benches/run.py [--runs N] [--skip-debug] [--trainself EXE]
       [--selfhost-only] [--rust-release]
"""

import argparse
import json
import hashlib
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


def bench_group(builds, runs, expected, warmups=0, receipts=None):
    """Interleave the compilers' executables on the same runner and workload."""
    records = {label: ([], [], []) for label, _, _ in builds}
    for _ in range(warmups):
        for label, exe, _ in builds:
            _, out = timed([exe])
            if out != expected:
                sys.exit(f"checksum mismatch during warmup: {label}")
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
        if receipts is not None:
            receipts[label] = {"samples_seconds": times, "cycles": counts,
                               "checksum_ok": all(checks), "compile_seconds": compile_time,
                               "size_bytes": os.path.getsize(exe)}
        yield label, compile_time, min(times), statistics.median(times), count, os.path.getsize(exe), all(checks)


def checked_rust_gate(rows, profile):
    """Return the workloads not won by the *same* selected Train profile.

    Do not cherry-pick different optimisation levels, ignore missing rows, or
    use unchecked Rust for this release criterion. Timing alone is not CI.
    """
    reference = "rust -O (overflow-checks=on)"
    def successful(name, label):
        matches = [row for row in rows if row[0] == name and row[1] == label]
        return matches[0][4] if len(matches) == 1 and matches[0][-1] else None
    misses = []
    for name in EXPECTED:
        train = successful(name, profile)
        rust = successful(name, reference)
        if train is None or rust is None or train >= rust:
            misses.append(name)
    return misses


def trainself_flags(level, legacy=False):
    return ["--link", f"-O{level}"] if legacy else ["--opt-level", str(level)]


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--runs", type=int, default=5)
    ap.add_argument("--skip-debug", action="store_true")
    ap.add_argument("--trainself", help="also measure this Train-written compiler")
    ap.add_argument("--trainself-opt", type=int, choices=[0, 1, 2, 3], action="append",
                    help="clang optimization level (repeatable; default: 1 and 2)")
    ap.add_argument("--legacy-opt-flags", action="store_true", help="use legacy --link -OLEVEL on earlier Train compilers")
    ap.add_argument("--selfhost-only", action="store_true", help="compare installed trainself and Rust without building trainc")
    ap.add_argument("--rust-release", action="store_true", help="also compare Rust with its default unchecked overflow")
    ap.add_argument("--warmups", type=int, default=0, help="untimed checksum-verified runs per executable")
    ap.add_argument("--json-report", help="record unrounded samples and environment for independent review")
    ap.add_argument("--require-beat-checked-rust", type=int, choices=[0, 1, 2, 3], metavar="LEVEL",
                    help="manual release check: every workload must beat checked Rust at this one clang level")
    args = ap.parse_args()

    if args.runs < 1 or args.warmups < 0:
        ap.error("--runs must be positive and --warmups cannot be negative")
    if args.require_beat_checked_rust is not None:
        if not args.trainself or args.require_beat_checked_rust not in (args.trainself_opt or [1, 2]):
            ap.error("release check needs --trainself and the selected --trainself-opt level")
        if args.runs < 10 or args.warmups < 1 or not args.json_report:
            ap.error("release check needs at least 10 runs, 1 warmup and --json-report")
    rustc = shutil.which("rustc")
    if args.selfhost_only and not args.trainself:
        ap.error("--selfhost-only needs --trainself")
    if (args.selfhost_only or args.rust_release or args.require_beat_checked_rust is not None) and not rustc:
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
        # O2 matches train assemble --release; O3 can be tested independently.
        # The legacy syntax remains explicit for historical compiler comparisons.
        for level in dict.fromkeys(args.trainself_opt or [1, 2]):
            own.append((f"trainself, clang -O{level}", f"clang-o{level}", trainself_flags(level, args.legacy_opt_flags)))
        if sys.platform == "linux" and platform.machine() == "x86_64":
            own.append(("trainself --backend native", "native", ["--backend", "native"]))

    print(f"OS: {platform.platform()}", flush=True)
    if rustc:
        print(subprocess.check_output([rustc, "--version"], text=True).strip(), flush=True)
    rows = []
    receipts = {}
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
        receipts[name] = {}
        rows.extend((name, *row) for row in bench_group(builds, args.runs, expected,
                                                        args.warmups, receipts[name]))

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
    misses = None
    if args.require_beat_checked_rust is not None:
        selected = f"trainself, clang -O{args.require_beat_checked_rust}"
        misses = checked_rust_gate(rows, selected)
    if args.json_report:
        def version(exe, args):
            if not exe:
                return None
            result = subprocess.run([exe, *args], capture_output=True, text=True)
            return result.stdout.strip() if result.returncode == 0 else None
        clang = os.environ.get("TRAIN_CLANG") or shutil.which("clang")
        processor = platform.processor()
        if sys.platform == "linux":
            try:
                with open("/proc/cpuinfo", encoding="utf-8") as f:
                    processor = next((line.partition(":")[2].strip() for line in f
                                      if line.startswith("model name")), processor)
            except OSError:
                pass
        trainself_sha256 = None
        if args.trainself:
            with open(shutil.which(args.trainself) or args.trainself, "rb") as f:
                digest = hashlib.sha256()
                for chunk in iter(lambda: f.read(1024 * 1024), b""):
                    digest.update(chunk)
                trainself_sha256 = digest.hexdigest()
        report = {"platform": platform.platform(), "processor": processor,
                  "commit": version(shutil.which("git"), ["-C", ROOT, "rev-parse", "HEAD"]),
                  "tracked_changes": version(shutil.which("git"), ["-C", ROOT, "status", "--porcelain", "--untracked-files=no"]),
                  "clang": "\n".join(line for line in (version(clang, ["--version"]) or "").splitlines() if not line.startswith("InstalledDir:")), "rustc": version(rustc, ["--version"]),
                  "trainself_sha256": trainself_sha256, "runs": args.runs, "warmups": args.warmups,
                  "trainself_optimization_levels": args.trainself_opt or [1, 2],
                  "trainself_profile_flags": {str(level): trainself_flags(level, args.legacy_opt_flags) for level in args.trainself_opt or [1, 2]},
                  "rust_ordinary_flags": ["-O", "-C", "overflow-checks=off"] if args.rust_release else None,
                  "rust_checked_flags": ["-O", "-C", "overflow-checks=on"],
                  "checked_rust_gate_level": args.require_beat_checked_rust,
                  "checked_rust_gate_misses": misses, "workloads": receipts}
        with open(args.json_report, "w", encoding="utf-8") as f:
            json.dump(report, f, indent=2)
            f.write("\n")
    if failed:
        sys.exit("checksum mismatch")
    if misses is not None:
        if misses:
            sys.exit("checked Rust release check not met: " + ", ".join(misses))
        print("All workloads beat checked Rust in this run; independent repeat and full CI still required.")


if __name__ == "__main__":
    main()
