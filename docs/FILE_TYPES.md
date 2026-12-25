# File Types

All executable source extensions share **one** grammar and type system. The
extension states a file's role in a project. It does not select a different
language. Configuration formats use small, restricted declarative grammars.

| Extension | Role | Status in v0.1 |
|---|---|---|
| `.train` | Application entry point (`src/main.train`), or a program of one file | **Implemented.** Compiled by `train`/`trainc`; `train run FILE.train` runs one file |
| `.ticket` | Tests. Each free `fn test_*()` (no parameters, no result) runs as its own program; a ticket without one runs its `depart` block. A test passes if it exits with status 0 within the time limit | **Implemented.** Discovered recursively under `tests/` by `train test` |
| `.freight` | Package manifest (`manifest.freight`) | **Implemented** (name, version, edition, license, native inputs, local path dependencies; see [FREIGHT.md](FREIGHT.md)) |
| `freight.lock` | Resolved dependency versions, paths and checksums | **Implemented.** Written by `train` when dependencies change; `--locked` fails instead |
| `.carriage` | Modules | **Implemented.** Declared with `carriage NAME;` and imported with `board NAME;` |
| `.engine` | Core logic modules | Proposed. Same grammar as `.carriage` |
| `.coupling` | Interfaces and contracts | Proposed (needs traits) |
| `.brake` | Error-handling policies | Proposed (needs `Result`) |
| `.signal` | Typed events | Proposed |
| `.station` | Services and endpoints | Proposed |
| `.track` | Pipelines and workflows | Proposed |
| `.timetable` | Scheduled tasks | Proposed |
| `.cabin` | Application configuration (declarative) | Proposed |
| `.cargo` | Static resources and data (declarative) | Proposed |
| `.junction` | Workspace and build configuration (declarative) | Proposed |
| `.blueprint` | Project templates | Proposed (`train new` currently uses a built-in template) |

## Current discovery rules

1. `train` walks up from the current directory to the nearest `manifest.freight`.
2. The entry point is `src/main.train`.
   Each `board NAME;` loads `NAME.carriage` from the boarding file's directory
   (and, for tickets, from `src/`).
3. `train test [FILTER...]` compiles and runs every `tests/**/*.ticket` in sorted order.
   Named tests are reported as `tests/x.ticket::test_name`; a filter keeps
   tests whose name contains it. `--timeout <secs>` (default 60) kills a test
   that runs too long and counts it as failed.
4. Build output goes to `build/<debug|release>/`.
