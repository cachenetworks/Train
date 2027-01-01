; File-system, environment and process services for the Train-written project
; tool (`train`, selfhost/src/train.train), in LLVM IR. Train cannot pass C
; strings, so paths are assembled byte by byte in two buffers (selected with
; `loco_fs_pick`) and answers come back byte by byte from a result buffer.
; Everything operating-system specific lives in fs_windows.ll / fs_unix.ll
; (`tr_fs_*`); the rest is plain C library. Also here: SHA-256 (Train has no
; bitwise operators), writing files, redirecting standard output into a file
; and exiting with a chosen status.

declare ptr @fopen(ptr, ptr)
declare i64 @fread(ptr, i64, i64, ptr)
declare i32 @fputc(i32, ptr)
declare i32 @fclose(ptr)
declare ptr @getenv(ptr)
declare i64 @strlen(ptr)
declare i32 @remove(ptr)
declare i32 @rename(ptr, ptr)
declare i32 @fflush(ptr)
declare void @exit(i32)
declare ptr @tr_stdout()
declare void @tr_child_stack(i32)

declare i32 @tr_fs_kind(ptr)
declare i32 @tr_fs_clean(ptr)
declare i32 @tr_fs_canon(ptr, ptr, i64)
declare i32 @tr_fs_cwd(ptr, i64)
declare i32 @tr_fs_list_open(ptr)
declare i32 @tr_fs_list_next(ptr, i64)
declare void @tr_fs_list_close()
declare i32 @tr_fs_spawn(ptr, ptr, i32)
declare i32 @tr_fs_exec(ptr, ptr)
declare i64 @tr_fs_clock()
declare i32 @tr_fs_private(ptr, i32)
declare ptr @tr_fs_private_open(ptr, ptr)
declare i64 @tr_fs_size(ptr)
declare i32 @tr_fs_stdin_tty()
declare i32 @tr_fs_stderr_tty()
declare i32 @tr_fs_mkdir(ptr)
declare i32 @tr_fs_rmdir(ptr)
declare i32 @tr_fs_open_out(ptr)
declare i32 @tr_fs_dup(i32)
declare i32 @tr_fs_dup2(i32, i32)
declare i32 @tr_fs_close(i32)
declare void @tr_fs_binary(i32)

@fs.p0 = internal global [8193 x i8] zeroinitializer
@fs.p1 = internal global [8193 x i8] zeroinitializer
@fs.plen = internal global [2 x i64] zeroinitializer
@fs.sel = internal global i32 0
@fs.res = internal global [8193 x i8] zeroinitializer
@fs.file = internal global ptr null
@fs.saved = internal global i32 -1
@fs.wmode = private unnamed_addr constant [3 x i8] c"wb\00"

; ---------------------------------------------------------------- paths

define internal ptr @fs.buf(i32 %which) {
  %one = icmp eq i32 %which, 1
  %p = select i1 %one, ptr @fs.p1, ptr @fs.p0
  ret ptr %p
}

; Choose which path buffer (0 or 1) `loco_fs_clear` and `loco_fs_push` fill.
define void @loco_fs_pick(i32 %which) {
  %one = icmp eq i32 %which, 1
  %w = select i1 %one, i32 1, i32 0
  store i32 %w, ptr @fs.sel, align 4
  ret void
}

define void @loco_fs_clear() {
  %w = load i32, ptr @fs.sel, align 4
  %b = call ptr @fs.buf(i32 %w)
  %i = zext i32 %w to i64
  %l = getelementptr [2 x i64], ptr @fs.plen, i64 0, i64 %i
  store i64 0, ptr %l, align 8
  store i8 0, ptr %b, align 1
  ret void
}

; Append one byte. NUL and overlong paths poison the buffer so later use fails.
define void @loco_fs_push(i32 %byte) {
entry:
  %w = load i32, ptr @fs.sel, align 4
  %b = call ptr @fs.buf(i32 %w)
  %i = zext i32 %w to i64
  %l = getelementptr [2 x i64], ptr @fs.plen, i64 0, i64 %i
  %len = load i64, ptr %l, align 8
  %low = icmp sle i32 %byte, 0
  %high = icmp sgt i32 %byte, 255
  %full = icmp sge i64 %len, 8192
  %b1 = or i1 %low, %high
  %bad = or i1 %b1, %full
  br i1 %bad, label %poison, label %append
poison:
  store i64 8193, ptr %l, align 8
  ret void
append:
  %p = getelementptr i8, ptr %b, i64 %len
  %c = trunc i32 %byte to i8
  store i8 %c, ptr %p, align 1
  %len1 = add i64 %len, 1
  %q = getelementptr i8, ptr %b, i64 %len1
  store i8 0, ptr %q, align 1
  store i64 %len1, ptr %l, align 8
  ret void
}

; Whether path buffer %which holds a usable path.
define internal i1 @fs.usable(i32 %which) {
  %i = zext i32 %which to i64
  %l = getelementptr [2 x i64], ptr @fs.plen, i64 0, i64 %i
  %len = load i64, ptr %l, align 8
  %some = icmp sgt i64 %len, 0
  %fits = icmp sle i64 %len, 8192
  %ok = and i1 %some, %fits
  ret i1 %ok
}

; Byte `index` of the result buffer, or -1 past its end.
define i32 @loco_fs_res(i32 %index) {
entry:
  %neg = icmp slt i32 %index, 0
  br i1 %neg, label %none, label %measure
measure:
  %n = call i64 @strlen(ptr @fs.res)
  %i = sext i32 %index to i64
  %past = icmp uge i64 %i, %n
  br i1 %past, label %none, label %take
take:
  %p = getelementptr i8, ptr @fs.res, i64 %i
  %b = load i8, ptr %p, align 1
  %r = zext i8 %b to i32
  ret i32 %r
none:
  ret i32 -1
}

; ---------------------------------------------------------------- queries

; 0 missing, 1 file, 2 directory.
define i32 @loco_fs_kind() {
entry:
  %ok = call i1 @fs.usable(i32 0)
  br i1 %ok, label %go, label %no
go:
  %r = call i32 @tr_fs_kind(ptr @fs.p0)
  ret i32 %r
no:
  ret i32 0
}

; Remove a build tree without following directory links, including its root.
define i32 @loco_fs_clean() {
  %ok = call i1 @fs.usable(i32 0)
  br i1 %ok, label %go, label %no
go:
  %r = call i32 @tr_fs_clean(ptr @fs.p0)
  ret i32 %r
no:
  ret i32 0
}

; Canonical absolute path of path buffer 0 into the result buffer.
define i32 @loco_fs_canon() {
entry:
  store i8 0, ptr @fs.res, align 1
  %ok = call i1 @fs.usable(i32 0)
  br i1 %ok, label %go, label %no
go:
  %r = call i32 @tr_fs_canon(ptr @fs.p0, ptr @fs.res, i64 8192)
  ret i32 %r
no:
  ret i32 0
}

define i32 @loco_fs_cwd() {
  store i8 0, ptr @fs.res, align 1
  %r = call i32 @tr_fs_cwd(ptr @fs.res, i64 8192)
  ret i32 %r
}

; The environment variable named by path buffer 0 into the result buffer.
define i32 @loco_fs_getenv() {
entry:
  store i8 0, ptr @fs.res, align 1
  %ok = call i1 @fs.usable(i32 0)
  br i1 %ok, label %go, label %no
go:
  %v = call ptr @getenv(ptr @fs.p0)
  %unset = icmp eq ptr %v, null
  br i1 %unset, label %no, label %copy
copy:
  %n = call i64 @strlen(ptr %v)
  %fits = icmp ult i64 %n, 8192
  br i1 %fits, label %loop, label %no
loop:
  %i = phi i64 [ 0, %copy ], [ %j, %body ]
  %done = icmp uge i64 %i, %n
  br i1 %done, label %fin, label %body
body:
  %s = getelementptr i8, ptr %v, i64 %i
  %c = load i8, ptr %s, align 1
  %d = getelementptr i8, ptr @fs.res, i64 %i
  store i8 %c, ptr %d, align 1
  %j = add i64 %i, 1
  br label %loop
fin:
  %e = getelementptr i8, ptr @fs.res, i64 %n
  store i8 0, ptr %e, align 1
  ret i32 1
no:
  ret i32 0
}

; ---------------------------------------------------------------- directories

define i32 @loco_fs_list_open() {
entry:
  %ok = call i1 @fs.usable(i32 0)
  br i1 %ok, label %go, label %no
go:
  %r = call i32 @tr_fs_list_open(ptr @fs.p0)
  ret i32 %r
no:
  ret i32 0
}

; Next entry (never `.` or `..`) into the result buffer; 0 at the end.
define i32 @loco_fs_list_next() {
entry:
  br label %again
again:
  store i8 0, ptr @fs.res, align 1
  %r = call i32 @tr_fs_list_next(ptr @fs.res, i64 8192)
  %end = icmp eq i32 %r, 0
  br i1 %end, label %done, label %check
check:
  %a = load i8, ptr @fs.res, align 1
  %dot = icmp eq i8 %a, 46
  br i1 %dot, label %dots, label %yes
dots:
  %p1 = getelementptr i8, ptr @fs.res, i64 1
  %b = load i8, ptr %p1, align 1
  %one = icmp eq i8 %b, 0
  br i1 %one, label %again, label %second
second:
  %isdot = icmp eq i8 %b, 46
  %p2 = getelementptr i8, ptr @fs.res, i64 2
  %c = load i8, ptr %p2, align 1
  %zero = icmp eq i8 %c, 0
  %both = and i1 %isdot, %zero
  br i1 %both, label %again, label %yes
yes:
  ret i32 1
done:
  ret i32 0
}

define void @loco_fs_list_close() {
  call void @tr_fs_list_close()
  ret void
}

define i32 @loco_fs_mkdir() {
entry:
  %ok = call i1 @fs.usable(i32 0)
  br i1 %ok, label %go, label %no
go:
  %r = call i32 @tr_fs_mkdir(ptr @fs.p0)
  %z = icmp eq i32 %r, 0
  %v = zext i1 %z to i32
  ret i32 %v
no:
  ret i32 0
}

; Create the directory (`dir` 1) or the empty file (`dir` 0) named by path
; buffer 0, readable and writable by this user only (mode 0700 or 0600 on
; Unix, an access list with one entry on Windows). A file that exists is emptied and restricted. 1 on
; success, else 0.
define i32 @loco_fs_private(i32 %dir) {
entry:
  %ok = call i1 @fs.usable(i32 0)
  br i1 %ok, label %go, label %no
go:
  %r = call i32 @tr_fs_private(ptr @fs.p0, i32 %dir)
  ret i32 %r
no:
  ret i32 0
}

; Open the file named by path buffer 0 for writing as a private file (see
; `loco_fs_private`), through one descriptor that is never reopened by path;
; write with `loco_fs_w_put` and finish with `loco_fs_w_close`. 1 on success.
define i32 @loco_fs_w_open_private() {
entry:
  %ok = call i1 @fs.usable(i32 0)
  br i1 %ok, label %go, label %no
go:
  %f = call ptr @tr_fs_private_open(ptr @fs.p0, ptr @fs.wmode)
  %failed = icmp eq ptr %f, null
  br i1 %failed, label %no, label %yes
yes:
  store ptr %f, ptr @fs.file, align 8
  ret i32 1
no:
  ret i32 0
}

; The size in bytes of the file named by path buffer 0, or -1.
define i64 @loco_fs_size() {
entry:
  %ok = call i1 @fs.usable(i32 0)
  br i1 %ok, label %go, label %no
go:
  %n = call i64 @tr_fs_size(ptr @fs.p0)
  ret i64 %n
no:
  ret i64 -1
}

define i32 @loco_fs_rmdir() {
entry:
  %ok = call i1 @fs.usable(i32 0)
  br i1 %ok, label %go, label %no
go:
  %r = call i32 @tr_fs_rmdir(ptr @fs.p0)
  %z = icmp eq i32 %r, 0
  %v = zext i1 %z to i32
  ret i32 %v
no:
  ret i32 0
}

define i32 @loco_fs_remove() {
entry:
  %ok = call i1 @fs.usable(i32 0)
  br i1 %ok, label %go, label %no
go:
  %r = call i32 @remove(ptr @fs.p0)
  %z = icmp eq i32 %r, 0
  %v = zext i1 %z to i32
  ret i32 %v
no:
  ret i32 0
}

; Rename path buffer 0 to path buffer 1.
define i32 @loco_fs_rename() {
entry:
  %a = call i1 @fs.usable(i32 0)
  %b = call i1 @fs.usable(i32 1)
  %ok = and i1 %a, %b
  br i1 %ok, label %go, label %no
go:
  %r = call i32 @rename(ptr @fs.p0, ptr @fs.p1)
  %z = icmp eq i32 %r, 0
  %v = zext i1 %z to i32
  ret i32 %v
no:
  ret i32 0
}

; ---------------------------------------------------------------- writing

define i32 @loco_fs_w_open() {
entry:
  %ok = call i1 @fs.usable(i32 0)
  br i1 %ok, label %go, label %no
go:
  %f = call ptr @fopen(ptr @fs.p0, ptr @fs.wmode)
  %failed = icmp eq ptr %f, null
  br i1 %failed, label %no, label %yes
yes:
  store ptr %f, ptr @fs.file, align 8
  ret i32 1
no:
  ret i32 0
}

define void @loco_fs_w_put(i32 %byte) {
entry:
  %f = load ptr, ptr @fs.file, align 8
  %none = icmp eq ptr %f, null
  br i1 %none, label %done, label %put
put:
  %r = call i32 @fputc(i32 %byte, ptr %f)
  br label %done
done:
  ret void
}

; 1 if every byte reached the file.
define i32 @loco_fs_w_close() {
entry:
  %f = load ptr, ptr @fs.file, align 8
  %none = icmp eq ptr %f, null
  br i1 %none, label %no, label %close
close:
  store ptr null, ptr @fs.file, align 8
  %r = call i32 @fclose(ptr %f)
  %z = icmp eq i32 %r, 0
  %v = zext i1 %z to i32
  ret i32 %v
no:
  ret i32 0
}

; Send standard output to the file in path buffer 0, keeping the real one.
define i32 @loco_fs_out_begin() {
entry:
  %ok = call i1 @fs.usable(i32 0)
  br i1 %ok, label %go, label %no
go:
  %out = call ptr @tr_stdout()
  %fl = call i32 @fflush(ptr %out)
  %fd = call i32 @tr_fs_open_out(ptr @fs.p0)
  %bad = icmp slt i32 %fd, 0
  br i1 %bad, label %no, label %swap
swap:
  %saved = call i32 @tr_fs_dup(i32 1)
  store i32 %saved, ptr @fs.saved, align 4
  %r = call i32 @tr_fs_dup2(i32 %fd, i32 1)
  %c = call i32 @tr_fs_close(i32 %fd)
  call void @tr_fs_binary(i32 1)
  ret i32 1
no:
  ret i32 0
}

; Put standard output back. 1 if the file was written completely.
define i32 @loco_fs_out_end() {
entry:
  %saved = load i32, ptr @fs.saved, align 4
  %none = icmp slt i32 %saved, 0
  br i1 %none, label %no, label %restore
restore:
  %out = call ptr @tr_stdout()
  %fl = call i32 @fflush(ptr %out)
  %r = call i32 @tr_fs_dup2(i32 %saved, i32 1)
  %c = call i32 @tr_fs_close(i32 %saved)
  store i32 -1, ptr @fs.saved, align 4
  %good = icmp eq i32 %fl, 0
  %v = zext i1 %good to i32
  ret i32 %v
no:
  ret i32 0
}

; Flush standard output and end the process with `status`.
define void @loco_fs_exit(i32 %status) {
  %out = call ptr @tr_stdout()
  %fl = call i32 @fflush(ptr %out)
  call void @exit(i32 %status)
  unreachable
}

; ---------------------------------------------------------------- SHA-256

@sha.k = private unnamed_addr constant [64 x i32] [
  i32 1116352408, i32 1899447441, i32 3049323471, i32 3921009573, i32 961987163, i32 1508970993, i32 2453635748, i32 2870763221,
  i32 3624381080, i32 310598401, i32 607225278, i32 1426881987, i32 1925078388, i32 2162078206, i32 2614888103, i32 3248222580,
  i32 3835390401, i32 4022224774, i32 264347078, i32 604807628, i32 770255983, i32 1249150122, i32 1555081692, i32 1996064986,
  i32 2554220882, i32 2821834349, i32 2952996808, i32 3210313671, i32 3336571891, i32 3584528711, i32 113926993, i32 338241895,
  i32 666307205, i32 773529912, i32 1294757372, i32 1396182291, i32 1695183700, i32 1986661051, i32 2177026350, i32 2456956037,
  i32 2730485921, i32 2820302411, i32 3259730800, i32 3345764771, i32 3516065817, i32 3600352804, i32 4094571909, i32 275423344,
  i32 430227734, i32 506948616, i32 659060556, i32 883997877, i32 958139571, i32 1322822218, i32 1537002063, i32 1747873779,
  i32 1955562222, i32 2024104815, i32 2227730452, i32 2361852424, i32 2428436474, i32 2756734187, i32 3204031479, i32 3329325298]
@sha.init = private unnamed_addr constant [8 x i32] [i32 1779033703, i32 3144134277, i32 1013904242, i32 2773480762, i32 1359893119, i32 2600822924, i32 528734635, i32 1541459225]
@sha.h = internal global [8 x i32] zeroinitializer
@sha.block = internal global [64 x i8] zeroinitializer
@sha.fill = internal global i64 0
@sha.total = internal global i64 0
@sha.hex = private unnamed_addr constant [17 x i8] c"0123456789abcdef\00"

; Constant rotate expressions are directly inlined inside the SHA rounds.
; Native IR linking does not inline helper calls.

define internal void @sha.compress(ptr %block) {
entry:
  %w = alloca [64 x i32], align 4
  br label %load
load:
  %i = phi i32 [ 0, %entry ], [ %i1, %load ]
  %i4 = shl i32 %i, 2
  %o = zext i32 %i4 to i64
  %p0 = getelementptr i8, ptr %block, i64 %o
  %p1 = getelementptr i8, ptr %p0, i64 1
  %p2 = getelementptr i8, ptr %p0, i64 2
  %p3 = getelementptr i8, ptr %p0, i64 3
  %b0 = load i8, ptr %p0, align 1
  %b1 = load i8, ptr %p1, align 1
  %b2 = load i8, ptr %p2, align 1
  %b3 = load i8, ptr %p3, align 1
  %z0 = zext i8 %b0 to i32
  %z1 = zext i8 %b1 to i32
  %z2 = zext i8 %b2 to i32
  %z3 = zext i8 %b3 to i32
  %s0 = shl i32 %z0, 24
  %s1 = shl i32 %z1, 16
  %s2 = shl i32 %z2, 8
  %t0 = or i32 %s0, %s1
  %t1 = or i32 %t0, %s2
  %v = or i32 %t1, %z3
  %iw = zext i32 %i to i64
  %wp = getelementptr [64 x i32], ptr %w, i64 0, i64 %iw
  store i32 %v, ptr %wp, align 4
  %i1 = add i32 %i, 1
  %more = icmp ult i32 %i1, 16
  br i1 %more, label %load, label %expand
expand:
  %e = phi i32 [ 16, %load ], [ %e1, %expand ]
  %ew = zext i32 %e to i64
  %m2i = sub i64 %ew, 2
  %m7i = sub i64 %ew, 7
  %m15i = sub i64 %ew, 15
  %m16i = sub i64 %ew, 16
  %m2p = getelementptr [64 x i32], ptr %w, i64 0, i64 %m2i
  %m7p = getelementptr [64 x i32], ptr %w, i64 0, i64 %m7i
  %m15p = getelementptr [64 x i32], ptr %w, i64 0, i64 %m15i
  %m16p = getelementptr [64 x i32], ptr %w, i64 0, i64 %m16i
  %m2 = load i32, ptr %m2p, align 4
  %m7 = load i32, ptr %m7p, align 4
  %m15 = load i32, ptr %m15p, align 4
  %m16 = load i32, ptr %m16p, align 4
  %a1.lo = lshr i32 %m15, 7
  %a1.hi = shl i32 %m15, 25
  %a1 = or i32 %a1.lo, %a1.hi
  %a2.lo = lshr i32 %m15, 18
  %a2.hi = shl i32 %m15, 14
  %a2 = or i32 %a2.lo, %a2.hi
  %a3 = lshr i32 %m15, 3
  %a12 = xor i32 %a1, %a2
  %sg0 = xor i32 %a12, %a3
  %c1.lo = lshr i32 %m2, 17
  %c1.hi = shl i32 %m2, 15
  %c1 = or i32 %c1.lo, %c1.hi
  %c2.lo = lshr i32 %m2, 19
  %c2.hi = shl i32 %m2, 13
  %c2 = or i32 %c2.lo, %c2.hi
  %c3 = lshr i32 %m2, 10
  %c12 = xor i32 %c1, %c2
  %sg1 = xor i32 %c12, %c3
  %x1 = add i32 %m16, %sg0
  %x2 = add i32 %x1, %m7
  %x3 = add i32 %x2, %sg1
  %ewp = getelementptr [64 x i32], ptr %w, i64 0, i64 %ew
  store i32 %x3, ptr %ewp, align 4
  %e1 = add i32 %e, 1
  %emore = icmp ult i32 %e1, 64
  br i1 %emore, label %expand, label %rounds0
rounds0:
  %ha = load i32, ptr @sha.h, align 4
  %hbp = getelementptr [8 x i32], ptr @sha.h, i64 0, i64 1
  %hb = load i32, ptr %hbp, align 4
  %hcp = getelementptr [8 x i32], ptr @sha.h, i64 0, i64 2
  %hc = load i32, ptr %hcp, align 4
  %hdp = getelementptr [8 x i32], ptr @sha.h, i64 0, i64 3
  %hd = load i32, ptr %hdp, align 4
  %hep = getelementptr [8 x i32], ptr @sha.h, i64 0, i64 4
  %he = load i32, ptr %hep, align 4
  %hfp = getelementptr [8 x i32], ptr @sha.h, i64 0, i64 5
  %hf = load i32, ptr %hfp, align 4
  %hgp = getelementptr [8 x i32], ptr @sha.h, i64 0, i64 6
  %hg = load i32, ptr %hgp, align 4
  %hhp = getelementptr [8 x i32], ptr @sha.h, i64 0, i64 7
  %hh = load i32, ptr %hhp, align 4
  br label %round
round:
  %t = phi i32 [ 0, %rounds0 ], [ %t1n, %round ]
  %a = phi i32 [ %ha, %rounds0 ], [ %na, %round ]
  %b = phi i32 [ %hb, %rounds0 ], [ %a, %round ]
  %c = phi i32 [ %hc, %rounds0 ], [ %b, %round ]
  %d = phi i32 [ %hd, %rounds0 ], [ %c, %round ]
  %ee = phi i32 [ %he, %rounds0 ], [ %ne, %round ]
  %f = phi i32 [ %hf, %rounds0 ], [ %ee, %round ]
  %g = phi i32 [ %hg, %rounds0 ], [ %f, %round ]
  %h = phi i32 [ %hh, %rounds0 ], [ %g, %round ]
  %r1.lo = lshr i32 %ee, 6
  %r1.hi = shl i32 %ee, 26
  %r1 = or i32 %r1.lo, %r1.hi
  %r2.lo = lshr i32 %ee, 11
  %r2.hi = shl i32 %ee, 21
  %r2 = or i32 %r2.lo, %r2.hi
  %r3.lo = lshr i32 %ee, 25
  %r3.hi = shl i32 %ee, 7
  %r3 = or i32 %r3.lo, %r3.hi
  %r12 = xor i32 %r1, %r2
  %bs1 = xor i32 %r12, %r3
  %nee = xor i32 %ee, -1
  %ch1 = and i32 %ee, %f
  %ch2 = and i32 %nee, %g
  %ch = xor i32 %ch1, %ch2
  %tw = zext i32 %t to i64
  %kp = getelementptr [64 x i32], ptr @sha.k, i64 0, i64 %tw
  %kv = load i32, ptr %kp, align 4
  %wtp = getelementptr [64 x i32], ptr %w, i64 0, i64 %tw
  %wv = load i32, ptr %wtp, align 4
  %q1 = add i32 %h, %bs1
  %q2 = add i32 %q1, %ch
  %q3 = add i32 %q2, %kv
  %temp1 = add i32 %q3, %wv
  %s1a.lo = lshr i32 %a, 2
  %s1a.hi = shl i32 %a, 30
  %s1a = or i32 %s1a.lo, %s1a.hi
  %s1b.lo = lshr i32 %a, 13
  %s1b.hi = shl i32 %a, 19
  %s1b = or i32 %s1b.lo, %s1b.hi
  %s1c.lo = lshr i32 %a, 22
  %s1c.hi = shl i32 %a, 10
  %s1c = or i32 %s1c.lo, %s1c.hi
  %s1ab = xor i32 %s1a, %s1b
  %bs0 = xor i32 %s1ab, %s1c
  %mj1 = and i32 %a, %b
  %mj2 = and i32 %a, %c
  %mj3 = and i32 %b, %c
  %mj12 = xor i32 %mj1, %mj2
  %maj = xor i32 %mj12, %mj3
  %temp2 = add i32 %bs0, %maj
  %na = add i32 %temp1, %temp2
  %ne = add i32 %d, %temp1
  %t1n = add i32 %t, 1
  %rmore = icmp ult i32 %t1n, 64
  br i1 %rmore, label %round, label %fin
fin:
  %ra = add i32 %ha, %na
  %rb = add i32 %hb, %a
  %rc = add i32 %hc, %b
  %rd = add i32 %hd, %c
  %re = add i32 %he, %ne
  %rf = add i32 %hf, %ee
  %rg = add i32 %hg, %f
  %rh = add i32 %hh, %g
  store i32 %ra, ptr @sha.h, align 4
  store i32 %rb, ptr %hbp, align 4
  store i32 %rc, ptr %hcp, align 4
  store i32 %rd, ptr %hdp, align 4
  store i32 %re, ptr %hep, align 4
  store i32 %rf, ptr %hfp, align 4
  store i32 %rg, ptr %hgp, align 4
  store i32 %rh, ptr %hhp, align 4
  ret void
}

define void @loco_sha_init() {
entry:
  br label %loop
loop:
  %i = phi i64 [ 0, %entry ], [ %j, %loop ]
  %s = getelementptr [8 x i32], ptr @sha.init, i64 0, i64 %i
  %v = load i32, ptr %s, align 4
  %d = getelementptr [8 x i32], ptr @sha.h, i64 0, i64 %i
  store i32 %v, ptr %d, align 4
  %j = add i64 %i, 1
  %more = icmp ult i64 %j, 8
  br i1 %more, label %loop, label %done
done:
  store i64 0, ptr @sha.fill, align 8
  store i64 0, ptr @sha.total, align 8
  ret void
}

define internal void @sha.put(i8 %byte) {
entry:
  %fill = load i64, ptr @sha.fill, align 8
  %p = getelementptr [64 x i8], ptr @sha.block, i64 0, i64 %fill
  store i8 %byte, ptr %p, align 1
  %f1 = add i64 %fill, 1
  %full = icmp eq i64 %f1, 64
  br i1 %full, label %flush, label %keep
flush:
  call void @sha.compress(ptr @sha.block)
  store i64 0, ptr @sha.fill, align 8
  ret void
keep:
  store i64 %f1, ptr @sha.fill, align 8
  ret void
}

; Hash one more byte (0..255).
define void @loco_sha_byte(i32 %byte) {
  %b = trunc i32 %byte to i8
  call void @sha.put(i8 %b)
  %t = load i64, ptr @sha.total, align 8
  %t1 = add i64 %t, 1
  store i64 %t1, ptr @sha.total, align 8
  ret void
}

; Pad and finish; the digest is read with `loco_sha_hex`.
define void @loco_sha_finish() {
entry:
  %bytes = load i64, ptr @sha.total, align 8
  %bits = shl i64 %bytes, 3
  call void @sha.put(i8 128)
  br label %padloop
padloop:
  %fill = load i64, ptr @sha.fill, align 8
  %atend = icmp eq i64 %fill, 56
  br i1 %atend, label %len, label %pad
pad:
  call void @sha.put(i8 0)
  br label %padloop
len:
  br label %lenloop
lenloop:
  %k = phi i32 [ 7, %len ], [ %k1, %lenloop ]
  %sh = mul i32 %k, 8
  %sh64 = zext i32 %sh to i64
  %v = lshr i64 %bits, %sh64
  %b = trunc i64 %v to i8
  call void @sha.put(i8 %b)
  %k1 = sub i32 %k, 1
  %more = icmp sge i32 %k1, 0
  br i1 %more, label %lenloop, label %done
done:
  ret void
}

; Hexadecimal digit `index` (0..63) of the digest, as an ASCII code.
define i32 @loco_sha_hex(i32 %index) {
  %word = lshr i32 %index, 3
  %w64 = zext i32 %word to i64
  %wp = getelementptr [8 x i32], ptr @sha.h, i64 0, i64 %w64
  %w = load i32, ptr %wp, align 4
  %nib = and i32 %index, 7
  %rev = sub i32 7, %nib
  %sh = mul i32 %rev, 4
  %v = lshr i32 %w, %sh
  %d = and i32 %v, 15
  %d64 = zext i32 %d to i64
  %cp = getelementptr [17 x i8], ptr @sha.hex, i64 0, i64 %d64
  %c = load i8, ptr %cp, align 1
  %r = zext i8 %c to i32
  ret i32 %r
}

; Flush standard output (before a child process writes to the same stream).
define void @loco_fs_flush() {
  %out = call ptr @tr_stdout()
  %fl = call i32 @fflush(ptr %out)
  ret void
}

; Write one byte to standard output (the stream `say` writes to).
define void @loco_fs_out_byte(i32 %byte) {
  %out = call ptr @tr_stdout()
  %r = call i32 @fputc(i32 %byte, ptr %out)
  ret void
}

; 1 when standard input is a terminal, else 0.
define i32 @loco_fs_stdin_tty() {
  %r = call i32 @tr_fs_stdin_tty()
  ret i32 %r
}

; 1 when standard error is a terminal, else 0.
define i32 @loco_fs_stderr_tty() {
  %r = call i32 @tr_fs_stderr_tty()
  ret i32 %r
}

; Nanoseconds on a monotonic clock, for measuring how long things take.
define i64 @loco_fs_clock() {
  %t = call i64 @tr_fs_clock()
  ret i64 %t
}

; Windows: run the program named by path buffer 0 with the command line in
; buffer 1, without a shell. Its exit status, or -1 if it did not start.
define i32 @loco_fs_exec() {
entry:
  %a = call i1 @fs.usable(i32 0)
  %b = call i1 @fs.usable(i32 1)
  %ok = and i1 %a, %b
  br i1 %ok, label %go, label %no
go:
  %r = call i32 @tr_fs_exec(ptr @fs.p0, ptr @fs.p1)
  ret i32 %r
no:
  ret i32 -1
}

; Run the program named by path buffer 0 with standard output discarded
; (standard input too on Windows) and standard error written to the file
; named by path buffer 1. Its exit status; -3 if a signal ended it (Unix);
; -2 if it was killed after `seconds` (no limit for 0); -1 if it did not
; start.
define i32 @loco_fs_spawn(i32 %seconds) {
entry:
  %a = call i1 @fs.usable(i32 0)
  %b = call i1 @fs.usable(i32 1)
  %ok = and i1 %a, %b
  br i1 %ok, label %go, label %no
go:
  call void @tr_child_stack(i32 1)
  %r = call i32 @tr_fs_spawn(ptr @fs.p0, ptr @fs.p1, i32 %seconds)
  call void @tr_child_stack(i32 0)
  ret i32 %r
no:
  ret i32 -1
}

; Private descriptor-relative incremental cache I/O.
declare i32 @tr_fs_cache_open(ptr)
declare ptr @tr_fs_cache_read(ptr, ptr, ptr)
declare ptr @tr_fs_cache_write(ptr, ptr)
declare void @tr_fs_cache_finish(ptr, ptr, i32)
declare i32 @fgetc(ptr)
declare i32 @ferror(ptr)
@fs.cache.stream = internal global ptr null
@fs.cache.remain = internal global i64 0
@fs.cache.failed = internal global i1 false
@fs.cache.rmode = private unnamed_addr constant [3 x i8] c"rb\00"

define i32 @loco_fs_cache_open() {
  %ok = call i1 @fs.usable(i32 0)
  br i1 %ok, label %open, label %fail
open:
  %r = call i32 @tr_fs_cache_open(ptr @fs.p0)
  ret i32 %r
fail:
  ret i32 0
}

define i64 @loco_fs_cache_read_open() {
  %ok = call i1 @fs.usable(i32 0)
  br i1 %ok, label %open, label %fail
open:
  %size = alloca i64, align 8
  %f = call ptr @tr_fs_cache_read(ptr @fs.p0, ptr @fs.cache.rmode, ptr %size)
  %bad = icmp eq ptr %f, null
  br i1 %bad, label %fail, label %done
done:
  %n = load i64, ptr %size, align 8
  store ptr %f, ptr @fs.cache.stream, align 8
  store i64 %n, ptr @fs.cache.remain, align 8
  ret i64 %n
fail:
  ret i64 -1
}

define i32 @loco_fs_cache_next() {
  %f = load ptr, ptr @fs.cache.stream, align 8
  %n = load i64, ptr @fs.cache.remain, align 8
  %none = icmp eq ptr %f, null
  %empty = icmp sle i64 %n, 0
  %done = or i1 %none, %empty
  br i1 %done, label %fail, label %read
read:
  %c = call i32 @fgetc(ptr %f)
  %less = sub i64 %n, 1
  store i64 %less, ptr @fs.cache.remain, align 8
  ret i32 %c
fail:
  ret i32 -1
}

define i32 @loco_fs_cache_read_close() {
  %f = load ptr, ptr @fs.cache.stream, align 8
  %none = icmp eq ptr %f, null
  br i1 %none, label %fail, label %check
check:
  %next = call i32 @fgetc(ptr %f)
  %e = call i32 @ferror(ptr %f)
  %rc = call i32 @fclose(ptr %f)
  store ptr null, ptr @fs.cache.stream, align 8
  %end = icmp eq i32 %next, -1
  %noerr = icmp eq i32 %e, 0
  %closed = icmp eq i32 %rc, 0
  %a = and i1 %end, %noerr
  %good = and i1 %a, %closed
  %r = zext i1 %good to i32
  ret i32 %r
fail:
  ret i32 0
}

define i32 @loco_fs_cache_write_open() {
  %key = call i1 @fs.usable(i32 0)
  %tmp = call i1 @fs.usable(i32 1)
  %ok = and i1 %key, %tmp
  br i1 %ok, label %open, label %fail
open:
  %f = call ptr @tr_fs_cache_write(ptr @fs.p1, ptr @fs.wmode)
  %bad = icmp eq ptr %f, null
  br i1 %bad, label %fail, label %done
done:
  store ptr %f, ptr @fs.cache.stream, align 8
  store i1 false, ptr @fs.cache.failed, align 1
  ret i32 1
fail:
  ret i32 0
}

define void @loco_fs_cache_put(i32 %byte) {
  %f = load ptr, ptr @fs.cache.stream, align 8
  %r = call i32 @fputc(i32 %byte, ptr %f)
  %bad = icmp slt i32 %r, 0
  %was = load i1, ptr @fs.cache.failed, align 1
  %failed = or i1 %bad, %was
  store i1 %failed, ptr @fs.cache.failed, align 1
  ret void
}

define void @loco_fs_cache_write_close() {
  %f = load ptr, ptr @fs.cache.stream, align 8
  %r = call i32 @fclose(ptr %f)
  store ptr null, ptr @fs.cache.stream, align 8
  %bad = icmp ne i32 %r, 0
  %was = load i1, ptr @fs.cache.failed, align 1
  %failed = or i1 %bad, %was
  %good = xor i1 %failed, true
  %ok = zext i1 %good to i32
  call void @tr_fs_cache_finish(ptr @fs.p1, ptr @fs.p0, i32 %ok)
  ret void
}

; Complete streaming fingerprint of the Linux executable actually running.
; Do not use argv[0], which may have been replaced since exec.
@fs.image = private unnamed_addr constant [15 x i8] c"/proc/self/exe\00"
define i32 @loco_fs_image_sha() {
entry:
  %f = call ptr @fopen(ptr @fs.image, ptr @fs.cache.rmode)
  %none = icmp eq ptr %f, null
  br i1 %none, label %fail, label %init
init:
  call void @loco_sha_init()
  %buf = alloca [16384 x i8], align 16
  br label %loop
loop:
  %n = call i64 @fread(ptr %buf, i64 1, i64 16384, ptr %f)
  %whole = and i64 %n, -64
  br label %blocks
blocks:
  %off = phi i64 [ 0, %loop ], [ %next, %hashblock ]
  %has = icmp ult i64 %off, %whole
  br i1 %has, label %hashblock, label %blocksdone
hashblock:
  %p = getelementptr i8, ptr %buf, i64 %off
  call void @sha.compress(ptr %p)
  %next = add i64 %off, 64
  br label %blocks
blocksdone:
  %total = load i64, ptr @sha.total, align 8
  %totalnew = add i64 %total, %whole
  store i64 %totalnew, ptr @sha.total, align 8
  br label %tail
; Only a final short fread can leave a nonempty partial SHA block.
tail:
  %i = phi i64 [ %whole, %blocksdone ], [ %i1, %hasbyte ]
  %more = icmp ult i64 %i, %n
  br i1 %more, label %hasbyte, label %chunkdone
hasbyte:
  %bp = getelementptr i8, ptr %buf, i64 %i
  %byte = load i8, ptr %bp, align 1
  %byte32 = zext i8 %byte to i32
  call void @loco_sha_byte(i32 %byte32)
  %i1 = add i64 %i, 1
  br label %tail
chunkdone:
  %full = icmp eq i64 %n, 16384
  br i1 %full, label %loop, label %close
close:
  %e = call i32 @ferror(ptr %f)
  %rc = call i32 @fclose(ptr %f)
  %clean = icmp eq i32 %e, 0
  %closed = icmp eq i32 %rc, 0
  %ok = and i1 %clean, %closed
  br i1 %ok, label %done, label %fail
done:
  call void @loco_sha_finish()
  ret i32 1
fail:
  ret i32 0
}
