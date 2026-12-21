# RFC 0004: Raw storage primitives and a mode without the core prelude

- Status: Implemented. Core library code and the move of `String.slice` followed in D-095; the rest of `String`, `Vec` and `Slice` has not moved (see "Implemented scope" and "After D-095")
- Author(s): Train maintainers

## Summary

Add the smallest set of raw memory operations to the language: allocate and
free a block, read and write a byte or a 64-bit word at an address, and copy
bytes between addresses. They are spelled `Raw.name(...)`, are usable only
inside an `unsafe("reason") { ... }` block and only by the core library or
under the explicit unstable switch `--unstable-raw`; everywhere else they are
rejected with a diagnostic. Add `--no-core`, a mode in which the compiler does
not load the core prelude and rejects the constructs that need it.

Both changes exist so that `String`, `Vec` and `Slice` operations can
eventually be written in Train in `core/` instead of inside each compiler. This
RFC also records which parts of those types can move and which cannot yet.

## Motivation

`String`, `Vec<T>` and `Slice<T>` are implemented twice, once per compiler:
`trainc` lowers them to calls into a C runtime (`collections.c`), the
self-hosted compiler to calls into `selfhost/rt/rt.carriage`. That runtime is
already written in Train, but it reaches memory through hand-written LLVM IR
(`tr_peek8`, `tr_poke64`, ... in `mem.ll`) and through `unsafe extern "C"`
declarations of `malloc` and `free`, because the language has no memory
operations of its own (D-066). Nothing a user or the core library writes can
store a byte at an address.

`--no-railway` exists, but the core prelude is always loaded. There is no way
to compile a program against no library at all, which a core library that
holds real code will need for its own tests and for freestanding programs.

## Design

### The primitives

An address is a `u64`. There is no pointer type: the self-hosted runtime
already treats addresses as integers (D-066), an integer needs no new rules in
the two checkers and four code generators, and address arithmetic is then
ordinary checked `u64` arithmetic, which panics on overflow instead of
wrapping.

| Call | Result | Meaning |
|---|---|---|
| `Raw.alloc(bytes: u64)` | `u64` | Address of a new block of at least `bytes` bytes (one byte when `bytes` is 0), every byte zero, aligned for any 64-bit word. Panics with `allocation failed` when memory is exhausted |
| `Raw.free(addr: u64)` | unit | Releases a block returned by `Raw.alloc` |
| `Raw.read8(addr: u64)` | `u8` | The byte at `addr` |
| `Raw.write8(addr: u64, value: u8)` | unit | Stores a byte |
| `Raw.read64(addr: u64)` | `u64` | The 64-bit word at `addr` in the machine's byte order |
| `Raw.write64(addr: u64, value: u64)` | unit | Stores a 64-bit word |
| `Raw.copy(to: u64, from: u64, bytes: u64)` | unit | Copies `bytes` bytes; the ranges may overlap |

`Raw` is a built-in namespace, not a type and not a value. `Raw.name(...)` is
parsed by the existing method-call production, so there is no new syntax and
the formatter, linter and language server need no change. A local variable,
type or boarded module named `Raw` shadows the namespace, so existing programs
keep their meaning.

Arguments are evaluated left to right and type-checked like the arguments of
any function. An integer literal argument takes the parameter's type.

### Who may call them

1. Inside an `unsafe("reason") { ... }` block only. Outside one the call is
   `T0083`, the diagnostic every unsafe call gets.
2. Only in the core library, or when the compiler was started with
   `--unstable-raw`. Otherwise the call is `T0090` ("raw storage primitive
   `Raw.alloc` is reserved for the core library"). The check does not depend on
   `unsafe`: an `unsafe` block alone never unlocks the primitives.
3. An unknown name (`Raw.grow`) is `T0039`, a wrong argument count `T0023`, a
   wrong argument type `T0021`, as for built-in methods.

`--unstable-raw` is a compiler switch, not something source text can turn on.
A package cannot enable it for itself; the person who runs the compiler does.
The project tools (`train build`) do not pass it.

### What the caller promises

The compiler checks the types of the arguments and nothing else. Inside the
`unsafe` block the author is responsible for:

- reading and writing only inside a live block from `Raw.alloc`;
- freeing a block once, and not using it afterwards;
- reading or writing a word only at an address that is a multiple of 8
  (blocks from `Raw.alloc` are);
- not letting an address escape to code that outlives the block.

Breaking these is undefined behaviour, exactly as for a wrong `extern "C"`
call. Blocks are not tracked by ownership checking and are not freed
automatically: a block that is not freed leaks. The self-hosted runtime counts
live blocks with its boxes, so `TRAIN_STATS` shows a leaked block as `boxes=1`.

### Sizes and alignments of a generic `T`: not included

Reading and writing a value of an arbitrary type `T` through an address, and
`size_of`/`align_of` for it, are deliberately left out of this version:

- The two compilers lay values out differently. `trainc` flattens a struct
  into 8-byte cells in a buffer; the self-hosted backend keeps aggregates in
  heap boxes and stores one word per element. A `size_of<T>` that programs can
  observe would differ between them, and every test must behave identically.
- `trainc` frees buffers by tracing from live locals (`collections.c`). A
  `String` or `Vec` written into a raw block is invisible to that trace, so it
  would be freed while the block still names it. The self-hosted runtime uses
  handles with generated copy and drop code instead, and would free it twice
  or never. There is no single rule that is sound in both.

Fixed-width integers have the same representation everywhere, so only they
are offered. Typed access can be added once both compilers share one ownership
model for heap values (see "What can move to the core library").

### The mode without the core prelude

`--no-core` (in `trainc` and `trainself`):

- The core library is not located, its manifest is not checked and
  `prelude.carriage` is not read. `--core` and `TRAIN_CORE` are ignored.
- `Option` and `Result` are therefore not declared. A program may declare its
  own types with those names, as it always could; `?` and `for x in iter(v)`
  then use the program's types.
- Any use of the name `Option` or `Result` that the carriage does not declare
  itself is `T0091` ("`Result` is declared by the core library, which
  `--no-core` leaves out"). This covers types, expressions, patterns, `?`
  (which expands to a `match` on `Result`) and `iter(...)` loops (which match
  on `Option`). When a program has `T0091` errors only they are reported: the
  follow-on errors of a missing type are noise.
- Everything else is unchanged. Ownership, borrowing, bounds checks, overflow
  checks and `unsafe` rules are compiler rules and do not depend on the
  prelude. The mode removes declarations; it adds no capability.

Without the flag nothing changes: the prelude is loaded exactly as before.

## Safety and soundness impact

Safe code is unaffected. A program that never writes `Raw.` compiles to the
same code as before, and a program that does is rejected unless it is the core
library or the compiler was told `--unstable-raw`, and then only inside
`unsafe`. The primitives are as dangerous as `unsafe extern "C" fn memcpy`,
which the language already allows anyone to declare; they add no power that an
`unsafe` block did not already have, and they narrow who can use it.

`String`, `Vec` and `Slice` values keep their checked ownership: the
primitives do not take or return those types, so there is no way to forge one
or to reach its buffer.

`--no-core` cannot make a program unsound. It removes two enum declarations
and reports the constructs that needed them.

## What can move to the core library

Investigated for this RFC; none of it was implemented with it. Points 1 and
part of 3 were done later (D-095, see "After D-095" at the end).

Three things stand between the primitives and a `String` written in Train:

1. **Core code cannot run yet.** In both compilers the prelude contributes
   only `pub` enums and structs. Functions and `impl` blocks in it are
   ignored (`trainc`) or not spliced into the program (self-hosted). Core needs
   to become a module whose functions are compiled into every program and
   whose `impl String { ... }` methods are found by method lookup.
2. **The buffer's owner is the compiler.** Copying a `String` copies its
   contents (value semantics); dropping it frees the buffer. `trainc` does
   this with shared marks and frame sweeps, the self-hosted compiler with
   handles and generated copy/drop code. A struct holding a raw address has
   neither: it would alias on copy and leak on drop. Moving the storage needs
   user-defined copy and drop hooks (*Proposed* since Phase 4) and one
   ownership model in both compilers.
3. **Operations can move before storage does.** With (1) done, the bodies of
   `String.push` (UTF-8 encoding), `String.slice` (bounds and boundary
   checks), `Vec.pop`, `Vec.slice` and `Vec.from` can be Train code over a few
   "raw parts" intrinsics of the compiler-owned buffer (address of the data,
   length, reserve, set length) plus `Raw.read8`/`Raw.copy`. The buffer, its
   copy and its drop stay intrinsics. Panic messages need a core-only `panic`
   primitive, since `assert` adds a location.

What must stay an intrinsic in any case: literals and interpolation,
indexing syntax and its bounds check, `for` over a collection, copy and drop
of the buffers, and `Slice` as a compiler-tracked loan.

## Alternatives

- **A `RawPtr` type.** Safer to read, but a new type must be handled in every
  match over types in two checkers, three code generators, the task rules and
  the printing rules, and gains nothing over `u64` while the primitives are
  confined to `unsafe` core code.
- **Generic `Raw.read<T>`/`Raw.write<T>`.** Rejected for now for the soundness
  reasons above; also needs call-site type arguments, which the grammar lacks.
- **16- and 32-bit accessors.** Not needed by the runtime (`rt.carriage` uses
  bytes and words only); easy to add later.
- **`extern "C"` declarations of `malloc` in core.** Works today in the
  self-hosted runtime, but cannot read or write memory, ties core to a C
  library, and offers no place to restrict use to core.
- **An in-source opt-in (attribute) instead of a compiler switch.** A package
  could then grant itself the primitives. The switch keeps the decision with
  whoever builds the program.
- **A no-core mode that silently lacks `Option`.** That is what pointing
  `--core` at an empty prelude gives today: a cascade of "cannot find" errors
  that differ between the compilers. An explicit flag with its own diagnostic
  is clearer.

## Unresolved questions

- Whether `--unstable-raw` should exist once the core library holds the
  collection code, or be limited to the compiler's own tests.
- Typed access and `size_of`/`align_of`, which wait for a shared ownership
  model (above).
- Whether the project tools should accept `--no-core`.

## Implemented scope

Implemented in both compilers (`trainc` and the self-hosted `trainself`):

- The seven primitives, their checks (`T0090`, `T0083`, `T0039`, `T0023`,
  `T0021`) and `--unstable-raw`. Specification section 9.5.
- `--no-core` and `T0091`. Specification section 9.6.
- Tests: `tests/compile-fail/raw_reserved*`, `tests/run-pass/raw_name_shadowed`
  and the cases under `tests/modes/`, run by `crates/locomotive/tests/modes.rs`
  on both compilers (identical diagnostics, same output and panics, no leaked
  block).

Not implemented with this RFC (as first merged, D-093):

- Nothing had moved into `core/`, and core code was not compiled.
- Typed access, `size_of` and `align_of`.
- The project tools (`train`, Rust and Train versions) accept neither switch.

## After D-095

Implemented in both compilers:

- **Core code runs.** Functions and inherent `impl` blocks of the core
  library are checked and compiled into the programs that reach them;
  `impl String` is allowed in core; the rule that core may use the primitives
  without the switch is now exercised (`tests/core/`). Specification 9.7.
- **Method lookup on built-in types.** The compiler's operations come first
  and a core library cannot redefine one (`T0092`). This RFC's draft left the
  interaction open; the alternative, letting core override a built-in, was
  rejected because a call would then change meaning with the core library in
  use, and a checked operation could be replaced by an unchecked one.
- **Three more primitives**, amending "The primitives" above:
  `Raw.panic("literal")` (the core-only panic this RFC asked for; not unsafe),
  `Raw.string_addr(s)` and `Raw.string_from(addr, bytes)`. The draft's "raw
  parts" list (address, length, reserve, set length) shrank to these two: the
  length is `len`, and nothing that moved needs to grow a buffer.
- **`String.slice` is Train code** in `core/prelude.carriage`; the built-in is
  removed from both compilers and both runtimes. Messages and exit status are
  unchanged.

Not moved, and why:

- `String.push`, `String.push_str`: they grow the buffer in place. That needs
  an intrinsic that takes the string as a place and returns the address of
  the new bytes (`trainc`: a `MutIntrinsic` and a new `train_collection` op
  that returns both the possibly moved buffer and the address; self-hosted: a
  runtime function over the handle). It is one more intrinsic per compiler to
  replace two, the bytes written after it are unchecked, and `push` is the
  hottest string operation. Not done.
- `String.new`, `String.from`, `String.len`: each is the buffer itself.
- `Vec` and `Slice`: `impl<T> Vec<T>` is not accepted in core. Elements have a
  different layout in the two compilers and there is no typed read or write
  of a `T`; `Vec.pop` would need to move an element out without copying or
  dropping it; `Vec.from` takes an array of any length; `Vec.slice` and
  `Slice.len` are the loan itself.

### What unifying the ownership models would take (not attempted)

Moving the storage, not only operations, means `String` becomes a Train
struct around a raw block. That needs, in this order:

1. One model of ownership in both compilers. Today `trainc` copies lazily
   (shared marks, clone on write) and frees by tracing frames; the self-hosted
   compiler copies eagerly and frees with generated drop calls. A struct
   with a user-written drop needs a defined moment of destruction, which the
   tracing model does not have: `trainc` would have to adopt scope-exit drops
   (it has the liveness analysis for cleanup points, but not move tracking
   that says which value owns a block after `let b = a`).
2. Copy and drop hooks in the language (*Proposed* since Phase 4): a way for a
   type to say what copying and dropping it does, checked so that the hooks
   cannot be called directly and run exactly once per value. Every place the
   compilers copy or discard a value has to call them: assignment, argument
   passing, returns, element reads, struct and enum fields, `Vec` elements,
   closures' captures, task arguments, panics.
3. Typed raw access and `size_of`/`align_of`, so `Vec<T>` can store a `T`,
   with element copy and drop going through (2).
4. Literals, interpolation, `==`, `say`, indexing and `for` still need the
   compiler to know the type: they would call core functions by a fixed name
   (lang items), which is a new kind of coupling to specify.
5. A performance plan for `trainc`, which does not inline: every operation
   becomes a call (measured for `slice` in D-095).

Each step changes observable costs and some change semantics (when a value
dies). None of it is started.

See docs/INTRINSICS.md for what remains a compiler built-in.
