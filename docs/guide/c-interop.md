# Calling C

Train can call C functions, and C programs can call Train.

> [!CAUTION]
> The compiler cannot check C code. A wrong declaration or a wrong pointer can
> crash the program or corrupt its memory. That is why every call needs an
> `unsafe` block with a reason.

## Call a C function

Declare it with its exact C types, then call it:

```train
unsafe extern "C" fn strlen(text: str) -> u64;

depart {
    let n = unsafe("a literal is a valid C string") { strlen("locomotive") };
    say(n);
}
```

```text
10
```

| C | Train |
|---|---|
| `int8_t` to `int64_t`, `uint8_t` to `uint64_t` | `i8` to `i64`, `u8` to `u64` |
| `int` | `i32` |
| `size_t` | `u64` |
| `float`, `double`, `bool` | `f32`, `f64`, `bool` |
| `const char *`, for text in your source | `str` |
| `T *` | `Ptr<T>` |
| `void *`, `char *` | `Ptr<u8>` |

`long` has 64 bits on Linux and macOS, and 32 bits on Windows.

## Pointers and text

Making a `Ptr` and comparing it is safe. Using the memory behind it is not.

```train
unsafe extern "C" fn getenv(name: str) -> Ptr<u8>;

depart {
    let value = unsafe("getenv returns null or a C string") { getenv("NO_SUCH_VARIABLE").text() };
    match value {
        Option.Some(v) => say(v),
        Option.None => say("not set"),
    }
}
```

```text
not set
```

`text()` copies a C string into a `String`. The other way round, `to_c()` copies
a `String` to memory that C can read. You free that copy:

```train
unsafe extern "C" fn strlen(text: Ptr<u8>) -> u64;

depart {
    let c = String.from("carriage").to_c();
    unsafe("c is a live C string, freed once") {
        say(strlen(c));
        c.free();
    }
}
```

```text
8
```

`Ptr.alloc(n)` gives a block for `n` values, filled with zeros. Read and write it
with `p.offset(i).read()` and `p.offset(i).write(x)`, and release it with
`free()`. Never `free()` memory that C allocated; use the library's own function.

## Structs

`extern "C" struct` has the same layout as in C. An empty one stands for a type
that only the library knows:

```train
extern "C" struct Point { x: i32, y: f64 }
extern "C" struct Database {}            // use it only as Ptr<Database>

depart {
    let p: Ptr<Point> = Ptr.alloc(1);
    unsafe("p is our own block") {
        p.write(Point { x: 3, y: 1.5 });
        say(p.read().x);
        p.free();
    }
}
```

```text
3
```

## Link a library

Name the library in `manifest.freight`:

```text
freight {
    name: "app",
    version: "0.1.0",
    native { z: "lib:z" }
}
```

`lib:z` links `libz`. For one system only, write `lib.windows:NAME`,
`lib.macos:NAME` or `lib.linux:NAME`. A path such as `"native/helper.o"` links a
file, but a package with a file cannot be published. Linking extra libraries
needs clang.

## Make the declarations from a header

```sh
train bind zlib.h > src/zlib.carriage
```

This writes the imports for every function in the header, with the structs they
need, and a comment for each function it cannot translate. It needs clang.
Options for clang go after `--`: `train bind lib.h -- -Iinclude`.

## Call Train from C

Mark functions with `pub extern "C"` in `src/lib.carriage`:

```train
pub extern "C" fn area(w: i32, h: i32) -> i32 { w * h }
```

`train assemble --lib --release` builds a shared library and writes a C header
beside it in `build/release/`. Numbers, `bool` and `Ptr<T>` can cross. A panic
in the library ends the whole program that loaded it.

## More

The [specification](../SPECIFICATION.md#116-c-imports) also covers unions,
callbacks, functions with `...` and passing structs by value.

Next: [Cookbook](cookbook.md)
