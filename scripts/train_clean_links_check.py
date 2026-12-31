#!/usr/bin/env python3
"""Test no-follow cleanup and private package staging in installed Train CLIs."""
from pathlib import Path
import os
import subprocess
import sys
import tempfile

def run(tool, cwd, *args, ok=True, env=None):
    p = subprocess.run([str(tool), *args], cwd=cwd, capture_output=True, env=env)
    assert (p.returncode == 0) == ok, (tool, args, p.returncode, p.stderr)
    return p

def directory_link(link, target):
    try:
        link.symlink_to(target, target_is_directory=True)
    except OSError:
        if os.name != "nt":
            raise
        # Windows CI may lack Developer Mode or SeCreateSymbolicLinkPrivilege.
        # Local NTFS junctions do not require that privilege.
        p = subprocess.run(
            ["cmd.exe", "/d", "/c", "mklink", "/J", str(link), str(target)],
            capture_output=True,
        )
        assert p.returncode == 0, (link, target, p.stderr, p.stdout)

def exercise(tool):
    with tempfile.TemporaryDirectory(prefix="train-clean-links-") as tmp:
        root = Path(tmp)
        run(tool, root, "new", "fixture")
        project = root / "fixture"
        outside = root / "outside"
        outside.mkdir()
        sentinel = outside / "sentinel"
        sentinel.write_text("do not remove")
        build = project / "build"
        run(tool, project, "clean")
        directory_link(build, outside)
        run(tool, project, "clean")
        assert not os.path.lexists(build) and sentinel.read_text() == "do not remove"
        # A dangling directory link at the build root is removed too.
        # Create with an existing target, then remove the empty target, so
        # this also works with junction providers requiring a live target.
        gone = root / "gone"
        gone.mkdir()
        directory_link(build, gone)
        gone.rmdir()
        run(tool, project, "clean")
        assert not os.path.lexists(build)
        build.mkdir()
        (build / "ordinary").mkdir()
        (build / "ordinary" / "object").write_text("build output")
        directory_link(build / "nested-link", outside)
        gone.mkdir()
        directory_link(build / "dangling-link", gone)
        gone.rmdir()
        try:
            (build / "file-link").symlink_to(sentinel)
        except OSError:
            if os.name != "nt":
                raise
            # Directory junction coverage above is mandatory; a file symlink
            # is an extra case only when privilege allows.
        run(tool, project, "clean")
        assert not build.exists() and sentinel.read_text() == "do not remove"
        build.write_text("not an output directory")
        run(tool, project, "clean", ok=False)
        assert build.read_text() == "not an output directory"

        # A stale, attacker-selected predictable staging path must not be
        # reused, removed recursively, or written through during publication.
        depot = root / "depot"
        package = depot / "fixture"
        package.mkdir(parents=True)
        stale = package / ".0.1.0.partial"
        directory_link(stale, outside)
        env = dict(os.environ, TRAIN_DEPOT=str(depot))
        run(tool, project, "publish", "--local", env=env)
        assert os.path.lexists(stale) and sentinel.read_text() == "do not remove"
        assert (package / "0.1.0" / ".checksum").is_file()
        assert not (outside / "manifest.freight").exists()
        # A redirected package-name parent is refused before staging writes.
        run(tool, root, "new", "second")
        directory_link(depot / "second", outside)
        run(tool, root / "second", "publish", "--local", env=env, ok=False)
        assert sentinel.read_text() == "do not remove"
        assert not (outside / "0.1.0").exists()
        print(f"{tool}: symlink-safe cleanup and staging passed")

for arg in sys.argv[1:]:
    exercise(Path(arg).resolve())
