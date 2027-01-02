# Security review (2026-12-19)

An internal review of the toolchain's attack surface before the first
production release. It was done by the maintainers with AI assistance; it is
not an independent third-party audit.

## Scope and threat model

| Component | Untrusted input | Trusted |
|-----------|-----------------|---------|
| `trainc`, `train` frontend | Source text of any program being checked or built | The user's own toolchain and file system |
| Freight / Depot | Contents of a shared Depot directory | The project's own manifest |
| Remote Depot client | Archives and index entries from the registry; network peers | The token file and the project's manifest |
| Remote Depot server (`scripts/depot_server.py`) and its website (not in this repository, D-130) | Uploads, account and token requests, form posts, README and manifest text from anyone | The data directory, the operator commands and the process owner |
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

### F3: A path could run a shell command in `trainself` (fixed, 2027-01-01)

On Linux and macOS `trainself` put the paths it gives to clang between double
quotes. The shell still runs `$(..)` and backticks there, so building in, or
writing to, a directory with such a name ran the command in it. `train` quotes
its own commands with single quotes and was not affected.

**Fix:** single quotes, with `'` escaped. `scripts/trainself_tool_check.py`
builds into a directory whose name holds `'`, `$(..)` and backticks.

### F4: Windows ran a `clang.exe` or `curl.exe` of the project (fixed, 2027-01-01)

`cmd.exe` looks for a bare name in the working directory before `PATH`. The
Train-written tools start `clang` and `curl` through it, so `train assemble`
in a downloaded project ran a `clang.exe` placed next to the manifest.

**Fix:** the tools set `NoDefaultCurrentDirectoryInExePath` while a command
runs, `train debug` starts the debugger by its full path, and an empty `PATH`
entry no longer means the working directory on Windows. The tool check plants
a `clang.exe` in a project on the Windows runners.

### F5: A package could hang or crash the client (fixed, 2027-01-01)

Reading an archive copied all of it several times for each file, and each path
was compared with every earlier one. 18,000 empty files, within the 10 MiB
limit, kept `train` busy for longer than any test waited. A manifest with
100,000 nested tables did the same. The package has to come from a hostile
registry or publisher that the project depends on.

**Fix:** the reader takes each header once, and both clients refuse more than
4,096 files and tables nested more than five deep.
`scripts/trainself_registry_check.py` serves both packages.

### F6: A README could tie up the registry website (fixed, 2027-01-01)

Some patterns of the Markdown renderer backtracked: a heading or a table line
with many spaces took time that grew with the square or the cube of its
length. Anyone with an account could publish a README that kept the server
busy for minutes on every view. The upload check compared each file name with
all the others, which a publisher could use in the same way.

**Fix:** the patterns no longer overlap and spans have a greatest length, the
last 64 rendered READMEs are kept, and an archive holds at most 4,096 files.
The website's tests render ten hostile READMEs of the greatest size.
trainlang.xyz was updated before this was published.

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

## Remote registry threat notes (2026-12-19)

These notes cover the remote Depot added in this release. They come from the
design review and the tests in `crates/train-cli/tests/registry.rs`. They are
not an independent review.

### Threats and mitigations

- **Malicious archive from the registry or the network.** The client accepts
  only regular files with safe paths, checks the archive SHA-256 from the index
  before unpacking, verifies the manifest name and version, and refuses path
  dependencies and native inputs other than system library names, which
  cannot be paths or linker options (D-110). Tests cover traversal, absolute paths,
  symlinks and directories. Unpacking never writes outside
  `<depot>/<name>/.<version>.partial`.
- **Upload of a hostile archive.** The server applies the same path, type,
  size and manifest checks, and it parses the archive as data. It never
  extracts to disk. Tests cover traversal, symlinks, manifest mismatch,
  missing manifest and non-tar bodies.
- **Tampered stored archive.** A changed archive fails the checksum against the
  index, so it is not installed and nothing is cached.
- **Token theft or leakage.** The server stores only SHA-256 hashes of tokens.
  The client sends a token only to the registry named by the user, and only over
  https (or to localhost). Redirects are not followed. Error messages never print
  the token.
- **Credentials file exposure.** Unix permissions are 0600. Windows relies on
  profile ACLs, which is weaker than 0600 on a shared machine.
- **Name squatting and ownership.** First publisher wins. Ownership cannot be
  transferred or recovered through the protocol.
- **Brute force and flooding.** Per-IP sliding-window limits apply to token
  requests and publish attempts. The limits count before authentication. Size
  limits are applied before the body is read, so a large declared length is
  refused without buffering it.
- **Malicious server content, lock pinning.** A locked version is fetched
  exactly. A mismatch with the lock is an error, as it is for the local Depot.
  The first fetch is trust on first use, because the index is not signed.

### Residual risks

- Checksums come from the same server as the archive. They detect corruption
  and tampering in transit or at rest, but a compromised server can serve a
  consistent malicious package. Package signing is still a follow-up.
- No token revocation, token expiry, or account recovery is implemented. An
  operator can revoke a token by editing `tokens.json`.
- `DEPOT_RATE_*` limits use the TCP peer address. Behind a proxy, every client
  shares one bucket until proxy-address handling is added.
- The reference server has no TLS. It must be served behind an HTTPS reverse
  proxy.
- `tokens.json` and `index.json` are rewritten under a process-local lock, so
  the server must run as one process per data directory.
- `train publish` uploads to the default registry unless `--local` is given.
  Published versions cannot be deleted, so the first publish of a mistaken
  version is permanent.

## Registry accounts and website notes (2026-12-22)

Added with D-099. Like the notes above, these come from design review and
the tests (`scripts/depot_test.py`), not from an external audit.

- **Passwords and tokens.** Passwords are stored as scrypt hashes with a
  per-account salt, tokens as SHA-256. Sign-in is limited to 10 attempts a
  minute per client and per account, and an unknown account costs the same
  hash as a wrong password. Disabling an account or resetting its password
  through the operator command revokes its tokens.
- **Stored cross-site scripting.** Package names, descriptions, keywords,
  links, source files and README files are written by publishers. Every value
  is HTML-escaped; links are checked against a pattern on publish and again
  when rendered; README Markdown is rendered by code that escapes first and
  emits only a fixed set of tags, with links limited to `http`, `https` and
  `mailto`. Pages carry a Content-Security-Policy without inline script.
- **Cross-site request forgery.** The session cookie is `HttpOnly` and
  `SameSite=Strict`, and every form that changes something needs the
  session's CSRF token. Sign-in and sign-up forms carry none.
- **Confusable names.** A name equal to an existing one after folding case
  and `-`/`_` is refused. Other look-alikes (`ge0`, `geo2`) are not detected.
- **Disagreement about the manifest.** The server refuses a manifest that
  sets a key twice, so it cannot store a version under one name that a client
  would read as another.
- **Not covered.** No second factor, no email verification, no audit log of
  owner changes, no malware scanning of packages, and no signatures.
