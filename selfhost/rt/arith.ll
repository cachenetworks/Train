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
@m.r4 = private unnamed_addr constant [47 x i8] c"value out of range for `i8` in `as` conversion\00"
@m.r5 = private unnamed_addr constant [48 x i8] c"value out of range for `i16` in `as` conversion\00"
@m.r6 = private unnamed_addr constant [48 x i8] c"value out of range for `i32` in `as` conversion\00"
@m.r7 = private unnamed_addr constant [48 x i8] c"value out of range for `i64` in `as` conversion\00"
@m.r8 = private unnamed_addr constant [47 x i8] c"value out of range for `u8` in `as` conversion\00"
@m.r9 = private unnamed_addr constant [48 x i8] c"value out of range for `u16` in `as` conversion\00"
@m.r10 = private unnamed_addr constant [48 x i8] c"value out of range for `u32` in `as` conversion\00"
@m.r11 = private unnamed_addr constant [48 x i8] c"value out of range for `u64` in `as` conversion\00"
@m.neg = private unnamed_addr constant [32 x i8] c"attempt to negate with overflow\00"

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

; The conversion's target width code names its message, as in trainc.
define internal i64 @fail.range(i64 %to) noinline {
  switch i64 %to, label %t7 [ i64 4, label %t4  i64 5, label %t5  i64 6, label %t6  i64 7, label %t7  i64 8, label %t8  i64 9, label %t9  i64 10, label %t10  i64 11, label %t11  ]
t4:
  br label %done
t5:
  br label %done
t6:
  br label %done
t7:
  br label %done
t8:
  br label %done
t9:
  br label %done
t10:
  br label %done
t11:
  br label %done
done:
  %p = phi i64 [ ptrtoint (ptr @m.r4 to i64), %t4 ], [ ptrtoint (ptr @m.r5 to i64), %t5 ], [ ptrtoint (ptr @m.r6 to i64), %t6 ], [ ptrtoint (ptr @m.r7 to i64), %t7 ], [ ptrtoint (ptr @m.r8 to i64), %t8 ], [ ptrtoint (ptr @m.r9 to i64), %t9 ], [ ptrtoint (ptr @m.r10 to i64), %t10 ], [ ptrtoint (ptr @m.r11 to i64), %t11 ]
  %r = call i64 @rt_panic_train(i64 %p)
  ret i64 %r
}

define internal i64 @fail.neg() noinline {
  %r = call i64 @rt_panic_train(i64 ptrtoint (ptr @m.neg to i64))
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
  %f1 = call i64 @fail.range(i64 %to)
  ret i64 %f1
general:
  %lo = call i64 @rt_w_min(i64 %to)
  %hi = call i64 @rt_w_max(i64 %to)
  %below = icmp slt i64 %v, %lo
  %above = icmp sgt i64 %v, %hi
  %out = or i1 %below, %above
  br i1 %out, label %failrange, label %ok
failrange:
  %f2 = call i64 @fail.range(i64 %to)
  ret i64 %f2
ok:
  ret i64 %v
}

; Checked negation: only the narrowest value of a signed width has no negative.
define i64 @rt_wneg(i64 %a, i64 %w) {
  %lo = call i64 @rt_w_min(i64 %w)
  %bad = icmp eq i64 %a, %lo
  br i1 %bad, label %fail, label %ok
fail:
  %f = call i64 @fail.neg()
  ret i64 %f
ok:
  %r = sub i64 0, %a
  ret i64 %r
}

; Checked `as` from a float to an integer. `bits` is the float's bit pattern
; (an f32 in the low 32 bits), `from` is 12 for f32 or 13 for f64 and `to` is
; the integer width code. As in trainc the value must lie in the target's
; range once truncated toward zero (a signed target needs lo <= x < hi, an
; unsigned one -1 < x < hi); NaN fails and panics with the target's message.
define i64 @rt_ftoi(i64 %bits, i64 %from, i64 %to) {
  %single = icmp eq i64 %from, 12
  br i1 %single, label %f32, label %f64
f32:
  %lo32 = trunc i64 %bits to i32
  %f = bitcast i32 %lo32 to float
  %wide = fpext float %f to double
  br label %go
f64:
  %d = bitcast i64 %bits to double
  br label %go
go:
  %x = phi double [ %wide, %f32 ], [ %d, %f64 ]
  %hi = call double @ftoi.hi(i64 %to)
  %signed = icmp ule i64 %to, 7
  %lo = select i1 %signed, double 0.0, double -1.0
  %lo2 = call double @ftoi.lo(i64 %to)
  %lob = select i1 %signed, double %lo2, double %lo
  %ge = fcmp oge double %x, %lob
  %gt = fcmp ogt double %x, %lob
  %above = select i1 %signed, i1 %ge, i1 %gt
  %below = fcmp olt double %x, %hi
  %ok = and i1 %above, %below
  br i1 %ok, label %conv, label %fail
fail:
  %f0 = call i64 @fail.range(i64 %to)
  ret i64 %f0
conv:
  br i1 %signed, label %sconv, label %uconv
sconv:
  %si = fptosi double %x to i64
  ret i64 %si
uconv:
  %ui = fptoui double %x to i64
  ret i64 %ui
}

; 2^(bits-1) for a signed width, 2^bits for an unsigned one.
define internal double @ftoi.hi(i64 %to) {
  switch i64 %to, label %d [ i64 4, label %a  i64 5, label %b  i64 6, label %c  i64 8, label %e
                             i64 9, label %f  i64 10, label %g  i64 11, label %h ]
a:
  ret double 128.0
b:
  ret double 32768.0
c:
  ret double 2147483648.0
e:
  ret double 256.0
f:
  ret double 65536.0
g:
  ret double 4294967296.0
h:
  ret double 18446744073709551616.0
d:
  ret double 9223372036854775808.0
}

; -2^(bits-1) for a signed width.
define internal double @ftoi.lo(i64 %to) {
  switch i64 %to, label %d [ i64 4, label %a  i64 5, label %b  i64 6, label %c ]
a:
  ret double -128.0
b:
  ret double -32768.0
c:
  ret double -2147483648.0
d:
  ret double -9223372036854775808.0
}

; ---- float formatting support ---------------------------------------------
; Floats are bit patterns in an i64. Printing (rt.carriage, push_float) finds
; the shortest "%.Ng" that reads back as the same value, as trainc does; these
; are the pieces Train cannot express.

declare double @strtod(ptr, ptr)

; 0 for an ordinary number, 1 for NaN, 2 for +inf, 3 for -inf.
define i64 @tr_fclass(i64 %bits) {
  %x = bitcast i64 %bits to double
  %nan = fcmp uno double %x, %x
  br i1 %nan, label %isnan, label %notnan
isnan:
  ret i64 1
notnan:
  %pinf = fcmp oeq double %x, 0x7FF0000000000000
  br i1 %pinf, label %ispinf, label %notpinf
ispinf:
  ret i64 2
notpinf:
  %ninf = fcmp oeq double %x, 0xFFF0000000000000
  %r = select i1 %ninf, i64 3, i64 0
  ret i64 %r
}

; The bits of the double equal to the f32 whose bits are the low 32 of `bits`.
define i64 @tr_fwiden(i64 %bits) {
  %lo = trunc i64 %bits to i32
  %f = bitcast i32 %lo to float
  %d = fpext float %f to double
  %r = bitcast double %d to i64
  ret i64 %r
}

; The double `strtod` reads from the NUL-terminated text at `addr`.
define i64 @tr_strtod(i64 %addr) {
  %p = inttoptr i64 %addr to ptr
  %d = call double @strtod(ptr %p, ptr null)
  %r = bitcast double %d to i64
  ret i64 %r
}

; Do two doubles read back the same, as f32s when `single` is nonzero?
define i64 @tr_fsame(i64 %a, i64 %b, i64 %single) {
  %x = bitcast i64 %a to double
  %y = bitcast i64 %b to double
  %x32 = fptrunc double %x to float
  %y32 = fptrunc double %y to float
  %s64 = fcmp oeq double %x, %y
  %s32 = fcmp oeq float %x32, %y32
  %one = icmp ne i64 %single, 0
  %same = select i1 %one, i1 %s32, i1 %s64
  %r = zext i1 %same to i64
  ret i64 %r
}
