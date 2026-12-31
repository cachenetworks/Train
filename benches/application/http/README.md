# Loopback HTTP/1.1 health endpoint

Single-threaded servers serving a deterministic HTTP/1.1 GET /health request on
127.0.0.1, with ephemeral port printed and flushed at readiness. Each connection
receives a complete header (up to 4096 bytes), validates the exact request, and
sends the same JSON body and headers, or the same 400 response for other input.
Each closes the connection. The client verifies fragmented delivery, malformed
request handling, and every response byte plus a cumulative SHA-256.

Train/C++ use Linux libc socket functions, and Rust uses std::net; these are
idiomatic low-level paths with the same observable protocol. C++ and Train
explicitly request backlog 128; Rust uses its standard-library default.
All three are intentionally minimal fixed-endpoint servers, not general HTTP
parsers, frameworks, TLS stacks, production services or adversarial-input
hardened servers. Partial sends and receive fragmentation are handled for the
fixed request. The server closes after the response; the client intentionally
measures connection-per-request overhead. Timing includes the Python client and
TCP kernel overhead, not compiler/startup time. This is a localhost single
client application-style smoke benchmark; do not extrapolate to arbitrary
network services. Train uses explicit C FFI for sockets (documented unsafe
boundaries and bounded buffer accesses).

Build:
```sh
../toolchain/train-2.5.3-linux-x86_64/bin/trainself --backend native server.train -o train-http
g++ -O2 -Wall -Wextra server.cpp -o cpp-http
rustc --edition=2021 -O -C overflow-checks=on server.rs -o rust-http
```

Run when other builds/tests have stopped (choose distinct available CPUs for the
client and server; the command below is an example):
```sh
taskset -c 8 python client.py ./train-http ./cpp-http ./rust-http --requests 3000 --warmup 100 --runs 5 --server-cpu 0 > results.json
```

Every run creates a fresh server with an ephemeral port and readiness
verification, proceeds serially and rotates the executable order across runs.
The client validates requests and response bytes outside and inside the timed
section. Report median run throughput and per-request median/p95 latency from
the raw JSON, without presenting any speed advantage as universal.

Train 2.5.3 native and g++ 14 builds/correctness successfully tested with eight
requests per server; none of these tiny timing samples should be published.
