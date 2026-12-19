"""Linux bootstrap driver. Only the seed step needs the Rust Train compiler."""
import argparse
import hashlib
import os
from pathlib import Path
import subprocess
import tempfile

HERE = Path(__file__).resolve().parent
SOURCE = HERE / "compiler.train"
RUNTIME = HERE / "rt.h"


def compile_c(compiler, source, work, module=None):
    env = os.environ.copy()
    env.pop("TRAIN_BOOT_MODULE", None)
    if module:
        env["TRAIN_BOOT_MODULE"] = str(module.resolve(strict=True))
    with source.open("rb") as src:
        generated = subprocess.run([compiler], stdin=src, stdout=subprocess.PIPE,
                                   env=env, check=True).stdout
    # Identical basenames keep the ELF source-file symbol stable.
    (work / "generated.c").write_bytes(generated)
    binary = work / "program"
    subprocess.run(["cc", "-std=c11", "-DGENERATED", "-include", RUNTIME,
                    "generated.c", "-o", binary], cwd=work, check=True)
    return generated, binary.read_bytes()


def install(content, destination, executable=True):
    destination.parent.mkdir(parents=True, exist_ok=True)
    with tempfile.NamedTemporaryFile(dir=destination.parent, delete=False) as f:
        f.write(content)
    stage = Path(f.name)
    try:
        stage.chmod(0o755 if executable else 0o644)
        stage.replace(destination)
    finally:
        stage.unlink(missing_ok=True)


def rebuild(trainc, work):
    obj = work / "runtime.o"
    seed = work / "seed"
    subprocess.run(["cc", "-std=c11", "-x", "c", "-c", RUNTIME, "-o", obj], check=True)
    subprocess.run([trainc, SOURCE, "--release", "--link", obj, "-o", seed], check=True)
    first = compile_c(seed, SOURCE, work)
    successor = work / "successor"
    install(first[1], successor)
    second = compile_c(successor, SOURCE, work)
    if first != second:
        raise RuntimeError("bootstrap C or executable differs")
    for name, data in zip(("C", "ELF"), second):
        print(name, hashlib.sha256(data).hexdigest())
    return second[1]


def main():
    parser = argparse.ArgumentParser()
    mode = parser.add_mutually_exclusive_group(required=True)
    mode.add_argument("--seed", type=Path, help="trainc executable for fixed-point rebuild")
    mode.add_argument("--compiler", type=Path, help="previously bootstrapped compiler")
    parser.add_argument("--module", type=Path)
    parser.add_argument("source", nargs="?", type=Path)
    parser.add_argument("-o", required=True, type=Path)
    args = parser.parse_args()
    if args.seed and (args.source or args.module):
        parser.error("--seed builds the compiler only")
    if args.compiler and not args.source:
        parser.error("--compiler requires a source file")
    for path in (args.seed, args.compiler, args.source, args.module, SOURCE, RUNTIME):
        if path and path.resolve() == args.o.resolve():
            parser.error("output must be separate from inputs")
    with tempfile.TemporaryDirectory() as tmp:
        work = Path(tmp)
        if args.seed:
            result = rebuild(args.seed.resolve(), work)
        else:
            _, result = compile_c(args.compiler.resolve(), args.source, work, args.module)
        install(result, args.o)


if __name__ == "__main__":
    try:
        main()
    except subprocess.CalledProcessError as error:
        raise SystemExit(error.returncode) from None
