#!/usr/bin/env python3
"""Verify SHA-256 and the actual running Linux executable fingerprint."""
import argparse
import hashlib
import os
import shutil
from pathlib import Path
import subprocess
import tempfile

ROOT = Path(__file__).resolve().parent.parent
LENGTHS = (0, 1, 55, 56, 63, 64, 65, 119, 120, 127, 128, 129,
           1024, 65535, 65536, 65537)
# Include EOF at an exact read-block boundary, SHA padding boundaries, partial
# blocks, and multiple buffered reads. ELF loaders ignore trailing bytes.
PADDING = (0, 1, 55, 56, 63, 64, 65, 16383, 16384, 16385, 32768, 32769)


def bytes_for(n, factor, start):
    return bytes((i * factor + start) % 256 for i in range(n))


def verify(exe):
    output = subprocess.run([str(exe)], capture_output=True, text=True, check=True,
                            env={**os.environ, 'TRAIN_STATS': '1'})
    expected = [f'{n}: {hashlib.sha256(bytes_for(n, 37, 13)).hexdigest()}' for n in LENGTHS]
    expected.append('image: ' + hashlib.sha256(exe.read_bytes()).hexdigest())
    if output.stdout.splitlines() != expected:
        raise RuntimeError(f'wrong SHA-256 output for {exe}: {output.stdout}')
    if 'live strings=0 vecs=0 boxes=0' not in output.stderr:
        raise RuntimeError(f'nonzero live values: {output.stderr}')


def verify_helpers(inst, tmp, backend):
    src = tmp / f'helpers-{backend}'
    src.mkdir()
    for path in (ROOT / 'selfhost/src').glob('*.carriage'):
        shutil.copy2(path, src / path.name)
    main = src / 'main.train'
    shutil.copy2(ROOT / 'tests/native/cache_helpers.train', main)
    for size in (0, 1, 3, 127, 128, 129, 16383, 16384, 16385, 32768, 32769):
        (src / f'bytes-{size}.bin').write_bytes(bytes_for(size, 37, 11))
    (src / 'directory').mkdir()
    exe = src / 'check'
    argv = [str(inst / 'trainself'), str(main), '--backend', backend,
            '--rt', str(inst / 'rt'), '-o', str(exe)]
    for name in ('fs.ll', 'fs_unix.ll', 'io.ll', 'cli.ll'):
        argv.extend(['--link', str(inst / 'rt' / name)])
    subprocess.run(argv, check=True)
    result = subprocess.run([str(exe)], cwd=src, capture_output=True, text=True, check=True,
                            env={**os.environ, 'TRAIN_STATS': '1'})
    if result.stdout != 'cache helpers passed\n' or 'live strings=0 vecs=0 boxes=0' not in result.stderr:
        raise RuntimeError(f'cache helper parity failed: {result.stdout}{result.stderr}')
    print(f'{backend}: checked cache helpers and table boundaries passed')


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('bin', type=Path, help='installed Linux compiler directory')
    args = parser.parse_args()
    inst = args.bin.resolve()
    with tempfile.TemporaryDirectory(prefix='train-cache-hash-') as tmp:
        for backend in ('native', 'clang'):
            verify_helpers(inst, Path(tmp), backend)
            exe = Path(tmp) / f'hash-{backend}'
            argv = [str(inst / 'trainself'), str(ROOT / 'tests/native/cache_hash.train'),
                    '--backend', backend, '--rt', str(inst / 'rt'), '-o', str(exe)]
            for name in ('fs.ll', 'fs_unix.ll', 'io.ll', 'cli.ll'):
                argv.extend(['--link', str(inst / 'rt' / name)])
            subprocess.run(argv, check=True)
            verify(exe)
            source = exe.read_bytes()
            padded = Path(tmp) / f'padded-{backend}'
            for boundary in PADDING:
                append = (boundary - len(source)) % 16384
                if boundary >= 32768:
                    append += 32768
                padded.write_bytes(source + bytes_for(append, 19, 7))
                padded.chmod(0o700)
                verify(padded)
            print(f'{backend}: independent SHA-256 vectors and {len(PADDING)+1} exact executable fingerprints passed')


if __name__ == '__main__':
    main()
