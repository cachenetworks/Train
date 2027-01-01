declare i32 @llvm.fshl.i32(i32, i32, i32)
define i32 @funnel_l32_dynamic(i32 %a, i32 %b, i32 %c) {
entry:
  %r = call i32 @llvm.fshl.i32(i32 %a, i32 %b, i32 %c)
  ret i32 %r
}
define i32 @funnel_l32_same(i32 %a, i32 %b, i32 %c) {
entry:
  %r = call i32 @llvm.fshl.i32(i32 %a, i32 %a, i32 %c)
  ret i32 %r
}
define i32 @funnel_l32_constant(i32 %a, i32 %b, i32 %c) {
entry:
  %r = call i32 @llvm.fshl.i32(i32 %a, i32 %b, i32 7)
  ret i32 %r
}
define i32 @funnel_l32_zero(i32 %a, i32 %b, i32 %c) {
entry:
  %r = call i32 @llvm.fshl.i32(i32 %a, i32 %b, i32 0)
  ret i32 %r
}
define i32 @funnel_l32_wrap(i32 %a, i32 %b, i32 %c) {
entry:
  %r = call i32 @llvm.fshl.i32(i32 %a, i32 %b, i32 33)
  ret i32 %r
}
declare i32 @llvm.fshr.i32(i32, i32, i32)
define i32 @funnel_r32_dynamic(i32 %a, i32 %b, i32 %c) {
entry:
  %r = call i32 @llvm.fshr.i32(i32 %a, i32 %b, i32 %c)
  ret i32 %r
}
define i32 @funnel_r32_same(i32 %a, i32 %b, i32 %c) {
entry:
  %r = call i32 @llvm.fshr.i32(i32 %a, i32 %a, i32 %c)
  ret i32 %r
}
define i32 @funnel_r32_constant(i32 %a, i32 %b, i32 %c) {
entry:
  %r = call i32 @llvm.fshr.i32(i32 %a, i32 %b, i32 7)
  ret i32 %r
}
define i32 @funnel_r32_zero(i32 %a, i32 %b, i32 %c) {
entry:
  %r = call i32 @llvm.fshr.i32(i32 %a, i32 %b, i32 0)
  ret i32 %r
}
define i32 @funnel_r32_wrap(i32 %a, i32 %b, i32 %c) {
entry:
  %r = call i32 @llvm.fshr.i32(i32 %a, i32 %b, i32 33)
  ret i32 %r
}
declare i64 @llvm.fshl.i64(i64, i64, i64)
define i64 @funnel_l64_dynamic(i64 %a, i64 %b, i64 %c) {
entry:
  %r = call i64 @llvm.fshl.i64(i64 %a, i64 %b, i64 %c)
  ret i64 %r
}
define i64 @funnel_l64_same(i64 %a, i64 %b, i64 %c) {
entry:
  %r = call i64 @llvm.fshl.i64(i64 %a, i64 %a, i64 %c)
  ret i64 %r
}
define i64 @funnel_l64_constant(i64 %a, i64 %b, i64 %c) {
entry:
  %r = call i64 @llvm.fshl.i64(i64 %a, i64 %b, i64 33)
  ret i64 %r
}
define i64 @funnel_l64_zero(i64 %a, i64 %b, i64 %c) {
entry:
  %r = call i64 @llvm.fshl.i64(i64 %a, i64 %b, i64 0)
  ret i64 %r
}
define i64 @funnel_l64_wrap(i64 %a, i64 %b, i64 %c) {
entry:
  %r = call i64 @llvm.fshl.i64(i64 %a, i64 %b, i64 65)
  ret i64 %r
}
declare i64 @llvm.fshr.i64(i64, i64, i64)
define i64 @funnel_r64_dynamic(i64 %a, i64 %b, i64 %c) {
entry:
  %r = call i64 @llvm.fshr.i64(i64 %a, i64 %b, i64 %c)
  ret i64 %r
}
define i64 @funnel_r64_same(i64 %a, i64 %b, i64 %c) {
entry:
  %r = call i64 @llvm.fshr.i64(i64 %a, i64 %a, i64 %c)
  ret i64 %r
}
define i64 @funnel_r64_constant(i64 %a, i64 %b, i64 %c) {
entry:
  %r = call i64 @llvm.fshr.i64(i64 %a, i64 %b, i64 33)
  ret i64 %r
}
define i64 @funnel_r64_zero(i64 %a, i64 %b, i64 %c) {
entry:
  %r = call i64 @llvm.fshr.i64(i64 %a, i64 %b, i64 0)
  ret i64 %r
}
define i64 @funnel_r64_wrap(i64 %a, i64 %b, i64 %c) {
entry:
  %r = call i64 @llvm.fshr.i64(i64 %a, i64 %b, i64 65)
  ret i64 %r
}
