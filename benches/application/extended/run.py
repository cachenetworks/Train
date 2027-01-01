#!/usr/bin/env python3
"""Build and check larger application fixtures; optionally collect Linux metrics."""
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
import sys
import tempfile
import time

from utf8 import generate
from pool import oracle

ROOT = Path(__file__).resolve().parent

def digest(path):
    return hashlib.sha256(Path(path).read_bytes()).hexdigest()

def resolve(name):
    path = shutil.which(name)
    if not path:
        raise ValueError(f"Missing executable: {name}")
    return str(Path(path).absolute())

def call(cmd, cwd, env):
    start = time.perf_counter_ns()
    p = subprocess.run(cmd, cwd=cwd, env=env, capture_output=True, text=True,
                       check=True, timeout=300)
    return p, (time.perf_counter_ns() - start) / 1e6

def verify(p, expected):
    if p.stdout.strip() != expected:
        raise ValueError(f"Expected {expected!r}; received {p.stdout!r}")

def rotate(items, iteration):
    i = iteration % len(items)
    return items[i:] + items[:i]

def p95(values):
    return sorted(values)[math.ceil(.95 * len(values)) - 1]

def heap_usage(log):
    m = re.search(r"total heap usage: ([\d,]+) allocs, ([\d,]+) frees, ([\d,]+) bytes allocated", log)
    if not m:
        raise ValueError("No Valgrind heap total")
    return dict(zip(("allocs", "frees", "bytes_allocated"),
                    (int(x.replace(",", "")) for x in m.groups())))

def build_fixtures(work):
    utf = work / "utf8"
    expected = generate.write_corpus(utf)
    (utf / "benchmark.train").write_bytes((utf / "input.train").read_bytes() +
        (ROOT / "utf8/scan.train").read_bytes())
    shutil.copy2(ROOT / "utf8/scan.rs", utf / "scan.rs")
    borrowed = work / "utf8-borrowed"
    generate.write_corpus(borrowed)
    (borrowed / "benchmark.train").write_bytes((borrowed / "input.train").read_bytes() +
        (ROOT / "utf8/scan_borrowed.train").read_bytes())
    shutil.copy2(ROOT / "utf8/scan.rs", borrowed / "scan.rs")
    pool = work / "pool"
    pool.mkdir()
    for name in ("records.train", "records.rs"):
        shutil.copy2(ROOT / "pool" / name, pool / name)
    return [("utf8", utf, "benchmark.train", "scan.rs", expected),
            ("utf8-borrowed", borrowed, "benchmark.train", "scan.rs", expected),
            ("pool", pool, "records.train", "records.rs", oracle.expected())]

def cpu_model():
    cpuinfo = Path("/proc/cpuinfo")
    if cpuinfo.is_file():
        for line in cpuinfo.read_text().splitlines():
            if line.startswith("model name"):
                return line.split(":", 1)[1].strip()
    return platform.processor() or None

def portable_receipt(value, replacements):
    if isinstance(value, str):
        for before, after in sorted(replacements.items(), key=lambda item: -len(item[0])):
            if before:
                value = value.replace(before, after)
        return value
    if isinstance(value, list):
        return [portable_receipt(v, replacements) for v in value]
    if isinstance(value, dict):
        return {k: portable_receipt(v, replacements) for k, v in value.items()}
    return value


def train_commands(train, base, source, flags):
    commands = {}
    if base:
        commands["baseline-native"] = [base, source, "--backend", "native"]
        commands["baseline-clang"] = [base, source, "--backend", "clang", *flags]
    commands["train-native"] = [train, source, "--backend", "native"]
    commands["train-clang"] = [train, source, "--backend", "clang", *flags]
    return commands

def main():
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument("--trainself", default=os.getenv("TRAINSELF", "trainself"))
    p.add_argument("--baseline-trainself", help="Optional same-cohort older compiler; must support the selected flags")
    p.add_argument("--rustc", default=os.getenv("RUSTC", "rustc"))
    p.add_argument("--clang", default=os.getenv("TRAIN_CLANG", "clang"))
    p.add_argument("--workload", choices=("utf8", "utf8-borrowed", "pool"), action="append")
    p.add_argument("--output", type=Path, required=True)
    p.add_argument("--measure", action="store_true", help="Run only on quiet host")
    p.add_argument("--runs", type=int, default=7)
    p.add_argument("--warmups", type=int, default=2)
    p.add_argument("--cpu", type=int, help="Pin harness and descendants on Linux")
    p.add_argument("--valgrind", help="Optional path to Valgrind (untimed heap report)")
    p.add_argument("--extra-debuginfo-path")
    p.add_argument("--typed-opt-flags", action="store_true",
                   help="Use --opt-level 2 on compilers supporting it")
    args = p.parse_args()
    if args.runs < 1 or args.warmups < 0:
        p.error("runs must be positive and warmups non-negative")
    if args.measure and args.cpu is None:
        p.error("--measure requires --cpu")
    if args.cpu is not None:
        if not hasattr(os, "sched_setaffinity"):
            p.error("CPU affinity unavailable")
        os.sched_setaffinity(0, {args.cpu})
    train, rust, clang = map(resolve, (args.trainself, args.rustc, args.clang))
    baseline = resolve(args.baseline_trainself) if args.baseline_trainself else None
    if baseline and digest(baseline) == digest(train):
        p.error("baseline and candidate compiler bytes must be distinct")
    gnu_time = shutil.which("time")
    if gnu_time:
        version = subprocess.run([gnu_time,"--version"],capture_output=True,text=True,timeout=10)
        if version.returncode or "GNU Time" not in version.stdout: gnu_time = None
    env = dict(os.environ)
    env.pop("TRAIN_STATS", None)
    env["TRAIN_CLANG"] = clang
    result = {"mode": "measurement" if args.measure else "verification",
              "platform": platform.platform(), "processor": cpu_model(),
              "affinity": sorted(os.sched_getaffinity(0)) if hasattr(os, "sched_getaffinity") else None,
              "toolchain": {}, "workloads": {}}
    toolchains = [("trainself", train), ("rustc", rust), ("clang", clang)]
    if baseline:
        toolchains.append(("baseline_trainself", baseline))
    for name, exe in toolchains:
        # Some released trainself versions have no --version; exact executable
        # digest identifies the compiler independently of that CLI support.
        v = subprocess.run([exe, "--version"], env=env, capture_output=True,
                           text=True, timeout=30)
        result["toolchain"][name] = {"path": exe, "sha256": digest(exe),
                                    "version": "\n".join(line for line in v.stdout.strip().splitlines() if not line.startswith("InstalledDir:")) if v.returncode == 0 else None}
    replacements = {train:"<trainself>", rust:"<rustc>", clang:"<clang>", str(Path.home()):"<home>"}
    if baseline:
        replacements[baseline] = "<baseline_trainself>"
    with tempfile.TemporaryDirectory(prefix="train-extended-") as tmp:
        replacements[tmp] = "<work>"
        for name, cwd, tr, rs, expected in build_fixtures(Path(tmp)):
            if args.workload and name not in args.workload:
                continue
            flags = ["--opt-level", "2"] if args.typed_opt_flags else ["--link", "-O2"]
            cmds = train_commands(train, baseline, tr, flags)
            cmds["rust-checked"] = [rust, "-O", "-C", "overflow-checks=on", rs]
            if name == "utf8":
                cmds["rust-owned-copy"] = [rust, "-O", "-C", "overflow-checks=on",
                                          "--cfg", "owned_scan", rs]
            receipt = {"expected_stdout": expected, "source_sha256": {
                f.name: digest(f) for f in cwd.iterdir() if f.is_file()}, "executables": {}}
            for label, command in cmds.items():
                exe = cwd / label
                cmd = command + ["-o", str(exe)]
                _, compile_ms = call(cmd, cwd, env)
                is_train = label.startswith(("train", "baseline"))
                proc, _ = call([str(exe)], cwd, {**env, "TRAIN_STATS": "1"} if is_train else env)
                verify(proc, expected)
                if is_train and "live strings=0 vecs=0 boxes=0" not in proc.stderr:
                    raise ValueError(f"{label} missing zero-live allocation stats: {proc.stderr!r}")
                ent = {"sha256": digest(exe), "bytes": exe.stat().st_size,
                       "build_command": cmd, "verified_stdout": proc.stdout.strip(),
                       "train_stats": proc.stderr.strip() if is_train else None}
                if args.measure:
                    ent["compile_wall_ms_single_build"] = compile_ms
                receipt["executables"][label] = ent
                print(name, label, "verified", expected, flush=True)
            if args.measure:
                labels = list(cmds)
                receipt["runtime"] = {"runs": args.runs, "warmups": args.warmups,
                                      "raw_rounds": []}
                samples = {label: [] for label in labels}
                for round_ in range(args.warmups + args.runs):
                    for label in rotate(labels, round_):
                        proc, ms = call([str(cwd / label)], cwd, env)
                        verify(proc, expected)
                        if round_ >= args.warmups:
                            samples[label].append(ms)
                            receipt["runtime"]["raw_rounds"].append(
                                {"round": round_ - args.warmups, "executable": label, "wall_ms": ms})
                for label, values in samples.items():
                    ent = receipt["executables"][label]
                    ent.update(runtime_median_ms=statistics.median(values),
                               runtime_p95_ms=p95(values), runtime_min_ms=min(values))
                    ent["peak_rss_kib"] = None
                    if platform.system() == "Linux" and gnu_time:
                        # GNU time measures the executable, not Python's forked
                        # helper high-water memory before exec. No guessed RSS.
                        rssfile = cwd / "rss.txt"
                        proc, _ = call([gnu_time,"-f","%M","-o",str(rssfile),str(cwd/label)],cwd,env)
                        verify(proc,expected)
                        ent["peak_rss_kib"] = int(rssfile.read_text().strip())
            if args.valgrind:
                for label in cmds:
                    log = cwd / "valgrind.log"
                    cmd = [resolve(args.valgrind), "--tool=memcheck", "--leak-check=full",
                           "--error-exitcode=91", f"--log-file={log}"]
                    if args.extra_debuginfo_path:
                        cmd.append(f"--extra-debuginfo-path={args.extra_debuginfo_path}")
                    proc, _ = call(cmd + [str(cwd / label)], cwd, env)
                    verify(proc, expected)
                    receipt["executables"][label]["valgrind_heap"] = heap_usage(log.read_text())
            result["workloads"][name] = receipt
    args.output.write_text(json.dumps(portable_receipt(result, replacements), indent=2) + "\n")

if __name__ == "__main__":
    main()
