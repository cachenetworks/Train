# crypto

Version 0.1.0 is a narrow MIT-licensed Train wrapper around system OpenSSL,
not a cryptographic implementation. No OpenSSL code is bundled. OpenSSL 3
is licensed under Apache-2.0 (see https://www.openssl.org/source/license.html).
The wrapper requires the system development/link library `libcrypto` and
the Train LLVM/clang backend. Tested on Linux x86-64, Train 2.5.13, OpenSSL
3.5.10 and clang 19; no other platform or native-backend support claimed.

## API

Each function accepts or returns owned byte vectors; no raw pointer escapes.

- `sha256(data: Vec<u8>) -> Result<Vec<u8>, Error>`: 32-byte SHA-256 digest.
- `hmac_sha256(key: Vec<u8>, data: Vec<u8>) -> Result<Vec<u8>, Error>`:
  32-byte HMAC-SHA256 tag. Protocols must use a secret, unpredictable key.
  Empty keys are accepted for algorithm interoperability/test vectors, but
  are **not** appropriate for authentication.
- `verify_hmac_sha256(key: Vec<u8>, data: Vec<u8>, expected: Vec<u8>) ->
  Result<bool, Error>`: wrong tag length returns false immediately; a
  full-length tag uses OpenSSL's constant-time CRYPTO_memcmp. Only the
  fixed-length byte comparison is documented constant-time, not this
  entire wrapper or caller protocol.
- `random_bytes(count: u64) -> Result<Vec<u8>, Error>`: cryptographic random
  bytes via RAND_priv_bytes with no fallback; this is not an authentication
  protocol. Check errors.
- `Error.SizeLimit`, `Error.AllocationFailed`, `Error.LibraryFailure`.
  Size limits: data <=16 MiB, key <=1 MiB, random byte count 1..65536.

The wrapper uses the system SHA256, EVP_sha256, HMAC one-shot,
RAND_priv_bytes, CRYPTO_memcmp and OPENSSL_cleanse routines from public
OpenSSL headers. It checks allocated pointers and return values, and wipes
and frees temporary C buffers on all explicit success/error paths. Train
vectors (including caller-supplied keys and returned random bytes) are
ordinary managed memory, not locked or guaranteed zeroized. The wrapper
does not prevent process dumps, timing side channels in surrounding code,
or allocation panics in the Train runtime. Do not use SHA-256 or HMAC directly
to store passwords; use purpose-built, vetted password-hashing libraries.
No encryption, TLS, key exchange, signatures, KDF, or password storage API
is implemented. No security certification implied.

## Example

```train
board crypto;
depart {
    let data: Vec<u8> = Vec.from([97,98,99]);
    match crypto.sha256(data) {
        Result.Ok(digest) => { assert(digest.len() == 32); assert(digest[0] == 186); say("SHA-256 succeeded"); },
        Result.Err(_) => assert(false),
    };
}
```

Once published to a configured Depot, install using `train add crypto@0.1.0`.
For this source checkout, first publish locally and run the independent
registry-dependency consumer:

```sh
train test --backend clang
train test --release --backend clang
train publish --local --backend clang
cd examples/consumer
train depart --backend clang
train depart --release --backend clang --locked
```

Tests include SHA-256 standard and independently calculated binary vectors,
RFC 4231 HMAC-SHA256 vectors (including a key over the algorithm block size),
negative tag verification, random-byte length and bounds checks, and a
key-limit error. Random output tests do not attempt to prove entropy or
replace OpenSSL's RNG assurance. No public registry publication is performed.

The independent C ABI smoke fixture checks system header types and invokes
the same OpenSSL entry points on the supported target. Run:
```sh
cc -std=c11 -Wall -Wextra -Werror tests/openssl-abi.c -lcrypto -o /tmp/train-crypto-abi
/tmp/train-crypto-abi
```
