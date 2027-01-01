#!/usr/bin/env python3
"""Paired benchmark of the eligible immutable vector-argument fast path."""
import argparse
import hashlib
import json
import os
import pathlib
import platform
import statistics
import subprocess
import tempfile
import time

p = argparse.ArgumentParser(description=__doc__)
p.add_argument("--baseline", type=pathlib.Path, required=True)
p.add_argument("--candidate", type=pathlib.Path, required=True)
p.add_argument("--backend", choices=("native", "clang"), required=True)
p.add_argument("--runs", type=int, default=12)
p.add_argument("--report", type=pathlib.Path, required=True)
a = p.parse_args()
assert a.runs >= 4
src = pathlib.Path(__file__).with_name("read-vector.train").resolve()
expected = str(sum(((j * 73) % 4096) * 3 + 1 for j in range(20000)))
tools = {"baseline": a.baseline.resolve(), "candidate": a.candidate.resolve()}
flags = ["--backend", a.backend] + (["--opt-level", "2"] if a.backend == "clang" else [])
env = dict(os.environ)
env.pop("TRAIN_STATS", None)
report = {"expected": expected, "source_sha256": hashlib.sha256(src.read_bytes()).hexdigest(),
          "flags": flags, "affinity": sorted(os.sched_getaffinity(0)),
          "machine": platform.platform(), "runs": a.runs, "tools": {}, "samples_ms": {}}
with tempfile.TemporaryDirectory() as d:
    cwd = pathlib.Path(d)
    exes = {}
    for name, tool in tools.items():
        exe = cwd / name
        subprocess.run([str(tool), str(src), "-o", str(exe), *flags], env=env, check=True, capture_output=True)
        exes[name] = exe
        report["tools"][name] = {"sha256": hashlib.sha256(tool.read_bytes()).hexdigest(),
                                 "exe_sha256": hashlib.sha256(exe.read_bytes()).hexdigest(),
                                 "version": subprocess.check_output([str(tool.with_name("train")), "version"], text=True).strip()}
        r = subprocess.run([str(exe)], env=dict(env, TRAIN_STATS="1"), check=True, capture_output=True, text=True)
        assert r.stdout.strip() == expected and "live strings=0 vecs=0 boxes=0" in r.stderr, (name, r.stdout, r.stderr)
        report["samples_ms"][name] = []
    for i in range(-2, a.runs):
        order = list(exes)
        if i % 2:
            order.reverse()
        for name in order:
            start = time.perf_counter_ns()
            r = subprocess.run([str(exes[name])], env=env, check=True, capture_output=True, text=True)
            ms = (time.perf_counter_ns() - start) / 1e6
            assert r.stdout.strip() == expected and not r.stderr
            if i >= 0:
                report["samples_ms"][name].append(ms)
report["median_ms"] = {k: statistics.median(v) for k, v in report["samples_ms"].items()}
report["speedup"] = report["median_ms"]["baseline"] / report["median_ms"]["candidate"]
a.report.parent.mkdir(parents=True, exist_ok=True)
a.report.write_text(json.dumps(report, indent=2) + "\n")
print(report["median_ms"], report["speedup"])
