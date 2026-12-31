#!/usr/bin/env python3
"""Verify local-exec TLS address folding, scalar widths and worker isolation."""
import argparse
import os
from pathlib import Path
import re
import subprocess
import tempfile

ROOT = Path(__file__).resolve().parent.parent
FIXTURE = ROOT / "tests/native/tls_address.train"
IR = ROOT / "tests/native/tls_address.ll"

def main():
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument("trainself", type=Path)
    p.add_argument("--backend", choices=("native", "clang", "both"), default="both")
    p.add_argument("--tool", choices=("memcheck", "helgrind", "drd"))
    args = p.parse_args()
    compiler = args.trainself.resolve(strict=True)
    with tempfile.TemporaryDirectory(prefix="train-tls-address-") as temp:
        for backend in ("native", "clang") if args.backend == "both" else (args.backend,):
            exe = Path(temp) / backend
            subprocess.run([str(compiler), str(FIXTURE), "--backend", backend,
                            "--link", str(IR), "-o", str(exe)], check=True)
            cmd = [str(exe)]
            env = {**os.environ, "TRAIN_STATS": "1"}
            if args.tool:
                flags = ["valgrind", f"--tool={args.tool}", "--error-exitcode=99",
                         f"--suppressions={ROOT / 'scripts/valgrind-glibc.supp'}"]
                if args.tool == "memcheck":
                    flags.extend(("--leak-check=full", "--errors-for-leak-kinds=definite,possible"))
                cmd = flags + cmd
                env["TRAIN_NOCACHE"] = "1"
            r = subprocess.run(cmd, capture_output=True, text=True, check=True, env=env)
            if r.stdout != "TLS address fixture ok\n" or "live strings=0 vecs=0 boxes=0" not in r.stderr:
                raise RuntimeError(f"TLS fixture did not verify: {r.stdout}{r.stderr}")
            if args.tool and "ERROR SUMMARY: 0 errors" not in r.stderr:
                raise RuntimeError(f"detector errors or missing result: {r.stderr}")
            if backend == "native":
                asm = subprocess.check_output(["objdump", "-d", "--disassemble=tls_address_check", str(exe)], text=True)
                direct = [line for line in asm.splitlines() if re.search(r"%fs:0x[fF]{8,}", line)]
                if len(direct) < 8:
                    raise RuntimeError("missing direct FS-relative scalar accesses")
                if "%fs:0x0," not in asm:
                    raise RuntimeError("escaped/dynamic TLS address must still materialize")
            print(f"{backend}: TLS scalar, dynamic pointer, aggregate, worker and shape checks passed")

if __name__ == "__main__":
    main()
