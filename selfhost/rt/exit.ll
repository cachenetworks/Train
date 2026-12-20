; Exit-time statistics for programs linked with the Train runtime: when the
; TRAIN_STATS environment variable is set, rt_runtime_finish runs at exit.
; Train cannot name a function's address or pass a C string, so these two
; helpers are LLVM IR.
declare ptr @getenv(ptr)
declare i32 @atexit(ptr)
declare i64 @rt_runtime_finish()

@tr_stats_name = private unnamed_addr constant [12 x i8] c"TRAIN_STATS\00"

define i64 @tr_stats_wanted() {
  %v = call ptr @getenv(ptr @tr_stats_name)
  %set = icmp ne ptr %v, null
  %r = zext i1 %set to i64
  ret i64 %r
}

define void @tr_at_exit() {
  %r = call i32 @atexit(ptr @rt_runtime_finish)
  ret void
}
