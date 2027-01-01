#!/usr/bin/env python3
"""Repeated, rotated compiler-file-shim benchmark with independent checksum."""
import argparse
import hashlib
import json
import math
import os
from pathlib import Path
import platform
import statistics
import subprocess
import tempfile
import time

ROOT = Path(__file__).resolve().parents[2]

def main():
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument('--trainself', required=True, type=Path)
    p.add_argument('--rt', required=True, type=Path)
    p.add_argument('--compiler-label', required=True, help='exact compiler build provenance')
    p.add_argument('--baseline-io', required=True, type=Path)
    p.add_argument('--candidate-io', required=True, type=Path)
    p.add_argument('--clang', type=Path)
    p.add_argument('--runs', type=int, default=10)
    p.add_argument('--warmups', type=int, default=2)
    p.add_argument('--report', required=True, type=Path)
    a = p.parse_args()
    if not (1 <= a.runs <= 100 and 0 <= a.warmups <= 20):
        p.error('runs/warmups out of range')
    train = a.trainself.resolve(strict=True)
    rt = a.rt.resolve(strict=True)
    variants = {'baseline': a.baseline_io.resolve(strict=True), 'candidate': a.candidate_io.resolve(strict=True)}
    dig = lambda x: hashlib.sha256(x.read_bytes()).hexdigest()
    if dig(variants['baseline']) == dig(variants['candidate']):
        p.error('identical I/O source inputs')
    expected_data = bytes((i * 37 + 11) % 256 for i in range(2_097_169))
    expected = f'{4*len(expected_data)} {4*sum(expected_data)}\n'
    report = {'schema': 1, 'compiler_sha256': dig(train),
              'compiler_label': a.compiler_label,
              'clang_version': subprocess.check_output([str(a.clang.resolve(strict=True)), '--version'], text=True).splitlines()[0] if a.clang else None,
              'platform': platform.platform(), 'cpu_affinity': sorted(os.sched_getaffinity(0)),
              'input_sha256': hashlib.sha256(expected_data).hexdigest(), 'expected': expected.strip(),
              'runs': a.runs, 'warmups': a.warmups, 'measurements': {}}
    with tempfile.TemporaryDirectory(prefix='train-file-io-') as td:
        tmp = Path(td)
        (tmp / 'file-read-fixture.bin').write_bytes(expected_data)
        for backend in ('native', 'clang') if a.clang else ('native',):
            binaries = {}
            for name, io in variants.items():
                exe = tmp / f'{name}-{backend}'
                source = tmp / f'{name}-{backend}.train'
                code = (ROOT / 'benches/incremental/file_read.train').read_text()
                if name == 'baseline':
                    code = code.replace('loco_file_next_buffered(limit: u64)', 'loco_file_next()')
                    code = code.replace('loco_file_next_buffered(remaining)', 'loco_file_next()')
                source.write_text(code)
                argv = [str(train), str(source),
                        '--rt', str(rt), '--backend', backend, '-o', str(exe), '--link', str(io)]
                if backend == 'clang':
                    argv.extend(['--clang', str(a.clang.resolve(strict=True))])
                subprocess.run(argv, check=True)
                binaries[name] = exe
            samples = {name: [] for name in variants}
            for trial in range(a.warmups + a.runs):
                order = list(variants)
                if trial % 2: order.reverse()
                for name in order:
                    start = time.perf_counter_ns()
                    result = subprocess.run([str(binaries[name])], cwd=tmp, text=True,
                                            capture_output=True, check=True)
                    elapsed = (time.perf_counter_ns() - start) / 1e6
                    if result.stdout != expected:
                        raise RuntimeError(f'checksum differs: {name}/{backend}: {result.stdout!r}')
                    if trial >= a.warmups: samples[name].append(elapsed)
                    print(f'{backend} {name} {trial+1}: {elapsed:.2f} ms', flush=True)
            report['measurements'][backend] = {
                n: {'source_sha256': dig(variants[n]), 'binary_sha256': dig(binaries[n]),
                    'samples_ms': xs, 'median_ms': statistics.median(xs),
                    'p95_ms': sorted(xs)[math.ceil(.95*len(xs))-1]} for n,xs in samples.items()}
    a.report.parent.mkdir(parents=True, exist_ok=True)
    a.report.write_text(json.dumps(report, indent=2)+'\n')

if __name__ == '__main__':
    main()
