# Essential Depot packages (Train 2.5.13)

This package-only collection targets the released Train v2.5.13 compiler. It
does not replace the compiler, change syntax, or claim to be a newer Train
release. All versions below are source-stage candidates until actually
published on the public Depot.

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
The previous audit passed 21 Linux builds and selected runtime examples on an
older compiler; this is not a fresh runtime validation of every existing
package. The live search API returned HTTP 403 from the shell; the actual
public Depot UI inventory was available and confirmed the list.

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
Debian Clang 19.1.7. Windows and macOS gate results remain pending until the
package-specific hosted workflow completes. No public Depot versions have
been created by this source-stage work.

## Next priorities

- SQLite later: transaction/session API and other-platform testing; the first package uses one connection per operation and LLVM system-library linking.
- HTTP server/router and bounded parsing; existing HTTP client and network
  packages should be reused/improved, not replaced by incompatible duplicates.
- More configuration/serialization, validation/testing helpers, logging
  sinks, cryptographic bindings to vetted libraries, and package integration tests.
- GameKit 2D/3D: the four headless libraries passed 13 tickets per backend and independent cube/simulation demos on Train 2.5.13. Optional raylib linked and passed its genuine C ABI/control fixtures; a new full graphical window check remains pending in hosted CI. See [GameKit](../gamekit/README.md).
- Recheck current Registry and ownership before publishing; versions are
  immutable. Test actual publish/fresh install in an isolated local registry.
