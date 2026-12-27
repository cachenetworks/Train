; Platform layer for macOS (arm64 and x86-64, libSystem): the counterpart of
; platform_unix.ll. Standard error and standard input.
declare i64 @write(i32, ptr, i64)

define void @tr_err(i64 %byte) {
  %slot = alloca i8, align 1
  %b = trunc i64 %byte to i8
  store i8 %b, ptr %slot, align 1
  %n = call i64 @write(i32 2, ptr %slot, i64 1)
  ret void
}

; Standard input.
declare i64 @read(i32, ptr, i64)

define i64 @tr_stdin_read(ptr %buffer, i64 %size) {
  %n = call i64 @read(i32 0, ptr %buffer, i64 %size)
  ret i64 %n
}

; Command line, executable path and standard output. Darwin's C library
; names the `stdout` stream `__stdoutp`, hands out the arguments through
; `_NSGetArgc`/`_NSGetArgv` and the executable's path through
; `_NSGetExecutablePath` (made canonical with `realpath`, as /proc/self/exe is
; on Linux).
declare ptr @_NSGetArgc()
declare ptr @_NSGetArgv()
declare i32 @_NSGetExecutablePath(ptr, ptr)
declare ptr @realpath(ptr, ptr)
@__stdoutp = external global ptr

@tr_self = internal global [4097 x i8] zeroinitializer

define i32 @tr_argc() {
  %p = call ptr @_NSGetArgc()
  %n = load i32, ptr %p, align 4
  ret i32 %n
}

define ptr @tr_argv() {
  %p = call ptr @_NSGetArgv()
  %v = load ptr, ptr %p, align 8
  ret ptr %v
}

define ptr @tr_self_path() {
entry:
  %raw = alloca [4097 x i8], align 1
  %size = alloca i32, align 4
  store i32 4097, ptr %size, align 4
  %r = call i32 @_NSGetExecutablePath(ptr %raw, ptr %size)
  %bad = icmp ne i32 %r, 0
  br i1 %bad, label %none, label %canon
canon:
  %p = call ptr @realpath(ptr %raw, ptr @tr_self)
  %lost = icmp eq ptr %p, null
  br i1 %lost, label %none, label %ok
ok:
  ret ptr @tr_self
none:
  ret ptr null
}

define ptr @tr_stdout() {
  %f = load ptr, ptr @__stdoutp, align 8
  ret ptr %f
}

; Write the `n` bytes at `text` and a newline to standard output as one unit:
; the lines of two tasks do not mix. 0 when all was written.
declare i64 @fwrite(ptr, i64, i64, ptr)
declare i32 @putchar(i32)
declare void @flockfile(ptr)
declare void @funlockfile(ptr)

define i32 @tr_say(i64 %text, i64 %n) {
  %out = call ptr @tr_stdout()
  %bytes = inttoptr i64 %text to ptr
  call void @flockfile(ptr %out)
  %wrote = call i64 @fwrite(ptr %bytes, i64 1, i64 %n, ptr %out)
  %end = call i32 @putchar(i32 10)
  call void @funlockfile(ptr %out)
  %short = icmp ne i64 %wrote, %n
  %error = icmp slt i32 %end, 0
  %failed = or i1 %short, %error
  %r = zext i1 %failed to i32
  ret i32 %r
}

define i32 @tr_is_windows() {
  ret i32 0
}

define i32 @tr_is_macos() {
  ret i32 1
}

; "%.*g" of the double with bits `bits` and precision `prec`, into `buf` (at
; most `cap` bytes, NUL-terminated); returns the length.
declare i32 @snprintf(ptr, i64, ptr, ...)

@tr_fmt_g_text = private unnamed_addr constant [5 x i8] c"%.*g\00"

define i64 @tr_fmt_g(i64 %buf, i64 %cap, i64 %prec, i64 %bits) {
  %b = inttoptr i64 %buf to ptr
  %p = trunc i64 %prec to i32
  %x = bitcast i64 %bits to double
  %n = call i32 (ptr, i64, ptr, ...) @snprintf(ptr %b, i64 %cap, ptr @tr_fmt_g_text, i32 %p, double %x)
  %r = sext i32 %n to i64
  ret i64 %r
}

; Make file descriptor 1 (standard output) refer to standard error.
declare i32 @dup2(i32, i32)

define void @tr_stdout_to_stderr() {
  %r = call i32 @dup2(i32 2, i32 1)
  ret void
}

; Standard output has no text mode here.
define void @tr_stdout_binary() {
  ret void
}

; 1 if the NUL-terminated path names a directory (it can be opened as one).
declare ptr @opendir(ptr)
declare i32 @closedir(ptr)

define i32 @tr_is_dir(ptr %path) {
entry:
  %d = call ptr @opendir(ptr %path)
  %none = icmp eq ptr %d, null
  br i1 %none, label %no, label %yes
yes:
  %r = call i32 @closedir(ptr %d)
  ret i32 1
no:
  ret i32 0
}

; Threads, one global lock and one condition variable for the task runtime
; (D-071), over POSIX threads. A thread gets an 8 MB stack, as on Linux:
; Darwin's default for a thread other than the first is 512 KB.
declare i32 @pthread_attr_init(ptr)
declare i32 @pthread_attr_setstacksize(ptr, i64)
declare i32 @pthread_attr_destroy(ptr)
declare i32 @pthread_create(ptr, ptr, ptr, ptr)
declare i32 @pthread_join(i64, ptr)
declare i32 @pthread_mutex_init(ptr, ptr)
declare i32 @pthread_mutex_lock(ptr)
declare i32 @pthread_mutex_unlock(ptr)
declare i32 @pthread_cond_init(ptr, ptr)
declare i32 @pthread_cond_wait(ptr, ptr)
declare i32 @pthread_cond_broadcast(ptr)

; Room for Darwin's pthread_mutex_t (64 bytes) and pthread_cond_t (48 bytes).
@tr_mutex = internal global [16 x i64] zeroinitializer, align 16
@tr_cond = internal global [16 x i64] zeroinitializer, align 16

; Called once, before any other thread exists.
define void @tr_sync_init() {
  %m = call i32 @pthread_mutex_init(ptr @tr_mutex, ptr null)
  %c = call i32 @pthread_cond_init(ptr @tr_cond, ptr null)
  ret void
}

; Start a thread running `entry(arg)` (an address of `i64 (ptr)`; the result is
; returned in the register a `void *` start routine returns in); the thread id,
; or 0 when it could not be created.
define i64 @tr_thread_start(i64 %entry, i64 %arg) {
  %slot = alloca i64, align 8
  ; pthread_attr_t is 64 bytes on Darwin.
  %attr = alloca [16 x i64], align 16
  store i64 0, ptr %slot, align 8
  %e = inttoptr i64 %entry to ptr
  %a = inttoptr i64 %arg to ptr
  %ai = call i32 @pthread_attr_init(ptr %attr)
  %as = call i32 @pthread_attr_setstacksize(ptr %attr, i64 8388608)
  %r = call i32 @pthread_create(ptr %slot, ptr %attr, ptr %e, ptr %a)
  %ad = call i32 @pthread_attr_destroy(ptr %attr)
  %ok = icmp eq i32 %r, 0
  %t = load i64, ptr %slot, align 8
  %h = select i1 %ok, i64 %t, i64 0
  ret i64 %h
}

; Wait for the thread to end: 1 on success.
define i64 @tr_thread_join(i64 %thread) {
  %r = call i32 @pthread_join(i64 %thread, ptr null)
  %ok = icmp eq i32 %r, 0
  %w = zext i1 %ok to i64
  ret i64 %w
}

define void @tr_lock() {
  %r = call i32 @pthread_mutex_lock(ptr @tr_mutex)
  ret void
}

define void @tr_unlock() {
  %r = call i32 @pthread_mutex_unlock(ptr @tr_mutex)
  ret void
}

; Wake every thread waiting in tr_wait.
define void @tr_wake() {
  %r = call i32 @pthread_cond_broadcast(ptr @tr_cond)
  ret void
}

; Release the lock, sleep until tr_wake, take the lock again: 1 on success.
define i64 @tr_wait() {
  %r = call i32 @pthread_cond_wait(ptr @tr_cond, ptr @tr_mutex)
  %ok = icmp eq i32 %r, 0
  %w = zext i1 %ok to i64
  ret i64 %w
}

; The working directory (NUL-terminated), or null.
declare ptr @getcwd(ptr, i64)
@tr_cwd_buf = internal global [4097 x i8] zeroinitializer
define ptr @tr_cwd() {
  %p = call ptr @getcwd(ptr @tr_cwd_buf, i64 4096)
  ret ptr %p
}

; Give a file the permissions of an executable (rwxr-xr-x): 1 on success.
declare i32 @chmod(ptr, i32)
define i32 @tr_make_exec(ptr %path) {
  %r = call i32 @chmod(ptr %path, i32 493)
  %ok = icmp eq i32 %r, 0
  %v = zext i1 %ok to i32
  ret i32 %v
}

; A stack overflow ends as a panic does: what was printed is written out, a
; message follows, and the status is 101. `main` calls tr_guard and a task
; tr_guard_task; neither is called in a library, which leaves the handlers of
; its host alone.
declare ptr @memset(ptr, i32, i64)
declare i32 @getrlimit(i32, ptr)
declare i32 @sigaltstack(ptr, ptr)
declare i32 @sigaction(i32, ptr, ptr)
declare ptr @signal(i32, ptr)
declare i32 @fflush(ptr)
declare void @_exit(i32)
declare i32 @raise(i32)

@tr_guard_top = internal thread_local global i64 zeroinitializer
@tr_guard_room = internal thread_local global [65536 x i8] zeroinitializer
@tr_guard_text = private unnamed_addr constant [29 x i8] c"train: panic: stack overflow\0A"

define void @tr_guard() {
entry:
  %here = alloca i64, align 8
  %stack = alloca [3 x i64], align 8
  %act = alloca [2 x i64], align 8
  %top = ptrtoint ptr %here to i64
  store i64 %top, ptr @tr_guard_top, align 8
  store ptr @tr_guard_room, ptr %stack, align 8
  %np = getelementptr i64, ptr %stack, i64 1
  store i64 65536, ptr %np, align 8
  %fp = getelementptr i64, ptr %stack, i64 2
  store i64 0, ptr %fp, align 8
  %s = call i32 @sigaltstack(ptr %stack, ptr null)
  %ok = icmp eq i32 %s, 0
  br i1 %ok, label %set, label %done
set:
  %z = call ptr @memset(ptr %act, i32 0, i64 16)
  store ptr @tr_overflowed, ptr %act, align 8
  %f = getelementptr i8, ptr %act, i64 12
  store i32 65, ptr %f, align 4
  %a = call i32 @sigaction(i32 11, ptr %act, ptr null)
  %b = call i32 @sigaction(i32 10, ptr %act, ptr null)
  br label %done
done:
  ret void
}

define void @tr_guard_task() {
  call void @tr_guard()
  ret void
}

; Between the end of the stack, or up to a megabyte beyond it, and its top it
; is an overflow. Any other fault ends the process as if there were no handler.
define internal void @tr_overflowed(i32 %sig, ptr %info, ptr %context) {
entry:
  %lim = alloca [2 x i64], align 8
  %ap = getelementptr i8, ptr %info, i64 24
  %at = load i64, ptr %ap, align 8
  %g = call i32 @getrlimit(i32 3, ptr %lim)
  %known = icmp eq i32 %g, 0
  %cur = load i64, ptr %lim, align 8
  %finite = icmp ult i64 %cur, 9223372036854775807
  %usable = and i1 %known, %finite
  %top = load i64, ptr @tr_guard_top, align 8
  %dist = sub i64 %top, %at
  %reach = add i64 %cur, 1048576
  %near = icmp ult i64 %dist, %reach
  %yes = and i1 %usable, %near
  br i1 %yes, label %over, label %other
over:
  %fl = call i32 @fflush(ptr null)
  %w = call i64 @write(i32 2, ptr @tr_guard_text, i64 29)
  call void @_exit(i32 101)
  ret void
other:
  %d = call ptr @signal(i32 %sig, ptr null)
  %k = call i32 @raise(i32 %sig)
  ret void
}

; The tools do not lift the stack limit here, so there is nothing to lower
; for a program they start.
define void @tr_child_stack(i32 %start) {
  ret void
}

; Random bits from the system.
declare void @arc4random_buf(ptr, i64)

define i64 @tr_random() {
entry:
  %word = alloca i64, align 8
  store i64 0, ptr %word, align 8
  call void @arc4random_buf(ptr %word, i64 8)
  %bits = load i64, ptr %word, align 8
  ret i64 %bits
}
