#!/usr/bin/env python3
"""Tests of the Depot registry server and website: python scripts/depot_test.py

They call `handle` in process, except `Network`, which opens a port. `cargo test` runs this
file through crates/train-cli/tests/depot_server.rs.
"""

import io
import json
import os
import re
import socket
import sys
import tarfile
import tempfile
import threading
import time
import unittest
import urllib.parse

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import depot_server  # noqa: E402
import depot_web  # noqa: E402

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
        self.jar = {}

    def tearDown(self):
        self.dir.cleanup()

    def call(self, method, path, body=b"", token=None, headers=None, web=False, ip="10.0.0.1"):
        if isinstance(body, (dict, list)):
            body = json.dumps(body).encode()
        elif isinstance(body, str):
            body = body.encode()
        sent = {"Content-Length": str(len(body))}
        if token:
            sent["Authorization"] = "Bearer " + token
        sent.update(headers or {})
        responder = depot_web.handle if web else depot_server.handle
        status, out, data = responder(method, path if web else API + path, sent, io.BytesIO(body), client_ip=ip, depot=self.depot)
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


class Markdown(unittest.TestCase):
    def test_html_and_unsafe_links_are_not_passed_through(self):
        text = "# T\n<script>alert(1)</script> <img src=x onerror=y>\n[a](javascript:alert(1)) [b](data:text/html,x)\n" \
               '[c](https://ok.example/"onmouseover="x) `<i>` ![p](https://e.example/p.png)\n```\n</code><script>\n```\n'
        out = depot_web.render_markdown(text)
        self.assertNotIn("<script", out)
        self.assertNotIn("<img", out)
        self.assertNotIn("<i>", out)
        self.assertNotIn('href="javascript', out)
        self.assertNotIn('href="data', out)
        for href in re.findall(r'href="([^"]*)"', out):
            self.assertRegex(href, r"^(https?://|mailto:|#)")
        self.assertNotIn('onmouseover="x', out.replace("&quot;", ""))

    def test_common_markdown(self):
        out = depot_web.render_markdown("## Use\n\n- a\n- **b**\n\n1. x\n\n| h |\n|---|\n| c |\n\n> q\n\ntext `code` *em*\n")
        for piece in ['<h3 id="use">Use</h3>', "<ul><li>a</li><li><strong>b</strong></li></ul>", "<ol><li>x</li></ol>",
                      "<th>h</th>", "<td>c</td>", "<blockquote><p>q</p></blockquote>", "<code>code</code>", "<em>em</em>"]:
            self.assertIn(piece, out)


    def test_hostile_text_takes_linear_time(self):
        # Each of these took minutes or longer when the patterns could backtrack.
        size = depot_server.MAX_README_BYTES
        hostile = ["# a" + " " * size + "x", "```" + " " * size + "!", "a|b\n-" + " " * size + "x", "**a " * (size // 4),
                   "*a " * (size // 3), " __a" * (size // 4), " _a" * (size // 3), "~~a " * (size // 4),
                   ('[a](b "' + "x" * 20) * (size // 27), "[" * size]
        for text in hostile:
            start = time.process_time()
            depot_web.render_markdown(text)
            self.assertLess(time.process_time() - start, 20, text[:12])

    def test_headings_and_tables_keep_their_forms(self):
        out = depot_web.render_markdown("# A b ##  \n\n##\tC#\n\na|b\n:-: | --\n1|2\n\n``x ` y``\n\nc|d\n- | x\n")
        for piece in ['<h2 id="a-b">A b</h2>', '<h3 id="c">C</h3>', "<th>a</th><th>b</th>", "<td>1</td><td>2</td>", "<code>x ` y</code>"]:
            self.assertIn(piece, out)
        self.assertEqual(out.count("<table>"), 1)


class Website(Case):
    def page(self, method, path, form=None, cookie=True):
        headers = {}
        body = b""
        if form is not None:
            body = urllib.parse.urlencode(form).encode()
            headers["Content-Type"] = "application/x-www-form-urlencoded"
        if cookie and self.jar:
            headers["Cookie"] = "; ".join(f"{k}={v}" for k, v in self.jar.items())
        status, out, data = depot_web.handle(method, "/depot" + path, {**headers, "Content-Length": str(len(body))},
                                             io.BytesIO(body), client_ip="10.0.0.2", depot=self.depot)
        if "Set-Cookie" in out:
            name, _, value = out["Set-Cookie"].split(";")[0].partition("=")
            self.jar[name] = value
        return status, out, data.decode("utf-8")

    def csrf(self, path="/account"):
        return re.search(r'name="csrf" value="([^"]+)"', self.page("GET", path)[2]).group(1)

    def test_pages_escape_package_text(self):
        token = self.account("alice")
        self.publish(token, "geo", "1.0.0", 'description: "<script>x</script>"', {"src/a.train": "let s = \"<b>\";\n"})
        self.call("PUT", "/geo/1.0.0/readme", "# Geo\n<script>alert(1)</script>\n", token)
        for path in ["/", "/search?q=geo", "/search?q=%3Cscript%3E", "/p/geo", "/p/geo/1.0.0?tab=files", "/p/geo?tab=versions",
                     "/p/geo?tab=dependencies", "/p/geo/1.0.0/file/src/a.train", "/u/alice", "/help", "/account"]:
            status, out, text = self.page("GET", path)
            self.assertEqual(status, 200, path)
            self.assertNotIn("<script>", text, path)
            self.assertIn("default-src 'none'", out["Content-Security-Policy"])
        for path in ["/p/nope", "/p/geo/9.9.9", "/p/geo/1.0.0/file/src/zzz.train", "/u/nobody", "/x", "/p/geo/1.0.0/file/..%2f..%2fetc"]:
            self.assertEqual(self.page("GET", path)[0], 404, path)
        self.assertEqual(self.page("GET", "/static/depot.css")[0], 200)

    def test_sign_up_tokens_and_management(self):
        status, out, _ = self.page("POST", "/account/register", {"name": "alice", "password": PASSWORD, "again": PASSWORD})
        self.assertEqual(status, 303)
        self.assertIn("HttpOnly", out["Set-Cookie"])
        self.assertIn("SameSite=Strict", out["Set-Cookie"])
        self.assertIn("Signed in", self.page("GET", "/account")[2])
        csrf = self.csrf()
        self.assertEqual(self.page("POST", "/account/token", {"csrf": "wrong", "name": "laptop", "days": "30"})[0], 403)
        self.assertEqual(self.page("POST", "/account/token", {"csrf": csrf, "name": "laptop", "days": "30"}, cookie=False)[0], 303)
        text = self.page("POST", "/account/token", {"csrf": csrf, "name": "laptop", "days": "30"})[2]
        token = re.search(r"trn_[A-Za-z0-9_-]+", text).group(0)
        self.assertEqual(self.publish(token, "geo", "1.0.0")[0], 201)
        self.assertNotIn(token, self.page("GET", "/account")[2])
        self.account("bob")
        manage = {"csrf": csrf, "do": "add-owner", "account": "bob"}
        self.assertEqual(self.page("POST", "/p/geo/manage", manage)[0], 303)
        self.assertEqual(self.page("POST", "/p/geo/manage", {"csrf": csrf, "do": "yank", "version": "1.0.0"})[0], 303)
        self.assertTrue(self.call("GET", "/geo/index")[1]["versions"][0]["yanked"])
        self.assertEqual(self.call("GET", "/geo/owners")[1]["owners"], ["alice", "bob"])
        token_id = self.depot.list_tokens("alice")[0]["id"]
        self.assertEqual(self.page("POST", "/account/revoke", {"csrf": csrf, "id": token_id})[0], 303)
        self.assertEqual(self.publish(token, "geo", "1.0.1")[0], 401)
        change = {"csrf": csrf, "old": PASSWORD, "new": "a brand new password", "again": "a brand new password"}
        self.assertEqual(self.page("POST", "/account/password", change)[0], 303)
        self.assertEqual(self.page("POST", "/account/logout", {"csrf": csrf})[0], 303)
        self.assertIn("Create an account", self.page("GET", "/account")[2])
        self.assertEqual(self.page("POST", "/account/login", {"name": "alice", "password": PASSWORD})[0], 401)
        self.assertEqual(self.page("POST", "/account/login", {"name": "alice", "password": "a brand new password"})[0], 303)

    def test_strangers_cannot_manage(self):
        token = self.account("alice")
        self.publish(token, "geo", "1.0.0")
        self.page("POST", "/account/register", {"name": "mallory", "password": PASSWORD, "again": PASSWORD})
        csrf = self.csrf()
        self.assertNotIn("Manage", self.page("GET", "/p/geo")[2])
        self.assertEqual(self.page("POST", "/p/geo/manage", {"csrf": csrf, "do": "yank", "version": "1.0.0"})[0], 403)
        self.assertFalse(self.call("GET", "/geo/index")[1]["versions"][0]["yanked"])


if __name__ == "__main__":
    unittest.main()
