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
declare i64 @tr_vec_slot(i64)
declare i64 @tr_vec_place(i64, i64)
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
define i64 @rt_peek8(i64 %a52) {
entry:
  %t142 = alloca i64
  %t144 = alloca i64
  %t148 = alloca i64
  store i64 %a52, ptr %t142
  %r143 = load i64, ptr %t142
  store i64 %r143, ptr %t144
  %r145 = load i64, ptr %t144
  %r146 = load i64, ptr %t144
  %r147 = call i64 @tr_peek8(i64 %r146)
  store i64 %r147, ptr %t148
  %r149 = load i64, ptr %t148
  ret i64 %r149
}
define i64 @rt_poke8(i64 %a53,i64 %a54) {
entry:
  %t150 = alloca i64
  %t151 = alloca i64
  %t153 = alloca i64
  %t156 = alloca i64
  store i64 %a53, ptr %t150
  store i64 %a54, ptr %t151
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
define i64 @rt_peek(i64 %a55) {
entry:
  %t160 = alloca i64
  %t162 = alloca i64
  %t166 = alloca i64
  store i64 %a55, ptr %t160
  %r161 = load i64, ptr %t160
  store i64 %r161, ptr %t162
  %r163 = load i64, ptr %t162
  %r164 = load i64, ptr %t162
  %r165 = call i64 @tr_peek64(i64 %r164)
  store i64 %r165, ptr %t166
  %r167 = load i64, ptr %t166
  ret i64 %r167
}
define i64 @rt_poke(i64 %a56,i64 %a57) {
entry:
  %t168 = alloca i64
  %t169 = alloca i64
  %t171 = alloca i64
  %t174 = alloca i64
  store i64 %a56, ptr %t168
  store i64 %a57, ptr %t169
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
define i64 @rt_at(i64 %a58,i64 %a59) {
entry:
  %t178 = alloca i64
  %t179 = alloca i64
  %t181 = alloca i64
  %t184 = alloca i64
  %t186 = alloca i64
  %t192 = alloca i64
  store i64 %a58, ptr %t178
  store i64 %a59, ptr %t179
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
define i64 @rt_slot(i64 %a60,i64 %a61,i64 %a62) {
entry:
  %t194 = alloca i64
  %t195 = alloca i64
  %t196 = alloca i64
  %t198 = alloca i64
  %t201 = alloca i64
  %t204 = alloca i64
  %t210 = alloca i64
  store i64 %a60, ptr %t194
  store i64 %a61, ptr %t195
  store i64 %a62, ptr %t196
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
define i64 @rt_err(i64 %a63) {
entry:
  %t212 = alloca i64
  %t214 = alloca i64
  store i64 %a63, ptr %t212
  %r213 = load i64, ptr %t212
  store i64 %r213, ptr %t214
  %r215 = load i64, ptr %t214
  %r216 = load i64, ptr %t214
  call void @tr_err(i64 %r216)
  ret i64 0
}
define i64 @rt_quit(i64 %a64) {
entry:
  %t217 = alloca i64
  %t219 = alloca i64
  store i64 %a64, ptr %t217
  %r218 = load i64, ptr %t217
  store i64 %r218, ptr %t219
  %r220 = load i64, ptr %t219
  %r221 = load i64, ptr %t219
  %r222 = trunc i64 %r221 to i32
  call void @exit(i32 %r222)
  ret i64 0
}
define i64 @rt_st(i64 %a65) {
entry:
  %t223 = alloca i64
  %t225 = alloca i64
  %t227 = alloca i64
  %t229 = alloca i64
  %t232 = alloca i64
  %t235 = alloca i64
  %t238 = alloca i64
  store i64 %a65, ptr %t223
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
define i64 @rt_set_st(i64 %a66,i64 %a67) {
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
  store i64 %a66, ptr %t240
  store i64 %a67, ptr %t241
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
define i64 @rt_err_cstr(i64 %a68) {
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
  store i64 %a68, ptr %t1496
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
define i64 @rt_err_int(i64 %a69) {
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
  store i64 %a69, ptr %t1536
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
define i64 @rt_err_digits_neg(i64 %a70) {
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
  store i64 %a70, ptr %t1634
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
define i64 @rt_panic_train(i64 %a71) {
entry:
  %t1684 = alloca i64
  %t1686 = alloca i64
  %t1688 = alloca i64
  %t1691 = alloca i64
  %t1693 = alloca i64
  store i64 %a71, ptr %t1684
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
define i64 @rt_demand(i64 %a72,i64 %a73) {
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
  store i64 %a72, ptr %t1695
  store i64 %a73, ptr %t1696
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
define i64 @rt_grown_cap(i64 %a74,i64 %a75,i64 %a76) {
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
  store i64 %a74, ptr %t1729
  store i64 %a75, ptr %t1730
  store i64 %a76, ptr %t1731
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
define i64 @rt_resize(i64 %a77,i64 %a78) {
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
  store i64 %a77, ptr %t1799
  store i64 %a78, ptr %t1800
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
define i64 @rt_s_slot(i64 %a79) {
entry:
  %t1832 = alloca i64
  %t1833 = alloca i64
  %t1836 = alloca i64
  %t1839 = alloca i64
  %t1841 = alloca i64
  %t1844 = alloca i64
  store i64 %a79, ptr %t1832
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
define i64 @rt_sv_obj(i64 %a80) {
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
  store i64 %a80, ptr %t2110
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
define i64 @rt_s_reserve(i64 %a81,i64 %a82) {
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
  store i64 %a81, ptr %t2179
  store i64 %a82, ptr %t2180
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
define i64 @rt_str_free(i64 %a83) {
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
  store i64 %a83, ptr %t2265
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
define i64 @rt_str_copy(i64 %a84) {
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
  store i64 %a84, ptr %t2372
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
define i64 @rt_str_push_byte(i64 %a85,i64 %a86) {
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
  store i64 %a85, ptr %t2460
  store i64 %a86, ptr %t2461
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
define i64 @rt_str_push_char(i64 %a87,i64 %a88) {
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
  store i64 %a87, ptr %t2526
  store i64 %a88, ptr %t2527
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
define i64 @rt_str_len(i64 %a89) {
entry:
  %t2847 = alloca i64
  %t2849 = alloca i64
  %t2852 = alloca i64
  %t2855 = alloca i64
  store i64 %a89, ptr %t2847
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
define i64 @rt_str_cstr(i64 %a90) {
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
  store i64 %a90, ptr %t2857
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
define i64 @rt_s_append(i64 %a91,i64 %a92,i64 %a93) {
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
  store i64 %a91, ptr %t2916
  store i64 %a92, ptr %t2917
  store i64 %a93, ptr %t2918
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
define i64 @rt_str_push_handle(i64 %a94,i64 %a95) {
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
  store i64 %a94, ptr %t3003
  store i64 %a95, ptr %t3004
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
define i64 @rt_str_push_cstr(i64 %a96,i64 %a97) {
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
  store i64 %a96, ptr %t3112
  store i64 %a97, ptr %t3113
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
define i64 @rt_decimal_digits(i64 %a98) {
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
  store i64 %a98, ptr %t3158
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
define i64 @rt_push_decimal(i64 %a99,i64 %a100,i64 %a101) {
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
  store i64 %a99, ptr %t3467
  store i64 %a100, ptr %t3468
  store i64 %a101, ptr %t3469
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
define i64 @rt_push_float(i64 %a102,i64 %a103,i64 %a104) {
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
  store i64 %a102, ptr %t3768
  store i64 %a103, ptr %t3769
  store i64 %a104, ptr %t3770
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
define i64 @rt_str_push_value(i64 %a105,i64 %a106,i64 %a107) {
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
  store i64 %a105, ptr %t4008
  store i64 %a106, ptr %t4009
  store i64 %a107, ptr %t4010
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
define i64 @rt_str_equal(i64 %a108,i64 %a109) {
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
  store i64 %a108, ptr %t4246
  store i64 %a109, ptr %t4247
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
define i64 @rt_str_say(i64 %a110) {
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
  store i64 %a110, ptr %t4359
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
define i64 @rt_display(i64 %a111,i64 %a112) {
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
  store i64 %a111, ptr %t4411
  store i64 %a112, ptr %t4412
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
define i64 @rt_v_slot(i64 %a113) {
entry:
  %t4440 = alloca i64
  %t4441 = alloca i64
  %t4444 = alloca i64
  %t4447 = alloca i64
  %t4449 = alloca i64
  %t4452 = alloca i64
  store i64 %a113, ptr %t4440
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
define i64 @rt_vec_obj(i64 %a114) {
entry:
  %t4742 = alloca i64
  %t4744 = alloca i64
  %t4748 = alloca i64
  store i64 %a114, ptr %t4742
  %r4743 = load i64, ptr %t4742
  store i64 %r4743, ptr %t4744
  %r4745 = load i64, ptr %t4744
  %r4746 = load i64, ptr %t4744
  %r4747 = call i64 @tr_vec_slot(i64 %r4746)
  store i64 %r4747, ptr %t4748
  %r4749 = load i64, ptr %t4748
  ret i64 %r4749
}
define i64 @rt_plain(i64 %a115) {
entry:
  %t4750 = alloca i64
  %t4752 = alloca i64
  %t4753 = alloca i64
  %t4758 = alloca i64
  %t4760 = alloca i64
  %t4766 = alloca i64
  %t4767 = alloca i64
  %t4772 = alloca i64
  store i64 %a115, ptr %t4750
  %r4751 = load i64, ptr %t4750
  store i64 %r4751, ptr %t4752
  store i64 3, ptr %t4753
  %r4754 = load i64, ptr %t4752
  %r4755 = load i64, ptr %t4753
  %r4756 = icmp ne i64 %r4754, %r4755
  %r4757 = zext i1 %r4756 to i64
  store i64 %r4757, ptr %t4758
  %r4759 = load i64, ptr %t4758
  store i64 %r4759, ptr %t4760
  %r4761 = load i64, ptr %t4760
  %r4762 = icmp ne i64 %r4761, 0
  br i1 %r4762, label %L4763, label %L4764
L4763:
  %r4765 = load i64, ptr %t4750
  store i64 %r4765, ptr %t4766
  store i64 1000, ptr %t4767
  %r4768 = load i64, ptr %t4766
  %r4769 = load i64, ptr %t4767
  %r4770 = icmp slt i64 %r4768, %r4769
  %r4771 = zext i1 %r4770 to i64
  store i64 %r4771, ptr %t4772
  %r4773 = load i64, ptr %t4772
  store i64 %r4773, ptr %t4760
  br label %L4764
L4764:
  %r4774 = load i64, ptr %t4760
  ret i64 %r4774
}
define i64 @rt_vec_drop_elem(i64 %a116,i64 %a117) {
entry:
  %t4775 = alloca i64
  %t4776 = alloca i64
  %t4778 = alloca i64
  %t4779 = alloca i64
  %t4784 = alloca i64
  %t4792 = alloca i64
  %t4795 = alloca i64
  %t4797 = alloca i64
  %t4798 = alloca i64
  %t4803 = alloca i64
  %t4811 = alloca i64
  %t4814 = alloca i64
  %t4816 = alloca i64
  %t4817 = alloca i64
  %t4822 = alloca i64
  %t4829 = alloca i64
  %t4832 = alloca i64
  %t4833 = alloca i64
  %t4838 = alloca i64
  %t4846 = alloca i64
  %t4848 = alloca i64
  %t4850 = alloca i64
  %t4841 = alloca i64
  %t4851 = alloca i64
  %t4854 = alloca i64
  %t4857 = alloca i64
  %t4860 = alloca i64
  %t4825 = alloca i64
  %t4806 = alloca i64
  %t4787 = alloca i64
  store i64 %a116, ptr %t4775
  store i64 %a117, ptr %t4776
  %r4777 = load i64, ptr %t4775
  store i64 %r4777, ptr %t4778
  store i64 3, ptr %t4779
  %r4780 = load i64, ptr %t4778
  %r4781 = load i64, ptr %t4779
  %r4782 = icmp eq i64 %r4780, %r4781
  %r4783 = zext i1 %r4782 to i64
  store i64 %r4783, ptr %t4784
  %r4785 = load i64, ptr %t4784
  %r4786 = icmp ne i64 %r4785, 0
  store i64 zeroinitializer, ptr %t4787
  br i1 %r4786, label %L4788, label %L4789
L4788:
  %r4791 = load i64, ptr %t4776
  store i64 %r4791, ptr %t4792
  %r4793 = load i64, ptr %t4792
  %r4794 = call i64 @rt_str_free(i64 %r4793)
  store i64 %r4794, ptr %t4795
  store i64 0, ptr %t4787
  br label %L4790
L4789:
  %r4796 = load i64, ptr %t4775
  store i64 %r4796, ptr %t4797
  store i64 1000000, ptr %t4798
  %r4799 = load i64, ptr %t4797
  %r4800 = load i64, ptr %t4798
  %r4801 = icmp sge i64 %r4799, %r4800
  %r4802 = zext i1 %r4801 to i64
  store i64 %r4802, ptr %t4803
  %r4804 = load i64, ptr %t4803
  %r4805 = icmp ne i64 %r4804, 0
  store i64 zeroinitializer, ptr %t4806
  br i1 %r4805, label %L4807, label %L4808
L4807:
  %r4810 = load i64, ptr %t4776
  store i64 %r4810, ptr %t4811
  %r4812 = load i64, ptr %t4811
  %r4813 = call i64 @rt_vec_free(i64 %r4812)
  store i64 %r4813, ptr %t4814
  store i64 0, ptr %t4806
  br label %L4809
L4808:
  %r4815 = load i64, ptr %t4775
  store i64 %r4815, ptr %t4816
  store i64 1000, ptr %t4817
  %r4818 = load i64, ptr %t4816
  %r4819 = load i64, ptr %t4817
  %r4820 = icmp sge i64 %r4818, %r4819
  %r4821 = zext i1 %r4820 to i64
  store i64 %r4821, ptr %t4822
  %r4823 = load i64, ptr %t4822
  %r4824 = icmp ne i64 %r4823, 0
  store i64 zeroinitializer, ptr %t4825
  br i1 %r4824, label %L4826, label %L4828
L4826:
  store i64 12, ptr %t4829
  %r4830 = load i64, ptr %t4829
  %r4831 = call i64 @rt_st(i64 %r4830)
  store i64 %r4831, ptr %t4832
  store i64 0, ptr %t4833
  %r4834 = load i64, ptr %t4832
  %r4835 = load i64, ptr %t4833
  %r4836 = icmp eq i64 %r4834, %r4835
  %r4837 = zext i1 %r4836 to i64
  store i64 %r4837, ptr %t4838
  %r4839 = load i64, ptr %t4838
  %r4840 = icmp ne i64 %r4839, 0
  store i64 zeroinitializer, ptr %t4841
  br i1 %r4840, label %L4842, label %L4844
L4842:
  %r4845 = call i64 @rt_m_prefix()
  store i64 %r4845, ptr %t4846
  %r4847 = call i64 @rt_m_drop_hook()
  store i64 %r4847, ptr %t4848
  %r4849 = call i64 @rt_die()
  store i64 %r4849, ptr %t4850
  store i64 0, ptr %t4841
  br label %L4844
L4844:
  store i64 12, ptr %t4851
  %r4852 = load i64, ptr %t4851
  %r4853 = call i64 @rt_st(i64 %r4852)
  store i64 %r4853, ptr %t4854
  %r4855 = load i64, ptr %t4854
  %r4856 = load i64, ptr %t4775
  store i64 %r4856, ptr %t4857
  %r4858 = load i64, ptr %t4857
  %r4859 = load i64, ptr %t4776
  store i64 %r4859, ptr %t4860
  %r4861 = load i64, ptr %t4860
  %r4862 = load i64, ptr %t4854
  %r4863 = load i64, ptr %t4857
  %r4864 = load i64, ptr %t4860
  call void @tr_call2v(i64 %r4862, i64 %r4863, i64 %r4864)
  store i64 0, ptr %t4825
  br label %L4828
L4828:
  %r4865 = load i64, ptr %t4825
  store i64 %r4865, ptr %t4806
  br label %L4809
L4809:
  %r4866 = load i64, ptr %t4806
  store i64 %r4866, ptr %t4787
  br label %L4790
L4790:
  %r4867 = load i64, ptr %t4787
  ret i64 %r4867
}
define i64 @rt_vec_copy_elem(i64 %a118,i64 %a119) {
entry:
  %t4868 = alloca i64
  %t4869 = alloca i64
  %t4871 = alloca i64
  %t4872 = alloca i64
  %t4877 = alloca i64
  %t4885 = alloca i64
  %t4888 = alloca i64
  %t4880 = alloca i64
  %t4892 = alloca i64
  %t4893 = alloca i64
  %t4898 = alloca i64
  %t4906 = alloca i64
  %t4909 = alloca i64
  %t4901 = alloca i64
  %t4913 = alloca i64
  %t4914 = alloca i64
  %t4919 = alloca i64
  %t4926 = alloca i64
  %t4929 = alloca i64
  %t4930 = alloca i64
  %t4935 = alloca i64
  %t4943 = alloca i64
  %t4945 = alloca i64
  %t4947 = alloca i64
  %t4938 = alloca i64
  %t4948 = alloca i64
  %t4951 = alloca i64
  %t4954 = alloca i64
  %t4957 = alloca i64
  %t4963 = alloca i64
  %t4922 = alloca i64
  %t4967 = alloca i64
  store i64 %a118, ptr %t4868
  store i64 %a119, ptr %t4869
  %r4870 = load i64, ptr %t4868
  store i64 %r4870, ptr %t4871
  store i64 3, ptr %t4872
  %r4873 = load i64, ptr %t4871
  %r4874 = load i64, ptr %t4872
  %r4875 = icmp eq i64 %r4873, %r4874
  %r4876 = zext i1 %r4875 to i64
  store i64 %r4876, ptr %t4877
  %r4878 = load i64, ptr %t4877
  %r4879 = icmp ne i64 %r4878, 0
  store i64 zeroinitializer, ptr %t4880
  br i1 %r4879, label %L4881, label %L4883
L4881:
  %r4884 = load i64, ptr %t4869
  store i64 %r4884, ptr %t4885
  %r4886 = load i64, ptr %t4885
  %r4887 = call i64 @rt_str_copy(i64 %r4886)
  store i64 %r4887, ptr %t4888
  %r4889 = load i64, ptr %t4888
  ret i64 %r4889
L4890:
  store i64 0, ptr %t4880
  br label %L4883
L4883:
  %r4891 = load i64, ptr %t4868
  store i64 %r4891, ptr %t4892
  store i64 1000000, ptr %t4893
  %r4894 = load i64, ptr %t4892
  %r4895 = load i64, ptr %t4893
  %r4896 = icmp sge i64 %r4894, %r4895
  %r4897 = zext i1 %r4896 to i64
  store i64 %r4897, ptr %t4898
  %r4899 = load i64, ptr %t4898
  %r4900 = icmp ne i64 %r4899, 0
  store i64 zeroinitializer, ptr %t4901
  br i1 %r4900, label %L4902, label %L4904
L4902:
  %r4905 = load i64, ptr %t4869
  store i64 %r4905, ptr %t4906
  %r4907 = load i64, ptr %t4906
  %r4908 = call i64 @rt_vec_copy(i64 %r4907)
  store i64 %r4908, ptr %t4909
  %r4910 = load i64, ptr %t4909
  ret i64 %r4910
L4911:
  store i64 0, ptr %t4901
  br label %L4904
L4904:
  %r4912 = load i64, ptr %t4868
  store i64 %r4912, ptr %t4913
  store i64 1000, ptr %t4914
  %r4915 = load i64, ptr %t4913
  %r4916 = load i64, ptr %t4914
  %r4917 = icmp sge i64 %r4915, %r4916
  %r4918 = zext i1 %r4917 to i64
  store i64 %r4918, ptr %t4919
  %r4920 = load i64, ptr %t4919
  %r4921 = icmp ne i64 %r4920, 0
  store i64 zeroinitializer, ptr %t4922
  br i1 %r4921, label %L4923, label %L4925
L4923:
  store i64 11, ptr %t4926
  %r4927 = load i64, ptr %t4926
  %r4928 = call i64 @rt_st(i64 %r4927)
  store i64 %r4928, ptr %t4929
  store i64 0, ptr %t4930
  %r4931 = load i64, ptr %t4929
  %r4932 = load i64, ptr %t4930
  %r4933 = icmp eq i64 %r4931, %r4932
  %r4934 = zext i1 %r4933 to i64
  store i64 %r4934, ptr %t4935
  %r4936 = load i64, ptr %t4935
  %r4937 = icmp ne i64 %r4936, 0
  store i64 zeroinitializer, ptr %t4938
  br i1 %r4937, label %L4939, label %L4941
L4939:
  %r4942 = call i64 @rt_m_prefix()
  store i64 %r4942, ptr %t4943
  %r4944 = call i64 @rt_m_copy_hook()
  store i64 %r4944, ptr %t4945
  %r4946 = call i64 @rt_die()
  store i64 %r4946, ptr %t4947
  store i64 0, ptr %t4938
  br label %L4941
L4941:
  store i64 11, ptr %t4948
  %r4949 = load i64, ptr %t4948
  %r4950 = call i64 @rt_st(i64 %r4949)
  store i64 %r4950, ptr %t4951
  %r4952 = load i64, ptr %t4951
  %r4953 = load i64, ptr %t4868
  store i64 %r4953, ptr %t4954
  %r4955 = load i64, ptr %t4954
  %r4956 = load i64, ptr %t4869
  store i64 %r4956, ptr %t4957
  %r4958 = load i64, ptr %t4957
  %r4959 = load i64, ptr %t4951
  %r4960 = load i64, ptr %t4954
  %r4961 = load i64, ptr %t4957
  %r4962 = call i64 @tr_call2(i64 %r4959, i64 %r4960, i64 %r4961)
  store i64 %r4962, ptr %t4963
  %r4964 = load i64, ptr %t4963
  ret i64 %r4964
L4965:
  store i64 0, ptr %t4922
  br label %L4925
L4925:
  %r4966 = load i64, ptr %t4869
  store i64 %r4966, ptr %t4967
  %r4968 = load i64, ptr %t4967
  ret i64 %r4968
}
define i64 @rt_vec_free(i64 %a120) {
entry:
  %t4969 = alloca i64
  %t4971 = alloca i64
  %t4972 = alloca i64
  %t4977 = alloca i64
  %t4984 = alloca i64
  %t4980 = alloca i64
  %t4988 = alloca i64
  %t4991 = alloca i64
  %t4993 = alloca i64
  %t4995 = alloca i64
  %t4998 = alloca i64
  %t5000 = alloca i64
  %t5002 = alloca i64
  %t5004 = alloca i64
  %t5007 = alloca i64
  %t5010 = alloca i64
  %t5012 = alloca i64
  %t5013 = alloca i64
  %t5015 = alloca i64
  %t5017 = alloca i64
  %t5020 = alloca i64
  %t5028 = alloca i64
  %t5023 = alloca i64
  %t5034 = alloca i64
  %t5036 = alloca i64
  %t5041 = alloca i64
  %t5045 = alloca i64
  %t5048 = alloca i64
  %t5051 = alloca i64
  %t5053 = alloca i64
  %t5056 = alloca i64
  %t5059 = alloca i64
  %t5062 = alloca i64
  %t5065 = alloca i64
  %t5068 = alloca i64
  %t5071 = alloca i64
  %t5072 = alloca i64
  %t5076 = alloca i64
  %t5079 = alloca i64
  %t5082 = alloca i64
  %t5084 = alloca i64
  %t5086 = alloca i64
  %t5088 = alloca i64
  %t5091 = alloca i64
  %t5094 = alloca i64
  %t5098 = alloca i64
  %t5100 = alloca i64
  %t5103 = alloca i64
  %t5105 = alloca i64
  %t5108 = alloca i64
  %t5110 = alloca i64
  %t5112 = alloca i64
  %t5115 = alloca i64
  %t5117 = alloca i64
  %t5120 = alloca i64
  %t5122 = alloca i64
  %t5124 = alloca i64
  %t5127 = alloca i64
  %t5128 = alloca i64
  %t5132 = alloca i64
  %t5135 = alloca i64
  %t5136 = alloca i64
  %t5139 = alloca i64
  %t5140 = alloca i64
  %t5144 = alloca i64
  %t5147 = alloca i64
  %t5148 = alloca i64
  %t5150 = alloca i64
  %t5153 = alloca i64
  %t5154 = alloca i64
  %t5158 = alloca i64
  %t5161 = alloca i64
  %t5162 = alloca i64
  store i64 %a120, ptr %t4969
  %r4970 = load i64, ptr %t4969
  store i64 %r4970, ptr %t4971
  store i64 -1, ptr %t4972
  %r4973 = load i64, ptr %t4971
  %r4974 = load i64, ptr %t4972
  %r4975 = icmp eq i64 %r4973, %r4974
  %r4976 = zext i1 %r4975 to i64
  store i64 %r4976, ptr %t4977
  %r4978 = load i64, ptr %t4977
  %r4979 = icmp ne i64 %r4978, 0
  store i64 zeroinitializer, ptr %t4980
  br i1 %r4979, label %L4981, label %L4983
L4981:
  store i64 0, ptr %t4984
  %r4985 = load i64, ptr %t4984
  ret i64 %r4985
L4986:
  store i64 0, ptr %t4980
  br label %L4983
L4983:
  %r4987 = load i64, ptr %t4969
  store i64 %r4987, ptr %t4988
  %r4989 = load i64, ptr %t4988
  %r4990 = call i64 @rt_vec_obj(i64 %r4989)
  store i64 %r4990, ptr %t4991
  %r4992 = load i64, ptr %t4991
  store i64 %r4992, ptr %t4993
  %r4994 = load i64, ptr %t4993
  store i64 %r4994, ptr %t4995
  %r4996 = load i64, ptr %t4995
  %r4997 = call i64 @rt_peek(i64 %r4996)
  store i64 %r4997, ptr %t4998
  %r4999 = load i64, ptr %t4998
  store i64 %r4999, ptr %t5000
  %r5001 = load i64, ptr %t4993
  store i64 %r5001, ptr %t5002
  %r5003 = load i64, ptr %t5002
  store i64 3, ptr %t5004
  %r5005 = load i64, ptr %t5004
  %r5006 = call i64 @rt_at(i64 %r5003,i64 %r5005)
  store i64 %r5006, ptr %t5007
  %r5008 = load i64, ptr %t5007
  %r5009 = call i64 @rt_peek(i64 %r5008)
  store i64 %r5009, ptr %t5010
  %r5011 = load i64, ptr %t5010
  store i64 %r5011, ptr %t5012
  store i64 0, ptr %t5013
  %r5014 = load i64, ptr %t5013
  store i64 %r5014, ptr %t5015
  %r5016 = load i64, ptr %t5012
  store i64 %r5016, ptr %t5017
  %r5018 = load i64, ptr %t5017
  %r5019 = call i64 @rt_plain(i64 %r5018)
  store i64 %r5019, ptr %t5020
  %r5021 = load i64, ptr %t5020
  %r5022 = icmp ne i64 %r5021, 0
  store i64 zeroinitializer, ptr %t5023
  br i1 %r5022, label %L5024, label %L5026
L5024:
  %r5027 = load i64, ptr %t5000
  store i64 %r5027, ptr %t5028
  %r5029 = load i64, ptr %t5028
  store i64 %r5029, ptr %t5015
  store i64 0, ptr %t5023
  br label %L5026
L5026:
  br label %L5030
L5030:
  %r5033 = load i64, ptr %t5015
  store i64 %r5033, ptr %t5034
  %r5035 = load i64, ptr %t5000
  store i64 %r5035, ptr %t5036
  %r5037 = load i64, ptr %t5034
  %r5038 = load i64, ptr %t5036
  %r5039 = icmp slt i64 %r5037, %r5038
  %r5040 = zext i1 %r5039 to i64
  store i64 %r5040, ptr %t5041
  %r5042 = load i64, ptr %t5041
  %r5043 = icmp ne i64 %r5042, 0
  br i1 %r5043, label %L5031, label %L5032
L5031:
  %r5044 = load i64, ptr %t5012
  store i64 %r5044, ptr %t5045
  %r5046 = load i64, ptr %t5045
  %r5047 = load i64, ptr %t4969
  store i64 %r5047, ptr %t5048
  %r5049 = load i64, ptr %t5048
  %r5050 = call i64 @rt_v_slot(i64 %r5049)
  store i64 %r5050, ptr %t5051
  %r5052 = load i64, ptr %t5051
  store i64 2, ptr %t5053
  %r5054 = load i64, ptr %t5053
  %r5055 = call i64 @rt_at(i64 %r5052,i64 %r5054)
  store i64 %r5055, ptr %t5056
  %r5057 = load i64, ptr %t5056
  %r5058 = call i64 @rt_peek(i64 %r5057)
  store i64 %r5058, ptr %t5059
  %r5060 = load i64, ptr %t5059
  %r5061 = load i64, ptr %t5015
  store i64 %r5061, ptr %t5062
  %r5063 = load i64, ptr %t5062
  %r5064 = call i64 @rt_at(i64 %r5060,i64 %r5063)
  store i64 %r5064, ptr %t5065
  %r5066 = load i64, ptr %t5065
  %r5067 = call i64 @rt_peek(i64 %r5066)
  store i64 %r5067, ptr %t5068
  %r5069 = load i64, ptr %t5068
  %r5070 = call i64 @rt_vec_drop_elem(i64 %r5046,i64 %r5069)
  store i64 %r5070, ptr %t5071
  store i64 1, ptr %t5072
  %r5073 = load i64, ptr %t5015
  %r5074 = load i64, ptr %t5072
  %r5075 = call i64 @rt_wadd(i64 %r5073, i64 %r5074, i64 7)
  store i64 %r5075, ptr %t5076
  %r5077 = load i64, ptr %t5076
  store i64 %r5077, ptr %t5015
  br label %L5030
L5032:
  %r5078 = load i64, ptr %t4969
  store i64 %r5078, ptr %t5079
  %r5080 = load i64, ptr %t5079
  %r5081 = call i64 @rt_v_slot(i64 %r5080)
  store i64 %r5081, ptr %t5082
  %r5083 = load i64, ptr %t5082
  store i64 %r5083, ptr %t5084
  %r5085 = load i64, ptr %t5084
  store i64 %r5085, ptr %t5086
  %r5087 = load i64, ptr %t5086
  store i64 2, ptr %t5088
  %r5089 = load i64, ptr %t5088
  %r5090 = call i64 @rt_at(i64 %r5087,i64 %r5089)
  store i64 %r5090, ptr %t5091
  %r5092 = load i64, ptr %t5091
  %r5093 = call i64 @rt_peek(i64 %r5092)
  store i64 %r5093, ptr %t5094
  %r5095 = load i64, ptr %t5094
  %r5096 = load i64, ptr %t5094
  call void @free(i64 %r5096)
  %r5097 = load i64, ptr %t5084
  store i64 %r5097, ptr %t5098
  %r5099 = load i64, ptr %t5098
  store i64 2, ptr %t5100
  %r5101 = load i64, ptr %t5100
  %r5102 = call i64 @rt_at(i64 %r5099,i64 %r5101)
  store i64 %r5102, ptr %t5103
  %r5104 = load i64, ptr %t5103
  store i64 0, ptr %t5105
  %r5106 = load i64, ptr %t5105
  %r5107 = call i64 @rt_poke(i64 %r5104,i64 %r5106)
  store i64 %r5107, ptr %t5108
  %r5109 = load i64, ptr %t5084
  store i64 %r5109, ptr %t5110
  %r5111 = load i64, ptr %t5110
  store i64 1, ptr %t5112
  %r5113 = load i64, ptr %t5112
  %r5114 = call i64 @rt_at(i64 %r5111,i64 %r5113)
  store i64 %r5114, ptr %t5115
  %r5116 = load i64, ptr %t5115
  store i64 -1, ptr %t5117
  %r5118 = load i64, ptr %t5117
  %r5119 = call i64 @rt_poke(i64 %r5116,i64 %r5118)
  store i64 %r5119, ptr %t5120
  %r5121 = load i64, ptr %t5084
  store i64 %r5121, ptr %t5122
  %r5123 = load i64, ptr %t5122
  store i64 8, ptr %t5124
  %r5125 = load i64, ptr %t5124
  %r5126 = call i64 @rt_st(i64 %r5125)
  store i64 %r5126, ptr %t5127
  store i64 1, ptr %t5128
  %r5129 = load i64, ptr %t5127
  %r5130 = load i64, ptr %t5128
  %r5131 = call i64 @rt_wsub(i64 %r5129, i64 %r5130, i64 7)
  store i64 %r5131, ptr %t5132
  %r5133 = load i64, ptr %t5132
  %r5134 = call i64 @rt_poke(i64 %r5123,i64 %r5133)
  store i64 %r5134, ptr %t5135
  store i64 8, ptr %t5136
  %r5137 = load i64, ptr %t5136
  %r5138 = load i64, ptr %t4969
  store i64 %r5138, ptr %t5139
  store i64 1, ptr %t5140
  %r5141 = load i64, ptr %t5139
  %r5142 = load i64, ptr %t5140
  %r5143 = call i64 @rt_wadd(i64 %r5141, i64 %r5142, i64 7)
  store i64 %r5143, ptr %t5144
  %r5145 = load i64, ptr %t5144
  %r5146 = call i64 @rt_set_st(i64 %r5137,i64 %r5145)
  store i64 %r5146, ptr %t5147
  store i64 9, ptr %t5148
  %r5149 = load i64, ptr %t5148
  store i64 9, ptr %t5150
  %r5151 = load i64, ptr %t5150
  %r5152 = call i64 @rt_st(i64 %r5151)
  store i64 %r5152, ptr %t5153
  store i64 1, ptr %t5154
  %r5155 = load i64, ptr %t5153
  %r5156 = load i64, ptr %t5154
  %r5157 = call i64 @rt_wsub(i64 %r5155, i64 %r5156, i64 7)
  store i64 %r5157, ptr %t5158
  %r5159 = load i64, ptr %t5158
  %r5160 = call i64 @rt_set_st(i64 %r5149,i64 %r5159)
  store i64 %r5160, ptr %t5161
  store i64 0, ptr %t5162
  %r5163 = load i64, ptr %t5162
  ret i64 %r5163
}
define i64 @rt_vec_len(i64 %a121) {
entry:
  %t5164 = alloca i64
  %t5166 = alloca i64
  %t5169 = alloca i64
  %t5172 = alloca i64
  store i64 %a121, ptr %t5164
  %r5165 = load i64, ptr %t5164
  store i64 %r5165, ptr %t5166
  %r5167 = load i64, ptr %t5166
  %r5168 = call i64 @rt_vec_obj(i64 %r5167)
  store i64 %r5168, ptr %t5169
  %r5170 = load i64, ptr %t5169
  %r5171 = call i64 @rt_peek(i64 %r5170)
  store i64 %r5171, ptr %t5172
  %r5173 = load i64, ptr %t5172
  ret i64 %r5173
}
define i64 @rt_vec_room(i64 %a122,i64 %a123) {
entry:
  %t5174 = alloca i64
  %t5175 = alloca i64
  %t5177 = alloca i64
  %t5179 = alloca i64
  %t5181 = alloca i64
  %t5184 = alloca i64
  %t5187 = alloca i64
  %t5192 = alloca i64
  %t5200 = alloca i64
  %t5202 = alloca i64
  %t5205 = alloca i64
  %t5208 = alloca i64
  %t5211 = alloca i64
  %t5213 = alloca i64
  %t5216 = alloca i64
  %t5218 = alloca i64
  %t5220 = alloca i64
  %t5222 = alloca i64
  %t5223 = alloca i64
  %t5227 = alloca i64
  %t5232 = alloca i64
  %t5240 = alloca i64
  %t5235 = alloca i64
  %t5242 = alloca i64
  %t5244 = alloca i64
  %t5247 = alloca i64
  %t5250 = alloca i64
  %t5252 = alloca i64
  %t5255 = alloca i64
  %t5258 = alloca i64
  %t5261 = alloca i64
  %t5262 = alloca i64
  %t5266 = alloca i64
  %t5269 = alloca i64
  %t5272 = alloca i64
  %t5274 = alloca i64
  %t5276 = alloca i64
  %t5279 = alloca i64
  %t5282 = alloca i64
  %t5285 = alloca i64
  %t5195 = alloca i64
  store i64 %a122, ptr %t5174
  store i64 %a123, ptr %t5175
  %r5176 = load i64, ptr %t5175
  store i64 %r5176, ptr %t5177
  %r5178 = load i64, ptr %t5174
  store i64 %r5178, ptr %t5179
  %r5180 = load i64, ptr %t5179
  store i64 1, ptr %t5181
  %r5182 = load i64, ptr %t5181
  %r5183 = call i64 @rt_at(i64 %r5180,i64 %r5182)
  store i64 %r5183, ptr %t5184
  %r5185 = load i64, ptr %t5184
  %r5186 = call i64 @rt_peek(i64 %r5185)
  store i64 %r5186, ptr %t5187
  %r5188 = load i64, ptr %t5177
  %r5189 = load i64, ptr %t5187
  %r5190 = icmp sgt i64 %r5188, %r5189
  %r5191 = zext i1 %r5190 to i64
  store i64 %r5191, ptr %t5192
  %r5193 = load i64, ptr %t5192
  %r5194 = icmp ne i64 %r5193, 0
  store i64 zeroinitializer, ptr %t5195
  br i1 %r5194, label %L5196, label %L5198
L5196:
  %r5199 = load i64, ptr %t5174
  store i64 %r5199, ptr %t5200
  %r5201 = load i64, ptr %t5200
  store i64 1, ptr %t5202
  %r5203 = load i64, ptr %t5202
  %r5204 = call i64 @rt_at(i64 %r5201,i64 %r5203)
  store i64 %r5204, ptr %t5205
  %r5206 = load i64, ptr %t5205
  %r5207 = call i64 @rt_peek(i64 %r5206)
  store i64 %r5207, ptr %t5208
  %r5209 = load i64, ptr %t5208
  %r5210 = load i64, ptr %t5175
  store i64 %r5210, ptr %t5211
  %r5212 = load i64, ptr %t5211
  store i64 8, ptr %t5213
  %r5214 = load i64, ptr %t5213
  %r5215 = call i64 @rt_grown_cap(i64 %r5209,i64 %r5212,i64 %r5214)
  store i64 %r5215, ptr %t5216
  %r5217 = load i64, ptr %t5216
  store i64 %r5217, ptr %t5218
  %r5219 = load i64, ptr %t5218
  store i64 %r5219, ptr %t5220
  %r5221 = call i64 @rt_max_word()
  store i64 %r5221, ptr %t5222
  store i64 8, ptr %t5223
  %r5224 = load i64, ptr %t5222
  %r5225 = load i64, ptr %t5223
  %r5226 = call i64 @rt_wquotient(i64 %r5224, i64 %r5225, i64 7)
  store i64 %r5226, ptr %t5227
  %r5228 = load i64, ptr %t5220
  %r5229 = load i64, ptr %t5227
  %r5230 = icmp sgt i64 %r5228, %r5229
  %r5231 = zext i1 %r5230 to i64
  store i64 %r5231, ptr %t5232
  %r5233 = load i64, ptr %t5232
  %r5234 = icmp ne i64 %r5233, 0
  store i64 zeroinitializer, ptr %t5235
  br i1 %r5234, label %L5236, label %L5238
L5236:
  %r5239 = call i64 @rt_sv_fail()
  store i64 %r5239, ptr %t5240
  store i64 0, ptr %t5235
  br label %L5238
L5238:
  %r5241 = load i64, ptr %t5174
  store i64 %r5241, ptr %t5242
  %r5243 = load i64, ptr %t5242
  store i64 2, ptr %t5244
  %r5245 = load i64, ptr %t5244
  %r5246 = call i64 @rt_at(i64 %r5243,i64 %r5245)
  store i64 %r5246, ptr %t5247
  %r5248 = load i64, ptr %t5247
  %r5249 = load i64, ptr %t5174
  store i64 %r5249, ptr %t5250
  %r5251 = load i64, ptr %t5250
  store i64 2, ptr %t5252
  %r5253 = load i64, ptr %t5252
  %r5254 = call i64 @rt_at(i64 %r5251,i64 %r5253)
  store i64 %r5254, ptr %t5255
  %r5256 = load i64, ptr %t5255
  %r5257 = call i64 @rt_peek(i64 %r5256)
  store i64 %r5257, ptr %t5258
  %r5259 = load i64, ptr %t5258
  %r5260 = load i64, ptr %t5218
  store i64 %r5260, ptr %t5261
  store i64 8, ptr %t5262
  %r5263 = load i64, ptr %t5261
  %r5264 = load i64, ptr %t5262
  %r5265 = call i64 @rt_wmul(i64 %r5263, i64 %r5264, i64 7)
  store i64 %r5265, ptr %t5266
  %r5267 = load i64, ptr %t5266
  %r5268 = call i64 @rt_resize(i64 %r5259,i64 %r5267)
  store i64 %r5268, ptr %t5269
  %r5270 = load i64, ptr %t5269
  %r5271 = call i64 @rt_poke(i64 %r5248,i64 %r5270)
  store i64 %r5271, ptr %t5272
  %r5273 = load i64, ptr %t5174
  store i64 %r5273, ptr %t5274
  %r5275 = load i64, ptr %t5274
  store i64 1, ptr %t5276
  %r5277 = load i64, ptr %t5276
  %r5278 = call i64 @rt_at(i64 %r5275,i64 %r5277)
  store i64 %r5278, ptr %t5279
  %r5280 = load i64, ptr %t5279
  %r5281 = load i64, ptr %t5218
  store i64 %r5281, ptr %t5282
  %r5283 = load i64, ptr %t5282
  %r5284 = call i64 @rt_poke(i64 %r5280,i64 %r5283)
  store i64 %r5284, ptr %t5285
  store i64 0, ptr %t5195
  br label %L5198
L5198:
  %r5286 = load i64, ptr %t5195
  ret i64 %r5286
}
define i64 @rt_vec_push(i64 %a124,i64 %a125) {
entry:
  %t5287 = alloca i64
  %t5288 = alloca i64
  %t5290 = alloca i64
  %t5293 = alloca i64
  %t5295 = alloca i64
  %t5297 = alloca i64
  %t5300 = alloca i64
  %t5302 = alloca i64
  %t5304 = alloca i64
  %t5307 = alloca i64
  %t5308 = alloca i64
  %t5312 = alloca i64
  %t5315 = alloca i64
  %t5317 = alloca i64
  %t5319 = alloca i64
  %t5322 = alloca i64
  %t5325 = alloca i64
  %t5328 = alloca i64
  %t5331 = alloca i64
  %t5334 = alloca i64
  %t5337 = alloca i64
  %t5339 = alloca i64
  %t5342 = alloca i64
  %t5343 = alloca i64
  %t5347 = alloca i64
  %t5350 = alloca i64
  %t5351 = alloca i64
  store i64 %a124, ptr %t5287
  store i64 %a125, ptr %t5288
  %r5289 = load i64, ptr %t5287
  store i64 %r5289, ptr %t5290
  %r5291 = load i64, ptr %t5290
  %r5292 = call i64 @rt_vec_obj(i64 %r5291)
  store i64 %r5292, ptr %t5293
  %r5294 = load i64, ptr %t5293
  store i64 %r5294, ptr %t5295
  %r5296 = load i64, ptr %t5295
  store i64 %r5296, ptr %t5297
  %r5298 = load i64, ptr %t5297
  %r5299 = call i64 @rt_peek(i64 %r5298)
  store i64 %r5299, ptr %t5300
  %r5301 = load i64, ptr %t5300
  store i64 %r5301, ptr %t5302
  %r5303 = load i64, ptr %t5295
  store i64 %r5303, ptr %t5304
  %r5305 = load i64, ptr %t5304
  %r5306 = load i64, ptr %t5302
  store i64 %r5306, ptr %t5307
  store i64 1, ptr %t5308
  %r5309 = load i64, ptr %t5307
  %r5310 = load i64, ptr %t5308
  %r5311 = call i64 @rt_wadd(i64 %r5309, i64 %r5310, i64 7)
  store i64 %r5311, ptr %t5312
  %r5313 = load i64, ptr %t5312
  %r5314 = call i64 @rt_vec_room(i64 %r5305,i64 %r5313)
  store i64 %r5314, ptr %t5315
  %r5316 = load i64, ptr %t5295
  store i64 %r5316, ptr %t5317
  %r5318 = load i64, ptr %t5317
  store i64 2, ptr %t5319
  %r5320 = load i64, ptr %t5319
  %r5321 = call i64 @rt_at(i64 %r5318,i64 %r5320)
  store i64 %r5321, ptr %t5322
  %r5323 = load i64, ptr %t5322
  %r5324 = call i64 @rt_peek(i64 %r5323)
  store i64 %r5324, ptr %t5325
  %r5326 = load i64, ptr %t5325
  %r5327 = load i64, ptr %t5302
  store i64 %r5327, ptr %t5328
  %r5329 = load i64, ptr %t5328
  %r5330 = call i64 @rt_at(i64 %r5326,i64 %r5329)
  store i64 %r5330, ptr %t5331
  %r5332 = load i64, ptr %t5331
  %r5333 = load i64, ptr %t5288
  store i64 %r5333, ptr %t5334
  %r5335 = load i64, ptr %t5334
  %r5336 = call i64 @rt_poke(i64 %r5332,i64 %r5335)
  store i64 %r5336, ptr %t5337
  %r5338 = load i64, ptr %t5295
  store i64 %r5338, ptr %t5339
  %r5340 = load i64, ptr %t5339
  %r5341 = load i64, ptr %t5302
  store i64 %r5341, ptr %t5342
  store i64 1, ptr %t5343
  %r5344 = load i64, ptr %t5342
  %r5345 = load i64, ptr %t5343
  %r5346 = call i64 @rt_wadd(i64 %r5344, i64 %r5345, i64 7)
  store i64 %r5346, ptr %t5347
  %r5348 = load i64, ptr %t5347
  %r5349 = call i64 @rt_poke(i64 %r5340,i64 %r5348)
  store i64 %r5349, ptr %t5350
  store i64 0, ptr %t5351
  %r5352 = load i64, ptr %t5351
  ret i64 %r5352
}
define i64 @rt_oob(i64 %a126) {
entry:
  %t5353 = alloca i64
  %t5355 = alloca i64
  %t5357 = alloca i64
  %t5359 = alloca i64
  %t5362 = alloca i64
  %t5364 = alloca i64
  store i64 %a126, ptr %t5353
  %r5354 = call i64 @rt_m_prefix()
  store i64 %r5354, ptr %t5355
  %r5356 = call i64 @rt_m_oob()
  store i64 %r5356, ptr %t5357
  %r5358 = load i64, ptr %t5353
  store i64 %r5358, ptr %t5359
  %r5360 = load i64, ptr %t5359
  %r5361 = call i64 @rt_err_int(i64 %r5360)
  store i64 %r5361, ptr %t5362
  %r5363 = call i64 @rt_die()
  store i64 %r5363, ptr %t5364
  %r5365 = load i64, ptr %t5364
  ret i64 %r5365
}
define i64 @rt_vec_get(i64 %a127,i64 %a128) {
entry:
  %t5366 = alloca i64
  %t5367 = alloca i64
  %t5369 = alloca i64
  %t5372 = alloca i64
  %t5374 = alloca i64
  %t5376 = alloca i64
  %t5379 = alloca i64
  %t5384 = alloca i64
  %t5387 = alloca i64
  store i64 %a127, ptr %t5366
  store i64 %a128, ptr %t5367
  %r5368 = load i64, ptr %t5366
  store i64 %r5368, ptr %t5369
  %r5370 = load i64, ptr %t5369
  %r5371 = call i64 @rt_vec_obj(i64 %r5370)
  store i64 %r5371, ptr %t5372
  %r5373 = load i64, ptr %t5372
  store i64 %r5373, ptr %t5374
  %r5375 = load i64, ptr %t5374
  store i64 %r5375, ptr %t5376
  %r5377 = load i64, ptr %t5376
  %r5378 = load i64, ptr %t5367
  store i64 %r5378, ptr %t5379
  %r5380 = load i64, ptr %t5379
  %r5381 = load i64, ptr %t5376
  %r5382 = load i64, ptr %t5379
  %r5383 = call i64 @tr_vec_place(i64 %r5381, i64 %r5382)
  store i64 %r5383, ptr %t5384
  %r5385 = load i64, ptr %t5384
  %r5386 = call i64 @rt_peek(i64 %r5385)
  store i64 %r5386, ptr %t5387
  %r5388 = load i64, ptr %t5387
  ret i64 %r5388
}
define i64 @rt_vec_set(i64 %a129,i64 %a130,i64 %a131) {
entry:
  %t5389 = alloca i64
  %t5390 = alloca i64
  %t5391 = alloca i64
  %t5393 = alloca i64
  %t5396 = alloca i64
  %t5398 = alloca i64
  %t5400 = alloca i64
  %t5403 = alloca i64
  %t5408 = alloca i64
  %t5411 = alloca i64
  %t5414 = alloca i64
  %t5415 = alloca i64
  store i64 %a129, ptr %t5389
  store i64 %a130, ptr %t5390
  store i64 %a131, ptr %t5391
  %r5392 = load i64, ptr %t5389
  store i64 %r5392, ptr %t5393
  %r5394 = load i64, ptr %t5393
  %r5395 = call i64 @rt_vec_obj(i64 %r5394)
  store i64 %r5395, ptr %t5396
  %r5397 = load i64, ptr %t5396
  store i64 %r5397, ptr %t5398
  %r5399 = load i64, ptr %t5398
  store i64 %r5399, ptr %t5400
  %r5401 = load i64, ptr %t5400
  %r5402 = load i64, ptr %t5390
  store i64 %r5402, ptr %t5403
  %r5404 = load i64, ptr %t5403
  %r5405 = load i64, ptr %t5400
  %r5406 = load i64, ptr %t5403
  %r5407 = call i64 @tr_vec_place(i64 %r5405, i64 %r5406)
  store i64 %r5407, ptr %t5408
  %r5409 = load i64, ptr %t5408
  %r5410 = load i64, ptr %t5391
  store i64 %r5410, ptr %t5411
  %r5412 = load i64, ptr %t5411
  %r5413 = call i64 @rt_poke(i64 %r5409,i64 %r5412)
  store i64 %r5413, ptr %t5414
  store i64 0, ptr %t5415
  %r5416 = load i64, ptr %t5415
  ret i64 %r5416
}
define i64 @rt_vec_pushk(i64 %a132,i64 %a133,i64 %a134) {
entry:
  %t5417 = alloca i64
  %t5418 = alloca i64
  %t5419 = alloca i64
  %t5421 = alloca i64
  %t5424 = alloca i64
  %t5426 = alloca i64
  %t5429 = alloca i64
  %t5432 = alloca i64
  %t5435 = alloca i64
  %t5437 = alloca i64
  %t5440 = alloca i64
  %t5443 = alloca i64
  store i64 %a132, ptr %t5417
  store i64 %a133, ptr %t5418
  store i64 %a134, ptr %t5419
  %r5420 = load i64, ptr %t5417
  store i64 %r5420, ptr %t5421
  %r5422 = load i64, ptr %t5421
  %r5423 = call i64 @rt_vec_obj(i64 %r5422)
  store i64 %r5423, ptr %t5424
  %r5425 = load i64, ptr %t5424
  store i64 3, ptr %t5426
  %r5427 = load i64, ptr %t5426
  %r5428 = call i64 @rt_at(i64 %r5425,i64 %r5427)
  store i64 %r5428, ptr %t5429
  %r5430 = load i64, ptr %t5429
  %r5431 = load i64, ptr %t5419
  store i64 %r5431, ptr %t5432
  %r5433 = load i64, ptr %t5432
  %r5434 = call i64 @rt_poke(i64 %r5430,i64 %r5433)
  store i64 %r5434, ptr %t5435
  %r5436 = load i64, ptr %t5417
  store i64 %r5436, ptr %t5437
  %r5438 = load i64, ptr %t5437
  %r5439 = load i64, ptr %t5418
  store i64 %r5439, ptr %t5440
  %r5441 = load i64, ptr %t5440
  %r5442 = call i64 @rt_vec_push(i64 %r5438,i64 %r5441)
  store i64 %r5442, ptr %t5443
  %r5444 = load i64, ptr %t5443
  ret i64 %r5444
}
define i64 @rt_vec_set_own(i64 %a135,i64 %a136,i64 %a137,i64 %a138) {
entry:
  %t5445 = alloca i64
  %t5446 = alloca i64
  %t5447 = alloca i64
  %t5448 = alloca i64
  %t5450 = alloca i64
  %t5453 = alloca i64
  %t5455 = alloca i64
  %t5457 = alloca i64
  %t5460 = alloca i64
  %t5465 = alloca i64
  %t5467 = alloca i64
  %t5469 = alloca i64
  %t5471 = alloca i64
  %t5474 = alloca i64
  %t5477 = alloca i64
  %t5480 = alloca i64
  %t5482 = alloca i64
  %t5485 = alloca i64
  %t5493 = alloca i64
  %t5496 = alloca i64
  %t5499 = alloca i64
  %t5501 = alloca i64
  %t5504 = alloca i64
  %t5507 = alloca i64
  %t5510 = alloca i64
  %t5488 = alloca i64
  %t5511 = alloca i64
  store i64 %a135, ptr %t5445
  store i64 %a136, ptr %t5446
  store i64 %a137, ptr %t5447
  store i64 %a138, ptr %t5448
  %r5449 = load i64, ptr %t5445
  store i64 %r5449, ptr %t5450
  %r5451 = load i64, ptr %t5450
  %r5452 = call i64 @rt_vec_obj(i64 %r5451)
  store i64 %r5452, ptr %t5453
  %r5454 = load i64, ptr %t5453
  store i64 %r5454, ptr %t5455
  %r5456 = load i64, ptr %t5455
  store i64 %r5456, ptr %t5457
  %r5458 = load i64, ptr %t5457
  %r5459 = load i64, ptr %t5446
  store i64 %r5459, ptr %t5460
  %r5461 = load i64, ptr %t5460
  %r5462 = load i64, ptr %t5457
  %r5463 = load i64, ptr %t5460
  %r5464 = call i64 @tr_vec_place(i64 %r5462, i64 %r5463)
  store i64 %r5464, ptr %t5465
  %r5466 = load i64, ptr %t5465
  store i64 %r5466, ptr %t5467
  %r5468 = load i64, ptr %t5455
  store i64 %r5468, ptr %t5469
  %r5470 = load i64, ptr %t5469
  store i64 3, ptr %t5471
  %r5472 = load i64, ptr %t5471
  %r5473 = call i64 @rt_at(i64 %r5470,i64 %r5472)
  store i64 %r5473, ptr %t5474
  %r5475 = load i64, ptr %t5474
  %r5476 = load i64, ptr %t5448
  store i64 %r5476, ptr %t5477
  %r5478 = load i64, ptr %t5477
  %r5479 = call i64 @rt_poke(i64 %r5475,i64 %r5478)
  store i64 %r5479, ptr %t5480
  %r5481 = load i64, ptr %t5448
  store i64 %r5481, ptr %t5482
  %r5483 = load i64, ptr %t5482
  %r5484 = call i64 @rt_plain(i64 %r5483)
  store i64 %r5484, ptr %t5485
  %r5486 = load i64, ptr %t5485
  %r5487 = icmp ne i64 %r5486, 0
  store i64 zeroinitializer, ptr %t5488
  br i1 %r5487, label %L5489, label %L5490
L5489:
  %r5492 = load i64, ptr %t5467
  store i64 %r5492, ptr %t5493
  %r5494 = load i64, ptr %t5493
  %r5495 = load i64, ptr %t5447
  store i64 %r5495, ptr %t5496
  %r5497 = load i64, ptr %t5496
  %r5498 = call i64 @rt_poke(i64 %r5494,i64 %r5497)
  store i64 %r5498, ptr %t5499
  store i64 0, ptr %t5488
  br label %L5491
L5490:
  %r5500 = load i64, ptr %t5467
  store i64 %r5500, ptr %t5501
  %r5502 = load i64, ptr %t5501
  %r5503 = load i64, ptr %t5447
  store i64 %r5503, ptr %t5504
  %r5505 = load i64, ptr %t5504
  %r5506 = load i64, ptr %t5448
  store i64 %r5506, ptr %t5507
  %r5508 = load i64, ptr %t5507
  %r5509 = call i64 @rt_vec_replace(i64 %r5502,i64 %r5505,i64 %r5508)
  store i64 %r5509, ptr %t5510
  store i64 0, ptr %t5488
  br label %L5491
L5491:
  store i64 0, ptr %t5511
  %r5512 = load i64, ptr %t5511
  ret i64 %r5512
}
define i64 @rt_vec_replace(i64 %a139,i64 %a140,i64 %a141) {
entry:
  %t5513 = alloca i64
  %t5514 = alloca i64
  %t5515 = alloca i64
  %t5517 = alloca i64
  %t5520 = alloca i64
  %t5522 = alloca i64
  %t5524 = alloca i64
  %t5527 = alloca i64
  %t5530 = alloca i64
  %t5532 = alloca i64
  %t5535 = alloca i64
  %t5538 = alloca i64
  store i64 %a139, ptr %t5513
  store i64 %a140, ptr %t5514
  store i64 %a141, ptr %t5515
  %r5516 = load i64, ptr %t5513
  store i64 %r5516, ptr %t5517
  %r5518 = load i64, ptr %t5517
  %r5519 = call i64 @rt_peek(i64 %r5518)
  store i64 %r5519, ptr %t5520
  %r5521 = load i64, ptr %t5520
  store i64 %r5521, ptr %t5522
  %r5523 = load i64, ptr %t5513
  store i64 %r5523, ptr %t5524
  %r5525 = load i64, ptr %t5524
  %r5526 = load i64, ptr %t5514
  store i64 %r5526, ptr %t5527
  %r5528 = load i64, ptr %t5527
  %r5529 = call i64 @rt_poke(i64 %r5525,i64 %r5528)
  store i64 %r5529, ptr %t5530
  %r5531 = load i64, ptr %t5515
  store i64 %r5531, ptr %t5532
  %r5533 = load i64, ptr %t5532
  %r5534 = load i64, ptr %t5522
  store i64 %r5534, ptr %t5535
  %r5536 = load i64, ptr %t5535
  %r5537 = call i64 @rt_vec_drop_elem(i64 %r5533,i64 %r5536)
  store i64 %r5537, ptr %t5538
  ret i64 0
}
define i64 @rt_vec_repeat(i64 %a142,i64 %a143,i64 %a144,i64 %a145) {
entry:
  %t5539 = alloca i64
  %t5540 = alloca i64
  %t5541 = alloca i64
  %t5542 = alloca i64
  %t5544 = alloca i64
  %t5545 = alloca i64
  %t5550 = alloca i64
  %t5558 = alloca i64
  %t5561 = alloca i64
  %t5564 = alloca i64
  %t5565 = alloca i64
  %t5553 = alloca i64
  %t5569 = alloca i64
  %t5572 = alloca i64
  %t5580 = alloca i64
  %t5583 = alloca i64
  %t5585 = alloca i64
  %t5587 = alloca i64
  %t5590 = alloca i64
  %t5592 = alloca i64
  %t5594 = alloca i64
  %t5596 = alloca i64
  %t5597 = alloca i64
  %t5601 = alloca i64
  %t5603 = alloca i64
  %t5607 = alloca i64
  %t5612 = alloca i64
  %t5620 = alloca i64
  %t5615 = alloca i64
  %t5622 = alloca i64
  %t5624 = alloca i64
  %t5628 = alloca i64
  %t5630 = alloca i64
  %t5632 = alloca i64
  %t5635 = alloca i64
  %t5638 = alloca i64
  %t5640 = alloca i64
  %t5642 = alloca i64
  %t5645 = alloca i64
  %t5648 = alloca i64
  %t5651 = alloca i64
  %t5653 = alloca i64
  %t5655 = alloca i64
  %t5658 = alloca i64
  %t5661 = alloca i64
  %t5664 = alloca i64
  %t5667 = alloca i64
  %t5669 = alloca i64
  %t5671 = alloca i64
  %t5674 = alloca i64
  %t5677 = alloca i64
  %t5678 = alloca i64
  %t5680 = alloca i64
  %t5685 = alloca i64
  %t5687 = alloca i64
  %t5692 = alloca i64
  %t5696 = alloca i64
  %t5698 = alloca i64
  %t5700 = alloca i64
  %t5702 = alloca i64
  %t5704 = alloca i64
  %t5708 = alloca i64
  %t5713 = alloca i64
  %t5721 = alloca i64
  %t5723 = alloca i64
  %t5727 = alloca i64
  %t5716 = alloca i64
  %t5730 = alloca i64
  %t5733 = alloca i64
  %t5736 = alloca i64
  %t5739 = alloca i64
  %t5742 = alloca i64
  %t5743 = alloca i64
  %t5747 = alloca i64
  %t5753 = alloca i64
  %t5755 = alloca i64
  %t5759 = alloca i64
  %t5762 = alloca i64
  %t5765 = alloca i64
  %t5768 = alloca i64
  %t5769 = alloca i64
  %t5575 = alloca i64
  %t5773 = alloca i64
  %t5776 = alloca i64
  %t5779 = alloca i64
  %t5782 = alloca i64
  %t5783 = alloca i64
  %t5785 = alloca i64
  %t5790 = alloca i64
  %t5792 = alloca i64
  %t5797 = alloca i64
  %t5801 = alloca i64
  %t5804 = alloca i64
  %t5807 = alloca i64
  %t5810 = alloca i64
  %t5813 = alloca i64
  %t5814 = alloca i64
  %t5818 = alloca i64
  %t5820 = alloca i64
  store i64 %a142, ptr %t5539
  store i64 %a143, ptr %t5540
  store i64 %a144, ptr %t5541
  store i64 %a145, ptr %t5542
  %r5543 = load i64, ptr %t5542
  store i64 %r5543, ptr %t5544
  store i64 0, ptr %t5545
  %r5546 = load i64, ptr %t5544
  %r5547 = load i64, ptr %t5545
  %r5548 = icmp sle i64 %r5546, %r5547
  %r5549 = zext i1 %r5548 to i64
  store i64 %r5549, ptr %t5550
  %r5551 = load i64, ptr %t5550
  %r5552 = icmp ne i64 %r5551, 0
  store i64 zeroinitializer, ptr %t5553
  br i1 %r5552, label %L5554, label %L5556
L5554:
  %r5557 = load i64, ptr %t5541
  store i64 %r5557, ptr %t5558
  %r5559 = load i64, ptr %t5558
  %r5560 = load i64, ptr %t5540
  store i64 %r5560, ptr %t5561
  %r5562 = load i64, ptr %t5561
  %r5563 = call i64 @rt_vec_drop_elem(i64 %r5559,i64 %r5562)
  store i64 %r5563, ptr %t5564
  store i64 0, ptr %t5565
  %r5566 = load i64, ptr %t5565
  ret i64 %r5566
L5567:
  store i64 0, ptr %t5553
  br label %L5556
L5556:
  %r5568 = load i64, ptr %t5541
  store i64 %r5568, ptr %t5569
  %r5570 = load i64, ptr %t5569
  %r5571 = call i64 @rt_plain(i64 %r5570)
  store i64 %r5571, ptr %t5572
  %r5573 = load i64, ptr %t5572
  %r5574 = icmp ne i64 %r5573, 0
  store i64 zeroinitializer, ptr %t5575
  br i1 %r5574, label %L5576, label %L5578
L5576:
  %r5579 = load i64, ptr %t5539
  store i64 %r5579, ptr %t5580
  %r5581 = load i64, ptr %t5580
  %r5582 = call i64 @rt_vec_obj(i64 %r5581)
  store i64 %r5582, ptr %t5583
  %r5584 = load i64, ptr %t5583
  store i64 %r5584, ptr %t5585
  %r5586 = load i64, ptr %t5585
  store i64 %r5586, ptr %t5587
  %r5588 = load i64, ptr %t5587
  %r5589 = call i64 @rt_peek(i64 %r5588)
  store i64 %r5589, ptr %t5590
  %r5591 = load i64, ptr %t5590
  store i64 %r5591, ptr %t5592
  %r5593 = load i64, ptr %t5542
  store i64 %r5593, ptr %t5594
  %r5595 = call i64 @rt_max_word()
  store i64 %r5595, ptr %t5596
  store i64 8, ptr %t5597
  %r5598 = load i64, ptr %t5596
  %r5599 = load i64, ptr %t5597
  %r5600 = call i64 @rt_wquotient(i64 %r5598, i64 %r5599, i64 7)
  store i64 %r5600, ptr %t5601
  %r5602 = load i64, ptr %t5592
  store i64 %r5602, ptr %t5603
  %r5604 = load i64, ptr %t5601
  %r5605 = load i64, ptr %t5603
  %r5606 = call i64 @rt_wsub(i64 %r5604, i64 %r5605, i64 7)
  store i64 %r5606, ptr %t5607
  %r5608 = load i64, ptr %t5594
  %r5609 = load i64, ptr %t5607
  %r5610 = icmp sgt i64 %r5608, %r5609
  %r5611 = zext i1 %r5610 to i64
  store i64 %r5611, ptr %t5612
  %r5613 = load i64, ptr %t5612
  %r5614 = icmp ne i64 %r5613, 0
  store i64 zeroinitializer, ptr %t5615
  br i1 %r5614, label %L5616, label %L5618
L5616:
  %r5619 = call i64 @rt_sv_fail()
  store i64 %r5619, ptr %t5620
  store i64 0, ptr %t5615
  br label %L5618
L5618:
  %r5621 = load i64, ptr %t5592
  store i64 %r5621, ptr %t5622
  %r5623 = load i64, ptr %t5542
  store i64 %r5623, ptr %t5624
  %r5625 = load i64, ptr %t5622
  %r5626 = load i64, ptr %t5624
  %r5627 = call i64 @rt_wadd(i64 %r5625, i64 %r5626, i64 7)
  store i64 %r5627, ptr %t5628
  %r5629 = load i64, ptr %t5628
  store i64 %r5629, ptr %t5630
  %r5631 = load i64, ptr %t5585
  store i64 %r5631, ptr %t5632
  %r5633 = load i64, ptr %t5632
  %r5634 = load i64, ptr %t5630
  store i64 %r5634, ptr %t5635
  %r5636 = load i64, ptr %t5635
  %r5637 = call i64 @rt_vec_room(i64 %r5633,i64 %r5636)
  store i64 %r5637, ptr %t5638
  %r5639 = load i64, ptr %t5585
  store i64 %r5639, ptr %t5640
  %r5641 = load i64, ptr %t5640
  store i64 3, ptr %t5642
  %r5643 = load i64, ptr %t5642
  %r5644 = call i64 @rt_at(i64 %r5641,i64 %r5643)
  store i64 %r5644, ptr %t5645
  %r5646 = load i64, ptr %t5645
  %r5647 = load i64, ptr %t5541
  store i64 %r5647, ptr %t5648
  %r5649 = load i64, ptr %t5648
  %r5650 = call i64 @rt_poke(i64 %r5646,i64 %r5649)
  store i64 %r5650, ptr %t5651
  %r5652 = load i64, ptr %t5585
  store i64 %r5652, ptr %t5653
  %r5654 = load i64, ptr %t5653
  store i64 2, ptr %t5655
  %r5656 = load i64, ptr %t5655
  %r5657 = call i64 @rt_at(i64 %r5654,i64 %r5656)
  store i64 %r5657, ptr %t5658
  %r5659 = load i64, ptr %t5658
  %r5660 = call i64 @rt_peek(i64 %r5659)
  store i64 %r5660, ptr %t5661
  %r5662 = load i64, ptr %t5661
  %r5663 = load i64, ptr %t5592
  store i64 %r5663, ptr %t5664
  %r5665 = load i64, ptr %t5664
  %r5666 = call i64 @rt_at(i64 %r5662,i64 %r5665)
  store i64 %r5666, ptr %t5667
  %r5668 = load i64, ptr %t5667
  store i64 %r5668, ptr %t5669
  %r5670 = load i64, ptr %t5669
  store i64 %r5670, ptr %t5671
  %r5672 = load i64, ptr %t5671
  %r5673 = load i64, ptr %t5540
  store i64 %r5673, ptr %t5674
  %r5675 = load i64, ptr %t5674
  %r5676 = call i64 @rt_poke(i64 %r5672,i64 %r5675)
  store i64 %r5676, ptr %t5677
  store i64 1, ptr %t5678
  %r5679 = load i64, ptr %t5678
  store i64 %r5679, ptr %t5680
  br label %L5681
L5681:
  %r5684 = load i64, ptr %t5680
  store i64 %r5684, ptr %t5685
  %r5686 = load i64, ptr %t5542
  store i64 %r5686, ptr %t5687
  %r5688 = load i64, ptr %t5685
  %r5689 = load i64, ptr %t5687
  %r5690 = icmp slt i64 %r5688, %r5689
  %r5691 = zext i1 %r5690 to i64
  store i64 %r5691, ptr %t5692
  %r5693 = load i64, ptr %t5692
  %r5694 = icmp ne i64 %r5693, 0
  br i1 %r5694, label %L5682, label %L5683
L5682:
  %r5695 = load i64, ptr %t5680
  store i64 %r5695, ptr %t5696
  %r5697 = load i64, ptr %t5696
  store i64 %r5697, ptr %t5698
  %r5699 = load i64, ptr %t5698
  store i64 %r5699, ptr %t5700
  %r5701 = load i64, ptr %t5542
  store i64 %r5701, ptr %t5702
  %r5703 = load i64, ptr %t5680
  store i64 %r5703, ptr %t5704
  %r5705 = load i64, ptr %t5702
  %r5706 = load i64, ptr %t5704
  %r5707 = call i64 @rt_wsub(i64 %r5705, i64 %r5706, i64 7)
  store i64 %r5707, ptr %t5708
  %r5709 = load i64, ptr %t5700
  %r5710 = load i64, ptr %t5708
  %r5711 = icmp sgt i64 %r5709, %r5710
  %r5712 = zext i1 %r5711 to i64
  store i64 %r5712, ptr %t5713
  %r5714 = load i64, ptr %t5713
  %r5715 = icmp ne i64 %r5714, 0
  store i64 zeroinitializer, ptr %t5716
  br i1 %r5715, label %L5717, label %L5719
L5717:
  %r5720 = load i64, ptr %t5542
  store i64 %r5720, ptr %t5721
  %r5722 = load i64, ptr %t5680
  store i64 %r5722, ptr %t5723
  %r5724 = load i64, ptr %t5721
  %r5725 = load i64, ptr %t5723
  %r5726 = call i64 @rt_wsub(i64 %r5724, i64 %r5725, i64 7)
  store i64 %r5726, ptr %t5727
  %r5728 = load i64, ptr %t5727
  store i64 %r5728, ptr %t5698
  store i64 0, ptr %t5716
  br label %L5719
L5719:
  %r5729 = load i64, ptr %t5669
  store i64 %r5729, ptr %t5730
  %r5731 = load i64, ptr %t5730
  %r5732 = load i64, ptr %t5680
  store i64 %r5732, ptr %t5733
  %r5734 = load i64, ptr %t5733
  %r5735 = call i64 @rt_at(i64 %r5731,i64 %r5734)
  store i64 %r5735, ptr %t5736
  %r5737 = load i64, ptr %t5736
  %r5738 = load i64, ptr %t5669
  store i64 %r5738, ptr %t5739
  %r5740 = load i64, ptr %t5739
  %r5741 = load i64, ptr %t5698
  store i64 %r5741, ptr %t5742
  store i64 8, ptr %t5743
  %r5744 = load i64, ptr %t5742
  %r5745 = load i64, ptr %t5743
  %r5746 = call i64 @rt_wmul(i64 %r5744, i64 %r5745, i64 7)
  store i64 %r5746, ptr %t5747
  %r5748 = load i64, ptr %t5747
  %r5749 = load i64, ptr %t5736
  %r5750 = load i64, ptr %t5739
  %r5751 = load i64, ptr %t5747
  %r5752 = call i64 @memcpy(i64 %r5749, i64 %r5750, i64 %r5751)
  store i64 %r5752, ptr %t5753
  %r5754 = load i64, ptr %t5698
  store i64 %r5754, ptr %t5755
  %r5756 = load i64, ptr %t5680
  %r5757 = load i64, ptr %t5755
  %r5758 = call i64 @rt_wadd(i64 %r5756, i64 %r5757, i64 7)
  store i64 %r5758, ptr %t5759
  %r5760 = load i64, ptr %t5759
  store i64 %r5760, ptr %t5680
  br label %L5681
L5683:
  %r5761 = load i64, ptr %t5585
  store i64 %r5761, ptr %t5762
  %r5763 = load i64, ptr %t5762
  %r5764 = load i64, ptr %t5630
  store i64 %r5764, ptr %t5765
  %r5766 = load i64, ptr %t5765
  %r5767 = call i64 @rt_poke(i64 %r5763,i64 %r5766)
  store i64 %r5767, ptr %t5768
  store i64 0, ptr %t5769
  %r5770 = load i64, ptr %t5769
  ret i64 %r5770
L5771:
  store i64 0, ptr %t5575
  br label %L5578
L5578:
  %r5772 = load i64, ptr %t5539
  store i64 %r5772, ptr %t5773
  %r5774 = load i64, ptr %t5773
  %r5775 = load i64, ptr %t5540
  store i64 %r5775, ptr %t5776
  %r5777 = load i64, ptr %t5776
  %r5778 = load i64, ptr %t5541
  store i64 %r5778, ptr %t5779
  %r5780 = load i64, ptr %t5779
  %r5781 = call i64 @rt_vec_pushk(i64 %r5774,i64 %r5777,i64 %r5780)
  store i64 %r5781, ptr %t5782
  store i64 1, ptr %t5783
  %r5784 = load i64, ptr %t5783
  store i64 %r5784, ptr %t5785
  br label %L5786
L5786:
  %r5789 = load i64, ptr %t5785
  store i64 %r5789, ptr %t5790
  %r5791 = load i64, ptr %t5542
  store i64 %r5791, ptr %t5792
  %r5793 = load i64, ptr %t5790
  %r5794 = load i64, ptr %t5792
  %r5795 = icmp slt i64 %r5793, %r5794
  %r5796 = zext i1 %r5795 to i64
  store i64 %r5796, ptr %t5797
  %r5798 = load i64, ptr %t5797
  %r5799 = icmp ne i64 %r5798, 0
  br i1 %r5799, label %L5787, label %L5788
L5787:
  %r5800 = load i64, ptr %t5539
  store i64 %r5800, ptr %t5801
  %r5802 = load i64, ptr %t5801
  %r5803 = load i64, ptr %t5541
  store i64 %r5803, ptr %t5804
  %r5805 = load i64, ptr %t5804
  %r5806 = load i64, ptr %t5540
  store i64 %r5806, ptr %t5807
  %r5808 = load i64, ptr %t5807
  %r5809 = call i64 @rt_vec_copy_elem(i64 %r5805,i64 %r5808)
  store i64 %r5809, ptr %t5810
  %r5811 = load i64, ptr %t5810
  %r5812 = call i64 @rt_vec_push(i64 %r5802,i64 %r5811)
  store i64 %r5812, ptr %t5813
  store i64 1, ptr %t5814
  %r5815 = load i64, ptr %t5785
  %r5816 = load i64, ptr %t5814
  %r5817 = call i64 @rt_wadd(i64 %r5815, i64 %r5816, i64 7)
  store i64 %r5817, ptr %t5818
  %r5819 = load i64, ptr %t5818
  store i64 %r5819, ptr %t5785
  br label %L5786
L5788:
  store i64 0, ptr %t5820
  %r5821 = load i64, ptr %t5820
  ret i64 %r5821
}
define i64 @rt_vec_equal(i64 %a146,i64 %a147) {
entry:
  %t5822 = alloca i64
  %t5823 = alloca i64
  %t5825 = alloca i64
  %t5828 = alloca i64
  %t5830 = alloca i64
  %t5832 = alloca i64
  %t5835 = alloca i64
  %t5837 = alloca i64
  %t5839 = alloca i64
  %t5842 = alloca i64
  %t5844 = alloca i64
  %t5846 = alloca i64
  %t5848 = alloca i64
  %t5851 = alloca i64
  %t5856 = alloca i64
  %t5863 = alloca i64
  %t5859 = alloca i64
  %t5867 = alloca i64
  %t5868 = alloca i64
  %t5873 = alloca i64
  %t5880 = alloca i64
  %t5876 = alloca i64
  %t5884 = alloca i64
  %t5886 = alloca i64
  %t5889 = alloca i64
  %t5892 = alloca i64
  %t5894 = alloca i64
  %t5896 = alloca i64
  %t5898 = alloca i64
  %t5901 = alloca i64
  %t5904 = alloca i64
  %t5906 = alloca i64
  %t5908 = alloca i64
  %t5910 = alloca i64
  %t5913 = alloca i64
  %t5916 = alloca i64
  %t5918 = alloca i64
  %t5920 = alloca i64
  %t5923 = alloca i64
  %t5931 = alloca i64
  %t5934 = alloca i64
  %t5937 = alloca i64
  %t5938 = alloca i64
  %t5942 = alloca i64
  %t5949 = alloca i64
  %t5950 = alloca i64
  %t5955 = alloca i64
  %t5962 = alloca i64
  %t5958 = alloca i64
  %t5965 = alloca i64
  %t5926 = alloca i64
  %t5968 = alloca i64
  %t5970 = alloca i64
  %t5975 = alloca i64
  %t5977 = alloca i64
  %t5982 = alloca i64
  %t5986 = alloca i64
  %t5989 = alloca i64
  %t5992 = alloca i64
  %t5995 = alloca i64
  %t5997 = alloca i64
  %t5999 = alloca i64
  %t6002 = alloca i64
  %t6005 = alloca i64
  %t6008 = alloca i64
  %t6010 = alloca i64
  %t6012 = alloca i64
  %t6013 = alloca i64
  %t6018 = alloca i64
  %t6026 = alloca i64
  %t6029 = alloca i64
  %t6032 = alloca i64
  %t6033 = alloca i64
  %t6038 = alloca i64
  %t6045 = alloca i64
  %t6041 = alloca i64
  %t6050 = alloca i64
  %t6052 = alloca i64
  %t6057 = alloca i64
  %t6064 = alloca i64
  %t6060 = alloca i64
  %t6021 = alloca i64
  %t6068 = alloca i64
  %t6072 = alloca i64
  %t6074 = alloca i64
  store i64 %a146, ptr %t5822
  store i64 %a147, ptr %t5823
  %r5824 = load i64, ptr %t5822
  store i64 %r5824, ptr %t5825
  %r5826 = load i64, ptr %t5825
  %r5827 = call i64 @rt_vec_obj(i64 %r5826)
  store i64 %r5827, ptr %t5828
  %r5829 = load i64, ptr %t5828
  store i64 %r5829, ptr %t5830
  %r5831 = load i64, ptr %t5823
  store i64 %r5831, ptr %t5832
  %r5833 = load i64, ptr %t5832
  %r5834 = call i64 @rt_vec_obj(i64 %r5833)
  store i64 %r5834, ptr %t5835
  %r5836 = load i64, ptr %t5835
  store i64 %r5836, ptr %t5837
  %r5838 = load i64, ptr %t5830
  store i64 %r5838, ptr %t5839
  %r5840 = load i64, ptr %t5839
  %r5841 = call i64 @rt_peek(i64 %r5840)
  store i64 %r5841, ptr %t5842
  %r5843 = load i64, ptr %t5842
  store i64 %r5843, ptr %t5844
  %r5845 = load i64, ptr %t5844
  store i64 %r5845, ptr %t5846
  %r5847 = load i64, ptr %t5837
  store i64 %r5847, ptr %t5848
  %r5849 = load i64, ptr %t5848
  %r5850 = call i64 @rt_peek(i64 %r5849)
  store i64 %r5850, ptr %t5851
  %r5852 = load i64, ptr %t5846
  %r5853 = load i64, ptr %t5851
  %r5854 = icmp ne i64 %r5852, %r5853
  %r5855 = zext i1 %r5854 to i64
  store i64 %r5855, ptr %t5856
  %r5857 = load i64, ptr %t5856
  %r5858 = icmp ne i64 %r5857, 0
  store i64 zeroinitializer, ptr %t5859
  br i1 %r5858, label %L5860, label %L5862
L5860:
  store i64 0, ptr %t5863
  %r5864 = load i64, ptr %t5863
  ret i64 %r5864
L5865:
  store i64 0, ptr %t5859
  br label %L5862
L5862:
  %r5866 = load i64, ptr %t5844
  store i64 %r5866, ptr %t5867
  store i64 0, ptr %t5868
  %r5869 = load i64, ptr %t5867
  %r5870 = load i64, ptr %t5868
  %r5871 = icmp eq i64 %r5869, %r5870
  %r5872 = zext i1 %r5871 to i64
  store i64 %r5872, ptr %t5873
  %r5874 = load i64, ptr %t5873
  %r5875 = icmp ne i64 %r5874, 0
  store i64 zeroinitializer, ptr %t5876
  br i1 %r5875, label %L5877, label %L5879
L5877:
  store i64 1, ptr %t5880
  %r5881 = load i64, ptr %t5880
  ret i64 %r5881
L5882:
  store i64 0, ptr %t5876
  br label %L5879
L5879:
  %r5883 = load i64, ptr %t5830
  store i64 %r5883, ptr %t5884
  %r5885 = load i64, ptr %t5884
  store i64 3, ptr %t5886
  %r5887 = load i64, ptr %t5886
  %r5888 = call i64 @rt_at(i64 %r5885,i64 %r5887)
  store i64 %r5888, ptr %t5889
  %r5890 = load i64, ptr %t5889
  %r5891 = call i64 @rt_peek(i64 %r5890)
  store i64 %r5891, ptr %t5892
  %r5893 = load i64, ptr %t5892
  store i64 %r5893, ptr %t5894
  %r5895 = load i64, ptr %t5830
  store i64 %r5895, ptr %t5896
  %r5897 = load i64, ptr %t5896
  store i64 2, ptr %t5898
  %r5899 = load i64, ptr %t5898
  %r5900 = call i64 @rt_at(i64 %r5897,i64 %r5899)
  store i64 %r5900, ptr %t5901
  %r5902 = load i64, ptr %t5901
  %r5903 = call i64 @rt_peek(i64 %r5902)
  store i64 %r5903, ptr %t5904
  %r5905 = load i64, ptr %t5904
  store i64 %r5905, ptr %t5906
  %r5907 = load i64, ptr %t5837
  store i64 %r5907, ptr %t5908
  %r5909 = load i64, ptr %t5908
  store i64 2, ptr %t5910
  %r5911 = load i64, ptr %t5910
  %r5912 = call i64 @rt_at(i64 %r5909,i64 %r5911)
  store i64 %r5912, ptr %t5913
  %r5914 = load i64, ptr %t5913
  %r5915 = call i64 @rt_peek(i64 %r5914)
  store i64 %r5915, ptr %t5916
  %r5917 = load i64, ptr %t5916
  store i64 %r5917, ptr %t5918
  %r5919 = load i64, ptr %t5894
  store i64 %r5919, ptr %t5920
  %r5921 = load i64, ptr %t5920
  %r5922 = call i64 @rt_plain(i64 %r5921)
  store i64 %r5922, ptr %t5923
  %r5924 = load i64, ptr %t5923
  %r5925 = icmp ne i64 %r5924, 0
  store i64 zeroinitializer, ptr %t5926
  br i1 %r5925, label %L5927, label %L5929
L5927:
  %r5930 = load i64, ptr %t5906
  store i64 %r5930, ptr %t5931
  %r5932 = load i64, ptr %t5931
  %r5933 = load i64, ptr %t5918
  store i64 %r5933, ptr %t5934
  %r5935 = load i64, ptr %t5934
  %r5936 = load i64, ptr %t5844
  store i64 %r5936, ptr %t5937
  store i64 8, ptr %t5938
  %r5939 = load i64, ptr %t5937
  %r5940 = load i64, ptr %t5938
  %r5941 = call i64 @rt_wmul(i64 %r5939, i64 %r5940, i64 7)
  store i64 %r5941, ptr %t5942
  %r5943 = load i64, ptr %t5942
  %r5944 = load i64, ptr %t5931
  %r5945 = load i64, ptr %t5934
  %r5946 = load i64, ptr %t5942
  %r5947 = call i32 @memcmp(i64 %r5944, i64 %r5945, i64 %r5946)
  %r5948 = sext i32 %r5947 to i64
  store i64 %r5948, ptr %t5949
  store i64 0, ptr %t5950
  %r5951 = load i64, ptr %t5949
  %r5952 = load i64, ptr %t5950
  %r5953 = icmp eq i64 %r5951, %r5952
  %r5954 = zext i1 %r5953 to i64
  store i64 %r5954, ptr %t5955
  %r5956 = load i64, ptr %t5955
  %r5957 = icmp ne i64 %r5956, 0
  store i64 zeroinitializer, ptr %t5958
  br i1 %r5957, label %L5959, label %L5961
L5959:
  store i64 1, ptr %t5962
  %r5963 = load i64, ptr %t5962
  ret i64 %r5963
L5964:
  store i64 0, ptr %t5958
  br label %L5961
L5961:
  store i64 0, ptr %t5965
  %r5966 = load i64, ptr %t5965
  ret i64 %r5966
L5967:
  store i64 0, ptr %t5926
  br label %L5929
L5929:
  store i64 0, ptr %t5968
  %r5969 = load i64, ptr %t5968
  store i64 %r5969, ptr %t5970
  br label %L5971
L5971:
  %r5974 = load i64, ptr %t5970
  store i64 %r5974, ptr %t5975
  %r5976 = load i64, ptr %t5844
  store i64 %r5976, ptr %t5977
  %r5978 = load i64, ptr %t5975
  %r5979 = load i64, ptr %t5977
  %r5980 = icmp slt i64 %r5978, %r5979
  %r5981 = zext i1 %r5980 to i64
  store i64 %r5981, ptr %t5982
  %r5983 = load i64, ptr %t5982
  %r5984 = icmp ne i64 %r5983, 0
  br i1 %r5984, label %L5972, label %L5973
L5972:
  %r5985 = load i64, ptr %t5906
  store i64 %r5985, ptr %t5986
  %r5987 = load i64, ptr %t5986
  %r5988 = load i64, ptr %t5970
  store i64 %r5988, ptr %t5989
  %r5990 = load i64, ptr %t5989
  %r5991 = call i64 @rt_at(i64 %r5987,i64 %r5990)
  store i64 %r5991, ptr %t5992
  %r5993 = load i64, ptr %t5992
  %r5994 = call i64 @rt_peek(i64 %r5993)
  store i64 %r5994, ptr %t5995
  %r5996 = load i64, ptr %t5995
  store i64 %r5996, ptr %t5997
  %r5998 = load i64, ptr %t5918
  store i64 %r5998, ptr %t5999
  %r6000 = load i64, ptr %t5999
  %r6001 = load i64, ptr %t5970
  store i64 %r6001, ptr %t6002
  %r6003 = load i64, ptr %t6002
  %r6004 = call i64 @rt_at(i64 %r6000,i64 %r6003)
  store i64 %r6004, ptr %t6005
  %r6006 = load i64, ptr %t6005
  %r6007 = call i64 @rt_peek(i64 %r6006)
  store i64 %r6007, ptr %t6008
  %r6009 = load i64, ptr %t6008
  store i64 %r6009, ptr %t6010
  %r6011 = load i64, ptr %t5894
  store i64 %r6011, ptr %t6012
  store i64 1000000, ptr %t6013
  %r6014 = load i64, ptr %t6012
  %r6015 = load i64, ptr %t6013
  %r6016 = icmp sge i64 %r6014, %r6015
  %r6017 = zext i1 %r6016 to i64
  store i64 %r6017, ptr %t6018
  %r6019 = load i64, ptr %t6018
  %r6020 = icmp ne i64 %r6019, 0
  store i64 zeroinitializer, ptr %t6021
  br i1 %r6020, label %L6022, label %L6023
L6022:
  %r6025 = load i64, ptr %t5997
  store i64 %r6025, ptr %t6026
  %r6027 = load i64, ptr %t6026
  %r6028 = load i64, ptr %t6010
  store i64 %r6028, ptr %t6029
  %r6030 = load i64, ptr %t6029
  %r6031 = call i64 @rt_vec_equal(i64 %r6027,i64 %r6030)
  store i64 %r6031, ptr %t6032
  store i64 0, ptr %t6033
  %r6034 = load i64, ptr %t6032
  %r6035 = load i64, ptr %t6033
  %r6036 = icmp eq i64 %r6034, %r6035
  %r6037 = zext i1 %r6036 to i64
  store i64 %r6037, ptr %t6038
  %r6039 = load i64, ptr %t6038
  %r6040 = icmp ne i64 %r6039, 0
  store i64 zeroinitializer, ptr %t6041
  br i1 %r6040, label %L6042, label %L6044
L6042:
  store i64 0, ptr %t6045
  %r6046 = load i64, ptr %t6045
  ret i64 %r6046
L6047:
  store i64 0, ptr %t6041
  br label %L6044
L6044:
  %r6048 = load i64, ptr %t6041
  store i64 %r6048, ptr %t6021
  br label %L6024
L6023:
  %r6049 = load i64, ptr %t5997
  store i64 %r6049, ptr %t6050
  %r6051 = load i64, ptr %t6010
  store i64 %r6051, ptr %t6052
  %r6053 = load i64, ptr %t6050
  %r6054 = load i64, ptr %t6052
  %r6055 = icmp ne i64 %r6053, %r6054
  %r6056 = zext i1 %r6055 to i64
  store i64 %r6056, ptr %t6057
  %r6058 = load i64, ptr %t6057
  %r6059 = icmp ne i64 %r6058, 0
  store i64 zeroinitializer, ptr %t6060
  br i1 %r6059, label %L6061, label %L6063
L6061:
  store i64 0, ptr %t6064
  %r6065 = load i64, ptr %t6064
  ret i64 %r6065
L6066:
  store i64 0, ptr %t6060
  br label %L6063
L6063:
  %r6067 = load i64, ptr %t6060
  store i64 %r6067, ptr %t6021
  br label %L6024
L6024:
  store i64 1, ptr %t6068
  %r6069 = load i64, ptr %t5970
  %r6070 = load i64, ptr %t6068
  %r6071 = call i64 @rt_wadd(i64 %r6069, i64 %r6070, i64 7)
  store i64 %r6071, ptr %t6072
  %r6073 = load i64, ptr %t6072
  store i64 %r6073, ptr %t5970
  br label %L5971
L5973:
  store i64 1, ptr %t6074
  %r6075 = load i64, ptr %t6074
  ret i64 %r6075
}
define i64 @rt_vec_pop(i64 %a148) {
entry:
  %t6076 = alloca i64
  %t6078 = alloca i64
  %t6081 = alloca i64
  %t6083 = alloca i64
  %t6085 = alloca i64
  %t6088 = alloca i64
  %t6090 = alloca i64
  %t6092 = alloca i64
  %t6093 = alloca i64
  %t6098 = alloca i64
  %t6106 = alloca i64
  %t6108 = alloca i64
  %t6110 = alloca i64
  %t6101 = alloca i64
  %t6112 = alloca i64
  %t6115 = alloca i64
  %t6116 = alloca i64
  %t6120 = alloca i64
  %t6123 = alloca i64
  %t6125 = alloca i64
  %t6127 = alloca i64
  %t6130 = alloca i64
  %t6133 = alloca i64
  %t6136 = alloca i64
  %t6137 = alloca i64
  %t6141 = alloca i64
  %t6144 = alloca i64
  %t6147 = alloca i64
  store i64 %a148, ptr %t6076
  %r6077 = load i64, ptr %t6076
  store i64 %r6077, ptr %t6078
  %r6079 = load i64, ptr %t6078
  %r6080 = call i64 @rt_vec_obj(i64 %r6079)
  store i64 %r6080, ptr %t6081
  %r6082 = load i64, ptr %t6081
  store i64 %r6082, ptr %t6083
  %r6084 = load i64, ptr %t6083
  store i64 %r6084, ptr %t6085
  %r6086 = load i64, ptr %t6085
  %r6087 = call i64 @rt_peek(i64 %r6086)
  store i64 %r6087, ptr %t6088
  %r6089 = load i64, ptr %t6088
  store i64 %r6089, ptr %t6090
  %r6091 = load i64, ptr %t6090
  store i64 %r6091, ptr %t6092
  store i64 0, ptr %t6093
  %r6094 = load i64, ptr %t6092
  %r6095 = load i64, ptr %t6093
  %r6096 = icmp sle i64 %r6094, %r6095
  %r6097 = zext i1 %r6096 to i64
  store i64 %r6097, ptr %t6098
  %r6099 = load i64, ptr %t6098
  %r6100 = icmp ne i64 %r6099, 0
  store i64 zeroinitializer, ptr %t6101
  br i1 %r6100, label %L6102, label %L6104
L6102:
  %r6105 = call i64 @rt_m_prefix()
  store i64 %r6105, ptr %t6106
  %r6107 = call i64 @rt_m_pop()
  store i64 %r6107, ptr %t6108
  %r6109 = call i64 @rt_die()
  store i64 %r6109, ptr %t6110
  store i64 0, ptr %t6101
  br label %L6104
L6104:
  %r6111 = load i64, ptr %t6083
  store i64 %r6111, ptr %t6112
  %r6113 = load i64, ptr %t6112
  %r6114 = load i64, ptr %t6090
  store i64 %r6114, ptr %t6115
  store i64 1, ptr %t6116
  %r6117 = load i64, ptr %t6115
  %r6118 = load i64, ptr %t6116
  %r6119 = call i64 @rt_wsub(i64 %r6117, i64 %r6118, i64 7)
  store i64 %r6119, ptr %t6120
  %r6121 = load i64, ptr %t6120
  %r6122 = call i64 @rt_poke(i64 %r6113,i64 %r6121)
  store i64 %r6122, ptr %t6123
  %r6124 = load i64, ptr %t6083
  store i64 %r6124, ptr %t6125
  %r6126 = load i64, ptr %t6125
  store i64 2, ptr %t6127
  %r6128 = load i64, ptr %t6127
  %r6129 = call i64 @rt_at(i64 %r6126,i64 %r6128)
  store i64 %r6129, ptr %t6130
  %r6131 = load i64, ptr %t6130
  %r6132 = call i64 @rt_peek(i64 %r6131)
  store i64 %r6132, ptr %t6133
  %r6134 = load i64, ptr %t6133
  %r6135 = load i64, ptr %t6090
  store i64 %r6135, ptr %t6136
  store i64 1, ptr %t6137
  %r6138 = load i64, ptr %t6136
  %r6139 = load i64, ptr %t6137
  %r6140 = call i64 @rt_wsub(i64 %r6138, i64 %r6139, i64 7)
  store i64 %r6140, ptr %t6141
  %r6142 = load i64, ptr %t6141
  %r6143 = call i64 @rt_at(i64 %r6134,i64 %r6142)
  store i64 %r6143, ptr %t6144
  %r6145 = load i64, ptr %t6144
  %r6146 = call i64 @rt_peek(i64 %r6145)
  store i64 %r6146, ptr %t6147
  %r6148 = load i64, ptr %t6147
  ret i64 %r6148
}
define i64 @rt_vec_slice(i64 %a149,i64 %a150,i64 %a151) {
entry:
  %t6149 = alloca i64
  %t6150 = alloca i64
  %t6151 = alloca i64
  %t6153 = alloca i64
  %t6156 = alloca i64
  %t6159 = alloca i64
  %t6161 = alloca i64
  %t6163 = alloca i64
  %t6164 = alloca i64
  %t6169 = alloca i64
  %t6171 = alloca i64
  %t6177 = alloca i64
  %t6179 = alloca i64
  %t6184 = alloca i64
  %t6187 = alloca i64
  %t6193 = alloca i64
  %t6195 = alloca i64
  %t6200 = alloca i64
  %t6209 = alloca i64
  %t6211 = alloca i64
  %t6213 = alloca i64
  %t6204 = alloca i64
  %t6215 = alloca i64
  %t6218 = alloca i64
  %t6220 = alloca i64
  %t6223 = alloca i64
  %t6226 = alloca i64
  %t6228 = alloca i64
  %t6230 = alloca i64
  %t6232 = alloca i64
  %t6234 = alloca i64
  %t6237 = alloca i64
  %t6239 = alloca i64
  %t6242 = alloca i64
  %t6245 = alloca i64
  %t6248 = alloca i64
  %t6250 = alloca i64
  %t6252 = alloca i64
  %t6257 = alloca i64
  %t6265 = alloca i64
  %t6267 = alloca i64
  %t6271 = alloca i64
  %t6273 = alloca i64
  %t6274 = alloca i64
  %t6278 = alloca i64
  %t6283 = alloca i64
  %t6291 = alloca i64
  %t6286 = alloca i64
  %t6293 = alloca i64
  %t6295 = alloca i64
  %t6299 = alloca i64
  %t6300 = alloca i64
  %t6304 = alloca i64
  %t6308 = alloca i64
  %t6310 = alloca i64
  %t6312 = alloca i64
  %t6313 = alloca i64
  %t6318 = alloca i64
  %t6326 = alloca i64
  %t6321 = alloca i64
  %t6328 = alloca i64
  %t6331 = alloca i64
  %t6333 = alloca i64
  %t6336 = alloca i64
  %t6339 = alloca i64
  %t6342 = alloca i64
  %t6344 = alloca i64
  %t6347 = alloca i64
  %t6349 = alloca i64
  %t6352 = alloca i64
  %t6355 = alloca i64
  %t6357 = alloca i64
  %t6361 = alloca i64
  %t6364 = alloca i64
  %t6366 = alloca i64
  %t6368 = alloca i64
  %t6370 = alloca i64
  %t6373 = alloca i64
  %t6381 = alloca i64
  %t6384 = alloca i64
  %t6387 = alloca i64
  %t6389 = alloca i64
  %t6392 = alloca i64
  %t6395 = alloca i64
  %t6398 = alloca i64
  %t6401 = alloca i64
  %t6404 = alloca i64
  %t6406 = alloca i64
  %t6410 = alloca i64
  %t6411 = alloca i64
  %t6415 = alloca i64
  %t6421 = alloca i64
  %t6423 = alloca i64
  %t6426 = alloca i64
  %t6429 = alloca i64
  %t6431 = alloca i64
  %t6435 = alloca i64
  %t6438 = alloca i64
  %t6440 = alloca i64
  %t6376 = alloca i64
  %t6446 = alloca i64
  %t6448 = alloca i64
  %t6453 = alloca i64
  %t6457 = alloca i64
  %t6460 = alloca i64
  %t6463 = alloca i64
  %t6465 = alloca i64
  %t6468 = alloca i64
  %t6471 = alloca i64
  %t6474 = alloca i64
  %t6477 = alloca i64
  %t6480 = alloca i64
  %t6483 = alloca i64
  %t6485 = alloca i64
  %t6487 = alloca i64
  %t6490 = alloca i64
  %t6492 = alloca i64
  %t6496 = alloca i64
  %t6499 = alloca i64
  %t6502 = alloca i64
  %t6505 = alloca i64
  %t6507 = alloca i64
  %t6510 = alloca i64
  %t6513 = alloca i64
  %t6515 = alloca i64
  %t6519 = alloca i64
  %t6520 = alloca i64
  %t6524 = alloca i64
  %t6527 = alloca i64
  %t6528 = alloca i64
  %t6532 = alloca i64
  %t6260 = alloca i64
  %t6535 = alloca i64
  store i64 %a149, ptr %t6149
  store i64 %a150, ptr %t6150
  store i64 %a151, ptr %t6151
  %r6152 = load i64, ptr %t6149
  store i64 %r6152, ptr %t6153
  %r6154 = load i64, ptr %t6153
  %r6155 = call i64 @rt_vec_obj(i64 %r6154)
  store i64 %r6155, ptr %t6156
  %r6157 = load i64, ptr %t6156
  %r6158 = call i64 @rt_peek(i64 %r6157)
  store i64 %r6158, ptr %t6159
  %r6160 = load i64, ptr %t6159
  store i64 %r6160, ptr %t6161
  %r6162 = load i64, ptr %t6150
  store i64 %r6162, ptr %t6163
  store i64 0, ptr %t6164
  %r6165 = load i64, ptr %t6163
  %r6166 = load i64, ptr %t6164
  %r6167 = icmp slt i64 %r6165, %r6166
  %r6168 = zext i1 %r6167 to i64
  store i64 %r6168, ptr %t6169
  %r6170 = load i64, ptr %t6169
  store i64 %r6170, ptr %t6171
  %r6172 = load i64, ptr %t6171
  %r6173 = icmp ne i64 %r6172, 0
  br i1 %r6173, label %L6175, label %L6174
L6174:
  %r6176 = load i64, ptr %t6151
  store i64 %r6176, ptr %t6177
  %r6178 = load i64, ptr %t6150
  store i64 %r6178, ptr %t6179
  %r6180 = load i64, ptr %t6177
  %r6181 = load i64, ptr %t6179
  %r6182 = icmp slt i64 %r6180, %r6181
  %r6183 = zext i1 %r6182 to i64
  store i64 %r6183, ptr %t6184
  %r6185 = load i64, ptr %t6184
  store i64 %r6185, ptr %t6171
  br label %L6175
L6175:
  %r6186 = load i64, ptr %t6171
  store i64 %r6186, ptr %t6187
  %r6188 = load i64, ptr %t6187
  %r6189 = icmp ne i64 %r6188, 0
  br i1 %r6189, label %L6191, label %L6190
L6190:
  %r6192 = load i64, ptr %t6151
  store i64 %r6192, ptr %t6193
  %r6194 = load i64, ptr %t6161
  store i64 %r6194, ptr %t6195
  %r6196 = load i64, ptr %t6193
  %r6197 = load i64, ptr %t6195
  %r6198 = icmp sgt i64 %r6196, %r6197
  %r6199 = zext i1 %r6198 to i64
  store i64 %r6199, ptr %t6200
  %r6201 = load i64, ptr %t6200
  store i64 %r6201, ptr %t6187
  br label %L6191
L6191:
  %r6202 = load i64, ptr %t6187
  %r6203 = icmp ne i64 %r6202, 0
  store i64 zeroinitializer, ptr %t6204
  br i1 %r6203, label %L6205, label %L6207
L6205:
  %r6208 = call i64 @rt_m_prefix()
  store i64 %r6208, ptr %t6209
  %r6210 = call i64 @rt_m_slice()
  store i64 %r6210, ptr %t6211
  %r6212 = call i64 @rt_die()
  store i64 %r6212, ptr %t6213
  store i64 0, ptr %t6204
  br label %L6207
L6207:
  %r6214 = load i64, ptr %t6149
  store i64 %r6214, ptr %t6215
  %r6216 = load i64, ptr %t6215
  %r6217 = call i64 @rt_v_slot(i64 %r6216)
  store i64 %r6217, ptr %t6218
  %r6219 = load i64, ptr %t6218
  store i64 3, ptr %t6220
  %r6221 = load i64, ptr %t6220
  %r6222 = call i64 @rt_at(i64 %r6219,i64 %r6221)
  store i64 %r6222, ptr %t6223
  %r6224 = load i64, ptr %t6223
  %r6225 = call i64 @rt_peek(i64 %r6224)
  store i64 %r6225, ptr %t6226
  %r6227 = load i64, ptr %t6226
  store i64 %r6227, ptr %t6228
  %r6229 = call i64 @rt_vec_new()
  store i64 %r6229, ptr %t6230
  %r6231 = load i64, ptr %t6230
  store i64 %r6231, ptr %t6232
  %r6233 = load i64, ptr %t6232
  store i64 %r6233, ptr %t6234
  %r6235 = load i64, ptr %t6234
  %r6236 = call i64 @rt_v_slot(i64 %r6235)
  store i64 %r6236, ptr %t6237
  %r6238 = load i64, ptr %t6237
  store i64 3, ptr %t6239
  %r6240 = load i64, ptr %t6239
  %r6241 = call i64 @rt_at(i64 %r6238,i64 %r6240)
  store i64 %r6241, ptr %t6242
  %r6243 = load i64, ptr %t6242
  %r6244 = load i64, ptr %t6228
  store i64 %r6244, ptr %t6245
  %r6246 = load i64, ptr %t6245
  %r6247 = call i64 @rt_poke(i64 %r6243,i64 %r6246)
  store i64 %r6247, ptr %t6248
  %r6249 = load i64, ptr %t6151
  store i64 %r6249, ptr %t6250
  %r6251 = load i64, ptr %t6150
  store i64 %r6251, ptr %t6252
  %r6253 = load i64, ptr %t6250
  %r6254 = load i64, ptr %t6252
  %r6255 = icmp sgt i64 %r6253, %r6254
  %r6256 = zext i1 %r6255 to i64
  store i64 %r6256, ptr %t6257
  %r6258 = load i64, ptr %t6257
  %r6259 = icmp ne i64 %r6258, 0
  store i64 zeroinitializer, ptr %t6260
  br i1 %r6259, label %L6261, label %L6263
L6261:
  %r6264 = load i64, ptr %t6151
  store i64 %r6264, ptr %t6265
  %r6266 = load i64, ptr %t6150
  store i64 %r6266, ptr %t6267
  %r6268 = load i64, ptr %t6265
  %r6269 = load i64, ptr %t6267
  %r6270 = call i64 @rt_wsub(i64 %r6268, i64 %r6269, i64 7)
  store i64 %r6270, ptr %t6271
  %r6272 = call i64 @rt_max_word()
  store i64 %r6272, ptr %t6273
  store i64 8, ptr %t6274
  %r6275 = load i64, ptr %t6273
  %r6276 = load i64, ptr %t6274
  %r6277 = call i64 @rt_wquotient(i64 %r6275, i64 %r6276, i64 7)
  store i64 %r6277, ptr %t6278
  %r6279 = load i64, ptr %t6271
  %r6280 = load i64, ptr %t6278
  %r6281 = icmp sgt i64 %r6279, %r6280
  %r6282 = zext i1 %r6281 to i64
  store i64 %r6282, ptr %t6283
  %r6284 = load i64, ptr %t6283
  %r6285 = icmp ne i64 %r6284, 0
  store i64 zeroinitializer, ptr %t6286
  br i1 %r6285, label %L6287, label %L6289
L6287:
  %r6290 = call i64 @rt_sv_fail()
  store i64 %r6290, ptr %t6291
  store i64 0, ptr %t6286
  br label %L6289
L6289:
  %r6292 = load i64, ptr %t6151
  store i64 %r6292, ptr %t6293
  %r6294 = load i64, ptr %t6150
  store i64 %r6294, ptr %t6295
  %r6296 = load i64, ptr %t6293
  %r6297 = load i64, ptr %t6295
  %r6298 = call i64 @rt_wsub(i64 %r6296, i64 %r6297, i64 7)
  store i64 %r6298, ptr %t6299
  store i64 8, ptr %t6300
  %r6301 = load i64, ptr %t6299
  %r6302 = load i64, ptr %t6300
  %r6303 = call i64 @rt_wmul(i64 %r6301, i64 %r6302, i64 7)
  store i64 %r6303, ptr %t6304
  %r6305 = load i64, ptr %t6304
  %r6306 = load i64, ptr %t6304
  %r6307 = call i64 @malloc(i64 %r6306)
  store i64 %r6307, ptr %t6308
  %r6309 = load i64, ptr %t6308
  store i64 %r6309, ptr %t6310
  %r6311 = load i64, ptr %t6310
  store i64 %r6311, ptr %t6312
  store i64 0, ptr %t6313
  %r6314 = load i64, ptr %t6312
  %r6315 = load i64, ptr %t6313
  %r6316 = icmp eq i64 %r6314, %r6315
  %r6317 = zext i1 %r6316 to i64
  store i64 %r6317, ptr %t6318
  %r6319 = load i64, ptr %t6318
  %r6320 = icmp ne i64 %r6319, 0
  store i64 zeroinitializer, ptr %t6321
  br i1 %r6320, label %L6322, label %L6324
L6322:
  %r6325 = call i64 @rt_sv_fail()
  store i64 %r6325, ptr %t6326
  store i64 0, ptr %t6321
  br label %L6324
L6324:
  %r6327 = load i64, ptr %t6232
  store i64 %r6327, ptr %t6328
  %r6329 = load i64, ptr %t6328
  %r6330 = call i64 @rt_v_slot(i64 %r6329)
  store i64 %r6330, ptr %t6331
  %r6332 = load i64, ptr %t6331
  store i64 2, ptr %t6333
  %r6334 = load i64, ptr %t6333
  %r6335 = call i64 @rt_at(i64 %r6332,i64 %r6334)
  store i64 %r6335, ptr %t6336
  %r6337 = load i64, ptr %t6336
  %r6338 = load i64, ptr %t6310
  store i64 %r6338, ptr %t6339
  %r6340 = load i64, ptr %t6339
  %r6341 = call i64 @rt_poke(i64 %r6337,i64 %r6340)
  store i64 %r6341, ptr %t6342
  %r6343 = load i64, ptr %t6232
  store i64 %r6343, ptr %t6344
  %r6345 = load i64, ptr %t6344
  %r6346 = call i64 @rt_v_slot(i64 %r6345)
  store i64 %r6346, ptr %t6347
  %r6348 = load i64, ptr %t6347
  store i64 1, ptr %t6349
  %r6350 = load i64, ptr %t6349
  %r6351 = call i64 @rt_at(i64 %r6348,i64 %r6350)
  store i64 %r6351, ptr %t6352
  %r6353 = load i64, ptr %t6352
  %r6354 = load i64, ptr %t6151
  store i64 %r6354, ptr %t6355
  %r6356 = load i64, ptr %t6150
  store i64 %r6356, ptr %t6357
  %r6358 = load i64, ptr %t6355
  %r6359 = load i64, ptr %t6357
  %r6360 = call i64 @rt_wsub(i64 %r6358, i64 %r6359, i64 7)
  store i64 %r6360, ptr %t6361
  %r6362 = load i64, ptr %t6361
  %r6363 = call i64 @rt_poke(i64 %r6353,i64 %r6362)
  store i64 %r6363, ptr %t6364
  %r6365 = load i64, ptr %t6150
  store i64 %r6365, ptr %t6366
  %r6367 = load i64, ptr %t6366
  store i64 %r6367, ptr %t6368
  %r6369 = load i64, ptr %t6228
  store i64 %r6369, ptr %t6370
  %r6371 = load i64, ptr %t6370
  %r6372 = call i64 @rt_plain(i64 %r6371)
  store i64 %r6372, ptr %t6373
  %r6374 = load i64, ptr %t6373
  %r6375 = icmp ne i64 %r6374, 0
  store i64 zeroinitializer, ptr %t6376
  br i1 %r6375, label %L6377, label %L6379
L6377:
  %r6380 = load i64, ptr %t6310
  store i64 %r6380, ptr %t6381
  %r6382 = load i64, ptr %t6381
  %r6383 = load i64, ptr %t6149
  store i64 %r6383, ptr %t6384
  %r6385 = load i64, ptr %t6384
  %r6386 = call i64 @rt_v_slot(i64 %r6385)
  store i64 %r6386, ptr %t6387
  %r6388 = load i64, ptr %t6387
  store i64 2, ptr %t6389
  %r6390 = load i64, ptr %t6389
  %r6391 = call i64 @rt_at(i64 %r6388,i64 %r6390)
  store i64 %r6391, ptr %t6392
  %r6393 = load i64, ptr %t6392
  %r6394 = call i64 @rt_peek(i64 %r6393)
  store i64 %r6394, ptr %t6395
  %r6396 = load i64, ptr %t6395
  %r6397 = load i64, ptr %t6150
  store i64 %r6397, ptr %t6398
  %r6399 = load i64, ptr %t6398
  %r6400 = call i64 @rt_at(i64 %r6396,i64 %r6399)
  store i64 %r6400, ptr %t6401
  %r6402 = load i64, ptr %t6401
  %r6403 = load i64, ptr %t6151
  store i64 %r6403, ptr %t6404
  %r6405 = load i64, ptr %t6150
  store i64 %r6405, ptr %t6406
  %r6407 = load i64, ptr %t6404
  %r6408 = load i64, ptr %t6406
  %r6409 = call i64 @rt_wsub(i64 %r6407, i64 %r6408, i64 7)
  store i64 %r6409, ptr %t6410
  store i64 8, ptr %t6411
  %r6412 = load i64, ptr %t6410
  %r6413 = load i64, ptr %t6411
  %r6414 = call i64 @rt_wmul(i64 %r6412, i64 %r6413, i64 7)
  store i64 %r6414, ptr %t6415
  %r6416 = load i64, ptr %t6415
  %r6417 = load i64, ptr %t6381
  %r6418 = load i64, ptr %t6401
  %r6419 = load i64, ptr %t6415
  %r6420 = call i64 @memcpy(i64 %r6417, i64 %r6418, i64 %r6419)
  store i64 %r6420, ptr %t6421
  %r6422 = load i64, ptr %t6232
  store i64 %r6422, ptr %t6423
  %r6424 = load i64, ptr %t6423
  %r6425 = call i64 @rt_v_slot(i64 %r6424)
  store i64 %r6425, ptr %t6426
  %r6427 = load i64, ptr %t6426
  %r6428 = load i64, ptr %t6151
  store i64 %r6428, ptr %t6429
  %r6430 = load i64, ptr %t6150
  store i64 %r6430, ptr %t6431
  %r6432 = load i64, ptr %t6429
  %r6433 = load i64, ptr %t6431
  %r6434 = call i64 @rt_wsub(i64 %r6432, i64 %r6433, i64 7)
  store i64 %r6434, ptr %t6435
  %r6436 = load i64, ptr %t6435
  %r6437 = call i64 @rt_poke(i64 %r6427,i64 %r6436)
  store i64 %r6437, ptr %t6438
  %r6439 = load i64, ptr %t6151
  store i64 %r6439, ptr %t6440
  %r6441 = load i64, ptr %t6440
  store i64 %r6441, ptr %t6368
  store i64 0, ptr %t6376
  br label %L6379
L6379:
  br label %L6442
L6442:
  %r6445 = load i64, ptr %t6368
  store i64 %r6445, ptr %t6446
  %r6447 = load i64, ptr %t6151
  store i64 %r6447, ptr %t6448
  %r6449 = load i64, ptr %t6446
  %r6450 = load i64, ptr %t6448
  %r6451 = icmp slt i64 %r6449, %r6450
  %r6452 = zext i1 %r6451 to i64
  store i64 %r6452, ptr %t6453
  %r6454 = load i64, ptr %t6453
  %r6455 = icmp ne i64 %r6454, 0
  br i1 %r6455, label %L6443, label %L6444
L6443:
  %r6456 = load i64, ptr %t6228
  store i64 %r6456, ptr %t6457
  %r6458 = load i64, ptr %t6457
  %r6459 = load i64, ptr %t6149
  store i64 %r6459, ptr %t6460
  %r6461 = load i64, ptr %t6460
  %r6462 = call i64 @rt_v_slot(i64 %r6461)
  store i64 %r6462, ptr %t6463
  %r6464 = load i64, ptr %t6463
  store i64 2, ptr %t6465
  %r6466 = load i64, ptr %t6465
  %r6467 = call i64 @rt_at(i64 %r6464,i64 %r6466)
  store i64 %r6467, ptr %t6468
  %r6469 = load i64, ptr %t6468
  %r6470 = call i64 @rt_peek(i64 %r6469)
  store i64 %r6470, ptr %t6471
  %r6472 = load i64, ptr %t6471
  %r6473 = load i64, ptr %t6368
  store i64 %r6473, ptr %t6474
  %r6475 = load i64, ptr %t6474
  %r6476 = call i64 @rt_at(i64 %r6472,i64 %r6475)
  store i64 %r6476, ptr %t6477
  %r6478 = load i64, ptr %t6477
  %r6479 = call i64 @rt_peek(i64 %r6478)
  store i64 %r6479, ptr %t6480
  %r6481 = load i64, ptr %t6480
  %r6482 = call i64 @rt_vec_copy_elem(i64 %r6458,i64 %r6481)
  store i64 %r6482, ptr %t6483
  %r6484 = load i64, ptr %t6483
  store i64 %r6484, ptr %t6485
  %r6486 = load i64, ptr %t6310
  store i64 %r6486, ptr %t6487
  %r6488 = load i64, ptr %t6487
  %r6489 = load i64, ptr %t6368
  store i64 %r6489, ptr %t6490
  %r6491 = load i64, ptr %t6150
  store i64 %r6491, ptr %t6492
  %r6493 = load i64, ptr %t6490
  %r6494 = load i64, ptr %t6492
  %r6495 = call i64 @rt_wsub(i64 %r6493, i64 %r6494, i64 7)
  store i64 %r6495, ptr %t6496
  %r6497 = load i64, ptr %t6496
  %r6498 = call i64 @rt_at(i64 %r6488,i64 %r6497)
  store i64 %r6498, ptr %t6499
  %r6500 = load i64, ptr %t6499
  %r6501 = load i64, ptr %t6485
  store i64 %r6501, ptr %t6502
  %r6503 = load i64, ptr %t6502
  %r6504 = call i64 @rt_poke(i64 %r6500,i64 %r6503)
  store i64 %r6504, ptr %t6505
  %r6506 = load i64, ptr %t6232
  store i64 %r6506, ptr %t6507
  %r6508 = load i64, ptr %t6507
  %r6509 = call i64 @rt_v_slot(i64 %r6508)
  store i64 %r6509, ptr %t6510
  %r6511 = load i64, ptr %t6510
  %r6512 = load i64, ptr %t6368
  store i64 %r6512, ptr %t6513
  %r6514 = load i64, ptr %t6150
  store i64 %r6514, ptr %t6515
  %r6516 = load i64, ptr %t6513
  %r6517 = load i64, ptr %t6515
  %r6518 = call i64 @rt_wsub(i64 %r6516, i64 %r6517, i64 7)
  store i64 %r6518, ptr %t6519
  store i64 1, ptr %t6520
  %r6521 = load i64, ptr %t6519
  %r6522 = load i64, ptr %t6520
  %r6523 = call i64 @rt_wadd(i64 %r6521, i64 %r6522, i64 7)
  store i64 %r6523, ptr %t6524
  %r6525 = load i64, ptr %t6524
  %r6526 = call i64 @rt_poke(i64 %r6511,i64 %r6525)
  store i64 %r6526, ptr %t6527
  store i64 1, ptr %t6528
  %r6529 = load i64, ptr %t6368
  %r6530 = load i64, ptr %t6528
  %r6531 = call i64 @rt_wadd(i64 %r6529, i64 %r6530, i64 7)
  store i64 %r6531, ptr %t6532
  %r6533 = load i64, ptr %t6532
  store i64 %r6533, ptr %t6368
  br label %L6442
L6444:
  store i64 0, ptr %t6260
  br label %L6263
L6263:
  %r6534 = load i64, ptr %t6232
  store i64 %r6534, ptr %t6535
  %r6536 = load i64, ptr %t6535
  ret i64 %r6536
}
define i64 @rt_vec_copy(i64 %a152) {
entry:
  %t6537 = alloca i64
  %t6539 = alloca i64
  %t6541 = alloca i64
  %t6544 = alloca i64
  %t6547 = alloca i64
  %t6550 = alloca i64
  %t6553 = alloca i64
  store i64 %a152, ptr %t6537
  %r6538 = load i64, ptr %t6537
  store i64 %r6538, ptr %t6539
  %r6540 = load i64, ptr %t6539
  store i64 0, ptr %t6541
  %r6542 = load i64, ptr %t6541
  %r6543 = load i64, ptr %t6537
  store i64 %r6543, ptr %t6544
  %r6545 = load i64, ptr %t6544
  %r6546 = call i64 @rt_vec_obj(i64 %r6545)
  store i64 %r6546, ptr %t6547
  %r6548 = load i64, ptr %t6547
  %r6549 = call i64 @rt_peek(i64 %r6548)
  store i64 %r6549, ptr %t6550
  %r6551 = load i64, ptr %t6550
  %r6552 = call i64 @rt_vec_slice(i64 %r6540,i64 %r6542,i64 %r6551)
  store i64 %r6552, ptr %t6553
  %r6554 = load i64, ptr %t6553
  ret i64 %r6554
}
define i64 @rt_box_mem(i64 %a153,i64 %a154) {
entry:
  %t6555 = alloca i64
  %t6556 = alloca i64
  %t6558 = alloca i64
  %t6562 = alloca i64
  %t6564 = alloca i64
  %t6566 = alloca i64
  %t6567 = alloca i64
  %t6572 = alloca i64
  %t6580 = alloca i64
  %t6575 = alloca i64
  %t6581 = alloca i64
  %t6583 = alloca i64
  %t6586 = alloca i64
  %t6587 = alloca i64
  %t6591 = alloca i64
  %t6594 = alloca i64
  %t6596 = alloca i64
  %t6599 = alloca i64
  %t6602 = alloca i64
  %t6608 = alloca i64
  %t6610 = alloca i64
  store i64 %a153, ptr %t6555
  store i64 %a154, ptr %t6556
  %r6557 = load i64, ptr %t6556
  store i64 %r6557, ptr %t6558
  %r6559 = load i64, ptr %t6558
  %r6560 = load i64, ptr %t6558
  %r6561 = call i64 @malloc(i64 %r6560)
  store i64 %r6561, ptr %t6562
  %r6563 = load i64, ptr %t6562
  store i64 %r6563, ptr %t6564
  %r6565 = load i64, ptr %t6564
  store i64 %r6565, ptr %t6566
  store i64 0, ptr %t6567
  %r6568 = load i64, ptr %t6566
  %r6569 = load i64, ptr %t6567
  %r6570 = icmp eq i64 %r6568, %r6569
  %r6571 = zext i1 %r6570 to i64
  store i64 %r6571, ptr %t6572
  %r6573 = load i64, ptr %t6572
  %r6574 = icmp ne i64 %r6573, 0
  store i64 zeroinitializer, ptr %t6575
  br i1 %r6574, label %L6576, label %L6578
L6576:
  %r6579 = call i64 @rt_sv_fail()
  store i64 %r6579, ptr %t6580
  store i64 0, ptr %t6575
  br label %L6578
L6578:
  store i64 10, ptr %t6581
  %r6582 = load i64, ptr %t6581
  store i64 10, ptr %t6583
  %r6584 = load i64, ptr %t6583
  %r6585 = call i64 @rt_st(i64 %r6584)
  store i64 %r6585, ptr %t6586
  store i64 1, ptr %t6587
  %r6588 = load i64, ptr %t6586
  %r6589 = load i64, ptr %t6587
  %r6590 = call i64 @rt_wadd(i64 %r6588, i64 %r6589, i64 7)
  store i64 %r6590, ptr %t6591
  %r6592 = load i64, ptr %t6591
  %r6593 = call i64 @rt_set_st(i64 %r6582,i64 %r6592)
  store i64 %r6593, ptr %t6594
  %r6595 = load i64, ptr %t6564
  store i64 %r6595, ptr %t6596
  %r6597 = load i64, ptr %t6596
  %r6598 = load i64, ptr %t6555
  store i64 %r6598, ptr %t6599
  %r6600 = load i64, ptr %t6599
  %r6601 = load i64, ptr %t6556
  store i64 %r6601, ptr %t6602
  %r6603 = load i64, ptr %t6602
  %r6604 = load i64, ptr %t6596
  %r6605 = load i64, ptr %t6599
  %r6606 = load i64, ptr %t6602
  %r6607 = call i64 @memcpy(i64 %r6604, i64 %r6605, i64 %r6606)
  store i64 %r6607, ptr %t6608
  %r6609 = load i64, ptr %t6564
  store i64 %r6609, ptr %t6610
  %r6611 = load i64, ptr %t6610
  ret i64 %r6611
}
define i64 @rt_box_free(i64 %a155) {
entry:
  %t6612 = alloca i64
  %t6614 = alloca i64
  %t6617 = alloca i64
  %t6619 = alloca i64
  %t6622 = alloca i64
  %t6623 = alloca i64
  %t6627 = alloca i64
  %t6630 = alloca i64
  %t6631 = alloca i64
  store i64 %a155, ptr %t6612
  %r6613 = load i64, ptr %t6612
  store i64 %r6613, ptr %t6614
  %r6615 = load i64, ptr %t6614
  %r6616 = load i64, ptr %t6614
  call void @free(i64 %r6616)
  store i64 10, ptr %t6617
  %r6618 = load i64, ptr %t6617
  store i64 10, ptr %t6619
  %r6620 = load i64, ptr %t6619
  %r6621 = call i64 @rt_st(i64 %r6620)
  store i64 %r6621, ptr %t6622
  store i64 1, ptr %t6623
  %r6624 = load i64, ptr %t6622
  %r6625 = load i64, ptr %t6623
  %r6626 = call i64 @rt_wsub(i64 %r6624, i64 %r6625, i64 7)
  store i64 %r6626, ptr %t6627
  %r6628 = load i64, ptr %t6627
  %r6629 = call i64 @rt_set_st(i64 %r6618,i64 %r6628)
  store i64 %r6629, ptr %t6630
  store i64 0, ptr %t6631
  %r6632 = load i64, ptr %t6631
  ret i64 %r6632
}
define i64 @rt_raw_alloc(i64 %a156) {
entry:
  %t6633 = alloca i64
  %t6635 = alloca i64
  %t6637 = alloca i64
  %t6639 = alloca i64
  %t6640 = alloca i64
  %t6645 = alloca i64
  %t6652 = alloca i64
  %t6648 = alloca i64
  %t6655 = alloca i64
  %t6656 = alloca i64
  %t6661 = alloca i64
  %t6669 = alloca i64
  %t6664 = alloca i64
  %t6670 = alloca i64
  %t6673 = alloca i64
  %t6678 = alloca i64
  %t6680 = alloca i64
  %t6682 = alloca i64
  %t6683 = alloca i64
  %t6688 = alloca i64
  %t6696 = alloca i64
  %t6691 = alloca i64
  %t6697 = alloca i64
  %t6699 = alloca i64
  %t6702 = alloca i64
  %t6703 = alloca i64
  %t6707 = alloca i64
  %t6710 = alloca i64
  %t6712 = alloca i64
  store i64 %a156, ptr %t6633
  %r6634 = load i64, ptr %t6633
  store i64 %r6634, ptr %t6635
  %r6636 = load i64, ptr %t6635
  store i64 %r6636, ptr %t6637
  %r6638 = load i64, ptr %t6637
  store i64 %r6638, ptr %t6639
  store i64 0, ptr %t6640
  %r6641 = load i64, ptr %t6639
  %r6642 = load i64, ptr %t6640
  %r6643 = icmp eq i64 %r6641, %r6642
  %r6644 = zext i1 %r6643 to i64
  store i64 %r6644, ptr %t6645
  %r6646 = load i64, ptr %t6645
  %r6647 = icmp ne i64 %r6646, 0
  store i64 zeroinitializer, ptr %t6648
  br i1 %r6647, label %L6649, label %L6651
L6649:
  store i64 1, ptr %t6652
  %r6653 = load i64, ptr %t6652
  store i64 %r6653, ptr %t6637
  store i64 0, ptr %t6648
  br label %L6651
L6651:
  %r6654 = load i64, ptr %t6637
  store i64 %r6654, ptr %t6655
  store i64 0, ptr %t6656
  %r6657 = load i64, ptr %t6655
  %r6658 = load i64, ptr %t6656
  %r6659 = icmp slt i64 %r6657, %r6658
  %r6660 = zext i1 %r6659 to i64
  store i64 %r6660, ptr %t6661
  %r6662 = load i64, ptr %t6661
  %r6663 = icmp ne i64 %r6662, 0
  store i64 zeroinitializer, ptr %t6664
  br i1 %r6663, label %L6665, label %L6667
L6665:
  %r6668 = call i64 @rt_sv_fail()
  store i64 %r6668, ptr %t6669
  store i64 0, ptr %t6664
  br label %L6667
L6667:
  store i64 1, ptr %t6670
  %r6671 = load i64, ptr %t6670
  %r6672 = load i64, ptr %t6637
  store i64 %r6672, ptr %t6673
  %r6674 = load i64, ptr %t6673
  %r6675 = load i64, ptr %t6670
  %r6676 = load i64, ptr %t6673
  %r6677 = call i64 @calloc(i64 %r6675, i64 %r6676)
  store i64 %r6677, ptr %t6678
  %r6679 = load i64, ptr %t6678
  store i64 %r6679, ptr %t6680
  %r6681 = load i64, ptr %t6680
  store i64 %r6681, ptr %t6682
  store i64 0, ptr %t6683
  %r6684 = load i64, ptr %t6682
  %r6685 = load i64, ptr %t6683
  %r6686 = icmp eq i64 %r6684, %r6685
  %r6687 = zext i1 %r6686 to i64
  store i64 %r6687, ptr %t6688
  %r6689 = load i64, ptr %t6688
  %r6690 = icmp ne i64 %r6689, 0
  store i64 zeroinitializer, ptr %t6691
  br i1 %r6690, label %L6692, label %L6694
L6692:
  %r6695 = call i64 @rt_sv_fail()
  store i64 %r6695, ptr %t6696
  store i64 0, ptr %t6691
  br label %L6694
L6694:
  store i64 10, ptr %t6697
  %r6698 = load i64, ptr %t6697
  store i64 10, ptr %t6699
  %r6700 = load i64, ptr %t6699
  %r6701 = call i64 @rt_st(i64 %r6700)
  store i64 %r6701, ptr %t6702
  store i64 1, ptr %t6703
  %r6704 = load i64, ptr %t6702
  %r6705 = load i64, ptr %t6703
  %r6706 = call i64 @rt_wadd(i64 %r6704, i64 %r6705, i64 7)
  store i64 %r6706, ptr %t6707
  %r6708 = load i64, ptr %t6707
  %r6709 = call i64 @rt_set_st(i64 %r6698,i64 %r6708)
  store i64 %r6709, ptr %t6710
  %r6711 = load i64, ptr %t6680
  store i64 %r6711, ptr %t6712
  %r6713 = load i64, ptr %t6712
  ret i64 %r6713
}
define i64 @rt_raw_free(i64 %a157) {
entry:
  %t6714 = alloca i64
  %t6716 = alloca i64
  %t6719 = alloca i64
  %t6721 = alloca i64
  %t6724 = alloca i64
  %t6725 = alloca i64
  %t6729 = alloca i64
  %t6732 = alloca i64
  %t6733 = alloca i64
  store i64 %a157, ptr %t6714
  %r6715 = load i64, ptr %t6714
  store i64 %r6715, ptr %t6716
  %r6717 = load i64, ptr %t6716
  %r6718 = load i64, ptr %t6716
  call void @free(i64 %r6718)
  store i64 10, ptr %t6719
  %r6720 = load i64, ptr %t6719
  store i64 10, ptr %t6721
  %r6722 = load i64, ptr %t6721
  %r6723 = call i64 @rt_st(i64 %r6722)
  store i64 %r6723, ptr %t6724
  store i64 1, ptr %t6725
  %r6726 = load i64, ptr %t6724
  %r6727 = load i64, ptr %t6725
  %r6728 = call i64 @rt_wsub(i64 %r6726, i64 %r6727, i64 7)
  store i64 %r6728, ptr %t6729
  %r6730 = load i64, ptr %t6729
  %r6731 = call i64 @rt_set_st(i64 %r6720,i64 %r6730)
  store i64 %r6731, ptr %t6732
  store i64 0, ptr %t6733
  %r6734 = load i64, ptr %t6733
  ret i64 %r6734
}
define i64 @rt_raw_read8(i64 %a158) {
entry:
  %t6735 = alloca i64
  %t6737 = alloca i64
  %t6740 = alloca i64
  store i64 %a158, ptr %t6735
  %r6736 = load i64, ptr %t6735
  store i64 %r6736, ptr %t6737
  %r6738 = load i64, ptr %t6737
  %r6739 = call i64 @rt_peek8(i64 %r6738)
  store i64 %r6739, ptr %t6740
  %r6741 = load i64, ptr %t6740
  ret i64 %r6741
}
define i64 @rt_raw_write8(i64 %a159,i64 %a160) {
entry:
  %t6742 = alloca i64
  %t6743 = alloca i64
  %t6745 = alloca i64
  %t6748 = alloca i64
  %t6751 = alloca i64
  %t6752 = alloca i64
  store i64 %a159, ptr %t6742
  store i64 %a160, ptr %t6743
  %r6744 = load i64, ptr %t6742
  store i64 %r6744, ptr %t6745
  %r6746 = load i64, ptr %t6745
  %r6747 = load i64, ptr %t6743
  store i64 %r6747, ptr %t6748
  %r6749 = load i64, ptr %t6748
  %r6750 = call i64 @rt_poke8(i64 %r6746,i64 %r6749)
  store i64 %r6750, ptr %t6751
  store i64 0, ptr %t6752
  %r6753 = load i64, ptr %t6752
  ret i64 %r6753
}
define i64 @rt_raw_read64(i64 %a161) {
entry:
  %t6754 = alloca i64
  %t6756 = alloca i64
  %t6759 = alloca i64
  store i64 %a161, ptr %t6754
  %r6755 = load i64, ptr %t6754
  store i64 %r6755, ptr %t6756
  %r6757 = load i64, ptr %t6756
  %r6758 = call i64 @rt_peek(i64 %r6757)
  store i64 %r6758, ptr %t6759
  %r6760 = load i64, ptr %t6759
  ret i64 %r6760
}
define i64 @rt_raw_write64(i64 %a162,i64 %a163) {
entry:
  %t6761 = alloca i64
  %t6762 = alloca i64
  %t6764 = alloca i64
  %t6767 = alloca i64
  %t6770 = alloca i64
  %t6771 = alloca i64
  store i64 %a162, ptr %t6761
  store i64 %a163, ptr %t6762
  %r6763 = load i64, ptr %t6761
  store i64 %r6763, ptr %t6764
  %r6765 = load i64, ptr %t6764
  %r6766 = load i64, ptr %t6762
  store i64 %r6766, ptr %t6767
  %r6768 = load i64, ptr %t6767
  %r6769 = call i64 @rt_poke(i64 %r6765,i64 %r6768)
  store i64 %r6769, ptr %t6770
  store i64 0, ptr %t6771
  %r6772 = load i64, ptr %t6771
  ret i64 %r6772
}
define i64 @rt_raw_copy(i64 %a164,i64 %a165,i64 %a166) {
entry:
  %t6773 = alloca i64
  %t6774 = alloca i64
  %t6775 = alloca i64
  %t6777 = alloca i64
  %t6780 = alloca i64
  %t6783 = alloca i64
  %t6789 = alloca i64
  %t6790 = alloca i64
  store i64 %a164, ptr %t6773
  store i64 %a165, ptr %t6774
  store i64 %a166, ptr %t6775
  %r6776 = load i64, ptr %t6773
  store i64 %r6776, ptr %t6777
  %r6778 = load i64, ptr %t6777
  %r6779 = load i64, ptr %t6774
  store i64 %r6779, ptr %t6780
  %r6781 = load i64, ptr %t6780
  %r6782 = load i64, ptr %t6775
  store i64 %r6782, ptr %t6783
  %r6784 = load i64, ptr %t6783
  %r6785 = load i64, ptr %t6777
  %r6786 = load i64, ptr %t6780
  %r6787 = load i64, ptr %t6783
  %r6788 = call i64 @memmove(i64 %r6785, i64 %r6786, i64 %r6787)
  store i64 %r6788, ptr %t6789
  store i64 0, ptr %t6790
  %r6791 = load i64, ptr %t6790
  ret i64 %r6791
}
define i64 @rt_raw_string_addr(i64 %a167) {
entry:
  %t6792 = alloca i64
  %t6794 = alloca i64
  %t6797 = alloca i64
  %t6799 = alloca i64
  %t6802 = alloca i64
  %t6805 = alloca i64
  store i64 %a167, ptr %t6792
  %r6793 = load i64, ptr %t6792
  store i64 %r6793, ptr %t6794
  %r6795 = load i64, ptr %t6794
  %r6796 = call i64 @rt_sv_obj(i64 %r6795)
  store i64 %r6796, ptr %t6797
  %r6798 = load i64, ptr %t6797
  store i64 2, ptr %t6799
  %r6800 = load i64, ptr %t6799
  %r6801 = call i64 @rt_at(i64 %r6798,i64 %r6800)
  store i64 %r6801, ptr %t6802
  %r6803 = load i64, ptr %t6802
  %r6804 = call i64 @rt_peek(i64 %r6803)
  store i64 %r6804, ptr %t6805
  %r6806 = load i64, ptr %t6805
  ret i64 %r6806
}
define i64 @rt_raw_string_from(i64 %a168,i64 %a169) {
entry:
  %t6807 = alloca i64
  %t6808 = alloca i64
  %t6810 = alloca i64
  %t6811 = alloca i64
  %t6816 = alloca i64
  %t6824 = alloca i64
  %t6819 = alloca i64
  %t6826 = alloca i64
  %t6828 = alloca i64
  %t6830 = alloca i64
  %t6831 = alloca i64
  %t6836 = alloca i64
  %t6844 = alloca i64
  %t6847 = alloca i64
  %t6849 = alloca i64
  %t6851 = alloca i64
  %t6854 = alloca i64
  %t6857 = alloca i64
  %t6859 = alloca i64
  %t6861 = alloca i64
  %t6864 = alloca i64
  %t6867 = alloca i64
  %t6870 = alloca i64
  %t6873 = alloca i64
  %t6879 = alloca i64
  %t6881 = alloca i64
  %t6884 = alloca i64
  %t6887 = alloca i64
  %t6839 = alloca i64
  %t6889 = alloca i64
  store i64 %a168, ptr %t6807
  store i64 %a169, ptr %t6808
  %r6809 = load i64, ptr %t6808
  store i64 %r6809, ptr %t6810
  store i64 0, ptr %t6811
  %r6812 = load i64, ptr %t6810
  %r6813 = load i64, ptr %t6811
  %r6814 = icmp slt i64 %r6812, %r6813
  %r6815 = zext i1 %r6814 to i64
  store i64 %r6815, ptr %t6816
  %r6817 = load i64, ptr %t6816
  %r6818 = icmp ne i64 %r6817, 0
  store i64 zeroinitializer, ptr %t6819
  br i1 %r6818, label %L6820, label %L6822
L6820:
  %r6823 = call i64 @rt_sv_fail()
  store i64 %r6823, ptr %t6824
  store i64 0, ptr %t6819
  br label %L6822
L6822:
  %r6825 = call i64 @rt_str_new()
  store i64 %r6825, ptr %t6826
  %r6827 = load i64, ptr %t6826
  store i64 %r6827, ptr %t6828
  %r6829 = load i64, ptr %t6808
  store i64 %r6829, ptr %t6830
  store i64 0, ptr %t6831
  %r6832 = load i64, ptr %t6830
  %r6833 = load i64, ptr %t6831
  %r6834 = icmp ne i64 %r6832, %r6833
  %r6835 = zext i1 %r6834 to i64
  store i64 %r6835, ptr %t6836
  %r6837 = load i64, ptr %t6836
  %r6838 = icmp ne i64 %r6837, 0
  store i64 zeroinitializer, ptr %t6839
  br i1 %r6838, label %L6840, label %L6842
L6840:
  %r6843 = load i64, ptr %t6828
  store i64 %r6843, ptr %t6844
  %r6845 = load i64, ptr %t6844
  %r6846 = call i64 @rt_sv_obj(i64 %r6845)
  store i64 %r6846, ptr %t6847
  %r6848 = load i64, ptr %t6847
  store i64 %r6848, ptr %t6849
  %r6850 = load i64, ptr %t6849
  store i64 %r6850, ptr %t6851
  %r6852 = load i64, ptr %t6851
  %r6853 = load i64, ptr %t6808
  store i64 %r6853, ptr %t6854
  %r6855 = load i64, ptr %t6854
  %r6856 = call i64 @rt_s_reserve(i64 %r6852,i64 %r6855)
  store i64 %r6856, ptr %t6857
  %r6858 = load i64, ptr %t6849
  store i64 %r6858, ptr %t6859
  %r6860 = load i64, ptr %t6859
  store i64 2, ptr %t6861
  %r6862 = load i64, ptr %t6861
  %r6863 = call i64 @rt_at(i64 %r6860,i64 %r6862)
  store i64 %r6863, ptr %t6864
  %r6865 = load i64, ptr %t6864
  %r6866 = call i64 @rt_peek(i64 %r6865)
  store i64 %r6866, ptr %t6867
  %r6868 = load i64, ptr %t6867
  %r6869 = load i64, ptr %t6807
  store i64 %r6869, ptr %t6870
  %r6871 = load i64, ptr %t6870
  %r6872 = load i64, ptr %t6808
  store i64 %r6872, ptr %t6873
  %r6874 = load i64, ptr %t6873
  %r6875 = load i64, ptr %t6867
  %r6876 = load i64, ptr %t6870
  %r6877 = load i64, ptr %t6873
  %r6878 = call i64 @memcpy(i64 %r6875, i64 %r6876, i64 %r6877)
  store i64 %r6878, ptr %t6879
  %r6880 = load i64, ptr %t6849
  store i64 %r6880, ptr %t6881
  %r6882 = load i64, ptr %t6881
  %r6883 = load i64, ptr %t6808
  store i64 %r6883, ptr %t6884
  %r6885 = load i64, ptr %t6884
  %r6886 = call i64 @rt_poke(i64 %r6882,i64 %r6885)
  store i64 %r6886, ptr %t6887
  store i64 0, ptr %t6839
  br label %L6842
L6842:
  %r6888 = load i64, ptr %t6828
  store i64 %r6888, ptr %t6889
  %r6890 = load i64, ptr %t6889
  ret i64 %r6890
}
define i64 @rt_fn_copy(i64 %a170) {
entry:
  %t6891 = alloca i64
  %t6893 = alloca i64
  %t6894 = alloca i64
  %t6899 = alloca i64
  %t6901 = alloca i64
  %t6907 = alloca i64
  %t6908 = alloca i64
  %t6913 = alloca i64
  %t6922 = alloca i64
  %t6917 = alloca i64
  %t6926 = alloca i64
  %t6927 = alloca i64
  %t6931 = alloca i64
  %t6934 = alloca i64
  %t6935 = alloca i64
  %t6939 = alloca i64
  %t6942 = alloca i64
  %t6943 = alloca i64
  %t6947 = alloca i64
  %t6950 = alloca i64
  %t6952 = alloca i64
  store i64 %a170, ptr %t6891
  %r6892 = load i64, ptr %t6891
  store i64 %r6892, ptr %t6893
  store i64 0, ptr %t6894
  %r6895 = load i64, ptr %t6893
  %r6896 = load i64, ptr %t6894
  %r6897 = icmp eq i64 %r6895, %r6896
  %r6898 = zext i1 %r6897 to i64
  store i64 %r6898, ptr %t6899
  %r6900 = load i64, ptr %t6899
  store i64 %r6900, ptr %t6901
  %r6902 = load i64, ptr %t6901
  %r6903 = icmp ne i64 %r6902, 0
  br i1 %r6903, label %L6905, label %L6904
L6904:
  %r6906 = load i64, ptr %t6891
  store i64 %r6906, ptr %t6907
  store i64 -1, ptr %t6908
  %r6909 = load i64, ptr %t6907
  %r6910 = load i64, ptr %t6908
  %r6911 = icmp eq i64 %r6909, %r6910
  %r6912 = zext i1 %r6911 to i64
  store i64 %r6912, ptr %t6913
  %r6914 = load i64, ptr %t6913
  store i64 %r6914, ptr %t6901
  br label %L6905
L6905:
  %r6915 = load i64, ptr %t6901
  %r6916 = icmp ne i64 %r6915, 0
  store i64 zeroinitializer, ptr %t6917
  br i1 %r6916, label %L6918, label %L6920
L6918:
  %r6921 = load i64, ptr %t6891
  store i64 %r6921, ptr %t6922
  %r6923 = load i64, ptr %t6922
  ret i64 %r6923
L6924:
  store i64 0, ptr %t6917
  br label %L6920
L6920:
  %r6925 = load i64, ptr %t6891
  store i64 %r6925, ptr %t6926
  store i64 8, ptr %t6927
  %r6928 = load i64, ptr %t6926
  %r6929 = load i64, ptr %t6927
  %r6930 = call i64 @rt_wadd(i64 %r6928, i64 %r6929, i64 7)
  store i64 %r6930, ptr %t6931
  %r6932 = load i64, ptr %t6931
  %r6933 = load i64, ptr %t6891
  store i64 %r6933, ptr %t6934
  store i64 8, ptr %t6935
  %r6936 = load i64, ptr %t6934
  %r6937 = load i64, ptr %t6935
  %r6938 = call i64 @rt_wadd(i64 %r6936, i64 %r6937, i64 7)
  store i64 %r6938, ptr %t6939
  %r6940 = load i64, ptr %t6939
  %r6941 = call i64 @rt_peek(i64 %r6940)
  store i64 %r6941, ptr %t6942
  store i64 1, ptr %t6943
  %r6944 = load i64, ptr %t6942
  %r6945 = load i64, ptr %t6943
  %r6946 = call i64 @rt_wadd(i64 %r6944, i64 %r6945, i64 7)
  store i64 %r6946, ptr %t6947
  %r6948 = load i64, ptr %t6947
  %r6949 = call i64 @rt_poke(i64 %r6932,i64 %r6948)
  store i64 %r6949, ptr %t6950
  %r6951 = load i64, ptr %t6891
  store i64 %r6951, ptr %t6952
  %r6953 = load i64, ptr %t6952
  ret i64 %r6953
}
define i64 @rt_fn_free(i64 %a171) {
entry:
  %t6954 = alloca i64
  %t6956 = alloca i64
  %t6957 = alloca i64
  %t6962 = alloca i64
  %t6964 = alloca i64
  %t6970 = alloca i64
  %t6971 = alloca i64
  %t6976 = alloca i64
  %t6984 = alloca i64
  %t6980 = alloca i64
  %t6988 = alloca i64
  %t6989 = alloca i64
  %t6993 = alloca i64
  %t6996 = alloca i64
  %t6997 = alloca i64
  %t7001 = alloca i64
  %t7003 = alloca i64
  %t7005 = alloca i64
  %t7006 = alloca i64
  %t7011 = alloca i64
  %t7019 = alloca i64
  %t7020 = alloca i64
  %t7024 = alloca i64
  %t7027 = alloca i64
  %t7030 = alloca i64
  %t7031 = alloca i64
  %t7014 = alloca i64
  %t7035 = alloca i64
  %t7036 = alloca i64
  %t7040 = alloca i64
  %t7043 = alloca i64
  %t7045 = alloca i64
  %t7047 = alloca i64
  %t7048 = alloca i64
  %t7053 = alloca i64
  %t7061 = alloca i64
  %t7064 = alloca i64
  %t7066 = alloca i64
  %t7056 = alloca i64
  %t7072 = alloca i64
  %t7075 = alloca i64
  store i64 %a171, ptr %t6954
  %r6955 = load i64, ptr %t6954
  store i64 %r6955, ptr %t6956
  store i64 0, ptr %t6957
  %r6958 = load i64, ptr %t6956
  %r6959 = load i64, ptr %t6957
  %r6960 = icmp eq i64 %r6958, %r6959
  %r6961 = zext i1 %r6960 to i64
  store i64 %r6961, ptr %t6962
  %r6963 = load i64, ptr %t6962
  store i64 %r6963, ptr %t6964
  %r6965 = load i64, ptr %t6964
  %r6966 = icmp ne i64 %r6965, 0
  br i1 %r6966, label %L6968, label %L6967
L6967:
  %r6969 = load i64, ptr %t6954
  store i64 %r6969, ptr %t6970
  store i64 -1, ptr %t6971
  %r6972 = load i64, ptr %t6970
  %r6973 = load i64, ptr %t6971
  %r6974 = icmp eq i64 %r6972, %r6973
  %r6975 = zext i1 %r6974 to i64
  store i64 %r6975, ptr %t6976
  %r6977 = load i64, ptr %t6976
  store i64 %r6977, ptr %t6964
  br label %L6968
L6968:
  %r6978 = load i64, ptr %t6964
  %r6979 = icmp ne i64 %r6978, 0
  store i64 zeroinitializer, ptr %t6980
  br i1 %r6979, label %L6981, label %L6983
L6981:
  store i64 0, ptr %t6984
  %r6985 = load i64, ptr %t6984
  ret i64 %r6985
L6986:
  store i64 0, ptr %t6980
  br label %L6983
L6983:
  %r6987 = load i64, ptr %t6954
  store i64 %r6987, ptr %t6988
  store i64 8, ptr %t6989
  %r6990 = load i64, ptr %t6988
  %r6991 = load i64, ptr %t6989
  %r6992 = call i64 @rt_wadd(i64 %r6990, i64 %r6991, i64 7)
  store i64 %r6992, ptr %t6993
  %r6994 = load i64, ptr %t6993
  %r6995 = call i64 @rt_peek(i64 %r6994)
  store i64 %r6995, ptr %t6996
  store i64 1, ptr %t6997
  %r6998 = load i64, ptr %t6996
  %r6999 = load i64, ptr %t6997
  %r7000 = call i64 @rt_wsub(i64 %r6998, i64 %r6999, i64 7)
  store i64 %r7000, ptr %t7001
  %r7002 = load i64, ptr %t7001
  store i64 %r7002, ptr %t7003
  %r7004 = load i64, ptr %t7003
  store i64 %r7004, ptr %t7005
  store i64 0, ptr %t7006
  %r7007 = load i64, ptr %t7005
  %r7008 = load i64, ptr %t7006
  %r7009 = icmp sgt i64 %r7007, %r7008
  %r7010 = zext i1 %r7009 to i64
  store i64 %r7010, ptr %t7011
  %r7012 = load i64, ptr %t7011
  %r7013 = icmp ne i64 %r7012, 0
  store i64 zeroinitializer, ptr %t7014
  br i1 %r7013, label %L7015, label %L7017
L7015:
  %r7018 = load i64, ptr %t6954
  store i64 %r7018, ptr %t7019
  store i64 8, ptr %t7020
  %r7021 = load i64, ptr %t7019
  %r7022 = load i64, ptr %t7020
  %r7023 = call i64 @rt_wadd(i64 %r7021, i64 %r7022, i64 7)
  store i64 %r7023, ptr %t7024
  %r7025 = load i64, ptr %t7024
  %r7026 = load i64, ptr %t7003
  store i64 %r7026, ptr %t7027
  %r7028 = load i64, ptr %t7027
  %r7029 = call i64 @rt_poke(i64 %r7025,i64 %r7028)
  store i64 %r7029, ptr %t7030
  store i64 0, ptr %t7031
  %r7032 = load i64, ptr %t7031
  ret i64 %r7032
L7033:
  store i64 0, ptr %t7014
  br label %L7017
L7017:
  %r7034 = load i64, ptr %t6954
  store i64 %r7034, ptr %t7035
  store i64 16, ptr %t7036
  %r7037 = load i64, ptr %t7035
  %r7038 = load i64, ptr %t7036
  %r7039 = call i64 @rt_wadd(i64 %r7037, i64 %r7038, i64 7)
  store i64 %r7039, ptr %t7040
  %r7041 = load i64, ptr %t7040
  %r7042 = call i64 @rt_peek(i64 %r7041)
  store i64 %r7042, ptr %t7043
  %r7044 = load i64, ptr %t7043
  store i64 %r7044, ptr %t7045
  %r7046 = load i64, ptr %t7045
  store i64 %r7046, ptr %t7047
  store i64 0, ptr %t7048
  %r7049 = load i64, ptr %t7047
  %r7050 = load i64, ptr %t7048
  %r7051 = icmp ne i64 %r7049, %r7050
  %r7052 = zext i1 %r7051 to i64
  store i64 %r7052, ptr %t7053
  %r7054 = load i64, ptr %t7053
  %r7055 = icmp ne i64 %r7054, 0
  store i64 zeroinitializer, ptr %t7056
  br i1 %r7055, label %L7057, label %L7059
L7057:
  %r7060 = load i64, ptr %t7045
  store i64 %r7060, ptr %t7061
  %r7062 = load i64, ptr %t7061
  %r7063 = load i64, ptr %t6954
  store i64 %r7063, ptr %t7064
  %r7065 = load i64, ptr %t7064
  store i64 0, ptr %t7066
  %r7067 = load i64, ptr %t7066
  %r7068 = load i64, ptr %t7061
  %r7069 = load i64, ptr %t7064
  %r7070 = load i64, ptr %t7066
  call void @tr_call2v(i64 %r7068, i64 %r7069, i64 %r7070)
  store i64 0, ptr %t7056
  br label %L7059
L7059:
  %r7071 = load i64, ptr %t6954
  store i64 %r7071, ptr %t7072
  %r7073 = load i64, ptr %t7072
  %r7074 = call i64 @rt_box_free(i64 %r7073)
  store i64 %r7074, ptr %t7075
  %r7076 = load i64, ptr %t7075
  ret i64 %r7076
}
define i64 @rt_set_hooks(i64 %a172,i64 %a173) {
entry:
  %t7077 = alloca i64
  %t7078 = alloca i64
  %t7079 = alloca i64
  %t7082 = alloca i64
  %t7085 = alloca i64
  %t7086 = alloca i64
  %t7089 = alloca i64
  %t7092 = alloca i64
  store i64 %a172, ptr %t7077
  store i64 %a173, ptr %t7078
  store i64 11, ptr %t7079
  %r7080 = load i64, ptr %t7079
  %r7081 = load i64, ptr %t7077
  store i64 %r7081, ptr %t7082
  %r7083 = load i64, ptr %t7082
  %r7084 = call i64 @rt_set_st(i64 %r7080,i64 %r7083)
  store i64 %r7084, ptr %t7085
  store i64 12, ptr %t7086
  %r7087 = load i64, ptr %t7086
  %r7088 = load i64, ptr %t7078
  store i64 %r7088, ptr %t7089
  %r7090 = load i64, ptr %t7089
  %r7091 = call i64 @rt_set_st(i64 %r7087,i64 %r7090)
  store i64 %r7091, ptr %t7092
  ret i64 0
}
define i64 @rt_export_enter(i64 %a174,i64 %a175) {
entry:
  %t7093 = alloca i64
  %t7094 = alloca i64
  %t7095 = alloca i64
  %t7098 = alloca i64
  %t7099 = alloca i64
  %t7104 = alloca i64
  %t7111 = alloca i64
  %t7107 = alloca i64
  %t7115 = alloca i64
  %t7118 = alloca i64
  %t7121 = alloca i64
  %t7122 = alloca i64
  store i64 %a174, ptr %t7093
  store i64 %a175, ptr %t7094
  store i64 11, ptr %t7095
  %r7096 = load i64, ptr %t7095
  %r7097 = call i64 @rt_st(i64 %r7096)
  store i64 %r7097, ptr %t7098
  store i64 0, ptr %t7099
  %r7100 = load i64, ptr %t7098
  %r7101 = load i64, ptr %t7099
  %r7102 = icmp ne i64 %r7100, %r7101
  %r7103 = zext i1 %r7102 to i64
  store i64 %r7103, ptr %t7104
  %r7105 = load i64, ptr %t7104
  %r7106 = icmp ne i64 %r7105, 0
  store i64 zeroinitializer, ptr %t7107
  br i1 %r7106, label %L7108, label %L7110
L7108:
  store i64 0, ptr %t7111
  %r7112 = load i64, ptr %t7111
  ret i64 %r7112
L7113:
  store i64 0, ptr %t7107
  br label %L7110
L7110:
  %r7114 = load i64, ptr %t7093
  store i64 %r7114, ptr %t7115
  %r7116 = load i64, ptr %t7115
  %r7117 = load i64, ptr %t7094
  store i64 %r7117, ptr %t7118
  %r7119 = load i64, ptr %t7118
  %r7120 = call i64 @rt_set_hooks(i64 %r7116,i64 %r7119)
  store i64 %r7120, ptr %t7121
  store i64 1, ptr %t7122
  %r7123 = load i64, ptr %t7122
  ret i64 %r7123
}
define i64 @rt_export_leave(i64 %a176) {
entry:
  %t7124 = alloca i64
  %t7126 = alloca i64
  %t7127 = alloca i64
  %t7132 = alloca i64
  %t7135 = alloca i64
  %t7140 = alloca i64
  %t7143 = alloca i64
  %t7144 = alloca i64
  %t7149 = alloca i64
  %t7151 = alloca i64
  %t7156 = alloca i64
  %t7159 = alloca i64
  %t7160 = alloca i64
  %t7165 = alloca i64
  %t7168 = alloca i64
  %t7173 = alloca i64
  %t7176 = alloca i64
  %t7177 = alloca i64
  %t7182 = alloca i64
  %t7191 = alloca i64
  %t7193 = alloca i64
  %t7195 = alloca i64
  %t7196 = alloca i64
  %t7201 = alloca i64
  %t7209 = alloca i64
  %t7204 = alloca i64
  %t7186 = alloca i64
  %t7212 = alloca i64
  %t7213 = alloca i64
  %t7215 = alloca i64
  %t7220 = alloca i64
  %t7221 = alloca i64
  %t7226 = alloca i64
  %t7230 = alloca i64
  %t7232 = alloca i64
  %t7235 = alloca i64
  %t7236 = alloca i64
  %t7240 = alloca i64
  store i64 %a176, ptr %t7124
  %r7125 = load i64, ptr %t7124
  store i64 %r7125, ptr %t7126
  store i64 0, ptr %t7127
  %r7128 = load i64, ptr %t7126
  %r7129 = load i64, ptr %t7127
  %r7130 = icmp eq i64 %r7128, %r7129
  %r7131 = zext i1 %r7130 to i64
  store i64 %r7131, ptr %t7132
  %r7133 = load i64, ptr %t7132
  %r7134 = icmp ne i64 %r7133, 0
  store i64 zeroinitializer, ptr %t7135
  br i1 %r7134, label %L7136, label %L7138
L7136:
  ret i64 0
L7139:
  store i64 0, ptr %t7135
  br label %L7138
L7138:
  store i64 4, ptr %t7140
  %r7141 = load i64, ptr %t7140
  %r7142 = call i64 @rt_st(i64 %r7141)
  store i64 %r7142, ptr %t7143
  store i64 0, ptr %t7144
  %r7145 = load i64, ptr %t7143
  %r7146 = load i64, ptr %t7144
  %r7147 = icmp ne i64 %r7145, %r7146
  %r7148 = zext i1 %r7147 to i64
  store i64 %r7148, ptr %t7149
  %r7150 = load i64, ptr %t7149
  store i64 %r7150, ptr %t7151
  %r7152 = load i64, ptr %t7151
  %r7153 = icmp ne i64 %r7152, 0
  br i1 %r7153, label %L7155, label %L7154
L7154:
  store i64 9, ptr %t7156
  %r7157 = load i64, ptr %t7156
  %r7158 = call i64 @rt_st(i64 %r7157)
  store i64 %r7158, ptr %t7159
  store i64 0, ptr %t7160
  %r7161 = load i64, ptr %t7159
  %r7162 = load i64, ptr %t7160
  %r7163 = icmp ne i64 %r7161, %r7162
  %r7164 = zext i1 %r7163 to i64
  store i64 %r7164, ptr %t7165
  %r7166 = load i64, ptr %t7165
  store i64 %r7166, ptr %t7151
  br label %L7155
L7155:
  %r7167 = load i64, ptr %t7151
  store i64 %r7167, ptr %t7168
  %r7169 = load i64, ptr %t7168
  %r7170 = icmp ne i64 %r7169, 0
  br i1 %r7170, label %L7172, label %L7171
L7171:
  store i64 10, ptr %t7173
  %r7174 = load i64, ptr %t7173
  %r7175 = call i64 @rt_st(i64 %r7174)
  store i64 %r7175, ptr %t7176
  store i64 0, ptr %t7177
  %r7178 = load i64, ptr %t7176
  %r7179 = load i64, ptr %t7177
  %r7180 = icmp ne i64 %r7178, %r7179
  %r7181 = zext i1 %r7180 to i64
  store i64 %r7181, ptr %t7182
  %r7183 = load i64, ptr %t7182
  store i64 %r7183, ptr %t7168
  br label %L7172
L7172:
  %r7184 = load i64, ptr %t7168
  %r7185 = icmp ne i64 %r7184, 0
  store i64 zeroinitializer, ptr %t7186
  br i1 %r7185, label %L7187, label %L7189
L7187:
  %r7190 = call i64 @tr_stats_wanted()
  store i64 %r7190, ptr %t7191
  %r7192 = load i64, ptr %t7191
  store i64 %r7192, ptr %t7193
  %r7194 = load i64, ptr %t7193
  store i64 %r7194, ptr %t7195
  store i64 0, ptr %t7196
  %r7197 = load i64, ptr %t7195
  %r7198 = load i64, ptr %t7196
  %r7199 = icmp ne i64 %r7197, %r7198
  %r7200 = zext i1 %r7199 to i64
  store i64 %r7200, ptr %t7201
  %r7202 = load i64, ptr %t7201
  %r7203 = icmp ne i64 %r7202, 0
  store i64 zeroinitializer, ptr %t7204
  br i1 %r7203, label %L7205, label %L7207
L7205:
  %r7208 = call i64 @rt_report_leak()
  store i64 %r7208, ptr %t7209
  store i64 0, ptr %t7204
  br label %L7207
L7207:
  %r7210 = load i64, ptr %t7204
  store i64 %r7210, ptr %t7186
  br label %L7189
L7189:
  %r7211 = call i64 @rt_free_tables()
  store i64 %r7211, ptr %t7212
  store i64 0, ptr %t7213
  %r7214 = load i64, ptr %t7213
  store i64 %r7214, ptr %t7215
  br label %L7216
L7216:
  %r7219 = load i64, ptr %t7215
  store i64 %r7219, ptr %t7220
  store i64 16, ptr %t7221
  %r7222 = load i64, ptr %t7220
  %r7223 = load i64, ptr %t7221
  %r7224 = icmp slt i64 %r7222, %r7223
  %r7225 = zext i1 %r7224 to i64
  store i64 %r7225, ptr %t7226
  %r7227 = load i64, ptr %t7226
  %r7228 = icmp ne i64 %r7227, 0
  br i1 %r7228, label %L7217, label %L7218
L7217:
  %r7229 = load i64, ptr %t7215
  store i64 %r7229, ptr %t7230
  %r7231 = load i64, ptr %t7230
  store i64 0, ptr %t7232
  %r7233 = load i64, ptr %t7232
  %r7234 = call i64 @rt_set_st(i64 %r7231,i64 %r7233)
  store i64 %r7234, ptr %t7235
  store i64 1, ptr %t7236
  %r7237 = load i64, ptr %t7215
  %r7238 = load i64, ptr %t7236
  %r7239 = call i64 @rt_wadd(i64 %r7237, i64 %r7238, i64 7)
  store i64 %r7239, ptr %t7240
  %r7241 = load i64, ptr %t7240
  store i64 %r7241, ptr %t7215
  br label %L7216
L7218:
  ret i64 0
}
define i64 @rt_runtime_init() {
entry:
  %t7243 = alloca i64
  %t7245 = alloca i64
  %t7247 = alloca i64
  %t7248 = alloca i64
  %t7253 = alloca i64
  %t7260 = alloca i64
  %t7262 = alloca i64
  %t7265 = alloca i64
  %t7266 = alloca i64
  %t7268 = alloca i64
  %t7271 = alloca i64
  %t7256 = alloca i64
  %r7242 = call i64 @tr_stats_wanted()
  store i64 %r7242, ptr %t7243
  %r7244 = load i64, ptr %t7243
  store i64 %r7244, ptr %t7245
  %r7246 = load i64, ptr %t7245
  store i64 %r7246, ptr %t7247
  store i64 0, ptr %t7248
  %r7249 = load i64, ptr %t7247
  %r7250 = load i64, ptr %t7248
  %r7251 = icmp ne i64 %r7249, %r7250
  %r7252 = zext i1 %r7251 to i64
  store i64 %r7252, ptr %t7253
  %r7254 = load i64, ptr %t7253
  %r7255 = icmp ne i64 %r7254, 0
  store i64 zeroinitializer, ptr %t7256
  br i1 %r7255, label %L7257, label %L7259
L7257:
  store i64 13, ptr %t7260
  %r7261 = load i64, ptr %t7260
  store i64 1, ptr %t7262
  %r7263 = load i64, ptr %t7262
  %r7264 = call i64 @rt_set_st(i64 %r7261,i64 %r7263)
  store i64 %r7264, ptr %t7265
  store i64 3, ptr %t7266
  %r7267 = load i64, ptr %t7266
  store i64 1, ptr %t7268
  %r7269 = load i64, ptr %t7268
  %r7270 = call i64 @rt_set_shared(i64 %r7267,i64 %r7269)
  store i64 %r7270, ptr %t7271
  call void @tr_at_exit()
  store i64 0, ptr %t7256
  br label %L7259
L7259:
  %r7272 = load i64, ptr %t7256
  ret i64 %r7272
}
define i64 @rt_set_stats(i64 %a177) {
entry:
  %t7273 = alloca i64
  %t7274 = alloca i64
  %t7277 = alloca i64
  %t7280 = alloca i64
  store i64 %a177, ptr %t7273
  store i64 13, ptr %t7274
  %r7275 = load i64, ptr %t7274
  %r7276 = load i64, ptr %t7273
  store i64 %r7276, ptr %t7277
  %r7278 = load i64, ptr %t7277
  %r7279 = call i64 @rt_set_st(i64 %r7275,i64 %r7278)
  store i64 %r7279, ptr %t7280
  ret i64 0
}
define i64 @rt_runtime_finish() {
entry:
  %t7281 = alloca i64
  %t7284 = alloca i64
  %t7285 = alloca i64
  %t7290 = alloca i64
  %t7293 = alloca i64
  %t7299 = alloca i64
  %t7300 = alloca i64
  %t7303 = alloca i64
  %t7306 = alloca i64
  %t7308 = alloca i64
  %t7309 = alloca i64
  %t7312 = alloca i64
  %t7315 = alloca i64
  %t7317 = alloca i64
  %t7318 = alloca i64
  %t7321 = alloca i64
  %t7324 = alloca i64
  %t7326 = alloca i64
  %t7327 = alloca i64
  %t7330 = alloca i64
  %t7333 = alloca i64
  %t7335 = alloca i64
  %t7336 = alloca i64
  %t7339 = alloca i64
  %t7342 = alloca i64
  %t7343 = alloca i64
  %t7346 = alloca i64
  store i64 13, ptr %t7281
  %r7282 = load i64, ptr %t7281
  %r7283 = call i64 @rt_st(i64 %r7282)
  store i64 %r7283, ptr %t7284
  store i64 0, ptr %t7285
  %r7286 = load i64, ptr %t7284
  %r7287 = load i64, ptr %t7285
  %r7288 = icmp eq i64 %r7286, %r7287
  %r7289 = zext i1 %r7288 to i64
  store i64 %r7289, ptr %t7290
  %r7291 = load i64, ptr %t7290
  %r7292 = icmp ne i64 %r7291, 0
  store i64 zeroinitializer, ptr %t7293
  br i1 %r7292, label %L7294, label %L7296
L7294:
  ret i64 0
L7297:
  store i64 0, ptr %t7293
  br label %L7296
L7296:
  %r7298 = call i64 @rt_m_stats_a()
  store i64 %r7298, ptr %t7299
  store i64 4, ptr %t7300
  %r7301 = load i64, ptr %t7300
  %r7302 = call i64 @rt_st(i64 %r7301)
  store i64 %r7302, ptr %t7303
  %r7304 = load i64, ptr %t7303
  %r7305 = call i64 @rt_err_int(i64 %r7304)
  store i64 %r7305, ptr %t7306
  %r7307 = call i64 @rt_m_stats_b()
  store i64 %r7307, ptr %t7308
  store i64 9, ptr %t7309
  %r7310 = load i64, ptr %t7309
  %r7311 = call i64 @rt_st(i64 %r7310)
  store i64 %r7311, ptr %t7312
  %r7313 = load i64, ptr %t7312
  %r7314 = call i64 @rt_err_int(i64 %r7313)
  store i64 %r7314, ptr %t7315
  %r7316 = call i64 @rt_m_stats_c()
  store i64 %r7316, ptr %t7317
  store i64 10, ptr %t7318
  %r7319 = load i64, ptr %t7318
  %r7320 = call i64 @rt_st(i64 %r7319)
  store i64 %r7320, ptr %t7321
  %r7322 = load i64, ptr %t7321
  %r7323 = call i64 @rt_err_int(i64 %r7322)
  store i64 %r7323, ptr %t7324
  %r7325 = call i64 @rt_m_stats_d()
  store i64 %r7325, ptr %t7326
  store i64 1, ptr %t7327
  %r7328 = load i64, ptr %t7327
  %r7329 = call i64 @rt_st(i64 %r7328)
  store i64 %r7329, ptr %t7330
  %r7331 = load i64, ptr %t7330
  %r7332 = call i64 @rt_err_int(i64 %r7331)
  store i64 %r7332, ptr %t7333
  %r7334 = call i64 @rt_m_stats_b()
  store i64 %r7334, ptr %t7335
  store i64 6, ptr %t7336
  %r7337 = load i64, ptr %t7336
  %r7338 = call i64 @rt_st(i64 %r7337)
  store i64 %r7338, ptr %t7339
  %r7340 = load i64, ptr %t7339
  %r7341 = call i64 @rt_err_int(i64 %r7340)
  store i64 %r7341, ptr %t7342
  store i64 10, ptr %t7343
  %r7344 = load i64, ptr %t7343
  %r7345 = call i64 @rt_err(i64 %r7344)
  store i64 %r7345, ptr %t7346
  ret i64 0
}
define i64 @rt_m_task_args() {
entry:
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
  %t7391 = alloca i64
  %t7394 = alloca i64
  %t7395 = alloca i64
  %t7398 = alloca i64
  %t7399 = alloca i64
  %t7402 = alloca i64
  %t7403 = alloca i64
  %t7406 = alloca i64
  %t7407 = alloca i64
  %t7410 = alloca i64
  %t7411 = alloca i64
  %t7414 = alloca i64
  %t7415 = alloca i64
  %t7418 = alloca i64
  %t7419 = alloca i64
  %t7422 = alloca i64
  %t7423 = alloca i64
  %t7426 = alloca i64
  %t7427 = alloca i64
  %t7430 = alloca i64
  %t7431 = alloca i64
  %t7434 = alloca i64
  %t7435 = alloca i64
  %t7438 = alloca i64
  %t7439 = alloca i64
  %t7442 = alloca i64
  %t7443 = alloca i64
  %t7446 = alloca i64
  %t7447 = alloca i64
  %t7450 = alloca i64
  %t7451 = alloca i64
  %t7454 = alloca i64
  store i64 105, ptr %t7347
  %r7348 = load i64, ptr %t7347
  %r7349 = call i64 @rt_err(i64 %r7348)
  store i64 %r7349, ptr %t7350
  store i64 110, ptr %t7351
  %r7352 = load i64, ptr %t7351
  %r7353 = call i64 @rt_err(i64 %r7352)
  store i64 %r7353, ptr %t7354
  store i64 118, ptr %t7355
  %r7356 = load i64, ptr %t7355
  %r7357 = call i64 @rt_err(i64 %r7356)
  store i64 %r7357, ptr %t7358
  store i64 97, ptr %t7359
  %r7360 = load i64, ptr %t7359
  %r7361 = call i64 @rt_err(i64 %r7360)
  store i64 %r7361, ptr %t7362
  store i64 108, ptr %t7363
  %r7364 = load i64, ptr %t7363
  %r7365 = call i64 @rt_err(i64 %r7364)
  store i64 %r7365, ptr %t7366
  store i64 105, ptr %t7367
  %r7368 = load i64, ptr %t7367
  %r7369 = call i64 @rt_err(i64 %r7368)
  store i64 %r7369, ptr %t7370
  store i64 100, ptr %t7371
  %r7372 = load i64, ptr %t7371
  %r7373 = call i64 @rt_err(i64 %r7372)
  store i64 %r7373, ptr %t7374
  store i64 32, ptr %t7375
  %r7376 = load i64, ptr %t7375
  %r7377 = call i64 @rt_err(i64 %r7376)
  store i64 %r7377, ptr %t7378
  store i64 116, ptr %t7379
  %r7380 = load i64, ptr %t7379
  %r7381 = call i64 @rt_err(i64 %r7380)
  store i64 %r7381, ptr %t7382
  store i64 97, ptr %t7383
  %r7384 = load i64, ptr %t7383
  %r7385 = call i64 @rt_err(i64 %r7384)
  store i64 %r7385, ptr %t7386
  store i64 115, ptr %t7387
  %r7388 = load i64, ptr %t7387
  %r7389 = call i64 @rt_err(i64 %r7388)
  store i64 %r7389, ptr %t7390
  store i64 107, ptr %t7391
  %r7392 = load i64, ptr %t7391
  %r7393 = call i64 @rt_err(i64 %r7392)
  store i64 %r7393, ptr %t7394
  store i64 32, ptr %t7395
  %r7396 = load i64, ptr %t7395
  %r7397 = call i64 @rt_err(i64 %r7396)
  store i64 %r7397, ptr %t7398
  store i64 97, ptr %t7399
  %r7400 = load i64, ptr %t7399
  %r7401 = call i64 @rt_err(i64 %r7400)
  store i64 %r7401, ptr %t7402
  store i64 114, ptr %t7403
  %r7404 = load i64, ptr %t7403
  %r7405 = call i64 @rt_err(i64 %r7404)
  store i64 %r7405, ptr %t7406
  store i64 103, ptr %t7407
  %r7408 = load i64, ptr %t7407
  %r7409 = call i64 @rt_err(i64 %r7408)
  store i64 %r7409, ptr %t7410
  store i64 117, ptr %t7411
  %r7412 = load i64, ptr %t7411
  %r7413 = call i64 @rt_err(i64 %r7412)
  store i64 %r7413, ptr %t7414
  store i64 109, ptr %t7415
  %r7416 = load i64, ptr %t7415
  %r7417 = call i64 @rt_err(i64 %r7416)
  store i64 %r7417, ptr %t7418
  store i64 101, ptr %t7419
  %r7420 = load i64, ptr %t7419
  %r7421 = call i64 @rt_err(i64 %r7420)
  store i64 %r7421, ptr %t7422
  store i64 110, ptr %t7423
  %r7424 = load i64, ptr %t7423
  %r7425 = call i64 @rt_err(i64 %r7424)
  store i64 %r7425, ptr %t7426
  store i64 116, ptr %t7427
  %r7428 = load i64, ptr %t7427
  %r7429 = call i64 @rt_err(i64 %r7428)
  store i64 %r7429, ptr %t7430
  store i64 32, ptr %t7431
  %r7432 = load i64, ptr %t7431
  %r7433 = call i64 @rt_err(i64 %r7432)
  store i64 %r7433, ptr %t7434
  store i64 97, ptr %t7435
  %r7436 = load i64, ptr %t7435
  %r7437 = call i64 @rt_err(i64 %r7436)
  store i64 %r7437, ptr %t7438
  store i64 114, ptr %t7439
  %r7440 = load i64, ptr %t7439
  %r7441 = call i64 @rt_err(i64 %r7440)
  store i64 %r7441, ptr %t7442
  store i64 114, ptr %t7443
  %r7444 = load i64, ptr %t7443
  %r7445 = call i64 @rt_err(i64 %r7444)
  store i64 %r7445, ptr %t7446
  store i64 97, ptr %t7447
  %r7448 = load i64, ptr %t7447
  %r7449 = call i64 @rt_err(i64 %r7448)
  store i64 %r7449, ptr %t7450
  store i64 121, ptr %t7451
  %r7452 = load i64, ptr %t7451
  %r7453 = call i64 @rt_err(i64 %r7452)
  store i64 %r7453, ptr %t7454
  ret i64 0
}
define i64 @rt_m_task_alloc() {
entry:
  %t7455 = alloca i64
  %t7458 = alloca i64
  %t7459 = alloca i64
  %t7462 = alloca i64
  %t7463 = alloca i64
  %t7466 = alloca i64
  %t7467 = alloca i64
  %t7470 = alloca i64
  %t7471 = alloca i64
  %t7474 = alloca i64
  %t7475 = alloca i64
  %t7478 = alloca i64
  %t7479 = alloca i64
  %t7482 = alloca i64
  %t7483 = alloca i64
  %t7486 = alloca i64
  %t7487 = alloca i64
  %t7490 = alloca i64
  %t7491 = alloca i64
  %t7494 = alloca i64
  %t7495 = alloca i64
  %t7498 = alloca i64
  %t7499 = alloca i64
  %t7502 = alloca i64
  %t7503 = alloca i64
  %t7506 = alloca i64
  %t7507 = alloca i64
  %t7510 = alloca i64
  %t7511 = alloca i64
  %t7514 = alloca i64
  %t7515 = alloca i64
  %t7518 = alloca i64
  %t7519 = alloca i64
  %t7522 = alloca i64
  %t7523 = alloca i64
  %t7526 = alloca i64
  %t7527 = alloca i64
  %t7530 = alloca i64
  %t7531 = alloca i64
  %t7534 = alloca i64
  %t7535 = alloca i64
  %t7538 = alloca i64
  %t7539 = alloca i64
  %t7542 = alloca i64
  store i64 116, ptr %t7455
  %r7456 = load i64, ptr %t7455
  %r7457 = call i64 @rt_err(i64 %r7456)
  store i64 %r7457, ptr %t7458
  store i64 97, ptr %t7459
  %r7460 = load i64, ptr %t7459
  %r7461 = call i64 @rt_err(i64 %r7460)
  store i64 %r7461, ptr %t7462
  store i64 115, ptr %t7463
  %r7464 = load i64, ptr %t7463
  %r7465 = call i64 @rt_err(i64 %r7464)
  store i64 %r7465, ptr %t7466
  store i64 107, ptr %t7467
  %r7468 = load i64, ptr %t7467
  %r7469 = call i64 @rt_err(i64 %r7468)
  store i64 %r7469, ptr %t7470
  store i64 32, ptr %t7471
  %r7472 = load i64, ptr %t7471
  %r7473 = call i64 @rt_err(i64 %r7472)
  store i64 %r7473, ptr %t7474
  store i64 97, ptr %t7475
  %r7476 = load i64, ptr %t7475
  %r7477 = call i64 @rt_err(i64 %r7476)
  store i64 %r7477, ptr %t7478
  store i64 108, ptr %t7479
  %r7480 = load i64, ptr %t7479
  %r7481 = call i64 @rt_err(i64 %r7480)
  store i64 %r7481, ptr %t7482
  store i64 108, ptr %t7483
  %r7484 = load i64, ptr %t7483
  %r7485 = call i64 @rt_err(i64 %r7484)
  store i64 %r7485, ptr %t7486
  store i64 111, ptr %t7487
  %r7488 = load i64, ptr %t7487
  %r7489 = call i64 @rt_err(i64 %r7488)
  store i64 %r7489, ptr %t7490
  store i64 99, ptr %t7491
  %r7492 = load i64, ptr %t7491
  %r7493 = call i64 @rt_err(i64 %r7492)
  store i64 %r7493, ptr %t7494
  store i64 97, ptr %t7495
  %r7496 = load i64, ptr %t7495
  %r7497 = call i64 @rt_err(i64 %r7496)
  store i64 %r7497, ptr %t7498
  store i64 116, ptr %t7499
  %r7500 = load i64, ptr %t7499
  %r7501 = call i64 @rt_err(i64 %r7500)
  store i64 %r7501, ptr %t7502
  store i64 105, ptr %t7503
  %r7504 = load i64, ptr %t7503
  %r7505 = call i64 @rt_err(i64 %r7504)
  store i64 %r7505, ptr %t7506
  store i64 111, ptr %t7507
  %r7508 = load i64, ptr %t7507
  %r7509 = call i64 @rt_err(i64 %r7508)
  store i64 %r7509, ptr %t7510
  store i64 110, ptr %t7511
  %r7512 = load i64, ptr %t7511
  %r7513 = call i64 @rt_err(i64 %r7512)
  store i64 %r7513, ptr %t7514
  store i64 32, ptr %t7515
  %r7516 = load i64, ptr %t7515
  %r7517 = call i64 @rt_err(i64 %r7516)
  store i64 %r7517, ptr %t7518
  store i64 102, ptr %t7519
  %r7520 = load i64, ptr %t7519
  %r7521 = call i64 @rt_err(i64 %r7520)
  store i64 %r7521, ptr %t7522
  store i64 97, ptr %t7523
  %r7524 = load i64, ptr %t7523
  %r7525 = call i64 @rt_err(i64 %r7524)
  store i64 %r7525, ptr %t7526
  store i64 105, ptr %t7527
  %r7528 = load i64, ptr %t7527
  %r7529 = call i64 @rt_err(i64 %r7528)
  store i64 %r7529, ptr %t7530
  store i64 108, ptr %t7531
  %r7532 = load i64, ptr %t7531
  %r7533 = call i64 @rt_err(i64 %r7532)
  store i64 %r7533, ptr %t7534
  store i64 101, ptr %t7535
  %r7536 = load i64, ptr %t7535
  %r7537 = call i64 @rt_err(i64 %r7536)
  store i64 %r7537, ptr %t7538
  store i64 100, ptr %t7539
  %r7540 = load i64, ptr %t7539
  %r7541 = call i64 @rt_err(i64 %r7540)
  store i64 %r7541, ptr %t7542
  ret i64 0
}
define i64 @rt_m_task_input() {
entry:
  %t7543 = alloca i64
  %t7546 = alloca i64
  %t7547 = alloca i64
  %t7550 = alloca i64
  %t7551 = alloca i64
  %t7554 = alloca i64
  %t7555 = alloca i64
  %t7558 = alloca i64
  %t7559 = alloca i64
  %t7562 = alloca i64
  %t7563 = alloca i64
  %t7566 = alloca i64
  %t7567 = alloca i64
  %t7570 = alloca i64
  %t7571 = alloca i64
  %t7574 = alloca i64
  %t7575 = alloca i64
  %t7578 = alloca i64
  %t7579 = alloca i64
  %t7582 = alloca i64
  %t7583 = alloca i64
  %t7586 = alloca i64
  %t7587 = alloca i64
  %t7590 = alloca i64
  %t7591 = alloca i64
  %t7594 = alloca i64
  %t7595 = alloca i64
  %t7598 = alloca i64
  %t7599 = alloca i64
  %t7602 = alloca i64
  %t7603 = alloca i64
  %t7606 = alloca i64
  %t7607 = alloca i64
  %t7610 = alloca i64
  %t7611 = alloca i64
  %t7614 = alloca i64
  %t7615 = alloca i64
  %t7618 = alloca i64
  %t7619 = alloca i64
  %t7622 = alloca i64
  %t7623 = alloca i64
  %t7626 = alloca i64
  %t7627 = alloca i64
  %t7630 = alloca i64
  %t7631 = alloca i64
  %t7634 = alloca i64
  %t7635 = alloca i64
  %t7638 = alloca i64
  %t7639 = alloca i64
  %t7642 = alloca i64
  %t7643 = alloca i64
  %t7646 = alloca i64
  %t7647 = alloca i64
  %t7650 = alloca i64
  %t7651 = alloca i64
  %t7654 = alloca i64
  %t7655 = alloca i64
  %t7658 = alloca i64
  %t7659 = alloca i64
  %t7662 = alloca i64
  %t7663 = alloca i64
  %t7666 = alloca i64
  store i64 116, ptr %t7543
  %r7544 = load i64, ptr %t7543
  %r7545 = call i64 @rt_err(i64 %r7544)
  store i64 %r7545, ptr %t7546
  store i64 97, ptr %t7547
  %r7548 = load i64, ptr %t7547
  %r7549 = call i64 @rt_err(i64 %r7548)
  store i64 %r7549, ptr %t7550
  store i64 115, ptr %t7551
  %r7552 = load i64, ptr %t7551
  %r7553 = call i64 @rt_err(i64 %r7552)
  store i64 %r7553, ptr %t7554
  store i64 107, ptr %t7555
  %r7556 = load i64, ptr %t7555
  %r7557 = call i64 @rt_err(i64 %r7556)
  store i64 %r7557, ptr %t7558
  store i64 32, ptr %t7559
  %r7560 = load i64, ptr %t7559
  %r7561 = call i64 @rt_err(i64 %r7560)
  store i64 %r7561, ptr %t7562
  store i64 97, ptr %t7563
  %r7564 = load i64, ptr %t7563
  %r7565 = call i64 @rt_err(i64 %r7564)
  store i64 %r7565, ptr %t7566
  store i64 114, ptr %t7567
  %r7568 = load i64, ptr %t7567
  %r7569 = call i64 @rt_err(i64 %r7568)
  store i64 %r7569, ptr %t7570
  store i64 103, ptr %t7571
  %r7572 = load i64, ptr %t7571
  %r7573 = call i64 @rt_err(i64 %r7572)
  store i64 %r7573, ptr %t7574
  store i64 117, ptr %t7575
  %r7576 = load i64, ptr %t7575
  %r7577 = call i64 @rt_err(i64 %r7576)
  store i64 %r7577, ptr %t7578
  store i64 109, ptr %t7579
  %r7580 = load i64, ptr %t7579
  %r7581 = call i64 @rt_err(i64 %r7580)
  store i64 %r7581, ptr %t7582
  store i64 101, ptr %t7583
  %r7584 = load i64, ptr %t7583
  %r7585 = call i64 @rt_err(i64 %r7584)
  store i64 %r7585, ptr %t7586
  store i64 110, ptr %t7587
  %r7588 = load i64, ptr %t7587
  %r7589 = call i64 @rt_err(i64 %r7588)
  store i64 %r7589, ptr %t7590
  store i64 116, ptr %t7591
  %r7592 = load i64, ptr %t7591
  %r7593 = call i64 @rt_err(i64 %r7592)
  store i64 %r7593, ptr %t7594
  store i64 32, ptr %t7595
  %r7596 = load i64, ptr %t7595
  %r7597 = call i64 @rt_err(i64 %r7596)
  store i64 %r7597, ptr %t7598
  store i64 97, ptr %t7599
  %r7600 = load i64, ptr %t7599
  %r7601 = call i64 @rt_err(i64 %r7600)
  store i64 %r7601, ptr %t7602
  store i64 108, ptr %t7603
  %r7604 = load i64, ptr %t7603
  %r7605 = call i64 @rt_err(i64 %r7604)
  store i64 %r7605, ptr %t7606
  store i64 108, ptr %t7607
  %r7608 = load i64, ptr %t7607
  %r7609 = call i64 @rt_err(i64 %r7608)
  store i64 %r7609, ptr %t7610
  store i64 111, ptr %t7611
  %r7612 = load i64, ptr %t7611
  %r7613 = call i64 @rt_err(i64 %r7612)
  store i64 %r7613, ptr %t7614
  store i64 99, ptr %t7615
  %r7616 = load i64, ptr %t7615
  %r7617 = call i64 @rt_err(i64 %r7616)
  store i64 %r7617, ptr %t7618
  store i64 97, ptr %t7619
  %r7620 = load i64, ptr %t7619
  %r7621 = call i64 @rt_err(i64 %r7620)
  store i64 %r7621, ptr %t7622
  store i64 116, ptr %t7623
  %r7624 = load i64, ptr %t7623
  %r7625 = call i64 @rt_err(i64 %r7624)
  store i64 %r7625, ptr %t7626
  store i64 105, ptr %t7627
  %r7628 = load i64, ptr %t7627
  %r7629 = call i64 @rt_err(i64 %r7628)
  store i64 %r7629, ptr %t7630
  store i64 111, ptr %t7631
  %r7632 = load i64, ptr %t7631
  %r7633 = call i64 @rt_err(i64 %r7632)
  store i64 %r7633, ptr %t7634
  store i64 110, ptr %t7635
  %r7636 = load i64, ptr %t7635
  %r7637 = call i64 @rt_err(i64 %r7636)
  store i64 %r7637, ptr %t7638
  store i64 32, ptr %t7639
  %r7640 = load i64, ptr %t7639
  %r7641 = call i64 @rt_err(i64 %r7640)
  store i64 %r7641, ptr %t7642
  store i64 102, ptr %t7643
  %r7644 = load i64, ptr %t7643
  %r7645 = call i64 @rt_err(i64 %r7644)
  store i64 %r7645, ptr %t7646
  store i64 97, ptr %t7647
  %r7648 = load i64, ptr %t7647
  %r7649 = call i64 @rt_err(i64 %r7648)
  store i64 %r7649, ptr %t7650
  store i64 105, ptr %t7651
  %r7652 = load i64, ptr %t7651
  %r7653 = call i64 @rt_err(i64 %r7652)
  store i64 %r7653, ptr %t7654
  store i64 108, ptr %t7655
  %r7656 = load i64, ptr %t7655
  %r7657 = call i64 @rt_err(i64 %r7656)
  store i64 %r7657, ptr %t7658
  store i64 101, ptr %t7659
  %r7660 = load i64, ptr %t7659
  %r7661 = call i64 @rt_err(i64 %r7660)
  store i64 %r7661, ptr %t7662
  store i64 100, ptr %t7663
  %r7664 = load i64, ptr %t7663
  %r7665 = call i64 @rt_err(i64 %r7664)
  store i64 %r7665, ptr %t7666
  ret i64 0
}
define i64 @rt_m_task_start() {
entry:
  %t7667 = alloca i64
  %t7670 = alloca i64
  %t7671 = alloca i64
  %t7674 = alloca i64
  %t7675 = alloca i64
  %t7678 = alloca i64
  %t7679 = alloca i64
  %t7682 = alloca i64
  %t7683 = alloca i64
  %t7686 = alloca i64
  %t7687 = alloca i64
  %t7690 = alloca i64
  %t7691 = alloca i64
  %t7694 = alloca i64
  %t7695 = alloca i64
  %t7698 = alloca i64
  %t7699 = alloca i64
  %t7702 = alloca i64
  %t7703 = alloca i64
  %t7706 = alloca i64
  %t7707 = alloca i64
  %t7710 = alloca i64
  %t7711 = alloca i64
  %t7714 = alloca i64
  %t7715 = alloca i64
  %t7718 = alloca i64
  %t7719 = alloca i64
  %t7722 = alloca i64
  %t7723 = alloca i64
  %t7726 = alloca i64
  %t7727 = alloca i64
  %t7730 = alloca i64
  %t7731 = alloca i64
  %t7734 = alloca i64
  %t7735 = alloca i64
  %t7738 = alloca i64
  %t7739 = alloca i64
  %t7742 = alloca i64
  %t7743 = alloca i64
  %t7746 = alloca i64
  %t7747 = alloca i64
  %t7750 = alloca i64
  %t7751 = alloca i64
  %t7754 = alloca i64
  store i64 119, ptr %t7667
  %r7668 = load i64, ptr %t7667
  %r7669 = call i64 @rt_err(i64 %r7668)
  store i64 %r7669, ptr %t7670
  store i64 111, ptr %t7671
  %r7672 = load i64, ptr %t7671
  %r7673 = call i64 @rt_err(i64 %r7672)
  store i64 %r7673, ptr %t7674
  store i64 114, ptr %t7675
  %r7676 = load i64, ptr %t7675
  %r7677 = call i64 @rt_err(i64 %r7676)
  store i64 %r7677, ptr %t7678
  store i64 107, ptr %t7679
  %r7680 = load i64, ptr %t7679
  %r7681 = call i64 @rt_err(i64 %r7680)
  store i64 %r7681, ptr %t7682
  store i64 101, ptr %t7683
  %r7684 = load i64, ptr %t7683
  %r7685 = call i64 @rt_err(i64 %r7684)
  store i64 %r7685, ptr %t7686
  store i64 114, ptr %t7687
  %r7688 = load i64, ptr %t7687
  %r7689 = call i64 @rt_err(i64 %r7688)
  store i64 %r7689, ptr %t7690
  store i64 32, ptr %t7691
  %r7692 = load i64, ptr %t7691
  %r7693 = call i64 @rt_err(i64 %r7692)
  store i64 %r7693, ptr %t7694
  store i64 99, ptr %t7695
  %r7696 = load i64, ptr %t7695
  %r7697 = call i64 @rt_err(i64 %r7696)
  store i64 %r7697, ptr %t7698
  store i64 114, ptr %t7699
  %r7700 = load i64, ptr %t7699
  %r7701 = call i64 @rt_err(i64 %r7700)
  store i64 %r7701, ptr %t7702
  store i64 101, ptr %t7703
  %r7704 = load i64, ptr %t7703
  %r7705 = call i64 @rt_err(i64 %r7704)
  store i64 %r7705, ptr %t7706
  store i64 97, ptr %t7707
  %r7708 = load i64, ptr %t7707
  %r7709 = call i64 @rt_err(i64 %r7708)
  store i64 %r7709, ptr %t7710
  store i64 116, ptr %t7711
  %r7712 = load i64, ptr %t7711
  %r7713 = call i64 @rt_err(i64 %r7712)
  store i64 %r7713, ptr %t7714
  store i64 105, ptr %t7715
  %r7716 = load i64, ptr %t7715
  %r7717 = call i64 @rt_err(i64 %r7716)
  store i64 %r7717, ptr %t7718
  store i64 111, ptr %t7719
  %r7720 = load i64, ptr %t7719
  %r7721 = call i64 @rt_err(i64 %r7720)
  store i64 %r7721, ptr %t7722
  store i64 110, ptr %t7723
  %r7724 = load i64, ptr %t7723
  %r7725 = call i64 @rt_err(i64 %r7724)
  store i64 %r7725, ptr %t7726
  store i64 32, ptr %t7727
  %r7728 = load i64, ptr %t7727
  %r7729 = call i64 @rt_err(i64 %r7728)
  store i64 %r7729, ptr %t7730
  store i64 102, ptr %t7731
  %r7732 = load i64, ptr %t7731
  %r7733 = call i64 @rt_err(i64 %r7732)
  store i64 %r7733, ptr %t7734
  store i64 97, ptr %t7735
  %r7736 = load i64, ptr %t7735
  %r7737 = call i64 @rt_err(i64 %r7736)
  store i64 %r7737, ptr %t7738
  store i64 105, ptr %t7739
  %r7740 = load i64, ptr %t7739
  %r7741 = call i64 @rt_err(i64 %r7740)
  store i64 %r7741, ptr %t7742
  store i64 108, ptr %t7743
  %r7744 = load i64, ptr %t7743
  %r7745 = call i64 @rt_err(i64 %r7744)
  store i64 %r7745, ptr %t7746
  store i64 101, ptr %t7747
  %r7748 = load i64, ptr %t7747
  %r7749 = call i64 @rt_err(i64 %r7748)
  store i64 %r7749, ptr %t7750
  store i64 100, ptr %t7751
  %r7752 = load i64, ptr %t7751
  %r7753 = call i64 @rt_err(i64 %r7752)
  store i64 %r7753, ptr %t7754
  ret i64 0
}
define i64 @rt_m_task_join() {
entry:
  %t7755 = alloca i64
  %t7758 = alloca i64
  %t7759 = alloca i64
  %t7762 = alloca i64
  %t7763 = alloca i64
  %t7766 = alloca i64
  %t7767 = alloca i64
  %t7770 = alloca i64
  %t7771 = alloca i64
  %t7774 = alloca i64
  %t7775 = alloca i64
  %t7778 = alloca i64
  %t7779 = alloca i64
  %t7782 = alloca i64
  %t7783 = alloca i64
  %t7786 = alloca i64
  %t7787 = alloca i64
  %t7790 = alloca i64
  %t7791 = alloca i64
  %t7794 = alloca i64
  %t7795 = alloca i64
  %t7798 = alloca i64
  store i64 106, ptr %t7755
  %r7756 = load i64, ptr %t7755
  %r7757 = call i64 @rt_err(i64 %r7756)
  store i64 %r7757, ptr %t7758
  store i64 111, ptr %t7759
  %r7760 = load i64, ptr %t7759
  %r7761 = call i64 @rt_err(i64 %r7760)
  store i64 %r7761, ptr %t7762
  store i64 105, ptr %t7763
  %r7764 = load i64, ptr %t7763
  %r7765 = call i64 @rt_err(i64 %r7764)
  store i64 %r7765, ptr %t7766
  store i64 110, ptr %t7767
  %r7768 = load i64, ptr %t7767
  %r7769 = call i64 @rt_err(i64 %r7768)
  store i64 %r7769, ptr %t7770
  store i64 32, ptr %t7771
  %r7772 = load i64, ptr %t7771
  %r7773 = call i64 @rt_err(i64 %r7772)
  store i64 %r7773, ptr %t7774
  store i64 102, ptr %t7775
  %r7776 = load i64, ptr %t7775
  %r7777 = call i64 @rt_err(i64 %r7776)
  store i64 %r7777, ptr %t7778
  store i64 97, ptr %t7779
  %r7780 = load i64, ptr %t7779
  %r7781 = call i64 @rt_err(i64 %r7780)
  store i64 %r7781, ptr %t7782
  store i64 105, ptr %t7783
  %r7784 = load i64, ptr %t7783
  %r7785 = call i64 @rt_err(i64 %r7784)
  store i64 %r7785, ptr %t7786
  store i64 108, ptr %t7787
  %r7788 = load i64, ptr %t7787
  %r7789 = call i64 @rt_err(i64 %r7788)
  store i64 %r7789, ptr %t7790
  store i64 101, ptr %t7791
  %r7792 = load i64, ptr %t7791
  %r7793 = call i64 @rt_err(i64 %r7792)
  store i64 %r7793, ptr %t7794
  store i64 100, ptr %t7795
  %r7796 = load i64, ptr %t7795
  %r7797 = call i64 @rt_err(i64 %r7796)
  store i64 %r7797, ptr %t7798
  ret i64 0
}
define i64 @rt_m_sig_alloc() {
entry:
  %t7799 = alloca i64
  %t7802 = alloca i64
  %t7803 = alloca i64
  %t7806 = alloca i64
  %t7807 = alloca i64
  %t7810 = alloca i64
  %t7811 = alloca i64
  %t7814 = alloca i64
  %t7815 = alloca i64
  %t7818 = alloca i64
  %t7819 = alloca i64
  %t7822 = alloca i64
  %t7823 = alloca i64
  %t7826 = alloca i64
  %t7827 = alloca i64
  %t7830 = alloca i64
  %t7831 = alloca i64
  %t7834 = alloca i64
  %t7835 = alloca i64
  %t7838 = alloca i64
  %t7839 = alloca i64
  %t7842 = alloca i64
  %t7843 = alloca i64
  %t7846 = alloca i64
  %t7847 = alloca i64
  %t7850 = alloca i64
  %t7851 = alloca i64
  %t7854 = alloca i64
  %t7855 = alloca i64
  %t7858 = alloca i64
  %t7859 = alloca i64
  %t7862 = alloca i64
  %t7863 = alloca i64
  %t7866 = alloca i64
  %t7867 = alloca i64
  %t7870 = alloca i64
  %t7871 = alloca i64
  %t7874 = alloca i64
  %t7875 = alloca i64
  %t7878 = alloca i64
  %t7879 = alloca i64
  %t7882 = alloca i64
  %t7883 = alloca i64
  %t7886 = alloca i64
  %t7887 = alloca i64
  %t7890 = alloca i64
  %t7891 = alloca i64
  %t7894 = alloca i64
  store i64 115, ptr %t7799
  %r7800 = load i64, ptr %t7799
  %r7801 = call i64 @rt_err(i64 %r7800)
  store i64 %r7801, ptr %t7802
  store i64 105, ptr %t7803
  %r7804 = load i64, ptr %t7803
  %r7805 = call i64 @rt_err(i64 %r7804)
  store i64 %r7805, ptr %t7806
  store i64 103, ptr %t7807
  %r7808 = load i64, ptr %t7807
  %r7809 = call i64 @rt_err(i64 %r7808)
  store i64 %r7809, ptr %t7810
  store i64 110, ptr %t7811
  %r7812 = load i64, ptr %t7811
  %r7813 = call i64 @rt_err(i64 %r7812)
  store i64 %r7813, ptr %t7814
  store i64 97, ptr %t7815
  %r7816 = load i64, ptr %t7815
  %r7817 = call i64 @rt_err(i64 %r7816)
  store i64 %r7817, ptr %t7818
  store i64 108, ptr %t7819
  %r7820 = load i64, ptr %t7819
  %r7821 = call i64 @rt_err(i64 %r7820)
  store i64 %r7821, ptr %t7822
  store i64 32, ptr %t7823
  %r7824 = load i64, ptr %t7823
  %r7825 = call i64 @rt_err(i64 %r7824)
  store i64 %r7825, ptr %t7826
  store i64 97, ptr %t7827
  %r7828 = load i64, ptr %t7827
  %r7829 = call i64 @rt_err(i64 %r7828)
  store i64 %r7829, ptr %t7830
  store i64 108, ptr %t7831
  %r7832 = load i64, ptr %t7831
  %r7833 = call i64 @rt_err(i64 %r7832)
  store i64 %r7833, ptr %t7834
  store i64 108, ptr %t7835
  %r7836 = load i64, ptr %t7835
  %r7837 = call i64 @rt_err(i64 %r7836)
  store i64 %r7837, ptr %t7838
  store i64 111, ptr %t7839
  %r7840 = load i64, ptr %t7839
  %r7841 = call i64 @rt_err(i64 %r7840)
  store i64 %r7841, ptr %t7842
  store i64 99, ptr %t7843
  %r7844 = load i64, ptr %t7843
  %r7845 = call i64 @rt_err(i64 %r7844)
  store i64 %r7845, ptr %t7846
  store i64 97, ptr %t7847
  %r7848 = load i64, ptr %t7847
  %r7849 = call i64 @rt_err(i64 %r7848)
  store i64 %r7849, ptr %t7850
  store i64 116, ptr %t7851
  %r7852 = load i64, ptr %t7851
  %r7853 = call i64 @rt_err(i64 %r7852)
  store i64 %r7853, ptr %t7854
  store i64 105, ptr %t7855
  %r7856 = load i64, ptr %t7855
  %r7857 = call i64 @rt_err(i64 %r7856)
  store i64 %r7857, ptr %t7858
  store i64 111, ptr %t7859
  %r7860 = load i64, ptr %t7859
  %r7861 = call i64 @rt_err(i64 %r7860)
  store i64 %r7861, ptr %t7862
  store i64 110, ptr %t7863
  %r7864 = load i64, ptr %t7863
  %r7865 = call i64 @rt_err(i64 %r7864)
  store i64 %r7865, ptr %t7866
  store i64 32, ptr %t7867
  %r7868 = load i64, ptr %t7867
  %r7869 = call i64 @rt_err(i64 %r7868)
  store i64 %r7869, ptr %t7870
  store i64 102, ptr %t7871
  %r7872 = load i64, ptr %t7871
  %r7873 = call i64 @rt_err(i64 %r7872)
  store i64 %r7873, ptr %t7874
  store i64 97, ptr %t7875
  %r7876 = load i64, ptr %t7875
  %r7877 = call i64 @rt_err(i64 %r7876)
  store i64 %r7877, ptr %t7878
  store i64 105, ptr %t7879
  %r7880 = load i64, ptr %t7879
  %r7881 = call i64 @rt_err(i64 %r7880)
  store i64 %r7881, ptr %t7882
  store i64 108, ptr %t7883
  %r7884 = load i64, ptr %t7883
  %r7885 = call i64 @rt_err(i64 %r7884)
  store i64 %r7885, ptr %t7886
  store i64 101, ptr %t7887
  %r7888 = load i64, ptr %t7887
  %r7889 = call i64 @rt_err(i64 %r7888)
  store i64 %r7889, ptr %t7890
  store i64 100, ptr %t7891
  %r7892 = load i64, ptr %t7891
  %r7893 = call i64 @rt_err(i64 %r7892)
  store i64 %r7893, ptr %t7894
  ret i64 0
}
define i64 @rt_m_sig_wait() {
entry:
  %t7895 = alloca i64
  %t7898 = alloca i64
  %t7899 = alloca i64
  %t7902 = alloca i64
  %t7903 = alloca i64
  %t7906 = alloca i64
  %t7907 = alloca i64
  %t7910 = alloca i64
  %t7911 = alloca i64
  %t7914 = alloca i64
  %t7915 = alloca i64
  %t7918 = alloca i64
  %t7919 = alloca i64
  %t7922 = alloca i64
  %t7923 = alloca i64
  %t7926 = alloca i64
  %t7927 = alloca i64
  %t7930 = alloca i64
  %t7931 = alloca i64
  %t7934 = alloca i64
  %t7935 = alloca i64
  %t7938 = alloca i64
  %t7939 = alloca i64
  %t7942 = alloca i64
  %t7943 = alloca i64
  %t7946 = alloca i64
  %t7947 = alloca i64
  %t7950 = alloca i64
  %t7951 = alloca i64
  %t7954 = alloca i64
  %t7955 = alloca i64
  %t7958 = alloca i64
  %t7959 = alloca i64
  %t7962 = alloca i64
  %t7963 = alloca i64
  %t7966 = alloca i64
  store i64 115, ptr %t7895
  %r7896 = load i64, ptr %t7895
  %r7897 = call i64 @rt_err(i64 %r7896)
  store i64 %r7897, ptr %t7898
  store i64 105, ptr %t7899
  %r7900 = load i64, ptr %t7899
  %r7901 = call i64 @rt_err(i64 %r7900)
  store i64 %r7901, ptr %t7902
  store i64 103, ptr %t7903
  %r7904 = load i64, ptr %t7903
  %r7905 = call i64 @rt_err(i64 %r7904)
  store i64 %r7905, ptr %t7906
  store i64 110, ptr %t7907
  %r7908 = load i64, ptr %t7907
  %r7909 = call i64 @rt_err(i64 %r7908)
  store i64 %r7909, ptr %t7910
  store i64 97, ptr %t7911
  %r7912 = load i64, ptr %t7911
  %r7913 = call i64 @rt_err(i64 %r7912)
  store i64 %r7913, ptr %t7914
  store i64 108, ptr %t7915
  %r7916 = load i64, ptr %t7915
  %r7917 = call i64 @rt_err(i64 %r7916)
  store i64 %r7917, ptr %t7918
  store i64 32, ptr %t7919
  %r7920 = load i64, ptr %t7919
  %r7921 = call i64 @rt_err(i64 %r7920)
  store i64 %r7921, ptr %t7922
  store i64 119, ptr %t7923
  %r7924 = load i64, ptr %t7923
  %r7925 = call i64 @rt_err(i64 %r7924)
  store i64 %r7925, ptr %t7926
  store i64 97, ptr %t7927
  %r7928 = load i64, ptr %t7927
  %r7929 = call i64 @rt_err(i64 %r7928)
  store i64 %r7929, ptr %t7930
  store i64 105, ptr %t7931
  %r7932 = load i64, ptr %t7931
  %r7933 = call i64 @rt_err(i64 %r7932)
  store i64 %r7933, ptr %t7934
  store i64 116, ptr %t7935
  %r7936 = load i64, ptr %t7935
  %r7937 = call i64 @rt_err(i64 %r7936)
  store i64 %r7937, ptr %t7938
  store i64 32, ptr %t7939
  %r7940 = load i64, ptr %t7939
  %r7941 = call i64 @rt_err(i64 %r7940)
  store i64 %r7941, ptr %t7942
  store i64 102, ptr %t7943
  %r7944 = load i64, ptr %t7943
  %r7945 = call i64 @rt_err(i64 %r7944)
  store i64 %r7945, ptr %t7946
  store i64 97, ptr %t7947
  %r7948 = load i64, ptr %t7947
  %r7949 = call i64 @rt_err(i64 %r7948)
  store i64 %r7949, ptr %t7950
  store i64 105, ptr %t7951
  %r7952 = load i64, ptr %t7951
  %r7953 = call i64 @rt_err(i64 %r7952)
  store i64 %r7953, ptr %t7954
  store i64 108, ptr %t7955
  %r7956 = load i64, ptr %t7955
  %r7957 = call i64 @rt_err(i64 %r7956)
  store i64 %r7957, ptr %t7958
  store i64 101, ptr %t7959
  %r7960 = load i64, ptr %t7959
  %r7961 = call i64 @rt_err(i64 %r7960)
  store i64 %r7961, ptr %t7962
  store i64 100, ptr %t7963
  %r7964 = load i64, ptr %t7963
  %r7965 = call i64 @rt_err(i64 %r7964)
  store i64 %r7965, ptr %t7966
  ret i64 0
}
define i64 @rt_m_task_leak() {
entry:
  %t7967 = alloca i64
  %t7970 = alloca i64
  %t7971 = alloca i64
  %t7974 = alloca i64
  %t7975 = alloca i64
  %t7978 = alloca i64
  %t7979 = alloca i64
  %t7982 = alloca i64
  %t7983 = alloca i64
  %t7986 = alloca i64
  %t7987 = alloca i64
  %t7990 = alloca i64
  %t7991 = alloca i64
  %t7994 = alloca i64
  %t7995 = alloca i64
  %t7998 = alloca i64
  %t7999 = alloca i64
  %t8002 = alloca i64
  %t8003 = alloca i64
  %t8006 = alloca i64
  %t8007 = alloca i64
  %t8010 = alloca i64
  %t8011 = alloca i64
  %t8014 = alloca i64
  %t8015 = alloca i64
  %t8018 = alloca i64
  %t8019 = alloca i64
  %t8022 = alloca i64
  %t8023 = alloca i64
  %t8026 = alloca i64
  %t8027 = alloca i64
  %t8030 = alloca i64
  %t8031 = alloca i64
  %t8034 = alloca i64
  %t8035 = alloca i64
  %t8038 = alloca i64
  %t8039 = alloca i64
  %t8042 = alloca i64
  %t8043 = alloca i64
  %t8046 = alloca i64
  %t8047 = alloca i64
  %t8050 = alloca i64
  %t8051 = alloca i64
  %t8054 = alloca i64
  %t8055 = alloca i64
  %t8058 = alloca i64
  %t8059 = alloca i64
  %t8062 = alloca i64
  %t8063 = alloca i64
  %t8066 = alloca i64
  %t8067 = alloca i64
  %t8070 = alloca i64
  %t8071 = alloca i64
  %t8074 = alloca i64
  %t8075 = alloca i64
  %t8078 = alloca i64
  %t8079 = alloca i64
  %t8082 = alloca i64
  %t8083 = alloca i64
  %t8086 = alloca i64
  %t8087 = alloca i64
  %t8090 = alloca i64
  store i64 116, ptr %t7967
  %r7968 = load i64, ptr %t7967
  %r7969 = call i64 @rt_err(i64 %r7968)
  store i64 %r7969, ptr %t7970
  store i64 114, ptr %t7971
  %r7972 = load i64, ptr %t7971
  %r7973 = call i64 @rt_err(i64 %r7972)
  store i64 %r7973, ptr %t7974
  store i64 97, ptr %t7975
  %r7976 = load i64, ptr %t7975
  %r7977 = call i64 @rt_err(i64 %r7976)
  store i64 %r7977, ptr %t7978
  store i64 105, ptr %t7979
  %r7980 = load i64, ptr %t7979
  %r7981 = call i64 @rt_err(i64 %r7980)
  store i64 %r7981, ptr %t7982
  store i64 110, ptr %t7983
  %r7984 = load i64, ptr %t7983
  %r7985 = call i64 @rt_err(i64 %r7984)
  store i64 %r7985, ptr %t7986
  store i64 45, ptr %t7987
  %r7988 = load i64, ptr %t7987
  %r7989 = call i64 @rt_err(i64 %r7988)
  store i64 %r7989, ptr %t7990
  store i64 115, ptr %t7991
  %r7992 = load i64, ptr %t7991
  %r7993 = call i64 @rt_err(i64 %r7992)
  store i64 %r7993, ptr %t7994
  store i64 116, ptr %t7995
  %r7996 = load i64, ptr %t7995
  %r7997 = call i64 @rt_err(i64 %r7996)
  store i64 %r7997, ptr %t7998
  store i64 97, ptr %t7999
  %r8000 = load i64, ptr %t7999
  %r8001 = call i64 @rt_err(i64 %r8000)
  store i64 %r8001, ptr %t8002
  store i64 116, ptr %t8003
  %r8004 = load i64, ptr %t8003
  %r8005 = call i64 @rt_err(i64 %r8004)
  store i64 %r8005, ptr %t8006
  store i64 115, ptr %t8007
  %r8008 = load i64, ptr %t8007
  %r8009 = call i64 @rt_err(i64 %r8008)
  store i64 %r8009, ptr %t8010
  store i64 58, ptr %t8011
  %r8012 = load i64, ptr %t8011
  %r8013 = call i64 @rt_err(i64 %r8012)
  store i64 %r8013, ptr %t8014
  store i64 32, ptr %t8015
  %r8016 = load i64, ptr %t8015
  %r8017 = call i64 @rt_err(i64 %r8016)
  store i64 %r8017, ptr %t8018
  store i64 116, ptr %t8019
  %r8020 = load i64, ptr %t8019
  %r8021 = call i64 @rt_err(i64 %r8020)
  store i64 %r8021, ptr %t8022
  store i64 97, ptr %t8023
  %r8024 = load i64, ptr %t8023
  %r8025 = call i64 @rt_err(i64 %r8024)
  store i64 %r8025, ptr %t8026
  store i64 115, ptr %t8027
  %r8028 = load i64, ptr %t8027
  %r8029 = call i64 @rt_err(i64 %r8028)
  store i64 %r8029, ptr %t8030
  store i64 107, ptr %t8031
  %r8032 = load i64, ptr %t8031
  %r8033 = call i64 @rt_err(i64 %r8032)
  store i64 %r8033, ptr %t8034
  store i64 32, ptr %t8035
  %r8036 = load i64, ptr %t8035
  %r8037 = call i64 @rt_err(i64 %r8036)
  store i64 %r8037, ptr %t8038
  store i64 108, ptr %t8039
  %r8040 = load i64, ptr %t8039
  %r8041 = call i64 @rt_err(i64 %r8040)
  store i64 %r8041, ptr %t8042
  store i64 101, ptr %t8043
  %r8044 = load i64, ptr %t8043
  %r8045 = call i64 @rt_err(i64 %r8044)
  store i64 %r8045, ptr %t8046
  store i64 97, ptr %t8047
  %r8048 = load i64, ptr %t8047
  %r8049 = call i64 @rt_err(i64 %r8048)
  store i64 %r8049, ptr %t8050
  store i64 107, ptr %t8051
  %r8052 = load i64, ptr %t8051
  %r8053 = call i64 @rt_err(i64 %r8052)
  store i64 %r8053, ptr %t8054
  store i64 32, ptr %t8055
  %r8056 = load i64, ptr %t8055
  %r8057 = call i64 @rt_err(i64 %r8056)
  store i64 %r8057, ptr %t8058
  store i64 115, ptr %t8059
  %r8060 = load i64, ptr %t8059
  %r8061 = call i64 @rt_err(i64 %r8060)
  store i64 %r8061, ptr %t8062
  store i64 116, ptr %t8063
  %r8064 = load i64, ptr %t8063
  %r8065 = call i64 @rt_err(i64 %r8064)
  store i64 %r8065, ptr %t8066
  store i64 114, ptr %t8067
  %r8068 = load i64, ptr %t8067
  %r8069 = call i64 @rt_err(i64 %r8068)
  store i64 %r8069, ptr %t8070
  store i64 105, ptr %t8071
  %r8072 = load i64, ptr %t8071
  %r8073 = call i64 @rt_err(i64 %r8072)
  store i64 %r8073, ptr %t8074
  store i64 110, ptr %t8075
  %r8076 = load i64, ptr %t8075
  %r8077 = call i64 @rt_err(i64 %r8076)
  store i64 %r8077, ptr %t8078
  store i64 103, ptr %t8079
  %r8080 = load i64, ptr %t8079
  %r8081 = call i64 @rt_err(i64 %r8080)
  store i64 %r8081, ptr %t8082
  store i64 115, ptr %t8083
  %r8084 = load i64, ptr %t8083
  %r8085 = call i64 @rt_err(i64 %r8084)
  store i64 %r8085, ptr %t8086
  store i64 61, ptr %t8087
  %r8088 = load i64, ptr %t8087
  %r8089 = call i64 @rt_err(i64 %r8088)
  store i64 %r8089, ptr %t8090
  ret i64 0
}
define i64 @rt_task_fail() {
entry:
  %t8092 = alloca i64
  %r8091 = call i64 @rt_die()
  store i64 %r8091, ptr %t8092
  %r8093 = load i64, ptr %t8092
  ret i64 %r8093
}
define i64 @rt_shared(i64 %a178) {
entry:
  %t8094 = alloca i64
  %t8096 = alloca i64
  %t8098 = alloca i64
  %t8100 = alloca i64
  %t8103 = alloca i64
  %t8106 = alloca i64
  %t8109 = alloca i64
  store i64 %a178, ptr %t8094
  %r8095 = call i64 @tr_shared()
  store i64 %r8095, ptr %t8096
  %r8097 = load i64, ptr %t8096
  store i64 %r8097, ptr %t8098
  %r8099 = load i64, ptr %t8098
  store i64 %r8099, ptr %t8100
  %r8101 = load i64, ptr %t8100
  %r8102 = load i64, ptr %t8094
  store i64 %r8102, ptr %t8103
  %r8104 = load i64, ptr %t8103
  %r8105 = call i64 @rt_at(i64 %r8101,i64 %r8104)
  store i64 %r8105, ptr %t8106
  %r8107 = load i64, ptr %t8106
  %r8108 = call i64 @rt_peek(i64 %r8107)
  store i64 %r8108, ptr %t8109
  %r8110 = load i64, ptr %t8109
  ret i64 %r8110
}
define i64 @rt_set_shared(i64 %a179,i64 %a180) {
entry:
  %t8111 = alloca i64
  %t8112 = alloca i64
  %t8114 = alloca i64
  %t8116 = alloca i64
  %t8118 = alloca i64
  %t8121 = alloca i64
  %t8124 = alloca i64
  %t8127 = alloca i64
  %t8130 = alloca i64
  store i64 %a179, ptr %t8111
  store i64 %a180, ptr %t8112
  %r8113 = call i64 @tr_shared()
  store i64 %r8113, ptr %t8114
  %r8115 = load i64, ptr %t8114
  store i64 %r8115, ptr %t8116
  %r8117 = load i64, ptr %t8116
  store i64 %r8117, ptr %t8118
  %r8119 = load i64, ptr %t8118
  %r8120 = load i64, ptr %t8111
  store i64 %r8120, ptr %t8121
  %r8122 = load i64, ptr %t8121
  %r8123 = call i64 @rt_at(i64 %r8119,i64 %r8122)
  store i64 %r8123, ptr %t8124
  %r8125 = load i64, ptr %t8124
  %r8126 = load i64, ptr %t8112
  store i64 %r8126, ptr %t8127
  %r8128 = load i64, ptr %t8127
  %r8129 = call i64 @rt_poke(i64 %r8125,i64 %r8128)
  store i64 %r8129, ptr %t8130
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
  %t8131 = alloca i64
  %t8134 = alloca i64
  %t8135 = alloca i64
  %t8140 = alloca i64
  %t8147 = alloca i64
  %t8149 = alloca i64
  %t8152 = alloca i64
  %t8143 = alloca i64
  store i64 2, ptr %t8131
  %r8132 = load i64, ptr %t8131
  %r8133 = call i64 @rt_shared(i64 %r8132)
  store i64 %r8133, ptr %t8134
  store i64 0, ptr %t8135
  %r8136 = load i64, ptr %t8134
  %r8137 = load i64, ptr %t8135
  %r8138 = icmp eq i64 %r8136, %r8137
  %r8139 = zext i1 %r8138 to i64
  store i64 %r8139, ptr %t8140
  %r8141 = load i64, ptr %t8140
  %r8142 = icmp ne i64 %r8141, 0
  store i64 zeroinitializer, ptr %t8143
  br i1 %r8142, label %L8144, label %L8146
L8144:
  call void @tr_sync_init()
  store i64 2, ptr %t8147
  %r8148 = load i64, ptr %t8147
  store i64 1, ptr %t8149
  %r8150 = load i64, ptr %t8149
  %r8151 = call i64 @rt_set_shared(i64 %r8148,i64 %r8150)
  store i64 %r8151, ptr %t8152
  store i64 0, ptr %t8143
  br label %L8146
L8146:
  %r8153 = load i64, ptr %t8143
  ret i64 %r8153
}
define i64 @rt_task_spawn(i64 %a181,i64 %a182,i64 %a183) {
entry:
  %t8154 = alloca i64
  %t8155 = alloca i64
  %t8156 = alloca i64
  %t8158 = alloca i64
  %t8159 = alloca i64
  %t8164 = alloca i64
  %t8166 = alloca i64
  %t8172 = alloca i64
  %t8173 = alloca i64
  %t8178 = alloca i64
  %t8181 = alloca i64
  %t8187 = alloca i64
  %t8188 = alloca i64
  %t8193 = alloca i64
  %t8195 = alloca i64
  %t8201 = alloca i64
  %t8202 = alloca i64
  %t8207 = alloca i64
  %t8217 = alloca i64
  %t8219 = alloca i64
  %t8221 = alloca i64
  %t8212 = alloca i64
  %t8225 = alloca i64
  %t8226 = alloca i64
  %t8230 = alloca i64
  %t8232 = alloca i64
  %t8234 = alloca i64
  %t8235 = alloca i64
  %t8240 = alloca i64
  %t8248 = alloca i64
  %t8250 = alloca i64
  %t8252 = alloca i64
  %t8243 = alloca i64
  %t8256 = alloca i64
  %t8258 = alloca i64
  %t8261 = alloca i64
  %t8263 = alloca i64
  %t8264 = alloca i64
  %t8268 = alloca i64
  %t8270 = alloca i64
  %t8273 = alloca i64
  %t8275 = alloca i64
  %t8276 = alloca i64
  %t8280 = alloca i64
  %t8282 = alloca i64
  %t8285 = alloca i64
  %t8287 = alloca i64
  %t8288 = alloca i64
  %t8292 = alloca i64
  %t8294 = alloca i64
  %t8297 = alloca i64
  %t8299 = alloca i64
  %t8300 = alloca i64
  %t8304 = alloca i64
  %t8307 = alloca i64
  %t8310 = alloca i64
  %t8312 = alloca i64
  %t8313 = alloca i64
  %t8318 = alloca i64
  %t8326 = alloca i64
  %t8327 = alloca i64
  %t8331 = alloca i64
  %t8335 = alloca i64
  %t8337 = alloca i64
  %t8339 = alloca i64
  %t8340 = alloca i64
  %t8345 = alloca i64
  %t8353 = alloca i64
  %t8355 = alloca i64
  %t8357 = alloca i64
  %t8348 = alloca i64
  %t8361 = alloca i64
  %t8364 = alloca i64
  %t8367 = alloca i64
  %t8368 = alloca i64
  %t8372 = alloca i64
  %t8378 = alloca i64
  %t8380 = alloca i64
  %t8381 = alloca i64
  %t8385 = alloca i64
  %t8388 = alloca i64
  %t8391 = alloca i64
  %t8321 = alloca i64
  %t8393 = alloca i64
  %t8396 = alloca i64
  %t8401 = alloca i64
  %t8403 = alloca i64
  %t8405 = alloca i64
  %t8406 = alloca i64
  %t8411 = alloca i64
  %t8419 = alloca i64
  %t8421 = alloca i64
  %t8423 = alloca i64
  %t8414 = alloca i64
  %t8427 = alloca i64
  %t8430 = alloca i64
  %t8433 = alloca i64
  %t8435 = alloca i64
  store i64 %a181, ptr %t8154
  store i64 %a182, ptr %t8155
  store i64 %a183, ptr %t8156
  %r8157 = load i64, ptr %t8156
  store i64 %r8157, ptr %t8158
  store i64 0, ptr %t8159
  %r8160 = load i64, ptr %t8158
  %r8161 = load i64, ptr %t8159
  %r8162 = icmp slt i64 %r8160, %r8161
  %r8163 = zext i1 %r8162 to i64
  store i64 %r8163, ptr %t8164
  %r8165 = load i64, ptr %t8164
  store i64 %r8165, ptr %t8166
  %r8167 = load i64, ptr %t8166
  %r8168 = icmp ne i64 %r8167, 0
  br i1 %r8168, label %L8170, label %L8169
L8169:
  %r8171 = load i64, ptr %t8156
  store i64 %r8171, ptr %t8172
  store i64 64, ptr %t8173
  %r8174 = load i64, ptr %t8172
  %r8175 = load i64, ptr %t8173
  %r8176 = icmp sgt i64 %r8174, %r8175
  %r8177 = zext i1 %r8176 to i64
  store i64 %r8177, ptr %t8178
  %r8179 = load i64, ptr %t8178
  store i64 %r8179, ptr %t8166
  br label %L8170
L8170:
  %r8180 = load i64, ptr %t8166
  store i64 %r8180, ptr %t8181
  %r8182 = load i64, ptr %t8181
  %r8183 = icmp ne i64 %r8182, 0
  br i1 %r8183, label %L8185, label %L8184
L8184:
  %r8186 = load i64, ptr %t8156
  store i64 %r8186, ptr %t8187
  store i64 0, ptr %t8188
  %r8189 = load i64, ptr %t8187
  %r8190 = load i64, ptr %t8188
  %r8191 = icmp sgt i64 %r8189, %r8190
  %r8192 = zext i1 %r8191 to i64
  store i64 %r8192, ptr %t8193
  %r8194 = load i64, ptr %t8193
  store i64 %r8194, ptr %t8195
  %r8196 = load i64, ptr %t8195
  %r8197 = icmp ne i64 %r8196, 0
  br i1 %r8197, label %L8198, label %L8199
L8198:
  %r8200 = load i64, ptr %t8155
  store i64 %r8200, ptr %t8201
  store i64 0, ptr %t8202
  %r8203 = load i64, ptr %t8201
  %r8204 = load i64, ptr %t8202
  %r8205 = icmp eq i64 %r8203, %r8204
  %r8206 = zext i1 %r8205 to i64
  store i64 %r8206, ptr %t8207
  %r8208 = load i64, ptr %t8207
  store i64 %r8208, ptr %t8195
  br label %L8199
L8199:
  %r8209 = load i64, ptr %t8195
  store i64 %r8209, ptr %t8181
  br label %L8185
L8185:
  %r8210 = load i64, ptr %t8181
  %r8211 = icmp ne i64 %r8210, 0
  store i64 zeroinitializer, ptr %t8212
  br i1 %r8211, label %L8213, label %L8215
L8213:
  %r8216 = call i64 @rt_m_prefix()
  store i64 %r8216, ptr %t8217
  %r8218 = call i64 @rt_m_task_args()
  store i64 %r8218, ptr %t8219
  %r8220 = call i64 @rt_task_fail()
  store i64 %r8220, ptr %t8221
  %r8222 = load i64, ptr %t8221
  ret i64 %r8222
L8223:
  store i64 0, ptr %t8212
  br label %L8215
L8215:
  %r8224 = call i64 @rt_task_ready()
  store i64 %r8224, ptr %t8225
  store i64 40, ptr %t8226
  %r8227 = load i64, ptr %t8226
  %r8228 = load i64, ptr %t8226
  %r8229 = call i64 @malloc(i64 %r8228)
  store i64 %r8229, ptr %t8230
  %r8231 = load i64, ptr %t8230
  store i64 %r8231, ptr %t8232
  %r8233 = load i64, ptr %t8232
  store i64 %r8233, ptr %t8234
  store i64 0, ptr %t8235
  %r8236 = load i64, ptr %t8234
  %r8237 = load i64, ptr %t8235
  %r8238 = icmp eq i64 %r8236, %r8237
  %r8239 = zext i1 %r8238 to i64
  store i64 %r8239, ptr %t8240
  %r8241 = load i64, ptr %t8240
  %r8242 = icmp ne i64 %r8241, 0
  store i64 zeroinitializer, ptr %t8243
  br i1 %r8242, label %L8244, label %L8246
L8244:
  %r8247 = call i64 @rt_m_prefix()
  store i64 %r8247, ptr %t8248
  %r8249 = call i64 @rt_m_task_alloc()
  store i64 %r8249, ptr %t8250
  %r8251 = call i64 @rt_task_fail()
  store i64 %r8251, ptr %t8252
  %r8253 = load i64, ptr %t8252
  ret i64 %r8253
L8254:
  store i64 0, ptr %t8243
  br label %L8246
L8246:
  %r8255 = load i64, ptr %t8232
  store i64 %r8255, ptr %t8256
  %r8257 = load i64, ptr %t8256
  store i64 0, ptr %t8258
  %r8259 = load i64, ptr %t8258
  %r8260 = call i64 @rt_poke(i64 %r8257,i64 %r8259)
  store i64 %r8260, ptr %t8261
  %r8262 = load i64, ptr %t8232
  store i64 %r8262, ptr %t8263
  store i64 8, ptr %t8264
  %r8265 = load i64, ptr %t8263
  %r8266 = load i64, ptr %t8264
  %r8267 = call i64 @rt_wadd(i64 %r8265, i64 %r8266, i64 7)
  store i64 %r8267, ptr %t8268
  %r8269 = load i64, ptr %t8268
  store i64 0, ptr %t8270
  %r8271 = load i64, ptr %t8270
  %r8272 = call i64 @rt_poke(i64 %r8269,i64 %r8271)
  store i64 %r8272, ptr %t8273
  %r8274 = load i64, ptr %t8232
  store i64 %r8274, ptr %t8275
  store i64 16, ptr %t8276
  %r8277 = load i64, ptr %t8275
  %r8278 = load i64, ptr %t8276
  %r8279 = call i64 @rt_wadd(i64 %r8277, i64 %r8278, i64 7)
  store i64 %r8279, ptr %t8280
  %r8281 = load i64, ptr %t8280
  store i64 0, ptr %t8282
  %r8283 = load i64, ptr %t8282
  %r8284 = call i64 @rt_poke(i64 %r8281,i64 %r8283)
  store i64 %r8284, ptr %t8285
  %r8286 = load i64, ptr %t8232
  store i64 %r8286, ptr %t8287
  store i64 24, ptr %t8288
  %r8289 = load i64, ptr %t8287
  %r8290 = load i64, ptr %t8288
  %r8291 = call i64 @rt_wadd(i64 %r8289, i64 %r8290, i64 7)
  store i64 %r8291, ptr %t8292
  %r8293 = load i64, ptr %t8292
  store i64 0, ptr %t8294
  %r8295 = load i64, ptr %t8294
  %r8296 = call i64 @rt_poke(i64 %r8293,i64 %r8295)
  store i64 %r8296, ptr %t8297
  %r8298 = load i64, ptr %t8232
  store i64 %r8298, ptr %t8299
  store i64 32, ptr %t8300
  %r8301 = load i64, ptr %t8299
  %r8302 = load i64, ptr %t8300
  %r8303 = call i64 @rt_wadd(i64 %r8301, i64 %r8302, i64 7)
  store i64 %r8303, ptr %t8304
  %r8305 = load i64, ptr %t8304
  %r8306 = load i64, ptr %t8156
  store i64 %r8306, ptr %t8307
  %r8308 = load i64, ptr %t8307
  %r8309 = call i64 @rt_poke(i64 %r8305,i64 %r8308)
  store i64 %r8309, ptr %t8310
  %r8311 = load i64, ptr %t8156
  store i64 %r8311, ptr %t8312
  store i64 0, ptr %t8313
  %r8314 = load i64, ptr %t8312
  %r8315 = load i64, ptr %t8313
  %r8316 = icmp sgt i64 %r8314, %r8315
  %r8317 = zext i1 %r8316 to i64
  store i64 %r8317, ptr %t8318
  %r8319 = load i64, ptr %t8318
  %r8320 = icmp ne i64 %r8319, 0
  store i64 zeroinitializer, ptr %t8321
  br i1 %r8320, label %L8322, label %L8324
L8322:
  %r8325 = load i64, ptr %t8156
  store i64 %r8325, ptr %t8326
  store i64 8, ptr %t8327
  %r8328 = load i64, ptr %t8326
  %r8329 = load i64, ptr %t8327
  %r8330 = call i64 @rt_wmul(i64 %r8328, i64 %r8329, i64 7)
  store i64 %r8330, ptr %t8331
  %r8332 = load i64, ptr %t8331
  %r8333 = load i64, ptr %t8331
  %r8334 = call i64 @malloc(i64 %r8333)
  store i64 %r8334, ptr %t8335
  %r8336 = load i64, ptr %t8335
  store i64 %r8336, ptr %t8337
  %r8338 = load i64, ptr %t8337
  store i64 %r8338, ptr %t8339
  store i64 0, ptr %t8340
  %r8341 = load i64, ptr %t8339
  %r8342 = load i64, ptr %t8340
  %r8343 = icmp eq i64 %r8341, %r8342
  %r8344 = zext i1 %r8343 to i64
  store i64 %r8344, ptr %t8345
  %r8346 = load i64, ptr %t8345
  %r8347 = icmp ne i64 %r8346, 0
  store i64 zeroinitializer, ptr %t8348
  br i1 %r8347, label %L8349, label %L8351
L8349:
  %r8352 = call i64 @rt_m_prefix()
  store i64 %r8352, ptr %t8353
  %r8354 = call i64 @rt_m_task_input()
  store i64 %r8354, ptr %t8355
  %r8356 = call i64 @rt_task_fail()
  store i64 %r8356, ptr %t8357
  %r8358 = load i64, ptr %t8357
  ret i64 %r8358
L8359:
  store i64 0, ptr %t8348
  br label %L8351
L8351:
  %r8360 = load i64, ptr %t8337
  store i64 %r8360, ptr %t8361
  %r8362 = load i64, ptr %t8361
  %r8363 = load i64, ptr %t8155
  store i64 %r8363, ptr %t8364
  %r8365 = load i64, ptr %t8364
  %r8366 = load i64, ptr %t8156
  store i64 %r8366, ptr %t8367
  store i64 8, ptr %t8368
  %r8369 = load i64, ptr %t8367
  %r8370 = load i64, ptr %t8368
  %r8371 = call i64 @rt_wmul(i64 %r8369, i64 %r8370, i64 7)
  store i64 %r8371, ptr %t8372
  %r8373 = load i64, ptr %t8372
  %r8374 = load i64, ptr %t8361
  %r8375 = load i64, ptr %t8364
  %r8376 = load i64, ptr %t8372
  %r8377 = call i64 @memcpy(i64 %r8374, i64 %r8375, i64 %r8376)
  store i64 %r8377, ptr %t8378
  %r8379 = load i64, ptr %t8232
  store i64 %r8379, ptr %t8380
  store i64 8, ptr %t8381
  %r8382 = load i64, ptr %t8380
  %r8383 = load i64, ptr %t8381
  %r8384 = call i64 @rt_wadd(i64 %r8382, i64 %r8383, i64 7)
  store i64 %r8384, ptr %t8385
  %r8386 = load i64, ptr %t8385
  %r8387 = load i64, ptr %t8337
  store i64 %r8387, ptr %t8388
  %r8389 = load i64, ptr %t8388
  %r8390 = call i64 @rt_poke(i64 %r8386,i64 %r8389)
  store i64 %r8390, ptr %t8391
  store i64 0, ptr %t8321
  br label %L8324
L8324:
  %r8392 = load i64, ptr %t8154
  store i64 %r8392, ptr %t8393
  %r8394 = load i64, ptr %t8393
  %r8395 = load i64, ptr %t8232
  store i64 %r8395, ptr %t8396
  %r8397 = load i64, ptr %t8396
  %r8398 = load i64, ptr %t8393
  %r8399 = load i64, ptr %t8396
  %r8400 = call i64 @tr_thread_start(i64 %r8398, i64 %r8399)
  store i64 %r8400, ptr %t8401
  %r8402 = load i64, ptr %t8401
  store i64 %r8402, ptr %t8403
  %r8404 = load i64, ptr %t8403
  store i64 %r8404, ptr %t8405
  store i64 0, ptr %t8406
  %r8407 = load i64, ptr %t8405
  %r8408 = load i64, ptr %t8406
  %r8409 = icmp eq i64 %r8407, %r8408
  %r8410 = zext i1 %r8409 to i64
  store i64 %r8410, ptr %t8411
  %r8412 = load i64, ptr %t8411
  %r8413 = icmp ne i64 %r8412, 0
  store i64 zeroinitializer, ptr %t8414
  br i1 %r8413, label %L8415, label %L8417
L8415:
  %r8418 = call i64 @rt_m_prefix()
  store i64 %r8418, ptr %t8419
  %r8420 = call i64 @rt_m_task_start()
  store i64 %r8420, ptr %t8421
  %r8422 = call i64 @rt_task_fail()
  store i64 %r8422, ptr %t8423
  %r8424 = load i64, ptr %t8423
  ret i64 %r8424
L8425:
  store i64 0, ptr %t8414
  br label %L8417
L8417:
  %r8426 = load i64, ptr %t8232
  store i64 %r8426, ptr %t8427
  %r8428 = load i64, ptr %t8427
  %r8429 = load i64, ptr %t8403
  store i64 %r8429, ptr %t8430
  %r8431 = load i64, ptr %t8430
  %r8432 = call i64 @rt_poke(i64 %r8428,i64 %r8431)
  store i64 %r8432, ptr %t8433
  %r8434 = load i64, ptr %t8232
  store i64 %r8434, ptr %t8435
  %r8436 = load i64, ptr %t8435
  ret i64 %r8436
}
define i64 @rt_task_join(i64 %a184) {
entry:
  %t8437 = alloca i64
  %t8439 = alloca i64
  %t8442 = alloca i64
  %t8446 = alloca i64
  %t8448 = alloca i64
  %t8450 = alloca i64
  %t8451 = alloca i64
  %t8456 = alloca i64
  %t8464 = alloca i64
  %t8466 = alloca i64
  %t8468 = alloca i64
  %t8459 = alloca i64
  %t8472 = alloca i64
  %t8473 = alloca i64
  %t8477 = alloca i64
  %t8480 = alloca i64
  %t8482 = alloca i64
  %t8484 = alloca i64
  %t8485 = alloca i64
  %t8489 = alloca i64
  %t8492 = alloca i64
  %t8493 = alloca i64
  %t8498 = alloca i64
  %t8506 = alloca i64
  %t8507 = alloca i64
  %t8511 = alloca i64
  %t8514 = alloca i64
  %t8501 = alloca i64
  %t8518 = alloca i64
  %t8522 = alloca i64
  store i64 %a184, ptr %t8437
  %r8438 = load i64, ptr %t8437
  store i64 %r8438, ptr %t8439
  %r8440 = load i64, ptr %t8439
  %r8441 = call i64 @rt_peek(i64 %r8440)
  store i64 %r8441, ptr %t8442
  %r8443 = load i64, ptr %t8442
  %r8444 = load i64, ptr %t8442
  %r8445 = call i64 @tr_thread_join(i64 %r8444)
  store i64 %r8445, ptr %t8446
  %r8447 = load i64, ptr %t8446
  store i64 %r8447, ptr %t8448
  %r8449 = load i64, ptr %t8448
  store i64 %r8449, ptr %t8450
  store i64 0, ptr %t8451
  %r8452 = load i64, ptr %t8450
  %r8453 = load i64, ptr %t8451
  %r8454 = icmp eq i64 %r8452, %r8453
  %r8455 = zext i1 %r8454 to i64
  store i64 %r8455, ptr %t8456
  %r8457 = load i64, ptr %t8456
  %r8458 = icmp ne i64 %r8457, 0
  store i64 zeroinitializer, ptr %t8459
  br i1 %r8458, label %L8460, label %L8462
L8460:
  %r8463 = call i64 @rt_m_prefix()
  store i64 %r8463, ptr %t8464
  %r8465 = call i64 @rt_m_task_join()
  store i64 %r8465, ptr %t8466
  %r8467 = call i64 @rt_task_fail()
  store i64 %r8467, ptr %t8468
  %r8469 = load i64, ptr %t8468
  ret i64 %r8469
L8470:
  store i64 0, ptr %t8459
  br label %L8462
L8462:
  %r8471 = load i64, ptr %t8437
  store i64 %r8471, ptr %t8472
  store i64 16, ptr %t8473
  %r8474 = load i64, ptr %t8472
  %r8475 = load i64, ptr %t8473
  %r8476 = call i64 @rt_wadd(i64 %r8474, i64 %r8475, i64 7)
  store i64 %r8476, ptr %t8477
  %r8478 = load i64, ptr %t8477
  %r8479 = call i64 @rt_peek(i64 %r8478)
  store i64 %r8479, ptr %t8480
  %r8481 = load i64, ptr %t8480
  store i64 %r8481, ptr %t8482
  %r8483 = load i64, ptr %t8437
  store i64 %r8483, ptr %t8484
  store i64 8, ptr %t8485
  %r8486 = load i64, ptr %t8484
  %r8487 = load i64, ptr %t8485
  %r8488 = call i64 @rt_wadd(i64 %r8486, i64 %r8487, i64 7)
  store i64 %r8488, ptr %t8489
  %r8490 = load i64, ptr %t8489
  %r8491 = call i64 @rt_peek(i64 %r8490)
  store i64 %r8491, ptr %t8492
  store i64 0, ptr %t8493
  %r8494 = load i64, ptr %t8492
  %r8495 = load i64, ptr %t8493
  %r8496 = icmp ne i64 %r8494, %r8495
  %r8497 = zext i1 %r8496 to i64
  store i64 %r8497, ptr %t8498
  %r8499 = load i64, ptr %t8498
  %r8500 = icmp ne i64 %r8499, 0
  store i64 zeroinitializer, ptr %t8501
  br i1 %r8500, label %L8502, label %L8504
L8502:
  %r8505 = load i64, ptr %t8437
  store i64 %r8505, ptr %t8506
  store i64 8, ptr %t8507
  %r8508 = load i64, ptr %t8506
  %r8509 = load i64, ptr %t8507
  %r8510 = call i64 @rt_wadd(i64 %r8508, i64 %r8509, i64 7)
  store i64 %r8510, ptr %t8511
  %r8512 = load i64, ptr %t8511
  %r8513 = call i64 @rt_peek(i64 %r8512)
  store i64 %r8513, ptr %t8514
  %r8515 = load i64, ptr %t8514
  %r8516 = load i64, ptr %t8514
  call void @free(i64 %r8516)
  store i64 0, ptr %t8501
  br label %L8504
L8504:
  %r8517 = load i64, ptr %t8437
  store i64 %r8517, ptr %t8518
  %r8519 = load i64, ptr %t8518
  %r8520 = load i64, ptr %t8518
  call void @free(i64 %r8520)
  %r8521 = load i64, ptr %t8482
  store i64 %r8521, ptr %t8522
  %r8523 = load i64, ptr %t8522
  ret i64 %r8523
}
define i64 @rt_task_cancel(i64 %a185) {
entry:
  %t8524 = alloca i64
  %t8526 = alloca i64
  %t8528 = alloca i64
  %t8529 = alloca i64
  %t8533 = alloca i64
  %t8535 = alloca i64
  %t8538 = alloca i64
  %t8540 = alloca i64
  %t8542 = alloca i64
  %t8545 = alloca i64
  %t8546 = alloca i64
  store i64 %a185, ptr %t8524
  %r8525 = call i64 @rt_lock()
  store i64 %r8525, ptr %t8526
  %r8527 = load i64, ptr %t8524
  store i64 %r8527, ptr %t8528
  store i64 24, ptr %t8529
  %r8530 = load i64, ptr %t8528
  %r8531 = load i64, ptr %t8529
  %r8532 = call i64 @rt_wadd(i64 %r8530, i64 %r8531, i64 7)
  store i64 %r8532, ptr %t8533
  %r8534 = load i64, ptr %t8533
  store i64 1, ptr %t8535
  %r8536 = load i64, ptr %t8535
  %r8537 = call i64 @rt_poke(i64 %r8534,i64 %r8536)
  store i64 %r8537, ptr %t8538
  %r8539 = call i64 @rt_unlock()
  store i64 %r8539, ptr %t8540
  %r8541 = load i64, ptr %t8524
  store i64 %r8541, ptr %t8542
  %r8543 = load i64, ptr %t8542
  %r8544 = call i64 @rt_task_join(i64 %r8543)
  store i64 %r8544, ptr %t8545
  store i64 0, ptr %t8546
  %r8547 = load i64, ptr %t8546
  ret i64 %r8547
}
define i64 @rt_task_cancelled() {
entry:
  %t8548 = alloca i64
  %t8551 = alloca i64
  %t8553 = alloca i64
  %t8555 = alloca i64
  %t8556 = alloca i64
  %t8561 = alloca i64
  %t8568 = alloca i64
  %t8564 = alloca i64
  %t8572 = alloca i64
  %t8574 = alloca i64
  %t8575 = alloca i64
  %t8579 = alloca i64
  %t8582 = alloca i64
  %t8584 = alloca i64
  %t8586 = alloca i64
  %t8588 = alloca i64
  %t8589 = alloca i64
  %t8594 = alloca i64
  %t8601 = alloca i64
  %t8597 = alloca i64
  %t8604 = alloca i64
  store i64 14, ptr %t8548
  %r8549 = load i64, ptr %t8548
  %r8550 = call i64 @rt_st(i64 %r8549)
  store i64 %r8550, ptr %t8551
  %r8552 = load i64, ptr %t8551
  store i64 %r8552, ptr %t8553
  %r8554 = load i64, ptr %t8553
  store i64 %r8554, ptr %t8555
  store i64 0, ptr %t8556
  %r8557 = load i64, ptr %t8555
  %r8558 = load i64, ptr %t8556
  %r8559 = icmp eq i64 %r8557, %r8558
  %r8560 = zext i1 %r8559 to i64
  store i64 %r8560, ptr %t8561
  %r8562 = load i64, ptr %t8561
  %r8563 = icmp ne i64 %r8562, 0
  store i64 zeroinitializer, ptr %t8564
  br i1 %r8563, label %L8565, label %L8567
L8565:
  store i64 0, ptr %t8568
  %r8569 = load i64, ptr %t8568
  ret i64 %r8569
L8570:
  store i64 0, ptr %t8564
  br label %L8567
L8567:
  %r8571 = call i64 @rt_lock()
  store i64 %r8571, ptr %t8572
  %r8573 = load i64, ptr %t8553
  store i64 %r8573, ptr %t8574
  store i64 24, ptr %t8575
  %r8576 = load i64, ptr %t8574
  %r8577 = load i64, ptr %t8575
  %r8578 = call i64 @rt_wadd(i64 %r8576, i64 %r8577, i64 7)
  store i64 %r8578, ptr %t8579
  %r8580 = load i64, ptr %t8579
  %r8581 = call i64 @rt_peek(i64 %r8580)
  store i64 %r8581, ptr %t8582
  %r8583 = load i64, ptr %t8582
  store i64 %r8583, ptr %t8584
  %r8585 = call i64 @rt_unlock()
  store i64 %r8585, ptr %t8586
  %r8587 = load i64, ptr %t8584
  store i64 %r8587, ptr %t8588
  store i64 0, ptr %t8589
  %r8590 = load i64, ptr %t8588
  %r8591 = load i64, ptr %t8589
  %r8592 = icmp ne i64 %r8590, %r8591
  %r8593 = zext i1 %r8592 to i64
  store i64 %r8593, ptr %t8594
  %r8595 = load i64, ptr %t8594
  %r8596 = icmp ne i64 %r8595, 0
  store i64 zeroinitializer, ptr %t8597
  br i1 %r8596, label %L8598, label %L8600
L8598:
  store i64 1, ptr %t8601
  %r8602 = load i64, ptr %t8601
  ret i64 %r8602
L8603:
  store i64 0, ptr %t8597
  br label %L8600
L8600:
  store i64 0, ptr %t8604
  %r8605 = load i64, ptr %t8604
  ret i64 %r8605
}
define i64 @rt_task_enter(i64 %a186) {
entry:
  %t8606 = alloca i64
  %t8607 = alloca i64
  %t8610 = alloca i64
  %t8613 = alloca i64
  %t8614 = alloca i64
  store i64 %a186, ptr %t8606
  store i64 14, ptr %t8607
  %r8608 = load i64, ptr %t8607
  %r8609 = load i64, ptr %t8606
  store i64 %r8609, ptr %t8610
  %r8611 = load i64, ptr %t8610
  %r8612 = call i64 @rt_set_st(i64 %r8608,i64 %r8611)
  store i64 %r8612, ptr %t8613
  store i64 0, ptr %t8614
  %r8615 = load i64, ptr %t8614
  ret i64 %r8615
}
define i64 @rt_task_cells(i64 %a187) {
entry:
  %t8616 = alloca i64
  %t8618 = alloca i64
  %t8619 = alloca i64
  %t8623 = alloca i64
  %t8626 = alloca i64
  store i64 %a187, ptr %t8616
  %r8617 = load i64, ptr %t8616
  store i64 %r8617, ptr %t8618
  store i64 8, ptr %t8619
  %r8620 = load i64, ptr %t8618
  %r8621 = load i64, ptr %t8619
  %r8622 = call i64 @rt_wadd(i64 %r8620, i64 %r8621, i64 7)
  store i64 %r8622, ptr %t8623
  %r8624 = load i64, ptr %t8623
  %r8625 = call i64 @rt_peek(i64 %r8624)
  store i64 %r8625, ptr %t8626
  %r8627 = load i64, ptr %t8626
  ret i64 %r8627
}
define i64 @rt_task_leave(i64 %a188,i64 %a189) {
entry:
  %t8628 = alloca i64
  %t8629 = alloca i64
  %t8631 = alloca i64
  %t8632 = alloca i64
  %t8636 = alloca i64
  %t8639 = alloca i64
  %t8642 = alloca i64
  %t8643 = alloca i64
  %t8646 = alloca i64
  %t8647 = alloca i64
  %t8652 = alloca i64
  %t8654 = alloca i64
  %t8659 = alloca i64
  %t8662 = alloca i64
  %t8663 = alloca i64
  %t8668 = alloca i64
  %t8670 = alloca i64
  %t8675 = alloca i64
  %t8678 = alloca i64
  %t8679 = alloca i64
  %t8684 = alloca i64
  %t8687 = alloca i64
  %t8692 = alloca i64
  %t8695 = alloca i64
  %t8696 = alloca i64
  %t8701 = alloca i64
  %t8711 = alloca i64
  %t8706 = alloca i64
  %t8713 = alloca i64
  %t8714 = alloca i64
  store i64 %a188, ptr %t8628
  store i64 %a189, ptr %t8629
  %r8630 = load i64, ptr %t8628
  store i64 %r8630, ptr %t8631
  store i64 16, ptr %t8632
  %r8633 = load i64, ptr %t8631
  %r8634 = load i64, ptr %t8632
  %r8635 = call i64 @rt_wadd(i64 %r8633, i64 %r8634, i64 7)
  store i64 %r8635, ptr %t8636
  %r8637 = load i64, ptr %t8636
  %r8638 = load i64, ptr %t8629
  store i64 %r8638, ptr %t8639
  %r8640 = load i64, ptr %t8639
  %r8641 = call i64 @rt_poke(i64 %r8637,i64 %r8640)
  store i64 %r8641, ptr %t8642
  store i64 3, ptr %t8643
  %r8644 = load i64, ptr %t8643
  %r8645 = call i64 @rt_shared(i64 %r8644)
  store i64 %r8645, ptr %t8646
  store i64 0, ptr %t8647
  %r8648 = load i64, ptr %t8646
  %r8649 = load i64, ptr %t8647
  %r8650 = icmp ne i64 %r8648, %r8649
  %r8651 = zext i1 %r8650 to i64
  store i64 %r8651, ptr %t8652
  %r8653 = load i64, ptr %t8652
  store i64 %r8653, ptr %t8654
  %r8655 = load i64, ptr %t8654
  %r8656 = icmp ne i64 %r8655, 0
  br i1 %r8656, label %L8657, label %L8658
L8657:
  store i64 4, ptr %t8659
  %r8660 = load i64, ptr %t8659
  %r8661 = call i64 @rt_st(i64 %r8660)
  store i64 %r8661, ptr %t8662
  store i64 0, ptr %t8663
  %r8664 = load i64, ptr %t8662
  %r8665 = load i64, ptr %t8663
  %r8666 = icmp ne i64 %r8664, %r8665
  %r8667 = zext i1 %r8666 to i64
  store i64 %r8667, ptr %t8668
  %r8669 = load i64, ptr %t8668
  store i64 %r8669, ptr %t8670
  %r8671 = load i64, ptr %t8670
  %r8672 = icmp ne i64 %r8671, 0
  br i1 %r8672, label %L8674, label %L8673
L8673:
  store i64 9, ptr %t8675
  %r8676 = load i64, ptr %t8675
  %r8677 = call i64 @rt_st(i64 %r8676)
  store i64 %r8677, ptr %t8678
  store i64 0, ptr %t8679
  %r8680 = load i64, ptr %t8678
  %r8681 = load i64, ptr %t8679
  %r8682 = icmp ne i64 %r8680, %r8681
  %r8683 = zext i1 %r8682 to i64
  store i64 %r8683, ptr %t8684
  %r8685 = load i64, ptr %t8684
  store i64 %r8685, ptr %t8670
  br label %L8674
L8674:
  %r8686 = load i64, ptr %t8670
  store i64 %r8686, ptr %t8687
  %r8688 = load i64, ptr %t8687
  %r8689 = icmp ne i64 %r8688, 0
  br i1 %r8689, label %L8691, label %L8690
L8690:
  store i64 10, ptr %t8692
  %r8693 = load i64, ptr %t8692
  %r8694 = call i64 @rt_st(i64 %r8693)
  store i64 %r8694, ptr %t8695
  store i64 0, ptr %t8696
  %r8697 = load i64, ptr %t8695
  %r8698 = load i64, ptr %t8696
  %r8699 = icmp ne i64 %r8697, %r8698
  %r8700 = zext i1 %r8699 to i64
  store i64 %r8700, ptr %t8701
  %r8702 = load i64, ptr %t8701
  store i64 %r8702, ptr %t8687
  br label %L8691
L8691:
  %r8703 = load i64, ptr %t8687
  store i64 %r8703, ptr %t8654
  br label %L8658
L8658:
  %r8704 = load i64, ptr %t8654
  %r8705 = icmp ne i64 %r8704, 0
  store i64 zeroinitializer, ptr %t8706
  br i1 %r8705, label %L8707, label %L8709
L8707:
  %r8710 = call i64 @rt_report_leak()
  store i64 %r8710, ptr %t8711
  store i64 0, ptr %t8706
  br label %L8709
L8709:
  %r8712 = call i64 @rt_free_tables()
  store i64 %r8712, ptr %t8713
  store i64 0, ptr %t8714
  %r8715 = load i64, ptr %t8714
  ret i64 %r8715
}
define i64 @rt_report_leak() {
entry:
  %t8717 = alloca i64
  %t8718 = alloca i64
  %t8721 = alloca i64
  %t8724 = alloca i64
  %t8726 = alloca i64
  %t8727 = alloca i64
  %t8730 = alloca i64
  %t8733 = alloca i64
  %t8735 = alloca i64
  %t8736 = alloca i64
  %t8739 = alloca i64
  %t8742 = alloca i64
  %t8743 = alloca i64
  %t8746 = alloca i64
  %r8716 = call i64 @rt_m_task_leak()
  store i64 %r8716, ptr %t8717
  store i64 4, ptr %t8718
  %r8719 = load i64, ptr %t8718
  %r8720 = call i64 @rt_st(i64 %r8719)
  store i64 %r8720, ptr %t8721
  %r8722 = load i64, ptr %t8721
  %r8723 = call i64 @rt_err_int(i64 %r8722)
  store i64 %r8723, ptr %t8724
  %r8725 = call i64 @rt_m_stats_b()
  store i64 %r8725, ptr %t8726
  store i64 9, ptr %t8727
  %r8728 = load i64, ptr %t8727
  %r8729 = call i64 @rt_st(i64 %r8728)
  store i64 %r8729, ptr %t8730
  %r8731 = load i64, ptr %t8730
  %r8732 = call i64 @rt_err_int(i64 %r8731)
  store i64 %r8732, ptr %t8733
  %r8734 = call i64 @rt_m_stats_c()
  store i64 %r8734, ptr %t8735
  store i64 10, ptr %t8736
  %r8737 = load i64, ptr %t8736
  %r8738 = call i64 @rt_st(i64 %r8737)
  store i64 %r8738, ptr %t8739
  %r8740 = load i64, ptr %t8739
  %r8741 = call i64 @rt_err_int(i64 %r8740)
  store i64 %r8741, ptr %t8742
  store i64 10, ptr %t8743
  %r8744 = load i64, ptr %t8743
  %r8745 = call i64 @rt_err(i64 %r8744)
  store i64 %r8745, ptr %t8746
  ret i64 0
}
define i64 @rt_free_tables() {
entry:
  %t8747 = alloca i64
  %t8750 = alloca i64
  %t8751 = alloca i64
  %t8756 = alloca i64
  %t8763 = alloca i64
  %t8766 = alloca i64
  %t8759 = alloca i64
  %t8769 = alloca i64
  %t8772 = alloca i64
  %t8773 = alloca i64
  %t8778 = alloca i64
  %t8785 = alloca i64
  %t8788 = alloca i64
  %t8781 = alloca i64
  %t8791 = alloca i64
  %t8793 = alloca i64
  %t8796 = alloca i64
  %t8797 = alloca i64
  %t8799 = alloca i64
  %t8802 = alloca i64
  store i64 0, ptr %t8747
  %r8748 = load i64, ptr %t8747
  %r8749 = call i64 @rt_st(i64 %r8748)
  store i64 %r8749, ptr %t8750
  store i64 0, ptr %t8751
  %r8752 = load i64, ptr %t8750
  %r8753 = load i64, ptr %t8751
  %r8754 = icmp ne i64 %r8752, %r8753
  %r8755 = zext i1 %r8754 to i64
  store i64 %r8755, ptr %t8756
  %r8757 = load i64, ptr %t8756
  %r8758 = icmp ne i64 %r8757, 0
  store i64 zeroinitializer, ptr %t8759
  br i1 %r8758, label %L8760, label %L8762
L8760:
  store i64 0, ptr %t8763
  %r8764 = load i64, ptr %t8763
  %r8765 = call i64 @rt_st(i64 %r8764)
  store i64 %r8765, ptr %t8766
  %r8767 = load i64, ptr %t8766
  %r8768 = load i64, ptr %t8766
  call void @free(i64 %r8768)
  store i64 0, ptr %t8759
  br label %L8762
L8762:
  store i64 5, ptr %t8769
  %r8770 = load i64, ptr %t8769
  %r8771 = call i64 @rt_st(i64 %r8770)
  store i64 %r8771, ptr %t8772
  store i64 0, ptr %t8773
  %r8774 = load i64, ptr %t8772
  %r8775 = load i64, ptr %t8773
  %r8776 = icmp ne i64 %r8774, %r8775
  %r8777 = zext i1 %r8776 to i64
  store i64 %r8777, ptr %t8778
  %r8779 = load i64, ptr %t8778
  %r8780 = icmp ne i64 %r8779, 0
  store i64 zeroinitializer, ptr %t8781
  br i1 %r8780, label %L8782, label %L8784
L8782:
  store i64 5, ptr %t8785
  %r8786 = load i64, ptr %t8785
  %r8787 = call i64 @rt_st(i64 %r8786)
  store i64 %r8787, ptr %t8788
  %r8789 = load i64, ptr %t8788
  %r8790 = load i64, ptr %t8788
  call void @free(i64 %r8790)
  store i64 0, ptr %t8781
  br label %L8784
L8784:
  store i64 0, ptr %t8791
  %r8792 = load i64, ptr %t8791
  store i64 0, ptr %t8793
  %r8794 = load i64, ptr %t8793
  %r8795 = call i64 @rt_set_st(i64 %r8792,i64 %r8794)
  store i64 %r8795, ptr %t8796
  store i64 5, ptr %t8797
  %r8798 = load i64, ptr %t8797
  store i64 0, ptr %t8799
  %r8800 = load i64, ptr %t8799
  %r8801 = call i64 @rt_set_st(i64 %r8798,i64 %r8800)
  store i64 %r8801, ptr %t8802
  ret i64 0
}
define i64 @rt_task_emit(i64 %a190,i64 %a191) {
entry:
  %t8803 = alloca i64
  %t8804 = alloca i64
  %t8806 = alloca i64
  %t8807 = alloca i64
  %t8811 = alloca i64
  %t8813 = alloca i64
  %t8815 = alloca i64
  %t8816 = alloca i64
  %t8821 = alloca i64
  %t8829 = alloca i64
  %t8831 = alloca i64
  %t8833 = alloca i64
  %t8824 = alloca i64
  %t8837 = alloca i64
  %t8840 = alloca i64
  %t8843 = alloca i64
  %t8845 = alloca i64
  %t8846 = alloca i64
  %t8850 = alloca i64
  %t8853 = alloca i64
  %t8856 = alloca i64
  %t8858 = alloca i64
  %t8859 = alloca i64
  %t8863 = alloca i64
  %t8865 = alloca i64
  %t8868 = alloca i64
  %t8870 = alloca i64
  %t8871 = alloca i64
  %t8874 = alloca i64
  %t8875 = alloca i64
  %t8880 = alloca i64
  %t8887 = alloca i64
  %t8890 = alloca i64
  %t8893 = alloca i64
  %t8894 = alloca i64
  %t8897 = alloca i64
  %t8898 = alloca i64
  %t8902 = alloca i64
  %t8905 = alloca i64
  %t8908 = alloca i64
  %t8883 = alloca i64
  %t8909 = alloca i64
  %t8912 = alloca i64
  %t8915 = alloca i64
  %t8917 = alloca i64
  %t8918 = alloca i64
  store i64 %a190, ptr %t8803
  store i64 %a191, ptr %t8804
  %r8805 = call i64 @rt_task_ready()
  store i64 %r8805, ptr %t8806
  store i64 24, ptr %t8807
  %r8808 = load i64, ptr %t8807
  %r8809 = load i64, ptr %t8807
  %r8810 = call i64 @malloc(i64 %r8809)
  store i64 %r8810, ptr %t8811
  %r8812 = load i64, ptr %t8811
  store i64 %r8812, ptr %t8813
  %r8814 = load i64, ptr %t8813
  store i64 %r8814, ptr %t8815
  store i64 0, ptr %t8816
  %r8817 = load i64, ptr %t8815
  %r8818 = load i64, ptr %t8816
  %r8819 = icmp eq i64 %r8817, %r8818
  %r8820 = zext i1 %r8819 to i64
  store i64 %r8820, ptr %t8821
  %r8822 = load i64, ptr %t8821
  %r8823 = icmp ne i64 %r8822, 0
  store i64 zeroinitializer, ptr %t8824
  br i1 %r8823, label %L8825, label %L8827
L8825:
  %r8828 = call i64 @rt_m_prefix()
  store i64 %r8828, ptr %t8829
  %r8830 = call i64 @rt_m_sig_alloc()
  store i64 %r8830, ptr %t8831
  %r8832 = call i64 @rt_task_fail()
  store i64 %r8832, ptr %t8833
  %r8834 = load i64, ptr %t8833
  ret i64 %r8834
L8835:
  store i64 0, ptr %t8824
  br label %L8827
L8827:
  %r8836 = load i64, ptr %t8813
  store i64 %r8836, ptr %t8837
  %r8838 = load i64, ptr %t8837
  %r8839 = load i64, ptr %t8803
  store i64 %r8839, ptr %t8840
  %r8841 = load i64, ptr %t8840
  %r8842 = call i64 @rt_poke(i64 %r8838,i64 %r8841)
  store i64 %r8842, ptr %t8843
  %r8844 = load i64, ptr %t8813
  store i64 %r8844, ptr %t8845
  store i64 8, ptr %t8846
  %r8847 = load i64, ptr %t8845
  %r8848 = load i64, ptr %t8846
  %r8849 = call i64 @rt_wadd(i64 %r8847, i64 %r8848, i64 7)
  store i64 %r8849, ptr %t8850
  %r8851 = load i64, ptr %t8850
  %r8852 = load i64, ptr %t8804
  store i64 %r8852, ptr %t8853
  %r8854 = load i64, ptr %t8853
  %r8855 = call i64 @rt_poke(i64 %r8851,i64 %r8854)
  store i64 %r8855, ptr %t8856
  %r8857 = load i64, ptr %t8813
  store i64 %r8857, ptr %t8858
  store i64 16, ptr %t8859
  %r8860 = load i64, ptr %t8858
  %r8861 = load i64, ptr %t8859
  %r8862 = call i64 @rt_wadd(i64 %r8860, i64 %r8861, i64 7)
  store i64 %r8862, ptr %t8863
  %r8864 = load i64, ptr %t8863
  store i64 0, ptr %t8865
  %r8866 = load i64, ptr %t8865
  %r8867 = call i64 @rt_poke(i64 %r8864,i64 %r8866)
  store i64 %r8867, ptr %t8868
  %r8869 = call i64 @rt_lock()
  store i64 %r8869, ptr %t8870
  store i64 1, ptr %t8871
  %r8872 = load i64, ptr %t8871
  %r8873 = call i64 @rt_shared(i64 %r8872)
  store i64 %r8873, ptr %t8874
  store i64 0, ptr %t8875
  %r8876 = load i64, ptr %t8874
  %r8877 = load i64, ptr %t8875
  %r8878 = icmp eq i64 %r8876, %r8877
  %r8879 = zext i1 %r8878 to i64
  store i64 %r8879, ptr %t8880
  %r8881 = load i64, ptr %t8880
  %r8882 = icmp ne i64 %r8881, 0
  store i64 zeroinitializer, ptr %t8883
  br i1 %r8882, label %L8884, label %L8885
L8884:
  store i64 0, ptr %t8887
  %r8888 = load i64, ptr %t8887
  %r8889 = load i64, ptr %t8813
  store i64 %r8889, ptr %t8890
  %r8891 = load i64, ptr %t8890
  %r8892 = call i64 @rt_set_shared(i64 %r8888,i64 %r8891)
  store i64 %r8892, ptr %t8893
  store i64 0, ptr %t8883
  br label %L8886
L8885:
  store i64 1, ptr %t8894
  %r8895 = load i64, ptr %t8894
  %r8896 = call i64 @rt_shared(i64 %r8895)
  store i64 %r8896, ptr %t8897
  store i64 16, ptr %t8898
  %r8899 = load i64, ptr %t8897
  %r8900 = load i64, ptr %t8898
  %r8901 = call i64 @rt_wadd(i64 %r8899, i64 %r8900, i64 7)
  store i64 %r8901, ptr %t8902
  %r8903 = load i64, ptr %t8902
  %r8904 = load i64, ptr %t8813
  store i64 %r8904, ptr %t8905
  %r8906 = load i64, ptr %t8905
  %r8907 = call i64 @rt_poke(i64 %r8903,i64 %r8906)
  store i64 %r8907, ptr %t8908
  store i64 0, ptr %t8883
  br label %L8886
L8886:
  store i64 1, ptr %t8909
  %r8910 = load i64, ptr %t8909
  %r8911 = load i64, ptr %t8813
  store i64 %r8911, ptr %t8912
  %r8913 = load i64, ptr %t8912
  %r8914 = call i64 @rt_set_shared(i64 %r8910,i64 %r8913)
  store i64 %r8914, ptr %t8915
  call void @tr_wake()
  %r8916 = call i64 @rt_unlock()
  store i64 %r8916, ptr %t8917
  store i64 0, ptr %t8918
  %r8919 = load i64, ptr %t8918
  ret i64 %r8919
}
define i64 @rt_task_listen(i64 %a192) {
entry:
  %t8920 = alloca i64
  %t8922 = alloca i64
  %t8924 = alloca i64
  %t8927 = alloca i64
  %t8929 = alloca i64
  %t8930 = alloca i64
  %t8933 = alloca i64
  %t8935 = alloca i64
  %t8940 = alloca i64
  %t8941 = alloca i64
  %t8946 = alloca i64
  %t8950 = alloca i64
  %t8953 = alloca i64
  %t8955 = alloca i64
  %t8960 = alloca i64
  %t8968 = alloca i64
  %t8969 = alloca i64
  %t8974 = alloca i64
  %t8981 = alloca i64
  %t8984 = alloca i64
  %t8985 = alloca i64
  %t8989 = alloca i64
  %t8992 = alloca i64
  %t8995 = alloca i64
  %t8997 = alloca i64
  %t8998 = alloca i64
  %t9002 = alloca i64
  %t9005 = alloca i64
  %t9006 = alloca i64
  %t9010 = alloca i64
  %t9013 = alloca i64
  %t9016 = alloca i64
  %t8977 = alloca i64
  %t9017 = alloca i64
  %t9020 = alloca i64
  %t9022 = alloca i64
  %t9027 = alloca i64
  %t9034 = alloca i64
  %t9037 = alloca i64
  %t9040 = alloca i64
  %t9030 = alloca i64
  %t9042 = alloca i64
  %t9043 = alloca i64
  %t9047 = alloca i64
  %t9050 = alloca i64
  %t9052 = alloca i64
  %t9054 = alloca i64
  %t9058 = alloca i64
  %t9060 = alloca i64
  %t8963 = alloca i64
  %t9064 = alloca i64
  %t9067 = alloca i64
  %t9068 = alloca i64
  %t9072 = alloca i64
  %t9075 = alloca i64
  %t9078 = alloca i64
  %t9080 = alloca i64
  %t9082 = alloca i64
  %t9083 = alloca i64
  %t9088 = alloca i64
  %t9096 = alloca i64
  %t9098 = alloca i64
  %t9100 = alloca i64
  %t9102 = alloca i64
  %t9091 = alloca i64
  store i64 %a192, ptr %t8920
  %r8921 = call i64 @rt_task_ready()
  store i64 %r8921, ptr %t8922
  %r8923 = call i64 @rt_lock()
  store i64 %r8923, ptr %t8924
  br label %L8925
L8925:
  store i64 0, ptr %t8927
  %r8928 = load i64, ptr %t8927
  store i64 %r8928, ptr %t8929
  store i64 0, ptr %t8930
  %r8931 = load i64, ptr %t8930
  %r8932 = call i64 @rt_shared(i64 %r8931)
  store i64 %r8932, ptr %t8933
  %r8934 = load i64, ptr %t8933
  store i64 %r8934, ptr %t8935
  br label %L8936
L8936:
  %r8939 = load i64, ptr %t8935
  store i64 %r8939, ptr %t8940
  store i64 0, ptr %t8941
  %r8942 = load i64, ptr %t8940
  %r8943 = load i64, ptr %t8941
  %r8944 = icmp ne i64 %r8942, %r8943
  %r8945 = zext i1 %r8944 to i64
  store i64 %r8945, ptr %t8946
  %r8947 = load i64, ptr %t8946
  %r8948 = icmp ne i64 %r8947, 0
  br i1 %r8948, label %L8937, label %L8938
L8937:
  %r8949 = load i64, ptr %t8935
  store i64 %r8949, ptr %t8950
  %r8951 = load i64, ptr %t8950
  %r8952 = call i64 @rt_peek(i64 %r8951)
  store i64 %r8952, ptr %t8953
  %r8954 = load i64, ptr %t8920
  store i64 %r8954, ptr %t8955
  %r8956 = load i64, ptr %t8953
  %r8957 = load i64, ptr %t8955
  %r8958 = icmp eq i64 %r8956, %r8957
  %r8959 = zext i1 %r8958 to i64
  store i64 %r8959, ptr %t8960
  %r8961 = load i64, ptr %t8960
  %r8962 = icmp ne i64 %r8961, 0
  store i64 zeroinitializer, ptr %t8963
  br i1 %r8962, label %L8964, label %L8966
L8964:
  %r8967 = load i64, ptr %t8929
  store i64 %r8967, ptr %t8968
  store i64 0, ptr %t8969
  %r8970 = load i64, ptr %t8968
  %r8971 = load i64, ptr %t8969
  %r8972 = icmp eq i64 %r8970, %r8971
  %r8973 = zext i1 %r8972 to i64
  store i64 %r8973, ptr %t8974
  %r8975 = load i64, ptr %t8974
  %r8976 = icmp ne i64 %r8975, 0
  store i64 zeroinitializer, ptr %t8977
  br i1 %r8976, label %L8978, label %L8979
L8978:
  store i64 0, ptr %t8981
  %r8982 = load i64, ptr %t8981
  %r8983 = load i64, ptr %t8935
  store i64 %r8983, ptr %t8984
  store i64 16, ptr %t8985
  %r8986 = load i64, ptr %t8984
  %r8987 = load i64, ptr %t8985
  %r8988 = call i64 @rt_wadd(i64 %r8986, i64 %r8987, i64 7)
  store i64 %r8988, ptr %t8989
  %r8990 = load i64, ptr %t8989
  %r8991 = call i64 @rt_peek(i64 %r8990)
  store i64 %r8991, ptr %t8992
  %r8993 = load i64, ptr %t8992
  %r8994 = call i64 @rt_set_shared(i64 %r8982,i64 %r8993)
  store i64 %r8994, ptr %t8995
  store i64 0, ptr %t8977
  br label %L8980
L8979:
  %r8996 = load i64, ptr %t8929
  store i64 %r8996, ptr %t8997
  store i64 16, ptr %t8998
  %r8999 = load i64, ptr %t8997
  %r9000 = load i64, ptr %t8998
  %r9001 = call i64 @rt_wadd(i64 %r8999, i64 %r9000, i64 7)
  store i64 %r9001, ptr %t9002
  %r9003 = load i64, ptr %t9002
  %r9004 = load i64, ptr %t8935
  store i64 %r9004, ptr %t9005
  store i64 16, ptr %t9006
  %r9007 = load i64, ptr %t9005
  %r9008 = load i64, ptr %t9006
  %r9009 = call i64 @rt_wadd(i64 %r9007, i64 %r9008, i64 7)
  store i64 %r9009, ptr %t9010
  %r9011 = load i64, ptr %t9010
  %r9012 = call i64 @rt_peek(i64 %r9011)
  store i64 %r9012, ptr %t9013
  %r9014 = load i64, ptr %t9013
  %r9015 = call i64 @rt_poke(i64 %r9003,i64 %r9014)
  store i64 %r9015, ptr %t9016
  store i64 0, ptr %t8977
  br label %L8980
L8980:
  store i64 1, ptr %t9017
  %r9018 = load i64, ptr %t9017
  %r9019 = call i64 @rt_shared(i64 %r9018)
  store i64 %r9019, ptr %t9020
  %r9021 = load i64, ptr %t8935
  store i64 %r9021, ptr %t9022
  %r9023 = load i64, ptr %t9020
  %r9024 = load i64, ptr %t9022
  %r9025 = icmp eq i64 %r9023, %r9024
  %r9026 = zext i1 %r9025 to i64
  store i64 %r9026, ptr %t9027
  %r9028 = load i64, ptr %t9027
  %r9029 = icmp ne i64 %r9028, 0
  store i64 zeroinitializer, ptr %t9030
  br i1 %r9029, label %L9031, label %L9033
L9031:
  store i64 1, ptr %t9034
  %r9035 = load i64, ptr %t9034
  %r9036 = load i64, ptr %t8929
  store i64 %r9036, ptr %t9037
  %r9038 = load i64, ptr %t9037
  %r9039 = call i64 @rt_set_shared(i64 %r9035,i64 %r9038)
  store i64 %r9039, ptr %t9040
  store i64 0, ptr %t9030
  br label %L9033
L9033:
  %r9041 = load i64, ptr %t8935
  store i64 %r9041, ptr %t9042
  store i64 8, ptr %t9043
  %r9044 = load i64, ptr %t9042
  %r9045 = load i64, ptr %t9043
  %r9046 = call i64 @rt_wadd(i64 %r9044, i64 %r9045, i64 7)
  store i64 %r9046, ptr %t9047
  %r9048 = load i64, ptr %t9047
  %r9049 = call i64 @rt_peek(i64 %r9048)
  store i64 %r9049, ptr %t9050
  %r9051 = load i64, ptr %t9050
  store i64 %r9051, ptr %t9052
  %r9053 = load i64, ptr %t8935
  store i64 %r9053, ptr %t9054
  %r9055 = load i64, ptr %t9054
  %r9056 = load i64, ptr %t9054
  call void @free(i64 %r9056)
  %r9057 = call i64 @rt_unlock()
  store i64 %r9057, ptr %t9058
  %r9059 = load i64, ptr %t9052
  store i64 %r9059, ptr %t9060
  %r9061 = load i64, ptr %t9060
  ret i64 %r9061
L9062:
  store i64 0, ptr %t8963
  br label %L8966
L8966:
  %r9063 = load i64, ptr %t8935
  store i64 %r9063, ptr %t9064
  %r9065 = load i64, ptr %t9064
  store i64 %r9065, ptr %t8929
  %r9066 = load i64, ptr %t8935
  store i64 %r9066, ptr %t9067
  store i64 16, ptr %t9068
  %r9069 = load i64, ptr %t9067
  %r9070 = load i64, ptr %t9068
  %r9071 = call i64 @rt_wadd(i64 %r9069, i64 %r9070, i64 7)
  store i64 %r9071, ptr %t9072
  %r9073 = load i64, ptr %t9072
  %r9074 = call i64 @rt_peek(i64 %r9073)
  store i64 %r9074, ptr %t9075
  %r9076 = load i64, ptr %t9075
  store i64 %r9076, ptr %t8935
  br label %L8936
L8938:
  %r9077 = call i64 @tr_wait()
  store i64 %r9077, ptr %t9078
  %r9079 = load i64, ptr %t9078
  store i64 %r9079, ptr %t9080
  %r9081 = load i64, ptr %t9080
  store i64 %r9081, ptr %t9082
  store i64 0, ptr %t9083
  %r9084 = load i64, ptr %t9082
  %r9085 = load i64, ptr %t9083
  %r9086 = icmp eq i64 %r9084, %r9085
  %r9087 = zext i1 %r9086 to i64
  store i64 %r9087, ptr %t9088
  %r9089 = load i64, ptr %t9088
  %r9090 = icmp ne i64 %r9089, 0
  store i64 zeroinitializer, ptr %t9091
  br i1 %r9090, label %L9092, label %L9094
L9092:
  %r9095 = call i64 @rt_unlock()
  store i64 %r9095, ptr %t9096
  %r9097 = call i64 @rt_m_prefix()
  store i64 %r9097, ptr %t9098
  %r9099 = call i64 @rt_m_sig_wait()
  store i64 %r9099, ptr %t9100
  %r9101 = call i64 @rt_task_fail()
  store i64 %r9101, ptr %t9102
  %r9103 = load i64, ptr %t9102
  ret i64 %r9103
L9104:
  store i64 0, ptr %t9091
  br label %L9094
L9094:
  br label %L8925
L8926:
  ret i64 0
}
@train_zero = private constant [1 x i64] zeroinitializer

