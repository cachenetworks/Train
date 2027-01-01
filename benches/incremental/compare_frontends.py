#!/usr/bin/env python3
"""Compare compiler frontend latency on the same existing source checkout."""
import argparse
import hashlib
import json
import math
import os
from pathlib import Path
import platform
import statistics
import subprocess
import time


def digest(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def main():
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument('--baseline', type=Path, required=True)
    p.add_argument('--candidate', type=Path, required=True)
    p.add_argument('--source-root', type=Path, required=True)
    p.add_argument('--runs', type=int, default=11)
    p.add_argument('--warmups', type=int, default=2)
    p.add_argument('--report', type=Path, required=True)
    a = p.parse_args()
    if not 1 <= a.runs <= 100 or not 0 <= a.warmups <= 20:
        p.error('invalid runs/warmups')
    root = a.source_root.resolve(strict=True)
    source = root / 'selfhost/src/trainself.train'
    flags = ['--check', '--core', str(root / 'core'), '--railway', str(root / 'railway')]
    tools = {'baseline': a.baseline.resolve(strict=True), 'candidate': a.candidate.resolve(strict=True)}
    samples = {key: [] for key in tools}
    output = {}
    for run in range(a.runs+a.warmups):
        order = list(tools)
        if run % 2: order.reverse()
        for key in order:
            start = time.perf_counter_ns()
            r = subprocess.run([tools[key], source, *flags], capture_output=True, text=True, timeout=180)
            ms = (time.perf_counter_ns()-start)/1e6
            if r.returncode: raise RuntimeError(f'{key}: {r.stdout} {r.stderr}')
            sig = hashlib.sha256((r.stdout+'\0'+r.stderr).encode()).hexdigest()
            if output and sig not in output.values(): raise RuntimeError('frontend output mismatch')
            output[key] = sig
            if run >= a.warmups: samples[key].append(ms)
    r = {'schema':1,'platform':platform.platform(),'cpu_affinity':sorted(os.sched_getaffinity(0)),
         'source_commit':subprocess.check_output(['git','-C',root,'rev-parse','HEAD'],text=True).strip(),
         'source_sha256':digest(source),'runs':a.runs,'warmups':a.warmups,'labels':{}}
    for key, tool in tools.items():
        xs=samples[key];r['labels'][key]={'compiler_sha256':digest(tool),'output_sha256':output[key],
        'samples_ms':xs,'median_ms':statistics.median(xs),'p95_ms':sorted(xs)[math.ceil(.95*len(xs))-1]}
    a.report.parent.mkdir(parents=True, exist_ok=True);a.report.write_text(json.dumps(r,indent=2)+'\n')
    print({k:round(v['median_ms'],2) for k,v in r['labels'].items()})

if __name__ == '__main__': main()
