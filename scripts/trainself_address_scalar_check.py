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
            print(f"{backend}: address/scalar fixture passed with clean ownership counts")


if __name__ == "__main__":
    main()
