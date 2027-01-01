#!/usr/bin/env python3
"""Exercise an installed Train-written client against a disposable local Depot.

    python scripts/trainself_registry_check.py BIN [--backend clang|native]

BIN is the directory containing train (train.exe on Windows) and trainself.
No Rust, public registry, real account, or external package is needed.
"""
import argparse
import io
import json
import os
from pathlib import Path
import re
import shutil
import subprocess
import sys
import tarfile
import tempfile
import threading
import urllib.request

import depot_server
from depot_server import Depot, make_server


def require(condition, message):
    if not condition:
        raise RuntimeError(message)


def write(path, content):
    path.parent.mkdir(parents=True, exist_ok=True)
    path.write_bytes(content.encode("utf-8"))


class RegistryCheck:
    def __init__(self, bin_dir, work, url, backend):
        self.work = work
        self.url = url
        self.train = bin_dir / ("train.exe" if os.name == "nt" else "train")
        self.env = dict(os.environ)
        for name in (
            "TRAIN_RT", "TRAIN_CORE", "TRAIN_RAILWAY", "TRAIN_BACKEND",
            "TRAIN_DEPOT", "TRAIN_REGISTRY", "TRAIN_TOKEN",
        ):
            self.env.pop(name, None)
        # Never talk through a proxy or pick up the operator's registry.
        self.env.update(TRAIN_REGISTRY=url, NO_PROXY="127.0.0.1", no_proxy="127.0.0.1", NO_COLOR="1")
        if backend:
            self.env["TRAIN_BACKEND"] = backend
        self.opener = urllib.request.build_opener(urllib.request.ProxyHandler({}))
        self.passed = 0

    def run(self, project, home, *args, error=None):
        env = dict(self.env, TRAIN_HOME=str(home))
        command = [str(self.train), *args]
        if os.name != "nt":
            # Large Train-written tools may need more than the shell's default stack.
            command = ["/bin/sh", "-c", 'ulimit -s unlimited 2>/dev/null; exec "$0" "$@"', *command]
        try:
            done = subprocess.run(command, cwd=project, env=env, capture_output=True, timeout=180)
        except subprocess.TimeoutExpired:
            # The command for login contains the disposable token.
            raise RuntimeError(f"{args[0]} timed out") from None
        out = done.stdout.decode("utf-8", "replace").replace("\r\n", "\n")
        err = done.stderr.decode("utf-8", "replace").replace("\r\n", "\n")
        # Never print a generated token, including in a failure diagnostic.
        diagnostic = re.sub(r"trn_[A-Za-z0-9_-]+", "[token]", out + err)
        if error is None:
            require(done.returncode == 0, f"{args[0]}: exit {done.returncode}\n{diagnostic}")
        else:
            require(done.returncode != 0 and error in diagnostic,
                    f"{args[0]}: expected failure containing {error!r}, got {done.returncode}\n{diagnostic}")
        self.passed += 1
        return out, err

    def api(self, path):
        with self.opener.open(self.url + "/depot/api/v1/" + path, timeout=15) as response:
            return response.read()

    def document(self, path):
        return json.loads(self.api(path))

    def check(self, condition, message):
        require(condition, message)
        self.passed += 1

    def check_lifecycle(self, depot, depot_data):
        package = self.work / "units"
        app = self.work / "app"
        publisher = self.work / "publisher home"
        second = self.work / "second home"
        reader = self.work / "reader home"
        locked = self.work / "locked home"
        broken = self.work / "broken home"
        for name in ("publisher-a", "publisher-b"):
            depot.create_account(name, "local test password 123")
        first_token, _ = depot.issue_token("publisher-a", "CI")
        second_token, _ = depot.issue_token("publisher-b", "CI")

        def version(v):
            write(package / "manifest.freight",
                  'freight { name: "units", version: "%s", description: "Unit conversions", }\n' % v)

        version("0.3.1")
        # A dependency must carry all platform variants in its archive, and
        # the consumer must use the one appropriate to its actual host.
        for suffix, extra in (("", 0), (".windows", 1), (".macos", 2)):
            write(package / "src" / ("lib" + suffix + ".carriage"),
                  "carriage units;\npub fn scale(x: i64, k: i64) -> i64 { x * k + %d }\n" % extra)
        write(package / "README.md", "# Units\n\nScale things.\n")
        write(app / "manifest.freight",
              'freight {\n    name: "app",\n    version: "0.1.0",\n    dependencies {\n    }\n}\n')
        write(app / "src/main.train", "board units;\n\ndepart {\n    say(units.scale(5, 3));\n}\n")

        self.run(package, publisher, "publish", error="no token for")
        self.run(package, publisher, "login", first_token)
        self.run(package, second, "login", second_token)
        if os.name != "nt":
            self.check((publisher / "credentials").stat().st_mode & 0o777 == 0o600,
                       "stored credentials are not private")
        self.run(package, publisher, "publish")
        self.check(self.api("units/0.3.1/readme") == b"# Units\n\nScale things.\n", "README not uploaded")
        self.run(package, publisher, "publish", error="already published")

        version("0.4.0")
        self.run(package, second, "publish", error="belongs to another publisher")
        self.run(package, publisher, "publish")
        out, _ = self.run(app, reader, "search", "unit", "conversions")
        self.check(out == "units 0.4.0 - Unit conversions\n", "unexpected search result")

        self.run(package, second, "yank", "0.4.0", error="owner")
        self.run(package, publisher, "yank", "0.4.0")
        index = self.document("units/index")
        self.check(any(v["version"] == "0.4.0" and v["yanked"] for v in index["versions"]),
                   "yank did not reach the registry")
        self.run(app, reader, "add", "units")
        self.check('units: "^0.3.1"' in (app / "manifest.freight").read_text(encoding="utf-8"),
                   "add did not skip the yanked version")

        out, _ = self.run(app, reader, "depart", "-q")
        expected = 16 if os.name == "nt" else 17 if sys.platform == "darwin" else 15
        self.check(out == f"{expected}\n", "dependency program produced the wrong platform result")
        lockfile = app / "freight.lock"
        original_lock = lockfile.read_bytes()
        self.check(b'version = "0.3.1"' in original_lock and b'source = "depot"' in original_lock,
                   "wrong registry version locked")
        cache = reader / "depot/units/0.3.1"
        self.check((cache / ".checksum").is_file(), "downloaded package has no checksum")
        self.check(all((cache / "src" / ("lib" + suffix + ".carriage")).is_file()
                       for suffix in ("", ".windows", ".macos")), "archive lost platform variants")

        # A clean home must be able to fetch exactly the pinned version,
        # even after that version is yanked.
        self.run(package, publisher, "yank", "0.3.1")
        self.run(app, locked, "inspect", "--locked", "-q")
        self.check(lockfile.read_bytes() == original_lock, "locked inspection modified freight.lock")
        self.check((locked / "depot/units/0.3.1/.checksum").is_file(), "locked install did not fetch the package")

        # The advertised SHA-256 stays unchanged while the archive is
        # damaged. A fresh client must reject it rather than cache it.
        archive = depot_data / "packages/units/0.3.1.tar"
        original_archive = archive.read_bytes()
        try:
            archive.write_bytes(original_archive[:-1] + bytes([original_archive[-1] ^ 1]))
            self.run(app, broken, "inspect", "--locked", "-q", error="checksum mismatch")
            self.check(not (broken / "depot/units/0.3.1").exists(), "corrupt archive was cached")
        finally:
            archive.write_bytes(original_archive)

        self.run(package, publisher, "yank", "0.3.1", "--undo")
        self.run(package, publisher, "yank", "0.4.0", "--undo")
        self.check(self.document("units")["latest"] == "0.4.0", "undo did not restore the latest version")
        self.run(package, publisher, "owner", "add", "publisher-b")
        out, _ = self.run(package, second, "owner")
        self.check(out == "Owners of units: publisher-a, publisher-b\n", "unexpected owner list")
        self.check(self.document("units/owners")["owners"] == ["publisher-a", "publisher-b"],
                   "second owner was not added")
        self.run(package, second, "owner", "remove", "publisher-a")
        self.check(self.document("units/owners")["owners"] == ["publisher-b"], "first owner was not removed")
        self.run(package, second, "logout")
        self.run(package, second, "yank", "0.4.0", error="no token for")
        self.check(self.document("units")["latest"] == "0.4.0", "unauthenticated yank changed the registry")

    def check_hostile_registry(self, depot):
        """Archives this server refuses, as a hostile registry would send them."""
        def archive(files):
            out = io.BytesIO()
            with tarfile.open(fileobj=out, mode="w", format=tarfile.USTAR_FORMAT) as tar:
                for path, text in files.items():
                    info = tarfile.TarInfo(path)
                    info.size = len(text)
                    tar.addfile(info, io.BytesIO(text))
            return out.getvalue()

        def manifest(name):
            return b'freight { name: "%s", version: "1.0.0", ' % name.encode()

        depot.create_account("hostile", "local test password 123")
        many = {"manifest.freight": manifest("crowd") + b"}", "src/lib.carriage": b"carriage crowd;\n"}
        many.update({f"src/m{k}.train": b"" for k in range(18000)})
        deep = {"manifest.freight": manifest("deep") + b"a { " * 100000, "src/lib.carriage": b"carriage deep;\n"}
        real = depot_server.parse_archive
        for name, files, error in (("crowd", many, "more than 4096 files"), ("deep", deep, "nested too deeply")):
            plain = archive({"manifest.freight": manifest(name) + b"}", "src/lib.carriage": files["src/lib.carriage"]})
            depot_server.parse_archive = lambda data: real(plain)
            try:
                depot.publish_archive("hostile", name, "1.0.0", archive(files))
            finally:
                depot_server.parse_archive = real
            app = self.work / ("app " + name)
            write(app / "manifest.freight",
                  'freight { name: "app", version: "0.1.0", dependencies { %s: "^1.0.0" } }\n' % name)
            write(app / "src/main.train", "depart { }\n")
            self.run(app, self.work / (name + " home"), "inspect", "-q", error=error)


def main():
    parser = argparse.ArgumentParser(description=__doc__.splitlines()[0])
    parser.add_argument("bin", type=Path, help="installed toolchain binary directory")
    parser.add_argument("--backend", choices=("clang", "native"))
    args = parser.parse_args()
    bin_dir = args.bin.resolve()
    if not shutil.which("curl"):
        parser.error("curl is required to test the Train-written registry client")
    with tempfile.TemporaryDirectory(prefix="train-depot-check-") as directory:
        work = Path(directory)
        depot_data = work / "registry"
        depot = Depot(str(depot_data))
        server = make_server("127.0.0.1", 0, depot)
        thread = threading.Thread(target=server.serve_forever, daemon=True)
        thread.start()
        try:
            check = RegistryCheck(bin_dir, work, f"http://127.0.0.1:{server.server_port}", args.backend)
            check.check_lifecycle(depot, depot_data)
            check.check_hostile_registry(depot)
            print(f"Depot client check [{sys.platform}]: {check.passed} passed")
        finally:
            server.shutdown()
            server.server_close()
            thread.join()


if __name__ == "__main__":
    main()
