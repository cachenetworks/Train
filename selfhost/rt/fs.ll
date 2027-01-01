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

; Unrolled portable SHA-256. Schedule words are expanded immediately before
; use, retaining only the prior 16; this avoids variable-indexed stack words.
define internal void @sha.compress(ptr %block) {
entry:
  %v0 = getelementptr [8 x i32], ptr @sha.h, i64 0, i64 0
  %v1 = load i32, ptr %v0, align 4
  %v2 = getelementptr [8 x i32], ptr @sha.h, i64 0, i64 1
  %v3 = load i32, ptr %v2, align 4
  %v4 = getelementptr [8 x i32], ptr @sha.h, i64 0, i64 2
  %v5 = load i32, ptr %v4, align 4
  %v6 = getelementptr [8 x i32], ptr @sha.h, i64 0, i64 3
  %v7 = load i32, ptr %v6, align 4
  %v8 = getelementptr [8 x i32], ptr @sha.h, i64 0, i64 4
  %v9 = load i32, ptr %v8, align 4
  %v10 = getelementptr [8 x i32], ptr @sha.h, i64 0, i64 5
  %v11 = load i32, ptr %v10, align 4
  %v12 = getelementptr [8 x i32], ptr @sha.h, i64 0, i64 6
  %v13 = load i32, ptr %v12, align 4
  %v14 = getelementptr [8 x i32], ptr @sha.h, i64 0, i64 7
  %v15 = load i32, ptr %v14, align 4
  %v16 = getelementptr i8, ptr %block, i64 0
  %v17 = load i8, ptr %v16, align 1
  %v18 = zext i8 %v17 to i32
  %v19 = shl i32 %v18, 24
  %v20 = getelementptr i8, ptr %block, i64 1
  %v21 = load i8, ptr %v20, align 1
  %v22 = zext i8 %v21 to i32
  %v23 = shl i32 %v22, 16
  %v24 = getelementptr i8, ptr %block, i64 2
  %v25 = load i8, ptr %v24, align 1
  %v26 = zext i8 %v25 to i32
  %v27 = shl i32 %v26, 8
  %v28 = getelementptr i8, ptr %block, i64 3
  %v29 = load i8, ptr %v28, align 1
  %v30 = zext i8 %v29 to i32
  %v31 = or i32 %v19, %v23
  %v32 = or i32 %v27, %v30
  %v33 = or i32 %v31, %v32
  %v34 = lshr i32 %v9, 6
  %v35 = shl i32 %v9, 26
  %v36 = or i32 %v34, %v35
  %v37 = lshr i32 %v9, 11
  %v38 = shl i32 %v9, 21
  %v39 = or i32 %v37, %v38
  %v40 = lshr i32 %v9, 25
  %v41 = shl i32 %v9, 7
  %v42 = or i32 %v40, %v41
  %v43 = xor i32 %v36, %v39
  %v44 = xor i32 %v43, %v42
  %v45 = xor i32 %v11, %v13
  %v46 = and i32 %v9, %v45
  %v47 = xor i32 %v13, %v46
  %v48 = add i32 %v15, %v44
  %v49 = add i32 %v48, %v47
  %v50 = add i32 %v49, 1116352408
  %v51 = add i32 %v50, %v33
  %v52 = lshr i32 %v1, 2
  %v53 = shl i32 %v1, 30
  %v54 = or i32 %v52, %v53
  %v55 = lshr i32 %v1, 13
  %v56 = shl i32 %v1, 19
  %v57 = or i32 %v55, %v56
  %v58 = lshr i32 %v1, 22
  %v59 = shl i32 %v1, 10
  %v60 = or i32 %v58, %v59
  %v61 = xor i32 %v54, %v57
  %v62 = xor i32 %v61, %v60
  %v63 = and i32 %v1, %v3
  %v64 = xor i32 %v1, %v3
  %v65 = and i32 %v5, %v64
  %v66 = xor i32 %v63, %v65
  %v67 = add i32 %v62, %v66
  %v68 = add i32 %v51, %v67
  %v69 = add i32 %v7, %v51
  %v70 = getelementptr i8, ptr %block, i64 4
  %v71 = load i8, ptr %v70, align 1
  %v72 = zext i8 %v71 to i32
  %v73 = shl i32 %v72, 24
  %v74 = getelementptr i8, ptr %block, i64 5
  %v75 = load i8, ptr %v74, align 1
  %v76 = zext i8 %v75 to i32
  %v77 = shl i32 %v76, 16
  %v78 = getelementptr i8, ptr %block, i64 6
  %v79 = load i8, ptr %v78, align 1
  %v80 = zext i8 %v79 to i32
  %v81 = shl i32 %v80, 8
  %v82 = getelementptr i8, ptr %block, i64 7
  %v83 = load i8, ptr %v82, align 1
  %v84 = zext i8 %v83 to i32
  %v85 = or i32 %v73, %v77
  %v86 = or i32 %v81, %v84
  %v87 = or i32 %v85, %v86
  %v88 = lshr i32 %v69, 6
  %v89 = shl i32 %v69, 26
  %v90 = or i32 %v88, %v89
  %v91 = lshr i32 %v69, 11
  %v92 = shl i32 %v69, 21
  %v93 = or i32 %v91, %v92
  %v94 = lshr i32 %v69, 25
  %v95 = shl i32 %v69, 7
  %v96 = or i32 %v94, %v95
  %v97 = xor i32 %v90, %v93
  %v98 = xor i32 %v97, %v96
  %v99 = xor i32 %v9, %v11
  %v100 = and i32 %v69, %v99
  %v101 = xor i32 %v11, %v100
  %v102 = add i32 %v13, %v98
  %v103 = add i32 %v102, %v101
  %v104 = add i32 %v103, 1899447441
  %v105 = add i32 %v104, %v87
  %v106 = lshr i32 %v68, 2
  %v107 = shl i32 %v68, 30
  %v108 = or i32 %v106, %v107
  %v109 = lshr i32 %v68, 13
  %v110 = shl i32 %v68, 19
  %v111 = or i32 %v109, %v110
  %v112 = lshr i32 %v68, 22
  %v113 = shl i32 %v68, 10
  %v114 = or i32 %v112, %v113
  %v115 = xor i32 %v108, %v111
  %v116 = xor i32 %v115, %v114
  %v117 = and i32 %v68, %v1
  %v118 = xor i32 %v68, %v1
  %v119 = and i32 %v3, %v118
  %v120 = xor i32 %v117, %v119
  %v121 = add i32 %v116, %v120
  %v122 = add i32 %v105, %v121
  %v123 = add i32 %v5, %v105
  %v124 = getelementptr i8, ptr %block, i64 8
  %v125 = load i8, ptr %v124, align 1
  %v126 = zext i8 %v125 to i32
  %v127 = shl i32 %v126, 24
  %v128 = getelementptr i8, ptr %block, i64 9
  %v129 = load i8, ptr %v128, align 1
  %v130 = zext i8 %v129 to i32
  %v131 = shl i32 %v130, 16
  %v132 = getelementptr i8, ptr %block, i64 10
  %v133 = load i8, ptr %v132, align 1
  %v134 = zext i8 %v133 to i32
  %v135 = shl i32 %v134, 8
  %v136 = getelementptr i8, ptr %block, i64 11
  %v137 = load i8, ptr %v136, align 1
  %v138 = zext i8 %v137 to i32
  %v139 = or i32 %v127, %v131
  %v140 = or i32 %v135, %v138
  %v141 = or i32 %v139, %v140
  %v142 = lshr i32 %v123, 6
  %v143 = shl i32 %v123, 26
  %v144 = or i32 %v142, %v143
  %v145 = lshr i32 %v123, 11
  %v146 = shl i32 %v123, 21
  %v147 = or i32 %v145, %v146
  %v148 = lshr i32 %v123, 25
  %v149 = shl i32 %v123, 7
  %v150 = or i32 %v148, %v149
  %v151 = xor i32 %v144, %v147
  %v152 = xor i32 %v151, %v150
  %v153 = xor i32 %v69, %v9
  %v154 = and i32 %v123, %v153
  %v155 = xor i32 %v9, %v154
  %v156 = add i32 %v11, %v152
  %v157 = add i32 %v156, %v155
  %v158 = add i32 %v157, 3049323471
  %v159 = add i32 %v158, %v141
  %v160 = lshr i32 %v122, 2
  %v161 = shl i32 %v122, 30
  %v162 = or i32 %v160, %v161
  %v163 = lshr i32 %v122, 13
  %v164 = shl i32 %v122, 19
  %v165 = or i32 %v163, %v164
  %v166 = lshr i32 %v122, 22
  %v167 = shl i32 %v122, 10
  %v168 = or i32 %v166, %v167
  %v169 = xor i32 %v162, %v165
  %v170 = xor i32 %v169, %v168
  %v171 = and i32 %v122, %v68
  %v172 = xor i32 %v122, %v68
  %v173 = and i32 %v1, %v172
  %v174 = xor i32 %v171, %v173
  %v175 = add i32 %v170, %v174
  %v176 = add i32 %v159, %v175
  %v177 = add i32 %v3, %v159
  %v178 = getelementptr i8, ptr %block, i64 12
  %v179 = load i8, ptr %v178, align 1
  %v180 = zext i8 %v179 to i32
  %v181 = shl i32 %v180, 24
  %v182 = getelementptr i8, ptr %block, i64 13
  %v183 = load i8, ptr %v182, align 1
  %v184 = zext i8 %v183 to i32
  %v185 = shl i32 %v184, 16
  %v186 = getelementptr i8, ptr %block, i64 14
  %v187 = load i8, ptr %v186, align 1
  %v188 = zext i8 %v187 to i32
  %v189 = shl i32 %v188, 8
  %v190 = getelementptr i8, ptr %block, i64 15
  %v191 = load i8, ptr %v190, align 1
  %v192 = zext i8 %v191 to i32
  %v193 = or i32 %v181, %v185
  %v194 = or i32 %v189, %v192
  %v195 = or i32 %v193, %v194
  %v196 = lshr i32 %v177, 6
  %v197 = shl i32 %v177, 26
  %v198 = or i32 %v196, %v197
  %v199 = lshr i32 %v177, 11
  %v200 = shl i32 %v177, 21
  %v201 = or i32 %v199, %v200
  %v202 = lshr i32 %v177, 25
  %v203 = shl i32 %v177, 7
  %v204 = or i32 %v202, %v203
  %v205 = xor i32 %v198, %v201
  %v206 = xor i32 %v205, %v204
  %v207 = xor i32 %v123, %v69
  %v208 = and i32 %v177, %v207
  %v209 = xor i32 %v69, %v208
  %v210 = add i32 %v9, %v206
  %v211 = add i32 %v210, %v209
  %v212 = add i32 %v211, 3921009573
  %v213 = add i32 %v212, %v195
  %v214 = lshr i32 %v176, 2
  %v215 = shl i32 %v176, 30
  %v216 = or i32 %v214, %v215
  %v217 = lshr i32 %v176, 13
  %v218 = shl i32 %v176, 19
  %v219 = or i32 %v217, %v218
  %v220 = lshr i32 %v176, 22
  %v221 = shl i32 %v176, 10
  %v222 = or i32 %v220, %v221
  %v223 = xor i32 %v216, %v219
  %v224 = xor i32 %v223, %v222
  %v225 = and i32 %v176, %v122
  %v226 = xor i32 %v176, %v122
  %v227 = and i32 %v68, %v226
  %v228 = xor i32 %v225, %v227
  %v229 = add i32 %v224, %v228
  %v230 = add i32 %v213, %v229
  %v231 = add i32 %v1, %v213
  %v232 = getelementptr i8, ptr %block, i64 16
  %v233 = load i8, ptr %v232, align 1
  %v234 = zext i8 %v233 to i32
  %v235 = shl i32 %v234, 24
  %v236 = getelementptr i8, ptr %block, i64 17
  %v237 = load i8, ptr %v236, align 1
  %v238 = zext i8 %v237 to i32
  %v239 = shl i32 %v238, 16
  %v240 = getelementptr i8, ptr %block, i64 18
  %v241 = load i8, ptr %v240, align 1
  %v242 = zext i8 %v241 to i32
  %v243 = shl i32 %v242, 8
  %v244 = getelementptr i8, ptr %block, i64 19
  %v245 = load i8, ptr %v244, align 1
  %v246 = zext i8 %v245 to i32
  %v247 = or i32 %v235, %v239
  %v248 = or i32 %v243, %v246
  %v249 = or i32 %v247, %v248
  %v250 = lshr i32 %v231, 6
  %v251 = shl i32 %v231, 26
  %v252 = or i32 %v250, %v251
  %v253 = lshr i32 %v231, 11
  %v254 = shl i32 %v231, 21
  %v255 = or i32 %v253, %v254
  %v256 = lshr i32 %v231, 25
  %v257 = shl i32 %v231, 7
  %v258 = or i32 %v256, %v257
  %v259 = xor i32 %v252, %v255
  %v260 = xor i32 %v259, %v258
  %v261 = xor i32 %v177, %v123
  %v262 = and i32 %v231, %v261
  %v263 = xor i32 %v123, %v262
  %v264 = add i32 %v69, %v260
  %v265 = add i32 %v264, %v263
  %v266 = add i32 %v265, 961987163
  %v267 = add i32 %v266, %v249
  %v268 = lshr i32 %v230, 2
  %v269 = shl i32 %v230, 30
  %v270 = or i32 %v268, %v269
  %v271 = lshr i32 %v230, 13
  %v272 = shl i32 %v230, 19
  %v273 = or i32 %v271, %v272
  %v274 = lshr i32 %v230, 22
  %v275 = shl i32 %v230, 10
  %v276 = or i32 %v274, %v275
  %v277 = xor i32 %v270, %v273
  %v278 = xor i32 %v277, %v276
  %v279 = and i32 %v230, %v176
  %v280 = xor i32 %v230, %v176
  %v281 = and i32 %v122, %v280
  %v282 = xor i32 %v279, %v281
  %v283 = add i32 %v278, %v282
  %v284 = add i32 %v267, %v283
  %v285 = add i32 %v68, %v267
  %v286 = getelementptr i8, ptr %block, i64 20
  %v287 = load i8, ptr %v286, align 1
  %v288 = zext i8 %v287 to i32
  %v289 = shl i32 %v288, 24
  %v290 = getelementptr i8, ptr %block, i64 21
  %v291 = load i8, ptr %v290, align 1
  %v292 = zext i8 %v291 to i32
  %v293 = shl i32 %v292, 16
  %v294 = getelementptr i8, ptr %block, i64 22
  %v295 = load i8, ptr %v294, align 1
  %v296 = zext i8 %v295 to i32
  %v297 = shl i32 %v296, 8
  %v298 = getelementptr i8, ptr %block, i64 23
  %v299 = load i8, ptr %v298, align 1
  %v300 = zext i8 %v299 to i32
  %v301 = or i32 %v289, %v293
  %v302 = or i32 %v297, %v300
  %v303 = or i32 %v301, %v302
  %v304 = lshr i32 %v285, 6
  %v305 = shl i32 %v285, 26
  %v306 = or i32 %v304, %v305
  %v307 = lshr i32 %v285, 11
  %v308 = shl i32 %v285, 21
  %v309 = or i32 %v307, %v308
  %v310 = lshr i32 %v285, 25
  %v311 = shl i32 %v285, 7
  %v312 = or i32 %v310, %v311
  %v313 = xor i32 %v306, %v309
  %v314 = xor i32 %v313, %v312
  %v315 = xor i32 %v231, %v177
  %v316 = and i32 %v285, %v315
  %v317 = xor i32 %v177, %v316
  %v318 = add i32 %v123, %v314
  %v319 = add i32 %v318, %v317
  %v320 = add i32 %v319, 1508970993
  %v321 = add i32 %v320, %v303
  %v322 = lshr i32 %v284, 2
  %v323 = shl i32 %v284, 30
  %v324 = or i32 %v322, %v323
  %v325 = lshr i32 %v284, 13
  %v326 = shl i32 %v284, 19
  %v327 = or i32 %v325, %v326
  %v328 = lshr i32 %v284, 22
  %v329 = shl i32 %v284, 10
  %v330 = or i32 %v328, %v329
  %v331 = xor i32 %v324, %v327
  %v332 = xor i32 %v331, %v330
  %v333 = and i32 %v284, %v230
  %v334 = xor i32 %v284, %v230
  %v335 = and i32 %v176, %v334
  %v336 = xor i32 %v333, %v335
  %v337 = add i32 %v332, %v336
  %v338 = add i32 %v321, %v337
  %v339 = add i32 %v122, %v321
  %v340 = getelementptr i8, ptr %block, i64 24
  %v341 = load i8, ptr %v340, align 1
  %v342 = zext i8 %v341 to i32
  %v343 = shl i32 %v342, 24
  %v344 = getelementptr i8, ptr %block, i64 25
  %v345 = load i8, ptr %v344, align 1
  %v346 = zext i8 %v345 to i32
  %v347 = shl i32 %v346, 16
  %v348 = getelementptr i8, ptr %block, i64 26
  %v349 = load i8, ptr %v348, align 1
  %v350 = zext i8 %v349 to i32
  %v351 = shl i32 %v350, 8
  %v352 = getelementptr i8, ptr %block, i64 27
  %v353 = load i8, ptr %v352, align 1
  %v354 = zext i8 %v353 to i32
  %v355 = or i32 %v343, %v347
  %v356 = or i32 %v351, %v354
  %v357 = or i32 %v355, %v356
  %v358 = lshr i32 %v339, 6
  %v359 = shl i32 %v339, 26
  %v360 = or i32 %v358, %v359
  %v361 = lshr i32 %v339, 11
  %v362 = shl i32 %v339, 21
  %v363 = or i32 %v361, %v362
  %v364 = lshr i32 %v339, 25
  %v365 = shl i32 %v339, 7
  %v366 = or i32 %v364, %v365
  %v367 = xor i32 %v360, %v363
  %v368 = xor i32 %v367, %v366
  %v369 = xor i32 %v285, %v231
  %v370 = and i32 %v339, %v369
  %v371 = xor i32 %v231, %v370
  %v372 = add i32 %v177, %v368
  %v373 = add i32 %v372, %v371
  %v374 = add i32 %v373, 2453635748
  %v375 = add i32 %v374, %v357
  %v376 = lshr i32 %v338, 2
  %v377 = shl i32 %v338, 30
  %v378 = or i32 %v376, %v377
  %v379 = lshr i32 %v338, 13
  %v380 = shl i32 %v338, 19
  %v381 = or i32 %v379, %v380
  %v382 = lshr i32 %v338, 22
  %v383 = shl i32 %v338, 10
  %v384 = or i32 %v382, %v383
  %v385 = xor i32 %v378, %v381
  %v386 = xor i32 %v385, %v384
  %v387 = and i32 %v338, %v284
  %v388 = xor i32 %v338, %v284
  %v389 = and i32 %v230, %v388
  %v390 = xor i32 %v387, %v389
  %v391 = add i32 %v386, %v390
  %v392 = add i32 %v375, %v391
  %v393 = add i32 %v176, %v375
  %v394 = getelementptr i8, ptr %block, i64 28
  %v395 = load i8, ptr %v394, align 1
  %v396 = zext i8 %v395 to i32
  %v397 = shl i32 %v396, 24
  %v398 = getelementptr i8, ptr %block, i64 29
  %v399 = load i8, ptr %v398, align 1
  %v400 = zext i8 %v399 to i32
  %v401 = shl i32 %v400, 16
  %v402 = getelementptr i8, ptr %block, i64 30
  %v403 = load i8, ptr %v402, align 1
  %v404 = zext i8 %v403 to i32
  %v405 = shl i32 %v404, 8
  %v406 = getelementptr i8, ptr %block, i64 31
  %v407 = load i8, ptr %v406, align 1
  %v408 = zext i8 %v407 to i32
  %v409 = or i32 %v397, %v401
  %v410 = or i32 %v405, %v408
  %v411 = or i32 %v409, %v410
  %v412 = lshr i32 %v393, 6
  %v413 = shl i32 %v393, 26
  %v414 = or i32 %v412, %v413
  %v415 = lshr i32 %v393, 11
  %v416 = shl i32 %v393, 21
  %v417 = or i32 %v415, %v416
  %v418 = lshr i32 %v393, 25
  %v419 = shl i32 %v393, 7
  %v420 = or i32 %v418, %v419
  %v421 = xor i32 %v414, %v417
  %v422 = xor i32 %v421, %v420
  %v423 = xor i32 %v339, %v285
  %v424 = and i32 %v393, %v423
  %v425 = xor i32 %v285, %v424
  %v426 = add i32 %v231, %v422
  %v427 = add i32 %v426, %v425
  %v428 = add i32 %v427, 2870763221
  %v429 = add i32 %v428, %v411
  %v430 = lshr i32 %v392, 2
  %v431 = shl i32 %v392, 30
  %v432 = or i32 %v430, %v431
  %v433 = lshr i32 %v392, 13
  %v434 = shl i32 %v392, 19
  %v435 = or i32 %v433, %v434
  %v436 = lshr i32 %v392, 22
  %v437 = shl i32 %v392, 10
  %v438 = or i32 %v436, %v437
  %v439 = xor i32 %v432, %v435
  %v440 = xor i32 %v439, %v438
  %v441 = and i32 %v392, %v338
  %v442 = xor i32 %v392, %v338
  %v443 = and i32 %v284, %v442
  %v444 = xor i32 %v441, %v443
  %v445 = add i32 %v440, %v444
  %v446 = add i32 %v429, %v445
  %v447 = add i32 %v230, %v429
  %v448 = getelementptr i8, ptr %block, i64 32
  %v449 = load i8, ptr %v448, align 1
  %v450 = zext i8 %v449 to i32
  %v451 = shl i32 %v450, 24
  %v452 = getelementptr i8, ptr %block, i64 33
  %v453 = load i8, ptr %v452, align 1
  %v454 = zext i8 %v453 to i32
  %v455 = shl i32 %v454, 16
  %v456 = getelementptr i8, ptr %block, i64 34
  %v457 = load i8, ptr %v456, align 1
  %v458 = zext i8 %v457 to i32
  %v459 = shl i32 %v458, 8
  %v460 = getelementptr i8, ptr %block, i64 35
  %v461 = load i8, ptr %v460, align 1
  %v462 = zext i8 %v461 to i32
  %v463 = or i32 %v451, %v455
  %v464 = or i32 %v459, %v462
  %v465 = or i32 %v463, %v464
  %v466 = lshr i32 %v447, 6
  %v467 = shl i32 %v447, 26
  %v468 = or i32 %v466, %v467
  %v469 = lshr i32 %v447, 11
  %v470 = shl i32 %v447, 21
  %v471 = or i32 %v469, %v470
  %v472 = lshr i32 %v447, 25
  %v473 = shl i32 %v447, 7
  %v474 = or i32 %v472, %v473
  %v475 = xor i32 %v468, %v471
  %v476 = xor i32 %v475, %v474
  %v477 = xor i32 %v393, %v339
  %v478 = and i32 %v447, %v477
  %v479 = xor i32 %v339, %v478
  %v480 = add i32 %v285, %v476
  %v481 = add i32 %v480, %v479
  %v482 = add i32 %v481, 3624381080
  %v483 = add i32 %v482, %v465
  %v484 = lshr i32 %v446, 2
  %v485 = shl i32 %v446, 30
  %v486 = or i32 %v484, %v485
  %v487 = lshr i32 %v446, 13
  %v488 = shl i32 %v446, 19
  %v489 = or i32 %v487, %v488
  %v490 = lshr i32 %v446, 22
  %v491 = shl i32 %v446, 10
  %v492 = or i32 %v490, %v491
  %v493 = xor i32 %v486, %v489
  %v494 = xor i32 %v493, %v492
  %v495 = and i32 %v446, %v392
  %v496 = xor i32 %v446, %v392
  %v497 = and i32 %v338, %v496
  %v498 = xor i32 %v495, %v497
  %v499 = add i32 %v494, %v498
  %v500 = add i32 %v483, %v499
  %v501 = add i32 %v284, %v483
  %v502 = getelementptr i8, ptr %block, i64 36
  %v503 = load i8, ptr %v502, align 1
  %v504 = zext i8 %v503 to i32
  %v505 = shl i32 %v504, 24
  %v506 = getelementptr i8, ptr %block, i64 37
  %v507 = load i8, ptr %v506, align 1
  %v508 = zext i8 %v507 to i32
  %v509 = shl i32 %v508, 16
  %v510 = getelementptr i8, ptr %block, i64 38
  %v511 = load i8, ptr %v510, align 1
  %v512 = zext i8 %v511 to i32
  %v513 = shl i32 %v512, 8
  %v514 = getelementptr i8, ptr %block, i64 39
  %v515 = load i8, ptr %v514, align 1
  %v516 = zext i8 %v515 to i32
  %v517 = or i32 %v505, %v509
  %v518 = or i32 %v513, %v516
  %v519 = or i32 %v517, %v518
  %v520 = lshr i32 %v501, 6
  %v521 = shl i32 %v501, 26
  %v522 = or i32 %v520, %v521
  %v523 = lshr i32 %v501, 11
  %v524 = shl i32 %v501, 21
  %v525 = or i32 %v523, %v524
  %v526 = lshr i32 %v501, 25
  %v527 = shl i32 %v501, 7
  %v528 = or i32 %v526, %v527
  %v529 = xor i32 %v522, %v525
  %v530 = xor i32 %v529, %v528
  %v531 = xor i32 %v447, %v393
  %v532 = and i32 %v501, %v531
  %v533 = xor i32 %v393, %v532
  %v534 = add i32 %v339, %v530
  %v535 = add i32 %v534, %v533
  %v536 = add i32 %v535, 310598401
  %v537 = add i32 %v536, %v519
  %v538 = lshr i32 %v500, 2
  %v539 = shl i32 %v500, 30
  %v540 = or i32 %v538, %v539
  %v541 = lshr i32 %v500, 13
  %v542 = shl i32 %v500, 19
  %v543 = or i32 %v541, %v542
  %v544 = lshr i32 %v500, 22
  %v545 = shl i32 %v500, 10
  %v546 = or i32 %v544, %v545
  %v547 = xor i32 %v540, %v543
  %v548 = xor i32 %v547, %v546
  %v549 = and i32 %v500, %v446
  %v550 = xor i32 %v500, %v446
  %v551 = and i32 %v392, %v550
  %v552 = xor i32 %v549, %v551
  %v553 = add i32 %v548, %v552
  %v554 = add i32 %v537, %v553
  %v555 = add i32 %v338, %v537
  %v556 = getelementptr i8, ptr %block, i64 40
  %v557 = load i8, ptr %v556, align 1
  %v558 = zext i8 %v557 to i32
  %v559 = shl i32 %v558, 24
  %v560 = getelementptr i8, ptr %block, i64 41
  %v561 = load i8, ptr %v560, align 1
  %v562 = zext i8 %v561 to i32
  %v563 = shl i32 %v562, 16
  %v564 = getelementptr i8, ptr %block, i64 42
  %v565 = load i8, ptr %v564, align 1
  %v566 = zext i8 %v565 to i32
  %v567 = shl i32 %v566, 8
  %v568 = getelementptr i8, ptr %block, i64 43
  %v569 = load i8, ptr %v568, align 1
  %v570 = zext i8 %v569 to i32
  %v571 = or i32 %v559, %v563
  %v572 = or i32 %v567, %v570
  %v573 = or i32 %v571, %v572
  %v574 = lshr i32 %v555, 6
  %v575 = shl i32 %v555, 26
  %v576 = or i32 %v574, %v575
  %v577 = lshr i32 %v555, 11
  %v578 = shl i32 %v555, 21
  %v579 = or i32 %v577, %v578
  %v580 = lshr i32 %v555, 25
  %v581 = shl i32 %v555, 7
  %v582 = or i32 %v580, %v581
  %v583 = xor i32 %v576, %v579
  %v584 = xor i32 %v583, %v582
  %v585 = xor i32 %v501, %v447
  %v586 = and i32 %v555, %v585
  %v587 = xor i32 %v447, %v586
  %v588 = add i32 %v393, %v584
  %v589 = add i32 %v588, %v587
  %v590 = add i32 %v589, 607225278
  %v591 = add i32 %v590, %v573
  %v592 = lshr i32 %v554, 2
  %v593 = shl i32 %v554, 30
  %v594 = or i32 %v592, %v593
  %v595 = lshr i32 %v554, 13
  %v596 = shl i32 %v554, 19
  %v597 = or i32 %v595, %v596
  %v598 = lshr i32 %v554, 22
  %v599 = shl i32 %v554, 10
  %v600 = or i32 %v598, %v599
  %v601 = xor i32 %v594, %v597
  %v602 = xor i32 %v601, %v600
  %v603 = and i32 %v554, %v500
  %v604 = xor i32 %v554, %v500
  %v605 = and i32 %v446, %v604
  %v606 = xor i32 %v603, %v605
  %v607 = add i32 %v602, %v606
  %v608 = add i32 %v591, %v607
  %v609 = add i32 %v392, %v591
  %v610 = getelementptr i8, ptr %block, i64 44
  %v611 = load i8, ptr %v610, align 1
  %v612 = zext i8 %v611 to i32
  %v613 = shl i32 %v612, 24
  %v614 = getelementptr i8, ptr %block, i64 45
  %v615 = load i8, ptr %v614, align 1
  %v616 = zext i8 %v615 to i32
  %v617 = shl i32 %v616, 16
  %v618 = getelementptr i8, ptr %block, i64 46
  %v619 = load i8, ptr %v618, align 1
  %v620 = zext i8 %v619 to i32
  %v621 = shl i32 %v620, 8
  %v622 = getelementptr i8, ptr %block, i64 47
  %v623 = load i8, ptr %v622, align 1
  %v624 = zext i8 %v623 to i32
  %v625 = or i32 %v613, %v617
  %v626 = or i32 %v621, %v624
  %v627 = or i32 %v625, %v626
  %v628 = lshr i32 %v609, 6
  %v629 = shl i32 %v609, 26
  %v630 = or i32 %v628, %v629
  %v631 = lshr i32 %v609, 11
  %v632 = shl i32 %v609, 21
  %v633 = or i32 %v631, %v632
  %v634 = lshr i32 %v609, 25
  %v635 = shl i32 %v609, 7
  %v636 = or i32 %v634, %v635
  %v637 = xor i32 %v630, %v633
  %v638 = xor i32 %v637, %v636
  %v639 = xor i32 %v555, %v501
  %v640 = and i32 %v609, %v639
  %v641 = xor i32 %v501, %v640
  %v642 = add i32 %v447, %v638
  %v643 = add i32 %v642, %v641
  %v644 = add i32 %v643, 1426881987
  %v645 = add i32 %v644, %v627
  %v646 = lshr i32 %v608, 2
  %v647 = shl i32 %v608, 30
  %v648 = or i32 %v646, %v647
  %v649 = lshr i32 %v608, 13
  %v650 = shl i32 %v608, 19
  %v651 = or i32 %v649, %v650
  %v652 = lshr i32 %v608, 22
  %v653 = shl i32 %v608, 10
  %v654 = or i32 %v652, %v653
  %v655 = xor i32 %v648, %v651
  %v656 = xor i32 %v655, %v654
  %v657 = and i32 %v608, %v554
  %v658 = xor i32 %v608, %v554
  %v659 = and i32 %v500, %v658
  %v660 = xor i32 %v657, %v659
  %v661 = add i32 %v656, %v660
  %v662 = add i32 %v645, %v661
  %v663 = add i32 %v446, %v645
  %v664 = getelementptr i8, ptr %block, i64 48
  %v665 = load i8, ptr %v664, align 1
  %v666 = zext i8 %v665 to i32
  %v667 = shl i32 %v666, 24
  %v668 = getelementptr i8, ptr %block, i64 49
  %v669 = load i8, ptr %v668, align 1
  %v670 = zext i8 %v669 to i32
  %v671 = shl i32 %v670, 16
  %v672 = getelementptr i8, ptr %block, i64 50
  %v673 = load i8, ptr %v672, align 1
  %v674 = zext i8 %v673 to i32
  %v675 = shl i32 %v674, 8
  %v676 = getelementptr i8, ptr %block, i64 51
  %v677 = load i8, ptr %v676, align 1
  %v678 = zext i8 %v677 to i32
  %v679 = or i32 %v667, %v671
  %v680 = or i32 %v675, %v678
  %v681 = or i32 %v679, %v680
  %v682 = lshr i32 %v663, 6
  %v683 = shl i32 %v663, 26
  %v684 = or i32 %v682, %v683
  %v685 = lshr i32 %v663, 11
  %v686 = shl i32 %v663, 21
  %v687 = or i32 %v685, %v686
  %v688 = lshr i32 %v663, 25
  %v689 = shl i32 %v663, 7
  %v690 = or i32 %v688, %v689
  %v691 = xor i32 %v684, %v687
  %v692 = xor i32 %v691, %v690
  %v693 = xor i32 %v609, %v555
  %v694 = and i32 %v663, %v693
  %v695 = xor i32 %v555, %v694
  %v696 = add i32 %v501, %v692
  %v697 = add i32 %v696, %v695
  %v698 = add i32 %v697, 1925078388
  %v699 = add i32 %v698, %v681
  %v700 = lshr i32 %v662, 2
  %v701 = shl i32 %v662, 30
  %v702 = or i32 %v700, %v701
  %v703 = lshr i32 %v662, 13
  %v704 = shl i32 %v662, 19
  %v705 = or i32 %v703, %v704
  %v706 = lshr i32 %v662, 22
  %v707 = shl i32 %v662, 10
  %v708 = or i32 %v706, %v707
  %v709 = xor i32 %v702, %v705
  %v710 = xor i32 %v709, %v708
  %v711 = and i32 %v662, %v608
  %v712 = xor i32 %v662, %v608
  %v713 = and i32 %v554, %v712
  %v714 = xor i32 %v711, %v713
  %v715 = add i32 %v710, %v714
  %v716 = add i32 %v699, %v715
  %v717 = add i32 %v500, %v699
  %v718 = getelementptr i8, ptr %block, i64 52
  %v719 = load i8, ptr %v718, align 1
  %v720 = zext i8 %v719 to i32
  %v721 = shl i32 %v720, 24
  %v722 = getelementptr i8, ptr %block, i64 53
  %v723 = load i8, ptr %v722, align 1
  %v724 = zext i8 %v723 to i32
  %v725 = shl i32 %v724, 16
  %v726 = getelementptr i8, ptr %block, i64 54
  %v727 = load i8, ptr %v726, align 1
  %v728 = zext i8 %v727 to i32
  %v729 = shl i32 %v728, 8
  %v730 = getelementptr i8, ptr %block, i64 55
  %v731 = load i8, ptr %v730, align 1
  %v732 = zext i8 %v731 to i32
  %v733 = or i32 %v721, %v725
  %v734 = or i32 %v729, %v732
  %v735 = or i32 %v733, %v734
  %v736 = lshr i32 %v717, 6
  %v737 = shl i32 %v717, 26
  %v738 = or i32 %v736, %v737
  %v739 = lshr i32 %v717, 11
  %v740 = shl i32 %v717, 21
  %v741 = or i32 %v739, %v740
  %v742 = lshr i32 %v717, 25
  %v743 = shl i32 %v717, 7
  %v744 = or i32 %v742, %v743
  %v745 = xor i32 %v738, %v741
  %v746 = xor i32 %v745, %v744
  %v747 = xor i32 %v663, %v609
  %v748 = and i32 %v717, %v747
  %v749 = xor i32 %v609, %v748
  %v750 = add i32 %v555, %v746
  %v751 = add i32 %v750, %v749
  %v752 = add i32 %v751, 2162078206
  %v753 = add i32 %v752, %v735
  %v754 = lshr i32 %v716, 2
  %v755 = shl i32 %v716, 30
  %v756 = or i32 %v754, %v755
  %v757 = lshr i32 %v716, 13
  %v758 = shl i32 %v716, 19
  %v759 = or i32 %v757, %v758
  %v760 = lshr i32 %v716, 22
  %v761 = shl i32 %v716, 10
  %v762 = or i32 %v760, %v761
  %v763 = xor i32 %v756, %v759
  %v764 = xor i32 %v763, %v762
  %v765 = and i32 %v716, %v662
  %v766 = xor i32 %v716, %v662
  %v767 = and i32 %v608, %v766
  %v768 = xor i32 %v765, %v767
  %v769 = add i32 %v764, %v768
  %v770 = add i32 %v753, %v769
  %v771 = add i32 %v554, %v753
  %v772 = getelementptr i8, ptr %block, i64 56
  %v773 = load i8, ptr %v772, align 1
  %v774 = zext i8 %v773 to i32
  %v775 = shl i32 %v774, 24
  %v776 = getelementptr i8, ptr %block, i64 57
  %v777 = load i8, ptr %v776, align 1
  %v778 = zext i8 %v777 to i32
  %v779 = shl i32 %v778, 16
  %v780 = getelementptr i8, ptr %block, i64 58
  %v781 = load i8, ptr %v780, align 1
  %v782 = zext i8 %v781 to i32
  %v783 = shl i32 %v782, 8
  %v784 = getelementptr i8, ptr %block, i64 59
  %v785 = load i8, ptr %v784, align 1
  %v786 = zext i8 %v785 to i32
  %v787 = or i32 %v775, %v779
  %v788 = or i32 %v783, %v786
  %v789 = or i32 %v787, %v788
  %v790 = lshr i32 %v771, 6
  %v791 = shl i32 %v771, 26
  %v792 = or i32 %v790, %v791
  %v793 = lshr i32 %v771, 11
  %v794 = shl i32 %v771, 21
  %v795 = or i32 %v793, %v794
  %v796 = lshr i32 %v771, 25
  %v797 = shl i32 %v771, 7
  %v798 = or i32 %v796, %v797
  %v799 = xor i32 %v792, %v795
  %v800 = xor i32 %v799, %v798
  %v801 = xor i32 %v717, %v663
  %v802 = and i32 %v771, %v801
  %v803 = xor i32 %v663, %v802
  %v804 = add i32 %v609, %v800
  %v805 = add i32 %v804, %v803
  %v806 = add i32 %v805, 2614888103
  %v807 = add i32 %v806, %v789
  %v808 = lshr i32 %v770, 2
  %v809 = shl i32 %v770, 30
  %v810 = or i32 %v808, %v809
  %v811 = lshr i32 %v770, 13
  %v812 = shl i32 %v770, 19
  %v813 = or i32 %v811, %v812
  %v814 = lshr i32 %v770, 22
  %v815 = shl i32 %v770, 10
  %v816 = or i32 %v814, %v815
  %v817 = xor i32 %v810, %v813
  %v818 = xor i32 %v817, %v816
  %v819 = and i32 %v770, %v716
  %v820 = xor i32 %v770, %v716
  %v821 = and i32 %v662, %v820
  %v822 = xor i32 %v819, %v821
  %v823 = add i32 %v818, %v822
  %v824 = add i32 %v807, %v823
  %v825 = add i32 %v608, %v807
  %v826 = getelementptr i8, ptr %block, i64 60
  %v827 = load i8, ptr %v826, align 1
  %v828 = zext i8 %v827 to i32
  %v829 = shl i32 %v828, 24
  %v830 = getelementptr i8, ptr %block, i64 61
  %v831 = load i8, ptr %v830, align 1
  %v832 = zext i8 %v831 to i32
  %v833 = shl i32 %v832, 16
  %v834 = getelementptr i8, ptr %block, i64 62
  %v835 = load i8, ptr %v834, align 1
  %v836 = zext i8 %v835 to i32
  %v837 = shl i32 %v836, 8
  %v838 = getelementptr i8, ptr %block, i64 63
  %v839 = load i8, ptr %v838, align 1
  %v840 = zext i8 %v839 to i32
  %v841 = or i32 %v829, %v833
  %v842 = or i32 %v837, %v840
  %v843 = or i32 %v841, %v842
  %v844 = lshr i32 %v825, 6
  %v845 = shl i32 %v825, 26
  %v846 = or i32 %v844, %v845
  %v847 = lshr i32 %v825, 11
  %v848 = shl i32 %v825, 21
  %v849 = or i32 %v847, %v848
  %v850 = lshr i32 %v825, 25
  %v851 = shl i32 %v825, 7
  %v852 = or i32 %v850, %v851
  %v853 = xor i32 %v846, %v849
  %v854 = xor i32 %v853, %v852
  %v855 = xor i32 %v771, %v717
  %v856 = and i32 %v825, %v855
  %v857 = xor i32 %v717, %v856
  %v858 = add i32 %v663, %v854
  %v859 = add i32 %v858, %v857
  %v860 = add i32 %v859, 3248222580
  %v861 = add i32 %v860, %v843
  %v862 = lshr i32 %v824, 2
  %v863 = shl i32 %v824, 30
  %v864 = or i32 %v862, %v863
  %v865 = lshr i32 %v824, 13
  %v866 = shl i32 %v824, 19
  %v867 = or i32 %v865, %v866
  %v868 = lshr i32 %v824, 22
  %v869 = shl i32 %v824, 10
  %v870 = or i32 %v868, %v869
  %v871 = xor i32 %v864, %v867
  %v872 = xor i32 %v871, %v870
  %v873 = and i32 %v824, %v770
  %v874 = xor i32 %v824, %v770
  %v875 = and i32 %v716, %v874
  %v876 = xor i32 %v873, %v875
  %v877 = add i32 %v872, %v876
  %v878 = add i32 %v861, %v877
  %v879 = add i32 %v662, %v861
  %v880 = lshr i32 %v87, 7
  %v881 = shl i32 %v87, 25
  %v882 = or i32 %v880, %v881
  %v883 = lshr i32 %v87, 18
  %v884 = shl i32 %v87, 14
  %v885 = or i32 %v883, %v884
  %v886 = lshr i32 %v87, 3
  %v887 = xor i32 %v882, %v885
  %v888 = xor i32 %v887, %v886
  %v889 = lshr i32 %v789, 17
  %v890 = shl i32 %v789, 15
  %v891 = or i32 %v889, %v890
  %v892 = lshr i32 %v789, 19
  %v893 = shl i32 %v789, 13
  %v894 = or i32 %v892, %v893
  %v895 = lshr i32 %v789, 10
  %v896 = xor i32 %v891, %v894
  %v897 = xor i32 %v896, %v895
  %v898 = add i32 %v33, %v888
  %v899 = add i32 %v898, %v519
  %v900 = add i32 %v899, %v897
  %v901 = lshr i32 %v879, 6
  %v902 = shl i32 %v879, 26
  %v903 = or i32 %v901, %v902
  %v904 = lshr i32 %v879, 11
  %v905 = shl i32 %v879, 21
  %v906 = or i32 %v904, %v905
  %v907 = lshr i32 %v879, 25
  %v908 = shl i32 %v879, 7
  %v909 = or i32 %v907, %v908
  %v910 = xor i32 %v903, %v906
  %v911 = xor i32 %v910, %v909
  %v912 = xor i32 %v825, %v771
  %v913 = and i32 %v879, %v912
  %v914 = xor i32 %v771, %v913
  %v915 = add i32 %v717, %v911
  %v916 = add i32 %v915, %v914
  %v917 = add i32 %v916, 3835390401
  %v918 = add i32 %v917, %v900
  %v919 = lshr i32 %v878, 2
  %v920 = shl i32 %v878, 30
  %v921 = or i32 %v919, %v920
  %v922 = lshr i32 %v878, 13
  %v923 = shl i32 %v878, 19
  %v924 = or i32 %v922, %v923
  %v925 = lshr i32 %v878, 22
  %v926 = shl i32 %v878, 10
  %v927 = or i32 %v925, %v926
  %v928 = xor i32 %v921, %v924
  %v929 = xor i32 %v928, %v927
  %v930 = and i32 %v878, %v824
  %v931 = xor i32 %v878, %v824
  %v932 = and i32 %v770, %v931
  %v933 = xor i32 %v930, %v932
  %v934 = add i32 %v929, %v933
  %v935 = add i32 %v918, %v934
  %v936 = add i32 %v716, %v918
  %v937 = lshr i32 %v141, 7
  %v938 = shl i32 %v141, 25
  %v939 = or i32 %v937, %v938
  %v940 = lshr i32 %v141, 18
  %v941 = shl i32 %v141, 14
  %v942 = or i32 %v940, %v941
  %v943 = lshr i32 %v141, 3
  %v944 = xor i32 %v939, %v942
  %v945 = xor i32 %v944, %v943
  %v946 = lshr i32 %v843, 17
  %v947 = shl i32 %v843, 15
  %v948 = or i32 %v946, %v947
  %v949 = lshr i32 %v843, 19
  %v950 = shl i32 %v843, 13
  %v951 = or i32 %v949, %v950
  %v952 = lshr i32 %v843, 10
  %v953 = xor i32 %v948, %v951
  %v954 = xor i32 %v953, %v952
  %v955 = add i32 %v87, %v945
  %v956 = add i32 %v955, %v573
  %v957 = add i32 %v956, %v954
  %v958 = lshr i32 %v936, 6
  %v959 = shl i32 %v936, 26
  %v960 = or i32 %v958, %v959
  %v961 = lshr i32 %v936, 11
  %v962 = shl i32 %v936, 21
  %v963 = or i32 %v961, %v962
  %v964 = lshr i32 %v936, 25
  %v965 = shl i32 %v936, 7
  %v966 = or i32 %v964, %v965
  %v967 = xor i32 %v960, %v963
  %v968 = xor i32 %v967, %v966
  %v969 = xor i32 %v879, %v825
  %v970 = and i32 %v936, %v969
  %v971 = xor i32 %v825, %v970
  %v972 = add i32 %v771, %v968
  %v973 = add i32 %v972, %v971
  %v974 = add i32 %v973, 4022224774
  %v975 = add i32 %v974, %v957
  %v976 = lshr i32 %v935, 2
  %v977 = shl i32 %v935, 30
  %v978 = or i32 %v976, %v977
  %v979 = lshr i32 %v935, 13
  %v980 = shl i32 %v935, 19
  %v981 = or i32 %v979, %v980
  %v982 = lshr i32 %v935, 22
  %v983 = shl i32 %v935, 10
  %v984 = or i32 %v982, %v983
  %v985 = xor i32 %v978, %v981
  %v986 = xor i32 %v985, %v984
  %v987 = and i32 %v935, %v878
  %v988 = xor i32 %v935, %v878
  %v989 = and i32 %v824, %v988
  %v990 = xor i32 %v987, %v989
  %v991 = add i32 %v986, %v990
  %v992 = add i32 %v975, %v991
  %v993 = add i32 %v770, %v975
  %v994 = lshr i32 %v195, 7
  %v995 = shl i32 %v195, 25
  %v996 = or i32 %v994, %v995
  %v997 = lshr i32 %v195, 18
  %v998 = shl i32 %v195, 14
  %v999 = or i32 %v997, %v998
  %v1000 = lshr i32 %v195, 3
  %v1001 = xor i32 %v996, %v999
  %v1002 = xor i32 %v1001, %v1000
  %v1003 = lshr i32 %v900, 17
  %v1004 = shl i32 %v900, 15
  %v1005 = or i32 %v1003, %v1004
  %v1006 = lshr i32 %v900, 19
  %v1007 = shl i32 %v900, 13
  %v1008 = or i32 %v1006, %v1007
  %v1009 = lshr i32 %v900, 10
  %v1010 = xor i32 %v1005, %v1008
  %v1011 = xor i32 %v1010, %v1009
  %v1012 = add i32 %v141, %v1002
  %v1013 = add i32 %v1012, %v627
  %v1014 = add i32 %v1013, %v1011
  %v1015 = lshr i32 %v993, 6
  %v1016 = shl i32 %v993, 26
  %v1017 = or i32 %v1015, %v1016
  %v1018 = lshr i32 %v993, 11
  %v1019 = shl i32 %v993, 21
  %v1020 = or i32 %v1018, %v1019
  %v1021 = lshr i32 %v993, 25
  %v1022 = shl i32 %v993, 7
  %v1023 = or i32 %v1021, %v1022
  %v1024 = xor i32 %v1017, %v1020
  %v1025 = xor i32 %v1024, %v1023
  %v1026 = xor i32 %v936, %v879
  %v1027 = and i32 %v993, %v1026
  %v1028 = xor i32 %v879, %v1027
  %v1029 = add i32 %v825, %v1025
  %v1030 = add i32 %v1029, %v1028
  %v1031 = add i32 %v1030, 264347078
  %v1032 = add i32 %v1031, %v1014
  %v1033 = lshr i32 %v992, 2
  %v1034 = shl i32 %v992, 30
  %v1035 = or i32 %v1033, %v1034
  %v1036 = lshr i32 %v992, 13
  %v1037 = shl i32 %v992, 19
  %v1038 = or i32 %v1036, %v1037
  %v1039 = lshr i32 %v992, 22
  %v1040 = shl i32 %v992, 10
  %v1041 = or i32 %v1039, %v1040
  %v1042 = xor i32 %v1035, %v1038
  %v1043 = xor i32 %v1042, %v1041
  %v1044 = and i32 %v992, %v935
  %v1045 = xor i32 %v992, %v935
  %v1046 = and i32 %v878, %v1045
  %v1047 = xor i32 %v1044, %v1046
  %v1048 = add i32 %v1043, %v1047
  %v1049 = add i32 %v1032, %v1048
  %v1050 = add i32 %v824, %v1032
  %v1051 = lshr i32 %v249, 7
  %v1052 = shl i32 %v249, 25
  %v1053 = or i32 %v1051, %v1052
  %v1054 = lshr i32 %v249, 18
  %v1055 = shl i32 %v249, 14
  %v1056 = or i32 %v1054, %v1055
  %v1057 = lshr i32 %v249, 3
  %v1058 = xor i32 %v1053, %v1056
  %v1059 = xor i32 %v1058, %v1057
  %v1060 = lshr i32 %v957, 17
  %v1061 = shl i32 %v957, 15
  %v1062 = or i32 %v1060, %v1061
  %v1063 = lshr i32 %v957, 19
  %v1064 = shl i32 %v957, 13
  %v1065 = or i32 %v1063, %v1064
  %v1066 = lshr i32 %v957, 10
  %v1067 = xor i32 %v1062, %v1065
  %v1068 = xor i32 %v1067, %v1066
  %v1069 = add i32 %v195, %v1059
  %v1070 = add i32 %v1069, %v681
  %v1071 = add i32 %v1070, %v1068
  %v1072 = lshr i32 %v1050, 6
  %v1073 = shl i32 %v1050, 26
  %v1074 = or i32 %v1072, %v1073
  %v1075 = lshr i32 %v1050, 11
  %v1076 = shl i32 %v1050, 21
  %v1077 = or i32 %v1075, %v1076
  %v1078 = lshr i32 %v1050, 25
  %v1079 = shl i32 %v1050, 7
  %v1080 = or i32 %v1078, %v1079
  %v1081 = xor i32 %v1074, %v1077
  %v1082 = xor i32 %v1081, %v1080
  %v1083 = xor i32 %v993, %v936
  %v1084 = and i32 %v1050, %v1083
  %v1085 = xor i32 %v936, %v1084
  %v1086 = add i32 %v879, %v1082
  %v1087 = add i32 %v1086, %v1085
  %v1088 = add i32 %v1087, 604807628
  %v1089 = add i32 %v1088, %v1071
  %v1090 = lshr i32 %v1049, 2
  %v1091 = shl i32 %v1049, 30
  %v1092 = or i32 %v1090, %v1091
  %v1093 = lshr i32 %v1049, 13
  %v1094 = shl i32 %v1049, 19
  %v1095 = or i32 %v1093, %v1094
  %v1096 = lshr i32 %v1049, 22
  %v1097 = shl i32 %v1049, 10
  %v1098 = or i32 %v1096, %v1097
  %v1099 = xor i32 %v1092, %v1095
  %v1100 = xor i32 %v1099, %v1098
  %v1101 = and i32 %v1049, %v992
  %v1102 = xor i32 %v1049, %v992
  %v1103 = and i32 %v935, %v1102
  %v1104 = xor i32 %v1101, %v1103
  %v1105 = add i32 %v1100, %v1104
  %v1106 = add i32 %v1089, %v1105
  %v1107 = add i32 %v878, %v1089
  %v1108 = lshr i32 %v303, 7
  %v1109 = shl i32 %v303, 25
  %v1110 = or i32 %v1108, %v1109
  %v1111 = lshr i32 %v303, 18
  %v1112 = shl i32 %v303, 14
  %v1113 = or i32 %v1111, %v1112
  %v1114 = lshr i32 %v303, 3
  %v1115 = xor i32 %v1110, %v1113
  %v1116 = xor i32 %v1115, %v1114
  %v1117 = lshr i32 %v1014, 17
  %v1118 = shl i32 %v1014, 15
  %v1119 = or i32 %v1117, %v1118
  %v1120 = lshr i32 %v1014, 19
  %v1121 = shl i32 %v1014, 13
  %v1122 = or i32 %v1120, %v1121
  %v1123 = lshr i32 %v1014, 10
  %v1124 = xor i32 %v1119, %v1122
  %v1125 = xor i32 %v1124, %v1123
  %v1126 = add i32 %v249, %v1116
  %v1127 = add i32 %v1126, %v735
  %v1128 = add i32 %v1127, %v1125
  %v1129 = lshr i32 %v1107, 6
  %v1130 = shl i32 %v1107, 26
  %v1131 = or i32 %v1129, %v1130
  %v1132 = lshr i32 %v1107, 11
  %v1133 = shl i32 %v1107, 21
  %v1134 = or i32 %v1132, %v1133
  %v1135 = lshr i32 %v1107, 25
  %v1136 = shl i32 %v1107, 7
  %v1137 = or i32 %v1135, %v1136
  %v1138 = xor i32 %v1131, %v1134
  %v1139 = xor i32 %v1138, %v1137
  %v1140 = xor i32 %v1050, %v993
  %v1141 = and i32 %v1107, %v1140
  %v1142 = xor i32 %v993, %v1141
  %v1143 = add i32 %v936, %v1139
  %v1144 = add i32 %v1143, %v1142
  %v1145 = add i32 %v1144, 770255983
  %v1146 = add i32 %v1145, %v1128
  %v1147 = lshr i32 %v1106, 2
  %v1148 = shl i32 %v1106, 30
  %v1149 = or i32 %v1147, %v1148
  %v1150 = lshr i32 %v1106, 13
  %v1151 = shl i32 %v1106, 19
  %v1152 = or i32 %v1150, %v1151
  %v1153 = lshr i32 %v1106, 22
  %v1154 = shl i32 %v1106, 10
  %v1155 = or i32 %v1153, %v1154
  %v1156 = xor i32 %v1149, %v1152
  %v1157 = xor i32 %v1156, %v1155
  %v1158 = and i32 %v1106, %v1049
  %v1159 = xor i32 %v1106, %v1049
  %v1160 = and i32 %v992, %v1159
  %v1161 = xor i32 %v1158, %v1160
  %v1162 = add i32 %v1157, %v1161
  %v1163 = add i32 %v1146, %v1162
  %v1164 = add i32 %v935, %v1146
  %v1165 = lshr i32 %v357, 7
  %v1166 = shl i32 %v357, 25
  %v1167 = or i32 %v1165, %v1166
  %v1168 = lshr i32 %v357, 18
  %v1169 = shl i32 %v357, 14
  %v1170 = or i32 %v1168, %v1169
  %v1171 = lshr i32 %v357, 3
  %v1172 = xor i32 %v1167, %v1170
  %v1173 = xor i32 %v1172, %v1171
  %v1174 = lshr i32 %v1071, 17
  %v1175 = shl i32 %v1071, 15
  %v1176 = or i32 %v1174, %v1175
  %v1177 = lshr i32 %v1071, 19
  %v1178 = shl i32 %v1071, 13
  %v1179 = or i32 %v1177, %v1178
  %v1180 = lshr i32 %v1071, 10
  %v1181 = xor i32 %v1176, %v1179
  %v1182 = xor i32 %v1181, %v1180
  %v1183 = add i32 %v303, %v1173
  %v1184 = add i32 %v1183, %v789
  %v1185 = add i32 %v1184, %v1182
  %v1186 = lshr i32 %v1164, 6
  %v1187 = shl i32 %v1164, 26
  %v1188 = or i32 %v1186, %v1187
  %v1189 = lshr i32 %v1164, 11
  %v1190 = shl i32 %v1164, 21
  %v1191 = or i32 %v1189, %v1190
  %v1192 = lshr i32 %v1164, 25
  %v1193 = shl i32 %v1164, 7
  %v1194 = or i32 %v1192, %v1193
  %v1195 = xor i32 %v1188, %v1191
  %v1196 = xor i32 %v1195, %v1194
  %v1197 = xor i32 %v1107, %v1050
  %v1198 = and i32 %v1164, %v1197
  %v1199 = xor i32 %v1050, %v1198
  %v1200 = add i32 %v993, %v1196
  %v1201 = add i32 %v1200, %v1199
  %v1202 = add i32 %v1201, 1249150122
  %v1203 = add i32 %v1202, %v1185
  %v1204 = lshr i32 %v1163, 2
  %v1205 = shl i32 %v1163, 30
  %v1206 = or i32 %v1204, %v1205
  %v1207 = lshr i32 %v1163, 13
  %v1208 = shl i32 %v1163, 19
  %v1209 = or i32 %v1207, %v1208
  %v1210 = lshr i32 %v1163, 22
  %v1211 = shl i32 %v1163, 10
  %v1212 = or i32 %v1210, %v1211
  %v1213 = xor i32 %v1206, %v1209
  %v1214 = xor i32 %v1213, %v1212
  %v1215 = and i32 %v1163, %v1106
  %v1216 = xor i32 %v1163, %v1106
  %v1217 = and i32 %v1049, %v1216
  %v1218 = xor i32 %v1215, %v1217
  %v1219 = add i32 %v1214, %v1218
  %v1220 = add i32 %v1203, %v1219
  %v1221 = add i32 %v992, %v1203
  %v1222 = lshr i32 %v411, 7
  %v1223 = shl i32 %v411, 25
  %v1224 = or i32 %v1222, %v1223
  %v1225 = lshr i32 %v411, 18
  %v1226 = shl i32 %v411, 14
  %v1227 = or i32 %v1225, %v1226
  %v1228 = lshr i32 %v411, 3
  %v1229 = xor i32 %v1224, %v1227
  %v1230 = xor i32 %v1229, %v1228
  %v1231 = lshr i32 %v1128, 17
  %v1232 = shl i32 %v1128, 15
  %v1233 = or i32 %v1231, %v1232
  %v1234 = lshr i32 %v1128, 19
  %v1235 = shl i32 %v1128, 13
  %v1236 = or i32 %v1234, %v1235
  %v1237 = lshr i32 %v1128, 10
  %v1238 = xor i32 %v1233, %v1236
  %v1239 = xor i32 %v1238, %v1237
  %v1240 = add i32 %v357, %v1230
  %v1241 = add i32 %v1240, %v843
  %v1242 = add i32 %v1241, %v1239
  %v1243 = lshr i32 %v1221, 6
  %v1244 = shl i32 %v1221, 26
  %v1245 = or i32 %v1243, %v1244
  %v1246 = lshr i32 %v1221, 11
  %v1247 = shl i32 %v1221, 21
  %v1248 = or i32 %v1246, %v1247
  %v1249 = lshr i32 %v1221, 25
  %v1250 = shl i32 %v1221, 7
  %v1251 = or i32 %v1249, %v1250
  %v1252 = xor i32 %v1245, %v1248
  %v1253 = xor i32 %v1252, %v1251
  %v1254 = xor i32 %v1164, %v1107
  %v1255 = and i32 %v1221, %v1254
  %v1256 = xor i32 %v1107, %v1255
  %v1257 = add i32 %v1050, %v1253
  %v1258 = add i32 %v1257, %v1256
  %v1259 = add i32 %v1258, 1555081692
  %v1260 = add i32 %v1259, %v1242
  %v1261 = lshr i32 %v1220, 2
  %v1262 = shl i32 %v1220, 30
  %v1263 = or i32 %v1261, %v1262
  %v1264 = lshr i32 %v1220, 13
  %v1265 = shl i32 %v1220, 19
  %v1266 = or i32 %v1264, %v1265
  %v1267 = lshr i32 %v1220, 22
  %v1268 = shl i32 %v1220, 10
  %v1269 = or i32 %v1267, %v1268
  %v1270 = xor i32 %v1263, %v1266
  %v1271 = xor i32 %v1270, %v1269
  %v1272 = and i32 %v1220, %v1163
  %v1273 = xor i32 %v1220, %v1163
  %v1274 = and i32 %v1106, %v1273
  %v1275 = xor i32 %v1272, %v1274
  %v1276 = add i32 %v1271, %v1275
  %v1277 = add i32 %v1260, %v1276
  %v1278 = add i32 %v1049, %v1260
  %v1279 = lshr i32 %v465, 7
  %v1280 = shl i32 %v465, 25
  %v1281 = or i32 %v1279, %v1280
  %v1282 = lshr i32 %v465, 18
  %v1283 = shl i32 %v465, 14
  %v1284 = or i32 %v1282, %v1283
  %v1285 = lshr i32 %v465, 3
  %v1286 = xor i32 %v1281, %v1284
  %v1287 = xor i32 %v1286, %v1285
  %v1288 = lshr i32 %v1185, 17
  %v1289 = shl i32 %v1185, 15
  %v1290 = or i32 %v1288, %v1289
  %v1291 = lshr i32 %v1185, 19
  %v1292 = shl i32 %v1185, 13
  %v1293 = or i32 %v1291, %v1292
  %v1294 = lshr i32 %v1185, 10
  %v1295 = xor i32 %v1290, %v1293
  %v1296 = xor i32 %v1295, %v1294
  %v1297 = add i32 %v411, %v1287
  %v1298 = add i32 %v1297, %v900
  %v1299 = add i32 %v1298, %v1296
  %v1300 = lshr i32 %v1278, 6
  %v1301 = shl i32 %v1278, 26
  %v1302 = or i32 %v1300, %v1301
  %v1303 = lshr i32 %v1278, 11
  %v1304 = shl i32 %v1278, 21
  %v1305 = or i32 %v1303, %v1304
  %v1306 = lshr i32 %v1278, 25
  %v1307 = shl i32 %v1278, 7
  %v1308 = or i32 %v1306, %v1307
  %v1309 = xor i32 %v1302, %v1305
  %v1310 = xor i32 %v1309, %v1308
  %v1311 = xor i32 %v1221, %v1164
  %v1312 = and i32 %v1278, %v1311
  %v1313 = xor i32 %v1164, %v1312
  %v1314 = add i32 %v1107, %v1310
  %v1315 = add i32 %v1314, %v1313
  %v1316 = add i32 %v1315, 1996064986
  %v1317 = add i32 %v1316, %v1299
  %v1318 = lshr i32 %v1277, 2
  %v1319 = shl i32 %v1277, 30
  %v1320 = or i32 %v1318, %v1319
  %v1321 = lshr i32 %v1277, 13
  %v1322 = shl i32 %v1277, 19
  %v1323 = or i32 %v1321, %v1322
  %v1324 = lshr i32 %v1277, 22
  %v1325 = shl i32 %v1277, 10
  %v1326 = or i32 %v1324, %v1325
  %v1327 = xor i32 %v1320, %v1323
  %v1328 = xor i32 %v1327, %v1326
  %v1329 = and i32 %v1277, %v1220
  %v1330 = xor i32 %v1277, %v1220
  %v1331 = and i32 %v1163, %v1330
  %v1332 = xor i32 %v1329, %v1331
  %v1333 = add i32 %v1328, %v1332
  %v1334 = add i32 %v1317, %v1333
  %v1335 = add i32 %v1106, %v1317
  %v1336 = lshr i32 %v519, 7
  %v1337 = shl i32 %v519, 25
  %v1338 = or i32 %v1336, %v1337
  %v1339 = lshr i32 %v519, 18
  %v1340 = shl i32 %v519, 14
  %v1341 = or i32 %v1339, %v1340
  %v1342 = lshr i32 %v519, 3
  %v1343 = xor i32 %v1338, %v1341
  %v1344 = xor i32 %v1343, %v1342
  %v1345 = lshr i32 %v1242, 17
  %v1346 = shl i32 %v1242, 15
  %v1347 = or i32 %v1345, %v1346
  %v1348 = lshr i32 %v1242, 19
  %v1349 = shl i32 %v1242, 13
  %v1350 = or i32 %v1348, %v1349
  %v1351 = lshr i32 %v1242, 10
  %v1352 = xor i32 %v1347, %v1350
  %v1353 = xor i32 %v1352, %v1351
  %v1354 = add i32 %v465, %v1344
  %v1355 = add i32 %v1354, %v957
  %v1356 = add i32 %v1355, %v1353
  %v1357 = lshr i32 %v1335, 6
  %v1358 = shl i32 %v1335, 26
  %v1359 = or i32 %v1357, %v1358
  %v1360 = lshr i32 %v1335, 11
  %v1361 = shl i32 %v1335, 21
  %v1362 = or i32 %v1360, %v1361
  %v1363 = lshr i32 %v1335, 25
  %v1364 = shl i32 %v1335, 7
  %v1365 = or i32 %v1363, %v1364
  %v1366 = xor i32 %v1359, %v1362
  %v1367 = xor i32 %v1366, %v1365
  %v1368 = xor i32 %v1278, %v1221
  %v1369 = and i32 %v1335, %v1368
  %v1370 = xor i32 %v1221, %v1369
  %v1371 = add i32 %v1164, %v1367
  %v1372 = add i32 %v1371, %v1370
  %v1373 = add i32 %v1372, 2554220882
  %v1374 = add i32 %v1373, %v1356
  %v1375 = lshr i32 %v1334, 2
  %v1376 = shl i32 %v1334, 30
  %v1377 = or i32 %v1375, %v1376
  %v1378 = lshr i32 %v1334, 13
  %v1379 = shl i32 %v1334, 19
  %v1380 = or i32 %v1378, %v1379
  %v1381 = lshr i32 %v1334, 22
  %v1382 = shl i32 %v1334, 10
  %v1383 = or i32 %v1381, %v1382
  %v1384 = xor i32 %v1377, %v1380
  %v1385 = xor i32 %v1384, %v1383
  %v1386 = and i32 %v1334, %v1277
  %v1387 = xor i32 %v1334, %v1277
  %v1388 = and i32 %v1220, %v1387
  %v1389 = xor i32 %v1386, %v1388
  %v1390 = add i32 %v1385, %v1389
  %v1391 = add i32 %v1374, %v1390
  %v1392 = add i32 %v1163, %v1374
  %v1393 = lshr i32 %v573, 7
  %v1394 = shl i32 %v573, 25
  %v1395 = or i32 %v1393, %v1394
  %v1396 = lshr i32 %v573, 18
  %v1397 = shl i32 %v573, 14
  %v1398 = or i32 %v1396, %v1397
  %v1399 = lshr i32 %v573, 3
  %v1400 = xor i32 %v1395, %v1398
  %v1401 = xor i32 %v1400, %v1399
  %v1402 = lshr i32 %v1299, 17
  %v1403 = shl i32 %v1299, 15
  %v1404 = or i32 %v1402, %v1403
  %v1405 = lshr i32 %v1299, 19
  %v1406 = shl i32 %v1299, 13
  %v1407 = or i32 %v1405, %v1406
  %v1408 = lshr i32 %v1299, 10
  %v1409 = xor i32 %v1404, %v1407
  %v1410 = xor i32 %v1409, %v1408
  %v1411 = add i32 %v519, %v1401
  %v1412 = add i32 %v1411, %v1014
  %v1413 = add i32 %v1412, %v1410
  %v1414 = lshr i32 %v1392, 6
  %v1415 = shl i32 %v1392, 26
  %v1416 = or i32 %v1414, %v1415
  %v1417 = lshr i32 %v1392, 11
  %v1418 = shl i32 %v1392, 21
  %v1419 = or i32 %v1417, %v1418
  %v1420 = lshr i32 %v1392, 25
  %v1421 = shl i32 %v1392, 7
  %v1422 = or i32 %v1420, %v1421
  %v1423 = xor i32 %v1416, %v1419
  %v1424 = xor i32 %v1423, %v1422
  %v1425 = xor i32 %v1335, %v1278
  %v1426 = and i32 %v1392, %v1425
  %v1427 = xor i32 %v1278, %v1426
  %v1428 = add i32 %v1221, %v1424
  %v1429 = add i32 %v1428, %v1427
  %v1430 = add i32 %v1429, 2821834349
  %v1431 = add i32 %v1430, %v1413
  %v1432 = lshr i32 %v1391, 2
  %v1433 = shl i32 %v1391, 30
  %v1434 = or i32 %v1432, %v1433
  %v1435 = lshr i32 %v1391, 13
  %v1436 = shl i32 %v1391, 19
  %v1437 = or i32 %v1435, %v1436
  %v1438 = lshr i32 %v1391, 22
  %v1439 = shl i32 %v1391, 10
  %v1440 = or i32 %v1438, %v1439
  %v1441 = xor i32 %v1434, %v1437
  %v1442 = xor i32 %v1441, %v1440
  %v1443 = and i32 %v1391, %v1334
  %v1444 = xor i32 %v1391, %v1334
  %v1445 = and i32 %v1277, %v1444
  %v1446 = xor i32 %v1443, %v1445
  %v1447 = add i32 %v1442, %v1446
  %v1448 = add i32 %v1431, %v1447
  %v1449 = add i32 %v1220, %v1431
  %v1450 = lshr i32 %v627, 7
  %v1451 = shl i32 %v627, 25
  %v1452 = or i32 %v1450, %v1451
  %v1453 = lshr i32 %v627, 18
  %v1454 = shl i32 %v627, 14
  %v1455 = or i32 %v1453, %v1454
  %v1456 = lshr i32 %v627, 3
  %v1457 = xor i32 %v1452, %v1455
  %v1458 = xor i32 %v1457, %v1456
  %v1459 = lshr i32 %v1356, 17
  %v1460 = shl i32 %v1356, 15
  %v1461 = or i32 %v1459, %v1460
  %v1462 = lshr i32 %v1356, 19
  %v1463 = shl i32 %v1356, 13
  %v1464 = or i32 %v1462, %v1463
  %v1465 = lshr i32 %v1356, 10
  %v1466 = xor i32 %v1461, %v1464
  %v1467 = xor i32 %v1466, %v1465
  %v1468 = add i32 %v573, %v1458
  %v1469 = add i32 %v1468, %v1071
  %v1470 = add i32 %v1469, %v1467
  %v1471 = lshr i32 %v1449, 6
  %v1472 = shl i32 %v1449, 26
  %v1473 = or i32 %v1471, %v1472
  %v1474 = lshr i32 %v1449, 11
  %v1475 = shl i32 %v1449, 21
  %v1476 = or i32 %v1474, %v1475
  %v1477 = lshr i32 %v1449, 25
  %v1478 = shl i32 %v1449, 7
  %v1479 = or i32 %v1477, %v1478
  %v1480 = xor i32 %v1473, %v1476
  %v1481 = xor i32 %v1480, %v1479
  %v1482 = xor i32 %v1392, %v1335
  %v1483 = and i32 %v1449, %v1482
  %v1484 = xor i32 %v1335, %v1483
  %v1485 = add i32 %v1278, %v1481
  %v1486 = add i32 %v1485, %v1484
  %v1487 = add i32 %v1486, 2952996808
  %v1488 = add i32 %v1487, %v1470
  %v1489 = lshr i32 %v1448, 2
  %v1490 = shl i32 %v1448, 30
  %v1491 = or i32 %v1489, %v1490
  %v1492 = lshr i32 %v1448, 13
  %v1493 = shl i32 %v1448, 19
  %v1494 = or i32 %v1492, %v1493
  %v1495 = lshr i32 %v1448, 22
  %v1496 = shl i32 %v1448, 10
  %v1497 = or i32 %v1495, %v1496
  %v1498 = xor i32 %v1491, %v1494
  %v1499 = xor i32 %v1498, %v1497
  %v1500 = and i32 %v1448, %v1391
  %v1501 = xor i32 %v1448, %v1391
  %v1502 = and i32 %v1334, %v1501
  %v1503 = xor i32 %v1500, %v1502
  %v1504 = add i32 %v1499, %v1503
  %v1505 = add i32 %v1488, %v1504
  %v1506 = add i32 %v1277, %v1488
  %v1507 = lshr i32 %v681, 7
  %v1508 = shl i32 %v681, 25
  %v1509 = or i32 %v1507, %v1508
  %v1510 = lshr i32 %v681, 18
  %v1511 = shl i32 %v681, 14
  %v1512 = or i32 %v1510, %v1511
  %v1513 = lshr i32 %v681, 3
  %v1514 = xor i32 %v1509, %v1512
  %v1515 = xor i32 %v1514, %v1513
  %v1516 = lshr i32 %v1413, 17
  %v1517 = shl i32 %v1413, 15
  %v1518 = or i32 %v1516, %v1517
  %v1519 = lshr i32 %v1413, 19
  %v1520 = shl i32 %v1413, 13
  %v1521 = or i32 %v1519, %v1520
  %v1522 = lshr i32 %v1413, 10
  %v1523 = xor i32 %v1518, %v1521
  %v1524 = xor i32 %v1523, %v1522
  %v1525 = add i32 %v627, %v1515
  %v1526 = add i32 %v1525, %v1128
  %v1527 = add i32 %v1526, %v1524
  %v1528 = lshr i32 %v1506, 6
  %v1529 = shl i32 %v1506, 26
  %v1530 = or i32 %v1528, %v1529
  %v1531 = lshr i32 %v1506, 11
  %v1532 = shl i32 %v1506, 21
  %v1533 = or i32 %v1531, %v1532
  %v1534 = lshr i32 %v1506, 25
  %v1535 = shl i32 %v1506, 7
  %v1536 = or i32 %v1534, %v1535
  %v1537 = xor i32 %v1530, %v1533
  %v1538 = xor i32 %v1537, %v1536
  %v1539 = xor i32 %v1449, %v1392
  %v1540 = and i32 %v1506, %v1539
  %v1541 = xor i32 %v1392, %v1540
  %v1542 = add i32 %v1335, %v1538
  %v1543 = add i32 %v1542, %v1541
  %v1544 = add i32 %v1543, 3210313671
  %v1545 = add i32 %v1544, %v1527
  %v1546 = lshr i32 %v1505, 2
  %v1547 = shl i32 %v1505, 30
  %v1548 = or i32 %v1546, %v1547
  %v1549 = lshr i32 %v1505, 13
  %v1550 = shl i32 %v1505, 19
  %v1551 = or i32 %v1549, %v1550
  %v1552 = lshr i32 %v1505, 22
  %v1553 = shl i32 %v1505, 10
  %v1554 = or i32 %v1552, %v1553
  %v1555 = xor i32 %v1548, %v1551
  %v1556 = xor i32 %v1555, %v1554
  %v1557 = and i32 %v1505, %v1448
  %v1558 = xor i32 %v1505, %v1448
  %v1559 = and i32 %v1391, %v1558
  %v1560 = xor i32 %v1557, %v1559
  %v1561 = add i32 %v1556, %v1560
  %v1562 = add i32 %v1545, %v1561
  %v1563 = add i32 %v1334, %v1545
  %v1564 = lshr i32 %v735, 7
  %v1565 = shl i32 %v735, 25
  %v1566 = or i32 %v1564, %v1565
  %v1567 = lshr i32 %v735, 18
  %v1568 = shl i32 %v735, 14
  %v1569 = or i32 %v1567, %v1568
  %v1570 = lshr i32 %v735, 3
  %v1571 = xor i32 %v1566, %v1569
  %v1572 = xor i32 %v1571, %v1570
  %v1573 = lshr i32 %v1470, 17
  %v1574 = shl i32 %v1470, 15
  %v1575 = or i32 %v1573, %v1574
  %v1576 = lshr i32 %v1470, 19
  %v1577 = shl i32 %v1470, 13
  %v1578 = or i32 %v1576, %v1577
  %v1579 = lshr i32 %v1470, 10
  %v1580 = xor i32 %v1575, %v1578
  %v1581 = xor i32 %v1580, %v1579
  %v1582 = add i32 %v681, %v1572
  %v1583 = add i32 %v1582, %v1185
  %v1584 = add i32 %v1583, %v1581
  %v1585 = lshr i32 %v1563, 6
  %v1586 = shl i32 %v1563, 26
  %v1587 = or i32 %v1585, %v1586
  %v1588 = lshr i32 %v1563, 11
  %v1589 = shl i32 %v1563, 21
  %v1590 = or i32 %v1588, %v1589
  %v1591 = lshr i32 %v1563, 25
  %v1592 = shl i32 %v1563, 7
  %v1593 = or i32 %v1591, %v1592
  %v1594 = xor i32 %v1587, %v1590
  %v1595 = xor i32 %v1594, %v1593
  %v1596 = xor i32 %v1506, %v1449
  %v1597 = and i32 %v1563, %v1596
  %v1598 = xor i32 %v1449, %v1597
  %v1599 = add i32 %v1392, %v1595
  %v1600 = add i32 %v1599, %v1598
  %v1601 = add i32 %v1600, 3336571891
  %v1602 = add i32 %v1601, %v1584
  %v1603 = lshr i32 %v1562, 2
  %v1604 = shl i32 %v1562, 30
  %v1605 = or i32 %v1603, %v1604
  %v1606 = lshr i32 %v1562, 13
  %v1607 = shl i32 %v1562, 19
  %v1608 = or i32 %v1606, %v1607
  %v1609 = lshr i32 %v1562, 22
  %v1610 = shl i32 %v1562, 10
  %v1611 = or i32 %v1609, %v1610
  %v1612 = xor i32 %v1605, %v1608
  %v1613 = xor i32 %v1612, %v1611
  %v1614 = and i32 %v1562, %v1505
  %v1615 = xor i32 %v1562, %v1505
  %v1616 = and i32 %v1448, %v1615
  %v1617 = xor i32 %v1614, %v1616
  %v1618 = add i32 %v1613, %v1617
  %v1619 = add i32 %v1602, %v1618
  %v1620 = add i32 %v1391, %v1602
  %v1621 = lshr i32 %v789, 7
  %v1622 = shl i32 %v789, 25
  %v1623 = or i32 %v1621, %v1622
  %v1624 = lshr i32 %v789, 18
  %v1625 = shl i32 %v789, 14
  %v1626 = or i32 %v1624, %v1625
  %v1627 = lshr i32 %v789, 3
  %v1628 = xor i32 %v1623, %v1626
  %v1629 = xor i32 %v1628, %v1627
  %v1630 = lshr i32 %v1527, 17
  %v1631 = shl i32 %v1527, 15
  %v1632 = or i32 %v1630, %v1631
  %v1633 = lshr i32 %v1527, 19
  %v1634 = shl i32 %v1527, 13
  %v1635 = or i32 %v1633, %v1634
  %v1636 = lshr i32 %v1527, 10
  %v1637 = xor i32 %v1632, %v1635
  %v1638 = xor i32 %v1637, %v1636
  %v1639 = add i32 %v735, %v1629
  %v1640 = add i32 %v1639, %v1242
  %v1641 = add i32 %v1640, %v1638
  %v1642 = lshr i32 %v1620, 6
  %v1643 = shl i32 %v1620, 26
  %v1644 = or i32 %v1642, %v1643
  %v1645 = lshr i32 %v1620, 11
  %v1646 = shl i32 %v1620, 21
  %v1647 = or i32 %v1645, %v1646
  %v1648 = lshr i32 %v1620, 25
  %v1649 = shl i32 %v1620, 7
  %v1650 = or i32 %v1648, %v1649
  %v1651 = xor i32 %v1644, %v1647
  %v1652 = xor i32 %v1651, %v1650
  %v1653 = xor i32 %v1563, %v1506
  %v1654 = and i32 %v1620, %v1653
  %v1655 = xor i32 %v1506, %v1654
  %v1656 = add i32 %v1449, %v1652
  %v1657 = add i32 %v1656, %v1655
  %v1658 = add i32 %v1657, 3584528711
  %v1659 = add i32 %v1658, %v1641
  %v1660 = lshr i32 %v1619, 2
  %v1661 = shl i32 %v1619, 30
  %v1662 = or i32 %v1660, %v1661
  %v1663 = lshr i32 %v1619, 13
  %v1664 = shl i32 %v1619, 19
  %v1665 = or i32 %v1663, %v1664
  %v1666 = lshr i32 %v1619, 22
  %v1667 = shl i32 %v1619, 10
  %v1668 = or i32 %v1666, %v1667
  %v1669 = xor i32 %v1662, %v1665
  %v1670 = xor i32 %v1669, %v1668
  %v1671 = and i32 %v1619, %v1562
  %v1672 = xor i32 %v1619, %v1562
  %v1673 = and i32 %v1505, %v1672
  %v1674 = xor i32 %v1671, %v1673
  %v1675 = add i32 %v1670, %v1674
  %v1676 = add i32 %v1659, %v1675
  %v1677 = add i32 %v1448, %v1659
  %v1678 = lshr i32 %v843, 7
  %v1679 = shl i32 %v843, 25
  %v1680 = or i32 %v1678, %v1679
  %v1681 = lshr i32 %v843, 18
  %v1682 = shl i32 %v843, 14
  %v1683 = or i32 %v1681, %v1682
  %v1684 = lshr i32 %v843, 3
  %v1685 = xor i32 %v1680, %v1683
  %v1686 = xor i32 %v1685, %v1684
  %v1687 = lshr i32 %v1584, 17
  %v1688 = shl i32 %v1584, 15
  %v1689 = or i32 %v1687, %v1688
  %v1690 = lshr i32 %v1584, 19
  %v1691 = shl i32 %v1584, 13
  %v1692 = or i32 %v1690, %v1691
  %v1693 = lshr i32 %v1584, 10
  %v1694 = xor i32 %v1689, %v1692
  %v1695 = xor i32 %v1694, %v1693
  %v1696 = add i32 %v789, %v1686
  %v1697 = add i32 %v1696, %v1299
  %v1698 = add i32 %v1697, %v1695
  %v1699 = lshr i32 %v1677, 6
  %v1700 = shl i32 %v1677, 26
  %v1701 = or i32 %v1699, %v1700
  %v1702 = lshr i32 %v1677, 11
  %v1703 = shl i32 %v1677, 21
  %v1704 = or i32 %v1702, %v1703
  %v1705 = lshr i32 %v1677, 25
  %v1706 = shl i32 %v1677, 7
  %v1707 = or i32 %v1705, %v1706
  %v1708 = xor i32 %v1701, %v1704
  %v1709 = xor i32 %v1708, %v1707
  %v1710 = xor i32 %v1620, %v1563
  %v1711 = and i32 %v1677, %v1710
  %v1712 = xor i32 %v1563, %v1711
  %v1713 = add i32 %v1506, %v1709
  %v1714 = add i32 %v1713, %v1712
  %v1715 = add i32 %v1714, 113926993
  %v1716 = add i32 %v1715, %v1698
  %v1717 = lshr i32 %v1676, 2
  %v1718 = shl i32 %v1676, 30
  %v1719 = or i32 %v1717, %v1718
  %v1720 = lshr i32 %v1676, 13
  %v1721 = shl i32 %v1676, 19
  %v1722 = or i32 %v1720, %v1721
  %v1723 = lshr i32 %v1676, 22
  %v1724 = shl i32 %v1676, 10
  %v1725 = or i32 %v1723, %v1724
  %v1726 = xor i32 %v1719, %v1722
  %v1727 = xor i32 %v1726, %v1725
  %v1728 = and i32 %v1676, %v1619
  %v1729 = xor i32 %v1676, %v1619
  %v1730 = and i32 %v1562, %v1729
  %v1731 = xor i32 %v1728, %v1730
  %v1732 = add i32 %v1727, %v1731
  %v1733 = add i32 %v1716, %v1732
  %v1734 = add i32 %v1505, %v1716
  %v1735 = lshr i32 %v900, 7
  %v1736 = shl i32 %v900, 25
  %v1737 = or i32 %v1735, %v1736
  %v1738 = lshr i32 %v900, 18
  %v1739 = shl i32 %v900, 14
  %v1740 = or i32 %v1738, %v1739
  %v1741 = lshr i32 %v900, 3
  %v1742 = xor i32 %v1737, %v1740
  %v1743 = xor i32 %v1742, %v1741
  %v1744 = lshr i32 %v1641, 17
  %v1745 = shl i32 %v1641, 15
  %v1746 = or i32 %v1744, %v1745
  %v1747 = lshr i32 %v1641, 19
  %v1748 = shl i32 %v1641, 13
  %v1749 = or i32 %v1747, %v1748
  %v1750 = lshr i32 %v1641, 10
  %v1751 = xor i32 %v1746, %v1749
  %v1752 = xor i32 %v1751, %v1750
  %v1753 = add i32 %v843, %v1743
  %v1754 = add i32 %v1753, %v1356
  %v1755 = add i32 %v1754, %v1752
  %v1756 = lshr i32 %v1734, 6
  %v1757 = shl i32 %v1734, 26
  %v1758 = or i32 %v1756, %v1757
  %v1759 = lshr i32 %v1734, 11
  %v1760 = shl i32 %v1734, 21
  %v1761 = or i32 %v1759, %v1760
  %v1762 = lshr i32 %v1734, 25
  %v1763 = shl i32 %v1734, 7
  %v1764 = or i32 %v1762, %v1763
  %v1765 = xor i32 %v1758, %v1761
  %v1766 = xor i32 %v1765, %v1764
  %v1767 = xor i32 %v1677, %v1620
  %v1768 = and i32 %v1734, %v1767
  %v1769 = xor i32 %v1620, %v1768
  %v1770 = add i32 %v1563, %v1766
  %v1771 = add i32 %v1770, %v1769
  %v1772 = add i32 %v1771, 338241895
  %v1773 = add i32 %v1772, %v1755
  %v1774 = lshr i32 %v1733, 2
  %v1775 = shl i32 %v1733, 30
  %v1776 = or i32 %v1774, %v1775
  %v1777 = lshr i32 %v1733, 13
  %v1778 = shl i32 %v1733, 19
  %v1779 = or i32 %v1777, %v1778
  %v1780 = lshr i32 %v1733, 22
  %v1781 = shl i32 %v1733, 10
  %v1782 = or i32 %v1780, %v1781
  %v1783 = xor i32 %v1776, %v1779
  %v1784 = xor i32 %v1783, %v1782
  %v1785 = and i32 %v1733, %v1676
  %v1786 = xor i32 %v1733, %v1676
  %v1787 = and i32 %v1619, %v1786
  %v1788 = xor i32 %v1785, %v1787
  %v1789 = add i32 %v1784, %v1788
  %v1790 = add i32 %v1773, %v1789
  %v1791 = add i32 %v1562, %v1773
  %v1792 = lshr i32 %v957, 7
  %v1793 = shl i32 %v957, 25
  %v1794 = or i32 %v1792, %v1793
  %v1795 = lshr i32 %v957, 18
  %v1796 = shl i32 %v957, 14
  %v1797 = or i32 %v1795, %v1796
  %v1798 = lshr i32 %v957, 3
  %v1799 = xor i32 %v1794, %v1797
  %v1800 = xor i32 %v1799, %v1798
  %v1801 = lshr i32 %v1698, 17
  %v1802 = shl i32 %v1698, 15
  %v1803 = or i32 %v1801, %v1802
  %v1804 = lshr i32 %v1698, 19
  %v1805 = shl i32 %v1698, 13
  %v1806 = or i32 %v1804, %v1805
  %v1807 = lshr i32 %v1698, 10
  %v1808 = xor i32 %v1803, %v1806
  %v1809 = xor i32 %v1808, %v1807
  %v1810 = add i32 %v900, %v1800
  %v1811 = add i32 %v1810, %v1413
  %v1812 = add i32 %v1811, %v1809
  %v1813 = lshr i32 %v1791, 6
  %v1814 = shl i32 %v1791, 26
  %v1815 = or i32 %v1813, %v1814
  %v1816 = lshr i32 %v1791, 11
  %v1817 = shl i32 %v1791, 21
  %v1818 = or i32 %v1816, %v1817
  %v1819 = lshr i32 %v1791, 25
  %v1820 = shl i32 %v1791, 7
  %v1821 = or i32 %v1819, %v1820
  %v1822 = xor i32 %v1815, %v1818
  %v1823 = xor i32 %v1822, %v1821
  %v1824 = xor i32 %v1734, %v1677
  %v1825 = and i32 %v1791, %v1824
  %v1826 = xor i32 %v1677, %v1825
  %v1827 = add i32 %v1620, %v1823
  %v1828 = add i32 %v1827, %v1826
  %v1829 = add i32 %v1828, 666307205
  %v1830 = add i32 %v1829, %v1812
  %v1831 = lshr i32 %v1790, 2
  %v1832 = shl i32 %v1790, 30
  %v1833 = or i32 %v1831, %v1832
  %v1834 = lshr i32 %v1790, 13
  %v1835 = shl i32 %v1790, 19
  %v1836 = or i32 %v1834, %v1835
  %v1837 = lshr i32 %v1790, 22
  %v1838 = shl i32 %v1790, 10
  %v1839 = or i32 %v1837, %v1838
  %v1840 = xor i32 %v1833, %v1836
  %v1841 = xor i32 %v1840, %v1839
  %v1842 = and i32 %v1790, %v1733
  %v1843 = xor i32 %v1790, %v1733
  %v1844 = and i32 %v1676, %v1843
  %v1845 = xor i32 %v1842, %v1844
  %v1846 = add i32 %v1841, %v1845
  %v1847 = add i32 %v1830, %v1846
  %v1848 = add i32 %v1619, %v1830
  %v1849 = lshr i32 %v1014, 7
  %v1850 = shl i32 %v1014, 25
  %v1851 = or i32 %v1849, %v1850
  %v1852 = lshr i32 %v1014, 18
  %v1853 = shl i32 %v1014, 14
  %v1854 = or i32 %v1852, %v1853
  %v1855 = lshr i32 %v1014, 3
  %v1856 = xor i32 %v1851, %v1854
  %v1857 = xor i32 %v1856, %v1855
  %v1858 = lshr i32 %v1755, 17
  %v1859 = shl i32 %v1755, 15
  %v1860 = or i32 %v1858, %v1859
  %v1861 = lshr i32 %v1755, 19
  %v1862 = shl i32 %v1755, 13
  %v1863 = or i32 %v1861, %v1862
  %v1864 = lshr i32 %v1755, 10
  %v1865 = xor i32 %v1860, %v1863
  %v1866 = xor i32 %v1865, %v1864
  %v1867 = add i32 %v957, %v1857
  %v1868 = add i32 %v1867, %v1470
  %v1869 = add i32 %v1868, %v1866
  %v1870 = lshr i32 %v1848, 6
  %v1871 = shl i32 %v1848, 26
  %v1872 = or i32 %v1870, %v1871
  %v1873 = lshr i32 %v1848, 11
  %v1874 = shl i32 %v1848, 21
  %v1875 = or i32 %v1873, %v1874
  %v1876 = lshr i32 %v1848, 25
  %v1877 = shl i32 %v1848, 7
  %v1878 = or i32 %v1876, %v1877
  %v1879 = xor i32 %v1872, %v1875
  %v1880 = xor i32 %v1879, %v1878
  %v1881 = xor i32 %v1791, %v1734
  %v1882 = and i32 %v1848, %v1881
  %v1883 = xor i32 %v1734, %v1882
  %v1884 = add i32 %v1677, %v1880
  %v1885 = add i32 %v1884, %v1883
  %v1886 = add i32 %v1885, 773529912
  %v1887 = add i32 %v1886, %v1869
  %v1888 = lshr i32 %v1847, 2
  %v1889 = shl i32 %v1847, 30
  %v1890 = or i32 %v1888, %v1889
  %v1891 = lshr i32 %v1847, 13
  %v1892 = shl i32 %v1847, 19
  %v1893 = or i32 %v1891, %v1892
  %v1894 = lshr i32 %v1847, 22
  %v1895 = shl i32 %v1847, 10
  %v1896 = or i32 %v1894, %v1895
  %v1897 = xor i32 %v1890, %v1893
  %v1898 = xor i32 %v1897, %v1896
  %v1899 = and i32 %v1847, %v1790
  %v1900 = xor i32 %v1847, %v1790
  %v1901 = and i32 %v1733, %v1900
  %v1902 = xor i32 %v1899, %v1901
  %v1903 = add i32 %v1898, %v1902
  %v1904 = add i32 %v1887, %v1903
  %v1905 = add i32 %v1676, %v1887
  %v1906 = lshr i32 %v1071, 7
  %v1907 = shl i32 %v1071, 25
  %v1908 = or i32 %v1906, %v1907
  %v1909 = lshr i32 %v1071, 18
  %v1910 = shl i32 %v1071, 14
  %v1911 = or i32 %v1909, %v1910
  %v1912 = lshr i32 %v1071, 3
  %v1913 = xor i32 %v1908, %v1911
  %v1914 = xor i32 %v1913, %v1912
  %v1915 = lshr i32 %v1812, 17
  %v1916 = shl i32 %v1812, 15
  %v1917 = or i32 %v1915, %v1916
  %v1918 = lshr i32 %v1812, 19
  %v1919 = shl i32 %v1812, 13
  %v1920 = or i32 %v1918, %v1919
  %v1921 = lshr i32 %v1812, 10
  %v1922 = xor i32 %v1917, %v1920
  %v1923 = xor i32 %v1922, %v1921
  %v1924 = add i32 %v1014, %v1914
  %v1925 = add i32 %v1924, %v1527
  %v1926 = add i32 %v1925, %v1923
  %v1927 = lshr i32 %v1905, 6
  %v1928 = shl i32 %v1905, 26
  %v1929 = or i32 %v1927, %v1928
  %v1930 = lshr i32 %v1905, 11
  %v1931 = shl i32 %v1905, 21
  %v1932 = or i32 %v1930, %v1931
  %v1933 = lshr i32 %v1905, 25
  %v1934 = shl i32 %v1905, 7
  %v1935 = or i32 %v1933, %v1934
  %v1936 = xor i32 %v1929, %v1932
  %v1937 = xor i32 %v1936, %v1935
  %v1938 = xor i32 %v1848, %v1791
  %v1939 = and i32 %v1905, %v1938
  %v1940 = xor i32 %v1791, %v1939
  %v1941 = add i32 %v1734, %v1937
  %v1942 = add i32 %v1941, %v1940
  %v1943 = add i32 %v1942, 1294757372
  %v1944 = add i32 %v1943, %v1926
  %v1945 = lshr i32 %v1904, 2
  %v1946 = shl i32 %v1904, 30
  %v1947 = or i32 %v1945, %v1946
  %v1948 = lshr i32 %v1904, 13
  %v1949 = shl i32 %v1904, 19
  %v1950 = or i32 %v1948, %v1949
  %v1951 = lshr i32 %v1904, 22
  %v1952 = shl i32 %v1904, 10
  %v1953 = or i32 %v1951, %v1952
  %v1954 = xor i32 %v1947, %v1950
  %v1955 = xor i32 %v1954, %v1953
  %v1956 = and i32 %v1904, %v1847
  %v1957 = xor i32 %v1904, %v1847
  %v1958 = and i32 %v1790, %v1957
  %v1959 = xor i32 %v1956, %v1958
  %v1960 = add i32 %v1955, %v1959
  %v1961 = add i32 %v1944, %v1960
  %v1962 = add i32 %v1733, %v1944
  %v1963 = lshr i32 %v1128, 7
  %v1964 = shl i32 %v1128, 25
  %v1965 = or i32 %v1963, %v1964
  %v1966 = lshr i32 %v1128, 18
  %v1967 = shl i32 %v1128, 14
  %v1968 = or i32 %v1966, %v1967
  %v1969 = lshr i32 %v1128, 3
  %v1970 = xor i32 %v1965, %v1968
  %v1971 = xor i32 %v1970, %v1969
  %v1972 = lshr i32 %v1869, 17
  %v1973 = shl i32 %v1869, 15
  %v1974 = or i32 %v1972, %v1973
  %v1975 = lshr i32 %v1869, 19
  %v1976 = shl i32 %v1869, 13
  %v1977 = or i32 %v1975, %v1976
  %v1978 = lshr i32 %v1869, 10
  %v1979 = xor i32 %v1974, %v1977
  %v1980 = xor i32 %v1979, %v1978
  %v1981 = add i32 %v1071, %v1971
  %v1982 = add i32 %v1981, %v1584
  %v1983 = add i32 %v1982, %v1980
  %v1984 = lshr i32 %v1962, 6
  %v1985 = shl i32 %v1962, 26
  %v1986 = or i32 %v1984, %v1985
  %v1987 = lshr i32 %v1962, 11
  %v1988 = shl i32 %v1962, 21
  %v1989 = or i32 %v1987, %v1988
  %v1990 = lshr i32 %v1962, 25
  %v1991 = shl i32 %v1962, 7
  %v1992 = or i32 %v1990, %v1991
  %v1993 = xor i32 %v1986, %v1989
  %v1994 = xor i32 %v1993, %v1992
  %v1995 = xor i32 %v1905, %v1848
  %v1996 = and i32 %v1962, %v1995
  %v1997 = xor i32 %v1848, %v1996
  %v1998 = add i32 %v1791, %v1994
  %v1999 = add i32 %v1998, %v1997
  %v2000 = add i32 %v1999, 1396182291
  %v2001 = add i32 %v2000, %v1983
  %v2002 = lshr i32 %v1961, 2
  %v2003 = shl i32 %v1961, 30
  %v2004 = or i32 %v2002, %v2003
  %v2005 = lshr i32 %v1961, 13
  %v2006 = shl i32 %v1961, 19
  %v2007 = or i32 %v2005, %v2006
  %v2008 = lshr i32 %v1961, 22
  %v2009 = shl i32 %v1961, 10
  %v2010 = or i32 %v2008, %v2009
  %v2011 = xor i32 %v2004, %v2007
  %v2012 = xor i32 %v2011, %v2010
  %v2013 = and i32 %v1961, %v1904
  %v2014 = xor i32 %v1961, %v1904
  %v2015 = and i32 %v1847, %v2014
  %v2016 = xor i32 %v2013, %v2015
  %v2017 = add i32 %v2012, %v2016
  %v2018 = add i32 %v2001, %v2017
  %v2019 = add i32 %v1790, %v2001
  %v2020 = lshr i32 %v1185, 7
  %v2021 = shl i32 %v1185, 25
  %v2022 = or i32 %v2020, %v2021
  %v2023 = lshr i32 %v1185, 18
  %v2024 = shl i32 %v1185, 14
  %v2025 = or i32 %v2023, %v2024
  %v2026 = lshr i32 %v1185, 3
  %v2027 = xor i32 %v2022, %v2025
  %v2028 = xor i32 %v2027, %v2026
  %v2029 = lshr i32 %v1926, 17
  %v2030 = shl i32 %v1926, 15
  %v2031 = or i32 %v2029, %v2030
  %v2032 = lshr i32 %v1926, 19
  %v2033 = shl i32 %v1926, 13
  %v2034 = or i32 %v2032, %v2033
  %v2035 = lshr i32 %v1926, 10
  %v2036 = xor i32 %v2031, %v2034
  %v2037 = xor i32 %v2036, %v2035
  %v2038 = add i32 %v1128, %v2028
  %v2039 = add i32 %v2038, %v1641
  %v2040 = add i32 %v2039, %v2037
  %v2041 = lshr i32 %v2019, 6
  %v2042 = shl i32 %v2019, 26
  %v2043 = or i32 %v2041, %v2042
  %v2044 = lshr i32 %v2019, 11
  %v2045 = shl i32 %v2019, 21
  %v2046 = or i32 %v2044, %v2045
  %v2047 = lshr i32 %v2019, 25
  %v2048 = shl i32 %v2019, 7
  %v2049 = or i32 %v2047, %v2048
  %v2050 = xor i32 %v2043, %v2046
  %v2051 = xor i32 %v2050, %v2049
  %v2052 = xor i32 %v1962, %v1905
  %v2053 = and i32 %v2019, %v2052
  %v2054 = xor i32 %v1905, %v2053
  %v2055 = add i32 %v1848, %v2051
  %v2056 = add i32 %v2055, %v2054
  %v2057 = add i32 %v2056, 1695183700
  %v2058 = add i32 %v2057, %v2040
  %v2059 = lshr i32 %v2018, 2
  %v2060 = shl i32 %v2018, 30
  %v2061 = or i32 %v2059, %v2060
  %v2062 = lshr i32 %v2018, 13
  %v2063 = shl i32 %v2018, 19
  %v2064 = or i32 %v2062, %v2063
  %v2065 = lshr i32 %v2018, 22
  %v2066 = shl i32 %v2018, 10
  %v2067 = or i32 %v2065, %v2066
  %v2068 = xor i32 %v2061, %v2064
  %v2069 = xor i32 %v2068, %v2067
  %v2070 = and i32 %v2018, %v1961
  %v2071 = xor i32 %v2018, %v1961
  %v2072 = and i32 %v1904, %v2071
  %v2073 = xor i32 %v2070, %v2072
  %v2074 = add i32 %v2069, %v2073
  %v2075 = add i32 %v2058, %v2074
  %v2076 = add i32 %v1847, %v2058
  %v2077 = lshr i32 %v1242, 7
  %v2078 = shl i32 %v1242, 25
  %v2079 = or i32 %v2077, %v2078
  %v2080 = lshr i32 %v1242, 18
  %v2081 = shl i32 %v1242, 14
  %v2082 = or i32 %v2080, %v2081
  %v2083 = lshr i32 %v1242, 3
  %v2084 = xor i32 %v2079, %v2082
  %v2085 = xor i32 %v2084, %v2083
  %v2086 = lshr i32 %v1983, 17
  %v2087 = shl i32 %v1983, 15
  %v2088 = or i32 %v2086, %v2087
  %v2089 = lshr i32 %v1983, 19
  %v2090 = shl i32 %v1983, 13
  %v2091 = or i32 %v2089, %v2090
  %v2092 = lshr i32 %v1983, 10
  %v2093 = xor i32 %v2088, %v2091
  %v2094 = xor i32 %v2093, %v2092
  %v2095 = add i32 %v1185, %v2085
  %v2096 = add i32 %v2095, %v1698
  %v2097 = add i32 %v2096, %v2094
  %v2098 = lshr i32 %v2076, 6
  %v2099 = shl i32 %v2076, 26
  %v2100 = or i32 %v2098, %v2099
  %v2101 = lshr i32 %v2076, 11
  %v2102 = shl i32 %v2076, 21
  %v2103 = or i32 %v2101, %v2102
  %v2104 = lshr i32 %v2076, 25
  %v2105 = shl i32 %v2076, 7
  %v2106 = or i32 %v2104, %v2105
  %v2107 = xor i32 %v2100, %v2103
  %v2108 = xor i32 %v2107, %v2106
  %v2109 = xor i32 %v2019, %v1962
  %v2110 = and i32 %v2076, %v2109
  %v2111 = xor i32 %v1962, %v2110
  %v2112 = add i32 %v1905, %v2108
  %v2113 = add i32 %v2112, %v2111
  %v2114 = add i32 %v2113, 1986661051
  %v2115 = add i32 %v2114, %v2097
  %v2116 = lshr i32 %v2075, 2
  %v2117 = shl i32 %v2075, 30
  %v2118 = or i32 %v2116, %v2117
  %v2119 = lshr i32 %v2075, 13
  %v2120 = shl i32 %v2075, 19
  %v2121 = or i32 %v2119, %v2120
  %v2122 = lshr i32 %v2075, 22
  %v2123 = shl i32 %v2075, 10
  %v2124 = or i32 %v2122, %v2123
  %v2125 = xor i32 %v2118, %v2121
  %v2126 = xor i32 %v2125, %v2124
  %v2127 = and i32 %v2075, %v2018
  %v2128 = xor i32 %v2075, %v2018
  %v2129 = and i32 %v1961, %v2128
  %v2130 = xor i32 %v2127, %v2129
  %v2131 = add i32 %v2126, %v2130
  %v2132 = add i32 %v2115, %v2131
  %v2133 = add i32 %v1904, %v2115
  %v2134 = lshr i32 %v1299, 7
  %v2135 = shl i32 %v1299, 25
  %v2136 = or i32 %v2134, %v2135
  %v2137 = lshr i32 %v1299, 18
  %v2138 = shl i32 %v1299, 14
  %v2139 = or i32 %v2137, %v2138
  %v2140 = lshr i32 %v1299, 3
  %v2141 = xor i32 %v2136, %v2139
  %v2142 = xor i32 %v2141, %v2140
  %v2143 = lshr i32 %v2040, 17
  %v2144 = shl i32 %v2040, 15
  %v2145 = or i32 %v2143, %v2144
  %v2146 = lshr i32 %v2040, 19
  %v2147 = shl i32 %v2040, 13
  %v2148 = or i32 %v2146, %v2147
  %v2149 = lshr i32 %v2040, 10
  %v2150 = xor i32 %v2145, %v2148
  %v2151 = xor i32 %v2150, %v2149
  %v2152 = add i32 %v1242, %v2142
  %v2153 = add i32 %v2152, %v1755
  %v2154 = add i32 %v2153, %v2151
  %v2155 = lshr i32 %v2133, 6
  %v2156 = shl i32 %v2133, 26
  %v2157 = or i32 %v2155, %v2156
  %v2158 = lshr i32 %v2133, 11
  %v2159 = shl i32 %v2133, 21
  %v2160 = or i32 %v2158, %v2159
  %v2161 = lshr i32 %v2133, 25
  %v2162 = shl i32 %v2133, 7
  %v2163 = or i32 %v2161, %v2162
  %v2164 = xor i32 %v2157, %v2160
  %v2165 = xor i32 %v2164, %v2163
  %v2166 = xor i32 %v2076, %v2019
  %v2167 = and i32 %v2133, %v2166
  %v2168 = xor i32 %v2019, %v2167
  %v2169 = add i32 %v1962, %v2165
  %v2170 = add i32 %v2169, %v2168
  %v2171 = add i32 %v2170, 2177026350
  %v2172 = add i32 %v2171, %v2154
  %v2173 = lshr i32 %v2132, 2
  %v2174 = shl i32 %v2132, 30
  %v2175 = or i32 %v2173, %v2174
  %v2176 = lshr i32 %v2132, 13
  %v2177 = shl i32 %v2132, 19
  %v2178 = or i32 %v2176, %v2177
  %v2179 = lshr i32 %v2132, 22
  %v2180 = shl i32 %v2132, 10
  %v2181 = or i32 %v2179, %v2180
  %v2182 = xor i32 %v2175, %v2178
  %v2183 = xor i32 %v2182, %v2181
  %v2184 = and i32 %v2132, %v2075
  %v2185 = xor i32 %v2132, %v2075
  %v2186 = and i32 %v2018, %v2185
  %v2187 = xor i32 %v2184, %v2186
  %v2188 = add i32 %v2183, %v2187
  %v2189 = add i32 %v2172, %v2188
  %v2190 = add i32 %v1961, %v2172
  %v2191 = lshr i32 %v1356, 7
  %v2192 = shl i32 %v1356, 25
  %v2193 = or i32 %v2191, %v2192
  %v2194 = lshr i32 %v1356, 18
  %v2195 = shl i32 %v1356, 14
  %v2196 = or i32 %v2194, %v2195
  %v2197 = lshr i32 %v1356, 3
  %v2198 = xor i32 %v2193, %v2196
  %v2199 = xor i32 %v2198, %v2197
  %v2200 = lshr i32 %v2097, 17
  %v2201 = shl i32 %v2097, 15
  %v2202 = or i32 %v2200, %v2201
  %v2203 = lshr i32 %v2097, 19
  %v2204 = shl i32 %v2097, 13
  %v2205 = or i32 %v2203, %v2204
  %v2206 = lshr i32 %v2097, 10
  %v2207 = xor i32 %v2202, %v2205
  %v2208 = xor i32 %v2207, %v2206
  %v2209 = add i32 %v1299, %v2199
  %v2210 = add i32 %v2209, %v1812
  %v2211 = add i32 %v2210, %v2208
  %v2212 = lshr i32 %v2190, 6
  %v2213 = shl i32 %v2190, 26
  %v2214 = or i32 %v2212, %v2213
  %v2215 = lshr i32 %v2190, 11
  %v2216 = shl i32 %v2190, 21
  %v2217 = or i32 %v2215, %v2216
  %v2218 = lshr i32 %v2190, 25
  %v2219 = shl i32 %v2190, 7
  %v2220 = or i32 %v2218, %v2219
  %v2221 = xor i32 %v2214, %v2217
  %v2222 = xor i32 %v2221, %v2220
  %v2223 = xor i32 %v2133, %v2076
  %v2224 = and i32 %v2190, %v2223
  %v2225 = xor i32 %v2076, %v2224
  %v2226 = add i32 %v2019, %v2222
  %v2227 = add i32 %v2226, %v2225
  %v2228 = add i32 %v2227, 2456956037
  %v2229 = add i32 %v2228, %v2211
  %v2230 = lshr i32 %v2189, 2
  %v2231 = shl i32 %v2189, 30
  %v2232 = or i32 %v2230, %v2231
  %v2233 = lshr i32 %v2189, 13
  %v2234 = shl i32 %v2189, 19
  %v2235 = or i32 %v2233, %v2234
  %v2236 = lshr i32 %v2189, 22
  %v2237 = shl i32 %v2189, 10
  %v2238 = or i32 %v2236, %v2237
  %v2239 = xor i32 %v2232, %v2235
  %v2240 = xor i32 %v2239, %v2238
  %v2241 = and i32 %v2189, %v2132
  %v2242 = xor i32 %v2189, %v2132
  %v2243 = and i32 %v2075, %v2242
  %v2244 = xor i32 %v2241, %v2243
  %v2245 = add i32 %v2240, %v2244
  %v2246 = add i32 %v2229, %v2245
  %v2247 = add i32 %v2018, %v2229
  %v2248 = lshr i32 %v1413, 7
  %v2249 = shl i32 %v1413, 25
  %v2250 = or i32 %v2248, %v2249
  %v2251 = lshr i32 %v1413, 18
  %v2252 = shl i32 %v1413, 14
  %v2253 = or i32 %v2251, %v2252
  %v2254 = lshr i32 %v1413, 3
  %v2255 = xor i32 %v2250, %v2253
  %v2256 = xor i32 %v2255, %v2254
  %v2257 = lshr i32 %v2154, 17
  %v2258 = shl i32 %v2154, 15
  %v2259 = or i32 %v2257, %v2258
  %v2260 = lshr i32 %v2154, 19
  %v2261 = shl i32 %v2154, 13
  %v2262 = or i32 %v2260, %v2261
  %v2263 = lshr i32 %v2154, 10
  %v2264 = xor i32 %v2259, %v2262
  %v2265 = xor i32 %v2264, %v2263
  %v2266 = add i32 %v1356, %v2256
  %v2267 = add i32 %v2266, %v1869
  %v2268 = add i32 %v2267, %v2265
  %v2269 = lshr i32 %v2247, 6
  %v2270 = shl i32 %v2247, 26
  %v2271 = or i32 %v2269, %v2270
  %v2272 = lshr i32 %v2247, 11
  %v2273 = shl i32 %v2247, 21
  %v2274 = or i32 %v2272, %v2273
  %v2275 = lshr i32 %v2247, 25
  %v2276 = shl i32 %v2247, 7
  %v2277 = or i32 %v2275, %v2276
  %v2278 = xor i32 %v2271, %v2274
  %v2279 = xor i32 %v2278, %v2277
  %v2280 = xor i32 %v2190, %v2133
  %v2281 = and i32 %v2247, %v2280
  %v2282 = xor i32 %v2133, %v2281
  %v2283 = add i32 %v2076, %v2279
  %v2284 = add i32 %v2283, %v2282
  %v2285 = add i32 %v2284, 2730485921
  %v2286 = add i32 %v2285, %v2268
  %v2287 = lshr i32 %v2246, 2
  %v2288 = shl i32 %v2246, 30
  %v2289 = or i32 %v2287, %v2288
  %v2290 = lshr i32 %v2246, 13
  %v2291 = shl i32 %v2246, 19
  %v2292 = or i32 %v2290, %v2291
  %v2293 = lshr i32 %v2246, 22
  %v2294 = shl i32 %v2246, 10
  %v2295 = or i32 %v2293, %v2294
  %v2296 = xor i32 %v2289, %v2292
  %v2297 = xor i32 %v2296, %v2295
  %v2298 = and i32 %v2246, %v2189
  %v2299 = xor i32 %v2246, %v2189
  %v2300 = and i32 %v2132, %v2299
  %v2301 = xor i32 %v2298, %v2300
  %v2302 = add i32 %v2297, %v2301
  %v2303 = add i32 %v2286, %v2302
  %v2304 = add i32 %v2075, %v2286
  %v2305 = lshr i32 %v1470, 7
  %v2306 = shl i32 %v1470, 25
  %v2307 = or i32 %v2305, %v2306
  %v2308 = lshr i32 %v1470, 18
  %v2309 = shl i32 %v1470, 14
  %v2310 = or i32 %v2308, %v2309
  %v2311 = lshr i32 %v1470, 3
  %v2312 = xor i32 %v2307, %v2310
  %v2313 = xor i32 %v2312, %v2311
  %v2314 = lshr i32 %v2211, 17
  %v2315 = shl i32 %v2211, 15
  %v2316 = or i32 %v2314, %v2315
  %v2317 = lshr i32 %v2211, 19
  %v2318 = shl i32 %v2211, 13
  %v2319 = or i32 %v2317, %v2318
  %v2320 = lshr i32 %v2211, 10
  %v2321 = xor i32 %v2316, %v2319
  %v2322 = xor i32 %v2321, %v2320
  %v2323 = add i32 %v1413, %v2313
  %v2324 = add i32 %v2323, %v1926
  %v2325 = add i32 %v2324, %v2322
  %v2326 = lshr i32 %v2304, 6
  %v2327 = shl i32 %v2304, 26
  %v2328 = or i32 %v2326, %v2327
  %v2329 = lshr i32 %v2304, 11
  %v2330 = shl i32 %v2304, 21
  %v2331 = or i32 %v2329, %v2330
  %v2332 = lshr i32 %v2304, 25
  %v2333 = shl i32 %v2304, 7
  %v2334 = or i32 %v2332, %v2333
  %v2335 = xor i32 %v2328, %v2331
  %v2336 = xor i32 %v2335, %v2334
  %v2337 = xor i32 %v2247, %v2190
  %v2338 = and i32 %v2304, %v2337
  %v2339 = xor i32 %v2190, %v2338
  %v2340 = add i32 %v2133, %v2336
  %v2341 = add i32 %v2340, %v2339
  %v2342 = add i32 %v2341, 2820302411
  %v2343 = add i32 %v2342, %v2325
  %v2344 = lshr i32 %v2303, 2
  %v2345 = shl i32 %v2303, 30
  %v2346 = or i32 %v2344, %v2345
  %v2347 = lshr i32 %v2303, 13
  %v2348 = shl i32 %v2303, 19
  %v2349 = or i32 %v2347, %v2348
  %v2350 = lshr i32 %v2303, 22
  %v2351 = shl i32 %v2303, 10
  %v2352 = or i32 %v2350, %v2351
  %v2353 = xor i32 %v2346, %v2349
  %v2354 = xor i32 %v2353, %v2352
  %v2355 = and i32 %v2303, %v2246
  %v2356 = xor i32 %v2303, %v2246
  %v2357 = and i32 %v2189, %v2356
  %v2358 = xor i32 %v2355, %v2357
  %v2359 = add i32 %v2354, %v2358
  %v2360 = add i32 %v2343, %v2359
  %v2361 = add i32 %v2132, %v2343
  %v2362 = lshr i32 %v1527, 7
  %v2363 = shl i32 %v1527, 25
  %v2364 = or i32 %v2362, %v2363
  %v2365 = lshr i32 %v1527, 18
  %v2366 = shl i32 %v1527, 14
  %v2367 = or i32 %v2365, %v2366
  %v2368 = lshr i32 %v1527, 3
  %v2369 = xor i32 %v2364, %v2367
  %v2370 = xor i32 %v2369, %v2368
  %v2371 = lshr i32 %v2268, 17
  %v2372 = shl i32 %v2268, 15
  %v2373 = or i32 %v2371, %v2372
  %v2374 = lshr i32 %v2268, 19
  %v2375 = shl i32 %v2268, 13
  %v2376 = or i32 %v2374, %v2375
  %v2377 = lshr i32 %v2268, 10
  %v2378 = xor i32 %v2373, %v2376
  %v2379 = xor i32 %v2378, %v2377
  %v2380 = add i32 %v1470, %v2370
  %v2381 = add i32 %v2380, %v1983
  %v2382 = add i32 %v2381, %v2379
  %v2383 = lshr i32 %v2361, 6
  %v2384 = shl i32 %v2361, 26
  %v2385 = or i32 %v2383, %v2384
  %v2386 = lshr i32 %v2361, 11
  %v2387 = shl i32 %v2361, 21
  %v2388 = or i32 %v2386, %v2387
  %v2389 = lshr i32 %v2361, 25
  %v2390 = shl i32 %v2361, 7
  %v2391 = or i32 %v2389, %v2390
  %v2392 = xor i32 %v2385, %v2388
  %v2393 = xor i32 %v2392, %v2391
  %v2394 = xor i32 %v2304, %v2247
  %v2395 = and i32 %v2361, %v2394
  %v2396 = xor i32 %v2247, %v2395
  %v2397 = add i32 %v2190, %v2393
  %v2398 = add i32 %v2397, %v2396
  %v2399 = add i32 %v2398, 3259730800
  %v2400 = add i32 %v2399, %v2382
  %v2401 = lshr i32 %v2360, 2
  %v2402 = shl i32 %v2360, 30
  %v2403 = or i32 %v2401, %v2402
  %v2404 = lshr i32 %v2360, 13
  %v2405 = shl i32 %v2360, 19
  %v2406 = or i32 %v2404, %v2405
  %v2407 = lshr i32 %v2360, 22
  %v2408 = shl i32 %v2360, 10
  %v2409 = or i32 %v2407, %v2408
  %v2410 = xor i32 %v2403, %v2406
  %v2411 = xor i32 %v2410, %v2409
  %v2412 = and i32 %v2360, %v2303
  %v2413 = xor i32 %v2360, %v2303
  %v2414 = and i32 %v2246, %v2413
  %v2415 = xor i32 %v2412, %v2414
  %v2416 = add i32 %v2411, %v2415
  %v2417 = add i32 %v2400, %v2416
  %v2418 = add i32 %v2189, %v2400
  %v2419 = lshr i32 %v1584, 7
  %v2420 = shl i32 %v1584, 25
  %v2421 = or i32 %v2419, %v2420
  %v2422 = lshr i32 %v1584, 18
  %v2423 = shl i32 %v1584, 14
  %v2424 = or i32 %v2422, %v2423
  %v2425 = lshr i32 %v1584, 3
  %v2426 = xor i32 %v2421, %v2424
  %v2427 = xor i32 %v2426, %v2425
  %v2428 = lshr i32 %v2325, 17
  %v2429 = shl i32 %v2325, 15
  %v2430 = or i32 %v2428, %v2429
  %v2431 = lshr i32 %v2325, 19
  %v2432 = shl i32 %v2325, 13
  %v2433 = or i32 %v2431, %v2432
  %v2434 = lshr i32 %v2325, 10
  %v2435 = xor i32 %v2430, %v2433
  %v2436 = xor i32 %v2435, %v2434
  %v2437 = add i32 %v1527, %v2427
  %v2438 = add i32 %v2437, %v2040
  %v2439 = add i32 %v2438, %v2436
  %v2440 = lshr i32 %v2418, 6
  %v2441 = shl i32 %v2418, 26
  %v2442 = or i32 %v2440, %v2441
  %v2443 = lshr i32 %v2418, 11
  %v2444 = shl i32 %v2418, 21
  %v2445 = or i32 %v2443, %v2444
  %v2446 = lshr i32 %v2418, 25
  %v2447 = shl i32 %v2418, 7
  %v2448 = or i32 %v2446, %v2447
  %v2449 = xor i32 %v2442, %v2445
  %v2450 = xor i32 %v2449, %v2448
  %v2451 = xor i32 %v2361, %v2304
  %v2452 = and i32 %v2418, %v2451
  %v2453 = xor i32 %v2304, %v2452
  %v2454 = add i32 %v2247, %v2450
  %v2455 = add i32 %v2454, %v2453
  %v2456 = add i32 %v2455, 3345764771
  %v2457 = add i32 %v2456, %v2439
  %v2458 = lshr i32 %v2417, 2
  %v2459 = shl i32 %v2417, 30
  %v2460 = or i32 %v2458, %v2459
  %v2461 = lshr i32 %v2417, 13
  %v2462 = shl i32 %v2417, 19
  %v2463 = or i32 %v2461, %v2462
  %v2464 = lshr i32 %v2417, 22
  %v2465 = shl i32 %v2417, 10
  %v2466 = or i32 %v2464, %v2465
  %v2467 = xor i32 %v2460, %v2463
  %v2468 = xor i32 %v2467, %v2466
  %v2469 = and i32 %v2417, %v2360
  %v2470 = xor i32 %v2417, %v2360
  %v2471 = and i32 %v2303, %v2470
  %v2472 = xor i32 %v2469, %v2471
  %v2473 = add i32 %v2468, %v2472
  %v2474 = add i32 %v2457, %v2473
  %v2475 = add i32 %v2246, %v2457
  %v2476 = lshr i32 %v1641, 7
  %v2477 = shl i32 %v1641, 25
  %v2478 = or i32 %v2476, %v2477
  %v2479 = lshr i32 %v1641, 18
  %v2480 = shl i32 %v1641, 14
  %v2481 = or i32 %v2479, %v2480
  %v2482 = lshr i32 %v1641, 3
  %v2483 = xor i32 %v2478, %v2481
  %v2484 = xor i32 %v2483, %v2482
  %v2485 = lshr i32 %v2382, 17
  %v2486 = shl i32 %v2382, 15
  %v2487 = or i32 %v2485, %v2486
  %v2488 = lshr i32 %v2382, 19
  %v2489 = shl i32 %v2382, 13
  %v2490 = or i32 %v2488, %v2489
  %v2491 = lshr i32 %v2382, 10
  %v2492 = xor i32 %v2487, %v2490
  %v2493 = xor i32 %v2492, %v2491
  %v2494 = add i32 %v1584, %v2484
  %v2495 = add i32 %v2494, %v2097
  %v2496 = add i32 %v2495, %v2493
  %v2497 = lshr i32 %v2475, 6
  %v2498 = shl i32 %v2475, 26
  %v2499 = or i32 %v2497, %v2498
  %v2500 = lshr i32 %v2475, 11
  %v2501 = shl i32 %v2475, 21
  %v2502 = or i32 %v2500, %v2501
  %v2503 = lshr i32 %v2475, 25
  %v2504 = shl i32 %v2475, 7
  %v2505 = or i32 %v2503, %v2504
  %v2506 = xor i32 %v2499, %v2502
  %v2507 = xor i32 %v2506, %v2505
  %v2508 = xor i32 %v2418, %v2361
  %v2509 = and i32 %v2475, %v2508
  %v2510 = xor i32 %v2361, %v2509
  %v2511 = add i32 %v2304, %v2507
  %v2512 = add i32 %v2511, %v2510
  %v2513 = add i32 %v2512, 3516065817
  %v2514 = add i32 %v2513, %v2496
  %v2515 = lshr i32 %v2474, 2
  %v2516 = shl i32 %v2474, 30
  %v2517 = or i32 %v2515, %v2516
  %v2518 = lshr i32 %v2474, 13
  %v2519 = shl i32 %v2474, 19
  %v2520 = or i32 %v2518, %v2519
  %v2521 = lshr i32 %v2474, 22
  %v2522 = shl i32 %v2474, 10
  %v2523 = or i32 %v2521, %v2522
  %v2524 = xor i32 %v2517, %v2520
  %v2525 = xor i32 %v2524, %v2523
  %v2526 = and i32 %v2474, %v2417
  %v2527 = xor i32 %v2474, %v2417
  %v2528 = and i32 %v2360, %v2527
  %v2529 = xor i32 %v2526, %v2528
  %v2530 = add i32 %v2525, %v2529
  %v2531 = add i32 %v2514, %v2530
  %v2532 = add i32 %v2303, %v2514
  %v2533 = lshr i32 %v1698, 7
  %v2534 = shl i32 %v1698, 25
  %v2535 = or i32 %v2533, %v2534
  %v2536 = lshr i32 %v1698, 18
  %v2537 = shl i32 %v1698, 14
  %v2538 = or i32 %v2536, %v2537
  %v2539 = lshr i32 %v1698, 3
  %v2540 = xor i32 %v2535, %v2538
  %v2541 = xor i32 %v2540, %v2539
  %v2542 = lshr i32 %v2439, 17
  %v2543 = shl i32 %v2439, 15
  %v2544 = or i32 %v2542, %v2543
  %v2545 = lshr i32 %v2439, 19
  %v2546 = shl i32 %v2439, 13
  %v2547 = or i32 %v2545, %v2546
  %v2548 = lshr i32 %v2439, 10
  %v2549 = xor i32 %v2544, %v2547
  %v2550 = xor i32 %v2549, %v2548
  %v2551 = add i32 %v1641, %v2541
  %v2552 = add i32 %v2551, %v2154
  %v2553 = add i32 %v2552, %v2550
  %v2554 = lshr i32 %v2532, 6
  %v2555 = shl i32 %v2532, 26
  %v2556 = or i32 %v2554, %v2555
  %v2557 = lshr i32 %v2532, 11
  %v2558 = shl i32 %v2532, 21
  %v2559 = or i32 %v2557, %v2558
  %v2560 = lshr i32 %v2532, 25
  %v2561 = shl i32 %v2532, 7
  %v2562 = or i32 %v2560, %v2561
  %v2563 = xor i32 %v2556, %v2559
  %v2564 = xor i32 %v2563, %v2562
  %v2565 = xor i32 %v2475, %v2418
  %v2566 = and i32 %v2532, %v2565
  %v2567 = xor i32 %v2418, %v2566
  %v2568 = add i32 %v2361, %v2564
  %v2569 = add i32 %v2568, %v2567
  %v2570 = add i32 %v2569, 3600352804
  %v2571 = add i32 %v2570, %v2553
  %v2572 = lshr i32 %v2531, 2
  %v2573 = shl i32 %v2531, 30
  %v2574 = or i32 %v2572, %v2573
  %v2575 = lshr i32 %v2531, 13
  %v2576 = shl i32 %v2531, 19
  %v2577 = or i32 %v2575, %v2576
  %v2578 = lshr i32 %v2531, 22
  %v2579 = shl i32 %v2531, 10
  %v2580 = or i32 %v2578, %v2579
  %v2581 = xor i32 %v2574, %v2577
  %v2582 = xor i32 %v2581, %v2580
  %v2583 = and i32 %v2531, %v2474
  %v2584 = xor i32 %v2531, %v2474
  %v2585 = and i32 %v2417, %v2584
  %v2586 = xor i32 %v2583, %v2585
  %v2587 = add i32 %v2582, %v2586
  %v2588 = add i32 %v2571, %v2587
  %v2589 = add i32 %v2360, %v2571
  %v2590 = lshr i32 %v1755, 7
  %v2591 = shl i32 %v1755, 25
  %v2592 = or i32 %v2590, %v2591
  %v2593 = lshr i32 %v1755, 18
  %v2594 = shl i32 %v1755, 14
  %v2595 = or i32 %v2593, %v2594
  %v2596 = lshr i32 %v1755, 3
  %v2597 = xor i32 %v2592, %v2595
  %v2598 = xor i32 %v2597, %v2596
  %v2599 = lshr i32 %v2496, 17
  %v2600 = shl i32 %v2496, 15
  %v2601 = or i32 %v2599, %v2600
  %v2602 = lshr i32 %v2496, 19
  %v2603 = shl i32 %v2496, 13
  %v2604 = or i32 %v2602, %v2603
  %v2605 = lshr i32 %v2496, 10
  %v2606 = xor i32 %v2601, %v2604
  %v2607 = xor i32 %v2606, %v2605
  %v2608 = add i32 %v1698, %v2598
  %v2609 = add i32 %v2608, %v2211
  %v2610 = add i32 %v2609, %v2607
  %v2611 = lshr i32 %v2589, 6
  %v2612 = shl i32 %v2589, 26
  %v2613 = or i32 %v2611, %v2612
  %v2614 = lshr i32 %v2589, 11
  %v2615 = shl i32 %v2589, 21
  %v2616 = or i32 %v2614, %v2615
  %v2617 = lshr i32 %v2589, 25
  %v2618 = shl i32 %v2589, 7
  %v2619 = or i32 %v2617, %v2618
  %v2620 = xor i32 %v2613, %v2616
  %v2621 = xor i32 %v2620, %v2619
  %v2622 = xor i32 %v2532, %v2475
  %v2623 = and i32 %v2589, %v2622
  %v2624 = xor i32 %v2475, %v2623
  %v2625 = add i32 %v2418, %v2621
  %v2626 = add i32 %v2625, %v2624
  %v2627 = add i32 %v2626, 4094571909
  %v2628 = add i32 %v2627, %v2610
  %v2629 = lshr i32 %v2588, 2
  %v2630 = shl i32 %v2588, 30
  %v2631 = or i32 %v2629, %v2630
  %v2632 = lshr i32 %v2588, 13
  %v2633 = shl i32 %v2588, 19
  %v2634 = or i32 %v2632, %v2633
  %v2635 = lshr i32 %v2588, 22
  %v2636 = shl i32 %v2588, 10
  %v2637 = or i32 %v2635, %v2636
  %v2638 = xor i32 %v2631, %v2634
  %v2639 = xor i32 %v2638, %v2637
  %v2640 = and i32 %v2588, %v2531
  %v2641 = xor i32 %v2588, %v2531
  %v2642 = and i32 %v2474, %v2641
  %v2643 = xor i32 %v2640, %v2642
  %v2644 = add i32 %v2639, %v2643
  %v2645 = add i32 %v2628, %v2644
  %v2646 = add i32 %v2417, %v2628
  %v2647 = lshr i32 %v1812, 7
  %v2648 = shl i32 %v1812, 25
  %v2649 = or i32 %v2647, %v2648
  %v2650 = lshr i32 %v1812, 18
  %v2651 = shl i32 %v1812, 14
  %v2652 = or i32 %v2650, %v2651
  %v2653 = lshr i32 %v1812, 3
  %v2654 = xor i32 %v2649, %v2652
  %v2655 = xor i32 %v2654, %v2653
  %v2656 = lshr i32 %v2553, 17
  %v2657 = shl i32 %v2553, 15
  %v2658 = or i32 %v2656, %v2657
  %v2659 = lshr i32 %v2553, 19
  %v2660 = shl i32 %v2553, 13
  %v2661 = or i32 %v2659, %v2660
  %v2662 = lshr i32 %v2553, 10
  %v2663 = xor i32 %v2658, %v2661
  %v2664 = xor i32 %v2663, %v2662
  %v2665 = add i32 %v1755, %v2655
  %v2666 = add i32 %v2665, %v2268
  %v2667 = add i32 %v2666, %v2664
  %v2668 = lshr i32 %v2646, 6
  %v2669 = shl i32 %v2646, 26
  %v2670 = or i32 %v2668, %v2669
  %v2671 = lshr i32 %v2646, 11
  %v2672 = shl i32 %v2646, 21
  %v2673 = or i32 %v2671, %v2672
  %v2674 = lshr i32 %v2646, 25
  %v2675 = shl i32 %v2646, 7
  %v2676 = or i32 %v2674, %v2675
  %v2677 = xor i32 %v2670, %v2673
  %v2678 = xor i32 %v2677, %v2676
  %v2679 = xor i32 %v2589, %v2532
  %v2680 = and i32 %v2646, %v2679
  %v2681 = xor i32 %v2532, %v2680
  %v2682 = add i32 %v2475, %v2678
  %v2683 = add i32 %v2682, %v2681
  %v2684 = add i32 %v2683, 275423344
  %v2685 = add i32 %v2684, %v2667
  %v2686 = lshr i32 %v2645, 2
  %v2687 = shl i32 %v2645, 30
  %v2688 = or i32 %v2686, %v2687
  %v2689 = lshr i32 %v2645, 13
  %v2690 = shl i32 %v2645, 19
  %v2691 = or i32 %v2689, %v2690
  %v2692 = lshr i32 %v2645, 22
  %v2693 = shl i32 %v2645, 10
  %v2694 = or i32 %v2692, %v2693
  %v2695 = xor i32 %v2688, %v2691
  %v2696 = xor i32 %v2695, %v2694
  %v2697 = and i32 %v2645, %v2588
  %v2698 = xor i32 %v2645, %v2588
  %v2699 = and i32 %v2531, %v2698
  %v2700 = xor i32 %v2697, %v2699
  %v2701 = add i32 %v2696, %v2700
  %v2702 = add i32 %v2685, %v2701
  %v2703 = add i32 %v2474, %v2685
  %v2704 = lshr i32 %v1869, 7
  %v2705 = shl i32 %v1869, 25
  %v2706 = or i32 %v2704, %v2705
  %v2707 = lshr i32 %v1869, 18
  %v2708 = shl i32 %v1869, 14
  %v2709 = or i32 %v2707, %v2708
  %v2710 = lshr i32 %v1869, 3
  %v2711 = xor i32 %v2706, %v2709
  %v2712 = xor i32 %v2711, %v2710
  %v2713 = lshr i32 %v2610, 17
  %v2714 = shl i32 %v2610, 15
  %v2715 = or i32 %v2713, %v2714
  %v2716 = lshr i32 %v2610, 19
  %v2717 = shl i32 %v2610, 13
  %v2718 = or i32 %v2716, %v2717
  %v2719 = lshr i32 %v2610, 10
  %v2720 = xor i32 %v2715, %v2718
  %v2721 = xor i32 %v2720, %v2719
  %v2722 = add i32 %v1812, %v2712
  %v2723 = add i32 %v2722, %v2325
  %v2724 = add i32 %v2723, %v2721
  %v2725 = lshr i32 %v2703, 6
  %v2726 = shl i32 %v2703, 26
  %v2727 = or i32 %v2725, %v2726
  %v2728 = lshr i32 %v2703, 11
  %v2729 = shl i32 %v2703, 21
  %v2730 = or i32 %v2728, %v2729
  %v2731 = lshr i32 %v2703, 25
  %v2732 = shl i32 %v2703, 7
  %v2733 = or i32 %v2731, %v2732
  %v2734 = xor i32 %v2727, %v2730
  %v2735 = xor i32 %v2734, %v2733
  %v2736 = xor i32 %v2646, %v2589
  %v2737 = and i32 %v2703, %v2736
  %v2738 = xor i32 %v2589, %v2737
  %v2739 = add i32 %v2532, %v2735
  %v2740 = add i32 %v2739, %v2738
  %v2741 = add i32 %v2740, 430227734
  %v2742 = add i32 %v2741, %v2724
  %v2743 = lshr i32 %v2702, 2
  %v2744 = shl i32 %v2702, 30
  %v2745 = or i32 %v2743, %v2744
  %v2746 = lshr i32 %v2702, 13
  %v2747 = shl i32 %v2702, 19
  %v2748 = or i32 %v2746, %v2747
  %v2749 = lshr i32 %v2702, 22
  %v2750 = shl i32 %v2702, 10
  %v2751 = or i32 %v2749, %v2750
  %v2752 = xor i32 %v2745, %v2748
  %v2753 = xor i32 %v2752, %v2751
  %v2754 = and i32 %v2702, %v2645
  %v2755 = xor i32 %v2702, %v2645
  %v2756 = and i32 %v2588, %v2755
  %v2757 = xor i32 %v2754, %v2756
  %v2758 = add i32 %v2753, %v2757
  %v2759 = add i32 %v2742, %v2758
  %v2760 = add i32 %v2531, %v2742
  %v2761 = lshr i32 %v1926, 7
  %v2762 = shl i32 %v1926, 25
  %v2763 = or i32 %v2761, %v2762
  %v2764 = lshr i32 %v1926, 18
  %v2765 = shl i32 %v1926, 14
  %v2766 = or i32 %v2764, %v2765
  %v2767 = lshr i32 %v1926, 3
  %v2768 = xor i32 %v2763, %v2766
  %v2769 = xor i32 %v2768, %v2767
  %v2770 = lshr i32 %v2667, 17
  %v2771 = shl i32 %v2667, 15
  %v2772 = or i32 %v2770, %v2771
  %v2773 = lshr i32 %v2667, 19
  %v2774 = shl i32 %v2667, 13
  %v2775 = or i32 %v2773, %v2774
  %v2776 = lshr i32 %v2667, 10
  %v2777 = xor i32 %v2772, %v2775
  %v2778 = xor i32 %v2777, %v2776
  %v2779 = add i32 %v1869, %v2769
  %v2780 = add i32 %v2779, %v2382
  %v2781 = add i32 %v2780, %v2778
  %v2782 = lshr i32 %v2760, 6
  %v2783 = shl i32 %v2760, 26
  %v2784 = or i32 %v2782, %v2783
  %v2785 = lshr i32 %v2760, 11
  %v2786 = shl i32 %v2760, 21
  %v2787 = or i32 %v2785, %v2786
  %v2788 = lshr i32 %v2760, 25
  %v2789 = shl i32 %v2760, 7
  %v2790 = or i32 %v2788, %v2789
  %v2791 = xor i32 %v2784, %v2787
  %v2792 = xor i32 %v2791, %v2790
  %v2793 = xor i32 %v2703, %v2646
  %v2794 = and i32 %v2760, %v2793
  %v2795 = xor i32 %v2646, %v2794
  %v2796 = add i32 %v2589, %v2792
  %v2797 = add i32 %v2796, %v2795
  %v2798 = add i32 %v2797, 506948616
  %v2799 = add i32 %v2798, %v2781
  %v2800 = lshr i32 %v2759, 2
  %v2801 = shl i32 %v2759, 30
  %v2802 = or i32 %v2800, %v2801
  %v2803 = lshr i32 %v2759, 13
  %v2804 = shl i32 %v2759, 19
  %v2805 = or i32 %v2803, %v2804
  %v2806 = lshr i32 %v2759, 22
  %v2807 = shl i32 %v2759, 10
  %v2808 = or i32 %v2806, %v2807
  %v2809 = xor i32 %v2802, %v2805
  %v2810 = xor i32 %v2809, %v2808
  %v2811 = and i32 %v2759, %v2702
  %v2812 = xor i32 %v2759, %v2702
  %v2813 = and i32 %v2645, %v2812
  %v2814 = xor i32 %v2811, %v2813
  %v2815 = add i32 %v2810, %v2814
  %v2816 = add i32 %v2799, %v2815
  %v2817 = add i32 %v2588, %v2799
  %v2818 = lshr i32 %v1983, 7
  %v2819 = shl i32 %v1983, 25
  %v2820 = or i32 %v2818, %v2819
  %v2821 = lshr i32 %v1983, 18
  %v2822 = shl i32 %v1983, 14
  %v2823 = or i32 %v2821, %v2822
  %v2824 = lshr i32 %v1983, 3
  %v2825 = xor i32 %v2820, %v2823
  %v2826 = xor i32 %v2825, %v2824
  %v2827 = lshr i32 %v2724, 17
  %v2828 = shl i32 %v2724, 15
  %v2829 = or i32 %v2827, %v2828
  %v2830 = lshr i32 %v2724, 19
  %v2831 = shl i32 %v2724, 13
  %v2832 = or i32 %v2830, %v2831
  %v2833 = lshr i32 %v2724, 10
  %v2834 = xor i32 %v2829, %v2832
  %v2835 = xor i32 %v2834, %v2833
  %v2836 = add i32 %v1926, %v2826
  %v2837 = add i32 %v2836, %v2439
  %v2838 = add i32 %v2837, %v2835
  %v2839 = lshr i32 %v2817, 6
  %v2840 = shl i32 %v2817, 26
  %v2841 = or i32 %v2839, %v2840
  %v2842 = lshr i32 %v2817, 11
  %v2843 = shl i32 %v2817, 21
  %v2844 = or i32 %v2842, %v2843
  %v2845 = lshr i32 %v2817, 25
  %v2846 = shl i32 %v2817, 7
  %v2847 = or i32 %v2845, %v2846
  %v2848 = xor i32 %v2841, %v2844
  %v2849 = xor i32 %v2848, %v2847
  %v2850 = xor i32 %v2760, %v2703
  %v2851 = and i32 %v2817, %v2850
  %v2852 = xor i32 %v2703, %v2851
  %v2853 = add i32 %v2646, %v2849
  %v2854 = add i32 %v2853, %v2852
  %v2855 = add i32 %v2854, 659060556
  %v2856 = add i32 %v2855, %v2838
  %v2857 = lshr i32 %v2816, 2
  %v2858 = shl i32 %v2816, 30
  %v2859 = or i32 %v2857, %v2858
  %v2860 = lshr i32 %v2816, 13
  %v2861 = shl i32 %v2816, 19
  %v2862 = or i32 %v2860, %v2861
  %v2863 = lshr i32 %v2816, 22
  %v2864 = shl i32 %v2816, 10
  %v2865 = or i32 %v2863, %v2864
  %v2866 = xor i32 %v2859, %v2862
  %v2867 = xor i32 %v2866, %v2865
  %v2868 = and i32 %v2816, %v2759
  %v2869 = xor i32 %v2816, %v2759
  %v2870 = and i32 %v2702, %v2869
  %v2871 = xor i32 %v2868, %v2870
  %v2872 = add i32 %v2867, %v2871
  %v2873 = add i32 %v2856, %v2872
  %v2874 = add i32 %v2645, %v2856
  %v2875 = lshr i32 %v2040, 7
  %v2876 = shl i32 %v2040, 25
  %v2877 = or i32 %v2875, %v2876
  %v2878 = lshr i32 %v2040, 18
  %v2879 = shl i32 %v2040, 14
  %v2880 = or i32 %v2878, %v2879
  %v2881 = lshr i32 %v2040, 3
  %v2882 = xor i32 %v2877, %v2880
  %v2883 = xor i32 %v2882, %v2881
  %v2884 = lshr i32 %v2781, 17
  %v2885 = shl i32 %v2781, 15
  %v2886 = or i32 %v2884, %v2885
  %v2887 = lshr i32 %v2781, 19
  %v2888 = shl i32 %v2781, 13
  %v2889 = or i32 %v2887, %v2888
  %v2890 = lshr i32 %v2781, 10
  %v2891 = xor i32 %v2886, %v2889
  %v2892 = xor i32 %v2891, %v2890
  %v2893 = add i32 %v1983, %v2883
  %v2894 = add i32 %v2893, %v2496
  %v2895 = add i32 %v2894, %v2892
  %v2896 = lshr i32 %v2874, 6
  %v2897 = shl i32 %v2874, 26
  %v2898 = or i32 %v2896, %v2897
  %v2899 = lshr i32 %v2874, 11
  %v2900 = shl i32 %v2874, 21
  %v2901 = or i32 %v2899, %v2900
  %v2902 = lshr i32 %v2874, 25
  %v2903 = shl i32 %v2874, 7
  %v2904 = or i32 %v2902, %v2903
  %v2905 = xor i32 %v2898, %v2901
  %v2906 = xor i32 %v2905, %v2904
  %v2907 = xor i32 %v2817, %v2760
  %v2908 = and i32 %v2874, %v2907
  %v2909 = xor i32 %v2760, %v2908
  %v2910 = add i32 %v2703, %v2906
  %v2911 = add i32 %v2910, %v2909
  %v2912 = add i32 %v2911, 883997877
  %v2913 = add i32 %v2912, %v2895
  %v2914 = lshr i32 %v2873, 2
  %v2915 = shl i32 %v2873, 30
  %v2916 = or i32 %v2914, %v2915
  %v2917 = lshr i32 %v2873, 13
  %v2918 = shl i32 %v2873, 19
  %v2919 = or i32 %v2917, %v2918
  %v2920 = lshr i32 %v2873, 22
  %v2921 = shl i32 %v2873, 10
  %v2922 = or i32 %v2920, %v2921
  %v2923 = xor i32 %v2916, %v2919
  %v2924 = xor i32 %v2923, %v2922
  %v2925 = and i32 %v2873, %v2816
  %v2926 = xor i32 %v2873, %v2816
  %v2927 = and i32 %v2759, %v2926
  %v2928 = xor i32 %v2925, %v2927
  %v2929 = add i32 %v2924, %v2928
  %v2930 = add i32 %v2913, %v2929
  %v2931 = add i32 %v2702, %v2913
  %v2932 = lshr i32 %v2097, 7
  %v2933 = shl i32 %v2097, 25
  %v2934 = or i32 %v2932, %v2933
  %v2935 = lshr i32 %v2097, 18
  %v2936 = shl i32 %v2097, 14
  %v2937 = or i32 %v2935, %v2936
  %v2938 = lshr i32 %v2097, 3
  %v2939 = xor i32 %v2934, %v2937
  %v2940 = xor i32 %v2939, %v2938
  %v2941 = lshr i32 %v2838, 17
  %v2942 = shl i32 %v2838, 15
  %v2943 = or i32 %v2941, %v2942
  %v2944 = lshr i32 %v2838, 19
  %v2945 = shl i32 %v2838, 13
  %v2946 = or i32 %v2944, %v2945
  %v2947 = lshr i32 %v2838, 10
  %v2948 = xor i32 %v2943, %v2946
  %v2949 = xor i32 %v2948, %v2947
  %v2950 = add i32 %v2040, %v2940
  %v2951 = add i32 %v2950, %v2553
  %v2952 = add i32 %v2951, %v2949
  %v2953 = lshr i32 %v2931, 6
  %v2954 = shl i32 %v2931, 26
  %v2955 = or i32 %v2953, %v2954
  %v2956 = lshr i32 %v2931, 11
  %v2957 = shl i32 %v2931, 21
  %v2958 = or i32 %v2956, %v2957
  %v2959 = lshr i32 %v2931, 25
  %v2960 = shl i32 %v2931, 7
  %v2961 = or i32 %v2959, %v2960
  %v2962 = xor i32 %v2955, %v2958
  %v2963 = xor i32 %v2962, %v2961
  %v2964 = xor i32 %v2874, %v2817
  %v2965 = and i32 %v2931, %v2964
  %v2966 = xor i32 %v2817, %v2965
  %v2967 = add i32 %v2760, %v2963
  %v2968 = add i32 %v2967, %v2966
  %v2969 = add i32 %v2968, 958139571
  %v2970 = add i32 %v2969, %v2952
  %v2971 = lshr i32 %v2930, 2
  %v2972 = shl i32 %v2930, 30
  %v2973 = or i32 %v2971, %v2972
  %v2974 = lshr i32 %v2930, 13
  %v2975 = shl i32 %v2930, 19
  %v2976 = or i32 %v2974, %v2975
  %v2977 = lshr i32 %v2930, 22
  %v2978 = shl i32 %v2930, 10
  %v2979 = or i32 %v2977, %v2978
  %v2980 = xor i32 %v2973, %v2976
  %v2981 = xor i32 %v2980, %v2979
  %v2982 = and i32 %v2930, %v2873
  %v2983 = xor i32 %v2930, %v2873
  %v2984 = and i32 %v2816, %v2983
  %v2985 = xor i32 %v2982, %v2984
  %v2986 = add i32 %v2981, %v2985
  %v2987 = add i32 %v2970, %v2986
  %v2988 = add i32 %v2759, %v2970
  %v2989 = lshr i32 %v2154, 7
  %v2990 = shl i32 %v2154, 25
  %v2991 = or i32 %v2989, %v2990
  %v2992 = lshr i32 %v2154, 18
  %v2993 = shl i32 %v2154, 14
  %v2994 = or i32 %v2992, %v2993
  %v2995 = lshr i32 %v2154, 3
  %v2996 = xor i32 %v2991, %v2994
  %v2997 = xor i32 %v2996, %v2995
  %v2998 = lshr i32 %v2895, 17
  %v2999 = shl i32 %v2895, 15
  %v3000 = or i32 %v2998, %v2999
  %v3001 = lshr i32 %v2895, 19
  %v3002 = shl i32 %v2895, 13
  %v3003 = or i32 %v3001, %v3002
  %v3004 = lshr i32 %v2895, 10
  %v3005 = xor i32 %v3000, %v3003
  %v3006 = xor i32 %v3005, %v3004
  %v3007 = add i32 %v2097, %v2997
  %v3008 = add i32 %v3007, %v2610
  %v3009 = add i32 %v3008, %v3006
  %v3010 = lshr i32 %v2988, 6
  %v3011 = shl i32 %v2988, 26
  %v3012 = or i32 %v3010, %v3011
  %v3013 = lshr i32 %v2988, 11
  %v3014 = shl i32 %v2988, 21
  %v3015 = or i32 %v3013, %v3014
  %v3016 = lshr i32 %v2988, 25
  %v3017 = shl i32 %v2988, 7
  %v3018 = or i32 %v3016, %v3017
  %v3019 = xor i32 %v3012, %v3015
  %v3020 = xor i32 %v3019, %v3018
  %v3021 = xor i32 %v2931, %v2874
  %v3022 = and i32 %v2988, %v3021
  %v3023 = xor i32 %v2874, %v3022
  %v3024 = add i32 %v2817, %v3020
  %v3025 = add i32 %v3024, %v3023
  %v3026 = add i32 %v3025, 1322822218
  %v3027 = add i32 %v3026, %v3009
  %v3028 = lshr i32 %v2987, 2
  %v3029 = shl i32 %v2987, 30
  %v3030 = or i32 %v3028, %v3029
  %v3031 = lshr i32 %v2987, 13
  %v3032 = shl i32 %v2987, 19
  %v3033 = or i32 %v3031, %v3032
  %v3034 = lshr i32 %v2987, 22
  %v3035 = shl i32 %v2987, 10
  %v3036 = or i32 %v3034, %v3035
  %v3037 = xor i32 %v3030, %v3033
  %v3038 = xor i32 %v3037, %v3036
  %v3039 = and i32 %v2987, %v2930
  %v3040 = xor i32 %v2987, %v2930
  %v3041 = and i32 %v2873, %v3040
  %v3042 = xor i32 %v3039, %v3041
  %v3043 = add i32 %v3038, %v3042
  %v3044 = add i32 %v3027, %v3043
  %v3045 = add i32 %v2816, %v3027
  %v3046 = lshr i32 %v2211, 7
  %v3047 = shl i32 %v2211, 25
  %v3048 = or i32 %v3046, %v3047
  %v3049 = lshr i32 %v2211, 18
  %v3050 = shl i32 %v2211, 14
  %v3051 = or i32 %v3049, %v3050
  %v3052 = lshr i32 %v2211, 3
  %v3053 = xor i32 %v3048, %v3051
  %v3054 = xor i32 %v3053, %v3052
  %v3055 = lshr i32 %v2952, 17
  %v3056 = shl i32 %v2952, 15
  %v3057 = or i32 %v3055, %v3056
  %v3058 = lshr i32 %v2952, 19
  %v3059 = shl i32 %v2952, 13
  %v3060 = or i32 %v3058, %v3059
  %v3061 = lshr i32 %v2952, 10
  %v3062 = xor i32 %v3057, %v3060
  %v3063 = xor i32 %v3062, %v3061
  %v3064 = add i32 %v2154, %v3054
  %v3065 = add i32 %v3064, %v2667
  %v3066 = add i32 %v3065, %v3063
  %v3067 = lshr i32 %v3045, 6
  %v3068 = shl i32 %v3045, 26
  %v3069 = or i32 %v3067, %v3068
  %v3070 = lshr i32 %v3045, 11
  %v3071 = shl i32 %v3045, 21
  %v3072 = or i32 %v3070, %v3071
  %v3073 = lshr i32 %v3045, 25
  %v3074 = shl i32 %v3045, 7
  %v3075 = or i32 %v3073, %v3074
  %v3076 = xor i32 %v3069, %v3072
  %v3077 = xor i32 %v3076, %v3075
  %v3078 = xor i32 %v2988, %v2931
  %v3079 = and i32 %v3045, %v3078
  %v3080 = xor i32 %v2931, %v3079
  %v3081 = add i32 %v2874, %v3077
  %v3082 = add i32 %v3081, %v3080
  %v3083 = add i32 %v3082, 1537002063
  %v3084 = add i32 %v3083, %v3066
  %v3085 = lshr i32 %v3044, 2
  %v3086 = shl i32 %v3044, 30
  %v3087 = or i32 %v3085, %v3086
  %v3088 = lshr i32 %v3044, 13
  %v3089 = shl i32 %v3044, 19
  %v3090 = or i32 %v3088, %v3089
  %v3091 = lshr i32 %v3044, 22
  %v3092 = shl i32 %v3044, 10
  %v3093 = or i32 %v3091, %v3092
  %v3094 = xor i32 %v3087, %v3090
  %v3095 = xor i32 %v3094, %v3093
  %v3096 = and i32 %v3044, %v2987
  %v3097 = xor i32 %v3044, %v2987
  %v3098 = and i32 %v2930, %v3097
  %v3099 = xor i32 %v3096, %v3098
  %v3100 = add i32 %v3095, %v3099
  %v3101 = add i32 %v3084, %v3100
  %v3102 = add i32 %v2873, %v3084
  %v3103 = lshr i32 %v2268, 7
  %v3104 = shl i32 %v2268, 25
  %v3105 = or i32 %v3103, %v3104
  %v3106 = lshr i32 %v2268, 18
  %v3107 = shl i32 %v2268, 14
  %v3108 = or i32 %v3106, %v3107
  %v3109 = lshr i32 %v2268, 3
  %v3110 = xor i32 %v3105, %v3108
  %v3111 = xor i32 %v3110, %v3109
  %v3112 = lshr i32 %v3009, 17
  %v3113 = shl i32 %v3009, 15
  %v3114 = or i32 %v3112, %v3113
  %v3115 = lshr i32 %v3009, 19
  %v3116 = shl i32 %v3009, 13
  %v3117 = or i32 %v3115, %v3116
  %v3118 = lshr i32 %v3009, 10
  %v3119 = xor i32 %v3114, %v3117
  %v3120 = xor i32 %v3119, %v3118
  %v3121 = add i32 %v2211, %v3111
  %v3122 = add i32 %v3121, %v2724
  %v3123 = add i32 %v3122, %v3120
  %v3124 = lshr i32 %v3102, 6
  %v3125 = shl i32 %v3102, 26
  %v3126 = or i32 %v3124, %v3125
  %v3127 = lshr i32 %v3102, 11
  %v3128 = shl i32 %v3102, 21
  %v3129 = or i32 %v3127, %v3128
  %v3130 = lshr i32 %v3102, 25
  %v3131 = shl i32 %v3102, 7
  %v3132 = or i32 %v3130, %v3131
  %v3133 = xor i32 %v3126, %v3129
  %v3134 = xor i32 %v3133, %v3132
  %v3135 = xor i32 %v3045, %v2988
  %v3136 = and i32 %v3102, %v3135
  %v3137 = xor i32 %v2988, %v3136
  %v3138 = add i32 %v2931, %v3134
  %v3139 = add i32 %v3138, %v3137
  %v3140 = add i32 %v3139, 1747873779
  %v3141 = add i32 %v3140, %v3123
  %v3142 = lshr i32 %v3101, 2
  %v3143 = shl i32 %v3101, 30
  %v3144 = or i32 %v3142, %v3143
  %v3145 = lshr i32 %v3101, 13
  %v3146 = shl i32 %v3101, 19
  %v3147 = or i32 %v3145, %v3146
  %v3148 = lshr i32 %v3101, 22
  %v3149 = shl i32 %v3101, 10
  %v3150 = or i32 %v3148, %v3149
  %v3151 = xor i32 %v3144, %v3147
  %v3152 = xor i32 %v3151, %v3150
  %v3153 = and i32 %v3101, %v3044
  %v3154 = xor i32 %v3101, %v3044
  %v3155 = and i32 %v2987, %v3154
  %v3156 = xor i32 %v3153, %v3155
  %v3157 = add i32 %v3152, %v3156
  %v3158 = add i32 %v3141, %v3157
  %v3159 = add i32 %v2930, %v3141
  %v3160 = lshr i32 %v2325, 7
  %v3161 = shl i32 %v2325, 25
  %v3162 = or i32 %v3160, %v3161
  %v3163 = lshr i32 %v2325, 18
  %v3164 = shl i32 %v2325, 14
  %v3165 = or i32 %v3163, %v3164
  %v3166 = lshr i32 %v2325, 3
  %v3167 = xor i32 %v3162, %v3165
  %v3168 = xor i32 %v3167, %v3166
  %v3169 = lshr i32 %v3066, 17
  %v3170 = shl i32 %v3066, 15
  %v3171 = or i32 %v3169, %v3170
  %v3172 = lshr i32 %v3066, 19
  %v3173 = shl i32 %v3066, 13
  %v3174 = or i32 %v3172, %v3173
  %v3175 = lshr i32 %v3066, 10
  %v3176 = xor i32 %v3171, %v3174
  %v3177 = xor i32 %v3176, %v3175
  %v3178 = add i32 %v2268, %v3168
  %v3179 = add i32 %v3178, %v2781
  %v3180 = add i32 %v3179, %v3177
  %v3181 = lshr i32 %v3159, 6
  %v3182 = shl i32 %v3159, 26
  %v3183 = or i32 %v3181, %v3182
  %v3184 = lshr i32 %v3159, 11
  %v3185 = shl i32 %v3159, 21
  %v3186 = or i32 %v3184, %v3185
  %v3187 = lshr i32 %v3159, 25
  %v3188 = shl i32 %v3159, 7
  %v3189 = or i32 %v3187, %v3188
  %v3190 = xor i32 %v3183, %v3186
  %v3191 = xor i32 %v3190, %v3189
  %v3192 = xor i32 %v3102, %v3045
  %v3193 = and i32 %v3159, %v3192
  %v3194 = xor i32 %v3045, %v3193
  %v3195 = add i32 %v2988, %v3191
  %v3196 = add i32 %v3195, %v3194
  %v3197 = add i32 %v3196, 1955562222
  %v3198 = add i32 %v3197, %v3180
  %v3199 = lshr i32 %v3158, 2
  %v3200 = shl i32 %v3158, 30
  %v3201 = or i32 %v3199, %v3200
  %v3202 = lshr i32 %v3158, 13
  %v3203 = shl i32 %v3158, 19
  %v3204 = or i32 %v3202, %v3203
  %v3205 = lshr i32 %v3158, 22
  %v3206 = shl i32 %v3158, 10
  %v3207 = or i32 %v3205, %v3206
  %v3208 = xor i32 %v3201, %v3204
  %v3209 = xor i32 %v3208, %v3207
  %v3210 = and i32 %v3158, %v3101
  %v3211 = xor i32 %v3158, %v3101
  %v3212 = and i32 %v3044, %v3211
  %v3213 = xor i32 %v3210, %v3212
  %v3214 = add i32 %v3209, %v3213
  %v3215 = add i32 %v3198, %v3214
  %v3216 = add i32 %v2987, %v3198
  %v3217 = lshr i32 %v2382, 7
  %v3218 = shl i32 %v2382, 25
  %v3219 = or i32 %v3217, %v3218
  %v3220 = lshr i32 %v2382, 18
  %v3221 = shl i32 %v2382, 14
  %v3222 = or i32 %v3220, %v3221
  %v3223 = lshr i32 %v2382, 3
  %v3224 = xor i32 %v3219, %v3222
  %v3225 = xor i32 %v3224, %v3223
  %v3226 = lshr i32 %v3123, 17
  %v3227 = shl i32 %v3123, 15
  %v3228 = or i32 %v3226, %v3227
  %v3229 = lshr i32 %v3123, 19
  %v3230 = shl i32 %v3123, 13
  %v3231 = or i32 %v3229, %v3230
  %v3232 = lshr i32 %v3123, 10
  %v3233 = xor i32 %v3228, %v3231
  %v3234 = xor i32 %v3233, %v3232
  %v3235 = add i32 %v2325, %v3225
  %v3236 = add i32 %v3235, %v2838
  %v3237 = add i32 %v3236, %v3234
  %v3238 = lshr i32 %v3216, 6
  %v3239 = shl i32 %v3216, 26
  %v3240 = or i32 %v3238, %v3239
  %v3241 = lshr i32 %v3216, 11
  %v3242 = shl i32 %v3216, 21
  %v3243 = or i32 %v3241, %v3242
  %v3244 = lshr i32 %v3216, 25
  %v3245 = shl i32 %v3216, 7
  %v3246 = or i32 %v3244, %v3245
  %v3247 = xor i32 %v3240, %v3243
  %v3248 = xor i32 %v3247, %v3246
  %v3249 = xor i32 %v3159, %v3102
  %v3250 = and i32 %v3216, %v3249
  %v3251 = xor i32 %v3102, %v3250
  %v3252 = add i32 %v3045, %v3248
  %v3253 = add i32 %v3252, %v3251
  %v3254 = add i32 %v3253, 2024104815
  %v3255 = add i32 %v3254, %v3237
  %v3256 = lshr i32 %v3215, 2
  %v3257 = shl i32 %v3215, 30
  %v3258 = or i32 %v3256, %v3257
  %v3259 = lshr i32 %v3215, 13
  %v3260 = shl i32 %v3215, 19
  %v3261 = or i32 %v3259, %v3260
  %v3262 = lshr i32 %v3215, 22
  %v3263 = shl i32 %v3215, 10
  %v3264 = or i32 %v3262, %v3263
  %v3265 = xor i32 %v3258, %v3261
  %v3266 = xor i32 %v3265, %v3264
  %v3267 = and i32 %v3215, %v3158
  %v3268 = xor i32 %v3215, %v3158
  %v3269 = and i32 %v3101, %v3268
  %v3270 = xor i32 %v3267, %v3269
  %v3271 = add i32 %v3266, %v3270
  %v3272 = add i32 %v3255, %v3271
  %v3273 = add i32 %v3044, %v3255
  %v3274 = lshr i32 %v2439, 7
  %v3275 = shl i32 %v2439, 25
  %v3276 = or i32 %v3274, %v3275
  %v3277 = lshr i32 %v2439, 18
  %v3278 = shl i32 %v2439, 14
  %v3279 = or i32 %v3277, %v3278
  %v3280 = lshr i32 %v2439, 3
  %v3281 = xor i32 %v3276, %v3279
  %v3282 = xor i32 %v3281, %v3280
  %v3283 = lshr i32 %v3180, 17
  %v3284 = shl i32 %v3180, 15
  %v3285 = or i32 %v3283, %v3284
  %v3286 = lshr i32 %v3180, 19
  %v3287 = shl i32 %v3180, 13
  %v3288 = or i32 %v3286, %v3287
  %v3289 = lshr i32 %v3180, 10
  %v3290 = xor i32 %v3285, %v3288
  %v3291 = xor i32 %v3290, %v3289
  %v3292 = add i32 %v2382, %v3282
  %v3293 = add i32 %v3292, %v2895
  %v3294 = add i32 %v3293, %v3291
  %v3295 = lshr i32 %v3273, 6
  %v3296 = shl i32 %v3273, 26
  %v3297 = or i32 %v3295, %v3296
  %v3298 = lshr i32 %v3273, 11
  %v3299 = shl i32 %v3273, 21
  %v3300 = or i32 %v3298, %v3299
  %v3301 = lshr i32 %v3273, 25
  %v3302 = shl i32 %v3273, 7
  %v3303 = or i32 %v3301, %v3302
  %v3304 = xor i32 %v3297, %v3300
  %v3305 = xor i32 %v3304, %v3303
  %v3306 = xor i32 %v3216, %v3159
  %v3307 = and i32 %v3273, %v3306
  %v3308 = xor i32 %v3159, %v3307
  %v3309 = add i32 %v3102, %v3305
  %v3310 = add i32 %v3309, %v3308
  %v3311 = add i32 %v3310, 2227730452
  %v3312 = add i32 %v3311, %v3294
  %v3313 = lshr i32 %v3272, 2
  %v3314 = shl i32 %v3272, 30
  %v3315 = or i32 %v3313, %v3314
  %v3316 = lshr i32 %v3272, 13
  %v3317 = shl i32 %v3272, 19
  %v3318 = or i32 %v3316, %v3317
  %v3319 = lshr i32 %v3272, 22
  %v3320 = shl i32 %v3272, 10
  %v3321 = or i32 %v3319, %v3320
  %v3322 = xor i32 %v3315, %v3318
  %v3323 = xor i32 %v3322, %v3321
  %v3324 = and i32 %v3272, %v3215
  %v3325 = xor i32 %v3272, %v3215
  %v3326 = and i32 %v3158, %v3325
  %v3327 = xor i32 %v3324, %v3326
  %v3328 = add i32 %v3323, %v3327
  %v3329 = add i32 %v3312, %v3328
  %v3330 = add i32 %v3101, %v3312
  %v3331 = lshr i32 %v2496, 7
  %v3332 = shl i32 %v2496, 25
  %v3333 = or i32 %v3331, %v3332
  %v3334 = lshr i32 %v2496, 18
  %v3335 = shl i32 %v2496, 14
  %v3336 = or i32 %v3334, %v3335
  %v3337 = lshr i32 %v2496, 3
  %v3338 = xor i32 %v3333, %v3336
  %v3339 = xor i32 %v3338, %v3337
  %v3340 = lshr i32 %v3237, 17
  %v3341 = shl i32 %v3237, 15
  %v3342 = or i32 %v3340, %v3341
  %v3343 = lshr i32 %v3237, 19
  %v3344 = shl i32 %v3237, 13
  %v3345 = or i32 %v3343, %v3344
  %v3346 = lshr i32 %v3237, 10
  %v3347 = xor i32 %v3342, %v3345
  %v3348 = xor i32 %v3347, %v3346
  %v3349 = add i32 %v2439, %v3339
  %v3350 = add i32 %v3349, %v2952
  %v3351 = add i32 %v3350, %v3348
  %v3352 = lshr i32 %v3330, 6
  %v3353 = shl i32 %v3330, 26
  %v3354 = or i32 %v3352, %v3353
  %v3355 = lshr i32 %v3330, 11
  %v3356 = shl i32 %v3330, 21
  %v3357 = or i32 %v3355, %v3356
  %v3358 = lshr i32 %v3330, 25
  %v3359 = shl i32 %v3330, 7
  %v3360 = or i32 %v3358, %v3359
  %v3361 = xor i32 %v3354, %v3357
  %v3362 = xor i32 %v3361, %v3360
  %v3363 = xor i32 %v3273, %v3216
  %v3364 = and i32 %v3330, %v3363
  %v3365 = xor i32 %v3216, %v3364
  %v3366 = add i32 %v3159, %v3362
  %v3367 = add i32 %v3366, %v3365
  %v3368 = add i32 %v3367, 2361852424
  %v3369 = add i32 %v3368, %v3351
  %v3370 = lshr i32 %v3329, 2
  %v3371 = shl i32 %v3329, 30
  %v3372 = or i32 %v3370, %v3371
  %v3373 = lshr i32 %v3329, 13
  %v3374 = shl i32 %v3329, 19
  %v3375 = or i32 %v3373, %v3374
  %v3376 = lshr i32 %v3329, 22
  %v3377 = shl i32 %v3329, 10
  %v3378 = or i32 %v3376, %v3377
  %v3379 = xor i32 %v3372, %v3375
  %v3380 = xor i32 %v3379, %v3378
  %v3381 = and i32 %v3329, %v3272
  %v3382 = xor i32 %v3329, %v3272
  %v3383 = and i32 %v3215, %v3382
  %v3384 = xor i32 %v3381, %v3383
  %v3385 = add i32 %v3380, %v3384
  %v3386 = add i32 %v3369, %v3385
  %v3387 = add i32 %v3158, %v3369
  %v3388 = lshr i32 %v2553, 7
  %v3389 = shl i32 %v2553, 25
  %v3390 = or i32 %v3388, %v3389
  %v3391 = lshr i32 %v2553, 18
  %v3392 = shl i32 %v2553, 14
  %v3393 = or i32 %v3391, %v3392
  %v3394 = lshr i32 %v2553, 3
  %v3395 = xor i32 %v3390, %v3393
  %v3396 = xor i32 %v3395, %v3394
  %v3397 = lshr i32 %v3294, 17
  %v3398 = shl i32 %v3294, 15
  %v3399 = or i32 %v3397, %v3398
  %v3400 = lshr i32 %v3294, 19
  %v3401 = shl i32 %v3294, 13
  %v3402 = or i32 %v3400, %v3401
  %v3403 = lshr i32 %v3294, 10
  %v3404 = xor i32 %v3399, %v3402
  %v3405 = xor i32 %v3404, %v3403
  %v3406 = add i32 %v2496, %v3396
  %v3407 = add i32 %v3406, %v3009
  %v3408 = add i32 %v3407, %v3405
  %v3409 = lshr i32 %v3387, 6
  %v3410 = shl i32 %v3387, 26
  %v3411 = or i32 %v3409, %v3410
  %v3412 = lshr i32 %v3387, 11
  %v3413 = shl i32 %v3387, 21
  %v3414 = or i32 %v3412, %v3413
  %v3415 = lshr i32 %v3387, 25
  %v3416 = shl i32 %v3387, 7
  %v3417 = or i32 %v3415, %v3416
  %v3418 = xor i32 %v3411, %v3414
  %v3419 = xor i32 %v3418, %v3417
  %v3420 = xor i32 %v3330, %v3273
  %v3421 = and i32 %v3387, %v3420
  %v3422 = xor i32 %v3273, %v3421
  %v3423 = add i32 %v3216, %v3419
  %v3424 = add i32 %v3423, %v3422
  %v3425 = add i32 %v3424, 2428436474
  %v3426 = add i32 %v3425, %v3408
  %v3427 = lshr i32 %v3386, 2
  %v3428 = shl i32 %v3386, 30
  %v3429 = or i32 %v3427, %v3428
  %v3430 = lshr i32 %v3386, 13
  %v3431 = shl i32 %v3386, 19
  %v3432 = or i32 %v3430, %v3431
  %v3433 = lshr i32 %v3386, 22
  %v3434 = shl i32 %v3386, 10
  %v3435 = or i32 %v3433, %v3434
  %v3436 = xor i32 %v3429, %v3432
  %v3437 = xor i32 %v3436, %v3435
  %v3438 = and i32 %v3386, %v3329
  %v3439 = xor i32 %v3386, %v3329
  %v3440 = and i32 %v3272, %v3439
  %v3441 = xor i32 %v3438, %v3440
  %v3442 = add i32 %v3437, %v3441
  %v3443 = add i32 %v3426, %v3442
  %v3444 = add i32 %v3215, %v3426
  %v3445 = lshr i32 %v2610, 7
  %v3446 = shl i32 %v2610, 25
  %v3447 = or i32 %v3445, %v3446
  %v3448 = lshr i32 %v2610, 18
  %v3449 = shl i32 %v2610, 14
  %v3450 = or i32 %v3448, %v3449
  %v3451 = lshr i32 %v2610, 3
  %v3452 = xor i32 %v3447, %v3450
  %v3453 = xor i32 %v3452, %v3451
  %v3454 = lshr i32 %v3351, 17
  %v3455 = shl i32 %v3351, 15
  %v3456 = or i32 %v3454, %v3455
  %v3457 = lshr i32 %v3351, 19
  %v3458 = shl i32 %v3351, 13
  %v3459 = or i32 %v3457, %v3458
  %v3460 = lshr i32 %v3351, 10
  %v3461 = xor i32 %v3456, %v3459
  %v3462 = xor i32 %v3461, %v3460
  %v3463 = add i32 %v2553, %v3453
  %v3464 = add i32 %v3463, %v3066
  %v3465 = add i32 %v3464, %v3462
  %v3466 = lshr i32 %v3444, 6
  %v3467 = shl i32 %v3444, 26
  %v3468 = or i32 %v3466, %v3467
  %v3469 = lshr i32 %v3444, 11
  %v3470 = shl i32 %v3444, 21
  %v3471 = or i32 %v3469, %v3470
  %v3472 = lshr i32 %v3444, 25
  %v3473 = shl i32 %v3444, 7
  %v3474 = or i32 %v3472, %v3473
  %v3475 = xor i32 %v3468, %v3471
  %v3476 = xor i32 %v3475, %v3474
  %v3477 = xor i32 %v3387, %v3330
  %v3478 = and i32 %v3444, %v3477
  %v3479 = xor i32 %v3330, %v3478
  %v3480 = add i32 %v3273, %v3476
  %v3481 = add i32 %v3480, %v3479
  %v3482 = add i32 %v3481, 2756734187
  %v3483 = add i32 %v3482, %v3465
  %v3484 = lshr i32 %v3443, 2
  %v3485 = shl i32 %v3443, 30
  %v3486 = or i32 %v3484, %v3485
  %v3487 = lshr i32 %v3443, 13
  %v3488 = shl i32 %v3443, 19
  %v3489 = or i32 %v3487, %v3488
  %v3490 = lshr i32 %v3443, 22
  %v3491 = shl i32 %v3443, 10
  %v3492 = or i32 %v3490, %v3491
  %v3493 = xor i32 %v3486, %v3489
  %v3494 = xor i32 %v3493, %v3492
  %v3495 = and i32 %v3443, %v3386
  %v3496 = xor i32 %v3443, %v3386
  %v3497 = and i32 %v3329, %v3496
  %v3498 = xor i32 %v3495, %v3497
  %v3499 = add i32 %v3494, %v3498
  %v3500 = add i32 %v3483, %v3499
  %v3501 = add i32 %v3272, %v3483
  %v3502 = lshr i32 %v2667, 7
  %v3503 = shl i32 %v2667, 25
  %v3504 = or i32 %v3502, %v3503
  %v3505 = lshr i32 %v2667, 18
  %v3506 = shl i32 %v2667, 14
  %v3507 = or i32 %v3505, %v3506
  %v3508 = lshr i32 %v2667, 3
  %v3509 = xor i32 %v3504, %v3507
  %v3510 = xor i32 %v3509, %v3508
  %v3511 = lshr i32 %v3408, 17
  %v3512 = shl i32 %v3408, 15
  %v3513 = or i32 %v3511, %v3512
  %v3514 = lshr i32 %v3408, 19
  %v3515 = shl i32 %v3408, 13
  %v3516 = or i32 %v3514, %v3515
  %v3517 = lshr i32 %v3408, 10
  %v3518 = xor i32 %v3513, %v3516
  %v3519 = xor i32 %v3518, %v3517
  %v3520 = add i32 %v2610, %v3510
  %v3521 = add i32 %v3520, %v3123
  %v3522 = add i32 %v3521, %v3519
  %v3523 = lshr i32 %v3501, 6
  %v3524 = shl i32 %v3501, 26
  %v3525 = or i32 %v3523, %v3524
  %v3526 = lshr i32 %v3501, 11
  %v3527 = shl i32 %v3501, 21
  %v3528 = or i32 %v3526, %v3527
  %v3529 = lshr i32 %v3501, 25
  %v3530 = shl i32 %v3501, 7
  %v3531 = or i32 %v3529, %v3530
  %v3532 = xor i32 %v3525, %v3528
  %v3533 = xor i32 %v3532, %v3531
  %v3534 = xor i32 %v3444, %v3387
  %v3535 = and i32 %v3501, %v3534
  %v3536 = xor i32 %v3387, %v3535
  %v3537 = add i32 %v3330, %v3533
  %v3538 = add i32 %v3537, %v3536
  %v3539 = add i32 %v3538, 3204031479
  %v3540 = add i32 %v3539, %v3522
  %v3541 = lshr i32 %v3500, 2
  %v3542 = shl i32 %v3500, 30
  %v3543 = or i32 %v3541, %v3542
  %v3544 = lshr i32 %v3500, 13
  %v3545 = shl i32 %v3500, 19
  %v3546 = or i32 %v3544, %v3545
  %v3547 = lshr i32 %v3500, 22
  %v3548 = shl i32 %v3500, 10
  %v3549 = or i32 %v3547, %v3548
  %v3550 = xor i32 %v3543, %v3546
  %v3551 = xor i32 %v3550, %v3549
  %v3552 = and i32 %v3500, %v3443
  %v3553 = xor i32 %v3500, %v3443
  %v3554 = and i32 %v3386, %v3553
  %v3555 = xor i32 %v3552, %v3554
  %v3556 = add i32 %v3551, %v3555
  %v3557 = add i32 %v3540, %v3556
  %v3558 = add i32 %v3329, %v3540
  %v3559 = lshr i32 %v2724, 7
  %v3560 = shl i32 %v2724, 25
  %v3561 = or i32 %v3559, %v3560
  %v3562 = lshr i32 %v2724, 18
  %v3563 = shl i32 %v2724, 14
  %v3564 = or i32 %v3562, %v3563
  %v3565 = lshr i32 %v2724, 3
  %v3566 = xor i32 %v3561, %v3564
  %v3567 = xor i32 %v3566, %v3565
  %v3568 = lshr i32 %v3465, 17
  %v3569 = shl i32 %v3465, 15
  %v3570 = or i32 %v3568, %v3569
  %v3571 = lshr i32 %v3465, 19
  %v3572 = shl i32 %v3465, 13
  %v3573 = or i32 %v3571, %v3572
  %v3574 = lshr i32 %v3465, 10
  %v3575 = xor i32 %v3570, %v3573
  %v3576 = xor i32 %v3575, %v3574
  %v3577 = add i32 %v2667, %v3567
  %v3578 = add i32 %v3577, %v3180
  %v3579 = add i32 %v3578, %v3576
  %v3580 = lshr i32 %v3558, 6
  %v3581 = shl i32 %v3558, 26
  %v3582 = or i32 %v3580, %v3581
  %v3583 = lshr i32 %v3558, 11
  %v3584 = shl i32 %v3558, 21
  %v3585 = or i32 %v3583, %v3584
  %v3586 = lshr i32 %v3558, 25
  %v3587 = shl i32 %v3558, 7
  %v3588 = or i32 %v3586, %v3587
  %v3589 = xor i32 %v3582, %v3585
  %v3590 = xor i32 %v3589, %v3588
  %v3591 = xor i32 %v3501, %v3444
  %v3592 = and i32 %v3558, %v3591
  %v3593 = xor i32 %v3444, %v3592
  %v3594 = add i32 %v3387, %v3590
  %v3595 = add i32 %v3594, %v3593
  %v3596 = add i32 %v3595, 3329325298
  %v3597 = add i32 %v3596, %v3579
  %v3598 = lshr i32 %v3557, 2
  %v3599 = shl i32 %v3557, 30
  %v3600 = or i32 %v3598, %v3599
  %v3601 = lshr i32 %v3557, 13
  %v3602 = shl i32 %v3557, 19
  %v3603 = or i32 %v3601, %v3602
  %v3604 = lshr i32 %v3557, 22
  %v3605 = shl i32 %v3557, 10
  %v3606 = or i32 %v3604, %v3605
  %v3607 = xor i32 %v3600, %v3603
  %v3608 = xor i32 %v3607, %v3606
  %v3609 = and i32 %v3557, %v3500
  %v3610 = xor i32 %v3557, %v3500
  %v3611 = and i32 %v3443, %v3610
  %v3612 = xor i32 %v3609, %v3611
  %v3613 = add i32 %v3608, %v3612
  %v3614 = add i32 %v3597, %v3613
  %v3615 = add i32 %v3386, %v3597
  %v3616 = add i32 %v1, %v3614
  store i32 %v3616, ptr %v0, align 4
  %v3617 = add i32 %v3, %v3557
  store i32 %v3617, ptr %v2, align 4
  %v3618 = add i32 %v5, %v3500
  store i32 %v3618, ptr %v4, align 4
  %v3619 = add i32 %v7, %v3443
  store i32 %v3619, ptr %v6, align 4
  %v3620 = add i32 %v9, %v3615
  store i32 %v3620, ptr %v8, align 4
  %v3621 = add i32 %v11, %v3558
  store i32 %v3621, ptr %v10, align 4
  %v3622 = add i32 %v13, %v3501
  store i32 %v3622, ptr %v12, align 4
  %v3623 = add i32 %v15, %v3444
  store i32 %v3623, ptr %v14, align 4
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
