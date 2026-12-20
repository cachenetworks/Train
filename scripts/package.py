"""Build a release archive of the Train toolchain for this platform.

    python scripts/package.py            # builds, then writes dist/train-<version>-<os>-<arch>.{tar.gz,zip}

The archive holds train, trainc, signal and junction in bin/, Railway and the
core library in lib/train/, plus LICENSE, README and an install note. Install it with `junction install <unpacked bin dir>`.
"""
import hashlib
import os
import platform
import re
import shutil
import subprocess
import sys
import tarfile
import zipfile

root = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
os.chdir(root)
version = re.search(r'^version = "([^"]+)"', open("Cargo.toml", encoding="utf-8").read(), re.M).group(1)
subprocess.run(["cargo", "build", "--release", "--locked", "-q", "-p", "train-cli", "-p", "locomotive",
                "-p", "train-lsp", "-p", "train-junction"], check=True)

system = {"Windows": "windows", "Linux": "linux", "Darwin": "macos"}[platform.system()]
arch = {"AMD64": "x86_64", "x86_64": "x86_64", "arm64": "aarch64", "aarch64": "aarch64"}[platform.machine()]
name = f"train-{version}-{system}-{arch}"
exe = ".exe" if system == "windows" else ""
stage = os.path.join("dist", name)
shutil.rmtree(stage, ignore_errors=True)
os.makedirs(os.path.join(stage, "bin"))
for tool in ["train", "trainc", "signal", "junction"]:
    shutil.copy2(os.path.join("target", "release", tool + exe), os.path.join(stage, "bin", tool + exe))
# Railway and the core library are shipped as sources beside bin/, where trainc finds them.
for lib in ["railway", "core"]:
    shutil.copytree(lib, os.path.join(stage, "lib", "train", lib))
for doc in ["LICENSE", "README.md", "CHANGELOG.md"]:
    shutil.copy2(doc, stage)
with open(os.path.join(stage, "INSTALL.txt"), "w", encoding="utf-8") as f:
    f.write(f"Train {version} ({system}, {arch})\n\n"
            "Requires a C toolchain to link programs (MSVC Build Tools on Windows, cc on Linux).\n\n"
            "Railway (the standard library) is in lib/train/railway and the core library in lib/train/core;"
            "\ntrainc finds them next to its bin/ directory, so keep lib/ beside bin/. Replace or edit them\n"
            "freely (see docs/RAILWAY.md), or point at others with --railway/--core or TRAIN_RAILWAY/TRAIN_CORE.\n\n"
            "Install with Junction:\n    bin/junction install bin\n    bin/junction run train version\n")

if system == "windows":
    archive = stage + ".zip"
    with zipfile.ZipFile(archive, "w", zipfile.ZIP_DEFLATED) as z:
        for dirpath, _, files in os.walk(stage):
            for fn in files:
                path = os.path.join(dirpath, fn)
                z.write(path, os.path.relpath(path, "dist"))
else:
    archive = stage + ".tar.gz"
    with tarfile.open(archive, "w:gz") as t:
        t.add(stage, arcname=name)
digest = hashlib.sha256(open(archive, "rb").read()).hexdigest()
with open(archive + ".sha256", "w") as f:
    f.write(f"{digest}  {os.path.basename(archive)}\n")
print(f"{archive}\nsha256 {digest}")
sys.exit(0)
