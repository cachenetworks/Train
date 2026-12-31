; Operating-system layer of fs.ll for Windows (Win32 and the UCRT).

declare i32 @GetFileAttributesA(ptr)
declare i32 @GetFinalPathNameByHandleA(ptr, ptr, i32, i32)
declare i32 @CloseHandle(ptr)
declare ptr @FindFirstFileA(ptr, ptr)
declare i32 @FindNextFileA(ptr, ptr)
declare i32 @FindClose(ptr)
declare ptr @_getcwd(ptr, i32)
declare i32 @_mkdir(ptr)
declare i32 @_rmdir(ptr)
declare i32 @_open(ptr, i32, i32)
declare i32 @_dup(i32)
declare i32 @_dup2(i32, i32)
declare i32 @_close(i32)
declare i32 @_setmode(i32, i32)
declare i64 @strlen(ptr)

@fsw.pattern = internal global [8200 x i8] zeroinitializer
@fsw.data = internal global [320 x i8] zeroinitializer
@fsw.find = internal global ptr null
@fsw.pending = internal global i1 false

; 0 missing, 1 file, 2 directory.
define i32 @tr_fs_kind(ptr %path) {
entry:
  %a = call i32 @GetFileAttributesA(ptr %path)
  %bad = icmp eq i32 %a, -1
  br i1 %bad, label %no, label %some
some:
  %d = and i32 %a, 16
  %isdir = icmp ne i32 %d, 0
  %r = select i1 %isdir, i32 2, i32 1
  ret i32 %r
no:
  ret i32 0
}

; The final path (`\\?\C:\...`), like Rust's `canonicalize`.
define i32 @tr_fs_canon(ptr %path, ptr %out, i64 %cap) {
entry:
  ; 0x02000000 backup semantics (directories), share read|write|delete, open existing.
  %h = call ptr @CreateFileA(ptr %path, i32 0, i32 7, ptr null, i32 3, i32 33554432, ptr null)
  %bad = icmp eq ptr %h, inttoptr (i64 -1 to ptr)
  br i1 %bad, label %no, label %got
got:
  %c = trunc i64 %cap to i32
  %n = call i32 @GetFinalPathNameByHandleA(ptr %h, ptr %out, i32 %c, i32 0)
  %x = call i32 @CloseHandle(ptr %h)
  %zero = icmp eq i32 %n, 0
  %big = icmp uge i32 %n, %c
  %fail = or i1 %zero, %big
  br i1 %fail, label %no, label %yes
yes:
  ret i32 1
no:
  ret i32 0
}

define i32 @tr_fs_cwd(ptr %out, i64 %cap) {
  %c = trunc i64 %cap to i32
  %p = call ptr @_getcwd(ptr %out, i32 %c)
  %bad = icmp eq ptr %p, null
  %r = select i1 %bad, i32 0, i32 1
  ret i32 %r
}

; Start listing the directory: 1 if it can be listed (even when empty).
define i32 @tr_fs_list_open(ptr %path) {
entry:
  %n = call i64 @strlen(ptr %path)
  %fits = icmp ult i64 %n, 8190
  br i1 %fits, label %copy, label %no
copy:
  %i = phi i64 [ 0, %entry ], [ %j, %body ]
  %done = icmp uge i64 %i, %n
  br i1 %done, label %star, label %body
body:
  %s = getelementptr i8, ptr %path, i64 %i
  %c = load i8, ptr %s, align 1
  %d = getelementptr i8, ptr @fsw.pattern, i64 %i
  store i8 %c, ptr %d, align 1
  %j = add i64 %i, 1
  br label %copy
star:
  %nz = icmp ugt i64 %n, 0
  br i1 %nz, label %lastc, label %addsep
lastc:
  %li = sub i64 %n, 1
  %lp = getelementptr i8, ptr %path, i64 %li
  %l = load i8, ptr %lp, align 1
  %slash = icmp eq i8 %l, 47
  %back = icmp eq i8 %l, 92
  %sep = or i1 %slash, %back
  br i1 %sep, label %nosep, label %addsep
addsep:
  %e0 = getelementptr i8, ptr @fsw.pattern, i64 %n
  store i8 92, ptr %e0, align 1
  %n1 = add i64 %n, 1
  br label %finish
nosep:
  br label %finish
finish:
  %at = phi i64 [ %n1, %addsep ], [ %n, %nosep ]
  %sp = getelementptr i8, ptr @fsw.pattern, i64 %at
  store i8 42, ptr %sp, align 1
  %zp = getelementptr i8, ptr %sp, i64 1
  store i8 0, ptr %zp, align 1
  call void @tr_fs_list_close()
  %h = call ptr @FindFirstFileA(ptr @fsw.pattern, ptr @fsw.data)
  %bad = icmp eq ptr %h, inttoptr (i64 -1 to ptr)
  br i1 %bad, label %no, label %yes
yes:
  store ptr %h, ptr @fsw.find, align 8
  store i1 true, ptr @fsw.pending, align 1
  ret i32 1
no:
  ret i32 0
}

define i32 @tr_fs_list_next(ptr %out, i64 %cap) {
entry:
  %h = load ptr, ptr @fsw.find, align 8
  %none = icmp eq ptr %h, null
  br i1 %none, label %no, label %have
have:
  %pending = load i1, ptr @fsw.pending, align 1
  br i1 %pending, label %use, label %advance
advance:
  %r = call i32 @FindNextFileA(ptr %h, ptr @fsw.data)
  %ok = icmp ne i32 %r, 0
  br i1 %ok, label %use, label %no
use:
  store i1 false, ptr @fsw.pending, align 1
  %name = getelementptr i8, ptr @fsw.data, i64 44
  %n = call i64 @strlen(ptr %name)
  %fits = icmp ult i64 %n, %cap
  br i1 %fits, label %copy, label %no
copy:
  %i = phi i64 [ 0, %use ], [ %j, %body ]
  %done = icmp ugt i64 %i, %n
  br i1 %done, label %yes, label %body
body:
  %s = getelementptr i8, ptr %name, i64 %i
  %c = load i8, ptr %s, align 1
  %d = getelementptr i8, ptr %out, i64 %i
  store i8 %c, ptr %d, align 1
  %j = add i64 %i, 1
  br label %copy
yes:
  ret i32 1
no:
  ret i32 0
}

define void @tr_fs_list_close() {
entry:
  %h = load ptr, ptr @fsw.find, align 8
  %none = icmp eq ptr %h, null
  br i1 %none, label %done, label %close
close:
  %r = call i32 @FindClose(ptr %h)
  store ptr null, ptr @fsw.find, align 8
  br label %done
done:
  ret void
}

define i32 @tr_fs_mkdir(ptr %path) {
  %r = call i32 @_mkdir(ptr %path)
  ret i32 %r
}

define i32 @tr_fs_rmdir(ptr %path) {
  %r = call i32 @_rmdir(ptr %path)
  ret i32 %r
}

; Open for writing: binary, create, truncate (_O_BINARY|_O_WRONLY|_O_CREAT|_O_TRUNC).
define i32 @tr_fs_open_out(ptr %path) {
  %r = call i32 @_open(ptr %path, i32 33537, i32 384)
  ret i32 %r
}

define i32 @tr_fs_dup(i32 %fd) {
  %r = call i32 @_dup(i32 %fd)
  ret i32 %r
}

define i32 @tr_fs_dup2(i32 %a, i32 %b) {
  %r = call i32 @_dup2(i32 %a, i32 %b)
  ret i32 %r
}

define i32 @tr_fs_close(i32 %fd) {
  %r = call i32 @_close(i32 %fd)
  ret i32 %r
}

define void @tr_fs_binary(i32 %fd) {
  %r = call i32 @_setmode(i32 %fd, i32 32768)
  ret void
}

; ---------------------------------------------------------------- processes

declare i64 @_spawnvp(i32, ptr, ptr)

; Run `exe` (searched on PATH when it is a bare name) with the command line
; `line` and wait for it. Its exit status, or -1 if it could not be started.
; `_spawnvp` joins its arguments with spaces, so one can be the whole line.
define i32 @tr_fs_exec(ptr %exe, ptr %line) {
  %argv = alloca [2 x ptr], align 8
  store ptr %line, ptr %argv, align 8
  %end = getelementptr i8, ptr %argv, i64 8
  store ptr null, ptr %end, align 8
  %r = call i64 @_spawnvp(i32 0, ptr %exe, ptr %argv)
  %v = trunc i64 %r to i32
  ret i32 %v
}

declare ptr @CreateFileA(ptr, i32, i32, ptr, i32, i32, ptr)
declare i32 @CreateProcessA(ptr, ptr, ptr, ptr, i32, i32, ptr, ptr, ptr, ptr)
declare i32 @WaitForSingleObject(ptr, i32)
declare i32 @TerminateProcess(ptr, i32)
declare i32 @GetExitCodeProcess(ptr, ptr)

@fsw.cmd = internal global [8210 x i8] zeroinitializer
@fsw.nul = private unnamed_addr constant [4 x i8] c"NUL\00"

; Run the program at `exe` with standard input and output on NUL and standard
; error in the file `errfile`. Returns its exit status, -2 when it was killed
; after `seconds` (no limit when `seconds` is 0 or less), -1 when it could not
; be started.
define i32 @tr_fs_spawn(ptr %exe, ptr %errfile, i32 %seconds) {
entry:
  %sa = alloca [24 x i8], align 8
  %si = alloca [104 x i8], align 8
  %pi = alloca [24 x i8], align 8
  %code = alloca i32, align 4
  call void @llvm.memset.p0.i64(ptr %sa, i8 0, i64 24, i1 false)
  call void @llvm.memset.p0.i64(ptr %si, i8 0, i64 104, i1 false)
  call void @llvm.memset.p0.i64(ptr %pi, i8 0, i64 24, i1 false)
  store i32 24, ptr %sa, align 4
  %inh = getelementptr i8, ptr %sa, i64 16
  store i32 1, ptr %inh, align 4
  ; The command line: "exe"
  %n = call i64 @strlen(ptr %exe)
  %fits = icmp ult i64 %n, 8200
  br i1 %fits, label %build, label %fail
build:
  store i8 34, ptr @fsw.cmd, align 1
  br label %copy
copy:
  %i = phi i64 [ 0, %build ], [ %j, %body ]
  %done = icmp uge i64 %i, %n
  br i1 %done, label %close, label %body
body:
  %s = getelementptr i8, ptr %exe, i64 %i
  %c = load i8, ptr %s, align 1
  %at = add i64 %i, 1
  %d = getelementptr i8, ptr @fsw.cmd, i64 %at
  store i8 %c, ptr %d, align 1
  %j = add i64 %i, 1
  br label %copy
close:
  %q1 = add i64 %n, 1
  %qp = getelementptr i8, ptr @fsw.cmd, i64 %q1
  store i8 34, ptr %qp, align 1
  %q2 = add i64 %n, 2
  %zp = getelementptr i8, ptr @fsw.cmd, i64 %q2
  store i8 0, ptr %zp, align 1
  ; 0xC0000000 read and write, share 3, open existing.
  %nul = call ptr @CreateFileA(ptr @fsw.nul, i32 -1073741824, i32 3, ptr %sa, i32 3, i32 128, ptr null)
  %nulbad = icmp eq ptr %nul, inttoptr (i64 -1 to ptr)
  br i1 %nulbad, label %fail, label %errfile_open
errfile_open:
  ; GENERIC_WRITE, share 3, create always.
  %err = call ptr @CreateFileA(ptr %errfile, i32 1073741824, i32 3, ptr %sa, i32 2, i32 128, ptr null)
  %errbad = icmp eq ptr %err, inttoptr (i64 -1 to ptr)
  br i1 %errbad, label %fail_nul, label %launch
launch:
  store i32 104, ptr %si, align 4
  %flags = getelementptr i8, ptr %si, i64 60
  store i32 256, ptr %flags, align 4
  %hin = getelementptr i8, ptr %si, i64 80
  store ptr %nul, ptr %hin, align 8
  %hout = getelementptr i8, ptr %si, i64 88
  store ptr %nul, ptr %hout, align 8
  %herr = getelementptr i8, ptr %si, i64 96
  store ptr %err, ptr %herr, align 8
  %ok = call i32 @CreateProcessA(ptr null, ptr @fsw.cmd, ptr null, ptr null, i32 1, i32 0, ptr null, ptr null, ptr %si, ptr %pi)
  %started = icmp ne i32 %ok, 0
  br i1 %started, label %wait, label %fail_both
wait:
  %proc = load ptr, ptr %pi, align 8
  %ms1 = mul i32 %seconds, 1000
  ; INFINITE (0xFFFFFFFF) without a limit.
  %unlimited = icmp sle i32 %seconds, 0
  %ms = select i1 %unlimited, i32 -1, i32 %ms1
  %w = call i32 @WaitForSingleObject(ptr %proc, i32 %ms)
  %timed = icmp eq i32 %w, 258
  br i1 %timed, label %kill, label %exit
kill:
  %t = call i32 @TerminateProcess(ptr %proc, i32 1)
  %w2 = call i32 @WaitForSingleObject(ptr %proc, i32 5000)
  %thr1 = getelementptr i8, ptr %pi, i64 8
  %th1 = load ptr, ptr %thr1, align 8
  %c1 = call i32 @CloseHandle(ptr %th1)
  %c2 = call i32 @CloseHandle(ptr %proc)
  %c3 = call i32 @CloseHandle(ptr %nul)
  %c4 = call i32 @CloseHandle(ptr %err)
  ret i32 -2
exit:
  %g = call i32 @GetExitCodeProcess(ptr %proc, ptr %code)
  %status = load i32, ptr %code, align 4
  %thr2 = getelementptr i8, ptr %pi, i64 8
  %th2 = load ptr, ptr %thr2, align 8
  %c5 = call i32 @CloseHandle(ptr %th2)
  %c6 = call i32 @CloseHandle(ptr %proc)
  %c7 = call i32 @CloseHandle(ptr %nul)
  %c8 = call i32 @CloseHandle(ptr %err)
  ret i32 %status
fail_both:
  %c9 = call i32 @CloseHandle(ptr %err)
  br label %fail_nul
fail_nul:
  %c10 = call i32 @CloseHandle(ptr %nul)
  br label %fail
fail:
  ret i32 -1
}

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

declare ptr @LoadLibraryA(ptr)
declare ptr @GetProcAddress(ptr, ptr)
declare ptr @LocalFree(ptr)

@fsw.advapi = private unnamed_addr constant [13 x i8] c"advapi32.dll\00"
@fsw.build = private unnamed_addr constant [29 x i8] c"BuildExplicitAccessWithNameA\00"
@fsw.entries = private unnamed_addr constant [17 x i8] c"SetEntriesInAclA\00"
@fsw.apply = private unnamed_addr constant [22 x i8] c"SetNamedSecurityInfoA\00"
@fsw.user = private unnamed_addr constant [13 x i8] c"CURRENT_USER\00"

; Replace the access list of `path` by one that names only the current user and
; inherits nothing. A directory hands it on to what is made inside. True on success.
; Loaded by name, so that no link line needs advapi32.
define internal i1 @fsw.restrict(ptr %path) {
entry:
  %access = alloca [48 x i8], align 8
  %acl = alloca ptr, align 8
  store ptr null, ptr %acl, align 8
  %dll = call ptr @LoadLibraryA(ptr @fsw.advapi)
  %nodll = icmp eq ptr %dll, null
  br i1 %nodll, label %no, label %find
find:
  %build = call ptr @GetProcAddress(ptr %dll, ptr @fsw.build)
  %entries = call ptr @GetProcAddress(ptr %dll, ptr @fsw.entries)
  %apply = call ptr @GetProcAddress(ptr %dll, ptr @fsw.apply)
  %b0 = icmp eq ptr %build, null
  %b1 = icmp eq ptr %entries, null
  %b2 = icmp eq ptr %apply, null
  %b3 = or i1 %b0, %b1
  %b4 = or i1 %b3, %b2
  br i1 %b4, label %no, label %make
make:
  ; GENERIC_ALL, SET_ACCESS, inherited by files and directories inside.
  call void %build(ptr %access, ptr @fsw.user, i32 268435456, i32 2, i32 3)
  %e = call i32 %entries(i32 1, ptr %access, ptr null, ptr %acl)
  %ebad = icmp ne i32 %e, 0
  br i1 %ebad, label %no, label %set
set:
  %list = load ptr, ptr %acl, align 8
  ; SE_FILE_OBJECT; DACL_SECURITY_INFORMATION | PROTECTED_DACL_SECURITY_INFORMATION.
  %a = call i32 %apply(ptr %path, i32 1, i32 -2147483644, ptr null, ptr null, ptr %list, ptr null)
  %f = call ptr @LocalFree(ptr %list)
  %ok = icmp eq i32 %a, 0
  ret i1 %ok
no:
  ret i1 false
}

; A directory or an empty file that only this user can use; see
; `loco_fs_private`. 1 on success.
; Untested: written without a Windows machine.
define i32 @tr_fs_private(ptr %path, i32 %dir) {
entry:
  %isdir = icmp ne i32 %dir, 0
  br i1 %isdir, label %mk, label %file
mk:
  %m = call i32 @_mkdir(ptr %path)
  %mok = icmp eq i32 %m, 0
  br i1 %mok, label %limit, label %no
limit:
  %lok = call i1 @fsw.restrict(ptr %path)
  %lv = zext i1 %lok to i32
  ret i32 %lv
file:
  ; _O_WRONLY|_O_CREAT|_O_TRUNC|_O_BINARY, _S_IREAD|_S_IWRITE.
  %fd = call i32 @_open(ptr %path, i32 33537, i32 384)
  %bad = icmp slt i32 %fd, 0
  br i1 %bad, label %no, label %opened
opened:
  %c = call i32 @_close(i32 %fd)
  br label %limit
no:
  ret i32 0
}

declare ptr @_fdopen(i32, ptr)
declare i64 @_lseeki64(i32, i64, i32)

; Create (or empty) the file at `path` for writing and return a stream over
; the same descriptor (`mode` is "wb"), so nothing is reopened by path. It is
; restricted while it is still empty. Null on failure.
define ptr @tr_fs_private_open(ptr %path, ptr %mode) {
entry:
  ; _O_WRONLY|_O_CREAT|_O_TRUNC|_O_BINARY, _S_IREAD|_S_IWRITE.
  %fd = call i32 @_open(ptr %path, i32 33537, i32 384)
  %bad = icmp slt i32 %fd, 0
  br i1 %bad, label %no, label %opened
opened:
  %lok = call i1 @fsw.restrict(ptr %path)
  br i1 %lok, label %stream, label %close
stream:
  %f = call ptr @_fdopen(i32 %fd, ptr %mode)
  %fbad = icmp eq ptr %f, null
  br i1 %fbad, label %close, label %yes
yes:
  ret ptr %f
close:
  %c = call i32 @_close(i32 %fd)
  br label %no
no:
  ret ptr null
}

; The size in bytes of the file at `path` (_O_RDONLY|_O_BINARY, then
; _lseeki64 to the end), or -1 when it cannot be opened. Untested: written
; without a Windows machine.
define i64 @tr_fs_size(ptr %path) {
entry:
  %fd = call i32 @_open(ptr %path, i32 32768, i32 0)
  %bad = icmp slt i32 %fd, 0
  br i1 %bad, label %no, label %opened
opened:
  %n = call i64 @_lseeki64(i32 %fd, i64 0, i32 2)
  %c = call i32 @_close(i32 %fd)
  ret i64 %n
no:
  ret i64 -1
}

declare i32 @_isatty(i32)

; Untested: written without a Windows machine.
define i32 @tr_fs_stdin_tty() {
  %r = call i32 @_isatty(i32 0)
  %t = icmp ne i32 %r, 0
  %v = zext i1 %t to i32
  ret i32 %v
}

define i32 @tr_fs_stderr_tty() {
  %r = call i32 @_isatty(i32 2)
  %t = icmp ne i32 %r, 0
  %v = zext i1 %t to i32
  ret i32 %v
}

; ---------------------------------------------------------------- clock

declare i32 @QueryPerformanceCounter(ptr)
declare i32 @QueryPerformanceFrequency(ptr)

; Nanoseconds on the performance counter (monotonic). Untested: written
; without a Windows machine.
define i64 @tr_fs_clock() {
  %c = alloca i64, align 8
  %f = alloca i64, align 8
  %r1 = call i32 @QueryPerformanceCounter(ptr %c)
  %r2 = call i32 @QueryPerformanceFrequency(ptr %f)
  %count = load i64, ptr %c, align 8
  %freq = load i64, ptr %f, align 8
  ; count / freq seconds, split to avoid overflowing count * 10^9.
  %whole = udiv i64 %count, %freq
  %part = urem i64 %count, %freq
  %a = mul i64 %whole, 1000000000
  %b = mul i64 %part, 1000000000
  %c2 = udiv i64 %b, %freq
  %t = add i64 %a, %c2
  ret i64 %t
}

; The error number of the last failure; not used on Windows, where the wording
; follows from what the path names.
define i32 @loco_fs_errno() {
  ret i32 0
}

; Directory cleanup using no-follow handles. Keep each non-reparse ancestor
; open without FILE_SHARE_DELETE until all of its children have been visited.
; Thus a directory cannot be replaced by a junction while its names are used.
declare i32 @GetLastError()
declare i32 @GetFileInformationByHandle(ptr, ptr)
declare i32 @DeleteFileA(ptr)
declare i32 @RemoveDirectoryA(ptr)

define internal ptr @fsw.clean_open(ptr %path) {
  ; FILE_FLAG_BACKUP_SEMANTICS | FILE_FLAG_OPEN_REPARSE_POINT
  %h = call ptr @CreateFileA(ptr %path, i32 0, i32 3, ptr null, i32 3, i32 35651584, ptr null)
  ret ptr %h
}

define internal i32 @fsw.clean_attrs(ptr %h) {
  %info = alloca [64 x i8], align 8
  %ok = call i32 @GetFileInformationByHandle(ptr %h, ptr %info)
  %bad = icmp eq i32 %ok, 0
  br i1 %bad, label %fail, label %got
got:
  %a = load i32, ptr %info, align 4
  ret i32 %a
fail:
  ret i32 -1
}

define internal i1 @fsw.clean_dot(ptr %name) {
  %a = load i8, ptr %name
  %p = getelementptr i8, ptr %name, i64 1
  %b = load i8, ptr %p
  %dot = icmp eq i8 %a, 46
  %end = icmp eq i8 %b, 0
  %one = and i1 %dot, %end
  %two = icmp eq i8 %b, 46
  %pair = and i1 %dot, %two
  br i1 %pair, label %third, label %oneonly
third:
  %q = getelementptr i8, ptr %name, i64 2
  %c = load i8, ptr %q
  %last = icmp eq i8 %c, 0
  ret i1 %last
oneonly:
  ret i1 %one
}

define internal i32 @fsw.clean_leaf(ptr %path, i32 %depth) {
entry:
  %too = icmp uge i32 %depth, 128
  br i1 %too, label %fail, label %open
open:
  %h = call ptr @fsw.clean_open(ptr %path)
  %bad = icmp eq ptr %h, inttoptr (i64 -1 to ptr)
  br i1 %bad, label %missing, label %attrs
missing:
  %err = call i32 @GetLastError()
  %filegone = icmp eq i32 %err, 2
  %pathgone = icmp eq i32 %err, 3
  %gone = or i1 %filegone, %pathgone
  %ret = zext i1 %gone to i32
  ret i32 %ret
attrs:
  %a = call i32 @fsw.clean_attrs(ptr %h)
  %invalid = icmp eq i32 %a, -1
  br i1 %invalid, label %closefail, label %kind
kind:
  %d = and i32 %a, 16
  %isdir = icmp ne i32 %d, 0
  %rp = and i32 %a, 1024
  %plain = icmp eq i32 %rp, 0
  %walk = and i1 %isdir, %plain
  %isroot = icmp eq i32 %depth, 0
  %notdir = xor i1 %isdir, true
  %normalfile = and i1 %notdir, %plain
  %unexpected = and i1 %isroot, %normalfile
  br i1 %unexpected, label %closefail, label %classify
classify:
  br i1 %walk, label %prepare, label %leaf
leaf:
  ; Close the handle, then unlink the entry itself (never its target).
  %lc = call i32 @CloseHandle(ptr %h)
  br i1 %isdir, label %removedir, label %removefile
removefile:
  %f = call i32 @DeleteFileA(ptr %path)
  %fg = icmp ne i32 %f, 0
  %fr = zext i1 %fg to i32
  ret i32 %fr
prepare:
  %pattern = alloca [8193 x i8], align 1
  %child = alloca [8193 x i8], align 1
  %data = alloca [320 x i8], align 8
  %n = call i64 @strlen(ptr %path)
  %big = icmp ugt i64 %n, 8189
  br i1 %big, label %closefail, label %copy
copy:
  %i = phi i64 [ 0, %prepare ], [ %next, %copybody ]
  %atend = icmp eq i64 %i, %n
  br i1 %atend, label %patternend, label %copybody
copybody:
  %src = getelementptr i8, ptr %path, i64 %i
  %c = load i8, ptr %src
  %pd = getelementptr i8, ptr %pattern, i64 %i
  %cd = getelementptr i8, ptr %child, i64 %i
  store i8 %c, ptr %pd
  store i8 %c, ptr %cd
  %next = add i64 %i, 1
  br label %copy
patternend:
  %ps = getelementptr i8, ptr %pattern, i64 %n
  store i8 92, ptr %ps
  %cs = getelementptr i8, ptr %child, i64 %n
  store i8 92, ptr %cs
  %start = add i64 %n, 1
  %star = getelementptr i8, ptr %pattern, i64 %start
  store i8 42, ptr %star
  %term = getelementptr i8, ptr %star, i64 1
  store i8 0, ptr %term
  %find = call ptr @FindFirstFileA(ptr %pattern, ptr %data)
  %badfind = icmp eq ptr %find, inttoptr (i64 -1 to ptr)
  br i1 %badfind, label %findmissing, label %item
findmissing:
  %fe = call i32 @GetLastError()
  %empty = icmp eq i32 %fe, 2
  br i1 %empty, label %finish, label %closefail
item:
  %name = getelementptr i8, ptr %data, i64 44
  %dot = call i1 @fsw.clean_dot(ptr %name)
  br i1 %dot, label %nextitem, label %childlen
childlen:
  %len = call i64 @strlen(ptr %name)
  %sum = add i64 %start, %len
  %long = icmp uge i64 %sum, 8193
  br i1 %long, label %findfail, label %childcopy
childcopy:
  %j = phi i64 [ 0, %childlen ], [ %j1, %childbody ]
  %end = icmp ugt i64 %j, %len
  br i1 %end, label %descend, label %childbody
childbody:
  %sp = getelementptr i8, ptr %name, i64 %j
  %byte = load i8, ptr %sp
  %pos = add i64 %start, %j
  %dest = getelementptr i8, ptr %child, i64 %pos
  store i8 %byte, ptr %dest
  %j1 = add i64 %j, 1
  br label %childcopy
descend:
  %dep = add i32 %depth, 1
  %r = call i32 @fsw.clean_leaf(ptr %child, i32 %dep)
  %good = icmp eq i32 %r, 1
  br i1 %good, label %nextitem, label %findfail
nextitem:
  %more = call i32 @FindNextFileA(ptr %find, ptr %data)
  %have = icmp ne i32 %more, 0
  br i1 %have, label %item, label %enditems
enditems:
  %ne = call i32 @GetLastError()
  %fc = call i32 @FindClose(ptr %find)
  %eof = icmp eq i32 %ne, 18
  br i1 %eof, label %finish, label %closefail
findfail:
  %x = call i32 @FindClose(ptr %find)
  br label %closefail
finish:
  %cdir = call i32 @CloseHandle(ptr %h)
  br label %removedir
removedir:
  %rd = call i32 @RemoveDirectoryA(ptr %path)
  %dg = icmp ne i32 %rd, 0
  %dr = zext i1 %dg to i32
  ret i32 %dr
closefail:
  %cf = call i32 @CloseHandle(ptr %h)
  br label %fail
fail:
  ret i32 0
}

; Hold every ancestor open while recursively walking a full absolute path.
; Unknown/unsupported path forms and reparse ancestors fail closed.
define internal i32 @fsw.clean_ancestors(ptr %path, ptr %part, i32 %depth) {
entry:
  %deep = icmp uge i32 %depth, 128
  br i1 %deep, label %fail, label %scan
scan:
  %at = phi ptr [ %part, %entry ], [ %next, %more ]
  %ch = load i8, ptr %at
  %end = icmp eq i8 %ch, 0
  br i1 %end, label %leaf, label %separator
separator:
  %slash = icmp eq i8 %ch, 47
  %back = icmp eq i8 %ch, 92
  %sep = or i1 %slash, %back
  br i1 %sep, label %ancestor, label %more
more:
  %next = getelementptr i8, ptr %at, i64 1
  br label %scan
ancestor:
  %empty = icmp eq ptr %at, %part
  br i1 %empty, label %fail, label %terminate
terminate:
  store i8 0, ptr %at
  %dot = call i1 @fsw.clean_dot(ptr %part)
  br i1 %dot, label %restorefail, label %open
open:
  %h = call ptr @fsw.clean_open(ptr %path)
  store i8 %ch, ptr %at
  %bad = icmp eq ptr %h, inttoptr (i64 -1 to ptr)
  br i1 %bad, label %fail, label %attrs
attrs:
  %a = call i32 @fsw.clean_attrs(ptr %h)
  %bits = and i32 %a, 1040
  %real = icmp eq i32 %bits, 16
  br i1 %real, label %descend, label %closefail
descend:
  %following = getelementptr i8, ptr %at, i64 1
  %d1 = add i32 %depth, 1
  %r = call i32 @fsw.clean_ancestors(ptr %path, ptr %following, i32 %d1)
  %c = call i32 @CloseHandle(ptr %h)
  ret i32 %r
closefail:
  %cf = call i32 @CloseHandle(ptr %h)
  br label %fail
restorefail:
  store i8 %ch, ptr %at
  br label %fail
leaf:
  %emptyl = icmp eq ptr %at, %part
  %dotl = call i1 @fsw.clean_dot(ptr %part)
  %badl = or i1 %emptyl, %dotl
  br i1 %badl, label %fail, label %clean
clean:
  %done = call i32 @fsw.clean_leaf(ptr %path, i32 0)
  ret i32 %done
fail:
  ret i32 0
}

define internal i1 @fsw.clean_sep(i8 %c) {
  %a = icmp eq i8 %c, 47
  %b = icmp eq i8 %c, 92
  %r = or i1 %a, %b
  ret i1 %r
}

; Return the first component after a drive or network-share root, including
; the Windows verbatim forms. Device namespaces (\\.\...) are refused.
define internal ptr @fsw.clean_root_end(ptr %path) {
entry:
  %n = call i64 @strlen(ptr %path)
  %long = icmp ugt i64 %n, 3
  br i1 %long, label %prefix, label %fail
prefix:
  %c0 = load i8, ptr %path
  %p1 = getelementptr i8, ptr %path, i64 1
  %c1 = load i8, ptr %p1
  %s0 = call i1 @fsw.clean_sep(i8 %c0)
  %s1 = call i1 @fsw.clean_sep(i8 %c1)
  %network = and i1 %s0, %s1
  br i1 %network, label %uncprefix, label %ordinarydrive
ordinarydrive:
  br label %drive
uncprefix:
  %p2 = getelementptr i8, ptr %path, i64 2
  %p3 = getelementptr i8, ptr %path, i64 3
  %c2 = load i8, ptr %p2
  %c3 = load i8, ptr %p3
  %device = icmp eq i8 %c2, 46
  br i1 %device, label %fail, label %verbatimtest
verbatimtest:
  %question = icmp eq i8 %c2, 63
  %s3 = call i1 @fsw.clean_sep(i8 %c3)
  %verbatim = and i1 %question, %s3
  br i1 %verbatim, label %verblen, label %ordinaryunc
verblen:
  %vl = icmp ugt i64 %n, 7
  br i1 %vl, label %verbprefix, label %fail
verbprefix:
  %base = getelementptr i8, ptr %path, i64 4
  %p5 = getelementptr i8, ptr %path, i64 5
  %p6 = getelementptr i8, ptr %path, i64 6
  %p7 = getelementptr i8, ptr %path, i64 7
  %c4 = load i8, ptr %base
  %c5 = load i8, ptr %p5
  %c6 = load i8, ptr %p6
  %c7 = load i8, ptr %p7
  %u = or i8 %c4, 32
  %nn = or i8 %c5, 32
  %cc = or i8 %c6, 32
  %is_u = icmp eq i8 %u, 117
  %is_n = icmp eq i8 %nn, 110
  %is_c = icmp eq i8 %cc, 99
  %s7 = call i1 @fsw.clean_sep(i8 %c7)
  %un = and i1 %is_u, %is_n
  %unc = and i1 %un, %is_c
  %wideunc = and i1 %unc, %s7
  br i1 %wideunc, label %verbunc, label %verbdrive
verbdrive:
  br label %drive
drive:
  %d = phi ptr [ %path, %ordinarydrive ], [ %base, %verbdrive ]
  %d1 = getelementptr i8, ptr %d, i64 1
  %d2 = getelementptr i8, ptr %d, i64 2
  %dc1 = load i8, ptr %d1
  %dc2 = load i8, ptr %d2
  %colon = icmp eq i8 %dc1, 58
  %ds = call i1 @fsw.clean_sep(i8 %dc2)
  %abs = and i1 %colon, %ds
  br i1 %abs, label %driveroot, label %fail
driveroot:
  %first = getelementptr i8, ptr %d, i64 3
  ret ptr %first
ordinaryunc:
  br label %server
verbunc:
  %p8 = getelementptr i8, ptr %path, i64 8
  br label %server
server:
  %s = phi ptr [ %p2, %ordinaryunc ], [ %p8, %verbunc ]
  br label %serverscan
serverscan:
  %at = phi ptr [ %s, %server ], [ %next, %servermore ]
  %c = load i8, ptr %at
  %end = icmp eq i8 %c, 0
  br i1 %end, label %fail, label %serversep
serversep:
  %sep = call i1 @fsw.clean_sep(i8 %c)
  br i1 %sep, label %serverend, label %servermore
servermore:
  %next = getelementptr i8, ptr %at, i64 1
  br label %serverscan
serverend:
  %empty = icmp eq ptr %at, %s
  br i1 %empty, label %fail, label %share
share:
  %sh = getelementptr i8, ptr %at, i64 1
  br label %sharescan
sharescan:
  %a = phi ptr [ %sh, %share ], [ %an, %sharemore ]
  %ch = load i8, ptr %a
  %e = icmp eq i8 %ch, 0
  br i1 %e, label %fail, label %sharesep
sharesep:
  %ss = call i1 @fsw.clean_sep(i8 %ch)
  br i1 %ss, label %shareend, label %sharemore
sharemore:
  %an = getelementptr i8, ptr %a, i64 1
  br label %sharescan
shareend:
  %se = icmp eq ptr %a, %sh
  br i1 %se, label %fail, label %shareroot
shareroot:
  %rootend = getelementptr i8, ptr %a, i64 1
  ret ptr %rootend
fail:
  ret ptr null
}

define i32 @tr_fs_clean(ptr %path) {
entry:
  %first = call ptr @fsw.clean_root_end(ptr %path)
  %invalid = icmp eq ptr %first, null
  br i1 %invalid, label %fail, label %root
root:
  %ch = load i8, ptr %first
  %empty = icmp eq i8 %ch, 0
  br i1 %empty, label %fail, label %open
open:
  store i8 0, ptr %first
  %h = call ptr @fsw.clean_open(ptr %path)
  store i8 %ch, ptr %first
  %bad = icmp eq ptr %h, inttoptr (i64 -1 to ptr)
  br i1 %bad, label %fail, label %attrs
attrs:
  %a = call i32 @fsw.clean_attrs(ptr %h)
  %bits = and i32 %a, 1040
  %real = icmp eq i32 %bits, 16
  br i1 %real, label %walk, label %closefail
walk:
  %r = call i32 @fsw.clean_ancestors(ptr %path, ptr %first, i32 0)
  %close = call i32 @CloseHandle(ptr %h)
  ret i32 %r
closefail:
  %cf = call i32 @CloseHandle(ptr %h)
  br label %fail
fail:
  ret i32 0
}

; The trusted incremental cache is currently Linux x86-64 only.
define i32 @tr_fs_cache_open(ptr %root) { ret i32 0 }
define ptr @tr_fs_cache_read(ptr %key, ptr %mode, ptr %sizeout) { ret ptr null }
define ptr @tr_fs_cache_write(ptr %tmp, ptr %mode) { ret ptr null }
define void @tr_fs_cache_finish(ptr %tmp, ptr %key, i32 %good) { ret void }
