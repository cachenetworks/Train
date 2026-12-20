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

; "%.*g" of the double with bits `bits` and precision `prec`, into `buf` (at
; most `cap` bytes, NUL-terminated); returns the length. UCRT's snprintf.
declare i32 @__stdio_common_vsprintf(i64, ptr, i64, ptr, ptr, ptr)

@tr_fmt_g_text = private unnamed_addr constant [5 x i8] c"%.*g\00"

define i64 @tr_fmt_g(i64 %buf, i64 %cap, i64 %prec, i64 %bits) {
  %args = alloca [2 x i64], align 8
  %a1 = getelementptr [2 x i64], ptr %args, i64 0, i64 1
  store i64 %prec, ptr %args, align 8
  store i64 %bits, ptr %a1, align 8
  %b = inttoptr i64 %buf to ptr
  ; Option 2 is standard snprintf behaviour (_CRT_INTERNAL_PRINTF_STANDARD_SNPRINTF_BEHAVIOR).
  %n = call i32 @__stdio_common_vsprintf(i64 2, ptr %b, i64 %cap, ptr @tr_fmt_g_text, ptr null, ptr %args)
  %r = sext i32 %n to i64
  ret i64 %r
}

; Make file descriptor 1 (standard output) refer to standard error.
declare i32 @_dup2(i32, i32)

define void @tr_stdout_to_stderr() {
  %r = call i32 @_dup2(i32 2, i32 1)
  ret void
}

; Standard output in binary mode, so the C library does not turn `\n` into `\r\n`.
define void @tr_stdout_binary() {
  ; 0x8000 is _O_BINARY.
  %m = call i32 @_setmode(i32 1, i32 32768)
  ret void
  ret void
}

; 1 if the NUL-terminated path names a directory (FILE_ATTRIBUTE_DIRECTORY).
declare i32 @GetFileAttributesA(ptr)

define i32 @tr_is_dir(ptr %path) {
entry:
  %attr = call i32 @GetFileAttributesA(ptr %path)
  %invalid = icmp eq i32 %attr, -1
  br i1 %invalid, label %no, label %test
test:
  %bit = and i32 %attr, 16
  %is = icmp ne i32 %bit, 0
  %r = zext i1 %is to i32
  ret i32 %r
no:
  ret i32 0
}
