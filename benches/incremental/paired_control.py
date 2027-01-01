#!/usr/bin/env python3
"""Paired A/A/B latency of two project tools, with the baseline as its own control.

Every trial runs the baseline, a byte-identical copy of it and the candidate
in an order that rotates and reverses, so each takes every position equally
often. The difference between the two baselines is the noise of the machine: a
candidate difference inside that interval is not evidence of a change.
"""
import argparse
import json
import os
from pathlib import Path
import platform
import random
import resource
import shutil
import statistics
import subprocess
import tempfile
import time

from run import digest, edit, fixture

LABELS = ('baseline', 'control', 'candidate')


def timed(argv, cwd, env):
    before = resource.getrusage(resource.RUSAGE_CHILDREN)
    start = time.perf_counter_ns()
    p = subprocess.run(argv, cwd=cwd, env=env, capture_output=True, text=True, timeout=180)
    wall = (time.perf_counter_ns() - start) / 1e6
    after = resource.getrusage(resource.RUSAGE_CHILDREN)
    if p.returncode or '1 passed, 0 failed' not in p.stdout + p.stderr:
        raise RuntimeError(f'{argv} failed ({p.returncode}):\n{p.stdout}{p.stderr}')
    return {'wall': wall, 'cpu': (after.ru_utime + after.ru_stime - before.ru_utime - before.ru_stime) * 1e3}


def compare(base, other):
    """Median paired difference in percent, with a 95% bootstrap interval."""
    diffs = [(b - a) / a * 100 for a, b in zip(base, other)]
    rng = random.Random(0)
    boot = sorted(statistics.median(rng.choices(diffs, k=len(diffs))) for _ in range(4000))
    return {'median_percent': statistics.median(diffs), 'ci95_percent': [boot[100], boot[3899]]}


def main():
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument('--baseline', type=Path, required=True, help='install directory')
    p.add_argument('--candidate', type=Path, required=True, help='install directory')
    p.add_argument('--backend', choices=('native', 'clang'), default='native')
    p.add_argument('--modules', type=int, default=8)
    p.add_argument('--functions', type=int, default=24)
    p.add_argument('--runs', type=int, default=36)
    p.add_argument('--report', type=Path, required=True)
    a = p.parse_args()
    if not (2 <= a.modules <= 128 and 4 <= a.functions <= 100 and 6 <= a.runs <= 600 and a.runs % 6 == 0):
        p.error('invalid bounds; --runs must be a multiple of 6 to balance the order')
    result = {}
    with tempfile.TemporaryDirectory(prefix='train-paired-control-') as td:
        base = Path(td)
        # Equally long paths, so that no label differs in its arguments.
        tools = {}
        for label, source in zip(LABELS, (a.baseline, a.baseline, a.candidate)):
            home = base / f'tool-{LABELS.index(label)}'
            shutil.copytree(source, home)
            tools[label] = home / 'train'
        hashes = {k: digest(v) for k, v in tools.items()}
        if hashes['baseline'] != hashes['control'] or hashes['baseline'] == hashes['candidate']:
            p.error('the candidate must differ from the baseline')
        for mode in ('--incremental', '--no-incremental'):
            samples = {k: {'wall': [], 'cpu': []} for k in LABELS}
            for trial in range(-3, a.runs):
                order = LABELS[trial % 3:] + LABELS[:trial % 3]
                if trial // 3 % 2:
                    order = order[::-1]
                for label in order:
                    root = base / 'work'
                    env = dict(os.environ, TRAIN_HOME=str(root / 'home'))
                    total = fixture(root, a.modules, a.functions)
                    argv = [str(tools[label]), 'test', '--backend', a.backend, '--release', mode]
                    timed(argv, root, env)
                    edit(root, 'private-body', a.modules, total)
                    got = timed(argv, root, env)
                    shutil.rmtree(root)
                    if trial >= 0:
                        for k, v in got.items():
                            samples[label][k].append(v)
            result[mode] = {m: {'control': compare(samples['baseline'][m], samples['control'][m]),
                                'candidate': compare(samples['baseline'][m], samples['candidate'][m])} for m in ('wall', 'cpu')}
            result[mode]['samples_ms'] = samples
            for m in ('wall', 'cpu'):
                med = statistics.median(samples['baseline'][m])
                for who in ('control', 'candidate'):
                    c = result[mode][m][who]
                    print(f"{mode:16} {m:4} baseline {med:7.1f} ms  {who:9} {c['median_percent']:+6.2f}%  95% [{c['ci95_percent'][0]:+.2f}, {c['ci95_percent'][1]:+.2f}]", flush=True)
    cpuinfo = Path('/proc/cpuinfo')
    model = next((l.split(':', 1)[1].strip() for l in cpuinfo.read_text().splitlines() if l.startswith('model name')), '') if cpuinfo.exists() else platform.processor()
    a.report.write_text(json.dumps({'schema': 1, 'cpu': model, 'platform': platform.platform(), 'affinity': sorted(os.sched_getaffinity(0)),
                                    'backend': a.backend, 'modules': a.modules, 'functions': a.functions, 'runs': a.runs, 'sha256': hashes, 'result': result}, indent=1) + '\n')


if __name__ == '__main__':
    main()
