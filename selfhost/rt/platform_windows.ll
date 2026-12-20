; Platform layer for Windows (UCRT): one byte to standard error.
declare i32 @_write(i32, ptr, i32)

define void @tr_err(i64 %byte) {
  %slot = alloca i8, align 1
  %b = trunc i64 %byte to i8
  store i8 %b, ptr %slot, align 1
  %n = call i32 @_write(i32 2, ptr %slot, i32 1)
  ret void
}
