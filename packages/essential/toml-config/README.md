# toml-config 0.1.0

A bounded, strict **subset of TOML** for application settings, not a general
TOML 1.0 implementation. Written in Train and tested using Train 2.5.13.

- Bare case-sensitive ASCII keys (`A-Z a-z 0-9 _ -`), dotted bare keys, and
  explicit single table headers. Whitespace around dots is allowed.
- Single-line double-quoted basic strings (standard simple escapes for
  quotes, backslashes, backspace, tab, newline, form feed and carriage
  return), literal single-quoted strings, lowercase booleans and signed
  64-bit base-10 integers with optional signs and digit separators.
- Single-line arrays of supported scalar values (including mixed types and
  optional trailing comma), empty arrays, UTF-8 string content and comments
  outside quoted strings. LF and CRLF line endings.
- Strictly rejects duplicate keys, scalar/table conflicts, repeated table
  declarations and reopening paths previously introduced through dotted
  keys. The conservative table-ordering subset requires explicit parent
  tables to be declared before their child tables. Unsupported syntax is
  rejected, not silently ignored.

Excluded: floats, non-decimal integers, dates and times, inline tables,
array-of-tables headers, nested/multiline arrays, quoted keys, multiline
strings, Unicode escape sequences, and out-of-order reopening of implicit
tables. This is deliberately not a replacement for a full TOML parser.

Limits: input at most 65,536 bytes, line at most 4,096 bytes, 128 explicit
tables, 256 entries, 128 scalar values per array, and at most eight parts
per table or key path (64 ASCII bytes per part). A key under a table can
combine both paths. Raw ASCII control characters except horizontal tab
are rejected inside content. All errors report a line number except
the document-size limit. No file access, interpolation or coercion.

## Usage

```train
board toml_config;

depart {
    match toml_config.parse(String.from("[server]\nport=8080\nenabled=true")) {
        Result.Ok(cfg) => {
            match cfg.get(String.from("server.port")) {
                Option.Some(v) => {
                    assert(v.kind == toml_config.integer_kind());
                    assert(v.scalar.integer == 8080);
                },
                Option.None => { assert(false); },
            }
        },
        Result.Err(e) => { say(e); assert(false); },
    }
}
```

`Config.len()` counts entries; `Config.has_table(path)` checks an explicitly
declared table, not implicit dotted paths. `Config.get(path)` returns
`Option<Value>` at the exact canonical dotted path. Values have a public
`kind`: use the exported `string_kind()`, `integer_kind()`,
`boolean_kind()`, `array_kind()` functions. For scalars, inspect
`scalar.text`, `scalar.integer` or `scalar.boolean` only after checking
the kind; unused fields hold zero/empty defaults. Array elements are in
`items` as individual typed `Scalar` records (empty for non-arrays).

From a local isolated Depot, publish with `train publish --local`, then
declare the following dependency in the independent consumer's
`manifest.freight`:

```text
dependencies { toml-config: "0.1.0" }
```

Run `train test --backend native` and `train test --backend clang`.
The native and LLVM backends were checked on Linux, including an
independent installed consumer; no public registry publication is claimed.
