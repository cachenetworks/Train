; Platform layer for Unix-like systems: one byte to standard error.
declare i64 @write(i32, ptr, i64)

define void @tr_err(i64 %byte) {
  %slot = alloca i8, align 1
  %b = trunc i64 %byte to i8
  store i8 %b, ptr %slot, align 1
  %n = call i64 @write(i32 2, ptr %slot, i64 1)
  ret void
}
