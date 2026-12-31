@tls_tag = internal thread_local global i64 zeroinitializer
@tls_words = internal thread_local global [16 x i64] zeroinitializer
@tls_b = internal thread_local global [8 x i8] zeroinitializer
@tls_h = internal thread_local global [8 x i16] zeroinitializer
@tls_w = internal thread_local global [8 x i32] zeroinitializer

define i64 @tls_escape(ptr %p) noinline {
entry:
  %v = load i64, ptr %p
  ret i64 %v
}

define i64 @tls_address_check(i64 %seed, i64 %idx) {
entry:
  %prior = load i64, ptr @tls_tag
  store i64 %seed, ptr @tls_tag
  %a = getelementptr [16 x i64], ptr @tls_words, i64 0, i64 2
  %b = getelementptr i64, ptr %a, i64 -1
  store i64 %seed, ptr %a
  store i64 42, ptr %b
  %p = getelementptr [16 x i64], ptr @tls_words, i64 0, i64 %idx
  %picked = load i64, ptr %p
  %want = icmp eq i64 %idx, 2
  %expect = select i1 %want, i64 %seed, i64 42
  %ok1 = icmp eq i64 %picked, %expect
  %actual = call i64 @tls_escape(ptr %a)
  %ok2 = icmp eq i64 %actual, %seed
  %ia = ptrtoint ptr %a to i64
  %ib = ptrtoint ptr %b to i64
  %diff = sub i64 %ia, %ib
  %ok3 = icmp eq i64 %diff, 8
  %pb = getelementptr [8 x i8], ptr @tls_b, i64 0, i64 3
  %ph = getelementptr [8 x i16], ptr @tls_h, i64 0, i64 3
  %pw = getelementptr [8 x i32], ptr @tls_w, i64 0, i64 3
  store i8 -7, ptr %pb
  store i16 -1234, ptr %ph
  store i32 -765432, ptr %pw
  %bval = load i8, ptr %pb
  %hval = load i16, ptr %ph
  %wval = load i32, ptr %pw
  %bc = icmp eq i8 %bval, -7
  %hc = icmp eq i16 %hval, -1234
  %wc = icmp eq i32 %wval, -765432
  %ok4 = and i1 %bc, %hc
  %ok5 = and i1 %ok4, %wc
  %whole = load [16 x i64], ptr @tls_words
  %temp = alloca [16 x i64]
  store [16 x i64] %whole, ptr %temp
  %at = getelementptr [16 x i64], ptr %temp, i64 0, i64 2
  %copied = load i64, ptr %at
  %ok6 = icmp eq i64 %copied, %seed
  %tag = load i64, ptr @tls_tag
  %ok7 = icmp eq i64 %tag, %seed
  %all1 = and i1 %ok1, %ok2
  %all2 = and i1 %ok3, %ok5
  %all3 = and i1 %ok6, %ok7
  %all4 = and i1 %all1, %all2
  %all = and i1 %all3, %all4
  %result = select i1 %all, i64 %prior, i64 -1
  ret i64 %result
}
