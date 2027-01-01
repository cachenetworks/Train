#!/usr/bin/env python3
"""Depot registry server for Train packages (Python 3 standard library only).

It implements the remote Depot protocol described in docs/FREIGHT.md. All
paths are under /depot/api/v1:

    POST   /accounts                    create an account: {"name", "password"}
    POST   /tokens                      issue a token: {"account", "password", "name", "expires_days"?}
    GET    /tokens                      the caller's tokens (Bearer)
    DELETE /tokens/<id>                 revoke one of the caller's tokens (Bearer)
    GET    /search?q=&sort=&page=       search packages
    GET    /stats                       package, version and download counts
    GET    /<name>                      package metadata and every version
    GET    /<name>/index                versions, archive sha256 checksums and yanked flags
    GET    /<name>/<version>.tar        package archive (uncompressed ustar)
    PUT    /<name>/<version>            publish (Bearer)
    GET    /<name>/<version>/readme     the version's README (Markdown text)
    PUT    /<name>/<version>/readme     set the version's README (Bearer, an owner)
    POST   /<name>/<version>/yank       yank a version (Bearer, an owner)
    DELETE /<name>/<version>/yank       undo a yank (Bearer, an owner)
    GET    /<name>/owners               the accounts that may publish the package
    PUT    /<name>/owners/<account>     add an owner (Bearer, an owner)
    DELETE /<name>/owners/<account>     remove an owner (Bearer, an owner)

The HTML pages of the registry (package pages, search, accounts) are in
scripts/depot_web.py, which serves this API as well.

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

Administration (no server needed; see `admin --help`):

    python scripts/depot_server.py --data-dir ./depot-data admin reset-password <account>
    python scripts/depot_server.py --data-dir ./depot-data admin remove-version <name> <version>
    python scripts/depot_server.py --data-dir ./depot-data admin remove-package <name>
    python scripts/depot_server.py --data-dir ./depot-data admin disable-account <account>

Configuration (environment variables, or the matching command-line option):

    DEPOT_DATA_DIR                  storage directory (default ./depot-data; --data-dir)
    DEPOT_RATE_TOKENS_PER_MINUTE    token requests per client IP per minute (default 5)
    DEPOT_RATE_PUBLISH_PER_MINUTE   publish attempts per client IP per minute (default 20)
    DEPOT_RATE_ACCOUNTS_PER_HOUR    accounts created per client IP per hour (default 5)
    DEPOT_CLIENT_IP_HEADER          header a trusted reverse proxy sets to the client address
                                    (for example X-Real-IP); unset, the TCP peer address is used

Storage layout under the data directory:

    accounts.json                   name -> {"name", "salt", "hash", "created", "disabled"}
    tokens.json                     sha256(token) -> {"id", "account", "name", "created", "expires", "last_used"}
    catalog.json                    name -> summary of each package, for search and listings
    downloads.json                  name -> {version: archive downloads}
    packages/<name>/index.json      {"name", "owners", "created", "versions": [...]}
    packages/<name>/<version>.tar   the archive exactly as accepted
    packages/<name>/<version>.readme  the README text, when one was sent

Only the scrypt hash of a password and the SHA-256 of a token are stored. A
package belongs to the accounts in `owners`; the account that first publishes
a name owns it. Writes are serialised by a process-wide lock and, on Unix, an
advisory file lock on `<data>/.lock`, so the admin commands are safe to run
beside a server. On Windows run one process per data directory.
"""

import argparse
import contextlib
import datetime
import getpass
import hashlib
import hmac
import io
import json
import os
import re
import secrets
import socket
import sys
import tarfile
import threading
import time
import traceback
import urllib.parse
from collections import deque

try:
    import fcntl
except ImportError:  # Windows
    fcntl = None
from http.server import BaseHTTPRequestHandler, ThreadingHTTPServer

API_PREFIX = "/depot/api/v1/"
MAX_PACKAGE_BYTES = 10 * 1024 * 1024
MAX_README_BYTES = 256 * 1024
MAX_PACKAGE_FILES = 4096
MAX_JSON_REQUEST_BYTES = 4096
MAX_OWNERS = 20
MAX_TOKENS_PER_ACCOUNT = 50
NAME_RE = re.compile(r"[A-Za-z0-9][A-Za-z0-9_-]{0,63}")
VERSION_RE = re.compile(r"(0|[1-9][0-9]{0,8})\.(0|[1-9][0-9]{0,8})\.(0|[1-9][0-9]{0,8})")
# A dependency requirement: `1.2.3` (exact) or a caret requirement such as `^1.2`.
REQUIREMENT_RE = re.compile(r"\^?[0-9]{1,9}(\.[0-9]{1,9}){0,2}")
# One archive path component: no empty, `.`, `..` or hidden names.
COMPONENT_RE = re.compile(r"[A-Za-z0-9_][A-Za-z0-9_.-]*")
# Device names Windows reserves, in any case, with or without an extension.
WINDOWS_DEVICE_RE = re.compile(r"(CON|PRN|AUX|NUL|COM[1-9]|LPT[1-9])", re.IGNORECASE)
TOKEN_LABEL_RE = re.compile(r"[ -~]{1,64}")
BEARER_RE = re.compile(r"Bearer ([A-Za-z0-9_-]{16,256})")
CONTENT_LENGTH_RE = re.compile(r"[0-9]{1,12}")
ACCOUNT_RE = re.compile(r"[a-z][a-z0-9-]{2,31}")
TOKEN_ID_RE = re.compile(r"[0-9a-f]{16}")
LIBRARY_RE = re.compile(r"lib(?:\.(?:windows|macos|linux))?:[A-Za-z0-9_.+][A-Za-z0-9_.+-]*")
KEYWORD_RE = re.compile(r"[a-z0-9][a-z0-9-]{0,23}")
LINK_RE = re.compile(r"https?://[A-Za-z0-9._~:/?#\[\]@!$&()*+,;=%-]{1,190}")
LICENSE_RE = re.compile(r"[A-Za-z0-9 .()+-]{1,64}")
# Names that are routes of the API or the website, so they cannot be packages.
RESERVED_NAMES = frozenset({"accounts", "tokens", "search", "stats", "index", "api", "static"})
# Account names kept for the operator; `admin create-account` can still make them.
RESERVED_ACCOUNTS = frozenset(
    {"admin", "administrator", "root", "depot", "train", "trainlang", "staff", "support", "security", "moderator"}
)
MIN_PASSWORD_CHARS = 10
MAX_PASSWORD_CHARS = 256
MAX_TRACKED_CLIENTS = 10000
SORTS = ("relevance", "downloads", "recent", "name")


class DepotError(Exception):
    """An error answered with `status` and a JSON `{"error": message}` body."""

    def __init__(self, status, message, headers=None):
        super().__init__(message)
        self.status = status
        self.message = message
        self.headers = headers or {}


def _bad(message):
    return DepotError(400, message)


def _stamp(moment):
    return moment.strftime("%Y-%m-%dT%H:%M:%SZ")


def _now():
    return _stamp(datetime.datetime.now(datetime.timezone.utc))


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


def normalized(name):
    """Two package names with the same normal form cannot both be published.

    A package is boarded under its name with `-` written as `_`, so `geo-x`
    and `geo_x` would be the same module; letter case is folded as well.
    """
    return name.lower().replace("-", "_")


def _manifest_tokens(text):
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
    return tokens


def manifest_fields(text):
    """Every string of the manifest as {dotted key: value}.

    Accepts the same lexical forms as the Train manifest reader: `//`
    comments, double-quoted strings and nested tables, whose keys are joined
    with `.` (`dependencies.geo`, `dependencies.geo.version`). A key that
    appears twice is refused, so the server and a client can never read two
    different names or versions out of one manifest.
    """
    tokens = _manifest_tokens(text)
    if len(tokens) < 2 or tokens[0] != ("ident", "freight") or tokens[1][0] != "{":
        raise _bad("manifest.freight must start with `freight {`")
    fields = {}
    pos = 1

    def table(prefix, depth):
        nonlocal pos
        if depth > 4:
            raise _bad("manifest.freight: tables are nested too deeply")
        pos += 1  # the `{`
        while True:
            if pos >= len(tokens):
                raise _bad("manifest.freight: missing `}`")
            kind, value = tokens[pos]
            if kind == "}":
                pos += 1
                return
            if kind == ",":
                pos += 1
                continue
            if kind != "ident" or pos + 1 >= len(tokens):
                raise _bad("manifest.freight: expected a key")
            key = prefix + value
            follower = tokens[pos + 1][0]
            if follower == ":":
                if pos + 2 >= len(tokens) or tokens[pos + 2][0] != "str":
                    raise _bad(f"manifest.freight: `{key}` needs a string value")
                if key in fields:
                    raise _bad(f"manifest.freight: `{key}` is set twice")
                fields[key] = tokens[pos + 2][1]
                pos += 3
            elif follower == "{":
                pos += 1
                table(key + ".", depth + 1)
            else:
                raise _bad(f"manifest.freight: `{key}` needs `:` and a string, or a table")

    table("", 1)
    if pos != len(tokens):
        raise _bad("manifest.freight: unexpected content after the closing `}`")
    return fields


def manifest_identity(text):
    """Return (name, version) from the top-level `freight { ... }` block."""
    fields = manifest_fields(text)
    if "name" not in fields or "version" not in fields:
        raise _bad("manifest.freight must declare `name` and `version`")
    return fields["name"], fields["version"]


def _plain(text):
    return all(ch == " " or (ch.isprintable() and not ch.isspace()) for ch in text)


def package_metadata(fields):
    """Checked metadata of a manifest: description, links, keywords and dependencies."""
    meta = {}
    description = fields.get("description", "").strip()
    if len(description) > 200 or not _plain(description):
        raise _bad("manifest.freight: `description` must be one line of at most 200 characters")
    meta["description"] = description
    license_text = fields.get("license", "").strip()
    if license_text and not LICENSE_RE.fullmatch(license_text):
        raise _bad("manifest.freight: `license` must be a short licence name such as `MIT` or `Apache-2.0`")
    meta["license"] = license_text
    for key in ("repository", "homepage"):
        link = fields.get(key, "").strip()
        if link and not LINK_RE.fullmatch(link):
            raise _bad(f"manifest.freight: `{key}` must be an http:// or https:// URL of at most 200 characters")
        meta[key] = link
    keywords = []
    for word in fields.get("keywords", "").split(","):
        word = word.strip().lower()
        if not word:
            continue
        if not KEYWORD_RE.fullmatch(word):
            raise _bad(
                f"manifest.freight: keyword `{word}` must be 1 to 24 lowercase letters, digits or `-`, "
                "starting with a letter or digit"
            )
        if word not in keywords:
            keywords.append(word)
    if len(keywords) > 8:
        raise _bad("manifest.freight: at most 8 keywords")
    meta["keywords"] = keywords
    dependencies = {}
    for key, value in fields.items():
        if key.startswith("native."):
            if not LIBRARY_RE.fullmatch(value):
                raise _bad(
                    f"cannot publish: native input `{value}` is not a system library (`lib:NAME`), "
                    "the only kind a package may have"
                )
            continue
        if not key.startswith("dependencies."):
            continue
        dep, _, field = key[len("dependencies."):].partition(".")
        if field == "path":
            raise _bad(f"cannot publish with path dependency `{dep}`; depend on a published version instead")
        if field not in ("", "version"):
            raise _bad(f"manifest.freight: unknown dependency key `{key}`")
        if not NAME_RE.fullmatch(dep):
            raise _bad(f"manifest.freight: invalid dependency name `{dep}`")
        if not REQUIREMENT_RE.fullmatch(value):
            raise _bad(f"manifest.freight: dependency `{dep}` needs a version such as `1.2.3` or `^1.2`")
        dependencies[dep] = value
    if len(dependencies) > 200:
        raise _bad("manifest.freight: too many dependencies")
    meta["dependencies"] = dependencies
    return meta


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
    duplicates, more than MAX_PACKAGE_FILES files and more than
    MAX_PACKAGE_BYTES of content.
    """
    try:
        tar = tarfile.open(fileobj=io.BytesIO(data), mode="r:")
    except (tarfile.TarError, EOFError, ValueError):
        raise _bad("body is not a tar archive")
    files, total = {}, 0
    spelled = {}  # lower-case path -> path, so that each member is compared once
    try:
        for member in tar:
            if member.type not in (tarfile.REGTYPE, tarfile.AREGTYPE):
                raise _bad(f"archive member `{member.name}` is not a regular file; links and devices are rejected")
            _check_member_path(member.name)
            if member.name in files:
                raise _bad(f"archive member `{member.name}` appears twice")
            other = spelled.setdefault(member.name.lower(), member.name)
            if other != member.name:
                raise _bad(f"archive members `{other}` and `{member.name}` differ only in letter case")
            if len(files) >= MAX_PACKAGE_FILES:
                raise _bad(f"archive has more than {MAX_PACKAGE_FILES} files")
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


def _read_json(headers, body_reader, shape):
    length = _content_length(headers)
    if length > MAX_JSON_REQUEST_BYTES:
        raise DepotError(413, "request is too large")
    try:
        request = json.loads(_read_exact(body_reader, length).decode("utf-8"))
    except (UnicodeDecodeError, ValueError):
        raise _bad(f"body must be JSON: {shape}")
    if not isinstance(request, dict):
        raise _bad(f"body must be JSON: {shape}")
    return request


def _sha256_hex(data):
    return hashlib.sha256(data).hexdigest()


def _hash_password(password, salt):
    return hashlib.scrypt(password.encode("utf-8"), salt=salt, n=2**14, r=8, p=1, dklen=32).hex()


def check_password_rules(password):
    if not isinstance(password, str) or not MIN_PASSWORD_CHARS <= len(password) <= MAX_PASSWORD_CHARS:
        raise _bad(f"password must be {MIN_PASSWORD_CHARS} to {MAX_PASSWORD_CHARS} characters")


class Depot:
    """Storage and protocol logic. Thread-safe within one process."""

    def __init__(self, data_dir, token_limit=5, publish_limit=20, clock=time.monotonic, account_limit=5):
        self.data_dir = os.path.abspath(data_dir)
        self.packages_dir = os.path.join(self.data_dir, "packages")
        os.makedirs(self.packages_dir, exist_ok=True)
        self._write_lock = threading.RLock()
        self._rate_lock = threading.Lock()
        # bucket -> (attempts, window in seconds)
        self._limits = {
            "tokens": (token_limit, 60.0),
            "publish": (publish_limit, 60.0),
            "accounts": (account_limit, 3600.0),
            "login": (10, 60.0),
            "change": (60, 60.0),
        }
        self._hits = {}
        self._clock = clock

    # ---- storage helpers -------------------------------------------------

    def _path(self, *parts):
        return os.path.join(self.data_dir, *parts)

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

    @contextlib.contextmanager
    def _writing(self):
        """Hold the process lock and, on Unix, the data directory's file lock."""
        with self._write_lock:
            if fcntl is None:
                yield
                return
            with open(self._path(".lock"), "a") as handle:
                fcntl.flock(handle, fcntl.LOCK_EX)
                try:
                    yield
                finally:
                    fcntl.flock(handle, fcntl.LOCK_UN)

    def _index(self, name):
        return self._load_json(os.path.join(self._package_dir(name), "index.json"), None)

    def _save_index(self, name, index):
        os.makedirs(self._package_dir(name), exist_ok=True)
        self._write_json(os.path.join(self._package_dir(name), "index.json"), index)
        catalog = self._catalog_locked()
        summary = self._summary(index)
        if summary is None:
            catalog.pop(name, None)
        else:
            catalog[name] = summary
        self._write_json(self._path("catalog.json"), catalog)

    @staticmethod
    def _live(index):
        return [entry for entry in index.get("versions", []) if not entry.get("removed")]

    def _summary(self, index):
        live = self._live(index)
        if not live:
            return None
        usable = [entry for entry in live if not entry.get("yanked")]
        latest = max(usable or live, key=lambda e: _semver_key(e["version"]))
        return {
            "name": index["name"],
            "owners": list(index.get("owners", [])),
            "created": index.get("created", live[0]["published"]),
            "updated": max(entry["published"] for entry in live),
            "latest": latest["version"],
            "yanked": not usable,
            "description": latest.get("description", ""),
            "keywords": latest.get("keywords", []),
            "license": latest.get("license", ""),
            "versions": len(live),
        }

    def _catalog_locked(self):
        catalog = self._load_json(self._path("catalog.json"), None)
        if catalog is None:
            catalog = {}
            for name in sorted(os.listdir(self.packages_dir)):
                index = self._index(name) if NAME_RE.fullmatch(name) else None
                summary = self._summary(index) if index else None
                if summary:
                    catalog[name] = summary
        return catalog

    def rebuild_catalog(self):
        with self._writing():
            with contextlib.suppress(FileNotFoundError):
                os.remove(self._path("catalog.json"))
            catalog = self._catalog_locked()
            self._write_json(self._path("catalog.json"), catalog)
        return len(catalog)

    def catalog(self):
        """{name: summary} of every package that has a version."""
        catalog = self._load_json(self._path("catalog.json"), None)
        if catalog is None:
            with self._writing():
                catalog = self._catalog_locked()
                self._write_json(self._path("catalog.json"), catalog)
        return catalog

    def downloads(self):
        """{name: {version: archive downloads}}."""
        return self._load_json(self._path("downloads.json"), {})

    # ---- rate limiting ---------------------------------------------------

    def _rate_limit(self, bucket, client):
        """Count one attempt for `client`; refuse once the window is full."""
        limit, window_seconds = self._limits[bucket]
        now = self._clock()
        with self._rate_lock:
            if len(self._hits) > MAX_TRACKED_CLIENTS:
                for key in [k for k, q in self._hits.items() if not q or now - q[-1] >= 3600.0]:
                    del self._hits[key]
            window = self._hits.setdefault((bucket, client), deque())
            while window and now - window[0] >= window_seconds:
                window.popleft()
            if len(window) >= limit:
                wait = "a minute" if window_seconds <= 60 else "an hour"
                raise DepotError(
                    429,
                    f"rate limit exceeded; wait {wait} and try again",
                    {"Retry-After": str(int(window_seconds))},
                )
            window.append(now)

    rate_limit = _rate_limit

    # ---- accounts --------------------------------------------------------------

    def _accounts(self):
        return self._load_json(self._path("accounts.json"), {})

    def account(self, name):
        """The public record of an account, or None."""
        record = self._accounts().get(name) if isinstance(name, str) else None
        if record is None:
            return None
        return {"name": record["name"], "created": record["created"], "disabled": bool(record.get("disabled"))}

    def create_account(self, name, password, reserved_ok=False):
        if not isinstance(name, str) or not ACCOUNT_RE.fullmatch(name):
            raise _bad("account name must be 3 to 32 lowercase letters, digits or `-`, starting with a letter")
        if name in RESERVED_ACCOUNTS and not reserved_ok:
            raise DepotError(409, f"the account name `{name}` is not available")
        check_password_rules(password)
        salt = secrets.token_bytes(16)
        digest = _hash_password(password, salt)
        with self._writing():
            accounts = self._accounts()
            if name in accounts:
                raise DepotError(409, f"the account name `{name}` is not available")
            accounts[name] = {"name": name, "salt": salt.hex(), "hash": digest, "created": _now()}
            self._write_json(self._path("accounts.json"), accounts)
        return name

    def verify_login(self, name, password, client_ip="local"):
        """The account name when `password` is right; otherwise 401."""
        self._rate_limit("login", client_ip)
        if isinstance(name, str) and ACCOUNT_RE.fullmatch(name):
            self._rate_limit("login", "account:" + name)
        record = self._accounts().get(name) if isinstance(name, str) else None
        ok = isinstance(password, str) and len(password) <= MAX_PASSWORD_CHARS
        # Hash even when the account is unknown, so both cases take as long.
        salt = bytes.fromhex(record["salt"]) if record else b"\0" * 16
        digest = _hash_password(password if ok else "", salt)
        if not record or not ok or not hmac.compare_digest(digest, record["hash"]):
            raise DepotError(401, "wrong account name or password")
        if record.get("disabled"):
            raise DepotError(403, "this account is disabled")
        return record["name"]

    def set_password(self, name, new_password, revoke_tokens=False):
        check_password_rules(new_password)
        salt = secrets.token_bytes(16)
        digest = _hash_password(new_password, salt)
        with self._writing():
            accounts = self._accounts()
            if name not in accounts:
                raise DepotError(404, f"no account named `{name}`")
            accounts[name]["salt"] = salt.hex()
            accounts[name]["hash"] = digest
            self._write_json(self._path("accounts.json"), accounts)
            if revoke_tokens:
                self._drop_tokens(name)

    def set_disabled(self, name, disabled):
        with self._writing():
            accounts = self._accounts()
            if name not in accounts:
                raise DepotError(404, f"no account named `{name}`")
            accounts[name]["disabled"] = bool(disabled)
            self._write_json(self._path("accounts.json"), accounts)
            if disabled:
                self._drop_tokens(name)

    # ---- tokens ------------------------------------------------------------------

    def _tokens(self):
        return self._load_json(self._path("tokens.json"), {})

    def _drop_tokens(self, account):
        tokens = self._tokens()
        kept = {digest: record for digest, record in tokens.items() if record.get("account") != account}
        self._write_json(self._path("tokens.json"), kept)

    @staticmethod
    def _public_token(record):
        return {
            "id": record["id"],
            "name": record["name"],
            "created": record["created"],
            "expires": record.get("expires"),
            "last_used": record.get("last_used"),
        }

    def issue_token(self, account, label, expires_days=None):
        """A new token for `account`: (the token, its public record). Shown once."""
        if not isinstance(label, str) or not TOKEN_LABEL_RE.fullmatch(label):
            raise _bad("name must be 1 to 64 printable ASCII characters")
        expires = None
        if expires_days is not None:
            if isinstance(expires_days, bool) or not isinstance(expires_days, int) or not 1 <= expires_days <= 3650:
                raise _bad("expires_days must be a whole number of days from 1 to 3650")
            expires = _stamp(datetime.datetime.now(datetime.timezone.utc) + datetime.timedelta(days=expires_days))
        token = "trn_" + secrets.token_urlsafe(32)
        record = {
            "id": secrets.token_hex(8),
            "account": account,
            "name": label,
            "created": _now(),
            "expires": expires,
            "last_used": None,
        }
        with self._writing():
            tokens = self._tokens()
            now = _now()
            # Expired tokens are dropped here, so they do not count against the limit.
            tokens = {d: r for d, r in tokens.items() if not r.get("expires") or r["expires"] > now}
            if sum(1 for r in tokens.values() if r.get("account") == account) >= MAX_TOKENS_PER_ACCOUNT:
                raise DepotError(409, f"an account can hold {MAX_TOKENS_PER_ACCOUNT} tokens; revoke one first")
            tokens[_sha256_hex(token.encode("ascii"))] = record
            self._write_json(self._path("tokens.json"), tokens)
        return token, self._public_token(record)

    def list_tokens(self, account):
        now = _now()
        mine = [
            self._public_token(record)
            for record in self._tokens().values()
            if record.get("account") == account and (not record.get("expires") or record["expires"] > now)
        ]
        return sorted(mine, key=lambda record: record["created"])

    def revoke_token(self, account, token_id):
        with self._writing():
            tokens = self._tokens()
            for digest, record in tokens.items():
                if record.get("account") == account and record["id"] == token_id:
                    del tokens[digest]
                    self._write_json(self._path("tokens.json"), tokens)
                    return
        raise DepotError(404, "no such token")

    def _account_of(self, headers):
        """The account of the request's bearer token."""
        match = BEARER_RE.fullmatch(headers.get("authorization", ""))
        if match is None:
            raise DepotError(401, "missing or malformed `Authorization: Bearer <token>` header")
        digest = _sha256_hex(match.group(1).encode("ascii"))
        record = self._tokens().get(digest)
        if record is None or "account" not in record:
            raise DepotError(401, "unknown token")
        now = _now()
        if record.get("expires") and record["expires"] <= now:
            raise DepotError(401, "this token has expired")
        account = self._accounts().get(record["account"])
        if account is None or account.get("disabled"):
            raise DepotError(401, "unknown token")
        if (record.get("last_used") or "")[:10] != now[:10]:
            with self._writing():
                tokens = self._tokens()
                if digest in tokens:
                    tokens[digest]["last_used"] = now
                    self._write_json(self._path("tokens.json"), tokens)
        return record["account"]

    # ---- packages ----------------------------------------------------------------

    def package(self, name):
        """The stored index of a package with its removed versions left out, or None."""
        index = self._index(name) if NAME_RE.fullmatch(name) else None
        if index is None:
            return None
        index = dict(index)
        index["versions"] = sorted(self._live(index), key=lambda e: _semver_key(e["version"]))
        if not index["versions"]:
            return None
        return index

    def _owned(self, name, account):
        """The index of `name`, which `account` must own. Call with the lock held."""
        index = self._index(name)
        if index is None or not self._live(index):
            raise DepotError(404, f"package `{name}` is not in the registry")
        if account not in index.get("owners", []):
            raise DepotError(403, f"package `{name}` belongs to another publisher; only its owners can change it")
        return index

    @staticmethod
    def _entry(index, name, version):
        for entry in index["versions"]:
            if entry["version"] == version and not entry.get("removed"):
                return entry
        raise DepotError(404, f"`{name}` {version} is not in the registry")

    def publish_archive(self, account, name, version, data):
        """Store `data` as `name` `version` for `account`. Returns the archive sha256."""
        if name.lower() in RESERVED_NAMES:
            raise _bad(f"the package name `{name}` is reserved")
        files = parse_archive(data)
        try:
            manifest_text = files["manifest.freight"].decode("utf-8")
        except UnicodeDecodeError:
            raise _bad("manifest.freight is not UTF-8")
        fields = manifest_fields(manifest_text)
        if "name" not in fields or "version" not in fields:
            raise _bad("manifest.freight must declare `name` and `version`")
        if fields["name"] != name or fields["version"] != version:
            raise _bad(
                f"manifest.freight declares `{fields['name']}` {fields['version']}, "
                f"but the request is for `{name}` {version}"
            )
        meta = package_metadata(fields)
        digest = _sha256_hex(data)
        with self._writing():
            # Compared with the names on disk before the index is read: on a
            # file system that ignores case, `Geo-X` would otherwise open the
            # index of `geo-x` and be taken for that package.
            for other in os.listdir(self.packages_dir):
                if other != name and normalized(other) == normalized(name):
                    raise DepotError(
                        409, f"the name `{name}` is too close to the existing package `{other}`; choose another"
                    )
            index = self._index(name)
            if index is None:
                index = {"name": name, "owners": [account], "created": _now(), "versions": []}
            elif index.get("blocked"):
                raise DepotError(403, f"the package name `{name}` is not available")
            elif account not in index.get("owners", []):
                raise DepotError(403, f"package `{name}` belongs to another publisher; only its owners can publish")
            if any(entry["version"] == version for entry in index["versions"]):
                raise DepotError(409, f"`{name}` {version} is already published; published versions cannot change")
            os.makedirs(self._package_dir(name), exist_ok=True)
            self._write_bytes(os.path.join(self._package_dir(name), f"{version}.tar"), data)
            entry = {
                "version": version,
                "sha256": digest,
                "published": _now(),
                "publisher": account,
                "yanked": False,
                "size": len(data),
                "files": sorted([path, len(content)] for path, content in files.items()),
            }
            entry.update(meta)
            index["versions"].append(entry)
            self._save_index(name, index)
        return digest

    def set_readme(self, account, name, version, text):
        if "\x00" in text:
            raise _bad("the README must be text")
        with self._writing():
            index = self._owned(name, account)
            entry = self._entry(index, name, version)
            self._write_bytes(os.path.join(self._package_dir(name), f"{version}.readme"), text.encode("utf-8"))
            entry["readme"] = True
            self._save_index(name, index)

    def readme(self, name, version):
        """The README text of a version, or None."""
        if not NAME_RE.fullmatch(name) or not VERSION_RE.fullmatch(version):
            return None
        try:
            with open(os.path.join(self._package_dir(name), f"{version}.readme"), "r", encoding="utf-8") as handle:
                return handle.read()
        except (FileNotFoundError, UnicodeDecodeError):
            return None

    def archive(self, name, version):
        """The archive bytes of a version, or None."""
        if not NAME_RE.fullmatch(name) or not VERSION_RE.fullmatch(version):
            return None
        try:
            with open(os.path.join(self._package_dir(name), f"{version}.tar"), "rb") as handle:
                return handle.read()
        except FileNotFoundError:
            return None

    def set_yanked(self, account, name, version, yanked):
        with self._writing():
            index = self._owned(name, account)
            entry = self._entry(index, name, version)
            entry["yanked"] = bool(yanked)
            self._save_index(name, index)

    def add_owner(self, account, name, new_owner):
        with self._writing():
            index = self._owned(name, account)
            record = self._accounts().get(new_owner) if isinstance(new_owner, str) else None
            if record is None or record.get("disabled"):
                raise DepotError(404, f"no account named `{new_owner}`")
            if new_owner not in index["owners"]:
                if len(index["owners"]) >= MAX_OWNERS:
                    raise DepotError(409, f"a package can have {MAX_OWNERS} owners")
                index["owners"].append(new_owner)
                self._save_index(name, index)
            return list(index["owners"])

    def remove_owner(self, account, name, owner):
        with self._writing():
            index = self._owned(name, account)
            if owner not in index["owners"]:
                raise DepotError(404, f"`{owner}` is not an owner of `{name}`")
            if len(index["owners"]) == 1:
                raise DepotError(409, f"`{owner}` is the only owner of `{name}`; add another owner first")
            index["owners"].remove(owner)
            self._save_index(name, index)
            return list(index["owners"])

    def remove_version(self, name, version):
        """Operator action: take a version down. Its number stays used."""
        with self._writing():
            index = self._index(name)
            if index is None:
                raise DepotError(404, f"package `{name}` is not in the registry")
            entry = self._entry(index, name, version)
            entry["removed"] = True
            for suffix in ("tar", "readme"):
                with contextlib.suppress(FileNotFoundError):
                    os.remove(os.path.join(self._package_dir(name), f"{version}.{suffix}"))
            self._save_index(name, index)

    def remove_package(self, name):
        """Operator action: take every version down and keep the name unavailable."""
        with self._writing():
            index = self._index(name)
            if index is None:
                raise DepotError(404, f"package `{name}` is not in the registry")
            for entry in index["versions"]:
                entry["removed"] = True
                for suffix in ("tar", "readme"):
                    with contextlib.suppress(FileNotFoundError):
                        os.remove(os.path.join(self._package_dir(name), f"{entry['version']}.{suffix}"))
            index["blocked"] = True
            self._save_index(name, index)

    def count_download(self, name, version):
        with self._writing():
            counts = self.downloads()
            per_version = counts.setdefault(name, {})
            per_version[version] = per_version.get(version, 0) + 1
            self._write_json(self._path("downloads.json"), counts)

    def package_document(self, name):
        """Everything public about a package, as the API and the website show it."""
        index = self.package(name)
        if index is None:
            raise DepotError(404, f"package `{name}` is not in the registry")
        counts = self.downloads().get(name, {})
        summary = self._summary(index)
        versions = []
        for entry in index["versions"]:
            versions.append(
                {
                    "version": entry["version"],
                    "sha256": entry["sha256"],
                    "published": entry["published"],
                    "publisher": entry.get("publisher", ""),
                    "yanked": bool(entry.get("yanked")),
                    "size": entry.get("size", 0),
                    "downloads": counts.get(entry["version"], 0),
                    "description": entry.get("description", ""),
                    "license": entry.get("license", ""),
                    "repository": entry.get("repository", ""),
                    "homepage": entry.get("homepage", ""),
                    "keywords": entry.get("keywords", []),
                    "dependencies": entry.get("dependencies", {}),
                    "files": entry.get("files", []),
                    "readme": bool(entry.get("readme")),
                }
            )
        return {
            "name": name,
            "owners": list(index.get("owners", [])),
            "created": summary["created"],
            "updated": summary["updated"],
            "latest": summary["latest"],
            "downloads": sum(counts.get(entry["version"], 0) for entry in index["versions"]),
            "versions": versions,
        }

    def search(self, query="", sort="relevance", page=1, per_page=20):
        """Packages matching every word of `query`.

        A word matches a package when it is part of the name, the description
        or a keyword. `keyword:<word>` and `owner:<account>` match exactly.
        """
        words = [word for word in query.lower().split() if word][:10]
        counts = self.downloads()
        found = []
        for name, summary in self.catalog().items():
            lowered = name.lower()
            description = summary.get("description", "").lower()
            keywords = summary.get("keywords", [])
            score = 0
            for word in words:
                if word.startswith("keyword:"):
                    gain = 30 if word[8:] in keywords else 0
                elif word.startswith("owner:"):
                    gain = 30 if word[6:] in summary.get("owners", []) else 0
                elif word == lowered or normalized(word) == normalized(lowered):
                    gain = 100
                elif lowered.startswith(word):
                    gain = 60
                elif word in lowered:
                    gain = 40
                elif word in keywords:
                    gain = 30
                elif word in description:
                    gain = 10
                else:
                    gain = 0
                if gain == 0:
                    score = -1
                    break
                score += gain
            if score < 0:
                continue
            item = dict(summary)
            item["downloads"] = sum(counts.get(name, {}).values())
            found.append((score, item))
        if sort == "downloads":
            found.sort(key=lambda pair: (-pair[1]["downloads"], pair[1]["name"].lower()))
        elif sort == "recent" or (sort == "relevance" and not words):
            found.sort(key=lambda pair: pair[1]["updated"], reverse=True)
        elif sort == "name":
            found.sort(key=lambda pair: pair[1]["name"].lower())
        else:
            found.sort(key=lambda pair: (-pair[0], -pair[1]["downloads"], pair[1]["name"].lower()))
        per_page = max(1, min(int(per_page), 100))
        pages = max(1, -(-len(found) // per_page))
        page = max(1, min(int(page), pages))
        chunk = found[(page - 1) * per_page: page * per_page]
        return {
            "query": query,
            "sort": sort,
            "total": len(found),
            "page": page,
            "pages": pages,
            "packages": [item for _, item in chunk],
        }

    def stats(self):
        catalog = self.catalog()
        counts = self.downloads()
        return {
            "packages": len(catalog),
            "versions": sum(summary["versions"] for summary in catalog.values()),
            "downloads": sum(sum(per_version.values()) for per_version in counts.values()),
        }

    # ---- endpoints -----------------------------------------------------------

    def api_create_account(self, client_ip, headers, body_reader):
        request = _read_json(headers, body_reader, '{"name": "...", "password": "..."}')
        self._rate_limit("accounts", client_ip)
        name = self.create_account(request.get("name"), request.get("password"))
        return _json_response(201, {"name": name})

    def api_create_token(self, client_ip, headers, body_reader):
        self._rate_limit("tokens", client_ip)
        request = _read_json(headers, body_reader, '{"account": "...", "password": "...", "name": "..."}')
        label = request.get("name")
        if not isinstance(label, str) or not TOKEN_LABEL_RE.fullmatch(label):
            raise _bad("name must be 1 to 64 printable ASCII characters")
        if "account" not in request or "password" not in request:
            raise _bad(
                "a token belongs to an account: send `account` and `password` with the token `name`, "
                "or create the token on the registry's website"
            )
        account = self.verify_login(request.get("account"), request.get("password"), client_ip)
        token, record = self.issue_token(account, label, request.get("expires_days"))
        record["token"] = token
        record["account"] = account
        return _json_response(201, record)

    def api_index(self, name):
        index = self.package(name)
        if index is None:
            raise DepotError(404, f"package `{name}` is not in the registry")
        return _json_response(
            200,
            {
                "name": name,
                "versions": [
                    {"version": e["version"], "sha256": e["sha256"], "yanked": bool(e.get("yanked"))}
                    for e in index["versions"]
                ],
            },
        )

    def api_archive(self, name, version):
        data = self.archive(name, version)
        if data is None:
            raise DepotError(404, f"`{name}` {version} is not in the registry")
        self.count_download(name, version)
        headers = {
            "Content-Type": "application/x-tar",
            "Content-Length": str(len(data)),
            "Cache-Control": "public, max-age=31536000, immutable",
            "X-Content-Type-Options": "nosniff",
        }
        return 200, headers, data

    def api_publish(self, name, version, client_ip, headers, body_reader):
        self._rate_limit("publish", client_ip)
        account = self._account_of(headers)
        length = _content_length(headers)
        if length > MAX_PACKAGE_BYTES:
            raise DepotError(413, "package archive is larger than 10 MiB")
        data = _read_exact(body_reader, length)
        digest = self.publish_archive(account, name, version, data)
        return _json_response(201, {"name": name, "version": version, "sha256": digest})

    def api_set_readme(self, name, version, client_ip, headers, body_reader):
        self._rate_limit("publish", client_ip)
        account = self._account_of(headers)
        length = _content_length(headers)
        if length > MAX_README_BYTES:
            raise DepotError(413, "the README is larger than 256 KiB")
        try:
            text = _read_exact(body_reader, length).decode("utf-8")
        except UnicodeDecodeError:
            raise _bad("the README is not UTF-8")
        self.set_readme(account, name, version, text)
        return _json_response(200, {"name": name, "version": version, "readme": True})

    def api_readme(self, name, version):
        text = self.readme(name, version)
        if text is None:
            raise DepotError(404, f"`{name}` {version} has no README")
        body = text.encode("utf-8")
        headers = {
            "Content-Type": "text/plain; charset=utf-8",
            "Content-Length": str(len(body)),
            "Cache-Control": "no-store",
            "X-Content-Type-Options": "nosniff",
        }
        return 200, headers, body

    def api_search(self, query):
        params = urllib.parse.parse_qs(query, keep_blank_values=True)

        def number(key, default):
            raw = params.get(key, [str(default)])[0]
            if not re.fullmatch(r"[0-9]{1,6}", raw):
                raise _bad(f"`{key}` must be a number")
            return int(raw)

        sort = params.get("sort", ["relevance"])[0]
        if sort not in SORTS:
            raise _bad("`sort` must be one of " + ", ".join(SORTS))
        text = params.get("q", [""])[0]
        if len(text) > 200:
            raise _bad("the query is too long")
        return _json_response(200, self.search(text, sort, number("page", 1), number("per_page", 20)))

    # ---- routing -------------------------------------------------------------

    @staticmethod
    def _method(method, *allowed):
        if method not in allowed:
            raise DepotError(405, "use " + " or ".join(allowed), {"Allow": ", ".join(allowed)})

    def dispatch(self, method, path, headers, body_reader, client_ip):
        route, _, query = path.partition("?")
        if not route.startswith(API_PREFIX):
            raise DepotError(404, "not found")
        parts = route[len(API_PREFIX):].split("/")
        if parts == ["accounts"]:
            self._method(method, "POST")
            return self.api_create_account(client_ip, headers, body_reader)
        if parts[0] == "tokens":
            if len(parts) == 1:
                self._method(method, "POST", "GET")
                if method == "POST":
                    return self.api_create_token(client_ip, headers, body_reader)
                return _json_response(200, {"tokens": self.list_tokens(self._account_of(headers))})
            if len(parts) == 2 and TOKEN_ID_RE.fullmatch(parts[1]):
                self._method(method, "DELETE")
                self._rate_limit("change", client_ip)
                self.revoke_token(self._account_of(headers), parts[1])
                return _json_response(200, {"revoked": parts[1]})
            raise DepotError(404, "not found")
        if parts == ["search"]:
            self._method(method, "GET")
            return self.api_search(query)
        if parts == ["stats"]:
            self._method(method, "GET")
            return _json_response(200, self.stats())
        if not 1 <= len(parts) <= 3:
            raise DepotError(404, "not found")
        name = parts[0]
        if not NAME_RE.fullmatch(name):
            raise _bad("invalid package name: 1 to 64 letters, digits, `-` or `_`, starting with a letter or digit")
        if len(parts) == 1:
            self._method(method, "GET")
            return _json_response(200, self.package_document(name))
        leaf = parts[1]
        if len(parts) == 2:
            if leaf == "index" or leaf.endswith(".tar"):
                self._method(method, "GET")
                if leaf == "index":
                    return self.api_index(name)
                version = leaf[: -len(".tar")]
                if not VERSION_RE.fullmatch(version):
                    raise _bad("version must be major.minor.patch")
                return self.api_archive(name, version)
            if leaf == "owners":
                self._method(method, "GET")
                index = self.package(name)
                if index is None:
                    raise DepotError(404, f"package `{name}` is not in the registry")
                return _json_response(200, {"name": name, "owners": list(index.get("owners", []))})
            if method == "PUT":
                if not VERSION_RE.fullmatch(leaf):
                    raise _bad("version must be major.minor.patch with no leading zeros")
                return self.api_publish(name, leaf, client_ip, headers, body_reader)
            if VERSION_RE.fullmatch(leaf):
                raise DepotError(405, "use PUT to publish", {"Allow": "PUT"})
            raise DepotError(404, "not found")
        action = parts[2]
        if leaf == "owners":
            self._method(method, "PUT", "DELETE")
            self._rate_limit("change", client_ip)
            account = self._account_of(headers)
            if method == "PUT":
                owners = self.add_owner(account, name, action)
            else:
                owners = self.remove_owner(account, name, action)
            return _json_response(200, {"name": name, "owners": owners})
        if not VERSION_RE.fullmatch(leaf):
            raise _bad("version must be major.minor.patch")
        if action == "readme":
            self._method(method, "GET", "PUT")
            if method == "GET":
                return self.api_readme(name, leaf)
            return self.api_set_readme(name, leaf, client_ip, headers, body_reader)
        if action == "yank":
            self._method(method, "POST", "DELETE")
            self._rate_limit("change", client_ip)
            self.set_yanked(self._account_of(headers), name, leaf, method == "POST")
            return _json_response(200, {"name": name, "version": leaf, "yanked": method == "POST"})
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

    return {
        "token_limit": read("DEPOT_RATE_TOKENS_PER_MINUTE", 5),
        "publish_limit": read("DEPOT_RATE_PUBLISH_PER_MINUTE", 20),
        "account_limit": read("DEPOT_RATE_ACCOUNTS_PER_HOUR", 5),
    }


_DEFAULT_DEPOT = None
_DEFAULT_LOCK = threading.Lock()


def default_depot():
    """The process-wide Depot, configured from the environment on first use."""
    global _DEFAULT_DEPOT
    with _DEFAULT_LOCK:
        if _DEFAULT_DEPOT is None:
            data_dir = os.environ.get("DEPOT_DATA_DIR") or "depot-data"
            _DEFAULT_DEPOT = Depot(data_dir, **_limits_from_env())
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


def client_address(handler):
    """The client address of a request: the proxy's header when one is configured."""
    header = os.environ.get("DEPOT_CLIENT_IP_HEADER", "").strip()
    if header:
        value = (handler.headers.get(header) or "").split(",")[0].strip()
        if value and len(value) <= 64 and all(ch.isalnum() or ch in ".:" for ch in value):
            return value
    return handler.client_address[0]


class _Handler(BaseHTTPRequestHandler):
    server_version = "TrainDepot/2.0"
    sys_version = ""
    timeout = 30  # seconds a client may stall while sending a request

    def _serve(self):
        status, headers, body = self.server.responder(
            self.command,
            self.path,
            self.headers,
            self.rfile,
            client_ip=client_address(self),
            depot=self.server.depot,
        )
        self.send_response(status)
        for key, value in headers.items():
            for line in value if isinstance(value, list) else [value]:
                self.send_header(key, line)
        self.end_headers()
        if self.command != "HEAD":
            self.wfile.write(body)
        if self.headers.get("Content-Length", "0") != "0":
            self._linger()

    def _linger(self):
        """Read and drop what is left of a refused upload, for two seconds at
        most: closing on unread data resets the connection, and the client may
        lose the answer."""
        try:
            self.wfile.flush()
            self.connection.shutdown(socket.SHUT_WR)
            deadline = time.monotonic() + 2
            while (left := deadline - time.monotonic()) > 0:
                self.connection.settimeout(left)
                if not self.connection.recv(65536):
                    break
        except OSError:
            pass  # the client is gone

    do_GET = _serve
    do_PUT = _serve
    do_POST = _serve
    do_DELETE = _serve

    def log_message(self, fmt, *args):
        sys.stderr.write("depot %s %s\n" % (self.address_string(), fmt % args))


class DepotHTTPServer(ThreadingHTTPServer):
    daemon_threads = True


def make_server(host, port, depot, responder=handle):
    """A standalone server; use port 0 to pick a free port."""
    server = DepotHTTPServer((host, port), _Handler)
    server.depot = depot
    server.responder = responder
    return server


def _new_password(prompt_name):
    if not sys.stdin.isatty():
        return sys.stdin.readline().rstrip("\r\n")
    first = getpass.getpass(f"New password for {prompt_name}: ")
    if getpass.getpass("Again: ") != first:
        raise SystemExit("the passwords differ")
    return first


def admin(depot, args):
    """Operator commands, run on the machine that holds the data directory."""
    usage = (
        "admin commands:\n"
        "  list-accounts\n"
        "  create-account <account>       (reads the password; reserved names are allowed)\n"
        "  reset-password <account>       (reads the new password; revokes the account's tokens)\n"
        "  disable-account <account>      (refuses its logins and revokes its tokens)\n"
        "  enable-account <account>\n"
        "  remove-version <name> <version>   (takes a version down; the number stays used)\n"
        "  remove-package <name>             (takes every version down; the name stays unavailable)\n"
        "  rebuild-catalog\n"
        "A password is read from the terminal, or from the first line of standard input."
    )
    try:
        if args == ["list-accounts"]:
            for name, record in sorted(depot._accounts().items()):
                print(name, record["created"], "disabled" if record.get("disabled") else "")
        elif len(args) == 2 and args[0] == "create-account":
            depot.create_account(args[1], _new_password(args[1]), reserved_ok=True)
            print(f"created the account {args[1]}")
        elif len(args) == 2 and args[0] == "reset-password":
            depot.set_password(args[1], _new_password(args[1]), revoke_tokens=True)
            print(f"password of {args[1]} changed; its tokens are revoked")
        elif len(args) == 2 and args[0] in ("disable-account", "enable-account"):
            depot.set_disabled(args[1], args[0] == "disable-account")
            print(f"{args[1]}: {args[0][:-8]}d")
        elif len(args) == 3 and args[0] == "remove-version":
            depot.remove_version(args[1], args[2])
            print(f"removed {args[1]} {args[2]}")
        elif len(args) == 2 and args[0] == "remove-package":
            depot.remove_package(args[1])
            print(f"removed every version of {args[1]}")
        elif args == ["rebuild-catalog"]:
            print(f"{depot.rebuild_catalog()} packages")
        else:
            raise SystemExit(usage)
    except DepotError as err:
        raise SystemExit(f"error: {err.message}")


def main(argv=None, responder=handle, description="Train Depot registry server."):
    parser = argparse.ArgumentParser(description=description)
    parser.add_argument("--host", default="127.0.0.1")
    parser.add_argument("--port", type=int, default=8080)
    parser.add_argument("--data-dir", default=None, help="storage directory (default: $DEPOT_DATA_DIR or ./depot-data)")
    parser.add_argument("command", nargs="*", help="`admin <command> ...` runs an operator command instead of serving")
    args = parser.parse_args(argv)
    depot = Depot(args.data_dir or os.environ.get("DEPOT_DATA_DIR") or "depot-data", **_limits_from_env())
    if args.command:
        if args.command[0] != "admin":
            parser.error("the only command is `admin`")
        return admin(depot, args.command[1:])
    server = make_server(args.host, args.port, depot, responder)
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
