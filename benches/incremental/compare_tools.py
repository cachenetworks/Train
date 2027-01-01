#!/usr/bin/env python3
"""Paired, rotated project-tool latency measurements for two installed builds."""
import argparse
import json
import math
import os
from pathlib import Path
import platform
import statistics
import subprocess
import tempfile

from run import COMMANDS, digest, edit, fixture, invoke


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--baseline', type=Path, required=True)
    parser.add_argument('--candidate', type=Path, required=True)
    parser.add_argument('--backend', choices=('native', 'clang'), default='native')
    parser.add_argument('--flag', action='append', default=[], help='Same additional CLI flag for every tool and variant, e.g. --flag=--release')
    parser.add_argument('--modules', type=int, default=48)
    parser.add_argument('--functions', type=int, default=12)
    parser.add_argument('--runs', type=int, default=5)
    parser.add_argument('--warmups', type=int, default=1)
    parser.add_argument('--command', choices=tuple(COMMANDS), action='append')
    parser.add_argument('--scenario', choices=('no-op', 'private-body'), action='append')
    parser.add_argument('--report', type=Path, required=True)
    a = parser.parse_args()
    if not (2 <= a.modules <= 128 and 4 <= a.functions <= 100 and 1 <= a.runs <= 100 and 0 <= a.warmups <= 20):
        parser.error('invalid fixture/runs bounds')
    tools = {name: path.resolve(strict=True) for name, path in [('baseline', a.baseline), ('candidate', a.candidate)]}
    if digest(tools['baseline']) == digest(tools['candidate']):
        parser.error('tools must be distinct executables')
    variants = [(name, enabled) for name in tools for enabled in (False, True)]
    scenarios = tuple(a.scenario or ('no-op', 'private-body'))
    commands = tuple(a.command or COMMANDS)
    results = {f'{n}-{int(e)}': {c: {s: [] for s in scenarios} for c in commands} for n, e in variants}
    with tempfile.TemporaryDirectory(prefix='train-paired-tools-') as td:
        base = Path(td)
        for trial in range(a.runs + a.warmups):
            for command in commands:
                for scenario in scenarios:
                    order = variants[trial % len(variants):] + variants[:trial % len(variants)]
                    for name, enabled in order:
                        label = f'{name}-{int(enabled)}'
                        root = base / f'{trial}-{command}-{scenario}-{label}'
                        env = dict(os.environ, TRAIN_HOME=str(root / 'home'))
                        total = fixture(root, a.modules, a.functions)
                        flags = [*a.flag, '--incremental' if enabled else '--no-incremental']
                        invoke(tools[name], command, root, env, a.backend, flags, total)
                        total = edit(root, scenario, a.modules, total)
                        elapsed = invoke(tools[name], command, root, env, a.backend, flags, total)
                        if trial >= a.warmups:
                            results[label][command][scenario].append(elapsed)
                        print(f'{trial+1}/{a.runs+a.warmups} {label:12} {command:5} {scenario:14} {elapsed:.2f} ms', flush=True)
    def stats(xs):
        return {'samples_ms': xs, 'median_ms': statistics.median(xs), 'p95_ms': sorted(xs)[math.ceil(.95*len(xs))-1]}
    report = {'schema': 1, 'tools': {k: {'sha256': digest(v), 'version': subprocess.check_output([str(v), '--version'], text=True).strip()} for k,v in tools.items()},
              'platform': platform.platform(), 'cpu_affinity': sorted(os.sched_getaffinity(0)) if hasattr(os,'sched_getaffinity') else None,
              'backend': a.backend, 'additional_flags': a.flag, 'modules': a.modules, 'functions_per_module': a.functions, 'runs': a.runs, 'warmups': a.warmups,
              'measurements': {label: {command: {scenario: stats(xs) for scenario,xs in ss.items()} for command,ss in cs.items()} for label,cs in results.items()}}
    a.report.parent.mkdir(parents=True, exist_ok=True)
    a.report.write_text(json.dumps(report, indent=2) + '\n')


if __name__ == '__main__':
    main()
