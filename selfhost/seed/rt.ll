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
  switch i64 %ek, label %cdef [ i64 1001, label %cs1 ]
cs1:
  %cp1 = inttoptr i64 %w to ptr
  %cr1 = call i64 @rt_box_mem(ptr %cp1, i64 0)
  ret i64 %cr1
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
  switch i64 %ek, label %ddef [ i64 1001, label %ds1 ]
ds1:
  call i64 @rt_box_free(i64 %w)
  ret void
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
declare i64 @tr_at(i64, i64, i64)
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
declare i64 @calloc(i64, i64)
declare i64 @memmove(i64, i64, i64)
declare i64 @realloc(i64, i64)
declare void @free(i64)
declare i64 @memcpy(i64, i64, i64)
declare i32 @memcmp(i64, i64, i64)
declare i32 @tr_say(i64, i64)
declare void @exit(i32)
define i64 @rt_peek8(i64 %a49) {
entry:
  %t142 = alloca i64
  %t144 = alloca i64
  %t148 = alloca i64
  store i64 %a49, ptr %t142
  %r143 = load i64, ptr %t142
  store i64 %r143, ptr %t144
  %r145 = load i64, ptr %t144
  %r146 = load i64, ptr %t144
  %r147 = call i64 @tr_peek8(i64 %r146)
  store i64 %r147, ptr %t148
  %r149 = load i64, ptr %t148
  ret i64 %r149
}
define i64 @rt_poke8(i64 %a50,i64 %a51) {
entry:
  %t150 = alloca i64
  %t151 = alloca i64
  %t153 = alloca i64
  %t156 = alloca i64
  store i64 %a50, ptr %t150
  store i64 %a51, ptr %t151
  %r152 = load i64, ptr %t150
  store i64 %r152, ptr %t153
  %r154 = load i64, ptr %t153
  %r155 = load i64, ptr %t151
  store i64 %r155, ptr %t156
  %r157 = load i64, ptr %t156
  %r158 = load i64, ptr %t153
  %r159 = load i64, ptr %t156
  call void @tr_poke8(i64 %r158, i64 %r159)
  ret i64 0
}
define i64 @rt_peek(i64 %a52) {
entry:
  %t160 = alloca i64
  %t162 = alloca i64
  %t166 = alloca i64
  store i64 %a52, ptr %t160
  %r161 = load i64, ptr %t160
  store i64 %r161, ptr %t162
  %r163 = load i64, ptr %t162
  %r164 = load i64, ptr %t162
  %r165 = call i64 @tr_peek64(i64 %r164)
  store i64 %r165, ptr %t166
  %r167 = load i64, ptr %t166
  ret i64 %r167
}
define i64 @rt_poke(i64 %a53,i64 %a54) {
entry:
  %t168 = alloca i64
  %t169 = alloca i64
  %t171 = alloca i64
  %t174 = alloca i64
  store i64 %a53, ptr %t168
  store i64 %a54, ptr %t169
  %r170 = load i64, ptr %t168
  store i64 %r170, ptr %t171
  %r172 = load i64, ptr %t171
  %r173 = load i64, ptr %t169
  store i64 %r173, ptr %t174
  %r175 = load i64, ptr %t174
  %r176 = load i64, ptr %t171
  %r177 = load i64, ptr %t174
  call void @tr_poke64(i64 %r176, i64 %r177)
  ret i64 0
}
define i64 @rt_at(i64 %a55,i64 %a56) {
entry:
  %t178 = alloca i64
  %t179 = alloca i64
  %t181 = alloca i64
  %t184 = alloca i64
  %t186 = alloca i64
  %t192 = alloca i64
  store i64 %a55, ptr %t178
  store i64 %a56, ptr %t179
  %r180 = load i64, ptr %t178
  store i64 %r180, ptr %t181
  %r182 = load i64, ptr %t181
  %r183 = load i64, ptr %t179
  store i64 %r183, ptr %t184
  %r185 = load i64, ptr %t184
  store i64 8, ptr %t186
  %r187 = load i64, ptr %t186
  %r188 = load i64, ptr %t181
  %r189 = load i64, ptr %t184
  %r190 = load i64, ptr %t186
  %r191 = call i64 @tr_at(i64 %r188, i64 %r189, i64 %r190)
  store i64 %r191, ptr %t192
  %r193 = load i64, ptr %t192
  ret i64 %r193
}
define i64 @rt_slot(i64 %a57,i64 %a58,i64 %a59) {
entry:
  %t194 = alloca i64
  %t195 = alloca i64
  %t196 = alloca i64
  %t198 = alloca i64
  %t201 = alloca i64
  %t204 = alloca i64
  %t210 = alloca i64
  store i64 %a57, ptr %t194
  store i64 %a58, ptr %t195
  store i64 %a59, ptr %t196
  %r197 = load i64, ptr %t194
  store i64 %r197, ptr %t198
  %r199 = load i64, ptr %t198
  %r200 = load i64, ptr %t195
  store i64 %r200, ptr %t201
  %r202 = load i64, ptr %t201
  %r203 = load i64, ptr %t196
  store i64 %r203, ptr %t204
  %r205 = load i64, ptr %t204
  %r206 = load i64, ptr %t198
  %r207 = load i64, ptr %t201
  %r208 = load i64, ptr %t204
  %r209 = call i64 @tr_at(i64 %r206, i64 %r207, i64 %r208)
  store i64 %r209, ptr %t210
  %r211 = load i64, ptr %t210
  ret i64 %r211
}
define i64 @rt_err(i64 %a60) {
entry:
  %t212 = alloca i64
  %t214 = alloca i64
  store i64 %a60, ptr %t212
  %r213 = load i64, ptr %t212
  store i64 %r213, ptr %t214
  %r215 = load i64, ptr %t214
  %r216 = load i64, ptr %t214
  call void @tr_err(i64 %r216)
  ret i64 0
}
define i64 @rt_quit(i64 %a61) {
entry:
  %t217 = alloca i64
  %t219 = alloca i64
  store i64 %a61, ptr %t217
  %r218 = load i64, ptr %t217
  store i64 %r218, ptr %t219
  %r220 = load i64, ptr %t219
  %r221 = load i64, ptr %t219
  %r222 = trunc i64 %r221 to i32
  call void @exit(i32 %r222)
  ret i64 0
}
define i64 @rt_st(i64 %a62) {
entry:
  %t223 = alloca i64
  %t225 = alloca i64
  %t227 = alloca i64
  %t229 = alloca i64
  %t232 = alloca i64
  %t235 = alloca i64
  %t238 = alloca i64
  store i64 %a62, ptr %t223
  %r224 = call i64 @tr_state()
  store i64 %r224, ptr %t225
  %r226 = load i64, ptr %t225
  store i64 %r226, ptr %t227
  %r228 = load i64, ptr %t227
  store i64 %r228, ptr %t229
  %r230 = load i64, ptr %t229
  %r231 = load i64, ptr %t223
  store i64 %r231, ptr %t232
  %r233 = load i64, ptr %t232
  %r234 = call i64 @rt_at(i64 %r230,i64 %r233)
  store i64 %r234, ptr %t235
  %r236 = load i64, ptr %t235
  %r237 = call i64 @rt_peek(i64 %r236)
  store i64 %r237, ptr %t238
  %r239 = load i64, ptr %t238
  ret i64 %r239
}
define i64 @rt_set_st(i64 %a63,i64 %a64) {
entry:
  %t240 = alloca i64
  %t241 = alloca i64
  %t243 = alloca i64
  %t245 = alloca i64
  %t247 = alloca i64
  %t250 = alloca i64
  %t253 = alloca i64
  %t256 = alloca i64
  %t259 = alloca i64
  store i64 %a63, ptr %t240
  store i64 %a64, ptr %t241
  %r242 = call i64 @tr_state()
  store i64 %r242, ptr %t243
  %r244 = load i64, ptr %t243
  store i64 %r244, ptr %t245
  %r246 = load i64, ptr %t245
  store i64 %r246, ptr %t247
  %r248 = load i64, ptr %t247
  %r249 = load i64, ptr %t240
  store i64 %r249, ptr %t250
  %r251 = load i64, ptr %t250
  %r252 = call i64 @rt_at(i64 %r248,i64 %r251)
  store i64 %r252, ptr %t253
  %r254 = load i64, ptr %t253
  %r255 = load i64, ptr %t241
  store i64 %r255, ptr %t256
  %r257 = load i64, ptr %t256
  %r258 = call i64 @rt_poke(i64 %r254,i64 %r257)
  store i64 %r258, ptr %t259
  ret i64 0
}
define i64 @rt_m_alloc() {
entry:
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
  %t316 = alloca i64
  %t319 = alloca i64
  %t320 = alloca i64
  %t323 = alloca i64
  %t324 = alloca i64
  %t327 = alloca i64
  store i64 97, ptr %t260
  %r261 = load i64, ptr %t260
  %r262 = call i64 @rt_err(i64 %r261)
  store i64 %r262, ptr %t263
  store i64 108, ptr %t264
  %r265 = load i64, ptr %t264
  %r266 = call i64 @rt_err(i64 %r265)
  store i64 %r266, ptr %t267
  store i64 108, ptr %t268
  %r269 = load i64, ptr %t268
  %r270 = call i64 @rt_err(i64 %r269)
  store i64 %r270, ptr %t271
  store i64 111, ptr %t272
  %r273 = load i64, ptr %t272
  %r274 = call i64 @rt_err(i64 %r273)
  store i64 %r274, ptr %t275
  store i64 99, ptr %t276
  %r277 = load i64, ptr %t276
  %r278 = call i64 @rt_err(i64 %r277)
  store i64 %r278, ptr %t279
  store i64 97, ptr %t280
  %r281 = load i64, ptr %t280
  %r282 = call i64 @rt_err(i64 %r281)
  store i64 %r282, ptr %t283
  store i64 116, ptr %t284
  %r285 = load i64, ptr %t284
  %r286 = call i64 @rt_err(i64 %r285)
  store i64 %r286, ptr %t287
  store i64 105, ptr %t288
  %r289 = load i64, ptr %t288
  %r290 = call i64 @rt_err(i64 %r289)
  store i64 %r290, ptr %t291
  store i64 111, ptr %t292
  %r293 = load i64, ptr %t292
  %r294 = call i64 @rt_err(i64 %r293)
  store i64 %r294, ptr %t295
  store i64 110, ptr %t296
  %r297 = load i64, ptr %t296
  %r298 = call i64 @rt_err(i64 %r297)
  store i64 %r298, ptr %t299
  store i64 32, ptr %t300
  %r301 = load i64, ptr %t300
  %r302 = call i64 @rt_err(i64 %r301)
  store i64 %r302, ptr %t303
  store i64 102, ptr %t304
  %r305 = load i64, ptr %t304
  %r306 = call i64 @rt_err(i64 %r305)
  store i64 %r306, ptr %t307
  store i64 97, ptr %t308
  %r309 = load i64, ptr %t308
  %r310 = call i64 @rt_err(i64 %r309)
  store i64 %r310, ptr %t311
  store i64 105, ptr %t312
  %r313 = load i64, ptr %t312
  %r314 = call i64 @rt_err(i64 %r313)
  store i64 %r314, ptr %t315
  store i64 108, ptr %t316
  %r317 = load i64, ptr %t316
  %r318 = call i64 @rt_err(i64 %r317)
  store i64 %r318, ptr %t319
  store i64 101, ptr %t320
  %r321 = load i64, ptr %t320
  %r322 = call i64 @rt_err(i64 %r321)
  store i64 %r322, ptr %t323
  store i64 100, ptr %t324
  %r325 = load i64, ptr %t324
  %r326 = call i64 @rt_err(i64 %r325)
  store i64 %r326, ptr %t327
  ret i64 0
}
define i64 @rt_m_str_range() {
entry:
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
  %t420 = alloca i64
  %t423 = alloca i64
  %t424 = alloca i64
  %t427 = alloca i64
  %t428 = alloca i64
  %t431 = alloca i64
  store i64 115, ptr %t328
  %r329 = load i64, ptr %t328
  %r330 = call i64 @rt_err(i64 %r329)
  store i64 %r330, ptr %t331
  store i64 116, ptr %t332
  %r333 = load i64, ptr %t332
  %r334 = call i64 @rt_err(i64 %r333)
  store i64 %r334, ptr %t335
  store i64 114, ptr %t336
  %r337 = load i64, ptr %t336
  %r338 = call i64 @rt_err(i64 %r337)
  store i64 %r338, ptr %t339
  store i64 105, ptr %t340
  %r341 = load i64, ptr %t340
  %r342 = call i64 @rt_err(i64 %r341)
  store i64 %r342, ptr %t343
  store i64 110, ptr %t344
  %r345 = load i64, ptr %t344
  %r346 = call i64 @rt_err(i64 %r345)
  store i64 %r346, ptr %t347
  store i64 103, ptr %t348
  %r349 = load i64, ptr %t348
  %r350 = call i64 @rt_err(i64 %r349)
  store i64 %r350, ptr %t351
  store i64 32, ptr %t352
  %r353 = load i64, ptr %t352
  %r354 = call i64 @rt_err(i64 %r353)
  store i64 %r354, ptr %t355
  store i64 104, ptr %t356
  %r357 = load i64, ptr %t356
  %r358 = call i64 @rt_err(i64 %r357)
  store i64 %r358, ptr %t359
  store i64 97, ptr %t360
  %r361 = load i64, ptr %t360
  %r362 = call i64 @rt_err(i64 %r361)
  store i64 %r362, ptr %t363
  store i64 110, ptr %t364
  %r365 = load i64, ptr %t364
  %r366 = call i64 @rt_err(i64 %r365)
  store i64 %r366, ptr %t367
  store i64 100, ptr %t368
  %r369 = load i64, ptr %t368
  %r370 = call i64 @rt_err(i64 %r369)
  store i64 %r370, ptr %t371
  store i64 108, ptr %t372
  %r373 = load i64, ptr %t372
  %r374 = call i64 @rt_err(i64 %r373)
  store i64 %r374, ptr %t375
  store i64 101, ptr %t376
  %r377 = load i64, ptr %t376
  %r378 = call i64 @rt_err(i64 %r377)
  store i64 %r378, ptr %t379
  store i64 32, ptr %t380
  %r381 = load i64, ptr %t380
  %r382 = call i64 @rt_err(i64 %r381)
  store i64 %r382, ptr %t383
  store i64 111, ptr %t384
  %r385 = load i64, ptr %t384
  %r386 = call i64 @rt_err(i64 %r385)
  store i64 %r386, ptr %t387
  store i64 117, ptr %t388
  %r389 = load i64, ptr %t388
  %r390 = call i64 @rt_err(i64 %r389)
  store i64 %r390, ptr %t391
  store i64 116, ptr %t392
  %r393 = load i64, ptr %t392
  %r394 = call i64 @rt_err(i64 %r393)
  store i64 %r394, ptr %t395
  store i64 32, ptr %t396
  %r397 = load i64, ptr %t396
  %r398 = call i64 @rt_err(i64 %r397)
  store i64 %r398, ptr %t399
  store i64 111, ptr %t400
  %r401 = load i64, ptr %t400
  %r402 = call i64 @rt_err(i64 %r401)
  store i64 %r402, ptr %t403
  store i64 102, ptr %t404
  %r405 = load i64, ptr %t404
  %r406 = call i64 @rt_err(i64 %r405)
  store i64 %r406, ptr %t407
  store i64 32, ptr %t408
  %r409 = load i64, ptr %t408
  %r410 = call i64 @rt_err(i64 %r409)
  store i64 %r410, ptr %t411
  store i64 114, ptr %t412
  %r413 = load i64, ptr %t412
  %r414 = call i64 @rt_err(i64 %r413)
  store i64 %r414, ptr %t415
  store i64 97, ptr %t416
  %r417 = load i64, ptr %t416
  %r418 = call i64 @rt_err(i64 %r417)
  store i64 %r418, ptr %t419
  store i64 110, ptr %t420
  %r421 = load i64, ptr %t420
  %r422 = call i64 @rt_err(i64 %r421)
  store i64 %r422, ptr %t423
  store i64 103, ptr %t424
  %r425 = load i64, ptr %t424
  %r426 = call i64 @rt_err(i64 %r425)
  store i64 %r426, ptr %t427
  store i64 101, ptr %t428
  %r429 = load i64, ptr %t428
  %r430 = call i64 @rt_err(i64 %r429)
  store i64 %r430, ptr %t431
  ret i64 0
}
define i64 @rt_m_str_freed() {
entry:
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
  %t504 = alloca i64
  %t507 = alloca i64
  %t508 = alloca i64
  %t511 = alloca i64
  %t512 = alloca i64
  %t515 = alloca i64
  store i64 117, ptr %t432
  %r433 = load i64, ptr %t432
  %r434 = call i64 @rt_err(i64 %r433)
  store i64 %r434, ptr %t435
  store i64 115, ptr %t436
  %r437 = load i64, ptr %t436
  %r438 = call i64 @rt_err(i64 %r437)
  store i64 %r438, ptr %t439
  store i64 101, ptr %t440
  %r441 = load i64, ptr %t440
  %r442 = call i64 @rt_err(i64 %r441)
  store i64 %r442, ptr %t443
  store i64 32, ptr %t444
  %r445 = load i64, ptr %t444
  %r446 = call i64 @rt_err(i64 %r445)
  store i64 %r446, ptr %t447
  store i64 111, ptr %t448
  %r449 = load i64, ptr %t448
  %r450 = call i64 @rt_err(i64 %r449)
  store i64 %r450, ptr %t451
  store i64 102, ptr %t452
  %r453 = load i64, ptr %t452
  %r454 = call i64 @rt_err(i64 %r453)
  store i64 %r454, ptr %t455
  store i64 32, ptr %t456
  %r457 = load i64, ptr %t456
  %r458 = call i64 @rt_err(i64 %r457)
  store i64 %r458, ptr %t459
  store i64 97, ptr %t460
  %r461 = load i64, ptr %t460
  %r462 = call i64 @rt_err(i64 %r461)
  store i64 %r462, ptr %t463
  store i64 32, ptr %t464
  %r465 = load i64, ptr %t464
  %r466 = call i64 @rt_err(i64 %r465)
  store i64 %r466, ptr %t467
  store i64 102, ptr %t468
  %r469 = load i64, ptr %t468
  %r470 = call i64 @rt_err(i64 %r469)
  store i64 %r470, ptr %t471
  store i64 114, ptr %t472
  %r473 = load i64, ptr %t472
  %r474 = call i64 @rt_err(i64 %r473)
  store i64 %r474, ptr %t475
  store i64 101, ptr %t476
  %r477 = load i64, ptr %t476
  %r478 = call i64 @rt_err(i64 %r477)
  store i64 %r478, ptr %t479
  store i64 101, ptr %t480
  %r481 = load i64, ptr %t480
  %r482 = call i64 @rt_err(i64 %r481)
  store i64 %r482, ptr %t483
  store i64 100, ptr %t484
  %r485 = load i64, ptr %t484
  %r486 = call i64 @rt_err(i64 %r485)
  store i64 %r486, ptr %t487
  store i64 32, ptr %t488
  %r489 = load i64, ptr %t488
  %r490 = call i64 @rt_err(i64 %r489)
  store i64 %r490, ptr %t491
  store i64 83, ptr %t492
  %r493 = load i64, ptr %t492
  %r494 = call i64 @rt_err(i64 %r493)
  store i64 %r494, ptr %t495
  store i64 116, ptr %t496
  %r497 = load i64, ptr %t496
  %r498 = call i64 @rt_err(i64 %r497)
  store i64 %r498, ptr %t499
  store i64 114, ptr %t500
  %r501 = load i64, ptr %t500
  %r502 = call i64 @rt_err(i64 %r501)
  store i64 %r502, ptr %t503
  store i64 105, ptr %t504
  %r505 = load i64, ptr %t504
  %r506 = call i64 @rt_err(i64 %r505)
  store i64 %r506, ptr %t507
  store i64 110, ptr %t508
  %r509 = load i64, ptr %t508
  %r510 = call i64 @rt_err(i64 %r509)
  store i64 %r510, ptr %t511
  store i64 103, ptr %t512
  %r513 = load i64, ptr %t512
  %r514 = call i64 @rt_err(i64 %r513)
  store i64 %r514, ptr %t515
  ret i64 0
}
define i64 @rt_m_vec_range() {
entry:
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
  %t596 = alloca i64
  %t599 = alloca i64
  %t600 = alloca i64
  %t603 = alloca i64
  %t604 = alloca i64
  %t607 = alloca i64
  store i64 118, ptr %t516
  %r517 = load i64, ptr %t516
  %r518 = call i64 @rt_err(i64 %r517)
  store i64 %r518, ptr %t519
  store i64 101, ptr %t520
  %r521 = load i64, ptr %t520
  %r522 = call i64 @rt_err(i64 %r521)
  store i64 %r522, ptr %t523
  store i64 99, ptr %t524
  %r525 = load i64, ptr %t524
  %r526 = call i64 @rt_err(i64 %r525)
  store i64 %r526, ptr %t527
  store i64 32, ptr %t528
  %r529 = load i64, ptr %t528
  %r530 = call i64 @rt_err(i64 %r529)
  store i64 %r530, ptr %t531
  store i64 104, ptr %t532
  %r533 = load i64, ptr %t532
  %r534 = call i64 @rt_err(i64 %r533)
  store i64 %r534, ptr %t535
  store i64 97, ptr %t536
  %r537 = load i64, ptr %t536
  %r538 = call i64 @rt_err(i64 %r537)
  store i64 %r538, ptr %t539
  store i64 110, ptr %t540
  %r541 = load i64, ptr %t540
  %r542 = call i64 @rt_err(i64 %r541)
  store i64 %r542, ptr %t543
  store i64 100, ptr %t544
  %r545 = load i64, ptr %t544
  %r546 = call i64 @rt_err(i64 %r545)
  store i64 %r546, ptr %t547
  store i64 108, ptr %t548
  %r549 = load i64, ptr %t548
  %r550 = call i64 @rt_err(i64 %r549)
  store i64 %r550, ptr %t551
  store i64 101, ptr %t552
  %r553 = load i64, ptr %t552
  %r554 = call i64 @rt_err(i64 %r553)
  store i64 %r554, ptr %t555
  store i64 32, ptr %t556
  %r557 = load i64, ptr %t556
  %r558 = call i64 @rt_err(i64 %r557)
  store i64 %r558, ptr %t559
  store i64 111, ptr %t560
  %r561 = load i64, ptr %t560
  %r562 = call i64 @rt_err(i64 %r561)
  store i64 %r562, ptr %t563
  store i64 117, ptr %t564
  %r565 = load i64, ptr %t564
  %r566 = call i64 @rt_err(i64 %r565)
  store i64 %r566, ptr %t567
  store i64 116, ptr %t568
  %r569 = load i64, ptr %t568
  %r570 = call i64 @rt_err(i64 %r569)
  store i64 %r570, ptr %t571
  store i64 32, ptr %t572
  %r573 = load i64, ptr %t572
  %r574 = call i64 @rt_err(i64 %r573)
  store i64 %r574, ptr %t575
  store i64 111, ptr %t576
  %r577 = load i64, ptr %t576
  %r578 = call i64 @rt_err(i64 %r577)
  store i64 %r578, ptr %t579
  store i64 102, ptr %t580
  %r581 = load i64, ptr %t580
  %r582 = call i64 @rt_err(i64 %r581)
  store i64 %r582, ptr %t583
  store i64 32, ptr %t584
  %r585 = load i64, ptr %t584
  %r586 = call i64 @rt_err(i64 %r585)
  store i64 %r586, ptr %t587
  store i64 114, ptr %t588
  %r589 = load i64, ptr %t588
  %r590 = call i64 @rt_err(i64 %r589)
  store i64 %r590, ptr %t591
  store i64 97, ptr %t592
  %r593 = load i64, ptr %t592
  %r594 = call i64 @rt_err(i64 %r593)
  store i64 %r594, ptr %t595
  store i64 110, ptr %t596
  %r597 = load i64, ptr %t596
  %r598 = call i64 @rt_err(i64 %r597)
  store i64 %r598, ptr %t599
  store i64 103, ptr %t600
  %r601 = load i64, ptr %t600
  %r602 = call i64 @rt_err(i64 %r601)
  store i64 %r602, ptr %t603
  store i64 101, ptr %t604
  %r605 = load i64, ptr %t604
  %r606 = call i64 @rt_err(i64 %r605)
  store i64 %r606, ptr %t607
  ret i64 0
}
define i64 @rt_m_vec_freed() {
entry:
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
  %t668 = alloca i64
  %t671 = alloca i64
  %t672 = alloca i64
  %t675 = alloca i64
  %t676 = alloca i64
  %t679 = alloca i64
  store i64 117, ptr %t608
  %r609 = load i64, ptr %t608
  %r610 = call i64 @rt_err(i64 %r609)
  store i64 %r610, ptr %t611
  store i64 115, ptr %t612
  %r613 = load i64, ptr %t612
  %r614 = call i64 @rt_err(i64 %r613)
  store i64 %r614, ptr %t615
  store i64 101, ptr %t616
  %r617 = load i64, ptr %t616
  %r618 = call i64 @rt_err(i64 %r617)
  store i64 %r618, ptr %t619
  store i64 32, ptr %t620
  %r621 = load i64, ptr %t620
  %r622 = call i64 @rt_err(i64 %r621)
  store i64 %r622, ptr %t623
  store i64 111, ptr %t624
  %r625 = load i64, ptr %t624
  %r626 = call i64 @rt_err(i64 %r625)
  store i64 %r626, ptr %t627
  store i64 102, ptr %t628
  %r629 = load i64, ptr %t628
  %r630 = call i64 @rt_err(i64 %r629)
  store i64 %r630, ptr %t631
  store i64 32, ptr %t632
  %r633 = load i64, ptr %t632
  %r634 = call i64 @rt_err(i64 %r633)
  store i64 %r634, ptr %t635
  store i64 97, ptr %t636
  %r637 = load i64, ptr %t636
  %r638 = call i64 @rt_err(i64 %r637)
  store i64 %r638, ptr %t639
  store i64 32, ptr %t640
  %r641 = load i64, ptr %t640
  %r642 = call i64 @rt_err(i64 %r641)
  store i64 %r642, ptr %t643
  store i64 102, ptr %t644
  %r645 = load i64, ptr %t644
  %r646 = call i64 @rt_err(i64 %r645)
  store i64 %r646, ptr %t647
  store i64 114, ptr %t648
  %r649 = load i64, ptr %t648
  %r650 = call i64 @rt_err(i64 %r649)
  store i64 %r650, ptr %t651
  store i64 101, ptr %t652
  %r653 = load i64, ptr %t652
  %r654 = call i64 @rt_err(i64 %r653)
  store i64 %r654, ptr %t655
  store i64 101, ptr %t656
  %r657 = load i64, ptr %t656
  %r658 = call i64 @rt_err(i64 %r657)
  store i64 %r658, ptr %t659
  store i64 100, ptr %t660
  %r661 = load i64, ptr %t660
  %r662 = call i64 @rt_err(i64 %r661)
  store i64 %r662, ptr %t663
  store i64 32, ptr %t664
  %r665 = load i64, ptr %t664
  %r666 = call i64 @rt_err(i64 %r665)
  store i64 %r666, ptr %t667
  store i64 86, ptr %t668
  %r669 = load i64, ptr %t668
  %r670 = call i64 @rt_err(i64 %r669)
  store i64 %r670, ptr %t671
  store i64 101, ptr %t672
  %r673 = load i64, ptr %t672
  %r674 = call i64 @rt_err(i64 %r673)
  store i64 %r674, ptr %t675
  store i64 99, ptr %t676
  %r677 = load i64, ptr %t676
  %r678 = call i64 @rt_err(i64 %r677)
  store i64 %r678, ptr %t679
  ret i64 0
}
define i64 @rt_m_drop_hook() {
entry:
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
  %t736 = alloca i64
  %t739 = alloca i64
  %t740 = alloca i64
  %t743 = alloca i64
  %t744 = alloca i64
  %t747 = alloca i64
  store i64 109, ptr %t680
  %r681 = load i64, ptr %t680
  %r682 = call i64 @rt_err(i64 %r681)
  store i64 %r682, ptr %t683
  store i64 105, ptr %t684
  %r685 = load i64, ptr %t684
  %r686 = call i64 @rt_err(i64 %r685)
  store i64 %r686, ptr %t687
  store i64 115, ptr %t688
  %r689 = load i64, ptr %t688
  %r690 = call i64 @rt_err(i64 %r689)
  store i64 %r690, ptr %t691
  store i64 115, ptr %t692
  %r693 = load i64, ptr %t692
  %r694 = call i64 @rt_err(i64 %r693)
  store i64 %r694, ptr %t695
  store i64 105, ptr %t696
  %r697 = load i64, ptr %t696
  %r698 = call i64 @rt_err(i64 %r697)
  store i64 %r698, ptr %t699
  store i64 110, ptr %t700
  %r701 = load i64, ptr %t700
  %r702 = call i64 @rt_err(i64 %r701)
  store i64 %r702, ptr %t703
  store i64 103, ptr %t704
  %r705 = load i64, ptr %t704
  %r706 = call i64 @rt_err(i64 %r705)
  store i64 %r706, ptr %t707
  store i64 32, ptr %t708
  %r709 = load i64, ptr %t708
  %r710 = call i64 @rt_err(i64 %r709)
  store i64 %r710, ptr %t711
  store i64 100, ptr %t712
  %r713 = load i64, ptr %t712
  %r714 = call i64 @rt_err(i64 %r713)
  store i64 %r714, ptr %t715
  store i64 114, ptr %t716
  %r717 = load i64, ptr %t716
  %r718 = call i64 @rt_err(i64 %r717)
  store i64 %r718, ptr %t719
  store i64 111, ptr %t720
  %r721 = load i64, ptr %t720
  %r722 = call i64 @rt_err(i64 %r721)
  store i64 %r722, ptr %t723
  store i64 112, ptr %t724
  %r725 = load i64, ptr %t724
  %r726 = call i64 @rt_err(i64 %r725)
  store i64 %r726, ptr %t727
  store i64 32, ptr %t728
  %r729 = load i64, ptr %t728
  %r730 = call i64 @rt_err(i64 %r729)
  store i64 %r730, ptr %t731
  store i64 104, ptr %t732
  %r733 = load i64, ptr %t732
  %r734 = call i64 @rt_err(i64 %r733)
  store i64 %r734, ptr %t735
  store i64 111, ptr %t736
  %r737 = load i64, ptr %t736
  %r738 = call i64 @rt_err(i64 %r737)
  store i64 %r738, ptr %t739
  store i64 111, ptr %t740
  %r741 = load i64, ptr %t740
  %r742 = call i64 @rt_err(i64 %r741)
  store i64 %r742, ptr %t743
  store i64 107, ptr %t744
  %r745 = load i64, ptr %t744
  %r746 = call i64 @rt_err(i64 %r745)
  store i64 %r746, ptr %t747
  ret i64 0
}
define i64 @rt_m_copy_hook() {
entry:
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
  %t804 = alloca i64
  %t807 = alloca i64
  %t808 = alloca i64
  %t811 = alloca i64
  %t812 = alloca i64
  %t815 = alloca i64
  store i64 109, ptr %t748
  %r749 = load i64, ptr %t748
  %r750 = call i64 @rt_err(i64 %r749)
  store i64 %r750, ptr %t751
  store i64 105, ptr %t752
  %r753 = load i64, ptr %t752
  %r754 = call i64 @rt_err(i64 %r753)
  store i64 %r754, ptr %t755
  store i64 115, ptr %t756
  %r757 = load i64, ptr %t756
  %r758 = call i64 @rt_err(i64 %r757)
  store i64 %r758, ptr %t759
  store i64 115, ptr %t760
  %r761 = load i64, ptr %t760
  %r762 = call i64 @rt_err(i64 %r761)
  store i64 %r762, ptr %t763
  store i64 105, ptr %t764
  %r765 = load i64, ptr %t764
  %r766 = call i64 @rt_err(i64 %r765)
  store i64 %r766, ptr %t767
  store i64 110, ptr %t768
  %r769 = load i64, ptr %t768
  %r770 = call i64 @rt_err(i64 %r769)
  store i64 %r770, ptr %t771
  store i64 103, ptr %t772
  %r773 = load i64, ptr %t772
  %r774 = call i64 @rt_err(i64 %r773)
  store i64 %r774, ptr %t775
  store i64 32, ptr %t776
  %r777 = load i64, ptr %t776
  %r778 = call i64 @rt_err(i64 %r777)
  store i64 %r778, ptr %t779
  store i64 99, ptr %t780
  %r781 = load i64, ptr %t780
  %r782 = call i64 @rt_err(i64 %r781)
  store i64 %r782, ptr %t783
  store i64 111, ptr %t784
  %r785 = load i64, ptr %t784
  %r786 = call i64 @rt_err(i64 %r785)
  store i64 %r786, ptr %t787
  store i64 112, ptr %t788
  %r789 = load i64, ptr %t788
  %r790 = call i64 @rt_err(i64 %r789)
  store i64 %r790, ptr %t791
  store i64 121, ptr %t792
  %r793 = load i64, ptr %t792
  %r794 = call i64 @rt_err(i64 %r793)
  store i64 %r794, ptr %t795
  store i64 32, ptr %t796
  %r797 = load i64, ptr %t796
  %r798 = call i64 @rt_err(i64 %r797)
  store i64 %r798, ptr %t799
  store i64 104, ptr %t800
  %r801 = load i64, ptr %t800
  %r802 = call i64 @rt_err(i64 %r801)
  store i64 %r802, ptr %t803
  store i64 111, ptr %t804
  %r805 = load i64, ptr %t804
  %r806 = call i64 @rt_err(i64 %r805)
  store i64 %r806, ptr %t807
  store i64 111, ptr %t808
  %r809 = load i64, ptr %t808
  %r810 = call i64 @rt_err(i64 %r809)
  store i64 %r810, ptr %t811
  store i64 107, ptr %t812
  %r813 = load i64, ptr %t812
  %r814 = call i64 @rt_err(i64 %r813)
  store i64 %r814, ptr %t815
  ret i64 0
}
define i64 @rt_m_oob() {
entry:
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
  %t944 = alloca i64
  %t947 = alloca i64
  %t948 = alloca i64
  %t951 = alloca i64
  %t952 = alloca i64
  %t955 = alloca i64
  store i64 105, ptr %t816
  %r817 = load i64, ptr %t816
  %r818 = call i64 @rt_err(i64 %r817)
  store i64 %r818, ptr %t819
  store i64 110, ptr %t820
  %r821 = load i64, ptr %t820
  %r822 = call i64 @rt_err(i64 %r821)
  store i64 %r822, ptr %t823
  store i64 100, ptr %t824
  %r825 = load i64, ptr %t824
  %r826 = call i64 @rt_err(i64 %r825)
  store i64 %r826, ptr %t827
  store i64 101, ptr %t828
  %r829 = load i64, ptr %t828
  %r830 = call i64 @rt_err(i64 %r829)
  store i64 %r830, ptr %t831
  store i64 120, ptr %t832
  %r833 = load i64, ptr %t832
  %r834 = call i64 @rt_err(i64 %r833)
  store i64 %r834, ptr %t835
  store i64 32, ptr %t836
  %r837 = load i64, ptr %t836
  %r838 = call i64 @rt_err(i64 %r837)
  store i64 %r838, ptr %t839
  store i64 111, ptr %t840
  %r841 = load i64, ptr %t840
  %r842 = call i64 @rt_err(i64 %r841)
  store i64 %r842, ptr %t843
  store i64 117, ptr %t844
  %r845 = load i64, ptr %t844
  %r846 = call i64 @rt_err(i64 %r845)
  store i64 %r846, ptr %t847
  store i64 116, ptr %t848
  %r849 = load i64, ptr %t848
  %r850 = call i64 @rt_err(i64 %r849)
  store i64 %r850, ptr %t851
  store i64 32, ptr %t852
  %r853 = load i64, ptr %t852
  %r854 = call i64 @rt_err(i64 %r853)
  store i64 %r854, ptr %t855
  store i64 111, ptr %t856
  %r857 = load i64, ptr %t856
  %r858 = call i64 @rt_err(i64 %r857)
  store i64 %r858, ptr %t859
  store i64 102, ptr %t860
  %r861 = load i64, ptr %t860
  %r862 = call i64 @rt_err(i64 %r861)
  store i64 %r862, ptr %t863
  store i64 32, ptr %t864
  %r865 = load i64, ptr %t864
  %r866 = call i64 @rt_err(i64 %r865)
  store i64 %r866, ptr %t867
  store i64 98, ptr %t868
  %r869 = load i64, ptr %t868
  %r870 = call i64 @rt_err(i64 %r869)
  store i64 %r870, ptr %t871
  store i64 111, ptr %t872
  %r873 = load i64, ptr %t872
  %r874 = call i64 @rt_err(i64 %r873)
  store i64 %r874, ptr %t875
  store i64 117, ptr %t876
  %r877 = load i64, ptr %t876
  %r878 = call i64 @rt_err(i64 %r877)
  store i64 %r878, ptr %t879
  store i64 110, ptr %t880
  %r881 = load i64, ptr %t880
  %r882 = call i64 @rt_err(i64 %r881)
  store i64 %r882, ptr %t883
  store i64 100, ptr %t884
  %r885 = load i64, ptr %t884
  %r886 = call i64 @rt_err(i64 %r885)
  store i64 %r886, ptr %t887
  store i64 115, ptr %t888
  %r889 = load i64, ptr %t888
  %r890 = call i64 @rt_err(i64 %r889)
  store i64 %r890, ptr %t891
  store i64 58, ptr %t892
  %r893 = load i64, ptr %t892
  %r894 = call i64 @rt_err(i64 %r893)
  store i64 %r894, ptr %t895
  store i64 32, ptr %t896
  %r897 = load i64, ptr %t896
  %r898 = call i64 @rt_err(i64 %r897)
  store i64 %r898, ptr %t899
  store i64 116, ptr %t900
  %r901 = load i64, ptr %t900
  %r902 = call i64 @rt_err(i64 %r901)
  store i64 %r902, ptr %t903
  store i64 104, ptr %t904
  %r905 = load i64, ptr %t904
  %r906 = call i64 @rt_err(i64 %r905)
  store i64 %r906, ptr %t907
  store i64 101, ptr %t908
  %r909 = load i64, ptr %t908
  %r910 = call i64 @rt_err(i64 %r909)
  store i64 %r910, ptr %t911
  store i64 32, ptr %t912
  %r913 = load i64, ptr %t912
  %r914 = call i64 @rt_err(i64 %r913)
  store i64 %r914, ptr %t915
  store i64 108, ptr %t916
  %r917 = load i64, ptr %t916
  %r918 = call i64 @rt_err(i64 %r917)
  store i64 %r918, ptr %t919
  store i64 101, ptr %t920
  %r921 = load i64, ptr %t920
  %r922 = call i64 @rt_err(i64 %r921)
  store i64 %r922, ptr %t923
  store i64 110, ptr %t924
  %r925 = load i64, ptr %t924
  %r926 = call i64 @rt_err(i64 %r925)
  store i64 %r926, ptr %t927
  store i64 103, ptr %t928
  %r929 = load i64, ptr %t928
  %r930 = call i64 @rt_err(i64 %r929)
  store i64 %r930, ptr %t931
  store i64 116, ptr %t932
  %r933 = load i64, ptr %t932
  %r934 = call i64 @rt_err(i64 %r933)
  store i64 %r934, ptr %t935
  store i64 104, ptr %t936
  %r937 = load i64, ptr %t936
  %r938 = call i64 @rt_err(i64 %r937)
  store i64 %r938, ptr %t939
  store i64 32, ptr %t940
  %r941 = load i64, ptr %t940
  %r942 = call i64 @rt_err(i64 %r941)
  store i64 %r942, ptr %t943
  store i64 105, ptr %t944
  %r945 = load i64, ptr %t944
  %r946 = call i64 @rt_err(i64 %r945)
  store i64 %r946, ptr %t947
  store i64 115, ptr %t948
  %r949 = load i64, ptr %t948
  %r950 = call i64 @rt_err(i64 %r949)
  store i64 %r950, ptr %t951
  store i64 32, ptr %t952
  %r953 = load i64, ptr %t952
  %r954 = call i64 @rt_err(i64 %r953)
  store i64 %r954, ptr %t955
  ret i64 0
}
define i64 @rt_m_vec_index() {
entry:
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
  %t1032 = alloca i64
  %t1035 = alloca i64
  %t1036 = alloca i64
  %t1039 = alloca i64
  %t1040 = alloca i64
  %t1043 = alloca i64
  store i64 118, ptr %t956
  %r957 = load i64, ptr %t956
  %r958 = call i64 @rt_err(i64 %r957)
  store i64 %r958, ptr %t959
  store i64 101, ptr %t960
  %r961 = load i64, ptr %t960
  %r962 = call i64 @rt_err(i64 %r961)
  store i64 %r962, ptr %t963
  store i64 99, ptr %t964
  %r965 = load i64, ptr %t964
  %r966 = call i64 @rt_err(i64 %r965)
  store i64 %r966, ptr %t967
  store i64 32, ptr %t968
  %r969 = load i64, ptr %t968
  %r970 = call i64 @rt_err(i64 %r969)
  store i64 %r970, ptr %t971
  store i64 105, ptr %t972
  %r973 = load i64, ptr %t972
  %r974 = call i64 @rt_err(i64 %r973)
  store i64 %r974, ptr %t975
  store i64 110, ptr %t976
  %r977 = load i64, ptr %t976
  %r978 = call i64 @rt_err(i64 %r977)
  store i64 %r978, ptr %t979
  store i64 100, ptr %t980
  %r981 = load i64, ptr %t980
  %r982 = call i64 @rt_err(i64 %r981)
  store i64 %r982, ptr %t983
  store i64 101, ptr %t984
  %r985 = load i64, ptr %t984
  %r986 = call i64 @rt_err(i64 %r985)
  store i64 %r986, ptr %t987
  store i64 120, ptr %t988
  %r989 = load i64, ptr %t988
  %r990 = call i64 @rt_err(i64 %r989)
  store i64 %r990, ptr %t991
  store i64 32, ptr %t992
  %r993 = load i64, ptr %t992
  %r994 = call i64 @rt_err(i64 %r993)
  store i64 %r994, ptr %t995
  store i64 111, ptr %t996
  %r997 = load i64, ptr %t996
  %r998 = call i64 @rt_err(i64 %r997)
  store i64 %r998, ptr %t999
  store i64 117, ptr %t1000
  %r1001 = load i64, ptr %t1000
  %r1002 = call i64 @rt_err(i64 %r1001)
  store i64 %r1002, ptr %t1003
  store i64 116, ptr %t1004
  %r1005 = load i64, ptr %t1004
  %r1006 = call i64 @rt_err(i64 %r1005)
  store i64 %r1006, ptr %t1007
  store i64 32, ptr %t1008
  %r1009 = load i64, ptr %t1008
  %r1010 = call i64 @rt_err(i64 %r1009)
  store i64 %r1010, ptr %t1011
  store i64 111, ptr %t1012
  %r1013 = load i64, ptr %t1012
  %r1014 = call i64 @rt_err(i64 %r1013)
  store i64 %r1014, ptr %t1015
  store i64 102, ptr %t1016
  %r1017 = load i64, ptr %t1016
  %r1018 = call i64 @rt_err(i64 %r1017)
  store i64 %r1018, ptr %t1019
  store i64 32, ptr %t1020
  %r1021 = load i64, ptr %t1020
  %r1022 = call i64 @rt_err(i64 %r1021)
  store i64 %r1022, ptr %t1023
  store i64 114, ptr %t1024
  %r1025 = load i64, ptr %t1024
  %r1026 = call i64 @rt_err(i64 %r1025)
  store i64 %r1026, ptr %t1027
  store i64 97, ptr %t1028
  %r1029 = load i64, ptr %t1028
  %r1030 = call i64 @rt_err(i64 %r1029)
  store i64 %r1030, ptr %t1031
  store i64 110, ptr %t1032
  %r1033 = load i64, ptr %t1032
  %r1034 = call i64 @rt_err(i64 %r1033)
  store i64 %r1034, ptr %t1035
  store i64 103, ptr %t1036
  %r1037 = load i64, ptr %t1036
  %r1038 = call i64 @rt_err(i64 %r1037)
  store i64 %r1038, ptr %t1039
  store i64 101, ptr %t1040
  %r1041 = load i64, ptr %t1040
  %r1042 = call i64 @rt_err(i64 %r1041)
  store i64 %r1042, ptr %t1043
  ret i64 0
}
define i64 @rt_m_pop() {
entry:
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
  %t1116 = alloca i64
  %t1119 = alloca i64
  %t1120 = alloca i64
  %t1123 = alloca i64
  %t1124 = alloca i64
  %t1127 = alloca i64
  store i64 112, ptr %t1044
  %r1045 = load i64, ptr %t1044
  %r1046 = call i64 @rt_err(i64 %r1045)
  store i64 %r1046, ptr %t1047
  store i64 111, ptr %t1048
  %r1049 = load i64, ptr %t1048
  %r1050 = call i64 @rt_err(i64 %r1049)
  store i64 %r1050, ptr %t1051
  store i64 112, ptr %t1052
  %r1053 = load i64, ptr %t1052
  %r1054 = call i64 @rt_err(i64 %r1053)
  store i64 %r1054, ptr %t1055
  store i64 32, ptr %t1056
  %r1057 = load i64, ptr %t1056
  %r1058 = call i64 @rt_err(i64 %r1057)
  store i64 %r1058, ptr %t1059
  store i64 102, ptr %t1060
  %r1061 = load i64, ptr %t1060
  %r1062 = call i64 @rt_err(i64 %r1061)
  store i64 %r1062, ptr %t1063
  store i64 114, ptr %t1064
  %r1065 = load i64, ptr %t1064
  %r1066 = call i64 @rt_err(i64 %r1065)
  store i64 %r1066, ptr %t1067
  store i64 111, ptr %t1068
  %r1069 = load i64, ptr %t1068
  %r1070 = call i64 @rt_err(i64 %r1069)
  store i64 %r1070, ptr %t1071
  store i64 109, ptr %t1072
  %r1073 = load i64, ptr %t1072
  %r1074 = call i64 @rt_err(i64 %r1073)
  store i64 %r1074, ptr %t1075
  store i64 32, ptr %t1076
  %r1077 = load i64, ptr %t1076
  %r1078 = call i64 @rt_err(i64 %r1077)
  store i64 %r1078, ptr %t1079
  store i64 101, ptr %t1080
  %r1081 = load i64, ptr %t1080
  %r1082 = call i64 @rt_err(i64 %r1081)
  store i64 %r1082, ptr %t1083
  store i64 109, ptr %t1084
  %r1085 = load i64, ptr %t1084
  %r1086 = call i64 @rt_err(i64 %r1085)
  store i64 %r1086, ptr %t1087
  store i64 112, ptr %t1088
  %r1089 = load i64, ptr %t1088
  %r1090 = call i64 @rt_err(i64 %r1089)
  store i64 %r1090, ptr %t1091
  store i64 116, ptr %t1092
  %r1093 = load i64, ptr %t1092
  %r1094 = call i64 @rt_err(i64 %r1093)
  store i64 %r1094, ptr %t1095
  store i64 121, ptr %t1096
  %r1097 = load i64, ptr %t1096
  %r1098 = call i64 @rt_err(i64 %r1097)
  store i64 %r1098, ptr %t1099
  store i64 32, ptr %t1100
  %r1101 = load i64, ptr %t1100
  %r1102 = call i64 @rt_err(i64 %r1101)
  store i64 %r1102, ptr %t1103
  store i64 118, ptr %t1104
  %r1105 = load i64, ptr %t1104
  %r1106 = call i64 @rt_err(i64 %r1105)
  store i64 %r1106, ptr %t1107
  store i64 101, ptr %t1108
  %r1109 = load i64, ptr %t1108
  %r1110 = call i64 @rt_err(i64 %r1109)
  store i64 %r1110, ptr %t1111
  store i64 99, ptr %t1112
  %r1113 = load i64, ptr %t1112
  %r1114 = call i64 @rt_err(i64 %r1113)
  store i64 %r1114, ptr %t1115
  store i64 116, ptr %t1116
  %r1117 = load i64, ptr %t1116
  %r1118 = call i64 @rt_err(i64 %r1117)
  store i64 %r1118, ptr %t1119
  store i64 111, ptr %t1120
  %r1121 = load i64, ptr %t1120
  %r1122 = call i64 @rt_err(i64 %r1121)
  store i64 %r1122, ptr %t1123
  store i64 114, ptr %t1124
  %r1125 = load i64, ptr %t1124
  %r1126 = call i64 @rt_err(i64 %r1125)
  store i64 %r1126, ptr %t1127
  ret i64 0
}
define i64 @rt_m_slice() {
entry:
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
  %t1192 = alloca i64
  %t1195 = alloca i64
  %t1196 = alloca i64
  %t1199 = alloca i64
  %t1200 = alloca i64
  %t1203 = alloca i64
  store i64 115, ptr %t1128
  %r1129 = load i64, ptr %t1128
  %r1130 = call i64 @rt_err(i64 %r1129)
  store i64 %r1130, ptr %t1131
  store i64 108, ptr %t1132
  %r1133 = load i64, ptr %t1132
  %r1134 = call i64 @rt_err(i64 %r1133)
  store i64 %r1134, ptr %t1135
  store i64 105, ptr %t1136
  %r1137 = load i64, ptr %t1136
  %r1138 = call i64 @rt_err(i64 %r1137)
  store i64 %r1138, ptr %t1139
  store i64 99, ptr %t1140
  %r1141 = load i64, ptr %t1140
  %r1142 = call i64 @rt_err(i64 %r1141)
  store i64 %r1142, ptr %t1143
  store i64 101, ptr %t1144
  %r1145 = load i64, ptr %t1144
  %r1146 = call i64 @rt_err(i64 %r1145)
  store i64 %r1146, ptr %t1147
  store i64 32, ptr %t1148
  %r1149 = load i64, ptr %t1148
  %r1150 = call i64 @rt_err(i64 %r1149)
  store i64 %r1150, ptr %t1151
  store i64 111, ptr %t1152
  %r1153 = load i64, ptr %t1152
  %r1154 = call i64 @rt_err(i64 %r1153)
  store i64 %r1154, ptr %t1155
  store i64 117, ptr %t1156
  %r1157 = load i64, ptr %t1156
  %r1158 = call i64 @rt_err(i64 %r1157)
  store i64 %r1158, ptr %t1159
  store i64 116, ptr %t1160
  %r1161 = load i64, ptr %t1160
  %r1162 = call i64 @rt_err(i64 %r1161)
  store i64 %r1162, ptr %t1163
  store i64 32, ptr %t1164
  %r1165 = load i64, ptr %t1164
  %r1166 = call i64 @rt_err(i64 %r1165)
  store i64 %r1166, ptr %t1167
  store i64 111, ptr %t1168
  %r1169 = load i64, ptr %t1168
  %r1170 = call i64 @rt_err(i64 %r1169)
  store i64 %r1170, ptr %t1171
  store i64 102, ptr %t1172
  %r1173 = load i64, ptr %t1172
  %r1174 = call i64 @rt_err(i64 %r1173)
  store i64 %r1174, ptr %t1175
  store i64 32, ptr %t1176
  %r1177 = load i64, ptr %t1176
  %r1178 = call i64 @rt_err(i64 %r1177)
  store i64 %r1178, ptr %t1179
  store i64 98, ptr %t1180
  %r1181 = load i64, ptr %t1180
  %r1182 = call i64 @rt_err(i64 %r1181)
  store i64 %r1182, ptr %t1183
  store i64 111, ptr %t1184
  %r1185 = load i64, ptr %t1184
  %r1186 = call i64 @rt_err(i64 %r1185)
  store i64 %r1186, ptr %t1187
  store i64 117, ptr %t1188
  %r1189 = load i64, ptr %t1188
  %r1190 = call i64 @rt_err(i64 %r1189)
  store i64 %r1190, ptr %t1191
  store i64 110, ptr %t1192
  %r1193 = load i64, ptr %t1192
  %r1194 = call i64 @rt_err(i64 %r1193)
  store i64 %r1194, ptr %t1195
  store i64 100, ptr %t1196
  %r1197 = load i64, ptr %t1196
  %r1198 = call i64 @rt_err(i64 %r1197)
  store i64 %r1198, ptr %t1199
  store i64 115, ptr %t1200
  %r1201 = load i64, ptr %t1200
  %r1202 = call i64 @rt_err(i64 %r1201)
  store i64 %r1202, ptr %t1203
  ret i64 0
}
define i64 @rt_m_prefix() {
entry:
  %t1204 = alloca i64
  %t1207 = alloca i64
  %t1208 = alloca i64
  %t1213 = alloca i64
  %t1220 = alloca i64
  %t1222 = alloca i64
  %t1225 = alloca i64
  %t1216 = alloca i64
  %t1227 = alloca i64
  store i64 15, ptr %t1204
  %r1205 = load i64, ptr %t1204
  %r1206 = call i64 @rt_st(i64 %r1205)
  store i64 %r1206, ptr %t1207
  store i64 0, ptr %t1208
  %r1209 = load i64, ptr %t1207
  %r1210 = load i64, ptr %t1208
  %r1211 = icmp eq i64 %r1209, %r1210
  %r1212 = zext i1 %r1211 to i64
  store i64 %r1212, ptr %t1213
  %r1214 = load i64, ptr %t1213
  %r1215 = icmp ne i64 %r1214, 0
  store i64 zeroinitializer, ptr %t1216
  br i1 %r1215, label %L1217, label %L1219
L1217:
  store i64 15, ptr %t1220
  %r1221 = load i64, ptr %t1220
  store i64 1, ptr %t1222
  %r1223 = load i64, ptr %t1222
  %r1224 = call i64 @rt_set_st(i64 %r1221,i64 %r1223)
  store i64 %r1224, ptr %t1225
  call void @tr_panic_enter()
  store i64 0, ptr %t1216
  br label %L1219
L1219:
  %r1226 = call i64 @rt_m_prefix_text()
  store i64 %r1226, ptr %t1227
  ret i64 0
}
define i64 @rt_m_prefix_text() {
entry:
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
  %t1280 = alloca i64
  %t1283 = alloca i64
  store i64 116, ptr %t1228
  %r1229 = load i64, ptr %t1228
  %r1230 = call i64 @rt_err(i64 %r1229)
  store i64 %r1230, ptr %t1231
  store i64 114, ptr %t1232
  %r1233 = load i64, ptr %t1232
  %r1234 = call i64 @rt_err(i64 %r1233)
  store i64 %r1234, ptr %t1235
  store i64 97, ptr %t1236
  %r1237 = load i64, ptr %t1236
  %r1238 = call i64 @rt_err(i64 %r1237)
  store i64 %r1238, ptr %t1239
  store i64 105, ptr %t1240
  %r1241 = load i64, ptr %t1240
  %r1242 = call i64 @rt_err(i64 %r1241)
  store i64 %r1242, ptr %t1243
  store i64 110, ptr %t1244
  %r1245 = load i64, ptr %t1244
  %r1246 = call i64 @rt_err(i64 %r1245)
  store i64 %r1246, ptr %t1247
  store i64 58, ptr %t1248
  %r1249 = load i64, ptr %t1248
  %r1250 = call i64 @rt_err(i64 %r1249)
  store i64 %r1250, ptr %t1251
  store i64 32, ptr %t1252
  %r1253 = load i64, ptr %t1252
  %r1254 = call i64 @rt_err(i64 %r1253)
  store i64 %r1254, ptr %t1255
  store i64 112, ptr %t1256
  %r1257 = load i64, ptr %t1256
  %r1258 = call i64 @rt_err(i64 %r1257)
  store i64 %r1258, ptr %t1259
  store i64 97, ptr %t1260
  %r1261 = load i64, ptr %t1260
  %r1262 = call i64 @rt_err(i64 %r1261)
  store i64 %r1262, ptr %t1263
  store i64 110, ptr %t1264
  %r1265 = load i64, ptr %t1264
  %r1266 = call i64 @rt_err(i64 %r1265)
  store i64 %r1266, ptr %t1267
  store i64 105, ptr %t1268
  %r1269 = load i64, ptr %t1268
  %r1270 = call i64 @rt_err(i64 %r1269)
  store i64 %r1270, ptr %t1271
  store i64 99, ptr %t1272
  %r1273 = load i64, ptr %t1272
  %r1274 = call i64 @rt_err(i64 %r1273)
  store i64 %r1274, ptr %t1275
  store i64 58, ptr %t1276
  %r1277 = load i64, ptr %t1276
  %r1278 = call i64 @rt_err(i64 %r1277)
  store i64 %r1278, ptr %t1279
  store i64 32, ptr %t1280
  %r1281 = load i64, ptr %t1280
  %r1282 = call i64 @rt_err(i64 %r1281)
  store i64 %r1282, ptr %t1283
  ret i64 0
}
define i64 @rt_m_stats_a() {
entry:
  %t1284 = alloca i64
  %t1287 = alloca i64
  %t1288 = alloca i64
  %t1291 = alloca i64
  %t1292 = alloca i64
  %t1295 = alloca i64
  %t1296 = alloca i64
  %t1299 = alloca i64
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
  store i64 116, ptr %t1284
  %r1285 = load i64, ptr %t1284
  %r1286 = call i64 @rt_err(i64 %r1285)
  store i64 %r1286, ptr %t1287
  store i64 114, ptr %t1288
  %r1289 = load i64, ptr %t1288
  %r1290 = call i64 @rt_err(i64 %r1289)
  store i64 %r1290, ptr %t1291
  store i64 97, ptr %t1292
  %r1293 = load i64, ptr %t1292
  %r1294 = call i64 @rt_err(i64 %r1293)
  store i64 %r1294, ptr %t1295
  store i64 105, ptr %t1296
  %r1297 = load i64, ptr %t1296
  %r1298 = call i64 @rt_err(i64 %r1297)
  store i64 %r1298, ptr %t1299
  store i64 110, ptr %t1300
  %r1301 = load i64, ptr %t1300
  %r1302 = call i64 @rt_err(i64 %r1301)
  store i64 %r1302, ptr %t1303
  store i64 45, ptr %t1304
  %r1305 = load i64, ptr %t1304
  %r1306 = call i64 @rt_err(i64 %r1305)
  store i64 %r1306, ptr %t1307
  store i64 115, ptr %t1308
  %r1309 = load i64, ptr %t1308
  %r1310 = call i64 @rt_err(i64 %r1309)
  store i64 %r1310, ptr %t1311
  store i64 116, ptr %t1312
  %r1313 = load i64, ptr %t1312
  %r1314 = call i64 @rt_err(i64 %r1313)
  store i64 %r1314, ptr %t1315
  store i64 97, ptr %t1316
  %r1317 = load i64, ptr %t1316
  %r1318 = call i64 @rt_err(i64 %r1317)
  store i64 %r1318, ptr %t1319
  store i64 116, ptr %t1320
  %r1321 = load i64, ptr %t1320
  %r1322 = call i64 @rt_err(i64 %r1321)
  store i64 %r1322, ptr %t1323
  store i64 115, ptr %t1324
  %r1325 = load i64, ptr %t1324
  %r1326 = call i64 @rt_err(i64 %r1325)
  store i64 %r1326, ptr %t1327
  store i64 58, ptr %t1328
  %r1329 = load i64, ptr %t1328
  %r1330 = call i64 @rt_err(i64 %r1329)
  store i64 %r1330, ptr %t1331
  store i64 32, ptr %t1332
  %r1333 = load i64, ptr %t1332
  %r1334 = call i64 @rt_err(i64 %r1333)
  store i64 %r1334, ptr %t1335
  store i64 108, ptr %t1336
  %r1337 = load i64, ptr %t1336
  %r1338 = call i64 @rt_err(i64 %r1337)
  store i64 %r1338, ptr %t1339
  store i64 105, ptr %t1340
  %r1341 = load i64, ptr %t1340
  %r1342 = call i64 @rt_err(i64 %r1341)
  store i64 %r1342, ptr %t1343
  store i64 118, ptr %t1344
  %r1345 = load i64, ptr %t1344
  %r1346 = call i64 @rt_err(i64 %r1345)
  store i64 %r1346, ptr %t1347
  store i64 101, ptr %t1348
  %r1349 = load i64, ptr %t1348
  %r1350 = call i64 @rt_err(i64 %r1349)
  store i64 %r1350, ptr %t1351
  store i64 32, ptr %t1352
  %r1353 = load i64, ptr %t1352
  %r1354 = call i64 @rt_err(i64 %r1353)
  store i64 %r1354, ptr %t1355
  store i64 115, ptr %t1356
  %r1357 = load i64, ptr %t1356
  %r1358 = call i64 @rt_err(i64 %r1357)
  store i64 %r1358, ptr %t1359
  store i64 116, ptr %t1360
  %r1361 = load i64, ptr %t1360
  %r1362 = call i64 @rt_err(i64 %r1361)
  store i64 %r1362, ptr %t1363
  store i64 114, ptr %t1364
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
  store i64 103, ptr %t1376
  %r1377 = load i64, ptr %t1376
  %r1378 = call i64 @rt_err(i64 %r1377)
  store i64 %r1378, ptr %t1379
  store i64 115, ptr %t1380
  %r1381 = load i64, ptr %t1380
  %r1382 = call i64 @rt_err(i64 %r1381)
  store i64 %r1382, ptr %t1383
  store i64 61, ptr %t1384
  %r1385 = load i64, ptr %t1384
  %r1386 = call i64 @rt_err(i64 %r1385)
  store i64 %r1386, ptr %t1387
  ret i64 0
}
define i64 @rt_m_stats_b() {
entry:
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
  store i64 32, ptr %t1388
  %r1389 = load i64, ptr %t1388
  %r1390 = call i64 @rt_err(i64 %r1389)
  store i64 %r1390, ptr %t1391
  store i64 118, ptr %t1392
  %r1393 = load i64, ptr %t1392
  %r1394 = call i64 @rt_err(i64 %r1393)
  store i64 %r1394, ptr %t1395
  store i64 101, ptr %t1396
  %r1397 = load i64, ptr %t1396
  %r1398 = call i64 @rt_err(i64 %r1397)
  store i64 %r1398, ptr %t1399
  store i64 99, ptr %t1400
  %r1401 = load i64, ptr %t1400
  %r1402 = call i64 @rt_err(i64 %r1401)
  store i64 %r1402, ptr %t1403
  store i64 115, ptr %t1404
  %r1405 = load i64, ptr %t1404
  %r1406 = call i64 @rt_err(i64 %r1405)
  store i64 %r1406, ptr %t1407
  store i64 61, ptr %t1408
  %r1409 = load i64, ptr %t1408
  %r1410 = call i64 @rt_err(i64 %r1409)
  store i64 %r1410, ptr %t1411
  ret i64 0
}
define i64 @rt_m_stats_c() {
entry:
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
  store i64 32, ptr %t1412
  %r1413 = load i64, ptr %t1412
  %r1414 = call i64 @rt_err(i64 %r1413)
  store i64 %r1414, ptr %t1415
  store i64 98, ptr %t1416
  %r1417 = load i64, ptr %t1416
  %r1418 = call i64 @rt_err(i64 %r1417)
  store i64 %r1418, ptr %t1419
  store i64 111, ptr %t1420
  %r1421 = load i64, ptr %t1420
  %r1422 = call i64 @rt_err(i64 %r1421)
  store i64 %r1422, ptr %t1423
  store i64 120, ptr %t1424
  %r1425 = load i64, ptr %t1424
  %r1426 = call i64 @rt_err(i64 %r1425)
  store i64 %r1426, ptr %t1427
  store i64 101, ptr %t1428
  %r1429 = load i64, ptr %t1428
  %r1430 = call i64 @rt_err(i64 %r1429)
  store i64 %r1430, ptr %t1431
  store i64 115, ptr %t1432
  %r1433 = load i64, ptr %t1432
  %r1434 = call i64 @rt_err(i64 %r1433)
  store i64 %r1434, ptr %t1435
  store i64 61, ptr %t1436
  %r1437 = load i64, ptr %t1436
  %r1438 = call i64 @rt_err(i64 %r1437)
  store i64 %r1438, ptr %t1439
  ret i64 0
}
define i64 @rt_m_stats_d() {
entry:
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
  %t1488 = alloca i64
  %t1491 = alloca i64
  %t1492 = alloca i64
  %t1495 = alloca i64
  store i64 32, ptr %t1440
  %r1441 = load i64, ptr %t1440
  %r1442 = call i64 @rt_err(i64 %r1441)
  store i64 %r1442, ptr %t1443
  store i64 104, ptr %t1444
  %r1445 = load i64, ptr %t1444
  %r1446 = call i64 @rt_err(i64 %r1445)
  store i64 %r1446, ptr %t1447
  store i64 105, ptr %t1448
  %r1449 = load i64, ptr %t1448
  %r1450 = call i64 @rt_err(i64 %r1449)
  store i64 %r1450, ptr %t1451
  store i64 103, ptr %t1452
  %r1453 = load i64, ptr %t1452
  %r1454 = call i64 @rt_err(i64 %r1453)
  store i64 %r1454, ptr %t1455
  store i64 104, ptr %t1456
  %r1457 = load i64, ptr %t1456
  %r1458 = call i64 @rt_err(i64 %r1457)
  store i64 %r1458, ptr %t1459
  store i64 32, ptr %t1460
  %r1461 = load i64, ptr %t1460
  %r1462 = call i64 @rt_err(i64 %r1461)
  store i64 %r1462, ptr %t1463
  store i64 115, ptr %t1464
  %r1465 = load i64, ptr %t1464
  %r1466 = call i64 @rt_err(i64 %r1465)
  store i64 %r1466, ptr %t1467
  store i64 116, ptr %t1468
  %r1469 = load i64, ptr %t1468
  %r1470 = call i64 @rt_err(i64 %r1469)
  store i64 %r1470, ptr %t1471
  store i64 114, ptr %t1472
  %r1473 = load i64, ptr %t1472
  %r1474 = call i64 @rt_err(i64 %r1473)
  store i64 %r1474, ptr %t1475
  store i64 105, ptr %t1476
  %r1477 = load i64, ptr %t1476
  %r1478 = call i64 @rt_err(i64 %r1477)
  store i64 %r1478, ptr %t1479
  store i64 110, ptr %t1480
  %r1481 = load i64, ptr %t1480
  %r1482 = call i64 @rt_err(i64 %r1481)
  store i64 %r1482, ptr %t1483
  store i64 103, ptr %t1484
  %r1485 = load i64, ptr %t1484
  %r1486 = call i64 @rt_err(i64 %r1485)
  store i64 %r1486, ptr %t1487
  store i64 115, ptr %t1488
  %r1489 = load i64, ptr %t1488
  %r1490 = call i64 @rt_err(i64 %r1489)
  store i64 %r1490, ptr %t1491
  store i64 61, ptr %t1492
  %r1493 = load i64, ptr %t1492
  %r1494 = call i64 @rt_err(i64 %r1493)
  store i64 %r1494, ptr %t1495
  ret i64 0
}
define i64 @rt_err_cstr(i64 %a65) {
entry:
  %t1496 = alloca i64
  %t1498 = alloca i64
  %t1500 = alloca i64
  %t1504 = alloca i64
  %t1507 = alloca i64
  %t1509 = alloca i64
  %t1511 = alloca i64
  %t1512 = alloca i64
  %t1517 = alloca i64
  %t1520 = alloca i64
  %t1526 = alloca i64
  %t1529 = alloca i64
  %t1530 = alloca i64
  %t1534 = alloca i64
  store i64 %a65, ptr %t1496
  %r1497 = load i64, ptr %t1496
  store i64 %r1497, ptr %t1498
  %r1499 = load i64, ptr %t1498
  store i64 %r1499, ptr %t1500
  br label %L1501
L1501:
  %r1503 = load i64, ptr %t1500
  store i64 %r1503, ptr %t1504
  %r1505 = load i64, ptr %t1504
  %r1506 = call i64 @rt_peek8(i64 %r1505)
  store i64 %r1506, ptr %t1507
  %r1508 = load i64, ptr %t1507
  store i64 %r1508, ptr %t1509
  %r1510 = load i64, ptr %t1509
  store i64 %r1510, ptr %t1511
  store i64 0, ptr %t1512
  %r1513 = load i64, ptr %t1511
  %r1514 = load i64, ptr %t1512
  %r1515 = icmp eq i64 %r1513, %r1514
  %r1516 = zext i1 %r1515 to i64
  store i64 %r1516, ptr %t1517
  %r1518 = load i64, ptr %t1517
  %r1519 = icmp ne i64 %r1518, 0
  store i64 zeroinitializer, ptr %t1520
  br i1 %r1519, label %L1521, label %L1523
L1521:
  br label %L1502
L1524:
  store i64 0, ptr %t1520
  br label %L1523
L1523:
  %r1525 = load i64, ptr %t1509
  store i64 %r1525, ptr %t1526
  %r1527 = load i64, ptr %t1526
  %r1528 = call i64 @rt_err(i64 %r1527)
  store i64 %r1528, ptr %t1529
  store i64 1, ptr %t1530
  %r1531 = load i64, ptr %t1500
  %r1532 = load i64, ptr %t1530
  %r1533 = call i64 @rt_wadd(i64 %r1531, i64 %r1532, i64 7)
  store i64 %r1533, ptr %t1534
  %r1535 = load i64, ptr %t1534
  store i64 %r1535, ptr %t1500
  br label %L1501
L1502:
  ret i64 0
}
define i64 @rt_err_int(i64 %a66) {
entry:
  %t1536 = alloca i64
  %t1538 = alloca i64
  %t1539 = alloca i64
  %t1544 = alloca i64
  %t1551 = alloca i64
  %t1554 = alloca i64
  %t1556 = alloca i64
  %t1557 = alloca i64
  %t1562 = alloca i64
  %t1570 = alloca i64
  %t1571 = alloca i64
  %t1575 = alloca i64
  %t1578 = alloca i64
  %t1565 = alloca i64
  %t1579 = alloca i64
  %t1581 = alloca i64
  %t1582 = alloca i64
  %t1586 = alloca i64
  %t1590 = alloca i64
  %t1593 = alloca i64
  %t1547 = alloca i64
  %t1596 = alloca i64
  %t1597 = alloca i64
  %t1602 = alloca i64
  %t1610 = alloca i64
  %t1611 = alloca i64
  %t1615 = alloca i64
  %t1618 = alloca i64
  %t1605 = alloca i64
  %t1619 = alloca i64
  %t1621 = alloca i64
  %t1622 = alloca i64
  %t1626 = alloca i64
  %t1630 = alloca i64
  %t1633 = alloca i64
  store i64 %a66, ptr %t1536
  %r1537 = load i64, ptr %t1536
  store i64 %r1537, ptr %t1538
  store i64 0, ptr %t1539
  %r1540 = load i64, ptr %t1538
  %r1541 = load i64, ptr %t1539
  %r1542 = icmp slt i64 %r1540, %r1541
  %r1543 = zext i1 %r1542 to i64
  store i64 %r1543, ptr %t1544
  %r1545 = load i64, ptr %t1544
  %r1546 = icmp ne i64 %r1545, 0
  store i64 zeroinitializer, ptr %t1547
  br i1 %r1546, label %L1548, label %L1550
L1548:
  store i64 45, ptr %t1551
  %r1552 = load i64, ptr %t1551
  %r1553 = call i64 @rt_err(i64 %r1552)
  store i64 %r1553, ptr %t1554
  %r1555 = load i64, ptr %t1536
  store i64 %r1555, ptr %t1556
  store i64 -10, ptr %t1557
  %r1558 = load i64, ptr %t1556
  %r1559 = load i64, ptr %t1557
  %r1560 = icmp sle i64 %r1558, %r1559
  %r1561 = zext i1 %r1560 to i64
  store i64 %r1561, ptr %t1562
  %r1563 = load i64, ptr %t1562
  %r1564 = icmp ne i64 %r1563, 0
  store i64 zeroinitializer, ptr %t1565
  br i1 %r1564, label %L1566, label %L1568
L1566:
  %r1569 = load i64, ptr %t1536
  store i64 %r1569, ptr %t1570
  store i64 10, ptr %t1571
  %r1572 = load i64, ptr %t1570
  %r1573 = load i64, ptr %t1571
  %r1574 = call i64 @rt_wquotient(i64 %r1572, i64 %r1573, i64 7)
  store i64 %r1574, ptr %t1575
  %r1576 = load i64, ptr %t1575
  %r1577 = call i64 @rt_err_digits_neg(i64 %r1576)
  store i64 %r1577, ptr %t1578
  store i64 0, ptr %t1565
  br label %L1568
L1568:
  store i64 48, ptr %t1579
  %r1580 = load i64, ptr %t1536
  store i64 %r1580, ptr %t1581
  store i64 10, ptr %t1582
  %r1583 = load i64, ptr %t1581
  %r1584 = load i64, ptr %t1582
  %r1585 = call i64 @rt_wremainder(i64 %r1583, i64 %r1584, i64 7)
  store i64 %r1585, ptr %t1586
  %r1587 = load i64, ptr %t1579
  %r1588 = load i64, ptr %t1586
  %r1589 = call i64 @rt_wsub(i64 %r1587, i64 %r1588, i64 7)
  store i64 %r1589, ptr %t1590
  %r1591 = load i64, ptr %t1590
  %r1592 = call i64 @rt_err(i64 %r1591)
  store i64 %r1592, ptr %t1593
  ret i64 0
L1594:
  store i64 0, ptr %t1547
  br label %L1550
L1550:
  %r1595 = load i64, ptr %t1536
  store i64 %r1595, ptr %t1596
  store i64 10, ptr %t1597
  %r1598 = load i64, ptr %t1596
  %r1599 = load i64, ptr %t1597
  %r1600 = icmp sge i64 %r1598, %r1599
  %r1601 = zext i1 %r1600 to i64
  store i64 %r1601, ptr %t1602
  %r1603 = load i64, ptr %t1602
  %r1604 = icmp ne i64 %r1603, 0
  store i64 zeroinitializer, ptr %t1605
  br i1 %r1604, label %L1606, label %L1608
L1606:
  %r1609 = load i64, ptr %t1536
  store i64 %r1609, ptr %t1610
  store i64 10, ptr %t1611
  %r1612 = load i64, ptr %t1610
  %r1613 = load i64, ptr %t1611
  %r1614 = call i64 @rt_wquotient(i64 %r1612, i64 %r1613, i64 7)
  store i64 %r1614, ptr %t1615
  %r1616 = load i64, ptr %t1615
  %r1617 = call i64 @rt_err_int(i64 %r1616)
  store i64 %r1617, ptr %t1618
  store i64 0, ptr %t1605
  br label %L1608
L1608:
  store i64 48, ptr %t1619
  %r1620 = load i64, ptr %t1536
  store i64 %r1620, ptr %t1621
  store i64 10, ptr %t1622
  %r1623 = load i64, ptr %t1621
  %r1624 = load i64, ptr %t1622
  %r1625 = call i64 @rt_wremainder(i64 %r1623, i64 %r1624, i64 7)
  store i64 %r1625, ptr %t1626
  %r1627 = load i64, ptr %t1619
  %r1628 = load i64, ptr %t1626
  %r1629 = call i64 @rt_wadd(i64 %r1627, i64 %r1628, i64 7)
  store i64 %r1629, ptr %t1630
  %r1631 = load i64, ptr %t1630
  %r1632 = call i64 @rt_err(i64 %r1631)
  store i64 %r1632, ptr %t1633
  ret i64 0
}
define i64 @rt_err_digits_neg(i64 %a67) {
entry:
  %t1634 = alloca i64
  %t1636 = alloca i64
  %t1637 = alloca i64
  %t1642 = alloca i64
  %t1650 = alloca i64
  %t1651 = alloca i64
  %t1655 = alloca i64
  %t1658 = alloca i64
  %t1645 = alloca i64
  %t1659 = alloca i64
  %t1661 = alloca i64
  %t1662 = alloca i64
  %t1666 = alloca i64
  %t1670 = alloca i64
  %t1673 = alloca i64
  store i64 %a67, ptr %t1634
  %r1635 = load i64, ptr %t1634
  store i64 %r1635, ptr %t1636
  store i64 -10, ptr %t1637
  %r1638 = load i64, ptr %t1636
  %r1639 = load i64, ptr %t1637
  %r1640 = icmp sle i64 %r1638, %r1639
  %r1641 = zext i1 %r1640 to i64
  store i64 %r1641, ptr %t1642
  %r1643 = load i64, ptr %t1642
  %r1644 = icmp ne i64 %r1643, 0
  store i64 zeroinitializer, ptr %t1645
  br i1 %r1644, label %L1646, label %L1648
L1646:
  %r1649 = load i64, ptr %t1634
  store i64 %r1649, ptr %t1650
  store i64 10, ptr %t1651
  %r1652 = load i64, ptr %t1650
  %r1653 = load i64, ptr %t1651
  %r1654 = call i64 @rt_wquotient(i64 %r1652, i64 %r1653, i64 7)
  store i64 %r1654, ptr %t1655
  %r1656 = load i64, ptr %t1655
  %r1657 = call i64 @rt_err_digits_neg(i64 %r1656)
  store i64 %r1657, ptr %t1658
  store i64 0, ptr %t1645
  br label %L1648
L1648:
  store i64 48, ptr %t1659
  %r1660 = load i64, ptr %t1634
  store i64 %r1660, ptr %t1661
  store i64 10, ptr %t1662
  %r1663 = load i64, ptr %t1661
  %r1664 = load i64, ptr %t1662
  %r1665 = call i64 @rt_wremainder(i64 %r1663, i64 %r1664, i64 7)
  store i64 %r1665, ptr %t1666
  %r1667 = load i64, ptr %t1659
  %r1668 = load i64, ptr %t1666
  %r1669 = call i64 @rt_wsub(i64 %r1667, i64 %r1668, i64 7)
  store i64 %r1669, ptr %t1670
  %r1671 = load i64, ptr %t1670
  %r1672 = call i64 @rt_err(i64 %r1671)
  store i64 %r1672, ptr %t1673
  ret i64 0
}
define i64 @rt_die() {
entry:
  %t1674 = alloca i64
  %t1677 = alloca i64
  %t1678 = alloca i64
  %t1681 = alloca i64
  %t1682 = alloca i64
  store i64 10, ptr %t1674
  %r1675 = load i64, ptr %t1674
  %r1676 = call i64 @rt_err(i64 %r1675)
  store i64 %r1676, ptr %t1677
  store i64 101, ptr %t1678
  %r1679 = load i64, ptr %t1678
  %r1680 = call i64 @rt_quit(i64 %r1679)
  store i64 %r1680, ptr %t1681
  store i64 0, ptr %t1682
  %r1683 = load i64, ptr %t1682
  ret i64 %r1683
}
define i64 @rt_panic_train(i64 %a68) {
entry:
  %t1684 = alloca i64
  %t1686 = alloca i64
  %t1688 = alloca i64
  %t1691 = alloca i64
  %t1693 = alloca i64
  store i64 %a68, ptr %t1684
  %r1685 = call i64 @rt_m_prefix()
  store i64 %r1685, ptr %t1686
  %r1687 = load i64, ptr %t1684
  store i64 %r1687, ptr %t1688
  %r1689 = load i64, ptr %t1688
  %r1690 = call i64 @rt_err_cstr(i64 %r1689)
  store i64 %r1690, ptr %t1691
  %r1692 = call i64 @rt_die()
  store i64 %r1692, ptr %t1693
  %r1694 = load i64, ptr %t1693
  ret i64 %r1694
}
define i64 @rt_demand(i64 %a69,i64 %a70) {
entry:
  %t1695 = alloca i64
  %t1696 = alloca i64
  %t1698 = alloca i64
  %t1699 = alloca i64
  %t1704 = alloca i64
  %t1711 = alloca i64
  %t1707 = alloca i64
  %t1715 = alloca i64
  %t1718 = alloca i64
  store i64 %a69, ptr %t1695
  store i64 %a70, ptr %t1696
  %r1697 = load i64, ptr %t1695
  store i64 %r1697, ptr %t1698
  store i64 0, ptr %t1699
  %r1700 = load i64, ptr %t1698
  %r1701 = load i64, ptr %t1699
  %r1702 = icmp ne i64 %r1700, %r1701
  %r1703 = zext i1 %r1702 to i64
  store i64 %r1703, ptr %t1704
  %r1705 = load i64, ptr %t1704
  %r1706 = icmp ne i64 %r1705, 0
  store i64 zeroinitializer, ptr %t1707
  br i1 %r1706, label %L1708, label %L1710
L1708:
  store i64 0, ptr %t1711
  %r1712 = load i64, ptr %t1711
  ret i64 %r1712
L1713:
  store i64 0, ptr %t1707
  br label %L1710
L1710:
  %r1714 = load i64, ptr %t1696
  store i64 %r1714, ptr %t1715
  %r1716 = load i64, ptr %t1715
  %r1717 = call i64 @rt_panic_train(i64 %r1716)
  store i64 %r1717, ptr %t1718
  %r1719 = load i64, ptr %t1718
  ret i64 %r1719
}
define i64 @rt_sv_fail() {
entry:
  %t1721 = alloca i64
  %t1723 = alloca i64
  %t1725 = alloca i64
  %r1720 = call i64 @rt_m_prefix()
  store i64 %r1720, ptr %t1721
  %r1722 = call i64 @rt_m_alloc()
  store i64 %r1722, ptr %t1723
  %r1724 = call i64 @rt_die()
  store i64 %r1724, ptr %t1725
  %r1726 = load i64, ptr %t1725
  ret i64 %r1726
}
define i64 @rt_max_word() {
entry:
  %t1727 = alloca i64
  store i64 9223372036854775807, ptr %t1727
  %r1728 = load i64, ptr %t1727
  ret i64 %r1728
}
define i64 @rt_grown_cap(i64 %a71,i64 %a72,i64 %a73) {
entry:
  %t1729 = alloca i64
  %t1730 = alloca i64
  %t1731 = alloca i64
  %t1733 = alloca i64
  %t1735 = alloca i64
  %t1737 = alloca i64
  %t1739 = alloca i64
  %t1744 = alloca i64
  %t1752 = alloca i64
  %t1747 = alloca i64
  %t1758 = alloca i64
  %t1760 = alloca i64
  %t1765 = alloca i64
  %t1769 = alloca i64
  %t1771 = alloca i64
  %t1772 = alloca i64
  %t1776 = alloca i64
  %t1781 = alloca i64
  %t1789 = alloca i64
  %t1784 = alloca i64
  %t1790 = alloca i64
  %t1794 = alloca i64
  %t1797 = alloca i64
  store i64 %a71, ptr %t1729
  store i64 %a72, ptr %t1730
  store i64 %a73, ptr %t1731
  %r1732 = load i64, ptr %t1729
  store i64 %r1732, ptr %t1733
  %r1734 = load i64, ptr %t1733
  store i64 %r1734, ptr %t1735
  %r1736 = load i64, ptr %t1735
  store i64 %r1736, ptr %t1737
  %r1738 = load i64, ptr %t1731
  store i64 %r1738, ptr %t1739
  %r1740 = load i64, ptr %t1737
  %r1741 = load i64, ptr %t1739
  %r1742 = icmp slt i64 %r1740, %r1741
  %r1743 = zext i1 %r1742 to i64
  store i64 %r1743, ptr %t1744
  %r1745 = load i64, ptr %t1744
  %r1746 = icmp ne i64 %r1745, 0
  store i64 zeroinitializer, ptr %t1747
  br i1 %r1746, label %L1748, label %L1750
L1748:
  %r1751 = load i64, ptr %t1731
  store i64 %r1751, ptr %t1752
  %r1753 = load i64, ptr %t1752
  store i64 %r1753, ptr %t1735
  store i64 0, ptr %t1747
  br label %L1750
L1750:
  br label %L1754
L1754:
  %r1757 = load i64, ptr %t1735
  store i64 %r1757, ptr %t1758
  %r1759 = load i64, ptr %t1730
  store i64 %r1759, ptr %t1760
  %r1761 = load i64, ptr %t1758
  %r1762 = load i64, ptr %t1760
  %r1763 = icmp slt i64 %r1761, %r1762
  %r1764 = zext i1 %r1763 to i64
  store i64 %r1764, ptr %t1765
  %r1766 = load i64, ptr %t1765
  %r1767 = icmp ne i64 %r1766, 0
  br i1 %r1767, label %L1755, label %L1756
L1755:
  %r1768 = load i64, ptr %t1735
  store i64 %r1768, ptr %t1769
  %r1770 = call i64 @rt_max_word()
  store i64 %r1770, ptr %t1771
  store i64 2, ptr %t1772
  %r1773 = load i64, ptr %t1771
  %r1774 = load i64, ptr %t1772
  %r1775 = call i64 @rt_wquotient(i64 %r1773, i64 %r1774, i64 7)
  store i64 %r1775, ptr %t1776
  %r1777 = load i64, ptr %t1769
  %r1778 = load i64, ptr %t1776
  %r1779 = icmp sgt i64 %r1777, %r1778
  %r1780 = zext i1 %r1779 to i64
  store i64 %r1780, ptr %t1781
  %r1782 = load i64, ptr %t1781
  %r1783 = icmp ne i64 %r1782, 0
  store i64 zeroinitializer, ptr %t1784
  br i1 %r1783, label %L1785, label %L1787
L1785:
  %r1788 = call i64 @rt_sv_fail()
  store i64 %r1788, ptr %t1789
  store i64 0, ptr %t1784
  br label %L1787
L1787:
  store i64 2, ptr %t1790
  %r1791 = load i64, ptr %t1735
  %r1792 = load i64, ptr %t1790
  %r1793 = call i64 @rt_wmul(i64 %r1791, i64 %r1792, i64 7)
  store i64 %r1793, ptr %t1794
  %r1795 = load i64, ptr %t1794
  store i64 %r1795, ptr %t1735
  br label %L1754
L1756:
  %r1796 = load i64, ptr %t1735
  store i64 %r1796, ptr %t1797
  %r1798 = load i64, ptr %t1797
  ret i64 %r1798
}
define i64 @rt_resize(i64 %a74,i64 %a75) {
entry:
  %t1799 = alloca i64
  %t1800 = alloca i64
  %t1802 = alloca i64
  %t1805 = alloca i64
  %t1810 = alloca i64
  %t1812 = alloca i64
  %t1814 = alloca i64
  %t1815 = alloca i64
  %t1820 = alloca i64
  %t1828 = alloca i64
  %t1823 = alloca i64
  %t1830 = alloca i64
  store i64 %a74, ptr %t1799
  store i64 %a75, ptr %t1800
  %r1801 = load i64, ptr %t1799
  store i64 %r1801, ptr %t1802
  %r1803 = load i64, ptr %t1802
  %r1804 = load i64, ptr %t1800
  store i64 %r1804, ptr %t1805
  %r1806 = load i64, ptr %t1805
  %r1807 = load i64, ptr %t1802
  %r1808 = load i64, ptr %t1805
  %r1809 = call i64 @realloc(i64 %r1807, i64 %r1808)
  store i64 %r1809, ptr %t1810
  %r1811 = load i64, ptr %t1810
  store i64 %r1811, ptr %t1812
  %r1813 = load i64, ptr %t1812
  store i64 %r1813, ptr %t1814
  store i64 0, ptr %t1815
  %r1816 = load i64, ptr %t1814
  %r1817 = load i64, ptr %t1815
  %r1818 = icmp eq i64 %r1816, %r1817
  %r1819 = zext i1 %r1818 to i64
  store i64 %r1819, ptr %t1820
  %r1821 = load i64, ptr %t1820
  %r1822 = icmp ne i64 %r1821, 0
  store i64 zeroinitializer, ptr %t1823
  br i1 %r1822, label %L1824, label %L1826
L1824:
  %r1827 = call i64 @rt_sv_fail()
  store i64 %r1827, ptr %t1828
  store i64 0, ptr %t1823
  br label %L1826
L1826:
  %r1829 = load i64, ptr %t1812
  store i64 %r1829, ptr %t1830
  %r1831 = load i64, ptr %t1830
  ret i64 %r1831
}
define i64 @rt_s_slot(i64 %a76) {
entry:
  %t1832 = alloca i64
  %t1833 = alloca i64
  %t1836 = alloca i64
  %t1839 = alloca i64
  %t1841 = alloca i64
  %t1844 = alloca i64
  store i64 %a76, ptr %t1832
  store i64 0, ptr %t1833
  %r1834 = load i64, ptr %t1833
  %r1835 = call i64 @rt_st(i64 %r1834)
  store i64 %r1835, ptr %t1836
  %r1837 = load i64, ptr %t1836
  %r1838 = load i64, ptr %t1832
  store i64 %r1838, ptr %t1839
  %r1840 = load i64, ptr %t1839
  store i64 24, ptr %t1841
  %r1842 = load i64, ptr %t1841
  %r1843 = call i64 @rt_slot(i64 %r1837,i64 %r1840,i64 %r1842)
  store i64 %r1843, ptr %t1844
  %r1845 = load i64, ptr %t1844
  ret i64 %r1845
}
define i64 @rt_sv_handle() {
entry:
  %t1846 = alloca i64
  %t1848 = alloca i64
  %t1851 = alloca i64
  %t1852 = alloca i64
  %t1856 = alloca i64
  %t1859 = alloca i64
  %t1860 = alloca i64
  %t1863 = alloca i64
  %t1864 = alloca i64
  %t1868 = alloca i64
  %t1870 = alloca i64
  %t1872 = alloca i64
  %t1873 = alloca i64
  %t1878 = alloca i64
  %t1886 = alloca i64
  %t1889 = alloca i64
  %t1891 = alloca i64
  %t1892 = alloca i64
  %t1895 = alloca i64
  %t1898 = alloca i64
  %t1899 = alloca i64
  %t1903 = alloca i64
  %t1906 = alloca i64
  %t1908 = alloca i64
  %t1910 = alloca i64
  %t1913 = alloca i64
  %t1915 = alloca i64
  %t1917 = alloca i64
  %t1920 = alloca i64
  %t1922 = alloca i64
  %t1925 = alloca i64
  %t1927 = alloca i64
  %t1929 = alloca i64
  %t1932 = alloca i64
  %t1934 = alloca i64
  %t1937 = alloca i64
  %t1939 = alloca i64
  %t1881 = alloca i64
  %t1942 = alloca i64
  %t1945 = alloca i64
  %t1946 = alloca i64
  %t1949 = alloca i64
  %t1954 = alloca i64
  %t1961 = alloca i64
  %t1964 = alloca i64
  %t1965 = alloca i64
  %t1969 = alloca i64
  %t1971 = alloca i64
  %t1972 = alloca i64
  %t1975 = alloca i64
  %t1976 = alloca i64
  %t1981 = alloca i64
  %t1988 = alloca i64
  %t1984 = alloca i64
  %t1991 = alloca i64
  %t1993 = alloca i64
  %t1994 = alloca i64
  %t1998 = alloca i64
  %t2003 = alloca i64
  %t2011 = alloca i64
  %t2006 = alloca i64
  %t2012 = alloca i64
  %t2014 = alloca i64
  %t2017 = alloca i64
  %t2020 = alloca i64
  %t2021 = alloca i64
  %t2025 = alloca i64
  %t2028 = alloca i64
  %t2031 = alloca i64
  %t2032 = alloca i64
  %t2035 = alloca i64
  %t2038 = alloca i64
  %t1957 = alloca i64
  %t2039 = alloca i64
  %t2042 = alloca i64
  %t2044 = alloca i64
  %t2046 = alloca i64
  %t2049 = alloca i64
  %t2051 = alloca i64
  %t2053 = alloca i64
  %t2055 = alloca i64
  %t2058 = alloca i64
  %t2060 = alloca i64
  %t2062 = alloca i64
  %t2065 = alloca i64
  %t2067 = alloca i64
  %t2070 = alloca i64
  %t2072 = alloca i64
  %t2074 = alloca i64
  %t2077 = alloca i64
  %t2079 = alloca i64
  %t2082 = alloca i64
  %t2083 = alloca i64
  %t2086 = alloca i64
  %t2087 = alloca i64
  %t2091 = alloca i64
  %t2094 = alloca i64
  %t2096 = alloca i64
  store i64 4, ptr %t1846
  %r1847 = load i64, ptr %t1846
  store i64 4, ptr %t1848
  %r1849 = load i64, ptr %t1848
  %r1850 = call i64 @rt_st(i64 %r1849)
  store i64 %r1850, ptr %t1851
  store i64 1, ptr %t1852
  %r1853 = load i64, ptr %t1851
  %r1854 = load i64, ptr %t1852
  %r1855 = call i64 @rt_wadd(i64 %r1853, i64 %r1854, i64 7)
  store i64 %r1855, ptr %t1856
  %r1857 = load i64, ptr %t1856
  %r1858 = call i64 @rt_set_st(i64 %r1847,i64 %r1857)
  store i64 %r1858, ptr %t1859
  store i64 3, ptr %t1860
  %r1861 = load i64, ptr %t1860
  %r1862 = call i64 @rt_st(i64 %r1861)
  store i64 %r1862, ptr %t1863
  store i64 1, ptr %t1864
  %r1865 = load i64, ptr %t1863
  %r1866 = load i64, ptr %t1864
  %r1867 = call i64 @rt_wsub(i64 %r1865, i64 %r1866, i64 7)
  store i64 %r1867, ptr %t1868
  %r1869 = load i64, ptr %t1868
  store i64 %r1869, ptr %t1870
  %r1871 = load i64, ptr %t1870
  store i64 %r1871, ptr %t1872
  store i64 0, ptr %t1873
  %r1874 = load i64, ptr %t1872
  %r1875 = load i64, ptr %t1873
  %r1876 = icmp sge i64 %r1874, %r1875
  %r1877 = zext i1 %r1876 to i64
  store i64 %r1877, ptr %t1878
  %r1879 = load i64, ptr %t1878
  %r1880 = icmp ne i64 %r1879, 0
  store i64 zeroinitializer, ptr %t1881
  br i1 %r1880, label %L1882, label %L1884
L1882:
  %r1885 = load i64, ptr %t1870
  store i64 %r1885, ptr %t1886
  %r1887 = load i64, ptr %t1886
  %r1888 = call i64 @rt_s_slot(i64 %r1887)
  store i64 %r1888, ptr %t1889
  %r1890 = load i64, ptr %t1889
  store i64 %r1890, ptr %t1891
  store i64 3, ptr %t1892
  %r1893 = load i64, ptr %t1892
  %r1894 = load i64, ptr %t1891
  store i64 %r1894, ptr %t1895
  %r1896 = load i64, ptr %t1895
  %r1897 = call i64 @rt_peek(i64 %r1896)
  store i64 %r1897, ptr %t1898
  store i64 1, ptr %t1899
  %r1900 = load i64, ptr %t1898
  %r1901 = load i64, ptr %t1899
  %r1902 = call i64 @rt_wadd(i64 %r1900, i64 %r1901, i64 7)
  store i64 %r1902, ptr %t1903
  %r1904 = load i64, ptr %t1903
  %r1905 = call i64 @rt_set_st(i64 %r1893,i64 %r1904)
  store i64 %r1905, ptr %t1906
  %r1907 = load i64, ptr %t1891
  store i64 %r1907, ptr %t1908
  %r1909 = load i64, ptr %t1908
  store i64 0, ptr %t1910
  %r1911 = load i64, ptr %t1910
  %r1912 = call i64 @rt_poke(i64 %r1909,i64 %r1911)
  store i64 %r1912, ptr %t1913
  %r1914 = load i64, ptr %t1891
  store i64 %r1914, ptr %t1915
  %r1916 = load i64, ptr %t1915
  store i64 1, ptr %t1917
  %r1918 = load i64, ptr %t1917
  %r1919 = call i64 @rt_at(i64 %r1916,i64 %r1918)
  store i64 %r1919, ptr %t1920
  %r1921 = load i64, ptr %t1920
  store i64 0, ptr %t1922
  %r1923 = load i64, ptr %t1922
  %r1924 = call i64 @rt_poke(i64 %r1921,i64 %r1923)
  store i64 %r1924, ptr %t1925
  %r1926 = load i64, ptr %t1891
  store i64 %r1926, ptr %t1927
  %r1928 = load i64, ptr %t1927
  store i64 2, ptr %t1929
  %r1930 = load i64, ptr %t1929
  %r1931 = call i64 @rt_at(i64 %r1928,i64 %r1930)
  store i64 %r1931, ptr %t1932
  %r1933 = load i64, ptr %t1932
  store i64 0, ptr %t1934
  %r1935 = load i64, ptr %t1934
  %r1936 = call i64 @rt_poke(i64 %r1933,i64 %r1935)
  store i64 %r1936, ptr %t1937
  %r1938 = load i64, ptr %t1870
  store i64 %r1938, ptr %t1939
  %r1940 = load i64, ptr %t1939
  ret i64 %r1940
L1941:
  store i64 0, ptr %t1881
  br label %L1884
L1884:
  store i64 1, ptr %t1942
  %r1943 = load i64, ptr %t1942
  %r1944 = call i64 @rt_st(i64 %r1943)
  store i64 %r1944, ptr %t1945
  store i64 2, ptr %t1946
  %r1947 = load i64, ptr %t1946
  %r1948 = call i64 @rt_st(i64 %r1947)
  store i64 %r1948, ptr %t1949
  %r1950 = load i64, ptr %t1945
  %r1951 = load i64, ptr %t1949
  %r1952 = icmp eq i64 %r1950, %r1951
  %r1953 = zext i1 %r1952 to i64
  store i64 %r1953, ptr %t1954
  %r1955 = load i64, ptr %t1954
  %r1956 = icmp ne i64 %r1955, 0
  store i64 zeroinitializer, ptr %t1957
  br i1 %r1956, label %L1958, label %L1960
L1958:
  store i64 2, ptr %t1961
  %r1962 = load i64, ptr %t1961
  %r1963 = call i64 @rt_st(i64 %r1962)
  store i64 %r1963, ptr %t1964
  store i64 2, ptr %t1965
  %r1966 = load i64, ptr %t1964
  %r1967 = load i64, ptr %t1965
  %r1968 = call i64 @rt_wmul(i64 %r1966, i64 %r1967, i64 7)
  store i64 %r1968, ptr %t1969
  %r1970 = load i64, ptr %t1969
  store i64 %r1970, ptr %t1971
  store i64 2, ptr %t1972
  %r1973 = load i64, ptr %t1972
  %r1974 = call i64 @rt_st(i64 %r1973)
  store i64 %r1974, ptr %t1975
  store i64 16, ptr %t1976
  %r1977 = load i64, ptr %t1975
  %r1978 = load i64, ptr %t1976
  %r1979 = icmp slt i64 %r1977, %r1978
  %r1980 = zext i1 %r1979 to i64
  store i64 %r1980, ptr %t1981
  %r1982 = load i64, ptr %t1981
  %r1983 = icmp ne i64 %r1982, 0
  store i64 zeroinitializer, ptr %t1984
  br i1 %r1983, label %L1985, label %L1987
L1985:
  store i64 16, ptr %t1988
  %r1989 = load i64, ptr %t1988
  store i64 %r1989, ptr %t1971
  store i64 0, ptr %t1984
  br label %L1987
L1987:
  %r1990 = load i64, ptr %t1971
  store i64 %r1990, ptr %t1991
  %r1992 = call i64 @rt_max_word()
  store i64 %r1992, ptr %t1993
  store i64 24, ptr %t1994
  %r1995 = load i64, ptr %t1993
  %r1996 = load i64, ptr %t1994
  %r1997 = call i64 @rt_wquotient(i64 %r1995, i64 %r1996, i64 7)
  store i64 %r1997, ptr %t1998
  %r1999 = load i64, ptr %t1991
  %r2000 = load i64, ptr %t1998
  %r2001 = icmp sgt i64 %r1999, %r2000
  %r2002 = zext i1 %r2001 to i64
  store i64 %r2002, ptr %t2003
  %r2004 = load i64, ptr %t2003
  %r2005 = icmp ne i64 %r2004, 0
  store i64 zeroinitializer, ptr %t2006
  br i1 %r2005, label %L2007, label %L2009
L2007:
  %r2010 = call i64 @rt_sv_fail()
  store i64 %r2010, ptr %t2011
  store i64 0, ptr %t2006
  br label %L2009
L2009:
  store i64 0, ptr %t2012
  %r2013 = load i64, ptr %t2012
  store i64 0, ptr %t2014
  %r2015 = load i64, ptr %t2014
  %r2016 = call i64 @rt_st(i64 %r2015)
  store i64 %r2016, ptr %t2017
  %r2018 = load i64, ptr %t2017
  %r2019 = load i64, ptr %t1971
  store i64 %r2019, ptr %t2020
  store i64 24, ptr %t2021
  %r2022 = load i64, ptr %t2020
  %r2023 = load i64, ptr %t2021
  %r2024 = call i64 @rt_wmul(i64 %r2022, i64 %r2023, i64 7)
  store i64 %r2024, ptr %t2025
  %r2026 = load i64, ptr %t2025
  %r2027 = call i64 @rt_resize(i64 %r2018,i64 %r2026)
  store i64 %r2027, ptr %t2028
  %r2029 = load i64, ptr %t2028
  %r2030 = call i64 @rt_set_st(i64 %r2013,i64 %r2029)
  store i64 %r2030, ptr %t2031
  store i64 2, ptr %t2032
  %r2033 = load i64, ptr %t2032
  %r2034 = load i64, ptr %t1971
  store i64 %r2034, ptr %t2035
  %r2036 = load i64, ptr %t2035
  %r2037 = call i64 @rt_set_st(i64 %r2033,i64 %r2036)
  store i64 %r2037, ptr %t2038
  store i64 0, ptr %t1957
  br label %L1960
L1960:
  store i64 1, ptr %t2039
  %r2040 = load i64, ptr %t2039
  %r2041 = call i64 @rt_st(i64 %r2040)
  store i64 %r2041, ptr %t2042
  %r2043 = load i64, ptr %t2042
  store i64 %r2043, ptr %t2044
  %r2045 = load i64, ptr %t2044
  store i64 %r2045, ptr %t2046
  %r2047 = load i64, ptr %t2046
  %r2048 = call i64 @rt_s_slot(i64 %r2047)
  store i64 %r2048, ptr %t2049
  %r2050 = load i64, ptr %t2049
  store i64 %r2050, ptr %t2051
  %r2052 = load i64, ptr %t2051
  store i64 %r2052, ptr %t2053
  %r2054 = load i64, ptr %t2053
  store i64 0, ptr %t2055
  %r2056 = load i64, ptr %t2055
  %r2057 = call i64 @rt_poke(i64 %r2054,i64 %r2056)
  store i64 %r2057, ptr %t2058
  %r2059 = load i64, ptr %t2051
  store i64 %r2059, ptr %t2060
  %r2061 = load i64, ptr %t2060
  store i64 1, ptr %t2062
  %r2063 = load i64, ptr %t2062
  %r2064 = call i64 @rt_at(i64 %r2061,i64 %r2063)
  store i64 %r2064, ptr %t2065
  %r2066 = load i64, ptr %t2065
  store i64 0, ptr %t2067
  %r2068 = load i64, ptr %t2067
  %r2069 = call i64 @rt_poke(i64 %r2066,i64 %r2068)
  store i64 %r2069, ptr %t2070
  %r2071 = load i64, ptr %t2051
  store i64 %r2071, ptr %t2072
  %r2073 = load i64, ptr %t2072
  store i64 2, ptr %t2074
  %r2075 = load i64, ptr %t2074
  %r2076 = call i64 @rt_at(i64 %r2073,i64 %r2075)
  store i64 %r2076, ptr %t2077
  %r2078 = load i64, ptr %t2077
  store i64 0, ptr %t2079
  %r2080 = load i64, ptr %t2079
  %r2081 = call i64 @rt_poke(i64 %r2078,i64 %r2080)
  store i64 %r2081, ptr %t2082
  store i64 1, ptr %t2083
  %r2084 = load i64, ptr %t2083
  %r2085 = load i64, ptr %t2044
  store i64 %r2085, ptr %t2086
  store i64 1, ptr %t2087
  %r2088 = load i64, ptr %t2086
  %r2089 = load i64, ptr %t2087
  %r2090 = call i64 @rt_wadd(i64 %r2088, i64 %r2089, i64 7)
  store i64 %r2090, ptr %t2091
  %r2092 = load i64, ptr %t2091
  %r2093 = call i64 @rt_set_st(i64 %r2084,i64 %r2092)
  store i64 %r2093, ptr %t2094
  %r2095 = load i64, ptr %t2044
  store i64 %r2095, ptr %t2096
  %r2097 = load i64, ptr %t2096
  ret i64 %r2097
}
define i64 @rt_str_range() {
entry:
  %t2099 = alloca i64
  %t2101 = alloca i64
  %t2103 = alloca i64
  %r2098 = call i64 @rt_m_prefix()
  store i64 %r2098, ptr %t2099
  %r2100 = call i64 @rt_m_str_range()
  store i64 %r2100, ptr %t2101
  %r2102 = call i64 @rt_die()
  store i64 %r2102, ptr %t2103
  ret i64 0
}
define i64 @rt_str_freed() {
entry:
  %t2105 = alloca i64
  %t2107 = alloca i64
  %t2109 = alloca i64
  %r2104 = call i64 @rt_m_prefix()
  store i64 %r2104, ptr %t2105
  %r2106 = call i64 @rt_m_str_freed()
  store i64 %r2106, ptr %t2107
  %r2108 = call i64 @rt_die()
  store i64 %r2108, ptr %t2109
  ret i64 0
}
define i64 @rt_sv_obj(i64 %a77) {
entry:
  %t2110 = alloca i64
  %t2112 = alloca i64
  %t2113 = alloca i64
  %t2118 = alloca i64
  %t2120 = alloca i64
  %t2126 = alloca i64
  %t2127 = alloca i64
  %t2130 = alloca i64
  %t2135 = alloca i64
  %t2144 = alloca i64
  %t2139 = alloca i64
  %t2146 = alloca i64
  %t2149 = alloca i64
  %t2151 = alloca i64
  %t2153 = alloca i64
  %t2155 = alloca i64
  %t2158 = alloca i64
  %t2161 = alloca i64
  %t2162 = alloca i64
  %t2167 = alloca i64
  %t2175 = alloca i64
  %t2170 = alloca i64
  %t2177 = alloca i64
  store i64 %a77, ptr %t2110
  %r2111 = load i64, ptr %t2110
  store i64 %r2111, ptr %t2112
  store i64 0, ptr %t2113
  %r2114 = load i64, ptr %t2112
  %r2115 = load i64, ptr %t2113
  %r2116 = icmp slt i64 %r2114, %r2115
  %r2117 = zext i1 %r2116 to i64
  store i64 %r2117, ptr %t2118
  %r2119 = load i64, ptr %t2118
  store i64 %r2119, ptr %t2120
  %r2121 = load i64, ptr %t2120
  %r2122 = icmp ne i64 %r2121, 0
  br i1 %r2122, label %L2124, label %L2123
L2123:
  %r2125 = load i64, ptr %t2110
  store i64 %r2125, ptr %t2126
  store i64 1, ptr %t2127
  %r2128 = load i64, ptr %t2127
  %r2129 = call i64 @rt_st(i64 %r2128)
  store i64 %r2129, ptr %t2130
  %r2131 = load i64, ptr %t2126
  %r2132 = load i64, ptr %t2130
  %r2133 = icmp sge i64 %r2131, %r2132
  %r2134 = zext i1 %r2133 to i64
  store i64 %r2134, ptr %t2135
  %r2136 = load i64, ptr %t2135
  store i64 %r2136, ptr %t2120
  br label %L2124
L2124:
  %r2137 = load i64, ptr %t2120
  %r2138 = icmp ne i64 %r2137, 0
  store i64 zeroinitializer, ptr %t2139
  br i1 %r2138, label %L2140, label %L2142
L2140:
  %r2143 = call i64 @rt_str_range()
  store i64 %r2143, ptr %t2144
  store i64 0, ptr %t2139
  br label %L2142
L2142:
  %r2145 = load i64, ptr %t2110
  store i64 %r2145, ptr %t2146
  %r2147 = load i64, ptr %t2146
  %r2148 = call i64 @rt_s_slot(i64 %r2147)
  store i64 %r2148, ptr %t2149
  %r2150 = load i64, ptr %t2149
  store i64 %r2150, ptr %t2151
  %r2152 = load i64, ptr %t2151
  store i64 %r2152, ptr %t2153
  %r2154 = load i64, ptr %t2153
  store i64 1, ptr %t2155
  %r2156 = load i64, ptr %t2155
  %r2157 = call i64 @rt_at(i64 %r2154,i64 %r2156)
  store i64 %r2157, ptr %t2158
  %r2159 = load i64, ptr %t2158
  %r2160 = call i64 @rt_peek(i64 %r2159)
  store i64 %r2160, ptr %t2161
  store i64 -1, ptr %t2162
  %r2163 = load i64, ptr %t2161
  %r2164 = load i64, ptr %t2162
  %r2165 = icmp eq i64 %r2163, %r2164
  %r2166 = zext i1 %r2165 to i64
  store i64 %r2166, ptr %t2167
  %r2168 = load i64, ptr %t2167
  %r2169 = icmp ne i64 %r2168, 0
  store i64 zeroinitializer, ptr %t2170
  br i1 %r2169, label %L2171, label %L2173
L2171:
  %r2174 = call i64 @rt_str_freed()
  store i64 %r2174, ptr %t2175
  store i64 0, ptr %t2170
  br label %L2173
L2173:
  %r2176 = load i64, ptr %t2151
  store i64 %r2176, ptr %t2177
  %r2178 = load i64, ptr %t2177
  ret i64 %r2178
}
define i64 @rt_s_reserve(i64 %a78,i64 %a79) {
entry:
  %t2179 = alloca i64
  %t2180 = alloca i64
  %t2182 = alloca i64
  %t2184 = alloca i64
  %t2186 = alloca i64
  %t2189 = alloca i64
  %t2192 = alloca i64
  %t2197 = alloca i64
  %t2205 = alloca i64
  %t2207 = alloca i64
  %t2210 = alloca i64
  %t2213 = alloca i64
  %t2216 = alloca i64
  %t2218 = alloca i64
  %t2221 = alloca i64
  %t2223 = alloca i64
  %t2225 = alloca i64
  %t2227 = alloca i64
  %t2230 = alloca i64
  %t2233 = alloca i64
  %t2235 = alloca i64
  %t2238 = alloca i64
  %t2241 = alloca i64
  %t2244 = alloca i64
  %t2247 = alloca i64
  %t2250 = alloca i64
  %t2252 = alloca i64
  %t2254 = alloca i64
  %t2257 = alloca i64
  %t2260 = alloca i64
  %t2263 = alloca i64
  %t2200 = alloca i64
  store i64 %a78, ptr %t2179
  store i64 %a79, ptr %t2180
  %r2181 = load i64, ptr %t2180
  store i64 %r2181, ptr %t2182
  %r2183 = load i64, ptr %t2179
  store i64 %r2183, ptr %t2184
  %r2185 = load i64, ptr %t2184
  store i64 1, ptr %t2186
  %r2187 = load i64, ptr %t2186
  %r2188 = call i64 @rt_at(i64 %r2185,i64 %r2187)
  store i64 %r2188, ptr %t2189
  %r2190 = load i64, ptr %t2189
  %r2191 = call i64 @rt_peek(i64 %r2190)
  store i64 %r2191, ptr %t2192
  %r2193 = load i64, ptr %t2182
  %r2194 = load i64, ptr %t2192
  %r2195 = icmp sgt i64 %r2193, %r2194
  %r2196 = zext i1 %r2195 to i64
  store i64 %r2196, ptr %t2197
  %r2198 = load i64, ptr %t2197
  %r2199 = icmp ne i64 %r2198, 0
  store i64 zeroinitializer, ptr %t2200
  br i1 %r2199, label %L2201, label %L2203
L2201:
  %r2204 = load i64, ptr %t2179
  store i64 %r2204, ptr %t2205
  %r2206 = load i64, ptr %t2205
  store i64 1, ptr %t2207
  %r2208 = load i64, ptr %t2207
  %r2209 = call i64 @rt_at(i64 %r2206,i64 %r2208)
  store i64 %r2209, ptr %t2210
  %r2211 = load i64, ptr %t2210
  %r2212 = call i64 @rt_peek(i64 %r2211)
  store i64 %r2212, ptr %t2213
  %r2214 = load i64, ptr %t2213
  %r2215 = load i64, ptr %t2180
  store i64 %r2215, ptr %t2216
  %r2217 = load i64, ptr %t2216
  store i64 16, ptr %t2218
  %r2219 = load i64, ptr %t2218
  %r2220 = call i64 @rt_grown_cap(i64 %r2214,i64 %r2217,i64 %r2219)
  store i64 %r2220, ptr %t2221
  %r2222 = load i64, ptr %t2221
  store i64 %r2222, ptr %t2223
  %r2224 = load i64, ptr %t2179
  store i64 %r2224, ptr %t2225
  %r2226 = load i64, ptr %t2225
  store i64 2, ptr %t2227
  %r2228 = load i64, ptr %t2227
  %r2229 = call i64 @rt_at(i64 %r2226,i64 %r2228)
  store i64 %r2229, ptr %t2230
  %r2231 = load i64, ptr %t2230
  %r2232 = load i64, ptr %t2179
  store i64 %r2232, ptr %t2233
  %r2234 = load i64, ptr %t2233
  store i64 2, ptr %t2235
  %r2236 = load i64, ptr %t2235
  %r2237 = call i64 @rt_at(i64 %r2234,i64 %r2236)
  store i64 %r2237, ptr %t2238
  %r2239 = load i64, ptr %t2238
  %r2240 = call i64 @rt_peek(i64 %r2239)
  store i64 %r2240, ptr %t2241
  %r2242 = load i64, ptr %t2241
  %r2243 = load i64, ptr %t2223
  store i64 %r2243, ptr %t2244
  %r2245 = load i64, ptr %t2244
  %r2246 = call i64 @rt_resize(i64 %r2242,i64 %r2245)
  store i64 %r2246, ptr %t2247
  %r2248 = load i64, ptr %t2247
  %r2249 = call i64 @rt_poke(i64 %r2231,i64 %r2248)
  store i64 %r2249, ptr %t2250
  %r2251 = load i64, ptr %t2179
  store i64 %r2251, ptr %t2252
  %r2253 = load i64, ptr %t2252
  store i64 1, ptr %t2254
  %r2255 = load i64, ptr %t2254
  %r2256 = call i64 @rt_at(i64 %r2253,i64 %r2255)
  store i64 %r2256, ptr %t2257
  %r2258 = load i64, ptr %t2257
  %r2259 = load i64, ptr %t2223
  store i64 %r2259, ptr %t2260
  %r2261 = load i64, ptr %t2260
  %r2262 = call i64 @rt_poke(i64 %r2258,i64 %r2261)
  store i64 %r2262, ptr %t2263
  store i64 0, ptr %t2200
  br label %L2203
L2203:
  %r2264 = load i64, ptr %t2200
  ret i64 %r2264
}
define i64 @rt_str_free(i64 %a80) {
entry:
  %t2265 = alloca i64
  %t2267 = alloca i64
  %t2268 = alloca i64
  %t2273 = alloca i64
  %t2280 = alloca i64
  %t2276 = alloca i64
  %t2284 = alloca i64
  %t2287 = alloca i64
  %t2289 = alloca i64
  %t2291 = alloca i64
  %t2293 = alloca i64
  %t2296 = alloca i64
  %t2299 = alloca i64
  %t2303 = alloca i64
  %t2305 = alloca i64
  %t2308 = alloca i64
  %t2310 = alloca i64
  %t2313 = alloca i64
  %t2315 = alloca i64
  %t2317 = alloca i64
  %t2320 = alloca i64
  %t2322 = alloca i64
  %t2325 = alloca i64
  %t2327 = alloca i64
  %t2329 = alloca i64
  %t2332 = alloca i64
  %t2333 = alloca i64
  %t2337 = alloca i64
  %t2340 = alloca i64
  %t2341 = alloca i64
  %t2344 = alloca i64
  %t2345 = alloca i64
  %t2349 = alloca i64
  %t2352 = alloca i64
  %t2353 = alloca i64
  %t2355 = alloca i64
  %t2358 = alloca i64
  %t2359 = alloca i64
  %t2363 = alloca i64
  %t2366 = alloca i64
  %t2367 = alloca i64
  store i64 %a80, ptr %t2265
  %r2266 = load i64, ptr %t2265
  store i64 %r2266, ptr %t2267
  store i64 -1, ptr %t2268
  %r2269 = load i64, ptr %t2267
  %r2270 = load i64, ptr %t2268
  %r2271 = icmp eq i64 %r2269, %r2270
  %r2272 = zext i1 %r2271 to i64
  store i64 %r2272, ptr %t2273
  %r2274 = load i64, ptr %t2273
  %r2275 = icmp ne i64 %r2274, 0
  store i64 zeroinitializer, ptr %t2276
  br i1 %r2275, label %L2277, label %L2279
L2277:
  store i64 0, ptr %t2280
  %r2281 = load i64, ptr %t2280
  ret i64 %r2281
L2282:
  store i64 0, ptr %t2276
  br label %L2279
L2279:
  %r2283 = load i64, ptr %t2265
  store i64 %r2283, ptr %t2284
  %r2285 = load i64, ptr %t2284
  %r2286 = call i64 @rt_sv_obj(i64 %r2285)
  store i64 %r2286, ptr %t2287
  %r2288 = load i64, ptr %t2287
  store i64 %r2288, ptr %t2289
  %r2290 = load i64, ptr %t2289
  store i64 %r2290, ptr %t2291
  %r2292 = load i64, ptr %t2291
  store i64 2, ptr %t2293
  %r2294 = load i64, ptr %t2293
  %r2295 = call i64 @rt_at(i64 %r2292,i64 %r2294)
  store i64 %r2295, ptr %t2296
  %r2297 = load i64, ptr %t2296
  %r2298 = call i64 @rt_peek(i64 %r2297)
  store i64 %r2298, ptr %t2299
  %r2300 = load i64, ptr %t2299
  %r2301 = load i64, ptr %t2299
  call void @free(i64 %r2301)
  %r2302 = load i64, ptr %t2289
  store i64 %r2302, ptr %t2303
  %r2304 = load i64, ptr %t2303
  store i64 2, ptr %t2305
  %r2306 = load i64, ptr %t2305
  %r2307 = call i64 @rt_at(i64 %r2304,i64 %r2306)
  store i64 %r2307, ptr %t2308
  %r2309 = load i64, ptr %t2308
  store i64 0, ptr %t2310
  %r2311 = load i64, ptr %t2310
  %r2312 = call i64 @rt_poke(i64 %r2309,i64 %r2311)
  store i64 %r2312, ptr %t2313
  %r2314 = load i64, ptr %t2289
  store i64 %r2314, ptr %t2315
  %r2316 = load i64, ptr %t2315
  store i64 1, ptr %t2317
  %r2318 = load i64, ptr %t2317
  %r2319 = call i64 @rt_at(i64 %r2316,i64 %r2318)
  store i64 %r2319, ptr %t2320
  %r2321 = load i64, ptr %t2320
  store i64 -1, ptr %t2322
  %r2323 = load i64, ptr %t2322
  %r2324 = call i64 @rt_poke(i64 %r2321,i64 %r2323)
  store i64 %r2324, ptr %t2325
  %r2326 = load i64, ptr %t2289
  store i64 %r2326, ptr %t2327
  %r2328 = load i64, ptr %t2327
  store i64 3, ptr %t2329
  %r2330 = load i64, ptr %t2329
  %r2331 = call i64 @rt_st(i64 %r2330)
  store i64 %r2331, ptr %t2332
  store i64 1, ptr %t2333
  %r2334 = load i64, ptr %t2332
  %r2335 = load i64, ptr %t2333
  %r2336 = call i64 @rt_wsub(i64 %r2334, i64 %r2335, i64 7)
  store i64 %r2336, ptr %t2337
  %r2338 = load i64, ptr %t2337
  %r2339 = call i64 @rt_poke(i64 %r2328,i64 %r2338)
  store i64 %r2339, ptr %t2340
  store i64 3, ptr %t2341
  %r2342 = load i64, ptr %t2341
  %r2343 = load i64, ptr %t2265
  store i64 %r2343, ptr %t2344
  store i64 1, ptr %t2345
  %r2346 = load i64, ptr %t2344
  %r2347 = load i64, ptr %t2345
  %r2348 = call i64 @rt_wadd(i64 %r2346, i64 %r2347, i64 7)
  store i64 %r2348, ptr %t2349
  %r2350 = load i64, ptr %t2349
  %r2351 = call i64 @rt_set_st(i64 %r2342,i64 %r2350)
  store i64 %r2351, ptr %t2352
  store i64 4, ptr %t2353
  %r2354 = load i64, ptr %t2353
  store i64 4, ptr %t2355
  %r2356 = load i64, ptr %t2355
  %r2357 = call i64 @rt_st(i64 %r2356)
  store i64 %r2357, ptr %t2358
  store i64 1, ptr %t2359
  %r2360 = load i64, ptr %t2358
  %r2361 = load i64, ptr %t2359
  %r2362 = call i64 @rt_wsub(i64 %r2360, i64 %r2361, i64 7)
  store i64 %r2362, ptr %t2363
  %r2364 = load i64, ptr %t2363
  %r2365 = call i64 @rt_set_st(i64 %r2354,i64 %r2364)
  store i64 %r2365, ptr %t2366
  store i64 0, ptr %t2367
  %r2368 = load i64, ptr %t2367
  ret i64 %r2368
}
define i64 @rt_str_new() {
entry:
  %t2370 = alloca i64
  %r2369 = call i64 @rt_sv_handle()
  store i64 %r2369, ptr %t2370
  %r2371 = load i64, ptr %t2370
  ret i64 %r2371
}
define i64 @rt_str_copy(i64 %a81) {
entry:
  %t2372 = alloca i64
  %t2374 = alloca i64
  %t2377 = alloca i64
  %t2380 = alloca i64
  %t2382 = alloca i64
  %t2384 = alloca i64
  %t2386 = alloca i64
  %t2388 = alloca i64
  %t2389 = alloca i64
  %t2394 = alloca i64
  %t2402 = alloca i64
  %t2405 = alloca i64
  %t2407 = alloca i64
  %t2409 = alloca i64
  %t2412 = alloca i64
  %t2415 = alloca i64
  %t2417 = alloca i64
  %t2419 = alloca i64
  %t2422 = alloca i64
  %t2425 = alloca i64
  %t2428 = alloca i64
  %t2431 = alloca i64
  %t2433 = alloca i64
  %t2436 = alloca i64
  %t2439 = alloca i64
  %t2442 = alloca i64
  %t2448 = alloca i64
  %t2450 = alloca i64
  %t2453 = alloca i64
  %t2456 = alloca i64
  %t2397 = alloca i64
  %t2458 = alloca i64
  store i64 %a81, ptr %t2372
  %r2373 = load i64, ptr %t2372
  store i64 %r2373, ptr %t2374
  %r2375 = load i64, ptr %t2374
  %r2376 = call i64 @rt_sv_obj(i64 %r2375)
  store i64 %r2376, ptr %t2377
  %r2378 = load i64, ptr %t2377
  %r2379 = call i64 @rt_peek(i64 %r2378)
  store i64 %r2379, ptr %t2380
  %r2381 = load i64, ptr %t2380
  store i64 %r2381, ptr %t2382
  %r2383 = call i64 @rt_sv_handle()
  store i64 %r2383, ptr %t2384
  %r2385 = load i64, ptr %t2384
  store i64 %r2385, ptr %t2386
  %r2387 = load i64, ptr %t2382
  store i64 %r2387, ptr %t2388
  store i64 0, ptr %t2389
  %r2390 = load i64, ptr %t2388
  %r2391 = load i64, ptr %t2389
  %r2392 = icmp sgt i64 %r2390, %r2391
  %r2393 = zext i1 %r2392 to i64
  store i64 %r2393, ptr %t2394
  %r2395 = load i64, ptr %t2394
  %r2396 = icmp ne i64 %r2395, 0
  store i64 zeroinitializer, ptr %t2397
  br i1 %r2396, label %L2398, label %L2400
L2398:
  %r2401 = load i64, ptr %t2386
  store i64 %r2401, ptr %t2402
  %r2403 = load i64, ptr %t2402
  %r2404 = call i64 @rt_sv_obj(i64 %r2403)
  store i64 %r2404, ptr %t2405
  %r2406 = load i64, ptr %t2405
  store i64 %r2406, ptr %t2407
  %r2408 = load i64, ptr %t2407
  store i64 %r2408, ptr %t2409
  %r2410 = load i64, ptr %t2409
  %r2411 = load i64, ptr %t2382
  store i64 %r2411, ptr %t2412
  %r2413 = load i64, ptr %t2412
  %r2414 = call i64 @rt_s_reserve(i64 %r2410,i64 %r2413)
  store i64 %r2414, ptr %t2415
  %r2416 = load i64, ptr %t2407
  store i64 %r2416, ptr %t2417
  %r2418 = load i64, ptr %t2417
  store i64 2, ptr %t2419
  %r2420 = load i64, ptr %t2419
  %r2421 = call i64 @rt_at(i64 %r2418,i64 %r2420)
  store i64 %r2421, ptr %t2422
  %r2423 = load i64, ptr %t2422
  %r2424 = call i64 @rt_peek(i64 %r2423)
  store i64 %r2424, ptr %t2425
  %r2426 = load i64, ptr %t2425
  %r2427 = load i64, ptr %t2372
  store i64 %r2427, ptr %t2428
  %r2429 = load i64, ptr %t2428
  %r2430 = call i64 @rt_sv_obj(i64 %r2429)
  store i64 %r2430, ptr %t2431
  %r2432 = load i64, ptr %t2431
  store i64 2, ptr %t2433
  %r2434 = load i64, ptr %t2433
  %r2435 = call i64 @rt_at(i64 %r2432,i64 %r2434)
  store i64 %r2435, ptr %t2436
  %r2437 = load i64, ptr %t2436
  %r2438 = call i64 @rt_peek(i64 %r2437)
  store i64 %r2438, ptr %t2439
  %r2440 = load i64, ptr %t2439
  %r2441 = load i64, ptr %t2382
  store i64 %r2441, ptr %t2442
  %r2443 = load i64, ptr %t2442
  %r2444 = load i64, ptr %t2425
  %r2445 = load i64, ptr %t2439
  %r2446 = load i64, ptr %t2442
  %r2447 = call i64 @memcpy(i64 %r2444, i64 %r2445, i64 %r2446)
  store i64 %r2447, ptr %t2448
  %r2449 = load i64, ptr %t2407
  store i64 %r2449, ptr %t2450
  %r2451 = load i64, ptr %t2450
  %r2452 = load i64, ptr %t2382
  store i64 %r2452, ptr %t2453
  %r2454 = load i64, ptr %t2453
  %r2455 = call i64 @rt_poke(i64 %r2451,i64 %r2454)
  store i64 %r2455, ptr %t2456
  store i64 0, ptr %t2397
  br label %L2400
L2400:
  %r2457 = load i64, ptr %t2386
  store i64 %r2457, ptr %t2458
  %r2459 = load i64, ptr %t2458
  ret i64 %r2459
}
define i64 @rt_str_push_byte(i64 %a82,i64 %a83) {
entry:
  %t2460 = alloca i64
  %t2461 = alloca i64
  %t2463 = alloca i64
  %t2466 = alloca i64
  %t2468 = alloca i64
  %t2470 = alloca i64
  %t2473 = alloca i64
  %t2475 = alloca i64
  %t2477 = alloca i64
  %t2480 = alloca i64
  %t2481 = alloca i64
  %t2485 = alloca i64
  %t2488 = alloca i64
  %t2490 = alloca i64
  %t2492 = alloca i64
  %t2495 = alloca i64
  %t2498 = alloca i64
  %t2500 = alloca i64
  %t2504 = alloca i64
  %t2507 = alloca i64
  %t2510 = alloca i64
  %t2512 = alloca i64
  %t2515 = alloca i64
  %t2516 = alloca i64
  %t2520 = alloca i64
  %t2523 = alloca i64
  %t2524 = alloca i64
  store i64 %a82, ptr %t2460
  store i64 %a83, ptr %t2461
  %r2462 = load i64, ptr %t2460
  store i64 %r2462, ptr %t2463
  %r2464 = load i64, ptr %t2463
  %r2465 = call i64 @rt_sv_obj(i64 %r2464)
  store i64 %r2465, ptr %t2466
  %r2467 = load i64, ptr %t2466
  store i64 %r2467, ptr %t2468
  %r2469 = load i64, ptr %t2468
  store i64 %r2469, ptr %t2470
  %r2471 = load i64, ptr %t2470
  %r2472 = call i64 @rt_peek(i64 %r2471)
  store i64 %r2472, ptr %t2473
  %r2474 = load i64, ptr %t2473
  store i64 %r2474, ptr %t2475
  %r2476 = load i64, ptr %t2468
  store i64 %r2476, ptr %t2477
  %r2478 = load i64, ptr %t2477
  %r2479 = load i64, ptr %t2475
  store i64 %r2479, ptr %t2480
  store i64 1, ptr %t2481
  %r2482 = load i64, ptr %t2480
  %r2483 = load i64, ptr %t2481
  %r2484 = call i64 @rt_wadd(i64 %r2482, i64 %r2483, i64 7)
  store i64 %r2484, ptr %t2485
  %r2486 = load i64, ptr %t2485
  %r2487 = call i64 @rt_s_reserve(i64 %r2478,i64 %r2486)
  store i64 %r2487, ptr %t2488
  %r2489 = load i64, ptr %t2468
  store i64 %r2489, ptr %t2490
  %r2491 = load i64, ptr %t2490
  store i64 2, ptr %t2492
  %r2493 = load i64, ptr %t2492
  %r2494 = call i64 @rt_at(i64 %r2491,i64 %r2493)
  store i64 %r2494, ptr %t2495
  %r2496 = load i64, ptr %t2495
  %r2497 = call i64 @rt_peek(i64 %r2496)
  store i64 %r2497, ptr %t2498
  %r2499 = load i64, ptr %t2475
  store i64 %r2499, ptr %t2500
  %r2501 = load i64, ptr %t2498
  %r2502 = load i64, ptr %t2500
  %r2503 = call i64 @rt_wadd(i64 %r2501, i64 %r2502, i64 7)
  store i64 %r2503, ptr %t2504
  %r2505 = load i64, ptr %t2504
  %r2506 = load i64, ptr %t2461
  store i64 %r2506, ptr %t2507
  %r2508 = load i64, ptr %t2507
  %r2509 = call i64 @rt_poke8(i64 %r2505,i64 %r2508)
  store i64 %r2509, ptr %t2510
  %r2511 = load i64, ptr %t2468
  store i64 %r2511, ptr %t2512
  %r2513 = load i64, ptr %t2512
  %r2514 = load i64, ptr %t2475
  store i64 %r2514, ptr %t2515
  store i64 1, ptr %t2516
  %r2517 = load i64, ptr %t2515
  %r2518 = load i64, ptr %t2516
  %r2519 = call i64 @rt_wadd(i64 %r2517, i64 %r2518, i64 7)
  store i64 %r2519, ptr %t2520
  %r2521 = load i64, ptr %t2520
  %r2522 = call i64 @rt_poke(i64 %r2513,i64 %r2521)
  store i64 %r2522, ptr %t2523
  store i64 0, ptr %t2524
  %r2525 = load i64, ptr %t2524
  ret i64 %r2525
}
define i64 @rt_str_push_char(i64 %a84,i64 %a85) {
entry:
  %t2526 = alloca i64
  %t2527 = alloca i64
  %t2529 = alloca i64
  %t2530 = alloca i64
  %t2535 = alloca i64
  %t2543 = alloca i64
  %t2546 = alloca i64
  %t2549 = alloca i64
  %t2538 = alloca i64
  %t2553 = alloca i64
  %t2556 = alloca i64
  %t2558 = alloca i64
  %t2560 = alloca i64
  %t2563 = alloca i64
  %t2565 = alloca i64
  %t2567 = alloca i64
  %t2568 = alloca i64
  %t2573 = alloca i64
  %t2580 = alloca i64
  %t2583 = alloca i64
  %t2584 = alloca i64
  %t2589 = alloca i64
  %t2596 = alloca i64
  %t2598 = alloca i64
  %t2592 = alloca i64
  %t2576 = alloca i64
  %t2602 = alloca i64
  %t2604 = alloca i64
  %t2607 = alloca i64
  %t2609 = alloca i64
  %t2613 = alloca i64
  %t2616 = alloca i64
  %t2618 = alloca i64
  %t2620 = alloca i64
  %t2623 = alloca i64
  %t2626 = alloca i64
  %t2628 = alloca i64
  %t2632 = alloca i64
  %t2634 = alloca i64
  %t2636 = alloca i64
  %t2637 = alloca i64
  %t2642 = alloca i64
  %t2650 = alloca i64
  %t2652 = alloca i64
  %t2654 = alloca i64
  %t2655 = alloca i64
  %t2659 = alloca i64
  %t2663 = alloca i64
  %t2666 = alloca i64
  %t2668 = alloca i64
  %t2669 = alloca i64
  %t2674 = alloca i64
  %t2682 = alloca i64
  %t2684 = alloca i64
  %t2686 = alloca i64
  %t2687 = alloca i64
  %t2691 = alloca i64
  %t2695 = alloca i64
  %t2698 = alloca i64
  %t2700 = alloca i64
  %t2701 = alloca i64
  %t2705 = alloca i64
  %t2707 = alloca i64
  %t2709 = alloca i64
  %t2710 = alloca i64
  %t2714 = alloca i64
  %t2715 = alloca i64
  %t2719 = alloca i64
  %t2723 = alloca i64
  %t2726 = alloca i64
  %t2728 = alloca i64
  %t2730 = alloca i64
  %t2732 = alloca i64
  %t2733 = alloca i64
  %t2737 = alloca i64
  %t2741 = alloca i64
  %t2744 = alloca i64
  %t2746 = alloca i64
  %t2747 = alloca i64
  %t2751 = alloca i64
  %t2753 = alloca i64
  %t2755 = alloca i64
  %t2756 = alloca i64
  %t2760 = alloca i64
  %t2761 = alloca i64
  %t2765 = alloca i64
  %t2769 = alloca i64
  %t2772 = alloca i64
  %t2774 = alloca i64
  %t2775 = alloca i64
  %t2779 = alloca i64
  %t2781 = alloca i64
  %t2783 = alloca i64
  %t2784 = alloca i64
  %t2788 = alloca i64
  %t2789 = alloca i64
  %t2793 = alloca i64
  %t2797 = alloca i64
  %t2800 = alloca i64
  %t2677 = alloca i64
  %t2645 = alloca i64
  %t2803 = alloca i64
  %t2805 = alloca i64
  %t2809 = alloca i64
  %t2810 = alloca i64
  %t2814 = alloca i64
  %t2816 = alloca i64
  %t2818 = alloca i64
  %t2819 = alloca i64
  %t2823 = alloca i64
  %t2827 = alloca i64
  %t2830 = alloca i64
  %t2832 = alloca i64
  %t2835 = alloca i64
  %t2837 = alloca i64
  %t2841 = alloca i64
  %t2844 = alloca i64
  %t2845 = alloca i64
  store i64 %a84, ptr %t2526
  store i64 %a85, ptr %t2527
  %r2528 = load i64, ptr %t2527
  store i64 %r2528, ptr %t2529
  store i64 128, ptr %t2530
  %r2531 = load i64, ptr %t2529
  %r2532 = load i64, ptr %t2530
  %r2533 = icmp slt i64 %r2531, %r2532
  %r2534 = zext i1 %r2533 to i64
  store i64 %r2534, ptr %t2535
  %r2536 = load i64, ptr %t2535
  %r2537 = icmp ne i64 %r2536, 0
  store i64 zeroinitializer, ptr %t2538
  br i1 %r2537, label %L2539, label %L2541
L2539:
  %r2542 = load i64, ptr %t2526
  store i64 %r2542, ptr %t2543
  %r2544 = load i64, ptr %t2543
  %r2545 = load i64, ptr %t2527
  store i64 %r2545, ptr %t2546
  %r2547 = load i64, ptr %t2546
  %r2548 = call i64 @rt_str_push_byte(i64 %r2544,i64 %r2547)
  store i64 %r2548, ptr %t2549
  %r2550 = load i64, ptr %t2549
  ret i64 %r2550
L2551:
  store i64 0, ptr %t2538
  br label %L2541
L2541:
  %r2552 = load i64, ptr %t2526
  store i64 %r2552, ptr %t2553
  %r2554 = load i64, ptr %t2553
  %r2555 = call i64 @rt_sv_obj(i64 %r2554)
  store i64 %r2555, ptr %t2556
  %r2557 = load i64, ptr %t2556
  store i64 %r2557, ptr %t2558
  %r2559 = load i64, ptr %t2558
  store i64 %r2559, ptr %t2560
  %r2561 = load i64, ptr %t2560
  %r2562 = call i64 @rt_peek(i64 %r2561)
  store i64 %r2562, ptr %t2563
  %r2564 = load i64, ptr %t2563
  store i64 %r2564, ptr %t2565
  %r2566 = load i64, ptr %t2527
  store i64 %r2566, ptr %t2567
  store i64 2048, ptr %t2568
  %r2569 = load i64, ptr %t2567
  %r2570 = load i64, ptr %t2568
  %r2571 = icmp slt i64 %r2569, %r2570
  %r2572 = zext i1 %r2571 to i64
  store i64 %r2572, ptr %t2573
  %r2574 = load i64, ptr %t2573
  %r2575 = icmp ne i64 %r2574, 0
  store i64 zeroinitializer, ptr %t2576
  br i1 %r2575, label %L2577, label %L2578
L2577:
  store i64 2, ptr %t2580
  %r2581 = load i64, ptr %t2580
  store i64 %r2581, ptr %t2576
  br label %L2579
L2578:
  %r2582 = load i64, ptr %t2527
  store i64 %r2582, ptr %t2583
  store i64 65536, ptr %t2584
  %r2585 = load i64, ptr %t2583
  %r2586 = load i64, ptr %t2584
  %r2587 = icmp slt i64 %r2585, %r2586
  %r2588 = zext i1 %r2587 to i64
  store i64 %r2588, ptr %t2589
  %r2590 = load i64, ptr %t2589
  %r2591 = icmp ne i64 %r2590, 0
  store i64 zeroinitializer, ptr %t2592
  br i1 %r2591, label %L2593, label %L2594
L2593:
  store i64 3, ptr %t2596
  %r2597 = load i64, ptr %t2596
  store i64 %r2597, ptr %t2592
  br label %L2595
L2594:
  store i64 4, ptr %t2598
  %r2599 = load i64, ptr %t2598
  store i64 %r2599, ptr %t2592
  br label %L2595
L2595:
  %r2600 = load i64, ptr %t2592
  store i64 %r2600, ptr %t2576
  br label %L2579
L2579:
  %r2601 = load i64, ptr %t2576
  store i64 %r2601, ptr %t2602
  %r2603 = load i64, ptr %t2558
  store i64 %r2603, ptr %t2604
  %r2605 = load i64, ptr %t2604
  %r2606 = load i64, ptr %t2565
  store i64 %r2606, ptr %t2607
  %r2608 = load i64, ptr %t2602
  store i64 %r2608, ptr %t2609
  %r2610 = load i64, ptr %t2607
  %r2611 = load i64, ptr %t2609
  %r2612 = call i64 @rt_wadd(i64 %r2610, i64 %r2611, i64 7)
  store i64 %r2612, ptr %t2613
  %r2614 = load i64, ptr %t2613
  %r2615 = call i64 @rt_s_reserve(i64 %r2605,i64 %r2614)
  store i64 %r2615, ptr %t2616
  %r2617 = load i64, ptr %t2558
  store i64 %r2617, ptr %t2618
  %r2619 = load i64, ptr %t2618
  store i64 2, ptr %t2620
  %r2621 = load i64, ptr %t2620
  %r2622 = call i64 @rt_at(i64 %r2619,i64 %r2621)
  store i64 %r2622, ptr %t2623
  %r2624 = load i64, ptr %t2623
  %r2625 = call i64 @rt_peek(i64 %r2624)
  store i64 %r2625, ptr %t2626
  %r2627 = load i64, ptr %t2565
  store i64 %r2627, ptr %t2628
  %r2629 = load i64, ptr %t2626
  %r2630 = load i64, ptr %t2628
  %r2631 = call i64 @rt_wadd(i64 %r2629, i64 %r2630, i64 7)
  store i64 %r2631, ptr %t2632
  %r2633 = load i64, ptr %t2632
  store i64 %r2633, ptr %t2634
  %r2635 = load i64, ptr %t2602
  store i64 %r2635, ptr %t2636
  store i64 2, ptr %t2637
  %r2638 = load i64, ptr %t2636
  %r2639 = load i64, ptr %t2637
  %r2640 = icmp eq i64 %r2638, %r2639
  %r2641 = zext i1 %r2640 to i64
  store i64 %r2641, ptr %t2642
  %r2643 = load i64, ptr %t2642
  %r2644 = icmp ne i64 %r2643, 0
  store i64 zeroinitializer, ptr %t2645
  br i1 %r2644, label %L2646, label %L2647
L2646:
  %r2649 = load i64, ptr %t2634
  store i64 %r2649, ptr %t2650
  %r2651 = load i64, ptr %t2650
  store i64 192, ptr %t2652
  %r2653 = load i64, ptr %t2527
  store i64 %r2653, ptr %t2654
  store i64 64, ptr %t2655
  %r2656 = load i64, ptr %t2654
  %r2657 = load i64, ptr %t2655
  %r2658 = call i64 @rt_wquotient(i64 %r2656, i64 %r2657, i64 7)
  store i64 %r2658, ptr %t2659
  %r2660 = load i64, ptr %t2652
  %r2661 = load i64, ptr %t2659
  %r2662 = call i64 @rt_wadd(i64 %r2660, i64 %r2661, i64 7)
  store i64 %r2662, ptr %t2663
  %r2664 = load i64, ptr %t2663
  %r2665 = call i64 @rt_poke8(i64 %r2651,i64 %r2664)
  store i64 %r2665, ptr %t2666
  store i64 0, ptr %t2645
  br label %L2648
L2647:
  %r2667 = load i64, ptr %t2602
  store i64 %r2667, ptr %t2668
  store i64 3, ptr %t2669
  %r2670 = load i64, ptr %t2668
  %r2671 = load i64, ptr %t2669
  %r2672 = icmp eq i64 %r2670, %r2671
  %r2673 = zext i1 %r2672 to i64
  store i64 %r2673, ptr %t2674
  %r2675 = load i64, ptr %t2674
  %r2676 = icmp ne i64 %r2675, 0
  store i64 zeroinitializer, ptr %t2677
  br i1 %r2676, label %L2678, label %L2679
L2678:
  %r2681 = load i64, ptr %t2634
  store i64 %r2681, ptr %t2682
  %r2683 = load i64, ptr %t2682
  store i64 224, ptr %t2684
  %r2685 = load i64, ptr %t2527
  store i64 %r2685, ptr %t2686
  store i64 4096, ptr %t2687
  %r2688 = load i64, ptr %t2686
  %r2689 = load i64, ptr %t2687
  %r2690 = call i64 @rt_wquotient(i64 %r2688, i64 %r2689, i64 7)
  store i64 %r2690, ptr %t2691
  %r2692 = load i64, ptr %t2684
  %r2693 = load i64, ptr %t2691
  %r2694 = call i64 @rt_wadd(i64 %r2692, i64 %r2693, i64 7)
  store i64 %r2694, ptr %t2695
  %r2696 = load i64, ptr %t2695
  %r2697 = call i64 @rt_poke8(i64 %r2683,i64 %r2696)
  store i64 %r2697, ptr %t2698
  %r2699 = load i64, ptr %t2634
  store i64 %r2699, ptr %t2700
  store i64 1, ptr %t2701
  %r2702 = load i64, ptr %t2700
  %r2703 = load i64, ptr %t2701
  %r2704 = call i64 @rt_wadd(i64 %r2702, i64 %r2703, i64 7)
  store i64 %r2704, ptr %t2705
  %r2706 = load i64, ptr %t2705
  store i64 128, ptr %t2707
  %r2708 = load i64, ptr %t2527
  store i64 %r2708, ptr %t2709
  store i64 64, ptr %t2710
  %r2711 = load i64, ptr %t2709
  %r2712 = load i64, ptr %t2710
  %r2713 = call i64 @rt_wquotient(i64 %r2711, i64 %r2712, i64 7)
  store i64 %r2713, ptr %t2714
  store i64 64, ptr %t2715
  %r2716 = load i64, ptr %t2714
  %r2717 = load i64, ptr %t2715
  %r2718 = call i64 @rt_wremainder(i64 %r2716, i64 %r2717, i64 7)
  store i64 %r2718, ptr %t2719
  %r2720 = load i64, ptr %t2707
  %r2721 = load i64, ptr %t2719
  %r2722 = call i64 @rt_wadd(i64 %r2720, i64 %r2721, i64 7)
  store i64 %r2722, ptr %t2723
  %r2724 = load i64, ptr %t2723
  %r2725 = call i64 @rt_poke8(i64 %r2706,i64 %r2724)
  store i64 %r2725, ptr %t2726
  store i64 0, ptr %t2677
  br label %L2680
L2679:
  %r2727 = load i64, ptr %t2634
  store i64 %r2727, ptr %t2728
  %r2729 = load i64, ptr %t2728
  store i64 240, ptr %t2730
  %r2731 = load i64, ptr %t2527
  store i64 %r2731, ptr %t2732
  store i64 262144, ptr %t2733
  %r2734 = load i64, ptr %t2732
  %r2735 = load i64, ptr %t2733
  %r2736 = call i64 @rt_wquotient(i64 %r2734, i64 %r2735, i64 7)
  store i64 %r2736, ptr %t2737
  %r2738 = load i64, ptr %t2730
  %r2739 = load i64, ptr %t2737
  %r2740 = call i64 @rt_wadd(i64 %r2738, i64 %r2739, i64 7)
  store i64 %r2740, ptr %t2741
  %r2742 = load i64, ptr %t2741
  %r2743 = call i64 @rt_poke8(i64 %r2729,i64 %r2742)
  store i64 %r2743, ptr %t2744
  %r2745 = load i64, ptr %t2634
  store i64 %r2745, ptr %t2746
  store i64 1, ptr %t2747
  %r2748 = load i64, ptr %t2746
  %r2749 = load i64, ptr %t2747
  %r2750 = call i64 @rt_wadd(i64 %r2748, i64 %r2749, i64 7)
  store i64 %r2750, ptr %t2751
  %r2752 = load i64, ptr %t2751
  store i64 128, ptr %t2753
  %r2754 = load i64, ptr %t2527
  store i64 %r2754, ptr %t2755
  store i64 4096, ptr %t2756
  %r2757 = load i64, ptr %t2755
  %r2758 = load i64, ptr %t2756
  %r2759 = call i64 @rt_wquotient(i64 %r2757, i64 %r2758, i64 7)
  store i64 %r2759, ptr %t2760
  store i64 64, ptr %t2761
  %r2762 = load i64, ptr %t2760
  %r2763 = load i64, ptr %t2761
  %r2764 = call i64 @rt_wremainder(i64 %r2762, i64 %r2763, i64 7)
  store i64 %r2764, ptr %t2765
  %r2766 = load i64, ptr %t2753
  %r2767 = load i64, ptr %t2765
  %r2768 = call i64 @rt_wadd(i64 %r2766, i64 %r2767, i64 7)
  store i64 %r2768, ptr %t2769
  %r2770 = load i64, ptr %t2769
  %r2771 = call i64 @rt_poke8(i64 %r2752,i64 %r2770)
  store i64 %r2771, ptr %t2772
  %r2773 = load i64, ptr %t2634
  store i64 %r2773, ptr %t2774
  store i64 2, ptr %t2775
  %r2776 = load i64, ptr %t2774
  %r2777 = load i64, ptr %t2775
  %r2778 = call i64 @rt_wadd(i64 %r2776, i64 %r2777, i64 7)
  store i64 %r2778, ptr %t2779
  %r2780 = load i64, ptr %t2779
  store i64 128, ptr %t2781
  %r2782 = load i64, ptr %t2527
  store i64 %r2782, ptr %t2783
  store i64 64, ptr %t2784
  %r2785 = load i64, ptr %t2783
  %r2786 = load i64, ptr %t2784
  %r2787 = call i64 @rt_wquotient(i64 %r2785, i64 %r2786, i64 7)
  store i64 %r2787, ptr %t2788
  store i64 64, ptr %t2789
  %r2790 = load i64, ptr %t2788
  %r2791 = load i64, ptr %t2789
  %r2792 = call i64 @rt_wremainder(i64 %r2790, i64 %r2791, i64 7)
  store i64 %r2792, ptr %t2793
  %r2794 = load i64, ptr %t2781
  %r2795 = load i64, ptr %t2793
  %r2796 = call i64 @rt_wadd(i64 %r2794, i64 %r2795, i64 7)
  store i64 %r2796, ptr %t2797
  %r2798 = load i64, ptr %t2797
  %r2799 = call i64 @rt_poke8(i64 %r2780,i64 %r2798)
  store i64 %r2799, ptr %t2800
  store i64 0, ptr %t2677
  br label %L2680
L2680:
  %r2801 = load i64, ptr %t2677
  store i64 %r2801, ptr %t2645
  br label %L2648
L2648:
  %r2802 = load i64, ptr %t2634
  store i64 %r2802, ptr %t2803
  %r2804 = load i64, ptr %t2602
  store i64 %r2804, ptr %t2805
  %r2806 = load i64, ptr %t2803
  %r2807 = load i64, ptr %t2805
  %r2808 = call i64 @rt_wadd(i64 %r2806, i64 %r2807, i64 7)
  store i64 %r2808, ptr %t2809
  store i64 1, ptr %t2810
  %r2811 = load i64, ptr %t2809
  %r2812 = load i64, ptr %t2810
  %r2813 = call i64 @rt_wsub(i64 %r2811, i64 %r2812, i64 7)
  store i64 %r2813, ptr %t2814
  %r2815 = load i64, ptr %t2814
  store i64 128, ptr %t2816
  %r2817 = load i64, ptr %t2527
  store i64 %r2817, ptr %t2818
  store i64 64, ptr %t2819
  %r2820 = load i64, ptr %t2818
  %r2821 = load i64, ptr %t2819
  %r2822 = call i64 @rt_wremainder(i64 %r2820, i64 %r2821, i64 7)
  store i64 %r2822, ptr %t2823
  %r2824 = load i64, ptr %t2816
  %r2825 = load i64, ptr %t2823
  %r2826 = call i64 @rt_wadd(i64 %r2824, i64 %r2825, i64 7)
  store i64 %r2826, ptr %t2827
  %r2828 = load i64, ptr %t2827
  %r2829 = call i64 @rt_poke8(i64 %r2815,i64 %r2828)
  store i64 %r2829, ptr %t2830
  %r2831 = load i64, ptr %t2558
  store i64 %r2831, ptr %t2832
  %r2833 = load i64, ptr %t2832
  %r2834 = load i64, ptr %t2565
  store i64 %r2834, ptr %t2835
  %r2836 = load i64, ptr %t2602
  store i64 %r2836, ptr %t2837
  %r2838 = load i64, ptr %t2835
  %r2839 = load i64, ptr %t2837
  %r2840 = call i64 @rt_wadd(i64 %r2838, i64 %r2839, i64 7)
  store i64 %r2840, ptr %t2841
  %r2842 = load i64, ptr %t2841
  %r2843 = call i64 @rt_poke(i64 %r2833,i64 %r2842)
  store i64 %r2843, ptr %t2844
  store i64 0, ptr %t2845
  %r2846 = load i64, ptr %t2845
  ret i64 %r2846
}
define i64 @rt_str_len(i64 %a86) {
entry:
  %t2847 = alloca i64
  %t2849 = alloca i64
  %t2852 = alloca i64
  %t2855 = alloca i64
  store i64 %a86, ptr %t2847
  %r2848 = load i64, ptr %t2847
  store i64 %r2848, ptr %t2849
  %r2850 = load i64, ptr %t2849
  %r2851 = call i64 @rt_sv_obj(i64 %r2850)
  store i64 %r2851, ptr %t2852
  %r2853 = load i64, ptr %t2852
  %r2854 = call i64 @rt_peek(i64 %r2853)
  store i64 %r2854, ptr %t2855
  %r2856 = load i64, ptr %t2855
  ret i64 %r2856
}
define i64 @rt_str_cstr(i64 %a87) {
entry:
  %t2857 = alloca i64
  %t2859 = alloca i64
  %t2862 = alloca i64
  %t2864 = alloca i64
  %t2866 = alloca i64
  %t2869 = alloca i64
  %t2872 = alloca i64
  %t2873 = alloca i64
  %t2877 = alloca i64
  %t2880 = alloca i64
  %t2882 = alloca i64
  %t2884 = alloca i64
  %t2887 = alloca i64
  %t2890 = alloca i64
  %t2892 = alloca i64
  %t2895 = alloca i64
  %t2899 = alloca i64
  %t2901 = alloca i64
  %t2904 = alloca i64
  %t2906 = alloca i64
  %t2908 = alloca i64
  %t2911 = alloca i64
  %t2914 = alloca i64
  store i64 %a87, ptr %t2857
  %r2858 = load i64, ptr %t2857
  store i64 %r2858, ptr %t2859
  %r2860 = load i64, ptr %t2859
  %r2861 = call i64 @rt_sv_obj(i64 %r2860)
  store i64 %r2861, ptr %t2862
  %r2863 = load i64, ptr %t2862
  store i64 %r2863, ptr %t2864
  %r2865 = load i64, ptr %t2864
  store i64 %r2865, ptr %t2866
  %r2867 = load i64, ptr %t2866
  %r2868 = load i64, ptr %t2864
  store i64 %r2868, ptr %t2869
  %r2870 = load i64, ptr %t2869
  %r2871 = call i64 @rt_peek(i64 %r2870)
  store i64 %r2871, ptr %t2872
  store i64 1, ptr %t2873
  %r2874 = load i64, ptr %t2872
  %r2875 = load i64, ptr %t2873
  %r2876 = call i64 @rt_wadd(i64 %r2874, i64 %r2875, i64 7)
  store i64 %r2876, ptr %t2877
  %r2878 = load i64, ptr %t2877
  %r2879 = call i64 @rt_s_reserve(i64 %r2867,i64 %r2878)
  store i64 %r2879, ptr %t2880
  %r2881 = load i64, ptr %t2864
  store i64 %r2881, ptr %t2882
  %r2883 = load i64, ptr %t2882
  store i64 2, ptr %t2884
  %r2885 = load i64, ptr %t2884
  %r2886 = call i64 @rt_at(i64 %r2883,i64 %r2885)
  store i64 %r2886, ptr %t2887
  %r2888 = load i64, ptr %t2887
  %r2889 = call i64 @rt_peek(i64 %r2888)
  store i64 %r2889, ptr %t2890
  %r2891 = load i64, ptr %t2864
  store i64 %r2891, ptr %t2892
  %r2893 = load i64, ptr %t2892
  %r2894 = call i64 @rt_peek(i64 %r2893)
  store i64 %r2894, ptr %t2895
  %r2896 = load i64, ptr %t2890
  %r2897 = load i64, ptr %t2895
  %r2898 = call i64 @rt_wadd(i64 %r2896, i64 %r2897, i64 7)
  store i64 %r2898, ptr %t2899
  %r2900 = load i64, ptr %t2899
  store i64 0, ptr %t2901
  %r2902 = load i64, ptr %t2901
  %r2903 = call i64 @rt_poke8(i64 %r2900,i64 %r2902)
  store i64 %r2903, ptr %t2904
  %r2905 = load i64, ptr %t2864
  store i64 %r2905, ptr %t2906
  %r2907 = load i64, ptr %t2906
  store i64 2, ptr %t2908
  %r2909 = load i64, ptr %t2908
  %r2910 = call i64 @rt_at(i64 %r2907,i64 %r2909)
  store i64 %r2910, ptr %t2911
  %r2912 = load i64, ptr %t2911
  %r2913 = call i64 @rt_peek(i64 %r2912)
  store i64 %r2913, ptr %t2914
  %r2915 = load i64, ptr %t2914
  ret i64 %r2915
}
define i64 @rt_s_append(i64 %a88,i64 %a89,i64 %a90) {
entry:
  %t2916 = alloca i64
  %t2917 = alloca i64
  %t2918 = alloca i64
  %t2920 = alloca i64
  %t2923 = alloca i64
  %t2925 = alloca i64
  %t2927 = alloca i64
  %t2930 = alloca i64
  %t2932 = alloca i64
  %t2934 = alloca i64
  %t2935 = alloca i64
  %t2940 = alloca i64
  %t2948 = alloca i64
  %t2951 = alloca i64
  %t2953 = alloca i64
  %t2957 = alloca i64
  %t2960 = alloca i64
  %t2962 = alloca i64
  %t2964 = alloca i64
  %t2967 = alloca i64
  %t2970 = alloca i64
  %t2972 = alloca i64
  %t2976 = alloca i64
  %t2979 = alloca i64
  %t2982 = alloca i64
  %t2988 = alloca i64
  %t2943 = alloca i64
  %t2990 = alloca i64
  %t2993 = alloca i64
  %t2995 = alloca i64
  %t2999 = alloca i64
  %t3002 = alloca i64
  store i64 %a88, ptr %t2916
  store i64 %a89, ptr %t2917
  store i64 %a90, ptr %t2918
  %r2919 = load i64, ptr %t2916
  store i64 %r2919, ptr %t2920
  %r2921 = load i64, ptr %t2920
  %r2922 = call i64 @rt_sv_obj(i64 %r2921)
  store i64 %r2922, ptr %t2923
  %r2924 = load i64, ptr %t2923
  store i64 %r2924, ptr %t2925
  %r2926 = load i64, ptr %t2925
  store i64 %r2926, ptr %t2927
  %r2928 = load i64, ptr %t2927
  %r2929 = call i64 @rt_peek(i64 %r2928)
  store i64 %r2929, ptr %t2930
  %r2931 = load i64, ptr %t2930
  store i64 %r2931, ptr %t2932
  %r2933 = load i64, ptr %t2918
  store i64 %r2933, ptr %t2934
  store i64 0, ptr %t2935
  %r2936 = load i64, ptr %t2934
  %r2937 = load i64, ptr %t2935
  %r2938 = icmp sgt i64 %r2936, %r2937
  %r2939 = zext i1 %r2938 to i64
  store i64 %r2939, ptr %t2940
  %r2941 = load i64, ptr %t2940
  %r2942 = icmp ne i64 %r2941, 0
  store i64 zeroinitializer, ptr %t2943
  br i1 %r2942, label %L2944, label %L2946
L2944:
  %r2947 = load i64, ptr %t2925
  store i64 %r2947, ptr %t2948
  %r2949 = load i64, ptr %t2948
  %r2950 = load i64, ptr %t2932
  store i64 %r2950, ptr %t2951
  %r2952 = load i64, ptr %t2918
  store i64 %r2952, ptr %t2953
  %r2954 = load i64, ptr %t2951
  %r2955 = load i64, ptr %t2953
  %r2956 = call i64 @rt_wadd(i64 %r2954, i64 %r2955, i64 7)
  store i64 %r2956, ptr %t2957
  %r2958 = load i64, ptr %t2957
  %r2959 = call i64 @rt_s_reserve(i64 %r2949,i64 %r2958)
  store i64 %r2959, ptr %t2960
  %r2961 = load i64, ptr %t2925
  store i64 %r2961, ptr %t2962
  %r2963 = load i64, ptr %t2962
  store i64 2, ptr %t2964
  %r2965 = load i64, ptr %t2964
  %r2966 = call i64 @rt_at(i64 %r2963,i64 %r2965)
  store i64 %r2966, ptr %t2967
  %r2968 = load i64, ptr %t2967
  %r2969 = call i64 @rt_peek(i64 %r2968)
  store i64 %r2969, ptr %t2970
  %r2971 = load i64, ptr %t2932
  store i64 %r2971, ptr %t2972
  %r2973 = load i64, ptr %t2970
  %r2974 = load i64, ptr %t2972
  %r2975 = call i64 @rt_wadd(i64 %r2973, i64 %r2974, i64 7)
  store i64 %r2975, ptr %t2976
  %r2977 = load i64, ptr %t2976
  %r2978 = load i64, ptr %t2917
  store i64 %r2978, ptr %t2979
  %r2980 = load i64, ptr %t2979
  %r2981 = load i64, ptr %t2918
  store i64 %r2981, ptr %t2982
  %r2983 = load i64, ptr %t2982
  %r2984 = load i64, ptr %t2976
  %r2985 = load i64, ptr %t2979
  %r2986 = load i64, ptr %t2982
  %r2987 = call i64 @memcpy(i64 %r2984, i64 %r2985, i64 %r2986)
  store i64 %r2987, ptr %t2988
  store i64 0, ptr %t2943
  br label %L2946
L2946:
  %r2989 = load i64, ptr %t2925
  store i64 %r2989, ptr %t2990
  %r2991 = load i64, ptr %t2990
  %r2992 = load i64, ptr %t2932
  store i64 %r2992, ptr %t2993
  %r2994 = load i64, ptr %t2918
  store i64 %r2994, ptr %t2995
  %r2996 = load i64, ptr %t2993
  %r2997 = load i64, ptr %t2995
  %r2998 = call i64 @rt_wadd(i64 %r2996, i64 %r2997, i64 7)
  store i64 %r2998, ptr %t2999
  %r3000 = load i64, ptr %t2999
  %r3001 = call i64 @rt_poke(i64 %r2991,i64 %r3000)
  store i64 %r3001, ptr %t3002
  ret i64 0
}
define i64 @rt_str_push_handle(i64 %a91,i64 %a92) {
entry:
  %t3003 = alloca i64
  %t3004 = alloca i64
  %t3006 = alloca i64
  %t3009 = alloca i64
  %t3012 = alloca i64
  %t3014 = alloca i64
  %t3016 = alloca i64
  %t3019 = alloca i64
  %t3021 = alloca i64
  %t3023 = alloca i64
  %t3026 = alloca i64
  %t3028 = alloca i64
  %t3030 = alloca i64
  %t3031 = alloca i64
  %t3036 = alloca i64
  %t3044 = alloca i64
  %t3047 = alloca i64
  %t3049 = alloca i64
  %t3053 = alloca i64
  %t3056 = alloca i64
  %t3058 = alloca i64
  %t3060 = alloca i64
  %t3063 = alloca i64
  %t3066 = alloca i64
  %t3068 = alloca i64
  %t3072 = alloca i64
  %t3075 = alloca i64
  %t3078 = alloca i64
  %t3080 = alloca i64
  %t3083 = alloca i64
  %t3086 = alloca i64
  %t3089 = alloca i64
  %t3095 = alloca i64
  %t3039 = alloca i64
  %t3097 = alloca i64
  %t3100 = alloca i64
  %t3102 = alloca i64
  %t3106 = alloca i64
  %t3109 = alloca i64
  %t3110 = alloca i64
  store i64 %a91, ptr %t3003
  store i64 %a92, ptr %t3004
  %r3005 = load i64, ptr %t3004
  store i64 %r3005, ptr %t3006
  %r3007 = load i64, ptr %t3006
  %r3008 = call i64 @rt_sv_obj(i64 %r3007)
  store i64 %r3008, ptr %t3009
  %r3010 = load i64, ptr %t3009
  %r3011 = call i64 @rt_peek(i64 %r3010)
  store i64 %r3011, ptr %t3012
  %r3013 = load i64, ptr %t3012
  store i64 %r3013, ptr %t3014
  %r3015 = load i64, ptr %t3003
  store i64 %r3015, ptr %t3016
  %r3017 = load i64, ptr %t3016
  %r3018 = call i64 @rt_sv_obj(i64 %r3017)
  store i64 %r3018, ptr %t3019
  %r3020 = load i64, ptr %t3019
  store i64 %r3020, ptr %t3021
  %r3022 = load i64, ptr %t3021
  store i64 %r3022, ptr %t3023
  %r3024 = load i64, ptr %t3023
  %r3025 = call i64 @rt_peek(i64 %r3024)
  store i64 %r3025, ptr %t3026
  %r3027 = load i64, ptr %t3026
  store i64 %r3027, ptr %t3028
  %r3029 = load i64, ptr %t3014
  store i64 %r3029, ptr %t3030
  store i64 0, ptr %t3031
  %r3032 = load i64, ptr %t3030
  %r3033 = load i64, ptr %t3031
  %r3034 = icmp sgt i64 %r3032, %r3033
  %r3035 = zext i1 %r3034 to i64
  store i64 %r3035, ptr %t3036
  %r3037 = load i64, ptr %t3036
  %r3038 = icmp ne i64 %r3037, 0
  store i64 zeroinitializer, ptr %t3039
  br i1 %r3038, label %L3040, label %L3042
L3040:
  %r3043 = load i64, ptr %t3021
  store i64 %r3043, ptr %t3044
  %r3045 = load i64, ptr %t3044
  %r3046 = load i64, ptr %t3028
  store i64 %r3046, ptr %t3047
  %r3048 = load i64, ptr %t3014
  store i64 %r3048, ptr %t3049
  %r3050 = load i64, ptr %t3047
  %r3051 = load i64, ptr %t3049
  %r3052 = call i64 @rt_wadd(i64 %r3050, i64 %r3051, i64 7)
  store i64 %r3052, ptr %t3053
  %r3054 = load i64, ptr %t3053
  %r3055 = call i64 @rt_s_reserve(i64 %r3045,i64 %r3054)
  store i64 %r3055, ptr %t3056
  %r3057 = load i64, ptr %t3021
  store i64 %r3057, ptr %t3058
  %r3059 = load i64, ptr %t3058
  store i64 2, ptr %t3060
  %r3061 = load i64, ptr %t3060
  %r3062 = call i64 @rt_at(i64 %r3059,i64 %r3061)
  store i64 %r3062, ptr %t3063
  %r3064 = load i64, ptr %t3063
  %r3065 = call i64 @rt_peek(i64 %r3064)
  store i64 %r3065, ptr %t3066
  %r3067 = load i64, ptr %t3028
  store i64 %r3067, ptr %t3068
  %r3069 = load i64, ptr %t3066
  %r3070 = load i64, ptr %t3068
  %r3071 = call i64 @rt_wadd(i64 %r3069, i64 %r3070, i64 7)
  store i64 %r3071, ptr %t3072
  %r3073 = load i64, ptr %t3072
  %r3074 = load i64, ptr %t3004
  store i64 %r3074, ptr %t3075
  %r3076 = load i64, ptr %t3075
  %r3077 = call i64 @rt_sv_obj(i64 %r3076)
  store i64 %r3077, ptr %t3078
  %r3079 = load i64, ptr %t3078
  store i64 2, ptr %t3080
  %r3081 = load i64, ptr %t3080
  %r3082 = call i64 @rt_at(i64 %r3079,i64 %r3081)
  store i64 %r3082, ptr %t3083
  %r3084 = load i64, ptr %t3083
  %r3085 = call i64 @rt_peek(i64 %r3084)
  store i64 %r3085, ptr %t3086
  %r3087 = load i64, ptr %t3086
  %r3088 = load i64, ptr %t3014
  store i64 %r3088, ptr %t3089
  %r3090 = load i64, ptr %t3089
  %r3091 = load i64, ptr %t3072
  %r3092 = load i64, ptr %t3086
  %r3093 = load i64, ptr %t3089
  %r3094 = call i64 @memcpy(i64 %r3091, i64 %r3092, i64 %r3093)
  store i64 %r3094, ptr %t3095
  store i64 0, ptr %t3039
  br label %L3042
L3042:
  %r3096 = load i64, ptr %t3021
  store i64 %r3096, ptr %t3097
  %r3098 = load i64, ptr %t3097
  %r3099 = load i64, ptr %t3028
  store i64 %r3099, ptr %t3100
  %r3101 = load i64, ptr %t3014
  store i64 %r3101, ptr %t3102
  %r3103 = load i64, ptr %t3100
  %r3104 = load i64, ptr %t3102
  %r3105 = call i64 @rt_wadd(i64 %r3103, i64 %r3104, i64 7)
  store i64 %r3105, ptr %t3106
  %r3107 = load i64, ptr %t3106
  %r3108 = call i64 @rt_poke(i64 %r3098,i64 %r3107)
  store i64 %r3108, ptr %t3109
  store i64 0, ptr %t3110
  %r3111 = load i64, ptr %t3110
  ret i64 %r3111
}
define i64 @rt_str_push_cstr(i64 %a93,i64 %a94) {
entry:
  %t3112 = alloca i64
  %t3113 = alloca i64
  %t3114 = alloca i64
  %t3116 = alloca i64
  %t3121 = alloca i64
  %t3123 = alloca i64
  %t3127 = alloca i64
  %t3130 = alloca i64
  %t3131 = alloca i64
  %t3136 = alloca i64
  %t3139 = alloca i64
  %t3143 = alloca i64
  %t3146 = alloca i64
  %t3149 = alloca i64
  %t3152 = alloca i64
  %t3155 = alloca i64
  %t3156 = alloca i64
  store i64 %a93, ptr %t3112
  store i64 %a94, ptr %t3113
  store i64 0, ptr %t3114
  %r3115 = load i64, ptr %t3114
  store i64 %r3115, ptr %t3116
  br label %L3117
L3117:
  %r3120 = load i64, ptr %t3113
  store i64 %r3120, ptr %t3121
  %r3122 = load i64, ptr %t3116
  store i64 %r3122, ptr %t3123
  %r3124 = load i64, ptr %t3121
  %r3125 = load i64, ptr %t3123
  %r3126 = call i64 @rt_wadd(i64 %r3124, i64 %r3125, i64 7)
  store i64 %r3126, ptr %t3127
  %r3128 = load i64, ptr %t3127
  %r3129 = call i64 @rt_peek8(i64 %r3128)
  store i64 %r3129, ptr %t3130
  store i64 0, ptr %t3131
  %r3132 = load i64, ptr %t3130
  %r3133 = load i64, ptr %t3131
  %r3134 = icmp ne i64 %r3132, %r3133
  %r3135 = zext i1 %r3134 to i64
  store i64 %r3135, ptr %t3136
  %r3137 = load i64, ptr %t3136
  %r3138 = icmp ne i64 %r3137, 0
  br i1 %r3138, label %L3118, label %L3119
L3118:
  store i64 1, ptr %t3139
  %r3140 = load i64, ptr %t3116
  %r3141 = load i64, ptr %t3139
  %r3142 = call i64 @rt_wadd(i64 %r3140, i64 %r3141, i64 7)
  store i64 %r3142, ptr %t3143
  %r3144 = load i64, ptr %t3143
  store i64 %r3144, ptr %t3116
  br label %L3117
L3119:
  %r3145 = load i64, ptr %t3112
  store i64 %r3145, ptr %t3146
  %r3147 = load i64, ptr %t3146
  %r3148 = load i64, ptr %t3113
  store i64 %r3148, ptr %t3149
  %r3150 = load i64, ptr %t3149
  %r3151 = load i64, ptr %t3116
  store i64 %r3151, ptr %t3152
  %r3153 = load i64, ptr %t3152
  %r3154 = call i64 @rt_s_append(i64 %r3147,i64 %r3150,i64 %r3153)
  store i64 %r3154, ptr %t3155
  store i64 0, ptr %t3156
  %r3157 = load i64, ptr %t3156
  ret i64 %r3157
}
define i64 @rt_decimal_digits(i64 %a95) {
entry:
  %t3158 = alloca i64
  %t3160 = alloca i64
  %t3161 = alloca i64
  %t3166 = alloca i64
  %t3174 = alloca i64
  %t3175 = alloca i64
  %t3180 = alloca i64
  %t3188 = alloca i64
  %t3189 = alloca i64
  %t3194 = alloca i64
  %t3201 = alloca i64
  %t3197 = alloca i64
  %t3205 = alloca i64
  %t3206 = alloca i64
  %t3211 = alloca i64
  %t3218 = alloca i64
  %t3214 = alloca i64
  %t3222 = alloca i64
  %t3223 = alloca i64
  %t3228 = alloca i64
  %t3235 = alloca i64
  %t3231 = alloca i64
  %t3239 = alloca i64
  %t3240 = alloca i64
  %t3245 = alloca i64
  %t3252 = alloca i64
  %t3248 = alloca i64
  %t3255 = alloca i64
  %t3183 = alloca i64
  %t3259 = alloca i64
  %t3260 = alloca i64
  %t3265 = alloca i64
  %t3272 = alloca i64
  %t3268 = alloca i64
  %t3276 = alloca i64
  %t3277 = alloca i64
  %t3282 = alloca i64
  %t3289 = alloca i64
  %t3285 = alloca i64
  %t3293 = alloca i64
  %t3294 = alloca i64
  %t3299 = alloca i64
  %t3306 = alloca i64
  %t3302 = alloca i64
  %t3310 = alloca i64
  %t3311 = alloca i64
  %t3316 = alloca i64
  %t3323 = alloca i64
  %t3319 = alloca i64
  %t3326 = alloca i64
  %t3169 = alloca i64
  %t3330 = alloca i64
  %t3331 = alloca i64
  %t3336 = alloca i64
  %t3344 = alloca i64
  %t3345 = alloca i64
  %t3350 = alloca i64
  %t3357 = alloca i64
  %t3353 = alloca i64
  %t3361 = alloca i64
  %t3362 = alloca i64
  %t3367 = alloca i64
  %t3374 = alloca i64
  %t3370 = alloca i64
  %t3378 = alloca i64
  %t3379 = alloca i64
  %t3384 = alloca i64
  %t3391 = alloca i64
  %t3387 = alloca i64
  %t3395 = alloca i64
  %t3396 = alloca i64
  %t3401 = alloca i64
  %t3408 = alloca i64
  %t3404 = alloca i64
  %t3411 = alloca i64
  %t3339 = alloca i64
  %t3415 = alloca i64
  %t3416 = alloca i64
  %t3421 = alloca i64
  %t3428 = alloca i64
  %t3424 = alloca i64
  %t3432 = alloca i64
  %t3433 = alloca i64
  %t3438 = alloca i64
  %t3445 = alloca i64
  %t3441 = alloca i64
  %t3449 = alloca i64
  %t3450 = alloca i64
  %t3455 = alloca i64
  %t3462 = alloca i64
  %t3458 = alloca i64
  %t3465 = alloca i64
  store i64 %a95, ptr %t3158
  %r3159 = load i64, ptr %t3158
  store i64 %r3159, ptr %t3160
  store i64 -10000000000, ptr %t3161
  %r3162 = load i64, ptr %t3160
  %r3163 = load i64, ptr %t3161
  %r3164 = icmp sgt i64 %r3162, %r3163
  %r3165 = zext i1 %r3164 to i64
  store i64 %r3165, ptr %t3166
  %r3167 = load i64, ptr %t3166
  %r3168 = icmp ne i64 %r3167, 0
  store i64 zeroinitializer, ptr %t3169
  br i1 %r3168, label %L3170, label %L3172
L3170:
  %r3173 = load i64, ptr %t3158
  store i64 %r3173, ptr %t3174
  store i64 -100000, ptr %t3175
  %r3176 = load i64, ptr %t3174
  %r3177 = load i64, ptr %t3175
  %r3178 = icmp sgt i64 %r3176, %r3177
  %r3179 = zext i1 %r3178 to i64
  store i64 %r3179, ptr %t3180
  %r3181 = load i64, ptr %t3180
  %r3182 = icmp ne i64 %r3181, 0
  store i64 zeroinitializer, ptr %t3183
  br i1 %r3182, label %L3184, label %L3186
L3184:
  %r3187 = load i64, ptr %t3158
  store i64 %r3187, ptr %t3188
  store i64 -10, ptr %t3189
  %r3190 = load i64, ptr %t3188
  %r3191 = load i64, ptr %t3189
  %r3192 = icmp sgt i64 %r3190, %r3191
  %r3193 = zext i1 %r3192 to i64
  store i64 %r3193, ptr %t3194
  %r3195 = load i64, ptr %t3194
  %r3196 = icmp ne i64 %r3195, 0
  store i64 zeroinitializer, ptr %t3197
  br i1 %r3196, label %L3198, label %L3200
L3198:
  store i64 1, ptr %t3201
  %r3202 = load i64, ptr %t3201
  ret i64 %r3202
L3203:
  store i64 0, ptr %t3197
  br label %L3200
L3200:
  %r3204 = load i64, ptr %t3158
  store i64 %r3204, ptr %t3205
  store i64 -100, ptr %t3206
  %r3207 = load i64, ptr %t3205
  %r3208 = load i64, ptr %t3206
  %r3209 = icmp sgt i64 %r3207, %r3208
  %r3210 = zext i1 %r3209 to i64
  store i64 %r3210, ptr %t3211
  %r3212 = load i64, ptr %t3211
  %r3213 = icmp ne i64 %r3212, 0
  store i64 zeroinitializer, ptr %t3214
  br i1 %r3213, label %L3215, label %L3217
L3215:
  store i64 2, ptr %t3218
  %r3219 = load i64, ptr %t3218
  ret i64 %r3219
L3220:
  store i64 0, ptr %t3214
  br label %L3217
L3217:
  %r3221 = load i64, ptr %t3158
  store i64 %r3221, ptr %t3222
  store i64 -1000, ptr %t3223
  %r3224 = load i64, ptr %t3222
  %r3225 = load i64, ptr %t3223
  %r3226 = icmp sgt i64 %r3224, %r3225
  %r3227 = zext i1 %r3226 to i64
  store i64 %r3227, ptr %t3228
  %r3229 = load i64, ptr %t3228
  %r3230 = icmp ne i64 %r3229, 0
  store i64 zeroinitializer, ptr %t3231
  br i1 %r3230, label %L3232, label %L3234
L3232:
  store i64 3, ptr %t3235
  %r3236 = load i64, ptr %t3235
  ret i64 %r3236
L3237:
  store i64 0, ptr %t3231
  br label %L3234
L3234:
  %r3238 = load i64, ptr %t3158
  store i64 %r3238, ptr %t3239
  store i64 -10000, ptr %t3240
  %r3241 = load i64, ptr %t3239
  %r3242 = load i64, ptr %t3240
  %r3243 = icmp sgt i64 %r3241, %r3242
  %r3244 = zext i1 %r3243 to i64
  store i64 %r3244, ptr %t3245
  %r3246 = load i64, ptr %t3245
  %r3247 = icmp ne i64 %r3246, 0
  store i64 zeroinitializer, ptr %t3248
  br i1 %r3247, label %L3249, label %L3251
L3249:
  store i64 4, ptr %t3252
  %r3253 = load i64, ptr %t3252
  ret i64 %r3253
L3254:
  store i64 0, ptr %t3248
  br label %L3251
L3251:
  store i64 5, ptr %t3255
  %r3256 = load i64, ptr %t3255
  ret i64 %r3256
L3257:
  store i64 0, ptr %t3183
  br label %L3186
L3186:
  %r3258 = load i64, ptr %t3158
  store i64 %r3258, ptr %t3259
  store i64 -1000000, ptr %t3260
  %r3261 = load i64, ptr %t3259
  %r3262 = load i64, ptr %t3260
  %r3263 = icmp sgt i64 %r3261, %r3262
  %r3264 = zext i1 %r3263 to i64
  store i64 %r3264, ptr %t3265
  %r3266 = load i64, ptr %t3265
  %r3267 = icmp ne i64 %r3266, 0
  store i64 zeroinitializer, ptr %t3268
  br i1 %r3267, label %L3269, label %L3271
L3269:
  store i64 6, ptr %t3272
  %r3273 = load i64, ptr %t3272
  ret i64 %r3273
L3274:
  store i64 0, ptr %t3268
  br label %L3271
L3271:
  %r3275 = load i64, ptr %t3158
  store i64 %r3275, ptr %t3276
  store i64 -10000000, ptr %t3277
  %r3278 = load i64, ptr %t3276
  %r3279 = load i64, ptr %t3277
  %r3280 = icmp sgt i64 %r3278, %r3279
  %r3281 = zext i1 %r3280 to i64
  store i64 %r3281, ptr %t3282
  %r3283 = load i64, ptr %t3282
  %r3284 = icmp ne i64 %r3283, 0
  store i64 zeroinitializer, ptr %t3285
  br i1 %r3284, label %L3286, label %L3288
L3286:
  store i64 7, ptr %t3289
  %r3290 = load i64, ptr %t3289
  ret i64 %r3290
L3291:
  store i64 0, ptr %t3285
  br label %L3288
L3288:
  %r3292 = load i64, ptr %t3158
  store i64 %r3292, ptr %t3293
  store i64 -100000000, ptr %t3294
  %r3295 = load i64, ptr %t3293
  %r3296 = load i64, ptr %t3294
  %r3297 = icmp sgt i64 %r3295, %r3296
  %r3298 = zext i1 %r3297 to i64
  store i64 %r3298, ptr %t3299
  %r3300 = load i64, ptr %t3299
  %r3301 = icmp ne i64 %r3300, 0
  store i64 zeroinitializer, ptr %t3302
  br i1 %r3301, label %L3303, label %L3305
L3303:
  store i64 8, ptr %t3306
  %r3307 = load i64, ptr %t3306
  ret i64 %r3307
L3308:
  store i64 0, ptr %t3302
  br label %L3305
L3305:
  %r3309 = load i64, ptr %t3158
  store i64 %r3309, ptr %t3310
  store i64 -1000000000, ptr %t3311
  %r3312 = load i64, ptr %t3310
  %r3313 = load i64, ptr %t3311
  %r3314 = icmp sgt i64 %r3312, %r3313
  %r3315 = zext i1 %r3314 to i64
  store i64 %r3315, ptr %t3316
  %r3317 = load i64, ptr %t3316
  %r3318 = icmp ne i64 %r3317, 0
  store i64 zeroinitializer, ptr %t3319
  br i1 %r3318, label %L3320, label %L3322
L3320:
  store i64 9, ptr %t3323
  %r3324 = load i64, ptr %t3323
  ret i64 %r3324
L3325:
  store i64 0, ptr %t3319
  br label %L3322
L3322:
  store i64 10, ptr %t3326
  %r3327 = load i64, ptr %t3326
  ret i64 %r3327
L3328:
  store i64 0, ptr %t3169
  br label %L3172
L3172:
  %r3329 = load i64, ptr %t3158
  store i64 %r3329, ptr %t3330
  store i64 -1000000000000000, ptr %t3331
  %r3332 = load i64, ptr %t3330
  %r3333 = load i64, ptr %t3331
  %r3334 = icmp sgt i64 %r3332, %r3333
  %r3335 = zext i1 %r3334 to i64
  store i64 %r3335, ptr %t3336
  %r3337 = load i64, ptr %t3336
  %r3338 = icmp ne i64 %r3337, 0
  store i64 zeroinitializer, ptr %t3339
  br i1 %r3338, label %L3340, label %L3342
L3340:
  %r3343 = load i64, ptr %t3158
  store i64 %r3343, ptr %t3344
  store i64 -100000000000, ptr %t3345
  %r3346 = load i64, ptr %t3344
  %r3347 = load i64, ptr %t3345
  %r3348 = icmp sgt i64 %r3346, %r3347
  %r3349 = zext i1 %r3348 to i64
  store i64 %r3349, ptr %t3350
  %r3351 = load i64, ptr %t3350
  %r3352 = icmp ne i64 %r3351, 0
  store i64 zeroinitializer, ptr %t3353
  br i1 %r3352, label %L3354, label %L3356
L3354:
  store i64 11, ptr %t3357
  %r3358 = load i64, ptr %t3357
  ret i64 %r3358
L3359:
  store i64 0, ptr %t3353
  br label %L3356
L3356:
  %r3360 = load i64, ptr %t3158
  store i64 %r3360, ptr %t3361
  store i64 -1000000000000, ptr %t3362
  %r3363 = load i64, ptr %t3361
  %r3364 = load i64, ptr %t3362
  %r3365 = icmp sgt i64 %r3363, %r3364
  %r3366 = zext i1 %r3365 to i64
  store i64 %r3366, ptr %t3367
  %r3368 = load i64, ptr %t3367
  %r3369 = icmp ne i64 %r3368, 0
  store i64 zeroinitializer, ptr %t3370
  br i1 %r3369, label %L3371, label %L3373
L3371:
  store i64 12, ptr %t3374
  %r3375 = load i64, ptr %t3374
  ret i64 %r3375
L3376:
  store i64 0, ptr %t3370
  br label %L3373
L3373:
  %r3377 = load i64, ptr %t3158
  store i64 %r3377, ptr %t3378
  store i64 -10000000000000, ptr %t3379
  %r3380 = load i64, ptr %t3378
  %r3381 = load i64, ptr %t3379
  %r3382 = icmp sgt i64 %r3380, %r3381
  %r3383 = zext i1 %r3382 to i64
  store i64 %r3383, ptr %t3384
  %r3385 = load i64, ptr %t3384
  %r3386 = icmp ne i64 %r3385, 0
  store i64 zeroinitializer, ptr %t3387
  br i1 %r3386, label %L3388, label %L3390
L3388:
  store i64 13, ptr %t3391
  %r3392 = load i64, ptr %t3391
  ret i64 %r3392
L3393:
  store i64 0, ptr %t3387
  br label %L3390
L3390:
  %r3394 = load i64, ptr %t3158
  store i64 %r3394, ptr %t3395
  store i64 -100000000000000, ptr %t3396
  %r3397 = load i64, ptr %t3395
  %r3398 = load i64, ptr %t3396
  %r3399 = icmp sgt i64 %r3397, %r3398
  %r3400 = zext i1 %r3399 to i64
  store i64 %r3400, ptr %t3401
  %r3402 = load i64, ptr %t3401
  %r3403 = icmp ne i64 %r3402, 0
  store i64 zeroinitializer, ptr %t3404
  br i1 %r3403, label %L3405, label %L3407
L3405:
  store i64 14, ptr %t3408
  %r3409 = load i64, ptr %t3408
  ret i64 %r3409
L3410:
  store i64 0, ptr %t3404
  br label %L3407
L3407:
  store i64 15, ptr %t3411
  %r3412 = load i64, ptr %t3411
  ret i64 %r3412
L3413:
  store i64 0, ptr %t3339
  br label %L3342
L3342:
  %r3414 = load i64, ptr %t3158
  store i64 %r3414, ptr %t3415
  store i64 -10000000000000000, ptr %t3416
  %r3417 = load i64, ptr %t3415
  %r3418 = load i64, ptr %t3416
  %r3419 = icmp sgt i64 %r3417, %r3418
  %r3420 = zext i1 %r3419 to i64
  store i64 %r3420, ptr %t3421
  %r3422 = load i64, ptr %t3421
  %r3423 = icmp ne i64 %r3422, 0
  store i64 zeroinitializer, ptr %t3424
  br i1 %r3423, label %L3425, label %L3427
L3425:
  store i64 16, ptr %t3428
  %r3429 = load i64, ptr %t3428
  ret i64 %r3429
L3430:
  store i64 0, ptr %t3424
  br label %L3427
L3427:
  %r3431 = load i64, ptr %t3158
  store i64 %r3431, ptr %t3432
  store i64 -100000000000000000, ptr %t3433
  %r3434 = load i64, ptr %t3432
  %r3435 = load i64, ptr %t3433
  %r3436 = icmp sgt i64 %r3434, %r3435
  %r3437 = zext i1 %r3436 to i64
  store i64 %r3437, ptr %t3438
  %r3439 = load i64, ptr %t3438
  %r3440 = icmp ne i64 %r3439, 0
  store i64 zeroinitializer, ptr %t3441
  br i1 %r3440, label %L3442, label %L3444
L3442:
  store i64 17, ptr %t3445
  %r3446 = load i64, ptr %t3445
  ret i64 %r3446
L3447:
  store i64 0, ptr %t3441
  br label %L3444
L3444:
  %r3448 = load i64, ptr %t3158
  store i64 %r3448, ptr %t3449
  store i64 -1000000000000000000, ptr %t3450
  %r3451 = load i64, ptr %t3449
  %r3452 = load i64, ptr %t3450
  %r3453 = icmp sgt i64 %r3451, %r3452
  %r3454 = zext i1 %r3453 to i64
  store i64 %r3454, ptr %t3455
  %r3456 = load i64, ptr %t3455
  %r3457 = icmp ne i64 %r3456, 0
  store i64 zeroinitializer, ptr %t3458
  br i1 %r3457, label %L3459, label %L3461
L3459:
  store i64 18, ptr %t3462
  %r3463 = load i64, ptr %t3462
  ret i64 %r3463
L3464:
  store i64 0, ptr %t3458
  br label %L3461
L3461:
  store i64 19, ptr %t3465
  %r3466 = load i64, ptr %t3465
  ret i64 %r3466
}
define i64 @rt_push_decimal(i64 %a96,i64 %a97,i64 %a98) {
entry:
  %t3467 = alloca i64
  %t3468 = alloca i64
  %t3469 = alloca i64
  %t3471 = alloca i64
  %t3472 = alloca i64
  %t3477 = alloca i64
  %t3479 = alloca i64
  %t3485 = alloca i64
  %t3488 = alloca i64
  %t3491 = alloca i64
  %t3493 = alloca i64
  %t3495 = alloca i64
  %t3496 = alloca i64
  %t3498 = alloca i64
  %t3500 = alloca i64
  %t3502 = alloca i64
  %t3508 = alloca i64
  %t3509 = alloca i64
  %t3514 = alloca i64
  %t3523 = alloca i64
  %t3527 = alloca i64
  %t3530 = alloca i64
  %t3534 = alloca i64
  %t3518 = alloca i64
  %t3537 = alloca i64
  %t3538 = alloca i64
  %t3543 = alloca i64
  %t3550 = alloca i64
  %t3552 = alloca i64
  %t3556 = alloca i64
  %t3546 = alloca i64
  %t3559 = alloca i64
  %t3562 = alloca i64
  %t3564 = alloca i64
  %t3566 = alloca i64
  %t3567 = alloca i64
  %t3572 = alloca i64
  %t3579 = alloca i64
  %t3583 = alloca i64
  %t3575 = alloca i64
  %t3586 = alloca i64
  %t3593 = alloca i64
  %t3597 = alloca i64
  %t3589 = alloca i64
  %t3600 = alloca i64
  %t3603 = alloca i64
  %t3605 = alloca i64
  %t3607 = alloca i64
  %t3610 = alloca i64
  %t3612 = alloca i64
  %t3614 = alloca i64
  %t3616 = alloca i64
  %t3620 = alloca i64
  %t3622 = alloca i64
  %t3624 = alloca i64
  %t3627 = alloca i64
  %t3630 = alloca i64
  %t3632 = alloca i64
  %t3634 = alloca i64
  %t3637 = alloca i64
  %t3640 = alloca i64
  %t3642 = alloca i64
  %t3644 = alloca i64
  %t3646 = alloca i64
  %t3648 = alloca i64
  %t3649 = alloca i64
  %t3654 = alloca i64
  %t3661 = alloca i64
  %t3665 = alloca i64
  %t3668 = alloca i64
  %t3670 = alloca i64
  %t3674 = alloca i64
  %t3676 = alloca i64
  %t3678 = alloca i64
  %t3682 = alloca i64
  %t3685 = alloca i64
  %t3657 = alloca i64
  %t3688 = alloca i64
  %t3692 = alloca i64
  %t3695 = alloca i64
  %t3697 = alloca i64
  %t3701 = alloca i64
  %t3703 = alloca i64
  %t3705 = alloca i64
  %t3706 = alloca i64
  %t3710 = alloca i64
  %t3714 = alloca i64
  %t3717 = alloca i64
  %t3718 = alloca i64
  %t3722 = alloca i64
  %t3725 = alloca i64
  %t3726 = alloca i64
  %t3731 = alloca i64
  %t3734 = alloca i64
  %t3740 = alloca i64
  %t3748 = alloca i64
  %t3750 = alloca i64
  %t3754 = alloca i64
  %t3756 = alloca i64
  %t3759 = alloca i64
  %t3743 = alloca i64
  %t3761 = alloca i64
  %t3764 = alloca i64
  %t3767 = alloca i64
  store i64 %a96, ptr %t3467
  store i64 %a97, ptr %t3468
  store i64 %a98, ptr %t3469
  %r3470 = load i64, ptr %t3468
  store i64 %r3470, ptr %t3471
  store i64 0, ptr %t3472
  %r3473 = load i64, ptr %t3471
  %r3474 = load i64, ptr %t3472
  %r3475 = icmp slt i64 %r3473, %r3474
  %r3476 = zext i1 %r3475 to i64
  store i64 %r3476, ptr %t3477
  %r3478 = load i64, ptr %t3477
  store i64 %r3478, ptr %t3479
  %r3480 = load i64, ptr %t3479
  %r3481 = icmp ne i64 %r3480, 0
  br i1 %r3481, label %L3482, label %L3483
L3482:
  %r3484 = load i64, ptr %t3469
  store i64 %r3484, ptr %t3485
  %r3486 = load i64, ptr %t3485
  %r3487 = xor i64 %r3486, 1
  store i64 %r3487, ptr %t3488
  %r3489 = load i64, ptr %t3488
  store i64 %r3489, ptr %t3479
  br label %L3483
L3483:
  %r3490 = load i64, ptr %t3479
  store i64 %r3490, ptr %t3491
  %r3492 = load i64, ptr %t3468
  store i64 %r3492, ptr %t3493
  %r3494 = load i64, ptr %t3493
  store i64 %r3494, ptr %t3495
  store i64 -1, ptr %t3496
  %r3497 = load i64, ptr %t3496
  store i64 %r3497, ptr %t3498
  %r3499 = load i64, ptr %t3469
  store i64 %r3499, ptr %t3500
  %r3501 = load i64, ptr %t3500
  store i64 %r3501, ptr %t3502
  %r3503 = load i64, ptr %t3502
  %r3504 = icmp ne i64 %r3503, 0
  br i1 %r3504, label %L3505, label %L3506
L3505:
  %r3507 = load i64, ptr %t3468
  store i64 %r3507, ptr %t3508
  store i64 0, ptr %t3509
  %r3510 = load i64, ptr %t3508
  %r3511 = load i64, ptr %t3509
  %r3512 = icmp slt i64 %r3510, %r3511
  %r3513 = zext i1 %r3512 to i64
  store i64 %r3513, ptr %t3514
  %r3515 = load i64, ptr %t3514
  store i64 %r3515, ptr %t3502
  br label %L3506
L3506:
  %r3516 = load i64, ptr %t3502
  %r3517 = icmp ne i64 %r3516, 0
  store i64 zeroinitializer, ptr %t3518
  br i1 %r3517, label %L3519, label %L3521
L3519:
  %r3522 = load i64, ptr %t3468
  store i64 %r3522, ptr %t3523
  %r3524 = load i64, ptr %t3523
  %r3525 = load i64, ptr %t3523
  %r3526 = call i64 @tr_udiv10(i64 %r3525)
  store i64 %r3526, ptr %t3527
  %r3528 = load i64, ptr %t3527
  store i64 %r3528, ptr %t3495
  %r3529 = load i64, ptr %t3468
  store i64 %r3529, ptr %t3530
  %r3531 = load i64, ptr %t3530
  %r3532 = load i64, ptr %t3530
  %r3533 = call i64 @tr_urem10(i64 %r3532)
  store i64 %r3533, ptr %t3534
  %r3535 = load i64, ptr %t3534
  store i64 %r3535, ptr %t3498
  store i64 0, ptr %t3518
  br label %L3521
L3521:
  %r3536 = load i64, ptr %t3495
  store i64 %r3536, ptr %t3537
  store i64 0, ptr %t3538
  %r3539 = load i64, ptr %t3537
  %r3540 = load i64, ptr %t3538
  %r3541 = icmp sgt i64 %r3539, %r3540
  %r3542 = zext i1 %r3541 to i64
  store i64 %r3542, ptr %t3543
  %r3544 = load i64, ptr %t3543
  %r3545 = icmp ne i64 %r3544, 0
  store i64 zeroinitializer, ptr %t3546
  br i1 %r3545, label %L3547, label %L3549
L3547:
  store i64 0, ptr %t3550
  %r3551 = load i64, ptr %t3495
  store i64 %r3551, ptr %t3552
  %r3553 = load i64, ptr %t3550
  %r3554 = load i64, ptr %t3552
  %r3555 = call i64 @rt_wsub(i64 %r3553, i64 %r3554, i64 7)
  store i64 %r3555, ptr %t3556
  %r3557 = load i64, ptr %t3556
  store i64 %r3557, ptr %t3495
  store i64 0, ptr %t3546
  br label %L3549
L3549:
  %r3558 = load i64, ptr %t3495
  store i64 %r3558, ptr %t3559
  %r3560 = load i64, ptr %t3559
  %r3561 = call i64 @rt_decimal_digits(i64 %r3560)
  store i64 %r3561, ptr %t3562
  %r3563 = load i64, ptr %t3562
  store i64 %r3563, ptr %t3564
  %r3565 = load i64, ptr %t3498
  store i64 %r3565, ptr %t3566
  store i64 0, ptr %t3567
  %r3568 = load i64, ptr %t3566
  %r3569 = load i64, ptr %t3567
  %r3570 = icmp sge i64 %r3568, %r3569
  %r3571 = zext i1 %r3570 to i64
  store i64 %r3571, ptr %t3572
  %r3573 = load i64, ptr %t3572
  %r3574 = icmp ne i64 %r3573, 0
  store i64 zeroinitializer, ptr %t3575
  br i1 %r3574, label %L3576, label %L3578
L3576:
  store i64 1, ptr %t3579
  %r3580 = load i64, ptr %t3564
  %r3581 = load i64, ptr %t3579
  %r3582 = call i64 @rt_wadd(i64 %r3580, i64 %r3581, i64 7)
  store i64 %r3582, ptr %t3583
  %r3584 = load i64, ptr %t3583
  store i64 %r3584, ptr %t3564
  store i64 0, ptr %t3575
  br label %L3578
L3578:
  %r3585 = load i64, ptr %t3491
  store i64 %r3585, ptr %t3586
  %r3587 = load i64, ptr %t3586
  %r3588 = icmp ne i64 %r3587, 0
  store i64 zeroinitializer, ptr %t3589
  br i1 %r3588, label %L3590, label %L3592
L3590:
  store i64 1, ptr %t3593
  %r3594 = load i64, ptr %t3564
  %r3595 = load i64, ptr %t3593
  %r3596 = call i64 @rt_wadd(i64 %r3594, i64 %r3595, i64 7)
  store i64 %r3596, ptr %t3597
  %r3598 = load i64, ptr %t3597
  store i64 %r3598, ptr %t3564
  store i64 0, ptr %t3589
  br label %L3592
L3592:
  %r3599 = load i64, ptr %t3467
  store i64 %r3599, ptr %t3600
  %r3601 = load i64, ptr %t3600
  %r3602 = call i64 @rt_sv_obj(i64 %r3601)
  store i64 %r3602, ptr %t3603
  %r3604 = load i64, ptr %t3603
  store i64 %r3604, ptr %t3605
  %r3606 = load i64, ptr %t3605
  store i64 %r3606, ptr %t3607
  %r3608 = load i64, ptr %t3607
  %r3609 = call i64 @rt_peek(i64 %r3608)
  store i64 %r3609, ptr %t3610
  %r3611 = load i64, ptr %t3610
  store i64 %r3611, ptr %t3612
  %r3613 = load i64, ptr %t3612
  store i64 %r3613, ptr %t3614
  %r3615 = load i64, ptr %t3564
  store i64 %r3615, ptr %t3616
  %r3617 = load i64, ptr %t3614
  %r3618 = load i64, ptr %t3616
  %r3619 = call i64 @rt_wadd(i64 %r3617, i64 %r3618, i64 7)
  store i64 %r3619, ptr %t3620
  %r3621 = load i64, ptr %t3620
  store i64 %r3621, ptr %t3622
  %r3623 = load i64, ptr %t3605
  store i64 %r3623, ptr %t3624
  %r3625 = load i64, ptr %t3624
  %r3626 = load i64, ptr %t3622
  store i64 %r3626, ptr %t3627
  %r3628 = load i64, ptr %t3627
  %r3629 = call i64 @rt_s_reserve(i64 %r3625,i64 %r3628)
  store i64 %r3629, ptr %t3630
  %r3631 = load i64, ptr %t3605
  store i64 %r3631, ptr %t3632
  %r3633 = load i64, ptr %t3632
  store i64 2, ptr %t3634
  %r3635 = load i64, ptr %t3634
  %r3636 = call i64 @rt_at(i64 %r3633,i64 %r3635)
  store i64 %r3636, ptr %t3637
  %r3638 = load i64, ptr %t3637
  %r3639 = call i64 @rt_peek(i64 %r3638)
  store i64 %r3639, ptr %t3640
  %r3641 = load i64, ptr %t3640
  store i64 %r3641, ptr %t3642
  %r3643 = load i64, ptr %t3622
  store i64 %r3643, ptr %t3644
  %r3645 = load i64, ptr %t3644
  store i64 %r3645, ptr %t3646
  %r3647 = load i64, ptr %t3498
  store i64 %r3647, ptr %t3648
  store i64 0, ptr %t3649
  %r3650 = load i64, ptr %t3648
  %r3651 = load i64, ptr %t3649
  %r3652 = icmp sge i64 %r3650, %r3651
  %r3653 = zext i1 %r3652 to i64
  store i64 %r3653, ptr %t3654
  %r3655 = load i64, ptr %t3654
  %r3656 = icmp ne i64 %r3655, 0
  store i64 zeroinitializer, ptr %t3657
  br i1 %r3656, label %L3658, label %L3660
L3658:
  store i64 1, ptr %t3661
  %r3662 = load i64, ptr %t3646
  %r3663 = load i64, ptr %t3661
  %r3664 = call i64 @rt_wsub(i64 %r3662, i64 %r3663, i64 7)
  store i64 %r3664, ptr %t3665
  %r3666 = load i64, ptr %t3665
  store i64 %r3666, ptr %t3646
  %r3667 = load i64, ptr %t3642
  store i64 %r3667, ptr %t3668
  %r3669 = load i64, ptr %t3646
  store i64 %r3669, ptr %t3670
  %r3671 = load i64, ptr %t3668
  %r3672 = load i64, ptr %t3670
  %r3673 = call i64 @rt_wadd(i64 %r3671, i64 %r3672, i64 7)
  store i64 %r3673, ptr %t3674
  %r3675 = load i64, ptr %t3674
  store i64 48, ptr %t3676
  %r3677 = load i64, ptr %t3498
  store i64 %r3677, ptr %t3678
  %r3679 = load i64, ptr %t3676
  %r3680 = load i64, ptr %t3678
  %r3681 = call i64 @rt_wadd(i64 %r3679, i64 %r3680, i64 7)
  store i64 %r3681, ptr %t3682
  %r3683 = load i64, ptr %t3682
  %r3684 = call i64 @rt_poke8(i64 %r3675,i64 %r3683)
  store i64 %r3684, ptr %t3685
  store i64 0, ptr %t3657
  br label %L3660
L3660:
  br label %L3686
L3686:
  store i64 1, ptr %t3688
  %r3689 = load i64, ptr %t3646
  %r3690 = load i64, ptr %t3688
  %r3691 = call i64 @rt_wsub(i64 %r3689, i64 %r3690, i64 7)
  store i64 %r3691, ptr %t3692
  %r3693 = load i64, ptr %t3692
  store i64 %r3693, ptr %t3646
  %r3694 = load i64, ptr %t3642
  store i64 %r3694, ptr %t3695
  %r3696 = load i64, ptr %t3646
  store i64 %r3696, ptr %t3697
  %r3698 = load i64, ptr %t3695
  %r3699 = load i64, ptr %t3697
  %r3700 = call i64 @rt_wadd(i64 %r3698, i64 %r3699, i64 7)
  store i64 %r3700, ptr %t3701
  %r3702 = load i64, ptr %t3701
  store i64 48, ptr %t3703
  %r3704 = load i64, ptr %t3495
  store i64 %r3704, ptr %t3705
  store i64 10, ptr %t3706
  %r3707 = load i64, ptr %t3705
  %r3708 = load i64, ptr %t3706
  %r3709 = call i64 @rt_wremainder(i64 %r3707, i64 %r3708, i64 7)
  store i64 %r3709, ptr %t3710
  %r3711 = load i64, ptr %t3703
  %r3712 = load i64, ptr %t3710
  %r3713 = call i64 @rt_wsub(i64 %r3711, i64 %r3712, i64 7)
  store i64 %r3713, ptr %t3714
  %r3715 = load i64, ptr %t3714
  %r3716 = call i64 @rt_poke8(i64 %r3702,i64 %r3715)
  store i64 %r3716, ptr %t3717
  store i64 10, ptr %t3718
  %r3719 = load i64, ptr %t3495
  %r3720 = load i64, ptr %t3718
  %r3721 = call i64 @rt_wquotient(i64 %r3719, i64 %r3720, i64 7)
  store i64 %r3721, ptr %t3722
  %r3723 = load i64, ptr %t3722
  store i64 %r3723, ptr %t3495
  %r3724 = load i64, ptr %t3495
  store i64 %r3724, ptr %t3725
  store i64 0, ptr %t3726
  %r3727 = load i64, ptr %t3725
  %r3728 = load i64, ptr %t3726
  %r3729 = icmp eq i64 %r3727, %r3728
  %r3730 = zext i1 %r3729 to i64
  store i64 %r3730, ptr %t3731
  %r3732 = load i64, ptr %t3731
  %r3733 = icmp ne i64 %r3732, 0
  store i64 zeroinitializer, ptr %t3734
  br i1 %r3733, label %L3735, label %L3737
L3735:
  br label %L3687
L3738:
  store i64 0, ptr %t3734
  br label %L3737
L3737:
  br label %L3686
L3687:
  %r3739 = load i64, ptr %t3491
  store i64 %r3739, ptr %t3740
  %r3741 = load i64, ptr %t3740
  %r3742 = icmp ne i64 %r3741, 0
  store i64 zeroinitializer, ptr %t3743
  br i1 %r3742, label %L3744, label %L3746
L3744:
  %r3747 = load i64, ptr %t3642
  store i64 %r3747, ptr %t3748
  %r3749 = load i64, ptr %t3612
  store i64 %r3749, ptr %t3750
  %r3751 = load i64, ptr %t3748
  %r3752 = load i64, ptr %t3750
  %r3753 = call i64 @rt_wadd(i64 %r3751, i64 %r3752, i64 7)
  store i64 %r3753, ptr %t3754
  %r3755 = load i64, ptr %t3754
  store i64 45, ptr %t3756
  %r3757 = load i64, ptr %t3756
  %r3758 = call i64 @rt_poke8(i64 %r3755,i64 %r3757)
  store i64 %r3758, ptr %t3759
  store i64 0, ptr %t3743
  br label %L3746
L3746:
  %r3760 = load i64, ptr %t3605
  store i64 %r3760, ptr %t3761
  %r3762 = load i64, ptr %t3761
  %r3763 = load i64, ptr %t3622
  store i64 %r3763, ptr %t3764
  %r3765 = load i64, ptr %t3764
  %r3766 = call i64 @rt_poke(i64 %r3762,i64 %r3765)
  store i64 %r3766, ptr %t3767
  ret i64 0
}
define i64 @rt_push_float(i64 %a99,i64 %a100,i64 %a101) {
entry:
  %t3768 = alloca i64
  %t3769 = alloca i64
  %t3770 = alloca i64
  %t3772 = alloca i64
  %t3774 = alloca i64
  %t3776 = alloca i64
  %t3777 = alloca i64
  %t3782 = alloca i64
  %t3790 = alloca i64
  %t3794 = alloca i64
  %t3785 = alloca i64
  %t3797 = alloca i64
  %t3801 = alloca i64
  %t3803 = alloca i64
  %t3805 = alloca i64
  %t3806 = alloca i64
  %t3811 = alloca i64
  %t3819 = alloca i64
  %t3821 = alloca i64
  %t3824 = alloca i64
  %t3826 = alloca i64
  %t3828 = alloca i64
  %t3831 = alloca i64
  %t3833 = alloca i64
  %t3835 = alloca i64
  %t3838 = alloca i64
  %t3814 = alloca i64
  %t3841 = alloca i64
  %t3842 = alloca i64
  %t3847 = alloca i64
  %t3855 = alloca i64
  %t3857 = alloca i64
  %t3860 = alloca i64
  %t3850 = alloca i64
  %t3862 = alloca i64
  %t3863 = alloca i64
  %t3868 = alloca i64
  %t3876 = alloca i64
  %t3878 = alloca i64
  %t3881 = alloca i64
  %t3883 = alloca i64
  %t3885 = alloca i64
  %t3888 = alloca i64
  %t3890 = alloca i64
  %t3892 = alloca i64
  %t3895 = alloca i64
  %t3871 = alloca i64
  %t3897 = alloca i64
  %t3899 = alloca i64
  %t3902 = alloca i64
  %t3904 = alloca i64
  %t3905 = alloca i64
  %t3907 = alloca i64
  %t3908 = alloca i64
  %t3910 = alloca i64
  %t3915 = alloca i64
  %t3919 = alloca i64
  %t3921 = alloca i64
  %t3924 = alloca i64
  %t3927 = alloca i64
  %t3934 = alloca i64
  %t3936 = alloca i64
  %t3940 = alloca i64
  %t3942 = alloca i64
  %t3944 = alloca i64
  %t3947 = alloca i64
  %t3950 = alloca i64
  %t3956 = alloca i64
  %t3958 = alloca i64
  %t3960 = alloca i64
  %t3961 = alloca i64
  %t3966 = alloca i64
  %t3968 = alloca i64
  %t3974 = alloca i64
  %t3975 = alloca i64
  %t3980 = alloca i64
  %t3988 = alloca i64
  %t3990 = alloca i64
  %t3994 = alloca i64
  %t3984 = alloca i64
  %t3997 = alloca i64
  %t4000 = alloca i64
  %t4003 = alloca i64
  %t4005 = alloca i64
  store i64 %a99, ptr %t3768
  store i64 %a100, ptr %t3769
  store i64 %a101, ptr %t3770
  %r3771 = load i64, ptr %t3769
  store i64 %r3771, ptr %t3772
  %r3773 = load i64, ptr %t3772
  store i64 %r3773, ptr %t3774
  %r3775 = load i64, ptr %t3770
  store i64 %r3775, ptr %t3776
  store i64 0, ptr %t3777
  %r3778 = load i64, ptr %t3776
  %r3779 = load i64, ptr %t3777
  %r3780 = icmp ne i64 %r3778, %r3779
  %r3781 = zext i1 %r3780 to i64
  store i64 %r3781, ptr %t3782
  %r3783 = load i64, ptr %t3782
  %r3784 = icmp ne i64 %r3783, 0
  store i64 zeroinitializer, ptr %t3785
  br i1 %r3784, label %L3786, label %L3788
L3786:
  %r3789 = load i64, ptr %t3769
  store i64 %r3789, ptr %t3790
  %r3791 = load i64, ptr %t3790
  %r3792 = load i64, ptr %t3790
  %r3793 = call i64 @tr_fwiden(i64 %r3792)
  store i64 %r3793, ptr %t3794
  %r3795 = load i64, ptr %t3794
  store i64 %r3795, ptr %t3774
  store i64 0, ptr %t3785
  br label %L3788
L3788:
  %r3796 = load i64, ptr %t3774
  store i64 %r3796, ptr %t3797
  %r3798 = load i64, ptr %t3797
  %r3799 = load i64, ptr %t3797
  %r3800 = call i64 @tr_fclass(i64 %r3799)
  store i64 %r3800, ptr %t3801
  %r3802 = load i64, ptr %t3801
  store i64 %r3802, ptr %t3803
  %r3804 = load i64, ptr %t3803
  store i64 %r3804, ptr %t3805
  store i64 1, ptr %t3806
  %r3807 = load i64, ptr %t3805
  %r3808 = load i64, ptr %t3806
  %r3809 = icmp eq i64 %r3807, %r3808
  %r3810 = zext i1 %r3809 to i64
  store i64 %r3810, ptr %t3811
  %r3812 = load i64, ptr %t3811
  %r3813 = icmp ne i64 %r3812, 0
  store i64 zeroinitializer, ptr %t3814
  br i1 %r3813, label %L3815, label %L3817
L3815:
  %r3818 = load i64, ptr %t3768
  store i64 %r3818, ptr %t3819
  %r3820 = load i64, ptr %t3819
  store i64 78, ptr %t3821
  %r3822 = load i64, ptr %t3821
  %r3823 = call i64 @rt_str_push_byte(i64 %r3820,i64 %r3822)
  store i64 %r3823, ptr %t3824
  %r3825 = load i64, ptr %t3768
  store i64 %r3825, ptr %t3826
  %r3827 = load i64, ptr %t3826
  store i64 97, ptr %t3828
  %r3829 = load i64, ptr %t3828
  %r3830 = call i64 @rt_str_push_byte(i64 %r3827,i64 %r3829)
  store i64 %r3830, ptr %t3831
  %r3832 = load i64, ptr %t3768
  store i64 %r3832, ptr %t3833
  %r3834 = load i64, ptr %t3833
  store i64 78, ptr %t3835
  %r3836 = load i64, ptr %t3835
  %r3837 = call i64 @rt_str_push_byte(i64 %r3834,i64 %r3836)
  store i64 %r3837, ptr %t3838
  ret i64 0
L3839:
  store i64 0, ptr %t3814
  br label %L3817
L3817:
  %r3840 = load i64, ptr %t3803
  store i64 %r3840, ptr %t3841
  store i64 3, ptr %t3842
  %r3843 = load i64, ptr %t3841
  %r3844 = load i64, ptr %t3842
  %r3845 = icmp eq i64 %r3843, %r3844
  %r3846 = zext i1 %r3845 to i64
  store i64 %r3846, ptr %t3847
  %r3848 = load i64, ptr %t3847
  %r3849 = icmp ne i64 %r3848, 0
  store i64 zeroinitializer, ptr %t3850
  br i1 %r3849, label %L3851, label %L3853
L3851:
  %r3854 = load i64, ptr %t3768
  store i64 %r3854, ptr %t3855
  %r3856 = load i64, ptr %t3855
  store i64 45, ptr %t3857
  %r3858 = load i64, ptr %t3857
  %r3859 = call i64 @rt_str_push_byte(i64 %r3856,i64 %r3858)
  store i64 %r3859, ptr %t3860
  store i64 0, ptr %t3850
  br label %L3853
L3853:
  %r3861 = load i64, ptr %t3803
  store i64 %r3861, ptr %t3862
  store i64 2, ptr %t3863
  %r3864 = load i64, ptr %t3862
  %r3865 = load i64, ptr %t3863
  %r3866 = icmp sge i64 %r3864, %r3865
  %r3867 = zext i1 %r3866 to i64
  store i64 %r3867, ptr %t3868
  %r3869 = load i64, ptr %t3868
  %r3870 = icmp ne i64 %r3869, 0
  store i64 zeroinitializer, ptr %t3871
  br i1 %r3870, label %L3872, label %L3874
L3872:
  %r3875 = load i64, ptr %t3768
  store i64 %r3875, ptr %t3876
  %r3877 = load i64, ptr %t3876
  store i64 105, ptr %t3878
  %r3879 = load i64, ptr %t3878
  %r3880 = call i64 @rt_str_push_byte(i64 %r3877,i64 %r3879)
  store i64 %r3880, ptr %t3881
  %r3882 = load i64, ptr %t3768
  store i64 %r3882, ptr %t3883
  %r3884 = load i64, ptr %t3883
  store i64 110, ptr %t3885
  %r3886 = load i64, ptr %t3885
  %r3887 = call i64 @rt_str_push_byte(i64 %r3884,i64 %r3886)
  store i64 %r3887, ptr %t3888
  %r3889 = load i64, ptr %t3768
  store i64 %r3889, ptr %t3890
  %r3891 = load i64, ptr %t3890
  store i64 102, ptr %t3892
  %r3893 = load i64, ptr %t3892
  %r3894 = call i64 @rt_str_push_byte(i64 %r3891,i64 %r3893)
  store i64 %r3894, ptr %t3895
  ret i64 0
L3896:
  store i64 0, ptr %t3871
  br label %L3874
L3874:
  store i64 0, ptr %t3897
  %r3898 = load i64, ptr %t3897
  store i64 48, ptr %t3899
  %r3900 = load i64, ptr %t3899
  %r3901 = call i64 @rt_resize(i64 %r3898,i64 %r3900)
  store i64 %r3901, ptr %t3902
  %r3903 = load i64, ptr %t3902
  store i64 %r3903, ptr %t3904
  store i64 1, ptr %t3905
  %r3906 = load i64, ptr %t3905
  store i64 %r3906, ptr %t3907
  store i64 1, ptr %t3908
  %r3909 = load i64, ptr %t3908
  store i64 %r3909, ptr %t3910
  br label %L3911
L3911:
  %r3914 = load i64, ptr %t3910
  store i64 %r3914, ptr %t3915
  %r3916 = load i64, ptr %t3915
  %r3917 = icmp ne i64 %r3916, 0
  br i1 %r3917, label %L3912, label %L3913
L3912:
  %r3918 = load i64, ptr %t3904
  store i64 %r3918, ptr %t3919
  %r3920 = load i64, ptr %t3919
  store i64 48, ptr %t3921
  %r3922 = load i64, ptr %t3921
  %r3923 = load i64, ptr %t3907
  store i64 %r3923, ptr %t3924
  %r3925 = load i64, ptr %t3924
  %r3926 = load i64, ptr %t3774
  store i64 %r3926, ptr %t3927
  %r3928 = load i64, ptr %t3927
  %r3929 = load i64, ptr %t3919
  %r3930 = load i64, ptr %t3921
  %r3931 = load i64, ptr %t3924
  %r3932 = load i64, ptr %t3927
  %r3933 = call i64 @tr_fmt_g(i64 %r3929, i64 %r3930, i64 %r3931, i64 %r3932)
  store i64 %r3933, ptr %t3934
  %r3935 = load i64, ptr %t3904
  store i64 %r3935, ptr %t3936
  %r3937 = load i64, ptr %t3936
  %r3938 = load i64, ptr %t3936
  %r3939 = call i64 @tr_strtod(i64 %r3938)
  store i64 %r3939, ptr %t3940
  %r3941 = load i64, ptr %t3940
  store i64 %r3941, ptr %t3942
  %r3943 = load i64, ptr %t3942
  store i64 %r3943, ptr %t3944
  %r3945 = load i64, ptr %t3944
  %r3946 = load i64, ptr %t3774
  store i64 %r3946, ptr %t3947
  %r3948 = load i64, ptr %t3947
  %r3949 = load i64, ptr %t3770
  store i64 %r3949, ptr %t3950
  %r3951 = load i64, ptr %t3950
  %r3952 = load i64, ptr %t3944
  %r3953 = load i64, ptr %t3947
  %r3954 = load i64, ptr %t3950
  %r3955 = call i64 @tr_fsame(i64 %r3952, i64 %r3953, i64 %r3954)
  store i64 %r3955, ptr %t3956
  %r3957 = load i64, ptr %t3956
  store i64 %r3957, ptr %t3958
  %r3959 = load i64, ptr %t3958
  store i64 %r3959, ptr %t3960
  store i64 0, ptr %t3961
  %r3962 = load i64, ptr %t3960
  %r3963 = load i64, ptr %t3961
  %r3964 = icmp ne i64 %r3962, %r3963
  %r3965 = zext i1 %r3964 to i64
  store i64 %r3965, ptr %t3966
  %r3967 = load i64, ptr %t3966
  store i64 %r3967, ptr %t3968
  %r3969 = load i64, ptr %t3968
  %r3970 = icmp ne i64 %r3969, 0
  br i1 %r3970, label %L3972, label %L3971
L3971:
  %r3973 = load i64, ptr %t3907
  store i64 %r3973, ptr %t3974
  store i64 17, ptr %t3975
  %r3976 = load i64, ptr %t3974
  %r3977 = load i64, ptr %t3975
  %r3978 = icmp sge i64 %r3976, %r3977
  %r3979 = zext i1 %r3978 to i64
  store i64 %r3979, ptr %t3980
  %r3981 = load i64, ptr %t3980
  store i64 %r3981, ptr %t3968
  br label %L3972
L3972:
  %r3982 = load i64, ptr %t3968
  %r3983 = icmp ne i64 %r3982, 0
  store i64 zeroinitializer, ptr %t3984
  br i1 %r3983, label %L3985, label %L3986
L3985:
  store i64 0, ptr %t3988
  %r3989 = load i64, ptr %t3988
  store i64 %r3989, ptr %t3910
  store i64 0, ptr %t3984
  br label %L3987
L3986:
  store i64 1, ptr %t3990
  %r3991 = load i64, ptr %t3907
  %r3992 = load i64, ptr %t3990
  %r3993 = call i64 @rt_wadd(i64 %r3991, i64 %r3992, i64 7)
  store i64 %r3993, ptr %t3994
  %r3995 = load i64, ptr %t3994
  store i64 %r3995, ptr %t3907
  store i64 0, ptr %t3984
  br label %L3987
L3987:
  br label %L3911
L3913:
  %r3996 = load i64, ptr %t3768
  store i64 %r3996, ptr %t3997
  %r3998 = load i64, ptr %t3997
  %r3999 = load i64, ptr %t3904
  store i64 %r3999, ptr %t4000
  %r4001 = load i64, ptr %t4000
  %r4002 = call i64 @rt_str_push_cstr(i64 %r3998,i64 %r4001)
  store i64 %r4002, ptr %t4003
  %r4004 = load i64, ptr %t3904
  store i64 %r4004, ptr %t4005
  %r4006 = load i64, ptr %t4005
  %r4007 = load i64, ptr %t4005
  call void @free(i64 %r4007)
  ret i64 0
}
define i64 @rt_str_push_value(i64 %a102,i64 %a103,i64 %a104) {
entry:
  %t4008 = alloca i64
  %t4009 = alloca i64
  %t4010 = alloca i64
  %t4012 = alloca i64
  %t4013 = alloca i64
  %t4018 = alloca i64
  %t4026 = alloca i64
  %t4029 = alloca i64
  %t4032 = alloca i64
  %t4021 = alloca i64
  %t4036 = alloca i64
  %t4037 = alloca i64
  %t4042 = alloca i64
  %t4050 = alloca i64
  %t4053 = alloca i64
  %t4056 = alloca i64
  %t4045 = alloca i64
  %t4060 = alloca i64
  %t4061 = alloca i64
  %t4066 = alloca i64
  %t4074 = alloca i64
  %t4075 = alloca i64
  %t4080 = alloca i64
  %t4088 = alloca i64
  %t4090 = alloca i64
  %t4093 = alloca i64
  %t4095 = alloca i64
  %t4097 = alloca i64
  %t4100 = alloca i64
  %t4102 = alloca i64
  %t4104 = alloca i64
  %t4107 = alloca i64
  %t4109 = alloca i64
  %t4111 = alloca i64
  %t4114 = alloca i64
  %t4116 = alloca i64
  %t4118 = alloca i64
  %t4121 = alloca i64
  %t4123 = alloca i64
  %t4125 = alloca i64
  %t4128 = alloca i64
  %t4130 = alloca i64
  %t4132 = alloca i64
  %t4135 = alloca i64
  %t4137 = alloca i64
  %t4139 = alloca i64
  %t4142 = alloca i64
  %t4144 = alloca i64
  %t4146 = alloca i64
  %t4149 = alloca i64
  %t4083 = alloca i64
  %t4150 = alloca i64
  %t4069 = alloca i64
  %t4154 = alloca i64
  %t4155 = alloca i64
  %t4160 = alloca i64
  %t4168 = alloca i64
  %t4171 = alloca i64
  %t4173 = alloca i64
  %t4176 = alloca i64
  %t4177 = alloca i64
  %t4163 = alloca i64
  %t4181 = alloca i64
  %t4182 = alloca i64
  %t4187 = alloca i64
  %t4195 = alloca i64
  %t4198 = alloca i64
  %t4200 = alloca i64
  %t4203 = alloca i64
  %t4204 = alloca i64
  %t4190 = alloca i64
  %t4208 = alloca i64
  %t4209 = alloca i64
  %t4214 = alloca i64
  %t4222 = alloca i64
  %t4225 = alloca i64
  %t4227 = alloca i64
  %t4230 = alloca i64
  %t4231 = alloca i64
  %t4217 = alloca i64
  %t4235 = alloca i64
  %t4238 = alloca i64
  %t4240 = alloca i64
  %t4243 = alloca i64
  %t4244 = alloca i64
  store i64 %a102, ptr %t4008
  store i64 %a103, ptr %t4009
  store i64 %a104, ptr %t4010
  %r4011 = load i64, ptr %t4009
  store i64 %r4011, ptr %t4012
  store i64 3, ptr %t4013
  %r4014 = load i64, ptr %t4012
  %r4015 = load i64, ptr %t4013
  %r4016 = icmp eq i64 %r4014, %r4015
  %r4017 = zext i1 %r4016 to i64
  store i64 %r4017, ptr %t4018
  %r4019 = load i64, ptr %t4018
  %r4020 = icmp ne i64 %r4019, 0
  store i64 zeroinitializer, ptr %t4021
  br i1 %r4020, label %L4022, label %L4024
L4022:
  %r4025 = load i64, ptr %t4008
  store i64 %r4025, ptr %t4026
  %r4027 = load i64, ptr %t4026
  %r4028 = load i64, ptr %t4010
  store i64 %r4028, ptr %t4029
  %r4030 = load i64, ptr %t4029
  %r4031 = call i64 @rt_str_push_handle(i64 %r4027,i64 %r4030)
  store i64 %r4031, ptr %t4032
  %r4033 = load i64, ptr %t4032
  ret i64 %r4033
L4034:
  store i64 0, ptr %t4021
  br label %L4024
L4024:
  %r4035 = load i64, ptr %t4009
  store i64 %r4035, ptr %t4036
  store i64 2, ptr %t4037
  %r4038 = load i64, ptr %t4036
  %r4039 = load i64, ptr %t4037
  %r4040 = icmp eq i64 %r4038, %r4039
  %r4041 = zext i1 %r4040 to i64
  store i64 %r4041, ptr %t4042
  %r4043 = load i64, ptr %t4042
  %r4044 = icmp ne i64 %r4043, 0
  store i64 zeroinitializer, ptr %t4045
  br i1 %r4044, label %L4046, label %L4048
L4046:
  %r4049 = load i64, ptr %t4008
  store i64 %r4049, ptr %t4050
  %r4051 = load i64, ptr %t4050
  %r4052 = load i64, ptr %t4010
  store i64 %r4052, ptr %t4053
  %r4054 = load i64, ptr %t4053
  %r4055 = call i64 @rt_str_push_char(i64 %r4051,i64 %r4054)
  store i64 %r4055, ptr %t4056
  %r4057 = load i64, ptr %t4056
  ret i64 %r4057
L4058:
  store i64 0, ptr %t4045
  br label %L4048
L4048:
  %r4059 = load i64, ptr %t4009
  store i64 %r4059, ptr %t4060
  store i64 1, ptr %t4061
  %r4062 = load i64, ptr %t4060
  %r4063 = load i64, ptr %t4061
  %r4064 = icmp eq i64 %r4062, %r4063
  %r4065 = zext i1 %r4064 to i64
  store i64 %r4065, ptr %t4066
  %r4067 = load i64, ptr %t4066
  %r4068 = icmp ne i64 %r4067, 0
  store i64 zeroinitializer, ptr %t4069
  br i1 %r4068, label %L4070, label %L4072
L4070:
  %r4073 = load i64, ptr %t4010
  store i64 %r4073, ptr %t4074
  store i64 0, ptr %t4075
  %r4076 = load i64, ptr %t4074
  %r4077 = load i64, ptr %t4075
  %r4078 = icmp ne i64 %r4076, %r4077
  %r4079 = zext i1 %r4078 to i64
  store i64 %r4079, ptr %t4080
  %r4081 = load i64, ptr %t4080
  %r4082 = icmp ne i64 %r4081, 0
  store i64 zeroinitializer, ptr %t4083
  br i1 %r4082, label %L4084, label %L4085
L4084:
  %r4087 = load i64, ptr %t4008
  store i64 %r4087, ptr %t4088
  %r4089 = load i64, ptr %t4088
  store i64 116, ptr %t4090
  %r4091 = load i64, ptr %t4090
  %r4092 = call i64 @rt_str_push_byte(i64 %r4089,i64 %r4091)
  store i64 %r4092, ptr %t4093
  %r4094 = load i64, ptr %t4008
  store i64 %r4094, ptr %t4095
  %r4096 = load i64, ptr %t4095
  store i64 114, ptr %t4097
  %r4098 = load i64, ptr %t4097
  %r4099 = call i64 @rt_str_push_byte(i64 %r4096,i64 %r4098)
  store i64 %r4099, ptr %t4100
  %r4101 = load i64, ptr %t4008
  store i64 %r4101, ptr %t4102
  %r4103 = load i64, ptr %t4102
  store i64 117, ptr %t4104
  %r4105 = load i64, ptr %t4104
  %r4106 = call i64 @rt_str_push_byte(i64 %r4103,i64 %r4105)
  store i64 %r4106, ptr %t4107
  %r4108 = load i64, ptr %t4008
  store i64 %r4108, ptr %t4109
  %r4110 = load i64, ptr %t4109
  store i64 101, ptr %t4111
  %r4112 = load i64, ptr %t4111
  %r4113 = call i64 @rt_str_push_byte(i64 %r4110,i64 %r4112)
  store i64 %r4113, ptr %t4114
  store i64 0, ptr %t4083
  br label %L4086
L4085:
  %r4115 = load i64, ptr %t4008
  store i64 %r4115, ptr %t4116
  %r4117 = load i64, ptr %t4116
  store i64 102, ptr %t4118
  %r4119 = load i64, ptr %t4118
  %r4120 = call i64 @rt_str_push_byte(i64 %r4117,i64 %r4119)
  store i64 %r4120, ptr %t4121
  %r4122 = load i64, ptr %t4008
  store i64 %r4122, ptr %t4123
  %r4124 = load i64, ptr %t4123
  store i64 97, ptr %t4125
  %r4126 = load i64, ptr %t4125
  %r4127 = call i64 @rt_str_push_byte(i64 %r4124,i64 %r4126)
  store i64 %r4127, ptr %t4128
  %r4129 = load i64, ptr %t4008
  store i64 %r4129, ptr %t4130
  %r4131 = load i64, ptr %t4130
  store i64 108, ptr %t4132
  %r4133 = load i64, ptr %t4132
  %r4134 = call i64 @rt_str_push_byte(i64 %r4131,i64 %r4133)
  store i64 %r4134, ptr %t4135
  %r4136 = load i64, ptr %t4008
  store i64 %r4136, ptr %t4137
  %r4138 = load i64, ptr %t4137
  store i64 115, ptr %t4139
  %r4140 = load i64, ptr %t4139
  %r4141 = call i64 @rt_str_push_byte(i64 %r4138,i64 %r4140)
  store i64 %r4141, ptr %t4142
  %r4143 = load i64, ptr %t4008
  store i64 %r4143, ptr %t4144
  %r4145 = load i64, ptr %t4144
  store i64 101, ptr %t4146
  %r4147 = load i64, ptr %t4146
  %r4148 = call i64 @rt_str_push_byte(i64 %r4145,i64 %r4147)
  store i64 %r4148, ptr %t4149
  store i64 0, ptr %t4083
  br label %L4086
L4086:
  store i64 0, ptr %t4150
  %r4151 = load i64, ptr %t4150
  ret i64 %r4151
L4152:
  store i64 0, ptr %t4069
  br label %L4072
L4072:
  %r4153 = load i64, ptr %t4009
  store i64 %r4153, ptr %t4154
  store i64 111, ptr %t4155
  %r4156 = load i64, ptr %t4154
  %r4157 = load i64, ptr %t4155
  %r4158 = icmp eq i64 %r4156, %r4157
  %r4159 = zext i1 %r4158 to i64
  store i64 %r4159, ptr %t4160
  %r4161 = load i64, ptr %t4160
  %r4162 = icmp ne i64 %r4161, 0
  store i64 zeroinitializer, ptr %t4163
  br i1 %r4162, label %L4164, label %L4166
L4164:
  %r4167 = load i64, ptr %t4008
  store i64 %r4167, ptr %t4168
  %r4169 = load i64, ptr %t4168
  %r4170 = load i64, ptr %t4010
  store i64 %r4170, ptr %t4171
  %r4172 = load i64, ptr %t4171
  store i64 1, ptr %t4173
  %r4174 = load i64, ptr %t4173
  %r4175 = call i64 @rt_push_decimal(i64 %r4169,i64 %r4172,i64 %r4174)
  store i64 %r4175, ptr %t4176
  store i64 0, ptr %t4177
  %r4178 = load i64, ptr %t4177
  ret i64 %r4178
L4179:
  store i64 0, ptr %t4163
  br label %L4166
L4166:
  %r4180 = load i64, ptr %t4009
  store i64 %r4180, ptr %t4181
  store i64 112, ptr %t4182
  %r4183 = load i64, ptr %t4181
  %r4184 = load i64, ptr %t4182
  %r4185 = icmp eq i64 %r4183, %r4184
  %r4186 = zext i1 %r4185 to i64
  store i64 %r4186, ptr %t4187
  %r4188 = load i64, ptr %t4187
  %r4189 = icmp ne i64 %r4188, 0
  store i64 zeroinitializer, ptr %t4190
  br i1 %r4189, label %L4191, label %L4193
L4191:
  %r4194 = load i64, ptr %t4008
  store i64 %r4194, ptr %t4195
  %r4196 = load i64, ptr %t4195
  %r4197 = load i64, ptr %t4010
  store i64 %r4197, ptr %t4198
  %r4199 = load i64, ptr %t4198
  store i64 1, ptr %t4200
  %r4201 = load i64, ptr %t4200
  %r4202 = call i64 @rt_push_float(i64 %r4196,i64 %r4199,i64 %r4201)
  store i64 %r4202, ptr %t4203
  store i64 0, ptr %t4204
  %r4205 = load i64, ptr %t4204
  ret i64 %r4205
L4206:
  store i64 0, ptr %t4190
  br label %L4193
L4193:
  %r4207 = load i64, ptr %t4009
  store i64 %r4207, ptr %t4208
  store i64 113, ptr %t4209
  %r4210 = load i64, ptr %t4208
  %r4211 = load i64, ptr %t4209
  %r4212 = icmp eq i64 %r4210, %r4211
  %r4213 = zext i1 %r4212 to i64
  store i64 %r4213, ptr %t4214
  %r4215 = load i64, ptr %t4214
  %r4216 = icmp ne i64 %r4215, 0
  store i64 zeroinitializer, ptr %t4217
  br i1 %r4216, label %L4218, label %L4220
L4218:
  %r4221 = load i64, ptr %t4008
  store i64 %r4221, ptr %t4222
  %r4223 = load i64, ptr %t4222
  %r4224 = load i64, ptr %t4010
  store i64 %r4224, ptr %t4225
  %r4226 = load i64, ptr %t4225
  store i64 0, ptr %t4227
  %r4228 = load i64, ptr %t4227
  %r4229 = call i64 @rt_push_float(i64 %r4223,i64 %r4226,i64 %r4228)
  store i64 %r4229, ptr %t4230
  store i64 0, ptr %t4231
  %r4232 = load i64, ptr %t4231
  ret i64 %r4232
L4233:
  store i64 0, ptr %t4217
  br label %L4220
L4220:
  %r4234 = load i64, ptr %t4008
  store i64 %r4234, ptr %t4235
  %r4236 = load i64, ptr %t4235
  %r4237 = load i64, ptr %t4010
  store i64 %r4237, ptr %t4238
  %r4239 = load i64, ptr %t4238
  store i64 0, ptr %t4240
  %r4241 = load i64, ptr %t4240
  %r4242 = call i64 @rt_push_decimal(i64 %r4236,i64 %r4239,i64 %r4241)
  store i64 %r4242, ptr %t4243
  store i64 0, ptr %t4244
  %r4245 = load i64, ptr %t4244
  ret i64 %r4245
}
define i64 @rt_str_equal(i64 %a105,i64 %a106) {
entry:
  %t4246 = alloca i64
  %t4247 = alloca i64
  %t4249 = alloca i64
  %t4252 = alloca i64
  %t4254 = alloca i64
  %t4256 = alloca i64
  %t4259 = alloca i64
  %t4261 = alloca i64
  %t4263 = alloca i64
  %t4266 = alloca i64
  %t4268 = alloca i64
  %t4270 = alloca i64
  %t4272 = alloca i64
  %t4275 = alloca i64
  %t4280 = alloca i64
  %t4287 = alloca i64
  %t4283 = alloca i64
  %t4291 = alloca i64
  %t4292 = alloca i64
  %t4297 = alloca i64
  %t4304 = alloca i64
  %t4300 = alloca i64
  %t4308 = alloca i64
  %t4309 = alloca i64
  %t4313 = alloca i64
  %t4316 = alloca i64
  %t4319 = alloca i64
  %t4320 = alloca i64
  %t4324 = alloca i64
  %t4327 = alloca i64
  %t4330 = alloca i64
  %t4337 = alloca i64
  %t4339 = alloca i64
  %t4341 = alloca i64
  %t4342 = alloca i64
  %t4347 = alloca i64
  %t4354 = alloca i64
  %t4350 = alloca i64
  %t4357 = alloca i64
  store i64 %a105, ptr %t4246
  store i64 %a106, ptr %t4247
  %r4248 = load i64, ptr %t4246
  store i64 %r4248, ptr %t4249
  %r4250 = load i64, ptr %t4249
  %r4251 = call i64 @rt_sv_obj(i64 %r4250)
  store i64 %r4251, ptr %t4252
  %r4253 = load i64, ptr %t4252
  store i64 %r4253, ptr %t4254
  %r4255 = load i64, ptr %t4247
  store i64 %r4255, ptr %t4256
  %r4257 = load i64, ptr %t4256
  %r4258 = call i64 @rt_sv_obj(i64 %r4257)
  store i64 %r4258, ptr %t4259
  %r4260 = load i64, ptr %t4259
  store i64 %r4260, ptr %t4261
  %r4262 = load i64, ptr %t4254
  store i64 %r4262, ptr %t4263
  %r4264 = load i64, ptr %t4263
  %r4265 = call i64 @rt_peek(i64 %r4264)
  store i64 %r4265, ptr %t4266
  %r4267 = load i64, ptr %t4266
  store i64 %r4267, ptr %t4268
  %r4269 = load i64, ptr %t4268
  store i64 %r4269, ptr %t4270
  %r4271 = load i64, ptr %t4261
  store i64 %r4271, ptr %t4272
  %r4273 = load i64, ptr %t4272
  %r4274 = call i64 @rt_peek(i64 %r4273)
  store i64 %r4274, ptr %t4275
  %r4276 = load i64, ptr %t4270
  %r4277 = load i64, ptr %t4275
  %r4278 = icmp ne i64 %r4276, %r4277
  %r4279 = zext i1 %r4278 to i64
  store i64 %r4279, ptr %t4280
  %r4281 = load i64, ptr %t4280
  %r4282 = icmp ne i64 %r4281, 0
  store i64 zeroinitializer, ptr %t4283
  br i1 %r4282, label %L4284, label %L4286
L4284:
  store i64 0, ptr %t4287
  %r4288 = load i64, ptr %t4287
  ret i64 %r4288
L4289:
  store i64 0, ptr %t4283
  br label %L4286
L4286:
  %r4290 = load i64, ptr %t4268
  store i64 %r4290, ptr %t4291
  store i64 0, ptr %t4292
  %r4293 = load i64, ptr %t4291
  %r4294 = load i64, ptr %t4292
  %r4295 = icmp eq i64 %r4293, %r4294
  %r4296 = zext i1 %r4295 to i64
  store i64 %r4296, ptr %t4297
  %r4298 = load i64, ptr %t4297
  %r4299 = icmp ne i64 %r4298, 0
  store i64 zeroinitializer, ptr %t4300
  br i1 %r4299, label %L4301, label %L4303
L4301:
  store i64 1, ptr %t4304
  %r4305 = load i64, ptr %t4304
  ret i64 %r4305
L4306:
  store i64 0, ptr %t4300
  br label %L4303
L4303:
  %r4307 = load i64, ptr %t4254
  store i64 %r4307, ptr %t4308
  store i64 16, ptr %t4309
  %r4310 = load i64, ptr %t4308
  %r4311 = load i64, ptr %t4309
  %r4312 = call i64 @rt_wadd(i64 %r4310, i64 %r4311, i64 7)
  store i64 %r4312, ptr %t4313
  %r4314 = load i64, ptr %t4313
  %r4315 = call i64 @rt_peek(i64 %r4314)
  store i64 %r4315, ptr %t4316
  %r4317 = load i64, ptr %t4316
  %r4318 = load i64, ptr %t4261
  store i64 %r4318, ptr %t4319
  store i64 16, ptr %t4320
  %r4321 = load i64, ptr %t4319
  %r4322 = load i64, ptr %t4320
  %r4323 = call i64 @rt_wadd(i64 %r4321, i64 %r4322, i64 7)
  store i64 %r4323, ptr %t4324
  %r4325 = load i64, ptr %t4324
  %r4326 = call i64 @rt_peek(i64 %r4325)
  store i64 %r4326, ptr %t4327
  %r4328 = load i64, ptr %t4327
  %r4329 = load i64, ptr %t4268
  store i64 %r4329, ptr %t4330
  %r4331 = load i64, ptr %t4330
  %r4332 = load i64, ptr %t4316
  %r4333 = load i64, ptr %t4327
  %r4334 = load i64, ptr %t4330
  %r4335 = call i32 @memcmp(i64 %r4332, i64 %r4333, i64 %r4334)
  %r4336 = sext i32 %r4335 to i64
  store i64 %r4336, ptr %t4337
  %r4338 = load i64, ptr %t4337
  store i64 %r4338, ptr %t4339
  %r4340 = load i64, ptr %t4339
  store i64 %r4340, ptr %t4341
  store i64 0, ptr %t4342
  %r4343 = load i64, ptr %t4341
  %r4344 = load i64, ptr %t4342
  %r4345 = icmp eq i64 %r4343, %r4344
  %r4346 = zext i1 %r4345 to i64
  store i64 %r4346, ptr %t4347
  %r4348 = load i64, ptr %t4347
  %r4349 = icmp ne i64 %r4348, 0
  store i64 zeroinitializer, ptr %t4350
  br i1 %r4349, label %L4351, label %L4353
L4351:
  store i64 1, ptr %t4354
  %r4355 = load i64, ptr %t4354
  ret i64 %r4355
L4356:
  store i64 0, ptr %t4350
  br label %L4353
L4353:
  store i64 0, ptr %t4357
  %r4358 = load i64, ptr %t4357
  ret i64 %r4358
}
define i64 @rt_str_say(i64 %a107) {
entry:
  %t4359 = alloca i64
  %t4361 = alloca i64
  %t4364 = alloca i64
  %t4366 = alloca i64
  %t4368 = alloca i64
  %t4370 = alloca i64
  %t4373 = alloca i64
  %t4376 = alloca i64
  %t4379 = alloca i64
  %t4382 = alloca i64
  %t4388 = alloca i64
  %t4390 = alloca i64
  %t4392 = alloca i64
  %t4393 = alloca i64
  %t4398 = alloca i64
  %t4405 = alloca i64
  %t4408 = alloca i64
  %t4401 = alloca i64
  %t4409 = alloca i64
  store i64 %a107, ptr %t4359
  %r4360 = load i64, ptr %t4359
  store i64 %r4360, ptr %t4361
  %r4362 = load i64, ptr %t4361
  %r4363 = call i64 @rt_sv_obj(i64 %r4362)
  store i64 %r4363, ptr %t4364
  %r4365 = load i64, ptr %t4364
  store i64 %r4365, ptr %t4366
  %r4367 = load i64, ptr %t4366
  store i64 %r4367, ptr %t4368
  %r4369 = load i64, ptr %t4368
  store i64 2, ptr %t4370
  %r4371 = load i64, ptr %t4370
  %r4372 = call i64 @rt_at(i64 %r4369,i64 %r4371)
  store i64 %r4372, ptr %t4373
  %r4374 = load i64, ptr %t4373
  %r4375 = call i64 @rt_peek(i64 %r4374)
  store i64 %r4375, ptr %t4376
  %r4377 = load i64, ptr %t4376
  %r4378 = load i64, ptr %t4366
  store i64 %r4378, ptr %t4379
  %r4380 = load i64, ptr %t4379
  %r4381 = call i64 @rt_peek(i64 %r4380)
  store i64 %r4381, ptr %t4382
  %r4383 = load i64, ptr %t4382
  %r4384 = load i64, ptr %t4376
  %r4385 = load i64, ptr %t4382
  %r4386 = call i32 @tr_say(i64 %r4384, i64 %r4385)
  %r4387 = sext i32 %r4386 to i64
  store i64 %r4387, ptr %t4388
  %r4389 = load i64, ptr %t4388
  store i64 %r4389, ptr %t4390
  %r4391 = load i64, ptr %t4390
  store i64 %r4391, ptr %t4392
  store i64 0, ptr %t4393
  %r4394 = load i64, ptr %t4392
  %r4395 = load i64, ptr %t4393
  %r4396 = icmp ne i64 %r4394, %r4395
  %r4397 = zext i1 %r4396 to i64
  store i64 %r4397, ptr %t4398
  %r4399 = load i64, ptr %t4398
  %r4400 = icmp ne i64 %r4399, 0
  store i64 zeroinitializer, ptr %t4401
  br i1 %r4400, label %L4402, label %L4404
L4402:
  store i64 102, ptr %t4405
  %r4406 = load i64, ptr %t4405
  %r4407 = call i64 @rt_quit(i64 %r4406)
  store i64 %r4407, ptr %t4408
  store i64 0, ptr %t4401
  br label %L4404
L4404:
  store i64 0, ptr %t4409
  %r4410 = load i64, ptr %t4409
  ret i64 %r4410
}
define i64 @rt_display(i64 %a108,i64 %a109) {
entry:
  %t4411 = alloca i64
  %t4412 = alloca i64
  %t4414 = alloca i64
  %t4416 = alloca i64
  %t4418 = alloca i64
  %t4421 = alloca i64
  %t4424 = alloca i64
  %t4427 = alloca i64
  %t4429 = alloca i64
  %t4432 = alloca i64
  %t4434 = alloca i64
  %t4437 = alloca i64
  %t4438 = alloca i64
  store i64 %a108, ptr %t4411
  store i64 %a109, ptr %t4412
  %r4413 = call i64 @rt_str_new()
  store i64 %r4413, ptr %t4414
  %r4415 = load i64, ptr %t4414
  store i64 %r4415, ptr %t4416
  %r4417 = load i64, ptr %t4416
  store i64 %r4417, ptr %t4418
  %r4419 = load i64, ptr %t4418
  %r4420 = load i64, ptr %t4412
  store i64 %r4420, ptr %t4421
  %r4422 = load i64, ptr %t4421
  %r4423 = load i64, ptr %t4411
  store i64 %r4423, ptr %t4424
  %r4425 = load i64, ptr %t4424
  %r4426 = call i64 @rt_str_push_value(i64 %r4419,i64 %r4422,i64 %r4425)
  store i64 %r4426, ptr %t4427
  %r4428 = load i64, ptr %t4416
  store i64 %r4428, ptr %t4429
  %r4430 = load i64, ptr %t4429
  %r4431 = call i64 @rt_str_say(i64 %r4430)
  store i64 %r4431, ptr %t4432
  %r4433 = load i64, ptr %t4416
  store i64 %r4433, ptr %t4434
  %r4435 = load i64, ptr %t4434
  %r4436 = call i64 @rt_str_free(i64 %r4435)
  store i64 %r4436, ptr %t4437
  store i64 0, ptr %t4438
  %r4439 = load i64, ptr %t4438
  ret i64 %r4439
}
define i64 @rt_v_slot(i64 %a110) {
entry:
  %t4440 = alloca i64
  %t4441 = alloca i64
  %t4444 = alloca i64
  %t4447 = alloca i64
  %t4449 = alloca i64
  %t4452 = alloca i64
  store i64 %a110, ptr %t4440
  store i64 5, ptr %t4441
  %r4442 = load i64, ptr %t4441
  %r4443 = call i64 @rt_st(i64 %r4442)
  store i64 %r4443, ptr %t4444
  %r4445 = load i64, ptr %t4444
  %r4446 = load i64, ptr %t4440
  store i64 %r4446, ptr %t4447
  %r4448 = load i64, ptr %t4447
  store i64 32, ptr %t4449
  %r4450 = load i64, ptr %t4449
  %r4451 = call i64 @rt_slot(i64 %r4445,i64 %r4448,i64 %r4450)
  store i64 %r4451, ptr %t4452
  %r4453 = load i64, ptr %t4452
  ret i64 %r4453
}
define i64 @rt_vec_new() {
entry:
  %t4454 = alloca i64
  %t4456 = alloca i64
  %t4459 = alloca i64
  %t4460 = alloca i64
  %t4464 = alloca i64
  %t4467 = alloca i64
  %t4468 = alloca i64
  %t4471 = alloca i64
  %t4472 = alloca i64
  %t4476 = alloca i64
  %t4478 = alloca i64
  %t4480 = alloca i64
  %t4481 = alloca i64
  %t4486 = alloca i64
  %t4494 = alloca i64
  %t4497 = alloca i64
  %t4499 = alloca i64
  %t4500 = alloca i64
  %t4503 = alloca i64
  %t4506 = alloca i64
  %t4507 = alloca i64
  %t4511 = alloca i64
  %t4514 = alloca i64
  %t4516 = alloca i64
  %t4518 = alloca i64
  %t4521 = alloca i64
  %t4523 = alloca i64
  %t4525 = alloca i64
  %t4528 = alloca i64
  %t4530 = alloca i64
  %t4533 = alloca i64
  %t4535 = alloca i64
  %t4537 = alloca i64
  %t4540 = alloca i64
  %t4542 = alloca i64
  %t4545 = alloca i64
  %t4547 = alloca i64
  %t4549 = alloca i64
  %t4552 = alloca i64
  %t4554 = alloca i64
  %t4557 = alloca i64
  %t4559 = alloca i64
  %t4489 = alloca i64
  %t4562 = alloca i64
  %t4565 = alloca i64
  %t4566 = alloca i64
  %t4569 = alloca i64
  %t4574 = alloca i64
  %t4581 = alloca i64
  %t4584 = alloca i64
  %t4585 = alloca i64
  %t4589 = alloca i64
  %t4591 = alloca i64
  %t4592 = alloca i64
  %t4595 = alloca i64
  %t4596 = alloca i64
  %t4601 = alloca i64
  %t4608 = alloca i64
  %t4604 = alloca i64
  %t4611 = alloca i64
  %t4613 = alloca i64
  %t4614 = alloca i64
  %t4618 = alloca i64
  %t4623 = alloca i64
  %t4631 = alloca i64
  %t4626 = alloca i64
  %t4632 = alloca i64
  %t4634 = alloca i64
  %t4637 = alloca i64
  %t4640 = alloca i64
  %t4641 = alloca i64
  %t4645 = alloca i64
  %t4648 = alloca i64
  %t4651 = alloca i64
  %t4652 = alloca i64
  %t4655 = alloca i64
  %t4658 = alloca i64
  %t4577 = alloca i64
  %t4659 = alloca i64
  %t4662 = alloca i64
  %t4664 = alloca i64
  %t4666 = alloca i64
  %t4669 = alloca i64
  %t4671 = alloca i64
  %t4673 = alloca i64
  %t4675 = alloca i64
  %t4678 = alloca i64
  %t4680 = alloca i64
  %t4682 = alloca i64
  %t4685 = alloca i64
  %t4687 = alloca i64
  %t4690 = alloca i64
  %t4692 = alloca i64
  %t4694 = alloca i64
  %t4697 = alloca i64
  %t4699 = alloca i64
  %t4702 = alloca i64
  %t4704 = alloca i64
  %t4706 = alloca i64
  %t4709 = alloca i64
  %t4711 = alloca i64
  %t4714 = alloca i64
  %t4715 = alloca i64
  %t4718 = alloca i64
  %t4719 = alloca i64
  %t4723 = alloca i64
  %t4726 = alloca i64
  %t4728 = alloca i64
  store i64 9, ptr %t4454
  %r4455 = load i64, ptr %t4454
  store i64 9, ptr %t4456
  %r4457 = load i64, ptr %t4456
  %r4458 = call i64 @rt_st(i64 %r4457)
  store i64 %r4458, ptr %t4459
  store i64 1, ptr %t4460
  %r4461 = load i64, ptr %t4459
  %r4462 = load i64, ptr %t4460
  %r4463 = call i64 @rt_wadd(i64 %r4461, i64 %r4462, i64 7)
  store i64 %r4463, ptr %t4464
  %r4465 = load i64, ptr %t4464
  %r4466 = call i64 @rt_set_st(i64 %r4455,i64 %r4465)
  store i64 %r4466, ptr %t4467
  store i64 8, ptr %t4468
  %r4469 = load i64, ptr %t4468
  %r4470 = call i64 @rt_st(i64 %r4469)
  store i64 %r4470, ptr %t4471
  store i64 1, ptr %t4472
  %r4473 = load i64, ptr %t4471
  %r4474 = load i64, ptr %t4472
  %r4475 = call i64 @rt_wsub(i64 %r4473, i64 %r4474, i64 7)
  store i64 %r4475, ptr %t4476
  %r4477 = load i64, ptr %t4476
  store i64 %r4477, ptr %t4478
  %r4479 = load i64, ptr %t4478
  store i64 %r4479, ptr %t4480
  store i64 0, ptr %t4481
  %r4482 = load i64, ptr %t4480
  %r4483 = load i64, ptr %t4481
  %r4484 = icmp sge i64 %r4482, %r4483
  %r4485 = zext i1 %r4484 to i64
  store i64 %r4485, ptr %t4486
  %r4487 = load i64, ptr %t4486
  %r4488 = icmp ne i64 %r4487, 0
  store i64 zeroinitializer, ptr %t4489
  br i1 %r4488, label %L4490, label %L4492
L4490:
  %r4493 = load i64, ptr %t4478
  store i64 %r4493, ptr %t4494
  %r4495 = load i64, ptr %t4494
  %r4496 = call i64 @rt_v_slot(i64 %r4495)
  store i64 %r4496, ptr %t4497
  %r4498 = load i64, ptr %t4497
  store i64 %r4498, ptr %t4499
  store i64 8, ptr %t4500
  %r4501 = load i64, ptr %t4500
  %r4502 = load i64, ptr %t4499
  store i64 %r4502, ptr %t4503
  %r4504 = load i64, ptr %t4503
  %r4505 = call i64 @rt_peek(i64 %r4504)
  store i64 %r4505, ptr %t4506
  store i64 1, ptr %t4507
  %r4508 = load i64, ptr %t4506
  %r4509 = load i64, ptr %t4507
  %r4510 = call i64 @rt_wadd(i64 %r4508, i64 %r4509, i64 7)
  store i64 %r4510, ptr %t4511
  %r4512 = load i64, ptr %t4511
  %r4513 = call i64 @rt_set_st(i64 %r4501,i64 %r4512)
  store i64 %r4513, ptr %t4514
  %r4515 = load i64, ptr %t4499
  store i64 %r4515, ptr %t4516
  %r4517 = load i64, ptr %t4516
  store i64 0, ptr %t4518
  %r4519 = load i64, ptr %t4518
  %r4520 = call i64 @rt_poke(i64 %r4517,i64 %r4519)
  store i64 %r4520, ptr %t4521
  %r4522 = load i64, ptr %t4499
  store i64 %r4522, ptr %t4523
  %r4524 = load i64, ptr %t4523
  store i64 1, ptr %t4525
  %r4526 = load i64, ptr %t4525
  %r4527 = call i64 @rt_at(i64 %r4524,i64 %r4526)
  store i64 %r4527, ptr %t4528
  %r4529 = load i64, ptr %t4528
  store i64 0, ptr %t4530
  %r4531 = load i64, ptr %t4530
  %r4532 = call i64 @rt_poke(i64 %r4529,i64 %r4531)
  store i64 %r4532, ptr %t4533
  %r4534 = load i64, ptr %t4499
  store i64 %r4534, ptr %t4535
  %r4536 = load i64, ptr %t4535
  store i64 2, ptr %t4537
  %r4538 = load i64, ptr %t4537
  %r4539 = call i64 @rt_at(i64 %r4536,i64 %r4538)
  store i64 %r4539, ptr %t4540
  %r4541 = load i64, ptr %t4540
  store i64 0, ptr %t4542
  %r4543 = load i64, ptr %t4542
  %r4544 = call i64 @rt_poke(i64 %r4541,i64 %r4543)
  store i64 %r4544, ptr %t4545
  %r4546 = load i64, ptr %t4499
  store i64 %r4546, ptr %t4547
  %r4548 = load i64, ptr %t4547
  store i64 3, ptr %t4549
  %r4550 = load i64, ptr %t4549
  %r4551 = call i64 @rt_at(i64 %r4548,i64 %r4550)
  store i64 %r4551, ptr %t4552
  %r4553 = load i64, ptr %t4552
  store i64 0, ptr %t4554
  %r4555 = load i64, ptr %t4554
  %r4556 = call i64 @rt_poke(i64 %r4553,i64 %r4555)
  store i64 %r4556, ptr %t4557
  %r4558 = load i64, ptr %t4478
  store i64 %r4558, ptr %t4559
  %r4560 = load i64, ptr %t4559
  ret i64 %r4560
L4561:
  store i64 0, ptr %t4489
  br label %L4492
L4492:
  store i64 6, ptr %t4562
  %r4563 = load i64, ptr %t4562
  %r4564 = call i64 @rt_st(i64 %r4563)
  store i64 %r4564, ptr %t4565
  store i64 7, ptr %t4566
  %r4567 = load i64, ptr %t4566
  %r4568 = call i64 @rt_st(i64 %r4567)
  store i64 %r4568, ptr %t4569
  %r4570 = load i64, ptr %t4565
  %r4571 = load i64, ptr %t4569
  %r4572 = icmp eq i64 %r4570, %r4571
  %r4573 = zext i1 %r4572 to i64
  store i64 %r4573, ptr %t4574
  %r4575 = load i64, ptr %t4574
  %r4576 = icmp ne i64 %r4575, 0
  store i64 zeroinitializer, ptr %t4577
  br i1 %r4576, label %L4578, label %L4580
L4578:
  store i64 7, ptr %t4581
  %r4582 = load i64, ptr %t4581
  %r4583 = call i64 @rt_st(i64 %r4582)
  store i64 %r4583, ptr %t4584
  store i64 2, ptr %t4585
  %r4586 = load i64, ptr %t4584
  %r4587 = load i64, ptr %t4585
  %r4588 = call i64 @rt_wmul(i64 %r4586, i64 %r4587, i64 7)
  store i64 %r4588, ptr %t4589
  %r4590 = load i64, ptr %t4589
  store i64 %r4590, ptr %t4591
  store i64 7, ptr %t4592
  %r4593 = load i64, ptr %t4592
  %r4594 = call i64 @rt_st(i64 %r4593)
  store i64 %r4594, ptr %t4595
  store i64 16, ptr %t4596
  %r4597 = load i64, ptr %t4595
  %r4598 = load i64, ptr %t4596
  %r4599 = icmp slt i64 %r4597, %r4598
  %r4600 = zext i1 %r4599 to i64
  store i64 %r4600, ptr %t4601
  %r4602 = load i64, ptr %t4601
  %r4603 = icmp ne i64 %r4602, 0
  store i64 zeroinitializer, ptr %t4604
  br i1 %r4603, label %L4605, label %L4607
L4605:
  store i64 16, ptr %t4608
  %r4609 = load i64, ptr %t4608
  store i64 %r4609, ptr %t4591
  store i64 0, ptr %t4604
  br label %L4607
L4607:
  %r4610 = load i64, ptr %t4591
  store i64 %r4610, ptr %t4611
  %r4612 = call i64 @rt_max_word()
  store i64 %r4612, ptr %t4613
  store i64 32, ptr %t4614
  %r4615 = load i64, ptr %t4613
  %r4616 = load i64, ptr %t4614
  %r4617 = call i64 @rt_wquotient(i64 %r4615, i64 %r4616, i64 7)
  store i64 %r4617, ptr %t4618
  %r4619 = load i64, ptr %t4611
  %r4620 = load i64, ptr %t4618
  %r4621 = icmp sgt i64 %r4619, %r4620
  %r4622 = zext i1 %r4621 to i64
  store i64 %r4622, ptr %t4623
  %r4624 = load i64, ptr %t4623
  %r4625 = icmp ne i64 %r4624, 0
  store i64 zeroinitializer, ptr %t4626
  br i1 %r4625, label %L4627, label %L4629
L4627:
  %r4630 = call i64 @rt_sv_fail()
  store i64 %r4630, ptr %t4631
  store i64 0, ptr %t4626
  br label %L4629
L4629:
  store i64 5, ptr %t4632
  %r4633 = load i64, ptr %t4632
  store i64 5, ptr %t4634
  %r4635 = load i64, ptr %t4634
  %r4636 = call i64 @rt_st(i64 %r4635)
  store i64 %r4636, ptr %t4637
  %r4638 = load i64, ptr %t4637
  %r4639 = load i64, ptr %t4591
  store i64 %r4639, ptr %t4640
  store i64 32, ptr %t4641
  %r4642 = load i64, ptr %t4640
  %r4643 = load i64, ptr %t4641
  %r4644 = call i64 @rt_wmul(i64 %r4642, i64 %r4643, i64 7)
  store i64 %r4644, ptr %t4645
  %r4646 = load i64, ptr %t4645
  %r4647 = call i64 @rt_resize(i64 %r4638,i64 %r4646)
  store i64 %r4647, ptr %t4648
  %r4649 = load i64, ptr %t4648
  %r4650 = call i64 @rt_set_st(i64 %r4633,i64 %r4649)
  store i64 %r4650, ptr %t4651
  store i64 7, ptr %t4652
  %r4653 = load i64, ptr %t4652
  %r4654 = load i64, ptr %t4591
  store i64 %r4654, ptr %t4655
  %r4656 = load i64, ptr %t4655
  %r4657 = call i64 @rt_set_st(i64 %r4653,i64 %r4656)
  store i64 %r4657, ptr %t4658
  store i64 0, ptr %t4577
  br label %L4580
L4580:
  store i64 6, ptr %t4659
  %r4660 = load i64, ptr %t4659
  %r4661 = call i64 @rt_st(i64 %r4660)
  store i64 %r4661, ptr %t4662
  %r4663 = load i64, ptr %t4662
  store i64 %r4663, ptr %t4664
  %r4665 = load i64, ptr %t4664
  store i64 %r4665, ptr %t4666
  %r4667 = load i64, ptr %t4666
  %r4668 = call i64 @rt_v_slot(i64 %r4667)
  store i64 %r4668, ptr %t4669
  %r4670 = load i64, ptr %t4669
  store i64 %r4670, ptr %t4671
  %r4672 = load i64, ptr %t4671
  store i64 %r4672, ptr %t4673
  %r4674 = load i64, ptr %t4673
  store i64 0, ptr %t4675
  %r4676 = load i64, ptr %t4675
  %r4677 = call i64 @rt_poke(i64 %r4674,i64 %r4676)
  store i64 %r4677, ptr %t4678
  %r4679 = load i64, ptr %t4671
  store i64 %r4679, ptr %t4680
  %r4681 = load i64, ptr %t4680
  store i64 1, ptr %t4682
  %r4683 = load i64, ptr %t4682
  %r4684 = call i64 @rt_at(i64 %r4681,i64 %r4683)
  store i64 %r4684, ptr %t4685
  %r4686 = load i64, ptr %t4685
  store i64 0, ptr %t4687
  %r4688 = load i64, ptr %t4687
  %r4689 = call i64 @rt_poke(i64 %r4686,i64 %r4688)
  store i64 %r4689, ptr %t4690
  %r4691 = load i64, ptr %t4671
  store i64 %r4691, ptr %t4692
  %r4693 = load i64, ptr %t4692
  store i64 2, ptr %t4694
  %r4695 = load i64, ptr %t4694
  %r4696 = call i64 @rt_at(i64 %r4693,i64 %r4695)
  store i64 %r4696, ptr %t4697
  %r4698 = load i64, ptr %t4697
  store i64 0, ptr %t4699
  %r4700 = load i64, ptr %t4699
  %r4701 = call i64 @rt_poke(i64 %r4698,i64 %r4700)
  store i64 %r4701, ptr %t4702
  %r4703 = load i64, ptr %t4671
  store i64 %r4703, ptr %t4704
  %r4705 = load i64, ptr %t4704
  store i64 3, ptr %t4706
  %r4707 = load i64, ptr %t4706
  %r4708 = call i64 @rt_at(i64 %r4705,i64 %r4707)
  store i64 %r4708, ptr %t4709
  %r4710 = load i64, ptr %t4709
  store i64 0, ptr %t4711
  %r4712 = load i64, ptr %t4711
  %r4713 = call i64 @rt_poke(i64 %r4710,i64 %r4712)
  store i64 %r4713, ptr %t4714
  store i64 6, ptr %t4715
  %r4716 = load i64, ptr %t4715
  %r4717 = load i64, ptr %t4664
  store i64 %r4717, ptr %t4718
  store i64 1, ptr %t4719
  %r4720 = load i64, ptr %t4718
  %r4721 = load i64, ptr %t4719
  %r4722 = call i64 @rt_wadd(i64 %r4720, i64 %r4721, i64 7)
  store i64 %r4722, ptr %t4723
  %r4724 = load i64, ptr %t4723
  %r4725 = call i64 @rt_set_st(i64 %r4716,i64 %r4724)
  store i64 %r4725, ptr %t4726
  %r4727 = load i64, ptr %t4664
  store i64 %r4727, ptr %t4728
  %r4729 = load i64, ptr %t4728
  ret i64 %r4729
}
define i64 @rt_vec_range() {
entry:
  %t4731 = alloca i64
  %t4733 = alloca i64
  %t4735 = alloca i64
  %r4730 = call i64 @rt_m_prefix()
  store i64 %r4730, ptr %t4731
  %r4732 = call i64 @rt_m_vec_range()
  store i64 %r4732, ptr %t4733
  %r4734 = call i64 @rt_die()
  store i64 %r4734, ptr %t4735
  ret i64 0
}
define i64 @rt_vec_freed() {
entry:
  %t4737 = alloca i64
  %t4739 = alloca i64
  %t4741 = alloca i64
  %r4736 = call i64 @rt_m_prefix()
  store i64 %r4736, ptr %t4737
  %r4738 = call i64 @rt_m_vec_freed()
  store i64 %r4738, ptr %t4739
  %r4740 = call i64 @rt_die()
  store i64 %r4740, ptr %t4741
  ret i64 0
}
define i64 @rt_vec_obj(i64 %a111) {
entry:
  %t4742 = alloca i64
  %t4744 = alloca i64
  %t4745 = alloca i64
  %t4750 = alloca i64
  %t4752 = alloca i64
  %t4758 = alloca i64
  %t4759 = alloca i64
  %t4762 = alloca i64
  %t4767 = alloca i64
  %t4776 = alloca i64
  %t4771 = alloca i64
  %t4778 = alloca i64
  %t4781 = alloca i64
  %t4783 = alloca i64
  %t4785 = alloca i64
  %t4787 = alloca i64
  %t4790 = alloca i64
  %t4793 = alloca i64
  %t4794 = alloca i64
  %t4799 = alloca i64
  %t4807 = alloca i64
  %t4802 = alloca i64
  %t4809 = alloca i64
  store i64 %a111, ptr %t4742
  %r4743 = load i64, ptr %t4742
  store i64 %r4743, ptr %t4744
  store i64 0, ptr %t4745
  %r4746 = load i64, ptr %t4744
  %r4747 = load i64, ptr %t4745
  %r4748 = icmp slt i64 %r4746, %r4747
  %r4749 = zext i1 %r4748 to i64
  store i64 %r4749, ptr %t4750
  %r4751 = load i64, ptr %t4750
  store i64 %r4751, ptr %t4752
  %r4753 = load i64, ptr %t4752
  %r4754 = icmp ne i64 %r4753, 0
  br i1 %r4754, label %L4756, label %L4755
L4755:
  %r4757 = load i64, ptr %t4742
  store i64 %r4757, ptr %t4758
  store i64 6, ptr %t4759
  %r4760 = load i64, ptr %t4759
  %r4761 = call i64 @rt_st(i64 %r4760)
  store i64 %r4761, ptr %t4762
  %r4763 = load i64, ptr %t4758
  %r4764 = load i64, ptr %t4762
  %r4765 = icmp sge i64 %r4763, %r4764
  %r4766 = zext i1 %r4765 to i64
  store i64 %r4766, ptr %t4767
  %r4768 = load i64, ptr %t4767
  store i64 %r4768, ptr %t4752
  br label %L4756
L4756:
  %r4769 = load i64, ptr %t4752
  %r4770 = icmp ne i64 %r4769, 0
  store i64 zeroinitializer, ptr %t4771
  br i1 %r4770, label %L4772, label %L4774
L4772:
  %r4775 = call i64 @rt_vec_range()
  store i64 %r4775, ptr %t4776
  store i64 0, ptr %t4771
  br label %L4774
L4774:
  %r4777 = load i64, ptr %t4742
  store i64 %r4777, ptr %t4778
  %r4779 = load i64, ptr %t4778
  %r4780 = call i64 @rt_v_slot(i64 %r4779)
  store i64 %r4780, ptr %t4781
  %r4782 = load i64, ptr %t4781
  store i64 %r4782, ptr %t4783
  %r4784 = load i64, ptr %t4783
  store i64 %r4784, ptr %t4785
  %r4786 = load i64, ptr %t4785
  store i64 1, ptr %t4787
  %r4788 = load i64, ptr %t4787
  %r4789 = call i64 @rt_at(i64 %r4786,i64 %r4788)
  store i64 %r4789, ptr %t4790
  %r4791 = load i64, ptr %t4790
  %r4792 = call i64 @rt_peek(i64 %r4791)
  store i64 %r4792, ptr %t4793
  store i64 -1, ptr %t4794
  %r4795 = load i64, ptr %t4793
  %r4796 = load i64, ptr %t4794
  %r4797 = icmp eq i64 %r4795, %r4796
  %r4798 = zext i1 %r4797 to i64
  store i64 %r4798, ptr %t4799
  %r4800 = load i64, ptr %t4799
  %r4801 = icmp ne i64 %r4800, 0
  store i64 zeroinitializer, ptr %t4802
  br i1 %r4801, label %L4803, label %L4805
L4803:
  %r4806 = call i64 @rt_vec_freed()
  store i64 %r4806, ptr %t4807
  store i64 0, ptr %t4802
  br label %L4805
L4805:
  %r4808 = load i64, ptr %t4783
  store i64 %r4808, ptr %t4809
  %r4810 = load i64, ptr %t4809
  ret i64 %r4810
}
define i64 @rt_plain(i64 %a112) {
entry:
  %t4811 = alloca i64
  %t4813 = alloca i64
  %t4814 = alloca i64
  %t4819 = alloca i64
  %t4821 = alloca i64
  %t4827 = alloca i64
  %t4828 = alloca i64
  %t4833 = alloca i64
  store i64 %a112, ptr %t4811
  %r4812 = load i64, ptr %t4811
  store i64 %r4812, ptr %t4813
  store i64 3, ptr %t4814
  %r4815 = load i64, ptr %t4813
  %r4816 = load i64, ptr %t4814
  %r4817 = icmp ne i64 %r4815, %r4816
  %r4818 = zext i1 %r4817 to i64
  store i64 %r4818, ptr %t4819
  %r4820 = load i64, ptr %t4819
  store i64 %r4820, ptr %t4821
  %r4822 = load i64, ptr %t4821
  %r4823 = icmp ne i64 %r4822, 0
  br i1 %r4823, label %L4824, label %L4825
L4824:
  %r4826 = load i64, ptr %t4811
  store i64 %r4826, ptr %t4827
  store i64 1000, ptr %t4828
  %r4829 = load i64, ptr %t4827
  %r4830 = load i64, ptr %t4828
  %r4831 = icmp slt i64 %r4829, %r4830
  %r4832 = zext i1 %r4831 to i64
  store i64 %r4832, ptr %t4833
  %r4834 = load i64, ptr %t4833
  store i64 %r4834, ptr %t4821
  br label %L4825
L4825:
  %r4835 = load i64, ptr %t4821
  ret i64 %r4835
}
define i64 @rt_vec_drop_elem(i64 %a113,i64 %a114) {
entry:
  %t4836 = alloca i64
  %t4837 = alloca i64
  %t4839 = alloca i64
  %t4840 = alloca i64
  %t4845 = alloca i64
  %t4853 = alloca i64
  %t4856 = alloca i64
  %t4858 = alloca i64
  %t4859 = alloca i64
  %t4864 = alloca i64
  %t4872 = alloca i64
  %t4875 = alloca i64
  %t4877 = alloca i64
  %t4878 = alloca i64
  %t4883 = alloca i64
  %t4890 = alloca i64
  %t4893 = alloca i64
  %t4894 = alloca i64
  %t4899 = alloca i64
  %t4907 = alloca i64
  %t4909 = alloca i64
  %t4911 = alloca i64
  %t4902 = alloca i64
  %t4912 = alloca i64
  %t4915 = alloca i64
  %t4918 = alloca i64
  %t4921 = alloca i64
  %t4886 = alloca i64
  %t4867 = alloca i64
  %t4848 = alloca i64
  store i64 %a113, ptr %t4836
  store i64 %a114, ptr %t4837
  %r4838 = load i64, ptr %t4836
  store i64 %r4838, ptr %t4839
  store i64 3, ptr %t4840
  %r4841 = load i64, ptr %t4839
  %r4842 = load i64, ptr %t4840
  %r4843 = icmp eq i64 %r4841, %r4842
  %r4844 = zext i1 %r4843 to i64
  store i64 %r4844, ptr %t4845
  %r4846 = load i64, ptr %t4845
  %r4847 = icmp ne i64 %r4846, 0
  store i64 zeroinitializer, ptr %t4848
  br i1 %r4847, label %L4849, label %L4850
L4849:
  %r4852 = load i64, ptr %t4837
  store i64 %r4852, ptr %t4853
  %r4854 = load i64, ptr %t4853
  %r4855 = call i64 @rt_str_free(i64 %r4854)
  store i64 %r4855, ptr %t4856
  store i64 0, ptr %t4848
  br label %L4851
L4850:
  %r4857 = load i64, ptr %t4836
  store i64 %r4857, ptr %t4858
  store i64 1000000, ptr %t4859
  %r4860 = load i64, ptr %t4858
  %r4861 = load i64, ptr %t4859
  %r4862 = icmp sge i64 %r4860, %r4861
  %r4863 = zext i1 %r4862 to i64
  store i64 %r4863, ptr %t4864
  %r4865 = load i64, ptr %t4864
  %r4866 = icmp ne i64 %r4865, 0
  store i64 zeroinitializer, ptr %t4867
  br i1 %r4866, label %L4868, label %L4869
L4868:
  %r4871 = load i64, ptr %t4837
  store i64 %r4871, ptr %t4872
  %r4873 = load i64, ptr %t4872
  %r4874 = call i64 @rt_vec_free(i64 %r4873)
  store i64 %r4874, ptr %t4875
  store i64 0, ptr %t4867
  br label %L4870
L4869:
  %r4876 = load i64, ptr %t4836
  store i64 %r4876, ptr %t4877
  store i64 1000, ptr %t4878
  %r4879 = load i64, ptr %t4877
  %r4880 = load i64, ptr %t4878
  %r4881 = icmp sge i64 %r4879, %r4880
  %r4882 = zext i1 %r4881 to i64
  store i64 %r4882, ptr %t4883
  %r4884 = load i64, ptr %t4883
  %r4885 = icmp ne i64 %r4884, 0
  store i64 zeroinitializer, ptr %t4886
  br i1 %r4885, label %L4887, label %L4889
L4887:
  store i64 12, ptr %t4890
  %r4891 = load i64, ptr %t4890
  %r4892 = call i64 @rt_st(i64 %r4891)
  store i64 %r4892, ptr %t4893
  store i64 0, ptr %t4894
  %r4895 = load i64, ptr %t4893
  %r4896 = load i64, ptr %t4894
  %r4897 = icmp eq i64 %r4895, %r4896
  %r4898 = zext i1 %r4897 to i64
  store i64 %r4898, ptr %t4899
  %r4900 = load i64, ptr %t4899
  %r4901 = icmp ne i64 %r4900, 0
  store i64 zeroinitializer, ptr %t4902
  br i1 %r4901, label %L4903, label %L4905
L4903:
  %r4906 = call i64 @rt_m_prefix()
  store i64 %r4906, ptr %t4907
  %r4908 = call i64 @rt_m_drop_hook()
  store i64 %r4908, ptr %t4909
  %r4910 = call i64 @rt_die()
  store i64 %r4910, ptr %t4911
  store i64 0, ptr %t4902
  br label %L4905
L4905:
  store i64 12, ptr %t4912
  %r4913 = load i64, ptr %t4912
  %r4914 = call i64 @rt_st(i64 %r4913)
  store i64 %r4914, ptr %t4915
  %r4916 = load i64, ptr %t4915
  %r4917 = load i64, ptr %t4836
  store i64 %r4917, ptr %t4918
  %r4919 = load i64, ptr %t4918
  %r4920 = load i64, ptr %t4837
  store i64 %r4920, ptr %t4921
  %r4922 = load i64, ptr %t4921
  %r4923 = load i64, ptr %t4915
  %r4924 = load i64, ptr %t4918
  %r4925 = load i64, ptr %t4921
  call void @tr_call2v(i64 %r4923, i64 %r4924, i64 %r4925)
  store i64 0, ptr %t4886
  br label %L4889
L4889:
  %r4926 = load i64, ptr %t4886
  store i64 %r4926, ptr %t4867
  br label %L4870
L4870:
  %r4927 = load i64, ptr %t4867
  store i64 %r4927, ptr %t4848
  br label %L4851
L4851:
  %r4928 = load i64, ptr %t4848
  ret i64 %r4928
}
define i64 @rt_vec_copy_elem(i64 %a115,i64 %a116) {
entry:
  %t4929 = alloca i64
  %t4930 = alloca i64
  %t4932 = alloca i64
  %t4933 = alloca i64
  %t4938 = alloca i64
  %t4946 = alloca i64
  %t4949 = alloca i64
  %t4941 = alloca i64
  %t4953 = alloca i64
  %t4954 = alloca i64
  %t4959 = alloca i64
  %t4967 = alloca i64
  %t4970 = alloca i64
  %t4962 = alloca i64
  %t4974 = alloca i64
  %t4975 = alloca i64
  %t4980 = alloca i64
  %t4987 = alloca i64
  %t4990 = alloca i64
  %t4991 = alloca i64
  %t4996 = alloca i64
  %t5004 = alloca i64
  %t5006 = alloca i64
  %t5008 = alloca i64
  %t4999 = alloca i64
  %t5009 = alloca i64
  %t5012 = alloca i64
  %t5015 = alloca i64
  %t5018 = alloca i64
  %t5024 = alloca i64
  %t4983 = alloca i64
  %t5028 = alloca i64
  store i64 %a115, ptr %t4929
  store i64 %a116, ptr %t4930
  %r4931 = load i64, ptr %t4929
  store i64 %r4931, ptr %t4932
  store i64 3, ptr %t4933
  %r4934 = load i64, ptr %t4932
  %r4935 = load i64, ptr %t4933
  %r4936 = icmp eq i64 %r4934, %r4935
  %r4937 = zext i1 %r4936 to i64
  store i64 %r4937, ptr %t4938
  %r4939 = load i64, ptr %t4938
  %r4940 = icmp ne i64 %r4939, 0
  store i64 zeroinitializer, ptr %t4941
  br i1 %r4940, label %L4942, label %L4944
L4942:
  %r4945 = load i64, ptr %t4930
  store i64 %r4945, ptr %t4946
  %r4947 = load i64, ptr %t4946
  %r4948 = call i64 @rt_str_copy(i64 %r4947)
  store i64 %r4948, ptr %t4949
  %r4950 = load i64, ptr %t4949
  ret i64 %r4950
L4951:
  store i64 0, ptr %t4941
  br label %L4944
L4944:
  %r4952 = load i64, ptr %t4929
  store i64 %r4952, ptr %t4953
  store i64 1000000, ptr %t4954
  %r4955 = load i64, ptr %t4953
  %r4956 = load i64, ptr %t4954
  %r4957 = icmp sge i64 %r4955, %r4956
  %r4958 = zext i1 %r4957 to i64
  store i64 %r4958, ptr %t4959
  %r4960 = load i64, ptr %t4959
  %r4961 = icmp ne i64 %r4960, 0
  store i64 zeroinitializer, ptr %t4962
  br i1 %r4961, label %L4963, label %L4965
L4963:
  %r4966 = load i64, ptr %t4930
  store i64 %r4966, ptr %t4967
  %r4968 = load i64, ptr %t4967
  %r4969 = call i64 @rt_vec_copy(i64 %r4968)
  store i64 %r4969, ptr %t4970
  %r4971 = load i64, ptr %t4970
  ret i64 %r4971
L4972:
  store i64 0, ptr %t4962
  br label %L4965
L4965:
  %r4973 = load i64, ptr %t4929
  store i64 %r4973, ptr %t4974
  store i64 1000, ptr %t4975
  %r4976 = load i64, ptr %t4974
  %r4977 = load i64, ptr %t4975
  %r4978 = icmp sge i64 %r4976, %r4977
  %r4979 = zext i1 %r4978 to i64
  store i64 %r4979, ptr %t4980
  %r4981 = load i64, ptr %t4980
  %r4982 = icmp ne i64 %r4981, 0
  store i64 zeroinitializer, ptr %t4983
  br i1 %r4982, label %L4984, label %L4986
L4984:
  store i64 11, ptr %t4987
  %r4988 = load i64, ptr %t4987
  %r4989 = call i64 @rt_st(i64 %r4988)
  store i64 %r4989, ptr %t4990
  store i64 0, ptr %t4991
  %r4992 = load i64, ptr %t4990
  %r4993 = load i64, ptr %t4991
  %r4994 = icmp eq i64 %r4992, %r4993
  %r4995 = zext i1 %r4994 to i64
  store i64 %r4995, ptr %t4996
  %r4997 = load i64, ptr %t4996
  %r4998 = icmp ne i64 %r4997, 0
  store i64 zeroinitializer, ptr %t4999
  br i1 %r4998, label %L5000, label %L5002
L5000:
  %r5003 = call i64 @rt_m_prefix()
  store i64 %r5003, ptr %t5004
  %r5005 = call i64 @rt_m_copy_hook()
  store i64 %r5005, ptr %t5006
  %r5007 = call i64 @rt_die()
  store i64 %r5007, ptr %t5008
  store i64 0, ptr %t4999
  br label %L5002
L5002:
  store i64 11, ptr %t5009
  %r5010 = load i64, ptr %t5009
  %r5011 = call i64 @rt_st(i64 %r5010)
  store i64 %r5011, ptr %t5012
  %r5013 = load i64, ptr %t5012
  %r5014 = load i64, ptr %t4929
  store i64 %r5014, ptr %t5015
  %r5016 = load i64, ptr %t5015
  %r5017 = load i64, ptr %t4930
  store i64 %r5017, ptr %t5018
  %r5019 = load i64, ptr %t5018
  %r5020 = load i64, ptr %t5012
  %r5021 = load i64, ptr %t5015
  %r5022 = load i64, ptr %t5018
  %r5023 = call i64 @tr_call2(i64 %r5020, i64 %r5021, i64 %r5022)
  store i64 %r5023, ptr %t5024
  %r5025 = load i64, ptr %t5024
  ret i64 %r5025
L5026:
  store i64 0, ptr %t4983
  br label %L4986
L4986:
  %r5027 = load i64, ptr %t4930
  store i64 %r5027, ptr %t5028
  %r5029 = load i64, ptr %t5028
  ret i64 %r5029
}
define i64 @rt_vec_free(i64 %a117) {
entry:
  %t5030 = alloca i64
  %t5032 = alloca i64
  %t5033 = alloca i64
  %t5038 = alloca i64
  %t5045 = alloca i64
  %t5041 = alloca i64
  %t5049 = alloca i64
  %t5052 = alloca i64
  %t5054 = alloca i64
  %t5056 = alloca i64
  %t5059 = alloca i64
  %t5061 = alloca i64
  %t5063 = alloca i64
  %t5065 = alloca i64
  %t5068 = alloca i64
  %t5071 = alloca i64
  %t5073 = alloca i64
  %t5074 = alloca i64
  %t5076 = alloca i64
  %t5078 = alloca i64
  %t5081 = alloca i64
  %t5089 = alloca i64
  %t5084 = alloca i64
  %t5095 = alloca i64
  %t5097 = alloca i64
  %t5102 = alloca i64
  %t5106 = alloca i64
  %t5109 = alloca i64
  %t5112 = alloca i64
  %t5114 = alloca i64
  %t5117 = alloca i64
  %t5120 = alloca i64
  %t5123 = alloca i64
  %t5126 = alloca i64
  %t5129 = alloca i64
  %t5132 = alloca i64
  %t5133 = alloca i64
  %t5137 = alloca i64
  %t5140 = alloca i64
  %t5143 = alloca i64
  %t5145 = alloca i64
  %t5147 = alloca i64
  %t5149 = alloca i64
  %t5152 = alloca i64
  %t5155 = alloca i64
  %t5159 = alloca i64
  %t5161 = alloca i64
  %t5164 = alloca i64
  %t5166 = alloca i64
  %t5169 = alloca i64
  %t5171 = alloca i64
  %t5173 = alloca i64
  %t5176 = alloca i64
  %t5178 = alloca i64
  %t5181 = alloca i64
  %t5183 = alloca i64
  %t5185 = alloca i64
  %t5188 = alloca i64
  %t5189 = alloca i64
  %t5193 = alloca i64
  %t5196 = alloca i64
  %t5197 = alloca i64
  %t5200 = alloca i64
  %t5201 = alloca i64
  %t5205 = alloca i64
  %t5208 = alloca i64
  %t5209 = alloca i64
  %t5211 = alloca i64
  %t5214 = alloca i64
  %t5215 = alloca i64
  %t5219 = alloca i64
  %t5222 = alloca i64
  %t5223 = alloca i64
  store i64 %a117, ptr %t5030
  %r5031 = load i64, ptr %t5030
  store i64 %r5031, ptr %t5032
  store i64 -1, ptr %t5033
  %r5034 = load i64, ptr %t5032
  %r5035 = load i64, ptr %t5033
  %r5036 = icmp eq i64 %r5034, %r5035
  %r5037 = zext i1 %r5036 to i64
  store i64 %r5037, ptr %t5038
  %r5039 = load i64, ptr %t5038
  %r5040 = icmp ne i64 %r5039, 0
  store i64 zeroinitializer, ptr %t5041
  br i1 %r5040, label %L5042, label %L5044
L5042:
  store i64 0, ptr %t5045
  %r5046 = load i64, ptr %t5045
  ret i64 %r5046
L5047:
  store i64 0, ptr %t5041
  br label %L5044
L5044:
  %r5048 = load i64, ptr %t5030
  store i64 %r5048, ptr %t5049
  %r5050 = load i64, ptr %t5049
  %r5051 = call i64 @rt_vec_obj(i64 %r5050)
  store i64 %r5051, ptr %t5052
  %r5053 = load i64, ptr %t5052
  store i64 %r5053, ptr %t5054
  %r5055 = load i64, ptr %t5054
  store i64 %r5055, ptr %t5056
  %r5057 = load i64, ptr %t5056
  %r5058 = call i64 @rt_peek(i64 %r5057)
  store i64 %r5058, ptr %t5059
  %r5060 = load i64, ptr %t5059
  store i64 %r5060, ptr %t5061
  %r5062 = load i64, ptr %t5054
  store i64 %r5062, ptr %t5063
  %r5064 = load i64, ptr %t5063
  store i64 3, ptr %t5065
  %r5066 = load i64, ptr %t5065
  %r5067 = call i64 @rt_at(i64 %r5064,i64 %r5066)
  store i64 %r5067, ptr %t5068
  %r5069 = load i64, ptr %t5068
  %r5070 = call i64 @rt_peek(i64 %r5069)
  store i64 %r5070, ptr %t5071
  %r5072 = load i64, ptr %t5071
  store i64 %r5072, ptr %t5073
  store i64 0, ptr %t5074
  %r5075 = load i64, ptr %t5074
  store i64 %r5075, ptr %t5076
  %r5077 = load i64, ptr %t5073
  store i64 %r5077, ptr %t5078
  %r5079 = load i64, ptr %t5078
  %r5080 = call i64 @rt_plain(i64 %r5079)
  store i64 %r5080, ptr %t5081
  %r5082 = load i64, ptr %t5081
  %r5083 = icmp ne i64 %r5082, 0
  store i64 zeroinitializer, ptr %t5084
  br i1 %r5083, label %L5085, label %L5087
L5085:
  %r5088 = load i64, ptr %t5061
  store i64 %r5088, ptr %t5089
  %r5090 = load i64, ptr %t5089
  store i64 %r5090, ptr %t5076
  store i64 0, ptr %t5084
  br label %L5087
L5087:
  br label %L5091
L5091:
  %r5094 = load i64, ptr %t5076
  store i64 %r5094, ptr %t5095
  %r5096 = load i64, ptr %t5061
  store i64 %r5096, ptr %t5097
  %r5098 = load i64, ptr %t5095
  %r5099 = load i64, ptr %t5097
  %r5100 = icmp slt i64 %r5098, %r5099
  %r5101 = zext i1 %r5100 to i64
  store i64 %r5101, ptr %t5102
  %r5103 = load i64, ptr %t5102
  %r5104 = icmp ne i64 %r5103, 0
  br i1 %r5104, label %L5092, label %L5093
L5092:
  %r5105 = load i64, ptr %t5073
  store i64 %r5105, ptr %t5106
  %r5107 = load i64, ptr %t5106
  %r5108 = load i64, ptr %t5030
  store i64 %r5108, ptr %t5109
  %r5110 = load i64, ptr %t5109
  %r5111 = call i64 @rt_v_slot(i64 %r5110)
  store i64 %r5111, ptr %t5112
  %r5113 = load i64, ptr %t5112
  store i64 2, ptr %t5114
  %r5115 = load i64, ptr %t5114
  %r5116 = call i64 @rt_at(i64 %r5113,i64 %r5115)
  store i64 %r5116, ptr %t5117
  %r5118 = load i64, ptr %t5117
  %r5119 = call i64 @rt_peek(i64 %r5118)
  store i64 %r5119, ptr %t5120
  %r5121 = load i64, ptr %t5120
  %r5122 = load i64, ptr %t5076
  store i64 %r5122, ptr %t5123
  %r5124 = load i64, ptr %t5123
  %r5125 = call i64 @rt_at(i64 %r5121,i64 %r5124)
  store i64 %r5125, ptr %t5126
  %r5127 = load i64, ptr %t5126
  %r5128 = call i64 @rt_peek(i64 %r5127)
  store i64 %r5128, ptr %t5129
  %r5130 = load i64, ptr %t5129
  %r5131 = call i64 @rt_vec_drop_elem(i64 %r5107,i64 %r5130)
  store i64 %r5131, ptr %t5132
  store i64 1, ptr %t5133
  %r5134 = load i64, ptr %t5076
  %r5135 = load i64, ptr %t5133
  %r5136 = call i64 @rt_wadd(i64 %r5134, i64 %r5135, i64 7)
  store i64 %r5136, ptr %t5137
  %r5138 = load i64, ptr %t5137
  store i64 %r5138, ptr %t5076
  br label %L5091
L5093:
  %r5139 = load i64, ptr %t5030
  store i64 %r5139, ptr %t5140
  %r5141 = load i64, ptr %t5140
  %r5142 = call i64 @rt_v_slot(i64 %r5141)
  store i64 %r5142, ptr %t5143
  %r5144 = load i64, ptr %t5143
  store i64 %r5144, ptr %t5145
  %r5146 = load i64, ptr %t5145
  store i64 %r5146, ptr %t5147
  %r5148 = load i64, ptr %t5147
  store i64 2, ptr %t5149
  %r5150 = load i64, ptr %t5149
  %r5151 = call i64 @rt_at(i64 %r5148,i64 %r5150)
  store i64 %r5151, ptr %t5152
  %r5153 = load i64, ptr %t5152
  %r5154 = call i64 @rt_peek(i64 %r5153)
  store i64 %r5154, ptr %t5155
  %r5156 = load i64, ptr %t5155
  %r5157 = load i64, ptr %t5155
  call void @free(i64 %r5157)
  %r5158 = load i64, ptr %t5145
  store i64 %r5158, ptr %t5159
  %r5160 = load i64, ptr %t5159
  store i64 2, ptr %t5161
  %r5162 = load i64, ptr %t5161
  %r5163 = call i64 @rt_at(i64 %r5160,i64 %r5162)
  store i64 %r5163, ptr %t5164
  %r5165 = load i64, ptr %t5164
  store i64 0, ptr %t5166
  %r5167 = load i64, ptr %t5166
  %r5168 = call i64 @rt_poke(i64 %r5165,i64 %r5167)
  store i64 %r5168, ptr %t5169
  %r5170 = load i64, ptr %t5145
  store i64 %r5170, ptr %t5171
  %r5172 = load i64, ptr %t5171
  store i64 1, ptr %t5173
  %r5174 = load i64, ptr %t5173
  %r5175 = call i64 @rt_at(i64 %r5172,i64 %r5174)
  store i64 %r5175, ptr %t5176
  %r5177 = load i64, ptr %t5176
  store i64 -1, ptr %t5178
  %r5179 = load i64, ptr %t5178
  %r5180 = call i64 @rt_poke(i64 %r5177,i64 %r5179)
  store i64 %r5180, ptr %t5181
  %r5182 = load i64, ptr %t5145
  store i64 %r5182, ptr %t5183
  %r5184 = load i64, ptr %t5183
  store i64 8, ptr %t5185
  %r5186 = load i64, ptr %t5185
  %r5187 = call i64 @rt_st(i64 %r5186)
  store i64 %r5187, ptr %t5188
  store i64 1, ptr %t5189
  %r5190 = load i64, ptr %t5188
  %r5191 = load i64, ptr %t5189
  %r5192 = call i64 @rt_wsub(i64 %r5190, i64 %r5191, i64 7)
  store i64 %r5192, ptr %t5193
  %r5194 = load i64, ptr %t5193
  %r5195 = call i64 @rt_poke(i64 %r5184,i64 %r5194)
  store i64 %r5195, ptr %t5196
  store i64 8, ptr %t5197
  %r5198 = load i64, ptr %t5197
  %r5199 = load i64, ptr %t5030
  store i64 %r5199, ptr %t5200
  store i64 1, ptr %t5201
  %r5202 = load i64, ptr %t5200
  %r5203 = load i64, ptr %t5201
  %r5204 = call i64 @rt_wadd(i64 %r5202, i64 %r5203, i64 7)
  store i64 %r5204, ptr %t5205
  %r5206 = load i64, ptr %t5205
  %r5207 = call i64 @rt_set_st(i64 %r5198,i64 %r5206)
  store i64 %r5207, ptr %t5208
  store i64 9, ptr %t5209
  %r5210 = load i64, ptr %t5209
  store i64 9, ptr %t5211
  %r5212 = load i64, ptr %t5211
  %r5213 = call i64 @rt_st(i64 %r5212)
  store i64 %r5213, ptr %t5214
  store i64 1, ptr %t5215
  %r5216 = load i64, ptr %t5214
  %r5217 = load i64, ptr %t5215
  %r5218 = call i64 @rt_wsub(i64 %r5216, i64 %r5217, i64 7)
  store i64 %r5218, ptr %t5219
  %r5220 = load i64, ptr %t5219
  %r5221 = call i64 @rt_set_st(i64 %r5210,i64 %r5220)
  store i64 %r5221, ptr %t5222
  store i64 0, ptr %t5223
  %r5224 = load i64, ptr %t5223
  ret i64 %r5224
}
define i64 @rt_vec_len(i64 %a118) {
entry:
  %t5225 = alloca i64
  %t5227 = alloca i64
  %t5230 = alloca i64
  %t5233 = alloca i64
  store i64 %a118, ptr %t5225
  %r5226 = load i64, ptr %t5225
  store i64 %r5226, ptr %t5227
  %r5228 = load i64, ptr %t5227
  %r5229 = call i64 @rt_vec_obj(i64 %r5228)
  store i64 %r5229, ptr %t5230
  %r5231 = load i64, ptr %t5230
  %r5232 = call i64 @rt_peek(i64 %r5231)
  store i64 %r5232, ptr %t5233
  %r5234 = load i64, ptr %t5233
  ret i64 %r5234
}
define i64 @rt_vec_room(i64 %a119,i64 %a120) {
entry:
  %t5235 = alloca i64
  %t5236 = alloca i64
  %t5238 = alloca i64
  %t5240 = alloca i64
  %t5242 = alloca i64
  %t5245 = alloca i64
  %t5248 = alloca i64
  %t5253 = alloca i64
  %t5261 = alloca i64
  %t5263 = alloca i64
  %t5266 = alloca i64
  %t5269 = alloca i64
  %t5272 = alloca i64
  %t5274 = alloca i64
  %t5277 = alloca i64
  %t5279 = alloca i64
  %t5281 = alloca i64
  %t5283 = alloca i64
  %t5284 = alloca i64
  %t5288 = alloca i64
  %t5293 = alloca i64
  %t5301 = alloca i64
  %t5296 = alloca i64
  %t5303 = alloca i64
  %t5305 = alloca i64
  %t5308 = alloca i64
  %t5311 = alloca i64
  %t5313 = alloca i64
  %t5316 = alloca i64
  %t5319 = alloca i64
  %t5322 = alloca i64
  %t5323 = alloca i64
  %t5327 = alloca i64
  %t5330 = alloca i64
  %t5333 = alloca i64
  %t5335 = alloca i64
  %t5337 = alloca i64
  %t5340 = alloca i64
  %t5343 = alloca i64
  %t5346 = alloca i64
  %t5256 = alloca i64
  store i64 %a119, ptr %t5235
  store i64 %a120, ptr %t5236
  %r5237 = load i64, ptr %t5236
  store i64 %r5237, ptr %t5238
  %r5239 = load i64, ptr %t5235
  store i64 %r5239, ptr %t5240
  %r5241 = load i64, ptr %t5240
  store i64 1, ptr %t5242
  %r5243 = load i64, ptr %t5242
  %r5244 = call i64 @rt_at(i64 %r5241,i64 %r5243)
  store i64 %r5244, ptr %t5245
  %r5246 = load i64, ptr %t5245
  %r5247 = call i64 @rt_peek(i64 %r5246)
  store i64 %r5247, ptr %t5248
  %r5249 = load i64, ptr %t5238
  %r5250 = load i64, ptr %t5248
  %r5251 = icmp sgt i64 %r5249, %r5250
  %r5252 = zext i1 %r5251 to i64
  store i64 %r5252, ptr %t5253
  %r5254 = load i64, ptr %t5253
  %r5255 = icmp ne i64 %r5254, 0
  store i64 zeroinitializer, ptr %t5256
  br i1 %r5255, label %L5257, label %L5259
L5257:
  %r5260 = load i64, ptr %t5235
  store i64 %r5260, ptr %t5261
  %r5262 = load i64, ptr %t5261
  store i64 1, ptr %t5263
  %r5264 = load i64, ptr %t5263
  %r5265 = call i64 @rt_at(i64 %r5262,i64 %r5264)
  store i64 %r5265, ptr %t5266
  %r5267 = load i64, ptr %t5266
  %r5268 = call i64 @rt_peek(i64 %r5267)
  store i64 %r5268, ptr %t5269
  %r5270 = load i64, ptr %t5269
  %r5271 = load i64, ptr %t5236
  store i64 %r5271, ptr %t5272
  %r5273 = load i64, ptr %t5272
  store i64 8, ptr %t5274
  %r5275 = load i64, ptr %t5274
  %r5276 = call i64 @rt_grown_cap(i64 %r5270,i64 %r5273,i64 %r5275)
  store i64 %r5276, ptr %t5277
  %r5278 = load i64, ptr %t5277
  store i64 %r5278, ptr %t5279
  %r5280 = load i64, ptr %t5279
  store i64 %r5280, ptr %t5281
  %r5282 = call i64 @rt_max_word()
  store i64 %r5282, ptr %t5283
  store i64 8, ptr %t5284
  %r5285 = load i64, ptr %t5283
  %r5286 = load i64, ptr %t5284
  %r5287 = call i64 @rt_wquotient(i64 %r5285, i64 %r5286, i64 7)
  store i64 %r5287, ptr %t5288
  %r5289 = load i64, ptr %t5281
  %r5290 = load i64, ptr %t5288
  %r5291 = icmp sgt i64 %r5289, %r5290
  %r5292 = zext i1 %r5291 to i64
  store i64 %r5292, ptr %t5293
  %r5294 = load i64, ptr %t5293
  %r5295 = icmp ne i64 %r5294, 0
  store i64 zeroinitializer, ptr %t5296
  br i1 %r5295, label %L5297, label %L5299
L5297:
  %r5300 = call i64 @rt_sv_fail()
  store i64 %r5300, ptr %t5301
  store i64 0, ptr %t5296
  br label %L5299
L5299:
  %r5302 = load i64, ptr %t5235
  store i64 %r5302, ptr %t5303
  %r5304 = load i64, ptr %t5303
  store i64 2, ptr %t5305
  %r5306 = load i64, ptr %t5305
  %r5307 = call i64 @rt_at(i64 %r5304,i64 %r5306)
  store i64 %r5307, ptr %t5308
  %r5309 = load i64, ptr %t5308
  %r5310 = load i64, ptr %t5235
  store i64 %r5310, ptr %t5311
  %r5312 = load i64, ptr %t5311
  store i64 2, ptr %t5313
  %r5314 = load i64, ptr %t5313
  %r5315 = call i64 @rt_at(i64 %r5312,i64 %r5314)
  store i64 %r5315, ptr %t5316
  %r5317 = load i64, ptr %t5316
  %r5318 = call i64 @rt_peek(i64 %r5317)
  store i64 %r5318, ptr %t5319
  %r5320 = load i64, ptr %t5319
  %r5321 = load i64, ptr %t5279
  store i64 %r5321, ptr %t5322
  store i64 8, ptr %t5323
  %r5324 = load i64, ptr %t5322
  %r5325 = load i64, ptr %t5323
  %r5326 = call i64 @rt_wmul(i64 %r5324, i64 %r5325, i64 7)
  store i64 %r5326, ptr %t5327
  %r5328 = load i64, ptr %t5327
  %r5329 = call i64 @rt_resize(i64 %r5320,i64 %r5328)
  store i64 %r5329, ptr %t5330
  %r5331 = load i64, ptr %t5330
  %r5332 = call i64 @rt_poke(i64 %r5309,i64 %r5331)
  store i64 %r5332, ptr %t5333
  %r5334 = load i64, ptr %t5235
  store i64 %r5334, ptr %t5335
  %r5336 = load i64, ptr %t5335
  store i64 1, ptr %t5337
  %r5338 = load i64, ptr %t5337
  %r5339 = call i64 @rt_at(i64 %r5336,i64 %r5338)
  store i64 %r5339, ptr %t5340
  %r5341 = load i64, ptr %t5340
  %r5342 = load i64, ptr %t5279
  store i64 %r5342, ptr %t5343
  %r5344 = load i64, ptr %t5343
  %r5345 = call i64 @rt_poke(i64 %r5341,i64 %r5344)
  store i64 %r5345, ptr %t5346
  store i64 0, ptr %t5256
  br label %L5259
L5259:
  %r5347 = load i64, ptr %t5256
  ret i64 %r5347
}
define i64 @rt_vec_push(i64 %a121,i64 %a122) {
entry:
  %t5348 = alloca i64
  %t5349 = alloca i64
  %t5351 = alloca i64
  %t5354 = alloca i64
  %t5356 = alloca i64
  %t5358 = alloca i64
  %t5361 = alloca i64
  %t5363 = alloca i64
  %t5365 = alloca i64
  %t5368 = alloca i64
  %t5369 = alloca i64
  %t5373 = alloca i64
  %t5376 = alloca i64
  %t5378 = alloca i64
  %t5380 = alloca i64
  %t5383 = alloca i64
  %t5386 = alloca i64
  %t5389 = alloca i64
  %t5392 = alloca i64
  %t5395 = alloca i64
  %t5398 = alloca i64
  %t5400 = alloca i64
  %t5403 = alloca i64
  %t5404 = alloca i64
  %t5408 = alloca i64
  %t5411 = alloca i64
  %t5412 = alloca i64
  store i64 %a121, ptr %t5348
  store i64 %a122, ptr %t5349
  %r5350 = load i64, ptr %t5348
  store i64 %r5350, ptr %t5351
  %r5352 = load i64, ptr %t5351
  %r5353 = call i64 @rt_vec_obj(i64 %r5352)
  store i64 %r5353, ptr %t5354
  %r5355 = load i64, ptr %t5354
  store i64 %r5355, ptr %t5356
  %r5357 = load i64, ptr %t5356
  store i64 %r5357, ptr %t5358
  %r5359 = load i64, ptr %t5358
  %r5360 = call i64 @rt_peek(i64 %r5359)
  store i64 %r5360, ptr %t5361
  %r5362 = load i64, ptr %t5361
  store i64 %r5362, ptr %t5363
  %r5364 = load i64, ptr %t5356
  store i64 %r5364, ptr %t5365
  %r5366 = load i64, ptr %t5365
  %r5367 = load i64, ptr %t5363
  store i64 %r5367, ptr %t5368
  store i64 1, ptr %t5369
  %r5370 = load i64, ptr %t5368
  %r5371 = load i64, ptr %t5369
  %r5372 = call i64 @rt_wadd(i64 %r5370, i64 %r5371, i64 7)
  store i64 %r5372, ptr %t5373
  %r5374 = load i64, ptr %t5373
  %r5375 = call i64 @rt_vec_room(i64 %r5366,i64 %r5374)
  store i64 %r5375, ptr %t5376
  %r5377 = load i64, ptr %t5356
  store i64 %r5377, ptr %t5378
  %r5379 = load i64, ptr %t5378
  store i64 2, ptr %t5380
  %r5381 = load i64, ptr %t5380
  %r5382 = call i64 @rt_at(i64 %r5379,i64 %r5381)
  store i64 %r5382, ptr %t5383
  %r5384 = load i64, ptr %t5383
  %r5385 = call i64 @rt_peek(i64 %r5384)
  store i64 %r5385, ptr %t5386
  %r5387 = load i64, ptr %t5386
  %r5388 = load i64, ptr %t5363
  store i64 %r5388, ptr %t5389
  %r5390 = load i64, ptr %t5389
  %r5391 = call i64 @rt_at(i64 %r5387,i64 %r5390)
  store i64 %r5391, ptr %t5392
  %r5393 = load i64, ptr %t5392
  %r5394 = load i64, ptr %t5349
  store i64 %r5394, ptr %t5395
  %r5396 = load i64, ptr %t5395
  %r5397 = call i64 @rt_poke(i64 %r5393,i64 %r5396)
  store i64 %r5397, ptr %t5398
  %r5399 = load i64, ptr %t5356
  store i64 %r5399, ptr %t5400
  %r5401 = load i64, ptr %t5400
  %r5402 = load i64, ptr %t5363
  store i64 %r5402, ptr %t5403
  store i64 1, ptr %t5404
  %r5405 = load i64, ptr %t5403
  %r5406 = load i64, ptr %t5404
  %r5407 = call i64 @rt_wadd(i64 %r5405, i64 %r5406, i64 7)
  store i64 %r5407, ptr %t5408
  %r5409 = load i64, ptr %t5408
  %r5410 = call i64 @rt_poke(i64 %r5401,i64 %r5409)
  store i64 %r5410, ptr %t5411
  store i64 0, ptr %t5412
  %r5413 = load i64, ptr %t5412
  ret i64 %r5413
}
define i64 @rt_oob(i64 %a123) {
entry:
  %t5414 = alloca i64
  %t5416 = alloca i64
  %t5418 = alloca i64
  %t5420 = alloca i64
  %t5423 = alloca i64
  %t5425 = alloca i64
  store i64 %a123, ptr %t5414
  %r5415 = call i64 @rt_m_prefix()
  store i64 %r5415, ptr %t5416
  %r5417 = call i64 @rt_m_oob()
  store i64 %r5417, ptr %t5418
  %r5419 = load i64, ptr %t5414
  store i64 %r5419, ptr %t5420
  %r5421 = load i64, ptr %t5420
  %r5422 = call i64 @rt_err_int(i64 %r5421)
  store i64 %r5422, ptr %t5423
  %r5424 = call i64 @rt_die()
  store i64 %r5424, ptr %t5425
  %r5426 = load i64, ptr %t5425
  ret i64 %r5426
}
define i64 @rt_vec_get(i64 %a124,i64 %a125) {
entry:
  %t5427 = alloca i64
  %t5428 = alloca i64
  %t5430 = alloca i64
  %t5433 = alloca i64
  %t5435 = alloca i64
  %t5437 = alloca i64
  %t5438 = alloca i64
  %t5443 = alloca i64
  %t5445 = alloca i64
  %t5451 = alloca i64
  %t5453 = alloca i64
  %t5456 = alloca i64
  %t5461 = alloca i64
  %t5470 = alloca i64
  %t5473 = alloca i64
  %t5476 = alloca i64
  %t5465 = alloca i64
  %t5478 = alloca i64
  %t5480 = alloca i64
  %t5483 = alloca i64
  %t5486 = alloca i64
  %t5489 = alloca i64
  %t5492 = alloca i64
  %t5495 = alloca i64
  store i64 %a124, ptr %t5427
  store i64 %a125, ptr %t5428
  %r5429 = load i64, ptr %t5427
  store i64 %r5429, ptr %t5430
  %r5431 = load i64, ptr %t5430
  %r5432 = call i64 @rt_vec_obj(i64 %r5431)
  store i64 %r5432, ptr %t5433
  %r5434 = load i64, ptr %t5433
  store i64 %r5434, ptr %t5435
  %r5436 = load i64, ptr %t5428
  store i64 %r5436, ptr %t5437
  store i64 0, ptr %t5438
  %r5439 = load i64, ptr %t5437
  %r5440 = load i64, ptr %t5438
  %r5441 = icmp slt i64 %r5439, %r5440
  %r5442 = zext i1 %r5441 to i64
  store i64 %r5442, ptr %t5443
  %r5444 = load i64, ptr %t5443
  store i64 %r5444, ptr %t5445
  %r5446 = load i64, ptr %t5445
  %r5447 = icmp ne i64 %r5446, 0
  br i1 %r5447, label %L5449, label %L5448
L5448:
  %r5450 = load i64, ptr %t5428
  store i64 %r5450, ptr %t5451
  %r5452 = load i64, ptr %t5435
  store i64 %r5452, ptr %t5453
  %r5454 = load i64, ptr %t5453
  %r5455 = call i64 @rt_peek(i64 %r5454)
  store i64 %r5455, ptr %t5456
  %r5457 = load i64, ptr %t5451
  %r5458 = load i64, ptr %t5456
  %r5459 = icmp sge i64 %r5457, %r5458
  %r5460 = zext i1 %r5459 to i64
  store i64 %r5460, ptr %t5461
  %r5462 = load i64, ptr %t5461
  store i64 %r5462, ptr %t5445
  br label %L5449
L5449:
  %r5463 = load i64, ptr %t5445
  %r5464 = icmp ne i64 %r5463, 0
  store i64 zeroinitializer, ptr %t5465
  br i1 %r5464, label %L5466, label %L5468
L5466:
  %r5469 = load i64, ptr %t5435
  store i64 %r5469, ptr %t5470
  %r5471 = load i64, ptr %t5470
  %r5472 = call i64 @rt_peek(i64 %r5471)
  store i64 %r5472, ptr %t5473
  %r5474 = load i64, ptr %t5473
  %r5475 = call i64 @rt_oob(i64 %r5474)
  store i64 %r5475, ptr %t5476
  store i64 0, ptr %t5465
  br label %L5468
L5468:
  %r5477 = load i64, ptr %t5435
  store i64 %r5477, ptr %t5478
  %r5479 = load i64, ptr %t5478
  store i64 2, ptr %t5480
  %r5481 = load i64, ptr %t5480
  %r5482 = call i64 @rt_at(i64 %r5479,i64 %r5481)
  store i64 %r5482, ptr %t5483
  %r5484 = load i64, ptr %t5483
  %r5485 = call i64 @rt_peek(i64 %r5484)
  store i64 %r5485, ptr %t5486
  %r5487 = load i64, ptr %t5486
  %r5488 = load i64, ptr %t5428
  store i64 %r5488, ptr %t5489
  %r5490 = load i64, ptr %t5489
  %r5491 = call i64 @rt_at(i64 %r5487,i64 %r5490)
  store i64 %r5491, ptr %t5492
  %r5493 = load i64, ptr %t5492
  %r5494 = call i64 @rt_peek(i64 %r5493)
  store i64 %r5494, ptr %t5495
  %r5496 = load i64, ptr %t5495
  ret i64 %r5496
}
define i64 @rt_vec_set(i64 %a126,i64 %a127,i64 %a128) {
entry:
  %t5497 = alloca i64
  %t5498 = alloca i64
  %t5499 = alloca i64
  %t5501 = alloca i64
  %t5504 = alloca i64
  %t5506 = alloca i64
  %t5508 = alloca i64
  %t5509 = alloca i64
  %t5514 = alloca i64
  %t5516 = alloca i64
  %t5522 = alloca i64
  %t5524 = alloca i64
  %t5527 = alloca i64
  %t5532 = alloca i64
  %t5541 = alloca i64
  %t5544 = alloca i64
  %t5547 = alloca i64
  %t5536 = alloca i64
  %t5549 = alloca i64
  %t5551 = alloca i64
  %t5554 = alloca i64
  %t5557 = alloca i64
  %t5560 = alloca i64
  %t5563 = alloca i64
  %t5566 = alloca i64
  %t5569 = alloca i64
  %t5570 = alloca i64
  store i64 %a126, ptr %t5497
  store i64 %a127, ptr %t5498
  store i64 %a128, ptr %t5499
  %r5500 = load i64, ptr %t5497
  store i64 %r5500, ptr %t5501
  %r5502 = load i64, ptr %t5501
  %r5503 = call i64 @rt_vec_obj(i64 %r5502)
  store i64 %r5503, ptr %t5504
  %r5505 = load i64, ptr %t5504
  store i64 %r5505, ptr %t5506
  %r5507 = load i64, ptr %t5498
  store i64 %r5507, ptr %t5508
  store i64 0, ptr %t5509
  %r5510 = load i64, ptr %t5508
  %r5511 = load i64, ptr %t5509
  %r5512 = icmp slt i64 %r5510, %r5511
  %r5513 = zext i1 %r5512 to i64
  store i64 %r5513, ptr %t5514
  %r5515 = load i64, ptr %t5514
  store i64 %r5515, ptr %t5516
  %r5517 = load i64, ptr %t5516
  %r5518 = icmp ne i64 %r5517, 0
  br i1 %r5518, label %L5520, label %L5519
L5519:
  %r5521 = load i64, ptr %t5498
  store i64 %r5521, ptr %t5522
  %r5523 = load i64, ptr %t5506
  store i64 %r5523, ptr %t5524
  %r5525 = load i64, ptr %t5524
  %r5526 = call i64 @rt_peek(i64 %r5525)
  store i64 %r5526, ptr %t5527
  %r5528 = load i64, ptr %t5522
  %r5529 = load i64, ptr %t5527
  %r5530 = icmp sge i64 %r5528, %r5529
  %r5531 = zext i1 %r5530 to i64
  store i64 %r5531, ptr %t5532
  %r5533 = load i64, ptr %t5532
  store i64 %r5533, ptr %t5516
  br label %L5520
L5520:
  %r5534 = load i64, ptr %t5516
  %r5535 = icmp ne i64 %r5534, 0
  store i64 zeroinitializer, ptr %t5536
  br i1 %r5535, label %L5537, label %L5539
L5537:
  %r5540 = load i64, ptr %t5506
  store i64 %r5540, ptr %t5541
  %r5542 = load i64, ptr %t5541
  %r5543 = call i64 @rt_peek(i64 %r5542)
  store i64 %r5543, ptr %t5544
  %r5545 = load i64, ptr %t5544
  %r5546 = call i64 @rt_oob(i64 %r5545)
  store i64 %r5546, ptr %t5547
  store i64 0, ptr %t5536
  br label %L5539
L5539:
  %r5548 = load i64, ptr %t5506
  store i64 %r5548, ptr %t5549
  %r5550 = load i64, ptr %t5549
  store i64 2, ptr %t5551
  %r5552 = load i64, ptr %t5551
  %r5553 = call i64 @rt_at(i64 %r5550,i64 %r5552)
  store i64 %r5553, ptr %t5554
  %r5555 = load i64, ptr %t5554
  %r5556 = call i64 @rt_peek(i64 %r5555)
  store i64 %r5556, ptr %t5557
  %r5558 = load i64, ptr %t5557
  %r5559 = load i64, ptr %t5498
  store i64 %r5559, ptr %t5560
  %r5561 = load i64, ptr %t5560
  %r5562 = call i64 @rt_at(i64 %r5558,i64 %r5561)
  store i64 %r5562, ptr %t5563
  %r5564 = load i64, ptr %t5563
  %r5565 = load i64, ptr %t5499
  store i64 %r5565, ptr %t5566
  %r5567 = load i64, ptr %t5566
  %r5568 = call i64 @rt_poke(i64 %r5564,i64 %r5567)
  store i64 %r5568, ptr %t5569
  store i64 0, ptr %t5570
  %r5571 = load i64, ptr %t5570
  ret i64 %r5571
}
define i64 @rt_vec_pushk(i64 %a129,i64 %a130,i64 %a131) {
entry:
  %t5572 = alloca i64
  %t5573 = alloca i64
  %t5574 = alloca i64
  %t5576 = alloca i64
  %t5579 = alloca i64
  %t5581 = alloca i64
  %t5584 = alloca i64
  %t5587 = alloca i64
  %t5590 = alloca i64
  %t5592 = alloca i64
  %t5595 = alloca i64
  %t5598 = alloca i64
  store i64 %a129, ptr %t5572
  store i64 %a130, ptr %t5573
  store i64 %a131, ptr %t5574
  %r5575 = load i64, ptr %t5572
  store i64 %r5575, ptr %t5576
  %r5577 = load i64, ptr %t5576
  %r5578 = call i64 @rt_vec_obj(i64 %r5577)
  store i64 %r5578, ptr %t5579
  %r5580 = load i64, ptr %t5579
  store i64 3, ptr %t5581
  %r5582 = load i64, ptr %t5581
  %r5583 = call i64 @rt_at(i64 %r5580,i64 %r5582)
  store i64 %r5583, ptr %t5584
  %r5585 = load i64, ptr %t5584
  %r5586 = load i64, ptr %t5574
  store i64 %r5586, ptr %t5587
  %r5588 = load i64, ptr %t5587
  %r5589 = call i64 @rt_poke(i64 %r5585,i64 %r5588)
  store i64 %r5589, ptr %t5590
  %r5591 = load i64, ptr %t5572
  store i64 %r5591, ptr %t5592
  %r5593 = load i64, ptr %t5592
  %r5594 = load i64, ptr %t5573
  store i64 %r5594, ptr %t5595
  %r5596 = load i64, ptr %t5595
  %r5597 = call i64 @rt_vec_push(i64 %r5593,i64 %r5596)
  store i64 %r5597, ptr %t5598
  %r5599 = load i64, ptr %t5598
  ret i64 %r5599
}
define i64 @rt_vec_set_own(i64 %a132,i64 %a133,i64 %a134,i64 %a135) {
entry:
  %t5600 = alloca i64
  %t5601 = alloca i64
  %t5602 = alloca i64
  %t5603 = alloca i64
  %t5605 = alloca i64
  %t5608 = alloca i64
  %t5610 = alloca i64
  %t5612 = alloca i64
  %t5613 = alloca i64
  %t5618 = alloca i64
  %t5620 = alloca i64
  %t5626 = alloca i64
  %t5628 = alloca i64
  %t5631 = alloca i64
  %t5636 = alloca i64
  %t5645 = alloca i64
  %t5648 = alloca i64
  %t5651 = alloca i64
  %t5640 = alloca i64
  %t5653 = alloca i64
  %t5655 = alloca i64
  %t5658 = alloca i64
  %t5661 = alloca i64
  %t5664 = alloca i64
  %t5666 = alloca i64
  %t5668 = alloca i64
  %t5671 = alloca i64
  %t5674 = alloca i64
  %t5677 = alloca i64
  %t5680 = alloca i64
  %t5682 = alloca i64
  %t5684 = alloca i64
  %t5687 = alloca i64
  %t5695 = alloca i64
  %t5698 = alloca i64
  %t5701 = alloca i64
  %t5703 = alloca i64
  %t5706 = alloca i64
  %t5709 = alloca i64
  %t5712 = alloca i64
  %t5690 = alloca i64
  %t5713 = alloca i64
  store i64 %a132, ptr %t5600
  store i64 %a133, ptr %t5601
  store i64 %a134, ptr %t5602
  store i64 %a135, ptr %t5603
  %r5604 = load i64, ptr %t5600
  store i64 %r5604, ptr %t5605
  %r5606 = load i64, ptr %t5605
  %r5607 = call i64 @rt_vec_obj(i64 %r5606)
  store i64 %r5607, ptr %t5608
  %r5609 = load i64, ptr %t5608
  store i64 %r5609, ptr %t5610
  %r5611 = load i64, ptr %t5601
  store i64 %r5611, ptr %t5612
  store i64 0, ptr %t5613
  %r5614 = load i64, ptr %t5612
  %r5615 = load i64, ptr %t5613
  %r5616 = icmp slt i64 %r5614, %r5615
  %r5617 = zext i1 %r5616 to i64
  store i64 %r5617, ptr %t5618
  %r5619 = load i64, ptr %t5618
  store i64 %r5619, ptr %t5620
  %r5621 = load i64, ptr %t5620
  %r5622 = icmp ne i64 %r5621, 0
  br i1 %r5622, label %L5624, label %L5623
L5623:
  %r5625 = load i64, ptr %t5601
  store i64 %r5625, ptr %t5626
  %r5627 = load i64, ptr %t5610
  store i64 %r5627, ptr %t5628
  %r5629 = load i64, ptr %t5628
  %r5630 = call i64 @rt_peek(i64 %r5629)
  store i64 %r5630, ptr %t5631
  %r5632 = load i64, ptr %t5626
  %r5633 = load i64, ptr %t5631
  %r5634 = icmp sge i64 %r5632, %r5633
  %r5635 = zext i1 %r5634 to i64
  store i64 %r5635, ptr %t5636
  %r5637 = load i64, ptr %t5636
  store i64 %r5637, ptr %t5620
  br label %L5624
L5624:
  %r5638 = load i64, ptr %t5620
  %r5639 = icmp ne i64 %r5638, 0
  store i64 zeroinitializer, ptr %t5640
  br i1 %r5639, label %L5641, label %L5643
L5641:
  %r5644 = load i64, ptr %t5610
  store i64 %r5644, ptr %t5645
  %r5646 = load i64, ptr %t5645
  %r5647 = call i64 @rt_peek(i64 %r5646)
  store i64 %r5647, ptr %t5648
  %r5649 = load i64, ptr %t5648
  %r5650 = call i64 @rt_oob(i64 %r5649)
  store i64 %r5650, ptr %t5651
  store i64 0, ptr %t5640
  br label %L5643
L5643:
  %r5652 = load i64, ptr %t5610
  store i64 %r5652, ptr %t5653
  %r5654 = load i64, ptr %t5653
  store i64 3, ptr %t5655
  %r5656 = load i64, ptr %t5655
  %r5657 = call i64 @rt_at(i64 %r5654,i64 %r5656)
  store i64 %r5657, ptr %t5658
  %r5659 = load i64, ptr %t5658
  %r5660 = load i64, ptr %t5603
  store i64 %r5660, ptr %t5661
  %r5662 = load i64, ptr %t5661
  %r5663 = call i64 @rt_poke(i64 %r5659,i64 %r5662)
  store i64 %r5663, ptr %t5664
  %r5665 = load i64, ptr %t5610
  store i64 %r5665, ptr %t5666
  %r5667 = load i64, ptr %t5666
  store i64 2, ptr %t5668
  %r5669 = load i64, ptr %t5668
  %r5670 = call i64 @rt_at(i64 %r5667,i64 %r5669)
  store i64 %r5670, ptr %t5671
  %r5672 = load i64, ptr %t5671
  %r5673 = call i64 @rt_peek(i64 %r5672)
  store i64 %r5673, ptr %t5674
  %r5675 = load i64, ptr %t5674
  %r5676 = load i64, ptr %t5601
  store i64 %r5676, ptr %t5677
  %r5678 = load i64, ptr %t5677
  %r5679 = call i64 @rt_at(i64 %r5675,i64 %r5678)
  store i64 %r5679, ptr %t5680
  %r5681 = load i64, ptr %t5680
  store i64 %r5681, ptr %t5682
  %r5683 = load i64, ptr %t5603
  store i64 %r5683, ptr %t5684
  %r5685 = load i64, ptr %t5684
  %r5686 = call i64 @rt_plain(i64 %r5685)
  store i64 %r5686, ptr %t5687
  %r5688 = load i64, ptr %t5687
  %r5689 = icmp ne i64 %r5688, 0
  store i64 zeroinitializer, ptr %t5690
  br i1 %r5689, label %L5691, label %L5692
L5691:
  %r5694 = load i64, ptr %t5682
  store i64 %r5694, ptr %t5695
  %r5696 = load i64, ptr %t5695
  %r5697 = load i64, ptr %t5602
  store i64 %r5697, ptr %t5698
  %r5699 = load i64, ptr %t5698
  %r5700 = call i64 @rt_poke(i64 %r5696,i64 %r5699)
  store i64 %r5700, ptr %t5701
  store i64 0, ptr %t5690
  br label %L5693
L5692:
  %r5702 = load i64, ptr %t5682
  store i64 %r5702, ptr %t5703
  %r5704 = load i64, ptr %t5703
  %r5705 = load i64, ptr %t5602
  store i64 %r5705, ptr %t5706
  %r5707 = load i64, ptr %t5706
  %r5708 = load i64, ptr %t5603
  store i64 %r5708, ptr %t5709
  %r5710 = load i64, ptr %t5709
  %r5711 = call i64 @rt_vec_replace(i64 %r5704,i64 %r5707,i64 %r5710)
  store i64 %r5711, ptr %t5712
  store i64 0, ptr %t5690
  br label %L5693
L5693:
  store i64 0, ptr %t5713
  %r5714 = load i64, ptr %t5713
  ret i64 %r5714
}
define i64 @rt_vec_replace(i64 %a136,i64 %a137,i64 %a138) {
entry:
  %t5715 = alloca i64
  %t5716 = alloca i64
  %t5717 = alloca i64
  %t5719 = alloca i64
  %t5722 = alloca i64
  %t5724 = alloca i64
  %t5726 = alloca i64
  %t5729 = alloca i64
  %t5732 = alloca i64
  %t5734 = alloca i64
  %t5737 = alloca i64
  %t5740 = alloca i64
  store i64 %a136, ptr %t5715
  store i64 %a137, ptr %t5716
  store i64 %a138, ptr %t5717
  %r5718 = load i64, ptr %t5715
  store i64 %r5718, ptr %t5719
  %r5720 = load i64, ptr %t5719
  %r5721 = call i64 @rt_peek(i64 %r5720)
  store i64 %r5721, ptr %t5722
  %r5723 = load i64, ptr %t5722
  store i64 %r5723, ptr %t5724
  %r5725 = load i64, ptr %t5715
  store i64 %r5725, ptr %t5726
  %r5727 = load i64, ptr %t5726
  %r5728 = load i64, ptr %t5716
  store i64 %r5728, ptr %t5729
  %r5730 = load i64, ptr %t5729
  %r5731 = call i64 @rt_poke(i64 %r5727,i64 %r5730)
  store i64 %r5731, ptr %t5732
  %r5733 = load i64, ptr %t5717
  store i64 %r5733, ptr %t5734
  %r5735 = load i64, ptr %t5734
  %r5736 = load i64, ptr %t5724
  store i64 %r5736, ptr %t5737
  %r5738 = load i64, ptr %t5737
  %r5739 = call i64 @rt_vec_drop_elem(i64 %r5735,i64 %r5738)
  store i64 %r5739, ptr %t5740
  ret i64 0
}
define i64 @rt_vec_repeat(i64 %a139,i64 %a140,i64 %a141,i64 %a142) {
entry:
  %t5741 = alloca i64
  %t5742 = alloca i64
  %t5743 = alloca i64
  %t5744 = alloca i64
  %t5746 = alloca i64
  %t5747 = alloca i64
  %t5752 = alloca i64
  %t5760 = alloca i64
  %t5763 = alloca i64
  %t5766 = alloca i64
  %t5767 = alloca i64
  %t5755 = alloca i64
  %t5771 = alloca i64
  %t5774 = alloca i64
  %t5782 = alloca i64
  %t5785 = alloca i64
  %t5787 = alloca i64
  %t5789 = alloca i64
  %t5792 = alloca i64
  %t5794 = alloca i64
  %t5796 = alloca i64
  %t5798 = alloca i64
  %t5799 = alloca i64
  %t5803 = alloca i64
  %t5805 = alloca i64
  %t5809 = alloca i64
  %t5814 = alloca i64
  %t5822 = alloca i64
  %t5817 = alloca i64
  %t5824 = alloca i64
  %t5826 = alloca i64
  %t5830 = alloca i64
  %t5832 = alloca i64
  %t5834 = alloca i64
  %t5837 = alloca i64
  %t5840 = alloca i64
  %t5842 = alloca i64
  %t5844 = alloca i64
  %t5847 = alloca i64
  %t5850 = alloca i64
  %t5853 = alloca i64
  %t5855 = alloca i64
  %t5857 = alloca i64
  %t5860 = alloca i64
  %t5863 = alloca i64
  %t5866 = alloca i64
  %t5869 = alloca i64
  %t5871 = alloca i64
  %t5873 = alloca i64
  %t5876 = alloca i64
  %t5879 = alloca i64
  %t5880 = alloca i64
  %t5882 = alloca i64
  %t5887 = alloca i64
  %t5889 = alloca i64
  %t5894 = alloca i64
  %t5898 = alloca i64
  %t5900 = alloca i64
  %t5902 = alloca i64
  %t5904 = alloca i64
  %t5906 = alloca i64
  %t5910 = alloca i64
  %t5915 = alloca i64
  %t5923 = alloca i64
  %t5925 = alloca i64
  %t5929 = alloca i64
  %t5918 = alloca i64
  %t5932 = alloca i64
  %t5935 = alloca i64
  %t5938 = alloca i64
  %t5941 = alloca i64
  %t5944 = alloca i64
  %t5945 = alloca i64
  %t5949 = alloca i64
  %t5955 = alloca i64
  %t5957 = alloca i64
  %t5961 = alloca i64
  %t5964 = alloca i64
  %t5967 = alloca i64
  %t5970 = alloca i64
  %t5971 = alloca i64
  %t5777 = alloca i64
  %t5975 = alloca i64
  %t5978 = alloca i64
  %t5981 = alloca i64
  %t5984 = alloca i64
  %t5985 = alloca i64
  %t5987 = alloca i64
  %t5992 = alloca i64
  %t5994 = alloca i64
  %t5999 = alloca i64
  %t6003 = alloca i64
  %t6006 = alloca i64
  %t6009 = alloca i64
  %t6012 = alloca i64
  %t6015 = alloca i64
  %t6016 = alloca i64
  %t6020 = alloca i64
  %t6022 = alloca i64
  store i64 %a139, ptr %t5741
  store i64 %a140, ptr %t5742
  store i64 %a141, ptr %t5743
  store i64 %a142, ptr %t5744
  %r5745 = load i64, ptr %t5744
  store i64 %r5745, ptr %t5746
  store i64 0, ptr %t5747
  %r5748 = load i64, ptr %t5746
  %r5749 = load i64, ptr %t5747
  %r5750 = icmp sle i64 %r5748, %r5749
  %r5751 = zext i1 %r5750 to i64
  store i64 %r5751, ptr %t5752
  %r5753 = load i64, ptr %t5752
  %r5754 = icmp ne i64 %r5753, 0
  store i64 zeroinitializer, ptr %t5755
  br i1 %r5754, label %L5756, label %L5758
L5756:
  %r5759 = load i64, ptr %t5743
  store i64 %r5759, ptr %t5760
  %r5761 = load i64, ptr %t5760
  %r5762 = load i64, ptr %t5742
  store i64 %r5762, ptr %t5763
  %r5764 = load i64, ptr %t5763
  %r5765 = call i64 @rt_vec_drop_elem(i64 %r5761,i64 %r5764)
  store i64 %r5765, ptr %t5766
  store i64 0, ptr %t5767
  %r5768 = load i64, ptr %t5767
  ret i64 %r5768
L5769:
  store i64 0, ptr %t5755
  br label %L5758
L5758:
  %r5770 = load i64, ptr %t5743
  store i64 %r5770, ptr %t5771
  %r5772 = load i64, ptr %t5771
  %r5773 = call i64 @rt_plain(i64 %r5772)
  store i64 %r5773, ptr %t5774
  %r5775 = load i64, ptr %t5774
  %r5776 = icmp ne i64 %r5775, 0
  store i64 zeroinitializer, ptr %t5777
  br i1 %r5776, label %L5778, label %L5780
L5778:
  %r5781 = load i64, ptr %t5741
  store i64 %r5781, ptr %t5782
  %r5783 = load i64, ptr %t5782
  %r5784 = call i64 @rt_vec_obj(i64 %r5783)
  store i64 %r5784, ptr %t5785
  %r5786 = load i64, ptr %t5785
  store i64 %r5786, ptr %t5787
  %r5788 = load i64, ptr %t5787
  store i64 %r5788, ptr %t5789
  %r5790 = load i64, ptr %t5789
  %r5791 = call i64 @rt_peek(i64 %r5790)
  store i64 %r5791, ptr %t5792
  %r5793 = load i64, ptr %t5792
  store i64 %r5793, ptr %t5794
  %r5795 = load i64, ptr %t5744
  store i64 %r5795, ptr %t5796
  %r5797 = call i64 @rt_max_word()
  store i64 %r5797, ptr %t5798
  store i64 8, ptr %t5799
  %r5800 = load i64, ptr %t5798
  %r5801 = load i64, ptr %t5799
  %r5802 = call i64 @rt_wquotient(i64 %r5800, i64 %r5801, i64 7)
  store i64 %r5802, ptr %t5803
  %r5804 = load i64, ptr %t5794
  store i64 %r5804, ptr %t5805
  %r5806 = load i64, ptr %t5803
  %r5807 = load i64, ptr %t5805
  %r5808 = call i64 @rt_wsub(i64 %r5806, i64 %r5807, i64 7)
  store i64 %r5808, ptr %t5809
  %r5810 = load i64, ptr %t5796
  %r5811 = load i64, ptr %t5809
  %r5812 = icmp sgt i64 %r5810, %r5811
  %r5813 = zext i1 %r5812 to i64
  store i64 %r5813, ptr %t5814
  %r5815 = load i64, ptr %t5814
  %r5816 = icmp ne i64 %r5815, 0
  store i64 zeroinitializer, ptr %t5817
  br i1 %r5816, label %L5818, label %L5820
L5818:
  %r5821 = call i64 @rt_sv_fail()
  store i64 %r5821, ptr %t5822
  store i64 0, ptr %t5817
  br label %L5820
L5820:
  %r5823 = load i64, ptr %t5794
  store i64 %r5823, ptr %t5824
  %r5825 = load i64, ptr %t5744
  store i64 %r5825, ptr %t5826
  %r5827 = load i64, ptr %t5824
  %r5828 = load i64, ptr %t5826
  %r5829 = call i64 @rt_wadd(i64 %r5827, i64 %r5828, i64 7)
  store i64 %r5829, ptr %t5830
  %r5831 = load i64, ptr %t5830
  store i64 %r5831, ptr %t5832
  %r5833 = load i64, ptr %t5787
  store i64 %r5833, ptr %t5834
  %r5835 = load i64, ptr %t5834
  %r5836 = load i64, ptr %t5832
  store i64 %r5836, ptr %t5837
  %r5838 = load i64, ptr %t5837
  %r5839 = call i64 @rt_vec_room(i64 %r5835,i64 %r5838)
  store i64 %r5839, ptr %t5840
  %r5841 = load i64, ptr %t5787
  store i64 %r5841, ptr %t5842
  %r5843 = load i64, ptr %t5842
  store i64 3, ptr %t5844
  %r5845 = load i64, ptr %t5844
  %r5846 = call i64 @rt_at(i64 %r5843,i64 %r5845)
  store i64 %r5846, ptr %t5847
  %r5848 = load i64, ptr %t5847
  %r5849 = load i64, ptr %t5743
  store i64 %r5849, ptr %t5850
  %r5851 = load i64, ptr %t5850
  %r5852 = call i64 @rt_poke(i64 %r5848,i64 %r5851)
  store i64 %r5852, ptr %t5853
  %r5854 = load i64, ptr %t5787
  store i64 %r5854, ptr %t5855
  %r5856 = load i64, ptr %t5855
  store i64 2, ptr %t5857
  %r5858 = load i64, ptr %t5857
  %r5859 = call i64 @rt_at(i64 %r5856,i64 %r5858)
  store i64 %r5859, ptr %t5860
  %r5861 = load i64, ptr %t5860
  %r5862 = call i64 @rt_peek(i64 %r5861)
  store i64 %r5862, ptr %t5863
  %r5864 = load i64, ptr %t5863
  %r5865 = load i64, ptr %t5794
  store i64 %r5865, ptr %t5866
  %r5867 = load i64, ptr %t5866
  %r5868 = call i64 @rt_at(i64 %r5864,i64 %r5867)
  store i64 %r5868, ptr %t5869
  %r5870 = load i64, ptr %t5869
  store i64 %r5870, ptr %t5871
  %r5872 = load i64, ptr %t5871
  store i64 %r5872, ptr %t5873
  %r5874 = load i64, ptr %t5873
  %r5875 = load i64, ptr %t5742
  store i64 %r5875, ptr %t5876
  %r5877 = load i64, ptr %t5876
  %r5878 = call i64 @rt_poke(i64 %r5874,i64 %r5877)
  store i64 %r5878, ptr %t5879
  store i64 1, ptr %t5880
  %r5881 = load i64, ptr %t5880
  store i64 %r5881, ptr %t5882
  br label %L5883
L5883:
  %r5886 = load i64, ptr %t5882
  store i64 %r5886, ptr %t5887
  %r5888 = load i64, ptr %t5744
  store i64 %r5888, ptr %t5889
  %r5890 = load i64, ptr %t5887
  %r5891 = load i64, ptr %t5889
  %r5892 = icmp slt i64 %r5890, %r5891
  %r5893 = zext i1 %r5892 to i64
  store i64 %r5893, ptr %t5894
  %r5895 = load i64, ptr %t5894
  %r5896 = icmp ne i64 %r5895, 0
  br i1 %r5896, label %L5884, label %L5885
L5884:
  %r5897 = load i64, ptr %t5882
  store i64 %r5897, ptr %t5898
  %r5899 = load i64, ptr %t5898
  store i64 %r5899, ptr %t5900
  %r5901 = load i64, ptr %t5900
  store i64 %r5901, ptr %t5902
  %r5903 = load i64, ptr %t5744
  store i64 %r5903, ptr %t5904
  %r5905 = load i64, ptr %t5882
  store i64 %r5905, ptr %t5906
  %r5907 = load i64, ptr %t5904
  %r5908 = load i64, ptr %t5906
  %r5909 = call i64 @rt_wsub(i64 %r5907, i64 %r5908, i64 7)
  store i64 %r5909, ptr %t5910
  %r5911 = load i64, ptr %t5902
  %r5912 = load i64, ptr %t5910
  %r5913 = icmp sgt i64 %r5911, %r5912
  %r5914 = zext i1 %r5913 to i64
  store i64 %r5914, ptr %t5915
  %r5916 = load i64, ptr %t5915
  %r5917 = icmp ne i64 %r5916, 0
  store i64 zeroinitializer, ptr %t5918
  br i1 %r5917, label %L5919, label %L5921
L5919:
  %r5922 = load i64, ptr %t5744
  store i64 %r5922, ptr %t5923
  %r5924 = load i64, ptr %t5882
  store i64 %r5924, ptr %t5925
  %r5926 = load i64, ptr %t5923
  %r5927 = load i64, ptr %t5925
  %r5928 = call i64 @rt_wsub(i64 %r5926, i64 %r5927, i64 7)
  store i64 %r5928, ptr %t5929
  %r5930 = load i64, ptr %t5929
  store i64 %r5930, ptr %t5900
  store i64 0, ptr %t5918
  br label %L5921
L5921:
  %r5931 = load i64, ptr %t5871
  store i64 %r5931, ptr %t5932
  %r5933 = load i64, ptr %t5932
  %r5934 = load i64, ptr %t5882
  store i64 %r5934, ptr %t5935
  %r5936 = load i64, ptr %t5935
  %r5937 = call i64 @rt_at(i64 %r5933,i64 %r5936)
  store i64 %r5937, ptr %t5938
  %r5939 = load i64, ptr %t5938
  %r5940 = load i64, ptr %t5871
  store i64 %r5940, ptr %t5941
  %r5942 = load i64, ptr %t5941
  %r5943 = load i64, ptr %t5900
  store i64 %r5943, ptr %t5944
  store i64 8, ptr %t5945
  %r5946 = load i64, ptr %t5944
  %r5947 = load i64, ptr %t5945
  %r5948 = call i64 @rt_wmul(i64 %r5946, i64 %r5947, i64 7)
  store i64 %r5948, ptr %t5949
  %r5950 = load i64, ptr %t5949
  %r5951 = load i64, ptr %t5938
  %r5952 = load i64, ptr %t5941
  %r5953 = load i64, ptr %t5949
  %r5954 = call i64 @memcpy(i64 %r5951, i64 %r5952, i64 %r5953)
  store i64 %r5954, ptr %t5955
  %r5956 = load i64, ptr %t5900
  store i64 %r5956, ptr %t5957
  %r5958 = load i64, ptr %t5882
  %r5959 = load i64, ptr %t5957
  %r5960 = call i64 @rt_wadd(i64 %r5958, i64 %r5959, i64 7)
  store i64 %r5960, ptr %t5961
  %r5962 = load i64, ptr %t5961
  store i64 %r5962, ptr %t5882
  br label %L5883
L5885:
  %r5963 = load i64, ptr %t5787
  store i64 %r5963, ptr %t5964
  %r5965 = load i64, ptr %t5964
  %r5966 = load i64, ptr %t5832
  store i64 %r5966, ptr %t5967
  %r5968 = load i64, ptr %t5967
  %r5969 = call i64 @rt_poke(i64 %r5965,i64 %r5968)
  store i64 %r5969, ptr %t5970
  store i64 0, ptr %t5971
  %r5972 = load i64, ptr %t5971
  ret i64 %r5972
L5973:
  store i64 0, ptr %t5777
  br label %L5780
L5780:
  %r5974 = load i64, ptr %t5741
  store i64 %r5974, ptr %t5975
  %r5976 = load i64, ptr %t5975
  %r5977 = load i64, ptr %t5742
  store i64 %r5977, ptr %t5978
  %r5979 = load i64, ptr %t5978
  %r5980 = load i64, ptr %t5743
  store i64 %r5980, ptr %t5981
  %r5982 = load i64, ptr %t5981
  %r5983 = call i64 @rt_vec_pushk(i64 %r5976,i64 %r5979,i64 %r5982)
  store i64 %r5983, ptr %t5984
  store i64 1, ptr %t5985
  %r5986 = load i64, ptr %t5985
  store i64 %r5986, ptr %t5987
  br label %L5988
L5988:
  %r5991 = load i64, ptr %t5987
  store i64 %r5991, ptr %t5992
  %r5993 = load i64, ptr %t5744
  store i64 %r5993, ptr %t5994
  %r5995 = load i64, ptr %t5992
  %r5996 = load i64, ptr %t5994
  %r5997 = icmp slt i64 %r5995, %r5996
  %r5998 = zext i1 %r5997 to i64
  store i64 %r5998, ptr %t5999
  %r6000 = load i64, ptr %t5999
  %r6001 = icmp ne i64 %r6000, 0
  br i1 %r6001, label %L5989, label %L5990
L5989:
  %r6002 = load i64, ptr %t5741
  store i64 %r6002, ptr %t6003
  %r6004 = load i64, ptr %t6003
  %r6005 = load i64, ptr %t5743
  store i64 %r6005, ptr %t6006
  %r6007 = load i64, ptr %t6006
  %r6008 = load i64, ptr %t5742
  store i64 %r6008, ptr %t6009
  %r6010 = load i64, ptr %t6009
  %r6011 = call i64 @rt_vec_copy_elem(i64 %r6007,i64 %r6010)
  store i64 %r6011, ptr %t6012
  %r6013 = load i64, ptr %t6012
  %r6014 = call i64 @rt_vec_push(i64 %r6004,i64 %r6013)
  store i64 %r6014, ptr %t6015
  store i64 1, ptr %t6016
  %r6017 = load i64, ptr %t5987
  %r6018 = load i64, ptr %t6016
  %r6019 = call i64 @rt_wadd(i64 %r6017, i64 %r6018, i64 7)
  store i64 %r6019, ptr %t6020
  %r6021 = load i64, ptr %t6020
  store i64 %r6021, ptr %t5987
  br label %L5988
L5990:
  store i64 0, ptr %t6022
  %r6023 = load i64, ptr %t6022
  ret i64 %r6023
}
define i64 @rt_vec_equal(i64 %a143,i64 %a144) {
entry:
  %t6024 = alloca i64
  %t6025 = alloca i64
  %t6027 = alloca i64
  %t6030 = alloca i64
  %t6032 = alloca i64
  %t6034 = alloca i64
  %t6037 = alloca i64
  %t6039 = alloca i64
  %t6041 = alloca i64
  %t6044 = alloca i64
  %t6046 = alloca i64
  %t6048 = alloca i64
  %t6050 = alloca i64
  %t6053 = alloca i64
  %t6058 = alloca i64
  %t6065 = alloca i64
  %t6061 = alloca i64
  %t6069 = alloca i64
  %t6070 = alloca i64
  %t6075 = alloca i64
  %t6082 = alloca i64
  %t6078 = alloca i64
  %t6086 = alloca i64
  %t6088 = alloca i64
  %t6091 = alloca i64
  %t6094 = alloca i64
  %t6096 = alloca i64
  %t6098 = alloca i64
  %t6100 = alloca i64
  %t6103 = alloca i64
  %t6106 = alloca i64
  %t6108 = alloca i64
  %t6110 = alloca i64
  %t6112 = alloca i64
  %t6115 = alloca i64
  %t6118 = alloca i64
  %t6120 = alloca i64
  %t6122 = alloca i64
  %t6125 = alloca i64
  %t6133 = alloca i64
  %t6136 = alloca i64
  %t6139 = alloca i64
  %t6140 = alloca i64
  %t6144 = alloca i64
  %t6151 = alloca i64
  %t6152 = alloca i64
  %t6157 = alloca i64
  %t6164 = alloca i64
  %t6160 = alloca i64
  %t6167 = alloca i64
  %t6128 = alloca i64
  %t6170 = alloca i64
  %t6172 = alloca i64
  %t6177 = alloca i64
  %t6179 = alloca i64
  %t6184 = alloca i64
  %t6188 = alloca i64
  %t6191 = alloca i64
  %t6194 = alloca i64
  %t6197 = alloca i64
  %t6199 = alloca i64
  %t6201 = alloca i64
  %t6204 = alloca i64
  %t6207 = alloca i64
  %t6210 = alloca i64
  %t6212 = alloca i64
  %t6214 = alloca i64
  %t6215 = alloca i64
  %t6220 = alloca i64
  %t6228 = alloca i64
  %t6231 = alloca i64
  %t6234 = alloca i64
  %t6235 = alloca i64
  %t6240 = alloca i64
  %t6247 = alloca i64
  %t6243 = alloca i64
  %t6252 = alloca i64
  %t6254 = alloca i64
  %t6259 = alloca i64
  %t6266 = alloca i64
  %t6262 = alloca i64
  %t6223 = alloca i64
  %t6270 = alloca i64
  %t6274 = alloca i64
  %t6276 = alloca i64
  store i64 %a143, ptr %t6024
  store i64 %a144, ptr %t6025
  %r6026 = load i64, ptr %t6024
  store i64 %r6026, ptr %t6027
  %r6028 = load i64, ptr %t6027
  %r6029 = call i64 @rt_vec_obj(i64 %r6028)
  store i64 %r6029, ptr %t6030
  %r6031 = load i64, ptr %t6030
  store i64 %r6031, ptr %t6032
  %r6033 = load i64, ptr %t6025
  store i64 %r6033, ptr %t6034
  %r6035 = load i64, ptr %t6034
  %r6036 = call i64 @rt_vec_obj(i64 %r6035)
  store i64 %r6036, ptr %t6037
  %r6038 = load i64, ptr %t6037
  store i64 %r6038, ptr %t6039
  %r6040 = load i64, ptr %t6032
  store i64 %r6040, ptr %t6041
  %r6042 = load i64, ptr %t6041
  %r6043 = call i64 @rt_peek(i64 %r6042)
  store i64 %r6043, ptr %t6044
  %r6045 = load i64, ptr %t6044
  store i64 %r6045, ptr %t6046
  %r6047 = load i64, ptr %t6046
  store i64 %r6047, ptr %t6048
  %r6049 = load i64, ptr %t6039
  store i64 %r6049, ptr %t6050
  %r6051 = load i64, ptr %t6050
  %r6052 = call i64 @rt_peek(i64 %r6051)
  store i64 %r6052, ptr %t6053
  %r6054 = load i64, ptr %t6048
  %r6055 = load i64, ptr %t6053
  %r6056 = icmp ne i64 %r6054, %r6055
  %r6057 = zext i1 %r6056 to i64
  store i64 %r6057, ptr %t6058
  %r6059 = load i64, ptr %t6058
  %r6060 = icmp ne i64 %r6059, 0
  store i64 zeroinitializer, ptr %t6061
  br i1 %r6060, label %L6062, label %L6064
L6062:
  store i64 0, ptr %t6065
  %r6066 = load i64, ptr %t6065
  ret i64 %r6066
L6067:
  store i64 0, ptr %t6061
  br label %L6064
L6064:
  %r6068 = load i64, ptr %t6046
  store i64 %r6068, ptr %t6069
  store i64 0, ptr %t6070
  %r6071 = load i64, ptr %t6069
  %r6072 = load i64, ptr %t6070
  %r6073 = icmp eq i64 %r6071, %r6072
  %r6074 = zext i1 %r6073 to i64
  store i64 %r6074, ptr %t6075
  %r6076 = load i64, ptr %t6075
  %r6077 = icmp ne i64 %r6076, 0
  store i64 zeroinitializer, ptr %t6078
  br i1 %r6077, label %L6079, label %L6081
L6079:
  store i64 1, ptr %t6082
  %r6083 = load i64, ptr %t6082
  ret i64 %r6083
L6084:
  store i64 0, ptr %t6078
  br label %L6081
L6081:
  %r6085 = load i64, ptr %t6032
  store i64 %r6085, ptr %t6086
  %r6087 = load i64, ptr %t6086
  store i64 3, ptr %t6088
  %r6089 = load i64, ptr %t6088
  %r6090 = call i64 @rt_at(i64 %r6087,i64 %r6089)
  store i64 %r6090, ptr %t6091
  %r6092 = load i64, ptr %t6091
  %r6093 = call i64 @rt_peek(i64 %r6092)
  store i64 %r6093, ptr %t6094
  %r6095 = load i64, ptr %t6094
  store i64 %r6095, ptr %t6096
  %r6097 = load i64, ptr %t6032
  store i64 %r6097, ptr %t6098
  %r6099 = load i64, ptr %t6098
  store i64 2, ptr %t6100
  %r6101 = load i64, ptr %t6100
  %r6102 = call i64 @rt_at(i64 %r6099,i64 %r6101)
  store i64 %r6102, ptr %t6103
  %r6104 = load i64, ptr %t6103
  %r6105 = call i64 @rt_peek(i64 %r6104)
  store i64 %r6105, ptr %t6106
  %r6107 = load i64, ptr %t6106
  store i64 %r6107, ptr %t6108
  %r6109 = load i64, ptr %t6039
  store i64 %r6109, ptr %t6110
  %r6111 = load i64, ptr %t6110
  store i64 2, ptr %t6112
  %r6113 = load i64, ptr %t6112
  %r6114 = call i64 @rt_at(i64 %r6111,i64 %r6113)
  store i64 %r6114, ptr %t6115
  %r6116 = load i64, ptr %t6115
  %r6117 = call i64 @rt_peek(i64 %r6116)
  store i64 %r6117, ptr %t6118
  %r6119 = load i64, ptr %t6118
  store i64 %r6119, ptr %t6120
  %r6121 = load i64, ptr %t6096
  store i64 %r6121, ptr %t6122
  %r6123 = load i64, ptr %t6122
  %r6124 = call i64 @rt_plain(i64 %r6123)
  store i64 %r6124, ptr %t6125
  %r6126 = load i64, ptr %t6125
  %r6127 = icmp ne i64 %r6126, 0
  store i64 zeroinitializer, ptr %t6128
  br i1 %r6127, label %L6129, label %L6131
L6129:
  %r6132 = load i64, ptr %t6108
  store i64 %r6132, ptr %t6133
  %r6134 = load i64, ptr %t6133
  %r6135 = load i64, ptr %t6120
  store i64 %r6135, ptr %t6136
  %r6137 = load i64, ptr %t6136
  %r6138 = load i64, ptr %t6046
  store i64 %r6138, ptr %t6139
  store i64 8, ptr %t6140
  %r6141 = load i64, ptr %t6139
  %r6142 = load i64, ptr %t6140
  %r6143 = call i64 @rt_wmul(i64 %r6141, i64 %r6142, i64 7)
  store i64 %r6143, ptr %t6144
  %r6145 = load i64, ptr %t6144
  %r6146 = load i64, ptr %t6133
  %r6147 = load i64, ptr %t6136
  %r6148 = load i64, ptr %t6144
  %r6149 = call i32 @memcmp(i64 %r6146, i64 %r6147, i64 %r6148)
  %r6150 = sext i32 %r6149 to i64
  store i64 %r6150, ptr %t6151
  store i64 0, ptr %t6152
  %r6153 = load i64, ptr %t6151
  %r6154 = load i64, ptr %t6152
  %r6155 = icmp eq i64 %r6153, %r6154
  %r6156 = zext i1 %r6155 to i64
  store i64 %r6156, ptr %t6157
  %r6158 = load i64, ptr %t6157
  %r6159 = icmp ne i64 %r6158, 0
  store i64 zeroinitializer, ptr %t6160
  br i1 %r6159, label %L6161, label %L6163
L6161:
  store i64 1, ptr %t6164
  %r6165 = load i64, ptr %t6164
  ret i64 %r6165
L6166:
  store i64 0, ptr %t6160
  br label %L6163
L6163:
  store i64 0, ptr %t6167
  %r6168 = load i64, ptr %t6167
  ret i64 %r6168
L6169:
  store i64 0, ptr %t6128
  br label %L6131
L6131:
  store i64 0, ptr %t6170
  %r6171 = load i64, ptr %t6170
  store i64 %r6171, ptr %t6172
  br label %L6173
L6173:
  %r6176 = load i64, ptr %t6172
  store i64 %r6176, ptr %t6177
  %r6178 = load i64, ptr %t6046
  store i64 %r6178, ptr %t6179
  %r6180 = load i64, ptr %t6177
  %r6181 = load i64, ptr %t6179
  %r6182 = icmp slt i64 %r6180, %r6181
  %r6183 = zext i1 %r6182 to i64
  store i64 %r6183, ptr %t6184
  %r6185 = load i64, ptr %t6184
  %r6186 = icmp ne i64 %r6185, 0
  br i1 %r6186, label %L6174, label %L6175
L6174:
  %r6187 = load i64, ptr %t6108
  store i64 %r6187, ptr %t6188
  %r6189 = load i64, ptr %t6188
  %r6190 = load i64, ptr %t6172
  store i64 %r6190, ptr %t6191
  %r6192 = load i64, ptr %t6191
  %r6193 = call i64 @rt_at(i64 %r6189,i64 %r6192)
  store i64 %r6193, ptr %t6194
  %r6195 = load i64, ptr %t6194
  %r6196 = call i64 @rt_peek(i64 %r6195)
  store i64 %r6196, ptr %t6197
  %r6198 = load i64, ptr %t6197
  store i64 %r6198, ptr %t6199
  %r6200 = load i64, ptr %t6120
  store i64 %r6200, ptr %t6201
  %r6202 = load i64, ptr %t6201
  %r6203 = load i64, ptr %t6172
  store i64 %r6203, ptr %t6204
  %r6205 = load i64, ptr %t6204
  %r6206 = call i64 @rt_at(i64 %r6202,i64 %r6205)
  store i64 %r6206, ptr %t6207
  %r6208 = load i64, ptr %t6207
  %r6209 = call i64 @rt_peek(i64 %r6208)
  store i64 %r6209, ptr %t6210
  %r6211 = load i64, ptr %t6210
  store i64 %r6211, ptr %t6212
  %r6213 = load i64, ptr %t6096
  store i64 %r6213, ptr %t6214
  store i64 1000000, ptr %t6215
  %r6216 = load i64, ptr %t6214
  %r6217 = load i64, ptr %t6215
  %r6218 = icmp sge i64 %r6216, %r6217
  %r6219 = zext i1 %r6218 to i64
  store i64 %r6219, ptr %t6220
  %r6221 = load i64, ptr %t6220
  %r6222 = icmp ne i64 %r6221, 0
  store i64 zeroinitializer, ptr %t6223
  br i1 %r6222, label %L6224, label %L6225
L6224:
  %r6227 = load i64, ptr %t6199
  store i64 %r6227, ptr %t6228
  %r6229 = load i64, ptr %t6228
  %r6230 = load i64, ptr %t6212
  store i64 %r6230, ptr %t6231
  %r6232 = load i64, ptr %t6231
  %r6233 = call i64 @rt_vec_equal(i64 %r6229,i64 %r6232)
  store i64 %r6233, ptr %t6234
  store i64 0, ptr %t6235
  %r6236 = load i64, ptr %t6234
  %r6237 = load i64, ptr %t6235
  %r6238 = icmp eq i64 %r6236, %r6237
  %r6239 = zext i1 %r6238 to i64
  store i64 %r6239, ptr %t6240
  %r6241 = load i64, ptr %t6240
  %r6242 = icmp ne i64 %r6241, 0
  store i64 zeroinitializer, ptr %t6243
  br i1 %r6242, label %L6244, label %L6246
L6244:
  store i64 0, ptr %t6247
  %r6248 = load i64, ptr %t6247
  ret i64 %r6248
L6249:
  store i64 0, ptr %t6243
  br label %L6246
L6246:
  %r6250 = load i64, ptr %t6243
  store i64 %r6250, ptr %t6223
  br label %L6226
L6225:
  %r6251 = load i64, ptr %t6199
  store i64 %r6251, ptr %t6252
  %r6253 = load i64, ptr %t6212
  store i64 %r6253, ptr %t6254
  %r6255 = load i64, ptr %t6252
  %r6256 = load i64, ptr %t6254
  %r6257 = icmp ne i64 %r6255, %r6256
  %r6258 = zext i1 %r6257 to i64
  store i64 %r6258, ptr %t6259
  %r6260 = load i64, ptr %t6259
  %r6261 = icmp ne i64 %r6260, 0
  store i64 zeroinitializer, ptr %t6262
  br i1 %r6261, label %L6263, label %L6265
L6263:
  store i64 0, ptr %t6266
  %r6267 = load i64, ptr %t6266
  ret i64 %r6267
L6268:
  store i64 0, ptr %t6262
  br label %L6265
L6265:
  %r6269 = load i64, ptr %t6262
  store i64 %r6269, ptr %t6223
  br label %L6226
L6226:
  store i64 1, ptr %t6270
  %r6271 = load i64, ptr %t6172
  %r6272 = load i64, ptr %t6270
  %r6273 = call i64 @rt_wadd(i64 %r6271, i64 %r6272, i64 7)
  store i64 %r6273, ptr %t6274
  %r6275 = load i64, ptr %t6274
  store i64 %r6275, ptr %t6172
  br label %L6173
L6175:
  store i64 1, ptr %t6276
  %r6277 = load i64, ptr %t6276
  ret i64 %r6277
}
define i64 @rt_vec_pop(i64 %a145) {
entry:
  %t6278 = alloca i64
  %t6280 = alloca i64
  %t6283 = alloca i64
  %t6285 = alloca i64
  %t6287 = alloca i64
  %t6290 = alloca i64
  %t6292 = alloca i64
  %t6294 = alloca i64
  %t6295 = alloca i64
  %t6300 = alloca i64
  %t6308 = alloca i64
  %t6310 = alloca i64
  %t6312 = alloca i64
  %t6303 = alloca i64
  %t6314 = alloca i64
  %t6317 = alloca i64
  %t6318 = alloca i64
  %t6322 = alloca i64
  %t6325 = alloca i64
  %t6327 = alloca i64
  %t6329 = alloca i64
  %t6332 = alloca i64
  %t6335 = alloca i64
  %t6338 = alloca i64
  %t6339 = alloca i64
  %t6343 = alloca i64
  %t6346 = alloca i64
  %t6349 = alloca i64
  store i64 %a145, ptr %t6278
  %r6279 = load i64, ptr %t6278
  store i64 %r6279, ptr %t6280
  %r6281 = load i64, ptr %t6280
  %r6282 = call i64 @rt_vec_obj(i64 %r6281)
  store i64 %r6282, ptr %t6283
  %r6284 = load i64, ptr %t6283
  store i64 %r6284, ptr %t6285
  %r6286 = load i64, ptr %t6285
  store i64 %r6286, ptr %t6287
  %r6288 = load i64, ptr %t6287
  %r6289 = call i64 @rt_peek(i64 %r6288)
  store i64 %r6289, ptr %t6290
  %r6291 = load i64, ptr %t6290
  store i64 %r6291, ptr %t6292
  %r6293 = load i64, ptr %t6292
  store i64 %r6293, ptr %t6294
  store i64 0, ptr %t6295
  %r6296 = load i64, ptr %t6294
  %r6297 = load i64, ptr %t6295
  %r6298 = icmp sle i64 %r6296, %r6297
  %r6299 = zext i1 %r6298 to i64
  store i64 %r6299, ptr %t6300
  %r6301 = load i64, ptr %t6300
  %r6302 = icmp ne i64 %r6301, 0
  store i64 zeroinitializer, ptr %t6303
  br i1 %r6302, label %L6304, label %L6306
L6304:
  %r6307 = call i64 @rt_m_prefix()
  store i64 %r6307, ptr %t6308
  %r6309 = call i64 @rt_m_pop()
  store i64 %r6309, ptr %t6310
  %r6311 = call i64 @rt_die()
  store i64 %r6311, ptr %t6312
  store i64 0, ptr %t6303
  br label %L6306
L6306:
  %r6313 = load i64, ptr %t6285
  store i64 %r6313, ptr %t6314
  %r6315 = load i64, ptr %t6314
  %r6316 = load i64, ptr %t6292
  store i64 %r6316, ptr %t6317
  store i64 1, ptr %t6318
  %r6319 = load i64, ptr %t6317
  %r6320 = load i64, ptr %t6318
  %r6321 = call i64 @rt_wsub(i64 %r6319, i64 %r6320, i64 7)
  store i64 %r6321, ptr %t6322
  %r6323 = load i64, ptr %t6322
  %r6324 = call i64 @rt_poke(i64 %r6315,i64 %r6323)
  store i64 %r6324, ptr %t6325
  %r6326 = load i64, ptr %t6285
  store i64 %r6326, ptr %t6327
  %r6328 = load i64, ptr %t6327
  store i64 2, ptr %t6329
  %r6330 = load i64, ptr %t6329
  %r6331 = call i64 @rt_at(i64 %r6328,i64 %r6330)
  store i64 %r6331, ptr %t6332
  %r6333 = load i64, ptr %t6332
  %r6334 = call i64 @rt_peek(i64 %r6333)
  store i64 %r6334, ptr %t6335
  %r6336 = load i64, ptr %t6335
  %r6337 = load i64, ptr %t6292
  store i64 %r6337, ptr %t6338
  store i64 1, ptr %t6339
  %r6340 = load i64, ptr %t6338
  %r6341 = load i64, ptr %t6339
  %r6342 = call i64 @rt_wsub(i64 %r6340, i64 %r6341, i64 7)
  store i64 %r6342, ptr %t6343
  %r6344 = load i64, ptr %t6343
  %r6345 = call i64 @rt_at(i64 %r6336,i64 %r6344)
  store i64 %r6345, ptr %t6346
  %r6347 = load i64, ptr %t6346
  %r6348 = call i64 @rt_peek(i64 %r6347)
  store i64 %r6348, ptr %t6349
  %r6350 = load i64, ptr %t6349
  ret i64 %r6350
}
define i64 @rt_vec_slice(i64 %a146,i64 %a147,i64 %a148) {
entry:
  %t6351 = alloca i64
  %t6352 = alloca i64
  %t6353 = alloca i64
  %t6355 = alloca i64
  %t6358 = alloca i64
  %t6361 = alloca i64
  %t6363 = alloca i64
  %t6365 = alloca i64
  %t6366 = alloca i64
  %t6371 = alloca i64
  %t6373 = alloca i64
  %t6379 = alloca i64
  %t6381 = alloca i64
  %t6386 = alloca i64
  %t6389 = alloca i64
  %t6395 = alloca i64
  %t6397 = alloca i64
  %t6402 = alloca i64
  %t6411 = alloca i64
  %t6413 = alloca i64
  %t6415 = alloca i64
  %t6406 = alloca i64
  %t6417 = alloca i64
  %t6420 = alloca i64
  %t6422 = alloca i64
  %t6425 = alloca i64
  %t6428 = alloca i64
  %t6430 = alloca i64
  %t6432 = alloca i64
  %t6434 = alloca i64
  %t6436 = alloca i64
  %t6439 = alloca i64
  %t6441 = alloca i64
  %t6444 = alloca i64
  %t6447 = alloca i64
  %t6450 = alloca i64
  %t6452 = alloca i64
  %t6454 = alloca i64
  %t6459 = alloca i64
  %t6467 = alloca i64
  %t6469 = alloca i64
  %t6473 = alloca i64
  %t6475 = alloca i64
  %t6476 = alloca i64
  %t6480 = alloca i64
  %t6485 = alloca i64
  %t6493 = alloca i64
  %t6488 = alloca i64
  %t6495 = alloca i64
  %t6497 = alloca i64
  %t6501 = alloca i64
  %t6502 = alloca i64
  %t6506 = alloca i64
  %t6510 = alloca i64
  %t6512 = alloca i64
  %t6514 = alloca i64
  %t6515 = alloca i64
  %t6520 = alloca i64
  %t6528 = alloca i64
  %t6523 = alloca i64
  %t6530 = alloca i64
  %t6533 = alloca i64
  %t6535 = alloca i64
  %t6538 = alloca i64
  %t6541 = alloca i64
  %t6544 = alloca i64
  %t6546 = alloca i64
  %t6549 = alloca i64
  %t6551 = alloca i64
  %t6554 = alloca i64
  %t6557 = alloca i64
  %t6559 = alloca i64
  %t6563 = alloca i64
  %t6566 = alloca i64
  %t6568 = alloca i64
  %t6570 = alloca i64
  %t6572 = alloca i64
  %t6575 = alloca i64
  %t6583 = alloca i64
  %t6586 = alloca i64
  %t6589 = alloca i64
  %t6591 = alloca i64
  %t6594 = alloca i64
  %t6597 = alloca i64
  %t6600 = alloca i64
  %t6603 = alloca i64
  %t6606 = alloca i64
  %t6608 = alloca i64
  %t6612 = alloca i64
  %t6613 = alloca i64
  %t6617 = alloca i64
  %t6623 = alloca i64
  %t6625 = alloca i64
  %t6628 = alloca i64
  %t6631 = alloca i64
  %t6633 = alloca i64
  %t6637 = alloca i64
  %t6640 = alloca i64
  %t6642 = alloca i64
  %t6578 = alloca i64
  %t6648 = alloca i64
  %t6650 = alloca i64
  %t6655 = alloca i64
  %t6659 = alloca i64
  %t6662 = alloca i64
  %t6665 = alloca i64
  %t6667 = alloca i64
  %t6670 = alloca i64
  %t6673 = alloca i64
  %t6676 = alloca i64
  %t6679 = alloca i64
  %t6682 = alloca i64
  %t6685 = alloca i64
  %t6687 = alloca i64
  %t6689 = alloca i64
  %t6692 = alloca i64
  %t6694 = alloca i64
  %t6698 = alloca i64
  %t6701 = alloca i64
  %t6704 = alloca i64
  %t6707 = alloca i64
  %t6709 = alloca i64
  %t6712 = alloca i64
  %t6715 = alloca i64
  %t6717 = alloca i64
  %t6721 = alloca i64
  %t6722 = alloca i64
  %t6726 = alloca i64
  %t6729 = alloca i64
  %t6730 = alloca i64
  %t6734 = alloca i64
  %t6462 = alloca i64
  %t6737 = alloca i64
  store i64 %a146, ptr %t6351
  store i64 %a147, ptr %t6352
  store i64 %a148, ptr %t6353
  %r6354 = load i64, ptr %t6351
  store i64 %r6354, ptr %t6355
  %r6356 = load i64, ptr %t6355
  %r6357 = call i64 @rt_vec_obj(i64 %r6356)
  store i64 %r6357, ptr %t6358
  %r6359 = load i64, ptr %t6358
  %r6360 = call i64 @rt_peek(i64 %r6359)
  store i64 %r6360, ptr %t6361
  %r6362 = load i64, ptr %t6361
  store i64 %r6362, ptr %t6363
  %r6364 = load i64, ptr %t6352
  store i64 %r6364, ptr %t6365
  store i64 0, ptr %t6366
  %r6367 = load i64, ptr %t6365
  %r6368 = load i64, ptr %t6366
  %r6369 = icmp slt i64 %r6367, %r6368
  %r6370 = zext i1 %r6369 to i64
  store i64 %r6370, ptr %t6371
  %r6372 = load i64, ptr %t6371
  store i64 %r6372, ptr %t6373
  %r6374 = load i64, ptr %t6373
  %r6375 = icmp ne i64 %r6374, 0
  br i1 %r6375, label %L6377, label %L6376
L6376:
  %r6378 = load i64, ptr %t6353
  store i64 %r6378, ptr %t6379
  %r6380 = load i64, ptr %t6352
  store i64 %r6380, ptr %t6381
  %r6382 = load i64, ptr %t6379
  %r6383 = load i64, ptr %t6381
  %r6384 = icmp slt i64 %r6382, %r6383
  %r6385 = zext i1 %r6384 to i64
  store i64 %r6385, ptr %t6386
  %r6387 = load i64, ptr %t6386
  store i64 %r6387, ptr %t6373
  br label %L6377
L6377:
  %r6388 = load i64, ptr %t6373
  store i64 %r6388, ptr %t6389
  %r6390 = load i64, ptr %t6389
  %r6391 = icmp ne i64 %r6390, 0
  br i1 %r6391, label %L6393, label %L6392
L6392:
  %r6394 = load i64, ptr %t6353
  store i64 %r6394, ptr %t6395
  %r6396 = load i64, ptr %t6363
  store i64 %r6396, ptr %t6397
  %r6398 = load i64, ptr %t6395
  %r6399 = load i64, ptr %t6397
  %r6400 = icmp sgt i64 %r6398, %r6399
  %r6401 = zext i1 %r6400 to i64
  store i64 %r6401, ptr %t6402
  %r6403 = load i64, ptr %t6402
  store i64 %r6403, ptr %t6389
  br label %L6393
L6393:
  %r6404 = load i64, ptr %t6389
  %r6405 = icmp ne i64 %r6404, 0
  store i64 zeroinitializer, ptr %t6406
  br i1 %r6405, label %L6407, label %L6409
L6407:
  %r6410 = call i64 @rt_m_prefix()
  store i64 %r6410, ptr %t6411
  %r6412 = call i64 @rt_m_slice()
  store i64 %r6412, ptr %t6413
  %r6414 = call i64 @rt_die()
  store i64 %r6414, ptr %t6415
  store i64 0, ptr %t6406
  br label %L6409
L6409:
  %r6416 = load i64, ptr %t6351
  store i64 %r6416, ptr %t6417
  %r6418 = load i64, ptr %t6417
  %r6419 = call i64 @rt_v_slot(i64 %r6418)
  store i64 %r6419, ptr %t6420
  %r6421 = load i64, ptr %t6420
  store i64 3, ptr %t6422
  %r6423 = load i64, ptr %t6422
  %r6424 = call i64 @rt_at(i64 %r6421,i64 %r6423)
  store i64 %r6424, ptr %t6425
  %r6426 = load i64, ptr %t6425
  %r6427 = call i64 @rt_peek(i64 %r6426)
  store i64 %r6427, ptr %t6428
  %r6429 = load i64, ptr %t6428
  store i64 %r6429, ptr %t6430
  %r6431 = call i64 @rt_vec_new()
  store i64 %r6431, ptr %t6432
  %r6433 = load i64, ptr %t6432
  store i64 %r6433, ptr %t6434
  %r6435 = load i64, ptr %t6434
  store i64 %r6435, ptr %t6436
  %r6437 = load i64, ptr %t6436
  %r6438 = call i64 @rt_v_slot(i64 %r6437)
  store i64 %r6438, ptr %t6439
  %r6440 = load i64, ptr %t6439
  store i64 3, ptr %t6441
  %r6442 = load i64, ptr %t6441
  %r6443 = call i64 @rt_at(i64 %r6440,i64 %r6442)
  store i64 %r6443, ptr %t6444
  %r6445 = load i64, ptr %t6444
  %r6446 = load i64, ptr %t6430
  store i64 %r6446, ptr %t6447
  %r6448 = load i64, ptr %t6447
  %r6449 = call i64 @rt_poke(i64 %r6445,i64 %r6448)
  store i64 %r6449, ptr %t6450
  %r6451 = load i64, ptr %t6353
  store i64 %r6451, ptr %t6452
  %r6453 = load i64, ptr %t6352
  store i64 %r6453, ptr %t6454
  %r6455 = load i64, ptr %t6452
  %r6456 = load i64, ptr %t6454
  %r6457 = icmp sgt i64 %r6455, %r6456
  %r6458 = zext i1 %r6457 to i64
  store i64 %r6458, ptr %t6459
  %r6460 = load i64, ptr %t6459
  %r6461 = icmp ne i64 %r6460, 0
  store i64 zeroinitializer, ptr %t6462
  br i1 %r6461, label %L6463, label %L6465
L6463:
  %r6466 = load i64, ptr %t6353
  store i64 %r6466, ptr %t6467
  %r6468 = load i64, ptr %t6352
  store i64 %r6468, ptr %t6469
  %r6470 = load i64, ptr %t6467
  %r6471 = load i64, ptr %t6469
  %r6472 = call i64 @rt_wsub(i64 %r6470, i64 %r6471, i64 7)
  store i64 %r6472, ptr %t6473
  %r6474 = call i64 @rt_max_word()
  store i64 %r6474, ptr %t6475
  store i64 8, ptr %t6476
  %r6477 = load i64, ptr %t6475
  %r6478 = load i64, ptr %t6476
  %r6479 = call i64 @rt_wquotient(i64 %r6477, i64 %r6478, i64 7)
  store i64 %r6479, ptr %t6480
  %r6481 = load i64, ptr %t6473
  %r6482 = load i64, ptr %t6480
  %r6483 = icmp sgt i64 %r6481, %r6482
  %r6484 = zext i1 %r6483 to i64
  store i64 %r6484, ptr %t6485
  %r6486 = load i64, ptr %t6485
  %r6487 = icmp ne i64 %r6486, 0
  store i64 zeroinitializer, ptr %t6488
  br i1 %r6487, label %L6489, label %L6491
L6489:
  %r6492 = call i64 @rt_sv_fail()
  store i64 %r6492, ptr %t6493
  store i64 0, ptr %t6488
  br label %L6491
L6491:
  %r6494 = load i64, ptr %t6353
  store i64 %r6494, ptr %t6495
  %r6496 = load i64, ptr %t6352
  store i64 %r6496, ptr %t6497
  %r6498 = load i64, ptr %t6495
  %r6499 = load i64, ptr %t6497
  %r6500 = call i64 @rt_wsub(i64 %r6498, i64 %r6499, i64 7)
  store i64 %r6500, ptr %t6501
  store i64 8, ptr %t6502
  %r6503 = load i64, ptr %t6501
  %r6504 = load i64, ptr %t6502
  %r6505 = call i64 @rt_wmul(i64 %r6503, i64 %r6504, i64 7)
  store i64 %r6505, ptr %t6506
  %r6507 = load i64, ptr %t6506
  %r6508 = load i64, ptr %t6506
  %r6509 = call i64 @malloc(i64 %r6508)
  store i64 %r6509, ptr %t6510
  %r6511 = load i64, ptr %t6510
  store i64 %r6511, ptr %t6512
  %r6513 = load i64, ptr %t6512
  store i64 %r6513, ptr %t6514
  store i64 0, ptr %t6515
  %r6516 = load i64, ptr %t6514
  %r6517 = load i64, ptr %t6515
  %r6518 = icmp eq i64 %r6516, %r6517
  %r6519 = zext i1 %r6518 to i64
  store i64 %r6519, ptr %t6520
  %r6521 = load i64, ptr %t6520
  %r6522 = icmp ne i64 %r6521, 0
  store i64 zeroinitializer, ptr %t6523
  br i1 %r6522, label %L6524, label %L6526
L6524:
  %r6527 = call i64 @rt_sv_fail()
  store i64 %r6527, ptr %t6528
  store i64 0, ptr %t6523
  br label %L6526
L6526:
  %r6529 = load i64, ptr %t6434
  store i64 %r6529, ptr %t6530
  %r6531 = load i64, ptr %t6530
  %r6532 = call i64 @rt_v_slot(i64 %r6531)
  store i64 %r6532, ptr %t6533
  %r6534 = load i64, ptr %t6533
  store i64 2, ptr %t6535
  %r6536 = load i64, ptr %t6535
  %r6537 = call i64 @rt_at(i64 %r6534,i64 %r6536)
  store i64 %r6537, ptr %t6538
  %r6539 = load i64, ptr %t6538
  %r6540 = load i64, ptr %t6512
  store i64 %r6540, ptr %t6541
  %r6542 = load i64, ptr %t6541
  %r6543 = call i64 @rt_poke(i64 %r6539,i64 %r6542)
  store i64 %r6543, ptr %t6544
  %r6545 = load i64, ptr %t6434
  store i64 %r6545, ptr %t6546
  %r6547 = load i64, ptr %t6546
  %r6548 = call i64 @rt_v_slot(i64 %r6547)
  store i64 %r6548, ptr %t6549
  %r6550 = load i64, ptr %t6549
  store i64 1, ptr %t6551
  %r6552 = load i64, ptr %t6551
  %r6553 = call i64 @rt_at(i64 %r6550,i64 %r6552)
  store i64 %r6553, ptr %t6554
  %r6555 = load i64, ptr %t6554
  %r6556 = load i64, ptr %t6353
  store i64 %r6556, ptr %t6557
  %r6558 = load i64, ptr %t6352
  store i64 %r6558, ptr %t6559
  %r6560 = load i64, ptr %t6557
  %r6561 = load i64, ptr %t6559
  %r6562 = call i64 @rt_wsub(i64 %r6560, i64 %r6561, i64 7)
  store i64 %r6562, ptr %t6563
  %r6564 = load i64, ptr %t6563
  %r6565 = call i64 @rt_poke(i64 %r6555,i64 %r6564)
  store i64 %r6565, ptr %t6566
  %r6567 = load i64, ptr %t6352
  store i64 %r6567, ptr %t6568
  %r6569 = load i64, ptr %t6568
  store i64 %r6569, ptr %t6570
  %r6571 = load i64, ptr %t6430
  store i64 %r6571, ptr %t6572
  %r6573 = load i64, ptr %t6572
  %r6574 = call i64 @rt_plain(i64 %r6573)
  store i64 %r6574, ptr %t6575
  %r6576 = load i64, ptr %t6575
  %r6577 = icmp ne i64 %r6576, 0
  store i64 zeroinitializer, ptr %t6578
  br i1 %r6577, label %L6579, label %L6581
L6579:
  %r6582 = load i64, ptr %t6512
  store i64 %r6582, ptr %t6583
  %r6584 = load i64, ptr %t6583
  %r6585 = load i64, ptr %t6351
  store i64 %r6585, ptr %t6586
  %r6587 = load i64, ptr %t6586
  %r6588 = call i64 @rt_v_slot(i64 %r6587)
  store i64 %r6588, ptr %t6589
  %r6590 = load i64, ptr %t6589
  store i64 2, ptr %t6591
  %r6592 = load i64, ptr %t6591
  %r6593 = call i64 @rt_at(i64 %r6590,i64 %r6592)
  store i64 %r6593, ptr %t6594
  %r6595 = load i64, ptr %t6594
  %r6596 = call i64 @rt_peek(i64 %r6595)
  store i64 %r6596, ptr %t6597
  %r6598 = load i64, ptr %t6597
  %r6599 = load i64, ptr %t6352
  store i64 %r6599, ptr %t6600
  %r6601 = load i64, ptr %t6600
  %r6602 = call i64 @rt_at(i64 %r6598,i64 %r6601)
  store i64 %r6602, ptr %t6603
  %r6604 = load i64, ptr %t6603
  %r6605 = load i64, ptr %t6353
  store i64 %r6605, ptr %t6606
  %r6607 = load i64, ptr %t6352
  store i64 %r6607, ptr %t6608
  %r6609 = load i64, ptr %t6606
  %r6610 = load i64, ptr %t6608
  %r6611 = call i64 @rt_wsub(i64 %r6609, i64 %r6610, i64 7)
  store i64 %r6611, ptr %t6612
  store i64 8, ptr %t6613
  %r6614 = load i64, ptr %t6612
  %r6615 = load i64, ptr %t6613
  %r6616 = call i64 @rt_wmul(i64 %r6614, i64 %r6615, i64 7)
  store i64 %r6616, ptr %t6617
  %r6618 = load i64, ptr %t6617
  %r6619 = load i64, ptr %t6583
  %r6620 = load i64, ptr %t6603
  %r6621 = load i64, ptr %t6617
  %r6622 = call i64 @memcpy(i64 %r6619, i64 %r6620, i64 %r6621)
  store i64 %r6622, ptr %t6623
  %r6624 = load i64, ptr %t6434
  store i64 %r6624, ptr %t6625
  %r6626 = load i64, ptr %t6625
  %r6627 = call i64 @rt_v_slot(i64 %r6626)
  store i64 %r6627, ptr %t6628
  %r6629 = load i64, ptr %t6628
  %r6630 = load i64, ptr %t6353
  store i64 %r6630, ptr %t6631
  %r6632 = load i64, ptr %t6352
  store i64 %r6632, ptr %t6633
  %r6634 = load i64, ptr %t6631
  %r6635 = load i64, ptr %t6633
  %r6636 = call i64 @rt_wsub(i64 %r6634, i64 %r6635, i64 7)
  store i64 %r6636, ptr %t6637
  %r6638 = load i64, ptr %t6637
  %r6639 = call i64 @rt_poke(i64 %r6629,i64 %r6638)
  store i64 %r6639, ptr %t6640
  %r6641 = load i64, ptr %t6353
  store i64 %r6641, ptr %t6642
  %r6643 = load i64, ptr %t6642
  store i64 %r6643, ptr %t6570
  store i64 0, ptr %t6578
  br label %L6581
L6581:
  br label %L6644
L6644:
  %r6647 = load i64, ptr %t6570
  store i64 %r6647, ptr %t6648
  %r6649 = load i64, ptr %t6353
  store i64 %r6649, ptr %t6650
  %r6651 = load i64, ptr %t6648
  %r6652 = load i64, ptr %t6650
  %r6653 = icmp slt i64 %r6651, %r6652
  %r6654 = zext i1 %r6653 to i64
  store i64 %r6654, ptr %t6655
  %r6656 = load i64, ptr %t6655
  %r6657 = icmp ne i64 %r6656, 0
  br i1 %r6657, label %L6645, label %L6646
L6645:
  %r6658 = load i64, ptr %t6430
  store i64 %r6658, ptr %t6659
  %r6660 = load i64, ptr %t6659
  %r6661 = load i64, ptr %t6351
  store i64 %r6661, ptr %t6662
  %r6663 = load i64, ptr %t6662
  %r6664 = call i64 @rt_v_slot(i64 %r6663)
  store i64 %r6664, ptr %t6665
  %r6666 = load i64, ptr %t6665
  store i64 2, ptr %t6667
  %r6668 = load i64, ptr %t6667
  %r6669 = call i64 @rt_at(i64 %r6666,i64 %r6668)
  store i64 %r6669, ptr %t6670
  %r6671 = load i64, ptr %t6670
  %r6672 = call i64 @rt_peek(i64 %r6671)
  store i64 %r6672, ptr %t6673
  %r6674 = load i64, ptr %t6673
  %r6675 = load i64, ptr %t6570
  store i64 %r6675, ptr %t6676
  %r6677 = load i64, ptr %t6676
  %r6678 = call i64 @rt_at(i64 %r6674,i64 %r6677)
  store i64 %r6678, ptr %t6679
  %r6680 = load i64, ptr %t6679
  %r6681 = call i64 @rt_peek(i64 %r6680)
  store i64 %r6681, ptr %t6682
  %r6683 = load i64, ptr %t6682
  %r6684 = call i64 @rt_vec_copy_elem(i64 %r6660,i64 %r6683)
  store i64 %r6684, ptr %t6685
  %r6686 = load i64, ptr %t6685
  store i64 %r6686, ptr %t6687
  %r6688 = load i64, ptr %t6512
  store i64 %r6688, ptr %t6689
  %r6690 = load i64, ptr %t6689
  %r6691 = load i64, ptr %t6570
  store i64 %r6691, ptr %t6692
  %r6693 = load i64, ptr %t6352
  store i64 %r6693, ptr %t6694
  %r6695 = load i64, ptr %t6692
  %r6696 = load i64, ptr %t6694
  %r6697 = call i64 @rt_wsub(i64 %r6695, i64 %r6696, i64 7)
  store i64 %r6697, ptr %t6698
  %r6699 = load i64, ptr %t6698
  %r6700 = call i64 @rt_at(i64 %r6690,i64 %r6699)
  store i64 %r6700, ptr %t6701
  %r6702 = load i64, ptr %t6701
  %r6703 = load i64, ptr %t6687
  store i64 %r6703, ptr %t6704
  %r6705 = load i64, ptr %t6704
  %r6706 = call i64 @rt_poke(i64 %r6702,i64 %r6705)
  store i64 %r6706, ptr %t6707
  %r6708 = load i64, ptr %t6434
  store i64 %r6708, ptr %t6709
  %r6710 = load i64, ptr %t6709
  %r6711 = call i64 @rt_v_slot(i64 %r6710)
  store i64 %r6711, ptr %t6712
  %r6713 = load i64, ptr %t6712
  %r6714 = load i64, ptr %t6570
  store i64 %r6714, ptr %t6715
  %r6716 = load i64, ptr %t6352
  store i64 %r6716, ptr %t6717
  %r6718 = load i64, ptr %t6715
  %r6719 = load i64, ptr %t6717
  %r6720 = call i64 @rt_wsub(i64 %r6718, i64 %r6719, i64 7)
  store i64 %r6720, ptr %t6721
  store i64 1, ptr %t6722
  %r6723 = load i64, ptr %t6721
  %r6724 = load i64, ptr %t6722
  %r6725 = call i64 @rt_wadd(i64 %r6723, i64 %r6724, i64 7)
  store i64 %r6725, ptr %t6726
  %r6727 = load i64, ptr %t6726
  %r6728 = call i64 @rt_poke(i64 %r6713,i64 %r6727)
  store i64 %r6728, ptr %t6729
  store i64 1, ptr %t6730
  %r6731 = load i64, ptr %t6570
  %r6732 = load i64, ptr %t6730
  %r6733 = call i64 @rt_wadd(i64 %r6731, i64 %r6732, i64 7)
  store i64 %r6733, ptr %t6734
  %r6735 = load i64, ptr %t6734
  store i64 %r6735, ptr %t6570
  br label %L6644
L6646:
  store i64 0, ptr %t6462
  br label %L6465
L6465:
  %r6736 = load i64, ptr %t6434
  store i64 %r6736, ptr %t6737
  %r6738 = load i64, ptr %t6737
  ret i64 %r6738
}
define i64 @rt_vec_copy(i64 %a149) {
entry:
  %t6739 = alloca i64
  %t6741 = alloca i64
  %t6743 = alloca i64
  %t6746 = alloca i64
  %t6749 = alloca i64
  %t6752 = alloca i64
  %t6755 = alloca i64
  store i64 %a149, ptr %t6739
  %r6740 = load i64, ptr %t6739
  store i64 %r6740, ptr %t6741
  %r6742 = load i64, ptr %t6741
  store i64 0, ptr %t6743
  %r6744 = load i64, ptr %t6743
  %r6745 = load i64, ptr %t6739
  store i64 %r6745, ptr %t6746
  %r6747 = load i64, ptr %t6746
  %r6748 = call i64 @rt_vec_obj(i64 %r6747)
  store i64 %r6748, ptr %t6749
  %r6750 = load i64, ptr %t6749
  %r6751 = call i64 @rt_peek(i64 %r6750)
  store i64 %r6751, ptr %t6752
  %r6753 = load i64, ptr %t6752
  %r6754 = call i64 @rt_vec_slice(i64 %r6742,i64 %r6744,i64 %r6753)
  store i64 %r6754, ptr %t6755
  %r6756 = load i64, ptr %t6755
  ret i64 %r6756
}
define i64 @rt_box_mem(i64 %a150,i64 %a151) {
entry:
  %t6757 = alloca i64
  %t6758 = alloca i64
  %t6760 = alloca i64
  %t6764 = alloca i64
  %t6766 = alloca i64
  %t6768 = alloca i64
  %t6769 = alloca i64
  %t6774 = alloca i64
  %t6782 = alloca i64
  %t6777 = alloca i64
  %t6783 = alloca i64
  %t6785 = alloca i64
  %t6788 = alloca i64
  %t6789 = alloca i64
  %t6793 = alloca i64
  %t6796 = alloca i64
  %t6798 = alloca i64
  %t6801 = alloca i64
  %t6804 = alloca i64
  %t6810 = alloca i64
  %t6812 = alloca i64
  store i64 %a150, ptr %t6757
  store i64 %a151, ptr %t6758
  %r6759 = load i64, ptr %t6758
  store i64 %r6759, ptr %t6760
  %r6761 = load i64, ptr %t6760
  %r6762 = load i64, ptr %t6760
  %r6763 = call i64 @malloc(i64 %r6762)
  store i64 %r6763, ptr %t6764
  %r6765 = load i64, ptr %t6764
  store i64 %r6765, ptr %t6766
  %r6767 = load i64, ptr %t6766
  store i64 %r6767, ptr %t6768
  store i64 0, ptr %t6769
  %r6770 = load i64, ptr %t6768
  %r6771 = load i64, ptr %t6769
  %r6772 = icmp eq i64 %r6770, %r6771
  %r6773 = zext i1 %r6772 to i64
  store i64 %r6773, ptr %t6774
  %r6775 = load i64, ptr %t6774
  %r6776 = icmp ne i64 %r6775, 0
  store i64 zeroinitializer, ptr %t6777
  br i1 %r6776, label %L6778, label %L6780
L6778:
  %r6781 = call i64 @rt_sv_fail()
  store i64 %r6781, ptr %t6782
  store i64 0, ptr %t6777
  br label %L6780
L6780:
  store i64 10, ptr %t6783
  %r6784 = load i64, ptr %t6783
  store i64 10, ptr %t6785
  %r6786 = load i64, ptr %t6785
  %r6787 = call i64 @rt_st(i64 %r6786)
  store i64 %r6787, ptr %t6788
  store i64 1, ptr %t6789
  %r6790 = load i64, ptr %t6788
  %r6791 = load i64, ptr %t6789
  %r6792 = call i64 @rt_wadd(i64 %r6790, i64 %r6791, i64 7)
  store i64 %r6792, ptr %t6793
  %r6794 = load i64, ptr %t6793
  %r6795 = call i64 @rt_set_st(i64 %r6784,i64 %r6794)
  store i64 %r6795, ptr %t6796
  %r6797 = load i64, ptr %t6766
  store i64 %r6797, ptr %t6798
  %r6799 = load i64, ptr %t6798
  %r6800 = load i64, ptr %t6757
  store i64 %r6800, ptr %t6801
  %r6802 = load i64, ptr %t6801
  %r6803 = load i64, ptr %t6758
  store i64 %r6803, ptr %t6804
  %r6805 = load i64, ptr %t6804
  %r6806 = load i64, ptr %t6798
  %r6807 = load i64, ptr %t6801
  %r6808 = load i64, ptr %t6804
  %r6809 = call i64 @memcpy(i64 %r6806, i64 %r6807, i64 %r6808)
  store i64 %r6809, ptr %t6810
  %r6811 = load i64, ptr %t6766
  store i64 %r6811, ptr %t6812
  %r6813 = load i64, ptr %t6812
  ret i64 %r6813
}
define i64 @rt_box_free(i64 %a152) {
entry:
  %t6814 = alloca i64
  %t6816 = alloca i64
  %t6819 = alloca i64
  %t6821 = alloca i64
  %t6824 = alloca i64
  %t6825 = alloca i64
  %t6829 = alloca i64
  %t6832 = alloca i64
  %t6833 = alloca i64
  store i64 %a152, ptr %t6814
  %r6815 = load i64, ptr %t6814
  store i64 %r6815, ptr %t6816
  %r6817 = load i64, ptr %t6816
  %r6818 = load i64, ptr %t6816
  call void @free(i64 %r6818)
  store i64 10, ptr %t6819
  %r6820 = load i64, ptr %t6819
  store i64 10, ptr %t6821
  %r6822 = load i64, ptr %t6821
  %r6823 = call i64 @rt_st(i64 %r6822)
  store i64 %r6823, ptr %t6824
  store i64 1, ptr %t6825
  %r6826 = load i64, ptr %t6824
  %r6827 = load i64, ptr %t6825
  %r6828 = call i64 @rt_wsub(i64 %r6826, i64 %r6827, i64 7)
  store i64 %r6828, ptr %t6829
  %r6830 = load i64, ptr %t6829
  %r6831 = call i64 @rt_set_st(i64 %r6820,i64 %r6830)
  store i64 %r6831, ptr %t6832
  store i64 0, ptr %t6833
  %r6834 = load i64, ptr %t6833
  ret i64 %r6834
}
define i64 @rt_raw_alloc(i64 %a153) {
entry:
  %t6835 = alloca i64
  %t6837 = alloca i64
  %t6839 = alloca i64
  %t6841 = alloca i64
  %t6842 = alloca i64
  %t6847 = alloca i64
  %t6854 = alloca i64
  %t6850 = alloca i64
  %t6857 = alloca i64
  %t6858 = alloca i64
  %t6863 = alloca i64
  %t6871 = alloca i64
  %t6866 = alloca i64
  %t6872 = alloca i64
  %t6875 = alloca i64
  %t6880 = alloca i64
  %t6882 = alloca i64
  %t6884 = alloca i64
  %t6885 = alloca i64
  %t6890 = alloca i64
  %t6898 = alloca i64
  %t6893 = alloca i64
  %t6899 = alloca i64
  %t6901 = alloca i64
  %t6904 = alloca i64
  %t6905 = alloca i64
  %t6909 = alloca i64
  %t6912 = alloca i64
  %t6914 = alloca i64
  store i64 %a153, ptr %t6835
  %r6836 = load i64, ptr %t6835
  store i64 %r6836, ptr %t6837
  %r6838 = load i64, ptr %t6837
  store i64 %r6838, ptr %t6839
  %r6840 = load i64, ptr %t6839
  store i64 %r6840, ptr %t6841
  store i64 0, ptr %t6842
  %r6843 = load i64, ptr %t6841
  %r6844 = load i64, ptr %t6842
  %r6845 = icmp eq i64 %r6843, %r6844
  %r6846 = zext i1 %r6845 to i64
  store i64 %r6846, ptr %t6847
  %r6848 = load i64, ptr %t6847
  %r6849 = icmp ne i64 %r6848, 0
  store i64 zeroinitializer, ptr %t6850
  br i1 %r6849, label %L6851, label %L6853
L6851:
  store i64 1, ptr %t6854
  %r6855 = load i64, ptr %t6854
  store i64 %r6855, ptr %t6839
  store i64 0, ptr %t6850
  br label %L6853
L6853:
  %r6856 = load i64, ptr %t6839
  store i64 %r6856, ptr %t6857
  store i64 0, ptr %t6858
  %r6859 = load i64, ptr %t6857
  %r6860 = load i64, ptr %t6858
  %r6861 = icmp slt i64 %r6859, %r6860
  %r6862 = zext i1 %r6861 to i64
  store i64 %r6862, ptr %t6863
  %r6864 = load i64, ptr %t6863
  %r6865 = icmp ne i64 %r6864, 0
  store i64 zeroinitializer, ptr %t6866
  br i1 %r6865, label %L6867, label %L6869
L6867:
  %r6870 = call i64 @rt_sv_fail()
  store i64 %r6870, ptr %t6871
  store i64 0, ptr %t6866
  br label %L6869
L6869:
  store i64 1, ptr %t6872
  %r6873 = load i64, ptr %t6872
  %r6874 = load i64, ptr %t6839
  store i64 %r6874, ptr %t6875
  %r6876 = load i64, ptr %t6875
  %r6877 = load i64, ptr %t6872
  %r6878 = load i64, ptr %t6875
  %r6879 = call i64 @calloc(i64 %r6877, i64 %r6878)
  store i64 %r6879, ptr %t6880
  %r6881 = load i64, ptr %t6880
  store i64 %r6881, ptr %t6882
  %r6883 = load i64, ptr %t6882
  store i64 %r6883, ptr %t6884
  store i64 0, ptr %t6885
  %r6886 = load i64, ptr %t6884
  %r6887 = load i64, ptr %t6885
  %r6888 = icmp eq i64 %r6886, %r6887
  %r6889 = zext i1 %r6888 to i64
  store i64 %r6889, ptr %t6890
  %r6891 = load i64, ptr %t6890
  %r6892 = icmp ne i64 %r6891, 0
  store i64 zeroinitializer, ptr %t6893
  br i1 %r6892, label %L6894, label %L6896
L6894:
  %r6897 = call i64 @rt_sv_fail()
  store i64 %r6897, ptr %t6898
  store i64 0, ptr %t6893
  br label %L6896
L6896:
  store i64 10, ptr %t6899
  %r6900 = load i64, ptr %t6899
  store i64 10, ptr %t6901
  %r6902 = load i64, ptr %t6901
  %r6903 = call i64 @rt_st(i64 %r6902)
  store i64 %r6903, ptr %t6904
  store i64 1, ptr %t6905
  %r6906 = load i64, ptr %t6904
  %r6907 = load i64, ptr %t6905
  %r6908 = call i64 @rt_wadd(i64 %r6906, i64 %r6907, i64 7)
  store i64 %r6908, ptr %t6909
  %r6910 = load i64, ptr %t6909
  %r6911 = call i64 @rt_set_st(i64 %r6900,i64 %r6910)
  store i64 %r6911, ptr %t6912
  %r6913 = load i64, ptr %t6882
  store i64 %r6913, ptr %t6914
  %r6915 = load i64, ptr %t6914
  ret i64 %r6915
}
define i64 @rt_raw_free(i64 %a154) {
entry:
  %t6916 = alloca i64
  %t6918 = alloca i64
  %t6921 = alloca i64
  %t6923 = alloca i64
  %t6926 = alloca i64
  %t6927 = alloca i64
  %t6931 = alloca i64
  %t6934 = alloca i64
  %t6935 = alloca i64
  store i64 %a154, ptr %t6916
  %r6917 = load i64, ptr %t6916
  store i64 %r6917, ptr %t6918
  %r6919 = load i64, ptr %t6918
  %r6920 = load i64, ptr %t6918
  call void @free(i64 %r6920)
  store i64 10, ptr %t6921
  %r6922 = load i64, ptr %t6921
  store i64 10, ptr %t6923
  %r6924 = load i64, ptr %t6923
  %r6925 = call i64 @rt_st(i64 %r6924)
  store i64 %r6925, ptr %t6926
  store i64 1, ptr %t6927
  %r6928 = load i64, ptr %t6926
  %r6929 = load i64, ptr %t6927
  %r6930 = call i64 @rt_wsub(i64 %r6928, i64 %r6929, i64 7)
  store i64 %r6930, ptr %t6931
  %r6932 = load i64, ptr %t6931
  %r6933 = call i64 @rt_set_st(i64 %r6922,i64 %r6932)
  store i64 %r6933, ptr %t6934
  store i64 0, ptr %t6935
  %r6936 = load i64, ptr %t6935
  ret i64 %r6936
}
define i64 @rt_raw_read8(i64 %a155) {
entry:
  %t6937 = alloca i64
  %t6939 = alloca i64
  %t6942 = alloca i64
  store i64 %a155, ptr %t6937
  %r6938 = load i64, ptr %t6937
  store i64 %r6938, ptr %t6939
  %r6940 = load i64, ptr %t6939
  %r6941 = call i64 @rt_peek8(i64 %r6940)
  store i64 %r6941, ptr %t6942
  %r6943 = load i64, ptr %t6942
  ret i64 %r6943
}
define i64 @rt_raw_write8(i64 %a156,i64 %a157) {
entry:
  %t6944 = alloca i64
  %t6945 = alloca i64
  %t6947 = alloca i64
  %t6950 = alloca i64
  %t6953 = alloca i64
  %t6954 = alloca i64
  store i64 %a156, ptr %t6944
  store i64 %a157, ptr %t6945
  %r6946 = load i64, ptr %t6944
  store i64 %r6946, ptr %t6947
  %r6948 = load i64, ptr %t6947
  %r6949 = load i64, ptr %t6945
  store i64 %r6949, ptr %t6950
  %r6951 = load i64, ptr %t6950
  %r6952 = call i64 @rt_poke8(i64 %r6948,i64 %r6951)
  store i64 %r6952, ptr %t6953
  store i64 0, ptr %t6954
  %r6955 = load i64, ptr %t6954
  ret i64 %r6955
}
define i64 @rt_raw_read64(i64 %a158) {
entry:
  %t6956 = alloca i64
  %t6958 = alloca i64
  %t6961 = alloca i64
  store i64 %a158, ptr %t6956
  %r6957 = load i64, ptr %t6956
  store i64 %r6957, ptr %t6958
  %r6959 = load i64, ptr %t6958
  %r6960 = call i64 @rt_peek(i64 %r6959)
  store i64 %r6960, ptr %t6961
  %r6962 = load i64, ptr %t6961
  ret i64 %r6962
}
define i64 @rt_raw_write64(i64 %a159,i64 %a160) {
entry:
  %t6963 = alloca i64
  %t6964 = alloca i64
  %t6966 = alloca i64
  %t6969 = alloca i64
  %t6972 = alloca i64
  %t6973 = alloca i64
  store i64 %a159, ptr %t6963
  store i64 %a160, ptr %t6964
  %r6965 = load i64, ptr %t6963
  store i64 %r6965, ptr %t6966
  %r6967 = load i64, ptr %t6966
  %r6968 = load i64, ptr %t6964
  store i64 %r6968, ptr %t6969
  %r6970 = load i64, ptr %t6969
  %r6971 = call i64 @rt_poke(i64 %r6967,i64 %r6970)
  store i64 %r6971, ptr %t6972
  store i64 0, ptr %t6973
  %r6974 = load i64, ptr %t6973
  ret i64 %r6974
}
define i64 @rt_raw_copy(i64 %a161,i64 %a162,i64 %a163) {
entry:
  %t6975 = alloca i64
  %t6976 = alloca i64
  %t6977 = alloca i64
  %t6979 = alloca i64
  %t6982 = alloca i64
  %t6985 = alloca i64
  %t6991 = alloca i64
  %t6992 = alloca i64
  store i64 %a161, ptr %t6975
  store i64 %a162, ptr %t6976
  store i64 %a163, ptr %t6977
  %r6978 = load i64, ptr %t6975
  store i64 %r6978, ptr %t6979
  %r6980 = load i64, ptr %t6979
  %r6981 = load i64, ptr %t6976
  store i64 %r6981, ptr %t6982
  %r6983 = load i64, ptr %t6982
  %r6984 = load i64, ptr %t6977
  store i64 %r6984, ptr %t6985
  %r6986 = load i64, ptr %t6985
  %r6987 = load i64, ptr %t6979
  %r6988 = load i64, ptr %t6982
  %r6989 = load i64, ptr %t6985
  %r6990 = call i64 @memmove(i64 %r6987, i64 %r6988, i64 %r6989)
  store i64 %r6990, ptr %t6991
  store i64 0, ptr %t6992
  %r6993 = load i64, ptr %t6992
  ret i64 %r6993
}
define i64 @rt_raw_string_addr(i64 %a164) {
entry:
  %t6994 = alloca i64
  %t6996 = alloca i64
  %t6999 = alloca i64
  %t7001 = alloca i64
  %t7004 = alloca i64
  %t7007 = alloca i64
  store i64 %a164, ptr %t6994
  %r6995 = load i64, ptr %t6994
  store i64 %r6995, ptr %t6996
  %r6997 = load i64, ptr %t6996
  %r6998 = call i64 @rt_sv_obj(i64 %r6997)
  store i64 %r6998, ptr %t6999
  %r7000 = load i64, ptr %t6999
  store i64 2, ptr %t7001
  %r7002 = load i64, ptr %t7001
  %r7003 = call i64 @rt_at(i64 %r7000,i64 %r7002)
  store i64 %r7003, ptr %t7004
  %r7005 = load i64, ptr %t7004
  %r7006 = call i64 @rt_peek(i64 %r7005)
  store i64 %r7006, ptr %t7007
  %r7008 = load i64, ptr %t7007
  ret i64 %r7008
}
define i64 @rt_raw_string_from(i64 %a165,i64 %a166) {
entry:
  %t7009 = alloca i64
  %t7010 = alloca i64
  %t7012 = alloca i64
  %t7013 = alloca i64
  %t7018 = alloca i64
  %t7026 = alloca i64
  %t7021 = alloca i64
  %t7028 = alloca i64
  %t7030 = alloca i64
  %t7032 = alloca i64
  %t7033 = alloca i64
  %t7038 = alloca i64
  %t7046 = alloca i64
  %t7049 = alloca i64
  %t7051 = alloca i64
  %t7053 = alloca i64
  %t7056 = alloca i64
  %t7059 = alloca i64
  %t7061 = alloca i64
  %t7063 = alloca i64
  %t7066 = alloca i64
  %t7069 = alloca i64
  %t7072 = alloca i64
  %t7075 = alloca i64
  %t7081 = alloca i64
  %t7083 = alloca i64
  %t7086 = alloca i64
  %t7089 = alloca i64
  %t7041 = alloca i64
  %t7091 = alloca i64
  store i64 %a165, ptr %t7009
  store i64 %a166, ptr %t7010
  %r7011 = load i64, ptr %t7010
  store i64 %r7011, ptr %t7012
  store i64 0, ptr %t7013
  %r7014 = load i64, ptr %t7012
  %r7015 = load i64, ptr %t7013
  %r7016 = icmp slt i64 %r7014, %r7015
  %r7017 = zext i1 %r7016 to i64
  store i64 %r7017, ptr %t7018
  %r7019 = load i64, ptr %t7018
  %r7020 = icmp ne i64 %r7019, 0
  store i64 zeroinitializer, ptr %t7021
  br i1 %r7020, label %L7022, label %L7024
L7022:
  %r7025 = call i64 @rt_sv_fail()
  store i64 %r7025, ptr %t7026
  store i64 0, ptr %t7021
  br label %L7024
L7024:
  %r7027 = call i64 @rt_str_new()
  store i64 %r7027, ptr %t7028
  %r7029 = load i64, ptr %t7028
  store i64 %r7029, ptr %t7030
  %r7031 = load i64, ptr %t7010
  store i64 %r7031, ptr %t7032
  store i64 0, ptr %t7033
  %r7034 = load i64, ptr %t7032
  %r7035 = load i64, ptr %t7033
  %r7036 = icmp ne i64 %r7034, %r7035
  %r7037 = zext i1 %r7036 to i64
  store i64 %r7037, ptr %t7038
  %r7039 = load i64, ptr %t7038
  %r7040 = icmp ne i64 %r7039, 0
  store i64 zeroinitializer, ptr %t7041
  br i1 %r7040, label %L7042, label %L7044
L7042:
  %r7045 = load i64, ptr %t7030
  store i64 %r7045, ptr %t7046
  %r7047 = load i64, ptr %t7046
  %r7048 = call i64 @rt_sv_obj(i64 %r7047)
  store i64 %r7048, ptr %t7049
  %r7050 = load i64, ptr %t7049
  store i64 %r7050, ptr %t7051
  %r7052 = load i64, ptr %t7051
  store i64 %r7052, ptr %t7053
  %r7054 = load i64, ptr %t7053
  %r7055 = load i64, ptr %t7010
  store i64 %r7055, ptr %t7056
  %r7057 = load i64, ptr %t7056
  %r7058 = call i64 @rt_s_reserve(i64 %r7054,i64 %r7057)
  store i64 %r7058, ptr %t7059
  %r7060 = load i64, ptr %t7051
  store i64 %r7060, ptr %t7061
  %r7062 = load i64, ptr %t7061
  store i64 2, ptr %t7063
  %r7064 = load i64, ptr %t7063
  %r7065 = call i64 @rt_at(i64 %r7062,i64 %r7064)
  store i64 %r7065, ptr %t7066
  %r7067 = load i64, ptr %t7066
  %r7068 = call i64 @rt_peek(i64 %r7067)
  store i64 %r7068, ptr %t7069
  %r7070 = load i64, ptr %t7069
  %r7071 = load i64, ptr %t7009
  store i64 %r7071, ptr %t7072
  %r7073 = load i64, ptr %t7072
  %r7074 = load i64, ptr %t7010
  store i64 %r7074, ptr %t7075
  %r7076 = load i64, ptr %t7075
  %r7077 = load i64, ptr %t7069
  %r7078 = load i64, ptr %t7072
  %r7079 = load i64, ptr %t7075
  %r7080 = call i64 @memcpy(i64 %r7077, i64 %r7078, i64 %r7079)
  store i64 %r7080, ptr %t7081
  %r7082 = load i64, ptr %t7051
  store i64 %r7082, ptr %t7083
  %r7084 = load i64, ptr %t7083
  %r7085 = load i64, ptr %t7010
  store i64 %r7085, ptr %t7086
  %r7087 = load i64, ptr %t7086
  %r7088 = call i64 @rt_poke(i64 %r7084,i64 %r7087)
  store i64 %r7088, ptr %t7089
  store i64 0, ptr %t7041
  br label %L7044
L7044:
  %r7090 = load i64, ptr %t7030
  store i64 %r7090, ptr %t7091
  %r7092 = load i64, ptr %t7091
  ret i64 %r7092
}
define i64 @rt_fn_copy(i64 %a167) {
entry:
  %t7093 = alloca i64
  %t7095 = alloca i64
  %t7096 = alloca i64
  %t7101 = alloca i64
  %t7103 = alloca i64
  %t7109 = alloca i64
  %t7110 = alloca i64
  %t7115 = alloca i64
  %t7124 = alloca i64
  %t7119 = alloca i64
  %t7128 = alloca i64
  %t7129 = alloca i64
  %t7133 = alloca i64
  %t7136 = alloca i64
  %t7137 = alloca i64
  %t7141 = alloca i64
  %t7144 = alloca i64
  %t7145 = alloca i64
  %t7149 = alloca i64
  %t7152 = alloca i64
  %t7154 = alloca i64
  store i64 %a167, ptr %t7093
  %r7094 = load i64, ptr %t7093
  store i64 %r7094, ptr %t7095
  store i64 0, ptr %t7096
  %r7097 = load i64, ptr %t7095
  %r7098 = load i64, ptr %t7096
  %r7099 = icmp eq i64 %r7097, %r7098
  %r7100 = zext i1 %r7099 to i64
  store i64 %r7100, ptr %t7101
  %r7102 = load i64, ptr %t7101
  store i64 %r7102, ptr %t7103
  %r7104 = load i64, ptr %t7103
  %r7105 = icmp ne i64 %r7104, 0
  br i1 %r7105, label %L7107, label %L7106
L7106:
  %r7108 = load i64, ptr %t7093
  store i64 %r7108, ptr %t7109
  store i64 -1, ptr %t7110
  %r7111 = load i64, ptr %t7109
  %r7112 = load i64, ptr %t7110
  %r7113 = icmp eq i64 %r7111, %r7112
  %r7114 = zext i1 %r7113 to i64
  store i64 %r7114, ptr %t7115
  %r7116 = load i64, ptr %t7115
  store i64 %r7116, ptr %t7103
  br label %L7107
L7107:
  %r7117 = load i64, ptr %t7103
  %r7118 = icmp ne i64 %r7117, 0
  store i64 zeroinitializer, ptr %t7119
  br i1 %r7118, label %L7120, label %L7122
L7120:
  %r7123 = load i64, ptr %t7093
  store i64 %r7123, ptr %t7124
  %r7125 = load i64, ptr %t7124
  ret i64 %r7125
L7126:
  store i64 0, ptr %t7119
  br label %L7122
L7122:
  %r7127 = load i64, ptr %t7093
  store i64 %r7127, ptr %t7128
  store i64 8, ptr %t7129
  %r7130 = load i64, ptr %t7128
  %r7131 = load i64, ptr %t7129
  %r7132 = call i64 @rt_wadd(i64 %r7130, i64 %r7131, i64 7)
  store i64 %r7132, ptr %t7133
  %r7134 = load i64, ptr %t7133
  %r7135 = load i64, ptr %t7093
  store i64 %r7135, ptr %t7136
  store i64 8, ptr %t7137
  %r7138 = load i64, ptr %t7136
  %r7139 = load i64, ptr %t7137
  %r7140 = call i64 @rt_wadd(i64 %r7138, i64 %r7139, i64 7)
  store i64 %r7140, ptr %t7141
  %r7142 = load i64, ptr %t7141
  %r7143 = call i64 @rt_peek(i64 %r7142)
  store i64 %r7143, ptr %t7144
  store i64 1, ptr %t7145
  %r7146 = load i64, ptr %t7144
  %r7147 = load i64, ptr %t7145
  %r7148 = call i64 @rt_wadd(i64 %r7146, i64 %r7147, i64 7)
  store i64 %r7148, ptr %t7149
  %r7150 = load i64, ptr %t7149
  %r7151 = call i64 @rt_poke(i64 %r7134,i64 %r7150)
  store i64 %r7151, ptr %t7152
  %r7153 = load i64, ptr %t7093
  store i64 %r7153, ptr %t7154
  %r7155 = load i64, ptr %t7154
  ret i64 %r7155
}
define i64 @rt_fn_free(i64 %a168) {
entry:
  %t7156 = alloca i64
  %t7158 = alloca i64
  %t7159 = alloca i64
  %t7164 = alloca i64
  %t7166 = alloca i64
  %t7172 = alloca i64
  %t7173 = alloca i64
  %t7178 = alloca i64
  %t7186 = alloca i64
  %t7182 = alloca i64
  %t7190 = alloca i64
  %t7191 = alloca i64
  %t7195 = alloca i64
  %t7198 = alloca i64
  %t7199 = alloca i64
  %t7203 = alloca i64
  %t7205 = alloca i64
  %t7207 = alloca i64
  %t7208 = alloca i64
  %t7213 = alloca i64
  %t7221 = alloca i64
  %t7222 = alloca i64
  %t7226 = alloca i64
  %t7229 = alloca i64
  %t7232 = alloca i64
  %t7233 = alloca i64
  %t7216 = alloca i64
  %t7237 = alloca i64
  %t7238 = alloca i64
  %t7242 = alloca i64
  %t7245 = alloca i64
  %t7247 = alloca i64
  %t7249 = alloca i64
  %t7250 = alloca i64
  %t7255 = alloca i64
  %t7263 = alloca i64
  %t7266 = alloca i64
  %t7268 = alloca i64
  %t7258 = alloca i64
  %t7274 = alloca i64
  %t7277 = alloca i64
  store i64 %a168, ptr %t7156
  %r7157 = load i64, ptr %t7156
  store i64 %r7157, ptr %t7158
  store i64 0, ptr %t7159
  %r7160 = load i64, ptr %t7158
  %r7161 = load i64, ptr %t7159
  %r7162 = icmp eq i64 %r7160, %r7161
  %r7163 = zext i1 %r7162 to i64
  store i64 %r7163, ptr %t7164
  %r7165 = load i64, ptr %t7164
  store i64 %r7165, ptr %t7166
  %r7167 = load i64, ptr %t7166
  %r7168 = icmp ne i64 %r7167, 0
  br i1 %r7168, label %L7170, label %L7169
L7169:
  %r7171 = load i64, ptr %t7156
  store i64 %r7171, ptr %t7172
  store i64 -1, ptr %t7173
  %r7174 = load i64, ptr %t7172
  %r7175 = load i64, ptr %t7173
  %r7176 = icmp eq i64 %r7174, %r7175
  %r7177 = zext i1 %r7176 to i64
  store i64 %r7177, ptr %t7178
  %r7179 = load i64, ptr %t7178
  store i64 %r7179, ptr %t7166
  br label %L7170
L7170:
  %r7180 = load i64, ptr %t7166
  %r7181 = icmp ne i64 %r7180, 0
  store i64 zeroinitializer, ptr %t7182
  br i1 %r7181, label %L7183, label %L7185
L7183:
  store i64 0, ptr %t7186
  %r7187 = load i64, ptr %t7186
  ret i64 %r7187
L7188:
  store i64 0, ptr %t7182
  br label %L7185
L7185:
  %r7189 = load i64, ptr %t7156
  store i64 %r7189, ptr %t7190
  store i64 8, ptr %t7191
  %r7192 = load i64, ptr %t7190
  %r7193 = load i64, ptr %t7191
  %r7194 = call i64 @rt_wadd(i64 %r7192, i64 %r7193, i64 7)
  store i64 %r7194, ptr %t7195
  %r7196 = load i64, ptr %t7195
  %r7197 = call i64 @rt_peek(i64 %r7196)
  store i64 %r7197, ptr %t7198
  store i64 1, ptr %t7199
  %r7200 = load i64, ptr %t7198
  %r7201 = load i64, ptr %t7199
  %r7202 = call i64 @rt_wsub(i64 %r7200, i64 %r7201, i64 7)
  store i64 %r7202, ptr %t7203
  %r7204 = load i64, ptr %t7203
  store i64 %r7204, ptr %t7205
  %r7206 = load i64, ptr %t7205
  store i64 %r7206, ptr %t7207
  store i64 0, ptr %t7208
  %r7209 = load i64, ptr %t7207
  %r7210 = load i64, ptr %t7208
  %r7211 = icmp sgt i64 %r7209, %r7210
  %r7212 = zext i1 %r7211 to i64
  store i64 %r7212, ptr %t7213
  %r7214 = load i64, ptr %t7213
  %r7215 = icmp ne i64 %r7214, 0
  store i64 zeroinitializer, ptr %t7216
  br i1 %r7215, label %L7217, label %L7219
L7217:
  %r7220 = load i64, ptr %t7156
  store i64 %r7220, ptr %t7221
  store i64 8, ptr %t7222
  %r7223 = load i64, ptr %t7221
  %r7224 = load i64, ptr %t7222
  %r7225 = call i64 @rt_wadd(i64 %r7223, i64 %r7224, i64 7)
  store i64 %r7225, ptr %t7226
  %r7227 = load i64, ptr %t7226
  %r7228 = load i64, ptr %t7205
  store i64 %r7228, ptr %t7229
  %r7230 = load i64, ptr %t7229
  %r7231 = call i64 @rt_poke(i64 %r7227,i64 %r7230)
  store i64 %r7231, ptr %t7232
  store i64 0, ptr %t7233
  %r7234 = load i64, ptr %t7233
  ret i64 %r7234
L7235:
  store i64 0, ptr %t7216
  br label %L7219
L7219:
  %r7236 = load i64, ptr %t7156
  store i64 %r7236, ptr %t7237
  store i64 16, ptr %t7238
  %r7239 = load i64, ptr %t7237
  %r7240 = load i64, ptr %t7238
  %r7241 = call i64 @rt_wadd(i64 %r7239, i64 %r7240, i64 7)
  store i64 %r7241, ptr %t7242
  %r7243 = load i64, ptr %t7242
  %r7244 = call i64 @rt_peek(i64 %r7243)
  store i64 %r7244, ptr %t7245
  %r7246 = load i64, ptr %t7245
  store i64 %r7246, ptr %t7247
  %r7248 = load i64, ptr %t7247
  store i64 %r7248, ptr %t7249
  store i64 0, ptr %t7250
  %r7251 = load i64, ptr %t7249
  %r7252 = load i64, ptr %t7250
  %r7253 = icmp ne i64 %r7251, %r7252
  %r7254 = zext i1 %r7253 to i64
  store i64 %r7254, ptr %t7255
  %r7256 = load i64, ptr %t7255
  %r7257 = icmp ne i64 %r7256, 0
  store i64 zeroinitializer, ptr %t7258
  br i1 %r7257, label %L7259, label %L7261
L7259:
  %r7262 = load i64, ptr %t7247
  store i64 %r7262, ptr %t7263
  %r7264 = load i64, ptr %t7263
  %r7265 = load i64, ptr %t7156
  store i64 %r7265, ptr %t7266
  %r7267 = load i64, ptr %t7266
  store i64 0, ptr %t7268
  %r7269 = load i64, ptr %t7268
  %r7270 = load i64, ptr %t7263
  %r7271 = load i64, ptr %t7266
  %r7272 = load i64, ptr %t7268
  call void @tr_call2v(i64 %r7270, i64 %r7271, i64 %r7272)
  store i64 0, ptr %t7258
  br label %L7261
L7261:
  %r7273 = load i64, ptr %t7156
  store i64 %r7273, ptr %t7274
  %r7275 = load i64, ptr %t7274
  %r7276 = call i64 @rt_box_free(i64 %r7275)
  store i64 %r7276, ptr %t7277
  %r7278 = load i64, ptr %t7277
  ret i64 %r7278
}
define i64 @rt_set_hooks(i64 %a169,i64 %a170) {
entry:
  %t7279 = alloca i64
  %t7280 = alloca i64
  %t7281 = alloca i64
  %t7284 = alloca i64
  %t7287 = alloca i64
  %t7288 = alloca i64
  %t7291 = alloca i64
  %t7294 = alloca i64
  store i64 %a169, ptr %t7279
  store i64 %a170, ptr %t7280
  store i64 11, ptr %t7281
  %r7282 = load i64, ptr %t7281
  %r7283 = load i64, ptr %t7279
  store i64 %r7283, ptr %t7284
  %r7285 = load i64, ptr %t7284
  %r7286 = call i64 @rt_set_st(i64 %r7282,i64 %r7285)
  store i64 %r7286, ptr %t7287
  store i64 12, ptr %t7288
  %r7289 = load i64, ptr %t7288
  %r7290 = load i64, ptr %t7280
  store i64 %r7290, ptr %t7291
  %r7292 = load i64, ptr %t7291
  %r7293 = call i64 @rt_set_st(i64 %r7289,i64 %r7292)
  store i64 %r7293, ptr %t7294
  ret i64 0
}
define i64 @rt_export_enter(i64 %a171,i64 %a172) {
entry:
  %t7295 = alloca i64
  %t7296 = alloca i64
  %t7297 = alloca i64
  %t7300 = alloca i64
  %t7301 = alloca i64
  %t7306 = alloca i64
  %t7313 = alloca i64
  %t7309 = alloca i64
  %t7317 = alloca i64
  %t7320 = alloca i64
  %t7323 = alloca i64
  %t7324 = alloca i64
  store i64 %a171, ptr %t7295
  store i64 %a172, ptr %t7296
  store i64 11, ptr %t7297
  %r7298 = load i64, ptr %t7297
  %r7299 = call i64 @rt_st(i64 %r7298)
  store i64 %r7299, ptr %t7300
  store i64 0, ptr %t7301
  %r7302 = load i64, ptr %t7300
  %r7303 = load i64, ptr %t7301
  %r7304 = icmp ne i64 %r7302, %r7303
  %r7305 = zext i1 %r7304 to i64
  store i64 %r7305, ptr %t7306
  %r7307 = load i64, ptr %t7306
  %r7308 = icmp ne i64 %r7307, 0
  store i64 zeroinitializer, ptr %t7309
  br i1 %r7308, label %L7310, label %L7312
L7310:
  store i64 0, ptr %t7313
  %r7314 = load i64, ptr %t7313
  ret i64 %r7314
L7315:
  store i64 0, ptr %t7309
  br label %L7312
L7312:
  %r7316 = load i64, ptr %t7295
  store i64 %r7316, ptr %t7317
  %r7318 = load i64, ptr %t7317
  %r7319 = load i64, ptr %t7296
  store i64 %r7319, ptr %t7320
  %r7321 = load i64, ptr %t7320
  %r7322 = call i64 @rt_set_hooks(i64 %r7318,i64 %r7321)
  store i64 %r7322, ptr %t7323
  store i64 1, ptr %t7324
  %r7325 = load i64, ptr %t7324
  ret i64 %r7325
}
define i64 @rt_export_leave(i64 %a173) {
entry:
  %t7326 = alloca i64
  %t7328 = alloca i64
  %t7329 = alloca i64
  %t7334 = alloca i64
  %t7337 = alloca i64
  %t7342 = alloca i64
  %t7345 = alloca i64
  %t7346 = alloca i64
  %t7351 = alloca i64
  %t7353 = alloca i64
  %t7358 = alloca i64
  %t7361 = alloca i64
  %t7362 = alloca i64
  %t7367 = alloca i64
  %t7370 = alloca i64
  %t7375 = alloca i64
  %t7378 = alloca i64
  %t7379 = alloca i64
  %t7384 = alloca i64
  %t7393 = alloca i64
  %t7395 = alloca i64
  %t7397 = alloca i64
  %t7398 = alloca i64
  %t7403 = alloca i64
  %t7411 = alloca i64
  %t7406 = alloca i64
  %t7388 = alloca i64
  %t7414 = alloca i64
  %t7415 = alloca i64
  %t7417 = alloca i64
  %t7422 = alloca i64
  %t7423 = alloca i64
  %t7428 = alloca i64
  %t7432 = alloca i64
  %t7434 = alloca i64
  %t7437 = alloca i64
  %t7438 = alloca i64
  %t7442 = alloca i64
  store i64 %a173, ptr %t7326
  %r7327 = load i64, ptr %t7326
  store i64 %r7327, ptr %t7328
  store i64 0, ptr %t7329
  %r7330 = load i64, ptr %t7328
  %r7331 = load i64, ptr %t7329
  %r7332 = icmp eq i64 %r7330, %r7331
  %r7333 = zext i1 %r7332 to i64
  store i64 %r7333, ptr %t7334
  %r7335 = load i64, ptr %t7334
  %r7336 = icmp ne i64 %r7335, 0
  store i64 zeroinitializer, ptr %t7337
  br i1 %r7336, label %L7338, label %L7340
L7338:
  ret i64 0
L7341:
  store i64 0, ptr %t7337
  br label %L7340
L7340:
  store i64 4, ptr %t7342
  %r7343 = load i64, ptr %t7342
  %r7344 = call i64 @rt_st(i64 %r7343)
  store i64 %r7344, ptr %t7345
  store i64 0, ptr %t7346
  %r7347 = load i64, ptr %t7345
  %r7348 = load i64, ptr %t7346
  %r7349 = icmp ne i64 %r7347, %r7348
  %r7350 = zext i1 %r7349 to i64
  store i64 %r7350, ptr %t7351
  %r7352 = load i64, ptr %t7351
  store i64 %r7352, ptr %t7353
  %r7354 = load i64, ptr %t7353
  %r7355 = icmp ne i64 %r7354, 0
  br i1 %r7355, label %L7357, label %L7356
L7356:
  store i64 9, ptr %t7358
  %r7359 = load i64, ptr %t7358
  %r7360 = call i64 @rt_st(i64 %r7359)
  store i64 %r7360, ptr %t7361
  store i64 0, ptr %t7362
  %r7363 = load i64, ptr %t7361
  %r7364 = load i64, ptr %t7362
  %r7365 = icmp ne i64 %r7363, %r7364
  %r7366 = zext i1 %r7365 to i64
  store i64 %r7366, ptr %t7367
  %r7368 = load i64, ptr %t7367
  store i64 %r7368, ptr %t7353
  br label %L7357
L7357:
  %r7369 = load i64, ptr %t7353
  store i64 %r7369, ptr %t7370
  %r7371 = load i64, ptr %t7370
  %r7372 = icmp ne i64 %r7371, 0
  br i1 %r7372, label %L7374, label %L7373
L7373:
  store i64 10, ptr %t7375
  %r7376 = load i64, ptr %t7375
  %r7377 = call i64 @rt_st(i64 %r7376)
  store i64 %r7377, ptr %t7378
  store i64 0, ptr %t7379
  %r7380 = load i64, ptr %t7378
  %r7381 = load i64, ptr %t7379
  %r7382 = icmp ne i64 %r7380, %r7381
  %r7383 = zext i1 %r7382 to i64
  store i64 %r7383, ptr %t7384
  %r7385 = load i64, ptr %t7384
  store i64 %r7385, ptr %t7370
  br label %L7374
L7374:
  %r7386 = load i64, ptr %t7370
  %r7387 = icmp ne i64 %r7386, 0
  store i64 zeroinitializer, ptr %t7388
  br i1 %r7387, label %L7389, label %L7391
L7389:
  %r7392 = call i64 @tr_stats_wanted()
  store i64 %r7392, ptr %t7393
  %r7394 = load i64, ptr %t7393
  store i64 %r7394, ptr %t7395
  %r7396 = load i64, ptr %t7395
  store i64 %r7396, ptr %t7397
  store i64 0, ptr %t7398
  %r7399 = load i64, ptr %t7397
  %r7400 = load i64, ptr %t7398
  %r7401 = icmp ne i64 %r7399, %r7400
  %r7402 = zext i1 %r7401 to i64
  store i64 %r7402, ptr %t7403
  %r7404 = load i64, ptr %t7403
  %r7405 = icmp ne i64 %r7404, 0
  store i64 zeroinitializer, ptr %t7406
  br i1 %r7405, label %L7407, label %L7409
L7407:
  %r7410 = call i64 @rt_report_leak()
  store i64 %r7410, ptr %t7411
  store i64 0, ptr %t7406
  br label %L7409
L7409:
  %r7412 = load i64, ptr %t7406
  store i64 %r7412, ptr %t7388
  br label %L7391
L7391:
  %r7413 = call i64 @rt_free_tables()
  store i64 %r7413, ptr %t7414
  store i64 0, ptr %t7415
  %r7416 = load i64, ptr %t7415
  store i64 %r7416, ptr %t7417
  br label %L7418
L7418:
  %r7421 = load i64, ptr %t7417
  store i64 %r7421, ptr %t7422
  store i64 16, ptr %t7423
  %r7424 = load i64, ptr %t7422
  %r7425 = load i64, ptr %t7423
  %r7426 = icmp slt i64 %r7424, %r7425
  %r7427 = zext i1 %r7426 to i64
  store i64 %r7427, ptr %t7428
  %r7429 = load i64, ptr %t7428
  %r7430 = icmp ne i64 %r7429, 0
  br i1 %r7430, label %L7419, label %L7420
L7419:
  %r7431 = load i64, ptr %t7417
  store i64 %r7431, ptr %t7432
  %r7433 = load i64, ptr %t7432
  store i64 0, ptr %t7434
  %r7435 = load i64, ptr %t7434
  %r7436 = call i64 @rt_set_st(i64 %r7433,i64 %r7435)
  store i64 %r7436, ptr %t7437
  store i64 1, ptr %t7438
  %r7439 = load i64, ptr %t7417
  %r7440 = load i64, ptr %t7438
  %r7441 = call i64 @rt_wadd(i64 %r7439, i64 %r7440, i64 7)
  store i64 %r7441, ptr %t7442
  %r7443 = load i64, ptr %t7442
  store i64 %r7443, ptr %t7417
  br label %L7418
L7420:
  ret i64 0
}
define i64 @rt_runtime_init() {
entry:
  %t7445 = alloca i64
  %t7447 = alloca i64
  %t7449 = alloca i64
  %t7450 = alloca i64
  %t7455 = alloca i64
  %t7462 = alloca i64
  %t7464 = alloca i64
  %t7467 = alloca i64
  %t7468 = alloca i64
  %t7470 = alloca i64
  %t7473 = alloca i64
  %t7458 = alloca i64
  %r7444 = call i64 @tr_stats_wanted()
  store i64 %r7444, ptr %t7445
  %r7446 = load i64, ptr %t7445
  store i64 %r7446, ptr %t7447
  %r7448 = load i64, ptr %t7447
  store i64 %r7448, ptr %t7449
  store i64 0, ptr %t7450
  %r7451 = load i64, ptr %t7449
  %r7452 = load i64, ptr %t7450
  %r7453 = icmp ne i64 %r7451, %r7452
  %r7454 = zext i1 %r7453 to i64
  store i64 %r7454, ptr %t7455
  %r7456 = load i64, ptr %t7455
  %r7457 = icmp ne i64 %r7456, 0
  store i64 zeroinitializer, ptr %t7458
  br i1 %r7457, label %L7459, label %L7461
L7459:
  store i64 13, ptr %t7462
  %r7463 = load i64, ptr %t7462
  store i64 1, ptr %t7464
  %r7465 = load i64, ptr %t7464
  %r7466 = call i64 @rt_set_st(i64 %r7463,i64 %r7465)
  store i64 %r7466, ptr %t7467
  store i64 3, ptr %t7468
  %r7469 = load i64, ptr %t7468
  store i64 1, ptr %t7470
  %r7471 = load i64, ptr %t7470
  %r7472 = call i64 @rt_set_shared(i64 %r7469,i64 %r7471)
  store i64 %r7472, ptr %t7473
  call void @tr_at_exit()
  store i64 0, ptr %t7458
  br label %L7461
L7461:
  %r7474 = load i64, ptr %t7458
  ret i64 %r7474
}
define i64 @rt_set_stats(i64 %a174) {
entry:
  %t7475 = alloca i64
  %t7476 = alloca i64
  %t7479 = alloca i64
  %t7482 = alloca i64
  store i64 %a174, ptr %t7475
  store i64 13, ptr %t7476
  %r7477 = load i64, ptr %t7476
  %r7478 = load i64, ptr %t7475
  store i64 %r7478, ptr %t7479
  %r7480 = load i64, ptr %t7479
  %r7481 = call i64 @rt_set_st(i64 %r7477,i64 %r7480)
  store i64 %r7481, ptr %t7482
  ret i64 0
}
define i64 @rt_runtime_finish() {
entry:
  %t7483 = alloca i64
  %t7486 = alloca i64
  %t7487 = alloca i64
  %t7492 = alloca i64
  %t7495 = alloca i64
  %t7501 = alloca i64
  %t7502 = alloca i64
  %t7505 = alloca i64
  %t7508 = alloca i64
  %t7510 = alloca i64
  %t7511 = alloca i64
  %t7514 = alloca i64
  %t7517 = alloca i64
  %t7519 = alloca i64
  %t7520 = alloca i64
  %t7523 = alloca i64
  %t7526 = alloca i64
  %t7528 = alloca i64
  %t7529 = alloca i64
  %t7532 = alloca i64
  %t7535 = alloca i64
  %t7537 = alloca i64
  %t7538 = alloca i64
  %t7541 = alloca i64
  %t7544 = alloca i64
  %t7545 = alloca i64
  %t7548 = alloca i64
  store i64 13, ptr %t7483
  %r7484 = load i64, ptr %t7483
  %r7485 = call i64 @rt_st(i64 %r7484)
  store i64 %r7485, ptr %t7486
  store i64 0, ptr %t7487
  %r7488 = load i64, ptr %t7486
  %r7489 = load i64, ptr %t7487
  %r7490 = icmp eq i64 %r7488, %r7489
  %r7491 = zext i1 %r7490 to i64
  store i64 %r7491, ptr %t7492
  %r7493 = load i64, ptr %t7492
  %r7494 = icmp ne i64 %r7493, 0
  store i64 zeroinitializer, ptr %t7495
  br i1 %r7494, label %L7496, label %L7498
L7496:
  ret i64 0
L7499:
  store i64 0, ptr %t7495
  br label %L7498
L7498:
  %r7500 = call i64 @rt_m_stats_a()
  store i64 %r7500, ptr %t7501
  store i64 4, ptr %t7502
  %r7503 = load i64, ptr %t7502
  %r7504 = call i64 @rt_st(i64 %r7503)
  store i64 %r7504, ptr %t7505
  %r7506 = load i64, ptr %t7505
  %r7507 = call i64 @rt_err_int(i64 %r7506)
  store i64 %r7507, ptr %t7508
  %r7509 = call i64 @rt_m_stats_b()
  store i64 %r7509, ptr %t7510
  store i64 9, ptr %t7511
  %r7512 = load i64, ptr %t7511
  %r7513 = call i64 @rt_st(i64 %r7512)
  store i64 %r7513, ptr %t7514
  %r7515 = load i64, ptr %t7514
  %r7516 = call i64 @rt_err_int(i64 %r7515)
  store i64 %r7516, ptr %t7517
  %r7518 = call i64 @rt_m_stats_c()
  store i64 %r7518, ptr %t7519
  store i64 10, ptr %t7520
  %r7521 = load i64, ptr %t7520
  %r7522 = call i64 @rt_st(i64 %r7521)
  store i64 %r7522, ptr %t7523
  %r7524 = load i64, ptr %t7523
  %r7525 = call i64 @rt_err_int(i64 %r7524)
  store i64 %r7525, ptr %t7526
  %r7527 = call i64 @rt_m_stats_d()
  store i64 %r7527, ptr %t7528
  store i64 1, ptr %t7529
  %r7530 = load i64, ptr %t7529
  %r7531 = call i64 @rt_st(i64 %r7530)
  store i64 %r7531, ptr %t7532
  %r7533 = load i64, ptr %t7532
  %r7534 = call i64 @rt_err_int(i64 %r7533)
  store i64 %r7534, ptr %t7535
  %r7536 = call i64 @rt_m_stats_b()
  store i64 %r7536, ptr %t7537
  store i64 6, ptr %t7538
  %r7539 = load i64, ptr %t7538
  %r7540 = call i64 @rt_st(i64 %r7539)
  store i64 %r7540, ptr %t7541
  %r7542 = load i64, ptr %t7541
  %r7543 = call i64 @rt_err_int(i64 %r7542)
  store i64 %r7543, ptr %t7544
  store i64 10, ptr %t7545
  %r7546 = load i64, ptr %t7545
  %r7547 = call i64 @rt_err(i64 %r7546)
  store i64 %r7547, ptr %t7548
  ret i64 0
}
define i64 @rt_m_task_args() {
entry:
  %t7549 = alloca i64
  %t7552 = alloca i64
  %t7553 = alloca i64
  %t7556 = alloca i64
  %t7557 = alloca i64
  %t7560 = alloca i64
  %t7561 = alloca i64
  %t7564 = alloca i64
  %t7565 = alloca i64
  %t7568 = alloca i64
  %t7569 = alloca i64
  %t7572 = alloca i64
  %t7573 = alloca i64
  %t7576 = alloca i64
  %t7577 = alloca i64
  %t7580 = alloca i64
  %t7581 = alloca i64
  %t7584 = alloca i64
  %t7585 = alloca i64
  %t7588 = alloca i64
  %t7589 = alloca i64
  %t7592 = alloca i64
  %t7593 = alloca i64
  %t7596 = alloca i64
  %t7597 = alloca i64
  %t7600 = alloca i64
  %t7601 = alloca i64
  %t7604 = alloca i64
  %t7605 = alloca i64
  %t7608 = alloca i64
  %t7609 = alloca i64
  %t7612 = alloca i64
  %t7613 = alloca i64
  %t7616 = alloca i64
  %t7617 = alloca i64
  %t7620 = alloca i64
  %t7621 = alloca i64
  %t7624 = alloca i64
  %t7625 = alloca i64
  %t7628 = alloca i64
  %t7629 = alloca i64
  %t7632 = alloca i64
  %t7633 = alloca i64
  %t7636 = alloca i64
  %t7637 = alloca i64
  %t7640 = alloca i64
  %t7641 = alloca i64
  %t7644 = alloca i64
  %t7645 = alloca i64
  %t7648 = alloca i64
  %t7649 = alloca i64
  %t7652 = alloca i64
  %t7653 = alloca i64
  %t7656 = alloca i64
  store i64 105, ptr %t7549
  %r7550 = load i64, ptr %t7549
  %r7551 = call i64 @rt_err(i64 %r7550)
  store i64 %r7551, ptr %t7552
  store i64 110, ptr %t7553
  %r7554 = load i64, ptr %t7553
  %r7555 = call i64 @rt_err(i64 %r7554)
  store i64 %r7555, ptr %t7556
  store i64 118, ptr %t7557
  %r7558 = load i64, ptr %t7557
  %r7559 = call i64 @rt_err(i64 %r7558)
  store i64 %r7559, ptr %t7560
  store i64 97, ptr %t7561
  %r7562 = load i64, ptr %t7561
  %r7563 = call i64 @rt_err(i64 %r7562)
  store i64 %r7563, ptr %t7564
  store i64 108, ptr %t7565
  %r7566 = load i64, ptr %t7565
  %r7567 = call i64 @rt_err(i64 %r7566)
  store i64 %r7567, ptr %t7568
  store i64 105, ptr %t7569
  %r7570 = load i64, ptr %t7569
  %r7571 = call i64 @rt_err(i64 %r7570)
  store i64 %r7571, ptr %t7572
  store i64 100, ptr %t7573
  %r7574 = load i64, ptr %t7573
  %r7575 = call i64 @rt_err(i64 %r7574)
  store i64 %r7575, ptr %t7576
  store i64 32, ptr %t7577
  %r7578 = load i64, ptr %t7577
  %r7579 = call i64 @rt_err(i64 %r7578)
  store i64 %r7579, ptr %t7580
  store i64 116, ptr %t7581
  %r7582 = load i64, ptr %t7581
  %r7583 = call i64 @rt_err(i64 %r7582)
  store i64 %r7583, ptr %t7584
  store i64 97, ptr %t7585
  %r7586 = load i64, ptr %t7585
  %r7587 = call i64 @rt_err(i64 %r7586)
  store i64 %r7587, ptr %t7588
  store i64 115, ptr %t7589
  %r7590 = load i64, ptr %t7589
  %r7591 = call i64 @rt_err(i64 %r7590)
  store i64 %r7591, ptr %t7592
  store i64 107, ptr %t7593
  %r7594 = load i64, ptr %t7593
  %r7595 = call i64 @rt_err(i64 %r7594)
  store i64 %r7595, ptr %t7596
  store i64 32, ptr %t7597
  %r7598 = load i64, ptr %t7597
  %r7599 = call i64 @rt_err(i64 %r7598)
  store i64 %r7599, ptr %t7600
  store i64 97, ptr %t7601
  %r7602 = load i64, ptr %t7601
  %r7603 = call i64 @rt_err(i64 %r7602)
  store i64 %r7603, ptr %t7604
  store i64 114, ptr %t7605
  %r7606 = load i64, ptr %t7605
  %r7607 = call i64 @rt_err(i64 %r7606)
  store i64 %r7607, ptr %t7608
  store i64 103, ptr %t7609
  %r7610 = load i64, ptr %t7609
  %r7611 = call i64 @rt_err(i64 %r7610)
  store i64 %r7611, ptr %t7612
  store i64 117, ptr %t7613
  %r7614 = load i64, ptr %t7613
  %r7615 = call i64 @rt_err(i64 %r7614)
  store i64 %r7615, ptr %t7616
  store i64 109, ptr %t7617
  %r7618 = load i64, ptr %t7617
  %r7619 = call i64 @rt_err(i64 %r7618)
  store i64 %r7619, ptr %t7620
  store i64 101, ptr %t7621
  %r7622 = load i64, ptr %t7621
  %r7623 = call i64 @rt_err(i64 %r7622)
  store i64 %r7623, ptr %t7624
  store i64 110, ptr %t7625
  %r7626 = load i64, ptr %t7625
  %r7627 = call i64 @rt_err(i64 %r7626)
  store i64 %r7627, ptr %t7628
  store i64 116, ptr %t7629
  %r7630 = load i64, ptr %t7629
  %r7631 = call i64 @rt_err(i64 %r7630)
  store i64 %r7631, ptr %t7632
  store i64 32, ptr %t7633
  %r7634 = load i64, ptr %t7633
  %r7635 = call i64 @rt_err(i64 %r7634)
  store i64 %r7635, ptr %t7636
  store i64 97, ptr %t7637
  %r7638 = load i64, ptr %t7637
  %r7639 = call i64 @rt_err(i64 %r7638)
  store i64 %r7639, ptr %t7640
  store i64 114, ptr %t7641
  %r7642 = load i64, ptr %t7641
  %r7643 = call i64 @rt_err(i64 %r7642)
  store i64 %r7643, ptr %t7644
  store i64 114, ptr %t7645
  %r7646 = load i64, ptr %t7645
  %r7647 = call i64 @rt_err(i64 %r7646)
  store i64 %r7647, ptr %t7648
  store i64 97, ptr %t7649
  %r7650 = load i64, ptr %t7649
  %r7651 = call i64 @rt_err(i64 %r7650)
  store i64 %r7651, ptr %t7652
  store i64 121, ptr %t7653
  %r7654 = load i64, ptr %t7653
  %r7655 = call i64 @rt_err(i64 %r7654)
  store i64 %r7655, ptr %t7656
  ret i64 0
}
define i64 @rt_m_task_alloc() {
entry:
  %t7657 = alloca i64
  %t7660 = alloca i64
  %t7661 = alloca i64
  %t7664 = alloca i64
  %t7665 = alloca i64
  %t7668 = alloca i64
  %t7669 = alloca i64
  %t7672 = alloca i64
  %t7673 = alloca i64
  %t7676 = alloca i64
  %t7677 = alloca i64
  %t7680 = alloca i64
  %t7681 = alloca i64
  %t7684 = alloca i64
  %t7685 = alloca i64
  %t7688 = alloca i64
  %t7689 = alloca i64
  %t7692 = alloca i64
  %t7693 = alloca i64
  %t7696 = alloca i64
  %t7697 = alloca i64
  %t7700 = alloca i64
  %t7701 = alloca i64
  %t7704 = alloca i64
  %t7705 = alloca i64
  %t7708 = alloca i64
  %t7709 = alloca i64
  %t7712 = alloca i64
  %t7713 = alloca i64
  %t7716 = alloca i64
  %t7717 = alloca i64
  %t7720 = alloca i64
  %t7721 = alloca i64
  %t7724 = alloca i64
  %t7725 = alloca i64
  %t7728 = alloca i64
  %t7729 = alloca i64
  %t7732 = alloca i64
  %t7733 = alloca i64
  %t7736 = alloca i64
  %t7737 = alloca i64
  %t7740 = alloca i64
  %t7741 = alloca i64
  %t7744 = alloca i64
  store i64 116, ptr %t7657
  %r7658 = load i64, ptr %t7657
  %r7659 = call i64 @rt_err(i64 %r7658)
  store i64 %r7659, ptr %t7660
  store i64 97, ptr %t7661
  %r7662 = load i64, ptr %t7661
  %r7663 = call i64 @rt_err(i64 %r7662)
  store i64 %r7663, ptr %t7664
  store i64 115, ptr %t7665
  %r7666 = load i64, ptr %t7665
  %r7667 = call i64 @rt_err(i64 %r7666)
  store i64 %r7667, ptr %t7668
  store i64 107, ptr %t7669
  %r7670 = load i64, ptr %t7669
  %r7671 = call i64 @rt_err(i64 %r7670)
  store i64 %r7671, ptr %t7672
  store i64 32, ptr %t7673
  %r7674 = load i64, ptr %t7673
  %r7675 = call i64 @rt_err(i64 %r7674)
  store i64 %r7675, ptr %t7676
  store i64 97, ptr %t7677
  %r7678 = load i64, ptr %t7677
  %r7679 = call i64 @rt_err(i64 %r7678)
  store i64 %r7679, ptr %t7680
  store i64 108, ptr %t7681
  %r7682 = load i64, ptr %t7681
  %r7683 = call i64 @rt_err(i64 %r7682)
  store i64 %r7683, ptr %t7684
  store i64 108, ptr %t7685
  %r7686 = load i64, ptr %t7685
  %r7687 = call i64 @rt_err(i64 %r7686)
  store i64 %r7687, ptr %t7688
  store i64 111, ptr %t7689
  %r7690 = load i64, ptr %t7689
  %r7691 = call i64 @rt_err(i64 %r7690)
  store i64 %r7691, ptr %t7692
  store i64 99, ptr %t7693
  %r7694 = load i64, ptr %t7693
  %r7695 = call i64 @rt_err(i64 %r7694)
  store i64 %r7695, ptr %t7696
  store i64 97, ptr %t7697
  %r7698 = load i64, ptr %t7697
  %r7699 = call i64 @rt_err(i64 %r7698)
  store i64 %r7699, ptr %t7700
  store i64 116, ptr %t7701
  %r7702 = load i64, ptr %t7701
  %r7703 = call i64 @rt_err(i64 %r7702)
  store i64 %r7703, ptr %t7704
  store i64 105, ptr %t7705
  %r7706 = load i64, ptr %t7705
  %r7707 = call i64 @rt_err(i64 %r7706)
  store i64 %r7707, ptr %t7708
  store i64 111, ptr %t7709
  %r7710 = load i64, ptr %t7709
  %r7711 = call i64 @rt_err(i64 %r7710)
  store i64 %r7711, ptr %t7712
  store i64 110, ptr %t7713
  %r7714 = load i64, ptr %t7713
  %r7715 = call i64 @rt_err(i64 %r7714)
  store i64 %r7715, ptr %t7716
  store i64 32, ptr %t7717
  %r7718 = load i64, ptr %t7717
  %r7719 = call i64 @rt_err(i64 %r7718)
  store i64 %r7719, ptr %t7720
  store i64 102, ptr %t7721
  %r7722 = load i64, ptr %t7721
  %r7723 = call i64 @rt_err(i64 %r7722)
  store i64 %r7723, ptr %t7724
  store i64 97, ptr %t7725
  %r7726 = load i64, ptr %t7725
  %r7727 = call i64 @rt_err(i64 %r7726)
  store i64 %r7727, ptr %t7728
  store i64 105, ptr %t7729
  %r7730 = load i64, ptr %t7729
  %r7731 = call i64 @rt_err(i64 %r7730)
  store i64 %r7731, ptr %t7732
  store i64 108, ptr %t7733
  %r7734 = load i64, ptr %t7733
  %r7735 = call i64 @rt_err(i64 %r7734)
  store i64 %r7735, ptr %t7736
  store i64 101, ptr %t7737
  %r7738 = load i64, ptr %t7737
  %r7739 = call i64 @rt_err(i64 %r7738)
  store i64 %r7739, ptr %t7740
  store i64 100, ptr %t7741
  %r7742 = load i64, ptr %t7741
  %r7743 = call i64 @rt_err(i64 %r7742)
  store i64 %r7743, ptr %t7744
  ret i64 0
}
define i64 @rt_m_task_input() {
entry:
  %t7745 = alloca i64
  %t7748 = alloca i64
  %t7749 = alloca i64
  %t7752 = alloca i64
  %t7753 = alloca i64
  %t7756 = alloca i64
  %t7757 = alloca i64
  %t7760 = alloca i64
  %t7761 = alloca i64
  %t7764 = alloca i64
  %t7765 = alloca i64
  %t7768 = alloca i64
  %t7769 = alloca i64
  %t7772 = alloca i64
  %t7773 = alloca i64
  %t7776 = alloca i64
  %t7777 = alloca i64
  %t7780 = alloca i64
  %t7781 = alloca i64
  %t7784 = alloca i64
  %t7785 = alloca i64
  %t7788 = alloca i64
  %t7789 = alloca i64
  %t7792 = alloca i64
  %t7793 = alloca i64
  %t7796 = alloca i64
  %t7797 = alloca i64
  %t7800 = alloca i64
  %t7801 = alloca i64
  %t7804 = alloca i64
  %t7805 = alloca i64
  %t7808 = alloca i64
  %t7809 = alloca i64
  %t7812 = alloca i64
  %t7813 = alloca i64
  %t7816 = alloca i64
  %t7817 = alloca i64
  %t7820 = alloca i64
  %t7821 = alloca i64
  %t7824 = alloca i64
  %t7825 = alloca i64
  %t7828 = alloca i64
  %t7829 = alloca i64
  %t7832 = alloca i64
  %t7833 = alloca i64
  %t7836 = alloca i64
  %t7837 = alloca i64
  %t7840 = alloca i64
  %t7841 = alloca i64
  %t7844 = alloca i64
  %t7845 = alloca i64
  %t7848 = alloca i64
  %t7849 = alloca i64
  %t7852 = alloca i64
  %t7853 = alloca i64
  %t7856 = alloca i64
  %t7857 = alloca i64
  %t7860 = alloca i64
  %t7861 = alloca i64
  %t7864 = alloca i64
  %t7865 = alloca i64
  %t7868 = alloca i64
  store i64 116, ptr %t7745
  %r7746 = load i64, ptr %t7745
  %r7747 = call i64 @rt_err(i64 %r7746)
  store i64 %r7747, ptr %t7748
  store i64 97, ptr %t7749
  %r7750 = load i64, ptr %t7749
  %r7751 = call i64 @rt_err(i64 %r7750)
  store i64 %r7751, ptr %t7752
  store i64 115, ptr %t7753
  %r7754 = load i64, ptr %t7753
  %r7755 = call i64 @rt_err(i64 %r7754)
  store i64 %r7755, ptr %t7756
  store i64 107, ptr %t7757
  %r7758 = load i64, ptr %t7757
  %r7759 = call i64 @rt_err(i64 %r7758)
  store i64 %r7759, ptr %t7760
  store i64 32, ptr %t7761
  %r7762 = load i64, ptr %t7761
  %r7763 = call i64 @rt_err(i64 %r7762)
  store i64 %r7763, ptr %t7764
  store i64 97, ptr %t7765
  %r7766 = load i64, ptr %t7765
  %r7767 = call i64 @rt_err(i64 %r7766)
  store i64 %r7767, ptr %t7768
  store i64 114, ptr %t7769
  %r7770 = load i64, ptr %t7769
  %r7771 = call i64 @rt_err(i64 %r7770)
  store i64 %r7771, ptr %t7772
  store i64 103, ptr %t7773
  %r7774 = load i64, ptr %t7773
  %r7775 = call i64 @rt_err(i64 %r7774)
  store i64 %r7775, ptr %t7776
  store i64 117, ptr %t7777
  %r7778 = load i64, ptr %t7777
  %r7779 = call i64 @rt_err(i64 %r7778)
  store i64 %r7779, ptr %t7780
  store i64 109, ptr %t7781
  %r7782 = load i64, ptr %t7781
  %r7783 = call i64 @rt_err(i64 %r7782)
  store i64 %r7783, ptr %t7784
  store i64 101, ptr %t7785
  %r7786 = load i64, ptr %t7785
  %r7787 = call i64 @rt_err(i64 %r7786)
  store i64 %r7787, ptr %t7788
  store i64 110, ptr %t7789
  %r7790 = load i64, ptr %t7789
  %r7791 = call i64 @rt_err(i64 %r7790)
  store i64 %r7791, ptr %t7792
  store i64 116, ptr %t7793
  %r7794 = load i64, ptr %t7793
  %r7795 = call i64 @rt_err(i64 %r7794)
  store i64 %r7795, ptr %t7796
  store i64 32, ptr %t7797
  %r7798 = load i64, ptr %t7797
  %r7799 = call i64 @rt_err(i64 %r7798)
  store i64 %r7799, ptr %t7800
  store i64 97, ptr %t7801
  %r7802 = load i64, ptr %t7801
  %r7803 = call i64 @rt_err(i64 %r7802)
  store i64 %r7803, ptr %t7804
  store i64 108, ptr %t7805
  %r7806 = load i64, ptr %t7805
  %r7807 = call i64 @rt_err(i64 %r7806)
  store i64 %r7807, ptr %t7808
  store i64 108, ptr %t7809
  %r7810 = load i64, ptr %t7809
  %r7811 = call i64 @rt_err(i64 %r7810)
  store i64 %r7811, ptr %t7812
  store i64 111, ptr %t7813
  %r7814 = load i64, ptr %t7813
  %r7815 = call i64 @rt_err(i64 %r7814)
  store i64 %r7815, ptr %t7816
  store i64 99, ptr %t7817
  %r7818 = load i64, ptr %t7817
  %r7819 = call i64 @rt_err(i64 %r7818)
  store i64 %r7819, ptr %t7820
  store i64 97, ptr %t7821
  %r7822 = load i64, ptr %t7821
  %r7823 = call i64 @rt_err(i64 %r7822)
  store i64 %r7823, ptr %t7824
  store i64 116, ptr %t7825
  %r7826 = load i64, ptr %t7825
  %r7827 = call i64 @rt_err(i64 %r7826)
  store i64 %r7827, ptr %t7828
  store i64 105, ptr %t7829
  %r7830 = load i64, ptr %t7829
  %r7831 = call i64 @rt_err(i64 %r7830)
  store i64 %r7831, ptr %t7832
  store i64 111, ptr %t7833
  %r7834 = load i64, ptr %t7833
  %r7835 = call i64 @rt_err(i64 %r7834)
  store i64 %r7835, ptr %t7836
  store i64 110, ptr %t7837
  %r7838 = load i64, ptr %t7837
  %r7839 = call i64 @rt_err(i64 %r7838)
  store i64 %r7839, ptr %t7840
  store i64 32, ptr %t7841
  %r7842 = load i64, ptr %t7841
  %r7843 = call i64 @rt_err(i64 %r7842)
  store i64 %r7843, ptr %t7844
  store i64 102, ptr %t7845
  %r7846 = load i64, ptr %t7845
  %r7847 = call i64 @rt_err(i64 %r7846)
  store i64 %r7847, ptr %t7848
  store i64 97, ptr %t7849
  %r7850 = load i64, ptr %t7849
  %r7851 = call i64 @rt_err(i64 %r7850)
  store i64 %r7851, ptr %t7852
  store i64 105, ptr %t7853
  %r7854 = load i64, ptr %t7853
  %r7855 = call i64 @rt_err(i64 %r7854)
  store i64 %r7855, ptr %t7856
  store i64 108, ptr %t7857
  %r7858 = load i64, ptr %t7857
  %r7859 = call i64 @rt_err(i64 %r7858)
  store i64 %r7859, ptr %t7860
  store i64 101, ptr %t7861
  %r7862 = load i64, ptr %t7861
  %r7863 = call i64 @rt_err(i64 %r7862)
  store i64 %r7863, ptr %t7864
  store i64 100, ptr %t7865
  %r7866 = load i64, ptr %t7865
  %r7867 = call i64 @rt_err(i64 %r7866)
  store i64 %r7867, ptr %t7868
  ret i64 0
}
define i64 @rt_m_task_start() {
entry:
  %t7869 = alloca i64
  %t7872 = alloca i64
  %t7873 = alloca i64
  %t7876 = alloca i64
  %t7877 = alloca i64
  %t7880 = alloca i64
  %t7881 = alloca i64
  %t7884 = alloca i64
  %t7885 = alloca i64
  %t7888 = alloca i64
  %t7889 = alloca i64
  %t7892 = alloca i64
  %t7893 = alloca i64
  %t7896 = alloca i64
  %t7897 = alloca i64
  %t7900 = alloca i64
  %t7901 = alloca i64
  %t7904 = alloca i64
  %t7905 = alloca i64
  %t7908 = alloca i64
  %t7909 = alloca i64
  %t7912 = alloca i64
  %t7913 = alloca i64
  %t7916 = alloca i64
  %t7917 = alloca i64
  %t7920 = alloca i64
  %t7921 = alloca i64
  %t7924 = alloca i64
  %t7925 = alloca i64
  %t7928 = alloca i64
  %t7929 = alloca i64
  %t7932 = alloca i64
  %t7933 = alloca i64
  %t7936 = alloca i64
  %t7937 = alloca i64
  %t7940 = alloca i64
  %t7941 = alloca i64
  %t7944 = alloca i64
  %t7945 = alloca i64
  %t7948 = alloca i64
  %t7949 = alloca i64
  %t7952 = alloca i64
  %t7953 = alloca i64
  %t7956 = alloca i64
  store i64 119, ptr %t7869
  %r7870 = load i64, ptr %t7869
  %r7871 = call i64 @rt_err(i64 %r7870)
  store i64 %r7871, ptr %t7872
  store i64 111, ptr %t7873
  %r7874 = load i64, ptr %t7873
  %r7875 = call i64 @rt_err(i64 %r7874)
  store i64 %r7875, ptr %t7876
  store i64 114, ptr %t7877
  %r7878 = load i64, ptr %t7877
  %r7879 = call i64 @rt_err(i64 %r7878)
  store i64 %r7879, ptr %t7880
  store i64 107, ptr %t7881
  %r7882 = load i64, ptr %t7881
  %r7883 = call i64 @rt_err(i64 %r7882)
  store i64 %r7883, ptr %t7884
  store i64 101, ptr %t7885
  %r7886 = load i64, ptr %t7885
  %r7887 = call i64 @rt_err(i64 %r7886)
  store i64 %r7887, ptr %t7888
  store i64 114, ptr %t7889
  %r7890 = load i64, ptr %t7889
  %r7891 = call i64 @rt_err(i64 %r7890)
  store i64 %r7891, ptr %t7892
  store i64 32, ptr %t7893
  %r7894 = load i64, ptr %t7893
  %r7895 = call i64 @rt_err(i64 %r7894)
  store i64 %r7895, ptr %t7896
  store i64 99, ptr %t7897
  %r7898 = load i64, ptr %t7897
  %r7899 = call i64 @rt_err(i64 %r7898)
  store i64 %r7899, ptr %t7900
  store i64 114, ptr %t7901
  %r7902 = load i64, ptr %t7901
  %r7903 = call i64 @rt_err(i64 %r7902)
  store i64 %r7903, ptr %t7904
  store i64 101, ptr %t7905
  %r7906 = load i64, ptr %t7905
  %r7907 = call i64 @rt_err(i64 %r7906)
  store i64 %r7907, ptr %t7908
  store i64 97, ptr %t7909
  %r7910 = load i64, ptr %t7909
  %r7911 = call i64 @rt_err(i64 %r7910)
  store i64 %r7911, ptr %t7912
  store i64 116, ptr %t7913
  %r7914 = load i64, ptr %t7913
  %r7915 = call i64 @rt_err(i64 %r7914)
  store i64 %r7915, ptr %t7916
  store i64 105, ptr %t7917
  %r7918 = load i64, ptr %t7917
  %r7919 = call i64 @rt_err(i64 %r7918)
  store i64 %r7919, ptr %t7920
  store i64 111, ptr %t7921
  %r7922 = load i64, ptr %t7921
  %r7923 = call i64 @rt_err(i64 %r7922)
  store i64 %r7923, ptr %t7924
  store i64 110, ptr %t7925
  %r7926 = load i64, ptr %t7925
  %r7927 = call i64 @rt_err(i64 %r7926)
  store i64 %r7927, ptr %t7928
  store i64 32, ptr %t7929
  %r7930 = load i64, ptr %t7929
  %r7931 = call i64 @rt_err(i64 %r7930)
  store i64 %r7931, ptr %t7932
  store i64 102, ptr %t7933
  %r7934 = load i64, ptr %t7933
  %r7935 = call i64 @rt_err(i64 %r7934)
  store i64 %r7935, ptr %t7936
  store i64 97, ptr %t7937
  %r7938 = load i64, ptr %t7937
  %r7939 = call i64 @rt_err(i64 %r7938)
  store i64 %r7939, ptr %t7940
  store i64 105, ptr %t7941
  %r7942 = load i64, ptr %t7941
  %r7943 = call i64 @rt_err(i64 %r7942)
  store i64 %r7943, ptr %t7944
  store i64 108, ptr %t7945
  %r7946 = load i64, ptr %t7945
  %r7947 = call i64 @rt_err(i64 %r7946)
  store i64 %r7947, ptr %t7948
  store i64 101, ptr %t7949
  %r7950 = load i64, ptr %t7949
  %r7951 = call i64 @rt_err(i64 %r7950)
  store i64 %r7951, ptr %t7952
  store i64 100, ptr %t7953
  %r7954 = load i64, ptr %t7953
  %r7955 = call i64 @rt_err(i64 %r7954)
  store i64 %r7955, ptr %t7956
  ret i64 0
}
define i64 @rt_m_task_join() {
entry:
  %t7957 = alloca i64
  %t7960 = alloca i64
  %t7961 = alloca i64
  %t7964 = alloca i64
  %t7965 = alloca i64
  %t7968 = alloca i64
  %t7969 = alloca i64
  %t7972 = alloca i64
  %t7973 = alloca i64
  %t7976 = alloca i64
  %t7977 = alloca i64
  %t7980 = alloca i64
  %t7981 = alloca i64
  %t7984 = alloca i64
  %t7985 = alloca i64
  %t7988 = alloca i64
  %t7989 = alloca i64
  %t7992 = alloca i64
  %t7993 = alloca i64
  %t7996 = alloca i64
  %t7997 = alloca i64
  %t8000 = alloca i64
  store i64 106, ptr %t7957
  %r7958 = load i64, ptr %t7957
  %r7959 = call i64 @rt_err(i64 %r7958)
  store i64 %r7959, ptr %t7960
  store i64 111, ptr %t7961
  %r7962 = load i64, ptr %t7961
  %r7963 = call i64 @rt_err(i64 %r7962)
  store i64 %r7963, ptr %t7964
  store i64 105, ptr %t7965
  %r7966 = load i64, ptr %t7965
  %r7967 = call i64 @rt_err(i64 %r7966)
  store i64 %r7967, ptr %t7968
  store i64 110, ptr %t7969
  %r7970 = load i64, ptr %t7969
  %r7971 = call i64 @rt_err(i64 %r7970)
  store i64 %r7971, ptr %t7972
  store i64 32, ptr %t7973
  %r7974 = load i64, ptr %t7973
  %r7975 = call i64 @rt_err(i64 %r7974)
  store i64 %r7975, ptr %t7976
  store i64 102, ptr %t7977
  %r7978 = load i64, ptr %t7977
  %r7979 = call i64 @rt_err(i64 %r7978)
  store i64 %r7979, ptr %t7980
  store i64 97, ptr %t7981
  %r7982 = load i64, ptr %t7981
  %r7983 = call i64 @rt_err(i64 %r7982)
  store i64 %r7983, ptr %t7984
  store i64 105, ptr %t7985
  %r7986 = load i64, ptr %t7985
  %r7987 = call i64 @rt_err(i64 %r7986)
  store i64 %r7987, ptr %t7988
  store i64 108, ptr %t7989
  %r7990 = load i64, ptr %t7989
  %r7991 = call i64 @rt_err(i64 %r7990)
  store i64 %r7991, ptr %t7992
  store i64 101, ptr %t7993
  %r7994 = load i64, ptr %t7993
  %r7995 = call i64 @rt_err(i64 %r7994)
  store i64 %r7995, ptr %t7996
  store i64 100, ptr %t7997
  %r7998 = load i64, ptr %t7997
  %r7999 = call i64 @rt_err(i64 %r7998)
  store i64 %r7999, ptr %t8000
  ret i64 0
}
define i64 @rt_m_sig_alloc() {
entry:
  %t8001 = alloca i64
  %t8004 = alloca i64
  %t8005 = alloca i64
  %t8008 = alloca i64
  %t8009 = alloca i64
  %t8012 = alloca i64
  %t8013 = alloca i64
  %t8016 = alloca i64
  %t8017 = alloca i64
  %t8020 = alloca i64
  %t8021 = alloca i64
  %t8024 = alloca i64
  %t8025 = alloca i64
  %t8028 = alloca i64
  %t8029 = alloca i64
  %t8032 = alloca i64
  %t8033 = alloca i64
  %t8036 = alloca i64
  %t8037 = alloca i64
  %t8040 = alloca i64
  %t8041 = alloca i64
  %t8044 = alloca i64
  %t8045 = alloca i64
  %t8048 = alloca i64
  %t8049 = alloca i64
  %t8052 = alloca i64
  %t8053 = alloca i64
  %t8056 = alloca i64
  %t8057 = alloca i64
  %t8060 = alloca i64
  %t8061 = alloca i64
  %t8064 = alloca i64
  %t8065 = alloca i64
  %t8068 = alloca i64
  %t8069 = alloca i64
  %t8072 = alloca i64
  %t8073 = alloca i64
  %t8076 = alloca i64
  %t8077 = alloca i64
  %t8080 = alloca i64
  %t8081 = alloca i64
  %t8084 = alloca i64
  %t8085 = alloca i64
  %t8088 = alloca i64
  %t8089 = alloca i64
  %t8092 = alloca i64
  %t8093 = alloca i64
  %t8096 = alloca i64
  store i64 115, ptr %t8001
  %r8002 = load i64, ptr %t8001
  %r8003 = call i64 @rt_err(i64 %r8002)
  store i64 %r8003, ptr %t8004
  store i64 105, ptr %t8005
  %r8006 = load i64, ptr %t8005
  %r8007 = call i64 @rt_err(i64 %r8006)
  store i64 %r8007, ptr %t8008
  store i64 103, ptr %t8009
  %r8010 = load i64, ptr %t8009
  %r8011 = call i64 @rt_err(i64 %r8010)
  store i64 %r8011, ptr %t8012
  store i64 110, ptr %t8013
  %r8014 = load i64, ptr %t8013
  %r8015 = call i64 @rt_err(i64 %r8014)
  store i64 %r8015, ptr %t8016
  store i64 97, ptr %t8017
  %r8018 = load i64, ptr %t8017
  %r8019 = call i64 @rt_err(i64 %r8018)
  store i64 %r8019, ptr %t8020
  store i64 108, ptr %t8021
  %r8022 = load i64, ptr %t8021
  %r8023 = call i64 @rt_err(i64 %r8022)
  store i64 %r8023, ptr %t8024
  store i64 32, ptr %t8025
  %r8026 = load i64, ptr %t8025
  %r8027 = call i64 @rt_err(i64 %r8026)
  store i64 %r8027, ptr %t8028
  store i64 97, ptr %t8029
  %r8030 = load i64, ptr %t8029
  %r8031 = call i64 @rt_err(i64 %r8030)
  store i64 %r8031, ptr %t8032
  store i64 108, ptr %t8033
  %r8034 = load i64, ptr %t8033
  %r8035 = call i64 @rt_err(i64 %r8034)
  store i64 %r8035, ptr %t8036
  store i64 108, ptr %t8037
  %r8038 = load i64, ptr %t8037
  %r8039 = call i64 @rt_err(i64 %r8038)
  store i64 %r8039, ptr %t8040
  store i64 111, ptr %t8041
  %r8042 = load i64, ptr %t8041
  %r8043 = call i64 @rt_err(i64 %r8042)
  store i64 %r8043, ptr %t8044
  store i64 99, ptr %t8045
  %r8046 = load i64, ptr %t8045
  %r8047 = call i64 @rt_err(i64 %r8046)
  store i64 %r8047, ptr %t8048
  store i64 97, ptr %t8049
  %r8050 = load i64, ptr %t8049
  %r8051 = call i64 @rt_err(i64 %r8050)
  store i64 %r8051, ptr %t8052
  store i64 116, ptr %t8053
  %r8054 = load i64, ptr %t8053
  %r8055 = call i64 @rt_err(i64 %r8054)
  store i64 %r8055, ptr %t8056
  store i64 105, ptr %t8057
  %r8058 = load i64, ptr %t8057
  %r8059 = call i64 @rt_err(i64 %r8058)
  store i64 %r8059, ptr %t8060
  store i64 111, ptr %t8061
  %r8062 = load i64, ptr %t8061
  %r8063 = call i64 @rt_err(i64 %r8062)
  store i64 %r8063, ptr %t8064
  store i64 110, ptr %t8065
  %r8066 = load i64, ptr %t8065
  %r8067 = call i64 @rt_err(i64 %r8066)
  store i64 %r8067, ptr %t8068
  store i64 32, ptr %t8069
  %r8070 = load i64, ptr %t8069
  %r8071 = call i64 @rt_err(i64 %r8070)
  store i64 %r8071, ptr %t8072
  store i64 102, ptr %t8073
  %r8074 = load i64, ptr %t8073
  %r8075 = call i64 @rt_err(i64 %r8074)
  store i64 %r8075, ptr %t8076
  store i64 97, ptr %t8077
  %r8078 = load i64, ptr %t8077
  %r8079 = call i64 @rt_err(i64 %r8078)
  store i64 %r8079, ptr %t8080
  store i64 105, ptr %t8081
  %r8082 = load i64, ptr %t8081
  %r8083 = call i64 @rt_err(i64 %r8082)
  store i64 %r8083, ptr %t8084
  store i64 108, ptr %t8085
  %r8086 = load i64, ptr %t8085
  %r8087 = call i64 @rt_err(i64 %r8086)
  store i64 %r8087, ptr %t8088
  store i64 101, ptr %t8089
  %r8090 = load i64, ptr %t8089
  %r8091 = call i64 @rt_err(i64 %r8090)
  store i64 %r8091, ptr %t8092
  store i64 100, ptr %t8093
  %r8094 = load i64, ptr %t8093
  %r8095 = call i64 @rt_err(i64 %r8094)
  store i64 %r8095, ptr %t8096
  ret i64 0
}
define i64 @rt_m_sig_wait() {
entry:
  %t8097 = alloca i64
  %t8100 = alloca i64
  %t8101 = alloca i64
  %t8104 = alloca i64
  %t8105 = alloca i64
  %t8108 = alloca i64
  %t8109 = alloca i64
  %t8112 = alloca i64
  %t8113 = alloca i64
  %t8116 = alloca i64
  %t8117 = alloca i64
  %t8120 = alloca i64
  %t8121 = alloca i64
  %t8124 = alloca i64
  %t8125 = alloca i64
  %t8128 = alloca i64
  %t8129 = alloca i64
  %t8132 = alloca i64
  %t8133 = alloca i64
  %t8136 = alloca i64
  %t8137 = alloca i64
  %t8140 = alloca i64
  %t8141 = alloca i64
  %t8144 = alloca i64
  %t8145 = alloca i64
  %t8148 = alloca i64
  %t8149 = alloca i64
  %t8152 = alloca i64
  %t8153 = alloca i64
  %t8156 = alloca i64
  %t8157 = alloca i64
  %t8160 = alloca i64
  %t8161 = alloca i64
  %t8164 = alloca i64
  %t8165 = alloca i64
  %t8168 = alloca i64
  store i64 115, ptr %t8097
  %r8098 = load i64, ptr %t8097
  %r8099 = call i64 @rt_err(i64 %r8098)
  store i64 %r8099, ptr %t8100
  store i64 105, ptr %t8101
  %r8102 = load i64, ptr %t8101
  %r8103 = call i64 @rt_err(i64 %r8102)
  store i64 %r8103, ptr %t8104
  store i64 103, ptr %t8105
  %r8106 = load i64, ptr %t8105
  %r8107 = call i64 @rt_err(i64 %r8106)
  store i64 %r8107, ptr %t8108
  store i64 110, ptr %t8109
  %r8110 = load i64, ptr %t8109
  %r8111 = call i64 @rt_err(i64 %r8110)
  store i64 %r8111, ptr %t8112
  store i64 97, ptr %t8113
  %r8114 = load i64, ptr %t8113
  %r8115 = call i64 @rt_err(i64 %r8114)
  store i64 %r8115, ptr %t8116
  store i64 108, ptr %t8117
  %r8118 = load i64, ptr %t8117
  %r8119 = call i64 @rt_err(i64 %r8118)
  store i64 %r8119, ptr %t8120
  store i64 32, ptr %t8121
  %r8122 = load i64, ptr %t8121
  %r8123 = call i64 @rt_err(i64 %r8122)
  store i64 %r8123, ptr %t8124
  store i64 119, ptr %t8125
  %r8126 = load i64, ptr %t8125
  %r8127 = call i64 @rt_err(i64 %r8126)
  store i64 %r8127, ptr %t8128
  store i64 97, ptr %t8129
  %r8130 = load i64, ptr %t8129
  %r8131 = call i64 @rt_err(i64 %r8130)
  store i64 %r8131, ptr %t8132
  store i64 105, ptr %t8133
  %r8134 = load i64, ptr %t8133
  %r8135 = call i64 @rt_err(i64 %r8134)
  store i64 %r8135, ptr %t8136
  store i64 116, ptr %t8137
  %r8138 = load i64, ptr %t8137
  %r8139 = call i64 @rt_err(i64 %r8138)
  store i64 %r8139, ptr %t8140
  store i64 32, ptr %t8141
  %r8142 = load i64, ptr %t8141
  %r8143 = call i64 @rt_err(i64 %r8142)
  store i64 %r8143, ptr %t8144
  store i64 102, ptr %t8145
  %r8146 = load i64, ptr %t8145
  %r8147 = call i64 @rt_err(i64 %r8146)
  store i64 %r8147, ptr %t8148
  store i64 97, ptr %t8149
  %r8150 = load i64, ptr %t8149
  %r8151 = call i64 @rt_err(i64 %r8150)
  store i64 %r8151, ptr %t8152
  store i64 105, ptr %t8153
  %r8154 = load i64, ptr %t8153
  %r8155 = call i64 @rt_err(i64 %r8154)
  store i64 %r8155, ptr %t8156
  store i64 108, ptr %t8157
  %r8158 = load i64, ptr %t8157
  %r8159 = call i64 @rt_err(i64 %r8158)
  store i64 %r8159, ptr %t8160
  store i64 101, ptr %t8161
  %r8162 = load i64, ptr %t8161
  %r8163 = call i64 @rt_err(i64 %r8162)
  store i64 %r8163, ptr %t8164
  store i64 100, ptr %t8165
  %r8166 = load i64, ptr %t8165
  %r8167 = call i64 @rt_err(i64 %r8166)
  store i64 %r8167, ptr %t8168
  ret i64 0
}
define i64 @rt_m_task_leak() {
entry:
  %t8169 = alloca i64
  %t8172 = alloca i64
  %t8173 = alloca i64
  %t8176 = alloca i64
  %t8177 = alloca i64
  %t8180 = alloca i64
  %t8181 = alloca i64
  %t8184 = alloca i64
  %t8185 = alloca i64
  %t8188 = alloca i64
  %t8189 = alloca i64
  %t8192 = alloca i64
  %t8193 = alloca i64
  %t8196 = alloca i64
  %t8197 = alloca i64
  %t8200 = alloca i64
  %t8201 = alloca i64
  %t8204 = alloca i64
  %t8205 = alloca i64
  %t8208 = alloca i64
  %t8209 = alloca i64
  %t8212 = alloca i64
  %t8213 = alloca i64
  %t8216 = alloca i64
  %t8217 = alloca i64
  %t8220 = alloca i64
  %t8221 = alloca i64
  %t8224 = alloca i64
  %t8225 = alloca i64
  %t8228 = alloca i64
  %t8229 = alloca i64
  %t8232 = alloca i64
  %t8233 = alloca i64
  %t8236 = alloca i64
  %t8237 = alloca i64
  %t8240 = alloca i64
  %t8241 = alloca i64
  %t8244 = alloca i64
  %t8245 = alloca i64
  %t8248 = alloca i64
  %t8249 = alloca i64
  %t8252 = alloca i64
  %t8253 = alloca i64
  %t8256 = alloca i64
  %t8257 = alloca i64
  %t8260 = alloca i64
  %t8261 = alloca i64
  %t8264 = alloca i64
  %t8265 = alloca i64
  %t8268 = alloca i64
  %t8269 = alloca i64
  %t8272 = alloca i64
  %t8273 = alloca i64
  %t8276 = alloca i64
  %t8277 = alloca i64
  %t8280 = alloca i64
  %t8281 = alloca i64
  %t8284 = alloca i64
  %t8285 = alloca i64
  %t8288 = alloca i64
  %t8289 = alloca i64
  %t8292 = alloca i64
  store i64 116, ptr %t8169
  %r8170 = load i64, ptr %t8169
  %r8171 = call i64 @rt_err(i64 %r8170)
  store i64 %r8171, ptr %t8172
  store i64 114, ptr %t8173
  %r8174 = load i64, ptr %t8173
  %r8175 = call i64 @rt_err(i64 %r8174)
  store i64 %r8175, ptr %t8176
  store i64 97, ptr %t8177
  %r8178 = load i64, ptr %t8177
  %r8179 = call i64 @rt_err(i64 %r8178)
  store i64 %r8179, ptr %t8180
  store i64 105, ptr %t8181
  %r8182 = load i64, ptr %t8181
  %r8183 = call i64 @rt_err(i64 %r8182)
  store i64 %r8183, ptr %t8184
  store i64 110, ptr %t8185
  %r8186 = load i64, ptr %t8185
  %r8187 = call i64 @rt_err(i64 %r8186)
  store i64 %r8187, ptr %t8188
  store i64 45, ptr %t8189
  %r8190 = load i64, ptr %t8189
  %r8191 = call i64 @rt_err(i64 %r8190)
  store i64 %r8191, ptr %t8192
  store i64 115, ptr %t8193
  %r8194 = load i64, ptr %t8193
  %r8195 = call i64 @rt_err(i64 %r8194)
  store i64 %r8195, ptr %t8196
  store i64 116, ptr %t8197
  %r8198 = load i64, ptr %t8197
  %r8199 = call i64 @rt_err(i64 %r8198)
  store i64 %r8199, ptr %t8200
  store i64 97, ptr %t8201
  %r8202 = load i64, ptr %t8201
  %r8203 = call i64 @rt_err(i64 %r8202)
  store i64 %r8203, ptr %t8204
  store i64 116, ptr %t8205
  %r8206 = load i64, ptr %t8205
  %r8207 = call i64 @rt_err(i64 %r8206)
  store i64 %r8207, ptr %t8208
  store i64 115, ptr %t8209
  %r8210 = load i64, ptr %t8209
  %r8211 = call i64 @rt_err(i64 %r8210)
  store i64 %r8211, ptr %t8212
  store i64 58, ptr %t8213
  %r8214 = load i64, ptr %t8213
  %r8215 = call i64 @rt_err(i64 %r8214)
  store i64 %r8215, ptr %t8216
  store i64 32, ptr %t8217
  %r8218 = load i64, ptr %t8217
  %r8219 = call i64 @rt_err(i64 %r8218)
  store i64 %r8219, ptr %t8220
  store i64 116, ptr %t8221
  %r8222 = load i64, ptr %t8221
  %r8223 = call i64 @rt_err(i64 %r8222)
  store i64 %r8223, ptr %t8224
  store i64 97, ptr %t8225
  %r8226 = load i64, ptr %t8225
  %r8227 = call i64 @rt_err(i64 %r8226)
  store i64 %r8227, ptr %t8228
  store i64 115, ptr %t8229
  %r8230 = load i64, ptr %t8229
  %r8231 = call i64 @rt_err(i64 %r8230)
  store i64 %r8231, ptr %t8232
  store i64 107, ptr %t8233
  %r8234 = load i64, ptr %t8233
  %r8235 = call i64 @rt_err(i64 %r8234)
  store i64 %r8235, ptr %t8236
  store i64 32, ptr %t8237
  %r8238 = load i64, ptr %t8237
  %r8239 = call i64 @rt_err(i64 %r8238)
  store i64 %r8239, ptr %t8240
  store i64 108, ptr %t8241
  %r8242 = load i64, ptr %t8241
  %r8243 = call i64 @rt_err(i64 %r8242)
  store i64 %r8243, ptr %t8244
  store i64 101, ptr %t8245
  %r8246 = load i64, ptr %t8245
  %r8247 = call i64 @rt_err(i64 %r8246)
  store i64 %r8247, ptr %t8248
  store i64 97, ptr %t8249
  %r8250 = load i64, ptr %t8249
  %r8251 = call i64 @rt_err(i64 %r8250)
  store i64 %r8251, ptr %t8252
  store i64 107, ptr %t8253
  %r8254 = load i64, ptr %t8253
  %r8255 = call i64 @rt_err(i64 %r8254)
  store i64 %r8255, ptr %t8256
  store i64 32, ptr %t8257
  %r8258 = load i64, ptr %t8257
  %r8259 = call i64 @rt_err(i64 %r8258)
  store i64 %r8259, ptr %t8260
  store i64 115, ptr %t8261
  %r8262 = load i64, ptr %t8261
  %r8263 = call i64 @rt_err(i64 %r8262)
  store i64 %r8263, ptr %t8264
  store i64 116, ptr %t8265
  %r8266 = load i64, ptr %t8265
  %r8267 = call i64 @rt_err(i64 %r8266)
  store i64 %r8267, ptr %t8268
  store i64 114, ptr %t8269
  %r8270 = load i64, ptr %t8269
  %r8271 = call i64 @rt_err(i64 %r8270)
  store i64 %r8271, ptr %t8272
  store i64 105, ptr %t8273
  %r8274 = load i64, ptr %t8273
  %r8275 = call i64 @rt_err(i64 %r8274)
  store i64 %r8275, ptr %t8276
  store i64 110, ptr %t8277
  %r8278 = load i64, ptr %t8277
  %r8279 = call i64 @rt_err(i64 %r8278)
  store i64 %r8279, ptr %t8280
  store i64 103, ptr %t8281
  %r8282 = load i64, ptr %t8281
  %r8283 = call i64 @rt_err(i64 %r8282)
  store i64 %r8283, ptr %t8284
  store i64 115, ptr %t8285
  %r8286 = load i64, ptr %t8285
  %r8287 = call i64 @rt_err(i64 %r8286)
  store i64 %r8287, ptr %t8288
  store i64 61, ptr %t8289
  %r8290 = load i64, ptr %t8289
  %r8291 = call i64 @rt_err(i64 %r8290)
  store i64 %r8291, ptr %t8292
  ret i64 0
}
define i64 @rt_task_fail() {
entry:
  %t8294 = alloca i64
  %r8293 = call i64 @rt_die()
  store i64 %r8293, ptr %t8294
  %r8295 = load i64, ptr %t8294
  ret i64 %r8295
}
define i64 @rt_shared(i64 %a175) {
entry:
  %t8296 = alloca i64
  %t8298 = alloca i64
  %t8300 = alloca i64
  %t8302 = alloca i64
  %t8305 = alloca i64
  %t8308 = alloca i64
  %t8311 = alloca i64
  store i64 %a175, ptr %t8296
  %r8297 = call i64 @tr_shared()
  store i64 %r8297, ptr %t8298
  %r8299 = load i64, ptr %t8298
  store i64 %r8299, ptr %t8300
  %r8301 = load i64, ptr %t8300
  store i64 %r8301, ptr %t8302
  %r8303 = load i64, ptr %t8302
  %r8304 = load i64, ptr %t8296
  store i64 %r8304, ptr %t8305
  %r8306 = load i64, ptr %t8305
  %r8307 = call i64 @rt_at(i64 %r8303,i64 %r8306)
  store i64 %r8307, ptr %t8308
  %r8309 = load i64, ptr %t8308
  %r8310 = call i64 @rt_peek(i64 %r8309)
  store i64 %r8310, ptr %t8311
  %r8312 = load i64, ptr %t8311
  ret i64 %r8312
}
define i64 @rt_set_shared(i64 %a176,i64 %a177) {
entry:
  %t8313 = alloca i64
  %t8314 = alloca i64
  %t8316 = alloca i64
  %t8318 = alloca i64
  %t8320 = alloca i64
  %t8323 = alloca i64
  %t8326 = alloca i64
  %t8329 = alloca i64
  %t8332 = alloca i64
  store i64 %a176, ptr %t8313
  store i64 %a177, ptr %t8314
  %r8315 = call i64 @tr_shared()
  store i64 %r8315, ptr %t8316
  %r8317 = load i64, ptr %t8316
  store i64 %r8317, ptr %t8318
  %r8319 = load i64, ptr %t8318
  store i64 %r8319, ptr %t8320
  %r8321 = load i64, ptr %t8320
  %r8322 = load i64, ptr %t8313
  store i64 %r8322, ptr %t8323
  %r8324 = load i64, ptr %t8323
  %r8325 = call i64 @rt_at(i64 %r8321,i64 %r8324)
  store i64 %r8325, ptr %t8326
  %r8327 = load i64, ptr %t8326
  %r8328 = load i64, ptr %t8314
  store i64 %r8328, ptr %t8329
  %r8330 = load i64, ptr %t8329
  %r8331 = call i64 @rt_poke(i64 %r8327,i64 %r8330)
  store i64 %r8331, ptr %t8332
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
  %t8333 = alloca i64
  %t8336 = alloca i64
  %t8337 = alloca i64
  %t8342 = alloca i64
  %t8349 = alloca i64
  %t8351 = alloca i64
  %t8354 = alloca i64
  %t8345 = alloca i64
  store i64 2, ptr %t8333
  %r8334 = load i64, ptr %t8333
  %r8335 = call i64 @rt_shared(i64 %r8334)
  store i64 %r8335, ptr %t8336
  store i64 0, ptr %t8337
  %r8338 = load i64, ptr %t8336
  %r8339 = load i64, ptr %t8337
  %r8340 = icmp eq i64 %r8338, %r8339
  %r8341 = zext i1 %r8340 to i64
  store i64 %r8341, ptr %t8342
  %r8343 = load i64, ptr %t8342
  %r8344 = icmp ne i64 %r8343, 0
  store i64 zeroinitializer, ptr %t8345
  br i1 %r8344, label %L8346, label %L8348
L8346:
  call void @tr_sync_init()
  store i64 2, ptr %t8349
  %r8350 = load i64, ptr %t8349
  store i64 1, ptr %t8351
  %r8352 = load i64, ptr %t8351
  %r8353 = call i64 @rt_set_shared(i64 %r8350,i64 %r8352)
  store i64 %r8353, ptr %t8354
  store i64 0, ptr %t8345
  br label %L8348
L8348:
  %r8355 = load i64, ptr %t8345
  ret i64 %r8355
}
define i64 @rt_task_spawn(i64 %a178,i64 %a179,i64 %a180) {
entry:
  %t8356 = alloca i64
  %t8357 = alloca i64
  %t8358 = alloca i64
  %t8360 = alloca i64
  %t8361 = alloca i64
  %t8366 = alloca i64
  %t8368 = alloca i64
  %t8374 = alloca i64
  %t8375 = alloca i64
  %t8380 = alloca i64
  %t8383 = alloca i64
  %t8389 = alloca i64
  %t8390 = alloca i64
  %t8395 = alloca i64
  %t8397 = alloca i64
  %t8403 = alloca i64
  %t8404 = alloca i64
  %t8409 = alloca i64
  %t8419 = alloca i64
  %t8421 = alloca i64
  %t8423 = alloca i64
  %t8414 = alloca i64
  %t8427 = alloca i64
  %t8428 = alloca i64
  %t8432 = alloca i64
  %t8434 = alloca i64
  %t8436 = alloca i64
  %t8437 = alloca i64
  %t8442 = alloca i64
  %t8450 = alloca i64
  %t8452 = alloca i64
  %t8454 = alloca i64
  %t8445 = alloca i64
  %t8458 = alloca i64
  %t8460 = alloca i64
  %t8463 = alloca i64
  %t8465 = alloca i64
  %t8466 = alloca i64
  %t8470 = alloca i64
  %t8472 = alloca i64
  %t8475 = alloca i64
  %t8477 = alloca i64
  %t8478 = alloca i64
  %t8482 = alloca i64
  %t8484 = alloca i64
  %t8487 = alloca i64
  %t8489 = alloca i64
  %t8490 = alloca i64
  %t8494 = alloca i64
  %t8496 = alloca i64
  %t8499 = alloca i64
  %t8501 = alloca i64
  %t8502 = alloca i64
  %t8506 = alloca i64
  %t8509 = alloca i64
  %t8512 = alloca i64
  %t8514 = alloca i64
  %t8515 = alloca i64
  %t8520 = alloca i64
  %t8528 = alloca i64
  %t8529 = alloca i64
  %t8533 = alloca i64
  %t8537 = alloca i64
  %t8539 = alloca i64
  %t8541 = alloca i64
  %t8542 = alloca i64
  %t8547 = alloca i64
  %t8555 = alloca i64
  %t8557 = alloca i64
  %t8559 = alloca i64
  %t8550 = alloca i64
  %t8563 = alloca i64
  %t8566 = alloca i64
  %t8569 = alloca i64
  %t8570 = alloca i64
  %t8574 = alloca i64
  %t8580 = alloca i64
  %t8582 = alloca i64
  %t8583 = alloca i64
  %t8587 = alloca i64
  %t8590 = alloca i64
  %t8593 = alloca i64
  %t8523 = alloca i64
  %t8595 = alloca i64
  %t8598 = alloca i64
  %t8603 = alloca i64
  %t8605 = alloca i64
  %t8607 = alloca i64
  %t8608 = alloca i64
  %t8613 = alloca i64
  %t8621 = alloca i64
  %t8623 = alloca i64
  %t8625 = alloca i64
  %t8616 = alloca i64
  %t8629 = alloca i64
  %t8632 = alloca i64
  %t8635 = alloca i64
  %t8637 = alloca i64
  store i64 %a178, ptr %t8356
  store i64 %a179, ptr %t8357
  store i64 %a180, ptr %t8358
  %r8359 = load i64, ptr %t8358
  store i64 %r8359, ptr %t8360
  store i64 0, ptr %t8361
  %r8362 = load i64, ptr %t8360
  %r8363 = load i64, ptr %t8361
  %r8364 = icmp slt i64 %r8362, %r8363
  %r8365 = zext i1 %r8364 to i64
  store i64 %r8365, ptr %t8366
  %r8367 = load i64, ptr %t8366
  store i64 %r8367, ptr %t8368
  %r8369 = load i64, ptr %t8368
  %r8370 = icmp ne i64 %r8369, 0
  br i1 %r8370, label %L8372, label %L8371
L8371:
  %r8373 = load i64, ptr %t8358
  store i64 %r8373, ptr %t8374
  store i64 64, ptr %t8375
  %r8376 = load i64, ptr %t8374
  %r8377 = load i64, ptr %t8375
  %r8378 = icmp sgt i64 %r8376, %r8377
  %r8379 = zext i1 %r8378 to i64
  store i64 %r8379, ptr %t8380
  %r8381 = load i64, ptr %t8380
  store i64 %r8381, ptr %t8368
  br label %L8372
L8372:
  %r8382 = load i64, ptr %t8368
  store i64 %r8382, ptr %t8383
  %r8384 = load i64, ptr %t8383
  %r8385 = icmp ne i64 %r8384, 0
  br i1 %r8385, label %L8387, label %L8386
L8386:
  %r8388 = load i64, ptr %t8358
  store i64 %r8388, ptr %t8389
  store i64 0, ptr %t8390
  %r8391 = load i64, ptr %t8389
  %r8392 = load i64, ptr %t8390
  %r8393 = icmp sgt i64 %r8391, %r8392
  %r8394 = zext i1 %r8393 to i64
  store i64 %r8394, ptr %t8395
  %r8396 = load i64, ptr %t8395
  store i64 %r8396, ptr %t8397
  %r8398 = load i64, ptr %t8397
  %r8399 = icmp ne i64 %r8398, 0
  br i1 %r8399, label %L8400, label %L8401
L8400:
  %r8402 = load i64, ptr %t8357
  store i64 %r8402, ptr %t8403
  store i64 0, ptr %t8404
  %r8405 = load i64, ptr %t8403
  %r8406 = load i64, ptr %t8404
  %r8407 = icmp eq i64 %r8405, %r8406
  %r8408 = zext i1 %r8407 to i64
  store i64 %r8408, ptr %t8409
  %r8410 = load i64, ptr %t8409
  store i64 %r8410, ptr %t8397
  br label %L8401
L8401:
  %r8411 = load i64, ptr %t8397
  store i64 %r8411, ptr %t8383
  br label %L8387
L8387:
  %r8412 = load i64, ptr %t8383
  %r8413 = icmp ne i64 %r8412, 0
  store i64 zeroinitializer, ptr %t8414
  br i1 %r8413, label %L8415, label %L8417
L8415:
  %r8418 = call i64 @rt_m_prefix()
  store i64 %r8418, ptr %t8419
  %r8420 = call i64 @rt_m_task_args()
  store i64 %r8420, ptr %t8421
  %r8422 = call i64 @rt_task_fail()
  store i64 %r8422, ptr %t8423
  %r8424 = load i64, ptr %t8423
  ret i64 %r8424
L8425:
  store i64 0, ptr %t8414
  br label %L8417
L8417:
  %r8426 = call i64 @rt_task_ready()
  store i64 %r8426, ptr %t8427
  store i64 40, ptr %t8428
  %r8429 = load i64, ptr %t8428
  %r8430 = load i64, ptr %t8428
  %r8431 = call i64 @malloc(i64 %r8430)
  store i64 %r8431, ptr %t8432
  %r8433 = load i64, ptr %t8432
  store i64 %r8433, ptr %t8434
  %r8435 = load i64, ptr %t8434
  store i64 %r8435, ptr %t8436
  store i64 0, ptr %t8437
  %r8438 = load i64, ptr %t8436
  %r8439 = load i64, ptr %t8437
  %r8440 = icmp eq i64 %r8438, %r8439
  %r8441 = zext i1 %r8440 to i64
  store i64 %r8441, ptr %t8442
  %r8443 = load i64, ptr %t8442
  %r8444 = icmp ne i64 %r8443, 0
  store i64 zeroinitializer, ptr %t8445
  br i1 %r8444, label %L8446, label %L8448
L8446:
  %r8449 = call i64 @rt_m_prefix()
  store i64 %r8449, ptr %t8450
  %r8451 = call i64 @rt_m_task_alloc()
  store i64 %r8451, ptr %t8452
  %r8453 = call i64 @rt_task_fail()
  store i64 %r8453, ptr %t8454
  %r8455 = load i64, ptr %t8454
  ret i64 %r8455
L8456:
  store i64 0, ptr %t8445
  br label %L8448
L8448:
  %r8457 = load i64, ptr %t8434
  store i64 %r8457, ptr %t8458
  %r8459 = load i64, ptr %t8458
  store i64 0, ptr %t8460
  %r8461 = load i64, ptr %t8460
  %r8462 = call i64 @rt_poke(i64 %r8459,i64 %r8461)
  store i64 %r8462, ptr %t8463
  %r8464 = load i64, ptr %t8434
  store i64 %r8464, ptr %t8465
  store i64 8, ptr %t8466
  %r8467 = load i64, ptr %t8465
  %r8468 = load i64, ptr %t8466
  %r8469 = call i64 @rt_wadd(i64 %r8467, i64 %r8468, i64 7)
  store i64 %r8469, ptr %t8470
  %r8471 = load i64, ptr %t8470
  store i64 0, ptr %t8472
  %r8473 = load i64, ptr %t8472
  %r8474 = call i64 @rt_poke(i64 %r8471,i64 %r8473)
  store i64 %r8474, ptr %t8475
  %r8476 = load i64, ptr %t8434
  store i64 %r8476, ptr %t8477
  store i64 16, ptr %t8478
  %r8479 = load i64, ptr %t8477
  %r8480 = load i64, ptr %t8478
  %r8481 = call i64 @rt_wadd(i64 %r8479, i64 %r8480, i64 7)
  store i64 %r8481, ptr %t8482
  %r8483 = load i64, ptr %t8482
  store i64 0, ptr %t8484
  %r8485 = load i64, ptr %t8484
  %r8486 = call i64 @rt_poke(i64 %r8483,i64 %r8485)
  store i64 %r8486, ptr %t8487
  %r8488 = load i64, ptr %t8434
  store i64 %r8488, ptr %t8489
  store i64 24, ptr %t8490
  %r8491 = load i64, ptr %t8489
  %r8492 = load i64, ptr %t8490
  %r8493 = call i64 @rt_wadd(i64 %r8491, i64 %r8492, i64 7)
  store i64 %r8493, ptr %t8494
  %r8495 = load i64, ptr %t8494
  store i64 0, ptr %t8496
  %r8497 = load i64, ptr %t8496
  %r8498 = call i64 @rt_poke(i64 %r8495,i64 %r8497)
  store i64 %r8498, ptr %t8499
  %r8500 = load i64, ptr %t8434
  store i64 %r8500, ptr %t8501
  store i64 32, ptr %t8502
  %r8503 = load i64, ptr %t8501
  %r8504 = load i64, ptr %t8502
  %r8505 = call i64 @rt_wadd(i64 %r8503, i64 %r8504, i64 7)
  store i64 %r8505, ptr %t8506
  %r8507 = load i64, ptr %t8506
  %r8508 = load i64, ptr %t8358
  store i64 %r8508, ptr %t8509
  %r8510 = load i64, ptr %t8509
  %r8511 = call i64 @rt_poke(i64 %r8507,i64 %r8510)
  store i64 %r8511, ptr %t8512
  %r8513 = load i64, ptr %t8358
  store i64 %r8513, ptr %t8514
  store i64 0, ptr %t8515
  %r8516 = load i64, ptr %t8514
  %r8517 = load i64, ptr %t8515
  %r8518 = icmp sgt i64 %r8516, %r8517
  %r8519 = zext i1 %r8518 to i64
  store i64 %r8519, ptr %t8520
  %r8521 = load i64, ptr %t8520
  %r8522 = icmp ne i64 %r8521, 0
  store i64 zeroinitializer, ptr %t8523
  br i1 %r8522, label %L8524, label %L8526
L8524:
  %r8527 = load i64, ptr %t8358
  store i64 %r8527, ptr %t8528
  store i64 8, ptr %t8529
  %r8530 = load i64, ptr %t8528
  %r8531 = load i64, ptr %t8529
  %r8532 = call i64 @rt_wmul(i64 %r8530, i64 %r8531, i64 7)
  store i64 %r8532, ptr %t8533
  %r8534 = load i64, ptr %t8533
  %r8535 = load i64, ptr %t8533
  %r8536 = call i64 @malloc(i64 %r8535)
  store i64 %r8536, ptr %t8537
  %r8538 = load i64, ptr %t8537
  store i64 %r8538, ptr %t8539
  %r8540 = load i64, ptr %t8539
  store i64 %r8540, ptr %t8541
  store i64 0, ptr %t8542
  %r8543 = load i64, ptr %t8541
  %r8544 = load i64, ptr %t8542
  %r8545 = icmp eq i64 %r8543, %r8544
  %r8546 = zext i1 %r8545 to i64
  store i64 %r8546, ptr %t8547
  %r8548 = load i64, ptr %t8547
  %r8549 = icmp ne i64 %r8548, 0
  store i64 zeroinitializer, ptr %t8550
  br i1 %r8549, label %L8551, label %L8553
L8551:
  %r8554 = call i64 @rt_m_prefix()
  store i64 %r8554, ptr %t8555
  %r8556 = call i64 @rt_m_task_input()
  store i64 %r8556, ptr %t8557
  %r8558 = call i64 @rt_task_fail()
  store i64 %r8558, ptr %t8559
  %r8560 = load i64, ptr %t8559
  ret i64 %r8560
L8561:
  store i64 0, ptr %t8550
  br label %L8553
L8553:
  %r8562 = load i64, ptr %t8539
  store i64 %r8562, ptr %t8563
  %r8564 = load i64, ptr %t8563
  %r8565 = load i64, ptr %t8357
  store i64 %r8565, ptr %t8566
  %r8567 = load i64, ptr %t8566
  %r8568 = load i64, ptr %t8358
  store i64 %r8568, ptr %t8569
  store i64 8, ptr %t8570
  %r8571 = load i64, ptr %t8569
  %r8572 = load i64, ptr %t8570
  %r8573 = call i64 @rt_wmul(i64 %r8571, i64 %r8572, i64 7)
  store i64 %r8573, ptr %t8574
  %r8575 = load i64, ptr %t8574
  %r8576 = load i64, ptr %t8563
  %r8577 = load i64, ptr %t8566
  %r8578 = load i64, ptr %t8574
  %r8579 = call i64 @memcpy(i64 %r8576, i64 %r8577, i64 %r8578)
  store i64 %r8579, ptr %t8580
  %r8581 = load i64, ptr %t8434
  store i64 %r8581, ptr %t8582
  store i64 8, ptr %t8583
  %r8584 = load i64, ptr %t8582
  %r8585 = load i64, ptr %t8583
  %r8586 = call i64 @rt_wadd(i64 %r8584, i64 %r8585, i64 7)
  store i64 %r8586, ptr %t8587
  %r8588 = load i64, ptr %t8587
  %r8589 = load i64, ptr %t8539
  store i64 %r8589, ptr %t8590
  %r8591 = load i64, ptr %t8590
  %r8592 = call i64 @rt_poke(i64 %r8588,i64 %r8591)
  store i64 %r8592, ptr %t8593
  store i64 0, ptr %t8523
  br label %L8526
L8526:
  %r8594 = load i64, ptr %t8356
  store i64 %r8594, ptr %t8595
  %r8596 = load i64, ptr %t8595
  %r8597 = load i64, ptr %t8434
  store i64 %r8597, ptr %t8598
  %r8599 = load i64, ptr %t8598
  %r8600 = load i64, ptr %t8595
  %r8601 = load i64, ptr %t8598
  %r8602 = call i64 @tr_thread_start(i64 %r8600, i64 %r8601)
  store i64 %r8602, ptr %t8603
  %r8604 = load i64, ptr %t8603
  store i64 %r8604, ptr %t8605
  %r8606 = load i64, ptr %t8605
  store i64 %r8606, ptr %t8607
  store i64 0, ptr %t8608
  %r8609 = load i64, ptr %t8607
  %r8610 = load i64, ptr %t8608
  %r8611 = icmp eq i64 %r8609, %r8610
  %r8612 = zext i1 %r8611 to i64
  store i64 %r8612, ptr %t8613
  %r8614 = load i64, ptr %t8613
  %r8615 = icmp ne i64 %r8614, 0
  store i64 zeroinitializer, ptr %t8616
  br i1 %r8615, label %L8617, label %L8619
L8617:
  %r8620 = call i64 @rt_m_prefix()
  store i64 %r8620, ptr %t8621
  %r8622 = call i64 @rt_m_task_start()
  store i64 %r8622, ptr %t8623
  %r8624 = call i64 @rt_task_fail()
  store i64 %r8624, ptr %t8625
  %r8626 = load i64, ptr %t8625
  ret i64 %r8626
L8627:
  store i64 0, ptr %t8616
  br label %L8619
L8619:
  %r8628 = load i64, ptr %t8434
  store i64 %r8628, ptr %t8629
  %r8630 = load i64, ptr %t8629
  %r8631 = load i64, ptr %t8605
  store i64 %r8631, ptr %t8632
  %r8633 = load i64, ptr %t8632
  %r8634 = call i64 @rt_poke(i64 %r8630,i64 %r8633)
  store i64 %r8634, ptr %t8635
  %r8636 = load i64, ptr %t8434
  store i64 %r8636, ptr %t8637
  %r8638 = load i64, ptr %t8637
  ret i64 %r8638
}
define i64 @rt_task_join(i64 %a181) {
entry:
  %t8639 = alloca i64
  %t8641 = alloca i64
  %t8644 = alloca i64
  %t8648 = alloca i64
  %t8650 = alloca i64
  %t8652 = alloca i64
  %t8653 = alloca i64
  %t8658 = alloca i64
  %t8666 = alloca i64
  %t8668 = alloca i64
  %t8670 = alloca i64
  %t8661 = alloca i64
  %t8674 = alloca i64
  %t8675 = alloca i64
  %t8679 = alloca i64
  %t8682 = alloca i64
  %t8684 = alloca i64
  %t8686 = alloca i64
  %t8687 = alloca i64
  %t8691 = alloca i64
  %t8694 = alloca i64
  %t8695 = alloca i64
  %t8700 = alloca i64
  %t8708 = alloca i64
  %t8709 = alloca i64
  %t8713 = alloca i64
  %t8716 = alloca i64
  %t8703 = alloca i64
  %t8720 = alloca i64
  %t8724 = alloca i64
  store i64 %a181, ptr %t8639
  %r8640 = load i64, ptr %t8639
  store i64 %r8640, ptr %t8641
  %r8642 = load i64, ptr %t8641
  %r8643 = call i64 @rt_peek(i64 %r8642)
  store i64 %r8643, ptr %t8644
  %r8645 = load i64, ptr %t8644
  %r8646 = load i64, ptr %t8644
  %r8647 = call i64 @tr_thread_join(i64 %r8646)
  store i64 %r8647, ptr %t8648
  %r8649 = load i64, ptr %t8648
  store i64 %r8649, ptr %t8650
  %r8651 = load i64, ptr %t8650
  store i64 %r8651, ptr %t8652
  store i64 0, ptr %t8653
  %r8654 = load i64, ptr %t8652
  %r8655 = load i64, ptr %t8653
  %r8656 = icmp eq i64 %r8654, %r8655
  %r8657 = zext i1 %r8656 to i64
  store i64 %r8657, ptr %t8658
  %r8659 = load i64, ptr %t8658
  %r8660 = icmp ne i64 %r8659, 0
  store i64 zeroinitializer, ptr %t8661
  br i1 %r8660, label %L8662, label %L8664
L8662:
  %r8665 = call i64 @rt_m_prefix()
  store i64 %r8665, ptr %t8666
  %r8667 = call i64 @rt_m_task_join()
  store i64 %r8667, ptr %t8668
  %r8669 = call i64 @rt_task_fail()
  store i64 %r8669, ptr %t8670
  %r8671 = load i64, ptr %t8670
  ret i64 %r8671
L8672:
  store i64 0, ptr %t8661
  br label %L8664
L8664:
  %r8673 = load i64, ptr %t8639
  store i64 %r8673, ptr %t8674
  store i64 16, ptr %t8675
  %r8676 = load i64, ptr %t8674
  %r8677 = load i64, ptr %t8675
  %r8678 = call i64 @rt_wadd(i64 %r8676, i64 %r8677, i64 7)
  store i64 %r8678, ptr %t8679
  %r8680 = load i64, ptr %t8679
  %r8681 = call i64 @rt_peek(i64 %r8680)
  store i64 %r8681, ptr %t8682
  %r8683 = load i64, ptr %t8682
  store i64 %r8683, ptr %t8684
  %r8685 = load i64, ptr %t8639
  store i64 %r8685, ptr %t8686
  store i64 8, ptr %t8687
  %r8688 = load i64, ptr %t8686
  %r8689 = load i64, ptr %t8687
  %r8690 = call i64 @rt_wadd(i64 %r8688, i64 %r8689, i64 7)
  store i64 %r8690, ptr %t8691
  %r8692 = load i64, ptr %t8691
  %r8693 = call i64 @rt_peek(i64 %r8692)
  store i64 %r8693, ptr %t8694
  store i64 0, ptr %t8695
  %r8696 = load i64, ptr %t8694
  %r8697 = load i64, ptr %t8695
  %r8698 = icmp ne i64 %r8696, %r8697
  %r8699 = zext i1 %r8698 to i64
  store i64 %r8699, ptr %t8700
  %r8701 = load i64, ptr %t8700
  %r8702 = icmp ne i64 %r8701, 0
  store i64 zeroinitializer, ptr %t8703
  br i1 %r8702, label %L8704, label %L8706
L8704:
  %r8707 = load i64, ptr %t8639
  store i64 %r8707, ptr %t8708
  store i64 8, ptr %t8709
  %r8710 = load i64, ptr %t8708
  %r8711 = load i64, ptr %t8709
  %r8712 = call i64 @rt_wadd(i64 %r8710, i64 %r8711, i64 7)
  store i64 %r8712, ptr %t8713
  %r8714 = load i64, ptr %t8713
  %r8715 = call i64 @rt_peek(i64 %r8714)
  store i64 %r8715, ptr %t8716
  %r8717 = load i64, ptr %t8716
  %r8718 = load i64, ptr %t8716
  call void @free(i64 %r8718)
  store i64 0, ptr %t8703
  br label %L8706
L8706:
  %r8719 = load i64, ptr %t8639
  store i64 %r8719, ptr %t8720
  %r8721 = load i64, ptr %t8720
  %r8722 = load i64, ptr %t8720
  call void @free(i64 %r8722)
  %r8723 = load i64, ptr %t8684
  store i64 %r8723, ptr %t8724
  %r8725 = load i64, ptr %t8724
  ret i64 %r8725
}
define i64 @rt_task_cancel(i64 %a182) {
entry:
  %t8726 = alloca i64
  %t8728 = alloca i64
  %t8730 = alloca i64
  %t8731 = alloca i64
  %t8735 = alloca i64
  %t8737 = alloca i64
  %t8740 = alloca i64
  %t8742 = alloca i64
  %t8744 = alloca i64
  %t8747 = alloca i64
  %t8748 = alloca i64
  store i64 %a182, ptr %t8726
  %r8727 = call i64 @rt_lock()
  store i64 %r8727, ptr %t8728
  %r8729 = load i64, ptr %t8726
  store i64 %r8729, ptr %t8730
  store i64 24, ptr %t8731
  %r8732 = load i64, ptr %t8730
  %r8733 = load i64, ptr %t8731
  %r8734 = call i64 @rt_wadd(i64 %r8732, i64 %r8733, i64 7)
  store i64 %r8734, ptr %t8735
  %r8736 = load i64, ptr %t8735
  store i64 1, ptr %t8737
  %r8738 = load i64, ptr %t8737
  %r8739 = call i64 @rt_poke(i64 %r8736,i64 %r8738)
  store i64 %r8739, ptr %t8740
  %r8741 = call i64 @rt_unlock()
  store i64 %r8741, ptr %t8742
  %r8743 = load i64, ptr %t8726
  store i64 %r8743, ptr %t8744
  %r8745 = load i64, ptr %t8744
  %r8746 = call i64 @rt_task_join(i64 %r8745)
  store i64 %r8746, ptr %t8747
  store i64 0, ptr %t8748
  %r8749 = load i64, ptr %t8748
  ret i64 %r8749
}
define i64 @rt_task_cancelled() {
entry:
  %t8750 = alloca i64
  %t8753 = alloca i64
  %t8755 = alloca i64
  %t8757 = alloca i64
  %t8758 = alloca i64
  %t8763 = alloca i64
  %t8770 = alloca i64
  %t8766 = alloca i64
  %t8774 = alloca i64
  %t8776 = alloca i64
  %t8777 = alloca i64
  %t8781 = alloca i64
  %t8784 = alloca i64
  %t8786 = alloca i64
  %t8788 = alloca i64
  %t8790 = alloca i64
  %t8791 = alloca i64
  %t8796 = alloca i64
  %t8803 = alloca i64
  %t8799 = alloca i64
  %t8806 = alloca i64
  store i64 14, ptr %t8750
  %r8751 = load i64, ptr %t8750
  %r8752 = call i64 @rt_st(i64 %r8751)
  store i64 %r8752, ptr %t8753
  %r8754 = load i64, ptr %t8753
  store i64 %r8754, ptr %t8755
  %r8756 = load i64, ptr %t8755
  store i64 %r8756, ptr %t8757
  store i64 0, ptr %t8758
  %r8759 = load i64, ptr %t8757
  %r8760 = load i64, ptr %t8758
  %r8761 = icmp eq i64 %r8759, %r8760
  %r8762 = zext i1 %r8761 to i64
  store i64 %r8762, ptr %t8763
  %r8764 = load i64, ptr %t8763
  %r8765 = icmp ne i64 %r8764, 0
  store i64 zeroinitializer, ptr %t8766
  br i1 %r8765, label %L8767, label %L8769
L8767:
  store i64 0, ptr %t8770
  %r8771 = load i64, ptr %t8770
  ret i64 %r8771
L8772:
  store i64 0, ptr %t8766
  br label %L8769
L8769:
  %r8773 = call i64 @rt_lock()
  store i64 %r8773, ptr %t8774
  %r8775 = load i64, ptr %t8755
  store i64 %r8775, ptr %t8776
  store i64 24, ptr %t8777
  %r8778 = load i64, ptr %t8776
  %r8779 = load i64, ptr %t8777
  %r8780 = call i64 @rt_wadd(i64 %r8778, i64 %r8779, i64 7)
  store i64 %r8780, ptr %t8781
  %r8782 = load i64, ptr %t8781
  %r8783 = call i64 @rt_peek(i64 %r8782)
  store i64 %r8783, ptr %t8784
  %r8785 = load i64, ptr %t8784
  store i64 %r8785, ptr %t8786
  %r8787 = call i64 @rt_unlock()
  store i64 %r8787, ptr %t8788
  %r8789 = load i64, ptr %t8786
  store i64 %r8789, ptr %t8790
  store i64 0, ptr %t8791
  %r8792 = load i64, ptr %t8790
  %r8793 = load i64, ptr %t8791
  %r8794 = icmp ne i64 %r8792, %r8793
  %r8795 = zext i1 %r8794 to i64
  store i64 %r8795, ptr %t8796
  %r8797 = load i64, ptr %t8796
  %r8798 = icmp ne i64 %r8797, 0
  store i64 zeroinitializer, ptr %t8799
  br i1 %r8798, label %L8800, label %L8802
L8800:
  store i64 1, ptr %t8803
  %r8804 = load i64, ptr %t8803
  ret i64 %r8804
L8805:
  store i64 0, ptr %t8799
  br label %L8802
L8802:
  store i64 0, ptr %t8806
  %r8807 = load i64, ptr %t8806
  ret i64 %r8807
}
define i64 @rt_task_enter(i64 %a183) {
entry:
  %t8808 = alloca i64
  %t8809 = alloca i64
  %t8812 = alloca i64
  %t8815 = alloca i64
  %t8816 = alloca i64
  store i64 %a183, ptr %t8808
  store i64 14, ptr %t8809
  %r8810 = load i64, ptr %t8809
  %r8811 = load i64, ptr %t8808
  store i64 %r8811, ptr %t8812
  %r8813 = load i64, ptr %t8812
  %r8814 = call i64 @rt_set_st(i64 %r8810,i64 %r8813)
  store i64 %r8814, ptr %t8815
  store i64 0, ptr %t8816
  %r8817 = load i64, ptr %t8816
  ret i64 %r8817
}
define i64 @rt_task_cells(i64 %a184) {
entry:
  %t8818 = alloca i64
  %t8820 = alloca i64
  %t8821 = alloca i64
  %t8825 = alloca i64
  %t8828 = alloca i64
  store i64 %a184, ptr %t8818
  %r8819 = load i64, ptr %t8818
  store i64 %r8819, ptr %t8820
  store i64 8, ptr %t8821
  %r8822 = load i64, ptr %t8820
  %r8823 = load i64, ptr %t8821
  %r8824 = call i64 @rt_wadd(i64 %r8822, i64 %r8823, i64 7)
  store i64 %r8824, ptr %t8825
  %r8826 = load i64, ptr %t8825
  %r8827 = call i64 @rt_peek(i64 %r8826)
  store i64 %r8827, ptr %t8828
  %r8829 = load i64, ptr %t8828
  ret i64 %r8829
}
define i64 @rt_task_leave(i64 %a185,i64 %a186) {
entry:
  %t8830 = alloca i64
  %t8831 = alloca i64
  %t8833 = alloca i64
  %t8834 = alloca i64
  %t8838 = alloca i64
  %t8841 = alloca i64
  %t8844 = alloca i64
  %t8845 = alloca i64
  %t8848 = alloca i64
  %t8849 = alloca i64
  %t8854 = alloca i64
  %t8856 = alloca i64
  %t8861 = alloca i64
  %t8864 = alloca i64
  %t8865 = alloca i64
  %t8870 = alloca i64
  %t8872 = alloca i64
  %t8877 = alloca i64
  %t8880 = alloca i64
  %t8881 = alloca i64
  %t8886 = alloca i64
  %t8889 = alloca i64
  %t8894 = alloca i64
  %t8897 = alloca i64
  %t8898 = alloca i64
  %t8903 = alloca i64
  %t8913 = alloca i64
  %t8908 = alloca i64
  %t8915 = alloca i64
  %t8916 = alloca i64
  store i64 %a185, ptr %t8830
  store i64 %a186, ptr %t8831
  %r8832 = load i64, ptr %t8830
  store i64 %r8832, ptr %t8833
  store i64 16, ptr %t8834
  %r8835 = load i64, ptr %t8833
  %r8836 = load i64, ptr %t8834
  %r8837 = call i64 @rt_wadd(i64 %r8835, i64 %r8836, i64 7)
  store i64 %r8837, ptr %t8838
  %r8839 = load i64, ptr %t8838
  %r8840 = load i64, ptr %t8831
  store i64 %r8840, ptr %t8841
  %r8842 = load i64, ptr %t8841
  %r8843 = call i64 @rt_poke(i64 %r8839,i64 %r8842)
  store i64 %r8843, ptr %t8844
  store i64 3, ptr %t8845
  %r8846 = load i64, ptr %t8845
  %r8847 = call i64 @rt_shared(i64 %r8846)
  store i64 %r8847, ptr %t8848
  store i64 0, ptr %t8849
  %r8850 = load i64, ptr %t8848
  %r8851 = load i64, ptr %t8849
  %r8852 = icmp ne i64 %r8850, %r8851
  %r8853 = zext i1 %r8852 to i64
  store i64 %r8853, ptr %t8854
  %r8855 = load i64, ptr %t8854
  store i64 %r8855, ptr %t8856
  %r8857 = load i64, ptr %t8856
  %r8858 = icmp ne i64 %r8857, 0
  br i1 %r8858, label %L8859, label %L8860
L8859:
  store i64 4, ptr %t8861
  %r8862 = load i64, ptr %t8861
  %r8863 = call i64 @rt_st(i64 %r8862)
  store i64 %r8863, ptr %t8864
  store i64 0, ptr %t8865
  %r8866 = load i64, ptr %t8864
  %r8867 = load i64, ptr %t8865
  %r8868 = icmp ne i64 %r8866, %r8867
  %r8869 = zext i1 %r8868 to i64
  store i64 %r8869, ptr %t8870
  %r8871 = load i64, ptr %t8870
  store i64 %r8871, ptr %t8872
  %r8873 = load i64, ptr %t8872
  %r8874 = icmp ne i64 %r8873, 0
  br i1 %r8874, label %L8876, label %L8875
L8875:
  store i64 9, ptr %t8877
  %r8878 = load i64, ptr %t8877
  %r8879 = call i64 @rt_st(i64 %r8878)
  store i64 %r8879, ptr %t8880
  store i64 0, ptr %t8881
  %r8882 = load i64, ptr %t8880
  %r8883 = load i64, ptr %t8881
  %r8884 = icmp ne i64 %r8882, %r8883
  %r8885 = zext i1 %r8884 to i64
  store i64 %r8885, ptr %t8886
  %r8887 = load i64, ptr %t8886
  store i64 %r8887, ptr %t8872
  br label %L8876
L8876:
  %r8888 = load i64, ptr %t8872
  store i64 %r8888, ptr %t8889
  %r8890 = load i64, ptr %t8889
  %r8891 = icmp ne i64 %r8890, 0
  br i1 %r8891, label %L8893, label %L8892
L8892:
  store i64 10, ptr %t8894
  %r8895 = load i64, ptr %t8894
  %r8896 = call i64 @rt_st(i64 %r8895)
  store i64 %r8896, ptr %t8897
  store i64 0, ptr %t8898
  %r8899 = load i64, ptr %t8897
  %r8900 = load i64, ptr %t8898
  %r8901 = icmp ne i64 %r8899, %r8900
  %r8902 = zext i1 %r8901 to i64
  store i64 %r8902, ptr %t8903
  %r8904 = load i64, ptr %t8903
  store i64 %r8904, ptr %t8889
  br label %L8893
L8893:
  %r8905 = load i64, ptr %t8889
  store i64 %r8905, ptr %t8856
  br label %L8860
L8860:
  %r8906 = load i64, ptr %t8856
  %r8907 = icmp ne i64 %r8906, 0
  store i64 zeroinitializer, ptr %t8908
  br i1 %r8907, label %L8909, label %L8911
L8909:
  %r8912 = call i64 @rt_report_leak()
  store i64 %r8912, ptr %t8913
  store i64 0, ptr %t8908
  br label %L8911
L8911:
  %r8914 = call i64 @rt_free_tables()
  store i64 %r8914, ptr %t8915
  store i64 0, ptr %t8916
  %r8917 = load i64, ptr %t8916
  ret i64 %r8917
}
define i64 @rt_report_leak() {
entry:
  %t8919 = alloca i64
  %t8920 = alloca i64
  %t8923 = alloca i64
  %t8926 = alloca i64
  %t8928 = alloca i64
  %t8929 = alloca i64
  %t8932 = alloca i64
  %t8935 = alloca i64
  %t8937 = alloca i64
  %t8938 = alloca i64
  %t8941 = alloca i64
  %t8944 = alloca i64
  %t8945 = alloca i64
  %t8948 = alloca i64
  %r8918 = call i64 @rt_m_task_leak()
  store i64 %r8918, ptr %t8919
  store i64 4, ptr %t8920
  %r8921 = load i64, ptr %t8920
  %r8922 = call i64 @rt_st(i64 %r8921)
  store i64 %r8922, ptr %t8923
  %r8924 = load i64, ptr %t8923
  %r8925 = call i64 @rt_err_int(i64 %r8924)
  store i64 %r8925, ptr %t8926
  %r8927 = call i64 @rt_m_stats_b()
  store i64 %r8927, ptr %t8928
  store i64 9, ptr %t8929
  %r8930 = load i64, ptr %t8929
  %r8931 = call i64 @rt_st(i64 %r8930)
  store i64 %r8931, ptr %t8932
  %r8933 = load i64, ptr %t8932
  %r8934 = call i64 @rt_err_int(i64 %r8933)
  store i64 %r8934, ptr %t8935
  %r8936 = call i64 @rt_m_stats_c()
  store i64 %r8936, ptr %t8937
  store i64 10, ptr %t8938
  %r8939 = load i64, ptr %t8938
  %r8940 = call i64 @rt_st(i64 %r8939)
  store i64 %r8940, ptr %t8941
  %r8942 = load i64, ptr %t8941
  %r8943 = call i64 @rt_err_int(i64 %r8942)
  store i64 %r8943, ptr %t8944
  store i64 10, ptr %t8945
  %r8946 = load i64, ptr %t8945
  %r8947 = call i64 @rt_err(i64 %r8946)
  store i64 %r8947, ptr %t8948
  ret i64 0
}
define i64 @rt_free_tables() {
entry:
  %t8949 = alloca i64
  %t8952 = alloca i64
  %t8953 = alloca i64
  %t8958 = alloca i64
  %t8965 = alloca i64
  %t8968 = alloca i64
  %t8961 = alloca i64
  %t8971 = alloca i64
  %t8974 = alloca i64
  %t8975 = alloca i64
  %t8980 = alloca i64
  %t8987 = alloca i64
  %t8990 = alloca i64
  %t8983 = alloca i64
  %t8993 = alloca i64
  %t8995 = alloca i64
  %t8998 = alloca i64
  %t8999 = alloca i64
  %t9001 = alloca i64
  %t9004 = alloca i64
  store i64 0, ptr %t8949
  %r8950 = load i64, ptr %t8949
  %r8951 = call i64 @rt_st(i64 %r8950)
  store i64 %r8951, ptr %t8952
  store i64 0, ptr %t8953
  %r8954 = load i64, ptr %t8952
  %r8955 = load i64, ptr %t8953
  %r8956 = icmp ne i64 %r8954, %r8955
  %r8957 = zext i1 %r8956 to i64
  store i64 %r8957, ptr %t8958
  %r8959 = load i64, ptr %t8958
  %r8960 = icmp ne i64 %r8959, 0
  store i64 zeroinitializer, ptr %t8961
  br i1 %r8960, label %L8962, label %L8964
L8962:
  store i64 0, ptr %t8965
  %r8966 = load i64, ptr %t8965
  %r8967 = call i64 @rt_st(i64 %r8966)
  store i64 %r8967, ptr %t8968
  %r8969 = load i64, ptr %t8968
  %r8970 = load i64, ptr %t8968
  call void @free(i64 %r8970)
  store i64 0, ptr %t8961
  br label %L8964
L8964:
  store i64 5, ptr %t8971
  %r8972 = load i64, ptr %t8971
  %r8973 = call i64 @rt_st(i64 %r8972)
  store i64 %r8973, ptr %t8974
  store i64 0, ptr %t8975
  %r8976 = load i64, ptr %t8974
  %r8977 = load i64, ptr %t8975
  %r8978 = icmp ne i64 %r8976, %r8977
  %r8979 = zext i1 %r8978 to i64
  store i64 %r8979, ptr %t8980
  %r8981 = load i64, ptr %t8980
  %r8982 = icmp ne i64 %r8981, 0
  store i64 zeroinitializer, ptr %t8983
  br i1 %r8982, label %L8984, label %L8986
L8984:
  store i64 5, ptr %t8987
  %r8988 = load i64, ptr %t8987
  %r8989 = call i64 @rt_st(i64 %r8988)
  store i64 %r8989, ptr %t8990
  %r8991 = load i64, ptr %t8990
  %r8992 = load i64, ptr %t8990
  call void @free(i64 %r8992)
  store i64 0, ptr %t8983
  br label %L8986
L8986:
  store i64 0, ptr %t8993
  %r8994 = load i64, ptr %t8993
  store i64 0, ptr %t8995
  %r8996 = load i64, ptr %t8995
  %r8997 = call i64 @rt_set_st(i64 %r8994,i64 %r8996)
  store i64 %r8997, ptr %t8998
  store i64 5, ptr %t8999
  %r9000 = load i64, ptr %t8999
  store i64 0, ptr %t9001
  %r9002 = load i64, ptr %t9001
  %r9003 = call i64 @rt_set_st(i64 %r9000,i64 %r9002)
  store i64 %r9003, ptr %t9004
  ret i64 0
}
define i64 @rt_task_emit(i64 %a187,i64 %a188) {
entry:
  %t9005 = alloca i64
  %t9006 = alloca i64
  %t9008 = alloca i64
  %t9009 = alloca i64
  %t9013 = alloca i64
  %t9015 = alloca i64
  %t9017 = alloca i64
  %t9018 = alloca i64
  %t9023 = alloca i64
  %t9031 = alloca i64
  %t9033 = alloca i64
  %t9035 = alloca i64
  %t9026 = alloca i64
  %t9039 = alloca i64
  %t9042 = alloca i64
  %t9045 = alloca i64
  %t9047 = alloca i64
  %t9048 = alloca i64
  %t9052 = alloca i64
  %t9055 = alloca i64
  %t9058 = alloca i64
  %t9060 = alloca i64
  %t9061 = alloca i64
  %t9065 = alloca i64
  %t9067 = alloca i64
  %t9070 = alloca i64
  %t9072 = alloca i64
  %t9073 = alloca i64
  %t9076 = alloca i64
  %t9077 = alloca i64
  %t9082 = alloca i64
  %t9089 = alloca i64
  %t9092 = alloca i64
  %t9095 = alloca i64
  %t9096 = alloca i64
  %t9099 = alloca i64
  %t9100 = alloca i64
  %t9104 = alloca i64
  %t9107 = alloca i64
  %t9110 = alloca i64
  %t9085 = alloca i64
  %t9111 = alloca i64
  %t9114 = alloca i64
  %t9117 = alloca i64
  %t9119 = alloca i64
  %t9120 = alloca i64
  store i64 %a187, ptr %t9005
  store i64 %a188, ptr %t9006
  %r9007 = call i64 @rt_task_ready()
  store i64 %r9007, ptr %t9008
  store i64 24, ptr %t9009
  %r9010 = load i64, ptr %t9009
  %r9011 = load i64, ptr %t9009
  %r9012 = call i64 @malloc(i64 %r9011)
  store i64 %r9012, ptr %t9013
  %r9014 = load i64, ptr %t9013
  store i64 %r9014, ptr %t9015
  %r9016 = load i64, ptr %t9015
  store i64 %r9016, ptr %t9017
  store i64 0, ptr %t9018
  %r9019 = load i64, ptr %t9017
  %r9020 = load i64, ptr %t9018
  %r9021 = icmp eq i64 %r9019, %r9020
  %r9022 = zext i1 %r9021 to i64
  store i64 %r9022, ptr %t9023
  %r9024 = load i64, ptr %t9023
  %r9025 = icmp ne i64 %r9024, 0
  store i64 zeroinitializer, ptr %t9026
  br i1 %r9025, label %L9027, label %L9029
L9027:
  %r9030 = call i64 @rt_m_prefix()
  store i64 %r9030, ptr %t9031
  %r9032 = call i64 @rt_m_sig_alloc()
  store i64 %r9032, ptr %t9033
  %r9034 = call i64 @rt_task_fail()
  store i64 %r9034, ptr %t9035
  %r9036 = load i64, ptr %t9035
  ret i64 %r9036
L9037:
  store i64 0, ptr %t9026
  br label %L9029
L9029:
  %r9038 = load i64, ptr %t9015
  store i64 %r9038, ptr %t9039
  %r9040 = load i64, ptr %t9039
  %r9041 = load i64, ptr %t9005
  store i64 %r9041, ptr %t9042
  %r9043 = load i64, ptr %t9042
  %r9044 = call i64 @rt_poke(i64 %r9040,i64 %r9043)
  store i64 %r9044, ptr %t9045
  %r9046 = load i64, ptr %t9015
  store i64 %r9046, ptr %t9047
  store i64 8, ptr %t9048
  %r9049 = load i64, ptr %t9047
  %r9050 = load i64, ptr %t9048
  %r9051 = call i64 @rt_wadd(i64 %r9049, i64 %r9050, i64 7)
  store i64 %r9051, ptr %t9052
  %r9053 = load i64, ptr %t9052
  %r9054 = load i64, ptr %t9006
  store i64 %r9054, ptr %t9055
  %r9056 = load i64, ptr %t9055
  %r9057 = call i64 @rt_poke(i64 %r9053,i64 %r9056)
  store i64 %r9057, ptr %t9058
  %r9059 = load i64, ptr %t9015
  store i64 %r9059, ptr %t9060
  store i64 16, ptr %t9061
  %r9062 = load i64, ptr %t9060
  %r9063 = load i64, ptr %t9061
  %r9064 = call i64 @rt_wadd(i64 %r9062, i64 %r9063, i64 7)
  store i64 %r9064, ptr %t9065
  %r9066 = load i64, ptr %t9065
  store i64 0, ptr %t9067
  %r9068 = load i64, ptr %t9067
  %r9069 = call i64 @rt_poke(i64 %r9066,i64 %r9068)
  store i64 %r9069, ptr %t9070
  %r9071 = call i64 @rt_lock()
  store i64 %r9071, ptr %t9072
  store i64 1, ptr %t9073
  %r9074 = load i64, ptr %t9073
  %r9075 = call i64 @rt_shared(i64 %r9074)
  store i64 %r9075, ptr %t9076
  store i64 0, ptr %t9077
  %r9078 = load i64, ptr %t9076
  %r9079 = load i64, ptr %t9077
  %r9080 = icmp eq i64 %r9078, %r9079
  %r9081 = zext i1 %r9080 to i64
  store i64 %r9081, ptr %t9082
  %r9083 = load i64, ptr %t9082
  %r9084 = icmp ne i64 %r9083, 0
  store i64 zeroinitializer, ptr %t9085
  br i1 %r9084, label %L9086, label %L9087
L9086:
  store i64 0, ptr %t9089
  %r9090 = load i64, ptr %t9089
  %r9091 = load i64, ptr %t9015
  store i64 %r9091, ptr %t9092
  %r9093 = load i64, ptr %t9092
  %r9094 = call i64 @rt_set_shared(i64 %r9090,i64 %r9093)
  store i64 %r9094, ptr %t9095
  store i64 0, ptr %t9085
  br label %L9088
L9087:
  store i64 1, ptr %t9096
  %r9097 = load i64, ptr %t9096
  %r9098 = call i64 @rt_shared(i64 %r9097)
  store i64 %r9098, ptr %t9099
  store i64 16, ptr %t9100
  %r9101 = load i64, ptr %t9099
  %r9102 = load i64, ptr %t9100
  %r9103 = call i64 @rt_wadd(i64 %r9101, i64 %r9102, i64 7)
  store i64 %r9103, ptr %t9104
  %r9105 = load i64, ptr %t9104
  %r9106 = load i64, ptr %t9015
  store i64 %r9106, ptr %t9107
  %r9108 = load i64, ptr %t9107
  %r9109 = call i64 @rt_poke(i64 %r9105,i64 %r9108)
  store i64 %r9109, ptr %t9110
  store i64 0, ptr %t9085
  br label %L9088
L9088:
  store i64 1, ptr %t9111
  %r9112 = load i64, ptr %t9111
  %r9113 = load i64, ptr %t9015
  store i64 %r9113, ptr %t9114
  %r9115 = load i64, ptr %t9114
  %r9116 = call i64 @rt_set_shared(i64 %r9112,i64 %r9115)
  store i64 %r9116, ptr %t9117
  call void @tr_wake()
  %r9118 = call i64 @rt_unlock()
  store i64 %r9118, ptr %t9119
  store i64 0, ptr %t9120
  %r9121 = load i64, ptr %t9120
  ret i64 %r9121
}
define i64 @rt_task_listen(i64 %a189) {
entry:
  %t9122 = alloca i64
  %t9124 = alloca i64
  %t9126 = alloca i64
  %t9129 = alloca i64
  %t9131 = alloca i64
  %t9132 = alloca i64
  %t9135 = alloca i64
  %t9137 = alloca i64
  %t9142 = alloca i64
  %t9143 = alloca i64
  %t9148 = alloca i64
  %t9152 = alloca i64
  %t9155 = alloca i64
  %t9157 = alloca i64
  %t9162 = alloca i64
  %t9170 = alloca i64
  %t9171 = alloca i64
  %t9176 = alloca i64
  %t9183 = alloca i64
  %t9186 = alloca i64
  %t9187 = alloca i64
  %t9191 = alloca i64
  %t9194 = alloca i64
  %t9197 = alloca i64
  %t9199 = alloca i64
  %t9200 = alloca i64
  %t9204 = alloca i64
  %t9207 = alloca i64
  %t9208 = alloca i64
  %t9212 = alloca i64
  %t9215 = alloca i64
  %t9218 = alloca i64
  %t9179 = alloca i64
  %t9219 = alloca i64
  %t9222 = alloca i64
  %t9224 = alloca i64
  %t9229 = alloca i64
  %t9236 = alloca i64
  %t9239 = alloca i64
  %t9242 = alloca i64
  %t9232 = alloca i64
  %t9244 = alloca i64
  %t9245 = alloca i64
  %t9249 = alloca i64
  %t9252 = alloca i64
  %t9254 = alloca i64
  %t9256 = alloca i64
  %t9260 = alloca i64
  %t9262 = alloca i64
  %t9165 = alloca i64
  %t9266 = alloca i64
  %t9269 = alloca i64
  %t9270 = alloca i64
  %t9274 = alloca i64
  %t9277 = alloca i64
  %t9280 = alloca i64
  %t9282 = alloca i64
  %t9284 = alloca i64
  %t9285 = alloca i64
  %t9290 = alloca i64
  %t9298 = alloca i64
  %t9300 = alloca i64
  %t9302 = alloca i64
  %t9304 = alloca i64
  %t9293 = alloca i64
  store i64 %a189, ptr %t9122
  %r9123 = call i64 @rt_task_ready()
  store i64 %r9123, ptr %t9124
  %r9125 = call i64 @rt_lock()
  store i64 %r9125, ptr %t9126
  br label %L9127
L9127:
  store i64 0, ptr %t9129
  %r9130 = load i64, ptr %t9129
  store i64 %r9130, ptr %t9131
  store i64 0, ptr %t9132
  %r9133 = load i64, ptr %t9132
  %r9134 = call i64 @rt_shared(i64 %r9133)
  store i64 %r9134, ptr %t9135
  %r9136 = load i64, ptr %t9135
  store i64 %r9136, ptr %t9137
  br label %L9138
L9138:
  %r9141 = load i64, ptr %t9137
  store i64 %r9141, ptr %t9142
  store i64 0, ptr %t9143
  %r9144 = load i64, ptr %t9142
  %r9145 = load i64, ptr %t9143
  %r9146 = icmp ne i64 %r9144, %r9145
  %r9147 = zext i1 %r9146 to i64
  store i64 %r9147, ptr %t9148
  %r9149 = load i64, ptr %t9148
  %r9150 = icmp ne i64 %r9149, 0
  br i1 %r9150, label %L9139, label %L9140
L9139:
  %r9151 = load i64, ptr %t9137
  store i64 %r9151, ptr %t9152
  %r9153 = load i64, ptr %t9152
  %r9154 = call i64 @rt_peek(i64 %r9153)
  store i64 %r9154, ptr %t9155
  %r9156 = load i64, ptr %t9122
  store i64 %r9156, ptr %t9157
  %r9158 = load i64, ptr %t9155
  %r9159 = load i64, ptr %t9157
  %r9160 = icmp eq i64 %r9158, %r9159
  %r9161 = zext i1 %r9160 to i64
  store i64 %r9161, ptr %t9162
  %r9163 = load i64, ptr %t9162
  %r9164 = icmp ne i64 %r9163, 0
  store i64 zeroinitializer, ptr %t9165
  br i1 %r9164, label %L9166, label %L9168
L9166:
  %r9169 = load i64, ptr %t9131
  store i64 %r9169, ptr %t9170
  store i64 0, ptr %t9171
  %r9172 = load i64, ptr %t9170
  %r9173 = load i64, ptr %t9171
  %r9174 = icmp eq i64 %r9172, %r9173
  %r9175 = zext i1 %r9174 to i64
  store i64 %r9175, ptr %t9176
  %r9177 = load i64, ptr %t9176
  %r9178 = icmp ne i64 %r9177, 0
  store i64 zeroinitializer, ptr %t9179
  br i1 %r9178, label %L9180, label %L9181
L9180:
  store i64 0, ptr %t9183
  %r9184 = load i64, ptr %t9183
  %r9185 = load i64, ptr %t9137
  store i64 %r9185, ptr %t9186
  store i64 16, ptr %t9187
  %r9188 = load i64, ptr %t9186
  %r9189 = load i64, ptr %t9187
  %r9190 = call i64 @rt_wadd(i64 %r9188, i64 %r9189, i64 7)
  store i64 %r9190, ptr %t9191
  %r9192 = load i64, ptr %t9191
  %r9193 = call i64 @rt_peek(i64 %r9192)
  store i64 %r9193, ptr %t9194
  %r9195 = load i64, ptr %t9194
  %r9196 = call i64 @rt_set_shared(i64 %r9184,i64 %r9195)
  store i64 %r9196, ptr %t9197
  store i64 0, ptr %t9179
  br label %L9182
L9181:
  %r9198 = load i64, ptr %t9131
  store i64 %r9198, ptr %t9199
  store i64 16, ptr %t9200
  %r9201 = load i64, ptr %t9199
  %r9202 = load i64, ptr %t9200
  %r9203 = call i64 @rt_wadd(i64 %r9201, i64 %r9202, i64 7)
  store i64 %r9203, ptr %t9204
  %r9205 = load i64, ptr %t9204
  %r9206 = load i64, ptr %t9137
  store i64 %r9206, ptr %t9207
  store i64 16, ptr %t9208
  %r9209 = load i64, ptr %t9207
  %r9210 = load i64, ptr %t9208
  %r9211 = call i64 @rt_wadd(i64 %r9209, i64 %r9210, i64 7)
  store i64 %r9211, ptr %t9212
  %r9213 = load i64, ptr %t9212
  %r9214 = call i64 @rt_peek(i64 %r9213)
  store i64 %r9214, ptr %t9215
  %r9216 = load i64, ptr %t9215
  %r9217 = call i64 @rt_poke(i64 %r9205,i64 %r9216)
  store i64 %r9217, ptr %t9218
  store i64 0, ptr %t9179
  br label %L9182
L9182:
  store i64 1, ptr %t9219
  %r9220 = load i64, ptr %t9219
  %r9221 = call i64 @rt_shared(i64 %r9220)
  store i64 %r9221, ptr %t9222
  %r9223 = load i64, ptr %t9137
  store i64 %r9223, ptr %t9224
  %r9225 = load i64, ptr %t9222
  %r9226 = load i64, ptr %t9224
  %r9227 = icmp eq i64 %r9225, %r9226
  %r9228 = zext i1 %r9227 to i64
  store i64 %r9228, ptr %t9229
  %r9230 = load i64, ptr %t9229
  %r9231 = icmp ne i64 %r9230, 0
  store i64 zeroinitializer, ptr %t9232
  br i1 %r9231, label %L9233, label %L9235
L9233:
  store i64 1, ptr %t9236
  %r9237 = load i64, ptr %t9236
  %r9238 = load i64, ptr %t9131
  store i64 %r9238, ptr %t9239
  %r9240 = load i64, ptr %t9239
  %r9241 = call i64 @rt_set_shared(i64 %r9237,i64 %r9240)
  store i64 %r9241, ptr %t9242
  store i64 0, ptr %t9232
  br label %L9235
L9235:
  %r9243 = load i64, ptr %t9137
  store i64 %r9243, ptr %t9244
  store i64 8, ptr %t9245
  %r9246 = load i64, ptr %t9244
  %r9247 = load i64, ptr %t9245
  %r9248 = call i64 @rt_wadd(i64 %r9246, i64 %r9247, i64 7)
  store i64 %r9248, ptr %t9249
  %r9250 = load i64, ptr %t9249
  %r9251 = call i64 @rt_peek(i64 %r9250)
  store i64 %r9251, ptr %t9252
  %r9253 = load i64, ptr %t9252
  store i64 %r9253, ptr %t9254
  %r9255 = load i64, ptr %t9137
  store i64 %r9255, ptr %t9256
  %r9257 = load i64, ptr %t9256
  %r9258 = load i64, ptr %t9256
  call void @free(i64 %r9258)
  %r9259 = call i64 @rt_unlock()
  store i64 %r9259, ptr %t9260
  %r9261 = load i64, ptr %t9254
  store i64 %r9261, ptr %t9262
  %r9263 = load i64, ptr %t9262
  ret i64 %r9263
L9264:
  store i64 0, ptr %t9165
  br label %L9168
L9168:
  %r9265 = load i64, ptr %t9137
  store i64 %r9265, ptr %t9266
  %r9267 = load i64, ptr %t9266
  store i64 %r9267, ptr %t9131
  %r9268 = load i64, ptr %t9137
  store i64 %r9268, ptr %t9269
  store i64 16, ptr %t9270
  %r9271 = load i64, ptr %t9269
  %r9272 = load i64, ptr %t9270
  %r9273 = call i64 @rt_wadd(i64 %r9271, i64 %r9272, i64 7)
  store i64 %r9273, ptr %t9274
  %r9275 = load i64, ptr %t9274
  %r9276 = call i64 @rt_peek(i64 %r9275)
  store i64 %r9276, ptr %t9277
  %r9278 = load i64, ptr %t9277
  store i64 %r9278, ptr %t9137
  br label %L9138
L9140:
  %r9279 = call i64 @tr_wait()
  store i64 %r9279, ptr %t9280
  %r9281 = load i64, ptr %t9280
  store i64 %r9281, ptr %t9282
  %r9283 = load i64, ptr %t9282
  store i64 %r9283, ptr %t9284
  store i64 0, ptr %t9285
  %r9286 = load i64, ptr %t9284
  %r9287 = load i64, ptr %t9285
  %r9288 = icmp eq i64 %r9286, %r9287
  %r9289 = zext i1 %r9288 to i64
  store i64 %r9289, ptr %t9290
  %r9291 = load i64, ptr %t9290
  %r9292 = icmp ne i64 %r9291, 0
  store i64 zeroinitializer, ptr %t9293
  br i1 %r9292, label %L9294, label %L9296
L9294:
  %r9297 = call i64 @rt_unlock()
  store i64 %r9297, ptr %t9298
  %r9299 = call i64 @rt_m_prefix()
  store i64 %r9299, ptr %t9300
  %r9301 = call i64 @rt_m_sig_wait()
  store i64 %r9301, ptr %t9302
  %r9303 = call i64 @rt_task_fail()
  store i64 %r9303, ptr %t9304
  %r9305 = load i64, ptr %t9304
  ret i64 %r9305
L9306:
  store i64 0, ptr %t9293
  br label %L9296
L9296:
  br label %L9127
L9128:
  ret i64 0
}
@train_zero = private constant [1 x i64] zeroinitializer

