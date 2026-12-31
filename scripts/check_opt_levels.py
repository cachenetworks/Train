#!/usr/bin/env python3
"""Check typed clang optimization levels preserve outputs and checked traps."""
import argparse
import os
from pathlib import Path
import subprocess
import tempfile

ROOT = Path(__file__).resolve().parents[1]
SUFFIX = '.exe' if os.name == 'nt' else ''


def run(argv, cwd, env, expected=0, contains=None):
    p = subprocess.run([str(a) for a in argv], cwd=cwd, env=env, capture_output=True, text=True, timeout=120)
    if p.returncode != expected or (contains is not None and contains not in p.stdout+p.stderr):
        raise AssertionError(f'{argv}: got {p.returncode}, expected {expected}, {contains!r}\n{p.stdout}{p.stderr}')
    return p


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('trainself', type=Path)
    parser.add_argument('train', type=Path)
    args = parser.parse_args()
    compiler = args.trainself.resolve(strict=True)
    train = args.train.resolve(strict=True)
    with tempfile.TemporaryDirectory(prefix='train-opt-levels-') as td:
        root = Path(td)
        env = dict(os.environ, TRAIN_HOME=str(root/'home'))
        fib = ROOT/'benches/fib.train'
        for level in range(4):
            exe = root/f'fib{level}{SUFFIX}'
            run([compiler, fib, '--opt-level', level, '-o', exe], root, env)
            assert run([exe], root, env).stdout.strip() == 'fib(35) = 9227465'
            for name, panic in [('add_overflow','attempt to add with overflow'), ('live_index','index out of bounds'), ('string_byte_bounds','byte index out of bounds')]:
                bad = root/f'{name}-{level}{SUFFIX}'
                run([compiler, ROOT/f'tests/run-fail/{name}.train', '--opt-level', level, '-o', bad], root, env)
                run([bad], root, env, 101, panic)
        run([compiler,fib,'--opt-level','4'],root,env,1,'--opt-level')
        run([compiler,fib,'--opt-level','3','--link','-O1'],root,env,1,'cannot be combined')
        run([compiler,fib,'--opt-level','3','--backend','native'],root,env,1,'requires `--backend clang`')
        run([train,'new','profile-smoke'],root,env)
        project=root/'profile-smoke'
        for level in (2,3):
            run([train,'build','--opt-level',level,'--backend','clang'],project,env)
            exe=project/'build'/'release'/f'profile-smoke{SUFFIX}'
            assert run([exe],project,env).stdout.strip() == 'Hello from Train!\nThe answer is 42'
            run([train,'test','--opt-level',level,'--backend','clang'],project,env,contains='1 passed, 0 failed')
        run([train,'build','--backend','native','--opt-level','2'],project,env,64,'requires the clang backend')
        run([train,'build','--opt-level','4'],project,env,64,'--opt-level')
    print('typed optimization levels and checked runtime traps passed')

if __name__=='__main__':
    main()
