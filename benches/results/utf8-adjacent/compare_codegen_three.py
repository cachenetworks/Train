#!/usr/bin/env python3
"""Measure same-source whole compiler IR generation, not linking or execution."""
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
    p.add_argument("--baseline", type=Path, required=True)
    p.add_argument("--candidate", type=Path, required=True)
    p.add_argument("--third", type=Path, required=True)
    p.add_argument("--source-root", type=Path, required=True)
    p.add_argument("--report", type=Path, required=True)
    p.add_argument("--runs", type=int, default=3)
    p.add_argument("--warmups", type=int, default=1)
    a = p.parse_args()
    if not 1 <= a.runs <= 100 or not 0 <= a.warmups <= 20:
        p.error("invalid runs/warmups")
    root = a.source_root.resolve(strict=True)
    source = root / "selfhost/src/trainself.train"
    flags = ["--emit-ir", "--core", str(root / "core"), "--railway", str(root / "railway")]
    paths = sorted(p for folder in ("selfhost/src", "core", "railway")
                   for p in (root / folder).rglob("*") if p.is_file())
    inputs = {str(p.relative_to(root)): sha(p) for p in paths}
    tools = {"baseline": a.baseline.resolve(strict=True),
             "candidate": a.candidate.resolve(strict=True), "third": a.third.resolve(strict=True)}
    data = {key: {"compiler_sha256": sha(tool), "samples_ms": []} for key, tool in tools.items()}
    with tempfile.TemporaryDirectory(prefix="train-codegen-") as tmp:
        ir = Path(tmp) / "compiler.ll"
        for run in range(a.runs + a.warmups):
            labels = list(tools)
            offset = run % len(labels)
            order = labels[offset:] + labels[:offset]
            for key in order:
                start = time.perf_counter_ns()
                r = subprocess.run([tools[key], source, *flags, "-o", ir],
                                   capture_output=True, text=True, timeout=240)
                elapsed = (time.perf_counter_ns() - start) / 1e6
                if r.returncode:
                    raise RuntimeError(f"{key}: {r.stdout} {r.stderr}")
                signature = sha(ir)
                value = data[key]
                if value.get("ir_sha256", signature) != signature:
                    raise RuntimeError(f"{key}: nondeterministic emitted IR")
                value["ir_sha256"] = signature
                value["ir_bytes"] = ir.stat().st_size
                ir.unlink()
                if run >= a.warmups:
                    value["samples_ms"].append(elapsed)
    if inputs != {str(p.relative_to(root)): sha(p) for p in paths}:
        raise RuntimeError("source inputs changed")
    for v in data.values():
        v["median_ms"] = statistics.median(v["samples_ms"])
    report = {"schema": 1, "platform": platform.platform(),
              "cpu_affinity": sorted(os.sched_getaffinity(0)),
              "source_commit": subprocess.check_output(["git", "-C", root, "rev-parse", "HEAD"], text=True).strip(),
              "source_inputs": inputs, "runs": a.runs, "warmups": a.warmups,
              "flags": flags, "labels": data}
    a.report.parent.mkdir(parents=True, exist_ok=True)
    a.report.write_text(json.dumps(report, indent=2) + "\n")
    print({k: round(x["median_ms"], 2) for k, x in data.items()}, flush=True)


if __name__ == "__main__":
    main()
