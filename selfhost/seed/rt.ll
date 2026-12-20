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
  store i64 114, ptr %t1168
  %r1169 = load i64, ptr %t1168
  %r1170 = call i64 @rt_err(i64 %r1169)
  store i64 %r1170, ptr %t1171
  store i64 97, ptr %t1172
  %r1173 = load i64, ptr %t1172
  %r1174 = call i64 @rt_err(i64 %r1173)
  store i64 %r1174, ptr %t1175
  store i64 110, ptr %t1176
  %r1177 = load i64, ptr %t1176
  %r1178 = call i64 @rt_err(i64 %r1177)
  store i64 %r1178, ptr %t1179
  store i64 103, ptr %t1180
  %r1181 = load i64, ptr %t1180
  %r1182 = call i64 @rt_err(i64 %r1181)
  store i64 %r1182, ptr %t1183
  store i64 101, ptr %t1184
  %r1185 = load i64, ptr %t1184
  %r1186 = call i64 @rt_err(i64 %r1185)
  store i64 %r1186, ptr %t1187
  ret i64 0
}
define i64 @rt_m_utf8() {
entry:
  %t1188 = alloca i64
  %t1191 = alloca i64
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
  store i64 105, ptr %t1188
  %r1189 = load i64, ptr %t1188
  %r1190 = call i64 @rt_err(i64 %r1189)
  store i64 %r1190, ptr %t1191
  store i64 110, ptr %t1192
  %r1193 = load i64, ptr %t1192
  %r1194 = call i64 @rt_err(i64 %r1193)
  store i64 %r1194, ptr %t1195
  store i64 118, ptr %t1196
  %r1197 = load i64, ptr %t1196
  %r1198 = call i64 @rt_err(i64 %r1197)
  store i64 %r1198, ptr %t1199
  store i64 97, ptr %t1200
  %r1201 = load i64, ptr %t1200
  %r1202 = call i64 @rt_err(i64 %r1201)
  store i64 %r1202, ptr %t1203
  store i64 108, ptr %t1204
  %r1205 = load i64, ptr %t1204
  %r1206 = call i64 @rt_err(i64 %r1205)
  store i64 %r1206, ptr %t1207
  store i64 105, ptr %t1208
  %r1209 = load i64, ptr %t1208
  %r1210 = call i64 @rt_err(i64 %r1209)
  store i64 %r1210, ptr %t1211
  store i64 100, ptr %t1212
  %r1213 = load i64, ptr %t1212
  %r1214 = call i64 @rt_err(i64 %r1213)
  store i64 %r1214, ptr %t1215
  store i64 32, ptr %t1216
  %r1217 = load i64, ptr %t1216
  %r1218 = call i64 @rt_err(i64 %r1217)
  store i64 %r1218, ptr %t1219
  store i64 85, ptr %t1220
  %r1221 = load i64, ptr %t1220
  %r1222 = call i64 @rt_err(i64 %r1221)
  store i64 %r1222, ptr %t1223
  store i64 84, ptr %t1224
  %r1225 = load i64, ptr %t1224
  %r1226 = call i64 @rt_err(i64 %r1225)
  store i64 %r1226, ptr %t1227
  store i64 70, ptr %t1228
  %r1229 = load i64, ptr %t1228
  %r1230 = call i64 @rt_err(i64 %r1229)
  store i64 %r1230, ptr %t1231
  store i64 45, ptr %t1232
  %r1233 = load i64, ptr %t1232
  %r1234 = call i64 @rt_err(i64 %r1233)
  store i64 %r1234, ptr %t1235
  store i64 56, ptr %t1236
  %r1237 = load i64, ptr %t1236
  %r1238 = call i64 @rt_err(i64 %r1237)
  store i64 %r1238, ptr %t1239
  store i64 32, ptr %t1240
  %r1241 = load i64, ptr %t1240
  %r1242 = call i64 @rt_err(i64 %r1241)
  store i64 %r1242, ptr %t1243
  store i64 98, ptr %t1244
  %r1245 = load i64, ptr %t1244
  %r1246 = call i64 @rt_err(i64 %r1245)
  store i64 %r1246, ptr %t1247
  store i64 111, ptr %t1248
  %r1249 = load i64, ptr %t1248
  %r1250 = call i64 @rt_err(i64 %r1249)
  store i64 %r1250, ptr %t1251
  store i64 117, ptr %t1252
  %r1253 = load i64, ptr %t1252
  %r1254 = call i64 @rt_err(i64 %r1253)
  store i64 %r1254, ptr %t1255
  store i64 110, ptr %t1256
  %r1257 = load i64, ptr %t1256
  %r1258 = call i64 @rt_err(i64 %r1257)
  store i64 %r1258, ptr %t1259
  store i64 100, ptr %t1260
  %r1261 = load i64, ptr %t1260
  %r1262 = call i64 @rt_err(i64 %r1261)
  store i64 %r1262, ptr %t1263
  store i64 97, ptr %t1264
  %r1265 = load i64, ptr %t1264
  %r1266 = call i64 @rt_err(i64 %r1265)
  store i64 %r1266, ptr %t1267
  store i64 114, ptr %t1268
  %r1269 = load i64, ptr %t1268
  %r1270 = call i64 @rt_err(i64 %r1269)
  store i64 %r1270, ptr %t1271
  store i64 121, ptr %t1272
  %r1273 = load i64, ptr %t1272
  %r1274 = call i64 @rt_err(i64 %r1273)
  store i64 %r1274, ptr %t1275
  ret i64 0
}
define i64 @rt_m_prefix() {
entry:
  %t1276 = alloca i64
  %t1279 = alloca i64
  %t1280 = alloca i64
  %t1285 = alloca i64
  %t1292 = alloca i64
  %t1294 = alloca i64
  %t1297 = alloca i64
  %t1288 = alloca i64
  %t1299 = alloca i64
  store i64 15, ptr %t1276
  %r1277 = load i64, ptr %t1276
  %r1278 = call i64 @rt_st(i64 %r1277)
  store i64 %r1278, ptr %t1279
  store i64 0, ptr %t1280
  %r1281 = load i64, ptr %t1279
  %r1282 = load i64, ptr %t1280
  %r1283 = icmp eq i64 %r1281, %r1282
  %r1284 = zext i1 %r1283 to i64
  store i64 %r1284, ptr %t1285
  %r1286 = load i64, ptr %t1285
  %r1287 = icmp ne i64 %r1286, 0
  store i64 zeroinitializer, ptr %t1288
  br i1 %r1287, label %L1289, label %L1291
L1289:
  store i64 15, ptr %t1292
  %r1293 = load i64, ptr %t1292
  store i64 1, ptr %t1294
  %r1295 = load i64, ptr %t1294
  %r1296 = call i64 @rt_set_st(i64 %r1293,i64 %r1295)
  store i64 %r1296, ptr %t1297
  call void @tr_panic_enter()
  store i64 0, ptr %t1288
  br label %L1291
L1291:
  %r1298 = call i64 @rt_m_prefix_text()
  store i64 %r1298, ptr %t1299
  ret i64 0
}
define i64 @rt_m_prefix_text() {
entry:
  %t1300 = alloca i64
  %t1303 = alloca i64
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
  store i64 116, ptr %t1300
  %r1301 = load i64, ptr %t1300
  %r1302 = call i64 @rt_err(i64 %r1301)
  store i64 %r1302, ptr %t1303
  store i64 114, ptr %t1304
  %r1305 = load i64, ptr %t1304
  %r1306 = call i64 @rt_err(i64 %r1305)
  store i64 %r1306, ptr %t1307
  store i64 97, ptr %t1308
  %r1309 = load i64, ptr %t1308
  %r1310 = call i64 @rt_err(i64 %r1309)
  store i64 %r1310, ptr %t1311
  store i64 105, ptr %t1312
  %r1313 = load i64, ptr %t1312
  %r1314 = call i64 @rt_err(i64 %r1313)
  store i64 %r1314, ptr %t1315
  store i64 110, ptr %t1316
  %r1317 = load i64, ptr %t1316
  %r1318 = call i64 @rt_err(i64 %r1317)
  store i64 %r1318, ptr %t1319
  store i64 58, ptr %t1320
  %r1321 = load i64, ptr %t1320
  %r1322 = call i64 @rt_err(i64 %r1321)
  store i64 %r1322, ptr %t1323
  store i64 32, ptr %t1324
  %r1325 = load i64, ptr %t1324
  %r1326 = call i64 @rt_err(i64 %r1325)
  store i64 %r1326, ptr %t1327
  store i64 112, ptr %t1328
  %r1329 = load i64, ptr %t1328
  %r1330 = call i64 @rt_err(i64 %r1329)
  store i64 %r1330, ptr %t1331
  store i64 97, ptr %t1332
  %r1333 = load i64, ptr %t1332
  %r1334 = call i64 @rt_err(i64 %r1333)
  store i64 %r1334, ptr %t1335
  store i64 110, ptr %t1336
  %r1337 = load i64, ptr %t1336
  %r1338 = call i64 @rt_err(i64 %r1337)
  store i64 %r1338, ptr %t1339
  store i64 105, ptr %t1340
  %r1341 = load i64, ptr %t1340
  %r1342 = call i64 @rt_err(i64 %r1341)
  store i64 %r1342, ptr %t1343
  store i64 99, ptr %t1344
  %r1345 = load i64, ptr %t1344
  %r1346 = call i64 @rt_err(i64 %r1345)
  store i64 %r1346, ptr %t1347
  store i64 58, ptr %t1348
  %r1349 = load i64, ptr %t1348
  %r1350 = call i64 @rt_err(i64 %r1349)
  store i64 %r1350, ptr %t1351
  store i64 32, ptr %t1352
  %r1353 = load i64, ptr %t1352
  %r1354 = call i64 @rt_err(i64 %r1353)
  store i64 %r1354, ptr %t1355
  ret i64 0
}
define i64 @rt_m_stats_a() {
entry:
  %t1356 = alloca i64
  %t1359 = alloca i64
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
  store i64 116, ptr %t1356
  %r1357 = load i64, ptr %t1356
  %r1358 = call i64 @rt_err(i64 %r1357)
  store i64 %r1358, ptr %t1359
  store i64 114, ptr %t1360
  %r1361 = load i64, ptr %t1360
  %r1362 = call i64 @rt_err(i64 %r1361)
  store i64 %r1362, ptr %t1363
  store i64 97, ptr %t1364
  %r1365 = load i64, ptr %t1364
  %r1366 = call i64 @rt_err(i64 %r1365)
  store i64 %r1366, ptr %t1367
  store i64 105, ptr %t1368
  %r1369 = load i64, ptr %t1368
  %r1370 = call i64 @rt_err(i64 %r1369)
  store i64 %r1370, ptr %t1371
  store i64 110, ptr %t1372
  %r1373 = load i64, ptr %t1372
  %r1374 = call i64 @rt_err(i64 %r1373)
  store i64 %r1374, ptr %t1375
  store i64 45, ptr %t1376
  %r1377 = load i64, ptr %t1376
  %r1378 = call i64 @rt_err(i64 %r1377)
  store i64 %r1378, ptr %t1379
  store i64 115, ptr %t1380
  %r1381 = load i64, ptr %t1380
  %r1382 = call i64 @rt_err(i64 %r1381)
  store i64 %r1382, ptr %t1383
  store i64 116, ptr %t1384
  %r1385 = load i64, ptr %t1384
  %r1386 = call i64 @rt_err(i64 %r1385)
  store i64 %r1386, ptr %t1387
  store i64 97, ptr %t1388
  %r1389 = load i64, ptr %t1388
  %r1390 = call i64 @rt_err(i64 %r1389)
  store i64 %r1390, ptr %t1391
  store i64 116, ptr %t1392
  %r1393 = load i64, ptr %t1392
  %r1394 = call i64 @rt_err(i64 %r1393)
  store i64 %r1394, ptr %t1395
  store i64 115, ptr %t1396
  %r1397 = load i64, ptr %t1396
  %r1398 = call i64 @rt_err(i64 %r1397)
  store i64 %r1398, ptr %t1399
  store i64 58, ptr %t1400
  %r1401 = load i64, ptr %t1400
  %r1402 = call i64 @rt_err(i64 %r1401)
  store i64 %r1402, ptr %t1403
  store i64 32, ptr %t1404
  %r1405 = load i64, ptr %t1404
  %r1406 = call i64 @rt_err(i64 %r1405)
  store i64 %r1406, ptr %t1407
  store i64 108, ptr %t1408
  %r1409 = load i64, ptr %t1408
  %r1410 = call i64 @rt_err(i64 %r1409)
  store i64 %r1410, ptr %t1411
  store i64 105, ptr %t1412
  %r1413 = load i64, ptr %t1412
  %r1414 = call i64 @rt_err(i64 %r1413)
  store i64 %r1414, ptr %t1415
  store i64 118, ptr %t1416
  %r1417 = load i64, ptr %t1416
  %r1418 = call i64 @rt_err(i64 %r1417)
  store i64 %r1418, ptr %t1419
  store i64 101, ptr %t1420
  %r1421 = load i64, ptr %t1420
  %r1422 = call i64 @rt_err(i64 %r1421)
  store i64 %r1422, ptr %t1423
  store i64 32, ptr %t1424
  %r1425 = load i64, ptr %t1424
  %r1426 = call i64 @rt_err(i64 %r1425)
  store i64 %r1426, ptr %t1427
  store i64 115, ptr %t1428
  %r1429 = load i64, ptr %t1428
  %r1430 = call i64 @rt_err(i64 %r1429)
  store i64 %r1430, ptr %t1431
  store i64 116, ptr %t1432
  %r1433 = load i64, ptr %t1432
  %r1434 = call i64 @rt_err(i64 %r1433)
  store i64 %r1434, ptr %t1435
  store i64 114, ptr %t1436
  %r1437 = load i64, ptr %t1436
  %r1438 = call i64 @rt_err(i64 %r1437)
  store i64 %r1438, ptr %t1439
  store i64 105, ptr %t1440
  %r1441 = load i64, ptr %t1440
  %r1442 = call i64 @rt_err(i64 %r1441)
  store i64 %r1442, ptr %t1443
  store i64 110, ptr %t1444
  %r1445 = load i64, ptr %t1444
  %r1446 = call i64 @rt_err(i64 %r1445)
  store i64 %r1446, ptr %t1447
  store i64 103, ptr %t1448
  %r1449 = load i64, ptr %t1448
  %r1450 = call i64 @rt_err(i64 %r1449)
  store i64 %r1450, ptr %t1451
  store i64 115, ptr %t1452
  %r1453 = load i64, ptr %t1452
  %r1454 = call i64 @rt_err(i64 %r1453)
  store i64 %r1454, ptr %t1455
  store i64 61, ptr %t1456
  %r1457 = load i64, ptr %t1456
  %r1458 = call i64 @rt_err(i64 %r1457)
  store i64 %r1458, ptr %t1459
  ret i64 0
}
define i64 @rt_m_stats_b() {
entry:
  %t1460 = alloca i64
  %t1463 = alloca i64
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
  store i64 32, ptr %t1460
  %r1461 = load i64, ptr %t1460
  %r1462 = call i64 @rt_err(i64 %r1461)
  store i64 %r1462, ptr %t1463
  store i64 118, ptr %t1464
  %r1465 = load i64, ptr %t1464
  %r1466 = call i64 @rt_err(i64 %r1465)
  store i64 %r1466, ptr %t1467
  store i64 101, ptr %t1468
  %r1469 = load i64, ptr %t1468
  %r1470 = call i64 @rt_err(i64 %r1469)
  store i64 %r1470, ptr %t1471
  store i64 99, ptr %t1472
  %r1473 = load i64, ptr %t1472
  %r1474 = call i64 @rt_err(i64 %r1473)
  store i64 %r1474, ptr %t1475
  store i64 115, ptr %t1476
  %r1477 = load i64, ptr %t1476
  %r1478 = call i64 @rt_err(i64 %r1477)
  store i64 %r1478, ptr %t1479
  store i64 61, ptr %t1480
  %r1481 = load i64, ptr %t1480
  %r1482 = call i64 @rt_err(i64 %r1481)
  store i64 %r1482, ptr %t1483
  ret i64 0
}
define i64 @rt_m_stats_c() {
entry:
  %t1484 = alloca i64
  %t1487 = alloca i64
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
  store i64 32, ptr %t1484
  %r1485 = load i64, ptr %t1484
  %r1486 = call i64 @rt_err(i64 %r1485)
  store i64 %r1486, ptr %t1487
  store i64 98, ptr %t1488
  %r1489 = load i64, ptr %t1488
  %r1490 = call i64 @rt_err(i64 %r1489)
  store i64 %r1490, ptr %t1491
  store i64 111, ptr %t1492
  %r1493 = load i64, ptr %t1492
  %r1494 = call i64 @rt_err(i64 %r1493)
  store i64 %r1494, ptr %t1495
  store i64 120, ptr %t1496
  %r1497 = load i64, ptr %t1496
  %r1498 = call i64 @rt_err(i64 %r1497)
  store i64 %r1498, ptr %t1499
  store i64 101, ptr %t1500
  %r1501 = load i64, ptr %t1500
  %r1502 = call i64 @rt_err(i64 %r1501)
  store i64 %r1502, ptr %t1503
  store i64 115, ptr %t1504
  %r1505 = load i64, ptr %t1504
  %r1506 = call i64 @rt_err(i64 %r1505)
  store i64 %r1506, ptr %t1507
  store i64 61, ptr %t1508
  %r1509 = load i64, ptr %t1508
  %r1510 = call i64 @rt_err(i64 %r1509)
  store i64 %r1510, ptr %t1511
  ret i64 0
}
define i64 @rt_m_stats_d() {
entry:
  %t1512 = alloca i64
  %t1515 = alloca i64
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
  store i64 32, ptr %t1512
  %r1513 = load i64, ptr %t1512
  %r1514 = call i64 @rt_err(i64 %r1513)
  store i64 %r1514, ptr %t1515
  store i64 104, ptr %t1516
  %r1517 = load i64, ptr %t1516
  %r1518 = call i64 @rt_err(i64 %r1517)
  store i64 %r1518, ptr %t1519
  store i64 105, ptr %t1520
  %r1521 = load i64, ptr %t1520
  %r1522 = call i64 @rt_err(i64 %r1521)
  store i64 %r1522, ptr %t1523
  store i64 103, ptr %t1524
  %r1525 = load i64, ptr %t1524
  %r1526 = call i64 @rt_err(i64 %r1525)
  store i64 %r1526, ptr %t1527
  store i64 104, ptr %t1528
  %r1529 = load i64, ptr %t1528
  %r1530 = call i64 @rt_err(i64 %r1529)
  store i64 %r1530, ptr %t1531
  store i64 32, ptr %t1532
  %r1533 = load i64, ptr %t1532
  %r1534 = call i64 @rt_err(i64 %r1533)
  store i64 %r1534, ptr %t1535
  store i64 115, ptr %t1536
  %r1537 = load i64, ptr %t1536
  %r1538 = call i64 @rt_err(i64 %r1537)
  store i64 %r1538, ptr %t1539
  store i64 116, ptr %t1540
  %r1541 = load i64, ptr %t1540
  %r1542 = call i64 @rt_err(i64 %r1541)
  store i64 %r1542, ptr %t1543
  store i64 114, ptr %t1544
  %r1545 = load i64, ptr %t1544
  %r1546 = call i64 @rt_err(i64 %r1545)
  store i64 %r1546, ptr %t1547
  store i64 105, ptr %t1548
  %r1549 = load i64, ptr %t1548
  %r1550 = call i64 @rt_err(i64 %r1549)
  store i64 %r1550, ptr %t1551
  store i64 110, ptr %t1552
  %r1553 = load i64, ptr %t1552
  %r1554 = call i64 @rt_err(i64 %r1553)
  store i64 %r1554, ptr %t1555
  store i64 103, ptr %t1556
  %r1557 = load i64, ptr %t1556
  %r1558 = call i64 @rt_err(i64 %r1557)
  store i64 %r1558, ptr %t1559
  store i64 115, ptr %t1560
  %r1561 = load i64, ptr %t1560
  %r1562 = call i64 @rt_err(i64 %r1561)
  store i64 %r1562, ptr %t1563
  store i64 61, ptr %t1564
  %r1565 = load i64, ptr %t1564
  %r1566 = call i64 @rt_err(i64 %r1565)
  store i64 %r1566, ptr %t1567
  ret i64 0
}
define i64 @rt_err_cstr(i64 %a52) {
entry:
  %t1568 = alloca i64
  %t1570 = alloca i64
  %t1572 = alloca i64
  %t1576 = alloca i64
  %t1579 = alloca i64
  %t1581 = alloca i64
  %t1583 = alloca i64
  %t1584 = alloca i64
  %t1589 = alloca i64
  %t1592 = alloca i64
  %t1598 = alloca i64
  %t1601 = alloca i64
  %t1602 = alloca i64
  %t1606 = alloca i64
  store i64 %a52, ptr %t1568
  %r1569 = load i64, ptr %t1568
  store i64 %r1569, ptr %t1570
  %r1571 = load i64, ptr %t1570
  store i64 %r1571, ptr %t1572
  br label %L1573
L1573:
  %r1575 = load i64, ptr %t1572
  store i64 %r1575, ptr %t1576
  %r1577 = load i64, ptr %t1576
  %r1578 = call i64 @rt_peek8(i64 %r1577)
  store i64 %r1578, ptr %t1579
  %r1580 = load i64, ptr %t1579
  store i64 %r1580, ptr %t1581
  %r1582 = load i64, ptr %t1581
  store i64 %r1582, ptr %t1583
  store i64 0, ptr %t1584
  %r1585 = load i64, ptr %t1583
  %r1586 = load i64, ptr %t1584
  %r1587 = icmp eq i64 %r1585, %r1586
  %r1588 = zext i1 %r1587 to i64
  store i64 %r1588, ptr %t1589
  %r1590 = load i64, ptr %t1589
  %r1591 = icmp ne i64 %r1590, 0
  store i64 zeroinitializer, ptr %t1592
  br i1 %r1591, label %L1593, label %L1595
L1593:
  br label %L1574
L1596:
  store i64 0, ptr %t1592
  br label %L1595
L1595:
  %r1597 = load i64, ptr %t1581
  store i64 %r1597, ptr %t1598
  %r1599 = load i64, ptr %t1598
  %r1600 = call i64 @rt_err(i64 %r1599)
  store i64 %r1600, ptr %t1601
  store i64 1, ptr %t1602
  %r1603 = load i64, ptr %t1572
  %r1604 = load i64, ptr %t1602
  %r1605 = call i64 @rt_wadd(i64 %r1603, i64 %r1604, i64 7)
  store i64 %r1605, ptr %t1606
  %r1607 = load i64, ptr %t1606
  store i64 %r1607, ptr %t1572
  br label %L1573
L1574:
  ret i64 0
}
define i64 @rt_err_int(i64 %a53) {
entry:
  %t1608 = alloca i64
  %t1610 = alloca i64
  %t1611 = alloca i64
  %t1616 = alloca i64
  %t1623 = alloca i64
  %t1626 = alloca i64
  %t1628 = alloca i64
  %t1629 = alloca i64
  %t1634 = alloca i64
  %t1642 = alloca i64
  %t1643 = alloca i64
  %t1647 = alloca i64
  %t1650 = alloca i64
  %t1637 = alloca i64
  %t1651 = alloca i64
  %t1653 = alloca i64
  %t1654 = alloca i64
  %t1658 = alloca i64
  %t1662 = alloca i64
  %t1665 = alloca i64
  %t1619 = alloca i64
  %t1668 = alloca i64
  %t1669 = alloca i64
  %t1674 = alloca i64
  %t1682 = alloca i64
  %t1683 = alloca i64
  %t1687 = alloca i64
  %t1690 = alloca i64
  %t1677 = alloca i64
  %t1691 = alloca i64
  %t1693 = alloca i64
  %t1694 = alloca i64
  %t1698 = alloca i64
  %t1702 = alloca i64
  %t1705 = alloca i64
  store i64 %a53, ptr %t1608
  %r1609 = load i64, ptr %t1608
  store i64 %r1609, ptr %t1610
  store i64 0, ptr %t1611
  %r1612 = load i64, ptr %t1610
  %r1613 = load i64, ptr %t1611
  %r1614 = icmp slt i64 %r1612, %r1613
  %r1615 = zext i1 %r1614 to i64
  store i64 %r1615, ptr %t1616
  %r1617 = load i64, ptr %t1616
  %r1618 = icmp ne i64 %r1617, 0
  store i64 zeroinitializer, ptr %t1619
  br i1 %r1618, label %L1620, label %L1622
L1620:
  store i64 45, ptr %t1623
  %r1624 = load i64, ptr %t1623
  %r1625 = call i64 @rt_err(i64 %r1624)
  store i64 %r1625, ptr %t1626
  %r1627 = load i64, ptr %t1608
  store i64 %r1627, ptr %t1628
  store i64 -10, ptr %t1629
  %r1630 = load i64, ptr %t1628
  %r1631 = load i64, ptr %t1629
  %r1632 = icmp sle i64 %r1630, %r1631
  %r1633 = zext i1 %r1632 to i64
  store i64 %r1633, ptr %t1634
  %r1635 = load i64, ptr %t1634
  %r1636 = icmp ne i64 %r1635, 0
  store i64 zeroinitializer, ptr %t1637
  br i1 %r1636, label %L1638, label %L1640
L1638:
  %r1641 = load i64, ptr %t1608
  store i64 %r1641, ptr %t1642
  store i64 10, ptr %t1643
  %r1644 = load i64, ptr %t1642
  %r1645 = load i64, ptr %t1643
  %r1646 = call i64 @rt_wquotient(i64 %r1644, i64 %r1645, i64 7)
  store i64 %r1646, ptr %t1647
  %r1648 = load i64, ptr %t1647
  %r1649 = call i64 @rt_err_digits_neg(i64 %r1648)
  store i64 %r1649, ptr %t1650
  store i64 0, ptr %t1637
  br label %L1640
L1640:
  store i64 48, ptr %t1651
  %r1652 = load i64, ptr %t1608
  store i64 %r1652, ptr %t1653
  store i64 10, ptr %t1654
  %r1655 = load i64, ptr %t1653
  %r1656 = load i64, ptr %t1654
  %r1657 = call i64 @rt_wremainder(i64 %r1655, i64 %r1656, i64 7)
  store i64 %r1657, ptr %t1658
  %r1659 = load i64, ptr %t1651
  %r1660 = load i64, ptr %t1658
  %r1661 = call i64 @rt_wsub(i64 %r1659, i64 %r1660, i64 7)
  store i64 %r1661, ptr %t1662
  %r1663 = load i64, ptr %t1662
  %r1664 = call i64 @rt_err(i64 %r1663)
  store i64 %r1664, ptr %t1665
  ret i64 0
L1666:
  store i64 0, ptr %t1619
  br label %L1622
L1622:
  %r1667 = load i64, ptr %t1608
  store i64 %r1667, ptr %t1668
  store i64 10, ptr %t1669
  %r1670 = load i64, ptr %t1668
  %r1671 = load i64, ptr %t1669
  %r1672 = icmp sge i64 %r1670, %r1671
  %r1673 = zext i1 %r1672 to i64
  store i64 %r1673, ptr %t1674
  %r1675 = load i64, ptr %t1674
  %r1676 = icmp ne i64 %r1675, 0
  store i64 zeroinitializer, ptr %t1677
  br i1 %r1676, label %L1678, label %L1680
L1678:
  %r1681 = load i64, ptr %t1608
  store i64 %r1681, ptr %t1682
  store i64 10, ptr %t1683
  %r1684 = load i64, ptr %t1682
  %r1685 = load i64, ptr %t1683
  %r1686 = call i64 @rt_wquotient(i64 %r1684, i64 %r1685, i64 7)
  store i64 %r1686, ptr %t1687
  %r1688 = load i64, ptr %t1687
  %r1689 = call i64 @rt_err_int(i64 %r1688)
  store i64 %r1689, ptr %t1690
  store i64 0, ptr %t1677
  br label %L1680
L1680:
  store i64 48, ptr %t1691
  %r1692 = load i64, ptr %t1608
  store i64 %r1692, ptr %t1693
  store i64 10, ptr %t1694
  %r1695 = load i64, ptr %t1693
  %r1696 = load i64, ptr %t1694
  %r1697 = call i64 @rt_wremainder(i64 %r1695, i64 %r1696, i64 7)
  store i64 %r1697, ptr %t1698
  %r1699 = load i64, ptr %t1691
  %r1700 = load i64, ptr %t1698
  %r1701 = call i64 @rt_wadd(i64 %r1699, i64 %r1700, i64 7)
  store i64 %r1701, ptr %t1702
  %r1703 = load i64, ptr %t1702
  %r1704 = call i64 @rt_err(i64 %r1703)
  store i64 %r1704, ptr %t1705
  ret i64 0
}
define i64 @rt_err_digits_neg(i64 %a54) {
entry:
  %t1706 = alloca i64
  %t1708 = alloca i64
  %t1709 = alloca i64
  %t1714 = alloca i64
  %t1722 = alloca i64
  %t1723 = alloca i64
  %t1727 = alloca i64
  %t1730 = alloca i64
  %t1717 = alloca i64
  %t1731 = alloca i64
  %t1733 = alloca i64
  %t1734 = alloca i64
  %t1738 = alloca i64
  %t1742 = alloca i64
  %t1745 = alloca i64
  store i64 %a54, ptr %t1706
  %r1707 = load i64, ptr %t1706
  store i64 %r1707, ptr %t1708
  store i64 -10, ptr %t1709
  %r1710 = load i64, ptr %t1708
  %r1711 = load i64, ptr %t1709
  %r1712 = icmp sle i64 %r1710, %r1711
  %r1713 = zext i1 %r1712 to i64
  store i64 %r1713, ptr %t1714
  %r1715 = load i64, ptr %t1714
  %r1716 = icmp ne i64 %r1715, 0
  store i64 zeroinitializer, ptr %t1717
  br i1 %r1716, label %L1718, label %L1720
L1718:
  %r1721 = load i64, ptr %t1706
  store i64 %r1721, ptr %t1722
  store i64 10, ptr %t1723
  %r1724 = load i64, ptr %t1722
  %r1725 = load i64, ptr %t1723
  %r1726 = call i64 @rt_wquotient(i64 %r1724, i64 %r1725, i64 7)
  store i64 %r1726, ptr %t1727
  %r1728 = load i64, ptr %t1727
  %r1729 = call i64 @rt_err_digits_neg(i64 %r1728)
  store i64 %r1729, ptr %t1730
  store i64 0, ptr %t1717
  br label %L1720
L1720:
  store i64 48, ptr %t1731
  %r1732 = load i64, ptr %t1706
  store i64 %r1732, ptr %t1733
  store i64 10, ptr %t1734
  %r1735 = load i64, ptr %t1733
  %r1736 = load i64, ptr %t1734
  %r1737 = call i64 @rt_wremainder(i64 %r1735, i64 %r1736, i64 7)
  store i64 %r1737, ptr %t1738
  %r1739 = load i64, ptr %t1731
  %r1740 = load i64, ptr %t1738
  %r1741 = call i64 @rt_wsub(i64 %r1739, i64 %r1740, i64 7)
  store i64 %r1741, ptr %t1742
  %r1743 = load i64, ptr %t1742
  %r1744 = call i64 @rt_err(i64 %r1743)
  store i64 %r1744, ptr %t1745
  ret i64 0
}
define i64 @rt_die() {
entry:
  %t1746 = alloca i64
  %t1749 = alloca i64
  %t1750 = alloca i64
  %t1753 = alloca i64
  %t1754 = alloca i64
  store i64 10, ptr %t1746
  %r1747 = load i64, ptr %t1746
  %r1748 = call i64 @rt_err(i64 %r1747)
  store i64 %r1748, ptr %t1749
  store i64 101, ptr %t1750
  %r1751 = load i64, ptr %t1750
  %r1752 = call i64 @rt_quit(i64 %r1751)
  store i64 %r1752, ptr %t1753
  store i64 0, ptr %t1754
  %r1755 = load i64, ptr %t1754
  ret i64 %r1755
}
define i64 @rt_panic_train(i64 %a55) {
entry:
  %t1756 = alloca i64
  %t1758 = alloca i64
  %t1760 = alloca i64
  %t1763 = alloca i64
  %t1765 = alloca i64
  store i64 %a55, ptr %t1756
  %r1757 = call i64 @rt_m_prefix()
  store i64 %r1757, ptr %t1758
  %r1759 = load i64, ptr %t1756
  store i64 %r1759, ptr %t1760
  %r1761 = load i64, ptr %t1760
  %r1762 = call i64 @rt_err_cstr(i64 %r1761)
  store i64 %r1762, ptr %t1763
  %r1764 = call i64 @rt_die()
  store i64 %r1764, ptr %t1765
  %r1766 = load i64, ptr %t1765
  ret i64 %r1766
}
define i64 @rt_demand(i64 %a56,i64 %a57) {
entry:
  %t1767 = alloca i64
  %t1768 = alloca i64
  %t1770 = alloca i64
  %t1771 = alloca i64
  %t1776 = alloca i64
  %t1783 = alloca i64
  %t1779 = alloca i64
  %t1787 = alloca i64
  %t1790 = alloca i64
  store i64 %a56, ptr %t1767
  store i64 %a57, ptr %t1768
  %r1769 = load i64, ptr %t1767
  store i64 %r1769, ptr %t1770
  store i64 0, ptr %t1771
  %r1772 = load i64, ptr %t1770
  %r1773 = load i64, ptr %t1771
  %r1774 = icmp ne i64 %r1772, %r1773
  %r1775 = zext i1 %r1774 to i64
  store i64 %r1775, ptr %t1776
  %r1777 = load i64, ptr %t1776
  %r1778 = icmp ne i64 %r1777, 0
  store i64 zeroinitializer, ptr %t1779
  br i1 %r1778, label %L1780, label %L1782
L1780:
  store i64 0, ptr %t1783
  %r1784 = load i64, ptr %t1783
  ret i64 %r1784
L1785:
  store i64 0, ptr %t1779
  br label %L1782
L1782:
  %r1786 = load i64, ptr %t1768
  store i64 %r1786, ptr %t1787
  %r1788 = load i64, ptr %t1787
  %r1789 = call i64 @rt_panic_train(i64 %r1788)
  store i64 %r1789, ptr %t1790
  %r1791 = load i64, ptr %t1790
  ret i64 %r1791
}
define i64 @rt_sv_fail() {
entry:
  %t1793 = alloca i64
  %t1795 = alloca i64
  %t1797 = alloca i64
  %r1792 = call i64 @rt_m_prefix()
  store i64 %r1792, ptr %t1793
  %r1794 = call i64 @rt_m_alloc()
  store i64 %r1794, ptr %t1795
  %r1796 = call i64 @rt_die()
  store i64 %r1796, ptr %t1797
  %r1798 = load i64, ptr %t1797
  ret i64 %r1798
}
define i64 @rt_max_word() {
entry:
  %t1799 = alloca i64
  store i64 9223372036854775807, ptr %t1799
  %r1800 = load i64, ptr %t1799
  ret i64 %r1800
}
define i64 @rt_grown_cap(i64 %a58,i64 %a59,i64 %a60) {
entry:
  %t1801 = alloca i64
  %t1802 = alloca i64
  %t1803 = alloca i64
  %t1805 = alloca i64
  %t1807 = alloca i64
  %t1809 = alloca i64
  %t1811 = alloca i64
  %t1816 = alloca i64
  %t1824 = alloca i64
  %t1819 = alloca i64
  %t1830 = alloca i64
  %t1832 = alloca i64
  %t1837 = alloca i64
  %t1841 = alloca i64
  %t1843 = alloca i64
  %t1844 = alloca i64
  %t1848 = alloca i64
  %t1853 = alloca i64
  %t1861 = alloca i64
  %t1856 = alloca i64
  %t1862 = alloca i64
  %t1866 = alloca i64
  %t1869 = alloca i64
  store i64 %a58, ptr %t1801
  store i64 %a59, ptr %t1802
  store i64 %a60, ptr %t1803
  %r1804 = load i64, ptr %t1801
  store i64 %r1804, ptr %t1805
  %r1806 = load i64, ptr %t1805
  store i64 %r1806, ptr %t1807
  %r1808 = load i64, ptr %t1807
  store i64 %r1808, ptr %t1809
  %r1810 = load i64, ptr %t1803
  store i64 %r1810, ptr %t1811
  %r1812 = load i64, ptr %t1809
  %r1813 = load i64, ptr %t1811
  %r1814 = icmp slt i64 %r1812, %r1813
  %r1815 = zext i1 %r1814 to i64
  store i64 %r1815, ptr %t1816
  %r1817 = load i64, ptr %t1816
  %r1818 = icmp ne i64 %r1817, 0
  store i64 zeroinitializer, ptr %t1819
  br i1 %r1818, label %L1820, label %L1822
L1820:
  %r1823 = load i64, ptr %t1803
  store i64 %r1823, ptr %t1824
  %r1825 = load i64, ptr %t1824
  store i64 %r1825, ptr %t1807
  store i64 0, ptr %t1819
  br label %L1822
L1822:
  br label %L1826
L1826:
  %r1829 = load i64, ptr %t1807
  store i64 %r1829, ptr %t1830
  %r1831 = load i64, ptr %t1802
  store i64 %r1831, ptr %t1832
  %r1833 = load i64, ptr %t1830
  %r1834 = load i64, ptr %t1832
  %r1835 = icmp slt i64 %r1833, %r1834
  %r1836 = zext i1 %r1835 to i64
  store i64 %r1836, ptr %t1837
  %r1838 = load i64, ptr %t1837
  %r1839 = icmp ne i64 %r1838, 0
  br i1 %r1839, label %L1827, label %L1828
L1827:
  %r1840 = load i64, ptr %t1807
  store i64 %r1840, ptr %t1841
  %r1842 = call i64 @rt_max_word()
  store i64 %r1842, ptr %t1843
  store i64 2, ptr %t1844
  %r1845 = load i64, ptr %t1843
  %r1846 = load i64, ptr %t1844
  %r1847 = call i64 @rt_wquotient(i64 %r1845, i64 %r1846, i64 7)
  store i64 %r1847, ptr %t1848
  %r1849 = load i64, ptr %t1841
  %r1850 = load i64, ptr %t1848
  %r1851 = icmp sgt i64 %r1849, %r1850
  %r1852 = zext i1 %r1851 to i64
  store i64 %r1852, ptr %t1853
  %r1854 = load i64, ptr %t1853
  %r1855 = icmp ne i64 %r1854, 0
  store i64 zeroinitializer, ptr %t1856
  br i1 %r1855, label %L1857, label %L1859
L1857:
  %r1860 = call i64 @rt_sv_fail()
  store i64 %r1860, ptr %t1861
  store i64 0, ptr %t1856
  br label %L1859
L1859:
  store i64 2, ptr %t1862
  %r1863 = load i64, ptr %t1807
  %r1864 = load i64, ptr %t1862
  %r1865 = call i64 @rt_wmul(i64 %r1863, i64 %r1864, i64 7)
  store i64 %r1865, ptr %t1866
  %r1867 = load i64, ptr %t1866
  store i64 %r1867, ptr %t1807
  br label %L1826
L1828:
  %r1868 = load i64, ptr %t1807
  store i64 %r1868, ptr %t1869
  %r1870 = load i64, ptr %t1869
  ret i64 %r1870
}
define i64 @rt_resize(i64 %a61,i64 %a62) {
entry:
  %t1871 = alloca i64
  %t1872 = alloca i64
  %t1874 = alloca i64
  %t1877 = alloca i64
  %t1882 = alloca i64
  %t1884 = alloca i64
  %t1886 = alloca i64
  %t1887 = alloca i64
  %t1892 = alloca i64
  %t1900 = alloca i64
  %t1895 = alloca i64
  %t1902 = alloca i64
  store i64 %a61, ptr %t1871
  store i64 %a62, ptr %t1872
  %r1873 = load i64, ptr %t1871
  store i64 %r1873, ptr %t1874
  %r1875 = load i64, ptr %t1874
  %r1876 = load i64, ptr %t1872
  store i64 %r1876, ptr %t1877
  %r1878 = load i64, ptr %t1877
  %r1879 = load i64, ptr %t1874
  %r1880 = load i64, ptr %t1877
  %r1881 = call i64 @realloc(i64 %r1879, i64 %r1880)
  store i64 %r1881, ptr %t1882
  %r1883 = load i64, ptr %t1882
  store i64 %r1883, ptr %t1884
  %r1885 = load i64, ptr %t1884
  store i64 %r1885, ptr %t1886
  store i64 0, ptr %t1887
  %r1888 = load i64, ptr %t1886
  %r1889 = load i64, ptr %t1887
  %r1890 = icmp eq i64 %r1888, %r1889
  %r1891 = zext i1 %r1890 to i64
  store i64 %r1891, ptr %t1892
  %r1893 = load i64, ptr %t1892
  %r1894 = icmp ne i64 %r1893, 0
  store i64 zeroinitializer, ptr %t1895
  br i1 %r1894, label %L1896, label %L1898
L1896:
  %r1899 = call i64 @rt_sv_fail()
  store i64 %r1899, ptr %t1900
  store i64 0, ptr %t1895
  br label %L1898
L1898:
  %r1901 = load i64, ptr %t1884
  store i64 %r1901, ptr %t1902
  %r1903 = load i64, ptr %t1902
  ret i64 %r1903
}
define i64 @rt_s_slot(i64 %a63) {
entry:
  %t1904 = alloca i64
  %t1905 = alloca i64
  %t1908 = alloca i64
  %t1910 = alloca i64
  %t1911 = alloca i64
  %t1915 = alloca i64
  %t1919 = alloca i64
  store i64 %a63, ptr %t1904
  store i64 0, ptr %t1905
  %r1906 = load i64, ptr %t1905
  %r1907 = call i64 @rt_st(i64 %r1906)
  store i64 %r1907, ptr %t1908
  %r1909 = load i64, ptr %t1904
  store i64 %r1909, ptr %t1910
  store i64 24, ptr %t1911
  %r1912 = load i64, ptr %t1910
  %r1913 = load i64, ptr %t1911
  %r1914 = call i64 @rt_wmul(i64 %r1912, i64 %r1913, i64 7)
  store i64 %r1914, ptr %t1915
  %r1916 = load i64, ptr %t1908
  %r1917 = load i64, ptr %t1915
  %r1918 = call i64 @rt_wadd(i64 %r1916, i64 %r1917, i64 7)
  store i64 %r1918, ptr %t1919
  %r1920 = load i64, ptr %t1919
  ret i64 %r1920
}
define i64 @rt_sv_handle() {
entry:
  %t1921 = alloca i64
  %t1923 = alloca i64
  %t1926 = alloca i64
  %t1927 = alloca i64
  %t1931 = alloca i64
  %t1934 = alloca i64
  %t1935 = alloca i64
  %t1938 = alloca i64
  %t1939 = alloca i64
  %t1943 = alloca i64
  %t1945 = alloca i64
  %t1947 = alloca i64
  %t1948 = alloca i64
  %t1953 = alloca i64
  %t1961 = alloca i64
  %t1964 = alloca i64
  %t1966 = alloca i64
  %t1967 = alloca i64
  %t1970 = alloca i64
  %t1973 = alloca i64
  %t1974 = alloca i64
  %t1978 = alloca i64
  %t1981 = alloca i64
  %t1983 = alloca i64
  %t1985 = alloca i64
  %t1988 = alloca i64
  %t1990 = alloca i64
  %t1991 = alloca i64
  %t1995 = alloca i64
  %t1997 = alloca i64
  %t2000 = alloca i64
  %t2002 = alloca i64
  %t2003 = alloca i64
  %t2007 = alloca i64
  %t2009 = alloca i64
  %t2012 = alloca i64
  %t2014 = alloca i64
  %t1956 = alloca i64
  %t2017 = alloca i64
  %t2020 = alloca i64
  %t2021 = alloca i64
  %t2024 = alloca i64
  %t2029 = alloca i64
  %t2036 = alloca i64
  %t2039 = alloca i64
  %t2040 = alloca i64
  %t2044 = alloca i64
  %t2046 = alloca i64
  %t2047 = alloca i64
  %t2050 = alloca i64
  %t2051 = alloca i64
  %t2056 = alloca i64
  %t2063 = alloca i64
  %t2059 = alloca i64
  %t2066 = alloca i64
  %t2068 = alloca i64
  %t2069 = alloca i64
  %t2073 = alloca i64
  %t2078 = alloca i64
  %t2086 = alloca i64
  %t2081 = alloca i64
  %t2087 = alloca i64
  %t2089 = alloca i64
  %t2092 = alloca i64
  %t2095 = alloca i64
  %t2096 = alloca i64
  %t2100 = alloca i64
  %t2103 = alloca i64
  %t2106 = alloca i64
  %t2107 = alloca i64
  %t2110 = alloca i64
  %t2113 = alloca i64
  %t2032 = alloca i64
  %t2114 = alloca i64
  %t2117 = alloca i64
  %t2119 = alloca i64
  %t2121 = alloca i64
  %t2124 = alloca i64
  %t2126 = alloca i64
  %t2128 = alloca i64
  %t2130 = alloca i64
  %t2133 = alloca i64
  %t2135 = alloca i64
  %t2136 = alloca i64
  %t2140 = alloca i64
  %t2142 = alloca i64
  %t2145 = alloca i64
  %t2147 = alloca i64
  %t2148 = alloca i64
  %t2152 = alloca i64
  %t2154 = alloca i64
  %t2157 = alloca i64
  %t2158 = alloca i64
  %t2161 = alloca i64
  %t2162 = alloca i64
  %t2166 = alloca i64
  %t2169 = alloca i64
  %t2171 = alloca i64
  store i64 4, ptr %t1921
  %r1922 = load i64, ptr %t1921
  store i64 4, ptr %t1923
  %r1924 = load i64, ptr %t1923
  %r1925 = call i64 @rt_st(i64 %r1924)
  store i64 %r1925, ptr %t1926
  store i64 1, ptr %t1927
  %r1928 = load i64, ptr %t1926
  %r1929 = load i64, ptr %t1927
  %r1930 = call i64 @rt_wadd(i64 %r1928, i64 %r1929, i64 7)
  store i64 %r1930, ptr %t1931
  %r1932 = load i64, ptr %t1931
  %r1933 = call i64 @rt_set_st(i64 %r1922,i64 %r1932)
  store i64 %r1933, ptr %t1934
  store i64 3, ptr %t1935
  %r1936 = load i64, ptr %t1935
  %r1937 = call i64 @rt_st(i64 %r1936)
  store i64 %r1937, ptr %t1938
  store i64 1, ptr %t1939
  %r1940 = load i64, ptr %t1938
  %r1941 = load i64, ptr %t1939
  %r1942 = call i64 @rt_wsub(i64 %r1940, i64 %r1941, i64 7)
  store i64 %r1942, ptr %t1943
  %r1944 = load i64, ptr %t1943
  store i64 %r1944, ptr %t1945
  %r1946 = load i64, ptr %t1945
  store i64 %r1946, ptr %t1947
  store i64 0, ptr %t1948
  %r1949 = load i64, ptr %t1947
  %r1950 = load i64, ptr %t1948
  %r1951 = icmp sge i64 %r1949, %r1950
  %r1952 = zext i1 %r1951 to i64
  store i64 %r1952, ptr %t1953
  %r1954 = load i64, ptr %t1953
  %r1955 = icmp ne i64 %r1954, 0
  store i64 zeroinitializer, ptr %t1956
  br i1 %r1955, label %L1957, label %L1959
L1957:
  %r1960 = load i64, ptr %t1945
  store i64 %r1960, ptr %t1961
  %r1962 = load i64, ptr %t1961
  %r1963 = call i64 @rt_s_slot(i64 %r1962)
  store i64 %r1963, ptr %t1964
  %r1965 = load i64, ptr %t1964
  store i64 %r1965, ptr %t1966
  store i64 3, ptr %t1967
  %r1968 = load i64, ptr %t1967
  %r1969 = load i64, ptr %t1966
  store i64 %r1969, ptr %t1970
  %r1971 = load i64, ptr %t1970
  %r1972 = call i64 @rt_peek(i64 %r1971)
  store i64 %r1972, ptr %t1973
  store i64 1, ptr %t1974
  %r1975 = load i64, ptr %t1973
  %r1976 = load i64, ptr %t1974
  %r1977 = call i64 @rt_wadd(i64 %r1975, i64 %r1976, i64 7)
  store i64 %r1977, ptr %t1978
  %r1979 = load i64, ptr %t1978
  %r1980 = call i64 @rt_set_st(i64 %r1968,i64 %r1979)
  store i64 %r1980, ptr %t1981
  %r1982 = load i64, ptr %t1966
  store i64 %r1982, ptr %t1983
  %r1984 = load i64, ptr %t1983
  store i64 0, ptr %t1985
  %r1986 = load i64, ptr %t1985
  %r1987 = call i64 @rt_poke(i64 %r1984,i64 %r1986)
  store i64 %r1987, ptr %t1988
  %r1989 = load i64, ptr %t1966
  store i64 %r1989, ptr %t1990
  store i64 8, ptr %t1991
  %r1992 = load i64, ptr %t1990
  %r1993 = load i64, ptr %t1991
  %r1994 = call i64 @rt_wadd(i64 %r1992, i64 %r1993, i64 7)
  store i64 %r1994, ptr %t1995
  %r1996 = load i64, ptr %t1995
  store i64 0, ptr %t1997
  %r1998 = load i64, ptr %t1997
  %r1999 = call i64 @rt_poke(i64 %r1996,i64 %r1998)
  store i64 %r1999, ptr %t2000
  %r2001 = load i64, ptr %t1966
  store i64 %r2001, ptr %t2002
  store i64 16, ptr %t2003
  %r2004 = load i64, ptr %t2002
  %r2005 = load i64, ptr %t2003
  %r2006 = call i64 @rt_wadd(i64 %r2004, i64 %r2005, i64 7)
  store i64 %r2006, ptr %t2007
  %r2008 = load i64, ptr %t2007
  store i64 0, ptr %t2009
  %r2010 = load i64, ptr %t2009
  %r2011 = call i64 @rt_poke(i64 %r2008,i64 %r2010)
  store i64 %r2011, ptr %t2012
  %r2013 = load i64, ptr %t1945
  store i64 %r2013, ptr %t2014
  %r2015 = load i64, ptr %t2014
  ret i64 %r2015
L2016:
  store i64 0, ptr %t1956
  br label %L1959
L1959:
  store i64 1, ptr %t2017
  %r2018 = load i64, ptr %t2017
  %r2019 = call i64 @rt_st(i64 %r2018)
  store i64 %r2019, ptr %t2020
  store i64 2, ptr %t2021
  %r2022 = load i64, ptr %t2021
  %r2023 = call i64 @rt_st(i64 %r2022)
  store i64 %r2023, ptr %t2024
  %r2025 = load i64, ptr %t2020
  %r2026 = load i64, ptr %t2024
  %r2027 = icmp eq i64 %r2025, %r2026
  %r2028 = zext i1 %r2027 to i64
  store i64 %r2028, ptr %t2029
  %r2030 = load i64, ptr %t2029
  %r2031 = icmp ne i64 %r2030, 0
  store i64 zeroinitializer, ptr %t2032
  br i1 %r2031, label %L2033, label %L2035
L2033:
  store i64 2, ptr %t2036
  %r2037 = load i64, ptr %t2036
  %r2038 = call i64 @rt_st(i64 %r2037)
  store i64 %r2038, ptr %t2039
  store i64 2, ptr %t2040
  %r2041 = load i64, ptr %t2039
  %r2042 = load i64, ptr %t2040
  %r2043 = call i64 @rt_wmul(i64 %r2041, i64 %r2042, i64 7)
  store i64 %r2043, ptr %t2044
  %r2045 = load i64, ptr %t2044
  store i64 %r2045, ptr %t2046
  store i64 2, ptr %t2047
  %r2048 = load i64, ptr %t2047
  %r2049 = call i64 @rt_st(i64 %r2048)
  store i64 %r2049, ptr %t2050
  store i64 16, ptr %t2051
  %r2052 = load i64, ptr %t2050
  %r2053 = load i64, ptr %t2051
  %r2054 = icmp slt i64 %r2052, %r2053
  %r2055 = zext i1 %r2054 to i64
  store i64 %r2055, ptr %t2056
  %r2057 = load i64, ptr %t2056
  %r2058 = icmp ne i64 %r2057, 0
  store i64 zeroinitializer, ptr %t2059
  br i1 %r2058, label %L2060, label %L2062
L2060:
  store i64 16, ptr %t2063
  %r2064 = load i64, ptr %t2063
  store i64 %r2064, ptr %t2046
  store i64 0, ptr %t2059
  br label %L2062
L2062:
  %r2065 = load i64, ptr %t2046
  store i64 %r2065, ptr %t2066
  %r2067 = call i64 @rt_max_word()
  store i64 %r2067, ptr %t2068
  store i64 24, ptr %t2069
  %r2070 = load i64, ptr %t2068
  %r2071 = load i64, ptr %t2069
  %r2072 = call i64 @rt_wquotient(i64 %r2070, i64 %r2071, i64 7)
  store i64 %r2072, ptr %t2073
  %r2074 = load i64, ptr %t2066
  %r2075 = load i64, ptr %t2073
  %r2076 = icmp sgt i64 %r2074, %r2075
  %r2077 = zext i1 %r2076 to i64
  store i64 %r2077, ptr %t2078
  %r2079 = load i64, ptr %t2078
  %r2080 = icmp ne i64 %r2079, 0
  store i64 zeroinitializer, ptr %t2081
  br i1 %r2080, label %L2082, label %L2084
L2082:
  %r2085 = call i64 @rt_sv_fail()
  store i64 %r2085, ptr %t2086
  store i64 0, ptr %t2081
  br label %L2084
L2084:
  store i64 0, ptr %t2087
  %r2088 = load i64, ptr %t2087
  store i64 0, ptr %t2089
  %r2090 = load i64, ptr %t2089
  %r2091 = call i64 @rt_st(i64 %r2090)
  store i64 %r2091, ptr %t2092
  %r2093 = load i64, ptr %t2092
  %r2094 = load i64, ptr %t2046
  store i64 %r2094, ptr %t2095
  store i64 24, ptr %t2096
  %r2097 = load i64, ptr %t2095
  %r2098 = load i64, ptr %t2096
  %r2099 = call i64 @rt_wmul(i64 %r2097, i64 %r2098, i64 7)
  store i64 %r2099, ptr %t2100
  %r2101 = load i64, ptr %t2100
  %r2102 = call i64 @rt_resize(i64 %r2093,i64 %r2101)
  store i64 %r2102, ptr %t2103
  %r2104 = load i64, ptr %t2103
  %r2105 = call i64 @rt_set_st(i64 %r2088,i64 %r2104)
  store i64 %r2105, ptr %t2106
  store i64 2, ptr %t2107
  %r2108 = load i64, ptr %t2107
  %r2109 = load i64, ptr %t2046
  store i64 %r2109, ptr %t2110
  %r2111 = load i64, ptr %t2110
  %r2112 = call i64 @rt_set_st(i64 %r2108,i64 %r2111)
  store i64 %r2112, ptr %t2113
  store i64 0, ptr %t2032
  br label %L2035
L2035:
  store i64 1, ptr %t2114
  %r2115 = load i64, ptr %t2114
  %r2116 = call i64 @rt_st(i64 %r2115)
  store i64 %r2116, ptr %t2117
  %r2118 = load i64, ptr %t2117
  store i64 %r2118, ptr %t2119
  %r2120 = load i64, ptr %t2119
  store i64 %r2120, ptr %t2121
  %r2122 = load i64, ptr %t2121
  %r2123 = call i64 @rt_s_slot(i64 %r2122)
  store i64 %r2123, ptr %t2124
  %r2125 = load i64, ptr %t2124
  store i64 %r2125, ptr %t2126
  %r2127 = load i64, ptr %t2126
  store i64 %r2127, ptr %t2128
  %r2129 = load i64, ptr %t2128
  store i64 0, ptr %t2130
  %r2131 = load i64, ptr %t2130
  %r2132 = call i64 @rt_poke(i64 %r2129,i64 %r2131)
  store i64 %r2132, ptr %t2133
  %r2134 = load i64, ptr %t2126
  store i64 %r2134, ptr %t2135
  store i64 8, ptr %t2136
  %r2137 = load i64, ptr %t2135
  %r2138 = load i64, ptr %t2136
  %r2139 = call i64 @rt_wadd(i64 %r2137, i64 %r2138, i64 7)
  store i64 %r2139, ptr %t2140
  %r2141 = load i64, ptr %t2140
  store i64 0, ptr %t2142
  %r2143 = load i64, ptr %t2142
  %r2144 = call i64 @rt_poke(i64 %r2141,i64 %r2143)
  store i64 %r2144, ptr %t2145
  %r2146 = load i64, ptr %t2126
  store i64 %r2146, ptr %t2147
  store i64 16, ptr %t2148
  %r2149 = load i64, ptr %t2147
  %r2150 = load i64, ptr %t2148
  %r2151 = call i64 @rt_wadd(i64 %r2149, i64 %r2150, i64 7)
  store i64 %r2151, ptr %t2152
  %r2153 = load i64, ptr %t2152
  store i64 0, ptr %t2154
  %r2155 = load i64, ptr %t2154
  %r2156 = call i64 @rt_poke(i64 %r2153,i64 %r2155)
  store i64 %r2156, ptr %t2157
  store i64 1, ptr %t2158
  %r2159 = load i64, ptr %t2158
  %r2160 = load i64, ptr %t2119
  store i64 %r2160, ptr %t2161
  store i64 1, ptr %t2162
  %r2163 = load i64, ptr %t2161
  %r2164 = load i64, ptr %t2162
  %r2165 = call i64 @rt_wadd(i64 %r2163, i64 %r2164, i64 7)
  store i64 %r2165, ptr %t2166
  %r2167 = load i64, ptr %t2166
  %r2168 = call i64 @rt_set_st(i64 %r2159,i64 %r2167)
  store i64 %r2168, ptr %t2169
  %r2170 = load i64, ptr %t2119
  store i64 %r2170, ptr %t2171
  %r2172 = load i64, ptr %t2171
  ret i64 %r2172
}
define i64 @rt_sv_obj(i64 %a64) {
entry:
  %t2173 = alloca i64
  %t2175 = alloca i64
  %t2176 = alloca i64
  %t2181 = alloca i64
  %t2183 = alloca i64
  %t2189 = alloca i64
  %t2190 = alloca i64
  %t2193 = alloca i64
  %t2198 = alloca i64
  %t2207 = alloca i64
  %t2209 = alloca i64
  %t2211 = alloca i64
  %t2202 = alloca i64
  %t2213 = alloca i64
  %t2216 = alloca i64
  %t2218 = alloca i64
  %t2220 = alloca i64
  %t2221 = alloca i64
  %t2225 = alloca i64
  %t2228 = alloca i64
  %t2229 = alloca i64
  %t2234 = alloca i64
  %t2242 = alloca i64
  %t2244 = alloca i64
  %t2246 = alloca i64
  %t2237 = alloca i64
  %t2248 = alloca i64
  store i64 %a64, ptr %t2173
  %r2174 = load i64, ptr %t2173
  store i64 %r2174, ptr %t2175
  store i64 0, ptr %t2176
  %r2177 = load i64, ptr %t2175
  %r2178 = load i64, ptr %t2176
  %r2179 = icmp slt i64 %r2177, %r2178
  %r2180 = zext i1 %r2179 to i64
  store i64 %r2180, ptr %t2181
  %r2182 = load i64, ptr %t2181
  store i64 %r2182, ptr %t2183
  %r2184 = load i64, ptr %t2183
  %r2185 = icmp ne i64 %r2184, 0
  br i1 %r2185, label %L2187, label %L2186
L2186:
  %r2188 = load i64, ptr %t2173
  store i64 %r2188, ptr %t2189
  store i64 1, ptr %t2190
  %r2191 = load i64, ptr %t2190
  %r2192 = call i64 @rt_st(i64 %r2191)
  store i64 %r2192, ptr %t2193
  %r2194 = load i64, ptr %t2189
  %r2195 = load i64, ptr %t2193
  %r2196 = icmp sge i64 %r2194, %r2195
  %r2197 = zext i1 %r2196 to i64
  store i64 %r2197, ptr %t2198
  %r2199 = load i64, ptr %t2198
  store i64 %r2199, ptr %t2183
  br label %L2187
L2187:
  %r2200 = load i64, ptr %t2183
  %r2201 = icmp ne i64 %r2200, 0
  store i64 zeroinitializer, ptr %t2202
  br i1 %r2201, label %L2203, label %L2205
L2203:
  %r2206 = call i64 @rt_m_prefix()
  store i64 %r2206, ptr %t2207
  %r2208 = call i64 @rt_m_str_range()
  store i64 %r2208, ptr %t2209
  %r2210 = call i64 @rt_die()
  store i64 %r2210, ptr %t2211
  store i64 0, ptr %t2202
  br label %L2205
L2205:
  %r2212 = load i64, ptr %t2173
  store i64 %r2212, ptr %t2213
  %r2214 = load i64, ptr %t2213
  %r2215 = call i64 @rt_s_slot(i64 %r2214)
  store i64 %r2215, ptr %t2216
  %r2217 = load i64, ptr %t2216
  store i64 %r2217, ptr %t2218
  %r2219 = load i64, ptr %t2218
  store i64 %r2219, ptr %t2220
  store i64 8, ptr %t2221
  %r2222 = load i64, ptr %t2220
  %r2223 = load i64, ptr %t2221
  %r2224 = call i64 @rt_wadd(i64 %r2222, i64 %r2223, i64 7)
  store i64 %r2224, ptr %t2225
  %r2226 = load i64, ptr %t2225
  %r2227 = call i64 @rt_peek(i64 %r2226)
  store i64 %r2227, ptr %t2228
  store i64 -1, ptr %t2229
  %r2230 = load i64, ptr %t2228
  %r2231 = load i64, ptr %t2229
  %r2232 = icmp eq i64 %r2230, %r2231
  %r2233 = zext i1 %r2232 to i64
  store i64 %r2233, ptr %t2234
  %r2235 = load i64, ptr %t2234
  %r2236 = icmp ne i64 %r2235, 0
  store i64 zeroinitializer, ptr %t2237
  br i1 %r2236, label %L2238, label %L2240
L2238:
  %r2241 = call i64 @rt_m_prefix()
  store i64 %r2241, ptr %t2242
  %r2243 = call i64 @rt_m_str_freed()
  store i64 %r2243, ptr %t2244
  %r2245 = call i64 @rt_die()
  store i64 %r2245, ptr %t2246
  store i64 0, ptr %t2237
  br label %L2240
L2240:
  %r2247 = load i64, ptr %t2218
  store i64 %r2247, ptr %t2248
  %r2249 = load i64, ptr %t2248
  ret i64 %r2249
}
define i64 @rt_s_reserve(i64 %a65,i64 %a66) {
entry:
  %t2250 = alloca i64
  %t2251 = alloca i64
  %t2253 = alloca i64
  %t2255 = alloca i64
  %t2256 = alloca i64
  %t2260 = alloca i64
  %t2263 = alloca i64
  %t2268 = alloca i64
  %t2276 = alloca i64
  %t2277 = alloca i64
  %t2281 = alloca i64
  %t2284 = alloca i64
  %t2287 = alloca i64
  %t2289 = alloca i64
  %t2292 = alloca i64
  %t2294 = alloca i64
  %t2296 = alloca i64
  %t2297 = alloca i64
  %t2301 = alloca i64
  %t2304 = alloca i64
  %t2305 = alloca i64
  %t2309 = alloca i64
  %t2312 = alloca i64
  %t2315 = alloca i64
  %t2318 = alloca i64
  %t2321 = alloca i64
  %t2323 = alloca i64
  %t2324 = alloca i64
  %t2328 = alloca i64
  %t2331 = alloca i64
  %t2334 = alloca i64
  %t2271 = alloca i64
  store i64 %a65, ptr %t2250
  store i64 %a66, ptr %t2251
  %r2252 = load i64, ptr %t2251
  store i64 %r2252, ptr %t2253
  %r2254 = load i64, ptr %t2250
  store i64 %r2254, ptr %t2255
  store i64 8, ptr %t2256
  %r2257 = load i64, ptr %t2255
  %r2258 = load i64, ptr %t2256
  %r2259 = call i64 @rt_wadd(i64 %r2257, i64 %r2258, i64 7)
  store i64 %r2259, ptr %t2260
  %r2261 = load i64, ptr %t2260
  %r2262 = call i64 @rt_peek(i64 %r2261)
  store i64 %r2262, ptr %t2263
  %r2264 = load i64, ptr %t2253
  %r2265 = load i64, ptr %t2263
  %r2266 = icmp sgt i64 %r2264, %r2265
  %r2267 = zext i1 %r2266 to i64
  store i64 %r2267, ptr %t2268
  %r2269 = load i64, ptr %t2268
  %r2270 = icmp ne i64 %r2269, 0
  store i64 zeroinitializer, ptr %t2271
  br i1 %r2270, label %L2272, label %L2274
L2272:
  %r2275 = load i64, ptr %t2250
  store i64 %r2275, ptr %t2276
  store i64 8, ptr %t2277
  %r2278 = load i64, ptr %t2276
  %r2279 = load i64, ptr %t2277
  %r2280 = call i64 @rt_wadd(i64 %r2278, i64 %r2279, i64 7)
  store i64 %r2280, ptr %t2281
  %r2282 = load i64, ptr %t2281
  %r2283 = call i64 @rt_peek(i64 %r2282)
  store i64 %r2283, ptr %t2284
  %r2285 = load i64, ptr %t2284
  %r2286 = load i64, ptr %t2251
  store i64 %r2286, ptr %t2287
  %r2288 = load i64, ptr %t2287
  store i64 16, ptr %t2289
  %r2290 = load i64, ptr %t2289
  %r2291 = call i64 @rt_grown_cap(i64 %r2285,i64 %r2288,i64 %r2290)
  store i64 %r2291, ptr %t2292
  %r2293 = load i64, ptr %t2292
  store i64 %r2293, ptr %t2294
  %r2295 = load i64, ptr %t2250
  store i64 %r2295, ptr %t2296
  store i64 16, ptr %t2297
  %r2298 = load i64, ptr %t2296
  %r2299 = load i64, ptr %t2297
  %r2300 = call i64 @rt_wadd(i64 %r2298, i64 %r2299, i64 7)
  store i64 %r2300, ptr %t2301
  %r2302 = load i64, ptr %t2301
  %r2303 = load i64, ptr %t2250
  store i64 %r2303, ptr %t2304
  store i64 16, ptr %t2305
  %r2306 = load i64, ptr %t2304
  %r2307 = load i64, ptr %t2305
  %r2308 = call i64 @rt_wadd(i64 %r2306, i64 %r2307, i64 7)
  store i64 %r2308, ptr %t2309
  %r2310 = load i64, ptr %t2309
  %r2311 = call i64 @rt_peek(i64 %r2310)
  store i64 %r2311, ptr %t2312
  %r2313 = load i64, ptr %t2312
  %r2314 = load i64, ptr %t2294
  store i64 %r2314, ptr %t2315
  %r2316 = load i64, ptr %t2315
  %r2317 = call i64 @rt_resize(i64 %r2313,i64 %r2316)
  store i64 %r2317, ptr %t2318
  %r2319 = load i64, ptr %t2318
  %r2320 = call i64 @rt_poke(i64 %r2302,i64 %r2319)
  store i64 %r2320, ptr %t2321
  %r2322 = load i64, ptr %t2250
  store i64 %r2322, ptr %t2323
  store i64 8, ptr %t2324
  %r2325 = load i64, ptr %t2323
  %r2326 = load i64, ptr %t2324
  %r2327 = call i64 @rt_wadd(i64 %r2325, i64 %r2326, i64 7)
  store i64 %r2327, ptr %t2328
  %r2329 = load i64, ptr %t2328
  %r2330 = load i64, ptr %t2294
  store i64 %r2330, ptr %t2331
  %r2332 = load i64, ptr %t2331
  %r2333 = call i64 @rt_poke(i64 %r2329,i64 %r2332)
  store i64 %r2333, ptr %t2334
  store i64 0, ptr %t2271
  br label %L2274
L2274:
  %r2335 = load i64, ptr %t2271
  ret i64 %r2335
}
define i64 @rt_str_free(i64 %a67) {
entry:
  %t2336 = alloca i64
  %t2338 = alloca i64
  %t2339 = alloca i64
  %t2344 = alloca i64
  %t2351 = alloca i64
  %t2347 = alloca i64
  %t2355 = alloca i64
  %t2358 = alloca i64
  %t2360 = alloca i64
  %t2362 = alloca i64
  %t2363 = alloca i64
  %t2367 = alloca i64
  %t2370 = alloca i64
  %t2374 = alloca i64
  %t2375 = alloca i64
  %t2379 = alloca i64
  %t2381 = alloca i64
  %t2384 = alloca i64
  %t2386 = alloca i64
  %t2387 = alloca i64
  %t2391 = alloca i64
  %t2393 = alloca i64
  %t2396 = alloca i64
  %t2398 = alloca i64
  %t2400 = alloca i64
  %t2403 = alloca i64
  %t2404 = alloca i64
  %t2408 = alloca i64
  %t2411 = alloca i64
  %t2412 = alloca i64
  %t2415 = alloca i64
  %t2416 = alloca i64
  %t2420 = alloca i64
  %t2423 = alloca i64
  %t2424 = alloca i64
  %t2426 = alloca i64
  %t2429 = alloca i64
  %t2430 = alloca i64
  %t2434 = alloca i64
  %t2437 = alloca i64
  %t2438 = alloca i64
  store i64 %a67, ptr %t2336
  %r2337 = load i64, ptr %t2336
  store i64 %r2337, ptr %t2338
  store i64 -1, ptr %t2339
  %r2340 = load i64, ptr %t2338
  %r2341 = load i64, ptr %t2339
  %r2342 = icmp eq i64 %r2340, %r2341
  %r2343 = zext i1 %r2342 to i64
  store i64 %r2343, ptr %t2344
  %r2345 = load i64, ptr %t2344
  %r2346 = icmp ne i64 %r2345, 0
  store i64 zeroinitializer, ptr %t2347
  br i1 %r2346, label %L2348, label %L2350
L2348:
  store i64 0, ptr %t2351
  %r2352 = load i64, ptr %t2351
  ret i64 %r2352
L2353:
  store i64 0, ptr %t2347
  br label %L2350
L2350:
  %r2354 = load i64, ptr %t2336
  store i64 %r2354, ptr %t2355
  %r2356 = load i64, ptr %t2355
  %r2357 = call i64 @rt_sv_obj(i64 %r2356)
  store i64 %r2357, ptr %t2358
  %r2359 = load i64, ptr %t2358
  store i64 %r2359, ptr %t2360
  %r2361 = load i64, ptr %t2360
  store i64 %r2361, ptr %t2362
  store i64 16, ptr %t2363
  %r2364 = load i64, ptr %t2362
  %r2365 = load i64, ptr %t2363
  %r2366 = call i64 @rt_wadd(i64 %r2364, i64 %r2365, i64 7)
  store i64 %r2366, ptr %t2367
  %r2368 = load i64, ptr %t2367
  %r2369 = call i64 @rt_peek(i64 %r2368)
  store i64 %r2369, ptr %t2370
  %r2371 = load i64, ptr %t2370
  %r2372 = load i64, ptr %t2370
  call void @free(i64 %r2372)
  %r2373 = load i64, ptr %t2360
  store i64 %r2373, ptr %t2374
  store i64 16, ptr %t2375
  %r2376 = load i64, ptr %t2374
  %r2377 = load i64, ptr %t2375
  %r2378 = call i64 @rt_wadd(i64 %r2376, i64 %r2377, i64 7)
  store i64 %r2378, ptr %t2379
  %r2380 = load i64, ptr %t2379
  store i64 0, ptr %t2381
  %r2382 = load i64, ptr %t2381
  %r2383 = call i64 @rt_poke(i64 %r2380,i64 %r2382)
  store i64 %r2383, ptr %t2384
  %r2385 = load i64, ptr %t2360
  store i64 %r2385, ptr %t2386
  store i64 8, ptr %t2387
  %r2388 = load i64, ptr %t2386
  %r2389 = load i64, ptr %t2387
  %r2390 = call i64 @rt_wadd(i64 %r2388, i64 %r2389, i64 7)
  store i64 %r2390, ptr %t2391
  %r2392 = load i64, ptr %t2391
  store i64 -1, ptr %t2393
  %r2394 = load i64, ptr %t2393
  %r2395 = call i64 @rt_poke(i64 %r2392,i64 %r2394)
  store i64 %r2395, ptr %t2396
  %r2397 = load i64, ptr %t2360
  store i64 %r2397, ptr %t2398
  %r2399 = load i64, ptr %t2398
  store i64 3, ptr %t2400
  %r2401 = load i64, ptr %t2400
  %r2402 = call i64 @rt_st(i64 %r2401)
  store i64 %r2402, ptr %t2403
  store i64 1, ptr %t2404
  %r2405 = load i64, ptr %t2403
  %r2406 = load i64, ptr %t2404
  %r2407 = call i64 @rt_wsub(i64 %r2405, i64 %r2406, i64 7)
  store i64 %r2407, ptr %t2408
  %r2409 = load i64, ptr %t2408
  %r2410 = call i64 @rt_poke(i64 %r2399,i64 %r2409)
  store i64 %r2410, ptr %t2411
  store i64 3, ptr %t2412
  %r2413 = load i64, ptr %t2412
  %r2414 = load i64, ptr %t2336
  store i64 %r2414, ptr %t2415
  store i64 1, ptr %t2416
  %r2417 = load i64, ptr %t2415
  %r2418 = load i64, ptr %t2416
  %r2419 = call i64 @rt_wadd(i64 %r2417, i64 %r2418, i64 7)
  store i64 %r2419, ptr %t2420
  %r2421 = load i64, ptr %t2420
  %r2422 = call i64 @rt_set_st(i64 %r2413,i64 %r2421)
  store i64 %r2422, ptr %t2423
  store i64 4, ptr %t2424
  %r2425 = load i64, ptr %t2424
  store i64 4, ptr %t2426
  %r2427 = load i64, ptr %t2426
  %r2428 = call i64 @rt_st(i64 %r2427)
  store i64 %r2428, ptr %t2429
  store i64 1, ptr %t2430
  %r2431 = load i64, ptr %t2429
  %r2432 = load i64, ptr %t2430
  %r2433 = call i64 @rt_wsub(i64 %r2431, i64 %r2432, i64 7)
  store i64 %r2433, ptr %t2434
  %r2435 = load i64, ptr %t2434
  %r2436 = call i64 @rt_set_st(i64 %r2425,i64 %r2435)
  store i64 %r2436, ptr %t2437
  store i64 0, ptr %t2438
  %r2439 = load i64, ptr %t2438
  ret i64 %r2439
}
define i64 @rt_str_new() {
entry:
  %t2441 = alloca i64
  %r2440 = call i64 @rt_sv_handle()
  store i64 %r2440, ptr %t2441
  %r2442 = load i64, ptr %t2441
  ret i64 %r2442
}
define i64 @rt_str_copy(i64 %a68) {
entry:
  %t2443 = alloca i64
  %t2445 = alloca i64
  %t2448 = alloca i64
  %t2451 = alloca i64
  %t2453 = alloca i64
  %t2455 = alloca i64
  %t2457 = alloca i64
  %t2459 = alloca i64
  %t2460 = alloca i64
  %t2465 = alloca i64
  %t2473 = alloca i64
  %t2476 = alloca i64
  %t2478 = alloca i64
  %t2480 = alloca i64
  %t2483 = alloca i64
  %t2486 = alloca i64
  %t2488 = alloca i64
  %t2489 = alloca i64
  %t2493 = alloca i64
  %t2496 = alloca i64
  %t2499 = alloca i64
  %t2502 = alloca i64
  %t2503 = alloca i64
  %t2507 = alloca i64
  %t2510 = alloca i64
  %t2513 = alloca i64
  %t2519 = alloca i64
  %t2521 = alloca i64
  %t2524 = alloca i64
  %t2527 = alloca i64
  %t2468 = alloca i64
  %t2529 = alloca i64
  store i64 %a68, ptr %t2443
  %r2444 = load i64, ptr %t2443
  store i64 %r2444, ptr %t2445
  %r2446 = load i64, ptr %t2445
  %r2447 = call i64 @rt_sv_obj(i64 %r2446)
  store i64 %r2447, ptr %t2448
  %r2449 = load i64, ptr %t2448
  %r2450 = call i64 @rt_peek(i64 %r2449)
  store i64 %r2450, ptr %t2451
  %r2452 = load i64, ptr %t2451
  store i64 %r2452, ptr %t2453
  %r2454 = call i64 @rt_sv_handle()
  store i64 %r2454, ptr %t2455
  %r2456 = load i64, ptr %t2455
  store i64 %r2456, ptr %t2457
  %r2458 = load i64, ptr %t2453
  store i64 %r2458, ptr %t2459
  store i64 0, ptr %t2460
  %r2461 = load i64, ptr %t2459
  %r2462 = load i64, ptr %t2460
  %r2463 = icmp sgt i64 %r2461, %r2462
  %r2464 = zext i1 %r2463 to i64
  store i64 %r2464, ptr %t2465
  %r2466 = load i64, ptr %t2465
  %r2467 = icmp ne i64 %r2466, 0
  store i64 zeroinitializer, ptr %t2468
  br i1 %r2467, label %L2469, label %L2471
L2469:
  %r2472 = load i64, ptr %t2457
  store i64 %r2472, ptr %t2473
  %r2474 = load i64, ptr %t2473
  %r2475 = call i64 @rt_sv_obj(i64 %r2474)
  store i64 %r2475, ptr %t2476
  %r2477 = load i64, ptr %t2476
  store i64 %r2477, ptr %t2478
  %r2479 = load i64, ptr %t2478
  store i64 %r2479, ptr %t2480
  %r2481 = load i64, ptr %t2480
  %r2482 = load i64, ptr %t2453
  store i64 %r2482, ptr %t2483
  %r2484 = load i64, ptr %t2483
  %r2485 = call i64 @rt_s_reserve(i64 %r2481,i64 %r2484)
  store i64 %r2485, ptr %t2486
  %r2487 = load i64, ptr %t2478
  store i64 %r2487, ptr %t2488
  store i64 16, ptr %t2489
  %r2490 = load i64, ptr %t2488
  %r2491 = load i64, ptr %t2489
  %r2492 = call i64 @rt_wadd(i64 %r2490, i64 %r2491, i64 7)
  store i64 %r2492, ptr %t2493
  %r2494 = load i64, ptr %t2493
  %r2495 = call i64 @rt_peek(i64 %r2494)
  store i64 %r2495, ptr %t2496
  %r2497 = load i64, ptr %t2496
  %r2498 = load i64, ptr %t2443
  store i64 %r2498, ptr %t2499
  %r2500 = load i64, ptr %t2499
  %r2501 = call i64 @rt_sv_obj(i64 %r2500)
  store i64 %r2501, ptr %t2502
  store i64 16, ptr %t2503
  %r2504 = load i64, ptr %t2502
  %r2505 = load i64, ptr %t2503
  %r2506 = call i64 @rt_wadd(i64 %r2504, i64 %r2505, i64 7)
  store i64 %r2506, ptr %t2507
  %r2508 = load i64, ptr %t2507
  %r2509 = call i64 @rt_peek(i64 %r2508)
  store i64 %r2509, ptr %t2510
  %r2511 = load i64, ptr %t2510
  %r2512 = load i64, ptr %t2453
  store i64 %r2512, ptr %t2513
  %r2514 = load i64, ptr %t2513
  %r2515 = load i64, ptr %t2496
  %r2516 = load i64, ptr %t2510
  %r2517 = load i64, ptr %t2513
  %r2518 = call i64 @memcpy(i64 %r2515, i64 %r2516, i64 %r2517)
  store i64 %r2518, ptr %t2519
  %r2520 = load i64, ptr %t2478
  store i64 %r2520, ptr %t2521
  %r2522 = load i64, ptr %t2521
  %r2523 = load i64, ptr %t2453
  store i64 %r2523, ptr %t2524
  %r2525 = load i64, ptr %t2524
  %r2526 = call i64 @rt_poke(i64 %r2522,i64 %r2525)
  store i64 %r2526, ptr %t2527
  store i64 0, ptr %t2468
  br label %L2471
L2471:
  %r2528 = load i64, ptr %t2457
  store i64 %r2528, ptr %t2529
  %r2530 = load i64, ptr %t2529
  ret i64 %r2530
}
define i64 @rt_str_push_byte(i64 %a69,i64 %a70) {
entry:
  %t2531 = alloca i64
  %t2532 = alloca i64
  %t2534 = alloca i64
  %t2537 = alloca i64
  %t2539 = alloca i64
  %t2541 = alloca i64
  %t2544 = alloca i64
  %t2546 = alloca i64
  %t2548 = alloca i64
  %t2551 = alloca i64
  %t2552 = alloca i64
  %t2556 = alloca i64
  %t2559 = alloca i64
  %t2561 = alloca i64
  %t2562 = alloca i64
  %t2566 = alloca i64
  %t2569 = alloca i64
  %t2571 = alloca i64
  %t2575 = alloca i64
  %t2578 = alloca i64
  %t2581 = alloca i64
  %t2583 = alloca i64
  %t2586 = alloca i64
  %t2587 = alloca i64
  %t2591 = alloca i64
  %t2594 = alloca i64
  %t2595 = alloca i64
  store i64 %a69, ptr %t2531
  store i64 %a70, ptr %t2532
  %r2533 = load i64, ptr %t2531
  store i64 %r2533, ptr %t2534
  %r2535 = load i64, ptr %t2534
  %r2536 = call i64 @rt_sv_obj(i64 %r2535)
  store i64 %r2536, ptr %t2537
  %r2538 = load i64, ptr %t2537
  store i64 %r2538, ptr %t2539
  %r2540 = load i64, ptr %t2539
  store i64 %r2540, ptr %t2541
  %r2542 = load i64, ptr %t2541
  %r2543 = call i64 @rt_peek(i64 %r2542)
  store i64 %r2543, ptr %t2544
  %r2545 = load i64, ptr %t2544
  store i64 %r2545, ptr %t2546
  %r2547 = load i64, ptr %t2539
  store i64 %r2547, ptr %t2548
  %r2549 = load i64, ptr %t2548
  %r2550 = load i64, ptr %t2546
  store i64 %r2550, ptr %t2551
  store i64 1, ptr %t2552
  %r2553 = load i64, ptr %t2551
  %r2554 = load i64, ptr %t2552
  %r2555 = call i64 @rt_wadd(i64 %r2553, i64 %r2554, i64 7)
  store i64 %r2555, ptr %t2556
  %r2557 = load i64, ptr %t2556
  %r2558 = call i64 @rt_s_reserve(i64 %r2549,i64 %r2557)
  store i64 %r2558, ptr %t2559
  %r2560 = load i64, ptr %t2539
  store i64 %r2560, ptr %t2561
  store i64 16, ptr %t2562
  %r2563 = load i64, ptr %t2561
  %r2564 = load i64, ptr %t2562
  %r2565 = call i64 @rt_wadd(i64 %r2563, i64 %r2564, i64 7)
  store i64 %r2565, ptr %t2566
  %r2567 = load i64, ptr %t2566
  %r2568 = call i64 @rt_peek(i64 %r2567)
  store i64 %r2568, ptr %t2569
  %r2570 = load i64, ptr %t2546
  store i64 %r2570, ptr %t2571
  %r2572 = load i64, ptr %t2569
  %r2573 = load i64, ptr %t2571
  %r2574 = call i64 @rt_wadd(i64 %r2572, i64 %r2573, i64 7)
  store i64 %r2574, ptr %t2575
  %r2576 = load i64, ptr %t2575
  %r2577 = load i64, ptr %t2532
  store i64 %r2577, ptr %t2578
  %r2579 = load i64, ptr %t2578
  %r2580 = call i64 @rt_poke8(i64 %r2576,i64 %r2579)
  store i64 %r2580, ptr %t2581
  %r2582 = load i64, ptr %t2539
  store i64 %r2582, ptr %t2583
  %r2584 = load i64, ptr %t2583
  %r2585 = load i64, ptr %t2546
  store i64 %r2585, ptr %t2586
  store i64 1, ptr %t2587
  %r2588 = load i64, ptr %t2586
  %r2589 = load i64, ptr %t2587
  %r2590 = call i64 @rt_wadd(i64 %r2588, i64 %r2589, i64 7)
  store i64 %r2590, ptr %t2591
  %r2592 = load i64, ptr %t2591
  %r2593 = call i64 @rt_poke(i64 %r2584,i64 %r2592)
  store i64 %r2593, ptr %t2594
  store i64 0, ptr %t2595
  %r2596 = load i64, ptr %t2595
  ret i64 %r2596
}
define i64 @rt_str_push_char(i64 %a71,i64 %a72) {
entry:
  %t2597 = alloca i64
  %t2598 = alloca i64
  %t2600 = alloca i64
  %t2601 = alloca i64
  %t2606 = alloca i64
  %t2614 = alloca i64
  %t2617 = alloca i64
  %t2620 = alloca i64
  %t2622 = alloca i64
  %t2623 = alloca i64
  %t2628 = alloca i64
  %t2636 = alloca i64
  %t2638 = alloca i64
  %t2640 = alloca i64
  %t2641 = alloca i64
  %t2645 = alloca i64
  %t2649 = alloca i64
  %t2652 = alloca i64
  %t2654 = alloca i64
  %t2656 = alloca i64
  %t2658 = alloca i64
  %t2659 = alloca i64
  %t2663 = alloca i64
  %t2667 = alloca i64
  %t2670 = alloca i64
  %t2672 = alloca i64
  %t2673 = alloca i64
  %t2678 = alloca i64
  %t2686 = alloca i64
  %t2688 = alloca i64
  %t2690 = alloca i64
  %t2691 = alloca i64
  %t2695 = alloca i64
  %t2699 = alloca i64
  %t2702 = alloca i64
  %t2704 = alloca i64
  %t2706 = alloca i64
  %t2708 = alloca i64
  %t2709 = alloca i64
  %t2713 = alloca i64
  %t2714 = alloca i64
  %t2718 = alloca i64
  %t2722 = alloca i64
  %t2725 = alloca i64
  %t2727 = alloca i64
  %t2729 = alloca i64
  %t2731 = alloca i64
  %t2732 = alloca i64
  %t2736 = alloca i64
  %t2740 = alloca i64
  %t2743 = alloca i64
  %t2745 = alloca i64
  %t2747 = alloca i64
  %t2749 = alloca i64
  %t2750 = alloca i64
  %t2754 = alloca i64
  %t2758 = alloca i64
  %t2761 = alloca i64
  %t2763 = alloca i64
  %t2765 = alloca i64
  %t2767 = alloca i64
  %t2768 = alloca i64
  %t2772 = alloca i64
  %t2773 = alloca i64
  %t2777 = alloca i64
  %t2781 = alloca i64
  %t2784 = alloca i64
  %t2786 = alloca i64
  %t2788 = alloca i64
  %t2790 = alloca i64
  %t2791 = alloca i64
  %t2795 = alloca i64
  %t2796 = alloca i64
  %t2800 = alloca i64
  %t2804 = alloca i64
  %t2807 = alloca i64
  %t2809 = alloca i64
  %t2811 = alloca i64
  %t2813 = alloca i64
  %t2814 = alloca i64
  %t2818 = alloca i64
  %t2822 = alloca i64
  %t2825 = alloca i64
  %t2681 = alloca i64
  %t2631 = alloca i64
  %t2609 = alloca i64
  %t2828 = alloca i64
  store i64 %a71, ptr %t2597
  store i64 %a72, ptr %t2598
  %r2599 = load i64, ptr %t2598
  store i64 %r2599, ptr %t2600
  store i64 128, ptr %t2601
  %r2602 = load i64, ptr %t2600
  %r2603 = load i64, ptr %t2601
  %r2604 = icmp slt i64 %r2602, %r2603
  %r2605 = zext i1 %r2604 to i64
  store i64 %r2605, ptr %t2606
  %r2607 = load i64, ptr %t2606
  %r2608 = icmp ne i64 %r2607, 0
  store i64 zeroinitializer, ptr %t2609
  br i1 %r2608, label %L2610, label %L2611
L2610:
  %r2613 = load i64, ptr %t2597
  store i64 %r2613, ptr %t2614
  %r2615 = load i64, ptr %t2614
  %r2616 = load i64, ptr %t2598
  store i64 %r2616, ptr %t2617
  %r2618 = load i64, ptr %t2617
  %r2619 = call i64 @rt_str_push_byte(i64 %r2615,i64 %r2618)
  store i64 %r2619, ptr %t2620
  store i64 0, ptr %t2609
  br label %L2612
L2611:
  %r2621 = load i64, ptr %t2598
  store i64 %r2621, ptr %t2622
  store i64 2048, ptr %t2623
  %r2624 = load i64, ptr %t2622
  %r2625 = load i64, ptr %t2623
  %r2626 = icmp slt i64 %r2624, %r2625
  %r2627 = zext i1 %r2626 to i64
  store i64 %r2627, ptr %t2628
  %r2629 = load i64, ptr %t2628
  %r2630 = icmp ne i64 %r2629, 0
  store i64 zeroinitializer, ptr %t2631
  br i1 %r2630, label %L2632, label %L2633
L2632:
  %r2635 = load i64, ptr %t2597
  store i64 %r2635, ptr %t2636
  %r2637 = load i64, ptr %t2636
  store i64 192, ptr %t2638
  %r2639 = load i64, ptr %t2598
  store i64 %r2639, ptr %t2640
  store i64 64, ptr %t2641
  %r2642 = load i64, ptr %t2640
  %r2643 = load i64, ptr %t2641
  %r2644 = call i64 @rt_wquotient(i64 %r2642, i64 %r2643, i64 7)
  store i64 %r2644, ptr %t2645
  %r2646 = load i64, ptr %t2638
  %r2647 = load i64, ptr %t2645
  %r2648 = call i64 @rt_wadd(i64 %r2646, i64 %r2647, i64 7)
  store i64 %r2648, ptr %t2649
  %r2650 = load i64, ptr %t2649
  %r2651 = call i64 @rt_str_push_byte(i64 %r2637,i64 %r2650)
  store i64 %r2651, ptr %t2652
  %r2653 = load i64, ptr %t2597
  store i64 %r2653, ptr %t2654
  %r2655 = load i64, ptr %t2654
  store i64 128, ptr %t2656
  %r2657 = load i64, ptr %t2598
  store i64 %r2657, ptr %t2658
  store i64 64, ptr %t2659
  %r2660 = load i64, ptr %t2658
  %r2661 = load i64, ptr %t2659
  %r2662 = call i64 @rt_wremainder(i64 %r2660, i64 %r2661, i64 7)
  store i64 %r2662, ptr %t2663
  %r2664 = load i64, ptr %t2656
  %r2665 = load i64, ptr %t2663
  %r2666 = call i64 @rt_wadd(i64 %r2664, i64 %r2665, i64 7)
  store i64 %r2666, ptr %t2667
  %r2668 = load i64, ptr %t2667
  %r2669 = call i64 @rt_str_push_byte(i64 %r2655,i64 %r2668)
  store i64 %r2669, ptr %t2670
  store i64 0, ptr %t2631
  br label %L2634
L2633:
  %r2671 = load i64, ptr %t2598
  store i64 %r2671, ptr %t2672
  store i64 65536, ptr %t2673
  %r2674 = load i64, ptr %t2672
  %r2675 = load i64, ptr %t2673
  %r2676 = icmp slt i64 %r2674, %r2675
  %r2677 = zext i1 %r2676 to i64
  store i64 %r2677, ptr %t2678
  %r2679 = load i64, ptr %t2678
  %r2680 = icmp ne i64 %r2679, 0
  store i64 zeroinitializer, ptr %t2681
  br i1 %r2680, label %L2682, label %L2683
L2682:
  %r2685 = load i64, ptr %t2597
  store i64 %r2685, ptr %t2686
  %r2687 = load i64, ptr %t2686
  store i64 224, ptr %t2688
  %r2689 = load i64, ptr %t2598
  store i64 %r2689, ptr %t2690
  store i64 4096, ptr %t2691
  %r2692 = load i64, ptr %t2690
  %r2693 = load i64, ptr %t2691
  %r2694 = call i64 @rt_wquotient(i64 %r2692, i64 %r2693, i64 7)
  store i64 %r2694, ptr %t2695
  %r2696 = load i64, ptr %t2688
  %r2697 = load i64, ptr %t2695
  %r2698 = call i64 @rt_wadd(i64 %r2696, i64 %r2697, i64 7)
  store i64 %r2698, ptr %t2699
  %r2700 = load i64, ptr %t2699
  %r2701 = call i64 @rt_str_push_byte(i64 %r2687,i64 %r2700)
  store i64 %r2701, ptr %t2702
  %r2703 = load i64, ptr %t2597
  store i64 %r2703, ptr %t2704
  %r2705 = load i64, ptr %t2704
  store i64 128, ptr %t2706
  %r2707 = load i64, ptr %t2598
  store i64 %r2707, ptr %t2708
  store i64 64, ptr %t2709
  %r2710 = load i64, ptr %t2708
  %r2711 = load i64, ptr %t2709
  %r2712 = call i64 @rt_wquotient(i64 %r2710, i64 %r2711, i64 7)
  store i64 %r2712, ptr %t2713
  store i64 64, ptr %t2714
  %r2715 = load i64, ptr %t2713
  %r2716 = load i64, ptr %t2714
  %r2717 = call i64 @rt_wremainder(i64 %r2715, i64 %r2716, i64 7)
  store i64 %r2717, ptr %t2718
  %r2719 = load i64, ptr %t2706
  %r2720 = load i64, ptr %t2718
  %r2721 = call i64 @rt_wadd(i64 %r2719, i64 %r2720, i64 7)
  store i64 %r2721, ptr %t2722
  %r2723 = load i64, ptr %t2722
  %r2724 = call i64 @rt_str_push_byte(i64 %r2705,i64 %r2723)
  store i64 %r2724, ptr %t2725
  %r2726 = load i64, ptr %t2597
  store i64 %r2726, ptr %t2727
  %r2728 = load i64, ptr %t2727
  store i64 128, ptr %t2729
  %r2730 = load i64, ptr %t2598
  store i64 %r2730, ptr %t2731
  store i64 64, ptr %t2732
  %r2733 = load i64, ptr %t2731
  %r2734 = load i64, ptr %t2732
  %r2735 = call i64 @rt_wremainder(i64 %r2733, i64 %r2734, i64 7)
  store i64 %r2735, ptr %t2736
  %r2737 = load i64, ptr %t2729
  %r2738 = load i64, ptr %t2736
  %r2739 = call i64 @rt_wadd(i64 %r2737, i64 %r2738, i64 7)
  store i64 %r2739, ptr %t2740
  %r2741 = load i64, ptr %t2740
  %r2742 = call i64 @rt_str_push_byte(i64 %r2728,i64 %r2741)
  store i64 %r2742, ptr %t2743
  store i64 0, ptr %t2681
  br label %L2684
L2683:
  %r2744 = load i64, ptr %t2597
  store i64 %r2744, ptr %t2745
  %r2746 = load i64, ptr %t2745
  store i64 240, ptr %t2747
  %r2748 = load i64, ptr %t2598
  store i64 %r2748, ptr %t2749
  store i64 262144, ptr %t2750
  %r2751 = load i64, ptr %t2749
  %r2752 = load i64, ptr %t2750
  %r2753 = call i64 @rt_wquotient(i64 %r2751, i64 %r2752, i64 7)
  store i64 %r2753, ptr %t2754
  %r2755 = load i64, ptr %t2747
  %r2756 = load i64, ptr %t2754
  %r2757 = call i64 @rt_wadd(i64 %r2755, i64 %r2756, i64 7)
  store i64 %r2757, ptr %t2758
  %r2759 = load i64, ptr %t2758
  %r2760 = call i64 @rt_str_push_byte(i64 %r2746,i64 %r2759)
  store i64 %r2760, ptr %t2761
  %r2762 = load i64, ptr %t2597
  store i64 %r2762, ptr %t2763
  %r2764 = load i64, ptr %t2763
  store i64 128, ptr %t2765
  %r2766 = load i64, ptr %t2598
  store i64 %r2766, ptr %t2767
  store i64 4096, ptr %t2768
  %r2769 = load i64, ptr %t2767
  %r2770 = load i64, ptr %t2768
  %r2771 = call i64 @rt_wquotient(i64 %r2769, i64 %r2770, i64 7)
  store i64 %r2771, ptr %t2772
  store i64 64, ptr %t2773
  %r2774 = load i64, ptr %t2772
  %r2775 = load i64, ptr %t2773
  %r2776 = call i64 @rt_wremainder(i64 %r2774, i64 %r2775, i64 7)
  store i64 %r2776, ptr %t2777
  %r2778 = load i64, ptr %t2765
  %r2779 = load i64, ptr %t2777
  %r2780 = call i64 @rt_wadd(i64 %r2778, i64 %r2779, i64 7)
  store i64 %r2780, ptr %t2781
  %r2782 = load i64, ptr %t2781
  %r2783 = call i64 @rt_str_push_byte(i64 %r2764,i64 %r2782)
  store i64 %r2783, ptr %t2784
  %r2785 = load i64, ptr %t2597
  store i64 %r2785, ptr %t2786
  %r2787 = load i64, ptr %t2786
  store i64 128, ptr %t2788
  %r2789 = load i64, ptr %t2598
  store i64 %r2789, ptr %t2790
  store i64 64, ptr %t2791
  %r2792 = load i64, ptr %t2790
  %r2793 = load i64, ptr %t2791
  %r2794 = call i64 @rt_wquotient(i64 %r2792, i64 %r2793, i64 7)
  store i64 %r2794, ptr %t2795
  store i64 64, ptr %t2796
  %r2797 = load i64, ptr %t2795
  %r2798 = load i64, ptr %t2796
  %r2799 = call i64 @rt_wremainder(i64 %r2797, i64 %r2798, i64 7)
  store i64 %r2799, ptr %t2800
  %r2801 = load i64, ptr %t2788
  %r2802 = load i64, ptr %t2800
  %r2803 = call i64 @rt_wadd(i64 %r2801, i64 %r2802, i64 7)
  store i64 %r2803, ptr %t2804
  %r2805 = load i64, ptr %t2804
  %r2806 = call i64 @rt_str_push_byte(i64 %r2787,i64 %r2805)
  store i64 %r2806, ptr %t2807
  %r2808 = load i64, ptr %t2597
  store i64 %r2808, ptr %t2809
  %r2810 = load i64, ptr %t2809
  store i64 128, ptr %t2811
  %r2812 = load i64, ptr %t2598
  store i64 %r2812, ptr %t2813
  store i64 64, ptr %t2814
  %r2815 = load i64, ptr %t2813
  %r2816 = load i64, ptr %t2814
  %r2817 = call i64 @rt_wremainder(i64 %r2815, i64 %r2816, i64 7)
  store i64 %r2817, ptr %t2818
  %r2819 = load i64, ptr %t2811
  %r2820 = load i64, ptr %t2818
  %r2821 = call i64 @rt_wadd(i64 %r2819, i64 %r2820, i64 7)
  store i64 %r2821, ptr %t2822
  %r2823 = load i64, ptr %t2822
  %r2824 = call i64 @rt_str_push_byte(i64 %r2810,i64 %r2823)
  store i64 %r2824, ptr %t2825
  store i64 0, ptr %t2681
  br label %L2684
L2684:
  %r2826 = load i64, ptr %t2681
  store i64 %r2826, ptr %t2631
  br label %L2634
L2634:
  %r2827 = load i64, ptr %t2631
  store i64 %r2827, ptr %t2609
  br label %L2612
L2612:
  store i64 0, ptr %t2828
  %r2829 = load i64, ptr %t2828
  ret i64 %r2829
}
define i64 @rt_str_len(i64 %a73) {
entry:
  %t2830 = alloca i64
  %t2832 = alloca i64
  %t2835 = alloca i64
  %t2838 = alloca i64
  store i64 %a73, ptr %t2830
  %r2831 = load i64, ptr %t2830
  store i64 %r2831, ptr %t2832
  %r2833 = load i64, ptr %t2832
  %r2834 = call i64 @rt_sv_obj(i64 %r2833)
  store i64 %r2834, ptr %t2835
  %r2836 = load i64, ptr %t2835
  %r2837 = call i64 @rt_peek(i64 %r2836)
  store i64 %r2837, ptr %t2838
  %r2839 = load i64, ptr %t2838
  ret i64 %r2839
}
define i64 @rt_str_cstr(i64 %a74) {
entry:
  %t2840 = alloca i64
  %t2842 = alloca i64
  %t2845 = alloca i64
  %t2847 = alloca i64
  %t2849 = alloca i64
  %t2852 = alloca i64
  %t2855 = alloca i64
  %t2856 = alloca i64
  %t2860 = alloca i64
  %t2863 = alloca i64
  %t2865 = alloca i64
  %t2866 = alloca i64
  %t2870 = alloca i64
  %t2873 = alloca i64
  %t2875 = alloca i64
  %t2878 = alloca i64
  %t2882 = alloca i64
  %t2884 = alloca i64
  %t2887 = alloca i64
  %t2889 = alloca i64
  %t2890 = alloca i64
  %t2894 = alloca i64
  %t2897 = alloca i64
  store i64 %a74, ptr %t2840
  %r2841 = load i64, ptr %t2840
  store i64 %r2841, ptr %t2842
  %r2843 = load i64, ptr %t2842
  %r2844 = call i64 @rt_sv_obj(i64 %r2843)
  store i64 %r2844, ptr %t2845
  %r2846 = load i64, ptr %t2845
  store i64 %r2846, ptr %t2847
  %r2848 = load i64, ptr %t2847
  store i64 %r2848, ptr %t2849
  %r2850 = load i64, ptr %t2849
  %r2851 = load i64, ptr %t2847
  store i64 %r2851, ptr %t2852
  %r2853 = load i64, ptr %t2852
  %r2854 = call i64 @rt_peek(i64 %r2853)
  store i64 %r2854, ptr %t2855
  store i64 1, ptr %t2856
  %r2857 = load i64, ptr %t2855
  %r2858 = load i64, ptr %t2856
  %r2859 = call i64 @rt_wadd(i64 %r2857, i64 %r2858, i64 7)
  store i64 %r2859, ptr %t2860
  %r2861 = load i64, ptr %t2860
  %r2862 = call i64 @rt_s_reserve(i64 %r2850,i64 %r2861)
  store i64 %r2862, ptr %t2863
  %r2864 = load i64, ptr %t2847
  store i64 %r2864, ptr %t2865
  store i64 16, ptr %t2866
  %r2867 = load i64, ptr %t2865
  %r2868 = load i64, ptr %t2866
  %r2869 = call i64 @rt_wadd(i64 %r2867, i64 %r2868, i64 7)
  store i64 %r2869, ptr %t2870
  %r2871 = load i64, ptr %t2870
  %r2872 = call i64 @rt_peek(i64 %r2871)
  store i64 %r2872, ptr %t2873
  %r2874 = load i64, ptr %t2847
  store i64 %r2874, ptr %t2875
  %r2876 = load i64, ptr %t2875
  %r2877 = call i64 @rt_peek(i64 %r2876)
  store i64 %r2877, ptr %t2878
  %r2879 = load i64, ptr %t2873
  %r2880 = load i64, ptr %t2878
  %r2881 = call i64 @rt_wadd(i64 %r2879, i64 %r2880, i64 7)
  store i64 %r2881, ptr %t2882
  %r2883 = load i64, ptr %t2882
  store i64 0, ptr %t2884
  %r2885 = load i64, ptr %t2884
  %r2886 = call i64 @rt_poke8(i64 %r2883,i64 %r2885)
  store i64 %r2886, ptr %t2887
  %r2888 = load i64, ptr %t2847
  store i64 %r2888, ptr %t2889
  store i64 16, ptr %t2890
  %r2891 = load i64, ptr %t2889
  %r2892 = load i64, ptr %t2890
  %r2893 = call i64 @rt_wadd(i64 %r2891, i64 %r2892, i64 7)
  store i64 %r2893, ptr %t2894
  %r2895 = load i64, ptr %t2894
  %r2896 = call i64 @rt_peek(i64 %r2895)
  store i64 %r2896, ptr %t2897
  %r2898 = load i64, ptr %t2897
  ret i64 %r2898
}
define i64 @rt_s_append(i64 %a75,i64 %a76,i64 %a77) {
entry:
  %t2899 = alloca i64
  %t2900 = alloca i64
  %t2901 = alloca i64
  %t2903 = alloca i64
  %t2906 = alloca i64
  %t2908 = alloca i64
  %t2910 = alloca i64
  %t2913 = alloca i64
  %t2915 = alloca i64
  %t2917 = alloca i64
  %t2918 = alloca i64
  %t2923 = alloca i64
  %t2931 = alloca i64
  %t2934 = alloca i64
  %t2936 = alloca i64
  %t2940 = alloca i64
  %t2943 = alloca i64
  %t2945 = alloca i64
  %t2946 = alloca i64
  %t2950 = alloca i64
  %t2953 = alloca i64
  %t2955 = alloca i64
  %t2959 = alloca i64
  %t2962 = alloca i64
  %t2965 = alloca i64
  %t2971 = alloca i64
  %t2926 = alloca i64
  %t2973 = alloca i64
  %t2976 = alloca i64
  %t2978 = alloca i64
  %t2982 = alloca i64
  %t2985 = alloca i64
  store i64 %a75, ptr %t2899
  store i64 %a76, ptr %t2900
  store i64 %a77, ptr %t2901
  %r2902 = load i64, ptr %t2899
  store i64 %r2902, ptr %t2903
  %r2904 = load i64, ptr %t2903
  %r2905 = call i64 @rt_sv_obj(i64 %r2904)
  store i64 %r2905, ptr %t2906
  %r2907 = load i64, ptr %t2906
  store i64 %r2907, ptr %t2908
  %r2909 = load i64, ptr %t2908
  store i64 %r2909, ptr %t2910
  %r2911 = load i64, ptr %t2910
  %r2912 = call i64 @rt_peek(i64 %r2911)
  store i64 %r2912, ptr %t2913
  %r2914 = load i64, ptr %t2913
  store i64 %r2914, ptr %t2915
  %r2916 = load i64, ptr %t2901
  store i64 %r2916, ptr %t2917
  store i64 0, ptr %t2918
  %r2919 = load i64, ptr %t2917
  %r2920 = load i64, ptr %t2918
  %r2921 = icmp sgt i64 %r2919, %r2920
  %r2922 = zext i1 %r2921 to i64
  store i64 %r2922, ptr %t2923
  %r2924 = load i64, ptr %t2923
  %r2925 = icmp ne i64 %r2924, 0
  store i64 zeroinitializer, ptr %t2926
  br i1 %r2925, label %L2927, label %L2929
L2927:
  %r2930 = load i64, ptr %t2908
  store i64 %r2930, ptr %t2931
  %r2932 = load i64, ptr %t2931
  %r2933 = load i64, ptr %t2915
  store i64 %r2933, ptr %t2934
  %r2935 = load i64, ptr %t2901
  store i64 %r2935, ptr %t2936
  %r2937 = load i64, ptr %t2934
  %r2938 = load i64, ptr %t2936
  %r2939 = call i64 @rt_wadd(i64 %r2937, i64 %r2938, i64 7)
  store i64 %r2939, ptr %t2940
  %r2941 = load i64, ptr %t2940
  %r2942 = call i64 @rt_s_reserve(i64 %r2932,i64 %r2941)
  store i64 %r2942, ptr %t2943
  %r2944 = load i64, ptr %t2908
  store i64 %r2944, ptr %t2945
  store i64 16, ptr %t2946
  %r2947 = load i64, ptr %t2945
  %r2948 = load i64, ptr %t2946
  %r2949 = call i64 @rt_wadd(i64 %r2947, i64 %r2948, i64 7)
  store i64 %r2949, ptr %t2950
  %r2951 = load i64, ptr %t2950
  %r2952 = call i64 @rt_peek(i64 %r2951)
  store i64 %r2952, ptr %t2953
  %r2954 = load i64, ptr %t2915
  store i64 %r2954, ptr %t2955
  %r2956 = load i64, ptr %t2953
  %r2957 = load i64, ptr %t2955
  %r2958 = call i64 @rt_wadd(i64 %r2956, i64 %r2957, i64 7)
  store i64 %r2958, ptr %t2959
  %r2960 = load i64, ptr %t2959
  %r2961 = load i64, ptr %t2900
  store i64 %r2961, ptr %t2962
  %r2963 = load i64, ptr %t2962
  %r2964 = load i64, ptr %t2901
  store i64 %r2964, ptr %t2965
  %r2966 = load i64, ptr %t2965
  %r2967 = load i64, ptr %t2959
  %r2968 = load i64, ptr %t2962
  %r2969 = load i64, ptr %t2965
  %r2970 = call i64 @memcpy(i64 %r2967, i64 %r2968, i64 %r2969)
  store i64 %r2970, ptr %t2971
  store i64 0, ptr %t2926
  br label %L2929
L2929:
  %r2972 = load i64, ptr %t2908
  store i64 %r2972, ptr %t2973
  %r2974 = load i64, ptr %t2973
  %r2975 = load i64, ptr %t2915
  store i64 %r2975, ptr %t2976
  %r2977 = load i64, ptr %t2901
  store i64 %r2977, ptr %t2978
  %r2979 = load i64, ptr %t2976
  %r2980 = load i64, ptr %t2978
  %r2981 = call i64 @rt_wadd(i64 %r2979, i64 %r2980, i64 7)
  store i64 %r2981, ptr %t2982
  %r2983 = load i64, ptr %t2982
  %r2984 = call i64 @rt_poke(i64 %r2974,i64 %r2983)
  store i64 %r2984, ptr %t2985
  ret i64 0
}
define i64 @rt_str_push_handle(i64 %a78,i64 %a79) {
entry:
  %t2986 = alloca i64
  %t2987 = alloca i64
  %t2989 = alloca i64
  %t2992 = alloca i64
  %t2995 = alloca i64
  %t2997 = alloca i64
  %t2999 = alloca i64
  %t3002 = alloca i64
  %t3004 = alloca i64
  %t3006 = alloca i64
  %t3009 = alloca i64
  %t3011 = alloca i64
  %t3013 = alloca i64
  %t3014 = alloca i64
  %t3019 = alloca i64
  %t3027 = alloca i64
  %t3030 = alloca i64
  %t3032 = alloca i64
  %t3036 = alloca i64
  %t3039 = alloca i64
  %t3041 = alloca i64
  %t3042 = alloca i64
  %t3046 = alloca i64
  %t3049 = alloca i64
  %t3051 = alloca i64
  %t3055 = alloca i64
  %t3058 = alloca i64
  %t3061 = alloca i64
  %t3062 = alloca i64
  %t3066 = alloca i64
  %t3069 = alloca i64
  %t3072 = alloca i64
  %t3078 = alloca i64
  %t3022 = alloca i64
  %t3080 = alloca i64
  %t3083 = alloca i64
  %t3085 = alloca i64
  %t3089 = alloca i64
  %t3092 = alloca i64
  %t3093 = alloca i64
  store i64 %a78, ptr %t2986
  store i64 %a79, ptr %t2987
  %r2988 = load i64, ptr %t2987
  store i64 %r2988, ptr %t2989
  %r2990 = load i64, ptr %t2989
  %r2991 = call i64 @rt_sv_obj(i64 %r2990)
  store i64 %r2991, ptr %t2992
  %r2993 = load i64, ptr %t2992
  %r2994 = call i64 @rt_peek(i64 %r2993)
  store i64 %r2994, ptr %t2995
  %r2996 = load i64, ptr %t2995
  store i64 %r2996, ptr %t2997
  %r2998 = load i64, ptr %t2986
  store i64 %r2998, ptr %t2999
  %r3000 = load i64, ptr %t2999
  %r3001 = call i64 @rt_sv_obj(i64 %r3000)
  store i64 %r3001, ptr %t3002
  %r3003 = load i64, ptr %t3002
  store i64 %r3003, ptr %t3004
  %r3005 = load i64, ptr %t3004
  store i64 %r3005, ptr %t3006
  %r3007 = load i64, ptr %t3006
  %r3008 = call i64 @rt_peek(i64 %r3007)
  store i64 %r3008, ptr %t3009
  %r3010 = load i64, ptr %t3009
  store i64 %r3010, ptr %t3011
  %r3012 = load i64, ptr %t2997
  store i64 %r3012, ptr %t3013
  store i64 0, ptr %t3014
  %r3015 = load i64, ptr %t3013
  %r3016 = load i64, ptr %t3014
  %r3017 = icmp sgt i64 %r3015, %r3016
  %r3018 = zext i1 %r3017 to i64
  store i64 %r3018, ptr %t3019
  %r3020 = load i64, ptr %t3019
  %r3021 = icmp ne i64 %r3020, 0
  store i64 zeroinitializer, ptr %t3022
  br i1 %r3021, label %L3023, label %L3025
L3023:
  %r3026 = load i64, ptr %t3004
  store i64 %r3026, ptr %t3027
  %r3028 = load i64, ptr %t3027
  %r3029 = load i64, ptr %t3011
  store i64 %r3029, ptr %t3030
  %r3031 = load i64, ptr %t2997
  store i64 %r3031, ptr %t3032
  %r3033 = load i64, ptr %t3030
  %r3034 = load i64, ptr %t3032
  %r3035 = call i64 @rt_wadd(i64 %r3033, i64 %r3034, i64 7)
  store i64 %r3035, ptr %t3036
  %r3037 = load i64, ptr %t3036
  %r3038 = call i64 @rt_s_reserve(i64 %r3028,i64 %r3037)
  store i64 %r3038, ptr %t3039
  %r3040 = load i64, ptr %t3004
  store i64 %r3040, ptr %t3041
  store i64 16, ptr %t3042
  %r3043 = load i64, ptr %t3041
  %r3044 = load i64, ptr %t3042
  %r3045 = call i64 @rt_wadd(i64 %r3043, i64 %r3044, i64 7)
  store i64 %r3045, ptr %t3046
  %r3047 = load i64, ptr %t3046
  %r3048 = call i64 @rt_peek(i64 %r3047)
  store i64 %r3048, ptr %t3049
  %r3050 = load i64, ptr %t3011
  store i64 %r3050, ptr %t3051
  %r3052 = load i64, ptr %t3049
  %r3053 = load i64, ptr %t3051
  %r3054 = call i64 @rt_wadd(i64 %r3052, i64 %r3053, i64 7)
  store i64 %r3054, ptr %t3055
  %r3056 = load i64, ptr %t3055
  %r3057 = load i64, ptr %t2987
  store i64 %r3057, ptr %t3058
  %r3059 = load i64, ptr %t3058
  %r3060 = call i64 @rt_sv_obj(i64 %r3059)
  store i64 %r3060, ptr %t3061
  store i64 16, ptr %t3062
  %r3063 = load i64, ptr %t3061
  %r3064 = load i64, ptr %t3062
  %r3065 = call i64 @rt_wadd(i64 %r3063, i64 %r3064, i64 7)
  store i64 %r3065, ptr %t3066
  %r3067 = load i64, ptr %t3066
  %r3068 = call i64 @rt_peek(i64 %r3067)
  store i64 %r3068, ptr %t3069
  %r3070 = load i64, ptr %t3069
  %r3071 = load i64, ptr %t2997
  store i64 %r3071, ptr %t3072
  %r3073 = load i64, ptr %t3072
  %r3074 = load i64, ptr %t3055
  %r3075 = load i64, ptr %t3069
  %r3076 = load i64, ptr %t3072
  %r3077 = call i64 @memcpy(i64 %r3074, i64 %r3075, i64 %r3076)
  store i64 %r3077, ptr %t3078
  store i64 0, ptr %t3022
  br label %L3025
L3025:
  %r3079 = load i64, ptr %t3004
  store i64 %r3079, ptr %t3080
  %r3081 = load i64, ptr %t3080
  %r3082 = load i64, ptr %t3011
  store i64 %r3082, ptr %t3083
  %r3084 = load i64, ptr %t2997
  store i64 %r3084, ptr %t3085
  %r3086 = load i64, ptr %t3083
  %r3087 = load i64, ptr %t3085
  %r3088 = call i64 @rt_wadd(i64 %r3086, i64 %r3087, i64 7)
  store i64 %r3088, ptr %t3089
  %r3090 = load i64, ptr %t3089
  %r3091 = call i64 @rt_poke(i64 %r3081,i64 %r3090)
  store i64 %r3091, ptr %t3092
  store i64 0, ptr %t3093
  %r3094 = load i64, ptr %t3093
  ret i64 %r3094
}
define i64 @rt_str_push_cstr(i64 %a80,i64 %a81) {
entry:
  %t3095 = alloca i64
  %t3096 = alloca i64
  %t3097 = alloca i64
  %t3099 = alloca i64
  %t3104 = alloca i64
  %t3106 = alloca i64
  %t3110 = alloca i64
  %t3113 = alloca i64
  %t3114 = alloca i64
  %t3119 = alloca i64
  %t3122 = alloca i64
  %t3126 = alloca i64
  %t3129 = alloca i64
  %t3132 = alloca i64
  %t3135 = alloca i64
  %t3138 = alloca i64
  %t3139 = alloca i64
  store i64 %a80, ptr %t3095
  store i64 %a81, ptr %t3096
  store i64 0, ptr %t3097
  %r3098 = load i64, ptr %t3097
  store i64 %r3098, ptr %t3099
  br label %L3100
L3100:
  %r3103 = load i64, ptr %t3096
  store i64 %r3103, ptr %t3104
  %r3105 = load i64, ptr %t3099
  store i64 %r3105, ptr %t3106
  %r3107 = load i64, ptr %t3104
  %r3108 = load i64, ptr %t3106
  %r3109 = call i64 @rt_wadd(i64 %r3107, i64 %r3108, i64 7)
  store i64 %r3109, ptr %t3110
  %r3111 = load i64, ptr %t3110
  %r3112 = call i64 @rt_peek8(i64 %r3111)
  store i64 %r3112, ptr %t3113
  store i64 0, ptr %t3114
  %r3115 = load i64, ptr %t3113
  %r3116 = load i64, ptr %t3114
  %r3117 = icmp ne i64 %r3115, %r3116
  %r3118 = zext i1 %r3117 to i64
  store i64 %r3118, ptr %t3119
  %r3120 = load i64, ptr %t3119
  %r3121 = icmp ne i64 %r3120, 0
  br i1 %r3121, label %L3101, label %L3102
L3101:
  store i64 1, ptr %t3122
  %r3123 = load i64, ptr %t3099
  %r3124 = load i64, ptr %t3122
  %r3125 = call i64 @rt_wadd(i64 %r3123, i64 %r3124, i64 7)
  store i64 %r3125, ptr %t3126
  %r3127 = load i64, ptr %t3126
  store i64 %r3127, ptr %t3099
  br label %L3100
L3102:
  %r3128 = load i64, ptr %t3095
  store i64 %r3128, ptr %t3129
  %r3130 = load i64, ptr %t3129
  %r3131 = load i64, ptr %t3096
  store i64 %r3131, ptr %t3132
  %r3133 = load i64, ptr %t3132
  %r3134 = load i64, ptr %t3099
  store i64 %r3134, ptr %t3135
  %r3136 = load i64, ptr %t3135
  %r3137 = call i64 @rt_s_append(i64 %r3130,i64 %r3133,i64 %r3136)
  store i64 %r3137, ptr %t3138
  store i64 0, ptr %t3139
  %r3140 = load i64, ptr %t3139
  ret i64 %r3140
}
define i64 @rt_push_digits(i64 %a82,i64 %a83) {
entry:
  %t3141 = alloca i64
  %t3142 = alloca i64
  %t3144 = alloca i64
  %t3145 = alloca i64
  %t3150 = alloca i64
  %t3158 = alloca i64
  %t3161 = alloca i64
  %t3162 = alloca i64
  %t3166 = alloca i64
  %t3169 = alloca i64
  %t3153 = alloca i64
  %t3171 = alloca i64
  %t3173 = alloca i64
  %t3175 = alloca i64
  %t3176 = alloca i64
  %t3180 = alloca i64
  %t3184 = alloca i64
  %t3187 = alloca i64
  store i64 %a82, ptr %t3141
  store i64 %a83, ptr %t3142
  %r3143 = load i64, ptr %t3142
  store i64 %r3143, ptr %t3144
  store i64 10, ptr %t3145
  %r3146 = load i64, ptr %t3144
  %r3147 = load i64, ptr %t3145
  %r3148 = icmp sge i64 %r3146, %r3147
  %r3149 = zext i1 %r3148 to i64
  store i64 %r3149, ptr %t3150
  %r3151 = load i64, ptr %t3150
  %r3152 = icmp ne i64 %r3151, 0
  store i64 zeroinitializer, ptr %t3153
  br i1 %r3152, label %L3154, label %L3156
L3154:
  %r3157 = load i64, ptr %t3141
  store i64 %r3157, ptr %t3158
  %r3159 = load i64, ptr %t3158
  %r3160 = load i64, ptr %t3142
  store i64 %r3160, ptr %t3161
  store i64 10, ptr %t3162
  %r3163 = load i64, ptr %t3161
  %r3164 = load i64, ptr %t3162
  %r3165 = call i64 @rt_wquotient(i64 %r3163, i64 %r3164, i64 7)
  store i64 %r3165, ptr %t3166
  %r3167 = load i64, ptr %t3166
  %r3168 = call i64 @rt_push_digits(i64 %r3159,i64 %r3167)
  store i64 %r3168, ptr %t3169
  store i64 0, ptr %t3153
  br label %L3156
L3156:
  %r3170 = load i64, ptr %t3141
  store i64 %r3170, ptr %t3171
  %r3172 = load i64, ptr %t3171
  store i64 48, ptr %t3173
  %r3174 = load i64, ptr %t3142
  store i64 %r3174, ptr %t3175
  store i64 10, ptr %t3176
  %r3177 = load i64, ptr %t3175
  %r3178 = load i64, ptr %t3176
  %r3179 = call i64 @rt_wremainder(i64 %r3177, i64 %r3178, i64 7)
  store i64 %r3179, ptr %t3180
  %r3181 = load i64, ptr %t3173
  %r3182 = load i64, ptr %t3180
  %r3183 = call i64 @rt_wadd(i64 %r3181, i64 %r3182, i64 7)
  store i64 %r3183, ptr %t3184
  %r3185 = load i64, ptr %t3184
  %r3186 = call i64 @rt_str_push_byte(i64 %r3172,i64 %r3185)
  store i64 %r3186, ptr %t3187
  ret i64 0
}
define i64 @rt_push_digits_neg(i64 %a84,i64 %a85) {
entry:
  %t3188 = alloca i64
  %t3189 = alloca i64
  %t3191 = alloca i64
  %t3192 = alloca i64
  %t3197 = alloca i64
  %t3205 = alloca i64
  %t3208 = alloca i64
  %t3209 = alloca i64
  %t3213 = alloca i64
  %t3216 = alloca i64
  %t3200 = alloca i64
  %t3218 = alloca i64
  %t3220 = alloca i64
  %t3222 = alloca i64
  %t3223 = alloca i64
  %t3227 = alloca i64
  %t3231 = alloca i64
  %t3234 = alloca i64
  store i64 %a84, ptr %t3188
  store i64 %a85, ptr %t3189
  %r3190 = load i64, ptr %t3189
  store i64 %r3190, ptr %t3191
  store i64 -10, ptr %t3192
  %r3193 = load i64, ptr %t3191
  %r3194 = load i64, ptr %t3192
  %r3195 = icmp sle i64 %r3193, %r3194
  %r3196 = zext i1 %r3195 to i64
  store i64 %r3196, ptr %t3197
  %r3198 = load i64, ptr %t3197
  %r3199 = icmp ne i64 %r3198, 0
  store i64 zeroinitializer, ptr %t3200
  br i1 %r3199, label %L3201, label %L3203
L3201:
  %r3204 = load i64, ptr %t3188
  store i64 %r3204, ptr %t3205
  %r3206 = load i64, ptr %t3205
  %r3207 = load i64, ptr %t3189
  store i64 %r3207, ptr %t3208
  store i64 10, ptr %t3209
  %r3210 = load i64, ptr %t3208
  %r3211 = load i64, ptr %t3209
  %r3212 = call i64 @rt_wquotient(i64 %r3210, i64 %r3211, i64 7)
  store i64 %r3212, ptr %t3213
  %r3214 = load i64, ptr %t3213
  %r3215 = call i64 @rt_push_digits_neg(i64 %r3206,i64 %r3214)
  store i64 %r3215, ptr %t3216
  store i64 0, ptr %t3200
  br label %L3203
L3203:
  %r3217 = load i64, ptr %t3188
  store i64 %r3217, ptr %t3218
  %r3219 = load i64, ptr %t3218
  store i64 48, ptr %t3220
  %r3221 = load i64, ptr %t3189
  store i64 %r3221, ptr %t3222
  store i64 10, ptr %t3223
  %r3224 = load i64, ptr %t3222
  %r3225 = load i64, ptr %t3223
  %r3226 = call i64 @rt_wremainder(i64 %r3224, i64 %r3225, i64 7)
  store i64 %r3226, ptr %t3227
  %r3228 = load i64, ptr %t3220
  %r3229 = load i64, ptr %t3227
  %r3230 = call i64 @rt_wsub(i64 %r3228, i64 %r3229, i64 7)
  store i64 %r3230, ptr %t3231
  %r3232 = load i64, ptr %t3231
  %r3233 = call i64 @rt_str_push_byte(i64 %r3219,i64 %r3232)
  store i64 %r3233, ptr %t3234
  ret i64 0
}
define i64 @rt_push_digits_unsigned(i64 %a86,i64 %a87) {
entry:
  %t3235 = alloca i64
  %t3236 = alloca i64
  %t3238 = alloca i64
  %t3239 = alloca i64
  %t3244 = alloca i64
  %t3252 = alloca i64
  %t3255 = alloca i64
  %t3258 = alloca i64
  %t3247 = alloca i64
  %t3261 = alloca i64
  %t3265 = alloca i64
  %t3267 = alloca i64
  %t3269 = alloca i64
  %t3273 = alloca i64
  %t3275 = alloca i64
  %t3277 = alloca i64
  %t3280 = alloca i64
  %t3283 = alloca i64
  %t3285 = alloca i64
  %t3287 = alloca i64
  %t3289 = alloca i64
  %t3293 = alloca i64
  %t3296 = alloca i64
  store i64 %a86, ptr %t3235
  store i64 %a87, ptr %t3236
  %r3237 = load i64, ptr %t3236
  store i64 %r3237, ptr %t3238
  store i64 0, ptr %t3239
  %r3240 = load i64, ptr %t3238
  %r3241 = load i64, ptr %t3239
  %r3242 = icmp sge i64 %r3240, %r3241
  %r3243 = zext i1 %r3242 to i64
  store i64 %r3243, ptr %t3244
  %r3245 = load i64, ptr %t3244
  %r3246 = icmp ne i64 %r3245, 0
  store i64 zeroinitializer, ptr %t3247
  br i1 %r3246, label %L3248, label %L3250
L3248:
  %r3251 = load i64, ptr %t3235
  store i64 %r3251, ptr %t3252
  %r3253 = load i64, ptr %t3252
  %r3254 = load i64, ptr %t3236
  store i64 %r3254, ptr %t3255
  %r3256 = load i64, ptr %t3255
  %r3257 = call i64 @rt_push_digits(i64 %r3253,i64 %r3256)
  store i64 %r3257, ptr %t3258
  ret i64 0
L3259:
  store i64 0, ptr %t3247
  br label %L3250
L3250:
  %r3260 = load i64, ptr %t3236
  store i64 %r3260, ptr %t3261
  %r3262 = load i64, ptr %t3261
  %r3263 = load i64, ptr %t3261
  %r3264 = call i64 @tr_udiv10(i64 %r3263)
  store i64 %r3264, ptr %t3265
  %r3266 = load i64, ptr %t3265
  store i64 %r3266, ptr %t3267
  %r3268 = load i64, ptr %t3236
  store i64 %r3268, ptr %t3269
  %r3270 = load i64, ptr %t3269
  %r3271 = load i64, ptr %t3269
  %r3272 = call i64 @tr_urem10(i64 %r3271)
  store i64 %r3272, ptr %t3273
  %r3274 = load i64, ptr %t3273
  store i64 %r3274, ptr %t3275
  %r3276 = load i64, ptr %t3235
  store i64 %r3276, ptr %t3277
  %r3278 = load i64, ptr %t3277
  %r3279 = load i64, ptr %t3267
  store i64 %r3279, ptr %t3280
  %r3281 = load i64, ptr %t3280
  %r3282 = call i64 @rt_push_digits(i64 %r3278,i64 %r3281)
  store i64 %r3282, ptr %t3283
  %r3284 = load i64, ptr %t3235
  store i64 %r3284, ptr %t3285
  %r3286 = load i64, ptr %t3285
  store i64 48, ptr %t3287
  %r3288 = load i64, ptr %t3275
  store i64 %r3288, ptr %t3289
  %r3290 = load i64, ptr %t3287
  %r3291 = load i64, ptr %t3289
  %r3292 = call i64 @rt_wadd(i64 %r3290, i64 %r3291, i64 7)
  store i64 %r3292, ptr %t3293
  %r3294 = load i64, ptr %t3293
  %r3295 = call i64 @rt_str_push_byte(i64 %r3286,i64 %r3294)
  store i64 %r3295, ptr %t3296
  ret i64 0
}
define i64 @rt_push_float(i64 %a88,i64 %a89,i64 %a90) {
entry:
  %t3297 = alloca i64
  %t3298 = alloca i64
  %t3299 = alloca i64
  %t3301 = alloca i64
  %t3303 = alloca i64
  %t3305 = alloca i64
  %t3306 = alloca i64
  %t3311 = alloca i64
  %t3319 = alloca i64
  %t3323 = alloca i64
  %t3314 = alloca i64
  %t3326 = alloca i64
  %t3330 = alloca i64
  %t3332 = alloca i64
  %t3334 = alloca i64
  %t3335 = alloca i64
  %t3340 = alloca i64
  %t3348 = alloca i64
  %t3350 = alloca i64
  %t3353 = alloca i64
  %t3355 = alloca i64
  %t3357 = alloca i64
  %t3360 = alloca i64
  %t3362 = alloca i64
  %t3364 = alloca i64
  %t3367 = alloca i64
  %t3343 = alloca i64
  %t3370 = alloca i64
  %t3371 = alloca i64
  %t3376 = alloca i64
  %t3384 = alloca i64
  %t3386 = alloca i64
  %t3389 = alloca i64
  %t3379 = alloca i64
  %t3391 = alloca i64
  %t3392 = alloca i64
  %t3397 = alloca i64
  %t3405 = alloca i64
  %t3407 = alloca i64
  %t3410 = alloca i64
  %t3412 = alloca i64
  %t3414 = alloca i64
  %t3417 = alloca i64
  %t3419 = alloca i64
  %t3421 = alloca i64
  %t3424 = alloca i64
  %t3400 = alloca i64
  %t3426 = alloca i64
  %t3428 = alloca i64
  %t3431 = alloca i64
  %t3433 = alloca i64
  %t3434 = alloca i64
  %t3436 = alloca i64
  %t3437 = alloca i64
  %t3439 = alloca i64
  %t3444 = alloca i64
  %t3448 = alloca i64
  %t3450 = alloca i64
  %t3453 = alloca i64
  %t3456 = alloca i64
  %t3463 = alloca i64
  %t3465 = alloca i64
  %t3469 = alloca i64
  %t3471 = alloca i64
  %t3473 = alloca i64
  %t3476 = alloca i64
  %t3479 = alloca i64
  %t3485 = alloca i64
  %t3487 = alloca i64
  %t3489 = alloca i64
  %t3490 = alloca i64
  %t3495 = alloca i64
  %t3497 = alloca i64
  %t3503 = alloca i64
  %t3504 = alloca i64
  %t3509 = alloca i64
  %t3517 = alloca i64
  %t3519 = alloca i64
  %t3523 = alloca i64
  %t3513 = alloca i64
  %t3526 = alloca i64
  %t3529 = alloca i64
  %t3532 = alloca i64
  %t3534 = alloca i64
  store i64 %a88, ptr %t3297
  store i64 %a89, ptr %t3298
  store i64 %a90, ptr %t3299
  %r3300 = load i64, ptr %t3298
  store i64 %r3300, ptr %t3301
  %r3302 = load i64, ptr %t3301
  store i64 %r3302, ptr %t3303
  %r3304 = load i64, ptr %t3299
  store i64 %r3304, ptr %t3305
  store i64 0, ptr %t3306
  %r3307 = load i64, ptr %t3305
  %r3308 = load i64, ptr %t3306
  %r3309 = icmp ne i64 %r3307, %r3308
  %r3310 = zext i1 %r3309 to i64
  store i64 %r3310, ptr %t3311
  %r3312 = load i64, ptr %t3311
  %r3313 = icmp ne i64 %r3312, 0
  store i64 zeroinitializer, ptr %t3314
  br i1 %r3313, label %L3315, label %L3317
L3315:
  %r3318 = load i64, ptr %t3298
  store i64 %r3318, ptr %t3319
  %r3320 = load i64, ptr %t3319
  %r3321 = load i64, ptr %t3319
  %r3322 = call i64 @tr_fwiden(i64 %r3321)
  store i64 %r3322, ptr %t3323
  %r3324 = load i64, ptr %t3323
  store i64 %r3324, ptr %t3303
  store i64 0, ptr %t3314
  br label %L3317
L3317:
  %r3325 = load i64, ptr %t3303
  store i64 %r3325, ptr %t3326
  %r3327 = load i64, ptr %t3326
  %r3328 = load i64, ptr %t3326
  %r3329 = call i64 @tr_fclass(i64 %r3328)
  store i64 %r3329, ptr %t3330
  %r3331 = load i64, ptr %t3330
  store i64 %r3331, ptr %t3332
  %r3333 = load i64, ptr %t3332
  store i64 %r3333, ptr %t3334
  store i64 1, ptr %t3335
  %r3336 = load i64, ptr %t3334
  %r3337 = load i64, ptr %t3335
  %r3338 = icmp eq i64 %r3336, %r3337
  %r3339 = zext i1 %r3338 to i64
  store i64 %r3339, ptr %t3340
  %r3341 = load i64, ptr %t3340
  %r3342 = icmp ne i64 %r3341, 0
  store i64 zeroinitializer, ptr %t3343
  br i1 %r3342, label %L3344, label %L3346
L3344:
  %r3347 = load i64, ptr %t3297
  store i64 %r3347, ptr %t3348
  %r3349 = load i64, ptr %t3348
  store i64 78, ptr %t3350
  %r3351 = load i64, ptr %t3350
  %r3352 = call i64 @rt_str_push_byte(i64 %r3349,i64 %r3351)
  store i64 %r3352, ptr %t3353
  %r3354 = load i64, ptr %t3297
  store i64 %r3354, ptr %t3355
  %r3356 = load i64, ptr %t3355
  store i64 97, ptr %t3357
  %r3358 = load i64, ptr %t3357
  %r3359 = call i64 @rt_str_push_byte(i64 %r3356,i64 %r3358)
  store i64 %r3359, ptr %t3360
  %r3361 = load i64, ptr %t3297
  store i64 %r3361, ptr %t3362
  %r3363 = load i64, ptr %t3362
  store i64 78, ptr %t3364
  %r3365 = load i64, ptr %t3364
  %r3366 = call i64 @rt_str_push_byte(i64 %r3363,i64 %r3365)
  store i64 %r3366, ptr %t3367
  ret i64 0
L3368:
  store i64 0, ptr %t3343
  br label %L3346
L3346:
  %r3369 = load i64, ptr %t3332
  store i64 %r3369, ptr %t3370
  store i64 3, ptr %t3371
  %r3372 = load i64, ptr %t3370
  %r3373 = load i64, ptr %t3371
  %r3374 = icmp eq i64 %r3372, %r3373
  %r3375 = zext i1 %r3374 to i64
  store i64 %r3375, ptr %t3376
  %r3377 = load i64, ptr %t3376
  %r3378 = icmp ne i64 %r3377, 0
  store i64 zeroinitializer, ptr %t3379
  br i1 %r3378, label %L3380, label %L3382
L3380:
  %r3383 = load i64, ptr %t3297
  store i64 %r3383, ptr %t3384
  %r3385 = load i64, ptr %t3384
  store i64 45, ptr %t3386
  %r3387 = load i64, ptr %t3386
  %r3388 = call i64 @rt_str_push_byte(i64 %r3385,i64 %r3387)
  store i64 %r3388, ptr %t3389
  store i64 0, ptr %t3379
  br label %L3382
L3382:
  %r3390 = load i64, ptr %t3332
  store i64 %r3390, ptr %t3391
  store i64 2, ptr %t3392
  %r3393 = load i64, ptr %t3391
  %r3394 = load i64, ptr %t3392
  %r3395 = icmp sge i64 %r3393, %r3394
  %r3396 = zext i1 %r3395 to i64
  store i64 %r3396, ptr %t3397
  %r3398 = load i64, ptr %t3397
  %r3399 = icmp ne i64 %r3398, 0
  store i64 zeroinitializer, ptr %t3400
  br i1 %r3399, label %L3401, label %L3403
L3401:
  %r3404 = load i64, ptr %t3297
  store i64 %r3404, ptr %t3405
  %r3406 = load i64, ptr %t3405
  store i64 105, ptr %t3407
  %r3408 = load i64, ptr %t3407
  %r3409 = call i64 @rt_str_push_byte(i64 %r3406,i64 %r3408)
  store i64 %r3409, ptr %t3410
  %r3411 = load i64, ptr %t3297
  store i64 %r3411, ptr %t3412
  %r3413 = load i64, ptr %t3412
  store i64 110, ptr %t3414
  %r3415 = load i64, ptr %t3414
  %r3416 = call i64 @rt_str_push_byte(i64 %r3413,i64 %r3415)
  store i64 %r3416, ptr %t3417
  %r3418 = load i64, ptr %t3297
  store i64 %r3418, ptr %t3419
  %r3420 = load i64, ptr %t3419
  store i64 102, ptr %t3421
  %r3422 = load i64, ptr %t3421
  %r3423 = call i64 @rt_str_push_byte(i64 %r3420,i64 %r3422)
  store i64 %r3423, ptr %t3424
  ret i64 0
L3425:
  store i64 0, ptr %t3400
  br label %L3403
L3403:
  store i64 0, ptr %t3426
  %r3427 = load i64, ptr %t3426
  store i64 48, ptr %t3428
  %r3429 = load i64, ptr %t3428
  %r3430 = call i64 @rt_resize(i64 %r3427,i64 %r3429)
  store i64 %r3430, ptr %t3431
  %r3432 = load i64, ptr %t3431
  store i64 %r3432, ptr %t3433
  store i64 1, ptr %t3434
  %r3435 = load i64, ptr %t3434
  store i64 %r3435, ptr %t3436
  store i64 1, ptr %t3437
  %r3438 = load i64, ptr %t3437
  store i64 %r3438, ptr %t3439
  br label %L3440
L3440:
  %r3443 = load i64, ptr %t3439
  store i64 %r3443, ptr %t3444
  %r3445 = load i64, ptr %t3444
  %r3446 = icmp ne i64 %r3445, 0
  br i1 %r3446, label %L3441, label %L3442
L3441:
  %r3447 = load i64, ptr %t3433
  store i64 %r3447, ptr %t3448
  %r3449 = load i64, ptr %t3448
  store i64 48, ptr %t3450
  %r3451 = load i64, ptr %t3450
  %r3452 = load i64, ptr %t3436
  store i64 %r3452, ptr %t3453
  %r3454 = load i64, ptr %t3453
  %r3455 = load i64, ptr %t3303
  store i64 %r3455, ptr %t3456
  %r3457 = load i64, ptr %t3456
  %r3458 = load i64, ptr %t3448
  %r3459 = load i64, ptr %t3450
  %r3460 = load i64, ptr %t3453
  %r3461 = load i64, ptr %t3456
  %r3462 = call i64 @tr_fmt_g(i64 %r3458, i64 %r3459, i64 %r3460, i64 %r3461)
  store i64 %r3462, ptr %t3463
  %r3464 = load i64, ptr %t3433
  store i64 %r3464, ptr %t3465
  %r3466 = load i64, ptr %t3465
  %r3467 = load i64, ptr %t3465
  %r3468 = call i64 @tr_strtod(i64 %r3467)
  store i64 %r3468, ptr %t3469
  %r3470 = load i64, ptr %t3469
  store i64 %r3470, ptr %t3471
  %r3472 = load i64, ptr %t3471
  store i64 %r3472, ptr %t3473
  %r3474 = load i64, ptr %t3473
  %r3475 = load i64, ptr %t3303
  store i64 %r3475, ptr %t3476
  %r3477 = load i64, ptr %t3476
  %r3478 = load i64, ptr %t3299
  store i64 %r3478, ptr %t3479
  %r3480 = load i64, ptr %t3479
  %r3481 = load i64, ptr %t3473
  %r3482 = load i64, ptr %t3476
  %r3483 = load i64, ptr %t3479
  %r3484 = call i64 @tr_fsame(i64 %r3481, i64 %r3482, i64 %r3483)
  store i64 %r3484, ptr %t3485
  %r3486 = load i64, ptr %t3485
  store i64 %r3486, ptr %t3487
  %r3488 = load i64, ptr %t3487
  store i64 %r3488, ptr %t3489
  store i64 0, ptr %t3490
  %r3491 = load i64, ptr %t3489
  %r3492 = load i64, ptr %t3490
  %r3493 = icmp ne i64 %r3491, %r3492
  %r3494 = zext i1 %r3493 to i64
  store i64 %r3494, ptr %t3495
  %r3496 = load i64, ptr %t3495
  store i64 %r3496, ptr %t3497
  %r3498 = load i64, ptr %t3497
  %r3499 = icmp ne i64 %r3498, 0
  br i1 %r3499, label %L3501, label %L3500
L3500:
  %r3502 = load i64, ptr %t3436
  store i64 %r3502, ptr %t3503
  store i64 17, ptr %t3504
  %r3505 = load i64, ptr %t3503
  %r3506 = load i64, ptr %t3504
  %r3507 = icmp sge i64 %r3505, %r3506
  %r3508 = zext i1 %r3507 to i64
  store i64 %r3508, ptr %t3509
  %r3510 = load i64, ptr %t3509
  store i64 %r3510, ptr %t3497
  br label %L3501
L3501:
  %r3511 = load i64, ptr %t3497
  %r3512 = icmp ne i64 %r3511, 0
  store i64 zeroinitializer, ptr %t3513
  br i1 %r3512, label %L3514, label %L3515
L3514:
  store i64 0, ptr %t3517
  %r3518 = load i64, ptr %t3517
  store i64 %r3518, ptr %t3439
  store i64 0, ptr %t3513
  br label %L3516
L3515:
  store i64 1, ptr %t3519
  %r3520 = load i64, ptr %t3436
  %r3521 = load i64, ptr %t3519
  %r3522 = call i64 @rt_wadd(i64 %r3520, i64 %r3521, i64 7)
  store i64 %r3522, ptr %t3523
  %r3524 = load i64, ptr %t3523
  store i64 %r3524, ptr %t3436
  store i64 0, ptr %t3513
  br label %L3516
L3516:
  br label %L3440
L3442:
  %r3525 = load i64, ptr %t3297
  store i64 %r3525, ptr %t3526
  %r3527 = load i64, ptr %t3526
  %r3528 = load i64, ptr %t3433
  store i64 %r3528, ptr %t3529
  %r3530 = load i64, ptr %t3529
  %r3531 = call i64 @rt_str_push_cstr(i64 %r3527,i64 %r3530)
  store i64 %r3531, ptr %t3532
  %r3533 = load i64, ptr %t3433
  store i64 %r3533, ptr %t3534
  %r3535 = load i64, ptr %t3534
  %r3536 = load i64, ptr %t3534
  call void @free(i64 %r3536)
  ret i64 0
}
define i64 @rt_str_push_value(i64 %a91,i64 %a92,i64 %a93) {
entry:
  %t3537 = alloca i64
  %t3538 = alloca i64
  %t3539 = alloca i64
  %t3541 = alloca i64
  %t3542 = alloca i64
  %t3547 = alloca i64
  %t3555 = alloca i64
  %t3558 = alloca i64
  %t3561 = alloca i64
  %t3550 = alloca i64
  %t3565 = alloca i64
  %t3566 = alloca i64
  %t3571 = alloca i64
  %t3579 = alloca i64
  %t3582 = alloca i64
  %t3585 = alloca i64
  %t3574 = alloca i64
  %t3589 = alloca i64
  %t3590 = alloca i64
  %t3595 = alloca i64
  %t3603 = alloca i64
  %t3604 = alloca i64
  %t3609 = alloca i64
  %t3617 = alloca i64
  %t3619 = alloca i64
  %t3622 = alloca i64
  %t3624 = alloca i64
  %t3626 = alloca i64
  %t3629 = alloca i64
  %t3631 = alloca i64
  %t3633 = alloca i64
  %t3636 = alloca i64
  %t3638 = alloca i64
  %t3640 = alloca i64
  %t3643 = alloca i64
  %t3645 = alloca i64
  %t3647 = alloca i64
  %t3650 = alloca i64
  %t3652 = alloca i64
  %t3654 = alloca i64
  %t3657 = alloca i64
  %t3659 = alloca i64
  %t3661 = alloca i64
  %t3664 = alloca i64
  %t3666 = alloca i64
  %t3668 = alloca i64
  %t3671 = alloca i64
  %t3673 = alloca i64
  %t3675 = alloca i64
  %t3678 = alloca i64
  %t3612 = alloca i64
  %t3679 = alloca i64
  %t3598 = alloca i64
  %t3683 = alloca i64
  %t3684 = alloca i64
  %t3689 = alloca i64
  %t3697 = alloca i64
  %t3700 = alloca i64
  %t3703 = alloca i64
  %t3704 = alloca i64
  %t3692 = alloca i64
  %t3708 = alloca i64
  %t3709 = alloca i64
  %t3714 = alloca i64
  %t3722 = alloca i64
  %t3725 = alloca i64
  %t3727 = alloca i64
  %t3730 = alloca i64
  %t3731 = alloca i64
  %t3717 = alloca i64
  %t3735 = alloca i64
  %t3736 = alloca i64
  %t3741 = alloca i64
  %t3749 = alloca i64
  %t3752 = alloca i64
  %t3754 = alloca i64
  %t3757 = alloca i64
  %t3758 = alloca i64
  %t3744 = alloca i64
  %t3762 = alloca i64
  %t3763 = alloca i64
  %t3768 = alloca i64
  %t3776 = alloca i64
  %t3778 = alloca i64
  %t3781 = alloca i64
  %t3783 = alloca i64
  %t3786 = alloca i64
  %t3789 = alloca i64
  %t3790 = alloca i64
  %t3771 = alloca i64
  %t3794 = alloca i64
  %t3797 = alloca i64
  %t3800 = alloca i64
  %t3801 = alloca i64
  store i64 %a91, ptr %t3537
  store i64 %a92, ptr %t3538
  store i64 %a93, ptr %t3539
  %r3540 = load i64, ptr %t3538
  store i64 %r3540, ptr %t3541
  store i64 3, ptr %t3542
  %r3543 = load i64, ptr %t3541
  %r3544 = load i64, ptr %t3542
  %r3545 = icmp eq i64 %r3543, %r3544
  %r3546 = zext i1 %r3545 to i64
  store i64 %r3546, ptr %t3547
  %r3548 = load i64, ptr %t3547
  %r3549 = icmp ne i64 %r3548, 0
  store i64 zeroinitializer, ptr %t3550
  br i1 %r3549, label %L3551, label %L3553
L3551:
  %r3554 = load i64, ptr %t3537
  store i64 %r3554, ptr %t3555
  %r3556 = load i64, ptr %t3555
  %r3557 = load i64, ptr %t3539
  store i64 %r3557, ptr %t3558
  %r3559 = load i64, ptr %t3558
  %r3560 = call i64 @rt_str_push_handle(i64 %r3556,i64 %r3559)
  store i64 %r3560, ptr %t3561
  %r3562 = load i64, ptr %t3561
  ret i64 %r3562
L3563:
  store i64 0, ptr %t3550
  br label %L3553
L3553:
  %r3564 = load i64, ptr %t3538
  store i64 %r3564, ptr %t3565
  store i64 2, ptr %t3566
  %r3567 = load i64, ptr %t3565
  %r3568 = load i64, ptr %t3566
  %r3569 = icmp eq i64 %r3567, %r3568
  %r3570 = zext i1 %r3569 to i64
  store i64 %r3570, ptr %t3571
  %r3572 = load i64, ptr %t3571
  %r3573 = icmp ne i64 %r3572, 0
  store i64 zeroinitializer, ptr %t3574
  br i1 %r3573, label %L3575, label %L3577
L3575:
  %r3578 = load i64, ptr %t3537
  store i64 %r3578, ptr %t3579
  %r3580 = load i64, ptr %t3579
  %r3581 = load i64, ptr %t3539
  store i64 %r3581, ptr %t3582
  %r3583 = load i64, ptr %t3582
  %r3584 = call i64 @rt_str_push_char(i64 %r3580,i64 %r3583)
  store i64 %r3584, ptr %t3585
  %r3586 = load i64, ptr %t3585
  ret i64 %r3586
L3587:
  store i64 0, ptr %t3574
  br label %L3577
L3577:
  %r3588 = load i64, ptr %t3538
  store i64 %r3588, ptr %t3589
  store i64 1, ptr %t3590
  %r3591 = load i64, ptr %t3589
  %r3592 = load i64, ptr %t3590
  %r3593 = icmp eq i64 %r3591, %r3592
  %r3594 = zext i1 %r3593 to i64
  store i64 %r3594, ptr %t3595
  %r3596 = load i64, ptr %t3595
  %r3597 = icmp ne i64 %r3596, 0
  store i64 zeroinitializer, ptr %t3598
  br i1 %r3597, label %L3599, label %L3601
L3599:
  %r3602 = load i64, ptr %t3539
  store i64 %r3602, ptr %t3603
  store i64 0, ptr %t3604
  %r3605 = load i64, ptr %t3603
  %r3606 = load i64, ptr %t3604
  %r3607 = icmp ne i64 %r3605, %r3606
  %r3608 = zext i1 %r3607 to i64
  store i64 %r3608, ptr %t3609
  %r3610 = load i64, ptr %t3609
  %r3611 = icmp ne i64 %r3610, 0
  store i64 zeroinitializer, ptr %t3612
  br i1 %r3611, label %L3613, label %L3614
L3613:
  %r3616 = load i64, ptr %t3537
  store i64 %r3616, ptr %t3617
  %r3618 = load i64, ptr %t3617
  store i64 116, ptr %t3619
  %r3620 = load i64, ptr %t3619
  %r3621 = call i64 @rt_str_push_byte(i64 %r3618,i64 %r3620)
  store i64 %r3621, ptr %t3622
  %r3623 = load i64, ptr %t3537
  store i64 %r3623, ptr %t3624
  %r3625 = load i64, ptr %t3624
  store i64 114, ptr %t3626
  %r3627 = load i64, ptr %t3626
  %r3628 = call i64 @rt_str_push_byte(i64 %r3625,i64 %r3627)
  store i64 %r3628, ptr %t3629
  %r3630 = load i64, ptr %t3537
  store i64 %r3630, ptr %t3631
  %r3632 = load i64, ptr %t3631
  store i64 117, ptr %t3633
  %r3634 = load i64, ptr %t3633
  %r3635 = call i64 @rt_str_push_byte(i64 %r3632,i64 %r3634)
  store i64 %r3635, ptr %t3636
  %r3637 = load i64, ptr %t3537
  store i64 %r3637, ptr %t3638
  %r3639 = load i64, ptr %t3638
  store i64 101, ptr %t3640
  %r3641 = load i64, ptr %t3640
  %r3642 = call i64 @rt_str_push_byte(i64 %r3639,i64 %r3641)
  store i64 %r3642, ptr %t3643
  store i64 0, ptr %t3612
  br label %L3615
L3614:
  %r3644 = load i64, ptr %t3537
  store i64 %r3644, ptr %t3645
  %r3646 = load i64, ptr %t3645
  store i64 102, ptr %t3647
  %r3648 = load i64, ptr %t3647
  %r3649 = call i64 @rt_str_push_byte(i64 %r3646,i64 %r3648)
  store i64 %r3649, ptr %t3650
  %r3651 = load i64, ptr %t3537
  store i64 %r3651, ptr %t3652
  %r3653 = load i64, ptr %t3652
  store i64 97, ptr %t3654
  %r3655 = load i64, ptr %t3654
  %r3656 = call i64 @rt_str_push_byte(i64 %r3653,i64 %r3655)
  store i64 %r3656, ptr %t3657
  %r3658 = load i64, ptr %t3537
  store i64 %r3658, ptr %t3659
  %r3660 = load i64, ptr %t3659
  store i64 108, ptr %t3661
  %r3662 = load i64, ptr %t3661
  %r3663 = call i64 @rt_str_push_byte(i64 %r3660,i64 %r3662)
  store i64 %r3663, ptr %t3664
  %r3665 = load i64, ptr %t3537
  store i64 %r3665, ptr %t3666
  %r3667 = load i64, ptr %t3666
  store i64 115, ptr %t3668
  %r3669 = load i64, ptr %t3668
  %r3670 = call i64 @rt_str_push_byte(i64 %r3667,i64 %r3669)
  store i64 %r3670, ptr %t3671
  %r3672 = load i64, ptr %t3537
  store i64 %r3672, ptr %t3673
  %r3674 = load i64, ptr %t3673
  store i64 101, ptr %t3675
  %r3676 = load i64, ptr %t3675
  %r3677 = call i64 @rt_str_push_byte(i64 %r3674,i64 %r3676)
  store i64 %r3677, ptr %t3678
  store i64 0, ptr %t3612
  br label %L3615
L3615:
  store i64 0, ptr %t3679
  %r3680 = load i64, ptr %t3679
  ret i64 %r3680
L3681:
  store i64 0, ptr %t3598
  br label %L3601
L3601:
  %r3682 = load i64, ptr %t3538
  store i64 %r3682, ptr %t3683
  store i64 111, ptr %t3684
  %r3685 = load i64, ptr %t3683
  %r3686 = load i64, ptr %t3684
  %r3687 = icmp eq i64 %r3685, %r3686
  %r3688 = zext i1 %r3687 to i64
  store i64 %r3688, ptr %t3689
  %r3690 = load i64, ptr %t3689
  %r3691 = icmp ne i64 %r3690, 0
  store i64 zeroinitializer, ptr %t3692
  br i1 %r3691, label %L3693, label %L3695
L3693:
  %r3696 = load i64, ptr %t3537
  store i64 %r3696, ptr %t3697
  %r3698 = load i64, ptr %t3697
  %r3699 = load i64, ptr %t3539
  store i64 %r3699, ptr %t3700
  %r3701 = load i64, ptr %t3700
  %r3702 = call i64 @rt_push_digits_unsigned(i64 %r3698,i64 %r3701)
  store i64 %r3702, ptr %t3703
  store i64 0, ptr %t3704
  %r3705 = load i64, ptr %t3704
  ret i64 %r3705
L3706:
  store i64 0, ptr %t3692
  br label %L3695
L3695:
  %r3707 = load i64, ptr %t3538
  store i64 %r3707, ptr %t3708
  store i64 112, ptr %t3709
  %r3710 = load i64, ptr %t3708
  %r3711 = load i64, ptr %t3709
  %r3712 = icmp eq i64 %r3710, %r3711
  %r3713 = zext i1 %r3712 to i64
  store i64 %r3713, ptr %t3714
  %r3715 = load i64, ptr %t3714
  %r3716 = icmp ne i64 %r3715, 0
  store i64 zeroinitializer, ptr %t3717
  br i1 %r3716, label %L3718, label %L3720
L3718:
  %r3721 = load i64, ptr %t3537
  store i64 %r3721, ptr %t3722
  %r3723 = load i64, ptr %t3722
  %r3724 = load i64, ptr %t3539
  store i64 %r3724, ptr %t3725
  %r3726 = load i64, ptr %t3725
  store i64 1, ptr %t3727
  %r3728 = load i64, ptr %t3727
  %r3729 = call i64 @rt_push_float(i64 %r3723,i64 %r3726,i64 %r3728)
  store i64 %r3729, ptr %t3730
  store i64 0, ptr %t3731
  %r3732 = load i64, ptr %t3731
  ret i64 %r3732
L3733:
  store i64 0, ptr %t3717
  br label %L3720
L3720:
  %r3734 = load i64, ptr %t3538
  store i64 %r3734, ptr %t3735
  store i64 113, ptr %t3736
  %r3737 = load i64, ptr %t3735
  %r3738 = load i64, ptr %t3736
  %r3739 = icmp eq i64 %r3737, %r3738
  %r3740 = zext i1 %r3739 to i64
  store i64 %r3740, ptr %t3741
  %r3742 = load i64, ptr %t3741
  %r3743 = icmp ne i64 %r3742, 0
  store i64 zeroinitializer, ptr %t3744
  br i1 %r3743, label %L3745, label %L3747
L3745:
  %r3748 = load i64, ptr %t3537
  store i64 %r3748, ptr %t3749
  %r3750 = load i64, ptr %t3749
  %r3751 = load i64, ptr %t3539
  store i64 %r3751, ptr %t3752
  %r3753 = load i64, ptr %t3752
  store i64 0, ptr %t3754
  %r3755 = load i64, ptr %t3754
  %r3756 = call i64 @rt_push_float(i64 %r3750,i64 %r3753,i64 %r3755)
  store i64 %r3756, ptr %t3757
  store i64 0, ptr %t3758
  %r3759 = load i64, ptr %t3758
  ret i64 %r3759
L3760:
  store i64 0, ptr %t3744
  br label %L3747
L3747:
  %r3761 = load i64, ptr %t3539
  store i64 %r3761, ptr %t3762
  store i64 0, ptr %t3763
  %r3764 = load i64, ptr %t3762
  %r3765 = load i64, ptr %t3763
  %r3766 = icmp slt i64 %r3764, %r3765
  %r3767 = zext i1 %r3766 to i64
  store i64 %r3767, ptr %t3768
  %r3769 = load i64, ptr %t3768
  %r3770 = icmp ne i64 %r3769, 0
  store i64 zeroinitializer, ptr %t3771
  br i1 %r3770, label %L3772, label %L3774
L3772:
  %r3775 = load i64, ptr %t3537
  store i64 %r3775, ptr %t3776
  %r3777 = load i64, ptr %t3776
  store i64 45, ptr %t3778
  %r3779 = load i64, ptr %t3778
  %r3780 = call i64 @rt_str_push_byte(i64 %r3777,i64 %r3779)
  store i64 %r3780, ptr %t3781
  %r3782 = load i64, ptr %t3537
  store i64 %r3782, ptr %t3783
  %r3784 = load i64, ptr %t3783
  %r3785 = load i64, ptr %t3539
  store i64 %r3785, ptr %t3786
  %r3787 = load i64, ptr %t3786
  %r3788 = call i64 @rt_push_digits_neg(i64 %r3784,i64 %r3787)
  store i64 %r3788, ptr %t3789
  store i64 0, ptr %t3790
  %r3791 = load i64, ptr %t3790
  ret i64 %r3791
L3792:
  store i64 0, ptr %t3771
  br label %L3774
L3774:
  %r3793 = load i64, ptr %t3537
  store i64 %r3793, ptr %t3794
  %r3795 = load i64, ptr %t3794
  %r3796 = load i64, ptr %t3539
  store i64 %r3796, ptr %t3797
  %r3798 = load i64, ptr %t3797
  %r3799 = call i64 @rt_push_digits(i64 %r3795,i64 %r3798)
  store i64 %r3799, ptr %t3800
  store i64 0, ptr %t3801
  %r3802 = load i64, ptr %t3801
  ret i64 %r3802
}
define i64 @rt_str_equal(i64 %a94,i64 %a95) {
entry:
  %t3803 = alloca i64
  %t3804 = alloca i64
  %t3806 = alloca i64
  %t3809 = alloca i64
  %t3811 = alloca i64
  %t3813 = alloca i64
  %t3816 = alloca i64
  %t3818 = alloca i64
  %t3820 = alloca i64
  %t3823 = alloca i64
  %t3825 = alloca i64
  %t3827 = alloca i64
  %t3829 = alloca i64
  %t3832 = alloca i64
  %t3837 = alloca i64
  %t3844 = alloca i64
  %t3840 = alloca i64
  %t3848 = alloca i64
  %t3849 = alloca i64
  %t3854 = alloca i64
  %t3861 = alloca i64
  %t3857 = alloca i64
  %t3865 = alloca i64
  %t3866 = alloca i64
  %t3870 = alloca i64
  %t3873 = alloca i64
  %t3876 = alloca i64
  %t3877 = alloca i64
  %t3881 = alloca i64
  %t3884 = alloca i64
  %t3887 = alloca i64
  %t3894 = alloca i64
  %t3896 = alloca i64
  %t3898 = alloca i64
  %t3899 = alloca i64
  %t3904 = alloca i64
  %t3911 = alloca i64
  %t3907 = alloca i64
  %t3914 = alloca i64
  store i64 %a94, ptr %t3803
  store i64 %a95, ptr %t3804
  %r3805 = load i64, ptr %t3803
  store i64 %r3805, ptr %t3806
  %r3807 = load i64, ptr %t3806
  %r3808 = call i64 @rt_sv_obj(i64 %r3807)
  store i64 %r3808, ptr %t3809
  %r3810 = load i64, ptr %t3809
  store i64 %r3810, ptr %t3811
  %r3812 = load i64, ptr %t3804
  store i64 %r3812, ptr %t3813
  %r3814 = load i64, ptr %t3813
  %r3815 = call i64 @rt_sv_obj(i64 %r3814)
  store i64 %r3815, ptr %t3816
  %r3817 = load i64, ptr %t3816
  store i64 %r3817, ptr %t3818
  %r3819 = load i64, ptr %t3811
  store i64 %r3819, ptr %t3820
  %r3821 = load i64, ptr %t3820
  %r3822 = call i64 @rt_peek(i64 %r3821)
  store i64 %r3822, ptr %t3823
  %r3824 = load i64, ptr %t3823
  store i64 %r3824, ptr %t3825
  %r3826 = load i64, ptr %t3825
  store i64 %r3826, ptr %t3827
  %r3828 = load i64, ptr %t3818
  store i64 %r3828, ptr %t3829
  %r3830 = load i64, ptr %t3829
  %r3831 = call i64 @rt_peek(i64 %r3830)
  store i64 %r3831, ptr %t3832
  %r3833 = load i64, ptr %t3827
  %r3834 = load i64, ptr %t3832
  %r3835 = icmp ne i64 %r3833, %r3834
  %r3836 = zext i1 %r3835 to i64
  store i64 %r3836, ptr %t3837
  %r3838 = load i64, ptr %t3837
  %r3839 = icmp ne i64 %r3838, 0
  store i64 zeroinitializer, ptr %t3840
  br i1 %r3839, label %L3841, label %L3843
L3841:
  store i64 0, ptr %t3844
  %r3845 = load i64, ptr %t3844
  ret i64 %r3845
L3846:
  store i64 0, ptr %t3840
  br label %L3843
L3843:
  %r3847 = load i64, ptr %t3825
  store i64 %r3847, ptr %t3848
  store i64 0, ptr %t3849
  %r3850 = load i64, ptr %t3848
  %r3851 = load i64, ptr %t3849
  %r3852 = icmp eq i64 %r3850, %r3851
  %r3853 = zext i1 %r3852 to i64
  store i64 %r3853, ptr %t3854
  %r3855 = load i64, ptr %t3854
  %r3856 = icmp ne i64 %r3855, 0
  store i64 zeroinitializer, ptr %t3857
  br i1 %r3856, label %L3858, label %L3860
L3858:
  store i64 1, ptr %t3861
  %r3862 = load i64, ptr %t3861
  ret i64 %r3862
L3863:
  store i64 0, ptr %t3857
  br label %L3860
L3860:
  %r3864 = load i64, ptr %t3811
  store i64 %r3864, ptr %t3865
  store i64 16, ptr %t3866
  %r3867 = load i64, ptr %t3865
  %r3868 = load i64, ptr %t3866
  %r3869 = call i64 @rt_wadd(i64 %r3867, i64 %r3868, i64 7)
  store i64 %r3869, ptr %t3870
  %r3871 = load i64, ptr %t3870
  %r3872 = call i64 @rt_peek(i64 %r3871)
  store i64 %r3872, ptr %t3873
  %r3874 = load i64, ptr %t3873
  %r3875 = load i64, ptr %t3818
  store i64 %r3875, ptr %t3876
  store i64 16, ptr %t3877
  %r3878 = load i64, ptr %t3876
  %r3879 = load i64, ptr %t3877
  %r3880 = call i64 @rt_wadd(i64 %r3878, i64 %r3879, i64 7)
  store i64 %r3880, ptr %t3881
  %r3882 = load i64, ptr %t3881
  %r3883 = call i64 @rt_peek(i64 %r3882)
  store i64 %r3883, ptr %t3884
  %r3885 = load i64, ptr %t3884
  %r3886 = load i64, ptr %t3825
  store i64 %r3886, ptr %t3887
  %r3888 = load i64, ptr %t3887
  %r3889 = load i64, ptr %t3873
  %r3890 = load i64, ptr %t3884
  %r3891 = load i64, ptr %t3887
  %r3892 = call i32 @memcmp(i64 %r3889, i64 %r3890, i64 %r3891)
  %r3893 = sext i32 %r3892 to i64
  store i64 %r3893, ptr %t3894
  %r3895 = load i64, ptr %t3894
  store i64 %r3895, ptr %t3896
  %r3897 = load i64, ptr %t3896
  store i64 %r3897, ptr %t3898
  store i64 0, ptr %t3899
  %r3900 = load i64, ptr %t3898
  %r3901 = load i64, ptr %t3899
  %r3902 = icmp eq i64 %r3900, %r3901
  %r3903 = zext i1 %r3902 to i64
  store i64 %r3903, ptr %t3904
  %r3905 = load i64, ptr %t3904
  %r3906 = icmp ne i64 %r3905, 0
  store i64 zeroinitializer, ptr %t3907
  br i1 %r3906, label %L3908, label %L3910
L3908:
  store i64 1, ptr %t3911
  %r3912 = load i64, ptr %t3911
  ret i64 %r3912
L3913:
  store i64 0, ptr %t3907
  br label %L3910
L3910:
  store i64 0, ptr %t3914
  %r3915 = load i64, ptr %t3914
  ret i64 %r3915
}
define i64 @rt_str_say(i64 %a96) {
entry:
  %t3916 = alloca i64
  %t3918 = alloca i64
  %t3921 = alloca i64
  %t3923 = alloca i64
  %t3925 = alloca i64
  %t3928 = alloca i64
  %t3930 = alloca i64
  %t3932 = alloca i64
  %t3933 = alloca i64
  %t3937 = alloca i64
  %t3940 = alloca i64
  %t3942 = alloca i64
  %t3943 = alloca i64
  %t3945 = alloca i64
  %t3950 = alloca i64
  %t3952 = alloca i64
  %t3957 = alloca i64
  %t3961 = alloca i64
  %t3963 = alloca i64
  %t3967 = alloca i64
  %t3970 = alloca i64
  %t3973 = alloca i64
  %t3974 = alloca i64
  %t3978 = alloca i64
  %t3980 = alloca i64
  %t3983 = alloca i64
  %t3984 = alloca i64
  store i64 %a96, ptr %t3916
  %r3917 = load i64, ptr %t3916
  store i64 %r3917, ptr %t3918
  %r3919 = load i64, ptr %t3918
  %r3920 = call i64 @rt_sv_obj(i64 %r3919)
  store i64 %r3920, ptr %t3921
  %r3922 = load i64, ptr %t3921
  store i64 %r3922, ptr %t3923
  %r3924 = load i64, ptr %t3923
  store i64 %r3924, ptr %t3925
  %r3926 = load i64, ptr %t3925
  %r3927 = call i64 @rt_peek(i64 %r3926)
  store i64 %r3927, ptr %t3928
  %r3929 = load i64, ptr %t3928
  store i64 %r3929, ptr %t3930
  %r3931 = load i64, ptr %t3923
  store i64 %r3931, ptr %t3932
  store i64 16, ptr %t3933
  %r3934 = load i64, ptr %t3932
  %r3935 = load i64, ptr %t3933
  %r3936 = call i64 @rt_wadd(i64 %r3934, i64 %r3935, i64 7)
  store i64 %r3936, ptr %t3937
  %r3938 = load i64, ptr %t3937
  %r3939 = call i64 @rt_peek(i64 %r3938)
  store i64 %r3939, ptr %t3940
  %r3941 = load i64, ptr %t3940
  store i64 %r3941, ptr %t3942
  store i64 0, ptr %t3943
  %r3944 = load i64, ptr %t3943
  store i64 %r3944, ptr %t3945
  br label %L3946
L3946:
  %r3949 = load i64, ptr %t3945
  store i64 %r3949, ptr %t3950
  %r3951 = load i64, ptr %t3930
  store i64 %r3951, ptr %t3952
  %r3953 = load i64, ptr %t3950
  %r3954 = load i64, ptr %t3952
  %r3955 = icmp slt i64 %r3953, %r3954
  %r3956 = zext i1 %r3955 to i64
  store i64 %r3956, ptr %t3957
  %r3958 = load i64, ptr %t3957
  %r3959 = icmp ne i64 %r3958, 0
  br i1 %r3959, label %L3947, label %L3948
L3947:
  %r3960 = load i64, ptr %t3942
  store i64 %r3960, ptr %t3961
  %r3962 = load i64, ptr %t3945
  store i64 %r3962, ptr %t3963
  %r3964 = load i64, ptr %t3961
  %r3965 = load i64, ptr %t3963
  %r3966 = call i64 @rt_wadd(i64 %r3964, i64 %r3965, i64 7)
  store i64 %r3966, ptr %t3967
  %r3968 = load i64, ptr %t3967
  %r3969 = call i64 @rt_peek8(i64 %r3968)
  store i64 %r3969, ptr %t3970
  %r3971 = load i64, ptr %t3970
  %r3972 = call i64 @rt_out(i64 %r3971)
  store i64 %r3972, ptr %t3973
  store i64 1, ptr %t3974
  %r3975 = load i64, ptr %t3945
  %r3976 = load i64, ptr %t3974
  %r3977 = call i64 @rt_wadd(i64 %r3975, i64 %r3976, i64 7)
  store i64 %r3977, ptr %t3978
  %r3979 = load i64, ptr %t3978
  store i64 %r3979, ptr %t3945
  br label %L3946
L3948:
  store i64 10, ptr %t3980
  %r3981 = load i64, ptr %t3980
  %r3982 = call i64 @rt_out(i64 %r3981)
  store i64 %r3982, ptr %t3983
  store i64 0, ptr %t3984
  %r3985 = load i64, ptr %t3984
  ret i64 %r3985
}
define i64 @rt_display(i64 %a97,i64 %a98) {
entry:
  %t3986 = alloca i64
  %t3987 = alloca i64
  %t3989 = alloca i64
  %t3991 = alloca i64
  %t3993 = alloca i64
  %t3996 = alloca i64
  %t3999 = alloca i64
  %t4002 = alloca i64
  %t4004 = alloca i64
  %t4007 = alloca i64
  %t4009 = alloca i64
  %t4012 = alloca i64
  %t4013 = alloca i64
  store i64 %a97, ptr %t3986
  store i64 %a98, ptr %t3987
  %r3988 = call i64 @rt_str_new()
  store i64 %r3988, ptr %t3989
  %r3990 = load i64, ptr %t3989
  store i64 %r3990, ptr %t3991
  %r3992 = load i64, ptr %t3991
  store i64 %r3992, ptr %t3993
  %r3994 = load i64, ptr %t3993
  %r3995 = load i64, ptr %t3987
  store i64 %r3995, ptr %t3996
  %r3997 = load i64, ptr %t3996
  %r3998 = load i64, ptr %t3986
  store i64 %r3998, ptr %t3999
  %r4000 = load i64, ptr %t3999
  %r4001 = call i64 @rt_str_push_value(i64 %r3994,i64 %r3997,i64 %r4000)
  store i64 %r4001, ptr %t4002
  %r4003 = load i64, ptr %t3991
  store i64 %r4003, ptr %t4004
  %r4005 = load i64, ptr %t4004
  %r4006 = call i64 @rt_str_say(i64 %r4005)
  store i64 %r4006, ptr %t4007
  %r4008 = load i64, ptr %t3991
  store i64 %r4008, ptr %t4009
  %r4010 = load i64, ptr %t4009
  %r4011 = call i64 @rt_str_free(i64 %r4010)
  store i64 %r4011, ptr %t4012
  store i64 0, ptr %t4013
  %r4014 = load i64, ptr %t4013
  ret i64 %r4014
}
define i64 @rt_v_slot(i64 %a99) {
entry:
  %t4015 = alloca i64
  %t4016 = alloca i64
  %t4019 = alloca i64
  %t4021 = alloca i64
  %t4022 = alloca i64
  %t4026 = alloca i64
  %t4030 = alloca i64
  store i64 %a99, ptr %t4015
  store i64 5, ptr %t4016
  %r4017 = load i64, ptr %t4016
  %r4018 = call i64 @rt_st(i64 %r4017)
  store i64 %r4018, ptr %t4019
  %r4020 = load i64, ptr %t4015
  store i64 %r4020, ptr %t4021
  store i64 32, ptr %t4022
  %r4023 = load i64, ptr %t4021
  %r4024 = load i64, ptr %t4022
  %r4025 = call i64 @rt_wmul(i64 %r4023, i64 %r4024, i64 7)
  store i64 %r4025, ptr %t4026
  %r4027 = load i64, ptr %t4019
  %r4028 = load i64, ptr %t4026
  %r4029 = call i64 @rt_wadd(i64 %r4027, i64 %r4028, i64 7)
  store i64 %r4029, ptr %t4030
  %r4031 = load i64, ptr %t4030
  ret i64 %r4031
}
define i64 @rt_vec_new() {
entry:
  %t4032 = alloca i64
  %t4034 = alloca i64
  %t4037 = alloca i64
  %t4038 = alloca i64
  %t4042 = alloca i64
  %t4045 = alloca i64
  %t4046 = alloca i64
  %t4049 = alloca i64
  %t4050 = alloca i64
  %t4054 = alloca i64
  %t4056 = alloca i64
  %t4058 = alloca i64
  %t4059 = alloca i64
  %t4064 = alloca i64
  %t4072 = alloca i64
  %t4075 = alloca i64
  %t4077 = alloca i64
  %t4078 = alloca i64
  %t4081 = alloca i64
  %t4084 = alloca i64
  %t4085 = alloca i64
  %t4089 = alloca i64
  %t4092 = alloca i64
  %t4094 = alloca i64
  %t4096 = alloca i64
  %t4099 = alloca i64
  %t4101 = alloca i64
  %t4102 = alloca i64
  %t4106 = alloca i64
  %t4108 = alloca i64
  %t4111 = alloca i64
  %t4113 = alloca i64
  %t4114 = alloca i64
  %t4118 = alloca i64
  %t4120 = alloca i64
  %t4123 = alloca i64
  %t4125 = alloca i64
  %t4126 = alloca i64
  %t4130 = alloca i64
  %t4132 = alloca i64
  %t4135 = alloca i64
  %t4137 = alloca i64
  %t4067 = alloca i64
  %t4140 = alloca i64
  %t4143 = alloca i64
  %t4144 = alloca i64
  %t4147 = alloca i64
  %t4152 = alloca i64
  %t4159 = alloca i64
  %t4162 = alloca i64
  %t4163 = alloca i64
  %t4167 = alloca i64
  %t4169 = alloca i64
  %t4170 = alloca i64
  %t4173 = alloca i64
  %t4174 = alloca i64
  %t4179 = alloca i64
  %t4186 = alloca i64
  %t4182 = alloca i64
  %t4189 = alloca i64
  %t4191 = alloca i64
  %t4192 = alloca i64
  %t4196 = alloca i64
  %t4201 = alloca i64
  %t4209 = alloca i64
  %t4204 = alloca i64
  %t4210 = alloca i64
  %t4212 = alloca i64
  %t4215 = alloca i64
  %t4218 = alloca i64
  %t4219 = alloca i64
  %t4223 = alloca i64
  %t4226 = alloca i64
  %t4229 = alloca i64
  %t4230 = alloca i64
  %t4233 = alloca i64
  %t4236 = alloca i64
  %t4155 = alloca i64
  %t4237 = alloca i64
  %t4240 = alloca i64
  %t4242 = alloca i64
  %t4244 = alloca i64
  %t4247 = alloca i64
  %t4249 = alloca i64
  %t4251 = alloca i64
  %t4253 = alloca i64
  %t4256 = alloca i64
  %t4258 = alloca i64
  %t4259 = alloca i64
  %t4263 = alloca i64
  %t4265 = alloca i64
  %t4268 = alloca i64
  %t4270 = alloca i64
  %t4271 = alloca i64
  %t4275 = alloca i64
  %t4277 = alloca i64
  %t4280 = alloca i64
  %t4282 = alloca i64
  %t4283 = alloca i64
  %t4287 = alloca i64
  %t4289 = alloca i64
  %t4292 = alloca i64
  %t4293 = alloca i64
  %t4296 = alloca i64
  %t4297 = alloca i64
  %t4301 = alloca i64
  %t4304 = alloca i64
  %t4306 = alloca i64
  store i64 9, ptr %t4032
  %r4033 = load i64, ptr %t4032
  store i64 9, ptr %t4034
  %r4035 = load i64, ptr %t4034
  %r4036 = call i64 @rt_st(i64 %r4035)
  store i64 %r4036, ptr %t4037
  store i64 1, ptr %t4038
  %r4039 = load i64, ptr %t4037
  %r4040 = load i64, ptr %t4038
  %r4041 = call i64 @rt_wadd(i64 %r4039, i64 %r4040, i64 7)
  store i64 %r4041, ptr %t4042
  %r4043 = load i64, ptr %t4042
  %r4044 = call i64 @rt_set_st(i64 %r4033,i64 %r4043)
  store i64 %r4044, ptr %t4045
  store i64 8, ptr %t4046
  %r4047 = load i64, ptr %t4046
  %r4048 = call i64 @rt_st(i64 %r4047)
  store i64 %r4048, ptr %t4049
  store i64 1, ptr %t4050
  %r4051 = load i64, ptr %t4049
  %r4052 = load i64, ptr %t4050
  %r4053 = call i64 @rt_wsub(i64 %r4051, i64 %r4052, i64 7)
  store i64 %r4053, ptr %t4054
  %r4055 = load i64, ptr %t4054
  store i64 %r4055, ptr %t4056
  %r4057 = load i64, ptr %t4056
  store i64 %r4057, ptr %t4058
  store i64 0, ptr %t4059
  %r4060 = load i64, ptr %t4058
  %r4061 = load i64, ptr %t4059
  %r4062 = icmp sge i64 %r4060, %r4061
  %r4063 = zext i1 %r4062 to i64
  store i64 %r4063, ptr %t4064
  %r4065 = load i64, ptr %t4064
  %r4066 = icmp ne i64 %r4065, 0
  store i64 zeroinitializer, ptr %t4067
  br i1 %r4066, label %L4068, label %L4070
L4068:
  %r4071 = load i64, ptr %t4056
  store i64 %r4071, ptr %t4072
  %r4073 = load i64, ptr %t4072
  %r4074 = call i64 @rt_v_slot(i64 %r4073)
  store i64 %r4074, ptr %t4075
  %r4076 = load i64, ptr %t4075
  store i64 %r4076, ptr %t4077
  store i64 8, ptr %t4078
  %r4079 = load i64, ptr %t4078
  %r4080 = load i64, ptr %t4077
  store i64 %r4080, ptr %t4081
  %r4082 = load i64, ptr %t4081
  %r4083 = call i64 @rt_peek(i64 %r4082)
  store i64 %r4083, ptr %t4084
  store i64 1, ptr %t4085
  %r4086 = load i64, ptr %t4084
  %r4087 = load i64, ptr %t4085
  %r4088 = call i64 @rt_wadd(i64 %r4086, i64 %r4087, i64 7)
  store i64 %r4088, ptr %t4089
  %r4090 = load i64, ptr %t4089
  %r4091 = call i64 @rt_set_st(i64 %r4079,i64 %r4090)
  store i64 %r4091, ptr %t4092
  %r4093 = load i64, ptr %t4077
  store i64 %r4093, ptr %t4094
  %r4095 = load i64, ptr %t4094
  store i64 0, ptr %t4096
  %r4097 = load i64, ptr %t4096
  %r4098 = call i64 @rt_poke(i64 %r4095,i64 %r4097)
  store i64 %r4098, ptr %t4099
  %r4100 = load i64, ptr %t4077
  store i64 %r4100, ptr %t4101
  store i64 8, ptr %t4102
  %r4103 = load i64, ptr %t4101
  %r4104 = load i64, ptr %t4102
  %r4105 = call i64 @rt_wadd(i64 %r4103, i64 %r4104, i64 7)
  store i64 %r4105, ptr %t4106
  %r4107 = load i64, ptr %t4106
  store i64 0, ptr %t4108
  %r4109 = load i64, ptr %t4108
  %r4110 = call i64 @rt_poke(i64 %r4107,i64 %r4109)
  store i64 %r4110, ptr %t4111
  %r4112 = load i64, ptr %t4077
  store i64 %r4112, ptr %t4113
  store i64 16, ptr %t4114
  %r4115 = load i64, ptr %t4113
  %r4116 = load i64, ptr %t4114
  %r4117 = call i64 @rt_wadd(i64 %r4115, i64 %r4116, i64 7)
  store i64 %r4117, ptr %t4118
  %r4119 = load i64, ptr %t4118
  store i64 0, ptr %t4120
  %r4121 = load i64, ptr %t4120
  %r4122 = call i64 @rt_poke(i64 %r4119,i64 %r4121)
  store i64 %r4122, ptr %t4123
  %r4124 = load i64, ptr %t4077
  store i64 %r4124, ptr %t4125
  store i64 24, ptr %t4126
  %r4127 = load i64, ptr %t4125
  %r4128 = load i64, ptr %t4126
  %r4129 = call i64 @rt_wadd(i64 %r4127, i64 %r4128, i64 7)
  store i64 %r4129, ptr %t4130
  %r4131 = load i64, ptr %t4130
  store i64 0, ptr %t4132
  %r4133 = load i64, ptr %t4132
  %r4134 = call i64 @rt_poke(i64 %r4131,i64 %r4133)
  store i64 %r4134, ptr %t4135
  %r4136 = load i64, ptr %t4056
  store i64 %r4136, ptr %t4137
  %r4138 = load i64, ptr %t4137
  ret i64 %r4138
L4139:
  store i64 0, ptr %t4067
  br label %L4070
L4070:
  store i64 6, ptr %t4140
  %r4141 = load i64, ptr %t4140
  %r4142 = call i64 @rt_st(i64 %r4141)
  store i64 %r4142, ptr %t4143
  store i64 7, ptr %t4144
  %r4145 = load i64, ptr %t4144
  %r4146 = call i64 @rt_st(i64 %r4145)
  store i64 %r4146, ptr %t4147
  %r4148 = load i64, ptr %t4143
  %r4149 = load i64, ptr %t4147
  %r4150 = icmp eq i64 %r4148, %r4149
  %r4151 = zext i1 %r4150 to i64
  store i64 %r4151, ptr %t4152
  %r4153 = load i64, ptr %t4152
  %r4154 = icmp ne i64 %r4153, 0
  store i64 zeroinitializer, ptr %t4155
  br i1 %r4154, label %L4156, label %L4158
L4156:
  store i64 7, ptr %t4159
  %r4160 = load i64, ptr %t4159
  %r4161 = call i64 @rt_st(i64 %r4160)
  store i64 %r4161, ptr %t4162
  store i64 2, ptr %t4163
  %r4164 = load i64, ptr %t4162
  %r4165 = load i64, ptr %t4163
  %r4166 = call i64 @rt_wmul(i64 %r4164, i64 %r4165, i64 7)
  store i64 %r4166, ptr %t4167
  %r4168 = load i64, ptr %t4167
  store i64 %r4168, ptr %t4169
  store i64 7, ptr %t4170
  %r4171 = load i64, ptr %t4170
  %r4172 = call i64 @rt_st(i64 %r4171)
  store i64 %r4172, ptr %t4173
  store i64 16, ptr %t4174
  %r4175 = load i64, ptr %t4173
  %r4176 = load i64, ptr %t4174
  %r4177 = icmp slt i64 %r4175, %r4176
  %r4178 = zext i1 %r4177 to i64
  store i64 %r4178, ptr %t4179
  %r4180 = load i64, ptr %t4179
  %r4181 = icmp ne i64 %r4180, 0
  store i64 zeroinitializer, ptr %t4182
  br i1 %r4181, label %L4183, label %L4185
L4183:
  store i64 16, ptr %t4186
  %r4187 = load i64, ptr %t4186
  store i64 %r4187, ptr %t4169
  store i64 0, ptr %t4182
  br label %L4185
L4185:
  %r4188 = load i64, ptr %t4169
  store i64 %r4188, ptr %t4189
  %r4190 = call i64 @rt_max_word()
  store i64 %r4190, ptr %t4191
  store i64 32, ptr %t4192
  %r4193 = load i64, ptr %t4191
  %r4194 = load i64, ptr %t4192
  %r4195 = call i64 @rt_wquotient(i64 %r4193, i64 %r4194, i64 7)
  store i64 %r4195, ptr %t4196
  %r4197 = load i64, ptr %t4189
  %r4198 = load i64, ptr %t4196
  %r4199 = icmp sgt i64 %r4197, %r4198
  %r4200 = zext i1 %r4199 to i64
  store i64 %r4200, ptr %t4201
  %r4202 = load i64, ptr %t4201
  %r4203 = icmp ne i64 %r4202, 0
  store i64 zeroinitializer, ptr %t4204
  br i1 %r4203, label %L4205, label %L4207
L4205:
  %r4208 = call i64 @rt_sv_fail()
  store i64 %r4208, ptr %t4209
  store i64 0, ptr %t4204
  br label %L4207
L4207:
  store i64 5, ptr %t4210
  %r4211 = load i64, ptr %t4210
  store i64 5, ptr %t4212
  %r4213 = load i64, ptr %t4212
  %r4214 = call i64 @rt_st(i64 %r4213)
  store i64 %r4214, ptr %t4215
  %r4216 = load i64, ptr %t4215
  %r4217 = load i64, ptr %t4169
  store i64 %r4217, ptr %t4218
  store i64 32, ptr %t4219
  %r4220 = load i64, ptr %t4218
  %r4221 = load i64, ptr %t4219
  %r4222 = call i64 @rt_wmul(i64 %r4220, i64 %r4221, i64 7)
  store i64 %r4222, ptr %t4223
  %r4224 = load i64, ptr %t4223
  %r4225 = call i64 @rt_resize(i64 %r4216,i64 %r4224)
  store i64 %r4225, ptr %t4226
  %r4227 = load i64, ptr %t4226
  %r4228 = call i64 @rt_set_st(i64 %r4211,i64 %r4227)
  store i64 %r4228, ptr %t4229
  store i64 7, ptr %t4230
  %r4231 = load i64, ptr %t4230
  %r4232 = load i64, ptr %t4169
  store i64 %r4232, ptr %t4233
  %r4234 = load i64, ptr %t4233
  %r4235 = call i64 @rt_set_st(i64 %r4231,i64 %r4234)
  store i64 %r4235, ptr %t4236
  store i64 0, ptr %t4155
  br label %L4158
L4158:
  store i64 6, ptr %t4237
  %r4238 = load i64, ptr %t4237
  %r4239 = call i64 @rt_st(i64 %r4238)
  store i64 %r4239, ptr %t4240
  %r4241 = load i64, ptr %t4240
  store i64 %r4241, ptr %t4242
  %r4243 = load i64, ptr %t4242
  store i64 %r4243, ptr %t4244
  %r4245 = load i64, ptr %t4244
  %r4246 = call i64 @rt_v_slot(i64 %r4245)
  store i64 %r4246, ptr %t4247
  %r4248 = load i64, ptr %t4247
  store i64 %r4248, ptr %t4249
  %r4250 = load i64, ptr %t4249
  store i64 %r4250, ptr %t4251
  %r4252 = load i64, ptr %t4251
  store i64 0, ptr %t4253
  %r4254 = load i64, ptr %t4253
  %r4255 = call i64 @rt_poke(i64 %r4252,i64 %r4254)
  store i64 %r4255, ptr %t4256
  %r4257 = load i64, ptr %t4249
  store i64 %r4257, ptr %t4258
  store i64 8, ptr %t4259
  %r4260 = load i64, ptr %t4258
  %r4261 = load i64, ptr %t4259
  %r4262 = call i64 @rt_wadd(i64 %r4260, i64 %r4261, i64 7)
  store i64 %r4262, ptr %t4263
  %r4264 = load i64, ptr %t4263
  store i64 0, ptr %t4265
  %r4266 = load i64, ptr %t4265
  %r4267 = call i64 @rt_poke(i64 %r4264,i64 %r4266)
  store i64 %r4267, ptr %t4268
  %r4269 = load i64, ptr %t4249
  store i64 %r4269, ptr %t4270
  store i64 16, ptr %t4271
  %r4272 = load i64, ptr %t4270
  %r4273 = load i64, ptr %t4271
  %r4274 = call i64 @rt_wadd(i64 %r4272, i64 %r4273, i64 7)
  store i64 %r4274, ptr %t4275
  %r4276 = load i64, ptr %t4275
  store i64 0, ptr %t4277
  %r4278 = load i64, ptr %t4277
  %r4279 = call i64 @rt_poke(i64 %r4276,i64 %r4278)
  store i64 %r4279, ptr %t4280
  %r4281 = load i64, ptr %t4249
  store i64 %r4281, ptr %t4282
  store i64 24, ptr %t4283
  %r4284 = load i64, ptr %t4282
  %r4285 = load i64, ptr %t4283
  %r4286 = call i64 @rt_wadd(i64 %r4284, i64 %r4285, i64 7)
  store i64 %r4286, ptr %t4287
  %r4288 = load i64, ptr %t4287
  store i64 0, ptr %t4289
  %r4290 = load i64, ptr %t4289
  %r4291 = call i64 @rt_poke(i64 %r4288,i64 %r4290)
  store i64 %r4291, ptr %t4292
  store i64 6, ptr %t4293
  %r4294 = load i64, ptr %t4293
  %r4295 = load i64, ptr %t4242
  store i64 %r4295, ptr %t4296
  store i64 1, ptr %t4297
  %r4298 = load i64, ptr %t4296
  %r4299 = load i64, ptr %t4297
  %r4300 = call i64 @rt_wadd(i64 %r4298, i64 %r4299, i64 7)
  store i64 %r4300, ptr %t4301
  %r4302 = load i64, ptr %t4301
  %r4303 = call i64 @rt_set_st(i64 %r4294,i64 %r4302)
  store i64 %r4303, ptr %t4304
  %r4305 = load i64, ptr %t4242
  store i64 %r4305, ptr %t4306
  %r4307 = load i64, ptr %t4306
  ret i64 %r4307
}
define i64 @rt_vec_obj(i64 %a100) {
entry:
  %t4308 = alloca i64
  %t4310 = alloca i64
  %t4311 = alloca i64
  %t4316 = alloca i64
  %t4318 = alloca i64
  %t4324 = alloca i64
  %t4325 = alloca i64
  %t4328 = alloca i64
  %t4333 = alloca i64
  %t4342 = alloca i64
  %t4344 = alloca i64
  %t4346 = alloca i64
  %t4337 = alloca i64
  %t4348 = alloca i64
  %t4351 = alloca i64
  %t4353 = alloca i64
  %t4355 = alloca i64
  %t4356 = alloca i64
  %t4360 = alloca i64
  %t4363 = alloca i64
  %t4364 = alloca i64
  %t4369 = alloca i64
  %t4377 = alloca i64
  %t4379 = alloca i64
  %t4381 = alloca i64
  %t4372 = alloca i64
  %t4383 = alloca i64
  store i64 %a100, ptr %t4308
  %r4309 = load i64, ptr %t4308
  store i64 %r4309, ptr %t4310
  store i64 0, ptr %t4311
  %r4312 = load i64, ptr %t4310
  %r4313 = load i64, ptr %t4311
  %r4314 = icmp slt i64 %r4312, %r4313
  %r4315 = zext i1 %r4314 to i64
  store i64 %r4315, ptr %t4316
  %r4317 = load i64, ptr %t4316
  store i64 %r4317, ptr %t4318
  %r4319 = load i64, ptr %t4318
  %r4320 = icmp ne i64 %r4319, 0
  br i1 %r4320, label %L4322, label %L4321
L4321:
  %r4323 = load i64, ptr %t4308
  store i64 %r4323, ptr %t4324
  store i64 6, ptr %t4325
  %r4326 = load i64, ptr %t4325
  %r4327 = call i64 @rt_st(i64 %r4326)
  store i64 %r4327, ptr %t4328
  %r4329 = load i64, ptr %t4324
  %r4330 = load i64, ptr %t4328
  %r4331 = icmp sge i64 %r4329, %r4330
  %r4332 = zext i1 %r4331 to i64
  store i64 %r4332, ptr %t4333
  %r4334 = load i64, ptr %t4333
  store i64 %r4334, ptr %t4318
  br label %L4322
L4322:
  %r4335 = load i64, ptr %t4318
  %r4336 = icmp ne i64 %r4335, 0
  store i64 zeroinitializer, ptr %t4337
  br i1 %r4336, label %L4338, label %L4340
L4338:
  %r4341 = call i64 @rt_m_prefix()
  store i64 %r4341, ptr %t4342
  %r4343 = call i64 @rt_m_vec_range()
  store i64 %r4343, ptr %t4344
  %r4345 = call i64 @rt_die()
  store i64 %r4345, ptr %t4346
  store i64 0, ptr %t4337
  br label %L4340
L4340:
  %r4347 = load i64, ptr %t4308
  store i64 %r4347, ptr %t4348
  %r4349 = load i64, ptr %t4348
  %r4350 = call i64 @rt_v_slot(i64 %r4349)
  store i64 %r4350, ptr %t4351
  %r4352 = load i64, ptr %t4351
  store i64 %r4352, ptr %t4353
  %r4354 = load i64, ptr %t4353
  store i64 %r4354, ptr %t4355
  store i64 8, ptr %t4356
  %r4357 = load i64, ptr %t4355
  %r4358 = load i64, ptr %t4356
  %r4359 = call i64 @rt_wadd(i64 %r4357, i64 %r4358, i64 7)
  store i64 %r4359, ptr %t4360
  %r4361 = load i64, ptr %t4360
  %r4362 = call i64 @rt_peek(i64 %r4361)
  store i64 %r4362, ptr %t4363
  store i64 -1, ptr %t4364
  %r4365 = load i64, ptr %t4363
  %r4366 = load i64, ptr %t4364
  %r4367 = icmp eq i64 %r4365, %r4366
  %r4368 = zext i1 %r4367 to i64
  store i64 %r4368, ptr %t4369
  %r4370 = load i64, ptr %t4369
  %r4371 = icmp ne i64 %r4370, 0
  store i64 zeroinitializer, ptr %t4372
  br i1 %r4371, label %L4373, label %L4375
L4373:
  %r4376 = call i64 @rt_m_prefix()
  store i64 %r4376, ptr %t4377
  %r4378 = call i64 @rt_m_vec_freed()
  store i64 %r4378, ptr %t4379
  %r4380 = call i64 @rt_die()
  store i64 %r4380, ptr %t4381
  store i64 0, ptr %t4372
  br label %L4375
L4375:
  %r4382 = load i64, ptr %t4353
  store i64 %r4382, ptr %t4383
  %r4384 = load i64, ptr %t4383
  ret i64 %r4384
}
define i64 @rt_vec_drop_elem(i64 %a101,i64 %a102) {
entry:
  %t4385 = alloca i64
  %t4386 = alloca i64
  %t4388 = alloca i64
  %t4389 = alloca i64
  %t4394 = alloca i64
  %t4402 = alloca i64
  %t4405 = alloca i64
  %t4407 = alloca i64
  %t4408 = alloca i64
  %t4413 = alloca i64
  %t4421 = alloca i64
  %t4424 = alloca i64
  %t4426 = alloca i64
  %t4427 = alloca i64
  %t4432 = alloca i64
  %t4439 = alloca i64
  %t4442 = alloca i64
  %t4443 = alloca i64
  %t4448 = alloca i64
  %t4456 = alloca i64
  %t4458 = alloca i64
  %t4460 = alloca i64
  %t4451 = alloca i64
  %t4461 = alloca i64
  %t4464 = alloca i64
  %t4467 = alloca i64
  %t4470 = alloca i64
  %t4435 = alloca i64
  %t4416 = alloca i64
  %t4397 = alloca i64
  store i64 %a101, ptr %t4385
  store i64 %a102, ptr %t4386
  %r4387 = load i64, ptr %t4385
  store i64 %r4387, ptr %t4388
  store i64 3, ptr %t4389
  %r4390 = load i64, ptr %t4388
  %r4391 = load i64, ptr %t4389
  %r4392 = icmp eq i64 %r4390, %r4391
  %r4393 = zext i1 %r4392 to i64
  store i64 %r4393, ptr %t4394
  %r4395 = load i64, ptr %t4394
  %r4396 = icmp ne i64 %r4395, 0
  store i64 zeroinitializer, ptr %t4397
  br i1 %r4396, label %L4398, label %L4399
L4398:
  %r4401 = load i64, ptr %t4386
  store i64 %r4401, ptr %t4402
  %r4403 = load i64, ptr %t4402
  %r4404 = call i64 @rt_str_free(i64 %r4403)
  store i64 %r4404, ptr %t4405
  store i64 0, ptr %t4397
  br label %L4400
L4399:
  %r4406 = load i64, ptr %t4385
  store i64 %r4406, ptr %t4407
  store i64 1000000, ptr %t4408
  %r4409 = load i64, ptr %t4407
  %r4410 = load i64, ptr %t4408
  %r4411 = icmp sge i64 %r4409, %r4410
  %r4412 = zext i1 %r4411 to i64
  store i64 %r4412, ptr %t4413
  %r4414 = load i64, ptr %t4413
  %r4415 = icmp ne i64 %r4414, 0
  store i64 zeroinitializer, ptr %t4416
  br i1 %r4415, label %L4417, label %L4418
L4417:
  %r4420 = load i64, ptr %t4386
  store i64 %r4420, ptr %t4421
  %r4422 = load i64, ptr %t4421
  %r4423 = call i64 @rt_vec_free(i64 %r4422)
  store i64 %r4423, ptr %t4424
  store i64 0, ptr %t4416
  br label %L4419
L4418:
  %r4425 = load i64, ptr %t4385
  store i64 %r4425, ptr %t4426
  store i64 1000, ptr %t4427
  %r4428 = load i64, ptr %t4426
  %r4429 = load i64, ptr %t4427
  %r4430 = icmp sge i64 %r4428, %r4429
  %r4431 = zext i1 %r4430 to i64
  store i64 %r4431, ptr %t4432
  %r4433 = load i64, ptr %t4432
  %r4434 = icmp ne i64 %r4433, 0
  store i64 zeroinitializer, ptr %t4435
  br i1 %r4434, label %L4436, label %L4438
L4436:
  store i64 12, ptr %t4439
  %r4440 = load i64, ptr %t4439
  %r4441 = call i64 @rt_st(i64 %r4440)
  store i64 %r4441, ptr %t4442
  store i64 0, ptr %t4443
  %r4444 = load i64, ptr %t4442
  %r4445 = load i64, ptr %t4443
  %r4446 = icmp eq i64 %r4444, %r4445
  %r4447 = zext i1 %r4446 to i64
  store i64 %r4447, ptr %t4448
  %r4449 = load i64, ptr %t4448
  %r4450 = icmp ne i64 %r4449, 0
  store i64 zeroinitializer, ptr %t4451
  br i1 %r4450, label %L4452, label %L4454
L4452:
  %r4455 = call i64 @rt_m_prefix()
  store i64 %r4455, ptr %t4456
  %r4457 = call i64 @rt_m_drop_hook()
  store i64 %r4457, ptr %t4458
  %r4459 = call i64 @rt_die()
  store i64 %r4459, ptr %t4460
  store i64 0, ptr %t4451
  br label %L4454
L4454:
  store i64 12, ptr %t4461
  %r4462 = load i64, ptr %t4461
  %r4463 = call i64 @rt_st(i64 %r4462)
  store i64 %r4463, ptr %t4464
  %r4465 = load i64, ptr %t4464
  %r4466 = load i64, ptr %t4385
  store i64 %r4466, ptr %t4467
  %r4468 = load i64, ptr %t4467
  %r4469 = load i64, ptr %t4386
  store i64 %r4469, ptr %t4470
  %r4471 = load i64, ptr %t4470
  %r4472 = load i64, ptr %t4464
  %r4473 = load i64, ptr %t4467
  %r4474 = load i64, ptr %t4470
  call void @tr_call2v(i64 %r4472, i64 %r4473, i64 %r4474)
  store i64 0, ptr %t4435
  br label %L4438
L4438:
  %r4475 = load i64, ptr %t4435
  store i64 %r4475, ptr %t4416
  br label %L4419
L4419:
  %r4476 = load i64, ptr %t4416
  store i64 %r4476, ptr %t4397
  br label %L4400
L4400:
  %r4477 = load i64, ptr %t4397
  ret i64 %r4477
}
define i64 @rt_vec_copy_elem(i64 %a103,i64 %a104) {
entry:
  %t4478 = alloca i64
  %t4479 = alloca i64
  %t4481 = alloca i64
  %t4482 = alloca i64
  %t4487 = alloca i64
  %t4495 = alloca i64
  %t4498 = alloca i64
  %t4490 = alloca i64
  %t4502 = alloca i64
  %t4503 = alloca i64
  %t4508 = alloca i64
  %t4516 = alloca i64
  %t4519 = alloca i64
  %t4511 = alloca i64
  %t4523 = alloca i64
  %t4524 = alloca i64
  %t4529 = alloca i64
  %t4536 = alloca i64
  %t4539 = alloca i64
  %t4540 = alloca i64
  %t4545 = alloca i64
  %t4553 = alloca i64
  %t4555 = alloca i64
  %t4557 = alloca i64
  %t4548 = alloca i64
  %t4558 = alloca i64
  %t4561 = alloca i64
  %t4564 = alloca i64
  %t4567 = alloca i64
  %t4573 = alloca i64
  %t4532 = alloca i64
  %t4577 = alloca i64
  store i64 %a103, ptr %t4478
  store i64 %a104, ptr %t4479
  %r4480 = load i64, ptr %t4478
  store i64 %r4480, ptr %t4481
  store i64 3, ptr %t4482
  %r4483 = load i64, ptr %t4481
  %r4484 = load i64, ptr %t4482
  %r4485 = icmp eq i64 %r4483, %r4484
  %r4486 = zext i1 %r4485 to i64
  store i64 %r4486, ptr %t4487
  %r4488 = load i64, ptr %t4487
  %r4489 = icmp ne i64 %r4488, 0
  store i64 zeroinitializer, ptr %t4490
  br i1 %r4489, label %L4491, label %L4493
L4491:
  %r4494 = load i64, ptr %t4479
  store i64 %r4494, ptr %t4495
  %r4496 = load i64, ptr %t4495
  %r4497 = call i64 @rt_str_copy(i64 %r4496)
  store i64 %r4497, ptr %t4498
  %r4499 = load i64, ptr %t4498
  ret i64 %r4499
L4500:
  store i64 0, ptr %t4490
  br label %L4493
L4493:
  %r4501 = load i64, ptr %t4478
  store i64 %r4501, ptr %t4502
  store i64 1000000, ptr %t4503
  %r4504 = load i64, ptr %t4502
  %r4505 = load i64, ptr %t4503
  %r4506 = icmp sge i64 %r4504, %r4505
  %r4507 = zext i1 %r4506 to i64
  store i64 %r4507, ptr %t4508
  %r4509 = load i64, ptr %t4508
  %r4510 = icmp ne i64 %r4509, 0
  store i64 zeroinitializer, ptr %t4511
  br i1 %r4510, label %L4512, label %L4514
L4512:
  %r4515 = load i64, ptr %t4479
  store i64 %r4515, ptr %t4516
  %r4517 = load i64, ptr %t4516
  %r4518 = call i64 @rt_vec_copy(i64 %r4517)
  store i64 %r4518, ptr %t4519
  %r4520 = load i64, ptr %t4519
  ret i64 %r4520
L4521:
  store i64 0, ptr %t4511
  br label %L4514
L4514:
  %r4522 = load i64, ptr %t4478
  store i64 %r4522, ptr %t4523
  store i64 1000, ptr %t4524
  %r4525 = load i64, ptr %t4523
  %r4526 = load i64, ptr %t4524
  %r4527 = icmp sge i64 %r4525, %r4526
  %r4528 = zext i1 %r4527 to i64
  store i64 %r4528, ptr %t4529
  %r4530 = load i64, ptr %t4529
  %r4531 = icmp ne i64 %r4530, 0
  store i64 zeroinitializer, ptr %t4532
  br i1 %r4531, label %L4533, label %L4535
L4533:
  store i64 11, ptr %t4536
  %r4537 = load i64, ptr %t4536
  %r4538 = call i64 @rt_st(i64 %r4537)
  store i64 %r4538, ptr %t4539
  store i64 0, ptr %t4540
  %r4541 = load i64, ptr %t4539
  %r4542 = load i64, ptr %t4540
  %r4543 = icmp eq i64 %r4541, %r4542
  %r4544 = zext i1 %r4543 to i64
  store i64 %r4544, ptr %t4545
  %r4546 = load i64, ptr %t4545
  %r4547 = icmp ne i64 %r4546, 0
  store i64 zeroinitializer, ptr %t4548
  br i1 %r4547, label %L4549, label %L4551
L4549:
  %r4552 = call i64 @rt_m_prefix()
  store i64 %r4552, ptr %t4553
  %r4554 = call i64 @rt_m_copy_hook()
  store i64 %r4554, ptr %t4555
  %r4556 = call i64 @rt_die()
  store i64 %r4556, ptr %t4557
  store i64 0, ptr %t4548
  br label %L4551
L4551:
  store i64 11, ptr %t4558
  %r4559 = load i64, ptr %t4558
  %r4560 = call i64 @rt_st(i64 %r4559)
  store i64 %r4560, ptr %t4561
  %r4562 = load i64, ptr %t4561
  %r4563 = load i64, ptr %t4478
  store i64 %r4563, ptr %t4564
  %r4565 = load i64, ptr %t4564
  %r4566 = load i64, ptr %t4479
  store i64 %r4566, ptr %t4567
  %r4568 = load i64, ptr %t4567
  %r4569 = load i64, ptr %t4561
  %r4570 = load i64, ptr %t4564
  %r4571 = load i64, ptr %t4567
  %r4572 = call i64 @tr_call2(i64 %r4569, i64 %r4570, i64 %r4571)
  store i64 %r4572, ptr %t4573
  %r4574 = load i64, ptr %t4573
  ret i64 %r4574
L4575:
  store i64 0, ptr %t4532
  br label %L4535
L4535:
  %r4576 = load i64, ptr %t4479
  store i64 %r4576, ptr %t4577
  %r4578 = load i64, ptr %t4577
  ret i64 %r4578
}
define i64 @rt_vec_free(i64 %a105) {
entry:
  %t4579 = alloca i64
  %t4581 = alloca i64
  %t4582 = alloca i64
  %t4587 = alloca i64
  %t4594 = alloca i64
  %t4590 = alloca i64
  %t4598 = alloca i64
  %t4601 = alloca i64
  %t4603 = alloca i64
  %t4605 = alloca i64
  %t4608 = alloca i64
  %t4610 = alloca i64
  %t4612 = alloca i64
  %t4613 = alloca i64
  %t4617 = alloca i64
  %t4620 = alloca i64
  %t4622 = alloca i64
  %t4623 = alloca i64
  %t4625 = alloca i64
  %t4630 = alloca i64
  %t4632 = alloca i64
  %t4637 = alloca i64
  %t4641 = alloca i64
  %t4644 = alloca i64
  %t4647 = alloca i64
  %t4648 = alloca i64
  %t4652 = alloca i64
  %t4655 = alloca i64
  %t4657 = alloca i64
  %t4658 = alloca i64
  %t4662 = alloca i64
  %t4666 = alloca i64
  %t4669 = alloca i64
  %t4672 = alloca i64
  %t4673 = alloca i64
  %t4677 = alloca i64
  %t4680 = alloca i64
  %t4683 = alloca i64
  %t4685 = alloca i64
  %t4687 = alloca i64
  %t4688 = alloca i64
  %t4692 = alloca i64
  %t4695 = alloca i64
  %t4699 = alloca i64
  %t4700 = alloca i64
  %t4704 = alloca i64
  %t4706 = alloca i64
  %t4709 = alloca i64
  %t4711 = alloca i64
  %t4712 = alloca i64
  %t4716 = alloca i64
  %t4718 = alloca i64
  %t4721 = alloca i64
  %t4723 = alloca i64
  %t4725 = alloca i64
  %t4728 = alloca i64
  %t4729 = alloca i64
  %t4733 = alloca i64
  %t4736 = alloca i64
  %t4737 = alloca i64
  %t4740 = alloca i64
  %t4741 = alloca i64
  %t4745 = alloca i64
  %t4748 = alloca i64
  %t4749 = alloca i64
  %t4751 = alloca i64
  %t4754 = alloca i64
  %t4755 = alloca i64
  %t4759 = alloca i64
  %t4762 = alloca i64
  %t4763 = alloca i64
  store i64 %a105, ptr %t4579
  %r4580 = load i64, ptr %t4579
  store i64 %r4580, ptr %t4581
  store i64 -1, ptr %t4582
  %r4583 = load i64, ptr %t4581
  %r4584 = load i64, ptr %t4582
  %r4585 = icmp eq i64 %r4583, %r4584
  %r4586 = zext i1 %r4585 to i64
  store i64 %r4586, ptr %t4587
  %r4588 = load i64, ptr %t4587
  %r4589 = icmp ne i64 %r4588, 0
  store i64 zeroinitializer, ptr %t4590
  br i1 %r4589, label %L4591, label %L4593
L4591:
  store i64 0, ptr %t4594
  %r4595 = load i64, ptr %t4594
  ret i64 %r4595
L4596:
  store i64 0, ptr %t4590
  br label %L4593
L4593:
  %r4597 = load i64, ptr %t4579
  store i64 %r4597, ptr %t4598
  %r4599 = load i64, ptr %t4598
  %r4600 = call i64 @rt_vec_obj(i64 %r4599)
  store i64 %r4600, ptr %t4601
  %r4602 = load i64, ptr %t4601
  store i64 %r4602, ptr %t4603
  %r4604 = load i64, ptr %t4603
  store i64 %r4604, ptr %t4605
  %r4606 = load i64, ptr %t4605
  %r4607 = call i64 @rt_peek(i64 %r4606)
  store i64 %r4607, ptr %t4608
  %r4609 = load i64, ptr %t4608
  store i64 %r4609, ptr %t4610
  %r4611 = load i64, ptr %t4603
  store i64 %r4611, ptr %t4612
  store i64 24, ptr %t4613
  %r4614 = load i64, ptr %t4612
  %r4615 = load i64, ptr %t4613
  %r4616 = call i64 @rt_wadd(i64 %r4614, i64 %r4615, i64 7)
  store i64 %r4616, ptr %t4617
  %r4618 = load i64, ptr %t4617
  %r4619 = call i64 @rt_peek(i64 %r4618)
  store i64 %r4619, ptr %t4620
  %r4621 = load i64, ptr %t4620
  store i64 %r4621, ptr %t4622
  store i64 0, ptr %t4623
  %r4624 = load i64, ptr %t4623
  store i64 %r4624, ptr %t4625
  br label %L4626
L4626:
  %r4629 = load i64, ptr %t4625
  store i64 %r4629, ptr %t4630
  %r4631 = load i64, ptr %t4610
  store i64 %r4631, ptr %t4632
  %r4633 = load i64, ptr %t4630
  %r4634 = load i64, ptr %t4632
  %r4635 = icmp slt i64 %r4633, %r4634
  %r4636 = zext i1 %r4635 to i64
  store i64 %r4636, ptr %t4637
  %r4638 = load i64, ptr %t4637
  %r4639 = icmp ne i64 %r4638, 0
  br i1 %r4639, label %L4627, label %L4628
L4627:
  %r4640 = load i64, ptr %t4622
  store i64 %r4640, ptr %t4641
  %r4642 = load i64, ptr %t4641
  %r4643 = load i64, ptr %t4579
  store i64 %r4643, ptr %t4644
  %r4645 = load i64, ptr %t4644
  %r4646 = call i64 @rt_v_slot(i64 %r4645)
  store i64 %r4646, ptr %t4647
  store i64 16, ptr %t4648
  %r4649 = load i64, ptr %t4647
  %r4650 = load i64, ptr %t4648
  %r4651 = call i64 @rt_wadd(i64 %r4649, i64 %r4650, i64 7)
  store i64 %r4651, ptr %t4652
  %r4653 = load i64, ptr %t4652
  %r4654 = call i64 @rt_peek(i64 %r4653)
  store i64 %r4654, ptr %t4655
  %r4656 = load i64, ptr %t4625
  store i64 %r4656, ptr %t4657
  store i64 8, ptr %t4658
  %r4659 = load i64, ptr %t4657
  %r4660 = load i64, ptr %t4658
  %r4661 = call i64 @rt_wmul(i64 %r4659, i64 %r4660, i64 7)
  store i64 %r4661, ptr %t4662
  %r4663 = load i64, ptr %t4655
  %r4664 = load i64, ptr %t4662
  %r4665 = call i64 @rt_wadd(i64 %r4663, i64 %r4664, i64 7)
  store i64 %r4665, ptr %t4666
  %r4667 = load i64, ptr %t4666
  %r4668 = call i64 @rt_peek(i64 %r4667)
  store i64 %r4668, ptr %t4669
  %r4670 = load i64, ptr %t4669
  %r4671 = call i64 @rt_vec_drop_elem(i64 %r4642,i64 %r4670)
  store i64 %r4671, ptr %t4672
  store i64 1, ptr %t4673
  %r4674 = load i64, ptr %t4625
  %r4675 = load i64, ptr %t4673
  %r4676 = call i64 @rt_wadd(i64 %r4674, i64 %r4675, i64 7)
  store i64 %r4676, ptr %t4677
  %r4678 = load i64, ptr %t4677
  store i64 %r4678, ptr %t4625
  br label %L4626
L4628:
  %r4679 = load i64, ptr %t4579
  store i64 %r4679, ptr %t4680
  %r4681 = load i64, ptr %t4680
  %r4682 = call i64 @rt_v_slot(i64 %r4681)
  store i64 %r4682, ptr %t4683
  %r4684 = load i64, ptr %t4683
  store i64 %r4684, ptr %t4685
  %r4686 = load i64, ptr %t4685
  store i64 %r4686, ptr %t4687
  store i64 16, ptr %t4688
  %r4689 = load i64, ptr %t4687
  %r4690 = load i64, ptr %t4688
  %r4691 = call i64 @rt_wadd(i64 %r4689, i64 %r4690, i64 7)
  store i64 %r4691, ptr %t4692
  %r4693 = load i64, ptr %t4692
  %r4694 = call i64 @rt_peek(i64 %r4693)
  store i64 %r4694, ptr %t4695
  %r4696 = load i64, ptr %t4695
  %r4697 = load i64, ptr %t4695
  call void @free(i64 %r4697)
  %r4698 = load i64, ptr %t4685
  store i64 %r4698, ptr %t4699
  store i64 16, ptr %t4700
  %r4701 = load i64, ptr %t4699
  %r4702 = load i64, ptr %t4700
  %r4703 = call i64 @rt_wadd(i64 %r4701, i64 %r4702, i64 7)
  store i64 %r4703, ptr %t4704
  %r4705 = load i64, ptr %t4704
  store i64 0, ptr %t4706
  %r4707 = load i64, ptr %t4706
  %r4708 = call i64 @rt_poke(i64 %r4705,i64 %r4707)
  store i64 %r4708, ptr %t4709
  %r4710 = load i64, ptr %t4685
  store i64 %r4710, ptr %t4711
  store i64 8, ptr %t4712
  %r4713 = load i64, ptr %t4711
  %r4714 = load i64, ptr %t4712
  %r4715 = call i64 @rt_wadd(i64 %r4713, i64 %r4714, i64 7)
  store i64 %r4715, ptr %t4716
  %r4717 = load i64, ptr %t4716
  store i64 -1, ptr %t4718
  %r4719 = load i64, ptr %t4718
  %r4720 = call i64 @rt_poke(i64 %r4717,i64 %r4719)
  store i64 %r4720, ptr %t4721
  %r4722 = load i64, ptr %t4685
  store i64 %r4722, ptr %t4723
  %r4724 = load i64, ptr %t4723
  store i64 8, ptr %t4725
  %r4726 = load i64, ptr %t4725
  %r4727 = call i64 @rt_st(i64 %r4726)
  store i64 %r4727, ptr %t4728
  store i64 1, ptr %t4729
  %r4730 = load i64, ptr %t4728
  %r4731 = load i64, ptr %t4729
  %r4732 = call i64 @rt_wsub(i64 %r4730, i64 %r4731, i64 7)
  store i64 %r4732, ptr %t4733
  %r4734 = load i64, ptr %t4733
  %r4735 = call i64 @rt_poke(i64 %r4724,i64 %r4734)
  store i64 %r4735, ptr %t4736
  store i64 8, ptr %t4737
  %r4738 = load i64, ptr %t4737
  %r4739 = load i64, ptr %t4579
  store i64 %r4739, ptr %t4740
  store i64 1, ptr %t4741
  %r4742 = load i64, ptr %t4740
  %r4743 = load i64, ptr %t4741
  %r4744 = call i64 @rt_wadd(i64 %r4742, i64 %r4743, i64 7)
  store i64 %r4744, ptr %t4745
  %r4746 = load i64, ptr %t4745
  %r4747 = call i64 @rt_set_st(i64 %r4738,i64 %r4746)
  store i64 %r4747, ptr %t4748
  store i64 9, ptr %t4749
  %r4750 = load i64, ptr %t4749
  store i64 9, ptr %t4751
  %r4752 = load i64, ptr %t4751
  %r4753 = call i64 @rt_st(i64 %r4752)
  store i64 %r4753, ptr %t4754
  store i64 1, ptr %t4755
  %r4756 = load i64, ptr %t4754
  %r4757 = load i64, ptr %t4755
  %r4758 = call i64 @rt_wsub(i64 %r4756, i64 %r4757, i64 7)
  store i64 %r4758, ptr %t4759
  %r4760 = load i64, ptr %t4759
  %r4761 = call i64 @rt_set_st(i64 %r4750,i64 %r4760)
  store i64 %r4761, ptr %t4762
  store i64 0, ptr %t4763
  %r4764 = load i64, ptr %t4763
  ret i64 %r4764
}
define i64 @rt_vec_len(i64 %a106) {
entry:
  %t4765 = alloca i64
  %t4767 = alloca i64
  %t4770 = alloca i64
  %t4773 = alloca i64
  store i64 %a106, ptr %t4765
  %r4766 = load i64, ptr %t4765
  store i64 %r4766, ptr %t4767
  %r4768 = load i64, ptr %t4767
  %r4769 = call i64 @rt_vec_obj(i64 %r4768)
  store i64 %r4769, ptr %t4770
  %r4771 = load i64, ptr %t4770
  %r4772 = call i64 @rt_peek(i64 %r4771)
  store i64 %r4772, ptr %t4773
  %r4774 = load i64, ptr %t4773
  ret i64 %r4774
}
define i64 @rt_vec_push(i64 %a107,i64 %a108) {
entry:
  %t4775 = alloca i64
  %t4776 = alloca i64
  %t4778 = alloca i64
  %t4781 = alloca i64
  %t4783 = alloca i64
  %t4785 = alloca i64
  %t4788 = alloca i64
  %t4790 = alloca i64
  %t4792 = alloca i64
  %t4793 = alloca i64
  %t4797 = alloca i64
  %t4799 = alloca i64
  %t4800 = alloca i64
  %t4804 = alloca i64
  %t4807 = alloca i64
  %t4812 = alloca i64
  %t4820 = alloca i64
  %t4821 = alloca i64
  %t4825 = alloca i64
  %t4828 = alloca i64
  %t4831 = alloca i64
  %t4832 = alloca i64
  %t4836 = alloca i64
  %t4838 = alloca i64
  %t4841 = alloca i64
  %t4843 = alloca i64
  %t4845 = alloca i64
  %t4847 = alloca i64
  %t4848 = alloca i64
  %t4852 = alloca i64
  %t4857 = alloca i64
  %t4865 = alloca i64
  %t4860 = alloca i64
  %t4867 = alloca i64
  %t4868 = alloca i64
  %t4872 = alloca i64
  %t4875 = alloca i64
  %t4876 = alloca i64
  %t4880 = alloca i64
  %t4883 = alloca i64
  %t4886 = alloca i64
  %t4887 = alloca i64
  %t4891 = alloca i64
  %t4894 = alloca i64
  %t4897 = alloca i64
  %t4899 = alloca i64
  %t4900 = alloca i64
  %t4904 = alloca i64
  %t4907 = alloca i64
  %t4910 = alloca i64
  %t4815 = alloca i64
  %t4912 = alloca i64
  %t4913 = alloca i64
  %t4917 = alloca i64
  %t4920 = alloca i64
  %t4922 = alloca i64
  %t4923 = alloca i64
  %t4927 = alloca i64
  %t4931 = alloca i64
  %t4934 = alloca i64
  %t4937 = alloca i64
  %t4939 = alloca i64
  %t4942 = alloca i64
  %t4943 = alloca i64
  %t4947 = alloca i64
  %t4950 = alloca i64
  %t4951 = alloca i64
  store i64 %a107, ptr %t4775
  store i64 %a108, ptr %t4776
  %r4777 = load i64, ptr %t4775
  store i64 %r4777, ptr %t4778
  %r4779 = load i64, ptr %t4778
  %r4780 = call i64 @rt_vec_obj(i64 %r4779)
  store i64 %r4780, ptr %t4781
  %r4782 = load i64, ptr %t4781
  store i64 %r4782, ptr %t4783
  %r4784 = load i64, ptr %t4783
  store i64 %r4784, ptr %t4785
  %r4786 = load i64, ptr %t4785
  %r4787 = call i64 @rt_peek(i64 %r4786)
  store i64 %r4787, ptr %t4788
  %r4789 = load i64, ptr %t4788
  store i64 %r4789, ptr %t4790
  %r4791 = load i64, ptr %t4790
  store i64 %r4791, ptr %t4792
  store i64 1, ptr %t4793
  %r4794 = load i64, ptr %t4792
  %r4795 = load i64, ptr %t4793
  %r4796 = call i64 @rt_wadd(i64 %r4794, i64 %r4795, i64 7)
  store i64 %r4796, ptr %t4797
  %r4798 = load i64, ptr %t4783
  store i64 %r4798, ptr %t4799
  store i64 8, ptr %t4800
  %r4801 = load i64, ptr %t4799
  %r4802 = load i64, ptr %t4800
  %r4803 = call i64 @rt_wadd(i64 %r4801, i64 %r4802, i64 7)
  store i64 %r4803, ptr %t4804
  %r4805 = load i64, ptr %t4804
  %r4806 = call i64 @rt_peek(i64 %r4805)
  store i64 %r4806, ptr %t4807
  %r4808 = load i64, ptr %t4797
  %r4809 = load i64, ptr %t4807
  %r4810 = icmp sgt i64 %r4808, %r4809
  %r4811 = zext i1 %r4810 to i64
  store i64 %r4811, ptr %t4812
  %r4813 = load i64, ptr %t4812
  %r4814 = icmp ne i64 %r4813, 0
  store i64 zeroinitializer, ptr %t4815
  br i1 %r4814, label %L4816, label %L4818
L4816:
  %r4819 = load i64, ptr %t4783
  store i64 %r4819, ptr %t4820
  store i64 8, ptr %t4821
  %r4822 = load i64, ptr %t4820
  %r4823 = load i64, ptr %t4821
  %r4824 = call i64 @rt_wadd(i64 %r4822, i64 %r4823, i64 7)
  store i64 %r4824, ptr %t4825
  %r4826 = load i64, ptr %t4825
  %r4827 = call i64 @rt_peek(i64 %r4826)
  store i64 %r4827, ptr %t4828
  %r4829 = load i64, ptr %t4828
  %r4830 = load i64, ptr %t4790
  store i64 %r4830, ptr %t4831
  store i64 1, ptr %t4832
  %r4833 = load i64, ptr %t4831
  %r4834 = load i64, ptr %t4832
  %r4835 = call i64 @rt_wadd(i64 %r4833, i64 %r4834, i64 7)
  store i64 %r4835, ptr %t4836
  %r4837 = load i64, ptr %t4836
  store i64 8, ptr %t4838
  %r4839 = load i64, ptr %t4838
  %r4840 = call i64 @rt_grown_cap(i64 %r4829,i64 %r4837,i64 %r4839)
  store i64 %r4840, ptr %t4841
  %r4842 = load i64, ptr %t4841
  store i64 %r4842, ptr %t4843
  %r4844 = load i64, ptr %t4843
  store i64 %r4844, ptr %t4845
  %r4846 = call i64 @rt_max_word()
  store i64 %r4846, ptr %t4847
  store i64 8, ptr %t4848
  %r4849 = load i64, ptr %t4847
  %r4850 = load i64, ptr %t4848
  %r4851 = call i64 @rt_wquotient(i64 %r4849, i64 %r4850, i64 7)
  store i64 %r4851, ptr %t4852
  %r4853 = load i64, ptr %t4845
  %r4854 = load i64, ptr %t4852
  %r4855 = icmp sgt i64 %r4853, %r4854
  %r4856 = zext i1 %r4855 to i64
  store i64 %r4856, ptr %t4857
  %r4858 = load i64, ptr %t4857
  %r4859 = icmp ne i64 %r4858, 0
  store i64 zeroinitializer, ptr %t4860
  br i1 %r4859, label %L4861, label %L4863
L4861:
  %r4864 = call i64 @rt_sv_fail()
  store i64 %r4864, ptr %t4865
  store i64 0, ptr %t4860
  br label %L4863
L4863:
  %r4866 = load i64, ptr %t4783
  store i64 %r4866, ptr %t4867
  store i64 16, ptr %t4868
  %r4869 = load i64, ptr %t4867
  %r4870 = load i64, ptr %t4868
  %r4871 = call i64 @rt_wadd(i64 %r4869, i64 %r4870, i64 7)
  store i64 %r4871, ptr %t4872
  %r4873 = load i64, ptr %t4872
  %r4874 = load i64, ptr %t4783
  store i64 %r4874, ptr %t4875
  store i64 16, ptr %t4876
  %r4877 = load i64, ptr %t4875
  %r4878 = load i64, ptr %t4876
  %r4879 = call i64 @rt_wadd(i64 %r4877, i64 %r4878, i64 7)
  store i64 %r4879, ptr %t4880
  %r4881 = load i64, ptr %t4880
  %r4882 = call i64 @rt_peek(i64 %r4881)
  store i64 %r4882, ptr %t4883
  %r4884 = load i64, ptr %t4883
  %r4885 = load i64, ptr %t4843
  store i64 %r4885, ptr %t4886
  store i64 8, ptr %t4887
  %r4888 = load i64, ptr %t4886
  %r4889 = load i64, ptr %t4887
  %r4890 = call i64 @rt_wmul(i64 %r4888, i64 %r4889, i64 7)
  store i64 %r4890, ptr %t4891
  %r4892 = load i64, ptr %t4891
  %r4893 = call i64 @rt_resize(i64 %r4884,i64 %r4892)
  store i64 %r4893, ptr %t4894
  %r4895 = load i64, ptr %t4894
  %r4896 = call i64 @rt_poke(i64 %r4873,i64 %r4895)
  store i64 %r4896, ptr %t4897
  %r4898 = load i64, ptr %t4783
  store i64 %r4898, ptr %t4899
  store i64 8, ptr %t4900
  %r4901 = load i64, ptr %t4899
  %r4902 = load i64, ptr %t4900
  %r4903 = call i64 @rt_wadd(i64 %r4901, i64 %r4902, i64 7)
  store i64 %r4903, ptr %t4904
  %r4905 = load i64, ptr %t4904
  %r4906 = load i64, ptr %t4843
  store i64 %r4906, ptr %t4907
  %r4908 = load i64, ptr %t4907
  %r4909 = call i64 @rt_poke(i64 %r4905,i64 %r4908)
  store i64 %r4909, ptr %t4910
  store i64 0, ptr %t4815
  br label %L4818
L4818:
  %r4911 = load i64, ptr %t4783
  store i64 %r4911, ptr %t4912
  store i64 16, ptr %t4913
  %r4914 = load i64, ptr %t4912
  %r4915 = load i64, ptr %t4913
  %r4916 = call i64 @rt_wadd(i64 %r4914, i64 %r4915, i64 7)
  store i64 %r4916, ptr %t4917
  %r4918 = load i64, ptr %t4917
  %r4919 = call i64 @rt_peek(i64 %r4918)
  store i64 %r4919, ptr %t4920
  %r4921 = load i64, ptr %t4790
  store i64 %r4921, ptr %t4922
  store i64 8, ptr %t4923
  %r4924 = load i64, ptr %t4922
  %r4925 = load i64, ptr %t4923
  %r4926 = call i64 @rt_wmul(i64 %r4924, i64 %r4925, i64 7)
  store i64 %r4926, ptr %t4927
  %r4928 = load i64, ptr %t4920
  %r4929 = load i64, ptr %t4927
  %r4930 = call i64 @rt_wadd(i64 %r4928, i64 %r4929, i64 7)
  store i64 %r4930, ptr %t4931
  %r4932 = load i64, ptr %t4931
  %r4933 = load i64, ptr %t4776
  store i64 %r4933, ptr %t4934
  %r4935 = load i64, ptr %t4934
  %r4936 = call i64 @rt_poke(i64 %r4932,i64 %r4935)
  store i64 %r4936, ptr %t4937
  %r4938 = load i64, ptr %t4783
  store i64 %r4938, ptr %t4939
  %r4940 = load i64, ptr %t4939
  %r4941 = load i64, ptr %t4790
  store i64 %r4941, ptr %t4942
  store i64 1, ptr %t4943
  %r4944 = load i64, ptr %t4942
  %r4945 = load i64, ptr %t4943
  %r4946 = call i64 @rt_wadd(i64 %r4944, i64 %r4945, i64 7)
  store i64 %r4946, ptr %t4947
  %r4948 = load i64, ptr %t4947
  %r4949 = call i64 @rt_poke(i64 %r4940,i64 %r4948)
  store i64 %r4949, ptr %t4950
  store i64 0, ptr %t4951
  %r4952 = load i64, ptr %t4951
  ret i64 %r4952
}
define i64 @rt_oob(i64 %a109) {
entry:
  %t4953 = alloca i64
  %t4955 = alloca i64
  %t4957 = alloca i64
  %t4959 = alloca i64
  %t4962 = alloca i64
  %t4964 = alloca i64
  store i64 %a109, ptr %t4953
  %r4954 = call i64 @rt_m_prefix()
  store i64 %r4954, ptr %t4955
  %r4956 = call i64 @rt_m_oob()
  store i64 %r4956, ptr %t4957
  %r4958 = load i64, ptr %t4953
  store i64 %r4958, ptr %t4959
  %r4960 = load i64, ptr %t4959
  %r4961 = call i64 @rt_err_int(i64 %r4960)
  store i64 %r4961, ptr %t4962
  %r4963 = call i64 @rt_die()
  store i64 %r4963, ptr %t4964
  %r4965 = load i64, ptr %t4964
  ret i64 %r4965
}
define i64 @rt_vec_get(i64 %a110,i64 %a111) {
entry:
  %t4966 = alloca i64
  %t4967 = alloca i64
  %t4969 = alloca i64
  %t4972 = alloca i64
  %t4974 = alloca i64
  %t4976 = alloca i64
  %t4977 = alloca i64
  %t4982 = alloca i64
  %t4984 = alloca i64
  %t4990 = alloca i64
  %t4992 = alloca i64
  %t4995 = alloca i64
  %t5000 = alloca i64
  %t5009 = alloca i64
  %t5012 = alloca i64
  %t5015 = alloca i64
  %t5004 = alloca i64
  %t5017 = alloca i64
  %t5018 = alloca i64
  %t5022 = alloca i64
  %t5025 = alloca i64
  %t5027 = alloca i64
  %t5028 = alloca i64
  %t5032 = alloca i64
  %t5036 = alloca i64
  %t5039 = alloca i64
  store i64 %a110, ptr %t4966
  store i64 %a111, ptr %t4967
  %r4968 = load i64, ptr %t4966
  store i64 %r4968, ptr %t4969
  %r4970 = load i64, ptr %t4969
  %r4971 = call i64 @rt_vec_obj(i64 %r4970)
  store i64 %r4971, ptr %t4972
  %r4973 = load i64, ptr %t4972
  store i64 %r4973, ptr %t4974
  %r4975 = load i64, ptr %t4967
  store i64 %r4975, ptr %t4976
  store i64 0, ptr %t4977
  %r4978 = load i64, ptr %t4976
  %r4979 = load i64, ptr %t4977
  %r4980 = icmp slt i64 %r4978, %r4979
  %r4981 = zext i1 %r4980 to i64
  store i64 %r4981, ptr %t4982
  %r4983 = load i64, ptr %t4982
  store i64 %r4983, ptr %t4984
  %r4985 = load i64, ptr %t4984
  %r4986 = icmp ne i64 %r4985, 0
  br i1 %r4986, label %L4988, label %L4987
L4987:
  %r4989 = load i64, ptr %t4967
  store i64 %r4989, ptr %t4990
  %r4991 = load i64, ptr %t4974
  store i64 %r4991, ptr %t4992
  %r4993 = load i64, ptr %t4992
  %r4994 = call i64 @rt_peek(i64 %r4993)
  store i64 %r4994, ptr %t4995
  %r4996 = load i64, ptr %t4990
  %r4997 = load i64, ptr %t4995
  %r4998 = icmp sge i64 %r4996, %r4997
  %r4999 = zext i1 %r4998 to i64
  store i64 %r4999, ptr %t5000
  %r5001 = load i64, ptr %t5000
  store i64 %r5001, ptr %t4984
  br label %L4988
L4988:
  %r5002 = load i64, ptr %t4984
  %r5003 = icmp ne i64 %r5002, 0
  store i64 zeroinitializer, ptr %t5004
  br i1 %r5003, label %L5005, label %L5007
L5005:
  %r5008 = load i64, ptr %t4974
  store i64 %r5008, ptr %t5009
  %r5010 = load i64, ptr %t5009
  %r5011 = call i64 @rt_peek(i64 %r5010)
  store i64 %r5011, ptr %t5012
  %r5013 = load i64, ptr %t5012
  %r5014 = call i64 @rt_oob(i64 %r5013)
  store i64 %r5014, ptr %t5015
  store i64 0, ptr %t5004
  br label %L5007
L5007:
  %r5016 = load i64, ptr %t4974
  store i64 %r5016, ptr %t5017
  store i64 16, ptr %t5018
  %r5019 = load i64, ptr %t5017
  %r5020 = load i64, ptr %t5018
  %r5021 = call i64 @rt_wadd(i64 %r5019, i64 %r5020, i64 7)
  store i64 %r5021, ptr %t5022
  %r5023 = load i64, ptr %t5022
  %r5024 = call i64 @rt_peek(i64 %r5023)
  store i64 %r5024, ptr %t5025
  %r5026 = load i64, ptr %t4967
  store i64 %r5026, ptr %t5027
  store i64 8, ptr %t5028
  %r5029 = load i64, ptr %t5027
  %r5030 = load i64, ptr %t5028
  %r5031 = call i64 @rt_wmul(i64 %r5029, i64 %r5030, i64 7)
  store i64 %r5031, ptr %t5032
  %r5033 = load i64, ptr %t5025
  %r5034 = load i64, ptr %t5032
  %r5035 = call i64 @rt_wadd(i64 %r5033, i64 %r5034, i64 7)
  store i64 %r5035, ptr %t5036
  %r5037 = load i64, ptr %t5036
  %r5038 = call i64 @rt_peek(i64 %r5037)
  store i64 %r5038, ptr %t5039
  %r5040 = load i64, ptr %t5039
  ret i64 %r5040
}
define i64 @rt_vec_set(i64 %a112,i64 %a113,i64 %a114) {
entry:
  %t5041 = alloca i64
  %t5042 = alloca i64
  %t5043 = alloca i64
  %t5045 = alloca i64
  %t5048 = alloca i64
  %t5050 = alloca i64
  %t5052 = alloca i64
  %t5053 = alloca i64
  %t5058 = alloca i64
  %t5060 = alloca i64
  %t5066 = alloca i64
  %t5068 = alloca i64
  %t5071 = alloca i64
  %t5076 = alloca i64
  %t5085 = alloca i64
  %t5088 = alloca i64
  %t5091 = alloca i64
  %t5080 = alloca i64
  %t5093 = alloca i64
  %t5094 = alloca i64
  %t5098 = alloca i64
  %t5101 = alloca i64
  %t5103 = alloca i64
  %t5104 = alloca i64
  %t5108 = alloca i64
  %t5112 = alloca i64
  %t5115 = alloca i64
  %t5118 = alloca i64
  %t5119 = alloca i64
  store i64 %a112, ptr %t5041
  store i64 %a113, ptr %t5042
  store i64 %a114, ptr %t5043
  %r5044 = load i64, ptr %t5041
  store i64 %r5044, ptr %t5045
  %r5046 = load i64, ptr %t5045
  %r5047 = call i64 @rt_vec_obj(i64 %r5046)
  store i64 %r5047, ptr %t5048
  %r5049 = load i64, ptr %t5048
  store i64 %r5049, ptr %t5050
  %r5051 = load i64, ptr %t5042
  store i64 %r5051, ptr %t5052
  store i64 0, ptr %t5053
  %r5054 = load i64, ptr %t5052
  %r5055 = load i64, ptr %t5053
  %r5056 = icmp slt i64 %r5054, %r5055
  %r5057 = zext i1 %r5056 to i64
  store i64 %r5057, ptr %t5058
  %r5059 = load i64, ptr %t5058
  store i64 %r5059, ptr %t5060
  %r5061 = load i64, ptr %t5060
  %r5062 = icmp ne i64 %r5061, 0
  br i1 %r5062, label %L5064, label %L5063
L5063:
  %r5065 = load i64, ptr %t5042
  store i64 %r5065, ptr %t5066
  %r5067 = load i64, ptr %t5050
  store i64 %r5067, ptr %t5068
  %r5069 = load i64, ptr %t5068
  %r5070 = call i64 @rt_peek(i64 %r5069)
  store i64 %r5070, ptr %t5071
  %r5072 = load i64, ptr %t5066
  %r5073 = load i64, ptr %t5071
  %r5074 = icmp sge i64 %r5072, %r5073
  %r5075 = zext i1 %r5074 to i64
  store i64 %r5075, ptr %t5076
  %r5077 = load i64, ptr %t5076
  store i64 %r5077, ptr %t5060
  br label %L5064
L5064:
  %r5078 = load i64, ptr %t5060
  %r5079 = icmp ne i64 %r5078, 0
  store i64 zeroinitializer, ptr %t5080
  br i1 %r5079, label %L5081, label %L5083
L5081:
  %r5084 = load i64, ptr %t5050
  store i64 %r5084, ptr %t5085
  %r5086 = load i64, ptr %t5085
  %r5087 = call i64 @rt_peek(i64 %r5086)
  store i64 %r5087, ptr %t5088
  %r5089 = load i64, ptr %t5088
  %r5090 = call i64 @rt_oob(i64 %r5089)
  store i64 %r5090, ptr %t5091
  store i64 0, ptr %t5080
  br label %L5083
L5083:
  %r5092 = load i64, ptr %t5050
  store i64 %r5092, ptr %t5093
  store i64 16, ptr %t5094
  %r5095 = load i64, ptr %t5093
  %r5096 = load i64, ptr %t5094
  %r5097 = call i64 @rt_wadd(i64 %r5095, i64 %r5096, i64 7)
  store i64 %r5097, ptr %t5098
  %r5099 = load i64, ptr %t5098
  %r5100 = call i64 @rt_peek(i64 %r5099)
  store i64 %r5100, ptr %t5101
  %r5102 = load i64, ptr %t5042
  store i64 %r5102, ptr %t5103
  store i64 8, ptr %t5104
  %r5105 = load i64, ptr %t5103
  %r5106 = load i64, ptr %t5104
  %r5107 = call i64 @rt_wmul(i64 %r5105, i64 %r5106, i64 7)
  store i64 %r5107, ptr %t5108
  %r5109 = load i64, ptr %t5101
  %r5110 = load i64, ptr %t5108
  %r5111 = call i64 @rt_wadd(i64 %r5109, i64 %r5110, i64 7)
  store i64 %r5111, ptr %t5112
  %r5113 = load i64, ptr %t5112
  %r5114 = load i64, ptr %t5043
  store i64 %r5114, ptr %t5115
  %r5116 = load i64, ptr %t5115
  %r5117 = call i64 @rt_poke(i64 %r5113,i64 %r5116)
  store i64 %r5117, ptr %t5118
  store i64 0, ptr %t5119
  %r5120 = load i64, ptr %t5119
  ret i64 %r5120
}
define i64 @rt_vec_pushk(i64 %a115,i64 %a116,i64 %a117) {
entry:
  %t5121 = alloca i64
  %t5122 = alloca i64
  %t5123 = alloca i64
  %t5125 = alloca i64
  %t5128 = alloca i64
  %t5129 = alloca i64
  %t5133 = alloca i64
  %t5136 = alloca i64
  %t5139 = alloca i64
  %t5141 = alloca i64
  %t5144 = alloca i64
  %t5147 = alloca i64
  store i64 %a115, ptr %t5121
  store i64 %a116, ptr %t5122
  store i64 %a117, ptr %t5123
  %r5124 = load i64, ptr %t5121
  store i64 %r5124, ptr %t5125
  %r5126 = load i64, ptr %t5125
  %r5127 = call i64 @rt_vec_obj(i64 %r5126)
  store i64 %r5127, ptr %t5128
  store i64 24, ptr %t5129
  %r5130 = load i64, ptr %t5128
  %r5131 = load i64, ptr %t5129
  %r5132 = call i64 @rt_wadd(i64 %r5130, i64 %r5131, i64 7)
  store i64 %r5132, ptr %t5133
  %r5134 = load i64, ptr %t5133
  %r5135 = load i64, ptr %t5123
  store i64 %r5135, ptr %t5136
  %r5137 = load i64, ptr %t5136
  %r5138 = call i64 @rt_poke(i64 %r5134,i64 %r5137)
  store i64 %r5138, ptr %t5139
  %r5140 = load i64, ptr %t5121
  store i64 %r5140, ptr %t5141
  %r5142 = load i64, ptr %t5141
  %r5143 = load i64, ptr %t5122
  store i64 %r5143, ptr %t5144
  %r5145 = load i64, ptr %t5144
  %r5146 = call i64 @rt_vec_push(i64 %r5142,i64 %r5145)
  store i64 %r5146, ptr %t5147
  %r5148 = load i64, ptr %t5147
  ret i64 %r5148
}
define i64 @rt_vec_set_own(i64 %a118,i64 %a119,i64 %a120,i64 %a121) {
entry:
  %t5149 = alloca i64
  %t5150 = alloca i64
  %t5151 = alloca i64
  %t5152 = alloca i64
  %t5154 = alloca i64
  %t5157 = alloca i64
  %t5159 = alloca i64
  %t5161 = alloca i64
  %t5162 = alloca i64
  %t5167 = alloca i64
  %t5169 = alloca i64
  %t5175 = alloca i64
  %t5177 = alloca i64
  %t5180 = alloca i64
  %t5185 = alloca i64
  %t5194 = alloca i64
  %t5197 = alloca i64
  %t5200 = alloca i64
  %t5189 = alloca i64
  %t5202 = alloca i64
  %t5203 = alloca i64
  %t5207 = alloca i64
  %t5210 = alloca i64
  %t5213 = alloca i64
  %t5215 = alloca i64
  %t5216 = alloca i64
  %t5220 = alloca i64
  %t5223 = alloca i64
  %t5225 = alloca i64
  %t5226 = alloca i64
  %t5230 = alloca i64
  %t5234 = alloca i64
  %t5236 = alloca i64
  %t5238 = alloca i64
  %t5241 = alloca i64
  %t5243 = alloca i64
  %t5245 = alloca i64
  %t5248 = alloca i64
  %t5251 = alloca i64
  %t5253 = alloca i64
  %t5256 = alloca i64
  %t5259 = alloca i64
  %t5260 = alloca i64
  store i64 %a118, ptr %t5149
  store i64 %a119, ptr %t5150
  store i64 %a120, ptr %t5151
  store i64 %a121, ptr %t5152
  %r5153 = load i64, ptr %t5149
  store i64 %r5153, ptr %t5154
  %r5155 = load i64, ptr %t5154
  %r5156 = call i64 @rt_vec_obj(i64 %r5155)
  store i64 %r5156, ptr %t5157
  %r5158 = load i64, ptr %t5157
  store i64 %r5158, ptr %t5159
  %r5160 = load i64, ptr %t5150
  store i64 %r5160, ptr %t5161
  store i64 0, ptr %t5162
  %r5163 = load i64, ptr %t5161
  %r5164 = load i64, ptr %t5162
  %r5165 = icmp slt i64 %r5163, %r5164
  %r5166 = zext i1 %r5165 to i64
  store i64 %r5166, ptr %t5167
  %r5168 = load i64, ptr %t5167
  store i64 %r5168, ptr %t5169
  %r5170 = load i64, ptr %t5169
  %r5171 = icmp ne i64 %r5170, 0
  br i1 %r5171, label %L5173, label %L5172
L5172:
  %r5174 = load i64, ptr %t5150
  store i64 %r5174, ptr %t5175
  %r5176 = load i64, ptr %t5159
  store i64 %r5176, ptr %t5177
  %r5178 = load i64, ptr %t5177
  %r5179 = call i64 @rt_peek(i64 %r5178)
  store i64 %r5179, ptr %t5180
  %r5181 = load i64, ptr %t5175
  %r5182 = load i64, ptr %t5180
  %r5183 = icmp sge i64 %r5181, %r5182
  %r5184 = zext i1 %r5183 to i64
  store i64 %r5184, ptr %t5185
  %r5186 = load i64, ptr %t5185
  store i64 %r5186, ptr %t5169
  br label %L5173
L5173:
  %r5187 = load i64, ptr %t5169
  %r5188 = icmp ne i64 %r5187, 0
  store i64 zeroinitializer, ptr %t5189
  br i1 %r5188, label %L5190, label %L5192
L5190:
  %r5193 = load i64, ptr %t5159
  store i64 %r5193, ptr %t5194
  %r5195 = load i64, ptr %t5194
  %r5196 = call i64 @rt_peek(i64 %r5195)
  store i64 %r5196, ptr %t5197
  %r5198 = load i64, ptr %t5197
  %r5199 = call i64 @rt_oob(i64 %r5198)
  store i64 %r5199, ptr %t5200
  store i64 0, ptr %t5189
  br label %L5192
L5192:
  %r5201 = load i64, ptr %t5159
  store i64 %r5201, ptr %t5202
  store i64 24, ptr %t5203
  %r5204 = load i64, ptr %t5202
  %r5205 = load i64, ptr %t5203
  %r5206 = call i64 @rt_wadd(i64 %r5204, i64 %r5205, i64 7)
  store i64 %r5206, ptr %t5207
  %r5208 = load i64, ptr %t5207
  %r5209 = load i64, ptr %t5152
  store i64 %r5209, ptr %t5210
  %r5211 = load i64, ptr %t5210
  %r5212 = call i64 @rt_poke(i64 %r5208,i64 %r5211)
  store i64 %r5212, ptr %t5213
  %r5214 = load i64, ptr %t5159
  store i64 %r5214, ptr %t5215
  store i64 16, ptr %t5216
  %r5217 = load i64, ptr %t5215
  %r5218 = load i64, ptr %t5216
  %r5219 = call i64 @rt_wadd(i64 %r5217, i64 %r5218, i64 7)
  store i64 %r5219, ptr %t5220
  %r5221 = load i64, ptr %t5220
  %r5222 = call i64 @rt_peek(i64 %r5221)
  store i64 %r5222, ptr %t5223
  %r5224 = load i64, ptr %t5150
  store i64 %r5224, ptr %t5225
  store i64 8, ptr %t5226
  %r5227 = load i64, ptr %t5225
  %r5228 = load i64, ptr %t5226
  %r5229 = call i64 @rt_wmul(i64 %r5227, i64 %r5228, i64 7)
  store i64 %r5229, ptr %t5230
  %r5231 = load i64, ptr %t5223
  %r5232 = load i64, ptr %t5230
  %r5233 = call i64 @rt_wadd(i64 %r5231, i64 %r5232, i64 7)
  store i64 %r5233, ptr %t5234
  %r5235 = load i64, ptr %t5234
  store i64 %r5235, ptr %t5236
  %r5237 = load i64, ptr %t5236
  store i64 %r5237, ptr %t5238
  %r5239 = load i64, ptr %t5238
  %r5240 = call i64 @rt_peek(i64 %r5239)
  store i64 %r5240, ptr %t5241
  %r5242 = load i64, ptr %t5241
  store i64 %r5242, ptr %t5243
  %r5244 = load i64, ptr %t5236
  store i64 %r5244, ptr %t5245
  %r5246 = load i64, ptr %t5245
  %r5247 = load i64, ptr %t5151
  store i64 %r5247, ptr %t5248
  %r5249 = load i64, ptr %t5248
  %r5250 = call i64 @rt_poke(i64 %r5246,i64 %r5249)
  store i64 %r5250, ptr %t5251
  %r5252 = load i64, ptr %t5152
  store i64 %r5252, ptr %t5253
  %r5254 = load i64, ptr %t5253
  %r5255 = load i64, ptr %t5243
  store i64 %r5255, ptr %t5256
  %r5257 = load i64, ptr %t5256
  %r5258 = call i64 @rt_vec_drop_elem(i64 %r5254,i64 %r5257)
  store i64 %r5258, ptr %t5259
  store i64 0, ptr %t5260
  %r5261 = load i64, ptr %t5260
  ret i64 %r5261
}
define i64 @rt_vec_repeat(i64 %a122,i64 %a123,i64 %a124,i64 %a125) {
entry:
  %t5262 = alloca i64
  %t5263 = alloca i64
  %t5264 = alloca i64
  %t5265 = alloca i64
  %t5267 = alloca i64
  %t5268 = alloca i64
  %t5273 = alloca i64
  %t5281 = alloca i64
  %t5284 = alloca i64
  %t5287 = alloca i64
  %t5288 = alloca i64
  %t5276 = alloca i64
  %t5292 = alloca i64
  %t5295 = alloca i64
  %t5298 = alloca i64
  %t5301 = alloca i64
  %t5302 = alloca i64
  %t5304 = alloca i64
  %t5309 = alloca i64
  %t5311 = alloca i64
  %t5316 = alloca i64
  %t5320 = alloca i64
  %t5323 = alloca i64
  %t5326 = alloca i64
  %t5329 = alloca i64
  %t5332 = alloca i64
  %t5333 = alloca i64
  %t5337 = alloca i64
  %t5339 = alloca i64
  store i64 %a122, ptr %t5262
  store i64 %a123, ptr %t5263
  store i64 %a124, ptr %t5264
  store i64 %a125, ptr %t5265
  %r5266 = load i64, ptr %t5265
  store i64 %r5266, ptr %t5267
  store i64 0, ptr %t5268
  %r5269 = load i64, ptr %t5267
  %r5270 = load i64, ptr %t5268
  %r5271 = icmp sle i64 %r5269, %r5270
  %r5272 = zext i1 %r5271 to i64
  store i64 %r5272, ptr %t5273
  %r5274 = load i64, ptr %t5273
  %r5275 = icmp ne i64 %r5274, 0
  store i64 zeroinitializer, ptr %t5276
  br i1 %r5275, label %L5277, label %L5279
L5277:
  %r5280 = load i64, ptr %t5264
  store i64 %r5280, ptr %t5281
  %r5282 = load i64, ptr %t5281
  %r5283 = load i64, ptr %t5263
  store i64 %r5283, ptr %t5284
  %r5285 = load i64, ptr %t5284
  %r5286 = call i64 @rt_vec_drop_elem(i64 %r5282,i64 %r5285)
  store i64 %r5286, ptr %t5287
  store i64 0, ptr %t5288
  %r5289 = load i64, ptr %t5288
  ret i64 %r5289
L5290:
  store i64 0, ptr %t5276
  br label %L5279
L5279:
  %r5291 = load i64, ptr %t5262
  store i64 %r5291, ptr %t5292
  %r5293 = load i64, ptr %t5292
  %r5294 = load i64, ptr %t5263
  store i64 %r5294, ptr %t5295
  %r5296 = load i64, ptr %t5295
  %r5297 = load i64, ptr %t5264
  store i64 %r5297, ptr %t5298
  %r5299 = load i64, ptr %t5298
  %r5300 = call i64 @rt_vec_pushk(i64 %r5293,i64 %r5296,i64 %r5299)
  store i64 %r5300, ptr %t5301
  store i64 1, ptr %t5302
  %r5303 = load i64, ptr %t5302
  store i64 %r5303, ptr %t5304
  br label %L5305
L5305:
  %r5308 = load i64, ptr %t5304
  store i64 %r5308, ptr %t5309
  %r5310 = load i64, ptr %t5265
  store i64 %r5310, ptr %t5311
  %r5312 = load i64, ptr %t5309
  %r5313 = load i64, ptr %t5311
  %r5314 = icmp slt i64 %r5312, %r5313
  %r5315 = zext i1 %r5314 to i64
  store i64 %r5315, ptr %t5316
  %r5317 = load i64, ptr %t5316
  %r5318 = icmp ne i64 %r5317, 0
  br i1 %r5318, label %L5306, label %L5307
L5306:
  %r5319 = load i64, ptr %t5262
  store i64 %r5319, ptr %t5320
  %r5321 = load i64, ptr %t5320
  %r5322 = load i64, ptr %t5264
  store i64 %r5322, ptr %t5323
  %r5324 = load i64, ptr %t5323
  %r5325 = load i64, ptr %t5263
  store i64 %r5325, ptr %t5326
  %r5327 = load i64, ptr %t5326
  %r5328 = call i64 @rt_vec_copy_elem(i64 %r5324,i64 %r5327)
  store i64 %r5328, ptr %t5329
  %r5330 = load i64, ptr %t5329
  %r5331 = call i64 @rt_vec_push(i64 %r5321,i64 %r5330)
  store i64 %r5331, ptr %t5332
  store i64 1, ptr %t5333
  %r5334 = load i64, ptr %t5304
  %r5335 = load i64, ptr %t5333
  %r5336 = call i64 @rt_wadd(i64 %r5334, i64 %r5335, i64 7)
  store i64 %r5336, ptr %t5337
  %r5338 = load i64, ptr %t5337
  store i64 %r5338, ptr %t5304
  br label %L5305
L5307:
  store i64 0, ptr %t5339
  %r5340 = load i64, ptr %t5339
  ret i64 %r5340
}
define i64 @rt_vec_equal(i64 %a126,i64 %a127) {
entry:
  %t5341 = alloca i64
  %t5342 = alloca i64
  %t5344 = alloca i64
  %t5347 = alloca i64
  %t5349 = alloca i64
  %t5351 = alloca i64
  %t5354 = alloca i64
  %t5356 = alloca i64
  %t5358 = alloca i64
  %t5361 = alloca i64
  %t5363 = alloca i64
  %t5365 = alloca i64
  %t5367 = alloca i64
  %t5370 = alloca i64
  %t5375 = alloca i64
  %t5382 = alloca i64
  %t5378 = alloca i64
  %t5386 = alloca i64
  %t5387 = alloca i64
  %t5391 = alloca i64
  %t5394 = alloca i64
  %t5396 = alloca i64
  %t5397 = alloca i64
  %t5399 = alloca i64
  %t5404 = alloca i64
  %t5406 = alloca i64
  %t5411 = alloca i64
  %t5415 = alloca i64
  %t5418 = alloca i64
  %t5419 = alloca i64
  %t5423 = alloca i64
  %t5426 = alloca i64
  %t5428 = alloca i64
  %t5429 = alloca i64
  %t5433 = alloca i64
  %t5437 = alloca i64
  %t5440 = alloca i64
  %t5442 = alloca i64
  %t5444 = alloca i64
  %t5447 = alloca i64
  %t5448 = alloca i64
  %t5452 = alloca i64
  %t5455 = alloca i64
  %t5457 = alloca i64
  %t5458 = alloca i64
  %t5462 = alloca i64
  %t5466 = alloca i64
  %t5469 = alloca i64
  %t5471 = alloca i64
  %t5473 = alloca i64
  %t5474 = alloca i64
  %t5479 = alloca i64
  %t5487 = alloca i64
  %t5490 = alloca i64
  %t5493 = alloca i64
  %t5494 = alloca i64
  %t5499 = alloca i64
  %t5506 = alloca i64
  %t5502 = alloca i64
  %t5511 = alloca i64
  %t5513 = alloca i64
  %t5518 = alloca i64
  %t5525 = alloca i64
  %t5521 = alloca i64
  %t5482 = alloca i64
  %t5529 = alloca i64
  %t5533 = alloca i64
  %t5535 = alloca i64
  store i64 %a126, ptr %t5341
  store i64 %a127, ptr %t5342
  %r5343 = load i64, ptr %t5341
  store i64 %r5343, ptr %t5344
  %r5345 = load i64, ptr %t5344
  %r5346 = call i64 @rt_vec_obj(i64 %r5345)
  store i64 %r5346, ptr %t5347
  %r5348 = load i64, ptr %t5347
  store i64 %r5348, ptr %t5349
  %r5350 = load i64, ptr %t5342
  store i64 %r5350, ptr %t5351
  %r5352 = load i64, ptr %t5351
  %r5353 = call i64 @rt_vec_obj(i64 %r5352)
  store i64 %r5353, ptr %t5354
  %r5355 = load i64, ptr %t5354
  store i64 %r5355, ptr %t5356
  %r5357 = load i64, ptr %t5349
  store i64 %r5357, ptr %t5358
  %r5359 = load i64, ptr %t5358
  %r5360 = call i64 @rt_peek(i64 %r5359)
  store i64 %r5360, ptr %t5361
  %r5362 = load i64, ptr %t5361
  store i64 %r5362, ptr %t5363
  %r5364 = load i64, ptr %t5363
  store i64 %r5364, ptr %t5365
  %r5366 = load i64, ptr %t5356
  store i64 %r5366, ptr %t5367
  %r5368 = load i64, ptr %t5367
  %r5369 = call i64 @rt_peek(i64 %r5368)
  store i64 %r5369, ptr %t5370
  %r5371 = load i64, ptr %t5365
  %r5372 = load i64, ptr %t5370
  %r5373 = icmp ne i64 %r5371, %r5372
  %r5374 = zext i1 %r5373 to i64
  store i64 %r5374, ptr %t5375
  %r5376 = load i64, ptr %t5375
  %r5377 = icmp ne i64 %r5376, 0
  store i64 zeroinitializer, ptr %t5378
  br i1 %r5377, label %L5379, label %L5381
L5379:
  store i64 0, ptr %t5382
  %r5383 = load i64, ptr %t5382
  ret i64 %r5383
L5384:
  store i64 0, ptr %t5378
  br label %L5381
L5381:
  %r5385 = load i64, ptr %t5349
  store i64 %r5385, ptr %t5386
  store i64 24, ptr %t5387
  %r5388 = load i64, ptr %t5386
  %r5389 = load i64, ptr %t5387
  %r5390 = call i64 @rt_wadd(i64 %r5388, i64 %r5389, i64 7)
  store i64 %r5390, ptr %t5391
  %r5392 = load i64, ptr %t5391
  %r5393 = call i64 @rt_peek(i64 %r5392)
  store i64 %r5393, ptr %t5394
  %r5395 = load i64, ptr %t5394
  store i64 %r5395, ptr %t5396
  store i64 0, ptr %t5397
  %r5398 = load i64, ptr %t5397
  store i64 %r5398, ptr %t5399
  br label %L5400
L5400:
  %r5403 = load i64, ptr %t5399
  store i64 %r5403, ptr %t5404
  %r5405 = load i64, ptr %t5363
  store i64 %r5405, ptr %t5406
  %r5407 = load i64, ptr %t5404
  %r5408 = load i64, ptr %t5406
  %r5409 = icmp slt i64 %r5407, %r5408
  %r5410 = zext i1 %r5409 to i64
  store i64 %r5410, ptr %t5411
  %r5412 = load i64, ptr %t5411
  %r5413 = icmp ne i64 %r5412, 0
  br i1 %r5413, label %L5401, label %L5402
L5401:
  %r5414 = load i64, ptr %t5341
  store i64 %r5414, ptr %t5415
  %r5416 = load i64, ptr %t5415
  %r5417 = call i64 @rt_v_slot(i64 %r5416)
  store i64 %r5417, ptr %t5418
  store i64 16, ptr %t5419
  %r5420 = load i64, ptr %t5418
  %r5421 = load i64, ptr %t5419
  %r5422 = call i64 @rt_wadd(i64 %r5420, i64 %r5421, i64 7)
  store i64 %r5422, ptr %t5423
  %r5424 = load i64, ptr %t5423
  %r5425 = call i64 @rt_peek(i64 %r5424)
  store i64 %r5425, ptr %t5426
  %r5427 = load i64, ptr %t5399
  store i64 %r5427, ptr %t5428
  store i64 8, ptr %t5429
  %r5430 = load i64, ptr %t5428
  %r5431 = load i64, ptr %t5429
  %r5432 = call i64 @rt_wmul(i64 %r5430, i64 %r5431, i64 7)
  store i64 %r5432, ptr %t5433
  %r5434 = load i64, ptr %t5426
  %r5435 = load i64, ptr %t5433
  %r5436 = call i64 @rt_wadd(i64 %r5434, i64 %r5435, i64 7)
  store i64 %r5436, ptr %t5437
  %r5438 = load i64, ptr %t5437
  %r5439 = call i64 @rt_peek(i64 %r5438)
  store i64 %r5439, ptr %t5440
  %r5441 = load i64, ptr %t5440
  store i64 %r5441, ptr %t5442
  %r5443 = load i64, ptr %t5342
  store i64 %r5443, ptr %t5444
  %r5445 = load i64, ptr %t5444
  %r5446 = call i64 @rt_v_slot(i64 %r5445)
  store i64 %r5446, ptr %t5447
  store i64 16, ptr %t5448
  %r5449 = load i64, ptr %t5447
  %r5450 = load i64, ptr %t5448
  %r5451 = call i64 @rt_wadd(i64 %r5449, i64 %r5450, i64 7)
  store i64 %r5451, ptr %t5452
  %r5453 = load i64, ptr %t5452
  %r5454 = call i64 @rt_peek(i64 %r5453)
  store i64 %r5454, ptr %t5455
  %r5456 = load i64, ptr %t5399
  store i64 %r5456, ptr %t5457
  store i64 8, ptr %t5458
  %r5459 = load i64, ptr %t5457
  %r5460 = load i64, ptr %t5458
  %r5461 = call i64 @rt_wmul(i64 %r5459, i64 %r5460, i64 7)
  store i64 %r5461, ptr %t5462
  %r5463 = load i64, ptr %t5455
  %r5464 = load i64, ptr %t5462
  %r5465 = call i64 @rt_wadd(i64 %r5463, i64 %r5464, i64 7)
  store i64 %r5465, ptr %t5466
  %r5467 = load i64, ptr %t5466
  %r5468 = call i64 @rt_peek(i64 %r5467)
  store i64 %r5468, ptr %t5469
  %r5470 = load i64, ptr %t5469
  store i64 %r5470, ptr %t5471
  %r5472 = load i64, ptr %t5396
  store i64 %r5472, ptr %t5473
  store i64 1000000, ptr %t5474
  %r5475 = load i64, ptr %t5473
  %r5476 = load i64, ptr %t5474
  %r5477 = icmp sge i64 %r5475, %r5476
  %r5478 = zext i1 %r5477 to i64
  store i64 %r5478, ptr %t5479
  %r5480 = load i64, ptr %t5479
  %r5481 = icmp ne i64 %r5480, 0
  store i64 zeroinitializer, ptr %t5482
  br i1 %r5481, label %L5483, label %L5484
L5483:
  %r5486 = load i64, ptr %t5442
  store i64 %r5486, ptr %t5487
  %r5488 = load i64, ptr %t5487
  %r5489 = load i64, ptr %t5471
  store i64 %r5489, ptr %t5490
  %r5491 = load i64, ptr %t5490
  %r5492 = call i64 @rt_vec_equal(i64 %r5488,i64 %r5491)
  store i64 %r5492, ptr %t5493
  store i64 0, ptr %t5494
  %r5495 = load i64, ptr %t5493
  %r5496 = load i64, ptr %t5494
  %r5497 = icmp eq i64 %r5495, %r5496
  %r5498 = zext i1 %r5497 to i64
  store i64 %r5498, ptr %t5499
  %r5500 = load i64, ptr %t5499
  %r5501 = icmp ne i64 %r5500, 0
  store i64 zeroinitializer, ptr %t5502
  br i1 %r5501, label %L5503, label %L5505
L5503:
  store i64 0, ptr %t5506
  %r5507 = load i64, ptr %t5506
  ret i64 %r5507
L5508:
  store i64 0, ptr %t5502
  br label %L5505
L5505:
  %r5509 = load i64, ptr %t5502
  store i64 %r5509, ptr %t5482
  br label %L5485
L5484:
  %r5510 = load i64, ptr %t5442
  store i64 %r5510, ptr %t5511
  %r5512 = load i64, ptr %t5471
  store i64 %r5512, ptr %t5513
  %r5514 = load i64, ptr %t5511
  %r5515 = load i64, ptr %t5513
  %r5516 = icmp ne i64 %r5514, %r5515
  %r5517 = zext i1 %r5516 to i64
  store i64 %r5517, ptr %t5518
  %r5519 = load i64, ptr %t5518
  %r5520 = icmp ne i64 %r5519, 0
  store i64 zeroinitializer, ptr %t5521
  br i1 %r5520, label %L5522, label %L5524
L5522:
  store i64 0, ptr %t5525
  %r5526 = load i64, ptr %t5525
  ret i64 %r5526
L5527:
  store i64 0, ptr %t5521
  br label %L5524
L5524:
  %r5528 = load i64, ptr %t5521
  store i64 %r5528, ptr %t5482
  br label %L5485
L5485:
  store i64 1, ptr %t5529
  %r5530 = load i64, ptr %t5399
  %r5531 = load i64, ptr %t5529
  %r5532 = call i64 @rt_wadd(i64 %r5530, i64 %r5531, i64 7)
  store i64 %r5532, ptr %t5533
  %r5534 = load i64, ptr %t5533
  store i64 %r5534, ptr %t5399
  br label %L5400
L5402:
  store i64 1, ptr %t5535
  %r5536 = load i64, ptr %t5535
  ret i64 %r5536
}
define i64 @rt_vec_pop(i64 %a128) {
entry:
  %t5537 = alloca i64
  %t5539 = alloca i64
  %t5542 = alloca i64
  %t5544 = alloca i64
  %t5546 = alloca i64
  %t5549 = alloca i64
  %t5551 = alloca i64
  %t5553 = alloca i64
  %t5554 = alloca i64
  %t5559 = alloca i64
  %t5567 = alloca i64
  %t5569 = alloca i64
  %t5571 = alloca i64
  %t5562 = alloca i64
  %t5573 = alloca i64
  %t5576 = alloca i64
  %t5577 = alloca i64
  %t5581 = alloca i64
  %t5584 = alloca i64
  %t5586 = alloca i64
  %t5587 = alloca i64
  %t5591 = alloca i64
  %t5594 = alloca i64
  %t5596 = alloca i64
  %t5597 = alloca i64
  %t5601 = alloca i64
  %t5602 = alloca i64
  %t5606 = alloca i64
  %t5610 = alloca i64
  %t5613 = alloca i64
  store i64 %a128, ptr %t5537
  %r5538 = load i64, ptr %t5537
  store i64 %r5538, ptr %t5539
  %r5540 = load i64, ptr %t5539
  %r5541 = call i64 @rt_vec_obj(i64 %r5540)
  store i64 %r5541, ptr %t5542
  %r5543 = load i64, ptr %t5542
  store i64 %r5543, ptr %t5544
  %r5545 = load i64, ptr %t5544
  store i64 %r5545, ptr %t5546
  %r5547 = load i64, ptr %t5546
  %r5548 = call i64 @rt_peek(i64 %r5547)
  store i64 %r5548, ptr %t5549
  %r5550 = load i64, ptr %t5549
  store i64 %r5550, ptr %t5551
  %r5552 = load i64, ptr %t5551
  store i64 %r5552, ptr %t5553
  store i64 0, ptr %t5554
  %r5555 = load i64, ptr %t5553
  %r5556 = load i64, ptr %t5554
  %r5557 = icmp sle i64 %r5555, %r5556
  %r5558 = zext i1 %r5557 to i64
  store i64 %r5558, ptr %t5559
  %r5560 = load i64, ptr %t5559
  %r5561 = icmp ne i64 %r5560, 0
  store i64 zeroinitializer, ptr %t5562
  br i1 %r5561, label %L5563, label %L5565
L5563:
  %r5566 = call i64 @rt_m_prefix()
  store i64 %r5566, ptr %t5567
  %r5568 = call i64 @rt_m_pop()
  store i64 %r5568, ptr %t5569
  %r5570 = call i64 @rt_die()
  store i64 %r5570, ptr %t5571
  store i64 0, ptr %t5562
  br label %L5565
L5565:
  %r5572 = load i64, ptr %t5544
  store i64 %r5572, ptr %t5573
  %r5574 = load i64, ptr %t5573
  %r5575 = load i64, ptr %t5551
  store i64 %r5575, ptr %t5576
  store i64 1, ptr %t5577
  %r5578 = load i64, ptr %t5576
  %r5579 = load i64, ptr %t5577
  %r5580 = call i64 @rt_wsub(i64 %r5578, i64 %r5579, i64 7)
  store i64 %r5580, ptr %t5581
  %r5582 = load i64, ptr %t5581
  %r5583 = call i64 @rt_poke(i64 %r5574,i64 %r5582)
  store i64 %r5583, ptr %t5584
  %r5585 = load i64, ptr %t5544
  store i64 %r5585, ptr %t5586
  store i64 16, ptr %t5587
  %r5588 = load i64, ptr %t5586
  %r5589 = load i64, ptr %t5587
  %r5590 = call i64 @rt_wadd(i64 %r5588, i64 %r5589, i64 7)
  store i64 %r5590, ptr %t5591
  %r5592 = load i64, ptr %t5591
  %r5593 = call i64 @rt_peek(i64 %r5592)
  store i64 %r5593, ptr %t5594
  %r5595 = load i64, ptr %t5551
  store i64 %r5595, ptr %t5596
  store i64 1, ptr %t5597
  %r5598 = load i64, ptr %t5596
  %r5599 = load i64, ptr %t5597
  %r5600 = call i64 @rt_wsub(i64 %r5598, i64 %r5599, i64 7)
  store i64 %r5600, ptr %t5601
  store i64 8, ptr %t5602
  %r5603 = load i64, ptr %t5601
  %r5604 = load i64, ptr %t5602
  %r5605 = call i64 @rt_wmul(i64 %r5603, i64 %r5604, i64 7)
  store i64 %r5605, ptr %t5606
  %r5607 = load i64, ptr %t5594
  %r5608 = load i64, ptr %t5606
  %r5609 = call i64 @rt_wadd(i64 %r5607, i64 %r5608, i64 7)
  store i64 %r5609, ptr %t5610
  %r5611 = load i64, ptr %t5610
  %r5612 = call i64 @rt_peek(i64 %r5611)
  store i64 %r5612, ptr %t5613
  %r5614 = load i64, ptr %t5613
  ret i64 %r5614
}
define i64 @rt_continuation(i64 %a129) {
entry:
  %t5615 = alloca i64
  %t5617 = alloca i64
  %t5618 = alloca i64
  %t5623 = alloca i64
  %t5625 = alloca i64
  %t5631 = alloca i64
  %t5632 = alloca i64
  %t5637 = alloca i64
  store i64 %a129, ptr %t5615
  %r5616 = load i64, ptr %t5615
  store i64 %r5616, ptr %t5617
  store i64 128, ptr %t5618
  %r5619 = load i64, ptr %t5617
  %r5620 = load i64, ptr %t5618
  %r5621 = icmp sge i64 %r5619, %r5620
  %r5622 = zext i1 %r5621 to i64
  store i64 %r5622, ptr %t5623
  %r5624 = load i64, ptr %t5623
  store i64 %r5624, ptr %t5625
  %r5626 = load i64, ptr %t5625
  %r5627 = icmp ne i64 %r5626, 0
  br i1 %r5627, label %L5628, label %L5629
L5628:
  %r5630 = load i64, ptr %t5615
  store i64 %r5630, ptr %t5631
  store i64 192, ptr %t5632
  %r5633 = load i64, ptr %t5631
  %r5634 = load i64, ptr %t5632
  %r5635 = icmp slt i64 %r5633, %r5634
  %r5636 = zext i1 %r5635 to i64
  store i64 %r5636, ptr %t5637
  %r5638 = load i64, ptr %t5637
  store i64 %r5638, ptr %t5625
  br label %L5629
L5629:
  %r5639 = load i64, ptr %t5625
  ret i64 %r5639
}
define i64 @rt_str_slice(i64 %a130,i64 %a131,i64 %a132) {
entry:
  %t5640 = alloca i64
  %t5641 = alloca i64
  %t5642 = alloca i64
  %t5644 = alloca i64
  %t5647 = alloca i64
  %t5650 = alloca i64
  %t5652 = alloca i64
  %t5654 = alloca i64
  %t5655 = alloca i64
  %t5660 = alloca i64
  %t5662 = alloca i64
  %t5668 = alloca i64
  %t5670 = alloca i64
  %t5675 = alloca i64
  %t5678 = alloca i64
  %t5684 = alloca i64
  %t5686 = alloca i64
  %t5691 = alloca i64
  %t5700 = alloca i64
  %t5702 = alloca i64
  %t5704 = alloca i64
  %t5695 = alloca i64
  %t5706 = alloca i64
  %t5709 = alloca i64
  %t5710 = alloca i64
  %t5714 = alloca i64
  %t5717 = alloca i64
  %t5719 = alloca i64
  %t5720 = alloca i64
  %t5722 = alloca i64
  %t5724 = alloca i64
  %t5726 = alloca i64
  %t5731 = alloca i64
  %t5739 = alloca i64
  %t5741 = alloca i64
  %t5745 = alloca i64
  %t5748 = alloca i64
  %t5751 = alloca i64
  %t5758 = alloca i64
  %t5754 = alloca i64
  %t5734 = alloca i64
  %t5762 = alloca i64
  %t5764 = alloca i64
  %t5769 = alloca i64
  %t5777 = alloca i64
  %t5779 = alloca i64
  %t5783 = alloca i64
  %t5786 = alloca i64
  %t5789 = alloca i64
  %t5796 = alloca i64
  %t5792 = alloca i64
  %t5772 = alloca i64
  %t5800 = alloca i64
  %t5808 = alloca i64
  %t5810 = alloca i64
  %t5812 = alloca i64
  %t5803 = alloca i64
  %t5814 = alloca i64
  %t5816 = alloca i64
  %t5818 = alloca i64
  %t5820 = alloca i64
  %t5825 = alloca i64
  %t5833 = alloca i64
  %t5836 = alloca i64
  %t5838 = alloca i64
  %t5840 = alloca i64
  %t5843 = alloca i64
  %t5845 = alloca i64
  %t5849 = alloca i64
  %t5852 = alloca i64
  %t5854 = alloca i64
  %t5855 = alloca i64
  %t5859 = alloca i64
  %t5862 = alloca i64
  %t5865 = alloca i64
  %t5868 = alloca i64
  %t5869 = alloca i64
  %t5873 = alloca i64
  %t5876 = alloca i64
  %t5878 = alloca i64
  %t5882 = alloca i64
  %t5885 = alloca i64
  %t5887 = alloca i64
  %t5891 = alloca i64
  %t5897 = alloca i64
  %t5899 = alloca i64
  %t5902 = alloca i64
  %t5904 = alloca i64
  %t5908 = alloca i64
  %t5911 = alloca i64
  %t5828 = alloca i64
  %t5913 = alloca i64
  store i64 %a130, ptr %t5640
  store i64 %a131, ptr %t5641
  store i64 %a132, ptr %t5642
  %r5643 = load i64, ptr %t5640
  store i64 %r5643, ptr %t5644
  %r5645 = load i64, ptr %t5644
  %r5646 = call i64 @rt_sv_obj(i64 %r5645)
  store i64 %r5646, ptr %t5647
  %r5648 = load i64, ptr %t5647
  %r5649 = call i64 @rt_peek(i64 %r5648)
  store i64 %r5649, ptr %t5650
  %r5651 = load i64, ptr %t5650
  store i64 %r5651, ptr %t5652
  %r5653 = load i64, ptr %t5641
  store i64 %r5653, ptr %t5654
  store i64 0, ptr %t5655
  %r5656 = load i64, ptr %t5654
  %r5657 = load i64, ptr %t5655
  %r5658 = icmp slt i64 %r5656, %r5657
  %r5659 = zext i1 %r5658 to i64
  store i64 %r5659, ptr %t5660
  %r5661 = load i64, ptr %t5660
  store i64 %r5661, ptr %t5662
  %r5663 = load i64, ptr %t5662
  %r5664 = icmp ne i64 %r5663, 0
  br i1 %r5664, label %L5666, label %L5665
L5665:
  %r5667 = load i64, ptr %t5642
  store i64 %r5667, ptr %t5668
  %r5669 = load i64, ptr %t5641
  store i64 %r5669, ptr %t5670
  %r5671 = load i64, ptr %t5668
  %r5672 = load i64, ptr %t5670
  %r5673 = icmp slt i64 %r5671, %r5672
  %r5674 = zext i1 %r5673 to i64
  store i64 %r5674, ptr %t5675
  %r5676 = load i64, ptr %t5675
  store i64 %r5676, ptr %t5662
  br label %L5666
L5666:
  %r5677 = load i64, ptr %t5662
  store i64 %r5677, ptr %t5678
  %r5679 = load i64, ptr %t5678
  %r5680 = icmp ne i64 %r5679, 0
  br i1 %r5680, label %L5682, label %L5681
L5681:
  %r5683 = load i64, ptr %t5642
  store i64 %r5683, ptr %t5684
  %r5685 = load i64, ptr %t5652
  store i64 %r5685, ptr %t5686
  %r5687 = load i64, ptr %t5684
  %r5688 = load i64, ptr %t5686
  %r5689 = icmp sgt i64 %r5687, %r5688
  %r5690 = zext i1 %r5689 to i64
  store i64 %r5690, ptr %t5691
  %r5692 = load i64, ptr %t5691
  store i64 %r5692, ptr %t5678
  br label %L5682
L5682:
  %r5693 = load i64, ptr %t5678
  %r5694 = icmp ne i64 %r5693, 0
  store i64 zeroinitializer, ptr %t5695
  br i1 %r5694, label %L5696, label %L5698
L5696:
  %r5699 = call i64 @rt_m_prefix()
  store i64 %r5699, ptr %t5700
  %r5701 = call i64 @rt_m_slice()
  store i64 %r5701, ptr %t5702
  %r5703 = call i64 @rt_die()
  store i64 %r5703, ptr %t5704
  store i64 0, ptr %t5695
  br label %L5698
L5698:
  %r5705 = load i64, ptr %t5640
  store i64 %r5705, ptr %t5706
  %r5707 = load i64, ptr %t5706
  %r5708 = call i64 @rt_sv_obj(i64 %r5707)
  store i64 %r5708, ptr %t5709
  store i64 16, ptr %t5710
  %r5711 = load i64, ptr %t5709
  %r5712 = load i64, ptr %t5710
  %r5713 = call i64 @rt_wadd(i64 %r5711, i64 %r5712, i64 7)
  store i64 %r5713, ptr %t5714
  %r5715 = load i64, ptr %t5714
  %r5716 = call i64 @rt_peek(i64 %r5715)
  store i64 %r5716, ptr %t5717
  %r5718 = load i64, ptr %t5717
  store i64 %r5718, ptr %t5719
  store i64 0, ptr %t5720
  %r5721 = load i64, ptr %t5720
  store i64 %r5721, ptr %t5722
  %r5723 = load i64, ptr %t5641
  store i64 %r5723, ptr %t5724
  %r5725 = load i64, ptr %t5652
  store i64 %r5725, ptr %t5726
  %r5727 = load i64, ptr %t5724
  %r5728 = load i64, ptr %t5726
  %r5729 = icmp slt i64 %r5727, %r5728
  %r5730 = zext i1 %r5729 to i64
  store i64 %r5730, ptr %t5731
  %r5732 = load i64, ptr %t5731
  %r5733 = icmp ne i64 %r5732, 0
  store i64 zeroinitializer, ptr %t5734
  br i1 %r5733, label %L5735, label %L5737
L5735:
  %r5738 = load i64, ptr %t5719
  store i64 %r5738, ptr %t5739
  %r5740 = load i64, ptr %t5641
  store i64 %r5740, ptr %t5741
  %r5742 = load i64, ptr %t5739
  %r5743 = load i64, ptr %t5741
  %r5744 = call i64 @rt_wadd(i64 %r5742, i64 %r5743, i64 7)
  store i64 %r5744, ptr %t5745
  %r5746 = load i64, ptr %t5745
  %r5747 = call i64 @rt_peek8(i64 %r5746)
  store i64 %r5747, ptr %t5748
  %r5749 = load i64, ptr %t5748
  %r5750 = call i64 @rt_continuation(i64 %r5749)
  store i64 %r5750, ptr %t5751
  %r5752 = load i64, ptr %t5751
  %r5753 = icmp ne i64 %r5752, 0
  store i64 zeroinitializer, ptr %t5754
  br i1 %r5753, label %L5755, label %L5757
L5755:
  store i64 1, ptr %t5758
  %r5759 = load i64, ptr %t5758
  store i64 %r5759, ptr %t5722
  store i64 0, ptr %t5754
  br label %L5757
L5757:
  %r5760 = load i64, ptr %t5754
  store i64 %r5760, ptr %t5734
  br label %L5737
L5737:
  %r5761 = load i64, ptr %t5642
  store i64 %r5761, ptr %t5762
  %r5763 = load i64, ptr %t5652
  store i64 %r5763, ptr %t5764
  %r5765 = load i64, ptr %t5762
  %r5766 = load i64, ptr %t5764
  %r5767 = icmp slt i64 %r5765, %r5766
  %r5768 = zext i1 %r5767 to i64
  store i64 %r5768, ptr %t5769
  %r5770 = load i64, ptr %t5769
  %r5771 = icmp ne i64 %r5770, 0
  store i64 zeroinitializer, ptr %t5772
  br i1 %r5771, label %L5773, label %L5775
L5773:
  %r5776 = load i64, ptr %t5719
  store i64 %r5776, ptr %t5777
  %r5778 = load i64, ptr %t5642
  store i64 %r5778, ptr %t5779
  %r5780 = load i64, ptr %t5777
  %r5781 = load i64, ptr %t5779
  %r5782 = call i64 @rt_wadd(i64 %r5780, i64 %r5781, i64 7)
  store i64 %r5782, ptr %t5783
  %r5784 = load i64, ptr %t5783
  %r5785 = call i64 @rt_peek8(i64 %r5784)
  store i64 %r5785, ptr %t5786
  %r5787 = load i64, ptr %t5786
  %r5788 = call i64 @rt_continuation(i64 %r5787)
  store i64 %r5788, ptr %t5789
  %r5790 = load i64, ptr %t5789
  %r5791 = icmp ne i64 %r5790, 0
  store i64 zeroinitializer, ptr %t5792
  br i1 %r5791, label %L5793, label %L5795
L5793:
  store i64 1, ptr %t5796
  %r5797 = load i64, ptr %t5796
  store i64 %r5797, ptr %t5722
  store i64 0, ptr %t5792
  br label %L5795
L5795:
  %r5798 = load i64, ptr %t5792
  store i64 %r5798, ptr %t5772
  br label %L5775
L5775:
  %r5799 = load i64, ptr %t5722
  store i64 %r5799, ptr %t5800
  %r5801 = load i64, ptr %t5800
  %r5802 = icmp ne i64 %r5801, 0
  store i64 zeroinitializer, ptr %t5803
  br i1 %r5802, label %L5804, label %L5806
L5804:
  %r5807 = call i64 @rt_m_prefix()
  store i64 %r5807, ptr %t5808
  %r5809 = call i64 @rt_m_utf8()
  store i64 %r5809, ptr %t5810
  %r5811 = call i64 @rt_die()
  store i64 %r5811, ptr %t5812
  store i64 0, ptr %t5803
  br label %L5806
L5806:
  %r5813 = call i64 @rt_str_new()
  store i64 %r5813, ptr %t5814
  %r5815 = load i64, ptr %t5814
  store i64 %r5815, ptr %t5816
  %r5817 = load i64, ptr %t5642
  store i64 %r5817, ptr %t5818
  %r5819 = load i64, ptr %t5641
  store i64 %r5819, ptr %t5820
  %r5821 = load i64, ptr %t5818
  %r5822 = load i64, ptr %t5820
  %r5823 = icmp sgt i64 %r5821, %r5822
  %r5824 = zext i1 %r5823 to i64
  store i64 %r5824, ptr %t5825
  %r5826 = load i64, ptr %t5825
  %r5827 = icmp ne i64 %r5826, 0
  store i64 zeroinitializer, ptr %t5828
  br i1 %r5827, label %L5829, label %L5831
L5829:
  %r5832 = load i64, ptr %t5816
  store i64 %r5832, ptr %t5833
  %r5834 = load i64, ptr %t5833
  %r5835 = call i64 @rt_sv_obj(i64 %r5834)
  store i64 %r5835, ptr %t5836
  %r5837 = load i64, ptr %t5836
  store i64 %r5837, ptr %t5838
  %r5839 = load i64, ptr %t5838
  store i64 %r5839, ptr %t5840
  %r5841 = load i64, ptr %t5840
  %r5842 = load i64, ptr %t5642
  store i64 %r5842, ptr %t5843
  %r5844 = load i64, ptr %t5641
  store i64 %r5844, ptr %t5845
  %r5846 = load i64, ptr %t5843
  %r5847 = load i64, ptr %t5845
  %r5848 = call i64 @rt_wsub(i64 %r5846, i64 %r5847, i64 7)
  store i64 %r5848, ptr %t5849
  %r5850 = load i64, ptr %t5849
  %r5851 = call i64 @rt_s_reserve(i64 %r5841,i64 %r5850)
  store i64 %r5851, ptr %t5852
  %r5853 = load i64, ptr %t5838
  store i64 %r5853, ptr %t5854
  store i64 16, ptr %t5855
  %r5856 = load i64, ptr %t5854
  %r5857 = load i64, ptr %t5855
  %r5858 = call i64 @rt_wadd(i64 %r5856, i64 %r5857, i64 7)
  store i64 %r5858, ptr %t5859
  %r5860 = load i64, ptr %t5859
  %r5861 = call i64 @rt_peek(i64 %r5860)
  store i64 %r5861, ptr %t5862
  %r5863 = load i64, ptr %t5862
  %r5864 = load i64, ptr %t5640
  store i64 %r5864, ptr %t5865
  %r5866 = load i64, ptr %t5865
  %r5867 = call i64 @rt_sv_obj(i64 %r5866)
  store i64 %r5867, ptr %t5868
  store i64 16, ptr %t5869
  %r5870 = load i64, ptr %t5868
  %r5871 = load i64, ptr %t5869
  %r5872 = call i64 @rt_wadd(i64 %r5870, i64 %r5871, i64 7)
  store i64 %r5872, ptr %t5873
  %r5874 = load i64, ptr %t5873
  %r5875 = call i64 @rt_peek(i64 %r5874)
  store i64 %r5875, ptr %t5876
  %r5877 = load i64, ptr %t5641
  store i64 %r5877, ptr %t5878
  %r5879 = load i64, ptr %t5876
  %r5880 = load i64, ptr %t5878
  %r5881 = call i64 @rt_wadd(i64 %r5879, i64 %r5880, i64 7)
  store i64 %r5881, ptr %t5882
  %r5883 = load i64, ptr %t5882
  %r5884 = load i64, ptr %t5642
  store i64 %r5884, ptr %t5885
  %r5886 = load i64, ptr %t5641
  store i64 %r5886, ptr %t5887
  %r5888 = load i64, ptr %t5885
  %r5889 = load i64, ptr %t5887
  %r5890 = call i64 @rt_wsub(i64 %r5888, i64 %r5889, i64 7)
  store i64 %r5890, ptr %t5891
  %r5892 = load i64, ptr %t5891
  %r5893 = load i64, ptr %t5862
  %r5894 = load i64, ptr %t5882
  %r5895 = load i64, ptr %t5891
  %r5896 = call i64 @memcpy(i64 %r5893, i64 %r5894, i64 %r5895)
  store i64 %r5896, ptr %t5897
  %r5898 = load i64, ptr %t5838
  store i64 %r5898, ptr %t5899
  %r5900 = load i64, ptr %t5899
  %r5901 = load i64, ptr %t5642
  store i64 %r5901, ptr %t5902
  %r5903 = load i64, ptr %t5641
  store i64 %r5903, ptr %t5904
  %r5905 = load i64, ptr %t5902
  %r5906 = load i64, ptr %t5904
  %r5907 = call i64 @rt_wsub(i64 %r5905, i64 %r5906, i64 7)
  store i64 %r5907, ptr %t5908
  %r5909 = load i64, ptr %t5908
  %r5910 = call i64 @rt_poke(i64 %r5900,i64 %r5909)
  store i64 %r5910, ptr %t5911
  store i64 0, ptr %t5828
  br label %L5831
L5831:
  %r5912 = load i64, ptr %t5816
  store i64 %r5912, ptr %t5913
  %r5914 = load i64, ptr %t5913
  ret i64 %r5914
}
define i64 @rt_vec_slice(i64 %a133,i64 %a134,i64 %a135) {
entry:
  %t5915 = alloca i64
  %t5916 = alloca i64
  %t5917 = alloca i64
  %t5919 = alloca i64
  %t5922 = alloca i64
  %t5925 = alloca i64
  %t5927 = alloca i64
  %t5929 = alloca i64
  %t5930 = alloca i64
  %t5935 = alloca i64
  %t5937 = alloca i64
  %t5943 = alloca i64
  %t5945 = alloca i64
  %t5950 = alloca i64
  %t5953 = alloca i64
  %t5959 = alloca i64
  %t5961 = alloca i64
  %t5966 = alloca i64
  %t5975 = alloca i64
  %t5977 = alloca i64
  %t5979 = alloca i64
  %t5970 = alloca i64
  %t5981 = alloca i64
  %t5984 = alloca i64
  %t5985 = alloca i64
  %t5989 = alloca i64
  %t5992 = alloca i64
  %t5994 = alloca i64
  %t5996 = alloca i64
  %t5998 = alloca i64
  %t6000 = alloca i64
  %t6003 = alloca i64
  %t6004 = alloca i64
  %t6008 = alloca i64
  %t6011 = alloca i64
  %t6014 = alloca i64
  %t6016 = alloca i64
  %t6018 = alloca i64
  %t6023 = alloca i64
  %t6031 = alloca i64
  %t6033 = alloca i64
  %t6037 = alloca i64
  %t6039 = alloca i64
  %t6040 = alloca i64
  %t6044 = alloca i64
  %t6049 = alloca i64
  %t6057 = alloca i64
  %t6052 = alloca i64
  %t6059 = alloca i64
  %t6061 = alloca i64
  %t6065 = alloca i64
  %t6066 = alloca i64
  %t6070 = alloca i64
  %t6074 = alloca i64
  %t6076 = alloca i64
  %t6078 = alloca i64
  %t6079 = alloca i64
  %t6084 = alloca i64
  %t6092 = alloca i64
  %t6087 = alloca i64
  %t6094 = alloca i64
  %t6097 = alloca i64
  %t6098 = alloca i64
  %t6102 = alloca i64
  %t6105 = alloca i64
  %t6108 = alloca i64
  %t6110 = alloca i64
  %t6113 = alloca i64
  %t6114 = alloca i64
  %t6118 = alloca i64
  %t6121 = alloca i64
  %t6123 = alloca i64
  %t6127 = alloca i64
  %t6130 = alloca i64
  %t6132 = alloca i64
  %t6134 = alloca i64
  %t6139 = alloca i64
  %t6141 = alloca i64
  %t6146 = alloca i64
  %t6150 = alloca i64
  %t6153 = alloca i64
  %t6156 = alloca i64
  %t6157 = alloca i64
  %t6161 = alloca i64
  %t6164 = alloca i64
  %t6166 = alloca i64
  %t6167 = alloca i64
  %t6171 = alloca i64
  %t6175 = alloca i64
  %t6178 = alloca i64
  %t6181 = alloca i64
  %t6183 = alloca i64
  %t6185 = alloca i64
  %t6187 = alloca i64
  %t6189 = alloca i64
  %t6193 = alloca i64
  %t6194 = alloca i64
  %t6198 = alloca i64
  %t6202 = alloca i64
  %t6205 = alloca i64
  %t6208 = alloca i64
  %t6210 = alloca i64
  %t6213 = alloca i64
  %t6216 = alloca i64
  %t6218 = alloca i64
  %t6222 = alloca i64
  %t6223 = alloca i64
  %t6227 = alloca i64
  %t6230 = alloca i64
  %t6231 = alloca i64
  %t6235 = alloca i64
  %t6026 = alloca i64
  %t6238 = alloca i64
  store i64 %a133, ptr %t5915
  store i64 %a134, ptr %t5916
  store i64 %a135, ptr %t5917
  %r5918 = load i64, ptr %t5915
  store i64 %r5918, ptr %t5919
  %r5920 = load i64, ptr %t5919
  %r5921 = call i64 @rt_vec_obj(i64 %r5920)
  store i64 %r5921, ptr %t5922
  %r5923 = load i64, ptr %t5922
  %r5924 = call i64 @rt_peek(i64 %r5923)
  store i64 %r5924, ptr %t5925
  %r5926 = load i64, ptr %t5925
  store i64 %r5926, ptr %t5927
  %r5928 = load i64, ptr %t5916
  store i64 %r5928, ptr %t5929
  store i64 0, ptr %t5930
  %r5931 = load i64, ptr %t5929
  %r5932 = load i64, ptr %t5930
  %r5933 = icmp slt i64 %r5931, %r5932
  %r5934 = zext i1 %r5933 to i64
  store i64 %r5934, ptr %t5935
  %r5936 = load i64, ptr %t5935
  store i64 %r5936, ptr %t5937
  %r5938 = load i64, ptr %t5937
  %r5939 = icmp ne i64 %r5938, 0
  br i1 %r5939, label %L5941, label %L5940
L5940:
  %r5942 = load i64, ptr %t5917
  store i64 %r5942, ptr %t5943
  %r5944 = load i64, ptr %t5916
  store i64 %r5944, ptr %t5945
  %r5946 = load i64, ptr %t5943
  %r5947 = load i64, ptr %t5945
  %r5948 = icmp slt i64 %r5946, %r5947
  %r5949 = zext i1 %r5948 to i64
  store i64 %r5949, ptr %t5950
  %r5951 = load i64, ptr %t5950
  store i64 %r5951, ptr %t5937
  br label %L5941
L5941:
  %r5952 = load i64, ptr %t5937
  store i64 %r5952, ptr %t5953
  %r5954 = load i64, ptr %t5953
  %r5955 = icmp ne i64 %r5954, 0
  br i1 %r5955, label %L5957, label %L5956
L5956:
  %r5958 = load i64, ptr %t5917
  store i64 %r5958, ptr %t5959
  %r5960 = load i64, ptr %t5927
  store i64 %r5960, ptr %t5961
  %r5962 = load i64, ptr %t5959
  %r5963 = load i64, ptr %t5961
  %r5964 = icmp sgt i64 %r5962, %r5963
  %r5965 = zext i1 %r5964 to i64
  store i64 %r5965, ptr %t5966
  %r5967 = load i64, ptr %t5966
  store i64 %r5967, ptr %t5953
  br label %L5957
L5957:
  %r5968 = load i64, ptr %t5953
  %r5969 = icmp ne i64 %r5968, 0
  store i64 zeroinitializer, ptr %t5970
  br i1 %r5969, label %L5971, label %L5973
L5971:
  %r5974 = call i64 @rt_m_prefix()
  store i64 %r5974, ptr %t5975
  %r5976 = call i64 @rt_m_slice()
  store i64 %r5976, ptr %t5977
  %r5978 = call i64 @rt_die()
  store i64 %r5978, ptr %t5979
  store i64 0, ptr %t5970
  br label %L5973
L5973:
  %r5980 = load i64, ptr %t5915
  store i64 %r5980, ptr %t5981
  %r5982 = load i64, ptr %t5981
  %r5983 = call i64 @rt_v_slot(i64 %r5982)
  store i64 %r5983, ptr %t5984
  store i64 24, ptr %t5985
  %r5986 = load i64, ptr %t5984
  %r5987 = load i64, ptr %t5985
  %r5988 = call i64 @rt_wadd(i64 %r5986, i64 %r5987, i64 7)
  store i64 %r5988, ptr %t5989
  %r5990 = load i64, ptr %t5989
  %r5991 = call i64 @rt_peek(i64 %r5990)
  store i64 %r5991, ptr %t5992
  %r5993 = load i64, ptr %t5992
  store i64 %r5993, ptr %t5994
  %r5995 = call i64 @rt_vec_new()
  store i64 %r5995, ptr %t5996
  %r5997 = load i64, ptr %t5996
  store i64 %r5997, ptr %t5998
  %r5999 = load i64, ptr %t5998
  store i64 %r5999, ptr %t6000
  %r6001 = load i64, ptr %t6000
  %r6002 = call i64 @rt_v_slot(i64 %r6001)
  store i64 %r6002, ptr %t6003
  store i64 24, ptr %t6004
  %r6005 = load i64, ptr %t6003
  %r6006 = load i64, ptr %t6004
  %r6007 = call i64 @rt_wadd(i64 %r6005, i64 %r6006, i64 7)
  store i64 %r6007, ptr %t6008
  %r6009 = load i64, ptr %t6008
  %r6010 = load i64, ptr %t5994
  store i64 %r6010, ptr %t6011
  %r6012 = load i64, ptr %t6011
  %r6013 = call i64 @rt_poke(i64 %r6009,i64 %r6012)
  store i64 %r6013, ptr %t6014
  %r6015 = load i64, ptr %t5917
  store i64 %r6015, ptr %t6016
  %r6017 = load i64, ptr %t5916
  store i64 %r6017, ptr %t6018
  %r6019 = load i64, ptr %t6016
  %r6020 = load i64, ptr %t6018
  %r6021 = icmp sgt i64 %r6019, %r6020
  %r6022 = zext i1 %r6021 to i64
  store i64 %r6022, ptr %t6023
  %r6024 = load i64, ptr %t6023
  %r6025 = icmp ne i64 %r6024, 0
  store i64 zeroinitializer, ptr %t6026
  br i1 %r6025, label %L6027, label %L6029
L6027:
  %r6030 = load i64, ptr %t5917
  store i64 %r6030, ptr %t6031
  %r6032 = load i64, ptr %t5916
  store i64 %r6032, ptr %t6033
  %r6034 = load i64, ptr %t6031
  %r6035 = load i64, ptr %t6033
  %r6036 = call i64 @rt_wsub(i64 %r6034, i64 %r6035, i64 7)
  store i64 %r6036, ptr %t6037
  %r6038 = call i64 @rt_max_word()
  store i64 %r6038, ptr %t6039
  store i64 8, ptr %t6040
  %r6041 = load i64, ptr %t6039
  %r6042 = load i64, ptr %t6040
  %r6043 = call i64 @rt_wquotient(i64 %r6041, i64 %r6042, i64 7)
  store i64 %r6043, ptr %t6044
  %r6045 = load i64, ptr %t6037
  %r6046 = load i64, ptr %t6044
  %r6047 = icmp sgt i64 %r6045, %r6046
  %r6048 = zext i1 %r6047 to i64
  store i64 %r6048, ptr %t6049
  %r6050 = load i64, ptr %t6049
  %r6051 = icmp ne i64 %r6050, 0
  store i64 zeroinitializer, ptr %t6052
  br i1 %r6051, label %L6053, label %L6055
L6053:
  %r6056 = call i64 @rt_sv_fail()
  store i64 %r6056, ptr %t6057
  store i64 0, ptr %t6052
  br label %L6055
L6055:
  %r6058 = load i64, ptr %t5917
  store i64 %r6058, ptr %t6059
  %r6060 = load i64, ptr %t5916
  store i64 %r6060, ptr %t6061
  %r6062 = load i64, ptr %t6059
  %r6063 = load i64, ptr %t6061
  %r6064 = call i64 @rt_wsub(i64 %r6062, i64 %r6063, i64 7)
  store i64 %r6064, ptr %t6065
  store i64 8, ptr %t6066
  %r6067 = load i64, ptr %t6065
  %r6068 = load i64, ptr %t6066
  %r6069 = call i64 @rt_wmul(i64 %r6067, i64 %r6068, i64 7)
  store i64 %r6069, ptr %t6070
  %r6071 = load i64, ptr %t6070
  %r6072 = load i64, ptr %t6070
  %r6073 = call i64 @malloc(i64 %r6072)
  store i64 %r6073, ptr %t6074
  %r6075 = load i64, ptr %t6074
  store i64 %r6075, ptr %t6076
  %r6077 = load i64, ptr %t6076
  store i64 %r6077, ptr %t6078
  store i64 0, ptr %t6079
  %r6080 = load i64, ptr %t6078
  %r6081 = load i64, ptr %t6079
  %r6082 = icmp eq i64 %r6080, %r6081
  %r6083 = zext i1 %r6082 to i64
  store i64 %r6083, ptr %t6084
  %r6085 = load i64, ptr %t6084
  %r6086 = icmp ne i64 %r6085, 0
  store i64 zeroinitializer, ptr %t6087
  br i1 %r6086, label %L6088, label %L6090
L6088:
  %r6091 = call i64 @rt_sv_fail()
  store i64 %r6091, ptr %t6092
  store i64 0, ptr %t6087
  br label %L6090
L6090:
  %r6093 = load i64, ptr %t5998
  store i64 %r6093, ptr %t6094
  %r6095 = load i64, ptr %t6094
  %r6096 = call i64 @rt_v_slot(i64 %r6095)
  store i64 %r6096, ptr %t6097
  store i64 16, ptr %t6098
  %r6099 = load i64, ptr %t6097
  %r6100 = load i64, ptr %t6098
  %r6101 = call i64 @rt_wadd(i64 %r6099, i64 %r6100, i64 7)
  store i64 %r6101, ptr %t6102
  %r6103 = load i64, ptr %t6102
  %r6104 = load i64, ptr %t6076
  store i64 %r6104, ptr %t6105
  %r6106 = load i64, ptr %t6105
  %r6107 = call i64 @rt_poke(i64 %r6103,i64 %r6106)
  store i64 %r6107, ptr %t6108
  %r6109 = load i64, ptr %t5998
  store i64 %r6109, ptr %t6110
  %r6111 = load i64, ptr %t6110
  %r6112 = call i64 @rt_v_slot(i64 %r6111)
  store i64 %r6112, ptr %t6113
  store i64 8, ptr %t6114
  %r6115 = load i64, ptr %t6113
  %r6116 = load i64, ptr %t6114
  %r6117 = call i64 @rt_wadd(i64 %r6115, i64 %r6116, i64 7)
  store i64 %r6117, ptr %t6118
  %r6119 = load i64, ptr %t6118
  %r6120 = load i64, ptr %t5917
  store i64 %r6120, ptr %t6121
  %r6122 = load i64, ptr %t5916
  store i64 %r6122, ptr %t6123
  %r6124 = load i64, ptr %t6121
  %r6125 = load i64, ptr %t6123
  %r6126 = call i64 @rt_wsub(i64 %r6124, i64 %r6125, i64 7)
  store i64 %r6126, ptr %t6127
  %r6128 = load i64, ptr %t6127
  %r6129 = call i64 @rt_poke(i64 %r6119,i64 %r6128)
  store i64 %r6129, ptr %t6130
  %r6131 = load i64, ptr %t5916
  store i64 %r6131, ptr %t6132
  %r6133 = load i64, ptr %t6132
  store i64 %r6133, ptr %t6134
  br label %L6135
L6135:
  %r6138 = load i64, ptr %t6134
  store i64 %r6138, ptr %t6139
  %r6140 = load i64, ptr %t5917
  store i64 %r6140, ptr %t6141
  %r6142 = load i64, ptr %t6139
  %r6143 = load i64, ptr %t6141
  %r6144 = icmp slt i64 %r6142, %r6143
  %r6145 = zext i1 %r6144 to i64
  store i64 %r6145, ptr %t6146
  %r6147 = load i64, ptr %t6146
  %r6148 = icmp ne i64 %r6147, 0
  br i1 %r6148, label %L6136, label %L6137
L6136:
  %r6149 = load i64, ptr %t5994
  store i64 %r6149, ptr %t6150
  %r6151 = load i64, ptr %t6150
  %r6152 = load i64, ptr %t5915
  store i64 %r6152, ptr %t6153
  %r6154 = load i64, ptr %t6153
  %r6155 = call i64 @rt_v_slot(i64 %r6154)
  store i64 %r6155, ptr %t6156
  store i64 16, ptr %t6157
  %r6158 = load i64, ptr %t6156
  %r6159 = load i64, ptr %t6157
  %r6160 = call i64 @rt_wadd(i64 %r6158, i64 %r6159, i64 7)
  store i64 %r6160, ptr %t6161
  %r6162 = load i64, ptr %t6161
  %r6163 = call i64 @rt_peek(i64 %r6162)
  store i64 %r6163, ptr %t6164
  %r6165 = load i64, ptr %t6134
  store i64 %r6165, ptr %t6166
  store i64 8, ptr %t6167
  %r6168 = load i64, ptr %t6166
  %r6169 = load i64, ptr %t6167
  %r6170 = call i64 @rt_wmul(i64 %r6168, i64 %r6169, i64 7)
  store i64 %r6170, ptr %t6171
  %r6172 = load i64, ptr %t6164
  %r6173 = load i64, ptr %t6171
  %r6174 = call i64 @rt_wadd(i64 %r6172, i64 %r6173, i64 7)
  store i64 %r6174, ptr %t6175
  %r6176 = load i64, ptr %t6175
  %r6177 = call i64 @rt_peek(i64 %r6176)
  store i64 %r6177, ptr %t6178
  %r6179 = load i64, ptr %t6178
  %r6180 = call i64 @rt_vec_copy_elem(i64 %r6151,i64 %r6179)
  store i64 %r6180, ptr %t6181
  %r6182 = load i64, ptr %t6181
  store i64 %r6182, ptr %t6183
  %r6184 = load i64, ptr %t6076
  store i64 %r6184, ptr %t6185
  %r6186 = load i64, ptr %t6134
  store i64 %r6186, ptr %t6187
  %r6188 = load i64, ptr %t5916
  store i64 %r6188, ptr %t6189
  %r6190 = load i64, ptr %t6187
  %r6191 = load i64, ptr %t6189
  %r6192 = call i64 @rt_wsub(i64 %r6190, i64 %r6191, i64 7)
  store i64 %r6192, ptr %t6193
  store i64 8, ptr %t6194
  %r6195 = load i64, ptr %t6193
  %r6196 = load i64, ptr %t6194
  %r6197 = call i64 @rt_wmul(i64 %r6195, i64 %r6196, i64 7)
  store i64 %r6197, ptr %t6198
  %r6199 = load i64, ptr %t6185
  %r6200 = load i64, ptr %t6198
  %r6201 = call i64 @rt_wadd(i64 %r6199, i64 %r6200, i64 7)
  store i64 %r6201, ptr %t6202
  %r6203 = load i64, ptr %t6202
  %r6204 = load i64, ptr %t6183
  store i64 %r6204, ptr %t6205
  %r6206 = load i64, ptr %t6205
  %r6207 = call i64 @rt_poke(i64 %r6203,i64 %r6206)
  store i64 %r6207, ptr %t6208
  %r6209 = load i64, ptr %t5998
  store i64 %r6209, ptr %t6210
  %r6211 = load i64, ptr %t6210
  %r6212 = call i64 @rt_v_slot(i64 %r6211)
  store i64 %r6212, ptr %t6213
  %r6214 = load i64, ptr %t6213
  %r6215 = load i64, ptr %t6134
  store i64 %r6215, ptr %t6216
  %r6217 = load i64, ptr %t5916
  store i64 %r6217, ptr %t6218
  %r6219 = load i64, ptr %t6216
  %r6220 = load i64, ptr %t6218
  %r6221 = call i64 @rt_wsub(i64 %r6219, i64 %r6220, i64 7)
  store i64 %r6221, ptr %t6222
  store i64 1, ptr %t6223
  %r6224 = load i64, ptr %t6222
  %r6225 = load i64, ptr %t6223
  %r6226 = call i64 @rt_wadd(i64 %r6224, i64 %r6225, i64 7)
  store i64 %r6226, ptr %t6227
  %r6228 = load i64, ptr %t6227
  %r6229 = call i64 @rt_poke(i64 %r6214,i64 %r6228)
  store i64 %r6229, ptr %t6230
  store i64 1, ptr %t6231
  %r6232 = load i64, ptr %t6134
  %r6233 = load i64, ptr %t6231
  %r6234 = call i64 @rt_wadd(i64 %r6232, i64 %r6233, i64 7)
  store i64 %r6234, ptr %t6235
  %r6236 = load i64, ptr %t6235
  store i64 %r6236, ptr %t6134
  br label %L6135
L6137:
  store i64 0, ptr %t6026
  br label %L6029
L6029:
  %r6237 = load i64, ptr %t5998
  store i64 %r6237, ptr %t6238
  %r6239 = load i64, ptr %t6238
  ret i64 %r6239
}
define i64 @rt_vec_copy(i64 %a136) {
entry:
  %t6240 = alloca i64
  %t6242 = alloca i64
  %t6244 = alloca i64
  %t6247 = alloca i64
  %t6250 = alloca i64
  %t6253 = alloca i64
  %t6256 = alloca i64
  store i64 %a136, ptr %t6240
  %r6241 = load i64, ptr %t6240
  store i64 %r6241, ptr %t6242
  %r6243 = load i64, ptr %t6242
  store i64 0, ptr %t6244
  %r6245 = load i64, ptr %t6244
  %r6246 = load i64, ptr %t6240
  store i64 %r6246, ptr %t6247
  %r6248 = load i64, ptr %t6247
  %r6249 = call i64 @rt_vec_obj(i64 %r6248)
  store i64 %r6249, ptr %t6250
  %r6251 = load i64, ptr %t6250
  %r6252 = call i64 @rt_peek(i64 %r6251)
  store i64 %r6252, ptr %t6253
  %r6254 = load i64, ptr %t6253
  %r6255 = call i64 @rt_vec_slice(i64 %r6243,i64 %r6245,i64 %r6254)
  store i64 %r6255, ptr %t6256
  %r6257 = load i64, ptr %t6256
  ret i64 %r6257
}
define i64 @rt_box_mem(i64 %a137,i64 %a138) {
entry:
  %t6258 = alloca i64
  %t6259 = alloca i64
  %t6261 = alloca i64
  %t6265 = alloca i64
  %t6267 = alloca i64
  %t6269 = alloca i64
  %t6270 = alloca i64
  %t6275 = alloca i64
  %t6283 = alloca i64
  %t6278 = alloca i64
  %t6284 = alloca i64
  %t6286 = alloca i64
  %t6289 = alloca i64
  %t6290 = alloca i64
  %t6294 = alloca i64
  %t6297 = alloca i64
  %t6299 = alloca i64
  %t6302 = alloca i64
  %t6305 = alloca i64
  %t6311 = alloca i64
  %t6313 = alloca i64
  store i64 %a137, ptr %t6258
  store i64 %a138, ptr %t6259
  %r6260 = load i64, ptr %t6259
  store i64 %r6260, ptr %t6261
  %r6262 = load i64, ptr %t6261
  %r6263 = load i64, ptr %t6261
  %r6264 = call i64 @malloc(i64 %r6263)
  store i64 %r6264, ptr %t6265
  %r6266 = load i64, ptr %t6265
  store i64 %r6266, ptr %t6267
  %r6268 = load i64, ptr %t6267
  store i64 %r6268, ptr %t6269
  store i64 0, ptr %t6270
  %r6271 = load i64, ptr %t6269
  %r6272 = load i64, ptr %t6270
  %r6273 = icmp eq i64 %r6271, %r6272
  %r6274 = zext i1 %r6273 to i64
  store i64 %r6274, ptr %t6275
  %r6276 = load i64, ptr %t6275
  %r6277 = icmp ne i64 %r6276, 0
  store i64 zeroinitializer, ptr %t6278
  br i1 %r6277, label %L6279, label %L6281
L6279:
  %r6282 = call i64 @rt_sv_fail()
  store i64 %r6282, ptr %t6283
  store i64 0, ptr %t6278
  br label %L6281
L6281:
  store i64 10, ptr %t6284
  %r6285 = load i64, ptr %t6284
  store i64 10, ptr %t6286
  %r6287 = load i64, ptr %t6286
  %r6288 = call i64 @rt_st(i64 %r6287)
  store i64 %r6288, ptr %t6289
  store i64 1, ptr %t6290
  %r6291 = load i64, ptr %t6289
  %r6292 = load i64, ptr %t6290
  %r6293 = call i64 @rt_wadd(i64 %r6291, i64 %r6292, i64 7)
  store i64 %r6293, ptr %t6294
  %r6295 = load i64, ptr %t6294
  %r6296 = call i64 @rt_set_st(i64 %r6285,i64 %r6295)
  store i64 %r6296, ptr %t6297
  %r6298 = load i64, ptr %t6267
  store i64 %r6298, ptr %t6299
  %r6300 = load i64, ptr %t6299
  %r6301 = load i64, ptr %t6258
  store i64 %r6301, ptr %t6302
  %r6303 = load i64, ptr %t6302
  %r6304 = load i64, ptr %t6259
  store i64 %r6304, ptr %t6305
  %r6306 = load i64, ptr %t6305
  %r6307 = load i64, ptr %t6299
  %r6308 = load i64, ptr %t6302
  %r6309 = load i64, ptr %t6305
  %r6310 = call i64 @memcpy(i64 %r6307, i64 %r6308, i64 %r6309)
  store i64 %r6310, ptr %t6311
  %r6312 = load i64, ptr %t6267
  store i64 %r6312, ptr %t6313
  %r6314 = load i64, ptr %t6313
  ret i64 %r6314
}
define i64 @rt_box_free(i64 %a139) {
entry:
  %t6315 = alloca i64
  %t6317 = alloca i64
  %t6320 = alloca i64
  %t6322 = alloca i64
  %t6325 = alloca i64
  %t6326 = alloca i64
  %t6330 = alloca i64
  %t6333 = alloca i64
  %t6334 = alloca i64
  store i64 %a139, ptr %t6315
  %r6316 = load i64, ptr %t6315
  store i64 %r6316, ptr %t6317
  %r6318 = load i64, ptr %t6317
  %r6319 = load i64, ptr %t6317
  call void @free(i64 %r6319)
  store i64 10, ptr %t6320
  %r6321 = load i64, ptr %t6320
  store i64 10, ptr %t6322
  %r6323 = load i64, ptr %t6322
  %r6324 = call i64 @rt_st(i64 %r6323)
  store i64 %r6324, ptr %t6325
  store i64 1, ptr %t6326
  %r6327 = load i64, ptr %t6325
  %r6328 = load i64, ptr %t6326
  %r6329 = call i64 @rt_wsub(i64 %r6327, i64 %r6328, i64 7)
  store i64 %r6329, ptr %t6330
  %r6331 = load i64, ptr %t6330
  %r6332 = call i64 @rt_set_st(i64 %r6321,i64 %r6331)
  store i64 %r6332, ptr %t6333
  store i64 0, ptr %t6334
  %r6335 = load i64, ptr %t6334
  ret i64 %r6335
}
define i64 @rt_fn_copy(i64 %a140) {
entry:
  %t6336 = alloca i64
  %t6338 = alloca i64
  %t6339 = alloca i64
  %t6344 = alloca i64
  %t6346 = alloca i64
  %t6352 = alloca i64
  %t6353 = alloca i64
  %t6358 = alloca i64
  %t6367 = alloca i64
  %t6362 = alloca i64
  %t6371 = alloca i64
  %t6372 = alloca i64
  %t6376 = alloca i64
  %t6379 = alloca i64
  %t6380 = alloca i64
  %t6384 = alloca i64
  %t6387 = alloca i64
  %t6388 = alloca i64
  %t6392 = alloca i64
  %t6395 = alloca i64
  %t6397 = alloca i64
  store i64 %a140, ptr %t6336
  %r6337 = load i64, ptr %t6336
  store i64 %r6337, ptr %t6338
  store i64 0, ptr %t6339
  %r6340 = load i64, ptr %t6338
  %r6341 = load i64, ptr %t6339
  %r6342 = icmp eq i64 %r6340, %r6341
  %r6343 = zext i1 %r6342 to i64
  store i64 %r6343, ptr %t6344
  %r6345 = load i64, ptr %t6344
  store i64 %r6345, ptr %t6346
  %r6347 = load i64, ptr %t6346
  %r6348 = icmp ne i64 %r6347, 0
  br i1 %r6348, label %L6350, label %L6349
L6349:
  %r6351 = load i64, ptr %t6336
  store i64 %r6351, ptr %t6352
  store i64 -1, ptr %t6353
  %r6354 = load i64, ptr %t6352
  %r6355 = load i64, ptr %t6353
  %r6356 = icmp eq i64 %r6354, %r6355
  %r6357 = zext i1 %r6356 to i64
  store i64 %r6357, ptr %t6358
  %r6359 = load i64, ptr %t6358
  store i64 %r6359, ptr %t6346
  br label %L6350
L6350:
  %r6360 = load i64, ptr %t6346
  %r6361 = icmp ne i64 %r6360, 0
  store i64 zeroinitializer, ptr %t6362
  br i1 %r6361, label %L6363, label %L6365
L6363:
  %r6366 = load i64, ptr %t6336
  store i64 %r6366, ptr %t6367
  %r6368 = load i64, ptr %t6367
  ret i64 %r6368
L6369:
  store i64 0, ptr %t6362
  br label %L6365
L6365:
  %r6370 = load i64, ptr %t6336
  store i64 %r6370, ptr %t6371
  store i64 8, ptr %t6372
  %r6373 = load i64, ptr %t6371
  %r6374 = load i64, ptr %t6372
  %r6375 = call i64 @rt_wadd(i64 %r6373, i64 %r6374, i64 7)
  store i64 %r6375, ptr %t6376
  %r6377 = load i64, ptr %t6376
  %r6378 = load i64, ptr %t6336
  store i64 %r6378, ptr %t6379
  store i64 8, ptr %t6380
  %r6381 = load i64, ptr %t6379
  %r6382 = load i64, ptr %t6380
  %r6383 = call i64 @rt_wadd(i64 %r6381, i64 %r6382, i64 7)
  store i64 %r6383, ptr %t6384
  %r6385 = load i64, ptr %t6384
  %r6386 = call i64 @rt_peek(i64 %r6385)
  store i64 %r6386, ptr %t6387
  store i64 1, ptr %t6388
  %r6389 = load i64, ptr %t6387
  %r6390 = load i64, ptr %t6388
  %r6391 = call i64 @rt_wadd(i64 %r6389, i64 %r6390, i64 7)
  store i64 %r6391, ptr %t6392
  %r6393 = load i64, ptr %t6392
  %r6394 = call i64 @rt_poke(i64 %r6377,i64 %r6393)
  store i64 %r6394, ptr %t6395
  %r6396 = load i64, ptr %t6336
  store i64 %r6396, ptr %t6397
  %r6398 = load i64, ptr %t6397
  ret i64 %r6398
}
define i64 @rt_fn_free(i64 %a141) {
entry:
  %t6399 = alloca i64
  %t6401 = alloca i64
  %t6402 = alloca i64
  %t6407 = alloca i64
  %t6409 = alloca i64
  %t6415 = alloca i64
  %t6416 = alloca i64
  %t6421 = alloca i64
  %t6429 = alloca i64
  %t6425 = alloca i64
  %t6433 = alloca i64
  %t6434 = alloca i64
  %t6438 = alloca i64
  %t6441 = alloca i64
  %t6442 = alloca i64
  %t6446 = alloca i64
  %t6448 = alloca i64
  %t6450 = alloca i64
  %t6451 = alloca i64
  %t6456 = alloca i64
  %t6464 = alloca i64
  %t6465 = alloca i64
  %t6469 = alloca i64
  %t6472 = alloca i64
  %t6475 = alloca i64
  %t6476 = alloca i64
  %t6459 = alloca i64
  %t6480 = alloca i64
  %t6481 = alloca i64
  %t6485 = alloca i64
  %t6488 = alloca i64
  %t6490 = alloca i64
  %t6492 = alloca i64
  %t6493 = alloca i64
  %t6498 = alloca i64
  %t6506 = alloca i64
  %t6509 = alloca i64
  %t6511 = alloca i64
  %t6501 = alloca i64
  %t6517 = alloca i64
  %t6520 = alloca i64
  store i64 %a141, ptr %t6399
  %r6400 = load i64, ptr %t6399
  store i64 %r6400, ptr %t6401
  store i64 0, ptr %t6402
  %r6403 = load i64, ptr %t6401
  %r6404 = load i64, ptr %t6402
  %r6405 = icmp eq i64 %r6403, %r6404
  %r6406 = zext i1 %r6405 to i64
  store i64 %r6406, ptr %t6407
  %r6408 = load i64, ptr %t6407
  store i64 %r6408, ptr %t6409
  %r6410 = load i64, ptr %t6409
  %r6411 = icmp ne i64 %r6410, 0
  br i1 %r6411, label %L6413, label %L6412
L6412:
  %r6414 = load i64, ptr %t6399
  store i64 %r6414, ptr %t6415
  store i64 -1, ptr %t6416
  %r6417 = load i64, ptr %t6415
  %r6418 = load i64, ptr %t6416
  %r6419 = icmp eq i64 %r6417, %r6418
  %r6420 = zext i1 %r6419 to i64
  store i64 %r6420, ptr %t6421
  %r6422 = load i64, ptr %t6421
  store i64 %r6422, ptr %t6409
  br label %L6413
L6413:
  %r6423 = load i64, ptr %t6409
  %r6424 = icmp ne i64 %r6423, 0
  store i64 zeroinitializer, ptr %t6425
  br i1 %r6424, label %L6426, label %L6428
L6426:
  store i64 0, ptr %t6429
  %r6430 = load i64, ptr %t6429
  ret i64 %r6430
L6431:
  store i64 0, ptr %t6425
  br label %L6428
L6428:
  %r6432 = load i64, ptr %t6399
  store i64 %r6432, ptr %t6433
  store i64 8, ptr %t6434
  %r6435 = load i64, ptr %t6433
  %r6436 = load i64, ptr %t6434
  %r6437 = call i64 @rt_wadd(i64 %r6435, i64 %r6436, i64 7)
  store i64 %r6437, ptr %t6438
  %r6439 = load i64, ptr %t6438
  %r6440 = call i64 @rt_peek(i64 %r6439)
  store i64 %r6440, ptr %t6441
  store i64 1, ptr %t6442
  %r6443 = load i64, ptr %t6441
  %r6444 = load i64, ptr %t6442
  %r6445 = call i64 @rt_wsub(i64 %r6443, i64 %r6444, i64 7)
  store i64 %r6445, ptr %t6446
  %r6447 = load i64, ptr %t6446
  store i64 %r6447, ptr %t6448
  %r6449 = load i64, ptr %t6448
  store i64 %r6449, ptr %t6450
  store i64 0, ptr %t6451
  %r6452 = load i64, ptr %t6450
  %r6453 = load i64, ptr %t6451
  %r6454 = icmp sgt i64 %r6452, %r6453
  %r6455 = zext i1 %r6454 to i64
  store i64 %r6455, ptr %t6456
  %r6457 = load i64, ptr %t6456
  %r6458 = icmp ne i64 %r6457, 0
  store i64 zeroinitializer, ptr %t6459
  br i1 %r6458, label %L6460, label %L6462
L6460:
  %r6463 = load i64, ptr %t6399
  store i64 %r6463, ptr %t6464
  store i64 8, ptr %t6465
  %r6466 = load i64, ptr %t6464
  %r6467 = load i64, ptr %t6465
  %r6468 = call i64 @rt_wadd(i64 %r6466, i64 %r6467, i64 7)
  store i64 %r6468, ptr %t6469
  %r6470 = load i64, ptr %t6469
  %r6471 = load i64, ptr %t6448
  store i64 %r6471, ptr %t6472
  %r6473 = load i64, ptr %t6472
  %r6474 = call i64 @rt_poke(i64 %r6470,i64 %r6473)
  store i64 %r6474, ptr %t6475
  store i64 0, ptr %t6476
  %r6477 = load i64, ptr %t6476
  ret i64 %r6477
L6478:
  store i64 0, ptr %t6459
  br label %L6462
L6462:
  %r6479 = load i64, ptr %t6399
  store i64 %r6479, ptr %t6480
  store i64 16, ptr %t6481
  %r6482 = load i64, ptr %t6480
  %r6483 = load i64, ptr %t6481
  %r6484 = call i64 @rt_wadd(i64 %r6482, i64 %r6483, i64 7)
  store i64 %r6484, ptr %t6485
  %r6486 = load i64, ptr %t6485
  %r6487 = call i64 @rt_peek(i64 %r6486)
  store i64 %r6487, ptr %t6488
  %r6489 = load i64, ptr %t6488
  store i64 %r6489, ptr %t6490
  %r6491 = load i64, ptr %t6490
  store i64 %r6491, ptr %t6492
  store i64 0, ptr %t6493
  %r6494 = load i64, ptr %t6492
  %r6495 = load i64, ptr %t6493
  %r6496 = icmp ne i64 %r6494, %r6495
  %r6497 = zext i1 %r6496 to i64
  store i64 %r6497, ptr %t6498
  %r6499 = load i64, ptr %t6498
  %r6500 = icmp ne i64 %r6499, 0
  store i64 zeroinitializer, ptr %t6501
  br i1 %r6500, label %L6502, label %L6504
L6502:
  %r6505 = load i64, ptr %t6490
  store i64 %r6505, ptr %t6506
  %r6507 = load i64, ptr %t6506
  %r6508 = load i64, ptr %t6399
  store i64 %r6508, ptr %t6509
  %r6510 = load i64, ptr %t6509
  store i64 0, ptr %t6511
  %r6512 = load i64, ptr %t6511
  %r6513 = load i64, ptr %t6506
  %r6514 = load i64, ptr %t6509
  %r6515 = load i64, ptr %t6511
  call void @tr_call2v(i64 %r6513, i64 %r6514, i64 %r6515)
  store i64 0, ptr %t6501
  br label %L6504
L6504:
  %r6516 = load i64, ptr %t6399
  store i64 %r6516, ptr %t6517
  %r6518 = load i64, ptr %t6517
  %r6519 = call i64 @rt_box_free(i64 %r6518)
  store i64 %r6519, ptr %t6520
  %r6521 = load i64, ptr %t6520
  ret i64 %r6521
}
define i64 @rt_set_hooks(i64 %a142,i64 %a143) {
entry:
  %t6522 = alloca i64
  %t6523 = alloca i64
  %t6524 = alloca i64
  %t6527 = alloca i64
  %t6530 = alloca i64
  %t6531 = alloca i64
  %t6534 = alloca i64
  %t6537 = alloca i64
  store i64 %a142, ptr %t6522
  store i64 %a143, ptr %t6523
  store i64 11, ptr %t6524
  %r6525 = load i64, ptr %t6524
  %r6526 = load i64, ptr %t6522
  store i64 %r6526, ptr %t6527
  %r6528 = load i64, ptr %t6527
  %r6529 = call i64 @rt_set_st(i64 %r6525,i64 %r6528)
  store i64 %r6529, ptr %t6530
  store i64 12, ptr %t6531
  %r6532 = load i64, ptr %t6531
  %r6533 = load i64, ptr %t6523
  store i64 %r6533, ptr %t6534
  %r6535 = load i64, ptr %t6534
  %r6536 = call i64 @rt_set_st(i64 %r6532,i64 %r6535)
  store i64 %r6536, ptr %t6537
  ret i64 0
}
define i64 @rt_runtime_init() {
entry:
  %t6539 = alloca i64
  %t6541 = alloca i64
  %t6543 = alloca i64
  %t6544 = alloca i64
  %t6549 = alloca i64
  %t6556 = alloca i64
  %t6558 = alloca i64
  %t6561 = alloca i64
  %t6562 = alloca i64
  %t6564 = alloca i64
  %t6567 = alloca i64
  %t6552 = alloca i64
  %r6538 = call i64 @tr_stats_wanted()
  store i64 %r6538, ptr %t6539
  %r6540 = load i64, ptr %t6539
  store i64 %r6540, ptr %t6541
  %r6542 = load i64, ptr %t6541
  store i64 %r6542, ptr %t6543
  store i64 0, ptr %t6544
  %r6545 = load i64, ptr %t6543
  %r6546 = load i64, ptr %t6544
  %r6547 = icmp ne i64 %r6545, %r6546
  %r6548 = zext i1 %r6547 to i64
  store i64 %r6548, ptr %t6549
  %r6550 = load i64, ptr %t6549
  %r6551 = icmp ne i64 %r6550, 0
  store i64 zeroinitializer, ptr %t6552
  br i1 %r6551, label %L6553, label %L6555
L6553:
  store i64 13, ptr %t6556
  %r6557 = load i64, ptr %t6556
  store i64 1, ptr %t6558
  %r6559 = load i64, ptr %t6558
  %r6560 = call i64 @rt_set_st(i64 %r6557,i64 %r6559)
  store i64 %r6560, ptr %t6561
  store i64 3, ptr %t6562
  %r6563 = load i64, ptr %t6562
  store i64 1, ptr %t6564
  %r6565 = load i64, ptr %t6564
  %r6566 = call i64 @rt_set_shared(i64 %r6563,i64 %r6565)
  store i64 %r6566, ptr %t6567
  call void @tr_at_exit()
  store i64 0, ptr %t6552
  br label %L6555
L6555:
  %r6568 = load i64, ptr %t6552
  ret i64 %r6568
}
define i64 @rt_set_stats(i64 %a144) {
entry:
  %t6569 = alloca i64
  %t6570 = alloca i64
  %t6573 = alloca i64
  %t6576 = alloca i64
  store i64 %a144, ptr %t6569
  store i64 13, ptr %t6570
  %r6571 = load i64, ptr %t6570
  %r6572 = load i64, ptr %t6569
  store i64 %r6572, ptr %t6573
  %r6574 = load i64, ptr %t6573
  %r6575 = call i64 @rt_set_st(i64 %r6571,i64 %r6574)
  store i64 %r6575, ptr %t6576
  ret i64 0
}
define i64 @rt_runtime_finish() {
entry:
  %t6577 = alloca i64
  %t6580 = alloca i64
  %t6581 = alloca i64
  %t6586 = alloca i64
  %t6589 = alloca i64
  %t6595 = alloca i64
  %t6596 = alloca i64
  %t6599 = alloca i64
  %t6602 = alloca i64
  %t6604 = alloca i64
  %t6605 = alloca i64
  %t6608 = alloca i64
  %t6611 = alloca i64
  %t6613 = alloca i64
  %t6614 = alloca i64
  %t6617 = alloca i64
  %t6620 = alloca i64
  %t6622 = alloca i64
  %t6623 = alloca i64
  %t6626 = alloca i64
  %t6629 = alloca i64
  %t6631 = alloca i64
  %t6632 = alloca i64
  %t6635 = alloca i64
  %t6638 = alloca i64
  %t6639 = alloca i64
  %t6642 = alloca i64
  store i64 13, ptr %t6577
  %r6578 = load i64, ptr %t6577
  %r6579 = call i64 @rt_st(i64 %r6578)
  store i64 %r6579, ptr %t6580
  store i64 0, ptr %t6581
  %r6582 = load i64, ptr %t6580
  %r6583 = load i64, ptr %t6581
  %r6584 = icmp eq i64 %r6582, %r6583
  %r6585 = zext i1 %r6584 to i64
  store i64 %r6585, ptr %t6586
  %r6587 = load i64, ptr %t6586
  %r6588 = icmp ne i64 %r6587, 0
  store i64 zeroinitializer, ptr %t6589
  br i1 %r6588, label %L6590, label %L6592
L6590:
  ret i64 0
L6593:
  store i64 0, ptr %t6589
  br label %L6592
L6592:
  %r6594 = call i64 @rt_m_stats_a()
  store i64 %r6594, ptr %t6595
  store i64 4, ptr %t6596
  %r6597 = load i64, ptr %t6596
  %r6598 = call i64 @rt_st(i64 %r6597)
  store i64 %r6598, ptr %t6599
  %r6600 = load i64, ptr %t6599
  %r6601 = call i64 @rt_err_int(i64 %r6600)
  store i64 %r6601, ptr %t6602
  %r6603 = call i64 @rt_m_stats_b()
  store i64 %r6603, ptr %t6604
  store i64 9, ptr %t6605
  %r6606 = load i64, ptr %t6605
  %r6607 = call i64 @rt_st(i64 %r6606)
  store i64 %r6607, ptr %t6608
  %r6609 = load i64, ptr %t6608
  %r6610 = call i64 @rt_err_int(i64 %r6609)
  store i64 %r6610, ptr %t6611
  %r6612 = call i64 @rt_m_stats_c()
  store i64 %r6612, ptr %t6613
  store i64 10, ptr %t6614
  %r6615 = load i64, ptr %t6614
  %r6616 = call i64 @rt_st(i64 %r6615)
  store i64 %r6616, ptr %t6617
  %r6618 = load i64, ptr %t6617
  %r6619 = call i64 @rt_err_int(i64 %r6618)
  store i64 %r6619, ptr %t6620
  %r6621 = call i64 @rt_m_stats_d()
  store i64 %r6621, ptr %t6622
  store i64 1, ptr %t6623
  %r6624 = load i64, ptr %t6623
  %r6625 = call i64 @rt_st(i64 %r6624)
  store i64 %r6625, ptr %t6626
  %r6627 = load i64, ptr %t6626
  %r6628 = call i64 @rt_err_int(i64 %r6627)
  store i64 %r6628, ptr %t6629
  %r6630 = call i64 @rt_m_stats_b()
  store i64 %r6630, ptr %t6631
  store i64 6, ptr %t6632
  %r6633 = load i64, ptr %t6632
  %r6634 = call i64 @rt_st(i64 %r6633)
  store i64 %r6634, ptr %t6635
  %r6636 = load i64, ptr %t6635
  %r6637 = call i64 @rt_err_int(i64 %r6636)
  store i64 %r6637, ptr %t6638
  store i64 10, ptr %t6639
  %r6640 = load i64, ptr %t6639
  %r6641 = call i64 @rt_err(i64 %r6640)
  store i64 %r6641, ptr %t6642
  ret i64 0
}
define i64 @rt_m_task_args() {
entry:
  %t6643 = alloca i64
  %t6646 = alloca i64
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
  store i64 105, ptr %t6643
  %r6644 = load i64, ptr %t6643
  %r6645 = call i64 @rt_err(i64 %r6644)
  store i64 %r6645, ptr %t6646
  store i64 110, ptr %t6647
  %r6648 = load i64, ptr %t6647
  %r6649 = call i64 @rt_err(i64 %r6648)
  store i64 %r6649, ptr %t6650
  store i64 118, ptr %t6651
  %r6652 = load i64, ptr %t6651
  %r6653 = call i64 @rt_err(i64 %r6652)
  store i64 %r6653, ptr %t6654
  store i64 97, ptr %t6655
  %r6656 = load i64, ptr %t6655
  %r6657 = call i64 @rt_err(i64 %r6656)
  store i64 %r6657, ptr %t6658
  store i64 108, ptr %t6659
  %r6660 = load i64, ptr %t6659
  %r6661 = call i64 @rt_err(i64 %r6660)
  store i64 %r6661, ptr %t6662
  store i64 105, ptr %t6663
  %r6664 = load i64, ptr %t6663
  %r6665 = call i64 @rt_err(i64 %r6664)
  store i64 %r6665, ptr %t6666
  store i64 100, ptr %t6667
  %r6668 = load i64, ptr %t6667
  %r6669 = call i64 @rt_err(i64 %r6668)
  store i64 %r6669, ptr %t6670
  store i64 32, ptr %t6671
  %r6672 = load i64, ptr %t6671
  %r6673 = call i64 @rt_err(i64 %r6672)
  store i64 %r6673, ptr %t6674
  store i64 116, ptr %t6675
  %r6676 = load i64, ptr %t6675
  %r6677 = call i64 @rt_err(i64 %r6676)
  store i64 %r6677, ptr %t6678
  store i64 97, ptr %t6679
  %r6680 = load i64, ptr %t6679
  %r6681 = call i64 @rt_err(i64 %r6680)
  store i64 %r6681, ptr %t6682
  store i64 115, ptr %t6683
  %r6684 = load i64, ptr %t6683
  %r6685 = call i64 @rt_err(i64 %r6684)
  store i64 %r6685, ptr %t6686
  store i64 107, ptr %t6687
  %r6688 = load i64, ptr %t6687
  %r6689 = call i64 @rt_err(i64 %r6688)
  store i64 %r6689, ptr %t6690
  store i64 32, ptr %t6691
  %r6692 = load i64, ptr %t6691
  %r6693 = call i64 @rt_err(i64 %r6692)
  store i64 %r6693, ptr %t6694
  store i64 97, ptr %t6695
  %r6696 = load i64, ptr %t6695
  %r6697 = call i64 @rt_err(i64 %r6696)
  store i64 %r6697, ptr %t6698
  store i64 114, ptr %t6699
  %r6700 = load i64, ptr %t6699
  %r6701 = call i64 @rt_err(i64 %r6700)
  store i64 %r6701, ptr %t6702
  store i64 103, ptr %t6703
  %r6704 = load i64, ptr %t6703
  %r6705 = call i64 @rt_err(i64 %r6704)
  store i64 %r6705, ptr %t6706
  store i64 117, ptr %t6707
  %r6708 = load i64, ptr %t6707
  %r6709 = call i64 @rt_err(i64 %r6708)
  store i64 %r6709, ptr %t6710
  store i64 109, ptr %t6711
  %r6712 = load i64, ptr %t6711
  %r6713 = call i64 @rt_err(i64 %r6712)
  store i64 %r6713, ptr %t6714
  store i64 101, ptr %t6715
  %r6716 = load i64, ptr %t6715
  %r6717 = call i64 @rt_err(i64 %r6716)
  store i64 %r6717, ptr %t6718
  store i64 110, ptr %t6719
  %r6720 = load i64, ptr %t6719
  %r6721 = call i64 @rt_err(i64 %r6720)
  store i64 %r6721, ptr %t6722
  store i64 116, ptr %t6723
  %r6724 = load i64, ptr %t6723
  %r6725 = call i64 @rt_err(i64 %r6724)
  store i64 %r6725, ptr %t6726
  store i64 32, ptr %t6727
  %r6728 = load i64, ptr %t6727
  %r6729 = call i64 @rt_err(i64 %r6728)
  store i64 %r6729, ptr %t6730
  store i64 97, ptr %t6731
  %r6732 = load i64, ptr %t6731
  %r6733 = call i64 @rt_err(i64 %r6732)
  store i64 %r6733, ptr %t6734
  store i64 114, ptr %t6735
  %r6736 = load i64, ptr %t6735
  %r6737 = call i64 @rt_err(i64 %r6736)
  store i64 %r6737, ptr %t6738
  store i64 114, ptr %t6739
  %r6740 = load i64, ptr %t6739
  %r6741 = call i64 @rt_err(i64 %r6740)
  store i64 %r6741, ptr %t6742
  store i64 97, ptr %t6743
  %r6744 = load i64, ptr %t6743
  %r6745 = call i64 @rt_err(i64 %r6744)
  store i64 %r6745, ptr %t6746
  store i64 121, ptr %t6747
  %r6748 = load i64, ptr %t6747
  %r6749 = call i64 @rt_err(i64 %r6748)
  store i64 %r6749, ptr %t6750
  ret i64 0
}
define i64 @rt_m_task_alloc() {
entry:
  %t6751 = alloca i64
  %t6754 = alloca i64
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
  store i64 116, ptr %t6751
  %r6752 = load i64, ptr %t6751
  %r6753 = call i64 @rt_err(i64 %r6752)
  store i64 %r6753, ptr %t6754
  store i64 97, ptr %t6755
  %r6756 = load i64, ptr %t6755
  %r6757 = call i64 @rt_err(i64 %r6756)
  store i64 %r6757, ptr %t6758
  store i64 115, ptr %t6759
  %r6760 = load i64, ptr %t6759
  %r6761 = call i64 @rt_err(i64 %r6760)
  store i64 %r6761, ptr %t6762
  store i64 107, ptr %t6763
  %r6764 = load i64, ptr %t6763
  %r6765 = call i64 @rt_err(i64 %r6764)
  store i64 %r6765, ptr %t6766
  store i64 32, ptr %t6767
  %r6768 = load i64, ptr %t6767
  %r6769 = call i64 @rt_err(i64 %r6768)
  store i64 %r6769, ptr %t6770
  store i64 97, ptr %t6771
  %r6772 = load i64, ptr %t6771
  %r6773 = call i64 @rt_err(i64 %r6772)
  store i64 %r6773, ptr %t6774
  store i64 108, ptr %t6775
  %r6776 = load i64, ptr %t6775
  %r6777 = call i64 @rt_err(i64 %r6776)
  store i64 %r6777, ptr %t6778
  store i64 108, ptr %t6779
  %r6780 = load i64, ptr %t6779
  %r6781 = call i64 @rt_err(i64 %r6780)
  store i64 %r6781, ptr %t6782
  store i64 111, ptr %t6783
  %r6784 = load i64, ptr %t6783
  %r6785 = call i64 @rt_err(i64 %r6784)
  store i64 %r6785, ptr %t6786
  store i64 99, ptr %t6787
  %r6788 = load i64, ptr %t6787
  %r6789 = call i64 @rt_err(i64 %r6788)
  store i64 %r6789, ptr %t6790
  store i64 97, ptr %t6791
  %r6792 = load i64, ptr %t6791
  %r6793 = call i64 @rt_err(i64 %r6792)
  store i64 %r6793, ptr %t6794
  store i64 116, ptr %t6795
  %r6796 = load i64, ptr %t6795
  %r6797 = call i64 @rt_err(i64 %r6796)
  store i64 %r6797, ptr %t6798
  store i64 105, ptr %t6799
  %r6800 = load i64, ptr %t6799
  %r6801 = call i64 @rt_err(i64 %r6800)
  store i64 %r6801, ptr %t6802
  store i64 111, ptr %t6803
  %r6804 = load i64, ptr %t6803
  %r6805 = call i64 @rt_err(i64 %r6804)
  store i64 %r6805, ptr %t6806
  store i64 110, ptr %t6807
  %r6808 = load i64, ptr %t6807
  %r6809 = call i64 @rt_err(i64 %r6808)
  store i64 %r6809, ptr %t6810
  store i64 32, ptr %t6811
  %r6812 = load i64, ptr %t6811
  %r6813 = call i64 @rt_err(i64 %r6812)
  store i64 %r6813, ptr %t6814
  store i64 102, ptr %t6815
  %r6816 = load i64, ptr %t6815
  %r6817 = call i64 @rt_err(i64 %r6816)
  store i64 %r6817, ptr %t6818
  store i64 97, ptr %t6819
  %r6820 = load i64, ptr %t6819
  %r6821 = call i64 @rt_err(i64 %r6820)
  store i64 %r6821, ptr %t6822
  store i64 105, ptr %t6823
  %r6824 = load i64, ptr %t6823
  %r6825 = call i64 @rt_err(i64 %r6824)
  store i64 %r6825, ptr %t6826
  store i64 108, ptr %t6827
  %r6828 = load i64, ptr %t6827
  %r6829 = call i64 @rt_err(i64 %r6828)
  store i64 %r6829, ptr %t6830
  store i64 101, ptr %t6831
  %r6832 = load i64, ptr %t6831
  %r6833 = call i64 @rt_err(i64 %r6832)
  store i64 %r6833, ptr %t6834
  store i64 100, ptr %t6835
  %r6836 = load i64, ptr %t6835
  %r6837 = call i64 @rt_err(i64 %r6836)
  store i64 %r6837, ptr %t6838
  ret i64 0
}
define i64 @rt_m_task_input() {
entry:
  %t6839 = alloca i64
  %t6842 = alloca i64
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
  store i64 116, ptr %t6839
  %r6840 = load i64, ptr %t6839
  %r6841 = call i64 @rt_err(i64 %r6840)
  store i64 %r6841, ptr %t6842
  store i64 97, ptr %t6843
  %r6844 = load i64, ptr %t6843
  %r6845 = call i64 @rt_err(i64 %r6844)
  store i64 %r6845, ptr %t6846
  store i64 115, ptr %t6847
  %r6848 = load i64, ptr %t6847
  %r6849 = call i64 @rt_err(i64 %r6848)
  store i64 %r6849, ptr %t6850
  store i64 107, ptr %t6851
  %r6852 = load i64, ptr %t6851
  %r6853 = call i64 @rt_err(i64 %r6852)
  store i64 %r6853, ptr %t6854
  store i64 32, ptr %t6855
  %r6856 = load i64, ptr %t6855
  %r6857 = call i64 @rt_err(i64 %r6856)
  store i64 %r6857, ptr %t6858
  store i64 97, ptr %t6859
  %r6860 = load i64, ptr %t6859
  %r6861 = call i64 @rt_err(i64 %r6860)
  store i64 %r6861, ptr %t6862
  store i64 114, ptr %t6863
  %r6864 = load i64, ptr %t6863
  %r6865 = call i64 @rt_err(i64 %r6864)
  store i64 %r6865, ptr %t6866
  store i64 103, ptr %t6867
  %r6868 = load i64, ptr %t6867
  %r6869 = call i64 @rt_err(i64 %r6868)
  store i64 %r6869, ptr %t6870
  store i64 117, ptr %t6871
  %r6872 = load i64, ptr %t6871
  %r6873 = call i64 @rt_err(i64 %r6872)
  store i64 %r6873, ptr %t6874
  store i64 109, ptr %t6875
  %r6876 = load i64, ptr %t6875
  %r6877 = call i64 @rt_err(i64 %r6876)
  store i64 %r6877, ptr %t6878
  store i64 101, ptr %t6879
  %r6880 = load i64, ptr %t6879
  %r6881 = call i64 @rt_err(i64 %r6880)
  store i64 %r6881, ptr %t6882
  store i64 110, ptr %t6883
  %r6884 = load i64, ptr %t6883
  %r6885 = call i64 @rt_err(i64 %r6884)
  store i64 %r6885, ptr %t6886
  store i64 116, ptr %t6887
  %r6888 = load i64, ptr %t6887
  %r6889 = call i64 @rt_err(i64 %r6888)
  store i64 %r6889, ptr %t6890
  store i64 32, ptr %t6891
  %r6892 = load i64, ptr %t6891
  %r6893 = call i64 @rt_err(i64 %r6892)
  store i64 %r6893, ptr %t6894
  store i64 97, ptr %t6895
  %r6896 = load i64, ptr %t6895
  %r6897 = call i64 @rt_err(i64 %r6896)
  store i64 %r6897, ptr %t6898
  store i64 108, ptr %t6899
  %r6900 = load i64, ptr %t6899
  %r6901 = call i64 @rt_err(i64 %r6900)
  store i64 %r6901, ptr %t6902
  store i64 108, ptr %t6903
  %r6904 = load i64, ptr %t6903
  %r6905 = call i64 @rt_err(i64 %r6904)
  store i64 %r6905, ptr %t6906
  store i64 111, ptr %t6907
  %r6908 = load i64, ptr %t6907
  %r6909 = call i64 @rt_err(i64 %r6908)
  store i64 %r6909, ptr %t6910
  store i64 99, ptr %t6911
  %r6912 = load i64, ptr %t6911
  %r6913 = call i64 @rt_err(i64 %r6912)
  store i64 %r6913, ptr %t6914
  store i64 97, ptr %t6915
  %r6916 = load i64, ptr %t6915
  %r6917 = call i64 @rt_err(i64 %r6916)
  store i64 %r6917, ptr %t6918
  store i64 116, ptr %t6919
  %r6920 = load i64, ptr %t6919
  %r6921 = call i64 @rt_err(i64 %r6920)
  store i64 %r6921, ptr %t6922
  store i64 105, ptr %t6923
  %r6924 = load i64, ptr %t6923
  %r6925 = call i64 @rt_err(i64 %r6924)
  store i64 %r6925, ptr %t6926
  store i64 111, ptr %t6927
  %r6928 = load i64, ptr %t6927
  %r6929 = call i64 @rt_err(i64 %r6928)
  store i64 %r6929, ptr %t6930
  store i64 110, ptr %t6931
  %r6932 = load i64, ptr %t6931
  %r6933 = call i64 @rt_err(i64 %r6932)
  store i64 %r6933, ptr %t6934
  store i64 32, ptr %t6935
  %r6936 = load i64, ptr %t6935
  %r6937 = call i64 @rt_err(i64 %r6936)
  store i64 %r6937, ptr %t6938
  store i64 102, ptr %t6939
  %r6940 = load i64, ptr %t6939
  %r6941 = call i64 @rt_err(i64 %r6940)
  store i64 %r6941, ptr %t6942
  store i64 97, ptr %t6943
  %r6944 = load i64, ptr %t6943
  %r6945 = call i64 @rt_err(i64 %r6944)
  store i64 %r6945, ptr %t6946
  store i64 105, ptr %t6947
  %r6948 = load i64, ptr %t6947
  %r6949 = call i64 @rt_err(i64 %r6948)
  store i64 %r6949, ptr %t6950
  store i64 108, ptr %t6951
  %r6952 = load i64, ptr %t6951
  %r6953 = call i64 @rt_err(i64 %r6952)
  store i64 %r6953, ptr %t6954
  store i64 101, ptr %t6955
  %r6956 = load i64, ptr %t6955
  %r6957 = call i64 @rt_err(i64 %r6956)
  store i64 %r6957, ptr %t6958
  store i64 100, ptr %t6959
  %r6960 = load i64, ptr %t6959
  %r6961 = call i64 @rt_err(i64 %r6960)
  store i64 %r6961, ptr %t6962
  ret i64 0
}
define i64 @rt_m_task_start() {
entry:
  %t6963 = alloca i64
  %t6966 = alloca i64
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
  store i64 119, ptr %t6963
  %r6964 = load i64, ptr %t6963
  %r6965 = call i64 @rt_err(i64 %r6964)
  store i64 %r6965, ptr %t6966
  store i64 111, ptr %t6967
  %r6968 = load i64, ptr %t6967
  %r6969 = call i64 @rt_err(i64 %r6968)
  store i64 %r6969, ptr %t6970
  store i64 114, ptr %t6971
  %r6972 = load i64, ptr %t6971
  %r6973 = call i64 @rt_err(i64 %r6972)
  store i64 %r6973, ptr %t6974
  store i64 107, ptr %t6975
  %r6976 = load i64, ptr %t6975
  %r6977 = call i64 @rt_err(i64 %r6976)
  store i64 %r6977, ptr %t6978
  store i64 101, ptr %t6979
  %r6980 = load i64, ptr %t6979
  %r6981 = call i64 @rt_err(i64 %r6980)
  store i64 %r6981, ptr %t6982
  store i64 114, ptr %t6983
  %r6984 = load i64, ptr %t6983
  %r6985 = call i64 @rt_err(i64 %r6984)
  store i64 %r6985, ptr %t6986
  store i64 32, ptr %t6987
  %r6988 = load i64, ptr %t6987
  %r6989 = call i64 @rt_err(i64 %r6988)
  store i64 %r6989, ptr %t6990
  store i64 99, ptr %t6991
  %r6992 = load i64, ptr %t6991
  %r6993 = call i64 @rt_err(i64 %r6992)
  store i64 %r6993, ptr %t6994
  store i64 114, ptr %t6995
  %r6996 = load i64, ptr %t6995
  %r6997 = call i64 @rt_err(i64 %r6996)
  store i64 %r6997, ptr %t6998
  store i64 101, ptr %t6999
  %r7000 = load i64, ptr %t6999
  %r7001 = call i64 @rt_err(i64 %r7000)
  store i64 %r7001, ptr %t7002
  store i64 97, ptr %t7003
  %r7004 = load i64, ptr %t7003
  %r7005 = call i64 @rt_err(i64 %r7004)
  store i64 %r7005, ptr %t7006
  store i64 116, ptr %t7007
  %r7008 = load i64, ptr %t7007
  %r7009 = call i64 @rt_err(i64 %r7008)
  store i64 %r7009, ptr %t7010
  store i64 105, ptr %t7011
  %r7012 = load i64, ptr %t7011
  %r7013 = call i64 @rt_err(i64 %r7012)
  store i64 %r7013, ptr %t7014
  store i64 111, ptr %t7015
  %r7016 = load i64, ptr %t7015
  %r7017 = call i64 @rt_err(i64 %r7016)
  store i64 %r7017, ptr %t7018
  store i64 110, ptr %t7019
  %r7020 = load i64, ptr %t7019
  %r7021 = call i64 @rt_err(i64 %r7020)
  store i64 %r7021, ptr %t7022
  store i64 32, ptr %t7023
  %r7024 = load i64, ptr %t7023
  %r7025 = call i64 @rt_err(i64 %r7024)
  store i64 %r7025, ptr %t7026
  store i64 102, ptr %t7027
  %r7028 = load i64, ptr %t7027
  %r7029 = call i64 @rt_err(i64 %r7028)
  store i64 %r7029, ptr %t7030
  store i64 97, ptr %t7031
  %r7032 = load i64, ptr %t7031
  %r7033 = call i64 @rt_err(i64 %r7032)
  store i64 %r7033, ptr %t7034
  store i64 105, ptr %t7035
  %r7036 = load i64, ptr %t7035
  %r7037 = call i64 @rt_err(i64 %r7036)
  store i64 %r7037, ptr %t7038
  store i64 108, ptr %t7039
  %r7040 = load i64, ptr %t7039
  %r7041 = call i64 @rt_err(i64 %r7040)
  store i64 %r7041, ptr %t7042
  store i64 101, ptr %t7043
  %r7044 = load i64, ptr %t7043
  %r7045 = call i64 @rt_err(i64 %r7044)
  store i64 %r7045, ptr %t7046
  store i64 100, ptr %t7047
  %r7048 = load i64, ptr %t7047
  %r7049 = call i64 @rt_err(i64 %r7048)
  store i64 %r7049, ptr %t7050
  ret i64 0
}
define i64 @rt_m_task_join() {
entry:
  %t7051 = alloca i64
  %t7054 = alloca i64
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
  store i64 106, ptr %t7051
  %r7052 = load i64, ptr %t7051
  %r7053 = call i64 @rt_err(i64 %r7052)
  store i64 %r7053, ptr %t7054
  store i64 111, ptr %t7055
  %r7056 = load i64, ptr %t7055
  %r7057 = call i64 @rt_err(i64 %r7056)
  store i64 %r7057, ptr %t7058
  store i64 105, ptr %t7059
  %r7060 = load i64, ptr %t7059
  %r7061 = call i64 @rt_err(i64 %r7060)
  store i64 %r7061, ptr %t7062
  store i64 110, ptr %t7063
  %r7064 = load i64, ptr %t7063
  %r7065 = call i64 @rt_err(i64 %r7064)
  store i64 %r7065, ptr %t7066
  store i64 32, ptr %t7067
  %r7068 = load i64, ptr %t7067
  %r7069 = call i64 @rt_err(i64 %r7068)
  store i64 %r7069, ptr %t7070
  store i64 102, ptr %t7071
  %r7072 = load i64, ptr %t7071
  %r7073 = call i64 @rt_err(i64 %r7072)
  store i64 %r7073, ptr %t7074
  store i64 97, ptr %t7075
  %r7076 = load i64, ptr %t7075
  %r7077 = call i64 @rt_err(i64 %r7076)
  store i64 %r7077, ptr %t7078
  store i64 105, ptr %t7079
  %r7080 = load i64, ptr %t7079
  %r7081 = call i64 @rt_err(i64 %r7080)
  store i64 %r7081, ptr %t7082
  store i64 108, ptr %t7083
  %r7084 = load i64, ptr %t7083
  %r7085 = call i64 @rt_err(i64 %r7084)
  store i64 %r7085, ptr %t7086
  store i64 101, ptr %t7087
  %r7088 = load i64, ptr %t7087
  %r7089 = call i64 @rt_err(i64 %r7088)
  store i64 %r7089, ptr %t7090
  store i64 100, ptr %t7091
  %r7092 = load i64, ptr %t7091
  %r7093 = call i64 @rt_err(i64 %r7092)
  store i64 %r7093, ptr %t7094
  ret i64 0
}
define i64 @rt_m_sig_alloc() {
entry:
  %t7095 = alloca i64
  %t7098 = alloca i64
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
  store i64 115, ptr %t7095
  %r7096 = load i64, ptr %t7095
  %r7097 = call i64 @rt_err(i64 %r7096)
  store i64 %r7097, ptr %t7098
  store i64 105, ptr %t7099
  %r7100 = load i64, ptr %t7099
  %r7101 = call i64 @rt_err(i64 %r7100)
  store i64 %r7101, ptr %t7102
  store i64 103, ptr %t7103
  %r7104 = load i64, ptr %t7103
  %r7105 = call i64 @rt_err(i64 %r7104)
  store i64 %r7105, ptr %t7106
  store i64 110, ptr %t7107
  %r7108 = load i64, ptr %t7107
  %r7109 = call i64 @rt_err(i64 %r7108)
  store i64 %r7109, ptr %t7110
  store i64 97, ptr %t7111
  %r7112 = load i64, ptr %t7111
  %r7113 = call i64 @rt_err(i64 %r7112)
  store i64 %r7113, ptr %t7114
  store i64 108, ptr %t7115
  %r7116 = load i64, ptr %t7115
  %r7117 = call i64 @rt_err(i64 %r7116)
  store i64 %r7117, ptr %t7118
  store i64 32, ptr %t7119
  %r7120 = load i64, ptr %t7119
  %r7121 = call i64 @rt_err(i64 %r7120)
  store i64 %r7121, ptr %t7122
  store i64 97, ptr %t7123
  %r7124 = load i64, ptr %t7123
  %r7125 = call i64 @rt_err(i64 %r7124)
  store i64 %r7125, ptr %t7126
  store i64 108, ptr %t7127
  %r7128 = load i64, ptr %t7127
  %r7129 = call i64 @rt_err(i64 %r7128)
  store i64 %r7129, ptr %t7130
  store i64 108, ptr %t7131
  %r7132 = load i64, ptr %t7131
  %r7133 = call i64 @rt_err(i64 %r7132)
  store i64 %r7133, ptr %t7134
  store i64 111, ptr %t7135
  %r7136 = load i64, ptr %t7135
  %r7137 = call i64 @rt_err(i64 %r7136)
  store i64 %r7137, ptr %t7138
  store i64 99, ptr %t7139
  %r7140 = load i64, ptr %t7139
  %r7141 = call i64 @rt_err(i64 %r7140)
  store i64 %r7141, ptr %t7142
  store i64 97, ptr %t7143
  %r7144 = load i64, ptr %t7143
  %r7145 = call i64 @rt_err(i64 %r7144)
  store i64 %r7145, ptr %t7146
  store i64 116, ptr %t7147
  %r7148 = load i64, ptr %t7147
  %r7149 = call i64 @rt_err(i64 %r7148)
  store i64 %r7149, ptr %t7150
  store i64 105, ptr %t7151
  %r7152 = load i64, ptr %t7151
  %r7153 = call i64 @rt_err(i64 %r7152)
  store i64 %r7153, ptr %t7154
  store i64 111, ptr %t7155
  %r7156 = load i64, ptr %t7155
  %r7157 = call i64 @rt_err(i64 %r7156)
  store i64 %r7157, ptr %t7158
  store i64 110, ptr %t7159
  %r7160 = load i64, ptr %t7159
  %r7161 = call i64 @rt_err(i64 %r7160)
  store i64 %r7161, ptr %t7162
  store i64 32, ptr %t7163
  %r7164 = load i64, ptr %t7163
  %r7165 = call i64 @rt_err(i64 %r7164)
  store i64 %r7165, ptr %t7166
  store i64 102, ptr %t7167
  %r7168 = load i64, ptr %t7167
  %r7169 = call i64 @rt_err(i64 %r7168)
  store i64 %r7169, ptr %t7170
  store i64 97, ptr %t7171
  %r7172 = load i64, ptr %t7171
  %r7173 = call i64 @rt_err(i64 %r7172)
  store i64 %r7173, ptr %t7174
  store i64 105, ptr %t7175
  %r7176 = load i64, ptr %t7175
  %r7177 = call i64 @rt_err(i64 %r7176)
  store i64 %r7177, ptr %t7178
  store i64 108, ptr %t7179
  %r7180 = load i64, ptr %t7179
  %r7181 = call i64 @rt_err(i64 %r7180)
  store i64 %r7181, ptr %t7182
  store i64 101, ptr %t7183
  %r7184 = load i64, ptr %t7183
  %r7185 = call i64 @rt_err(i64 %r7184)
  store i64 %r7185, ptr %t7186
  store i64 100, ptr %t7187
  %r7188 = load i64, ptr %t7187
  %r7189 = call i64 @rt_err(i64 %r7188)
  store i64 %r7189, ptr %t7190
  ret i64 0
}
define i64 @rt_m_sig_wait() {
entry:
  %t7191 = alloca i64
  %t7194 = alloca i64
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
  store i64 115, ptr %t7191
  %r7192 = load i64, ptr %t7191
  %r7193 = call i64 @rt_err(i64 %r7192)
  store i64 %r7193, ptr %t7194
  store i64 105, ptr %t7195
  %r7196 = load i64, ptr %t7195
  %r7197 = call i64 @rt_err(i64 %r7196)
  store i64 %r7197, ptr %t7198
  store i64 103, ptr %t7199
  %r7200 = load i64, ptr %t7199
  %r7201 = call i64 @rt_err(i64 %r7200)
  store i64 %r7201, ptr %t7202
  store i64 110, ptr %t7203
  %r7204 = load i64, ptr %t7203
  %r7205 = call i64 @rt_err(i64 %r7204)
  store i64 %r7205, ptr %t7206
  store i64 97, ptr %t7207
  %r7208 = load i64, ptr %t7207
  %r7209 = call i64 @rt_err(i64 %r7208)
  store i64 %r7209, ptr %t7210
  store i64 108, ptr %t7211
  %r7212 = load i64, ptr %t7211
  %r7213 = call i64 @rt_err(i64 %r7212)
  store i64 %r7213, ptr %t7214
  store i64 32, ptr %t7215
  %r7216 = load i64, ptr %t7215
  %r7217 = call i64 @rt_err(i64 %r7216)
  store i64 %r7217, ptr %t7218
  store i64 119, ptr %t7219
  %r7220 = load i64, ptr %t7219
  %r7221 = call i64 @rt_err(i64 %r7220)
  store i64 %r7221, ptr %t7222
  store i64 97, ptr %t7223
  %r7224 = load i64, ptr %t7223
  %r7225 = call i64 @rt_err(i64 %r7224)
  store i64 %r7225, ptr %t7226
  store i64 105, ptr %t7227
  %r7228 = load i64, ptr %t7227
  %r7229 = call i64 @rt_err(i64 %r7228)
  store i64 %r7229, ptr %t7230
  store i64 116, ptr %t7231
  %r7232 = load i64, ptr %t7231
  %r7233 = call i64 @rt_err(i64 %r7232)
  store i64 %r7233, ptr %t7234
  store i64 32, ptr %t7235
  %r7236 = load i64, ptr %t7235
  %r7237 = call i64 @rt_err(i64 %r7236)
  store i64 %r7237, ptr %t7238
  store i64 102, ptr %t7239
  %r7240 = load i64, ptr %t7239
  %r7241 = call i64 @rt_err(i64 %r7240)
  store i64 %r7241, ptr %t7242
  store i64 97, ptr %t7243
  %r7244 = load i64, ptr %t7243
  %r7245 = call i64 @rt_err(i64 %r7244)
  store i64 %r7245, ptr %t7246
  store i64 105, ptr %t7247
  %r7248 = load i64, ptr %t7247
  %r7249 = call i64 @rt_err(i64 %r7248)
  store i64 %r7249, ptr %t7250
  store i64 108, ptr %t7251
  %r7252 = load i64, ptr %t7251
  %r7253 = call i64 @rt_err(i64 %r7252)
  store i64 %r7253, ptr %t7254
  store i64 101, ptr %t7255
  %r7256 = load i64, ptr %t7255
  %r7257 = call i64 @rt_err(i64 %r7256)
  store i64 %r7257, ptr %t7258
  store i64 100, ptr %t7259
  %r7260 = load i64, ptr %t7259
  %r7261 = call i64 @rt_err(i64 %r7260)
  store i64 %r7261, ptr %t7262
  ret i64 0
}
define i64 @rt_m_task_leak() {
entry:
  %t7263 = alloca i64
  %t7266 = alloca i64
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
  store i64 116, ptr %t7263
  %r7264 = load i64, ptr %t7263
  %r7265 = call i64 @rt_err(i64 %r7264)
  store i64 %r7265, ptr %t7266
  store i64 114, ptr %t7267
  %r7268 = load i64, ptr %t7267
  %r7269 = call i64 @rt_err(i64 %r7268)
  store i64 %r7269, ptr %t7270
  store i64 97, ptr %t7271
  %r7272 = load i64, ptr %t7271
  %r7273 = call i64 @rt_err(i64 %r7272)
  store i64 %r7273, ptr %t7274
  store i64 105, ptr %t7275
  %r7276 = load i64, ptr %t7275
  %r7277 = call i64 @rt_err(i64 %r7276)
  store i64 %r7277, ptr %t7278
  store i64 110, ptr %t7279
  %r7280 = load i64, ptr %t7279
  %r7281 = call i64 @rt_err(i64 %r7280)
  store i64 %r7281, ptr %t7282
  store i64 45, ptr %t7283
  %r7284 = load i64, ptr %t7283
  %r7285 = call i64 @rt_err(i64 %r7284)
  store i64 %r7285, ptr %t7286
  store i64 115, ptr %t7287
  %r7288 = load i64, ptr %t7287
  %r7289 = call i64 @rt_err(i64 %r7288)
  store i64 %r7289, ptr %t7290
  store i64 116, ptr %t7291
  %r7292 = load i64, ptr %t7291
  %r7293 = call i64 @rt_err(i64 %r7292)
  store i64 %r7293, ptr %t7294
  store i64 97, ptr %t7295
  %r7296 = load i64, ptr %t7295
  %r7297 = call i64 @rt_err(i64 %r7296)
  store i64 %r7297, ptr %t7298
  store i64 116, ptr %t7299
  %r7300 = load i64, ptr %t7299
  %r7301 = call i64 @rt_err(i64 %r7300)
  store i64 %r7301, ptr %t7302
  store i64 115, ptr %t7303
  %r7304 = load i64, ptr %t7303
  %r7305 = call i64 @rt_err(i64 %r7304)
  store i64 %r7305, ptr %t7306
  store i64 58, ptr %t7307
  %r7308 = load i64, ptr %t7307
  %r7309 = call i64 @rt_err(i64 %r7308)
  store i64 %r7309, ptr %t7310
  store i64 32, ptr %t7311
  %r7312 = load i64, ptr %t7311
  %r7313 = call i64 @rt_err(i64 %r7312)
  store i64 %r7313, ptr %t7314
  store i64 116, ptr %t7315
  %r7316 = load i64, ptr %t7315
  %r7317 = call i64 @rt_err(i64 %r7316)
  store i64 %r7317, ptr %t7318
  store i64 97, ptr %t7319
  %r7320 = load i64, ptr %t7319
  %r7321 = call i64 @rt_err(i64 %r7320)
  store i64 %r7321, ptr %t7322
  store i64 115, ptr %t7323
  %r7324 = load i64, ptr %t7323
  %r7325 = call i64 @rt_err(i64 %r7324)
  store i64 %r7325, ptr %t7326
  store i64 107, ptr %t7327
  %r7328 = load i64, ptr %t7327
  %r7329 = call i64 @rt_err(i64 %r7328)
  store i64 %r7329, ptr %t7330
  store i64 32, ptr %t7331
  %r7332 = load i64, ptr %t7331
  %r7333 = call i64 @rt_err(i64 %r7332)
  store i64 %r7333, ptr %t7334
  store i64 108, ptr %t7335
  %r7336 = load i64, ptr %t7335
  %r7337 = call i64 @rt_err(i64 %r7336)
  store i64 %r7337, ptr %t7338
  store i64 101, ptr %t7339
  %r7340 = load i64, ptr %t7339
  %r7341 = call i64 @rt_err(i64 %r7340)
  store i64 %r7341, ptr %t7342
  store i64 97, ptr %t7343
  %r7344 = load i64, ptr %t7343
  %r7345 = call i64 @rt_err(i64 %r7344)
  store i64 %r7345, ptr %t7346
  store i64 107, ptr %t7347
  %r7348 = load i64, ptr %t7347
  %r7349 = call i64 @rt_err(i64 %r7348)
  store i64 %r7349, ptr %t7350
  store i64 32, ptr %t7351
  %r7352 = load i64, ptr %t7351
  %r7353 = call i64 @rt_err(i64 %r7352)
  store i64 %r7353, ptr %t7354
  store i64 115, ptr %t7355
  %r7356 = load i64, ptr %t7355
  %r7357 = call i64 @rt_err(i64 %r7356)
  store i64 %r7357, ptr %t7358
  store i64 116, ptr %t7359
  %r7360 = load i64, ptr %t7359
  %r7361 = call i64 @rt_err(i64 %r7360)
  store i64 %r7361, ptr %t7362
  store i64 114, ptr %t7363
  %r7364 = load i64, ptr %t7363
  %r7365 = call i64 @rt_err(i64 %r7364)
  store i64 %r7365, ptr %t7366
  store i64 105, ptr %t7367
  %r7368 = load i64, ptr %t7367
  %r7369 = call i64 @rt_err(i64 %r7368)
  store i64 %r7369, ptr %t7370
  store i64 110, ptr %t7371
  %r7372 = load i64, ptr %t7371
  %r7373 = call i64 @rt_err(i64 %r7372)
  store i64 %r7373, ptr %t7374
  store i64 103, ptr %t7375
  %r7376 = load i64, ptr %t7375
  %r7377 = call i64 @rt_err(i64 %r7376)
  store i64 %r7377, ptr %t7378
  store i64 115, ptr %t7379
  %r7380 = load i64, ptr %t7379
  %r7381 = call i64 @rt_err(i64 %r7380)
  store i64 %r7381, ptr %t7382
  store i64 61, ptr %t7383
  %r7384 = load i64, ptr %t7383
  %r7385 = call i64 @rt_err(i64 %r7384)
  store i64 %r7385, ptr %t7386
  ret i64 0
}
define i64 @rt_task_fail() {
entry:
  %t7388 = alloca i64
  %r7387 = call i64 @rt_die()
  store i64 %r7387, ptr %t7388
  %r7389 = load i64, ptr %t7388
  ret i64 %r7389
}
define i64 @rt_shared(i64 %a145) {
entry:
  %t7390 = alloca i64
  %t7392 = alloca i64
  %t7394 = alloca i64
  %t7396 = alloca i64
  %t7398 = alloca i64
  %t7399 = alloca i64
  %t7403 = alloca i64
  %t7407 = alloca i64
  %t7410 = alloca i64
  store i64 %a145, ptr %t7390
  %r7391 = call i64 @tr_shared()
  store i64 %r7391, ptr %t7392
  %r7393 = load i64, ptr %t7392
  store i64 %r7393, ptr %t7394
  %r7395 = load i64, ptr %t7394
  store i64 %r7395, ptr %t7396
  %r7397 = load i64, ptr %t7390
  store i64 %r7397, ptr %t7398
  store i64 8, ptr %t7399
  %r7400 = load i64, ptr %t7398
  %r7401 = load i64, ptr %t7399
  %r7402 = call i64 @rt_wmul(i64 %r7400, i64 %r7401, i64 7)
  store i64 %r7402, ptr %t7403
  %r7404 = load i64, ptr %t7396
  %r7405 = load i64, ptr %t7403
  %r7406 = call i64 @rt_wadd(i64 %r7404, i64 %r7405, i64 7)
  store i64 %r7406, ptr %t7407
  %r7408 = load i64, ptr %t7407
  %r7409 = call i64 @rt_peek(i64 %r7408)
  store i64 %r7409, ptr %t7410
  %r7411 = load i64, ptr %t7410
  ret i64 %r7411
}
define i64 @rt_set_shared(i64 %a146,i64 %a147) {
entry:
  %t7412 = alloca i64
  %t7413 = alloca i64
  %t7415 = alloca i64
  %t7417 = alloca i64
  %t7419 = alloca i64
  %t7421 = alloca i64
  %t7422 = alloca i64
  %t7426 = alloca i64
  %t7430 = alloca i64
  %t7433 = alloca i64
  %t7436 = alloca i64
  store i64 %a146, ptr %t7412
  store i64 %a147, ptr %t7413
  %r7414 = call i64 @tr_shared()
  store i64 %r7414, ptr %t7415
  %r7416 = load i64, ptr %t7415
  store i64 %r7416, ptr %t7417
  %r7418 = load i64, ptr %t7417
  store i64 %r7418, ptr %t7419
  %r7420 = load i64, ptr %t7412
  store i64 %r7420, ptr %t7421
  store i64 8, ptr %t7422
  %r7423 = load i64, ptr %t7421
  %r7424 = load i64, ptr %t7422
  %r7425 = call i64 @rt_wmul(i64 %r7423, i64 %r7424, i64 7)
  store i64 %r7425, ptr %t7426
  %r7427 = load i64, ptr %t7419
  %r7428 = load i64, ptr %t7426
  %r7429 = call i64 @rt_wadd(i64 %r7427, i64 %r7428, i64 7)
  store i64 %r7429, ptr %t7430
  %r7431 = load i64, ptr %t7430
  %r7432 = load i64, ptr %t7413
  store i64 %r7432, ptr %t7433
  %r7434 = load i64, ptr %t7433
  %r7435 = call i64 @rt_poke(i64 %r7431,i64 %r7434)
  store i64 %r7435, ptr %t7436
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
  %t7437 = alloca i64
  %t7440 = alloca i64
  %t7441 = alloca i64
  %t7446 = alloca i64
  %t7453 = alloca i64
  %t7455 = alloca i64
  %t7458 = alloca i64
  %t7449 = alloca i64
  store i64 2, ptr %t7437
  %r7438 = load i64, ptr %t7437
  %r7439 = call i64 @rt_shared(i64 %r7438)
  store i64 %r7439, ptr %t7440
  store i64 0, ptr %t7441
  %r7442 = load i64, ptr %t7440
  %r7443 = load i64, ptr %t7441
  %r7444 = icmp eq i64 %r7442, %r7443
  %r7445 = zext i1 %r7444 to i64
  store i64 %r7445, ptr %t7446
  %r7447 = load i64, ptr %t7446
  %r7448 = icmp ne i64 %r7447, 0
  store i64 zeroinitializer, ptr %t7449
  br i1 %r7448, label %L7450, label %L7452
L7450:
  call void @tr_sync_init()
  store i64 2, ptr %t7453
  %r7454 = load i64, ptr %t7453
  store i64 1, ptr %t7455
  %r7456 = load i64, ptr %t7455
  %r7457 = call i64 @rt_set_shared(i64 %r7454,i64 %r7456)
  store i64 %r7457, ptr %t7458
  store i64 0, ptr %t7449
  br label %L7452
L7452:
  %r7459 = load i64, ptr %t7449
  ret i64 %r7459
}
define i64 @rt_task_spawn(i64 %a148,i64 %a149,i64 %a150) {
entry:
  %t7460 = alloca i64
  %t7461 = alloca i64
  %t7462 = alloca i64
  %t7464 = alloca i64
  %t7465 = alloca i64
  %t7470 = alloca i64
  %t7472 = alloca i64
  %t7478 = alloca i64
  %t7479 = alloca i64
  %t7484 = alloca i64
  %t7487 = alloca i64
  %t7493 = alloca i64
  %t7494 = alloca i64
  %t7499 = alloca i64
  %t7501 = alloca i64
  %t7507 = alloca i64
  %t7508 = alloca i64
  %t7513 = alloca i64
  %t7523 = alloca i64
  %t7525 = alloca i64
  %t7527 = alloca i64
  %t7518 = alloca i64
  %t7531 = alloca i64
  %t7532 = alloca i64
  %t7536 = alloca i64
  %t7538 = alloca i64
  %t7540 = alloca i64
  %t7541 = alloca i64
  %t7546 = alloca i64
  %t7554 = alloca i64
  %t7556 = alloca i64
  %t7558 = alloca i64
  %t7549 = alloca i64
  %t7562 = alloca i64
  %t7564 = alloca i64
  %t7567 = alloca i64
  %t7569 = alloca i64
  %t7570 = alloca i64
  %t7574 = alloca i64
  %t7576 = alloca i64
  %t7579 = alloca i64
  %t7581 = alloca i64
  %t7582 = alloca i64
  %t7586 = alloca i64
  %t7588 = alloca i64
  %t7591 = alloca i64
  %t7593 = alloca i64
  %t7594 = alloca i64
  %t7598 = alloca i64
  %t7600 = alloca i64
  %t7603 = alloca i64
  %t7605 = alloca i64
  %t7606 = alloca i64
  %t7610 = alloca i64
  %t7613 = alloca i64
  %t7616 = alloca i64
  %t7618 = alloca i64
  %t7619 = alloca i64
  %t7624 = alloca i64
  %t7632 = alloca i64
  %t7633 = alloca i64
  %t7637 = alloca i64
  %t7641 = alloca i64
  %t7643 = alloca i64
  %t7645 = alloca i64
  %t7646 = alloca i64
  %t7651 = alloca i64
  %t7659 = alloca i64
  %t7661 = alloca i64
  %t7663 = alloca i64
  %t7654 = alloca i64
  %t7667 = alloca i64
  %t7670 = alloca i64
  %t7673 = alloca i64
  %t7674 = alloca i64
  %t7678 = alloca i64
  %t7684 = alloca i64
  %t7686 = alloca i64
  %t7687 = alloca i64
  %t7691 = alloca i64
  %t7694 = alloca i64
  %t7697 = alloca i64
  %t7627 = alloca i64
  %t7699 = alloca i64
  %t7702 = alloca i64
  %t7707 = alloca i64
  %t7709 = alloca i64
  %t7711 = alloca i64
  %t7712 = alloca i64
  %t7717 = alloca i64
  %t7725 = alloca i64
  %t7727 = alloca i64
  %t7729 = alloca i64
  %t7720 = alloca i64
  %t7733 = alloca i64
  %t7736 = alloca i64
  %t7739 = alloca i64
  %t7741 = alloca i64
  store i64 %a148, ptr %t7460
  store i64 %a149, ptr %t7461
  store i64 %a150, ptr %t7462
  %r7463 = load i64, ptr %t7462
  store i64 %r7463, ptr %t7464
  store i64 0, ptr %t7465
  %r7466 = load i64, ptr %t7464
  %r7467 = load i64, ptr %t7465
  %r7468 = icmp slt i64 %r7466, %r7467
  %r7469 = zext i1 %r7468 to i64
  store i64 %r7469, ptr %t7470
  %r7471 = load i64, ptr %t7470
  store i64 %r7471, ptr %t7472
  %r7473 = load i64, ptr %t7472
  %r7474 = icmp ne i64 %r7473, 0
  br i1 %r7474, label %L7476, label %L7475
L7475:
  %r7477 = load i64, ptr %t7462
  store i64 %r7477, ptr %t7478
  store i64 64, ptr %t7479
  %r7480 = load i64, ptr %t7478
  %r7481 = load i64, ptr %t7479
  %r7482 = icmp sgt i64 %r7480, %r7481
  %r7483 = zext i1 %r7482 to i64
  store i64 %r7483, ptr %t7484
  %r7485 = load i64, ptr %t7484
  store i64 %r7485, ptr %t7472
  br label %L7476
L7476:
  %r7486 = load i64, ptr %t7472
  store i64 %r7486, ptr %t7487
  %r7488 = load i64, ptr %t7487
  %r7489 = icmp ne i64 %r7488, 0
  br i1 %r7489, label %L7491, label %L7490
L7490:
  %r7492 = load i64, ptr %t7462
  store i64 %r7492, ptr %t7493
  store i64 0, ptr %t7494
  %r7495 = load i64, ptr %t7493
  %r7496 = load i64, ptr %t7494
  %r7497 = icmp sgt i64 %r7495, %r7496
  %r7498 = zext i1 %r7497 to i64
  store i64 %r7498, ptr %t7499
  %r7500 = load i64, ptr %t7499
  store i64 %r7500, ptr %t7501
  %r7502 = load i64, ptr %t7501
  %r7503 = icmp ne i64 %r7502, 0
  br i1 %r7503, label %L7504, label %L7505
L7504:
  %r7506 = load i64, ptr %t7461
  store i64 %r7506, ptr %t7507
  store i64 0, ptr %t7508
  %r7509 = load i64, ptr %t7507
  %r7510 = load i64, ptr %t7508
  %r7511 = icmp eq i64 %r7509, %r7510
  %r7512 = zext i1 %r7511 to i64
  store i64 %r7512, ptr %t7513
  %r7514 = load i64, ptr %t7513
  store i64 %r7514, ptr %t7501
  br label %L7505
L7505:
  %r7515 = load i64, ptr %t7501
  store i64 %r7515, ptr %t7487
  br label %L7491
L7491:
  %r7516 = load i64, ptr %t7487
  %r7517 = icmp ne i64 %r7516, 0
  store i64 zeroinitializer, ptr %t7518
  br i1 %r7517, label %L7519, label %L7521
L7519:
  %r7522 = call i64 @rt_m_prefix()
  store i64 %r7522, ptr %t7523
  %r7524 = call i64 @rt_m_task_args()
  store i64 %r7524, ptr %t7525
  %r7526 = call i64 @rt_task_fail()
  store i64 %r7526, ptr %t7527
  %r7528 = load i64, ptr %t7527
  ret i64 %r7528
L7529:
  store i64 0, ptr %t7518
  br label %L7521
L7521:
  %r7530 = call i64 @rt_task_ready()
  store i64 %r7530, ptr %t7531
  store i64 40, ptr %t7532
  %r7533 = load i64, ptr %t7532
  %r7534 = load i64, ptr %t7532
  %r7535 = call i64 @malloc(i64 %r7534)
  store i64 %r7535, ptr %t7536
  %r7537 = load i64, ptr %t7536
  store i64 %r7537, ptr %t7538
  %r7539 = load i64, ptr %t7538
  store i64 %r7539, ptr %t7540
  store i64 0, ptr %t7541
  %r7542 = load i64, ptr %t7540
  %r7543 = load i64, ptr %t7541
  %r7544 = icmp eq i64 %r7542, %r7543
  %r7545 = zext i1 %r7544 to i64
  store i64 %r7545, ptr %t7546
  %r7547 = load i64, ptr %t7546
  %r7548 = icmp ne i64 %r7547, 0
  store i64 zeroinitializer, ptr %t7549
  br i1 %r7548, label %L7550, label %L7552
L7550:
  %r7553 = call i64 @rt_m_prefix()
  store i64 %r7553, ptr %t7554
  %r7555 = call i64 @rt_m_task_alloc()
  store i64 %r7555, ptr %t7556
  %r7557 = call i64 @rt_task_fail()
  store i64 %r7557, ptr %t7558
  %r7559 = load i64, ptr %t7558
  ret i64 %r7559
L7560:
  store i64 0, ptr %t7549
  br label %L7552
L7552:
  %r7561 = load i64, ptr %t7538
  store i64 %r7561, ptr %t7562
  %r7563 = load i64, ptr %t7562
  store i64 0, ptr %t7564
  %r7565 = load i64, ptr %t7564
  %r7566 = call i64 @rt_poke(i64 %r7563,i64 %r7565)
  store i64 %r7566, ptr %t7567
  %r7568 = load i64, ptr %t7538
  store i64 %r7568, ptr %t7569
  store i64 8, ptr %t7570
  %r7571 = load i64, ptr %t7569
  %r7572 = load i64, ptr %t7570
  %r7573 = call i64 @rt_wadd(i64 %r7571, i64 %r7572, i64 7)
  store i64 %r7573, ptr %t7574
  %r7575 = load i64, ptr %t7574
  store i64 0, ptr %t7576
  %r7577 = load i64, ptr %t7576
  %r7578 = call i64 @rt_poke(i64 %r7575,i64 %r7577)
  store i64 %r7578, ptr %t7579
  %r7580 = load i64, ptr %t7538
  store i64 %r7580, ptr %t7581
  store i64 16, ptr %t7582
  %r7583 = load i64, ptr %t7581
  %r7584 = load i64, ptr %t7582
  %r7585 = call i64 @rt_wadd(i64 %r7583, i64 %r7584, i64 7)
  store i64 %r7585, ptr %t7586
  %r7587 = load i64, ptr %t7586
  store i64 0, ptr %t7588
  %r7589 = load i64, ptr %t7588
  %r7590 = call i64 @rt_poke(i64 %r7587,i64 %r7589)
  store i64 %r7590, ptr %t7591
  %r7592 = load i64, ptr %t7538
  store i64 %r7592, ptr %t7593
  store i64 24, ptr %t7594
  %r7595 = load i64, ptr %t7593
  %r7596 = load i64, ptr %t7594
  %r7597 = call i64 @rt_wadd(i64 %r7595, i64 %r7596, i64 7)
  store i64 %r7597, ptr %t7598
  %r7599 = load i64, ptr %t7598
  store i64 0, ptr %t7600
  %r7601 = load i64, ptr %t7600
  %r7602 = call i64 @rt_poke(i64 %r7599,i64 %r7601)
  store i64 %r7602, ptr %t7603
  %r7604 = load i64, ptr %t7538
  store i64 %r7604, ptr %t7605
  store i64 32, ptr %t7606
  %r7607 = load i64, ptr %t7605
  %r7608 = load i64, ptr %t7606
  %r7609 = call i64 @rt_wadd(i64 %r7607, i64 %r7608, i64 7)
  store i64 %r7609, ptr %t7610
  %r7611 = load i64, ptr %t7610
  %r7612 = load i64, ptr %t7462
  store i64 %r7612, ptr %t7613
  %r7614 = load i64, ptr %t7613
  %r7615 = call i64 @rt_poke(i64 %r7611,i64 %r7614)
  store i64 %r7615, ptr %t7616
  %r7617 = load i64, ptr %t7462
  store i64 %r7617, ptr %t7618
  store i64 0, ptr %t7619
  %r7620 = load i64, ptr %t7618
  %r7621 = load i64, ptr %t7619
  %r7622 = icmp sgt i64 %r7620, %r7621
  %r7623 = zext i1 %r7622 to i64
  store i64 %r7623, ptr %t7624
  %r7625 = load i64, ptr %t7624
  %r7626 = icmp ne i64 %r7625, 0
  store i64 zeroinitializer, ptr %t7627
  br i1 %r7626, label %L7628, label %L7630
L7628:
  %r7631 = load i64, ptr %t7462
  store i64 %r7631, ptr %t7632
  store i64 8, ptr %t7633
  %r7634 = load i64, ptr %t7632
  %r7635 = load i64, ptr %t7633
  %r7636 = call i64 @rt_wmul(i64 %r7634, i64 %r7635, i64 7)
  store i64 %r7636, ptr %t7637
  %r7638 = load i64, ptr %t7637
  %r7639 = load i64, ptr %t7637
  %r7640 = call i64 @malloc(i64 %r7639)
  store i64 %r7640, ptr %t7641
  %r7642 = load i64, ptr %t7641
  store i64 %r7642, ptr %t7643
  %r7644 = load i64, ptr %t7643
  store i64 %r7644, ptr %t7645
  store i64 0, ptr %t7646
  %r7647 = load i64, ptr %t7645
  %r7648 = load i64, ptr %t7646
  %r7649 = icmp eq i64 %r7647, %r7648
  %r7650 = zext i1 %r7649 to i64
  store i64 %r7650, ptr %t7651
  %r7652 = load i64, ptr %t7651
  %r7653 = icmp ne i64 %r7652, 0
  store i64 zeroinitializer, ptr %t7654
  br i1 %r7653, label %L7655, label %L7657
L7655:
  %r7658 = call i64 @rt_m_prefix()
  store i64 %r7658, ptr %t7659
  %r7660 = call i64 @rt_m_task_input()
  store i64 %r7660, ptr %t7661
  %r7662 = call i64 @rt_task_fail()
  store i64 %r7662, ptr %t7663
  %r7664 = load i64, ptr %t7663
  ret i64 %r7664
L7665:
  store i64 0, ptr %t7654
  br label %L7657
L7657:
  %r7666 = load i64, ptr %t7643
  store i64 %r7666, ptr %t7667
  %r7668 = load i64, ptr %t7667
  %r7669 = load i64, ptr %t7461
  store i64 %r7669, ptr %t7670
  %r7671 = load i64, ptr %t7670
  %r7672 = load i64, ptr %t7462
  store i64 %r7672, ptr %t7673
  store i64 8, ptr %t7674
  %r7675 = load i64, ptr %t7673
  %r7676 = load i64, ptr %t7674
  %r7677 = call i64 @rt_wmul(i64 %r7675, i64 %r7676, i64 7)
  store i64 %r7677, ptr %t7678
  %r7679 = load i64, ptr %t7678
  %r7680 = load i64, ptr %t7667
  %r7681 = load i64, ptr %t7670
  %r7682 = load i64, ptr %t7678
  %r7683 = call i64 @memcpy(i64 %r7680, i64 %r7681, i64 %r7682)
  store i64 %r7683, ptr %t7684
  %r7685 = load i64, ptr %t7538
  store i64 %r7685, ptr %t7686
  store i64 8, ptr %t7687
  %r7688 = load i64, ptr %t7686
  %r7689 = load i64, ptr %t7687
  %r7690 = call i64 @rt_wadd(i64 %r7688, i64 %r7689, i64 7)
  store i64 %r7690, ptr %t7691
  %r7692 = load i64, ptr %t7691
  %r7693 = load i64, ptr %t7643
  store i64 %r7693, ptr %t7694
  %r7695 = load i64, ptr %t7694
  %r7696 = call i64 @rt_poke(i64 %r7692,i64 %r7695)
  store i64 %r7696, ptr %t7697
  store i64 0, ptr %t7627
  br label %L7630
L7630:
  %r7698 = load i64, ptr %t7460
  store i64 %r7698, ptr %t7699
  %r7700 = load i64, ptr %t7699
  %r7701 = load i64, ptr %t7538
  store i64 %r7701, ptr %t7702
  %r7703 = load i64, ptr %t7702
  %r7704 = load i64, ptr %t7699
  %r7705 = load i64, ptr %t7702
  %r7706 = call i64 @tr_thread_start(i64 %r7704, i64 %r7705)
  store i64 %r7706, ptr %t7707
  %r7708 = load i64, ptr %t7707
  store i64 %r7708, ptr %t7709
  %r7710 = load i64, ptr %t7709
  store i64 %r7710, ptr %t7711
  store i64 0, ptr %t7712
  %r7713 = load i64, ptr %t7711
  %r7714 = load i64, ptr %t7712
  %r7715 = icmp eq i64 %r7713, %r7714
  %r7716 = zext i1 %r7715 to i64
  store i64 %r7716, ptr %t7717
  %r7718 = load i64, ptr %t7717
  %r7719 = icmp ne i64 %r7718, 0
  store i64 zeroinitializer, ptr %t7720
  br i1 %r7719, label %L7721, label %L7723
L7721:
  %r7724 = call i64 @rt_m_prefix()
  store i64 %r7724, ptr %t7725
  %r7726 = call i64 @rt_m_task_start()
  store i64 %r7726, ptr %t7727
  %r7728 = call i64 @rt_task_fail()
  store i64 %r7728, ptr %t7729
  %r7730 = load i64, ptr %t7729
  ret i64 %r7730
L7731:
  store i64 0, ptr %t7720
  br label %L7723
L7723:
  %r7732 = load i64, ptr %t7538
  store i64 %r7732, ptr %t7733
  %r7734 = load i64, ptr %t7733
  %r7735 = load i64, ptr %t7709
  store i64 %r7735, ptr %t7736
  %r7737 = load i64, ptr %t7736
  %r7738 = call i64 @rt_poke(i64 %r7734,i64 %r7737)
  store i64 %r7738, ptr %t7739
  %r7740 = load i64, ptr %t7538
  store i64 %r7740, ptr %t7741
  %r7742 = load i64, ptr %t7741
  ret i64 %r7742
}
define i64 @rt_task_join(i64 %a151) {
entry:
  %t7743 = alloca i64
  %t7745 = alloca i64
  %t7748 = alloca i64
  %t7752 = alloca i64
  %t7754 = alloca i64
  %t7756 = alloca i64
  %t7757 = alloca i64
  %t7762 = alloca i64
  %t7770 = alloca i64
  %t7772 = alloca i64
  %t7774 = alloca i64
  %t7765 = alloca i64
  %t7778 = alloca i64
  %t7779 = alloca i64
  %t7783 = alloca i64
  %t7786 = alloca i64
  %t7788 = alloca i64
  %t7790 = alloca i64
  %t7791 = alloca i64
  %t7795 = alloca i64
  %t7798 = alloca i64
  %t7799 = alloca i64
  %t7804 = alloca i64
  %t7812 = alloca i64
  %t7813 = alloca i64
  %t7817 = alloca i64
  %t7820 = alloca i64
  %t7807 = alloca i64
  %t7824 = alloca i64
  %t7828 = alloca i64
  store i64 %a151, ptr %t7743
  %r7744 = load i64, ptr %t7743
  store i64 %r7744, ptr %t7745
  %r7746 = load i64, ptr %t7745
  %r7747 = call i64 @rt_peek(i64 %r7746)
  store i64 %r7747, ptr %t7748
  %r7749 = load i64, ptr %t7748
  %r7750 = load i64, ptr %t7748
  %r7751 = call i64 @tr_thread_join(i64 %r7750)
  store i64 %r7751, ptr %t7752
  %r7753 = load i64, ptr %t7752
  store i64 %r7753, ptr %t7754
  %r7755 = load i64, ptr %t7754
  store i64 %r7755, ptr %t7756
  store i64 0, ptr %t7757
  %r7758 = load i64, ptr %t7756
  %r7759 = load i64, ptr %t7757
  %r7760 = icmp eq i64 %r7758, %r7759
  %r7761 = zext i1 %r7760 to i64
  store i64 %r7761, ptr %t7762
  %r7763 = load i64, ptr %t7762
  %r7764 = icmp ne i64 %r7763, 0
  store i64 zeroinitializer, ptr %t7765
  br i1 %r7764, label %L7766, label %L7768
L7766:
  %r7769 = call i64 @rt_m_prefix()
  store i64 %r7769, ptr %t7770
  %r7771 = call i64 @rt_m_task_join()
  store i64 %r7771, ptr %t7772
  %r7773 = call i64 @rt_task_fail()
  store i64 %r7773, ptr %t7774
  %r7775 = load i64, ptr %t7774
  ret i64 %r7775
L7776:
  store i64 0, ptr %t7765
  br label %L7768
L7768:
  %r7777 = load i64, ptr %t7743
  store i64 %r7777, ptr %t7778
  store i64 16, ptr %t7779
  %r7780 = load i64, ptr %t7778
  %r7781 = load i64, ptr %t7779
  %r7782 = call i64 @rt_wadd(i64 %r7780, i64 %r7781, i64 7)
  store i64 %r7782, ptr %t7783
  %r7784 = load i64, ptr %t7783
  %r7785 = call i64 @rt_peek(i64 %r7784)
  store i64 %r7785, ptr %t7786
  %r7787 = load i64, ptr %t7786
  store i64 %r7787, ptr %t7788
  %r7789 = load i64, ptr %t7743
  store i64 %r7789, ptr %t7790
  store i64 8, ptr %t7791
  %r7792 = load i64, ptr %t7790
  %r7793 = load i64, ptr %t7791
  %r7794 = call i64 @rt_wadd(i64 %r7792, i64 %r7793, i64 7)
  store i64 %r7794, ptr %t7795
  %r7796 = load i64, ptr %t7795
  %r7797 = call i64 @rt_peek(i64 %r7796)
  store i64 %r7797, ptr %t7798
  store i64 0, ptr %t7799
  %r7800 = load i64, ptr %t7798
  %r7801 = load i64, ptr %t7799
  %r7802 = icmp ne i64 %r7800, %r7801
  %r7803 = zext i1 %r7802 to i64
  store i64 %r7803, ptr %t7804
  %r7805 = load i64, ptr %t7804
  %r7806 = icmp ne i64 %r7805, 0
  store i64 zeroinitializer, ptr %t7807
  br i1 %r7806, label %L7808, label %L7810
L7808:
  %r7811 = load i64, ptr %t7743
  store i64 %r7811, ptr %t7812
  store i64 8, ptr %t7813
  %r7814 = load i64, ptr %t7812
  %r7815 = load i64, ptr %t7813
  %r7816 = call i64 @rt_wadd(i64 %r7814, i64 %r7815, i64 7)
  store i64 %r7816, ptr %t7817
  %r7818 = load i64, ptr %t7817
  %r7819 = call i64 @rt_peek(i64 %r7818)
  store i64 %r7819, ptr %t7820
  %r7821 = load i64, ptr %t7820
  %r7822 = load i64, ptr %t7820
  call void @free(i64 %r7822)
  store i64 0, ptr %t7807
  br label %L7810
L7810:
  %r7823 = load i64, ptr %t7743
  store i64 %r7823, ptr %t7824
  %r7825 = load i64, ptr %t7824
  %r7826 = load i64, ptr %t7824
  call void @free(i64 %r7826)
  %r7827 = load i64, ptr %t7788
  store i64 %r7827, ptr %t7828
  %r7829 = load i64, ptr %t7828
  ret i64 %r7829
}
define i64 @rt_task_cancel(i64 %a152) {
entry:
  %t7830 = alloca i64
  %t7832 = alloca i64
  %t7834 = alloca i64
  %t7835 = alloca i64
  %t7839 = alloca i64
  %t7841 = alloca i64
  %t7844 = alloca i64
  %t7846 = alloca i64
  %t7848 = alloca i64
  %t7851 = alloca i64
  %t7852 = alloca i64
  store i64 %a152, ptr %t7830
  %r7831 = call i64 @rt_lock()
  store i64 %r7831, ptr %t7832
  %r7833 = load i64, ptr %t7830
  store i64 %r7833, ptr %t7834
  store i64 24, ptr %t7835
  %r7836 = load i64, ptr %t7834
  %r7837 = load i64, ptr %t7835
  %r7838 = call i64 @rt_wadd(i64 %r7836, i64 %r7837, i64 7)
  store i64 %r7838, ptr %t7839
  %r7840 = load i64, ptr %t7839
  store i64 1, ptr %t7841
  %r7842 = load i64, ptr %t7841
  %r7843 = call i64 @rt_poke(i64 %r7840,i64 %r7842)
  store i64 %r7843, ptr %t7844
  %r7845 = call i64 @rt_unlock()
  store i64 %r7845, ptr %t7846
  %r7847 = load i64, ptr %t7830
  store i64 %r7847, ptr %t7848
  %r7849 = load i64, ptr %t7848
  %r7850 = call i64 @rt_task_join(i64 %r7849)
  store i64 %r7850, ptr %t7851
  store i64 0, ptr %t7852
  %r7853 = load i64, ptr %t7852
  ret i64 %r7853
}
define i64 @rt_task_cancelled() {
entry:
  %t7854 = alloca i64
  %t7857 = alloca i64
  %t7859 = alloca i64
  %t7861 = alloca i64
  %t7862 = alloca i64
  %t7867 = alloca i64
  %t7874 = alloca i64
  %t7870 = alloca i64
  %t7878 = alloca i64
  %t7880 = alloca i64
  %t7881 = alloca i64
  %t7885 = alloca i64
  %t7888 = alloca i64
  %t7890 = alloca i64
  %t7892 = alloca i64
  %t7894 = alloca i64
  %t7895 = alloca i64
  %t7900 = alloca i64
  %t7907 = alloca i64
  %t7903 = alloca i64
  %t7910 = alloca i64
  store i64 14, ptr %t7854
  %r7855 = load i64, ptr %t7854
  %r7856 = call i64 @rt_st(i64 %r7855)
  store i64 %r7856, ptr %t7857
  %r7858 = load i64, ptr %t7857
  store i64 %r7858, ptr %t7859
  %r7860 = load i64, ptr %t7859
  store i64 %r7860, ptr %t7861
  store i64 0, ptr %t7862
  %r7863 = load i64, ptr %t7861
  %r7864 = load i64, ptr %t7862
  %r7865 = icmp eq i64 %r7863, %r7864
  %r7866 = zext i1 %r7865 to i64
  store i64 %r7866, ptr %t7867
  %r7868 = load i64, ptr %t7867
  %r7869 = icmp ne i64 %r7868, 0
  store i64 zeroinitializer, ptr %t7870
  br i1 %r7869, label %L7871, label %L7873
L7871:
  store i64 0, ptr %t7874
  %r7875 = load i64, ptr %t7874
  ret i64 %r7875
L7876:
  store i64 0, ptr %t7870
  br label %L7873
L7873:
  %r7877 = call i64 @rt_lock()
  store i64 %r7877, ptr %t7878
  %r7879 = load i64, ptr %t7859
  store i64 %r7879, ptr %t7880
  store i64 24, ptr %t7881
  %r7882 = load i64, ptr %t7880
  %r7883 = load i64, ptr %t7881
  %r7884 = call i64 @rt_wadd(i64 %r7882, i64 %r7883, i64 7)
  store i64 %r7884, ptr %t7885
  %r7886 = load i64, ptr %t7885
  %r7887 = call i64 @rt_peek(i64 %r7886)
  store i64 %r7887, ptr %t7888
  %r7889 = load i64, ptr %t7888
  store i64 %r7889, ptr %t7890
  %r7891 = call i64 @rt_unlock()
  store i64 %r7891, ptr %t7892
  %r7893 = load i64, ptr %t7890
  store i64 %r7893, ptr %t7894
  store i64 0, ptr %t7895
  %r7896 = load i64, ptr %t7894
  %r7897 = load i64, ptr %t7895
  %r7898 = icmp ne i64 %r7896, %r7897
  %r7899 = zext i1 %r7898 to i64
  store i64 %r7899, ptr %t7900
  %r7901 = load i64, ptr %t7900
  %r7902 = icmp ne i64 %r7901, 0
  store i64 zeroinitializer, ptr %t7903
  br i1 %r7902, label %L7904, label %L7906
L7904:
  store i64 1, ptr %t7907
  %r7908 = load i64, ptr %t7907
  ret i64 %r7908
L7909:
  store i64 0, ptr %t7903
  br label %L7906
L7906:
  store i64 0, ptr %t7910
  %r7911 = load i64, ptr %t7910
  ret i64 %r7911
}
define i64 @rt_task_enter(i64 %a153) {
entry:
  %t7912 = alloca i64
  %t7913 = alloca i64
  %t7916 = alloca i64
  %t7919 = alloca i64
  %t7920 = alloca i64
  store i64 %a153, ptr %t7912
  store i64 14, ptr %t7913
  %r7914 = load i64, ptr %t7913
  %r7915 = load i64, ptr %t7912
  store i64 %r7915, ptr %t7916
  %r7917 = load i64, ptr %t7916
  %r7918 = call i64 @rt_set_st(i64 %r7914,i64 %r7917)
  store i64 %r7918, ptr %t7919
  store i64 0, ptr %t7920
  %r7921 = load i64, ptr %t7920
  ret i64 %r7921
}
define i64 @rt_task_cells(i64 %a154) {
entry:
  %t7922 = alloca i64
  %t7924 = alloca i64
  %t7925 = alloca i64
  %t7929 = alloca i64
  %t7932 = alloca i64
  store i64 %a154, ptr %t7922
  %r7923 = load i64, ptr %t7922
  store i64 %r7923, ptr %t7924
  store i64 8, ptr %t7925
  %r7926 = load i64, ptr %t7924
  %r7927 = load i64, ptr %t7925
  %r7928 = call i64 @rt_wadd(i64 %r7926, i64 %r7927, i64 7)
  store i64 %r7928, ptr %t7929
  %r7930 = load i64, ptr %t7929
  %r7931 = call i64 @rt_peek(i64 %r7930)
  store i64 %r7931, ptr %t7932
  %r7933 = load i64, ptr %t7932
  ret i64 %r7933
}
define i64 @rt_task_leave(i64 %a155,i64 %a156) {
entry:
  %t7934 = alloca i64
  %t7935 = alloca i64
  %t7937 = alloca i64
  %t7938 = alloca i64
  %t7942 = alloca i64
  %t7945 = alloca i64
  %t7948 = alloca i64
  %t7949 = alloca i64
  %t7952 = alloca i64
  %t7953 = alloca i64
  %t7958 = alloca i64
  %t7960 = alloca i64
  %t7965 = alloca i64
  %t7968 = alloca i64
  %t7969 = alloca i64
  %t7974 = alloca i64
  %t7976 = alloca i64
  %t7981 = alloca i64
  %t7984 = alloca i64
  %t7985 = alloca i64
  %t7990 = alloca i64
  %t7993 = alloca i64
  %t7998 = alloca i64
  %t8001 = alloca i64
  %t8002 = alloca i64
  %t8007 = alloca i64
  %t8017 = alloca i64
  %t8018 = alloca i64
  %t8021 = alloca i64
  %t8024 = alloca i64
  %t8026 = alloca i64
  %t8027 = alloca i64
  %t8030 = alloca i64
  %t8033 = alloca i64
  %t8035 = alloca i64
  %t8036 = alloca i64
  %t8039 = alloca i64
  %t8042 = alloca i64
  %t8043 = alloca i64
  %t8046 = alloca i64
  %t8012 = alloca i64
  %t8047 = alloca i64
  %t8050 = alloca i64
  %t8051 = alloca i64
  %t8056 = alloca i64
  %t8063 = alloca i64
  %t8066 = alloca i64
  %t8059 = alloca i64
  %t8069 = alloca i64
  %t8072 = alloca i64
  %t8073 = alloca i64
  %t8078 = alloca i64
  %t8085 = alloca i64
  %t8088 = alloca i64
  %t8081 = alloca i64
  %t8091 = alloca i64
  %t8093 = alloca i64
  %t8096 = alloca i64
  %t8097 = alloca i64
  %t8099 = alloca i64
  %t8102 = alloca i64
  %t8103 = alloca i64
  store i64 %a155, ptr %t7934
  store i64 %a156, ptr %t7935
  %r7936 = load i64, ptr %t7934
  store i64 %r7936, ptr %t7937
  store i64 16, ptr %t7938
  %r7939 = load i64, ptr %t7937
  %r7940 = load i64, ptr %t7938
  %r7941 = call i64 @rt_wadd(i64 %r7939, i64 %r7940, i64 7)
  store i64 %r7941, ptr %t7942
  %r7943 = load i64, ptr %t7942
  %r7944 = load i64, ptr %t7935
  store i64 %r7944, ptr %t7945
  %r7946 = load i64, ptr %t7945
  %r7947 = call i64 @rt_poke(i64 %r7943,i64 %r7946)
  store i64 %r7947, ptr %t7948
  store i64 3, ptr %t7949
  %r7950 = load i64, ptr %t7949
  %r7951 = call i64 @rt_shared(i64 %r7950)
  store i64 %r7951, ptr %t7952
  store i64 0, ptr %t7953
  %r7954 = load i64, ptr %t7952
  %r7955 = load i64, ptr %t7953
  %r7956 = icmp ne i64 %r7954, %r7955
  %r7957 = zext i1 %r7956 to i64
  store i64 %r7957, ptr %t7958
  %r7959 = load i64, ptr %t7958
  store i64 %r7959, ptr %t7960
  %r7961 = load i64, ptr %t7960
  %r7962 = icmp ne i64 %r7961, 0
  br i1 %r7962, label %L7963, label %L7964
L7963:
  store i64 4, ptr %t7965
  %r7966 = load i64, ptr %t7965
  %r7967 = call i64 @rt_st(i64 %r7966)
  store i64 %r7967, ptr %t7968
  store i64 0, ptr %t7969
  %r7970 = load i64, ptr %t7968
  %r7971 = load i64, ptr %t7969
  %r7972 = icmp ne i64 %r7970, %r7971
  %r7973 = zext i1 %r7972 to i64
  store i64 %r7973, ptr %t7974
  %r7975 = load i64, ptr %t7974
  store i64 %r7975, ptr %t7976
  %r7977 = load i64, ptr %t7976
  %r7978 = icmp ne i64 %r7977, 0
  br i1 %r7978, label %L7980, label %L7979
L7979:
  store i64 9, ptr %t7981
  %r7982 = load i64, ptr %t7981
  %r7983 = call i64 @rt_st(i64 %r7982)
  store i64 %r7983, ptr %t7984
  store i64 0, ptr %t7985
  %r7986 = load i64, ptr %t7984
  %r7987 = load i64, ptr %t7985
  %r7988 = icmp ne i64 %r7986, %r7987
  %r7989 = zext i1 %r7988 to i64
  store i64 %r7989, ptr %t7990
  %r7991 = load i64, ptr %t7990
  store i64 %r7991, ptr %t7976
  br label %L7980
L7980:
  %r7992 = load i64, ptr %t7976
  store i64 %r7992, ptr %t7993
  %r7994 = load i64, ptr %t7993
  %r7995 = icmp ne i64 %r7994, 0
  br i1 %r7995, label %L7997, label %L7996
L7996:
  store i64 10, ptr %t7998
  %r7999 = load i64, ptr %t7998
  %r8000 = call i64 @rt_st(i64 %r7999)
  store i64 %r8000, ptr %t8001
  store i64 0, ptr %t8002
  %r8003 = load i64, ptr %t8001
  %r8004 = load i64, ptr %t8002
  %r8005 = icmp ne i64 %r8003, %r8004
  %r8006 = zext i1 %r8005 to i64
  store i64 %r8006, ptr %t8007
  %r8008 = load i64, ptr %t8007
  store i64 %r8008, ptr %t7993
  br label %L7997
L7997:
  %r8009 = load i64, ptr %t7993
  store i64 %r8009, ptr %t7960
  br label %L7964
L7964:
  %r8010 = load i64, ptr %t7960
  %r8011 = icmp ne i64 %r8010, 0
  store i64 zeroinitializer, ptr %t8012
  br i1 %r8011, label %L8013, label %L8015
L8013:
  %r8016 = call i64 @rt_m_task_leak()
  store i64 %r8016, ptr %t8017
  store i64 4, ptr %t8018
  %r8019 = load i64, ptr %t8018
  %r8020 = call i64 @rt_st(i64 %r8019)
  store i64 %r8020, ptr %t8021
  %r8022 = load i64, ptr %t8021
  %r8023 = call i64 @rt_err_int(i64 %r8022)
  store i64 %r8023, ptr %t8024
  %r8025 = call i64 @rt_m_stats_b()
  store i64 %r8025, ptr %t8026
  store i64 9, ptr %t8027
  %r8028 = load i64, ptr %t8027
  %r8029 = call i64 @rt_st(i64 %r8028)
  store i64 %r8029, ptr %t8030
  %r8031 = load i64, ptr %t8030
  %r8032 = call i64 @rt_err_int(i64 %r8031)
  store i64 %r8032, ptr %t8033
  %r8034 = call i64 @rt_m_stats_c()
  store i64 %r8034, ptr %t8035
  store i64 10, ptr %t8036
  %r8037 = load i64, ptr %t8036
  %r8038 = call i64 @rt_st(i64 %r8037)
  store i64 %r8038, ptr %t8039
  %r8040 = load i64, ptr %t8039
  %r8041 = call i64 @rt_err_int(i64 %r8040)
  store i64 %r8041, ptr %t8042
  store i64 10, ptr %t8043
  %r8044 = load i64, ptr %t8043
  %r8045 = call i64 @rt_err(i64 %r8044)
  store i64 %r8045, ptr %t8046
  store i64 0, ptr %t8012
  br label %L8015
L8015:
  store i64 0, ptr %t8047
  %r8048 = load i64, ptr %t8047
  %r8049 = call i64 @rt_st(i64 %r8048)
  store i64 %r8049, ptr %t8050
  store i64 0, ptr %t8051
  %r8052 = load i64, ptr %t8050
  %r8053 = load i64, ptr %t8051
  %r8054 = icmp ne i64 %r8052, %r8053
  %r8055 = zext i1 %r8054 to i64
  store i64 %r8055, ptr %t8056
  %r8057 = load i64, ptr %t8056
  %r8058 = icmp ne i64 %r8057, 0
  store i64 zeroinitializer, ptr %t8059
  br i1 %r8058, label %L8060, label %L8062
L8060:
  store i64 0, ptr %t8063
  %r8064 = load i64, ptr %t8063
  %r8065 = call i64 @rt_st(i64 %r8064)
  store i64 %r8065, ptr %t8066
  %r8067 = load i64, ptr %t8066
  %r8068 = load i64, ptr %t8066
  call void @free(i64 %r8068)
  store i64 0, ptr %t8059
  br label %L8062
L8062:
  store i64 5, ptr %t8069
  %r8070 = load i64, ptr %t8069
  %r8071 = call i64 @rt_st(i64 %r8070)
  store i64 %r8071, ptr %t8072
  store i64 0, ptr %t8073
  %r8074 = load i64, ptr %t8072
  %r8075 = load i64, ptr %t8073
  %r8076 = icmp ne i64 %r8074, %r8075
  %r8077 = zext i1 %r8076 to i64
  store i64 %r8077, ptr %t8078
  %r8079 = load i64, ptr %t8078
  %r8080 = icmp ne i64 %r8079, 0
  store i64 zeroinitializer, ptr %t8081
  br i1 %r8080, label %L8082, label %L8084
L8082:
  store i64 5, ptr %t8085
  %r8086 = load i64, ptr %t8085
  %r8087 = call i64 @rt_st(i64 %r8086)
  store i64 %r8087, ptr %t8088
  %r8089 = load i64, ptr %t8088
  %r8090 = load i64, ptr %t8088
  call void @free(i64 %r8090)
  store i64 0, ptr %t8081
  br label %L8084
L8084:
  store i64 0, ptr %t8091
  %r8092 = load i64, ptr %t8091
  store i64 0, ptr %t8093
  %r8094 = load i64, ptr %t8093
  %r8095 = call i64 @rt_set_st(i64 %r8092,i64 %r8094)
  store i64 %r8095, ptr %t8096
  store i64 5, ptr %t8097
  %r8098 = load i64, ptr %t8097
  store i64 0, ptr %t8099
  %r8100 = load i64, ptr %t8099
  %r8101 = call i64 @rt_set_st(i64 %r8098,i64 %r8100)
  store i64 %r8101, ptr %t8102
  store i64 0, ptr %t8103
  %r8104 = load i64, ptr %t8103
  ret i64 %r8104
}
define i64 @rt_task_emit(i64 %a157,i64 %a158) {
entry:
  %t8105 = alloca i64
  %t8106 = alloca i64
  %t8108 = alloca i64
  %t8109 = alloca i64
  %t8113 = alloca i64
  %t8115 = alloca i64
  %t8117 = alloca i64
  %t8118 = alloca i64
  %t8123 = alloca i64
  %t8131 = alloca i64
  %t8133 = alloca i64
  %t8135 = alloca i64
  %t8126 = alloca i64
  %t8139 = alloca i64
  %t8142 = alloca i64
  %t8145 = alloca i64
  %t8147 = alloca i64
  %t8148 = alloca i64
  %t8152 = alloca i64
  %t8155 = alloca i64
  %t8158 = alloca i64
  %t8160 = alloca i64
  %t8161 = alloca i64
  %t8165 = alloca i64
  %t8167 = alloca i64
  %t8170 = alloca i64
  %t8172 = alloca i64
  %t8173 = alloca i64
  %t8176 = alloca i64
  %t8177 = alloca i64
  %t8182 = alloca i64
  %t8189 = alloca i64
  %t8192 = alloca i64
  %t8195 = alloca i64
  %t8196 = alloca i64
  %t8199 = alloca i64
  %t8200 = alloca i64
  %t8204 = alloca i64
  %t8207 = alloca i64
  %t8210 = alloca i64
  %t8185 = alloca i64
  %t8211 = alloca i64
  %t8214 = alloca i64
  %t8217 = alloca i64
  %t8219 = alloca i64
  %t8220 = alloca i64
  store i64 %a157, ptr %t8105
  store i64 %a158, ptr %t8106
  %r8107 = call i64 @rt_task_ready()
  store i64 %r8107, ptr %t8108
  store i64 24, ptr %t8109
  %r8110 = load i64, ptr %t8109
  %r8111 = load i64, ptr %t8109
  %r8112 = call i64 @malloc(i64 %r8111)
  store i64 %r8112, ptr %t8113
  %r8114 = load i64, ptr %t8113
  store i64 %r8114, ptr %t8115
  %r8116 = load i64, ptr %t8115
  store i64 %r8116, ptr %t8117
  store i64 0, ptr %t8118
  %r8119 = load i64, ptr %t8117
  %r8120 = load i64, ptr %t8118
  %r8121 = icmp eq i64 %r8119, %r8120
  %r8122 = zext i1 %r8121 to i64
  store i64 %r8122, ptr %t8123
  %r8124 = load i64, ptr %t8123
  %r8125 = icmp ne i64 %r8124, 0
  store i64 zeroinitializer, ptr %t8126
  br i1 %r8125, label %L8127, label %L8129
L8127:
  %r8130 = call i64 @rt_m_prefix()
  store i64 %r8130, ptr %t8131
  %r8132 = call i64 @rt_m_sig_alloc()
  store i64 %r8132, ptr %t8133
  %r8134 = call i64 @rt_task_fail()
  store i64 %r8134, ptr %t8135
  %r8136 = load i64, ptr %t8135
  ret i64 %r8136
L8137:
  store i64 0, ptr %t8126
  br label %L8129
L8129:
  %r8138 = load i64, ptr %t8115
  store i64 %r8138, ptr %t8139
  %r8140 = load i64, ptr %t8139
  %r8141 = load i64, ptr %t8105
  store i64 %r8141, ptr %t8142
  %r8143 = load i64, ptr %t8142
  %r8144 = call i64 @rt_poke(i64 %r8140,i64 %r8143)
  store i64 %r8144, ptr %t8145
  %r8146 = load i64, ptr %t8115
  store i64 %r8146, ptr %t8147
  store i64 8, ptr %t8148
  %r8149 = load i64, ptr %t8147
  %r8150 = load i64, ptr %t8148
  %r8151 = call i64 @rt_wadd(i64 %r8149, i64 %r8150, i64 7)
  store i64 %r8151, ptr %t8152
  %r8153 = load i64, ptr %t8152
  %r8154 = load i64, ptr %t8106
  store i64 %r8154, ptr %t8155
  %r8156 = load i64, ptr %t8155
  %r8157 = call i64 @rt_poke(i64 %r8153,i64 %r8156)
  store i64 %r8157, ptr %t8158
  %r8159 = load i64, ptr %t8115
  store i64 %r8159, ptr %t8160
  store i64 16, ptr %t8161
  %r8162 = load i64, ptr %t8160
  %r8163 = load i64, ptr %t8161
  %r8164 = call i64 @rt_wadd(i64 %r8162, i64 %r8163, i64 7)
  store i64 %r8164, ptr %t8165
  %r8166 = load i64, ptr %t8165
  store i64 0, ptr %t8167
  %r8168 = load i64, ptr %t8167
  %r8169 = call i64 @rt_poke(i64 %r8166,i64 %r8168)
  store i64 %r8169, ptr %t8170
  %r8171 = call i64 @rt_lock()
  store i64 %r8171, ptr %t8172
  store i64 1, ptr %t8173
  %r8174 = load i64, ptr %t8173
  %r8175 = call i64 @rt_shared(i64 %r8174)
  store i64 %r8175, ptr %t8176
  store i64 0, ptr %t8177
  %r8178 = load i64, ptr %t8176
  %r8179 = load i64, ptr %t8177
  %r8180 = icmp eq i64 %r8178, %r8179
  %r8181 = zext i1 %r8180 to i64
  store i64 %r8181, ptr %t8182
  %r8183 = load i64, ptr %t8182
  %r8184 = icmp ne i64 %r8183, 0
  store i64 zeroinitializer, ptr %t8185
  br i1 %r8184, label %L8186, label %L8187
L8186:
  store i64 0, ptr %t8189
  %r8190 = load i64, ptr %t8189
  %r8191 = load i64, ptr %t8115
  store i64 %r8191, ptr %t8192
  %r8193 = load i64, ptr %t8192
  %r8194 = call i64 @rt_set_shared(i64 %r8190,i64 %r8193)
  store i64 %r8194, ptr %t8195
  store i64 0, ptr %t8185
  br label %L8188
L8187:
  store i64 1, ptr %t8196
  %r8197 = load i64, ptr %t8196
  %r8198 = call i64 @rt_shared(i64 %r8197)
  store i64 %r8198, ptr %t8199
  store i64 16, ptr %t8200
  %r8201 = load i64, ptr %t8199
  %r8202 = load i64, ptr %t8200
  %r8203 = call i64 @rt_wadd(i64 %r8201, i64 %r8202, i64 7)
  store i64 %r8203, ptr %t8204
  %r8205 = load i64, ptr %t8204
  %r8206 = load i64, ptr %t8115
  store i64 %r8206, ptr %t8207
  %r8208 = load i64, ptr %t8207
  %r8209 = call i64 @rt_poke(i64 %r8205,i64 %r8208)
  store i64 %r8209, ptr %t8210
  store i64 0, ptr %t8185
  br label %L8188
L8188:
  store i64 1, ptr %t8211
  %r8212 = load i64, ptr %t8211
  %r8213 = load i64, ptr %t8115
  store i64 %r8213, ptr %t8214
  %r8215 = load i64, ptr %t8214
  %r8216 = call i64 @rt_set_shared(i64 %r8212,i64 %r8215)
  store i64 %r8216, ptr %t8217
  call void @tr_wake()
  %r8218 = call i64 @rt_unlock()
  store i64 %r8218, ptr %t8219
  store i64 0, ptr %t8220
  %r8221 = load i64, ptr %t8220
  ret i64 %r8221
}
define i64 @rt_task_listen(i64 %a159) {
entry:
  %t8222 = alloca i64
  %t8224 = alloca i64
  %t8226 = alloca i64
  %t8229 = alloca i64
  %t8231 = alloca i64
  %t8232 = alloca i64
  %t8235 = alloca i64
  %t8237 = alloca i64
  %t8242 = alloca i64
  %t8243 = alloca i64
  %t8248 = alloca i64
  %t8252 = alloca i64
  %t8255 = alloca i64
  %t8257 = alloca i64
  %t8262 = alloca i64
  %t8270 = alloca i64
  %t8271 = alloca i64
  %t8276 = alloca i64
  %t8283 = alloca i64
  %t8286 = alloca i64
  %t8287 = alloca i64
  %t8291 = alloca i64
  %t8294 = alloca i64
  %t8297 = alloca i64
  %t8299 = alloca i64
  %t8300 = alloca i64
  %t8304 = alloca i64
  %t8307 = alloca i64
  %t8308 = alloca i64
  %t8312 = alloca i64
  %t8315 = alloca i64
  %t8318 = alloca i64
  %t8279 = alloca i64
  %t8319 = alloca i64
  %t8322 = alloca i64
  %t8324 = alloca i64
  %t8329 = alloca i64
  %t8336 = alloca i64
  %t8339 = alloca i64
  %t8342 = alloca i64
  %t8332 = alloca i64
  %t8344 = alloca i64
  %t8345 = alloca i64
  %t8349 = alloca i64
  %t8352 = alloca i64
  %t8354 = alloca i64
  %t8356 = alloca i64
  %t8360 = alloca i64
  %t8362 = alloca i64
  %t8265 = alloca i64
  %t8366 = alloca i64
  %t8369 = alloca i64
  %t8370 = alloca i64
  %t8374 = alloca i64
  %t8377 = alloca i64
  %t8380 = alloca i64
  %t8382 = alloca i64
  %t8384 = alloca i64
  %t8385 = alloca i64
  %t8390 = alloca i64
  %t8398 = alloca i64
  %t8400 = alloca i64
  %t8402 = alloca i64
  %t8404 = alloca i64
  %t8393 = alloca i64
  store i64 %a159, ptr %t8222
  %r8223 = call i64 @rt_task_ready()
  store i64 %r8223, ptr %t8224
  %r8225 = call i64 @rt_lock()
  store i64 %r8225, ptr %t8226
  br label %L8227
L8227:
  store i64 0, ptr %t8229
  %r8230 = load i64, ptr %t8229
  store i64 %r8230, ptr %t8231
  store i64 0, ptr %t8232
  %r8233 = load i64, ptr %t8232
  %r8234 = call i64 @rt_shared(i64 %r8233)
  store i64 %r8234, ptr %t8235
  %r8236 = load i64, ptr %t8235
  store i64 %r8236, ptr %t8237
  br label %L8238
L8238:
  %r8241 = load i64, ptr %t8237
  store i64 %r8241, ptr %t8242
  store i64 0, ptr %t8243
  %r8244 = load i64, ptr %t8242
  %r8245 = load i64, ptr %t8243
  %r8246 = icmp ne i64 %r8244, %r8245
  %r8247 = zext i1 %r8246 to i64
  store i64 %r8247, ptr %t8248
  %r8249 = load i64, ptr %t8248
  %r8250 = icmp ne i64 %r8249, 0
  br i1 %r8250, label %L8239, label %L8240
L8239:
  %r8251 = load i64, ptr %t8237
  store i64 %r8251, ptr %t8252
  %r8253 = load i64, ptr %t8252
  %r8254 = call i64 @rt_peek(i64 %r8253)
  store i64 %r8254, ptr %t8255
  %r8256 = load i64, ptr %t8222
  store i64 %r8256, ptr %t8257
  %r8258 = load i64, ptr %t8255
  %r8259 = load i64, ptr %t8257
  %r8260 = icmp eq i64 %r8258, %r8259
  %r8261 = zext i1 %r8260 to i64
  store i64 %r8261, ptr %t8262
  %r8263 = load i64, ptr %t8262
  %r8264 = icmp ne i64 %r8263, 0
  store i64 zeroinitializer, ptr %t8265
  br i1 %r8264, label %L8266, label %L8268
L8266:
  %r8269 = load i64, ptr %t8231
  store i64 %r8269, ptr %t8270
  store i64 0, ptr %t8271
  %r8272 = load i64, ptr %t8270
  %r8273 = load i64, ptr %t8271
  %r8274 = icmp eq i64 %r8272, %r8273
  %r8275 = zext i1 %r8274 to i64
  store i64 %r8275, ptr %t8276
  %r8277 = load i64, ptr %t8276
  %r8278 = icmp ne i64 %r8277, 0
  store i64 zeroinitializer, ptr %t8279
  br i1 %r8278, label %L8280, label %L8281
L8280:
  store i64 0, ptr %t8283
  %r8284 = load i64, ptr %t8283
  %r8285 = load i64, ptr %t8237
  store i64 %r8285, ptr %t8286
  store i64 16, ptr %t8287
  %r8288 = load i64, ptr %t8286
  %r8289 = load i64, ptr %t8287
  %r8290 = call i64 @rt_wadd(i64 %r8288, i64 %r8289, i64 7)
  store i64 %r8290, ptr %t8291
  %r8292 = load i64, ptr %t8291
  %r8293 = call i64 @rt_peek(i64 %r8292)
  store i64 %r8293, ptr %t8294
  %r8295 = load i64, ptr %t8294
  %r8296 = call i64 @rt_set_shared(i64 %r8284,i64 %r8295)
  store i64 %r8296, ptr %t8297
  store i64 0, ptr %t8279
  br label %L8282
L8281:
  %r8298 = load i64, ptr %t8231
  store i64 %r8298, ptr %t8299
  store i64 16, ptr %t8300
  %r8301 = load i64, ptr %t8299
  %r8302 = load i64, ptr %t8300
  %r8303 = call i64 @rt_wadd(i64 %r8301, i64 %r8302, i64 7)
  store i64 %r8303, ptr %t8304
  %r8305 = load i64, ptr %t8304
  %r8306 = load i64, ptr %t8237
  store i64 %r8306, ptr %t8307
  store i64 16, ptr %t8308
  %r8309 = load i64, ptr %t8307
  %r8310 = load i64, ptr %t8308
  %r8311 = call i64 @rt_wadd(i64 %r8309, i64 %r8310, i64 7)
  store i64 %r8311, ptr %t8312
  %r8313 = load i64, ptr %t8312
  %r8314 = call i64 @rt_peek(i64 %r8313)
  store i64 %r8314, ptr %t8315
  %r8316 = load i64, ptr %t8315
  %r8317 = call i64 @rt_poke(i64 %r8305,i64 %r8316)
  store i64 %r8317, ptr %t8318
  store i64 0, ptr %t8279
  br label %L8282
L8282:
  store i64 1, ptr %t8319
  %r8320 = load i64, ptr %t8319
  %r8321 = call i64 @rt_shared(i64 %r8320)
  store i64 %r8321, ptr %t8322
  %r8323 = load i64, ptr %t8237
  store i64 %r8323, ptr %t8324
  %r8325 = load i64, ptr %t8322
  %r8326 = load i64, ptr %t8324
  %r8327 = icmp eq i64 %r8325, %r8326
  %r8328 = zext i1 %r8327 to i64
  store i64 %r8328, ptr %t8329
  %r8330 = load i64, ptr %t8329
  %r8331 = icmp ne i64 %r8330, 0
  store i64 zeroinitializer, ptr %t8332
  br i1 %r8331, label %L8333, label %L8335
L8333:
  store i64 1, ptr %t8336
  %r8337 = load i64, ptr %t8336
  %r8338 = load i64, ptr %t8231
  store i64 %r8338, ptr %t8339
  %r8340 = load i64, ptr %t8339
  %r8341 = call i64 @rt_set_shared(i64 %r8337,i64 %r8340)
  store i64 %r8341, ptr %t8342
  store i64 0, ptr %t8332
  br label %L8335
L8335:
  %r8343 = load i64, ptr %t8237
  store i64 %r8343, ptr %t8344
  store i64 8, ptr %t8345
  %r8346 = load i64, ptr %t8344
  %r8347 = load i64, ptr %t8345
  %r8348 = call i64 @rt_wadd(i64 %r8346, i64 %r8347, i64 7)
  store i64 %r8348, ptr %t8349
  %r8350 = load i64, ptr %t8349
  %r8351 = call i64 @rt_peek(i64 %r8350)
  store i64 %r8351, ptr %t8352
  %r8353 = load i64, ptr %t8352
  store i64 %r8353, ptr %t8354
  %r8355 = load i64, ptr %t8237
  store i64 %r8355, ptr %t8356
  %r8357 = load i64, ptr %t8356
  %r8358 = load i64, ptr %t8356
  call void @free(i64 %r8358)
  %r8359 = call i64 @rt_unlock()
  store i64 %r8359, ptr %t8360
  %r8361 = load i64, ptr %t8354
  store i64 %r8361, ptr %t8362
  %r8363 = load i64, ptr %t8362
  ret i64 %r8363
L8364:
  store i64 0, ptr %t8265
  br label %L8268
L8268:
  %r8365 = load i64, ptr %t8237
  store i64 %r8365, ptr %t8366
  %r8367 = load i64, ptr %t8366
  store i64 %r8367, ptr %t8231
  %r8368 = load i64, ptr %t8237
  store i64 %r8368, ptr %t8369
  store i64 16, ptr %t8370
  %r8371 = load i64, ptr %t8369
  %r8372 = load i64, ptr %t8370
  %r8373 = call i64 @rt_wadd(i64 %r8371, i64 %r8372, i64 7)
  store i64 %r8373, ptr %t8374
  %r8375 = load i64, ptr %t8374
  %r8376 = call i64 @rt_peek(i64 %r8375)
  store i64 %r8376, ptr %t8377
  %r8378 = load i64, ptr %t8377
  store i64 %r8378, ptr %t8237
  br label %L8238
L8240:
  %r8379 = call i64 @tr_wait()
  store i64 %r8379, ptr %t8380
  %r8381 = load i64, ptr %t8380
  store i64 %r8381, ptr %t8382
  %r8383 = load i64, ptr %t8382
  store i64 %r8383, ptr %t8384
  store i64 0, ptr %t8385
  %r8386 = load i64, ptr %t8384
  %r8387 = load i64, ptr %t8385
  %r8388 = icmp eq i64 %r8386, %r8387
  %r8389 = zext i1 %r8388 to i64
  store i64 %r8389, ptr %t8390
  %r8391 = load i64, ptr %t8390
  %r8392 = icmp ne i64 %r8391, 0
  store i64 zeroinitializer, ptr %t8393
  br i1 %r8392, label %L8394, label %L8396
L8394:
  %r8397 = call i64 @rt_unlock()
  store i64 %r8397, ptr %t8398
  %r8399 = call i64 @rt_m_prefix()
  store i64 %r8399, ptr %t8400
  %r8401 = call i64 @rt_m_sig_wait()
  store i64 %r8401, ptr %t8402
  %r8403 = call i64 @rt_task_fail()
  store i64 %r8403, ptr %t8404
  %r8405 = load i64, ptr %t8404
  ret i64 %r8405
L8406:
  store i64 0, ptr %t8393
  br label %L8396
L8396:
  br label %L8227
L8228:
  ret i64 0
}
@train_zero = private constant [1 x i64] zeroinitializer

