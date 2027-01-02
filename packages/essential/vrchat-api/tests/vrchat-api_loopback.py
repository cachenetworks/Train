"""Runs the built loopback program against a mock server on 127.0.0.1.

    python3 tests/vrchat-api_loopback.py tests/loopback/build/debug/vrchat-loopback

No VRChat service is contacted. Python 3 standard library only.
"""
import base64, glob, hashlib, json, os, struct, subprocess, sys, threading, time
from http.server import BaseHTTPRequestHandler, ThreadingHTTPServer
from urllib.parse import parse_qs, unquote, urlsplit

USR = "usr_c1644b5b-3ca4-45b4-97c6-a2a0de70d469"
GRP = "grp_71a7ff59-112c-4e78-a990-c7cc650776e5"
WRLD = "wrld_4432ea9b-729c-46e3-8eaf-846aa0a37fdd"
AVTR = "avtr_912d66a4-4714-43b8-8407-7de2cafbf55b"
GROL = "grol_459d3911-f672-44bc-b84d-e54ffe7960fe"
NOT = "not_00000000-0000-0000-0000-000000000001"
FRQ = "frq_00000000-0000-0000-0000-000000000002"
FILE = "file_ce35d830-e20a-4df0-a6d4-5aaef4508044"
PRNT = "prnt_0a0aa0a0-85ea-42eb-b2f7-4840d7f341fa"
INST = f"12345~hidden({USR})~region(eu)"
PLACE = f"{WRLD}:{INST}"
AGENT = "Loop Test/1.2.3 tester@train.invalid"
PNG = bytes([137, 80, 78, 71, 13, 10, 26, 10, 0, 255, 45, 45])
OK = {"success": {"message": "Ok!", "status_code": 200}}

problems = []
counts = {}
spaced = []
sessions = {}   # the value of `auth` -> [account, whether the second factor is done]
lock = threading.Lock()


def problem(text):
    with lock:
        problems.append(text)


def user(name="Plain", **more):
    return {"id": USR, "displayName": name, "status": "join me", "statusDescription": "hi", "location": PLACE,
            "isFriend": True, "last_platform": "standalonewindows", "tags": ["system_trust_basic", "language_eng"], **more}


world = {"id": WRLD, "name": "The Black Cat", "authorId": USR, "authorName": "Spookyghostboo", "capacity": 40,
         "occupants": 812, "favorites": 5, "visits": 9, "tags": [], "releaseStatus": "public",
         "instances": [[INST, 8], ["777~region(jp)", 3]]}
instance = {"location": PLACE, "instanceId": INST, "worldId": WRLD, "world": world, "n_users": 8, "userCount": 8,
            "capacity": 40, "full": False, "type": "hidden", "shortName": None}
avatar = {"id": AVTR, "name": "Robot", "authorId": USR, "tags": [], "releaseStatus": "private"}
group = {"id": GRP, "name": "Trains", "shortCode": "TRAIN", "discriminator": "1234", "memberCount": 52, "ownerId": USR}
member = {"id": "gmem_x", "groupId": GRP, "userId": USR, "roleIds": [GROL], "user": user(), "membershipStatus": "member"}
role = {"id": GROL, "name": "Driver", "permissions": ["group-bans-manage", "group-data-manage"]}
post = {"id": NOT, "title": "First", "text": "x", "visibility": "public", "authorId": USR}
invite = {"id": NOT, "type": "invite", "senderUserId": USR, "senderUsername": "Plain", "message": "come",
          "details": {"worldId": PLACE, "worldName": "The Black Cat"}}
favorite = {"id": "fvrt_x", "favoriteId": WRLD, "type": "world", "tags": ["worlds1"]}
picture = {"id": FILE, "name": "p", "mimeType": "image/png", "tags": ["gallery"], "versions": [{"version": 0}, {"version": 2}, {"version": 1}]}
everyone = [user(f"Friend {i}", id=f"usr_00000000-0000-0000-0000-{i:012d}") for i in range(250)]


def made(kind, **more):
    return {"worldId": WRLD, "type": kind, "region": "eu", **more}


groups = {"ownerId": GRP, "groupAccessType": "members", "queueEnabled": True, "ageGate": True, "displayName": "Meetup"}
instances_wanted = [
    made("public"), made("hidden", ownerId=USR), made("friends", ownerId=USR),
    made("private", ownerId=USR, canRequestInvite=True), made("private", ownerId=USR),
    {**made("group"), "region": "use", **groups, "roleIds": [GROL]},
    {**made("group"), "region": "use", **groups, "groupAccessType": "plus"},
    {**made("group"), "region": "use", **groups, "groupAccessType": "public"},
]
instances_made = []
join_answers = []

G = f"/groups/{GRP}"
# What each call must look like: method and address, the body it must carry,
# and the answer.
calls = {
    f"GET /users/{USR}": (None, user()),
    "GET /users/8JoV9XEdpo": (None, {"id": 5, "displayName": None, "tags": ["a", 7, None], "isFriend": "yes"}),
    f"GET /profile/{USR}": (None, {"id": USR, "bio": "Hi ä"}),
    "GET /users?search=a%26b%20c&n=10&offset=0": (None, [user()]),
    f"PUT /users/{USR}": ({"status": "ask me", "statusDescription": 'say "hi"'}, user()),
    f"PUT /profile/{USR}": ({"bio": "line\nline"}, {"id": USR}),
    "GET /auth/user/friends?offline=true&n=100&offset=0": (None, everyone[:98]),
    f"GET /user/{USR}/friendStatus": (None, {"isFriend": False, "incomingRequest": True, "outgoingRequest": False}),
    f"POST /user/{USR}/friendRequest": (None, {"id": FRQ, "type": "friendRequest"}),
    f"DELETE /user/{USR}/friendRequest": (None, OK),
    f"DELETE /auth/user/friends/{USR}": (None, (400, {"error": {"message": '"Users are not friends"', "status_code": 400}})),
    f"GET /worlds/{WRLD}": (None, world),
    "GET /worlds?search=cat&sort=heat&n=5&offset=10": (None, [world]),
    "GET /worlds/active?n=5&offset=0": (None, [world]),
    "GET /worlds/recent?n=5&offset=0": (None, [world]),
    "GET /worlds/favorites?n=5&offset=0": (None, []),
    f"GET /instances/{PLACE}": (None, instance),
    f"DELETE /instances/{PLACE}": (None, instance),
    f"POST /invite/myself/to/{PLACE}": (None, {"id": NOT}),
    f"GET /avatars/{AVTR}": (None, avatar),
    "GET /avatars?user=me&releaseStatus=all&n=10&offset=0": (None, [avatar]),
    "GET /avatars/favorites?n=10&offset=0": (None, []),
    f"PUT /avatars/{AVTR}/select": (None, user()),
    f"GET {G}": (None, group),
    f"GET /users/{USR}/groups": (None, [{**group, "id": "gmem_x", "groupId": GRP}]),
    "GET /groups?query=train&n=10&offset=0": (None, [group]),
    f"GET {G}/members?n=50&offset=0": (None, [member]),
    f"GET {G}/members/{USR}": (None, member),
    f"GET {G}/roles": (None, [role]),
    f"GET {G}/roles?n=100&offset=0": (None, [role]),
    f"GET {G}/roles?n=100&offset=1": (None, [role]),
    f"GET {G}/bans?n=50&offset=0": (None, [{**member, "bannedAt": "2026-01-01T00:00:00Z"}]),
    f"GET {G}/requests?n=50&offset=0": (None, []),
    f"GET {G}/auditLogs?n=50&offset=0": (None, {"results": [{"id": "gaud_x", "eventType": "group.user.ban", "actorDisplayName": "Plain"}], "totalCount": 1, "hasNext": False}),
    f"GET {G}/auditLogs?n=100&offset=0": (None, {"results": [{"id": "gaud_x", "eventType": "group.user.ban"}], "totalCount": 1, "hasNext": False}),
    f"GET {G}/instances": (None, [{"instanceId": INST, "location": PLACE, "memberCount": 6, "world": world}]),
    f"GET {G}/announcement": (None, {**post, "title": "News"}),
    f"POST {G}/announcement": ({"title": "T", "text": "W", "sendNotification": True}, post),
    f"GET {G}/posts?n=10&offset=0": (None, {"posts": [post], "total": 1}),
    f"POST {G}/posts": ({"title": "T", "text": "W", "visibility": "public", "sendNotification": False}, post),
    f"DELETE {G}/posts/{NOT}": (None, OK),
    f"DELETE {G}/members/{USR}": (None, b""),
    f"POST {G}/bans": ({"userId": USR}, member),
    f"DELETE {G}/bans/{USR}": (None, member),
    f"POST {G}/invites": ({"userId": USR}, OK),
    f"PUT {G}/members/{USR}/roles/{GROL}": (None, [GROL]),
    f"DELETE {G}/members/{USR}/roles/{GROL}": (None, []),
    f"POST {G}/join": (None, member),
    f"POST {G}/leave": (None, b""),
    "GET /auth/user/notifications?n=100&offset=0": (None, [
        {"id": FRQ, "type": "friendRequest", "senderUserId": USR, "details": "{}"},
        {**invite, "details": json.dumps(invite["details"])}]),
    "GET /notifications?limit=20": (None, [{"id": NOT, "type": "group.invite", "title": "Join us", "version": 2, "data": {}}]),
    f"PUT /auth/user/notifications/{FRQ}/accept": (None, OK),
    f"PUT /auth/user/notifications/{NOT}/hide": (None, OK),
    f"PUT /auth/user/notifications/{NOT}/see": (None, OK),
    f"POST /notifications/{NOT}/respond": ({"responseType": "accept", "responseData": ""}, OK),
    f"POST /invite/{USR}": ({"instanceId": PLACE}, invite),
    f"POST /requestInvite/{USR}": ({}, invite),
    f"POST /invite/{NOT}/response": ({"responseSlot": 3}, invite),
    "GET /favorites?type=world&n=50&offset=0": (None, [favorite]),
    "GET /favorite/groups?n=50&offset=0": (None, [{"name": "worlds1", "displayName": "Best", "type": "world"}]),
    "POST /favorites": ({"type": "world", "favoriteId": WRLD, "tags": ["worlds1"]}, favorite),
    f"DELETE /favorites/{WRLD}": (None, OK),
    "GET /files?tag=gallery&n=10&offset=0": (None, [picture]),
    f"GET /file/{FILE}": (None, picture),
    f"DELETE /file/{FILE}": (None, OK),
    f"GET /file/{FILE}/1/file": (None, b"UnityFS\0 an avatar"),
    "GET /auth/user/playermoderations": (None, [{"type": "block", "targetUserId": USR, "targetDisplayName": "X"}]),
    "POST /auth/user/playermoderations": ({"moderated": USR, "type": "block"}, {"type": "block"}),
    "PUT /auth/user/unplayermoderate": ({"moderated": USR, "type": "block"}, OK),
    "GET /inventory?n=10&offset=0": (None, {"data": [{"id": "inv_x"}], "totalCount": 1}),
    f"GET /prints/user/{USR}": (None, [{"id": PRNT}]),
    f"DELETE /prints/{PRNT}": (None, b""),
    "GET /visits": (None, 98765),
    "GET /config": (None, {"clientApiKey": "x"}),
    "GET /health": (None, (401, {"error": {"message": '"Missing Credentials"', "status_code": 401}})),
    "POST /calendar/echo?x=%2e%2E/..": ({"a": 1}, {}),
    "GET /spaced": (None, {}),
    "GET /broken/cut?n=10&offset=0": (None, b'[{"id": "x"'),
    "GET /broken/empty?n=10&offset=0": (None, b""),
    "GET /broken/text?n=10&offset=0": (None, b"hello"),
    "GET /broken/deep?n=10&offset=0": (None, b"[" * 100000),
    "GET /broken/html500": (None, (500, b"<html>Bad gateway</html>")),
    "GET /broken/nasty": (None, (400, {"error": {"message": "bad\x1b[31m\nred\x00"}})),
    "GET /broken/long": (None, (400, {"error": {"message": "x" * 100000}})),
}

ACCOUNTS = {"plain": None, "totp": ["totp", "otp"], "email": ["emailOtp"], "otp": ["otp"], "odd": ["passkey"]}


def no_secrets_in_processes():
    """No process may carry the login or the session on its command line."""
    for name in glob.glob("/proc/[0-9]*/cmdline"):
        try:
            line = open(name, "rb").read()
        except OSError:
            continue
        for secret in (b"authcookie_", b"Basic ", b"twoFactorAuth", b"authToken", b"tester@train"):
            if secret in line and b"loopback.py" not in line:
                problem(f"{secret} on the command line {line[:80]}")


class Handler(BaseHTTPRequestHandler):
    protocol_version = "HTTP/1.1"

    def log_message(self, *_):
        pass

    def answer(self, status, body, headers=()):
        if not isinstance(body, bytes):
            body = json.dumps(body).encode()
        self.send_response(status)
        for name, value in headers:
            self.send_header(name, value)
        self.send_header("Content-Length", str(len(body)))
        self.end_headers()
        self.wfile.write(body)

    def account(self):
        """The session in the cookies, as [account, done], or None."""
        cookies = dict(p.split("=", 1) for p in self.headers.get("Cookie", "").split("; ") if "=" in p)
        return sessions.get(cookies.get("auth")), cookies

    def me(self, name, headers=()):
        self.answer(200, user(name.capitalize(), onlineFriends=[USR, "usr_x"]), headers)

    def login(self, cookies):
        no_secrets_in_processes()
        if "auth" in cookies:
            problem("the old session went along with a login")
        pair = base64.b64decode(self.headers["Authorization"].split(" ", 1)[1]).decode()
        if pair.count(":") != 1:
            problem(f"bad pair {pair}")
        name, password = map(unquote, pair.split(":"))
        counts[name] = counts.get(name, 0) + 1
        if name == "us er:ä@x" and password == 'p:%ä+"\n':
            name, password = "plain", "pw"
        if name == "limited":
            return self.answer(429, {"error": {"message": "Too many logins", "status_code": 429}}, [("Retry-After", "120")])
        if password != "pw":
            return self.answer(401, {"error": {"message": '"Invalid Username/Email or Password"', "status_code": 401}})
        if name == "html":
            return self.answer(200, b"<html>hi</html>")
        if name == "list":
            return self.answer(200, [1, 2])
        if name == "cookie":
            return self.answer(200, user(), [("Set-Cookie", 'auth=a"b c; Path=/')])
        token = f"authcookie_{len(sessions):08d}-0000-0000-0000-000000000000"
        cookie = [("Set-Cookie", "other=1; Path=/"), ("Set-Cookie", f"auth={token}; Max-Age=31556952; Path=/; HttpOnly")]
        if name == "nobody":
            return self.answer(200, {}, cookie)
        ways = ACCOUNTS[name]
        known = cookies.get("twoFactorAuth") == f"remembered.{name}"
        sessions[token] = [name, ways is None or known]
        if sessions[token][1]:
            return self.me(name, cookie)
        self.answer(200, {"requiresTwoFactorAuth": ways}, cookie)

    def upgrade(self, query):
        no_secrets_in_processes()
        token = parse_qs(query).get("authToken", [""])[0]
        if self.headers.get("User-Agent") != AGENT:
            problem("no User-Agent at the events")
        if token not in sessions:
            return self.answer(401, {})
        counts["ws"] = number = counts.get("ws", 0) + 1
        if number in (3, 4):
            return self.answer(503, {})
        accept = base64.b64encode(hashlib.sha1((self.headers["Sec-WebSocket-Key"] + "258EAFA5-E914-47DA-95CA-C5AB0DC85B11").encode()).digest()).decode()
        self.send_response(101)
        for name, value in (("Upgrade", "websocket"), ("Connection", "Upgrade"), ("Sec-WebSocket-Accept", accept)):
            self.send_header(name, value)
        self.end_headers()
        self.close_connection = True

        def send(text):
            data = (text if isinstance(text, str) else json.dumps(text)).encode()
            head = bytes([0x81, len(data)]) if len(data) < 126 else b"\x81\x7e" + struct.pack(">H", len(data))
            self.wfile.write(head + data)
            self.wfile.flush()

        def event(kind, content):
            send({"type": kind, "content": json.dumps(content)})

        if number == 1:
            online = {"userId": USR, "user": user(), "location": PLACE, "canRequestInvite": True}
            event("friend-online", online)
            event("friend-online", online)
            send('{"type": "friend-online", "content')
            send("[1, 2]")
            send({"type": "bad\x1b[31m", "content": "{}"})
            event("friend-active", {"userid": USR, "platform": "web"})
            send({"type": "see-notification", "content": NOT})
            send({"type": "clear-notification"})
            event("notification", invite)
            event("group-member-updated", {"member": member})
            send({"type": "user-update", "content": {"userId": USR, "user": user(status="busy")}})
            time.sleep(1.2)
            self.connection.shutdown(2)     # without a closing frame
        elif number == 2:
            send({"err": "service down"})
        elif number == 5:
            self.connection.settimeout(5)
            got = self.rfile.read(6)
            if got[0] != 0x89:
                problem(f"expected a ping, got {got}")
            self.wfile.write(b"\x8a\x00")
            time.sleep(1)
            send({"err": f"authToken {token} doesn't correspond with an active session", "authToken": token, "ip": "1.2.3.4"})
        else:
            time.sleep(1)

    def handle_call(self):
        raw = self.rfile.read(int(self.headers.get("Content-Length") or 0))
        parts = urlsplit(self.path)
        if parts.path == "/pipeline":
            return self.upgrade(parts.query)
        if self.headers.get_all("User-Agent") != [AGENT]:
            problem(f"User-Agent {self.headers.get_all('User-Agent')}")
        if parts.path == "/elsewhere.png":
            if "Cookie" in self.headers or "Authorization" in self.headers:
                problem("the session went to another server")
            return self.answer(200, PNG)
        if not self.path.startswith("/api/1/"):
            problem(f"outside the API: {self.path}")
            return self.answer(404, {})
        path = self.path[len("/api/1"):]
        here = f"http://127.0.0.1:{self.server.server_port}"
        if path == "/image/loop":   # without the session after its first step
            return self.answer(302, b"", [("Location", f"{here}/api/1/image/loop")])
        session, cookies = self.account()
        if path == "/auth/user" and "Authorization" in self.headers:
            return self.login(cookies)
        missing = (401, {"error": {"message": '"Missing Credentials"', "status_code": 401}})
        if session is None and path not in ("/config", "/health"):
            return self.answer(*missing)
        if path == "/auth/user":
            return self.me(session[0]) if session[1] else self.answer(200, {"requiresTwoFactorAuth": ACCOUNTS[session[0]]})
        if path == "/logout":
            sessions.pop(cookies["auth"])
            return self.answer(200, OK, [("Set-Cookie", "auth=; Expires=Tue, 01 Jan 2030 00:00:00 GMT; Path=/")])
        codes = {"/auth/twofactorauth/totp/verify": "123456", "/auth/twofactorauth/emailotp/verify": "654321", "/auth/twofactorauth/otp/verify": "abcd-1234"}
        if path in codes and self.command == "POST":
            if json.loads(raw) != {"code": codes[path]}:
                return self.answer(400, {"verified": False})
            session[1] = True
            return self.answer(200, {"verified": True}, [("Set-Cookie", f"twoFactorAuth=remembered.{session[0]}; Path=/; HttpOnly")])
        if not session or not session[1]:
            if path not in ("/config", "/health"):
                return self.answer(*missing)
        counts[path] = n = counts.get(path, 0) + 1
        slow = {"error": {"message": "slow down", "status_code": 429}}
        if path == "/limited/twice":
            return self.answer(200, {}) if n == 3 else self.answer(429, slow, [("Retry-After", "1")])
        if path == "/limited/always":
            return self.answer(429, slow)
        if path == "/limited/long":
            return self.answer(429, slow, [("Retry-After", "3600")])
        if path == "/spaced":
            spaced.append(time.monotonic())
        if path == "/broken/moved":
            return self.answer(302, b"", [("Location", "http://127.0.0.1:1/")])
        if path.startswith("/auth/user/friends?offline=false&n=100&offset="):
            # Two friends are left out of the first page, as VRChat does.
            at = int(path.rsplit("=", 1)[1])
            return self.answer(200, everyone[at:at + (98 if at == 0 else 100)])
        if path == "/instances":
            instances_made.append(json.loads(raw))
            return self.answer(200, instance)
        if path == f"{G}/requests/{USR}" and self.command == "PUT":
            join_answers.append(json.loads(raw))
            return self.answer(200, b"")
        if path == "/file/image":
            line = self.headers["Content-Type"].split("boundary=")[1]
            want = (f'--{line}\r\nContent-Disposition: form-data; name="tag"\r\n\r\ngallery\r\n--{line}\r\nContent-Disposition: form-data; '
                    f'name="file"; filename="image.png"\r\nContent-Type: image/png\r\n\r\n').encode() + PNG + f"\r\n--{line}--\r\n".encode()
            if raw != want:
                problem(f"upload {raw}")
            return self.answer(200, picture)
        moves = {f"/image/{FILE}/2/256": f"{here}/elsewhere.png", "/image/ftp": "ftp://127.0.0.1/x"}
        if path in moves:
            return self.answer(302, b"", [("Location", moves[path])])
        key = f"{self.command} {path}"
        if key not in calls:
            problem(f"unexpected call {key}")
            return self.answer(404, {})
        want, give = calls[key]
        got = json.loads(raw) if raw else None
        if got != want:
            problem(f"{key}: body {got}, want {want}")
        if self.command != "GET" and "Content-Length" not in self.headers:
            problem(f"{key}: no Content-Length")
        status, body = give if isinstance(give, tuple) else (200, give)
        with lock:
            counts[key] = counts.get(key, 0) + 1
        self.answer(status, body)

    do_GET = do_POST = do_PUT = do_DELETE = handle_call


class Server(ThreadingHTTPServer):
    daemon_threads = True

    def handle_error(self, *_):
        if isinstance(sys.exc_info()[1], ConnectionError):
            return      # the program hung up first
        problem(f"the mock server failed: {sys.exc_info()[1]!r}")


server = Server(("127.0.0.1", 0), Handler)
threading.Thread(target=server.serve_forever, daemon=True).start()
here = f"127.0.0.1:{server.server_port}"
run = subprocess.run([os.path.abspath(sys.argv[1])], env={**os.environ, "VRC_API": f"http://{here}/api/1/", "VRC_WS": f"ws://{here}/pipeline"},
                     stdout=subprocess.PIPE, stderr=subprocess.STDOUT, timeout=180)
print(run.stdout.decode(errors="replace"), end="")
never = [k for k in calls if k not in counts]
if never:
    problem(f"never called: {never}")
if instances_made != instances_wanted:
    problem(f"instances {instances_made}")
if join_answers != [{"action": "accept", "block": False}, {"action": "reject", "block": True}]:
    problem(f"answers to requests to join {join_answers}")
if counts.get("limited") != 1:
    problem(f"a login was tried {counts.get('limited')} times after a 429")
if counts.get("/limited/twice") != 3 or counts.get("/limited/always") != 2 or counts.get("/limited/long") != 1:
    problem(f"retries: {counts}")
if any(b - a < 0.28 for a, b in zip(spaced, spaced[1:])) or len(spaced) != 3:
    problem(f"spacing {spaced}")
for p in problems:
    print("PROBLEM:", p)
if run.returncode or problems or not run.stdout.endswith(b"all passed\n"):
    sys.exit(f"failed, exit status {run.returncode}")
print(f"{len(counts)} kinds of request verified")
