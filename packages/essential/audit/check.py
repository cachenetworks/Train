#!/usr/bin/env python3
"""Reproduce exact published package identity and consumer-import checks."""
import hashlib
import json
import os
import pathlib
import subprocess
import sys
import tempfile

if len(sys.argv) != 2:
    raise SystemExit("usage: check.py /absolute/path/to/released/train")
train = str(pathlib.Path(sys.argv[1]).resolve())
receipts = json.loads(pathlib.Path(__file__).with_name("depot-2.5.13.json").read_text())
base = "https://trainlang.xyz/depot/api/v1/"
def get(path):
    return subprocess.check_output(["curl", "--fail", "--silent", "--show-error",
                                    "--max-time", "60", base + path])
with tempfile.TemporaryDirectory(prefix="train-depot-audit-") as tmp:
    root = pathlib.Path(tmp)
    home = root / "home"
    depot = root / "depot"
    home.mkdir()
    depot.mkdir()
    env = dict(os.environ, TRAIN_HOME=str(home), TRAIN_DEPOT=str(depot))
    for receipt in receipts:
        name, version = receipt["name"], receipt["version"]
        index = json.loads(get(f"{name}/index"))
        info = next(v for v in index["versions"] if v["version"] == version)
        assert not info["yanked"]
        assert hashlib.sha256(get(f"{name}/{version}.tar")).hexdigest() == receipt["sha256"] == info["sha256"]
        project = root / name
        (project / "src").mkdir(parents=True)
        (project / "manifest.freight").write_text(
            f'freight {{ name: "check-{name}", version: "0.1.0", dependencies {{ {name}: "{version}" }} }}\n')
        (project / "src/main.train").write_text(
            f'board {name.replace("-", "_")};\ndepart {{ say("consumer imported {name}"); }}\n')
        result = subprocess.run([train, "depart", "--backend", "clang"],
                                cwd=project, env=env, check=True, capture_output=True,
                                text=True, timeout=180)
        assert f"consumer imported {name}" in result.stdout
        print(name, version, "archive verified and consumer built/ran", flush=True)
