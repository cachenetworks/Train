declare i64 @rt_add(i64, i64)
declare i64 @rt_add_accumulate(i64, i64)
declare i64 @rt_sub(i64, i64)
declare i64 @rt_mul(i64, i64)
declare i64 @rt_uadd(i64, i64)
declare i64 @rt_usub(i64, i64)
declare i64 @rt_umul(i64, i64)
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
declare i64 @tr_vec_get_word(i64, i64)
declare i64 @tr_vec_set_word(i64, i64, i64)
declare void @tr_vec_materialize(i64)
declare i64 @tr_vec_all_equal(i64, i64, i64)
declare i64 @tr_str_slot(i64)
declare void @tr_utf8_write(i64, i64, i64)
declare i64 @tr_str_try_append_char(i64, i64)
declare void @tr_str_cache_take(i64)
declare i64 @tr_str_cache_put(i64, i64)
declare i64 @tr_str_cache_clear()
declare i64 @tr_record_box_alloc(i64)
declare void @tr_record_box_release(i64)
declare i64 @tr_at(i64, i64, i64)
declare i64 @tr_peek8(i64)
declare void @tr_poke8(i64, i64)
declare i64 @tr_peek64(i64)
declare void @tr_poke64(i64, i64)
declare i64 @tr_call2(i64, i64, i64)
declare void @tr_call2v(i64, i64, i64)
declare i64 @tr_udiv10(i64)
declare i64 @tr_urem10(i64)
declare void @tr_decimal_write(i64, i64, i64)
declare void @tr_err(i64)
declare i64 @tr_stats_wanted()
declare void @tr_at_exit()
declare i64 @tr_fclass(i64)
declare i64 @tr_fwiden(i64)
declare i64 @tr_fmt_g(i64, i64, i64, i64)
declare i64 @tr_strtod(i64)
declare i64 @tr_fsame(i64, i64, i64)
declare i64 @tr_shared()
declare void @tr_panic_prefix()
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
define i64 @rt_peek8(i64 %a75) {
entry:
  %t150 = alloca i64
  %t152 = alloca i64
  %t156 = alloca i64
  store i64 %a75, ptr %t150
  %r151 = load i64, ptr %t150
  store i64 %r151, ptr %t152
  %r153 = load i64, ptr %t152
  %r154 = load i64, ptr %t152
  %r155 = call i64 @tr_peek8(i64 %r154)
  store i64 %r155, ptr %t156
  %r157 = load i64, ptr %t156
  ret i64 %r157
}
define i64 @rt_poke8(i64 %a76,i64 %a77) {
entry:
  %t158 = alloca i64
  %t159 = alloca i64
  %t161 = alloca i64
  %t164 = alloca i64
  store i64 %a76, ptr %t158
  store i64 %a77, ptr %t159
  %r160 = load i64, ptr %t158
  store i64 %r160, ptr %t161
  %r162 = load i64, ptr %t161
  %r163 = load i64, ptr %t159
  store i64 %r163, ptr %t164
  %r165 = load i64, ptr %t164
  %r166 = load i64, ptr %t161
  %r167 = load i64, ptr %t164
  call void @tr_poke8(i64 %r166, i64 %r167)
  ret i64 0
}
define i64 @rt_peek(i64 %a78) {
entry:
  %t168 = alloca i64
  %t170 = alloca i64
  %t174 = alloca i64
  store i64 %a78, ptr %t168
  %r169 = load i64, ptr %t168
  store i64 %r169, ptr %t170
  %r171 = load i64, ptr %t170
  %r172 = load i64, ptr %t170
  %r173 = call i64 @tr_peek64(i64 %r172)
  store i64 %r173, ptr %t174
  %r175 = load i64, ptr %t174
  ret i64 %r175
}
define i64 @rt_poke(i64 %a79,i64 %a80) {
entry:
  %t176 = alloca i64
  %t177 = alloca i64
  %t179 = alloca i64
  %t182 = alloca i64
  store i64 %a79, ptr %t176
  store i64 %a80, ptr %t177
  %r178 = load i64, ptr %t176
  store i64 %r178, ptr %t179
  %r180 = load i64, ptr %t179
  %r181 = load i64, ptr %t177
  store i64 %r181, ptr %t182
  %r183 = load i64, ptr %t182
  %r184 = load i64, ptr %t179
  %r185 = load i64, ptr %t182
  call void @tr_poke64(i64 %r184, i64 %r185)
  ret i64 0
}
define i64 @rt_at(i64 %a81,i64 %a82) {
entry:
  %t186 = alloca i64
  %t187 = alloca i64
  %t189 = alloca i64
  %t192 = alloca i64
  %t194 = alloca i64
  %t200 = alloca i64
  store i64 %a81, ptr %t186
  store i64 %a82, ptr %t187
  %r188 = load i64, ptr %t186
  store i64 %r188, ptr %t189
  %r190 = load i64, ptr %t189
  %r191 = load i64, ptr %t187
  store i64 %r191, ptr %t192
  %r193 = load i64, ptr %t192
  store i64 8, ptr %t194
  %r195 = load i64, ptr %t194
  %r196 = load i64, ptr %t189
  %r197 = load i64, ptr %t192
  %r198 = load i64, ptr %t194
  %r199 = call i64 @tr_at(i64 %r196, i64 %r197, i64 %r198)
  store i64 %r199, ptr %t200
  %r201 = load i64, ptr %t200
  ret i64 %r201
}
define i64 @rt_slot(i64 %a83,i64 %a84,i64 %a85) {
entry:
  %t202 = alloca i64
  %t203 = alloca i64
  %t204 = alloca i64
  %t206 = alloca i64
  %t209 = alloca i64
  %t212 = alloca i64
  %t218 = alloca i64
  store i64 %a83, ptr %t202
  store i64 %a84, ptr %t203
  store i64 %a85, ptr %t204
  %r205 = load i64, ptr %t202
  store i64 %r205, ptr %t206
  %r207 = load i64, ptr %t206
  %r208 = load i64, ptr %t203
  store i64 %r208, ptr %t209
  %r210 = load i64, ptr %t209
  %r211 = load i64, ptr %t204
  store i64 %r211, ptr %t212
  %r213 = load i64, ptr %t212
  %r214 = load i64, ptr %t206
  %r215 = load i64, ptr %t209
  %r216 = load i64, ptr %t212
  %r217 = call i64 @tr_at(i64 %r214, i64 %r215, i64 %r216)
  store i64 %r217, ptr %t218
  %r219 = load i64, ptr %t218
  ret i64 %r219
}
define i64 @rt_err(i64 %a86) {
entry:
  %t220 = alloca i64
  %t222 = alloca i64
  store i64 %a86, ptr %t220
  %r221 = load i64, ptr %t220
  store i64 %r221, ptr %t222
  %r223 = load i64, ptr %t222
  %r224 = load i64, ptr %t222
  call void @tr_err(i64 %r224)
  ret i64 0
}
define i64 @rt_quit(i64 %a87) {
entry:
  %t225 = alloca i64
  %t227 = alloca i64
  store i64 %a87, ptr %t225
  %r226 = load i64, ptr %t225
  store i64 %r226, ptr %t227
  %r228 = load i64, ptr %t227
  %r229 = load i64, ptr %t227
  %r230 = trunc i64 %r229 to i32
  call void @exit(i32 %r230)
  ret i64 0
}
define i64 @rt_st(i64 %a88) {
entry:
  %t231 = alloca i64
  %t233 = alloca i64
  %t235 = alloca i64
  %t237 = alloca i64
  %t240 = alloca i64
  %t243 = alloca i64
  %t246 = alloca i64
  store i64 %a88, ptr %t231
  %r232 = call i64 @tr_state()
  store i64 %r232, ptr %t233
  %r234 = load i64, ptr %t233
  store i64 %r234, ptr %t235
  %r236 = load i64, ptr %t235
  store i64 %r236, ptr %t237
  %r238 = load i64, ptr %t237
  %r239 = load i64, ptr %t231
  store i64 %r239, ptr %t240
  %r241 = load i64, ptr %t240
  %r242 = call i64 @rt_at(i64 %r238,i64 %r241)
  store i64 %r242, ptr %t243
  %r244 = load i64, ptr %t243
  %r245 = call i64 @rt_peek(i64 %r244)
  store i64 %r245, ptr %t246
  %r247 = load i64, ptr %t246
  ret i64 %r247
}
define i64 @rt_set_st(i64 %a89,i64 %a90) {
entry:
  %t248 = alloca i64
  %t249 = alloca i64
  %t251 = alloca i64
  %t253 = alloca i64
  %t255 = alloca i64
  %t258 = alloca i64
  %t261 = alloca i64
  %t264 = alloca i64
  %t267 = alloca i64
  store i64 %a89, ptr %t248
  store i64 %a90, ptr %t249
  %r250 = call i64 @tr_state()
  store i64 %r250, ptr %t251
  %r252 = load i64, ptr %t251
  store i64 %r252, ptr %t253
  %r254 = load i64, ptr %t253
  store i64 %r254, ptr %t255
  %r256 = load i64, ptr %t255
  %r257 = load i64, ptr %t248
  store i64 %r257, ptr %t258
  %r259 = load i64, ptr %t258
  %r260 = call i64 @rt_at(i64 %r256,i64 %r259)
  store i64 %r260, ptr %t261
  %r262 = load i64, ptr %t261
  %r263 = load i64, ptr %t249
  store i64 %r263, ptr %t264
  %r265 = load i64, ptr %t264
  %r266 = call i64 @rt_poke(i64 %r262,i64 %r265)
  store i64 %r266, ptr %t267
  ret i64 0
}
define i64 @rt_m_alloc() {
entry:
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
  %t328 = alloca i64
  %t331 = alloca i64
  %t332 = alloca i64
  %t335 = alloca i64
  store i64 97, ptr %t268
  %r269 = load i64, ptr %t268
  %r270 = call i64 @rt_err(i64 %r269)
  store i64 %r270, ptr %t271
  store i64 108, ptr %t272
  %r273 = load i64, ptr %t272
  %r274 = call i64 @rt_err(i64 %r273)
  store i64 %r274, ptr %t275
  store i64 108, ptr %t276
  %r277 = load i64, ptr %t276
  %r278 = call i64 @rt_err(i64 %r277)
  store i64 %r278, ptr %t279
  store i64 111, ptr %t280
  %r281 = load i64, ptr %t280
  %r282 = call i64 @rt_err(i64 %r281)
  store i64 %r282, ptr %t283
  store i64 99, ptr %t284
  %r285 = load i64, ptr %t284
  %r286 = call i64 @rt_err(i64 %r285)
  store i64 %r286, ptr %t287
  store i64 97, ptr %t288
  %r289 = load i64, ptr %t288
  %r290 = call i64 @rt_err(i64 %r289)
  store i64 %r290, ptr %t291
  store i64 116, ptr %t292
  %r293 = load i64, ptr %t292
  %r294 = call i64 @rt_err(i64 %r293)
  store i64 %r294, ptr %t295
  store i64 105, ptr %t296
  %r297 = load i64, ptr %t296
  %r298 = call i64 @rt_err(i64 %r297)
  store i64 %r298, ptr %t299
  store i64 111, ptr %t300
  %r301 = load i64, ptr %t300
  %r302 = call i64 @rt_err(i64 %r301)
  store i64 %r302, ptr %t303
  store i64 110, ptr %t304
  %r305 = load i64, ptr %t304
  %r306 = call i64 @rt_err(i64 %r305)
  store i64 %r306, ptr %t307
  store i64 32, ptr %t308
  %r309 = load i64, ptr %t308
  %r310 = call i64 @rt_err(i64 %r309)
  store i64 %r310, ptr %t311
  store i64 102, ptr %t312
  %r313 = load i64, ptr %t312
  %r314 = call i64 @rt_err(i64 %r313)
  store i64 %r314, ptr %t315
  store i64 97, ptr %t316
  %r317 = load i64, ptr %t316
  %r318 = call i64 @rt_err(i64 %r317)
  store i64 %r318, ptr %t319
  store i64 105, ptr %t320
  %r321 = load i64, ptr %t320
  %r322 = call i64 @rt_err(i64 %r321)
  store i64 %r322, ptr %t323
  store i64 108, ptr %t324
  %r325 = load i64, ptr %t324
  %r326 = call i64 @rt_err(i64 %r325)
  store i64 %r326, ptr %t327
  store i64 101, ptr %t328
  %r329 = load i64, ptr %t328
  %r330 = call i64 @rt_err(i64 %r329)
  store i64 %r330, ptr %t331
  store i64 100, ptr %t332
  %r333 = load i64, ptr %t332
  %r334 = call i64 @rt_err(i64 %r333)
  store i64 %r334, ptr %t335
  ret i64 0
}
define i64 @rt_m_drop_hook() {
entry:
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
  store i64 109, ptr %t336
  %r337 = load i64, ptr %t336
  %r338 = call i64 @rt_err(i64 %r337)
  store i64 %r338, ptr %t339
  store i64 105, ptr %t340
  %r341 = load i64, ptr %t340
  %r342 = call i64 @rt_err(i64 %r341)
  store i64 %r342, ptr %t343
  store i64 115, ptr %t344
  %r345 = load i64, ptr %t344
  %r346 = call i64 @rt_err(i64 %r345)
  store i64 %r346, ptr %t347
  store i64 115, ptr %t348
  %r349 = load i64, ptr %t348
  %r350 = call i64 @rt_err(i64 %r349)
  store i64 %r350, ptr %t351
  store i64 105, ptr %t352
  %r353 = load i64, ptr %t352
  %r354 = call i64 @rt_err(i64 %r353)
  store i64 %r354, ptr %t355
  store i64 110, ptr %t356
  %r357 = load i64, ptr %t356
  %r358 = call i64 @rt_err(i64 %r357)
  store i64 %r358, ptr %t359
  store i64 103, ptr %t360
  %r361 = load i64, ptr %t360
  %r362 = call i64 @rt_err(i64 %r361)
  store i64 %r362, ptr %t363
  store i64 32, ptr %t364
  %r365 = load i64, ptr %t364
  %r366 = call i64 @rt_err(i64 %r365)
  store i64 %r366, ptr %t367
  store i64 100, ptr %t368
  %r369 = load i64, ptr %t368
  %r370 = call i64 @rt_err(i64 %r369)
  store i64 %r370, ptr %t371
  store i64 114, ptr %t372
  %r373 = load i64, ptr %t372
  %r374 = call i64 @rt_err(i64 %r373)
  store i64 %r374, ptr %t375
  store i64 111, ptr %t376
  %r377 = load i64, ptr %t376
  %r378 = call i64 @rt_err(i64 %r377)
  store i64 %r378, ptr %t379
  store i64 112, ptr %t380
  %r381 = load i64, ptr %t380
  %r382 = call i64 @rt_err(i64 %r381)
  store i64 %r382, ptr %t383
  store i64 32, ptr %t384
  %r385 = load i64, ptr %t384
  %r386 = call i64 @rt_err(i64 %r385)
  store i64 %r386, ptr %t387
  store i64 104, ptr %t388
  %r389 = load i64, ptr %t388
  %r390 = call i64 @rt_err(i64 %r389)
  store i64 %r390, ptr %t391
  store i64 111, ptr %t392
  %r393 = load i64, ptr %t392
  %r394 = call i64 @rt_err(i64 %r393)
  store i64 %r394, ptr %t395
  store i64 111, ptr %t396
  %r397 = load i64, ptr %t396
  %r398 = call i64 @rt_err(i64 %r397)
  store i64 %r398, ptr %t399
  store i64 107, ptr %t400
  %r401 = load i64, ptr %t400
  %r402 = call i64 @rt_err(i64 %r401)
  store i64 %r402, ptr %t403
  ret i64 0
}
define i64 @rt_m_copy_hook() {
entry:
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
  store i64 109, ptr %t404
  %r405 = load i64, ptr %t404
  %r406 = call i64 @rt_err(i64 %r405)
  store i64 %r406, ptr %t407
  store i64 105, ptr %t408
  %r409 = load i64, ptr %t408
  %r410 = call i64 @rt_err(i64 %r409)
  store i64 %r410, ptr %t411
  store i64 115, ptr %t412
  %r413 = load i64, ptr %t412
  %r414 = call i64 @rt_err(i64 %r413)
  store i64 %r414, ptr %t415
  store i64 115, ptr %t416
  %r417 = load i64, ptr %t416
  %r418 = call i64 @rt_err(i64 %r417)
  store i64 %r418, ptr %t419
  store i64 105, ptr %t420
  %r421 = load i64, ptr %t420
  %r422 = call i64 @rt_err(i64 %r421)
  store i64 %r422, ptr %t423
  store i64 110, ptr %t424
  %r425 = load i64, ptr %t424
  %r426 = call i64 @rt_err(i64 %r425)
  store i64 %r426, ptr %t427
  store i64 103, ptr %t428
  %r429 = load i64, ptr %t428
  %r430 = call i64 @rt_err(i64 %r429)
  store i64 %r430, ptr %t431
  store i64 32, ptr %t432
  %r433 = load i64, ptr %t432
  %r434 = call i64 @rt_err(i64 %r433)
  store i64 %r434, ptr %t435
  store i64 99, ptr %t436
  %r437 = load i64, ptr %t436
  %r438 = call i64 @rt_err(i64 %r437)
  store i64 %r438, ptr %t439
  store i64 111, ptr %t440
  %r441 = load i64, ptr %t440
  %r442 = call i64 @rt_err(i64 %r441)
  store i64 %r442, ptr %t443
  store i64 112, ptr %t444
  %r445 = load i64, ptr %t444
  %r446 = call i64 @rt_err(i64 %r445)
  store i64 %r446, ptr %t447
  store i64 121, ptr %t448
  %r449 = load i64, ptr %t448
  %r450 = call i64 @rt_err(i64 %r449)
  store i64 %r450, ptr %t451
  store i64 32, ptr %t452
  %r453 = load i64, ptr %t452
  %r454 = call i64 @rt_err(i64 %r453)
  store i64 %r454, ptr %t455
  store i64 104, ptr %t456
  %r457 = load i64, ptr %t456
  %r458 = call i64 @rt_err(i64 %r457)
  store i64 %r458, ptr %t459
  store i64 111, ptr %t460
  %r461 = load i64, ptr %t460
  %r462 = call i64 @rt_err(i64 %r461)
  store i64 %r462, ptr %t463
  store i64 111, ptr %t464
  %r465 = load i64, ptr %t464
  %r466 = call i64 @rt_err(i64 %r465)
  store i64 %r466, ptr %t467
  store i64 107, ptr %t468
  %r469 = load i64, ptr %t468
  %r470 = call i64 @rt_err(i64 %r469)
  store i64 %r470, ptr %t471
  ret i64 0
}
define i64 @rt_m_vec_index() {
entry:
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
  store i64 118, ptr %t472
  %r473 = load i64, ptr %t472
  %r474 = call i64 @rt_err(i64 %r473)
  store i64 %r474, ptr %t475
  store i64 101, ptr %t476
  %r477 = load i64, ptr %t476
  %r478 = call i64 @rt_err(i64 %r477)
  store i64 %r478, ptr %t479
  store i64 99, ptr %t480
  %r481 = load i64, ptr %t480
  %r482 = call i64 @rt_err(i64 %r481)
  store i64 %r482, ptr %t483
  store i64 32, ptr %t484
  %r485 = load i64, ptr %t484
  %r486 = call i64 @rt_err(i64 %r485)
  store i64 %r486, ptr %t487
  store i64 105, ptr %t488
  %r489 = load i64, ptr %t488
  %r490 = call i64 @rt_err(i64 %r489)
  store i64 %r490, ptr %t491
  store i64 110, ptr %t492
  %r493 = load i64, ptr %t492
  %r494 = call i64 @rt_err(i64 %r493)
  store i64 %r494, ptr %t495
  store i64 100, ptr %t496
  %r497 = load i64, ptr %t496
  %r498 = call i64 @rt_err(i64 %r497)
  store i64 %r498, ptr %t499
  store i64 101, ptr %t500
  %r501 = load i64, ptr %t500
  %r502 = call i64 @rt_err(i64 %r501)
  store i64 %r502, ptr %t503
  store i64 120, ptr %t504
  %r505 = load i64, ptr %t504
  %r506 = call i64 @rt_err(i64 %r505)
  store i64 %r506, ptr %t507
  store i64 32, ptr %t508
  %r509 = load i64, ptr %t508
  %r510 = call i64 @rt_err(i64 %r509)
  store i64 %r510, ptr %t511
  store i64 111, ptr %t512
  %r513 = load i64, ptr %t512
  %r514 = call i64 @rt_err(i64 %r513)
  store i64 %r514, ptr %t515
  store i64 117, ptr %t516
  %r517 = load i64, ptr %t516
  %r518 = call i64 @rt_err(i64 %r517)
  store i64 %r518, ptr %t519
  store i64 116, ptr %t520
  %r521 = load i64, ptr %t520
  %r522 = call i64 @rt_err(i64 %r521)
  store i64 %r522, ptr %t523
  store i64 32, ptr %t524
  %r525 = load i64, ptr %t524
  %r526 = call i64 @rt_err(i64 %r525)
  store i64 %r526, ptr %t527
  store i64 111, ptr %t528
  %r529 = load i64, ptr %t528
  %r530 = call i64 @rt_err(i64 %r529)
  store i64 %r530, ptr %t531
  store i64 102, ptr %t532
  %r533 = load i64, ptr %t532
  %r534 = call i64 @rt_err(i64 %r533)
  store i64 %r534, ptr %t535
  store i64 32, ptr %t536
  %r537 = load i64, ptr %t536
  %r538 = call i64 @rt_err(i64 %r537)
  store i64 %r538, ptr %t539
  store i64 114, ptr %t540
  %r541 = load i64, ptr %t540
  %r542 = call i64 @rt_err(i64 %r541)
  store i64 %r542, ptr %t543
  store i64 97, ptr %t544
  %r545 = load i64, ptr %t544
  %r546 = call i64 @rt_err(i64 %r545)
  store i64 %r546, ptr %t547
  store i64 110, ptr %t548
  %r549 = load i64, ptr %t548
  %r550 = call i64 @rt_err(i64 %r549)
  store i64 %r550, ptr %t551
  store i64 103, ptr %t552
  %r553 = load i64, ptr %t552
  %r554 = call i64 @rt_err(i64 %r553)
  store i64 %r554, ptr %t555
  store i64 101, ptr %t556
  %r557 = load i64, ptr %t556
  %r558 = call i64 @rt_err(i64 %r557)
  store i64 %r558, ptr %t559
  ret i64 0
}
define i64 @rt_m_pop() {
entry:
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
  store i64 112, ptr %t560
  %r561 = load i64, ptr %t560
  %r562 = call i64 @rt_err(i64 %r561)
  store i64 %r562, ptr %t563
  store i64 111, ptr %t564
  %r565 = load i64, ptr %t564
  %r566 = call i64 @rt_err(i64 %r565)
  store i64 %r566, ptr %t567
  store i64 112, ptr %t568
  %r569 = load i64, ptr %t568
  %r570 = call i64 @rt_err(i64 %r569)
  store i64 %r570, ptr %t571
  store i64 32, ptr %t572
  %r573 = load i64, ptr %t572
  %r574 = call i64 @rt_err(i64 %r573)
  store i64 %r574, ptr %t575
  store i64 102, ptr %t576
  %r577 = load i64, ptr %t576
  %r578 = call i64 @rt_err(i64 %r577)
  store i64 %r578, ptr %t579
  store i64 114, ptr %t580
  %r581 = load i64, ptr %t580
  %r582 = call i64 @rt_err(i64 %r581)
  store i64 %r582, ptr %t583
  store i64 111, ptr %t584
  %r585 = load i64, ptr %t584
  %r586 = call i64 @rt_err(i64 %r585)
  store i64 %r586, ptr %t587
  store i64 109, ptr %t588
  %r589 = load i64, ptr %t588
  %r590 = call i64 @rt_err(i64 %r589)
  store i64 %r590, ptr %t591
  store i64 32, ptr %t592
  %r593 = load i64, ptr %t592
  %r594 = call i64 @rt_err(i64 %r593)
  store i64 %r594, ptr %t595
  store i64 101, ptr %t596
  %r597 = load i64, ptr %t596
  %r598 = call i64 @rt_err(i64 %r597)
  store i64 %r598, ptr %t599
  store i64 109, ptr %t600
  %r601 = load i64, ptr %t600
  %r602 = call i64 @rt_err(i64 %r601)
  store i64 %r602, ptr %t603
  store i64 112, ptr %t604
  %r605 = load i64, ptr %t604
  %r606 = call i64 @rt_err(i64 %r605)
  store i64 %r606, ptr %t607
  store i64 116, ptr %t608
  %r609 = load i64, ptr %t608
  %r610 = call i64 @rt_err(i64 %r609)
  store i64 %r610, ptr %t611
  store i64 121, ptr %t612
  %r613 = load i64, ptr %t612
  %r614 = call i64 @rt_err(i64 %r613)
  store i64 %r614, ptr %t615
  store i64 32, ptr %t616
  %r617 = load i64, ptr %t616
  %r618 = call i64 @rt_err(i64 %r617)
  store i64 %r618, ptr %t619
  store i64 118, ptr %t620
  %r621 = load i64, ptr %t620
  %r622 = call i64 @rt_err(i64 %r621)
  store i64 %r622, ptr %t623
  store i64 101, ptr %t624
  %r625 = load i64, ptr %t624
  %r626 = call i64 @rt_err(i64 %r625)
  store i64 %r626, ptr %t627
  store i64 99, ptr %t628
  %r629 = load i64, ptr %t628
  %r630 = call i64 @rt_err(i64 %r629)
  store i64 %r630, ptr %t631
  store i64 116, ptr %t632
  %r633 = load i64, ptr %t632
  %r634 = call i64 @rt_err(i64 %r633)
  store i64 %r634, ptr %t635
  store i64 111, ptr %t636
  %r637 = load i64, ptr %t636
  %r638 = call i64 @rt_err(i64 %r637)
  store i64 %r638, ptr %t639
  store i64 114, ptr %t640
  %r641 = load i64, ptr %t640
  %r642 = call i64 @rt_err(i64 %r641)
  store i64 %r642, ptr %t643
  ret i64 0
}
define i64 @rt_m_slice() {
entry:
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
  store i64 115, ptr %t644
  %r645 = load i64, ptr %t644
  %r646 = call i64 @rt_err(i64 %r645)
  store i64 %r646, ptr %t647
  store i64 108, ptr %t648
  %r649 = load i64, ptr %t648
  %r650 = call i64 @rt_err(i64 %r649)
  store i64 %r650, ptr %t651
  store i64 105, ptr %t652
  %r653 = load i64, ptr %t652
  %r654 = call i64 @rt_err(i64 %r653)
  store i64 %r654, ptr %t655
  store i64 99, ptr %t656
  %r657 = load i64, ptr %t656
  %r658 = call i64 @rt_err(i64 %r657)
  store i64 %r658, ptr %t659
  store i64 101, ptr %t660
  %r661 = load i64, ptr %t660
  %r662 = call i64 @rt_err(i64 %r661)
  store i64 %r662, ptr %t663
  store i64 32, ptr %t664
  %r665 = load i64, ptr %t664
  %r666 = call i64 @rt_err(i64 %r665)
  store i64 %r666, ptr %t667
  store i64 111, ptr %t668
  %r669 = load i64, ptr %t668
  %r670 = call i64 @rt_err(i64 %r669)
  store i64 %r670, ptr %t671
  store i64 117, ptr %t672
  %r673 = load i64, ptr %t672
  %r674 = call i64 @rt_err(i64 %r673)
  store i64 %r674, ptr %t675
  store i64 116, ptr %t676
  %r677 = load i64, ptr %t676
  %r678 = call i64 @rt_err(i64 %r677)
  store i64 %r678, ptr %t679
  store i64 32, ptr %t680
  %r681 = load i64, ptr %t680
  %r682 = call i64 @rt_err(i64 %r681)
  store i64 %r682, ptr %t683
  store i64 111, ptr %t684
  %r685 = load i64, ptr %t684
  %r686 = call i64 @rt_err(i64 %r685)
  store i64 %r686, ptr %t687
  store i64 102, ptr %t688
  %r689 = load i64, ptr %t688
  %r690 = call i64 @rt_err(i64 %r689)
  store i64 %r690, ptr %t691
  store i64 32, ptr %t692
  %r693 = load i64, ptr %t692
  %r694 = call i64 @rt_err(i64 %r693)
  store i64 %r694, ptr %t695
  store i64 98, ptr %t696
  %r697 = load i64, ptr %t696
  %r698 = call i64 @rt_err(i64 %r697)
  store i64 %r698, ptr %t699
  store i64 111, ptr %t700
  %r701 = load i64, ptr %t700
  %r702 = call i64 @rt_err(i64 %r701)
  store i64 %r702, ptr %t703
  store i64 117, ptr %t704
  %r705 = load i64, ptr %t704
  %r706 = call i64 @rt_err(i64 %r705)
  store i64 %r706, ptr %t707
  store i64 110, ptr %t708
  %r709 = load i64, ptr %t708
  %r710 = call i64 @rt_err(i64 %r709)
  store i64 %r710, ptr %t711
  store i64 100, ptr %t712
  %r713 = load i64, ptr %t712
  %r714 = call i64 @rt_err(i64 %r713)
  store i64 %r714, ptr %t715
  store i64 115, ptr %t716
  %r717 = load i64, ptr %t716
  %r718 = call i64 @rt_err(i64 %r717)
  store i64 %r718, ptr %t719
  ret i64 0
}
define i64 @rt_m_prefix() {
entry:
  call void @tr_panic_prefix()
  ret i64 0
}
define i64 @rt_m_stats_a() {
entry:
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
  %t816 = alloca i64
  %t819 = alloca i64
  %t820 = alloca i64
  %t823 = alloca i64
  store i64 116, ptr %t720
  %r721 = load i64, ptr %t720
  %r722 = call i64 @rt_err(i64 %r721)
  store i64 %r722, ptr %t723
  store i64 114, ptr %t724
  %r725 = load i64, ptr %t724
  %r726 = call i64 @rt_err(i64 %r725)
  store i64 %r726, ptr %t727
  store i64 97, ptr %t728
  %r729 = load i64, ptr %t728
  %r730 = call i64 @rt_err(i64 %r729)
  store i64 %r730, ptr %t731
  store i64 105, ptr %t732
  %r733 = load i64, ptr %t732
  %r734 = call i64 @rt_err(i64 %r733)
  store i64 %r734, ptr %t735
  store i64 110, ptr %t736
  %r737 = load i64, ptr %t736
  %r738 = call i64 @rt_err(i64 %r737)
  store i64 %r738, ptr %t739
  store i64 45, ptr %t740
  %r741 = load i64, ptr %t740
  %r742 = call i64 @rt_err(i64 %r741)
  store i64 %r742, ptr %t743
  store i64 115, ptr %t744
  %r745 = load i64, ptr %t744
  %r746 = call i64 @rt_err(i64 %r745)
  store i64 %r746, ptr %t747
  store i64 116, ptr %t748
  %r749 = load i64, ptr %t748
  %r750 = call i64 @rt_err(i64 %r749)
  store i64 %r750, ptr %t751
  store i64 97, ptr %t752
  %r753 = load i64, ptr %t752
  %r754 = call i64 @rt_err(i64 %r753)
  store i64 %r754, ptr %t755
  store i64 116, ptr %t756
  %r757 = load i64, ptr %t756
  %r758 = call i64 @rt_err(i64 %r757)
  store i64 %r758, ptr %t759
  store i64 115, ptr %t760
  %r761 = load i64, ptr %t760
  %r762 = call i64 @rt_err(i64 %r761)
  store i64 %r762, ptr %t763
  store i64 58, ptr %t764
  %r765 = load i64, ptr %t764
  %r766 = call i64 @rt_err(i64 %r765)
  store i64 %r766, ptr %t767
  store i64 32, ptr %t768
  %r769 = load i64, ptr %t768
  %r770 = call i64 @rt_err(i64 %r769)
  store i64 %r770, ptr %t771
  store i64 108, ptr %t772
  %r773 = load i64, ptr %t772
  %r774 = call i64 @rt_err(i64 %r773)
  store i64 %r774, ptr %t775
  store i64 105, ptr %t776
  %r777 = load i64, ptr %t776
  %r778 = call i64 @rt_err(i64 %r777)
  store i64 %r778, ptr %t779
  store i64 118, ptr %t780
  %r781 = load i64, ptr %t780
  %r782 = call i64 @rt_err(i64 %r781)
  store i64 %r782, ptr %t783
  store i64 101, ptr %t784
  %r785 = load i64, ptr %t784
  %r786 = call i64 @rt_err(i64 %r785)
  store i64 %r786, ptr %t787
  store i64 32, ptr %t788
  %r789 = load i64, ptr %t788
  %r790 = call i64 @rt_err(i64 %r789)
  store i64 %r790, ptr %t791
  store i64 115, ptr %t792
  %r793 = load i64, ptr %t792
  %r794 = call i64 @rt_err(i64 %r793)
  store i64 %r794, ptr %t795
  store i64 116, ptr %t796
  %r797 = load i64, ptr %t796
  %r798 = call i64 @rt_err(i64 %r797)
  store i64 %r798, ptr %t799
  store i64 114, ptr %t800
  %r801 = load i64, ptr %t800
  %r802 = call i64 @rt_err(i64 %r801)
  store i64 %r802, ptr %t803
  store i64 105, ptr %t804
  %r805 = load i64, ptr %t804
  %r806 = call i64 @rt_err(i64 %r805)
  store i64 %r806, ptr %t807
  store i64 110, ptr %t808
  %r809 = load i64, ptr %t808
  %r810 = call i64 @rt_err(i64 %r809)
  store i64 %r810, ptr %t811
  store i64 103, ptr %t812
  %r813 = load i64, ptr %t812
  %r814 = call i64 @rt_err(i64 %r813)
  store i64 %r814, ptr %t815
  store i64 115, ptr %t816
  %r817 = load i64, ptr %t816
  %r818 = call i64 @rt_err(i64 %r817)
  store i64 %r818, ptr %t819
  store i64 61, ptr %t820
  %r821 = load i64, ptr %t820
  %r822 = call i64 @rt_err(i64 %r821)
  store i64 %r822, ptr %t823
  ret i64 0
}
define i64 @rt_m_stats_b() {
entry:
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
  store i64 32, ptr %t824
  %r825 = load i64, ptr %t824
  %r826 = call i64 @rt_err(i64 %r825)
  store i64 %r826, ptr %t827
  store i64 118, ptr %t828
  %r829 = load i64, ptr %t828
  %r830 = call i64 @rt_err(i64 %r829)
  store i64 %r830, ptr %t831
  store i64 101, ptr %t832
  %r833 = load i64, ptr %t832
  %r834 = call i64 @rt_err(i64 %r833)
  store i64 %r834, ptr %t835
  store i64 99, ptr %t836
  %r837 = load i64, ptr %t836
  %r838 = call i64 @rt_err(i64 %r837)
  store i64 %r838, ptr %t839
  store i64 115, ptr %t840
  %r841 = load i64, ptr %t840
  %r842 = call i64 @rt_err(i64 %r841)
  store i64 %r842, ptr %t843
  store i64 61, ptr %t844
  %r845 = load i64, ptr %t844
  %r846 = call i64 @rt_err(i64 %r845)
  store i64 %r846, ptr %t847
  ret i64 0
}
define i64 @rt_m_stats_c() {
entry:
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
  store i64 32, ptr %t848
  %r849 = load i64, ptr %t848
  %r850 = call i64 @rt_err(i64 %r849)
  store i64 %r850, ptr %t851
  store i64 98, ptr %t852
  %r853 = load i64, ptr %t852
  %r854 = call i64 @rt_err(i64 %r853)
  store i64 %r854, ptr %t855
  store i64 111, ptr %t856
  %r857 = load i64, ptr %t856
  %r858 = call i64 @rt_err(i64 %r857)
  store i64 %r858, ptr %t859
  store i64 120, ptr %t860
  %r861 = load i64, ptr %t860
  %r862 = call i64 @rt_err(i64 %r861)
  store i64 %r862, ptr %t863
  store i64 101, ptr %t864
  %r865 = load i64, ptr %t864
  %r866 = call i64 @rt_err(i64 %r865)
  store i64 %r866, ptr %t867
  store i64 115, ptr %t868
  %r869 = load i64, ptr %t868
  %r870 = call i64 @rt_err(i64 %r869)
  store i64 %r870, ptr %t871
  store i64 61, ptr %t872
  %r873 = load i64, ptr %t872
  %r874 = call i64 @rt_err(i64 %r873)
  store i64 %r874, ptr %t875
  ret i64 0
}
define i64 @rt_m_stats_d() {
entry:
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
  store i64 32, ptr %t876
  %r877 = load i64, ptr %t876
  %r878 = call i64 @rt_err(i64 %r877)
  store i64 %r878, ptr %t879
  store i64 104, ptr %t880
  %r881 = load i64, ptr %t880
  %r882 = call i64 @rt_err(i64 %r881)
  store i64 %r882, ptr %t883
  store i64 105, ptr %t884
  %r885 = load i64, ptr %t884
  %r886 = call i64 @rt_err(i64 %r885)
  store i64 %r886, ptr %t887
  store i64 103, ptr %t888
  %r889 = load i64, ptr %t888
  %r890 = call i64 @rt_err(i64 %r889)
  store i64 %r890, ptr %t891
  store i64 104, ptr %t892
  %r893 = load i64, ptr %t892
  %r894 = call i64 @rt_err(i64 %r893)
  store i64 %r894, ptr %t895
  store i64 32, ptr %t896
  %r897 = load i64, ptr %t896
  %r898 = call i64 @rt_err(i64 %r897)
  store i64 %r898, ptr %t899
  store i64 115, ptr %t900
  %r901 = load i64, ptr %t900
  %r902 = call i64 @rt_err(i64 %r901)
  store i64 %r902, ptr %t903
  store i64 116, ptr %t904
  %r905 = load i64, ptr %t904
  %r906 = call i64 @rt_err(i64 %r905)
  store i64 %r906, ptr %t907
  store i64 114, ptr %t908
  %r909 = load i64, ptr %t908
  %r910 = call i64 @rt_err(i64 %r909)
  store i64 %r910, ptr %t911
  store i64 105, ptr %t912
  %r913 = load i64, ptr %t912
  %r914 = call i64 @rt_err(i64 %r913)
  store i64 %r914, ptr %t915
  store i64 110, ptr %t916
  %r917 = load i64, ptr %t916
  %r918 = call i64 @rt_err(i64 %r917)
  store i64 %r918, ptr %t919
  store i64 103, ptr %t920
  %r921 = load i64, ptr %t920
  %r922 = call i64 @rt_err(i64 %r921)
  store i64 %r922, ptr %t923
  store i64 115, ptr %t924
  %r925 = load i64, ptr %t924
  %r926 = call i64 @rt_err(i64 %r925)
  store i64 %r926, ptr %t927
  store i64 61, ptr %t928
  %r929 = load i64, ptr %t928
  %r930 = call i64 @rt_err(i64 %r929)
  store i64 %r930, ptr %t931
  ret i64 0
}
define i64 @rt_err_cstr(i64 %a91) {
entry:
  %t932 = alloca i64
  %t934 = alloca i64
  %t936 = alloca i64
  %t940 = alloca i64
  %t943 = alloca i64
  %t945 = alloca i64
  %t947 = alloca i64
  %t948 = alloca i64
  %t953 = alloca i64
  %t956 = alloca i64
  %t962 = alloca i64
  %t965 = alloca i64
  %t966 = alloca i64
  %t970 = alloca i64
  store i64 %a91, ptr %t932
  %r933 = load i64, ptr %t932
  store i64 %r933, ptr %t934
  %r935 = load i64, ptr %t934
  store i64 %r935, ptr %t936
  br label %L937
L937:
  %r939 = load i64, ptr %t936
  store i64 %r939, ptr %t940
  %r941 = load i64, ptr %t940
  %r942 = call i64 @rt_peek8(i64 %r941)
  store i64 %r942, ptr %t943
  %r944 = load i64, ptr %t943
  store i64 %r944, ptr %t945
  %r946 = load i64, ptr %t945
  store i64 %r946, ptr %t947
  store i64 0, ptr %t948
  %r949 = load i64, ptr %t947
  %r950 = load i64, ptr %t948
  %r951 = icmp eq i64 %r949, %r950
  %r952 = zext i1 %r951 to i64
  store i64 %r952, ptr %t953
  %r954 = load i64, ptr %t953
  %r955 = icmp ne i64 %r954, 0
  store i64 zeroinitializer, ptr %t956
  br i1 %r955, label %L957, label %L959
L957:
  br label %L938
L960:
  store i64 0, ptr %t956
  br label %L959
L959:
  %r961 = load i64, ptr %t945
  store i64 %r961, ptr %t962
  %r963 = load i64, ptr %t962
  %r964 = call i64 @rt_err(i64 %r963)
  store i64 %r964, ptr %t965
  store i64 1, ptr %t966
  %r967 = load i64, ptr %t936
  %r968 = load i64, ptr %t966
  %r969 = call i64 @rt_add(i64 %r967, i64 %r968)
  store i64 %r969, ptr %t970
  %r971 = load i64, ptr %t970
  store i64 %r971, ptr %t936
  br label %L937
L938:
  ret i64 0
}
define i64 @rt_err_int(i64 %a92) {
entry:
  %t972 = alloca i64
  %t974 = alloca i64
  %t975 = alloca i64
  %t980 = alloca i64
  %t987 = alloca i64
  %t990 = alloca i64
  %t992 = alloca i64
  %t993 = alloca i64
  %t998 = alloca i64
  %t1006 = alloca i64
  %t1007 = alloca i64
  %t1011 = alloca i64
  %t1014 = alloca i64
  %t1001 = alloca i64
  %t1015 = alloca i64
  %t1017 = alloca i64
  %t1018 = alloca i64
  %t1022 = alloca i64
  %t1026 = alloca i64
  %t1029 = alloca i64
  %t983 = alloca i64
  %t1032 = alloca i64
  %t1033 = alloca i64
  %t1038 = alloca i64
  %t1046 = alloca i64
  %t1047 = alloca i64
  %t1051 = alloca i64
  %t1054 = alloca i64
  %t1041 = alloca i64
  %t1055 = alloca i64
  %t1057 = alloca i64
  %t1058 = alloca i64
  %t1062 = alloca i64
  %t1066 = alloca i64
  %t1069 = alloca i64
  store i64 %a92, ptr %t972
  %r973 = load i64, ptr %t972
  store i64 %r973, ptr %t974
  store i64 0, ptr %t975
  %r976 = load i64, ptr %t974
  %r977 = load i64, ptr %t975
  %r978 = icmp slt i64 %r976, %r977
  %r979 = zext i1 %r978 to i64
  store i64 %r979, ptr %t980
  %r981 = load i64, ptr %t980
  %r982 = icmp ne i64 %r981, 0
  store i64 zeroinitializer, ptr %t983
  br i1 %r982, label %L984, label %L986
L984:
  store i64 45, ptr %t987
  %r988 = load i64, ptr %t987
  %r989 = call i64 @rt_err(i64 %r988)
  store i64 %r989, ptr %t990
  %r991 = load i64, ptr %t972
  store i64 %r991, ptr %t992
  store i64 -10, ptr %t993
  %r994 = load i64, ptr %t992
  %r995 = load i64, ptr %t993
  %r996 = icmp sle i64 %r994, %r995
  %r997 = zext i1 %r996 to i64
  store i64 %r997, ptr %t998
  %r999 = load i64, ptr %t998
  %r1000 = icmp ne i64 %r999, 0
  store i64 zeroinitializer, ptr %t1001
  br i1 %r1000, label %L1002, label %L1004
L1002:
  %r1005 = load i64, ptr %t972
  store i64 %r1005, ptr %t1006
  store i64 10, ptr %t1007
  %r1008 = load i64, ptr %t1006
  %r1009 = load i64, ptr %t1007
  %r1010 = call i64 @rt_wquotient(i64 %r1008, i64 %r1009, i64 7)
  store i64 %r1010, ptr %t1011
  %r1012 = load i64, ptr %t1011
  %r1013 = call i64 @rt_err_digits_neg(i64 %r1012)
  store i64 %r1013, ptr %t1014
  store i64 0, ptr %t1001
  br label %L1004
L1004:
  store i64 48, ptr %t1015
  %r1016 = load i64, ptr %t972
  store i64 %r1016, ptr %t1017
  store i64 10, ptr %t1018
  %r1019 = load i64, ptr %t1017
  %r1020 = load i64, ptr %t1018
  %r1021 = call i64 @rt_wremainder(i64 %r1019, i64 %r1020, i64 7)
  store i64 %r1021, ptr %t1022
  %r1023 = load i64, ptr %t1015
  %r1024 = load i64, ptr %t1022
  %r1025 = call i64 @rt_sub(i64 %r1023, i64 %r1024)
  store i64 %r1025, ptr %t1026
  %r1027 = load i64, ptr %t1026
  %r1028 = call i64 @rt_err(i64 %r1027)
  store i64 %r1028, ptr %t1029
  ret i64 0
L1030:
  store i64 0, ptr %t983
  br label %L986
L986:
  %r1031 = load i64, ptr %t972
  store i64 %r1031, ptr %t1032
  store i64 10, ptr %t1033
  %r1034 = load i64, ptr %t1032
  %r1035 = load i64, ptr %t1033
  %r1036 = icmp sge i64 %r1034, %r1035
  %r1037 = zext i1 %r1036 to i64
  store i64 %r1037, ptr %t1038
  %r1039 = load i64, ptr %t1038
  %r1040 = icmp ne i64 %r1039, 0
  store i64 zeroinitializer, ptr %t1041
  br i1 %r1040, label %L1042, label %L1044
L1042:
  %r1045 = load i64, ptr %t972
  store i64 %r1045, ptr %t1046
  store i64 10, ptr %t1047
  %r1048 = load i64, ptr %t1046
  %r1049 = load i64, ptr %t1047
  %r1050 = call i64 @rt_wquotient(i64 %r1048, i64 %r1049, i64 7)
  store i64 %r1050, ptr %t1051
  %r1052 = load i64, ptr %t1051
  %r1053 = call i64 @rt_err_int(i64 %r1052)
  store i64 %r1053, ptr %t1054
  store i64 0, ptr %t1041
  br label %L1044
L1044:
  store i64 48, ptr %t1055
  %r1056 = load i64, ptr %t972
  store i64 %r1056, ptr %t1057
  store i64 10, ptr %t1058
  %r1059 = load i64, ptr %t1057
  %r1060 = load i64, ptr %t1058
  %r1061 = call i64 @rt_wremainder(i64 %r1059, i64 %r1060, i64 7)
  store i64 %r1061, ptr %t1062
  %r1063 = load i64, ptr %t1055
  %r1064 = load i64, ptr %t1062
  %r1065 = call i64 @rt_add(i64 %r1063, i64 %r1064)
  store i64 %r1065, ptr %t1066
  %r1067 = load i64, ptr %t1066
  %r1068 = call i64 @rt_err(i64 %r1067)
  store i64 %r1068, ptr %t1069
  ret i64 0
}
define i64 @rt_err_digits_neg(i64 %a93) {
entry:
  %t1070 = alloca i64
  %t1072 = alloca i64
  %t1073 = alloca i64
  %t1078 = alloca i64
  %t1086 = alloca i64
  %t1087 = alloca i64
  %t1091 = alloca i64
  %t1094 = alloca i64
  %t1081 = alloca i64
  %t1095 = alloca i64
  %t1097 = alloca i64
  %t1098 = alloca i64
  %t1102 = alloca i64
  %t1106 = alloca i64
  %t1109 = alloca i64
  store i64 %a93, ptr %t1070
  %r1071 = load i64, ptr %t1070
  store i64 %r1071, ptr %t1072
  store i64 -10, ptr %t1073
  %r1074 = load i64, ptr %t1072
  %r1075 = load i64, ptr %t1073
  %r1076 = icmp sle i64 %r1074, %r1075
  %r1077 = zext i1 %r1076 to i64
  store i64 %r1077, ptr %t1078
  %r1079 = load i64, ptr %t1078
  %r1080 = icmp ne i64 %r1079, 0
  store i64 zeroinitializer, ptr %t1081
  br i1 %r1080, label %L1082, label %L1084
L1082:
  %r1085 = load i64, ptr %t1070
  store i64 %r1085, ptr %t1086
  store i64 10, ptr %t1087
  %r1088 = load i64, ptr %t1086
  %r1089 = load i64, ptr %t1087
  %r1090 = call i64 @rt_wquotient(i64 %r1088, i64 %r1089, i64 7)
  store i64 %r1090, ptr %t1091
  %r1092 = load i64, ptr %t1091
  %r1093 = call i64 @rt_err_digits_neg(i64 %r1092)
  store i64 %r1093, ptr %t1094
  store i64 0, ptr %t1081
  br label %L1084
L1084:
  store i64 48, ptr %t1095
  %r1096 = load i64, ptr %t1070
  store i64 %r1096, ptr %t1097
  store i64 10, ptr %t1098
  %r1099 = load i64, ptr %t1097
  %r1100 = load i64, ptr %t1098
  %r1101 = call i64 @rt_wremainder(i64 %r1099, i64 %r1100, i64 7)
  store i64 %r1101, ptr %t1102
  %r1103 = load i64, ptr %t1095
  %r1104 = load i64, ptr %t1102
  %r1105 = call i64 @rt_sub(i64 %r1103, i64 %r1104)
  store i64 %r1105, ptr %t1106
  %r1107 = load i64, ptr %t1106
  %r1108 = call i64 @rt_err(i64 %r1107)
  store i64 %r1108, ptr %t1109
  ret i64 0
}
define i64 @rt_die() {
entry:
  %t1110 = alloca i64
  %t1113 = alloca i64
  %t1114 = alloca i64
  %t1117 = alloca i64
  %t1118 = alloca i64
  store i64 10, ptr %t1110
  %r1111 = load i64, ptr %t1110
  %r1112 = call i64 @rt_err(i64 %r1111)
  store i64 %r1112, ptr %t1113
  store i64 101, ptr %t1114
  %r1115 = load i64, ptr %t1114
  %r1116 = call i64 @rt_quit(i64 %r1115)
  store i64 %r1116, ptr %t1117
  store i64 0, ptr %t1118
  %r1119 = load i64, ptr %t1118
  ret i64 %r1119
}
define i64 @rt_panic_train(i64 %a94) {
entry:
  %t1120 = alloca i64
  %t1122 = alloca i64
  %t1124 = alloca i64
  %t1127 = alloca i64
  %t1129 = alloca i64
  store i64 %a94, ptr %t1120
  %r1121 = call i64 @rt_m_prefix()
  store i64 %r1121, ptr %t1122
  %r1123 = load i64, ptr %t1120
  store i64 %r1123, ptr %t1124
  %r1125 = load i64, ptr %t1124
  %r1126 = call i64 @rt_err_cstr(i64 %r1125)
  store i64 %r1126, ptr %t1127
  %r1128 = call i64 @rt_die()
  store i64 %r1128, ptr %t1129
  %r1130 = load i64, ptr %t1129
  ret i64 %r1130
}
define i64 @rt_demand(i64 %a95,i64 %a96) {
entry:
  %t1131 = alloca i64
  %t1132 = alloca i64
  %t1134 = alloca i64
  %t1135 = alloca i64
  %t1140 = alloca i64
  %t1147 = alloca i64
  %t1143 = alloca i64
  %t1151 = alloca i64
  %t1154 = alloca i64
  store i64 %a95, ptr %t1131
  store i64 %a96, ptr %t1132
  %r1133 = load i64, ptr %t1131
  store i64 %r1133, ptr %t1134
  store i64 0, ptr %t1135
  %r1136 = load i64, ptr %t1134
  %r1137 = load i64, ptr %t1135
  %r1138 = icmp ne i64 %r1136, %r1137
  %r1139 = zext i1 %r1138 to i64
  store i64 %r1139, ptr %t1140
  %r1141 = load i64, ptr %t1140
  %r1142 = icmp ne i64 %r1141, 0
  store i64 zeroinitializer, ptr %t1143
  br i1 %r1142, label %L1144, label %L1146
L1144:
  store i64 0, ptr %t1147
  %r1148 = load i64, ptr %t1147
  ret i64 %r1148
L1149:
  store i64 0, ptr %t1143
  br label %L1146
L1146:
  %r1150 = load i64, ptr %t1132
  store i64 %r1150, ptr %t1151
  %r1152 = load i64, ptr %t1151
  %r1153 = call i64 @rt_panic_train(i64 %r1152)
  store i64 %r1153, ptr %t1154
  %r1155 = load i64, ptr %t1154
  ret i64 %r1155
}
define i64 @rt_sv_fail() {
entry:
  %t1157 = alloca i64
  %t1159 = alloca i64
  %t1161 = alloca i64
  %r1156 = call i64 @rt_m_prefix()
  store i64 %r1156, ptr %t1157
  %r1158 = call i64 @rt_m_alloc()
  store i64 %r1158, ptr %t1159
  %r1160 = call i64 @rt_die()
  store i64 %r1160, ptr %t1161
  %r1162 = load i64, ptr %t1161
  ret i64 %r1162
}
define i64 @rt_max_word() {
entry:
  %t1163 = alloca i64
  store i64 9223372036854775807, ptr %t1163
  %r1164 = load i64, ptr %t1163
  ret i64 %r1164
}
define i64 @rt_grown_cap(i64 %a97,i64 %a98,i64 %a99) {
entry:
  %t1165 = alloca i64
  %t1166 = alloca i64
  %t1167 = alloca i64
  %t1169 = alloca i64
  %t1171 = alloca i64
  %t1173 = alloca i64
  %t1175 = alloca i64
  %t1180 = alloca i64
  %t1188 = alloca i64
  %t1183 = alloca i64
  %t1194 = alloca i64
  %t1196 = alloca i64
  %t1201 = alloca i64
  %t1205 = alloca i64
  %t1207 = alloca i64
  %t1208 = alloca i64
  %t1212 = alloca i64
  %t1217 = alloca i64
  %t1225 = alloca i64
  %t1220 = alloca i64
  %t1226 = alloca i64
  %t1230 = alloca i64
  %t1233 = alloca i64
  store i64 %a97, ptr %t1165
  store i64 %a98, ptr %t1166
  store i64 %a99, ptr %t1167
  %r1168 = load i64, ptr %t1165
  store i64 %r1168, ptr %t1169
  %r1170 = load i64, ptr %t1169
  store i64 %r1170, ptr %t1171
  %r1172 = load i64, ptr %t1171
  store i64 %r1172, ptr %t1173
  %r1174 = load i64, ptr %t1167
  store i64 %r1174, ptr %t1175
  %r1176 = load i64, ptr %t1173
  %r1177 = load i64, ptr %t1175
  %r1178 = icmp slt i64 %r1176, %r1177
  %r1179 = zext i1 %r1178 to i64
  store i64 %r1179, ptr %t1180
  %r1181 = load i64, ptr %t1180
  %r1182 = icmp ne i64 %r1181, 0
  store i64 zeroinitializer, ptr %t1183
  br i1 %r1182, label %L1184, label %L1186
L1184:
  %r1187 = load i64, ptr %t1167
  store i64 %r1187, ptr %t1188
  %r1189 = load i64, ptr %t1188
  store i64 %r1189, ptr %t1171
  store i64 0, ptr %t1183
  br label %L1186
L1186:
  br label %L1190
L1190:
  %r1193 = load i64, ptr %t1171
  store i64 %r1193, ptr %t1194
  %r1195 = load i64, ptr %t1166
  store i64 %r1195, ptr %t1196
  %r1197 = load i64, ptr %t1194
  %r1198 = load i64, ptr %t1196
  %r1199 = icmp slt i64 %r1197, %r1198
  %r1200 = zext i1 %r1199 to i64
  store i64 %r1200, ptr %t1201
  %r1202 = load i64, ptr %t1201
  %r1203 = icmp ne i64 %r1202, 0
  br i1 %r1203, label %L1191, label %L1192
L1191:
  %r1204 = load i64, ptr %t1171
  store i64 %r1204, ptr %t1205
  %r1206 = call i64 @rt_max_word()
  store i64 %r1206, ptr %t1207
  store i64 2, ptr %t1208
  %r1209 = load i64, ptr %t1207
  %r1210 = load i64, ptr %t1208
  %r1211 = call i64 @rt_wquotient(i64 %r1209, i64 %r1210, i64 7)
  store i64 %r1211, ptr %t1212
  %r1213 = load i64, ptr %t1205
  %r1214 = load i64, ptr %t1212
  %r1215 = icmp sgt i64 %r1213, %r1214
  %r1216 = zext i1 %r1215 to i64
  store i64 %r1216, ptr %t1217
  %r1218 = load i64, ptr %t1217
  %r1219 = icmp ne i64 %r1218, 0
  store i64 zeroinitializer, ptr %t1220
  br i1 %r1219, label %L1221, label %L1223
L1221:
  %r1224 = call i64 @rt_sv_fail()
  store i64 %r1224, ptr %t1225
  store i64 0, ptr %t1220
  br label %L1223
L1223:
  store i64 2, ptr %t1226
  %r1227 = load i64, ptr %t1171
  %r1228 = load i64, ptr %t1226
  %r1229 = call i64 @rt_mul(i64 %r1227, i64 %r1228)
  store i64 %r1229, ptr %t1230
  %r1231 = load i64, ptr %t1230
  store i64 %r1231, ptr %t1171
  br label %L1190
L1192:
  %r1232 = load i64, ptr %t1171
  store i64 %r1232, ptr %t1233
  %r1234 = load i64, ptr %t1233
  ret i64 %r1234
}
define i64 @rt_resize(i64 %a100,i64 %a101) {
entry:
  %t1235 = alloca i64
  %t1236 = alloca i64
  %t1238 = alloca i64
  %t1241 = alloca i64
  %t1246 = alloca i64
  %t1248 = alloca i64
  %t1250 = alloca i64
  %t1251 = alloca i64
  %t1256 = alloca i64
  %t1264 = alloca i64
  %t1259 = alloca i64
  %t1266 = alloca i64
  store i64 %a100, ptr %t1235
  store i64 %a101, ptr %t1236
  %r1237 = load i64, ptr %t1235
  store i64 %r1237, ptr %t1238
  %r1239 = load i64, ptr %t1238
  %r1240 = load i64, ptr %t1236
  store i64 %r1240, ptr %t1241
  %r1242 = load i64, ptr %t1241
  %r1243 = load i64, ptr %t1238
  %r1244 = load i64, ptr %t1241
  %r1245 = call i64 @realloc(i64 %r1243, i64 %r1244)
  store i64 %r1245, ptr %t1246
  %r1247 = load i64, ptr %t1246
  store i64 %r1247, ptr %t1248
  %r1249 = load i64, ptr %t1248
  store i64 %r1249, ptr %t1250
  store i64 0, ptr %t1251
  %r1252 = load i64, ptr %t1250
  %r1253 = load i64, ptr %t1251
  %r1254 = icmp eq i64 %r1252, %r1253
  %r1255 = zext i1 %r1254 to i64
  store i64 %r1255, ptr %t1256
  %r1257 = load i64, ptr %t1256
  %r1258 = icmp ne i64 %r1257, 0
  store i64 zeroinitializer, ptr %t1259
  br i1 %r1258, label %L1260, label %L1262
L1260:
  %r1263 = call i64 @rt_sv_fail()
  store i64 %r1263, ptr %t1264
  store i64 0, ptr %t1259
  br label %L1262
L1262:
  %r1265 = load i64, ptr %t1248
  store i64 %r1265, ptr %t1266
  %r1267 = load i64, ptr %t1266
  ret i64 %r1267
}
define i64 @rt_s_slot(i64 %a102) {
entry:
  %t1268 = alloca i64
  %t1269 = alloca i64
  %t1272 = alloca i64
  %t1275 = alloca i64
  %t1277 = alloca i64
  %t1280 = alloca i64
  store i64 %a102, ptr %t1268
  store i64 0, ptr %t1269
  %r1270 = load i64, ptr %t1269
  %r1271 = call i64 @rt_st(i64 %r1270)
  store i64 %r1271, ptr %t1272
  %r1273 = load i64, ptr %t1272
  %r1274 = load i64, ptr %t1268
  store i64 %r1274, ptr %t1275
  %r1276 = load i64, ptr %t1275
  store i64 24, ptr %t1277
  %r1278 = load i64, ptr %t1277
  %r1279 = call i64 @rt_slot(i64 %r1273,i64 %r1276,i64 %r1278)
  store i64 %r1279, ptr %t1280
  %r1281 = load i64, ptr %t1280
  ret i64 %r1281
}
define i64 @rt_sv_handle() {
entry:
  %t1282 = alloca i64
  %t1284 = alloca i64
  %t1287 = alloca i64
  %t1288 = alloca i64
  %t1292 = alloca i64
  %t1295 = alloca i64
  %t1296 = alloca i64
  %t1299 = alloca i64
  %t1300 = alloca i64
  %t1304 = alloca i64
  %t1306 = alloca i64
  %t1308 = alloca i64
  %t1309 = alloca i64
  %t1314 = alloca i64
  %t1322 = alloca i64
  %t1325 = alloca i64
  %t1327 = alloca i64
  %t1328 = alloca i64
  %t1331 = alloca i64
  %t1334 = alloca i64
  %t1335 = alloca i64
  %t1339 = alloca i64
  %t1342 = alloca i64
  %t1344 = alloca i64
  %t1348 = alloca i64
  %t1317 = alloca i64
  %t1351 = alloca i64
  %t1354 = alloca i64
  %t1355 = alloca i64
  %t1358 = alloca i64
  %t1363 = alloca i64
  %t1370 = alloca i64
  %t1373 = alloca i64
  %t1374 = alloca i64
  %t1378 = alloca i64
  %t1380 = alloca i64
  %t1381 = alloca i64
  %t1384 = alloca i64
  %t1385 = alloca i64
  %t1390 = alloca i64
  %t1397 = alloca i64
  %t1393 = alloca i64
  %t1400 = alloca i64
  %t1402 = alloca i64
  %t1403 = alloca i64
  %t1407 = alloca i64
  %t1412 = alloca i64
  %t1420 = alloca i64
  %t1415 = alloca i64
  %t1421 = alloca i64
  %t1423 = alloca i64
  %t1426 = alloca i64
  %t1429 = alloca i64
  %t1430 = alloca i64
  %t1434 = alloca i64
  %t1437 = alloca i64
  %t1440 = alloca i64
  %t1441 = alloca i64
  %t1444 = alloca i64
  %t1447 = alloca i64
  %t1366 = alloca i64
  %t1448 = alloca i64
  %t1451 = alloca i64
  %t1453 = alloca i64
  %t1455 = alloca i64
  %t1458 = alloca i64
  %t1460 = alloca i64
  %t1462 = alloca i64
  %t1465 = alloca i64
  %t1468 = alloca i64
  %t1469 = alloca i64
  %t1473 = alloca i64
  %t1476 = alloca i64
  %t1478 = alloca i64
  store i64 4, ptr %t1282
  %r1283 = load i64, ptr %t1282
  store i64 4, ptr %t1284
  %r1285 = load i64, ptr %t1284
  %r1286 = call i64 @rt_st(i64 %r1285)
  store i64 %r1286, ptr %t1287
  store i64 1, ptr %t1288
  %r1289 = load i64, ptr %t1287
  %r1290 = load i64, ptr %t1288
  %r1291 = call i64 @rt_add(i64 %r1289, i64 %r1290)
  store i64 %r1291, ptr %t1292
  %r1293 = load i64, ptr %t1292
  %r1294 = call i64 @rt_set_st(i64 %r1283,i64 %r1293)
  store i64 %r1294, ptr %t1295
  store i64 3, ptr %t1296
  %r1297 = load i64, ptr %t1296
  %r1298 = call i64 @rt_st(i64 %r1297)
  store i64 %r1298, ptr %t1299
  store i64 1, ptr %t1300
  %r1301 = load i64, ptr %t1299
  %r1302 = load i64, ptr %t1300
  %r1303 = call i64 @rt_sub(i64 %r1301, i64 %r1302)
  store i64 %r1303, ptr %t1304
  %r1305 = load i64, ptr %t1304
  store i64 %r1305, ptr %t1306
  %r1307 = load i64, ptr %t1306
  store i64 %r1307, ptr %t1308
  store i64 0, ptr %t1309
  %r1310 = load i64, ptr %t1308
  %r1311 = load i64, ptr %t1309
  %r1312 = icmp sge i64 %r1310, %r1311
  %r1313 = zext i1 %r1312 to i64
  store i64 %r1313, ptr %t1314
  %r1315 = load i64, ptr %t1314
  %r1316 = icmp ne i64 %r1315, 0
  store i64 zeroinitializer, ptr %t1317
  br i1 %r1316, label %L1318, label %L1320
L1318:
  %r1321 = load i64, ptr %t1306
  store i64 %r1321, ptr %t1322
  %r1323 = load i64, ptr %t1322
  %r1324 = call i64 @rt_s_slot(i64 %r1323)
  store i64 %r1324, ptr %t1325
  %r1326 = load i64, ptr %t1325
  store i64 %r1326, ptr %t1327
  store i64 3, ptr %t1328
  %r1329 = load i64, ptr %t1328
  %r1330 = load i64, ptr %t1327
  store i64 %r1330, ptr %t1331
  %r1332 = load i64, ptr %t1331
  %r1333 = call i64 @rt_peek(i64 %r1332)
  store i64 %r1333, ptr %t1334
  store i64 1, ptr %t1335
  %r1336 = load i64, ptr %t1334
  %r1337 = load i64, ptr %t1335
  %r1338 = call i64 @rt_add(i64 %r1336, i64 %r1337)
  store i64 %r1338, ptr %t1339
  %r1340 = load i64, ptr %t1339
  %r1341 = call i64 @rt_set_st(i64 %r1329,i64 %r1340)
  store i64 %r1341, ptr %t1342
  %r1343 = load i64, ptr %t1327
  store i64 %r1343, ptr %t1344
  %r1345 = load i64, ptr %t1344
  %r1346 = load i64, ptr %t1344
  call void @tr_str_cache_take(i64 %r1346)
  %r1347 = load i64, ptr %t1306
  store i64 %r1347, ptr %t1348
  %r1349 = load i64, ptr %t1348
  ret i64 %r1349
L1350:
  store i64 0, ptr %t1317
  br label %L1320
L1320:
  store i64 1, ptr %t1351
  %r1352 = load i64, ptr %t1351
  %r1353 = call i64 @rt_st(i64 %r1352)
  store i64 %r1353, ptr %t1354
  store i64 2, ptr %t1355
  %r1356 = load i64, ptr %t1355
  %r1357 = call i64 @rt_st(i64 %r1356)
  store i64 %r1357, ptr %t1358
  %r1359 = load i64, ptr %t1354
  %r1360 = load i64, ptr %t1358
  %r1361 = icmp eq i64 %r1359, %r1360
  %r1362 = zext i1 %r1361 to i64
  store i64 %r1362, ptr %t1363
  %r1364 = load i64, ptr %t1363
  %r1365 = icmp ne i64 %r1364, 0
  store i64 zeroinitializer, ptr %t1366
  br i1 %r1365, label %L1367, label %L1369
L1367:
  store i64 2, ptr %t1370
  %r1371 = load i64, ptr %t1370
  %r1372 = call i64 @rt_st(i64 %r1371)
  store i64 %r1372, ptr %t1373
  store i64 2, ptr %t1374
  %r1375 = load i64, ptr %t1373
  %r1376 = load i64, ptr %t1374
  %r1377 = call i64 @rt_mul(i64 %r1375, i64 %r1376)
  store i64 %r1377, ptr %t1378
  %r1379 = load i64, ptr %t1378
  store i64 %r1379, ptr %t1380
  store i64 2, ptr %t1381
  %r1382 = load i64, ptr %t1381
  %r1383 = call i64 @rt_st(i64 %r1382)
  store i64 %r1383, ptr %t1384
  store i64 16, ptr %t1385
  %r1386 = load i64, ptr %t1384
  %r1387 = load i64, ptr %t1385
  %r1388 = icmp slt i64 %r1386, %r1387
  %r1389 = zext i1 %r1388 to i64
  store i64 %r1389, ptr %t1390
  %r1391 = load i64, ptr %t1390
  %r1392 = icmp ne i64 %r1391, 0
  store i64 zeroinitializer, ptr %t1393
  br i1 %r1392, label %L1394, label %L1396
L1394:
  store i64 16, ptr %t1397
  %r1398 = load i64, ptr %t1397
  store i64 %r1398, ptr %t1380
  store i64 0, ptr %t1393
  br label %L1396
L1396:
  %r1399 = load i64, ptr %t1380
  store i64 %r1399, ptr %t1400
  %r1401 = call i64 @rt_max_word()
  store i64 %r1401, ptr %t1402
  store i64 24, ptr %t1403
  %r1404 = load i64, ptr %t1402
  %r1405 = load i64, ptr %t1403
  %r1406 = call i64 @rt_wquotient(i64 %r1404, i64 %r1405, i64 7)
  store i64 %r1406, ptr %t1407
  %r1408 = load i64, ptr %t1400
  %r1409 = load i64, ptr %t1407
  %r1410 = icmp sgt i64 %r1408, %r1409
  %r1411 = zext i1 %r1410 to i64
  store i64 %r1411, ptr %t1412
  %r1413 = load i64, ptr %t1412
  %r1414 = icmp ne i64 %r1413, 0
  store i64 zeroinitializer, ptr %t1415
  br i1 %r1414, label %L1416, label %L1418
L1416:
  %r1419 = call i64 @rt_sv_fail()
  store i64 %r1419, ptr %t1420
  store i64 0, ptr %t1415
  br label %L1418
L1418:
  store i64 0, ptr %t1421
  %r1422 = load i64, ptr %t1421
  store i64 0, ptr %t1423
  %r1424 = load i64, ptr %t1423
  %r1425 = call i64 @rt_st(i64 %r1424)
  store i64 %r1425, ptr %t1426
  %r1427 = load i64, ptr %t1426
  %r1428 = load i64, ptr %t1380
  store i64 %r1428, ptr %t1429
  store i64 24, ptr %t1430
  %r1431 = load i64, ptr %t1429
  %r1432 = load i64, ptr %t1430
  %r1433 = call i64 @rt_mul(i64 %r1431, i64 %r1432)
  store i64 %r1433, ptr %t1434
  %r1435 = load i64, ptr %t1434
  %r1436 = call i64 @rt_resize(i64 %r1427,i64 %r1435)
  store i64 %r1436, ptr %t1437
  %r1438 = load i64, ptr %t1437
  %r1439 = call i64 @rt_set_st(i64 %r1422,i64 %r1438)
  store i64 %r1439, ptr %t1440
  store i64 2, ptr %t1441
  %r1442 = load i64, ptr %t1441
  %r1443 = load i64, ptr %t1380
  store i64 %r1443, ptr %t1444
  %r1445 = load i64, ptr %t1444
  %r1446 = call i64 @rt_set_st(i64 %r1442,i64 %r1445)
  store i64 %r1446, ptr %t1447
  store i64 0, ptr %t1366
  br label %L1369
L1369:
  store i64 1, ptr %t1448
  %r1449 = load i64, ptr %t1448
  %r1450 = call i64 @rt_st(i64 %r1449)
  store i64 %r1450, ptr %t1451
  %r1452 = load i64, ptr %t1451
  store i64 %r1452, ptr %t1453
  %r1454 = load i64, ptr %t1453
  store i64 %r1454, ptr %t1455
  %r1456 = load i64, ptr %t1455
  %r1457 = call i64 @rt_s_slot(i64 %r1456)
  store i64 %r1457, ptr %t1458
  %r1459 = load i64, ptr %t1458
  store i64 %r1459, ptr %t1460
  %r1461 = load i64, ptr %t1460
  store i64 %r1461, ptr %t1462
  %r1463 = load i64, ptr %t1462
  %r1464 = load i64, ptr %t1462
  call void @tr_str_cache_take(i64 %r1464)
  store i64 1, ptr %t1465
  %r1466 = load i64, ptr %t1465
  %r1467 = load i64, ptr %t1453
  store i64 %r1467, ptr %t1468
  store i64 1, ptr %t1469
  %r1470 = load i64, ptr %t1468
  %r1471 = load i64, ptr %t1469
  %r1472 = call i64 @rt_add(i64 %r1470, i64 %r1471)
  store i64 %r1472, ptr %t1473
  %r1474 = load i64, ptr %t1473
  %r1475 = call i64 @rt_set_st(i64 %r1466,i64 %r1474)
  store i64 %r1475, ptr %t1476
  %r1477 = load i64, ptr %t1453
  store i64 %r1477, ptr %t1478
  %r1479 = load i64, ptr %t1478
  ret i64 %r1479
}
define i64 @rt_sv_obj(i64 %a103) {
entry:
  %t1480 = alloca i64
  %t1482 = alloca i64
  %t1486 = alloca i64
  store i64 %a103, ptr %t1480
  %r1481 = load i64, ptr %t1480
  store i64 %r1481, ptr %t1482
  %r1483 = load i64, ptr %t1482
  %r1484 = load i64, ptr %t1482
  %r1485 = call i64 @tr_str_slot(i64 %r1484)
  store i64 %r1485, ptr %t1486
  %r1487 = load i64, ptr %t1486
  ret i64 %r1487
}
define i64 @rt_s_reserve(i64 %a104,i64 %a105) {
entry:
  %t1488 = alloca i64
  %t1489 = alloca i64
  %t1491 = alloca i64
  %t1493 = alloca i64
  %t1495 = alloca i64
  %t1498 = alloca i64
  %t1501 = alloca i64
  %t1506 = alloca i64
  %t1514 = alloca i64
  %t1516 = alloca i64
  %t1519 = alloca i64
  %t1522 = alloca i64
  %t1525 = alloca i64
  %t1527 = alloca i64
  %t1530 = alloca i64
  %t1532 = alloca i64
  %t1534 = alloca i64
  %t1536 = alloca i64
  %t1539 = alloca i64
  %t1542 = alloca i64
  %t1544 = alloca i64
  %t1547 = alloca i64
  %t1550 = alloca i64
  %t1553 = alloca i64
  %t1556 = alloca i64
  %t1559 = alloca i64
  %t1561 = alloca i64
  %t1563 = alloca i64
  %t1566 = alloca i64
  %t1569 = alloca i64
  %t1572 = alloca i64
  %t1509 = alloca i64
  store i64 %a104, ptr %t1488
  store i64 %a105, ptr %t1489
  %r1490 = load i64, ptr %t1489
  store i64 %r1490, ptr %t1491
  %r1492 = load i64, ptr %t1488
  store i64 %r1492, ptr %t1493
  %r1494 = load i64, ptr %t1493
  store i64 1, ptr %t1495
  %r1496 = load i64, ptr %t1495
  %r1497 = call i64 @rt_at(i64 %r1494,i64 %r1496)
  store i64 %r1497, ptr %t1498
  %r1499 = load i64, ptr %t1498
  %r1500 = call i64 @rt_peek(i64 %r1499)
  store i64 %r1500, ptr %t1501
  %r1502 = load i64, ptr %t1491
  %r1503 = load i64, ptr %t1501
  %r1504 = icmp sgt i64 %r1502, %r1503
  %r1505 = zext i1 %r1504 to i64
  store i64 %r1505, ptr %t1506
  %r1507 = load i64, ptr %t1506
  %r1508 = icmp ne i64 %r1507, 0
  store i64 zeroinitializer, ptr %t1509
  br i1 %r1508, label %L1510, label %L1512
L1510:
  %r1513 = load i64, ptr %t1488
  store i64 %r1513, ptr %t1514
  %r1515 = load i64, ptr %t1514
  store i64 1, ptr %t1516
  %r1517 = load i64, ptr %t1516
  %r1518 = call i64 @rt_at(i64 %r1515,i64 %r1517)
  store i64 %r1518, ptr %t1519
  %r1520 = load i64, ptr %t1519
  %r1521 = call i64 @rt_peek(i64 %r1520)
  store i64 %r1521, ptr %t1522
  %r1523 = load i64, ptr %t1522
  %r1524 = load i64, ptr %t1489
  store i64 %r1524, ptr %t1525
  %r1526 = load i64, ptr %t1525
  store i64 16, ptr %t1527
  %r1528 = load i64, ptr %t1527
  %r1529 = call i64 @rt_grown_cap(i64 %r1523,i64 %r1526,i64 %r1528)
  store i64 %r1529, ptr %t1530
  %r1531 = load i64, ptr %t1530
  store i64 %r1531, ptr %t1532
  %r1533 = load i64, ptr %t1488
  store i64 %r1533, ptr %t1534
  %r1535 = load i64, ptr %t1534
  store i64 2, ptr %t1536
  %r1537 = load i64, ptr %t1536
  %r1538 = call i64 @rt_at(i64 %r1535,i64 %r1537)
  store i64 %r1538, ptr %t1539
  %r1540 = load i64, ptr %t1539
  %r1541 = load i64, ptr %t1488
  store i64 %r1541, ptr %t1542
  %r1543 = load i64, ptr %t1542
  store i64 2, ptr %t1544
  %r1545 = load i64, ptr %t1544
  %r1546 = call i64 @rt_at(i64 %r1543,i64 %r1545)
  store i64 %r1546, ptr %t1547
  %r1548 = load i64, ptr %t1547
  %r1549 = call i64 @rt_peek(i64 %r1548)
  store i64 %r1549, ptr %t1550
  %r1551 = load i64, ptr %t1550
  %r1552 = load i64, ptr %t1532
  store i64 %r1552, ptr %t1553
  %r1554 = load i64, ptr %t1553
  %r1555 = call i64 @rt_resize(i64 %r1551,i64 %r1554)
  store i64 %r1555, ptr %t1556
  %r1557 = load i64, ptr %t1556
  %r1558 = call i64 @rt_poke(i64 %r1540,i64 %r1557)
  store i64 %r1558, ptr %t1559
  %r1560 = load i64, ptr %t1488
  store i64 %r1560, ptr %t1561
  %r1562 = load i64, ptr %t1561
  store i64 1, ptr %t1563
  %r1564 = load i64, ptr %t1563
  %r1565 = call i64 @rt_at(i64 %r1562,i64 %r1564)
  store i64 %r1565, ptr %t1566
  %r1567 = load i64, ptr %t1566
  %r1568 = load i64, ptr %t1532
  store i64 %r1568, ptr %t1569
  %r1570 = load i64, ptr %t1569
  %r1571 = call i64 @rt_poke(i64 %r1567,i64 %r1570)
  store i64 %r1571, ptr %t1572
  store i64 0, ptr %t1509
  br label %L1512
L1512:
  %r1573 = load i64, ptr %t1509
  ret i64 %r1573
}
define i64 @rt_str_free(i64 %a106) {
entry:
  %t1574 = alloca i64
  %t1576 = alloca i64
  %t1577 = alloca i64
  %t1582 = alloca i64
  %t1589 = alloca i64
  %t1585 = alloca i64
  %t1593 = alloca i64
  %t1596 = alloca i64
  %t1598 = alloca i64
  %t1600 = alloca i64
  %t1602 = alloca i64
  %t1605 = alloca i64
  %t1608 = alloca i64
  %t1610 = alloca i64
  %t1612 = alloca i64
  %t1614 = alloca i64
  %t1617 = alloca i64
  %t1620 = alloca i64
  %t1623 = alloca i64
  %t1628 = alloca i64
  %t1629 = alloca i64
  %t1634 = alloca i64
  %t1642 = alloca i64
  %t1637 = alloca i64
  %t1646 = alloca i64
  %t1648 = alloca i64
  %t1651 = alloca i64
  %t1653 = alloca i64
  %t1656 = alloca i64
  %t1658 = alloca i64
  %t1660 = alloca i64
  %t1663 = alloca i64
  %t1665 = alloca i64
  %t1668 = alloca i64
  %t1670 = alloca i64
  %t1672 = alloca i64
  %t1675 = alloca i64
  %t1676 = alloca i64
  %t1680 = alloca i64
  %t1683 = alloca i64
  %t1684 = alloca i64
  %t1687 = alloca i64
  %t1688 = alloca i64
  %t1692 = alloca i64
  %t1695 = alloca i64
  %t1696 = alloca i64
  %t1698 = alloca i64
  %t1701 = alloca i64
  %t1702 = alloca i64
  %t1706 = alloca i64
  %t1709 = alloca i64
  %t1710 = alloca i64
  store i64 %a106, ptr %t1574
  %r1575 = load i64, ptr %t1574
  store i64 %r1575, ptr %t1576
  store i64 -1, ptr %t1577
  %r1578 = load i64, ptr %t1576
  %r1579 = load i64, ptr %t1577
  %r1580 = icmp eq i64 %r1578, %r1579
  %r1581 = zext i1 %r1580 to i64
  store i64 %r1581, ptr %t1582
  %r1583 = load i64, ptr %t1582
  %r1584 = icmp ne i64 %r1583, 0
  store i64 zeroinitializer, ptr %t1585
  br i1 %r1584, label %L1586, label %L1588
L1586:
  store i64 0, ptr %t1589
  %r1590 = load i64, ptr %t1589
  ret i64 %r1590
L1591:
  store i64 0, ptr %t1585
  br label %L1588
L1588:
  %r1592 = load i64, ptr %t1574
  store i64 %r1592, ptr %t1593
  %r1594 = load i64, ptr %t1593
  %r1595 = call i64 @rt_sv_obj(i64 %r1594)
  store i64 %r1595, ptr %t1596
  %r1597 = load i64, ptr %t1596
  store i64 %r1597, ptr %t1598
  %r1599 = load i64, ptr %t1598
  store i64 %r1599, ptr %t1600
  %r1601 = load i64, ptr %t1600
  store i64 2, ptr %t1602
  %r1603 = load i64, ptr %t1602
  %r1604 = call i64 @rt_at(i64 %r1601,i64 %r1603)
  store i64 %r1604, ptr %t1605
  %r1606 = load i64, ptr %t1605
  %r1607 = call i64 @rt_peek(i64 %r1606)
  store i64 %r1607, ptr %t1608
  %r1609 = load i64, ptr %t1608
  store i64 %r1609, ptr %t1610
  %r1611 = load i64, ptr %t1598
  store i64 %r1611, ptr %t1612
  %r1613 = load i64, ptr %t1612
  store i64 1, ptr %t1614
  %r1615 = load i64, ptr %t1614
  %r1616 = call i64 @rt_at(i64 %r1613,i64 %r1615)
  store i64 %r1616, ptr %t1617
  %r1618 = load i64, ptr %t1617
  %r1619 = call i64 @rt_peek(i64 %r1618)
  store i64 %r1619, ptr %t1620
  %r1621 = load i64, ptr %t1620
  %r1622 = load i64, ptr %t1610
  store i64 %r1622, ptr %t1623
  %r1624 = load i64, ptr %t1623
  %r1625 = load i64, ptr %t1620
  %r1626 = load i64, ptr %t1623
  %r1627 = call i64 @tr_str_cache_put(i64 %r1625, i64 %r1626)
  store i64 %r1627, ptr %t1628
  store i64 0, ptr %t1629
  %r1630 = load i64, ptr %t1628
  %r1631 = load i64, ptr %t1629
  %r1632 = icmp eq i64 %r1630, %r1631
  %r1633 = zext i1 %r1632 to i64
  store i64 %r1633, ptr %t1634
  %r1635 = load i64, ptr %t1634
  %r1636 = icmp ne i64 %r1635, 0
  store i64 zeroinitializer, ptr %t1637
  br i1 %r1636, label %L1638, label %L1640
L1638:
  %r1641 = load i64, ptr %t1610
  store i64 %r1641, ptr %t1642
  %r1643 = load i64, ptr %t1642
  %r1644 = load i64, ptr %t1642
  call void @free(i64 %r1644)
  store i64 0, ptr %t1637
  br label %L1640
L1640:
  %r1645 = load i64, ptr %t1598
  store i64 %r1645, ptr %t1646
  %r1647 = load i64, ptr %t1646
  store i64 2, ptr %t1648
  %r1649 = load i64, ptr %t1648
  %r1650 = call i64 @rt_at(i64 %r1647,i64 %r1649)
  store i64 %r1650, ptr %t1651
  %r1652 = load i64, ptr %t1651
  store i64 0, ptr %t1653
  %r1654 = load i64, ptr %t1653
  %r1655 = call i64 @rt_poke(i64 %r1652,i64 %r1654)
  store i64 %r1655, ptr %t1656
  %r1657 = load i64, ptr %t1598
  store i64 %r1657, ptr %t1658
  %r1659 = load i64, ptr %t1658
  store i64 1, ptr %t1660
  %r1661 = load i64, ptr %t1660
  %r1662 = call i64 @rt_at(i64 %r1659,i64 %r1661)
  store i64 %r1662, ptr %t1663
  %r1664 = load i64, ptr %t1663
  store i64 -1, ptr %t1665
  %r1666 = load i64, ptr %t1665
  %r1667 = call i64 @rt_poke(i64 %r1664,i64 %r1666)
  store i64 %r1667, ptr %t1668
  %r1669 = load i64, ptr %t1598
  store i64 %r1669, ptr %t1670
  %r1671 = load i64, ptr %t1670
  store i64 3, ptr %t1672
  %r1673 = load i64, ptr %t1672
  %r1674 = call i64 @rt_st(i64 %r1673)
  store i64 %r1674, ptr %t1675
  store i64 1, ptr %t1676
  %r1677 = load i64, ptr %t1675
  %r1678 = load i64, ptr %t1676
  %r1679 = call i64 @rt_sub(i64 %r1677, i64 %r1678)
  store i64 %r1679, ptr %t1680
  %r1681 = load i64, ptr %t1680
  %r1682 = call i64 @rt_poke(i64 %r1671,i64 %r1681)
  store i64 %r1682, ptr %t1683
  store i64 3, ptr %t1684
  %r1685 = load i64, ptr %t1684
  %r1686 = load i64, ptr %t1574
  store i64 %r1686, ptr %t1687
  store i64 1, ptr %t1688
  %r1689 = load i64, ptr %t1687
  %r1690 = load i64, ptr %t1688
  %r1691 = call i64 @rt_add(i64 %r1689, i64 %r1690)
  store i64 %r1691, ptr %t1692
  %r1693 = load i64, ptr %t1692
  %r1694 = call i64 @rt_set_st(i64 %r1685,i64 %r1693)
  store i64 %r1694, ptr %t1695
  store i64 4, ptr %t1696
  %r1697 = load i64, ptr %t1696
  store i64 4, ptr %t1698
  %r1699 = load i64, ptr %t1698
  %r1700 = call i64 @rt_st(i64 %r1699)
  store i64 %r1700, ptr %t1701
  store i64 1, ptr %t1702
  %r1703 = load i64, ptr %t1701
  %r1704 = load i64, ptr %t1702
  %r1705 = call i64 @rt_sub(i64 %r1703, i64 %r1704)
  store i64 %r1705, ptr %t1706
  %r1707 = load i64, ptr %t1706
  %r1708 = call i64 @rt_set_st(i64 %r1697,i64 %r1707)
  store i64 %r1708, ptr %t1709
  store i64 0, ptr %t1710
  %r1711 = load i64, ptr %t1710
  ret i64 %r1711
}
define i64 @rt_str_new() {
entry:
  %t1713 = alloca i64
  %r1712 = call i64 @rt_sv_handle()
  store i64 %r1712, ptr %t1713
  %r1714 = load i64, ptr %t1713
  ret i64 %r1714
}
define i64 @rt_str_new_reserve(i64 %a107) {
entry:
  %t1715 = alloca i64
  %t1717 = alloca i64
  %t1719 = alloca i64
  %t1721 = alloca i64
  %t1722 = alloca i64
  %t1727 = alloca i64
  %t1735 = alloca i64
  %t1738 = alloca i64
  %t1741 = alloca i64
  %t1744 = alloca i64
  %t1730 = alloca i64
  %t1746 = alloca i64
  store i64 %a107, ptr %t1715
  %r1716 = call i64 @rt_sv_handle()
  store i64 %r1716, ptr %t1717
  %r1718 = load i64, ptr %t1717
  store i64 %r1718, ptr %t1719
  %r1720 = load i64, ptr %t1715
  store i64 %r1720, ptr %t1721
  store i64 0, ptr %t1722
  %r1723 = load i64, ptr %t1721
  %r1724 = load i64, ptr %t1722
  %r1725 = icmp sgt i64 %r1723, %r1724
  %r1726 = zext i1 %r1725 to i64
  store i64 %r1726, ptr %t1727
  %r1728 = load i64, ptr %t1727
  %r1729 = icmp ne i64 %r1728, 0
  store i64 zeroinitializer, ptr %t1730
  br i1 %r1729, label %L1731, label %L1733
L1731:
  %r1734 = load i64, ptr %t1719
  store i64 %r1734, ptr %t1735
  %r1736 = load i64, ptr %t1735
  %r1737 = call i64 @rt_sv_obj(i64 %r1736)
  store i64 %r1737, ptr %t1738
  %r1739 = load i64, ptr %t1738
  %r1740 = load i64, ptr %t1715
  store i64 %r1740, ptr %t1741
  %r1742 = load i64, ptr %t1741
  %r1743 = call i64 @rt_s_reserve(i64 %r1739,i64 %r1742)
  store i64 %r1743, ptr %t1744
  store i64 0, ptr %t1730
  br label %L1733
L1733:
  %r1745 = load i64, ptr %t1719
  store i64 %r1745, ptr %t1746
  %r1747 = load i64, ptr %t1746
  ret i64 %r1747
}
define i64 @rt_str_copy(i64 %a108) {
entry:
  %t1748 = alloca i64
  %t1750 = alloca i64
  %t1753 = alloca i64
  %t1756 = alloca i64
  %t1758 = alloca i64
  %t1760 = alloca i64
  %t1762 = alloca i64
  %t1764 = alloca i64
  %t1765 = alloca i64
  %t1770 = alloca i64
  %t1778 = alloca i64
  %t1781 = alloca i64
  %t1783 = alloca i64
  %t1785 = alloca i64
  %t1788 = alloca i64
  %t1791 = alloca i64
  %t1793 = alloca i64
  %t1795 = alloca i64
  %t1798 = alloca i64
  %t1801 = alloca i64
  %t1804 = alloca i64
  %t1807 = alloca i64
  %t1809 = alloca i64
  %t1812 = alloca i64
  %t1815 = alloca i64
  %t1818 = alloca i64
  %t1824 = alloca i64
  %t1826 = alloca i64
  %t1829 = alloca i64
  %t1832 = alloca i64
  %t1773 = alloca i64
  %t1834 = alloca i64
  store i64 %a108, ptr %t1748
  %r1749 = load i64, ptr %t1748
  store i64 %r1749, ptr %t1750
  %r1751 = load i64, ptr %t1750
  %r1752 = call i64 @rt_sv_obj(i64 %r1751)
  store i64 %r1752, ptr %t1753
  %r1754 = load i64, ptr %t1753
  %r1755 = call i64 @rt_peek(i64 %r1754)
  store i64 %r1755, ptr %t1756
  %r1757 = load i64, ptr %t1756
  store i64 %r1757, ptr %t1758
  %r1759 = call i64 @rt_sv_handle()
  store i64 %r1759, ptr %t1760
  %r1761 = load i64, ptr %t1760
  store i64 %r1761, ptr %t1762
  %r1763 = load i64, ptr %t1758
  store i64 %r1763, ptr %t1764
  store i64 0, ptr %t1765
  %r1766 = load i64, ptr %t1764
  %r1767 = load i64, ptr %t1765
  %r1768 = icmp sgt i64 %r1766, %r1767
  %r1769 = zext i1 %r1768 to i64
  store i64 %r1769, ptr %t1770
  %r1771 = load i64, ptr %t1770
  %r1772 = icmp ne i64 %r1771, 0
  store i64 zeroinitializer, ptr %t1773
  br i1 %r1772, label %L1774, label %L1776
L1774:
  %r1777 = load i64, ptr %t1762
  store i64 %r1777, ptr %t1778
  %r1779 = load i64, ptr %t1778
  %r1780 = call i64 @rt_sv_obj(i64 %r1779)
  store i64 %r1780, ptr %t1781
  %r1782 = load i64, ptr %t1781
  store i64 %r1782, ptr %t1783
  %r1784 = load i64, ptr %t1783
  store i64 %r1784, ptr %t1785
  %r1786 = load i64, ptr %t1785
  %r1787 = load i64, ptr %t1758
  store i64 %r1787, ptr %t1788
  %r1789 = load i64, ptr %t1788
  %r1790 = call i64 @rt_s_reserve(i64 %r1786,i64 %r1789)
  store i64 %r1790, ptr %t1791
  %r1792 = load i64, ptr %t1783
  store i64 %r1792, ptr %t1793
  %r1794 = load i64, ptr %t1793
  store i64 2, ptr %t1795
  %r1796 = load i64, ptr %t1795
  %r1797 = call i64 @rt_at(i64 %r1794,i64 %r1796)
  store i64 %r1797, ptr %t1798
  %r1799 = load i64, ptr %t1798
  %r1800 = call i64 @rt_peek(i64 %r1799)
  store i64 %r1800, ptr %t1801
  %r1802 = load i64, ptr %t1801
  %r1803 = load i64, ptr %t1748
  store i64 %r1803, ptr %t1804
  %r1805 = load i64, ptr %t1804
  %r1806 = call i64 @rt_sv_obj(i64 %r1805)
  store i64 %r1806, ptr %t1807
  %r1808 = load i64, ptr %t1807
  store i64 2, ptr %t1809
  %r1810 = load i64, ptr %t1809
  %r1811 = call i64 @rt_at(i64 %r1808,i64 %r1810)
  store i64 %r1811, ptr %t1812
  %r1813 = load i64, ptr %t1812
  %r1814 = call i64 @rt_peek(i64 %r1813)
  store i64 %r1814, ptr %t1815
  %r1816 = load i64, ptr %t1815
  %r1817 = load i64, ptr %t1758
  store i64 %r1817, ptr %t1818
  %r1819 = load i64, ptr %t1818
  %r1820 = load i64, ptr %t1801
  %r1821 = load i64, ptr %t1815
  %r1822 = load i64, ptr %t1818
  %r1823 = call i64 @memcpy(i64 %r1820, i64 %r1821, i64 %r1822)
  store i64 %r1823, ptr %t1824
  %r1825 = load i64, ptr %t1783
  store i64 %r1825, ptr %t1826
  %r1827 = load i64, ptr %t1826
  %r1828 = load i64, ptr %t1758
  store i64 %r1828, ptr %t1829
  %r1830 = load i64, ptr %t1829
  %r1831 = call i64 @rt_poke(i64 %r1827,i64 %r1830)
  store i64 %r1831, ptr %t1832
  store i64 0, ptr %t1773
  br label %L1776
L1776:
  %r1833 = load i64, ptr %t1762
  store i64 %r1833, ptr %t1834
  %r1835 = load i64, ptr %t1834
  ret i64 %r1835
}
define i64 @rt_str_push_byte(i64 %a109,i64 %a110) {
entry:
  %t1836 = alloca i64
  %t1837 = alloca i64
  %t1839 = alloca i64
  %t1842 = alloca i64
  %t1844 = alloca i64
  %t1846 = alloca i64
  %t1849 = alloca i64
  %t1851 = alloca i64
  %t1853 = alloca i64
  %t1856 = alloca i64
  %t1857 = alloca i64
  %t1861 = alloca i64
  %t1864 = alloca i64
  %t1866 = alloca i64
  %t1868 = alloca i64
  %t1871 = alloca i64
  %t1874 = alloca i64
  %t1876 = alloca i64
  %t1880 = alloca i64
  %t1883 = alloca i64
  %t1886 = alloca i64
  %t1888 = alloca i64
  %t1891 = alloca i64
  %t1892 = alloca i64
  %t1896 = alloca i64
  %t1899 = alloca i64
  %t1900 = alloca i64
  store i64 %a109, ptr %t1836
  store i64 %a110, ptr %t1837
  %r1838 = load i64, ptr %t1836
  store i64 %r1838, ptr %t1839
  %r1840 = load i64, ptr %t1839
  %r1841 = call i64 @rt_sv_obj(i64 %r1840)
  store i64 %r1841, ptr %t1842
  %r1843 = load i64, ptr %t1842
  store i64 %r1843, ptr %t1844
  %r1845 = load i64, ptr %t1844
  store i64 %r1845, ptr %t1846
  %r1847 = load i64, ptr %t1846
  %r1848 = call i64 @rt_peek(i64 %r1847)
  store i64 %r1848, ptr %t1849
  %r1850 = load i64, ptr %t1849
  store i64 %r1850, ptr %t1851
  %r1852 = load i64, ptr %t1844
  store i64 %r1852, ptr %t1853
  %r1854 = load i64, ptr %t1853
  %r1855 = load i64, ptr %t1851
  store i64 %r1855, ptr %t1856
  store i64 1, ptr %t1857
  %r1858 = load i64, ptr %t1856
  %r1859 = load i64, ptr %t1857
  %r1860 = call i64 @rt_add(i64 %r1858, i64 %r1859)
  store i64 %r1860, ptr %t1861
  %r1862 = load i64, ptr %t1861
  %r1863 = call i64 @rt_s_reserve(i64 %r1854,i64 %r1862)
  store i64 %r1863, ptr %t1864
  %r1865 = load i64, ptr %t1844
  store i64 %r1865, ptr %t1866
  %r1867 = load i64, ptr %t1866
  store i64 2, ptr %t1868
  %r1869 = load i64, ptr %t1868
  %r1870 = call i64 @rt_at(i64 %r1867,i64 %r1869)
  store i64 %r1870, ptr %t1871
  %r1872 = load i64, ptr %t1871
  %r1873 = call i64 @rt_peek(i64 %r1872)
  store i64 %r1873, ptr %t1874
  %r1875 = load i64, ptr %t1851
  store i64 %r1875, ptr %t1876
  %r1877 = load i64, ptr %t1874
  %r1878 = load i64, ptr %t1876
  %r1879 = call i64 @rt_add(i64 %r1877, i64 %r1878)
  store i64 %r1879, ptr %t1880
  %r1881 = load i64, ptr %t1880
  %r1882 = load i64, ptr %t1837
  store i64 %r1882, ptr %t1883
  %r1884 = load i64, ptr %t1883
  %r1885 = call i64 @rt_poke8(i64 %r1881,i64 %r1884)
  store i64 %r1885, ptr %t1886
  %r1887 = load i64, ptr %t1844
  store i64 %r1887, ptr %t1888
  %r1889 = load i64, ptr %t1888
  %r1890 = load i64, ptr %t1851
  store i64 %r1890, ptr %t1891
  store i64 1, ptr %t1892
  %r1893 = load i64, ptr %t1891
  %r1894 = load i64, ptr %t1892
  %r1895 = call i64 @rt_add(i64 %r1893, i64 %r1894)
  store i64 %r1895, ptr %t1896
  %r1897 = load i64, ptr %t1896
  %r1898 = call i64 @rt_poke(i64 %r1889,i64 %r1897)
  store i64 %r1898, ptr %t1899
  store i64 0, ptr %t1900
  %r1901 = load i64, ptr %t1900
  ret i64 %r1901
}
define i64 @rt_str_push_char(i64 %a111,i64 %a112) {
entry:
  %t1902 = alloca i64
  %t1903 = alloca i64
  %t1905 = alloca i64
  %t1908 = alloca i64
  %t1913 = alloca i64
  %t1914 = alloca i64
  %t1919 = alloca i64
  %t1926 = alloca i64
  %t1922 = alloca i64
  %t1930 = alloca i64
  %t1933 = alloca i64
  %t1936 = alloca i64
  store i64 %a111, ptr %t1902
  store i64 %a112, ptr %t1903
  %r1904 = load i64, ptr %t1902
  store i64 %r1904, ptr %t1905
  %r1906 = load i64, ptr %t1905
  %r1907 = load i64, ptr %t1903
  store i64 %r1907, ptr %t1908
  %r1909 = load i64, ptr %t1908
  %r1910 = load i64, ptr %t1905
  %r1911 = load i64, ptr %t1908
  %r1912 = call i64 @tr_str_try_append_char(i64 %r1910, i64 %r1911)
  store i64 %r1912, ptr %t1913
  store i64 0, ptr %t1914
  %r1915 = load i64, ptr %t1913
  %r1916 = load i64, ptr %t1914
  %r1917 = icmp ne i64 %r1915, %r1916
  %r1918 = zext i1 %r1917 to i64
  store i64 %r1918, ptr %t1919
  %r1920 = load i64, ptr %t1919
  %r1921 = icmp ne i64 %r1920, 0
  store i64 zeroinitializer, ptr %t1922
  br i1 %r1921, label %L1923, label %L1925
L1923:
  store i64 0, ptr %t1926
  %r1927 = load i64, ptr %t1926
  ret i64 %r1927
L1928:
  store i64 0, ptr %t1922
  br label %L1925
L1925:
  %r1929 = load i64, ptr %t1902
  store i64 %r1929, ptr %t1930
  %r1931 = load i64, ptr %t1930
  %r1932 = load i64, ptr %t1903
  store i64 %r1932, ptr %t1933
  %r1934 = load i64, ptr %t1933
  %r1935 = call i64 @rt_str_push_char_grow(i64 %r1931,i64 %r1934)
  store i64 %r1935, ptr %t1936
  %r1937 = load i64, ptr %t1936
  ret i64 %r1937
}
define i64 @rt_str_push_char_grow(i64 %a113,i64 %a114) {
entry:
  %t1938 = alloca i64
  %t1939 = alloca i64
  %t1941 = alloca i64
  %t1942 = alloca i64
  %t1947 = alloca i64
  %t1955 = alloca i64
  %t1958 = alloca i64
  %t1961 = alloca i64
  %t1950 = alloca i64
  %t1965 = alloca i64
  %t1968 = alloca i64
  %t1970 = alloca i64
  %t1972 = alloca i64
  %t1975 = alloca i64
  %t1977 = alloca i64
  %t1979 = alloca i64
  %t1980 = alloca i64
  %t1985 = alloca i64
  %t1992 = alloca i64
  %t1995 = alloca i64
  %t1996 = alloca i64
  %t2001 = alloca i64
  %t2008 = alloca i64
  %t2010 = alloca i64
  %t2004 = alloca i64
  %t1988 = alloca i64
  %t2014 = alloca i64
  %t2016 = alloca i64
  %t2019 = alloca i64
  %t2021 = alloca i64
  %t2025 = alloca i64
  %t2028 = alloca i64
  %t2030 = alloca i64
  %t2032 = alloca i64
  %t2035 = alloca i64
  %t2038 = alloca i64
  %t2040 = alloca i64
  %t2044 = alloca i64
  %t2046 = alloca i64
  %t2048 = alloca i64
  %t2051 = alloca i64
  %t2054 = alloca i64
  %t2060 = alloca i64
  %t2063 = alloca i64
  %t2065 = alloca i64
  %t2069 = alloca i64
  %t2072 = alloca i64
  %t2073 = alloca i64
  store i64 %a113, ptr %t1938
  store i64 %a114, ptr %t1939
  %r1940 = load i64, ptr %t1939
  store i64 %r1940, ptr %t1941
  store i64 128, ptr %t1942
  %r1943 = load i64, ptr %t1941
  %r1944 = load i64, ptr %t1942
  %r1945 = icmp slt i64 %r1943, %r1944
  %r1946 = zext i1 %r1945 to i64
  store i64 %r1946, ptr %t1947
  %r1948 = load i64, ptr %t1947
  %r1949 = icmp ne i64 %r1948, 0
  store i64 zeroinitializer, ptr %t1950
  br i1 %r1949, label %L1951, label %L1953
L1951:
  %r1954 = load i64, ptr %t1938
  store i64 %r1954, ptr %t1955
  %r1956 = load i64, ptr %t1955
  %r1957 = load i64, ptr %t1939
  store i64 %r1957, ptr %t1958
  %r1959 = load i64, ptr %t1958
  %r1960 = call i64 @rt_str_push_byte(i64 %r1956,i64 %r1959)
  store i64 %r1960, ptr %t1961
  %r1962 = load i64, ptr %t1961
  ret i64 %r1962
L1963:
  store i64 0, ptr %t1950
  br label %L1953
L1953:
  %r1964 = load i64, ptr %t1938
  store i64 %r1964, ptr %t1965
  %r1966 = load i64, ptr %t1965
  %r1967 = call i64 @rt_sv_obj(i64 %r1966)
  store i64 %r1967, ptr %t1968
  %r1969 = load i64, ptr %t1968
  store i64 %r1969, ptr %t1970
  %r1971 = load i64, ptr %t1970
  store i64 %r1971, ptr %t1972
  %r1973 = load i64, ptr %t1972
  %r1974 = call i64 @rt_peek(i64 %r1973)
  store i64 %r1974, ptr %t1975
  %r1976 = load i64, ptr %t1975
  store i64 %r1976, ptr %t1977
  %r1978 = load i64, ptr %t1939
  store i64 %r1978, ptr %t1979
  store i64 2048, ptr %t1980
  %r1981 = load i64, ptr %t1979
  %r1982 = load i64, ptr %t1980
  %r1983 = icmp slt i64 %r1981, %r1982
  %r1984 = zext i1 %r1983 to i64
  store i64 %r1984, ptr %t1985
  %r1986 = load i64, ptr %t1985
  %r1987 = icmp ne i64 %r1986, 0
  store i64 zeroinitializer, ptr %t1988
  br i1 %r1987, label %L1989, label %L1990
L1989:
  store i64 2, ptr %t1992
  %r1993 = load i64, ptr %t1992
  store i64 %r1993, ptr %t1988
  br label %L1991
L1990:
  %r1994 = load i64, ptr %t1939
  store i64 %r1994, ptr %t1995
  store i64 65536, ptr %t1996
  %r1997 = load i64, ptr %t1995
  %r1998 = load i64, ptr %t1996
  %r1999 = icmp slt i64 %r1997, %r1998
  %r2000 = zext i1 %r1999 to i64
  store i64 %r2000, ptr %t2001
  %r2002 = load i64, ptr %t2001
  %r2003 = icmp ne i64 %r2002, 0
  store i64 zeroinitializer, ptr %t2004
  br i1 %r2003, label %L2005, label %L2006
L2005:
  store i64 3, ptr %t2008
  %r2009 = load i64, ptr %t2008
  store i64 %r2009, ptr %t2004
  br label %L2007
L2006:
  store i64 4, ptr %t2010
  %r2011 = load i64, ptr %t2010
  store i64 %r2011, ptr %t2004
  br label %L2007
L2007:
  %r2012 = load i64, ptr %t2004
  store i64 %r2012, ptr %t1988
  br label %L1991
L1991:
  %r2013 = load i64, ptr %t1988
  store i64 %r2013, ptr %t2014
  %r2015 = load i64, ptr %t1970
  store i64 %r2015, ptr %t2016
  %r2017 = load i64, ptr %t2016
  %r2018 = load i64, ptr %t1977
  store i64 %r2018, ptr %t2019
  %r2020 = load i64, ptr %t2014
  store i64 %r2020, ptr %t2021
  %r2022 = load i64, ptr %t2019
  %r2023 = load i64, ptr %t2021
  %r2024 = call i64 @rt_add(i64 %r2022, i64 %r2023)
  store i64 %r2024, ptr %t2025
  %r2026 = load i64, ptr %t2025
  %r2027 = call i64 @rt_s_reserve(i64 %r2017,i64 %r2026)
  store i64 %r2027, ptr %t2028
  %r2029 = load i64, ptr %t1970
  store i64 %r2029, ptr %t2030
  %r2031 = load i64, ptr %t2030
  store i64 2, ptr %t2032
  %r2033 = load i64, ptr %t2032
  %r2034 = call i64 @rt_at(i64 %r2031,i64 %r2033)
  store i64 %r2034, ptr %t2035
  %r2036 = load i64, ptr %t2035
  %r2037 = call i64 @rt_peek(i64 %r2036)
  store i64 %r2037, ptr %t2038
  %r2039 = load i64, ptr %t1977
  store i64 %r2039, ptr %t2040
  %r2041 = load i64, ptr %t2038
  %r2042 = load i64, ptr %t2040
  %r2043 = call i64 @rt_add(i64 %r2041, i64 %r2042)
  store i64 %r2043, ptr %t2044
  %r2045 = load i64, ptr %t2044
  store i64 %r2045, ptr %t2046
  %r2047 = load i64, ptr %t2046
  store i64 %r2047, ptr %t2048
  %r2049 = load i64, ptr %t2048
  %r2050 = load i64, ptr %t1939
  store i64 %r2050, ptr %t2051
  %r2052 = load i64, ptr %t2051
  %r2053 = load i64, ptr %t2014
  store i64 %r2053, ptr %t2054
  %r2055 = load i64, ptr %t2054
  %r2056 = load i64, ptr %t2048
  %r2057 = load i64, ptr %t2051
  %r2058 = load i64, ptr %t2054
  call void @tr_utf8_write(i64 %r2056, i64 %r2057, i64 %r2058)
  %r2059 = load i64, ptr %t1970
  store i64 %r2059, ptr %t2060
  %r2061 = load i64, ptr %t2060
  %r2062 = load i64, ptr %t1977
  store i64 %r2062, ptr %t2063
  %r2064 = load i64, ptr %t2014
  store i64 %r2064, ptr %t2065
  %r2066 = load i64, ptr %t2063
  %r2067 = load i64, ptr %t2065
  %r2068 = call i64 @rt_add(i64 %r2066, i64 %r2067)
  store i64 %r2068, ptr %t2069
  %r2070 = load i64, ptr %t2069
  %r2071 = call i64 @rt_poke(i64 %r2061,i64 %r2070)
  store i64 %r2071, ptr %t2072
  store i64 0, ptr %t2073
  %r2074 = load i64, ptr %t2073
  ret i64 %r2074
}
define i64 @rt_str_len(i64 %a115) {
entry:
  %t2075 = alloca i64
  %t2077 = alloca i64
  %t2080 = alloca i64
  %t2083 = alloca i64
  store i64 %a115, ptr %t2075
  %r2076 = load i64, ptr %t2075
  store i64 %r2076, ptr %t2077
  %r2078 = load i64, ptr %t2077
  %r2079 = call i64 @rt_sv_obj(i64 %r2078)
  store i64 %r2079, ptr %t2080
  %r2081 = load i64, ptr %t2080
  %r2082 = call i64 @rt_peek(i64 %r2081)
  store i64 %r2082, ptr %t2083
  %r2084 = load i64, ptr %t2083
  ret i64 %r2084
}
define i64 @rt_str_cstr(i64 %a116) {
entry:
  %t2085 = alloca i64
  %t2087 = alloca i64
  %t2090 = alloca i64
  %t2092 = alloca i64
  %t2094 = alloca i64
  %t2097 = alloca i64
  %t2100 = alloca i64
  %t2101 = alloca i64
  %t2105 = alloca i64
  %t2108 = alloca i64
  %t2110 = alloca i64
  %t2112 = alloca i64
  %t2115 = alloca i64
  %t2118 = alloca i64
  %t2120 = alloca i64
  %t2123 = alloca i64
  %t2127 = alloca i64
  %t2129 = alloca i64
  %t2132 = alloca i64
  %t2134 = alloca i64
  %t2136 = alloca i64
  %t2139 = alloca i64
  %t2142 = alloca i64
  store i64 %a116, ptr %t2085
  %r2086 = load i64, ptr %t2085
  store i64 %r2086, ptr %t2087
  %r2088 = load i64, ptr %t2087
  %r2089 = call i64 @rt_sv_obj(i64 %r2088)
  store i64 %r2089, ptr %t2090
  %r2091 = load i64, ptr %t2090
  store i64 %r2091, ptr %t2092
  %r2093 = load i64, ptr %t2092
  store i64 %r2093, ptr %t2094
  %r2095 = load i64, ptr %t2094
  %r2096 = load i64, ptr %t2092
  store i64 %r2096, ptr %t2097
  %r2098 = load i64, ptr %t2097
  %r2099 = call i64 @rt_peek(i64 %r2098)
  store i64 %r2099, ptr %t2100
  store i64 1, ptr %t2101
  %r2102 = load i64, ptr %t2100
  %r2103 = load i64, ptr %t2101
  %r2104 = call i64 @rt_add(i64 %r2102, i64 %r2103)
  store i64 %r2104, ptr %t2105
  %r2106 = load i64, ptr %t2105
  %r2107 = call i64 @rt_s_reserve(i64 %r2095,i64 %r2106)
  store i64 %r2107, ptr %t2108
  %r2109 = load i64, ptr %t2092
  store i64 %r2109, ptr %t2110
  %r2111 = load i64, ptr %t2110
  store i64 2, ptr %t2112
  %r2113 = load i64, ptr %t2112
  %r2114 = call i64 @rt_at(i64 %r2111,i64 %r2113)
  store i64 %r2114, ptr %t2115
  %r2116 = load i64, ptr %t2115
  %r2117 = call i64 @rt_peek(i64 %r2116)
  store i64 %r2117, ptr %t2118
  %r2119 = load i64, ptr %t2092
  store i64 %r2119, ptr %t2120
  %r2121 = load i64, ptr %t2120
  %r2122 = call i64 @rt_peek(i64 %r2121)
  store i64 %r2122, ptr %t2123
  %r2124 = load i64, ptr %t2118
  %r2125 = load i64, ptr %t2123
  %r2126 = call i64 @rt_add(i64 %r2124, i64 %r2125)
  store i64 %r2126, ptr %t2127
  %r2128 = load i64, ptr %t2127
  store i64 0, ptr %t2129
  %r2130 = load i64, ptr %t2129
  %r2131 = call i64 @rt_poke8(i64 %r2128,i64 %r2130)
  store i64 %r2131, ptr %t2132
  %r2133 = load i64, ptr %t2092
  store i64 %r2133, ptr %t2134
  %r2135 = load i64, ptr %t2134
  store i64 2, ptr %t2136
  %r2137 = load i64, ptr %t2136
  %r2138 = call i64 @rt_at(i64 %r2135,i64 %r2137)
  store i64 %r2138, ptr %t2139
  %r2140 = load i64, ptr %t2139
  %r2141 = call i64 @rt_peek(i64 %r2140)
  store i64 %r2141, ptr %t2142
  %r2143 = load i64, ptr %t2142
  ret i64 %r2143
}
define i64 @rt_s_append(i64 %a117,i64 %a118,i64 %a119) {
entry:
  %t2144 = alloca i64
  %t2145 = alloca i64
  %t2146 = alloca i64
  %t2148 = alloca i64
  %t2151 = alloca i64
  %t2153 = alloca i64
  %t2155 = alloca i64
  %t2158 = alloca i64
  %t2160 = alloca i64
  %t2162 = alloca i64
  %t2163 = alloca i64
  %t2168 = alloca i64
  %t2176 = alloca i64
  %t2179 = alloca i64
  %t2181 = alloca i64
  %t2185 = alloca i64
  %t2188 = alloca i64
  %t2190 = alloca i64
  %t2192 = alloca i64
  %t2195 = alloca i64
  %t2198 = alloca i64
  %t2200 = alloca i64
  %t2204 = alloca i64
  %t2207 = alloca i64
  %t2210 = alloca i64
  %t2216 = alloca i64
  %t2171 = alloca i64
  %t2218 = alloca i64
  %t2221 = alloca i64
  %t2223 = alloca i64
  %t2227 = alloca i64
  %t2230 = alloca i64
  store i64 %a117, ptr %t2144
  store i64 %a118, ptr %t2145
  store i64 %a119, ptr %t2146
  %r2147 = load i64, ptr %t2144
  store i64 %r2147, ptr %t2148
  %r2149 = load i64, ptr %t2148
  %r2150 = call i64 @rt_sv_obj(i64 %r2149)
  store i64 %r2150, ptr %t2151
  %r2152 = load i64, ptr %t2151
  store i64 %r2152, ptr %t2153
  %r2154 = load i64, ptr %t2153
  store i64 %r2154, ptr %t2155
  %r2156 = load i64, ptr %t2155
  %r2157 = call i64 @rt_peek(i64 %r2156)
  store i64 %r2157, ptr %t2158
  %r2159 = load i64, ptr %t2158
  store i64 %r2159, ptr %t2160
  %r2161 = load i64, ptr %t2146
  store i64 %r2161, ptr %t2162
  store i64 0, ptr %t2163
  %r2164 = load i64, ptr %t2162
  %r2165 = load i64, ptr %t2163
  %r2166 = icmp sgt i64 %r2164, %r2165
  %r2167 = zext i1 %r2166 to i64
  store i64 %r2167, ptr %t2168
  %r2169 = load i64, ptr %t2168
  %r2170 = icmp ne i64 %r2169, 0
  store i64 zeroinitializer, ptr %t2171
  br i1 %r2170, label %L2172, label %L2174
L2172:
  %r2175 = load i64, ptr %t2153
  store i64 %r2175, ptr %t2176
  %r2177 = load i64, ptr %t2176
  %r2178 = load i64, ptr %t2160
  store i64 %r2178, ptr %t2179
  %r2180 = load i64, ptr %t2146
  store i64 %r2180, ptr %t2181
  %r2182 = load i64, ptr %t2179
  %r2183 = load i64, ptr %t2181
  %r2184 = call i64 @rt_add(i64 %r2182, i64 %r2183)
  store i64 %r2184, ptr %t2185
  %r2186 = load i64, ptr %t2185
  %r2187 = call i64 @rt_s_reserve(i64 %r2177,i64 %r2186)
  store i64 %r2187, ptr %t2188
  %r2189 = load i64, ptr %t2153
  store i64 %r2189, ptr %t2190
  %r2191 = load i64, ptr %t2190
  store i64 2, ptr %t2192
  %r2193 = load i64, ptr %t2192
  %r2194 = call i64 @rt_at(i64 %r2191,i64 %r2193)
  store i64 %r2194, ptr %t2195
  %r2196 = load i64, ptr %t2195
  %r2197 = call i64 @rt_peek(i64 %r2196)
  store i64 %r2197, ptr %t2198
  %r2199 = load i64, ptr %t2160
  store i64 %r2199, ptr %t2200
  %r2201 = load i64, ptr %t2198
  %r2202 = load i64, ptr %t2200
  %r2203 = call i64 @rt_add(i64 %r2201, i64 %r2202)
  store i64 %r2203, ptr %t2204
  %r2205 = load i64, ptr %t2204
  %r2206 = load i64, ptr %t2145
  store i64 %r2206, ptr %t2207
  %r2208 = load i64, ptr %t2207
  %r2209 = load i64, ptr %t2146
  store i64 %r2209, ptr %t2210
  %r2211 = load i64, ptr %t2210
  %r2212 = load i64, ptr %t2204
  %r2213 = load i64, ptr %t2207
  %r2214 = load i64, ptr %t2210
  %r2215 = call i64 @memcpy(i64 %r2212, i64 %r2213, i64 %r2214)
  store i64 %r2215, ptr %t2216
  store i64 0, ptr %t2171
  br label %L2174
L2174:
  %r2217 = load i64, ptr %t2153
  store i64 %r2217, ptr %t2218
  %r2219 = load i64, ptr %t2218
  %r2220 = load i64, ptr %t2160
  store i64 %r2220, ptr %t2221
  %r2222 = load i64, ptr %t2146
  store i64 %r2222, ptr %t2223
  %r2224 = load i64, ptr %t2221
  %r2225 = load i64, ptr %t2223
  %r2226 = call i64 @rt_add(i64 %r2224, i64 %r2225)
  store i64 %r2226, ptr %t2227
  %r2228 = load i64, ptr %t2227
  %r2229 = call i64 @rt_poke(i64 %r2219,i64 %r2228)
  store i64 %r2229, ptr %t2230
  ret i64 0
}
define i64 @rt_str_push_bytes(i64 %a120,i64 %a121,i64 %a122) {
entry:
  %t2231 = alloca i64
  %t2232 = alloca i64
  %t2233 = alloca i64
  %t2235 = alloca i64
  %t2236 = alloca i64
  %t2241 = alloca i64
  %t2249 = alloca i64
  %t2244 = alloca i64
  %t2251 = alloca i64
  %t2254 = alloca i64
  %t2257 = alloca i64
  %t2260 = alloca i64
  %t2261 = alloca i64
  store i64 %a120, ptr %t2231
  store i64 %a121, ptr %t2232
  store i64 %a122, ptr %t2233
  %r2234 = load i64, ptr %t2233
  store i64 %r2234, ptr %t2235
  store i64 0, ptr %t2236
  %r2237 = load i64, ptr %t2235
  %r2238 = load i64, ptr %t2236
  %r2239 = icmp slt i64 %r2237, %r2238
  %r2240 = zext i1 %r2239 to i64
  store i64 %r2240, ptr %t2241
  %r2242 = load i64, ptr %t2241
  %r2243 = icmp ne i64 %r2242, 0
  store i64 zeroinitializer, ptr %t2244
  br i1 %r2243, label %L2245, label %L2247
L2245:
  %r2248 = call i64 @rt_sv_fail()
  store i64 %r2248, ptr %t2249
  store i64 0, ptr %t2244
  br label %L2247
L2247:
  %r2250 = load i64, ptr %t2231
  store i64 %r2250, ptr %t2251
  %r2252 = load i64, ptr %t2251
  %r2253 = load i64, ptr %t2232
  store i64 %r2253, ptr %t2254
  %r2255 = load i64, ptr %t2254
  %r2256 = load i64, ptr %t2233
  store i64 %r2256, ptr %t2257
  %r2258 = load i64, ptr %t2257
  %r2259 = call i64 @rt_s_append(i64 %r2252,i64 %r2255,i64 %r2258)
  store i64 %r2259, ptr %t2260
  store i64 0, ptr %t2261
  %r2262 = load i64, ptr %t2261
  ret i64 %r2262
}
define i64 @rt_str_push_handle(i64 %a123,i64 %a124) {
entry:
  %t2263 = alloca i64
  %t2264 = alloca i64
  %t2266 = alloca i64
  %t2269 = alloca i64
  %t2272 = alloca i64
  %t2274 = alloca i64
  %t2276 = alloca i64
  %t2279 = alloca i64
  %t2281 = alloca i64
  %t2283 = alloca i64
  %t2286 = alloca i64
  %t2288 = alloca i64
  %t2290 = alloca i64
  %t2291 = alloca i64
  %t2296 = alloca i64
  %t2304 = alloca i64
  %t2307 = alloca i64
  %t2309 = alloca i64
  %t2313 = alloca i64
  %t2316 = alloca i64
  %t2318 = alloca i64
  %t2320 = alloca i64
  %t2323 = alloca i64
  %t2326 = alloca i64
  %t2328 = alloca i64
  %t2332 = alloca i64
  %t2335 = alloca i64
  %t2338 = alloca i64
  %t2340 = alloca i64
  %t2343 = alloca i64
  %t2346 = alloca i64
  %t2349 = alloca i64
  %t2355 = alloca i64
  %t2299 = alloca i64
  %t2357 = alloca i64
  %t2360 = alloca i64
  %t2362 = alloca i64
  %t2366 = alloca i64
  %t2369 = alloca i64
  %t2370 = alloca i64
  store i64 %a123, ptr %t2263
  store i64 %a124, ptr %t2264
  %r2265 = load i64, ptr %t2264
  store i64 %r2265, ptr %t2266
  %r2267 = load i64, ptr %t2266
  %r2268 = call i64 @rt_sv_obj(i64 %r2267)
  store i64 %r2268, ptr %t2269
  %r2270 = load i64, ptr %t2269
  %r2271 = call i64 @rt_peek(i64 %r2270)
  store i64 %r2271, ptr %t2272
  %r2273 = load i64, ptr %t2272
  store i64 %r2273, ptr %t2274
  %r2275 = load i64, ptr %t2263
  store i64 %r2275, ptr %t2276
  %r2277 = load i64, ptr %t2276
  %r2278 = call i64 @rt_sv_obj(i64 %r2277)
  store i64 %r2278, ptr %t2279
  %r2280 = load i64, ptr %t2279
  store i64 %r2280, ptr %t2281
  %r2282 = load i64, ptr %t2281
  store i64 %r2282, ptr %t2283
  %r2284 = load i64, ptr %t2283
  %r2285 = call i64 @rt_peek(i64 %r2284)
  store i64 %r2285, ptr %t2286
  %r2287 = load i64, ptr %t2286
  store i64 %r2287, ptr %t2288
  %r2289 = load i64, ptr %t2274
  store i64 %r2289, ptr %t2290
  store i64 0, ptr %t2291
  %r2292 = load i64, ptr %t2290
  %r2293 = load i64, ptr %t2291
  %r2294 = icmp sgt i64 %r2292, %r2293
  %r2295 = zext i1 %r2294 to i64
  store i64 %r2295, ptr %t2296
  %r2297 = load i64, ptr %t2296
  %r2298 = icmp ne i64 %r2297, 0
  store i64 zeroinitializer, ptr %t2299
  br i1 %r2298, label %L2300, label %L2302
L2300:
  %r2303 = load i64, ptr %t2281
  store i64 %r2303, ptr %t2304
  %r2305 = load i64, ptr %t2304
  %r2306 = load i64, ptr %t2288
  store i64 %r2306, ptr %t2307
  %r2308 = load i64, ptr %t2274
  store i64 %r2308, ptr %t2309
  %r2310 = load i64, ptr %t2307
  %r2311 = load i64, ptr %t2309
  %r2312 = call i64 @rt_add(i64 %r2310, i64 %r2311)
  store i64 %r2312, ptr %t2313
  %r2314 = load i64, ptr %t2313
  %r2315 = call i64 @rt_s_reserve(i64 %r2305,i64 %r2314)
  store i64 %r2315, ptr %t2316
  %r2317 = load i64, ptr %t2281
  store i64 %r2317, ptr %t2318
  %r2319 = load i64, ptr %t2318
  store i64 2, ptr %t2320
  %r2321 = load i64, ptr %t2320
  %r2322 = call i64 @rt_at(i64 %r2319,i64 %r2321)
  store i64 %r2322, ptr %t2323
  %r2324 = load i64, ptr %t2323
  %r2325 = call i64 @rt_peek(i64 %r2324)
  store i64 %r2325, ptr %t2326
  %r2327 = load i64, ptr %t2288
  store i64 %r2327, ptr %t2328
  %r2329 = load i64, ptr %t2326
  %r2330 = load i64, ptr %t2328
  %r2331 = call i64 @rt_add(i64 %r2329, i64 %r2330)
  store i64 %r2331, ptr %t2332
  %r2333 = load i64, ptr %t2332
  %r2334 = load i64, ptr %t2264
  store i64 %r2334, ptr %t2335
  %r2336 = load i64, ptr %t2335
  %r2337 = call i64 @rt_sv_obj(i64 %r2336)
  store i64 %r2337, ptr %t2338
  %r2339 = load i64, ptr %t2338
  store i64 2, ptr %t2340
  %r2341 = load i64, ptr %t2340
  %r2342 = call i64 @rt_at(i64 %r2339,i64 %r2341)
  store i64 %r2342, ptr %t2343
  %r2344 = load i64, ptr %t2343
  %r2345 = call i64 @rt_peek(i64 %r2344)
  store i64 %r2345, ptr %t2346
  %r2347 = load i64, ptr %t2346
  %r2348 = load i64, ptr %t2274
  store i64 %r2348, ptr %t2349
  %r2350 = load i64, ptr %t2349
  %r2351 = load i64, ptr %t2332
  %r2352 = load i64, ptr %t2346
  %r2353 = load i64, ptr %t2349
  %r2354 = call i64 @memcpy(i64 %r2351, i64 %r2352, i64 %r2353)
  store i64 %r2354, ptr %t2355
  store i64 0, ptr %t2299
  br label %L2302
L2302:
  %r2356 = load i64, ptr %t2281
  store i64 %r2356, ptr %t2357
  %r2358 = load i64, ptr %t2357
  %r2359 = load i64, ptr %t2288
  store i64 %r2359, ptr %t2360
  %r2361 = load i64, ptr %t2274
  store i64 %r2361, ptr %t2362
  %r2363 = load i64, ptr %t2360
  %r2364 = load i64, ptr %t2362
  %r2365 = call i64 @rt_add(i64 %r2363, i64 %r2364)
  store i64 %r2365, ptr %t2366
  %r2367 = load i64, ptr %t2366
  %r2368 = call i64 @rt_poke(i64 %r2358,i64 %r2367)
  store i64 %r2368, ptr %t2369
  store i64 0, ptr %t2370
  %r2371 = load i64, ptr %t2370
  ret i64 %r2371
}
define i64 @rt_str_push_cstr(i64 %a125,i64 %a126) {
entry:
  %t2372 = alloca i64
  %t2373 = alloca i64
  %t2374 = alloca i64
  %t2376 = alloca i64
  %t2381 = alloca i64
  %t2383 = alloca i64
  %t2387 = alloca i64
  %t2390 = alloca i64
  %t2391 = alloca i64
  %t2396 = alloca i64
  %t2399 = alloca i64
  %t2403 = alloca i64
  %t2406 = alloca i64
  %t2409 = alloca i64
  %t2412 = alloca i64
  %t2415 = alloca i64
  %t2416 = alloca i64
  store i64 %a125, ptr %t2372
  store i64 %a126, ptr %t2373
  store i64 0, ptr %t2374
  %r2375 = load i64, ptr %t2374
  store i64 %r2375, ptr %t2376
  br label %L2377
L2377:
  %r2380 = load i64, ptr %t2373
  store i64 %r2380, ptr %t2381
  %r2382 = load i64, ptr %t2376
  store i64 %r2382, ptr %t2383
  %r2384 = load i64, ptr %t2381
  %r2385 = load i64, ptr %t2383
  %r2386 = call i64 @rt_add(i64 %r2384, i64 %r2385)
  store i64 %r2386, ptr %t2387
  %r2388 = load i64, ptr %t2387
  %r2389 = call i64 @rt_peek8(i64 %r2388)
  store i64 %r2389, ptr %t2390
  store i64 0, ptr %t2391
  %r2392 = load i64, ptr %t2390
  %r2393 = load i64, ptr %t2391
  %r2394 = icmp ne i64 %r2392, %r2393
  %r2395 = zext i1 %r2394 to i64
  store i64 %r2395, ptr %t2396
  %r2397 = load i64, ptr %t2396
  %r2398 = icmp ne i64 %r2397, 0
  br i1 %r2398, label %L2378, label %L2379
L2378:
  store i64 1, ptr %t2399
  %r2400 = load i64, ptr %t2376
  %r2401 = load i64, ptr %t2399
  %r2402 = call i64 @rt_add(i64 %r2400, i64 %r2401)
  store i64 %r2402, ptr %t2403
  %r2404 = load i64, ptr %t2403
  store i64 %r2404, ptr %t2376
  br label %L2377
L2379:
  %r2405 = load i64, ptr %t2372
  store i64 %r2405, ptr %t2406
  %r2407 = load i64, ptr %t2406
  %r2408 = load i64, ptr %t2373
  store i64 %r2408, ptr %t2409
  %r2410 = load i64, ptr %t2409
  %r2411 = load i64, ptr %t2376
  store i64 %r2411, ptr %t2412
  %r2413 = load i64, ptr %t2412
  %r2414 = call i64 @rt_s_append(i64 %r2407,i64 %r2410,i64 %r2413)
  store i64 %r2414, ptr %t2415
  store i64 0, ptr %t2416
  %r2417 = load i64, ptr %t2416
  ret i64 %r2417
}
define i64 @rt_decimal_digits(i64 %a127) {
entry:
  %t2418 = alloca i64
  %t2420 = alloca i64
  %t2421 = alloca i64
  %t2426 = alloca i64
  %t2434 = alloca i64
  %t2435 = alloca i64
  %t2440 = alloca i64
  %t2448 = alloca i64
  %t2449 = alloca i64
  %t2454 = alloca i64
  %t2461 = alloca i64
  %t2457 = alloca i64
  %t2465 = alloca i64
  %t2466 = alloca i64
  %t2471 = alloca i64
  %t2478 = alloca i64
  %t2474 = alloca i64
  %t2482 = alloca i64
  %t2483 = alloca i64
  %t2488 = alloca i64
  %t2495 = alloca i64
  %t2491 = alloca i64
  %t2499 = alloca i64
  %t2500 = alloca i64
  %t2505 = alloca i64
  %t2512 = alloca i64
  %t2508 = alloca i64
  %t2515 = alloca i64
  %t2443 = alloca i64
  %t2519 = alloca i64
  %t2520 = alloca i64
  %t2525 = alloca i64
  %t2532 = alloca i64
  %t2528 = alloca i64
  %t2536 = alloca i64
  %t2537 = alloca i64
  %t2542 = alloca i64
  %t2549 = alloca i64
  %t2545 = alloca i64
  %t2553 = alloca i64
  %t2554 = alloca i64
  %t2559 = alloca i64
  %t2566 = alloca i64
  %t2562 = alloca i64
  %t2570 = alloca i64
  %t2571 = alloca i64
  %t2576 = alloca i64
  %t2583 = alloca i64
  %t2579 = alloca i64
  %t2586 = alloca i64
  %t2429 = alloca i64
  %t2590 = alloca i64
  %t2591 = alloca i64
  %t2596 = alloca i64
  %t2604 = alloca i64
  %t2605 = alloca i64
  %t2610 = alloca i64
  %t2617 = alloca i64
  %t2613 = alloca i64
  %t2621 = alloca i64
  %t2622 = alloca i64
  %t2627 = alloca i64
  %t2634 = alloca i64
  %t2630 = alloca i64
  %t2638 = alloca i64
  %t2639 = alloca i64
  %t2644 = alloca i64
  %t2651 = alloca i64
  %t2647 = alloca i64
  %t2655 = alloca i64
  %t2656 = alloca i64
  %t2661 = alloca i64
  %t2668 = alloca i64
  %t2664 = alloca i64
  %t2671 = alloca i64
  %t2599 = alloca i64
  %t2675 = alloca i64
  %t2676 = alloca i64
  %t2681 = alloca i64
  %t2688 = alloca i64
  %t2684 = alloca i64
  %t2692 = alloca i64
  %t2693 = alloca i64
  %t2698 = alloca i64
  %t2705 = alloca i64
  %t2701 = alloca i64
  %t2709 = alloca i64
  %t2710 = alloca i64
  %t2715 = alloca i64
  %t2722 = alloca i64
  %t2718 = alloca i64
  %t2725 = alloca i64
  store i64 %a127, ptr %t2418
  %r2419 = load i64, ptr %t2418
  store i64 %r2419, ptr %t2420
  store i64 -10000000000, ptr %t2421
  %r2422 = load i64, ptr %t2420
  %r2423 = load i64, ptr %t2421
  %r2424 = icmp sgt i64 %r2422, %r2423
  %r2425 = zext i1 %r2424 to i64
  store i64 %r2425, ptr %t2426
  %r2427 = load i64, ptr %t2426
  %r2428 = icmp ne i64 %r2427, 0
  store i64 zeroinitializer, ptr %t2429
  br i1 %r2428, label %L2430, label %L2432
L2430:
  %r2433 = load i64, ptr %t2418
  store i64 %r2433, ptr %t2434
  store i64 -100000, ptr %t2435
  %r2436 = load i64, ptr %t2434
  %r2437 = load i64, ptr %t2435
  %r2438 = icmp sgt i64 %r2436, %r2437
  %r2439 = zext i1 %r2438 to i64
  store i64 %r2439, ptr %t2440
  %r2441 = load i64, ptr %t2440
  %r2442 = icmp ne i64 %r2441, 0
  store i64 zeroinitializer, ptr %t2443
  br i1 %r2442, label %L2444, label %L2446
L2444:
  %r2447 = load i64, ptr %t2418
  store i64 %r2447, ptr %t2448
  store i64 -10, ptr %t2449
  %r2450 = load i64, ptr %t2448
  %r2451 = load i64, ptr %t2449
  %r2452 = icmp sgt i64 %r2450, %r2451
  %r2453 = zext i1 %r2452 to i64
  store i64 %r2453, ptr %t2454
  %r2455 = load i64, ptr %t2454
  %r2456 = icmp ne i64 %r2455, 0
  store i64 zeroinitializer, ptr %t2457
  br i1 %r2456, label %L2458, label %L2460
L2458:
  store i64 1, ptr %t2461
  %r2462 = load i64, ptr %t2461
  ret i64 %r2462
L2463:
  store i64 0, ptr %t2457
  br label %L2460
L2460:
  %r2464 = load i64, ptr %t2418
  store i64 %r2464, ptr %t2465
  store i64 -100, ptr %t2466
  %r2467 = load i64, ptr %t2465
  %r2468 = load i64, ptr %t2466
  %r2469 = icmp sgt i64 %r2467, %r2468
  %r2470 = zext i1 %r2469 to i64
  store i64 %r2470, ptr %t2471
  %r2472 = load i64, ptr %t2471
  %r2473 = icmp ne i64 %r2472, 0
  store i64 zeroinitializer, ptr %t2474
  br i1 %r2473, label %L2475, label %L2477
L2475:
  store i64 2, ptr %t2478
  %r2479 = load i64, ptr %t2478
  ret i64 %r2479
L2480:
  store i64 0, ptr %t2474
  br label %L2477
L2477:
  %r2481 = load i64, ptr %t2418
  store i64 %r2481, ptr %t2482
  store i64 -1000, ptr %t2483
  %r2484 = load i64, ptr %t2482
  %r2485 = load i64, ptr %t2483
  %r2486 = icmp sgt i64 %r2484, %r2485
  %r2487 = zext i1 %r2486 to i64
  store i64 %r2487, ptr %t2488
  %r2489 = load i64, ptr %t2488
  %r2490 = icmp ne i64 %r2489, 0
  store i64 zeroinitializer, ptr %t2491
  br i1 %r2490, label %L2492, label %L2494
L2492:
  store i64 3, ptr %t2495
  %r2496 = load i64, ptr %t2495
  ret i64 %r2496
L2497:
  store i64 0, ptr %t2491
  br label %L2494
L2494:
  %r2498 = load i64, ptr %t2418
  store i64 %r2498, ptr %t2499
  store i64 -10000, ptr %t2500
  %r2501 = load i64, ptr %t2499
  %r2502 = load i64, ptr %t2500
  %r2503 = icmp sgt i64 %r2501, %r2502
  %r2504 = zext i1 %r2503 to i64
  store i64 %r2504, ptr %t2505
  %r2506 = load i64, ptr %t2505
  %r2507 = icmp ne i64 %r2506, 0
  store i64 zeroinitializer, ptr %t2508
  br i1 %r2507, label %L2509, label %L2511
L2509:
  store i64 4, ptr %t2512
  %r2513 = load i64, ptr %t2512
  ret i64 %r2513
L2514:
  store i64 0, ptr %t2508
  br label %L2511
L2511:
  store i64 5, ptr %t2515
  %r2516 = load i64, ptr %t2515
  ret i64 %r2516
L2517:
  store i64 0, ptr %t2443
  br label %L2446
L2446:
  %r2518 = load i64, ptr %t2418
  store i64 %r2518, ptr %t2519
  store i64 -1000000, ptr %t2520
  %r2521 = load i64, ptr %t2519
  %r2522 = load i64, ptr %t2520
  %r2523 = icmp sgt i64 %r2521, %r2522
  %r2524 = zext i1 %r2523 to i64
  store i64 %r2524, ptr %t2525
  %r2526 = load i64, ptr %t2525
  %r2527 = icmp ne i64 %r2526, 0
  store i64 zeroinitializer, ptr %t2528
  br i1 %r2527, label %L2529, label %L2531
L2529:
  store i64 6, ptr %t2532
  %r2533 = load i64, ptr %t2532
  ret i64 %r2533
L2534:
  store i64 0, ptr %t2528
  br label %L2531
L2531:
  %r2535 = load i64, ptr %t2418
  store i64 %r2535, ptr %t2536
  store i64 -10000000, ptr %t2537
  %r2538 = load i64, ptr %t2536
  %r2539 = load i64, ptr %t2537
  %r2540 = icmp sgt i64 %r2538, %r2539
  %r2541 = zext i1 %r2540 to i64
  store i64 %r2541, ptr %t2542
  %r2543 = load i64, ptr %t2542
  %r2544 = icmp ne i64 %r2543, 0
  store i64 zeroinitializer, ptr %t2545
  br i1 %r2544, label %L2546, label %L2548
L2546:
  store i64 7, ptr %t2549
  %r2550 = load i64, ptr %t2549
  ret i64 %r2550
L2551:
  store i64 0, ptr %t2545
  br label %L2548
L2548:
  %r2552 = load i64, ptr %t2418
  store i64 %r2552, ptr %t2553
  store i64 -100000000, ptr %t2554
  %r2555 = load i64, ptr %t2553
  %r2556 = load i64, ptr %t2554
  %r2557 = icmp sgt i64 %r2555, %r2556
  %r2558 = zext i1 %r2557 to i64
  store i64 %r2558, ptr %t2559
  %r2560 = load i64, ptr %t2559
  %r2561 = icmp ne i64 %r2560, 0
  store i64 zeroinitializer, ptr %t2562
  br i1 %r2561, label %L2563, label %L2565
L2563:
  store i64 8, ptr %t2566
  %r2567 = load i64, ptr %t2566
  ret i64 %r2567
L2568:
  store i64 0, ptr %t2562
  br label %L2565
L2565:
  %r2569 = load i64, ptr %t2418
  store i64 %r2569, ptr %t2570
  store i64 -1000000000, ptr %t2571
  %r2572 = load i64, ptr %t2570
  %r2573 = load i64, ptr %t2571
  %r2574 = icmp sgt i64 %r2572, %r2573
  %r2575 = zext i1 %r2574 to i64
  store i64 %r2575, ptr %t2576
  %r2577 = load i64, ptr %t2576
  %r2578 = icmp ne i64 %r2577, 0
  store i64 zeroinitializer, ptr %t2579
  br i1 %r2578, label %L2580, label %L2582
L2580:
  store i64 9, ptr %t2583
  %r2584 = load i64, ptr %t2583
  ret i64 %r2584
L2585:
  store i64 0, ptr %t2579
  br label %L2582
L2582:
  store i64 10, ptr %t2586
  %r2587 = load i64, ptr %t2586
  ret i64 %r2587
L2588:
  store i64 0, ptr %t2429
  br label %L2432
L2432:
  %r2589 = load i64, ptr %t2418
  store i64 %r2589, ptr %t2590
  store i64 -1000000000000000, ptr %t2591
  %r2592 = load i64, ptr %t2590
  %r2593 = load i64, ptr %t2591
  %r2594 = icmp sgt i64 %r2592, %r2593
  %r2595 = zext i1 %r2594 to i64
  store i64 %r2595, ptr %t2596
  %r2597 = load i64, ptr %t2596
  %r2598 = icmp ne i64 %r2597, 0
  store i64 zeroinitializer, ptr %t2599
  br i1 %r2598, label %L2600, label %L2602
L2600:
  %r2603 = load i64, ptr %t2418
  store i64 %r2603, ptr %t2604
  store i64 -100000000000, ptr %t2605
  %r2606 = load i64, ptr %t2604
  %r2607 = load i64, ptr %t2605
  %r2608 = icmp sgt i64 %r2606, %r2607
  %r2609 = zext i1 %r2608 to i64
  store i64 %r2609, ptr %t2610
  %r2611 = load i64, ptr %t2610
  %r2612 = icmp ne i64 %r2611, 0
  store i64 zeroinitializer, ptr %t2613
  br i1 %r2612, label %L2614, label %L2616
L2614:
  store i64 11, ptr %t2617
  %r2618 = load i64, ptr %t2617
  ret i64 %r2618
L2619:
  store i64 0, ptr %t2613
  br label %L2616
L2616:
  %r2620 = load i64, ptr %t2418
  store i64 %r2620, ptr %t2621
  store i64 -1000000000000, ptr %t2622
  %r2623 = load i64, ptr %t2621
  %r2624 = load i64, ptr %t2622
  %r2625 = icmp sgt i64 %r2623, %r2624
  %r2626 = zext i1 %r2625 to i64
  store i64 %r2626, ptr %t2627
  %r2628 = load i64, ptr %t2627
  %r2629 = icmp ne i64 %r2628, 0
  store i64 zeroinitializer, ptr %t2630
  br i1 %r2629, label %L2631, label %L2633
L2631:
  store i64 12, ptr %t2634
  %r2635 = load i64, ptr %t2634
  ret i64 %r2635
L2636:
  store i64 0, ptr %t2630
  br label %L2633
L2633:
  %r2637 = load i64, ptr %t2418
  store i64 %r2637, ptr %t2638
  store i64 -10000000000000, ptr %t2639
  %r2640 = load i64, ptr %t2638
  %r2641 = load i64, ptr %t2639
  %r2642 = icmp sgt i64 %r2640, %r2641
  %r2643 = zext i1 %r2642 to i64
  store i64 %r2643, ptr %t2644
  %r2645 = load i64, ptr %t2644
  %r2646 = icmp ne i64 %r2645, 0
  store i64 zeroinitializer, ptr %t2647
  br i1 %r2646, label %L2648, label %L2650
L2648:
  store i64 13, ptr %t2651
  %r2652 = load i64, ptr %t2651
  ret i64 %r2652
L2653:
  store i64 0, ptr %t2647
  br label %L2650
L2650:
  %r2654 = load i64, ptr %t2418
  store i64 %r2654, ptr %t2655
  store i64 -100000000000000, ptr %t2656
  %r2657 = load i64, ptr %t2655
  %r2658 = load i64, ptr %t2656
  %r2659 = icmp sgt i64 %r2657, %r2658
  %r2660 = zext i1 %r2659 to i64
  store i64 %r2660, ptr %t2661
  %r2662 = load i64, ptr %t2661
  %r2663 = icmp ne i64 %r2662, 0
  store i64 zeroinitializer, ptr %t2664
  br i1 %r2663, label %L2665, label %L2667
L2665:
  store i64 14, ptr %t2668
  %r2669 = load i64, ptr %t2668
  ret i64 %r2669
L2670:
  store i64 0, ptr %t2664
  br label %L2667
L2667:
  store i64 15, ptr %t2671
  %r2672 = load i64, ptr %t2671
  ret i64 %r2672
L2673:
  store i64 0, ptr %t2599
  br label %L2602
L2602:
  %r2674 = load i64, ptr %t2418
  store i64 %r2674, ptr %t2675
  store i64 -10000000000000000, ptr %t2676
  %r2677 = load i64, ptr %t2675
  %r2678 = load i64, ptr %t2676
  %r2679 = icmp sgt i64 %r2677, %r2678
  %r2680 = zext i1 %r2679 to i64
  store i64 %r2680, ptr %t2681
  %r2682 = load i64, ptr %t2681
  %r2683 = icmp ne i64 %r2682, 0
  store i64 zeroinitializer, ptr %t2684
  br i1 %r2683, label %L2685, label %L2687
L2685:
  store i64 16, ptr %t2688
  %r2689 = load i64, ptr %t2688
  ret i64 %r2689
L2690:
  store i64 0, ptr %t2684
  br label %L2687
L2687:
  %r2691 = load i64, ptr %t2418
  store i64 %r2691, ptr %t2692
  store i64 -100000000000000000, ptr %t2693
  %r2694 = load i64, ptr %t2692
  %r2695 = load i64, ptr %t2693
  %r2696 = icmp sgt i64 %r2694, %r2695
  %r2697 = zext i1 %r2696 to i64
  store i64 %r2697, ptr %t2698
  %r2699 = load i64, ptr %t2698
  %r2700 = icmp ne i64 %r2699, 0
  store i64 zeroinitializer, ptr %t2701
  br i1 %r2700, label %L2702, label %L2704
L2702:
  store i64 17, ptr %t2705
  %r2706 = load i64, ptr %t2705
  ret i64 %r2706
L2707:
  store i64 0, ptr %t2701
  br label %L2704
L2704:
  %r2708 = load i64, ptr %t2418
  store i64 %r2708, ptr %t2709
  store i64 -1000000000000000000, ptr %t2710
  %r2711 = load i64, ptr %t2709
  %r2712 = load i64, ptr %t2710
  %r2713 = icmp sgt i64 %r2711, %r2712
  %r2714 = zext i1 %r2713 to i64
  store i64 %r2714, ptr %t2715
  %r2716 = load i64, ptr %t2715
  %r2717 = icmp ne i64 %r2716, 0
  store i64 zeroinitializer, ptr %t2718
  br i1 %r2717, label %L2719, label %L2721
L2719:
  store i64 18, ptr %t2722
  %r2723 = load i64, ptr %t2722
  ret i64 %r2723
L2724:
  store i64 0, ptr %t2718
  br label %L2721
L2721:
  store i64 19, ptr %t2725
  %r2726 = load i64, ptr %t2725
  ret i64 %r2726
}
define i64 @rt_push_decimal(i64 %a128,i64 %a129,i64 %a130) {
entry:
  %t2727 = alloca i64
  %t2728 = alloca i64
  %t2729 = alloca i64
  %t2731 = alloca i64
  %t2732 = alloca i64
  %t2737 = alloca i64
  %t2739 = alloca i64
  %t2745 = alloca i64
  %t2748 = alloca i64
  %t2751 = alloca i64
  %t2753 = alloca i64
  %t2755 = alloca i64
  %t2756 = alloca i64
  %t2758 = alloca i64
  %t2760 = alloca i64
  %t2762 = alloca i64
  %t2768 = alloca i64
  %t2769 = alloca i64
  %t2774 = alloca i64
  %t2783 = alloca i64
  %t2787 = alloca i64
  %t2790 = alloca i64
  %t2794 = alloca i64
  %t2778 = alloca i64
  %t2797 = alloca i64
  %t2798 = alloca i64
  %t2803 = alloca i64
  %t2810 = alloca i64
  %t2812 = alloca i64
  %t2816 = alloca i64
  %t2806 = alloca i64
  %t2819 = alloca i64
  %t2822 = alloca i64
  %t2824 = alloca i64
  %t2826 = alloca i64
  %t2827 = alloca i64
  %t2832 = alloca i64
  %t2839 = alloca i64
  %t2843 = alloca i64
  %t2835 = alloca i64
  %t2846 = alloca i64
  %t2853 = alloca i64
  %t2857 = alloca i64
  %t2849 = alloca i64
  %t2860 = alloca i64
  %t2863 = alloca i64
  %t2865 = alloca i64
  %t2867 = alloca i64
  %t2870 = alloca i64
  %t2872 = alloca i64
  %t2874 = alloca i64
  %t2876 = alloca i64
  %t2880 = alloca i64
  %t2882 = alloca i64
  %t2884 = alloca i64
  %t2887 = alloca i64
  %t2890 = alloca i64
  %t2892 = alloca i64
  %t2894 = alloca i64
  %t2897 = alloca i64
  %t2900 = alloca i64
  %t2902 = alloca i64
  %t2904 = alloca i64
  %t2906 = alloca i64
  %t2908 = alloca i64
  %t2909 = alloca i64
  %t2914 = alloca i64
  %t2921 = alloca i64
  %t2925 = alloca i64
  %t2928 = alloca i64
  %t2930 = alloca i64
  %t2934 = alloca i64
  %t2936 = alloca i64
  %t2938 = alloca i64
  %t2942 = alloca i64
  %t2945 = alloca i64
  %t2917 = alloca i64
  %t2947 = alloca i64
  %t2950 = alloca i64
  %t2953 = alloca i64
  %t2959 = alloca i64
  %t2967 = alloca i64
  %t2969 = alloca i64
  %t2973 = alloca i64
  %t2975 = alloca i64
  %t2978 = alloca i64
  %t2962 = alloca i64
  %t2980 = alloca i64
  %t2983 = alloca i64
  %t2986 = alloca i64
  store i64 %a128, ptr %t2727
  store i64 %a129, ptr %t2728
  store i64 %a130, ptr %t2729
  %r2730 = load i64, ptr %t2728
  store i64 %r2730, ptr %t2731
  store i64 0, ptr %t2732
  %r2733 = load i64, ptr %t2731
  %r2734 = load i64, ptr %t2732
  %r2735 = icmp slt i64 %r2733, %r2734
  %r2736 = zext i1 %r2735 to i64
  store i64 %r2736, ptr %t2737
  %r2738 = load i64, ptr %t2737
  store i64 %r2738, ptr %t2739
  %r2740 = load i64, ptr %t2739
  %r2741 = icmp ne i64 %r2740, 0
  br i1 %r2741, label %L2742, label %L2743
L2742:
  %r2744 = load i64, ptr %t2729
  store i64 %r2744, ptr %t2745
  %r2746 = load i64, ptr %t2745
  %r2747 = xor i64 %r2746, 1
  store i64 %r2747, ptr %t2748
  %r2749 = load i64, ptr %t2748
  store i64 %r2749, ptr %t2739
  br label %L2743
L2743:
  %r2750 = load i64, ptr %t2739
  store i64 %r2750, ptr %t2751
  %r2752 = load i64, ptr %t2728
  store i64 %r2752, ptr %t2753
  %r2754 = load i64, ptr %t2753
  store i64 %r2754, ptr %t2755
  store i64 -1, ptr %t2756
  %r2757 = load i64, ptr %t2756
  store i64 %r2757, ptr %t2758
  %r2759 = load i64, ptr %t2729
  store i64 %r2759, ptr %t2760
  %r2761 = load i64, ptr %t2760
  store i64 %r2761, ptr %t2762
  %r2763 = load i64, ptr %t2762
  %r2764 = icmp ne i64 %r2763, 0
  br i1 %r2764, label %L2765, label %L2766
L2765:
  %r2767 = load i64, ptr %t2728
  store i64 %r2767, ptr %t2768
  store i64 0, ptr %t2769
  %r2770 = load i64, ptr %t2768
  %r2771 = load i64, ptr %t2769
  %r2772 = icmp slt i64 %r2770, %r2771
  %r2773 = zext i1 %r2772 to i64
  store i64 %r2773, ptr %t2774
  %r2775 = load i64, ptr %t2774
  store i64 %r2775, ptr %t2762
  br label %L2766
L2766:
  %r2776 = load i64, ptr %t2762
  %r2777 = icmp ne i64 %r2776, 0
  store i64 zeroinitializer, ptr %t2778
  br i1 %r2777, label %L2779, label %L2781
L2779:
  %r2782 = load i64, ptr %t2728
  store i64 %r2782, ptr %t2783
  %r2784 = load i64, ptr %t2783
  %r2785 = load i64, ptr %t2783
  %r2786 = call i64 @tr_udiv10(i64 %r2785)
  store i64 %r2786, ptr %t2787
  %r2788 = load i64, ptr %t2787
  store i64 %r2788, ptr %t2755
  %r2789 = load i64, ptr %t2728
  store i64 %r2789, ptr %t2790
  %r2791 = load i64, ptr %t2790
  %r2792 = load i64, ptr %t2790
  %r2793 = call i64 @tr_urem10(i64 %r2792)
  store i64 %r2793, ptr %t2794
  %r2795 = load i64, ptr %t2794
  store i64 %r2795, ptr %t2758
  store i64 0, ptr %t2778
  br label %L2781
L2781:
  %r2796 = load i64, ptr %t2755
  store i64 %r2796, ptr %t2797
  store i64 0, ptr %t2798
  %r2799 = load i64, ptr %t2797
  %r2800 = load i64, ptr %t2798
  %r2801 = icmp sgt i64 %r2799, %r2800
  %r2802 = zext i1 %r2801 to i64
  store i64 %r2802, ptr %t2803
  %r2804 = load i64, ptr %t2803
  %r2805 = icmp ne i64 %r2804, 0
  store i64 zeroinitializer, ptr %t2806
  br i1 %r2805, label %L2807, label %L2809
L2807:
  store i64 0, ptr %t2810
  %r2811 = load i64, ptr %t2755
  store i64 %r2811, ptr %t2812
  %r2813 = load i64, ptr %t2810
  %r2814 = load i64, ptr %t2812
  %r2815 = call i64 @rt_sub(i64 %r2813, i64 %r2814)
  store i64 %r2815, ptr %t2816
  %r2817 = load i64, ptr %t2816
  store i64 %r2817, ptr %t2755
  store i64 0, ptr %t2806
  br label %L2809
L2809:
  %r2818 = load i64, ptr %t2755
  store i64 %r2818, ptr %t2819
  %r2820 = load i64, ptr %t2819
  %r2821 = call i64 @rt_decimal_digits(i64 %r2820)
  store i64 %r2821, ptr %t2822
  %r2823 = load i64, ptr %t2822
  store i64 %r2823, ptr %t2824
  %r2825 = load i64, ptr %t2758
  store i64 %r2825, ptr %t2826
  store i64 0, ptr %t2827
  %r2828 = load i64, ptr %t2826
  %r2829 = load i64, ptr %t2827
  %r2830 = icmp sge i64 %r2828, %r2829
  %r2831 = zext i1 %r2830 to i64
  store i64 %r2831, ptr %t2832
  %r2833 = load i64, ptr %t2832
  %r2834 = icmp ne i64 %r2833, 0
  store i64 zeroinitializer, ptr %t2835
  br i1 %r2834, label %L2836, label %L2838
L2836:
  store i64 1, ptr %t2839
  %r2840 = load i64, ptr %t2824
  %r2841 = load i64, ptr %t2839
  %r2842 = call i64 @rt_add(i64 %r2840, i64 %r2841)
  store i64 %r2842, ptr %t2843
  %r2844 = load i64, ptr %t2843
  store i64 %r2844, ptr %t2824
  store i64 0, ptr %t2835
  br label %L2838
L2838:
  %r2845 = load i64, ptr %t2751
  store i64 %r2845, ptr %t2846
  %r2847 = load i64, ptr %t2846
  %r2848 = icmp ne i64 %r2847, 0
  store i64 zeroinitializer, ptr %t2849
  br i1 %r2848, label %L2850, label %L2852
L2850:
  store i64 1, ptr %t2853
  %r2854 = load i64, ptr %t2824
  %r2855 = load i64, ptr %t2853
  %r2856 = call i64 @rt_add(i64 %r2854, i64 %r2855)
  store i64 %r2856, ptr %t2857
  %r2858 = load i64, ptr %t2857
  store i64 %r2858, ptr %t2824
  store i64 0, ptr %t2849
  br label %L2852
L2852:
  %r2859 = load i64, ptr %t2727
  store i64 %r2859, ptr %t2860
  %r2861 = load i64, ptr %t2860
  %r2862 = call i64 @rt_sv_obj(i64 %r2861)
  store i64 %r2862, ptr %t2863
  %r2864 = load i64, ptr %t2863
  store i64 %r2864, ptr %t2865
  %r2866 = load i64, ptr %t2865
  store i64 %r2866, ptr %t2867
  %r2868 = load i64, ptr %t2867
  %r2869 = call i64 @rt_peek(i64 %r2868)
  store i64 %r2869, ptr %t2870
  %r2871 = load i64, ptr %t2870
  store i64 %r2871, ptr %t2872
  %r2873 = load i64, ptr %t2872
  store i64 %r2873, ptr %t2874
  %r2875 = load i64, ptr %t2824
  store i64 %r2875, ptr %t2876
  %r2877 = load i64, ptr %t2874
  %r2878 = load i64, ptr %t2876
  %r2879 = call i64 @rt_add(i64 %r2877, i64 %r2878)
  store i64 %r2879, ptr %t2880
  %r2881 = load i64, ptr %t2880
  store i64 %r2881, ptr %t2882
  %r2883 = load i64, ptr %t2865
  store i64 %r2883, ptr %t2884
  %r2885 = load i64, ptr %t2884
  %r2886 = load i64, ptr %t2882
  store i64 %r2886, ptr %t2887
  %r2888 = load i64, ptr %t2887
  %r2889 = call i64 @rt_s_reserve(i64 %r2885,i64 %r2888)
  store i64 %r2889, ptr %t2890
  %r2891 = load i64, ptr %t2865
  store i64 %r2891, ptr %t2892
  %r2893 = load i64, ptr %t2892
  store i64 2, ptr %t2894
  %r2895 = load i64, ptr %t2894
  %r2896 = call i64 @rt_at(i64 %r2893,i64 %r2895)
  store i64 %r2896, ptr %t2897
  %r2898 = load i64, ptr %t2897
  %r2899 = call i64 @rt_peek(i64 %r2898)
  store i64 %r2899, ptr %t2900
  %r2901 = load i64, ptr %t2900
  store i64 %r2901, ptr %t2902
  %r2903 = load i64, ptr %t2882
  store i64 %r2903, ptr %t2904
  %r2905 = load i64, ptr %t2904
  store i64 %r2905, ptr %t2906
  %r2907 = load i64, ptr %t2758
  store i64 %r2907, ptr %t2908
  store i64 0, ptr %t2909
  %r2910 = load i64, ptr %t2908
  %r2911 = load i64, ptr %t2909
  %r2912 = icmp sge i64 %r2910, %r2911
  %r2913 = zext i1 %r2912 to i64
  store i64 %r2913, ptr %t2914
  %r2915 = load i64, ptr %t2914
  %r2916 = icmp ne i64 %r2915, 0
  store i64 zeroinitializer, ptr %t2917
  br i1 %r2916, label %L2918, label %L2920
L2918:
  store i64 1, ptr %t2921
  %r2922 = load i64, ptr %t2906
  %r2923 = load i64, ptr %t2921
  %r2924 = call i64 @rt_sub(i64 %r2922, i64 %r2923)
  store i64 %r2924, ptr %t2925
  %r2926 = load i64, ptr %t2925
  store i64 %r2926, ptr %t2906
  %r2927 = load i64, ptr %t2902
  store i64 %r2927, ptr %t2928
  %r2929 = load i64, ptr %t2906
  store i64 %r2929, ptr %t2930
  %r2931 = load i64, ptr %t2928
  %r2932 = load i64, ptr %t2930
  %r2933 = call i64 @rt_add(i64 %r2931, i64 %r2932)
  store i64 %r2933, ptr %t2934
  %r2935 = load i64, ptr %t2934
  store i64 48, ptr %t2936
  %r2937 = load i64, ptr %t2758
  store i64 %r2937, ptr %t2938
  %r2939 = load i64, ptr %t2936
  %r2940 = load i64, ptr %t2938
  %r2941 = call i64 @rt_add(i64 %r2939, i64 %r2940)
  store i64 %r2941, ptr %t2942
  %r2943 = load i64, ptr %t2942
  %r2944 = call i64 @rt_poke8(i64 %r2935,i64 %r2943)
  store i64 %r2944, ptr %t2945
  store i64 0, ptr %t2917
  br label %L2920
L2920:
  %r2946 = load i64, ptr %t2902
  store i64 %r2946, ptr %t2947
  %r2948 = load i64, ptr %t2947
  %r2949 = load i64, ptr %t2906
  store i64 %r2949, ptr %t2950
  %r2951 = load i64, ptr %t2950
  %r2952 = load i64, ptr %t2755
  store i64 %r2952, ptr %t2953
  %r2954 = load i64, ptr %t2953
  %r2955 = load i64, ptr %t2947
  %r2956 = load i64, ptr %t2950
  %r2957 = load i64, ptr %t2953
  call void @tr_decimal_write(i64 %r2955, i64 %r2956, i64 %r2957)
  %r2958 = load i64, ptr %t2751
  store i64 %r2958, ptr %t2959
  %r2960 = load i64, ptr %t2959
  %r2961 = icmp ne i64 %r2960, 0
  store i64 zeroinitializer, ptr %t2962
  br i1 %r2961, label %L2963, label %L2965
L2963:
  %r2966 = load i64, ptr %t2902
  store i64 %r2966, ptr %t2967
  %r2968 = load i64, ptr %t2872
  store i64 %r2968, ptr %t2969
  %r2970 = load i64, ptr %t2967
  %r2971 = load i64, ptr %t2969
  %r2972 = call i64 @rt_add(i64 %r2970, i64 %r2971)
  store i64 %r2972, ptr %t2973
  %r2974 = load i64, ptr %t2973
  store i64 45, ptr %t2975
  %r2976 = load i64, ptr %t2975
  %r2977 = call i64 @rt_poke8(i64 %r2974,i64 %r2976)
  store i64 %r2977, ptr %t2978
  store i64 0, ptr %t2962
  br label %L2965
L2965:
  %r2979 = load i64, ptr %t2865
  store i64 %r2979, ptr %t2980
  %r2981 = load i64, ptr %t2980
  %r2982 = load i64, ptr %t2882
  store i64 %r2982, ptr %t2983
  %r2984 = load i64, ptr %t2983
  %r2985 = call i64 @rt_poke(i64 %r2981,i64 %r2984)
  store i64 %r2985, ptr %t2986
  ret i64 0
}
define i64 @rt_push_float(i64 %a131,i64 %a132,i64 %a133) {
entry:
  %t2987 = alloca i64
  %t2988 = alloca i64
  %t2989 = alloca i64
  %t2991 = alloca i64
  %t2993 = alloca i64
  %t2995 = alloca i64
  %t2996 = alloca i64
  %t3001 = alloca i64
  %t3009 = alloca i64
  %t3013 = alloca i64
  %t3004 = alloca i64
  %t3016 = alloca i64
  %t3020 = alloca i64
  %t3022 = alloca i64
  %t3024 = alloca i64
  %t3025 = alloca i64
  %t3030 = alloca i64
  %t3038 = alloca i64
  %t3040 = alloca i64
  %t3043 = alloca i64
  %t3045 = alloca i64
  %t3047 = alloca i64
  %t3050 = alloca i64
  %t3052 = alloca i64
  %t3054 = alloca i64
  %t3057 = alloca i64
  %t3033 = alloca i64
  %t3060 = alloca i64
  %t3061 = alloca i64
  %t3066 = alloca i64
  %t3074 = alloca i64
  %t3076 = alloca i64
  %t3079 = alloca i64
  %t3069 = alloca i64
  %t3081 = alloca i64
  %t3082 = alloca i64
  %t3087 = alloca i64
  %t3095 = alloca i64
  %t3097 = alloca i64
  %t3100 = alloca i64
  %t3102 = alloca i64
  %t3104 = alloca i64
  %t3107 = alloca i64
  %t3109 = alloca i64
  %t3111 = alloca i64
  %t3114 = alloca i64
  %t3090 = alloca i64
  %t3116 = alloca i64
  %t3118 = alloca i64
  %t3121 = alloca i64
  %t3123 = alloca i64
  %t3124 = alloca i64
  %t3126 = alloca i64
  %t3127 = alloca i64
  %t3129 = alloca i64
  %t3134 = alloca i64
  %t3138 = alloca i64
  %t3140 = alloca i64
  %t3143 = alloca i64
  %t3146 = alloca i64
  %t3153 = alloca i64
  %t3155 = alloca i64
  %t3159 = alloca i64
  %t3161 = alloca i64
  %t3163 = alloca i64
  %t3166 = alloca i64
  %t3169 = alloca i64
  %t3175 = alloca i64
  %t3177 = alloca i64
  %t3179 = alloca i64
  %t3180 = alloca i64
  %t3185 = alloca i64
  %t3187 = alloca i64
  %t3193 = alloca i64
  %t3194 = alloca i64
  %t3199 = alloca i64
  %t3207 = alloca i64
  %t3209 = alloca i64
  %t3213 = alloca i64
  %t3203 = alloca i64
  %t3216 = alloca i64
  %t3219 = alloca i64
  %t3222 = alloca i64
  %t3224 = alloca i64
  store i64 %a131, ptr %t2987
  store i64 %a132, ptr %t2988
  store i64 %a133, ptr %t2989
  %r2990 = load i64, ptr %t2988
  store i64 %r2990, ptr %t2991
  %r2992 = load i64, ptr %t2991
  store i64 %r2992, ptr %t2993
  %r2994 = load i64, ptr %t2989
  store i64 %r2994, ptr %t2995
  store i64 0, ptr %t2996
  %r2997 = load i64, ptr %t2995
  %r2998 = load i64, ptr %t2996
  %r2999 = icmp ne i64 %r2997, %r2998
  %r3000 = zext i1 %r2999 to i64
  store i64 %r3000, ptr %t3001
  %r3002 = load i64, ptr %t3001
  %r3003 = icmp ne i64 %r3002, 0
  store i64 zeroinitializer, ptr %t3004
  br i1 %r3003, label %L3005, label %L3007
L3005:
  %r3008 = load i64, ptr %t2988
  store i64 %r3008, ptr %t3009
  %r3010 = load i64, ptr %t3009
  %r3011 = load i64, ptr %t3009
  %r3012 = call i64 @tr_fwiden(i64 %r3011)
  store i64 %r3012, ptr %t3013
  %r3014 = load i64, ptr %t3013
  store i64 %r3014, ptr %t2993
  store i64 0, ptr %t3004
  br label %L3007
L3007:
  %r3015 = load i64, ptr %t2993
  store i64 %r3015, ptr %t3016
  %r3017 = load i64, ptr %t3016
  %r3018 = load i64, ptr %t3016
  %r3019 = call i64 @tr_fclass(i64 %r3018)
  store i64 %r3019, ptr %t3020
  %r3021 = load i64, ptr %t3020
  store i64 %r3021, ptr %t3022
  %r3023 = load i64, ptr %t3022
  store i64 %r3023, ptr %t3024
  store i64 1, ptr %t3025
  %r3026 = load i64, ptr %t3024
  %r3027 = load i64, ptr %t3025
  %r3028 = icmp eq i64 %r3026, %r3027
  %r3029 = zext i1 %r3028 to i64
  store i64 %r3029, ptr %t3030
  %r3031 = load i64, ptr %t3030
  %r3032 = icmp ne i64 %r3031, 0
  store i64 zeroinitializer, ptr %t3033
  br i1 %r3032, label %L3034, label %L3036
L3034:
  %r3037 = load i64, ptr %t2987
  store i64 %r3037, ptr %t3038
  %r3039 = load i64, ptr %t3038
  store i64 78, ptr %t3040
  %r3041 = load i64, ptr %t3040
  %r3042 = call i64 @rt_str_push_byte(i64 %r3039,i64 %r3041)
  store i64 %r3042, ptr %t3043
  %r3044 = load i64, ptr %t2987
  store i64 %r3044, ptr %t3045
  %r3046 = load i64, ptr %t3045
  store i64 97, ptr %t3047
  %r3048 = load i64, ptr %t3047
  %r3049 = call i64 @rt_str_push_byte(i64 %r3046,i64 %r3048)
  store i64 %r3049, ptr %t3050
  %r3051 = load i64, ptr %t2987
  store i64 %r3051, ptr %t3052
  %r3053 = load i64, ptr %t3052
  store i64 78, ptr %t3054
  %r3055 = load i64, ptr %t3054
  %r3056 = call i64 @rt_str_push_byte(i64 %r3053,i64 %r3055)
  store i64 %r3056, ptr %t3057
  ret i64 0
L3058:
  store i64 0, ptr %t3033
  br label %L3036
L3036:
  %r3059 = load i64, ptr %t3022
  store i64 %r3059, ptr %t3060
  store i64 3, ptr %t3061
  %r3062 = load i64, ptr %t3060
  %r3063 = load i64, ptr %t3061
  %r3064 = icmp eq i64 %r3062, %r3063
  %r3065 = zext i1 %r3064 to i64
  store i64 %r3065, ptr %t3066
  %r3067 = load i64, ptr %t3066
  %r3068 = icmp ne i64 %r3067, 0
  store i64 zeroinitializer, ptr %t3069
  br i1 %r3068, label %L3070, label %L3072
L3070:
  %r3073 = load i64, ptr %t2987
  store i64 %r3073, ptr %t3074
  %r3075 = load i64, ptr %t3074
  store i64 45, ptr %t3076
  %r3077 = load i64, ptr %t3076
  %r3078 = call i64 @rt_str_push_byte(i64 %r3075,i64 %r3077)
  store i64 %r3078, ptr %t3079
  store i64 0, ptr %t3069
  br label %L3072
L3072:
  %r3080 = load i64, ptr %t3022
  store i64 %r3080, ptr %t3081
  store i64 2, ptr %t3082
  %r3083 = load i64, ptr %t3081
  %r3084 = load i64, ptr %t3082
  %r3085 = icmp sge i64 %r3083, %r3084
  %r3086 = zext i1 %r3085 to i64
  store i64 %r3086, ptr %t3087
  %r3088 = load i64, ptr %t3087
  %r3089 = icmp ne i64 %r3088, 0
  store i64 zeroinitializer, ptr %t3090
  br i1 %r3089, label %L3091, label %L3093
L3091:
  %r3094 = load i64, ptr %t2987
  store i64 %r3094, ptr %t3095
  %r3096 = load i64, ptr %t3095
  store i64 105, ptr %t3097
  %r3098 = load i64, ptr %t3097
  %r3099 = call i64 @rt_str_push_byte(i64 %r3096,i64 %r3098)
  store i64 %r3099, ptr %t3100
  %r3101 = load i64, ptr %t2987
  store i64 %r3101, ptr %t3102
  %r3103 = load i64, ptr %t3102
  store i64 110, ptr %t3104
  %r3105 = load i64, ptr %t3104
  %r3106 = call i64 @rt_str_push_byte(i64 %r3103,i64 %r3105)
  store i64 %r3106, ptr %t3107
  %r3108 = load i64, ptr %t2987
  store i64 %r3108, ptr %t3109
  %r3110 = load i64, ptr %t3109
  store i64 102, ptr %t3111
  %r3112 = load i64, ptr %t3111
  %r3113 = call i64 @rt_str_push_byte(i64 %r3110,i64 %r3112)
  store i64 %r3113, ptr %t3114
  ret i64 0
L3115:
  store i64 0, ptr %t3090
  br label %L3093
L3093:
  store i64 0, ptr %t3116
  %r3117 = load i64, ptr %t3116
  store i64 48, ptr %t3118
  %r3119 = load i64, ptr %t3118
  %r3120 = call i64 @rt_resize(i64 %r3117,i64 %r3119)
  store i64 %r3120, ptr %t3121
  %r3122 = load i64, ptr %t3121
  store i64 %r3122, ptr %t3123
  store i64 1, ptr %t3124
  %r3125 = load i64, ptr %t3124
  store i64 %r3125, ptr %t3126
  store i64 1, ptr %t3127
  %r3128 = load i64, ptr %t3127
  store i64 %r3128, ptr %t3129
  br label %L3130
L3130:
  %r3133 = load i64, ptr %t3129
  store i64 %r3133, ptr %t3134
  %r3135 = load i64, ptr %t3134
  %r3136 = icmp ne i64 %r3135, 0
  br i1 %r3136, label %L3131, label %L3132
L3131:
  %r3137 = load i64, ptr %t3123
  store i64 %r3137, ptr %t3138
  %r3139 = load i64, ptr %t3138
  store i64 48, ptr %t3140
  %r3141 = load i64, ptr %t3140
  %r3142 = load i64, ptr %t3126
  store i64 %r3142, ptr %t3143
  %r3144 = load i64, ptr %t3143
  %r3145 = load i64, ptr %t2993
  store i64 %r3145, ptr %t3146
  %r3147 = load i64, ptr %t3146
  %r3148 = load i64, ptr %t3138
  %r3149 = load i64, ptr %t3140
  %r3150 = load i64, ptr %t3143
  %r3151 = load i64, ptr %t3146
  %r3152 = call i64 @tr_fmt_g(i64 %r3148, i64 %r3149, i64 %r3150, i64 %r3151)
  store i64 %r3152, ptr %t3153
  %r3154 = load i64, ptr %t3123
  store i64 %r3154, ptr %t3155
  %r3156 = load i64, ptr %t3155
  %r3157 = load i64, ptr %t3155
  %r3158 = call i64 @tr_strtod(i64 %r3157)
  store i64 %r3158, ptr %t3159
  %r3160 = load i64, ptr %t3159
  store i64 %r3160, ptr %t3161
  %r3162 = load i64, ptr %t3161
  store i64 %r3162, ptr %t3163
  %r3164 = load i64, ptr %t3163
  %r3165 = load i64, ptr %t2993
  store i64 %r3165, ptr %t3166
  %r3167 = load i64, ptr %t3166
  %r3168 = load i64, ptr %t2989
  store i64 %r3168, ptr %t3169
  %r3170 = load i64, ptr %t3169
  %r3171 = load i64, ptr %t3163
  %r3172 = load i64, ptr %t3166
  %r3173 = load i64, ptr %t3169
  %r3174 = call i64 @tr_fsame(i64 %r3171, i64 %r3172, i64 %r3173)
  store i64 %r3174, ptr %t3175
  %r3176 = load i64, ptr %t3175
  store i64 %r3176, ptr %t3177
  %r3178 = load i64, ptr %t3177
  store i64 %r3178, ptr %t3179
  store i64 0, ptr %t3180
  %r3181 = load i64, ptr %t3179
  %r3182 = load i64, ptr %t3180
  %r3183 = icmp ne i64 %r3181, %r3182
  %r3184 = zext i1 %r3183 to i64
  store i64 %r3184, ptr %t3185
  %r3186 = load i64, ptr %t3185
  store i64 %r3186, ptr %t3187
  %r3188 = load i64, ptr %t3187
  %r3189 = icmp ne i64 %r3188, 0
  br i1 %r3189, label %L3191, label %L3190
L3190:
  %r3192 = load i64, ptr %t3126
  store i64 %r3192, ptr %t3193
  store i64 17, ptr %t3194
  %r3195 = load i64, ptr %t3193
  %r3196 = load i64, ptr %t3194
  %r3197 = icmp sge i64 %r3195, %r3196
  %r3198 = zext i1 %r3197 to i64
  store i64 %r3198, ptr %t3199
  %r3200 = load i64, ptr %t3199
  store i64 %r3200, ptr %t3187
  br label %L3191
L3191:
  %r3201 = load i64, ptr %t3187
  %r3202 = icmp ne i64 %r3201, 0
  store i64 zeroinitializer, ptr %t3203
  br i1 %r3202, label %L3204, label %L3205
L3204:
  store i64 0, ptr %t3207
  %r3208 = load i64, ptr %t3207
  store i64 %r3208, ptr %t3129
  store i64 0, ptr %t3203
  br label %L3206
L3205:
  store i64 1, ptr %t3209
  %r3210 = load i64, ptr %t3126
  %r3211 = load i64, ptr %t3209
  %r3212 = call i64 @rt_add(i64 %r3210, i64 %r3211)
  store i64 %r3212, ptr %t3213
  %r3214 = load i64, ptr %t3213
  store i64 %r3214, ptr %t3126
  store i64 0, ptr %t3203
  br label %L3206
L3206:
  br label %L3130
L3132:
  %r3215 = load i64, ptr %t2987
  store i64 %r3215, ptr %t3216
  %r3217 = load i64, ptr %t3216
  %r3218 = load i64, ptr %t3123
  store i64 %r3218, ptr %t3219
  %r3220 = load i64, ptr %t3219
  %r3221 = call i64 @rt_str_push_cstr(i64 %r3217,i64 %r3220)
  store i64 %r3221, ptr %t3222
  %r3223 = load i64, ptr %t3123
  store i64 %r3223, ptr %t3224
  %r3225 = load i64, ptr %t3224
  %r3226 = load i64, ptr %t3224
  call void @free(i64 %r3226)
  ret i64 0
}
define i64 @rt_str_push_value(i64 %a134,i64 %a135,i64 %a136) {
entry:
  %t3227 = alloca i64
  %t3228 = alloca i64
  %t3229 = alloca i64
  %t3231 = alloca i64
  %t3232 = alloca i64
  %t3237 = alloca i64
  %t3245 = alloca i64
  %t3248 = alloca i64
  %t3251 = alloca i64
  %t3240 = alloca i64
  %t3255 = alloca i64
  %t3256 = alloca i64
  %t3261 = alloca i64
  %t3269 = alloca i64
  %t3272 = alloca i64
  %t3275 = alloca i64
  %t3264 = alloca i64
  %t3279 = alloca i64
  %t3280 = alloca i64
  %t3285 = alloca i64
  %t3293 = alloca i64
  %t3294 = alloca i64
  %t3299 = alloca i64
  %t3307 = alloca i64
  %t3309 = alloca i64
  %t3312 = alloca i64
  %t3314 = alloca i64
  %t3316 = alloca i64
  %t3319 = alloca i64
  %t3321 = alloca i64
  %t3323 = alloca i64
  %t3326 = alloca i64
  %t3328 = alloca i64
  %t3330 = alloca i64
  %t3333 = alloca i64
  %t3335 = alloca i64
  %t3337 = alloca i64
  %t3340 = alloca i64
  %t3342 = alloca i64
  %t3344 = alloca i64
  %t3347 = alloca i64
  %t3349 = alloca i64
  %t3351 = alloca i64
  %t3354 = alloca i64
  %t3356 = alloca i64
  %t3358 = alloca i64
  %t3361 = alloca i64
  %t3363 = alloca i64
  %t3365 = alloca i64
  %t3368 = alloca i64
  %t3302 = alloca i64
  %t3369 = alloca i64
  %t3288 = alloca i64
  %t3373 = alloca i64
  %t3374 = alloca i64
  %t3379 = alloca i64
  %t3387 = alloca i64
  %t3390 = alloca i64
  %t3392 = alloca i64
  %t3395 = alloca i64
  %t3396 = alloca i64
  %t3382 = alloca i64
  %t3400 = alloca i64
  %t3401 = alloca i64
  %t3406 = alloca i64
  %t3414 = alloca i64
  %t3417 = alloca i64
  %t3419 = alloca i64
  %t3422 = alloca i64
  %t3423 = alloca i64
  %t3409 = alloca i64
  %t3427 = alloca i64
  %t3428 = alloca i64
  %t3433 = alloca i64
  %t3441 = alloca i64
  %t3444 = alloca i64
  %t3446 = alloca i64
  %t3449 = alloca i64
  %t3450 = alloca i64
  %t3436 = alloca i64
  %t3454 = alloca i64
  %t3457 = alloca i64
  %t3459 = alloca i64
  %t3462 = alloca i64
  %t3463 = alloca i64
  store i64 %a134, ptr %t3227
  store i64 %a135, ptr %t3228
  store i64 %a136, ptr %t3229
  %r3230 = load i64, ptr %t3228
  store i64 %r3230, ptr %t3231
  store i64 3, ptr %t3232
  %r3233 = load i64, ptr %t3231
  %r3234 = load i64, ptr %t3232
  %r3235 = icmp eq i64 %r3233, %r3234
  %r3236 = zext i1 %r3235 to i64
  store i64 %r3236, ptr %t3237
  %r3238 = load i64, ptr %t3237
  %r3239 = icmp ne i64 %r3238, 0
  store i64 zeroinitializer, ptr %t3240
  br i1 %r3239, label %L3241, label %L3243
L3241:
  %r3244 = load i64, ptr %t3227
  store i64 %r3244, ptr %t3245
  %r3246 = load i64, ptr %t3245
  %r3247 = load i64, ptr %t3229
  store i64 %r3247, ptr %t3248
  %r3249 = load i64, ptr %t3248
  %r3250 = call i64 @rt_str_push_handle(i64 %r3246,i64 %r3249)
  store i64 %r3250, ptr %t3251
  %r3252 = load i64, ptr %t3251
  ret i64 %r3252
L3253:
  store i64 0, ptr %t3240
  br label %L3243
L3243:
  %r3254 = load i64, ptr %t3228
  store i64 %r3254, ptr %t3255
  store i64 2, ptr %t3256
  %r3257 = load i64, ptr %t3255
  %r3258 = load i64, ptr %t3256
  %r3259 = icmp eq i64 %r3257, %r3258
  %r3260 = zext i1 %r3259 to i64
  store i64 %r3260, ptr %t3261
  %r3262 = load i64, ptr %t3261
  %r3263 = icmp ne i64 %r3262, 0
  store i64 zeroinitializer, ptr %t3264
  br i1 %r3263, label %L3265, label %L3267
L3265:
  %r3268 = load i64, ptr %t3227
  store i64 %r3268, ptr %t3269
  %r3270 = load i64, ptr %t3269
  %r3271 = load i64, ptr %t3229
  store i64 %r3271, ptr %t3272
  %r3273 = load i64, ptr %t3272
  %r3274 = call i64 @rt_str_push_char(i64 %r3270,i64 %r3273)
  store i64 %r3274, ptr %t3275
  %r3276 = load i64, ptr %t3275
  ret i64 %r3276
L3277:
  store i64 0, ptr %t3264
  br label %L3267
L3267:
  %r3278 = load i64, ptr %t3228
  store i64 %r3278, ptr %t3279
  store i64 1, ptr %t3280
  %r3281 = load i64, ptr %t3279
  %r3282 = load i64, ptr %t3280
  %r3283 = icmp eq i64 %r3281, %r3282
  %r3284 = zext i1 %r3283 to i64
  store i64 %r3284, ptr %t3285
  %r3286 = load i64, ptr %t3285
  %r3287 = icmp ne i64 %r3286, 0
  store i64 zeroinitializer, ptr %t3288
  br i1 %r3287, label %L3289, label %L3291
L3289:
  %r3292 = load i64, ptr %t3229
  store i64 %r3292, ptr %t3293
  store i64 0, ptr %t3294
  %r3295 = load i64, ptr %t3293
  %r3296 = load i64, ptr %t3294
  %r3297 = icmp ne i64 %r3295, %r3296
  %r3298 = zext i1 %r3297 to i64
  store i64 %r3298, ptr %t3299
  %r3300 = load i64, ptr %t3299
  %r3301 = icmp ne i64 %r3300, 0
  store i64 zeroinitializer, ptr %t3302
  br i1 %r3301, label %L3303, label %L3304
L3303:
  %r3306 = load i64, ptr %t3227
  store i64 %r3306, ptr %t3307
  %r3308 = load i64, ptr %t3307
  store i64 116, ptr %t3309
  %r3310 = load i64, ptr %t3309
  %r3311 = call i64 @rt_str_push_byte(i64 %r3308,i64 %r3310)
  store i64 %r3311, ptr %t3312
  %r3313 = load i64, ptr %t3227
  store i64 %r3313, ptr %t3314
  %r3315 = load i64, ptr %t3314
  store i64 114, ptr %t3316
  %r3317 = load i64, ptr %t3316
  %r3318 = call i64 @rt_str_push_byte(i64 %r3315,i64 %r3317)
  store i64 %r3318, ptr %t3319
  %r3320 = load i64, ptr %t3227
  store i64 %r3320, ptr %t3321
  %r3322 = load i64, ptr %t3321
  store i64 117, ptr %t3323
  %r3324 = load i64, ptr %t3323
  %r3325 = call i64 @rt_str_push_byte(i64 %r3322,i64 %r3324)
  store i64 %r3325, ptr %t3326
  %r3327 = load i64, ptr %t3227
  store i64 %r3327, ptr %t3328
  %r3329 = load i64, ptr %t3328
  store i64 101, ptr %t3330
  %r3331 = load i64, ptr %t3330
  %r3332 = call i64 @rt_str_push_byte(i64 %r3329,i64 %r3331)
  store i64 %r3332, ptr %t3333
  store i64 0, ptr %t3302
  br label %L3305
L3304:
  %r3334 = load i64, ptr %t3227
  store i64 %r3334, ptr %t3335
  %r3336 = load i64, ptr %t3335
  store i64 102, ptr %t3337
  %r3338 = load i64, ptr %t3337
  %r3339 = call i64 @rt_str_push_byte(i64 %r3336,i64 %r3338)
  store i64 %r3339, ptr %t3340
  %r3341 = load i64, ptr %t3227
  store i64 %r3341, ptr %t3342
  %r3343 = load i64, ptr %t3342
  store i64 97, ptr %t3344
  %r3345 = load i64, ptr %t3344
  %r3346 = call i64 @rt_str_push_byte(i64 %r3343,i64 %r3345)
  store i64 %r3346, ptr %t3347
  %r3348 = load i64, ptr %t3227
  store i64 %r3348, ptr %t3349
  %r3350 = load i64, ptr %t3349
  store i64 108, ptr %t3351
  %r3352 = load i64, ptr %t3351
  %r3353 = call i64 @rt_str_push_byte(i64 %r3350,i64 %r3352)
  store i64 %r3353, ptr %t3354
  %r3355 = load i64, ptr %t3227
  store i64 %r3355, ptr %t3356
  %r3357 = load i64, ptr %t3356
  store i64 115, ptr %t3358
  %r3359 = load i64, ptr %t3358
  %r3360 = call i64 @rt_str_push_byte(i64 %r3357,i64 %r3359)
  store i64 %r3360, ptr %t3361
  %r3362 = load i64, ptr %t3227
  store i64 %r3362, ptr %t3363
  %r3364 = load i64, ptr %t3363
  store i64 101, ptr %t3365
  %r3366 = load i64, ptr %t3365
  %r3367 = call i64 @rt_str_push_byte(i64 %r3364,i64 %r3366)
  store i64 %r3367, ptr %t3368
  store i64 0, ptr %t3302
  br label %L3305
L3305:
  store i64 0, ptr %t3369
  %r3370 = load i64, ptr %t3369
  ret i64 %r3370
L3371:
  store i64 0, ptr %t3288
  br label %L3291
L3291:
  %r3372 = load i64, ptr %t3228
  store i64 %r3372, ptr %t3373
  store i64 111, ptr %t3374
  %r3375 = load i64, ptr %t3373
  %r3376 = load i64, ptr %t3374
  %r3377 = icmp eq i64 %r3375, %r3376
  %r3378 = zext i1 %r3377 to i64
  store i64 %r3378, ptr %t3379
  %r3380 = load i64, ptr %t3379
  %r3381 = icmp ne i64 %r3380, 0
  store i64 zeroinitializer, ptr %t3382
  br i1 %r3381, label %L3383, label %L3385
L3383:
  %r3386 = load i64, ptr %t3227
  store i64 %r3386, ptr %t3387
  %r3388 = load i64, ptr %t3387
  %r3389 = load i64, ptr %t3229
  store i64 %r3389, ptr %t3390
  %r3391 = load i64, ptr %t3390
  store i64 1, ptr %t3392
  %r3393 = load i64, ptr %t3392
  %r3394 = call i64 @rt_push_decimal(i64 %r3388,i64 %r3391,i64 %r3393)
  store i64 %r3394, ptr %t3395
  store i64 0, ptr %t3396
  %r3397 = load i64, ptr %t3396
  ret i64 %r3397
L3398:
  store i64 0, ptr %t3382
  br label %L3385
L3385:
  %r3399 = load i64, ptr %t3228
  store i64 %r3399, ptr %t3400
  store i64 112, ptr %t3401
  %r3402 = load i64, ptr %t3400
  %r3403 = load i64, ptr %t3401
  %r3404 = icmp eq i64 %r3402, %r3403
  %r3405 = zext i1 %r3404 to i64
  store i64 %r3405, ptr %t3406
  %r3407 = load i64, ptr %t3406
  %r3408 = icmp ne i64 %r3407, 0
  store i64 zeroinitializer, ptr %t3409
  br i1 %r3408, label %L3410, label %L3412
L3410:
  %r3413 = load i64, ptr %t3227
  store i64 %r3413, ptr %t3414
  %r3415 = load i64, ptr %t3414
  %r3416 = load i64, ptr %t3229
  store i64 %r3416, ptr %t3417
  %r3418 = load i64, ptr %t3417
  store i64 1, ptr %t3419
  %r3420 = load i64, ptr %t3419
  %r3421 = call i64 @rt_push_float(i64 %r3415,i64 %r3418,i64 %r3420)
  store i64 %r3421, ptr %t3422
  store i64 0, ptr %t3423
  %r3424 = load i64, ptr %t3423
  ret i64 %r3424
L3425:
  store i64 0, ptr %t3409
  br label %L3412
L3412:
  %r3426 = load i64, ptr %t3228
  store i64 %r3426, ptr %t3427
  store i64 113, ptr %t3428
  %r3429 = load i64, ptr %t3427
  %r3430 = load i64, ptr %t3428
  %r3431 = icmp eq i64 %r3429, %r3430
  %r3432 = zext i1 %r3431 to i64
  store i64 %r3432, ptr %t3433
  %r3434 = load i64, ptr %t3433
  %r3435 = icmp ne i64 %r3434, 0
  store i64 zeroinitializer, ptr %t3436
  br i1 %r3435, label %L3437, label %L3439
L3437:
  %r3440 = load i64, ptr %t3227
  store i64 %r3440, ptr %t3441
  %r3442 = load i64, ptr %t3441
  %r3443 = load i64, ptr %t3229
  store i64 %r3443, ptr %t3444
  %r3445 = load i64, ptr %t3444
  store i64 0, ptr %t3446
  %r3447 = load i64, ptr %t3446
  %r3448 = call i64 @rt_push_float(i64 %r3442,i64 %r3445,i64 %r3447)
  store i64 %r3448, ptr %t3449
  store i64 0, ptr %t3450
  %r3451 = load i64, ptr %t3450
  ret i64 %r3451
L3452:
  store i64 0, ptr %t3436
  br label %L3439
L3439:
  %r3453 = load i64, ptr %t3227
  store i64 %r3453, ptr %t3454
  %r3455 = load i64, ptr %t3454
  %r3456 = load i64, ptr %t3229
  store i64 %r3456, ptr %t3457
  %r3458 = load i64, ptr %t3457
  store i64 0, ptr %t3459
  %r3460 = load i64, ptr %t3459
  %r3461 = call i64 @rt_push_decimal(i64 %r3455,i64 %r3458,i64 %r3460)
  store i64 %r3461, ptr %t3462
  store i64 0, ptr %t3463
  %r3464 = load i64, ptr %t3463
  ret i64 %r3464
}
define i64 @rt_str_equal(i64 %a137,i64 %a138) {
entry:
  %t3465 = alloca i64
  %t3466 = alloca i64
  %t3468 = alloca i64
  %t3471 = alloca i64
  %t3473 = alloca i64
  %t3475 = alloca i64
  %t3478 = alloca i64
  %t3480 = alloca i64
  %t3482 = alloca i64
  %t3485 = alloca i64
  %t3487 = alloca i64
  %t3489 = alloca i64
  %t3491 = alloca i64
  %t3494 = alloca i64
  %t3499 = alloca i64
  %t3506 = alloca i64
  %t3502 = alloca i64
  %t3510 = alloca i64
  %t3511 = alloca i64
  %t3516 = alloca i64
  %t3523 = alloca i64
  %t3519 = alloca i64
  %t3527 = alloca i64
  %t3528 = alloca i64
  %t3532 = alloca i64
  %t3535 = alloca i64
  %t3538 = alloca i64
  %t3539 = alloca i64
  %t3543 = alloca i64
  %t3546 = alloca i64
  %t3549 = alloca i64
  %t3556 = alloca i64
  %t3558 = alloca i64
  %t3560 = alloca i64
  %t3561 = alloca i64
  %t3566 = alloca i64
  %t3573 = alloca i64
  %t3569 = alloca i64
  %t3576 = alloca i64
  store i64 %a137, ptr %t3465
  store i64 %a138, ptr %t3466
  %r3467 = load i64, ptr %t3465
  store i64 %r3467, ptr %t3468
  %r3469 = load i64, ptr %t3468
  %r3470 = call i64 @rt_sv_obj(i64 %r3469)
  store i64 %r3470, ptr %t3471
  %r3472 = load i64, ptr %t3471
  store i64 %r3472, ptr %t3473
  %r3474 = load i64, ptr %t3466
  store i64 %r3474, ptr %t3475
  %r3476 = load i64, ptr %t3475
  %r3477 = call i64 @rt_sv_obj(i64 %r3476)
  store i64 %r3477, ptr %t3478
  %r3479 = load i64, ptr %t3478
  store i64 %r3479, ptr %t3480
  %r3481 = load i64, ptr %t3473
  store i64 %r3481, ptr %t3482
  %r3483 = load i64, ptr %t3482
  %r3484 = call i64 @rt_peek(i64 %r3483)
  store i64 %r3484, ptr %t3485
  %r3486 = load i64, ptr %t3485
  store i64 %r3486, ptr %t3487
  %r3488 = load i64, ptr %t3487
  store i64 %r3488, ptr %t3489
  %r3490 = load i64, ptr %t3480
  store i64 %r3490, ptr %t3491
  %r3492 = load i64, ptr %t3491
  %r3493 = call i64 @rt_peek(i64 %r3492)
  store i64 %r3493, ptr %t3494
  %r3495 = load i64, ptr %t3489
  %r3496 = load i64, ptr %t3494
  %r3497 = icmp ne i64 %r3495, %r3496
  %r3498 = zext i1 %r3497 to i64
  store i64 %r3498, ptr %t3499
  %r3500 = load i64, ptr %t3499
  %r3501 = icmp ne i64 %r3500, 0
  store i64 zeroinitializer, ptr %t3502
  br i1 %r3501, label %L3503, label %L3505
L3503:
  store i64 0, ptr %t3506
  %r3507 = load i64, ptr %t3506
  ret i64 %r3507
L3508:
  store i64 0, ptr %t3502
  br label %L3505
L3505:
  %r3509 = load i64, ptr %t3487
  store i64 %r3509, ptr %t3510
  store i64 0, ptr %t3511
  %r3512 = load i64, ptr %t3510
  %r3513 = load i64, ptr %t3511
  %r3514 = icmp eq i64 %r3512, %r3513
  %r3515 = zext i1 %r3514 to i64
  store i64 %r3515, ptr %t3516
  %r3517 = load i64, ptr %t3516
  %r3518 = icmp ne i64 %r3517, 0
  store i64 zeroinitializer, ptr %t3519
  br i1 %r3518, label %L3520, label %L3522
L3520:
  store i64 1, ptr %t3523
  %r3524 = load i64, ptr %t3523
  ret i64 %r3524
L3525:
  store i64 0, ptr %t3519
  br label %L3522
L3522:
  %r3526 = load i64, ptr %t3473
  store i64 %r3526, ptr %t3527
  store i64 16, ptr %t3528
  %r3529 = load i64, ptr %t3527
  %r3530 = load i64, ptr %t3528
  %r3531 = call i64 @rt_add(i64 %r3529, i64 %r3530)
  store i64 %r3531, ptr %t3532
  %r3533 = load i64, ptr %t3532
  %r3534 = call i64 @rt_peek(i64 %r3533)
  store i64 %r3534, ptr %t3535
  %r3536 = load i64, ptr %t3535
  %r3537 = load i64, ptr %t3480
  store i64 %r3537, ptr %t3538
  store i64 16, ptr %t3539
  %r3540 = load i64, ptr %t3538
  %r3541 = load i64, ptr %t3539
  %r3542 = call i64 @rt_add(i64 %r3540, i64 %r3541)
  store i64 %r3542, ptr %t3543
  %r3544 = load i64, ptr %t3543
  %r3545 = call i64 @rt_peek(i64 %r3544)
  store i64 %r3545, ptr %t3546
  %r3547 = load i64, ptr %t3546
  %r3548 = load i64, ptr %t3487
  store i64 %r3548, ptr %t3549
  %r3550 = load i64, ptr %t3549
  %r3551 = load i64, ptr %t3535
  %r3552 = load i64, ptr %t3546
  %r3553 = load i64, ptr %t3549
  %r3554 = call i32 @memcmp(i64 %r3551, i64 %r3552, i64 %r3553)
  %r3555 = sext i32 %r3554 to i64
  store i64 %r3555, ptr %t3556
  %r3557 = load i64, ptr %t3556
  store i64 %r3557, ptr %t3558
  %r3559 = load i64, ptr %t3558
  store i64 %r3559, ptr %t3560
  store i64 0, ptr %t3561
  %r3562 = load i64, ptr %t3560
  %r3563 = load i64, ptr %t3561
  %r3564 = icmp eq i64 %r3562, %r3563
  %r3565 = zext i1 %r3564 to i64
  store i64 %r3565, ptr %t3566
  %r3567 = load i64, ptr %t3566
  %r3568 = icmp ne i64 %r3567, 0
  store i64 zeroinitializer, ptr %t3569
  br i1 %r3568, label %L3570, label %L3572
L3570:
  store i64 1, ptr %t3573
  %r3574 = load i64, ptr %t3573
  ret i64 %r3574
L3575:
  store i64 0, ptr %t3569
  br label %L3572
L3572:
  store i64 0, ptr %t3576
  %r3577 = load i64, ptr %t3576
  ret i64 %r3577
}
define i64 @rt_str_say(i64 %a139) {
entry:
  %t3578 = alloca i64
  %t3580 = alloca i64
  %t3583 = alloca i64
  %t3585 = alloca i64
  %t3587 = alloca i64
  %t3589 = alloca i64
  %t3592 = alloca i64
  %t3595 = alloca i64
  %t3598 = alloca i64
  %t3601 = alloca i64
  %t3607 = alloca i64
  %t3609 = alloca i64
  %t3611 = alloca i64
  %t3612 = alloca i64
  %t3617 = alloca i64
  %t3624 = alloca i64
  %t3627 = alloca i64
  %t3620 = alloca i64
  %t3628 = alloca i64
  store i64 %a139, ptr %t3578
  %r3579 = load i64, ptr %t3578
  store i64 %r3579, ptr %t3580
  %r3581 = load i64, ptr %t3580
  %r3582 = call i64 @rt_sv_obj(i64 %r3581)
  store i64 %r3582, ptr %t3583
  %r3584 = load i64, ptr %t3583
  store i64 %r3584, ptr %t3585
  %r3586 = load i64, ptr %t3585
  store i64 %r3586, ptr %t3587
  %r3588 = load i64, ptr %t3587
  store i64 2, ptr %t3589
  %r3590 = load i64, ptr %t3589
  %r3591 = call i64 @rt_at(i64 %r3588,i64 %r3590)
  store i64 %r3591, ptr %t3592
  %r3593 = load i64, ptr %t3592
  %r3594 = call i64 @rt_peek(i64 %r3593)
  store i64 %r3594, ptr %t3595
  %r3596 = load i64, ptr %t3595
  %r3597 = load i64, ptr %t3585
  store i64 %r3597, ptr %t3598
  %r3599 = load i64, ptr %t3598
  %r3600 = call i64 @rt_peek(i64 %r3599)
  store i64 %r3600, ptr %t3601
  %r3602 = load i64, ptr %t3601
  %r3603 = load i64, ptr %t3595
  %r3604 = load i64, ptr %t3601
  %r3605 = call i32 @tr_say(i64 %r3603, i64 %r3604)
  %r3606 = sext i32 %r3605 to i64
  store i64 %r3606, ptr %t3607
  %r3608 = load i64, ptr %t3607
  store i64 %r3608, ptr %t3609
  %r3610 = load i64, ptr %t3609
  store i64 %r3610, ptr %t3611
  store i64 0, ptr %t3612
  %r3613 = load i64, ptr %t3611
  %r3614 = load i64, ptr %t3612
  %r3615 = icmp ne i64 %r3613, %r3614
  %r3616 = zext i1 %r3615 to i64
  store i64 %r3616, ptr %t3617
  %r3618 = load i64, ptr %t3617
  %r3619 = icmp ne i64 %r3618, 0
  store i64 zeroinitializer, ptr %t3620
  br i1 %r3619, label %L3621, label %L3623
L3621:
  store i64 102, ptr %t3624
  %r3625 = load i64, ptr %t3624
  %r3626 = call i64 @rt_quit(i64 %r3625)
  store i64 %r3626, ptr %t3627
  store i64 0, ptr %t3620
  br label %L3623
L3623:
  store i64 0, ptr %t3628
  %r3629 = load i64, ptr %t3628
  ret i64 %r3629
}
define i64 @rt_display(i64 %a140,i64 %a141) {
entry:
  %t3630 = alloca i64
  %t3631 = alloca i64
  %t3633 = alloca i64
  %t3635 = alloca i64
  %t3637 = alloca i64
  %t3640 = alloca i64
  %t3643 = alloca i64
  %t3646 = alloca i64
  %t3648 = alloca i64
  %t3651 = alloca i64
  %t3653 = alloca i64
  %t3656 = alloca i64
  %t3657 = alloca i64
  store i64 %a140, ptr %t3630
  store i64 %a141, ptr %t3631
  %r3632 = call i64 @rt_str_new()
  store i64 %r3632, ptr %t3633
  %r3634 = load i64, ptr %t3633
  store i64 %r3634, ptr %t3635
  %r3636 = load i64, ptr %t3635
  store i64 %r3636, ptr %t3637
  %r3638 = load i64, ptr %t3637
  %r3639 = load i64, ptr %t3631
  store i64 %r3639, ptr %t3640
  %r3641 = load i64, ptr %t3640
  %r3642 = load i64, ptr %t3630
  store i64 %r3642, ptr %t3643
  %r3644 = load i64, ptr %t3643
  %r3645 = call i64 @rt_str_push_value(i64 %r3638,i64 %r3641,i64 %r3644)
  store i64 %r3645, ptr %t3646
  %r3647 = load i64, ptr %t3635
  store i64 %r3647, ptr %t3648
  %r3649 = load i64, ptr %t3648
  %r3650 = call i64 @rt_str_say(i64 %r3649)
  store i64 %r3650, ptr %t3651
  %r3652 = load i64, ptr %t3635
  store i64 %r3652, ptr %t3653
  %r3654 = load i64, ptr %t3653
  %r3655 = call i64 @rt_str_free(i64 %r3654)
  store i64 %r3655, ptr %t3656
  store i64 0, ptr %t3657
  %r3658 = load i64, ptr %t3657
  ret i64 %r3658
}
define i64 @rt_v_slot(i64 %a142) {
entry:
  %t3659 = alloca i64
  %t3660 = alloca i64
  %t3663 = alloca i64
  %t3666 = alloca i64
  %t3668 = alloca i64
  %t3671 = alloca i64
  store i64 %a142, ptr %t3659
  store i64 5, ptr %t3660
  %r3661 = load i64, ptr %t3660
  %r3662 = call i64 @rt_st(i64 %r3661)
  store i64 %r3662, ptr %t3663
  %r3664 = load i64, ptr %t3663
  %r3665 = load i64, ptr %t3659
  store i64 %r3665, ptr %t3666
  %r3667 = load i64, ptr %t3666
  store i64 32, ptr %t3668
  %r3669 = load i64, ptr %t3668
  %r3670 = call i64 @rt_slot(i64 %r3664,i64 %r3667,i64 %r3669)
  store i64 %r3670, ptr %t3671
  %r3672 = load i64, ptr %t3671
  ret i64 %r3672
}
define i64 @rt_vec_new() {
entry:
  %t3673 = alloca i64
  %t3675 = alloca i64
  %t3678 = alloca i64
  %t3679 = alloca i64
  %t3683 = alloca i64
  %t3686 = alloca i64
  %t3687 = alloca i64
  %t3690 = alloca i64
  %t3691 = alloca i64
  %t3695 = alloca i64
  %t3697 = alloca i64
  %t3699 = alloca i64
  %t3700 = alloca i64
  %t3705 = alloca i64
  %t3713 = alloca i64
  %t3716 = alloca i64
  %t3718 = alloca i64
  %t3719 = alloca i64
  %t3722 = alloca i64
  %t3725 = alloca i64
  %t3726 = alloca i64
  %t3730 = alloca i64
  %t3733 = alloca i64
  %t3735 = alloca i64
  %t3737 = alloca i64
  %t3740 = alloca i64
  %t3742 = alloca i64
  %t3744 = alloca i64
  %t3747 = alloca i64
  %t3749 = alloca i64
  %t3752 = alloca i64
  %t3754 = alloca i64
  %t3756 = alloca i64
  %t3759 = alloca i64
  %t3761 = alloca i64
  %t3764 = alloca i64
  %t3766 = alloca i64
  %t3768 = alloca i64
  %t3771 = alloca i64
  %t3773 = alloca i64
  %t3776 = alloca i64
  %t3778 = alloca i64
  %t3708 = alloca i64
  %t3781 = alloca i64
  %t3784 = alloca i64
  %t3785 = alloca i64
  %t3788 = alloca i64
  %t3793 = alloca i64
  %t3800 = alloca i64
  %t3803 = alloca i64
  %t3804 = alloca i64
  %t3808 = alloca i64
  %t3810 = alloca i64
  %t3811 = alloca i64
  %t3814 = alloca i64
  %t3815 = alloca i64
  %t3820 = alloca i64
  %t3827 = alloca i64
  %t3823 = alloca i64
  %t3830 = alloca i64
  %t3832 = alloca i64
  %t3833 = alloca i64
  %t3837 = alloca i64
  %t3842 = alloca i64
  %t3850 = alloca i64
  %t3845 = alloca i64
  %t3851 = alloca i64
  %t3853 = alloca i64
  %t3856 = alloca i64
  %t3859 = alloca i64
  %t3860 = alloca i64
  %t3864 = alloca i64
  %t3867 = alloca i64
  %t3870 = alloca i64
  %t3871 = alloca i64
  %t3874 = alloca i64
  %t3877 = alloca i64
  %t3796 = alloca i64
  %t3878 = alloca i64
  %t3881 = alloca i64
  %t3883 = alloca i64
  %t3885 = alloca i64
  %t3888 = alloca i64
  %t3890 = alloca i64
  %t3892 = alloca i64
  %t3894 = alloca i64
  %t3897 = alloca i64
  %t3899 = alloca i64
  %t3901 = alloca i64
  %t3904 = alloca i64
  %t3906 = alloca i64
  %t3909 = alloca i64
  %t3911 = alloca i64
  %t3913 = alloca i64
  %t3916 = alloca i64
  %t3918 = alloca i64
  %t3921 = alloca i64
  %t3923 = alloca i64
  %t3925 = alloca i64
  %t3928 = alloca i64
  %t3930 = alloca i64
  %t3933 = alloca i64
  %t3934 = alloca i64
  %t3937 = alloca i64
  %t3938 = alloca i64
  %t3942 = alloca i64
  %t3945 = alloca i64
  %t3947 = alloca i64
  store i64 9, ptr %t3673
  %r3674 = load i64, ptr %t3673
  store i64 9, ptr %t3675
  %r3676 = load i64, ptr %t3675
  %r3677 = call i64 @rt_st(i64 %r3676)
  store i64 %r3677, ptr %t3678
  store i64 1, ptr %t3679
  %r3680 = load i64, ptr %t3678
  %r3681 = load i64, ptr %t3679
  %r3682 = call i64 @rt_add(i64 %r3680, i64 %r3681)
  store i64 %r3682, ptr %t3683
  %r3684 = load i64, ptr %t3683
  %r3685 = call i64 @rt_set_st(i64 %r3674,i64 %r3684)
  store i64 %r3685, ptr %t3686
  store i64 8, ptr %t3687
  %r3688 = load i64, ptr %t3687
  %r3689 = call i64 @rt_st(i64 %r3688)
  store i64 %r3689, ptr %t3690
  store i64 1, ptr %t3691
  %r3692 = load i64, ptr %t3690
  %r3693 = load i64, ptr %t3691
  %r3694 = call i64 @rt_sub(i64 %r3692, i64 %r3693)
  store i64 %r3694, ptr %t3695
  %r3696 = load i64, ptr %t3695
  store i64 %r3696, ptr %t3697
  %r3698 = load i64, ptr %t3697
  store i64 %r3698, ptr %t3699
  store i64 0, ptr %t3700
  %r3701 = load i64, ptr %t3699
  %r3702 = load i64, ptr %t3700
  %r3703 = icmp sge i64 %r3701, %r3702
  %r3704 = zext i1 %r3703 to i64
  store i64 %r3704, ptr %t3705
  %r3706 = load i64, ptr %t3705
  %r3707 = icmp ne i64 %r3706, 0
  store i64 zeroinitializer, ptr %t3708
  br i1 %r3707, label %L3709, label %L3711
L3709:
  %r3712 = load i64, ptr %t3697
  store i64 %r3712, ptr %t3713
  %r3714 = load i64, ptr %t3713
  %r3715 = call i64 @rt_v_slot(i64 %r3714)
  store i64 %r3715, ptr %t3716
  %r3717 = load i64, ptr %t3716
  store i64 %r3717, ptr %t3718
  store i64 8, ptr %t3719
  %r3720 = load i64, ptr %t3719
  %r3721 = load i64, ptr %t3718
  store i64 %r3721, ptr %t3722
  %r3723 = load i64, ptr %t3722
  %r3724 = call i64 @rt_peek(i64 %r3723)
  store i64 %r3724, ptr %t3725
  store i64 1, ptr %t3726
  %r3727 = load i64, ptr %t3725
  %r3728 = load i64, ptr %t3726
  %r3729 = call i64 @rt_add(i64 %r3727, i64 %r3728)
  store i64 %r3729, ptr %t3730
  %r3731 = load i64, ptr %t3730
  %r3732 = call i64 @rt_set_st(i64 %r3720,i64 %r3731)
  store i64 %r3732, ptr %t3733
  %r3734 = load i64, ptr %t3718
  store i64 %r3734, ptr %t3735
  %r3736 = load i64, ptr %t3735
  store i64 0, ptr %t3737
  %r3738 = load i64, ptr %t3737
  %r3739 = call i64 @rt_poke(i64 %r3736,i64 %r3738)
  store i64 %r3739, ptr %t3740
  %r3741 = load i64, ptr %t3718
  store i64 %r3741, ptr %t3742
  %r3743 = load i64, ptr %t3742
  store i64 1, ptr %t3744
  %r3745 = load i64, ptr %t3744
  %r3746 = call i64 @rt_at(i64 %r3743,i64 %r3745)
  store i64 %r3746, ptr %t3747
  %r3748 = load i64, ptr %t3747
  store i64 0, ptr %t3749
  %r3750 = load i64, ptr %t3749
  %r3751 = call i64 @rt_poke(i64 %r3748,i64 %r3750)
  store i64 %r3751, ptr %t3752
  %r3753 = load i64, ptr %t3718
  store i64 %r3753, ptr %t3754
  %r3755 = load i64, ptr %t3754
  store i64 2, ptr %t3756
  %r3757 = load i64, ptr %t3756
  %r3758 = call i64 @rt_at(i64 %r3755,i64 %r3757)
  store i64 %r3758, ptr %t3759
  %r3760 = load i64, ptr %t3759
  store i64 0, ptr %t3761
  %r3762 = load i64, ptr %t3761
  %r3763 = call i64 @rt_poke(i64 %r3760,i64 %r3762)
  store i64 %r3763, ptr %t3764
  %r3765 = load i64, ptr %t3718
  store i64 %r3765, ptr %t3766
  %r3767 = load i64, ptr %t3766
  store i64 3, ptr %t3768
  %r3769 = load i64, ptr %t3768
  %r3770 = call i64 @rt_at(i64 %r3767,i64 %r3769)
  store i64 %r3770, ptr %t3771
  %r3772 = load i64, ptr %t3771
  store i64 0, ptr %t3773
  %r3774 = load i64, ptr %t3773
  %r3775 = call i64 @rt_poke(i64 %r3772,i64 %r3774)
  store i64 %r3775, ptr %t3776
  %r3777 = load i64, ptr %t3697
  store i64 %r3777, ptr %t3778
  %r3779 = load i64, ptr %t3778
  ret i64 %r3779
L3780:
  store i64 0, ptr %t3708
  br label %L3711
L3711:
  store i64 6, ptr %t3781
  %r3782 = load i64, ptr %t3781
  %r3783 = call i64 @rt_st(i64 %r3782)
  store i64 %r3783, ptr %t3784
  store i64 7, ptr %t3785
  %r3786 = load i64, ptr %t3785
  %r3787 = call i64 @rt_st(i64 %r3786)
  store i64 %r3787, ptr %t3788
  %r3789 = load i64, ptr %t3784
  %r3790 = load i64, ptr %t3788
  %r3791 = icmp eq i64 %r3789, %r3790
  %r3792 = zext i1 %r3791 to i64
  store i64 %r3792, ptr %t3793
  %r3794 = load i64, ptr %t3793
  %r3795 = icmp ne i64 %r3794, 0
  store i64 zeroinitializer, ptr %t3796
  br i1 %r3795, label %L3797, label %L3799
L3797:
  store i64 7, ptr %t3800
  %r3801 = load i64, ptr %t3800
  %r3802 = call i64 @rt_st(i64 %r3801)
  store i64 %r3802, ptr %t3803
  store i64 2, ptr %t3804
  %r3805 = load i64, ptr %t3803
  %r3806 = load i64, ptr %t3804
  %r3807 = call i64 @rt_mul(i64 %r3805, i64 %r3806)
  store i64 %r3807, ptr %t3808
  %r3809 = load i64, ptr %t3808
  store i64 %r3809, ptr %t3810
  store i64 7, ptr %t3811
  %r3812 = load i64, ptr %t3811
  %r3813 = call i64 @rt_st(i64 %r3812)
  store i64 %r3813, ptr %t3814
  store i64 16, ptr %t3815
  %r3816 = load i64, ptr %t3814
  %r3817 = load i64, ptr %t3815
  %r3818 = icmp slt i64 %r3816, %r3817
  %r3819 = zext i1 %r3818 to i64
  store i64 %r3819, ptr %t3820
  %r3821 = load i64, ptr %t3820
  %r3822 = icmp ne i64 %r3821, 0
  store i64 zeroinitializer, ptr %t3823
  br i1 %r3822, label %L3824, label %L3826
L3824:
  store i64 16, ptr %t3827
  %r3828 = load i64, ptr %t3827
  store i64 %r3828, ptr %t3810
  store i64 0, ptr %t3823
  br label %L3826
L3826:
  %r3829 = load i64, ptr %t3810
  store i64 %r3829, ptr %t3830
  %r3831 = call i64 @rt_max_word()
  store i64 %r3831, ptr %t3832
  store i64 32, ptr %t3833
  %r3834 = load i64, ptr %t3832
  %r3835 = load i64, ptr %t3833
  %r3836 = call i64 @rt_wquotient(i64 %r3834, i64 %r3835, i64 7)
  store i64 %r3836, ptr %t3837
  %r3838 = load i64, ptr %t3830
  %r3839 = load i64, ptr %t3837
  %r3840 = icmp sgt i64 %r3838, %r3839
  %r3841 = zext i1 %r3840 to i64
  store i64 %r3841, ptr %t3842
  %r3843 = load i64, ptr %t3842
  %r3844 = icmp ne i64 %r3843, 0
  store i64 zeroinitializer, ptr %t3845
  br i1 %r3844, label %L3846, label %L3848
L3846:
  %r3849 = call i64 @rt_sv_fail()
  store i64 %r3849, ptr %t3850
  store i64 0, ptr %t3845
  br label %L3848
L3848:
  store i64 5, ptr %t3851
  %r3852 = load i64, ptr %t3851
  store i64 5, ptr %t3853
  %r3854 = load i64, ptr %t3853
  %r3855 = call i64 @rt_st(i64 %r3854)
  store i64 %r3855, ptr %t3856
  %r3857 = load i64, ptr %t3856
  %r3858 = load i64, ptr %t3810
  store i64 %r3858, ptr %t3859
  store i64 32, ptr %t3860
  %r3861 = load i64, ptr %t3859
  %r3862 = load i64, ptr %t3860
  %r3863 = call i64 @rt_mul(i64 %r3861, i64 %r3862)
  store i64 %r3863, ptr %t3864
  %r3865 = load i64, ptr %t3864
  %r3866 = call i64 @rt_resize(i64 %r3857,i64 %r3865)
  store i64 %r3866, ptr %t3867
  %r3868 = load i64, ptr %t3867
  %r3869 = call i64 @rt_set_st(i64 %r3852,i64 %r3868)
  store i64 %r3869, ptr %t3870
  store i64 7, ptr %t3871
  %r3872 = load i64, ptr %t3871
  %r3873 = load i64, ptr %t3810
  store i64 %r3873, ptr %t3874
  %r3875 = load i64, ptr %t3874
  %r3876 = call i64 @rt_set_st(i64 %r3872,i64 %r3875)
  store i64 %r3876, ptr %t3877
  store i64 0, ptr %t3796
  br label %L3799
L3799:
  store i64 6, ptr %t3878
  %r3879 = load i64, ptr %t3878
  %r3880 = call i64 @rt_st(i64 %r3879)
  store i64 %r3880, ptr %t3881
  %r3882 = load i64, ptr %t3881
  store i64 %r3882, ptr %t3883
  %r3884 = load i64, ptr %t3883
  store i64 %r3884, ptr %t3885
  %r3886 = load i64, ptr %t3885
  %r3887 = call i64 @rt_v_slot(i64 %r3886)
  store i64 %r3887, ptr %t3888
  %r3889 = load i64, ptr %t3888
  store i64 %r3889, ptr %t3890
  %r3891 = load i64, ptr %t3890
  store i64 %r3891, ptr %t3892
  %r3893 = load i64, ptr %t3892
  store i64 0, ptr %t3894
  %r3895 = load i64, ptr %t3894
  %r3896 = call i64 @rt_poke(i64 %r3893,i64 %r3895)
  store i64 %r3896, ptr %t3897
  %r3898 = load i64, ptr %t3890
  store i64 %r3898, ptr %t3899
  %r3900 = load i64, ptr %t3899
  store i64 1, ptr %t3901
  %r3902 = load i64, ptr %t3901
  %r3903 = call i64 @rt_at(i64 %r3900,i64 %r3902)
  store i64 %r3903, ptr %t3904
  %r3905 = load i64, ptr %t3904
  store i64 0, ptr %t3906
  %r3907 = load i64, ptr %t3906
  %r3908 = call i64 @rt_poke(i64 %r3905,i64 %r3907)
  store i64 %r3908, ptr %t3909
  %r3910 = load i64, ptr %t3890
  store i64 %r3910, ptr %t3911
  %r3912 = load i64, ptr %t3911
  store i64 2, ptr %t3913
  %r3914 = load i64, ptr %t3913
  %r3915 = call i64 @rt_at(i64 %r3912,i64 %r3914)
  store i64 %r3915, ptr %t3916
  %r3917 = load i64, ptr %t3916
  store i64 0, ptr %t3918
  %r3919 = load i64, ptr %t3918
  %r3920 = call i64 @rt_poke(i64 %r3917,i64 %r3919)
  store i64 %r3920, ptr %t3921
  %r3922 = load i64, ptr %t3890
  store i64 %r3922, ptr %t3923
  %r3924 = load i64, ptr %t3923
  store i64 3, ptr %t3925
  %r3926 = load i64, ptr %t3925
  %r3927 = call i64 @rt_at(i64 %r3924,i64 %r3926)
  store i64 %r3927, ptr %t3928
  %r3929 = load i64, ptr %t3928
  store i64 0, ptr %t3930
  %r3931 = load i64, ptr %t3930
  %r3932 = call i64 @rt_poke(i64 %r3929,i64 %r3931)
  store i64 %r3932, ptr %t3933
  store i64 6, ptr %t3934
  %r3935 = load i64, ptr %t3934
  %r3936 = load i64, ptr %t3883
  store i64 %r3936, ptr %t3937
  store i64 1, ptr %t3938
  %r3939 = load i64, ptr %t3937
  %r3940 = load i64, ptr %t3938
  %r3941 = call i64 @rt_add(i64 %r3939, i64 %r3940)
  store i64 %r3941, ptr %t3942
  %r3943 = load i64, ptr %t3942
  %r3944 = call i64 @rt_set_st(i64 %r3935,i64 %r3943)
  store i64 %r3944, ptr %t3945
  %r3946 = load i64, ptr %t3883
  store i64 %r3946, ptr %t3947
  %r3948 = load i64, ptr %t3947
  ret i64 %r3948
}
define i64 @rt_vec_obj(i64 %a143) {
entry:
  %t3949 = alloca i64
  %t3951 = alloca i64
  %t3955 = alloca i64
  store i64 %a143, ptr %t3949
  %r3950 = load i64, ptr %t3949
  store i64 %r3950, ptr %t3951
  %r3952 = load i64, ptr %t3951
  %r3953 = load i64, ptr %t3951
  %r3954 = call i64 @tr_vec_slot(i64 %r3953)
  store i64 %r3954, ptr %t3955
  %r3956 = load i64, ptr %t3955
  ret i64 %r3956
}
define i64 @rt_plain(i64 %a144) {
entry:
  %t3957 = alloca i64
  %t3959 = alloca i64
  %t3960 = alloca i64
  %t3965 = alloca i64
  %t3967 = alloca i64
  %t3973 = alloca i64
  %t3974 = alloca i64
  %t3979 = alloca i64
  store i64 %a144, ptr %t3957
  %r3958 = load i64, ptr %t3957
  store i64 %r3958, ptr %t3959
  store i64 3, ptr %t3960
  %r3961 = load i64, ptr %t3959
  %r3962 = load i64, ptr %t3960
  %r3963 = icmp ne i64 %r3961, %r3962
  %r3964 = zext i1 %r3963 to i64
  store i64 %r3964, ptr %t3965
  %r3966 = load i64, ptr %t3965
  store i64 %r3966, ptr %t3967
  %r3968 = load i64, ptr %t3967
  %r3969 = icmp ne i64 %r3968, 0
  br i1 %r3969, label %L3970, label %L3971
L3970:
  %r3972 = load i64, ptr %t3957
  store i64 %r3972, ptr %t3973
  store i64 1000, ptr %t3974
  %r3975 = load i64, ptr %t3973
  %r3976 = load i64, ptr %t3974
  %r3977 = icmp slt i64 %r3975, %r3976
  %r3978 = zext i1 %r3977 to i64
  store i64 %r3978, ptr %t3979
  %r3980 = load i64, ptr %t3979
  store i64 %r3980, ptr %t3967
  br label %L3971
L3971:
  %r3981 = load i64, ptr %t3967
  ret i64 %r3981
}
define i64 @rt_vec_drop_elem(i64 %a145,i64 %a146) {
entry:
  %t3982 = alloca i64
  %t3983 = alloca i64
  %t3985 = alloca i64
  %t3986 = alloca i64
  %t3991 = alloca i64
  %t3999 = alloca i64
  %t4002 = alloca i64
  %t4004 = alloca i64
  %t4005 = alloca i64
  %t4010 = alloca i64
  %t4018 = alloca i64
  %t4021 = alloca i64
  %t4023 = alloca i64
  %t4024 = alloca i64
  %t4029 = alloca i64
  %t4036 = alloca i64
  %t4039 = alloca i64
  %t4040 = alloca i64
  %t4045 = alloca i64
  %t4053 = alloca i64
  %t4055 = alloca i64
  %t4057 = alloca i64
  %t4048 = alloca i64
  %t4058 = alloca i64
  %t4061 = alloca i64
  %t4064 = alloca i64
  %t4067 = alloca i64
  %t4032 = alloca i64
  %t4013 = alloca i64
  %t3994 = alloca i64
  store i64 %a145, ptr %t3982
  store i64 %a146, ptr %t3983
  %r3984 = load i64, ptr %t3982
  store i64 %r3984, ptr %t3985
  store i64 3, ptr %t3986
  %r3987 = load i64, ptr %t3985
  %r3988 = load i64, ptr %t3986
  %r3989 = icmp eq i64 %r3987, %r3988
  %r3990 = zext i1 %r3989 to i64
  store i64 %r3990, ptr %t3991
  %r3992 = load i64, ptr %t3991
  %r3993 = icmp ne i64 %r3992, 0
  store i64 zeroinitializer, ptr %t3994
  br i1 %r3993, label %L3995, label %L3996
L3995:
  %r3998 = load i64, ptr %t3983
  store i64 %r3998, ptr %t3999
  %r4000 = load i64, ptr %t3999
  %r4001 = call i64 @rt_str_free(i64 %r4000)
  store i64 %r4001, ptr %t4002
  store i64 0, ptr %t3994
  br label %L3997
L3996:
  %r4003 = load i64, ptr %t3982
  store i64 %r4003, ptr %t4004
  store i64 1000000, ptr %t4005
  %r4006 = load i64, ptr %t4004
  %r4007 = load i64, ptr %t4005
  %r4008 = icmp sge i64 %r4006, %r4007
  %r4009 = zext i1 %r4008 to i64
  store i64 %r4009, ptr %t4010
  %r4011 = load i64, ptr %t4010
  %r4012 = icmp ne i64 %r4011, 0
  store i64 zeroinitializer, ptr %t4013
  br i1 %r4012, label %L4014, label %L4015
L4014:
  %r4017 = load i64, ptr %t3983
  store i64 %r4017, ptr %t4018
  %r4019 = load i64, ptr %t4018
  %r4020 = call i64 @rt_vec_free(i64 %r4019)
  store i64 %r4020, ptr %t4021
  store i64 0, ptr %t4013
  br label %L4016
L4015:
  %r4022 = load i64, ptr %t3982
  store i64 %r4022, ptr %t4023
  store i64 1000, ptr %t4024
  %r4025 = load i64, ptr %t4023
  %r4026 = load i64, ptr %t4024
  %r4027 = icmp sge i64 %r4025, %r4026
  %r4028 = zext i1 %r4027 to i64
  store i64 %r4028, ptr %t4029
  %r4030 = load i64, ptr %t4029
  %r4031 = icmp ne i64 %r4030, 0
  store i64 zeroinitializer, ptr %t4032
  br i1 %r4031, label %L4033, label %L4035
L4033:
  store i64 12, ptr %t4036
  %r4037 = load i64, ptr %t4036
  %r4038 = call i64 @rt_st(i64 %r4037)
  store i64 %r4038, ptr %t4039
  store i64 0, ptr %t4040
  %r4041 = load i64, ptr %t4039
  %r4042 = load i64, ptr %t4040
  %r4043 = icmp eq i64 %r4041, %r4042
  %r4044 = zext i1 %r4043 to i64
  store i64 %r4044, ptr %t4045
  %r4046 = load i64, ptr %t4045
  %r4047 = icmp ne i64 %r4046, 0
  store i64 zeroinitializer, ptr %t4048
  br i1 %r4047, label %L4049, label %L4051
L4049:
  %r4052 = call i64 @rt_m_prefix()
  store i64 %r4052, ptr %t4053
  %r4054 = call i64 @rt_m_drop_hook()
  store i64 %r4054, ptr %t4055
  %r4056 = call i64 @rt_die()
  store i64 %r4056, ptr %t4057
  store i64 0, ptr %t4048
  br label %L4051
L4051:
  store i64 12, ptr %t4058
  %r4059 = load i64, ptr %t4058
  %r4060 = call i64 @rt_st(i64 %r4059)
  store i64 %r4060, ptr %t4061
  %r4062 = load i64, ptr %t4061
  %r4063 = load i64, ptr %t3982
  store i64 %r4063, ptr %t4064
  %r4065 = load i64, ptr %t4064
  %r4066 = load i64, ptr %t3983
  store i64 %r4066, ptr %t4067
  %r4068 = load i64, ptr %t4067
  %r4069 = load i64, ptr %t4061
  %r4070 = load i64, ptr %t4064
  %r4071 = load i64, ptr %t4067
  call void @tr_call2v(i64 %r4069, i64 %r4070, i64 %r4071)
  store i64 0, ptr %t4032
  br label %L4035
L4035:
  %r4072 = load i64, ptr %t4032
  store i64 %r4072, ptr %t4013
  br label %L4016
L4016:
  %r4073 = load i64, ptr %t4013
  store i64 %r4073, ptr %t3994
  br label %L3997
L3997:
  %r4074 = load i64, ptr %t3994
  ret i64 %r4074
}
define i64 @rt_vec_copy_elem(i64 %a147,i64 %a148) {
entry:
  %t4075 = alloca i64
  %t4076 = alloca i64
  %t4078 = alloca i64
  %t4079 = alloca i64
  %t4084 = alloca i64
  %t4092 = alloca i64
  %t4095 = alloca i64
  %t4087 = alloca i64
  %t4099 = alloca i64
  %t4100 = alloca i64
  %t4105 = alloca i64
  %t4113 = alloca i64
  %t4116 = alloca i64
  %t4108 = alloca i64
  %t4120 = alloca i64
  %t4121 = alloca i64
  %t4126 = alloca i64
  %t4133 = alloca i64
  %t4136 = alloca i64
  %t4137 = alloca i64
  %t4142 = alloca i64
  %t4150 = alloca i64
  %t4152 = alloca i64
  %t4154 = alloca i64
  %t4145 = alloca i64
  %t4155 = alloca i64
  %t4158 = alloca i64
  %t4161 = alloca i64
  %t4164 = alloca i64
  %t4170 = alloca i64
  %t4129 = alloca i64
  %t4174 = alloca i64
  store i64 %a147, ptr %t4075
  store i64 %a148, ptr %t4076
  %r4077 = load i64, ptr %t4075
  store i64 %r4077, ptr %t4078
  store i64 3, ptr %t4079
  %r4080 = load i64, ptr %t4078
  %r4081 = load i64, ptr %t4079
  %r4082 = icmp eq i64 %r4080, %r4081
  %r4083 = zext i1 %r4082 to i64
  store i64 %r4083, ptr %t4084
  %r4085 = load i64, ptr %t4084
  %r4086 = icmp ne i64 %r4085, 0
  store i64 zeroinitializer, ptr %t4087
  br i1 %r4086, label %L4088, label %L4090
L4088:
  %r4091 = load i64, ptr %t4076
  store i64 %r4091, ptr %t4092
  %r4093 = load i64, ptr %t4092
  %r4094 = call i64 @rt_str_copy(i64 %r4093)
  store i64 %r4094, ptr %t4095
  %r4096 = load i64, ptr %t4095
  ret i64 %r4096
L4097:
  store i64 0, ptr %t4087
  br label %L4090
L4090:
  %r4098 = load i64, ptr %t4075
  store i64 %r4098, ptr %t4099
  store i64 1000000, ptr %t4100
  %r4101 = load i64, ptr %t4099
  %r4102 = load i64, ptr %t4100
  %r4103 = icmp sge i64 %r4101, %r4102
  %r4104 = zext i1 %r4103 to i64
  store i64 %r4104, ptr %t4105
  %r4106 = load i64, ptr %t4105
  %r4107 = icmp ne i64 %r4106, 0
  store i64 zeroinitializer, ptr %t4108
  br i1 %r4107, label %L4109, label %L4111
L4109:
  %r4112 = load i64, ptr %t4076
  store i64 %r4112, ptr %t4113
  %r4114 = load i64, ptr %t4113
  %r4115 = call i64 @rt_vec_copy(i64 %r4114)
  store i64 %r4115, ptr %t4116
  %r4117 = load i64, ptr %t4116
  ret i64 %r4117
L4118:
  store i64 0, ptr %t4108
  br label %L4111
L4111:
  %r4119 = load i64, ptr %t4075
  store i64 %r4119, ptr %t4120
  store i64 1000, ptr %t4121
  %r4122 = load i64, ptr %t4120
  %r4123 = load i64, ptr %t4121
  %r4124 = icmp sge i64 %r4122, %r4123
  %r4125 = zext i1 %r4124 to i64
  store i64 %r4125, ptr %t4126
  %r4127 = load i64, ptr %t4126
  %r4128 = icmp ne i64 %r4127, 0
  store i64 zeroinitializer, ptr %t4129
  br i1 %r4128, label %L4130, label %L4132
L4130:
  store i64 11, ptr %t4133
  %r4134 = load i64, ptr %t4133
  %r4135 = call i64 @rt_st(i64 %r4134)
  store i64 %r4135, ptr %t4136
  store i64 0, ptr %t4137
  %r4138 = load i64, ptr %t4136
  %r4139 = load i64, ptr %t4137
  %r4140 = icmp eq i64 %r4138, %r4139
  %r4141 = zext i1 %r4140 to i64
  store i64 %r4141, ptr %t4142
  %r4143 = load i64, ptr %t4142
  %r4144 = icmp ne i64 %r4143, 0
  store i64 zeroinitializer, ptr %t4145
  br i1 %r4144, label %L4146, label %L4148
L4146:
  %r4149 = call i64 @rt_m_prefix()
  store i64 %r4149, ptr %t4150
  %r4151 = call i64 @rt_m_copy_hook()
  store i64 %r4151, ptr %t4152
  %r4153 = call i64 @rt_die()
  store i64 %r4153, ptr %t4154
  store i64 0, ptr %t4145
  br label %L4148
L4148:
  store i64 11, ptr %t4155
  %r4156 = load i64, ptr %t4155
  %r4157 = call i64 @rt_st(i64 %r4156)
  store i64 %r4157, ptr %t4158
  %r4159 = load i64, ptr %t4158
  %r4160 = load i64, ptr %t4075
  store i64 %r4160, ptr %t4161
  %r4162 = load i64, ptr %t4161
  %r4163 = load i64, ptr %t4076
  store i64 %r4163, ptr %t4164
  %r4165 = load i64, ptr %t4164
  %r4166 = load i64, ptr %t4158
  %r4167 = load i64, ptr %t4161
  %r4168 = load i64, ptr %t4164
  %r4169 = call i64 @tr_call2(i64 %r4166, i64 %r4167, i64 %r4168)
  store i64 %r4169, ptr %t4170
  %r4171 = load i64, ptr %t4170
  ret i64 %r4171
L4172:
  store i64 0, ptr %t4129
  br label %L4132
L4132:
  %r4173 = load i64, ptr %t4076
  store i64 %r4173, ptr %t4174
  %r4175 = load i64, ptr %t4174
  ret i64 %r4175
}
define i64 @rt_vec_free(i64 %a149) {
entry:
  %t4176 = alloca i64
  %t4178 = alloca i64
  %t4179 = alloca i64
  %t4184 = alloca i64
  %t4191 = alloca i64
  %t4187 = alloca i64
  %t4195 = alloca i64
  %t4198 = alloca i64
  %t4200 = alloca i64
  %t4202 = alloca i64
  %t4205 = alloca i64
  %t4207 = alloca i64
  %t4209 = alloca i64
  %t4211 = alloca i64
  %t4214 = alloca i64
  %t4217 = alloca i64
  %t4219 = alloca i64
  %t4220 = alloca i64
  %t4222 = alloca i64
  %t4224 = alloca i64
  %t4227 = alloca i64
  %t4235 = alloca i64
  %t4230 = alloca i64
  %t4238 = alloca i64
  %t4239 = alloca i64
  %t4244 = alloca i64
  %t4246 = alloca i64
  %t4252 = alloca i64
  %t4253 = alloca i64
  %t4258 = alloca i64
  %t4270 = alloca i64
  %t4272 = alloca i64
  %t4277 = alloca i64
  %t4281 = alloca i64
  %t4284 = alloca i64
  %t4286 = alloca i64
  %t4289 = alloca i64
  %t4292 = alloca i64
  %t4295 = alloca i64
  %t4298 = alloca i64
  %t4301 = alloca i64
  %t4303 = alloca i64
  %t4304 = alloca i64
  %t4307 = alloca i64
  %t4308 = alloca i64
  %t4313 = alloca i64
  %t4321 = alloca i64
  %t4323 = alloca i64
  %t4325 = alloca i64
  %t4316 = alloca i64
  %t4326 = alloca i64
  %t4329 = alloca i64
  %t4332 = alloca i64
  %t4335 = alloca i64
  %t4340 = alloca i64
  %t4344 = alloca i64
  %t4350 = alloca i64
  %t4352 = alloca i64
  %t4357 = alloca i64
  %t4361 = alloca i64
  %t4364 = alloca i64
  %t4367 = alloca i64
  %t4369 = alloca i64
  %t4372 = alloca i64
  %t4375 = alloca i64
  %t4378 = alloca i64
  %t4381 = alloca i64
  %t4384 = alloca i64
  %t4387 = alloca i64
  %t4388 = alloca i64
  %t4392 = alloca i64
  %t4262 = alloca i64
  %t4395 = alloca i64
  %t4398 = alloca i64
  %t4400 = alloca i64
  %t4402 = alloca i64
  %t4404 = alloca i64
  %t4407 = alloca i64
  %t4410 = alloca i64
  %t4411 = alloca i64
  %t4416 = alloca i64
  %t4424 = alloca i64
  %t4426 = alloca i64
  %t4429 = alloca i64
  %t4432 = alloca i64
  %t4419 = alloca i64
  %t4436 = alloca i64
  %t4438 = alloca i64
  %t4441 = alloca i64
  %t4443 = alloca i64
  %t4446 = alloca i64
  %t4448 = alloca i64
  %t4450 = alloca i64
  %t4453 = alloca i64
  %t4455 = alloca i64
  %t4458 = alloca i64
  %t4460 = alloca i64
  %t4462 = alloca i64
  %t4465 = alloca i64
  %t4466 = alloca i64
  %t4470 = alloca i64
  %t4473 = alloca i64
  %t4474 = alloca i64
  %t4477 = alloca i64
  %t4478 = alloca i64
  %t4482 = alloca i64
  %t4485 = alloca i64
  %t4486 = alloca i64
  %t4488 = alloca i64
  %t4491 = alloca i64
  %t4492 = alloca i64
  %t4496 = alloca i64
  %t4499 = alloca i64
  %t4500 = alloca i64
  store i64 %a149, ptr %t4176
  %r4177 = load i64, ptr %t4176
  store i64 %r4177, ptr %t4178
  store i64 -1, ptr %t4179
  %r4180 = load i64, ptr %t4178
  %r4181 = load i64, ptr %t4179
  %r4182 = icmp eq i64 %r4180, %r4181
  %r4183 = zext i1 %r4182 to i64
  store i64 %r4183, ptr %t4184
  %r4185 = load i64, ptr %t4184
  %r4186 = icmp ne i64 %r4185, 0
  store i64 zeroinitializer, ptr %t4187
  br i1 %r4186, label %L4188, label %L4190
L4188:
  store i64 0, ptr %t4191
  %r4192 = load i64, ptr %t4191
  ret i64 %r4192
L4193:
  store i64 0, ptr %t4187
  br label %L4190
L4190:
  %r4194 = load i64, ptr %t4176
  store i64 %r4194, ptr %t4195
  %r4196 = load i64, ptr %t4195
  %r4197 = call i64 @rt_vec_obj(i64 %r4196)
  store i64 %r4197, ptr %t4198
  %r4199 = load i64, ptr %t4198
  store i64 %r4199, ptr %t4200
  %r4201 = load i64, ptr %t4200
  store i64 %r4201, ptr %t4202
  %r4203 = load i64, ptr %t4202
  %r4204 = call i64 @rt_peek(i64 %r4203)
  store i64 %r4204, ptr %t4205
  %r4206 = load i64, ptr %t4205
  store i64 %r4206, ptr %t4207
  %r4208 = load i64, ptr %t4200
  store i64 %r4208, ptr %t4209
  %r4210 = load i64, ptr %t4209
  store i64 3, ptr %t4211
  %r4212 = load i64, ptr %t4211
  %r4213 = call i64 @rt_at(i64 %r4210,i64 %r4212)
  store i64 %r4213, ptr %t4214
  %r4215 = load i64, ptr %t4214
  %r4216 = call i64 @rt_peek(i64 %r4215)
  store i64 %r4216, ptr %t4217
  %r4218 = load i64, ptr %t4217
  store i64 %r4218, ptr %t4219
  store i64 0, ptr %t4220
  %r4221 = load i64, ptr %t4220
  store i64 %r4221, ptr %t4222
  %r4223 = load i64, ptr %t4219
  store i64 %r4223, ptr %t4224
  %r4225 = load i64, ptr %t4224
  %r4226 = call i64 @rt_plain(i64 %r4225)
  store i64 %r4226, ptr %t4227
  %r4228 = load i64, ptr %t4227
  %r4229 = icmp ne i64 %r4228, 0
  store i64 zeroinitializer, ptr %t4230
  br i1 %r4229, label %L4231, label %L4233
L4231:
  %r4234 = load i64, ptr %t4207
  store i64 %r4234, ptr %t4235
  %r4236 = load i64, ptr %t4235
  store i64 %r4236, ptr %t4222
  store i64 0, ptr %t4230
  br label %L4233
L4233:
  %r4237 = load i64, ptr %t4219
  store i64 %r4237, ptr %t4238
  store i64 1000, ptr %t4239
  %r4240 = load i64, ptr %t4238
  %r4241 = load i64, ptr %t4239
  %r4242 = icmp sge i64 %r4240, %r4241
  %r4243 = zext i1 %r4242 to i64
  store i64 %r4243, ptr %t4244
  %r4245 = load i64, ptr %t4244
  store i64 %r4245, ptr %t4246
  %r4247 = load i64, ptr %t4246
  %r4248 = icmp ne i64 %r4247, 0
  br i1 %r4248, label %L4249, label %L4250
L4249:
  %r4251 = load i64, ptr %t4219
  store i64 %r4251, ptr %t4252
  store i64 1000000, ptr %t4253
  %r4254 = load i64, ptr %t4252
  %r4255 = load i64, ptr %t4253
  %r4256 = icmp slt i64 %r4254, %r4255
  %r4257 = zext i1 %r4256 to i64
  store i64 %r4257, ptr %t4258
  %r4259 = load i64, ptr %t4258
  store i64 %r4259, ptr %t4246
  br label %L4250
L4250:
  %r4260 = load i64, ptr %t4246
  %r4261 = icmp ne i64 %r4260, 0
  store i64 zeroinitializer, ptr %t4262
  br i1 %r4261, label %L4263, label %L4264
L4263:
  br label %L4266
L4266:
  %r4269 = load i64, ptr %t4222
  store i64 %r4269, ptr %t4270
  %r4271 = load i64, ptr %t4207
  store i64 %r4271, ptr %t4272
  %r4273 = load i64, ptr %t4270
  %r4274 = load i64, ptr %t4272
  %r4275 = icmp slt i64 %r4273, %r4274
  %r4276 = zext i1 %r4275 to i64
  store i64 %r4276, ptr %t4277
  %r4278 = load i64, ptr %t4277
  %r4279 = icmp ne i64 %r4278, 0
  br i1 %r4279, label %L4267, label %L4268
L4267:
  %r4280 = load i64, ptr %t4176
  store i64 %r4280, ptr %t4281
  %r4282 = load i64, ptr %t4281
  %r4283 = call i64 @rt_v_slot(i64 %r4282)
  store i64 %r4283, ptr %t4284
  %r4285 = load i64, ptr %t4284
  store i64 2, ptr %t4286
  %r4287 = load i64, ptr %t4286
  %r4288 = call i64 @rt_at(i64 %r4285,i64 %r4287)
  store i64 %r4288, ptr %t4289
  %r4290 = load i64, ptr %t4289
  %r4291 = call i64 @rt_peek(i64 %r4290)
  store i64 %r4291, ptr %t4292
  %r4293 = load i64, ptr %t4292
  %r4294 = load i64, ptr %t4222
  store i64 %r4294, ptr %t4295
  %r4296 = load i64, ptr %t4295
  %r4297 = call i64 @rt_at(i64 %r4293,i64 %r4296)
  store i64 %r4297, ptr %t4298
  %r4299 = load i64, ptr %t4298
  %r4300 = call i64 @rt_peek(i64 %r4299)
  store i64 %r4300, ptr %t4301
  %r4302 = load i64, ptr %t4301
  store i64 %r4302, ptr %t4303
  store i64 12, ptr %t4304
  %r4305 = load i64, ptr %t4304
  %r4306 = call i64 @rt_st(i64 %r4305)
  store i64 %r4306, ptr %t4307
  store i64 0, ptr %t4308
  %r4309 = load i64, ptr %t4307
  %r4310 = load i64, ptr %t4308
  %r4311 = icmp eq i64 %r4309, %r4310
  %r4312 = zext i1 %r4311 to i64
  store i64 %r4312, ptr %t4313
  %r4314 = load i64, ptr %t4313
  %r4315 = icmp ne i64 %r4314, 0
  store i64 zeroinitializer, ptr %t4316
  br i1 %r4315, label %L4317, label %L4319
L4317:
  %r4320 = call i64 @rt_m_prefix()
  store i64 %r4320, ptr %t4321
  %r4322 = call i64 @rt_m_drop_hook()
  store i64 %r4322, ptr %t4323
  %r4324 = call i64 @rt_die()
  store i64 %r4324, ptr %t4325
  store i64 0, ptr %t4316
  br label %L4319
L4319:
  store i64 12, ptr %t4326
  %r4327 = load i64, ptr %t4326
  %r4328 = call i64 @rt_st(i64 %r4327)
  store i64 %r4328, ptr %t4329
  %r4330 = load i64, ptr %t4329
  %r4331 = load i64, ptr %t4219
  store i64 %r4331, ptr %t4332
  %r4333 = load i64, ptr %t4332
  %r4334 = load i64, ptr %t4303
  store i64 %r4334, ptr %t4335
  %r4336 = load i64, ptr %t4335
  %r4337 = load i64, ptr %t4329
  %r4338 = load i64, ptr %t4332
  %r4339 = load i64, ptr %t4335
  call void @tr_call2v(i64 %r4337, i64 %r4338, i64 %r4339)
  store i64 1, ptr %t4340
  %r4341 = load i64, ptr %t4222
  %r4342 = load i64, ptr %t4340
  %r4343 = call i64 @rt_add(i64 %r4341, i64 %r4342)
  store i64 %r4343, ptr %t4344
  %r4345 = load i64, ptr %t4344
  store i64 %r4345, ptr %t4222
  br label %L4266
L4268:
  store i64 0, ptr %t4262
  br label %L4265
L4264:
  br label %L4346
L4346:
  %r4349 = load i64, ptr %t4222
  store i64 %r4349, ptr %t4350
  %r4351 = load i64, ptr %t4207
  store i64 %r4351, ptr %t4352
  %r4353 = load i64, ptr %t4350
  %r4354 = load i64, ptr %t4352
  %r4355 = icmp slt i64 %r4353, %r4354
  %r4356 = zext i1 %r4355 to i64
  store i64 %r4356, ptr %t4357
  %r4358 = load i64, ptr %t4357
  %r4359 = icmp ne i64 %r4358, 0
  br i1 %r4359, label %L4347, label %L4348
L4347:
  %r4360 = load i64, ptr %t4219
  store i64 %r4360, ptr %t4361
  %r4362 = load i64, ptr %t4361
  %r4363 = load i64, ptr %t4176
  store i64 %r4363, ptr %t4364
  %r4365 = load i64, ptr %t4364
  %r4366 = call i64 @rt_v_slot(i64 %r4365)
  store i64 %r4366, ptr %t4367
  %r4368 = load i64, ptr %t4367
  store i64 2, ptr %t4369
  %r4370 = load i64, ptr %t4369
  %r4371 = call i64 @rt_at(i64 %r4368,i64 %r4370)
  store i64 %r4371, ptr %t4372
  %r4373 = load i64, ptr %t4372
  %r4374 = call i64 @rt_peek(i64 %r4373)
  store i64 %r4374, ptr %t4375
  %r4376 = load i64, ptr %t4375
  %r4377 = load i64, ptr %t4222
  store i64 %r4377, ptr %t4378
  %r4379 = load i64, ptr %t4378
  %r4380 = call i64 @rt_at(i64 %r4376,i64 %r4379)
  store i64 %r4380, ptr %t4381
  %r4382 = load i64, ptr %t4381
  %r4383 = call i64 @rt_peek(i64 %r4382)
  store i64 %r4383, ptr %t4384
  %r4385 = load i64, ptr %t4384
  %r4386 = call i64 @rt_vec_drop_elem(i64 %r4362,i64 %r4385)
  store i64 %r4386, ptr %t4387
  store i64 1, ptr %t4388
  %r4389 = load i64, ptr %t4222
  %r4390 = load i64, ptr %t4388
  %r4391 = call i64 @rt_add(i64 %r4389, i64 %r4390)
  store i64 %r4391, ptr %t4392
  %r4393 = load i64, ptr %t4392
  store i64 %r4393, ptr %t4222
  br label %L4346
L4348:
  store i64 0, ptr %t4262
  br label %L4265
L4265:
  %r4394 = load i64, ptr %t4176
  store i64 %r4394, ptr %t4395
  %r4396 = load i64, ptr %t4395
  %r4397 = call i64 @rt_v_slot(i64 %r4396)
  store i64 %r4397, ptr %t4398
  %r4399 = load i64, ptr %t4398
  store i64 %r4399, ptr %t4400
  %r4401 = load i64, ptr %t4400
  store i64 %r4401, ptr %t4402
  %r4403 = load i64, ptr %t4402
  store i64 1, ptr %t4404
  %r4405 = load i64, ptr %t4404
  %r4406 = call i64 @rt_at(i64 %r4403,i64 %r4405)
  store i64 %r4406, ptr %t4407
  %r4408 = load i64, ptr %t4407
  %r4409 = call i64 @rt_peek(i64 %r4408)
  store i64 %r4409, ptr %t4410
  store i64 -2, ptr %t4411
  %r4412 = load i64, ptr %t4410
  %r4413 = load i64, ptr %t4411
  %r4414 = icmp ne i64 %r4412, %r4413
  %r4415 = zext i1 %r4414 to i64
  store i64 %r4415, ptr %t4416
  %r4417 = load i64, ptr %t4416
  %r4418 = icmp ne i64 %r4417, 0
  store i64 zeroinitializer, ptr %t4419
  br i1 %r4418, label %L4420, label %L4422
L4420:
  %r4423 = load i64, ptr %t4400
  store i64 %r4423, ptr %t4424
  %r4425 = load i64, ptr %t4424
  store i64 2, ptr %t4426
  %r4427 = load i64, ptr %t4426
  %r4428 = call i64 @rt_at(i64 %r4425,i64 %r4427)
  store i64 %r4428, ptr %t4429
  %r4430 = load i64, ptr %t4429
  %r4431 = call i64 @rt_peek(i64 %r4430)
  store i64 %r4431, ptr %t4432
  %r4433 = load i64, ptr %t4432
  %r4434 = load i64, ptr %t4432
  call void @free(i64 %r4434)
  store i64 0, ptr %t4419
  br label %L4422
L4422:
  %r4435 = load i64, ptr %t4400
  store i64 %r4435, ptr %t4436
  %r4437 = load i64, ptr %t4436
  store i64 2, ptr %t4438
  %r4439 = load i64, ptr %t4438
  %r4440 = call i64 @rt_at(i64 %r4437,i64 %r4439)
  store i64 %r4440, ptr %t4441
  %r4442 = load i64, ptr %t4441
  store i64 0, ptr %t4443
  %r4444 = load i64, ptr %t4443
  %r4445 = call i64 @rt_poke(i64 %r4442,i64 %r4444)
  store i64 %r4445, ptr %t4446
  %r4447 = load i64, ptr %t4400
  store i64 %r4447, ptr %t4448
  %r4449 = load i64, ptr %t4448
  store i64 1, ptr %t4450
  %r4451 = load i64, ptr %t4450
  %r4452 = call i64 @rt_at(i64 %r4449,i64 %r4451)
  store i64 %r4452, ptr %t4453
  %r4454 = load i64, ptr %t4453
  store i64 -1, ptr %t4455
  %r4456 = load i64, ptr %t4455
  %r4457 = call i64 @rt_poke(i64 %r4454,i64 %r4456)
  store i64 %r4457, ptr %t4458
  %r4459 = load i64, ptr %t4400
  store i64 %r4459, ptr %t4460
  %r4461 = load i64, ptr %t4460
  store i64 8, ptr %t4462
  %r4463 = load i64, ptr %t4462
  %r4464 = call i64 @rt_st(i64 %r4463)
  store i64 %r4464, ptr %t4465
  store i64 1, ptr %t4466
  %r4467 = load i64, ptr %t4465
  %r4468 = load i64, ptr %t4466
  %r4469 = call i64 @rt_sub(i64 %r4467, i64 %r4468)
  store i64 %r4469, ptr %t4470
  %r4471 = load i64, ptr %t4470
  %r4472 = call i64 @rt_poke(i64 %r4461,i64 %r4471)
  store i64 %r4472, ptr %t4473
  store i64 8, ptr %t4474
  %r4475 = load i64, ptr %t4474
  %r4476 = load i64, ptr %t4176
  store i64 %r4476, ptr %t4477
  store i64 1, ptr %t4478
  %r4479 = load i64, ptr %t4477
  %r4480 = load i64, ptr %t4478
  %r4481 = call i64 @rt_add(i64 %r4479, i64 %r4480)
  store i64 %r4481, ptr %t4482
  %r4483 = load i64, ptr %t4482
  %r4484 = call i64 @rt_set_st(i64 %r4475,i64 %r4483)
  store i64 %r4484, ptr %t4485
  store i64 9, ptr %t4486
  %r4487 = load i64, ptr %t4486
  store i64 9, ptr %t4488
  %r4489 = load i64, ptr %t4488
  %r4490 = call i64 @rt_st(i64 %r4489)
  store i64 %r4490, ptr %t4491
  store i64 1, ptr %t4492
  %r4493 = load i64, ptr %t4491
  %r4494 = load i64, ptr %t4492
  %r4495 = call i64 @rt_sub(i64 %r4493, i64 %r4494)
  store i64 %r4495, ptr %t4496
  %r4497 = load i64, ptr %t4496
  %r4498 = call i64 @rt_set_st(i64 %r4487,i64 %r4497)
  store i64 %r4498, ptr %t4499
  store i64 0, ptr %t4500
  %r4501 = load i64, ptr %t4500
  ret i64 %r4501
}
define i64 @rt_vec_len(i64 %a150) {
entry:
  %t4502 = alloca i64
  %t4504 = alloca i64
  %t4507 = alloca i64
  %t4510 = alloca i64
  store i64 %a150, ptr %t4502
  %r4503 = load i64, ptr %t4502
  store i64 %r4503, ptr %t4504
  %r4505 = load i64, ptr %t4504
  %r4506 = call i64 @rt_vec_obj(i64 %r4505)
  store i64 %r4506, ptr %t4507
  %r4508 = load i64, ptr %t4507
  %r4509 = call i64 @rt_peek(i64 %r4508)
  store i64 %r4509, ptr %t4510
  %r4511 = load i64, ptr %t4510
  ret i64 %r4511
}
define i64 @rt_vec_room(i64 %a151,i64 %a152) {
entry:
  %t4512 = alloca i64
  %t4513 = alloca i64
  %t4515 = alloca i64
  %t4517 = alloca i64
  %t4520 = alloca i64
  %t4523 = alloca i64
  %t4524 = alloca i64
  %t4529 = alloca i64
  %t4537 = alloca i64
  %t4532 = alloca i64
  %t4541 = alloca i64
  %t4543 = alloca i64
  %t4545 = alloca i64
  %t4548 = alloca i64
  %t4551 = alloca i64
  %t4556 = alloca i64
  %t4564 = alloca i64
  %t4566 = alloca i64
  %t4569 = alloca i64
  %t4572 = alloca i64
  %t4575 = alloca i64
  %t4577 = alloca i64
  %t4580 = alloca i64
  %t4582 = alloca i64
  %t4584 = alloca i64
  %t4586 = alloca i64
  %t4587 = alloca i64
  %t4591 = alloca i64
  %t4596 = alloca i64
  %t4604 = alloca i64
  %t4599 = alloca i64
  %t4606 = alloca i64
  %t4608 = alloca i64
  %t4611 = alloca i64
  %t4614 = alloca i64
  %t4616 = alloca i64
  %t4619 = alloca i64
  %t4622 = alloca i64
  %t4625 = alloca i64
  %t4626 = alloca i64
  %t4630 = alloca i64
  %t4633 = alloca i64
  %t4636 = alloca i64
  %t4638 = alloca i64
  %t4640 = alloca i64
  %t4643 = alloca i64
  %t4646 = alloca i64
  %t4649 = alloca i64
  %t4559 = alloca i64
  store i64 %a151, ptr %t4512
  store i64 %a152, ptr %t4513
  %r4514 = load i64, ptr %t4512
  store i64 %r4514, ptr %t4515
  %r4516 = load i64, ptr %t4515
  store i64 1, ptr %t4517
  %r4518 = load i64, ptr %t4517
  %r4519 = call i64 @rt_at(i64 %r4516,i64 %r4518)
  store i64 %r4519, ptr %t4520
  %r4521 = load i64, ptr %t4520
  %r4522 = call i64 @rt_peek(i64 %r4521)
  store i64 %r4522, ptr %t4523
  store i64 -2, ptr %t4524
  %r4525 = load i64, ptr %t4523
  %r4526 = load i64, ptr %t4524
  %r4527 = icmp eq i64 %r4525, %r4526
  %r4528 = zext i1 %r4527 to i64
  store i64 %r4528, ptr %t4529
  %r4530 = load i64, ptr %t4529
  %r4531 = icmp ne i64 %r4530, 0
  store i64 zeroinitializer, ptr %t4532
  br i1 %r4531, label %L4533, label %L4535
L4533:
  %r4536 = load i64, ptr %t4512
  store i64 %r4536, ptr %t4537
  %r4538 = load i64, ptr %t4537
  %r4539 = load i64, ptr %t4537
  call void @tr_vec_materialize(i64 %r4539)
  store i64 0, ptr %t4532
  br label %L4535
L4535:
  %r4540 = load i64, ptr %t4513
  store i64 %r4540, ptr %t4541
  %r4542 = load i64, ptr %t4512
  store i64 %r4542, ptr %t4543
  %r4544 = load i64, ptr %t4543
  store i64 1, ptr %t4545
  %r4546 = load i64, ptr %t4545
  %r4547 = call i64 @rt_at(i64 %r4544,i64 %r4546)
  store i64 %r4547, ptr %t4548
  %r4549 = load i64, ptr %t4548
  %r4550 = call i64 @rt_peek(i64 %r4549)
  store i64 %r4550, ptr %t4551
  %r4552 = load i64, ptr %t4541
  %r4553 = load i64, ptr %t4551
  %r4554 = icmp sgt i64 %r4552, %r4553
  %r4555 = zext i1 %r4554 to i64
  store i64 %r4555, ptr %t4556
  %r4557 = load i64, ptr %t4556
  %r4558 = icmp ne i64 %r4557, 0
  store i64 zeroinitializer, ptr %t4559
  br i1 %r4558, label %L4560, label %L4562
L4560:
  %r4563 = load i64, ptr %t4512
  store i64 %r4563, ptr %t4564
  %r4565 = load i64, ptr %t4564
  store i64 1, ptr %t4566
  %r4567 = load i64, ptr %t4566
  %r4568 = call i64 @rt_at(i64 %r4565,i64 %r4567)
  store i64 %r4568, ptr %t4569
  %r4570 = load i64, ptr %t4569
  %r4571 = call i64 @rt_peek(i64 %r4570)
  store i64 %r4571, ptr %t4572
  %r4573 = load i64, ptr %t4572
  %r4574 = load i64, ptr %t4513
  store i64 %r4574, ptr %t4575
  %r4576 = load i64, ptr %t4575
  store i64 8, ptr %t4577
  %r4578 = load i64, ptr %t4577
  %r4579 = call i64 @rt_grown_cap(i64 %r4573,i64 %r4576,i64 %r4578)
  store i64 %r4579, ptr %t4580
  %r4581 = load i64, ptr %t4580
  store i64 %r4581, ptr %t4582
  %r4583 = load i64, ptr %t4582
  store i64 %r4583, ptr %t4584
  %r4585 = call i64 @rt_max_word()
  store i64 %r4585, ptr %t4586
  store i64 8, ptr %t4587
  %r4588 = load i64, ptr %t4586
  %r4589 = load i64, ptr %t4587
  %r4590 = call i64 @rt_wquotient(i64 %r4588, i64 %r4589, i64 7)
  store i64 %r4590, ptr %t4591
  %r4592 = load i64, ptr %t4584
  %r4593 = load i64, ptr %t4591
  %r4594 = icmp sgt i64 %r4592, %r4593
  %r4595 = zext i1 %r4594 to i64
  store i64 %r4595, ptr %t4596
  %r4597 = load i64, ptr %t4596
  %r4598 = icmp ne i64 %r4597, 0
  store i64 zeroinitializer, ptr %t4599
  br i1 %r4598, label %L4600, label %L4602
L4600:
  %r4603 = call i64 @rt_sv_fail()
  store i64 %r4603, ptr %t4604
  store i64 0, ptr %t4599
  br label %L4602
L4602:
  %r4605 = load i64, ptr %t4512
  store i64 %r4605, ptr %t4606
  %r4607 = load i64, ptr %t4606
  store i64 2, ptr %t4608
  %r4609 = load i64, ptr %t4608
  %r4610 = call i64 @rt_at(i64 %r4607,i64 %r4609)
  store i64 %r4610, ptr %t4611
  %r4612 = load i64, ptr %t4611
  %r4613 = load i64, ptr %t4512
  store i64 %r4613, ptr %t4614
  %r4615 = load i64, ptr %t4614
  store i64 2, ptr %t4616
  %r4617 = load i64, ptr %t4616
  %r4618 = call i64 @rt_at(i64 %r4615,i64 %r4617)
  store i64 %r4618, ptr %t4619
  %r4620 = load i64, ptr %t4619
  %r4621 = call i64 @rt_peek(i64 %r4620)
  store i64 %r4621, ptr %t4622
  %r4623 = load i64, ptr %t4622
  %r4624 = load i64, ptr %t4582
  store i64 %r4624, ptr %t4625
  store i64 8, ptr %t4626
  %r4627 = load i64, ptr %t4625
  %r4628 = load i64, ptr %t4626
  %r4629 = call i64 @rt_mul(i64 %r4627, i64 %r4628)
  store i64 %r4629, ptr %t4630
  %r4631 = load i64, ptr %t4630
  %r4632 = call i64 @rt_resize(i64 %r4623,i64 %r4631)
  store i64 %r4632, ptr %t4633
  %r4634 = load i64, ptr %t4633
  %r4635 = call i64 @rt_poke(i64 %r4612,i64 %r4634)
  store i64 %r4635, ptr %t4636
  %r4637 = load i64, ptr %t4512
  store i64 %r4637, ptr %t4638
  %r4639 = load i64, ptr %t4638
  store i64 1, ptr %t4640
  %r4641 = load i64, ptr %t4640
  %r4642 = call i64 @rt_at(i64 %r4639,i64 %r4641)
  store i64 %r4642, ptr %t4643
  %r4644 = load i64, ptr %t4643
  %r4645 = load i64, ptr %t4582
  store i64 %r4645, ptr %t4646
  %r4647 = load i64, ptr %t4646
  %r4648 = call i64 @rt_poke(i64 %r4644,i64 %r4647)
  store i64 %r4648, ptr %t4649
  store i64 0, ptr %t4559
  br label %L4562
L4562:
  %r4650 = load i64, ptr %t4559
  ret i64 %r4650
}
define i64 @rt_vec_push(i64 %a153,i64 %a154) {
entry:
  %t4651 = alloca i64
  %t4652 = alloca i64
  %t4654 = alloca i64
  %t4657 = alloca i64
  %t4659 = alloca i64
  %t4661 = alloca i64
  %t4664 = alloca i64
  %t4666 = alloca i64
  %t4668 = alloca i64
  %t4671 = alloca i64
  %t4672 = alloca i64
  %t4676 = alloca i64
  %t4679 = alloca i64
  %t4681 = alloca i64
  %t4683 = alloca i64
  %t4686 = alloca i64
  %t4689 = alloca i64
  %t4692 = alloca i64
  %t4695 = alloca i64
  %t4698 = alloca i64
  %t4701 = alloca i64
  %t4703 = alloca i64
  %t4706 = alloca i64
  %t4707 = alloca i64
  %t4711 = alloca i64
  %t4714 = alloca i64
  %t4715 = alloca i64
  store i64 %a153, ptr %t4651
  store i64 %a154, ptr %t4652
  %r4653 = load i64, ptr %t4651
  store i64 %r4653, ptr %t4654
  %r4655 = load i64, ptr %t4654
  %r4656 = call i64 @rt_vec_obj(i64 %r4655)
  store i64 %r4656, ptr %t4657
  %r4658 = load i64, ptr %t4657
  store i64 %r4658, ptr %t4659
  %r4660 = load i64, ptr %t4659
  store i64 %r4660, ptr %t4661
  %r4662 = load i64, ptr %t4661
  %r4663 = call i64 @rt_peek(i64 %r4662)
  store i64 %r4663, ptr %t4664
  %r4665 = load i64, ptr %t4664
  store i64 %r4665, ptr %t4666
  %r4667 = load i64, ptr %t4659
  store i64 %r4667, ptr %t4668
  %r4669 = load i64, ptr %t4668
  %r4670 = load i64, ptr %t4666
  store i64 %r4670, ptr %t4671
  store i64 1, ptr %t4672
  %r4673 = load i64, ptr %t4671
  %r4674 = load i64, ptr %t4672
  %r4675 = call i64 @rt_add(i64 %r4673, i64 %r4674)
  store i64 %r4675, ptr %t4676
  %r4677 = load i64, ptr %t4676
  %r4678 = call i64 @rt_vec_room(i64 %r4669,i64 %r4677)
  store i64 %r4678, ptr %t4679
  %r4680 = load i64, ptr %t4659
  store i64 %r4680, ptr %t4681
  %r4682 = load i64, ptr %t4681
  store i64 2, ptr %t4683
  %r4684 = load i64, ptr %t4683
  %r4685 = call i64 @rt_at(i64 %r4682,i64 %r4684)
  store i64 %r4685, ptr %t4686
  %r4687 = load i64, ptr %t4686
  %r4688 = call i64 @rt_peek(i64 %r4687)
  store i64 %r4688, ptr %t4689
  %r4690 = load i64, ptr %t4689
  %r4691 = load i64, ptr %t4666
  store i64 %r4691, ptr %t4692
  %r4693 = load i64, ptr %t4692
  %r4694 = call i64 @rt_at(i64 %r4690,i64 %r4693)
  store i64 %r4694, ptr %t4695
  %r4696 = load i64, ptr %t4695
  %r4697 = load i64, ptr %t4652
  store i64 %r4697, ptr %t4698
  %r4699 = load i64, ptr %t4698
  %r4700 = call i64 @rt_poke(i64 %r4696,i64 %r4699)
  store i64 %r4700, ptr %t4701
  %r4702 = load i64, ptr %t4659
  store i64 %r4702, ptr %t4703
  %r4704 = load i64, ptr %t4703
  %r4705 = load i64, ptr %t4666
  store i64 %r4705, ptr %t4706
  store i64 1, ptr %t4707
  %r4708 = load i64, ptr %t4706
  %r4709 = load i64, ptr %t4707
  %r4710 = call i64 @rt_add(i64 %r4708, i64 %r4709)
  store i64 %r4710, ptr %t4711
  %r4712 = load i64, ptr %t4711
  %r4713 = call i64 @rt_poke(i64 %r4704,i64 %r4712)
  store i64 %r4713, ptr %t4714
  store i64 0, ptr %t4715
  %r4716 = load i64, ptr %t4715
  ret i64 %r4716
}
define i64 @rt_vec_get(i64 %a155,i64 %a156) {
entry:
  %t4717 = alloca i64
  %t4718 = alloca i64
  %t4720 = alloca i64
  %t4723 = alloca i64
  %t4728 = alloca i64
  store i64 %a155, ptr %t4717
  store i64 %a156, ptr %t4718
  %r4719 = load i64, ptr %t4717
  store i64 %r4719, ptr %t4720
  %r4721 = load i64, ptr %t4720
  %r4722 = load i64, ptr %t4718
  store i64 %r4722, ptr %t4723
  %r4724 = load i64, ptr %t4723
  %r4725 = load i64, ptr %t4720
  %r4726 = load i64, ptr %t4723
  %r4727 = call i64 @tr_vec_get_word(i64 %r4725, i64 %r4726)
  store i64 %r4727, ptr %t4728
  %r4729 = load i64, ptr %t4728
  ret i64 %r4729
}
define i64 @rt_vec_set(i64 %a157,i64 %a158,i64 %a159) {
entry:
  %t4730 = alloca i64
  %t4731 = alloca i64
  %t4732 = alloca i64
  %t4734 = alloca i64
  %t4737 = alloca i64
  %t4740 = alloca i64
  %t4746 = alloca i64
  store i64 %a157, ptr %t4730
  store i64 %a158, ptr %t4731
  store i64 %a159, ptr %t4732
  %r4733 = load i64, ptr %t4730
  store i64 %r4733, ptr %t4734
  %r4735 = load i64, ptr %t4734
  %r4736 = load i64, ptr %t4731
  store i64 %r4736, ptr %t4737
  %r4738 = load i64, ptr %t4737
  %r4739 = load i64, ptr %t4732
  store i64 %r4739, ptr %t4740
  %r4741 = load i64, ptr %t4740
  %r4742 = load i64, ptr %t4734
  %r4743 = load i64, ptr %t4737
  %r4744 = load i64, ptr %t4740
  %r4745 = call i64 @tr_vec_set_word(i64 %r4742, i64 %r4743, i64 %r4744)
  store i64 %r4745, ptr %t4746
  %r4747 = load i64, ptr %t4746
  ret i64 %r4747
}
define i64 @rt_vec_pushk(i64 %a160,i64 %a161,i64 %a162) {
entry:
  %t4748 = alloca i64
  %t4749 = alloca i64
  %t4750 = alloca i64
  %t4752 = alloca i64
  %t4755 = alloca i64
  %t4757 = alloca i64
  %t4759 = alloca i64
  %t4761 = alloca i64
  %t4764 = alloca i64
  %t4767 = alloca i64
  %t4770 = alloca i64
  %t4772 = alloca i64
  %t4775 = alloca i64
  %t4777 = alloca i64
  %t4779 = alloca i64
  %t4780 = alloca i64
  %t4784 = alloca i64
  %t4786 = alloca i64
  %t4788 = alloca i64
  %t4790 = alloca i64
  %t4792 = alloca i64
  %t4795 = alloca i64
  %t4798 = alloca i64
  %t4803 = alloca i64
  %t4811 = alloca i64
  %t4814 = alloca i64
  %t4817 = alloca i64
  %t4806 = alloca i64
  %t4819 = alloca i64
  %t4821 = alloca i64
  %t4824 = alloca i64
  %t4827 = alloca i64
  %t4830 = alloca i64
  %t4833 = alloca i64
  %t4836 = alloca i64
  %t4839 = alloca i64
  %t4841 = alloca i64
  %t4844 = alloca i64
  %t4847 = alloca i64
  %t4848 = alloca i64
  store i64 %a160, ptr %t4748
  store i64 %a161, ptr %t4749
  store i64 %a162, ptr %t4750
  %r4751 = load i64, ptr %t4748
  store i64 %r4751, ptr %t4752
  %r4753 = load i64, ptr %t4752
  %r4754 = call i64 @rt_vec_obj(i64 %r4753)
  store i64 %r4754, ptr %t4755
  %r4756 = load i64, ptr %t4755
  store i64 %r4756, ptr %t4757
  %r4758 = load i64, ptr %t4757
  store i64 %r4758, ptr %t4759
  %r4760 = load i64, ptr %t4759
  store i64 3, ptr %t4761
  %r4762 = load i64, ptr %t4761
  %r4763 = call i64 @rt_at(i64 %r4760,i64 %r4762)
  store i64 %r4763, ptr %t4764
  %r4765 = load i64, ptr %t4764
  %r4766 = load i64, ptr %t4750
  store i64 %r4766, ptr %t4767
  %r4768 = load i64, ptr %t4767
  %r4769 = call i64 @rt_poke(i64 %r4765,i64 %r4768)
  store i64 %r4769, ptr %t4770
  %r4771 = load i64, ptr %t4757
  store i64 %r4771, ptr %t4772
  %r4773 = load i64, ptr %t4772
  %r4774 = call i64 @rt_peek(i64 %r4773)
  store i64 %r4774, ptr %t4775
  %r4776 = load i64, ptr %t4775
  store i64 %r4776, ptr %t4777
  %r4778 = load i64, ptr %t4777
  store i64 %r4778, ptr %t4779
  store i64 1, ptr %t4780
  %r4781 = load i64, ptr %t4779
  %r4782 = load i64, ptr %t4780
  %r4783 = call i64 @rt_add(i64 %r4781, i64 %r4782)
  store i64 %r4783, ptr %t4784
  %r4785 = load i64, ptr %t4784
  store i64 %r4785, ptr %t4786
  %r4787 = load i64, ptr %t4786
  store i64 %r4787, ptr %t4788
  %r4789 = load i64, ptr %t4757
  store i64 %r4789, ptr %t4790
  %r4791 = load i64, ptr %t4790
  store i64 1, ptr %t4792
  %r4793 = load i64, ptr %t4792
  %r4794 = call i64 @rt_at(i64 %r4791,i64 %r4793)
  store i64 %r4794, ptr %t4795
  %r4796 = load i64, ptr %t4795
  %r4797 = call i64 @rt_peek(i64 %r4796)
  store i64 %r4797, ptr %t4798
  %r4799 = load i64, ptr %t4788
  %r4800 = load i64, ptr %t4798
  %r4801 = icmp sgt i64 %r4799, %r4800
  %r4802 = zext i1 %r4801 to i64
  store i64 %r4802, ptr %t4803
  %r4804 = load i64, ptr %t4803
  %r4805 = icmp ne i64 %r4804, 0
  store i64 zeroinitializer, ptr %t4806
  br i1 %r4805, label %L4807, label %L4809
L4807:
  %r4810 = load i64, ptr %t4757
  store i64 %r4810, ptr %t4811
  %r4812 = load i64, ptr %t4811
  %r4813 = load i64, ptr %t4786
  store i64 %r4813, ptr %t4814
  %r4815 = load i64, ptr %t4814
  %r4816 = call i64 @rt_vec_room(i64 %r4812,i64 %r4815)
  store i64 %r4816, ptr %t4817
  store i64 0, ptr %t4806
  br label %L4809
L4809:
  %r4818 = load i64, ptr %t4757
  store i64 %r4818, ptr %t4819
  %r4820 = load i64, ptr %t4819
  store i64 2, ptr %t4821
  %r4822 = load i64, ptr %t4821
  %r4823 = call i64 @rt_at(i64 %r4820,i64 %r4822)
  store i64 %r4823, ptr %t4824
  %r4825 = load i64, ptr %t4824
  %r4826 = call i64 @rt_peek(i64 %r4825)
  store i64 %r4826, ptr %t4827
  %r4828 = load i64, ptr %t4827
  %r4829 = load i64, ptr %t4777
  store i64 %r4829, ptr %t4830
  %r4831 = load i64, ptr %t4830
  %r4832 = call i64 @rt_at(i64 %r4828,i64 %r4831)
  store i64 %r4832, ptr %t4833
  %r4834 = load i64, ptr %t4833
  %r4835 = load i64, ptr %t4749
  store i64 %r4835, ptr %t4836
  %r4837 = load i64, ptr %t4836
  %r4838 = call i64 @rt_poke(i64 %r4834,i64 %r4837)
  store i64 %r4838, ptr %t4839
  %r4840 = load i64, ptr %t4757
  store i64 %r4840, ptr %t4841
  %r4842 = load i64, ptr %t4841
  %r4843 = load i64, ptr %t4786
  store i64 %r4843, ptr %t4844
  %r4845 = load i64, ptr %t4844
  %r4846 = call i64 @rt_poke(i64 %r4842,i64 %r4845)
  store i64 %r4846, ptr %t4847
  store i64 0, ptr %t4848
  %r4849 = load i64, ptr %t4848
  ret i64 %r4849
}
define i64 @rt_vec_set_own(i64 %a163,i64 %a164,i64 %a165,i64 %a166) {
entry:
  %t4850 = alloca i64
  %t4851 = alloca i64
  %t4852 = alloca i64
  %t4853 = alloca i64
  %t4855 = alloca i64
  %t4858 = alloca i64
  %t4860 = alloca i64
  %t4862 = alloca i64
  %t4865 = alloca i64
  %t4870 = alloca i64
  %t4872 = alloca i64
  %t4874 = alloca i64
  %t4876 = alloca i64
  %t4879 = alloca i64
  %t4882 = alloca i64
  %t4885 = alloca i64
  %t4887 = alloca i64
  %t4890 = alloca i64
  %t4898 = alloca i64
  %t4901 = alloca i64
  %t4904 = alloca i64
  %t4906 = alloca i64
  %t4909 = alloca i64
  %t4912 = alloca i64
  %t4915 = alloca i64
  %t4893 = alloca i64
  %t4916 = alloca i64
  store i64 %a163, ptr %t4850
  store i64 %a164, ptr %t4851
  store i64 %a165, ptr %t4852
  store i64 %a166, ptr %t4853
  %r4854 = load i64, ptr %t4850
  store i64 %r4854, ptr %t4855
  %r4856 = load i64, ptr %t4855
  %r4857 = call i64 @rt_vec_obj(i64 %r4856)
  store i64 %r4857, ptr %t4858
  %r4859 = load i64, ptr %t4858
  store i64 %r4859, ptr %t4860
  %r4861 = load i64, ptr %t4860
  store i64 %r4861, ptr %t4862
  %r4863 = load i64, ptr %t4862
  %r4864 = load i64, ptr %t4851
  store i64 %r4864, ptr %t4865
  %r4866 = load i64, ptr %t4865
  %r4867 = load i64, ptr %t4862
  %r4868 = load i64, ptr %t4865
  %r4869 = call i64 @tr_vec_place(i64 %r4867, i64 %r4868)
  store i64 %r4869, ptr %t4870
  %r4871 = load i64, ptr %t4870
  store i64 %r4871, ptr %t4872
  %r4873 = load i64, ptr %t4860
  store i64 %r4873, ptr %t4874
  %r4875 = load i64, ptr %t4874
  store i64 3, ptr %t4876
  %r4877 = load i64, ptr %t4876
  %r4878 = call i64 @rt_at(i64 %r4875,i64 %r4877)
  store i64 %r4878, ptr %t4879
  %r4880 = load i64, ptr %t4879
  %r4881 = load i64, ptr %t4853
  store i64 %r4881, ptr %t4882
  %r4883 = load i64, ptr %t4882
  %r4884 = call i64 @rt_poke(i64 %r4880,i64 %r4883)
  store i64 %r4884, ptr %t4885
  %r4886 = load i64, ptr %t4853
  store i64 %r4886, ptr %t4887
  %r4888 = load i64, ptr %t4887
  %r4889 = call i64 @rt_plain(i64 %r4888)
  store i64 %r4889, ptr %t4890
  %r4891 = load i64, ptr %t4890
  %r4892 = icmp ne i64 %r4891, 0
  store i64 zeroinitializer, ptr %t4893
  br i1 %r4892, label %L4894, label %L4895
L4894:
  %r4897 = load i64, ptr %t4872
  store i64 %r4897, ptr %t4898
  %r4899 = load i64, ptr %t4898
  %r4900 = load i64, ptr %t4852
  store i64 %r4900, ptr %t4901
  %r4902 = load i64, ptr %t4901
  %r4903 = call i64 @rt_poke(i64 %r4899,i64 %r4902)
  store i64 %r4903, ptr %t4904
  store i64 0, ptr %t4893
  br label %L4896
L4895:
  %r4905 = load i64, ptr %t4872
  store i64 %r4905, ptr %t4906
  %r4907 = load i64, ptr %t4906
  %r4908 = load i64, ptr %t4852
  store i64 %r4908, ptr %t4909
  %r4910 = load i64, ptr %t4909
  %r4911 = load i64, ptr %t4853
  store i64 %r4911, ptr %t4912
  %r4913 = load i64, ptr %t4912
  %r4914 = call i64 @rt_vec_replace(i64 %r4907,i64 %r4910,i64 %r4913)
  store i64 %r4914, ptr %t4915
  store i64 0, ptr %t4893
  br label %L4896
L4896:
  store i64 0, ptr %t4916
  %r4917 = load i64, ptr %t4916
  ret i64 %r4917
}
define i64 @rt_vec_replace(i64 %a167,i64 %a168,i64 %a169) {
entry:
  %t4918 = alloca i64
  %t4919 = alloca i64
  %t4920 = alloca i64
  %t4922 = alloca i64
  %t4925 = alloca i64
  %t4927 = alloca i64
  %t4929 = alloca i64
  %t4932 = alloca i64
  %t4935 = alloca i64
  %t4937 = alloca i64
  %t4940 = alloca i64
  %t4943 = alloca i64
  store i64 %a167, ptr %t4918
  store i64 %a168, ptr %t4919
  store i64 %a169, ptr %t4920
  %r4921 = load i64, ptr %t4918
  store i64 %r4921, ptr %t4922
  %r4923 = load i64, ptr %t4922
  %r4924 = call i64 @rt_peek(i64 %r4923)
  store i64 %r4924, ptr %t4925
  %r4926 = load i64, ptr %t4925
  store i64 %r4926, ptr %t4927
  %r4928 = load i64, ptr %t4918
  store i64 %r4928, ptr %t4929
  %r4930 = load i64, ptr %t4929
  %r4931 = load i64, ptr %t4919
  store i64 %r4931, ptr %t4932
  %r4933 = load i64, ptr %t4932
  %r4934 = call i64 @rt_poke(i64 %r4930,i64 %r4933)
  store i64 %r4934, ptr %t4935
  %r4936 = load i64, ptr %t4920
  store i64 %r4936, ptr %t4937
  %r4938 = load i64, ptr %t4937
  %r4939 = load i64, ptr %t4927
  store i64 %r4939, ptr %t4940
  %r4941 = load i64, ptr %t4940
  %r4942 = call i64 @rt_vec_drop_elem(i64 %r4938,i64 %r4941)
  store i64 %r4942, ptr %t4943
  ret i64 0
}
define i64 @rt_vec_repeat(i64 %a170,i64 %a171,i64 %a172,i64 %a173) {
entry:
  %t4944 = alloca i64
  %t4945 = alloca i64
  %t4946 = alloca i64
  %t4947 = alloca i64
  %t4949 = alloca i64
  %t4950 = alloca i64
  %t4955 = alloca i64
  %t4963 = alloca i64
  %t4966 = alloca i64
  %t4969 = alloca i64
  %t4970 = alloca i64
  %t4958 = alloca i64
  %t4974 = alloca i64
  %t4977 = alloca i64
  %t4985 = alloca i64
  %t4988 = alloca i64
  %t4990 = alloca i64
  %t4992 = alloca i64
  %t4995 = alloca i64
  %t4997 = alloca i64
  %t4999 = alloca i64
  %t5001 = alloca i64
  %t5002 = alloca i64
  %t5006 = alloca i64
  %t5008 = alloca i64
  %t5012 = alloca i64
  %t5017 = alloca i64
  %t5025 = alloca i64
  %t5020 = alloca i64
  %t5027 = alloca i64
  %t5029 = alloca i64
  %t5033 = alloca i64
  %t5035 = alloca i64
  %t5037 = alloca i64
  %t5038 = alloca i64
  %t5043 = alloca i64
  %t5045 = alloca i64
  %t5051 = alloca i64
  %t5053 = alloca i64
  %t5056 = alloca i64
  %t5059 = alloca i64
  %t5060 = alloca i64
  %t5065 = alloca i64
  %t5068 = alloca i64
  %t5074 = alloca i64
  %t5075 = alloca i64
  %t5080 = alloca i64
  %t5083 = alloca i64
  %t5089 = alloca i64
  %t5090 = alloca i64
  %t5095 = alloca i64
  %t5104 = alloca i64
  %t5106 = alloca i64
  %t5109 = alloca i64
  %t5111 = alloca i64
  %t5114 = alloca i64
  %t5116 = alloca i64
  %t5118 = alloca i64
  %t5121 = alloca i64
  %t5124 = alloca i64
  %t5127 = alloca i64
  %t5129 = alloca i64
  %t5131 = alloca i64
  %t5134 = alloca i64
  %t5137 = alloca i64
  %t5140 = alloca i64
  %t5142 = alloca i64
  %t5145 = alloca i64
  %t5148 = alloca i64
  %t5149 = alloca i64
  %t5099 = alloca i64
  %t5153 = alloca i64
  %t5156 = alloca i64
  %t5159 = alloca i64
  %t5161 = alloca i64
  %t5163 = alloca i64
  %t5166 = alloca i64
  %t5169 = alloca i64
  %t5172 = alloca i64
  %t5174 = alloca i64
  %t5176 = alloca i64
  %t5179 = alloca i64
  %t5182 = alloca i64
  %t5185 = alloca i64
  %t5188 = alloca i64
  %t5190 = alloca i64
  %t5192 = alloca i64
  %t5195 = alloca i64
  %t5198 = alloca i64
  %t5199 = alloca i64
  %t5201 = alloca i64
  %t5206 = alloca i64
  %t5208 = alloca i64
  %t5213 = alloca i64
  %t5217 = alloca i64
  %t5219 = alloca i64
  %t5221 = alloca i64
  %t5223 = alloca i64
  %t5225 = alloca i64
  %t5229 = alloca i64
  %t5234 = alloca i64
  %t5242 = alloca i64
  %t5244 = alloca i64
  %t5248 = alloca i64
  %t5237 = alloca i64
  %t5251 = alloca i64
  %t5254 = alloca i64
  %t5257 = alloca i64
  %t5260 = alloca i64
  %t5263 = alloca i64
  %t5264 = alloca i64
  %t5268 = alloca i64
  %t5274 = alloca i64
  %t5276 = alloca i64
  %t5280 = alloca i64
  %t5283 = alloca i64
  %t5286 = alloca i64
  %t5289 = alloca i64
  %t5290 = alloca i64
  %t4980 = alloca i64
  %t5294 = alloca i64
  %t5297 = alloca i64
  %t5300 = alloca i64
  %t5303 = alloca i64
  %t5304 = alloca i64
  %t5306 = alloca i64
  %t5311 = alloca i64
  %t5313 = alloca i64
  %t5318 = alloca i64
  %t5322 = alloca i64
  %t5325 = alloca i64
  %t5328 = alloca i64
  %t5331 = alloca i64
  %t5334 = alloca i64
  %t5335 = alloca i64
  %t5339 = alloca i64
  %t5341 = alloca i64
  store i64 %a170, ptr %t4944
  store i64 %a171, ptr %t4945
  store i64 %a172, ptr %t4946
  store i64 %a173, ptr %t4947
  %r4948 = load i64, ptr %t4947
  store i64 %r4948, ptr %t4949
  store i64 0, ptr %t4950
  %r4951 = load i64, ptr %t4949
  %r4952 = load i64, ptr %t4950
  %r4953 = icmp sle i64 %r4951, %r4952
  %r4954 = zext i1 %r4953 to i64
  store i64 %r4954, ptr %t4955
  %r4956 = load i64, ptr %t4955
  %r4957 = icmp ne i64 %r4956, 0
  store i64 zeroinitializer, ptr %t4958
  br i1 %r4957, label %L4959, label %L4961
L4959:
  %r4962 = load i64, ptr %t4946
  store i64 %r4962, ptr %t4963
  %r4964 = load i64, ptr %t4963
  %r4965 = load i64, ptr %t4945
  store i64 %r4965, ptr %t4966
  %r4967 = load i64, ptr %t4966
  %r4968 = call i64 @rt_vec_drop_elem(i64 %r4964,i64 %r4967)
  store i64 %r4968, ptr %t4969
  store i64 0, ptr %t4970
  %r4971 = load i64, ptr %t4970
  ret i64 %r4971
L4972:
  store i64 0, ptr %t4958
  br label %L4961
L4961:
  %r4973 = load i64, ptr %t4946
  store i64 %r4973, ptr %t4974
  %r4975 = load i64, ptr %t4974
  %r4976 = call i64 @rt_plain(i64 %r4975)
  store i64 %r4976, ptr %t4977
  %r4978 = load i64, ptr %t4977
  %r4979 = icmp ne i64 %r4978, 0
  store i64 zeroinitializer, ptr %t4980
  br i1 %r4979, label %L4981, label %L4983
L4981:
  %r4984 = load i64, ptr %t4944
  store i64 %r4984, ptr %t4985
  %r4986 = load i64, ptr %t4985
  %r4987 = call i64 @rt_vec_obj(i64 %r4986)
  store i64 %r4987, ptr %t4988
  %r4989 = load i64, ptr %t4988
  store i64 %r4989, ptr %t4990
  %r4991 = load i64, ptr %t4990
  store i64 %r4991, ptr %t4992
  %r4993 = load i64, ptr %t4992
  %r4994 = call i64 @rt_peek(i64 %r4993)
  store i64 %r4994, ptr %t4995
  %r4996 = load i64, ptr %t4995
  store i64 %r4996, ptr %t4997
  %r4998 = load i64, ptr %t4947
  store i64 %r4998, ptr %t4999
  %r5000 = call i64 @rt_max_word()
  store i64 %r5000, ptr %t5001
  store i64 8, ptr %t5002
  %r5003 = load i64, ptr %t5001
  %r5004 = load i64, ptr %t5002
  %r5005 = call i64 @rt_wquotient(i64 %r5003, i64 %r5004, i64 7)
  store i64 %r5005, ptr %t5006
  %r5007 = load i64, ptr %t4997
  store i64 %r5007, ptr %t5008
  %r5009 = load i64, ptr %t5006
  %r5010 = load i64, ptr %t5008
  %r5011 = call i64 @rt_sub(i64 %r5009, i64 %r5010)
  store i64 %r5011, ptr %t5012
  %r5013 = load i64, ptr %t4999
  %r5014 = load i64, ptr %t5012
  %r5015 = icmp sgt i64 %r5013, %r5014
  %r5016 = zext i1 %r5015 to i64
  store i64 %r5016, ptr %t5017
  %r5018 = load i64, ptr %t5017
  %r5019 = icmp ne i64 %r5018, 0
  store i64 zeroinitializer, ptr %t5020
  br i1 %r5019, label %L5021, label %L5023
L5021:
  %r5024 = call i64 @rt_sv_fail()
  store i64 %r5024, ptr %t5025
  store i64 0, ptr %t5020
  br label %L5023
L5023:
  %r5026 = load i64, ptr %t4997
  store i64 %r5026, ptr %t5027
  %r5028 = load i64, ptr %t4947
  store i64 %r5028, ptr %t5029
  %r5030 = load i64, ptr %t5027
  %r5031 = load i64, ptr %t5029
  %r5032 = call i64 @rt_add(i64 %r5030, i64 %r5031)
  store i64 %r5032, ptr %t5033
  %r5034 = load i64, ptr %t5033
  store i64 %r5034, ptr %t5035
  %r5036 = load i64, ptr %t4997
  store i64 %r5036, ptr %t5037
  store i64 0, ptr %t5038
  %r5039 = load i64, ptr %t5037
  %r5040 = load i64, ptr %t5038
  %r5041 = icmp eq i64 %r5039, %r5040
  %r5042 = zext i1 %r5041 to i64
  store i64 %r5042, ptr %t5043
  %r5044 = load i64, ptr %t5043
  store i64 %r5044, ptr %t5045
  %r5046 = load i64, ptr %t5045
  %r5047 = icmp ne i64 %r5046, 0
  br i1 %r5047, label %L5048, label %L5049
L5048:
  %r5050 = load i64, ptr %t4990
  store i64 %r5050, ptr %t5051
  %r5052 = load i64, ptr %t5051
  store i64 1, ptr %t5053
  %r5054 = load i64, ptr %t5053
  %r5055 = call i64 @rt_at(i64 %r5052,i64 %r5054)
  store i64 %r5055, ptr %t5056
  %r5057 = load i64, ptr %t5056
  %r5058 = call i64 @rt_peek(i64 %r5057)
  store i64 %r5058, ptr %t5059
  store i64 0, ptr %t5060
  %r5061 = load i64, ptr %t5059
  %r5062 = load i64, ptr %t5060
  %r5063 = icmp eq i64 %r5061, %r5062
  %r5064 = zext i1 %r5063 to i64
  store i64 %r5064, ptr %t5065
  %r5066 = load i64, ptr %t5065
  store i64 %r5066, ptr %t5045
  br label %L5049
L5049:
  %r5067 = load i64, ptr %t5045
  store i64 %r5067, ptr %t5068
  %r5069 = load i64, ptr %t5068
  %r5070 = icmp ne i64 %r5069, 0
  br i1 %r5070, label %L5071, label %L5072
L5071:
  %r5073 = load i64, ptr %t4947
  store i64 %r5073, ptr %t5074
  store i64 256, ptr %t5075
  %r5076 = load i64, ptr %t5074
  %r5077 = load i64, ptr %t5075
  %r5078 = icmp sge i64 %r5076, %r5077
  %r5079 = zext i1 %r5078 to i64
  store i64 %r5079, ptr %t5080
  %r5081 = load i64, ptr %t5080
  store i64 %r5081, ptr %t5068
  br label %L5072
L5072:
  %r5082 = load i64, ptr %t5068
  store i64 %r5082, ptr %t5083
  %r5084 = load i64, ptr %t5083
  %r5085 = icmp ne i64 %r5084, 0
  br i1 %r5085, label %L5086, label %L5087
L5086:
  %r5088 = load i64, ptr %t4947
  store i64 %r5088, ptr %t5089
  store i64 4096, ptr %t5090
  %r5091 = load i64, ptr %t5089
  %r5092 = load i64, ptr %t5090
  %r5093 = icmp sle i64 %r5091, %r5092
  %r5094 = zext i1 %r5093 to i64
  store i64 %r5094, ptr %t5095
  %r5096 = load i64, ptr %t5095
  store i64 %r5096, ptr %t5083
  br label %L5087
L5087:
  %r5097 = load i64, ptr %t5083
  %r5098 = icmp ne i64 %r5097, 0
  store i64 zeroinitializer, ptr %t5099
  br i1 %r5098, label %L5100, label %L5102
L5100:
  %r5103 = load i64, ptr %t4990
  store i64 %r5103, ptr %t5104
  %r5105 = load i64, ptr %t5104
  store i64 1, ptr %t5106
  %r5107 = load i64, ptr %t5106
  %r5108 = call i64 @rt_at(i64 %r5105,i64 %r5107)
  store i64 %r5108, ptr %t5109
  %r5110 = load i64, ptr %t5109
  store i64 -2, ptr %t5111
  %r5112 = load i64, ptr %t5111
  %r5113 = call i64 @rt_poke(i64 %r5110,i64 %r5112)
  store i64 %r5113, ptr %t5114
  %r5115 = load i64, ptr %t4990
  store i64 %r5115, ptr %t5116
  %r5117 = load i64, ptr %t5116
  store i64 2, ptr %t5118
  %r5119 = load i64, ptr %t5118
  %r5120 = call i64 @rt_at(i64 %r5117,i64 %r5119)
  store i64 %r5120, ptr %t5121
  %r5122 = load i64, ptr %t5121
  %r5123 = load i64, ptr %t4945
  store i64 %r5123, ptr %t5124
  %r5125 = load i64, ptr %t5124
  %r5126 = call i64 @rt_poke(i64 %r5122,i64 %r5125)
  store i64 %r5126, ptr %t5127
  %r5128 = load i64, ptr %t4990
  store i64 %r5128, ptr %t5129
  %r5130 = load i64, ptr %t5129
  store i64 3, ptr %t5131
  %r5132 = load i64, ptr %t5131
  %r5133 = call i64 @rt_at(i64 %r5130,i64 %r5132)
  store i64 %r5133, ptr %t5134
  %r5135 = load i64, ptr %t5134
  %r5136 = load i64, ptr %t4946
  store i64 %r5136, ptr %t5137
  %r5138 = load i64, ptr %t5137
  %r5139 = call i64 @rt_poke(i64 %r5135,i64 %r5138)
  store i64 %r5139, ptr %t5140
  %r5141 = load i64, ptr %t4990
  store i64 %r5141, ptr %t5142
  %r5143 = load i64, ptr %t5142
  %r5144 = load i64, ptr %t4947
  store i64 %r5144, ptr %t5145
  %r5146 = load i64, ptr %t5145
  %r5147 = call i64 @rt_poke(i64 %r5143,i64 %r5146)
  store i64 %r5147, ptr %t5148
  store i64 0, ptr %t5149
  %r5150 = load i64, ptr %t5149
  ret i64 %r5150
L5151:
  store i64 0, ptr %t5099
  br label %L5102
L5102:
  %r5152 = load i64, ptr %t4990
  store i64 %r5152, ptr %t5153
  %r5154 = load i64, ptr %t5153
  %r5155 = load i64, ptr %t5035
  store i64 %r5155, ptr %t5156
  %r5157 = load i64, ptr %t5156
  %r5158 = call i64 @rt_vec_room(i64 %r5154,i64 %r5157)
  store i64 %r5158, ptr %t5159
  %r5160 = load i64, ptr %t4990
  store i64 %r5160, ptr %t5161
  %r5162 = load i64, ptr %t5161
  store i64 3, ptr %t5163
  %r5164 = load i64, ptr %t5163
  %r5165 = call i64 @rt_at(i64 %r5162,i64 %r5164)
  store i64 %r5165, ptr %t5166
  %r5167 = load i64, ptr %t5166
  %r5168 = load i64, ptr %t4946
  store i64 %r5168, ptr %t5169
  %r5170 = load i64, ptr %t5169
  %r5171 = call i64 @rt_poke(i64 %r5167,i64 %r5170)
  store i64 %r5171, ptr %t5172
  %r5173 = load i64, ptr %t4990
  store i64 %r5173, ptr %t5174
  %r5175 = load i64, ptr %t5174
  store i64 2, ptr %t5176
  %r5177 = load i64, ptr %t5176
  %r5178 = call i64 @rt_at(i64 %r5175,i64 %r5177)
  store i64 %r5178, ptr %t5179
  %r5180 = load i64, ptr %t5179
  %r5181 = call i64 @rt_peek(i64 %r5180)
  store i64 %r5181, ptr %t5182
  %r5183 = load i64, ptr %t5182
  %r5184 = load i64, ptr %t4997
  store i64 %r5184, ptr %t5185
  %r5186 = load i64, ptr %t5185
  %r5187 = call i64 @rt_at(i64 %r5183,i64 %r5186)
  store i64 %r5187, ptr %t5188
  %r5189 = load i64, ptr %t5188
  store i64 %r5189, ptr %t5190
  %r5191 = load i64, ptr %t5190
  store i64 %r5191, ptr %t5192
  %r5193 = load i64, ptr %t5192
  %r5194 = load i64, ptr %t4945
  store i64 %r5194, ptr %t5195
  %r5196 = load i64, ptr %t5195
  %r5197 = call i64 @rt_poke(i64 %r5193,i64 %r5196)
  store i64 %r5197, ptr %t5198
  store i64 1, ptr %t5199
  %r5200 = load i64, ptr %t5199
  store i64 %r5200, ptr %t5201
  br label %L5202
L5202:
  %r5205 = load i64, ptr %t5201
  store i64 %r5205, ptr %t5206
  %r5207 = load i64, ptr %t4947
  store i64 %r5207, ptr %t5208
  %r5209 = load i64, ptr %t5206
  %r5210 = load i64, ptr %t5208
  %r5211 = icmp slt i64 %r5209, %r5210
  %r5212 = zext i1 %r5211 to i64
  store i64 %r5212, ptr %t5213
  %r5214 = load i64, ptr %t5213
  %r5215 = icmp ne i64 %r5214, 0
  br i1 %r5215, label %L5203, label %L5204
L5203:
  %r5216 = load i64, ptr %t5201
  store i64 %r5216, ptr %t5217
  %r5218 = load i64, ptr %t5217
  store i64 %r5218, ptr %t5219
  %r5220 = load i64, ptr %t5219
  store i64 %r5220, ptr %t5221
  %r5222 = load i64, ptr %t4947
  store i64 %r5222, ptr %t5223
  %r5224 = load i64, ptr %t5201
  store i64 %r5224, ptr %t5225
  %r5226 = load i64, ptr %t5223
  %r5227 = load i64, ptr %t5225
  %r5228 = call i64 @rt_sub(i64 %r5226, i64 %r5227)
  store i64 %r5228, ptr %t5229
  %r5230 = load i64, ptr %t5221
  %r5231 = load i64, ptr %t5229
  %r5232 = icmp sgt i64 %r5230, %r5231
  %r5233 = zext i1 %r5232 to i64
  store i64 %r5233, ptr %t5234
  %r5235 = load i64, ptr %t5234
  %r5236 = icmp ne i64 %r5235, 0
  store i64 zeroinitializer, ptr %t5237
  br i1 %r5236, label %L5238, label %L5240
L5238:
  %r5241 = load i64, ptr %t4947
  store i64 %r5241, ptr %t5242
  %r5243 = load i64, ptr %t5201
  store i64 %r5243, ptr %t5244
  %r5245 = load i64, ptr %t5242
  %r5246 = load i64, ptr %t5244
  %r5247 = call i64 @rt_sub(i64 %r5245, i64 %r5246)
  store i64 %r5247, ptr %t5248
  %r5249 = load i64, ptr %t5248
  store i64 %r5249, ptr %t5219
  store i64 0, ptr %t5237
  br label %L5240
L5240:
  %r5250 = load i64, ptr %t5190
  store i64 %r5250, ptr %t5251
  %r5252 = load i64, ptr %t5251
  %r5253 = load i64, ptr %t5201
  store i64 %r5253, ptr %t5254
  %r5255 = load i64, ptr %t5254
  %r5256 = call i64 @rt_at(i64 %r5252,i64 %r5255)
  store i64 %r5256, ptr %t5257
  %r5258 = load i64, ptr %t5257
  %r5259 = load i64, ptr %t5190
  store i64 %r5259, ptr %t5260
  %r5261 = load i64, ptr %t5260
  %r5262 = load i64, ptr %t5219
  store i64 %r5262, ptr %t5263
  store i64 8, ptr %t5264
  %r5265 = load i64, ptr %t5263
  %r5266 = load i64, ptr %t5264
  %r5267 = call i64 @rt_mul(i64 %r5265, i64 %r5266)
  store i64 %r5267, ptr %t5268
  %r5269 = load i64, ptr %t5268
  %r5270 = load i64, ptr %t5257
  %r5271 = load i64, ptr %t5260
  %r5272 = load i64, ptr %t5268
  %r5273 = call i64 @memcpy(i64 %r5270, i64 %r5271, i64 %r5272)
  store i64 %r5273, ptr %t5274
  %r5275 = load i64, ptr %t5219
  store i64 %r5275, ptr %t5276
  %r5277 = load i64, ptr %t5201
  %r5278 = load i64, ptr %t5276
  %r5279 = call i64 @rt_add(i64 %r5277, i64 %r5278)
  store i64 %r5279, ptr %t5280
  %r5281 = load i64, ptr %t5280
  store i64 %r5281, ptr %t5201
  br label %L5202
L5204:
  %r5282 = load i64, ptr %t4990
  store i64 %r5282, ptr %t5283
  %r5284 = load i64, ptr %t5283
  %r5285 = load i64, ptr %t5035
  store i64 %r5285, ptr %t5286
  %r5287 = load i64, ptr %t5286
  %r5288 = call i64 @rt_poke(i64 %r5284,i64 %r5287)
  store i64 %r5288, ptr %t5289
  store i64 0, ptr %t5290
  %r5291 = load i64, ptr %t5290
  ret i64 %r5291
L5292:
  store i64 0, ptr %t4980
  br label %L4983
L4983:
  %r5293 = load i64, ptr %t4944
  store i64 %r5293, ptr %t5294
  %r5295 = load i64, ptr %t5294
  %r5296 = load i64, ptr %t4945
  store i64 %r5296, ptr %t5297
  %r5298 = load i64, ptr %t5297
  %r5299 = load i64, ptr %t4946
  store i64 %r5299, ptr %t5300
  %r5301 = load i64, ptr %t5300
  %r5302 = call i64 @rt_vec_pushk(i64 %r5295,i64 %r5298,i64 %r5301)
  store i64 %r5302, ptr %t5303
  store i64 1, ptr %t5304
  %r5305 = load i64, ptr %t5304
  store i64 %r5305, ptr %t5306
  br label %L5307
L5307:
  %r5310 = load i64, ptr %t5306
  store i64 %r5310, ptr %t5311
  %r5312 = load i64, ptr %t4947
  store i64 %r5312, ptr %t5313
  %r5314 = load i64, ptr %t5311
  %r5315 = load i64, ptr %t5313
  %r5316 = icmp slt i64 %r5314, %r5315
  %r5317 = zext i1 %r5316 to i64
  store i64 %r5317, ptr %t5318
  %r5319 = load i64, ptr %t5318
  %r5320 = icmp ne i64 %r5319, 0
  br i1 %r5320, label %L5308, label %L5309
L5308:
  %r5321 = load i64, ptr %t4944
  store i64 %r5321, ptr %t5322
  %r5323 = load i64, ptr %t5322
  %r5324 = load i64, ptr %t4946
  store i64 %r5324, ptr %t5325
  %r5326 = load i64, ptr %t5325
  %r5327 = load i64, ptr %t4945
  store i64 %r5327, ptr %t5328
  %r5329 = load i64, ptr %t5328
  %r5330 = call i64 @rt_vec_copy_elem(i64 %r5326,i64 %r5329)
  store i64 %r5330, ptr %t5331
  %r5332 = load i64, ptr %t5331
  %r5333 = call i64 @rt_vec_push(i64 %r5323,i64 %r5332)
  store i64 %r5333, ptr %t5334
  store i64 1, ptr %t5335
  %r5336 = load i64, ptr %t5306
  %r5337 = load i64, ptr %t5335
  %r5338 = call i64 @rt_add(i64 %r5336, i64 %r5337)
  store i64 %r5338, ptr %t5339
  %r5340 = load i64, ptr %t5339
  store i64 %r5340, ptr %t5306
  br label %L5307
L5309:
  store i64 0, ptr %t5341
  %r5342 = load i64, ptr %t5341
  ret i64 %r5342
}
define i64 @rt_vec_equal(i64 %a174,i64 %a175) {
entry:
  %t5343 = alloca i64
  %t5344 = alloca i64
  %t5346 = alloca i64
  %t5349 = alloca i64
  %t5351 = alloca i64
  %t5353 = alloca i64
  %t5356 = alloca i64
  %t5358 = alloca i64
  %t5360 = alloca i64
  %t5363 = alloca i64
  %t5365 = alloca i64
  %t5367 = alloca i64
  %t5369 = alloca i64
  %t5372 = alloca i64
  %t5377 = alloca i64
  %t5384 = alloca i64
  %t5380 = alloca i64
  %t5388 = alloca i64
  %t5389 = alloca i64
  %t5394 = alloca i64
  %t5401 = alloca i64
  %t5397 = alloca i64
  %t5405 = alloca i64
  %t5407 = alloca i64
  %t5410 = alloca i64
  %t5413 = alloca i64
  %t5415 = alloca i64
  %t5417 = alloca i64
  %t5419 = alloca i64
  %t5422 = alloca i64
  %t5425 = alloca i64
  %t5427 = alloca i64
  %t5429 = alloca i64
  %t5431 = alloca i64
  %t5434 = alloca i64
  %t5437 = alloca i64
  %t5439 = alloca i64
  %t5441 = alloca i64
  %t5444 = alloca i64
  %t5452 = alloca i64
  %t5454 = alloca i64
  %t5457 = alloca i64
  %t5460 = alloca i64
  %t5461 = alloca i64
  %t5466 = alloca i64
  %t5468 = alloca i64
  %t5470 = alloca i64
  %t5472 = alloca i64
  %t5475 = alloca i64
  %t5478 = alloca i64
  %t5479 = alloca i64
  %t5484 = alloca i64
  %t5486 = alloca i64
  %t5488 = alloca i64
  %t5496 = alloca i64
  %t5504 = alloca i64
  %t5506 = alloca i64
  %t5511 = alloca i64
  %t5518 = alloca i64
  %t5520 = alloca i64
  %t5514 = alloca i64
  %t5499 = alloca i64
  %t5525 = alloca i64
  %t5528 = alloca i64
  %t5531 = alloca i64
  %t5537 = alloca i64
  %t5491 = alloca i64
  %t5541 = alloca i64
  %t5549 = alloca i64
  %t5552 = alloca i64
  %t5555 = alloca i64
  %t5561 = alloca i64
  %t5544 = alloca i64
  %t5565 = alloca i64
  %t5568 = alloca i64
  %t5571 = alloca i64
  %t5572 = alloca i64
  %t5576 = alloca i64
  %t5583 = alloca i64
  %t5584 = alloca i64
  %t5589 = alloca i64
  %t5596 = alloca i64
  %t5592 = alloca i64
  %t5599 = alloca i64
  %t5447 = alloca i64
  %t5602 = alloca i64
  %t5604 = alloca i64
  %t5609 = alloca i64
  %t5611 = alloca i64
  %t5616 = alloca i64
  %t5620 = alloca i64
  %t5623 = alloca i64
  %t5626 = alloca i64
  %t5629 = alloca i64
  %t5631 = alloca i64
  %t5633 = alloca i64
  %t5636 = alloca i64
  %t5639 = alloca i64
  %t5642 = alloca i64
  %t5644 = alloca i64
  %t5646 = alloca i64
  %t5647 = alloca i64
  %t5652 = alloca i64
  %t5660 = alloca i64
  %t5663 = alloca i64
  %t5666 = alloca i64
  %t5667 = alloca i64
  %t5672 = alloca i64
  %t5679 = alloca i64
  %t5675 = alloca i64
  %t5684 = alloca i64
  %t5686 = alloca i64
  %t5691 = alloca i64
  %t5698 = alloca i64
  %t5694 = alloca i64
  %t5655 = alloca i64
  %t5702 = alloca i64
  %t5706 = alloca i64
  %t5708 = alloca i64
  store i64 %a174, ptr %t5343
  store i64 %a175, ptr %t5344
  %r5345 = load i64, ptr %t5343
  store i64 %r5345, ptr %t5346
  %r5347 = load i64, ptr %t5346
  %r5348 = call i64 @rt_vec_obj(i64 %r5347)
  store i64 %r5348, ptr %t5349
  %r5350 = load i64, ptr %t5349
  store i64 %r5350, ptr %t5351
  %r5352 = load i64, ptr %t5344
  store i64 %r5352, ptr %t5353
  %r5354 = load i64, ptr %t5353
  %r5355 = call i64 @rt_vec_obj(i64 %r5354)
  store i64 %r5355, ptr %t5356
  %r5357 = load i64, ptr %t5356
  store i64 %r5357, ptr %t5358
  %r5359 = load i64, ptr %t5351
  store i64 %r5359, ptr %t5360
  %r5361 = load i64, ptr %t5360
  %r5362 = call i64 @rt_peek(i64 %r5361)
  store i64 %r5362, ptr %t5363
  %r5364 = load i64, ptr %t5363
  store i64 %r5364, ptr %t5365
  %r5366 = load i64, ptr %t5365
  store i64 %r5366, ptr %t5367
  %r5368 = load i64, ptr %t5358
  store i64 %r5368, ptr %t5369
  %r5370 = load i64, ptr %t5369
  %r5371 = call i64 @rt_peek(i64 %r5370)
  store i64 %r5371, ptr %t5372
  %r5373 = load i64, ptr %t5367
  %r5374 = load i64, ptr %t5372
  %r5375 = icmp ne i64 %r5373, %r5374
  %r5376 = zext i1 %r5375 to i64
  store i64 %r5376, ptr %t5377
  %r5378 = load i64, ptr %t5377
  %r5379 = icmp ne i64 %r5378, 0
  store i64 zeroinitializer, ptr %t5380
  br i1 %r5379, label %L5381, label %L5383
L5381:
  store i64 0, ptr %t5384
  %r5385 = load i64, ptr %t5384
  ret i64 %r5385
L5386:
  store i64 0, ptr %t5380
  br label %L5383
L5383:
  %r5387 = load i64, ptr %t5365
  store i64 %r5387, ptr %t5388
  store i64 0, ptr %t5389
  %r5390 = load i64, ptr %t5388
  %r5391 = load i64, ptr %t5389
  %r5392 = icmp eq i64 %r5390, %r5391
  %r5393 = zext i1 %r5392 to i64
  store i64 %r5393, ptr %t5394
  %r5395 = load i64, ptr %t5394
  %r5396 = icmp ne i64 %r5395, 0
  store i64 zeroinitializer, ptr %t5397
  br i1 %r5396, label %L5398, label %L5400
L5398:
  store i64 1, ptr %t5401
  %r5402 = load i64, ptr %t5401
  ret i64 %r5402
L5403:
  store i64 0, ptr %t5397
  br label %L5400
L5400:
  %r5404 = load i64, ptr %t5351
  store i64 %r5404, ptr %t5405
  %r5406 = load i64, ptr %t5405
  store i64 3, ptr %t5407
  %r5408 = load i64, ptr %t5407
  %r5409 = call i64 @rt_at(i64 %r5406,i64 %r5408)
  store i64 %r5409, ptr %t5410
  %r5411 = load i64, ptr %t5410
  %r5412 = call i64 @rt_peek(i64 %r5411)
  store i64 %r5412, ptr %t5413
  %r5414 = load i64, ptr %t5413
  store i64 %r5414, ptr %t5415
  %r5416 = load i64, ptr %t5351
  store i64 %r5416, ptr %t5417
  %r5418 = load i64, ptr %t5417
  store i64 2, ptr %t5419
  %r5420 = load i64, ptr %t5419
  %r5421 = call i64 @rt_at(i64 %r5418,i64 %r5420)
  store i64 %r5421, ptr %t5422
  %r5423 = load i64, ptr %t5422
  %r5424 = call i64 @rt_peek(i64 %r5423)
  store i64 %r5424, ptr %t5425
  %r5426 = load i64, ptr %t5425
  store i64 %r5426, ptr %t5427
  %r5428 = load i64, ptr %t5358
  store i64 %r5428, ptr %t5429
  %r5430 = load i64, ptr %t5429
  store i64 2, ptr %t5431
  %r5432 = load i64, ptr %t5431
  %r5433 = call i64 @rt_at(i64 %r5430,i64 %r5432)
  store i64 %r5433, ptr %t5434
  %r5435 = load i64, ptr %t5434
  %r5436 = call i64 @rt_peek(i64 %r5435)
  store i64 %r5436, ptr %t5437
  %r5438 = load i64, ptr %t5437
  store i64 %r5438, ptr %t5439
  %r5440 = load i64, ptr %t5415
  store i64 %r5440, ptr %t5441
  %r5442 = load i64, ptr %t5441
  %r5443 = call i64 @rt_plain(i64 %r5442)
  store i64 %r5443, ptr %t5444
  %r5445 = load i64, ptr %t5444
  %r5446 = icmp ne i64 %r5445, 0
  store i64 zeroinitializer, ptr %t5447
  br i1 %r5446, label %L5448, label %L5450
L5448:
  %r5451 = load i64, ptr %t5351
  store i64 %r5451, ptr %t5452
  %r5453 = load i64, ptr %t5452
  store i64 1, ptr %t5454
  %r5455 = load i64, ptr %t5454
  %r5456 = call i64 @rt_at(i64 %r5453,i64 %r5455)
  store i64 %r5456, ptr %t5457
  %r5458 = load i64, ptr %t5457
  %r5459 = call i64 @rt_peek(i64 %r5458)
  store i64 %r5459, ptr %t5460
  store i64 -2, ptr %t5461
  %r5462 = load i64, ptr %t5460
  %r5463 = load i64, ptr %t5461
  %r5464 = icmp eq i64 %r5462, %r5463
  %r5465 = zext i1 %r5464 to i64
  store i64 %r5465, ptr %t5466
  %r5467 = load i64, ptr %t5466
  store i64 %r5467, ptr %t5468
  %r5469 = load i64, ptr %t5358
  store i64 %r5469, ptr %t5470
  %r5471 = load i64, ptr %t5470
  store i64 1, ptr %t5472
  %r5473 = load i64, ptr %t5472
  %r5474 = call i64 @rt_at(i64 %r5471,i64 %r5473)
  store i64 %r5474, ptr %t5475
  %r5476 = load i64, ptr %t5475
  %r5477 = call i64 @rt_peek(i64 %r5476)
  store i64 %r5477, ptr %t5478
  store i64 -2, ptr %t5479
  %r5480 = load i64, ptr %t5478
  %r5481 = load i64, ptr %t5479
  %r5482 = icmp eq i64 %r5480, %r5481
  %r5483 = zext i1 %r5482 to i64
  store i64 %r5483, ptr %t5484
  %r5485 = load i64, ptr %t5484
  store i64 %r5485, ptr %t5486
  %r5487 = load i64, ptr %t5468
  store i64 %r5487, ptr %t5488
  %r5489 = load i64, ptr %t5488
  %r5490 = icmp ne i64 %r5489, 0
  store i64 zeroinitializer, ptr %t5491
  br i1 %r5490, label %L5492, label %L5494
L5492:
  %r5495 = load i64, ptr %t5486
  store i64 %r5495, ptr %t5496
  %r5497 = load i64, ptr %t5496
  %r5498 = icmp ne i64 %r5497, 0
  store i64 zeroinitializer, ptr %t5499
  br i1 %r5498, label %L5500, label %L5502
L5500:
  %r5503 = load i64, ptr %t5427
  store i64 %r5503, ptr %t5504
  %r5505 = load i64, ptr %t5439
  store i64 %r5505, ptr %t5506
  %r5507 = load i64, ptr %t5504
  %r5508 = load i64, ptr %t5506
  %r5509 = icmp eq i64 %r5507, %r5508
  %r5510 = zext i1 %r5509 to i64
  store i64 %r5510, ptr %t5511
  %r5512 = load i64, ptr %t5511
  %r5513 = icmp ne i64 %r5512, 0
  store i64 zeroinitializer, ptr %t5514
  br i1 %r5513, label %L5515, label %L5516
L5515:
  store i64 1, ptr %t5518
  %r5519 = load i64, ptr %t5518
  store i64 %r5519, ptr %t5514
  br label %L5517
L5516:
  store i64 0, ptr %t5520
  %r5521 = load i64, ptr %t5520
  store i64 %r5521, ptr %t5514
  br label %L5517
L5517:
  %r5522 = load i64, ptr %t5514
  ret i64 %r5522
L5523:
  store i64 0, ptr %t5499
  br label %L5502
L5502:
  %r5524 = load i64, ptr %t5439
  store i64 %r5524, ptr %t5525
  %r5526 = load i64, ptr %t5525
  %r5527 = load i64, ptr %t5427
  store i64 %r5527, ptr %t5528
  %r5529 = load i64, ptr %t5528
  %r5530 = load i64, ptr %t5365
  store i64 %r5530, ptr %t5531
  %r5532 = load i64, ptr %t5531
  %r5533 = load i64, ptr %t5525
  %r5534 = load i64, ptr %t5528
  %r5535 = load i64, ptr %t5531
  %r5536 = call i64 @tr_vec_all_equal(i64 %r5533, i64 %r5534, i64 %r5535)
  store i64 %r5536, ptr %t5537
  %r5538 = load i64, ptr %t5537
  ret i64 %r5538
L5539:
  store i64 0, ptr %t5491
  br label %L5494
L5494:
  %r5540 = load i64, ptr %t5486
  store i64 %r5540, ptr %t5541
  %r5542 = load i64, ptr %t5541
  %r5543 = icmp ne i64 %r5542, 0
  store i64 zeroinitializer, ptr %t5544
  br i1 %r5543, label %L5545, label %L5547
L5545:
  %r5548 = load i64, ptr %t5427
  store i64 %r5548, ptr %t5549
  %r5550 = load i64, ptr %t5549
  %r5551 = load i64, ptr %t5439
  store i64 %r5551, ptr %t5552
  %r5553 = load i64, ptr %t5552
  %r5554 = load i64, ptr %t5365
  store i64 %r5554, ptr %t5555
  %r5556 = load i64, ptr %t5555
  %r5557 = load i64, ptr %t5549
  %r5558 = load i64, ptr %t5552
  %r5559 = load i64, ptr %t5555
  %r5560 = call i64 @tr_vec_all_equal(i64 %r5557, i64 %r5558, i64 %r5559)
  store i64 %r5560, ptr %t5561
  %r5562 = load i64, ptr %t5561
  ret i64 %r5562
L5563:
  store i64 0, ptr %t5544
  br label %L5547
L5547:
  %r5564 = load i64, ptr %t5427
  store i64 %r5564, ptr %t5565
  %r5566 = load i64, ptr %t5565
  %r5567 = load i64, ptr %t5439
  store i64 %r5567, ptr %t5568
  %r5569 = load i64, ptr %t5568
  %r5570 = load i64, ptr %t5365
  store i64 %r5570, ptr %t5571
  store i64 8, ptr %t5572
  %r5573 = load i64, ptr %t5571
  %r5574 = load i64, ptr %t5572
  %r5575 = call i64 @rt_mul(i64 %r5573, i64 %r5574)
  store i64 %r5575, ptr %t5576
  %r5577 = load i64, ptr %t5576
  %r5578 = load i64, ptr %t5565
  %r5579 = load i64, ptr %t5568
  %r5580 = load i64, ptr %t5576
  %r5581 = call i32 @memcmp(i64 %r5578, i64 %r5579, i64 %r5580)
  %r5582 = sext i32 %r5581 to i64
  store i64 %r5582, ptr %t5583
  store i64 0, ptr %t5584
  %r5585 = load i64, ptr %t5583
  %r5586 = load i64, ptr %t5584
  %r5587 = icmp eq i64 %r5585, %r5586
  %r5588 = zext i1 %r5587 to i64
  store i64 %r5588, ptr %t5589
  %r5590 = load i64, ptr %t5589
  %r5591 = icmp ne i64 %r5590, 0
  store i64 zeroinitializer, ptr %t5592
  br i1 %r5591, label %L5593, label %L5595
L5593:
  store i64 1, ptr %t5596
  %r5597 = load i64, ptr %t5596
  ret i64 %r5597
L5598:
  store i64 0, ptr %t5592
  br label %L5595
L5595:
  store i64 0, ptr %t5599
  %r5600 = load i64, ptr %t5599
  ret i64 %r5600
L5601:
  store i64 0, ptr %t5447
  br label %L5450
L5450:
  store i64 0, ptr %t5602
  %r5603 = load i64, ptr %t5602
  store i64 %r5603, ptr %t5604
  br label %L5605
L5605:
  %r5608 = load i64, ptr %t5604
  store i64 %r5608, ptr %t5609
  %r5610 = load i64, ptr %t5365
  store i64 %r5610, ptr %t5611
  %r5612 = load i64, ptr %t5609
  %r5613 = load i64, ptr %t5611
  %r5614 = icmp slt i64 %r5612, %r5613
  %r5615 = zext i1 %r5614 to i64
  store i64 %r5615, ptr %t5616
  %r5617 = load i64, ptr %t5616
  %r5618 = icmp ne i64 %r5617, 0
  br i1 %r5618, label %L5606, label %L5607
L5606:
  %r5619 = load i64, ptr %t5427
  store i64 %r5619, ptr %t5620
  %r5621 = load i64, ptr %t5620
  %r5622 = load i64, ptr %t5604
  store i64 %r5622, ptr %t5623
  %r5624 = load i64, ptr %t5623
  %r5625 = call i64 @rt_at(i64 %r5621,i64 %r5624)
  store i64 %r5625, ptr %t5626
  %r5627 = load i64, ptr %t5626
  %r5628 = call i64 @rt_peek(i64 %r5627)
  store i64 %r5628, ptr %t5629
  %r5630 = load i64, ptr %t5629
  store i64 %r5630, ptr %t5631
  %r5632 = load i64, ptr %t5439
  store i64 %r5632, ptr %t5633
  %r5634 = load i64, ptr %t5633
  %r5635 = load i64, ptr %t5604
  store i64 %r5635, ptr %t5636
  %r5637 = load i64, ptr %t5636
  %r5638 = call i64 @rt_at(i64 %r5634,i64 %r5637)
  store i64 %r5638, ptr %t5639
  %r5640 = load i64, ptr %t5639
  %r5641 = call i64 @rt_peek(i64 %r5640)
  store i64 %r5641, ptr %t5642
  %r5643 = load i64, ptr %t5642
  store i64 %r5643, ptr %t5644
  %r5645 = load i64, ptr %t5415
  store i64 %r5645, ptr %t5646
  store i64 1000000, ptr %t5647
  %r5648 = load i64, ptr %t5646
  %r5649 = load i64, ptr %t5647
  %r5650 = icmp sge i64 %r5648, %r5649
  %r5651 = zext i1 %r5650 to i64
  store i64 %r5651, ptr %t5652
  %r5653 = load i64, ptr %t5652
  %r5654 = icmp ne i64 %r5653, 0
  store i64 zeroinitializer, ptr %t5655
  br i1 %r5654, label %L5656, label %L5657
L5656:
  %r5659 = load i64, ptr %t5631
  store i64 %r5659, ptr %t5660
  %r5661 = load i64, ptr %t5660
  %r5662 = load i64, ptr %t5644
  store i64 %r5662, ptr %t5663
  %r5664 = load i64, ptr %t5663
  %r5665 = call i64 @rt_vec_equal(i64 %r5661,i64 %r5664)
  store i64 %r5665, ptr %t5666
  store i64 0, ptr %t5667
  %r5668 = load i64, ptr %t5666
  %r5669 = load i64, ptr %t5667
  %r5670 = icmp eq i64 %r5668, %r5669
  %r5671 = zext i1 %r5670 to i64
  store i64 %r5671, ptr %t5672
  %r5673 = load i64, ptr %t5672
  %r5674 = icmp ne i64 %r5673, 0
  store i64 zeroinitializer, ptr %t5675
  br i1 %r5674, label %L5676, label %L5678
L5676:
  store i64 0, ptr %t5679
  %r5680 = load i64, ptr %t5679
  ret i64 %r5680
L5681:
  store i64 0, ptr %t5675
  br label %L5678
L5678:
  %r5682 = load i64, ptr %t5675
  store i64 %r5682, ptr %t5655
  br label %L5658
L5657:
  %r5683 = load i64, ptr %t5631
  store i64 %r5683, ptr %t5684
  %r5685 = load i64, ptr %t5644
  store i64 %r5685, ptr %t5686
  %r5687 = load i64, ptr %t5684
  %r5688 = load i64, ptr %t5686
  %r5689 = icmp ne i64 %r5687, %r5688
  %r5690 = zext i1 %r5689 to i64
  store i64 %r5690, ptr %t5691
  %r5692 = load i64, ptr %t5691
  %r5693 = icmp ne i64 %r5692, 0
  store i64 zeroinitializer, ptr %t5694
  br i1 %r5693, label %L5695, label %L5697
L5695:
  store i64 0, ptr %t5698
  %r5699 = load i64, ptr %t5698
  ret i64 %r5699
L5700:
  store i64 0, ptr %t5694
  br label %L5697
L5697:
  %r5701 = load i64, ptr %t5694
  store i64 %r5701, ptr %t5655
  br label %L5658
L5658:
  store i64 1, ptr %t5702
  %r5703 = load i64, ptr %t5604
  %r5704 = load i64, ptr %t5702
  %r5705 = call i64 @rt_add(i64 %r5703, i64 %r5704)
  store i64 %r5705, ptr %t5706
  %r5707 = load i64, ptr %t5706
  store i64 %r5707, ptr %t5604
  br label %L5605
L5607:
  store i64 1, ptr %t5708
  %r5709 = load i64, ptr %t5708
  ret i64 %r5709
}
define i64 @rt_vec_pop(i64 %a176) {
entry:
  %t5710 = alloca i64
  %t5712 = alloca i64
  %t5715 = alloca i64
  %t5717 = alloca i64
  %t5719 = alloca i64
  %t5722 = alloca i64
  %t5724 = alloca i64
  %t5726 = alloca i64
  %t5727 = alloca i64
  %t5732 = alloca i64
  %t5740 = alloca i64
  %t5742 = alloca i64
  %t5744 = alloca i64
  %t5735 = alloca i64
  %t5746 = alloca i64
  %t5749 = alloca i64
  %t5750 = alloca i64
  %t5754 = alloca i64
  %t5757 = alloca i64
  %t5759 = alloca i64
  %t5761 = alloca i64
  %t5764 = alloca i64
  %t5767 = alloca i64
  %t5768 = alloca i64
  %t5773 = alloca i64
  %t5781 = alloca i64
  %t5783 = alloca i64
  %t5786 = alloca i64
  %t5789 = alloca i64
  %t5791 = alloca i64
  %t5793 = alloca i64
  %t5794 = alloca i64
  %t5799 = alloca i64
  %t5807 = alloca i64
  %t5809 = alloca i64
  %t5812 = alloca i64
  %t5814 = alloca i64
  %t5817 = alloca i64
  %t5819 = alloca i64
  %t5821 = alloca i64
  %t5824 = alloca i64
  %t5826 = alloca i64
  %t5829 = alloca i64
  %t5802 = alloca i64
  %t5831 = alloca i64
  %t5776 = alloca i64
  %t5835 = alloca i64
  %t5837 = alloca i64
  %t5840 = alloca i64
  %t5843 = alloca i64
  %t5846 = alloca i64
  %t5847 = alloca i64
  %t5851 = alloca i64
  %t5854 = alloca i64
  %t5857 = alloca i64
  store i64 %a176, ptr %t5710
  %r5711 = load i64, ptr %t5710
  store i64 %r5711, ptr %t5712
  %r5713 = load i64, ptr %t5712
  %r5714 = call i64 @rt_vec_obj(i64 %r5713)
  store i64 %r5714, ptr %t5715
  %r5716 = load i64, ptr %t5715
  store i64 %r5716, ptr %t5717
  %r5718 = load i64, ptr %t5717
  store i64 %r5718, ptr %t5719
  %r5720 = load i64, ptr %t5719
  %r5721 = call i64 @rt_peek(i64 %r5720)
  store i64 %r5721, ptr %t5722
  %r5723 = load i64, ptr %t5722
  store i64 %r5723, ptr %t5724
  %r5725 = load i64, ptr %t5724
  store i64 %r5725, ptr %t5726
  store i64 0, ptr %t5727
  %r5728 = load i64, ptr %t5726
  %r5729 = load i64, ptr %t5727
  %r5730 = icmp sle i64 %r5728, %r5729
  %r5731 = zext i1 %r5730 to i64
  store i64 %r5731, ptr %t5732
  %r5733 = load i64, ptr %t5732
  %r5734 = icmp ne i64 %r5733, 0
  store i64 zeroinitializer, ptr %t5735
  br i1 %r5734, label %L5736, label %L5738
L5736:
  %r5739 = call i64 @rt_m_prefix()
  store i64 %r5739, ptr %t5740
  %r5741 = call i64 @rt_m_pop()
  store i64 %r5741, ptr %t5742
  %r5743 = call i64 @rt_die()
  store i64 %r5743, ptr %t5744
  store i64 0, ptr %t5735
  br label %L5738
L5738:
  %r5745 = load i64, ptr %t5717
  store i64 %r5745, ptr %t5746
  %r5747 = load i64, ptr %t5746
  %r5748 = load i64, ptr %t5724
  store i64 %r5748, ptr %t5749
  store i64 1, ptr %t5750
  %r5751 = load i64, ptr %t5749
  %r5752 = load i64, ptr %t5750
  %r5753 = call i64 @rt_sub(i64 %r5751, i64 %r5752)
  store i64 %r5753, ptr %t5754
  %r5755 = load i64, ptr %t5754
  %r5756 = call i64 @rt_poke(i64 %r5747,i64 %r5755)
  store i64 %r5756, ptr %t5757
  %r5758 = load i64, ptr %t5717
  store i64 %r5758, ptr %t5759
  %r5760 = load i64, ptr %t5759
  store i64 1, ptr %t5761
  %r5762 = load i64, ptr %t5761
  %r5763 = call i64 @rt_at(i64 %r5760,i64 %r5762)
  store i64 %r5763, ptr %t5764
  %r5765 = load i64, ptr %t5764
  %r5766 = call i64 @rt_peek(i64 %r5765)
  store i64 %r5766, ptr %t5767
  store i64 -2, ptr %t5768
  %r5769 = load i64, ptr %t5767
  %r5770 = load i64, ptr %t5768
  %r5771 = icmp eq i64 %r5769, %r5770
  %r5772 = zext i1 %r5771 to i64
  store i64 %r5772, ptr %t5773
  %r5774 = load i64, ptr %t5773
  %r5775 = icmp ne i64 %r5774, 0
  store i64 zeroinitializer, ptr %t5776
  br i1 %r5775, label %L5777, label %L5779
L5777:
  %r5780 = load i64, ptr %t5717
  store i64 %r5780, ptr %t5781
  %r5782 = load i64, ptr %t5781
  store i64 2, ptr %t5783
  %r5784 = load i64, ptr %t5783
  %r5785 = call i64 @rt_at(i64 %r5782,i64 %r5784)
  store i64 %r5785, ptr %t5786
  %r5787 = load i64, ptr %t5786
  %r5788 = call i64 @rt_peek(i64 %r5787)
  store i64 %r5788, ptr %t5789
  %r5790 = load i64, ptr %t5789
  store i64 %r5790, ptr %t5791
  %r5792 = load i64, ptr %t5724
  store i64 %r5792, ptr %t5793
  store i64 1, ptr %t5794
  %r5795 = load i64, ptr %t5793
  %r5796 = load i64, ptr %t5794
  %r5797 = icmp eq i64 %r5795, %r5796
  %r5798 = zext i1 %r5797 to i64
  store i64 %r5798, ptr %t5799
  %r5800 = load i64, ptr %t5799
  %r5801 = icmp ne i64 %r5800, 0
  store i64 zeroinitializer, ptr %t5802
  br i1 %r5801, label %L5803, label %L5805
L5803:
  %r5806 = load i64, ptr %t5717
  store i64 %r5806, ptr %t5807
  %r5808 = load i64, ptr %t5807
  store i64 1, ptr %t5809
  %r5810 = load i64, ptr %t5809
  %r5811 = call i64 @rt_at(i64 %r5808,i64 %r5810)
  store i64 %r5811, ptr %t5812
  %r5813 = load i64, ptr %t5812
  store i64 0, ptr %t5814
  %r5815 = load i64, ptr %t5814
  %r5816 = call i64 @rt_poke(i64 %r5813,i64 %r5815)
  store i64 %r5816, ptr %t5817
  %r5818 = load i64, ptr %t5717
  store i64 %r5818, ptr %t5819
  %r5820 = load i64, ptr %t5819
  store i64 2, ptr %t5821
  %r5822 = load i64, ptr %t5821
  %r5823 = call i64 @rt_at(i64 %r5820,i64 %r5822)
  store i64 %r5823, ptr %t5824
  %r5825 = load i64, ptr %t5824
  store i64 0, ptr %t5826
  %r5827 = load i64, ptr %t5826
  %r5828 = call i64 @rt_poke(i64 %r5825,i64 %r5827)
  store i64 %r5828, ptr %t5829
  store i64 0, ptr %t5802
  br label %L5805
L5805:
  %r5830 = load i64, ptr %t5791
  store i64 %r5830, ptr %t5831
  %r5832 = load i64, ptr %t5831
  ret i64 %r5832
L5833:
  store i64 0, ptr %t5776
  br label %L5779
L5779:
  %r5834 = load i64, ptr %t5717
  store i64 %r5834, ptr %t5835
  %r5836 = load i64, ptr %t5835
  store i64 2, ptr %t5837
  %r5838 = load i64, ptr %t5837
  %r5839 = call i64 @rt_at(i64 %r5836,i64 %r5838)
  store i64 %r5839, ptr %t5840
  %r5841 = load i64, ptr %t5840
  %r5842 = call i64 @rt_peek(i64 %r5841)
  store i64 %r5842, ptr %t5843
  %r5844 = load i64, ptr %t5843
  %r5845 = load i64, ptr %t5724
  store i64 %r5845, ptr %t5846
  store i64 1, ptr %t5847
  %r5848 = load i64, ptr %t5846
  %r5849 = load i64, ptr %t5847
  %r5850 = call i64 @rt_sub(i64 %r5848, i64 %r5849)
  store i64 %r5850, ptr %t5851
  %r5852 = load i64, ptr %t5851
  %r5853 = call i64 @rt_at(i64 %r5844,i64 %r5852)
  store i64 %r5853, ptr %t5854
  %r5855 = load i64, ptr %t5854
  %r5856 = call i64 @rt_peek(i64 %r5855)
  store i64 %r5856, ptr %t5857
  %r5858 = load i64, ptr %t5857
  ret i64 %r5858
}
define i64 @rt_vec_slice(i64 %a177,i64 %a178,i64 %a179) {
entry:
  %t5859 = alloca i64
  %t5860 = alloca i64
  %t5861 = alloca i64
  %t5863 = alloca i64
  %t5866 = alloca i64
  %t5869 = alloca i64
  %t5871 = alloca i64
  %t5873 = alloca i64
  %t5874 = alloca i64
  %t5879 = alloca i64
  %t5881 = alloca i64
  %t5887 = alloca i64
  %t5889 = alloca i64
  %t5894 = alloca i64
  %t5897 = alloca i64
  %t5903 = alloca i64
  %t5905 = alloca i64
  %t5910 = alloca i64
  %t5919 = alloca i64
  %t5921 = alloca i64
  %t5923 = alloca i64
  %t5914 = alloca i64
  %t5925 = alloca i64
  %t5928 = alloca i64
  %t5930 = alloca i64
  %t5933 = alloca i64
  %t5936 = alloca i64
  %t5938 = alloca i64
  %t5940 = alloca i64
  %t5942 = alloca i64
  %t5944 = alloca i64
  %t5947 = alloca i64
  %t5949 = alloca i64
  %t5952 = alloca i64
  %t5955 = alloca i64
  %t5958 = alloca i64
  %t5960 = alloca i64
  %t5962 = alloca i64
  %t5967 = alloca i64
  %t5975 = alloca i64
  %t5977 = alloca i64
  %t5981 = alloca i64
  %t5983 = alloca i64
  %t5984 = alloca i64
  %t5988 = alloca i64
  %t5993 = alloca i64
  %t6001 = alloca i64
  %t5996 = alloca i64
  %t6003 = alloca i64
  %t6006 = alloca i64
  %t6008 = alloca i64
  %t6011 = alloca i64
  %t6014 = alloca i64
  %t6015 = alloca i64
  %t6020 = alloca i64
  %t6028 = alloca i64
  %t6031 = alloca i64
  %t6033 = alloca i64
  %t6036 = alloca i64
  %t6038 = alloca i64
  %t6041 = alloca i64
  %t6043 = alloca i64
  %t6046 = alloca i64
  %t6048 = alloca i64
  %t6051 = alloca i64
  %t6054 = alloca i64
  %t6057 = alloca i64
  %t6059 = alloca i64
  %t6062 = alloca i64
  %t6065 = alloca i64
  %t6068 = alloca i64
  %t6070 = alloca i64
  %t6073 = alloca i64
  %t6076 = alloca i64
  %t6078 = alloca i64
  %t6082 = alloca i64
  %t6085 = alloca i64
  %t6087 = alloca i64
  %t6023 = alloca i64
  %t6091 = alloca i64
  %t6093 = alloca i64
  %t6097 = alloca i64
  %t6098 = alloca i64
  %t6102 = alloca i64
  %t6106 = alloca i64
  %t6108 = alloca i64
  %t6110 = alloca i64
  %t6111 = alloca i64
  %t6116 = alloca i64
  %t6124 = alloca i64
  %t6119 = alloca i64
  %t6126 = alloca i64
  %t6129 = alloca i64
  %t6131 = alloca i64
  %t6134 = alloca i64
  %t6137 = alloca i64
  %t6140 = alloca i64
  %t6142 = alloca i64
  %t6145 = alloca i64
  %t6147 = alloca i64
  %t6150 = alloca i64
  %t6153 = alloca i64
  %t6155 = alloca i64
  %t6159 = alloca i64
  %t6162 = alloca i64
  %t6164 = alloca i64
  %t6166 = alloca i64
  %t6168 = alloca i64
  %t6171 = alloca i64
  %t6179 = alloca i64
  %t6182 = alloca i64
  %t6185 = alloca i64
  %t6187 = alloca i64
  %t6190 = alloca i64
  %t6193 = alloca i64
  %t6196 = alloca i64
  %t6199 = alloca i64
  %t6202 = alloca i64
  %t6204 = alloca i64
  %t6208 = alloca i64
  %t6209 = alloca i64
  %t6213 = alloca i64
  %t6219 = alloca i64
  %t6221 = alloca i64
  %t6224 = alloca i64
  %t6227 = alloca i64
  %t6229 = alloca i64
  %t6233 = alloca i64
  %t6236 = alloca i64
  %t6238 = alloca i64
  %t6174 = alloca i64
  %t6244 = alloca i64
  %t6246 = alloca i64
  %t6251 = alloca i64
  %t6255 = alloca i64
  %t6258 = alloca i64
  %t6261 = alloca i64
  %t6263 = alloca i64
  %t6266 = alloca i64
  %t6269 = alloca i64
  %t6272 = alloca i64
  %t6275 = alloca i64
  %t6278 = alloca i64
  %t6281 = alloca i64
  %t6283 = alloca i64
  %t6285 = alloca i64
  %t6288 = alloca i64
  %t6290 = alloca i64
  %t6294 = alloca i64
  %t6297 = alloca i64
  %t6300 = alloca i64
  %t6303 = alloca i64
  %t6305 = alloca i64
  %t6308 = alloca i64
  %t6311 = alloca i64
  %t6313 = alloca i64
  %t6317 = alloca i64
  %t6318 = alloca i64
  %t6322 = alloca i64
  %t6325 = alloca i64
  %t6326 = alloca i64
  %t6330 = alloca i64
  %t5970 = alloca i64
  %t6333 = alloca i64
  store i64 %a177, ptr %t5859
  store i64 %a178, ptr %t5860
  store i64 %a179, ptr %t5861
  %r5862 = load i64, ptr %t5859
  store i64 %r5862, ptr %t5863
  %r5864 = load i64, ptr %t5863
  %r5865 = call i64 @rt_vec_obj(i64 %r5864)
  store i64 %r5865, ptr %t5866
  %r5867 = load i64, ptr %t5866
  %r5868 = call i64 @rt_peek(i64 %r5867)
  store i64 %r5868, ptr %t5869
  %r5870 = load i64, ptr %t5869
  store i64 %r5870, ptr %t5871
  %r5872 = load i64, ptr %t5860
  store i64 %r5872, ptr %t5873
  store i64 0, ptr %t5874
  %r5875 = load i64, ptr %t5873
  %r5876 = load i64, ptr %t5874
  %r5877 = icmp slt i64 %r5875, %r5876
  %r5878 = zext i1 %r5877 to i64
  store i64 %r5878, ptr %t5879
  %r5880 = load i64, ptr %t5879
  store i64 %r5880, ptr %t5881
  %r5882 = load i64, ptr %t5881
  %r5883 = icmp ne i64 %r5882, 0
  br i1 %r5883, label %L5885, label %L5884
L5884:
  %r5886 = load i64, ptr %t5861
  store i64 %r5886, ptr %t5887
  %r5888 = load i64, ptr %t5860
  store i64 %r5888, ptr %t5889
  %r5890 = load i64, ptr %t5887
  %r5891 = load i64, ptr %t5889
  %r5892 = icmp slt i64 %r5890, %r5891
  %r5893 = zext i1 %r5892 to i64
  store i64 %r5893, ptr %t5894
  %r5895 = load i64, ptr %t5894
  store i64 %r5895, ptr %t5881
  br label %L5885
L5885:
  %r5896 = load i64, ptr %t5881
  store i64 %r5896, ptr %t5897
  %r5898 = load i64, ptr %t5897
  %r5899 = icmp ne i64 %r5898, 0
  br i1 %r5899, label %L5901, label %L5900
L5900:
  %r5902 = load i64, ptr %t5861
  store i64 %r5902, ptr %t5903
  %r5904 = load i64, ptr %t5871
  store i64 %r5904, ptr %t5905
  %r5906 = load i64, ptr %t5903
  %r5907 = load i64, ptr %t5905
  %r5908 = icmp sgt i64 %r5906, %r5907
  %r5909 = zext i1 %r5908 to i64
  store i64 %r5909, ptr %t5910
  %r5911 = load i64, ptr %t5910
  store i64 %r5911, ptr %t5897
  br label %L5901
L5901:
  %r5912 = load i64, ptr %t5897
  %r5913 = icmp ne i64 %r5912, 0
  store i64 zeroinitializer, ptr %t5914
  br i1 %r5913, label %L5915, label %L5917
L5915:
  %r5918 = call i64 @rt_m_prefix()
  store i64 %r5918, ptr %t5919
  %r5920 = call i64 @rt_m_slice()
  store i64 %r5920, ptr %t5921
  %r5922 = call i64 @rt_die()
  store i64 %r5922, ptr %t5923
  store i64 0, ptr %t5914
  br label %L5917
L5917:
  %r5924 = load i64, ptr %t5859
  store i64 %r5924, ptr %t5925
  %r5926 = load i64, ptr %t5925
  %r5927 = call i64 @rt_v_slot(i64 %r5926)
  store i64 %r5927, ptr %t5928
  %r5929 = load i64, ptr %t5928
  store i64 3, ptr %t5930
  %r5931 = load i64, ptr %t5930
  %r5932 = call i64 @rt_at(i64 %r5929,i64 %r5931)
  store i64 %r5932, ptr %t5933
  %r5934 = load i64, ptr %t5933
  %r5935 = call i64 @rt_peek(i64 %r5934)
  store i64 %r5935, ptr %t5936
  %r5937 = load i64, ptr %t5936
  store i64 %r5937, ptr %t5938
  %r5939 = call i64 @rt_vec_new()
  store i64 %r5939, ptr %t5940
  %r5941 = load i64, ptr %t5940
  store i64 %r5941, ptr %t5942
  %r5943 = load i64, ptr %t5942
  store i64 %r5943, ptr %t5944
  %r5945 = load i64, ptr %t5944
  %r5946 = call i64 @rt_v_slot(i64 %r5945)
  store i64 %r5946, ptr %t5947
  %r5948 = load i64, ptr %t5947
  store i64 3, ptr %t5949
  %r5950 = load i64, ptr %t5949
  %r5951 = call i64 @rt_at(i64 %r5948,i64 %r5950)
  store i64 %r5951, ptr %t5952
  %r5953 = load i64, ptr %t5952
  %r5954 = load i64, ptr %t5938
  store i64 %r5954, ptr %t5955
  %r5956 = load i64, ptr %t5955
  %r5957 = call i64 @rt_poke(i64 %r5953,i64 %r5956)
  store i64 %r5957, ptr %t5958
  %r5959 = load i64, ptr %t5861
  store i64 %r5959, ptr %t5960
  %r5961 = load i64, ptr %t5860
  store i64 %r5961, ptr %t5962
  %r5963 = load i64, ptr %t5960
  %r5964 = load i64, ptr %t5962
  %r5965 = icmp sgt i64 %r5963, %r5964
  %r5966 = zext i1 %r5965 to i64
  store i64 %r5966, ptr %t5967
  %r5968 = load i64, ptr %t5967
  %r5969 = icmp ne i64 %r5968, 0
  store i64 zeroinitializer, ptr %t5970
  br i1 %r5969, label %L5971, label %L5973
L5971:
  %r5974 = load i64, ptr %t5861
  store i64 %r5974, ptr %t5975
  %r5976 = load i64, ptr %t5860
  store i64 %r5976, ptr %t5977
  %r5978 = load i64, ptr %t5975
  %r5979 = load i64, ptr %t5977
  %r5980 = call i64 @rt_sub(i64 %r5978, i64 %r5979)
  store i64 %r5980, ptr %t5981
  %r5982 = call i64 @rt_max_word()
  store i64 %r5982, ptr %t5983
  store i64 8, ptr %t5984
  %r5985 = load i64, ptr %t5983
  %r5986 = load i64, ptr %t5984
  %r5987 = call i64 @rt_wquotient(i64 %r5985, i64 %r5986, i64 7)
  store i64 %r5987, ptr %t5988
  %r5989 = load i64, ptr %t5981
  %r5990 = load i64, ptr %t5988
  %r5991 = icmp sgt i64 %r5989, %r5990
  %r5992 = zext i1 %r5991 to i64
  store i64 %r5992, ptr %t5993
  %r5994 = load i64, ptr %t5993
  %r5995 = icmp ne i64 %r5994, 0
  store i64 zeroinitializer, ptr %t5996
  br i1 %r5995, label %L5997, label %L5999
L5997:
  %r6000 = call i64 @rt_sv_fail()
  store i64 %r6000, ptr %t6001
  store i64 0, ptr %t5996
  br label %L5999
L5999:
  %r6002 = load i64, ptr %t5859
  store i64 %r6002, ptr %t6003
  %r6004 = load i64, ptr %t6003
  %r6005 = call i64 @rt_v_slot(i64 %r6004)
  store i64 %r6005, ptr %t6006
  %r6007 = load i64, ptr %t6006
  store i64 1, ptr %t6008
  %r6009 = load i64, ptr %t6008
  %r6010 = call i64 @rt_at(i64 %r6007,i64 %r6009)
  store i64 %r6010, ptr %t6011
  %r6012 = load i64, ptr %t6011
  %r6013 = call i64 @rt_peek(i64 %r6012)
  store i64 %r6013, ptr %t6014
  store i64 -2, ptr %t6015
  %r6016 = load i64, ptr %t6014
  %r6017 = load i64, ptr %t6015
  %r6018 = icmp eq i64 %r6016, %r6017
  %r6019 = zext i1 %r6018 to i64
  store i64 %r6019, ptr %t6020
  %r6021 = load i64, ptr %t6020
  %r6022 = icmp ne i64 %r6021, 0
  store i64 zeroinitializer, ptr %t6023
  br i1 %r6022, label %L6024, label %L6026
L6024:
  %r6027 = load i64, ptr %t5942
  store i64 %r6027, ptr %t6028
  %r6029 = load i64, ptr %t6028
  %r6030 = call i64 @rt_v_slot(i64 %r6029)
  store i64 %r6030, ptr %t6031
  %r6032 = load i64, ptr %t6031
  store i64 1, ptr %t6033
  %r6034 = load i64, ptr %t6033
  %r6035 = call i64 @rt_at(i64 %r6032,i64 %r6034)
  store i64 %r6035, ptr %t6036
  %r6037 = load i64, ptr %t6036
  store i64 -2, ptr %t6038
  %r6039 = load i64, ptr %t6038
  %r6040 = call i64 @rt_poke(i64 %r6037,i64 %r6039)
  store i64 %r6040, ptr %t6041
  %r6042 = load i64, ptr %t5942
  store i64 %r6042, ptr %t6043
  %r6044 = load i64, ptr %t6043
  %r6045 = call i64 @rt_v_slot(i64 %r6044)
  store i64 %r6045, ptr %t6046
  %r6047 = load i64, ptr %t6046
  store i64 2, ptr %t6048
  %r6049 = load i64, ptr %t6048
  %r6050 = call i64 @rt_at(i64 %r6047,i64 %r6049)
  store i64 %r6050, ptr %t6051
  %r6052 = load i64, ptr %t6051
  %r6053 = load i64, ptr %t5859
  store i64 %r6053, ptr %t6054
  %r6055 = load i64, ptr %t6054
  %r6056 = call i64 @rt_v_slot(i64 %r6055)
  store i64 %r6056, ptr %t6057
  %r6058 = load i64, ptr %t6057
  store i64 2, ptr %t6059
  %r6060 = load i64, ptr %t6059
  %r6061 = call i64 @rt_at(i64 %r6058,i64 %r6060)
  store i64 %r6061, ptr %t6062
  %r6063 = load i64, ptr %t6062
  %r6064 = call i64 @rt_peek(i64 %r6063)
  store i64 %r6064, ptr %t6065
  %r6066 = load i64, ptr %t6065
  %r6067 = call i64 @rt_poke(i64 %r6052,i64 %r6066)
  store i64 %r6067, ptr %t6068
  %r6069 = load i64, ptr %t5942
  store i64 %r6069, ptr %t6070
  %r6071 = load i64, ptr %t6070
  %r6072 = call i64 @rt_v_slot(i64 %r6071)
  store i64 %r6072, ptr %t6073
  %r6074 = load i64, ptr %t6073
  %r6075 = load i64, ptr %t5861
  store i64 %r6075, ptr %t6076
  %r6077 = load i64, ptr %t5860
  store i64 %r6077, ptr %t6078
  %r6079 = load i64, ptr %t6076
  %r6080 = load i64, ptr %t6078
  %r6081 = call i64 @rt_sub(i64 %r6079, i64 %r6080)
  store i64 %r6081, ptr %t6082
  %r6083 = load i64, ptr %t6082
  %r6084 = call i64 @rt_poke(i64 %r6074,i64 %r6083)
  store i64 %r6084, ptr %t6085
  %r6086 = load i64, ptr %t5942
  store i64 %r6086, ptr %t6087
  %r6088 = load i64, ptr %t6087
  ret i64 %r6088
L6089:
  store i64 0, ptr %t6023
  br label %L6026
L6026:
  %r6090 = load i64, ptr %t5861
  store i64 %r6090, ptr %t6091
  %r6092 = load i64, ptr %t5860
  store i64 %r6092, ptr %t6093
  %r6094 = load i64, ptr %t6091
  %r6095 = load i64, ptr %t6093
  %r6096 = call i64 @rt_sub(i64 %r6094, i64 %r6095)
  store i64 %r6096, ptr %t6097
  store i64 8, ptr %t6098
  %r6099 = load i64, ptr %t6097
  %r6100 = load i64, ptr %t6098
  %r6101 = call i64 @rt_mul(i64 %r6099, i64 %r6100)
  store i64 %r6101, ptr %t6102
  %r6103 = load i64, ptr %t6102
  %r6104 = load i64, ptr %t6102
  %r6105 = call i64 @malloc(i64 %r6104)
  store i64 %r6105, ptr %t6106
  %r6107 = load i64, ptr %t6106
  store i64 %r6107, ptr %t6108
  %r6109 = load i64, ptr %t6108
  store i64 %r6109, ptr %t6110
  store i64 0, ptr %t6111
  %r6112 = load i64, ptr %t6110
  %r6113 = load i64, ptr %t6111
  %r6114 = icmp eq i64 %r6112, %r6113
  %r6115 = zext i1 %r6114 to i64
  store i64 %r6115, ptr %t6116
  %r6117 = load i64, ptr %t6116
  %r6118 = icmp ne i64 %r6117, 0
  store i64 zeroinitializer, ptr %t6119
  br i1 %r6118, label %L6120, label %L6122
L6120:
  %r6123 = call i64 @rt_sv_fail()
  store i64 %r6123, ptr %t6124
  store i64 0, ptr %t6119
  br label %L6122
L6122:
  %r6125 = load i64, ptr %t5942
  store i64 %r6125, ptr %t6126
  %r6127 = load i64, ptr %t6126
  %r6128 = call i64 @rt_v_slot(i64 %r6127)
  store i64 %r6128, ptr %t6129
  %r6130 = load i64, ptr %t6129
  store i64 2, ptr %t6131
  %r6132 = load i64, ptr %t6131
  %r6133 = call i64 @rt_at(i64 %r6130,i64 %r6132)
  store i64 %r6133, ptr %t6134
  %r6135 = load i64, ptr %t6134
  %r6136 = load i64, ptr %t6108
  store i64 %r6136, ptr %t6137
  %r6138 = load i64, ptr %t6137
  %r6139 = call i64 @rt_poke(i64 %r6135,i64 %r6138)
  store i64 %r6139, ptr %t6140
  %r6141 = load i64, ptr %t5942
  store i64 %r6141, ptr %t6142
  %r6143 = load i64, ptr %t6142
  %r6144 = call i64 @rt_v_slot(i64 %r6143)
  store i64 %r6144, ptr %t6145
  %r6146 = load i64, ptr %t6145
  store i64 1, ptr %t6147
  %r6148 = load i64, ptr %t6147
  %r6149 = call i64 @rt_at(i64 %r6146,i64 %r6148)
  store i64 %r6149, ptr %t6150
  %r6151 = load i64, ptr %t6150
  %r6152 = load i64, ptr %t5861
  store i64 %r6152, ptr %t6153
  %r6154 = load i64, ptr %t5860
  store i64 %r6154, ptr %t6155
  %r6156 = load i64, ptr %t6153
  %r6157 = load i64, ptr %t6155
  %r6158 = call i64 @rt_sub(i64 %r6156, i64 %r6157)
  store i64 %r6158, ptr %t6159
  %r6160 = load i64, ptr %t6159
  %r6161 = call i64 @rt_poke(i64 %r6151,i64 %r6160)
  store i64 %r6161, ptr %t6162
  %r6163 = load i64, ptr %t5860
  store i64 %r6163, ptr %t6164
  %r6165 = load i64, ptr %t6164
  store i64 %r6165, ptr %t6166
  %r6167 = load i64, ptr %t5938
  store i64 %r6167, ptr %t6168
  %r6169 = load i64, ptr %t6168
  %r6170 = call i64 @rt_plain(i64 %r6169)
  store i64 %r6170, ptr %t6171
  %r6172 = load i64, ptr %t6171
  %r6173 = icmp ne i64 %r6172, 0
  store i64 zeroinitializer, ptr %t6174
  br i1 %r6173, label %L6175, label %L6177
L6175:
  %r6178 = load i64, ptr %t6108
  store i64 %r6178, ptr %t6179
  %r6180 = load i64, ptr %t6179
  %r6181 = load i64, ptr %t5859
  store i64 %r6181, ptr %t6182
  %r6183 = load i64, ptr %t6182
  %r6184 = call i64 @rt_v_slot(i64 %r6183)
  store i64 %r6184, ptr %t6185
  %r6186 = load i64, ptr %t6185
  store i64 2, ptr %t6187
  %r6188 = load i64, ptr %t6187
  %r6189 = call i64 @rt_at(i64 %r6186,i64 %r6188)
  store i64 %r6189, ptr %t6190
  %r6191 = load i64, ptr %t6190
  %r6192 = call i64 @rt_peek(i64 %r6191)
  store i64 %r6192, ptr %t6193
  %r6194 = load i64, ptr %t6193
  %r6195 = load i64, ptr %t5860
  store i64 %r6195, ptr %t6196
  %r6197 = load i64, ptr %t6196
  %r6198 = call i64 @rt_at(i64 %r6194,i64 %r6197)
  store i64 %r6198, ptr %t6199
  %r6200 = load i64, ptr %t6199
  %r6201 = load i64, ptr %t5861
  store i64 %r6201, ptr %t6202
  %r6203 = load i64, ptr %t5860
  store i64 %r6203, ptr %t6204
  %r6205 = load i64, ptr %t6202
  %r6206 = load i64, ptr %t6204
  %r6207 = call i64 @rt_sub(i64 %r6205, i64 %r6206)
  store i64 %r6207, ptr %t6208
  store i64 8, ptr %t6209
  %r6210 = load i64, ptr %t6208
  %r6211 = load i64, ptr %t6209
  %r6212 = call i64 @rt_mul(i64 %r6210, i64 %r6211)
  store i64 %r6212, ptr %t6213
  %r6214 = load i64, ptr %t6213
  %r6215 = load i64, ptr %t6179
  %r6216 = load i64, ptr %t6199
  %r6217 = load i64, ptr %t6213
  %r6218 = call i64 @memcpy(i64 %r6215, i64 %r6216, i64 %r6217)
  store i64 %r6218, ptr %t6219
  %r6220 = load i64, ptr %t5942
  store i64 %r6220, ptr %t6221
  %r6222 = load i64, ptr %t6221
  %r6223 = call i64 @rt_v_slot(i64 %r6222)
  store i64 %r6223, ptr %t6224
  %r6225 = load i64, ptr %t6224
  %r6226 = load i64, ptr %t5861
  store i64 %r6226, ptr %t6227
  %r6228 = load i64, ptr %t5860
  store i64 %r6228, ptr %t6229
  %r6230 = load i64, ptr %t6227
  %r6231 = load i64, ptr %t6229
  %r6232 = call i64 @rt_sub(i64 %r6230, i64 %r6231)
  store i64 %r6232, ptr %t6233
  %r6234 = load i64, ptr %t6233
  %r6235 = call i64 @rt_poke(i64 %r6225,i64 %r6234)
  store i64 %r6235, ptr %t6236
  %r6237 = load i64, ptr %t5861
  store i64 %r6237, ptr %t6238
  %r6239 = load i64, ptr %t6238
  store i64 %r6239, ptr %t6166
  store i64 0, ptr %t6174
  br label %L6177
L6177:
  br label %L6240
L6240:
  %r6243 = load i64, ptr %t6166
  store i64 %r6243, ptr %t6244
  %r6245 = load i64, ptr %t5861
  store i64 %r6245, ptr %t6246
  %r6247 = load i64, ptr %t6244
  %r6248 = load i64, ptr %t6246
  %r6249 = icmp slt i64 %r6247, %r6248
  %r6250 = zext i1 %r6249 to i64
  store i64 %r6250, ptr %t6251
  %r6252 = load i64, ptr %t6251
  %r6253 = icmp ne i64 %r6252, 0
  br i1 %r6253, label %L6241, label %L6242
L6241:
  %r6254 = load i64, ptr %t5938
  store i64 %r6254, ptr %t6255
  %r6256 = load i64, ptr %t6255
  %r6257 = load i64, ptr %t5859
  store i64 %r6257, ptr %t6258
  %r6259 = load i64, ptr %t6258
  %r6260 = call i64 @rt_v_slot(i64 %r6259)
  store i64 %r6260, ptr %t6261
  %r6262 = load i64, ptr %t6261
  store i64 2, ptr %t6263
  %r6264 = load i64, ptr %t6263
  %r6265 = call i64 @rt_at(i64 %r6262,i64 %r6264)
  store i64 %r6265, ptr %t6266
  %r6267 = load i64, ptr %t6266
  %r6268 = call i64 @rt_peek(i64 %r6267)
  store i64 %r6268, ptr %t6269
  %r6270 = load i64, ptr %t6269
  %r6271 = load i64, ptr %t6166
  store i64 %r6271, ptr %t6272
  %r6273 = load i64, ptr %t6272
  %r6274 = call i64 @rt_at(i64 %r6270,i64 %r6273)
  store i64 %r6274, ptr %t6275
  %r6276 = load i64, ptr %t6275
  %r6277 = call i64 @rt_peek(i64 %r6276)
  store i64 %r6277, ptr %t6278
  %r6279 = load i64, ptr %t6278
  %r6280 = call i64 @rt_vec_copy_elem(i64 %r6256,i64 %r6279)
  store i64 %r6280, ptr %t6281
  %r6282 = load i64, ptr %t6281
  store i64 %r6282, ptr %t6283
  %r6284 = load i64, ptr %t6108
  store i64 %r6284, ptr %t6285
  %r6286 = load i64, ptr %t6285
  %r6287 = load i64, ptr %t6166
  store i64 %r6287, ptr %t6288
  %r6289 = load i64, ptr %t5860
  store i64 %r6289, ptr %t6290
  %r6291 = load i64, ptr %t6288
  %r6292 = load i64, ptr %t6290
  %r6293 = call i64 @rt_sub(i64 %r6291, i64 %r6292)
  store i64 %r6293, ptr %t6294
  %r6295 = load i64, ptr %t6294
  %r6296 = call i64 @rt_at(i64 %r6286,i64 %r6295)
  store i64 %r6296, ptr %t6297
  %r6298 = load i64, ptr %t6297
  %r6299 = load i64, ptr %t6283
  store i64 %r6299, ptr %t6300
  %r6301 = load i64, ptr %t6300
  %r6302 = call i64 @rt_poke(i64 %r6298,i64 %r6301)
  store i64 %r6302, ptr %t6303
  %r6304 = load i64, ptr %t5942
  store i64 %r6304, ptr %t6305
  %r6306 = load i64, ptr %t6305
  %r6307 = call i64 @rt_v_slot(i64 %r6306)
  store i64 %r6307, ptr %t6308
  %r6309 = load i64, ptr %t6308
  %r6310 = load i64, ptr %t6166
  store i64 %r6310, ptr %t6311
  %r6312 = load i64, ptr %t5860
  store i64 %r6312, ptr %t6313
  %r6314 = load i64, ptr %t6311
  %r6315 = load i64, ptr %t6313
  %r6316 = call i64 @rt_sub(i64 %r6314, i64 %r6315)
  store i64 %r6316, ptr %t6317
  store i64 1, ptr %t6318
  %r6319 = load i64, ptr %t6317
  %r6320 = load i64, ptr %t6318
  %r6321 = call i64 @rt_add(i64 %r6319, i64 %r6320)
  store i64 %r6321, ptr %t6322
  %r6323 = load i64, ptr %t6322
  %r6324 = call i64 @rt_poke(i64 %r6309,i64 %r6323)
  store i64 %r6324, ptr %t6325
  store i64 1, ptr %t6326
  %r6327 = load i64, ptr %t6166
  %r6328 = load i64, ptr %t6326
  %r6329 = call i64 @rt_add(i64 %r6327, i64 %r6328)
  store i64 %r6329, ptr %t6330
  %r6331 = load i64, ptr %t6330
  store i64 %r6331, ptr %t6166
  br label %L6240
L6242:
  store i64 0, ptr %t5970
  br label %L5973
L5973:
  %r6332 = load i64, ptr %t5942
  store i64 %r6332, ptr %t6333
  %r6334 = load i64, ptr %t6333
  ret i64 %r6334
}
define i64 @rt_vec_copy(i64 %a180) {
entry:
  %t6335 = alloca i64
  %t6337 = alloca i64
  %t6339 = alloca i64
  %t6342 = alloca i64
  %t6345 = alloca i64
  %t6348 = alloca i64
  %t6351 = alloca i64
  store i64 %a180, ptr %t6335
  %r6336 = load i64, ptr %t6335
  store i64 %r6336, ptr %t6337
  %r6338 = load i64, ptr %t6337
  store i64 0, ptr %t6339
  %r6340 = load i64, ptr %t6339
  %r6341 = load i64, ptr %t6335
  store i64 %r6341, ptr %t6342
  %r6343 = load i64, ptr %t6342
  %r6344 = call i64 @rt_vec_obj(i64 %r6343)
  store i64 %r6344, ptr %t6345
  %r6346 = load i64, ptr %t6345
  %r6347 = call i64 @rt_peek(i64 %r6346)
  store i64 %r6347, ptr %t6348
  %r6349 = load i64, ptr %t6348
  %r6350 = call i64 @rt_vec_slice(i64 %r6338,i64 %r6340,i64 %r6349)
  store i64 %r6350, ptr %t6351
  %r6352 = load i64, ptr %t6351
  ret i64 %r6352
}
define i64 @rt_box_mem(i64 %a181,i64 %a182) {
entry:
  %t6353 = alloca i64
  %t6354 = alloca i64
  %t6356 = alloca i64
  %t6360 = alloca i64
  %t6362 = alloca i64
  %t6364 = alloca i64
  %t6365 = alloca i64
  %t6370 = alloca i64
  %t6378 = alloca i64
  %t6373 = alloca i64
  %t6379 = alloca i64
  %t6381 = alloca i64
  %t6384 = alloca i64
  %t6385 = alloca i64
  %t6389 = alloca i64
  %t6392 = alloca i64
  %t6394 = alloca i64
  %t6397 = alloca i64
  %t6400 = alloca i64
  %t6406 = alloca i64
  %t6408 = alloca i64
  store i64 %a181, ptr %t6353
  store i64 %a182, ptr %t6354
  %r6355 = load i64, ptr %t6354
  store i64 %r6355, ptr %t6356
  %r6357 = load i64, ptr %t6356
  %r6358 = load i64, ptr %t6356
  %r6359 = call i64 @malloc(i64 %r6358)
  store i64 %r6359, ptr %t6360
  %r6361 = load i64, ptr %t6360
  store i64 %r6361, ptr %t6362
  %r6363 = load i64, ptr %t6362
  store i64 %r6363, ptr %t6364
  store i64 0, ptr %t6365
  %r6366 = load i64, ptr %t6364
  %r6367 = load i64, ptr %t6365
  %r6368 = icmp eq i64 %r6366, %r6367
  %r6369 = zext i1 %r6368 to i64
  store i64 %r6369, ptr %t6370
  %r6371 = load i64, ptr %t6370
  %r6372 = icmp ne i64 %r6371, 0
  store i64 zeroinitializer, ptr %t6373
  br i1 %r6372, label %L6374, label %L6376
L6374:
  %r6377 = call i64 @rt_sv_fail()
  store i64 %r6377, ptr %t6378
  store i64 0, ptr %t6373
  br label %L6376
L6376:
  store i64 10, ptr %t6379
  %r6380 = load i64, ptr %t6379
  store i64 10, ptr %t6381
  %r6382 = load i64, ptr %t6381
  %r6383 = call i64 @rt_st(i64 %r6382)
  store i64 %r6383, ptr %t6384
  store i64 1, ptr %t6385
  %r6386 = load i64, ptr %t6384
  %r6387 = load i64, ptr %t6385
  %r6388 = call i64 @rt_add(i64 %r6386, i64 %r6387)
  store i64 %r6388, ptr %t6389
  %r6390 = load i64, ptr %t6389
  %r6391 = call i64 @rt_set_st(i64 %r6380,i64 %r6390)
  store i64 %r6391, ptr %t6392
  %r6393 = load i64, ptr %t6362
  store i64 %r6393, ptr %t6394
  %r6395 = load i64, ptr %t6394
  %r6396 = load i64, ptr %t6353
  store i64 %r6396, ptr %t6397
  %r6398 = load i64, ptr %t6397
  %r6399 = load i64, ptr %t6354
  store i64 %r6399, ptr %t6400
  %r6401 = load i64, ptr %t6400
  %r6402 = load i64, ptr %t6394
  %r6403 = load i64, ptr %t6397
  %r6404 = load i64, ptr %t6400
  %r6405 = call i64 @memcpy(i64 %r6402, i64 %r6403, i64 %r6404)
  store i64 %r6405, ptr %t6406
  %r6407 = load i64, ptr %t6362
  store i64 %r6407, ptr %t6408
  %r6409 = load i64, ptr %t6408
  ret i64 %r6409
}
define i64 @rt_box_free(i64 %a183) {
entry:
  %t6410 = alloca i64
  %t6412 = alloca i64
  %t6415 = alloca i64
  %t6417 = alloca i64
  %t6420 = alloca i64
  %t6421 = alloca i64
  %t6425 = alloca i64
  %t6428 = alloca i64
  %t6429 = alloca i64
  store i64 %a183, ptr %t6410
  %r6411 = load i64, ptr %t6410
  store i64 %r6411, ptr %t6412
  %r6413 = load i64, ptr %t6412
  %r6414 = load i64, ptr %t6412
  call void @free(i64 %r6414)
  store i64 10, ptr %t6415
  %r6416 = load i64, ptr %t6415
  store i64 10, ptr %t6417
  %r6418 = load i64, ptr %t6417
  %r6419 = call i64 @rt_st(i64 %r6418)
  store i64 %r6419, ptr %t6420
  store i64 1, ptr %t6421
  %r6422 = load i64, ptr %t6420
  %r6423 = load i64, ptr %t6421
  %r6424 = call i64 @rt_sub(i64 %r6422, i64 %r6423)
  store i64 %r6424, ptr %t6425
  %r6426 = load i64, ptr %t6425
  %r6427 = call i64 @rt_set_st(i64 %r6416,i64 %r6426)
  store i64 %r6427, ptr %t6428
  store i64 0, ptr %t6429
  %r6430 = load i64, ptr %t6429
  ret i64 %r6430
}
define i64 @rt_record_box_mem(i64 %a184,i64 %a185) {
entry:
  %t6431 = alloca i64
  %t6432 = alloca i64
  %t6434 = alloca i64
  %t6435 = alloca i64
  %t6440 = alloca i64
  %t6442 = alloca i64
  %t6448 = alloca i64
  %t6449 = alloca i64
  %t6454 = alloca i64
  %t6463 = alloca i64
  %t6458 = alloca i64
  %t6465 = alloca i64
  %t6469 = alloca i64
  %t6471 = alloca i64
  %t6473 = alloca i64
  %t6474 = alloca i64
  %t6479 = alloca i64
  %t6487 = alloca i64
  %t6482 = alloca i64
  %t6488 = alloca i64
  %t6490 = alloca i64
  %t6493 = alloca i64
  %t6494 = alloca i64
  %t6498 = alloca i64
  %t6501 = alloca i64
  %t6503 = alloca i64
  %t6506 = alloca i64
  %t6509 = alloca i64
  %t6515 = alloca i64
  %t6517 = alloca i64
  store i64 %a184, ptr %t6431
  store i64 %a185, ptr %t6432
  %r6433 = load i64, ptr %t6432
  store i64 %r6433, ptr %t6434
  store i64 24, ptr %t6435
  %r6436 = load i64, ptr %t6434
  %r6437 = load i64, ptr %t6435
  %r6438 = icmp ne i64 %r6436, %r6437
  %r6439 = zext i1 %r6438 to i64
  store i64 %r6439, ptr %t6440
  %r6441 = load i64, ptr %t6440
  store i64 %r6441, ptr %t6442
  %r6443 = load i64, ptr %t6442
  %r6444 = icmp ne i64 %r6443, 0
  br i1 %r6444, label %L6445, label %L6446
L6445:
  %r6447 = load i64, ptr %t6432
  store i64 %r6447, ptr %t6448
  store i64 32, ptr %t6449
  %r6450 = load i64, ptr %t6448
  %r6451 = load i64, ptr %t6449
  %r6452 = icmp ne i64 %r6450, %r6451
  %r6453 = zext i1 %r6452 to i64
  store i64 %r6453, ptr %t6454
  %r6455 = load i64, ptr %t6454
  store i64 %r6455, ptr %t6442
  br label %L6446
L6446:
  %r6456 = load i64, ptr %t6442
  %r6457 = icmp ne i64 %r6456, 0
  store i64 zeroinitializer, ptr %t6458
  br i1 %r6457, label %L6459, label %L6461
L6459:
  %r6462 = call i64 @rt_sv_fail()
  store i64 %r6462, ptr %t6463
  store i64 0, ptr %t6458
  br label %L6461
L6461:
  %r6464 = load i64, ptr %t6432
  store i64 %r6464, ptr %t6465
  %r6466 = load i64, ptr %t6465
  %r6467 = load i64, ptr %t6465
  %r6468 = call i64 @tr_record_box_alloc(i64 %r6467)
  store i64 %r6468, ptr %t6469
  %r6470 = load i64, ptr %t6469
  store i64 %r6470, ptr %t6471
  %r6472 = load i64, ptr %t6471
  store i64 %r6472, ptr %t6473
  store i64 0, ptr %t6474
  %r6475 = load i64, ptr %t6473
  %r6476 = load i64, ptr %t6474
  %r6477 = icmp eq i64 %r6475, %r6476
  %r6478 = zext i1 %r6477 to i64
  store i64 %r6478, ptr %t6479
  %r6480 = load i64, ptr %t6479
  %r6481 = icmp ne i64 %r6480, 0
  store i64 zeroinitializer, ptr %t6482
  br i1 %r6481, label %L6483, label %L6485
L6483:
  %r6486 = call i64 @rt_sv_fail()
  store i64 %r6486, ptr %t6487
  store i64 0, ptr %t6482
  br label %L6485
L6485:
  store i64 10, ptr %t6488
  %r6489 = load i64, ptr %t6488
  store i64 10, ptr %t6490
  %r6491 = load i64, ptr %t6490
  %r6492 = call i64 @rt_st(i64 %r6491)
  store i64 %r6492, ptr %t6493
  store i64 1, ptr %t6494
  %r6495 = load i64, ptr %t6493
  %r6496 = load i64, ptr %t6494
  %r6497 = call i64 @rt_add(i64 %r6495, i64 %r6496)
  store i64 %r6497, ptr %t6498
  %r6499 = load i64, ptr %t6498
  %r6500 = call i64 @rt_set_st(i64 %r6489,i64 %r6499)
  store i64 %r6500, ptr %t6501
  %r6502 = load i64, ptr %t6471
  store i64 %r6502, ptr %t6503
  %r6504 = load i64, ptr %t6503
  %r6505 = load i64, ptr %t6431
  store i64 %r6505, ptr %t6506
  %r6507 = load i64, ptr %t6506
  %r6508 = load i64, ptr %t6432
  store i64 %r6508, ptr %t6509
  %r6510 = load i64, ptr %t6509
  %r6511 = load i64, ptr %t6503
  %r6512 = load i64, ptr %t6506
  %r6513 = load i64, ptr %t6509
  %r6514 = call i64 @memcpy(i64 %r6511, i64 %r6512, i64 %r6513)
  store i64 %r6514, ptr %t6515
  %r6516 = load i64, ptr %t6471
  store i64 %r6516, ptr %t6517
  %r6518 = load i64, ptr %t6517
  ret i64 %r6518
}
define i64 @rt_record_box_free(i64 %a186) {
entry:
  %t6519 = alloca i64
  %t6521 = alloca i64
  %t6524 = alloca i64
  %t6526 = alloca i64
  %t6529 = alloca i64
  %t6530 = alloca i64
  %t6534 = alloca i64
  %t6537 = alloca i64
  %t6538 = alloca i64
  store i64 %a186, ptr %t6519
  %r6520 = load i64, ptr %t6519
  store i64 %r6520, ptr %t6521
  %r6522 = load i64, ptr %t6521
  %r6523 = load i64, ptr %t6521
  call void @tr_record_box_release(i64 %r6523)
  store i64 10, ptr %t6524
  %r6525 = load i64, ptr %t6524
  store i64 10, ptr %t6526
  %r6527 = load i64, ptr %t6526
  %r6528 = call i64 @rt_st(i64 %r6527)
  store i64 %r6528, ptr %t6529
  store i64 1, ptr %t6530
  %r6531 = load i64, ptr %t6529
  %r6532 = load i64, ptr %t6530
  %r6533 = call i64 @rt_sub(i64 %r6531, i64 %r6532)
  store i64 %r6533, ptr %t6534
  %r6535 = load i64, ptr %t6534
  %r6536 = call i64 @rt_set_st(i64 %r6525,i64 %r6535)
  store i64 %r6536, ptr %t6537
  store i64 0, ptr %t6538
  %r6539 = load i64, ptr %t6538
  ret i64 %r6539
}
define i64 @rt_raw_alloc(i64 %a187) {
entry:
  %t6540 = alloca i64
  %t6542 = alloca i64
  %t6544 = alloca i64
  %t6546 = alloca i64
  %t6547 = alloca i64
  %t6552 = alloca i64
  %t6559 = alloca i64
  %t6555 = alloca i64
  %t6562 = alloca i64
  %t6563 = alloca i64
  %t6568 = alloca i64
  %t6576 = alloca i64
  %t6571 = alloca i64
  %t6577 = alloca i64
  %t6580 = alloca i64
  %t6585 = alloca i64
  %t6587 = alloca i64
  %t6589 = alloca i64
  %t6590 = alloca i64
  %t6595 = alloca i64
  %t6603 = alloca i64
  %t6598 = alloca i64
  %t6604 = alloca i64
  %t6606 = alloca i64
  %t6609 = alloca i64
  %t6610 = alloca i64
  %t6614 = alloca i64
  %t6617 = alloca i64
  %t6619 = alloca i64
  store i64 %a187, ptr %t6540
  %r6541 = load i64, ptr %t6540
  store i64 %r6541, ptr %t6542
  %r6543 = load i64, ptr %t6542
  store i64 %r6543, ptr %t6544
  %r6545 = load i64, ptr %t6544
  store i64 %r6545, ptr %t6546
  store i64 0, ptr %t6547
  %r6548 = load i64, ptr %t6546
  %r6549 = load i64, ptr %t6547
  %r6550 = icmp eq i64 %r6548, %r6549
  %r6551 = zext i1 %r6550 to i64
  store i64 %r6551, ptr %t6552
  %r6553 = load i64, ptr %t6552
  %r6554 = icmp ne i64 %r6553, 0
  store i64 zeroinitializer, ptr %t6555
  br i1 %r6554, label %L6556, label %L6558
L6556:
  store i64 1, ptr %t6559
  %r6560 = load i64, ptr %t6559
  store i64 %r6560, ptr %t6544
  store i64 0, ptr %t6555
  br label %L6558
L6558:
  %r6561 = load i64, ptr %t6544
  store i64 %r6561, ptr %t6562
  store i64 0, ptr %t6563
  %r6564 = load i64, ptr %t6562
  %r6565 = load i64, ptr %t6563
  %r6566 = icmp slt i64 %r6564, %r6565
  %r6567 = zext i1 %r6566 to i64
  store i64 %r6567, ptr %t6568
  %r6569 = load i64, ptr %t6568
  %r6570 = icmp ne i64 %r6569, 0
  store i64 zeroinitializer, ptr %t6571
  br i1 %r6570, label %L6572, label %L6574
L6572:
  %r6575 = call i64 @rt_sv_fail()
  store i64 %r6575, ptr %t6576
  store i64 0, ptr %t6571
  br label %L6574
L6574:
  store i64 1, ptr %t6577
  %r6578 = load i64, ptr %t6577
  %r6579 = load i64, ptr %t6544
  store i64 %r6579, ptr %t6580
  %r6581 = load i64, ptr %t6580
  %r6582 = load i64, ptr %t6577
  %r6583 = load i64, ptr %t6580
  %r6584 = call i64 @calloc(i64 %r6582, i64 %r6583)
  store i64 %r6584, ptr %t6585
  %r6586 = load i64, ptr %t6585
  store i64 %r6586, ptr %t6587
  %r6588 = load i64, ptr %t6587
  store i64 %r6588, ptr %t6589
  store i64 0, ptr %t6590
  %r6591 = load i64, ptr %t6589
  %r6592 = load i64, ptr %t6590
  %r6593 = icmp eq i64 %r6591, %r6592
  %r6594 = zext i1 %r6593 to i64
  store i64 %r6594, ptr %t6595
  %r6596 = load i64, ptr %t6595
  %r6597 = icmp ne i64 %r6596, 0
  store i64 zeroinitializer, ptr %t6598
  br i1 %r6597, label %L6599, label %L6601
L6599:
  %r6602 = call i64 @rt_sv_fail()
  store i64 %r6602, ptr %t6603
  store i64 0, ptr %t6598
  br label %L6601
L6601:
  store i64 10, ptr %t6604
  %r6605 = load i64, ptr %t6604
  store i64 10, ptr %t6606
  %r6607 = load i64, ptr %t6606
  %r6608 = call i64 @rt_st(i64 %r6607)
  store i64 %r6608, ptr %t6609
  store i64 1, ptr %t6610
  %r6611 = load i64, ptr %t6609
  %r6612 = load i64, ptr %t6610
  %r6613 = call i64 @rt_add(i64 %r6611, i64 %r6612)
  store i64 %r6613, ptr %t6614
  %r6615 = load i64, ptr %t6614
  %r6616 = call i64 @rt_set_st(i64 %r6605,i64 %r6615)
  store i64 %r6616, ptr %t6617
  %r6618 = load i64, ptr %t6587
  store i64 %r6618, ptr %t6619
  %r6620 = load i64, ptr %t6619
  ret i64 %r6620
}
define i64 @rt_raw_free(i64 %a188) {
entry:
  %t6621 = alloca i64
  %t6623 = alloca i64
  %t6626 = alloca i64
  %t6628 = alloca i64
  %t6631 = alloca i64
  %t6632 = alloca i64
  %t6636 = alloca i64
  %t6639 = alloca i64
  %t6640 = alloca i64
  store i64 %a188, ptr %t6621
  %r6622 = load i64, ptr %t6621
  store i64 %r6622, ptr %t6623
  %r6624 = load i64, ptr %t6623
  %r6625 = load i64, ptr %t6623
  call void @free(i64 %r6625)
  store i64 10, ptr %t6626
  %r6627 = load i64, ptr %t6626
  store i64 10, ptr %t6628
  %r6629 = load i64, ptr %t6628
  %r6630 = call i64 @rt_st(i64 %r6629)
  store i64 %r6630, ptr %t6631
  store i64 1, ptr %t6632
  %r6633 = load i64, ptr %t6631
  %r6634 = load i64, ptr %t6632
  %r6635 = call i64 @rt_sub(i64 %r6633, i64 %r6634)
  store i64 %r6635, ptr %t6636
  %r6637 = load i64, ptr %t6636
  %r6638 = call i64 @rt_set_st(i64 %r6627,i64 %r6637)
  store i64 %r6638, ptr %t6639
  store i64 0, ptr %t6640
  %r6641 = load i64, ptr %t6640
  ret i64 %r6641
}
define i64 @rt_raw_read8(i64 %a189) {
entry:
  %t6642 = alloca i64
  %t6644 = alloca i64
  %t6647 = alloca i64
  store i64 %a189, ptr %t6642
  %r6643 = load i64, ptr %t6642
  store i64 %r6643, ptr %t6644
  %r6645 = load i64, ptr %t6644
  %r6646 = call i64 @rt_peek8(i64 %r6645)
  store i64 %r6646, ptr %t6647
  %r6648 = load i64, ptr %t6647
  ret i64 %r6648
}
define i64 @rt_raw_write8(i64 %a190,i64 %a191) {
entry:
  %t6649 = alloca i64
  %t6650 = alloca i64
  %t6652 = alloca i64
  %t6655 = alloca i64
  %t6658 = alloca i64
  %t6659 = alloca i64
  store i64 %a190, ptr %t6649
  store i64 %a191, ptr %t6650
  %r6651 = load i64, ptr %t6649
  store i64 %r6651, ptr %t6652
  %r6653 = load i64, ptr %t6652
  %r6654 = load i64, ptr %t6650
  store i64 %r6654, ptr %t6655
  %r6656 = load i64, ptr %t6655
  %r6657 = call i64 @rt_poke8(i64 %r6653,i64 %r6656)
  store i64 %r6657, ptr %t6658
  store i64 0, ptr %t6659
  %r6660 = load i64, ptr %t6659
  ret i64 %r6660
}
define i64 @rt_raw_read64(i64 %a192) {
entry:
  %t6661 = alloca i64
  %t6663 = alloca i64
  %t6666 = alloca i64
  store i64 %a192, ptr %t6661
  %r6662 = load i64, ptr %t6661
  store i64 %r6662, ptr %t6663
  %r6664 = load i64, ptr %t6663
  %r6665 = call i64 @rt_peek(i64 %r6664)
  store i64 %r6665, ptr %t6666
  %r6667 = load i64, ptr %t6666
  ret i64 %r6667
}
define i64 @rt_raw_write64(i64 %a193,i64 %a194) {
entry:
  %t6668 = alloca i64
  %t6669 = alloca i64
  %t6671 = alloca i64
  %t6674 = alloca i64
  %t6677 = alloca i64
  %t6678 = alloca i64
  store i64 %a193, ptr %t6668
  store i64 %a194, ptr %t6669
  %r6670 = load i64, ptr %t6668
  store i64 %r6670, ptr %t6671
  %r6672 = load i64, ptr %t6671
  %r6673 = load i64, ptr %t6669
  store i64 %r6673, ptr %t6674
  %r6675 = load i64, ptr %t6674
  %r6676 = call i64 @rt_poke(i64 %r6672,i64 %r6675)
  store i64 %r6676, ptr %t6677
  store i64 0, ptr %t6678
  %r6679 = load i64, ptr %t6678
  ret i64 %r6679
}
define i64 @rt_raw_copy(i64 %a195,i64 %a196,i64 %a197) {
entry:
  %t6680 = alloca i64
  %t6681 = alloca i64
  %t6682 = alloca i64
  %t6684 = alloca i64
  %t6687 = alloca i64
  %t6690 = alloca i64
  %t6696 = alloca i64
  %t6697 = alloca i64
  store i64 %a195, ptr %t6680
  store i64 %a196, ptr %t6681
  store i64 %a197, ptr %t6682
  %r6683 = load i64, ptr %t6680
  store i64 %r6683, ptr %t6684
  %r6685 = load i64, ptr %t6684
  %r6686 = load i64, ptr %t6681
  store i64 %r6686, ptr %t6687
  %r6688 = load i64, ptr %t6687
  %r6689 = load i64, ptr %t6682
  store i64 %r6689, ptr %t6690
  %r6691 = load i64, ptr %t6690
  %r6692 = load i64, ptr %t6684
  %r6693 = load i64, ptr %t6687
  %r6694 = load i64, ptr %t6690
  %r6695 = call i64 @memmove(i64 %r6692, i64 %r6693, i64 %r6694)
  store i64 %r6695, ptr %t6696
  store i64 0, ptr %t6697
  %r6698 = load i64, ptr %t6697
  ret i64 %r6698
}
define i64 @rt_raw_string_addr(i64 %a198) {
entry:
  %t6699 = alloca i64
  %t6701 = alloca i64
  %t6704 = alloca i64
  %t6706 = alloca i64
  %t6709 = alloca i64
  %t6712 = alloca i64
  store i64 %a198, ptr %t6699
  %r6700 = load i64, ptr %t6699
  store i64 %r6700, ptr %t6701
  %r6702 = load i64, ptr %t6701
  %r6703 = call i64 @rt_sv_obj(i64 %r6702)
  store i64 %r6703, ptr %t6704
  %r6705 = load i64, ptr %t6704
  store i64 2, ptr %t6706
  %r6707 = load i64, ptr %t6706
  %r6708 = call i64 @rt_at(i64 %r6705,i64 %r6707)
  store i64 %r6708, ptr %t6709
  %r6710 = load i64, ptr %t6709
  %r6711 = call i64 @rt_peek(i64 %r6710)
  store i64 %r6711, ptr %t6712
  %r6713 = load i64, ptr %t6712
  ret i64 %r6713
}
define i64 @rt_raw_string_from(i64 %a199,i64 %a200) {
entry:
  %t6714 = alloca i64
  %t6715 = alloca i64
  %t6717 = alloca i64
  %t6718 = alloca i64
  %t6723 = alloca i64
  %t6731 = alloca i64
  %t6726 = alloca i64
  %t6733 = alloca i64
  %t6735 = alloca i64
  %t6737 = alloca i64
  %t6738 = alloca i64
  %t6743 = alloca i64
  %t6751 = alloca i64
  %t6754 = alloca i64
  %t6756 = alloca i64
  %t6758 = alloca i64
  %t6761 = alloca i64
  %t6764 = alloca i64
  %t6766 = alloca i64
  %t6768 = alloca i64
  %t6771 = alloca i64
  %t6774 = alloca i64
  %t6777 = alloca i64
  %t6780 = alloca i64
  %t6786 = alloca i64
  %t6788 = alloca i64
  %t6791 = alloca i64
  %t6794 = alloca i64
  %t6746 = alloca i64
  %t6796 = alloca i64
  store i64 %a199, ptr %t6714
  store i64 %a200, ptr %t6715
  %r6716 = load i64, ptr %t6715
  store i64 %r6716, ptr %t6717
  store i64 0, ptr %t6718
  %r6719 = load i64, ptr %t6717
  %r6720 = load i64, ptr %t6718
  %r6721 = icmp slt i64 %r6719, %r6720
  %r6722 = zext i1 %r6721 to i64
  store i64 %r6722, ptr %t6723
  %r6724 = load i64, ptr %t6723
  %r6725 = icmp ne i64 %r6724, 0
  store i64 zeroinitializer, ptr %t6726
  br i1 %r6725, label %L6727, label %L6729
L6727:
  %r6730 = call i64 @rt_sv_fail()
  store i64 %r6730, ptr %t6731
  store i64 0, ptr %t6726
  br label %L6729
L6729:
  %r6732 = call i64 @rt_str_new()
  store i64 %r6732, ptr %t6733
  %r6734 = load i64, ptr %t6733
  store i64 %r6734, ptr %t6735
  %r6736 = load i64, ptr %t6715
  store i64 %r6736, ptr %t6737
  store i64 0, ptr %t6738
  %r6739 = load i64, ptr %t6737
  %r6740 = load i64, ptr %t6738
  %r6741 = icmp ne i64 %r6739, %r6740
  %r6742 = zext i1 %r6741 to i64
  store i64 %r6742, ptr %t6743
  %r6744 = load i64, ptr %t6743
  %r6745 = icmp ne i64 %r6744, 0
  store i64 zeroinitializer, ptr %t6746
  br i1 %r6745, label %L6747, label %L6749
L6747:
  %r6750 = load i64, ptr %t6735
  store i64 %r6750, ptr %t6751
  %r6752 = load i64, ptr %t6751
  %r6753 = call i64 @rt_sv_obj(i64 %r6752)
  store i64 %r6753, ptr %t6754
  %r6755 = load i64, ptr %t6754
  store i64 %r6755, ptr %t6756
  %r6757 = load i64, ptr %t6756
  store i64 %r6757, ptr %t6758
  %r6759 = load i64, ptr %t6758
  %r6760 = load i64, ptr %t6715
  store i64 %r6760, ptr %t6761
  %r6762 = load i64, ptr %t6761
  %r6763 = call i64 @rt_s_reserve(i64 %r6759,i64 %r6762)
  store i64 %r6763, ptr %t6764
  %r6765 = load i64, ptr %t6756
  store i64 %r6765, ptr %t6766
  %r6767 = load i64, ptr %t6766
  store i64 2, ptr %t6768
  %r6769 = load i64, ptr %t6768
  %r6770 = call i64 @rt_at(i64 %r6767,i64 %r6769)
  store i64 %r6770, ptr %t6771
  %r6772 = load i64, ptr %t6771
  %r6773 = call i64 @rt_peek(i64 %r6772)
  store i64 %r6773, ptr %t6774
  %r6775 = load i64, ptr %t6774
  %r6776 = load i64, ptr %t6714
  store i64 %r6776, ptr %t6777
  %r6778 = load i64, ptr %t6777
  %r6779 = load i64, ptr %t6715
  store i64 %r6779, ptr %t6780
  %r6781 = load i64, ptr %t6780
  %r6782 = load i64, ptr %t6774
  %r6783 = load i64, ptr %t6777
  %r6784 = load i64, ptr %t6780
  %r6785 = call i64 @memcpy(i64 %r6782, i64 %r6783, i64 %r6784)
  store i64 %r6785, ptr %t6786
  %r6787 = load i64, ptr %t6756
  store i64 %r6787, ptr %t6788
  %r6789 = load i64, ptr %t6788
  %r6790 = load i64, ptr %t6715
  store i64 %r6790, ptr %t6791
  %r6792 = load i64, ptr %t6791
  %r6793 = call i64 @rt_poke(i64 %r6789,i64 %r6792)
  store i64 %r6793, ptr %t6794
  store i64 0, ptr %t6746
  br label %L6749
L6749:
  %r6795 = load i64, ptr %t6735
  store i64 %r6795, ptr %t6796
  %r6797 = load i64, ptr %t6796
  ret i64 %r6797
}
define i64 @rt_fn_copy(i64 %a201) {
entry:
  %t6798 = alloca i64
  %t6800 = alloca i64
  %t6801 = alloca i64
  %t6806 = alloca i64
  %t6808 = alloca i64
  %t6814 = alloca i64
  %t6815 = alloca i64
  %t6820 = alloca i64
  %t6829 = alloca i64
  %t6824 = alloca i64
  %t6833 = alloca i64
  %t6834 = alloca i64
  %t6838 = alloca i64
  %t6841 = alloca i64
  %t6842 = alloca i64
  %t6846 = alloca i64
  %t6849 = alloca i64
  %t6850 = alloca i64
  %t6854 = alloca i64
  %t6857 = alloca i64
  %t6859 = alloca i64
  store i64 %a201, ptr %t6798
  %r6799 = load i64, ptr %t6798
  store i64 %r6799, ptr %t6800
  store i64 0, ptr %t6801
  %r6802 = load i64, ptr %t6800
  %r6803 = load i64, ptr %t6801
  %r6804 = icmp eq i64 %r6802, %r6803
  %r6805 = zext i1 %r6804 to i64
  store i64 %r6805, ptr %t6806
  %r6807 = load i64, ptr %t6806
  store i64 %r6807, ptr %t6808
  %r6809 = load i64, ptr %t6808
  %r6810 = icmp ne i64 %r6809, 0
  br i1 %r6810, label %L6812, label %L6811
L6811:
  %r6813 = load i64, ptr %t6798
  store i64 %r6813, ptr %t6814
  store i64 -1, ptr %t6815
  %r6816 = load i64, ptr %t6814
  %r6817 = load i64, ptr %t6815
  %r6818 = icmp eq i64 %r6816, %r6817
  %r6819 = zext i1 %r6818 to i64
  store i64 %r6819, ptr %t6820
  %r6821 = load i64, ptr %t6820
  store i64 %r6821, ptr %t6808
  br label %L6812
L6812:
  %r6822 = load i64, ptr %t6808
  %r6823 = icmp ne i64 %r6822, 0
  store i64 zeroinitializer, ptr %t6824
  br i1 %r6823, label %L6825, label %L6827
L6825:
  %r6828 = load i64, ptr %t6798
  store i64 %r6828, ptr %t6829
  %r6830 = load i64, ptr %t6829
  ret i64 %r6830
L6831:
  store i64 0, ptr %t6824
  br label %L6827
L6827:
  %r6832 = load i64, ptr %t6798
  store i64 %r6832, ptr %t6833
  store i64 8, ptr %t6834
  %r6835 = load i64, ptr %t6833
  %r6836 = load i64, ptr %t6834
  %r6837 = call i64 @rt_add(i64 %r6835, i64 %r6836)
  store i64 %r6837, ptr %t6838
  %r6839 = load i64, ptr %t6838
  %r6840 = load i64, ptr %t6798
  store i64 %r6840, ptr %t6841
  store i64 8, ptr %t6842
  %r6843 = load i64, ptr %t6841
  %r6844 = load i64, ptr %t6842
  %r6845 = call i64 @rt_add(i64 %r6843, i64 %r6844)
  store i64 %r6845, ptr %t6846
  %r6847 = load i64, ptr %t6846
  %r6848 = call i64 @rt_peek(i64 %r6847)
  store i64 %r6848, ptr %t6849
  store i64 1, ptr %t6850
  %r6851 = load i64, ptr %t6849
  %r6852 = load i64, ptr %t6850
  %r6853 = call i64 @rt_add(i64 %r6851, i64 %r6852)
  store i64 %r6853, ptr %t6854
  %r6855 = load i64, ptr %t6854
  %r6856 = call i64 @rt_poke(i64 %r6839,i64 %r6855)
  store i64 %r6856, ptr %t6857
  %r6858 = load i64, ptr %t6798
  store i64 %r6858, ptr %t6859
  %r6860 = load i64, ptr %t6859
  ret i64 %r6860
}
define i64 @rt_fn_free(i64 %a202) {
entry:
  %t6861 = alloca i64
  %t6863 = alloca i64
  %t6864 = alloca i64
  %t6869 = alloca i64
  %t6871 = alloca i64
  %t6877 = alloca i64
  %t6878 = alloca i64
  %t6883 = alloca i64
  %t6891 = alloca i64
  %t6887 = alloca i64
  %t6895 = alloca i64
  %t6896 = alloca i64
  %t6900 = alloca i64
  %t6903 = alloca i64
  %t6904 = alloca i64
  %t6908 = alloca i64
  %t6910 = alloca i64
  %t6912 = alloca i64
  %t6913 = alloca i64
  %t6918 = alloca i64
  %t6926 = alloca i64
  %t6927 = alloca i64
  %t6931 = alloca i64
  %t6934 = alloca i64
  %t6937 = alloca i64
  %t6938 = alloca i64
  %t6921 = alloca i64
  %t6942 = alloca i64
  %t6943 = alloca i64
  %t6947 = alloca i64
  %t6950 = alloca i64
  %t6952 = alloca i64
  %t6954 = alloca i64
  %t6955 = alloca i64
  %t6960 = alloca i64
  %t6968 = alloca i64
  %t6971 = alloca i64
  %t6973 = alloca i64
  %t6963 = alloca i64
  %t6979 = alloca i64
  %t6982 = alloca i64
  store i64 %a202, ptr %t6861
  %r6862 = load i64, ptr %t6861
  store i64 %r6862, ptr %t6863
  store i64 0, ptr %t6864
  %r6865 = load i64, ptr %t6863
  %r6866 = load i64, ptr %t6864
  %r6867 = icmp eq i64 %r6865, %r6866
  %r6868 = zext i1 %r6867 to i64
  store i64 %r6868, ptr %t6869
  %r6870 = load i64, ptr %t6869
  store i64 %r6870, ptr %t6871
  %r6872 = load i64, ptr %t6871
  %r6873 = icmp ne i64 %r6872, 0
  br i1 %r6873, label %L6875, label %L6874
L6874:
  %r6876 = load i64, ptr %t6861
  store i64 %r6876, ptr %t6877
  store i64 -1, ptr %t6878
  %r6879 = load i64, ptr %t6877
  %r6880 = load i64, ptr %t6878
  %r6881 = icmp eq i64 %r6879, %r6880
  %r6882 = zext i1 %r6881 to i64
  store i64 %r6882, ptr %t6883
  %r6884 = load i64, ptr %t6883
  store i64 %r6884, ptr %t6871
  br label %L6875
L6875:
  %r6885 = load i64, ptr %t6871
  %r6886 = icmp ne i64 %r6885, 0
  store i64 zeroinitializer, ptr %t6887
  br i1 %r6886, label %L6888, label %L6890
L6888:
  store i64 0, ptr %t6891
  %r6892 = load i64, ptr %t6891
  ret i64 %r6892
L6893:
  store i64 0, ptr %t6887
  br label %L6890
L6890:
  %r6894 = load i64, ptr %t6861
  store i64 %r6894, ptr %t6895
  store i64 8, ptr %t6896
  %r6897 = load i64, ptr %t6895
  %r6898 = load i64, ptr %t6896
  %r6899 = call i64 @rt_add(i64 %r6897, i64 %r6898)
  store i64 %r6899, ptr %t6900
  %r6901 = load i64, ptr %t6900
  %r6902 = call i64 @rt_peek(i64 %r6901)
  store i64 %r6902, ptr %t6903
  store i64 1, ptr %t6904
  %r6905 = load i64, ptr %t6903
  %r6906 = load i64, ptr %t6904
  %r6907 = call i64 @rt_sub(i64 %r6905, i64 %r6906)
  store i64 %r6907, ptr %t6908
  %r6909 = load i64, ptr %t6908
  store i64 %r6909, ptr %t6910
  %r6911 = load i64, ptr %t6910
  store i64 %r6911, ptr %t6912
  store i64 0, ptr %t6913
  %r6914 = load i64, ptr %t6912
  %r6915 = load i64, ptr %t6913
  %r6916 = icmp sgt i64 %r6914, %r6915
  %r6917 = zext i1 %r6916 to i64
  store i64 %r6917, ptr %t6918
  %r6919 = load i64, ptr %t6918
  %r6920 = icmp ne i64 %r6919, 0
  store i64 zeroinitializer, ptr %t6921
  br i1 %r6920, label %L6922, label %L6924
L6922:
  %r6925 = load i64, ptr %t6861
  store i64 %r6925, ptr %t6926
  store i64 8, ptr %t6927
  %r6928 = load i64, ptr %t6926
  %r6929 = load i64, ptr %t6927
  %r6930 = call i64 @rt_add(i64 %r6928, i64 %r6929)
  store i64 %r6930, ptr %t6931
  %r6932 = load i64, ptr %t6931
  %r6933 = load i64, ptr %t6910
  store i64 %r6933, ptr %t6934
  %r6935 = load i64, ptr %t6934
  %r6936 = call i64 @rt_poke(i64 %r6932,i64 %r6935)
  store i64 %r6936, ptr %t6937
  store i64 0, ptr %t6938
  %r6939 = load i64, ptr %t6938
  ret i64 %r6939
L6940:
  store i64 0, ptr %t6921
  br label %L6924
L6924:
  %r6941 = load i64, ptr %t6861
  store i64 %r6941, ptr %t6942
  store i64 16, ptr %t6943
  %r6944 = load i64, ptr %t6942
  %r6945 = load i64, ptr %t6943
  %r6946 = call i64 @rt_add(i64 %r6944, i64 %r6945)
  store i64 %r6946, ptr %t6947
  %r6948 = load i64, ptr %t6947
  %r6949 = call i64 @rt_peek(i64 %r6948)
  store i64 %r6949, ptr %t6950
  %r6951 = load i64, ptr %t6950
  store i64 %r6951, ptr %t6952
  %r6953 = load i64, ptr %t6952
  store i64 %r6953, ptr %t6954
  store i64 0, ptr %t6955
  %r6956 = load i64, ptr %t6954
  %r6957 = load i64, ptr %t6955
  %r6958 = icmp ne i64 %r6956, %r6957
  %r6959 = zext i1 %r6958 to i64
  store i64 %r6959, ptr %t6960
  %r6961 = load i64, ptr %t6960
  %r6962 = icmp ne i64 %r6961, 0
  store i64 zeroinitializer, ptr %t6963
  br i1 %r6962, label %L6964, label %L6966
L6964:
  %r6967 = load i64, ptr %t6952
  store i64 %r6967, ptr %t6968
  %r6969 = load i64, ptr %t6968
  %r6970 = load i64, ptr %t6861
  store i64 %r6970, ptr %t6971
  %r6972 = load i64, ptr %t6971
  store i64 0, ptr %t6973
  %r6974 = load i64, ptr %t6973
  %r6975 = load i64, ptr %t6968
  %r6976 = load i64, ptr %t6971
  %r6977 = load i64, ptr %t6973
  call void @tr_call2v(i64 %r6975, i64 %r6976, i64 %r6977)
  store i64 0, ptr %t6963
  br label %L6966
L6966:
  %r6978 = load i64, ptr %t6861
  store i64 %r6978, ptr %t6979
  %r6980 = load i64, ptr %t6979
  %r6981 = call i64 @rt_box_free(i64 %r6980)
  store i64 %r6981, ptr %t6982
  %r6983 = load i64, ptr %t6982
  ret i64 %r6983
}
define i64 @rt_set_hooks(i64 %a203,i64 %a204) {
entry:
  %t6984 = alloca i64
  %t6985 = alloca i64
  %t6986 = alloca i64
  %t6989 = alloca i64
  %t6992 = alloca i64
  %t6993 = alloca i64
  %t6996 = alloca i64
  %t6999 = alloca i64
  store i64 %a203, ptr %t6984
  store i64 %a204, ptr %t6985
  store i64 11, ptr %t6986
  %r6987 = load i64, ptr %t6986
  %r6988 = load i64, ptr %t6984
  store i64 %r6988, ptr %t6989
  %r6990 = load i64, ptr %t6989
  %r6991 = call i64 @rt_set_st(i64 %r6987,i64 %r6990)
  store i64 %r6991, ptr %t6992
  store i64 12, ptr %t6993
  %r6994 = load i64, ptr %t6993
  %r6995 = load i64, ptr %t6985
  store i64 %r6995, ptr %t6996
  %r6997 = load i64, ptr %t6996
  %r6998 = call i64 @rt_set_st(i64 %r6994,i64 %r6997)
  store i64 %r6998, ptr %t6999
  ret i64 0
}
define i64 @rt_export_enter(i64 %a205,i64 %a206) {
entry:
  %t7000 = alloca i64
  %t7001 = alloca i64
  %t7002 = alloca i64
  %t7005 = alloca i64
  %t7006 = alloca i64
  %t7011 = alloca i64
  %t7018 = alloca i64
  %t7014 = alloca i64
  %t7022 = alloca i64
  %t7025 = alloca i64
  %t7028 = alloca i64
  %t7029 = alloca i64
  store i64 %a205, ptr %t7000
  store i64 %a206, ptr %t7001
  store i64 11, ptr %t7002
  %r7003 = load i64, ptr %t7002
  %r7004 = call i64 @rt_st(i64 %r7003)
  store i64 %r7004, ptr %t7005
  store i64 0, ptr %t7006
  %r7007 = load i64, ptr %t7005
  %r7008 = load i64, ptr %t7006
  %r7009 = icmp ne i64 %r7007, %r7008
  %r7010 = zext i1 %r7009 to i64
  store i64 %r7010, ptr %t7011
  %r7012 = load i64, ptr %t7011
  %r7013 = icmp ne i64 %r7012, 0
  store i64 zeroinitializer, ptr %t7014
  br i1 %r7013, label %L7015, label %L7017
L7015:
  store i64 0, ptr %t7018
  %r7019 = load i64, ptr %t7018
  ret i64 %r7019
L7020:
  store i64 0, ptr %t7014
  br label %L7017
L7017:
  %r7021 = load i64, ptr %t7000
  store i64 %r7021, ptr %t7022
  %r7023 = load i64, ptr %t7022
  %r7024 = load i64, ptr %t7001
  store i64 %r7024, ptr %t7025
  %r7026 = load i64, ptr %t7025
  %r7027 = call i64 @rt_set_hooks(i64 %r7023,i64 %r7026)
  store i64 %r7027, ptr %t7028
  store i64 1, ptr %t7029
  %r7030 = load i64, ptr %t7029
  ret i64 %r7030
}
define i64 @rt_export_leave(i64 %a207) {
entry:
  %t7031 = alloca i64
  %t7033 = alloca i64
  %t7034 = alloca i64
  %t7039 = alloca i64
  %t7042 = alloca i64
  %t7047 = alloca i64
  %t7050 = alloca i64
  %t7051 = alloca i64
  %t7056 = alloca i64
  %t7058 = alloca i64
  %t7063 = alloca i64
  %t7066 = alloca i64
  %t7067 = alloca i64
  %t7072 = alloca i64
  %t7075 = alloca i64
  %t7080 = alloca i64
  %t7083 = alloca i64
  %t7084 = alloca i64
  %t7089 = alloca i64
  %t7098 = alloca i64
  %t7100 = alloca i64
  %t7102 = alloca i64
  %t7103 = alloca i64
  %t7108 = alloca i64
  %t7116 = alloca i64
  %t7111 = alloca i64
  %t7093 = alloca i64
  %t7119 = alloca i64
  %t7120 = alloca i64
  %t7122 = alloca i64
  %t7127 = alloca i64
  %t7128 = alloca i64
  %t7133 = alloca i64
  %t7137 = alloca i64
  %t7139 = alloca i64
  %t7142 = alloca i64
  %t7143 = alloca i64
  %t7147 = alloca i64
  store i64 %a207, ptr %t7031
  %r7032 = load i64, ptr %t7031
  store i64 %r7032, ptr %t7033
  store i64 0, ptr %t7034
  %r7035 = load i64, ptr %t7033
  %r7036 = load i64, ptr %t7034
  %r7037 = icmp eq i64 %r7035, %r7036
  %r7038 = zext i1 %r7037 to i64
  store i64 %r7038, ptr %t7039
  %r7040 = load i64, ptr %t7039
  %r7041 = icmp ne i64 %r7040, 0
  store i64 zeroinitializer, ptr %t7042
  br i1 %r7041, label %L7043, label %L7045
L7043:
  ret i64 0
L7046:
  store i64 0, ptr %t7042
  br label %L7045
L7045:
  store i64 4, ptr %t7047
  %r7048 = load i64, ptr %t7047
  %r7049 = call i64 @rt_st(i64 %r7048)
  store i64 %r7049, ptr %t7050
  store i64 0, ptr %t7051
  %r7052 = load i64, ptr %t7050
  %r7053 = load i64, ptr %t7051
  %r7054 = icmp ne i64 %r7052, %r7053
  %r7055 = zext i1 %r7054 to i64
  store i64 %r7055, ptr %t7056
  %r7057 = load i64, ptr %t7056
  store i64 %r7057, ptr %t7058
  %r7059 = load i64, ptr %t7058
  %r7060 = icmp ne i64 %r7059, 0
  br i1 %r7060, label %L7062, label %L7061
L7061:
  store i64 9, ptr %t7063
  %r7064 = load i64, ptr %t7063
  %r7065 = call i64 @rt_st(i64 %r7064)
  store i64 %r7065, ptr %t7066
  store i64 0, ptr %t7067
  %r7068 = load i64, ptr %t7066
  %r7069 = load i64, ptr %t7067
  %r7070 = icmp ne i64 %r7068, %r7069
  %r7071 = zext i1 %r7070 to i64
  store i64 %r7071, ptr %t7072
  %r7073 = load i64, ptr %t7072
  store i64 %r7073, ptr %t7058
  br label %L7062
L7062:
  %r7074 = load i64, ptr %t7058
  store i64 %r7074, ptr %t7075
  %r7076 = load i64, ptr %t7075
  %r7077 = icmp ne i64 %r7076, 0
  br i1 %r7077, label %L7079, label %L7078
L7078:
  store i64 10, ptr %t7080
  %r7081 = load i64, ptr %t7080
  %r7082 = call i64 @rt_st(i64 %r7081)
  store i64 %r7082, ptr %t7083
  store i64 0, ptr %t7084
  %r7085 = load i64, ptr %t7083
  %r7086 = load i64, ptr %t7084
  %r7087 = icmp ne i64 %r7085, %r7086
  %r7088 = zext i1 %r7087 to i64
  store i64 %r7088, ptr %t7089
  %r7090 = load i64, ptr %t7089
  store i64 %r7090, ptr %t7075
  br label %L7079
L7079:
  %r7091 = load i64, ptr %t7075
  %r7092 = icmp ne i64 %r7091, 0
  store i64 zeroinitializer, ptr %t7093
  br i1 %r7092, label %L7094, label %L7096
L7094:
  %r7097 = call i64 @tr_stats_wanted()
  store i64 %r7097, ptr %t7098
  %r7099 = load i64, ptr %t7098
  store i64 %r7099, ptr %t7100
  %r7101 = load i64, ptr %t7100
  store i64 %r7101, ptr %t7102
  store i64 0, ptr %t7103
  %r7104 = load i64, ptr %t7102
  %r7105 = load i64, ptr %t7103
  %r7106 = icmp ne i64 %r7104, %r7105
  %r7107 = zext i1 %r7106 to i64
  store i64 %r7107, ptr %t7108
  %r7109 = load i64, ptr %t7108
  %r7110 = icmp ne i64 %r7109, 0
  store i64 zeroinitializer, ptr %t7111
  br i1 %r7110, label %L7112, label %L7114
L7112:
  %r7115 = call i64 @rt_report_leak()
  store i64 %r7115, ptr %t7116
  store i64 0, ptr %t7111
  br label %L7114
L7114:
  %r7117 = load i64, ptr %t7111
  store i64 %r7117, ptr %t7093
  br label %L7096
L7096:
  %r7118 = call i64 @rt_free_tables()
  store i64 %r7118, ptr %t7119
  store i64 0, ptr %t7120
  %r7121 = load i64, ptr %t7120
  store i64 %r7121, ptr %t7122
  br label %L7123
L7123:
  %r7126 = load i64, ptr %t7122
  store i64 %r7126, ptr %t7127
  store i64 16, ptr %t7128
  %r7129 = load i64, ptr %t7127
  %r7130 = load i64, ptr %t7128
  %r7131 = icmp slt i64 %r7129, %r7130
  %r7132 = zext i1 %r7131 to i64
  store i64 %r7132, ptr %t7133
  %r7134 = load i64, ptr %t7133
  %r7135 = icmp ne i64 %r7134, 0
  br i1 %r7135, label %L7124, label %L7125
L7124:
  %r7136 = load i64, ptr %t7122
  store i64 %r7136, ptr %t7137
  %r7138 = load i64, ptr %t7137
  store i64 0, ptr %t7139
  %r7140 = load i64, ptr %t7139
  %r7141 = call i64 @rt_set_st(i64 %r7138,i64 %r7140)
  store i64 %r7141, ptr %t7142
  store i64 1, ptr %t7143
  %r7144 = load i64, ptr %t7122
  %r7145 = load i64, ptr %t7143
  %r7146 = call i64 @rt_add(i64 %r7144, i64 %r7145)
  store i64 %r7146, ptr %t7147
  %r7148 = load i64, ptr %t7147
  store i64 %r7148, ptr %t7122
  br label %L7123
L7125:
  ret i64 0
}
define i64 @rt_runtime_init() {
entry:
  %t7150 = alloca i64
  %t7152 = alloca i64
  %t7154 = alloca i64
  %t7155 = alloca i64
  %t7160 = alloca i64
  %t7167 = alloca i64
  %t7169 = alloca i64
  %t7172 = alloca i64
  %t7173 = alloca i64
  %t7175 = alloca i64
  %t7178 = alloca i64
  %t7163 = alloca i64
  %r7149 = call i64 @tr_stats_wanted()
  store i64 %r7149, ptr %t7150
  %r7151 = load i64, ptr %t7150
  store i64 %r7151, ptr %t7152
  %r7153 = load i64, ptr %t7152
  store i64 %r7153, ptr %t7154
  store i64 0, ptr %t7155
  %r7156 = load i64, ptr %t7154
  %r7157 = load i64, ptr %t7155
  %r7158 = icmp ne i64 %r7156, %r7157
  %r7159 = zext i1 %r7158 to i64
  store i64 %r7159, ptr %t7160
  %r7161 = load i64, ptr %t7160
  %r7162 = icmp ne i64 %r7161, 0
  store i64 zeroinitializer, ptr %t7163
  br i1 %r7162, label %L7164, label %L7166
L7164:
  store i64 13, ptr %t7167
  %r7168 = load i64, ptr %t7167
  store i64 1, ptr %t7169
  %r7170 = load i64, ptr %t7169
  %r7171 = call i64 @rt_set_st(i64 %r7168,i64 %r7170)
  store i64 %r7171, ptr %t7172
  store i64 3, ptr %t7173
  %r7174 = load i64, ptr %t7173
  store i64 1, ptr %t7175
  %r7176 = load i64, ptr %t7175
  %r7177 = call i64 @rt_set_shared(i64 %r7174,i64 %r7176)
  store i64 %r7177, ptr %t7178
  store i64 0, ptr %t7163
  br label %L7166
L7166:
  call void @tr_at_exit()
  ret i64 0
}
define i64 @rt_set_stats(i64 %a208) {
entry:
  %t7179 = alloca i64
  %t7180 = alloca i64
  %t7183 = alloca i64
  %t7186 = alloca i64
  store i64 %a208, ptr %t7179
  store i64 13, ptr %t7180
  %r7181 = load i64, ptr %t7180
  %r7182 = load i64, ptr %t7179
  store i64 %r7182, ptr %t7183
  %r7184 = load i64, ptr %t7183
  %r7185 = call i64 @rt_set_st(i64 %r7181,i64 %r7184)
  store i64 %r7185, ptr %t7186
  ret i64 0
}
define i64 @rt_runtime_finish() {
entry:
  %t7188 = alloca i64
  %t7189 = alloca i64
  %t7192 = alloca i64
  %t7193 = alloca i64
  %t7198 = alloca i64
  %t7201 = alloca i64
  %t7207 = alloca i64
  %t7208 = alloca i64
  %t7211 = alloca i64
  %t7214 = alloca i64
  %t7216 = alloca i64
  %t7217 = alloca i64
  %t7220 = alloca i64
  %t7223 = alloca i64
  %t7225 = alloca i64
  %t7226 = alloca i64
  %t7229 = alloca i64
  %t7232 = alloca i64
  %t7234 = alloca i64
  %t7235 = alloca i64
  %t7238 = alloca i64
  %t7241 = alloca i64
  %t7243 = alloca i64
  %t7244 = alloca i64
  %t7247 = alloca i64
  %t7250 = alloca i64
  %t7251 = alloca i64
  %t7254 = alloca i64
  %r7187 = call i64 @rt_clear_string_cache()
  store i64 %r7187, ptr %t7188
  store i64 13, ptr %t7189
  %r7190 = load i64, ptr %t7189
  %r7191 = call i64 @rt_st(i64 %r7190)
  store i64 %r7191, ptr %t7192
  store i64 0, ptr %t7193
  %r7194 = load i64, ptr %t7192
  %r7195 = load i64, ptr %t7193
  %r7196 = icmp eq i64 %r7194, %r7195
  %r7197 = zext i1 %r7196 to i64
  store i64 %r7197, ptr %t7198
  %r7199 = load i64, ptr %t7198
  %r7200 = icmp ne i64 %r7199, 0
  store i64 zeroinitializer, ptr %t7201
  br i1 %r7200, label %L7202, label %L7204
L7202:
  ret i64 0
L7205:
  store i64 0, ptr %t7201
  br label %L7204
L7204:
  %r7206 = call i64 @rt_m_stats_a()
  store i64 %r7206, ptr %t7207
  store i64 4, ptr %t7208
  %r7209 = load i64, ptr %t7208
  %r7210 = call i64 @rt_st(i64 %r7209)
  store i64 %r7210, ptr %t7211
  %r7212 = load i64, ptr %t7211
  %r7213 = call i64 @rt_err_int(i64 %r7212)
  store i64 %r7213, ptr %t7214
  %r7215 = call i64 @rt_m_stats_b()
  store i64 %r7215, ptr %t7216
  store i64 9, ptr %t7217
  %r7218 = load i64, ptr %t7217
  %r7219 = call i64 @rt_st(i64 %r7218)
  store i64 %r7219, ptr %t7220
  %r7221 = load i64, ptr %t7220
  %r7222 = call i64 @rt_err_int(i64 %r7221)
  store i64 %r7222, ptr %t7223
  %r7224 = call i64 @rt_m_stats_c()
  store i64 %r7224, ptr %t7225
  store i64 10, ptr %t7226
  %r7227 = load i64, ptr %t7226
  %r7228 = call i64 @rt_st(i64 %r7227)
  store i64 %r7228, ptr %t7229
  %r7230 = load i64, ptr %t7229
  %r7231 = call i64 @rt_err_int(i64 %r7230)
  store i64 %r7231, ptr %t7232
  %r7233 = call i64 @rt_m_stats_d()
  store i64 %r7233, ptr %t7234
  store i64 1, ptr %t7235
  %r7236 = load i64, ptr %t7235
  %r7237 = call i64 @rt_st(i64 %r7236)
  store i64 %r7237, ptr %t7238
  %r7239 = load i64, ptr %t7238
  %r7240 = call i64 @rt_err_int(i64 %r7239)
  store i64 %r7240, ptr %t7241
  %r7242 = call i64 @rt_m_stats_b()
  store i64 %r7242, ptr %t7243
  store i64 6, ptr %t7244
  %r7245 = load i64, ptr %t7244
  %r7246 = call i64 @rt_st(i64 %r7245)
  store i64 %r7246, ptr %t7247
  %r7248 = load i64, ptr %t7247
  %r7249 = call i64 @rt_err_int(i64 %r7248)
  store i64 %r7249, ptr %t7250
  store i64 10, ptr %t7251
  %r7252 = load i64, ptr %t7251
  %r7253 = call i64 @rt_err(i64 %r7252)
  store i64 %r7253, ptr %t7254
  ret i64 0
}
define i64 @rt_m_task_args() {
entry:
  %t7255 = alloca i64
  %t7258 = alloca i64
  %t7259 = alloca i64
  %t7262 = alloca i64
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
  store i64 105, ptr %t7255
  %r7256 = load i64, ptr %t7255
  %r7257 = call i64 @rt_err(i64 %r7256)
  store i64 %r7257, ptr %t7258
  store i64 110, ptr %t7259
  %r7260 = load i64, ptr %t7259
  %r7261 = call i64 @rt_err(i64 %r7260)
  store i64 %r7261, ptr %t7262
  store i64 118, ptr %t7263
  %r7264 = load i64, ptr %t7263
  %r7265 = call i64 @rt_err(i64 %r7264)
  store i64 %r7265, ptr %t7266
  store i64 97, ptr %t7267
  %r7268 = load i64, ptr %t7267
  %r7269 = call i64 @rt_err(i64 %r7268)
  store i64 %r7269, ptr %t7270
  store i64 108, ptr %t7271
  %r7272 = load i64, ptr %t7271
  %r7273 = call i64 @rt_err(i64 %r7272)
  store i64 %r7273, ptr %t7274
  store i64 105, ptr %t7275
  %r7276 = load i64, ptr %t7275
  %r7277 = call i64 @rt_err(i64 %r7276)
  store i64 %r7277, ptr %t7278
  store i64 100, ptr %t7279
  %r7280 = load i64, ptr %t7279
  %r7281 = call i64 @rt_err(i64 %r7280)
  store i64 %r7281, ptr %t7282
  store i64 32, ptr %t7283
  %r7284 = load i64, ptr %t7283
  %r7285 = call i64 @rt_err(i64 %r7284)
  store i64 %r7285, ptr %t7286
  store i64 116, ptr %t7287
  %r7288 = load i64, ptr %t7287
  %r7289 = call i64 @rt_err(i64 %r7288)
  store i64 %r7289, ptr %t7290
  store i64 97, ptr %t7291
  %r7292 = load i64, ptr %t7291
  %r7293 = call i64 @rt_err(i64 %r7292)
  store i64 %r7293, ptr %t7294
  store i64 115, ptr %t7295
  %r7296 = load i64, ptr %t7295
  %r7297 = call i64 @rt_err(i64 %r7296)
  store i64 %r7297, ptr %t7298
  store i64 107, ptr %t7299
  %r7300 = load i64, ptr %t7299
  %r7301 = call i64 @rt_err(i64 %r7300)
  store i64 %r7301, ptr %t7302
  store i64 32, ptr %t7303
  %r7304 = load i64, ptr %t7303
  %r7305 = call i64 @rt_err(i64 %r7304)
  store i64 %r7305, ptr %t7306
  store i64 97, ptr %t7307
  %r7308 = load i64, ptr %t7307
  %r7309 = call i64 @rt_err(i64 %r7308)
  store i64 %r7309, ptr %t7310
  store i64 114, ptr %t7311
  %r7312 = load i64, ptr %t7311
  %r7313 = call i64 @rt_err(i64 %r7312)
  store i64 %r7313, ptr %t7314
  store i64 103, ptr %t7315
  %r7316 = load i64, ptr %t7315
  %r7317 = call i64 @rt_err(i64 %r7316)
  store i64 %r7317, ptr %t7318
  store i64 117, ptr %t7319
  %r7320 = load i64, ptr %t7319
  %r7321 = call i64 @rt_err(i64 %r7320)
  store i64 %r7321, ptr %t7322
  store i64 109, ptr %t7323
  %r7324 = load i64, ptr %t7323
  %r7325 = call i64 @rt_err(i64 %r7324)
  store i64 %r7325, ptr %t7326
  store i64 101, ptr %t7327
  %r7328 = load i64, ptr %t7327
  %r7329 = call i64 @rt_err(i64 %r7328)
  store i64 %r7329, ptr %t7330
  store i64 110, ptr %t7331
  %r7332 = load i64, ptr %t7331
  %r7333 = call i64 @rt_err(i64 %r7332)
  store i64 %r7333, ptr %t7334
  store i64 116, ptr %t7335
  %r7336 = load i64, ptr %t7335
  %r7337 = call i64 @rt_err(i64 %r7336)
  store i64 %r7337, ptr %t7338
  store i64 32, ptr %t7339
  %r7340 = load i64, ptr %t7339
  %r7341 = call i64 @rt_err(i64 %r7340)
  store i64 %r7341, ptr %t7342
  store i64 97, ptr %t7343
  %r7344 = load i64, ptr %t7343
  %r7345 = call i64 @rt_err(i64 %r7344)
  store i64 %r7345, ptr %t7346
  store i64 114, ptr %t7347
  %r7348 = load i64, ptr %t7347
  %r7349 = call i64 @rt_err(i64 %r7348)
  store i64 %r7349, ptr %t7350
  store i64 114, ptr %t7351
  %r7352 = load i64, ptr %t7351
  %r7353 = call i64 @rt_err(i64 %r7352)
  store i64 %r7353, ptr %t7354
  store i64 97, ptr %t7355
  %r7356 = load i64, ptr %t7355
  %r7357 = call i64 @rt_err(i64 %r7356)
  store i64 %r7357, ptr %t7358
  store i64 121, ptr %t7359
  %r7360 = load i64, ptr %t7359
  %r7361 = call i64 @rt_err(i64 %r7360)
  store i64 %r7361, ptr %t7362
  ret i64 0
}
define i64 @rt_m_task_alloc() {
entry:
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
  store i64 116, ptr %t7363
  %r7364 = load i64, ptr %t7363
  %r7365 = call i64 @rt_err(i64 %r7364)
  store i64 %r7365, ptr %t7366
  store i64 97, ptr %t7367
  %r7368 = load i64, ptr %t7367
  %r7369 = call i64 @rt_err(i64 %r7368)
  store i64 %r7369, ptr %t7370
  store i64 115, ptr %t7371
  %r7372 = load i64, ptr %t7371
  %r7373 = call i64 @rt_err(i64 %r7372)
  store i64 %r7373, ptr %t7374
  store i64 107, ptr %t7375
  %r7376 = load i64, ptr %t7375
  %r7377 = call i64 @rt_err(i64 %r7376)
  store i64 %r7377, ptr %t7378
  store i64 32, ptr %t7379
  %r7380 = load i64, ptr %t7379
  %r7381 = call i64 @rt_err(i64 %r7380)
  store i64 %r7381, ptr %t7382
  store i64 97, ptr %t7383
  %r7384 = load i64, ptr %t7383
  %r7385 = call i64 @rt_err(i64 %r7384)
  store i64 %r7385, ptr %t7386
  store i64 108, ptr %t7387
  %r7388 = load i64, ptr %t7387
  %r7389 = call i64 @rt_err(i64 %r7388)
  store i64 %r7389, ptr %t7390
  store i64 108, ptr %t7391
  %r7392 = load i64, ptr %t7391
  %r7393 = call i64 @rt_err(i64 %r7392)
  store i64 %r7393, ptr %t7394
  store i64 111, ptr %t7395
  %r7396 = load i64, ptr %t7395
  %r7397 = call i64 @rt_err(i64 %r7396)
  store i64 %r7397, ptr %t7398
  store i64 99, ptr %t7399
  %r7400 = load i64, ptr %t7399
  %r7401 = call i64 @rt_err(i64 %r7400)
  store i64 %r7401, ptr %t7402
  store i64 97, ptr %t7403
  %r7404 = load i64, ptr %t7403
  %r7405 = call i64 @rt_err(i64 %r7404)
  store i64 %r7405, ptr %t7406
  store i64 116, ptr %t7407
  %r7408 = load i64, ptr %t7407
  %r7409 = call i64 @rt_err(i64 %r7408)
  store i64 %r7409, ptr %t7410
  store i64 105, ptr %t7411
  %r7412 = load i64, ptr %t7411
  %r7413 = call i64 @rt_err(i64 %r7412)
  store i64 %r7413, ptr %t7414
  store i64 111, ptr %t7415
  %r7416 = load i64, ptr %t7415
  %r7417 = call i64 @rt_err(i64 %r7416)
  store i64 %r7417, ptr %t7418
  store i64 110, ptr %t7419
  %r7420 = load i64, ptr %t7419
  %r7421 = call i64 @rt_err(i64 %r7420)
  store i64 %r7421, ptr %t7422
  store i64 32, ptr %t7423
  %r7424 = load i64, ptr %t7423
  %r7425 = call i64 @rt_err(i64 %r7424)
  store i64 %r7425, ptr %t7426
  store i64 102, ptr %t7427
  %r7428 = load i64, ptr %t7427
  %r7429 = call i64 @rt_err(i64 %r7428)
  store i64 %r7429, ptr %t7430
  store i64 97, ptr %t7431
  %r7432 = load i64, ptr %t7431
  %r7433 = call i64 @rt_err(i64 %r7432)
  store i64 %r7433, ptr %t7434
  store i64 105, ptr %t7435
  %r7436 = load i64, ptr %t7435
  %r7437 = call i64 @rt_err(i64 %r7436)
  store i64 %r7437, ptr %t7438
  store i64 108, ptr %t7439
  %r7440 = load i64, ptr %t7439
  %r7441 = call i64 @rt_err(i64 %r7440)
  store i64 %r7441, ptr %t7442
  store i64 101, ptr %t7443
  %r7444 = load i64, ptr %t7443
  %r7445 = call i64 @rt_err(i64 %r7444)
  store i64 %r7445, ptr %t7446
  store i64 100, ptr %t7447
  %r7448 = load i64, ptr %t7447
  %r7449 = call i64 @rt_err(i64 %r7448)
  store i64 %r7449, ptr %t7450
  ret i64 0
}
define i64 @rt_m_task_input() {
entry:
  %t7451 = alloca i64
  %t7454 = alloca i64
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
  store i64 116, ptr %t7451
  %r7452 = load i64, ptr %t7451
  %r7453 = call i64 @rt_err(i64 %r7452)
  store i64 %r7453, ptr %t7454
  store i64 97, ptr %t7455
  %r7456 = load i64, ptr %t7455
  %r7457 = call i64 @rt_err(i64 %r7456)
  store i64 %r7457, ptr %t7458
  store i64 115, ptr %t7459
  %r7460 = load i64, ptr %t7459
  %r7461 = call i64 @rt_err(i64 %r7460)
  store i64 %r7461, ptr %t7462
  store i64 107, ptr %t7463
  %r7464 = load i64, ptr %t7463
  %r7465 = call i64 @rt_err(i64 %r7464)
  store i64 %r7465, ptr %t7466
  store i64 32, ptr %t7467
  %r7468 = load i64, ptr %t7467
  %r7469 = call i64 @rt_err(i64 %r7468)
  store i64 %r7469, ptr %t7470
  store i64 97, ptr %t7471
  %r7472 = load i64, ptr %t7471
  %r7473 = call i64 @rt_err(i64 %r7472)
  store i64 %r7473, ptr %t7474
  store i64 114, ptr %t7475
  %r7476 = load i64, ptr %t7475
  %r7477 = call i64 @rt_err(i64 %r7476)
  store i64 %r7477, ptr %t7478
  store i64 103, ptr %t7479
  %r7480 = load i64, ptr %t7479
  %r7481 = call i64 @rt_err(i64 %r7480)
  store i64 %r7481, ptr %t7482
  store i64 117, ptr %t7483
  %r7484 = load i64, ptr %t7483
  %r7485 = call i64 @rt_err(i64 %r7484)
  store i64 %r7485, ptr %t7486
  store i64 109, ptr %t7487
  %r7488 = load i64, ptr %t7487
  %r7489 = call i64 @rt_err(i64 %r7488)
  store i64 %r7489, ptr %t7490
  store i64 101, ptr %t7491
  %r7492 = load i64, ptr %t7491
  %r7493 = call i64 @rt_err(i64 %r7492)
  store i64 %r7493, ptr %t7494
  store i64 110, ptr %t7495
  %r7496 = load i64, ptr %t7495
  %r7497 = call i64 @rt_err(i64 %r7496)
  store i64 %r7497, ptr %t7498
  store i64 116, ptr %t7499
  %r7500 = load i64, ptr %t7499
  %r7501 = call i64 @rt_err(i64 %r7500)
  store i64 %r7501, ptr %t7502
  store i64 32, ptr %t7503
  %r7504 = load i64, ptr %t7503
  %r7505 = call i64 @rt_err(i64 %r7504)
  store i64 %r7505, ptr %t7506
  store i64 97, ptr %t7507
  %r7508 = load i64, ptr %t7507
  %r7509 = call i64 @rt_err(i64 %r7508)
  store i64 %r7509, ptr %t7510
  store i64 108, ptr %t7511
  %r7512 = load i64, ptr %t7511
  %r7513 = call i64 @rt_err(i64 %r7512)
  store i64 %r7513, ptr %t7514
  store i64 108, ptr %t7515
  %r7516 = load i64, ptr %t7515
  %r7517 = call i64 @rt_err(i64 %r7516)
  store i64 %r7517, ptr %t7518
  store i64 111, ptr %t7519
  %r7520 = load i64, ptr %t7519
  %r7521 = call i64 @rt_err(i64 %r7520)
  store i64 %r7521, ptr %t7522
  store i64 99, ptr %t7523
  %r7524 = load i64, ptr %t7523
  %r7525 = call i64 @rt_err(i64 %r7524)
  store i64 %r7525, ptr %t7526
  store i64 97, ptr %t7527
  %r7528 = load i64, ptr %t7527
  %r7529 = call i64 @rt_err(i64 %r7528)
  store i64 %r7529, ptr %t7530
  store i64 116, ptr %t7531
  %r7532 = load i64, ptr %t7531
  %r7533 = call i64 @rt_err(i64 %r7532)
  store i64 %r7533, ptr %t7534
  store i64 105, ptr %t7535
  %r7536 = load i64, ptr %t7535
  %r7537 = call i64 @rt_err(i64 %r7536)
  store i64 %r7537, ptr %t7538
  store i64 111, ptr %t7539
  %r7540 = load i64, ptr %t7539
  %r7541 = call i64 @rt_err(i64 %r7540)
  store i64 %r7541, ptr %t7542
  store i64 110, ptr %t7543
  %r7544 = load i64, ptr %t7543
  %r7545 = call i64 @rt_err(i64 %r7544)
  store i64 %r7545, ptr %t7546
  store i64 32, ptr %t7547
  %r7548 = load i64, ptr %t7547
  %r7549 = call i64 @rt_err(i64 %r7548)
  store i64 %r7549, ptr %t7550
  store i64 102, ptr %t7551
  %r7552 = load i64, ptr %t7551
  %r7553 = call i64 @rt_err(i64 %r7552)
  store i64 %r7553, ptr %t7554
  store i64 97, ptr %t7555
  %r7556 = load i64, ptr %t7555
  %r7557 = call i64 @rt_err(i64 %r7556)
  store i64 %r7557, ptr %t7558
  store i64 105, ptr %t7559
  %r7560 = load i64, ptr %t7559
  %r7561 = call i64 @rt_err(i64 %r7560)
  store i64 %r7561, ptr %t7562
  store i64 108, ptr %t7563
  %r7564 = load i64, ptr %t7563
  %r7565 = call i64 @rt_err(i64 %r7564)
  store i64 %r7565, ptr %t7566
  store i64 101, ptr %t7567
  %r7568 = load i64, ptr %t7567
  %r7569 = call i64 @rt_err(i64 %r7568)
  store i64 %r7569, ptr %t7570
  store i64 100, ptr %t7571
  %r7572 = load i64, ptr %t7571
  %r7573 = call i64 @rt_err(i64 %r7572)
  store i64 %r7573, ptr %t7574
  ret i64 0
}
define i64 @rt_m_task_start() {
entry:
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
  store i64 119, ptr %t7575
  %r7576 = load i64, ptr %t7575
  %r7577 = call i64 @rt_err(i64 %r7576)
  store i64 %r7577, ptr %t7578
  store i64 111, ptr %t7579
  %r7580 = load i64, ptr %t7579
  %r7581 = call i64 @rt_err(i64 %r7580)
  store i64 %r7581, ptr %t7582
  store i64 114, ptr %t7583
  %r7584 = load i64, ptr %t7583
  %r7585 = call i64 @rt_err(i64 %r7584)
  store i64 %r7585, ptr %t7586
  store i64 107, ptr %t7587
  %r7588 = load i64, ptr %t7587
  %r7589 = call i64 @rt_err(i64 %r7588)
  store i64 %r7589, ptr %t7590
  store i64 101, ptr %t7591
  %r7592 = load i64, ptr %t7591
  %r7593 = call i64 @rt_err(i64 %r7592)
  store i64 %r7593, ptr %t7594
  store i64 114, ptr %t7595
  %r7596 = load i64, ptr %t7595
  %r7597 = call i64 @rt_err(i64 %r7596)
  store i64 %r7597, ptr %t7598
  store i64 32, ptr %t7599
  %r7600 = load i64, ptr %t7599
  %r7601 = call i64 @rt_err(i64 %r7600)
  store i64 %r7601, ptr %t7602
  store i64 99, ptr %t7603
  %r7604 = load i64, ptr %t7603
  %r7605 = call i64 @rt_err(i64 %r7604)
  store i64 %r7605, ptr %t7606
  store i64 114, ptr %t7607
  %r7608 = load i64, ptr %t7607
  %r7609 = call i64 @rt_err(i64 %r7608)
  store i64 %r7609, ptr %t7610
  store i64 101, ptr %t7611
  %r7612 = load i64, ptr %t7611
  %r7613 = call i64 @rt_err(i64 %r7612)
  store i64 %r7613, ptr %t7614
  store i64 97, ptr %t7615
  %r7616 = load i64, ptr %t7615
  %r7617 = call i64 @rt_err(i64 %r7616)
  store i64 %r7617, ptr %t7618
  store i64 116, ptr %t7619
  %r7620 = load i64, ptr %t7619
  %r7621 = call i64 @rt_err(i64 %r7620)
  store i64 %r7621, ptr %t7622
  store i64 105, ptr %t7623
  %r7624 = load i64, ptr %t7623
  %r7625 = call i64 @rt_err(i64 %r7624)
  store i64 %r7625, ptr %t7626
  store i64 111, ptr %t7627
  %r7628 = load i64, ptr %t7627
  %r7629 = call i64 @rt_err(i64 %r7628)
  store i64 %r7629, ptr %t7630
  store i64 110, ptr %t7631
  %r7632 = load i64, ptr %t7631
  %r7633 = call i64 @rt_err(i64 %r7632)
  store i64 %r7633, ptr %t7634
  store i64 32, ptr %t7635
  %r7636 = load i64, ptr %t7635
  %r7637 = call i64 @rt_err(i64 %r7636)
  store i64 %r7637, ptr %t7638
  store i64 102, ptr %t7639
  %r7640 = load i64, ptr %t7639
  %r7641 = call i64 @rt_err(i64 %r7640)
  store i64 %r7641, ptr %t7642
  store i64 97, ptr %t7643
  %r7644 = load i64, ptr %t7643
  %r7645 = call i64 @rt_err(i64 %r7644)
  store i64 %r7645, ptr %t7646
  store i64 105, ptr %t7647
  %r7648 = load i64, ptr %t7647
  %r7649 = call i64 @rt_err(i64 %r7648)
  store i64 %r7649, ptr %t7650
  store i64 108, ptr %t7651
  %r7652 = load i64, ptr %t7651
  %r7653 = call i64 @rt_err(i64 %r7652)
  store i64 %r7653, ptr %t7654
  store i64 101, ptr %t7655
  %r7656 = load i64, ptr %t7655
  %r7657 = call i64 @rt_err(i64 %r7656)
  store i64 %r7657, ptr %t7658
  store i64 100, ptr %t7659
  %r7660 = load i64, ptr %t7659
  %r7661 = call i64 @rt_err(i64 %r7660)
  store i64 %r7661, ptr %t7662
  ret i64 0
}
define i64 @rt_m_task_join() {
entry:
  %t7663 = alloca i64
  %t7666 = alloca i64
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
  store i64 106, ptr %t7663
  %r7664 = load i64, ptr %t7663
  %r7665 = call i64 @rt_err(i64 %r7664)
  store i64 %r7665, ptr %t7666
  store i64 111, ptr %t7667
  %r7668 = load i64, ptr %t7667
  %r7669 = call i64 @rt_err(i64 %r7668)
  store i64 %r7669, ptr %t7670
  store i64 105, ptr %t7671
  %r7672 = load i64, ptr %t7671
  %r7673 = call i64 @rt_err(i64 %r7672)
  store i64 %r7673, ptr %t7674
  store i64 110, ptr %t7675
  %r7676 = load i64, ptr %t7675
  %r7677 = call i64 @rt_err(i64 %r7676)
  store i64 %r7677, ptr %t7678
  store i64 32, ptr %t7679
  %r7680 = load i64, ptr %t7679
  %r7681 = call i64 @rt_err(i64 %r7680)
  store i64 %r7681, ptr %t7682
  store i64 102, ptr %t7683
  %r7684 = load i64, ptr %t7683
  %r7685 = call i64 @rt_err(i64 %r7684)
  store i64 %r7685, ptr %t7686
  store i64 97, ptr %t7687
  %r7688 = load i64, ptr %t7687
  %r7689 = call i64 @rt_err(i64 %r7688)
  store i64 %r7689, ptr %t7690
  store i64 105, ptr %t7691
  %r7692 = load i64, ptr %t7691
  %r7693 = call i64 @rt_err(i64 %r7692)
  store i64 %r7693, ptr %t7694
  store i64 108, ptr %t7695
  %r7696 = load i64, ptr %t7695
  %r7697 = call i64 @rt_err(i64 %r7696)
  store i64 %r7697, ptr %t7698
  store i64 101, ptr %t7699
  %r7700 = load i64, ptr %t7699
  %r7701 = call i64 @rt_err(i64 %r7700)
  store i64 %r7701, ptr %t7702
  store i64 100, ptr %t7703
  %r7704 = load i64, ptr %t7703
  %r7705 = call i64 @rt_err(i64 %r7704)
  store i64 %r7705, ptr %t7706
  ret i64 0
}
define i64 @rt_m_sig_alloc() {
entry:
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
  %t7799 = alloca i64
  %t7802 = alloca i64
  store i64 115, ptr %t7707
  %r7708 = load i64, ptr %t7707
  %r7709 = call i64 @rt_err(i64 %r7708)
  store i64 %r7709, ptr %t7710
  store i64 105, ptr %t7711
  %r7712 = load i64, ptr %t7711
  %r7713 = call i64 @rt_err(i64 %r7712)
  store i64 %r7713, ptr %t7714
  store i64 103, ptr %t7715
  %r7716 = load i64, ptr %t7715
  %r7717 = call i64 @rt_err(i64 %r7716)
  store i64 %r7717, ptr %t7718
  store i64 110, ptr %t7719
  %r7720 = load i64, ptr %t7719
  %r7721 = call i64 @rt_err(i64 %r7720)
  store i64 %r7721, ptr %t7722
  store i64 97, ptr %t7723
  %r7724 = load i64, ptr %t7723
  %r7725 = call i64 @rt_err(i64 %r7724)
  store i64 %r7725, ptr %t7726
  store i64 108, ptr %t7727
  %r7728 = load i64, ptr %t7727
  %r7729 = call i64 @rt_err(i64 %r7728)
  store i64 %r7729, ptr %t7730
  store i64 32, ptr %t7731
  %r7732 = load i64, ptr %t7731
  %r7733 = call i64 @rt_err(i64 %r7732)
  store i64 %r7733, ptr %t7734
  store i64 97, ptr %t7735
  %r7736 = load i64, ptr %t7735
  %r7737 = call i64 @rt_err(i64 %r7736)
  store i64 %r7737, ptr %t7738
  store i64 108, ptr %t7739
  %r7740 = load i64, ptr %t7739
  %r7741 = call i64 @rt_err(i64 %r7740)
  store i64 %r7741, ptr %t7742
  store i64 108, ptr %t7743
  %r7744 = load i64, ptr %t7743
  %r7745 = call i64 @rt_err(i64 %r7744)
  store i64 %r7745, ptr %t7746
  store i64 111, ptr %t7747
  %r7748 = load i64, ptr %t7747
  %r7749 = call i64 @rt_err(i64 %r7748)
  store i64 %r7749, ptr %t7750
  store i64 99, ptr %t7751
  %r7752 = load i64, ptr %t7751
  %r7753 = call i64 @rt_err(i64 %r7752)
  store i64 %r7753, ptr %t7754
  store i64 97, ptr %t7755
  %r7756 = load i64, ptr %t7755
  %r7757 = call i64 @rt_err(i64 %r7756)
  store i64 %r7757, ptr %t7758
  store i64 116, ptr %t7759
  %r7760 = load i64, ptr %t7759
  %r7761 = call i64 @rt_err(i64 %r7760)
  store i64 %r7761, ptr %t7762
  store i64 105, ptr %t7763
  %r7764 = load i64, ptr %t7763
  %r7765 = call i64 @rt_err(i64 %r7764)
  store i64 %r7765, ptr %t7766
  store i64 111, ptr %t7767
  %r7768 = load i64, ptr %t7767
  %r7769 = call i64 @rt_err(i64 %r7768)
  store i64 %r7769, ptr %t7770
  store i64 110, ptr %t7771
  %r7772 = load i64, ptr %t7771
  %r7773 = call i64 @rt_err(i64 %r7772)
  store i64 %r7773, ptr %t7774
  store i64 32, ptr %t7775
  %r7776 = load i64, ptr %t7775
  %r7777 = call i64 @rt_err(i64 %r7776)
  store i64 %r7777, ptr %t7778
  store i64 102, ptr %t7779
  %r7780 = load i64, ptr %t7779
  %r7781 = call i64 @rt_err(i64 %r7780)
  store i64 %r7781, ptr %t7782
  store i64 97, ptr %t7783
  %r7784 = load i64, ptr %t7783
  %r7785 = call i64 @rt_err(i64 %r7784)
  store i64 %r7785, ptr %t7786
  store i64 105, ptr %t7787
  %r7788 = load i64, ptr %t7787
  %r7789 = call i64 @rt_err(i64 %r7788)
  store i64 %r7789, ptr %t7790
  store i64 108, ptr %t7791
  %r7792 = load i64, ptr %t7791
  %r7793 = call i64 @rt_err(i64 %r7792)
  store i64 %r7793, ptr %t7794
  store i64 101, ptr %t7795
  %r7796 = load i64, ptr %t7795
  %r7797 = call i64 @rt_err(i64 %r7796)
  store i64 %r7797, ptr %t7798
  store i64 100, ptr %t7799
  %r7800 = load i64, ptr %t7799
  %r7801 = call i64 @rt_err(i64 %r7800)
  store i64 %r7801, ptr %t7802
  ret i64 0
}
define i64 @rt_m_sig_wait() {
entry:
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
  store i64 115, ptr %t7803
  %r7804 = load i64, ptr %t7803
  %r7805 = call i64 @rt_err(i64 %r7804)
  store i64 %r7805, ptr %t7806
  store i64 105, ptr %t7807
  %r7808 = load i64, ptr %t7807
  %r7809 = call i64 @rt_err(i64 %r7808)
  store i64 %r7809, ptr %t7810
  store i64 103, ptr %t7811
  %r7812 = load i64, ptr %t7811
  %r7813 = call i64 @rt_err(i64 %r7812)
  store i64 %r7813, ptr %t7814
  store i64 110, ptr %t7815
  %r7816 = load i64, ptr %t7815
  %r7817 = call i64 @rt_err(i64 %r7816)
  store i64 %r7817, ptr %t7818
  store i64 97, ptr %t7819
  %r7820 = load i64, ptr %t7819
  %r7821 = call i64 @rt_err(i64 %r7820)
  store i64 %r7821, ptr %t7822
  store i64 108, ptr %t7823
  %r7824 = load i64, ptr %t7823
  %r7825 = call i64 @rt_err(i64 %r7824)
  store i64 %r7825, ptr %t7826
  store i64 32, ptr %t7827
  %r7828 = load i64, ptr %t7827
  %r7829 = call i64 @rt_err(i64 %r7828)
  store i64 %r7829, ptr %t7830
  store i64 119, ptr %t7831
  %r7832 = load i64, ptr %t7831
  %r7833 = call i64 @rt_err(i64 %r7832)
  store i64 %r7833, ptr %t7834
  store i64 97, ptr %t7835
  %r7836 = load i64, ptr %t7835
  %r7837 = call i64 @rt_err(i64 %r7836)
  store i64 %r7837, ptr %t7838
  store i64 105, ptr %t7839
  %r7840 = load i64, ptr %t7839
  %r7841 = call i64 @rt_err(i64 %r7840)
  store i64 %r7841, ptr %t7842
  store i64 116, ptr %t7843
  %r7844 = load i64, ptr %t7843
  %r7845 = call i64 @rt_err(i64 %r7844)
  store i64 %r7845, ptr %t7846
  store i64 32, ptr %t7847
  %r7848 = load i64, ptr %t7847
  %r7849 = call i64 @rt_err(i64 %r7848)
  store i64 %r7849, ptr %t7850
  store i64 102, ptr %t7851
  %r7852 = load i64, ptr %t7851
  %r7853 = call i64 @rt_err(i64 %r7852)
  store i64 %r7853, ptr %t7854
  store i64 97, ptr %t7855
  %r7856 = load i64, ptr %t7855
  %r7857 = call i64 @rt_err(i64 %r7856)
  store i64 %r7857, ptr %t7858
  store i64 105, ptr %t7859
  %r7860 = load i64, ptr %t7859
  %r7861 = call i64 @rt_err(i64 %r7860)
  store i64 %r7861, ptr %t7862
  store i64 108, ptr %t7863
  %r7864 = load i64, ptr %t7863
  %r7865 = call i64 @rt_err(i64 %r7864)
  store i64 %r7865, ptr %t7866
  store i64 101, ptr %t7867
  %r7868 = load i64, ptr %t7867
  %r7869 = call i64 @rt_err(i64 %r7868)
  store i64 %r7869, ptr %t7870
  store i64 100, ptr %t7871
  %r7872 = load i64, ptr %t7871
  %r7873 = call i64 @rt_err(i64 %r7872)
  store i64 %r7873, ptr %t7874
  ret i64 0
}
define i64 @rt_m_task_leak() {
entry:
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
  store i64 116, ptr %t7875
  %r7876 = load i64, ptr %t7875
  %r7877 = call i64 @rt_err(i64 %r7876)
  store i64 %r7877, ptr %t7878
  store i64 114, ptr %t7879
  %r7880 = load i64, ptr %t7879
  %r7881 = call i64 @rt_err(i64 %r7880)
  store i64 %r7881, ptr %t7882
  store i64 97, ptr %t7883
  %r7884 = load i64, ptr %t7883
  %r7885 = call i64 @rt_err(i64 %r7884)
  store i64 %r7885, ptr %t7886
  store i64 105, ptr %t7887
  %r7888 = load i64, ptr %t7887
  %r7889 = call i64 @rt_err(i64 %r7888)
  store i64 %r7889, ptr %t7890
  store i64 110, ptr %t7891
  %r7892 = load i64, ptr %t7891
  %r7893 = call i64 @rt_err(i64 %r7892)
  store i64 %r7893, ptr %t7894
  store i64 45, ptr %t7895
  %r7896 = load i64, ptr %t7895
  %r7897 = call i64 @rt_err(i64 %r7896)
  store i64 %r7897, ptr %t7898
  store i64 115, ptr %t7899
  %r7900 = load i64, ptr %t7899
  %r7901 = call i64 @rt_err(i64 %r7900)
  store i64 %r7901, ptr %t7902
  store i64 116, ptr %t7903
  %r7904 = load i64, ptr %t7903
  %r7905 = call i64 @rt_err(i64 %r7904)
  store i64 %r7905, ptr %t7906
  store i64 97, ptr %t7907
  %r7908 = load i64, ptr %t7907
  %r7909 = call i64 @rt_err(i64 %r7908)
  store i64 %r7909, ptr %t7910
  store i64 116, ptr %t7911
  %r7912 = load i64, ptr %t7911
  %r7913 = call i64 @rt_err(i64 %r7912)
  store i64 %r7913, ptr %t7914
  store i64 115, ptr %t7915
  %r7916 = load i64, ptr %t7915
  %r7917 = call i64 @rt_err(i64 %r7916)
  store i64 %r7917, ptr %t7918
  store i64 58, ptr %t7919
  %r7920 = load i64, ptr %t7919
  %r7921 = call i64 @rt_err(i64 %r7920)
  store i64 %r7921, ptr %t7922
  store i64 32, ptr %t7923
  %r7924 = load i64, ptr %t7923
  %r7925 = call i64 @rt_err(i64 %r7924)
  store i64 %r7925, ptr %t7926
  store i64 116, ptr %t7927
  %r7928 = load i64, ptr %t7927
  %r7929 = call i64 @rt_err(i64 %r7928)
  store i64 %r7929, ptr %t7930
  store i64 97, ptr %t7931
  %r7932 = load i64, ptr %t7931
  %r7933 = call i64 @rt_err(i64 %r7932)
  store i64 %r7933, ptr %t7934
  store i64 115, ptr %t7935
  %r7936 = load i64, ptr %t7935
  %r7937 = call i64 @rt_err(i64 %r7936)
  store i64 %r7937, ptr %t7938
  store i64 107, ptr %t7939
  %r7940 = load i64, ptr %t7939
  %r7941 = call i64 @rt_err(i64 %r7940)
  store i64 %r7941, ptr %t7942
  store i64 32, ptr %t7943
  %r7944 = load i64, ptr %t7943
  %r7945 = call i64 @rt_err(i64 %r7944)
  store i64 %r7945, ptr %t7946
  store i64 108, ptr %t7947
  %r7948 = load i64, ptr %t7947
  %r7949 = call i64 @rt_err(i64 %r7948)
  store i64 %r7949, ptr %t7950
  store i64 101, ptr %t7951
  %r7952 = load i64, ptr %t7951
  %r7953 = call i64 @rt_err(i64 %r7952)
  store i64 %r7953, ptr %t7954
  store i64 97, ptr %t7955
  %r7956 = load i64, ptr %t7955
  %r7957 = call i64 @rt_err(i64 %r7956)
  store i64 %r7957, ptr %t7958
  store i64 107, ptr %t7959
  %r7960 = load i64, ptr %t7959
  %r7961 = call i64 @rt_err(i64 %r7960)
  store i64 %r7961, ptr %t7962
  store i64 32, ptr %t7963
  %r7964 = load i64, ptr %t7963
  %r7965 = call i64 @rt_err(i64 %r7964)
  store i64 %r7965, ptr %t7966
  store i64 115, ptr %t7967
  %r7968 = load i64, ptr %t7967
  %r7969 = call i64 @rt_err(i64 %r7968)
  store i64 %r7969, ptr %t7970
  store i64 116, ptr %t7971
  %r7972 = load i64, ptr %t7971
  %r7973 = call i64 @rt_err(i64 %r7972)
  store i64 %r7973, ptr %t7974
  store i64 114, ptr %t7975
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
  store i64 103, ptr %t7987
  %r7988 = load i64, ptr %t7987
  %r7989 = call i64 @rt_err(i64 %r7988)
  store i64 %r7989, ptr %t7990
  store i64 115, ptr %t7991
  %r7992 = load i64, ptr %t7991
  %r7993 = call i64 @rt_err(i64 %r7992)
  store i64 %r7993, ptr %t7994
  store i64 61, ptr %t7995
  %r7996 = load i64, ptr %t7995
  %r7997 = call i64 @rt_err(i64 %r7996)
  store i64 %r7997, ptr %t7998
  ret i64 0
}
define i64 @rt_task_fail() {
entry:
  %t8000 = alloca i64
  %r7999 = call i64 @rt_die()
  store i64 %r7999, ptr %t8000
  %r8001 = load i64, ptr %t8000
  ret i64 %r8001
}
define i64 @rt_shared(i64 %a209) {
entry:
  %t8002 = alloca i64
  %t8004 = alloca i64
  %t8006 = alloca i64
  %t8008 = alloca i64
  %t8011 = alloca i64
  %t8014 = alloca i64
  %t8017 = alloca i64
  store i64 %a209, ptr %t8002
  %r8003 = call i64 @tr_shared()
  store i64 %r8003, ptr %t8004
  %r8005 = load i64, ptr %t8004
  store i64 %r8005, ptr %t8006
  %r8007 = load i64, ptr %t8006
  store i64 %r8007, ptr %t8008
  %r8009 = load i64, ptr %t8008
  %r8010 = load i64, ptr %t8002
  store i64 %r8010, ptr %t8011
  %r8012 = load i64, ptr %t8011
  %r8013 = call i64 @rt_at(i64 %r8009,i64 %r8012)
  store i64 %r8013, ptr %t8014
  %r8015 = load i64, ptr %t8014
  %r8016 = call i64 @rt_peek(i64 %r8015)
  store i64 %r8016, ptr %t8017
  %r8018 = load i64, ptr %t8017
  ret i64 %r8018
}
define i64 @rt_set_shared(i64 %a210,i64 %a211) {
entry:
  %t8019 = alloca i64
  %t8020 = alloca i64
  %t8022 = alloca i64
  %t8024 = alloca i64
  %t8026 = alloca i64
  %t8029 = alloca i64
  %t8032 = alloca i64
  %t8035 = alloca i64
  %t8038 = alloca i64
  store i64 %a210, ptr %t8019
  store i64 %a211, ptr %t8020
  %r8021 = call i64 @tr_shared()
  store i64 %r8021, ptr %t8022
  %r8023 = load i64, ptr %t8022
  store i64 %r8023, ptr %t8024
  %r8025 = load i64, ptr %t8024
  store i64 %r8025, ptr %t8026
  %r8027 = load i64, ptr %t8026
  %r8028 = load i64, ptr %t8019
  store i64 %r8028, ptr %t8029
  %r8030 = load i64, ptr %t8029
  %r8031 = call i64 @rt_at(i64 %r8027,i64 %r8030)
  store i64 %r8031, ptr %t8032
  %r8033 = load i64, ptr %t8032
  %r8034 = load i64, ptr %t8020
  store i64 %r8034, ptr %t8035
  %r8036 = load i64, ptr %t8035
  %r8037 = call i64 @rt_poke(i64 %r8033,i64 %r8036)
  store i64 %r8037, ptr %t8038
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
  %t8039 = alloca i64
  %t8042 = alloca i64
  %t8043 = alloca i64
  %t8048 = alloca i64
  %t8055 = alloca i64
  %t8057 = alloca i64
  %t8060 = alloca i64
  %t8051 = alloca i64
  store i64 2, ptr %t8039
  %r8040 = load i64, ptr %t8039
  %r8041 = call i64 @rt_shared(i64 %r8040)
  store i64 %r8041, ptr %t8042
  store i64 0, ptr %t8043
  %r8044 = load i64, ptr %t8042
  %r8045 = load i64, ptr %t8043
  %r8046 = icmp eq i64 %r8044, %r8045
  %r8047 = zext i1 %r8046 to i64
  store i64 %r8047, ptr %t8048
  %r8049 = load i64, ptr %t8048
  %r8050 = icmp ne i64 %r8049, 0
  store i64 zeroinitializer, ptr %t8051
  br i1 %r8050, label %L8052, label %L8054
L8052:
  call void @tr_sync_init()
  store i64 2, ptr %t8055
  %r8056 = load i64, ptr %t8055
  store i64 1, ptr %t8057
  %r8058 = load i64, ptr %t8057
  %r8059 = call i64 @rt_set_shared(i64 %r8056,i64 %r8058)
  store i64 %r8059, ptr %t8060
  store i64 0, ptr %t8051
  br label %L8054
L8054:
  %r8061 = load i64, ptr %t8051
  ret i64 %r8061
}
define i64 @rt_task_spawn(i64 %a212,i64 %a213,i64 %a214) {
entry:
  %t8062 = alloca i64
  %t8063 = alloca i64
  %t8064 = alloca i64
  %t8066 = alloca i64
  %t8067 = alloca i64
  %t8072 = alloca i64
  %t8074 = alloca i64
  %t8080 = alloca i64
  %t8081 = alloca i64
  %t8086 = alloca i64
  %t8089 = alloca i64
  %t8095 = alloca i64
  %t8096 = alloca i64
  %t8101 = alloca i64
  %t8103 = alloca i64
  %t8109 = alloca i64
  %t8110 = alloca i64
  %t8115 = alloca i64
  %t8125 = alloca i64
  %t8127 = alloca i64
  %t8129 = alloca i64
  %t8120 = alloca i64
  %t8133 = alloca i64
  %t8134 = alloca i64
  %t8138 = alloca i64
  %t8140 = alloca i64
  %t8142 = alloca i64
  %t8143 = alloca i64
  %t8148 = alloca i64
  %t8156 = alloca i64
  %t8158 = alloca i64
  %t8160 = alloca i64
  %t8151 = alloca i64
  %t8164 = alloca i64
  %t8166 = alloca i64
  %t8169 = alloca i64
  %t8171 = alloca i64
  %t8172 = alloca i64
  %t8176 = alloca i64
  %t8178 = alloca i64
  %t8181 = alloca i64
  %t8183 = alloca i64
  %t8184 = alloca i64
  %t8188 = alloca i64
  %t8190 = alloca i64
  %t8193 = alloca i64
  %t8195 = alloca i64
  %t8196 = alloca i64
  %t8200 = alloca i64
  %t8202 = alloca i64
  %t8205 = alloca i64
  %t8207 = alloca i64
  %t8208 = alloca i64
  %t8212 = alloca i64
  %t8215 = alloca i64
  %t8218 = alloca i64
  %t8220 = alloca i64
  %t8221 = alloca i64
  %t8226 = alloca i64
  %t8234 = alloca i64
  %t8235 = alloca i64
  %t8239 = alloca i64
  %t8243 = alloca i64
  %t8245 = alloca i64
  %t8247 = alloca i64
  %t8248 = alloca i64
  %t8253 = alloca i64
  %t8261 = alloca i64
  %t8263 = alloca i64
  %t8265 = alloca i64
  %t8256 = alloca i64
  %t8269 = alloca i64
  %t8272 = alloca i64
  %t8275 = alloca i64
  %t8276 = alloca i64
  %t8280 = alloca i64
  %t8286 = alloca i64
  %t8288 = alloca i64
  %t8289 = alloca i64
  %t8293 = alloca i64
  %t8296 = alloca i64
  %t8299 = alloca i64
  %t8229 = alloca i64
  %t8301 = alloca i64
  %t8304 = alloca i64
  %t8309 = alloca i64
  %t8311 = alloca i64
  %t8313 = alloca i64
  %t8314 = alloca i64
  %t8319 = alloca i64
  %t8327 = alloca i64
  %t8329 = alloca i64
  %t8331 = alloca i64
  %t8322 = alloca i64
  %t8335 = alloca i64
  %t8338 = alloca i64
  %t8341 = alloca i64
  %t8343 = alloca i64
  store i64 %a212, ptr %t8062
  store i64 %a213, ptr %t8063
  store i64 %a214, ptr %t8064
  %r8065 = load i64, ptr %t8064
  store i64 %r8065, ptr %t8066
  store i64 0, ptr %t8067
  %r8068 = load i64, ptr %t8066
  %r8069 = load i64, ptr %t8067
  %r8070 = icmp slt i64 %r8068, %r8069
  %r8071 = zext i1 %r8070 to i64
  store i64 %r8071, ptr %t8072
  %r8073 = load i64, ptr %t8072
  store i64 %r8073, ptr %t8074
  %r8075 = load i64, ptr %t8074
  %r8076 = icmp ne i64 %r8075, 0
  br i1 %r8076, label %L8078, label %L8077
L8077:
  %r8079 = load i64, ptr %t8064
  store i64 %r8079, ptr %t8080
  store i64 64, ptr %t8081
  %r8082 = load i64, ptr %t8080
  %r8083 = load i64, ptr %t8081
  %r8084 = icmp sgt i64 %r8082, %r8083
  %r8085 = zext i1 %r8084 to i64
  store i64 %r8085, ptr %t8086
  %r8087 = load i64, ptr %t8086
  store i64 %r8087, ptr %t8074
  br label %L8078
L8078:
  %r8088 = load i64, ptr %t8074
  store i64 %r8088, ptr %t8089
  %r8090 = load i64, ptr %t8089
  %r8091 = icmp ne i64 %r8090, 0
  br i1 %r8091, label %L8093, label %L8092
L8092:
  %r8094 = load i64, ptr %t8064
  store i64 %r8094, ptr %t8095
  store i64 0, ptr %t8096
  %r8097 = load i64, ptr %t8095
  %r8098 = load i64, ptr %t8096
  %r8099 = icmp sgt i64 %r8097, %r8098
  %r8100 = zext i1 %r8099 to i64
  store i64 %r8100, ptr %t8101
  %r8102 = load i64, ptr %t8101
  store i64 %r8102, ptr %t8103
  %r8104 = load i64, ptr %t8103
  %r8105 = icmp ne i64 %r8104, 0
  br i1 %r8105, label %L8106, label %L8107
L8106:
  %r8108 = load i64, ptr %t8063
  store i64 %r8108, ptr %t8109
  store i64 0, ptr %t8110
  %r8111 = load i64, ptr %t8109
  %r8112 = load i64, ptr %t8110
  %r8113 = icmp eq i64 %r8111, %r8112
  %r8114 = zext i1 %r8113 to i64
  store i64 %r8114, ptr %t8115
  %r8116 = load i64, ptr %t8115
  store i64 %r8116, ptr %t8103
  br label %L8107
L8107:
  %r8117 = load i64, ptr %t8103
  store i64 %r8117, ptr %t8089
  br label %L8093
L8093:
  %r8118 = load i64, ptr %t8089
  %r8119 = icmp ne i64 %r8118, 0
  store i64 zeroinitializer, ptr %t8120
  br i1 %r8119, label %L8121, label %L8123
L8121:
  %r8124 = call i64 @rt_m_prefix()
  store i64 %r8124, ptr %t8125
  %r8126 = call i64 @rt_m_task_args()
  store i64 %r8126, ptr %t8127
  %r8128 = call i64 @rt_task_fail()
  store i64 %r8128, ptr %t8129
  %r8130 = load i64, ptr %t8129
  ret i64 %r8130
L8131:
  store i64 0, ptr %t8120
  br label %L8123
L8123:
  %r8132 = call i64 @rt_task_ready()
  store i64 %r8132, ptr %t8133
  store i64 40, ptr %t8134
  %r8135 = load i64, ptr %t8134
  %r8136 = load i64, ptr %t8134
  %r8137 = call i64 @malloc(i64 %r8136)
  store i64 %r8137, ptr %t8138
  %r8139 = load i64, ptr %t8138
  store i64 %r8139, ptr %t8140
  %r8141 = load i64, ptr %t8140
  store i64 %r8141, ptr %t8142
  store i64 0, ptr %t8143
  %r8144 = load i64, ptr %t8142
  %r8145 = load i64, ptr %t8143
  %r8146 = icmp eq i64 %r8144, %r8145
  %r8147 = zext i1 %r8146 to i64
  store i64 %r8147, ptr %t8148
  %r8149 = load i64, ptr %t8148
  %r8150 = icmp ne i64 %r8149, 0
  store i64 zeroinitializer, ptr %t8151
  br i1 %r8150, label %L8152, label %L8154
L8152:
  %r8155 = call i64 @rt_m_prefix()
  store i64 %r8155, ptr %t8156
  %r8157 = call i64 @rt_m_task_alloc()
  store i64 %r8157, ptr %t8158
  %r8159 = call i64 @rt_task_fail()
  store i64 %r8159, ptr %t8160
  %r8161 = load i64, ptr %t8160
  ret i64 %r8161
L8162:
  store i64 0, ptr %t8151
  br label %L8154
L8154:
  %r8163 = load i64, ptr %t8140
  store i64 %r8163, ptr %t8164
  %r8165 = load i64, ptr %t8164
  store i64 0, ptr %t8166
  %r8167 = load i64, ptr %t8166
  %r8168 = call i64 @rt_poke(i64 %r8165,i64 %r8167)
  store i64 %r8168, ptr %t8169
  %r8170 = load i64, ptr %t8140
  store i64 %r8170, ptr %t8171
  store i64 8, ptr %t8172
  %r8173 = load i64, ptr %t8171
  %r8174 = load i64, ptr %t8172
  %r8175 = call i64 @rt_add(i64 %r8173, i64 %r8174)
  store i64 %r8175, ptr %t8176
  %r8177 = load i64, ptr %t8176
  store i64 0, ptr %t8178
  %r8179 = load i64, ptr %t8178
  %r8180 = call i64 @rt_poke(i64 %r8177,i64 %r8179)
  store i64 %r8180, ptr %t8181
  %r8182 = load i64, ptr %t8140
  store i64 %r8182, ptr %t8183
  store i64 16, ptr %t8184
  %r8185 = load i64, ptr %t8183
  %r8186 = load i64, ptr %t8184
  %r8187 = call i64 @rt_add(i64 %r8185, i64 %r8186)
  store i64 %r8187, ptr %t8188
  %r8189 = load i64, ptr %t8188
  store i64 0, ptr %t8190
  %r8191 = load i64, ptr %t8190
  %r8192 = call i64 @rt_poke(i64 %r8189,i64 %r8191)
  store i64 %r8192, ptr %t8193
  %r8194 = load i64, ptr %t8140
  store i64 %r8194, ptr %t8195
  store i64 24, ptr %t8196
  %r8197 = load i64, ptr %t8195
  %r8198 = load i64, ptr %t8196
  %r8199 = call i64 @rt_add(i64 %r8197, i64 %r8198)
  store i64 %r8199, ptr %t8200
  %r8201 = load i64, ptr %t8200
  store i64 0, ptr %t8202
  %r8203 = load i64, ptr %t8202
  %r8204 = call i64 @rt_poke(i64 %r8201,i64 %r8203)
  store i64 %r8204, ptr %t8205
  %r8206 = load i64, ptr %t8140
  store i64 %r8206, ptr %t8207
  store i64 32, ptr %t8208
  %r8209 = load i64, ptr %t8207
  %r8210 = load i64, ptr %t8208
  %r8211 = call i64 @rt_add(i64 %r8209, i64 %r8210)
  store i64 %r8211, ptr %t8212
  %r8213 = load i64, ptr %t8212
  %r8214 = load i64, ptr %t8064
  store i64 %r8214, ptr %t8215
  %r8216 = load i64, ptr %t8215
  %r8217 = call i64 @rt_poke(i64 %r8213,i64 %r8216)
  store i64 %r8217, ptr %t8218
  %r8219 = load i64, ptr %t8064
  store i64 %r8219, ptr %t8220
  store i64 0, ptr %t8221
  %r8222 = load i64, ptr %t8220
  %r8223 = load i64, ptr %t8221
  %r8224 = icmp sgt i64 %r8222, %r8223
  %r8225 = zext i1 %r8224 to i64
  store i64 %r8225, ptr %t8226
  %r8227 = load i64, ptr %t8226
  %r8228 = icmp ne i64 %r8227, 0
  store i64 zeroinitializer, ptr %t8229
  br i1 %r8228, label %L8230, label %L8232
L8230:
  %r8233 = load i64, ptr %t8064
  store i64 %r8233, ptr %t8234
  store i64 8, ptr %t8235
  %r8236 = load i64, ptr %t8234
  %r8237 = load i64, ptr %t8235
  %r8238 = call i64 @rt_mul(i64 %r8236, i64 %r8237)
  store i64 %r8238, ptr %t8239
  %r8240 = load i64, ptr %t8239
  %r8241 = load i64, ptr %t8239
  %r8242 = call i64 @malloc(i64 %r8241)
  store i64 %r8242, ptr %t8243
  %r8244 = load i64, ptr %t8243
  store i64 %r8244, ptr %t8245
  %r8246 = load i64, ptr %t8245
  store i64 %r8246, ptr %t8247
  store i64 0, ptr %t8248
  %r8249 = load i64, ptr %t8247
  %r8250 = load i64, ptr %t8248
  %r8251 = icmp eq i64 %r8249, %r8250
  %r8252 = zext i1 %r8251 to i64
  store i64 %r8252, ptr %t8253
  %r8254 = load i64, ptr %t8253
  %r8255 = icmp ne i64 %r8254, 0
  store i64 zeroinitializer, ptr %t8256
  br i1 %r8255, label %L8257, label %L8259
L8257:
  %r8260 = call i64 @rt_m_prefix()
  store i64 %r8260, ptr %t8261
  %r8262 = call i64 @rt_m_task_input()
  store i64 %r8262, ptr %t8263
  %r8264 = call i64 @rt_task_fail()
  store i64 %r8264, ptr %t8265
  %r8266 = load i64, ptr %t8265
  ret i64 %r8266
L8267:
  store i64 0, ptr %t8256
  br label %L8259
L8259:
  %r8268 = load i64, ptr %t8245
  store i64 %r8268, ptr %t8269
  %r8270 = load i64, ptr %t8269
  %r8271 = load i64, ptr %t8063
  store i64 %r8271, ptr %t8272
  %r8273 = load i64, ptr %t8272
  %r8274 = load i64, ptr %t8064
  store i64 %r8274, ptr %t8275
  store i64 8, ptr %t8276
  %r8277 = load i64, ptr %t8275
  %r8278 = load i64, ptr %t8276
  %r8279 = call i64 @rt_mul(i64 %r8277, i64 %r8278)
  store i64 %r8279, ptr %t8280
  %r8281 = load i64, ptr %t8280
  %r8282 = load i64, ptr %t8269
  %r8283 = load i64, ptr %t8272
  %r8284 = load i64, ptr %t8280
  %r8285 = call i64 @memcpy(i64 %r8282, i64 %r8283, i64 %r8284)
  store i64 %r8285, ptr %t8286
  %r8287 = load i64, ptr %t8140
  store i64 %r8287, ptr %t8288
  store i64 8, ptr %t8289
  %r8290 = load i64, ptr %t8288
  %r8291 = load i64, ptr %t8289
  %r8292 = call i64 @rt_add(i64 %r8290, i64 %r8291)
  store i64 %r8292, ptr %t8293
  %r8294 = load i64, ptr %t8293
  %r8295 = load i64, ptr %t8245
  store i64 %r8295, ptr %t8296
  %r8297 = load i64, ptr %t8296
  %r8298 = call i64 @rt_poke(i64 %r8294,i64 %r8297)
  store i64 %r8298, ptr %t8299
  store i64 0, ptr %t8229
  br label %L8232
L8232:
  %r8300 = load i64, ptr %t8062
  store i64 %r8300, ptr %t8301
  %r8302 = load i64, ptr %t8301
  %r8303 = load i64, ptr %t8140
  store i64 %r8303, ptr %t8304
  %r8305 = load i64, ptr %t8304
  %r8306 = load i64, ptr %t8301
  %r8307 = load i64, ptr %t8304
  %r8308 = call i64 @tr_thread_start(i64 %r8306, i64 %r8307)
  store i64 %r8308, ptr %t8309
  %r8310 = load i64, ptr %t8309
  store i64 %r8310, ptr %t8311
  %r8312 = load i64, ptr %t8311
  store i64 %r8312, ptr %t8313
  store i64 0, ptr %t8314
  %r8315 = load i64, ptr %t8313
  %r8316 = load i64, ptr %t8314
  %r8317 = icmp eq i64 %r8315, %r8316
  %r8318 = zext i1 %r8317 to i64
  store i64 %r8318, ptr %t8319
  %r8320 = load i64, ptr %t8319
  %r8321 = icmp ne i64 %r8320, 0
  store i64 zeroinitializer, ptr %t8322
  br i1 %r8321, label %L8323, label %L8325
L8323:
  %r8326 = call i64 @rt_m_prefix()
  store i64 %r8326, ptr %t8327
  %r8328 = call i64 @rt_m_task_start()
  store i64 %r8328, ptr %t8329
  %r8330 = call i64 @rt_task_fail()
  store i64 %r8330, ptr %t8331
  %r8332 = load i64, ptr %t8331
  ret i64 %r8332
L8333:
  store i64 0, ptr %t8322
  br label %L8325
L8325:
  %r8334 = load i64, ptr %t8140
  store i64 %r8334, ptr %t8335
  %r8336 = load i64, ptr %t8335
  %r8337 = load i64, ptr %t8311
  store i64 %r8337, ptr %t8338
  %r8339 = load i64, ptr %t8338
  %r8340 = call i64 @rt_poke(i64 %r8336,i64 %r8339)
  store i64 %r8340, ptr %t8341
  %r8342 = load i64, ptr %t8140
  store i64 %r8342, ptr %t8343
  %r8344 = load i64, ptr %t8343
  ret i64 %r8344
}
define i64 @rt_task_join(i64 %a215) {
entry:
  %t8345 = alloca i64
  %t8347 = alloca i64
  %t8350 = alloca i64
  %t8354 = alloca i64
  %t8356 = alloca i64
  %t8358 = alloca i64
  %t8359 = alloca i64
  %t8364 = alloca i64
  %t8372 = alloca i64
  %t8374 = alloca i64
  %t8376 = alloca i64
  %t8367 = alloca i64
  %t8380 = alloca i64
  %t8381 = alloca i64
  %t8385 = alloca i64
  %t8388 = alloca i64
  %t8390 = alloca i64
  %t8392 = alloca i64
  %t8393 = alloca i64
  %t8397 = alloca i64
  %t8400 = alloca i64
  %t8401 = alloca i64
  %t8406 = alloca i64
  %t8414 = alloca i64
  %t8415 = alloca i64
  %t8419 = alloca i64
  %t8422 = alloca i64
  %t8409 = alloca i64
  %t8426 = alloca i64
  %t8430 = alloca i64
  store i64 %a215, ptr %t8345
  %r8346 = load i64, ptr %t8345
  store i64 %r8346, ptr %t8347
  %r8348 = load i64, ptr %t8347
  %r8349 = call i64 @rt_peek(i64 %r8348)
  store i64 %r8349, ptr %t8350
  %r8351 = load i64, ptr %t8350
  %r8352 = load i64, ptr %t8350
  %r8353 = call i64 @tr_thread_join(i64 %r8352)
  store i64 %r8353, ptr %t8354
  %r8355 = load i64, ptr %t8354
  store i64 %r8355, ptr %t8356
  %r8357 = load i64, ptr %t8356
  store i64 %r8357, ptr %t8358
  store i64 0, ptr %t8359
  %r8360 = load i64, ptr %t8358
  %r8361 = load i64, ptr %t8359
  %r8362 = icmp eq i64 %r8360, %r8361
  %r8363 = zext i1 %r8362 to i64
  store i64 %r8363, ptr %t8364
  %r8365 = load i64, ptr %t8364
  %r8366 = icmp ne i64 %r8365, 0
  store i64 zeroinitializer, ptr %t8367
  br i1 %r8366, label %L8368, label %L8370
L8368:
  %r8371 = call i64 @rt_m_prefix()
  store i64 %r8371, ptr %t8372
  %r8373 = call i64 @rt_m_task_join()
  store i64 %r8373, ptr %t8374
  %r8375 = call i64 @rt_task_fail()
  store i64 %r8375, ptr %t8376
  %r8377 = load i64, ptr %t8376
  ret i64 %r8377
L8378:
  store i64 0, ptr %t8367
  br label %L8370
L8370:
  %r8379 = load i64, ptr %t8345
  store i64 %r8379, ptr %t8380
  store i64 16, ptr %t8381
  %r8382 = load i64, ptr %t8380
  %r8383 = load i64, ptr %t8381
  %r8384 = call i64 @rt_add(i64 %r8382, i64 %r8383)
  store i64 %r8384, ptr %t8385
  %r8386 = load i64, ptr %t8385
  %r8387 = call i64 @rt_peek(i64 %r8386)
  store i64 %r8387, ptr %t8388
  %r8389 = load i64, ptr %t8388
  store i64 %r8389, ptr %t8390
  %r8391 = load i64, ptr %t8345
  store i64 %r8391, ptr %t8392
  store i64 8, ptr %t8393
  %r8394 = load i64, ptr %t8392
  %r8395 = load i64, ptr %t8393
  %r8396 = call i64 @rt_add(i64 %r8394, i64 %r8395)
  store i64 %r8396, ptr %t8397
  %r8398 = load i64, ptr %t8397
  %r8399 = call i64 @rt_peek(i64 %r8398)
  store i64 %r8399, ptr %t8400
  store i64 0, ptr %t8401
  %r8402 = load i64, ptr %t8400
  %r8403 = load i64, ptr %t8401
  %r8404 = icmp ne i64 %r8402, %r8403
  %r8405 = zext i1 %r8404 to i64
  store i64 %r8405, ptr %t8406
  %r8407 = load i64, ptr %t8406
  %r8408 = icmp ne i64 %r8407, 0
  store i64 zeroinitializer, ptr %t8409
  br i1 %r8408, label %L8410, label %L8412
L8410:
  %r8413 = load i64, ptr %t8345
  store i64 %r8413, ptr %t8414
  store i64 8, ptr %t8415
  %r8416 = load i64, ptr %t8414
  %r8417 = load i64, ptr %t8415
  %r8418 = call i64 @rt_add(i64 %r8416, i64 %r8417)
  store i64 %r8418, ptr %t8419
  %r8420 = load i64, ptr %t8419
  %r8421 = call i64 @rt_peek(i64 %r8420)
  store i64 %r8421, ptr %t8422
  %r8423 = load i64, ptr %t8422
  %r8424 = load i64, ptr %t8422
  call void @free(i64 %r8424)
  store i64 0, ptr %t8409
  br label %L8412
L8412:
  %r8425 = load i64, ptr %t8345
  store i64 %r8425, ptr %t8426
  %r8427 = load i64, ptr %t8426
  %r8428 = load i64, ptr %t8426
  call void @free(i64 %r8428)
  %r8429 = load i64, ptr %t8390
  store i64 %r8429, ptr %t8430
  %r8431 = load i64, ptr %t8430
  ret i64 %r8431
}
define i64 @rt_task_cancel(i64 %a216) {
entry:
  %t8432 = alloca i64
  %t8434 = alloca i64
  %t8436 = alloca i64
  %t8437 = alloca i64
  %t8441 = alloca i64
  %t8443 = alloca i64
  %t8446 = alloca i64
  %t8448 = alloca i64
  %t8450 = alloca i64
  %t8453 = alloca i64
  %t8454 = alloca i64
  store i64 %a216, ptr %t8432
  %r8433 = call i64 @rt_lock()
  store i64 %r8433, ptr %t8434
  %r8435 = load i64, ptr %t8432
  store i64 %r8435, ptr %t8436
  store i64 24, ptr %t8437
  %r8438 = load i64, ptr %t8436
  %r8439 = load i64, ptr %t8437
  %r8440 = call i64 @rt_add(i64 %r8438, i64 %r8439)
  store i64 %r8440, ptr %t8441
  %r8442 = load i64, ptr %t8441
  store i64 1, ptr %t8443
  %r8444 = load i64, ptr %t8443
  %r8445 = call i64 @rt_poke(i64 %r8442,i64 %r8444)
  store i64 %r8445, ptr %t8446
  %r8447 = call i64 @rt_unlock()
  store i64 %r8447, ptr %t8448
  %r8449 = load i64, ptr %t8432
  store i64 %r8449, ptr %t8450
  %r8451 = load i64, ptr %t8450
  %r8452 = call i64 @rt_task_join(i64 %r8451)
  store i64 %r8452, ptr %t8453
  store i64 0, ptr %t8454
  %r8455 = load i64, ptr %t8454
  ret i64 %r8455
}
define i64 @rt_task_cancelled() {
entry:
  %t8456 = alloca i64
  %t8459 = alloca i64
  %t8461 = alloca i64
  %t8463 = alloca i64
  %t8464 = alloca i64
  %t8469 = alloca i64
  %t8476 = alloca i64
  %t8472 = alloca i64
  %t8480 = alloca i64
  %t8482 = alloca i64
  %t8483 = alloca i64
  %t8487 = alloca i64
  %t8490 = alloca i64
  %t8492 = alloca i64
  %t8494 = alloca i64
  %t8496 = alloca i64
  %t8497 = alloca i64
  %t8502 = alloca i64
  %t8509 = alloca i64
  %t8505 = alloca i64
  %t8512 = alloca i64
  store i64 14, ptr %t8456
  %r8457 = load i64, ptr %t8456
  %r8458 = call i64 @rt_st(i64 %r8457)
  store i64 %r8458, ptr %t8459
  %r8460 = load i64, ptr %t8459
  store i64 %r8460, ptr %t8461
  %r8462 = load i64, ptr %t8461
  store i64 %r8462, ptr %t8463
  store i64 0, ptr %t8464
  %r8465 = load i64, ptr %t8463
  %r8466 = load i64, ptr %t8464
  %r8467 = icmp eq i64 %r8465, %r8466
  %r8468 = zext i1 %r8467 to i64
  store i64 %r8468, ptr %t8469
  %r8470 = load i64, ptr %t8469
  %r8471 = icmp ne i64 %r8470, 0
  store i64 zeroinitializer, ptr %t8472
  br i1 %r8471, label %L8473, label %L8475
L8473:
  store i64 0, ptr %t8476
  %r8477 = load i64, ptr %t8476
  ret i64 %r8477
L8478:
  store i64 0, ptr %t8472
  br label %L8475
L8475:
  %r8479 = call i64 @rt_lock()
  store i64 %r8479, ptr %t8480
  %r8481 = load i64, ptr %t8461
  store i64 %r8481, ptr %t8482
  store i64 24, ptr %t8483
  %r8484 = load i64, ptr %t8482
  %r8485 = load i64, ptr %t8483
  %r8486 = call i64 @rt_add(i64 %r8484, i64 %r8485)
  store i64 %r8486, ptr %t8487
  %r8488 = load i64, ptr %t8487
  %r8489 = call i64 @rt_peek(i64 %r8488)
  store i64 %r8489, ptr %t8490
  %r8491 = load i64, ptr %t8490
  store i64 %r8491, ptr %t8492
  %r8493 = call i64 @rt_unlock()
  store i64 %r8493, ptr %t8494
  %r8495 = load i64, ptr %t8492
  store i64 %r8495, ptr %t8496
  store i64 0, ptr %t8497
  %r8498 = load i64, ptr %t8496
  %r8499 = load i64, ptr %t8497
  %r8500 = icmp ne i64 %r8498, %r8499
  %r8501 = zext i1 %r8500 to i64
  store i64 %r8501, ptr %t8502
  %r8503 = load i64, ptr %t8502
  %r8504 = icmp ne i64 %r8503, 0
  store i64 zeroinitializer, ptr %t8505
  br i1 %r8504, label %L8506, label %L8508
L8506:
  store i64 1, ptr %t8509
  %r8510 = load i64, ptr %t8509
  ret i64 %r8510
L8511:
  store i64 0, ptr %t8505
  br label %L8508
L8508:
  store i64 0, ptr %t8512
  %r8513 = load i64, ptr %t8512
  ret i64 %r8513
}
define i64 @rt_task_enter(i64 %a217) {
entry:
  %t8514 = alloca i64
  %t8515 = alloca i64
  %t8518 = alloca i64
  %t8521 = alloca i64
  %t8522 = alloca i64
  store i64 %a217, ptr %t8514
  store i64 14, ptr %t8515
  %r8516 = load i64, ptr %t8515
  %r8517 = load i64, ptr %t8514
  store i64 %r8517, ptr %t8518
  %r8519 = load i64, ptr %t8518
  %r8520 = call i64 @rt_set_st(i64 %r8516,i64 %r8519)
  store i64 %r8520, ptr %t8521
  store i64 0, ptr %t8522
  %r8523 = load i64, ptr %t8522
  ret i64 %r8523
}
define i64 @rt_task_cells(i64 %a218) {
entry:
  %t8524 = alloca i64
  %t8526 = alloca i64
  %t8527 = alloca i64
  %t8531 = alloca i64
  %t8534 = alloca i64
  store i64 %a218, ptr %t8524
  %r8525 = load i64, ptr %t8524
  store i64 %r8525, ptr %t8526
  store i64 8, ptr %t8527
  %r8528 = load i64, ptr %t8526
  %r8529 = load i64, ptr %t8527
  %r8530 = call i64 @rt_add(i64 %r8528, i64 %r8529)
  store i64 %r8530, ptr %t8531
  %r8532 = load i64, ptr %t8531
  %r8533 = call i64 @rt_peek(i64 %r8532)
  store i64 %r8533, ptr %t8534
  %r8535 = load i64, ptr %t8534
  ret i64 %r8535
}
define i64 @rt_task_leave(i64 %a219,i64 %a220) {
entry:
  %t8536 = alloca i64
  %t8537 = alloca i64
  %t8539 = alloca i64
  %t8540 = alloca i64
  %t8544 = alloca i64
  %t8547 = alloca i64
  %t8550 = alloca i64
  %t8551 = alloca i64
  %t8554 = alloca i64
  %t8555 = alloca i64
  %t8560 = alloca i64
  %t8562 = alloca i64
  %t8567 = alloca i64
  %t8570 = alloca i64
  %t8571 = alloca i64
  %t8576 = alloca i64
  %t8578 = alloca i64
  %t8583 = alloca i64
  %t8586 = alloca i64
  %t8587 = alloca i64
  %t8592 = alloca i64
  %t8595 = alloca i64
  %t8600 = alloca i64
  %t8603 = alloca i64
  %t8604 = alloca i64
  %t8609 = alloca i64
  %t8619 = alloca i64
  %t8614 = alloca i64
  %t8621 = alloca i64
  %t8622 = alloca i64
  store i64 %a219, ptr %t8536
  store i64 %a220, ptr %t8537
  %r8538 = load i64, ptr %t8536
  store i64 %r8538, ptr %t8539
  store i64 16, ptr %t8540
  %r8541 = load i64, ptr %t8539
  %r8542 = load i64, ptr %t8540
  %r8543 = call i64 @rt_add(i64 %r8541, i64 %r8542)
  store i64 %r8543, ptr %t8544
  %r8545 = load i64, ptr %t8544
  %r8546 = load i64, ptr %t8537
  store i64 %r8546, ptr %t8547
  %r8548 = load i64, ptr %t8547
  %r8549 = call i64 @rt_poke(i64 %r8545,i64 %r8548)
  store i64 %r8549, ptr %t8550
  store i64 3, ptr %t8551
  %r8552 = load i64, ptr %t8551
  %r8553 = call i64 @rt_shared(i64 %r8552)
  store i64 %r8553, ptr %t8554
  store i64 0, ptr %t8555
  %r8556 = load i64, ptr %t8554
  %r8557 = load i64, ptr %t8555
  %r8558 = icmp ne i64 %r8556, %r8557
  %r8559 = zext i1 %r8558 to i64
  store i64 %r8559, ptr %t8560
  %r8561 = load i64, ptr %t8560
  store i64 %r8561, ptr %t8562
  %r8563 = load i64, ptr %t8562
  %r8564 = icmp ne i64 %r8563, 0
  br i1 %r8564, label %L8565, label %L8566
L8565:
  store i64 4, ptr %t8567
  %r8568 = load i64, ptr %t8567
  %r8569 = call i64 @rt_st(i64 %r8568)
  store i64 %r8569, ptr %t8570
  store i64 0, ptr %t8571
  %r8572 = load i64, ptr %t8570
  %r8573 = load i64, ptr %t8571
  %r8574 = icmp ne i64 %r8572, %r8573
  %r8575 = zext i1 %r8574 to i64
  store i64 %r8575, ptr %t8576
  %r8577 = load i64, ptr %t8576
  store i64 %r8577, ptr %t8578
  %r8579 = load i64, ptr %t8578
  %r8580 = icmp ne i64 %r8579, 0
  br i1 %r8580, label %L8582, label %L8581
L8581:
  store i64 9, ptr %t8583
  %r8584 = load i64, ptr %t8583
  %r8585 = call i64 @rt_st(i64 %r8584)
  store i64 %r8585, ptr %t8586
  store i64 0, ptr %t8587
  %r8588 = load i64, ptr %t8586
  %r8589 = load i64, ptr %t8587
  %r8590 = icmp ne i64 %r8588, %r8589
  %r8591 = zext i1 %r8590 to i64
  store i64 %r8591, ptr %t8592
  %r8593 = load i64, ptr %t8592
  store i64 %r8593, ptr %t8578
  br label %L8582
L8582:
  %r8594 = load i64, ptr %t8578
  store i64 %r8594, ptr %t8595
  %r8596 = load i64, ptr %t8595
  %r8597 = icmp ne i64 %r8596, 0
  br i1 %r8597, label %L8599, label %L8598
L8598:
  store i64 10, ptr %t8600
  %r8601 = load i64, ptr %t8600
  %r8602 = call i64 @rt_st(i64 %r8601)
  store i64 %r8602, ptr %t8603
  store i64 0, ptr %t8604
  %r8605 = load i64, ptr %t8603
  %r8606 = load i64, ptr %t8604
  %r8607 = icmp ne i64 %r8605, %r8606
  %r8608 = zext i1 %r8607 to i64
  store i64 %r8608, ptr %t8609
  %r8610 = load i64, ptr %t8609
  store i64 %r8610, ptr %t8595
  br label %L8599
L8599:
  %r8611 = load i64, ptr %t8595
  store i64 %r8611, ptr %t8562
  br label %L8566
L8566:
  %r8612 = load i64, ptr %t8562
  %r8613 = icmp ne i64 %r8612, 0
  store i64 zeroinitializer, ptr %t8614
  br i1 %r8613, label %L8615, label %L8617
L8615:
  %r8618 = call i64 @rt_report_leak()
  store i64 %r8618, ptr %t8619
  store i64 0, ptr %t8614
  br label %L8617
L8617:
  %r8620 = call i64 @rt_free_tables()
  store i64 %r8620, ptr %t8621
  store i64 0, ptr %t8622
  %r8623 = load i64, ptr %t8622
  ret i64 %r8623
}
define i64 @rt_report_leak() {
entry:
  %t8625 = alloca i64
  %t8626 = alloca i64
  %t8629 = alloca i64
  %t8632 = alloca i64
  %t8634 = alloca i64
  %t8635 = alloca i64
  %t8638 = alloca i64
  %t8641 = alloca i64
  %t8643 = alloca i64
  %t8644 = alloca i64
  %t8647 = alloca i64
  %t8650 = alloca i64
  %t8651 = alloca i64
  %t8654 = alloca i64
  %r8624 = call i64 @rt_m_task_leak()
  store i64 %r8624, ptr %t8625
  store i64 4, ptr %t8626
  %r8627 = load i64, ptr %t8626
  %r8628 = call i64 @rt_st(i64 %r8627)
  store i64 %r8628, ptr %t8629
  %r8630 = load i64, ptr %t8629
  %r8631 = call i64 @rt_err_int(i64 %r8630)
  store i64 %r8631, ptr %t8632
  %r8633 = call i64 @rt_m_stats_b()
  store i64 %r8633, ptr %t8634
  store i64 9, ptr %t8635
  %r8636 = load i64, ptr %t8635
  %r8637 = call i64 @rt_st(i64 %r8636)
  store i64 %r8637, ptr %t8638
  %r8639 = load i64, ptr %t8638
  %r8640 = call i64 @rt_err_int(i64 %r8639)
  store i64 %r8640, ptr %t8641
  %r8642 = call i64 @rt_m_stats_c()
  store i64 %r8642, ptr %t8643
  store i64 10, ptr %t8644
  %r8645 = load i64, ptr %t8644
  %r8646 = call i64 @rt_st(i64 %r8645)
  store i64 %r8646, ptr %t8647
  %r8648 = load i64, ptr %t8647
  %r8649 = call i64 @rt_err_int(i64 %r8648)
  store i64 %r8649, ptr %t8650
  store i64 10, ptr %t8651
  %r8652 = load i64, ptr %t8651
  %r8653 = call i64 @rt_err(i64 %r8652)
  store i64 %r8653, ptr %t8654
  ret i64 0
}
define i64 @rt_clear_string_cache() {
entry:
  %t8656 = alloca i64
  %t8658 = alloca i64
  %t8660 = alloca i64
  %r8655 = call i64 @tr_str_cache_clear()
  store i64 %r8655, ptr %t8656
  %r8657 = load i64, ptr %t8656
  store i64 %r8657, ptr %t8658
  %r8659 = load i64, ptr %t8658
  store i64 %r8659, ptr %t8660
  %r8661 = load i64, ptr %t8660
  %r8662 = load i64, ptr %t8660
  call void @free(i64 %r8662)
  ret i64 0
}
define i64 @rt_free_tables() {
entry:
  %t8664 = alloca i64
  %t8665 = alloca i64
  %t8668 = alloca i64
  %t8669 = alloca i64
  %t8674 = alloca i64
  %t8681 = alloca i64
  %t8684 = alloca i64
  %t8677 = alloca i64
  %t8687 = alloca i64
  %t8690 = alloca i64
  %t8691 = alloca i64
  %t8696 = alloca i64
  %t8703 = alloca i64
  %t8706 = alloca i64
  %t8699 = alloca i64
  %t8709 = alloca i64
  %t8711 = alloca i64
  %t8714 = alloca i64
  %t8715 = alloca i64
  %t8717 = alloca i64
  %t8720 = alloca i64
  %r8663 = call i64 @rt_clear_string_cache()
  store i64 %r8663, ptr %t8664
  store i64 0, ptr %t8665
  %r8666 = load i64, ptr %t8665
  %r8667 = call i64 @rt_st(i64 %r8666)
  store i64 %r8667, ptr %t8668
  store i64 0, ptr %t8669
  %r8670 = load i64, ptr %t8668
  %r8671 = load i64, ptr %t8669
  %r8672 = icmp ne i64 %r8670, %r8671
  %r8673 = zext i1 %r8672 to i64
  store i64 %r8673, ptr %t8674
  %r8675 = load i64, ptr %t8674
  %r8676 = icmp ne i64 %r8675, 0
  store i64 zeroinitializer, ptr %t8677
  br i1 %r8676, label %L8678, label %L8680
L8678:
  store i64 0, ptr %t8681
  %r8682 = load i64, ptr %t8681
  %r8683 = call i64 @rt_st(i64 %r8682)
  store i64 %r8683, ptr %t8684
  %r8685 = load i64, ptr %t8684
  %r8686 = load i64, ptr %t8684
  call void @free(i64 %r8686)
  store i64 0, ptr %t8677
  br label %L8680
L8680:
  store i64 5, ptr %t8687
  %r8688 = load i64, ptr %t8687
  %r8689 = call i64 @rt_st(i64 %r8688)
  store i64 %r8689, ptr %t8690
  store i64 0, ptr %t8691
  %r8692 = load i64, ptr %t8690
  %r8693 = load i64, ptr %t8691
  %r8694 = icmp ne i64 %r8692, %r8693
  %r8695 = zext i1 %r8694 to i64
  store i64 %r8695, ptr %t8696
  %r8697 = load i64, ptr %t8696
  %r8698 = icmp ne i64 %r8697, 0
  store i64 zeroinitializer, ptr %t8699
  br i1 %r8698, label %L8700, label %L8702
L8700:
  store i64 5, ptr %t8703
  %r8704 = load i64, ptr %t8703
  %r8705 = call i64 @rt_st(i64 %r8704)
  store i64 %r8705, ptr %t8706
  %r8707 = load i64, ptr %t8706
  %r8708 = load i64, ptr %t8706
  call void @free(i64 %r8708)
  store i64 0, ptr %t8699
  br label %L8702
L8702:
  store i64 0, ptr %t8709
  %r8710 = load i64, ptr %t8709
  store i64 0, ptr %t8711
  %r8712 = load i64, ptr %t8711
  %r8713 = call i64 @rt_set_st(i64 %r8710,i64 %r8712)
  store i64 %r8713, ptr %t8714
  store i64 5, ptr %t8715
  %r8716 = load i64, ptr %t8715
  store i64 0, ptr %t8717
  %r8718 = load i64, ptr %t8717
  %r8719 = call i64 @rt_set_st(i64 %r8716,i64 %r8718)
  store i64 %r8719, ptr %t8720
  ret i64 0
}
define i64 @rt_task_emit(i64 %a221,i64 %a222) {
entry:
  %t8721 = alloca i64
  %t8722 = alloca i64
  %t8724 = alloca i64
  %t8725 = alloca i64
  %t8729 = alloca i64
  %t8731 = alloca i64
  %t8733 = alloca i64
  %t8734 = alloca i64
  %t8739 = alloca i64
  %t8747 = alloca i64
  %t8749 = alloca i64
  %t8751 = alloca i64
  %t8742 = alloca i64
  %t8755 = alloca i64
  %t8758 = alloca i64
  %t8761 = alloca i64
  %t8763 = alloca i64
  %t8764 = alloca i64
  %t8768 = alloca i64
  %t8771 = alloca i64
  %t8774 = alloca i64
  %t8776 = alloca i64
  %t8777 = alloca i64
  %t8781 = alloca i64
  %t8783 = alloca i64
  %t8786 = alloca i64
  %t8788 = alloca i64
  %t8789 = alloca i64
  %t8792 = alloca i64
  %t8793 = alloca i64
  %t8798 = alloca i64
  %t8805 = alloca i64
  %t8808 = alloca i64
  %t8811 = alloca i64
  %t8812 = alloca i64
  %t8815 = alloca i64
  %t8816 = alloca i64
  %t8820 = alloca i64
  %t8823 = alloca i64
  %t8826 = alloca i64
  %t8801 = alloca i64
  %t8827 = alloca i64
  %t8830 = alloca i64
  %t8833 = alloca i64
  %t8835 = alloca i64
  %t8836 = alloca i64
  store i64 %a221, ptr %t8721
  store i64 %a222, ptr %t8722
  %r8723 = call i64 @rt_task_ready()
  store i64 %r8723, ptr %t8724
  store i64 24, ptr %t8725
  %r8726 = load i64, ptr %t8725
  %r8727 = load i64, ptr %t8725
  %r8728 = call i64 @malloc(i64 %r8727)
  store i64 %r8728, ptr %t8729
  %r8730 = load i64, ptr %t8729
  store i64 %r8730, ptr %t8731
  %r8732 = load i64, ptr %t8731
  store i64 %r8732, ptr %t8733
  store i64 0, ptr %t8734
  %r8735 = load i64, ptr %t8733
  %r8736 = load i64, ptr %t8734
  %r8737 = icmp eq i64 %r8735, %r8736
  %r8738 = zext i1 %r8737 to i64
  store i64 %r8738, ptr %t8739
  %r8740 = load i64, ptr %t8739
  %r8741 = icmp ne i64 %r8740, 0
  store i64 zeroinitializer, ptr %t8742
  br i1 %r8741, label %L8743, label %L8745
L8743:
  %r8746 = call i64 @rt_m_prefix()
  store i64 %r8746, ptr %t8747
  %r8748 = call i64 @rt_m_sig_alloc()
  store i64 %r8748, ptr %t8749
  %r8750 = call i64 @rt_task_fail()
  store i64 %r8750, ptr %t8751
  %r8752 = load i64, ptr %t8751
  ret i64 %r8752
L8753:
  store i64 0, ptr %t8742
  br label %L8745
L8745:
  %r8754 = load i64, ptr %t8731
  store i64 %r8754, ptr %t8755
  %r8756 = load i64, ptr %t8755
  %r8757 = load i64, ptr %t8721
  store i64 %r8757, ptr %t8758
  %r8759 = load i64, ptr %t8758
  %r8760 = call i64 @rt_poke(i64 %r8756,i64 %r8759)
  store i64 %r8760, ptr %t8761
  %r8762 = load i64, ptr %t8731
  store i64 %r8762, ptr %t8763
  store i64 8, ptr %t8764
  %r8765 = load i64, ptr %t8763
  %r8766 = load i64, ptr %t8764
  %r8767 = call i64 @rt_add(i64 %r8765, i64 %r8766)
  store i64 %r8767, ptr %t8768
  %r8769 = load i64, ptr %t8768
  %r8770 = load i64, ptr %t8722
  store i64 %r8770, ptr %t8771
  %r8772 = load i64, ptr %t8771
  %r8773 = call i64 @rt_poke(i64 %r8769,i64 %r8772)
  store i64 %r8773, ptr %t8774
  %r8775 = load i64, ptr %t8731
  store i64 %r8775, ptr %t8776
  store i64 16, ptr %t8777
  %r8778 = load i64, ptr %t8776
  %r8779 = load i64, ptr %t8777
  %r8780 = call i64 @rt_add(i64 %r8778, i64 %r8779)
  store i64 %r8780, ptr %t8781
  %r8782 = load i64, ptr %t8781
  store i64 0, ptr %t8783
  %r8784 = load i64, ptr %t8783
  %r8785 = call i64 @rt_poke(i64 %r8782,i64 %r8784)
  store i64 %r8785, ptr %t8786
  %r8787 = call i64 @rt_lock()
  store i64 %r8787, ptr %t8788
  store i64 1, ptr %t8789
  %r8790 = load i64, ptr %t8789
  %r8791 = call i64 @rt_shared(i64 %r8790)
  store i64 %r8791, ptr %t8792
  store i64 0, ptr %t8793
  %r8794 = load i64, ptr %t8792
  %r8795 = load i64, ptr %t8793
  %r8796 = icmp eq i64 %r8794, %r8795
  %r8797 = zext i1 %r8796 to i64
  store i64 %r8797, ptr %t8798
  %r8799 = load i64, ptr %t8798
  %r8800 = icmp ne i64 %r8799, 0
  store i64 zeroinitializer, ptr %t8801
  br i1 %r8800, label %L8802, label %L8803
L8802:
  store i64 0, ptr %t8805
  %r8806 = load i64, ptr %t8805
  %r8807 = load i64, ptr %t8731
  store i64 %r8807, ptr %t8808
  %r8809 = load i64, ptr %t8808
  %r8810 = call i64 @rt_set_shared(i64 %r8806,i64 %r8809)
  store i64 %r8810, ptr %t8811
  store i64 0, ptr %t8801
  br label %L8804
L8803:
  store i64 1, ptr %t8812
  %r8813 = load i64, ptr %t8812
  %r8814 = call i64 @rt_shared(i64 %r8813)
  store i64 %r8814, ptr %t8815
  store i64 16, ptr %t8816
  %r8817 = load i64, ptr %t8815
  %r8818 = load i64, ptr %t8816
  %r8819 = call i64 @rt_add(i64 %r8817, i64 %r8818)
  store i64 %r8819, ptr %t8820
  %r8821 = load i64, ptr %t8820
  %r8822 = load i64, ptr %t8731
  store i64 %r8822, ptr %t8823
  %r8824 = load i64, ptr %t8823
  %r8825 = call i64 @rt_poke(i64 %r8821,i64 %r8824)
  store i64 %r8825, ptr %t8826
  store i64 0, ptr %t8801
  br label %L8804
L8804:
  store i64 1, ptr %t8827
  %r8828 = load i64, ptr %t8827
  %r8829 = load i64, ptr %t8731
  store i64 %r8829, ptr %t8830
  %r8831 = load i64, ptr %t8830
  %r8832 = call i64 @rt_set_shared(i64 %r8828,i64 %r8831)
  store i64 %r8832, ptr %t8833
  call void @tr_wake()
  %r8834 = call i64 @rt_unlock()
  store i64 %r8834, ptr %t8835
  store i64 0, ptr %t8836
  %r8837 = load i64, ptr %t8836
  ret i64 %r8837
}
define i64 @rt_task_listen(i64 %a223) {
entry:
  %t8838 = alloca i64
  %t8840 = alloca i64
  %t8842 = alloca i64
  %t8845 = alloca i64
  %t8847 = alloca i64
  %t8848 = alloca i64
  %t8851 = alloca i64
  %t8853 = alloca i64
  %t8858 = alloca i64
  %t8859 = alloca i64
  %t8864 = alloca i64
  %t8868 = alloca i64
  %t8871 = alloca i64
  %t8873 = alloca i64
  %t8878 = alloca i64
  %t8886 = alloca i64
  %t8887 = alloca i64
  %t8892 = alloca i64
  %t8899 = alloca i64
  %t8902 = alloca i64
  %t8903 = alloca i64
  %t8907 = alloca i64
  %t8910 = alloca i64
  %t8913 = alloca i64
  %t8915 = alloca i64
  %t8916 = alloca i64
  %t8920 = alloca i64
  %t8923 = alloca i64
  %t8924 = alloca i64
  %t8928 = alloca i64
  %t8931 = alloca i64
  %t8934 = alloca i64
  %t8895 = alloca i64
  %t8935 = alloca i64
  %t8938 = alloca i64
  %t8940 = alloca i64
  %t8945 = alloca i64
  %t8952 = alloca i64
  %t8955 = alloca i64
  %t8958 = alloca i64
  %t8948 = alloca i64
  %t8960 = alloca i64
  %t8961 = alloca i64
  %t8965 = alloca i64
  %t8968 = alloca i64
  %t8970 = alloca i64
  %t8972 = alloca i64
  %t8976 = alloca i64
  %t8978 = alloca i64
  %t8881 = alloca i64
  %t8982 = alloca i64
  %t8985 = alloca i64
  %t8986 = alloca i64
  %t8990 = alloca i64
  %t8993 = alloca i64
  %t8996 = alloca i64
  %t8998 = alloca i64
  %t9000 = alloca i64
  %t9001 = alloca i64
  %t9006 = alloca i64
  %t9014 = alloca i64
  %t9016 = alloca i64
  %t9018 = alloca i64
  %t9020 = alloca i64
  %t9009 = alloca i64
  store i64 %a223, ptr %t8838
  %r8839 = call i64 @rt_task_ready()
  store i64 %r8839, ptr %t8840
  %r8841 = call i64 @rt_lock()
  store i64 %r8841, ptr %t8842
  br label %L8843
L8843:
  store i64 0, ptr %t8845
  %r8846 = load i64, ptr %t8845
  store i64 %r8846, ptr %t8847
  store i64 0, ptr %t8848
  %r8849 = load i64, ptr %t8848
  %r8850 = call i64 @rt_shared(i64 %r8849)
  store i64 %r8850, ptr %t8851
  %r8852 = load i64, ptr %t8851
  store i64 %r8852, ptr %t8853
  br label %L8854
L8854:
  %r8857 = load i64, ptr %t8853
  store i64 %r8857, ptr %t8858
  store i64 0, ptr %t8859
  %r8860 = load i64, ptr %t8858
  %r8861 = load i64, ptr %t8859
  %r8862 = icmp ne i64 %r8860, %r8861
  %r8863 = zext i1 %r8862 to i64
  store i64 %r8863, ptr %t8864
  %r8865 = load i64, ptr %t8864
  %r8866 = icmp ne i64 %r8865, 0
  br i1 %r8866, label %L8855, label %L8856
L8855:
  %r8867 = load i64, ptr %t8853
  store i64 %r8867, ptr %t8868
  %r8869 = load i64, ptr %t8868
  %r8870 = call i64 @rt_peek(i64 %r8869)
  store i64 %r8870, ptr %t8871
  %r8872 = load i64, ptr %t8838
  store i64 %r8872, ptr %t8873
  %r8874 = load i64, ptr %t8871
  %r8875 = load i64, ptr %t8873
  %r8876 = icmp eq i64 %r8874, %r8875
  %r8877 = zext i1 %r8876 to i64
  store i64 %r8877, ptr %t8878
  %r8879 = load i64, ptr %t8878
  %r8880 = icmp ne i64 %r8879, 0
  store i64 zeroinitializer, ptr %t8881
  br i1 %r8880, label %L8882, label %L8884
L8882:
  %r8885 = load i64, ptr %t8847
  store i64 %r8885, ptr %t8886
  store i64 0, ptr %t8887
  %r8888 = load i64, ptr %t8886
  %r8889 = load i64, ptr %t8887
  %r8890 = icmp eq i64 %r8888, %r8889
  %r8891 = zext i1 %r8890 to i64
  store i64 %r8891, ptr %t8892
  %r8893 = load i64, ptr %t8892
  %r8894 = icmp ne i64 %r8893, 0
  store i64 zeroinitializer, ptr %t8895
  br i1 %r8894, label %L8896, label %L8897
L8896:
  store i64 0, ptr %t8899
  %r8900 = load i64, ptr %t8899
  %r8901 = load i64, ptr %t8853
  store i64 %r8901, ptr %t8902
  store i64 16, ptr %t8903
  %r8904 = load i64, ptr %t8902
  %r8905 = load i64, ptr %t8903
  %r8906 = call i64 @rt_add(i64 %r8904, i64 %r8905)
  store i64 %r8906, ptr %t8907
  %r8908 = load i64, ptr %t8907
  %r8909 = call i64 @rt_peek(i64 %r8908)
  store i64 %r8909, ptr %t8910
  %r8911 = load i64, ptr %t8910
  %r8912 = call i64 @rt_set_shared(i64 %r8900,i64 %r8911)
  store i64 %r8912, ptr %t8913
  store i64 0, ptr %t8895
  br label %L8898
L8897:
  %r8914 = load i64, ptr %t8847
  store i64 %r8914, ptr %t8915
  store i64 16, ptr %t8916
  %r8917 = load i64, ptr %t8915
  %r8918 = load i64, ptr %t8916
  %r8919 = call i64 @rt_add(i64 %r8917, i64 %r8918)
  store i64 %r8919, ptr %t8920
  %r8921 = load i64, ptr %t8920
  %r8922 = load i64, ptr %t8853
  store i64 %r8922, ptr %t8923
  store i64 16, ptr %t8924
  %r8925 = load i64, ptr %t8923
  %r8926 = load i64, ptr %t8924
  %r8927 = call i64 @rt_add(i64 %r8925, i64 %r8926)
  store i64 %r8927, ptr %t8928
  %r8929 = load i64, ptr %t8928
  %r8930 = call i64 @rt_peek(i64 %r8929)
  store i64 %r8930, ptr %t8931
  %r8932 = load i64, ptr %t8931
  %r8933 = call i64 @rt_poke(i64 %r8921,i64 %r8932)
  store i64 %r8933, ptr %t8934
  store i64 0, ptr %t8895
  br label %L8898
L8898:
  store i64 1, ptr %t8935
  %r8936 = load i64, ptr %t8935
  %r8937 = call i64 @rt_shared(i64 %r8936)
  store i64 %r8937, ptr %t8938
  %r8939 = load i64, ptr %t8853
  store i64 %r8939, ptr %t8940
  %r8941 = load i64, ptr %t8938
  %r8942 = load i64, ptr %t8940
  %r8943 = icmp eq i64 %r8941, %r8942
  %r8944 = zext i1 %r8943 to i64
  store i64 %r8944, ptr %t8945
  %r8946 = load i64, ptr %t8945
  %r8947 = icmp ne i64 %r8946, 0
  store i64 zeroinitializer, ptr %t8948
  br i1 %r8947, label %L8949, label %L8951
L8949:
  store i64 1, ptr %t8952
  %r8953 = load i64, ptr %t8952
  %r8954 = load i64, ptr %t8847
  store i64 %r8954, ptr %t8955
  %r8956 = load i64, ptr %t8955
  %r8957 = call i64 @rt_set_shared(i64 %r8953,i64 %r8956)
  store i64 %r8957, ptr %t8958
  store i64 0, ptr %t8948
  br label %L8951
L8951:
  %r8959 = load i64, ptr %t8853
  store i64 %r8959, ptr %t8960
  store i64 8, ptr %t8961
  %r8962 = load i64, ptr %t8960
  %r8963 = load i64, ptr %t8961
  %r8964 = call i64 @rt_add(i64 %r8962, i64 %r8963)
  store i64 %r8964, ptr %t8965
  %r8966 = load i64, ptr %t8965
  %r8967 = call i64 @rt_peek(i64 %r8966)
  store i64 %r8967, ptr %t8968
  %r8969 = load i64, ptr %t8968
  store i64 %r8969, ptr %t8970
  %r8971 = load i64, ptr %t8853
  store i64 %r8971, ptr %t8972
  %r8973 = load i64, ptr %t8972
  %r8974 = load i64, ptr %t8972
  call void @free(i64 %r8974)
  %r8975 = call i64 @rt_unlock()
  store i64 %r8975, ptr %t8976
  %r8977 = load i64, ptr %t8970
  store i64 %r8977, ptr %t8978
  %r8979 = load i64, ptr %t8978
  ret i64 %r8979
L8980:
  store i64 0, ptr %t8881
  br label %L8884
L8884:
  %r8981 = load i64, ptr %t8853
  store i64 %r8981, ptr %t8982
  %r8983 = load i64, ptr %t8982
  store i64 %r8983, ptr %t8847
  %r8984 = load i64, ptr %t8853
  store i64 %r8984, ptr %t8985
  store i64 16, ptr %t8986
  %r8987 = load i64, ptr %t8985
  %r8988 = load i64, ptr %t8986
  %r8989 = call i64 @rt_add(i64 %r8987, i64 %r8988)
  store i64 %r8989, ptr %t8990
  %r8991 = load i64, ptr %t8990
  %r8992 = call i64 @rt_peek(i64 %r8991)
  store i64 %r8992, ptr %t8993
  %r8994 = load i64, ptr %t8993
  store i64 %r8994, ptr %t8853
  br label %L8854
L8856:
  %r8995 = call i64 @tr_wait()
  store i64 %r8995, ptr %t8996
  %r8997 = load i64, ptr %t8996
  store i64 %r8997, ptr %t8998
  %r8999 = load i64, ptr %t8998
  store i64 %r8999, ptr %t9000
  store i64 0, ptr %t9001
  %r9002 = load i64, ptr %t9000
  %r9003 = load i64, ptr %t9001
  %r9004 = icmp eq i64 %r9002, %r9003
  %r9005 = zext i1 %r9004 to i64
  store i64 %r9005, ptr %t9006
  %r9007 = load i64, ptr %t9006
  %r9008 = icmp ne i64 %r9007, 0
  store i64 zeroinitializer, ptr %t9009
  br i1 %r9008, label %L9010, label %L9012
L9010:
  %r9013 = call i64 @rt_unlock()
  store i64 %r9013, ptr %t9014
  %r9015 = call i64 @rt_m_prefix()
  store i64 %r9015, ptr %t9016
  %r9017 = call i64 @rt_m_sig_wait()
  store i64 %r9017, ptr %t9018
  %r9019 = call i64 @rt_task_fail()
  store i64 %r9019, ptr %t9020
  %r9021 = load i64, ptr %t9020
  ret i64 %r9021
L9022:
  store i64 0, ptr %t9009
  br label %L9012
L9012:
  br label %L8843
L8844:
  ret i64 0
}
@train_zero = private constant [1 x i64] zeroinitializer

