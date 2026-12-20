; Checked integer arithmetic for the Train runtime, in LLVM IR.
; A port of the arithmetic half of selfhost/runtime/checked.h. Every integer
; is held in an i64: signed and narrow unsigned values as their mathematical
; value, u64 as its bit pattern. A width code is the checker's type code:
; 4 i8, 5 i16, 6 i32, 7 i64, 8 u8, 9 u16, 10 u32, 11 u64. Each operation
; panics exactly when the result does not fit the width, as trainc does.
; All parameters, including width codes, are i64. Every function is named
; rt_<name>, the prefix the LLVM backend uses for runtime calls.

declare i64 @rt_panic_train(i64)
declare {i64, i1} @llvm.sadd.with.overflow.i64(i64, i64)
declare {i64, i1} @llvm.ssub.with.overflow.i64(i64, i64)
declare {i64, i1} @llvm.smul.with.overflow.i64(i64, i64)
declare {i64, i1} @llvm.uadd.with.overflow.i64(i64, i64)
declare {i64, i1} @llvm.usub.with.overflow.i64(i64, i64)
declare {i64, i1} @llvm.umul.with.overflow.i64(i64, i64)

@m.add = private unnamed_addr constant [29 x i8] c"attempt to add with overflow\00"
@m.sub = private unnamed_addr constant [34 x i8] c"attempt to subtract with overflow\00"
@m.mul = private unnamed_addr constant [34 x i8] c"attempt to multiply with overflow\00"
@m.div0 = private unnamed_addr constant [26 x i8] c"attempt to divide by zero\00"
@m.divo = private unnamed_addr constant [32 x i8] c"attempt to divide with overflow\00"
@m.rem0 = private unnamed_addr constant [58 x i8] c"attempt to calculate the remainder with a divisor of zero\00"
@m.remo = private unnamed_addr constant [49 x i8] c"attempt to calculate the remainder with overflow\00"
@m.uni = private unnamed_addr constant [42 x i8] c"invalid Unicode scalar in `as` conversion\00"
@m.range = private unnamed_addr constant [38 x i8] c"value out of range in `as` conversion\00"
@m.u64 = private unnamed_addr constant [48 x i8] c"value out of range for `u64` in `as` conversion\00"

define internal i64 @fail.add() noinline {
  %r = call i64 @rt_panic_train(i64 ptrtoint (ptr @m.add to i64))
  ret i64 %r
}

define internal i64 @fail.sub() noinline {
  %r = call i64 @rt_panic_train(i64 ptrtoint (ptr @m.sub to i64))
  ret i64 %r
}

define internal i64 @fail.mul() noinline {
  %r = call i64 @rt_panic_train(i64 ptrtoint (ptr @m.mul to i64))
  ret i64 %r
}

define internal i64 @fail.div0() noinline {
  %r = call i64 @rt_panic_train(i64 ptrtoint (ptr @m.div0 to i64))
  ret i64 %r
}

define internal i64 @fail.divo() noinline {
  %r = call i64 @rt_panic_train(i64 ptrtoint (ptr @m.divo to i64))
  ret i64 %r
}

define internal i64 @fail.rem0() noinline {
  %r = call i64 @rt_panic_train(i64 ptrtoint (ptr @m.rem0 to i64))
  ret i64 %r
}

define internal i64 @fail.remo() noinline {
  %r = call i64 @rt_panic_train(i64 ptrtoint (ptr @m.remo to i64))
  ret i64 %r
}

define internal i64 @fail.uni() noinline {
  %r = call i64 @rt_panic_train(i64 ptrtoint (ptr @m.uni to i64))
  ret i64 %r
}

define internal i64 @fail.range() noinline {
  %r = call i64 @rt_panic_train(i64 ptrtoint (ptr @m.range to i64))
  ret i64 %r
}

define internal i64 @fail.u64() noinline {
  %r = call i64 @rt_panic_train(i64 ptrtoint (ptr @m.u64 to i64))
  ret i64 %r
}

define i64 @rt_add(i64 %a, i64 %b) {
  %p = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a, i64 %b)
  %o = extractvalue {i64, i1} %p, 1
  br i1 %o, label %bad, label %ok
bad:
  %f = call i64 @fail.add()
  ret i64 %f
ok:
  %r = extractvalue {i64, i1} %p, 0
  ret i64 %r
}

define i64 @rt_sub(i64 %a, i64 %b) {
  %p = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %a, i64 %b)
  %o = extractvalue {i64, i1} %p, 1
  br i1 %o, label %bad, label %ok
bad:
  %f = call i64 @fail.sub()
  ret i64 %f
ok:
  %r = extractvalue {i64, i1} %p, 0
  ret i64 %r
}

define i64 @rt_mul(i64 %a, i64 %b) {
  %p = call {i64, i1} @llvm.smul.with.overflow.i64(i64 %a, i64 %b)
  %o = extractvalue {i64, i1} %p, 1
  br i1 %o, label %bad, label %ok
bad:
  %f = call i64 @fail.mul()
  ret i64 %f
ok:
  %r = extractvalue {i64, i1} %p, 0
  ret i64 %r
}

define i64 @rt_uadd(i64 %a, i64 %b) {
  %p = call {i64, i1} @llvm.uadd.with.overflow.i64(i64 %a, i64 %b)
  %o = extractvalue {i64, i1} %p, 1
  br i1 %o, label %bad, label %ok
bad:
  %f = call i64 @fail.add()
  ret i64 %f
ok:
  %r = extractvalue {i64, i1} %p, 0
  ret i64 %r
}

define i64 @rt_usub(i64 %a, i64 %b) {
  %p = call {i64, i1} @llvm.usub.with.overflow.i64(i64 %a, i64 %b)
  %o = extractvalue {i64, i1} %p, 1
  br i1 %o, label %bad, label %ok
bad:
  %f = call i64 @fail.sub()
  ret i64 %f
ok:
  %r = extractvalue {i64, i1} %p, 0
  ret i64 %r
}

define i64 @rt_umul(i64 %a, i64 %b) {
  %p = call {i64, i1} @llvm.umul.with.overflow.i64(i64 %a, i64 %b)
  %o = extractvalue {i64, i1} %p, 1
  br i1 %o, label %bad, label %ok
bad:
  %f = call i64 @fail.mul()
  ret i64 %f
ok:
  %r = extractvalue {i64, i1} %p, 0
  ret i64 %r
}

define i64 @rt_quotient(i64 %a, i64 %b) {
  %z = icmp eq i64 %b, 0
  br i1 %z, label %zero, label %nonzero
zero:
  %f0 = call i64 @fail.div0()
  ret i64 %f0
nonzero:
  %m = icmp eq i64 %a, -9223372036854775808
  %n = icmp eq i64 %b, -1
  %both = and i1 %m, %n
  br i1 %both, label %over, label %ok
over:
  %f1 = call i64 @fail.divo()
  ret i64 %f1
ok:
  %r = sdiv i64 %a, %b
  ret i64 %r
}

define i64 @rt_remainder_train(i64 %a, i64 %b) {
  %z = icmp eq i64 %b, 0
  br i1 %z, label %zero, label %nonzero
zero:
  %f0 = call i64 @fail.rem0()
  ret i64 %f0
nonzero:
  %m = icmp eq i64 %a, -9223372036854775808
  %n = icmp eq i64 %b, -1
  %both = and i1 %m, %n
  br i1 %both, label %over, label %ok
over:
  %f1 = call i64 @fail.remo()
  ret i64 %f1
ok:
  %r = srem i64 %a, %b
  ret i64 %r
}

define i64 @rt_w_min(i64 %w) {
  switch i64 %w, label %other [ i64 4, label %a  i64 5, label %b  i64 6, label %c  i64 7, label %d ]
a:
  ret i64 -128
b:
  ret i64 -32768
c:
  ret i64 -2147483648
d:
  ret i64 -9223372036854775808
other:
  ret i64 0
}

define i64 @rt_w_max(i64 %w) {
  switch i64 %w, label %other [ i64 4, label %a  i64 5, label %b  i64 6, label %c  i64 7, label %d
                                i64 8, label %e  i64 9, label %f  i64 10, label %g ]
a:
  ret i64 127
b:
  ret i64 32767
c:
  ret i64 2147483647
d:
  ret i64 9223372036854775807
e:
  ret i64 255
f:
  ret i64 65535
g:
  ret i64 4294967295
other:
  ret i64 -1
}

; Panic with `fail` unless w_min(w) <= r <= w_max(w) (signed).

define i64 @rt_wadd(i64 %a, i64 %b, i64 %w) {
  switch i64 %w, label %narrow [ i64 7, label %wide  i64 11, label %unsigned ]
wide:
  %s = call i64 @rt_add(i64 %a, i64 %b)
  ret i64 %s
unsigned:
  %u = call i64 @rt_uadd(i64 %a, i64 %b)
  ret i64 %u
narrow:
  %r = add i64 %a, %b
  %lo = call i64 @rt_w_min(i64 %w)
  %hi = call i64 @rt_w_max(i64 %w)
  %below = icmp slt i64 %r, %lo
  %above = icmp sgt i64 %r, %hi
  %out = or i1 %below, %above
  br i1 %out, label %bad, label %ok
bad:
  %f = call i64 @fail.add()
  ret i64 %f
ok:
  ret i64 %r
}

define i64 @rt_wsub(i64 %a, i64 %b, i64 %w) {
  switch i64 %w, label %narrow [ i64 7, label %wide  i64 11, label %unsigned ]
wide:
  %s = call i64 @rt_sub(i64 %a, i64 %b)
  ret i64 %s
unsigned:
  %u = call i64 @rt_usub(i64 %a, i64 %b)
  ret i64 %u
narrow:
  %r = sub i64 %a, %b
  %lo = call i64 @rt_w_min(i64 %w)
  %hi = call i64 @rt_w_max(i64 %w)
  %below = icmp slt i64 %r, %lo
  %above = icmp sgt i64 %r, %hi
  %out = or i1 %below, %above
  br i1 %out, label %bad, label %ok
bad:
  %f = call i64 @fail.sub()
  ret i64 %f
ok:
  ret i64 %r
}

define i64 @rt_wmul(i64 %a, i64 %b, i64 %w) {
  switch i64 %w, label %narrow [ i64 7, label %wide  i64 11, label %unsigned ]
wide:
  %s = call i64 @rt_mul(i64 %a, i64 %b)
  ret i64 %s
unsigned:
  %u = call i64 @rt_umul(i64 %a, i64 %b)
  ret i64 %u
narrow:
  ; Operands fit 32 bits, so the 64-bit product is exact either way.
  %r = mul i64 %a, %b
  %hi = call i64 @rt_w_max(i64 %w)
  %isu = icmp sge i64 %w, 8
  br i1 %isu, label %ucheck, label %scheck
ucheck:
  %uabove = icmp ugt i64 %r, %hi
  br i1 %uabove, label %bad, label %ok
scheck:
  %lo = call i64 @rt_w_min(i64 %w)
  %below = icmp slt i64 %r, %lo
  %above = icmp sgt i64 %r, %hi
  %out = or i1 %below, %above
  br i1 %out, label %bad, label %ok
bad:
  %f = call i64 @fail.mul()
  ret i64 %f
ok:
  ret i64 %r
}

define i64 @rt_wquotient(i64 %a, i64 %b, i64 %w) {
  %z = icmp eq i64 %b, 0
  br i1 %z, label %zero, label %nonzero
zero:
  %f0 = call i64 @fail.div0()
  ret i64 %f0
nonzero:
  %isu = icmp eq i64 %w, 11
  br i1 %isu, label %unsigned, label %signed
unsigned:
  %u = udiv i64 %a, %b
  ret i64 %u
signed:
  %lo = call i64 @rt_w_min(i64 %w)
  %m = icmp eq i64 %a, %lo
  %n = icmp eq i64 %b, -1
  %s = icmp sle i64 %w, 7
  %mn = and i1 %m, %n
  %all = and i1 %mn, %s
  br i1 %all, label %over, label %ok
over:
  %f1 = call i64 @fail.divo()
  ret i64 %f1
ok:
  %r = sdiv i64 %a, %b
  ret i64 %r
}

define i64 @rt_wremainder(i64 %a, i64 %b, i64 %w) {
  %z = icmp eq i64 %b, 0
  br i1 %z, label %zero, label %nonzero
zero:
  %f0 = call i64 @fail.rem0()
  ret i64 %f0
nonzero:
  %isu = icmp eq i64 %w, 11
  br i1 %isu, label %unsigned, label %signed
unsigned:
  %u = urem i64 %a, %b
  ret i64 %u
signed:
  %lo = call i64 @rt_w_min(i64 %w)
  %m = icmp eq i64 %a, %lo
  %n = icmp eq i64 %b, -1
  %s = icmp sle i64 %w, 7
  %mn = and i1 %m, %n
  %all = and i1 %mn, %s
  br i1 %all, label %over, label %ok
over:
  %f1 = call i64 @fail.remo()
  ret i64 %f1
ok:
  %r = srem i64 %a, %b
  ret i64 %r
}

define i64 @rt_wless(i64 %a, i64 %b, i64 %w) {
  %isu = icmp eq i64 %w, 11
  %x = icmp ult i64 %a, %b
  %y = icmp slt i64 %a, %b
  %c = select i1 %isu, i1 %x, i1 %y
  %r = zext i1 %c to i64
  ret i64 %r
}

define i64 @rt_wless_eq(i64 %a, i64 %b, i64 %w) {
  %isu = icmp eq i64 %w, 11
  %x = icmp ule i64 %a, %b
  %y = icmp sle i64 %a, %b
  %c = select i1 %isu, i1 %x, i1 %y
  %r = zext i1 %c to i64
  ret i64 %r
}

; Checked `as`. `from` and `to` are width codes, plus 1 for bool and 2 for
; char (both held as small non-negative values).
define i64 @rt_wconvert(i64 %v, i64 %from, i64 %to) {
  %tochar = icmp eq i64 %to, 2
  br i1 %tochar, label %char, label %notchar
char:
  %fromu8 = icmp eq i64 %from, 8
  br i1 %fromu8, label %ok, label %scalar
scalar:
  %big = icmp ugt i64 %v, 1114111
  %s1 = icmp uge i64 %v, 55296
  %s2 = icmp ult i64 %v, 57344
  %sur = and i1 %s1, %s2
  %badc = or i1 %big, %sur
  br i1 %badc, label %failuni, label %ok
failuni:
  %f0 = call i64 @fail.uni()
  ret i64 %f0
notchar:
  %fromu64 = icmp eq i64 %from, 11
  br i1 %fromu64, label %fromwide, label %notfromwide
fromwide:
  %tou64a = icmp eq i64 %to, 11
  br i1 %tou64a, label %ok, label %narrowing
narrowing:
  %hi0 = call i64 @rt_w_max(i64 %to)
  %over0 = icmp ugt i64 %v, %hi0
  br i1 %over0, label %failrange, label %ok
notfromwide:
  %tou64 = icmp eq i64 %to, 11
  br i1 %tou64, label %towide, label %general
towide:
  %neg = icmp slt i64 %v, 0
  br i1 %neg, label %failu64, label %ok
failu64:
  %f1 = call i64 @fail.u64()
  ret i64 %f1
general:
  %lo = call i64 @rt_w_min(i64 %to)
  %hi = call i64 @rt_w_max(i64 %to)
  %below = icmp slt i64 %v, %lo
  %above = icmp sgt i64 %v, %hi
  %out = or i1 %below, %above
  br i1 %out, label %failrange, label %ok
failrange:
  %f2 = call i64 @fail.range()
  ret i64 %f2
ok:
  ret i64 %v
}
