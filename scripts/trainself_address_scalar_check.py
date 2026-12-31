#!/usr/bin/env python3
"""Exercise handwritten scalar LLVM IR through the native and clang backends."""
import argparse
import os
from pathlib import Path
import subprocess
import tempfile

ROOT = Path(__file__).resolve().parent.parent


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("trainself", type=Path)
    parser.add_argument("--backend", choices=("native", "clang", "both"), default="both")
    args = parser.parse_args()
    compiler = args.trainself.resolve()
    backends = ("native", "clang") if args.backend == "both" else (args.backend,)
    for backend in backends:
        with tempfile.TemporaryDirectory(prefix="train-address-scalar-") as tmp:
            exe = Path(tmp) / "fixture"
            subprocess.run([
                str(compiler), str(ROOT / "tests/native/address_scalar.train"),
                "--backend", backend, "--core", str(ROOT / "core"),
                "--railway", str(ROOT / "railway"), "--link",
                str(ROOT / "tests/native/address_scalar.ll"), "-o", str(exe),
            ], check=True)
            got = subprocess.run([str(exe)], check=True, capture_output=True, text=True,
                                 env={**os.environ, "TRAIN_STATS": "1"})
            assert got.stdout == "native address and scalar ok\n", got.stdout
            assert "live strings=0 vecs=0 boxes=0" in got.stderr, got.stderr
            if backend == "native":
                # Native x86-64: a scale-one GEP should not grow the hot
                # byte-array loop by replacing a three-byte ADD with LEA.
                # The linked fixture ensures variable strides 1/2/4/8.
                # Check the complete instruction text in this one function,
                # not the runtime or arbitrary bytes elsewhere in the ELF.
                asm = subprocess.run(
                    ["objdump", "-d", "--disassemble=address_scalar", str(exe)],
                    check=True, capture_output=True, text=True).stdout
                encodings = {line.split("\t")[1].strip() for line in asm.splitlines()
                             if len(line.split("\t")) >= 3}
                assert "48 01 c8" in encodings, "missing compact scale-one ADD"
                assert "48 8d 04 08" not in encodings, "scale-one LEA grew the fixture"
                for encoding in ("48 8d 04 48", "48 8d 04 88", "48 8d 04 c8"):
                    assert encoding in encodings, f"missing scaled LEA {encoding}"
                print("native: compact unscaled ADD and scales 2/4/8 LEA verified")
            print(f"{backend}: address/scalar fixture passed with clean ownership counts")


if __name__ == "__main__":
    main()
