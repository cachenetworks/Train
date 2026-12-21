# Phase 4 memory-safety audit

Reviewed on 2026-12-17. This is an implementation review and targeted
dynamic testing of the single-threaded compiler and collection runtime.
Independent review and formal verification remain outstanding.

## Findings and invariants

| Area | Finding and response | Evidence |
| --- | --- | --- |
| Transfers | A straight-line check misses branch joins and repeated loop iterations. The TIR worklist unions moved sets at reachable joins. Only a whole write restores availability. Reads freeze a snapshot before later argument evaluation. | `move_branch`, `move_loop`, `move_projected`, `move_read`, TIR unit tests |
| Loans | Name-based checks can lose an active loan on shadowing. Loans track local IDs through the whole declaring block. An alias compiles to its owner's storage. Value contexts copy data. Mutating receivers reserve the owner while evaluating arguments. | `loan_*`, `move_borrowed`, `ownership` |
| Authority | Bare blocks and unguarded unsafe calls are rejected. Safety reasons authorize calls locally. Transfers remain checked inside the boundary. | `unsafe_call`, `unsafe_reason`, `unsafe_move`, existing bare-block tests |
| Heap lifetime | Process-lifetime buffers accumulated even after a return. Each heap-using function now records its allocation boundary. A backward fixed point computes live locals at scope cleanup and jumps. Projected writes preserve the whole base. Results and mutable receiver values are roots on return. | `ownership`, `lifetimes`, TIR back-edge test |
| Nested buffers | A shallow free would lose string and vector payloads. An iterative worklist follows exact addresses in the current allocation list. It never dereferences an arbitrary candidate. Strings have no child cells. Vector cells use eight bytes and narrow writes into new buffers initialize the padding. | `runtime_ownership.c`, `collections`, `lifetimes` |
| In-place updates | Updating a buffer that another value still names would break value semantics. Every copy of a pointer-holding value (`let`, struct and enum construction, arrays, by-value arguments, closure captures, pushed elements, cloned and sliced buffers) marks the named buffers shared through an address index, which never dereferences a candidate. Push, pop and element writes update a buffer in place only when it is unshared; otherwise they work on a clone, and the clone's inner buffers become shared. A `&mut self` receiver is not marked, because it is written back; its path is made unique before the call. | `runtime_ownership.c`, `value_semantics`, `collections` |
| Bounds and arithmetic | The allocator checks count times width plus header. Append checks addition. Index and slice operations check lengths before computing a pointer. Empty pop and invalid UTF-8 boundaries panic. | `vector_index`, `vector_pop`, `string_boundary` |

Frames are numbered by depth, and each buffer record carries the depth of
the frame that frees it. A buffer never holds a pointer to a buffer of a
newer frame: when a pointer is stored into a buffer in place (a push or an
element write), the runtime moves every newer buffer it reaches into that
buffer's frame. This lets a frame's sweep stop at the frame boundary. On
return the survivors pass to the caller's frame. Sweeps are paced by bytes
allocated, and a skipped sweep only delays a free. Escape through raw
pointers, foreign calls, or shared mutable globals would invalidate these
assumptions.

## Reproduction and results

Run from the repository root with a Linux x86-64 C compiler and sanitizer
libraries, either natively or in WSL on Windows.

```sh
cargo fmt --check
cargo clippy --all-targets -- -D warnings
cargo test
cargo build --bin trainc
python scripts/check_ownership.py
```

The Windows workspace suite passed. Under Debian WSL the runtime harness
checked 10,000 cleanup cycles, child retention, caller isolation and an
empty final allocation list. The three Train fixtures ran in both debug
and release profiles and matched expected output. No AddressSanitizer,
LeakSanitizer or UndefinedBehaviorSanitizer diagnostic was observed.

## Limits

- Sanitizer instrumentation covers the C runtime. Cranelift-generated
  loads and stores are outside that instrumentation.
- Root discovery is conservative. An integer matching a buffer address
  can delay reclamation. Searching the allocation list per candidate cell
  can be expensive. Normal entry-point return releases the remaining list.
- Checks apply to whole named locals. Generic move analysis runs on
  instantiated bodies. Non-lexical loans, escaping references, partial
  moves and user-defined destructors remain *Proposed*.
- Panic exits without unwinding. At Phase 4 the allocation list assumed
  one thread; the Phase 5 changes below supersede that assumption.

## Phase 5 follow-up (2026-12-17)

- Allocation lists are thread-local. Each worker starts with an empty list
  and its normal return reclaims its frame. Only i64 input/result values
  and typed scalar queue payloads cross the thread boundary.
- Group arguments run before spawning. Generated handles are private and
  each is joined once. The native join synchronizes the result read and
  releases the handle. Queue links and message extraction are protected
  by one mutex; condition waits recheck the selected queue after waking.
- C imports require unsafe reasons. Their ABI and behavior are trusted
  obligations of the caller, so memory safety across arbitrary foreign
  code is not guaranteed.
- The extended `scripts/check_ownership.py` passed under Debian WSL with
  AddressSanitizer, LeakSanitizer and UndefinedBehaviorSanitizer. The native
  harness exercised 100 two-worker groups, 20,000 messages, per-channel FIFO,
  parent/worker allocation isolation and exit cleanup. Six compiled Train
  fixtures (ownership, lifetimes, collections, advanced, tasks, foreign)
  matched expected outputs in both debug and release modes.
- The C runtime is instrumented with ThreadSanitizer. Generated machine code
  is covered by Valgrind's Helgrind and DRD, which instrument whole binaries
  at run time: `scripts/race_check.sh` runs the `tasks` and `tasks_wide`
  fixtures (nested groups, workers in loops, mixed scalar signatures) under
  both tools after a positive control that each tool must flag. Both were
  clean under Debian WSL across five repeated rounds and run in CI. One
  Helgrind report inside glibc's cached-stack reuse in `pthread_create` (no
  Train frames; DRD silent) is suppressed in `scripts/valgrind-glibc.supp`.
  `python scripts/check_concurrency.py --disable-aslr` passed with GCC
  ThreadSanitizer under Debian WSL, including 20 additional rounds with nested
  producers, multiple consumers and exactly-once message delivery. Default
  TSan encountered an unexpected memory mapping; the switch disables ASLR
  for the test process only. No system-wide settings were changed.
- Independent static review verified normal join synchronization, FIFO locking,
  thread-local frame isolation and scalar boundary restrictions. It found that
  concurrent calls to C `exit` could race process-exit handlers. Panic now uses
  `_Exit` throughout; generated messages are written in one operation.
  A simultaneous-worker panic regression exercises both native workers.
- Blocking signals can deadlock, including before a group starts, and queues
  have no capacity limit. TIR independently validates exactly-once task-handle
  joins against worker signatures. General future semantics,
  foreign pointer contracts and formal verification remain outstanding.

## Phase 7

Internal review, 2026-12-19, Windows x86-64 and Debian WSL x86-64.

- The compiler shares immutable native ISA objects by profile. Explicit
  target requests bypass the cache. No source, function context or mutable
  program data is shared between compilations.
- The generated stdout buffer has 65536 bytes and a separate length and
  mode. Before copying, the unsigned incoming length is compared with
  remaining capacity. Overflow flushes and resets the offset. A single
  oversized write bypasses the copy. Worker programs never append to the
  buffer. Terminal output is direct. Foreign calls and panic paths have
  explicit flush tests. Short writes remain a data-loss risk.
- The C ownership and task harnesses and six fixtures in both compilation
  profiles passed ASan, leak detection and UBSan using the release compiler
  with the procedure in scripts/check_ownership.py. These sanitizers
  instrument C code, not the generated machine instructions.
- Running sh scripts/fuzz.sh 10 with an existing corpus completed lex
  (17161), parse (5164), check (2559), compile (2372), fmt (19436) and lint
  (5571) without a crash. Counts include corpus replay. The check and
  compile targets spent their budgets replaying seeds. Additional runs with a smaller starting
  corpus completed 4360 checker and 1501 compiler executions including
  mutations. A separate probe
  with a three-second per-input timeout timed out on generic_recursion.train.
  The normal run completed and the rejection suite verified T0071. These
  bounded checks provide no proof of memory safety.
- Valgrind Memcheck passed all 47 programs on Debian WSL using the
  release trainc and scripts/memcheck.sh. The final run used Git-exported
  fixtures plus output_buffer after Windows line endings and a conversion
  error in the temporary copy caused output mismatches. Panic exits skip
  leak checking by design. No repository expectations were changed.

## Raw storage primitives and `--no-core` (RFC 0004)

Internal review, 2026-12-21, Linux x86-64. No independent review.

- **What was added.** Seven operations on `u64` addresses (`Raw.alloc`,
  `free`, `read8`, `write8`, `read64`, `write64`, `copy`). They are the first
  unchecked memory operations in the language: the compiler checks argument
  types and nothing about the addresses.
- **Who can reach them.** Both checkers reject every `Raw.` call outside the
  core library unless the compiler was started with `--unstable-raw` (`T0090`),
  and reject it outside an `unsafe("reason")` block in any case (`T0083`). The
  first check does not depend on the second, so an `unsafe` block alone unlocks
  nothing. Source text cannot turn the switch on. The core library has no code
  today, so in an ordinary build no program can contain a raw operation; this
  is tested (`tests/compile-fail/raw_reserved*`, every `tests/run-pass` program
  re-checked under the switch in `modes.rs`).
- **Safe code.** Unchanged. `Raw` is a namespace only where no local, type or
  carriage has that name (`tests/run-pass/raw_name_shadowed`), and a program
  without `Raw.` calls lowers exactly as before: the new TIR intrinsic and
  runtime entry points are reached only from a checked `Raw.` call.
- **Collections.** The primitives neither take nor return `String`, `Vec` or
  `Slice`, so they give no way to forge one or to obtain a buffer's address.
  Ownership and borrow checking of values that sit next to an address is
  unchanged (`raw_moves`, `raw_moved_owner` under `tests/modes/unstable-raw`).
- **The collector's assumption.** The Phase 4 text above says that escape
  through raw pointers would invalidate the frame-sweep invariants. That still
  holds and is why the primitives are integer-only: a raw block is not a
  buffer record (`collections.c` ops 20-22 create none), is never scanned, and
  cannot hold a typed collection value. An integer read from a block that
  equals a buffer address is treated like any other integer: it can delay a
  free or cost a clone, never cause a dereference.
- **Undefined behaviour that remains possible under the switch.** Reading or
  writing outside a live block, freeing twice, using a freed block, unaligned
  word access. These are the caller's obligations, as for `extern "C"`.
  Address arithmetic is checked `u64` arithmetic and panics on overflow.
- **Leaks.** Blocks are freed only by `Raw.free`. The self-hosted runtime
  counts live blocks with boxes, so `TRAIN_STATS` reports an unfreed block; the
  run-pass cases must end with none. `trainc` has no such counter. The count is
  per thread: a block allocated in one worker and freed in another is not
  supported.
- **Sanitizers.** Not run on the new paths. `scripts/check_ownership.py`,
  `scripts/memcheck.sh` and the race checks do not compile programs with
  `--unstable-raw`.
- **`--no-core`.** Removes the two prelude declarations and reports uses of
  their names (`T0091`). It adds no operation and disables no check; a program
  accepted under it is also accepted, with the same meaning, without it.
