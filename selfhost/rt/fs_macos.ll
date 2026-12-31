; Operating-system layer of fs.ll for macOS (arm64 and x86-64, libSystem): the
; counterpart of fs_unix.ll, with Darwin's values. What differs from Linux:
;   - `open` flags: O_CREAT 0x200, O_TRUNC 0x400, O_NOFOLLOW 0x100;
;   - `open` is called as the variadic function it is: on arm64 Darwin a
;     variadic argument (the mode) is passed on the stack, not in a register;
;   - `dirent.d_name` is at byte 21 (64-bit inodes). On x86-64 that layout
;     belongs to `opendir$INODE64`/`readdir$INODE64` (the plain names are the
;     32-bit-inode functions kept for old binaries); arm64 has only the plain
;     names, with the 64-bit layout. The IR has no target triple, so the
;     pair is looked up at run time with `dlsym` (`fsm.dirfns`);
;   - CLOCK_MONOTONIC is 6;
;   - the environment is reached through `_NSGetEnviron`.

declare i32 @access(ptr, i32)
declare ptr @opendir(ptr)
declare ptr @readdir(ptr)
declare i32 @closedir(ptr)
declare ptr @realpath(ptr, ptr)
declare ptr @getcwd(ptr, i64)
declare i32 @mkdir(ptr, i32)
declare i32 @rmdir(ptr)
declare i32 @open(ptr, i32, ...)
declare ptr @dlsym(ptr, ptr)
declare i32 @dup(i32)
declare i32 @dup2(i32, i32)
declare i32 @close(i32)
declare i64 @strlen(ptr)

@fsu.dir = internal global ptr null
@fsm.opendir = internal global ptr null
@fsm.readdir = internal global ptr null
@fsm.opendir_name = private unnamed_addr constant [16 x i8] c"opendir$INODE64\00"
@fsm.readdir_name = private unnamed_addr constant [16 x i8] c"readdir$INODE64\00"

; Choose the `opendir`/`readdir` pair whose `dirent` has 64-bit inodes: the
; `$INODE64` functions when the C library has them (x86-64), else the plain
; ones (arm64). RTLD_DEFAULT is -2 on Darwin.
define internal void @fsm.dirfns() {
entry:
  %have = load ptr, ptr @fsm.opendir, align 8
  %set = icmp ne ptr %have, null
  br i1 %set, label %done, label %look
look:
  %o = call ptr @dlsym(ptr inttoptr (i64 -2 to ptr), ptr @fsm.opendir_name)
  %r = call ptr @dlsym(ptr inttoptr (i64 -2 to ptr), ptr @fsm.readdir_name)
  %no = icmp eq ptr %o, null
  %nr = icmp eq ptr %r, null
  %plain = or i1 %no, %nr
  %of = select i1 %plain, ptr @opendir, ptr %o
  %rf = select i1 %plain, ptr @readdir, ptr %r
  store ptr %rf, ptr @fsm.readdir, align 8
  store ptr %of, ptr @fsm.opendir, align 8
  br label %done
done:
  ret void
}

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
  call void @fsm.dirfns()
  %of = load ptr, ptr @fsm.opendir, align 8
  %d = call ptr %of(ptr %path)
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
  %rf = load ptr, ptr @fsm.readdir, align 8
  %e = call ptr %rf(ptr %d)
  %end = icmp eq ptr %e, null
  br i1 %end, label %no, label %have
have:
  %name = getelementptr i8, ptr %e, i64 21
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

; O_WRONLY|O_CREAT|O_TRUNC (0x601), mode 0644.
define i32 @tr_fs_open_out(ptr %path) {
  %r = call i32 (ptr, i32, ...) @open(ptr %path, i32 1537, i32 420)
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
  ; O_WRONLY|O_CREAT|O_TRUNC|O_NOFOLLOW (0x701), mode 0600.
  %fd = call i32 (ptr, i32, ...) @open(ptr %path, i32 1793, i32 384)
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

declare i32 @fchmod(i32, i32)
declare ptr @fdopen(i32, ptr)
declare i64 @lseek(i32, i64, i32)

; Create (or empty) the file at `path` for writing, mode 0600, without
; following a symlink (O_WRONLY|O_CREAT|O_TRUNC|O_NOFOLLOW), restrict an
; existing file through the same descriptor, and return a stream over that
; descriptor (`mode` is "wb"), so nothing is reopened by path. Null on failure.
define ptr @tr_fs_private_open(ptr %path, ptr %mode) {
entry:
  %fd = call i32 (ptr, i32, ...) @open(ptr %path, i32 1793, i32 384)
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

; The size in bytes of the file at `path` (O_RDONLY|O_NOFOLLOW = 0x100, then
; lseek to the end), or -1 when it cannot be opened.
define i64 @tr_fs_size(ptr %path) {
entry:
  %fd = call i32 (ptr, i32, ...) @open(ptr %path, i32 256, i32 0)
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
declare ptr @_NSGetEnviron()

@fsu.null = private unnamed_addr constant [10 x i8] c"/dev/null\00"

; Nanoseconds on a monotonic clock (CLOCK_MONOTONIC, which is 6 on Darwin).
define i64 @tr_fs_clock() {
  %ts = alloca [2 x i64], align 8
  %r = call i32 @clock_gettime(i32 6, ptr %ts)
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
  %o2 = call i32 @posix_spawn_file_actions_addopen(ptr %fa, i32 2, ptr %errfile, i32 1537, i32 420)
  store ptr %exe, ptr %argv, align 8
  %a1 = getelementptr ptr, ptr %argv, i64 1
  store ptr null, ptr %a1, align 8
  %envp = call ptr @_NSGetEnviron()
  %env = load ptr, ptr %envp, align 8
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

declare ptr @__error()

; The error number of the last system call that failed on this thread.
define i32 @loco_fs_errno() {
  %p = call ptr @__error()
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
@fs.clean.fdname = private unnamed_addr constant [18 x i8] c"fdopendir$INODE64\00"

define internal i32 @fs.clean_flags() {
  %flags = add i32 0, 1048832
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

  call void @fsm.dirfns()
  %fdvariant = call ptr @dlsym(ptr inttoptr (i64 -2 to ptr), ptr @fs.clean.fdname)
  %plain = icmp eq ptr %fdvariant, null
  %df = select i1 %plain, ptr @fdopendir, ptr %fdvariant
  %d = call ptr %df(i32 %fd)

  %null = icmp eq ptr %d, null
  br i1 %null, label %closefd, label %read
closefd:
  %fc = call i32 @close(i32 %fd)
  br label %fail
read:
  %rf = load ptr, ptr @fsm.readdir, align 8
  %e = call ptr %rf(ptr %d)
  %end = icmp eq ptr %e, null
  br i1 %end, label %finish, label %item
item:
  %child = getelementptr i8, ptr %e, i64 21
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
  %rd = call i32 @unlinkat(i32 %parent, ptr %name, i32 128)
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
  %fd = call i32 (ptr, i32, ...) @open(ptr @fs.clean.root, i32 %flags)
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

; The trusted incremental cache is currently Linux x86-64 only.
define i32 @tr_fs_cache_open(ptr %root) { ret i32 0 }
define ptr @tr_fs_cache_read(ptr %key, ptr %mode, ptr %sizeout) { ret ptr null }
define ptr @tr_fs_cache_write(ptr %tmp, ptr %mode) { ret ptr null }
define void @tr_fs_cache_finish(ptr %tmp, ptr %key, i32 %good) { ret void }
