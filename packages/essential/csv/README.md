# csv 0.1.0

Bounded, strict, UTF-8 CSV parsing and writing for Train 2.5.13. This is a pure Train package; no C library or shell process is needed.

After the package is available in your Depot, install with `train add csv@0.1.0` (or add `csv: "0.1.0"` under `dependencies`).

```train
board csv;
depart {
    let raw = String.from("name,notes\r\nAda,\"hello, world\"\r\n");
    match csv.parse(raw) {
        Result.Ok(rows) => {
            assert(rows[1][0] == String.from("Ada"));
            match csv.serialize(rows) {
                Result.Ok(output) => say(output),
                Result.Err(e) => say(e)
            }
        },
        Result.Err(e) => say(e)
    }
}
```

## API

- `parse(input: String) -> Result<Vec<Vec<String>>, String>`: read a complete UTF-8 CSV document. Accepts CRLF and LF record separators, trailing separators, empty fields, escaped double quotes, embedded CR/LF in quoted fields and Unicode text. Rejects bare CR outside quotes, unclosed quotes, unescaped quotes in an unquoted field, characters after a closing quote, and NUL bytes.
- `serialize(rows: Vec<Vec<String>>) -> Result<String, String>`: write canonical CSV, quoting every field, doubling embedded quotes, using CRLF and ending every record with CRLF. Rejects zero-field rows and NUL bytes. An empty table produces an empty string.
- `max_bytes()`, `max_rows()`, `max_fields()`: upper bounds of 8 MiB of encoded/input bytes, 65,536 rows and 131,072 fields across the table. Writer checks size before appending, including doubled quotes and record terminators.

Empty input is zero rows. A blank record represents one empty field. A trailing line break terminates the previous record and does not create an additional empty record. A trailing comma creates an empty field. Ragged rows are allowed. No automatic header detection, numeric conversion, BOM stripping, whitespace trimming, formula sanitization or streaming API is provided. Fields are data, not spreadsheet formulas: if exporting untrusted data into spreadsheet software, apply a policy for spreadsheet formula injection separately.

Run `train test --backend native` and `train test --backend clang` in the package folder. Local Depot publishing: `train publish --local`. A source checkout can publish locally and then use the independent consumer manifest and example as a separate project.
