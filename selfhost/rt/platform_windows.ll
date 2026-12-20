; Platform layer for Windows (UCRT): standard error and standard input.
declare i32 @_write(i32, ptr, i32)

define void @tr_err(i64 %byte) {
  %slot = alloca i8, align 1
  %b = trunc i64 %byte to i8
  store i8 %b, ptr %slot, align 1
  %n = call i32 @_write(i32 2, ptr %slot, i32 1)
  ret void
}

; Standard input, switched to binary mode on first use.
declare i32 @_read(i32, ptr, i32)
declare i32 @_setmode(i32, i32)

@tr_stdin_binary = internal global i1 false

define i64 @tr_stdin_read(ptr %buffer, i64 %size) {
entry:
  %done = load i1, ptr @tr_stdin_binary, align 1
  br i1 %done, label %read, label %setup
setup:
  ; 0x8000 is _O_BINARY.
  %m = call i32 @_setmode(i32 0, i32 32768)
  store i1 true, ptr @tr_stdin_binary, align 1
  br label %read
read:
  %want = trunc i64 %size to i32
  %n = call i32 @_read(i32 0, ptr %buffer, i32 %want)
  %r = sext i32 %n to i64
  ret i64 %r
}

; Command line, executable path and standard output (UCRT).
declare ptr @__p___argc()
declare ptr @__p___argv()
declare i32 @_get_pgmptr(ptr)
declare ptr @__acrt_iob_func(i32)

define i32 @tr_argc() {
  %p = call ptr @__p___argc()
  %n = load i32, ptr %p, align 4
  ret i32 %n
}

define ptr @tr_argv() {
  %p = call ptr @__p___argv()
  %v = load ptr, ptr %p, align 8
  ret ptr %v
}

define ptr @tr_self_path() {
  %slot = alloca ptr, align 8
  store ptr null, ptr %slot, align 8
  %r = call i32 @_get_pgmptr(ptr %slot)
  %v = load ptr, ptr %slot, align 8
  ret ptr %v
}

define ptr @tr_stdout() {
  %f = call ptr @__acrt_iob_func(i32 1)
  ret ptr %f
}

define i32 @tr_is_windows() {
  ret i32 1
}

; Standard output in binary mode, so the C library does not turn `\n` into `\r\n`.
define void @tr_stdout_binary() {
  ; 0x8000 is _O_BINARY.
  %m = call i32 @_setmode(i32 1, i32 32768)
  ret void
}
