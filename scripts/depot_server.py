#!/usr/bin/env python3
"""Depot registry server for Train packages (Python 3 standard library only).

This module is not part of the website. It implements the remote Depot
protocol described in docs/FREIGHT.md:

    GET  /depot/api/v1/<name>/index            versions and archive sha256 checksums
    GET  /depot/api/v1/<name>/<version>.tar    package archive (uncompressed ustar)
    PUT  /depot/api/v1/<name>/<version>        publish; needs `Authorization: Bearer <token>`
    POST /depot/api/v1/tokens                  issue a token: {"name": "..."}

Mounting inside another stdlib http.server handler:

    from depot_server import handle, default_depot
    status, headers, body = handle(self.command, self.path, self.headers,
                                   self.rfile, client_ip=self.client_address[0])

`handle` returns (status: int, headers: dict[str, str], body: bytes). It reads
the request body from `body_reader` (any object with `.read(n)`) and only when
the method needs one. `depot=` selects a Depot instance; by default one is
built from the environment on first use.

Run standalone:

    python scripts/depot_server.py --host 127.0.0.1 --port 8080 --data-dir ./depot-data

Configuration (environment variables, or the matching command-line option):

    DEPOT_DATA_DIR                  storage directory (default ./depot-data; --data-dir)
    DEPOT_RATE_TOKENS_PER_MINUTE    token requests per client IP per minute (default 5)
    DEPOT_RATE_PUBLISH_PER_MINUTE   publish attempts per client IP per minute (default 20)

Storage layout under the data directory:

    tokens.json                     sha256(token) -> {"id", "name", "created"}
    packages/<name>/index.json      {"name", "owner", "versions": [{"version", "sha256", "published"}]}
    packages/<name>/<version>.tar   the archive exactly as accepted

Only the token hash is stored. A package belongs to the token (its `id`) that
first published it. Writes are serialised by a process-wide lock, so run one
server process per data directory.
"""

import argparse
import datetime
import hashlib
import io
import json
import os
import re
import secrets
import sys
import tarfile
import threading
import time
import traceback
from collections import deque
from http.server import BaseHTTPRequestHandler, ThreadingHTTPServer

API_PREFIX = "/depot/api/v1/"
MAX_PACKAGE_BYTES = 10 * 1024 * 1024
MAX_TOKEN_REQUEST_BYTES = 1024
NAME_RE = re.compile(r"[A-Za-z0-9][A-Za-z0-9_-]{0,63}")
VERSION_RE = re.compile(r"(0|[1-9][0-9]{0,8})\.(0|[1-9][0-9]{0,8})\.(0|[1-9][0-9]{0,8})")
# One archive path component: no empty, `.`, `..` or hidden names.
COMPONENT_RE = re.compile(r"[A-Za-z0-9_][A-Za-z0-9_.-]*")
# Device names Windows reserves, in any case, with or without an extension.
WINDOWS_DEVICE_RE = re.compile(r"(CON|PRN|AUX|NUL|COM[1-9]|LPT[1-9])", re.IGNORECASE)
TOKEN_LABEL_RE = re.compile(r"[ -~]{1,64}")
BEARER_RE = re.compile(r"Bearer ([A-Za-z0-9_-]{16,256})")
CONTENT_LENGTH_RE = re.compile(r"[0-9]{1,12}")
RATE_WINDOW_SECONDS = 60.0
MAX_TRACKED_CLIENTS = 10000


class DepotError(Exception):
    """An error answered with `status` and a JSON `{"error": message}` body."""

    def __init__(self, status, message, headers=None):
        super().__init__(message)
        self.status = status
        self.message = message
        self.headers = headers or {}


def _bad(message):
    return DepotError(400, message)


def _now():
    return datetime.datetime.now(datetime.timezone.utc).strftime("%Y-%m-%dT%H:%M:%SZ")


def _json_response(status, payload, extra=None):
    body = json.dumps(payload, sort_keys=True).encode("utf-8")
    headers = {
        "Content-Type": "application/json; charset=utf-8",
        "Content-Length": str(len(body)),
        "Cache-Control": "no-store",
        "X-Content-Type-Options": "nosniff",
    }
    headers.update(extra or {})
    return status, headers, body


def _error_response(status, message, extra=None):
    return _json_response(status, {"error": message}, extra)


def _semver_key(version):
    return tuple(int(part) for part in version.split("."))


def manifest_identity(text):
    """Return (name, version) from the top-level `freight { ... }` block.

    Accepts the same lexical forms as the Train manifest reader: `//`
    comments and double-quoted strings. Nested tables are skipped.
    """
    tokens = []
    i, n = 0, len(text)
    while i < n:
        c = text[i]
        if c.isspace():
            i += 1
        elif text.startswith("//", i):
            end = text.find("\n", i)
            i = n if end < 0 else end
        elif c == '"':
            j, buf = i + 1, []
            while j < n and text[j] != '"':
                if text[j] == "\n":
                    raise _bad("manifest.freight: unterminated string")
                if text[j] == "\\" and j + 1 < n and text[j + 1] in '"\\':
                    j += 1
                buf.append(text[j])
                j += 1
            if j >= n:
                raise _bad("manifest.freight: unterminated string")
            tokens.append(("str", "".join(buf)))
            i = j + 1
        elif c in "{}:,":
            tokens.append((c, c))
            i += 1
        elif c.isalnum() or c in "_-":
            j = i
            while j < n and (text[j].isalnum() or text[j] in "_-"):
                j += 1
            tokens.append(("ident", text[i:j]))
            i = j
        else:
            raise _bad("manifest.freight: unexpected character")
    if len(tokens) < 2 or tokens[0] != ("ident", "freight") or tokens[1] != ("{", "{"):
        raise _bad("manifest.freight must start with `freight {`")
    found, depth = {}, 0
    for idx, (kind, value) in enumerate(tokens):
        if kind == "{":
            depth += 1
        elif kind == "}":
            depth -= 1
        elif (
            depth == 1
            and kind == "ident"
            and value in ("name", "version")
            and value not in found
            and idx + 2 < len(tokens)
            and tokens[idx + 1][0] == ":"
            and tokens[idx + 2][0] == "str"
        ):
            found[value] = tokens[idx + 2][1]
    if "name" not in found or "version" not in found:
        raise _bad("manifest.freight must declare `name` and `version`")
    return found["name"], found["version"]


def _check_member_path(path):
    """Accept only `manifest.freight` and `src/**/*.carriage|*.train`."""
    if len(path) > 255:
        raise _bad("archive member path is too long")
    parts = path.split("/")
    if not all(
        COMPONENT_RE.fullmatch(part) and not WINDOWS_DEVICE_RE.fullmatch(part.split(".")[0]) for part in parts
    ):
        raise _bad(f"archive member `{path}` has an unsafe path")
    if parts == ["manifest.freight"]:
        return
    if len(parts) >= 2 and parts[0] == "src" and parts[-1].endswith((".carriage", ".train")):
        return
    raise _bad(f"archive member `{path}` is not allowed; packages hold manifest.freight and src/**/*.carriage|*.train")


def parse_archive(data):
    """Validate a package archive and return {member path: bytes}.

    Rejects anything that is not a plain tar of regular files with safe
    relative paths: symlinks, hard links, devices, absolute or `..` paths,
    duplicates, and more than MAX_PACKAGE_BYTES of content.
    """
    try:
        tar = tarfile.open(fileobj=io.BytesIO(data), mode="r:")
    except (tarfile.TarError, EOFError, ValueError):
        raise _bad("body is not a tar archive")
    files, total = {}, 0
    try:
        for member in tar:
            if member.type not in (tarfile.REGTYPE, tarfile.AREGTYPE):
                raise _bad(f"archive member `{member.name}` is not a regular file; links and devices are rejected")
            _check_member_path(member.name)
            if member.name in files:
                raise _bad(f"archive member `{member.name}` appears twice")
            for other in files:
                if other.lower() == member.name.lower():
                    raise _bad(f"archive members `{other}` and `{member.name}` differ only in letter case")
            if member.size < 0 or total + member.size > MAX_PACKAGE_BYTES:
                raise _bad("archive contents are larger than 10 MiB")
            total += member.size
            handle = tar.extractfile(member)
            files[member.name] = handle.read(member.size) if handle else b""
    except tarfile.TarError as err:
        raise _bad(f"malformed archive: {err}")
    if "manifest.freight" not in files:
        raise _bad("archive has no manifest.freight")
    return files


def _lower_headers(headers):
    out = {}
    if headers is None:
        return out
    for key, value in headers.items():
        out[key.lower()] = value
    return out


def _content_length(headers):
    raw = headers.get("content-length")
    if raw is None:
        raise DepotError(411, "Content-Length is required; chunked uploads are not supported")
    if not CONTENT_LENGTH_RE.fullmatch(raw.strip()):
        raise _bad("invalid Content-Length")
    return int(raw.strip())


def _read_exact(reader, count):
    chunks, remaining = [], count
    while remaining > 0:
        chunk = reader.read(min(remaining, 65536))
        if not chunk:
            raise _bad("request body ended before Content-Length bytes arrived")
        chunks.append(chunk)
        remaining -= len(chunk)
    return b"".join(chunks)


def _sha256_hex(data):
    return hashlib.sha256(data).hexdigest()


class Depot:
    """Storage and protocol logic. Thread-safe within one process."""

    def __init__(self, data_dir, token_limit=5, publish_limit=20, clock=time.monotonic):
        self.data_dir = os.path.abspath(data_dir)
        self.packages_dir = os.path.join(self.data_dir, "packages")
        os.makedirs(self.packages_dir, exist_ok=True)
        self._write_lock = threading.Lock()
        self._rate_lock = threading.Lock()
        self._limits = {"tokens": token_limit, "publish": publish_limit}
        self._hits = {}
        self._clock = clock

    # ---- storage helpers -------------------------------------------------

    def _tokens_path(self):
        return os.path.join(self.data_dir, "tokens.json")

    def _package_dir(self, name):
        return os.path.join(self.packages_dir, name)

    @staticmethod
    def _load_json(path, default):
        try:
            with open(path, "r", encoding="utf-8") as handle:
                return json.load(handle)
        except FileNotFoundError:
            return default

    @staticmethod
    def _write_json(path, value):
        tmp = f"{path}.tmp-{secrets.token_hex(4)}"
        with open(tmp, "w", encoding="utf-8") as handle:
            json.dump(value, handle, sort_keys=True, indent=1)
        os.replace(tmp, path)

    @staticmethod
    def _write_bytes(path, data):
        tmp = f"{path}.tmp-{secrets.token_hex(4)}"
        with open(tmp, "wb") as handle:
            handle.write(data)
        os.replace(tmp, path)

    # ---- rate limiting ---------------------------------------------------

    def _rate_limit(self, bucket, client_ip):
        """Count one attempt for `client_ip`; refuse once the window is full."""
        limit = self._limits[bucket]
        now = self._clock()
        with self._rate_lock:
            if len(self._hits) > MAX_TRACKED_CLIENTS:
                for key in [k for k, q in self._hits.items() if not q or now - q[-1] >= RATE_WINDOW_SECONDS]:
                    del self._hits[key]
            window = self._hits.setdefault((bucket, client_ip), deque())
            while window and now - window[0] >= RATE_WINDOW_SECONDS:
                window.popleft()
            if len(window) >= limit:
                raise DepotError(429, "rate limit exceeded; wait a minute and try again", {"Retry-After": "60"})
            window.append(now)

    # ---- authentication ----------------------------------------------------

    def _owner_of(self, headers):
        match = BEARER_RE.fullmatch(headers.get("authorization", ""))
        if match is None:
            raise DepotError(401, "missing or malformed `Authorization: Bearer <token>` header")
        record = self._load_json(self._tokens_path(), {}).get(_sha256_hex(match.group(1).encode("ascii")))
        if record is None:
            raise DepotError(401, "unknown token")
        return record["id"]

    # ---- endpoints -----------------------------------------------------------

    def create_token(self, client_ip, headers, body_reader):
        self._rate_limit("tokens", client_ip)
        length = _content_length(headers)
        if length > MAX_TOKEN_REQUEST_BYTES:
            raise DepotError(413, "token request is too large")
        try:
            request = json.loads(_read_exact(body_reader, length).decode("utf-8"))
        except (UnicodeDecodeError, ValueError):
            raise _bad('body must be JSON: {"name": "..."}')
        label = request.get("name") if isinstance(request, dict) else None
        if not isinstance(label, str) or not TOKEN_LABEL_RE.fullmatch(label):
            raise _bad("name must be 1 to 64 printable ASCII characters")
        token = "trn_" + secrets.token_urlsafe(32)
        with self._write_lock:
            tokens = self._load_json(self._tokens_path(), {})
            tokens[_sha256_hex(token.encode("ascii"))] = {
                "id": secrets.token_hex(8),
                "name": label,
                "created": _now(),
            }
            self._write_json(self._tokens_path(), tokens)
        return _json_response(201, {"name": label, "token": token})

    def get_index(self, name):
        index = self._load_json(os.path.join(self._package_dir(name), "index.json"), None)
        if index is None:
            raise DepotError(404, f"package `{name}` is not in the registry")
        versions = sorted(index["versions"], key=lambda e: _semver_key(e["version"]))
        return _json_response(
            200,
            {"name": name, "versions": [{"version": e["version"], "sha256": e["sha256"]} for e in versions]},
        )

    def get_archive(self, name, version):
        path = os.path.join(self._package_dir(name), f"{version}.tar")
        if not os.path.isfile(path):
            raise DepotError(404, f"`{name}` {version} is not in the registry")
        with open(path, "rb") as handle:
            data = handle.read()
        headers = {
            "Content-Type": "application/x-tar",
            "Content-Length": str(len(data)),
            "Cache-Control": "public, max-age=31536000, immutable",
            "X-Content-Type-Options": "nosniff",
        }
        return 200, headers, data

    def publish(self, name, version, client_ip, headers, body_reader):
        self._rate_limit("publish", client_ip)
        owner = self._owner_of(headers)
        length = _content_length(headers)
        if length > MAX_PACKAGE_BYTES:
            raise DepotError(413, "package archive is larger than 10 MiB")
        data = _read_exact(body_reader, length)
        files = parse_archive(data)
        try:
            manifest_text = files["manifest.freight"].decode("utf-8")
        except UnicodeDecodeError:
            raise _bad("manifest.freight is not UTF-8")
        declared_name, declared_version = manifest_identity(manifest_text)
        if declared_name != name or declared_version != version:
            raise _bad(
                f"manifest.freight declares `{declared_name}` {declared_version}, "
                f"but the request is for `{name}` {version}"
            )
        digest = _sha256_hex(data)
        with self._write_lock:
            pkg = self._package_dir(name)
            index_path = os.path.join(pkg, "index.json")
            index = self._load_json(index_path, None)
            if index is None:
                index = {"name": name, "owner": owner, "versions": []}
            elif index["owner"] != owner:
                raise DepotError(403, f"package `{name}` belongs to another publisher; only its owner can publish")
            if any(entry["version"] == version for entry in index["versions"]):
                raise DepotError(409, f"`{name}` {version} is already published; published versions cannot change")
            os.makedirs(pkg, exist_ok=True)
            self._write_bytes(os.path.join(pkg, f"{version}.tar"), data)
            index["versions"].append({"version": version, "sha256": digest, "published": _now()})
            self._write_json(index_path, index)
        return _json_response(201, {"name": name, "version": version, "sha256": digest})

    # ---- routing -------------------------------------------------------------

    def dispatch(self, method, path, headers, body_reader, client_ip):
        route = path.split("?", 1)[0]
        if not route.startswith(API_PREFIX):
            raise DepotError(404, "not found")
        rest = route[len(API_PREFIX):]
        if rest == "tokens":
            if method != "POST":
                raise DepotError(405, "use POST", {"Allow": "POST"})
            return self.create_token(client_ip, headers, body_reader)
        parts = rest.split("/")
        if len(parts) != 2:
            raise DepotError(404, "not found")
        name, leaf = parts
        if not NAME_RE.fullmatch(name):
            raise _bad("invalid package name: 1 to 64 letters, digits, `-` or `_`, starting with a letter or digit")
        if leaf == "index" or leaf.endswith(".tar"):
            if method != "GET":
                raise DepotError(405, "use GET", {"Allow": "GET"})
            if leaf == "index":
                return self.get_index(name)
            version = leaf[: -len(".tar")]
            if not VERSION_RE.fullmatch(version):
                raise _bad("version must be major.minor.patch")
            return self.get_archive(name, version)
        if method == "PUT":
            if not VERSION_RE.fullmatch(leaf):
                raise _bad("version must be major.minor.patch with no leading zeros")
            return self.publish(name, leaf, client_ip, headers, body_reader)
        if VERSION_RE.fullmatch(leaf):
            raise DepotError(405, "use PUT to publish", {"Allow": "PUT"})
        raise DepotError(404, "not found")


def _limits_from_env():
    def read(key, default):
        raw = os.environ.get(key)
        if raw is None or raw.strip() == "":
            return default
        try:
            value = int(raw)
        except ValueError:
            raise SystemExit(f"{key} must be an integer, got {raw!r}")
        if value < 1:
            raise SystemExit(f"{key} must be at least 1")
        return value

    return read("DEPOT_RATE_TOKENS_PER_MINUTE", 5), read("DEPOT_RATE_PUBLISH_PER_MINUTE", 20)


_DEFAULT_DEPOT = None
_DEFAULT_LOCK = threading.Lock()


def default_depot():
    """The process-wide Depot, configured from the environment on first use."""
    global _DEFAULT_DEPOT
    with _DEFAULT_LOCK:
        if _DEFAULT_DEPOT is None:
            token_limit, publish_limit = _limits_from_env()
            data_dir = os.environ.get("DEPOT_DATA_DIR") or "depot-data"
            _DEFAULT_DEPOT = Depot(data_dir, token_limit=token_limit, publish_limit=publish_limit)
        return _DEFAULT_DEPOT


def handle(method, path, headers, body_reader, client_ip="unknown", depot=None):
    """Serve one Depot request. Returns (status, headers dict, body bytes).

    `headers` may be any mapping-like object with `.items()`, such as
    `http.server`'s `self.headers`. `body_reader` is read only for PUT and
    POST, and at most the declared Content-Length.
    """
    try:
        target = depot or default_depot()
        return target.dispatch(method.upper(), path, _lower_headers(headers), body_reader, client_ip)
    except DepotError as err:
        return _error_response(err.status, err.message, err.headers)
    except Exception:
        traceback.print_exc(file=sys.stderr)
        return _error_response(500, "internal server error")


class _Handler(BaseHTTPRequestHandler):
    server_version = "TrainDepot/1.0"
    sys_version = ""
    timeout = 30  # seconds a client may stall while sending a request

    def _serve(self):
        status, headers, body = handle(
            self.command,
            self.path,
            self.headers,
            self.rfile,
            client_ip=self.client_address[0],
            depot=self.server.depot,
        )
        self.send_response(status)
        for key, value in headers.items():
            self.send_header(key, value)
        self.end_headers()
        if self.command != "HEAD":
            self.wfile.write(body)

    do_GET = _serve
    do_PUT = _serve
    do_POST = _serve

    def log_message(self, fmt, *args):
        sys.stderr.write("depot %s %s\n" % (self.address_string(), fmt % args))


class DepotHTTPServer(ThreadingHTTPServer):
    daemon_threads = True


def make_server(host, port, depot):
    """A standalone server; use port 0 to pick a free port."""
    server = DepotHTTPServer((host, port), _Handler)
    server.depot = depot
    return server


def main(argv=None):
    parser = argparse.ArgumentParser(description="Train Depot registry server.")
    parser.add_argument("--host", default="127.0.0.1")
    parser.add_argument("--port", type=int, default=8080)
    parser.add_argument("--data-dir", default=None, help="storage directory (default: $DEPOT_DATA_DIR or ./depot-data)")
    args = parser.parse_args(argv)
    token_limit, publish_limit = _limits_from_env()
    depot = Depot(args.data_dir or os.environ.get("DEPOT_DATA_DIR") or "depot-data", token_limit, publish_limit)
    server = make_server(args.host, args.port, depot)
    host, port = server.server_address[:2]
    print(f"Depot listening on http://{host}:{port}", flush=True)
    try:
        server.serve_forever()
    except KeyboardInterrupt:
        pass
    finally:
        server.server_close()


if __name__ == "__main__":
    main()
