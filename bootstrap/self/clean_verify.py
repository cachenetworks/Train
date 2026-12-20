"""Verify the historical bootstrap subset without Rust or Cargo."""
import argparse
import hashlib
from pathlib import Path
import shutil
import subprocess
import tempfile

from build import SOURCE, compile_c, install


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("compiler", type=Path, help="stage-zero compiler executable")
    parser.add_argument("--fixture", type=Path, required=True, help="source whose stdout is expected")
    parser.add_argument("--expected", type=Path, required=True)
    parser.add_argument("--module", type=Path, help="optional carriage for the fixture")
    args = parser.parse_args()
    if shutil.which("rustc") or shutil.which("cargo"):
        raise SystemExit("clean verification environment unexpectedly contains Rust/Cargo")
    with tempfile.TemporaryDirectory() as directory:
        work = Path(directory)
        a, b = work / "generation-1", work / "generation-2"
        first = compile_c(args.compiler.resolve(), SOURCE, work)
        install(first[1], a)
        second = compile_c(a, SOURCE, work)
        install(second[1], b)
        if first != second:
            raise SystemExit("successive bootstrap C or ELF generations differ")
        for compiler in (a, b):
            compile_c(str(compiler), args.fixture, work, args.module)
            output = subprocess.run([str(work / "program")], stdout=subprocess.PIPE,
                                    stderr=subprocess.PIPE, check=True).stdout
            if output != args.expected.read_bytes():
                raise SystemExit(f"{compiler.name} fixture output differs: {output!r}")
        print("clean bootstrap fixed point SHA-256:", hashlib.sha256(b.read_bytes()).hexdigest())


if __name__ == "__main__":
    main()
