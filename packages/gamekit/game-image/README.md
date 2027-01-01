# game-image 0.1.0

Read game textures as owned, top-down, non-premultiplied RGBA8 using the
system libpng 1.6 simplified read API and zlib CRC32. No custom PNG codec.

Linux x86-64 LP64 only, LLVM/clang backend only (requires libpng-dev and
zlib1g-dev). Train 2.5.13, libpng 1.6.48, zlib 1.3.1 verified. No GPU
upload, JPEG, animation, encoding, or Windows/macOS support verified.

`decode_png(bytes: Vec<u8>) -> Result<Image, Error>` accepts a strict
PNG subset: IHDR, PLTE, tRNS, sRGB, gAMA, cHRM, consecutive IDAT and
IEND. Other metadata (including compressed text and ICC profiles),
animation chunks and trailing bytes are rejected. All chunk CRCs are
verified via zlib, including IEND. The library rejects decoder warnings.
Maximum input 16 MiB, dimensions 4096 each and pixel count 4,194,304
(16 MiB RGBA8), with at most 4096 chunks. Additional decoder state,
input copy and managed vector memory are not included in those limits.
Use a lower concurrency limit for hostile assets.

Image dimensions and validated storage are private; call width(),
height(), pixel(x,y) (Option<Pixel>, public r/g/b/a byte fields), or
rgba_bytes() to obtain a new owned row-major byte vector for texture
upload. Coordinates use top-left origin.

```train
board game_image;
fn inspect_texture(bytes: Vec<u8>) {
    match game_image.decode_png(bytes) {
        Result.Ok(image) => { say(image.width()); say(image.height()); },
        Result.Err(_) => { say("Invalid or unsupported PNG"); }
    };
}
```

Test synthetic RGBA and indexed PNGs with the real linked library,
including truncation of every prefix, altered CRCs, trailing data,
oversize dimensions and pixel bounds. The C ABI fixture checks all
png_image offsets, size and constants against png.h:

```sh
cc -std=c11 -Wall -Wextra -Werror tests/png-abi.c -lpng16 -o /tmp/png-abi
/tmp/png-abi
train test --backend clang
train test --release --backend clang
train publish --local --backend clang
```

Wrapper source MIT; system libpng and zlib are separately installed
under their own licenses (libpng-2.0 and Zlib). This candidate is not
published in the public Depot.
