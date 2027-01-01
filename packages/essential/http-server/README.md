# http-server 0.1.0

A deliberately small HTTP/1.1 request parser, exact method/path router, and one-request-per-connection TCP server helper. Train 2.5.13, MIT. Depends on official Depot `net` and `bytes`; the socket implementation is that of `net`, not an independent TCP stack.

## Scope and security

Use a trusted local client or a trusted front end. This is not a production Internet server, proxy, TLS endpoint, HTTP/2 implementation, or full RFC grammar. The loopback example listens on 127.0.0.1 only. Socket write deadlines, TLS, concurrency, persistent connections, chunked bodies, streaming, and graceful shutdown are not implemented. The caller must close the connection after one request. Do not share a copied `net.Conn` across concurrent code; the helpers never close its descriptor. The upstream `net` write has no explicit timeout, so even a bounded response can wait on a peer. Never use this parser as a proxy or treat it as a general HTTP request sanitiser.

- Origin-form ASCII request targets only; no automatic percent-decoding, path normalization, or filesystem mapping. Exact routing uses the raw path and ignores query text. Callers must not use it as a filesystem path.
- GET, HEAD, POST, PUT, PATCH, DELETE, OPTIONS; HTTP/1.1 only.
- One explicit Host, conservative ASCII DNS/IP spelling and optional 1..65535 port; IPv6 literal hosts are unsupported. No authority lookup or virtual host filtering.
- CRLF only; reject obsolete folded headers, invalid token names, controls and non-ASCII header bytes. Content-Length is decimal, at most one field. Transfer-Encoding, Upgrade, Expect and Trailer are rejected rather than interpreted.
- Max 16 KiB header including terminator, 64 headers, 2048-byte target, 64 KiB binary body, 16 KiB UTF-8 response. Read at most 128 chunks with 250 ms wait each; timeout is per read, not a global wall clock guarantee.
- Complete-buffer parser rejects trailing bytes or incomplete body. TCP helper rejects any extra bytes already received when parsing and does not read a second request; remaining unread bytes are discarded by closing the connection.
- Responses use fixed status/reason, fixed content type, computed length and Connection: close. HEAD uses head_only=true to omit the body while retaining its representation length. No dynamic response headers, avoiding header injection.
- Error strings are diagnostics for trusted logs; example returns a constant 400 response.

## Quick start

```sh
train add http-server@0.1.0
```

`parse_request(Vec<u8>)` returns `Result<Request,String>`. `Request` has method, raw path, query, lowercase headers and a binary body. `route(req,routes)` returns the ID of the first exact method and path match, or None. `response(status, body, head_only)` returns bytes with fixed supported status codes 200/201/400/404/413/500. `read_request(conn)` parses one request; `send_response(conn,status,body,head_only)` writes a response. Close every accepted connection after use.

The separate `examples/consumer` project demonstrates the local-only listener, routing and response. Run the Python loopback integration fixture from the consumer directory after assembling its executable. Tested parser/route/response on Linux Train 2.5.13 native and LLVM; five real loopback exchanges passed on both backends: fragmented GET, HEAD, binary POST, 404 and malformed framing returning 400.

```sh
train test --backend native
train test --backend clang
train publish --local
```

Dependencies fetched through Train's actual Depot resolver; net 0.1.1 archive identity checked against published registry SHA256 3166b311a7cd69896b8ca67e0601145b58747ce796d51392146ada69582f2592. bytes 0.1.0 and libc 0.2.1 transitive dependencies resolved from Depot.
