#!/usr/bin/env python3
"""Deterministic edit/check/test/build fixture. Never reuses test outcomes."""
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

COMMANDS = ('check', 'test', 'build')
SCENARIOS = ('clean', 'no-op', 'private-body', 'public-signature', 'transitive-body', 'manifest', 'toolchain')


def digest(path):
    return hashlib.sha256(Path(path).read_bytes()).hexdigest()


def fixture(root, modules=48, functions=12):
    (root / 'src').mkdir(parents=True)
    (root / 'tests').mkdir()
    (root / 'manifest.freight').write_text('freight {\n    name: "latency-fixture",\n    version: "0.1.0",\n    edition: "2026",\n    dependencies {}\n}\n')
    total = 0
    for i in range(modules):
        prev = f'm{i-1:03d}'
        total += i+1
        code = f'carriage m{i:03d};\n' + (f'board {prev};\n' if i else '')
        code += f'fn local(x: i64) -> i64 {{ x + {i+1} }}\n'
        code += f'pub fn value() -> i64 {{ local({prev}.value()) }}\n' if i else 'pub fn value() -> i64 { local(0) }\n'
        code += ''.join(f'pub fn helper{j}(x: i64) -> i64 {{ x + {i+j} }}\n' for j in range(1, functions-1))
        (root / f'src/m{i:03d}.carriage').write_text(code)
    last = f'm{modules-1:03d}'
    (root / 'src/main.train').write_text(f'board {last};\ndepart {{ say({last}.value()); }}\n')
    (root / 'tests/chain.ticket').write_text(f'board {last};\ndepart {{ assert({last}.value() > 0); assert({last}.helper1(7) == {modules+7}); }}\n')
    return total


def replace(path, before, after):
    text = path.read_text()
    if text.count(before) != 1:
        raise RuntimeError(f'fixture edit is not unique: {path}: {before}')
    path.write_text(text.replace(before, after))


def edit(root, scenario, modules, total):
    last = root / f'src/m{modules-1:03d}.carriage'
    if scenario == 'private-body':
        replace(last, f'fn local(x: i64) -> i64 {{ x + {modules} }}', f'fn local(x: i64) -> i64 {{ {modules} + x }}')
    elif scenario == 'public-signature':
        # An unused public function changes type without changing output.
        replace(last, f'pub fn helper2(x: i64) -> i64 {{ x + {modules+1} }}',
                f'pub fn helper2(x: u64) -> u64 {{ x + {modules+1} }}')
    elif scenario == 'transitive-body':
        replace(root / 'src/m000.carriage', 'fn local(x: i64) -> i64 { x + 1 }', 'fn local(x: i64) -> i64 { x + 2 }')
        total += 1
    elif scenario == 'manifest':
        replace(root / 'manifest.freight', 'version: "0.1.0"', 'version: "0.1.1"')
    return total


def run_checked(argv, cwd, env, *, timeout=180):
    start = time.perf_counter_ns()
    p = subprocess.run(argv, cwd=cwd, env=env, capture_output=True, text=True, timeout=timeout)
    elapsed = (time.perf_counter_ns() - start) / 1e6
    if p.returncode:
        raise RuntimeError(f'{argv} failed ({p.returncode}):\n{p.stdout}{p.stderr}')
    return elapsed, p.stdout + p.stderr


def invoke(tool, command, root, env, backend, flags, total):
    argv = [str(tool), command, '--backend', backend, *flags]
    elapsed, out = run_checked(argv, root, env)
    if command == 'test' and '1 passed, 0 failed' not in out:
        raise RuntimeError(f'ticket result not verified: {out}')
    if command == 'build':
        profile = 'release' if '--release' in flags else 'debug'
        exe = root / 'build' / profile / ('latency-fixture.exe' if os.name == 'nt' else 'latency-fixture')
        _, printed = run_checked([str(exe)], root, env)
        if printed.strip() != str(total):
            raise RuntimeError(f'expected {total}, got {printed!r}')
    return elapsed


def measure(tool, alternate, backend, flags, modules, functions, runs, warmups):
    data = {command: {scenario: [] for scenario in SCENARIOS if alternate or scenario != 'toolchain'} for command in COMMANDS}
    with tempfile.TemporaryDirectory(prefix='train-latency-') as td:
        base = Path(td)
        env = dict(os.environ, TRAIN_HOME=str(base/'home'))
        for n in range(warmups + runs):
            for command in COMMANDS:
                for scenario in data[command]:
                    root = base / f'{n}-{command}-{scenario}'
                    total = fixture(root, modules, functions)
                    if scenario != 'clean':
                        invoke(tool, command, root, env, backend, flags, total)
                        total = edit(root, scenario, modules, total)
                    active = alternate if scenario == 'toolchain' else tool
                    elapsed = invoke(active, command, root, env, backend, flags, total)
                    if n >= warmups:
                        data[command][scenario].append(elapsed)
                    print(f'{n+1}/{warmups+runs} {command:5} {scenario:16} {elapsed:.2f} ms', flush=True)
    return {c: {s: {'samples_ms': v, 'median_ms': statistics.median(v), 'p95_ms': sorted(v)[math.ceil(.95*len(v))-1]} for s,v in ss.items()} for c,ss in data.items()}


def main():
    p=argparse.ArgumentParser(description=__doc__)
    p.add_argument('--train', required=True, type=Path)
    p.add_argument('--alternate-train', type=Path)
    p.add_argument('--backend', choices=('native','clang'), default='native')
    p.add_argument('--flag', action='append', default=[], help='extra CLI flag (use --flag=--incremental)')
    p.add_argument('--modules',type=int,default=48)
    p.add_argument('--functions',type=int,default=12)
    p.add_argument('--runs',type=int,default=3)
    p.add_argument('--warmups',type=int,default=1)
    p.add_argument('--report',required=True,type=Path)
    args=p.parse_args()
    if not (2 <= args.modules <= 128 and 4 <= args.functions <= 100 and 1 <= args.runs <= 100 and 0 <= args.warmups <= 20):
        p.error('invalid fixture/runs bounds')
    tool=args.train.resolve(strict=True); alt=args.alternate_train.resolve(strict=True) if args.alternate_train else None
    if alt and digest(tool)==digest(alt): p.error('alternate toolchain must be a distinct executable')
    records=measure(tool,alt,args.backend,args.flag,args.modules,args.functions,args.runs,args.warmups)
    version = lambda path: subprocess.run([str(path), '--version'], capture_output=True, text=True, check=True).stdout.strip()
    cpu = platform.processor()
    if Path('/proc/cpuinfo').exists():
        cpu = next((line.split(':',1)[1].strip() for line in Path('/proc/cpuinfo').read_text().splitlines() if line.startswith('model name')), cpu)
    report={'schema':1,'compiler_version':version(tool),'alternate_version':version(alt) if alt else None,'cpu_model':cpu,'compiler_sha256':digest(tool),'alternate_sha256':digest(alt) if alt else None,'backend':args.backend,'flags':args.flag,'platform':platform.platform(),'machine':platform.machine(),'cpu_affinity':sorted(os.sched_getaffinity(0)) if hasattr(os,'sched_getaffinity') else None,'modules':args.modules,'functions_per_module':args.functions,'runs':args.runs,'warmups':args.warmups,'skipped':[] if alt else ['toolchain (no alternate executable supplied)'],'measurements':records}
    args.report.parent.mkdir(parents=True,exist_ok=True)
    args.report.write_text(json.dumps(report,indent=2)+'\n')


if __name__=='__main__':
    main()
