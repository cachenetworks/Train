# Local incremental project builds (Linux x86-64)

Use the Train-written project tool explicitly:

```sh
train check --backend native --incremental
train build --backend native --incremental
train test --backend native --incremental
train test --backend native --incremental --affected-source src/math.carriage
```

The default remains a fresh compile; `--no-incremental` overrides
`--incremental` if it appears later on the command line. `train clean`
removes the local cache together with the other build output.

This implementation supports the Linux x86-64 native executable backend and
ordinary LLVM (Clang) frontend checking and release IR. Debug information,
shared libraries, LLVM CPU/LTO/PGO profiles and speedometer measurements bypass
the corresponding cache path. No user-wide shared cache, independently checked
module or general object reuse, or cached test outcomes are provided. The
whole-project native *executable image* can be reused; external links and
tests still execute each time.

A fresh loader resolves and fingerprints current imports. Bounded, independently
encoded parsed AST records for small modules may be reused after exact source
and compiler fingerprint checks; malformed records fall back to parsing.
Successful whole-project typecheck markers and generated IR are cached; changed
projects are semantically checked afresh and failures/diagnostics are computed
from current inputs. The fingerprint includes the actual executing
compiler image, target/backend-related switches, effective request and
ordered graph, source and core bytes, package identity and manifests,
Freight lock and dependency metadata. Native images additionally include the
exact input IR/runtime snapshots and freshly merged IR. Caching is conservative:
even semantically harmless metadata/source changes may invalidate it.
Parsed module reuse is not independently checked module or object-file reuse.

Records live below `build/.train-incremental-v1/`. The Linux cache opens
each ancestor without following symlinks, requires an owner-only cache
directory, opens only bounded private regular files, and writes an exclusive
0600 temporary file followed by descriptor-relative atomic rename. Record
headers contain their key and the SHA-256 of length-prefixed payload bytes.
Corruption or inaccessible/redirected cache directories cause compilation
instead of reuse. The cache is for a **trusted workspace**: checksums detect
corruption, not a malicious writer with the same credentials who can create
a new internally consistent record. Do not enable incremental builds for
projects whose build state you don't trust.

Affected-source selection is also explicit; it is not inferred from Git
history. All tickets are freshly loaded and parsed and their graph is
checked. When every graph succeeds and the named existing file is present
in at least one ticket's graph, only that file's dependent tickets are
selected. A missing/unrecognized file, failed check or unresolved graph
falls back to the ordinary ticket set (subject to any explicit ticket-name
filters). This is conservative source-graph selection, not a guarantee
about files read dynamically at runtime or arbitrary environmental changes.
Tests are never memoized and a ticket's synthesized entry lives in an
in-memory loader overlay rather than overwriting project source.

Run `python scripts/train_incremental_check.py PATH_TO_INSTALLED_BIN` on
Linux x86-64 with the rebuilt Train-written project tool to exercise its
actual cache, corruption recovery, no-follow records, source/dependency and
runtime invalidation, and affected-source selection. Use the existing
`scripts/trainself_tool_check.py` for ordinary installed tool parity.
