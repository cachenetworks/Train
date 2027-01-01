# cli 0.1.0

Schema-based command-line argument parsing for Train 2.5.13. No operating
system or external dependency; the parser receives an ordinary vector
of strings. It does not read process arguments, environment variables,
files or execute a shell.

## Installation

Once available in your Depot, add an exact dependency:

```text
train add cli@0.1.0
```

For local development run `train publish --local` from this package directory,
then use the following manifest entry in a separate consumer:

```text
dependencies { cli: "0.1.0" }
```

## Complete example

```train
board cli;

depart {
    let specs = Vec.from([
        cli.flag(String.from("--verbose"), String.from("-v")),
        cli.option(String.from("--output"), String.from("-o"), true),
        cli.option(String.from("--count"), String.from("-n"), false)
    ]);
    // Normally this vector comes from your application's argument source.
    // Exclude the executable name.
    let args = Vec.from([String.from("-v"), String.from("--output=report.csv"),
                         String.from("-n=-3"), String.from("--"), String.from("input.csv")]);
    match cli.parse(args, specs) {
        Result.Ok(p) => {
            assert(p.has(String.from("--verbose")));
            match p.get(String.from("--output")) {
                Option.Some(output) => say(output),
                Option.None => assert(false),
            }
            match p.get(String.from("--count")) {
                Option.Some(n) => assert(n == String.from("-3")),
                Option.None => assert(false),
            }
            let files = p.positionals();
            assert(files.len() == 1);
            say(files[0]);
        }
        Result.Err(e) => { say(e.code); assert(false); }
    }
}
```

The example prints `report.csv` and `input.csv`. Replace the example vector
with the actual application argument strings, **excluding the executable name**.
The existing Depot `env` package can provide raw process arguments; this
library is independent of any specific raw-argument provider.

## API

- `cli.flag(name, alias)`: declare a boolean presence flag.
- `cli.option(name, alias, required)`: declare a single-value option;
  `required` controls whether it must be present.
- `cli.parse(args, specs) -> Result<cli.Parsed, cli.Error>`: parse all
  arguments or return the first error. No partial parse is returned.
- `parsed.has("--name")` reports whether that flag or option was supplied.
- `parsed.get("--name") -> Option<String>` returns the value; absent
  options and flags produce `None`. An empty attached value gives
  `Some("")`.
- `parsed.positionals() -> Vec<String>` returns the ordered positional list.

Lookup uses the long canonical name, including its two dashes. An alias
is only an input spelling. All text is Train `String`.

## Grammar and rules

- Canonical long names begin with `--`, followed by an ASCII letter and
  optionally ASCII letters, digits and hyphens (up to 64 name characters,
  excluding the two leading dashes).
- A short alias is empty or a hyphen followed by one ASCII letter;
  names and aliases are case-sensitive.
- Supply flags as `--verbose` or `-v`.
- Supply option values as `--output file`, `-o file`,
  `--output=file` or `-o=file`. Attached values may contain further
  equals signs and UTF-8. Separate values beginning with a hyphen and
  containing more than one character are rejected to avoid swallowing
  another option; use `--count=-2` instead. A lone hyphen is a positional
  or value.
- A standalone `--` stops option parsing; every remaining token is a
  positional (including further `--` tokens). Positional ordering,
  empty strings and UTF-8 are preserved.
- Options can appear before or after positionals. Duplicate values or flags
  (including a long name plus its alias) are rejected. Unknown options,
  values attached to flags, missing values and missing required options
  are errors. Short clusters (`-abc`) and attached short values without
  an equals sign (`-n2`) are not supported.
- Maximum 128 schema entries, 4096 arguments, 65536 bytes per argument,
  and 1048576 aggregate argument bytes. Strings with NUL bytes are rejected.
- No shell expansion, quoting, type conversion, repeated values,
  subcommand dispatch, or help rendering. The caller owns those policies.

Errors expose public fields `code: String`, `index: u64`, and
`detail: String`. Index is zero-based: schema index for
`invalid_schema`, `duplicate_schema`, `required_option`; argument
index for other errors. Limit errors use the first overflowing item
(index 128/4096 for schema/argument count). Detail is a canonical name
or unknown option spelling where applicable, empty for size errors.

| Code | Meaning |
| --- | --- |
| schema_limit | Too many definitions |
| argument_limit | Too many arguments |
| invalid_schema | Malformed long name or alias |
| duplicate_schema | Conflicting name or alias |
| byte_limit | Per-token or aggregate byte limit exceeded |
| invalid_argument | Embedded NUL |
| unknown_option | Option spelling not declared |
| duplicate_option | The same option was used twice |
| missing_value | A value-taking option is missing a value |
| unexpected_value | Value attached to a flag |
| required_option | A required option was omitted |

Treat diagnostic details as untrusted strings if displaying them. Values may
be sensitive; the parser does not include option values in errors.

## Tests and toolchain

Run `train test --backend native` or `train test --backend clang`.
Validated with the Linux x86_64 native and clang 19 backends of released Train 2.5.13 (8 tickets each), including a locked Depot consumer.
Other operating systems require their own validation. Nothing is published
remotely by the local test workflow.
