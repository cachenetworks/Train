; Process services for the `trainself` command line, in LLVM IR: arguments,
; the executable's own path, environment variables, writing the generated IR
; to a file, and running the LLVM toolchain. Train cannot pass C strings, so
; this layer is not written in Train. It shares the path buffer convention of
; io.ll but keeps its own buffer, so a file can be read while a command or an
; output path is being assembled. The platform file supplies `tr_argc`,
; `tr_argv`, `tr_self_path`, `tr_stdout`, `tr_is_windows` and `tr_is_macos`.

declare ptr @getenv(ptr)
declare i64 @strlen(ptr)
declare ptr @freopen(ptr, ptr, ptr)
declare i32 @fflush(ptr)
declare i32 @fclose(ptr)
declare i32 @system(ptr)
declare void @tr_child_stack(i32)
declare i32 @remove(ptr)
declare ptr @fopen(ptr, ptr)
declare i32 @fputc(i32, ptr)
declare i32 @tr_argc()
declare ptr @tr_argv()
declare ptr @tr_self_path()
declare ptr @tr_stdout()
declare i32 @tr_is_windows()
declare i32 @tr_is_macos()
declare ptr @tr_cwd()
declare i32 @tr_is_dir(ptr)

@cli.text = internal global [16385 x i8] zeroinitializer
@cli.len = internal global i64 0
@cli.wfile = internal global ptr null
@cli.write_mode = private unnamed_addr constant [3 x i8] c"wb\00"
@cli.env0 = private unnamed_addr constant [9 x i8] c"TRAIN_RT\00"
@cli.env1 = private unnamed_addr constant [12 x i8] c"TRAIN_CLANG\00"
@cli.env2 = private unnamed_addr constant [11 x i8] c"TRAIN_CORE\00"
@cli.env3 = private unnamed_addr constant [14 x i8] c"TRAIN_RAILWAY\00"
@cli.env4 = private unnamed_addr constant [5 x i8] c"PATH\00"
@cli.dir = internal global [4097 x i8] zeroinitializer
@cli.dirlen = internal global i64 0

; Byte `index` of the NUL-terminated string `text`, or -1 past its end or
; when `text` is null.
define internal i32 @cli.byte(ptr %text, i32 %index) {
entry:
  %null = icmp eq ptr %text, null
  %negative = icmp slt i32 %index, 0
  %bad = or i1 %null, %negative
  br i1 %bad, label %none, label %measure
measure:
  %length = call i64 @strlen(ptr %text)
  %i = sext i32 %index to i64
  %past = icmp uge i64 %i, %length
  br i1 %past, label %none, label %take
take:
  %p = getelementptr i8, ptr %text, i64 %i
  %b = load i8, ptr %p, align 1
  %r = zext i8 %b to i32
  ret i32 %r
none:
  ret i32 -1
}

define i32 @loco_arg_count() {
  %n = call i32 @tr_argc()
  ret i32 %n
}

; Byte `index` of argument `arg` (0 is the program name), or -1.
define i32 @loco_arg_byte(i32 %arg, i32 %index) {
entry:
  %n = call i32 @tr_argc()
  %low = icmp slt i32 %arg, 0
  %high = icmp sge i32 %arg, %n
  %bad = or i1 %low, %high
  br i1 %bad, label %none, label %take
take:
  %argv = call ptr @tr_argv()
  %i = sext i32 %arg to i64
  %slot = getelementptr ptr, ptr %argv, i64 %i
  %text = load ptr, ptr %slot, align 8
  %r = call i32 @cli.byte(ptr %text, i32 %index)
  ret i32 %r
none:
  ret i32 -1
}

; Byte `index` of this executable's full path, or -1.
define i32 @loco_self_byte(i32 %index) {
  %text = call ptr @tr_self_path()
  %r = call i32 @cli.byte(ptr %text, i32 %index)
  ret i32 %r
}

; Byte `index` of an environment variable: 0 TRAIN_RT, 1 TRAIN_CLANG,
; 2 TRAIN_CORE, 3 TRAIN_RAILWAY, 4 PATH.
define i32 @loco_env_byte(i32 %which, i32 %index) {
entry:
  switch i32 %which, label %none [ i32 0, label %rt  i32 1, label %clang  i32 2, label %core  i32 3, label %railway  i32 4, label %path ]
path:
  %p = call ptr @getenv(ptr @cli.env4)
  %rp = call i32 @cli.byte(ptr %p, i32 %index)
  ret i32 %rp
rt:
  %a = call ptr @getenv(ptr @cli.env0)
  %ra = call i32 @cli.byte(ptr %a, i32 %index)
  ret i32 %ra
clang:
  %b = call ptr @getenv(ptr @cli.env1)
  %rb = call i32 @cli.byte(ptr %b, i32 %index)
  ret i32 %rb
core:
  %c = call ptr @getenv(ptr @cli.env2)
  %rc = call i32 @cli.byte(ptr %c, i32 %index)
  ret i32 %rc
railway:
  %w = call ptr @getenv(ptr @cli.env3)
  %rw = call i32 @cli.byte(ptr %w, i32 %index)
  ret i32 %rw
none:
  ret i32 -1
}

; Byte `index` of the working directory, or -1.
define i32 @loco_cwd_byte(i32 %index) {
  %text = call ptr @tr_cwd()
  %r = call i32 @cli.byte(ptr %text, i32 %index)
  ret i32 %r
}

define i32 @loco_is_windows() {
  %r = call i32 @tr_is_windows()
  ret i32 %r
}

; 1 on macOS (the program is linked with platform_macos.ll), else 0.
define i32 @loco_is_macos() {
  %r = call i32 @tr_is_macos()
  ret i32 %r
}

define void @loco_text_clear() {
  store i64 0, ptr @cli.len, align 8
  store i8 0, ptr @cli.text, align 1
  ret void
}

; Append one byte to the text buffer (an output path or a command line). A
; NUL byte or more than 16384 bytes poisons the buffer, so the later use fails.
define void @loco_text_push(i32 %byte) {
entry:
  %len = load i64, ptr @cli.len, align 8
  %low = icmp sle i32 %byte, 0
  %high = icmp sgt i32 %byte, 255
  %full = icmp sge i64 %len, 16384
  %b1 = or i1 %low, %high
  %bad = or i1 %b1, %full
  br i1 %bad, label %poison, label %append
poison:
  store i64 16385, ptr @cli.len, align 8
  ret void
append:
  %p = getelementptr [16385 x i8], ptr @cli.text, i64 0, i64 %len
  %b = trunc i32 %byte to i8
  store i8 %b, ptr %p, align 1
  %len1 = add i64 %len, 1
  %q = getelementptr [16385 x i8], ptr @cli.text, i64 0, i64 %len1
  store i8 0, ptr %q, align 1
  store i64 %len1, ptr @cli.len, align 8
  ret void
}

define internal i1 @cli.usable() {
  %len = load i64, ptr @cli.len, align 8
  %some = icmp sgt i64 %len, 0
  %fits = icmp sle i64 %len, 16384
  %ok = and i1 %some, %fits
  ret i1 %ok
}

; Send standard output to the file named by the text buffer (binary, replacing
; it). 1 on success, 0 on failure.
define i32 @loco_out_begin() {
entry:
  %ok = call i1 @cli.usable()
  br i1 %ok, label %open, label %no
open:
  %out = call ptr @tr_stdout()
  %flushed = call i32 @fflush(ptr %out)
  %f = call ptr @freopen(ptr @cli.text, ptr @cli.write_mode, ptr %out)
  %failed = icmp eq ptr %f, null
  br i1 %failed, label %no, label %yes
yes:
  ret i32 1
no:
  ret i32 0
}

; Finish the redirected output. 1 if every byte was written, 0 otherwise.
; Standard output stays closed afterwards.
define i32 @loco_out_end() {
  %out = call ptr @tr_stdout()
  %r = call i32 @fclose(ptr %out)
  %ok = icmp eq i32 %r, 0
  %v = zext i1 %ok to i32
  ret i32 %v
}

; Run the text buffer as a command line; returns its exit status, or -1 if
; the buffer is unusable or the command could not be started. On Unix
; `system` returns a wait status: the exit code is its second byte, and a
; command killed by signal N is reported as 128 + N, as a shell does.
define i32 @loco_run() {
entry:
  %ok = call i1 @cli.usable()
  br i1 %ok, label %run, label %no
run:
  call void @tr_child_stack(i32 1)
  %r = call i32 @system(ptr @cli.text)
  call void @tr_child_stack(i32 0)
  %win = call i32 @tr_is_windows()
  %raw = icmp ne i32 %win, 0
  %failed = icmp eq i32 %r, -1
  %asis = or i1 %raw, %failed
  br i1 %asis, label %plain, label %decode
plain:
  ret i32 %r
decode:
  %sig = and i32 %r, 127
  %exited = icmp eq i32 %sig, 0
  %hi = lshr i32 %r, 8
  %code = and i32 %hi, 255
  %killed = add i32 %sig, 128
  %v = select i1 %exited, i32 %code, i32 %killed
  ret i32 %v
no:
  ret i32 -1
}

; Delete the file named by the text buffer (a temporary IR file).
define void @loco_remove() {
entry:
  %ok = call i1 @cli.usable()
  br i1 %ok, label %go, label %done
go:
  %r = call i32 @remove(ptr @cli.text)
  br label %done
done:
  ret void
}

; Write a file byte by byte (the formatter): `loco_wfile_begin` creates the
; file named by the text buffer (binary, replacing it) and returns 1, or 0 on
; failure; `loco_wfile_byte` appends one byte; `loco_wfile_end` closes it and
; returns 1 if every byte was written. Unlike `loco_out_begin` it leaves
; standard output alone, so many files can be written in one run.
define i32 @loco_wfile_begin() {
entry:
  %ok = call i1 @cli.usable()
  br i1 %ok, label %open, label %no
open:
  %f = call ptr @fopen(ptr @cli.text, ptr @cli.write_mode)
  store ptr %f, ptr @cli.wfile, align 8
  %failed = icmp eq ptr %f, null
  br i1 %failed, label %no, label %yes
yes:
  ret i32 1
no:
  ret i32 0
}

define void @loco_wfile_byte(i32 %byte) {
entry:
  %f = load ptr, ptr @cli.wfile, align 8
  %none = icmp eq ptr %f, null
  br i1 %none, label %done, label %put
put:
  %r = call i32 @fputc(i32 %byte, ptr %f)
  br label %done
done:
  ret void
}

define i32 @loco_wfile_end() {
entry:
  %f = load ptr, ptr @cli.wfile, align 8
  %none = icmp eq ptr %f, null
  br i1 %none, label %no, label %close
close:
  store ptr null, ptr @cli.wfile, align 8
  %r = call i32 @fclose(ptr %f)
  %ok = icmp eq i32 %r, 0
  %v = zext i1 %ok to i32
  ret i32 %v
no:
  ret i32 0
}

; End the process with the given status (the formatter's exit codes).
declare void @exit(i32)

define void @loco_exit(i32 %code) {
  call void @exit(i32 %code)
  unreachable
}

; After this, everything `say` prints goes to standard error (the formatter
; reports on standard error and writes its results to files).
declare void @tr_stdout_to_stderr()

define void @loco_stdout_to_stderr() {
  %out = call ptr @tr_stdout()
  %flushed = call i32 @fflush(ptr %out)
  call void @tr_stdout_to_stderr()
  ret void
}

define void @loco_dir_clear() {
  store i64 0, ptr @cli.dirlen, align 8
  store i8 0, ptr @cli.dir, align 1
  ret void
}

; Append one byte to the directory path. NUL, and paths longer than 4096
; bytes, make the later check fail; nothing is truncated silently.
define void @loco_dir_push(i32 %byte) {
entry:
  %len = load i64, ptr @cli.dirlen, align 8
  %low = icmp sle i32 %byte, 0
  %high = icmp sgt i32 %byte, 255
  %full = icmp sge i64 %len, 4096
  %b1 = or i1 %low, %high
  %bad = or i1 %b1, %full
  br i1 %bad, label %poison, label %append
poison:
  store i64 4097, ptr @cli.dirlen, align 8
  ret void
append:
  %p = getelementptr [4097 x i8], ptr @cli.dir, i64 0, i64 %len
  %b = trunc i32 %byte to i8
  store i8 %b, ptr %p, align 1
  %len1 = add i64 %len, 1
  %q = getelementptr [4097 x i8], ptr @cli.dir, i64 0, i64 %len1
  store i8 0, ptr %q, align 1
  store i64 %len1, ptr @cli.dirlen, align 8
  ret void
}

; 1 if the buffered path names an existing directory, else 0.
define i32 @loco_dir_is() {
entry:
  %len = load i64, ptr @cli.dirlen, align 8
  %some = icmp sgt i64 %len, 0
  %fits = icmp sle i64 %len, 4096
  %ok = and i1 %some, %fits
  br i1 %ok, label %ask, label %no
ask:
  %r = call i32 @tr_is_dir(ptr @cli.dir)
  ret i32 %r
no:
  ret i32 0
}

; For the native back end (selfhost/src/native.carriage, D-090).
; A float constant of the IR, pushed byte by byte into its own small buffer:
; `loco_num_double` returns the bits of the double the text spells, as the C
; library's `strtod` reads it (which is how clang reads the same constant).
; Text longer than 511 bytes is cut; the caller refuses such constants.
declare double @strtod(ptr, ptr)

@cli.num = internal global [512 x i8] zeroinitializer
@cli.numlen = internal global i64 0

define void @loco_num_clear() {
  store i64 0, ptr @cli.numlen, align 8
  store i8 0, ptr @cli.num, align 1
  ret void
}

define void @loco_num_push(i32 %byte) {
entry:
  %len = load i64, ptr @cli.numlen, align 8
  %full = icmp sge i64 %len, 511
  br i1 %full, label %done, label %append
append:
  %p = getelementptr [512 x i8], ptr @cli.num, i64 0, i64 %len
  %b = trunc i32 %byte to i8
  store i8 %b, ptr %p, align 1
  %len1 = add i64 %len, 1
  %q = getelementptr [512 x i8], ptr @cli.num, i64 0, i64 %len1
  store i8 0, ptr %q, align 1
  store i64 %len1, ptr @cli.numlen, align 8
  br label %done
done:
  ret void
}

define i64 @loco_num_double() {
  %d = call double @strtod(ptr @cli.num, ptr null)
  %bits = bitcast double %d to i64
  ret i64 %bits
}

; Mark the file named by the text buffer as executable: 1 on success.
declare i32 @tr_make_exec(ptr)

define i32 @loco_text_exec() {
entry:
  %ok = call i1 @cli.usable()
  br i1 %ok, label %mark, label %no
mark:
  %r = call i32 @tr_make_exec(ptr @cli.text)
  ret i32 %r
no:
  ret i32 0
}
