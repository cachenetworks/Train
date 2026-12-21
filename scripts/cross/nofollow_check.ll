; Regression check for O_NOFOLLOW in selfhost/rt/fs_unix.ll (run by
; scripts/trainself_cross_check.sh aarch64-linux): with `link` a symlink, both
; private open and size must refuse it. Exit status 0 when they do.
@p = private constant [5 x i8] c"link\00"
@m = private constant [3 x i8] c"wb\00"
declare ptr @tr_fs_private_open(ptr, ptr)
declare i64 @tr_fs_size(ptr)
define i32 @main() {
  %f = call ptr @tr_fs_private_open(ptr @p, ptr @m)
  %isnull = icmp eq ptr %f, null
  %s = call i64 @tr_fs_size(ptr @p)
  %neg = icmp slt i64 %s, 0
  %both = and i1 %isnull, %neg
  %r = select i1 %both, i32 0, i32 1
  ret i32 %r
}
