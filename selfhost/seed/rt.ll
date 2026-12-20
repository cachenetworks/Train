declare i64 @rt_wadd(i64, i64, i64)
declare i64 @rt_wsub(i64, i64, i64)
declare i64 @rt_wmul(i64, i64, i64)
declare i64 @rt_wquotient(i64, i64, i64)
declare i64 @rt_wremainder(i64, i64, i64)
declare i64 @rt_wless(i64, i64, i64)
declare i64 @rt_wless_eq(i64, i64, i64)
declare i64 @rt_wconvert(i64, i64, i64)
declare i64 @rt_wneg(i64, i64)
declare i64 @rt_ftoi(i64, i64, i64)
define internal i64 @cp_elem(i64 %ek, i64 %w) {
entry:
  switch i64 %ek, label %cdef [ ]
cdef:
  %cisf = icmp uge i64 %ek, 500000
  br i1 %cisf, label %cfn, label %cword
cfn:
  %cfr = call i64 @rt_fn_copy(i64 %w)
  ret i64 %cfr
cword:
  ret i64 %w
}
define internal void @dr_elem(i64 %ek, i64 %w) {
entry:
  switch i64 %ek, label %ddef [ ]
ddef:
  %disf = icmp uge i64 %ek, 500000
  br i1 %disf, label %dfn, label %dword
dfn:
  call i64 @rt_fn_free(i64 %w)
  ret void
dword:
  ret void
}
declare i64 @tr_state()
declare i64 @tr_peek8(i64)
declare void @tr_poke8(i64, i64)
declare i64 @tr_peek64(i64)
declare void @tr_poke64(i64, i64)
declare i64 @tr_call2(i64, i64, i64)
declare void @tr_call2v(i64, i64, i64)
declare i64 @tr_udiv10(i64)
declare i64 @tr_urem10(i64)
declare void @tr_err(i64)
declare i64 @tr_stats_wanted()
declare void @tr_at_exit()
declare i64 @tr_fclass(i64)
declare i64 @tr_fwiden(i64)
declare i64 @tr_fmt_g(i64, i64, i64, i64)
declare i64 @tr_strtod(i64)
declare i64 @tr_fsame(i64, i64, i64)
declare i64 @tr_shared()
declare void @tr_panic_enter()
declare void @tr_sync_init()
declare i64 @tr_thread_start(i64, i64)
declare i64 @tr_thread_join(i64)
declare void @tr_lock()
declare void @tr_unlock()
declare void @tr_wake()
declare i64 @tr_wait()
declare i64 @malloc(i64)
declare i64 @realloc(i64, i64)
declare void @free(i64)
declare i64 @memcpy(i64, i64, i64)
declare i32 @memcmp(i64, i64, i64)
declare i32 @putchar(i32)
declare void @exit(i32)
define i64 @rt_peek8(i64 %a40) {
entry:
  %t121 = alloca i64
  %t123 = alloca i64
  %t127 = alloca i64
  store i64 %a40, ptr %t121
  %r122 = load i64, ptr %t121
  store i64 %r122, ptr %t123
  %r124 = load i64, ptr %t123
  %r125 = load i64, ptr %t123
  %r126 = call i64 @tr_peek8(i64 %r125)
  store i64 %r126, ptr %t127
  %r128 = load i64, ptr %t127
  ret i64 %r128
}
define i64 @rt_poke8(i64 %a41,i64 %a42) {
entry:
  %t129 = alloca i64
  %t130 = alloca i64
  %t132 = alloca i64
  %t135 = alloca i64
  store i64 %a41, ptr %t129
  store i64 %a42, ptr %t130
  %r131 = load i64, ptr %t129
  store i64 %r131, ptr %t132
  %r133 = load i64, ptr %t132
  %r134 = load i64, ptr %t130
  store i64 %r134, ptr %t135
  %r136 = load i64, ptr %t135
  %r137 = load i64, ptr %t132
  %r138 = load i64, ptr %t135
  call void @tr_poke8(i64 %r137, i64 %r138)
  ret i64 0
}
define i64 @rt_peek(i64 %a43) {
entry:
  %t139 = alloca i64
  %t141 = alloca i64
  %t145 = alloca i64
  store i64 %a43, ptr %t139
  %r140 = load i64, ptr %t139
  store i64 %r140, ptr %t141
  %r142 = load i64, ptr %t141
  %r143 = load i64, ptr %t141
  %r144 = call i64 @tr_peek64(i64 %r143)
  store i64 %r144, ptr %t145
  %r146 = load i64, ptr %t145
  ret i64 %r146
}
define i64 @rt_poke(i64 %a44,i64 %a45) {
entry:
  %t147 = alloca i64
  %t148 = alloca i64
  %t150 = alloca i64
  %t153 = alloca i64
  store i64 %a44, ptr %t147
  store i64 %a45, ptr %t148
  %r149 = load i64, ptr %t147
  store i64 %r149, ptr %t150
  %r151 = load i64, ptr %t150
  %r152 = load i64, ptr %t148
  store i64 %r152, ptr %t153
  %r154 = load i64, ptr %t153
  %r155 = load i64, ptr %t150
  %r156 = load i64, ptr %t153
  call void @tr_poke64(i64 %r155, i64 %r156)
  ret i64 0
}
define i64 @rt_err(i64 %a46) {
entry:
  %t157 = alloca i64
  %t159 = alloca i64
  store i64 %a46, ptr %t157
  %r158 = load i64, ptr %t157
  store i64 %r158, ptr %t159
  %r160 = load i64, ptr %t159
  %r161 = load i64, ptr %t159
  call void @tr_err(i64 %r161)
  ret i64 0
}
define i64 @rt_quit(i64 %a47) {
entry:
  %t162 = alloca i64
  %t164 = alloca i64
  store i64 %a47, ptr %t162
  %r163 = load i64, ptr %t162
  store i64 %r163, ptr %t164
  %r165 = load i64, ptr %t164
  %r166 = load i64, ptr %t164
  %r167 = trunc i64 %r166 to i32
  call void @exit(i32 %r167)
  ret i64 0
}
define i64 @rt_out(i64 %a48) {
entry:
  %t168 = alloca i64
  %t170 = alloca i64
  %t173 = alloca i64
  %t179 = alloca i64
  %t181 = alloca i64
  %t183 = alloca i64
  %t184 = alloca i64
  %t189 = alloca i64
  %t196 = alloca i64
  %t199 = alloca i64
  %t192 = alloca i64
  store i64 %a48, ptr %t168
  %r169 = load i64, ptr %t168
  store i64 %r169, ptr %t170
  %r171 = load i64, ptr %t170
  %r172 = call i64 @rt_wconvert(i64 %r171, i64 7, i64 6)
  store i64 %r172, ptr %t173
  %r174 = load i64, ptr %t173
  %r175 = load i64, ptr %t173
  %r176 = trunc i64 %r175 to i32
  %r177 = call i32 @putchar(i32 %r176)
  %r178 = sext i32 %r177 to i64
  store i64 %r178, ptr %t179
  %r180 = load i64, ptr %t179
  store i64 %r180, ptr %t181
  %r182 = load i64, ptr %t181
  store i64 %r182, ptr %t183
  store i64 0, ptr %t184
  %r185 = load i64, ptr %t183
  %r186 = load i64, ptr %t184
  %r187 = icmp slt i64 %r185, %r186
  %r188 = zext i1 %r187 to i64
  store i64 %r188, ptr %t189
  %r190 = load i64, ptr %t189
  %r191 = icmp ne i64 %r190, 0
  store i64 zeroinitializer, ptr %t192
  br i1 %r191, label %L193, label %L195
L193:
  store i64 102, ptr %t196
  %r197 = load i64, ptr %t196
  %r198 = call i64 @rt_quit(i64 %r197)
  store i64 %r198, ptr %t199
  store i64 0, ptr %t192
  br label %L195
L195:
  %r200 = load i64, ptr %t192
  ret i64 %r200
}
define i64 @rt_st(i64 %a49) {
entry:
  %t201 = alloca i64
  %t203 = alloca i64
  %t205 = alloca i64
  %t207 = alloca i64
  %t209 = alloca i64
  %t210 = alloca i64
  %t214 = alloca i64
  %t218 = alloca i64
  %t221 = alloca i64
  store i64 %a49, ptr %t201
  %r202 = call i64 @tr_state()
  store i64 %r202, ptr %t203
  %r204 = load i64, ptr %t203
  store i64 %r204, ptr %t205
  %r206 = load i64, ptr %t205
  store i64 %r206, ptr %t207
  %r208 = load i64, ptr %t201
  store i64 %r208, ptr %t209
  store i64 8, ptr %t210
  %r211 = load i64, ptr %t209
  %r212 = load i64, ptr %t210
  %r213 = call i64 @rt_wmul(i64 %r211, i64 %r212, i64 7)
  store i64 %r213, ptr %t214
  %r215 = load i64, ptr %t207
  %r216 = load i64, ptr %t214
  %r217 = call i64 @rt_wadd(i64 %r215, i64 %r216, i64 7)
  store i64 %r217, ptr %t218
  %r219 = load i64, ptr %t218
  %r220 = call i64 @rt_peek(i64 %r219)
  store i64 %r220, ptr %t221
  %r222 = load i64, ptr %t221
  ret i64 %r222
}
define i64 @rt_set_st(i64 %a50,i64 %a51) {
entry:
  %t223 = alloca i64
  %t224 = alloca i64
  %t226 = alloca i64
  %t228 = alloca i64
  %t230 = alloca i64
  %t232 = alloca i64
  %t233 = alloca i64
  %t237 = alloca i64
  %t241 = alloca i64
  %t244 = alloca i64
  %t247 = alloca i64
  store i64 %a50, ptr %t223
  store i64 %a51, ptr %t224
  %r225 = call i64 @tr_state()
  store i64 %r225, ptr %t226
  %r227 = load i64, ptr %t226
  store i64 %r227, ptr %t228
  %r229 = load i64, ptr %t228
  store i64 %r229, ptr %t230
  %r231 = load i64, ptr %t223
  store i64 %r231, ptr %t232
  store i64 8, ptr %t233
  %r234 = load i64, ptr %t232
  %r235 = load i64, ptr %t233
  %r236 = call i64 @rt_wmul(i64 %r234, i64 %r235, i64 7)
  store i64 %r236, ptr %t237
  %r238 = load i64, ptr %t230
  %r239 = load i64, ptr %t237
  %r240 = call i64 @rt_wadd(i64 %r238, i64 %r239, i64 7)
  store i64 %r240, ptr %t241
  %r242 = load i64, ptr %t241
  %r243 = load i64, ptr %t224
  store i64 %r243, ptr %t244
  %r245 = load i64, ptr %t244
  %r246 = call i64 @rt_poke(i64 %r242,i64 %r245)
  store i64 %r246, ptr %t247
  ret i64 0
}
define i64 @rt_m_alloc() {
entry:
  %t248 = alloca i64
  %t251 = alloca i64
  %t252 = alloca i64
  %t255 = alloca i64
  %t256 = alloca i64
  %t259 = alloca i64
  %t260 = alloca i64
  %t263 = alloca i64
  %t264 = alloca i64
  %t267 = alloca i64
  %t268 = alloca i64
  %t271 = alloca i64
  %t272 = alloca i64
  %t275 = alloca i64
  %t276 = alloca i64
  %t279 = alloca i64
  %t280 = alloca i64
  %t283 = alloca i64
  %t284 = alloca i64
  %t287 = alloca i64
  %t288 = alloca i64
  %t291 = alloca i64
  %t292 = alloca i64
  %t295 = alloca i64
  %t296 = alloca i64
  %t299 = alloca i64
  %t300 = alloca i64
  %t303 = alloca i64
  %t304 = alloca i64
  %t307 = alloca i64
  %t308 = alloca i64
  %t311 = alloca i64
  %t312 = alloca i64
  %t315 = alloca i64
  store i64 97, ptr %t248
  %r249 = load i64, ptr %t248
  %r250 = call i64 @rt_err(i64 %r249)
  store i64 %r250, ptr %t251
  store i64 108, ptr %t252
  %r253 = load i64, ptr %t252
  %r254 = call i64 @rt_err(i64 %r253)
  store i64 %r254, ptr %t255
  store i64 108, ptr %t256
  %r257 = load i64, ptr %t256
  %r258 = call i64 @rt_err(i64 %r257)
  store i64 %r258, ptr %t259
  store i64 111, ptr %t260
  %r261 = load i64, ptr %t260
  %r262 = call i64 @rt_err(i64 %r261)
  store i64 %r262, ptr %t263
  store i64 99, ptr %t264
  %r265 = load i64, ptr %t264
  %r266 = call i64 @rt_err(i64 %r265)
  store i64 %r266, ptr %t267
  store i64 97, ptr %t268
  %r269 = load i64, ptr %t268
  %r270 = call i64 @rt_err(i64 %r269)
  store i64 %r270, ptr %t271
  store i64 116, ptr %t272
  %r273 = load i64, ptr %t272
  %r274 = call i64 @rt_err(i64 %r273)
  store i64 %r274, ptr %t275
  store i64 105, ptr %t276
  %r277 = load i64, ptr %t276
  %r278 = call i64 @rt_err(i64 %r277)
  store i64 %r278, ptr %t279
  store i64 111, ptr %t280
  %r281 = load i64, ptr %t280
  %r282 = call i64 @rt_err(i64 %r281)
  store i64 %r282, ptr %t283
  store i64 110, ptr %t284
  %r285 = load i64, ptr %t284
  %r286 = call i64 @rt_err(i64 %r285)
  store i64 %r286, ptr %t287
  store i64 32, ptr %t288
  %r289 = load i64, ptr %t288
  %r290 = call i64 @rt_err(i64 %r289)
  store i64 %r290, ptr %t291
  store i64 102, ptr %t292
  %r293 = load i64, ptr %t292
  %r294 = call i64 @rt_err(i64 %r293)
  store i64 %r294, ptr %t295
  store i64 97, ptr %t296
  %r297 = load i64, ptr %t296
  %r298 = call i64 @rt_err(i64 %r297)
  store i64 %r298, ptr %t299
  store i64 105, ptr %t300
  %r301 = load i64, ptr %t300
  %r302 = call i64 @rt_err(i64 %r301)
  store i64 %r302, ptr %t303
  store i64 108, ptr %t304
  %r305 = load i64, ptr %t304
  %r306 = call i64 @rt_err(i64 %r305)
  store i64 %r306, ptr %t307
  store i64 101, ptr %t308
  %r309 = load i64, ptr %t308
  %r310 = call i64 @rt_err(i64 %r309)
  store i64 %r310, ptr %t311
  store i64 100, ptr %t312
  %r313 = load i64, ptr %t312
  %r314 = call i64 @rt_err(i64 %r313)
  store i64 %r314, ptr %t315
  ret i64 0
}
define i64 @rt_m_str_range() {
entry:
  %t316 = alloca i64
  %t319 = alloca i64
  %t320 = alloca i64
  %t323 = alloca i64
  %t324 = alloca i64
  %t327 = alloca i64
  %t328 = alloca i64
  %t331 = alloca i64
  %t332 = alloca i64
  %t335 = alloca i64
  %t336 = alloca i64
  %t339 = alloca i64
  %t340 = alloca i64
  %t343 = alloca i64
  %t344 = alloca i64
  %t347 = alloca i64
  %t348 = alloca i64
  %t351 = alloca i64
  %t352 = alloca i64
  %t355 = alloca i64
  %t356 = alloca i64
  %t359 = alloca i64
  %t360 = alloca i64
  %t363 = alloca i64
  %t364 = alloca i64
  %t367 = alloca i64
  %t368 = alloca i64
  %t371 = alloca i64
  %t372 = alloca i64
  %t375 = alloca i64
  %t376 = alloca i64
  %t379 = alloca i64
  %t380 = alloca i64
  %t383 = alloca i64
  %t384 = alloca i64
  %t387 = alloca i64
  %t388 = alloca i64
  %t391 = alloca i64
  %t392 = alloca i64
  %t395 = alloca i64
  %t396 = alloca i64
  %t399 = alloca i64
  %t400 = alloca i64
  %t403 = alloca i64
  %t404 = alloca i64
  %t407 = alloca i64
  %t408 = alloca i64
  %t411 = alloca i64
  %t412 = alloca i64
  %t415 = alloca i64
  %t416 = alloca i64
  %t419 = alloca i64
  store i64 115, ptr %t316
  %r317 = load i64, ptr %t316
  %r318 = call i64 @rt_err(i64 %r317)
  store i64 %r318, ptr %t319
  store i64 116, ptr %t320
  %r321 = load i64, ptr %t320
  %r322 = call i64 @rt_err(i64 %r321)
  store i64 %r322, ptr %t323
  store i64 114, ptr %t324
  %r325 = load i64, ptr %t324
  %r326 = call i64 @rt_err(i64 %r325)
  store i64 %r326, ptr %t327
  store i64 105, ptr %t328
  %r329 = load i64, ptr %t328
  %r330 = call i64 @rt_err(i64 %r329)
  store i64 %r330, ptr %t331
  store i64 110, ptr %t332
  %r333 = load i64, ptr %t332
  %r334 = call i64 @rt_err(i64 %r333)
  store i64 %r334, ptr %t335
  store i64 103, ptr %t336
  %r337 = load i64, ptr %t336
  %r338 = call i64 @rt_err(i64 %r337)
  store i64 %r338, ptr %t339
  store i64 32, ptr %t340
  %r341 = load i64, ptr %t340
  %r342 = call i64 @rt_err(i64 %r341)
  store i64 %r342, ptr %t343
  store i64 104, ptr %t344
  %r345 = load i64, ptr %t344
  %r346 = call i64 @rt_err(i64 %r345)
  store i64 %r346, ptr %t347
  store i64 97, ptr %t348
  %r349 = load i64, ptr %t348
  %r350 = call i64 @rt_err(i64 %r349)
  store i64 %r350, ptr %t351
  store i64 110, ptr %t352
  %r353 = load i64, ptr %t352
  %r354 = call i64 @rt_err(i64 %r353)
  store i64 %r354, ptr %t355
  store i64 100, ptr %t356
  %r357 = load i64, ptr %t356
  %r358 = call i64 @rt_err(i64 %r357)
  store i64 %r358, ptr %t359
  store i64 108, ptr %t360
  %r361 = load i64, ptr %t360
  %r362 = call i64 @rt_err(i64 %r361)
  store i64 %r362, ptr %t363
  store i64 101, ptr %t364
  %r365 = load i64, ptr %t364
  %r366 = call i64 @rt_err(i64 %r365)
  store i64 %r366, ptr %t367
  store i64 32, ptr %t368
  %r369 = load i64, ptr %t368
  %r370 = call i64 @rt_err(i64 %r369)
  store i64 %r370, ptr %t371
  store i64 111, ptr %t372
  %r373 = load i64, ptr %t372
  %r374 = call i64 @rt_err(i64 %r373)
  store i64 %r374, ptr %t375
  store i64 117, ptr %t376
  %r377 = load i64, ptr %t376
  %r378 = call i64 @rt_err(i64 %r377)
  store i64 %r378, ptr %t379
  store i64 116, ptr %t380
  %r381 = load i64, ptr %t380
  %r382 = call i64 @rt_err(i64 %r381)
  store i64 %r382, ptr %t383
  store i64 32, ptr %t384
  %r385 = load i64, ptr %t384
  %r386 = call i64 @rt_err(i64 %r385)
  store i64 %r386, ptr %t387
  store i64 111, ptr %t388
  %r389 = load i64, ptr %t388
  %r390 = call i64 @rt_err(i64 %r389)
  store i64 %r390, ptr %t391
  store i64 102, ptr %t392
  %r393 = load i64, ptr %t392
  %r394 = call i64 @rt_err(i64 %r393)
  store i64 %r394, ptr %t395
  store i64 32, ptr %t396
  %r397 = load i64, ptr %t396
  %r398 = call i64 @rt_err(i64 %r397)
  store i64 %r398, ptr %t399
  store i64 114, ptr %t400
  %r401 = load i64, ptr %t400
  %r402 = call i64 @rt_err(i64 %r401)
  store i64 %r402, ptr %t403
  store i64 97, ptr %t404
  %r405 = load i64, ptr %t404
  %r406 = call i64 @rt_err(i64 %r405)
  store i64 %r406, ptr %t407
  store i64 110, ptr %t408
  %r409 = load i64, ptr %t408
  %r410 = call i64 @rt_err(i64 %r409)
  store i64 %r410, ptr %t411
  store i64 103, ptr %t412
  %r413 = load i64, ptr %t412
  %r414 = call i64 @rt_err(i64 %r413)
  store i64 %r414, ptr %t415
  store i64 101, ptr %t416
  %r417 = load i64, ptr %t416
  %r418 = call i64 @rt_err(i64 %r417)
  store i64 %r418, ptr %t419
  ret i64 0
}
define i64 @rt_m_str_freed() {
entry:
  %t420 = alloca i64
  %t423 = alloca i64
  %t424 = alloca i64
  %t427 = alloca i64
  %t428 = alloca i64
  %t431 = alloca i64
  %t432 = alloca i64
  %t435 = alloca i64
  %t436 = alloca i64
  %t439 = alloca i64
  %t440 = alloca i64
  %t443 = alloca i64
  %t444 = alloca i64
  %t447 = alloca i64
  %t448 = alloca i64
  %t451 = alloca i64
  %t452 = alloca i64
  %t455 = alloca i64
  %t456 = alloca i64
  %t459 = alloca i64
  %t460 = alloca i64
  %t463 = alloca i64
  %t464 = alloca i64
  %t467 = alloca i64
  %t468 = alloca i64
  %t471 = alloca i64
  %t472 = alloca i64
  %t475 = alloca i64
  %t476 = alloca i64
  %t479 = alloca i64
  %t480 = alloca i64
  %t483 = alloca i64
  %t484 = alloca i64
  %t487 = alloca i64
  %t488 = alloca i64
  %t491 = alloca i64
  %t492 = alloca i64
  %t495 = alloca i64
  %t496 = alloca i64
  %t499 = alloca i64
  %t500 = alloca i64
  %t503 = alloca i64
  store i64 117, ptr %t420
  %r421 = load i64, ptr %t420
  %r422 = call i64 @rt_err(i64 %r421)
  store i64 %r422, ptr %t423
  store i64 115, ptr %t424
  %r425 = load i64, ptr %t424
  %r426 = call i64 @rt_err(i64 %r425)
  store i64 %r426, ptr %t427
  store i64 101, ptr %t428
  %r429 = load i64, ptr %t428
  %r430 = call i64 @rt_err(i64 %r429)
  store i64 %r430, ptr %t431
  store i64 32, ptr %t432
  %r433 = load i64, ptr %t432
  %r434 = call i64 @rt_err(i64 %r433)
  store i64 %r434, ptr %t435
  store i64 111, ptr %t436
  %r437 = load i64, ptr %t436
  %r438 = call i64 @rt_err(i64 %r437)
  store i64 %r438, ptr %t439
  store i64 102, ptr %t440
  %r441 = load i64, ptr %t440
  %r442 = call i64 @rt_err(i64 %r441)
  store i64 %r442, ptr %t443
  store i64 32, ptr %t444
  %r445 = load i64, ptr %t444
  %r446 = call i64 @rt_err(i64 %r445)
  store i64 %r446, ptr %t447
  store i64 97, ptr %t448
  %r449 = load i64, ptr %t448
  %r450 = call i64 @rt_err(i64 %r449)
  store i64 %r450, ptr %t451
  store i64 32, ptr %t452
  %r453 = load i64, ptr %t452
  %r454 = call i64 @rt_err(i64 %r453)
  store i64 %r454, ptr %t455
  store i64 102, ptr %t456
  %r457 = load i64, ptr %t456
  %r458 = call i64 @rt_err(i64 %r457)
  store i64 %r458, ptr %t459
  store i64 114, ptr %t460
  %r461 = load i64, ptr %t460
  %r462 = call i64 @rt_err(i64 %r461)
  store i64 %r462, ptr %t463
  store i64 101, ptr %t464
  %r465 = load i64, ptr %t464
  %r466 = call i64 @rt_err(i64 %r465)
  store i64 %r466, ptr %t467
  store i64 101, ptr %t468
  %r469 = load i64, ptr %t468
  %r470 = call i64 @rt_err(i64 %r469)
  store i64 %r470, ptr %t471
  store i64 100, ptr %t472
  %r473 = load i64, ptr %t472
  %r474 = call i64 @rt_err(i64 %r473)
  store i64 %r474, ptr %t475
  store i64 32, ptr %t476
  %r477 = load i64, ptr %t476
  %r478 = call i64 @rt_err(i64 %r477)
  store i64 %r478, ptr %t479
  store i64 83, ptr %t480
  %r481 = load i64, ptr %t480
  %r482 = call i64 @rt_err(i64 %r481)
  store i64 %r482, ptr %t483
  store i64 116, ptr %t484
  %r485 = load i64, ptr %t484
  %r486 = call i64 @rt_err(i64 %r485)
  store i64 %r486, ptr %t487
  store i64 114, ptr %t488
  %r489 = load i64, ptr %t488
  %r490 = call i64 @rt_err(i64 %r489)
  store i64 %r490, ptr %t491
  store i64 105, ptr %t492
  %r493 = load i64, ptr %t492
  %r494 = call i64 @rt_err(i64 %r493)
  store i64 %r494, ptr %t495
  store i64 110, ptr %t496
  %r497 = load i64, ptr %t496
  %r498 = call i64 @rt_err(i64 %r497)
  store i64 %r498, ptr %t499
  store i64 103, ptr %t500
  %r501 = load i64, ptr %t500
  %r502 = call i64 @rt_err(i64 %r501)
  store i64 %r502, ptr %t503
  ret i64 0
}
define i64 @rt_m_vec_range() {
entry:
  %t504 = alloca i64
  %t507 = alloca i64
  %t508 = alloca i64
  %t511 = alloca i64
  %t512 = alloca i64
  %t515 = alloca i64
  %t516 = alloca i64
  %t519 = alloca i64
  %t520 = alloca i64
  %t523 = alloca i64
  %t524 = alloca i64
  %t527 = alloca i64
  %t528 = alloca i64
  %t531 = alloca i64
  %t532 = alloca i64
  %t535 = alloca i64
  %t536 = alloca i64
  %t539 = alloca i64
  %t540 = alloca i64
  %t543 = alloca i64
  %t544 = alloca i64
  %t547 = alloca i64
  %t548 = alloca i64
  %t551 = alloca i64
  %t552 = alloca i64
  %t555 = alloca i64
  %t556 = alloca i64
  %t559 = alloca i64
  %t560 = alloca i64
  %t563 = alloca i64
  %t564 = alloca i64
  %t567 = alloca i64
  %t568 = alloca i64
  %t571 = alloca i64
  %t572 = alloca i64
  %t575 = alloca i64
  %t576 = alloca i64
  %t579 = alloca i64
  %t580 = alloca i64
  %t583 = alloca i64
  %t584 = alloca i64
  %t587 = alloca i64
  %t588 = alloca i64
  %t591 = alloca i64
  %t592 = alloca i64
  %t595 = alloca i64
  store i64 118, ptr %t504
  %r505 = load i64, ptr %t504
  %r506 = call i64 @rt_err(i64 %r505)
  store i64 %r506, ptr %t507
  store i64 101, ptr %t508
  %r509 = load i64, ptr %t508
  %r510 = call i64 @rt_err(i64 %r509)
  store i64 %r510, ptr %t511
  store i64 99, ptr %t512
  %r513 = load i64, ptr %t512
  %r514 = call i64 @rt_err(i64 %r513)
  store i64 %r514, ptr %t515
  store i64 32, ptr %t516
  %r517 = load i64, ptr %t516
  %r518 = call i64 @rt_err(i64 %r517)
  store i64 %r518, ptr %t519
  store i64 104, ptr %t520
  %r521 = load i64, ptr %t520
  %r522 = call i64 @rt_err(i64 %r521)
  store i64 %r522, ptr %t523
  store i64 97, ptr %t524
  %r525 = load i64, ptr %t524
  %r526 = call i64 @rt_err(i64 %r525)
  store i64 %r526, ptr %t527
  store i64 110, ptr %t528
  %r529 = load i64, ptr %t528
  %r530 = call i64 @rt_err(i64 %r529)
  store i64 %r530, ptr %t531
  store i64 100, ptr %t532
  %r533 = load i64, ptr %t532
  %r534 = call i64 @rt_err(i64 %r533)
  store i64 %r534, ptr %t535
  store i64 108, ptr %t536
  %r537 = load i64, ptr %t536
  %r538 = call i64 @rt_err(i64 %r537)
  store i64 %r538, ptr %t539
  store i64 101, ptr %t540
  %r541 = load i64, ptr %t540
  %r542 = call i64 @rt_err(i64 %r541)
  store i64 %r542, ptr %t543
  store i64 32, ptr %t544
  %r545 = load i64, ptr %t544
  %r546 = call i64 @rt_err(i64 %r545)
  store i64 %r546, ptr %t547
  store i64 111, ptr %t548
  %r549 = load i64, ptr %t548
  %r550 = call i64 @rt_err(i64 %r549)
  store i64 %r550, ptr %t551
  store i64 117, ptr %t552
  %r553 = load i64, ptr %t552
  %r554 = call i64 @rt_err(i64 %r553)
  store i64 %r554, ptr %t555
  store i64 116, ptr %t556
  %r557 = load i64, ptr %t556
  %r558 = call i64 @rt_err(i64 %r557)
  store i64 %r558, ptr %t559
  store i64 32, ptr %t560
  %r561 = load i64, ptr %t560
  %r562 = call i64 @rt_err(i64 %r561)
  store i64 %r562, ptr %t563
  store i64 111, ptr %t564
  %r565 = load i64, ptr %t564
  %r566 = call i64 @rt_err(i64 %r565)
  store i64 %r566, ptr %t567
  store i64 102, ptr %t568
  %r569 = load i64, ptr %t568
  %r570 = call i64 @rt_err(i64 %r569)
  store i64 %r570, ptr %t571
  store i64 32, ptr %t572
  %r573 = load i64, ptr %t572
  %r574 = call i64 @rt_err(i64 %r573)
  store i64 %r574, ptr %t575
  store i64 114, ptr %t576
  %r577 = load i64, ptr %t576
  %r578 = call i64 @rt_err(i64 %r577)
  store i64 %r578, ptr %t579
  store i64 97, ptr %t580
  %r581 = load i64, ptr %t580
  %r582 = call i64 @rt_err(i64 %r581)
  store i64 %r582, ptr %t583
  store i64 110, ptr %t584
  %r585 = load i64, ptr %t584
  %r586 = call i64 @rt_err(i64 %r585)
  store i64 %r586, ptr %t587
  store i64 103, ptr %t588
  %r589 = load i64, ptr %t588
  %r590 = call i64 @rt_err(i64 %r589)
  store i64 %r590, ptr %t591
  store i64 101, ptr %t592
  %r593 = load i64, ptr %t592
  %r594 = call i64 @rt_err(i64 %r593)
  store i64 %r594, ptr %t595
  ret i64 0
}
define i64 @rt_m_vec_freed() {
entry:
  %t596 = alloca i64
  %t599 = alloca i64
  %t600 = alloca i64
  %t603 = alloca i64
  %t604 = alloca i64
  %t607 = alloca i64
  %t608 = alloca i64
  %t611 = alloca i64
  %t612 = alloca i64
  %t615 = alloca i64
  %t616 = alloca i64
  %t619 = alloca i64
  %t620 = alloca i64
  %t623 = alloca i64
  %t624 = alloca i64
  %t627 = alloca i64
  %t628 = alloca i64
  %t631 = alloca i64
  %t632 = alloca i64
  %t635 = alloca i64
  %t636 = alloca i64
  %t639 = alloca i64
  %t640 = alloca i64
  %t643 = alloca i64
  %t644 = alloca i64
  %t647 = alloca i64
  %t648 = alloca i64
  %t651 = alloca i64
  %t652 = alloca i64
  %t655 = alloca i64
  %t656 = alloca i64
  %t659 = alloca i64
  %t660 = alloca i64
  %t663 = alloca i64
  %t664 = alloca i64
  %t667 = alloca i64
  store i64 117, ptr %t596
  %r597 = load i64, ptr %t596
  %r598 = call i64 @rt_err(i64 %r597)
  store i64 %r598, ptr %t599
  store i64 115, ptr %t600
  %r601 = load i64, ptr %t600
  %r602 = call i64 @rt_err(i64 %r601)
  store i64 %r602, ptr %t603
  store i64 101, ptr %t604
  %r605 = load i64, ptr %t604
  %r606 = call i64 @rt_err(i64 %r605)
  store i64 %r606, ptr %t607
  store i64 32, ptr %t608
  %r609 = load i64, ptr %t608
  %r610 = call i64 @rt_err(i64 %r609)
  store i64 %r610, ptr %t611
  store i64 111, ptr %t612
  %r613 = load i64, ptr %t612
  %r614 = call i64 @rt_err(i64 %r613)
  store i64 %r614, ptr %t615
  store i64 102, ptr %t616
  %r617 = load i64, ptr %t616
  %r618 = call i64 @rt_err(i64 %r617)
  store i64 %r618, ptr %t619
  store i64 32, ptr %t620
  %r621 = load i64, ptr %t620
  %r622 = call i64 @rt_err(i64 %r621)
  store i64 %r622, ptr %t623
  store i64 97, ptr %t624
  %r625 = load i64, ptr %t624
  %r626 = call i64 @rt_err(i64 %r625)
  store i64 %r626, ptr %t627
  store i64 32, ptr %t628
  %r629 = load i64, ptr %t628
  %r630 = call i64 @rt_err(i64 %r629)
  store i64 %r630, ptr %t631
  store i64 102, ptr %t632
  %r633 = load i64, ptr %t632
  %r634 = call i64 @rt_err(i64 %r633)
  store i64 %r634, ptr %t635
  store i64 114, ptr %t636
  %r637 = load i64, ptr %t636
  %r638 = call i64 @rt_err(i64 %r637)
  store i64 %r638, ptr %t639
  store i64 101, ptr %t640
  %r641 = load i64, ptr %t640
  %r642 = call i64 @rt_err(i64 %r641)
  store i64 %r642, ptr %t643
  store i64 101, ptr %t644
  %r645 = load i64, ptr %t644
  %r646 = call i64 @rt_err(i64 %r645)
  store i64 %r646, ptr %t647
  store i64 100, ptr %t648
  %r649 = load i64, ptr %t648
  %r650 = call i64 @rt_err(i64 %r649)
  store i64 %r650, ptr %t651
  store i64 32, ptr %t652
  %r653 = load i64, ptr %t652
  %r654 = call i64 @rt_err(i64 %r653)
  store i64 %r654, ptr %t655
  store i64 86, ptr %t656
  %r657 = load i64, ptr %t656
  %r658 = call i64 @rt_err(i64 %r657)
  store i64 %r658, ptr %t659
  store i64 101, ptr %t660
  %r661 = load i64, ptr %t660
  %r662 = call i64 @rt_err(i64 %r661)
  store i64 %r662, ptr %t663
  store i64 99, ptr %t664
  %r665 = load i64, ptr %t664
  %r666 = call i64 @rt_err(i64 %r665)
  store i64 %r666, ptr %t667
  ret i64 0
}
define i64 @rt_m_drop_hook() {
entry:
  %t668 = alloca i64
  %t671 = alloca i64
  %t672 = alloca i64
  %t675 = alloca i64
  %t676 = alloca i64
  %t679 = alloca i64
  %t680 = alloca i64
  %t683 = alloca i64
  %t684 = alloca i64
  %t687 = alloca i64
  %t688 = alloca i64
  %t691 = alloca i64
  %t692 = alloca i64
  %t695 = alloca i64
  %t696 = alloca i64
  %t699 = alloca i64
  %t700 = alloca i64
  %t703 = alloca i64
  %t704 = alloca i64
  %t707 = alloca i64
  %t708 = alloca i64
  %t711 = alloca i64
  %t712 = alloca i64
  %t715 = alloca i64
  %t716 = alloca i64
  %t719 = alloca i64
  %t720 = alloca i64
  %t723 = alloca i64
  %t724 = alloca i64
  %t727 = alloca i64
  %t728 = alloca i64
  %t731 = alloca i64
  %t732 = alloca i64
  %t735 = alloca i64
  store i64 109, ptr %t668
  %r669 = load i64, ptr %t668
  %r670 = call i64 @rt_err(i64 %r669)
  store i64 %r670, ptr %t671
  store i64 105, ptr %t672
  %r673 = load i64, ptr %t672
  %r674 = call i64 @rt_err(i64 %r673)
  store i64 %r674, ptr %t675
  store i64 115, ptr %t676
  %r677 = load i64, ptr %t676
  %r678 = call i64 @rt_err(i64 %r677)
  store i64 %r678, ptr %t679
  store i64 115, ptr %t680
  %r681 = load i64, ptr %t680
  %r682 = call i64 @rt_err(i64 %r681)
  store i64 %r682, ptr %t683
  store i64 105, ptr %t684
  %r685 = load i64, ptr %t684
  %r686 = call i64 @rt_err(i64 %r685)
  store i64 %r686, ptr %t687
  store i64 110, ptr %t688
  %r689 = load i64, ptr %t688
  %r690 = call i64 @rt_err(i64 %r689)
  store i64 %r690, ptr %t691
  store i64 103, ptr %t692
  %r693 = load i64, ptr %t692
  %r694 = call i64 @rt_err(i64 %r693)
  store i64 %r694, ptr %t695
  store i64 32, ptr %t696
  %r697 = load i64, ptr %t696
  %r698 = call i64 @rt_err(i64 %r697)
  store i64 %r698, ptr %t699
  store i64 100, ptr %t700
  %r701 = load i64, ptr %t700
  %r702 = call i64 @rt_err(i64 %r701)
  store i64 %r702, ptr %t703
  store i64 114, ptr %t704
  %r705 = load i64, ptr %t704
  %r706 = call i64 @rt_err(i64 %r705)
  store i64 %r706, ptr %t707
  store i64 111, ptr %t708
  %r709 = load i64, ptr %t708
  %r710 = call i64 @rt_err(i64 %r709)
  store i64 %r710, ptr %t711
  store i64 112, ptr %t712
  %r713 = load i64, ptr %t712
  %r714 = call i64 @rt_err(i64 %r713)
  store i64 %r714, ptr %t715
  store i64 32, ptr %t716
  %r717 = load i64, ptr %t716
  %r718 = call i64 @rt_err(i64 %r717)
  store i64 %r718, ptr %t719
  store i64 104, ptr %t720
  %r721 = load i64, ptr %t720
  %r722 = call i64 @rt_err(i64 %r721)
  store i64 %r722, ptr %t723
  store i64 111, ptr %t724
  %r725 = load i64, ptr %t724
  %r726 = call i64 @rt_err(i64 %r725)
  store i64 %r726, ptr %t727
  store i64 111, ptr %t728
  %r729 = load i64, ptr %t728
  %r730 = call i64 @rt_err(i64 %r729)
  store i64 %r730, ptr %t731
  store i64 107, ptr %t732
  %r733 = load i64, ptr %t732
  %r734 = call i64 @rt_err(i64 %r733)
  store i64 %r734, ptr %t735
  ret i64 0
}
define i64 @rt_m_copy_hook() {
entry:
  %t736 = alloca i64
  %t739 = alloca i64
  %t740 = alloca i64
  %t743 = alloca i64
  %t744 = alloca i64
  %t747 = alloca i64
  %t748 = alloca i64
  %t751 = alloca i64
  %t752 = alloca i64
  %t755 = alloca i64
  %t756 = alloca i64
  %t759 = alloca i64
  %t760 = alloca i64
  %t763 = alloca i64
  %t764 = alloca i64
  %t767 = alloca i64
  %t768 = alloca i64
  %t771 = alloca i64
  %t772 = alloca i64
  %t775 = alloca i64
  %t776 = alloca i64
  %t779 = alloca i64
  %t780 = alloca i64
  %t783 = alloca i64
  %t784 = alloca i64
  %t787 = alloca i64
  %t788 = alloca i64
  %t791 = alloca i64
  %t792 = alloca i64
  %t795 = alloca i64
  %t796 = alloca i64
  %t799 = alloca i64
  %t800 = alloca i64
  %t803 = alloca i64
  store i64 109, ptr %t736
  %r737 = load i64, ptr %t736
  %r738 = call i64 @rt_err(i64 %r737)
  store i64 %r738, ptr %t739
  store i64 105, ptr %t740
  %r741 = load i64, ptr %t740
  %r742 = call i64 @rt_err(i64 %r741)
  store i64 %r742, ptr %t743
  store i64 115, ptr %t744
  %r745 = load i64, ptr %t744
  %r746 = call i64 @rt_err(i64 %r745)
  store i64 %r746, ptr %t747
  store i64 115, ptr %t748
  %r749 = load i64, ptr %t748
  %r750 = call i64 @rt_err(i64 %r749)
  store i64 %r750, ptr %t751
  store i64 105, ptr %t752
  %r753 = load i64, ptr %t752
  %r754 = call i64 @rt_err(i64 %r753)
  store i64 %r754, ptr %t755
  store i64 110, ptr %t756
  %r757 = load i64, ptr %t756
  %r758 = call i64 @rt_err(i64 %r757)
  store i64 %r758, ptr %t759
  store i64 103, ptr %t760
  %r761 = load i64, ptr %t760
  %r762 = call i64 @rt_err(i64 %r761)
  store i64 %r762, ptr %t763
  store i64 32, ptr %t764
  %r765 = load i64, ptr %t764
  %r766 = call i64 @rt_err(i64 %r765)
  store i64 %r766, ptr %t767
  store i64 99, ptr %t768
  %r769 = load i64, ptr %t768
  %r770 = call i64 @rt_err(i64 %r769)
  store i64 %r770, ptr %t771
  store i64 111, ptr %t772
  %r773 = load i64, ptr %t772
  %r774 = call i64 @rt_err(i64 %r773)
  store i64 %r774, ptr %t775
  store i64 112, ptr %t776
  %r777 = load i64, ptr %t776
  %r778 = call i64 @rt_err(i64 %r777)
  store i64 %r778, ptr %t779
  store i64 121, ptr %t780
  %r781 = load i64, ptr %t780
  %r782 = call i64 @rt_err(i64 %r781)
  store i64 %r782, ptr %t783
  store i64 32, ptr %t784
  %r785 = load i64, ptr %t784
  %r786 = call i64 @rt_err(i64 %r785)
  store i64 %r786, ptr %t787
  store i64 104, ptr %t788
  %r789 = load i64, ptr %t788
  %r790 = call i64 @rt_err(i64 %r789)
  store i64 %r790, ptr %t791
  store i64 111, ptr %t792
  %r793 = load i64, ptr %t792
  %r794 = call i64 @rt_err(i64 %r793)
  store i64 %r794, ptr %t795
  store i64 111, ptr %t796
  %r797 = load i64, ptr %t796
  %r798 = call i64 @rt_err(i64 %r797)
  store i64 %r798, ptr %t799
  store i64 107, ptr %t800
  %r801 = load i64, ptr %t800
  %r802 = call i64 @rt_err(i64 %r801)
  store i64 %r802, ptr %t803
  ret i64 0
}
define i64 @rt_m_oob() {
entry:
  %t804 = alloca i64
  %t807 = alloca i64
  %t808 = alloca i64
  %t811 = alloca i64
  %t812 = alloca i64
  %t815 = alloca i64
  %t816 = alloca i64
  %t819 = alloca i64
  %t820 = alloca i64
  %t823 = alloca i64
  %t824 = alloca i64
  %t827 = alloca i64
  %t828 = alloca i64
  %t831 = alloca i64
  %t832 = alloca i64
  %t835 = alloca i64
  %t836 = alloca i64
  %t839 = alloca i64
  %t840 = alloca i64
  %t843 = alloca i64
  %t844 = alloca i64
  %t847 = alloca i64
  %t848 = alloca i64
  %t851 = alloca i64
  %t852 = alloca i64
  %t855 = alloca i64
  %t856 = alloca i64
  %t859 = alloca i64
  %t860 = alloca i64
  %t863 = alloca i64
  %t864 = alloca i64
  %t867 = alloca i64
  %t868 = alloca i64
  %t871 = alloca i64
  %t872 = alloca i64
  %t875 = alloca i64
  %t876 = alloca i64
  %t879 = alloca i64
  %t880 = alloca i64
  %t883 = alloca i64
  %t884 = alloca i64
  %t887 = alloca i64
  %t888 = alloca i64
  %t891 = alloca i64
  %t892 = alloca i64
  %t895 = alloca i64
  %t896 = alloca i64
  %t899 = alloca i64
  %t900 = alloca i64
  %t903 = alloca i64
  %t904 = alloca i64
  %t907 = alloca i64
  %t908 = alloca i64
  %t911 = alloca i64
  %t912 = alloca i64
  %t915 = alloca i64
  %t916 = alloca i64
  %t919 = alloca i64
  %t920 = alloca i64
  %t923 = alloca i64
  %t924 = alloca i64
  %t927 = alloca i64
  %t928 = alloca i64
  %t931 = alloca i64
  %t932 = alloca i64
  %t935 = alloca i64
  %t936 = alloca i64
  %t939 = alloca i64
  %t940 = alloca i64
  %t943 = alloca i64
  store i64 105, ptr %t804
  %r805 = load i64, ptr %t804
  %r806 = call i64 @rt_err(i64 %r805)
  store i64 %r806, ptr %t807
  store i64 110, ptr %t808
  %r809 = load i64, ptr %t808
  %r810 = call i64 @rt_err(i64 %r809)
  store i64 %r810, ptr %t811
  store i64 100, ptr %t812
  %r813 = load i64, ptr %t812
  %r814 = call i64 @rt_err(i64 %r813)
  store i64 %r814, ptr %t815
  store i64 101, ptr %t816
  %r817 = load i64, ptr %t816
  %r818 = call i64 @rt_err(i64 %r817)
  store i64 %r818, ptr %t819
  store i64 120, ptr %t820
  %r821 = load i64, ptr %t820
  %r822 = call i64 @rt_err(i64 %r821)
  store i64 %r822, ptr %t823
  store i64 32, ptr %t824
  %r825 = load i64, ptr %t824
  %r826 = call i64 @rt_err(i64 %r825)
  store i64 %r826, ptr %t827
  store i64 111, ptr %t828
  %r829 = load i64, ptr %t828
  %r830 = call i64 @rt_err(i64 %r829)
  store i64 %r830, ptr %t831
  store i64 117, ptr %t832
  %r833 = load i64, ptr %t832
  %r834 = call i64 @rt_err(i64 %r833)
  store i64 %r834, ptr %t835
  store i64 116, ptr %t836
  %r837 = load i64, ptr %t836
  %r838 = call i64 @rt_err(i64 %r837)
  store i64 %r838, ptr %t839
  store i64 32, ptr %t840
  %r841 = load i64, ptr %t840
  %r842 = call i64 @rt_err(i64 %r841)
  store i64 %r842, ptr %t843
  store i64 111, ptr %t844
  %r845 = load i64, ptr %t844
  %r846 = call i64 @rt_err(i64 %r845)
  store i64 %r846, ptr %t847
  store i64 102, ptr %t848
  %r849 = load i64, ptr %t848
  %r850 = call i64 @rt_err(i64 %r849)
  store i64 %r850, ptr %t851
  store i64 32, ptr %t852
  %r853 = load i64, ptr %t852
  %r854 = call i64 @rt_err(i64 %r853)
  store i64 %r854, ptr %t855
  store i64 98, ptr %t856
  %r857 = load i64, ptr %t856
  %r858 = call i64 @rt_err(i64 %r857)
  store i64 %r858, ptr %t859
  store i64 111, ptr %t860
  %r861 = load i64, ptr %t860
  %r862 = call i64 @rt_err(i64 %r861)
  store i64 %r862, ptr %t863
  store i64 117, ptr %t864
  %r865 = load i64, ptr %t864
  %r866 = call i64 @rt_err(i64 %r865)
  store i64 %r866, ptr %t867
  store i64 110, ptr %t868
  %r869 = load i64, ptr %t868
  %r870 = call i64 @rt_err(i64 %r869)
  store i64 %r870, ptr %t871
  store i64 100, ptr %t872
  %r873 = load i64, ptr %t872
  %r874 = call i64 @rt_err(i64 %r873)
  store i64 %r874, ptr %t875
  store i64 115, ptr %t876
  %r877 = load i64, ptr %t876
  %r878 = call i64 @rt_err(i64 %r877)
  store i64 %r878, ptr %t879
  store i64 58, ptr %t880
  %r881 = load i64, ptr %t880
  %r882 = call i64 @rt_err(i64 %r881)
  store i64 %r882, ptr %t883
  store i64 32, ptr %t884
  %r885 = load i64, ptr %t884
  %r886 = call i64 @rt_err(i64 %r885)
  store i64 %r886, ptr %t887
  store i64 116, ptr %t888
  %r889 = load i64, ptr %t888
  %r890 = call i64 @rt_err(i64 %r889)
  store i64 %r890, ptr %t891
  store i64 104, ptr %t892
  %r893 = load i64, ptr %t892
  %r894 = call i64 @rt_err(i64 %r893)
  store i64 %r894, ptr %t895
  store i64 101, ptr %t896
  %r897 = load i64, ptr %t896
  %r898 = call i64 @rt_err(i64 %r897)
  store i64 %r898, ptr %t899
  store i64 32, ptr %t900
  %r901 = load i64, ptr %t900
  %r902 = call i64 @rt_err(i64 %r901)
  store i64 %r902, ptr %t903
  store i64 108, ptr %t904
  %r905 = load i64, ptr %t904
  %r906 = call i64 @rt_err(i64 %r905)
  store i64 %r906, ptr %t907
  store i64 101, ptr %t908
  %r909 = load i64, ptr %t908
  %r910 = call i64 @rt_err(i64 %r909)
  store i64 %r910, ptr %t911
  store i64 110, ptr %t912
  %r913 = load i64, ptr %t912
  %r914 = call i64 @rt_err(i64 %r913)
  store i64 %r914, ptr %t915
  store i64 103, ptr %t916
  %r917 = load i64, ptr %t916
  %r918 = call i64 @rt_err(i64 %r917)
  store i64 %r918, ptr %t919
  store i64 116, ptr %t920
  %r921 = load i64, ptr %t920
  %r922 = call i64 @rt_err(i64 %r921)
  store i64 %r922, ptr %t923
  store i64 104, ptr %t924
  %r925 = load i64, ptr %t924
  %r926 = call i64 @rt_err(i64 %r925)
  store i64 %r926, ptr %t927
  store i64 32, ptr %t928
  %r929 = load i64, ptr %t928
  %r930 = call i64 @rt_err(i64 %r929)
  store i64 %r930, ptr %t931
  store i64 105, ptr %t932
  %r933 = load i64, ptr %t932
  %r934 = call i64 @rt_err(i64 %r933)
  store i64 %r934, ptr %t935
  store i64 115, ptr %t936
  %r937 = load i64, ptr %t936
  %r938 = call i64 @rt_err(i64 %r937)
  store i64 %r938, ptr %t939
  store i64 32, ptr %t940
  %r941 = load i64, ptr %t940
  %r942 = call i64 @rt_err(i64 %r941)
  store i64 %r942, ptr %t943
  ret i64 0
}
define i64 @rt_m_vec_index() {
entry:
  %t944 = alloca i64
  %t947 = alloca i64
  %t948 = alloca i64
  %t951 = alloca i64
  %t952 = alloca i64
  %t955 = alloca i64
  %t956 = alloca i64
  %t959 = alloca i64
  %t960 = alloca i64
  %t963 = alloca i64
  %t964 = alloca i64
  %t967 = alloca i64
  %t968 = alloca i64
  %t971 = alloca i64
  %t972 = alloca i64
  %t975 = alloca i64
  %t976 = alloca i64
  %t979 = alloca i64
  %t980 = alloca i64
  %t983 = alloca i64
  %t984 = alloca i64
  %t987 = alloca i64
  %t988 = alloca i64
  %t991 = alloca i64
  %t992 = alloca i64
  %t995 = alloca i64
  %t996 = alloca i64
  %t999 = alloca i64
  %t1000 = alloca i64
  %t1003 = alloca i64
  %t1004 = alloca i64
  %t1007 = alloca i64
  %t1008 = alloca i64
  %t1011 = alloca i64
  %t1012 = alloca i64
  %t1015 = alloca i64
  %t1016 = alloca i64
  %t1019 = alloca i64
  %t1020 = alloca i64
  %t1023 = alloca i64
  %t1024 = alloca i64
  %t1027 = alloca i64
  %t1028 = alloca i64
  %t1031 = alloca i64
  store i64 118, ptr %t944
  %r945 = load i64, ptr %t944
  %r946 = call i64 @rt_err(i64 %r945)
  store i64 %r946, ptr %t947
  store i64 101, ptr %t948
  %r949 = load i64, ptr %t948
  %r950 = call i64 @rt_err(i64 %r949)
  store i64 %r950, ptr %t951
  store i64 99, ptr %t952
  %r953 = load i64, ptr %t952
  %r954 = call i64 @rt_err(i64 %r953)
  store i64 %r954, ptr %t955
  store i64 32, ptr %t956
  %r957 = load i64, ptr %t956
  %r958 = call i64 @rt_err(i64 %r957)
  store i64 %r958, ptr %t959
  store i64 105, ptr %t960
  %r961 = load i64, ptr %t960
  %r962 = call i64 @rt_err(i64 %r961)
  store i64 %r962, ptr %t963
  store i64 110, ptr %t964
  %r965 = load i64, ptr %t964
  %r966 = call i64 @rt_err(i64 %r965)
  store i64 %r966, ptr %t967
  store i64 100, ptr %t968
  %r969 = load i64, ptr %t968
  %r970 = call i64 @rt_err(i64 %r969)
  store i64 %r970, ptr %t971
  store i64 101, ptr %t972
  %r973 = load i64, ptr %t972
  %r974 = call i64 @rt_err(i64 %r973)
  store i64 %r974, ptr %t975
  store i64 120, ptr %t976
  %r977 = load i64, ptr %t976
  %r978 = call i64 @rt_err(i64 %r977)
  store i64 %r978, ptr %t979
  store i64 32, ptr %t980
  %r981 = load i64, ptr %t980
  %r982 = call i64 @rt_err(i64 %r981)
  store i64 %r982, ptr %t983
  store i64 111, ptr %t984
  %r985 = load i64, ptr %t984
  %r986 = call i64 @rt_err(i64 %r985)
  store i64 %r986, ptr %t987
  store i64 117, ptr %t988
  %r989 = load i64, ptr %t988
  %r990 = call i64 @rt_err(i64 %r989)
  store i64 %r990, ptr %t991
  store i64 116, ptr %t992
  %r993 = load i64, ptr %t992
  %r994 = call i64 @rt_err(i64 %r993)
  store i64 %r994, ptr %t995
  store i64 32, ptr %t996
  %r997 = load i64, ptr %t996
  %r998 = call i64 @rt_err(i64 %r997)
  store i64 %r998, ptr %t999
  store i64 111, ptr %t1000
  %r1001 = load i64, ptr %t1000
  %r1002 = call i64 @rt_err(i64 %r1001)
  store i64 %r1002, ptr %t1003
  store i64 102, ptr %t1004
  %r1005 = load i64, ptr %t1004
  %r1006 = call i64 @rt_err(i64 %r1005)
  store i64 %r1006, ptr %t1007
  store i64 32, ptr %t1008
  %r1009 = load i64, ptr %t1008
  %r1010 = call i64 @rt_err(i64 %r1009)
  store i64 %r1010, ptr %t1011
  store i64 114, ptr %t1012
  %r1013 = load i64, ptr %t1012
  %r1014 = call i64 @rt_err(i64 %r1013)
  store i64 %r1014, ptr %t1015
  store i64 97, ptr %t1016
  %r1017 = load i64, ptr %t1016
  %r1018 = call i64 @rt_err(i64 %r1017)
  store i64 %r1018, ptr %t1019
  store i64 110, ptr %t1020
  %r1021 = load i64, ptr %t1020
  %r1022 = call i64 @rt_err(i64 %r1021)
  store i64 %r1022, ptr %t1023
  store i64 103, ptr %t1024
  %r1025 = load i64, ptr %t1024
  %r1026 = call i64 @rt_err(i64 %r1025)
  store i64 %r1026, ptr %t1027
  store i64 101, ptr %t1028
  %r1029 = load i64, ptr %t1028
  %r1030 = call i64 @rt_err(i64 %r1029)
  store i64 %r1030, ptr %t1031
  ret i64 0
}
define i64 @rt_m_pop() {
entry:
  %t1032 = alloca i64
  %t1035 = alloca i64
  %t1036 = alloca i64
  %t1039 = alloca i64
  %t1040 = alloca i64
  %t1043 = alloca i64
  %t1044 = alloca i64
  %t1047 = alloca i64
  %t1048 = alloca i64
  %t1051 = alloca i64
  %t1052 = alloca i64
  %t1055 = alloca i64
  %t1056 = alloca i64
  %t1059 = alloca i64
  %t1060 = alloca i64
  %t1063 = alloca i64
  %t1064 = alloca i64
  %t1067 = alloca i64
  %t1068 = alloca i64
  %t1071 = alloca i64
  %t1072 = alloca i64
  %t1075 = alloca i64
  %t1076 = alloca i64
  %t1079 = alloca i64
  %t1080 = alloca i64
  %t1083 = alloca i64
  %t1084 = alloca i64
  %t1087 = alloca i64
  %t1088 = alloca i64
  %t1091 = alloca i64
  %t1092 = alloca i64
  %t1095 = alloca i64
  %t1096 = alloca i64
  %t1099 = alloca i64
  %t1100 = alloca i64
  %t1103 = alloca i64
  %t1104 = alloca i64
  %t1107 = alloca i64
  %t1108 = alloca i64
  %t1111 = alloca i64
  %t1112 = alloca i64
  %t1115 = alloca i64
  store i64 112, ptr %t1032
  %r1033 = load i64, ptr %t1032
  %r1034 = call i64 @rt_err(i64 %r1033)
  store i64 %r1034, ptr %t1035
  store i64 111, ptr %t1036
  %r1037 = load i64, ptr %t1036
  %r1038 = call i64 @rt_err(i64 %r1037)
  store i64 %r1038, ptr %t1039
  store i64 112, ptr %t1040
  %r1041 = load i64, ptr %t1040
  %r1042 = call i64 @rt_err(i64 %r1041)
  store i64 %r1042, ptr %t1043
  store i64 32, ptr %t1044
  %r1045 = load i64, ptr %t1044
  %r1046 = call i64 @rt_err(i64 %r1045)
  store i64 %r1046, ptr %t1047
  store i64 102, ptr %t1048
  %r1049 = load i64, ptr %t1048
  %r1050 = call i64 @rt_err(i64 %r1049)
  store i64 %r1050, ptr %t1051
  store i64 114, ptr %t1052
  %r1053 = load i64, ptr %t1052
  %r1054 = call i64 @rt_err(i64 %r1053)
  store i64 %r1054, ptr %t1055
  store i64 111, ptr %t1056
  %r1057 = load i64, ptr %t1056
  %r1058 = call i64 @rt_err(i64 %r1057)
  store i64 %r1058, ptr %t1059
  store i64 109, ptr %t1060
  %r1061 = load i64, ptr %t1060
  %r1062 = call i64 @rt_err(i64 %r1061)
  store i64 %r1062, ptr %t1063
  store i64 32, ptr %t1064
  %r1065 = load i64, ptr %t1064
  %r1066 = call i64 @rt_err(i64 %r1065)
  store i64 %r1066, ptr %t1067
  store i64 101, ptr %t1068
  %r1069 = load i64, ptr %t1068
  %r1070 = call i64 @rt_err(i64 %r1069)
  store i64 %r1070, ptr %t1071
  store i64 109, ptr %t1072
  %r1073 = load i64, ptr %t1072
  %r1074 = call i64 @rt_err(i64 %r1073)
  store i64 %r1074, ptr %t1075
  store i64 112, ptr %t1076
  %r1077 = load i64, ptr %t1076
  %r1078 = call i64 @rt_err(i64 %r1077)
  store i64 %r1078, ptr %t1079
  store i64 116, ptr %t1080
  %r1081 = load i64, ptr %t1080
  %r1082 = call i64 @rt_err(i64 %r1081)
  store i64 %r1082, ptr %t1083
  store i64 121, ptr %t1084
  %r1085 = load i64, ptr %t1084
  %r1086 = call i64 @rt_err(i64 %r1085)
  store i64 %r1086, ptr %t1087
  store i64 32, ptr %t1088
  %r1089 = load i64, ptr %t1088
  %r1090 = call i64 @rt_err(i64 %r1089)
  store i64 %r1090, ptr %t1091
  store i64 118, ptr %t1092
  %r1093 = load i64, ptr %t1092
  %r1094 = call i64 @rt_err(i64 %r1093)
  store i64 %r1094, ptr %t1095
  store i64 101, ptr %t1096
  %r1097 = load i64, ptr %t1096
  %r1098 = call i64 @rt_err(i64 %r1097)
  store i64 %r1098, ptr %t1099
  store i64 99, ptr %t1100
  %r1101 = load i64, ptr %t1100
  %r1102 = call i64 @rt_err(i64 %r1101)
  store i64 %r1102, ptr %t1103
  store i64 116, ptr %t1104
  %r1105 = load i64, ptr %t1104
  %r1106 = call i64 @rt_err(i64 %r1105)
  store i64 %r1106, ptr %t1107
  store i64 111, ptr %t1108
  %r1109 = load i64, ptr %t1108
  %r1110 = call i64 @rt_err(i64 %r1109)
  store i64 %r1110, ptr %t1111
  store i64 114, ptr %t1112
  %r1113 = load i64, ptr %t1112
  %r1114 = call i64 @rt_err(i64 %r1113)
  store i64 %r1114, ptr %t1115
  ret i64 0
}
define i64 @rt_m_slice() {
entry:
  %t1116 = alloca i64
  %t1119 = alloca i64
  %t1120 = alloca i64
  %t1123 = alloca i64
  %t1124 = alloca i64
  %t1127 = alloca i64
  %t1128 = alloca i64
  %t1131 = alloca i64
  %t1132 = alloca i64
  %t1135 = alloca i64
  %t1136 = alloca i64
  %t1139 = alloca i64
  %t1140 = alloca i64
  %t1143 = alloca i64
  %t1144 = alloca i64
  %t1147 = alloca i64
  %t1148 = alloca i64
  %t1151 = alloca i64
  %t1152 = alloca i64
  %t1155 = alloca i64
  %t1156 = alloca i64
  %t1159 = alloca i64
  %t1160 = alloca i64
  %t1163 = alloca i64
  %t1164 = alloca i64
  %t1167 = alloca i64
  %t1168 = alloca i64
  %t1171 = alloca i64
  %t1172 = alloca i64
  %t1175 = alloca i64
  %t1176 = alloca i64
  %t1179 = alloca i64
  %t1180 = alloca i64
  %t1183 = alloca i64
  %t1184 = alloca i64
  %t1187 = alloca i64
  %t1188 = alloca i64
  %t1191 = alloca i64
  store i64 115, ptr %t1116
  %r1117 = load i64, ptr %t1116
  %r1118 = call i64 @rt_err(i64 %r1117)
  store i64 %r1118, ptr %t1119
  store i64 108, ptr %t1120
  %r1121 = load i64, ptr %t1120
  %r1122 = call i64 @rt_err(i64 %r1121)
  store i64 %r1122, ptr %t1123
  store i64 105, ptr %t1124
  %r1125 = load i64, ptr %t1124
  %r1126 = call i64 @rt_err(i64 %r1125)
  store i64 %r1126, ptr %t1127
  store i64 99, ptr %t1128
  %r1129 = load i64, ptr %t1128
  %r1130 = call i64 @rt_err(i64 %r1129)
  store i64 %r1130, ptr %t1131
  store i64 101, ptr %t1132
  %r1133 = load i64, ptr %t1132
  %r1134 = call i64 @rt_err(i64 %r1133)
  store i64 %r1134, ptr %t1135
  store i64 32, ptr %t1136
  %r1137 = load i64, ptr %t1136
  %r1138 = call i64 @rt_err(i64 %r1137)
  store i64 %r1138, ptr %t1139
  store i64 111, ptr %t1140
  %r1141 = load i64, ptr %t1140
  %r1142 = call i64 @rt_err(i64 %r1141)
  store i64 %r1142, ptr %t1143
  store i64 117, ptr %t1144
  %r1145 = load i64, ptr %t1144
  %r1146 = call i64 @rt_err(i64 %r1145)
  store i64 %r1146, ptr %t1147
  store i64 116, ptr %t1148
  %r1149 = load i64, ptr %t1148
  %r1150 = call i64 @rt_err(i64 %r1149)
  store i64 %r1150, ptr %t1151
  store i64 32, ptr %t1152
  %r1153 = load i64, ptr %t1152
  %r1154 = call i64 @rt_err(i64 %r1153)
  store i64 %r1154, ptr %t1155
  store i64 111, ptr %t1156
  %r1157 = load i64, ptr %t1156
  %r1158 = call i64 @rt_err(i64 %r1157)
  store i64 %r1158, ptr %t1159
  store i64 102, ptr %t1160
  %r1161 = load i64, ptr %t1160
  %r1162 = call i64 @rt_err(i64 %r1161)
  store i64 %r1162, ptr %t1163
  store i64 32, ptr %t1164
  %r1165 = load i64, ptr %t1164
  %r1166 = call i64 @rt_err(i64 %r1165)
  store i64 %r1166, ptr %t1167
  store i64 98, ptr %t1168
  %r1169 = load i64, ptr %t1168
  %r1170 = call i64 @rt_err(i64 %r1169)
  store i64 %r1170, ptr %t1171
  store i64 111, ptr %t1172
  %r1173 = load i64, ptr %t1172
  %r1174 = call i64 @rt_err(i64 %r1173)
  store i64 %r1174, ptr %t1175
  store i64 117, ptr %t1176
  %r1177 = load i64, ptr %t1176
  %r1178 = call i64 @rt_err(i64 %r1177)
  store i64 %r1178, ptr %t1179
  store i64 110, ptr %t1180
  %r1181 = load i64, ptr %t1180
  %r1182 = call i64 @rt_err(i64 %r1181)
  store i64 %r1182, ptr %t1183
  store i64 100, ptr %t1184
  %r1185 = load i64, ptr %t1184
  %r1186 = call i64 @rt_err(i64 %r1185)
  store i64 %r1186, ptr %t1187
  store i64 115, ptr %t1188
  %r1189 = load i64, ptr %t1188
  %r1190 = call i64 @rt_err(i64 %r1189)
  store i64 %r1190, ptr %t1191
  ret i64 0
}
define i64 @rt_m_utf8() {
entry:
  %t1192 = alloca i64
  %t1195 = alloca i64
  %t1196 = alloca i64
  %t1199 = alloca i64
  %t1200 = alloca i64
  %t1203 = alloca i64
  %t1204 = alloca i64
  %t1207 = alloca i64
  %t1208 = alloca i64
  %t1211 = alloca i64
  %t1212 = alloca i64
  %t1215 = alloca i64
  %t1216 = alloca i64
  %t1219 = alloca i64
  %t1220 = alloca i64
  %t1223 = alloca i64
  %t1224 = alloca i64
  %t1227 = alloca i64
  %t1228 = alloca i64
  %t1231 = alloca i64
  %t1232 = alloca i64
  %t1235 = alloca i64
  %t1236 = alloca i64
  %t1239 = alloca i64
  %t1240 = alloca i64
  %t1243 = alloca i64
  %t1244 = alloca i64
  %t1247 = alloca i64
  %t1248 = alloca i64
  %t1251 = alloca i64
  %t1252 = alloca i64
  %t1255 = alloca i64
  %t1256 = alloca i64
  %t1259 = alloca i64
  %t1260 = alloca i64
  %t1263 = alloca i64
  %t1264 = alloca i64
  %t1267 = alloca i64
  %t1268 = alloca i64
  %t1271 = alloca i64
  %t1272 = alloca i64
  %t1275 = alloca i64
  %t1276 = alloca i64
  %t1279 = alloca i64
  store i64 105, ptr %t1192
  %r1193 = load i64, ptr %t1192
  %r1194 = call i64 @rt_err(i64 %r1193)
  store i64 %r1194, ptr %t1195
  store i64 110, ptr %t1196
  %r1197 = load i64, ptr %t1196
  %r1198 = call i64 @rt_err(i64 %r1197)
  store i64 %r1198, ptr %t1199
  store i64 118, ptr %t1200
  %r1201 = load i64, ptr %t1200
  %r1202 = call i64 @rt_err(i64 %r1201)
  store i64 %r1202, ptr %t1203
  store i64 97, ptr %t1204
  %r1205 = load i64, ptr %t1204
  %r1206 = call i64 @rt_err(i64 %r1205)
  store i64 %r1206, ptr %t1207
  store i64 108, ptr %t1208
  %r1209 = load i64, ptr %t1208
  %r1210 = call i64 @rt_err(i64 %r1209)
  store i64 %r1210, ptr %t1211
  store i64 105, ptr %t1212
  %r1213 = load i64, ptr %t1212
  %r1214 = call i64 @rt_err(i64 %r1213)
  store i64 %r1214, ptr %t1215
  store i64 100, ptr %t1216
  %r1217 = load i64, ptr %t1216
  %r1218 = call i64 @rt_err(i64 %r1217)
  store i64 %r1218, ptr %t1219
  store i64 32, ptr %t1220
  %r1221 = load i64, ptr %t1220
  %r1222 = call i64 @rt_err(i64 %r1221)
  store i64 %r1222, ptr %t1223
  store i64 85, ptr %t1224
  %r1225 = load i64, ptr %t1224
  %r1226 = call i64 @rt_err(i64 %r1225)
  store i64 %r1226, ptr %t1227
  store i64 84, ptr %t1228
  %r1229 = load i64, ptr %t1228
  %r1230 = call i64 @rt_err(i64 %r1229)
  store i64 %r1230, ptr %t1231
  store i64 70, ptr %t1232
  %r1233 = load i64, ptr %t1232
  %r1234 = call i64 @rt_err(i64 %r1233)
  store i64 %r1234, ptr %t1235
  store i64 45, ptr %t1236
  %r1237 = load i64, ptr %t1236
  %r1238 = call i64 @rt_err(i64 %r1237)
  store i64 %r1238, ptr %t1239
  store i64 56, ptr %t1240
  %r1241 = load i64, ptr %t1240
  %r1242 = call i64 @rt_err(i64 %r1241)
  store i64 %r1242, ptr %t1243
  store i64 32, ptr %t1244
  %r1245 = load i64, ptr %t1244
  %r1246 = call i64 @rt_err(i64 %r1245)
  store i64 %r1246, ptr %t1247
  store i64 98, ptr %t1248
  %r1249 = load i64, ptr %t1248
  %r1250 = call i64 @rt_err(i64 %r1249)
  store i64 %r1250, ptr %t1251
  store i64 111, ptr %t1252
  %r1253 = load i64, ptr %t1252
  %r1254 = call i64 @rt_err(i64 %r1253)
  store i64 %r1254, ptr %t1255
  store i64 117, ptr %t1256
  %r1257 = load i64, ptr %t1256
  %r1258 = call i64 @rt_err(i64 %r1257)
  store i64 %r1258, ptr %t1259
  store i64 110, ptr %t1260
  %r1261 = load i64, ptr %t1260
  %r1262 = call i64 @rt_err(i64 %r1261)
  store i64 %r1262, ptr %t1263
  store i64 100, ptr %t1264
  %r1265 = load i64, ptr %t1264
  %r1266 = call i64 @rt_err(i64 %r1265)
  store i64 %r1266, ptr %t1267
  store i64 97, ptr %t1268
  %r1269 = load i64, ptr %t1268
  %r1270 = call i64 @rt_err(i64 %r1269)
  store i64 %r1270, ptr %t1271
  store i64 114, ptr %t1272
  %r1273 = load i64, ptr %t1272
  %r1274 = call i64 @rt_err(i64 %r1273)
  store i64 %r1274, ptr %t1275
  store i64 121, ptr %t1276
  %r1277 = load i64, ptr %t1276
  %r1278 = call i64 @rt_err(i64 %r1277)
  store i64 %r1278, ptr %t1279
  ret i64 0
}
define i64 @rt_m_prefix() {
entry:
  %t1280 = alloca i64
  %t1283 = alloca i64
  %t1284 = alloca i64
  %t1289 = alloca i64
  %t1296 = alloca i64
  %t1298 = alloca i64
  %t1301 = alloca i64
  %t1292 = alloca i64
  %t1303 = alloca i64
  store i64 15, ptr %t1280
  %r1281 = load i64, ptr %t1280
  %r1282 = call i64 @rt_st(i64 %r1281)
  store i64 %r1282, ptr %t1283
  store i64 0, ptr %t1284
  %r1285 = load i64, ptr %t1283
  %r1286 = load i64, ptr %t1284
  %r1287 = icmp eq i64 %r1285, %r1286
  %r1288 = zext i1 %r1287 to i64
  store i64 %r1288, ptr %t1289
  %r1290 = load i64, ptr %t1289
  %r1291 = icmp ne i64 %r1290, 0
  store i64 zeroinitializer, ptr %t1292
  br i1 %r1291, label %L1293, label %L1295
L1293:
  store i64 15, ptr %t1296
  %r1297 = load i64, ptr %t1296
  store i64 1, ptr %t1298
  %r1299 = load i64, ptr %t1298
  %r1300 = call i64 @rt_set_st(i64 %r1297,i64 %r1299)
  store i64 %r1300, ptr %t1301
  call void @tr_panic_enter()
  store i64 0, ptr %t1292
  br label %L1295
L1295:
  %r1302 = call i64 @rt_m_prefix_text()
  store i64 %r1302, ptr %t1303
  ret i64 0
}
define i64 @rt_m_prefix_text() {
entry:
  %t1304 = alloca i64
  %t1307 = alloca i64
  %t1308 = alloca i64
  %t1311 = alloca i64
  %t1312 = alloca i64
  %t1315 = alloca i64
  %t1316 = alloca i64
  %t1319 = alloca i64
  %t1320 = alloca i64
  %t1323 = alloca i64
  %t1324 = alloca i64
  %t1327 = alloca i64
  %t1328 = alloca i64
  %t1331 = alloca i64
  %t1332 = alloca i64
  %t1335 = alloca i64
  %t1336 = alloca i64
  %t1339 = alloca i64
  %t1340 = alloca i64
  %t1343 = alloca i64
  %t1344 = alloca i64
  %t1347 = alloca i64
  %t1348 = alloca i64
  %t1351 = alloca i64
  %t1352 = alloca i64
  %t1355 = alloca i64
  %t1356 = alloca i64
  %t1359 = alloca i64
  store i64 116, ptr %t1304
  %r1305 = load i64, ptr %t1304
  %r1306 = call i64 @rt_err(i64 %r1305)
  store i64 %r1306, ptr %t1307
  store i64 114, ptr %t1308
  %r1309 = load i64, ptr %t1308
  %r1310 = call i64 @rt_err(i64 %r1309)
  store i64 %r1310, ptr %t1311
  store i64 97, ptr %t1312
  %r1313 = load i64, ptr %t1312
  %r1314 = call i64 @rt_err(i64 %r1313)
  store i64 %r1314, ptr %t1315
  store i64 105, ptr %t1316
  %r1317 = load i64, ptr %t1316
  %r1318 = call i64 @rt_err(i64 %r1317)
  store i64 %r1318, ptr %t1319
  store i64 110, ptr %t1320
  %r1321 = load i64, ptr %t1320
  %r1322 = call i64 @rt_err(i64 %r1321)
  store i64 %r1322, ptr %t1323
  store i64 58, ptr %t1324
  %r1325 = load i64, ptr %t1324
  %r1326 = call i64 @rt_err(i64 %r1325)
  store i64 %r1326, ptr %t1327
  store i64 32, ptr %t1328
  %r1329 = load i64, ptr %t1328
  %r1330 = call i64 @rt_err(i64 %r1329)
  store i64 %r1330, ptr %t1331
  store i64 112, ptr %t1332
  %r1333 = load i64, ptr %t1332
  %r1334 = call i64 @rt_err(i64 %r1333)
  store i64 %r1334, ptr %t1335
  store i64 97, ptr %t1336
  %r1337 = load i64, ptr %t1336
  %r1338 = call i64 @rt_err(i64 %r1337)
  store i64 %r1338, ptr %t1339
  store i64 110, ptr %t1340
  %r1341 = load i64, ptr %t1340
  %r1342 = call i64 @rt_err(i64 %r1341)
  store i64 %r1342, ptr %t1343
  store i64 105, ptr %t1344
  %r1345 = load i64, ptr %t1344
  %r1346 = call i64 @rt_err(i64 %r1345)
  store i64 %r1346, ptr %t1347
  store i64 99, ptr %t1348
  %r1349 = load i64, ptr %t1348
  %r1350 = call i64 @rt_err(i64 %r1349)
  store i64 %r1350, ptr %t1351
  store i64 58, ptr %t1352
  %r1353 = load i64, ptr %t1352
  %r1354 = call i64 @rt_err(i64 %r1353)
  store i64 %r1354, ptr %t1355
  store i64 32, ptr %t1356
  %r1357 = load i64, ptr %t1356
  %r1358 = call i64 @rt_err(i64 %r1357)
  store i64 %r1358, ptr %t1359
  ret i64 0
}
define i64 @rt_m_stats_a() {
entry:
  %t1360 = alloca i64
  %t1363 = alloca i64
  %t1364 = alloca i64
  %t1367 = alloca i64
  %t1368 = alloca i64
  %t1371 = alloca i64
  %t1372 = alloca i64
  %t1375 = alloca i64
  %t1376 = alloca i64
  %t1379 = alloca i64
  %t1380 = alloca i64
  %t1383 = alloca i64
  %t1384 = alloca i64
  %t1387 = alloca i64
  %t1388 = alloca i64
  %t1391 = alloca i64
  %t1392 = alloca i64
  %t1395 = alloca i64
  %t1396 = alloca i64
  %t1399 = alloca i64
  %t1400 = alloca i64
  %t1403 = alloca i64
  %t1404 = alloca i64
  %t1407 = alloca i64
  %t1408 = alloca i64
  %t1411 = alloca i64
  %t1412 = alloca i64
  %t1415 = alloca i64
  %t1416 = alloca i64
  %t1419 = alloca i64
  %t1420 = alloca i64
  %t1423 = alloca i64
  %t1424 = alloca i64
  %t1427 = alloca i64
  %t1428 = alloca i64
  %t1431 = alloca i64
  %t1432 = alloca i64
  %t1435 = alloca i64
  %t1436 = alloca i64
  %t1439 = alloca i64
  %t1440 = alloca i64
  %t1443 = alloca i64
  %t1444 = alloca i64
  %t1447 = alloca i64
  %t1448 = alloca i64
  %t1451 = alloca i64
  %t1452 = alloca i64
  %t1455 = alloca i64
  %t1456 = alloca i64
  %t1459 = alloca i64
  %t1460 = alloca i64
  %t1463 = alloca i64
  store i64 116, ptr %t1360
  %r1361 = load i64, ptr %t1360
  %r1362 = call i64 @rt_err(i64 %r1361)
  store i64 %r1362, ptr %t1363
  store i64 114, ptr %t1364
  %r1365 = load i64, ptr %t1364
  %r1366 = call i64 @rt_err(i64 %r1365)
  store i64 %r1366, ptr %t1367
  store i64 97, ptr %t1368
  %r1369 = load i64, ptr %t1368
  %r1370 = call i64 @rt_err(i64 %r1369)
  store i64 %r1370, ptr %t1371
  store i64 105, ptr %t1372
  %r1373 = load i64, ptr %t1372
  %r1374 = call i64 @rt_err(i64 %r1373)
  store i64 %r1374, ptr %t1375
  store i64 110, ptr %t1376
  %r1377 = load i64, ptr %t1376
  %r1378 = call i64 @rt_err(i64 %r1377)
  store i64 %r1378, ptr %t1379
  store i64 45, ptr %t1380
  %r1381 = load i64, ptr %t1380
  %r1382 = call i64 @rt_err(i64 %r1381)
  store i64 %r1382, ptr %t1383
  store i64 115, ptr %t1384
  %r1385 = load i64, ptr %t1384
  %r1386 = call i64 @rt_err(i64 %r1385)
  store i64 %r1386, ptr %t1387
  store i64 116, ptr %t1388
  %r1389 = load i64, ptr %t1388
  %r1390 = call i64 @rt_err(i64 %r1389)
  store i64 %r1390, ptr %t1391
  store i64 97, ptr %t1392
  %r1393 = load i64, ptr %t1392
  %r1394 = call i64 @rt_err(i64 %r1393)
  store i64 %r1394, ptr %t1395
  store i64 116, ptr %t1396
  %r1397 = load i64, ptr %t1396
  %r1398 = call i64 @rt_err(i64 %r1397)
  store i64 %r1398, ptr %t1399
  store i64 115, ptr %t1400
  %r1401 = load i64, ptr %t1400
  %r1402 = call i64 @rt_err(i64 %r1401)
  store i64 %r1402, ptr %t1403
  store i64 58, ptr %t1404
  %r1405 = load i64, ptr %t1404
  %r1406 = call i64 @rt_err(i64 %r1405)
  store i64 %r1406, ptr %t1407
  store i64 32, ptr %t1408
  %r1409 = load i64, ptr %t1408
  %r1410 = call i64 @rt_err(i64 %r1409)
  store i64 %r1410, ptr %t1411
  store i64 108, ptr %t1412
  %r1413 = load i64, ptr %t1412
  %r1414 = call i64 @rt_err(i64 %r1413)
  store i64 %r1414, ptr %t1415
  store i64 105, ptr %t1416
  %r1417 = load i64, ptr %t1416
  %r1418 = call i64 @rt_err(i64 %r1417)
  store i64 %r1418, ptr %t1419
  store i64 118, ptr %t1420
  %r1421 = load i64, ptr %t1420
  %r1422 = call i64 @rt_err(i64 %r1421)
  store i64 %r1422, ptr %t1423
  store i64 101, ptr %t1424
  %r1425 = load i64, ptr %t1424
  %r1426 = call i64 @rt_err(i64 %r1425)
  store i64 %r1426, ptr %t1427
  store i64 32, ptr %t1428
  %r1429 = load i64, ptr %t1428
  %r1430 = call i64 @rt_err(i64 %r1429)
  store i64 %r1430, ptr %t1431
  store i64 115, ptr %t1432
  %r1433 = load i64, ptr %t1432
  %r1434 = call i64 @rt_err(i64 %r1433)
  store i64 %r1434, ptr %t1435
  store i64 116, ptr %t1436
  %r1437 = load i64, ptr %t1436
  %r1438 = call i64 @rt_err(i64 %r1437)
  store i64 %r1438, ptr %t1439
  store i64 114, ptr %t1440
  %r1441 = load i64, ptr %t1440
  %r1442 = call i64 @rt_err(i64 %r1441)
  store i64 %r1442, ptr %t1443
  store i64 105, ptr %t1444
  %r1445 = load i64, ptr %t1444
  %r1446 = call i64 @rt_err(i64 %r1445)
  store i64 %r1446, ptr %t1447
  store i64 110, ptr %t1448
  %r1449 = load i64, ptr %t1448
  %r1450 = call i64 @rt_err(i64 %r1449)
  store i64 %r1450, ptr %t1451
  store i64 103, ptr %t1452
  %r1453 = load i64, ptr %t1452
  %r1454 = call i64 @rt_err(i64 %r1453)
  store i64 %r1454, ptr %t1455
  store i64 115, ptr %t1456
  %r1457 = load i64, ptr %t1456
  %r1458 = call i64 @rt_err(i64 %r1457)
  store i64 %r1458, ptr %t1459
  store i64 61, ptr %t1460
  %r1461 = load i64, ptr %t1460
  %r1462 = call i64 @rt_err(i64 %r1461)
  store i64 %r1462, ptr %t1463
  ret i64 0
}
define i64 @rt_m_stats_b() {
entry:
  %t1464 = alloca i64
  %t1467 = alloca i64
  %t1468 = alloca i64
  %t1471 = alloca i64
  %t1472 = alloca i64
  %t1475 = alloca i64
  %t1476 = alloca i64
  %t1479 = alloca i64
  %t1480 = alloca i64
  %t1483 = alloca i64
  %t1484 = alloca i64
  %t1487 = alloca i64
  store i64 32, ptr %t1464
  %r1465 = load i64, ptr %t1464
  %r1466 = call i64 @rt_err(i64 %r1465)
  store i64 %r1466, ptr %t1467
  store i64 118, ptr %t1468
  %r1469 = load i64, ptr %t1468
  %r1470 = call i64 @rt_err(i64 %r1469)
  store i64 %r1470, ptr %t1471
  store i64 101, ptr %t1472
  %r1473 = load i64, ptr %t1472
  %r1474 = call i64 @rt_err(i64 %r1473)
  store i64 %r1474, ptr %t1475
  store i64 99, ptr %t1476
  %r1477 = load i64, ptr %t1476
  %r1478 = call i64 @rt_err(i64 %r1477)
  store i64 %r1478, ptr %t1479
  store i64 115, ptr %t1480
  %r1481 = load i64, ptr %t1480
  %r1482 = call i64 @rt_err(i64 %r1481)
  store i64 %r1482, ptr %t1483
  store i64 61, ptr %t1484
  %r1485 = load i64, ptr %t1484
  %r1486 = call i64 @rt_err(i64 %r1485)
  store i64 %r1486, ptr %t1487
  ret i64 0
}
define i64 @rt_m_stats_c() {
entry:
  %t1488 = alloca i64
  %t1491 = alloca i64
  %t1492 = alloca i64
  %t1495 = alloca i64
  %t1496 = alloca i64
  %t1499 = alloca i64
  %t1500 = alloca i64
  %t1503 = alloca i64
  %t1504 = alloca i64
  %t1507 = alloca i64
  %t1508 = alloca i64
  %t1511 = alloca i64
  %t1512 = alloca i64
  %t1515 = alloca i64
  store i64 32, ptr %t1488
  %r1489 = load i64, ptr %t1488
  %r1490 = call i64 @rt_err(i64 %r1489)
  store i64 %r1490, ptr %t1491
  store i64 98, ptr %t1492
  %r1493 = load i64, ptr %t1492
  %r1494 = call i64 @rt_err(i64 %r1493)
  store i64 %r1494, ptr %t1495
  store i64 111, ptr %t1496
  %r1497 = load i64, ptr %t1496
  %r1498 = call i64 @rt_err(i64 %r1497)
  store i64 %r1498, ptr %t1499
  store i64 120, ptr %t1500
  %r1501 = load i64, ptr %t1500
  %r1502 = call i64 @rt_err(i64 %r1501)
  store i64 %r1502, ptr %t1503
  store i64 101, ptr %t1504
  %r1505 = load i64, ptr %t1504
  %r1506 = call i64 @rt_err(i64 %r1505)
  store i64 %r1506, ptr %t1507
  store i64 115, ptr %t1508
  %r1509 = load i64, ptr %t1508
  %r1510 = call i64 @rt_err(i64 %r1509)
  store i64 %r1510, ptr %t1511
  store i64 61, ptr %t1512
  %r1513 = load i64, ptr %t1512
  %r1514 = call i64 @rt_err(i64 %r1513)
  store i64 %r1514, ptr %t1515
  ret i64 0
}
define i64 @rt_m_stats_d() {
entry:
  %t1516 = alloca i64
  %t1519 = alloca i64
  %t1520 = alloca i64
  %t1523 = alloca i64
  %t1524 = alloca i64
  %t1527 = alloca i64
  %t1528 = alloca i64
  %t1531 = alloca i64
  %t1532 = alloca i64
  %t1535 = alloca i64
  %t1536 = alloca i64
  %t1539 = alloca i64
  %t1540 = alloca i64
  %t1543 = alloca i64
  %t1544 = alloca i64
  %t1547 = alloca i64
  %t1548 = alloca i64
  %t1551 = alloca i64
  %t1552 = alloca i64
  %t1555 = alloca i64
  %t1556 = alloca i64
  %t1559 = alloca i64
  %t1560 = alloca i64
  %t1563 = alloca i64
  %t1564 = alloca i64
  %t1567 = alloca i64
  %t1568 = alloca i64
  %t1571 = alloca i64
  store i64 32, ptr %t1516
  %r1517 = load i64, ptr %t1516
  %r1518 = call i64 @rt_err(i64 %r1517)
  store i64 %r1518, ptr %t1519
  store i64 104, ptr %t1520
  %r1521 = load i64, ptr %t1520
  %r1522 = call i64 @rt_err(i64 %r1521)
  store i64 %r1522, ptr %t1523
  store i64 105, ptr %t1524
  %r1525 = load i64, ptr %t1524
  %r1526 = call i64 @rt_err(i64 %r1525)
  store i64 %r1526, ptr %t1527
  store i64 103, ptr %t1528
  %r1529 = load i64, ptr %t1528
  %r1530 = call i64 @rt_err(i64 %r1529)
  store i64 %r1530, ptr %t1531
  store i64 104, ptr %t1532
  %r1533 = load i64, ptr %t1532
  %r1534 = call i64 @rt_err(i64 %r1533)
  store i64 %r1534, ptr %t1535
  store i64 32, ptr %t1536
  %r1537 = load i64, ptr %t1536
  %r1538 = call i64 @rt_err(i64 %r1537)
  store i64 %r1538, ptr %t1539
  store i64 115, ptr %t1540
  %r1541 = load i64, ptr %t1540
  %r1542 = call i64 @rt_err(i64 %r1541)
  store i64 %r1542, ptr %t1543
  store i64 116, ptr %t1544
  %r1545 = load i64, ptr %t1544
  %r1546 = call i64 @rt_err(i64 %r1545)
  store i64 %r1546, ptr %t1547
  store i64 114, ptr %t1548
  %r1549 = load i64, ptr %t1548
  %r1550 = call i64 @rt_err(i64 %r1549)
  store i64 %r1550, ptr %t1551
  store i64 105, ptr %t1552
  %r1553 = load i64, ptr %t1552
  %r1554 = call i64 @rt_err(i64 %r1553)
  store i64 %r1554, ptr %t1555
  store i64 110, ptr %t1556
  %r1557 = load i64, ptr %t1556
  %r1558 = call i64 @rt_err(i64 %r1557)
  store i64 %r1558, ptr %t1559
  store i64 103, ptr %t1560
  %r1561 = load i64, ptr %t1560
  %r1562 = call i64 @rt_err(i64 %r1561)
  store i64 %r1562, ptr %t1563
  store i64 115, ptr %t1564
  %r1565 = load i64, ptr %t1564
  %r1566 = call i64 @rt_err(i64 %r1565)
  store i64 %r1566, ptr %t1567
  store i64 61, ptr %t1568
  %r1569 = load i64, ptr %t1568
  %r1570 = call i64 @rt_err(i64 %r1569)
  store i64 %r1570, ptr %t1571
  ret i64 0
}
define i64 @rt_err_cstr(i64 %a52) {
entry:
  %t1572 = alloca i64
  %t1574 = alloca i64
  %t1576 = alloca i64
  %t1580 = alloca i64
  %t1583 = alloca i64
  %t1585 = alloca i64
  %t1587 = alloca i64
  %t1588 = alloca i64
  %t1593 = alloca i64
  %t1596 = alloca i64
  %t1602 = alloca i64
  %t1605 = alloca i64
  %t1606 = alloca i64
  %t1610 = alloca i64
  store i64 %a52, ptr %t1572
  %r1573 = load i64, ptr %t1572
  store i64 %r1573, ptr %t1574
  %r1575 = load i64, ptr %t1574
  store i64 %r1575, ptr %t1576
  br label %L1577
L1577:
  %r1579 = load i64, ptr %t1576
  store i64 %r1579, ptr %t1580
  %r1581 = load i64, ptr %t1580
  %r1582 = call i64 @rt_peek8(i64 %r1581)
  store i64 %r1582, ptr %t1583
  %r1584 = load i64, ptr %t1583
  store i64 %r1584, ptr %t1585
  %r1586 = load i64, ptr %t1585
  store i64 %r1586, ptr %t1587
  store i64 0, ptr %t1588
  %r1589 = load i64, ptr %t1587
  %r1590 = load i64, ptr %t1588
  %r1591 = icmp eq i64 %r1589, %r1590
  %r1592 = zext i1 %r1591 to i64
  store i64 %r1592, ptr %t1593
  %r1594 = load i64, ptr %t1593
  %r1595 = icmp ne i64 %r1594, 0
  store i64 zeroinitializer, ptr %t1596
  br i1 %r1595, label %L1597, label %L1599
L1597:
  br label %L1578
L1600:
  store i64 0, ptr %t1596
  br label %L1599
L1599:
  %r1601 = load i64, ptr %t1585
  store i64 %r1601, ptr %t1602
  %r1603 = load i64, ptr %t1602
  %r1604 = call i64 @rt_err(i64 %r1603)
  store i64 %r1604, ptr %t1605
  store i64 1, ptr %t1606
  %r1607 = load i64, ptr %t1576
  %r1608 = load i64, ptr %t1606
  %r1609 = call i64 @rt_wadd(i64 %r1607, i64 %r1608, i64 7)
  store i64 %r1609, ptr %t1610
  %r1611 = load i64, ptr %t1610
  store i64 %r1611, ptr %t1576
  br label %L1577
L1578:
  ret i64 0
}
define i64 @rt_err_int(i64 %a53) {
entry:
  %t1612 = alloca i64
  %t1614 = alloca i64
  %t1615 = alloca i64
  %t1620 = alloca i64
  %t1627 = alloca i64
  %t1630 = alloca i64
  %t1632 = alloca i64
  %t1633 = alloca i64
  %t1638 = alloca i64
  %t1646 = alloca i64
  %t1647 = alloca i64
  %t1651 = alloca i64
  %t1654 = alloca i64
  %t1641 = alloca i64
  %t1655 = alloca i64
  %t1657 = alloca i64
  %t1658 = alloca i64
  %t1662 = alloca i64
  %t1666 = alloca i64
  %t1669 = alloca i64
  %t1623 = alloca i64
  %t1672 = alloca i64
  %t1673 = alloca i64
  %t1678 = alloca i64
  %t1686 = alloca i64
  %t1687 = alloca i64
  %t1691 = alloca i64
  %t1694 = alloca i64
  %t1681 = alloca i64
  %t1695 = alloca i64
  %t1697 = alloca i64
  %t1698 = alloca i64
  %t1702 = alloca i64
  %t1706 = alloca i64
  %t1709 = alloca i64
  store i64 %a53, ptr %t1612
  %r1613 = load i64, ptr %t1612
  store i64 %r1613, ptr %t1614
  store i64 0, ptr %t1615
  %r1616 = load i64, ptr %t1614
  %r1617 = load i64, ptr %t1615
  %r1618 = icmp slt i64 %r1616, %r1617
  %r1619 = zext i1 %r1618 to i64
  store i64 %r1619, ptr %t1620
  %r1621 = load i64, ptr %t1620
  %r1622 = icmp ne i64 %r1621, 0
  store i64 zeroinitializer, ptr %t1623
  br i1 %r1622, label %L1624, label %L1626
L1624:
  store i64 45, ptr %t1627
  %r1628 = load i64, ptr %t1627
  %r1629 = call i64 @rt_err(i64 %r1628)
  store i64 %r1629, ptr %t1630
  %r1631 = load i64, ptr %t1612
  store i64 %r1631, ptr %t1632
  store i64 -10, ptr %t1633
  %r1634 = load i64, ptr %t1632
  %r1635 = load i64, ptr %t1633
  %r1636 = icmp sle i64 %r1634, %r1635
  %r1637 = zext i1 %r1636 to i64
  store i64 %r1637, ptr %t1638
  %r1639 = load i64, ptr %t1638
  %r1640 = icmp ne i64 %r1639, 0
  store i64 zeroinitializer, ptr %t1641
  br i1 %r1640, label %L1642, label %L1644
L1642:
  %r1645 = load i64, ptr %t1612
  store i64 %r1645, ptr %t1646
  store i64 10, ptr %t1647
  %r1648 = load i64, ptr %t1646
  %r1649 = load i64, ptr %t1647
  %r1650 = call i64 @rt_wquotient(i64 %r1648, i64 %r1649, i64 7)
  store i64 %r1650, ptr %t1651
  %r1652 = load i64, ptr %t1651
  %r1653 = call i64 @rt_err_digits_neg(i64 %r1652)
  store i64 %r1653, ptr %t1654
  store i64 0, ptr %t1641
  br label %L1644
L1644:
  store i64 48, ptr %t1655
  %r1656 = load i64, ptr %t1612
  store i64 %r1656, ptr %t1657
  store i64 10, ptr %t1658
  %r1659 = load i64, ptr %t1657
  %r1660 = load i64, ptr %t1658
  %r1661 = call i64 @rt_wremainder(i64 %r1659, i64 %r1660, i64 7)
  store i64 %r1661, ptr %t1662
  %r1663 = load i64, ptr %t1655
  %r1664 = load i64, ptr %t1662
  %r1665 = call i64 @rt_wsub(i64 %r1663, i64 %r1664, i64 7)
  store i64 %r1665, ptr %t1666
  %r1667 = load i64, ptr %t1666
  %r1668 = call i64 @rt_err(i64 %r1667)
  store i64 %r1668, ptr %t1669
  ret i64 0
L1670:
  store i64 0, ptr %t1623
  br label %L1626
L1626:
  %r1671 = load i64, ptr %t1612
  store i64 %r1671, ptr %t1672
  store i64 10, ptr %t1673
  %r1674 = load i64, ptr %t1672
  %r1675 = load i64, ptr %t1673
  %r1676 = icmp sge i64 %r1674, %r1675
  %r1677 = zext i1 %r1676 to i64
  store i64 %r1677, ptr %t1678
  %r1679 = load i64, ptr %t1678
  %r1680 = icmp ne i64 %r1679, 0
  store i64 zeroinitializer, ptr %t1681
  br i1 %r1680, label %L1682, label %L1684
L1682:
  %r1685 = load i64, ptr %t1612
  store i64 %r1685, ptr %t1686
  store i64 10, ptr %t1687
  %r1688 = load i64, ptr %t1686
  %r1689 = load i64, ptr %t1687
  %r1690 = call i64 @rt_wquotient(i64 %r1688, i64 %r1689, i64 7)
  store i64 %r1690, ptr %t1691
  %r1692 = load i64, ptr %t1691
  %r1693 = call i64 @rt_err_int(i64 %r1692)
  store i64 %r1693, ptr %t1694
  store i64 0, ptr %t1681
  br label %L1684
L1684:
  store i64 48, ptr %t1695
  %r1696 = load i64, ptr %t1612
  store i64 %r1696, ptr %t1697
  store i64 10, ptr %t1698
  %r1699 = load i64, ptr %t1697
  %r1700 = load i64, ptr %t1698
  %r1701 = call i64 @rt_wremainder(i64 %r1699, i64 %r1700, i64 7)
  store i64 %r1701, ptr %t1702
  %r1703 = load i64, ptr %t1695
  %r1704 = load i64, ptr %t1702
  %r1705 = call i64 @rt_wadd(i64 %r1703, i64 %r1704, i64 7)
  store i64 %r1705, ptr %t1706
  %r1707 = load i64, ptr %t1706
  %r1708 = call i64 @rt_err(i64 %r1707)
  store i64 %r1708, ptr %t1709
  ret i64 0
}
define i64 @rt_err_digits_neg(i64 %a54) {
entry:
  %t1710 = alloca i64
  %t1712 = alloca i64
  %t1713 = alloca i64
  %t1718 = alloca i64
  %t1726 = alloca i64
  %t1727 = alloca i64
  %t1731 = alloca i64
  %t1734 = alloca i64
  %t1721 = alloca i64
  %t1735 = alloca i64
  %t1737 = alloca i64
  %t1738 = alloca i64
  %t1742 = alloca i64
  %t1746 = alloca i64
  %t1749 = alloca i64
  store i64 %a54, ptr %t1710
  %r1711 = load i64, ptr %t1710
  store i64 %r1711, ptr %t1712
  store i64 -10, ptr %t1713
  %r1714 = load i64, ptr %t1712
  %r1715 = load i64, ptr %t1713
  %r1716 = icmp sle i64 %r1714, %r1715
  %r1717 = zext i1 %r1716 to i64
  store i64 %r1717, ptr %t1718
  %r1719 = load i64, ptr %t1718
  %r1720 = icmp ne i64 %r1719, 0
  store i64 zeroinitializer, ptr %t1721
  br i1 %r1720, label %L1722, label %L1724
L1722:
  %r1725 = load i64, ptr %t1710
  store i64 %r1725, ptr %t1726
  store i64 10, ptr %t1727
  %r1728 = load i64, ptr %t1726
  %r1729 = load i64, ptr %t1727
  %r1730 = call i64 @rt_wquotient(i64 %r1728, i64 %r1729, i64 7)
  store i64 %r1730, ptr %t1731
  %r1732 = load i64, ptr %t1731
  %r1733 = call i64 @rt_err_digits_neg(i64 %r1732)
  store i64 %r1733, ptr %t1734
  store i64 0, ptr %t1721
  br label %L1724
L1724:
  store i64 48, ptr %t1735
  %r1736 = load i64, ptr %t1710
  store i64 %r1736, ptr %t1737
  store i64 10, ptr %t1738
  %r1739 = load i64, ptr %t1737
  %r1740 = load i64, ptr %t1738
  %r1741 = call i64 @rt_wremainder(i64 %r1739, i64 %r1740, i64 7)
  store i64 %r1741, ptr %t1742
  %r1743 = load i64, ptr %t1735
  %r1744 = load i64, ptr %t1742
  %r1745 = call i64 @rt_wsub(i64 %r1743, i64 %r1744, i64 7)
  store i64 %r1745, ptr %t1746
  %r1747 = load i64, ptr %t1746
  %r1748 = call i64 @rt_err(i64 %r1747)
  store i64 %r1748, ptr %t1749
  ret i64 0
}
define i64 @rt_die() {
entry:
  %t1750 = alloca i64
  %t1753 = alloca i64
  %t1754 = alloca i64
  %t1757 = alloca i64
  %t1758 = alloca i64
  store i64 10, ptr %t1750
  %r1751 = load i64, ptr %t1750
  %r1752 = call i64 @rt_err(i64 %r1751)
  store i64 %r1752, ptr %t1753
  store i64 101, ptr %t1754
  %r1755 = load i64, ptr %t1754
  %r1756 = call i64 @rt_quit(i64 %r1755)
  store i64 %r1756, ptr %t1757
  store i64 0, ptr %t1758
  %r1759 = load i64, ptr %t1758
  ret i64 %r1759
}
define i64 @rt_panic_train(i64 %a55) {
entry:
  %t1760 = alloca i64
  %t1762 = alloca i64
  %t1764 = alloca i64
  %t1767 = alloca i64
  %t1769 = alloca i64
  store i64 %a55, ptr %t1760
  %r1761 = call i64 @rt_m_prefix()
  store i64 %r1761, ptr %t1762
  %r1763 = load i64, ptr %t1760
  store i64 %r1763, ptr %t1764
  %r1765 = load i64, ptr %t1764
  %r1766 = call i64 @rt_err_cstr(i64 %r1765)
  store i64 %r1766, ptr %t1767
  %r1768 = call i64 @rt_die()
  store i64 %r1768, ptr %t1769
  %r1770 = load i64, ptr %t1769
  ret i64 %r1770
}
define i64 @rt_demand(i64 %a56,i64 %a57) {
entry:
  %t1771 = alloca i64
  %t1772 = alloca i64
  %t1774 = alloca i64
  %t1775 = alloca i64
  %t1780 = alloca i64
  %t1787 = alloca i64
  %t1783 = alloca i64
  %t1791 = alloca i64
  %t1794 = alloca i64
  store i64 %a56, ptr %t1771
  store i64 %a57, ptr %t1772
  %r1773 = load i64, ptr %t1771
  store i64 %r1773, ptr %t1774
  store i64 0, ptr %t1775
  %r1776 = load i64, ptr %t1774
  %r1777 = load i64, ptr %t1775
  %r1778 = icmp ne i64 %r1776, %r1777
  %r1779 = zext i1 %r1778 to i64
  store i64 %r1779, ptr %t1780
  %r1781 = load i64, ptr %t1780
  %r1782 = icmp ne i64 %r1781, 0
  store i64 zeroinitializer, ptr %t1783
  br i1 %r1782, label %L1784, label %L1786
L1784:
  store i64 0, ptr %t1787
  %r1788 = load i64, ptr %t1787
  ret i64 %r1788
L1789:
  store i64 0, ptr %t1783
  br label %L1786
L1786:
  %r1790 = load i64, ptr %t1772
  store i64 %r1790, ptr %t1791
  %r1792 = load i64, ptr %t1791
  %r1793 = call i64 @rt_panic_train(i64 %r1792)
  store i64 %r1793, ptr %t1794
  %r1795 = load i64, ptr %t1794
  ret i64 %r1795
}
define i64 @rt_sv_fail() {
entry:
  %t1797 = alloca i64
  %t1799 = alloca i64
  %t1801 = alloca i64
  %r1796 = call i64 @rt_m_prefix()
  store i64 %r1796, ptr %t1797
  %r1798 = call i64 @rt_m_alloc()
  store i64 %r1798, ptr %t1799
  %r1800 = call i64 @rt_die()
  store i64 %r1800, ptr %t1801
  %r1802 = load i64, ptr %t1801
  ret i64 %r1802
}
define i64 @rt_max_word() {
entry:
  %t1803 = alloca i64
  store i64 9223372036854775807, ptr %t1803
  %r1804 = load i64, ptr %t1803
  ret i64 %r1804
}
define i64 @rt_grown_cap(i64 %a58,i64 %a59,i64 %a60) {
entry:
  %t1805 = alloca i64
  %t1806 = alloca i64
  %t1807 = alloca i64
  %t1809 = alloca i64
  %t1811 = alloca i64
  %t1813 = alloca i64
  %t1815 = alloca i64
  %t1820 = alloca i64
  %t1828 = alloca i64
  %t1823 = alloca i64
  %t1834 = alloca i64
  %t1836 = alloca i64
  %t1841 = alloca i64
  %t1845 = alloca i64
  %t1847 = alloca i64
  %t1848 = alloca i64
  %t1852 = alloca i64
  %t1857 = alloca i64
  %t1865 = alloca i64
  %t1860 = alloca i64
  %t1866 = alloca i64
  %t1870 = alloca i64
  %t1873 = alloca i64
  store i64 %a58, ptr %t1805
  store i64 %a59, ptr %t1806
  store i64 %a60, ptr %t1807
  %r1808 = load i64, ptr %t1805
  store i64 %r1808, ptr %t1809
  %r1810 = load i64, ptr %t1809
  store i64 %r1810, ptr %t1811
  %r1812 = load i64, ptr %t1811
  store i64 %r1812, ptr %t1813
  %r1814 = load i64, ptr %t1807
  store i64 %r1814, ptr %t1815
  %r1816 = load i64, ptr %t1813
  %r1817 = load i64, ptr %t1815
  %r1818 = icmp slt i64 %r1816, %r1817
  %r1819 = zext i1 %r1818 to i64
  store i64 %r1819, ptr %t1820
  %r1821 = load i64, ptr %t1820
  %r1822 = icmp ne i64 %r1821, 0
  store i64 zeroinitializer, ptr %t1823
  br i1 %r1822, label %L1824, label %L1826
L1824:
  %r1827 = load i64, ptr %t1807
  store i64 %r1827, ptr %t1828
  %r1829 = load i64, ptr %t1828
  store i64 %r1829, ptr %t1811
  store i64 0, ptr %t1823
  br label %L1826
L1826:
  br label %L1830
L1830:
  %r1833 = load i64, ptr %t1811
  store i64 %r1833, ptr %t1834
  %r1835 = load i64, ptr %t1806
  store i64 %r1835, ptr %t1836
  %r1837 = load i64, ptr %t1834
  %r1838 = load i64, ptr %t1836
  %r1839 = icmp slt i64 %r1837, %r1838
  %r1840 = zext i1 %r1839 to i64
  store i64 %r1840, ptr %t1841
  %r1842 = load i64, ptr %t1841
  %r1843 = icmp ne i64 %r1842, 0
  br i1 %r1843, label %L1831, label %L1832
L1831:
  %r1844 = load i64, ptr %t1811
  store i64 %r1844, ptr %t1845
  %r1846 = call i64 @rt_max_word()
  store i64 %r1846, ptr %t1847
  store i64 2, ptr %t1848
  %r1849 = load i64, ptr %t1847
  %r1850 = load i64, ptr %t1848
  %r1851 = call i64 @rt_wquotient(i64 %r1849, i64 %r1850, i64 7)
  store i64 %r1851, ptr %t1852
  %r1853 = load i64, ptr %t1845
  %r1854 = load i64, ptr %t1852
  %r1855 = icmp sgt i64 %r1853, %r1854
  %r1856 = zext i1 %r1855 to i64
  store i64 %r1856, ptr %t1857
  %r1858 = load i64, ptr %t1857
  %r1859 = icmp ne i64 %r1858, 0
  store i64 zeroinitializer, ptr %t1860
  br i1 %r1859, label %L1861, label %L1863
L1861:
  %r1864 = call i64 @rt_sv_fail()
  store i64 %r1864, ptr %t1865
  store i64 0, ptr %t1860
  br label %L1863
L1863:
  store i64 2, ptr %t1866
  %r1867 = load i64, ptr %t1811
  %r1868 = load i64, ptr %t1866
  %r1869 = call i64 @rt_wmul(i64 %r1867, i64 %r1868, i64 7)
  store i64 %r1869, ptr %t1870
  %r1871 = load i64, ptr %t1870
  store i64 %r1871, ptr %t1811
  br label %L1830
L1832:
  %r1872 = load i64, ptr %t1811
  store i64 %r1872, ptr %t1873
  %r1874 = load i64, ptr %t1873
  ret i64 %r1874
}
define i64 @rt_resize(i64 %a61,i64 %a62) {
entry:
  %t1875 = alloca i64
  %t1876 = alloca i64
  %t1878 = alloca i64
  %t1881 = alloca i64
  %t1886 = alloca i64
  %t1888 = alloca i64
  %t1890 = alloca i64
  %t1891 = alloca i64
  %t1896 = alloca i64
  %t1904 = alloca i64
  %t1899 = alloca i64
  %t1906 = alloca i64
  store i64 %a61, ptr %t1875
  store i64 %a62, ptr %t1876
  %r1877 = load i64, ptr %t1875
  store i64 %r1877, ptr %t1878
  %r1879 = load i64, ptr %t1878
  %r1880 = load i64, ptr %t1876
  store i64 %r1880, ptr %t1881
  %r1882 = load i64, ptr %t1881
  %r1883 = load i64, ptr %t1878
  %r1884 = load i64, ptr %t1881
  %r1885 = call i64 @realloc(i64 %r1883, i64 %r1884)
  store i64 %r1885, ptr %t1886
  %r1887 = load i64, ptr %t1886
  store i64 %r1887, ptr %t1888
  %r1889 = load i64, ptr %t1888
  store i64 %r1889, ptr %t1890
  store i64 0, ptr %t1891
  %r1892 = load i64, ptr %t1890
  %r1893 = load i64, ptr %t1891
  %r1894 = icmp eq i64 %r1892, %r1893
  %r1895 = zext i1 %r1894 to i64
  store i64 %r1895, ptr %t1896
  %r1897 = load i64, ptr %t1896
  %r1898 = icmp ne i64 %r1897, 0
  store i64 zeroinitializer, ptr %t1899
  br i1 %r1898, label %L1900, label %L1902
L1900:
  %r1903 = call i64 @rt_sv_fail()
  store i64 %r1903, ptr %t1904
  store i64 0, ptr %t1899
  br label %L1902
L1902:
  %r1905 = load i64, ptr %t1888
  store i64 %r1905, ptr %t1906
  %r1907 = load i64, ptr %t1906
  ret i64 %r1907
}
define i64 @rt_s_slot(i64 %a63) {
entry:
  %t1908 = alloca i64
  %t1909 = alloca i64
  %t1912 = alloca i64
  %t1914 = alloca i64
  %t1915 = alloca i64
  %t1919 = alloca i64
  %t1923 = alloca i64
  store i64 %a63, ptr %t1908
  store i64 0, ptr %t1909
  %r1910 = load i64, ptr %t1909
  %r1911 = call i64 @rt_st(i64 %r1910)
  store i64 %r1911, ptr %t1912
  %r1913 = load i64, ptr %t1908
  store i64 %r1913, ptr %t1914
  store i64 24, ptr %t1915
  %r1916 = load i64, ptr %t1914
  %r1917 = load i64, ptr %t1915
  %r1918 = call i64 @rt_wmul(i64 %r1916, i64 %r1917, i64 7)
  store i64 %r1918, ptr %t1919
  %r1920 = load i64, ptr %t1912
  %r1921 = load i64, ptr %t1919
  %r1922 = call i64 @rt_wadd(i64 %r1920, i64 %r1921, i64 7)
  store i64 %r1922, ptr %t1923
  %r1924 = load i64, ptr %t1923
  ret i64 %r1924
}
define i64 @rt_sv_handle() {
entry:
  %t1925 = alloca i64
  %t1927 = alloca i64
  %t1930 = alloca i64
  %t1931 = alloca i64
  %t1935 = alloca i64
  %t1938 = alloca i64
  %t1939 = alloca i64
  %t1942 = alloca i64
  %t1943 = alloca i64
  %t1947 = alloca i64
  %t1949 = alloca i64
  %t1951 = alloca i64
  %t1952 = alloca i64
  %t1957 = alloca i64
  %t1965 = alloca i64
  %t1968 = alloca i64
  %t1970 = alloca i64
  %t1971 = alloca i64
  %t1974 = alloca i64
  %t1977 = alloca i64
  %t1978 = alloca i64
  %t1982 = alloca i64
  %t1985 = alloca i64
  %t1987 = alloca i64
  %t1989 = alloca i64
  %t1992 = alloca i64
  %t1994 = alloca i64
  %t1995 = alloca i64
  %t1999 = alloca i64
  %t2001 = alloca i64
  %t2004 = alloca i64
  %t2006 = alloca i64
  %t2007 = alloca i64
  %t2011 = alloca i64
  %t2013 = alloca i64
  %t2016 = alloca i64
  %t2018 = alloca i64
  %t1960 = alloca i64
  %t2021 = alloca i64
  %t2024 = alloca i64
  %t2025 = alloca i64
  %t2028 = alloca i64
  %t2033 = alloca i64
  %t2040 = alloca i64
  %t2043 = alloca i64
  %t2044 = alloca i64
  %t2048 = alloca i64
  %t2050 = alloca i64
  %t2051 = alloca i64
  %t2054 = alloca i64
  %t2055 = alloca i64
  %t2060 = alloca i64
  %t2067 = alloca i64
  %t2063 = alloca i64
  %t2070 = alloca i64
  %t2072 = alloca i64
  %t2073 = alloca i64
  %t2077 = alloca i64
  %t2082 = alloca i64
  %t2090 = alloca i64
  %t2085 = alloca i64
  %t2091 = alloca i64
  %t2093 = alloca i64
  %t2096 = alloca i64
  %t2099 = alloca i64
  %t2100 = alloca i64
  %t2104 = alloca i64
  %t2107 = alloca i64
  %t2110 = alloca i64
  %t2111 = alloca i64
  %t2114 = alloca i64
  %t2117 = alloca i64
  %t2036 = alloca i64
  %t2118 = alloca i64
  %t2121 = alloca i64
  %t2123 = alloca i64
  %t2125 = alloca i64
  %t2128 = alloca i64
  %t2130 = alloca i64
  %t2132 = alloca i64
  %t2134 = alloca i64
  %t2137 = alloca i64
  %t2139 = alloca i64
  %t2140 = alloca i64
  %t2144 = alloca i64
  %t2146 = alloca i64
  %t2149 = alloca i64
  %t2151 = alloca i64
  %t2152 = alloca i64
  %t2156 = alloca i64
  %t2158 = alloca i64
  %t2161 = alloca i64
  %t2162 = alloca i64
  %t2165 = alloca i64
  %t2166 = alloca i64
  %t2170 = alloca i64
  %t2173 = alloca i64
  %t2175 = alloca i64
  store i64 4, ptr %t1925
  %r1926 = load i64, ptr %t1925
  store i64 4, ptr %t1927
  %r1928 = load i64, ptr %t1927
  %r1929 = call i64 @rt_st(i64 %r1928)
  store i64 %r1929, ptr %t1930
  store i64 1, ptr %t1931
  %r1932 = load i64, ptr %t1930
  %r1933 = load i64, ptr %t1931
  %r1934 = call i64 @rt_wadd(i64 %r1932, i64 %r1933, i64 7)
  store i64 %r1934, ptr %t1935
  %r1936 = load i64, ptr %t1935
  %r1937 = call i64 @rt_set_st(i64 %r1926,i64 %r1936)
  store i64 %r1937, ptr %t1938
  store i64 3, ptr %t1939
  %r1940 = load i64, ptr %t1939
  %r1941 = call i64 @rt_st(i64 %r1940)
  store i64 %r1941, ptr %t1942
  store i64 1, ptr %t1943
  %r1944 = load i64, ptr %t1942
  %r1945 = load i64, ptr %t1943
  %r1946 = call i64 @rt_wsub(i64 %r1944, i64 %r1945, i64 7)
  store i64 %r1946, ptr %t1947
  %r1948 = load i64, ptr %t1947
  store i64 %r1948, ptr %t1949
  %r1950 = load i64, ptr %t1949
  store i64 %r1950, ptr %t1951
  store i64 0, ptr %t1952
  %r1953 = load i64, ptr %t1951
  %r1954 = load i64, ptr %t1952
  %r1955 = icmp sge i64 %r1953, %r1954
  %r1956 = zext i1 %r1955 to i64
  store i64 %r1956, ptr %t1957
  %r1958 = load i64, ptr %t1957
  %r1959 = icmp ne i64 %r1958, 0
  store i64 zeroinitializer, ptr %t1960
  br i1 %r1959, label %L1961, label %L1963
L1961:
  %r1964 = load i64, ptr %t1949
  store i64 %r1964, ptr %t1965
  %r1966 = load i64, ptr %t1965
  %r1967 = call i64 @rt_s_slot(i64 %r1966)
  store i64 %r1967, ptr %t1968
  %r1969 = load i64, ptr %t1968
  store i64 %r1969, ptr %t1970
  store i64 3, ptr %t1971
  %r1972 = load i64, ptr %t1971
  %r1973 = load i64, ptr %t1970
  store i64 %r1973, ptr %t1974
  %r1975 = load i64, ptr %t1974
  %r1976 = call i64 @rt_peek(i64 %r1975)
  store i64 %r1976, ptr %t1977
  store i64 1, ptr %t1978
  %r1979 = load i64, ptr %t1977
  %r1980 = load i64, ptr %t1978
  %r1981 = call i64 @rt_wadd(i64 %r1979, i64 %r1980, i64 7)
  store i64 %r1981, ptr %t1982
  %r1983 = load i64, ptr %t1982
  %r1984 = call i64 @rt_set_st(i64 %r1972,i64 %r1983)
  store i64 %r1984, ptr %t1985
  %r1986 = load i64, ptr %t1970
  store i64 %r1986, ptr %t1987
  %r1988 = load i64, ptr %t1987
  store i64 0, ptr %t1989
  %r1990 = load i64, ptr %t1989
  %r1991 = call i64 @rt_poke(i64 %r1988,i64 %r1990)
  store i64 %r1991, ptr %t1992
  %r1993 = load i64, ptr %t1970
  store i64 %r1993, ptr %t1994
  store i64 8, ptr %t1995
  %r1996 = load i64, ptr %t1994
  %r1997 = load i64, ptr %t1995
  %r1998 = call i64 @rt_wadd(i64 %r1996, i64 %r1997, i64 7)
  store i64 %r1998, ptr %t1999
  %r2000 = load i64, ptr %t1999
  store i64 0, ptr %t2001
  %r2002 = load i64, ptr %t2001
  %r2003 = call i64 @rt_poke(i64 %r2000,i64 %r2002)
  store i64 %r2003, ptr %t2004
  %r2005 = load i64, ptr %t1970
  store i64 %r2005, ptr %t2006
  store i64 16, ptr %t2007
  %r2008 = load i64, ptr %t2006
  %r2009 = load i64, ptr %t2007
  %r2010 = call i64 @rt_wadd(i64 %r2008, i64 %r2009, i64 7)
  store i64 %r2010, ptr %t2011
  %r2012 = load i64, ptr %t2011
  store i64 0, ptr %t2013
  %r2014 = load i64, ptr %t2013
  %r2015 = call i64 @rt_poke(i64 %r2012,i64 %r2014)
  store i64 %r2015, ptr %t2016
  %r2017 = load i64, ptr %t1949
  store i64 %r2017, ptr %t2018
  %r2019 = load i64, ptr %t2018
  ret i64 %r2019
L2020:
  store i64 0, ptr %t1960
  br label %L1963
L1963:
  store i64 1, ptr %t2021
  %r2022 = load i64, ptr %t2021
  %r2023 = call i64 @rt_st(i64 %r2022)
  store i64 %r2023, ptr %t2024
  store i64 2, ptr %t2025
  %r2026 = load i64, ptr %t2025
  %r2027 = call i64 @rt_st(i64 %r2026)
  store i64 %r2027, ptr %t2028
  %r2029 = load i64, ptr %t2024
  %r2030 = load i64, ptr %t2028
  %r2031 = icmp eq i64 %r2029, %r2030
  %r2032 = zext i1 %r2031 to i64
  store i64 %r2032, ptr %t2033
  %r2034 = load i64, ptr %t2033
  %r2035 = icmp ne i64 %r2034, 0
  store i64 zeroinitializer, ptr %t2036
  br i1 %r2035, label %L2037, label %L2039
L2037:
  store i64 2, ptr %t2040
  %r2041 = load i64, ptr %t2040
  %r2042 = call i64 @rt_st(i64 %r2041)
  store i64 %r2042, ptr %t2043
  store i64 2, ptr %t2044
  %r2045 = load i64, ptr %t2043
  %r2046 = load i64, ptr %t2044
  %r2047 = call i64 @rt_wmul(i64 %r2045, i64 %r2046, i64 7)
  store i64 %r2047, ptr %t2048
  %r2049 = load i64, ptr %t2048
  store i64 %r2049, ptr %t2050
  store i64 2, ptr %t2051
  %r2052 = load i64, ptr %t2051
  %r2053 = call i64 @rt_st(i64 %r2052)
  store i64 %r2053, ptr %t2054
  store i64 16, ptr %t2055
  %r2056 = load i64, ptr %t2054
  %r2057 = load i64, ptr %t2055
  %r2058 = icmp slt i64 %r2056, %r2057
  %r2059 = zext i1 %r2058 to i64
  store i64 %r2059, ptr %t2060
  %r2061 = load i64, ptr %t2060
  %r2062 = icmp ne i64 %r2061, 0
  store i64 zeroinitializer, ptr %t2063
  br i1 %r2062, label %L2064, label %L2066
L2064:
  store i64 16, ptr %t2067
  %r2068 = load i64, ptr %t2067
  store i64 %r2068, ptr %t2050
  store i64 0, ptr %t2063
  br label %L2066
L2066:
  %r2069 = load i64, ptr %t2050
  store i64 %r2069, ptr %t2070
  %r2071 = call i64 @rt_max_word()
  store i64 %r2071, ptr %t2072
  store i64 24, ptr %t2073
  %r2074 = load i64, ptr %t2072
  %r2075 = load i64, ptr %t2073
  %r2076 = call i64 @rt_wquotient(i64 %r2074, i64 %r2075, i64 7)
  store i64 %r2076, ptr %t2077
  %r2078 = load i64, ptr %t2070
  %r2079 = load i64, ptr %t2077
  %r2080 = icmp sgt i64 %r2078, %r2079
  %r2081 = zext i1 %r2080 to i64
  store i64 %r2081, ptr %t2082
  %r2083 = load i64, ptr %t2082
  %r2084 = icmp ne i64 %r2083, 0
  store i64 zeroinitializer, ptr %t2085
  br i1 %r2084, label %L2086, label %L2088
L2086:
  %r2089 = call i64 @rt_sv_fail()
  store i64 %r2089, ptr %t2090
  store i64 0, ptr %t2085
  br label %L2088
L2088:
  store i64 0, ptr %t2091
  %r2092 = load i64, ptr %t2091
  store i64 0, ptr %t2093
  %r2094 = load i64, ptr %t2093
  %r2095 = call i64 @rt_st(i64 %r2094)
  store i64 %r2095, ptr %t2096
  %r2097 = load i64, ptr %t2096
  %r2098 = load i64, ptr %t2050
  store i64 %r2098, ptr %t2099
  store i64 24, ptr %t2100
  %r2101 = load i64, ptr %t2099
  %r2102 = load i64, ptr %t2100
  %r2103 = call i64 @rt_wmul(i64 %r2101, i64 %r2102, i64 7)
  store i64 %r2103, ptr %t2104
  %r2105 = load i64, ptr %t2104
  %r2106 = call i64 @rt_resize(i64 %r2097,i64 %r2105)
  store i64 %r2106, ptr %t2107
  %r2108 = load i64, ptr %t2107
  %r2109 = call i64 @rt_set_st(i64 %r2092,i64 %r2108)
  store i64 %r2109, ptr %t2110
  store i64 2, ptr %t2111
  %r2112 = load i64, ptr %t2111
  %r2113 = load i64, ptr %t2050
  store i64 %r2113, ptr %t2114
  %r2115 = load i64, ptr %t2114
  %r2116 = call i64 @rt_set_st(i64 %r2112,i64 %r2115)
  store i64 %r2116, ptr %t2117
  store i64 0, ptr %t2036
  br label %L2039
L2039:
  store i64 1, ptr %t2118
  %r2119 = load i64, ptr %t2118
  %r2120 = call i64 @rt_st(i64 %r2119)
  store i64 %r2120, ptr %t2121
  %r2122 = load i64, ptr %t2121
  store i64 %r2122, ptr %t2123
  %r2124 = load i64, ptr %t2123
  store i64 %r2124, ptr %t2125
  %r2126 = load i64, ptr %t2125
  %r2127 = call i64 @rt_s_slot(i64 %r2126)
  store i64 %r2127, ptr %t2128
  %r2129 = load i64, ptr %t2128
  store i64 %r2129, ptr %t2130
  %r2131 = load i64, ptr %t2130
  store i64 %r2131, ptr %t2132
  %r2133 = load i64, ptr %t2132
  store i64 0, ptr %t2134
  %r2135 = load i64, ptr %t2134
  %r2136 = call i64 @rt_poke(i64 %r2133,i64 %r2135)
  store i64 %r2136, ptr %t2137
  %r2138 = load i64, ptr %t2130
  store i64 %r2138, ptr %t2139
  store i64 8, ptr %t2140
  %r2141 = load i64, ptr %t2139
  %r2142 = load i64, ptr %t2140
  %r2143 = call i64 @rt_wadd(i64 %r2141, i64 %r2142, i64 7)
  store i64 %r2143, ptr %t2144
  %r2145 = load i64, ptr %t2144
  store i64 0, ptr %t2146
  %r2147 = load i64, ptr %t2146
  %r2148 = call i64 @rt_poke(i64 %r2145,i64 %r2147)
  store i64 %r2148, ptr %t2149
  %r2150 = load i64, ptr %t2130
  store i64 %r2150, ptr %t2151
  store i64 16, ptr %t2152
  %r2153 = load i64, ptr %t2151
  %r2154 = load i64, ptr %t2152
  %r2155 = call i64 @rt_wadd(i64 %r2153, i64 %r2154, i64 7)
  store i64 %r2155, ptr %t2156
  %r2157 = load i64, ptr %t2156
  store i64 0, ptr %t2158
  %r2159 = load i64, ptr %t2158
  %r2160 = call i64 @rt_poke(i64 %r2157,i64 %r2159)
  store i64 %r2160, ptr %t2161
  store i64 1, ptr %t2162
  %r2163 = load i64, ptr %t2162
  %r2164 = load i64, ptr %t2123
  store i64 %r2164, ptr %t2165
  store i64 1, ptr %t2166
  %r2167 = load i64, ptr %t2165
  %r2168 = load i64, ptr %t2166
  %r2169 = call i64 @rt_wadd(i64 %r2167, i64 %r2168, i64 7)
  store i64 %r2169, ptr %t2170
  %r2171 = load i64, ptr %t2170
  %r2172 = call i64 @rt_set_st(i64 %r2163,i64 %r2171)
  store i64 %r2172, ptr %t2173
  %r2174 = load i64, ptr %t2123
  store i64 %r2174, ptr %t2175
  %r2176 = load i64, ptr %t2175
  ret i64 %r2176
}
define i64 @rt_sv_obj(i64 %a64) {
entry:
  %t2177 = alloca i64
  %t2179 = alloca i64
  %t2180 = alloca i64
  %t2185 = alloca i64
  %t2187 = alloca i64
  %t2193 = alloca i64
  %t2194 = alloca i64
  %t2197 = alloca i64
  %t2202 = alloca i64
  %t2211 = alloca i64
  %t2213 = alloca i64
  %t2215 = alloca i64
  %t2206 = alloca i64
  %t2217 = alloca i64
  %t2220 = alloca i64
  %t2222 = alloca i64
  %t2224 = alloca i64
  %t2225 = alloca i64
  %t2229 = alloca i64
  %t2232 = alloca i64
  %t2233 = alloca i64
  %t2238 = alloca i64
  %t2246 = alloca i64
  %t2248 = alloca i64
  %t2250 = alloca i64
  %t2241 = alloca i64
  %t2252 = alloca i64
  store i64 %a64, ptr %t2177
  %r2178 = load i64, ptr %t2177
  store i64 %r2178, ptr %t2179
  store i64 0, ptr %t2180
  %r2181 = load i64, ptr %t2179
  %r2182 = load i64, ptr %t2180
  %r2183 = icmp slt i64 %r2181, %r2182
  %r2184 = zext i1 %r2183 to i64
  store i64 %r2184, ptr %t2185
  %r2186 = load i64, ptr %t2185
  store i64 %r2186, ptr %t2187
  %r2188 = load i64, ptr %t2187
  %r2189 = icmp ne i64 %r2188, 0
  br i1 %r2189, label %L2191, label %L2190
L2190:
  %r2192 = load i64, ptr %t2177
  store i64 %r2192, ptr %t2193
  store i64 1, ptr %t2194
  %r2195 = load i64, ptr %t2194
  %r2196 = call i64 @rt_st(i64 %r2195)
  store i64 %r2196, ptr %t2197
  %r2198 = load i64, ptr %t2193
  %r2199 = load i64, ptr %t2197
  %r2200 = icmp sge i64 %r2198, %r2199
  %r2201 = zext i1 %r2200 to i64
  store i64 %r2201, ptr %t2202
  %r2203 = load i64, ptr %t2202
  store i64 %r2203, ptr %t2187
  br label %L2191
L2191:
  %r2204 = load i64, ptr %t2187
  %r2205 = icmp ne i64 %r2204, 0
  store i64 zeroinitializer, ptr %t2206
  br i1 %r2205, label %L2207, label %L2209
L2207:
  %r2210 = call i64 @rt_m_prefix()
  store i64 %r2210, ptr %t2211
  %r2212 = call i64 @rt_m_str_range()
  store i64 %r2212, ptr %t2213
  %r2214 = call i64 @rt_die()
  store i64 %r2214, ptr %t2215
  store i64 0, ptr %t2206
  br label %L2209
L2209:
  %r2216 = load i64, ptr %t2177
  store i64 %r2216, ptr %t2217
  %r2218 = load i64, ptr %t2217
  %r2219 = call i64 @rt_s_slot(i64 %r2218)
  store i64 %r2219, ptr %t2220
  %r2221 = load i64, ptr %t2220
  store i64 %r2221, ptr %t2222
  %r2223 = load i64, ptr %t2222
  store i64 %r2223, ptr %t2224
  store i64 8, ptr %t2225
  %r2226 = load i64, ptr %t2224
  %r2227 = load i64, ptr %t2225
  %r2228 = call i64 @rt_wadd(i64 %r2226, i64 %r2227, i64 7)
  store i64 %r2228, ptr %t2229
  %r2230 = load i64, ptr %t2229
  %r2231 = call i64 @rt_peek(i64 %r2230)
  store i64 %r2231, ptr %t2232
  store i64 -1, ptr %t2233
  %r2234 = load i64, ptr %t2232
  %r2235 = load i64, ptr %t2233
  %r2236 = icmp eq i64 %r2234, %r2235
  %r2237 = zext i1 %r2236 to i64
  store i64 %r2237, ptr %t2238
  %r2239 = load i64, ptr %t2238
  %r2240 = icmp ne i64 %r2239, 0
  store i64 zeroinitializer, ptr %t2241
  br i1 %r2240, label %L2242, label %L2244
L2242:
  %r2245 = call i64 @rt_m_prefix()
  store i64 %r2245, ptr %t2246
  %r2247 = call i64 @rt_m_str_freed()
  store i64 %r2247, ptr %t2248
  %r2249 = call i64 @rt_die()
  store i64 %r2249, ptr %t2250
  store i64 0, ptr %t2241
  br label %L2244
L2244:
  %r2251 = load i64, ptr %t2222
  store i64 %r2251, ptr %t2252
  %r2253 = load i64, ptr %t2252
  ret i64 %r2253
}
define i64 @rt_s_reserve(i64 %a65,i64 %a66) {
entry:
  %t2254 = alloca i64
  %t2255 = alloca i64
  %t2257 = alloca i64
  %t2259 = alloca i64
  %t2260 = alloca i64
  %t2264 = alloca i64
  %t2267 = alloca i64
  %t2272 = alloca i64
  %t2280 = alloca i64
  %t2281 = alloca i64
  %t2285 = alloca i64
  %t2288 = alloca i64
  %t2291 = alloca i64
  %t2293 = alloca i64
  %t2296 = alloca i64
  %t2298 = alloca i64
  %t2300 = alloca i64
  %t2301 = alloca i64
  %t2305 = alloca i64
  %t2308 = alloca i64
  %t2309 = alloca i64
  %t2313 = alloca i64
  %t2316 = alloca i64
  %t2319 = alloca i64
  %t2322 = alloca i64
  %t2325 = alloca i64
  %t2327 = alloca i64
  %t2328 = alloca i64
  %t2332 = alloca i64
  %t2335 = alloca i64
  %t2338 = alloca i64
  %t2275 = alloca i64
  store i64 %a65, ptr %t2254
  store i64 %a66, ptr %t2255
  %r2256 = load i64, ptr %t2255
  store i64 %r2256, ptr %t2257
  %r2258 = load i64, ptr %t2254
  store i64 %r2258, ptr %t2259
  store i64 8, ptr %t2260
  %r2261 = load i64, ptr %t2259
  %r2262 = load i64, ptr %t2260
  %r2263 = call i64 @rt_wadd(i64 %r2261, i64 %r2262, i64 7)
  store i64 %r2263, ptr %t2264
  %r2265 = load i64, ptr %t2264
  %r2266 = call i64 @rt_peek(i64 %r2265)
  store i64 %r2266, ptr %t2267
  %r2268 = load i64, ptr %t2257
  %r2269 = load i64, ptr %t2267
  %r2270 = icmp sgt i64 %r2268, %r2269
  %r2271 = zext i1 %r2270 to i64
  store i64 %r2271, ptr %t2272
  %r2273 = load i64, ptr %t2272
  %r2274 = icmp ne i64 %r2273, 0
  store i64 zeroinitializer, ptr %t2275
  br i1 %r2274, label %L2276, label %L2278
L2276:
  %r2279 = load i64, ptr %t2254
  store i64 %r2279, ptr %t2280
  store i64 8, ptr %t2281
  %r2282 = load i64, ptr %t2280
  %r2283 = load i64, ptr %t2281
  %r2284 = call i64 @rt_wadd(i64 %r2282, i64 %r2283, i64 7)
  store i64 %r2284, ptr %t2285
  %r2286 = load i64, ptr %t2285
  %r2287 = call i64 @rt_peek(i64 %r2286)
  store i64 %r2287, ptr %t2288
  %r2289 = load i64, ptr %t2288
  %r2290 = load i64, ptr %t2255
  store i64 %r2290, ptr %t2291
  %r2292 = load i64, ptr %t2291
  store i64 16, ptr %t2293
  %r2294 = load i64, ptr %t2293
  %r2295 = call i64 @rt_grown_cap(i64 %r2289,i64 %r2292,i64 %r2294)
  store i64 %r2295, ptr %t2296
  %r2297 = load i64, ptr %t2296
  store i64 %r2297, ptr %t2298
  %r2299 = load i64, ptr %t2254
  store i64 %r2299, ptr %t2300
  store i64 16, ptr %t2301
  %r2302 = load i64, ptr %t2300
  %r2303 = load i64, ptr %t2301
  %r2304 = call i64 @rt_wadd(i64 %r2302, i64 %r2303, i64 7)
  store i64 %r2304, ptr %t2305
  %r2306 = load i64, ptr %t2305
  %r2307 = load i64, ptr %t2254
  store i64 %r2307, ptr %t2308
  store i64 16, ptr %t2309
  %r2310 = load i64, ptr %t2308
  %r2311 = load i64, ptr %t2309
  %r2312 = call i64 @rt_wadd(i64 %r2310, i64 %r2311, i64 7)
  store i64 %r2312, ptr %t2313
  %r2314 = load i64, ptr %t2313
  %r2315 = call i64 @rt_peek(i64 %r2314)
  store i64 %r2315, ptr %t2316
  %r2317 = load i64, ptr %t2316
  %r2318 = load i64, ptr %t2298
  store i64 %r2318, ptr %t2319
  %r2320 = load i64, ptr %t2319
  %r2321 = call i64 @rt_resize(i64 %r2317,i64 %r2320)
  store i64 %r2321, ptr %t2322
  %r2323 = load i64, ptr %t2322
  %r2324 = call i64 @rt_poke(i64 %r2306,i64 %r2323)
  store i64 %r2324, ptr %t2325
  %r2326 = load i64, ptr %t2254
  store i64 %r2326, ptr %t2327
  store i64 8, ptr %t2328
  %r2329 = load i64, ptr %t2327
  %r2330 = load i64, ptr %t2328
  %r2331 = call i64 @rt_wadd(i64 %r2329, i64 %r2330, i64 7)
  store i64 %r2331, ptr %t2332
  %r2333 = load i64, ptr %t2332
  %r2334 = load i64, ptr %t2298
  store i64 %r2334, ptr %t2335
  %r2336 = load i64, ptr %t2335
  %r2337 = call i64 @rt_poke(i64 %r2333,i64 %r2336)
  store i64 %r2337, ptr %t2338
  store i64 0, ptr %t2275
  br label %L2278
L2278:
  %r2339 = load i64, ptr %t2275
  ret i64 %r2339
}
define i64 @rt_str_free(i64 %a67) {
entry:
  %t2340 = alloca i64
  %t2342 = alloca i64
  %t2343 = alloca i64
  %t2348 = alloca i64
  %t2355 = alloca i64
  %t2351 = alloca i64
  %t2359 = alloca i64
  %t2362 = alloca i64
  %t2364 = alloca i64
  %t2366 = alloca i64
  %t2367 = alloca i64
  %t2371 = alloca i64
  %t2374 = alloca i64
  %t2378 = alloca i64
  %t2379 = alloca i64
  %t2383 = alloca i64
  %t2385 = alloca i64
  %t2388 = alloca i64
  %t2390 = alloca i64
  %t2391 = alloca i64
  %t2395 = alloca i64
  %t2397 = alloca i64
  %t2400 = alloca i64
  %t2402 = alloca i64
  %t2404 = alloca i64
  %t2407 = alloca i64
  %t2408 = alloca i64
  %t2412 = alloca i64
  %t2415 = alloca i64
  %t2416 = alloca i64
  %t2419 = alloca i64
  %t2420 = alloca i64
  %t2424 = alloca i64
  %t2427 = alloca i64
  %t2428 = alloca i64
  %t2430 = alloca i64
  %t2433 = alloca i64
  %t2434 = alloca i64
  %t2438 = alloca i64
  %t2441 = alloca i64
  %t2442 = alloca i64
  store i64 %a67, ptr %t2340
  %r2341 = load i64, ptr %t2340
  store i64 %r2341, ptr %t2342
  store i64 -1, ptr %t2343
  %r2344 = load i64, ptr %t2342
  %r2345 = load i64, ptr %t2343
  %r2346 = icmp eq i64 %r2344, %r2345
  %r2347 = zext i1 %r2346 to i64
  store i64 %r2347, ptr %t2348
  %r2349 = load i64, ptr %t2348
  %r2350 = icmp ne i64 %r2349, 0
  store i64 zeroinitializer, ptr %t2351
  br i1 %r2350, label %L2352, label %L2354
L2352:
  store i64 0, ptr %t2355
  %r2356 = load i64, ptr %t2355
  ret i64 %r2356
L2357:
  store i64 0, ptr %t2351
  br label %L2354
L2354:
  %r2358 = load i64, ptr %t2340
  store i64 %r2358, ptr %t2359
  %r2360 = load i64, ptr %t2359
  %r2361 = call i64 @rt_sv_obj(i64 %r2360)
  store i64 %r2361, ptr %t2362
  %r2363 = load i64, ptr %t2362
  store i64 %r2363, ptr %t2364
  %r2365 = load i64, ptr %t2364
  store i64 %r2365, ptr %t2366
  store i64 16, ptr %t2367
  %r2368 = load i64, ptr %t2366
  %r2369 = load i64, ptr %t2367
  %r2370 = call i64 @rt_wadd(i64 %r2368, i64 %r2369, i64 7)
  store i64 %r2370, ptr %t2371
  %r2372 = load i64, ptr %t2371
  %r2373 = call i64 @rt_peek(i64 %r2372)
  store i64 %r2373, ptr %t2374
  %r2375 = load i64, ptr %t2374
  %r2376 = load i64, ptr %t2374
  call void @free(i64 %r2376)
  %r2377 = load i64, ptr %t2364
  store i64 %r2377, ptr %t2378
  store i64 16, ptr %t2379
  %r2380 = load i64, ptr %t2378
  %r2381 = load i64, ptr %t2379
  %r2382 = call i64 @rt_wadd(i64 %r2380, i64 %r2381, i64 7)
  store i64 %r2382, ptr %t2383
  %r2384 = load i64, ptr %t2383
  store i64 0, ptr %t2385
  %r2386 = load i64, ptr %t2385
  %r2387 = call i64 @rt_poke(i64 %r2384,i64 %r2386)
  store i64 %r2387, ptr %t2388
  %r2389 = load i64, ptr %t2364
  store i64 %r2389, ptr %t2390
  store i64 8, ptr %t2391
  %r2392 = load i64, ptr %t2390
  %r2393 = load i64, ptr %t2391
  %r2394 = call i64 @rt_wadd(i64 %r2392, i64 %r2393, i64 7)
  store i64 %r2394, ptr %t2395
  %r2396 = load i64, ptr %t2395
  store i64 -1, ptr %t2397
  %r2398 = load i64, ptr %t2397
  %r2399 = call i64 @rt_poke(i64 %r2396,i64 %r2398)
  store i64 %r2399, ptr %t2400
  %r2401 = load i64, ptr %t2364
  store i64 %r2401, ptr %t2402
  %r2403 = load i64, ptr %t2402
  store i64 3, ptr %t2404
  %r2405 = load i64, ptr %t2404
  %r2406 = call i64 @rt_st(i64 %r2405)
  store i64 %r2406, ptr %t2407
  store i64 1, ptr %t2408
  %r2409 = load i64, ptr %t2407
  %r2410 = load i64, ptr %t2408
  %r2411 = call i64 @rt_wsub(i64 %r2409, i64 %r2410, i64 7)
  store i64 %r2411, ptr %t2412
  %r2413 = load i64, ptr %t2412
  %r2414 = call i64 @rt_poke(i64 %r2403,i64 %r2413)
  store i64 %r2414, ptr %t2415
  store i64 3, ptr %t2416
  %r2417 = load i64, ptr %t2416
  %r2418 = load i64, ptr %t2340
  store i64 %r2418, ptr %t2419
  store i64 1, ptr %t2420
  %r2421 = load i64, ptr %t2419
  %r2422 = load i64, ptr %t2420
  %r2423 = call i64 @rt_wadd(i64 %r2421, i64 %r2422, i64 7)
  store i64 %r2423, ptr %t2424
  %r2425 = load i64, ptr %t2424
  %r2426 = call i64 @rt_set_st(i64 %r2417,i64 %r2425)
  store i64 %r2426, ptr %t2427
  store i64 4, ptr %t2428
  %r2429 = load i64, ptr %t2428
  store i64 4, ptr %t2430
  %r2431 = load i64, ptr %t2430
  %r2432 = call i64 @rt_st(i64 %r2431)
  store i64 %r2432, ptr %t2433
  store i64 1, ptr %t2434
  %r2435 = load i64, ptr %t2433
  %r2436 = load i64, ptr %t2434
  %r2437 = call i64 @rt_wsub(i64 %r2435, i64 %r2436, i64 7)
  store i64 %r2437, ptr %t2438
  %r2439 = load i64, ptr %t2438
  %r2440 = call i64 @rt_set_st(i64 %r2429,i64 %r2439)
  store i64 %r2440, ptr %t2441
  store i64 0, ptr %t2442
  %r2443 = load i64, ptr %t2442
  ret i64 %r2443
}
define i64 @rt_str_new() {
entry:
  %t2445 = alloca i64
  %r2444 = call i64 @rt_sv_handle()
  store i64 %r2444, ptr %t2445
  %r2446 = load i64, ptr %t2445
  ret i64 %r2446
}
define i64 @rt_str_copy(i64 %a68) {
entry:
  %t2447 = alloca i64
  %t2449 = alloca i64
  %t2452 = alloca i64
  %t2455 = alloca i64
  %t2457 = alloca i64
  %t2459 = alloca i64
  %t2461 = alloca i64
  %t2463 = alloca i64
  %t2464 = alloca i64
  %t2469 = alloca i64
  %t2477 = alloca i64
  %t2480 = alloca i64
  %t2482 = alloca i64
  %t2484 = alloca i64
  %t2487 = alloca i64
  %t2490 = alloca i64
  %t2492 = alloca i64
  %t2493 = alloca i64
  %t2497 = alloca i64
  %t2500 = alloca i64
  %t2503 = alloca i64
  %t2506 = alloca i64
  %t2507 = alloca i64
  %t2511 = alloca i64
  %t2514 = alloca i64
  %t2517 = alloca i64
  %t2523 = alloca i64
  %t2525 = alloca i64
  %t2528 = alloca i64
  %t2531 = alloca i64
  %t2472 = alloca i64
  %t2533 = alloca i64
  store i64 %a68, ptr %t2447
  %r2448 = load i64, ptr %t2447
  store i64 %r2448, ptr %t2449
  %r2450 = load i64, ptr %t2449
  %r2451 = call i64 @rt_sv_obj(i64 %r2450)
  store i64 %r2451, ptr %t2452
  %r2453 = load i64, ptr %t2452
  %r2454 = call i64 @rt_peek(i64 %r2453)
  store i64 %r2454, ptr %t2455
  %r2456 = load i64, ptr %t2455
  store i64 %r2456, ptr %t2457
  %r2458 = call i64 @rt_sv_handle()
  store i64 %r2458, ptr %t2459
  %r2460 = load i64, ptr %t2459
  store i64 %r2460, ptr %t2461
  %r2462 = load i64, ptr %t2457
  store i64 %r2462, ptr %t2463
  store i64 0, ptr %t2464
  %r2465 = load i64, ptr %t2463
  %r2466 = load i64, ptr %t2464
  %r2467 = icmp sgt i64 %r2465, %r2466
  %r2468 = zext i1 %r2467 to i64
  store i64 %r2468, ptr %t2469
  %r2470 = load i64, ptr %t2469
  %r2471 = icmp ne i64 %r2470, 0
  store i64 zeroinitializer, ptr %t2472
  br i1 %r2471, label %L2473, label %L2475
L2473:
  %r2476 = load i64, ptr %t2461
  store i64 %r2476, ptr %t2477
  %r2478 = load i64, ptr %t2477
  %r2479 = call i64 @rt_sv_obj(i64 %r2478)
  store i64 %r2479, ptr %t2480
  %r2481 = load i64, ptr %t2480
  store i64 %r2481, ptr %t2482
  %r2483 = load i64, ptr %t2482
  store i64 %r2483, ptr %t2484
  %r2485 = load i64, ptr %t2484
  %r2486 = load i64, ptr %t2457
  store i64 %r2486, ptr %t2487
  %r2488 = load i64, ptr %t2487
  %r2489 = call i64 @rt_s_reserve(i64 %r2485,i64 %r2488)
  store i64 %r2489, ptr %t2490
  %r2491 = load i64, ptr %t2482
  store i64 %r2491, ptr %t2492
  store i64 16, ptr %t2493
  %r2494 = load i64, ptr %t2492
  %r2495 = load i64, ptr %t2493
  %r2496 = call i64 @rt_wadd(i64 %r2494, i64 %r2495, i64 7)
  store i64 %r2496, ptr %t2497
  %r2498 = load i64, ptr %t2497
  %r2499 = call i64 @rt_peek(i64 %r2498)
  store i64 %r2499, ptr %t2500
  %r2501 = load i64, ptr %t2500
  %r2502 = load i64, ptr %t2447
  store i64 %r2502, ptr %t2503
  %r2504 = load i64, ptr %t2503
  %r2505 = call i64 @rt_sv_obj(i64 %r2504)
  store i64 %r2505, ptr %t2506
  store i64 16, ptr %t2507
  %r2508 = load i64, ptr %t2506
  %r2509 = load i64, ptr %t2507
  %r2510 = call i64 @rt_wadd(i64 %r2508, i64 %r2509, i64 7)
  store i64 %r2510, ptr %t2511
  %r2512 = load i64, ptr %t2511
  %r2513 = call i64 @rt_peek(i64 %r2512)
  store i64 %r2513, ptr %t2514
  %r2515 = load i64, ptr %t2514
  %r2516 = load i64, ptr %t2457
  store i64 %r2516, ptr %t2517
  %r2518 = load i64, ptr %t2517
  %r2519 = load i64, ptr %t2500
  %r2520 = load i64, ptr %t2514
  %r2521 = load i64, ptr %t2517
  %r2522 = call i64 @memcpy(i64 %r2519, i64 %r2520, i64 %r2521)
  store i64 %r2522, ptr %t2523
  %r2524 = load i64, ptr %t2482
  store i64 %r2524, ptr %t2525
  %r2526 = load i64, ptr %t2525
  %r2527 = load i64, ptr %t2457
  store i64 %r2527, ptr %t2528
  %r2529 = load i64, ptr %t2528
  %r2530 = call i64 @rt_poke(i64 %r2526,i64 %r2529)
  store i64 %r2530, ptr %t2531
  store i64 0, ptr %t2472
  br label %L2475
L2475:
  %r2532 = load i64, ptr %t2461
  store i64 %r2532, ptr %t2533
  %r2534 = load i64, ptr %t2533
  ret i64 %r2534
}
define i64 @rt_str_push_byte(i64 %a69,i64 %a70) {
entry:
  %t2535 = alloca i64
  %t2536 = alloca i64
  %t2538 = alloca i64
  %t2541 = alloca i64
  %t2543 = alloca i64
  %t2545 = alloca i64
  %t2548 = alloca i64
  %t2550 = alloca i64
  %t2552 = alloca i64
  %t2555 = alloca i64
  %t2556 = alloca i64
  %t2560 = alloca i64
  %t2563 = alloca i64
  %t2565 = alloca i64
  %t2566 = alloca i64
  %t2570 = alloca i64
  %t2573 = alloca i64
  %t2575 = alloca i64
  %t2579 = alloca i64
  %t2582 = alloca i64
  %t2585 = alloca i64
  %t2587 = alloca i64
  %t2590 = alloca i64
  %t2591 = alloca i64
  %t2595 = alloca i64
  %t2598 = alloca i64
  %t2599 = alloca i64
  store i64 %a69, ptr %t2535
  store i64 %a70, ptr %t2536
  %r2537 = load i64, ptr %t2535
  store i64 %r2537, ptr %t2538
  %r2539 = load i64, ptr %t2538
  %r2540 = call i64 @rt_sv_obj(i64 %r2539)
  store i64 %r2540, ptr %t2541
  %r2542 = load i64, ptr %t2541
  store i64 %r2542, ptr %t2543
  %r2544 = load i64, ptr %t2543
  store i64 %r2544, ptr %t2545
  %r2546 = load i64, ptr %t2545
  %r2547 = call i64 @rt_peek(i64 %r2546)
  store i64 %r2547, ptr %t2548
  %r2549 = load i64, ptr %t2548
  store i64 %r2549, ptr %t2550
  %r2551 = load i64, ptr %t2543
  store i64 %r2551, ptr %t2552
  %r2553 = load i64, ptr %t2552
  %r2554 = load i64, ptr %t2550
  store i64 %r2554, ptr %t2555
  store i64 1, ptr %t2556
  %r2557 = load i64, ptr %t2555
  %r2558 = load i64, ptr %t2556
  %r2559 = call i64 @rt_wadd(i64 %r2557, i64 %r2558, i64 7)
  store i64 %r2559, ptr %t2560
  %r2561 = load i64, ptr %t2560
  %r2562 = call i64 @rt_s_reserve(i64 %r2553,i64 %r2561)
  store i64 %r2562, ptr %t2563
  %r2564 = load i64, ptr %t2543
  store i64 %r2564, ptr %t2565
  store i64 16, ptr %t2566
  %r2567 = load i64, ptr %t2565
  %r2568 = load i64, ptr %t2566
  %r2569 = call i64 @rt_wadd(i64 %r2567, i64 %r2568, i64 7)
  store i64 %r2569, ptr %t2570
  %r2571 = load i64, ptr %t2570
  %r2572 = call i64 @rt_peek(i64 %r2571)
  store i64 %r2572, ptr %t2573
  %r2574 = load i64, ptr %t2550
  store i64 %r2574, ptr %t2575
  %r2576 = load i64, ptr %t2573
  %r2577 = load i64, ptr %t2575
  %r2578 = call i64 @rt_wadd(i64 %r2576, i64 %r2577, i64 7)
  store i64 %r2578, ptr %t2579
  %r2580 = load i64, ptr %t2579
  %r2581 = load i64, ptr %t2536
  store i64 %r2581, ptr %t2582
  %r2583 = load i64, ptr %t2582
  %r2584 = call i64 @rt_poke8(i64 %r2580,i64 %r2583)
  store i64 %r2584, ptr %t2585
  %r2586 = load i64, ptr %t2543
  store i64 %r2586, ptr %t2587
  %r2588 = load i64, ptr %t2587
  %r2589 = load i64, ptr %t2550
  store i64 %r2589, ptr %t2590
  store i64 1, ptr %t2591
  %r2592 = load i64, ptr %t2590
  %r2593 = load i64, ptr %t2591
  %r2594 = call i64 @rt_wadd(i64 %r2592, i64 %r2593, i64 7)
  store i64 %r2594, ptr %t2595
  %r2596 = load i64, ptr %t2595
  %r2597 = call i64 @rt_poke(i64 %r2588,i64 %r2596)
  store i64 %r2597, ptr %t2598
  store i64 0, ptr %t2599
  %r2600 = load i64, ptr %t2599
  ret i64 %r2600
}
define i64 @rt_str_push_char(i64 %a71,i64 %a72) {
entry:
  %t2601 = alloca i64
  %t2602 = alloca i64
  %t2604 = alloca i64
  %t2605 = alloca i64
  %t2610 = alloca i64
  %t2618 = alloca i64
  %t2621 = alloca i64
  %t2624 = alloca i64
  %t2626 = alloca i64
  %t2627 = alloca i64
  %t2632 = alloca i64
  %t2640 = alloca i64
  %t2642 = alloca i64
  %t2644 = alloca i64
  %t2645 = alloca i64
  %t2649 = alloca i64
  %t2653 = alloca i64
  %t2656 = alloca i64
  %t2658 = alloca i64
  %t2660 = alloca i64
  %t2662 = alloca i64
  %t2663 = alloca i64
  %t2667 = alloca i64
  %t2671 = alloca i64
  %t2674 = alloca i64
  %t2676 = alloca i64
  %t2677 = alloca i64
  %t2682 = alloca i64
  %t2690 = alloca i64
  %t2692 = alloca i64
  %t2694 = alloca i64
  %t2695 = alloca i64
  %t2699 = alloca i64
  %t2703 = alloca i64
  %t2706 = alloca i64
  %t2708 = alloca i64
  %t2710 = alloca i64
  %t2712 = alloca i64
  %t2713 = alloca i64
  %t2717 = alloca i64
  %t2718 = alloca i64
  %t2722 = alloca i64
  %t2726 = alloca i64
  %t2729 = alloca i64
  %t2731 = alloca i64
  %t2733 = alloca i64
  %t2735 = alloca i64
  %t2736 = alloca i64
  %t2740 = alloca i64
  %t2744 = alloca i64
  %t2747 = alloca i64
  %t2749 = alloca i64
  %t2751 = alloca i64
  %t2753 = alloca i64
  %t2754 = alloca i64
  %t2758 = alloca i64
  %t2762 = alloca i64
  %t2765 = alloca i64
  %t2767 = alloca i64
  %t2769 = alloca i64
  %t2771 = alloca i64
  %t2772 = alloca i64
  %t2776 = alloca i64
  %t2777 = alloca i64
  %t2781 = alloca i64
  %t2785 = alloca i64
  %t2788 = alloca i64
  %t2790 = alloca i64
  %t2792 = alloca i64
  %t2794 = alloca i64
  %t2795 = alloca i64
  %t2799 = alloca i64
  %t2800 = alloca i64
  %t2804 = alloca i64
  %t2808 = alloca i64
  %t2811 = alloca i64
  %t2813 = alloca i64
  %t2815 = alloca i64
  %t2817 = alloca i64
  %t2818 = alloca i64
  %t2822 = alloca i64
  %t2826 = alloca i64
  %t2829 = alloca i64
  %t2685 = alloca i64
  %t2635 = alloca i64
  %t2613 = alloca i64
  %t2832 = alloca i64
  store i64 %a71, ptr %t2601
  store i64 %a72, ptr %t2602
  %r2603 = load i64, ptr %t2602
  store i64 %r2603, ptr %t2604
  store i64 128, ptr %t2605
  %r2606 = load i64, ptr %t2604
  %r2607 = load i64, ptr %t2605
  %r2608 = icmp slt i64 %r2606, %r2607
  %r2609 = zext i1 %r2608 to i64
  store i64 %r2609, ptr %t2610
  %r2611 = load i64, ptr %t2610
  %r2612 = icmp ne i64 %r2611, 0
  store i64 zeroinitializer, ptr %t2613
  br i1 %r2612, label %L2614, label %L2615
L2614:
  %r2617 = load i64, ptr %t2601
  store i64 %r2617, ptr %t2618
  %r2619 = load i64, ptr %t2618
  %r2620 = load i64, ptr %t2602
  store i64 %r2620, ptr %t2621
  %r2622 = load i64, ptr %t2621
  %r2623 = call i64 @rt_str_push_byte(i64 %r2619,i64 %r2622)
  store i64 %r2623, ptr %t2624
  store i64 0, ptr %t2613
  br label %L2616
L2615:
  %r2625 = load i64, ptr %t2602
  store i64 %r2625, ptr %t2626
  store i64 2048, ptr %t2627
  %r2628 = load i64, ptr %t2626
  %r2629 = load i64, ptr %t2627
  %r2630 = icmp slt i64 %r2628, %r2629
  %r2631 = zext i1 %r2630 to i64
  store i64 %r2631, ptr %t2632
  %r2633 = load i64, ptr %t2632
  %r2634 = icmp ne i64 %r2633, 0
  store i64 zeroinitializer, ptr %t2635
  br i1 %r2634, label %L2636, label %L2637
L2636:
  %r2639 = load i64, ptr %t2601
  store i64 %r2639, ptr %t2640
  %r2641 = load i64, ptr %t2640
  store i64 192, ptr %t2642
  %r2643 = load i64, ptr %t2602
  store i64 %r2643, ptr %t2644
  store i64 64, ptr %t2645
  %r2646 = load i64, ptr %t2644
  %r2647 = load i64, ptr %t2645
  %r2648 = call i64 @rt_wquotient(i64 %r2646, i64 %r2647, i64 7)
  store i64 %r2648, ptr %t2649
  %r2650 = load i64, ptr %t2642
  %r2651 = load i64, ptr %t2649
  %r2652 = call i64 @rt_wadd(i64 %r2650, i64 %r2651, i64 7)
  store i64 %r2652, ptr %t2653
  %r2654 = load i64, ptr %t2653
  %r2655 = call i64 @rt_str_push_byte(i64 %r2641,i64 %r2654)
  store i64 %r2655, ptr %t2656
  %r2657 = load i64, ptr %t2601
  store i64 %r2657, ptr %t2658
  %r2659 = load i64, ptr %t2658
  store i64 128, ptr %t2660
  %r2661 = load i64, ptr %t2602
  store i64 %r2661, ptr %t2662
  store i64 64, ptr %t2663
  %r2664 = load i64, ptr %t2662
  %r2665 = load i64, ptr %t2663
  %r2666 = call i64 @rt_wremainder(i64 %r2664, i64 %r2665, i64 7)
  store i64 %r2666, ptr %t2667
  %r2668 = load i64, ptr %t2660
  %r2669 = load i64, ptr %t2667
  %r2670 = call i64 @rt_wadd(i64 %r2668, i64 %r2669, i64 7)
  store i64 %r2670, ptr %t2671
  %r2672 = load i64, ptr %t2671
  %r2673 = call i64 @rt_str_push_byte(i64 %r2659,i64 %r2672)
  store i64 %r2673, ptr %t2674
  store i64 0, ptr %t2635
  br label %L2638
L2637:
  %r2675 = load i64, ptr %t2602
  store i64 %r2675, ptr %t2676
  store i64 65536, ptr %t2677
  %r2678 = load i64, ptr %t2676
  %r2679 = load i64, ptr %t2677
  %r2680 = icmp slt i64 %r2678, %r2679
  %r2681 = zext i1 %r2680 to i64
  store i64 %r2681, ptr %t2682
  %r2683 = load i64, ptr %t2682
  %r2684 = icmp ne i64 %r2683, 0
  store i64 zeroinitializer, ptr %t2685
  br i1 %r2684, label %L2686, label %L2687
L2686:
  %r2689 = load i64, ptr %t2601
  store i64 %r2689, ptr %t2690
  %r2691 = load i64, ptr %t2690
  store i64 224, ptr %t2692
  %r2693 = load i64, ptr %t2602
  store i64 %r2693, ptr %t2694
  store i64 4096, ptr %t2695
  %r2696 = load i64, ptr %t2694
  %r2697 = load i64, ptr %t2695
  %r2698 = call i64 @rt_wquotient(i64 %r2696, i64 %r2697, i64 7)
  store i64 %r2698, ptr %t2699
  %r2700 = load i64, ptr %t2692
  %r2701 = load i64, ptr %t2699
  %r2702 = call i64 @rt_wadd(i64 %r2700, i64 %r2701, i64 7)
  store i64 %r2702, ptr %t2703
  %r2704 = load i64, ptr %t2703
  %r2705 = call i64 @rt_str_push_byte(i64 %r2691,i64 %r2704)
  store i64 %r2705, ptr %t2706
  %r2707 = load i64, ptr %t2601
  store i64 %r2707, ptr %t2708
  %r2709 = load i64, ptr %t2708
  store i64 128, ptr %t2710
  %r2711 = load i64, ptr %t2602
  store i64 %r2711, ptr %t2712
  store i64 64, ptr %t2713
  %r2714 = load i64, ptr %t2712
  %r2715 = load i64, ptr %t2713
  %r2716 = call i64 @rt_wquotient(i64 %r2714, i64 %r2715, i64 7)
  store i64 %r2716, ptr %t2717
  store i64 64, ptr %t2718
  %r2719 = load i64, ptr %t2717
  %r2720 = load i64, ptr %t2718
  %r2721 = call i64 @rt_wremainder(i64 %r2719, i64 %r2720, i64 7)
  store i64 %r2721, ptr %t2722
  %r2723 = load i64, ptr %t2710
  %r2724 = load i64, ptr %t2722
  %r2725 = call i64 @rt_wadd(i64 %r2723, i64 %r2724, i64 7)
  store i64 %r2725, ptr %t2726
  %r2727 = load i64, ptr %t2726
  %r2728 = call i64 @rt_str_push_byte(i64 %r2709,i64 %r2727)
  store i64 %r2728, ptr %t2729
  %r2730 = load i64, ptr %t2601
  store i64 %r2730, ptr %t2731
  %r2732 = load i64, ptr %t2731
  store i64 128, ptr %t2733
  %r2734 = load i64, ptr %t2602
  store i64 %r2734, ptr %t2735
  store i64 64, ptr %t2736
  %r2737 = load i64, ptr %t2735
  %r2738 = load i64, ptr %t2736
  %r2739 = call i64 @rt_wremainder(i64 %r2737, i64 %r2738, i64 7)
  store i64 %r2739, ptr %t2740
  %r2741 = load i64, ptr %t2733
  %r2742 = load i64, ptr %t2740
  %r2743 = call i64 @rt_wadd(i64 %r2741, i64 %r2742, i64 7)
  store i64 %r2743, ptr %t2744
  %r2745 = load i64, ptr %t2744
  %r2746 = call i64 @rt_str_push_byte(i64 %r2732,i64 %r2745)
  store i64 %r2746, ptr %t2747
  store i64 0, ptr %t2685
  br label %L2688
L2687:
  %r2748 = load i64, ptr %t2601
  store i64 %r2748, ptr %t2749
  %r2750 = load i64, ptr %t2749
  store i64 240, ptr %t2751
  %r2752 = load i64, ptr %t2602
  store i64 %r2752, ptr %t2753
  store i64 262144, ptr %t2754
  %r2755 = load i64, ptr %t2753
  %r2756 = load i64, ptr %t2754
  %r2757 = call i64 @rt_wquotient(i64 %r2755, i64 %r2756, i64 7)
  store i64 %r2757, ptr %t2758
  %r2759 = load i64, ptr %t2751
  %r2760 = load i64, ptr %t2758
  %r2761 = call i64 @rt_wadd(i64 %r2759, i64 %r2760, i64 7)
  store i64 %r2761, ptr %t2762
  %r2763 = load i64, ptr %t2762
  %r2764 = call i64 @rt_str_push_byte(i64 %r2750,i64 %r2763)
  store i64 %r2764, ptr %t2765
  %r2766 = load i64, ptr %t2601
  store i64 %r2766, ptr %t2767
  %r2768 = load i64, ptr %t2767
  store i64 128, ptr %t2769
  %r2770 = load i64, ptr %t2602
  store i64 %r2770, ptr %t2771
  store i64 4096, ptr %t2772
  %r2773 = load i64, ptr %t2771
  %r2774 = load i64, ptr %t2772
  %r2775 = call i64 @rt_wquotient(i64 %r2773, i64 %r2774, i64 7)
  store i64 %r2775, ptr %t2776
  store i64 64, ptr %t2777
  %r2778 = load i64, ptr %t2776
  %r2779 = load i64, ptr %t2777
  %r2780 = call i64 @rt_wremainder(i64 %r2778, i64 %r2779, i64 7)
  store i64 %r2780, ptr %t2781
  %r2782 = load i64, ptr %t2769
  %r2783 = load i64, ptr %t2781
  %r2784 = call i64 @rt_wadd(i64 %r2782, i64 %r2783, i64 7)
  store i64 %r2784, ptr %t2785
  %r2786 = load i64, ptr %t2785
  %r2787 = call i64 @rt_str_push_byte(i64 %r2768,i64 %r2786)
  store i64 %r2787, ptr %t2788
  %r2789 = load i64, ptr %t2601
  store i64 %r2789, ptr %t2790
  %r2791 = load i64, ptr %t2790
  store i64 128, ptr %t2792
  %r2793 = load i64, ptr %t2602
  store i64 %r2793, ptr %t2794
  store i64 64, ptr %t2795
  %r2796 = load i64, ptr %t2794
  %r2797 = load i64, ptr %t2795
  %r2798 = call i64 @rt_wquotient(i64 %r2796, i64 %r2797, i64 7)
  store i64 %r2798, ptr %t2799
  store i64 64, ptr %t2800
  %r2801 = load i64, ptr %t2799
  %r2802 = load i64, ptr %t2800
  %r2803 = call i64 @rt_wremainder(i64 %r2801, i64 %r2802, i64 7)
  store i64 %r2803, ptr %t2804
  %r2805 = load i64, ptr %t2792
  %r2806 = load i64, ptr %t2804
  %r2807 = call i64 @rt_wadd(i64 %r2805, i64 %r2806, i64 7)
  store i64 %r2807, ptr %t2808
  %r2809 = load i64, ptr %t2808
  %r2810 = call i64 @rt_str_push_byte(i64 %r2791,i64 %r2809)
  store i64 %r2810, ptr %t2811
  %r2812 = load i64, ptr %t2601
  store i64 %r2812, ptr %t2813
  %r2814 = load i64, ptr %t2813
  store i64 128, ptr %t2815
  %r2816 = load i64, ptr %t2602
  store i64 %r2816, ptr %t2817
  store i64 64, ptr %t2818
  %r2819 = load i64, ptr %t2817
  %r2820 = load i64, ptr %t2818
  %r2821 = call i64 @rt_wremainder(i64 %r2819, i64 %r2820, i64 7)
  store i64 %r2821, ptr %t2822
  %r2823 = load i64, ptr %t2815
  %r2824 = load i64, ptr %t2822
  %r2825 = call i64 @rt_wadd(i64 %r2823, i64 %r2824, i64 7)
  store i64 %r2825, ptr %t2826
  %r2827 = load i64, ptr %t2826
  %r2828 = call i64 @rt_str_push_byte(i64 %r2814,i64 %r2827)
  store i64 %r2828, ptr %t2829
  store i64 0, ptr %t2685
  br label %L2688
L2688:
  %r2830 = load i64, ptr %t2685
  store i64 %r2830, ptr %t2635
  br label %L2638
L2638:
  %r2831 = load i64, ptr %t2635
  store i64 %r2831, ptr %t2613
  br label %L2616
L2616:
  store i64 0, ptr %t2832
  %r2833 = load i64, ptr %t2832
  ret i64 %r2833
}
define i64 @rt_str_len(i64 %a73) {
entry:
  %t2834 = alloca i64
  %t2836 = alloca i64
  %t2839 = alloca i64
  %t2842 = alloca i64
  store i64 %a73, ptr %t2834
  %r2835 = load i64, ptr %t2834
  store i64 %r2835, ptr %t2836
  %r2837 = load i64, ptr %t2836
  %r2838 = call i64 @rt_sv_obj(i64 %r2837)
  store i64 %r2838, ptr %t2839
  %r2840 = load i64, ptr %t2839
  %r2841 = call i64 @rt_peek(i64 %r2840)
  store i64 %r2841, ptr %t2842
  %r2843 = load i64, ptr %t2842
  ret i64 %r2843
}
define i64 @rt_str_cstr(i64 %a74) {
entry:
  %t2844 = alloca i64
  %t2846 = alloca i64
  %t2849 = alloca i64
  %t2851 = alloca i64
  %t2853 = alloca i64
  %t2856 = alloca i64
  %t2859 = alloca i64
  %t2860 = alloca i64
  %t2864 = alloca i64
  %t2867 = alloca i64
  %t2869 = alloca i64
  %t2870 = alloca i64
  %t2874 = alloca i64
  %t2877 = alloca i64
  %t2879 = alloca i64
  %t2882 = alloca i64
  %t2886 = alloca i64
  %t2888 = alloca i64
  %t2891 = alloca i64
  %t2893 = alloca i64
  %t2894 = alloca i64
  %t2898 = alloca i64
  %t2901 = alloca i64
  store i64 %a74, ptr %t2844
  %r2845 = load i64, ptr %t2844
  store i64 %r2845, ptr %t2846
  %r2847 = load i64, ptr %t2846
  %r2848 = call i64 @rt_sv_obj(i64 %r2847)
  store i64 %r2848, ptr %t2849
  %r2850 = load i64, ptr %t2849
  store i64 %r2850, ptr %t2851
  %r2852 = load i64, ptr %t2851
  store i64 %r2852, ptr %t2853
  %r2854 = load i64, ptr %t2853
  %r2855 = load i64, ptr %t2851
  store i64 %r2855, ptr %t2856
  %r2857 = load i64, ptr %t2856
  %r2858 = call i64 @rt_peek(i64 %r2857)
  store i64 %r2858, ptr %t2859
  store i64 1, ptr %t2860
  %r2861 = load i64, ptr %t2859
  %r2862 = load i64, ptr %t2860
  %r2863 = call i64 @rt_wadd(i64 %r2861, i64 %r2862, i64 7)
  store i64 %r2863, ptr %t2864
  %r2865 = load i64, ptr %t2864
  %r2866 = call i64 @rt_s_reserve(i64 %r2854,i64 %r2865)
  store i64 %r2866, ptr %t2867
  %r2868 = load i64, ptr %t2851
  store i64 %r2868, ptr %t2869
  store i64 16, ptr %t2870
  %r2871 = load i64, ptr %t2869
  %r2872 = load i64, ptr %t2870
  %r2873 = call i64 @rt_wadd(i64 %r2871, i64 %r2872, i64 7)
  store i64 %r2873, ptr %t2874
  %r2875 = load i64, ptr %t2874
  %r2876 = call i64 @rt_peek(i64 %r2875)
  store i64 %r2876, ptr %t2877
  %r2878 = load i64, ptr %t2851
  store i64 %r2878, ptr %t2879
  %r2880 = load i64, ptr %t2879
  %r2881 = call i64 @rt_peek(i64 %r2880)
  store i64 %r2881, ptr %t2882
  %r2883 = load i64, ptr %t2877
  %r2884 = load i64, ptr %t2882
  %r2885 = call i64 @rt_wadd(i64 %r2883, i64 %r2884, i64 7)
  store i64 %r2885, ptr %t2886
  %r2887 = load i64, ptr %t2886
  store i64 0, ptr %t2888
  %r2889 = load i64, ptr %t2888
  %r2890 = call i64 @rt_poke8(i64 %r2887,i64 %r2889)
  store i64 %r2890, ptr %t2891
  %r2892 = load i64, ptr %t2851
  store i64 %r2892, ptr %t2893
  store i64 16, ptr %t2894
  %r2895 = load i64, ptr %t2893
  %r2896 = load i64, ptr %t2894
  %r2897 = call i64 @rt_wadd(i64 %r2895, i64 %r2896, i64 7)
  store i64 %r2897, ptr %t2898
  %r2899 = load i64, ptr %t2898
  %r2900 = call i64 @rt_peek(i64 %r2899)
  store i64 %r2900, ptr %t2901
  %r2902 = load i64, ptr %t2901
  ret i64 %r2902
}
define i64 @rt_s_append(i64 %a75,i64 %a76,i64 %a77) {
entry:
  %t2903 = alloca i64
  %t2904 = alloca i64
  %t2905 = alloca i64
  %t2907 = alloca i64
  %t2910 = alloca i64
  %t2912 = alloca i64
  %t2914 = alloca i64
  %t2917 = alloca i64
  %t2919 = alloca i64
  %t2921 = alloca i64
  %t2922 = alloca i64
  %t2927 = alloca i64
  %t2935 = alloca i64
  %t2938 = alloca i64
  %t2940 = alloca i64
  %t2944 = alloca i64
  %t2947 = alloca i64
  %t2949 = alloca i64
  %t2950 = alloca i64
  %t2954 = alloca i64
  %t2957 = alloca i64
  %t2959 = alloca i64
  %t2963 = alloca i64
  %t2966 = alloca i64
  %t2969 = alloca i64
  %t2975 = alloca i64
  %t2930 = alloca i64
  %t2977 = alloca i64
  %t2980 = alloca i64
  %t2982 = alloca i64
  %t2986 = alloca i64
  %t2989 = alloca i64
  store i64 %a75, ptr %t2903
  store i64 %a76, ptr %t2904
  store i64 %a77, ptr %t2905
  %r2906 = load i64, ptr %t2903
  store i64 %r2906, ptr %t2907
  %r2908 = load i64, ptr %t2907
  %r2909 = call i64 @rt_sv_obj(i64 %r2908)
  store i64 %r2909, ptr %t2910
  %r2911 = load i64, ptr %t2910
  store i64 %r2911, ptr %t2912
  %r2913 = load i64, ptr %t2912
  store i64 %r2913, ptr %t2914
  %r2915 = load i64, ptr %t2914
  %r2916 = call i64 @rt_peek(i64 %r2915)
  store i64 %r2916, ptr %t2917
  %r2918 = load i64, ptr %t2917
  store i64 %r2918, ptr %t2919
  %r2920 = load i64, ptr %t2905
  store i64 %r2920, ptr %t2921
  store i64 0, ptr %t2922
  %r2923 = load i64, ptr %t2921
  %r2924 = load i64, ptr %t2922
  %r2925 = icmp sgt i64 %r2923, %r2924
  %r2926 = zext i1 %r2925 to i64
  store i64 %r2926, ptr %t2927
  %r2928 = load i64, ptr %t2927
  %r2929 = icmp ne i64 %r2928, 0
  store i64 zeroinitializer, ptr %t2930
  br i1 %r2929, label %L2931, label %L2933
L2931:
  %r2934 = load i64, ptr %t2912
  store i64 %r2934, ptr %t2935
  %r2936 = load i64, ptr %t2935
  %r2937 = load i64, ptr %t2919
  store i64 %r2937, ptr %t2938
  %r2939 = load i64, ptr %t2905
  store i64 %r2939, ptr %t2940
  %r2941 = load i64, ptr %t2938
  %r2942 = load i64, ptr %t2940
  %r2943 = call i64 @rt_wadd(i64 %r2941, i64 %r2942, i64 7)
  store i64 %r2943, ptr %t2944
  %r2945 = load i64, ptr %t2944
  %r2946 = call i64 @rt_s_reserve(i64 %r2936,i64 %r2945)
  store i64 %r2946, ptr %t2947
  %r2948 = load i64, ptr %t2912
  store i64 %r2948, ptr %t2949
  store i64 16, ptr %t2950
  %r2951 = load i64, ptr %t2949
  %r2952 = load i64, ptr %t2950
  %r2953 = call i64 @rt_wadd(i64 %r2951, i64 %r2952, i64 7)
  store i64 %r2953, ptr %t2954
  %r2955 = load i64, ptr %t2954
  %r2956 = call i64 @rt_peek(i64 %r2955)
  store i64 %r2956, ptr %t2957
  %r2958 = load i64, ptr %t2919
  store i64 %r2958, ptr %t2959
  %r2960 = load i64, ptr %t2957
  %r2961 = load i64, ptr %t2959
  %r2962 = call i64 @rt_wadd(i64 %r2960, i64 %r2961, i64 7)
  store i64 %r2962, ptr %t2963
  %r2964 = load i64, ptr %t2963
  %r2965 = load i64, ptr %t2904
  store i64 %r2965, ptr %t2966
  %r2967 = load i64, ptr %t2966
  %r2968 = load i64, ptr %t2905
  store i64 %r2968, ptr %t2969
  %r2970 = load i64, ptr %t2969
  %r2971 = load i64, ptr %t2963
  %r2972 = load i64, ptr %t2966
  %r2973 = load i64, ptr %t2969
  %r2974 = call i64 @memcpy(i64 %r2971, i64 %r2972, i64 %r2973)
  store i64 %r2974, ptr %t2975
  store i64 0, ptr %t2930
  br label %L2933
L2933:
  %r2976 = load i64, ptr %t2912
  store i64 %r2976, ptr %t2977
  %r2978 = load i64, ptr %t2977
  %r2979 = load i64, ptr %t2919
  store i64 %r2979, ptr %t2980
  %r2981 = load i64, ptr %t2905
  store i64 %r2981, ptr %t2982
  %r2983 = load i64, ptr %t2980
  %r2984 = load i64, ptr %t2982
  %r2985 = call i64 @rt_wadd(i64 %r2983, i64 %r2984, i64 7)
  store i64 %r2985, ptr %t2986
  %r2987 = load i64, ptr %t2986
  %r2988 = call i64 @rt_poke(i64 %r2978,i64 %r2987)
  store i64 %r2988, ptr %t2989
  ret i64 0
}
define i64 @rt_str_push_handle(i64 %a78,i64 %a79) {
entry:
  %t2990 = alloca i64
  %t2991 = alloca i64
  %t2993 = alloca i64
  %t2996 = alloca i64
  %t2999 = alloca i64
  %t3001 = alloca i64
  %t3003 = alloca i64
  %t3006 = alloca i64
  %t3008 = alloca i64
  %t3010 = alloca i64
  %t3013 = alloca i64
  %t3015 = alloca i64
  %t3017 = alloca i64
  %t3018 = alloca i64
  %t3023 = alloca i64
  %t3031 = alloca i64
  %t3034 = alloca i64
  %t3036 = alloca i64
  %t3040 = alloca i64
  %t3043 = alloca i64
  %t3045 = alloca i64
  %t3046 = alloca i64
  %t3050 = alloca i64
  %t3053 = alloca i64
  %t3055 = alloca i64
  %t3059 = alloca i64
  %t3062 = alloca i64
  %t3065 = alloca i64
  %t3066 = alloca i64
  %t3070 = alloca i64
  %t3073 = alloca i64
  %t3076 = alloca i64
  %t3082 = alloca i64
  %t3026 = alloca i64
  %t3084 = alloca i64
  %t3087 = alloca i64
  %t3089 = alloca i64
  %t3093 = alloca i64
  %t3096 = alloca i64
  %t3097 = alloca i64
  store i64 %a78, ptr %t2990
  store i64 %a79, ptr %t2991
  %r2992 = load i64, ptr %t2991
  store i64 %r2992, ptr %t2993
  %r2994 = load i64, ptr %t2993
  %r2995 = call i64 @rt_sv_obj(i64 %r2994)
  store i64 %r2995, ptr %t2996
  %r2997 = load i64, ptr %t2996
  %r2998 = call i64 @rt_peek(i64 %r2997)
  store i64 %r2998, ptr %t2999
  %r3000 = load i64, ptr %t2999
  store i64 %r3000, ptr %t3001
  %r3002 = load i64, ptr %t2990
  store i64 %r3002, ptr %t3003
  %r3004 = load i64, ptr %t3003
  %r3005 = call i64 @rt_sv_obj(i64 %r3004)
  store i64 %r3005, ptr %t3006
  %r3007 = load i64, ptr %t3006
  store i64 %r3007, ptr %t3008
  %r3009 = load i64, ptr %t3008
  store i64 %r3009, ptr %t3010
  %r3011 = load i64, ptr %t3010
  %r3012 = call i64 @rt_peek(i64 %r3011)
  store i64 %r3012, ptr %t3013
  %r3014 = load i64, ptr %t3013
  store i64 %r3014, ptr %t3015
  %r3016 = load i64, ptr %t3001
  store i64 %r3016, ptr %t3017
  store i64 0, ptr %t3018
  %r3019 = load i64, ptr %t3017
  %r3020 = load i64, ptr %t3018
  %r3021 = icmp sgt i64 %r3019, %r3020
  %r3022 = zext i1 %r3021 to i64
  store i64 %r3022, ptr %t3023
  %r3024 = load i64, ptr %t3023
  %r3025 = icmp ne i64 %r3024, 0
  store i64 zeroinitializer, ptr %t3026
  br i1 %r3025, label %L3027, label %L3029
L3027:
  %r3030 = load i64, ptr %t3008
  store i64 %r3030, ptr %t3031
  %r3032 = load i64, ptr %t3031
  %r3033 = load i64, ptr %t3015
  store i64 %r3033, ptr %t3034
  %r3035 = load i64, ptr %t3001
  store i64 %r3035, ptr %t3036
  %r3037 = load i64, ptr %t3034
  %r3038 = load i64, ptr %t3036
  %r3039 = call i64 @rt_wadd(i64 %r3037, i64 %r3038, i64 7)
  store i64 %r3039, ptr %t3040
  %r3041 = load i64, ptr %t3040
  %r3042 = call i64 @rt_s_reserve(i64 %r3032,i64 %r3041)
  store i64 %r3042, ptr %t3043
  %r3044 = load i64, ptr %t3008
  store i64 %r3044, ptr %t3045
  store i64 16, ptr %t3046
  %r3047 = load i64, ptr %t3045
  %r3048 = load i64, ptr %t3046
  %r3049 = call i64 @rt_wadd(i64 %r3047, i64 %r3048, i64 7)
  store i64 %r3049, ptr %t3050
  %r3051 = load i64, ptr %t3050
  %r3052 = call i64 @rt_peek(i64 %r3051)
  store i64 %r3052, ptr %t3053
  %r3054 = load i64, ptr %t3015
  store i64 %r3054, ptr %t3055
  %r3056 = load i64, ptr %t3053
  %r3057 = load i64, ptr %t3055
  %r3058 = call i64 @rt_wadd(i64 %r3056, i64 %r3057, i64 7)
  store i64 %r3058, ptr %t3059
  %r3060 = load i64, ptr %t3059
  %r3061 = load i64, ptr %t2991
  store i64 %r3061, ptr %t3062
  %r3063 = load i64, ptr %t3062
  %r3064 = call i64 @rt_sv_obj(i64 %r3063)
  store i64 %r3064, ptr %t3065
  store i64 16, ptr %t3066
  %r3067 = load i64, ptr %t3065
  %r3068 = load i64, ptr %t3066
  %r3069 = call i64 @rt_wadd(i64 %r3067, i64 %r3068, i64 7)
  store i64 %r3069, ptr %t3070
  %r3071 = load i64, ptr %t3070
  %r3072 = call i64 @rt_peek(i64 %r3071)
  store i64 %r3072, ptr %t3073
  %r3074 = load i64, ptr %t3073
  %r3075 = load i64, ptr %t3001
  store i64 %r3075, ptr %t3076
  %r3077 = load i64, ptr %t3076
  %r3078 = load i64, ptr %t3059
  %r3079 = load i64, ptr %t3073
  %r3080 = load i64, ptr %t3076
  %r3081 = call i64 @memcpy(i64 %r3078, i64 %r3079, i64 %r3080)
  store i64 %r3081, ptr %t3082
  store i64 0, ptr %t3026
  br label %L3029
L3029:
  %r3083 = load i64, ptr %t3008
  store i64 %r3083, ptr %t3084
  %r3085 = load i64, ptr %t3084
  %r3086 = load i64, ptr %t3015
  store i64 %r3086, ptr %t3087
  %r3088 = load i64, ptr %t3001
  store i64 %r3088, ptr %t3089
  %r3090 = load i64, ptr %t3087
  %r3091 = load i64, ptr %t3089
  %r3092 = call i64 @rt_wadd(i64 %r3090, i64 %r3091, i64 7)
  store i64 %r3092, ptr %t3093
  %r3094 = load i64, ptr %t3093
  %r3095 = call i64 @rt_poke(i64 %r3085,i64 %r3094)
  store i64 %r3095, ptr %t3096
  store i64 0, ptr %t3097
  %r3098 = load i64, ptr %t3097
  ret i64 %r3098
}
define i64 @rt_str_push_cstr(i64 %a80,i64 %a81) {
entry:
  %t3099 = alloca i64
  %t3100 = alloca i64
  %t3101 = alloca i64
  %t3103 = alloca i64
  %t3108 = alloca i64
  %t3110 = alloca i64
  %t3114 = alloca i64
  %t3117 = alloca i64
  %t3118 = alloca i64
  %t3123 = alloca i64
  %t3126 = alloca i64
  %t3130 = alloca i64
  %t3133 = alloca i64
  %t3136 = alloca i64
  %t3139 = alloca i64
  %t3142 = alloca i64
  %t3143 = alloca i64
  store i64 %a80, ptr %t3099
  store i64 %a81, ptr %t3100
  store i64 0, ptr %t3101
  %r3102 = load i64, ptr %t3101
  store i64 %r3102, ptr %t3103
  br label %L3104
L3104:
  %r3107 = load i64, ptr %t3100
  store i64 %r3107, ptr %t3108
  %r3109 = load i64, ptr %t3103
  store i64 %r3109, ptr %t3110
  %r3111 = load i64, ptr %t3108
  %r3112 = load i64, ptr %t3110
  %r3113 = call i64 @rt_wadd(i64 %r3111, i64 %r3112, i64 7)
  store i64 %r3113, ptr %t3114
  %r3115 = load i64, ptr %t3114
  %r3116 = call i64 @rt_peek8(i64 %r3115)
  store i64 %r3116, ptr %t3117
  store i64 0, ptr %t3118
  %r3119 = load i64, ptr %t3117
  %r3120 = load i64, ptr %t3118
  %r3121 = icmp ne i64 %r3119, %r3120
  %r3122 = zext i1 %r3121 to i64
  store i64 %r3122, ptr %t3123
  %r3124 = load i64, ptr %t3123
  %r3125 = icmp ne i64 %r3124, 0
  br i1 %r3125, label %L3105, label %L3106
L3105:
  store i64 1, ptr %t3126
  %r3127 = load i64, ptr %t3103
  %r3128 = load i64, ptr %t3126
  %r3129 = call i64 @rt_wadd(i64 %r3127, i64 %r3128, i64 7)
  store i64 %r3129, ptr %t3130
  %r3131 = load i64, ptr %t3130
  store i64 %r3131, ptr %t3103
  br label %L3104
L3106:
  %r3132 = load i64, ptr %t3099
  store i64 %r3132, ptr %t3133
  %r3134 = load i64, ptr %t3133
  %r3135 = load i64, ptr %t3100
  store i64 %r3135, ptr %t3136
  %r3137 = load i64, ptr %t3136
  %r3138 = load i64, ptr %t3103
  store i64 %r3138, ptr %t3139
  %r3140 = load i64, ptr %t3139
  %r3141 = call i64 @rt_s_append(i64 %r3134,i64 %r3137,i64 %r3140)
  store i64 %r3141, ptr %t3142
  store i64 0, ptr %t3143
  %r3144 = load i64, ptr %t3143
  ret i64 %r3144
}
define i64 @rt_push_digits(i64 %a82,i64 %a83) {
entry:
  %t3145 = alloca i64
  %t3146 = alloca i64
  %t3148 = alloca i64
  %t3149 = alloca i64
  %t3154 = alloca i64
  %t3162 = alloca i64
  %t3165 = alloca i64
  %t3166 = alloca i64
  %t3170 = alloca i64
  %t3173 = alloca i64
  %t3157 = alloca i64
  %t3175 = alloca i64
  %t3177 = alloca i64
  %t3179 = alloca i64
  %t3180 = alloca i64
  %t3184 = alloca i64
  %t3188 = alloca i64
  %t3191 = alloca i64
  store i64 %a82, ptr %t3145
  store i64 %a83, ptr %t3146
  %r3147 = load i64, ptr %t3146
  store i64 %r3147, ptr %t3148
  store i64 10, ptr %t3149
  %r3150 = load i64, ptr %t3148
  %r3151 = load i64, ptr %t3149
  %r3152 = icmp sge i64 %r3150, %r3151
  %r3153 = zext i1 %r3152 to i64
  store i64 %r3153, ptr %t3154
  %r3155 = load i64, ptr %t3154
  %r3156 = icmp ne i64 %r3155, 0
  store i64 zeroinitializer, ptr %t3157
  br i1 %r3156, label %L3158, label %L3160
L3158:
  %r3161 = load i64, ptr %t3145
  store i64 %r3161, ptr %t3162
  %r3163 = load i64, ptr %t3162
  %r3164 = load i64, ptr %t3146
  store i64 %r3164, ptr %t3165
  store i64 10, ptr %t3166
  %r3167 = load i64, ptr %t3165
  %r3168 = load i64, ptr %t3166
  %r3169 = call i64 @rt_wquotient(i64 %r3167, i64 %r3168, i64 7)
  store i64 %r3169, ptr %t3170
  %r3171 = load i64, ptr %t3170
  %r3172 = call i64 @rt_push_digits(i64 %r3163,i64 %r3171)
  store i64 %r3172, ptr %t3173
  store i64 0, ptr %t3157
  br label %L3160
L3160:
  %r3174 = load i64, ptr %t3145
  store i64 %r3174, ptr %t3175
  %r3176 = load i64, ptr %t3175
  store i64 48, ptr %t3177
  %r3178 = load i64, ptr %t3146
  store i64 %r3178, ptr %t3179
  store i64 10, ptr %t3180
  %r3181 = load i64, ptr %t3179
  %r3182 = load i64, ptr %t3180
  %r3183 = call i64 @rt_wremainder(i64 %r3181, i64 %r3182, i64 7)
  store i64 %r3183, ptr %t3184
  %r3185 = load i64, ptr %t3177
  %r3186 = load i64, ptr %t3184
  %r3187 = call i64 @rt_wadd(i64 %r3185, i64 %r3186, i64 7)
  store i64 %r3187, ptr %t3188
  %r3189 = load i64, ptr %t3188
  %r3190 = call i64 @rt_str_push_byte(i64 %r3176,i64 %r3189)
  store i64 %r3190, ptr %t3191
  ret i64 0
}
define i64 @rt_push_digits_neg(i64 %a84,i64 %a85) {
entry:
  %t3192 = alloca i64
  %t3193 = alloca i64
  %t3195 = alloca i64
  %t3196 = alloca i64
  %t3201 = alloca i64
  %t3209 = alloca i64
  %t3212 = alloca i64
  %t3213 = alloca i64
  %t3217 = alloca i64
  %t3220 = alloca i64
  %t3204 = alloca i64
  %t3222 = alloca i64
  %t3224 = alloca i64
  %t3226 = alloca i64
  %t3227 = alloca i64
  %t3231 = alloca i64
  %t3235 = alloca i64
  %t3238 = alloca i64
  store i64 %a84, ptr %t3192
  store i64 %a85, ptr %t3193
  %r3194 = load i64, ptr %t3193
  store i64 %r3194, ptr %t3195
  store i64 -10, ptr %t3196
  %r3197 = load i64, ptr %t3195
  %r3198 = load i64, ptr %t3196
  %r3199 = icmp sle i64 %r3197, %r3198
  %r3200 = zext i1 %r3199 to i64
  store i64 %r3200, ptr %t3201
  %r3202 = load i64, ptr %t3201
  %r3203 = icmp ne i64 %r3202, 0
  store i64 zeroinitializer, ptr %t3204
  br i1 %r3203, label %L3205, label %L3207
L3205:
  %r3208 = load i64, ptr %t3192
  store i64 %r3208, ptr %t3209
  %r3210 = load i64, ptr %t3209
  %r3211 = load i64, ptr %t3193
  store i64 %r3211, ptr %t3212
  store i64 10, ptr %t3213
  %r3214 = load i64, ptr %t3212
  %r3215 = load i64, ptr %t3213
  %r3216 = call i64 @rt_wquotient(i64 %r3214, i64 %r3215, i64 7)
  store i64 %r3216, ptr %t3217
  %r3218 = load i64, ptr %t3217
  %r3219 = call i64 @rt_push_digits_neg(i64 %r3210,i64 %r3218)
  store i64 %r3219, ptr %t3220
  store i64 0, ptr %t3204
  br label %L3207
L3207:
  %r3221 = load i64, ptr %t3192
  store i64 %r3221, ptr %t3222
  %r3223 = load i64, ptr %t3222
  store i64 48, ptr %t3224
  %r3225 = load i64, ptr %t3193
  store i64 %r3225, ptr %t3226
  store i64 10, ptr %t3227
  %r3228 = load i64, ptr %t3226
  %r3229 = load i64, ptr %t3227
  %r3230 = call i64 @rt_wremainder(i64 %r3228, i64 %r3229, i64 7)
  store i64 %r3230, ptr %t3231
  %r3232 = load i64, ptr %t3224
  %r3233 = load i64, ptr %t3231
  %r3234 = call i64 @rt_wsub(i64 %r3232, i64 %r3233, i64 7)
  store i64 %r3234, ptr %t3235
  %r3236 = load i64, ptr %t3235
  %r3237 = call i64 @rt_str_push_byte(i64 %r3223,i64 %r3236)
  store i64 %r3237, ptr %t3238
  ret i64 0
}
define i64 @rt_push_digits_unsigned(i64 %a86,i64 %a87) {
entry:
  %t3239 = alloca i64
  %t3240 = alloca i64
  %t3242 = alloca i64
  %t3243 = alloca i64
  %t3248 = alloca i64
  %t3256 = alloca i64
  %t3259 = alloca i64
  %t3262 = alloca i64
  %t3251 = alloca i64
  %t3265 = alloca i64
  %t3269 = alloca i64
  %t3271 = alloca i64
  %t3273 = alloca i64
  %t3277 = alloca i64
  %t3279 = alloca i64
  %t3281 = alloca i64
  %t3284 = alloca i64
  %t3287 = alloca i64
  %t3289 = alloca i64
  %t3291 = alloca i64
  %t3293 = alloca i64
  %t3297 = alloca i64
  %t3300 = alloca i64
  store i64 %a86, ptr %t3239
  store i64 %a87, ptr %t3240
  %r3241 = load i64, ptr %t3240
  store i64 %r3241, ptr %t3242
  store i64 0, ptr %t3243
  %r3244 = load i64, ptr %t3242
  %r3245 = load i64, ptr %t3243
  %r3246 = icmp sge i64 %r3244, %r3245
  %r3247 = zext i1 %r3246 to i64
  store i64 %r3247, ptr %t3248
  %r3249 = load i64, ptr %t3248
  %r3250 = icmp ne i64 %r3249, 0
  store i64 zeroinitializer, ptr %t3251
  br i1 %r3250, label %L3252, label %L3254
L3252:
  %r3255 = load i64, ptr %t3239
  store i64 %r3255, ptr %t3256
  %r3257 = load i64, ptr %t3256
  %r3258 = load i64, ptr %t3240
  store i64 %r3258, ptr %t3259
  %r3260 = load i64, ptr %t3259
  %r3261 = call i64 @rt_push_digits(i64 %r3257,i64 %r3260)
  store i64 %r3261, ptr %t3262
  ret i64 0
L3263:
  store i64 0, ptr %t3251
  br label %L3254
L3254:
  %r3264 = load i64, ptr %t3240
  store i64 %r3264, ptr %t3265
  %r3266 = load i64, ptr %t3265
  %r3267 = load i64, ptr %t3265
  %r3268 = call i64 @tr_udiv10(i64 %r3267)
  store i64 %r3268, ptr %t3269
  %r3270 = load i64, ptr %t3269
  store i64 %r3270, ptr %t3271
  %r3272 = load i64, ptr %t3240
  store i64 %r3272, ptr %t3273
  %r3274 = load i64, ptr %t3273
  %r3275 = load i64, ptr %t3273
  %r3276 = call i64 @tr_urem10(i64 %r3275)
  store i64 %r3276, ptr %t3277
  %r3278 = load i64, ptr %t3277
  store i64 %r3278, ptr %t3279
  %r3280 = load i64, ptr %t3239
  store i64 %r3280, ptr %t3281
  %r3282 = load i64, ptr %t3281
  %r3283 = load i64, ptr %t3271
  store i64 %r3283, ptr %t3284
  %r3285 = load i64, ptr %t3284
  %r3286 = call i64 @rt_push_digits(i64 %r3282,i64 %r3285)
  store i64 %r3286, ptr %t3287
  %r3288 = load i64, ptr %t3239
  store i64 %r3288, ptr %t3289
  %r3290 = load i64, ptr %t3289
  store i64 48, ptr %t3291
  %r3292 = load i64, ptr %t3279
  store i64 %r3292, ptr %t3293
  %r3294 = load i64, ptr %t3291
  %r3295 = load i64, ptr %t3293
  %r3296 = call i64 @rt_wadd(i64 %r3294, i64 %r3295, i64 7)
  store i64 %r3296, ptr %t3297
  %r3298 = load i64, ptr %t3297
  %r3299 = call i64 @rt_str_push_byte(i64 %r3290,i64 %r3298)
  store i64 %r3299, ptr %t3300
  ret i64 0
}
define i64 @rt_push_float(i64 %a88,i64 %a89,i64 %a90) {
entry:
  %t3301 = alloca i64
  %t3302 = alloca i64
  %t3303 = alloca i64
  %t3305 = alloca i64
  %t3307 = alloca i64
  %t3309 = alloca i64
  %t3310 = alloca i64
  %t3315 = alloca i64
  %t3323 = alloca i64
  %t3327 = alloca i64
  %t3318 = alloca i64
  %t3330 = alloca i64
  %t3334 = alloca i64
  %t3336 = alloca i64
  %t3338 = alloca i64
  %t3339 = alloca i64
  %t3344 = alloca i64
  %t3352 = alloca i64
  %t3354 = alloca i64
  %t3357 = alloca i64
  %t3359 = alloca i64
  %t3361 = alloca i64
  %t3364 = alloca i64
  %t3366 = alloca i64
  %t3368 = alloca i64
  %t3371 = alloca i64
  %t3347 = alloca i64
  %t3374 = alloca i64
  %t3375 = alloca i64
  %t3380 = alloca i64
  %t3388 = alloca i64
  %t3390 = alloca i64
  %t3393 = alloca i64
  %t3383 = alloca i64
  %t3395 = alloca i64
  %t3396 = alloca i64
  %t3401 = alloca i64
  %t3409 = alloca i64
  %t3411 = alloca i64
  %t3414 = alloca i64
  %t3416 = alloca i64
  %t3418 = alloca i64
  %t3421 = alloca i64
  %t3423 = alloca i64
  %t3425 = alloca i64
  %t3428 = alloca i64
  %t3404 = alloca i64
  %t3430 = alloca i64
  %t3432 = alloca i64
  %t3435 = alloca i64
  %t3437 = alloca i64
  %t3438 = alloca i64
  %t3440 = alloca i64
  %t3441 = alloca i64
  %t3443 = alloca i64
  %t3448 = alloca i64
  %t3452 = alloca i64
  %t3454 = alloca i64
  %t3457 = alloca i64
  %t3460 = alloca i64
  %t3467 = alloca i64
  %t3469 = alloca i64
  %t3473 = alloca i64
  %t3475 = alloca i64
  %t3477 = alloca i64
  %t3480 = alloca i64
  %t3483 = alloca i64
  %t3489 = alloca i64
  %t3491 = alloca i64
  %t3493 = alloca i64
  %t3494 = alloca i64
  %t3499 = alloca i64
  %t3501 = alloca i64
  %t3507 = alloca i64
  %t3508 = alloca i64
  %t3513 = alloca i64
  %t3521 = alloca i64
  %t3523 = alloca i64
  %t3527 = alloca i64
  %t3517 = alloca i64
  %t3530 = alloca i64
  %t3533 = alloca i64
  %t3536 = alloca i64
  %t3538 = alloca i64
  store i64 %a88, ptr %t3301
  store i64 %a89, ptr %t3302
  store i64 %a90, ptr %t3303
  %r3304 = load i64, ptr %t3302
  store i64 %r3304, ptr %t3305
  %r3306 = load i64, ptr %t3305
  store i64 %r3306, ptr %t3307
  %r3308 = load i64, ptr %t3303
  store i64 %r3308, ptr %t3309
  store i64 0, ptr %t3310
  %r3311 = load i64, ptr %t3309
  %r3312 = load i64, ptr %t3310
  %r3313 = icmp ne i64 %r3311, %r3312
  %r3314 = zext i1 %r3313 to i64
  store i64 %r3314, ptr %t3315
  %r3316 = load i64, ptr %t3315
  %r3317 = icmp ne i64 %r3316, 0
  store i64 zeroinitializer, ptr %t3318
  br i1 %r3317, label %L3319, label %L3321
L3319:
  %r3322 = load i64, ptr %t3302
  store i64 %r3322, ptr %t3323
  %r3324 = load i64, ptr %t3323
  %r3325 = load i64, ptr %t3323
  %r3326 = call i64 @tr_fwiden(i64 %r3325)
  store i64 %r3326, ptr %t3327
  %r3328 = load i64, ptr %t3327
  store i64 %r3328, ptr %t3307
  store i64 0, ptr %t3318
  br label %L3321
L3321:
  %r3329 = load i64, ptr %t3307
  store i64 %r3329, ptr %t3330
  %r3331 = load i64, ptr %t3330
  %r3332 = load i64, ptr %t3330
  %r3333 = call i64 @tr_fclass(i64 %r3332)
  store i64 %r3333, ptr %t3334
  %r3335 = load i64, ptr %t3334
  store i64 %r3335, ptr %t3336
  %r3337 = load i64, ptr %t3336
  store i64 %r3337, ptr %t3338
  store i64 1, ptr %t3339
  %r3340 = load i64, ptr %t3338
  %r3341 = load i64, ptr %t3339
  %r3342 = icmp eq i64 %r3340, %r3341
  %r3343 = zext i1 %r3342 to i64
  store i64 %r3343, ptr %t3344
  %r3345 = load i64, ptr %t3344
  %r3346 = icmp ne i64 %r3345, 0
  store i64 zeroinitializer, ptr %t3347
  br i1 %r3346, label %L3348, label %L3350
L3348:
  %r3351 = load i64, ptr %t3301
  store i64 %r3351, ptr %t3352
  %r3353 = load i64, ptr %t3352
  store i64 78, ptr %t3354
  %r3355 = load i64, ptr %t3354
  %r3356 = call i64 @rt_str_push_byte(i64 %r3353,i64 %r3355)
  store i64 %r3356, ptr %t3357
  %r3358 = load i64, ptr %t3301
  store i64 %r3358, ptr %t3359
  %r3360 = load i64, ptr %t3359
  store i64 97, ptr %t3361
  %r3362 = load i64, ptr %t3361
  %r3363 = call i64 @rt_str_push_byte(i64 %r3360,i64 %r3362)
  store i64 %r3363, ptr %t3364
  %r3365 = load i64, ptr %t3301
  store i64 %r3365, ptr %t3366
  %r3367 = load i64, ptr %t3366
  store i64 78, ptr %t3368
  %r3369 = load i64, ptr %t3368
  %r3370 = call i64 @rt_str_push_byte(i64 %r3367,i64 %r3369)
  store i64 %r3370, ptr %t3371
  ret i64 0
L3372:
  store i64 0, ptr %t3347
  br label %L3350
L3350:
  %r3373 = load i64, ptr %t3336
  store i64 %r3373, ptr %t3374
  store i64 3, ptr %t3375
  %r3376 = load i64, ptr %t3374
  %r3377 = load i64, ptr %t3375
  %r3378 = icmp eq i64 %r3376, %r3377
  %r3379 = zext i1 %r3378 to i64
  store i64 %r3379, ptr %t3380
  %r3381 = load i64, ptr %t3380
  %r3382 = icmp ne i64 %r3381, 0
  store i64 zeroinitializer, ptr %t3383
  br i1 %r3382, label %L3384, label %L3386
L3384:
  %r3387 = load i64, ptr %t3301
  store i64 %r3387, ptr %t3388
  %r3389 = load i64, ptr %t3388
  store i64 45, ptr %t3390
  %r3391 = load i64, ptr %t3390
  %r3392 = call i64 @rt_str_push_byte(i64 %r3389,i64 %r3391)
  store i64 %r3392, ptr %t3393
  store i64 0, ptr %t3383
  br label %L3386
L3386:
  %r3394 = load i64, ptr %t3336
  store i64 %r3394, ptr %t3395
  store i64 2, ptr %t3396
  %r3397 = load i64, ptr %t3395
  %r3398 = load i64, ptr %t3396
  %r3399 = icmp sge i64 %r3397, %r3398
  %r3400 = zext i1 %r3399 to i64
  store i64 %r3400, ptr %t3401
  %r3402 = load i64, ptr %t3401
  %r3403 = icmp ne i64 %r3402, 0
  store i64 zeroinitializer, ptr %t3404
  br i1 %r3403, label %L3405, label %L3407
L3405:
  %r3408 = load i64, ptr %t3301
  store i64 %r3408, ptr %t3409
  %r3410 = load i64, ptr %t3409
  store i64 105, ptr %t3411
  %r3412 = load i64, ptr %t3411
  %r3413 = call i64 @rt_str_push_byte(i64 %r3410,i64 %r3412)
  store i64 %r3413, ptr %t3414
  %r3415 = load i64, ptr %t3301
  store i64 %r3415, ptr %t3416
  %r3417 = load i64, ptr %t3416
  store i64 110, ptr %t3418
  %r3419 = load i64, ptr %t3418
  %r3420 = call i64 @rt_str_push_byte(i64 %r3417,i64 %r3419)
  store i64 %r3420, ptr %t3421
  %r3422 = load i64, ptr %t3301
  store i64 %r3422, ptr %t3423
  %r3424 = load i64, ptr %t3423
  store i64 102, ptr %t3425
  %r3426 = load i64, ptr %t3425
  %r3427 = call i64 @rt_str_push_byte(i64 %r3424,i64 %r3426)
  store i64 %r3427, ptr %t3428
  ret i64 0
L3429:
  store i64 0, ptr %t3404
  br label %L3407
L3407:
  store i64 0, ptr %t3430
  %r3431 = load i64, ptr %t3430
  store i64 48, ptr %t3432
  %r3433 = load i64, ptr %t3432
  %r3434 = call i64 @rt_resize(i64 %r3431,i64 %r3433)
  store i64 %r3434, ptr %t3435
  %r3436 = load i64, ptr %t3435
  store i64 %r3436, ptr %t3437
  store i64 1, ptr %t3438
  %r3439 = load i64, ptr %t3438
  store i64 %r3439, ptr %t3440
  store i64 1, ptr %t3441
  %r3442 = load i64, ptr %t3441
  store i64 %r3442, ptr %t3443
  br label %L3444
L3444:
  %r3447 = load i64, ptr %t3443
  store i64 %r3447, ptr %t3448
  %r3449 = load i64, ptr %t3448
  %r3450 = icmp ne i64 %r3449, 0
  br i1 %r3450, label %L3445, label %L3446
L3445:
  %r3451 = load i64, ptr %t3437
  store i64 %r3451, ptr %t3452
  %r3453 = load i64, ptr %t3452
  store i64 48, ptr %t3454
  %r3455 = load i64, ptr %t3454
  %r3456 = load i64, ptr %t3440
  store i64 %r3456, ptr %t3457
  %r3458 = load i64, ptr %t3457
  %r3459 = load i64, ptr %t3307
  store i64 %r3459, ptr %t3460
  %r3461 = load i64, ptr %t3460
  %r3462 = load i64, ptr %t3452
  %r3463 = load i64, ptr %t3454
  %r3464 = load i64, ptr %t3457
  %r3465 = load i64, ptr %t3460
  %r3466 = call i64 @tr_fmt_g(i64 %r3462, i64 %r3463, i64 %r3464, i64 %r3465)
  store i64 %r3466, ptr %t3467
  %r3468 = load i64, ptr %t3437
  store i64 %r3468, ptr %t3469
  %r3470 = load i64, ptr %t3469
  %r3471 = load i64, ptr %t3469
  %r3472 = call i64 @tr_strtod(i64 %r3471)
  store i64 %r3472, ptr %t3473
  %r3474 = load i64, ptr %t3473
  store i64 %r3474, ptr %t3475
  %r3476 = load i64, ptr %t3475
  store i64 %r3476, ptr %t3477
  %r3478 = load i64, ptr %t3477
  %r3479 = load i64, ptr %t3307
  store i64 %r3479, ptr %t3480
  %r3481 = load i64, ptr %t3480
  %r3482 = load i64, ptr %t3303
  store i64 %r3482, ptr %t3483
  %r3484 = load i64, ptr %t3483
  %r3485 = load i64, ptr %t3477
  %r3486 = load i64, ptr %t3480
  %r3487 = load i64, ptr %t3483
  %r3488 = call i64 @tr_fsame(i64 %r3485, i64 %r3486, i64 %r3487)
  store i64 %r3488, ptr %t3489
  %r3490 = load i64, ptr %t3489
  store i64 %r3490, ptr %t3491
  %r3492 = load i64, ptr %t3491
  store i64 %r3492, ptr %t3493
  store i64 0, ptr %t3494
  %r3495 = load i64, ptr %t3493
  %r3496 = load i64, ptr %t3494
  %r3497 = icmp ne i64 %r3495, %r3496
  %r3498 = zext i1 %r3497 to i64
  store i64 %r3498, ptr %t3499
  %r3500 = load i64, ptr %t3499
  store i64 %r3500, ptr %t3501
  %r3502 = load i64, ptr %t3501
  %r3503 = icmp ne i64 %r3502, 0
  br i1 %r3503, label %L3505, label %L3504
L3504:
  %r3506 = load i64, ptr %t3440
  store i64 %r3506, ptr %t3507
  store i64 17, ptr %t3508
  %r3509 = load i64, ptr %t3507
  %r3510 = load i64, ptr %t3508
  %r3511 = icmp sge i64 %r3509, %r3510
  %r3512 = zext i1 %r3511 to i64
  store i64 %r3512, ptr %t3513
  %r3514 = load i64, ptr %t3513
  store i64 %r3514, ptr %t3501
  br label %L3505
L3505:
  %r3515 = load i64, ptr %t3501
  %r3516 = icmp ne i64 %r3515, 0
  store i64 zeroinitializer, ptr %t3517
  br i1 %r3516, label %L3518, label %L3519
L3518:
  store i64 0, ptr %t3521
  %r3522 = load i64, ptr %t3521
  store i64 %r3522, ptr %t3443
  store i64 0, ptr %t3517
  br label %L3520
L3519:
  store i64 1, ptr %t3523
  %r3524 = load i64, ptr %t3440
  %r3525 = load i64, ptr %t3523
  %r3526 = call i64 @rt_wadd(i64 %r3524, i64 %r3525, i64 7)
  store i64 %r3526, ptr %t3527
  %r3528 = load i64, ptr %t3527
  store i64 %r3528, ptr %t3440
  store i64 0, ptr %t3517
  br label %L3520
L3520:
  br label %L3444
L3446:
  %r3529 = load i64, ptr %t3301
  store i64 %r3529, ptr %t3530
  %r3531 = load i64, ptr %t3530
  %r3532 = load i64, ptr %t3437
  store i64 %r3532, ptr %t3533
  %r3534 = load i64, ptr %t3533
  %r3535 = call i64 @rt_str_push_cstr(i64 %r3531,i64 %r3534)
  store i64 %r3535, ptr %t3536
  %r3537 = load i64, ptr %t3437
  store i64 %r3537, ptr %t3538
  %r3539 = load i64, ptr %t3538
  %r3540 = load i64, ptr %t3538
  call void @free(i64 %r3540)
  ret i64 0
}
define i64 @rt_str_push_value(i64 %a91,i64 %a92,i64 %a93) {
entry:
  %t3541 = alloca i64
  %t3542 = alloca i64
  %t3543 = alloca i64
  %t3545 = alloca i64
  %t3546 = alloca i64
  %t3551 = alloca i64
  %t3559 = alloca i64
  %t3562 = alloca i64
  %t3565 = alloca i64
  %t3554 = alloca i64
  %t3569 = alloca i64
  %t3570 = alloca i64
  %t3575 = alloca i64
  %t3583 = alloca i64
  %t3586 = alloca i64
  %t3589 = alloca i64
  %t3578 = alloca i64
  %t3593 = alloca i64
  %t3594 = alloca i64
  %t3599 = alloca i64
  %t3607 = alloca i64
  %t3608 = alloca i64
  %t3613 = alloca i64
  %t3621 = alloca i64
  %t3623 = alloca i64
  %t3626 = alloca i64
  %t3628 = alloca i64
  %t3630 = alloca i64
  %t3633 = alloca i64
  %t3635 = alloca i64
  %t3637 = alloca i64
  %t3640 = alloca i64
  %t3642 = alloca i64
  %t3644 = alloca i64
  %t3647 = alloca i64
  %t3649 = alloca i64
  %t3651 = alloca i64
  %t3654 = alloca i64
  %t3656 = alloca i64
  %t3658 = alloca i64
  %t3661 = alloca i64
  %t3663 = alloca i64
  %t3665 = alloca i64
  %t3668 = alloca i64
  %t3670 = alloca i64
  %t3672 = alloca i64
  %t3675 = alloca i64
  %t3677 = alloca i64
  %t3679 = alloca i64
  %t3682 = alloca i64
  %t3616 = alloca i64
  %t3683 = alloca i64
  %t3602 = alloca i64
  %t3687 = alloca i64
  %t3688 = alloca i64
  %t3693 = alloca i64
  %t3701 = alloca i64
  %t3704 = alloca i64
  %t3707 = alloca i64
  %t3708 = alloca i64
  %t3696 = alloca i64
  %t3712 = alloca i64
  %t3713 = alloca i64
  %t3718 = alloca i64
  %t3726 = alloca i64
  %t3729 = alloca i64
  %t3731 = alloca i64
  %t3734 = alloca i64
  %t3735 = alloca i64
  %t3721 = alloca i64
  %t3739 = alloca i64
  %t3740 = alloca i64
  %t3745 = alloca i64
  %t3753 = alloca i64
  %t3756 = alloca i64
  %t3758 = alloca i64
  %t3761 = alloca i64
  %t3762 = alloca i64
  %t3748 = alloca i64
  %t3766 = alloca i64
  %t3767 = alloca i64
  %t3772 = alloca i64
  %t3780 = alloca i64
  %t3782 = alloca i64
  %t3785 = alloca i64
  %t3787 = alloca i64
  %t3790 = alloca i64
  %t3793 = alloca i64
  %t3794 = alloca i64
  %t3775 = alloca i64
  %t3798 = alloca i64
  %t3801 = alloca i64
  %t3804 = alloca i64
  %t3805 = alloca i64
  store i64 %a91, ptr %t3541
  store i64 %a92, ptr %t3542
  store i64 %a93, ptr %t3543
  %r3544 = load i64, ptr %t3542
  store i64 %r3544, ptr %t3545
  store i64 3, ptr %t3546
  %r3547 = load i64, ptr %t3545
  %r3548 = load i64, ptr %t3546
  %r3549 = icmp eq i64 %r3547, %r3548
  %r3550 = zext i1 %r3549 to i64
  store i64 %r3550, ptr %t3551
  %r3552 = load i64, ptr %t3551
  %r3553 = icmp ne i64 %r3552, 0
  store i64 zeroinitializer, ptr %t3554
  br i1 %r3553, label %L3555, label %L3557
L3555:
  %r3558 = load i64, ptr %t3541
  store i64 %r3558, ptr %t3559
  %r3560 = load i64, ptr %t3559
  %r3561 = load i64, ptr %t3543
  store i64 %r3561, ptr %t3562
  %r3563 = load i64, ptr %t3562
  %r3564 = call i64 @rt_str_push_handle(i64 %r3560,i64 %r3563)
  store i64 %r3564, ptr %t3565
  %r3566 = load i64, ptr %t3565
  ret i64 %r3566
L3567:
  store i64 0, ptr %t3554
  br label %L3557
L3557:
  %r3568 = load i64, ptr %t3542
  store i64 %r3568, ptr %t3569
  store i64 2, ptr %t3570
  %r3571 = load i64, ptr %t3569
  %r3572 = load i64, ptr %t3570
  %r3573 = icmp eq i64 %r3571, %r3572
  %r3574 = zext i1 %r3573 to i64
  store i64 %r3574, ptr %t3575
  %r3576 = load i64, ptr %t3575
  %r3577 = icmp ne i64 %r3576, 0
  store i64 zeroinitializer, ptr %t3578
  br i1 %r3577, label %L3579, label %L3581
L3579:
  %r3582 = load i64, ptr %t3541
  store i64 %r3582, ptr %t3583
  %r3584 = load i64, ptr %t3583
  %r3585 = load i64, ptr %t3543
  store i64 %r3585, ptr %t3586
  %r3587 = load i64, ptr %t3586
  %r3588 = call i64 @rt_str_push_char(i64 %r3584,i64 %r3587)
  store i64 %r3588, ptr %t3589
  %r3590 = load i64, ptr %t3589
  ret i64 %r3590
L3591:
  store i64 0, ptr %t3578
  br label %L3581
L3581:
  %r3592 = load i64, ptr %t3542
  store i64 %r3592, ptr %t3593
  store i64 1, ptr %t3594
  %r3595 = load i64, ptr %t3593
  %r3596 = load i64, ptr %t3594
  %r3597 = icmp eq i64 %r3595, %r3596
  %r3598 = zext i1 %r3597 to i64
  store i64 %r3598, ptr %t3599
  %r3600 = load i64, ptr %t3599
  %r3601 = icmp ne i64 %r3600, 0
  store i64 zeroinitializer, ptr %t3602
  br i1 %r3601, label %L3603, label %L3605
L3603:
  %r3606 = load i64, ptr %t3543
  store i64 %r3606, ptr %t3607
  store i64 0, ptr %t3608
  %r3609 = load i64, ptr %t3607
  %r3610 = load i64, ptr %t3608
  %r3611 = icmp ne i64 %r3609, %r3610
  %r3612 = zext i1 %r3611 to i64
  store i64 %r3612, ptr %t3613
  %r3614 = load i64, ptr %t3613
  %r3615 = icmp ne i64 %r3614, 0
  store i64 zeroinitializer, ptr %t3616
  br i1 %r3615, label %L3617, label %L3618
L3617:
  %r3620 = load i64, ptr %t3541
  store i64 %r3620, ptr %t3621
  %r3622 = load i64, ptr %t3621
  store i64 116, ptr %t3623
  %r3624 = load i64, ptr %t3623
  %r3625 = call i64 @rt_str_push_byte(i64 %r3622,i64 %r3624)
  store i64 %r3625, ptr %t3626
  %r3627 = load i64, ptr %t3541
  store i64 %r3627, ptr %t3628
  %r3629 = load i64, ptr %t3628
  store i64 114, ptr %t3630
  %r3631 = load i64, ptr %t3630
  %r3632 = call i64 @rt_str_push_byte(i64 %r3629,i64 %r3631)
  store i64 %r3632, ptr %t3633
  %r3634 = load i64, ptr %t3541
  store i64 %r3634, ptr %t3635
  %r3636 = load i64, ptr %t3635
  store i64 117, ptr %t3637
  %r3638 = load i64, ptr %t3637
  %r3639 = call i64 @rt_str_push_byte(i64 %r3636,i64 %r3638)
  store i64 %r3639, ptr %t3640
  %r3641 = load i64, ptr %t3541
  store i64 %r3641, ptr %t3642
  %r3643 = load i64, ptr %t3642
  store i64 101, ptr %t3644
  %r3645 = load i64, ptr %t3644
  %r3646 = call i64 @rt_str_push_byte(i64 %r3643,i64 %r3645)
  store i64 %r3646, ptr %t3647
  store i64 0, ptr %t3616
  br label %L3619
L3618:
  %r3648 = load i64, ptr %t3541
  store i64 %r3648, ptr %t3649
  %r3650 = load i64, ptr %t3649
  store i64 102, ptr %t3651
  %r3652 = load i64, ptr %t3651
  %r3653 = call i64 @rt_str_push_byte(i64 %r3650,i64 %r3652)
  store i64 %r3653, ptr %t3654
  %r3655 = load i64, ptr %t3541
  store i64 %r3655, ptr %t3656
  %r3657 = load i64, ptr %t3656
  store i64 97, ptr %t3658
  %r3659 = load i64, ptr %t3658
  %r3660 = call i64 @rt_str_push_byte(i64 %r3657,i64 %r3659)
  store i64 %r3660, ptr %t3661
  %r3662 = load i64, ptr %t3541
  store i64 %r3662, ptr %t3663
  %r3664 = load i64, ptr %t3663
  store i64 108, ptr %t3665
  %r3666 = load i64, ptr %t3665
  %r3667 = call i64 @rt_str_push_byte(i64 %r3664,i64 %r3666)
  store i64 %r3667, ptr %t3668
  %r3669 = load i64, ptr %t3541
  store i64 %r3669, ptr %t3670
  %r3671 = load i64, ptr %t3670
  store i64 115, ptr %t3672
  %r3673 = load i64, ptr %t3672
  %r3674 = call i64 @rt_str_push_byte(i64 %r3671,i64 %r3673)
  store i64 %r3674, ptr %t3675
  %r3676 = load i64, ptr %t3541
  store i64 %r3676, ptr %t3677
  %r3678 = load i64, ptr %t3677
  store i64 101, ptr %t3679
  %r3680 = load i64, ptr %t3679
  %r3681 = call i64 @rt_str_push_byte(i64 %r3678,i64 %r3680)
  store i64 %r3681, ptr %t3682
  store i64 0, ptr %t3616
  br label %L3619
L3619:
  store i64 0, ptr %t3683
  %r3684 = load i64, ptr %t3683
  ret i64 %r3684
L3685:
  store i64 0, ptr %t3602
  br label %L3605
L3605:
  %r3686 = load i64, ptr %t3542
  store i64 %r3686, ptr %t3687
  store i64 111, ptr %t3688
  %r3689 = load i64, ptr %t3687
  %r3690 = load i64, ptr %t3688
  %r3691 = icmp eq i64 %r3689, %r3690
  %r3692 = zext i1 %r3691 to i64
  store i64 %r3692, ptr %t3693
  %r3694 = load i64, ptr %t3693
  %r3695 = icmp ne i64 %r3694, 0
  store i64 zeroinitializer, ptr %t3696
  br i1 %r3695, label %L3697, label %L3699
L3697:
  %r3700 = load i64, ptr %t3541
  store i64 %r3700, ptr %t3701
  %r3702 = load i64, ptr %t3701
  %r3703 = load i64, ptr %t3543
  store i64 %r3703, ptr %t3704
  %r3705 = load i64, ptr %t3704
  %r3706 = call i64 @rt_push_digits_unsigned(i64 %r3702,i64 %r3705)
  store i64 %r3706, ptr %t3707
  store i64 0, ptr %t3708
  %r3709 = load i64, ptr %t3708
  ret i64 %r3709
L3710:
  store i64 0, ptr %t3696
  br label %L3699
L3699:
  %r3711 = load i64, ptr %t3542
  store i64 %r3711, ptr %t3712
  store i64 112, ptr %t3713
  %r3714 = load i64, ptr %t3712
  %r3715 = load i64, ptr %t3713
  %r3716 = icmp eq i64 %r3714, %r3715
  %r3717 = zext i1 %r3716 to i64
  store i64 %r3717, ptr %t3718
  %r3719 = load i64, ptr %t3718
  %r3720 = icmp ne i64 %r3719, 0
  store i64 zeroinitializer, ptr %t3721
  br i1 %r3720, label %L3722, label %L3724
L3722:
  %r3725 = load i64, ptr %t3541
  store i64 %r3725, ptr %t3726
  %r3727 = load i64, ptr %t3726
  %r3728 = load i64, ptr %t3543
  store i64 %r3728, ptr %t3729
  %r3730 = load i64, ptr %t3729
  store i64 1, ptr %t3731
  %r3732 = load i64, ptr %t3731
  %r3733 = call i64 @rt_push_float(i64 %r3727,i64 %r3730,i64 %r3732)
  store i64 %r3733, ptr %t3734
  store i64 0, ptr %t3735
  %r3736 = load i64, ptr %t3735
  ret i64 %r3736
L3737:
  store i64 0, ptr %t3721
  br label %L3724
L3724:
  %r3738 = load i64, ptr %t3542
  store i64 %r3738, ptr %t3739
  store i64 113, ptr %t3740
  %r3741 = load i64, ptr %t3739
  %r3742 = load i64, ptr %t3740
  %r3743 = icmp eq i64 %r3741, %r3742
  %r3744 = zext i1 %r3743 to i64
  store i64 %r3744, ptr %t3745
  %r3746 = load i64, ptr %t3745
  %r3747 = icmp ne i64 %r3746, 0
  store i64 zeroinitializer, ptr %t3748
  br i1 %r3747, label %L3749, label %L3751
L3749:
  %r3752 = load i64, ptr %t3541
  store i64 %r3752, ptr %t3753
  %r3754 = load i64, ptr %t3753
  %r3755 = load i64, ptr %t3543
  store i64 %r3755, ptr %t3756
  %r3757 = load i64, ptr %t3756
  store i64 0, ptr %t3758
  %r3759 = load i64, ptr %t3758
  %r3760 = call i64 @rt_push_float(i64 %r3754,i64 %r3757,i64 %r3759)
  store i64 %r3760, ptr %t3761
  store i64 0, ptr %t3762
  %r3763 = load i64, ptr %t3762
  ret i64 %r3763
L3764:
  store i64 0, ptr %t3748
  br label %L3751
L3751:
  %r3765 = load i64, ptr %t3543
  store i64 %r3765, ptr %t3766
  store i64 0, ptr %t3767
  %r3768 = load i64, ptr %t3766
  %r3769 = load i64, ptr %t3767
  %r3770 = icmp slt i64 %r3768, %r3769
  %r3771 = zext i1 %r3770 to i64
  store i64 %r3771, ptr %t3772
  %r3773 = load i64, ptr %t3772
  %r3774 = icmp ne i64 %r3773, 0
  store i64 zeroinitializer, ptr %t3775
  br i1 %r3774, label %L3776, label %L3778
L3776:
  %r3779 = load i64, ptr %t3541
  store i64 %r3779, ptr %t3780
  %r3781 = load i64, ptr %t3780
  store i64 45, ptr %t3782
  %r3783 = load i64, ptr %t3782
  %r3784 = call i64 @rt_str_push_byte(i64 %r3781,i64 %r3783)
  store i64 %r3784, ptr %t3785
  %r3786 = load i64, ptr %t3541
  store i64 %r3786, ptr %t3787
  %r3788 = load i64, ptr %t3787
  %r3789 = load i64, ptr %t3543
  store i64 %r3789, ptr %t3790
  %r3791 = load i64, ptr %t3790
  %r3792 = call i64 @rt_push_digits_neg(i64 %r3788,i64 %r3791)
  store i64 %r3792, ptr %t3793
  store i64 0, ptr %t3794
  %r3795 = load i64, ptr %t3794
  ret i64 %r3795
L3796:
  store i64 0, ptr %t3775
  br label %L3778
L3778:
  %r3797 = load i64, ptr %t3541
  store i64 %r3797, ptr %t3798
  %r3799 = load i64, ptr %t3798
  %r3800 = load i64, ptr %t3543
  store i64 %r3800, ptr %t3801
  %r3802 = load i64, ptr %t3801
  %r3803 = call i64 @rt_push_digits(i64 %r3799,i64 %r3802)
  store i64 %r3803, ptr %t3804
  store i64 0, ptr %t3805
  %r3806 = load i64, ptr %t3805
  ret i64 %r3806
}
define i64 @rt_str_equal(i64 %a94,i64 %a95) {
entry:
  %t3807 = alloca i64
  %t3808 = alloca i64
  %t3810 = alloca i64
  %t3813 = alloca i64
  %t3815 = alloca i64
  %t3817 = alloca i64
  %t3820 = alloca i64
  %t3822 = alloca i64
  %t3824 = alloca i64
  %t3827 = alloca i64
  %t3829 = alloca i64
  %t3831 = alloca i64
  %t3833 = alloca i64
  %t3836 = alloca i64
  %t3841 = alloca i64
  %t3848 = alloca i64
  %t3844 = alloca i64
  %t3852 = alloca i64
  %t3853 = alloca i64
  %t3858 = alloca i64
  %t3865 = alloca i64
  %t3861 = alloca i64
  %t3869 = alloca i64
  %t3870 = alloca i64
  %t3874 = alloca i64
  %t3877 = alloca i64
  %t3880 = alloca i64
  %t3881 = alloca i64
  %t3885 = alloca i64
  %t3888 = alloca i64
  %t3891 = alloca i64
  %t3898 = alloca i64
  %t3900 = alloca i64
  %t3902 = alloca i64
  %t3903 = alloca i64
  %t3908 = alloca i64
  %t3915 = alloca i64
  %t3911 = alloca i64
  %t3918 = alloca i64
  store i64 %a94, ptr %t3807
  store i64 %a95, ptr %t3808
  %r3809 = load i64, ptr %t3807
  store i64 %r3809, ptr %t3810
  %r3811 = load i64, ptr %t3810
  %r3812 = call i64 @rt_sv_obj(i64 %r3811)
  store i64 %r3812, ptr %t3813
  %r3814 = load i64, ptr %t3813
  store i64 %r3814, ptr %t3815
  %r3816 = load i64, ptr %t3808
  store i64 %r3816, ptr %t3817
  %r3818 = load i64, ptr %t3817
  %r3819 = call i64 @rt_sv_obj(i64 %r3818)
  store i64 %r3819, ptr %t3820
  %r3821 = load i64, ptr %t3820
  store i64 %r3821, ptr %t3822
  %r3823 = load i64, ptr %t3815
  store i64 %r3823, ptr %t3824
  %r3825 = load i64, ptr %t3824
  %r3826 = call i64 @rt_peek(i64 %r3825)
  store i64 %r3826, ptr %t3827
  %r3828 = load i64, ptr %t3827
  store i64 %r3828, ptr %t3829
  %r3830 = load i64, ptr %t3829
  store i64 %r3830, ptr %t3831
  %r3832 = load i64, ptr %t3822
  store i64 %r3832, ptr %t3833
  %r3834 = load i64, ptr %t3833
  %r3835 = call i64 @rt_peek(i64 %r3834)
  store i64 %r3835, ptr %t3836
  %r3837 = load i64, ptr %t3831
  %r3838 = load i64, ptr %t3836
  %r3839 = icmp ne i64 %r3837, %r3838
  %r3840 = zext i1 %r3839 to i64
  store i64 %r3840, ptr %t3841
  %r3842 = load i64, ptr %t3841
  %r3843 = icmp ne i64 %r3842, 0
  store i64 zeroinitializer, ptr %t3844
  br i1 %r3843, label %L3845, label %L3847
L3845:
  store i64 0, ptr %t3848
  %r3849 = load i64, ptr %t3848
  ret i64 %r3849
L3850:
  store i64 0, ptr %t3844
  br label %L3847
L3847:
  %r3851 = load i64, ptr %t3829
  store i64 %r3851, ptr %t3852
  store i64 0, ptr %t3853
  %r3854 = load i64, ptr %t3852
  %r3855 = load i64, ptr %t3853
  %r3856 = icmp eq i64 %r3854, %r3855
  %r3857 = zext i1 %r3856 to i64
  store i64 %r3857, ptr %t3858
  %r3859 = load i64, ptr %t3858
  %r3860 = icmp ne i64 %r3859, 0
  store i64 zeroinitializer, ptr %t3861
  br i1 %r3860, label %L3862, label %L3864
L3862:
  store i64 1, ptr %t3865
  %r3866 = load i64, ptr %t3865
  ret i64 %r3866
L3867:
  store i64 0, ptr %t3861
  br label %L3864
L3864:
  %r3868 = load i64, ptr %t3815
  store i64 %r3868, ptr %t3869
  store i64 16, ptr %t3870
  %r3871 = load i64, ptr %t3869
  %r3872 = load i64, ptr %t3870
  %r3873 = call i64 @rt_wadd(i64 %r3871, i64 %r3872, i64 7)
  store i64 %r3873, ptr %t3874
  %r3875 = load i64, ptr %t3874
  %r3876 = call i64 @rt_peek(i64 %r3875)
  store i64 %r3876, ptr %t3877
  %r3878 = load i64, ptr %t3877
  %r3879 = load i64, ptr %t3822
  store i64 %r3879, ptr %t3880
  store i64 16, ptr %t3881
  %r3882 = load i64, ptr %t3880
  %r3883 = load i64, ptr %t3881
  %r3884 = call i64 @rt_wadd(i64 %r3882, i64 %r3883, i64 7)
  store i64 %r3884, ptr %t3885
  %r3886 = load i64, ptr %t3885
  %r3887 = call i64 @rt_peek(i64 %r3886)
  store i64 %r3887, ptr %t3888
  %r3889 = load i64, ptr %t3888
  %r3890 = load i64, ptr %t3829
  store i64 %r3890, ptr %t3891
  %r3892 = load i64, ptr %t3891
  %r3893 = load i64, ptr %t3877
  %r3894 = load i64, ptr %t3888
  %r3895 = load i64, ptr %t3891
  %r3896 = call i32 @memcmp(i64 %r3893, i64 %r3894, i64 %r3895)
  %r3897 = sext i32 %r3896 to i64
  store i64 %r3897, ptr %t3898
  %r3899 = load i64, ptr %t3898
  store i64 %r3899, ptr %t3900
  %r3901 = load i64, ptr %t3900
  store i64 %r3901, ptr %t3902
  store i64 0, ptr %t3903
  %r3904 = load i64, ptr %t3902
  %r3905 = load i64, ptr %t3903
  %r3906 = icmp eq i64 %r3904, %r3905
  %r3907 = zext i1 %r3906 to i64
  store i64 %r3907, ptr %t3908
  %r3909 = load i64, ptr %t3908
  %r3910 = icmp ne i64 %r3909, 0
  store i64 zeroinitializer, ptr %t3911
  br i1 %r3910, label %L3912, label %L3914
L3912:
  store i64 1, ptr %t3915
  %r3916 = load i64, ptr %t3915
  ret i64 %r3916
L3917:
  store i64 0, ptr %t3911
  br label %L3914
L3914:
  store i64 0, ptr %t3918
  %r3919 = load i64, ptr %t3918
  ret i64 %r3919
}
define i64 @rt_str_say(i64 %a96) {
entry:
  %t3920 = alloca i64
  %t3922 = alloca i64
  %t3925 = alloca i64
  %t3927 = alloca i64
  %t3929 = alloca i64
  %t3932 = alloca i64
  %t3934 = alloca i64
  %t3936 = alloca i64
  %t3937 = alloca i64
  %t3941 = alloca i64
  %t3944 = alloca i64
  %t3946 = alloca i64
  %t3947 = alloca i64
  %t3949 = alloca i64
  %t3954 = alloca i64
  %t3956 = alloca i64
  %t3961 = alloca i64
  %t3965 = alloca i64
  %t3967 = alloca i64
  %t3971 = alloca i64
  %t3974 = alloca i64
  %t3977 = alloca i64
  %t3978 = alloca i64
  %t3982 = alloca i64
  %t3984 = alloca i64
  %t3987 = alloca i64
  %t3988 = alloca i64
  store i64 %a96, ptr %t3920
  %r3921 = load i64, ptr %t3920
  store i64 %r3921, ptr %t3922
  %r3923 = load i64, ptr %t3922
  %r3924 = call i64 @rt_sv_obj(i64 %r3923)
  store i64 %r3924, ptr %t3925
  %r3926 = load i64, ptr %t3925
  store i64 %r3926, ptr %t3927
  %r3928 = load i64, ptr %t3927
  store i64 %r3928, ptr %t3929
  %r3930 = load i64, ptr %t3929
  %r3931 = call i64 @rt_peek(i64 %r3930)
  store i64 %r3931, ptr %t3932
  %r3933 = load i64, ptr %t3932
  store i64 %r3933, ptr %t3934
  %r3935 = load i64, ptr %t3927
  store i64 %r3935, ptr %t3936
  store i64 16, ptr %t3937
  %r3938 = load i64, ptr %t3936
  %r3939 = load i64, ptr %t3937
  %r3940 = call i64 @rt_wadd(i64 %r3938, i64 %r3939, i64 7)
  store i64 %r3940, ptr %t3941
  %r3942 = load i64, ptr %t3941
  %r3943 = call i64 @rt_peek(i64 %r3942)
  store i64 %r3943, ptr %t3944
  %r3945 = load i64, ptr %t3944
  store i64 %r3945, ptr %t3946
  store i64 0, ptr %t3947
  %r3948 = load i64, ptr %t3947
  store i64 %r3948, ptr %t3949
  br label %L3950
L3950:
  %r3953 = load i64, ptr %t3949
  store i64 %r3953, ptr %t3954
  %r3955 = load i64, ptr %t3934
  store i64 %r3955, ptr %t3956
  %r3957 = load i64, ptr %t3954
  %r3958 = load i64, ptr %t3956
  %r3959 = icmp slt i64 %r3957, %r3958
  %r3960 = zext i1 %r3959 to i64
  store i64 %r3960, ptr %t3961
  %r3962 = load i64, ptr %t3961
  %r3963 = icmp ne i64 %r3962, 0
  br i1 %r3963, label %L3951, label %L3952
L3951:
  %r3964 = load i64, ptr %t3946
  store i64 %r3964, ptr %t3965
  %r3966 = load i64, ptr %t3949
  store i64 %r3966, ptr %t3967
  %r3968 = load i64, ptr %t3965
  %r3969 = load i64, ptr %t3967
  %r3970 = call i64 @rt_wadd(i64 %r3968, i64 %r3969, i64 7)
  store i64 %r3970, ptr %t3971
  %r3972 = load i64, ptr %t3971
  %r3973 = call i64 @rt_peek8(i64 %r3972)
  store i64 %r3973, ptr %t3974
  %r3975 = load i64, ptr %t3974
  %r3976 = call i64 @rt_out(i64 %r3975)
  store i64 %r3976, ptr %t3977
  store i64 1, ptr %t3978
  %r3979 = load i64, ptr %t3949
  %r3980 = load i64, ptr %t3978
  %r3981 = call i64 @rt_wadd(i64 %r3979, i64 %r3980, i64 7)
  store i64 %r3981, ptr %t3982
  %r3983 = load i64, ptr %t3982
  store i64 %r3983, ptr %t3949
  br label %L3950
L3952:
  store i64 10, ptr %t3984
  %r3985 = load i64, ptr %t3984
  %r3986 = call i64 @rt_out(i64 %r3985)
  store i64 %r3986, ptr %t3987
  store i64 0, ptr %t3988
  %r3989 = load i64, ptr %t3988
  ret i64 %r3989
}
define i64 @rt_display(i64 %a97,i64 %a98) {
entry:
  %t3990 = alloca i64
  %t3991 = alloca i64
  %t3993 = alloca i64
  %t3995 = alloca i64
  %t3997 = alloca i64
  %t4000 = alloca i64
  %t4003 = alloca i64
  %t4006 = alloca i64
  %t4008 = alloca i64
  %t4011 = alloca i64
  %t4013 = alloca i64
  %t4016 = alloca i64
  %t4017 = alloca i64
  store i64 %a97, ptr %t3990
  store i64 %a98, ptr %t3991
  %r3992 = call i64 @rt_str_new()
  store i64 %r3992, ptr %t3993
  %r3994 = load i64, ptr %t3993
  store i64 %r3994, ptr %t3995
  %r3996 = load i64, ptr %t3995
  store i64 %r3996, ptr %t3997
  %r3998 = load i64, ptr %t3997
  %r3999 = load i64, ptr %t3991
  store i64 %r3999, ptr %t4000
  %r4001 = load i64, ptr %t4000
  %r4002 = load i64, ptr %t3990
  store i64 %r4002, ptr %t4003
  %r4004 = load i64, ptr %t4003
  %r4005 = call i64 @rt_str_push_value(i64 %r3998,i64 %r4001,i64 %r4004)
  store i64 %r4005, ptr %t4006
  %r4007 = load i64, ptr %t3995
  store i64 %r4007, ptr %t4008
  %r4009 = load i64, ptr %t4008
  %r4010 = call i64 @rt_str_say(i64 %r4009)
  store i64 %r4010, ptr %t4011
  %r4012 = load i64, ptr %t3995
  store i64 %r4012, ptr %t4013
  %r4014 = load i64, ptr %t4013
  %r4015 = call i64 @rt_str_free(i64 %r4014)
  store i64 %r4015, ptr %t4016
  store i64 0, ptr %t4017
  %r4018 = load i64, ptr %t4017
  ret i64 %r4018
}
define i64 @rt_v_slot(i64 %a99) {
entry:
  %t4019 = alloca i64
  %t4020 = alloca i64
  %t4023 = alloca i64
  %t4025 = alloca i64
  %t4026 = alloca i64
  %t4030 = alloca i64
  %t4034 = alloca i64
  store i64 %a99, ptr %t4019
  store i64 5, ptr %t4020
  %r4021 = load i64, ptr %t4020
  %r4022 = call i64 @rt_st(i64 %r4021)
  store i64 %r4022, ptr %t4023
  %r4024 = load i64, ptr %t4019
  store i64 %r4024, ptr %t4025
  store i64 32, ptr %t4026
  %r4027 = load i64, ptr %t4025
  %r4028 = load i64, ptr %t4026
  %r4029 = call i64 @rt_wmul(i64 %r4027, i64 %r4028, i64 7)
  store i64 %r4029, ptr %t4030
  %r4031 = load i64, ptr %t4023
  %r4032 = load i64, ptr %t4030
  %r4033 = call i64 @rt_wadd(i64 %r4031, i64 %r4032, i64 7)
  store i64 %r4033, ptr %t4034
  %r4035 = load i64, ptr %t4034
  ret i64 %r4035
}
define i64 @rt_vec_new() {
entry:
  %t4036 = alloca i64
  %t4038 = alloca i64
  %t4041 = alloca i64
  %t4042 = alloca i64
  %t4046 = alloca i64
  %t4049 = alloca i64
  %t4050 = alloca i64
  %t4053 = alloca i64
  %t4054 = alloca i64
  %t4058 = alloca i64
  %t4060 = alloca i64
  %t4062 = alloca i64
  %t4063 = alloca i64
  %t4068 = alloca i64
  %t4076 = alloca i64
  %t4079 = alloca i64
  %t4081 = alloca i64
  %t4082 = alloca i64
  %t4085 = alloca i64
  %t4088 = alloca i64
  %t4089 = alloca i64
  %t4093 = alloca i64
  %t4096 = alloca i64
  %t4098 = alloca i64
  %t4100 = alloca i64
  %t4103 = alloca i64
  %t4105 = alloca i64
  %t4106 = alloca i64
  %t4110 = alloca i64
  %t4112 = alloca i64
  %t4115 = alloca i64
  %t4117 = alloca i64
  %t4118 = alloca i64
  %t4122 = alloca i64
  %t4124 = alloca i64
  %t4127 = alloca i64
  %t4129 = alloca i64
  %t4130 = alloca i64
  %t4134 = alloca i64
  %t4136 = alloca i64
  %t4139 = alloca i64
  %t4141 = alloca i64
  %t4071 = alloca i64
  %t4144 = alloca i64
  %t4147 = alloca i64
  %t4148 = alloca i64
  %t4151 = alloca i64
  %t4156 = alloca i64
  %t4163 = alloca i64
  %t4166 = alloca i64
  %t4167 = alloca i64
  %t4171 = alloca i64
  %t4173 = alloca i64
  %t4174 = alloca i64
  %t4177 = alloca i64
  %t4178 = alloca i64
  %t4183 = alloca i64
  %t4190 = alloca i64
  %t4186 = alloca i64
  %t4193 = alloca i64
  %t4195 = alloca i64
  %t4196 = alloca i64
  %t4200 = alloca i64
  %t4205 = alloca i64
  %t4213 = alloca i64
  %t4208 = alloca i64
  %t4214 = alloca i64
  %t4216 = alloca i64
  %t4219 = alloca i64
  %t4222 = alloca i64
  %t4223 = alloca i64
  %t4227 = alloca i64
  %t4230 = alloca i64
  %t4233 = alloca i64
  %t4234 = alloca i64
  %t4237 = alloca i64
  %t4240 = alloca i64
  %t4159 = alloca i64
  %t4241 = alloca i64
  %t4244 = alloca i64
  %t4246 = alloca i64
  %t4248 = alloca i64
  %t4251 = alloca i64
  %t4253 = alloca i64
  %t4255 = alloca i64
  %t4257 = alloca i64
  %t4260 = alloca i64
  %t4262 = alloca i64
  %t4263 = alloca i64
  %t4267 = alloca i64
  %t4269 = alloca i64
  %t4272 = alloca i64
  %t4274 = alloca i64
  %t4275 = alloca i64
  %t4279 = alloca i64
  %t4281 = alloca i64
  %t4284 = alloca i64
  %t4286 = alloca i64
  %t4287 = alloca i64
  %t4291 = alloca i64
  %t4293 = alloca i64
  %t4296 = alloca i64
  %t4297 = alloca i64
  %t4300 = alloca i64
  %t4301 = alloca i64
  %t4305 = alloca i64
  %t4308 = alloca i64
  %t4310 = alloca i64
  store i64 9, ptr %t4036
  %r4037 = load i64, ptr %t4036
  store i64 9, ptr %t4038
  %r4039 = load i64, ptr %t4038
  %r4040 = call i64 @rt_st(i64 %r4039)
  store i64 %r4040, ptr %t4041
  store i64 1, ptr %t4042
  %r4043 = load i64, ptr %t4041
  %r4044 = load i64, ptr %t4042
  %r4045 = call i64 @rt_wadd(i64 %r4043, i64 %r4044, i64 7)
  store i64 %r4045, ptr %t4046
  %r4047 = load i64, ptr %t4046
  %r4048 = call i64 @rt_set_st(i64 %r4037,i64 %r4047)
  store i64 %r4048, ptr %t4049
  store i64 8, ptr %t4050
  %r4051 = load i64, ptr %t4050
  %r4052 = call i64 @rt_st(i64 %r4051)
  store i64 %r4052, ptr %t4053
  store i64 1, ptr %t4054
  %r4055 = load i64, ptr %t4053
  %r4056 = load i64, ptr %t4054
  %r4057 = call i64 @rt_wsub(i64 %r4055, i64 %r4056, i64 7)
  store i64 %r4057, ptr %t4058
  %r4059 = load i64, ptr %t4058
  store i64 %r4059, ptr %t4060
  %r4061 = load i64, ptr %t4060
  store i64 %r4061, ptr %t4062
  store i64 0, ptr %t4063
  %r4064 = load i64, ptr %t4062
  %r4065 = load i64, ptr %t4063
  %r4066 = icmp sge i64 %r4064, %r4065
  %r4067 = zext i1 %r4066 to i64
  store i64 %r4067, ptr %t4068
  %r4069 = load i64, ptr %t4068
  %r4070 = icmp ne i64 %r4069, 0
  store i64 zeroinitializer, ptr %t4071
  br i1 %r4070, label %L4072, label %L4074
L4072:
  %r4075 = load i64, ptr %t4060
  store i64 %r4075, ptr %t4076
  %r4077 = load i64, ptr %t4076
  %r4078 = call i64 @rt_v_slot(i64 %r4077)
  store i64 %r4078, ptr %t4079
  %r4080 = load i64, ptr %t4079
  store i64 %r4080, ptr %t4081
  store i64 8, ptr %t4082
  %r4083 = load i64, ptr %t4082
  %r4084 = load i64, ptr %t4081
  store i64 %r4084, ptr %t4085
  %r4086 = load i64, ptr %t4085
  %r4087 = call i64 @rt_peek(i64 %r4086)
  store i64 %r4087, ptr %t4088
  store i64 1, ptr %t4089
  %r4090 = load i64, ptr %t4088
  %r4091 = load i64, ptr %t4089
  %r4092 = call i64 @rt_wadd(i64 %r4090, i64 %r4091, i64 7)
  store i64 %r4092, ptr %t4093
  %r4094 = load i64, ptr %t4093
  %r4095 = call i64 @rt_set_st(i64 %r4083,i64 %r4094)
  store i64 %r4095, ptr %t4096
  %r4097 = load i64, ptr %t4081
  store i64 %r4097, ptr %t4098
  %r4099 = load i64, ptr %t4098
  store i64 0, ptr %t4100
  %r4101 = load i64, ptr %t4100
  %r4102 = call i64 @rt_poke(i64 %r4099,i64 %r4101)
  store i64 %r4102, ptr %t4103
  %r4104 = load i64, ptr %t4081
  store i64 %r4104, ptr %t4105
  store i64 8, ptr %t4106
  %r4107 = load i64, ptr %t4105
  %r4108 = load i64, ptr %t4106
  %r4109 = call i64 @rt_wadd(i64 %r4107, i64 %r4108, i64 7)
  store i64 %r4109, ptr %t4110
  %r4111 = load i64, ptr %t4110
  store i64 0, ptr %t4112
  %r4113 = load i64, ptr %t4112
  %r4114 = call i64 @rt_poke(i64 %r4111,i64 %r4113)
  store i64 %r4114, ptr %t4115
  %r4116 = load i64, ptr %t4081
  store i64 %r4116, ptr %t4117
  store i64 16, ptr %t4118
  %r4119 = load i64, ptr %t4117
  %r4120 = load i64, ptr %t4118
  %r4121 = call i64 @rt_wadd(i64 %r4119, i64 %r4120, i64 7)
  store i64 %r4121, ptr %t4122
  %r4123 = load i64, ptr %t4122
  store i64 0, ptr %t4124
  %r4125 = load i64, ptr %t4124
  %r4126 = call i64 @rt_poke(i64 %r4123,i64 %r4125)
  store i64 %r4126, ptr %t4127
  %r4128 = load i64, ptr %t4081
  store i64 %r4128, ptr %t4129
  store i64 24, ptr %t4130
  %r4131 = load i64, ptr %t4129
  %r4132 = load i64, ptr %t4130
  %r4133 = call i64 @rt_wadd(i64 %r4131, i64 %r4132, i64 7)
  store i64 %r4133, ptr %t4134
  %r4135 = load i64, ptr %t4134
  store i64 0, ptr %t4136
  %r4137 = load i64, ptr %t4136
  %r4138 = call i64 @rt_poke(i64 %r4135,i64 %r4137)
  store i64 %r4138, ptr %t4139
  %r4140 = load i64, ptr %t4060
  store i64 %r4140, ptr %t4141
  %r4142 = load i64, ptr %t4141
  ret i64 %r4142
L4143:
  store i64 0, ptr %t4071
  br label %L4074
L4074:
  store i64 6, ptr %t4144
  %r4145 = load i64, ptr %t4144
  %r4146 = call i64 @rt_st(i64 %r4145)
  store i64 %r4146, ptr %t4147
  store i64 7, ptr %t4148
  %r4149 = load i64, ptr %t4148
  %r4150 = call i64 @rt_st(i64 %r4149)
  store i64 %r4150, ptr %t4151
  %r4152 = load i64, ptr %t4147
  %r4153 = load i64, ptr %t4151
  %r4154 = icmp eq i64 %r4152, %r4153
  %r4155 = zext i1 %r4154 to i64
  store i64 %r4155, ptr %t4156
  %r4157 = load i64, ptr %t4156
  %r4158 = icmp ne i64 %r4157, 0
  store i64 zeroinitializer, ptr %t4159
  br i1 %r4158, label %L4160, label %L4162
L4160:
  store i64 7, ptr %t4163
  %r4164 = load i64, ptr %t4163
  %r4165 = call i64 @rt_st(i64 %r4164)
  store i64 %r4165, ptr %t4166
  store i64 2, ptr %t4167
  %r4168 = load i64, ptr %t4166
  %r4169 = load i64, ptr %t4167
  %r4170 = call i64 @rt_wmul(i64 %r4168, i64 %r4169, i64 7)
  store i64 %r4170, ptr %t4171
  %r4172 = load i64, ptr %t4171
  store i64 %r4172, ptr %t4173
  store i64 7, ptr %t4174
  %r4175 = load i64, ptr %t4174
  %r4176 = call i64 @rt_st(i64 %r4175)
  store i64 %r4176, ptr %t4177
  store i64 16, ptr %t4178
  %r4179 = load i64, ptr %t4177
  %r4180 = load i64, ptr %t4178
  %r4181 = icmp slt i64 %r4179, %r4180
  %r4182 = zext i1 %r4181 to i64
  store i64 %r4182, ptr %t4183
  %r4184 = load i64, ptr %t4183
  %r4185 = icmp ne i64 %r4184, 0
  store i64 zeroinitializer, ptr %t4186
  br i1 %r4185, label %L4187, label %L4189
L4187:
  store i64 16, ptr %t4190
  %r4191 = load i64, ptr %t4190
  store i64 %r4191, ptr %t4173
  store i64 0, ptr %t4186
  br label %L4189
L4189:
  %r4192 = load i64, ptr %t4173
  store i64 %r4192, ptr %t4193
  %r4194 = call i64 @rt_max_word()
  store i64 %r4194, ptr %t4195
  store i64 32, ptr %t4196
  %r4197 = load i64, ptr %t4195
  %r4198 = load i64, ptr %t4196
  %r4199 = call i64 @rt_wquotient(i64 %r4197, i64 %r4198, i64 7)
  store i64 %r4199, ptr %t4200
  %r4201 = load i64, ptr %t4193
  %r4202 = load i64, ptr %t4200
  %r4203 = icmp sgt i64 %r4201, %r4202
  %r4204 = zext i1 %r4203 to i64
  store i64 %r4204, ptr %t4205
  %r4206 = load i64, ptr %t4205
  %r4207 = icmp ne i64 %r4206, 0
  store i64 zeroinitializer, ptr %t4208
  br i1 %r4207, label %L4209, label %L4211
L4209:
  %r4212 = call i64 @rt_sv_fail()
  store i64 %r4212, ptr %t4213
  store i64 0, ptr %t4208
  br label %L4211
L4211:
  store i64 5, ptr %t4214
  %r4215 = load i64, ptr %t4214
  store i64 5, ptr %t4216
  %r4217 = load i64, ptr %t4216
  %r4218 = call i64 @rt_st(i64 %r4217)
  store i64 %r4218, ptr %t4219
  %r4220 = load i64, ptr %t4219
  %r4221 = load i64, ptr %t4173
  store i64 %r4221, ptr %t4222
  store i64 32, ptr %t4223
  %r4224 = load i64, ptr %t4222
  %r4225 = load i64, ptr %t4223
  %r4226 = call i64 @rt_wmul(i64 %r4224, i64 %r4225, i64 7)
  store i64 %r4226, ptr %t4227
  %r4228 = load i64, ptr %t4227
  %r4229 = call i64 @rt_resize(i64 %r4220,i64 %r4228)
  store i64 %r4229, ptr %t4230
  %r4231 = load i64, ptr %t4230
  %r4232 = call i64 @rt_set_st(i64 %r4215,i64 %r4231)
  store i64 %r4232, ptr %t4233
  store i64 7, ptr %t4234
  %r4235 = load i64, ptr %t4234
  %r4236 = load i64, ptr %t4173
  store i64 %r4236, ptr %t4237
  %r4238 = load i64, ptr %t4237
  %r4239 = call i64 @rt_set_st(i64 %r4235,i64 %r4238)
  store i64 %r4239, ptr %t4240
  store i64 0, ptr %t4159
  br label %L4162
L4162:
  store i64 6, ptr %t4241
  %r4242 = load i64, ptr %t4241
  %r4243 = call i64 @rt_st(i64 %r4242)
  store i64 %r4243, ptr %t4244
  %r4245 = load i64, ptr %t4244
  store i64 %r4245, ptr %t4246
  %r4247 = load i64, ptr %t4246
  store i64 %r4247, ptr %t4248
  %r4249 = load i64, ptr %t4248
  %r4250 = call i64 @rt_v_slot(i64 %r4249)
  store i64 %r4250, ptr %t4251
  %r4252 = load i64, ptr %t4251
  store i64 %r4252, ptr %t4253
  %r4254 = load i64, ptr %t4253
  store i64 %r4254, ptr %t4255
  %r4256 = load i64, ptr %t4255
  store i64 0, ptr %t4257
  %r4258 = load i64, ptr %t4257
  %r4259 = call i64 @rt_poke(i64 %r4256,i64 %r4258)
  store i64 %r4259, ptr %t4260
  %r4261 = load i64, ptr %t4253
  store i64 %r4261, ptr %t4262
  store i64 8, ptr %t4263
  %r4264 = load i64, ptr %t4262
  %r4265 = load i64, ptr %t4263
  %r4266 = call i64 @rt_wadd(i64 %r4264, i64 %r4265, i64 7)
  store i64 %r4266, ptr %t4267
  %r4268 = load i64, ptr %t4267
  store i64 0, ptr %t4269
  %r4270 = load i64, ptr %t4269
  %r4271 = call i64 @rt_poke(i64 %r4268,i64 %r4270)
  store i64 %r4271, ptr %t4272
  %r4273 = load i64, ptr %t4253
  store i64 %r4273, ptr %t4274
  store i64 16, ptr %t4275
  %r4276 = load i64, ptr %t4274
  %r4277 = load i64, ptr %t4275
  %r4278 = call i64 @rt_wadd(i64 %r4276, i64 %r4277, i64 7)
  store i64 %r4278, ptr %t4279
  %r4280 = load i64, ptr %t4279
  store i64 0, ptr %t4281
  %r4282 = load i64, ptr %t4281
  %r4283 = call i64 @rt_poke(i64 %r4280,i64 %r4282)
  store i64 %r4283, ptr %t4284
  %r4285 = load i64, ptr %t4253
  store i64 %r4285, ptr %t4286
  store i64 24, ptr %t4287
  %r4288 = load i64, ptr %t4286
  %r4289 = load i64, ptr %t4287
  %r4290 = call i64 @rt_wadd(i64 %r4288, i64 %r4289, i64 7)
  store i64 %r4290, ptr %t4291
  %r4292 = load i64, ptr %t4291
  store i64 0, ptr %t4293
  %r4294 = load i64, ptr %t4293
  %r4295 = call i64 @rt_poke(i64 %r4292,i64 %r4294)
  store i64 %r4295, ptr %t4296
  store i64 6, ptr %t4297
  %r4298 = load i64, ptr %t4297
  %r4299 = load i64, ptr %t4246
  store i64 %r4299, ptr %t4300
  store i64 1, ptr %t4301
  %r4302 = load i64, ptr %t4300
  %r4303 = load i64, ptr %t4301
  %r4304 = call i64 @rt_wadd(i64 %r4302, i64 %r4303, i64 7)
  store i64 %r4304, ptr %t4305
  %r4306 = load i64, ptr %t4305
  %r4307 = call i64 @rt_set_st(i64 %r4298,i64 %r4306)
  store i64 %r4307, ptr %t4308
  %r4309 = load i64, ptr %t4246
  store i64 %r4309, ptr %t4310
  %r4311 = load i64, ptr %t4310
  ret i64 %r4311
}
define i64 @rt_vec_obj(i64 %a100) {
entry:
  %t4312 = alloca i64
  %t4314 = alloca i64
  %t4315 = alloca i64
  %t4320 = alloca i64
  %t4322 = alloca i64
  %t4328 = alloca i64
  %t4329 = alloca i64
  %t4332 = alloca i64
  %t4337 = alloca i64
  %t4346 = alloca i64
  %t4348 = alloca i64
  %t4350 = alloca i64
  %t4341 = alloca i64
  %t4352 = alloca i64
  %t4355 = alloca i64
  %t4357 = alloca i64
  %t4359 = alloca i64
  %t4360 = alloca i64
  %t4364 = alloca i64
  %t4367 = alloca i64
  %t4368 = alloca i64
  %t4373 = alloca i64
  %t4381 = alloca i64
  %t4383 = alloca i64
  %t4385 = alloca i64
  %t4376 = alloca i64
  %t4387 = alloca i64
  store i64 %a100, ptr %t4312
  %r4313 = load i64, ptr %t4312
  store i64 %r4313, ptr %t4314
  store i64 0, ptr %t4315
  %r4316 = load i64, ptr %t4314
  %r4317 = load i64, ptr %t4315
  %r4318 = icmp slt i64 %r4316, %r4317
  %r4319 = zext i1 %r4318 to i64
  store i64 %r4319, ptr %t4320
  %r4321 = load i64, ptr %t4320
  store i64 %r4321, ptr %t4322
  %r4323 = load i64, ptr %t4322
  %r4324 = icmp ne i64 %r4323, 0
  br i1 %r4324, label %L4326, label %L4325
L4325:
  %r4327 = load i64, ptr %t4312
  store i64 %r4327, ptr %t4328
  store i64 6, ptr %t4329
  %r4330 = load i64, ptr %t4329
  %r4331 = call i64 @rt_st(i64 %r4330)
  store i64 %r4331, ptr %t4332
  %r4333 = load i64, ptr %t4328
  %r4334 = load i64, ptr %t4332
  %r4335 = icmp sge i64 %r4333, %r4334
  %r4336 = zext i1 %r4335 to i64
  store i64 %r4336, ptr %t4337
  %r4338 = load i64, ptr %t4337
  store i64 %r4338, ptr %t4322
  br label %L4326
L4326:
  %r4339 = load i64, ptr %t4322
  %r4340 = icmp ne i64 %r4339, 0
  store i64 zeroinitializer, ptr %t4341
  br i1 %r4340, label %L4342, label %L4344
L4342:
  %r4345 = call i64 @rt_m_prefix()
  store i64 %r4345, ptr %t4346
  %r4347 = call i64 @rt_m_vec_range()
  store i64 %r4347, ptr %t4348
  %r4349 = call i64 @rt_die()
  store i64 %r4349, ptr %t4350
  store i64 0, ptr %t4341
  br label %L4344
L4344:
  %r4351 = load i64, ptr %t4312
  store i64 %r4351, ptr %t4352
  %r4353 = load i64, ptr %t4352
  %r4354 = call i64 @rt_v_slot(i64 %r4353)
  store i64 %r4354, ptr %t4355
  %r4356 = load i64, ptr %t4355
  store i64 %r4356, ptr %t4357
  %r4358 = load i64, ptr %t4357
  store i64 %r4358, ptr %t4359
  store i64 8, ptr %t4360
  %r4361 = load i64, ptr %t4359
  %r4362 = load i64, ptr %t4360
  %r4363 = call i64 @rt_wadd(i64 %r4361, i64 %r4362, i64 7)
  store i64 %r4363, ptr %t4364
  %r4365 = load i64, ptr %t4364
  %r4366 = call i64 @rt_peek(i64 %r4365)
  store i64 %r4366, ptr %t4367
  store i64 -1, ptr %t4368
  %r4369 = load i64, ptr %t4367
  %r4370 = load i64, ptr %t4368
  %r4371 = icmp eq i64 %r4369, %r4370
  %r4372 = zext i1 %r4371 to i64
  store i64 %r4372, ptr %t4373
  %r4374 = load i64, ptr %t4373
  %r4375 = icmp ne i64 %r4374, 0
  store i64 zeroinitializer, ptr %t4376
  br i1 %r4375, label %L4377, label %L4379
L4377:
  %r4380 = call i64 @rt_m_prefix()
  store i64 %r4380, ptr %t4381
  %r4382 = call i64 @rt_m_vec_freed()
  store i64 %r4382, ptr %t4383
  %r4384 = call i64 @rt_die()
  store i64 %r4384, ptr %t4385
  store i64 0, ptr %t4376
  br label %L4379
L4379:
  %r4386 = load i64, ptr %t4357
  store i64 %r4386, ptr %t4387
  %r4388 = load i64, ptr %t4387
  ret i64 %r4388
}
define i64 @rt_vec_drop_elem(i64 %a101,i64 %a102) {
entry:
  %t4389 = alloca i64
  %t4390 = alloca i64
  %t4392 = alloca i64
  %t4393 = alloca i64
  %t4398 = alloca i64
  %t4406 = alloca i64
  %t4409 = alloca i64
  %t4411 = alloca i64
  %t4412 = alloca i64
  %t4417 = alloca i64
  %t4425 = alloca i64
  %t4428 = alloca i64
  %t4430 = alloca i64
  %t4431 = alloca i64
  %t4436 = alloca i64
  %t4443 = alloca i64
  %t4446 = alloca i64
  %t4447 = alloca i64
  %t4452 = alloca i64
  %t4460 = alloca i64
  %t4462 = alloca i64
  %t4464 = alloca i64
  %t4455 = alloca i64
  %t4465 = alloca i64
  %t4468 = alloca i64
  %t4471 = alloca i64
  %t4474 = alloca i64
  %t4439 = alloca i64
  %t4420 = alloca i64
  %t4401 = alloca i64
  store i64 %a101, ptr %t4389
  store i64 %a102, ptr %t4390
  %r4391 = load i64, ptr %t4389
  store i64 %r4391, ptr %t4392
  store i64 3, ptr %t4393
  %r4394 = load i64, ptr %t4392
  %r4395 = load i64, ptr %t4393
  %r4396 = icmp eq i64 %r4394, %r4395
  %r4397 = zext i1 %r4396 to i64
  store i64 %r4397, ptr %t4398
  %r4399 = load i64, ptr %t4398
  %r4400 = icmp ne i64 %r4399, 0
  store i64 zeroinitializer, ptr %t4401
  br i1 %r4400, label %L4402, label %L4403
L4402:
  %r4405 = load i64, ptr %t4390
  store i64 %r4405, ptr %t4406
  %r4407 = load i64, ptr %t4406
  %r4408 = call i64 @rt_str_free(i64 %r4407)
  store i64 %r4408, ptr %t4409
  store i64 0, ptr %t4401
  br label %L4404
L4403:
  %r4410 = load i64, ptr %t4389
  store i64 %r4410, ptr %t4411
  store i64 1000000, ptr %t4412
  %r4413 = load i64, ptr %t4411
  %r4414 = load i64, ptr %t4412
  %r4415 = icmp sge i64 %r4413, %r4414
  %r4416 = zext i1 %r4415 to i64
  store i64 %r4416, ptr %t4417
  %r4418 = load i64, ptr %t4417
  %r4419 = icmp ne i64 %r4418, 0
  store i64 zeroinitializer, ptr %t4420
  br i1 %r4419, label %L4421, label %L4422
L4421:
  %r4424 = load i64, ptr %t4390
  store i64 %r4424, ptr %t4425
  %r4426 = load i64, ptr %t4425
  %r4427 = call i64 @rt_vec_free(i64 %r4426)
  store i64 %r4427, ptr %t4428
  store i64 0, ptr %t4420
  br label %L4423
L4422:
  %r4429 = load i64, ptr %t4389
  store i64 %r4429, ptr %t4430
  store i64 1000, ptr %t4431
  %r4432 = load i64, ptr %t4430
  %r4433 = load i64, ptr %t4431
  %r4434 = icmp sge i64 %r4432, %r4433
  %r4435 = zext i1 %r4434 to i64
  store i64 %r4435, ptr %t4436
  %r4437 = load i64, ptr %t4436
  %r4438 = icmp ne i64 %r4437, 0
  store i64 zeroinitializer, ptr %t4439
  br i1 %r4438, label %L4440, label %L4442
L4440:
  store i64 12, ptr %t4443
  %r4444 = load i64, ptr %t4443
  %r4445 = call i64 @rt_st(i64 %r4444)
  store i64 %r4445, ptr %t4446
  store i64 0, ptr %t4447
  %r4448 = load i64, ptr %t4446
  %r4449 = load i64, ptr %t4447
  %r4450 = icmp eq i64 %r4448, %r4449
  %r4451 = zext i1 %r4450 to i64
  store i64 %r4451, ptr %t4452
  %r4453 = load i64, ptr %t4452
  %r4454 = icmp ne i64 %r4453, 0
  store i64 zeroinitializer, ptr %t4455
  br i1 %r4454, label %L4456, label %L4458
L4456:
  %r4459 = call i64 @rt_m_prefix()
  store i64 %r4459, ptr %t4460
  %r4461 = call i64 @rt_m_drop_hook()
  store i64 %r4461, ptr %t4462
  %r4463 = call i64 @rt_die()
  store i64 %r4463, ptr %t4464
  store i64 0, ptr %t4455
  br label %L4458
L4458:
  store i64 12, ptr %t4465
  %r4466 = load i64, ptr %t4465
  %r4467 = call i64 @rt_st(i64 %r4466)
  store i64 %r4467, ptr %t4468
  %r4469 = load i64, ptr %t4468
  %r4470 = load i64, ptr %t4389
  store i64 %r4470, ptr %t4471
  %r4472 = load i64, ptr %t4471
  %r4473 = load i64, ptr %t4390
  store i64 %r4473, ptr %t4474
  %r4475 = load i64, ptr %t4474
  %r4476 = load i64, ptr %t4468
  %r4477 = load i64, ptr %t4471
  %r4478 = load i64, ptr %t4474
  call void @tr_call2v(i64 %r4476, i64 %r4477, i64 %r4478)
  store i64 0, ptr %t4439
  br label %L4442
L4442:
  %r4479 = load i64, ptr %t4439
  store i64 %r4479, ptr %t4420
  br label %L4423
L4423:
  %r4480 = load i64, ptr %t4420
  store i64 %r4480, ptr %t4401
  br label %L4404
L4404:
  %r4481 = load i64, ptr %t4401
  ret i64 %r4481
}
define i64 @rt_vec_copy_elem(i64 %a103,i64 %a104) {
entry:
  %t4482 = alloca i64
  %t4483 = alloca i64
  %t4485 = alloca i64
  %t4486 = alloca i64
  %t4491 = alloca i64
  %t4499 = alloca i64
  %t4502 = alloca i64
  %t4494 = alloca i64
  %t4506 = alloca i64
  %t4507 = alloca i64
  %t4512 = alloca i64
  %t4520 = alloca i64
  %t4523 = alloca i64
  %t4515 = alloca i64
  %t4527 = alloca i64
  %t4528 = alloca i64
  %t4533 = alloca i64
  %t4540 = alloca i64
  %t4543 = alloca i64
  %t4544 = alloca i64
  %t4549 = alloca i64
  %t4557 = alloca i64
  %t4559 = alloca i64
  %t4561 = alloca i64
  %t4552 = alloca i64
  %t4562 = alloca i64
  %t4565 = alloca i64
  %t4568 = alloca i64
  %t4571 = alloca i64
  %t4577 = alloca i64
  %t4536 = alloca i64
  %t4581 = alloca i64
  store i64 %a103, ptr %t4482
  store i64 %a104, ptr %t4483
  %r4484 = load i64, ptr %t4482
  store i64 %r4484, ptr %t4485
  store i64 3, ptr %t4486
  %r4487 = load i64, ptr %t4485
  %r4488 = load i64, ptr %t4486
  %r4489 = icmp eq i64 %r4487, %r4488
  %r4490 = zext i1 %r4489 to i64
  store i64 %r4490, ptr %t4491
  %r4492 = load i64, ptr %t4491
  %r4493 = icmp ne i64 %r4492, 0
  store i64 zeroinitializer, ptr %t4494
  br i1 %r4493, label %L4495, label %L4497
L4495:
  %r4498 = load i64, ptr %t4483
  store i64 %r4498, ptr %t4499
  %r4500 = load i64, ptr %t4499
  %r4501 = call i64 @rt_str_copy(i64 %r4500)
  store i64 %r4501, ptr %t4502
  %r4503 = load i64, ptr %t4502
  ret i64 %r4503
L4504:
  store i64 0, ptr %t4494
  br label %L4497
L4497:
  %r4505 = load i64, ptr %t4482
  store i64 %r4505, ptr %t4506
  store i64 1000000, ptr %t4507
  %r4508 = load i64, ptr %t4506
  %r4509 = load i64, ptr %t4507
  %r4510 = icmp sge i64 %r4508, %r4509
  %r4511 = zext i1 %r4510 to i64
  store i64 %r4511, ptr %t4512
  %r4513 = load i64, ptr %t4512
  %r4514 = icmp ne i64 %r4513, 0
  store i64 zeroinitializer, ptr %t4515
  br i1 %r4514, label %L4516, label %L4518
L4516:
  %r4519 = load i64, ptr %t4483
  store i64 %r4519, ptr %t4520
  %r4521 = load i64, ptr %t4520
  %r4522 = call i64 @rt_vec_copy(i64 %r4521)
  store i64 %r4522, ptr %t4523
  %r4524 = load i64, ptr %t4523
  ret i64 %r4524
L4525:
  store i64 0, ptr %t4515
  br label %L4518
L4518:
  %r4526 = load i64, ptr %t4482
  store i64 %r4526, ptr %t4527
  store i64 1000, ptr %t4528
  %r4529 = load i64, ptr %t4527
  %r4530 = load i64, ptr %t4528
  %r4531 = icmp sge i64 %r4529, %r4530
  %r4532 = zext i1 %r4531 to i64
  store i64 %r4532, ptr %t4533
  %r4534 = load i64, ptr %t4533
  %r4535 = icmp ne i64 %r4534, 0
  store i64 zeroinitializer, ptr %t4536
  br i1 %r4535, label %L4537, label %L4539
L4537:
  store i64 11, ptr %t4540
  %r4541 = load i64, ptr %t4540
  %r4542 = call i64 @rt_st(i64 %r4541)
  store i64 %r4542, ptr %t4543
  store i64 0, ptr %t4544
  %r4545 = load i64, ptr %t4543
  %r4546 = load i64, ptr %t4544
  %r4547 = icmp eq i64 %r4545, %r4546
  %r4548 = zext i1 %r4547 to i64
  store i64 %r4548, ptr %t4549
  %r4550 = load i64, ptr %t4549
  %r4551 = icmp ne i64 %r4550, 0
  store i64 zeroinitializer, ptr %t4552
  br i1 %r4551, label %L4553, label %L4555
L4553:
  %r4556 = call i64 @rt_m_prefix()
  store i64 %r4556, ptr %t4557
  %r4558 = call i64 @rt_m_copy_hook()
  store i64 %r4558, ptr %t4559
  %r4560 = call i64 @rt_die()
  store i64 %r4560, ptr %t4561
  store i64 0, ptr %t4552
  br label %L4555
L4555:
  store i64 11, ptr %t4562
  %r4563 = load i64, ptr %t4562
  %r4564 = call i64 @rt_st(i64 %r4563)
  store i64 %r4564, ptr %t4565
  %r4566 = load i64, ptr %t4565
  %r4567 = load i64, ptr %t4482
  store i64 %r4567, ptr %t4568
  %r4569 = load i64, ptr %t4568
  %r4570 = load i64, ptr %t4483
  store i64 %r4570, ptr %t4571
  %r4572 = load i64, ptr %t4571
  %r4573 = load i64, ptr %t4565
  %r4574 = load i64, ptr %t4568
  %r4575 = load i64, ptr %t4571
  %r4576 = call i64 @tr_call2(i64 %r4573, i64 %r4574, i64 %r4575)
  store i64 %r4576, ptr %t4577
  %r4578 = load i64, ptr %t4577
  ret i64 %r4578
L4579:
  store i64 0, ptr %t4536
  br label %L4539
L4539:
  %r4580 = load i64, ptr %t4483
  store i64 %r4580, ptr %t4581
  %r4582 = load i64, ptr %t4581
  ret i64 %r4582
}
define i64 @rt_vec_free(i64 %a105) {
entry:
  %t4583 = alloca i64
  %t4585 = alloca i64
  %t4586 = alloca i64
  %t4591 = alloca i64
  %t4598 = alloca i64
  %t4594 = alloca i64
  %t4602 = alloca i64
  %t4605 = alloca i64
  %t4607 = alloca i64
  %t4609 = alloca i64
  %t4612 = alloca i64
  %t4614 = alloca i64
  %t4616 = alloca i64
  %t4617 = alloca i64
  %t4621 = alloca i64
  %t4624 = alloca i64
  %t4626 = alloca i64
  %t4627 = alloca i64
  %t4629 = alloca i64
  %t4634 = alloca i64
  %t4636 = alloca i64
  %t4641 = alloca i64
  %t4645 = alloca i64
  %t4648 = alloca i64
  %t4651 = alloca i64
  %t4652 = alloca i64
  %t4656 = alloca i64
  %t4659 = alloca i64
  %t4661 = alloca i64
  %t4662 = alloca i64
  %t4666 = alloca i64
  %t4670 = alloca i64
  %t4673 = alloca i64
  %t4676 = alloca i64
  %t4677 = alloca i64
  %t4681 = alloca i64
  %t4684 = alloca i64
  %t4687 = alloca i64
  %t4689 = alloca i64
  %t4691 = alloca i64
  %t4692 = alloca i64
  %t4696 = alloca i64
  %t4699 = alloca i64
  %t4703 = alloca i64
  %t4704 = alloca i64
  %t4708 = alloca i64
  %t4710 = alloca i64
  %t4713 = alloca i64
  %t4715 = alloca i64
  %t4716 = alloca i64
  %t4720 = alloca i64
  %t4722 = alloca i64
  %t4725 = alloca i64
  %t4727 = alloca i64
  %t4729 = alloca i64
  %t4732 = alloca i64
  %t4733 = alloca i64
  %t4737 = alloca i64
  %t4740 = alloca i64
  %t4741 = alloca i64
  %t4744 = alloca i64
  %t4745 = alloca i64
  %t4749 = alloca i64
  %t4752 = alloca i64
  %t4753 = alloca i64
  %t4755 = alloca i64
  %t4758 = alloca i64
  %t4759 = alloca i64
  %t4763 = alloca i64
  %t4766 = alloca i64
  %t4767 = alloca i64
  store i64 %a105, ptr %t4583
  %r4584 = load i64, ptr %t4583
  store i64 %r4584, ptr %t4585
  store i64 -1, ptr %t4586
  %r4587 = load i64, ptr %t4585
  %r4588 = load i64, ptr %t4586
  %r4589 = icmp eq i64 %r4587, %r4588
  %r4590 = zext i1 %r4589 to i64
  store i64 %r4590, ptr %t4591
  %r4592 = load i64, ptr %t4591
  %r4593 = icmp ne i64 %r4592, 0
  store i64 zeroinitializer, ptr %t4594
  br i1 %r4593, label %L4595, label %L4597
L4595:
  store i64 0, ptr %t4598
  %r4599 = load i64, ptr %t4598
  ret i64 %r4599
L4600:
  store i64 0, ptr %t4594
  br label %L4597
L4597:
  %r4601 = load i64, ptr %t4583
  store i64 %r4601, ptr %t4602
  %r4603 = load i64, ptr %t4602
  %r4604 = call i64 @rt_vec_obj(i64 %r4603)
  store i64 %r4604, ptr %t4605
  %r4606 = load i64, ptr %t4605
  store i64 %r4606, ptr %t4607
  %r4608 = load i64, ptr %t4607
  store i64 %r4608, ptr %t4609
  %r4610 = load i64, ptr %t4609
  %r4611 = call i64 @rt_peek(i64 %r4610)
  store i64 %r4611, ptr %t4612
  %r4613 = load i64, ptr %t4612
  store i64 %r4613, ptr %t4614
  %r4615 = load i64, ptr %t4607
  store i64 %r4615, ptr %t4616
  store i64 24, ptr %t4617
  %r4618 = load i64, ptr %t4616
  %r4619 = load i64, ptr %t4617
  %r4620 = call i64 @rt_wadd(i64 %r4618, i64 %r4619, i64 7)
  store i64 %r4620, ptr %t4621
  %r4622 = load i64, ptr %t4621
  %r4623 = call i64 @rt_peek(i64 %r4622)
  store i64 %r4623, ptr %t4624
  %r4625 = load i64, ptr %t4624
  store i64 %r4625, ptr %t4626
  store i64 0, ptr %t4627
  %r4628 = load i64, ptr %t4627
  store i64 %r4628, ptr %t4629
  br label %L4630
L4630:
  %r4633 = load i64, ptr %t4629
  store i64 %r4633, ptr %t4634
  %r4635 = load i64, ptr %t4614
  store i64 %r4635, ptr %t4636
  %r4637 = load i64, ptr %t4634
  %r4638 = load i64, ptr %t4636
  %r4639 = icmp slt i64 %r4637, %r4638
  %r4640 = zext i1 %r4639 to i64
  store i64 %r4640, ptr %t4641
  %r4642 = load i64, ptr %t4641
  %r4643 = icmp ne i64 %r4642, 0
  br i1 %r4643, label %L4631, label %L4632
L4631:
  %r4644 = load i64, ptr %t4626
  store i64 %r4644, ptr %t4645
  %r4646 = load i64, ptr %t4645
  %r4647 = load i64, ptr %t4583
  store i64 %r4647, ptr %t4648
  %r4649 = load i64, ptr %t4648
  %r4650 = call i64 @rt_v_slot(i64 %r4649)
  store i64 %r4650, ptr %t4651
  store i64 16, ptr %t4652
  %r4653 = load i64, ptr %t4651
  %r4654 = load i64, ptr %t4652
  %r4655 = call i64 @rt_wadd(i64 %r4653, i64 %r4654, i64 7)
  store i64 %r4655, ptr %t4656
  %r4657 = load i64, ptr %t4656
  %r4658 = call i64 @rt_peek(i64 %r4657)
  store i64 %r4658, ptr %t4659
  %r4660 = load i64, ptr %t4629
  store i64 %r4660, ptr %t4661
  store i64 8, ptr %t4662
  %r4663 = load i64, ptr %t4661
  %r4664 = load i64, ptr %t4662
  %r4665 = call i64 @rt_wmul(i64 %r4663, i64 %r4664, i64 7)
  store i64 %r4665, ptr %t4666
  %r4667 = load i64, ptr %t4659
  %r4668 = load i64, ptr %t4666
  %r4669 = call i64 @rt_wadd(i64 %r4667, i64 %r4668, i64 7)
  store i64 %r4669, ptr %t4670
  %r4671 = load i64, ptr %t4670
  %r4672 = call i64 @rt_peek(i64 %r4671)
  store i64 %r4672, ptr %t4673
  %r4674 = load i64, ptr %t4673
  %r4675 = call i64 @rt_vec_drop_elem(i64 %r4646,i64 %r4674)
  store i64 %r4675, ptr %t4676
  store i64 1, ptr %t4677
  %r4678 = load i64, ptr %t4629
  %r4679 = load i64, ptr %t4677
  %r4680 = call i64 @rt_wadd(i64 %r4678, i64 %r4679, i64 7)
  store i64 %r4680, ptr %t4681
  %r4682 = load i64, ptr %t4681
  store i64 %r4682, ptr %t4629
  br label %L4630
L4632:
  %r4683 = load i64, ptr %t4583
  store i64 %r4683, ptr %t4684
  %r4685 = load i64, ptr %t4684
  %r4686 = call i64 @rt_v_slot(i64 %r4685)
  store i64 %r4686, ptr %t4687
  %r4688 = load i64, ptr %t4687
  store i64 %r4688, ptr %t4689
  %r4690 = load i64, ptr %t4689
  store i64 %r4690, ptr %t4691
  store i64 16, ptr %t4692
  %r4693 = load i64, ptr %t4691
  %r4694 = load i64, ptr %t4692
  %r4695 = call i64 @rt_wadd(i64 %r4693, i64 %r4694, i64 7)
  store i64 %r4695, ptr %t4696
  %r4697 = load i64, ptr %t4696
  %r4698 = call i64 @rt_peek(i64 %r4697)
  store i64 %r4698, ptr %t4699
  %r4700 = load i64, ptr %t4699
  %r4701 = load i64, ptr %t4699
  call void @free(i64 %r4701)
  %r4702 = load i64, ptr %t4689
  store i64 %r4702, ptr %t4703
  store i64 16, ptr %t4704
  %r4705 = load i64, ptr %t4703
  %r4706 = load i64, ptr %t4704
  %r4707 = call i64 @rt_wadd(i64 %r4705, i64 %r4706, i64 7)
  store i64 %r4707, ptr %t4708
  %r4709 = load i64, ptr %t4708
  store i64 0, ptr %t4710
  %r4711 = load i64, ptr %t4710
  %r4712 = call i64 @rt_poke(i64 %r4709,i64 %r4711)
  store i64 %r4712, ptr %t4713
  %r4714 = load i64, ptr %t4689
  store i64 %r4714, ptr %t4715
  store i64 8, ptr %t4716
  %r4717 = load i64, ptr %t4715
  %r4718 = load i64, ptr %t4716
  %r4719 = call i64 @rt_wadd(i64 %r4717, i64 %r4718, i64 7)
  store i64 %r4719, ptr %t4720
  %r4721 = load i64, ptr %t4720
  store i64 -1, ptr %t4722
  %r4723 = load i64, ptr %t4722
  %r4724 = call i64 @rt_poke(i64 %r4721,i64 %r4723)
  store i64 %r4724, ptr %t4725
  %r4726 = load i64, ptr %t4689
  store i64 %r4726, ptr %t4727
  %r4728 = load i64, ptr %t4727
  store i64 8, ptr %t4729
  %r4730 = load i64, ptr %t4729
  %r4731 = call i64 @rt_st(i64 %r4730)
  store i64 %r4731, ptr %t4732
  store i64 1, ptr %t4733
  %r4734 = load i64, ptr %t4732
  %r4735 = load i64, ptr %t4733
  %r4736 = call i64 @rt_wsub(i64 %r4734, i64 %r4735, i64 7)
  store i64 %r4736, ptr %t4737
  %r4738 = load i64, ptr %t4737
  %r4739 = call i64 @rt_poke(i64 %r4728,i64 %r4738)
  store i64 %r4739, ptr %t4740
  store i64 8, ptr %t4741
  %r4742 = load i64, ptr %t4741
  %r4743 = load i64, ptr %t4583
  store i64 %r4743, ptr %t4744
  store i64 1, ptr %t4745
  %r4746 = load i64, ptr %t4744
  %r4747 = load i64, ptr %t4745
  %r4748 = call i64 @rt_wadd(i64 %r4746, i64 %r4747, i64 7)
  store i64 %r4748, ptr %t4749
  %r4750 = load i64, ptr %t4749
  %r4751 = call i64 @rt_set_st(i64 %r4742,i64 %r4750)
  store i64 %r4751, ptr %t4752
  store i64 9, ptr %t4753
  %r4754 = load i64, ptr %t4753
  store i64 9, ptr %t4755
  %r4756 = load i64, ptr %t4755
  %r4757 = call i64 @rt_st(i64 %r4756)
  store i64 %r4757, ptr %t4758
  store i64 1, ptr %t4759
  %r4760 = load i64, ptr %t4758
  %r4761 = load i64, ptr %t4759
  %r4762 = call i64 @rt_wsub(i64 %r4760, i64 %r4761, i64 7)
  store i64 %r4762, ptr %t4763
  %r4764 = load i64, ptr %t4763
  %r4765 = call i64 @rt_set_st(i64 %r4754,i64 %r4764)
  store i64 %r4765, ptr %t4766
  store i64 0, ptr %t4767
  %r4768 = load i64, ptr %t4767
  ret i64 %r4768
}
define i64 @rt_vec_len(i64 %a106) {
entry:
  %t4769 = alloca i64
  %t4771 = alloca i64
  %t4774 = alloca i64
  %t4777 = alloca i64
  store i64 %a106, ptr %t4769
  %r4770 = load i64, ptr %t4769
  store i64 %r4770, ptr %t4771
  %r4772 = load i64, ptr %t4771
  %r4773 = call i64 @rt_vec_obj(i64 %r4772)
  store i64 %r4773, ptr %t4774
  %r4775 = load i64, ptr %t4774
  %r4776 = call i64 @rt_peek(i64 %r4775)
  store i64 %r4776, ptr %t4777
  %r4778 = load i64, ptr %t4777
  ret i64 %r4778
}
define i64 @rt_vec_push(i64 %a107,i64 %a108) {
entry:
  %t4779 = alloca i64
  %t4780 = alloca i64
  %t4782 = alloca i64
  %t4785 = alloca i64
  %t4787 = alloca i64
  %t4789 = alloca i64
  %t4792 = alloca i64
  %t4794 = alloca i64
  %t4796 = alloca i64
  %t4797 = alloca i64
  %t4801 = alloca i64
  %t4803 = alloca i64
  %t4804 = alloca i64
  %t4808 = alloca i64
  %t4811 = alloca i64
  %t4816 = alloca i64
  %t4824 = alloca i64
  %t4825 = alloca i64
  %t4829 = alloca i64
  %t4832 = alloca i64
  %t4835 = alloca i64
  %t4836 = alloca i64
  %t4840 = alloca i64
  %t4842 = alloca i64
  %t4845 = alloca i64
  %t4847 = alloca i64
  %t4849 = alloca i64
  %t4851 = alloca i64
  %t4852 = alloca i64
  %t4856 = alloca i64
  %t4861 = alloca i64
  %t4869 = alloca i64
  %t4864 = alloca i64
  %t4871 = alloca i64
  %t4872 = alloca i64
  %t4876 = alloca i64
  %t4879 = alloca i64
  %t4880 = alloca i64
  %t4884 = alloca i64
  %t4887 = alloca i64
  %t4890 = alloca i64
  %t4891 = alloca i64
  %t4895 = alloca i64
  %t4898 = alloca i64
  %t4901 = alloca i64
  %t4903 = alloca i64
  %t4904 = alloca i64
  %t4908 = alloca i64
  %t4911 = alloca i64
  %t4914 = alloca i64
  %t4819 = alloca i64
  %t4916 = alloca i64
  %t4917 = alloca i64
  %t4921 = alloca i64
  %t4924 = alloca i64
  %t4926 = alloca i64
  %t4927 = alloca i64
  %t4931 = alloca i64
  %t4935 = alloca i64
  %t4938 = alloca i64
  %t4941 = alloca i64
  %t4943 = alloca i64
  %t4946 = alloca i64
  %t4947 = alloca i64
  %t4951 = alloca i64
  %t4954 = alloca i64
  %t4955 = alloca i64
  store i64 %a107, ptr %t4779
  store i64 %a108, ptr %t4780
  %r4781 = load i64, ptr %t4779
  store i64 %r4781, ptr %t4782
  %r4783 = load i64, ptr %t4782
  %r4784 = call i64 @rt_vec_obj(i64 %r4783)
  store i64 %r4784, ptr %t4785
  %r4786 = load i64, ptr %t4785
  store i64 %r4786, ptr %t4787
  %r4788 = load i64, ptr %t4787
  store i64 %r4788, ptr %t4789
  %r4790 = load i64, ptr %t4789
  %r4791 = call i64 @rt_peek(i64 %r4790)
  store i64 %r4791, ptr %t4792
  %r4793 = load i64, ptr %t4792
  store i64 %r4793, ptr %t4794
  %r4795 = load i64, ptr %t4794
  store i64 %r4795, ptr %t4796
  store i64 1, ptr %t4797
  %r4798 = load i64, ptr %t4796
  %r4799 = load i64, ptr %t4797
  %r4800 = call i64 @rt_wadd(i64 %r4798, i64 %r4799, i64 7)
  store i64 %r4800, ptr %t4801
  %r4802 = load i64, ptr %t4787
  store i64 %r4802, ptr %t4803
  store i64 8, ptr %t4804
  %r4805 = load i64, ptr %t4803
  %r4806 = load i64, ptr %t4804
  %r4807 = call i64 @rt_wadd(i64 %r4805, i64 %r4806, i64 7)
  store i64 %r4807, ptr %t4808
  %r4809 = load i64, ptr %t4808
  %r4810 = call i64 @rt_peek(i64 %r4809)
  store i64 %r4810, ptr %t4811
  %r4812 = load i64, ptr %t4801
  %r4813 = load i64, ptr %t4811
  %r4814 = icmp sgt i64 %r4812, %r4813
  %r4815 = zext i1 %r4814 to i64
  store i64 %r4815, ptr %t4816
  %r4817 = load i64, ptr %t4816
  %r4818 = icmp ne i64 %r4817, 0
  store i64 zeroinitializer, ptr %t4819
  br i1 %r4818, label %L4820, label %L4822
L4820:
  %r4823 = load i64, ptr %t4787
  store i64 %r4823, ptr %t4824
  store i64 8, ptr %t4825
  %r4826 = load i64, ptr %t4824
  %r4827 = load i64, ptr %t4825
  %r4828 = call i64 @rt_wadd(i64 %r4826, i64 %r4827, i64 7)
  store i64 %r4828, ptr %t4829
  %r4830 = load i64, ptr %t4829
  %r4831 = call i64 @rt_peek(i64 %r4830)
  store i64 %r4831, ptr %t4832
  %r4833 = load i64, ptr %t4832
  %r4834 = load i64, ptr %t4794
  store i64 %r4834, ptr %t4835
  store i64 1, ptr %t4836
  %r4837 = load i64, ptr %t4835
  %r4838 = load i64, ptr %t4836
  %r4839 = call i64 @rt_wadd(i64 %r4837, i64 %r4838, i64 7)
  store i64 %r4839, ptr %t4840
  %r4841 = load i64, ptr %t4840
  store i64 8, ptr %t4842
  %r4843 = load i64, ptr %t4842
  %r4844 = call i64 @rt_grown_cap(i64 %r4833,i64 %r4841,i64 %r4843)
  store i64 %r4844, ptr %t4845
  %r4846 = load i64, ptr %t4845
  store i64 %r4846, ptr %t4847
  %r4848 = load i64, ptr %t4847
  store i64 %r4848, ptr %t4849
  %r4850 = call i64 @rt_max_word()
  store i64 %r4850, ptr %t4851
  store i64 8, ptr %t4852
  %r4853 = load i64, ptr %t4851
  %r4854 = load i64, ptr %t4852
  %r4855 = call i64 @rt_wquotient(i64 %r4853, i64 %r4854, i64 7)
  store i64 %r4855, ptr %t4856
  %r4857 = load i64, ptr %t4849
  %r4858 = load i64, ptr %t4856
  %r4859 = icmp sgt i64 %r4857, %r4858
  %r4860 = zext i1 %r4859 to i64
  store i64 %r4860, ptr %t4861
  %r4862 = load i64, ptr %t4861
  %r4863 = icmp ne i64 %r4862, 0
  store i64 zeroinitializer, ptr %t4864
  br i1 %r4863, label %L4865, label %L4867
L4865:
  %r4868 = call i64 @rt_sv_fail()
  store i64 %r4868, ptr %t4869
  store i64 0, ptr %t4864
  br label %L4867
L4867:
  %r4870 = load i64, ptr %t4787
  store i64 %r4870, ptr %t4871
  store i64 16, ptr %t4872
  %r4873 = load i64, ptr %t4871
  %r4874 = load i64, ptr %t4872
  %r4875 = call i64 @rt_wadd(i64 %r4873, i64 %r4874, i64 7)
  store i64 %r4875, ptr %t4876
  %r4877 = load i64, ptr %t4876
  %r4878 = load i64, ptr %t4787
  store i64 %r4878, ptr %t4879
  store i64 16, ptr %t4880
  %r4881 = load i64, ptr %t4879
  %r4882 = load i64, ptr %t4880
  %r4883 = call i64 @rt_wadd(i64 %r4881, i64 %r4882, i64 7)
  store i64 %r4883, ptr %t4884
  %r4885 = load i64, ptr %t4884
  %r4886 = call i64 @rt_peek(i64 %r4885)
  store i64 %r4886, ptr %t4887
  %r4888 = load i64, ptr %t4887
  %r4889 = load i64, ptr %t4847
  store i64 %r4889, ptr %t4890
  store i64 8, ptr %t4891
  %r4892 = load i64, ptr %t4890
  %r4893 = load i64, ptr %t4891
  %r4894 = call i64 @rt_wmul(i64 %r4892, i64 %r4893, i64 7)
  store i64 %r4894, ptr %t4895
  %r4896 = load i64, ptr %t4895
  %r4897 = call i64 @rt_resize(i64 %r4888,i64 %r4896)
  store i64 %r4897, ptr %t4898
  %r4899 = load i64, ptr %t4898
  %r4900 = call i64 @rt_poke(i64 %r4877,i64 %r4899)
  store i64 %r4900, ptr %t4901
  %r4902 = load i64, ptr %t4787
  store i64 %r4902, ptr %t4903
  store i64 8, ptr %t4904
  %r4905 = load i64, ptr %t4903
  %r4906 = load i64, ptr %t4904
  %r4907 = call i64 @rt_wadd(i64 %r4905, i64 %r4906, i64 7)
  store i64 %r4907, ptr %t4908
  %r4909 = load i64, ptr %t4908
  %r4910 = load i64, ptr %t4847
  store i64 %r4910, ptr %t4911
  %r4912 = load i64, ptr %t4911
  %r4913 = call i64 @rt_poke(i64 %r4909,i64 %r4912)
  store i64 %r4913, ptr %t4914
  store i64 0, ptr %t4819
  br label %L4822
L4822:
  %r4915 = load i64, ptr %t4787
  store i64 %r4915, ptr %t4916
  store i64 16, ptr %t4917
  %r4918 = load i64, ptr %t4916
  %r4919 = load i64, ptr %t4917
  %r4920 = call i64 @rt_wadd(i64 %r4918, i64 %r4919, i64 7)
  store i64 %r4920, ptr %t4921
  %r4922 = load i64, ptr %t4921
  %r4923 = call i64 @rt_peek(i64 %r4922)
  store i64 %r4923, ptr %t4924
  %r4925 = load i64, ptr %t4794
  store i64 %r4925, ptr %t4926
  store i64 8, ptr %t4927
  %r4928 = load i64, ptr %t4926
  %r4929 = load i64, ptr %t4927
  %r4930 = call i64 @rt_wmul(i64 %r4928, i64 %r4929, i64 7)
  store i64 %r4930, ptr %t4931
  %r4932 = load i64, ptr %t4924
  %r4933 = load i64, ptr %t4931
  %r4934 = call i64 @rt_wadd(i64 %r4932, i64 %r4933, i64 7)
  store i64 %r4934, ptr %t4935
  %r4936 = load i64, ptr %t4935
  %r4937 = load i64, ptr %t4780
  store i64 %r4937, ptr %t4938
  %r4939 = load i64, ptr %t4938
  %r4940 = call i64 @rt_poke(i64 %r4936,i64 %r4939)
  store i64 %r4940, ptr %t4941
  %r4942 = load i64, ptr %t4787
  store i64 %r4942, ptr %t4943
  %r4944 = load i64, ptr %t4943
  %r4945 = load i64, ptr %t4794
  store i64 %r4945, ptr %t4946
  store i64 1, ptr %t4947
  %r4948 = load i64, ptr %t4946
  %r4949 = load i64, ptr %t4947
  %r4950 = call i64 @rt_wadd(i64 %r4948, i64 %r4949, i64 7)
  store i64 %r4950, ptr %t4951
  %r4952 = load i64, ptr %t4951
  %r4953 = call i64 @rt_poke(i64 %r4944,i64 %r4952)
  store i64 %r4953, ptr %t4954
  store i64 0, ptr %t4955
  %r4956 = load i64, ptr %t4955
  ret i64 %r4956
}
define i64 @rt_oob(i64 %a109) {
entry:
  %t4957 = alloca i64
  %t4959 = alloca i64
  %t4961 = alloca i64
  %t4963 = alloca i64
  %t4966 = alloca i64
  %t4968 = alloca i64
  store i64 %a109, ptr %t4957
  %r4958 = call i64 @rt_m_prefix()
  store i64 %r4958, ptr %t4959
  %r4960 = call i64 @rt_m_oob()
  store i64 %r4960, ptr %t4961
  %r4962 = load i64, ptr %t4957
  store i64 %r4962, ptr %t4963
  %r4964 = load i64, ptr %t4963
  %r4965 = call i64 @rt_err_int(i64 %r4964)
  store i64 %r4965, ptr %t4966
  %r4967 = call i64 @rt_die()
  store i64 %r4967, ptr %t4968
  %r4969 = load i64, ptr %t4968
  ret i64 %r4969
}
define i64 @rt_vec_get(i64 %a110,i64 %a111) {
entry:
  %t4970 = alloca i64
  %t4971 = alloca i64
  %t4973 = alloca i64
  %t4976 = alloca i64
  %t4978 = alloca i64
  %t4980 = alloca i64
  %t4981 = alloca i64
  %t4986 = alloca i64
  %t4988 = alloca i64
  %t4994 = alloca i64
  %t4996 = alloca i64
  %t4999 = alloca i64
  %t5004 = alloca i64
  %t5013 = alloca i64
  %t5016 = alloca i64
  %t5019 = alloca i64
  %t5008 = alloca i64
  %t5021 = alloca i64
  %t5022 = alloca i64
  %t5026 = alloca i64
  %t5029 = alloca i64
  %t5031 = alloca i64
  %t5032 = alloca i64
  %t5036 = alloca i64
  %t5040 = alloca i64
  %t5043 = alloca i64
  store i64 %a110, ptr %t4970
  store i64 %a111, ptr %t4971
  %r4972 = load i64, ptr %t4970
  store i64 %r4972, ptr %t4973
  %r4974 = load i64, ptr %t4973
  %r4975 = call i64 @rt_vec_obj(i64 %r4974)
  store i64 %r4975, ptr %t4976
  %r4977 = load i64, ptr %t4976
  store i64 %r4977, ptr %t4978
  %r4979 = load i64, ptr %t4971
  store i64 %r4979, ptr %t4980
  store i64 0, ptr %t4981
  %r4982 = load i64, ptr %t4980
  %r4983 = load i64, ptr %t4981
  %r4984 = icmp slt i64 %r4982, %r4983
  %r4985 = zext i1 %r4984 to i64
  store i64 %r4985, ptr %t4986
  %r4987 = load i64, ptr %t4986
  store i64 %r4987, ptr %t4988
  %r4989 = load i64, ptr %t4988
  %r4990 = icmp ne i64 %r4989, 0
  br i1 %r4990, label %L4992, label %L4991
L4991:
  %r4993 = load i64, ptr %t4971
  store i64 %r4993, ptr %t4994
  %r4995 = load i64, ptr %t4978
  store i64 %r4995, ptr %t4996
  %r4997 = load i64, ptr %t4996
  %r4998 = call i64 @rt_peek(i64 %r4997)
  store i64 %r4998, ptr %t4999
  %r5000 = load i64, ptr %t4994
  %r5001 = load i64, ptr %t4999
  %r5002 = icmp sge i64 %r5000, %r5001
  %r5003 = zext i1 %r5002 to i64
  store i64 %r5003, ptr %t5004
  %r5005 = load i64, ptr %t5004
  store i64 %r5005, ptr %t4988
  br label %L4992
L4992:
  %r5006 = load i64, ptr %t4988
  %r5007 = icmp ne i64 %r5006, 0
  store i64 zeroinitializer, ptr %t5008
  br i1 %r5007, label %L5009, label %L5011
L5009:
  %r5012 = load i64, ptr %t4978
  store i64 %r5012, ptr %t5013
  %r5014 = load i64, ptr %t5013
  %r5015 = call i64 @rt_peek(i64 %r5014)
  store i64 %r5015, ptr %t5016
  %r5017 = load i64, ptr %t5016
  %r5018 = call i64 @rt_oob(i64 %r5017)
  store i64 %r5018, ptr %t5019
  store i64 0, ptr %t5008
  br label %L5011
L5011:
  %r5020 = load i64, ptr %t4978
  store i64 %r5020, ptr %t5021
  store i64 16, ptr %t5022
  %r5023 = load i64, ptr %t5021
  %r5024 = load i64, ptr %t5022
  %r5025 = call i64 @rt_wadd(i64 %r5023, i64 %r5024, i64 7)
  store i64 %r5025, ptr %t5026
  %r5027 = load i64, ptr %t5026
  %r5028 = call i64 @rt_peek(i64 %r5027)
  store i64 %r5028, ptr %t5029
  %r5030 = load i64, ptr %t4971
  store i64 %r5030, ptr %t5031
  store i64 8, ptr %t5032
  %r5033 = load i64, ptr %t5031
  %r5034 = load i64, ptr %t5032
  %r5035 = call i64 @rt_wmul(i64 %r5033, i64 %r5034, i64 7)
  store i64 %r5035, ptr %t5036
  %r5037 = load i64, ptr %t5029
  %r5038 = load i64, ptr %t5036
  %r5039 = call i64 @rt_wadd(i64 %r5037, i64 %r5038, i64 7)
  store i64 %r5039, ptr %t5040
  %r5041 = load i64, ptr %t5040
  %r5042 = call i64 @rt_peek(i64 %r5041)
  store i64 %r5042, ptr %t5043
  %r5044 = load i64, ptr %t5043
  ret i64 %r5044
}
define i64 @rt_vec_set(i64 %a112,i64 %a113,i64 %a114) {
entry:
  %t5045 = alloca i64
  %t5046 = alloca i64
  %t5047 = alloca i64
  %t5049 = alloca i64
  %t5052 = alloca i64
  %t5054 = alloca i64
  %t5056 = alloca i64
  %t5057 = alloca i64
  %t5062 = alloca i64
  %t5064 = alloca i64
  %t5070 = alloca i64
  %t5072 = alloca i64
  %t5075 = alloca i64
  %t5080 = alloca i64
  %t5089 = alloca i64
  %t5092 = alloca i64
  %t5095 = alloca i64
  %t5084 = alloca i64
  %t5097 = alloca i64
  %t5098 = alloca i64
  %t5102 = alloca i64
  %t5105 = alloca i64
  %t5107 = alloca i64
  %t5108 = alloca i64
  %t5112 = alloca i64
  %t5116 = alloca i64
  %t5119 = alloca i64
  %t5122 = alloca i64
  %t5123 = alloca i64
  store i64 %a112, ptr %t5045
  store i64 %a113, ptr %t5046
  store i64 %a114, ptr %t5047
  %r5048 = load i64, ptr %t5045
  store i64 %r5048, ptr %t5049
  %r5050 = load i64, ptr %t5049
  %r5051 = call i64 @rt_vec_obj(i64 %r5050)
  store i64 %r5051, ptr %t5052
  %r5053 = load i64, ptr %t5052
  store i64 %r5053, ptr %t5054
  %r5055 = load i64, ptr %t5046
  store i64 %r5055, ptr %t5056
  store i64 0, ptr %t5057
  %r5058 = load i64, ptr %t5056
  %r5059 = load i64, ptr %t5057
  %r5060 = icmp slt i64 %r5058, %r5059
  %r5061 = zext i1 %r5060 to i64
  store i64 %r5061, ptr %t5062
  %r5063 = load i64, ptr %t5062
  store i64 %r5063, ptr %t5064
  %r5065 = load i64, ptr %t5064
  %r5066 = icmp ne i64 %r5065, 0
  br i1 %r5066, label %L5068, label %L5067
L5067:
  %r5069 = load i64, ptr %t5046
  store i64 %r5069, ptr %t5070
  %r5071 = load i64, ptr %t5054
  store i64 %r5071, ptr %t5072
  %r5073 = load i64, ptr %t5072
  %r5074 = call i64 @rt_peek(i64 %r5073)
  store i64 %r5074, ptr %t5075
  %r5076 = load i64, ptr %t5070
  %r5077 = load i64, ptr %t5075
  %r5078 = icmp sge i64 %r5076, %r5077
  %r5079 = zext i1 %r5078 to i64
  store i64 %r5079, ptr %t5080
  %r5081 = load i64, ptr %t5080
  store i64 %r5081, ptr %t5064
  br label %L5068
L5068:
  %r5082 = load i64, ptr %t5064
  %r5083 = icmp ne i64 %r5082, 0
  store i64 zeroinitializer, ptr %t5084
  br i1 %r5083, label %L5085, label %L5087
L5085:
  %r5088 = load i64, ptr %t5054
  store i64 %r5088, ptr %t5089
  %r5090 = load i64, ptr %t5089
  %r5091 = call i64 @rt_peek(i64 %r5090)
  store i64 %r5091, ptr %t5092
  %r5093 = load i64, ptr %t5092
  %r5094 = call i64 @rt_oob(i64 %r5093)
  store i64 %r5094, ptr %t5095
  store i64 0, ptr %t5084
  br label %L5087
L5087:
  %r5096 = load i64, ptr %t5054
  store i64 %r5096, ptr %t5097
  store i64 16, ptr %t5098
  %r5099 = load i64, ptr %t5097
  %r5100 = load i64, ptr %t5098
  %r5101 = call i64 @rt_wadd(i64 %r5099, i64 %r5100, i64 7)
  store i64 %r5101, ptr %t5102
  %r5103 = load i64, ptr %t5102
  %r5104 = call i64 @rt_peek(i64 %r5103)
  store i64 %r5104, ptr %t5105
  %r5106 = load i64, ptr %t5046
  store i64 %r5106, ptr %t5107
  store i64 8, ptr %t5108
  %r5109 = load i64, ptr %t5107
  %r5110 = load i64, ptr %t5108
  %r5111 = call i64 @rt_wmul(i64 %r5109, i64 %r5110, i64 7)
  store i64 %r5111, ptr %t5112
  %r5113 = load i64, ptr %t5105
  %r5114 = load i64, ptr %t5112
  %r5115 = call i64 @rt_wadd(i64 %r5113, i64 %r5114, i64 7)
  store i64 %r5115, ptr %t5116
  %r5117 = load i64, ptr %t5116
  %r5118 = load i64, ptr %t5047
  store i64 %r5118, ptr %t5119
  %r5120 = load i64, ptr %t5119
  %r5121 = call i64 @rt_poke(i64 %r5117,i64 %r5120)
  store i64 %r5121, ptr %t5122
  store i64 0, ptr %t5123
  %r5124 = load i64, ptr %t5123
  ret i64 %r5124
}
define i64 @rt_vec_pushk(i64 %a115,i64 %a116,i64 %a117) {
entry:
  %t5125 = alloca i64
  %t5126 = alloca i64
  %t5127 = alloca i64
  %t5129 = alloca i64
  %t5132 = alloca i64
  %t5133 = alloca i64
  %t5137 = alloca i64
  %t5140 = alloca i64
  %t5143 = alloca i64
  %t5145 = alloca i64
  %t5148 = alloca i64
  %t5151 = alloca i64
  store i64 %a115, ptr %t5125
  store i64 %a116, ptr %t5126
  store i64 %a117, ptr %t5127
  %r5128 = load i64, ptr %t5125
  store i64 %r5128, ptr %t5129
  %r5130 = load i64, ptr %t5129
  %r5131 = call i64 @rt_vec_obj(i64 %r5130)
  store i64 %r5131, ptr %t5132
  store i64 24, ptr %t5133
  %r5134 = load i64, ptr %t5132
  %r5135 = load i64, ptr %t5133
  %r5136 = call i64 @rt_wadd(i64 %r5134, i64 %r5135, i64 7)
  store i64 %r5136, ptr %t5137
  %r5138 = load i64, ptr %t5137
  %r5139 = load i64, ptr %t5127
  store i64 %r5139, ptr %t5140
  %r5141 = load i64, ptr %t5140
  %r5142 = call i64 @rt_poke(i64 %r5138,i64 %r5141)
  store i64 %r5142, ptr %t5143
  %r5144 = load i64, ptr %t5125
  store i64 %r5144, ptr %t5145
  %r5146 = load i64, ptr %t5145
  %r5147 = load i64, ptr %t5126
  store i64 %r5147, ptr %t5148
  %r5149 = load i64, ptr %t5148
  %r5150 = call i64 @rt_vec_push(i64 %r5146,i64 %r5149)
  store i64 %r5150, ptr %t5151
  %r5152 = load i64, ptr %t5151
  ret i64 %r5152
}
define i64 @rt_vec_set_own(i64 %a118,i64 %a119,i64 %a120,i64 %a121) {
entry:
  %t5153 = alloca i64
  %t5154 = alloca i64
  %t5155 = alloca i64
  %t5156 = alloca i64
  %t5158 = alloca i64
  %t5161 = alloca i64
  %t5163 = alloca i64
  %t5165 = alloca i64
  %t5166 = alloca i64
  %t5171 = alloca i64
  %t5173 = alloca i64
  %t5179 = alloca i64
  %t5181 = alloca i64
  %t5184 = alloca i64
  %t5189 = alloca i64
  %t5198 = alloca i64
  %t5201 = alloca i64
  %t5204 = alloca i64
  %t5193 = alloca i64
  %t5206 = alloca i64
  %t5207 = alloca i64
  %t5211 = alloca i64
  %t5214 = alloca i64
  %t5217 = alloca i64
  %t5219 = alloca i64
  %t5220 = alloca i64
  %t5224 = alloca i64
  %t5227 = alloca i64
  %t5229 = alloca i64
  %t5230 = alloca i64
  %t5234 = alloca i64
  %t5238 = alloca i64
  %t5240 = alloca i64
  %t5242 = alloca i64
  %t5245 = alloca i64
  %t5247 = alloca i64
  %t5249 = alloca i64
  %t5252 = alloca i64
  %t5255 = alloca i64
  %t5257 = alloca i64
  %t5260 = alloca i64
  %t5263 = alloca i64
  %t5264 = alloca i64
  store i64 %a118, ptr %t5153
  store i64 %a119, ptr %t5154
  store i64 %a120, ptr %t5155
  store i64 %a121, ptr %t5156
  %r5157 = load i64, ptr %t5153
  store i64 %r5157, ptr %t5158
  %r5159 = load i64, ptr %t5158
  %r5160 = call i64 @rt_vec_obj(i64 %r5159)
  store i64 %r5160, ptr %t5161
  %r5162 = load i64, ptr %t5161
  store i64 %r5162, ptr %t5163
  %r5164 = load i64, ptr %t5154
  store i64 %r5164, ptr %t5165
  store i64 0, ptr %t5166
  %r5167 = load i64, ptr %t5165
  %r5168 = load i64, ptr %t5166
  %r5169 = icmp slt i64 %r5167, %r5168
  %r5170 = zext i1 %r5169 to i64
  store i64 %r5170, ptr %t5171
  %r5172 = load i64, ptr %t5171
  store i64 %r5172, ptr %t5173
  %r5174 = load i64, ptr %t5173
  %r5175 = icmp ne i64 %r5174, 0
  br i1 %r5175, label %L5177, label %L5176
L5176:
  %r5178 = load i64, ptr %t5154
  store i64 %r5178, ptr %t5179
  %r5180 = load i64, ptr %t5163
  store i64 %r5180, ptr %t5181
  %r5182 = load i64, ptr %t5181
  %r5183 = call i64 @rt_peek(i64 %r5182)
  store i64 %r5183, ptr %t5184
  %r5185 = load i64, ptr %t5179
  %r5186 = load i64, ptr %t5184
  %r5187 = icmp sge i64 %r5185, %r5186
  %r5188 = zext i1 %r5187 to i64
  store i64 %r5188, ptr %t5189
  %r5190 = load i64, ptr %t5189
  store i64 %r5190, ptr %t5173
  br label %L5177
L5177:
  %r5191 = load i64, ptr %t5173
  %r5192 = icmp ne i64 %r5191, 0
  store i64 zeroinitializer, ptr %t5193
  br i1 %r5192, label %L5194, label %L5196
L5194:
  %r5197 = load i64, ptr %t5163
  store i64 %r5197, ptr %t5198
  %r5199 = load i64, ptr %t5198
  %r5200 = call i64 @rt_peek(i64 %r5199)
  store i64 %r5200, ptr %t5201
  %r5202 = load i64, ptr %t5201
  %r5203 = call i64 @rt_oob(i64 %r5202)
  store i64 %r5203, ptr %t5204
  store i64 0, ptr %t5193
  br label %L5196
L5196:
  %r5205 = load i64, ptr %t5163
  store i64 %r5205, ptr %t5206
  store i64 24, ptr %t5207
  %r5208 = load i64, ptr %t5206
  %r5209 = load i64, ptr %t5207
  %r5210 = call i64 @rt_wadd(i64 %r5208, i64 %r5209, i64 7)
  store i64 %r5210, ptr %t5211
  %r5212 = load i64, ptr %t5211
  %r5213 = load i64, ptr %t5156
  store i64 %r5213, ptr %t5214
  %r5215 = load i64, ptr %t5214
  %r5216 = call i64 @rt_poke(i64 %r5212,i64 %r5215)
  store i64 %r5216, ptr %t5217
  %r5218 = load i64, ptr %t5163
  store i64 %r5218, ptr %t5219
  store i64 16, ptr %t5220
  %r5221 = load i64, ptr %t5219
  %r5222 = load i64, ptr %t5220
  %r5223 = call i64 @rt_wadd(i64 %r5221, i64 %r5222, i64 7)
  store i64 %r5223, ptr %t5224
  %r5225 = load i64, ptr %t5224
  %r5226 = call i64 @rt_peek(i64 %r5225)
  store i64 %r5226, ptr %t5227
  %r5228 = load i64, ptr %t5154
  store i64 %r5228, ptr %t5229
  store i64 8, ptr %t5230
  %r5231 = load i64, ptr %t5229
  %r5232 = load i64, ptr %t5230
  %r5233 = call i64 @rt_wmul(i64 %r5231, i64 %r5232, i64 7)
  store i64 %r5233, ptr %t5234
  %r5235 = load i64, ptr %t5227
  %r5236 = load i64, ptr %t5234
  %r5237 = call i64 @rt_wadd(i64 %r5235, i64 %r5236, i64 7)
  store i64 %r5237, ptr %t5238
  %r5239 = load i64, ptr %t5238
  store i64 %r5239, ptr %t5240
  %r5241 = load i64, ptr %t5240
  store i64 %r5241, ptr %t5242
  %r5243 = load i64, ptr %t5242
  %r5244 = call i64 @rt_peek(i64 %r5243)
  store i64 %r5244, ptr %t5245
  %r5246 = load i64, ptr %t5245
  store i64 %r5246, ptr %t5247
  %r5248 = load i64, ptr %t5240
  store i64 %r5248, ptr %t5249
  %r5250 = load i64, ptr %t5249
  %r5251 = load i64, ptr %t5155
  store i64 %r5251, ptr %t5252
  %r5253 = load i64, ptr %t5252
  %r5254 = call i64 @rt_poke(i64 %r5250,i64 %r5253)
  store i64 %r5254, ptr %t5255
  %r5256 = load i64, ptr %t5156
  store i64 %r5256, ptr %t5257
  %r5258 = load i64, ptr %t5257
  %r5259 = load i64, ptr %t5247
  store i64 %r5259, ptr %t5260
  %r5261 = load i64, ptr %t5260
  %r5262 = call i64 @rt_vec_drop_elem(i64 %r5258,i64 %r5261)
  store i64 %r5262, ptr %t5263
  store i64 0, ptr %t5264
  %r5265 = load i64, ptr %t5264
  ret i64 %r5265
}
define i64 @rt_vec_repeat(i64 %a122,i64 %a123,i64 %a124,i64 %a125) {
entry:
  %t5266 = alloca i64
  %t5267 = alloca i64
  %t5268 = alloca i64
  %t5269 = alloca i64
  %t5271 = alloca i64
  %t5272 = alloca i64
  %t5277 = alloca i64
  %t5285 = alloca i64
  %t5288 = alloca i64
  %t5291 = alloca i64
  %t5292 = alloca i64
  %t5280 = alloca i64
  %t5296 = alloca i64
  %t5299 = alloca i64
  %t5302 = alloca i64
  %t5305 = alloca i64
  %t5306 = alloca i64
  %t5308 = alloca i64
  %t5313 = alloca i64
  %t5315 = alloca i64
  %t5320 = alloca i64
  %t5324 = alloca i64
  %t5327 = alloca i64
  %t5330 = alloca i64
  %t5333 = alloca i64
  %t5336 = alloca i64
  %t5337 = alloca i64
  %t5341 = alloca i64
  %t5343 = alloca i64
  store i64 %a122, ptr %t5266
  store i64 %a123, ptr %t5267
  store i64 %a124, ptr %t5268
  store i64 %a125, ptr %t5269
  %r5270 = load i64, ptr %t5269
  store i64 %r5270, ptr %t5271
  store i64 0, ptr %t5272
  %r5273 = load i64, ptr %t5271
  %r5274 = load i64, ptr %t5272
  %r5275 = icmp sle i64 %r5273, %r5274
  %r5276 = zext i1 %r5275 to i64
  store i64 %r5276, ptr %t5277
  %r5278 = load i64, ptr %t5277
  %r5279 = icmp ne i64 %r5278, 0
  store i64 zeroinitializer, ptr %t5280
  br i1 %r5279, label %L5281, label %L5283
L5281:
  %r5284 = load i64, ptr %t5268
  store i64 %r5284, ptr %t5285
  %r5286 = load i64, ptr %t5285
  %r5287 = load i64, ptr %t5267
  store i64 %r5287, ptr %t5288
  %r5289 = load i64, ptr %t5288
  %r5290 = call i64 @rt_vec_drop_elem(i64 %r5286,i64 %r5289)
  store i64 %r5290, ptr %t5291
  store i64 0, ptr %t5292
  %r5293 = load i64, ptr %t5292
  ret i64 %r5293
L5294:
  store i64 0, ptr %t5280
  br label %L5283
L5283:
  %r5295 = load i64, ptr %t5266
  store i64 %r5295, ptr %t5296
  %r5297 = load i64, ptr %t5296
  %r5298 = load i64, ptr %t5267
  store i64 %r5298, ptr %t5299
  %r5300 = load i64, ptr %t5299
  %r5301 = load i64, ptr %t5268
  store i64 %r5301, ptr %t5302
  %r5303 = load i64, ptr %t5302
  %r5304 = call i64 @rt_vec_pushk(i64 %r5297,i64 %r5300,i64 %r5303)
  store i64 %r5304, ptr %t5305
  store i64 1, ptr %t5306
  %r5307 = load i64, ptr %t5306
  store i64 %r5307, ptr %t5308
  br label %L5309
L5309:
  %r5312 = load i64, ptr %t5308
  store i64 %r5312, ptr %t5313
  %r5314 = load i64, ptr %t5269
  store i64 %r5314, ptr %t5315
  %r5316 = load i64, ptr %t5313
  %r5317 = load i64, ptr %t5315
  %r5318 = icmp slt i64 %r5316, %r5317
  %r5319 = zext i1 %r5318 to i64
  store i64 %r5319, ptr %t5320
  %r5321 = load i64, ptr %t5320
  %r5322 = icmp ne i64 %r5321, 0
  br i1 %r5322, label %L5310, label %L5311
L5310:
  %r5323 = load i64, ptr %t5266
  store i64 %r5323, ptr %t5324
  %r5325 = load i64, ptr %t5324
  %r5326 = load i64, ptr %t5268
  store i64 %r5326, ptr %t5327
  %r5328 = load i64, ptr %t5327
  %r5329 = load i64, ptr %t5267
  store i64 %r5329, ptr %t5330
  %r5331 = load i64, ptr %t5330
  %r5332 = call i64 @rt_vec_copy_elem(i64 %r5328,i64 %r5331)
  store i64 %r5332, ptr %t5333
  %r5334 = load i64, ptr %t5333
  %r5335 = call i64 @rt_vec_push(i64 %r5325,i64 %r5334)
  store i64 %r5335, ptr %t5336
  store i64 1, ptr %t5337
  %r5338 = load i64, ptr %t5308
  %r5339 = load i64, ptr %t5337
  %r5340 = call i64 @rt_wadd(i64 %r5338, i64 %r5339, i64 7)
  store i64 %r5340, ptr %t5341
  %r5342 = load i64, ptr %t5341
  store i64 %r5342, ptr %t5308
  br label %L5309
L5311:
  store i64 0, ptr %t5343
  %r5344 = load i64, ptr %t5343
  ret i64 %r5344
}
define i64 @rt_vec_equal(i64 %a126,i64 %a127) {
entry:
  %t5345 = alloca i64
  %t5346 = alloca i64
  %t5348 = alloca i64
  %t5351 = alloca i64
  %t5353 = alloca i64
  %t5355 = alloca i64
  %t5358 = alloca i64
  %t5360 = alloca i64
  %t5362 = alloca i64
  %t5365 = alloca i64
  %t5367 = alloca i64
  %t5369 = alloca i64
  %t5371 = alloca i64
  %t5374 = alloca i64
  %t5379 = alloca i64
  %t5386 = alloca i64
  %t5382 = alloca i64
  %t5390 = alloca i64
  %t5391 = alloca i64
  %t5395 = alloca i64
  %t5398 = alloca i64
  %t5400 = alloca i64
  %t5401 = alloca i64
  %t5403 = alloca i64
  %t5408 = alloca i64
  %t5410 = alloca i64
  %t5415 = alloca i64
  %t5419 = alloca i64
  %t5422 = alloca i64
  %t5423 = alloca i64
  %t5427 = alloca i64
  %t5430 = alloca i64
  %t5432 = alloca i64
  %t5433 = alloca i64
  %t5437 = alloca i64
  %t5441 = alloca i64
  %t5444 = alloca i64
  %t5446 = alloca i64
  %t5448 = alloca i64
  %t5451 = alloca i64
  %t5452 = alloca i64
  %t5456 = alloca i64
  %t5459 = alloca i64
  %t5461 = alloca i64
  %t5462 = alloca i64
  %t5466 = alloca i64
  %t5470 = alloca i64
  %t5473 = alloca i64
  %t5475 = alloca i64
  %t5477 = alloca i64
  %t5478 = alloca i64
  %t5483 = alloca i64
  %t5491 = alloca i64
  %t5494 = alloca i64
  %t5497 = alloca i64
  %t5498 = alloca i64
  %t5503 = alloca i64
  %t5510 = alloca i64
  %t5506 = alloca i64
  %t5515 = alloca i64
  %t5517 = alloca i64
  %t5522 = alloca i64
  %t5529 = alloca i64
  %t5525 = alloca i64
  %t5486 = alloca i64
  %t5533 = alloca i64
  %t5537 = alloca i64
  %t5539 = alloca i64
  store i64 %a126, ptr %t5345
  store i64 %a127, ptr %t5346
  %r5347 = load i64, ptr %t5345
  store i64 %r5347, ptr %t5348
  %r5349 = load i64, ptr %t5348
  %r5350 = call i64 @rt_vec_obj(i64 %r5349)
  store i64 %r5350, ptr %t5351
  %r5352 = load i64, ptr %t5351
  store i64 %r5352, ptr %t5353
  %r5354 = load i64, ptr %t5346
  store i64 %r5354, ptr %t5355
  %r5356 = load i64, ptr %t5355
  %r5357 = call i64 @rt_vec_obj(i64 %r5356)
  store i64 %r5357, ptr %t5358
  %r5359 = load i64, ptr %t5358
  store i64 %r5359, ptr %t5360
  %r5361 = load i64, ptr %t5353
  store i64 %r5361, ptr %t5362
  %r5363 = load i64, ptr %t5362
  %r5364 = call i64 @rt_peek(i64 %r5363)
  store i64 %r5364, ptr %t5365
  %r5366 = load i64, ptr %t5365
  store i64 %r5366, ptr %t5367
  %r5368 = load i64, ptr %t5367
  store i64 %r5368, ptr %t5369
  %r5370 = load i64, ptr %t5360
  store i64 %r5370, ptr %t5371
  %r5372 = load i64, ptr %t5371
  %r5373 = call i64 @rt_peek(i64 %r5372)
  store i64 %r5373, ptr %t5374
  %r5375 = load i64, ptr %t5369
  %r5376 = load i64, ptr %t5374
  %r5377 = icmp ne i64 %r5375, %r5376
  %r5378 = zext i1 %r5377 to i64
  store i64 %r5378, ptr %t5379
  %r5380 = load i64, ptr %t5379
  %r5381 = icmp ne i64 %r5380, 0
  store i64 zeroinitializer, ptr %t5382
  br i1 %r5381, label %L5383, label %L5385
L5383:
  store i64 0, ptr %t5386
  %r5387 = load i64, ptr %t5386
  ret i64 %r5387
L5388:
  store i64 0, ptr %t5382
  br label %L5385
L5385:
  %r5389 = load i64, ptr %t5353
  store i64 %r5389, ptr %t5390
  store i64 24, ptr %t5391
  %r5392 = load i64, ptr %t5390
  %r5393 = load i64, ptr %t5391
  %r5394 = call i64 @rt_wadd(i64 %r5392, i64 %r5393, i64 7)
  store i64 %r5394, ptr %t5395
  %r5396 = load i64, ptr %t5395
  %r5397 = call i64 @rt_peek(i64 %r5396)
  store i64 %r5397, ptr %t5398
  %r5399 = load i64, ptr %t5398
  store i64 %r5399, ptr %t5400
  store i64 0, ptr %t5401
  %r5402 = load i64, ptr %t5401
  store i64 %r5402, ptr %t5403
  br label %L5404
L5404:
  %r5407 = load i64, ptr %t5403
  store i64 %r5407, ptr %t5408
  %r5409 = load i64, ptr %t5367
  store i64 %r5409, ptr %t5410
  %r5411 = load i64, ptr %t5408
  %r5412 = load i64, ptr %t5410
  %r5413 = icmp slt i64 %r5411, %r5412
  %r5414 = zext i1 %r5413 to i64
  store i64 %r5414, ptr %t5415
  %r5416 = load i64, ptr %t5415
  %r5417 = icmp ne i64 %r5416, 0
  br i1 %r5417, label %L5405, label %L5406
L5405:
  %r5418 = load i64, ptr %t5345
  store i64 %r5418, ptr %t5419
  %r5420 = load i64, ptr %t5419
  %r5421 = call i64 @rt_v_slot(i64 %r5420)
  store i64 %r5421, ptr %t5422
  store i64 16, ptr %t5423
  %r5424 = load i64, ptr %t5422
  %r5425 = load i64, ptr %t5423
  %r5426 = call i64 @rt_wadd(i64 %r5424, i64 %r5425, i64 7)
  store i64 %r5426, ptr %t5427
  %r5428 = load i64, ptr %t5427
  %r5429 = call i64 @rt_peek(i64 %r5428)
  store i64 %r5429, ptr %t5430
  %r5431 = load i64, ptr %t5403
  store i64 %r5431, ptr %t5432
  store i64 8, ptr %t5433
  %r5434 = load i64, ptr %t5432
  %r5435 = load i64, ptr %t5433
  %r5436 = call i64 @rt_wmul(i64 %r5434, i64 %r5435, i64 7)
  store i64 %r5436, ptr %t5437
  %r5438 = load i64, ptr %t5430
  %r5439 = load i64, ptr %t5437
  %r5440 = call i64 @rt_wadd(i64 %r5438, i64 %r5439, i64 7)
  store i64 %r5440, ptr %t5441
  %r5442 = load i64, ptr %t5441
  %r5443 = call i64 @rt_peek(i64 %r5442)
  store i64 %r5443, ptr %t5444
  %r5445 = load i64, ptr %t5444
  store i64 %r5445, ptr %t5446
  %r5447 = load i64, ptr %t5346
  store i64 %r5447, ptr %t5448
  %r5449 = load i64, ptr %t5448
  %r5450 = call i64 @rt_v_slot(i64 %r5449)
  store i64 %r5450, ptr %t5451
  store i64 16, ptr %t5452
  %r5453 = load i64, ptr %t5451
  %r5454 = load i64, ptr %t5452
  %r5455 = call i64 @rt_wadd(i64 %r5453, i64 %r5454, i64 7)
  store i64 %r5455, ptr %t5456
  %r5457 = load i64, ptr %t5456
  %r5458 = call i64 @rt_peek(i64 %r5457)
  store i64 %r5458, ptr %t5459
  %r5460 = load i64, ptr %t5403
  store i64 %r5460, ptr %t5461
  store i64 8, ptr %t5462
  %r5463 = load i64, ptr %t5461
  %r5464 = load i64, ptr %t5462
  %r5465 = call i64 @rt_wmul(i64 %r5463, i64 %r5464, i64 7)
  store i64 %r5465, ptr %t5466
  %r5467 = load i64, ptr %t5459
  %r5468 = load i64, ptr %t5466
  %r5469 = call i64 @rt_wadd(i64 %r5467, i64 %r5468, i64 7)
  store i64 %r5469, ptr %t5470
  %r5471 = load i64, ptr %t5470
  %r5472 = call i64 @rt_peek(i64 %r5471)
  store i64 %r5472, ptr %t5473
  %r5474 = load i64, ptr %t5473
  store i64 %r5474, ptr %t5475
  %r5476 = load i64, ptr %t5400
  store i64 %r5476, ptr %t5477
  store i64 1000000, ptr %t5478
  %r5479 = load i64, ptr %t5477
  %r5480 = load i64, ptr %t5478
  %r5481 = icmp sge i64 %r5479, %r5480
  %r5482 = zext i1 %r5481 to i64
  store i64 %r5482, ptr %t5483
  %r5484 = load i64, ptr %t5483
  %r5485 = icmp ne i64 %r5484, 0
  store i64 zeroinitializer, ptr %t5486
  br i1 %r5485, label %L5487, label %L5488
L5487:
  %r5490 = load i64, ptr %t5446
  store i64 %r5490, ptr %t5491
  %r5492 = load i64, ptr %t5491
  %r5493 = load i64, ptr %t5475
  store i64 %r5493, ptr %t5494
  %r5495 = load i64, ptr %t5494
  %r5496 = call i64 @rt_vec_equal(i64 %r5492,i64 %r5495)
  store i64 %r5496, ptr %t5497
  store i64 0, ptr %t5498
  %r5499 = load i64, ptr %t5497
  %r5500 = load i64, ptr %t5498
  %r5501 = icmp eq i64 %r5499, %r5500
  %r5502 = zext i1 %r5501 to i64
  store i64 %r5502, ptr %t5503
  %r5504 = load i64, ptr %t5503
  %r5505 = icmp ne i64 %r5504, 0
  store i64 zeroinitializer, ptr %t5506
  br i1 %r5505, label %L5507, label %L5509
L5507:
  store i64 0, ptr %t5510
  %r5511 = load i64, ptr %t5510
  ret i64 %r5511
L5512:
  store i64 0, ptr %t5506
  br label %L5509
L5509:
  %r5513 = load i64, ptr %t5506
  store i64 %r5513, ptr %t5486
  br label %L5489
L5488:
  %r5514 = load i64, ptr %t5446
  store i64 %r5514, ptr %t5515
  %r5516 = load i64, ptr %t5475
  store i64 %r5516, ptr %t5517
  %r5518 = load i64, ptr %t5515
  %r5519 = load i64, ptr %t5517
  %r5520 = icmp ne i64 %r5518, %r5519
  %r5521 = zext i1 %r5520 to i64
  store i64 %r5521, ptr %t5522
  %r5523 = load i64, ptr %t5522
  %r5524 = icmp ne i64 %r5523, 0
  store i64 zeroinitializer, ptr %t5525
  br i1 %r5524, label %L5526, label %L5528
L5526:
  store i64 0, ptr %t5529
  %r5530 = load i64, ptr %t5529
  ret i64 %r5530
L5531:
  store i64 0, ptr %t5525
  br label %L5528
L5528:
  %r5532 = load i64, ptr %t5525
  store i64 %r5532, ptr %t5486
  br label %L5489
L5489:
  store i64 1, ptr %t5533
  %r5534 = load i64, ptr %t5403
  %r5535 = load i64, ptr %t5533
  %r5536 = call i64 @rt_wadd(i64 %r5534, i64 %r5535, i64 7)
  store i64 %r5536, ptr %t5537
  %r5538 = load i64, ptr %t5537
  store i64 %r5538, ptr %t5403
  br label %L5404
L5406:
  store i64 1, ptr %t5539
  %r5540 = load i64, ptr %t5539
  ret i64 %r5540
}
define i64 @rt_vec_pop(i64 %a128) {
entry:
  %t5541 = alloca i64
  %t5543 = alloca i64
  %t5546 = alloca i64
  %t5548 = alloca i64
  %t5550 = alloca i64
  %t5553 = alloca i64
  %t5555 = alloca i64
  %t5557 = alloca i64
  %t5558 = alloca i64
  %t5563 = alloca i64
  %t5571 = alloca i64
  %t5573 = alloca i64
  %t5575 = alloca i64
  %t5566 = alloca i64
  %t5577 = alloca i64
  %t5580 = alloca i64
  %t5581 = alloca i64
  %t5585 = alloca i64
  %t5588 = alloca i64
  %t5590 = alloca i64
  %t5591 = alloca i64
  %t5595 = alloca i64
  %t5598 = alloca i64
  %t5600 = alloca i64
  %t5601 = alloca i64
  %t5605 = alloca i64
  %t5606 = alloca i64
  %t5610 = alloca i64
  %t5614 = alloca i64
  %t5617 = alloca i64
  store i64 %a128, ptr %t5541
  %r5542 = load i64, ptr %t5541
  store i64 %r5542, ptr %t5543
  %r5544 = load i64, ptr %t5543
  %r5545 = call i64 @rt_vec_obj(i64 %r5544)
  store i64 %r5545, ptr %t5546
  %r5547 = load i64, ptr %t5546
  store i64 %r5547, ptr %t5548
  %r5549 = load i64, ptr %t5548
  store i64 %r5549, ptr %t5550
  %r5551 = load i64, ptr %t5550
  %r5552 = call i64 @rt_peek(i64 %r5551)
  store i64 %r5552, ptr %t5553
  %r5554 = load i64, ptr %t5553
  store i64 %r5554, ptr %t5555
  %r5556 = load i64, ptr %t5555
  store i64 %r5556, ptr %t5557
  store i64 0, ptr %t5558
  %r5559 = load i64, ptr %t5557
  %r5560 = load i64, ptr %t5558
  %r5561 = icmp sle i64 %r5559, %r5560
  %r5562 = zext i1 %r5561 to i64
  store i64 %r5562, ptr %t5563
  %r5564 = load i64, ptr %t5563
  %r5565 = icmp ne i64 %r5564, 0
  store i64 zeroinitializer, ptr %t5566
  br i1 %r5565, label %L5567, label %L5569
L5567:
  %r5570 = call i64 @rt_m_prefix()
  store i64 %r5570, ptr %t5571
  %r5572 = call i64 @rt_m_pop()
  store i64 %r5572, ptr %t5573
  %r5574 = call i64 @rt_die()
  store i64 %r5574, ptr %t5575
  store i64 0, ptr %t5566
  br label %L5569
L5569:
  %r5576 = load i64, ptr %t5548
  store i64 %r5576, ptr %t5577
  %r5578 = load i64, ptr %t5577
  %r5579 = load i64, ptr %t5555
  store i64 %r5579, ptr %t5580
  store i64 1, ptr %t5581
  %r5582 = load i64, ptr %t5580
  %r5583 = load i64, ptr %t5581
  %r5584 = call i64 @rt_wsub(i64 %r5582, i64 %r5583, i64 7)
  store i64 %r5584, ptr %t5585
  %r5586 = load i64, ptr %t5585
  %r5587 = call i64 @rt_poke(i64 %r5578,i64 %r5586)
  store i64 %r5587, ptr %t5588
  %r5589 = load i64, ptr %t5548
  store i64 %r5589, ptr %t5590
  store i64 16, ptr %t5591
  %r5592 = load i64, ptr %t5590
  %r5593 = load i64, ptr %t5591
  %r5594 = call i64 @rt_wadd(i64 %r5592, i64 %r5593, i64 7)
  store i64 %r5594, ptr %t5595
  %r5596 = load i64, ptr %t5595
  %r5597 = call i64 @rt_peek(i64 %r5596)
  store i64 %r5597, ptr %t5598
  %r5599 = load i64, ptr %t5555
  store i64 %r5599, ptr %t5600
  store i64 1, ptr %t5601
  %r5602 = load i64, ptr %t5600
  %r5603 = load i64, ptr %t5601
  %r5604 = call i64 @rt_wsub(i64 %r5602, i64 %r5603, i64 7)
  store i64 %r5604, ptr %t5605
  store i64 8, ptr %t5606
  %r5607 = load i64, ptr %t5605
  %r5608 = load i64, ptr %t5606
  %r5609 = call i64 @rt_wmul(i64 %r5607, i64 %r5608, i64 7)
  store i64 %r5609, ptr %t5610
  %r5611 = load i64, ptr %t5598
  %r5612 = load i64, ptr %t5610
  %r5613 = call i64 @rt_wadd(i64 %r5611, i64 %r5612, i64 7)
  store i64 %r5613, ptr %t5614
  %r5615 = load i64, ptr %t5614
  %r5616 = call i64 @rt_peek(i64 %r5615)
  store i64 %r5616, ptr %t5617
  %r5618 = load i64, ptr %t5617
  ret i64 %r5618
}
define i64 @rt_continuation(i64 %a129) {
entry:
  %t5619 = alloca i64
  %t5621 = alloca i64
  %t5622 = alloca i64
  %t5627 = alloca i64
  %t5629 = alloca i64
  %t5635 = alloca i64
  %t5636 = alloca i64
  %t5641 = alloca i64
  store i64 %a129, ptr %t5619
  %r5620 = load i64, ptr %t5619
  store i64 %r5620, ptr %t5621
  store i64 128, ptr %t5622
  %r5623 = load i64, ptr %t5621
  %r5624 = load i64, ptr %t5622
  %r5625 = icmp sge i64 %r5623, %r5624
  %r5626 = zext i1 %r5625 to i64
  store i64 %r5626, ptr %t5627
  %r5628 = load i64, ptr %t5627
  store i64 %r5628, ptr %t5629
  %r5630 = load i64, ptr %t5629
  %r5631 = icmp ne i64 %r5630, 0
  br i1 %r5631, label %L5632, label %L5633
L5632:
  %r5634 = load i64, ptr %t5619
  store i64 %r5634, ptr %t5635
  store i64 192, ptr %t5636
  %r5637 = load i64, ptr %t5635
  %r5638 = load i64, ptr %t5636
  %r5639 = icmp slt i64 %r5637, %r5638
  %r5640 = zext i1 %r5639 to i64
  store i64 %r5640, ptr %t5641
  %r5642 = load i64, ptr %t5641
  store i64 %r5642, ptr %t5629
  br label %L5633
L5633:
  %r5643 = load i64, ptr %t5629
  ret i64 %r5643
}
define i64 @rt_str_slice(i64 %a130,i64 %a131,i64 %a132) {
entry:
  %t5644 = alloca i64
  %t5645 = alloca i64
  %t5646 = alloca i64
  %t5648 = alloca i64
  %t5651 = alloca i64
  %t5654 = alloca i64
  %t5656 = alloca i64
  %t5658 = alloca i64
  %t5659 = alloca i64
  %t5664 = alloca i64
  %t5666 = alloca i64
  %t5672 = alloca i64
  %t5674 = alloca i64
  %t5679 = alloca i64
  %t5682 = alloca i64
  %t5688 = alloca i64
  %t5690 = alloca i64
  %t5695 = alloca i64
  %t5704 = alloca i64
  %t5706 = alloca i64
  %t5708 = alloca i64
  %t5699 = alloca i64
  %t5710 = alloca i64
  %t5713 = alloca i64
  %t5714 = alloca i64
  %t5718 = alloca i64
  %t5721 = alloca i64
  %t5723 = alloca i64
  %t5724 = alloca i64
  %t5726 = alloca i64
  %t5728 = alloca i64
  %t5730 = alloca i64
  %t5735 = alloca i64
  %t5743 = alloca i64
  %t5745 = alloca i64
  %t5749 = alloca i64
  %t5752 = alloca i64
  %t5755 = alloca i64
  %t5762 = alloca i64
  %t5758 = alloca i64
  %t5738 = alloca i64
  %t5766 = alloca i64
  %t5768 = alloca i64
  %t5773 = alloca i64
  %t5781 = alloca i64
  %t5783 = alloca i64
  %t5787 = alloca i64
  %t5790 = alloca i64
  %t5793 = alloca i64
  %t5800 = alloca i64
  %t5796 = alloca i64
  %t5776 = alloca i64
  %t5804 = alloca i64
  %t5812 = alloca i64
  %t5814 = alloca i64
  %t5816 = alloca i64
  %t5807 = alloca i64
  %t5818 = alloca i64
  %t5820 = alloca i64
  %t5822 = alloca i64
  %t5824 = alloca i64
  %t5829 = alloca i64
  %t5837 = alloca i64
  %t5840 = alloca i64
  %t5842 = alloca i64
  %t5844 = alloca i64
  %t5847 = alloca i64
  %t5849 = alloca i64
  %t5853 = alloca i64
  %t5856 = alloca i64
  %t5858 = alloca i64
  %t5859 = alloca i64
  %t5863 = alloca i64
  %t5866 = alloca i64
  %t5869 = alloca i64
  %t5872 = alloca i64
  %t5873 = alloca i64
  %t5877 = alloca i64
  %t5880 = alloca i64
  %t5882 = alloca i64
  %t5886 = alloca i64
  %t5889 = alloca i64
  %t5891 = alloca i64
  %t5895 = alloca i64
  %t5901 = alloca i64
  %t5903 = alloca i64
  %t5906 = alloca i64
  %t5908 = alloca i64
  %t5912 = alloca i64
  %t5915 = alloca i64
  %t5832 = alloca i64
  %t5917 = alloca i64
  store i64 %a130, ptr %t5644
  store i64 %a131, ptr %t5645
  store i64 %a132, ptr %t5646
  %r5647 = load i64, ptr %t5644
  store i64 %r5647, ptr %t5648
  %r5649 = load i64, ptr %t5648
  %r5650 = call i64 @rt_sv_obj(i64 %r5649)
  store i64 %r5650, ptr %t5651
  %r5652 = load i64, ptr %t5651
  %r5653 = call i64 @rt_peek(i64 %r5652)
  store i64 %r5653, ptr %t5654
  %r5655 = load i64, ptr %t5654
  store i64 %r5655, ptr %t5656
  %r5657 = load i64, ptr %t5645
  store i64 %r5657, ptr %t5658
  store i64 0, ptr %t5659
  %r5660 = load i64, ptr %t5658
  %r5661 = load i64, ptr %t5659
  %r5662 = icmp slt i64 %r5660, %r5661
  %r5663 = zext i1 %r5662 to i64
  store i64 %r5663, ptr %t5664
  %r5665 = load i64, ptr %t5664
  store i64 %r5665, ptr %t5666
  %r5667 = load i64, ptr %t5666
  %r5668 = icmp ne i64 %r5667, 0
  br i1 %r5668, label %L5670, label %L5669
L5669:
  %r5671 = load i64, ptr %t5646
  store i64 %r5671, ptr %t5672
  %r5673 = load i64, ptr %t5645
  store i64 %r5673, ptr %t5674
  %r5675 = load i64, ptr %t5672
  %r5676 = load i64, ptr %t5674
  %r5677 = icmp slt i64 %r5675, %r5676
  %r5678 = zext i1 %r5677 to i64
  store i64 %r5678, ptr %t5679
  %r5680 = load i64, ptr %t5679
  store i64 %r5680, ptr %t5666
  br label %L5670
L5670:
  %r5681 = load i64, ptr %t5666
  store i64 %r5681, ptr %t5682
  %r5683 = load i64, ptr %t5682
  %r5684 = icmp ne i64 %r5683, 0
  br i1 %r5684, label %L5686, label %L5685
L5685:
  %r5687 = load i64, ptr %t5646
  store i64 %r5687, ptr %t5688
  %r5689 = load i64, ptr %t5656
  store i64 %r5689, ptr %t5690
  %r5691 = load i64, ptr %t5688
  %r5692 = load i64, ptr %t5690
  %r5693 = icmp sgt i64 %r5691, %r5692
  %r5694 = zext i1 %r5693 to i64
  store i64 %r5694, ptr %t5695
  %r5696 = load i64, ptr %t5695
  store i64 %r5696, ptr %t5682
  br label %L5686
L5686:
  %r5697 = load i64, ptr %t5682
  %r5698 = icmp ne i64 %r5697, 0
  store i64 zeroinitializer, ptr %t5699
  br i1 %r5698, label %L5700, label %L5702
L5700:
  %r5703 = call i64 @rt_m_prefix()
  store i64 %r5703, ptr %t5704
  %r5705 = call i64 @rt_m_slice()
  store i64 %r5705, ptr %t5706
  %r5707 = call i64 @rt_die()
  store i64 %r5707, ptr %t5708
  store i64 0, ptr %t5699
  br label %L5702
L5702:
  %r5709 = load i64, ptr %t5644
  store i64 %r5709, ptr %t5710
  %r5711 = load i64, ptr %t5710
  %r5712 = call i64 @rt_sv_obj(i64 %r5711)
  store i64 %r5712, ptr %t5713
  store i64 16, ptr %t5714
  %r5715 = load i64, ptr %t5713
  %r5716 = load i64, ptr %t5714
  %r5717 = call i64 @rt_wadd(i64 %r5715, i64 %r5716, i64 7)
  store i64 %r5717, ptr %t5718
  %r5719 = load i64, ptr %t5718
  %r5720 = call i64 @rt_peek(i64 %r5719)
  store i64 %r5720, ptr %t5721
  %r5722 = load i64, ptr %t5721
  store i64 %r5722, ptr %t5723
  store i64 0, ptr %t5724
  %r5725 = load i64, ptr %t5724
  store i64 %r5725, ptr %t5726
  %r5727 = load i64, ptr %t5645
  store i64 %r5727, ptr %t5728
  %r5729 = load i64, ptr %t5656
  store i64 %r5729, ptr %t5730
  %r5731 = load i64, ptr %t5728
  %r5732 = load i64, ptr %t5730
  %r5733 = icmp slt i64 %r5731, %r5732
  %r5734 = zext i1 %r5733 to i64
  store i64 %r5734, ptr %t5735
  %r5736 = load i64, ptr %t5735
  %r5737 = icmp ne i64 %r5736, 0
  store i64 zeroinitializer, ptr %t5738
  br i1 %r5737, label %L5739, label %L5741
L5739:
  %r5742 = load i64, ptr %t5723
  store i64 %r5742, ptr %t5743
  %r5744 = load i64, ptr %t5645
  store i64 %r5744, ptr %t5745
  %r5746 = load i64, ptr %t5743
  %r5747 = load i64, ptr %t5745
  %r5748 = call i64 @rt_wadd(i64 %r5746, i64 %r5747, i64 7)
  store i64 %r5748, ptr %t5749
  %r5750 = load i64, ptr %t5749
  %r5751 = call i64 @rt_peek8(i64 %r5750)
  store i64 %r5751, ptr %t5752
  %r5753 = load i64, ptr %t5752
  %r5754 = call i64 @rt_continuation(i64 %r5753)
  store i64 %r5754, ptr %t5755
  %r5756 = load i64, ptr %t5755
  %r5757 = icmp ne i64 %r5756, 0
  store i64 zeroinitializer, ptr %t5758
  br i1 %r5757, label %L5759, label %L5761
L5759:
  store i64 1, ptr %t5762
  %r5763 = load i64, ptr %t5762
  store i64 %r5763, ptr %t5726
  store i64 0, ptr %t5758
  br label %L5761
L5761:
  %r5764 = load i64, ptr %t5758
  store i64 %r5764, ptr %t5738
  br label %L5741
L5741:
  %r5765 = load i64, ptr %t5646
  store i64 %r5765, ptr %t5766
  %r5767 = load i64, ptr %t5656
  store i64 %r5767, ptr %t5768
  %r5769 = load i64, ptr %t5766
  %r5770 = load i64, ptr %t5768
  %r5771 = icmp slt i64 %r5769, %r5770
  %r5772 = zext i1 %r5771 to i64
  store i64 %r5772, ptr %t5773
  %r5774 = load i64, ptr %t5773
  %r5775 = icmp ne i64 %r5774, 0
  store i64 zeroinitializer, ptr %t5776
  br i1 %r5775, label %L5777, label %L5779
L5777:
  %r5780 = load i64, ptr %t5723
  store i64 %r5780, ptr %t5781
  %r5782 = load i64, ptr %t5646
  store i64 %r5782, ptr %t5783
  %r5784 = load i64, ptr %t5781
  %r5785 = load i64, ptr %t5783
  %r5786 = call i64 @rt_wadd(i64 %r5784, i64 %r5785, i64 7)
  store i64 %r5786, ptr %t5787
  %r5788 = load i64, ptr %t5787
  %r5789 = call i64 @rt_peek8(i64 %r5788)
  store i64 %r5789, ptr %t5790
  %r5791 = load i64, ptr %t5790
  %r5792 = call i64 @rt_continuation(i64 %r5791)
  store i64 %r5792, ptr %t5793
  %r5794 = load i64, ptr %t5793
  %r5795 = icmp ne i64 %r5794, 0
  store i64 zeroinitializer, ptr %t5796
  br i1 %r5795, label %L5797, label %L5799
L5797:
  store i64 1, ptr %t5800
  %r5801 = load i64, ptr %t5800
  store i64 %r5801, ptr %t5726
  store i64 0, ptr %t5796
  br label %L5799
L5799:
  %r5802 = load i64, ptr %t5796
  store i64 %r5802, ptr %t5776
  br label %L5779
L5779:
  %r5803 = load i64, ptr %t5726
  store i64 %r5803, ptr %t5804
  %r5805 = load i64, ptr %t5804
  %r5806 = icmp ne i64 %r5805, 0
  store i64 zeroinitializer, ptr %t5807
  br i1 %r5806, label %L5808, label %L5810
L5808:
  %r5811 = call i64 @rt_m_prefix()
  store i64 %r5811, ptr %t5812
  %r5813 = call i64 @rt_m_utf8()
  store i64 %r5813, ptr %t5814
  %r5815 = call i64 @rt_die()
  store i64 %r5815, ptr %t5816
  store i64 0, ptr %t5807
  br label %L5810
L5810:
  %r5817 = call i64 @rt_str_new()
  store i64 %r5817, ptr %t5818
  %r5819 = load i64, ptr %t5818
  store i64 %r5819, ptr %t5820
  %r5821 = load i64, ptr %t5646
  store i64 %r5821, ptr %t5822
  %r5823 = load i64, ptr %t5645
  store i64 %r5823, ptr %t5824
  %r5825 = load i64, ptr %t5822
  %r5826 = load i64, ptr %t5824
  %r5827 = icmp sgt i64 %r5825, %r5826
  %r5828 = zext i1 %r5827 to i64
  store i64 %r5828, ptr %t5829
  %r5830 = load i64, ptr %t5829
  %r5831 = icmp ne i64 %r5830, 0
  store i64 zeroinitializer, ptr %t5832
  br i1 %r5831, label %L5833, label %L5835
L5833:
  %r5836 = load i64, ptr %t5820
  store i64 %r5836, ptr %t5837
  %r5838 = load i64, ptr %t5837
  %r5839 = call i64 @rt_sv_obj(i64 %r5838)
  store i64 %r5839, ptr %t5840
  %r5841 = load i64, ptr %t5840
  store i64 %r5841, ptr %t5842
  %r5843 = load i64, ptr %t5842
  store i64 %r5843, ptr %t5844
  %r5845 = load i64, ptr %t5844
  %r5846 = load i64, ptr %t5646
  store i64 %r5846, ptr %t5847
  %r5848 = load i64, ptr %t5645
  store i64 %r5848, ptr %t5849
  %r5850 = load i64, ptr %t5847
  %r5851 = load i64, ptr %t5849
  %r5852 = call i64 @rt_wsub(i64 %r5850, i64 %r5851, i64 7)
  store i64 %r5852, ptr %t5853
  %r5854 = load i64, ptr %t5853
  %r5855 = call i64 @rt_s_reserve(i64 %r5845,i64 %r5854)
  store i64 %r5855, ptr %t5856
  %r5857 = load i64, ptr %t5842
  store i64 %r5857, ptr %t5858
  store i64 16, ptr %t5859
  %r5860 = load i64, ptr %t5858
  %r5861 = load i64, ptr %t5859
  %r5862 = call i64 @rt_wadd(i64 %r5860, i64 %r5861, i64 7)
  store i64 %r5862, ptr %t5863
  %r5864 = load i64, ptr %t5863
  %r5865 = call i64 @rt_peek(i64 %r5864)
  store i64 %r5865, ptr %t5866
  %r5867 = load i64, ptr %t5866
  %r5868 = load i64, ptr %t5644
  store i64 %r5868, ptr %t5869
  %r5870 = load i64, ptr %t5869
  %r5871 = call i64 @rt_sv_obj(i64 %r5870)
  store i64 %r5871, ptr %t5872
  store i64 16, ptr %t5873
  %r5874 = load i64, ptr %t5872
  %r5875 = load i64, ptr %t5873
  %r5876 = call i64 @rt_wadd(i64 %r5874, i64 %r5875, i64 7)
  store i64 %r5876, ptr %t5877
  %r5878 = load i64, ptr %t5877
  %r5879 = call i64 @rt_peek(i64 %r5878)
  store i64 %r5879, ptr %t5880
  %r5881 = load i64, ptr %t5645
  store i64 %r5881, ptr %t5882
  %r5883 = load i64, ptr %t5880
  %r5884 = load i64, ptr %t5882
  %r5885 = call i64 @rt_wadd(i64 %r5883, i64 %r5884, i64 7)
  store i64 %r5885, ptr %t5886
  %r5887 = load i64, ptr %t5886
  %r5888 = load i64, ptr %t5646
  store i64 %r5888, ptr %t5889
  %r5890 = load i64, ptr %t5645
  store i64 %r5890, ptr %t5891
  %r5892 = load i64, ptr %t5889
  %r5893 = load i64, ptr %t5891
  %r5894 = call i64 @rt_wsub(i64 %r5892, i64 %r5893, i64 7)
  store i64 %r5894, ptr %t5895
  %r5896 = load i64, ptr %t5895
  %r5897 = load i64, ptr %t5866
  %r5898 = load i64, ptr %t5886
  %r5899 = load i64, ptr %t5895
  %r5900 = call i64 @memcpy(i64 %r5897, i64 %r5898, i64 %r5899)
  store i64 %r5900, ptr %t5901
  %r5902 = load i64, ptr %t5842
  store i64 %r5902, ptr %t5903
  %r5904 = load i64, ptr %t5903
  %r5905 = load i64, ptr %t5646
  store i64 %r5905, ptr %t5906
  %r5907 = load i64, ptr %t5645
  store i64 %r5907, ptr %t5908
  %r5909 = load i64, ptr %t5906
  %r5910 = load i64, ptr %t5908
  %r5911 = call i64 @rt_wsub(i64 %r5909, i64 %r5910, i64 7)
  store i64 %r5911, ptr %t5912
  %r5913 = load i64, ptr %t5912
  %r5914 = call i64 @rt_poke(i64 %r5904,i64 %r5913)
  store i64 %r5914, ptr %t5915
  store i64 0, ptr %t5832
  br label %L5835
L5835:
  %r5916 = load i64, ptr %t5820
  store i64 %r5916, ptr %t5917
  %r5918 = load i64, ptr %t5917
  ret i64 %r5918
}
define i64 @rt_vec_slice(i64 %a133,i64 %a134,i64 %a135) {
entry:
  %t5919 = alloca i64
  %t5920 = alloca i64
  %t5921 = alloca i64
  %t5923 = alloca i64
  %t5926 = alloca i64
  %t5929 = alloca i64
  %t5931 = alloca i64
  %t5933 = alloca i64
  %t5934 = alloca i64
  %t5939 = alloca i64
  %t5941 = alloca i64
  %t5947 = alloca i64
  %t5949 = alloca i64
  %t5954 = alloca i64
  %t5957 = alloca i64
  %t5963 = alloca i64
  %t5965 = alloca i64
  %t5970 = alloca i64
  %t5979 = alloca i64
  %t5981 = alloca i64
  %t5983 = alloca i64
  %t5974 = alloca i64
  %t5985 = alloca i64
  %t5988 = alloca i64
  %t5989 = alloca i64
  %t5993 = alloca i64
  %t5996 = alloca i64
  %t5998 = alloca i64
  %t6000 = alloca i64
  %t6002 = alloca i64
  %t6004 = alloca i64
  %t6007 = alloca i64
  %t6008 = alloca i64
  %t6012 = alloca i64
  %t6015 = alloca i64
  %t6018 = alloca i64
  %t6020 = alloca i64
  %t6022 = alloca i64
  %t6027 = alloca i64
  %t6035 = alloca i64
  %t6037 = alloca i64
  %t6041 = alloca i64
  %t6043 = alloca i64
  %t6044 = alloca i64
  %t6048 = alloca i64
  %t6053 = alloca i64
  %t6061 = alloca i64
  %t6056 = alloca i64
  %t6063 = alloca i64
  %t6065 = alloca i64
  %t6069 = alloca i64
  %t6070 = alloca i64
  %t6074 = alloca i64
  %t6078 = alloca i64
  %t6080 = alloca i64
  %t6082 = alloca i64
  %t6083 = alloca i64
  %t6088 = alloca i64
  %t6096 = alloca i64
  %t6091 = alloca i64
  %t6098 = alloca i64
  %t6101 = alloca i64
  %t6102 = alloca i64
  %t6106 = alloca i64
  %t6109 = alloca i64
  %t6112 = alloca i64
  %t6114 = alloca i64
  %t6117 = alloca i64
  %t6118 = alloca i64
  %t6122 = alloca i64
  %t6125 = alloca i64
  %t6127 = alloca i64
  %t6131 = alloca i64
  %t6134 = alloca i64
  %t6136 = alloca i64
  %t6138 = alloca i64
  %t6143 = alloca i64
  %t6145 = alloca i64
  %t6150 = alloca i64
  %t6154 = alloca i64
  %t6157 = alloca i64
  %t6160 = alloca i64
  %t6161 = alloca i64
  %t6165 = alloca i64
  %t6168 = alloca i64
  %t6170 = alloca i64
  %t6171 = alloca i64
  %t6175 = alloca i64
  %t6179 = alloca i64
  %t6182 = alloca i64
  %t6185 = alloca i64
  %t6187 = alloca i64
  %t6189 = alloca i64
  %t6191 = alloca i64
  %t6193 = alloca i64
  %t6197 = alloca i64
  %t6198 = alloca i64
  %t6202 = alloca i64
  %t6206 = alloca i64
  %t6209 = alloca i64
  %t6212 = alloca i64
  %t6214 = alloca i64
  %t6217 = alloca i64
  %t6220 = alloca i64
  %t6222 = alloca i64
  %t6226 = alloca i64
  %t6227 = alloca i64
  %t6231 = alloca i64
  %t6234 = alloca i64
  %t6235 = alloca i64
  %t6239 = alloca i64
  %t6030 = alloca i64
  %t6242 = alloca i64
  store i64 %a133, ptr %t5919
  store i64 %a134, ptr %t5920
  store i64 %a135, ptr %t5921
  %r5922 = load i64, ptr %t5919
  store i64 %r5922, ptr %t5923
  %r5924 = load i64, ptr %t5923
  %r5925 = call i64 @rt_vec_obj(i64 %r5924)
  store i64 %r5925, ptr %t5926
  %r5927 = load i64, ptr %t5926
  %r5928 = call i64 @rt_peek(i64 %r5927)
  store i64 %r5928, ptr %t5929
  %r5930 = load i64, ptr %t5929
  store i64 %r5930, ptr %t5931
  %r5932 = load i64, ptr %t5920
  store i64 %r5932, ptr %t5933
  store i64 0, ptr %t5934
  %r5935 = load i64, ptr %t5933
  %r5936 = load i64, ptr %t5934
  %r5937 = icmp slt i64 %r5935, %r5936
  %r5938 = zext i1 %r5937 to i64
  store i64 %r5938, ptr %t5939
  %r5940 = load i64, ptr %t5939
  store i64 %r5940, ptr %t5941
  %r5942 = load i64, ptr %t5941
  %r5943 = icmp ne i64 %r5942, 0
  br i1 %r5943, label %L5945, label %L5944
L5944:
  %r5946 = load i64, ptr %t5921
  store i64 %r5946, ptr %t5947
  %r5948 = load i64, ptr %t5920
  store i64 %r5948, ptr %t5949
  %r5950 = load i64, ptr %t5947
  %r5951 = load i64, ptr %t5949
  %r5952 = icmp slt i64 %r5950, %r5951
  %r5953 = zext i1 %r5952 to i64
  store i64 %r5953, ptr %t5954
  %r5955 = load i64, ptr %t5954
  store i64 %r5955, ptr %t5941
  br label %L5945
L5945:
  %r5956 = load i64, ptr %t5941
  store i64 %r5956, ptr %t5957
  %r5958 = load i64, ptr %t5957
  %r5959 = icmp ne i64 %r5958, 0
  br i1 %r5959, label %L5961, label %L5960
L5960:
  %r5962 = load i64, ptr %t5921
  store i64 %r5962, ptr %t5963
  %r5964 = load i64, ptr %t5931
  store i64 %r5964, ptr %t5965
  %r5966 = load i64, ptr %t5963
  %r5967 = load i64, ptr %t5965
  %r5968 = icmp sgt i64 %r5966, %r5967
  %r5969 = zext i1 %r5968 to i64
  store i64 %r5969, ptr %t5970
  %r5971 = load i64, ptr %t5970
  store i64 %r5971, ptr %t5957
  br label %L5961
L5961:
  %r5972 = load i64, ptr %t5957
  %r5973 = icmp ne i64 %r5972, 0
  store i64 zeroinitializer, ptr %t5974
  br i1 %r5973, label %L5975, label %L5977
L5975:
  %r5978 = call i64 @rt_m_prefix()
  store i64 %r5978, ptr %t5979
  %r5980 = call i64 @rt_m_slice()
  store i64 %r5980, ptr %t5981
  %r5982 = call i64 @rt_die()
  store i64 %r5982, ptr %t5983
  store i64 0, ptr %t5974
  br label %L5977
L5977:
  %r5984 = load i64, ptr %t5919
  store i64 %r5984, ptr %t5985
  %r5986 = load i64, ptr %t5985
  %r5987 = call i64 @rt_v_slot(i64 %r5986)
  store i64 %r5987, ptr %t5988
  store i64 24, ptr %t5989
  %r5990 = load i64, ptr %t5988
  %r5991 = load i64, ptr %t5989
  %r5992 = call i64 @rt_wadd(i64 %r5990, i64 %r5991, i64 7)
  store i64 %r5992, ptr %t5993
  %r5994 = load i64, ptr %t5993
  %r5995 = call i64 @rt_peek(i64 %r5994)
  store i64 %r5995, ptr %t5996
  %r5997 = load i64, ptr %t5996
  store i64 %r5997, ptr %t5998
  %r5999 = call i64 @rt_vec_new()
  store i64 %r5999, ptr %t6000
  %r6001 = load i64, ptr %t6000
  store i64 %r6001, ptr %t6002
  %r6003 = load i64, ptr %t6002
  store i64 %r6003, ptr %t6004
  %r6005 = load i64, ptr %t6004
  %r6006 = call i64 @rt_v_slot(i64 %r6005)
  store i64 %r6006, ptr %t6007
  store i64 24, ptr %t6008
  %r6009 = load i64, ptr %t6007
  %r6010 = load i64, ptr %t6008
  %r6011 = call i64 @rt_wadd(i64 %r6009, i64 %r6010, i64 7)
  store i64 %r6011, ptr %t6012
  %r6013 = load i64, ptr %t6012
  %r6014 = load i64, ptr %t5998
  store i64 %r6014, ptr %t6015
  %r6016 = load i64, ptr %t6015
  %r6017 = call i64 @rt_poke(i64 %r6013,i64 %r6016)
  store i64 %r6017, ptr %t6018
  %r6019 = load i64, ptr %t5921
  store i64 %r6019, ptr %t6020
  %r6021 = load i64, ptr %t5920
  store i64 %r6021, ptr %t6022
  %r6023 = load i64, ptr %t6020
  %r6024 = load i64, ptr %t6022
  %r6025 = icmp sgt i64 %r6023, %r6024
  %r6026 = zext i1 %r6025 to i64
  store i64 %r6026, ptr %t6027
  %r6028 = load i64, ptr %t6027
  %r6029 = icmp ne i64 %r6028, 0
  store i64 zeroinitializer, ptr %t6030
  br i1 %r6029, label %L6031, label %L6033
L6031:
  %r6034 = load i64, ptr %t5921
  store i64 %r6034, ptr %t6035
  %r6036 = load i64, ptr %t5920
  store i64 %r6036, ptr %t6037
  %r6038 = load i64, ptr %t6035
  %r6039 = load i64, ptr %t6037
  %r6040 = call i64 @rt_wsub(i64 %r6038, i64 %r6039, i64 7)
  store i64 %r6040, ptr %t6041
  %r6042 = call i64 @rt_max_word()
  store i64 %r6042, ptr %t6043
  store i64 8, ptr %t6044
  %r6045 = load i64, ptr %t6043
  %r6046 = load i64, ptr %t6044
  %r6047 = call i64 @rt_wquotient(i64 %r6045, i64 %r6046, i64 7)
  store i64 %r6047, ptr %t6048
  %r6049 = load i64, ptr %t6041
  %r6050 = load i64, ptr %t6048
  %r6051 = icmp sgt i64 %r6049, %r6050
  %r6052 = zext i1 %r6051 to i64
  store i64 %r6052, ptr %t6053
  %r6054 = load i64, ptr %t6053
  %r6055 = icmp ne i64 %r6054, 0
  store i64 zeroinitializer, ptr %t6056
  br i1 %r6055, label %L6057, label %L6059
L6057:
  %r6060 = call i64 @rt_sv_fail()
  store i64 %r6060, ptr %t6061
  store i64 0, ptr %t6056
  br label %L6059
L6059:
  %r6062 = load i64, ptr %t5921
  store i64 %r6062, ptr %t6063
  %r6064 = load i64, ptr %t5920
  store i64 %r6064, ptr %t6065
  %r6066 = load i64, ptr %t6063
  %r6067 = load i64, ptr %t6065
  %r6068 = call i64 @rt_wsub(i64 %r6066, i64 %r6067, i64 7)
  store i64 %r6068, ptr %t6069
  store i64 8, ptr %t6070
  %r6071 = load i64, ptr %t6069
  %r6072 = load i64, ptr %t6070
  %r6073 = call i64 @rt_wmul(i64 %r6071, i64 %r6072, i64 7)
  store i64 %r6073, ptr %t6074
  %r6075 = load i64, ptr %t6074
  %r6076 = load i64, ptr %t6074
  %r6077 = call i64 @malloc(i64 %r6076)
  store i64 %r6077, ptr %t6078
  %r6079 = load i64, ptr %t6078
  store i64 %r6079, ptr %t6080
  %r6081 = load i64, ptr %t6080
  store i64 %r6081, ptr %t6082
  store i64 0, ptr %t6083
  %r6084 = load i64, ptr %t6082
  %r6085 = load i64, ptr %t6083
  %r6086 = icmp eq i64 %r6084, %r6085
  %r6087 = zext i1 %r6086 to i64
  store i64 %r6087, ptr %t6088
  %r6089 = load i64, ptr %t6088
  %r6090 = icmp ne i64 %r6089, 0
  store i64 zeroinitializer, ptr %t6091
  br i1 %r6090, label %L6092, label %L6094
L6092:
  %r6095 = call i64 @rt_sv_fail()
  store i64 %r6095, ptr %t6096
  store i64 0, ptr %t6091
  br label %L6094
L6094:
  %r6097 = load i64, ptr %t6002
  store i64 %r6097, ptr %t6098
  %r6099 = load i64, ptr %t6098
  %r6100 = call i64 @rt_v_slot(i64 %r6099)
  store i64 %r6100, ptr %t6101
  store i64 16, ptr %t6102
  %r6103 = load i64, ptr %t6101
  %r6104 = load i64, ptr %t6102
  %r6105 = call i64 @rt_wadd(i64 %r6103, i64 %r6104, i64 7)
  store i64 %r6105, ptr %t6106
  %r6107 = load i64, ptr %t6106
  %r6108 = load i64, ptr %t6080
  store i64 %r6108, ptr %t6109
  %r6110 = load i64, ptr %t6109
  %r6111 = call i64 @rt_poke(i64 %r6107,i64 %r6110)
  store i64 %r6111, ptr %t6112
  %r6113 = load i64, ptr %t6002
  store i64 %r6113, ptr %t6114
  %r6115 = load i64, ptr %t6114
  %r6116 = call i64 @rt_v_slot(i64 %r6115)
  store i64 %r6116, ptr %t6117
  store i64 8, ptr %t6118
  %r6119 = load i64, ptr %t6117
  %r6120 = load i64, ptr %t6118
  %r6121 = call i64 @rt_wadd(i64 %r6119, i64 %r6120, i64 7)
  store i64 %r6121, ptr %t6122
  %r6123 = load i64, ptr %t6122
  %r6124 = load i64, ptr %t5921
  store i64 %r6124, ptr %t6125
  %r6126 = load i64, ptr %t5920
  store i64 %r6126, ptr %t6127
  %r6128 = load i64, ptr %t6125
  %r6129 = load i64, ptr %t6127
  %r6130 = call i64 @rt_wsub(i64 %r6128, i64 %r6129, i64 7)
  store i64 %r6130, ptr %t6131
  %r6132 = load i64, ptr %t6131
  %r6133 = call i64 @rt_poke(i64 %r6123,i64 %r6132)
  store i64 %r6133, ptr %t6134
  %r6135 = load i64, ptr %t5920
  store i64 %r6135, ptr %t6136
  %r6137 = load i64, ptr %t6136
  store i64 %r6137, ptr %t6138
  br label %L6139
L6139:
  %r6142 = load i64, ptr %t6138
  store i64 %r6142, ptr %t6143
  %r6144 = load i64, ptr %t5921
  store i64 %r6144, ptr %t6145
  %r6146 = load i64, ptr %t6143
  %r6147 = load i64, ptr %t6145
  %r6148 = icmp slt i64 %r6146, %r6147
  %r6149 = zext i1 %r6148 to i64
  store i64 %r6149, ptr %t6150
  %r6151 = load i64, ptr %t6150
  %r6152 = icmp ne i64 %r6151, 0
  br i1 %r6152, label %L6140, label %L6141
L6140:
  %r6153 = load i64, ptr %t5998
  store i64 %r6153, ptr %t6154
  %r6155 = load i64, ptr %t6154
  %r6156 = load i64, ptr %t5919
  store i64 %r6156, ptr %t6157
  %r6158 = load i64, ptr %t6157
  %r6159 = call i64 @rt_v_slot(i64 %r6158)
  store i64 %r6159, ptr %t6160
  store i64 16, ptr %t6161
  %r6162 = load i64, ptr %t6160
  %r6163 = load i64, ptr %t6161
  %r6164 = call i64 @rt_wadd(i64 %r6162, i64 %r6163, i64 7)
  store i64 %r6164, ptr %t6165
  %r6166 = load i64, ptr %t6165
  %r6167 = call i64 @rt_peek(i64 %r6166)
  store i64 %r6167, ptr %t6168
  %r6169 = load i64, ptr %t6138
  store i64 %r6169, ptr %t6170
  store i64 8, ptr %t6171
  %r6172 = load i64, ptr %t6170
  %r6173 = load i64, ptr %t6171
  %r6174 = call i64 @rt_wmul(i64 %r6172, i64 %r6173, i64 7)
  store i64 %r6174, ptr %t6175
  %r6176 = load i64, ptr %t6168
  %r6177 = load i64, ptr %t6175
  %r6178 = call i64 @rt_wadd(i64 %r6176, i64 %r6177, i64 7)
  store i64 %r6178, ptr %t6179
  %r6180 = load i64, ptr %t6179
  %r6181 = call i64 @rt_peek(i64 %r6180)
  store i64 %r6181, ptr %t6182
  %r6183 = load i64, ptr %t6182
  %r6184 = call i64 @rt_vec_copy_elem(i64 %r6155,i64 %r6183)
  store i64 %r6184, ptr %t6185
  %r6186 = load i64, ptr %t6185
  store i64 %r6186, ptr %t6187
  %r6188 = load i64, ptr %t6080
  store i64 %r6188, ptr %t6189
  %r6190 = load i64, ptr %t6138
  store i64 %r6190, ptr %t6191
  %r6192 = load i64, ptr %t5920
  store i64 %r6192, ptr %t6193
  %r6194 = load i64, ptr %t6191
  %r6195 = load i64, ptr %t6193
  %r6196 = call i64 @rt_wsub(i64 %r6194, i64 %r6195, i64 7)
  store i64 %r6196, ptr %t6197
  store i64 8, ptr %t6198
  %r6199 = load i64, ptr %t6197
  %r6200 = load i64, ptr %t6198
  %r6201 = call i64 @rt_wmul(i64 %r6199, i64 %r6200, i64 7)
  store i64 %r6201, ptr %t6202
  %r6203 = load i64, ptr %t6189
  %r6204 = load i64, ptr %t6202
  %r6205 = call i64 @rt_wadd(i64 %r6203, i64 %r6204, i64 7)
  store i64 %r6205, ptr %t6206
  %r6207 = load i64, ptr %t6206
  %r6208 = load i64, ptr %t6187
  store i64 %r6208, ptr %t6209
  %r6210 = load i64, ptr %t6209
  %r6211 = call i64 @rt_poke(i64 %r6207,i64 %r6210)
  store i64 %r6211, ptr %t6212
  %r6213 = load i64, ptr %t6002
  store i64 %r6213, ptr %t6214
  %r6215 = load i64, ptr %t6214
  %r6216 = call i64 @rt_v_slot(i64 %r6215)
  store i64 %r6216, ptr %t6217
  %r6218 = load i64, ptr %t6217
  %r6219 = load i64, ptr %t6138
  store i64 %r6219, ptr %t6220
  %r6221 = load i64, ptr %t5920
  store i64 %r6221, ptr %t6222
  %r6223 = load i64, ptr %t6220
  %r6224 = load i64, ptr %t6222
  %r6225 = call i64 @rt_wsub(i64 %r6223, i64 %r6224, i64 7)
  store i64 %r6225, ptr %t6226
  store i64 1, ptr %t6227
  %r6228 = load i64, ptr %t6226
  %r6229 = load i64, ptr %t6227
  %r6230 = call i64 @rt_wadd(i64 %r6228, i64 %r6229, i64 7)
  store i64 %r6230, ptr %t6231
  %r6232 = load i64, ptr %t6231
  %r6233 = call i64 @rt_poke(i64 %r6218,i64 %r6232)
  store i64 %r6233, ptr %t6234
  store i64 1, ptr %t6235
  %r6236 = load i64, ptr %t6138
  %r6237 = load i64, ptr %t6235
  %r6238 = call i64 @rt_wadd(i64 %r6236, i64 %r6237, i64 7)
  store i64 %r6238, ptr %t6239
  %r6240 = load i64, ptr %t6239
  store i64 %r6240, ptr %t6138
  br label %L6139
L6141:
  store i64 0, ptr %t6030
  br label %L6033
L6033:
  %r6241 = load i64, ptr %t6002
  store i64 %r6241, ptr %t6242
  %r6243 = load i64, ptr %t6242
  ret i64 %r6243
}
define i64 @rt_vec_copy(i64 %a136) {
entry:
  %t6244 = alloca i64
  %t6246 = alloca i64
  %t6248 = alloca i64
  %t6251 = alloca i64
  %t6254 = alloca i64
  %t6257 = alloca i64
  %t6260 = alloca i64
  store i64 %a136, ptr %t6244
  %r6245 = load i64, ptr %t6244
  store i64 %r6245, ptr %t6246
  %r6247 = load i64, ptr %t6246
  store i64 0, ptr %t6248
  %r6249 = load i64, ptr %t6248
  %r6250 = load i64, ptr %t6244
  store i64 %r6250, ptr %t6251
  %r6252 = load i64, ptr %t6251
  %r6253 = call i64 @rt_vec_obj(i64 %r6252)
  store i64 %r6253, ptr %t6254
  %r6255 = load i64, ptr %t6254
  %r6256 = call i64 @rt_peek(i64 %r6255)
  store i64 %r6256, ptr %t6257
  %r6258 = load i64, ptr %t6257
  %r6259 = call i64 @rt_vec_slice(i64 %r6247,i64 %r6249,i64 %r6258)
  store i64 %r6259, ptr %t6260
  %r6261 = load i64, ptr %t6260
  ret i64 %r6261
}
define i64 @rt_box_mem(i64 %a137,i64 %a138) {
entry:
  %t6262 = alloca i64
  %t6263 = alloca i64
  %t6265 = alloca i64
  %t6269 = alloca i64
  %t6271 = alloca i64
  %t6273 = alloca i64
  %t6274 = alloca i64
  %t6279 = alloca i64
  %t6287 = alloca i64
  %t6282 = alloca i64
  %t6288 = alloca i64
  %t6290 = alloca i64
  %t6293 = alloca i64
  %t6294 = alloca i64
  %t6298 = alloca i64
  %t6301 = alloca i64
  %t6303 = alloca i64
  %t6306 = alloca i64
  %t6309 = alloca i64
  %t6315 = alloca i64
  %t6317 = alloca i64
  store i64 %a137, ptr %t6262
  store i64 %a138, ptr %t6263
  %r6264 = load i64, ptr %t6263
  store i64 %r6264, ptr %t6265
  %r6266 = load i64, ptr %t6265
  %r6267 = load i64, ptr %t6265
  %r6268 = call i64 @malloc(i64 %r6267)
  store i64 %r6268, ptr %t6269
  %r6270 = load i64, ptr %t6269
  store i64 %r6270, ptr %t6271
  %r6272 = load i64, ptr %t6271
  store i64 %r6272, ptr %t6273
  store i64 0, ptr %t6274
  %r6275 = load i64, ptr %t6273
  %r6276 = load i64, ptr %t6274
  %r6277 = icmp eq i64 %r6275, %r6276
  %r6278 = zext i1 %r6277 to i64
  store i64 %r6278, ptr %t6279
  %r6280 = load i64, ptr %t6279
  %r6281 = icmp ne i64 %r6280, 0
  store i64 zeroinitializer, ptr %t6282
  br i1 %r6281, label %L6283, label %L6285
L6283:
  %r6286 = call i64 @rt_sv_fail()
  store i64 %r6286, ptr %t6287
  store i64 0, ptr %t6282
  br label %L6285
L6285:
  store i64 10, ptr %t6288
  %r6289 = load i64, ptr %t6288
  store i64 10, ptr %t6290
  %r6291 = load i64, ptr %t6290
  %r6292 = call i64 @rt_st(i64 %r6291)
  store i64 %r6292, ptr %t6293
  store i64 1, ptr %t6294
  %r6295 = load i64, ptr %t6293
  %r6296 = load i64, ptr %t6294
  %r6297 = call i64 @rt_wadd(i64 %r6295, i64 %r6296, i64 7)
  store i64 %r6297, ptr %t6298
  %r6299 = load i64, ptr %t6298
  %r6300 = call i64 @rt_set_st(i64 %r6289,i64 %r6299)
  store i64 %r6300, ptr %t6301
  %r6302 = load i64, ptr %t6271
  store i64 %r6302, ptr %t6303
  %r6304 = load i64, ptr %t6303
  %r6305 = load i64, ptr %t6262
  store i64 %r6305, ptr %t6306
  %r6307 = load i64, ptr %t6306
  %r6308 = load i64, ptr %t6263
  store i64 %r6308, ptr %t6309
  %r6310 = load i64, ptr %t6309
  %r6311 = load i64, ptr %t6303
  %r6312 = load i64, ptr %t6306
  %r6313 = load i64, ptr %t6309
  %r6314 = call i64 @memcpy(i64 %r6311, i64 %r6312, i64 %r6313)
  store i64 %r6314, ptr %t6315
  %r6316 = load i64, ptr %t6271
  store i64 %r6316, ptr %t6317
  %r6318 = load i64, ptr %t6317
  ret i64 %r6318
}
define i64 @rt_box_free(i64 %a139) {
entry:
  %t6319 = alloca i64
  %t6321 = alloca i64
  %t6324 = alloca i64
  %t6326 = alloca i64
  %t6329 = alloca i64
  %t6330 = alloca i64
  %t6334 = alloca i64
  %t6337 = alloca i64
  %t6338 = alloca i64
  store i64 %a139, ptr %t6319
  %r6320 = load i64, ptr %t6319
  store i64 %r6320, ptr %t6321
  %r6322 = load i64, ptr %t6321
  %r6323 = load i64, ptr %t6321
  call void @free(i64 %r6323)
  store i64 10, ptr %t6324
  %r6325 = load i64, ptr %t6324
  store i64 10, ptr %t6326
  %r6327 = load i64, ptr %t6326
  %r6328 = call i64 @rt_st(i64 %r6327)
  store i64 %r6328, ptr %t6329
  store i64 1, ptr %t6330
  %r6331 = load i64, ptr %t6329
  %r6332 = load i64, ptr %t6330
  %r6333 = call i64 @rt_wsub(i64 %r6331, i64 %r6332, i64 7)
  store i64 %r6333, ptr %t6334
  %r6335 = load i64, ptr %t6334
  %r6336 = call i64 @rt_set_st(i64 %r6325,i64 %r6335)
  store i64 %r6336, ptr %t6337
  store i64 0, ptr %t6338
  %r6339 = load i64, ptr %t6338
  ret i64 %r6339
}
define i64 @rt_fn_copy(i64 %a140) {
entry:
  %t6340 = alloca i64
  %t6342 = alloca i64
  %t6343 = alloca i64
  %t6348 = alloca i64
  %t6350 = alloca i64
  %t6356 = alloca i64
  %t6357 = alloca i64
  %t6362 = alloca i64
  %t6371 = alloca i64
  %t6366 = alloca i64
  %t6375 = alloca i64
  %t6376 = alloca i64
  %t6380 = alloca i64
  %t6383 = alloca i64
  %t6384 = alloca i64
  %t6388 = alloca i64
  %t6391 = alloca i64
  %t6392 = alloca i64
  %t6396 = alloca i64
  %t6399 = alloca i64
  %t6401 = alloca i64
  store i64 %a140, ptr %t6340
  %r6341 = load i64, ptr %t6340
  store i64 %r6341, ptr %t6342
  store i64 0, ptr %t6343
  %r6344 = load i64, ptr %t6342
  %r6345 = load i64, ptr %t6343
  %r6346 = icmp eq i64 %r6344, %r6345
  %r6347 = zext i1 %r6346 to i64
  store i64 %r6347, ptr %t6348
  %r6349 = load i64, ptr %t6348
  store i64 %r6349, ptr %t6350
  %r6351 = load i64, ptr %t6350
  %r6352 = icmp ne i64 %r6351, 0
  br i1 %r6352, label %L6354, label %L6353
L6353:
  %r6355 = load i64, ptr %t6340
  store i64 %r6355, ptr %t6356
  store i64 -1, ptr %t6357
  %r6358 = load i64, ptr %t6356
  %r6359 = load i64, ptr %t6357
  %r6360 = icmp eq i64 %r6358, %r6359
  %r6361 = zext i1 %r6360 to i64
  store i64 %r6361, ptr %t6362
  %r6363 = load i64, ptr %t6362
  store i64 %r6363, ptr %t6350
  br label %L6354
L6354:
  %r6364 = load i64, ptr %t6350
  %r6365 = icmp ne i64 %r6364, 0
  store i64 zeroinitializer, ptr %t6366
  br i1 %r6365, label %L6367, label %L6369
L6367:
  %r6370 = load i64, ptr %t6340
  store i64 %r6370, ptr %t6371
  %r6372 = load i64, ptr %t6371
  ret i64 %r6372
L6373:
  store i64 0, ptr %t6366
  br label %L6369
L6369:
  %r6374 = load i64, ptr %t6340
  store i64 %r6374, ptr %t6375
  store i64 8, ptr %t6376
  %r6377 = load i64, ptr %t6375
  %r6378 = load i64, ptr %t6376
  %r6379 = call i64 @rt_wadd(i64 %r6377, i64 %r6378, i64 7)
  store i64 %r6379, ptr %t6380
  %r6381 = load i64, ptr %t6380
  %r6382 = load i64, ptr %t6340
  store i64 %r6382, ptr %t6383
  store i64 8, ptr %t6384
  %r6385 = load i64, ptr %t6383
  %r6386 = load i64, ptr %t6384
  %r6387 = call i64 @rt_wadd(i64 %r6385, i64 %r6386, i64 7)
  store i64 %r6387, ptr %t6388
  %r6389 = load i64, ptr %t6388
  %r6390 = call i64 @rt_peek(i64 %r6389)
  store i64 %r6390, ptr %t6391
  store i64 1, ptr %t6392
  %r6393 = load i64, ptr %t6391
  %r6394 = load i64, ptr %t6392
  %r6395 = call i64 @rt_wadd(i64 %r6393, i64 %r6394, i64 7)
  store i64 %r6395, ptr %t6396
  %r6397 = load i64, ptr %t6396
  %r6398 = call i64 @rt_poke(i64 %r6381,i64 %r6397)
  store i64 %r6398, ptr %t6399
  %r6400 = load i64, ptr %t6340
  store i64 %r6400, ptr %t6401
  %r6402 = load i64, ptr %t6401
  ret i64 %r6402
}
define i64 @rt_fn_free(i64 %a141) {
entry:
  %t6403 = alloca i64
  %t6405 = alloca i64
  %t6406 = alloca i64
  %t6411 = alloca i64
  %t6413 = alloca i64
  %t6419 = alloca i64
  %t6420 = alloca i64
  %t6425 = alloca i64
  %t6433 = alloca i64
  %t6429 = alloca i64
  %t6437 = alloca i64
  %t6438 = alloca i64
  %t6442 = alloca i64
  %t6445 = alloca i64
  %t6446 = alloca i64
  %t6450 = alloca i64
  %t6452 = alloca i64
  %t6454 = alloca i64
  %t6455 = alloca i64
  %t6460 = alloca i64
  %t6468 = alloca i64
  %t6469 = alloca i64
  %t6473 = alloca i64
  %t6476 = alloca i64
  %t6479 = alloca i64
  %t6480 = alloca i64
  %t6463 = alloca i64
  %t6484 = alloca i64
  %t6485 = alloca i64
  %t6489 = alloca i64
  %t6492 = alloca i64
  %t6494 = alloca i64
  %t6496 = alloca i64
  %t6497 = alloca i64
  %t6502 = alloca i64
  %t6510 = alloca i64
  %t6513 = alloca i64
  %t6515 = alloca i64
  %t6505 = alloca i64
  %t6521 = alloca i64
  %t6524 = alloca i64
  store i64 %a141, ptr %t6403
  %r6404 = load i64, ptr %t6403
  store i64 %r6404, ptr %t6405
  store i64 0, ptr %t6406
  %r6407 = load i64, ptr %t6405
  %r6408 = load i64, ptr %t6406
  %r6409 = icmp eq i64 %r6407, %r6408
  %r6410 = zext i1 %r6409 to i64
  store i64 %r6410, ptr %t6411
  %r6412 = load i64, ptr %t6411
  store i64 %r6412, ptr %t6413
  %r6414 = load i64, ptr %t6413
  %r6415 = icmp ne i64 %r6414, 0
  br i1 %r6415, label %L6417, label %L6416
L6416:
  %r6418 = load i64, ptr %t6403
  store i64 %r6418, ptr %t6419
  store i64 -1, ptr %t6420
  %r6421 = load i64, ptr %t6419
  %r6422 = load i64, ptr %t6420
  %r6423 = icmp eq i64 %r6421, %r6422
  %r6424 = zext i1 %r6423 to i64
  store i64 %r6424, ptr %t6425
  %r6426 = load i64, ptr %t6425
  store i64 %r6426, ptr %t6413
  br label %L6417
L6417:
  %r6427 = load i64, ptr %t6413
  %r6428 = icmp ne i64 %r6427, 0
  store i64 zeroinitializer, ptr %t6429
  br i1 %r6428, label %L6430, label %L6432
L6430:
  store i64 0, ptr %t6433
  %r6434 = load i64, ptr %t6433
  ret i64 %r6434
L6435:
  store i64 0, ptr %t6429
  br label %L6432
L6432:
  %r6436 = load i64, ptr %t6403
  store i64 %r6436, ptr %t6437
  store i64 8, ptr %t6438
  %r6439 = load i64, ptr %t6437
  %r6440 = load i64, ptr %t6438
  %r6441 = call i64 @rt_wadd(i64 %r6439, i64 %r6440, i64 7)
  store i64 %r6441, ptr %t6442
  %r6443 = load i64, ptr %t6442
  %r6444 = call i64 @rt_peek(i64 %r6443)
  store i64 %r6444, ptr %t6445
  store i64 1, ptr %t6446
  %r6447 = load i64, ptr %t6445
  %r6448 = load i64, ptr %t6446
  %r6449 = call i64 @rt_wsub(i64 %r6447, i64 %r6448, i64 7)
  store i64 %r6449, ptr %t6450
  %r6451 = load i64, ptr %t6450
  store i64 %r6451, ptr %t6452
  %r6453 = load i64, ptr %t6452
  store i64 %r6453, ptr %t6454
  store i64 0, ptr %t6455
  %r6456 = load i64, ptr %t6454
  %r6457 = load i64, ptr %t6455
  %r6458 = icmp sgt i64 %r6456, %r6457
  %r6459 = zext i1 %r6458 to i64
  store i64 %r6459, ptr %t6460
  %r6461 = load i64, ptr %t6460
  %r6462 = icmp ne i64 %r6461, 0
  store i64 zeroinitializer, ptr %t6463
  br i1 %r6462, label %L6464, label %L6466
L6464:
  %r6467 = load i64, ptr %t6403
  store i64 %r6467, ptr %t6468
  store i64 8, ptr %t6469
  %r6470 = load i64, ptr %t6468
  %r6471 = load i64, ptr %t6469
  %r6472 = call i64 @rt_wadd(i64 %r6470, i64 %r6471, i64 7)
  store i64 %r6472, ptr %t6473
  %r6474 = load i64, ptr %t6473
  %r6475 = load i64, ptr %t6452
  store i64 %r6475, ptr %t6476
  %r6477 = load i64, ptr %t6476
  %r6478 = call i64 @rt_poke(i64 %r6474,i64 %r6477)
  store i64 %r6478, ptr %t6479
  store i64 0, ptr %t6480
  %r6481 = load i64, ptr %t6480
  ret i64 %r6481
L6482:
  store i64 0, ptr %t6463
  br label %L6466
L6466:
  %r6483 = load i64, ptr %t6403
  store i64 %r6483, ptr %t6484
  store i64 16, ptr %t6485
  %r6486 = load i64, ptr %t6484
  %r6487 = load i64, ptr %t6485
  %r6488 = call i64 @rt_wadd(i64 %r6486, i64 %r6487, i64 7)
  store i64 %r6488, ptr %t6489
  %r6490 = load i64, ptr %t6489
  %r6491 = call i64 @rt_peek(i64 %r6490)
  store i64 %r6491, ptr %t6492
  %r6493 = load i64, ptr %t6492
  store i64 %r6493, ptr %t6494
  %r6495 = load i64, ptr %t6494
  store i64 %r6495, ptr %t6496
  store i64 0, ptr %t6497
  %r6498 = load i64, ptr %t6496
  %r6499 = load i64, ptr %t6497
  %r6500 = icmp ne i64 %r6498, %r6499
  %r6501 = zext i1 %r6500 to i64
  store i64 %r6501, ptr %t6502
  %r6503 = load i64, ptr %t6502
  %r6504 = icmp ne i64 %r6503, 0
  store i64 zeroinitializer, ptr %t6505
  br i1 %r6504, label %L6506, label %L6508
L6506:
  %r6509 = load i64, ptr %t6494
  store i64 %r6509, ptr %t6510
  %r6511 = load i64, ptr %t6510
  %r6512 = load i64, ptr %t6403
  store i64 %r6512, ptr %t6513
  %r6514 = load i64, ptr %t6513
  store i64 0, ptr %t6515
  %r6516 = load i64, ptr %t6515
  %r6517 = load i64, ptr %t6510
  %r6518 = load i64, ptr %t6513
  %r6519 = load i64, ptr %t6515
  call void @tr_call2v(i64 %r6517, i64 %r6518, i64 %r6519)
  store i64 0, ptr %t6505
  br label %L6508
L6508:
  %r6520 = load i64, ptr %t6403
  store i64 %r6520, ptr %t6521
  %r6522 = load i64, ptr %t6521
  %r6523 = call i64 @rt_box_free(i64 %r6522)
  store i64 %r6523, ptr %t6524
  %r6525 = load i64, ptr %t6524
  ret i64 %r6525
}
define i64 @rt_set_hooks(i64 %a142,i64 %a143) {
entry:
  %t6526 = alloca i64
  %t6527 = alloca i64
  %t6528 = alloca i64
  %t6531 = alloca i64
  %t6534 = alloca i64
  %t6535 = alloca i64
  %t6538 = alloca i64
  %t6541 = alloca i64
  store i64 %a142, ptr %t6526
  store i64 %a143, ptr %t6527
  store i64 11, ptr %t6528
  %r6529 = load i64, ptr %t6528
  %r6530 = load i64, ptr %t6526
  store i64 %r6530, ptr %t6531
  %r6532 = load i64, ptr %t6531
  %r6533 = call i64 @rt_set_st(i64 %r6529,i64 %r6532)
  store i64 %r6533, ptr %t6534
  store i64 12, ptr %t6535
  %r6536 = load i64, ptr %t6535
  %r6537 = load i64, ptr %t6527
  store i64 %r6537, ptr %t6538
  %r6539 = load i64, ptr %t6538
  %r6540 = call i64 @rt_set_st(i64 %r6536,i64 %r6539)
  store i64 %r6540, ptr %t6541
  ret i64 0
}
define i64 @rt_runtime_init() {
entry:
  %t6543 = alloca i64
  %t6545 = alloca i64
  %t6547 = alloca i64
  %t6548 = alloca i64
  %t6553 = alloca i64
  %t6560 = alloca i64
  %t6562 = alloca i64
  %t6565 = alloca i64
  %t6566 = alloca i64
  %t6568 = alloca i64
  %t6571 = alloca i64
  %t6556 = alloca i64
  %r6542 = call i64 @tr_stats_wanted()
  store i64 %r6542, ptr %t6543
  %r6544 = load i64, ptr %t6543
  store i64 %r6544, ptr %t6545
  %r6546 = load i64, ptr %t6545
  store i64 %r6546, ptr %t6547
  store i64 0, ptr %t6548
  %r6549 = load i64, ptr %t6547
  %r6550 = load i64, ptr %t6548
  %r6551 = icmp ne i64 %r6549, %r6550
  %r6552 = zext i1 %r6551 to i64
  store i64 %r6552, ptr %t6553
  %r6554 = load i64, ptr %t6553
  %r6555 = icmp ne i64 %r6554, 0
  store i64 zeroinitializer, ptr %t6556
  br i1 %r6555, label %L6557, label %L6559
L6557:
  store i64 13, ptr %t6560
  %r6561 = load i64, ptr %t6560
  store i64 1, ptr %t6562
  %r6563 = load i64, ptr %t6562
  %r6564 = call i64 @rt_set_st(i64 %r6561,i64 %r6563)
  store i64 %r6564, ptr %t6565
  store i64 3, ptr %t6566
  %r6567 = load i64, ptr %t6566
  store i64 1, ptr %t6568
  %r6569 = load i64, ptr %t6568
  %r6570 = call i64 @rt_set_shared(i64 %r6567,i64 %r6569)
  store i64 %r6570, ptr %t6571
  call void @tr_at_exit()
  store i64 0, ptr %t6556
  br label %L6559
L6559:
  %r6572 = load i64, ptr %t6556
  ret i64 %r6572
}
define i64 @rt_set_stats(i64 %a144) {
entry:
  %t6573 = alloca i64
  %t6574 = alloca i64
  %t6577 = alloca i64
  %t6580 = alloca i64
  store i64 %a144, ptr %t6573
  store i64 13, ptr %t6574
  %r6575 = load i64, ptr %t6574
  %r6576 = load i64, ptr %t6573
  store i64 %r6576, ptr %t6577
  %r6578 = load i64, ptr %t6577
  %r6579 = call i64 @rt_set_st(i64 %r6575,i64 %r6578)
  store i64 %r6579, ptr %t6580
  ret i64 0
}
define i64 @rt_runtime_finish() {
entry:
  %t6581 = alloca i64
  %t6584 = alloca i64
  %t6585 = alloca i64
  %t6590 = alloca i64
  %t6593 = alloca i64
  %t6599 = alloca i64
  %t6600 = alloca i64
  %t6603 = alloca i64
  %t6606 = alloca i64
  %t6608 = alloca i64
  %t6609 = alloca i64
  %t6612 = alloca i64
  %t6615 = alloca i64
  %t6617 = alloca i64
  %t6618 = alloca i64
  %t6621 = alloca i64
  %t6624 = alloca i64
  %t6626 = alloca i64
  %t6627 = alloca i64
  %t6630 = alloca i64
  %t6633 = alloca i64
  %t6635 = alloca i64
  %t6636 = alloca i64
  %t6639 = alloca i64
  %t6642 = alloca i64
  %t6643 = alloca i64
  %t6646 = alloca i64
  store i64 13, ptr %t6581
  %r6582 = load i64, ptr %t6581
  %r6583 = call i64 @rt_st(i64 %r6582)
  store i64 %r6583, ptr %t6584
  store i64 0, ptr %t6585
  %r6586 = load i64, ptr %t6584
  %r6587 = load i64, ptr %t6585
  %r6588 = icmp eq i64 %r6586, %r6587
  %r6589 = zext i1 %r6588 to i64
  store i64 %r6589, ptr %t6590
  %r6591 = load i64, ptr %t6590
  %r6592 = icmp ne i64 %r6591, 0
  store i64 zeroinitializer, ptr %t6593
  br i1 %r6592, label %L6594, label %L6596
L6594:
  ret i64 0
L6597:
  store i64 0, ptr %t6593
  br label %L6596
L6596:
  %r6598 = call i64 @rt_m_stats_a()
  store i64 %r6598, ptr %t6599
  store i64 4, ptr %t6600
  %r6601 = load i64, ptr %t6600
  %r6602 = call i64 @rt_st(i64 %r6601)
  store i64 %r6602, ptr %t6603
  %r6604 = load i64, ptr %t6603
  %r6605 = call i64 @rt_err_int(i64 %r6604)
  store i64 %r6605, ptr %t6606
  %r6607 = call i64 @rt_m_stats_b()
  store i64 %r6607, ptr %t6608
  store i64 9, ptr %t6609
  %r6610 = load i64, ptr %t6609
  %r6611 = call i64 @rt_st(i64 %r6610)
  store i64 %r6611, ptr %t6612
  %r6613 = load i64, ptr %t6612
  %r6614 = call i64 @rt_err_int(i64 %r6613)
  store i64 %r6614, ptr %t6615
  %r6616 = call i64 @rt_m_stats_c()
  store i64 %r6616, ptr %t6617
  store i64 10, ptr %t6618
  %r6619 = load i64, ptr %t6618
  %r6620 = call i64 @rt_st(i64 %r6619)
  store i64 %r6620, ptr %t6621
  %r6622 = load i64, ptr %t6621
  %r6623 = call i64 @rt_err_int(i64 %r6622)
  store i64 %r6623, ptr %t6624
  %r6625 = call i64 @rt_m_stats_d()
  store i64 %r6625, ptr %t6626
  store i64 1, ptr %t6627
  %r6628 = load i64, ptr %t6627
  %r6629 = call i64 @rt_st(i64 %r6628)
  store i64 %r6629, ptr %t6630
  %r6631 = load i64, ptr %t6630
  %r6632 = call i64 @rt_err_int(i64 %r6631)
  store i64 %r6632, ptr %t6633
  %r6634 = call i64 @rt_m_stats_b()
  store i64 %r6634, ptr %t6635
  store i64 6, ptr %t6636
  %r6637 = load i64, ptr %t6636
  %r6638 = call i64 @rt_st(i64 %r6637)
  store i64 %r6638, ptr %t6639
  %r6640 = load i64, ptr %t6639
  %r6641 = call i64 @rt_err_int(i64 %r6640)
  store i64 %r6641, ptr %t6642
  store i64 10, ptr %t6643
  %r6644 = load i64, ptr %t6643
  %r6645 = call i64 @rt_err(i64 %r6644)
  store i64 %r6645, ptr %t6646
  ret i64 0
}
define i64 @rt_m_task_args() {
entry:
  %t6647 = alloca i64
  %t6650 = alloca i64
  %t6651 = alloca i64
  %t6654 = alloca i64
  %t6655 = alloca i64
  %t6658 = alloca i64
  %t6659 = alloca i64
  %t6662 = alloca i64
  %t6663 = alloca i64
  %t6666 = alloca i64
  %t6667 = alloca i64
  %t6670 = alloca i64
  %t6671 = alloca i64
  %t6674 = alloca i64
  %t6675 = alloca i64
  %t6678 = alloca i64
  %t6679 = alloca i64
  %t6682 = alloca i64
  %t6683 = alloca i64
  %t6686 = alloca i64
  %t6687 = alloca i64
  %t6690 = alloca i64
  %t6691 = alloca i64
  %t6694 = alloca i64
  %t6695 = alloca i64
  %t6698 = alloca i64
  %t6699 = alloca i64
  %t6702 = alloca i64
  %t6703 = alloca i64
  %t6706 = alloca i64
  %t6707 = alloca i64
  %t6710 = alloca i64
  %t6711 = alloca i64
  %t6714 = alloca i64
  %t6715 = alloca i64
  %t6718 = alloca i64
  %t6719 = alloca i64
  %t6722 = alloca i64
  %t6723 = alloca i64
  %t6726 = alloca i64
  %t6727 = alloca i64
  %t6730 = alloca i64
  %t6731 = alloca i64
  %t6734 = alloca i64
  %t6735 = alloca i64
  %t6738 = alloca i64
  %t6739 = alloca i64
  %t6742 = alloca i64
  %t6743 = alloca i64
  %t6746 = alloca i64
  %t6747 = alloca i64
  %t6750 = alloca i64
  %t6751 = alloca i64
  %t6754 = alloca i64
  store i64 105, ptr %t6647
  %r6648 = load i64, ptr %t6647
  %r6649 = call i64 @rt_err(i64 %r6648)
  store i64 %r6649, ptr %t6650
  store i64 110, ptr %t6651
  %r6652 = load i64, ptr %t6651
  %r6653 = call i64 @rt_err(i64 %r6652)
  store i64 %r6653, ptr %t6654
  store i64 118, ptr %t6655
  %r6656 = load i64, ptr %t6655
  %r6657 = call i64 @rt_err(i64 %r6656)
  store i64 %r6657, ptr %t6658
  store i64 97, ptr %t6659
  %r6660 = load i64, ptr %t6659
  %r6661 = call i64 @rt_err(i64 %r6660)
  store i64 %r6661, ptr %t6662
  store i64 108, ptr %t6663
  %r6664 = load i64, ptr %t6663
  %r6665 = call i64 @rt_err(i64 %r6664)
  store i64 %r6665, ptr %t6666
  store i64 105, ptr %t6667
  %r6668 = load i64, ptr %t6667
  %r6669 = call i64 @rt_err(i64 %r6668)
  store i64 %r6669, ptr %t6670
  store i64 100, ptr %t6671
  %r6672 = load i64, ptr %t6671
  %r6673 = call i64 @rt_err(i64 %r6672)
  store i64 %r6673, ptr %t6674
  store i64 32, ptr %t6675
  %r6676 = load i64, ptr %t6675
  %r6677 = call i64 @rt_err(i64 %r6676)
  store i64 %r6677, ptr %t6678
  store i64 116, ptr %t6679
  %r6680 = load i64, ptr %t6679
  %r6681 = call i64 @rt_err(i64 %r6680)
  store i64 %r6681, ptr %t6682
  store i64 97, ptr %t6683
  %r6684 = load i64, ptr %t6683
  %r6685 = call i64 @rt_err(i64 %r6684)
  store i64 %r6685, ptr %t6686
  store i64 115, ptr %t6687
  %r6688 = load i64, ptr %t6687
  %r6689 = call i64 @rt_err(i64 %r6688)
  store i64 %r6689, ptr %t6690
  store i64 107, ptr %t6691
  %r6692 = load i64, ptr %t6691
  %r6693 = call i64 @rt_err(i64 %r6692)
  store i64 %r6693, ptr %t6694
  store i64 32, ptr %t6695
  %r6696 = load i64, ptr %t6695
  %r6697 = call i64 @rt_err(i64 %r6696)
  store i64 %r6697, ptr %t6698
  store i64 97, ptr %t6699
  %r6700 = load i64, ptr %t6699
  %r6701 = call i64 @rt_err(i64 %r6700)
  store i64 %r6701, ptr %t6702
  store i64 114, ptr %t6703
  %r6704 = load i64, ptr %t6703
  %r6705 = call i64 @rt_err(i64 %r6704)
  store i64 %r6705, ptr %t6706
  store i64 103, ptr %t6707
  %r6708 = load i64, ptr %t6707
  %r6709 = call i64 @rt_err(i64 %r6708)
  store i64 %r6709, ptr %t6710
  store i64 117, ptr %t6711
  %r6712 = load i64, ptr %t6711
  %r6713 = call i64 @rt_err(i64 %r6712)
  store i64 %r6713, ptr %t6714
  store i64 109, ptr %t6715
  %r6716 = load i64, ptr %t6715
  %r6717 = call i64 @rt_err(i64 %r6716)
  store i64 %r6717, ptr %t6718
  store i64 101, ptr %t6719
  %r6720 = load i64, ptr %t6719
  %r6721 = call i64 @rt_err(i64 %r6720)
  store i64 %r6721, ptr %t6722
  store i64 110, ptr %t6723
  %r6724 = load i64, ptr %t6723
  %r6725 = call i64 @rt_err(i64 %r6724)
  store i64 %r6725, ptr %t6726
  store i64 116, ptr %t6727
  %r6728 = load i64, ptr %t6727
  %r6729 = call i64 @rt_err(i64 %r6728)
  store i64 %r6729, ptr %t6730
  store i64 32, ptr %t6731
  %r6732 = load i64, ptr %t6731
  %r6733 = call i64 @rt_err(i64 %r6732)
  store i64 %r6733, ptr %t6734
  store i64 97, ptr %t6735
  %r6736 = load i64, ptr %t6735
  %r6737 = call i64 @rt_err(i64 %r6736)
  store i64 %r6737, ptr %t6738
  store i64 114, ptr %t6739
  %r6740 = load i64, ptr %t6739
  %r6741 = call i64 @rt_err(i64 %r6740)
  store i64 %r6741, ptr %t6742
  store i64 114, ptr %t6743
  %r6744 = load i64, ptr %t6743
  %r6745 = call i64 @rt_err(i64 %r6744)
  store i64 %r6745, ptr %t6746
  store i64 97, ptr %t6747
  %r6748 = load i64, ptr %t6747
  %r6749 = call i64 @rt_err(i64 %r6748)
  store i64 %r6749, ptr %t6750
  store i64 121, ptr %t6751
  %r6752 = load i64, ptr %t6751
  %r6753 = call i64 @rt_err(i64 %r6752)
  store i64 %r6753, ptr %t6754
  ret i64 0
}
define i64 @rt_m_task_alloc() {
entry:
  %t6755 = alloca i64
  %t6758 = alloca i64
  %t6759 = alloca i64
  %t6762 = alloca i64
  %t6763 = alloca i64
  %t6766 = alloca i64
  %t6767 = alloca i64
  %t6770 = alloca i64
  %t6771 = alloca i64
  %t6774 = alloca i64
  %t6775 = alloca i64
  %t6778 = alloca i64
  %t6779 = alloca i64
  %t6782 = alloca i64
  %t6783 = alloca i64
  %t6786 = alloca i64
  %t6787 = alloca i64
  %t6790 = alloca i64
  %t6791 = alloca i64
  %t6794 = alloca i64
  %t6795 = alloca i64
  %t6798 = alloca i64
  %t6799 = alloca i64
  %t6802 = alloca i64
  %t6803 = alloca i64
  %t6806 = alloca i64
  %t6807 = alloca i64
  %t6810 = alloca i64
  %t6811 = alloca i64
  %t6814 = alloca i64
  %t6815 = alloca i64
  %t6818 = alloca i64
  %t6819 = alloca i64
  %t6822 = alloca i64
  %t6823 = alloca i64
  %t6826 = alloca i64
  %t6827 = alloca i64
  %t6830 = alloca i64
  %t6831 = alloca i64
  %t6834 = alloca i64
  %t6835 = alloca i64
  %t6838 = alloca i64
  %t6839 = alloca i64
  %t6842 = alloca i64
  store i64 116, ptr %t6755
  %r6756 = load i64, ptr %t6755
  %r6757 = call i64 @rt_err(i64 %r6756)
  store i64 %r6757, ptr %t6758
  store i64 97, ptr %t6759
  %r6760 = load i64, ptr %t6759
  %r6761 = call i64 @rt_err(i64 %r6760)
  store i64 %r6761, ptr %t6762
  store i64 115, ptr %t6763
  %r6764 = load i64, ptr %t6763
  %r6765 = call i64 @rt_err(i64 %r6764)
  store i64 %r6765, ptr %t6766
  store i64 107, ptr %t6767
  %r6768 = load i64, ptr %t6767
  %r6769 = call i64 @rt_err(i64 %r6768)
  store i64 %r6769, ptr %t6770
  store i64 32, ptr %t6771
  %r6772 = load i64, ptr %t6771
  %r6773 = call i64 @rt_err(i64 %r6772)
  store i64 %r6773, ptr %t6774
  store i64 97, ptr %t6775
  %r6776 = load i64, ptr %t6775
  %r6777 = call i64 @rt_err(i64 %r6776)
  store i64 %r6777, ptr %t6778
  store i64 108, ptr %t6779
  %r6780 = load i64, ptr %t6779
  %r6781 = call i64 @rt_err(i64 %r6780)
  store i64 %r6781, ptr %t6782
  store i64 108, ptr %t6783
  %r6784 = load i64, ptr %t6783
  %r6785 = call i64 @rt_err(i64 %r6784)
  store i64 %r6785, ptr %t6786
  store i64 111, ptr %t6787
  %r6788 = load i64, ptr %t6787
  %r6789 = call i64 @rt_err(i64 %r6788)
  store i64 %r6789, ptr %t6790
  store i64 99, ptr %t6791
  %r6792 = load i64, ptr %t6791
  %r6793 = call i64 @rt_err(i64 %r6792)
  store i64 %r6793, ptr %t6794
  store i64 97, ptr %t6795
  %r6796 = load i64, ptr %t6795
  %r6797 = call i64 @rt_err(i64 %r6796)
  store i64 %r6797, ptr %t6798
  store i64 116, ptr %t6799
  %r6800 = load i64, ptr %t6799
  %r6801 = call i64 @rt_err(i64 %r6800)
  store i64 %r6801, ptr %t6802
  store i64 105, ptr %t6803
  %r6804 = load i64, ptr %t6803
  %r6805 = call i64 @rt_err(i64 %r6804)
  store i64 %r6805, ptr %t6806
  store i64 111, ptr %t6807
  %r6808 = load i64, ptr %t6807
  %r6809 = call i64 @rt_err(i64 %r6808)
  store i64 %r6809, ptr %t6810
  store i64 110, ptr %t6811
  %r6812 = load i64, ptr %t6811
  %r6813 = call i64 @rt_err(i64 %r6812)
  store i64 %r6813, ptr %t6814
  store i64 32, ptr %t6815
  %r6816 = load i64, ptr %t6815
  %r6817 = call i64 @rt_err(i64 %r6816)
  store i64 %r6817, ptr %t6818
  store i64 102, ptr %t6819
  %r6820 = load i64, ptr %t6819
  %r6821 = call i64 @rt_err(i64 %r6820)
  store i64 %r6821, ptr %t6822
  store i64 97, ptr %t6823
  %r6824 = load i64, ptr %t6823
  %r6825 = call i64 @rt_err(i64 %r6824)
  store i64 %r6825, ptr %t6826
  store i64 105, ptr %t6827
  %r6828 = load i64, ptr %t6827
  %r6829 = call i64 @rt_err(i64 %r6828)
  store i64 %r6829, ptr %t6830
  store i64 108, ptr %t6831
  %r6832 = load i64, ptr %t6831
  %r6833 = call i64 @rt_err(i64 %r6832)
  store i64 %r6833, ptr %t6834
  store i64 101, ptr %t6835
  %r6836 = load i64, ptr %t6835
  %r6837 = call i64 @rt_err(i64 %r6836)
  store i64 %r6837, ptr %t6838
  store i64 100, ptr %t6839
  %r6840 = load i64, ptr %t6839
  %r6841 = call i64 @rt_err(i64 %r6840)
  store i64 %r6841, ptr %t6842
  ret i64 0
}
define i64 @rt_m_task_input() {
entry:
  %t6843 = alloca i64
  %t6846 = alloca i64
  %t6847 = alloca i64
  %t6850 = alloca i64
  %t6851 = alloca i64
  %t6854 = alloca i64
  %t6855 = alloca i64
  %t6858 = alloca i64
  %t6859 = alloca i64
  %t6862 = alloca i64
  %t6863 = alloca i64
  %t6866 = alloca i64
  %t6867 = alloca i64
  %t6870 = alloca i64
  %t6871 = alloca i64
  %t6874 = alloca i64
  %t6875 = alloca i64
  %t6878 = alloca i64
  %t6879 = alloca i64
  %t6882 = alloca i64
  %t6883 = alloca i64
  %t6886 = alloca i64
  %t6887 = alloca i64
  %t6890 = alloca i64
  %t6891 = alloca i64
  %t6894 = alloca i64
  %t6895 = alloca i64
  %t6898 = alloca i64
  %t6899 = alloca i64
  %t6902 = alloca i64
  %t6903 = alloca i64
  %t6906 = alloca i64
  %t6907 = alloca i64
  %t6910 = alloca i64
  %t6911 = alloca i64
  %t6914 = alloca i64
  %t6915 = alloca i64
  %t6918 = alloca i64
  %t6919 = alloca i64
  %t6922 = alloca i64
  %t6923 = alloca i64
  %t6926 = alloca i64
  %t6927 = alloca i64
  %t6930 = alloca i64
  %t6931 = alloca i64
  %t6934 = alloca i64
  %t6935 = alloca i64
  %t6938 = alloca i64
  %t6939 = alloca i64
  %t6942 = alloca i64
  %t6943 = alloca i64
  %t6946 = alloca i64
  %t6947 = alloca i64
  %t6950 = alloca i64
  %t6951 = alloca i64
  %t6954 = alloca i64
  %t6955 = alloca i64
  %t6958 = alloca i64
  %t6959 = alloca i64
  %t6962 = alloca i64
  %t6963 = alloca i64
  %t6966 = alloca i64
  store i64 116, ptr %t6843
  %r6844 = load i64, ptr %t6843
  %r6845 = call i64 @rt_err(i64 %r6844)
  store i64 %r6845, ptr %t6846
  store i64 97, ptr %t6847
  %r6848 = load i64, ptr %t6847
  %r6849 = call i64 @rt_err(i64 %r6848)
  store i64 %r6849, ptr %t6850
  store i64 115, ptr %t6851
  %r6852 = load i64, ptr %t6851
  %r6853 = call i64 @rt_err(i64 %r6852)
  store i64 %r6853, ptr %t6854
  store i64 107, ptr %t6855
  %r6856 = load i64, ptr %t6855
  %r6857 = call i64 @rt_err(i64 %r6856)
  store i64 %r6857, ptr %t6858
  store i64 32, ptr %t6859
  %r6860 = load i64, ptr %t6859
  %r6861 = call i64 @rt_err(i64 %r6860)
  store i64 %r6861, ptr %t6862
  store i64 97, ptr %t6863
  %r6864 = load i64, ptr %t6863
  %r6865 = call i64 @rt_err(i64 %r6864)
  store i64 %r6865, ptr %t6866
  store i64 114, ptr %t6867
  %r6868 = load i64, ptr %t6867
  %r6869 = call i64 @rt_err(i64 %r6868)
  store i64 %r6869, ptr %t6870
  store i64 103, ptr %t6871
  %r6872 = load i64, ptr %t6871
  %r6873 = call i64 @rt_err(i64 %r6872)
  store i64 %r6873, ptr %t6874
  store i64 117, ptr %t6875
  %r6876 = load i64, ptr %t6875
  %r6877 = call i64 @rt_err(i64 %r6876)
  store i64 %r6877, ptr %t6878
  store i64 109, ptr %t6879
  %r6880 = load i64, ptr %t6879
  %r6881 = call i64 @rt_err(i64 %r6880)
  store i64 %r6881, ptr %t6882
  store i64 101, ptr %t6883
  %r6884 = load i64, ptr %t6883
  %r6885 = call i64 @rt_err(i64 %r6884)
  store i64 %r6885, ptr %t6886
  store i64 110, ptr %t6887
  %r6888 = load i64, ptr %t6887
  %r6889 = call i64 @rt_err(i64 %r6888)
  store i64 %r6889, ptr %t6890
  store i64 116, ptr %t6891
  %r6892 = load i64, ptr %t6891
  %r6893 = call i64 @rt_err(i64 %r6892)
  store i64 %r6893, ptr %t6894
  store i64 32, ptr %t6895
  %r6896 = load i64, ptr %t6895
  %r6897 = call i64 @rt_err(i64 %r6896)
  store i64 %r6897, ptr %t6898
  store i64 97, ptr %t6899
  %r6900 = load i64, ptr %t6899
  %r6901 = call i64 @rt_err(i64 %r6900)
  store i64 %r6901, ptr %t6902
  store i64 108, ptr %t6903
  %r6904 = load i64, ptr %t6903
  %r6905 = call i64 @rt_err(i64 %r6904)
  store i64 %r6905, ptr %t6906
  store i64 108, ptr %t6907
  %r6908 = load i64, ptr %t6907
  %r6909 = call i64 @rt_err(i64 %r6908)
  store i64 %r6909, ptr %t6910
  store i64 111, ptr %t6911
  %r6912 = load i64, ptr %t6911
  %r6913 = call i64 @rt_err(i64 %r6912)
  store i64 %r6913, ptr %t6914
  store i64 99, ptr %t6915
  %r6916 = load i64, ptr %t6915
  %r6917 = call i64 @rt_err(i64 %r6916)
  store i64 %r6917, ptr %t6918
  store i64 97, ptr %t6919
  %r6920 = load i64, ptr %t6919
  %r6921 = call i64 @rt_err(i64 %r6920)
  store i64 %r6921, ptr %t6922
  store i64 116, ptr %t6923
  %r6924 = load i64, ptr %t6923
  %r6925 = call i64 @rt_err(i64 %r6924)
  store i64 %r6925, ptr %t6926
  store i64 105, ptr %t6927
  %r6928 = load i64, ptr %t6927
  %r6929 = call i64 @rt_err(i64 %r6928)
  store i64 %r6929, ptr %t6930
  store i64 111, ptr %t6931
  %r6932 = load i64, ptr %t6931
  %r6933 = call i64 @rt_err(i64 %r6932)
  store i64 %r6933, ptr %t6934
  store i64 110, ptr %t6935
  %r6936 = load i64, ptr %t6935
  %r6937 = call i64 @rt_err(i64 %r6936)
  store i64 %r6937, ptr %t6938
  store i64 32, ptr %t6939
  %r6940 = load i64, ptr %t6939
  %r6941 = call i64 @rt_err(i64 %r6940)
  store i64 %r6941, ptr %t6942
  store i64 102, ptr %t6943
  %r6944 = load i64, ptr %t6943
  %r6945 = call i64 @rt_err(i64 %r6944)
  store i64 %r6945, ptr %t6946
  store i64 97, ptr %t6947
  %r6948 = load i64, ptr %t6947
  %r6949 = call i64 @rt_err(i64 %r6948)
  store i64 %r6949, ptr %t6950
  store i64 105, ptr %t6951
  %r6952 = load i64, ptr %t6951
  %r6953 = call i64 @rt_err(i64 %r6952)
  store i64 %r6953, ptr %t6954
  store i64 108, ptr %t6955
  %r6956 = load i64, ptr %t6955
  %r6957 = call i64 @rt_err(i64 %r6956)
  store i64 %r6957, ptr %t6958
  store i64 101, ptr %t6959
  %r6960 = load i64, ptr %t6959
  %r6961 = call i64 @rt_err(i64 %r6960)
  store i64 %r6961, ptr %t6962
  store i64 100, ptr %t6963
  %r6964 = load i64, ptr %t6963
  %r6965 = call i64 @rt_err(i64 %r6964)
  store i64 %r6965, ptr %t6966
  ret i64 0
}
define i64 @rt_m_task_start() {
entry:
  %t6967 = alloca i64
  %t6970 = alloca i64
  %t6971 = alloca i64
  %t6974 = alloca i64
  %t6975 = alloca i64
  %t6978 = alloca i64
  %t6979 = alloca i64
  %t6982 = alloca i64
  %t6983 = alloca i64
  %t6986 = alloca i64
  %t6987 = alloca i64
  %t6990 = alloca i64
  %t6991 = alloca i64
  %t6994 = alloca i64
  %t6995 = alloca i64
  %t6998 = alloca i64
  %t6999 = alloca i64
  %t7002 = alloca i64
  %t7003 = alloca i64
  %t7006 = alloca i64
  %t7007 = alloca i64
  %t7010 = alloca i64
  %t7011 = alloca i64
  %t7014 = alloca i64
  %t7015 = alloca i64
  %t7018 = alloca i64
  %t7019 = alloca i64
  %t7022 = alloca i64
  %t7023 = alloca i64
  %t7026 = alloca i64
  %t7027 = alloca i64
  %t7030 = alloca i64
  %t7031 = alloca i64
  %t7034 = alloca i64
  %t7035 = alloca i64
  %t7038 = alloca i64
  %t7039 = alloca i64
  %t7042 = alloca i64
  %t7043 = alloca i64
  %t7046 = alloca i64
  %t7047 = alloca i64
  %t7050 = alloca i64
  %t7051 = alloca i64
  %t7054 = alloca i64
  store i64 119, ptr %t6967
  %r6968 = load i64, ptr %t6967
  %r6969 = call i64 @rt_err(i64 %r6968)
  store i64 %r6969, ptr %t6970
  store i64 111, ptr %t6971
  %r6972 = load i64, ptr %t6971
  %r6973 = call i64 @rt_err(i64 %r6972)
  store i64 %r6973, ptr %t6974
  store i64 114, ptr %t6975
  %r6976 = load i64, ptr %t6975
  %r6977 = call i64 @rt_err(i64 %r6976)
  store i64 %r6977, ptr %t6978
  store i64 107, ptr %t6979
  %r6980 = load i64, ptr %t6979
  %r6981 = call i64 @rt_err(i64 %r6980)
  store i64 %r6981, ptr %t6982
  store i64 101, ptr %t6983
  %r6984 = load i64, ptr %t6983
  %r6985 = call i64 @rt_err(i64 %r6984)
  store i64 %r6985, ptr %t6986
  store i64 114, ptr %t6987
  %r6988 = load i64, ptr %t6987
  %r6989 = call i64 @rt_err(i64 %r6988)
  store i64 %r6989, ptr %t6990
  store i64 32, ptr %t6991
  %r6992 = load i64, ptr %t6991
  %r6993 = call i64 @rt_err(i64 %r6992)
  store i64 %r6993, ptr %t6994
  store i64 99, ptr %t6995
  %r6996 = load i64, ptr %t6995
  %r6997 = call i64 @rt_err(i64 %r6996)
  store i64 %r6997, ptr %t6998
  store i64 114, ptr %t6999
  %r7000 = load i64, ptr %t6999
  %r7001 = call i64 @rt_err(i64 %r7000)
  store i64 %r7001, ptr %t7002
  store i64 101, ptr %t7003
  %r7004 = load i64, ptr %t7003
  %r7005 = call i64 @rt_err(i64 %r7004)
  store i64 %r7005, ptr %t7006
  store i64 97, ptr %t7007
  %r7008 = load i64, ptr %t7007
  %r7009 = call i64 @rt_err(i64 %r7008)
  store i64 %r7009, ptr %t7010
  store i64 116, ptr %t7011
  %r7012 = load i64, ptr %t7011
  %r7013 = call i64 @rt_err(i64 %r7012)
  store i64 %r7013, ptr %t7014
  store i64 105, ptr %t7015
  %r7016 = load i64, ptr %t7015
  %r7017 = call i64 @rt_err(i64 %r7016)
  store i64 %r7017, ptr %t7018
  store i64 111, ptr %t7019
  %r7020 = load i64, ptr %t7019
  %r7021 = call i64 @rt_err(i64 %r7020)
  store i64 %r7021, ptr %t7022
  store i64 110, ptr %t7023
  %r7024 = load i64, ptr %t7023
  %r7025 = call i64 @rt_err(i64 %r7024)
  store i64 %r7025, ptr %t7026
  store i64 32, ptr %t7027
  %r7028 = load i64, ptr %t7027
  %r7029 = call i64 @rt_err(i64 %r7028)
  store i64 %r7029, ptr %t7030
  store i64 102, ptr %t7031
  %r7032 = load i64, ptr %t7031
  %r7033 = call i64 @rt_err(i64 %r7032)
  store i64 %r7033, ptr %t7034
  store i64 97, ptr %t7035
  %r7036 = load i64, ptr %t7035
  %r7037 = call i64 @rt_err(i64 %r7036)
  store i64 %r7037, ptr %t7038
  store i64 105, ptr %t7039
  %r7040 = load i64, ptr %t7039
  %r7041 = call i64 @rt_err(i64 %r7040)
  store i64 %r7041, ptr %t7042
  store i64 108, ptr %t7043
  %r7044 = load i64, ptr %t7043
  %r7045 = call i64 @rt_err(i64 %r7044)
  store i64 %r7045, ptr %t7046
  store i64 101, ptr %t7047
  %r7048 = load i64, ptr %t7047
  %r7049 = call i64 @rt_err(i64 %r7048)
  store i64 %r7049, ptr %t7050
  store i64 100, ptr %t7051
  %r7052 = load i64, ptr %t7051
  %r7053 = call i64 @rt_err(i64 %r7052)
  store i64 %r7053, ptr %t7054
  ret i64 0
}
define i64 @rt_m_task_join() {
entry:
  %t7055 = alloca i64
  %t7058 = alloca i64
  %t7059 = alloca i64
  %t7062 = alloca i64
  %t7063 = alloca i64
  %t7066 = alloca i64
  %t7067 = alloca i64
  %t7070 = alloca i64
  %t7071 = alloca i64
  %t7074 = alloca i64
  %t7075 = alloca i64
  %t7078 = alloca i64
  %t7079 = alloca i64
  %t7082 = alloca i64
  %t7083 = alloca i64
  %t7086 = alloca i64
  %t7087 = alloca i64
  %t7090 = alloca i64
  %t7091 = alloca i64
  %t7094 = alloca i64
  %t7095 = alloca i64
  %t7098 = alloca i64
  store i64 106, ptr %t7055
  %r7056 = load i64, ptr %t7055
  %r7057 = call i64 @rt_err(i64 %r7056)
  store i64 %r7057, ptr %t7058
  store i64 111, ptr %t7059
  %r7060 = load i64, ptr %t7059
  %r7061 = call i64 @rt_err(i64 %r7060)
  store i64 %r7061, ptr %t7062
  store i64 105, ptr %t7063
  %r7064 = load i64, ptr %t7063
  %r7065 = call i64 @rt_err(i64 %r7064)
  store i64 %r7065, ptr %t7066
  store i64 110, ptr %t7067
  %r7068 = load i64, ptr %t7067
  %r7069 = call i64 @rt_err(i64 %r7068)
  store i64 %r7069, ptr %t7070
  store i64 32, ptr %t7071
  %r7072 = load i64, ptr %t7071
  %r7073 = call i64 @rt_err(i64 %r7072)
  store i64 %r7073, ptr %t7074
  store i64 102, ptr %t7075
  %r7076 = load i64, ptr %t7075
  %r7077 = call i64 @rt_err(i64 %r7076)
  store i64 %r7077, ptr %t7078
  store i64 97, ptr %t7079
  %r7080 = load i64, ptr %t7079
  %r7081 = call i64 @rt_err(i64 %r7080)
  store i64 %r7081, ptr %t7082
  store i64 105, ptr %t7083
  %r7084 = load i64, ptr %t7083
  %r7085 = call i64 @rt_err(i64 %r7084)
  store i64 %r7085, ptr %t7086
  store i64 108, ptr %t7087
  %r7088 = load i64, ptr %t7087
  %r7089 = call i64 @rt_err(i64 %r7088)
  store i64 %r7089, ptr %t7090
  store i64 101, ptr %t7091
  %r7092 = load i64, ptr %t7091
  %r7093 = call i64 @rt_err(i64 %r7092)
  store i64 %r7093, ptr %t7094
  store i64 100, ptr %t7095
  %r7096 = load i64, ptr %t7095
  %r7097 = call i64 @rt_err(i64 %r7096)
  store i64 %r7097, ptr %t7098
  ret i64 0
}
define i64 @rt_m_sig_alloc() {
entry:
  %t7099 = alloca i64
  %t7102 = alloca i64
  %t7103 = alloca i64
  %t7106 = alloca i64
  %t7107 = alloca i64
  %t7110 = alloca i64
  %t7111 = alloca i64
  %t7114 = alloca i64
  %t7115 = alloca i64
  %t7118 = alloca i64
  %t7119 = alloca i64
  %t7122 = alloca i64
  %t7123 = alloca i64
  %t7126 = alloca i64
  %t7127 = alloca i64
  %t7130 = alloca i64
  %t7131 = alloca i64
  %t7134 = alloca i64
  %t7135 = alloca i64
  %t7138 = alloca i64
  %t7139 = alloca i64
  %t7142 = alloca i64
  %t7143 = alloca i64
  %t7146 = alloca i64
  %t7147 = alloca i64
  %t7150 = alloca i64
  %t7151 = alloca i64
  %t7154 = alloca i64
  %t7155 = alloca i64
  %t7158 = alloca i64
  %t7159 = alloca i64
  %t7162 = alloca i64
  %t7163 = alloca i64
  %t7166 = alloca i64
  %t7167 = alloca i64
  %t7170 = alloca i64
  %t7171 = alloca i64
  %t7174 = alloca i64
  %t7175 = alloca i64
  %t7178 = alloca i64
  %t7179 = alloca i64
  %t7182 = alloca i64
  %t7183 = alloca i64
  %t7186 = alloca i64
  %t7187 = alloca i64
  %t7190 = alloca i64
  %t7191 = alloca i64
  %t7194 = alloca i64
  store i64 115, ptr %t7099
  %r7100 = load i64, ptr %t7099
  %r7101 = call i64 @rt_err(i64 %r7100)
  store i64 %r7101, ptr %t7102
  store i64 105, ptr %t7103
  %r7104 = load i64, ptr %t7103
  %r7105 = call i64 @rt_err(i64 %r7104)
  store i64 %r7105, ptr %t7106
  store i64 103, ptr %t7107
  %r7108 = load i64, ptr %t7107
  %r7109 = call i64 @rt_err(i64 %r7108)
  store i64 %r7109, ptr %t7110
  store i64 110, ptr %t7111
  %r7112 = load i64, ptr %t7111
  %r7113 = call i64 @rt_err(i64 %r7112)
  store i64 %r7113, ptr %t7114
  store i64 97, ptr %t7115
  %r7116 = load i64, ptr %t7115
  %r7117 = call i64 @rt_err(i64 %r7116)
  store i64 %r7117, ptr %t7118
  store i64 108, ptr %t7119
  %r7120 = load i64, ptr %t7119
  %r7121 = call i64 @rt_err(i64 %r7120)
  store i64 %r7121, ptr %t7122
  store i64 32, ptr %t7123
  %r7124 = load i64, ptr %t7123
  %r7125 = call i64 @rt_err(i64 %r7124)
  store i64 %r7125, ptr %t7126
  store i64 97, ptr %t7127
  %r7128 = load i64, ptr %t7127
  %r7129 = call i64 @rt_err(i64 %r7128)
  store i64 %r7129, ptr %t7130
  store i64 108, ptr %t7131
  %r7132 = load i64, ptr %t7131
  %r7133 = call i64 @rt_err(i64 %r7132)
  store i64 %r7133, ptr %t7134
  store i64 108, ptr %t7135
  %r7136 = load i64, ptr %t7135
  %r7137 = call i64 @rt_err(i64 %r7136)
  store i64 %r7137, ptr %t7138
  store i64 111, ptr %t7139
  %r7140 = load i64, ptr %t7139
  %r7141 = call i64 @rt_err(i64 %r7140)
  store i64 %r7141, ptr %t7142
  store i64 99, ptr %t7143
  %r7144 = load i64, ptr %t7143
  %r7145 = call i64 @rt_err(i64 %r7144)
  store i64 %r7145, ptr %t7146
  store i64 97, ptr %t7147
  %r7148 = load i64, ptr %t7147
  %r7149 = call i64 @rt_err(i64 %r7148)
  store i64 %r7149, ptr %t7150
  store i64 116, ptr %t7151
  %r7152 = load i64, ptr %t7151
  %r7153 = call i64 @rt_err(i64 %r7152)
  store i64 %r7153, ptr %t7154
  store i64 105, ptr %t7155
  %r7156 = load i64, ptr %t7155
  %r7157 = call i64 @rt_err(i64 %r7156)
  store i64 %r7157, ptr %t7158
  store i64 111, ptr %t7159
  %r7160 = load i64, ptr %t7159
  %r7161 = call i64 @rt_err(i64 %r7160)
  store i64 %r7161, ptr %t7162
  store i64 110, ptr %t7163
  %r7164 = load i64, ptr %t7163
  %r7165 = call i64 @rt_err(i64 %r7164)
  store i64 %r7165, ptr %t7166
  store i64 32, ptr %t7167
  %r7168 = load i64, ptr %t7167
  %r7169 = call i64 @rt_err(i64 %r7168)
  store i64 %r7169, ptr %t7170
  store i64 102, ptr %t7171
  %r7172 = load i64, ptr %t7171
  %r7173 = call i64 @rt_err(i64 %r7172)
  store i64 %r7173, ptr %t7174
  store i64 97, ptr %t7175
  %r7176 = load i64, ptr %t7175
  %r7177 = call i64 @rt_err(i64 %r7176)
  store i64 %r7177, ptr %t7178
  store i64 105, ptr %t7179
  %r7180 = load i64, ptr %t7179
  %r7181 = call i64 @rt_err(i64 %r7180)
  store i64 %r7181, ptr %t7182
  store i64 108, ptr %t7183
  %r7184 = load i64, ptr %t7183
  %r7185 = call i64 @rt_err(i64 %r7184)
  store i64 %r7185, ptr %t7186
  store i64 101, ptr %t7187
  %r7188 = load i64, ptr %t7187
  %r7189 = call i64 @rt_err(i64 %r7188)
  store i64 %r7189, ptr %t7190
  store i64 100, ptr %t7191
  %r7192 = load i64, ptr %t7191
  %r7193 = call i64 @rt_err(i64 %r7192)
  store i64 %r7193, ptr %t7194
  ret i64 0
}
define i64 @rt_m_sig_wait() {
entry:
  %t7195 = alloca i64
  %t7198 = alloca i64
  %t7199 = alloca i64
  %t7202 = alloca i64
  %t7203 = alloca i64
  %t7206 = alloca i64
  %t7207 = alloca i64
  %t7210 = alloca i64
  %t7211 = alloca i64
  %t7214 = alloca i64
  %t7215 = alloca i64
  %t7218 = alloca i64
  %t7219 = alloca i64
  %t7222 = alloca i64
  %t7223 = alloca i64
  %t7226 = alloca i64
  %t7227 = alloca i64
  %t7230 = alloca i64
  %t7231 = alloca i64
  %t7234 = alloca i64
  %t7235 = alloca i64
  %t7238 = alloca i64
  %t7239 = alloca i64
  %t7242 = alloca i64
  %t7243 = alloca i64
  %t7246 = alloca i64
  %t7247 = alloca i64
  %t7250 = alloca i64
  %t7251 = alloca i64
  %t7254 = alloca i64
  %t7255 = alloca i64
  %t7258 = alloca i64
  %t7259 = alloca i64
  %t7262 = alloca i64
  %t7263 = alloca i64
  %t7266 = alloca i64
  store i64 115, ptr %t7195
  %r7196 = load i64, ptr %t7195
  %r7197 = call i64 @rt_err(i64 %r7196)
  store i64 %r7197, ptr %t7198
  store i64 105, ptr %t7199
  %r7200 = load i64, ptr %t7199
  %r7201 = call i64 @rt_err(i64 %r7200)
  store i64 %r7201, ptr %t7202
  store i64 103, ptr %t7203
  %r7204 = load i64, ptr %t7203
  %r7205 = call i64 @rt_err(i64 %r7204)
  store i64 %r7205, ptr %t7206
  store i64 110, ptr %t7207
  %r7208 = load i64, ptr %t7207
  %r7209 = call i64 @rt_err(i64 %r7208)
  store i64 %r7209, ptr %t7210
  store i64 97, ptr %t7211
  %r7212 = load i64, ptr %t7211
  %r7213 = call i64 @rt_err(i64 %r7212)
  store i64 %r7213, ptr %t7214
  store i64 108, ptr %t7215
  %r7216 = load i64, ptr %t7215
  %r7217 = call i64 @rt_err(i64 %r7216)
  store i64 %r7217, ptr %t7218
  store i64 32, ptr %t7219
  %r7220 = load i64, ptr %t7219
  %r7221 = call i64 @rt_err(i64 %r7220)
  store i64 %r7221, ptr %t7222
  store i64 119, ptr %t7223
  %r7224 = load i64, ptr %t7223
  %r7225 = call i64 @rt_err(i64 %r7224)
  store i64 %r7225, ptr %t7226
  store i64 97, ptr %t7227
  %r7228 = load i64, ptr %t7227
  %r7229 = call i64 @rt_err(i64 %r7228)
  store i64 %r7229, ptr %t7230
  store i64 105, ptr %t7231
  %r7232 = load i64, ptr %t7231
  %r7233 = call i64 @rt_err(i64 %r7232)
  store i64 %r7233, ptr %t7234
  store i64 116, ptr %t7235
  %r7236 = load i64, ptr %t7235
  %r7237 = call i64 @rt_err(i64 %r7236)
  store i64 %r7237, ptr %t7238
  store i64 32, ptr %t7239
  %r7240 = load i64, ptr %t7239
  %r7241 = call i64 @rt_err(i64 %r7240)
  store i64 %r7241, ptr %t7242
  store i64 102, ptr %t7243
  %r7244 = load i64, ptr %t7243
  %r7245 = call i64 @rt_err(i64 %r7244)
  store i64 %r7245, ptr %t7246
  store i64 97, ptr %t7247
  %r7248 = load i64, ptr %t7247
  %r7249 = call i64 @rt_err(i64 %r7248)
  store i64 %r7249, ptr %t7250
  store i64 105, ptr %t7251
  %r7252 = load i64, ptr %t7251
  %r7253 = call i64 @rt_err(i64 %r7252)
  store i64 %r7253, ptr %t7254
  store i64 108, ptr %t7255
  %r7256 = load i64, ptr %t7255
  %r7257 = call i64 @rt_err(i64 %r7256)
  store i64 %r7257, ptr %t7258
  store i64 101, ptr %t7259
  %r7260 = load i64, ptr %t7259
  %r7261 = call i64 @rt_err(i64 %r7260)
  store i64 %r7261, ptr %t7262
  store i64 100, ptr %t7263
  %r7264 = load i64, ptr %t7263
  %r7265 = call i64 @rt_err(i64 %r7264)
  store i64 %r7265, ptr %t7266
  ret i64 0
}
define i64 @rt_m_task_leak() {
entry:
  %t7267 = alloca i64
  %t7270 = alloca i64
  %t7271 = alloca i64
  %t7274 = alloca i64
  %t7275 = alloca i64
  %t7278 = alloca i64
  %t7279 = alloca i64
  %t7282 = alloca i64
  %t7283 = alloca i64
  %t7286 = alloca i64
  %t7287 = alloca i64
  %t7290 = alloca i64
  %t7291 = alloca i64
  %t7294 = alloca i64
  %t7295 = alloca i64
  %t7298 = alloca i64
  %t7299 = alloca i64
  %t7302 = alloca i64
  %t7303 = alloca i64
  %t7306 = alloca i64
  %t7307 = alloca i64
  %t7310 = alloca i64
  %t7311 = alloca i64
  %t7314 = alloca i64
  %t7315 = alloca i64
  %t7318 = alloca i64
  %t7319 = alloca i64
  %t7322 = alloca i64
  %t7323 = alloca i64
  %t7326 = alloca i64
  %t7327 = alloca i64
  %t7330 = alloca i64
  %t7331 = alloca i64
  %t7334 = alloca i64
  %t7335 = alloca i64
  %t7338 = alloca i64
  %t7339 = alloca i64
  %t7342 = alloca i64
  %t7343 = alloca i64
  %t7346 = alloca i64
  %t7347 = alloca i64
  %t7350 = alloca i64
  %t7351 = alloca i64
  %t7354 = alloca i64
  %t7355 = alloca i64
  %t7358 = alloca i64
  %t7359 = alloca i64
  %t7362 = alloca i64
  %t7363 = alloca i64
  %t7366 = alloca i64
  %t7367 = alloca i64
  %t7370 = alloca i64
  %t7371 = alloca i64
  %t7374 = alloca i64
  %t7375 = alloca i64
  %t7378 = alloca i64
  %t7379 = alloca i64
  %t7382 = alloca i64
  %t7383 = alloca i64
  %t7386 = alloca i64
  %t7387 = alloca i64
  %t7390 = alloca i64
  store i64 116, ptr %t7267
  %r7268 = load i64, ptr %t7267
  %r7269 = call i64 @rt_err(i64 %r7268)
  store i64 %r7269, ptr %t7270
  store i64 114, ptr %t7271
  %r7272 = load i64, ptr %t7271
  %r7273 = call i64 @rt_err(i64 %r7272)
  store i64 %r7273, ptr %t7274
  store i64 97, ptr %t7275
  %r7276 = load i64, ptr %t7275
  %r7277 = call i64 @rt_err(i64 %r7276)
  store i64 %r7277, ptr %t7278
  store i64 105, ptr %t7279
  %r7280 = load i64, ptr %t7279
  %r7281 = call i64 @rt_err(i64 %r7280)
  store i64 %r7281, ptr %t7282
  store i64 110, ptr %t7283
  %r7284 = load i64, ptr %t7283
  %r7285 = call i64 @rt_err(i64 %r7284)
  store i64 %r7285, ptr %t7286
  store i64 45, ptr %t7287
  %r7288 = load i64, ptr %t7287
  %r7289 = call i64 @rt_err(i64 %r7288)
  store i64 %r7289, ptr %t7290
  store i64 115, ptr %t7291
  %r7292 = load i64, ptr %t7291
  %r7293 = call i64 @rt_err(i64 %r7292)
  store i64 %r7293, ptr %t7294
  store i64 116, ptr %t7295
  %r7296 = load i64, ptr %t7295
  %r7297 = call i64 @rt_err(i64 %r7296)
  store i64 %r7297, ptr %t7298
  store i64 97, ptr %t7299
  %r7300 = load i64, ptr %t7299
  %r7301 = call i64 @rt_err(i64 %r7300)
  store i64 %r7301, ptr %t7302
  store i64 116, ptr %t7303
  %r7304 = load i64, ptr %t7303
  %r7305 = call i64 @rt_err(i64 %r7304)
  store i64 %r7305, ptr %t7306
  store i64 115, ptr %t7307
  %r7308 = load i64, ptr %t7307
  %r7309 = call i64 @rt_err(i64 %r7308)
  store i64 %r7309, ptr %t7310
  store i64 58, ptr %t7311
  %r7312 = load i64, ptr %t7311
  %r7313 = call i64 @rt_err(i64 %r7312)
  store i64 %r7313, ptr %t7314
  store i64 32, ptr %t7315
  %r7316 = load i64, ptr %t7315
  %r7317 = call i64 @rt_err(i64 %r7316)
  store i64 %r7317, ptr %t7318
  store i64 116, ptr %t7319
  %r7320 = load i64, ptr %t7319
  %r7321 = call i64 @rt_err(i64 %r7320)
  store i64 %r7321, ptr %t7322
  store i64 97, ptr %t7323
  %r7324 = load i64, ptr %t7323
  %r7325 = call i64 @rt_err(i64 %r7324)
  store i64 %r7325, ptr %t7326
  store i64 115, ptr %t7327
  %r7328 = load i64, ptr %t7327
  %r7329 = call i64 @rt_err(i64 %r7328)
  store i64 %r7329, ptr %t7330
  store i64 107, ptr %t7331
  %r7332 = load i64, ptr %t7331
  %r7333 = call i64 @rt_err(i64 %r7332)
  store i64 %r7333, ptr %t7334
  store i64 32, ptr %t7335
  %r7336 = load i64, ptr %t7335
  %r7337 = call i64 @rt_err(i64 %r7336)
  store i64 %r7337, ptr %t7338
  store i64 108, ptr %t7339
  %r7340 = load i64, ptr %t7339
  %r7341 = call i64 @rt_err(i64 %r7340)
  store i64 %r7341, ptr %t7342
  store i64 101, ptr %t7343
  %r7344 = load i64, ptr %t7343
  %r7345 = call i64 @rt_err(i64 %r7344)
  store i64 %r7345, ptr %t7346
  store i64 97, ptr %t7347
  %r7348 = load i64, ptr %t7347
  %r7349 = call i64 @rt_err(i64 %r7348)
  store i64 %r7349, ptr %t7350
  store i64 107, ptr %t7351
  %r7352 = load i64, ptr %t7351
  %r7353 = call i64 @rt_err(i64 %r7352)
  store i64 %r7353, ptr %t7354
  store i64 32, ptr %t7355
  %r7356 = load i64, ptr %t7355
  %r7357 = call i64 @rt_err(i64 %r7356)
  store i64 %r7357, ptr %t7358
  store i64 115, ptr %t7359
  %r7360 = load i64, ptr %t7359
  %r7361 = call i64 @rt_err(i64 %r7360)
  store i64 %r7361, ptr %t7362
  store i64 116, ptr %t7363
  %r7364 = load i64, ptr %t7363
  %r7365 = call i64 @rt_err(i64 %r7364)
  store i64 %r7365, ptr %t7366
  store i64 114, ptr %t7367
  %r7368 = load i64, ptr %t7367
  %r7369 = call i64 @rt_err(i64 %r7368)
  store i64 %r7369, ptr %t7370
  store i64 105, ptr %t7371
  %r7372 = load i64, ptr %t7371
  %r7373 = call i64 @rt_err(i64 %r7372)
  store i64 %r7373, ptr %t7374
  store i64 110, ptr %t7375
  %r7376 = load i64, ptr %t7375
  %r7377 = call i64 @rt_err(i64 %r7376)
  store i64 %r7377, ptr %t7378
  store i64 103, ptr %t7379
  %r7380 = load i64, ptr %t7379
  %r7381 = call i64 @rt_err(i64 %r7380)
  store i64 %r7381, ptr %t7382
  store i64 115, ptr %t7383
  %r7384 = load i64, ptr %t7383
  %r7385 = call i64 @rt_err(i64 %r7384)
  store i64 %r7385, ptr %t7386
  store i64 61, ptr %t7387
  %r7388 = load i64, ptr %t7387
  %r7389 = call i64 @rt_err(i64 %r7388)
  store i64 %r7389, ptr %t7390
  ret i64 0
}
define i64 @rt_task_fail() {
entry:
  %t7392 = alloca i64
  %r7391 = call i64 @rt_die()
  store i64 %r7391, ptr %t7392
  %r7393 = load i64, ptr %t7392
  ret i64 %r7393
}
define i64 @rt_shared(i64 %a145) {
entry:
  %t7394 = alloca i64
  %t7396 = alloca i64
  %t7398 = alloca i64
  %t7400 = alloca i64
  %t7402 = alloca i64
  %t7403 = alloca i64
  %t7407 = alloca i64
  %t7411 = alloca i64
  %t7414 = alloca i64
  store i64 %a145, ptr %t7394
  %r7395 = call i64 @tr_shared()
  store i64 %r7395, ptr %t7396
  %r7397 = load i64, ptr %t7396
  store i64 %r7397, ptr %t7398
  %r7399 = load i64, ptr %t7398
  store i64 %r7399, ptr %t7400
  %r7401 = load i64, ptr %t7394
  store i64 %r7401, ptr %t7402
  store i64 8, ptr %t7403
  %r7404 = load i64, ptr %t7402
  %r7405 = load i64, ptr %t7403
  %r7406 = call i64 @rt_wmul(i64 %r7404, i64 %r7405, i64 7)
  store i64 %r7406, ptr %t7407
  %r7408 = load i64, ptr %t7400
  %r7409 = load i64, ptr %t7407
  %r7410 = call i64 @rt_wadd(i64 %r7408, i64 %r7409, i64 7)
  store i64 %r7410, ptr %t7411
  %r7412 = load i64, ptr %t7411
  %r7413 = call i64 @rt_peek(i64 %r7412)
  store i64 %r7413, ptr %t7414
  %r7415 = load i64, ptr %t7414
  ret i64 %r7415
}
define i64 @rt_set_shared(i64 %a146,i64 %a147) {
entry:
  %t7416 = alloca i64
  %t7417 = alloca i64
  %t7419 = alloca i64
  %t7421 = alloca i64
  %t7423 = alloca i64
  %t7425 = alloca i64
  %t7426 = alloca i64
  %t7430 = alloca i64
  %t7434 = alloca i64
  %t7437 = alloca i64
  %t7440 = alloca i64
  store i64 %a146, ptr %t7416
  store i64 %a147, ptr %t7417
  %r7418 = call i64 @tr_shared()
  store i64 %r7418, ptr %t7419
  %r7420 = load i64, ptr %t7419
  store i64 %r7420, ptr %t7421
  %r7422 = load i64, ptr %t7421
  store i64 %r7422, ptr %t7423
  %r7424 = load i64, ptr %t7416
  store i64 %r7424, ptr %t7425
  store i64 8, ptr %t7426
  %r7427 = load i64, ptr %t7425
  %r7428 = load i64, ptr %t7426
  %r7429 = call i64 @rt_wmul(i64 %r7427, i64 %r7428, i64 7)
  store i64 %r7429, ptr %t7430
  %r7431 = load i64, ptr %t7423
  %r7432 = load i64, ptr %t7430
  %r7433 = call i64 @rt_wadd(i64 %r7431, i64 %r7432, i64 7)
  store i64 %r7433, ptr %t7434
  %r7435 = load i64, ptr %t7434
  %r7436 = load i64, ptr %t7417
  store i64 %r7436, ptr %t7437
  %r7438 = load i64, ptr %t7437
  %r7439 = call i64 @rt_poke(i64 %r7435,i64 %r7438)
  store i64 %r7439, ptr %t7440
  ret i64 0
}
define i64 @rt_lock() {
entry:
  call void @tr_lock()
  ret i64 0
}
define i64 @rt_unlock() {
entry:
  call void @tr_unlock()
  ret i64 0
}
define i64 @rt_task_ready() {
entry:
  %t7441 = alloca i64
  %t7444 = alloca i64
  %t7445 = alloca i64
  %t7450 = alloca i64
  %t7457 = alloca i64
  %t7459 = alloca i64
  %t7462 = alloca i64
  %t7453 = alloca i64
  store i64 2, ptr %t7441
  %r7442 = load i64, ptr %t7441
  %r7443 = call i64 @rt_shared(i64 %r7442)
  store i64 %r7443, ptr %t7444
  store i64 0, ptr %t7445
  %r7446 = load i64, ptr %t7444
  %r7447 = load i64, ptr %t7445
  %r7448 = icmp eq i64 %r7446, %r7447
  %r7449 = zext i1 %r7448 to i64
  store i64 %r7449, ptr %t7450
  %r7451 = load i64, ptr %t7450
  %r7452 = icmp ne i64 %r7451, 0
  store i64 zeroinitializer, ptr %t7453
  br i1 %r7452, label %L7454, label %L7456
L7454:
  call void @tr_sync_init()
  store i64 2, ptr %t7457
  %r7458 = load i64, ptr %t7457
  store i64 1, ptr %t7459
  %r7460 = load i64, ptr %t7459
  %r7461 = call i64 @rt_set_shared(i64 %r7458,i64 %r7460)
  store i64 %r7461, ptr %t7462
  store i64 0, ptr %t7453
  br label %L7456
L7456:
  %r7463 = load i64, ptr %t7453
  ret i64 %r7463
}
define i64 @rt_task_spawn(i64 %a148,i64 %a149,i64 %a150) {
entry:
  %t7464 = alloca i64
  %t7465 = alloca i64
  %t7466 = alloca i64
  %t7468 = alloca i64
  %t7469 = alloca i64
  %t7474 = alloca i64
  %t7476 = alloca i64
  %t7482 = alloca i64
  %t7483 = alloca i64
  %t7488 = alloca i64
  %t7491 = alloca i64
  %t7497 = alloca i64
  %t7498 = alloca i64
  %t7503 = alloca i64
  %t7505 = alloca i64
  %t7511 = alloca i64
  %t7512 = alloca i64
  %t7517 = alloca i64
  %t7527 = alloca i64
  %t7529 = alloca i64
  %t7531 = alloca i64
  %t7522 = alloca i64
  %t7535 = alloca i64
  %t7536 = alloca i64
  %t7540 = alloca i64
  %t7542 = alloca i64
  %t7544 = alloca i64
  %t7545 = alloca i64
  %t7550 = alloca i64
  %t7558 = alloca i64
  %t7560 = alloca i64
  %t7562 = alloca i64
  %t7553 = alloca i64
  %t7566 = alloca i64
  %t7568 = alloca i64
  %t7571 = alloca i64
  %t7573 = alloca i64
  %t7574 = alloca i64
  %t7578 = alloca i64
  %t7580 = alloca i64
  %t7583 = alloca i64
  %t7585 = alloca i64
  %t7586 = alloca i64
  %t7590 = alloca i64
  %t7592 = alloca i64
  %t7595 = alloca i64
  %t7597 = alloca i64
  %t7598 = alloca i64
  %t7602 = alloca i64
  %t7604 = alloca i64
  %t7607 = alloca i64
  %t7609 = alloca i64
  %t7610 = alloca i64
  %t7614 = alloca i64
  %t7617 = alloca i64
  %t7620 = alloca i64
  %t7622 = alloca i64
  %t7623 = alloca i64
  %t7628 = alloca i64
  %t7636 = alloca i64
  %t7637 = alloca i64
  %t7641 = alloca i64
  %t7645 = alloca i64
  %t7647 = alloca i64
  %t7649 = alloca i64
  %t7650 = alloca i64
  %t7655 = alloca i64
  %t7663 = alloca i64
  %t7665 = alloca i64
  %t7667 = alloca i64
  %t7658 = alloca i64
  %t7671 = alloca i64
  %t7674 = alloca i64
  %t7677 = alloca i64
  %t7678 = alloca i64
  %t7682 = alloca i64
  %t7688 = alloca i64
  %t7690 = alloca i64
  %t7691 = alloca i64
  %t7695 = alloca i64
  %t7698 = alloca i64
  %t7701 = alloca i64
  %t7631 = alloca i64
  %t7703 = alloca i64
  %t7706 = alloca i64
  %t7711 = alloca i64
  %t7713 = alloca i64
  %t7715 = alloca i64
  %t7716 = alloca i64
  %t7721 = alloca i64
  %t7729 = alloca i64
  %t7731 = alloca i64
  %t7733 = alloca i64
  %t7724 = alloca i64
  %t7737 = alloca i64
  %t7740 = alloca i64
  %t7743 = alloca i64
  %t7745 = alloca i64
  store i64 %a148, ptr %t7464
  store i64 %a149, ptr %t7465
  store i64 %a150, ptr %t7466
  %r7467 = load i64, ptr %t7466
  store i64 %r7467, ptr %t7468
  store i64 0, ptr %t7469
  %r7470 = load i64, ptr %t7468
  %r7471 = load i64, ptr %t7469
  %r7472 = icmp slt i64 %r7470, %r7471
  %r7473 = zext i1 %r7472 to i64
  store i64 %r7473, ptr %t7474
  %r7475 = load i64, ptr %t7474
  store i64 %r7475, ptr %t7476
  %r7477 = load i64, ptr %t7476
  %r7478 = icmp ne i64 %r7477, 0
  br i1 %r7478, label %L7480, label %L7479
L7479:
  %r7481 = load i64, ptr %t7466
  store i64 %r7481, ptr %t7482
  store i64 64, ptr %t7483
  %r7484 = load i64, ptr %t7482
  %r7485 = load i64, ptr %t7483
  %r7486 = icmp sgt i64 %r7484, %r7485
  %r7487 = zext i1 %r7486 to i64
  store i64 %r7487, ptr %t7488
  %r7489 = load i64, ptr %t7488
  store i64 %r7489, ptr %t7476
  br label %L7480
L7480:
  %r7490 = load i64, ptr %t7476
  store i64 %r7490, ptr %t7491
  %r7492 = load i64, ptr %t7491
  %r7493 = icmp ne i64 %r7492, 0
  br i1 %r7493, label %L7495, label %L7494
L7494:
  %r7496 = load i64, ptr %t7466
  store i64 %r7496, ptr %t7497
  store i64 0, ptr %t7498
  %r7499 = load i64, ptr %t7497
  %r7500 = load i64, ptr %t7498
  %r7501 = icmp sgt i64 %r7499, %r7500
  %r7502 = zext i1 %r7501 to i64
  store i64 %r7502, ptr %t7503
  %r7504 = load i64, ptr %t7503
  store i64 %r7504, ptr %t7505
  %r7506 = load i64, ptr %t7505
  %r7507 = icmp ne i64 %r7506, 0
  br i1 %r7507, label %L7508, label %L7509
L7508:
  %r7510 = load i64, ptr %t7465
  store i64 %r7510, ptr %t7511
  store i64 0, ptr %t7512
  %r7513 = load i64, ptr %t7511
  %r7514 = load i64, ptr %t7512
  %r7515 = icmp eq i64 %r7513, %r7514
  %r7516 = zext i1 %r7515 to i64
  store i64 %r7516, ptr %t7517
  %r7518 = load i64, ptr %t7517
  store i64 %r7518, ptr %t7505
  br label %L7509
L7509:
  %r7519 = load i64, ptr %t7505
  store i64 %r7519, ptr %t7491
  br label %L7495
L7495:
  %r7520 = load i64, ptr %t7491
  %r7521 = icmp ne i64 %r7520, 0
  store i64 zeroinitializer, ptr %t7522
  br i1 %r7521, label %L7523, label %L7525
L7523:
  %r7526 = call i64 @rt_m_prefix()
  store i64 %r7526, ptr %t7527
  %r7528 = call i64 @rt_m_task_args()
  store i64 %r7528, ptr %t7529
  %r7530 = call i64 @rt_task_fail()
  store i64 %r7530, ptr %t7531
  %r7532 = load i64, ptr %t7531
  ret i64 %r7532
L7533:
  store i64 0, ptr %t7522
  br label %L7525
L7525:
  %r7534 = call i64 @rt_task_ready()
  store i64 %r7534, ptr %t7535
  store i64 40, ptr %t7536
  %r7537 = load i64, ptr %t7536
  %r7538 = load i64, ptr %t7536
  %r7539 = call i64 @malloc(i64 %r7538)
  store i64 %r7539, ptr %t7540
  %r7541 = load i64, ptr %t7540
  store i64 %r7541, ptr %t7542
  %r7543 = load i64, ptr %t7542
  store i64 %r7543, ptr %t7544
  store i64 0, ptr %t7545
  %r7546 = load i64, ptr %t7544
  %r7547 = load i64, ptr %t7545
  %r7548 = icmp eq i64 %r7546, %r7547
  %r7549 = zext i1 %r7548 to i64
  store i64 %r7549, ptr %t7550
  %r7551 = load i64, ptr %t7550
  %r7552 = icmp ne i64 %r7551, 0
  store i64 zeroinitializer, ptr %t7553
  br i1 %r7552, label %L7554, label %L7556
L7554:
  %r7557 = call i64 @rt_m_prefix()
  store i64 %r7557, ptr %t7558
  %r7559 = call i64 @rt_m_task_alloc()
  store i64 %r7559, ptr %t7560
  %r7561 = call i64 @rt_task_fail()
  store i64 %r7561, ptr %t7562
  %r7563 = load i64, ptr %t7562
  ret i64 %r7563
L7564:
  store i64 0, ptr %t7553
  br label %L7556
L7556:
  %r7565 = load i64, ptr %t7542
  store i64 %r7565, ptr %t7566
  %r7567 = load i64, ptr %t7566
  store i64 0, ptr %t7568
  %r7569 = load i64, ptr %t7568
  %r7570 = call i64 @rt_poke(i64 %r7567,i64 %r7569)
  store i64 %r7570, ptr %t7571
  %r7572 = load i64, ptr %t7542
  store i64 %r7572, ptr %t7573
  store i64 8, ptr %t7574
  %r7575 = load i64, ptr %t7573
  %r7576 = load i64, ptr %t7574
  %r7577 = call i64 @rt_wadd(i64 %r7575, i64 %r7576, i64 7)
  store i64 %r7577, ptr %t7578
  %r7579 = load i64, ptr %t7578
  store i64 0, ptr %t7580
  %r7581 = load i64, ptr %t7580
  %r7582 = call i64 @rt_poke(i64 %r7579,i64 %r7581)
  store i64 %r7582, ptr %t7583
  %r7584 = load i64, ptr %t7542
  store i64 %r7584, ptr %t7585
  store i64 16, ptr %t7586
  %r7587 = load i64, ptr %t7585
  %r7588 = load i64, ptr %t7586
  %r7589 = call i64 @rt_wadd(i64 %r7587, i64 %r7588, i64 7)
  store i64 %r7589, ptr %t7590
  %r7591 = load i64, ptr %t7590
  store i64 0, ptr %t7592
  %r7593 = load i64, ptr %t7592
  %r7594 = call i64 @rt_poke(i64 %r7591,i64 %r7593)
  store i64 %r7594, ptr %t7595
  %r7596 = load i64, ptr %t7542
  store i64 %r7596, ptr %t7597
  store i64 24, ptr %t7598
  %r7599 = load i64, ptr %t7597
  %r7600 = load i64, ptr %t7598
  %r7601 = call i64 @rt_wadd(i64 %r7599, i64 %r7600, i64 7)
  store i64 %r7601, ptr %t7602
  %r7603 = load i64, ptr %t7602
  store i64 0, ptr %t7604
  %r7605 = load i64, ptr %t7604
  %r7606 = call i64 @rt_poke(i64 %r7603,i64 %r7605)
  store i64 %r7606, ptr %t7607
  %r7608 = load i64, ptr %t7542
  store i64 %r7608, ptr %t7609
  store i64 32, ptr %t7610
  %r7611 = load i64, ptr %t7609
  %r7612 = load i64, ptr %t7610
  %r7613 = call i64 @rt_wadd(i64 %r7611, i64 %r7612, i64 7)
  store i64 %r7613, ptr %t7614
  %r7615 = load i64, ptr %t7614
  %r7616 = load i64, ptr %t7466
  store i64 %r7616, ptr %t7617
  %r7618 = load i64, ptr %t7617
  %r7619 = call i64 @rt_poke(i64 %r7615,i64 %r7618)
  store i64 %r7619, ptr %t7620
  %r7621 = load i64, ptr %t7466
  store i64 %r7621, ptr %t7622
  store i64 0, ptr %t7623
  %r7624 = load i64, ptr %t7622
  %r7625 = load i64, ptr %t7623
  %r7626 = icmp sgt i64 %r7624, %r7625
  %r7627 = zext i1 %r7626 to i64
  store i64 %r7627, ptr %t7628
  %r7629 = load i64, ptr %t7628
  %r7630 = icmp ne i64 %r7629, 0
  store i64 zeroinitializer, ptr %t7631
  br i1 %r7630, label %L7632, label %L7634
L7632:
  %r7635 = load i64, ptr %t7466
  store i64 %r7635, ptr %t7636
  store i64 8, ptr %t7637
  %r7638 = load i64, ptr %t7636
  %r7639 = load i64, ptr %t7637
  %r7640 = call i64 @rt_wmul(i64 %r7638, i64 %r7639, i64 7)
  store i64 %r7640, ptr %t7641
  %r7642 = load i64, ptr %t7641
  %r7643 = load i64, ptr %t7641
  %r7644 = call i64 @malloc(i64 %r7643)
  store i64 %r7644, ptr %t7645
  %r7646 = load i64, ptr %t7645
  store i64 %r7646, ptr %t7647
  %r7648 = load i64, ptr %t7647
  store i64 %r7648, ptr %t7649
  store i64 0, ptr %t7650
  %r7651 = load i64, ptr %t7649
  %r7652 = load i64, ptr %t7650
  %r7653 = icmp eq i64 %r7651, %r7652
  %r7654 = zext i1 %r7653 to i64
  store i64 %r7654, ptr %t7655
  %r7656 = load i64, ptr %t7655
  %r7657 = icmp ne i64 %r7656, 0
  store i64 zeroinitializer, ptr %t7658
  br i1 %r7657, label %L7659, label %L7661
L7659:
  %r7662 = call i64 @rt_m_prefix()
  store i64 %r7662, ptr %t7663
  %r7664 = call i64 @rt_m_task_input()
  store i64 %r7664, ptr %t7665
  %r7666 = call i64 @rt_task_fail()
  store i64 %r7666, ptr %t7667
  %r7668 = load i64, ptr %t7667
  ret i64 %r7668
L7669:
  store i64 0, ptr %t7658
  br label %L7661
L7661:
  %r7670 = load i64, ptr %t7647
  store i64 %r7670, ptr %t7671
  %r7672 = load i64, ptr %t7671
  %r7673 = load i64, ptr %t7465
  store i64 %r7673, ptr %t7674
  %r7675 = load i64, ptr %t7674
  %r7676 = load i64, ptr %t7466
  store i64 %r7676, ptr %t7677
  store i64 8, ptr %t7678
  %r7679 = load i64, ptr %t7677
  %r7680 = load i64, ptr %t7678
  %r7681 = call i64 @rt_wmul(i64 %r7679, i64 %r7680, i64 7)
  store i64 %r7681, ptr %t7682
  %r7683 = load i64, ptr %t7682
  %r7684 = load i64, ptr %t7671
  %r7685 = load i64, ptr %t7674
  %r7686 = load i64, ptr %t7682
  %r7687 = call i64 @memcpy(i64 %r7684, i64 %r7685, i64 %r7686)
  store i64 %r7687, ptr %t7688
  %r7689 = load i64, ptr %t7542
  store i64 %r7689, ptr %t7690
  store i64 8, ptr %t7691
  %r7692 = load i64, ptr %t7690
  %r7693 = load i64, ptr %t7691
  %r7694 = call i64 @rt_wadd(i64 %r7692, i64 %r7693, i64 7)
  store i64 %r7694, ptr %t7695
  %r7696 = load i64, ptr %t7695
  %r7697 = load i64, ptr %t7647
  store i64 %r7697, ptr %t7698
  %r7699 = load i64, ptr %t7698
  %r7700 = call i64 @rt_poke(i64 %r7696,i64 %r7699)
  store i64 %r7700, ptr %t7701
  store i64 0, ptr %t7631
  br label %L7634
L7634:
  %r7702 = load i64, ptr %t7464
  store i64 %r7702, ptr %t7703
  %r7704 = load i64, ptr %t7703
  %r7705 = load i64, ptr %t7542
  store i64 %r7705, ptr %t7706
  %r7707 = load i64, ptr %t7706
  %r7708 = load i64, ptr %t7703
  %r7709 = load i64, ptr %t7706
  %r7710 = call i64 @tr_thread_start(i64 %r7708, i64 %r7709)
  store i64 %r7710, ptr %t7711
  %r7712 = load i64, ptr %t7711
  store i64 %r7712, ptr %t7713
  %r7714 = load i64, ptr %t7713
  store i64 %r7714, ptr %t7715
  store i64 0, ptr %t7716
  %r7717 = load i64, ptr %t7715
  %r7718 = load i64, ptr %t7716
  %r7719 = icmp eq i64 %r7717, %r7718
  %r7720 = zext i1 %r7719 to i64
  store i64 %r7720, ptr %t7721
  %r7722 = load i64, ptr %t7721
  %r7723 = icmp ne i64 %r7722, 0
  store i64 zeroinitializer, ptr %t7724
  br i1 %r7723, label %L7725, label %L7727
L7725:
  %r7728 = call i64 @rt_m_prefix()
  store i64 %r7728, ptr %t7729
  %r7730 = call i64 @rt_m_task_start()
  store i64 %r7730, ptr %t7731
  %r7732 = call i64 @rt_task_fail()
  store i64 %r7732, ptr %t7733
  %r7734 = load i64, ptr %t7733
  ret i64 %r7734
L7735:
  store i64 0, ptr %t7724
  br label %L7727
L7727:
  %r7736 = load i64, ptr %t7542
  store i64 %r7736, ptr %t7737
  %r7738 = load i64, ptr %t7737
  %r7739 = load i64, ptr %t7713
  store i64 %r7739, ptr %t7740
  %r7741 = load i64, ptr %t7740
  %r7742 = call i64 @rt_poke(i64 %r7738,i64 %r7741)
  store i64 %r7742, ptr %t7743
  %r7744 = load i64, ptr %t7542
  store i64 %r7744, ptr %t7745
  %r7746 = load i64, ptr %t7745
  ret i64 %r7746
}
define i64 @rt_task_join(i64 %a151) {
entry:
  %t7747 = alloca i64
  %t7749 = alloca i64
  %t7752 = alloca i64
  %t7756 = alloca i64
  %t7758 = alloca i64
  %t7760 = alloca i64
  %t7761 = alloca i64
  %t7766 = alloca i64
  %t7774 = alloca i64
  %t7776 = alloca i64
  %t7778 = alloca i64
  %t7769 = alloca i64
  %t7782 = alloca i64
  %t7783 = alloca i64
  %t7787 = alloca i64
  %t7790 = alloca i64
  %t7792 = alloca i64
  %t7794 = alloca i64
  %t7795 = alloca i64
  %t7799 = alloca i64
  %t7802 = alloca i64
  %t7803 = alloca i64
  %t7808 = alloca i64
  %t7816 = alloca i64
  %t7817 = alloca i64
  %t7821 = alloca i64
  %t7824 = alloca i64
  %t7811 = alloca i64
  %t7828 = alloca i64
  %t7832 = alloca i64
  store i64 %a151, ptr %t7747
  %r7748 = load i64, ptr %t7747
  store i64 %r7748, ptr %t7749
  %r7750 = load i64, ptr %t7749
  %r7751 = call i64 @rt_peek(i64 %r7750)
  store i64 %r7751, ptr %t7752
  %r7753 = load i64, ptr %t7752
  %r7754 = load i64, ptr %t7752
  %r7755 = call i64 @tr_thread_join(i64 %r7754)
  store i64 %r7755, ptr %t7756
  %r7757 = load i64, ptr %t7756
  store i64 %r7757, ptr %t7758
  %r7759 = load i64, ptr %t7758
  store i64 %r7759, ptr %t7760
  store i64 0, ptr %t7761
  %r7762 = load i64, ptr %t7760
  %r7763 = load i64, ptr %t7761
  %r7764 = icmp eq i64 %r7762, %r7763
  %r7765 = zext i1 %r7764 to i64
  store i64 %r7765, ptr %t7766
  %r7767 = load i64, ptr %t7766
  %r7768 = icmp ne i64 %r7767, 0
  store i64 zeroinitializer, ptr %t7769
  br i1 %r7768, label %L7770, label %L7772
L7770:
  %r7773 = call i64 @rt_m_prefix()
  store i64 %r7773, ptr %t7774
  %r7775 = call i64 @rt_m_task_join()
  store i64 %r7775, ptr %t7776
  %r7777 = call i64 @rt_task_fail()
  store i64 %r7777, ptr %t7778
  %r7779 = load i64, ptr %t7778
  ret i64 %r7779
L7780:
  store i64 0, ptr %t7769
  br label %L7772
L7772:
  %r7781 = load i64, ptr %t7747
  store i64 %r7781, ptr %t7782
  store i64 16, ptr %t7783
  %r7784 = load i64, ptr %t7782
  %r7785 = load i64, ptr %t7783
  %r7786 = call i64 @rt_wadd(i64 %r7784, i64 %r7785, i64 7)
  store i64 %r7786, ptr %t7787
  %r7788 = load i64, ptr %t7787
  %r7789 = call i64 @rt_peek(i64 %r7788)
  store i64 %r7789, ptr %t7790
  %r7791 = load i64, ptr %t7790
  store i64 %r7791, ptr %t7792
  %r7793 = load i64, ptr %t7747
  store i64 %r7793, ptr %t7794
  store i64 8, ptr %t7795
  %r7796 = load i64, ptr %t7794
  %r7797 = load i64, ptr %t7795
  %r7798 = call i64 @rt_wadd(i64 %r7796, i64 %r7797, i64 7)
  store i64 %r7798, ptr %t7799
  %r7800 = load i64, ptr %t7799
  %r7801 = call i64 @rt_peek(i64 %r7800)
  store i64 %r7801, ptr %t7802
  store i64 0, ptr %t7803
  %r7804 = load i64, ptr %t7802
  %r7805 = load i64, ptr %t7803
  %r7806 = icmp ne i64 %r7804, %r7805
  %r7807 = zext i1 %r7806 to i64
  store i64 %r7807, ptr %t7808
  %r7809 = load i64, ptr %t7808
  %r7810 = icmp ne i64 %r7809, 0
  store i64 zeroinitializer, ptr %t7811
  br i1 %r7810, label %L7812, label %L7814
L7812:
  %r7815 = load i64, ptr %t7747
  store i64 %r7815, ptr %t7816
  store i64 8, ptr %t7817
  %r7818 = load i64, ptr %t7816
  %r7819 = load i64, ptr %t7817
  %r7820 = call i64 @rt_wadd(i64 %r7818, i64 %r7819, i64 7)
  store i64 %r7820, ptr %t7821
  %r7822 = load i64, ptr %t7821
  %r7823 = call i64 @rt_peek(i64 %r7822)
  store i64 %r7823, ptr %t7824
  %r7825 = load i64, ptr %t7824
  %r7826 = load i64, ptr %t7824
  call void @free(i64 %r7826)
  store i64 0, ptr %t7811
  br label %L7814
L7814:
  %r7827 = load i64, ptr %t7747
  store i64 %r7827, ptr %t7828
  %r7829 = load i64, ptr %t7828
  %r7830 = load i64, ptr %t7828
  call void @free(i64 %r7830)
  %r7831 = load i64, ptr %t7792
  store i64 %r7831, ptr %t7832
  %r7833 = load i64, ptr %t7832
  ret i64 %r7833
}
define i64 @rt_task_cancel(i64 %a152) {
entry:
  %t7834 = alloca i64
  %t7836 = alloca i64
  %t7838 = alloca i64
  %t7839 = alloca i64
  %t7843 = alloca i64
  %t7845 = alloca i64
  %t7848 = alloca i64
  %t7850 = alloca i64
  %t7852 = alloca i64
  %t7855 = alloca i64
  %t7856 = alloca i64
  store i64 %a152, ptr %t7834
  %r7835 = call i64 @rt_lock()
  store i64 %r7835, ptr %t7836
  %r7837 = load i64, ptr %t7834
  store i64 %r7837, ptr %t7838
  store i64 24, ptr %t7839
  %r7840 = load i64, ptr %t7838
  %r7841 = load i64, ptr %t7839
  %r7842 = call i64 @rt_wadd(i64 %r7840, i64 %r7841, i64 7)
  store i64 %r7842, ptr %t7843
  %r7844 = load i64, ptr %t7843
  store i64 1, ptr %t7845
  %r7846 = load i64, ptr %t7845
  %r7847 = call i64 @rt_poke(i64 %r7844,i64 %r7846)
  store i64 %r7847, ptr %t7848
  %r7849 = call i64 @rt_unlock()
  store i64 %r7849, ptr %t7850
  %r7851 = load i64, ptr %t7834
  store i64 %r7851, ptr %t7852
  %r7853 = load i64, ptr %t7852
  %r7854 = call i64 @rt_task_join(i64 %r7853)
  store i64 %r7854, ptr %t7855
  store i64 0, ptr %t7856
  %r7857 = load i64, ptr %t7856
  ret i64 %r7857
}
define i64 @rt_task_cancelled() {
entry:
  %t7858 = alloca i64
  %t7861 = alloca i64
  %t7863 = alloca i64
  %t7865 = alloca i64
  %t7866 = alloca i64
  %t7871 = alloca i64
  %t7878 = alloca i64
  %t7874 = alloca i64
  %t7882 = alloca i64
  %t7884 = alloca i64
  %t7885 = alloca i64
  %t7889 = alloca i64
  %t7892 = alloca i64
  %t7894 = alloca i64
  %t7896 = alloca i64
  %t7898 = alloca i64
  %t7899 = alloca i64
  %t7904 = alloca i64
  %t7911 = alloca i64
  %t7907 = alloca i64
  %t7914 = alloca i64
  store i64 14, ptr %t7858
  %r7859 = load i64, ptr %t7858
  %r7860 = call i64 @rt_st(i64 %r7859)
  store i64 %r7860, ptr %t7861
  %r7862 = load i64, ptr %t7861
  store i64 %r7862, ptr %t7863
  %r7864 = load i64, ptr %t7863
  store i64 %r7864, ptr %t7865
  store i64 0, ptr %t7866
  %r7867 = load i64, ptr %t7865
  %r7868 = load i64, ptr %t7866
  %r7869 = icmp eq i64 %r7867, %r7868
  %r7870 = zext i1 %r7869 to i64
  store i64 %r7870, ptr %t7871
  %r7872 = load i64, ptr %t7871
  %r7873 = icmp ne i64 %r7872, 0
  store i64 zeroinitializer, ptr %t7874
  br i1 %r7873, label %L7875, label %L7877
L7875:
  store i64 0, ptr %t7878
  %r7879 = load i64, ptr %t7878
  ret i64 %r7879
L7880:
  store i64 0, ptr %t7874
  br label %L7877
L7877:
  %r7881 = call i64 @rt_lock()
  store i64 %r7881, ptr %t7882
  %r7883 = load i64, ptr %t7863
  store i64 %r7883, ptr %t7884
  store i64 24, ptr %t7885
  %r7886 = load i64, ptr %t7884
  %r7887 = load i64, ptr %t7885
  %r7888 = call i64 @rt_wadd(i64 %r7886, i64 %r7887, i64 7)
  store i64 %r7888, ptr %t7889
  %r7890 = load i64, ptr %t7889
  %r7891 = call i64 @rt_peek(i64 %r7890)
  store i64 %r7891, ptr %t7892
  %r7893 = load i64, ptr %t7892
  store i64 %r7893, ptr %t7894
  %r7895 = call i64 @rt_unlock()
  store i64 %r7895, ptr %t7896
  %r7897 = load i64, ptr %t7894
  store i64 %r7897, ptr %t7898
  store i64 0, ptr %t7899
  %r7900 = load i64, ptr %t7898
  %r7901 = load i64, ptr %t7899
  %r7902 = icmp ne i64 %r7900, %r7901
  %r7903 = zext i1 %r7902 to i64
  store i64 %r7903, ptr %t7904
  %r7905 = load i64, ptr %t7904
  %r7906 = icmp ne i64 %r7905, 0
  store i64 zeroinitializer, ptr %t7907
  br i1 %r7906, label %L7908, label %L7910
L7908:
  store i64 1, ptr %t7911
  %r7912 = load i64, ptr %t7911
  ret i64 %r7912
L7913:
  store i64 0, ptr %t7907
  br label %L7910
L7910:
  store i64 0, ptr %t7914
  %r7915 = load i64, ptr %t7914
  ret i64 %r7915
}
define i64 @rt_task_enter(i64 %a153) {
entry:
  %t7916 = alloca i64
  %t7917 = alloca i64
  %t7920 = alloca i64
  %t7923 = alloca i64
  %t7924 = alloca i64
  store i64 %a153, ptr %t7916
  store i64 14, ptr %t7917
  %r7918 = load i64, ptr %t7917
  %r7919 = load i64, ptr %t7916
  store i64 %r7919, ptr %t7920
  %r7921 = load i64, ptr %t7920
  %r7922 = call i64 @rt_set_st(i64 %r7918,i64 %r7921)
  store i64 %r7922, ptr %t7923
  store i64 0, ptr %t7924
  %r7925 = load i64, ptr %t7924
  ret i64 %r7925
}
define i64 @rt_task_cells(i64 %a154) {
entry:
  %t7926 = alloca i64
  %t7928 = alloca i64
  %t7929 = alloca i64
  %t7933 = alloca i64
  %t7936 = alloca i64
  store i64 %a154, ptr %t7926
  %r7927 = load i64, ptr %t7926
  store i64 %r7927, ptr %t7928
  store i64 8, ptr %t7929
  %r7930 = load i64, ptr %t7928
  %r7931 = load i64, ptr %t7929
  %r7932 = call i64 @rt_wadd(i64 %r7930, i64 %r7931, i64 7)
  store i64 %r7932, ptr %t7933
  %r7934 = load i64, ptr %t7933
  %r7935 = call i64 @rt_peek(i64 %r7934)
  store i64 %r7935, ptr %t7936
  %r7937 = load i64, ptr %t7936
  ret i64 %r7937
}
define i64 @rt_task_leave(i64 %a155,i64 %a156) {
entry:
  %t7938 = alloca i64
  %t7939 = alloca i64
  %t7941 = alloca i64
  %t7942 = alloca i64
  %t7946 = alloca i64
  %t7949 = alloca i64
  %t7952 = alloca i64
  %t7953 = alloca i64
  %t7956 = alloca i64
  %t7957 = alloca i64
  %t7962 = alloca i64
  %t7964 = alloca i64
  %t7969 = alloca i64
  %t7972 = alloca i64
  %t7973 = alloca i64
  %t7978 = alloca i64
  %t7980 = alloca i64
  %t7985 = alloca i64
  %t7988 = alloca i64
  %t7989 = alloca i64
  %t7994 = alloca i64
  %t7997 = alloca i64
  %t8002 = alloca i64
  %t8005 = alloca i64
  %t8006 = alloca i64
  %t8011 = alloca i64
  %t8021 = alloca i64
  %t8022 = alloca i64
  %t8025 = alloca i64
  %t8028 = alloca i64
  %t8030 = alloca i64
  %t8031 = alloca i64
  %t8034 = alloca i64
  %t8037 = alloca i64
  %t8039 = alloca i64
  %t8040 = alloca i64
  %t8043 = alloca i64
  %t8046 = alloca i64
  %t8047 = alloca i64
  %t8050 = alloca i64
  %t8016 = alloca i64
  %t8051 = alloca i64
  %t8054 = alloca i64
  %t8055 = alloca i64
  %t8060 = alloca i64
  %t8067 = alloca i64
  %t8070 = alloca i64
  %t8063 = alloca i64
  %t8073 = alloca i64
  %t8076 = alloca i64
  %t8077 = alloca i64
  %t8082 = alloca i64
  %t8089 = alloca i64
  %t8092 = alloca i64
  %t8085 = alloca i64
  %t8095 = alloca i64
  %t8097 = alloca i64
  %t8100 = alloca i64
  %t8101 = alloca i64
  %t8103 = alloca i64
  %t8106 = alloca i64
  %t8107 = alloca i64
  store i64 %a155, ptr %t7938
  store i64 %a156, ptr %t7939
  %r7940 = load i64, ptr %t7938
  store i64 %r7940, ptr %t7941
  store i64 16, ptr %t7942
  %r7943 = load i64, ptr %t7941
  %r7944 = load i64, ptr %t7942
  %r7945 = call i64 @rt_wadd(i64 %r7943, i64 %r7944, i64 7)
  store i64 %r7945, ptr %t7946
  %r7947 = load i64, ptr %t7946
  %r7948 = load i64, ptr %t7939
  store i64 %r7948, ptr %t7949
  %r7950 = load i64, ptr %t7949
  %r7951 = call i64 @rt_poke(i64 %r7947,i64 %r7950)
  store i64 %r7951, ptr %t7952
  store i64 3, ptr %t7953
  %r7954 = load i64, ptr %t7953
  %r7955 = call i64 @rt_shared(i64 %r7954)
  store i64 %r7955, ptr %t7956
  store i64 0, ptr %t7957
  %r7958 = load i64, ptr %t7956
  %r7959 = load i64, ptr %t7957
  %r7960 = icmp ne i64 %r7958, %r7959
  %r7961 = zext i1 %r7960 to i64
  store i64 %r7961, ptr %t7962
  %r7963 = load i64, ptr %t7962
  store i64 %r7963, ptr %t7964
  %r7965 = load i64, ptr %t7964
  %r7966 = icmp ne i64 %r7965, 0
  br i1 %r7966, label %L7967, label %L7968
L7967:
  store i64 4, ptr %t7969
  %r7970 = load i64, ptr %t7969
  %r7971 = call i64 @rt_st(i64 %r7970)
  store i64 %r7971, ptr %t7972
  store i64 0, ptr %t7973
  %r7974 = load i64, ptr %t7972
  %r7975 = load i64, ptr %t7973
  %r7976 = icmp ne i64 %r7974, %r7975
  %r7977 = zext i1 %r7976 to i64
  store i64 %r7977, ptr %t7978
  %r7979 = load i64, ptr %t7978
  store i64 %r7979, ptr %t7980
  %r7981 = load i64, ptr %t7980
  %r7982 = icmp ne i64 %r7981, 0
  br i1 %r7982, label %L7984, label %L7983
L7983:
  store i64 9, ptr %t7985
  %r7986 = load i64, ptr %t7985
  %r7987 = call i64 @rt_st(i64 %r7986)
  store i64 %r7987, ptr %t7988
  store i64 0, ptr %t7989
  %r7990 = load i64, ptr %t7988
  %r7991 = load i64, ptr %t7989
  %r7992 = icmp ne i64 %r7990, %r7991
  %r7993 = zext i1 %r7992 to i64
  store i64 %r7993, ptr %t7994
  %r7995 = load i64, ptr %t7994
  store i64 %r7995, ptr %t7980
  br label %L7984
L7984:
  %r7996 = load i64, ptr %t7980
  store i64 %r7996, ptr %t7997
  %r7998 = load i64, ptr %t7997
  %r7999 = icmp ne i64 %r7998, 0
  br i1 %r7999, label %L8001, label %L8000
L8000:
  store i64 10, ptr %t8002
  %r8003 = load i64, ptr %t8002
  %r8004 = call i64 @rt_st(i64 %r8003)
  store i64 %r8004, ptr %t8005
  store i64 0, ptr %t8006
  %r8007 = load i64, ptr %t8005
  %r8008 = load i64, ptr %t8006
  %r8009 = icmp ne i64 %r8007, %r8008
  %r8010 = zext i1 %r8009 to i64
  store i64 %r8010, ptr %t8011
  %r8012 = load i64, ptr %t8011
  store i64 %r8012, ptr %t7997
  br label %L8001
L8001:
  %r8013 = load i64, ptr %t7997
  store i64 %r8013, ptr %t7964
  br label %L7968
L7968:
  %r8014 = load i64, ptr %t7964
  %r8015 = icmp ne i64 %r8014, 0
  store i64 zeroinitializer, ptr %t8016
  br i1 %r8015, label %L8017, label %L8019
L8017:
  %r8020 = call i64 @rt_m_task_leak()
  store i64 %r8020, ptr %t8021
  store i64 4, ptr %t8022
  %r8023 = load i64, ptr %t8022
  %r8024 = call i64 @rt_st(i64 %r8023)
  store i64 %r8024, ptr %t8025
  %r8026 = load i64, ptr %t8025
  %r8027 = call i64 @rt_err_int(i64 %r8026)
  store i64 %r8027, ptr %t8028
  %r8029 = call i64 @rt_m_stats_b()
  store i64 %r8029, ptr %t8030
  store i64 9, ptr %t8031
  %r8032 = load i64, ptr %t8031
  %r8033 = call i64 @rt_st(i64 %r8032)
  store i64 %r8033, ptr %t8034
  %r8035 = load i64, ptr %t8034
  %r8036 = call i64 @rt_err_int(i64 %r8035)
  store i64 %r8036, ptr %t8037
  %r8038 = call i64 @rt_m_stats_c()
  store i64 %r8038, ptr %t8039
  store i64 10, ptr %t8040
  %r8041 = load i64, ptr %t8040
  %r8042 = call i64 @rt_st(i64 %r8041)
  store i64 %r8042, ptr %t8043
  %r8044 = load i64, ptr %t8043
  %r8045 = call i64 @rt_err_int(i64 %r8044)
  store i64 %r8045, ptr %t8046
  store i64 10, ptr %t8047
  %r8048 = load i64, ptr %t8047
  %r8049 = call i64 @rt_err(i64 %r8048)
  store i64 %r8049, ptr %t8050
  store i64 0, ptr %t8016
  br label %L8019
L8019:
  store i64 0, ptr %t8051
  %r8052 = load i64, ptr %t8051
  %r8053 = call i64 @rt_st(i64 %r8052)
  store i64 %r8053, ptr %t8054
  store i64 0, ptr %t8055
  %r8056 = load i64, ptr %t8054
  %r8057 = load i64, ptr %t8055
  %r8058 = icmp ne i64 %r8056, %r8057
  %r8059 = zext i1 %r8058 to i64
  store i64 %r8059, ptr %t8060
  %r8061 = load i64, ptr %t8060
  %r8062 = icmp ne i64 %r8061, 0
  store i64 zeroinitializer, ptr %t8063
  br i1 %r8062, label %L8064, label %L8066
L8064:
  store i64 0, ptr %t8067
  %r8068 = load i64, ptr %t8067
  %r8069 = call i64 @rt_st(i64 %r8068)
  store i64 %r8069, ptr %t8070
  %r8071 = load i64, ptr %t8070
  %r8072 = load i64, ptr %t8070
  call void @free(i64 %r8072)
  store i64 0, ptr %t8063
  br label %L8066
L8066:
  store i64 5, ptr %t8073
  %r8074 = load i64, ptr %t8073
  %r8075 = call i64 @rt_st(i64 %r8074)
  store i64 %r8075, ptr %t8076
  store i64 0, ptr %t8077
  %r8078 = load i64, ptr %t8076
  %r8079 = load i64, ptr %t8077
  %r8080 = icmp ne i64 %r8078, %r8079
  %r8081 = zext i1 %r8080 to i64
  store i64 %r8081, ptr %t8082
  %r8083 = load i64, ptr %t8082
  %r8084 = icmp ne i64 %r8083, 0
  store i64 zeroinitializer, ptr %t8085
  br i1 %r8084, label %L8086, label %L8088
L8086:
  store i64 5, ptr %t8089
  %r8090 = load i64, ptr %t8089
  %r8091 = call i64 @rt_st(i64 %r8090)
  store i64 %r8091, ptr %t8092
  %r8093 = load i64, ptr %t8092
  %r8094 = load i64, ptr %t8092
  call void @free(i64 %r8094)
  store i64 0, ptr %t8085
  br label %L8088
L8088:
  store i64 0, ptr %t8095
  %r8096 = load i64, ptr %t8095
  store i64 0, ptr %t8097
  %r8098 = load i64, ptr %t8097
  %r8099 = call i64 @rt_set_st(i64 %r8096,i64 %r8098)
  store i64 %r8099, ptr %t8100
  store i64 5, ptr %t8101
  %r8102 = load i64, ptr %t8101
  store i64 0, ptr %t8103
  %r8104 = load i64, ptr %t8103
  %r8105 = call i64 @rt_set_st(i64 %r8102,i64 %r8104)
  store i64 %r8105, ptr %t8106
  store i64 0, ptr %t8107
  %r8108 = load i64, ptr %t8107
  ret i64 %r8108
}
define i64 @rt_task_emit(i64 %a157,i64 %a158) {
entry:
  %t8109 = alloca i64
  %t8110 = alloca i64
  %t8112 = alloca i64
  %t8113 = alloca i64
  %t8117 = alloca i64
  %t8119 = alloca i64
  %t8121 = alloca i64
  %t8122 = alloca i64
  %t8127 = alloca i64
  %t8135 = alloca i64
  %t8137 = alloca i64
  %t8139 = alloca i64
  %t8130 = alloca i64
  %t8143 = alloca i64
  %t8146 = alloca i64
  %t8149 = alloca i64
  %t8151 = alloca i64
  %t8152 = alloca i64
  %t8156 = alloca i64
  %t8159 = alloca i64
  %t8162 = alloca i64
  %t8164 = alloca i64
  %t8165 = alloca i64
  %t8169 = alloca i64
  %t8171 = alloca i64
  %t8174 = alloca i64
  %t8176 = alloca i64
  %t8177 = alloca i64
  %t8180 = alloca i64
  %t8181 = alloca i64
  %t8186 = alloca i64
  %t8193 = alloca i64
  %t8196 = alloca i64
  %t8199 = alloca i64
  %t8200 = alloca i64
  %t8203 = alloca i64
  %t8204 = alloca i64
  %t8208 = alloca i64
  %t8211 = alloca i64
  %t8214 = alloca i64
  %t8189 = alloca i64
  %t8215 = alloca i64
  %t8218 = alloca i64
  %t8221 = alloca i64
  %t8223 = alloca i64
  %t8224 = alloca i64
  store i64 %a157, ptr %t8109
  store i64 %a158, ptr %t8110
  %r8111 = call i64 @rt_task_ready()
  store i64 %r8111, ptr %t8112
  store i64 24, ptr %t8113
  %r8114 = load i64, ptr %t8113
  %r8115 = load i64, ptr %t8113
  %r8116 = call i64 @malloc(i64 %r8115)
  store i64 %r8116, ptr %t8117
  %r8118 = load i64, ptr %t8117
  store i64 %r8118, ptr %t8119
  %r8120 = load i64, ptr %t8119
  store i64 %r8120, ptr %t8121
  store i64 0, ptr %t8122
  %r8123 = load i64, ptr %t8121
  %r8124 = load i64, ptr %t8122
  %r8125 = icmp eq i64 %r8123, %r8124
  %r8126 = zext i1 %r8125 to i64
  store i64 %r8126, ptr %t8127
  %r8128 = load i64, ptr %t8127
  %r8129 = icmp ne i64 %r8128, 0
  store i64 zeroinitializer, ptr %t8130
  br i1 %r8129, label %L8131, label %L8133
L8131:
  %r8134 = call i64 @rt_m_prefix()
  store i64 %r8134, ptr %t8135
  %r8136 = call i64 @rt_m_sig_alloc()
  store i64 %r8136, ptr %t8137
  %r8138 = call i64 @rt_task_fail()
  store i64 %r8138, ptr %t8139
  %r8140 = load i64, ptr %t8139
  ret i64 %r8140
L8141:
  store i64 0, ptr %t8130
  br label %L8133
L8133:
  %r8142 = load i64, ptr %t8119
  store i64 %r8142, ptr %t8143
  %r8144 = load i64, ptr %t8143
  %r8145 = load i64, ptr %t8109
  store i64 %r8145, ptr %t8146
  %r8147 = load i64, ptr %t8146
  %r8148 = call i64 @rt_poke(i64 %r8144,i64 %r8147)
  store i64 %r8148, ptr %t8149
  %r8150 = load i64, ptr %t8119
  store i64 %r8150, ptr %t8151
  store i64 8, ptr %t8152
  %r8153 = load i64, ptr %t8151
  %r8154 = load i64, ptr %t8152
  %r8155 = call i64 @rt_wadd(i64 %r8153, i64 %r8154, i64 7)
  store i64 %r8155, ptr %t8156
  %r8157 = load i64, ptr %t8156
  %r8158 = load i64, ptr %t8110
  store i64 %r8158, ptr %t8159
  %r8160 = load i64, ptr %t8159
  %r8161 = call i64 @rt_poke(i64 %r8157,i64 %r8160)
  store i64 %r8161, ptr %t8162
  %r8163 = load i64, ptr %t8119
  store i64 %r8163, ptr %t8164
  store i64 16, ptr %t8165
  %r8166 = load i64, ptr %t8164
  %r8167 = load i64, ptr %t8165
  %r8168 = call i64 @rt_wadd(i64 %r8166, i64 %r8167, i64 7)
  store i64 %r8168, ptr %t8169
  %r8170 = load i64, ptr %t8169
  store i64 0, ptr %t8171
  %r8172 = load i64, ptr %t8171
  %r8173 = call i64 @rt_poke(i64 %r8170,i64 %r8172)
  store i64 %r8173, ptr %t8174
  %r8175 = call i64 @rt_lock()
  store i64 %r8175, ptr %t8176
  store i64 1, ptr %t8177
  %r8178 = load i64, ptr %t8177
  %r8179 = call i64 @rt_shared(i64 %r8178)
  store i64 %r8179, ptr %t8180
  store i64 0, ptr %t8181
  %r8182 = load i64, ptr %t8180
  %r8183 = load i64, ptr %t8181
  %r8184 = icmp eq i64 %r8182, %r8183
  %r8185 = zext i1 %r8184 to i64
  store i64 %r8185, ptr %t8186
  %r8187 = load i64, ptr %t8186
  %r8188 = icmp ne i64 %r8187, 0
  store i64 zeroinitializer, ptr %t8189
  br i1 %r8188, label %L8190, label %L8191
L8190:
  store i64 0, ptr %t8193
  %r8194 = load i64, ptr %t8193
  %r8195 = load i64, ptr %t8119
  store i64 %r8195, ptr %t8196
  %r8197 = load i64, ptr %t8196
  %r8198 = call i64 @rt_set_shared(i64 %r8194,i64 %r8197)
  store i64 %r8198, ptr %t8199
  store i64 0, ptr %t8189
  br label %L8192
L8191:
  store i64 1, ptr %t8200
  %r8201 = load i64, ptr %t8200
  %r8202 = call i64 @rt_shared(i64 %r8201)
  store i64 %r8202, ptr %t8203
  store i64 16, ptr %t8204
  %r8205 = load i64, ptr %t8203
  %r8206 = load i64, ptr %t8204
  %r8207 = call i64 @rt_wadd(i64 %r8205, i64 %r8206, i64 7)
  store i64 %r8207, ptr %t8208
  %r8209 = load i64, ptr %t8208
  %r8210 = load i64, ptr %t8119
  store i64 %r8210, ptr %t8211
  %r8212 = load i64, ptr %t8211
  %r8213 = call i64 @rt_poke(i64 %r8209,i64 %r8212)
  store i64 %r8213, ptr %t8214
  store i64 0, ptr %t8189
  br label %L8192
L8192:
  store i64 1, ptr %t8215
  %r8216 = load i64, ptr %t8215
  %r8217 = load i64, ptr %t8119
  store i64 %r8217, ptr %t8218
  %r8219 = load i64, ptr %t8218
  %r8220 = call i64 @rt_set_shared(i64 %r8216,i64 %r8219)
  store i64 %r8220, ptr %t8221
  call void @tr_wake()
  %r8222 = call i64 @rt_unlock()
  store i64 %r8222, ptr %t8223
  store i64 0, ptr %t8224
  %r8225 = load i64, ptr %t8224
  ret i64 %r8225
}
define i64 @rt_task_listen(i64 %a159) {
entry:
  %t8226 = alloca i64
  %t8228 = alloca i64
  %t8230 = alloca i64
  %t8233 = alloca i64
  %t8235 = alloca i64
  %t8236 = alloca i64
  %t8239 = alloca i64
  %t8241 = alloca i64
  %t8246 = alloca i64
  %t8247 = alloca i64
  %t8252 = alloca i64
  %t8256 = alloca i64
  %t8259 = alloca i64
  %t8261 = alloca i64
  %t8266 = alloca i64
  %t8274 = alloca i64
  %t8275 = alloca i64
  %t8280 = alloca i64
  %t8287 = alloca i64
  %t8290 = alloca i64
  %t8291 = alloca i64
  %t8295 = alloca i64
  %t8298 = alloca i64
  %t8301 = alloca i64
  %t8303 = alloca i64
  %t8304 = alloca i64
  %t8308 = alloca i64
  %t8311 = alloca i64
  %t8312 = alloca i64
  %t8316 = alloca i64
  %t8319 = alloca i64
  %t8322 = alloca i64
  %t8283 = alloca i64
  %t8323 = alloca i64
  %t8326 = alloca i64
  %t8328 = alloca i64
  %t8333 = alloca i64
  %t8340 = alloca i64
  %t8343 = alloca i64
  %t8346 = alloca i64
  %t8336 = alloca i64
  %t8348 = alloca i64
  %t8349 = alloca i64
  %t8353 = alloca i64
  %t8356 = alloca i64
  %t8358 = alloca i64
  %t8360 = alloca i64
  %t8364 = alloca i64
  %t8366 = alloca i64
  %t8269 = alloca i64
  %t8370 = alloca i64
  %t8373 = alloca i64
  %t8374 = alloca i64
  %t8378 = alloca i64
  %t8381 = alloca i64
  %t8384 = alloca i64
  %t8386 = alloca i64
  %t8388 = alloca i64
  %t8389 = alloca i64
  %t8394 = alloca i64
  %t8402 = alloca i64
  %t8404 = alloca i64
  %t8406 = alloca i64
  %t8408 = alloca i64
  %t8397 = alloca i64
  store i64 %a159, ptr %t8226
  %r8227 = call i64 @rt_task_ready()
  store i64 %r8227, ptr %t8228
  %r8229 = call i64 @rt_lock()
  store i64 %r8229, ptr %t8230
  br label %L8231
L8231:
  store i64 0, ptr %t8233
  %r8234 = load i64, ptr %t8233
  store i64 %r8234, ptr %t8235
  store i64 0, ptr %t8236
  %r8237 = load i64, ptr %t8236
  %r8238 = call i64 @rt_shared(i64 %r8237)
  store i64 %r8238, ptr %t8239
  %r8240 = load i64, ptr %t8239
  store i64 %r8240, ptr %t8241
  br label %L8242
L8242:
  %r8245 = load i64, ptr %t8241
  store i64 %r8245, ptr %t8246
  store i64 0, ptr %t8247
  %r8248 = load i64, ptr %t8246
  %r8249 = load i64, ptr %t8247
  %r8250 = icmp ne i64 %r8248, %r8249
  %r8251 = zext i1 %r8250 to i64
  store i64 %r8251, ptr %t8252
  %r8253 = load i64, ptr %t8252
  %r8254 = icmp ne i64 %r8253, 0
  br i1 %r8254, label %L8243, label %L8244
L8243:
  %r8255 = load i64, ptr %t8241
  store i64 %r8255, ptr %t8256
  %r8257 = load i64, ptr %t8256
  %r8258 = call i64 @rt_peek(i64 %r8257)
  store i64 %r8258, ptr %t8259
  %r8260 = load i64, ptr %t8226
  store i64 %r8260, ptr %t8261
  %r8262 = load i64, ptr %t8259
  %r8263 = load i64, ptr %t8261
  %r8264 = icmp eq i64 %r8262, %r8263
  %r8265 = zext i1 %r8264 to i64
  store i64 %r8265, ptr %t8266
  %r8267 = load i64, ptr %t8266
  %r8268 = icmp ne i64 %r8267, 0
  store i64 zeroinitializer, ptr %t8269
  br i1 %r8268, label %L8270, label %L8272
L8270:
  %r8273 = load i64, ptr %t8235
  store i64 %r8273, ptr %t8274
  store i64 0, ptr %t8275
  %r8276 = load i64, ptr %t8274
  %r8277 = load i64, ptr %t8275
  %r8278 = icmp eq i64 %r8276, %r8277
  %r8279 = zext i1 %r8278 to i64
  store i64 %r8279, ptr %t8280
  %r8281 = load i64, ptr %t8280
  %r8282 = icmp ne i64 %r8281, 0
  store i64 zeroinitializer, ptr %t8283
  br i1 %r8282, label %L8284, label %L8285
L8284:
  store i64 0, ptr %t8287
  %r8288 = load i64, ptr %t8287
  %r8289 = load i64, ptr %t8241
  store i64 %r8289, ptr %t8290
  store i64 16, ptr %t8291
  %r8292 = load i64, ptr %t8290
  %r8293 = load i64, ptr %t8291
  %r8294 = call i64 @rt_wadd(i64 %r8292, i64 %r8293, i64 7)
  store i64 %r8294, ptr %t8295
  %r8296 = load i64, ptr %t8295
  %r8297 = call i64 @rt_peek(i64 %r8296)
  store i64 %r8297, ptr %t8298
  %r8299 = load i64, ptr %t8298
  %r8300 = call i64 @rt_set_shared(i64 %r8288,i64 %r8299)
  store i64 %r8300, ptr %t8301
  store i64 0, ptr %t8283
  br label %L8286
L8285:
  %r8302 = load i64, ptr %t8235
  store i64 %r8302, ptr %t8303
  store i64 16, ptr %t8304
  %r8305 = load i64, ptr %t8303
  %r8306 = load i64, ptr %t8304
  %r8307 = call i64 @rt_wadd(i64 %r8305, i64 %r8306, i64 7)
  store i64 %r8307, ptr %t8308
  %r8309 = load i64, ptr %t8308
  %r8310 = load i64, ptr %t8241
  store i64 %r8310, ptr %t8311
  store i64 16, ptr %t8312
  %r8313 = load i64, ptr %t8311
  %r8314 = load i64, ptr %t8312
  %r8315 = call i64 @rt_wadd(i64 %r8313, i64 %r8314, i64 7)
  store i64 %r8315, ptr %t8316
  %r8317 = load i64, ptr %t8316
  %r8318 = call i64 @rt_peek(i64 %r8317)
  store i64 %r8318, ptr %t8319
  %r8320 = load i64, ptr %t8319
  %r8321 = call i64 @rt_poke(i64 %r8309,i64 %r8320)
  store i64 %r8321, ptr %t8322
  store i64 0, ptr %t8283
  br label %L8286
L8286:
  store i64 1, ptr %t8323
  %r8324 = load i64, ptr %t8323
  %r8325 = call i64 @rt_shared(i64 %r8324)
  store i64 %r8325, ptr %t8326
  %r8327 = load i64, ptr %t8241
  store i64 %r8327, ptr %t8328
  %r8329 = load i64, ptr %t8326
  %r8330 = load i64, ptr %t8328
  %r8331 = icmp eq i64 %r8329, %r8330
  %r8332 = zext i1 %r8331 to i64
  store i64 %r8332, ptr %t8333
  %r8334 = load i64, ptr %t8333
  %r8335 = icmp ne i64 %r8334, 0
  store i64 zeroinitializer, ptr %t8336
  br i1 %r8335, label %L8337, label %L8339
L8337:
  store i64 1, ptr %t8340
  %r8341 = load i64, ptr %t8340
  %r8342 = load i64, ptr %t8235
  store i64 %r8342, ptr %t8343
  %r8344 = load i64, ptr %t8343
  %r8345 = call i64 @rt_set_shared(i64 %r8341,i64 %r8344)
  store i64 %r8345, ptr %t8346
  store i64 0, ptr %t8336
  br label %L8339
L8339:
  %r8347 = load i64, ptr %t8241
  store i64 %r8347, ptr %t8348
  store i64 8, ptr %t8349
  %r8350 = load i64, ptr %t8348
  %r8351 = load i64, ptr %t8349
  %r8352 = call i64 @rt_wadd(i64 %r8350, i64 %r8351, i64 7)
  store i64 %r8352, ptr %t8353
  %r8354 = load i64, ptr %t8353
  %r8355 = call i64 @rt_peek(i64 %r8354)
  store i64 %r8355, ptr %t8356
  %r8357 = load i64, ptr %t8356
  store i64 %r8357, ptr %t8358
  %r8359 = load i64, ptr %t8241
  store i64 %r8359, ptr %t8360
  %r8361 = load i64, ptr %t8360
  %r8362 = load i64, ptr %t8360
  call void @free(i64 %r8362)
  %r8363 = call i64 @rt_unlock()
  store i64 %r8363, ptr %t8364
  %r8365 = load i64, ptr %t8358
  store i64 %r8365, ptr %t8366
  %r8367 = load i64, ptr %t8366
  ret i64 %r8367
L8368:
  store i64 0, ptr %t8269
  br label %L8272
L8272:
  %r8369 = load i64, ptr %t8241
  store i64 %r8369, ptr %t8370
  %r8371 = load i64, ptr %t8370
  store i64 %r8371, ptr %t8235
  %r8372 = load i64, ptr %t8241
  store i64 %r8372, ptr %t8373
  store i64 16, ptr %t8374
  %r8375 = load i64, ptr %t8373
  %r8376 = load i64, ptr %t8374
  %r8377 = call i64 @rt_wadd(i64 %r8375, i64 %r8376, i64 7)
  store i64 %r8377, ptr %t8378
  %r8379 = load i64, ptr %t8378
  %r8380 = call i64 @rt_peek(i64 %r8379)
  store i64 %r8380, ptr %t8381
  %r8382 = load i64, ptr %t8381
  store i64 %r8382, ptr %t8241
  br label %L8242
L8244:
  %r8383 = call i64 @tr_wait()
  store i64 %r8383, ptr %t8384
  %r8385 = load i64, ptr %t8384
  store i64 %r8385, ptr %t8386
  %r8387 = load i64, ptr %t8386
  store i64 %r8387, ptr %t8388
  store i64 0, ptr %t8389
  %r8390 = load i64, ptr %t8388
  %r8391 = load i64, ptr %t8389
  %r8392 = icmp eq i64 %r8390, %r8391
  %r8393 = zext i1 %r8392 to i64
  store i64 %r8393, ptr %t8394
  %r8395 = load i64, ptr %t8394
  %r8396 = icmp ne i64 %r8395, 0
  store i64 zeroinitializer, ptr %t8397
  br i1 %r8396, label %L8398, label %L8400
L8398:
  %r8401 = call i64 @rt_unlock()
  store i64 %r8401, ptr %t8402
  %r8403 = call i64 @rt_m_prefix()
  store i64 %r8403, ptr %t8404
  %r8405 = call i64 @rt_m_sig_wait()
  store i64 %r8405, ptr %t8406
  %r8407 = call i64 @rt_task_fail()
  store i64 %r8407, ptr %t8408
  %r8409 = load i64, ptr %t8408
  ret i64 %r8409
L8410:
  store i64 0, ptr %t8397
  br label %L8400
L8400:
  br label %L8231
L8232:
  ret i64 0
}
@train_zero = private constant [1 x i64] zeroinitializer

