; Raw memory and call primitives for the Train runtime (selfhost/rt/rt.carriage).
; This file and one platform file are the only parts of the runtime that are
; not written in Train: Train has no raw pointers, so reading and writing
; memory at an address, calling through a function address, and the runtime's
; one block of global state are provided here. Addresses are i64 values.

@tr_words = internal global [16 x i64] zeroinitializer

; Address of 16 zeroed words of runtime state.
define i64 @tr_state() {
  %a = ptrtoint ptr @tr_words to i64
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
