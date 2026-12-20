; Operating-system layer of fs.ll for Unix (POSIX; Linux x86-64 `dirent`
; layout). Untested: no Unix machine was available when this was written.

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

; Not used on Unix: `train test` runs tickets through the shell and
; `timeout` instead (see sys.carriage `spawn`).
define i32 @tr_fs_spawn(ptr %exe, ptr %errfile, i32 %seconds) {
  ret i32 -1
}
