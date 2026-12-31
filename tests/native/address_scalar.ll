define i64 @address_scalar(i64 %idx, i64 %other) {
entry:
  %a = alloca [8 x i8]
  %b = alloca [8 x i16]
  %c = alloca [8 x i32]
  %d = alloca [8 x i64]
  %e = alloca [8 x [3 x i64]]
  %ab = getelementptr [8 x i8], ptr %a, i64 0, i64 4
  %bb = getelementptr [8 x i16], ptr %b, i64 0, i64 4
  %cb = getelementptr [8 x i32], ptr %c, i64 0, i64 4
  %db = getelementptr [8 x i64], ptr %d, i64 0, i64 4
  %eb = getelementptr [8 x [3 x i64]], ptr %e, i64 0, i64 4
  %i8 = trunc i64 %idx to i8
  %i16 = trunc i64 %idx to i16
  %i32 = trunc i64 %idx to i32
  %ap = getelementptr i8, ptr %ab, i8 %i8
  %bp = getelementptr i16, ptr %bb, i16 %i16
  %cp = getelementptr i32, ptr %cb, i32 %i32
  %dp = getelementptr i64, ptr %db, i64 %idx
  %ep = getelementptr [3 x i64], ptr %eb, i64 %idx, i64 1
  %a0 = ptrtoint ptr %ab to i64
  %a1 = ptrtoint ptr %ap to i64
  %b0 = ptrtoint ptr %bb to i64
  %b1 = ptrtoint ptr %bp to i64
  %c0 = ptrtoint ptr %cb to i64
  %c1 = ptrtoint ptr %cp to i64
  %d0 = ptrtoint ptr %db to i64
  %d1 = ptrtoint ptr %dp to i64
  %e0 = ptrtoint ptr %eb to i64
  %e1 = ptrtoint ptr %ep to i64
  %da = sub i64 %a1, %a0
  %dbb = sub i64 %b1, %b0
  %dc = sub i64 %c1, %c0
  %dd = sub i64 %d1, %d0
  %de = sub i64 %e1, %e0
  %wantb = mul i64 %idx, 2
  %wantc = mul i64 %idx, 4
  %wantd = mul i64 %idx, 8
  %we0 = mul i64 %idx, 24
  %wante = add i64 %we0, 8
  %ok1 = icmp eq i64 %da, %idx
  %ok2 = icmp eq i64 %dbb, %wantb
  %ok3 = icmp eq i64 %dc, %wantc
  %ok4 = icmp eq i64 %dd, %wantd
  %ok5 = icmp eq i64 %de, %wante
  %ok12 = and i1 %ok1, %ok2
  %ok34 = and i1 %ok3, %ok4
  %ok1234 = and i1 %ok12, %ok34
  %good = and i1 %ok1234, %ok5
  br i1 %good, label %inside, label %bad
bad:
  ret i64 -1
inside:
  store i8 -48, ptr %ap
  store i16 -300, ptr %bp
  store i32 900, ptr %cp
  store i64 40, ptr %dp
  store i64 16, ptr %ep
  %an = load i8, ptr %ap
  %bn = load i16, ptr %bp
  %cn = load i32, ptr %cp
  %dn = load i64, ptr %dp
  %en = load i64, ptr %ep
  %sh1 = ashr i8 %an, 3
  %sh2 = lshr i16 %bn, 8
  %sh3 = ashr i32 %cn, 3
  %sh4 = shl i64 %dn, 1
  %as = sext i8 %sh1 to i64
  %bs = zext i16 %sh2 to i64
  %cs = sext i32 %sh3 to i64
  %f1 = icmp slt i8 %an, 0
  %f2 = icmp sgt i64 %other, 10
  %f3 = icmp eq i64 %idx, -2
  %s1 = select i1 %f1, i64 %as, i64 %bs
  %s2 = select i1 %f2, i64 %sh4, i64 %dn
  %s3 = select i1 %f3, i64 %en, i64 %other
  %u1 = zext i1 %f1 to i64
  %u2 = zext i1 %f2 to i64
  %u3 = zext i1 %f3 to i64
  %sum1 = add i64 %s1, %s2
  %sum2 = add i64 %sum1, %s3
  %sum3 = add i64 %sum2, %cs
  %sum4 = add i64 %sum3, %u1
  %sum5 = add i64 %sum4, %u2
  %sum6 = add i64 %sum5, %u3
  ret i64 %sum6
}
