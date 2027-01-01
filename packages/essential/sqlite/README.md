# sqlite

Version 0.1.0 provides SQLite-backed single-statement execution and materialized
query results and atomic batches of parameterized writes. It uses the system SQLite library, not a bundled or reimplemented
database engine. The wrapper is MIT licensed; SQLite itself is public domain
([SQLite copyright](https://sqlite.org/copyright.html)).

## Requirements

Train 2.5.13 and SQLite **3.37+** with linkable development library and clang
backend. On Debian/Ubuntu, install `clang` and `libsqlite3-dev`; on other
systems make the link library `sqlite3` available to the Train clang linker.
Tested on Linux x86_64; Windows and macOS have not been tested. The Train native
backend cannot link external system libraries, so this package does not use
it. SQLite is a system dependency, not part of this package archive.

Install from a configured Depot when available:

```shell
train add sqlite@0.1.0
```

For source testing or a local Depot without a remote publication:

```shell
train test --backend clang
train test --release --backend clang
train depart --backend clang
train publish --local
cd examples/consumer
train depart --release --backend clang
```

The last command uses a manifest that resolves the published package through
the Depot (not a source-path dependency), creates a local `consumer.db`
fixture, inserts a bound SQL-injection-shaped string, reads the score, tests foreign-key enforcement, verifies
a rejected row-producing DELETE does not remove the row, checks atomic batch commit and rollback, and prints success.
Run it in an isolated test directory; it clears the fixture's `records` table.

## Example

```train
board sqlite;
depart {
    let mut params: Vec<sqlite.Value> = Vec.new();
    params.push(sqlite.Value.Integer(21));
    match sqlite.execute(String.from(":memory:"), String.from("select ? * 2"), params, 1) {
        Result.Ok(output) => {
            match output.rows[0].values[0] {
                sqlite.Value.Integer(number) => say(number), // 42
                _ => assert(false),
            };
        },
        Result.Err(e) => { say(e.message); assert(false); },
    };
}
```

Use a filesystem path instead of `:memory:` for data that persists between
calls. Always bind untrusted **values** using positional placeholders `?`.
SQL text and database path must be trusted application inputs. This package
does not sanitize arbitrary SQL, SQL identifiers, or untrusted filenames.

## API

- `execute(path: String, sql: String, params: Vec<Value>, max_rows: i64)
  -> Result<Output, Error>`: executes precisely one statement, with positional
  parameters. Empty SQL, missing/excess parameters, embedded NULs in SQL/path,
  and multiple statements are rejected prior to stepping. Only ASCII whitespace
  after the first prepared statement is accepted (trailing comments rejected).
- `Value.Null`, `Value.Integer(i64)`, `Value.Real(f64)`, `Value.Text(String)`,
  `Value.TextBytes(Vec<u8>)`, `Value.Blob(Vec<u8>)`: typed parameters/results.
  Bound text must be NUL-free UTF-8. BLOB supports arbitrary bytes, including
  zero-length and embedded NUL; is distinct from SQL NULL.
- SQLite TEXT results are always `TextBytes`, preserving byte values even for
  stored TEXT with invalid UTF-8 or embedded NUL. `decode_text(bytes)`
  returns a copied `Option<String>`, with None for invalid UTF-8 or NUL.
  Blob results use `Blob`; NULL, integer, real results retain their type.
- `Output.columns`: owned column names in row order;
  `Output.rows`: vector of rows containing owned `Value` vectors;
  `Output.changed`: SQLite's total changes on the brief operation connection,
  including trigger changes (not necessarily just rows directly modified).
- `Statement { sql: String, params: Vec<Value> }` describes one trusted,
  parameterized write.
- `transaction(path: String, statements: Vec<Statement>) -> Result<i64, Error>`
  commits a bounded batch of ordinary writes and returns the total change
  count (including trigger writes). SQL errors, bound input errors, result
  restrictions and failed commit roll back database writes using SQLite.
- `Error.code`: SQLite result code or corresponding wrapper rejection
  (e.g. 21 misuse, 25 parameter mismatch, 18 size limit).
  `Error.message`: owned, copied string; no raw error pointer escapes.

## Lifecycle, limits, and security

Each call opens its own read/write/create connection, prepares and executes
one statement, finalizes it, frees bound buffers, and closes the connection.
It exposes no copyable native handles. Parameter buffers passed as SQLITE_STATIC
remain live through finalization; all results are copied before stepping again.
There is no persistent session or connection pooling. The separate atomic
write batch API owns a single connection for all statements.
Foreign-key enforcement is enabled at the start of every operation. SQLite's
per-connection settings do not otherwise persist across calls; ordinary writes
use SQLite's autocommit semantics. Explicit BEGIN cannot be used to span calls:
closing the connection rolls back an uncommitted transaction.
Row-producing non-readonly statements (for example INSERT/DELETE with
RETURNING) are rejected before stepping so a query result limit does not
silently interrupt a mutating statement. Readonly query results are bounded.
Do not rely on the result limit as a SQL execution time limit: trusted queries
can still be expensive, and SQLite has no statement deadline here.
A busy database waits at most about two seconds in SQLite's busy handler.

The wrapper caps SQL at 1 MiB, bind parameters at 1024, result columns at
256, and row limit at 100,000. Parameters have a total 16 MiB payload budget,
result values approximately 16 MiB (16 bytes per value plus text/blob bytes),
not a strict process memory cap. SQLite connection limits are lowered where
supported. An error never returns partial rows. A malformed or failed statement
does not imply rollback beyond SQLite's normal semantics (notably OR FAIL).

The SQL itself runs with the application's SQLite privileges, so never let
untrusted users supply query text; the package does not expose extension
loading and is not a sandbox. Use Blob for arbitrary data and do not interpolate
strings into SQL. Memory safety at the FFI boundary relies on SQLite's ABI and
contract; this code has been tested on Linux x86_64 and not audited on other
architectures.


## Atomic write batches

```train
board sqlite;
depart {
    let mut args: Vec<sqlite.Value> = Vec.new();
    args.push(sqlite.Value.Integer(7));
    let mut batch: Vec<sqlite.Statement> = Vec.new();
    batch.push(sqlite.Statement {
        sql: String.from("insert into items(id) values (?)"),
        params: args,
    });
    batch.push(sqlite.Statement {
        sql: String.from("delete from items where id = 5"),
        params: Vec.new(),
    });
    // items must already exist; use execute to create schema before the batch.
    match sqlite.transaction(String.from("app.db"), batch) {
        Result.Ok(changed) => say(changed),
        Result.Err(e) => say(e.message),
    };
}
```

The batch accepts 1–64 statements on one connection, with a combined 16 MiB
SQL/parameter payload budget and existing per-statement limits. It accepts only
INSERT, UPDATE, DELETE and REPLACE as the initial standalone ASCII keyword
(case-insensitive, optional leading ASCII whitespace, required following
whitespace); other constructs, including leading comments, CTEs, transaction
commands, PRAGMA, ATTACH, DDL and query rows/RETURNING, are rejected. SQLite
prepares each statement and rejects extra statement text. The wrapper begins
an immediate transaction, checks transaction state after each statement,
commits once, and rolls back on statement or commit error (including deferred
foreign-key failure and partial OR FAIL writes). OR IGNORE is SQLite's
ordinary successful conflict handling, not an error.

Use trusted SQL and ordinary SQLite transactional tables; nontransactional
virtual tables, application-defined functions, external side effects and
arbitrary custom triggers are outside the atomicity contract. This is not a
sandbox. Schema creation and reads use execute separately; this API does not
return query rows or expose a persistent connection. Database I/O errors are
reported; in the event of severe system/storage failures normal SQLite
durability/recovery guarantees apply.
