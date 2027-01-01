# config 0.1.0

Pure Train, bounded, strict INI settings parser for applications and CLI tools.
Requires Train 2.5.13 (tested on Linux x86-64 with both compiler backends).
It does not read files or environment variables itself, execute shell commands,
interpret escapes, or expand variables. Pass existing file text or application
settings to the parser. Do not print secret settings into logs.

## Quick start

After installation from Depot (`train add config@0.1.0`), use:

```train
board config;

depart {
    let source = String.from("mode=dev\n[server]\nhost=localhost\nport=8080\nenabled=true\n");
    match config.parse(source) {
        Result.Ok(cfg) => {
            let host = cfg.get_or(String.from("server"), String.from("host"), String.from("127.0.0.1"));
            assert(host == String.from("localhost"));
            match cfg.get_u64(String.from("server"), String.from("port")) {
                Result.Ok(port) => { assert(port == 8080); say(port); },
                Result.Err(e) => { say(e); assert(false); },
            }
        },
        Result.Err(e) => { say(e); assert(false); },
    }
}
```

For a local development build, run `train publish --local` from this source
directory first, then add the dependency in an independent project. Publishing
this package to the public Depot is a separate action.

## API

- `config.parse(String) -> Result<Config, String>`: a complete parse or human-readable
  error (with a 1-based line number, except for the input size limit); no partial result.
- `cfg.len() -> u64`: number of entries.
- `cfg.section_count() -> u64`: number of explicit named sections (does not include root).
- `cfg.has_section(section) -> bool`: case-sensitive explicit section lookup.
- `cfg.get(section, key) -> Option<String>`: case-sensitive lookup, empty section selects
  entries before the first header. Distinguishes an empty value from a missing key.
- `cfg.get_or(section, key, fallback) -> String`: default only when key is missing.
- `cfg.get_bool(section, key) -> Result<bool, String>`: only `true` and `false`.
- `cfg.get_u64(section, key) -> Result<u64, String>`: decimal digits only; leading zeros
  allowed, no sign, and overflow returns an error. Use raw lookup to distinguish missing/invalid.

## Accepted INI subset

- UTF-8 strings, LF or CRLF line separators; final newline optional. No BOM handling.
- Empty lines, or whole-line comments beginning with `#` or `;` after
  optional ASCII spaces/tabs.
- `[section]` headers. Outer whitespace and spaces/tabs around the name are trimmed.
  Reopening a section is an error, even when it contains no entries.
- `key=value` assignments. The first equals sign separates key from value.
  Keys and values trim surrounding ASCII spaces/tabs; all other bytes in the
  value are literal, including quotes, additional equals signs, and comment
  markers. Empty values are allowed. There is no quoting or escaping syntax.
- Section and key identifiers are case-sensitive, 1–64 ASCII characters consisting
  of letters, digits, underscore, hyphen or dot. Duplicate keys in a section are
  errors; the same key in different sections is allowed.
- Bare CR and ASCII control characters other than tab are rejected (including DEL).
- Maximum input 65,536 bytes; 4,096 bytes per line excluding the line terminator;
  128 named sections; 256 entries. Lookup is bounded linear search; duplicates
  are checked while parsing. No multiline values, includes, interpolation, type
  inference, writer, or claim of full INI dialect compatibility.

## Tests

`train test --backend native` and `train test --backend clang` cover section and
root lookups, literal values, Unicode, comments, empty/missing settings, malformed
input, duplicate keys/headers, resource limits and numeric overflow. This source
has no system-library dependencies; Windows/macOS execution has not yet been tested.

MIT license; see LICENSE.
