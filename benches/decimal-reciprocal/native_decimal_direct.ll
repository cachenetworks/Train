define i64 @test_native_udiv10(i64 %n) {
entry:
  %r = udiv i64 %n, 10
  ret i64 %r
}

define i64 @test_native_urem10(i64 %n) {
entry:
  %r = urem i64 %n, 10
  ret i64 %r
}

define i64 @test_native_udiv100(i64 %n) {
entry:
  %r = udiv i64 %n, 100
  ret i64 %r
}

define i64 @test_native_urem100(i64 %n) {
entry:
  %r = urem i64 %n, 100
  ret i64 %r
}

define i64 @test_native_udiv10000(i64 %n) {
entry:
  %r = udiv i64 %n, 10000
  ret i64 %r
}

define i64 @test_native_urem10000(i64 %n) {
entry:
  %r = urem i64 %n, 10000
  ret i64 %r
}

define i64 @test_native_sdiv10(i64 %n) {
entry:
  %r = sdiv i64 %n, 10
  ret i64 %r
}

define i64 @test_native_srem10(i64 %n) {
entry:
  %r = srem i64 %n, 10
  ret i64 %r
}

define i64 @test_native_sdiv100(i64 %n) {
entry:
  %r = sdiv i64 %n, 100
  ret i64 %r
}

define i64 @test_native_srem100(i64 %n) {
entry:
  %r = srem i64 %n, 100
  ret i64 %r
}

define i64 @test_native_sdiv10000(i64 %n) {
entry:
  %r = sdiv i64 %n, 10000
  ret i64 %r
}

define i64 @test_native_srem10000(i64 %n) {
entry:
  %r = srem i64 %n, 10000
  ret i64 %r
}
