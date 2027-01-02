# digest

SHA-256, HMAC-SHA256, SHA-1 and CRC-32 in plain Train. No OpenSSL, no C
compiler: it works on Linux, Windows and macOS, with both back ends.

```
train add digest bytes
```

```train
board digest;
board bytes;

depart {
    say(digest.sha256_hex(String.from("abc")));
    let key = bytes.of(String.from("key"));
    let signature = digest.hmac_sha256(key, bytes.of(String.from("message")));
    say(bytes.hex(signature));
    let given = bytes.from_hex(String.from("6e9ef29b75fffc5b7abae527d58fdadb2fe42e7219011976917343065f58ed4a"));
    if given.ok && digest.same(signature, given.bytes) { say("the signature is right"); }
}
```

```text
ba7816bf8f01cfea414140de5dae2223b00361a396177a9cb410ff61f20015ad
6e9ef29b75fffc5b7abae527d58fdadb2fe42e7219011976917343065f58ed4a
the signature is right
```

| Call | Gives |
|---|---|
| `sha256(data)` | the 32 bytes of the SHA-256 |
| `sha256_hex(text)` | the SHA-256 of a text in hexadecimal |
| `hmac_sha256(key, data)` | 32 bytes that prove who signed `data`: webhooks, API requests |
| `same(a, b)` | whether two byte strings are equal, in a time that does not tell where they differ |
| `sha1(data)` | 20 bytes, for old protocols only: SHA-1 is broken |
| `crc32(data)` | the checksum of zip, gzip and PNG files; finds accidents, not attacks |

Bytes come from `bytes.of(text)` or `fs.read(path)`; `bytes.hex` and the `base64`
package write them as text.

## Limits

- **Not for passwords.** A plain hash of a password is quickly guessed.
- It is slow: about 2 MB a second for SHA-256 in a release build on a laptop,
  because Train has no bitwise operators yet. Good for signatures, tokens and small
  files. For large files on Linux use the `crypto` package (OpenSSL).
- The hash functions look values up in a table, so on shared hardware an attacker
  who can measure the processor cache could learn something about an HMAC key.
- The whole input is given at once; there is no streaming.

Follows [FIPS 180-4](https://csrc.nist.gov/pubs/fips/180-4/upd1/final) and
[RFC 2104](https://www.rfc-editor.org/rfc/rfc2104); tested with values from
Python's `hashlib`, `hmac` and `zlib`.
