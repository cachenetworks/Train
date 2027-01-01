#!/usr/bin/env python3
"""Prove contextual syntax variants retain Train's output and safety rules.

Usage (Linux x86-64): python scripts/train_syntax_equivalence_check.py /path/to/trainself
Each style is compiled from the same path for both backends, so output and
IR can be compared without source-filename differences. The expected answer
is independently computed in Python. No performance claim from wall time.
"""
import argparse
import hashlib
import os
from pathlib import Path
import subprocess
import tempfile

STYLES = {
    "Train/Rust": ("fn square(x: i64) -> i64", "let mut total: i64 = 0;", "let limit: i64 = 50;"),
    "C-family": ("i64 square(i64 x)", "i64 total = 0;", "const limit: i64 = 50;"),
    "JavaScript-inspired": ("function square(x: i64) -> i64", "var total: i64 = 0;", "const limit: i64 = 50;"),
    "Python-inspired": ("def square(x: i64) -> i64", "let mut total: i64 = 0;", "let limit: i64 = 50;"),
    "Go-inspired": ("func square(x: i64) -> i64", "var total: i64 = 0;", "const limit: i64 = 50;"),
}


def invoke(cmd, **kwargs):
    return subprocess.run([str(x) for x in cmd], capture_output=True, text=True, timeout=60, **kwargs)


def require_success(result):
    if result.returncode != 0:
        raise RuntimeError(result.stdout + result.stderr)


def env():
    return {**os.environ, "TRAIN_STATS": "1"}


def run(compiler):
    expected = str(sum(n * n for n in range(1, 51))) + "\n"
    ir_digests = {}
    with tempfile.TemporaryDirectory(prefix="train-syntax-") as temporary:
        root = Path(temporary)
        source, executable, ir = root / "main.train", root / "program", root / "program.ll"
        for style, (signature, mutable, immutable) in STYLES.items():
            source.write_text(f"""{signature} {{ return x * x; }}
depart {{
  {mutable}
  {immutable}
  for n in 1..=limit {{ total += square(n); }}
  say(total);
}}
""", encoding="utf-8")
            result = invoke([compiler, source, "--emit-ir", "-o", ir])
            require_success(result)
            ir_digests[style] = hashlib.sha256(ir.read_bytes()).hexdigest()
            for backend in ("native", "clang"):
                require_success(invoke([compiler, source, "--backend", backend, "-o", executable]))
                result = invoke([executable], env=env())
                require_success(result)
                if result.stdout != expected or "train-stats: live strings=0 vecs=0 boxes=0" not in result.stderr:
                    raise RuntimeError(f"{style}, {backend}: {result.stdout!r} / {result.stderr!r}")
                print(f"{style} / {backend}: {result.stdout.strip()} (no live allocations)")
        # Invalid writes through each immutable spelling remain rejected.
        for prefix in ("let", "const"):
            source.write_text(f"depart {{ {prefix} x: i64 = 1; x += 1; }}\n", encoding="utf-8")
            result = invoke([compiler, "--check", source])
            if result.returncode == 0 or "T0022" not in result.stderr + result.stdout:
                raise RuntimeError(f"immutable {prefix} wasn't rejected: {result.stdout} {result.stderr}")
            print(f"{prefix} immutable assignment: rejected T0022")
        for signature in ("fn add(x: u8) -> u8", "u8 add(u8 x)", "function add(x: u8) -> u8", "def add(x: u8) -> u8", "func add(x: u8) -> u8"):
            source.write_text(f"{signature} {{ return x + 1; }}\ndepart {{ say(add(255)); }}\n", encoding="utf-8")
            for backend in ("native", "clang"):
                require_success(invoke([compiler, source, "--backend", backend, "-o", executable]))
                result = invoke([executable])
                if result.returncode != 101 or "attempt to add with overflow" not in result.stderr + result.stdout:
                    raise RuntimeError(f"{signature}, {backend}: overflow wasn't trapped")
                print(f"{signature} / {backend}: overflow trapped")
    if len(set(ir_digests.values())) != 1:
        raise RuntimeError(f"styles generated divergent LLVM IR: {ir_digests}")
    print("LLVM IR identical across styles: True")
    for style, digest in ir_digests.items():
        print(f"{style}: {digest}")


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("trainself", type=Path)
    run(parser.parse_args().trainself.resolve())
