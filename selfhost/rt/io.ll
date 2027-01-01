; Input for the self-hosted compiler's drivers, in LLVM IR: standard input,
; read-only source files and the TRAIN_RAILWAY variable. A port of
; selfhost/runtime/input.c and files.c with the same `loco_*` entry points,
; so the Train sources (input.carriage, loader.carriage) are unchanged.
; Train cannot pass a C string or hold a FILE pointer, which is why this
; layer is not written in Train. The platform file supplies `tr_stdin_read`.

declare ptr @fopen(ptr, ptr)
declare i32 @fclose(ptr)
declare i32 @fgetc(ptr)
declare i64 @fread(ptr, i64, i64, ptr)
declare i32 @ferror(ptr)
declare void @rewind(ptr)
declare ptr @getenv(ptr)
declare i64 @strlen(ptr)
declare void @exit(i32)
declare void @tr_err(i64)
; Read up to `size` bytes of standard input (binary); 0 at end, -1 on error.
declare i64 @tr_stdin_read(ptr, i64)
; Switch standard output to binary mode (a no-op where there is no difference).
declare void @tr_stdout_binary()
declare i32 @fflush(ptr)

@io.buffer = internal global [4096 x i8] zeroinitializer
@io.have = internal global i64 0
@io.at = internal global i64 0
@io.path = internal global [4097 x i8] zeroinitializer
@io.path_len = internal global i64 0
@io.file = internal global ptr null
; Separate from the stdin buffer; every close (also used by open) resets it.
@io.file_buffer = internal global [16384 x i8] zeroinitializer, align 16
@io.file_have = internal global i64 0
@io.file_at = internal global i64 0
@io.mode = private unnamed_addr constant [3 x i8] c"rb\00"
@io.railway = private unnamed_addr constant [14 x i8] c"TRAIN_RAILWAY\00"
@io.stdin_failed = private unnamed_addr constant [41 x i8] c"train: failed to read source from stdin\0A\00"
@io.file_failed = private unnamed_addr constant [37 x i8] c"train: failed to read a source file\0A\00"

; Print a NUL-terminated message to standard error and exit with 102.
define internal void @io.fail(ptr %message) noinline {
entry:
  br label %next
next:
  %i = phi i64 [ 0, %entry ], [ %j, %more ]
  %p = getelementptr i8, ptr %message, i64 %i
  %b = load i8, ptr %p, align 1
  %end = icmp eq i8 %b, 0
  br i1 %end, label %done, label %more
more:
  %w = zext i8 %b to i64
  call void @tr_err(i64 %w)
  %j = add i64 %i, 1
  br label %next
done:
  call void @exit(i32 102)
  unreachable
}

define void @loco_input_reject() {
  call void @exit(i32 1)
  unreachable
}

; Next byte of standard input as 0..255, or -1 at end of input.
define i32 @loco_input_next() {
entry:
  %at = load i64, ptr @io.at, align 8
  %have = load i64, ptr @io.have, align 8
  %ready = icmp slt i64 %at, %have
  br i1 %ready, label %take, label %fill
fill:
  %n = call i64 @tr_stdin_read(ptr @io.buffer, i64 4096)
  %bad = icmp slt i64 %n, 0
  br i1 %bad, label %failed, label %filled
failed:
  call void @io.fail(ptr @io.stdin_failed)
  unreachable
filled:
  store i64 %n, ptr @io.have, align 8
  store i64 0, ptr @io.at, align 8
  %empty = icmp eq i64 %n, 0
  br i1 %empty, label %eof, label %take
eof:
  ret i32 -1
take:
  %k = load i64, ptr @io.at, align 8
  %p = getelementptr [4096 x i8], ptr @io.buffer, i64 0, i64 %k
  %b = load i8, ptr %p, align 1
  %k1 = add i64 %k, 1
  store i64 %k1, ptr @io.at, align 8
  %r = zext i8 %b to i32
  ret i32 %r
}

define void @loco_path_clear() {
  store i64 0, ptr @io.path_len, align 8
  store i8 0, ptr @io.path, align 1
  ret void
}

; Append one byte to the path. NUL, and paths longer than 4096 bytes, make the
; later open fail; nothing is truncated silently.
define void @loco_path_push(i32 %byte) {
entry:
  %len = load i64, ptr @io.path_len, align 8
  %low = icmp sle i32 %byte, 0
  %high = icmp sgt i32 %byte, 255
  %full = icmp sge i64 %len, 4096
  %b1 = or i1 %low, %high
  %bad = or i1 %b1, %full
  br i1 %bad, label %poison, label %append
poison:
  store i64 4097, ptr @io.path_len, align 8
  ret void
append:
  %p = getelementptr [4097 x i8], ptr @io.path, i64 0, i64 %len
  %b = trunc i32 %byte to i8
  store i8 %b, ptr %p, align 1
  %len1 = add i64 %len, 1
  %q = getelementptr [4097 x i8], ptr @io.path, i64 0, i64 %len1
  store i8 0, ptr %q, align 1
  store i64 %len1, ptr @io.path_len, align 8
  ret void
}

define void @loco_file_close() {
entry:
  store i64 0, ptr @io.file_have, align 8
  store i64 0, ptr @io.file_at, align 8
  %f = load ptr, ptr @io.file, align 8
  %none = icmp eq ptr %f, null
  br i1 %none, label %done, label %close
close:
  %r = call i32 @fclose(ptr %f)
  store ptr null, ptr @io.file, align 8
  br label %done
done:
  ret void
}

; Open the path for reading: 1 on success, 0 if it is invalid or cannot be
; opened (not found, a directory, no permission).
define i32 @loco_file_open() {
entry:
  call void @loco_file_close()
  %len = load i64, ptr @io.path_len, align 8
  %empty = icmp eq i64 %len, 0
  %long = icmp sgt i64 %len, 4096
  %bad = or i1 %empty, %long
  br i1 %bad, label %no, label %open
open:
  %f = call ptr @fopen(ptr @io.path, ptr @io.mode)
  %missing = icmp eq ptr %f, null
  br i1 %missing, label %no, label %probe
probe:
  ; A directory can open on some systems and only fail when read.
  %c = call i32 @fgetc(ptr %f)
  %at_end = icmp eq i32 %c, -1
  br i1 %at_end, label %check, label %yes
check:
  %e = call i32 @ferror(ptr %f)
  %broken = icmp ne i32 %e, 0
  br i1 %broken, label %reject, label %yes
reject:
  %r = call i32 @fclose(ptr %f)
  br label %no
yes:
  call void @rewind(ptr %f)
  store ptr %f, ptr @io.file, align 8
  ret i32 1
no:
  ret i32 0
}

; Next byte of the open file as 0..255, or -1 at end of file.
define i32 @loco_file_next() {
entry:
  %f = load ptr, ptr @io.file, align 8
  %none = icmp eq ptr %f, null
  br i1 %none, label %eof, label %read
read:
  %c = call i32 @fgetc(ptr %f)
  %at_end = icmp eq i32 %c, -1
  br i1 %at_end, label %check, label %got
check:
  %e = call i32 @ferror(ptr %f)
  %broken = icmp ne i32 %e, 0
  br i1 %broken, label %failed, label %eof
failed:
  call void @io.fail(ptr @io.file_failed)
  unreachable
got:
  ret i32 %c
eof:
  ret i32 -1
}

; Full-stream reads only. The caller supplies its remaining byte budget,
; so a refill cannot exceed the loader's existing source size limit. Short
; read_head calls retain the unbuffered contract above.
define i32 @loco_file_next_buffered(i64 %limit) {
entry:
  %f = load ptr, ptr @io.file, align 8
  %none = icmp eq ptr %f, null
  %no_budget = icmp eq i64 %limit, 0
  %stop = or i1 %none, %no_budget
  br i1 %stop, label %eof, label %ready
ready:
  %at = load i64, ptr @io.file_at, align 8
  %have = load i64, ptr @io.file_have, align 8
  %buffered = icmp ult i64 %at, %have
  br i1 %buffered, label %take, label %fill
fill:
  %small = icmp ult i64 %limit, 16384
  %request = select i1 %small, i64 %limit, i64 16384
  %n = call i64 @fread(ptr @io.file_buffer, i64 1, i64 %request, ptr %f)
  ; Always reject a stream error, even if a partial prefix was returned.
  %e = call i32 @ferror(ptr %f)
  %broken = icmp ne i32 %e, 0
  br i1 %broken, label %failed, label %filled
filled:
  store i64 %n, ptr @io.file_have, align 8
  store i64 0, ptr @io.file_at, align 8
  %empty = icmp eq i64 %n, 0
  br i1 %empty, label %eof, label %take
take:
  %i = phi i64 [ %at, %ready ], [ 0, %filled ]
  %p = getelementptr [16384 x i8], ptr @io.file_buffer, i64 0, i64 %i
  %byte = load i8, ptr %p, align 1
  %next = add i64 %i, 1
  store i64 %next, ptr @io.file_at, align 8
  %c = zext i8 %byte to i32
  ret i32 %c
failed:
  call void @io.fail(ptr @io.file_failed)
  unreachable
eof:
  ret i32 -1
}

; Byte `index` of the TRAIN_RAILWAY environment variable, or -1 past its end
; or when it is unset.
define i32 @loco_env_railway(i32 %index) {
entry:
  %dir = call ptr @getenv(ptr @io.railway)
  %unset = icmp eq ptr %dir, null
  %negative = icmp slt i32 %index, 0
  %bad = or i1 %unset, %negative
  br i1 %bad, label %none, label %measure
measure:
  %length = call i64 @strlen(ptr %dir)
  %i = sext i32 %index to i64
  %past = icmp uge i64 %i, %length
  br i1 %past, label %none, label %take
take:
  %p = getelementptr i8, ptr %dir, i64 %i
  %b = load i8, ptr %p, align 1
  %r = zext i8 %b to i32
  ret i32 %r
none:
  ret i32 -1
}

; Standard output for a server that talks over a pipe (the language server):
; binary mode, so `\n` stays one byte, and a flush after each message. The
; bytes themselves are written with `putchar`, as `say` does.
define void @loco_stdout_binary() {
  call void @tr_stdout_binary()
  ret void
}

define void @loco_flush() {
  %r = call i32 @fflush(ptr null)
  ret void
}
