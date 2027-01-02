#!/usr/bin/env python3
"""Loopback test: a small mock of Redis, and the example program against it.

    redis_loopback.py PATH/TO/redis-example

Replies follow the RESP2 and RESP3 specification byte for byte, and every send
is cut into random pieces (pipelined replies are joined first).
"""
import fnmatch, random, socket, subprocess, sys, threading, time

PASSWORD = 'p@ss "w\\rd'
lock = threading.Condition()
dbs = [{}, {}]
versions = {}  # (db, key) -> counter, for WATCH
expiry = {}
clients = {}
counts = {"INCRDROP": 0}
rng = random.Random(1)


class Err(str): pass
class Simple(str): pass
class Double(float): pass
class Map(list): pass          # flat key, value
class Set_(list): pass
class Push(list): pass
class Raw(bytes): pass
class NullArray: pass
OK = Simple("OK")


def num(x):
    return str(int(x)) if x == int(x) else repr(float(x))


def enc(v, r3):
    if isinstance(v, Raw): return bytes(v)
    if isinstance(v, Err): return b"-%s\r\n" % v.encode()
    if isinstance(v, Simple): return b"+%s\r\n" % v.encode()
    if v is None: return b"_\r\n" if r3 else b"$-1\r\n"
    if v is NullArray: return b"_\r\n" if r3 else b"*-1\r\n"
    if isinstance(v, int): return b":%d\r\n" % v
    if isinstance(v, Double):
        s = num(v).encode()
        return b",%s\r\n" % s if r3 else b"$%d\r\n%s\r\n" % (len(s), s)
    if isinstance(v, str): v = v.encode()
    if isinstance(v, bytes): return b"$%d\r\n%s\r\n" % (len(v), v)
    t = b"*"
    n = len(v)
    if r3 and isinstance(v, Map): t, n = b"%", n // 2
    if r3 and isinstance(v, Set_): t = b"~"
    if r3 and isinstance(v, Push): t = b">"
    return t + b"%d\r\n" % n + b"".join(enc(x, r3) for x in v)


class Client:
    next_id = 0

    def __init__(self, sock, password):
        Client.next_id += 1
        self.id, self.sock, self.password = Client.next_id, sock, password
        self.db, self.r3, self.authed = 0, False, password is None
        self.queue, self.bad, self.watch = None, False, {}
        self.subs, self.psubs = [], []
        self.send_lock = threading.Lock()

    def send(self, data):
        with self.send_lock:
            i = 0
            step = max(1, len(data) // 40)
            while i < len(data):
                n = rng.randint(1, step + 6)
                self.sock.sendall(data[i:i + n])
                i += n
                if rng.random() < 0.05: time.sleep(0.002)

    def kill(self):
        try: self.sock.shutdown(socket.SHUT_RDWR)
        except OSError: pass

    def value(self, key, kind):
        d = dbs[self.db]
        if (self.db, key) in expiry and expiry[self.db, key] <= time.time():
            d.pop(key, None)
            del expiry[self.db, key]
        v = d.get(key)
        if v is not None and type(v) is not kind: raise TypeError
        return v

    def touch(self, key):
        versions[self.db, key] = versions.get((self.db, key), 0) + 1

    def subscribe(self, verb, names):
        target = self.psubs if verb[:1] == b"p" else self.subs
        out = b""
        for n in names:
            if verb.endswith(b"unsubscribe"):
                if n in target: target.remove(n)
            elif n not in target:
                target.append(n)
            out += enc(Push([verb, n, len(self.subs) + len(self.psubs)]), self.r3)
        return Raw(out)

    def run(self, a):
        verb = a[0].upper().decode()
        d = dbs[self.db]
        if verb == "HELLO":
            if len(a) > 4 and a[4] == b"leak-me":
                return Err("ERR unknown command `HELLO`, with args beginning with: `%s`" % "`, `".join(x.decode() for x in a[1:]))
            if len(a) > 2:
                if self.password is None or a[4].decode() != self.password:
                    return Err("WRONGPASS invalid username-password pair or user is disabled.")
                self.authed = True
            if not self.authed: return Err("NOAUTH Authentication required.")
            self.r3 = a[1] == b"3"
            return Map([b"server", b"redis", b"proto", 3, b"modules", []])
        if verb == "AUTH":
            if self.password is None or a[-1].decode() != self.password:
                return Err("WRONGPASS invalid username-password pair or user is disabled.")
            self.authed = True
            return OK
        if not self.authed: return Err("NOAUTH Authentication required.")
        if verb in ("SUBSCRIBE", "PSUBSCRIBE", "UNSUBSCRIBE", "PUNSUBSCRIBE"):
            return self.subscribe(a[0].lower(), a[1:])
        if verb == "PING":
            if (self.subs or self.psubs) and not self.r3: return [b"pong", b""]
            return Simple("PONG")
        if verb == "ECHO": return a[1]
        if verb == "SELECT":
            self.db = int(a[1])
            return OK
        if verb == "CLIENT":
            sub = a[1].upper()
            if sub == b"ID": return self.id
            if a[2].upper() == b"ID":
                victim = clients.get(int(a[3]))
                if victim: victim.kill()
                return int(victim is not None)
            victims = [c for c in clients.values() if c.subs or c.psubs]
            for c in victims: c.kill()
            return len(victims)
        k = a[1] if len(a) > 1 else None
        if verb == "GET": return self.value(k, bytes)
        if verb == "MGET": return [d.get(x) for x in a[1:]]
        if verb == "SET":
            opts = [x.upper() for x in a[3:]]
            exists = k in d
            if (b"NX" in opts and exists) or (b"XX" in opts and not exists): return None
            d[k] = a[2]
            expiry.pop((self.db, k), None)
            if b"PX" in opts: expiry[self.db, k] = time.time() + int(a[3 + opts.index(b"PX") + 1]) / 1000
            self.touch(k)
            return OK
        if verb in ("INCR", "INCRBY"):
            old = self.value(k, bytes) or b"0"
            try: n = int(old) + (int(a[2]) if verb == "INCRBY" else 1)
            except ValueError: return Err("ERR value is not an integer or out of range")
            d[k] = b"%d" % n
            self.touch(k)
            return n
        if verb == "DEL":
            n = sum(1 for x in a[1:] if d.pop(x, None) is not None)
            for x in a[1:]: self.touch(x)
            return n
        if verb == "EXISTS": return int(k in d)
        if verb == "EXPIRE":
            expiry[self.db, k] = time.time() + int(a[2])
            return int(k in d)
        if verb == "TTL":
            if k not in d: return -2
            if (self.db, k) not in expiry: return -1
            return round(expiry[self.db, k] - time.time())
        if verb == "PERSIST": return int(expiry.pop((self.db, k), None) is not None)
        if verb == "TYPE":
            return Simple({bytes: "string", dict: "hash", list: "list", set: "set", Zset: "zset"}.get(type(d.get(k)), "none"))
        if verb == "HSET":
            h = self.value(k, dict)
            if h is None: h = d[k] = {}
            new = a[2] not in h
            h[a[2]] = a[3]
            return int(new)
        if verb == "HINCRBY":
            h = d.setdefault(k, {})
            n = int(h.get(a[2], b"0")) + int(a[3])
            h[a[2]] = b"%d" % n
            return n
        if verb == "HGET": return (self.value(k, dict) or {}).get(a[2])
        if verb == "HGETALL": return Map([x for kv in (self.value(k, dict) or {}).items() for x in kv])
        if verb == "HDEL": return sum(1 for f in a[2:] if d.get(k, {}).pop(f, None) is not None)
        if verb in ("LPUSH", "RPUSH"):
            l = self.value(k, list)
            if l is None: l = d[k] = []
            for x in a[2:]: l.insert(0 if verb == "LPUSH" else len(l), x)
            lock.notify_all()
            return len(l)
        if verb in ("LPOP", "RPOP"):
            l = self.value(k, list)
            if not l: return None
            x = l.pop(0 if verb == "LPOP" else -1)
            if not l: del d[k]
            return x
        if verb in ("BLPOP", "BRPOP"):
            end = time.time() + (float(a[-1]) or 30)
            while True:
                for key in a[1:-1]:
                    l = self.value(key, list)
                    if l:
                        x = l.pop(0 if verb == "BLPOP" else -1)
                        if not l: del d[key]
                        return [key, x]
                if time.time() >= end or not lock.wait(end - time.time()): return NullArray
        if verb == "LLEN": return len(self.value(k, list) or [])
        if verb == "LRANGE": return cut(self.value(k, list) or [], a[2], a[3])
        if verb == "SADD":
            s = self.value(k, set)
            if s is None: s = d[k] = set()
            n = len(set(a[2:]) - s)
            s.update(a[2:])
            return n
        if verb == "SREM":
            s = d.get(k, set())
            n = len(s & set(a[2:]))
            s.difference_update(a[2:])
            return n
        if verb == "SISMEMBER": return int(a[2] in d.get(k, set()))
        if verb == "SMEMBERS": return Set_(sorted(d.get(k, set())))
        if verb == "SCARD": return len(d.get(k, set()))
        z = self.value(k, Zset) if verb.startswith("Z") else None
        if z is None: z = Zset()
        order = sorted(z, key=lambda m: (z[m], m))
        if verb in ("ZADD", "ZINCRBY"):
            d[k] = z
            new = a[3] not in z
            z[a[3]] = float(a[2]) + (z.get(a[3], 0) if verb == "ZINCRBY" else 0)
            return int(new) if verb == "ZADD" else Double(z[a[3]])
        if verb == "ZSCORE": return Double(z[a[2]]) if a[2] in z else None
        if verb == "ZRANK": return order.index(a[2]) if a[2] in z else None
        if verb == "ZCARD": return len(z)
        if verb == "ZREM": return sum(1 for m in a[2:] if z.pop(m, None) is not None)
        if verb == "ZRANGE":
            got = cut(order, a[2], a[3])
            if len(a) == 4: return got
            if self.r3: return [[m, Double(z[m])] for m in got]
            return [x for m in got for x in (m, Double(z[m]))]
        if verb in ("SCAN", "HSCAN", "SSCAN", "ZSCAN"):
            rest = a[2:] if verb == "SCAN" else a[3:]
            cursor = int(a[1] if verb == "SCAN" else a[2])
            opts = {rest[i].upper(): rest[i + 1] for i in range(0, len(rest), 2)}
            pat = opts.get(b"MATCH", b"*")
            if verb == "SCAN":
                # Small steps, with a repeat, as the real command may do.
                every = sorted(d)
                got = [x for x in every[max(0, cursor - 1):cursor + 7] if fnmatch.fnmatchcase(x, pat)]
                nxt = cursor + 7 if cursor + 7 < len(every) else 0
                return [b"%d" % nxt, got]
            if verb == "HSCAN": got = [x for f, v in d[k].items() if fnmatch.fnmatchcase(f, pat) for x in (f, v)]
            elif verb == "SSCAN": got = [x for x in d[k] if fnmatch.fnmatchcase(x, pat)]
            else: got = [x for m in order for x in (m, num(z[m]).encode())]
            return [b"0", got]
        if verb == "PUBLISH":
            n = 0
            for c in list(clients.values()):
                hits = [Push([b"message", k, a[2]])] if k in c.subs else []
                hits += [Push([b"pmessage", p, k, a[2]]) for p in c.psubs if fnmatch.fnmatchcase(k, p)]
                for m in hits:
                    c.send(enc(m, c.r3))
                    n += 1
            return n
        if verb == "EVAL":
            script, key, args = a[1].decode(), a[3], a[4:]
            if script.startswith("return redis.call('incrby'"):
                return self.run([b"INCRBY", key, args[0]])
            if d.get(key) != args[0]: return 0
            if "'del'" in script: return self.run([b"DEL", key])
            expiry[self.db, key] = time.time() + int(args[1]) / 1000
            return 1
        if verb == "MOCK": return self.mock(a[1].decode(), a[2:])
        return Err("ERR unknown command '%s', with args beginning with: " % a[0].decode())

    def mock(self, what, a):
        if what == "NESTED": return [1, [[b"a", 2, None], []], Err("ERR inside")]
        if what == "HUGE": return Raw(b"$999999999999\r\n")
        if what == "HUGEARRAY": return Raw(b"*99999999\r\n")
        if what == "DEEP": return Raw(b"*1\r\n" * 100000)
        if what == "GARBAGE": return Raw(b"HTTP/1.1 400 Bad Request\r\n\r\n")
        if what == "EXTRA": return Raw(b"+OK\r\n+SURPRISE\r\n")
        if what == "SILENT": return Raw(b"")
        if what == "HALF":
            self.sock.sendall(b"$100\r\nhalf")
            self.kill()
            return Raw(b"")
        if what == "TRICKLE":
            try:
                for ch in b"$50\r\n" + b"x" * 50 + b"\r\n":
                    self.sock.sendall(bytes([ch]))
                    time.sleep(0.05)
            except OSError: pass
            return Raw(b"")
        if what == "INCRDROP":
            counts["INCRDROP"] += 1
            self.run([b"INCR", a[0]])
            self.kill()
            return Raw(b"")

    def handle(self, a):
        verb = a[0].upper()
        known = verb.decode() != "NOTACOMMAND"
        if self.queue is not None and verb not in (b"EXEC", b"DISCARD", b"MULTI"):
            if not known:
                self.bad = True
                return Err("ERR unknown command 'NOTACOMMAND', with args beginning with: ")
            self.queue.append(a)
            return Simple("QUEUED")
        if verb == b"MULTI":
            self.queue = []
            return OK
        if verb == b"WATCH":
            for k in a[1:]: self.watch[self.db, k] = versions.get((self.db, k), 0)
            return OK
        if verb in (b"UNWATCH", b"DISCARD"):
            self.watch = {}
            if verb == b"DISCARD": self.queue = None
            return OK
        if verb == b"EXEC":
            queue, bad, watch = self.queue, self.bad, self.watch
            self.queue, self.bad, self.watch = None, False, {}
            if bad: return Err("EXECABORT Transaction discarded because of previous errors.")
            if any(versions.get(k, 0) != v for k, v in watch.items()): return NullArray
            return [self.safe(x) for x in queue]
        return self.safe(a)

    def safe(self, a):
        try: return self.run(a)
        except TypeError: return Err("WRONGTYPE Operation against a key holding the wrong kind of value")


class Zset(dict): pass


def cut(items, start, stop):
    start, stop, n = int(start), int(stop), len(items)
    if start < 0: start += n
    if stop < 0: stop += n
    return items[max(0, start):stop + 1]


def parse(buf):
    """One command from the front of buf, or None while it is incomplete."""
    def line(at):
        end = buf.find(b"\r\n", at)
        return (None, at) if end < 0 else (buf[at:end], end + 2)
    head, at = line(0)
    if head is None: return None
    assert head[:1] == b"*", "not an array: %r" % head
    words = []
    for _ in range(int(head[1:])):
        head, at = line(at)
        if head is None: return None
        assert head[:1] == b"$", "not a bulk string: %r" % head
        n = int(head[1:])
        if len(buf) < at + n + 2: return None
        assert buf[at + n:at + n + 2] == b"\r\n"
        words.append(bytes(buf[at:at + n]))
        at += n + 2
    del buf[:at]
    return words


def serve(sock, password):
    c = Client(sock, password)
    clients[c.id] = c
    buf = bytearray()
    try:
        while True:
            data = sock.recv(65536)
            if not data: break
            buf += data
            out = b""
            while True:
                words = parse(buf)
                if words is None: break
                with lock:
                    r = c.handle(words)
                    out += enc(r, c.r3)
            if out: c.send(out)
    except OSError:
        pass
    finally:
        clients.pop(c.id, None)
        sock.close()


def listen(password):
    s = socket.socket()
    s.bind(("127.0.0.1", 0))
    s.listen()

    def accept():
        while True:
            conn, _ = s.accept()
            threading.Thread(target=serve, args=(conn, password), daemon=True).start()
    threading.Thread(target=accept, daemon=True).start()
    return s.getsockname()[1]


def main():
    program = sys.argv[1]
    for password in (None, PASSWORD):
        for d in dbs: d.clear()
        port = listen(password)
        extra = [password] if password else []
        # With no password the mock accepts HELLO without AUTH.
        args = [program, "127.0.0.1", str(port), *extra, "--mock"]
        print("--- password" if password else "--- no password", flush=True)
        before = counts["INCRDROP"]
        code = subprocess.run(args, timeout=120).returncode
        if code != 0: sys.exit("FAILED with exit status %d" % code)
        assert counts["INCRDROP"] - before == 2, "a command was resent"
    print("loopback passed")


main()
