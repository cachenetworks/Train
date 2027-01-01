; Raw memory and call primitives for the Train runtime (selfhost/rt/rt.carriage).
; This file and one platform file are the only parts of the runtime that are
; not written in Train: Train has no raw pointers, so reading and writing
; memory at an address, calling through a function address, and the runtime's
; one block of global state are provided here. Addresses are i64 values.

; The runtime state is per thread: every task (D-071) has its own string, vector
; and box tables, because only scalars cross between tasks.
@tr_words = internal thread_local global [16 x i64] zeroinitializer

; Address of this thread's 16 zeroed words of runtime state.
define i64 @tr_state() {
  %a = ptrtoint ptr @tr_words to i64
  ret i64 %a
}

; Words shared by every thread (the task runtime's signal queue). The platform
; lock guards them.
@tr_shared_words = internal global [8 x i64] zeroinitializer

define i64 @tr_shared() {
  %a = ptrtoint ptr @tr_shared_words to i64
  ret i64 %a
}

; `base + index * size`, for addresses inside a block. Not checked for overflow:
; the runtime has checked `index` against the block's length before, and the
; block exists, so the sum is an address in it.
define i64 @tr_at(i64 %base, i64 %index, i64 %size) {
  %o = mul i64 %index, %size
  %a = add i64 %base, %o
  ret i64 %a
}

define i64 @tr_peek8(i64 %addr) {
  %p = inttoptr i64 %addr to ptr
  %b = load i8, ptr %p, align 1
  %w = zext i8 %b to i64
  ret i64 %w
}

define void @tr_poke8(i64 %addr, i64 %value) {
  %p = inttoptr i64 %addr to ptr
  %b = trunc i64 %value to i8
  store i8 %b, ptr %p, align 1
  ret void
}

define i64 @tr_peek64(i64 %addr) {
  %p = inttoptr i64 %addr to ptr
  %w = load i64, ptr %p, align 8
  ret i64 %w
}

define void @tr_poke64(i64 %addr, i64 %value) {
  %p = inttoptr i64 %addr to ptr
  store i64 %value, ptr %p, align 8
  ret void
}

; Call `i64 f(i64, i64)` through its address (the element copy hook).
define i64 @tr_call2(i64 %f, i64 %a, i64 %b) {
  %p = inttoptr i64 %f to ptr
  %r = call i64 %p(i64 %a, i64 %b)
  ret i64 %r
}

; Call `void f(i64, i64)` through its address (the element drop hook).
define void @tr_call2v(i64 %f, i64 %a, i64 %b) {
  %p = inttoptr i64 %f to ptr
  call void %p(i64 %a, i64 %b)
  ret void
}

; Unsigned `a / 10` and `a % 10` on a 64-bit pattern, for printing u64.
define i64 @tr_udiv10(i64 %a) {
  %q = udiv i64 %a, 10
  ret i64 %q
}

define i64 @tr_urem10(i64 %a) {
  %r = urem i64 %a, 10
  ret i64 %r
}

; ---- float formatting support ---------------------------------------------
; Floats are bit patterns in an i64. Printing (rt.carriage, push_float) finds
; the shortest "%.Ng" that reads back as the same value, as trainc does; these
; are the pieces Train cannot express.

declare double @strtod(ptr, ptr)

; 0 for an ordinary number, 1 for NaN, 2 for +inf, 3 for -inf.
define i64 @tr_fclass(i64 %bits) {
  %x = bitcast i64 %bits to double
  %nan = fcmp uno double %x, %x
  br i1 %nan, label %isnan, label %notnan
isnan:
  ret i64 1
notnan:
  %pinf = fcmp oeq double %x, 0x7FF0000000000000
  br i1 %pinf, label %ispinf, label %notpinf
ispinf:
  ret i64 2
notpinf:
  %ninf = fcmp oeq double %x, 0xFFF0000000000000
  %r = select i1 %ninf, i64 3, i64 0
  ret i64 %r
}

; The bits of the double equal to the f32 whose bits are the low 32 of `bits`.
define i64 @tr_fwiden(i64 %bits) {
  %lo = trunc i64 %bits to i32
  %f = bitcast i32 %lo to float
  %d = fpext float %f to double
  %r = bitcast double %d to i64
  ret i64 %r
}

; The double `strtod` reads from the NUL-terminated text at `addr`.
define i64 @tr_strtod(i64 %addr) {
  %p = inttoptr i64 %addr to ptr
  %d = call double @strtod(ptr %p, ptr null)
  %r = bitcast double %d to i64
  ret i64 %r
}

; Do two doubles read back the same, as f32s when `single` is nonzero?
define i64 @tr_fsame(i64 %a, i64 %b, i64 %single) {
  %x = bitcast i64 %a to double
  %y = bitcast i64 %b to double
  %x32 = fptrunc double %x to float
  %y32 = fptrunc double %y to float
  %s64 = fcmp oeq double %x, %y
  %s32 = fcmp oeq float %x32, %y32
  %one = icmp ne i64 %single, 0
  %same = select i1 %one, i1 %s32, i1 %s64
  %r = zext i1 %same to i64
  ret i64 %r
}

; Let one thread at a time report a panic. The first caller returns; every other
; caller spins until the first ends the process.
@tr_panic_flag = internal global i64 0

define void @tr_panic_enter() {
entry:
  br label %try
try:
  %r = cmpxchg ptr @tr_panic_flag, i64 0, i64 1 seq_cst seq_cst
  %ok = extractvalue { i64, i1 } %r, 1
  br i1 %ok, label %done, label %try
done:
  ret void
}

; A random number that this process keeps: nobody outside can choose keys that
; `railway.hash` sends to one place. Tasks may ask for it at the same time.
@tr_secret = internal global i64 0
; A thread's own copy, so that only its first use has to be atomic.
@tr_secret_here = internal thread_local global i64 zeroinitializer

declare i64 @tr_random()

define i64 @rt_raw_secret() {
entry:
  %have = load i64, ptr @tr_secret_here, align 8
  %known = icmp ne i64 %have, 0
  br i1 %known, label %done, label %draw
draw:
  %random = call i64 @tr_random()
  %odd = or i64 %random, 1
  %r = cmpxchg ptr @tr_secret, i64 0, i64 %odd seq_cst seq_cst
  %old = extractvalue { i64, i1 } %r, 0
  %first = icmp eq i64 %old, 0
  %kept = select i1 %first, i64 %odd, i64 %old
  store i64 %kept, ptr @tr_secret_here, align 8
  ret i64 %kept
done:
  ret i64 %have
}

; Panic reporting uses only the stable platform error and exit primitives,
; not the private names that either compiler gives its Train functions.
; Share the prefix and panic lock with rt.carriage, and do not allocate.
declare void @tr_err(i64)
declare void @exit(i32)

@tr_vec_prefix_message = private unnamed_addr constant [15 x i8] c"train: panic: \00"
@tr_vec_range_message = private unnamed_addr constant [24 x i8] c"vec handle out of range\00"
@tr_vec_freed_message = private unnamed_addr constant [19 x i8] c"use of a freed Vec\00"
@tr_vec_bounds_message = private unnamed_addr constant [36 x i8] c"index out of bounds: the length is \00"

define internal void @tr_err_text(ptr %text) {
entry:
  br label %next
next:
  %p = phi ptr [ %text, %entry ], [ %following, %byte ]
  %c = load i8, ptr %p, align 1
  %done = icmp eq i8 %c, 0
  br i1 %done, label %end, label %byte
byte:
  %w = zext i8 %c to i64
  call void @tr_err(i64 %w)
  %following = getelementptr i8, ptr %p, i64 1
  br label %next
end:
  ret void
}

; Only the first panicking thread may print. A panic already in progress on
; this thread may print again without waiting on its own flag.
define void @tr_panic_prefix() {
entry:
  %p = getelementptr [16 x i64], ptr @tr_words, i64 0, i64 15
  %reporting = load i64, ptr %p, align 8
  %first = icmp eq i64 %reporting, 0
  br i1 %first, label %lock, label %print
lock:
  store i64 1, ptr %p, align 8
  call void @tr_panic_enter()
  br label %print
print:
  call void @tr_err_text(ptr @tr_vec_prefix_message)
  ret void
}

; A vector length is a nonnegative word; write its decimal digits without
; allocating, most significant first.
define internal void @tr_err_length(i64 %n) noinline {
entry:
  %more = icmp uge i64 %n, 10
  br i1 %more, label %prefix, label %digit
prefix:
  %q = udiv i64 %n, 10
  call void @tr_err_length(i64 %q)
  br label %digit
digit:
  %r = urem i64 %n, 10
  %c = add i64 %r, 48
  call void @tr_err(i64 %c)
  ret void
}

; Cold errors: -1 means that the message has no numeric suffix.
define internal void @tr_vec_panic(ptr %message, i64 %length) noinline noreturn { ; noreturn
entry:
  call void @tr_panic_prefix()
  call void @tr_err_text(ptr %message)
  %number = icmp sge i64 %length, 0
  br i1 %number, label %digits, label %end
digits:
  call void @tr_err_length(i64 %length)
  br label %end
end:
  call void @tr_err(i64 10)
  call void @exit(i32 101)
  unreachable
}

; Hot vector address calculations. A vector slot consists of four words:
; length, capacity (-1 freed, -2 uniform scalar), buffer address or uniform
; scalar word, element kind. The vector
; table address and slot count are runtime state words 5 and 6.

define i64 @tr_vec_slot(i64 %h) {
entry:
  %cp = getelementptr [16 x i64], ptr @tr_words, i64 0, i64 6
  %count = load i64, ptr %cp, align 8
  ; An unsigned comparison rejects negative handles as well.
  %valid = icmp ult i64 %h, %count
  br i1 %valid, label %slot, label %range
slot:
  %tp = getelementptr [16 x i64], ptr @tr_words, i64 0, i64 5
  %table = load i64, ptr %tp, align 8
  %offset = shl i64 %h, 5
  %addr = add i64 %table, %offset
  %o = inttoptr i64 %addr to ptr
  %cap_p = getelementptr i64, ptr %o, i64 1
  %cap = load i64, ptr %cap_p, align 8
  %dead = icmp eq i64 %cap, -1
  br i1 %dead, label %freed, label %live
live:
  ret i64 %addr
range:
  call void @tr_vec_panic(ptr @tr_vec_range_message, i64 -1)
  unreachable
freed:
  call void @tr_vec_panic(ptr @tr_vec_freed_message, i64 -1)
  unreachable
}

; Only called with a live slot. Materializes compressed scalar storage only
; after validating the index.
define i64 @tr_vec_place(i64 %addr, i64 %i) {
entry:
  %o = inttoptr i64 %addr to ptr
  %len = load i64, ptr %o, align 8
  %valid = icmp ult i64 %i, %len
  br i1 %valid, label %element, label %bounds
element:
  %cp = getelementptr i64, ptr %o, i64 1
  %cap = load i64, ptr %cp, align 8
  %uniform = icmp eq i64 %cap, -2
  br i1 %uniform, label %mat, label %address
mat:
  call void @tr_vec_materialize(i64 %addr)
  br label %address
address:
  %bp = getelementptr i64, ptr %o, i64 2
  %buf = load i64, ptr %bp, align 8
  %offset = shl i64 %i, 3
  %place = add i64 %buf, %offset
  ret i64 %place
bounds:
  call void @tr_vec_panic(ptr @tr_vec_bounds_message, i64 %len)
  unreachable
}

; Fixed inline arrays share the existing bounds error and exit code.
define void @tr_array_bounds_panic(i64 %len) noinline noreturn { ; noreturn
entry:
  call void @tr_vec_panic(ptr @tr_vec_bounds_message, i64 %len)
  unreachable
}

; Keep the checked load and store together, without routing the hot path
; through separate Train address and memory wrappers. Reuse both existing
; validations: no pointer is dereferenced until the live slot and index are
; checked. The plain store does not alter ownership metadata.
define i64 @tr_vec_get_word(i64 %h, i64 %i) {
entry:
  %addr = call i64 @tr_vec_slot(i64 %h)
  %o = inttoptr i64 %addr to ptr
  %len = load i64, ptr %o, align 8
  %valid = icmp ult i64 %i, %len
  br i1 %valid, label %element, label %bounds
element:
  %cp = getelementptr i64, ptr %o, i64 1
  %cap = load i64, ptr %cp, align 8
  %bp = getelementptr i64, ptr %o, i64 2
  %buf = load i64, ptr %bp, align 8
  %uniform = icmp eq i64 %cap, -2
  br i1 %uniform, label %constant, label %address
constant:
  ret i64 %buf
address:
  %p = inttoptr i64 %buf to ptr
  %place = getelementptr i64, ptr %p, i64 %i
  %x = load i64, ptr %place, align 8
  ret i64 %x
bounds:
  call void @tr_vec_panic(ptr @tr_vec_bounds_message, i64 %len)
  unreachable
}

define i64 @tr_vec_set_word(i64 %h, i64 %i, i64 %x) {
entry:
  %o = call i64 @tr_vec_slot(i64 %h)
  %place = call i64 @tr_vec_place(i64 %o, i64 %i)
  %p = inttoptr i64 %place to ptr
  store i64 %x, ptr %p, align 8
  ret i64 0
}

; Compressed uniform vectors contain no allocation. Materialize only for
; operations which need element storage. The recorded length was checked
; against i64::MAX/8 when compressed; no growth or overflow here. Copy each
; initialized prefix to the disjoint next prefix, so native and clang both
; use optimized libc memory copying.
declare i64 @malloc(i64)
declare i64 @memcpy(i64, i64, i64)
@tr_alloc_message = private unnamed_addr constant [18 x i8] c"allocation failed\00"
define void @tr_vec_materialize(i64 %addr) noinline {
entry:
  %o = inttoptr i64 %addr to ptr
  %len = load i64, ptr %o, align 8
  %vp = getelementptr i64, ptr %o, i64 2
  %v = load i64, ptr %vp, align 8
  %bytes = shl i64 %len, 3
  %buf = call i64 @malloc(i64 %bytes)
  %null = icmp eq i64 %buf, 0
  br i1 %null, label %fail, label %init
init:
  %p = inttoptr i64 %buf to ptr
  store i64 %v, ptr %p, align 8
  %more = icmp ugt i64 %len, 1
  br i1 %more, label %loop, label %done
loop:
  %filled = phi i64 [1, %init], [%next, %loop]
  %left = sub i64 %len, %filled
  %small = icmp ult i64 %left, %filled
  %part = select i1 %small, i64 %left, i64 %filled
  %off = shl i64 %filled, 3
  %dst = add i64 %buf, %off
  %size = shl i64 %part, 3
  call i64 @memcpy(i64 %dst, i64 %buf, i64 %size)
  %next = add i64 %filled, %part
  %end = icmp eq i64 %next, %len
  br i1 %end, label %done, label %loop
done:
  %cp = getelementptr i64, ptr %o, i64 1
  store i64 %buf, ptr %vp, align 8
  store i64 %len, ptr %cp, align 8
  ret void
fail:
  call void @tr_vec_panic(ptr @tr_alloc_message, i64 -1)
  unreachable
}

; Compare an initialized nonempty word buffer to a virtual uniform sequence.
; Fill a small fixed stack chunk once, then use optimized libc comparisons
; over live elements in bounded chunks. No read past the actual length, and
; a mismatch can exit immediately instead of scanning later chunks.
declare i32 @memcmp(i64, i64, i64)
define i64 @tr_vec_all_equal(i64 %addr, i64 %x, i64 %n) {
entry:
  %p = alloca [128 x i64], align 8
  %base = ptrtoint ptr %p to i64
  %small = icmp ult i64 %n, 128
  %count = select i1 %small, i64 %n, i64 128
  br label %fill
fill:
  %i = phi i64 [0, %entry], [%i_next, %fill]
  %at = getelementptr i64, ptr %p, i64 %i
  store i64 %x, ptr %at, align 8
  %i_next = add i64 %i, 1
  %filled = icmp eq i64 %i_next, %count
  br i1 %filled, label %compare, label %fill
compare:
  %offset = phi i64 [0, %fill], [%next, %continue]
  %left = sub i64 %n, %offset
  %partial = icmp ult i64 %left, %count
  %words = select i1 %partial, i64 %left, i64 %count
  %off = shl i64 %offset, 3
  %src = add i64 %addr, %off
  %size = shl i64 %words, 3
  %same = call i32 @memcmp(i64 %src, i64 %base, i64 %size)
  %eq = icmp eq i32 %same, 0
  br i1 %eq, label %continue, label %different
continue:
  %next = add i64 %offset, %words
  %end = icmp eq i64 %next, %n
  br i1 %end, label %equal, label %compare
different:
  ret i64 0
equal:
  ret i64 1
}

; String slots consist of length, capacity (-1 when freed), and data address.
@tr_str_range_message = private unnamed_addr constant [27 x i8] c"string handle out of range\00"
@tr_str_freed_message = private unnamed_addr constant [22 x i8] c"use of a freed String\00"

define i64 @tr_str_slot(i64 %h) {
entry:
  %countp = getelementptr [16 x i64], ptr @tr_words, i64 0, i64 1
  %count = load i64, ptr %countp, align 8
  %valid = icmp ult i64 %h, %count
  br i1 %valid, label %slot, label %range
slot:
  %tablep = getelementptr [16 x i64], ptr @tr_words, i64 0, i64 0
  %table = load i64, ptr %tablep, align 8
  %offset = mul i64 %h, 24
  %addr = add i64 %table, %offset
  %o = inttoptr i64 %addr to ptr
  %capp = getelementptr i64, ptr %o, i64 1
  %cap = load i64, ptr %capp, align 8
  %dead = icmp eq i64 %cap, -1
  br i1 %dead, label %freed, label %live
live:
  ret i64 %addr
range:
  call void @tr_vec_panic(ptr @tr_str_range_message, i64 -1)
  unreachable
freed:
  call void @tr_vec_panic(ptr @tr_str_freed_message, i64 -1)
  unreachable
}

; Checked byte access to a borrowed live String. A successful unsigned
; index comparison proves buf + i is within the allocated byte buffer
; (len <= capacity). No raw address escapes, and no second slot lookup.
@tr_str_byte_bounds_message = private unnamed_addr constant [25 x i8] c"byte index out of bounds\00"

define i64 @rt_raw_string_byte(i64 %h, i64 %i) {
entry:
  %slot = call i64 @tr_str_slot(i64 %h)
  %o = inttoptr i64 %slot to ptr
  %len = load i64, ptr %o, align 8
  %valid = icmp ult i64 %i, %len
  br i1 %valid, label %read, label %bounds
read:
  %bufp = getelementptr i64, ptr %o, i64 2
  %buf = load i64, ptr %bufp, align 8
  %data = inttoptr i64 %buf to ptr
  %at = getelementptr i8, ptr %data, i64 %i
  %byte = load i8, ptr %at, align 1
  %result = zext i8 %byte to i64
  ret i64 %result
bounds:
  call void @tr_vec_panic(ptr @tr_str_byte_bounds_message, i64 -1)
  unreachable
}

; Encode a non-ASCII scalar into exactly 2, 3 or 4 already-reserved bytes.
; The caller has selected the width and checked capacity. Shift/mask avoids
; calling the checked integer division/remainder runtime for UTF-8 bitfields.
define void @tr_utf8_write(i64 %addr, i64 %c, i64 %width) {
entry:
  %p = inttoptr i64 %addr to ptr
  %two = icmp eq i64 %width, 2
  br i1 %two, label %w2, label %larger
w2:
  %hi2 = lshr i64 %c, 6
  %a2 = add i64 %hi2, 192
  %b2 = trunc i64 %a2 to i8
  store i8 %b2, ptr %p, align 1
  br label %last
larger:
  %three = icmp eq i64 %width, 3
  br i1 %three, label %w3, label %w4
w3:
  %hi3 = lshr i64 %c, 12
  %a3 = add i64 %hi3, 224
  %b3 = trunc i64 %a3 to i8
  store i8 %b3, ptr %p, align 1
  br label %mid
w4:
  %hi4 = lshr i64 %c, 18
  %a4 = add i64 %hi4, 240
  %b4 = trunc i64 %a4 to i8
  store i8 %b4, ptr %p, align 1
  %m4s = lshr i64 %c, 12
  %m4m = and i64 %m4s, 63
  %m4 = or i64 %m4m, 128
  %m4b = trunc i64 %m4 to i8
  %p1 = getelementptr i8, ptr %p, i64 1
  store i8 %m4b, ptr %p1, align 1
  br label %mid
mid:
  %mids = lshr i64 %c, 6
  %midm = and i64 %mids, 63
  %midv = or i64 %midm, 128
  %midb = trunc i64 %midv to i8
  %mi = sub i64 %width, 2
  %mp = getelementptr i8, ptr %p, i64 %mi
  store i8 %midb, ptr %mp, align 1
  br label %last
last:
  %lo = and i64 %c, 63
  %tail = or i64 %lo, 128
  %tailb = trunc i64 %tail to i8
  %li = sub i64 %width, 1
  %lp = getelementptr i8, ptr %p, i64 %li
  store i8 %tailb, ptr %lp, align 1
  ret void
}

; Fast path for character appends. The live slot has nonnegative len <= cap;
; comparing remaining capacity before adding width also excludes overflow.
; On a full buffer, leave it untouched and defer growth to the Train runtime.
define i64 @tr_str_try_append_char(i64 %h, i64 %c) {
entry:
  %slot = call i64 @tr_str_slot(i64 %h)
  %o = inttoptr i64 %slot to ptr
  %len = load i64, ptr %o, align 8
  %capp = getelementptr i64, ptr %o, i64 1
  %cap = load i64, ptr %capp, align 8
  %ascii = icmp slt i64 %c, 128
  %below2 = icmp slt i64 %c, 2048
  %below3 = icmp slt i64 %c, 65536
  %wide = select i1 %below3, i64 3, i64 4
  %multi = select i1 %below2, i64 2, i64 %wide
  %width = select i1 %ascii, i64 1, i64 %multi
  %remain = sub i64 %cap, %len
  %fits = icmp uge i64 %remain, %width
  br i1 %fits, label %append, label %grow
append:
  %bufp = getelementptr i64, ptr %o, i64 2
  %buf = load i64, ptr %bufp, align 8
  %addr = add i64 %buf, %len
  br i1 %ascii, label %one, label %many
one:
  %ptr = inttoptr i64 %addr to ptr
  %byte = trunc i64 %c to i8
  store i8 %byte, ptr %ptr, align 1
  br label %done
many:
  call void @tr_utf8_write(i64 %addr, i64 %c, i64 %width)
  br label %done
done:
  %newlen = add i64 %len, %width
  store i64 %newlen, ptr %o, align 8
  ret i64 1
grow:
  ret i64 0
}

; A bounded compiler-generated immutable UTF-8 run. Like the scalar
; append fast path, validate the live slot and capacity before any write.
; The source is a constant with exactly n meaningful bytes. Copy whole
; unaligned words then an exact 4/2/1 tail: no speculative overread/write.
; Clang folds the constant width after inlining. Native keeps the same
; bounds and uses the counted copy without repeated runtime calls.
declare i64 @rt_str_push_bytes(i64, i64, i64)

define i64 @rt_str_push_const_run(i64 %h, i64 %from, i64 %n) {
entry:
  %slot = call i64 @tr_str_slot(i64 %h)
  %o = inttoptr i64 %slot to ptr
  %len = load i64, ptr %o, align 8
  %capp = getelementptr i64, ptr %o, i64 1
  %cap = load i64, ptr %capp, align 8
  %remain = sub i64 %cap, %len
  %positive = icmp sgt i64 %n, 0
  %bounded = icmp ule i64 %n, 256
  %valid = and i1 %positive, %bounded
  %fits = icmp uge i64 %remain, %n
  %fast = and i1 %valid, %fits
  br i1 %fast, label %copy, label %fallback
fallback:
  %result = call i64 @rt_str_push_bytes(i64 %h, i64 %from, i64 %n)
  ret i64 %result
copy:
  %src = inttoptr i64 %from to ptr
  %bufp = getelementptr i64, ptr %o, i64 2
  %buf = load i64, ptr %bufp, align 8
  %addr = add i64 %buf, %len
  %dst = inttoptr i64 %addr to ptr
  br label %words
words:
  %offset = phi i64 [ 0, %copy ], [ %next, %word ]
  %left = sub i64 %n, %offset
  %whole = icmp uge i64 %left, 8
  br i1 %whole, label %word, label %tail4
word:
  %sp = getelementptr i8, ptr %src, i64 %offset
  %dp = getelementptr i8, ptr %dst, i64 %offset
  %data = load i64, ptr %sp, align 1
  store i64 %data, ptr %dp, align 1
  %next = add i64 %offset, 8
  br label %words
tail4:
  %four = icmp uge i64 %left, 4
  br i1 %four, label %copy4, label %tail2
copy4:
  %sp4 = getelementptr i8, ptr %src, i64 %offset
  %dp4 = getelementptr i8, ptr %dst, i64 %offset
  %data4 = load i32, ptr %sp4, align 1
  store i32 %data4, ptr %dp4, align 1
  %next4 = add i64 %offset, 4
  br label %tail2
tail2:
  %off2 = phi i64 [ %offset, %tail4 ], [ %next4, %copy4 ]
  %left2 = sub i64 %n, %off2
  %two = icmp uge i64 %left2, 2
  br i1 %two, label %copy2, label %tail1
copy2:
  %sp2 = getelementptr i8, ptr %src, i64 %off2
  %dp2 = getelementptr i8, ptr %dst, i64 %off2
  %data2 = load i16, ptr %sp2, align 1
  store i16 %data2, ptr %dp2, align 1
  %next2 = add i64 %off2, 2
  br label %tail1
tail1:
  %off1 = phi i64 [ %off2, %tail2 ], [ %next2, %copy2 ]
  %one = icmp ult i64 %off1, %n
  br i1 %one, label %copy1, label %done
copy1:
  %sp1 = getelementptr i8, ptr %src, i64 %off1
  %dp1 = getelementptr i8, ptr %dst, i64 %off1
  %data1 = load i8, ptr %sp1, align 1
  store i8 %data1, ptr %dp1, align 1
  br label %done
done:
  %newlen = add i64 %len, %n
  store i64 %newlen, ptr %o, align 8
  ret i64 0
}

; Write an ASCII pair from a bounded index, preserving byte order even on
; a big-endian target: the 16-bit value is loaded and stored in native order.
@tr_decimal_pairs = private unnamed_addr constant [200 x i8] c"00010203040506070809101112131415161718192021222324252627282930313233343536373839404142434445464748495051525354555657585960616263646566676869707172737475767778798081828384858687888990919293949596979899"

define internal void @tr_decimal_pair(ptr %out, i64 %pair) {
entry:
  %offset = shl i64 %pair, 1
  %src = getelementptr [200 x i8], ptr @tr_decimal_pairs, i64 0, i64 %offset
  %digits = load i16, ptr %src, align 1
  store i16 %digits, ptr %out, align 1
  ret void
}

; Decimal magnitude is nonpositive, including i64::MIN. The caller has
; reserved its exact width and handled the sign and any separately saved
; last unsigned digit. A base-10000 quotient produces four padded digits at
; once; the leading chunk is written with its exact width. Every table index
; is the magnitude of a remainder below 100 (or a leading number below 100).
; Division by positive constants cannot trap or overflow.
define void @tr_decimal_write(i64 %data, i64 %end, i64 %initial) {
entry:
  %p = inttoptr i64 %data to ptr
  br label %chunks
chunks:
  %v = phi i64 [ %initial, %entry ], [ %next, %four ]
  %cursor = phi i64 [ %end, %entry ], [ %at4, %four ]
  %large = icmp sle i64 %v, -10000
  br i1 %large, label %four, label %tail
four:
  ; Positive divisor, truncated quotient: q*d is in the signed input's
  ; range, and subtracting it leaves a nonpositive remainder of width < 10000.
  %next = sdiv i64 %v, 10000
  %chunk_floor = mul i64 %next, 10000
  %r = sub i64 %v, %chunk_floor
  %abs = sub i64 0, %r
  %hi = udiv i64 %abs, 100
  %pair_floor = mul i64 %hi, 100
  %lo = sub i64 %abs, %pair_floor
  %at4 = sub i64 %cursor, 4
  %at2 = sub i64 %cursor, 2
  %p4 = getelementptr i8, ptr %p, i64 %at4
  %p2 = getelementptr i8, ptr %p, i64 %at2
  call void @tr_decimal_pair(ptr %p4, i64 %hi)
  call void @tr_decimal_pair(ptr %p2, i64 %lo)
  br label %chunks
tail:
  %mag = sub i64 0, %v
  %has_pair = icmp uge i64 %mag, 100
  br i1 %has_pair, label %last_pair, label %leading
last_pair:
  %top_pair = udiv i64 %mag, 100
  %tail_floor = mul i64 %top_pair, 100
  %low_pair = sub i64 %mag, %tail_floor
  %last2 = sub i64 %cursor, 2
  %p_last2 = getelementptr i8, ptr %p, i64 %last2
  call void @tr_decimal_pair(ptr %p_last2, i64 %low_pair)
  br label %leading
leading:
  %top = phi i64 [ %mag, %tail ], [ %top_pair, %last_pair ]
  %top_end = phi i64 [ %cursor, %tail ], [ %last2, %last_pair ]
  %two = icmp uge i64 %top, 10
  br i1 %two, label %leading_pair, label %one
leading_pair:
  %top2 = sub i64 %top_end, 2
  %p_top2 = getelementptr i8, ptr %p, i64 %top2
  call void @tr_decimal_pair(ptr %p_top2, i64 %top)
  ret void
one:
  %digit = add i64 %top, 48
  %byte = trunc i64 %digit to i8
  %at = sub i64 %top_end, 1
  %ptr = getelementptr i8, ptr %p, i64 %at
  store i8 %byte, ptr %ptr, align 1
  ret void
}

; Keep at most one small string-buffer allocation per thread. The buffer has
; exactly one owner: a live slot or this cache. Cached bytes are never exposed
; via a stale slot, and taking the buffer initializes the new string's len to
; zero. The caller clears the cache at worker, export, and process teardown.
@tr_str_cache = internal thread_local global [2 x i64] zeroinitializer
; Checked once per thread; detectors can request normal allocator semantics.
@tr_str_cache_mode = internal thread_local global i64 zeroinitializer
@tr_str_nocache_name = private unnamed_addr constant [14 x i8] c"TRAIN_NOCACHE\00"
declare ptr @getenv(ptr)

define i64 @tr_str_cache_enabled() {
entry:
  %mode = load i64, ptr @tr_str_cache_mode, align 8
  %unknown = icmp eq i64 %mode, 0
  br i1 %unknown, label %query, label %known
query:
  %v = call ptr @getenv(ptr @tr_str_nocache_name)
  %unset = icmp eq ptr %v, null
  %new = select i1 %unset, i64 1, i64 -1
  store i64 %new, ptr @tr_str_cache_mode, align 8
  br label %known
known:
  %current = phi i64 [ %mode, %entry ], [ %new, %query ]
  %enabled = icmp eq i64 %current, 1
  %result = zext i1 %enabled to i64
  ret i64 %result
}

define void @tr_str_cache_take(i64 %addr) {
entry:
  %capaddr = getelementptr [2 x i64], ptr @tr_str_cache, i64 0, i64 0
  %bufaddr = getelementptr [2 x i64], ptr @tr_str_cache, i64 0, i64 1
  %cap = load i64, ptr %capaddr, align 8
  %buf = load i64, ptr %bufaddr, align 8
  %slot = inttoptr i64 %addr to ptr
  %slotcap = getelementptr i64, ptr %slot, i64 1
  %slotbuf = getelementptr i64, ptr %slot, i64 2
  store i64 0, ptr %slot, align 8
  store i64 %cap, ptr %slotcap, align 8
  store i64 %buf, ptr %slotbuf, align 8
  store i64 0, ptr %capaddr, align 8
  store i64 0, ptr %bufaddr, align 8
  ret void
}

define i64 @tr_str_cache_put(i64 %cap, i64 %buf) {
entry:
  %capaddr = getelementptr [2 x i64], ptr @tr_str_cache, i64 0, i64 0
  %current = load i64, ptr %capaddr, align 8
  %empty = icmp eq i64 %current, 0
  %positive = icmp sgt i64 %cap, 0
  %small = icmp ule i64 %cap, 4096
  %eligible = and i1 %positive, %small
  %fits = and i1 %empty, %eligible
  br i1 %fits, label %mode, label %skip
mode:
  %allowed = call i64 @tr_str_cache_enabled()
  %enabled = icmp ne i64 %allowed, 0
  br i1 %enabled, label %cache, label %skip
cache:
  %bufaddr = getelementptr [2 x i64], ptr @tr_str_cache, i64 0, i64 1
  store i64 %cap, ptr %capaddr, align 8
  store i64 %buf, ptr %bufaddr, align 8
  ret i64 1
skip:
  ret i64 0
}

define i64 @tr_str_cache_clear() {
entry:
  %capaddr = getelementptr [2 x i64], ptr @tr_str_cache, i64 0, i64 0
  %bufaddr = getelementptr [2 x i64], ptr @tr_str_cache, i64 0, i64 1
  %buf = load i64, ptr %bufaddr, align 8
  store i64 0, ptr %capaddr, align 8
  store i64 0, ptr %bufaddr, align 8
  ret i64 %buf
}

; Return the validated vector's materialized buffer. Compiler-generated scoped
; range iteration may use it only while the owner cannot be resized/freed.
; Aggregate vectors are never uniform; keep the helper safe if called on a
; compressed scalar vector as well.
define i64 @rt_vec_data(i64 %h) {
entry:
  %word = call i64 @tr_vec_slot(i64 %h)
  %slot = inttoptr i64 %word to ptr
  %cp = getelementptr i64, ptr %slot, i64 1
  %cap = load i64, ptr %cp, align 8
  %uniform = icmp eq i64 %cap, -2
  br i1 %uniform, label %mat, label %ready
mat:
  call void @tr_vec_materialize(i64 %word)
  br label %ready
ready:
  %data = getelementptr i64, ptr %slot, i64 2
  %p = load i64, ptr %data, align 8
  ret i64 %p
}

; 32-byte record size class. This is a thread-local bump slab with a free
; list in its active slab; the pointer to every individual record is stable.
; The initial slab has 16 cells; a full active slab grows the next slab
; to 64 cells (each 16-byte header + 32-byte payload). The 32-byte
; header holds [live count, used count, free head, capacity]. Counts are
; bounded by the stored capacity (16 or 64); addresses stay inside the
; 800 or 3104-byte allocation. Once the last live cell dies, the entire slab is
; freed immediately, even if it is the active slab. Older non-active slabs
; are never retained after their last box dies.
;
; Train-owned objects, including closure captures, are thread-local (worker
; parameters/results are scalar). Detector mode uses exact malloc(n)/free
; so Valgrind retains individual payload boundaries and use-after-free checks.
@tr_record_active = internal thread_local global i64 zeroinitializer
declare void @free(ptr)

define i64 @tr_record_box_alloc(i64 %n) {
entry:
  %allow = call i64 @tr_str_cache_enabled()
  %enabled = icmp ne i64 %allow, 0
  br i1 %enabled, label %active, label %ordinary
ordinary:
  %ordinaryp = call i64 @malloc(i64 %n)
  ret i64 %ordinaryp
active:
  %existing = load i64, ptr @tr_record_active, align 8
  %has = icmp ne i64 %existing, 0
  br i1 %has, label %check, label %new
check:
  %ep = inttoptr i64 %existing to ptr
  %eusedp = getelementptr i64, ptr %ep, i64 1
  %eused = load i64, ptr %eusedp, align 8
  %efreep = getelementptr i64, ptr %ep, i64 2
  %efree = load i64, ptr %efreep, align 8
  %reusable = icmp ne i64 %efree, 0
  %ecapp = getelementptr i64, ptr %ep, i64 3
  %ecap = load i64, ptr %ecapp, align 8
  %room = icmp ult i64 %eused, %ecap
  %available = or i1 %reusable, %room
  br i1 %available, label %choose, label %new
new:
  %capacity = phi i64 [ 16, %active ], [ 64, %check ]
  %payload = mul i64 %capacity, 48
  %bytes = add i64 %payload, 32
  %fresh = call i64 @malloc(i64 %bytes)
  %ok = icmp ne i64 %fresh, 0
  br i1 %ok, label %init, label %fail
fail:
  ret i64 0
init:
  %fp = inttoptr i64 %fresh to ptr
  %fusedp = getelementptr i64, ptr %fp, i64 1
  %ffreep = getelementptr i64, ptr %fp, i64 2
  %fcapp = getelementptr i64, ptr %fp, i64 3
  store i64 0, ptr %fp, align 8
  store i64 0, ptr %fusedp, align 8
  store i64 0, ptr %ffreep, align 8
  store i64 %capacity, ptr %fcapp, align 8
  store i64 %fresh, ptr @tr_record_active, align 8
  br label %choose
choose:
  %slab = phi i64 [ %existing, %check ], [ %fresh, %init ]
  %p = inttoptr i64 %slab to ptr
  %usedp = getelementptr i64, ptr %p, i64 1
  %freep = getelementptr i64, ptr %p, i64 2
  %head = load i64, ptr %freep, align 8
  %reuse = icmp ne i64 %head, 0
  br i1 %reuse, label %reuse_cell, label %next_cell
reuse_cell:
  %hp = inttoptr i64 %head to ptr
  %nextp = getelementptr i64, ptr %hp, i64 1
  %next = load i64, ptr %nextp, align 8
  store i64 %next, ptr %freep, align 8
  br label %finish_cell
next_cell:
  %used = load i64, ptr %usedp, align 8
  %scaled = mul i64 %used, 48
  %off = add i64 %scaled, 32
  %addr = add i64 %slab, %off
  %inc = add i64 %used, 1
  store i64 %inc, ptr %usedp, align 8
  br label %finish_cell
finish_cell:
  %cell = phi i64 [ %head, %reuse_cell ], [ %addr, %next_cell ]
  %cellp = inttoptr i64 %cell to ptr
  store i64 %slab, ptr %cellp, align 8
  %live = load i64, ptr %p, align 8
  %live_inc = add i64 %live, 1
  store i64 %live_inc, ptr %p, align 8
  %out = add i64 %cell, 16
  ret i64 %out
}

define void @tr_record_box_release(i64 %w) {
entry:
  %allow = call i64 @tr_str_cache_enabled()
  %enabled = icmp ne i64 %allow, 0
  br i1 %enabled, label %pooled, label %ordinary
ordinary:
  %ordinaryp = inttoptr i64 %w to ptr
  call void @free(ptr %ordinaryp)
  ret void
pooled:
  %cell = sub i64 %w, 16
  %cellp = inttoptr i64 %cell to ptr
  %slab = load i64, ptr %cellp, align 8
  %p = inttoptr i64 %slab to ptr
  %live = load i64, ptr %p, align 8
  %dec = sub i64 %live, 1
  store i64 %dec, ptr %p, align 8
  %empty = icmp eq i64 %dec, 0
  %active = load i64, ptr @tr_record_active, align 8
  %same = icmp eq i64 %active, %slab
  br i1 %empty, label %maybe_detach, label %keep
maybe_detach:
  br i1 %same, label %detach, label %dealloc
detach:
  store i64 0, ptr @tr_record_active, align 8
  br label %dealloc
dealloc:
  call void @free(ptr %p)
  ret void
keep:
  br i1 %same, label %reuse, label %done
reuse:
  %freep = getelementptr i64, ptr %p, i64 2
  %head = load i64, ptr %freep, align 8
  %nextp = getelementptr i64, ptr %cellp, i64 1
  store i64 %head, ptr %nextp, align 8
  store i64 %cell, ptr %freep, align 8
  br label %done
done:
  ret void
}
