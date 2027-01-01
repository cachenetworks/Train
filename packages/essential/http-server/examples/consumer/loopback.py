import socket, subprocess, pathlib, sys, time

binary = pathlib.Path(sys.argv[1]).resolve()

def exchange(chunks, expected, header_only=False):
    p = subprocess.Popen([str(binary)], stdout=subprocess.PIPE, stderr=subprocess.PIPE)
    try:
        deadline = time.monotonic() + 5
        while True:
            try:
                c = socket.create_connection(("127.0.0.1",18357), timeout=.2)
                break
            except OSError:
                if p.poll() is not None:
                    raise RuntimeError((p.returncode,p.communicate()))
                if time.monotonic() >= deadline:
                    raise
                time.sleep(.02)
        with c:
            c.settimeout(3)
            for part in chunks:
                c.sendall(part)
                time.sleep(.02)
            result = bytearray()
            while True:
                block = c.recv(4096)
                if not block: break
                result.extend(block)
        out,err=p.communicate(timeout=5)
        assert p.returncode==0,(p.returncode,out,err)
        head,body=result.split(b"\r\n\r\n",1)
        assert head.startswith(expected[0]),result
        assert b"\r\nConnection: close" in head,result
        assert body==expected[1],result
        sizes=[v.split(b": ",1)[1] for v in head.split(b"\r\n") if v.startswith(b"Content-Length: ")]
        assert len(sizes)==1
        assert int(sizes[0])==(2 if header_only else len(body)),result
    finally:
        if p.poll() is None:
            p.kill();p.wait()
exchange([b"GET /hea",b"lth?x=1 HTTP/1.1\r\nHost: localhost\r\n",b"\r\n"],(b"HTTP/1.1 200",b"ok"))
exchange([b"HEAD /health HTTP/1.1\r\nHost: localhost\r\n\r\n"],(b"HTTP/1.1 200",b""),True)
exchange([b"POST /echo HTTP/1.1\r\nHost: localhost\r\nContent-Length: 3\r\n\r\n",b"a\x00\xff"],(b"HTTP/1.1 200",b"bytes: 3"))
exchange([b"GET /missing HTTP/1.1\r\nHost: localhost\r\n\r\n"],(b"HTTP/1.1 404",b"not found"))
exchange([b"POST /echo HTTP/1.1\r\nHost: localhost\r\nContent-Length: 0\r\nContent-Length: 0\r\n\r\n"],(b"HTTP/1.1 400",b"bad request"))
print("5 loopback requests verified")
