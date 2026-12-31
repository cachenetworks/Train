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

; Hot vector address calculations. A vector slot consists of four words:
; length, capacity (-1 when freed), buffer address, element kind. The vector
; table address and slot count are runtime state words 5 and 6.
declare i64 @rt_vec_range()
declare i64 @rt_vec_freed()
declare i64 @rt_oob(i64)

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
  %r = call i64 @rt_vec_range()
  ret i64 0
freed:
  %f = call i64 @rt_vec_freed()
  ret i64 0
}

; Only called with a live slot; no mutation or reallocation occurs here.
define i64 @tr_vec_place(i64 %addr, i64 %i) {
entry:
  %o = inttoptr i64 %addr to ptr
  %len = load i64, ptr %o, align 8
  %valid = icmp ult i64 %i, %len
  br i1 %valid, label %element, label %bounds
element:
  %bp = getelementptr i64, ptr %o, i64 2
  %buf = load i64, ptr %bp, align 8
  %offset = shl i64 %i, 3
  %place = add i64 %buf, %offset
  ret i64 %place
bounds:
  %r = call i64 @rt_oob(i64 %len)
  ret i64 0
}
