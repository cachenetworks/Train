#!/usr/bin/env python3
"""Measure quotient reuse with the same compiler and explicit runtime directories."""
import argparse
import hashlib
import json
import os
from pathlib import Path
import platform
import statistics
import subprocess
import tempfile
import time


def sha(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def main():
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument("--compiler", type=Path, required=True)
    p.add_argument("--baseline-rt", type=Path, required=True)
    p.add_argument("--candidate-rt", type=Path, required=True)
    p.add_argument("--report", type=Path, required=True)
    p.add_argument("--runs", type=int, default=15)
    p.add_argument("--warmups", type=int, default=3)
    a = p.parse_args()
    if not 1 <= a.runs <= 100 or not 0 <= a.warmups <= 20:
        p.error("invalid runs/warmups")
    compiler = a.compiler.resolve(strict=True)
    root = Path(__file__).resolve().parent.parent.parent
    source = root / "benches/format_int.train"
    runtimes = {"base": a.baseline_rt.resolve(strict=True), "next": a.candidate_rt.resolve(strict=True)}
    expected = "173388885"
    data = {}
    with tempfile.TemporaryDirectory(prefix="train-decimal-") as td:
        td = Path(td)
        for backend in ("native", "clang"):
            for label, rt in runtimes.items():
                name = backend + "-" + label
                exe = td / name
                flags = ["--backend", backend, "--rt", str(rt)]
                if backend == "clang":
                    flags += ["--opt-level", "2"]
                subprocess.run([compiler, source, "-o", exe, *flags], check=True, timeout=180)
                data[name] = {"sha256": sha(exe), "size_bytes": exe.stat().st_size,
                              "flags": flags, "samples_ms": []}
        names = list(data)
        for i in range(a.runs + a.warmups):
            order = names[i % len(names):] + names[:i % len(names)]
            for name in order:
                start = time.perf_counter_ns()
                result = subprocess.run([td / name], capture_output=True, text=True, timeout=30)
                elapsed = (time.perf_counter_ns() - start) / 1e6
                if result.returncode or result.stdout.strip() != expected or result.stderr:
                    raise RuntimeError((name, result))
                if i >= a.warmups:
                    data[name]["samples_ms"].append(elapsed)
    for value in data.values():
        value["median_ms"] = statistics.median(value["samples_ms"])
    report = {"schema": 1, "source_sha256": sha(source), "compiler_sha256": sha(compiler),
              "runtime_inputs": {key: {x.name: sha(x) for x in sorted(rt.glob("*.ll"))}
                                 for key, rt in runtimes.items()},
              "cpu_affinity": sorted(os.sched_getaffinity(0)), "platform": platform.platform(),
              "expected_stdout": expected, "runs": a.runs, "warmups": a.warmups,
              "executables": data}
    a.report.parent.mkdir(parents=True, exist_ok=True)
    a.report.write_text(json.dumps(report, indent=2) + "\n")
    print({key: round(value["median_ms"], 3) for key, value in data.items()})


if __name__ == "__main__":
    main()
