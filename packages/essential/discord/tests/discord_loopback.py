#!/usr/bin/env python3
"""Run the built tests/loopback program against a pretend Discord on 127.0.0.1.

    (cd tests/loopback && train assemble)
    python3 tests/discord_loopback.py tests/loopback/build/debug/discord_loopback

Nothing reaches the real Discord. Only the standard library; about a minute."""
import base64, hashlib, json, os, re, socket, struct, subprocess, sys, threading, time
from http.server import BaseHTTPRequestHandler, ThreadingHTTPServer

BOT = os.path.abspath(sys.argv[1])
failed, calls, times = [], [], {}


def check(what, good, more=""):
    print("ok  " if good else "FAIL", what, "" if good else more, flush=True)
    if not good: failed.append(what)


class Api(BaseHTTPRequestHandler):
    def any(self):
        body = self.rfile.read(int(self.headers.get("Content-Length") or 0))
        path = self.path
        n = sum(c["path"] == path for c in calls)
        calls.append({"method": self.command, "path": path, "body": body, "head": self.headers, "at": time.monotonic()})
        status, out, head = 200, {"id": "1"}, {}
        if path == "/channels/8/messages":
            head = {"X-RateLimit-Bucket": "b", "X-RateLimit-Limit": "1", "X-RateLimit-Remaining": "0", "X-RateLimit-Reset-After": "0.5"}
        elif path == "/channels/9/messages" and n == 0: status, out = 429, {"message": "slow", "retry_after": 0.3, "global": False}
        elif path == "/users/10" and n == 0: status, out, head = 429, {"message": "slow", "retry_after": 0.4, "global": True}, {"X-RateLimit-Global": "true"}
        elif path == "/users/12": status, out = 429, {"message": "You are being rate limited.", "retry_after": 99.5, "global": False}
        elif path in ("/guilds/13", "/channels/14/messages") and n == 0: status, out = 503, None
        elif path == "/channels/15/messages":
            status, out = 400, {"code": 50035, "message": "Invalid Form Body", "errors": {"embeds": {"0": {"title": {"_errors": [{"code": "X", "message": "Too long."}]}}}, "content": {"_errors": [{"code": "Y", "message": "Required."}]}}}
        elif path.endswith("/typing"): status, out = 204, None
        data = b"" if out is None else json.dumps(out).encode()
        if path == "/channels/16": data = b"<html>\xff not JSON"
        self.send_response(status)
        for k, v in head.items(): self.send_header(k, v)
        if status != 204: self.send_header("Content-Length", str(len(data)))
        self.end_headers()
        self.wfile.write(data)
    do_GET = do_POST = do_PUT = do_PATCH = do_DELETE = any
    def log_message(self, *a): pass


class Peer:
    """The server's end of one gateway connection. The package never beats more than once a second."""
    def __init__(self, sock, beat=1000, ack=True):
        self.s, self.ack, self.beats, self.got, self.code, self.over = sock, ack, [], [], None, False
        head = b""
        while b"\r\n\r\n" not in head: head += sock.recv(1)
        self.path = head.split()[1].decode()
        key = re.search(rb"(?i)sec-websocket-key: *(\S+)", head)[1]
        mark = base64.b64encode(hashlib.sha1(key + b"258EAFA5-E914-47DA-95CA-C5AB0DC85B11").digest())
        sock.sendall(b"HTTP/1.1 101 Switching Protocols\r\nUpgrade: websocket\r\nConnection: Upgrade\r\nSec-WebSocket-Accept: " + mark + b"\r\n\r\n")
        self.lock = threading.Lock()
        self.send(10, {"heartbeat_interval": beat})
        threading.Thread(target=self.read, daemon=True).start()

    def frame(self, data, op=1):
        n = len(data)
        size = bytes([n]) if n < 126 else b"\x7e" + struct.pack(">H", n) if n < 65536 else b"\x7f" + struct.pack(">Q", n)
        with self.lock: self.s.sendall(bytes([128 | op]) + size + data)

    def send(self, op, d=None, s=None, t=None):
        # Like Discord: `t`, `s`, `op` before `d`.
        self.frame(json.dumps({"t": t, "s": s, "op": op, "d": d}).encode())

    def exactly(self, n):
        out = b""
        while len(out) < n:
            part = self.s.recv(n - len(out))
            if not part: raise OSError
            out += part
        return out

    def read(self):
        try:
            while True:
                a, b = self.exactly(2)
                n = b & 127
                if n == 126: n = struct.unpack(">H", self.exactly(2))[0]
                elif n == 127: n = struct.unpack(">Q", self.exactly(8))[0]
                mask = self.exactly(4)
                data = bytes(c ^ mask[i % 4] for i, c in enumerate(self.exactly(n)))
                if a & 15 == 8:
                    self.code = struct.unpack(">H", data[:2])[0] if len(data) >= 2 else 1005
                    break
                m = json.loads(data)
                if m["op"] == 1:
                    self.beats.append((time.monotonic(), m["d"]))
                    if self.ack: self.send(11)
                else: self.got.append(m)
        except OSError: pass
        self.over = True

    def wait(self, op, seconds=10):
        """The next message with this op, taken out of the list."""
        end = time.monotonic() + seconds
        while time.monotonic() < end:
            for m in self.got:
                if m["op"] == op:
                    self.got.remove(m)
                    return m["d"]
            time.sleep(0.01)
        return None

    def drop(self):
        self.s.shutdown(socket.SHUT_RDWR)
        self.s.close()

    def close(self, code):
        self.frame(struct.pack(">H", code) + b"bye", 8)


class Run:
    """The bot, and what it has printed."""
    def __init__(self, mode, **env):
        self.lines = []
        self.p = subprocess.Popen([BOT], stdout=subprocess.PIPE, stderr=subprocess.STDOUT, env={**os.environ, "MODE": mode, "HTTP": HTTP, "WS": WS, **env})
        threading.Thread(target=self.read, daemon=True).start()

    def read(self):
        for line in self.p.stdout: self.lines.append((time.monotonic(), line.decode(errors="replace").rstrip("\n")))

    def wait(self, text, seconds=10):
        end = time.monotonic() + seconds
        while time.monotonic() < end:
            for at, line in self.lines:
                if line == text: return at
            time.sleep(0.01)
        return None

    def end(self, seconds=15):
        try: code = self.p.wait(seconds)
        except subprocess.TimeoutExpired:
            self.p.kill()
            code = "hung"
        time.sleep(0.1)
        return code

    def text(self): return [line for _, line in self.lines]


def accept(**more):
    s, _ = gate.accept()
    s.settimeout(None)
    return Peer(s, **more)


def call(path, seconds=10):
    end = time.monotonic() + seconds
    while time.monotonic() < end:
        for c in calls:
            if c["path"] == path: return c
        time.sleep(0.01)
    return {"method": "", "body": b"{}", "head": {}, "at": 0}


def ready(p, session="s1", seq=1):
    p.send(0, {"session_id": session, "resume_gateway_url": WS + "resume", "user": {"id": "99"}, "application": {"id": "98"}}, seq, "READY")


def message(p, seq, text, user="42"):
    p.send(0, {"id": str(1000 + seq), "channel_id": "7", "guild_id": "1", "content": text, "author": {"id": user, "username": "ada"}}, seq, "MESSAGE_CREATE")


def rest():
    r = Run("rest")
    code = r.end(60)
    out = dict(line.split(" ", 1) for line in r.text() if " " in line)
    at = lambda path: [c["at"] for c in calls if c["path"] == path]
    one = lambda method, path: next((c for c in calls if (c["method"], c["path"]) == (method, path)), None)
    good = "ok=true status=200 error="
    check("the calls end", code == 0, r.text())
    first = one("POST", "/channels/7/messages")
    check("a message with its headers", json.loads(first["body"]) == {"content": 'hi "you"'} and first["head"]["Authorization"] == "Bot test-token" and first["head"]["User-Agent"].startswith("DiscordBot ("))
    a = at("/channels/8/messages")
    check("the rate limit is waited for ahead of time", len(a) == 2 and a[1] - a[0] >= 0.45, a)
    a = at("/channels/9/messages")
    check("a 429 is tried again after its wait", len(a) == 2 and a[1] - a[0] >= 0.28 and out["busy"] == good, a)
    a = at("/users/10")
    check("the global limit", len(a) == 2 and a[1] - a[0] >= 0.38 and out["global"] == good, a)
    check("a long wait is given back", len(at("/users/12")) == 1 and out["late"].startswith("status=429 tries=99.5"), out.get("late"))
    check("a GET is tried again after 503, a POST is not", len(at("/guilds/13")) == 2 and len(at("/channels/14/messages")) == 1 and out["post"] == "ok=false status=503 error=HTTP 503", out)
    check("Discord's complaints", out["bad"] == "Invalid Form Body code=50035 details=embeds.0.title: Too long.; content: Required.", out["bad"])
    ban = one("PUT", "/guilds/1/bans/2")
    check("the audit log reason is encoded", ban["head"]["X-Audit-Log-Reason"] == "spam%0D%0AX-Evil%3A%201%20%C3%A9" and "X-Evil" not in ban["head"] and json.loads(ban["body"]) == {"delete_message_seconds": 604800}, dict(ban["head"]))
    # "ab%20" is 5 characters and each letter 6: 84 of them fit in 512.
    check("a long reason is cut between characters", one("DELETE", "/guilds/1/members/2")["head"]["X-Audit-Log-Reason"] == "ab%20" + "%C3%A9" * 84)

    def parts(c):
        mark = re.fullmatch(r"multipart/form-data; boundary=(\S+)", c["head"]["Content-Type"])[1].encode()
        rows = c["body"].split(b"--" + mark)
        assert rows[0] == b"" and rows[-1] == b"--\r\n"
        found = {}
        for row in rows[1:-1]:
            head, data = row[2:-2].split(b"\r\n\r\n", 1)
            found[re.search(rb' name="([^"]+)"', head)[1].decode()] = (head.decode(), data)
        return found
    f = parts([c for c in calls if c["path"] == "/channels/7/messages"][1])
    body = json.loads(f["payload_json"][1])
    check("several files in one message", f["files[0]"][1] == b"A\r\n\x00\xff" and 'filename="a.txt"' in f["files[0]"][0] and f["files[1]"][1] == b"B" and body["flags"] == 4160 and body["attachments"][1]["description"] == 'the "b"', body)
    f = parts(one("PATCH", "/channels/7/messages/1"))
    check("an edit with files", json.loads(f["payload_json"][1])["attachments"][0] == {"id": "9"} and "files[1]" in f)
    f = parts(one("POST", "/channels/7/threads"))
    check("a forum post with a file", json.loads(f["payload_json"][1]) == {"name": "Title", "message": {"content": "x"}, "applied_tags": ["3"]} and f["files[0]"][1] == b"C")
    f = parts(one("POST", "/guilds/1/stickers"))
    check("a sticker", f["name"][1] == b"name" and f["tags"][1] == b"smile" and f["file"][1] == b"\x89PNG" and "image/png" in f["file"][0])
    check("a reaction and a pin", one("PUT", "/channels/7/messages/1/reactions/%F0%9F%91%8D/@me") and one("PUT", "/channels/7/messages/pins/1"))
    check("all commands in one call", [c["name"] for c in json.loads(one("PUT", "/applications/99/guilds/1/commands")["body"])] == ["a", "B"])
    hook = one("POST", "/webhooks/5/secret?wait=true&with_components=true&thread_id=6")
    check("a webhook in a thread, without the bot token", hook and "Authorization" not in hook["head"] and one("DELETE", "/webhooks/5/secret/messages/8?thread_id=6"), [c["path"] for c in calls if "webhooks" in c["path"]])
    check("empty and broken answers", out["empty"] == "ok=true status=204 error=" and out["garbage"] == good, out)


def direct():
    r = Run("direct")
    p = accept()
    d = p.wait(2)
    check("login", d["token"] == "test-token" and d["intents"] == 5633 and "shard" not in d and d["presence"]["status"] == "idle" and d["presence"]["activities"] == [{"name": "trains", "type": 3}] and d["presence"]["since"] > 0, d)
    ready(p)
    who = {"channel_id": "7", "member": {"user": {"id": "42"}}}
    p.send(0, {**who, "id": "20", "token": "tok", "type": 2, "data": {"name": "report"}}, 2, "INTERACTION_CREATE")
    form = json.loads(call("/interactions/20/tok/callback")["body"])
    check("a command is answered with a form", form.get("type") == 9 and form["data"]["components"][0]["component"]["custom_id"] == "why", form)
    p.send(0, {**who, "id": "21", "token": "tok", "type": 5, "data": {"custom_id": "report", "components": [{"type": 18, "component": {"type": 4, "custom_id": "why", "value": "just so"}}]}}, 3, "INTERACTION_CREATE")
    check("the form is read", json.loads(call("/interactions/21/tok/callback")["body"]) == {"type": 4, "data": {"content": "just so", "flags": 64}})
    p.send(0, {**who, "id": "22", "token": "tok", "type": 4, "data": {"name": "x", "options": [{"type": 3, "name": "q", "value": "de", "focused": True}]}}, 4, "INTERACTION_CREATE")
    check("suggestions while typing", json.loads(call("/interactions/22/tok/callback")["body"]) == {"type": 8, "data": {"choices": [{"name": "de", "value": "v"}]}})
    message(p, 5, "!ask")
    time.sleep(0.2)
    message(p, 6, "not me", "43")
    p.send(0, {}, 7, "OTHER_ONE")
    message(p, 8, "it is me")
    check("waiting for one person", r.wait("answer it is me"))
    check("waiting ends in time", r.wait("none true"))
    r.wait("event OTHER_ONE")
    check("events met while waiting are not lost", r.text()[-3:] == ["none true", "event MESSAGE_CREATE", "event OTHER_ONE"], r.text())
    time.sleep(2.2)
    check("heartbeats with the last number", len(p.beats) >= 2 and p.beats[-1][1] == 8, p.beats)
    n = len(p.beats)
    message(p, 9, "!work")
    p.send(0, {}, 10, "LATER")
    check("work with keep_alive", r.wait("worked") and r.wait("event LATER"))
    check("heartbeats during it", len(p.beats) - n >= 2, p.beats[n:])
    # The connection breaks.
    p.drop()
    p = accept()
    check("resume after a dropped connection", p.wait(6) == {"token": "test-token", "session_id": "s1", "seq": 10} and p.path.startswith("/resume/?v=10"), p.path)
    p.send(0, {}, 11, "MISSED")
    p.send(0, None, 12, "RESUMED")
    check("missed events arrive", r.wait("event MISSED") and r.wait("event RESUMED"))
    # The server asks for another connection.
    p.send(7)
    p = accept(ack=False)
    check("reconnect when asked", (p.wait(6) or {}).get("seq") == 12)
    p.send(0, None, 13, "RESUMED")
    # It stops answering heartbeats.
    start = time.monotonic()
    q = accept()
    check("a dead connection is noticed", len(p.beats) == 1 and p.code == 4000 and time.monotonic() - start < 5, (p.beats, p.code))
    check("and resumed", (q.wait(6) or {}).get("seq") == 13)
    # The session is gone for good.
    start = time.monotonic()
    q.send(9, False)
    p = accept()
    gone = time.monotonic() - start
    d = p.wait(2)
    check("a new login after an invalid session", d and d["presence"]["status"] == "idle" and 0.9 < gone < 6, gone)
    ready(p, "s2")
    # Nonsense from the server is passed over.
    for junk in (b"", b"{", b"[]", b'{"op":"x"}', b'{"op":0,"d":', b"null", b'{"op":99,"d":{}}', b'{"op":0,"t":5,"d":{}}'): p.frame(junk)
    p.send(0, {"big": "x" * 300000}, 2, "BIG")
    check("nonsense is passed over, a large event is not", r.wait("event BIG"), r.text()[-5:])
    p.close(4004)
    check("a refused token ends it", r.end() == 0 and r.text()[-1] == "closed Discord refused the bot token", r.text()[-3:])


def background():
    r = Run("run")
    p = accept()
    p.wait(2)
    ready(p)
    check("ready in the background", r.wait("ready 99 shard 0"))
    message(p, 2, "!sleep")
    start = r.wait("asleep")
    for n in range(3000): p.send(0, {"n": n}, 3 + n, "FLOOD")
    end = r.wait("awake")
    beats = [b for b, _ in p.beats if start < b < end]
    check("heartbeats while the bot is busy", end - start > 2.9 and len(beats) >= 2, beats)
    message(p, 3003, "!count")
    check("nothing is lost meanwhile", r.wait("floods 3000"), r.text())
    d = p.wait(3)
    check("the status reaches the server", d and d["status"] == "dnd" and d["activities"] == [], d)
    p.drop()
    p = accept()
    check("resume in the background", (p.wait(6) or {}).get("seq") == 3003)
    p.send(0, None, 3004, "RESUMED")
    message(p, 3005, "!leave")
    # More than the pipe holds, so the worker is stuck when the bot leaves.
    try:
        for n in range(20000): p.send(0, {"n": 3000 + n}, 3006 + n, "FLOOD")
    except OSError: pass
    check("leaving with a full queue", r.end() == 0 and r.text()[-2:] == ["leaving", "left"], r.text()[-3:])
    time.sleep(0.3)
    check("the connection is closed", p.over, p.code)
    r = Run("run")
    p = accept()
    p.wait(2)
    p.close(4014)
    check("a final stop in the background", r.end() == 0 and r.text()[-2:] == ["closed an intent is not switched on for this bot in the Developer Portal", "left"], r.text())


def shards():
    r = Run("shards")
    peers = [accept(), accept()]
    logins = {p.wait(2)["shard"][0]: p for p in peers}
    check("two of four shards log in", sorted(logins) == [1, 2], logins)
    for n, p in logins.items():
        ready(p, f"s{n}")
        p.send(0, {"id": str((4 * 7 + n) << 22), "name": "g"}, 2, "GUILD_CREATE")
    for n, p in logins.items():
        gid = str((4 * 7 + n) << 22)
        check(f"events and requests of shard {n}", r.wait(f"guild {gid} shard {n} true") and p.wait(8) == {"guild_id": gid, "query": "", "limit": 0}, r.text())
    logins[1].drop()
    p = accept()
    check("one shard resumes alone", (p.wait(6) or {}).get("session_id") == "s1" and not logins[2].over)
    p.close(4004)
    check("and a final stop ends all", r.end() == 0 and logins[2].over, r.text())


def unreachable():
    s = socket.create_server(("127.0.0.1", 0))
    port = s.getsockname()[1]
    s.close()
    start = time.monotonic()
    r = Run("unreachable", WS=f"ws://127.0.0.1:{port}/")
    code = r.end(20)
    check("giving up on a gateway that is not there", code == 0 and r.text()[0].startswith("closed cannot reach the gateway: ") and time.monotonic() - start < 6, r.text())


api = ThreadingHTTPServer(("127.0.0.1", 0), Api)
threading.Thread(target=api.serve_forever, daemon=True).start()
gate = socket.create_server(("127.0.0.1", 0))
gate.settimeout(20)
HTTP, WS = f"http://127.0.0.1:{api.server_port}", f"ws://127.0.0.1:{gate.getsockname()[1]}/"
for part in (rest, direct, background, shards, unreachable):
    if len(sys.argv) > 2 and part.__name__ not in sys.argv[2:]: continue
    try: part()
    except Exception as e: check(part.__name__, False, repr(e))
print("result:", "all passed" if not failed else f"{len(failed)} failed")
sys.exit(bool(failed))
