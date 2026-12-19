"""Compare the independent compiler with the repository's existing fixture contracts."""
import argparse
import json
import os
from pathlib import Path
import re
import subprocess
import tempfile

from build import RUNTIME

ROOT = Path(__file__).resolve().parents[2]


def check(compiler, path, work):
    env = os.environ.copy()
    env.pop("TRAIN_BOOT_MODULE", None)
    modules = list(path.parent.glob("*.carriage"))
    if path.name == "main.train" and len(modules) == 1:
        env["TRAIN_BOOT_MODULE"] = str(modules[0])
    data = path.read_bytes()
    stage = subprocess.run([compiler], input=data, env=env, capture_output=True, timeout=15)
    err = stage.stderr.decode(errors="replace").strip()
    if "compile-fail" in path.parts:
        codes = set(re.findall(r"T\d{4}", data.splitlines()[0].decode()))
        if stage.returncode == 0:
            return "accepted invalid program"
        if stage.returncode != 101:
            return f"compiler exit {stage.returncode}"
        if codes and codes == set(re.findall(r"T\d{4}", err)):
            return "pass"
        return "diagnostics: " + err
    if stage.returncode:
        return "compile: " + err
    exe = work / "fixture"
    cc = subprocess.run(["cc", "-std=c11", "-DGENERATED", "-include", RUNTIME,
                         "-x", "c", "-", "-o", exe], input=stage.stdout,
                        capture_output=True, timeout=30)
    if cc.returncode:
        return "link: " + cc.stderr.decode(errors="replace")[:200]
    result = subprocess.run([exe], cwd=path.parent, stdin=subprocess.DEVNULL,
                            capture_output=True, timeout=10)
    if "run-fail" in path.parts:
        panic = data.splitlines()[0].split(b"// panic: ", 1)[1]
        if result.returncode == 101 and b"train: panic: " + panic in result.stderr:
            return "pass"
        return "panic mismatch: " + result.stderr.decode(errors="replace")[:150]
    if result.returncode:
        return f"runtime exit {result.returncode}"
    if result.stdout.replace(b"\r\n", b"\n") != path.with_suffix(".out").read_bytes().replace(b"\r\n", b"\n"):
        return "stdout mismatch"
    return "pass"


def main():
    p = argparse.ArgumentParser()
    p.add_argument("compiler", type=Path)
    p.add_argument("--report", type=Path, required=True)
    args = p.parse_args()
    report = {}
    with tempfile.TemporaryDirectory() as tmp:
        for suite in ("run-pass", "run-fail", "compile-fail"):
            folder = ROOT / "tests" / suite
            cases = sorted([*folder.glob("*.train"), *folder.glob("*/main.train")])
            for path in cases:
                try:
                    result = check(args.compiler.resolve(), path, Path(tmp))
                except subprocess.TimeoutExpired:
                    result = "timeout"
                report[str(path.relative_to(ROOT))] = result
            print(suite, sum(report[str(f.relative_to(ROOT))] == "pass" for f in cases), "/", len(cases))
    args.report.write_text(json.dumps(report, indent=2) + "\n")
    return int(any(v != "pass" for v in report.values()))


if __name__ == "__main__":
    raise SystemExit(main())
