#!/usr/bin/env python3
"""The Depot website: package pages, search and accounts (Python 3 standard library only).

It serves HTML under /depot/ and passes /depot/api/v1/ to scripts/depot_server.py,
so one process is the whole registry:

    /depot/                              front page: search, new and popular packages
    /depot/search?q=&sort=&page=         search results
    /depot/p/<name>[/<version>]          a package: README, versions, dependencies, files
    /depot/p/<name>/<version>/file/<path>  one source file of a version
    /depot/u/<account>                   the packages of an account
    /depot/account                       sign in, create an account, tokens, password
    /depot/help                          how to use and publish packages
    /depot/static/depot.css, depot.js    the pages' style sheet and script

Run it:

    python scripts/depot_web.py --host 127.0.0.1 --port 8080 --data-dir ./depot-data

It takes the options, the environment variables and the `admin` commands of
depot_server.py, and these of its own:

    DEPOT_SECURE_COOKIES    set to 1 when the site is served over HTTPS, so the
                            session cookie is sent over HTTPS only
    DEPOT_SITE_URL          the public address, shown in examples
                            (default https://trainlang.xyz)

Pages are rendered on the server without inline script or style, so they work
under a strict Content-Security-Policy. README files are Markdown; they are
rendered by `render_markdown`, which escapes all HTML and links only to
http, https and mailto addresses. Signing in sets a session cookie
(HttpOnly, SameSite=Strict); every form that changes something carries the
session's CSRF token. Sessions are kept in memory, so a restart signs
everyone out.
"""

import functools
import hashlib
import html
import os
import re
import secrets
import sys
import threading
import time
import traceback
import urllib.parse

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import depot_server  # noqa: E402
from depot_server import DepotError  # noqa: E402

PREFIX = "/depot"
STATIC_DIR = os.path.join(os.path.dirname(os.path.abspath(__file__)), "depot_static")
SESSION_COOKIE = "depot_session"
SESSION_SECONDS = 14 * 24 * 3600
MAX_SESSIONS = 20000
MAX_FORM_BYTES = 8192
MAX_SHOWN_FILE_BYTES = 512 * 1024
SITE_URL = (os.environ.get("DEPOT_SITE_URL") or "https://trainlang.xyz").rstrip("/")
CSP = (
    "default-src 'none'; style-src 'self' https://fonts.googleapis.com; font-src https://fonts.gstatic.com; "
    "script-src 'self'; img-src 'self' data:; form-action 'self'; base-uri 'none'; frame-ancestors 'none'"
)
NOTICES = {
    "signed-out": "You are signed out.",
    "welcome": "Your account is ready. Create a token below, then run `train login <token>`.",
    "revoked": "The token is revoked.",
    "password": "Your password is changed. Other sessions are signed out.",
    "yanked": "The version is yanked.",
    "unyanked": "The version is no longer yanked.",
    "owner-added": "The owner is added.",
    "owner-removed": "The owner is removed.",
}

esc = html.escape


# ---- Markdown ---------------------------------------------------------------------

# Anyone can publish a README and every view renders it, so the work must grow
# with the length of the text only: no pattern may have two neighbouring parts
# that match the same characters, and spans have a greatest length.
_FENCE_RE = re.compile(r" {0,3}(`{3,}|~{3,})\s*([A-Za-z0-9_+-]*)$")
_HEADING_RE = re.compile(r" {0,3}(#{1,6})\s+(.*)$")
_RULE_RE = re.compile(r" {0,3}([-*_])( *\1){2,} *$")
_ITEM_RE = re.compile(r"( {0,3})([-*+]|[0-9]{1,9}[.)])( +)(.*)$")
_TABLE_RULE_RE = re.compile(r":?-+:?")
_LINK_RE = re.compile(r"(!?)\[([^\]\n]{1,300})\]\(\s*([^()\s]{1,500})(?:\s+&quot;[^\n]{0,300}?&quot;)?\s*\)")
_AUTOLINK_RE = re.compile(r"(?<![\w/\x00])(https?://[^\s<>\x00]{3,300})")
_SAFE_TARGET_RE = re.compile(r"(https?://|mailto:)[^\s\x00]+$")


def _slug(text):
    return re.sub(r"[^a-z0-9]+", "-", text.lower()).strip("-")[:60]


def _inline(text):
    """Inline Markdown of one block. Everything is escaped first."""
    kept = []

    def keep(markup):
        kept.append(markup)
        return f"\x00{len(kept) - 1}\x00"

    def code(match):
        return keep("<code>" + esc(match.group(2).strip(), quote=True) + "</code>")

    text = text.replace("\x00", "")
    text = re.sub(r"(?<!`)(`{1,20})(?!`)(.{1,1000}?)(?<!`)\1(?!`)", code, text)
    text = esc(text, quote=True)

    def link(match):
        image, label, target = match.group(1), match.group(2), html.unescape(match.group(3))
        if target.startswith("#") and re.fullmatch(r"#[A-Za-z0-9_-]{1,80}", target):
            return keep(f'<a href="{esc(target)}">') + label + keep("</a>")
        if not _SAFE_TARGET_RE.match(target):
            return label
        opened = keep(f'<a href="{esc(target, quote=True)}" rel="nofollow noopener">')
        return opened + (label if not image else label + " (image)") + keep("</a>")

    text = _LINK_RE.sub(link, text)

    def autolink(match):
        target = html.unescape(match.group(1))
        tail = ""
        while target and target[-1] in ".,;:!?)":
            tail = target[-1] + tail
            target = target[:-1]
        if not _SAFE_TARGET_RE.match(target):
            return match.group(0)
        shown = esc(target, quote=True)
        return keep(f'<a href="{shown}" rel="nofollow noopener">{shown}</a>') + esc(tail)

    text = _AUTOLINK_RE.sub(autolink, text)
    text = re.sub(r"\*\*(?=\S)(.{1,500}?)(?<=\S)\*\*", r"<strong>\1</strong>", text)
    text = re.sub(r"(?<!\w)__(?=\S)(.{1,500}?)(?<=\S)__(?!\w)", r"<strong>\1</strong>", text)
    text = re.sub(r"\*(?=[^\s*])(.{1,500}?)(?<=[^\s*])\*", r"<em>\1</em>", text)
    text = re.sub(r"(?<!\w)_(?=[^\s_])(.{1,500}?)(?<=[^\s_])_(?!\w)", r"<em>\1</em>", text)
    text = re.sub(r"~~(?=\S)(.{1,500}?)(?<=\S)~~", r"<del>\1</del>", text)
    return re.sub(r"\x00([0-9]+)\x00", lambda m: kept[int(m.group(1))], text)


def _cells(line):
    line = line.strip()
    if line.startswith("|"):
        line = line[1:]
    if line.endswith("|") and not line.endswith("\\|"):
        line = line[:-1]
    return [cell.strip().replace("\\|", "|") for cell in re.split(r"(?<!\\)\|", line)]


def _table_rule(line):
    """Whether `line` is the `|---|:--:|` line under a table's header."""
    return all(_TABLE_RULE_RE.fullmatch(cell) for cell in _cells(line))


def _blocks(lines, depth, ids):
    out = []
    i, n = 0, len(lines)
    while i < n:
        line = lines[i]
        if not line.strip():
            i += 1
            continue
        fence = _FENCE_RE.match(line)
        if fence:
            mark = fence.group(1)
            body = []
            i += 1
            while i < n and not re.match(r" {0,3}" + re.escape(mark[0]) + "{" + str(len(mark)) + r",}\s*$", lines[i]):
                body.append(lines[i])
                i += 1
            i += 1
            out.append("<pre><code>" + esc("\n".join(body)) + "</code></pre>")
            continue
        heading = _HEADING_RE.match(line)
        if heading:
            level = min(len(heading.group(1)) + 1, 6)  # the page's own title is the h1
            title = heading.group(2).rstrip().rstrip("#").rstrip()
            slug = _slug(title)
            anchor = ""
            if slug and slug not in ids:
                ids.add(slug)
                anchor = f' id="{slug}"'
            out.append(f"<h{level}{anchor}>{_inline(title)}</h{level}>")
            i += 1
            continue
        if _RULE_RE.match(line):
            out.append("<hr>")
            i += 1
            continue
        if line.lstrip().startswith(">") and len(line) - len(line.lstrip()) <= 3:
            quote = []
            while i < n and lines[i].lstrip().startswith(">"):
                quote.append(re.sub(r"^ {0,3}> ?", "", lines[i]))
                i += 1
            inner = _blocks(quote, depth + 1, ids) if depth < 6 else esc("\n".join(quote))
            out.append("<blockquote>" + inner + "</blockquote>")
            continue
        item = _ITEM_RE.match(line)
        if item:
            ordered = item.group(2)[0].isdigit()
            items = []
            while i < n:
                item = _ITEM_RE.match(lines[i])
                if not item or item.group(2)[0].isdigit() != ordered:
                    break
                indent = len(item.group(1)) + len(item.group(2)) + len(item.group(3))
                body = [item.group(4)]
                i += 1
                while i < n:
                    following = lines[i]
                    if not following.strip():
                        if i + 1 < n and lines[i + 1].startswith(" " * indent) and lines[i + 1].strip():
                            body.append("")
                            i += 1
                            continue
                        break
                    if following.startswith(" " * indent):
                        body.append(following[indent:])
                    elif _ITEM_RE.match(following) or _FENCE_RE.match(following) or _HEADING_RE.match(following):
                        break
                    else:
                        body.append(following.strip())
                    i += 1
                simple = len(body) == 1 or not any(_ITEM_RE.match(b) or _FENCE_RE.match(b) or not b for b in body[1:])
                if simple or depth >= 6:
                    items.append("<li>" + _inline(" ".join(part for part in body if part)) + "</li>")
                else:
                    items.append("<li>" + _blocks(body, depth + 1, ids) + "</li>")
                while i < n and not lines[i].strip() and i + 1 < n and _ITEM_RE.match(lines[i + 1]):
                    i += 1
            tag = "ol" if ordered else "ul"
            out.append(f"<{tag}>" + "".join(items) + f"</{tag}>")
            continue
        if "|" in line and i + 1 < n and "-" in lines[i + 1] and _table_rule(lines[i + 1]):
            header = _cells(line)
            rows = []
            i += 2
            while i < n and lines[i].strip() and "|" in lines[i]:
                rows.append(_cells(lines[i]))
                i += 1
            table = ["<table><thead><tr>"]
            table += [f"<th>{_inline(cell)}</th>" for cell in header]
            table.append("</tr></thead><tbody>")
            for row in rows:
                row = (row + [""] * len(header))[: len(header)]
                table.append("<tr>" + "".join(f"<td>{_inline(cell)}</td>" for cell in row) + "</tr>")
            table.append("</tbody></table>")
            out.append("".join(table))
            continue
        paragraph = []
        while i < n and lines[i].strip():
            if paragraph and (
                _FENCE_RE.match(lines[i])
                or _HEADING_RE.match(lines[i])
                or _RULE_RE.match(lines[i])
                or _ITEM_RE.match(lines[i])
                or lines[i].lstrip().startswith(">")
            ):
                break
            paragraph.append(lines[i].strip())
            i += 1
        out.append("<p>" + _inline("\n".join(paragraph)) + "</p>")
    return "\n".join(out)


@functools.lru_cache(maxsize=64)
def render_markdown(text):
    """A README as HTML. Raw HTML in the text is shown as text, never run."""
    text = text.replace("\r\n", "\n").replace("\r", "\n").expandtabs(4)
    return _blocks([line.rstrip() for line in text.split("\n")[:20000]], 0, set())


# ---- small helpers -----------------------------------------------------------------


def _date(stamp):
    return esc((stamp or "")[:10])


def _count(number):
    return f"{number:,}"


def _size(count):
    if count < 1024:
        return f"{count} B"
    if count < 1024 * 1024:
        return f"{count / 1024:.1f} KiB"
    return f"{count / (1024 * 1024):.1f} MiB"


def _url(*parts, **query):
    path = PREFIX + "/" + "/".join(urllib.parse.quote(str(part), safe="") for part in parts)
    pairs = {key: value for key, value in query.items() if value not in (None, "", 1) or key == "q"}
    return path + ("?" + urllib.parse.urlencode(pairs) if pairs else "")


def _requirement(version):
    return "^" + version


class Sessions:
    """Signed-in browsers, kept in memory."""

    def __init__(self):
        self._lock = threading.Lock()
        self._records = {}

    @staticmethod
    def _key(session_id):
        return hashlib.sha256(session_id.encode("ascii", "replace")).hexdigest()

    def create(self, account):
        session_id = secrets.token_urlsafe(32)
        record = {"account": account, "csrf": secrets.token_urlsafe(24), "expires": time.time() + SESSION_SECONDS}
        with self._lock:
            if len(self._records) >= MAX_SESSIONS:
                now = time.time()
                self._records = {k: r for k, r in self._records.items() if r["expires"] > now}
                if len(self._records) >= MAX_SESSIONS:
                    self._records.clear()
            self._records[self._key(session_id)] = record
        return session_id

    def find(self, cookie_header):
        for part in (cookie_header or "").split(";"):
            name, _, value = part.strip().partition("=")
            if name == SESSION_COOKIE and re.fullmatch(r"[A-Za-z0-9_-]{20,100}", value):
                with self._lock:
                    record = self._records.get(self._key(value))
                    if record and record["expires"] > time.time():
                        return value, record
        return None, None

    def drop(self, session_id):
        with self._lock:
            self._records.pop(self._key(session_id), None)

    def drop_account(self, account, keep=None):
        kept = self._key(keep) if keep else None
        with self._lock:
            self._records = {k: r for k, r in self._records.items() if r["account"] != account or k == kept}


class Reply(Exception):
    """A finished response, raised from anywhere in a page."""

    def __init__(self, status, headers, body):
        super().__init__(status)
        self.status, self.headers, self.body = status, headers, body


class DepotWeb:
    """The HTML pages over one Depot."""

    def __init__(self, depot):
        self.depot = depot
        self.sessions = Sessions()
        self.secure = os.environ.get("DEPOT_SECURE_COOKIES", "") == "1"

    # ---- responses ---------------------------------------------------------------

    def _cookie(self, value, age):
        cookie = f"{SESSION_COOKIE}={value}; Path={PREFIX}/; Max-Age={age}; HttpOnly; SameSite=Strict"
        return cookie + ("; Secure" if self.secure else "")

    @staticmethod
    def _headers(content_type, body, extra=None):
        headers = {
            "Content-Type": content_type,
            "Content-Length": str(len(body)),
            "Cache-Control": "no-store",
            "X-Content-Type-Options": "nosniff",
            "X-Frame-Options": "DENY",
            "Referrer-Policy": "same-origin",
            "Content-Security-Policy": CSP,
        }
        headers.update(extra or {})
        return headers

    def _redirect(self, location, cookie=None):
        extra = {"Location": location}
        if cookie:
            extra["Set-Cookie"] = cookie
        return 303, self._headers("text/plain; charset=utf-8", b"", extra), b""

    def _page(self, ctx, title, body, status=200, cookie=None):
        account = ctx["account"]
        if account:
            who = f'<a class="who" href="{_url("account")}">{esc(account)}</a>'
        else:
            who = f'<a class="who" href="{_url("account")}">Sign in</a>'
        notice = NOTICES.get(ctx["query"].get("note", [""])[0])
        banner = f'<p class="notice">{esc(notice)}</p>' if notice else ""
        text = f"""<!doctype html>
<html lang="en">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>{esc(title)} · Train Depot</title>
<link rel="preconnect" href="https://fonts.googleapis.com">
<link rel="stylesheet" href="https://fonts.googleapis.com/css2?family=Inter:wght@400;600;750&amp;family=JetBrains+Mono:wght@400;600&amp;display=swap">
<link rel="stylesheet" href="{PREFIX}/static/depot.css?v=1">
<link rel="search" type="application/opensearchdescription+xml" title="Train Depot" href="{PREFIX}/static/opensearch.xml">
</head>
<body>
<header class="bar">
  <a class="brand" href="/"><span class="logo" aria-hidden="true"></span>Train</a>
  <nav>
    <a href="/learn.html">Learn</a>
    <a href="/docs/">Docs</a>
    <a class="here" href="{PREFIX}/">Packages</a>
    <a href="/#yard">Playground</a>
    <a href="https://github.com/cachenetworks/Train">GitHub</a>
    {who}
  </nav>
</header>
<main>
{banner}
{body}
</main>
<footer>
  <a href="{PREFIX}/">The Depot</a> · <a href="{_url("help")}">Publishing guide</a> ·
  <a href="/docs/freight.html">Freight reference</a> · <a href="{_url("help")}#depot-api">API</a>
</footer>
<script src="{PREFIX}/static/depot.js?v=1"></script>
</body>
</html>
"""
        data = text.encode("utf-8")
        extra = {"Set-Cookie": cookie} if cookie else None
        return status, self._headers("text/html; charset=utf-8", data, extra), data

    def _missing(self, ctx, what="This page does not exist."):
        body = f"""<section class="plain"><h1>Not found</h1><p>{esc(what)}</p>
<p><a class="button" href="{PREFIX}/">Browse packages</a></p></section>"""
        return self._page(ctx, "Not found", body, status=404)

    # ---- forms -------------------------------------------------------------------

    def _form(self, ctx, need_session=True):
        headers = ctx["headers"]
        kind = headers.get("content-type", "").split(";")[0].strip().lower()
        raw = headers.get("content-length", "")
        if kind != "application/x-www-form-urlencoded" or not re.fullmatch(r"[0-9]{1,6}", raw.strip()):
            raise DepotError(400, "this address takes a form")
        length = int(raw)
        if length > MAX_FORM_BYTES:
            raise DepotError(413, "the form is too large")
        data = ctx["body"].read(length) if length else b""
        try:
            fields = urllib.parse.parse_qs(data.decode("utf-8"), keep_blank_values=True, max_num_fields=20)
        except (UnicodeDecodeError, ValueError):
            raise DepotError(400, "the form could not be read")
        form = {key: values[0] for key, values in fields.items()}
        if need_session:
            if not ctx["account"]:
                raise Reply(*self._redirect(_url("account")))
            if not secrets.compare_digest(form.get("csrf", ""), ctx["session"]["csrf"]):
                raise DepotError(403, "this form has expired; go back, reload the page and try again")
        return form

    @staticmethod
    def _csrf(ctx):
        return f'<input type="hidden" name="csrf" value="{esc(ctx["session"]["csrf"])}">'

    # ---- shared fragments -----------------------------------------------------------

    @staticmethod
    def _search_box(query="", sort="relevance", large=False):
        options = "".join(
            f'<option value="{value}"{" selected" if value == sort else ""}>{label}</option>'
            for value, label in (
                ("relevance", "Best match"),
                ("downloads", "Most downloaded"),
                ("recent", "Recently updated"),
                ("name", "Name"),
            )
        )
        chooser = "" if large else f'<label class="sr" for="depot-sort">Order</label><select id="depot-sort" name="sort">{options}</select>'
        return f"""<form class="search{" large" if large else ""}" action="{PREFIX}/search" method="get" role="search">
<label class="sr" for="depot-q">Search packages</label>
<input id="depot-q" type="search" name="q" value="{esc(query, quote=True)}" placeholder="Search packages" maxlength="200" autocomplete="off">
{chooser}<button class="button primary" type="submit">Search</button>
</form>"""

    @staticmethod
    def _cards(packages, empty):
        if not packages:
            return f'<p class="muted">{esc(empty)}</p>'
        rows = []
        for item in packages:
            words = "".join(
                f'<a class="chip" href="{_url("search", q="keyword:" + word)}">{esc(word)}</a>'
                for word in item.get("keywords", [])[:4]
            )
            flag = ' <span class="flag">yanked</span>' if item.get("yanked") else ""
            described = esc(item.get("description") or "No description.")
            rows.append(
                f"""<li class="card"><a class="cardlink" href="{_url("p", item["name"])}">
<span class="cardname">{esc(item["name"])}</span> <span class="ver">{esc(item["latest"])}</span>{flag}</a>
<p>{described}</p>
<p class="meta">Updated {_date(item["updated"])} · {_count(item.get("downloads", 0))} downloads {words}</p></li>"""
            )
        return '<ul class="cardlist">' + "".join(rows) + "</ul>"

    # ---- pages -------------------------------------------------------------------

    def home(self, ctx):
        stats = self.depot.stats()
        recent = self.depot.search("", "recent", 1, 6)["packages"]
        popular = self.depot.search("", "downloads", 1, 6)["packages"]
        body = f"""<section class="dhero">
<p class="eyebrow">The Depot · Train package registry</p>
<h1>Find and share <span>Train</span> packages.</h1>
{self._search_box(large=True)}
<p class="stats"><b>{_count(stats["packages"])}</b> package{"" if stats["packages"] == 1 else "s"} · <b>{_count(stats["versions"])}</b> version{"" if stats["versions"] == 1 else "s"} ·
<b>{_count(stats["downloads"])}</b> download{"" if stats["downloads"] == 1 else "s"} · <a href="{_url("search")}">Browse all</a></p>
</section>
<section class="two">
<div><h2>Recently updated</h2>{self._cards(recent, "Nothing is published yet. Yours could be the first.")}</div>
<div><h2>Most downloaded</h2>{self._cards(popular, "Nothing is published yet.")}</div>
</section>
<section class="two">
<div class="panel"><h2>Use a package</h2>
<p>Add it to your project, then board it in your code:</p>
<pre class="shell"><code>train add units
train depart</code></pre>
<p class="muted"><code>train add</code> writes the dependency into <code>manifest.freight</code>;
the first build downloads it, checks its checksum and pins it in <code>freight.lock</code>.</p></div>
<div class="panel"><h2>Publish yours</h2>
<p><a href="{_url("account")}">Create an account</a>, make a token, then:</p>
<pre class="shell"><code>train login &lt;token&gt;
train publish</code></pre>
<p class="muted">Published versions never change. Read the <a href="{_url("help")}">publishing guide</a>.</p></div>
</section>"""
        return self._page(ctx, "Packages", body)

    def search(self, ctx):
        query = ctx["query"].get("q", [""])[0][:200]
        sort = ctx["query"].get("sort", ["relevance"])[0]
        if sort not in depot_server.SORTS:
            sort = "relevance"
        raw_page = ctx["query"].get("page", ["1"])[0]
        page = int(raw_page) if re.fullmatch(r"[0-9]{1,6}", raw_page) else 1
        found = self.depot.search(query, sort, page, 20)
        if query:
            heading = f'{_count(found["total"])} package{"" if found["total"] == 1 else "s"} for “{esc(query)}”'
        else:
            heading = f'All packages ({_count(found["total"])})'
        pager = ""
        if found["pages"] > 1:
            links = []
            if found["page"] > 1:
                links.append(f'<a class="button" href="{_url("search", q=query, sort=sort, page=found["page"] - 1)}">Previous</a>')
            links.append(f'<span class="muted">Page {found["page"]} of {found["pages"]}</span>')
            if found["page"] < found["pages"]:
                links.append(f'<a class="button" href="{_url("search", q=query, sort=sort, page=found["page"] + 1)}">Next</a>')
            pager = '<p class="pager">' + " ".join(links) + "</p>"
        hint = "No package matches. Try fewer words, or <code>keyword:math</code> and <code>owner:name</code>."
        cards = self._cards(found["packages"], "") if found["packages"] else f'<p class="muted">{hint}</p>'
        body = f"""<section class="plain">
{self._search_box(query, sort)}
<h1 class="small">{heading}</h1>
{cards}
{pager}
</section>"""
        return self._page(ctx, f"Search: {query}" if query else "All packages", body)

    def package(self, ctx, name, version=None):
        try:
            doc = self.depot.package_document(name)
        except DepotError:
            return self._missing(ctx, f"There is no package named {name}.")
        chosen = version or doc["latest"]
        entry = next((v for v in doc["versions"] if v["version"] == chosen), None)
        if entry is None:
            return self._missing(ctx, f"{name} has no version {chosen}.")
        tab = ctx["query"].get("tab", ["readme"])[0]
        owner = ctx["account"] in doc["owners"] if ctx["account"] else False
        tabs = [("readme", "Readme"), ("versions", f"Versions ({len(doc['versions'])})"),
                ("dependencies", f"Dependencies ({len(entry['dependencies'])})"), ("files", f"Files ({len(entry['files'])})")]
        if owner:
            tabs.append(("manage", "Manage"))
        if tab not in [key for key, _ in tabs]:
            tab = "readme"
        here = ("p", name, chosen) if version else ("p", name)
        tab_links = "".join(
            f'<a{" class=\"on\"" if key == tab else ""} href="{_url(*here, tab=key if key != "readme" else None)}">{label}</a>'
            for key, label in tabs
        )
        banners = []
        if entry["yanked"]:
            banners.append('<p class="warn">This version is yanked: its publisher asks you not to start using it. '
                           "Builds that already pin it in freight.lock keep working.</p>")
        if chosen != doc["latest"] and not entry["yanked"]:
            banners.append(f'<p class="notice">The latest version is <a href="{_url("p", name)}">{esc(doc["latest"])}</a>.</p>')
        if tab == "versions":
            content = self._versions(doc, chosen)
        elif tab == "dependencies":
            content = self._dependencies(entry)
        elif tab == "files":
            content = self._files(name, entry)
        elif tab == "manage":
            content = self._manage(ctx, doc)
        else:
            readme = self.depot.readme(name, chosen) if entry["readme"] else None
            if readme is None:
                content = ('<p class="muted">This version has no README. Put a <code>README.md</code> next to '
                           "<code>manifest.freight</code> and it is shown here from the next release on.</p>")
            else:
                content = '<div class="markdown">' + render_markdown(readme) + "</div>"
        links = []
        for key, label in (("repository", "Repository"), ("homepage", "Homepage")):
            if entry[key]:
                shown = esc(entry[key], quote=True)
                links.append(f'<dt>{label}</dt><dd><a href="{shown}" rel="nofollow noopener">{shown}</a></dd>')
        words = "".join(f'<a class="chip" href="{_url("search", q="keyword:" + w)}">{esc(w)}</a>' for w in entry["keywords"])
        owners = ", ".join(f'<a href="{_url("u", account)}">{esc(account)}</a>' for account in doc["owners"])
        line = f'{name}: "{_requirement(chosen)}"'
        add = f"train add {name}" if chosen == doc["latest"] else f"train add {name}@{chosen}"
        body = f"""<section class="phead">
<h1 class="small">{esc(name)} <span class="ver">{esc(chosen)}</span></h1>
<p class="lede">{esc(entry["description"] or "No description.")}</p>
{"".join(banners)}
<div class="install"><code id="depot-add">{esc(add)}</code><button class="button copy" type="button" data-copy="{esc(add, quote=True)}">Copy</button></div>
<p class="muted">or add <code>{esc(line)}</code> to <code>dependencies</code> in <code>manifest.freight</code></p>
</section>
<nav class="tabs" aria-label="Package sections">{tab_links}</nav>
<div class="pgrid">
<article>{content}</article>
<aside>
<dl class="facts">
<dt>Version</dt><dd>{esc(chosen)}{" (latest)" if chosen == doc["latest"] else ""}</dd>
<dt>Published</dt><dd>{_date(entry["published"])}{" by " + esc(entry["publisher"]) if entry["publisher"] else ""}</dd>
<dt>License</dt><dd>{esc(entry["license"] or "not stated")}</dd>
{"".join(links)}
<dt>Owners</dt><dd>{owners}</dd>
<dt>Downloads</dt><dd>{_count(doc["downloads"])} total · {_count(entry["downloads"])} this version</dd>
<dt>Size</dt><dd>{_size(entry["size"])} archive</dd>
<dt>SHA-256</dt><dd class="hash">{esc(entry["sha256"])}</dd>
{"<dt>Keywords</dt><dd>" + words + "</dd>" if words else ""}
</dl>
<p><a class="button" href="{PREFIX}/api/v1/{esc(name)}/{esc(chosen)}.tar">Download archive</a></p>
</aside>
</div>"""
        return self._page(ctx, f"{name} {chosen}", body)

    @staticmethod
    def _versions(doc, chosen):
        rows = []
        for entry in sorted(doc["versions"], key=lambda e: tuple(int(p) for p in e["version"].split(".")), reverse=True):
            marks = []
            if entry["version"] == doc["latest"]:
                marks.append('<span class="flag good">latest</span>')
            if entry["yanked"]:
                marks.append('<span class="flag">yanked</span>')
            current = ' class="on"' if entry["version"] == chosen else ""
            rows.append(
                f'<tr{current}><td><a href="{_url("p", doc["name"], entry["version"])}">{esc(entry["version"])}</a> '
                f'{" ".join(marks)}</td><td>{_date(entry["published"])}</td><td>{_size(entry["size"])}</td>'
                f'<td class="num">{_count(entry["downloads"])}</td></tr>'
            )
        return ('<table class="list"><thead><tr><th>Version</th><th>Published</th><th>Size</th>'
                '<th class="num">Downloads</th></tr></thead><tbody>' + "".join(rows) + "</tbody></table>")

    def _dependencies(self, entry):
        if not entry["dependencies"]:
            return '<p class="muted">This version depends on no other package.</p>'
        catalog = self.depot.catalog()
        rows = []
        for dep, requirement in sorted(entry["dependencies"].items()):
            if dep in catalog:
                shown = f'<a href="{_url("p", dep)}">{esc(dep)}</a>'
                about = esc(catalog[dep].get("description", ""))
            else:
                shown = esc(dep)
                about = '<span class="muted">not in this registry</span>'
            rows.append(f"<tr><td>{shown}</td><td><code>{esc(requirement)}</code></td><td>{about}</td></tr>")
        return ('<table class="list"><thead><tr><th>Package</th><th>Requirement</th><th></th></tr></thead><tbody>'
                + "".join(rows) + "</tbody></table>")

    @staticmethod
    def _files(name, entry):
        rows = "".join(
            f'<tr><td><a href="{_url("p", name, entry["version"], "file")}/{urllib.parse.quote(path)}">{esc(path)}</a></td>'
            f'<td class="num">{_size(size)}</td></tr>'
            for path, size in entry["files"]
        )
        return ('<table class="list"><thead><tr><th>File</th><th class="num">Size</th></tr></thead><tbody>'
                + rows + "</tbody></table>")

    def _manage(self, ctx, doc):
        name = doc["name"]
        action = _url("p", name, "manage")
        csrf = self._csrf(ctx)
        rows = []
        for entry in reversed(doc["versions"]):
            verb, label = ("unyank", "Undo yank") if entry["yanked"] else ("yank", "Yank")
            rows.append(
                f'<tr><td>{esc(entry["version"])}{" <span class=\"flag\">yanked</span>" if entry["yanked"] else ""}</td>'
                f'<td><form method="post" action="{action}">{csrf}<input type="hidden" name="do" value="{verb}">'
                f'<input type="hidden" name="version" value="{esc(entry["version"])}">'
                f'<button class="button small" type="submit">{label}</button></form></td></tr>'
            )
        owners = []
        for account in doc["owners"]:
            remove = ""
            if len(doc["owners"]) > 1:
                remove = (f'<form method="post" action="{action}">{csrf}<input type="hidden" name="do" value="remove-owner">'
                          f'<input type="hidden" name="account" value="{esc(account)}">'
                          '<button class="button small" type="submit">Remove</button></form>')
            owners.append(f"<tr><td>{esc(account)}</td><td>{remove}</td></tr>")
        return f"""<h2>Versions</h2>
<p class="muted">Yanking keeps a version out of new builds; builds that already pin it still download it.
A published version cannot be changed or deleted.</p>
<table class="list"><tbody>{"".join(rows)}</tbody></table>
<h2>Owners</h2>
<p class="muted">Every owner can publish versions, yank them and change the owners.</p>
<table class="list"><tbody>{"".join(owners)}</tbody></table>
<form class="row" method="post" action="{action}">{csrf}<input type="hidden" name="do" value="add-owner">
<label for="depot-owner">Add an owner</label>
<input id="depot-owner" name="account" placeholder="account name" maxlength="32" required>
<button class="button" type="submit">Add</button></form>"""

    def manage(self, ctx, name):
        form = self._form(ctx)
        account, verb = ctx["account"], form.get("do", "")
        self.depot.rate_limit("change", ctx["ip"])
        try:
            if verb in ("yank", "unyank"):
                version = form.get("version", "")
                if not depot_server.VERSION_RE.fullmatch(version):
                    raise DepotError(400, "version must be major.minor.patch")
                self.depot.set_yanked(account, name, version, verb == "yank")
                note = "yanked" if verb == "yank" else "unyanked"
            elif verb == "add-owner":
                self.depot.add_owner(account, name, form.get("account", "").strip().lower())
                note = "owner-added"
            elif verb == "remove-owner":
                self.depot.remove_owner(account, name, form.get("account", ""))
                note = "owner-removed"
            else:
                raise DepotError(400, "unknown action")
        except DepotError as err:
            body = f"""<section class="plain"><h1 class="small">That did not work</h1>
<p class="warn">{esc(err.message)}</p>
<p><a class="button" href="{_url("p", name, tab="manage")}">Back to {esc(name)}</a></p></section>"""
            return self._page(ctx, name, body, status=err.status)
        return self._redirect(_url("p", name, tab="manage", note=note))

    def file(self, ctx, name, version, path):
        index = self.depot.package(name)
        entry = next((v for v in (index or {}).get("versions", []) if v["version"] == version), None)
        if entry is None or path not in [item[0] for item in entry.get("files", [])]:
            return self._missing(ctx, "There is no such file.")
        data = self.depot.archive(name, version)
        files = depot_server.parse_archive(data) if data is not None else {}
        if path not in files:
            return self._missing(ctx, "There is no such file.")
        content = files[path]
        if len(content) > MAX_SHOWN_FILE_BYTES:
            shown = '<p class="muted">This file is too large to show. Download the archive to read it.</p>'
        else:
            text = content.decode("utf-8", "replace").replace("\r\n", "\n")
            lines = text.split("\n")
            if lines and lines[-1] == "":
                lines.pop()
            numbers = "\n".join(str(i + 1) for i in range(len(lines)))
            shown = (f'<div class="source"><pre class="gutter" aria-hidden="true">{numbers}</pre>'
                     f"<pre><code>{esc(chr(10).join(lines))}</code></pre></div>")
        body = f"""<section class="plain">
<p class="crumbs"><a href="{_url("p", name, version)}">{esc(name)} {esc(version)}</a> ›
<a href="{_url("p", name, version, tab="files")}">Files</a></p>
<h1 class="small mono">{esc(path)}</h1>
<p class="muted">{_size(len(content))}</p>
{shown}
</section>"""
        return self._page(ctx, f"{path} · {name} {version}", body)

    def user(self, ctx, account):
        record = self.depot.account(account)
        if record is None:
            return self._missing(ctx, f"There is no account named {account}.")
        packages = self.depot.search("owner:" + account, "name", 1, 100)["packages"]
        body = f"""<section class="plain">
<p class="eyebrow">Publisher</p>
<h1 class="small">{esc(account)}</h1>
<p class="muted">Member since {_date(record["created"])} · {len(packages)} package{"" if len(packages) == 1 else "s"}</p>
{self._cards(packages, "This account has published nothing yet.")}
</section>"""
        return self._page(ctx, account, body)

    # ---- accounts -------------------------------------------------------------------

    def _signed_out(self, ctx, error="", status=200, cookie=None):
        problem = f'<p class="warn">{esc(error)}</p>' if error else ""
        body = f"""<section class="plain">
<h1 class="small">Your Depot account</h1>
<p class="muted">An account lets you publish packages. Reading and installing packages needs none.</p>
{problem}
<div class="two">
<form class="panel stack" method="post" action="{_url("account", "login")}">
<h2>Sign in</h2>
<label for="depot-in-name">Account name</label>
<input id="depot-in-name" name="name" autocomplete="username" maxlength="32" required>
<label for="depot-in-pass">Password</label>
<input id="depot-in-pass" name="password" type="password" autocomplete="current-password" maxlength="256" required>
<button class="button primary" type="submit">Sign in</button>
</form>
<form class="panel stack" method="post" action="{_url("account", "register")}">
<h2>Create an account</h2>
<label for="depot-up-name">Account name</label>
<input id="depot-up-name" name="name" autocomplete="username" maxlength="32" pattern="[a-z][a-z0-9-]{{2,31}}" required>
<p class="hint">3 to 32 lowercase letters, digits or <code>-</code>, starting with a letter. It is shown on your packages.</p>
<label for="depot-up-pass">Password</label>
<input id="depot-up-pass" name="password" type="password" autocomplete="new-password" minlength="10" maxlength="256" required>
<label for="depot-up-again">Password again</label>
<input id="depot-up-again" name="again" type="password" autocomplete="new-password" minlength="10" maxlength="256" required>
<p class="hint">At least 10 characters. There is no email on file, so a lost password can only be reset by the
registry's operator. Keep it in a password manager.</p>
<button class="button primary" type="submit">Create account</button>
</form>
</div>
</section>"""
        return self._page(ctx, "Account", body, status=status, cookie=cookie)

    def _dashboard(self, ctx, new_token=None, error="", status=200):
        account = ctx["account"]
        csrf = self._csrf(ctx)
        problem = f'<p class="warn">{esc(error)}</p>' if error else ""
        fresh = ""
        if new_token:
            fresh = f"""<div class="panel fresh"><h2>Your new token</h2>
<p>Copy it now. It is shown only this once.</p>
<div class="install"><code>{esc(new_token)}</code><button class="button copy" type="button" data-copy="{esc(new_token, quote=True)}">Copy</button></div>
<p class="muted">Then run <code>train login &lt;token&gt;</code> on the machine that publishes.</p></div>"""
        rows = []
        for record in self.depot.list_tokens(account):
            rows.append(
                f'<tr><td>{esc(record["name"])}</td><td>{_date(record["created"])}</td>'
                f'<td>{_date(record["expires"]) if record["expires"] else "never"}</td>'
                f'<td>{_date(record["last_used"]) if record["last_used"] else "not yet"}</td>'
                f'<td><form method="post" action="{_url("account", "revoke")}">{csrf}'
                f'<input type="hidden" name="id" value="{esc(record["id"])}">'
                '<button class="button small" type="submit">Revoke</button></form></td></tr>'
            )
        if rows:
            tokens = ('<table class="list"><thead><tr><th>Name</th><th>Created</th><th>Expires</th><th>Last used</th>'
                      "<th></th></tr></thead><tbody>" + "".join(rows) + "</tbody></table>")
        else:
            tokens = '<p class="muted">You have no tokens. Create one to publish from the command line.</p>'
        packages = self.depot.search("owner:" + account, "name", 1, 100)["packages"]
        body = f"""<section class="plain">
<p class="eyebrow">Signed in</p>
<h1 class="small">{esc(account)}</h1>
{problem}{fresh}
<h2>Tokens</h2>
<p class="muted">A token lets <code>train publish</code> act as you. Revoke a token you no longer use or may have leaked.</p>
{tokens}
<form class="row" method="post" action="{_url("account", "token")}">{csrf}
<label for="depot-token-name">New token</label>
<input id="depot-token-name" name="name" placeholder="where it is used, e.g. my laptop" maxlength="64" required>
<label class="sr" for="depot-token-days">Expires</label>
<select id="depot-token-days" name="days">
<option value="30">Expires in 30 days</option><option value="90">Expires in 90 days</option>
<option value="365" selected>Expires in 1 year</option><option value="0">Never expires</option></select>
<button class="button primary" type="submit">Create token</button></form>
<h2>Your packages</h2>
{self._cards(packages, "You have published nothing yet. See the publishing guide below.")}
<p><a href="{_url("help")}">Publishing guide</a> · <a href="{_url("u", account)}">Your public page</a></p>
<h2>Password</h2>
<form class="stack narrow" method="post" action="{_url("account", "password")}">{csrf}
<label for="depot-pw-old">Current password</label>
<input id="depot-pw-old" name="old" type="password" autocomplete="current-password" maxlength="256" required>
<label for="depot-pw-new">New password</label>
<input id="depot-pw-new" name="new" type="password" autocomplete="new-password" minlength="10" maxlength="256" required>
<label for="depot-pw-again">New password again</label>
<input id="depot-pw-again" name="again" type="password" autocomplete="new-password" minlength="10" maxlength="256" required>
<button class="button" type="submit">Change password</button></form>
<h2>Session</h2>
<form method="post" action="{_url("account", "logout")}">{csrf}<button class="button" type="submit">Sign out</button></form>
</section>"""
        return self._page(ctx, "Account", body, status=status)

    def account(self, ctx):
        return self._dashboard(ctx) if ctx["account"] else self._signed_out(ctx)

    def account_action(self, ctx, action):
        ip = ctx["ip"]
        if action in ("login", "register"):
            form = self._form(ctx, need_session=False)
            name = form.get("name", "").strip()
            try:
                if action == "register":
                    if form.get("password", "") != form.get("again", ""):
                        raise DepotError(400, "the two passwords differ")
                    self.depot.rate_limit("accounts", ip)
                    account = self.depot.create_account(name, form.get("password", ""))
                else:
                    account = self.depot.verify_login(name, form.get("password", ""), ip)
            except DepotError as err:
                return self._signed_out(ctx, err.message, err.status)
            session_id = self.sessions.create(account)
            note = "welcome" if action == "register" else None
            return self._redirect(_url("account", note=note), self._cookie(session_id, SESSION_SECONDS))
        form = self._form(ctx)
        account = ctx["account"]
        try:
            if action == "logout":
                self.sessions.drop(ctx["session_id"])
                return self._redirect(_url("account", note="signed-out"), self._cookie("gone", 0))
            self.depot.rate_limit("change", ip)
            if action == "token":
                days = form.get("days", "365")
                if days not in ("0", "30", "90", "365"):
                    raise DepotError(400, "choose when the token expires")
                self.depot.rate_limit("tokens", ip)
                token, _ = self.depot.issue_token(account, form.get("name", "").strip(), int(days) or None)
                return self._dashboard(ctx, new_token=token)
            if action == "revoke":
                token_id = form.get("id", "")
                if not depot_server.TOKEN_ID_RE.fullmatch(token_id):
                    raise DepotError(400, "no such token")
                self.depot.revoke_token(account, token_id)
                return self._redirect(_url("account", note="revoked"))
            if action == "password":
                if form.get("new", "") != form.get("again", ""):
                    raise DepotError(400, "the two new passwords differ")
                self.depot.verify_login(account, form.get("old", ""), ip)
                self.depot.set_password(account, form.get("new", ""))
                self.sessions.drop_account(account, keep=ctx["session_id"])
                return self._redirect(_url("account", note="password"))
        except DepotError as err:
            return self._dashboard(ctx, error=err.message, status=err.status)
        return self._missing(ctx)

    def help(self, ctx):
        site = esc(SITE_URL)
        body = f"""<section class="plain markdown">
<h1 class="small">Using and publishing packages</h1>
<p>The Depot is the package registry of the Train language. Anyone can read and install packages.
Publishing needs an account.</p>

<h2 id="depot-use">Use a package</h2>
<pre class="shell"><code>train add units            # newest version, written as units: "^0.3.1"
train add units@0.3.0      # that version or a compatible newer one
train search unit          # search from the command line</code></pre>
<p><code>train add</code> edits <code>dependencies</code> in <code>manifest.freight</code>. It needs Train 2.1.0 or later,
as do <code>search</code>, <code>yank</code>, <code>owner</code> and <code>logout</code>. With any version you can write the line yourself:</p>
<pre><code>freight {{
    name: "app",
    version: "0.1.0",

    dependencies {{
        units: "^0.3.1"
    }}
}}</code></pre>
<p>Then board the package: <code>board units;</code> and call <code>units.scale(5, 3)</code>. The first build
downloads the archive, checks its SHA-256 against the registry index and pins the version and its checksum in
<code>freight.lock</code>. Commit that file.</p>

<h2 id="depot-publish">Publish a package</h2>
<ol>
<li><a href="{_url("account")}">Create an account</a> and make a token on the account page.</li>
<li>Run <code>train login &lt;token&gt;</code>. The token is stored in <code>~/.train/credentials</code>.</li>
<li>Describe the package in <code>manifest.freight</code>:
<pre><code>freight {{
    name: "units",
    version: "0.3.1",
    description: "Unit conversions for lengths and weights",
    license: "MIT",
    repository: "https://github.com/you/units",
    keywords: "units, conversion, math",
}}</code></pre></li>
<li>Put the library in <code>src/lib.carriage</code> and, if you like, a <code>README.md</code> next to the manifest.
The README is shown on the package page.</li>
<li>Run <code>train publish</code>. It checks the package first and uploads it only if it compiles.</li>
</ol>
<p>The first account to publish a name owns it. Names that differ only in letter case or in
<code>-</code> and <code>_</code> count as the same name.</p>

<h2 id="depot-rules">What you can and cannot change</h2>
<ul>
<li>A published version never changes and cannot be deleted. Fix a mistake by publishing a new version.</li>
<li><code>train yank 0.3.1</code> marks a broken version: new builds stop choosing it, and builds that already pin it keep working.
<code>train yank 0.3.1 --undo</code> reverses it.</li>
<li><code>train owner add &lt;account&gt;</code> and <code>train owner remove &lt;account&gt;</code> share a package with other accounts.</li>
<li>Tokens can expire and can be revoked on the account page. <code>train logout</code> forgets the token on your machine.</li>
<li>A package holds <code>manifest.freight</code> and the <code>.carriage</code> and <code>.train</code> files under <code>src/</code>, up to 10 MiB.</li>
</ul>
<p>To report a package that is harmful or breaks the law, write to the registry's operator through the
<a href="https://github.com/cachenetworks/Train/issues">issue tracker</a>.</p>

<h2 id="depot-api">API</h2>
<p>Everything on these pages is available as JSON under <code>{site}/depot/api/v1</code>:</p>
<table><thead><tr><th>Request</th><th>Answer</th></tr></thead><tbody>
<tr><td><code>GET /search?q=&amp;sort=&amp;page=</code></td><td>Matching packages</td></tr>
<tr><td><code>GET /&lt;name&gt;</code></td><td>A package and all its versions</td></tr>
<tr><td><code>GET /&lt;name&gt;/index</code></td><td>Versions, checksums and yanked flags (what <code>train</code> reads)</td></tr>
<tr><td><code>GET /&lt;name&gt;/&lt;version&gt;.tar</code></td><td>The archive</td></tr>
<tr><td><code>GET /stats</code></td><td>Totals</td></tr>
</tbody></table>
<p>The full protocol, including publishing, is in the <a href="/docs/freight.html#remote-registry">Freight reference</a>.</p>
</section>"""
        return self._page(ctx, "Publishing guide", body)

    def static(self, name):
        kinds = {"depot.css": "text/css; charset=utf-8", "depot.js": "text/javascript; charset=utf-8",
                 "opensearch.xml": "application/opensearchdescription+xml; charset=utf-8"}
        if name not in kinds:
            raise DepotError(404, "not found")
        with open(os.path.join(STATIC_DIR, name), "rb") as handle:
            data = handle.read()
        if name == "opensearch.xml":
            data = data.replace(b"SITE_URL", SITE_URL.encode("ascii"))
        headers = self._headers(kinds[name], data, {"Cache-Control": "public, max-age=3600"})
        return 200, headers, data

    # ---- routing -------------------------------------------------------------------

    def respond(self, method, path, headers, body_reader, client_ip):
        route, _, raw_query = path.partition("?")
        if route.startswith(depot_server.API_PREFIX):
            return depot_server.handle(method, path, headers, body_reader, client_ip=client_ip, depot=self.depot)
        lowered = depot_server._lower_headers(headers)
        session_id, session = self.sessions.find(lowered.get("cookie"))
        if session:
            record = self.depot.account(session["account"])
            if record is None or record["disabled"]:
                self.sessions.drop(session_id)
                session_id, session = None, None
        ctx = {
            "headers": lowered,
            "body": body_reader,
            "ip": client_ip,
            "query": urllib.parse.parse_qs(raw_query, keep_blank_values=True, max_num_fields=20)
            if len(raw_query) <= 2000
            else {},
            "session_id": session_id,
            "session": session,
            "account": session["account"] if session else None,
        }
        try:
            return self._route(method.upper(), route, ctx)
        except Reply as reply:
            return reply.status, reply.headers, reply.body
        except DepotError as err:
            body = f'<section class="plain"><h1 class="small">That did not work</h1><p class="warn">{esc(err.message)}</p></section>'
            return self._page(ctx, "Error", body, status=err.status)
        except Exception:
            traceback.print_exc(file=sys.stderr)
            body = '<section class="plain"><h1 class="small">Something went wrong</h1><p>The registry could not show this page.</p></section>'
            return self._page(ctx, "Error", body, status=500)

    def _route(self, method, route, ctx):
        if route == PREFIX:
            return self._redirect(PREFIX + "/")
        if not route.startswith(PREFIX + "/"):
            return self._missing(ctx)
        try:
            parts = [urllib.parse.unquote(part, errors="strict") for part in route[len(PREFIX) + 1:].split("/")]
        except UnicodeDecodeError:
            return self._missing(ctx)
        if parts and parts[-1] == "" and len(parts) > 1:
            parts.pop()
        if method == "POST":
            if len(parts) == 2 and parts[0] == "account" and parts[1] in ("login", "register", "logout", "token", "revoke", "password"):
                return self.account_action(ctx, parts[1])
            if len(parts) == 3 and parts[0] == "p" and parts[2] == "manage" and depot_server.NAME_RE.fullmatch(parts[1]):
                return self.manage(ctx, parts[1])
            return self._missing(ctx)
        if method != "GET":
            raise DepotError(405, "this page takes GET")
        if parts == [""]:
            return self.home(ctx)
        if parts == ["search"]:
            return self.search(ctx)
        if parts == ["help"]:
            return self.help(ctx)
        if parts == ["account"]:
            return self.account(ctx)
        if len(parts) == 2 and parts[0] == "static":
            return self.static(parts[1])
        if len(parts) == 2 and parts[0] == "u" and depot_server.ACCOUNT_RE.fullmatch(parts[1]):
            return self.user(ctx, parts[1])
        if len(parts) >= 2 and parts[0] == "p" and depot_server.NAME_RE.fullmatch(parts[1]):
            if len(parts) == 2:
                return self.package(ctx, parts[1])
            if depot_server.VERSION_RE.fullmatch(parts[2]):
                if len(parts) == 3:
                    return self.package(ctx, parts[1], parts[2])
                if len(parts) >= 5 and parts[3] == "file":
                    return self.file(ctx, parts[1], parts[2], "/".join(parts[4:]))
        return self._missing(ctx)


_SITES = {}
_SITES_LOCK = threading.Lock()


def handle(method, path, headers, body_reader, client_ip="unknown", depot=None):
    """Serve one request for the website or the API. Returns (status, headers, body)."""
    target = depot or depot_server.default_depot()
    with _SITES_LOCK:
        site = _SITES.get(id(target))
        if site is None:
            site = _SITES[id(target)] = DepotWeb(target)
    return site.respond(method, path, headers, body_reader, client_ip)


def main(argv=None):
    depot_server.main(argv, responder=handle, description="Train Depot registry: website and API.")


if __name__ == "__main__":
    main()
