# Train documentation

Train is a compiled language with checked arithmetic, memory safety without a
garbage collector, and one tool for building, testing and packages.

```train
struct Stop { name: str, minutes: i64 }

depart {
    let route = Vec.from([
        Stop { name: "York", minutes: 25 },
        Stop { name: "Leeds", minutes: 24 },
    ]);
    let mut total = 0;
    for stop in route {
        total += stop.minutes;
        say("{stop.name}: {total} min");
    }
}
```

```text
York: 25 min
Leeds: 49 min
```

**New here?** Start with [Getting started](guide/getting-started.md), or try the
[playground](https://trainlang.xyz/#yard) without installing anything.

## Guide

Read it in order, or open what you need.

| | |
|---|---|
| [Getting started](guide/getting-started.md) | Install, first program, first project, editor |
| [Language basics](guide/basics.md) | Variables, types, text, functions, loops |
| [Structs and enums](guide/structs-enums.md) | Your own types, methods and `match` |
| [Handling errors](guide/errors.md) | `Option`, `Result`, `?` and panics |
| [Collections and text](guide/collections.md) | `Vec`, `Map`, `Set`, sorting, strings |
| [Ownership and safety](guide/ownership.md) | Copies, `move`, loans, `unsafe` |
| [Generics and traits](guide/generics-traits.md) | Code for many types |
| [Closures and iterators](guide/closures-iterators.md) | Functions as values, `iter` |
| [Concurrency](guide/concurrency.md) | Workers, `track`, cancelling, signals |
| [Modules](guide/modules.md) | Programs of several files, the standard library |

## How to

| | |
|---|---|
| [Packages](guide/packages.md) | Use, write and publish packages |
| [Testing](guide/testing.md) | Tests, and running them on GitHub |
| [Calling C](guide/c-interop.md) | C libraries, pointers, shared libraries |
| [Cookbook](guide/cookbook.md) | Files, JSON, HTTP, SQLite, time and more |
| [Making games](guide/gamekit.md) | The GameKit packages |
| [Tools and commands](guide/tools.md) | Every command, option and exit status |
| [Ways to write Train](guide/syntax-styles.md) | Spellings from other languages |
| [Troubleshooting](guide/troubleshooting.md) | Errors and their fixes, common questions |

## Reference

| | |
|---|---|
| [Language specification](SPECIFICATION.md) | The exact rules |
| [Grammar](GRAMMAR.md) | The syntax in EBNF |
| [Railway](RAILWAY.md) | Every function of the standard library |
| [Freight and the Depot](FREIGHT.md) | Manifest, lock file and registry protocol |
| [Diagnostic codes](diagnostics/CODES.md) | Every error code |
| [Platforms](PLATFORMS.md) | What has been tested where |
| [Compatibility](COMPATIBILITY.md) | What stays the same between versions |
| [File types](FILE_TYPES.md) | What each extension means |
| [Known issues](../KNOWN_ISSUES.md) · [Changelog](../CHANGELOG.md) | |

## Working on Train itself

[Contributing](../CONTRIBUTING.md) · [Architecture](ARCHITECTURE.md) ·
[Intrinsics](INTRINSICS.md) · [TIR](TIR.md) · [Decisions](../DECISIONS.md) ·
[Security review](SECURITY_REVIEW.md) ·
[Memory-safety audit](MEMORY_SAFETY_AUDIT.md)
