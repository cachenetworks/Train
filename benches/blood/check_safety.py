#!/usr/bin/env python3
"""Check the specific Blood 0.0.28 release-profile arithmetic/bounds traps."""
import argparse
import os
from pathlib import Path
import shutil
import subprocess
import tempfile

ROOT=Path(__file__).resolve().parent
VERSION='blood 0.0.28 (#de7e0ab5, store vintage #b6a0044a)'

def main():
    p=argparse.ArgumentParser(description=__doc__);p.add_argument('blood',type=Path);p.add_argument('--clang',default=os.getenv('TRAIN_CLANG','clang'));a=p.parse_args()
    blood=a.blood.resolve(strict=True);clang=shutil.which(a.clang)
    if not clang:p.error('clang required')
    assert subprocess.check_output([blood,'--version'],text=True).strip()==VERSION
    env=dict(os.environ,BLOOD_CPU='generic',BLOOD_JOBS='1',BLOOD_OBJ_CACHE='0',BLOOD_CC=clang)
    for name,expected in [('overflow','integer_overflow'),('bounds','bounds_check')]:
        with tempfile.TemporaryDirectory(prefix='blood-safety-') as temp:
            root=Path(temp);shutil.copyfile(ROOT/'package.blood',root/'package.blood');shutil.copyfile(ROOT/'safety'/f'{name}.blood',root/'main.blood')
            out=root/'probe';subprocess.run([blood,'build','main.blood','--release','--opt','2','--lto','off','--offline','-o',out],cwd=root,env=env,capture_output=True,text=True,check=True,timeout=120)
            got=subprocess.run([out],cwd=root,env=env,capture_output=True,text=True,timeout=30)
            assert got.returncode==101 and expected in got.stderr,(got.returncode,got.stdout,got.stderr)
            print(f'{name}: release profile trapped with exit 101 ({expected})')
if __name__=='__main__': main()
