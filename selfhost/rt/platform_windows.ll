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

; Write the `n` bytes at `text` and a newline to standard output as one unit:
; the lines of two tasks do not mix. 0 when all was written.
declare i64 @fwrite(ptr, i64, i64, ptr)
declare i32 @putchar(i32)
declare void @_lock_file(ptr)
declare void @_unlock_file(ptr)

define i32 @tr_say(i64 %text, i64 %n) {
  %out = call ptr @tr_stdout()
  %bytes = inttoptr i64 %text to ptr
  call void @_lock_file(ptr %out)
  %wrote = call i64 @fwrite(ptr %bytes, i64 1, i64 %n, ptr %out)
  %end = call i32 @putchar(i32 10)
  call void @_unlock_file(ptr %out)
  %short = icmp ne i64 %wrote, %n
  %error = icmp slt i32 %end, 0
  %failed = or i1 %short, %error
  %r = zext i1 %failed to i32
  ret i32 %r
}

define i32 @tr_is_windows() {
  ret i32 1
}

define i32 @tr_is_macos() {
  ret i32 0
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

; Threads, one global lock and one condition variable for the task runtime
; (D-071), over Win32: _beginthreadex, SRW lock, condition variable.
declare i64 @_beginthreadex(ptr, i32, ptr, ptr, i32, ptr)
declare i32 @WaitForSingleObject(ptr, i32)
declare i32 @CloseHandle(ptr)
declare void @AcquireSRWLockExclusive(ptr)
declare void @ReleaseSRWLockExclusive(ptr)
declare void @WakeAllConditionVariable(ptr)
declare i32 @SleepConditionVariableSRW(ptr, ptr, i32, i32)

; SRWLOCK_INIT and CONDITION_VARIABLE_INIT are a zero pointer.
@tr_srw = internal global ptr null, align 8
@tr_cond = internal global ptr null, align 8

; Nothing to set up on Windows.
define void @tr_sync_init() {
  ret void
}

; Start a thread running `entry(arg)` (an address of `i64 (ptr)`); the thread
; handle, or 0 when it could not be created.
define i64 @tr_thread_start(i64 %entry, i64 %arg) {
  %e = inttoptr i64 %entry to ptr
  %a = inttoptr i64 %arg to ptr
  %h = call i64 @_beginthreadex(ptr null, i32 0, ptr %e, ptr %a, i32 0, ptr null)
  ret i64 %h
}

; Wait for the thread to end and release its handle: 1 on success.
define i64 @tr_thread_join(i64 %handle) {
  %p = inttoptr i64 %handle to ptr
  %w = call i32 @WaitForSingleObject(ptr %p, i32 -1)
  %ok = icmp eq i32 %w, 0
  %c = call i32 @CloseHandle(ptr %p)
  %r = zext i1 %ok to i64
  ret i64 %r
}

define void @tr_lock() {
  call void @AcquireSRWLockExclusive(ptr @tr_srw)
  ret void
}

define void @tr_unlock() {
  call void @ReleaseSRWLockExclusive(ptr @tr_srw)
  ret void
}

; Wake every thread waiting in tr_wait.
define void @tr_wake() {
  call void @WakeAllConditionVariable(ptr @tr_cond)
  ret void
}

; Release the lock, sleep until tr_wake, take the lock again: 1 on success.
define i64 @tr_wait() {
  %r = call i32 @SleepConditionVariableSRW(ptr @tr_cond, ptr @tr_srw, i32 -1, i32 0)
  %ok = icmp ne i32 %r, 0
  %w = zext i1 %ok to i64
  ret i64 %w
}

; The working directory (NUL-terminated), or null.
declare ptr @_getcwd(ptr, i32)
@tr_cwd_buf = internal global [4097 x i8] zeroinitializer
define ptr @tr_cwd() {
  %p = call ptr @_getcwd(ptr @tr_cwd_buf, i32 4096)
  ret ptr %p
}

; Files need no executable permission here (the native back end, the only
; caller, does not produce Windows executables).
define i32 @tr_make_exec(ptr %path) {
  ret i32 1
}

; A stack overflow ends as a panic does: what was printed is written out, a
; message follows, and the status is 101. `main` calls tr_guard and a task
; tr_guard_task; neither is called in a library, which leaves its host alone.
declare ptr @AddVectoredExceptionHandler(i32, ptr)
declare i32 @SetThreadStackGuarantee(ptr)
declare ptr @GetCurrentProcess()
declare i32 @TerminateProcess(ptr, i32)
declare i32 @fflush(ptr)
@tr_guard_text = private unnamed_addr constant [29 x i8] c"train: panic: stack overflow\0A"

define void @tr_guard_task() {
  %room = alloca i32, align 4
  store i32 65536, ptr %room, align 4
  %s = call i32 @SetThreadStackGuarantee(ptr %room)
  ret void
}

; `main` starts here. Standard output and error in binary mode, so the C
; library does not turn `\n` into `\r\n` (D-120); 0x8000 is _O_BINARY.
define void @tr_guard() {
  %o = call i32 @_setmode(i32 1, i32 32768)
  %e = call i32 @_setmode(i32 2, i32 32768)
  call void @tr_guard_task()
  %h = call ptr @AddVectoredExceptionHandler(i32 1, ptr @tr_overflowed)
  ret void
}

define internal i32 @tr_overflowed(ptr %e) {
entry:
  %record = load ptr, ptr %e, align 8
  %code = load i32, ptr %record, align 4
  %yes = icmp eq i32 %code, -1073741571
  br i1 %yes, label %over, label %other
over:
  %fl = call i32 @fflush(ptr null)
  %w = call i32 @_write(i32 2, ptr @tr_guard_text, i32 29)
  %me = call ptr @GetCurrentProcess()
  %t = call i32 @TerminateProcess(ptr %me, i32 101)
  br label %other
other:
  ret i32 0
}

declare i32 @GetEnvironmentVariableA(ptr, ptr, i32)
declare i32 @SetEnvironmentVariableA(ptr, ptr)

@tr_no_cwd = private unnamed_addr constant [35 x i8] c"NoDefaultCurrentDirectoryInExePath\00"
@tr_no_cwd_on = private unnamed_addr constant [2 x i8] c"1\00"
@tr_no_cwd_ours = internal global i1 false

; Called before (1) and after (0) a command runs. The tools do not lift the
; stack limit here, so there is nothing to lower. But cmd.exe looks for a bare
; name such as `clang` or `curl` in the working directory before PATH, so a
; project could hold a program of that name and have it run. This variable
; turns that off. It is taken back, unless the user had set it, so that the
; programs of the user do not see it.
define void @tr_child_stack(i32 %start) {
entry:
  %on = icmp ne i32 %start, 0
  br i1 %on, label %before, label %after
before:
  %n = call i32 @GetEnvironmentVariableA(ptr @tr_no_cwd, ptr null, i32 0)
  %unset = icmp eq i32 %n, 0
  store i1 %unset, ptr @tr_no_cwd_ours, align 1
  br i1 %unset, label %set, label %done
set:
  %s = call i32 @SetEnvironmentVariableA(ptr @tr_no_cwd, ptr @tr_no_cwd_on)
  br label %done
after:
  %ours = load i1, ptr @tr_no_cwd_ours, align 1
  br i1 %ours, label %clear, label %done
clear:
  %c = call i32 @SetEnvironmentVariableA(ptr @tr_no_cwd, ptr null)
  br label %done
done:
  ret void
}

; Random bits from the system.
declare i32 @rand_s(ptr)

define i64 @tr_random() {
entry:
  %word = alloca i64, align 8
  store i64 0, ptr %word, align 8
  %high = getelementptr i8, ptr %word, i64 4
  %a = call i32 @rand_s(ptr %word)
  %b = call i32 @rand_s(ptr %high)
  %bits = load i64, ptr %word, align 8
  ret i64 %bits
}
