# Essential Depot packages (Train 2.5.13)

This package-only collection targets the released Train v2.5.13 compiler. It
does not replace the compiler, change syntax, or claim to be a newer Train
release. All versions below were published on the public Depot on 2027-01-02.

## Registry inventory and priorities

The live Depot was checked on 2027-01-02 (Australia/Hobart); it listed 21
packages: 15 general-purpose/official libraries and six Trainlink integrations.
Existing packages / latest versions:

- bytes 0.1.0, base64 0.1.0, url 0.1.0, json 0.1.0
- fs 0.1.1, path 0.1.0, process 0.2.0, env 0.2.0, time 0.1.1
- random 0.1.1, libc 0.2.1, net 0.1.1, http 0.2.0, websocket 0.2.0,
  discord 0.3.0
- trainlink 0.1.1, trainlink-voice/Apple/Deezer/Nico/Spotify 0.1.0

The standard Railway library already provides vector, deque, map, set,
hashing, order, math, random, and text. Avoid duplicating these APIs.
A fresh 2.5.13 Linux LLVM audit verified all 21 published archive SHA-256 digests against their current version indexes, then used the actual Train resolver with an initially empty Depot to build and execute one independent import consumer per package (21/21). See [receipts](audit/depot-2.5.13.json) and [reproduction script](audit/check.py). This verifies installation and compilation, not all package behavior or live Discord/music-service integration.

## First batch

| Package | Purpose | Linux verification |
| --- | --- | --- |
| csv 0.1.0 | Bounded UTF-8 CSV parser/writer | 9 tickets each native/LLVM, local publish + consumer |
| config 0.1.0 | Strict INI settings with typed lookups | 6 tickets each native/LLVM, local publish + consumer, reference registry HTTP test |
| cli 0.1.0 | Schema-driven argument parsing | 8 tickets each native/LLVM, local publish + consumer |
| logging 0.1.0 | Escaped structured single-line log formatting | 6 tickets each native/LLVM, local publish + consumer |
| sqlite 0.1.0 | System SQLite with bound values and owned result rows | 5 tickets each LLVM debug/release, local publish + independent persistent consumer |

Pure Train package tests use a clean, isolated local Depot. The four README
consumer examples are independent registry dependencies, not source-path
imports. Run from the repository root:

```sh
bash packages/essential/test.sh "$(command -v train)" native clang
```

Linux x86-64 tests use the exact verified public Train 2.5.13 release, and
Debian Clang 19.1.7. Hosted [Essential Depot packages](https://github.com/cachenetworks/Train/actions/runs/53175161492) passed Linux, Windows, Intel Mac and Apple Silicon Mac (SQLite Linux LLVM only). No public Depot versions have
been created by this source-stage work.

## Second batch (source candidates)

| Package | Purpose | Linux verification |
| --- | --- | --- |
| validation 0.1.0 | Bounded input validators and field errors | 5 tickets per native/LLVM, local publish + consumer |
| testing 0.1.0 | Reproducible integer property checks | 6 tickets per native/LLVM, local publish + consumer |
| crypto 0.1.0 | System OpenSSL SHA-256, HMAC, private random bytes | 9 LLVM debug/release tickets, genuine C ABI, local publish + consumer |
| http-server 0.1.0 | Bounded one-request HTTP/1.1 parser, routing, TCP via Depot net | 7 tickets per native/LLVM, five actual loopback exchanges each |
| json 0.1.1 | Backward-compatible optional bounded parsing and duplicate-key rejection | 7 tickets per native/LLVM, local publish + consumer; no speed claim |

The new game-physics 0.1.0 source is in GameKit, with 7 tickets per backend and a
3D independent installed consumer. It is discrete translational/arena physics,
not an unrestricted rigid-body engine. Both [Essential packages](https://github.com/cachenetworks/Train/actions/runs/53182465253) and [GameKit](https://github.com/cachenetworks/Train/actions/runs/53182465328) hosted CI workflows passed. The second batch is not yet publicly published. JSON is an update candidate to the existing trainlang-owned package,
not a new duplicate JSON library. Crypto uses OpenSSL 3, external system library
linking on Linux LLVM only. HTTP server is intended for a trusted local client
or trusted front end, not a public production TLS endpoint. No Windows/macOS
runtime claim for the new system-library, HTTP-loopback or raylib bindings.

Run the separate Linux tests after installing the system development libraries:

```sh
bash packages/essential/test.sh "$(command -v train)" clang --system
bash packages/essential/test.sh "$(command -v train)" native clang --http
```

## Third batch (source candidates)

| Package | Purpose | Linux verification |
| --- | --- | --- |
| compression 0.1.0 | Bounded zlib/gzip using actual system zlib | 5 LLVM debug/release tickets, C ABI check, local publish + consumer |
| time 0.1.2 | Strict timestamp/calendar parsing, nanosecond precision and known offsets | 6 tickets per native/LLVM, local publish + consumer |
| game-audio 0.1.0 | Bounded WAV PCM decoding and 2D/3D spatial gain calculations | Native/LLVM ticket and independent consumer, no device playback |

Compression is Linux x86-64 LLVM only. Time is a backward-compatible update
to the existing trainlang-owned package; new strict parsing is opt-in,
and existing permissive parsing remains unchanged. Game audio is headless.
The entire collection remains source-stage candidates until publication.

## Fourth batch (source candidates)

| Package | Purpose | Linux verification |
| --- | --- | --- |
| regex 0.1.0 | Linear-time regular expressions: search, groups, replace, split | 9 tickets per native/LLVM, tens of thousands of random patterns against Python `re`, local publish + consumer |
| digest 0.1.0 | SHA-256, HMAC-SHA256, SHA-1 and CRC-32 in pure Train, on every platform | 5 tickets per native/LLVM with values from Python, local publish + consumer |
| term 0.1.0 | Colours, text width, wrapping, tables, progress bars, prompts | 13 tickets per native/LLVM, prompts driven through pipes, local publish + consumer |
| redis 0.1.0 | Redis and Valkey client: RESP2/3, pipelines, transactions, pub/sub, locks | 6 tickets per native/LLVM, loopback against a mock server; real servers in hosted CI (`--redis`) |
| vrchat-api 0.1.0 | VRChat web API: two-factor login, friends, worlds, groups, notifications, live events | 9 tickets per native/LLVM, 184 kinds of request against a mock server (`--http`); never run against VRChat itself |
| discord 0.4.0 | Bots: background heartbeats, sharding, commands, components, modals, permissions, cache, prefix commands | 10 tickets per native/LLVM, 50 checks against a pretend Discord (`--discord`); never run against Discord itself |

## Next priorities

- SQLite later: transaction/session API and other-platform testing; the first package uses one connection per operation and LLVM system-library linking.
- HTTP server production features, including TLS and global I/O deadlines, require further design and verification. Existing HTTP client and networking libraries should be reused.
- More application-relevant configuration/serialization formats, logging sinks, and package integration tests as actual gaps justify them.
- GameKit 2D/3D: the four headless libraries passed 13 tickets per backend and independent cube/simulation demos on Train 2.5.13. Optional raylib linked and passed its genuine C ABI/control fixtures; the actual raylib graphical window/controls check passed for 2.5.13 in [hosted GameKit CI](https://github.com/cachenetworks/Train/actions/runs/53175161431). See [GameKit](../gamekit/README.md).
- Recheck current Registry and ownership before publishing; versions are
  immutable. Test actual publish/fresh install in an isolated local registry.

## Expansion: application libraries

- **toml-config 0.1.0**: bounded TOML configuration subset (bare/dotted keys,
  tables, integers, booleans, quoted strings, single-line scalar arrays). It
  deliberately rejects unsupported TOML syntax; it is not full TOML support.
- **SQLite 0.1.0 candidate enhancement**: atomic batches of up to 64
  parameterized DML statements with bounded input, real transaction
  commit/rollback verification, and deferred foreign-key tests. SQL transaction
  controls and arbitrary query results are not supported by the batch API.
  Still Linux LLVM only; no public version has been replaced.

GameKit gains OBJ triangle meshes, a generation-tagged entity registry,
keyframe animation and bounded PNG decoding; see [GameKit](../gamekit/README.md).
