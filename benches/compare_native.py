#!/usr/bin/env python3
"""Paired benchmark of two Train native compiler binaries on identical sources.

Run on an otherwise quiet pinned Linux x86-64 core. Uses the same fixtures,
independent expected outputs, rotated ordering and optional cycle accounting
as run.py; does not prescribe a release threshold or hide any losses.
"""
import argparse
import hashlib
import json
import os
from pathlib import Path
import platform
import statistics
import subprocess
import tempfile

import run as benchmark


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--baseline', required=True, type=Path)
    parser.add_argument('--candidate', required=True, type=Path)
    parser.add_argument('--baseline-commit', required=True)
    parser.add_argument('--report', required=True, type=Path)
    parser.add_argument('--runs', type=int, default=10)
    parser.add_argument('--warmups', type=int, default=2)
    args = parser.parse_args()
    if not 1 <= args.runs <= 100 or not 0 <= args.warmups <= 20:
        parser.error('invalid runs or warmups')
    if platform.system() != 'Linux' or platform.machine() != 'x86_64':
        parser.error('the native backend targets Linux x86-64')
    root = Path(__file__).resolve().parent.parent
    compilers = {'baseline': args.baseline.resolve(strict=True),
                 'candidate': args.candidate.resolve(strict=True)}
    flags = ['--backend', 'native']
    report = {
        'schema': 1,
        'source_commit': subprocess.check_output(['git', '-C', str(root),
                                                  'rev-parse', 'HEAD'], text=True).strip(),
        'baseline_commit': args.baseline_commit,
        'cpu_affinity': sorted(os.sched_getaffinity(0)),
        'cpu_model': next(line.split(':', 1)[1].strip()
                          for line in Path('/proc/cpuinfo').read_text().splitlines()
                          if line.startswith('model name')),
        'platform': platform.platform(), 'runs': args.runs, 'warmups': args.warmups,
        'compilers': {}, 'workloads': {},
    }
    for label, exe in compilers.items():
        report['compilers'][label] = {
            'sha256': hashlib.sha256(exe.read_bytes()).hexdigest(),
            'version': subprocess.check_output([exe.with_name('train'), 'version'],
                                               text=True).strip(),
            'flags': flags,
        }
    with tempfile.TemporaryDirectory(prefix='train-native-paired-') as tmp:
        for name, expected in benchmark.EXPECTED.items():
            source = root / 'benches' / f'{name}.train'
            builds = []
            for label, exe in compilers.items():
                output = str(Path(tmp) / f'{name}-{label}')
                cmd = [str(exe), str(source), '-o', output, *flags]
                compile_seconds = statistics.median(benchmark.timed(cmd)[0] for _ in range(3))
                builds.append((label, output, compile_seconds))
            data = {}
            rows = list(benchmark.bench_group(builds, args.runs, expected, args.warmups, data))
            if not all(row[-1] for row in rows):
                raise RuntimeError(f'{name}: checksum mismatch')
            report['workloads'][name] = {
                'source_sha256': hashlib.sha256(source.read_bytes()).hexdigest(),
                'expected': expected, 'executables': data,
            }
            print(name, f'{rows[0][3] / rows[1][3]:.3f}x', flush=True)
    args.report.parent.mkdir(parents=True, exist_ok=True)
    args.report.write_text(json.dumps(report, indent=2) + '\n')


if __name__ == '__main__':
    main()
