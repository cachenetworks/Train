; Test support: a `panic_train` for checking arith.ll without rt.carriage.
declare i32 @puts(ptr)
declare void @exit(i32)

define i64 @panic_train(i64 %reason) {
  %p = inttoptr i64 %reason to ptr
  %n = call i32 @puts(ptr %p)
  call void @exit(i32 101)
  unreachable
}
