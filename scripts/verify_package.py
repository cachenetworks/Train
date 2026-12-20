"""Verify the local release digest and compile a fixture from an unpacked archive."""
import hashlib
import os
from pathlib import Path
import shutil
import subprocess
import sys
import tempfile


def verify(archive):
    digest, name = Path(str(archive) + ".sha256").read_text().split()
    if name != archive.name or hashlib.sha256(archive.read_bytes()).hexdigest() != digest:
        raise ValueError("archive checksum mismatch")
    with tempfile.TemporaryDirectory() as directory:
        root = Path(directory)
        shutil.unpack_archive(archive, root)
        (package,) = root.iterdir()
        suffix = ".exe" if os.name == "nt" else ""
        tools = package / "bin"
        for command in ("train", "trainc", "junction", "signal"):
            if not (tools / (command + suffix)).is_file():
                raise ValueError(f"missing {command}")
        for lib in ("railway", "core"):
            if not (package / "lib" / "train" / lib / (lib + ".toml")).is_file():
                raise ValueError(f"missing {lib} library")
        version = subprocess.check_output([tools / ("train" + suffix), "version"], text=True)
        if package.name.split("-")[1] not in version:
            raise ValueError(version)
        fixture = Path(__file__).resolve().parents[1] / "tests/run-pass/output_buffer.train"
        exe = root / ("smoke" + suffix)
        subprocess.run([tools / ("trainc" + suffix), fixture, "-o", exe], cwd=root, check=True)
        with (root / "actual").open("wb") as out:
            subprocess.run([exe], cwd=root, stdout=out, check=True)
        if (root / "actual").read_bytes().replace(b"\r\n", b"\n") != fixture.with_suffix(".out").read_bytes():
            raise ValueError("incorrect redirected output")
        print(package.name, "passed", digest)


if __name__ == "__main__":
    verify(Path(sys.argv[1]))
