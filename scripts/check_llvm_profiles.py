#!/usr/bin/env python3
"""Verify native CPU, LTO and real instrument/train/merge/use PGO profiles."""
import argparse
import os
from pathlib import Path
import shutil
import subprocess
import tempfile

ROOT = Path(__file__).resolve().parents[1]
SOURCE = '''unsafe extern "C" fn getchar() -> i32;
depart {
    let mode = unsafe("reads a byte from the test's standard input") { getchar() };
    let value = unsafe("reads another byte") { getchar() };
    if mode == 65 {
        let n = value as u8;
        say(n + 250);
    } else {
        let data: [i64; 3] = [10, 20, 30];
        say(data[value as u64]);
    }
}
'''


def run(argv, root, env, expected=0, contains=None, data=None):
    p = subprocess.run([str(a) for a in argv], cwd=root, env=env, input=data, capture_output=True, text=True, timeout=120)
    if (expected is None and p.returncode == 0) or (expected is not None and p.returncode != expected) or (contains and contains not in p.stdout+p.stderr):
        raise AssertionError(f'{argv}: got {p.returncode}, expected {expected}, {contains!r}\n{p.stdout}{p.stderr}')
    return p


def train_profile(build, exe, name, root, env, profdata):
    raw_dir = root/f"{name} profile $(touch should-not-exist) 'quoted'"
    raw_dir.mkdir()
    first = root/f'{name}-first.profraw'
    merged = root/f'{name}.profdata'
    build(('--pgo-generate', raw_dir))
    assert run([exe], root, env, data='A\x01').stdout.strip() == '251'
    raws = list(raw_dir.glob('*.profraw'))
    assert len(raws) == 1 and not (root/'should-not-exist').exists()
    raw = raws[0]
    shown = run([profdata, 'show', '--all-functions', '--counts', raw], root, env).stdout
    assert 'Instrumentation level: IR' in shown and 'Total functions: 0' not in shown
    shutil.copyfile(raw, first)
    raw.unlink()
    assert run([exe], root, env, data='B\x01').stdout.strip() == '20'
    raws = list(raw_dir.glob('*.profraw'))
    assert len(raws) == 1
    run([profdata, 'merge', first, raws[0], '-o', merged], root, env)
    build(('--pgo-use', merged))
    assert run([exe], root, env, data='A\x01').stdout.strip() == '251'
    assert run([exe], root, env, data='B\x01').stdout.strip() == '20'
    run([exe], root, env, 101, 'attempt to add with overflow', 'A\x10')
    run([exe], root, env, 101, 'index out of bounds', 'B\x05')
    return merged


def main():
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument('trainself', type=Path); p.add_argument('train', type=Path)
    p.add_argument('--profdata', default=os.environ.get('TRAIN_LLVM_PROFDATA','llvm-profdata'))
    a=p.parse_args(); compiler=a.trainself.resolve(strict=True); train=a.train.resolve(strict=True)
    with tempfile.TemporaryDirectory(prefix='train-llvm-profiles-') as td:
        root=Path(td); env=dict(os.environ,TRAIN_HOME=str(root/'home'))
        env.pop('LLVM_PROFILE_FILE',None) # observe the requested instrumentation path
        fiber=ROOT/'benches/fib.train'; exe=root/'fib'
        for flags in [('--cpu','portable'),('--cpu','native'),('--lto','thin'),('--lto','full')]:
            run([compiler,fiber,'--opt-level','2','-o',exe,*flags],root,env)
            assert run([exe],root,env).stdout.strip()=='fib(35) = 9227465'
        src=root/'input.train'; src.write_text(SOURCE); exe=root/'input'
        def direct(flags): run([compiler,src,'--opt-level','3','-o',exe,*flags],root,env)
        merged=train_profile(direct,exe,'direct',root,env,a.profdata)
        corrupt=root/'corrupt.profdata';corrupt.write_text('not profile data')
        run([compiler,src,'--opt-level','3','--pgo-use',corrupt,'-o',exe],root,env,None)
        run([compiler,fiber,'--opt-level','3','--pgo-use',merged,'-o',exe],root,env,None)
        run([compiler,src,'--lto','thin','--pgo-use',merged,'-o',exe],root,env,1,'cannot be combined')
        run([compiler,src,'--opt-level','0','--pgo-use',merged,'-o',exe],root,env,1,'PGO requires optimization')
        run([compiler,src,'--cpu','native','--link','-march=x86-64','-o',exe],root,env,1,'cannot mix with raw')
        run([compiler,src,'--backend','native','--cpu','native','-o',exe],root,env,1,'require the clang backend')
        run([train,'new','profile-smoke'],root,env)
        project=root/'profile-smoke'; (project/'src/main.train').write_text(SOURCE)
        project_exe=project/'build/release/profile-smoke'
        def project_build(flags): run([train,'build','--opt-level','3','--backend','clang',*flags],project,env)
        for flags in [('--cpu','portable'),('--cpu','native'),('--lto','thin'),('--lto','full')]:
            project_build(flags)
            assert run([project_exe],root,env,data='A\x01').stdout.strip()=='251'
        train_profile(project_build,project_exe,'project',root,env,a.profdata)
    print('LLVM CPU, LTO, PGO and dynamic checked traps passed')

if __name__ == '__main__':
    main()
