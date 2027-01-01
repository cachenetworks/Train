# logging 0.1.0

Train 2.5.13 structured logging formatter. Pure Train, no native system-library or
Depot dependencies. Useful for service, command-line and game diagnostics.

Install:

```sh
train add logging@0.1.0
```

```train
board logging;

depart {
    let mut fields: Vec<logging.Field> = Vec.new();
    fields.push(logging.field(String.from("request_id"), String.from("a42")));
    match logging.render_if(logging.info(), logging.warn(), String.from("request delayed"), fields) {
        Result.Ok(Option.Some(line)) => say(line),
        Result.Ok(Option.None) => {},
        Result.Err(reason) => say(reason),
    }
}
```

Output:

```text
level=WARN message="request delayed" request_id="a42"
```

## API

- `trace(), debug(), info(), warn(), error(), off()` produce levels 0–5; off
  is a threshold only, not an event level.
- `field(key: String, value: String) -> Field` creates string context.
- `enabled(minimum, level) -> bool` allows callers to skip expensive context
  construction; invalid numeric levels/thresholds return false.
- `render(level, message, fields) -> Result<String, String>` validates and
  formats an event regardless of threshold.
- `render_if(minimum, level, message, fields) -> Result<Option<String>, String>`
  filters below-threshold events (`Ok(None)`). Invalid numeric level/threshold
  is always an error; filtered events are not otherwise validated.

## Output contract

Each emitted event is exactly one printable ASCII line, no trailing newline.
The fields appear in input order, after `level` and `message`. Values are
double-quoted; `"` and `\` are escaped with a backslash, and any other
non-printable or non-ASCII UTF-8 byte is encoded as backslash-x followed by
two upper-case hex digits (e.g. LF is hex 0A and é is bytes C3 A9). This
retains the original byte sequence, blocks physical newline/control
injection, and prevents user-controlled Unicode line separators from
splitting a record. This is a documented logfmt-like format, not JSON or an
assertion of compatibility with every logfmt parser. Escape sequences should
be decoded only by a parser, never substituted back into the raw log stream.

Keys must match ASCII `[A-Za-z_][A-Za-z0-9_.-]*`, are case-sensitive, and may
not duplicate another key. Exact lowercase keys `level` and `message` are
reserved. Input bounds: 16,384 message bytes, 32 fields, 64 key bytes, 4,096
bytes per field value. Invalid records return descriptive errors rather than
being truncated. Booleans and numbers can be converted to strings by the
caller.

This formatter deliberately does not own stdout/stderr, files, clocks,
buffers, threads, rotation, remote collectors or redaction. Use the returned
line with your chosen sink. The example uses Train's stdout `say`. Ensure a
sink emits each line atomically where concurrent producers are involved,
propagates its own I/O errors, and avoids reinterpreting escapes. Do not pass
secrets or sensitive data. No operating-system calls are made by this library.

Run package tests with `train test --backend native` (Linux x86-64) or
`train test --backend clang` (requires clang).
