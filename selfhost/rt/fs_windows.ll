; Operating-system layer of fs.ll for Windows (Win32 and the UCRT).

declare i32 @GetFileAttributesA(ptr)
declare ptr @CreateFileA(ptr, i32, i32, ptr, i32, i32, ptr)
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
