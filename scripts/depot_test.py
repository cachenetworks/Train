#!/usr/bin/env python3
"""Tests of the Depot registry server and website: python scripts/depot_test.py

They call `handle` in process, except `Network`, which opens a port. `cargo test` runs this
file through crates/train-cli/tests/depot_server.rs.
"""

import io
import json
import os
import socket
import sys
import tarfile
import tempfile
import threading
import unittest
import urllib.parse

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import depot_server  # noqa: E402

API = "/depot/api/v1"
PASSWORD = "a long password 1"


def read_json(path):
    with open(path, encoding="utf-8") as handle:
        return json.load(handle)


def read_text(path):
    with open(path, encoding="utf-8") as handle:
        return handle.read()


def archive(manifest, files=None):
    members = {"manifest.freight": manifest, "src/lib.carriage": "carriage x;\npub fn one() -> i64 { 1 }\n"}
    members.update(files or {})
    out = io.BytesIO()
    with tarfile.open(fileobj=out, mode="w", format=tarfile.USTAR_FORMAT) as tar:
        for path, text in sorted(members.items()):
            data = text.encode("utf-8")
            info = tarfile.TarInfo(path)
            info.size = len(data)
            tar.addfile(info, io.BytesIO(data))
    return out.getvalue()


def manifest(name, version, extra=""):
    return f'freight {{ name: "{name}", version: "{version}", {extra} }}'


class Clock:
    def __init__(self):
        self.now = 0.0

    def __call__(self):
        return self.now


class Case(unittest.TestCase):
    def setUp(self):
        self.dir = tempfile.TemporaryDirectory()
        self.clock = Clock()
        self.depot = depot_server.Depot(self.dir.name, token_limit=1000, publish_limit=1000, clock=self.clock, account_limit=1000)

    def tearDown(self):
        self.dir.cleanup()

    def call(self, method, path, body=b"", token=None, headers=None, ip="10.0.0.1"):
        if isinstance(body, (dict, list)):
            body = json.dumps(body).encode()
        elif isinstance(body, str):
            body = body.encode()
        sent = {"Content-Length": str(len(body))}
        if token:
            sent["Authorization"] = "Bearer " + token
        sent.update(headers or {})
        status, out, data = depot_server.handle(method, API + path, sent, io.BytesIO(body), client_ip=ip, depot=self.depot)
        if out["Content-Type"].startswith("application/json"):
            return status, json.loads(data)
        return status, data

    def account(self, name, days=None):
        self.assertEqual(self.call("POST", "/accounts", {"name": name, "password": PASSWORD})[0], 201)
        request = {"account": name, "password": PASSWORD, "name": "test"}
        if days:
            request["expires_days"] = days
        status, reply = self.call("POST", "/tokens", request)
        self.assertEqual(status, 201, reply)
        return reply["token"]

    def publish(self, token, name, version, extra="", files=None):
        return self.call("PUT", f"/{name}/{version}", archive(manifest(name, version, extra), files), token)


class Network(Case):
    def test_a_refused_upload_still_gets_its_answer(self):
        server = depot_server.make_server("127.0.0.1", 0, self.depot)
        threading.Thread(target=server.serve_forever, daemon=True).start()
        try:
            for _ in range(5):
                with socket.create_connection(server.server_address, timeout=20) as client:
                    size = 8 << 20
                    client.sendall(f"PUT {API}/x/1.0.0 HTTP/1.1\r\nHost: x\r\nContent-Length: {size}\r\n\r\n".encode())
                    client.sendall(bytes(size))
                    self.assertIn(b" 401 ", client.makefile("rb").readline())
        finally:
            server.shutdown()
            server.server_close()


class Accounts(Case):
    def test_names_and_passwords_are_checked(self):
        for name in ["ab", "Alice", "-x1", "a" * 33, "root", 7]:
            self.assertIn(self.call("POST", "/accounts", {"name": name, "password": PASSWORD})[0], (400, 409), name)
        self.assertEqual(self.call("POST", "/accounts", {"name": "alice", "password": "short"})[0], 400)
        self.assertEqual(self.call("POST", "/accounts", {"name": "alice", "password": PASSWORD})[0], 201)
        self.assertEqual(self.call("POST", "/accounts", {"name": "alice", "password": PASSWORD})[0], 409)
        stored = read_json(os.path.join(self.dir.name, "accounts.json"))
        self.assertNotIn(PASSWORD, json.dumps(stored))

    def test_tokens_need_the_password_and_can_expire_or_be_revoked(self):
        token = self.account("alice", days=1)
        self.assertEqual(self.call("POST", "/tokens", {"name": "x"})[0], 400)
        status, reply = self.call("POST", "/tokens", {"account": "alice", "password": "wrong password", "name": "x"})
        self.assertEqual((status, reply["error"]), (401, "wrong account name or password"))
        self.assertEqual(self.call("POST", "/tokens", {"account": "nobody", "password": PASSWORD, "name": "x"})[0], 401)
        self.assertNotIn(token, read_text(os.path.join(self.dir.name, "tokens.json")))
        status, listed = self.call("GET", "/tokens", token=token)
        self.assertEqual(len(listed["tokens"]), 1)
        self.assertNotIn("token", listed["tokens"][0])
        self.assertEqual(self.publish(token, "geo", "1.0.0")[0], 201)
        # Expiry: move the stored time into the past.
        path = os.path.join(self.dir.name, "tokens.json")
        tokens = read_json(path)
        for record in tokens.values():
            record["expires"] = "2001-01-01T00:00:00Z"
        with open(path, "w", encoding="utf-8") as handle:
            json.dump(tokens, handle)
        status, reply = self.publish(token, "geo", "1.0.1")
        self.assertEqual((status, reply["error"]), (401, "this token has expired"))
        fresh = self.call("POST", "/tokens", {"account": "alice", "password": PASSWORD, "name": "y"})[1]
        self.assertIsNone(fresh["expires"])
        self.assertEqual(self.call("DELETE", "/tokens/" + fresh["id"], token=fresh["token"])[0], 200)
        self.assertEqual(self.publish(fresh["token"], "geo", "1.0.1")[0], 401)

    def test_logins_are_rate_limited(self):
        self.account("alice")
        statuses = [
            self.call("POST", "/tokens", {"account": "alice", "password": "wrong password", "name": "x"}, ip=f"10.1.0.{i}")[0]
            for i in range(12)
        ]
        self.assertEqual(statuses[:9], [401] * 9)
        self.assertEqual(statuses[-1], 429)
        self.clock.now += 61
        self.assertEqual(self.call("POST", "/tokens", {"account": "alice", "password": PASSWORD, "name": "x"})[0], 201)

    def test_disabled_accounts_lose_access(self):
        token = self.account("alice")
        self.depot.set_disabled("alice", True)
        self.assertEqual(self.publish(token, "geo", "1.0.0")[0], 401)
        self.assertEqual(self.call("POST", "/tokens", {"account": "alice", "password": PASSWORD, "name": "x"})[0], 403)
        self.depot.set_password("alice", "another long password", revoke_tokens=True)
        self.depot.set_disabled("alice", False)
        self.assertEqual(self.call("POST", "/tokens", {"account": "alice", "password": PASSWORD, "name": "x"})[0], 401)


class Packages(Case):
    def test_metadata_is_read_and_checked(self):
        token = self.account("alice")
        extra = 'description: "Shapes", license: "MIT", repository: "https://example.org/geo", keywords: "Math, shapes, math", dependencies { units: "^0.3", deep { version: "1.2.3" } }'
        self.assertEqual(self.publish(token, "geo", "1.0.0", extra)[0], 201)
        doc = self.call("GET", "/geo")[1]
        entry = doc["versions"][0]
        self.assertEqual(entry["keywords"], ["math", "shapes"])
        self.assertEqual(entry["dependencies"], {"units": "^0.3", "deep": "1.2.3"})
        self.assertEqual((entry["description"], entry["license"], entry["publisher"]), ("Shapes", "MIT", "alice"))
        self.assertEqual(doc["owners"], ["alice"])
        for bad in [
            'repository: "javascript:alert(1)"',
            'homepage: "https://a.b/\\"x"',
            'keywords: "has space"',
            'description: "' + "x" * 201 + '"',
            'license: "<b>"',
            'dependencies { units { path: "../units" } }',
            'dependencies { units: "latest" }',
            'native { c: "x.c" }',
            'native { c: "lib:-Wl,x" }',
            'native { c: "lib.other:m" }',
            'name: "other"',
        ]:
            status, reply = self.publish(token, "geo", "1.0.1", bad)
            self.assertEqual(status, 400, (bad, reply))

    def test_system_libraries_may_be_named(self):
        token = self.account("alice")
        native = 'native { m: "lib:m", s: "lib.windows:ws2_32" }'
        status, reply = self.publish(token, "geo", "1.0.0", native)
        self.assertEqual(status, 201, reply)

    def test_names_cannot_collide_or_be_reserved(self):
        token = self.account("alice")
        self.assertEqual(self.publish(token, "geo-x", "1.0.0")[0], 201)
        for close in ["geo_x", "Geo-X"]:
            status, reply = self.publish(token, close, "1.0.0")
            self.assertEqual(status, 409, reply)
            self.assertIn("too close", reply["error"])
        self.assertEqual(self.publish(token, "search", "1.0.0")[0], 400)

    def test_owners_publish_and_share(self):
        alice, bob = self.account("alice"), self.account("bob")
        self.assertEqual(self.publish(alice, "geo", "1.0.0")[0], 201)
        status, reply = self.publish(bob, "geo", "1.0.1")
        self.assertEqual(status, 403)
        self.assertIn("belongs to another publisher", reply["error"])
        self.assertEqual(self.call("PUT", "/geo/owners/bob", token=bob)[0], 403)
        self.assertEqual(self.call("PUT", "/geo/owners/nobody", token=alice)[0], 404)
        self.assertEqual(self.call("PUT", "/geo/owners/bob", token=alice)[1]["owners"], ["alice", "bob"])
        self.assertEqual(self.publish(bob, "geo", "1.0.1")[0], 201)
        self.assertEqual(self.call("DELETE", "/geo/owners/alice", token=bob)[1]["owners"], ["bob"])
        self.assertEqual(self.call("DELETE", "/geo/owners/bob", token=bob)[0], 409)
        self.assertEqual(self.publish(alice, "geo", "1.0.2")[0], 403)
        self.assertEqual(self.call("GET", "/geo/owners")[1]["owners"], ["bob"])

    def test_yanking_keeps_the_version_listed(self):
        alice, bob = self.account("alice"), self.account("bob")
        self.publish(alice, "geo", "1.0.0")
        self.publish(alice, "geo", "1.1.0")
        self.assertEqual(self.call("POST", "/geo/1.1.0/yank", token=bob)[0], 403)
        self.assertEqual(self.call("POST", "/geo/1.1.0/yank")[0], 401)
        self.assertEqual(self.call("POST", "/geo/9.9.9/yank", token=alice)[0], 404)
        self.assertEqual(self.call("POST", "/geo/1.1.0/yank", token=alice)[0], 200)
        index = self.call("GET", "/geo/index")[1]
        self.assertEqual([(v["version"], v["yanked"]) for v in index["versions"]], [("1.0.0", False), ("1.1.0", True)])
        self.assertEqual(self.call("GET", "/geo")[1]["latest"], "1.0.0")
        self.assertEqual(self.call("GET", "/geo/1.1.0.tar")[0], 200)
        self.assertEqual(self.call("DELETE", "/geo/1.1.0/yank", token=alice)[0], 200)
        self.assertEqual(self.call("GET", "/geo")[1]["latest"], "1.1.0")

    def test_readme_downloads_and_search(self):
        alice = self.account("alice")
        self.publish(alice, "geo", "1.0.0", 'description: "Shapes and areas", keywords: "math"')
        self.publish(alice, "units", "0.3.1", 'description: "Unit conversions"')
        self.assertEqual(self.call("GET", "/geo/1.0.0/readme")[0], 404)
        self.assertEqual(self.call("PUT", "/geo/1.0.0/readme", "# Geo\n", self.account("bob"))[0], 403)
        self.assertEqual(self.call("PUT", "/geo/1.0.0/readme", b"\xff\xfe", alice)[0], 400)
        self.assertEqual(self.call("PUT", "/geo/1.0.0/readme", "x" * (256 * 1024 + 1), alice)[0], 413)
        self.assertEqual(self.call("PUT", "/geo/1.0.0/readme", "# Geo\n", alice)[0], 200)
        self.assertEqual(self.call("GET", "/geo/1.0.0/readme")[1], b"# Geo\n")
        for _ in range(3):
            self.call("GET", "/units/0.3.1.tar")
        self.assertEqual(self.call("GET", "/stats")[1], {"packages": 2, "versions": 2, "downloads": 3})

        def names(query):
            return [p["name"] for p in self.call("GET", "/search?" + urllib.parse.urlencode(query))[1]["packages"]]

        self.assertEqual(names({"q": "unit"}), ["units"])
        self.assertEqual(names({"q": "shapes"}), ["geo"])
        self.assertEqual(names({"q": "keyword:math"}), ["geo"])
        self.assertEqual(names({"q": "owner:alice", "sort": "name"}), ["geo", "units"])
        self.assertEqual(names({"q": "", "sort": "downloads"}), ["units", "geo"])
        self.assertEqual(names({"q": "nothing here"}), [])
        self.assertEqual(self.call("GET", "/search?sort=bogus")[0], 400)
        paged = self.call("GET", "/search?per_page=1&page=2&sort=name")[1]
        self.assertEqual((paged["pages"], paged["page"], paged["packages"][0]["name"]), (2, 2, "units"))

    def test_operator_removal(self):
        alice = self.account("alice")
        self.publish(alice, "geo", "1.0.0")
        self.publish(alice, "geo", "1.1.0")
        depot_server.admin(self.depot, ["remove-version", "geo", "1.1.0"])
        self.assertEqual([v["version"] for v in self.call("GET", "/geo/index")[1]["versions"]], ["1.0.0"])
        self.assertEqual(self.call("GET", "/geo/1.1.0.tar")[0], 404)
        self.assertEqual(self.publish(alice, "geo", "1.1.0")[0], 409)
        depot_server.admin(self.depot, ["remove-package", "geo"])
        self.assertEqual(self.call("GET", "/geo/index")[0], 404)
        self.assertEqual(self.call("GET", "/search")[1]["total"], 0)
        self.assertEqual(self.publish(alice, "geo", "2.0.0")[0], 403)
        os.remove(os.path.join(self.dir.name, "catalog.json"))
        self.assertEqual(self.depot.catalog(), {})

    def test_the_number_of_files_is_limited(self):
        alice = self.account("alice")
        most = depot_server.MAX_PACKAGE_FILES
        many = {f"src/m{k}.train": "" for k in range(most - 1)}  # and the manifest and src/lib.carriage
        status, reply = self.publish(alice, "geo", "1.0.0", files=many)
        self.assertEqual(status, 400)
        self.assertIn(f"more than {most} files", reply["error"])
        many.popitem()
        self.assertEqual(self.publish(alice, "geo", "1.0.0", files=many)[0], 201)
        status, reply = self.publish(alice, "geo", "1.0.1", files={"src/A.train": "", "src/a.train": ""})
        self.assertEqual(status, 400)
        self.assertIn("differ only in letter case", reply["error"])

    def test_duplicate_manifest_keys_are_refused(self):
        alice = self.account("alice")
        data = archive('freight { name: "geo", version: "1.0.0", name: "evil" }')
        status, reply = self.call("PUT", "/geo/1.0.0", data, alice)
        self.assertEqual(status, 400)
        self.assertIn("set twice", reply["error"])


if __name__ == "__main__":
    unittest.main()
