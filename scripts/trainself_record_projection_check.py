#!/usr/bin/env python3
"""Check actual scalar record projection IR and both executable backends."""
import argparse
import os
import re
from pathlib import Path
import subprocess
import tempfile

ROOT = Path(__file__).resolve().parent.parent
FIXTURE = ROOT / "tests/native/record_projection_shape.train"

def body(ir, name):
    found = re.search(r"^define [^\n]*@" + re.escape(name) + r"\([^\n]*\) \{\n(.*?)^\}", ir, re.M | re.S)
    if not found:
        raise RuntimeError(f"function missing from generated IR: {name}")
    return found.group(1)

def main():
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument("trainself", type=Path)
    args = p.parse_args()
    compiler = args.trainself.resolve(strict=True)
    with tempfile.TemporaryDirectory(prefix="train-record-projection-") as td:
        root = Path(td)
        ir = root / "projection.ll"
        subprocess.run([str(compiler), str(FIXTURE), "--emit-ir", "-o", str(ir)], check=True)
        text = ir.read_text()
        direct = body(text, "fn_project")
        owned = body(text, "fn_project_owned")
        if direct.count("call i64 @rt_vec_get(") != 1:
            raise RuntimeError("plain record projection must retain checked vector lookup")
        if re.search(r"\b(?:load|store) %St\d+", direct):
            raise RuntimeError("plain scalar projection still copies the whole record")
        if not re.search(r"getelementptr %St\d+, ptr %\w+, i32 0, i32 2", direct):
            raise RuntimeError("plain projection did not address the expected field")
        if owned.count("call i64 @rt_vec_get(") != 1 or not re.search(r"\bload %St\d+", owned):
            raise RuntimeError("owning record projection did not retain its existing fallback")
        for backend in ("native", "clang"):
            exe = root / backend
            subprocess.run([str(compiler), str(FIXTURE), "--backend", backend, "-o", str(exe)], check=True)
            r = subprocess.run([str(exe)], capture_output=True, text=True, check=True,
                               env={**os.environ, "TRAIN_STATS": "1"})
            if r.stdout != "record projection shape ok\n" or "live strings=0 vecs=0 boxes=0" not in r.stderr:
                raise RuntimeError(f"projection executable failed: {r.stdout}{r.stderr}")
    print("checked direct scalar projection and ownership fallback: native + clang passed")

if __name__ == "__main__":
    main()
