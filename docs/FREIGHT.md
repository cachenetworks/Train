# Freight packages

A project depends on other Train packages in `manifest.freight`:

```text
freight {
    name: "app",
    version: "0.1.0",

    dependencies {
        geo { path: "../geo", version: "^1.2" }
    }
}
```

`path` is relative to the declaring manifest. `version` is optional. It is
either an exact version (`1.2.3`) or a caret requirement (`^1.2` accepts
`>= 1.2.0, < 2.0.0`; `^0.2.1` accepts `>= 0.2.1, < 0.3.0`). The directory's
manifest must declare the same `name`.

Registry dependencies (`geo: "^1.2"`) resolve against the Depot: a
directory (`$TRAIN_DEPOT`, else `$TRAIN_HOME/depot`, else `~/.train/depot`)
holding packages at `<name>/<version>/`. The newest matching version is chosen
unless `freight.lock` already pins one that still matches. Published versions
are immutable and checksum-verified. When the local Depot has no matching
version, it is fetched from the remote registry first (see
[Remote registry](#remote-registry)).

To add a registry dependency from the command line:

```text
train add geo              # the newest version, written as geo: "^1.4.0"
train add geo@1.2.0        # exactly that version
train add geo@^1.2.0       # that version or a compatible newer one
train search shapes        # search the registry
```

`train add` asks the registry which versions exist, writes the line into the
`dependencies` table of `manifest.freight` (creating the table when there is
none) and leaves the rest of the file as it is. The next build downloads the
package. `train add`, `search`, `yank`, `owner` and `logout` are new in
2.1.0; with 2.0.0, write the dependency line by hand. Packages can also be browsed at https://trainlang.xyz/depot/.

## Using a package

A package's sources live in its `src/` directory. Modules are named after the
package, with `-` written as `_`:

| `board` | File in the package |
|---------|---------------------|
| `board geo;` | `src/lib.carriage` (declares `carriage geo;`) |
| `board geo.shapes;` | `src/shapes.carriage` (declares `carriage geo.shapes;`) |

Calls go through the last segment: `geo.double(3)`, `shapes.square(4)`.
Dependencies of a dependency are resolved too. Every package in the resolved
graph, including transitive ones, can be boarded from any module.

A project that has `src/lib.carriage` is a package to itself as well: its
tickets under `tests/` and its own `src/main.train` board it by name
(`board geo;`), exactly as a project that depends on it would. A dependency
with the same module name takes precedence.

## Packages for more than one platform

A package that calls the C library can ship a second source for a platform:
`src/lib.windows.carriage` is loaded in place of `src/lib.carriage` when a
toolchain from 2.2.0 builds for Windows (`macos` and `linux` work the same
way, and so do the package's other carriages; see "Platform variants" in the
[specification](SPECIFICATION.md)). `train publish` packs every file under
`src/`, variants included, and checks the variant for the platform it runs
on. An older toolchain ignores the variants and reads `lib.carriage`.

Since 2.3.0 a package can name system libraries to link (see [Resolution rules](#resolution-rules)).
The C library is always linked, and on Windows so are `kernel32` and the
socket library `ws2_32`. The native back end cannot link additional libraries.

## Publishing

`train publish` checks the package (as `train inspect` does) and then uploads
it to the remote registry. The registry is `--registry <url>`, else
`$TRAIN_REGISTRY`, else `https://trainlang.xyz`. `train publish --local` copies
the package into the local Depot instead, as before. A package with path
dependencies or native inputs other than system libraries cannot be published, and its version must be
`major.minor.patch`.

The registry shows these optional manifest keys on the package's page:

```text
freight {
    name: "geo",
    version: "1.4.0",
    description: "Areas and distances for simple shapes",
    license: "MIT",
    repository: "https://github.com/you/geo",
    homepage: "https://example.org/geo",
    keywords: "geometry, math",
}
```

| Key | Rule the registry applies |
|-----|---------------------------|
| `description` | One line, at most 200 characters |
| `license` | A short licence name, at most 64 characters |
| `repository`, `homepage` | An `http://` or `https://` URL, at most 200 characters |
| `keywords` | At most 8, separated by commas; each 1 to 24 lowercase letters, digits or `-` |

The `train` tools accept the keys and do not interpret them. Toolchains
before 2.1.0 reject them as unknown keys, so a package that uses them needs
2.1.0 or later to build and to be installed.

If a `README.md` lies next to `manifest.freight`, `train publish` sends it
after the archive, and the registry shows it on the page of that version. It
must be UTF-8 and at most 256 KiB. The README is not part of the archive or
of any checksum. If it cannot be sent, `train publish` prints a warning and
the version stays published.

After publishing:

```text
train yank 1.4.0           # withdraw a broken version
train yank 1.4.0 --undo    # make it available again
train owner                # list the accounts that own the package
train owner add <account>
train owner remove <account>
```

These act on the package of the current project. A yanked version stays in
the registry and can still be downloaded, so a build that pins it in
`freight.lock` keeps working, but it is not chosen for a build that does not
pin it, and `train add` skips it. A published version cannot be changed or
deleted by its owners.

## Resolution rules

- No cycles: `app -> geo -> app` is an error.
- One directory per package name across the whole graph.
- The only `native` inputs a dependency may declare are system libraries:
  `lib:NAME`, or for one platform `lib.windows:NAME`, `lib.macos:NAME` or
  `lib.linux:NAME`. They are linked into every program that uses the package.
  A file (`.o`, `.a`) is refused. A toolchain before 2.3.0 refuses a
  dependency with any `native` input.

## `freight.lock`

Every `train` command that loads the project resolves dependencies and writes
`freight.lock` when the result differs from the file on disk:

```text
# Generated by `train`. Do not edit by hand.
lock-version = 2

[[package]]
name = "geo"
version = "1.4.0"
path = "../geo"
checksum = "sha256:9d3c…"   (64 hex digits)
```

The checksum covers the package manifest and every `.carriage`/`.train` file
under `src/`, ignoring carriage returns. Pass `--locked` (for example in CI)
to fail rather than update the lockfile. Commit `freight.lock` with your
project.

## Remote registry

Registry dependencies that are not in the local Depot are fetched from a
remote registry and cached in the local Depot. The default registry is
`https://trainlang.xyz`. Set `--registry <url>` or `TRAIN_REGISTRY` to use
another one. A registry URL is `https://host[:port][/path]`; plain `http://`
is accepted only when the host is exactly `localhost` or `127.0.0.1`. A port
is 1 to 5 digits. The URL must be printable ASCII without spaces, and may not
contain user information (`@` before the path), a query (`?`), a fragment
(`#`) or a backslash, so `http://localhost:@remote.example/` is refused.
Redirects are not followed, so a token is never sent to a host the registry
did not name. After a publish the client checks that the `sha256` the
registry reports is the archive's own. Text from the registry or the HTTP
client shown in an error has every character outside printable ASCII
replaced by `?`.

> **Status:** the hosted registry at https://trainlang.xyz serves this
> protocol, and its website is at https://trainlang.xyz/depot/.

### Accounts and tokens

Publishing needs an account and a token. Create both on the registry's
website (`/depot/account`), or with two requests:

```text
curl --request POST https://trainlang.xyz/depot/api/v1/accounts \
     --data '{"name": "you", "password": "..."}'
curl --request POST https://trainlang.xyz/depot/api/v1/tokens \
     --data '{"account": "you", "password": "...", "name": "my laptop", "expires_days": 365}'
train login <token>                        # or: train login <token> --registry <url>
train logout                               # forget the token again
```

An account name is 3 to 32 lowercase letters, digits or `-`, starting with a
letter. A password is 10 to 256 characters. The registry has no email
address for an account, so only its operator can reset a lost password.

A token is shown once, when it is created. It may carry an expiry of 1 to
3650 days; without one it does not expire. The account page lists the
tokens of an account and revokes them.

The token is saved in `~/.train/credentials` (or `$TRAIN_HOME/credentials`).
The file holds one `[registry URL]` section with `token = "..."` per registry.
On Unix it is created with mode 0600. Windows relies on the profile's ACLs.
`train logout` removes the section of one registry.

The first account to publish a name owns that package. Its owners can add
and remove owners; a package always keeps at least one. Other accounts get
`403`. Two names that differ only in letter case or in `-` and `_` (which
name the same module) cannot both be published: the second gets `409`.

### Protocol (version 1)

All paths are under `/depot/api/v1`. Bodies and replies are JSON unless noted.
An error reply is `{"error": "..."}`. "Bearer" means the request carries
`Authorization: Bearer <token>`; a missing, unknown, revoked or expired token
gets `401`.

| Request | Meaning | Replies |
|---------|---------|---------|
| `POST /accounts` with `{"name", "password"}` | Create an account | `201` `{"name"}`; `400`; `409` name taken or reserved; `429` |
| `POST /tokens` with `{"account", "password", "name", "expires_days"?}` | Issue a token; `name` is a label of 1 to 64 printable ASCII characters | `201` `{"id", "name", "token", "account", "created", "expires"}`; `400`; `401` wrong name or password; `403` disabled account; `429` |
| `GET /tokens` (Bearer) | The account's tokens, without their values | `200` `{"tokens": [{"id", "name", "created", "expires", "last_used"}]}` |
| `DELETE /tokens/<id>` (Bearer) | Revoke one of the account's tokens | `200`; `404` |
| `GET /search?q=&sort=&page=&per_page=` | Packages matching every word of `q` in the name, description or keywords; `keyword:<word>` and `owner:<account>` match exactly. `sort` is `relevance`, `downloads`, `recent` or `name` | `200` `{"query", "sort", "total", "page", "pages", "packages": [{"name", "latest", "description", "keywords", "license", "owners", "downloads", "created", "updated", "versions", "yanked"}]}` |
| `GET /stats` | Totals | `200` `{"packages", "versions", "downloads"}` |
| `GET /<name>` | Everything about a package | `200` `{"name", "owners", "created", "updated", "latest", "downloads", "versions": [...]}`; `404` |
| `GET /<name>/index` | Published versions, archive checksums and yanked flags | `200` `{"name", "versions": [{"version", "sha256", "yanked"}]}` (sorted by version); `404` if the package is unknown |
| `GET /<name>/<version>.tar` | The archive, uncompressed ustar | `200` `application/x-tar`; `404` |
| `PUT /<name>/<version>` (Bearer) with a tar body | Publish a new version (`Content-Length` required) | `201` `{"name", "version", "sha256"}`; `400` bad name, version, archive or manifest; `403` another owner; `409` already published, or a name too close to an existing one; `411`; `413` over 10 MiB; `429` rate limited |
| `GET /<name>/<version>/readme` | The README of a version, as text | `200` `text/plain`; `404` |
| `PUT /<name>/<version>/readme` (Bearer, an owner) with a UTF-8 body | Set the README of a version | `200`; `400`; `403`; `404`; `413` over 256 KiB |
| `POST /<name>/<version>/yank` (Bearer, an owner) | Yank a version | `200` `{"name", "version", "yanked"}`; `403`; `404` |
| `DELETE /<name>/<version>/yank` (Bearer, an owner) | Undo a yank | as above |
| `GET /<name>/owners` | The owning accounts | `200` `{"name", "owners"}`; `404` |
| `PUT /<name>/owners/<account>` (Bearer, an owner) | Add an owner | `200` `{"name", "owners"}`; `403`; `404` unknown account |
| `DELETE /<name>/owners/<account>` (Bearer, an owner) | Remove an owner | `200`; `403`; `404`; `409` the last owner |

Names are 1 to 64 letters, digits, `-` or `_`, starting with a letter or digit.
The names `accounts`, `tokens`, `search`, `stats`, `index`, `api` and `static`
are reserved. Versions are exactly `major.minor.patch` with no leading zeros.
Published versions cannot change or be deleted through the protocol.

On publish the registry reads the manifest: it refuses a key that is set
twice, path dependencies, native inputs other than system libraries, a dependency requirement that is not
`1.2.3` or `^1.2`, and metadata that breaks the rules under
[Publishing](#publishing).

### Security scan

The registry at trainlang.xyz reads the source of every new version before it
stores it. Nothing in a package runs when it is installed, so the scan looks for
code that would do harm once a program uses it:

| Level | What it is about | Effect |
|-------|------------------|--------|
| `danger` | Stealing logins, tokens, keys or wallets; a real webhook address, token or private key in the source; downloading and running scripts; cryptocurrency miners; starting at login; spying on the user; source that is written to mislead its reader | The publish is refused with `400`, naming the file and line |
| `caution` | Running programs, loading code, hidden or unusual addresses, reading environment variables that usually hold secrets | Published, and shown on the package page |

The result is in the `scan` field of `GET /<name>`, with what the package can do
(use the network, read files, run programs, call C code) judged by its own source
and its direct dependencies.

The scan can miss malware, so a clean result is not a promise that a package is
safe. If your package is refused by mistake, open an
[issue](https://github.com/cachenetworks/Train/issues). The rules are not
published, and the reference server below does not scan.

### Archive format

A package archive is an uncompressed POSIX ustar file. It holds
`manifest.freight` and the `.carriage`/`.train` files under `src/`. The client
writes the same bytes for the same package: entries are sorted, mtimes are 0,
modes are 0644, and owners are 0. Every archive is limited to 10 MiB of content
and 4,096 files.

Entries must be regular files with relative paths. Each `/`-separated
component starts with a letter, digit or `_`, and contains only letters,
digits, `_`, `-` and `.`. Symlinks, hard links, directories, devices, absolute
paths, `..` components and backslashes are rejected, both by the server on
publish and by the client on install. So are components named after a
Windows device (`CON`, `PRN`, `AUX`, `NUL`, `COM1`-`COM9`, `LPT1`-`LPT9`, in
any letter case, with or without an extension such as `nul.train`), and two
entries whose paths differ only in letter case (`src/A.train` and
`src/a.train`), which would overwrite each other on a case-insensitive file
system. The client applies the same rules when it writes an archive.

### Installing

1. Read the registry index for the requirement.
2. Choose the newest matching version that is not yanked. A version pinned in
   `freight.lock` is fetched exactly, yanked or not, so a newer release or a
   yank never changes a locked build.
3. Download the archive. Its SHA-256 must equal the index entry, or the install
   fails with `checksum mismatch`. Nothing is unpacked before this check.
4. Unpack into `<depot>/<name>/<version>`, check that the manifest declares the
   same name and version, and record the package checksum that `freight.lock`
   uses.

Packages already in the local Depot are used without contacting the registry.

## Reference server

`scripts/depot_server.py` implements the protocol with the Python 3 standard
library. trainlang.xyz adds its website to it, which is not part of this repository.

```text
python scripts/depot_server.py --host 127.0.0.1 --port 8080 --data-dir ./depot-data
```

Configuration (environment variables; `--data-dir` overrides the storage
directory):

| Variable | Default | Meaning |
|----------|---------|---------|
| `DEPOT_DATA_DIR` | `./depot-data` | Storage directory |
| `DEPOT_RATE_TOKENS_PER_MINUTE` | `5` | Token requests per client per minute |
| `DEPOT_RATE_PUBLISH_PER_MINUTE` | `20` | Publish attempts per client per minute, counted before authentication |
| `DEPOT_RATE_ACCOUNTS_PER_HOUR` | `5` | Accounts created per client per hour |
| `DEPOT_CLIENT_IP_HEADER` | unset | Header a trusted reverse proxy sets to the client address (for example `X-Real-IP`). Unset, the TCP peer address is used |

Sign-in attempts are limited to 10 per minute per client and per account, and
other changes (yank, owners, token revocation) to 60 per minute per client.

Storage: `accounts.json` holds each account with the scrypt hash and salt of
its password. `tokens.json` maps the SHA-256 of each token to its account,
label, creation time, expiry and day of last use, so neither passwords nor
tokens are stored in plain form. `packages/<name>/index.json` holds the
owners and the versions with their metadata, `packages/<name>/<version>.tar`
each archive exactly as accepted, and `packages/<name>/<version>.readme` its
README. `catalog.json` (a summary per package, rebuilt when missing) and
`downloads.json` (archive downloads per version) serve search and the
listings.

Operator commands run on the machine that holds the data directory:

```text
python scripts/depot_server.py --data-dir ./depot-data admin list-accounts
python scripts/depot_server.py --data-dir ./depot-data admin create-account <account>
python scripts/depot_server.py --data-dir ./depot-data admin reset-password <account>
python scripts/depot_server.py --data-dir ./depot-data admin disable-account <account>
python scripts/depot_server.py --data-dir ./depot-data admin enable-account <account>
python scripts/depot_server.py --data-dir ./depot-data admin remove-version <name> <version>
python scripts/depot_server.py --data-dir ./depot-data admin remove-package <name>
python scripts/depot_server.py --data-dir ./depot-data admin rebuild-catalog
```

A password is read from the terminal, or from the first line of standard
input. `reset-password` and `disable-account` revoke the account's tokens.
`remove-version` takes a version down for everyone, including locked builds;
its number cannot be published again. `remove-package` does that for every
version and keeps the name unavailable. They are for content that must not
stay online; owners use `train yank`.

To mount it in another `http.server` handler:

```python
from depot_server import handle

status, headers, body = handle(self.command, self.path, self.headers,
                               self.rfile, client_ip=self.client_address[0])
```

`handle` returns `(status: int, headers: dict, body: bytes)`. It accepts an
optional `depot=` argument, a `Depot` instance, for a custom data directory or
limits. Writes take a lock inside the process and, on Unix, a file lock on
the data directory, so the operator commands can run beside a server; on
Windows run one process per data directory. Serve it over HTTPS behind a
reverse proxy, and name the proxy's client-address header in
`DEPOT_CLIENT_IP_HEADER`.

## Package signing

*Proposed.* Archives and the index are not signed. What protects an install
today: HTTPS to the registry, the archive SHA-256 from the index, checked
before anything is unpacked, and the package checksum in `freight.lock`,
which makes every later build fail if the contents of a pinned version
differ. The first fetch of a version trusts the registry (trust on first
use). See DECISIONS.md (D-099) for why signing is not part of 2.1.0.
