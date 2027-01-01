#!/usr/bin/env python3
"""Compare a released compiler and candidate on unchanged application workloads."""
import argparse
import hashlib
import json
import math
import os
from pathlib import Path
import platform
import shutil
import statistics
import subprocess
import tempfile
import time

ROOT = Path(__file__).resolve().parent

def sha(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()

def cpus(spec):
    result = set()
    for part in spec.split(","):
        bounds = part.split("-")
        if len(bounds) == 1:
            result.add(int(bounds[0]))
        elif len(bounds) == 2:
            result.update(range(int(bounds[0]), int(bounds[1]) + 1))
        else:
            raise ValueError(f"invalid affinity: {spec}")
    return sorted(result)

def execute(args, cwd, **kw):
    start = time.perf_counter_ns()
    result = subprocess.run(args, cwd=cwd, capture_output=True, text=True,
                            check=True, timeout=180, **kw)
    return result, (time.perf_counter_ns() - start) / 1e6

def main():
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument("--baseline", type=Path, required=True)
    p.add_argument("--candidate", type=Path, required=True)
    p.add_argument("--runtime-only", action="store_true", help="require identical compiler binaries and distinct runtime IR")
    p.add_argument("--rustc", default="rustc")
    p.add_argument("--clang", default=os.getenv("TRAIN_CLANG", "clang"))
    p.add_argument("--runs", type=int, default=7)
    p.add_argument("--warmups", type=int, default=2)
    p.add_argument("--cpu", default="0")
    p.add_argument("--worker-cpus", default="0-3")
    p.add_argument("--workload", choices=("json", "sort", "workers1", "workers4"), action="append")
    p.add_argument("--report", type=Path, required=True)
    args = p.parse_args()
    if not (1 <= args.runs <= 100 and 0 <= args.warmups <= 20):
        p.error("invalid runs/warmups")
    base, new = (x.resolve(strict=True) for x in (args.baseline, args.candidate))
    runtimes = {label: compiler.parent / "rt" for label, compiler in (("baseline", base), ("candidate", new))}
    runtime_hashes = {label: {f.name: sha(f) for f in sorted(rt.glob("*.ll"))}
                      for label, rt in runtimes.items()}
    if args.runtime_only:
        if sha(base) != sha(new) or not all("rt.ll" in x for x in runtime_hashes.values()):
            p.error("runtime-only mode requires identical compiler bytes and runtime files")
        if runtime_hashes["baseline"].keys() != runtime_hashes["candidate"].keys():
            p.error("runtime file sets must be identical")
        if runtime_hashes["baseline"] == runtime_hashes["candidate"]:
            p.error("runtime-only mode requires changed runtime bytes")
    elif sha(base) == sha(new):
        p.error("baseline and candidate bytes must differ")
    single, workers = cpus(args.cpu), cpus(args.worker_cpus)
    allowed = os.sched_getaffinity(0)
    if len(single) != 1 or not set(single + workers) <= allowed or len(workers) < 4:
        p.error("one allowed CPU and at least four allowed worker CPUs required")
    rust = Path(shutil.which(args.rustc) or args.rustc).resolve(strict=True)
    clang = Path(shutil.which(args.clang) or args.clang).resolve(strict=True)
    env = {**os.environ, "TRAIN_CLANG": str(clang)}
    env.pop("TRAIN_STATS", None)
    env.pop("TRAIN_RT", None)
    report = {"schema": 1, "platform": platform.platform(),
              "cpu_model": next(line.split(":",1)[1].strip() for line in Path("/proc/cpuinfo").read_text().splitlines() if line.startswith("model name")),
              "baseline_sha256": sha(base), "candidate_sha256": sha(new),
              "runtime_only": args.runtime_only, "runtime_sha256": runtime_hashes,
              "rust_version": subprocess.check_output([str(rust), "--version"], text=True).strip(),
              "clang_version": subprocess.check_output([str(clang), "--version"], env=env, text=True).splitlines()[0],
              "runs": args.runs, "warmups": args.warmups, "workloads": {}}
    with tempfile.TemporaryDirectory(prefix="train-app-pair-") as td:
        tmp = Path(td)
        for name, src, nworkers in (("json", "json", 0), ("sort", "sort", 0),
                                      ("workers1", "concurrency", 1), ("workers4", "concurrency", 4)):
            if args.workload and name not in args.workload:
                continue
            folder = tmp / name
            folder.mkdir()
            source = ROOT / src
            if src == "json":
                for f in ("input.rs", "input.json", "scanner.rs", "verify.py"):
                    shutil.copy2(source / f, folder / f)
                tr = folder / "benchmark.train"
                tr.write_bytes((source/"input.train").read_bytes() + (source/"scan.train").read_bytes())
                rs = folder/"scanner.rs"
                expected = subprocess.check_output(["python3", "verify.py"], cwd=folder, text=True).strip()
                rust_extra = []
            elif src == "sort":
                for f in ("sort.train", "sort.rs", "oracle.py"):
                    shutil.copy2(source/f, folder/f)
                tr, rs = folder/"sort.train", folder/"sort.rs"
                expected = subprocess.check_output(["python3","oracle.py"], cwd=folder, text=True).strip()
                rust_extra = []
            else:
                tr, rs = folder/f"workers{nworkers}.train", folder/"workers.rs"
                shutil.copy2(source/tr.name, tr)
                shutil.copy2(source/rs.name, rs)
                expected = "3911395880114"  # unchanged independent reference in workload README
                rust_extra = ["--edition=2021"] + (["--cfg","workers_one"] if nworkers == 1 else [])
            pins = workers if nworkers else single
            affinity = ",".join(map(str,pins))
            cmds = {}
            for label, compiler in (("baseline",base),("candidate",new)):
                rt_flags = ["--rt", str(runtimes[label])] if args.runtime_only else []
                cmds[f"{label}-native"] = [str(compiler),str(tr),"--backend","native",*rt_flags]
                cmds[f"{label}-clang"] = [str(compiler),str(tr),"--backend","clang","--opt-level","2",*rt_flags]
            cmds["rust-checked"]=[str(rust), "-O","-C","overflow-checks=on",*rust_extra,str(rs)]
            entries = {}
            for label, command in cmds.items():
                exe = folder/label
                _, ms = execute(command+["-o",str(exe)],folder,env=env)
                result,_ = execute([str(exe)],folder,env={**env,"TRAIN_STATS":"1"} if label!="rust-checked" else env)
                if result.stdout.strip()!=expected or (label!="rust-checked" and "live strings=0 vecs=0 boxes=0" not in result.stderr):
                    raise RuntimeError(f"{name}/{label} verification failed")
                entries[label]={"compile_wall_ms_single_build":ms,"sha256":sha(exe),"bytes":exe.stat().st_size,"samples_ms":[]}
            labels=list(cmds)
            for trial in range(args.runs+args.warmups):
                for label in labels[trial%len(labels):]+labels[:trial%len(labels)]:
                    result,ms=execute(["taskset","-c",affinity,str(folder/label)],folder,env=env)
                    if result.stdout.strip()!=expected: raise RuntimeError(f"{name}/{label} output mismatch")
                    if trial>=args.warmups: entries[label]["samples_ms"].append(ms)
            for label,e in entries.items():
                xs=e["samples_ms"];e["median_ms"]=statistics.median(xs);e["p95_ms"]=sorted(xs)[math.ceil(.95*len(xs))-1]
            report["workloads"][name]={"source_sha256":{p.name:sha(p) for p in (tr, rs, folder / "input.rs", folder / "input.json") if p.is_file()},"affinity":pins,"expected_stdout":expected,"executables":entries}
            print(name,{k:round(v["median_ms"],2) for k,v in entries.items()},flush=True)
    args.report.parent.mkdir(parents=True,exist_ok=True)
    args.report.write_text(json.dumps(report,indent=2)+"\n")

if __name__ == "__main__":
    main()
