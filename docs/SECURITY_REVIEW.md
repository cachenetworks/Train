# Security review (2026-12-19)

An internal review of the toolchain's attack surface before the first
production release. It was done by the maintainers with AI assistance; it is
not an independent third-party audit.

## Scope and threat model

| Component | Untrusted input | Trusted |
|-----------|-----------------|---------|
| `trainc`, `train` frontend | Source text of any program being checked or built | The user's own toolchain and file system |
| Freight / Depot | Contents of a shared Depot directory | The project's own manifest |
| `train repl`, `trainc` work files | Other local users of a shared temp directory | — |
| `signal` (LSP) | Documents opened in the editor | The editor process |
| Generated programs | — (memory safety is covered by [MEMORY_SAFETY_AUDIT.md](MEMORY_SAFETY_AUDIT.md)) | `unsafe` blocks and C imports, by contract |

Out of scope: the trainlang.xyz playground service, which is deployed and
sandboxed separately and is not in this repository.

## Findings

### F1: Predictable temp directories (fixed)

`trainc` built in `<temp>/trainc-<pid>` and `train repl` in
`<temp>/train-platform-<pid>`, created with `create_dir_all`, which accepts a
directory that already exists. On a multi-user Unix system, another user could
create that directory first, with symlinks inside. The compiler's writes would
then follow them, overwriting the victim's files, or the attacker could swap
object files before linking.

**Fix:** `locomotive::private_temp_dir` creates a fresh directory with an
unpredictable name (OS-seeded randomness), atomically (it fails if the path
exists) and with mode `0700` on Unix. Both call sites use it. There is a
regression test in `crates/locomotive/tests/tempdir.rs`.

### F2: Forgeable Depot checksums (fixed)

Package checksums were FNV-1a, and a Depot package was checked only against
the `.checksum` file stored next to it, which anyone able to modify the
package can also rewrite. Without `--locked`, a modified package silently
updated `freight.lock`.

**Fix:**

- Checksums are SHA-256 over an unambiguous, length-prefixed encoding
  (lockfile `lock-version = 2`).
- Published versions are immutable, so a Depot package whose version is
  already in `freight.lock` must match the locked checksum. A mismatch is an
  error even without `--locked`.
- The SHA-256 implementation is checked against the NIST test vectors.

**Residual:** checksums are not signatures. The first resolution of a
package trusts the Depot's contents at that moment.

### Reviewed without findings

- **Unsafe Rust.** No crate contains `unsafe` code, and every crate root now
  has `#![forbid(unsafe_code)]`.
- **Resource limits.** Source size (64 MiB), nesting depth, module count,
  value size (leaves), generic instantiation count and the compiler stack
  size bound adversarial input. Fuzzing covers the lexer, parser, checker,
  the whole frontend plus code generation, the formatter and the linter.
- **Linker argument injection.** Native inputs are made absolute paths that
  must exist. `--link-lib`/`lib:` names are restricted to
  `[A-Za-z0-9_.+-]`, must not start with `-`, and become `-l<name>` or
  `<name>.lib`.
- **Path traversal in names.** Package, dependency and toolchain names are
  restricted to letters, digits, `-` and `_` (plus `.` for Junction, with a
  leading `.` rejected). Depot versions must parse as `major.minor.patch`.
  None can escape their directories.
- **Process execution.** `train debug --debugger` and `junction run` execute
  commands the user chose. No command runs package-provided scripts.
- **Repair and format.** `train repair` and `train fmt` write files only after
  re-checking (repair) or re-lexing (fmt) the result in memory, so a tool bug
  cannot corrupt source.
- **Language server.** Reads files the editor names, and writes nothing.

## Follow-ups

- Package signing for Depot.
- An independent external audit before 1.0.
