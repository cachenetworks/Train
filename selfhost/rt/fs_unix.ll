; Operating-system layer of fs.ll for Unix (POSIX; the Linux glibc `dirent`
; layout, which x86-64 and arm64 share). The IR has no target triple, so the
; one value that differs between those two, O_NOFOLLOW, is chosen at run time
; (`fsu.nofollow`).

declare i32 @access(ptr, i32)
declare ptr @opendir(ptr)
declare ptr @readdir(ptr)
declare i32 @closedir(ptr)
declare ptr @realpath(ptr, ptr)
declare ptr @getcwd(ptr, i64)
declare i32 @mkdir(ptr, i32)
declare i32 @rmdir(ptr)
declare i32 @open(ptr, i32, i32)
declare i32 @dup(i32)
declare i32 @dup2(i32, i32)
declare i32 @close(i32)
declare i64 @strlen(ptr)

@fsu.dir = internal global ptr null

define i32 @tr_fs_kind(ptr %path) {
entry:
  %d = call ptr @opendir(ptr %path)
  %isdir = icmp ne ptr %d, null
  br i1 %isdir, label %dir, label %file
dir:
  %c = call i32 @closedir(ptr %d)
  ret i32 2
file:
  %a = call i32 @access(ptr %path, i32 0)
  %ok = icmp eq i32 %a, 0
  %r = select i1 %ok, i32 1, i32 0
  ret i32 %r
}

define i32 @tr_fs_canon(ptr %path, ptr %out, i64 %cap) {
  %p = call ptr @realpath(ptr %path, ptr %out)
  %bad = icmp eq ptr %p, null
  %r = select i1 %bad, i32 0, i32 1
  ret i32 %r
}

define i32 @tr_fs_cwd(ptr %out, i64 %cap) {
  %p = call ptr @getcwd(ptr %out, i64 %cap)
  %bad = icmp eq ptr %p, null
  %r = select i1 %bad, i32 0, i32 1
  ret i32 %r
}

define i32 @tr_fs_list_open(ptr %path) {
entry:
  call void @tr_fs_list_close()
  %d = call ptr @opendir(ptr %path)
  %bad = icmp eq ptr %d, null
  br i1 %bad, label %no, label %yes
yes:
  store ptr %d, ptr @fsu.dir, align 8
  ret i32 1
no:
  ret i32 0
}

define i32 @tr_fs_list_next(ptr %out, i64 %cap) {
entry:
  %d = load ptr, ptr @fsu.dir, align 8
  %none = icmp eq ptr %d, null
  br i1 %none, label %no, label %read
read:
  %e = call ptr @readdir(ptr %d)
  %end = icmp eq ptr %e, null
  br i1 %end, label %no, label %have
have:
  %name = getelementptr i8, ptr %e, i64 19
  %n = call i64 @strlen(ptr %name)
  %fits = icmp ult i64 %n, %cap
  br i1 %fits, label %copy, label %no
copy:
  %i = phi i64 [ 0, %have ], [ %j, %body ]
  %done = icmp ugt i64 %i, %n
  br i1 %done, label %yes, label %body
body:
  %s = getelementptr i8, ptr %name, i64 %i
  %c = load i8, ptr %s, align 1
  %t = getelementptr i8, ptr %out, i64 %i
  store i8 %c, ptr %t, align 1
  %j = add i64 %i, 1
  br label %copy
yes:
  ret i32 1
no:
  ret i32 0
}

define void @tr_fs_list_close() {
entry:
  %d = load ptr, ptr @fsu.dir, align 8
  %none = icmp eq ptr %d, null
  br i1 %none, label %done, label %close
close:
  %r = call i32 @closedir(ptr %d)
  store ptr null, ptr @fsu.dir, align 8
  br label %done
done:
  ret void
}

define i32 @tr_fs_mkdir(ptr %path) {
  %r = call i32 @mkdir(ptr %path, i32 511)
  ret i32 %r
}

define i32 @tr_fs_rmdir(ptr %path) {
  %r = call i32 @rmdir(ptr %path)
  ret i32 %r
}

; O_WRONLY|O_CREAT|O_TRUNC, mode 0644.
define i32 @tr_fs_open_out(ptr %path) {
  %r = call i32 @open(ptr %path, i32 577, i32 420)
  ret i32 %r
}

define i32 @tr_fs_dup(i32 %fd) {
  %r = call i32 @dup(i32 %fd)
  ret i32 %r
}

define i32 @tr_fs_dup2(i32 %a, i32 %b) {
  %r = call i32 @dup2(i32 %a, i32 %b)
  ret i32 %r
}

define i32 @tr_fs_close(i32 %fd) {
  %r = call i32 @close(i32 %fd)
  ret i32 %r
}

define void @tr_fs_binary(i32 %fd) {
  ret void
}

declare i32 @isatty(i32)

define i32 @tr_fs_stdin_tty() {
  %r = call i32 @isatty(i32 0)
  %t = icmp ne i32 %r, 0
  %v = zext i1 %t to i32
  ret i32 %v
}

define i32 @tr_fs_stderr_tty() {
  %r = call i32 @isatty(i32 2)
  %t = icmp ne i32 %r, 0
  %v = zext i1 %t to i32
  ret i32 %v
}

declare i32 @chmod(ptr, i32)

; A directory (mode 0700) or an empty file (mode 0600) only this user can
; use; see `loco_fs_private`. 1 on success, else 0.
define i32 @tr_fs_private(ptr %path, i32 %dir) {
entry:
  %isdir = icmp ne i32 %dir, 0
  br i1 %isdir, label %mk, label %file
mk:
  %m = call i32 @mkdir(ptr %path, i32 448)
  %mok = icmp eq i32 %m, 0
  %mv = zext i1 %mok to i32
  ret i32 %mv
file:
  ; O_WRONLY|O_CREAT|O_TRUNC|O_NOFOLLOW (Linux), mode 0600.
  %nf = call i32 @fsu.nofollow()
  %fl = or i32 %nf, 577
  %fd = call i32 @open(ptr %path, i32 %fl, i32 384)
  %bad = icmp slt i32 %fd, 0
  br i1 %bad, label %no, label %opened
opened:
  %c = call i32 @close(i32 %fd)
  ; An existing file keeps its mode through open: restrict it.
  %ch = call i32 @chmod(ptr %path, i32 384)
  %chok = icmp eq i32 %ch, 0
  %cv = zext i1 %chok to i32
  ret i32 %cv
no:
  ret i32 0
}

declare i32 @uname(ptr)

; O_NOFOLLOW for the running Linux: 0x8000 on arm and arm64 (asm-generic
; values), 0x20000 on x86-64 and the other targets of asm-generic/fcntl.h.
; `utsname.machine` is at byte 260 (six 65-byte fields).
define internal i32 @fsu.nofollow() {
entry:
  %u = alloca [390 x i8], align 1
  %r = call i32 @uname(ptr %u)
  %ok = icmp eq i32 %r, 0
  br i1 %ok, label %look, label %other
look:
  %m = getelementptr i8, ptr %u, i64 260
  %c0 = load i8, ptr %m, align 1
  %m1 = getelementptr i8, ptr %u, i64 261
  %c1 = load i8, ptr %m1, align 1
  %m2 = getelementptr i8, ptr %u, i64 262
  %c2 = load i8, ptr %m2, align 1
  ; "arm..." or "aarch64"
  %a = icmp eq i8 %c0, 97
  %r1 = icmp eq i8 %c1, 114
  %m3 = icmp eq i8 %c2, 109
  %arm = and i1 %r1, %m3
  %a1 = icmp eq i8 %c1, 97
  %r2 = icmp eq i8 %c2, 114
  %aarch = and i1 %a1, %r2
  %either = or i1 %arm, %aarch
  %yes = and i1 %a, %either
  %v = select i1 %yes, i32 32768, i32 131072
  ret i32 %v
other:
  ret i32 131072
}

declare i32 @fchmod(i32, i32)
declare ptr @fdopen(i32, ptr)
declare i64 @lseek(i32, i64, i32)

; Create (or empty) the file at `path` for writing, mode 0600, without
; following a symlink (O_WRONLY|O_CREAT|O_TRUNC|O_NOFOLLOW), restrict an
; existing file through the same descriptor, and return a stream over that
; descriptor (`mode` is "wb"), so nothing is reopened by path. Null on failure.
define ptr @tr_fs_private_open(ptr %path, ptr %mode) {
entry:
  %nf = call i32 @fsu.nofollow()
  %fl = or i32 %nf, 577
  %fd = call i32 @open(ptr %path, i32 %fl, i32 384)
  %bad = icmp slt i32 %fd, 0
  br i1 %bad, label %no, label %opened
opened:
  %ch = call i32 @fchmod(i32 %fd, i32 384)
  %chbad = icmp ne i32 %ch, 0
  br i1 %chbad, label %close, label %stream
stream:
  %f = call ptr @fdopen(i32 %fd, ptr %mode)
  %fbad = icmp eq ptr %f, null
  br i1 %fbad, label %close, label %yes
yes:
  ret ptr %f
close:
  %c = call i32 @close(i32 %fd)
  br label %no
no:
  ret ptr null
}

; The size in bytes of the file at `path` (O_RDONLY|O_NOFOLLOW, then
; lseek to the end), or -1 when it cannot be opened.
define i64 @tr_fs_size(ptr %path) {
entry:
  %nf = call i32 @fsu.nofollow()
  %fd = call i32 @open(ptr %path, i32 %nf, i32 0)
  %bad = icmp slt i32 %fd, 0
  br i1 %bad, label %no, label %opened
opened:
  %n = call i64 @lseek(i32 %fd, i64 0, i32 2)
  %c = call i32 @close(i32 %fd)
  ret i64 %n
no:
  ret i64 -1
}

; ---------------------------------------------------------------- processes

declare i32 @posix_spawn(ptr, ptr, ptr, ptr, ptr, ptr)
declare i32 @posix_spawn_file_actions_init(ptr)
declare i32 @posix_spawn_file_actions_destroy(ptr)
declare i32 @posix_spawn_file_actions_addopen(ptr, i32, ptr, i32, i32)
declare i32 @waitpid(i32, ptr, i32)
declare i32 @kill(i32, i32)
declare i32 @nanosleep(ptr, ptr)
declare i32 @clock_gettime(i32, ptr)
@environ = external global ptr

@fsu.null = private unnamed_addr constant [10 x i8] c"/dev/null\00"

; Nanoseconds on a monotonic clock (CLOCK_MONOTONIC, which is 1 on Linux).
define i64 @tr_fs_clock() {
  %ts = alloca [2 x i64], align 8
  %r = call i32 @clock_gettime(i32 1, ptr %ts)
  %sec = load i64, ptr %ts, align 8
  %np = getelementptr i64, ptr %ts, i64 1
  %ns = load i64, ptr %np, align 8
  %a = mul i64 %sec, 1000000000
  %t = add i64 %a, %ns
  ret i64 %t
}

; The status `waitpid` gave: the exit code, or -3 for a signal.
define internal i32 @fsu.status(i32 %st) {
  %sig = and i32 %st, 127
  %exited = icmp eq i32 %sig, 0
  %hi = lshr i32 %st, 8
  %code = and i32 %hi, 255
  %r = select i1 %exited, i32 %code, i32 -3
  ret i32 %r
}

; Windows only: here the shell passes every argument on.
define i32 @tr_fs_exec(ptr %exe, ptr %line) {
  ret i32 -1
}

; Run the program at `exe` (no arguments, the environment and standard input
; inherited) with standard output on /dev/null and standard error in the
; file `errfile`, waiting for it. Returns its exit status, -3 when a signal
; ended it, -2 when it was killed after `seconds` (no limit when `seconds` is
; 0 or less), -1 when it could not be started.
define i32 @tr_fs_spawn(ptr %exe, ptr %errfile, i32 %seconds) {
entry:
  %fa = alloca [256 x i8], align 16
  %argv = alloca [2 x ptr], align 8
  %pid = alloca i32, align 4
  %st = alloca i32, align 4
  %nap = alloca [2 x i64], align 8
  %init = call i32 @posix_spawn_file_actions_init(ptr %fa)
  %o1 = call i32 @posix_spawn_file_actions_addopen(ptr %fa, i32 1, ptr @fsu.null, i32 1, i32 0)
  %o2 = call i32 @posix_spawn_file_actions_addopen(ptr %fa, i32 2, ptr %errfile, i32 577, i32 420)
  store ptr %exe, ptr %argv, align 8
  %a1 = getelementptr ptr, ptr %argv, i64 1
  store ptr null, ptr %a1, align 8
  %env = load ptr, ptr @environ, align 8
  %r = call i32 @posix_spawn(ptr %pid, ptr %exe, ptr %fa, ptr null, ptr %argv, ptr %env)
  %d = call i32 @posix_spawn_file_actions_destroy(ptr %fa)
  %started = icmp eq i32 %r, 0
  br i1 %started, label %go, label %fail
go:
  %p = load i32, ptr %pid, align 4
  %limited = icmp sgt i32 %seconds, 0
  br i1 %limited, label %timed, label %block
block:
  %w = call i32 @waitpid(i32 %p, ptr %st, i32 0)
  %wbad = icmp ne i32 %w, %p
  br i1 %wbad, label %fail, label %done
timed:
  %start = call i64 @tr_fs_clock()
  %sec64 = sext i32 %seconds to i64
  %limit = mul i64 %sec64, 1000000000
  br label %poll
poll:
  %w2 = call i32 @waitpid(i32 %p, ptr %st, i32 1)
  %got = icmp eq i32 %w2, %p
  br i1 %got, label %done, label %check
check:
  %err = icmp slt i32 %w2, 0
  br i1 %err, label %fail, label %clock
clock:
  %now = call i64 @tr_fs_clock()
  %spent = sub i64 %now, %start
  %over = icmp sgt i64 %spent, %limit
  br i1 %over, label %kill, label %sleep
sleep:
  ; 5 ms.
  store i64 0, ptr %nap, align 8
  %nsp = getelementptr i64, ptr %nap, i64 1
  store i64 5000000, ptr %nsp, align 8
  %z = call i32 @nanosleep(ptr %nap, ptr null)
  br label %poll
kill:
  %k = call i32 @kill(i32 %p, i32 9)
  %w3 = call i32 @waitpid(i32 %p, ptr %st, i32 0)
  ret i32 -2
done:
  %status = load i32, ptr %st, align 4
  %v = call i32 @fsu.status(i32 %status)
  ret i32 %v
fail:
  ret i32 -1
}

declare ptr @__errno_location()

; The error number of the last system call that failed on this thread.
define i32 @loco_fs_errno() {
  %p = call ptr @__errno_location()
  %n = load i32, ptr %p, align 4
  ret i32 %n
}

; Descriptor-relative cleanup of a single entry. Unlink first, so links (even
; dangling links) are removed themselves. Directories are opened without
; following links; all recursion and unlinking are relative to held descriptors.
declare i32 @openat(i32, ptr, i32, ...)
declare i32 @unlinkat(i32, ptr, i32)
declare i64 @readlinkat(i32, ptr, ptr, i64)
declare ptr @fdopendir(i32)
@fs.clean.root = private unnamed_addr constant [2 x i8] c"/\00"


define internal i32 @fs.clean_flags() {
  %nf = call i32 @fsu.nofollow()
  %directory = lshr i32 %nf, 1
  %flags = or i32 %nf, %directory
  ret i32 %flags
}

define internal i1 @fs.clean_dot(ptr %name) {
  %c = load i8, ptr %name
  %dot = icmp eq i8 %c, 46
  br i1 %dot, label %next, label %no
next:
  %p = getelementptr i8, ptr %name, i64 1
  %c2 = load i8, ptr %p
  %single = icmp eq i8 %c2, 0
  br i1 %single, label %yes, label %second
second:
  %pair = icmp eq i8 %c2, 46
  br i1 %pair, label %last, label %no
last:
  %q = getelementptr i8, ptr %name, i64 2
  %c3 = load i8, ptr %q
  %end = icmp eq i8 %c3, 0
  ret i1 %end
yes:
  ret i1 true
no:
  ret i1 false
}

define internal i32 @fs.clean_at(i32 %parent, ptr %name, i32 %depth) {
entry:
  %too = icmp uge i32 %depth, 256
  br i1 %too, label %fail, label %rootcheck
rootcheck:
  %root = icmp eq i32 %depth, 0
  br i1 %root, label %checklink, label %unlink
checklink:
  ; A non-directory regular file at the build root is unexpected: preserve
  ; it. A root symlink (including dangling) is unlinked without following.
  %one = alloca i8
  %len = call i64 @readlinkat(i32 %parent, ptr %name, ptr %one, i64 1)
  %link = icmp sge i64 %len, 0
  br i1 %link, label %unlink, label %rootmissing
rootmissing:
  %re = call i32 @loco_fs_errno()
  %rm = icmp eq i32 %re, 2
  br i1 %rm, label %done, label %opendir
unlink:
  %u = call i32 @unlinkat(i32 %parent, ptr %name, i32 0)
  %ok = icmp eq i32 %u, 0
  br i1 %ok, label %done, label %missing
missing:
  %err = call i32 @loco_fs_errno()
  %gone = icmp eq i32 %err, 2
  br i1 %gone, label %done, label %opendir
opendir:
  %flags = call i32 @fs.clean_flags()
  %fd = call i32 (i32, ptr, i32, ...) @openat(i32 %parent, ptr %name, i32 %flags)
  %bad = icmp slt i32 %fd, 0
  br i1 %bad, label %fail, label %stream
stream:

  %d = call ptr @fdopendir(i32 %fd)

  %null = icmp eq ptr %d, null
  br i1 %null, label %closefd, label %read
closefd:
  %fc = call i32 @close(i32 %fd)
  br label %fail
read:
  %e = call ptr @readdir(ptr %d)
  %end = icmp eq ptr %e, null
  br i1 %end, label %finish, label %item
item:
  %child = getelementptr i8, ptr %e, i64 19
  %dot = call i1 @fs.clean_dot(ptr %child)
  br i1 %dot, label %read, label %descend
descend:
  %next = add i32 %depth, 1
  %r = call i32 @fs.clean_at(i32 %fd, ptr %child, i32 %next)
  %childok = icmp eq i32 %r, 1
  br i1 %childok, label %read, label %closefail
closefail:
  %cf = call i32 @closedir(ptr %d)
  br label %fail
finish:
  %c = call i32 @closedir(ptr %d)
  %rd = call i32 @unlinkat(i32 %parent, ptr %name, i32 512)
  %removed = icmp eq i32 %rd, 0
  br i1 %removed, label %done, label %fail
done:
  ret i32 1
fail:
  ret i32 0
}

; Open every ancestor from the root, refusing links even if an ancestor is
; changed between checks. The supplied path comes from the project tool's cwd.
define i32 @tr_fs_clean(ptr %path) {
entry:
  %first = load i8, ptr %path
  %absolute = icmp eq i8 %first, 47
  br i1 %absolute, label %root, label %fail
root:
  %flags = call i32 @fs.clean_flags()
  %fd = call i32 @open(ptr @fs.clean.root, i32 %flags, i32 0)
  %bad = icmp slt i32 %fd, 0
  br i1 %bad, label %fail, label %start
start:
  %firstpart = getelementptr i8, ptr %path, i64 1
  br label %segment
segment:
  %parent = phi i32 [ %fd, %start ], [ %nextfd, %advance ]
  %name = phi ptr [ %firstpart, %start ], [ %nextpart, %advance ]
  br label %scan
scan:
  %at = phi ptr [ %name, %segment ], [ %following, %more ]
  %char = load i8, ptr %at
  %end = icmp eq i8 %char, 0
  br i1 %end, label %leaf, label %slash
slash:
  %sep = icmp eq i8 %char, 47
  br i1 %sep, label %ancestor, label %more
more:
  %following = getelementptr i8, ptr %at, i64 1
  br label %scan
ancestor:
  %empty = icmp eq ptr %at, %name
  br i1 %empty, label %closefail, label %part
part:
  store i8 0, ptr %at
  %dot = call i1 @fs.clean_dot(ptr %name)
  br i1 %dot, label %restorefail, label %openpart
openpart:
  %nextfd = call i32 (i32, ptr, i32, ...) @openat(i32 %parent, ptr %name, i32 %flags)
  store i8 47, ptr %at
  %invalid = icmp slt i32 %nextfd, 0
  br i1 %invalid, label %closefail, label %advance
advance:
  %c = call i32 @close(i32 %parent)
  %nextpart = getelementptr i8, ptr %at, i64 1
  br label %segment
restorefail:
  store i8 47, ptr %at
  br label %closefail
leaf:
  %emptyleaf = icmp eq ptr %at, %name
  %leafdot = call i1 @fs.clean_dot(ptr %name)
  %invalidleaf = or i1 %emptyleaf, %leafdot
  br i1 %invalidleaf, label %closefail, label %clean
clean:
  %r = call i32 @fs.clean_at(i32 %parent, ptr %name, i32 0)
  %x = call i32 @close(i32 %parent)
  ret i32 %r
closefail:
  %z = call i32 @close(i32 %parent)
  br label %fail
fail:
  ret i32 0
}

; Explicit incremental cache; Linux x86-64 only. The held directory is
; opened by walking every component without following links. Cache records
; are read and replaced relative to this directory and never reopened by path.
declare i32 @mkdirat(i32, ptr, i32)
declare i32 @renameat(i32, ptr, i32, ptr)
declare i32 @fstat(i32, ptr)
declare i32 @geteuid()
@fs.cache.build = private unnamed_addr constant [6 x i8] c"build\00"
@fs.cache.name = private unnamed_addr constant [22 x i8] c".train-incremental-v1\00"
@fs.cache.fd = internal global i32 -1

define internal i32 @fs.cache_root(ptr %path) {
entry:
  %first = load i8, ptr %path
  %absolute = icmp eq i8 %first, 47
  br i1 %absolute, label %root, label %fail
root:
  %flags = or i32 196608, 524288
  %fd = call i32 @open(ptr @fs.clean.root, i32 %flags, i32 0)
  %bad = icmp slt i32 %fd, 0
  br i1 %bad, label %fail, label %start
start:
  %firstpart = getelementptr i8, ptr %path, i64 1
  br label %segment
segment:
  %parent = phi i32 [ %fd, %start ], [ %nextfd, %advance ]
  %name = phi ptr [ %firstpart, %start ], [ %nextpart, %advance ]
  %initial = load i8, ptr %name
  %finished = icmp eq i8 %initial, 0
  br i1 %finished, label %done, label %scan
scan:
  %at = phi ptr [ %name, %segment ], [ %following, %more ]
  %char = load i8, ptr %at
  %end = icmp eq i8 %char, 0
  %sep = icmp eq i8 %char, 47
  %stop = or i1 %end, %sep
  br i1 %stop, label %part, label %more
more:
  %following = getelementptr i8, ptr %at, i64 1
  br label %scan
part:
  %empty = icmp eq ptr %at, %name
  br i1 %empty, label %closefail, label %terminate
terminate:
  store i8 0, ptr %at
  %dot = call i1 @fs.clean_dot(ptr %name)
  br i1 %dot, label %restorefail, label %openpart
openpart:
  %nextfd = call i32 (i32, ptr, i32, ...) @openat(i32 %parent, ptr %name, i32 %flags)
  store i8 %char, ptr %at
  %invalid = icmp slt i32 %nextfd, 0
  br i1 %invalid, label %closefail, label %advance
advance:
  %c = call i32 @close(i32 %parent)
  %nextpart0 = getelementptr i8, ptr %at, i64 1
  %nextpart = select i1 %end, ptr %at, ptr %nextpart0
  br label %segment
restorefail:
  store i8 %char, ptr %at
  br label %closefail
closefail:
  %z = call i32 @close(i32 %parent)
  br label %fail
done:
  ret i32 %parent
fail:
  ret i32 -1
}

define i32 @tr_fs_cache_open(ptr %root) {
entry:
  %old = load i32, ptr @fs.cache.fd, align 4
  %had = icmp sge i32 %old, 0
  br i1 %had, label %reset, label %walk
reset:
  %oc = call i32 @close(i32 %old)
  store i32 -1, ptr @fs.cache.fd, align 4
  br label %walk
walk:
  %base = call i32 @fs.cache_root(ptr %root)
  %bad = icmp slt i32 %base, 0
  br i1 %bad, label %fail, label %build
build:
  %mb = call i32 @mkdirat(i32 %base, ptr @fs.cache.build, i32 448)
  %b = call i32 (i32, ptr, i32, ...) @openat(i32 %base, ptr @fs.cache.build, i32 720896)
  %bc = call i32 @close(i32 %base)
  %bb = icmp slt i32 %b, 0
  br i1 %bb, label %fail, label %cache
cache:
  %mc = call i32 @mkdirat(i32 %b, ptr @fs.cache.name, i32 448)
  %fd = call i32 (i32, ptr, i32, ...) @openat(i32 %b, ptr @fs.cache.name, i32 720896)
  %cb = call i32 @close(i32 %b)
  %fb = icmp slt i32 %fd, 0
  br i1 %fb, label %fail, label %inspect
inspect:
  ; linux x86-64 struct stat: mode at 24, uid at 28. Only opened in
  ; the native Linux x86-64 project tool, never in ARM or other tools.
  %st = alloca [144 x i8], align 8
  %rc = call i32 @fstat(i32 %fd, ptr %st)
  %badst = icmp ne i32 %rc, 0
  br i1 %badst, label %closefail, label %mode
mode:
  %modep = getelementptr i8, ptr %st, i64 24
  %m = load i32, ptr %modep, align 4
  %others = and i32 %m, 63
  %private = icmp eq i32 %others, 0
  %uidp = getelementptr i8, ptr %st, i64 28
  %owner = load i32, ptr %uidp, align 4
  %uid = call i32 @geteuid()
  %owned = icmp eq i32 %owner, %uid
  %ok = and i1 %private, %owned
  br i1 %ok, label %done, label %closefail
done:
  store i32 %fd, ptr @fs.cache.fd, align 4
  ret i32 1
closefail:
  %cf = call i32 @close(i32 %fd)
  br label %fail
fail:
  ret i32 0
}

define ptr @tr_fs_cache_read(ptr %key, ptr %mode, ptr %sizeout) {
entry:
  %cachefd = load i32, ptr @fs.cache.fd, align 4
  %none = icmp slt i32 %cachefd, 0
  br i1 %none, label %fail, label %open
open:
  ; O_RDONLY | O_NOFOLLOW | O_CLOEXEC | O_NONBLOCK (FIFO cannot hang).
  %fd = call i32 (i32, ptr, i32, ...) @openat(i32 %cachefd, ptr %key, i32 657408)
  %not = icmp slt i32 %fd, 0
  br i1 %not, label %fail, label %stat
stat:
  %st = alloca [144 x i8], align 8
  %rc = call i32 @fstat(i32 %fd, ptr %st)
  %badst = icmp ne i32 %rc, 0
  br i1 %badst, label %closefail, label %inspect
inspect:
  %modep = getelementptr i8, ptr %st, i64 24
  %bits = load i32, ptr %modep, align 4
  %kind = and i32 %bits, 61440
  %regular = icmp eq i32 %kind, 32768
  %other = and i32 %bits, 63
  %private = icmp eq i32 %other, 0
  %uidp = getelementptr i8, ptr %st, i64 28
  %owner = load i32, ptr %uidp, align 4
  %uid = call i32 @geteuid()
  %owned = icmp eq i32 %owner, %uid
  %restricted = and i1 %private, %owned
  %valid = and i1 %restricted, %regular
  %sizep = getelementptr i8, ptr %st, i64 48
  %size = load i64, ptr %sizep, align 8
  %min = icmp sge i64 %size, 129
  %max = icmp sle i64 %size, 67108993
  %range = and i1 %min, %max
  %ok = and i1 %valid, %range
  br i1 %ok, label %stream, label %closefail
stream:
  %f = call ptr @fdopen(i32 %fd, ptr %mode)
  %missing = icmp eq ptr %f, null
  br i1 %missing, label %closefail, label %done
done:
  store i64 %size, ptr %sizeout, align 8
  ret ptr %f
closefail:
  %c = call i32 @close(i32 %fd)
  br label %fail
fail:
  ret ptr null
}

define ptr @tr_fs_cache_write(ptr %tmp, ptr %mode) {
entry:
  %cachefd = load i32, ptr @fs.cache.fd, align 4
  %none = icmp slt i32 %cachefd, 0
  br i1 %none, label %fail, label %open
open:
  ; O_WRONLY | O_CREAT | O_EXCL | O_NOFOLLOW | O_CLOEXEC, 0600.
  %fd = call i32 (i32, ptr, i32, ...) @openat(i32 %cachefd, ptr %tmp, i32 655553, i32 384)
  %bad = icmp slt i32 %fd, 0
  br i1 %bad, label %fail, label %stream
stream:
  %f = call ptr @fdopen(i32 %fd, ptr %mode)
  %missing = icmp eq ptr %f, null
  br i1 %missing, label %closefail, label %done
done:
  ret ptr %f
closefail:
  %c = call i32 @close(i32 %fd)
  %u = call i32 @unlinkat(i32 %cachefd, ptr %tmp, i32 0)
  br label %fail
fail:
  ret ptr null
}

define void @tr_fs_cache_finish(ptr %tmp, ptr %key, i32 %good) {
entry:
  %fd = load i32, ptr @fs.cache.fd, align 4
  %none = icmp slt i32 %fd, 0
  br i1 %none, label %done, label %check
check:
  %ok = icmp eq i32 %good, 1
  br i1 %ok, label %rename, label %cleanup
rename:
  %r = call i32 @renameat(i32 %fd, ptr %tmp, i32 %fd, ptr %key)
  %renamed = icmp eq i32 %r, 0
  br i1 %renamed, label %done, label %cleanup
cleanup:
  %u = call i32 @unlinkat(i32 %fd, ptr %tmp, i32 0)
  br label %done
done:
  ret void
}
