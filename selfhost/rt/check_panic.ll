; Test support: an `rt_panic_train` for checking arith.ll without rt.carriage.
declare i32 @puts(ptr)
declare void @exit(i32)

define i64 @rt_panic_train(i64 %reason) {
  %p = inttoptr i64 %reason to ptr
  %n = call i32 @puts(ptr %p)
  call void @exit(i32 101)
  unreachable
}

; Test support for check.train built by trainc: statistics are switched on by
; the test itself, so nothing is read from the environment or run at exit.
define i64 @tr_stats_wanted() {
  ret i64 0
}

define void @tr_at_exit() {
  ret void
}
