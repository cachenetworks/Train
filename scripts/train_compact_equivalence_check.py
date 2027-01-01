#!/usr/bin/env python3
"""Compare compact Result propagation and canonical Train on both backends."""
import argparse
import hashlib
from pathlib import Path
import subprocess
import tempfile
import os

CANONICAL = '''fn divide(a: f32, b: f32) -> Result<f32, str> {
    if b == 0.0 { return Result.Err("zero divisor"); }
    Result.Ok(a / b)
}
fn run(denom: f32) -> Result<f32, str> {
    let mut first = divide(18.0, 3.0)?;
    let mut second = divide(first, denom)?;
    Result.Ok(first + second)
}
depart {
    match run(2.0) { Ok(value) => say(value), Err(e) => say(e) }
    match run(0.0) { Ok(value) => say(value), Err(e) => say(e) }
}
'''
COMPACT = '''divide :: proc(a, b: f32) -> Result<f32, str> {
    if b == 0.0 { return Result.Err("zero divisor"); }
    Result.Ok(a / b)
}
run :: proc(denom: f32) -> Result<f32, str> {
    first := divide(18.0, 3.0) or_return;
    second := divide(first, denom) or_return;
    Result.Ok(first + second)
}
depart {
    match run(2.0) { Ok(value) => say(value), Err(e) => say(e) }
    match run(0.0) { Ok(value) => say(value), Err(e) => say(e) }
}
'''


def main():
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument('trainself', type=Path)
    compiler = p.parse_args().trainself.resolve(strict=True)
    hashes = {}
    with tempfile.TemporaryDirectory() as work:
        source = Path(work) / 'main.train'
        ir = Path(work) / 'main.ll'
        exe = Path(work) / 'main'
        for name, program in [('canonical', CANONICAL), ('compact', COMPACT)]:
            source.write_text(program)
            subprocess.run([compiler, source, '--emit-ir', '-o', ir], check=True, timeout=60, capture_output=True)
            hashes[name] = hashlib.sha256(ir.read_bytes()).hexdigest()
            for backend in ('native', 'clang'):
                subprocess.run([compiler, source, '--backend', backend, '-o', exe], check=True, timeout=60, capture_output=True)
                run = subprocess.run([exe], check=True, timeout=60, capture_output=True, text=True,
                                     env={**os.environ, 'TRAIN_STATS': '1'})
                assert run.stdout == '9\nzero divisor\n', (name, backend, run.stdout)
                assert 'live strings=0 vecs=0 boxes=0' in run.stderr, run.stderr
                print(f'{name} / {backend}: checked result 9, original error returned, zero live allocations')
    if len(set(hashes.values())) != 1:
        raise RuntimeError(f'nonidentical LLVM IR: {hashes}')
    print('identical LLVM IR SHA256:', hashes['canonical'])


if __name__ == '__main__':
    main()
