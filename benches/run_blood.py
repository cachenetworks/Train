#!/usr/bin/env python3
"""Pinned, checksum-verified comparison of all eight original workloads."""
import argparse
import hashlib
import json
import math
import os
from pathlib import Path
import platform
import re
import shutil
import statistics
import subprocess
import tempfile
import time

from run import EXPECTED

BENCH = Path(__file__).resolve().parent
BLOOD_VERSION = "blood 0.0.28 (#de7e0ab5, store vintage #b6a0044a)"
RELEASE_URL = "https://github.com/anomalyco/blood/releases/tag/v0.0.28"


def execute(cmd, *, cwd=None, env=None):
    start = time.perf_counter()
    result = subprocess.run(cmd, cwd=cwd, env=env, capture_output=True, text=True, timeout=240)
    return result, time.perf_counter() - start


def require(result, command):
    if result.returncode:
        raise RuntimeError(f"{command}: exit {result.returncode}\n{result.stdout}{result.stderr}")
    return result.stdout.strip()


def checked(command, expected):
    result, elapsed = execute(command)
    output = require(result, command)
    if output != expected:
        raise RuntimeError(f"{command}: expected {expected!r}, got {output!r}")
    return elapsed


def sha(path):
    with open(path, "rb") as f:
        return hashlib.file_digest(f, "sha256").hexdigest()


def p95(samples):
    return sorted(samples)[math.ceil(len(samples) * .95) - 1]


def allocation_stats(stderr):
    match = re.search(r"total heap usage: ([\d,]+) allocs, ([\d,]+) frees, ([\d,]+) bytes allocated", stderr)
    if match is None:
        return None
    return dict(zip(("allocations", "frees", "allocated_bytes"),
                    (int(n.replace(",", "")) for n in match.groups())))


def cpu_model():
    try:
        return next(line.partition(":")[2].strip()
                    for line in Path("/proc/cpuinfo").read_text().splitlines()
                    if line.startswith("model name"))
    except (OSError, StopIteration):
        return platform.processor()


def version(exe, flag="--version"):
    result, _ = execute([exe, flag])
    return require(result, exe)


def portable_receipt(value, replacements):
    if isinstance(value, str):
        for before, after in sorted(replacements.items(), key=lambda item: -len(item[0])):
            if before:
                value = value.replace(before, after)
        return value
    if isinstance(value, dict):
        return {k: portable_receipt(v, replacements) for k, v in value.items()}
    if isinstance(value, list):
        return [portable_receipt(v, replacements) for v in value]
    return value


def run(args):
    blood = str(Path(args.blood).resolve())
    train = str(Path(args.trainself).resolve())
    rust = shutil.which(args.rustc)
    clang = shutil.which(args.clang)
    if not rust or not clang:
        raise RuntimeError("rustc and clang must be available")
    versions = {"Blood": version(blood), "Train": args.train_version,
                "Rust": version(rust), "clang": version(clang)}
    if versions["Blood"] != BLOOD_VERSION:
        raise RuntimeError(f"expected pinned {BLOOD_VERSION}, got {versions['Blood']}")
    prefix = []
    if args.cpu is not None:
        if not shutil.which("taskset"):
            raise RuntimeError("--cpu requires taskset")
        prefix = ["taskset", "-c", str(args.cpu)]
    gnu_time = shutil.which("time")
    if gnu_time and "GNU Time" not in version(gnu_time):
        gnu_time = None
    env = dict(os.environ, BLOOD_CPU="generic", BLOOD_JOBS="1", BLOOD_OBJ_CACHE="0",
               BLOOD_CC=clang, TRAIN_CLANG=clang)
    report = {"versions": versions, "blood_release": RELEASE_URL,
              "tool_sha256": {name: sha(path) for name, path in
                              [("Blood", blood), ("Train", train), ("Rust", rust), ("clang", clang)]},
              "platform": platform.platform(), "cpu": cpu_model(),
              "cpu_affinity": args.cpu, "warmups": args.warmups,
              "runs": 0 if args.verify_only else args.runs,
              "verify_only": args.verify_only, "workloads": {}}
    # Record effective affinity, even when no explicit pin was selected.
    if hasattr(os, "sched_getaffinity"):
        report["available_cpus"] = sorted(os.sched_getaffinity(0))
    replacements = {blood:"<blood>", train:"<trainself>", rust:"<rustc>", clang:"<clang>",
                    str(BENCH.parent):"<repo>", str(Path.home()):"<home>",
                    str(Path(clang).parent):"<clang-bin>"}
    try:
        with tempfile.TemporaryDirectory(prefix="train-blood-") as temp:
            replacements[temp] = "<work>"
            work = Path(temp)
            for name, expected in EXPECTED.items():
                rows = report["workloads"][name] = {}
                base = work / name
                base.mkdir()
                bdir = base / "blood"
                bdir.mkdir()
                bsrc = BENCH / "blood" / (name + ".blood")
                shutil.copyfile(bsrc, bdir / "main.blood")
                shutil.copyfile(BENCH / "blood" / "package.blood", bdir / "package.blood")
                tsrc = BENCH / (name + ".train")
                rsrc = BENCH / "reference" / (name + ".rs")
                commands = {
                    "Train": ([train, str(tsrc), "-o", str(base / "train"), "--link", "-O2"], base, tsrc),
                    "Rust checked": ([rust, "-O", "-C", "overflow-checks=on", str(rsrc), "-o", str(base / "rust")], base, rsrc),
                    "Blood": ([blood, "build", "main.blood", "--release", "--opt", "2", "--lto", "off", "--offline", "-o", str(base / "blood-bin")], bdir, bsrc),
                }
                if args.rust_release:
                    commands["Rust unchecked"] = ([rust, "-O", "-C", "overflow-checks=off", str(rsrc), "-o", str(base / "rust-release")], base, rsrc)
                executables = {}
                for label, (cmd, cwd, source) in commands.items():
                    exe = cmd[cmd.index("-o") + 1]
                    executables[label] = exe
                    result, elapsed = execute(prefix + cmd, cwd=cwd, env=env)
                    row = rows[label] = {"build_command": cmd, "build_seconds": elapsed,
                                         "source_sha256": sha(source), "expected": expected,
                                         "build_returncode": result.returncode, "build_stderr": result.stderr,
                                         "checksum_ok": False, "samples_seconds": []}
                    require(result, cmd)
                    row.update(size_bytes=Path(exe).stat().st_size, executable_sha256=sha(exe))
                    checked(prefix + [exe], expected)
                    row["checksum_ok"] = True
                    print(f"{name}: {label} checksum OK", flush=True)
                if args.verify_only:
                    continue
                labels = list(rows)
                for iteration in range(args.warmups + args.runs):
                    offset = iteration % len(labels)
                    for label in labels[offset:] + labels[:offset]:
                        row = rows[label]
                        row["checksum_ok"] = False
                        elapsed = checked(prefix + [executables[label]], expected)
                        row["checksum_ok"] = True
                        if iteration >= args.warmups:
                            row["samples_seconds"].append(elapsed)
                for label in labels:
                    row = rows[label]
                    samples = row["samples_seconds"]
                    row.update(median_seconds=statistics.median(samples), p95_seconds=p95(samples))
                    if gnu_time:
                        rssfile = base / "rss.txt"
                        checked(prefix + [gnu_time, "-f", "%M", "-o", str(rssfile), executables[label]], expected)
                        row["peak_rss_kib"] = int(rssfile.read_text().strip())
                    else:
                        row["peak_rss_kib"] = None
                    if args.valgrind:
                        cmd = prefix + [args.valgrind, *args.valgrind_arg, "--tool=memcheck",
                                        "--leak-check=no", "--error-exitcode=97", executables[label]]
                        result, _ = execute(cmd)
                        if require(result, cmd) != expected:
                            raise RuntimeError(f"instrumented checksum mismatch: {name} {label}")
                        row["heap"] = allocation_stats(result.stderr)
                        if row["heap"] is None:
                            raise RuntimeError(f"allocation counters unavailable: {name} {label}")
                    else:
                        row["heap"] = None
    finally:
        Path(args.json_report).write_text(json.dumps(portable_receipt(report, replacements), indent=2) + "\n")
    if not args.verify_only:
        print("| benchmark | profile | compile ms | median ms | p95 ms | bytes | peak RSS KiB | allocations | Train speedup |")
        print("|---|---|---:|---:|---:|---:|---:|---:|---:|")
        for name, rows in report["workloads"].items():
            baseline = rows["Train"]["median_seconds"]
            for label, row in rows.items():
                heap = row["heap"] or {}
                print(f"| {name} | {label} | {row['build_seconds']*1000:.2f} | "
                      f"{row['median_seconds']*1000:.2f} | {row['p95_seconds']*1000:.2f} | "
                      f"{row['size_bytes']} | {row['peak_rss_kib']} | {heap.get('allocations')} | "
                      f"{row['median_seconds']/baseline:.3f}x |")


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--blood", required=True)
    parser.add_argument("--trainself", required=True)
    parser.add_argument("--train-version", required=True, help="verified packaged Train version (trainself has no --version in 2.5.4)")
    parser.add_argument("--rustc", default="rustc")
    parser.add_argument("--clang", default=os.environ.get("TRAIN_CLANG", "clang"))
    parser.add_argument("--cpu", type=int)
    parser.add_argument("--warmups", type=int, default=2)
    parser.add_argument("--runs", type=int, default=10)
    parser.add_argument("--verify-only", action="store_true")
    parser.add_argument("--rust-release", action="store_true")
    parser.add_argument("--valgrind")
    parser.add_argument("--valgrind-arg", action="append", default=[])
    parser.add_argument("--json-report", required=True)
    args = parser.parse_args()
    if args.runs < 1 or args.warmups < 0:
        parser.error("runs must be positive; warmups must be nonnegative")
    run(args)


if __name__ == "__main__":
    main()
