; Exit-time cache cleanup for programs linked with the Train runtime.
; Manual runtime_finish reports statistics explicitly; automatic reports are
; registered only when TRAIN_STATS is set.
; Train cannot name a function's address or pass a C string, so these two
; helpers are LLVM IR.
declare ptr @getenv(ptr)
declare i32 @atexit(ptr)
declare i64 @rt_runtime_finish()
declare i64 @tr_str_cache_clear()
declare void @free(ptr)

@tr_exit_registered = internal thread_local global i64 zeroinitializer

@tr_stats_name = private unnamed_addr constant [12 x i8] c"TRAIN_STATS\00"

define i64 @tr_stats_wanted() {
  %v = call ptr @getenv(ptr @tr_stats_name)
  %set = icmp ne ptr %v, null
  %r = zext i1 %set to i64
  ret i64 %r
}

; Without TRAIN_STATS there must be no implicit statistics report, even if
; a program using the runtime directly asks for a report during its execution.
define internal void @tr_cache_at_exit() {
  %raw = call i64 @tr_str_cache_clear()
  %buf = inttoptr i64 %raw to ptr
  call void @free(ptr %buf)
  ret void
}

define internal void @tr_stats_at_exit() {
  %ignored = call i64 @rt_runtime_finish()
  ret void
}

define void @tr_at_exit() {
entry:
  %old = load i64, ptr @tr_exit_registered, align 8
  %fresh = icmp eq i64 %old, 0
  br i1 %fresh, label %register, label %done
register:
  store i64 1, ptr @tr_exit_registered, align 8
  %wanted = call i64 @tr_stats_wanted()
  %yes = icmp ne i64 %wanted, 0
  br i1 %yes, label %stats, label %cleanup
stats:
  %s = call i32 @atexit(ptr @tr_stats_at_exit)
  br label %done
cleanup:
  %c = call i32 @atexit(ptr @tr_cache_at_exit)
  br label %done
done:
  ret void
}
