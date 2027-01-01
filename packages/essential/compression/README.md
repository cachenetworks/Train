# compression

Version 0.1.0: bounded zlib and gzip byte streams using system zlib, not
a custom codec. The MIT-licensed wrapper links to the separately
installed zlib library (zlib license, https://zlib.net/zlib_license.html).
Requires zlib development headers and link library (e.g. zlib1g-dev on
Debian), Linux x86-64 LP64 ABI and Train's LLVM/clang backend.
Verified with Train 2.5.13, system zlib 1.3.1, clang 19; other platforms
and the native backend are not supported by this version.

## API

- `zlib_compress(data: Vec<u8>, level: i32) -> Result<Vec<u8>, Error>`
- `gzip_compress(data: Vec<u8>, level: i32) -> Result<Vec<u8>, Error>`
- `zlib_decompress(data: Vec<u8>, max_output: u64) -> Result<Vec<u8>, Error>`
- `gzip_decompress(data: Vec<u8>, max_output: u64) -> Result<Vec<u8>, Error>`

Compression accepts up to 16 MiB of bytes and a level of -1
(zlib's default) or 0..9. Decompression accepts up to 20 MiB of compressed
input and an explicit output limit of 0..16 MiB. Single complete stream
only: corrupt/truncated input, mismatched framing, trailing bytes and
concatenated gzip members are rejected. The library's checksum is checked
by zlib; it is **not** cryptographic authentication. A zero output limit
allows only a valid empty stream. No automatic format guessing, raw
DEFLATE, dictionary support, streaming I/O, archive extraction, or
network downloads.

Errors are `SizeLimit`, `InvalidLevel`, `AllocationFailed`,
`InvalidData`, `TrailingData`, and `LibraryFailure`.
Each function returns owned bytes or an error, with no raw pointers
escaping. Before decompression the wrapper allocates at most
max_output + 1 bytes for C output (the sentinel distinguishes an
exact-limit success from an oversized result). It never grows that
buffer based on attacker-controlled metadata. The input copy, managed
Train vector, and zlib internal state consume additional memory; this
limit is not a process-wide heap or execution-time quota. Handle
errors and choose limits appropriate to the application's trust model.
The caller should also restrict concurrency for untrusted workloads.
Explicit error paths release all temporary C allocations.

## Example

```train
board compression;
depart {
    let data: Vec<u8> = Vec.from([0,1,2,255]);
    match compression.gzip_compress(data, 6) {
        Result.Ok(packed) => match compression.gzip_decompress(packed, 4) {
            Result.Ok(raw) => { assert(raw.len() == 4); assert(raw[3] == 255); say("gzip roundtrip passed"); },
            Result.Err(_) => assert(false)
        },
        Result.Err(_) => assert(false)
    };
}
```

Once published to a configured Depot, use `train add compression@0.1.0`.
Source-only local verification (not public registry publication):

```sh
cc -std=c11 -Wall -Wextra -Werror tests/zlib-abi.c -lz -o /tmp/train-compression-abi
/tmp/train-compression-abi
train test --backend clang
train test --release --backend clang
train publish --local --backend clang
cd examples/consumer
train depart --backend clang
train depart --release --backend clang --locked
```

The C fixture checks the complete z_stream size and member offsets
against the real system header. The five Train tickets exercise
independent Python zlib/gzip fixture decoding, binary and empty
roundtrips, levels -1/0/9, an exact output bound and expansion limit,
truncation, damaged checksum, wrong framing, trailing bytes and
concatenated streams.
