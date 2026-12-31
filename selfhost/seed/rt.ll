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
  %t4241 = alloca i64
  %t4243 = alloca i64
  %t4248 = alloca i64
  %t4252 = alloca i64
  %t4255 = alloca i64
  %t4258 = alloca i64
  %t4260 = alloca i64
  %t4263 = alloca i64
  %t4266 = alloca i64
  %t4269 = alloca i64
  %t4272 = alloca i64
  %t4275 = alloca i64
  %t4278 = alloca i64
  %t4279 = alloca i64
  %t4283 = alloca i64
  %t4286 = alloca i64
  %t4289 = alloca i64
  %t4291 = alloca i64
  %t4293 = alloca i64
  %t4295 = alloca i64
  %t4298 = alloca i64
  %t4301 = alloca i64
  %t4302 = alloca i64
  %t4307 = alloca i64
  %t4315 = alloca i64
  %t4317 = alloca i64
  %t4320 = alloca i64
  %t4323 = alloca i64
  %t4310 = alloca i64
  %t4327 = alloca i64
  %t4329 = alloca i64
  %t4332 = alloca i64
  %t4334 = alloca i64
  %t4337 = alloca i64
  %t4339 = alloca i64
  %t4341 = alloca i64
  %t4344 = alloca i64
  %t4346 = alloca i64
  %t4349 = alloca i64
  %t4351 = alloca i64
  %t4353 = alloca i64
  %t4356 = alloca i64
  %t4357 = alloca i64
  %t4361 = alloca i64
  %t4364 = alloca i64
  %t4365 = alloca i64
  %t4368 = alloca i64
  %t4369 = alloca i64
  %t4373 = alloca i64
  %t4376 = alloca i64
  %t4377 = alloca i64
  %t4379 = alloca i64
  %t4382 = alloca i64
  %t4383 = alloca i64
  %t4387 = alloca i64
  %t4390 = alloca i64
  %t4391 = alloca i64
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
  br label %L4237
L4237:
  %r4240 = load i64, ptr %t4222
  store i64 %r4240, ptr %t4241
  %r4242 = load i64, ptr %t4207
  store i64 %r4242, ptr %t4243
  %r4244 = load i64, ptr %t4241
  %r4245 = load i64, ptr %t4243
  %r4246 = icmp slt i64 %r4244, %r4245
  %r4247 = zext i1 %r4246 to i64
  store i64 %r4247, ptr %t4248
  %r4249 = load i64, ptr %t4248
  %r4250 = icmp ne i64 %r4249, 0
  br i1 %r4250, label %L4238, label %L4239
L4238:
  %r4251 = load i64, ptr %t4219
  store i64 %r4251, ptr %t4252
  %r4253 = load i64, ptr %t4252
  %r4254 = load i64, ptr %t4176
  store i64 %r4254, ptr %t4255
  %r4256 = load i64, ptr %t4255
  %r4257 = call i64 @rt_v_slot(i64 %r4256)
  store i64 %r4257, ptr %t4258
  %r4259 = load i64, ptr %t4258
  store i64 2, ptr %t4260
  %r4261 = load i64, ptr %t4260
  %r4262 = call i64 @rt_at(i64 %r4259,i64 %r4261)
  store i64 %r4262, ptr %t4263
  %r4264 = load i64, ptr %t4263
  %r4265 = call i64 @rt_peek(i64 %r4264)
  store i64 %r4265, ptr %t4266
  %r4267 = load i64, ptr %t4266
  %r4268 = load i64, ptr %t4222
  store i64 %r4268, ptr %t4269
  %r4270 = load i64, ptr %t4269
  %r4271 = call i64 @rt_at(i64 %r4267,i64 %r4270)
  store i64 %r4271, ptr %t4272
  %r4273 = load i64, ptr %t4272
  %r4274 = call i64 @rt_peek(i64 %r4273)
  store i64 %r4274, ptr %t4275
  %r4276 = load i64, ptr %t4275
  %r4277 = call i64 @rt_vec_drop_elem(i64 %r4253,i64 %r4276)
  store i64 %r4277, ptr %t4278
  store i64 1, ptr %t4279
  %r4280 = load i64, ptr %t4222
  %r4281 = load i64, ptr %t4279
  %r4282 = call i64 @rt_add(i64 %r4280, i64 %r4281)
  store i64 %r4282, ptr %t4283
  %r4284 = load i64, ptr %t4283
  store i64 %r4284, ptr %t4222
  br label %L4237
L4239:
  %r4285 = load i64, ptr %t4176
  store i64 %r4285, ptr %t4286
  %r4287 = load i64, ptr %t4286
  %r4288 = call i64 @rt_v_slot(i64 %r4287)
  store i64 %r4288, ptr %t4289
  %r4290 = load i64, ptr %t4289
  store i64 %r4290, ptr %t4291
  %r4292 = load i64, ptr %t4291
  store i64 %r4292, ptr %t4293
  %r4294 = load i64, ptr %t4293
  store i64 1, ptr %t4295
  %r4296 = load i64, ptr %t4295
  %r4297 = call i64 @rt_at(i64 %r4294,i64 %r4296)
  store i64 %r4297, ptr %t4298
  %r4299 = load i64, ptr %t4298
  %r4300 = call i64 @rt_peek(i64 %r4299)
  store i64 %r4300, ptr %t4301
  store i64 -2, ptr %t4302
  %r4303 = load i64, ptr %t4301
  %r4304 = load i64, ptr %t4302
  %r4305 = icmp ne i64 %r4303, %r4304
  %r4306 = zext i1 %r4305 to i64
  store i64 %r4306, ptr %t4307
  %r4308 = load i64, ptr %t4307
  %r4309 = icmp ne i64 %r4308, 0
  store i64 zeroinitializer, ptr %t4310
  br i1 %r4309, label %L4311, label %L4313
L4311:
  %r4314 = load i64, ptr %t4291
  store i64 %r4314, ptr %t4315
  %r4316 = load i64, ptr %t4315
  store i64 2, ptr %t4317
  %r4318 = load i64, ptr %t4317
  %r4319 = call i64 @rt_at(i64 %r4316,i64 %r4318)
  store i64 %r4319, ptr %t4320
  %r4321 = load i64, ptr %t4320
  %r4322 = call i64 @rt_peek(i64 %r4321)
  store i64 %r4322, ptr %t4323
  %r4324 = load i64, ptr %t4323
  %r4325 = load i64, ptr %t4323
  call void @free(i64 %r4325)
  store i64 0, ptr %t4310
  br label %L4313
L4313:
  %r4326 = load i64, ptr %t4291
  store i64 %r4326, ptr %t4327
  %r4328 = load i64, ptr %t4327
  store i64 2, ptr %t4329
  %r4330 = load i64, ptr %t4329
  %r4331 = call i64 @rt_at(i64 %r4328,i64 %r4330)
  store i64 %r4331, ptr %t4332
  %r4333 = load i64, ptr %t4332
  store i64 0, ptr %t4334
  %r4335 = load i64, ptr %t4334
  %r4336 = call i64 @rt_poke(i64 %r4333,i64 %r4335)
  store i64 %r4336, ptr %t4337
  %r4338 = load i64, ptr %t4291
  store i64 %r4338, ptr %t4339
  %r4340 = load i64, ptr %t4339
  store i64 1, ptr %t4341
  %r4342 = load i64, ptr %t4341
  %r4343 = call i64 @rt_at(i64 %r4340,i64 %r4342)
  store i64 %r4343, ptr %t4344
  %r4345 = load i64, ptr %t4344
  store i64 -1, ptr %t4346
  %r4347 = load i64, ptr %t4346
  %r4348 = call i64 @rt_poke(i64 %r4345,i64 %r4347)
  store i64 %r4348, ptr %t4349
  %r4350 = load i64, ptr %t4291
  store i64 %r4350, ptr %t4351
  %r4352 = load i64, ptr %t4351
  store i64 8, ptr %t4353
  %r4354 = load i64, ptr %t4353
  %r4355 = call i64 @rt_st(i64 %r4354)
  store i64 %r4355, ptr %t4356
  store i64 1, ptr %t4357
  %r4358 = load i64, ptr %t4356
  %r4359 = load i64, ptr %t4357
  %r4360 = call i64 @rt_sub(i64 %r4358, i64 %r4359)
  store i64 %r4360, ptr %t4361
  %r4362 = load i64, ptr %t4361
  %r4363 = call i64 @rt_poke(i64 %r4352,i64 %r4362)
  store i64 %r4363, ptr %t4364
  store i64 8, ptr %t4365
  %r4366 = load i64, ptr %t4365
  %r4367 = load i64, ptr %t4176
  store i64 %r4367, ptr %t4368
  store i64 1, ptr %t4369
  %r4370 = load i64, ptr %t4368
  %r4371 = load i64, ptr %t4369
  %r4372 = call i64 @rt_add(i64 %r4370, i64 %r4371)
  store i64 %r4372, ptr %t4373
  %r4374 = load i64, ptr %t4373
  %r4375 = call i64 @rt_set_st(i64 %r4366,i64 %r4374)
  store i64 %r4375, ptr %t4376
  store i64 9, ptr %t4377
  %r4378 = load i64, ptr %t4377
  store i64 9, ptr %t4379
  %r4380 = load i64, ptr %t4379
  %r4381 = call i64 @rt_st(i64 %r4380)
  store i64 %r4381, ptr %t4382
  store i64 1, ptr %t4383
  %r4384 = load i64, ptr %t4382
  %r4385 = load i64, ptr %t4383
  %r4386 = call i64 @rt_sub(i64 %r4384, i64 %r4385)
  store i64 %r4386, ptr %t4387
  %r4388 = load i64, ptr %t4387
  %r4389 = call i64 @rt_set_st(i64 %r4378,i64 %r4388)
  store i64 %r4389, ptr %t4390
  store i64 0, ptr %t4391
  %r4392 = load i64, ptr %t4391
  ret i64 %r4392
}
define i64 @rt_vec_len(i64 %a150) {
entry:
  %t4393 = alloca i64
  %t4395 = alloca i64
  %t4398 = alloca i64
  %t4401 = alloca i64
  store i64 %a150, ptr %t4393
  %r4394 = load i64, ptr %t4393
  store i64 %r4394, ptr %t4395
  %r4396 = load i64, ptr %t4395
  %r4397 = call i64 @rt_vec_obj(i64 %r4396)
  store i64 %r4397, ptr %t4398
  %r4399 = load i64, ptr %t4398
  %r4400 = call i64 @rt_peek(i64 %r4399)
  store i64 %r4400, ptr %t4401
  %r4402 = load i64, ptr %t4401
  ret i64 %r4402
}
define i64 @rt_vec_room(i64 %a151,i64 %a152) {
entry:
  %t4403 = alloca i64
  %t4404 = alloca i64
  %t4406 = alloca i64
  %t4408 = alloca i64
  %t4411 = alloca i64
  %t4414 = alloca i64
  %t4415 = alloca i64
  %t4420 = alloca i64
  %t4428 = alloca i64
  %t4423 = alloca i64
  %t4432 = alloca i64
  %t4434 = alloca i64
  %t4436 = alloca i64
  %t4439 = alloca i64
  %t4442 = alloca i64
  %t4447 = alloca i64
  %t4455 = alloca i64
  %t4457 = alloca i64
  %t4460 = alloca i64
  %t4463 = alloca i64
  %t4466 = alloca i64
  %t4468 = alloca i64
  %t4471 = alloca i64
  %t4473 = alloca i64
  %t4475 = alloca i64
  %t4477 = alloca i64
  %t4478 = alloca i64
  %t4482 = alloca i64
  %t4487 = alloca i64
  %t4495 = alloca i64
  %t4490 = alloca i64
  %t4497 = alloca i64
  %t4499 = alloca i64
  %t4502 = alloca i64
  %t4505 = alloca i64
  %t4507 = alloca i64
  %t4510 = alloca i64
  %t4513 = alloca i64
  %t4516 = alloca i64
  %t4517 = alloca i64
  %t4521 = alloca i64
  %t4524 = alloca i64
  %t4527 = alloca i64
  %t4529 = alloca i64
  %t4531 = alloca i64
  %t4534 = alloca i64
  %t4537 = alloca i64
  %t4540 = alloca i64
  %t4450 = alloca i64
  store i64 %a151, ptr %t4403
  store i64 %a152, ptr %t4404
  %r4405 = load i64, ptr %t4403
  store i64 %r4405, ptr %t4406
  %r4407 = load i64, ptr %t4406
  store i64 1, ptr %t4408
  %r4409 = load i64, ptr %t4408
  %r4410 = call i64 @rt_at(i64 %r4407,i64 %r4409)
  store i64 %r4410, ptr %t4411
  %r4412 = load i64, ptr %t4411
  %r4413 = call i64 @rt_peek(i64 %r4412)
  store i64 %r4413, ptr %t4414
  store i64 -2, ptr %t4415
  %r4416 = load i64, ptr %t4414
  %r4417 = load i64, ptr %t4415
  %r4418 = icmp eq i64 %r4416, %r4417
  %r4419 = zext i1 %r4418 to i64
  store i64 %r4419, ptr %t4420
  %r4421 = load i64, ptr %t4420
  %r4422 = icmp ne i64 %r4421, 0
  store i64 zeroinitializer, ptr %t4423
  br i1 %r4422, label %L4424, label %L4426
L4424:
  %r4427 = load i64, ptr %t4403
  store i64 %r4427, ptr %t4428
  %r4429 = load i64, ptr %t4428
  %r4430 = load i64, ptr %t4428
  call void @tr_vec_materialize(i64 %r4430)
  store i64 0, ptr %t4423
  br label %L4426
L4426:
  %r4431 = load i64, ptr %t4404
  store i64 %r4431, ptr %t4432
  %r4433 = load i64, ptr %t4403
  store i64 %r4433, ptr %t4434
  %r4435 = load i64, ptr %t4434
  store i64 1, ptr %t4436
  %r4437 = load i64, ptr %t4436
  %r4438 = call i64 @rt_at(i64 %r4435,i64 %r4437)
  store i64 %r4438, ptr %t4439
  %r4440 = load i64, ptr %t4439
  %r4441 = call i64 @rt_peek(i64 %r4440)
  store i64 %r4441, ptr %t4442
  %r4443 = load i64, ptr %t4432
  %r4444 = load i64, ptr %t4442
  %r4445 = icmp sgt i64 %r4443, %r4444
  %r4446 = zext i1 %r4445 to i64
  store i64 %r4446, ptr %t4447
  %r4448 = load i64, ptr %t4447
  %r4449 = icmp ne i64 %r4448, 0
  store i64 zeroinitializer, ptr %t4450
  br i1 %r4449, label %L4451, label %L4453
L4451:
  %r4454 = load i64, ptr %t4403
  store i64 %r4454, ptr %t4455
  %r4456 = load i64, ptr %t4455
  store i64 1, ptr %t4457
  %r4458 = load i64, ptr %t4457
  %r4459 = call i64 @rt_at(i64 %r4456,i64 %r4458)
  store i64 %r4459, ptr %t4460
  %r4461 = load i64, ptr %t4460
  %r4462 = call i64 @rt_peek(i64 %r4461)
  store i64 %r4462, ptr %t4463
  %r4464 = load i64, ptr %t4463
  %r4465 = load i64, ptr %t4404
  store i64 %r4465, ptr %t4466
  %r4467 = load i64, ptr %t4466
  store i64 8, ptr %t4468
  %r4469 = load i64, ptr %t4468
  %r4470 = call i64 @rt_grown_cap(i64 %r4464,i64 %r4467,i64 %r4469)
  store i64 %r4470, ptr %t4471
  %r4472 = load i64, ptr %t4471
  store i64 %r4472, ptr %t4473
  %r4474 = load i64, ptr %t4473
  store i64 %r4474, ptr %t4475
  %r4476 = call i64 @rt_max_word()
  store i64 %r4476, ptr %t4477
  store i64 8, ptr %t4478
  %r4479 = load i64, ptr %t4477
  %r4480 = load i64, ptr %t4478
  %r4481 = call i64 @rt_wquotient(i64 %r4479, i64 %r4480, i64 7)
  store i64 %r4481, ptr %t4482
  %r4483 = load i64, ptr %t4475
  %r4484 = load i64, ptr %t4482
  %r4485 = icmp sgt i64 %r4483, %r4484
  %r4486 = zext i1 %r4485 to i64
  store i64 %r4486, ptr %t4487
  %r4488 = load i64, ptr %t4487
  %r4489 = icmp ne i64 %r4488, 0
  store i64 zeroinitializer, ptr %t4490
  br i1 %r4489, label %L4491, label %L4493
L4491:
  %r4494 = call i64 @rt_sv_fail()
  store i64 %r4494, ptr %t4495
  store i64 0, ptr %t4490
  br label %L4493
L4493:
  %r4496 = load i64, ptr %t4403
  store i64 %r4496, ptr %t4497
  %r4498 = load i64, ptr %t4497
  store i64 2, ptr %t4499
  %r4500 = load i64, ptr %t4499
  %r4501 = call i64 @rt_at(i64 %r4498,i64 %r4500)
  store i64 %r4501, ptr %t4502
  %r4503 = load i64, ptr %t4502
  %r4504 = load i64, ptr %t4403
  store i64 %r4504, ptr %t4505
  %r4506 = load i64, ptr %t4505
  store i64 2, ptr %t4507
  %r4508 = load i64, ptr %t4507
  %r4509 = call i64 @rt_at(i64 %r4506,i64 %r4508)
  store i64 %r4509, ptr %t4510
  %r4511 = load i64, ptr %t4510
  %r4512 = call i64 @rt_peek(i64 %r4511)
  store i64 %r4512, ptr %t4513
  %r4514 = load i64, ptr %t4513
  %r4515 = load i64, ptr %t4473
  store i64 %r4515, ptr %t4516
  store i64 8, ptr %t4517
  %r4518 = load i64, ptr %t4516
  %r4519 = load i64, ptr %t4517
  %r4520 = call i64 @rt_mul(i64 %r4518, i64 %r4519)
  store i64 %r4520, ptr %t4521
  %r4522 = load i64, ptr %t4521
  %r4523 = call i64 @rt_resize(i64 %r4514,i64 %r4522)
  store i64 %r4523, ptr %t4524
  %r4525 = load i64, ptr %t4524
  %r4526 = call i64 @rt_poke(i64 %r4503,i64 %r4525)
  store i64 %r4526, ptr %t4527
  %r4528 = load i64, ptr %t4403
  store i64 %r4528, ptr %t4529
  %r4530 = load i64, ptr %t4529
  store i64 1, ptr %t4531
  %r4532 = load i64, ptr %t4531
  %r4533 = call i64 @rt_at(i64 %r4530,i64 %r4532)
  store i64 %r4533, ptr %t4534
  %r4535 = load i64, ptr %t4534
  %r4536 = load i64, ptr %t4473
  store i64 %r4536, ptr %t4537
  %r4538 = load i64, ptr %t4537
  %r4539 = call i64 @rt_poke(i64 %r4535,i64 %r4538)
  store i64 %r4539, ptr %t4540
  store i64 0, ptr %t4450
  br label %L4453
L4453:
  %r4541 = load i64, ptr %t4450
  ret i64 %r4541
}
define i64 @rt_vec_push(i64 %a153,i64 %a154) {
entry:
  %t4542 = alloca i64
  %t4543 = alloca i64
  %t4545 = alloca i64
  %t4548 = alloca i64
  %t4550 = alloca i64
  %t4552 = alloca i64
  %t4555 = alloca i64
  %t4557 = alloca i64
  %t4559 = alloca i64
  %t4562 = alloca i64
  %t4563 = alloca i64
  %t4567 = alloca i64
  %t4570 = alloca i64
  %t4572 = alloca i64
  %t4574 = alloca i64
  %t4577 = alloca i64
  %t4580 = alloca i64
  %t4583 = alloca i64
  %t4586 = alloca i64
  %t4589 = alloca i64
  %t4592 = alloca i64
  %t4594 = alloca i64
  %t4597 = alloca i64
  %t4598 = alloca i64
  %t4602 = alloca i64
  %t4605 = alloca i64
  %t4606 = alloca i64
  store i64 %a153, ptr %t4542
  store i64 %a154, ptr %t4543
  %r4544 = load i64, ptr %t4542
  store i64 %r4544, ptr %t4545
  %r4546 = load i64, ptr %t4545
  %r4547 = call i64 @rt_vec_obj(i64 %r4546)
  store i64 %r4547, ptr %t4548
  %r4549 = load i64, ptr %t4548
  store i64 %r4549, ptr %t4550
  %r4551 = load i64, ptr %t4550
  store i64 %r4551, ptr %t4552
  %r4553 = load i64, ptr %t4552
  %r4554 = call i64 @rt_peek(i64 %r4553)
  store i64 %r4554, ptr %t4555
  %r4556 = load i64, ptr %t4555
  store i64 %r4556, ptr %t4557
  %r4558 = load i64, ptr %t4550
  store i64 %r4558, ptr %t4559
  %r4560 = load i64, ptr %t4559
  %r4561 = load i64, ptr %t4557
  store i64 %r4561, ptr %t4562
  store i64 1, ptr %t4563
  %r4564 = load i64, ptr %t4562
  %r4565 = load i64, ptr %t4563
  %r4566 = call i64 @rt_add(i64 %r4564, i64 %r4565)
  store i64 %r4566, ptr %t4567
  %r4568 = load i64, ptr %t4567
  %r4569 = call i64 @rt_vec_room(i64 %r4560,i64 %r4568)
  store i64 %r4569, ptr %t4570
  %r4571 = load i64, ptr %t4550
  store i64 %r4571, ptr %t4572
  %r4573 = load i64, ptr %t4572
  store i64 2, ptr %t4574
  %r4575 = load i64, ptr %t4574
  %r4576 = call i64 @rt_at(i64 %r4573,i64 %r4575)
  store i64 %r4576, ptr %t4577
  %r4578 = load i64, ptr %t4577
  %r4579 = call i64 @rt_peek(i64 %r4578)
  store i64 %r4579, ptr %t4580
  %r4581 = load i64, ptr %t4580
  %r4582 = load i64, ptr %t4557
  store i64 %r4582, ptr %t4583
  %r4584 = load i64, ptr %t4583
  %r4585 = call i64 @rt_at(i64 %r4581,i64 %r4584)
  store i64 %r4585, ptr %t4586
  %r4587 = load i64, ptr %t4586
  %r4588 = load i64, ptr %t4543
  store i64 %r4588, ptr %t4589
  %r4590 = load i64, ptr %t4589
  %r4591 = call i64 @rt_poke(i64 %r4587,i64 %r4590)
  store i64 %r4591, ptr %t4592
  %r4593 = load i64, ptr %t4550
  store i64 %r4593, ptr %t4594
  %r4595 = load i64, ptr %t4594
  %r4596 = load i64, ptr %t4557
  store i64 %r4596, ptr %t4597
  store i64 1, ptr %t4598
  %r4599 = load i64, ptr %t4597
  %r4600 = load i64, ptr %t4598
  %r4601 = call i64 @rt_add(i64 %r4599, i64 %r4600)
  store i64 %r4601, ptr %t4602
  %r4603 = load i64, ptr %t4602
  %r4604 = call i64 @rt_poke(i64 %r4595,i64 %r4603)
  store i64 %r4604, ptr %t4605
  store i64 0, ptr %t4606
  %r4607 = load i64, ptr %t4606
  ret i64 %r4607
}
define i64 @rt_vec_get(i64 %a155,i64 %a156) {
entry:
  %t4608 = alloca i64
  %t4609 = alloca i64
  %t4611 = alloca i64
  %t4614 = alloca i64
  %t4619 = alloca i64
  store i64 %a155, ptr %t4608
  store i64 %a156, ptr %t4609
  %r4610 = load i64, ptr %t4608
  store i64 %r4610, ptr %t4611
  %r4612 = load i64, ptr %t4611
  %r4613 = load i64, ptr %t4609
  store i64 %r4613, ptr %t4614
  %r4615 = load i64, ptr %t4614
  %r4616 = load i64, ptr %t4611
  %r4617 = load i64, ptr %t4614
  %r4618 = call i64 @tr_vec_get_word(i64 %r4616, i64 %r4617)
  store i64 %r4618, ptr %t4619
  %r4620 = load i64, ptr %t4619
  ret i64 %r4620
}
define i64 @rt_vec_set(i64 %a157,i64 %a158,i64 %a159) {
entry:
  %t4621 = alloca i64
  %t4622 = alloca i64
  %t4623 = alloca i64
  %t4625 = alloca i64
  %t4628 = alloca i64
  %t4631 = alloca i64
  %t4637 = alloca i64
  store i64 %a157, ptr %t4621
  store i64 %a158, ptr %t4622
  store i64 %a159, ptr %t4623
  %r4624 = load i64, ptr %t4621
  store i64 %r4624, ptr %t4625
  %r4626 = load i64, ptr %t4625
  %r4627 = load i64, ptr %t4622
  store i64 %r4627, ptr %t4628
  %r4629 = load i64, ptr %t4628
  %r4630 = load i64, ptr %t4623
  store i64 %r4630, ptr %t4631
  %r4632 = load i64, ptr %t4631
  %r4633 = load i64, ptr %t4625
  %r4634 = load i64, ptr %t4628
  %r4635 = load i64, ptr %t4631
  %r4636 = call i64 @tr_vec_set_word(i64 %r4633, i64 %r4634, i64 %r4635)
  store i64 %r4636, ptr %t4637
  %r4638 = load i64, ptr %t4637
  ret i64 %r4638
}
define i64 @rt_vec_pushk(i64 %a160,i64 %a161,i64 %a162) {
entry:
  %t4639 = alloca i64
  %t4640 = alloca i64
  %t4641 = alloca i64
  %t4643 = alloca i64
  %t4646 = alloca i64
  %t4648 = alloca i64
  %t4651 = alloca i64
  %t4654 = alloca i64
  %t4657 = alloca i64
  %t4659 = alloca i64
  %t4662 = alloca i64
  %t4665 = alloca i64
  store i64 %a160, ptr %t4639
  store i64 %a161, ptr %t4640
  store i64 %a162, ptr %t4641
  %r4642 = load i64, ptr %t4639
  store i64 %r4642, ptr %t4643
  %r4644 = load i64, ptr %t4643
  %r4645 = call i64 @rt_vec_obj(i64 %r4644)
  store i64 %r4645, ptr %t4646
  %r4647 = load i64, ptr %t4646
  store i64 3, ptr %t4648
  %r4649 = load i64, ptr %t4648
  %r4650 = call i64 @rt_at(i64 %r4647,i64 %r4649)
  store i64 %r4650, ptr %t4651
  %r4652 = load i64, ptr %t4651
  %r4653 = load i64, ptr %t4641
  store i64 %r4653, ptr %t4654
  %r4655 = load i64, ptr %t4654
  %r4656 = call i64 @rt_poke(i64 %r4652,i64 %r4655)
  store i64 %r4656, ptr %t4657
  %r4658 = load i64, ptr %t4639
  store i64 %r4658, ptr %t4659
  %r4660 = load i64, ptr %t4659
  %r4661 = load i64, ptr %t4640
  store i64 %r4661, ptr %t4662
  %r4663 = load i64, ptr %t4662
  %r4664 = call i64 @rt_vec_push(i64 %r4660,i64 %r4663)
  store i64 %r4664, ptr %t4665
  %r4666 = load i64, ptr %t4665
  ret i64 %r4666
}
define i64 @rt_vec_set_own(i64 %a163,i64 %a164,i64 %a165,i64 %a166) {
entry:
  %t4667 = alloca i64
  %t4668 = alloca i64
  %t4669 = alloca i64
  %t4670 = alloca i64
  %t4672 = alloca i64
  %t4675 = alloca i64
  %t4677 = alloca i64
  %t4679 = alloca i64
  %t4682 = alloca i64
  %t4687 = alloca i64
  %t4689 = alloca i64
  %t4691 = alloca i64
  %t4693 = alloca i64
  %t4696 = alloca i64
  %t4699 = alloca i64
  %t4702 = alloca i64
  %t4704 = alloca i64
  %t4707 = alloca i64
  %t4715 = alloca i64
  %t4718 = alloca i64
  %t4721 = alloca i64
  %t4723 = alloca i64
  %t4726 = alloca i64
  %t4729 = alloca i64
  %t4732 = alloca i64
  %t4710 = alloca i64
  %t4733 = alloca i64
  store i64 %a163, ptr %t4667
  store i64 %a164, ptr %t4668
  store i64 %a165, ptr %t4669
  store i64 %a166, ptr %t4670
  %r4671 = load i64, ptr %t4667
  store i64 %r4671, ptr %t4672
  %r4673 = load i64, ptr %t4672
  %r4674 = call i64 @rt_vec_obj(i64 %r4673)
  store i64 %r4674, ptr %t4675
  %r4676 = load i64, ptr %t4675
  store i64 %r4676, ptr %t4677
  %r4678 = load i64, ptr %t4677
  store i64 %r4678, ptr %t4679
  %r4680 = load i64, ptr %t4679
  %r4681 = load i64, ptr %t4668
  store i64 %r4681, ptr %t4682
  %r4683 = load i64, ptr %t4682
  %r4684 = load i64, ptr %t4679
  %r4685 = load i64, ptr %t4682
  %r4686 = call i64 @tr_vec_place(i64 %r4684, i64 %r4685)
  store i64 %r4686, ptr %t4687
  %r4688 = load i64, ptr %t4687
  store i64 %r4688, ptr %t4689
  %r4690 = load i64, ptr %t4677
  store i64 %r4690, ptr %t4691
  %r4692 = load i64, ptr %t4691
  store i64 3, ptr %t4693
  %r4694 = load i64, ptr %t4693
  %r4695 = call i64 @rt_at(i64 %r4692,i64 %r4694)
  store i64 %r4695, ptr %t4696
  %r4697 = load i64, ptr %t4696
  %r4698 = load i64, ptr %t4670
  store i64 %r4698, ptr %t4699
  %r4700 = load i64, ptr %t4699
  %r4701 = call i64 @rt_poke(i64 %r4697,i64 %r4700)
  store i64 %r4701, ptr %t4702
  %r4703 = load i64, ptr %t4670
  store i64 %r4703, ptr %t4704
  %r4705 = load i64, ptr %t4704
  %r4706 = call i64 @rt_plain(i64 %r4705)
  store i64 %r4706, ptr %t4707
  %r4708 = load i64, ptr %t4707
  %r4709 = icmp ne i64 %r4708, 0
  store i64 zeroinitializer, ptr %t4710
  br i1 %r4709, label %L4711, label %L4712
L4711:
  %r4714 = load i64, ptr %t4689
  store i64 %r4714, ptr %t4715
  %r4716 = load i64, ptr %t4715
  %r4717 = load i64, ptr %t4669
  store i64 %r4717, ptr %t4718
  %r4719 = load i64, ptr %t4718
  %r4720 = call i64 @rt_poke(i64 %r4716,i64 %r4719)
  store i64 %r4720, ptr %t4721
  store i64 0, ptr %t4710
  br label %L4713
L4712:
  %r4722 = load i64, ptr %t4689
  store i64 %r4722, ptr %t4723
  %r4724 = load i64, ptr %t4723
  %r4725 = load i64, ptr %t4669
  store i64 %r4725, ptr %t4726
  %r4727 = load i64, ptr %t4726
  %r4728 = load i64, ptr %t4670
  store i64 %r4728, ptr %t4729
  %r4730 = load i64, ptr %t4729
  %r4731 = call i64 @rt_vec_replace(i64 %r4724,i64 %r4727,i64 %r4730)
  store i64 %r4731, ptr %t4732
  store i64 0, ptr %t4710
  br label %L4713
L4713:
  store i64 0, ptr %t4733
  %r4734 = load i64, ptr %t4733
  ret i64 %r4734
}
define i64 @rt_vec_replace(i64 %a167,i64 %a168,i64 %a169) {
entry:
  %t4735 = alloca i64
  %t4736 = alloca i64
  %t4737 = alloca i64
  %t4739 = alloca i64
  %t4742 = alloca i64
  %t4744 = alloca i64
  %t4746 = alloca i64
  %t4749 = alloca i64
  %t4752 = alloca i64
  %t4754 = alloca i64
  %t4757 = alloca i64
  %t4760 = alloca i64
  store i64 %a167, ptr %t4735
  store i64 %a168, ptr %t4736
  store i64 %a169, ptr %t4737
  %r4738 = load i64, ptr %t4735
  store i64 %r4738, ptr %t4739
  %r4740 = load i64, ptr %t4739
  %r4741 = call i64 @rt_peek(i64 %r4740)
  store i64 %r4741, ptr %t4742
  %r4743 = load i64, ptr %t4742
  store i64 %r4743, ptr %t4744
  %r4745 = load i64, ptr %t4735
  store i64 %r4745, ptr %t4746
  %r4747 = load i64, ptr %t4746
  %r4748 = load i64, ptr %t4736
  store i64 %r4748, ptr %t4749
  %r4750 = load i64, ptr %t4749
  %r4751 = call i64 @rt_poke(i64 %r4747,i64 %r4750)
  store i64 %r4751, ptr %t4752
  %r4753 = load i64, ptr %t4737
  store i64 %r4753, ptr %t4754
  %r4755 = load i64, ptr %t4754
  %r4756 = load i64, ptr %t4744
  store i64 %r4756, ptr %t4757
  %r4758 = load i64, ptr %t4757
  %r4759 = call i64 @rt_vec_drop_elem(i64 %r4755,i64 %r4758)
  store i64 %r4759, ptr %t4760
  ret i64 0
}
define i64 @rt_vec_repeat(i64 %a170,i64 %a171,i64 %a172,i64 %a173) {
entry:
  %t4761 = alloca i64
  %t4762 = alloca i64
  %t4763 = alloca i64
  %t4764 = alloca i64
  %t4766 = alloca i64
  %t4767 = alloca i64
  %t4772 = alloca i64
  %t4780 = alloca i64
  %t4783 = alloca i64
  %t4786 = alloca i64
  %t4787 = alloca i64
  %t4775 = alloca i64
  %t4791 = alloca i64
  %t4794 = alloca i64
  %t4802 = alloca i64
  %t4805 = alloca i64
  %t4807 = alloca i64
  %t4809 = alloca i64
  %t4812 = alloca i64
  %t4814 = alloca i64
  %t4816 = alloca i64
  %t4818 = alloca i64
  %t4819 = alloca i64
  %t4823 = alloca i64
  %t4825 = alloca i64
  %t4829 = alloca i64
  %t4834 = alloca i64
  %t4842 = alloca i64
  %t4837 = alloca i64
  %t4844 = alloca i64
  %t4846 = alloca i64
  %t4850 = alloca i64
  %t4852 = alloca i64
  %t4854 = alloca i64
  %t4855 = alloca i64
  %t4860 = alloca i64
  %t4862 = alloca i64
  %t4868 = alloca i64
  %t4870 = alloca i64
  %t4873 = alloca i64
  %t4876 = alloca i64
  %t4877 = alloca i64
  %t4882 = alloca i64
  %t4885 = alloca i64
  %t4891 = alloca i64
  %t4892 = alloca i64
  %t4897 = alloca i64
  %t4900 = alloca i64
  %t4906 = alloca i64
  %t4907 = alloca i64
  %t4912 = alloca i64
  %t4921 = alloca i64
  %t4923 = alloca i64
  %t4926 = alloca i64
  %t4928 = alloca i64
  %t4931 = alloca i64
  %t4933 = alloca i64
  %t4935 = alloca i64
  %t4938 = alloca i64
  %t4941 = alloca i64
  %t4944 = alloca i64
  %t4946 = alloca i64
  %t4948 = alloca i64
  %t4951 = alloca i64
  %t4954 = alloca i64
  %t4957 = alloca i64
  %t4959 = alloca i64
  %t4962 = alloca i64
  %t4965 = alloca i64
  %t4966 = alloca i64
  %t4916 = alloca i64
  %t4970 = alloca i64
  %t4973 = alloca i64
  %t4976 = alloca i64
  %t4978 = alloca i64
  %t4980 = alloca i64
  %t4983 = alloca i64
  %t4986 = alloca i64
  %t4989 = alloca i64
  %t4991 = alloca i64
  %t4993 = alloca i64
  %t4996 = alloca i64
  %t4999 = alloca i64
  %t5002 = alloca i64
  %t5005 = alloca i64
  %t5007 = alloca i64
  %t5009 = alloca i64
  %t5012 = alloca i64
  %t5015 = alloca i64
  %t5016 = alloca i64
  %t5018 = alloca i64
  %t5023 = alloca i64
  %t5025 = alloca i64
  %t5030 = alloca i64
  %t5034 = alloca i64
  %t5036 = alloca i64
  %t5038 = alloca i64
  %t5040 = alloca i64
  %t5042 = alloca i64
  %t5046 = alloca i64
  %t5051 = alloca i64
  %t5059 = alloca i64
  %t5061 = alloca i64
  %t5065 = alloca i64
  %t5054 = alloca i64
  %t5068 = alloca i64
  %t5071 = alloca i64
  %t5074 = alloca i64
  %t5077 = alloca i64
  %t5080 = alloca i64
  %t5081 = alloca i64
  %t5085 = alloca i64
  %t5091 = alloca i64
  %t5093 = alloca i64
  %t5097 = alloca i64
  %t5100 = alloca i64
  %t5103 = alloca i64
  %t5106 = alloca i64
  %t5107 = alloca i64
  %t4797 = alloca i64
  %t5111 = alloca i64
  %t5114 = alloca i64
  %t5117 = alloca i64
  %t5120 = alloca i64
  %t5121 = alloca i64
  %t5123 = alloca i64
  %t5128 = alloca i64
  %t5130 = alloca i64
  %t5135 = alloca i64
  %t5139 = alloca i64
  %t5142 = alloca i64
  %t5145 = alloca i64
  %t5148 = alloca i64
  %t5151 = alloca i64
  %t5152 = alloca i64
  %t5156 = alloca i64
  %t5158 = alloca i64
  store i64 %a170, ptr %t4761
  store i64 %a171, ptr %t4762
  store i64 %a172, ptr %t4763
  store i64 %a173, ptr %t4764
  %r4765 = load i64, ptr %t4764
  store i64 %r4765, ptr %t4766
  store i64 0, ptr %t4767
  %r4768 = load i64, ptr %t4766
  %r4769 = load i64, ptr %t4767
  %r4770 = icmp sle i64 %r4768, %r4769
  %r4771 = zext i1 %r4770 to i64
  store i64 %r4771, ptr %t4772
  %r4773 = load i64, ptr %t4772
  %r4774 = icmp ne i64 %r4773, 0
  store i64 zeroinitializer, ptr %t4775
  br i1 %r4774, label %L4776, label %L4778
L4776:
  %r4779 = load i64, ptr %t4763
  store i64 %r4779, ptr %t4780
  %r4781 = load i64, ptr %t4780
  %r4782 = load i64, ptr %t4762
  store i64 %r4782, ptr %t4783
  %r4784 = load i64, ptr %t4783
  %r4785 = call i64 @rt_vec_drop_elem(i64 %r4781,i64 %r4784)
  store i64 %r4785, ptr %t4786
  store i64 0, ptr %t4787
  %r4788 = load i64, ptr %t4787
  ret i64 %r4788
L4789:
  store i64 0, ptr %t4775
  br label %L4778
L4778:
  %r4790 = load i64, ptr %t4763
  store i64 %r4790, ptr %t4791
  %r4792 = load i64, ptr %t4791
  %r4793 = call i64 @rt_plain(i64 %r4792)
  store i64 %r4793, ptr %t4794
  %r4795 = load i64, ptr %t4794
  %r4796 = icmp ne i64 %r4795, 0
  store i64 zeroinitializer, ptr %t4797
  br i1 %r4796, label %L4798, label %L4800
L4798:
  %r4801 = load i64, ptr %t4761
  store i64 %r4801, ptr %t4802
  %r4803 = load i64, ptr %t4802
  %r4804 = call i64 @rt_vec_obj(i64 %r4803)
  store i64 %r4804, ptr %t4805
  %r4806 = load i64, ptr %t4805
  store i64 %r4806, ptr %t4807
  %r4808 = load i64, ptr %t4807
  store i64 %r4808, ptr %t4809
  %r4810 = load i64, ptr %t4809
  %r4811 = call i64 @rt_peek(i64 %r4810)
  store i64 %r4811, ptr %t4812
  %r4813 = load i64, ptr %t4812
  store i64 %r4813, ptr %t4814
  %r4815 = load i64, ptr %t4764
  store i64 %r4815, ptr %t4816
  %r4817 = call i64 @rt_max_word()
  store i64 %r4817, ptr %t4818
  store i64 8, ptr %t4819
  %r4820 = load i64, ptr %t4818
  %r4821 = load i64, ptr %t4819
  %r4822 = call i64 @rt_wquotient(i64 %r4820, i64 %r4821, i64 7)
  store i64 %r4822, ptr %t4823
  %r4824 = load i64, ptr %t4814
  store i64 %r4824, ptr %t4825
  %r4826 = load i64, ptr %t4823
  %r4827 = load i64, ptr %t4825
  %r4828 = call i64 @rt_sub(i64 %r4826, i64 %r4827)
  store i64 %r4828, ptr %t4829
  %r4830 = load i64, ptr %t4816
  %r4831 = load i64, ptr %t4829
  %r4832 = icmp sgt i64 %r4830, %r4831
  %r4833 = zext i1 %r4832 to i64
  store i64 %r4833, ptr %t4834
  %r4835 = load i64, ptr %t4834
  %r4836 = icmp ne i64 %r4835, 0
  store i64 zeroinitializer, ptr %t4837
  br i1 %r4836, label %L4838, label %L4840
L4838:
  %r4841 = call i64 @rt_sv_fail()
  store i64 %r4841, ptr %t4842
  store i64 0, ptr %t4837
  br label %L4840
L4840:
  %r4843 = load i64, ptr %t4814
  store i64 %r4843, ptr %t4844
  %r4845 = load i64, ptr %t4764
  store i64 %r4845, ptr %t4846
  %r4847 = load i64, ptr %t4844
  %r4848 = load i64, ptr %t4846
  %r4849 = call i64 @rt_add(i64 %r4847, i64 %r4848)
  store i64 %r4849, ptr %t4850
  %r4851 = load i64, ptr %t4850
  store i64 %r4851, ptr %t4852
  %r4853 = load i64, ptr %t4814
  store i64 %r4853, ptr %t4854
  store i64 0, ptr %t4855
  %r4856 = load i64, ptr %t4854
  %r4857 = load i64, ptr %t4855
  %r4858 = icmp eq i64 %r4856, %r4857
  %r4859 = zext i1 %r4858 to i64
  store i64 %r4859, ptr %t4860
  %r4861 = load i64, ptr %t4860
  store i64 %r4861, ptr %t4862
  %r4863 = load i64, ptr %t4862
  %r4864 = icmp ne i64 %r4863, 0
  br i1 %r4864, label %L4865, label %L4866
L4865:
  %r4867 = load i64, ptr %t4807
  store i64 %r4867, ptr %t4868
  %r4869 = load i64, ptr %t4868
  store i64 1, ptr %t4870
  %r4871 = load i64, ptr %t4870
  %r4872 = call i64 @rt_at(i64 %r4869,i64 %r4871)
  store i64 %r4872, ptr %t4873
  %r4874 = load i64, ptr %t4873
  %r4875 = call i64 @rt_peek(i64 %r4874)
  store i64 %r4875, ptr %t4876
  store i64 0, ptr %t4877
  %r4878 = load i64, ptr %t4876
  %r4879 = load i64, ptr %t4877
  %r4880 = icmp eq i64 %r4878, %r4879
  %r4881 = zext i1 %r4880 to i64
  store i64 %r4881, ptr %t4882
  %r4883 = load i64, ptr %t4882
  store i64 %r4883, ptr %t4862
  br label %L4866
L4866:
  %r4884 = load i64, ptr %t4862
  store i64 %r4884, ptr %t4885
  %r4886 = load i64, ptr %t4885
  %r4887 = icmp ne i64 %r4886, 0
  br i1 %r4887, label %L4888, label %L4889
L4888:
  %r4890 = load i64, ptr %t4764
  store i64 %r4890, ptr %t4891
  store i64 256, ptr %t4892
  %r4893 = load i64, ptr %t4891
  %r4894 = load i64, ptr %t4892
  %r4895 = icmp sge i64 %r4893, %r4894
  %r4896 = zext i1 %r4895 to i64
  store i64 %r4896, ptr %t4897
  %r4898 = load i64, ptr %t4897
  store i64 %r4898, ptr %t4885
  br label %L4889
L4889:
  %r4899 = load i64, ptr %t4885
  store i64 %r4899, ptr %t4900
  %r4901 = load i64, ptr %t4900
  %r4902 = icmp ne i64 %r4901, 0
  br i1 %r4902, label %L4903, label %L4904
L4903:
  %r4905 = load i64, ptr %t4764
  store i64 %r4905, ptr %t4906
  store i64 4096, ptr %t4907
  %r4908 = load i64, ptr %t4906
  %r4909 = load i64, ptr %t4907
  %r4910 = icmp sle i64 %r4908, %r4909
  %r4911 = zext i1 %r4910 to i64
  store i64 %r4911, ptr %t4912
  %r4913 = load i64, ptr %t4912
  store i64 %r4913, ptr %t4900
  br label %L4904
L4904:
  %r4914 = load i64, ptr %t4900
  %r4915 = icmp ne i64 %r4914, 0
  store i64 zeroinitializer, ptr %t4916
  br i1 %r4915, label %L4917, label %L4919
L4917:
  %r4920 = load i64, ptr %t4807
  store i64 %r4920, ptr %t4921
  %r4922 = load i64, ptr %t4921
  store i64 1, ptr %t4923
  %r4924 = load i64, ptr %t4923
  %r4925 = call i64 @rt_at(i64 %r4922,i64 %r4924)
  store i64 %r4925, ptr %t4926
  %r4927 = load i64, ptr %t4926
  store i64 -2, ptr %t4928
  %r4929 = load i64, ptr %t4928
  %r4930 = call i64 @rt_poke(i64 %r4927,i64 %r4929)
  store i64 %r4930, ptr %t4931
  %r4932 = load i64, ptr %t4807
  store i64 %r4932, ptr %t4933
  %r4934 = load i64, ptr %t4933
  store i64 2, ptr %t4935
  %r4936 = load i64, ptr %t4935
  %r4937 = call i64 @rt_at(i64 %r4934,i64 %r4936)
  store i64 %r4937, ptr %t4938
  %r4939 = load i64, ptr %t4938
  %r4940 = load i64, ptr %t4762
  store i64 %r4940, ptr %t4941
  %r4942 = load i64, ptr %t4941
  %r4943 = call i64 @rt_poke(i64 %r4939,i64 %r4942)
  store i64 %r4943, ptr %t4944
  %r4945 = load i64, ptr %t4807
  store i64 %r4945, ptr %t4946
  %r4947 = load i64, ptr %t4946
  store i64 3, ptr %t4948
  %r4949 = load i64, ptr %t4948
  %r4950 = call i64 @rt_at(i64 %r4947,i64 %r4949)
  store i64 %r4950, ptr %t4951
  %r4952 = load i64, ptr %t4951
  %r4953 = load i64, ptr %t4763
  store i64 %r4953, ptr %t4954
  %r4955 = load i64, ptr %t4954
  %r4956 = call i64 @rt_poke(i64 %r4952,i64 %r4955)
  store i64 %r4956, ptr %t4957
  %r4958 = load i64, ptr %t4807
  store i64 %r4958, ptr %t4959
  %r4960 = load i64, ptr %t4959
  %r4961 = load i64, ptr %t4764
  store i64 %r4961, ptr %t4962
  %r4963 = load i64, ptr %t4962
  %r4964 = call i64 @rt_poke(i64 %r4960,i64 %r4963)
  store i64 %r4964, ptr %t4965
  store i64 0, ptr %t4966
  %r4967 = load i64, ptr %t4966
  ret i64 %r4967
L4968:
  store i64 0, ptr %t4916
  br label %L4919
L4919:
  %r4969 = load i64, ptr %t4807
  store i64 %r4969, ptr %t4970
  %r4971 = load i64, ptr %t4970
  %r4972 = load i64, ptr %t4852
  store i64 %r4972, ptr %t4973
  %r4974 = load i64, ptr %t4973
  %r4975 = call i64 @rt_vec_room(i64 %r4971,i64 %r4974)
  store i64 %r4975, ptr %t4976
  %r4977 = load i64, ptr %t4807
  store i64 %r4977, ptr %t4978
  %r4979 = load i64, ptr %t4978
  store i64 3, ptr %t4980
  %r4981 = load i64, ptr %t4980
  %r4982 = call i64 @rt_at(i64 %r4979,i64 %r4981)
  store i64 %r4982, ptr %t4983
  %r4984 = load i64, ptr %t4983
  %r4985 = load i64, ptr %t4763
  store i64 %r4985, ptr %t4986
  %r4987 = load i64, ptr %t4986
  %r4988 = call i64 @rt_poke(i64 %r4984,i64 %r4987)
  store i64 %r4988, ptr %t4989
  %r4990 = load i64, ptr %t4807
  store i64 %r4990, ptr %t4991
  %r4992 = load i64, ptr %t4991
  store i64 2, ptr %t4993
  %r4994 = load i64, ptr %t4993
  %r4995 = call i64 @rt_at(i64 %r4992,i64 %r4994)
  store i64 %r4995, ptr %t4996
  %r4997 = load i64, ptr %t4996
  %r4998 = call i64 @rt_peek(i64 %r4997)
  store i64 %r4998, ptr %t4999
  %r5000 = load i64, ptr %t4999
  %r5001 = load i64, ptr %t4814
  store i64 %r5001, ptr %t5002
  %r5003 = load i64, ptr %t5002
  %r5004 = call i64 @rt_at(i64 %r5000,i64 %r5003)
  store i64 %r5004, ptr %t5005
  %r5006 = load i64, ptr %t5005
  store i64 %r5006, ptr %t5007
  %r5008 = load i64, ptr %t5007
  store i64 %r5008, ptr %t5009
  %r5010 = load i64, ptr %t5009
  %r5011 = load i64, ptr %t4762
  store i64 %r5011, ptr %t5012
  %r5013 = load i64, ptr %t5012
  %r5014 = call i64 @rt_poke(i64 %r5010,i64 %r5013)
  store i64 %r5014, ptr %t5015
  store i64 1, ptr %t5016
  %r5017 = load i64, ptr %t5016
  store i64 %r5017, ptr %t5018
  br label %L5019
L5019:
  %r5022 = load i64, ptr %t5018
  store i64 %r5022, ptr %t5023
  %r5024 = load i64, ptr %t4764
  store i64 %r5024, ptr %t5025
  %r5026 = load i64, ptr %t5023
  %r5027 = load i64, ptr %t5025
  %r5028 = icmp slt i64 %r5026, %r5027
  %r5029 = zext i1 %r5028 to i64
  store i64 %r5029, ptr %t5030
  %r5031 = load i64, ptr %t5030
  %r5032 = icmp ne i64 %r5031, 0
  br i1 %r5032, label %L5020, label %L5021
L5020:
  %r5033 = load i64, ptr %t5018
  store i64 %r5033, ptr %t5034
  %r5035 = load i64, ptr %t5034
  store i64 %r5035, ptr %t5036
  %r5037 = load i64, ptr %t5036
  store i64 %r5037, ptr %t5038
  %r5039 = load i64, ptr %t4764
  store i64 %r5039, ptr %t5040
  %r5041 = load i64, ptr %t5018
  store i64 %r5041, ptr %t5042
  %r5043 = load i64, ptr %t5040
  %r5044 = load i64, ptr %t5042
  %r5045 = call i64 @rt_sub(i64 %r5043, i64 %r5044)
  store i64 %r5045, ptr %t5046
  %r5047 = load i64, ptr %t5038
  %r5048 = load i64, ptr %t5046
  %r5049 = icmp sgt i64 %r5047, %r5048
  %r5050 = zext i1 %r5049 to i64
  store i64 %r5050, ptr %t5051
  %r5052 = load i64, ptr %t5051
  %r5053 = icmp ne i64 %r5052, 0
  store i64 zeroinitializer, ptr %t5054
  br i1 %r5053, label %L5055, label %L5057
L5055:
  %r5058 = load i64, ptr %t4764
  store i64 %r5058, ptr %t5059
  %r5060 = load i64, ptr %t5018
  store i64 %r5060, ptr %t5061
  %r5062 = load i64, ptr %t5059
  %r5063 = load i64, ptr %t5061
  %r5064 = call i64 @rt_sub(i64 %r5062, i64 %r5063)
  store i64 %r5064, ptr %t5065
  %r5066 = load i64, ptr %t5065
  store i64 %r5066, ptr %t5036
  store i64 0, ptr %t5054
  br label %L5057
L5057:
  %r5067 = load i64, ptr %t5007
  store i64 %r5067, ptr %t5068
  %r5069 = load i64, ptr %t5068
  %r5070 = load i64, ptr %t5018
  store i64 %r5070, ptr %t5071
  %r5072 = load i64, ptr %t5071
  %r5073 = call i64 @rt_at(i64 %r5069,i64 %r5072)
  store i64 %r5073, ptr %t5074
  %r5075 = load i64, ptr %t5074
  %r5076 = load i64, ptr %t5007
  store i64 %r5076, ptr %t5077
  %r5078 = load i64, ptr %t5077
  %r5079 = load i64, ptr %t5036
  store i64 %r5079, ptr %t5080
  store i64 8, ptr %t5081
  %r5082 = load i64, ptr %t5080
  %r5083 = load i64, ptr %t5081
  %r5084 = call i64 @rt_mul(i64 %r5082, i64 %r5083)
  store i64 %r5084, ptr %t5085
  %r5086 = load i64, ptr %t5085
  %r5087 = load i64, ptr %t5074
  %r5088 = load i64, ptr %t5077
  %r5089 = load i64, ptr %t5085
  %r5090 = call i64 @memcpy(i64 %r5087, i64 %r5088, i64 %r5089)
  store i64 %r5090, ptr %t5091
  %r5092 = load i64, ptr %t5036
  store i64 %r5092, ptr %t5093
  %r5094 = load i64, ptr %t5018
  %r5095 = load i64, ptr %t5093
  %r5096 = call i64 @rt_add(i64 %r5094, i64 %r5095)
  store i64 %r5096, ptr %t5097
  %r5098 = load i64, ptr %t5097
  store i64 %r5098, ptr %t5018
  br label %L5019
L5021:
  %r5099 = load i64, ptr %t4807
  store i64 %r5099, ptr %t5100
  %r5101 = load i64, ptr %t5100
  %r5102 = load i64, ptr %t4852
  store i64 %r5102, ptr %t5103
  %r5104 = load i64, ptr %t5103
  %r5105 = call i64 @rt_poke(i64 %r5101,i64 %r5104)
  store i64 %r5105, ptr %t5106
  store i64 0, ptr %t5107
  %r5108 = load i64, ptr %t5107
  ret i64 %r5108
L5109:
  store i64 0, ptr %t4797
  br label %L4800
L4800:
  %r5110 = load i64, ptr %t4761
  store i64 %r5110, ptr %t5111
  %r5112 = load i64, ptr %t5111
  %r5113 = load i64, ptr %t4762
  store i64 %r5113, ptr %t5114
  %r5115 = load i64, ptr %t5114
  %r5116 = load i64, ptr %t4763
  store i64 %r5116, ptr %t5117
  %r5118 = load i64, ptr %t5117
  %r5119 = call i64 @rt_vec_pushk(i64 %r5112,i64 %r5115,i64 %r5118)
  store i64 %r5119, ptr %t5120
  store i64 1, ptr %t5121
  %r5122 = load i64, ptr %t5121
  store i64 %r5122, ptr %t5123
  br label %L5124
L5124:
  %r5127 = load i64, ptr %t5123
  store i64 %r5127, ptr %t5128
  %r5129 = load i64, ptr %t4764
  store i64 %r5129, ptr %t5130
  %r5131 = load i64, ptr %t5128
  %r5132 = load i64, ptr %t5130
  %r5133 = icmp slt i64 %r5131, %r5132
  %r5134 = zext i1 %r5133 to i64
  store i64 %r5134, ptr %t5135
  %r5136 = load i64, ptr %t5135
  %r5137 = icmp ne i64 %r5136, 0
  br i1 %r5137, label %L5125, label %L5126
L5125:
  %r5138 = load i64, ptr %t4761
  store i64 %r5138, ptr %t5139
  %r5140 = load i64, ptr %t5139
  %r5141 = load i64, ptr %t4763
  store i64 %r5141, ptr %t5142
  %r5143 = load i64, ptr %t5142
  %r5144 = load i64, ptr %t4762
  store i64 %r5144, ptr %t5145
  %r5146 = load i64, ptr %t5145
  %r5147 = call i64 @rt_vec_copy_elem(i64 %r5143,i64 %r5146)
  store i64 %r5147, ptr %t5148
  %r5149 = load i64, ptr %t5148
  %r5150 = call i64 @rt_vec_push(i64 %r5140,i64 %r5149)
  store i64 %r5150, ptr %t5151
  store i64 1, ptr %t5152
  %r5153 = load i64, ptr %t5123
  %r5154 = load i64, ptr %t5152
  %r5155 = call i64 @rt_add(i64 %r5153, i64 %r5154)
  store i64 %r5155, ptr %t5156
  %r5157 = load i64, ptr %t5156
  store i64 %r5157, ptr %t5123
  br label %L5124
L5126:
  store i64 0, ptr %t5158
  %r5159 = load i64, ptr %t5158
  ret i64 %r5159
}
define i64 @rt_vec_equal(i64 %a174,i64 %a175) {
entry:
  %t5160 = alloca i64
  %t5161 = alloca i64
  %t5163 = alloca i64
  %t5166 = alloca i64
  %t5168 = alloca i64
  %t5170 = alloca i64
  %t5173 = alloca i64
  %t5175 = alloca i64
  %t5177 = alloca i64
  %t5180 = alloca i64
  %t5182 = alloca i64
  %t5184 = alloca i64
  %t5186 = alloca i64
  %t5189 = alloca i64
  %t5194 = alloca i64
  %t5201 = alloca i64
  %t5197 = alloca i64
  %t5205 = alloca i64
  %t5206 = alloca i64
  %t5211 = alloca i64
  %t5218 = alloca i64
  %t5214 = alloca i64
  %t5222 = alloca i64
  %t5224 = alloca i64
  %t5227 = alloca i64
  %t5230 = alloca i64
  %t5232 = alloca i64
  %t5234 = alloca i64
  %t5236 = alloca i64
  %t5239 = alloca i64
  %t5242 = alloca i64
  %t5244 = alloca i64
  %t5246 = alloca i64
  %t5248 = alloca i64
  %t5251 = alloca i64
  %t5254 = alloca i64
  %t5256 = alloca i64
  %t5258 = alloca i64
  %t5261 = alloca i64
  %t5269 = alloca i64
  %t5271 = alloca i64
  %t5274 = alloca i64
  %t5277 = alloca i64
  %t5278 = alloca i64
  %t5283 = alloca i64
  %t5285 = alloca i64
  %t5287 = alloca i64
  %t5289 = alloca i64
  %t5292 = alloca i64
  %t5295 = alloca i64
  %t5296 = alloca i64
  %t5301 = alloca i64
  %t5303 = alloca i64
  %t5305 = alloca i64
  %t5313 = alloca i64
  %t5321 = alloca i64
  %t5323 = alloca i64
  %t5328 = alloca i64
  %t5335 = alloca i64
  %t5337 = alloca i64
  %t5331 = alloca i64
  %t5316 = alloca i64
  %t5342 = alloca i64
  %t5345 = alloca i64
  %t5348 = alloca i64
  %t5354 = alloca i64
  %t5308 = alloca i64
  %t5358 = alloca i64
  %t5366 = alloca i64
  %t5369 = alloca i64
  %t5372 = alloca i64
  %t5378 = alloca i64
  %t5361 = alloca i64
  %t5382 = alloca i64
  %t5385 = alloca i64
  %t5388 = alloca i64
  %t5389 = alloca i64
  %t5393 = alloca i64
  %t5400 = alloca i64
  %t5401 = alloca i64
  %t5406 = alloca i64
  %t5413 = alloca i64
  %t5409 = alloca i64
  %t5416 = alloca i64
  %t5264 = alloca i64
  %t5419 = alloca i64
  %t5421 = alloca i64
  %t5426 = alloca i64
  %t5428 = alloca i64
  %t5433 = alloca i64
  %t5437 = alloca i64
  %t5440 = alloca i64
  %t5443 = alloca i64
  %t5446 = alloca i64
  %t5448 = alloca i64
  %t5450 = alloca i64
  %t5453 = alloca i64
  %t5456 = alloca i64
  %t5459 = alloca i64
  %t5461 = alloca i64
  %t5463 = alloca i64
  %t5464 = alloca i64
  %t5469 = alloca i64
  %t5477 = alloca i64
  %t5480 = alloca i64
  %t5483 = alloca i64
  %t5484 = alloca i64
  %t5489 = alloca i64
  %t5496 = alloca i64
  %t5492 = alloca i64
  %t5501 = alloca i64
  %t5503 = alloca i64
  %t5508 = alloca i64
  %t5515 = alloca i64
  %t5511 = alloca i64
  %t5472 = alloca i64
  %t5519 = alloca i64
  %t5523 = alloca i64
  %t5525 = alloca i64
  store i64 %a174, ptr %t5160
  store i64 %a175, ptr %t5161
  %r5162 = load i64, ptr %t5160
  store i64 %r5162, ptr %t5163
  %r5164 = load i64, ptr %t5163
  %r5165 = call i64 @rt_vec_obj(i64 %r5164)
  store i64 %r5165, ptr %t5166
  %r5167 = load i64, ptr %t5166
  store i64 %r5167, ptr %t5168
  %r5169 = load i64, ptr %t5161
  store i64 %r5169, ptr %t5170
  %r5171 = load i64, ptr %t5170
  %r5172 = call i64 @rt_vec_obj(i64 %r5171)
  store i64 %r5172, ptr %t5173
  %r5174 = load i64, ptr %t5173
  store i64 %r5174, ptr %t5175
  %r5176 = load i64, ptr %t5168
  store i64 %r5176, ptr %t5177
  %r5178 = load i64, ptr %t5177
  %r5179 = call i64 @rt_peek(i64 %r5178)
  store i64 %r5179, ptr %t5180
  %r5181 = load i64, ptr %t5180
  store i64 %r5181, ptr %t5182
  %r5183 = load i64, ptr %t5182
  store i64 %r5183, ptr %t5184
  %r5185 = load i64, ptr %t5175
  store i64 %r5185, ptr %t5186
  %r5187 = load i64, ptr %t5186
  %r5188 = call i64 @rt_peek(i64 %r5187)
  store i64 %r5188, ptr %t5189
  %r5190 = load i64, ptr %t5184
  %r5191 = load i64, ptr %t5189
  %r5192 = icmp ne i64 %r5190, %r5191
  %r5193 = zext i1 %r5192 to i64
  store i64 %r5193, ptr %t5194
  %r5195 = load i64, ptr %t5194
  %r5196 = icmp ne i64 %r5195, 0
  store i64 zeroinitializer, ptr %t5197
  br i1 %r5196, label %L5198, label %L5200
L5198:
  store i64 0, ptr %t5201
  %r5202 = load i64, ptr %t5201
  ret i64 %r5202
L5203:
  store i64 0, ptr %t5197
  br label %L5200
L5200:
  %r5204 = load i64, ptr %t5182
  store i64 %r5204, ptr %t5205
  store i64 0, ptr %t5206
  %r5207 = load i64, ptr %t5205
  %r5208 = load i64, ptr %t5206
  %r5209 = icmp eq i64 %r5207, %r5208
  %r5210 = zext i1 %r5209 to i64
  store i64 %r5210, ptr %t5211
  %r5212 = load i64, ptr %t5211
  %r5213 = icmp ne i64 %r5212, 0
  store i64 zeroinitializer, ptr %t5214
  br i1 %r5213, label %L5215, label %L5217
L5215:
  store i64 1, ptr %t5218
  %r5219 = load i64, ptr %t5218
  ret i64 %r5219
L5220:
  store i64 0, ptr %t5214
  br label %L5217
L5217:
  %r5221 = load i64, ptr %t5168
  store i64 %r5221, ptr %t5222
  %r5223 = load i64, ptr %t5222
  store i64 3, ptr %t5224
  %r5225 = load i64, ptr %t5224
  %r5226 = call i64 @rt_at(i64 %r5223,i64 %r5225)
  store i64 %r5226, ptr %t5227
  %r5228 = load i64, ptr %t5227
  %r5229 = call i64 @rt_peek(i64 %r5228)
  store i64 %r5229, ptr %t5230
  %r5231 = load i64, ptr %t5230
  store i64 %r5231, ptr %t5232
  %r5233 = load i64, ptr %t5168
  store i64 %r5233, ptr %t5234
  %r5235 = load i64, ptr %t5234
  store i64 2, ptr %t5236
  %r5237 = load i64, ptr %t5236
  %r5238 = call i64 @rt_at(i64 %r5235,i64 %r5237)
  store i64 %r5238, ptr %t5239
  %r5240 = load i64, ptr %t5239
  %r5241 = call i64 @rt_peek(i64 %r5240)
  store i64 %r5241, ptr %t5242
  %r5243 = load i64, ptr %t5242
  store i64 %r5243, ptr %t5244
  %r5245 = load i64, ptr %t5175
  store i64 %r5245, ptr %t5246
  %r5247 = load i64, ptr %t5246
  store i64 2, ptr %t5248
  %r5249 = load i64, ptr %t5248
  %r5250 = call i64 @rt_at(i64 %r5247,i64 %r5249)
  store i64 %r5250, ptr %t5251
  %r5252 = load i64, ptr %t5251
  %r5253 = call i64 @rt_peek(i64 %r5252)
  store i64 %r5253, ptr %t5254
  %r5255 = load i64, ptr %t5254
  store i64 %r5255, ptr %t5256
  %r5257 = load i64, ptr %t5232
  store i64 %r5257, ptr %t5258
  %r5259 = load i64, ptr %t5258
  %r5260 = call i64 @rt_plain(i64 %r5259)
  store i64 %r5260, ptr %t5261
  %r5262 = load i64, ptr %t5261
  %r5263 = icmp ne i64 %r5262, 0
  store i64 zeroinitializer, ptr %t5264
  br i1 %r5263, label %L5265, label %L5267
L5265:
  %r5268 = load i64, ptr %t5168
  store i64 %r5268, ptr %t5269
  %r5270 = load i64, ptr %t5269
  store i64 1, ptr %t5271
  %r5272 = load i64, ptr %t5271
  %r5273 = call i64 @rt_at(i64 %r5270,i64 %r5272)
  store i64 %r5273, ptr %t5274
  %r5275 = load i64, ptr %t5274
  %r5276 = call i64 @rt_peek(i64 %r5275)
  store i64 %r5276, ptr %t5277
  store i64 -2, ptr %t5278
  %r5279 = load i64, ptr %t5277
  %r5280 = load i64, ptr %t5278
  %r5281 = icmp eq i64 %r5279, %r5280
  %r5282 = zext i1 %r5281 to i64
  store i64 %r5282, ptr %t5283
  %r5284 = load i64, ptr %t5283
  store i64 %r5284, ptr %t5285
  %r5286 = load i64, ptr %t5175
  store i64 %r5286, ptr %t5287
  %r5288 = load i64, ptr %t5287
  store i64 1, ptr %t5289
  %r5290 = load i64, ptr %t5289
  %r5291 = call i64 @rt_at(i64 %r5288,i64 %r5290)
  store i64 %r5291, ptr %t5292
  %r5293 = load i64, ptr %t5292
  %r5294 = call i64 @rt_peek(i64 %r5293)
  store i64 %r5294, ptr %t5295
  store i64 -2, ptr %t5296
  %r5297 = load i64, ptr %t5295
  %r5298 = load i64, ptr %t5296
  %r5299 = icmp eq i64 %r5297, %r5298
  %r5300 = zext i1 %r5299 to i64
  store i64 %r5300, ptr %t5301
  %r5302 = load i64, ptr %t5301
  store i64 %r5302, ptr %t5303
  %r5304 = load i64, ptr %t5285
  store i64 %r5304, ptr %t5305
  %r5306 = load i64, ptr %t5305
  %r5307 = icmp ne i64 %r5306, 0
  store i64 zeroinitializer, ptr %t5308
  br i1 %r5307, label %L5309, label %L5311
L5309:
  %r5312 = load i64, ptr %t5303
  store i64 %r5312, ptr %t5313
  %r5314 = load i64, ptr %t5313
  %r5315 = icmp ne i64 %r5314, 0
  store i64 zeroinitializer, ptr %t5316
  br i1 %r5315, label %L5317, label %L5319
L5317:
  %r5320 = load i64, ptr %t5244
  store i64 %r5320, ptr %t5321
  %r5322 = load i64, ptr %t5256
  store i64 %r5322, ptr %t5323
  %r5324 = load i64, ptr %t5321
  %r5325 = load i64, ptr %t5323
  %r5326 = icmp eq i64 %r5324, %r5325
  %r5327 = zext i1 %r5326 to i64
  store i64 %r5327, ptr %t5328
  %r5329 = load i64, ptr %t5328
  %r5330 = icmp ne i64 %r5329, 0
  store i64 zeroinitializer, ptr %t5331
  br i1 %r5330, label %L5332, label %L5333
L5332:
  store i64 1, ptr %t5335
  %r5336 = load i64, ptr %t5335
  store i64 %r5336, ptr %t5331
  br label %L5334
L5333:
  store i64 0, ptr %t5337
  %r5338 = load i64, ptr %t5337
  store i64 %r5338, ptr %t5331
  br label %L5334
L5334:
  %r5339 = load i64, ptr %t5331
  ret i64 %r5339
L5340:
  store i64 0, ptr %t5316
  br label %L5319
L5319:
  %r5341 = load i64, ptr %t5256
  store i64 %r5341, ptr %t5342
  %r5343 = load i64, ptr %t5342
  %r5344 = load i64, ptr %t5244
  store i64 %r5344, ptr %t5345
  %r5346 = load i64, ptr %t5345
  %r5347 = load i64, ptr %t5182
  store i64 %r5347, ptr %t5348
  %r5349 = load i64, ptr %t5348
  %r5350 = load i64, ptr %t5342
  %r5351 = load i64, ptr %t5345
  %r5352 = load i64, ptr %t5348
  %r5353 = call i64 @tr_vec_all_equal(i64 %r5350, i64 %r5351, i64 %r5352)
  store i64 %r5353, ptr %t5354
  %r5355 = load i64, ptr %t5354
  ret i64 %r5355
L5356:
  store i64 0, ptr %t5308
  br label %L5311
L5311:
  %r5357 = load i64, ptr %t5303
  store i64 %r5357, ptr %t5358
  %r5359 = load i64, ptr %t5358
  %r5360 = icmp ne i64 %r5359, 0
  store i64 zeroinitializer, ptr %t5361
  br i1 %r5360, label %L5362, label %L5364
L5362:
  %r5365 = load i64, ptr %t5244
  store i64 %r5365, ptr %t5366
  %r5367 = load i64, ptr %t5366
  %r5368 = load i64, ptr %t5256
  store i64 %r5368, ptr %t5369
  %r5370 = load i64, ptr %t5369
  %r5371 = load i64, ptr %t5182
  store i64 %r5371, ptr %t5372
  %r5373 = load i64, ptr %t5372
  %r5374 = load i64, ptr %t5366
  %r5375 = load i64, ptr %t5369
  %r5376 = load i64, ptr %t5372
  %r5377 = call i64 @tr_vec_all_equal(i64 %r5374, i64 %r5375, i64 %r5376)
  store i64 %r5377, ptr %t5378
  %r5379 = load i64, ptr %t5378
  ret i64 %r5379
L5380:
  store i64 0, ptr %t5361
  br label %L5364
L5364:
  %r5381 = load i64, ptr %t5244
  store i64 %r5381, ptr %t5382
  %r5383 = load i64, ptr %t5382
  %r5384 = load i64, ptr %t5256
  store i64 %r5384, ptr %t5385
  %r5386 = load i64, ptr %t5385
  %r5387 = load i64, ptr %t5182
  store i64 %r5387, ptr %t5388
  store i64 8, ptr %t5389
  %r5390 = load i64, ptr %t5388
  %r5391 = load i64, ptr %t5389
  %r5392 = call i64 @rt_mul(i64 %r5390, i64 %r5391)
  store i64 %r5392, ptr %t5393
  %r5394 = load i64, ptr %t5393
  %r5395 = load i64, ptr %t5382
  %r5396 = load i64, ptr %t5385
  %r5397 = load i64, ptr %t5393
  %r5398 = call i32 @memcmp(i64 %r5395, i64 %r5396, i64 %r5397)
  %r5399 = sext i32 %r5398 to i64
  store i64 %r5399, ptr %t5400
  store i64 0, ptr %t5401
  %r5402 = load i64, ptr %t5400
  %r5403 = load i64, ptr %t5401
  %r5404 = icmp eq i64 %r5402, %r5403
  %r5405 = zext i1 %r5404 to i64
  store i64 %r5405, ptr %t5406
  %r5407 = load i64, ptr %t5406
  %r5408 = icmp ne i64 %r5407, 0
  store i64 zeroinitializer, ptr %t5409
  br i1 %r5408, label %L5410, label %L5412
L5410:
  store i64 1, ptr %t5413
  %r5414 = load i64, ptr %t5413
  ret i64 %r5414
L5415:
  store i64 0, ptr %t5409
  br label %L5412
L5412:
  store i64 0, ptr %t5416
  %r5417 = load i64, ptr %t5416
  ret i64 %r5417
L5418:
  store i64 0, ptr %t5264
  br label %L5267
L5267:
  store i64 0, ptr %t5419
  %r5420 = load i64, ptr %t5419
  store i64 %r5420, ptr %t5421
  br label %L5422
L5422:
  %r5425 = load i64, ptr %t5421
  store i64 %r5425, ptr %t5426
  %r5427 = load i64, ptr %t5182
  store i64 %r5427, ptr %t5428
  %r5429 = load i64, ptr %t5426
  %r5430 = load i64, ptr %t5428
  %r5431 = icmp slt i64 %r5429, %r5430
  %r5432 = zext i1 %r5431 to i64
  store i64 %r5432, ptr %t5433
  %r5434 = load i64, ptr %t5433
  %r5435 = icmp ne i64 %r5434, 0
  br i1 %r5435, label %L5423, label %L5424
L5423:
  %r5436 = load i64, ptr %t5244
  store i64 %r5436, ptr %t5437
  %r5438 = load i64, ptr %t5437
  %r5439 = load i64, ptr %t5421
  store i64 %r5439, ptr %t5440
  %r5441 = load i64, ptr %t5440
  %r5442 = call i64 @rt_at(i64 %r5438,i64 %r5441)
  store i64 %r5442, ptr %t5443
  %r5444 = load i64, ptr %t5443
  %r5445 = call i64 @rt_peek(i64 %r5444)
  store i64 %r5445, ptr %t5446
  %r5447 = load i64, ptr %t5446
  store i64 %r5447, ptr %t5448
  %r5449 = load i64, ptr %t5256
  store i64 %r5449, ptr %t5450
  %r5451 = load i64, ptr %t5450
  %r5452 = load i64, ptr %t5421
  store i64 %r5452, ptr %t5453
  %r5454 = load i64, ptr %t5453
  %r5455 = call i64 @rt_at(i64 %r5451,i64 %r5454)
  store i64 %r5455, ptr %t5456
  %r5457 = load i64, ptr %t5456
  %r5458 = call i64 @rt_peek(i64 %r5457)
  store i64 %r5458, ptr %t5459
  %r5460 = load i64, ptr %t5459
  store i64 %r5460, ptr %t5461
  %r5462 = load i64, ptr %t5232
  store i64 %r5462, ptr %t5463
  store i64 1000000, ptr %t5464
  %r5465 = load i64, ptr %t5463
  %r5466 = load i64, ptr %t5464
  %r5467 = icmp sge i64 %r5465, %r5466
  %r5468 = zext i1 %r5467 to i64
  store i64 %r5468, ptr %t5469
  %r5470 = load i64, ptr %t5469
  %r5471 = icmp ne i64 %r5470, 0
  store i64 zeroinitializer, ptr %t5472
  br i1 %r5471, label %L5473, label %L5474
L5473:
  %r5476 = load i64, ptr %t5448
  store i64 %r5476, ptr %t5477
  %r5478 = load i64, ptr %t5477
  %r5479 = load i64, ptr %t5461
  store i64 %r5479, ptr %t5480
  %r5481 = load i64, ptr %t5480
  %r5482 = call i64 @rt_vec_equal(i64 %r5478,i64 %r5481)
  store i64 %r5482, ptr %t5483
  store i64 0, ptr %t5484
  %r5485 = load i64, ptr %t5483
  %r5486 = load i64, ptr %t5484
  %r5487 = icmp eq i64 %r5485, %r5486
  %r5488 = zext i1 %r5487 to i64
  store i64 %r5488, ptr %t5489
  %r5490 = load i64, ptr %t5489
  %r5491 = icmp ne i64 %r5490, 0
  store i64 zeroinitializer, ptr %t5492
  br i1 %r5491, label %L5493, label %L5495
L5493:
  store i64 0, ptr %t5496
  %r5497 = load i64, ptr %t5496
  ret i64 %r5497
L5498:
  store i64 0, ptr %t5492
  br label %L5495
L5495:
  %r5499 = load i64, ptr %t5492
  store i64 %r5499, ptr %t5472
  br label %L5475
L5474:
  %r5500 = load i64, ptr %t5448
  store i64 %r5500, ptr %t5501
  %r5502 = load i64, ptr %t5461
  store i64 %r5502, ptr %t5503
  %r5504 = load i64, ptr %t5501
  %r5505 = load i64, ptr %t5503
  %r5506 = icmp ne i64 %r5504, %r5505
  %r5507 = zext i1 %r5506 to i64
  store i64 %r5507, ptr %t5508
  %r5509 = load i64, ptr %t5508
  %r5510 = icmp ne i64 %r5509, 0
  store i64 zeroinitializer, ptr %t5511
  br i1 %r5510, label %L5512, label %L5514
L5512:
  store i64 0, ptr %t5515
  %r5516 = load i64, ptr %t5515
  ret i64 %r5516
L5517:
  store i64 0, ptr %t5511
  br label %L5514
L5514:
  %r5518 = load i64, ptr %t5511
  store i64 %r5518, ptr %t5472
  br label %L5475
L5475:
  store i64 1, ptr %t5519
  %r5520 = load i64, ptr %t5421
  %r5521 = load i64, ptr %t5519
  %r5522 = call i64 @rt_add(i64 %r5520, i64 %r5521)
  store i64 %r5522, ptr %t5523
  %r5524 = load i64, ptr %t5523
  store i64 %r5524, ptr %t5421
  br label %L5422
L5424:
  store i64 1, ptr %t5525
  %r5526 = load i64, ptr %t5525
  ret i64 %r5526
}
define i64 @rt_vec_pop(i64 %a176) {
entry:
  %t5527 = alloca i64
  %t5529 = alloca i64
  %t5532 = alloca i64
  %t5534 = alloca i64
  %t5536 = alloca i64
  %t5539 = alloca i64
  %t5541 = alloca i64
  %t5543 = alloca i64
  %t5544 = alloca i64
  %t5549 = alloca i64
  %t5557 = alloca i64
  %t5559 = alloca i64
  %t5561 = alloca i64
  %t5552 = alloca i64
  %t5563 = alloca i64
  %t5566 = alloca i64
  %t5567 = alloca i64
  %t5571 = alloca i64
  %t5574 = alloca i64
  %t5576 = alloca i64
  %t5578 = alloca i64
  %t5581 = alloca i64
  %t5584 = alloca i64
  %t5585 = alloca i64
  %t5590 = alloca i64
  %t5598 = alloca i64
  %t5600 = alloca i64
  %t5603 = alloca i64
  %t5606 = alloca i64
  %t5608 = alloca i64
  %t5610 = alloca i64
  %t5611 = alloca i64
  %t5616 = alloca i64
  %t5624 = alloca i64
  %t5626 = alloca i64
  %t5629 = alloca i64
  %t5631 = alloca i64
  %t5634 = alloca i64
  %t5636 = alloca i64
  %t5638 = alloca i64
  %t5641 = alloca i64
  %t5643 = alloca i64
  %t5646 = alloca i64
  %t5619 = alloca i64
  %t5648 = alloca i64
  %t5593 = alloca i64
  %t5652 = alloca i64
  %t5654 = alloca i64
  %t5657 = alloca i64
  %t5660 = alloca i64
  %t5663 = alloca i64
  %t5664 = alloca i64
  %t5668 = alloca i64
  %t5671 = alloca i64
  %t5674 = alloca i64
  store i64 %a176, ptr %t5527
  %r5528 = load i64, ptr %t5527
  store i64 %r5528, ptr %t5529
  %r5530 = load i64, ptr %t5529
  %r5531 = call i64 @rt_vec_obj(i64 %r5530)
  store i64 %r5531, ptr %t5532
  %r5533 = load i64, ptr %t5532
  store i64 %r5533, ptr %t5534
  %r5535 = load i64, ptr %t5534
  store i64 %r5535, ptr %t5536
  %r5537 = load i64, ptr %t5536
  %r5538 = call i64 @rt_peek(i64 %r5537)
  store i64 %r5538, ptr %t5539
  %r5540 = load i64, ptr %t5539
  store i64 %r5540, ptr %t5541
  %r5542 = load i64, ptr %t5541
  store i64 %r5542, ptr %t5543
  store i64 0, ptr %t5544
  %r5545 = load i64, ptr %t5543
  %r5546 = load i64, ptr %t5544
  %r5547 = icmp sle i64 %r5545, %r5546
  %r5548 = zext i1 %r5547 to i64
  store i64 %r5548, ptr %t5549
  %r5550 = load i64, ptr %t5549
  %r5551 = icmp ne i64 %r5550, 0
  store i64 zeroinitializer, ptr %t5552
  br i1 %r5551, label %L5553, label %L5555
L5553:
  %r5556 = call i64 @rt_m_prefix()
  store i64 %r5556, ptr %t5557
  %r5558 = call i64 @rt_m_pop()
  store i64 %r5558, ptr %t5559
  %r5560 = call i64 @rt_die()
  store i64 %r5560, ptr %t5561
  store i64 0, ptr %t5552
  br label %L5555
L5555:
  %r5562 = load i64, ptr %t5534
  store i64 %r5562, ptr %t5563
  %r5564 = load i64, ptr %t5563
  %r5565 = load i64, ptr %t5541
  store i64 %r5565, ptr %t5566
  store i64 1, ptr %t5567
  %r5568 = load i64, ptr %t5566
  %r5569 = load i64, ptr %t5567
  %r5570 = call i64 @rt_sub(i64 %r5568, i64 %r5569)
  store i64 %r5570, ptr %t5571
  %r5572 = load i64, ptr %t5571
  %r5573 = call i64 @rt_poke(i64 %r5564,i64 %r5572)
  store i64 %r5573, ptr %t5574
  %r5575 = load i64, ptr %t5534
  store i64 %r5575, ptr %t5576
  %r5577 = load i64, ptr %t5576
  store i64 1, ptr %t5578
  %r5579 = load i64, ptr %t5578
  %r5580 = call i64 @rt_at(i64 %r5577,i64 %r5579)
  store i64 %r5580, ptr %t5581
  %r5582 = load i64, ptr %t5581
  %r5583 = call i64 @rt_peek(i64 %r5582)
  store i64 %r5583, ptr %t5584
  store i64 -2, ptr %t5585
  %r5586 = load i64, ptr %t5584
  %r5587 = load i64, ptr %t5585
  %r5588 = icmp eq i64 %r5586, %r5587
  %r5589 = zext i1 %r5588 to i64
  store i64 %r5589, ptr %t5590
  %r5591 = load i64, ptr %t5590
  %r5592 = icmp ne i64 %r5591, 0
  store i64 zeroinitializer, ptr %t5593
  br i1 %r5592, label %L5594, label %L5596
L5594:
  %r5597 = load i64, ptr %t5534
  store i64 %r5597, ptr %t5598
  %r5599 = load i64, ptr %t5598
  store i64 2, ptr %t5600
  %r5601 = load i64, ptr %t5600
  %r5602 = call i64 @rt_at(i64 %r5599,i64 %r5601)
  store i64 %r5602, ptr %t5603
  %r5604 = load i64, ptr %t5603
  %r5605 = call i64 @rt_peek(i64 %r5604)
  store i64 %r5605, ptr %t5606
  %r5607 = load i64, ptr %t5606
  store i64 %r5607, ptr %t5608
  %r5609 = load i64, ptr %t5541
  store i64 %r5609, ptr %t5610
  store i64 1, ptr %t5611
  %r5612 = load i64, ptr %t5610
  %r5613 = load i64, ptr %t5611
  %r5614 = icmp eq i64 %r5612, %r5613
  %r5615 = zext i1 %r5614 to i64
  store i64 %r5615, ptr %t5616
  %r5617 = load i64, ptr %t5616
  %r5618 = icmp ne i64 %r5617, 0
  store i64 zeroinitializer, ptr %t5619
  br i1 %r5618, label %L5620, label %L5622
L5620:
  %r5623 = load i64, ptr %t5534
  store i64 %r5623, ptr %t5624
  %r5625 = load i64, ptr %t5624
  store i64 1, ptr %t5626
  %r5627 = load i64, ptr %t5626
  %r5628 = call i64 @rt_at(i64 %r5625,i64 %r5627)
  store i64 %r5628, ptr %t5629
  %r5630 = load i64, ptr %t5629
  store i64 0, ptr %t5631
  %r5632 = load i64, ptr %t5631
  %r5633 = call i64 @rt_poke(i64 %r5630,i64 %r5632)
  store i64 %r5633, ptr %t5634
  %r5635 = load i64, ptr %t5534
  store i64 %r5635, ptr %t5636
  %r5637 = load i64, ptr %t5636
  store i64 2, ptr %t5638
  %r5639 = load i64, ptr %t5638
  %r5640 = call i64 @rt_at(i64 %r5637,i64 %r5639)
  store i64 %r5640, ptr %t5641
  %r5642 = load i64, ptr %t5641
  store i64 0, ptr %t5643
  %r5644 = load i64, ptr %t5643
  %r5645 = call i64 @rt_poke(i64 %r5642,i64 %r5644)
  store i64 %r5645, ptr %t5646
  store i64 0, ptr %t5619
  br label %L5622
L5622:
  %r5647 = load i64, ptr %t5608
  store i64 %r5647, ptr %t5648
  %r5649 = load i64, ptr %t5648
  ret i64 %r5649
L5650:
  store i64 0, ptr %t5593
  br label %L5596
L5596:
  %r5651 = load i64, ptr %t5534
  store i64 %r5651, ptr %t5652
  %r5653 = load i64, ptr %t5652
  store i64 2, ptr %t5654
  %r5655 = load i64, ptr %t5654
  %r5656 = call i64 @rt_at(i64 %r5653,i64 %r5655)
  store i64 %r5656, ptr %t5657
  %r5658 = load i64, ptr %t5657
  %r5659 = call i64 @rt_peek(i64 %r5658)
  store i64 %r5659, ptr %t5660
  %r5661 = load i64, ptr %t5660
  %r5662 = load i64, ptr %t5541
  store i64 %r5662, ptr %t5663
  store i64 1, ptr %t5664
  %r5665 = load i64, ptr %t5663
  %r5666 = load i64, ptr %t5664
  %r5667 = call i64 @rt_sub(i64 %r5665, i64 %r5666)
  store i64 %r5667, ptr %t5668
  %r5669 = load i64, ptr %t5668
  %r5670 = call i64 @rt_at(i64 %r5661,i64 %r5669)
  store i64 %r5670, ptr %t5671
  %r5672 = load i64, ptr %t5671
  %r5673 = call i64 @rt_peek(i64 %r5672)
  store i64 %r5673, ptr %t5674
  %r5675 = load i64, ptr %t5674
  ret i64 %r5675
}
define i64 @rt_vec_slice(i64 %a177,i64 %a178,i64 %a179) {
entry:
  %t5676 = alloca i64
  %t5677 = alloca i64
  %t5678 = alloca i64
  %t5680 = alloca i64
  %t5683 = alloca i64
  %t5686 = alloca i64
  %t5688 = alloca i64
  %t5690 = alloca i64
  %t5691 = alloca i64
  %t5696 = alloca i64
  %t5698 = alloca i64
  %t5704 = alloca i64
  %t5706 = alloca i64
  %t5711 = alloca i64
  %t5714 = alloca i64
  %t5720 = alloca i64
  %t5722 = alloca i64
  %t5727 = alloca i64
  %t5736 = alloca i64
  %t5738 = alloca i64
  %t5740 = alloca i64
  %t5731 = alloca i64
  %t5742 = alloca i64
  %t5745 = alloca i64
  %t5747 = alloca i64
  %t5750 = alloca i64
  %t5753 = alloca i64
  %t5755 = alloca i64
  %t5757 = alloca i64
  %t5759 = alloca i64
  %t5761 = alloca i64
  %t5764 = alloca i64
  %t5766 = alloca i64
  %t5769 = alloca i64
  %t5772 = alloca i64
  %t5775 = alloca i64
  %t5777 = alloca i64
  %t5779 = alloca i64
  %t5784 = alloca i64
  %t5792 = alloca i64
  %t5794 = alloca i64
  %t5798 = alloca i64
  %t5800 = alloca i64
  %t5801 = alloca i64
  %t5805 = alloca i64
  %t5810 = alloca i64
  %t5818 = alloca i64
  %t5813 = alloca i64
  %t5820 = alloca i64
  %t5823 = alloca i64
  %t5825 = alloca i64
  %t5828 = alloca i64
  %t5831 = alloca i64
  %t5832 = alloca i64
  %t5837 = alloca i64
  %t5845 = alloca i64
  %t5848 = alloca i64
  %t5850 = alloca i64
  %t5853 = alloca i64
  %t5855 = alloca i64
  %t5858 = alloca i64
  %t5860 = alloca i64
  %t5863 = alloca i64
  %t5865 = alloca i64
  %t5868 = alloca i64
  %t5871 = alloca i64
  %t5874 = alloca i64
  %t5876 = alloca i64
  %t5879 = alloca i64
  %t5882 = alloca i64
  %t5885 = alloca i64
  %t5887 = alloca i64
  %t5890 = alloca i64
  %t5893 = alloca i64
  %t5895 = alloca i64
  %t5899 = alloca i64
  %t5902 = alloca i64
  %t5904 = alloca i64
  %t5840 = alloca i64
  %t5908 = alloca i64
  %t5910 = alloca i64
  %t5914 = alloca i64
  %t5915 = alloca i64
  %t5919 = alloca i64
  %t5923 = alloca i64
  %t5925 = alloca i64
  %t5927 = alloca i64
  %t5928 = alloca i64
  %t5933 = alloca i64
  %t5941 = alloca i64
  %t5936 = alloca i64
  %t5943 = alloca i64
  %t5946 = alloca i64
  %t5948 = alloca i64
  %t5951 = alloca i64
  %t5954 = alloca i64
  %t5957 = alloca i64
  %t5959 = alloca i64
  %t5962 = alloca i64
  %t5964 = alloca i64
  %t5967 = alloca i64
  %t5970 = alloca i64
  %t5972 = alloca i64
  %t5976 = alloca i64
  %t5979 = alloca i64
  %t5981 = alloca i64
  %t5983 = alloca i64
  %t5985 = alloca i64
  %t5988 = alloca i64
  %t5996 = alloca i64
  %t5999 = alloca i64
  %t6002 = alloca i64
  %t6004 = alloca i64
  %t6007 = alloca i64
  %t6010 = alloca i64
  %t6013 = alloca i64
  %t6016 = alloca i64
  %t6019 = alloca i64
  %t6021 = alloca i64
  %t6025 = alloca i64
  %t6026 = alloca i64
  %t6030 = alloca i64
  %t6036 = alloca i64
  %t6038 = alloca i64
  %t6041 = alloca i64
  %t6044 = alloca i64
  %t6046 = alloca i64
  %t6050 = alloca i64
  %t6053 = alloca i64
  %t6055 = alloca i64
  %t5991 = alloca i64
  %t6061 = alloca i64
  %t6063 = alloca i64
  %t6068 = alloca i64
  %t6072 = alloca i64
  %t6075 = alloca i64
  %t6078 = alloca i64
  %t6080 = alloca i64
  %t6083 = alloca i64
  %t6086 = alloca i64
  %t6089 = alloca i64
  %t6092 = alloca i64
  %t6095 = alloca i64
  %t6098 = alloca i64
  %t6100 = alloca i64
  %t6102 = alloca i64
  %t6105 = alloca i64
  %t6107 = alloca i64
  %t6111 = alloca i64
  %t6114 = alloca i64
  %t6117 = alloca i64
  %t6120 = alloca i64
  %t6122 = alloca i64
  %t6125 = alloca i64
  %t6128 = alloca i64
  %t6130 = alloca i64
  %t6134 = alloca i64
  %t6135 = alloca i64
  %t6139 = alloca i64
  %t6142 = alloca i64
  %t6143 = alloca i64
  %t6147 = alloca i64
  %t5787 = alloca i64
  %t6150 = alloca i64
  store i64 %a177, ptr %t5676
  store i64 %a178, ptr %t5677
  store i64 %a179, ptr %t5678
  %r5679 = load i64, ptr %t5676
  store i64 %r5679, ptr %t5680
  %r5681 = load i64, ptr %t5680
  %r5682 = call i64 @rt_vec_obj(i64 %r5681)
  store i64 %r5682, ptr %t5683
  %r5684 = load i64, ptr %t5683
  %r5685 = call i64 @rt_peek(i64 %r5684)
  store i64 %r5685, ptr %t5686
  %r5687 = load i64, ptr %t5686
  store i64 %r5687, ptr %t5688
  %r5689 = load i64, ptr %t5677
  store i64 %r5689, ptr %t5690
  store i64 0, ptr %t5691
  %r5692 = load i64, ptr %t5690
  %r5693 = load i64, ptr %t5691
  %r5694 = icmp slt i64 %r5692, %r5693
  %r5695 = zext i1 %r5694 to i64
  store i64 %r5695, ptr %t5696
  %r5697 = load i64, ptr %t5696
  store i64 %r5697, ptr %t5698
  %r5699 = load i64, ptr %t5698
  %r5700 = icmp ne i64 %r5699, 0
  br i1 %r5700, label %L5702, label %L5701
L5701:
  %r5703 = load i64, ptr %t5678
  store i64 %r5703, ptr %t5704
  %r5705 = load i64, ptr %t5677
  store i64 %r5705, ptr %t5706
  %r5707 = load i64, ptr %t5704
  %r5708 = load i64, ptr %t5706
  %r5709 = icmp slt i64 %r5707, %r5708
  %r5710 = zext i1 %r5709 to i64
  store i64 %r5710, ptr %t5711
  %r5712 = load i64, ptr %t5711
  store i64 %r5712, ptr %t5698
  br label %L5702
L5702:
  %r5713 = load i64, ptr %t5698
  store i64 %r5713, ptr %t5714
  %r5715 = load i64, ptr %t5714
  %r5716 = icmp ne i64 %r5715, 0
  br i1 %r5716, label %L5718, label %L5717
L5717:
  %r5719 = load i64, ptr %t5678
  store i64 %r5719, ptr %t5720
  %r5721 = load i64, ptr %t5688
  store i64 %r5721, ptr %t5722
  %r5723 = load i64, ptr %t5720
  %r5724 = load i64, ptr %t5722
  %r5725 = icmp sgt i64 %r5723, %r5724
  %r5726 = zext i1 %r5725 to i64
  store i64 %r5726, ptr %t5727
  %r5728 = load i64, ptr %t5727
  store i64 %r5728, ptr %t5714
  br label %L5718
L5718:
  %r5729 = load i64, ptr %t5714
  %r5730 = icmp ne i64 %r5729, 0
  store i64 zeroinitializer, ptr %t5731
  br i1 %r5730, label %L5732, label %L5734
L5732:
  %r5735 = call i64 @rt_m_prefix()
  store i64 %r5735, ptr %t5736
  %r5737 = call i64 @rt_m_slice()
  store i64 %r5737, ptr %t5738
  %r5739 = call i64 @rt_die()
  store i64 %r5739, ptr %t5740
  store i64 0, ptr %t5731
  br label %L5734
L5734:
  %r5741 = load i64, ptr %t5676
  store i64 %r5741, ptr %t5742
  %r5743 = load i64, ptr %t5742
  %r5744 = call i64 @rt_v_slot(i64 %r5743)
  store i64 %r5744, ptr %t5745
  %r5746 = load i64, ptr %t5745
  store i64 3, ptr %t5747
  %r5748 = load i64, ptr %t5747
  %r5749 = call i64 @rt_at(i64 %r5746,i64 %r5748)
  store i64 %r5749, ptr %t5750
  %r5751 = load i64, ptr %t5750
  %r5752 = call i64 @rt_peek(i64 %r5751)
  store i64 %r5752, ptr %t5753
  %r5754 = load i64, ptr %t5753
  store i64 %r5754, ptr %t5755
  %r5756 = call i64 @rt_vec_new()
  store i64 %r5756, ptr %t5757
  %r5758 = load i64, ptr %t5757
  store i64 %r5758, ptr %t5759
  %r5760 = load i64, ptr %t5759
  store i64 %r5760, ptr %t5761
  %r5762 = load i64, ptr %t5761
  %r5763 = call i64 @rt_v_slot(i64 %r5762)
  store i64 %r5763, ptr %t5764
  %r5765 = load i64, ptr %t5764
  store i64 3, ptr %t5766
  %r5767 = load i64, ptr %t5766
  %r5768 = call i64 @rt_at(i64 %r5765,i64 %r5767)
  store i64 %r5768, ptr %t5769
  %r5770 = load i64, ptr %t5769
  %r5771 = load i64, ptr %t5755
  store i64 %r5771, ptr %t5772
  %r5773 = load i64, ptr %t5772
  %r5774 = call i64 @rt_poke(i64 %r5770,i64 %r5773)
  store i64 %r5774, ptr %t5775
  %r5776 = load i64, ptr %t5678
  store i64 %r5776, ptr %t5777
  %r5778 = load i64, ptr %t5677
  store i64 %r5778, ptr %t5779
  %r5780 = load i64, ptr %t5777
  %r5781 = load i64, ptr %t5779
  %r5782 = icmp sgt i64 %r5780, %r5781
  %r5783 = zext i1 %r5782 to i64
  store i64 %r5783, ptr %t5784
  %r5785 = load i64, ptr %t5784
  %r5786 = icmp ne i64 %r5785, 0
  store i64 zeroinitializer, ptr %t5787
  br i1 %r5786, label %L5788, label %L5790
L5788:
  %r5791 = load i64, ptr %t5678
  store i64 %r5791, ptr %t5792
  %r5793 = load i64, ptr %t5677
  store i64 %r5793, ptr %t5794
  %r5795 = load i64, ptr %t5792
  %r5796 = load i64, ptr %t5794
  %r5797 = call i64 @rt_sub(i64 %r5795, i64 %r5796)
  store i64 %r5797, ptr %t5798
  %r5799 = call i64 @rt_max_word()
  store i64 %r5799, ptr %t5800
  store i64 8, ptr %t5801
  %r5802 = load i64, ptr %t5800
  %r5803 = load i64, ptr %t5801
  %r5804 = call i64 @rt_wquotient(i64 %r5802, i64 %r5803, i64 7)
  store i64 %r5804, ptr %t5805
  %r5806 = load i64, ptr %t5798
  %r5807 = load i64, ptr %t5805
  %r5808 = icmp sgt i64 %r5806, %r5807
  %r5809 = zext i1 %r5808 to i64
  store i64 %r5809, ptr %t5810
  %r5811 = load i64, ptr %t5810
  %r5812 = icmp ne i64 %r5811, 0
  store i64 zeroinitializer, ptr %t5813
  br i1 %r5812, label %L5814, label %L5816
L5814:
  %r5817 = call i64 @rt_sv_fail()
  store i64 %r5817, ptr %t5818
  store i64 0, ptr %t5813
  br label %L5816
L5816:
  %r5819 = load i64, ptr %t5676
  store i64 %r5819, ptr %t5820
  %r5821 = load i64, ptr %t5820
  %r5822 = call i64 @rt_v_slot(i64 %r5821)
  store i64 %r5822, ptr %t5823
  %r5824 = load i64, ptr %t5823
  store i64 1, ptr %t5825
  %r5826 = load i64, ptr %t5825
  %r5827 = call i64 @rt_at(i64 %r5824,i64 %r5826)
  store i64 %r5827, ptr %t5828
  %r5829 = load i64, ptr %t5828
  %r5830 = call i64 @rt_peek(i64 %r5829)
  store i64 %r5830, ptr %t5831
  store i64 -2, ptr %t5832
  %r5833 = load i64, ptr %t5831
  %r5834 = load i64, ptr %t5832
  %r5835 = icmp eq i64 %r5833, %r5834
  %r5836 = zext i1 %r5835 to i64
  store i64 %r5836, ptr %t5837
  %r5838 = load i64, ptr %t5837
  %r5839 = icmp ne i64 %r5838, 0
  store i64 zeroinitializer, ptr %t5840
  br i1 %r5839, label %L5841, label %L5843
L5841:
  %r5844 = load i64, ptr %t5759
  store i64 %r5844, ptr %t5845
  %r5846 = load i64, ptr %t5845
  %r5847 = call i64 @rt_v_slot(i64 %r5846)
  store i64 %r5847, ptr %t5848
  %r5849 = load i64, ptr %t5848
  store i64 1, ptr %t5850
  %r5851 = load i64, ptr %t5850
  %r5852 = call i64 @rt_at(i64 %r5849,i64 %r5851)
  store i64 %r5852, ptr %t5853
  %r5854 = load i64, ptr %t5853
  store i64 -2, ptr %t5855
  %r5856 = load i64, ptr %t5855
  %r5857 = call i64 @rt_poke(i64 %r5854,i64 %r5856)
  store i64 %r5857, ptr %t5858
  %r5859 = load i64, ptr %t5759
  store i64 %r5859, ptr %t5860
  %r5861 = load i64, ptr %t5860
  %r5862 = call i64 @rt_v_slot(i64 %r5861)
  store i64 %r5862, ptr %t5863
  %r5864 = load i64, ptr %t5863
  store i64 2, ptr %t5865
  %r5866 = load i64, ptr %t5865
  %r5867 = call i64 @rt_at(i64 %r5864,i64 %r5866)
  store i64 %r5867, ptr %t5868
  %r5869 = load i64, ptr %t5868
  %r5870 = load i64, ptr %t5676
  store i64 %r5870, ptr %t5871
  %r5872 = load i64, ptr %t5871
  %r5873 = call i64 @rt_v_slot(i64 %r5872)
  store i64 %r5873, ptr %t5874
  %r5875 = load i64, ptr %t5874
  store i64 2, ptr %t5876
  %r5877 = load i64, ptr %t5876
  %r5878 = call i64 @rt_at(i64 %r5875,i64 %r5877)
  store i64 %r5878, ptr %t5879
  %r5880 = load i64, ptr %t5879
  %r5881 = call i64 @rt_peek(i64 %r5880)
  store i64 %r5881, ptr %t5882
  %r5883 = load i64, ptr %t5882
  %r5884 = call i64 @rt_poke(i64 %r5869,i64 %r5883)
  store i64 %r5884, ptr %t5885
  %r5886 = load i64, ptr %t5759
  store i64 %r5886, ptr %t5887
  %r5888 = load i64, ptr %t5887
  %r5889 = call i64 @rt_v_slot(i64 %r5888)
  store i64 %r5889, ptr %t5890
  %r5891 = load i64, ptr %t5890
  %r5892 = load i64, ptr %t5678
  store i64 %r5892, ptr %t5893
  %r5894 = load i64, ptr %t5677
  store i64 %r5894, ptr %t5895
  %r5896 = load i64, ptr %t5893
  %r5897 = load i64, ptr %t5895
  %r5898 = call i64 @rt_sub(i64 %r5896, i64 %r5897)
  store i64 %r5898, ptr %t5899
  %r5900 = load i64, ptr %t5899
  %r5901 = call i64 @rt_poke(i64 %r5891,i64 %r5900)
  store i64 %r5901, ptr %t5902
  %r5903 = load i64, ptr %t5759
  store i64 %r5903, ptr %t5904
  %r5905 = load i64, ptr %t5904
  ret i64 %r5905
L5906:
  store i64 0, ptr %t5840
  br label %L5843
L5843:
  %r5907 = load i64, ptr %t5678
  store i64 %r5907, ptr %t5908
  %r5909 = load i64, ptr %t5677
  store i64 %r5909, ptr %t5910
  %r5911 = load i64, ptr %t5908
  %r5912 = load i64, ptr %t5910
  %r5913 = call i64 @rt_sub(i64 %r5911, i64 %r5912)
  store i64 %r5913, ptr %t5914
  store i64 8, ptr %t5915
  %r5916 = load i64, ptr %t5914
  %r5917 = load i64, ptr %t5915
  %r5918 = call i64 @rt_mul(i64 %r5916, i64 %r5917)
  store i64 %r5918, ptr %t5919
  %r5920 = load i64, ptr %t5919
  %r5921 = load i64, ptr %t5919
  %r5922 = call i64 @malloc(i64 %r5921)
  store i64 %r5922, ptr %t5923
  %r5924 = load i64, ptr %t5923
  store i64 %r5924, ptr %t5925
  %r5926 = load i64, ptr %t5925
  store i64 %r5926, ptr %t5927
  store i64 0, ptr %t5928
  %r5929 = load i64, ptr %t5927
  %r5930 = load i64, ptr %t5928
  %r5931 = icmp eq i64 %r5929, %r5930
  %r5932 = zext i1 %r5931 to i64
  store i64 %r5932, ptr %t5933
  %r5934 = load i64, ptr %t5933
  %r5935 = icmp ne i64 %r5934, 0
  store i64 zeroinitializer, ptr %t5936
  br i1 %r5935, label %L5937, label %L5939
L5937:
  %r5940 = call i64 @rt_sv_fail()
  store i64 %r5940, ptr %t5941
  store i64 0, ptr %t5936
  br label %L5939
L5939:
  %r5942 = load i64, ptr %t5759
  store i64 %r5942, ptr %t5943
  %r5944 = load i64, ptr %t5943
  %r5945 = call i64 @rt_v_slot(i64 %r5944)
  store i64 %r5945, ptr %t5946
  %r5947 = load i64, ptr %t5946
  store i64 2, ptr %t5948
  %r5949 = load i64, ptr %t5948
  %r5950 = call i64 @rt_at(i64 %r5947,i64 %r5949)
  store i64 %r5950, ptr %t5951
  %r5952 = load i64, ptr %t5951
  %r5953 = load i64, ptr %t5925
  store i64 %r5953, ptr %t5954
  %r5955 = load i64, ptr %t5954
  %r5956 = call i64 @rt_poke(i64 %r5952,i64 %r5955)
  store i64 %r5956, ptr %t5957
  %r5958 = load i64, ptr %t5759
  store i64 %r5958, ptr %t5959
  %r5960 = load i64, ptr %t5959
  %r5961 = call i64 @rt_v_slot(i64 %r5960)
  store i64 %r5961, ptr %t5962
  %r5963 = load i64, ptr %t5962
  store i64 1, ptr %t5964
  %r5965 = load i64, ptr %t5964
  %r5966 = call i64 @rt_at(i64 %r5963,i64 %r5965)
  store i64 %r5966, ptr %t5967
  %r5968 = load i64, ptr %t5967
  %r5969 = load i64, ptr %t5678
  store i64 %r5969, ptr %t5970
  %r5971 = load i64, ptr %t5677
  store i64 %r5971, ptr %t5972
  %r5973 = load i64, ptr %t5970
  %r5974 = load i64, ptr %t5972
  %r5975 = call i64 @rt_sub(i64 %r5973, i64 %r5974)
  store i64 %r5975, ptr %t5976
  %r5977 = load i64, ptr %t5976
  %r5978 = call i64 @rt_poke(i64 %r5968,i64 %r5977)
  store i64 %r5978, ptr %t5979
  %r5980 = load i64, ptr %t5677
  store i64 %r5980, ptr %t5981
  %r5982 = load i64, ptr %t5981
  store i64 %r5982, ptr %t5983
  %r5984 = load i64, ptr %t5755
  store i64 %r5984, ptr %t5985
  %r5986 = load i64, ptr %t5985
  %r5987 = call i64 @rt_plain(i64 %r5986)
  store i64 %r5987, ptr %t5988
  %r5989 = load i64, ptr %t5988
  %r5990 = icmp ne i64 %r5989, 0
  store i64 zeroinitializer, ptr %t5991
  br i1 %r5990, label %L5992, label %L5994
L5992:
  %r5995 = load i64, ptr %t5925
  store i64 %r5995, ptr %t5996
  %r5997 = load i64, ptr %t5996
  %r5998 = load i64, ptr %t5676
  store i64 %r5998, ptr %t5999
  %r6000 = load i64, ptr %t5999
  %r6001 = call i64 @rt_v_slot(i64 %r6000)
  store i64 %r6001, ptr %t6002
  %r6003 = load i64, ptr %t6002
  store i64 2, ptr %t6004
  %r6005 = load i64, ptr %t6004
  %r6006 = call i64 @rt_at(i64 %r6003,i64 %r6005)
  store i64 %r6006, ptr %t6007
  %r6008 = load i64, ptr %t6007
  %r6009 = call i64 @rt_peek(i64 %r6008)
  store i64 %r6009, ptr %t6010
  %r6011 = load i64, ptr %t6010
  %r6012 = load i64, ptr %t5677
  store i64 %r6012, ptr %t6013
  %r6014 = load i64, ptr %t6013
  %r6015 = call i64 @rt_at(i64 %r6011,i64 %r6014)
  store i64 %r6015, ptr %t6016
  %r6017 = load i64, ptr %t6016
  %r6018 = load i64, ptr %t5678
  store i64 %r6018, ptr %t6019
  %r6020 = load i64, ptr %t5677
  store i64 %r6020, ptr %t6021
  %r6022 = load i64, ptr %t6019
  %r6023 = load i64, ptr %t6021
  %r6024 = call i64 @rt_sub(i64 %r6022, i64 %r6023)
  store i64 %r6024, ptr %t6025
  store i64 8, ptr %t6026
  %r6027 = load i64, ptr %t6025
  %r6028 = load i64, ptr %t6026
  %r6029 = call i64 @rt_mul(i64 %r6027, i64 %r6028)
  store i64 %r6029, ptr %t6030
  %r6031 = load i64, ptr %t6030
  %r6032 = load i64, ptr %t5996
  %r6033 = load i64, ptr %t6016
  %r6034 = load i64, ptr %t6030
  %r6035 = call i64 @memcpy(i64 %r6032, i64 %r6033, i64 %r6034)
  store i64 %r6035, ptr %t6036
  %r6037 = load i64, ptr %t5759
  store i64 %r6037, ptr %t6038
  %r6039 = load i64, ptr %t6038
  %r6040 = call i64 @rt_v_slot(i64 %r6039)
  store i64 %r6040, ptr %t6041
  %r6042 = load i64, ptr %t6041
  %r6043 = load i64, ptr %t5678
  store i64 %r6043, ptr %t6044
  %r6045 = load i64, ptr %t5677
  store i64 %r6045, ptr %t6046
  %r6047 = load i64, ptr %t6044
  %r6048 = load i64, ptr %t6046
  %r6049 = call i64 @rt_sub(i64 %r6047, i64 %r6048)
  store i64 %r6049, ptr %t6050
  %r6051 = load i64, ptr %t6050
  %r6052 = call i64 @rt_poke(i64 %r6042,i64 %r6051)
  store i64 %r6052, ptr %t6053
  %r6054 = load i64, ptr %t5678
  store i64 %r6054, ptr %t6055
  %r6056 = load i64, ptr %t6055
  store i64 %r6056, ptr %t5983
  store i64 0, ptr %t5991
  br label %L5994
L5994:
  br label %L6057
L6057:
  %r6060 = load i64, ptr %t5983
  store i64 %r6060, ptr %t6061
  %r6062 = load i64, ptr %t5678
  store i64 %r6062, ptr %t6063
  %r6064 = load i64, ptr %t6061
  %r6065 = load i64, ptr %t6063
  %r6066 = icmp slt i64 %r6064, %r6065
  %r6067 = zext i1 %r6066 to i64
  store i64 %r6067, ptr %t6068
  %r6069 = load i64, ptr %t6068
  %r6070 = icmp ne i64 %r6069, 0
  br i1 %r6070, label %L6058, label %L6059
L6058:
  %r6071 = load i64, ptr %t5755
  store i64 %r6071, ptr %t6072
  %r6073 = load i64, ptr %t6072
  %r6074 = load i64, ptr %t5676
  store i64 %r6074, ptr %t6075
  %r6076 = load i64, ptr %t6075
  %r6077 = call i64 @rt_v_slot(i64 %r6076)
  store i64 %r6077, ptr %t6078
  %r6079 = load i64, ptr %t6078
  store i64 2, ptr %t6080
  %r6081 = load i64, ptr %t6080
  %r6082 = call i64 @rt_at(i64 %r6079,i64 %r6081)
  store i64 %r6082, ptr %t6083
  %r6084 = load i64, ptr %t6083
  %r6085 = call i64 @rt_peek(i64 %r6084)
  store i64 %r6085, ptr %t6086
  %r6087 = load i64, ptr %t6086
  %r6088 = load i64, ptr %t5983
  store i64 %r6088, ptr %t6089
  %r6090 = load i64, ptr %t6089
  %r6091 = call i64 @rt_at(i64 %r6087,i64 %r6090)
  store i64 %r6091, ptr %t6092
  %r6093 = load i64, ptr %t6092
  %r6094 = call i64 @rt_peek(i64 %r6093)
  store i64 %r6094, ptr %t6095
  %r6096 = load i64, ptr %t6095
  %r6097 = call i64 @rt_vec_copy_elem(i64 %r6073,i64 %r6096)
  store i64 %r6097, ptr %t6098
  %r6099 = load i64, ptr %t6098
  store i64 %r6099, ptr %t6100
  %r6101 = load i64, ptr %t5925
  store i64 %r6101, ptr %t6102
  %r6103 = load i64, ptr %t6102
  %r6104 = load i64, ptr %t5983
  store i64 %r6104, ptr %t6105
  %r6106 = load i64, ptr %t5677
  store i64 %r6106, ptr %t6107
  %r6108 = load i64, ptr %t6105
  %r6109 = load i64, ptr %t6107
  %r6110 = call i64 @rt_sub(i64 %r6108, i64 %r6109)
  store i64 %r6110, ptr %t6111
  %r6112 = load i64, ptr %t6111
  %r6113 = call i64 @rt_at(i64 %r6103,i64 %r6112)
  store i64 %r6113, ptr %t6114
  %r6115 = load i64, ptr %t6114
  %r6116 = load i64, ptr %t6100
  store i64 %r6116, ptr %t6117
  %r6118 = load i64, ptr %t6117
  %r6119 = call i64 @rt_poke(i64 %r6115,i64 %r6118)
  store i64 %r6119, ptr %t6120
  %r6121 = load i64, ptr %t5759
  store i64 %r6121, ptr %t6122
  %r6123 = load i64, ptr %t6122
  %r6124 = call i64 @rt_v_slot(i64 %r6123)
  store i64 %r6124, ptr %t6125
  %r6126 = load i64, ptr %t6125
  %r6127 = load i64, ptr %t5983
  store i64 %r6127, ptr %t6128
  %r6129 = load i64, ptr %t5677
  store i64 %r6129, ptr %t6130
  %r6131 = load i64, ptr %t6128
  %r6132 = load i64, ptr %t6130
  %r6133 = call i64 @rt_sub(i64 %r6131, i64 %r6132)
  store i64 %r6133, ptr %t6134
  store i64 1, ptr %t6135
  %r6136 = load i64, ptr %t6134
  %r6137 = load i64, ptr %t6135
  %r6138 = call i64 @rt_add(i64 %r6136, i64 %r6137)
  store i64 %r6138, ptr %t6139
  %r6140 = load i64, ptr %t6139
  %r6141 = call i64 @rt_poke(i64 %r6126,i64 %r6140)
  store i64 %r6141, ptr %t6142
  store i64 1, ptr %t6143
  %r6144 = load i64, ptr %t5983
  %r6145 = load i64, ptr %t6143
  %r6146 = call i64 @rt_add(i64 %r6144, i64 %r6145)
  store i64 %r6146, ptr %t6147
  %r6148 = load i64, ptr %t6147
  store i64 %r6148, ptr %t5983
  br label %L6057
L6059:
  store i64 0, ptr %t5787
  br label %L5790
L5790:
  %r6149 = load i64, ptr %t5759
  store i64 %r6149, ptr %t6150
  %r6151 = load i64, ptr %t6150
  ret i64 %r6151
}
define i64 @rt_vec_copy(i64 %a180) {
entry:
  %t6152 = alloca i64
  %t6154 = alloca i64
  %t6156 = alloca i64
  %t6159 = alloca i64
  %t6162 = alloca i64
  %t6165 = alloca i64
  %t6168 = alloca i64
  store i64 %a180, ptr %t6152
  %r6153 = load i64, ptr %t6152
  store i64 %r6153, ptr %t6154
  %r6155 = load i64, ptr %t6154
  store i64 0, ptr %t6156
  %r6157 = load i64, ptr %t6156
  %r6158 = load i64, ptr %t6152
  store i64 %r6158, ptr %t6159
  %r6160 = load i64, ptr %t6159
  %r6161 = call i64 @rt_vec_obj(i64 %r6160)
  store i64 %r6161, ptr %t6162
  %r6163 = load i64, ptr %t6162
  %r6164 = call i64 @rt_peek(i64 %r6163)
  store i64 %r6164, ptr %t6165
  %r6166 = load i64, ptr %t6165
  %r6167 = call i64 @rt_vec_slice(i64 %r6155,i64 %r6157,i64 %r6166)
  store i64 %r6167, ptr %t6168
  %r6169 = load i64, ptr %t6168
  ret i64 %r6169
}
define i64 @rt_box_mem(i64 %a181,i64 %a182) {
entry:
  %t6170 = alloca i64
  %t6171 = alloca i64
  %t6173 = alloca i64
  %t6177 = alloca i64
  %t6179 = alloca i64
  %t6181 = alloca i64
  %t6182 = alloca i64
  %t6187 = alloca i64
  %t6195 = alloca i64
  %t6190 = alloca i64
  %t6196 = alloca i64
  %t6198 = alloca i64
  %t6201 = alloca i64
  %t6202 = alloca i64
  %t6206 = alloca i64
  %t6209 = alloca i64
  %t6211 = alloca i64
  %t6214 = alloca i64
  %t6217 = alloca i64
  %t6223 = alloca i64
  %t6225 = alloca i64
  store i64 %a181, ptr %t6170
  store i64 %a182, ptr %t6171
  %r6172 = load i64, ptr %t6171
  store i64 %r6172, ptr %t6173
  %r6174 = load i64, ptr %t6173
  %r6175 = load i64, ptr %t6173
  %r6176 = call i64 @malloc(i64 %r6175)
  store i64 %r6176, ptr %t6177
  %r6178 = load i64, ptr %t6177
  store i64 %r6178, ptr %t6179
  %r6180 = load i64, ptr %t6179
  store i64 %r6180, ptr %t6181
  store i64 0, ptr %t6182
  %r6183 = load i64, ptr %t6181
  %r6184 = load i64, ptr %t6182
  %r6185 = icmp eq i64 %r6183, %r6184
  %r6186 = zext i1 %r6185 to i64
  store i64 %r6186, ptr %t6187
  %r6188 = load i64, ptr %t6187
  %r6189 = icmp ne i64 %r6188, 0
  store i64 zeroinitializer, ptr %t6190
  br i1 %r6189, label %L6191, label %L6193
L6191:
  %r6194 = call i64 @rt_sv_fail()
  store i64 %r6194, ptr %t6195
  store i64 0, ptr %t6190
  br label %L6193
L6193:
  store i64 10, ptr %t6196
  %r6197 = load i64, ptr %t6196
  store i64 10, ptr %t6198
  %r6199 = load i64, ptr %t6198
  %r6200 = call i64 @rt_st(i64 %r6199)
  store i64 %r6200, ptr %t6201
  store i64 1, ptr %t6202
  %r6203 = load i64, ptr %t6201
  %r6204 = load i64, ptr %t6202
  %r6205 = call i64 @rt_add(i64 %r6203, i64 %r6204)
  store i64 %r6205, ptr %t6206
  %r6207 = load i64, ptr %t6206
  %r6208 = call i64 @rt_set_st(i64 %r6197,i64 %r6207)
  store i64 %r6208, ptr %t6209
  %r6210 = load i64, ptr %t6179
  store i64 %r6210, ptr %t6211
  %r6212 = load i64, ptr %t6211
  %r6213 = load i64, ptr %t6170
  store i64 %r6213, ptr %t6214
  %r6215 = load i64, ptr %t6214
  %r6216 = load i64, ptr %t6171
  store i64 %r6216, ptr %t6217
  %r6218 = load i64, ptr %t6217
  %r6219 = load i64, ptr %t6211
  %r6220 = load i64, ptr %t6214
  %r6221 = load i64, ptr %t6217
  %r6222 = call i64 @memcpy(i64 %r6219, i64 %r6220, i64 %r6221)
  store i64 %r6222, ptr %t6223
  %r6224 = load i64, ptr %t6179
  store i64 %r6224, ptr %t6225
  %r6226 = load i64, ptr %t6225
  ret i64 %r6226
}
define i64 @rt_box_free(i64 %a183) {
entry:
  %t6227 = alloca i64
  %t6229 = alloca i64
  %t6232 = alloca i64
  %t6234 = alloca i64
  %t6237 = alloca i64
  %t6238 = alloca i64
  %t6242 = alloca i64
  %t6245 = alloca i64
  %t6246 = alloca i64
  store i64 %a183, ptr %t6227
  %r6228 = load i64, ptr %t6227
  store i64 %r6228, ptr %t6229
  %r6230 = load i64, ptr %t6229
  %r6231 = load i64, ptr %t6229
  call void @free(i64 %r6231)
  store i64 10, ptr %t6232
  %r6233 = load i64, ptr %t6232
  store i64 10, ptr %t6234
  %r6235 = load i64, ptr %t6234
  %r6236 = call i64 @rt_st(i64 %r6235)
  store i64 %r6236, ptr %t6237
  store i64 1, ptr %t6238
  %r6239 = load i64, ptr %t6237
  %r6240 = load i64, ptr %t6238
  %r6241 = call i64 @rt_sub(i64 %r6239, i64 %r6240)
  store i64 %r6241, ptr %t6242
  %r6243 = load i64, ptr %t6242
  %r6244 = call i64 @rt_set_st(i64 %r6233,i64 %r6243)
  store i64 %r6244, ptr %t6245
  store i64 0, ptr %t6246
  %r6247 = load i64, ptr %t6246
  ret i64 %r6247
}
define i64 @rt_record_box_mem(i64 %a184,i64 %a185) {
entry:
  %t6248 = alloca i64
  %t6249 = alloca i64
  %t6251 = alloca i64
  %t6252 = alloca i64
  %t6257 = alloca i64
  %t6259 = alloca i64
  %t6265 = alloca i64
  %t6266 = alloca i64
  %t6271 = alloca i64
  %t6280 = alloca i64
  %t6275 = alloca i64
  %t6282 = alloca i64
  %t6286 = alloca i64
  %t6288 = alloca i64
  %t6290 = alloca i64
  %t6291 = alloca i64
  %t6296 = alloca i64
  %t6304 = alloca i64
  %t6299 = alloca i64
  %t6305 = alloca i64
  %t6307 = alloca i64
  %t6310 = alloca i64
  %t6311 = alloca i64
  %t6315 = alloca i64
  %t6318 = alloca i64
  %t6320 = alloca i64
  %t6323 = alloca i64
  %t6326 = alloca i64
  %t6332 = alloca i64
  %t6334 = alloca i64
  store i64 %a184, ptr %t6248
  store i64 %a185, ptr %t6249
  %r6250 = load i64, ptr %t6249
  store i64 %r6250, ptr %t6251
  store i64 24, ptr %t6252
  %r6253 = load i64, ptr %t6251
  %r6254 = load i64, ptr %t6252
  %r6255 = icmp ne i64 %r6253, %r6254
  %r6256 = zext i1 %r6255 to i64
  store i64 %r6256, ptr %t6257
  %r6258 = load i64, ptr %t6257
  store i64 %r6258, ptr %t6259
  %r6260 = load i64, ptr %t6259
  %r6261 = icmp ne i64 %r6260, 0
  br i1 %r6261, label %L6262, label %L6263
L6262:
  %r6264 = load i64, ptr %t6249
  store i64 %r6264, ptr %t6265
  store i64 32, ptr %t6266
  %r6267 = load i64, ptr %t6265
  %r6268 = load i64, ptr %t6266
  %r6269 = icmp ne i64 %r6267, %r6268
  %r6270 = zext i1 %r6269 to i64
  store i64 %r6270, ptr %t6271
  %r6272 = load i64, ptr %t6271
  store i64 %r6272, ptr %t6259
  br label %L6263
L6263:
  %r6273 = load i64, ptr %t6259
  %r6274 = icmp ne i64 %r6273, 0
  store i64 zeroinitializer, ptr %t6275
  br i1 %r6274, label %L6276, label %L6278
L6276:
  %r6279 = call i64 @rt_sv_fail()
  store i64 %r6279, ptr %t6280
  store i64 0, ptr %t6275
  br label %L6278
L6278:
  %r6281 = load i64, ptr %t6249
  store i64 %r6281, ptr %t6282
  %r6283 = load i64, ptr %t6282
  %r6284 = load i64, ptr %t6282
  %r6285 = call i64 @tr_record_box_alloc(i64 %r6284)
  store i64 %r6285, ptr %t6286
  %r6287 = load i64, ptr %t6286
  store i64 %r6287, ptr %t6288
  %r6289 = load i64, ptr %t6288
  store i64 %r6289, ptr %t6290
  store i64 0, ptr %t6291
  %r6292 = load i64, ptr %t6290
  %r6293 = load i64, ptr %t6291
  %r6294 = icmp eq i64 %r6292, %r6293
  %r6295 = zext i1 %r6294 to i64
  store i64 %r6295, ptr %t6296
  %r6297 = load i64, ptr %t6296
  %r6298 = icmp ne i64 %r6297, 0
  store i64 zeroinitializer, ptr %t6299
  br i1 %r6298, label %L6300, label %L6302
L6300:
  %r6303 = call i64 @rt_sv_fail()
  store i64 %r6303, ptr %t6304
  store i64 0, ptr %t6299
  br label %L6302
L6302:
  store i64 10, ptr %t6305
  %r6306 = load i64, ptr %t6305
  store i64 10, ptr %t6307
  %r6308 = load i64, ptr %t6307
  %r6309 = call i64 @rt_st(i64 %r6308)
  store i64 %r6309, ptr %t6310
  store i64 1, ptr %t6311
  %r6312 = load i64, ptr %t6310
  %r6313 = load i64, ptr %t6311
  %r6314 = call i64 @rt_add(i64 %r6312, i64 %r6313)
  store i64 %r6314, ptr %t6315
  %r6316 = load i64, ptr %t6315
  %r6317 = call i64 @rt_set_st(i64 %r6306,i64 %r6316)
  store i64 %r6317, ptr %t6318
  %r6319 = load i64, ptr %t6288
  store i64 %r6319, ptr %t6320
  %r6321 = load i64, ptr %t6320
  %r6322 = load i64, ptr %t6248
  store i64 %r6322, ptr %t6323
  %r6324 = load i64, ptr %t6323
  %r6325 = load i64, ptr %t6249
  store i64 %r6325, ptr %t6326
  %r6327 = load i64, ptr %t6326
  %r6328 = load i64, ptr %t6320
  %r6329 = load i64, ptr %t6323
  %r6330 = load i64, ptr %t6326
  %r6331 = call i64 @memcpy(i64 %r6328, i64 %r6329, i64 %r6330)
  store i64 %r6331, ptr %t6332
  %r6333 = load i64, ptr %t6288
  store i64 %r6333, ptr %t6334
  %r6335 = load i64, ptr %t6334
  ret i64 %r6335
}
define i64 @rt_record_box_free(i64 %a186) {
entry:
  %t6336 = alloca i64
  %t6338 = alloca i64
  %t6341 = alloca i64
  %t6343 = alloca i64
  %t6346 = alloca i64
  %t6347 = alloca i64
  %t6351 = alloca i64
  %t6354 = alloca i64
  %t6355 = alloca i64
  store i64 %a186, ptr %t6336
  %r6337 = load i64, ptr %t6336
  store i64 %r6337, ptr %t6338
  %r6339 = load i64, ptr %t6338
  %r6340 = load i64, ptr %t6338
  call void @tr_record_box_release(i64 %r6340)
  store i64 10, ptr %t6341
  %r6342 = load i64, ptr %t6341
  store i64 10, ptr %t6343
  %r6344 = load i64, ptr %t6343
  %r6345 = call i64 @rt_st(i64 %r6344)
  store i64 %r6345, ptr %t6346
  store i64 1, ptr %t6347
  %r6348 = load i64, ptr %t6346
  %r6349 = load i64, ptr %t6347
  %r6350 = call i64 @rt_sub(i64 %r6348, i64 %r6349)
  store i64 %r6350, ptr %t6351
  %r6352 = load i64, ptr %t6351
  %r6353 = call i64 @rt_set_st(i64 %r6342,i64 %r6352)
  store i64 %r6353, ptr %t6354
  store i64 0, ptr %t6355
  %r6356 = load i64, ptr %t6355
  ret i64 %r6356
}
define i64 @rt_raw_alloc(i64 %a187) {
entry:
  %t6357 = alloca i64
  %t6359 = alloca i64
  %t6361 = alloca i64
  %t6363 = alloca i64
  %t6364 = alloca i64
  %t6369 = alloca i64
  %t6376 = alloca i64
  %t6372 = alloca i64
  %t6379 = alloca i64
  %t6380 = alloca i64
  %t6385 = alloca i64
  %t6393 = alloca i64
  %t6388 = alloca i64
  %t6394 = alloca i64
  %t6397 = alloca i64
  %t6402 = alloca i64
  %t6404 = alloca i64
  %t6406 = alloca i64
  %t6407 = alloca i64
  %t6412 = alloca i64
  %t6420 = alloca i64
  %t6415 = alloca i64
  %t6421 = alloca i64
  %t6423 = alloca i64
  %t6426 = alloca i64
  %t6427 = alloca i64
  %t6431 = alloca i64
  %t6434 = alloca i64
  %t6436 = alloca i64
  store i64 %a187, ptr %t6357
  %r6358 = load i64, ptr %t6357
  store i64 %r6358, ptr %t6359
  %r6360 = load i64, ptr %t6359
  store i64 %r6360, ptr %t6361
  %r6362 = load i64, ptr %t6361
  store i64 %r6362, ptr %t6363
  store i64 0, ptr %t6364
  %r6365 = load i64, ptr %t6363
  %r6366 = load i64, ptr %t6364
  %r6367 = icmp eq i64 %r6365, %r6366
  %r6368 = zext i1 %r6367 to i64
  store i64 %r6368, ptr %t6369
  %r6370 = load i64, ptr %t6369
  %r6371 = icmp ne i64 %r6370, 0
  store i64 zeroinitializer, ptr %t6372
  br i1 %r6371, label %L6373, label %L6375
L6373:
  store i64 1, ptr %t6376
  %r6377 = load i64, ptr %t6376
  store i64 %r6377, ptr %t6361
  store i64 0, ptr %t6372
  br label %L6375
L6375:
  %r6378 = load i64, ptr %t6361
  store i64 %r6378, ptr %t6379
  store i64 0, ptr %t6380
  %r6381 = load i64, ptr %t6379
  %r6382 = load i64, ptr %t6380
  %r6383 = icmp slt i64 %r6381, %r6382
  %r6384 = zext i1 %r6383 to i64
  store i64 %r6384, ptr %t6385
  %r6386 = load i64, ptr %t6385
  %r6387 = icmp ne i64 %r6386, 0
  store i64 zeroinitializer, ptr %t6388
  br i1 %r6387, label %L6389, label %L6391
L6389:
  %r6392 = call i64 @rt_sv_fail()
  store i64 %r6392, ptr %t6393
  store i64 0, ptr %t6388
  br label %L6391
L6391:
  store i64 1, ptr %t6394
  %r6395 = load i64, ptr %t6394
  %r6396 = load i64, ptr %t6361
  store i64 %r6396, ptr %t6397
  %r6398 = load i64, ptr %t6397
  %r6399 = load i64, ptr %t6394
  %r6400 = load i64, ptr %t6397
  %r6401 = call i64 @calloc(i64 %r6399, i64 %r6400)
  store i64 %r6401, ptr %t6402
  %r6403 = load i64, ptr %t6402
  store i64 %r6403, ptr %t6404
  %r6405 = load i64, ptr %t6404
  store i64 %r6405, ptr %t6406
  store i64 0, ptr %t6407
  %r6408 = load i64, ptr %t6406
  %r6409 = load i64, ptr %t6407
  %r6410 = icmp eq i64 %r6408, %r6409
  %r6411 = zext i1 %r6410 to i64
  store i64 %r6411, ptr %t6412
  %r6413 = load i64, ptr %t6412
  %r6414 = icmp ne i64 %r6413, 0
  store i64 zeroinitializer, ptr %t6415
  br i1 %r6414, label %L6416, label %L6418
L6416:
  %r6419 = call i64 @rt_sv_fail()
  store i64 %r6419, ptr %t6420
  store i64 0, ptr %t6415
  br label %L6418
L6418:
  store i64 10, ptr %t6421
  %r6422 = load i64, ptr %t6421
  store i64 10, ptr %t6423
  %r6424 = load i64, ptr %t6423
  %r6425 = call i64 @rt_st(i64 %r6424)
  store i64 %r6425, ptr %t6426
  store i64 1, ptr %t6427
  %r6428 = load i64, ptr %t6426
  %r6429 = load i64, ptr %t6427
  %r6430 = call i64 @rt_add(i64 %r6428, i64 %r6429)
  store i64 %r6430, ptr %t6431
  %r6432 = load i64, ptr %t6431
  %r6433 = call i64 @rt_set_st(i64 %r6422,i64 %r6432)
  store i64 %r6433, ptr %t6434
  %r6435 = load i64, ptr %t6404
  store i64 %r6435, ptr %t6436
  %r6437 = load i64, ptr %t6436
  ret i64 %r6437
}
define i64 @rt_raw_free(i64 %a188) {
entry:
  %t6438 = alloca i64
  %t6440 = alloca i64
  %t6443 = alloca i64
  %t6445 = alloca i64
  %t6448 = alloca i64
  %t6449 = alloca i64
  %t6453 = alloca i64
  %t6456 = alloca i64
  %t6457 = alloca i64
  store i64 %a188, ptr %t6438
  %r6439 = load i64, ptr %t6438
  store i64 %r6439, ptr %t6440
  %r6441 = load i64, ptr %t6440
  %r6442 = load i64, ptr %t6440
  call void @free(i64 %r6442)
  store i64 10, ptr %t6443
  %r6444 = load i64, ptr %t6443
  store i64 10, ptr %t6445
  %r6446 = load i64, ptr %t6445
  %r6447 = call i64 @rt_st(i64 %r6446)
  store i64 %r6447, ptr %t6448
  store i64 1, ptr %t6449
  %r6450 = load i64, ptr %t6448
  %r6451 = load i64, ptr %t6449
  %r6452 = call i64 @rt_sub(i64 %r6450, i64 %r6451)
  store i64 %r6452, ptr %t6453
  %r6454 = load i64, ptr %t6453
  %r6455 = call i64 @rt_set_st(i64 %r6444,i64 %r6454)
  store i64 %r6455, ptr %t6456
  store i64 0, ptr %t6457
  %r6458 = load i64, ptr %t6457
  ret i64 %r6458
}
define i64 @rt_raw_read8(i64 %a189) {
entry:
  %t6459 = alloca i64
  %t6461 = alloca i64
  %t6464 = alloca i64
  store i64 %a189, ptr %t6459
  %r6460 = load i64, ptr %t6459
  store i64 %r6460, ptr %t6461
  %r6462 = load i64, ptr %t6461
  %r6463 = call i64 @rt_peek8(i64 %r6462)
  store i64 %r6463, ptr %t6464
  %r6465 = load i64, ptr %t6464
  ret i64 %r6465
}
define i64 @rt_raw_write8(i64 %a190,i64 %a191) {
entry:
  %t6466 = alloca i64
  %t6467 = alloca i64
  %t6469 = alloca i64
  %t6472 = alloca i64
  %t6475 = alloca i64
  %t6476 = alloca i64
  store i64 %a190, ptr %t6466
  store i64 %a191, ptr %t6467
  %r6468 = load i64, ptr %t6466
  store i64 %r6468, ptr %t6469
  %r6470 = load i64, ptr %t6469
  %r6471 = load i64, ptr %t6467
  store i64 %r6471, ptr %t6472
  %r6473 = load i64, ptr %t6472
  %r6474 = call i64 @rt_poke8(i64 %r6470,i64 %r6473)
  store i64 %r6474, ptr %t6475
  store i64 0, ptr %t6476
  %r6477 = load i64, ptr %t6476
  ret i64 %r6477
}
define i64 @rt_raw_read64(i64 %a192) {
entry:
  %t6478 = alloca i64
  %t6480 = alloca i64
  %t6483 = alloca i64
  store i64 %a192, ptr %t6478
  %r6479 = load i64, ptr %t6478
  store i64 %r6479, ptr %t6480
  %r6481 = load i64, ptr %t6480
  %r6482 = call i64 @rt_peek(i64 %r6481)
  store i64 %r6482, ptr %t6483
  %r6484 = load i64, ptr %t6483
  ret i64 %r6484
}
define i64 @rt_raw_write64(i64 %a193,i64 %a194) {
entry:
  %t6485 = alloca i64
  %t6486 = alloca i64
  %t6488 = alloca i64
  %t6491 = alloca i64
  %t6494 = alloca i64
  %t6495 = alloca i64
  store i64 %a193, ptr %t6485
  store i64 %a194, ptr %t6486
  %r6487 = load i64, ptr %t6485
  store i64 %r6487, ptr %t6488
  %r6489 = load i64, ptr %t6488
  %r6490 = load i64, ptr %t6486
  store i64 %r6490, ptr %t6491
  %r6492 = load i64, ptr %t6491
  %r6493 = call i64 @rt_poke(i64 %r6489,i64 %r6492)
  store i64 %r6493, ptr %t6494
  store i64 0, ptr %t6495
  %r6496 = load i64, ptr %t6495
  ret i64 %r6496
}
define i64 @rt_raw_copy(i64 %a195,i64 %a196,i64 %a197) {
entry:
  %t6497 = alloca i64
  %t6498 = alloca i64
  %t6499 = alloca i64
  %t6501 = alloca i64
  %t6504 = alloca i64
  %t6507 = alloca i64
  %t6513 = alloca i64
  %t6514 = alloca i64
  store i64 %a195, ptr %t6497
  store i64 %a196, ptr %t6498
  store i64 %a197, ptr %t6499
  %r6500 = load i64, ptr %t6497
  store i64 %r6500, ptr %t6501
  %r6502 = load i64, ptr %t6501
  %r6503 = load i64, ptr %t6498
  store i64 %r6503, ptr %t6504
  %r6505 = load i64, ptr %t6504
  %r6506 = load i64, ptr %t6499
  store i64 %r6506, ptr %t6507
  %r6508 = load i64, ptr %t6507
  %r6509 = load i64, ptr %t6501
  %r6510 = load i64, ptr %t6504
  %r6511 = load i64, ptr %t6507
  %r6512 = call i64 @memmove(i64 %r6509, i64 %r6510, i64 %r6511)
  store i64 %r6512, ptr %t6513
  store i64 0, ptr %t6514
  %r6515 = load i64, ptr %t6514
  ret i64 %r6515
}
define i64 @rt_raw_string_addr(i64 %a198) {
entry:
  %t6516 = alloca i64
  %t6518 = alloca i64
  %t6521 = alloca i64
  %t6523 = alloca i64
  %t6526 = alloca i64
  %t6529 = alloca i64
  store i64 %a198, ptr %t6516
  %r6517 = load i64, ptr %t6516
  store i64 %r6517, ptr %t6518
  %r6519 = load i64, ptr %t6518
  %r6520 = call i64 @rt_sv_obj(i64 %r6519)
  store i64 %r6520, ptr %t6521
  %r6522 = load i64, ptr %t6521
  store i64 2, ptr %t6523
  %r6524 = load i64, ptr %t6523
  %r6525 = call i64 @rt_at(i64 %r6522,i64 %r6524)
  store i64 %r6525, ptr %t6526
  %r6527 = load i64, ptr %t6526
  %r6528 = call i64 @rt_peek(i64 %r6527)
  store i64 %r6528, ptr %t6529
  %r6530 = load i64, ptr %t6529
  ret i64 %r6530
}
define i64 @rt_raw_string_from(i64 %a199,i64 %a200) {
entry:
  %t6531 = alloca i64
  %t6532 = alloca i64
  %t6534 = alloca i64
  %t6535 = alloca i64
  %t6540 = alloca i64
  %t6548 = alloca i64
  %t6543 = alloca i64
  %t6550 = alloca i64
  %t6552 = alloca i64
  %t6554 = alloca i64
  %t6555 = alloca i64
  %t6560 = alloca i64
  %t6568 = alloca i64
  %t6571 = alloca i64
  %t6573 = alloca i64
  %t6575 = alloca i64
  %t6578 = alloca i64
  %t6581 = alloca i64
  %t6583 = alloca i64
  %t6585 = alloca i64
  %t6588 = alloca i64
  %t6591 = alloca i64
  %t6594 = alloca i64
  %t6597 = alloca i64
  %t6603 = alloca i64
  %t6605 = alloca i64
  %t6608 = alloca i64
  %t6611 = alloca i64
  %t6563 = alloca i64
  %t6613 = alloca i64
  store i64 %a199, ptr %t6531
  store i64 %a200, ptr %t6532
  %r6533 = load i64, ptr %t6532
  store i64 %r6533, ptr %t6534
  store i64 0, ptr %t6535
  %r6536 = load i64, ptr %t6534
  %r6537 = load i64, ptr %t6535
  %r6538 = icmp slt i64 %r6536, %r6537
  %r6539 = zext i1 %r6538 to i64
  store i64 %r6539, ptr %t6540
  %r6541 = load i64, ptr %t6540
  %r6542 = icmp ne i64 %r6541, 0
  store i64 zeroinitializer, ptr %t6543
  br i1 %r6542, label %L6544, label %L6546
L6544:
  %r6547 = call i64 @rt_sv_fail()
  store i64 %r6547, ptr %t6548
  store i64 0, ptr %t6543
  br label %L6546
L6546:
  %r6549 = call i64 @rt_str_new()
  store i64 %r6549, ptr %t6550
  %r6551 = load i64, ptr %t6550
  store i64 %r6551, ptr %t6552
  %r6553 = load i64, ptr %t6532
  store i64 %r6553, ptr %t6554
  store i64 0, ptr %t6555
  %r6556 = load i64, ptr %t6554
  %r6557 = load i64, ptr %t6555
  %r6558 = icmp ne i64 %r6556, %r6557
  %r6559 = zext i1 %r6558 to i64
  store i64 %r6559, ptr %t6560
  %r6561 = load i64, ptr %t6560
  %r6562 = icmp ne i64 %r6561, 0
  store i64 zeroinitializer, ptr %t6563
  br i1 %r6562, label %L6564, label %L6566
L6564:
  %r6567 = load i64, ptr %t6552
  store i64 %r6567, ptr %t6568
  %r6569 = load i64, ptr %t6568
  %r6570 = call i64 @rt_sv_obj(i64 %r6569)
  store i64 %r6570, ptr %t6571
  %r6572 = load i64, ptr %t6571
  store i64 %r6572, ptr %t6573
  %r6574 = load i64, ptr %t6573
  store i64 %r6574, ptr %t6575
  %r6576 = load i64, ptr %t6575
  %r6577 = load i64, ptr %t6532
  store i64 %r6577, ptr %t6578
  %r6579 = load i64, ptr %t6578
  %r6580 = call i64 @rt_s_reserve(i64 %r6576,i64 %r6579)
  store i64 %r6580, ptr %t6581
  %r6582 = load i64, ptr %t6573
  store i64 %r6582, ptr %t6583
  %r6584 = load i64, ptr %t6583
  store i64 2, ptr %t6585
  %r6586 = load i64, ptr %t6585
  %r6587 = call i64 @rt_at(i64 %r6584,i64 %r6586)
  store i64 %r6587, ptr %t6588
  %r6589 = load i64, ptr %t6588
  %r6590 = call i64 @rt_peek(i64 %r6589)
  store i64 %r6590, ptr %t6591
  %r6592 = load i64, ptr %t6591
  %r6593 = load i64, ptr %t6531
  store i64 %r6593, ptr %t6594
  %r6595 = load i64, ptr %t6594
  %r6596 = load i64, ptr %t6532
  store i64 %r6596, ptr %t6597
  %r6598 = load i64, ptr %t6597
  %r6599 = load i64, ptr %t6591
  %r6600 = load i64, ptr %t6594
  %r6601 = load i64, ptr %t6597
  %r6602 = call i64 @memcpy(i64 %r6599, i64 %r6600, i64 %r6601)
  store i64 %r6602, ptr %t6603
  %r6604 = load i64, ptr %t6573
  store i64 %r6604, ptr %t6605
  %r6606 = load i64, ptr %t6605
  %r6607 = load i64, ptr %t6532
  store i64 %r6607, ptr %t6608
  %r6609 = load i64, ptr %t6608
  %r6610 = call i64 @rt_poke(i64 %r6606,i64 %r6609)
  store i64 %r6610, ptr %t6611
  store i64 0, ptr %t6563
  br label %L6566
L6566:
  %r6612 = load i64, ptr %t6552
  store i64 %r6612, ptr %t6613
  %r6614 = load i64, ptr %t6613
  ret i64 %r6614
}
define i64 @rt_fn_copy(i64 %a201) {
entry:
  %t6615 = alloca i64
  %t6617 = alloca i64
  %t6618 = alloca i64
  %t6623 = alloca i64
  %t6625 = alloca i64
  %t6631 = alloca i64
  %t6632 = alloca i64
  %t6637 = alloca i64
  %t6646 = alloca i64
  %t6641 = alloca i64
  %t6650 = alloca i64
  %t6651 = alloca i64
  %t6655 = alloca i64
  %t6658 = alloca i64
  %t6659 = alloca i64
  %t6663 = alloca i64
  %t6666 = alloca i64
  %t6667 = alloca i64
  %t6671 = alloca i64
  %t6674 = alloca i64
  %t6676 = alloca i64
  store i64 %a201, ptr %t6615
  %r6616 = load i64, ptr %t6615
  store i64 %r6616, ptr %t6617
  store i64 0, ptr %t6618
  %r6619 = load i64, ptr %t6617
  %r6620 = load i64, ptr %t6618
  %r6621 = icmp eq i64 %r6619, %r6620
  %r6622 = zext i1 %r6621 to i64
  store i64 %r6622, ptr %t6623
  %r6624 = load i64, ptr %t6623
  store i64 %r6624, ptr %t6625
  %r6626 = load i64, ptr %t6625
  %r6627 = icmp ne i64 %r6626, 0
  br i1 %r6627, label %L6629, label %L6628
L6628:
  %r6630 = load i64, ptr %t6615
  store i64 %r6630, ptr %t6631
  store i64 -1, ptr %t6632
  %r6633 = load i64, ptr %t6631
  %r6634 = load i64, ptr %t6632
  %r6635 = icmp eq i64 %r6633, %r6634
  %r6636 = zext i1 %r6635 to i64
  store i64 %r6636, ptr %t6637
  %r6638 = load i64, ptr %t6637
  store i64 %r6638, ptr %t6625
  br label %L6629
L6629:
  %r6639 = load i64, ptr %t6625
  %r6640 = icmp ne i64 %r6639, 0
  store i64 zeroinitializer, ptr %t6641
  br i1 %r6640, label %L6642, label %L6644
L6642:
  %r6645 = load i64, ptr %t6615
  store i64 %r6645, ptr %t6646
  %r6647 = load i64, ptr %t6646
  ret i64 %r6647
L6648:
  store i64 0, ptr %t6641
  br label %L6644
L6644:
  %r6649 = load i64, ptr %t6615
  store i64 %r6649, ptr %t6650
  store i64 8, ptr %t6651
  %r6652 = load i64, ptr %t6650
  %r6653 = load i64, ptr %t6651
  %r6654 = call i64 @rt_add(i64 %r6652, i64 %r6653)
  store i64 %r6654, ptr %t6655
  %r6656 = load i64, ptr %t6655
  %r6657 = load i64, ptr %t6615
  store i64 %r6657, ptr %t6658
  store i64 8, ptr %t6659
  %r6660 = load i64, ptr %t6658
  %r6661 = load i64, ptr %t6659
  %r6662 = call i64 @rt_add(i64 %r6660, i64 %r6661)
  store i64 %r6662, ptr %t6663
  %r6664 = load i64, ptr %t6663
  %r6665 = call i64 @rt_peek(i64 %r6664)
  store i64 %r6665, ptr %t6666
  store i64 1, ptr %t6667
  %r6668 = load i64, ptr %t6666
  %r6669 = load i64, ptr %t6667
  %r6670 = call i64 @rt_add(i64 %r6668, i64 %r6669)
  store i64 %r6670, ptr %t6671
  %r6672 = load i64, ptr %t6671
  %r6673 = call i64 @rt_poke(i64 %r6656,i64 %r6672)
  store i64 %r6673, ptr %t6674
  %r6675 = load i64, ptr %t6615
  store i64 %r6675, ptr %t6676
  %r6677 = load i64, ptr %t6676
  ret i64 %r6677
}
define i64 @rt_fn_free(i64 %a202) {
entry:
  %t6678 = alloca i64
  %t6680 = alloca i64
  %t6681 = alloca i64
  %t6686 = alloca i64
  %t6688 = alloca i64
  %t6694 = alloca i64
  %t6695 = alloca i64
  %t6700 = alloca i64
  %t6708 = alloca i64
  %t6704 = alloca i64
  %t6712 = alloca i64
  %t6713 = alloca i64
  %t6717 = alloca i64
  %t6720 = alloca i64
  %t6721 = alloca i64
  %t6725 = alloca i64
  %t6727 = alloca i64
  %t6729 = alloca i64
  %t6730 = alloca i64
  %t6735 = alloca i64
  %t6743 = alloca i64
  %t6744 = alloca i64
  %t6748 = alloca i64
  %t6751 = alloca i64
  %t6754 = alloca i64
  %t6755 = alloca i64
  %t6738 = alloca i64
  %t6759 = alloca i64
  %t6760 = alloca i64
  %t6764 = alloca i64
  %t6767 = alloca i64
  %t6769 = alloca i64
  %t6771 = alloca i64
  %t6772 = alloca i64
  %t6777 = alloca i64
  %t6785 = alloca i64
  %t6788 = alloca i64
  %t6790 = alloca i64
  %t6780 = alloca i64
  %t6796 = alloca i64
  %t6799 = alloca i64
  store i64 %a202, ptr %t6678
  %r6679 = load i64, ptr %t6678
  store i64 %r6679, ptr %t6680
  store i64 0, ptr %t6681
  %r6682 = load i64, ptr %t6680
  %r6683 = load i64, ptr %t6681
  %r6684 = icmp eq i64 %r6682, %r6683
  %r6685 = zext i1 %r6684 to i64
  store i64 %r6685, ptr %t6686
  %r6687 = load i64, ptr %t6686
  store i64 %r6687, ptr %t6688
  %r6689 = load i64, ptr %t6688
  %r6690 = icmp ne i64 %r6689, 0
  br i1 %r6690, label %L6692, label %L6691
L6691:
  %r6693 = load i64, ptr %t6678
  store i64 %r6693, ptr %t6694
  store i64 -1, ptr %t6695
  %r6696 = load i64, ptr %t6694
  %r6697 = load i64, ptr %t6695
  %r6698 = icmp eq i64 %r6696, %r6697
  %r6699 = zext i1 %r6698 to i64
  store i64 %r6699, ptr %t6700
  %r6701 = load i64, ptr %t6700
  store i64 %r6701, ptr %t6688
  br label %L6692
L6692:
  %r6702 = load i64, ptr %t6688
  %r6703 = icmp ne i64 %r6702, 0
  store i64 zeroinitializer, ptr %t6704
  br i1 %r6703, label %L6705, label %L6707
L6705:
  store i64 0, ptr %t6708
  %r6709 = load i64, ptr %t6708
  ret i64 %r6709
L6710:
  store i64 0, ptr %t6704
  br label %L6707
L6707:
  %r6711 = load i64, ptr %t6678
  store i64 %r6711, ptr %t6712
  store i64 8, ptr %t6713
  %r6714 = load i64, ptr %t6712
  %r6715 = load i64, ptr %t6713
  %r6716 = call i64 @rt_add(i64 %r6714, i64 %r6715)
  store i64 %r6716, ptr %t6717
  %r6718 = load i64, ptr %t6717
  %r6719 = call i64 @rt_peek(i64 %r6718)
  store i64 %r6719, ptr %t6720
  store i64 1, ptr %t6721
  %r6722 = load i64, ptr %t6720
  %r6723 = load i64, ptr %t6721
  %r6724 = call i64 @rt_sub(i64 %r6722, i64 %r6723)
  store i64 %r6724, ptr %t6725
  %r6726 = load i64, ptr %t6725
  store i64 %r6726, ptr %t6727
  %r6728 = load i64, ptr %t6727
  store i64 %r6728, ptr %t6729
  store i64 0, ptr %t6730
  %r6731 = load i64, ptr %t6729
  %r6732 = load i64, ptr %t6730
  %r6733 = icmp sgt i64 %r6731, %r6732
  %r6734 = zext i1 %r6733 to i64
  store i64 %r6734, ptr %t6735
  %r6736 = load i64, ptr %t6735
  %r6737 = icmp ne i64 %r6736, 0
  store i64 zeroinitializer, ptr %t6738
  br i1 %r6737, label %L6739, label %L6741
L6739:
  %r6742 = load i64, ptr %t6678
  store i64 %r6742, ptr %t6743
  store i64 8, ptr %t6744
  %r6745 = load i64, ptr %t6743
  %r6746 = load i64, ptr %t6744
  %r6747 = call i64 @rt_add(i64 %r6745, i64 %r6746)
  store i64 %r6747, ptr %t6748
  %r6749 = load i64, ptr %t6748
  %r6750 = load i64, ptr %t6727
  store i64 %r6750, ptr %t6751
  %r6752 = load i64, ptr %t6751
  %r6753 = call i64 @rt_poke(i64 %r6749,i64 %r6752)
  store i64 %r6753, ptr %t6754
  store i64 0, ptr %t6755
  %r6756 = load i64, ptr %t6755
  ret i64 %r6756
L6757:
  store i64 0, ptr %t6738
  br label %L6741
L6741:
  %r6758 = load i64, ptr %t6678
  store i64 %r6758, ptr %t6759
  store i64 16, ptr %t6760
  %r6761 = load i64, ptr %t6759
  %r6762 = load i64, ptr %t6760
  %r6763 = call i64 @rt_add(i64 %r6761, i64 %r6762)
  store i64 %r6763, ptr %t6764
  %r6765 = load i64, ptr %t6764
  %r6766 = call i64 @rt_peek(i64 %r6765)
  store i64 %r6766, ptr %t6767
  %r6768 = load i64, ptr %t6767
  store i64 %r6768, ptr %t6769
  %r6770 = load i64, ptr %t6769
  store i64 %r6770, ptr %t6771
  store i64 0, ptr %t6772
  %r6773 = load i64, ptr %t6771
  %r6774 = load i64, ptr %t6772
  %r6775 = icmp ne i64 %r6773, %r6774
  %r6776 = zext i1 %r6775 to i64
  store i64 %r6776, ptr %t6777
  %r6778 = load i64, ptr %t6777
  %r6779 = icmp ne i64 %r6778, 0
  store i64 zeroinitializer, ptr %t6780
  br i1 %r6779, label %L6781, label %L6783
L6781:
  %r6784 = load i64, ptr %t6769
  store i64 %r6784, ptr %t6785
  %r6786 = load i64, ptr %t6785
  %r6787 = load i64, ptr %t6678
  store i64 %r6787, ptr %t6788
  %r6789 = load i64, ptr %t6788
  store i64 0, ptr %t6790
  %r6791 = load i64, ptr %t6790
  %r6792 = load i64, ptr %t6785
  %r6793 = load i64, ptr %t6788
  %r6794 = load i64, ptr %t6790
  call void @tr_call2v(i64 %r6792, i64 %r6793, i64 %r6794)
  store i64 0, ptr %t6780
  br label %L6783
L6783:
  %r6795 = load i64, ptr %t6678
  store i64 %r6795, ptr %t6796
  %r6797 = load i64, ptr %t6796
  %r6798 = call i64 @rt_box_free(i64 %r6797)
  store i64 %r6798, ptr %t6799
  %r6800 = load i64, ptr %t6799
  ret i64 %r6800
}
define i64 @rt_set_hooks(i64 %a203,i64 %a204) {
entry:
  %t6801 = alloca i64
  %t6802 = alloca i64
  %t6803 = alloca i64
  %t6806 = alloca i64
  %t6809 = alloca i64
  %t6810 = alloca i64
  %t6813 = alloca i64
  %t6816 = alloca i64
  store i64 %a203, ptr %t6801
  store i64 %a204, ptr %t6802
  store i64 11, ptr %t6803
  %r6804 = load i64, ptr %t6803
  %r6805 = load i64, ptr %t6801
  store i64 %r6805, ptr %t6806
  %r6807 = load i64, ptr %t6806
  %r6808 = call i64 @rt_set_st(i64 %r6804,i64 %r6807)
  store i64 %r6808, ptr %t6809
  store i64 12, ptr %t6810
  %r6811 = load i64, ptr %t6810
  %r6812 = load i64, ptr %t6802
  store i64 %r6812, ptr %t6813
  %r6814 = load i64, ptr %t6813
  %r6815 = call i64 @rt_set_st(i64 %r6811,i64 %r6814)
  store i64 %r6815, ptr %t6816
  ret i64 0
}
define i64 @rt_export_enter(i64 %a205,i64 %a206) {
entry:
  %t6817 = alloca i64
  %t6818 = alloca i64
  %t6819 = alloca i64
  %t6822 = alloca i64
  %t6823 = alloca i64
  %t6828 = alloca i64
  %t6835 = alloca i64
  %t6831 = alloca i64
  %t6839 = alloca i64
  %t6842 = alloca i64
  %t6845 = alloca i64
  %t6846 = alloca i64
  store i64 %a205, ptr %t6817
  store i64 %a206, ptr %t6818
  store i64 11, ptr %t6819
  %r6820 = load i64, ptr %t6819
  %r6821 = call i64 @rt_st(i64 %r6820)
  store i64 %r6821, ptr %t6822
  store i64 0, ptr %t6823
  %r6824 = load i64, ptr %t6822
  %r6825 = load i64, ptr %t6823
  %r6826 = icmp ne i64 %r6824, %r6825
  %r6827 = zext i1 %r6826 to i64
  store i64 %r6827, ptr %t6828
  %r6829 = load i64, ptr %t6828
  %r6830 = icmp ne i64 %r6829, 0
  store i64 zeroinitializer, ptr %t6831
  br i1 %r6830, label %L6832, label %L6834
L6832:
  store i64 0, ptr %t6835
  %r6836 = load i64, ptr %t6835
  ret i64 %r6836
L6837:
  store i64 0, ptr %t6831
  br label %L6834
L6834:
  %r6838 = load i64, ptr %t6817
  store i64 %r6838, ptr %t6839
  %r6840 = load i64, ptr %t6839
  %r6841 = load i64, ptr %t6818
  store i64 %r6841, ptr %t6842
  %r6843 = load i64, ptr %t6842
  %r6844 = call i64 @rt_set_hooks(i64 %r6840,i64 %r6843)
  store i64 %r6844, ptr %t6845
  store i64 1, ptr %t6846
  %r6847 = load i64, ptr %t6846
  ret i64 %r6847
}
define i64 @rt_export_leave(i64 %a207) {
entry:
  %t6848 = alloca i64
  %t6850 = alloca i64
  %t6851 = alloca i64
  %t6856 = alloca i64
  %t6859 = alloca i64
  %t6864 = alloca i64
  %t6867 = alloca i64
  %t6868 = alloca i64
  %t6873 = alloca i64
  %t6875 = alloca i64
  %t6880 = alloca i64
  %t6883 = alloca i64
  %t6884 = alloca i64
  %t6889 = alloca i64
  %t6892 = alloca i64
  %t6897 = alloca i64
  %t6900 = alloca i64
  %t6901 = alloca i64
  %t6906 = alloca i64
  %t6915 = alloca i64
  %t6917 = alloca i64
  %t6919 = alloca i64
  %t6920 = alloca i64
  %t6925 = alloca i64
  %t6933 = alloca i64
  %t6928 = alloca i64
  %t6910 = alloca i64
  %t6936 = alloca i64
  %t6937 = alloca i64
  %t6939 = alloca i64
  %t6944 = alloca i64
  %t6945 = alloca i64
  %t6950 = alloca i64
  %t6954 = alloca i64
  %t6956 = alloca i64
  %t6959 = alloca i64
  %t6960 = alloca i64
  %t6964 = alloca i64
  store i64 %a207, ptr %t6848
  %r6849 = load i64, ptr %t6848
  store i64 %r6849, ptr %t6850
  store i64 0, ptr %t6851
  %r6852 = load i64, ptr %t6850
  %r6853 = load i64, ptr %t6851
  %r6854 = icmp eq i64 %r6852, %r6853
  %r6855 = zext i1 %r6854 to i64
  store i64 %r6855, ptr %t6856
  %r6857 = load i64, ptr %t6856
  %r6858 = icmp ne i64 %r6857, 0
  store i64 zeroinitializer, ptr %t6859
  br i1 %r6858, label %L6860, label %L6862
L6860:
  ret i64 0
L6863:
  store i64 0, ptr %t6859
  br label %L6862
L6862:
  store i64 4, ptr %t6864
  %r6865 = load i64, ptr %t6864
  %r6866 = call i64 @rt_st(i64 %r6865)
  store i64 %r6866, ptr %t6867
  store i64 0, ptr %t6868
  %r6869 = load i64, ptr %t6867
  %r6870 = load i64, ptr %t6868
  %r6871 = icmp ne i64 %r6869, %r6870
  %r6872 = zext i1 %r6871 to i64
  store i64 %r6872, ptr %t6873
  %r6874 = load i64, ptr %t6873
  store i64 %r6874, ptr %t6875
  %r6876 = load i64, ptr %t6875
  %r6877 = icmp ne i64 %r6876, 0
  br i1 %r6877, label %L6879, label %L6878
L6878:
  store i64 9, ptr %t6880
  %r6881 = load i64, ptr %t6880
  %r6882 = call i64 @rt_st(i64 %r6881)
  store i64 %r6882, ptr %t6883
  store i64 0, ptr %t6884
  %r6885 = load i64, ptr %t6883
  %r6886 = load i64, ptr %t6884
  %r6887 = icmp ne i64 %r6885, %r6886
  %r6888 = zext i1 %r6887 to i64
  store i64 %r6888, ptr %t6889
  %r6890 = load i64, ptr %t6889
  store i64 %r6890, ptr %t6875
  br label %L6879
L6879:
  %r6891 = load i64, ptr %t6875
  store i64 %r6891, ptr %t6892
  %r6893 = load i64, ptr %t6892
  %r6894 = icmp ne i64 %r6893, 0
  br i1 %r6894, label %L6896, label %L6895
L6895:
  store i64 10, ptr %t6897
  %r6898 = load i64, ptr %t6897
  %r6899 = call i64 @rt_st(i64 %r6898)
  store i64 %r6899, ptr %t6900
  store i64 0, ptr %t6901
  %r6902 = load i64, ptr %t6900
  %r6903 = load i64, ptr %t6901
  %r6904 = icmp ne i64 %r6902, %r6903
  %r6905 = zext i1 %r6904 to i64
  store i64 %r6905, ptr %t6906
  %r6907 = load i64, ptr %t6906
  store i64 %r6907, ptr %t6892
  br label %L6896
L6896:
  %r6908 = load i64, ptr %t6892
  %r6909 = icmp ne i64 %r6908, 0
  store i64 zeroinitializer, ptr %t6910
  br i1 %r6909, label %L6911, label %L6913
L6911:
  %r6914 = call i64 @tr_stats_wanted()
  store i64 %r6914, ptr %t6915
  %r6916 = load i64, ptr %t6915
  store i64 %r6916, ptr %t6917
  %r6918 = load i64, ptr %t6917
  store i64 %r6918, ptr %t6919
  store i64 0, ptr %t6920
  %r6921 = load i64, ptr %t6919
  %r6922 = load i64, ptr %t6920
  %r6923 = icmp ne i64 %r6921, %r6922
  %r6924 = zext i1 %r6923 to i64
  store i64 %r6924, ptr %t6925
  %r6926 = load i64, ptr %t6925
  %r6927 = icmp ne i64 %r6926, 0
  store i64 zeroinitializer, ptr %t6928
  br i1 %r6927, label %L6929, label %L6931
L6929:
  %r6932 = call i64 @rt_report_leak()
  store i64 %r6932, ptr %t6933
  store i64 0, ptr %t6928
  br label %L6931
L6931:
  %r6934 = load i64, ptr %t6928
  store i64 %r6934, ptr %t6910
  br label %L6913
L6913:
  %r6935 = call i64 @rt_free_tables()
  store i64 %r6935, ptr %t6936
  store i64 0, ptr %t6937
  %r6938 = load i64, ptr %t6937
  store i64 %r6938, ptr %t6939
  br label %L6940
L6940:
  %r6943 = load i64, ptr %t6939
  store i64 %r6943, ptr %t6944
  store i64 16, ptr %t6945
  %r6946 = load i64, ptr %t6944
  %r6947 = load i64, ptr %t6945
  %r6948 = icmp slt i64 %r6946, %r6947
  %r6949 = zext i1 %r6948 to i64
  store i64 %r6949, ptr %t6950
  %r6951 = load i64, ptr %t6950
  %r6952 = icmp ne i64 %r6951, 0
  br i1 %r6952, label %L6941, label %L6942
L6941:
  %r6953 = load i64, ptr %t6939
  store i64 %r6953, ptr %t6954
  %r6955 = load i64, ptr %t6954
  store i64 0, ptr %t6956
  %r6957 = load i64, ptr %t6956
  %r6958 = call i64 @rt_set_st(i64 %r6955,i64 %r6957)
  store i64 %r6958, ptr %t6959
  store i64 1, ptr %t6960
  %r6961 = load i64, ptr %t6939
  %r6962 = load i64, ptr %t6960
  %r6963 = call i64 @rt_add(i64 %r6961, i64 %r6962)
  store i64 %r6963, ptr %t6964
  %r6965 = load i64, ptr %t6964
  store i64 %r6965, ptr %t6939
  br label %L6940
L6942:
  ret i64 0
}
define i64 @rt_runtime_init() {
entry:
  %t6967 = alloca i64
  %t6969 = alloca i64
  %t6971 = alloca i64
  %t6972 = alloca i64
  %t6977 = alloca i64
  %t6984 = alloca i64
  %t6986 = alloca i64
  %t6989 = alloca i64
  %t6990 = alloca i64
  %t6992 = alloca i64
  %t6995 = alloca i64
  %t6980 = alloca i64
  %r6966 = call i64 @tr_stats_wanted()
  store i64 %r6966, ptr %t6967
  %r6968 = load i64, ptr %t6967
  store i64 %r6968, ptr %t6969
  %r6970 = load i64, ptr %t6969
  store i64 %r6970, ptr %t6971
  store i64 0, ptr %t6972
  %r6973 = load i64, ptr %t6971
  %r6974 = load i64, ptr %t6972
  %r6975 = icmp ne i64 %r6973, %r6974
  %r6976 = zext i1 %r6975 to i64
  store i64 %r6976, ptr %t6977
  %r6978 = load i64, ptr %t6977
  %r6979 = icmp ne i64 %r6978, 0
  store i64 zeroinitializer, ptr %t6980
  br i1 %r6979, label %L6981, label %L6983
L6981:
  store i64 13, ptr %t6984
  %r6985 = load i64, ptr %t6984
  store i64 1, ptr %t6986
  %r6987 = load i64, ptr %t6986
  %r6988 = call i64 @rt_set_st(i64 %r6985,i64 %r6987)
  store i64 %r6988, ptr %t6989
  store i64 3, ptr %t6990
  %r6991 = load i64, ptr %t6990
  store i64 1, ptr %t6992
  %r6993 = load i64, ptr %t6992
  %r6994 = call i64 @rt_set_shared(i64 %r6991,i64 %r6993)
  store i64 %r6994, ptr %t6995
  store i64 0, ptr %t6980
  br label %L6983
L6983:
  call void @tr_at_exit()
  ret i64 0
}
define i64 @rt_set_stats(i64 %a208) {
entry:
  %t6996 = alloca i64
  %t6997 = alloca i64
  %t7000 = alloca i64
  %t7003 = alloca i64
  store i64 %a208, ptr %t6996
  store i64 13, ptr %t6997
  %r6998 = load i64, ptr %t6997
  %r6999 = load i64, ptr %t6996
  store i64 %r6999, ptr %t7000
  %r7001 = load i64, ptr %t7000
  %r7002 = call i64 @rt_set_st(i64 %r6998,i64 %r7001)
  store i64 %r7002, ptr %t7003
  ret i64 0
}
define i64 @rt_runtime_finish() {
entry:
  %t7005 = alloca i64
  %t7006 = alloca i64
  %t7009 = alloca i64
  %t7010 = alloca i64
  %t7015 = alloca i64
  %t7018 = alloca i64
  %t7024 = alloca i64
  %t7025 = alloca i64
  %t7028 = alloca i64
  %t7031 = alloca i64
  %t7033 = alloca i64
  %t7034 = alloca i64
  %t7037 = alloca i64
  %t7040 = alloca i64
  %t7042 = alloca i64
  %t7043 = alloca i64
  %t7046 = alloca i64
  %t7049 = alloca i64
  %t7051 = alloca i64
  %t7052 = alloca i64
  %t7055 = alloca i64
  %t7058 = alloca i64
  %t7060 = alloca i64
  %t7061 = alloca i64
  %t7064 = alloca i64
  %t7067 = alloca i64
  %t7068 = alloca i64
  %t7071 = alloca i64
  %r7004 = call i64 @rt_clear_string_cache()
  store i64 %r7004, ptr %t7005
  store i64 13, ptr %t7006
  %r7007 = load i64, ptr %t7006
  %r7008 = call i64 @rt_st(i64 %r7007)
  store i64 %r7008, ptr %t7009
  store i64 0, ptr %t7010
  %r7011 = load i64, ptr %t7009
  %r7012 = load i64, ptr %t7010
  %r7013 = icmp eq i64 %r7011, %r7012
  %r7014 = zext i1 %r7013 to i64
  store i64 %r7014, ptr %t7015
  %r7016 = load i64, ptr %t7015
  %r7017 = icmp ne i64 %r7016, 0
  store i64 zeroinitializer, ptr %t7018
  br i1 %r7017, label %L7019, label %L7021
L7019:
  ret i64 0
L7022:
  store i64 0, ptr %t7018
  br label %L7021
L7021:
  %r7023 = call i64 @rt_m_stats_a()
  store i64 %r7023, ptr %t7024
  store i64 4, ptr %t7025
  %r7026 = load i64, ptr %t7025
  %r7027 = call i64 @rt_st(i64 %r7026)
  store i64 %r7027, ptr %t7028
  %r7029 = load i64, ptr %t7028
  %r7030 = call i64 @rt_err_int(i64 %r7029)
  store i64 %r7030, ptr %t7031
  %r7032 = call i64 @rt_m_stats_b()
  store i64 %r7032, ptr %t7033
  store i64 9, ptr %t7034
  %r7035 = load i64, ptr %t7034
  %r7036 = call i64 @rt_st(i64 %r7035)
  store i64 %r7036, ptr %t7037
  %r7038 = load i64, ptr %t7037
  %r7039 = call i64 @rt_err_int(i64 %r7038)
  store i64 %r7039, ptr %t7040
  %r7041 = call i64 @rt_m_stats_c()
  store i64 %r7041, ptr %t7042
  store i64 10, ptr %t7043
  %r7044 = load i64, ptr %t7043
  %r7045 = call i64 @rt_st(i64 %r7044)
  store i64 %r7045, ptr %t7046
  %r7047 = load i64, ptr %t7046
  %r7048 = call i64 @rt_err_int(i64 %r7047)
  store i64 %r7048, ptr %t7049
  %r7050 = call i64 @rt_m_stats_d()
  store i64 %r7050, ptr %t7051
  store i64 1, ptr %t7052
  %r7053 = load i64, ptr %t7052
  %r7054 = call i64 @rt_st(i64 %r7053)
  store i64 %r7054, ptr %t7055
  %r7056 = load i64, ptr %t7055
  %r7057 = call i64 @rt_err_int(i64 %r7056)
  store i64 %r7057, ptr %t7058
  %r7059 = call i64 @rt_m_stats_b()
  store i64 %r7059, ptr %t7060
  store i64 6, ptr %t7061
  %r7062 = load i64, ptr %t7061
  %r7063 = call i64 @rt_st(i64 %r7062)
  store i64 %r7063, ptr %t7064
  %r7065 = load i64, ptr %t7064
  %r7066 = call i64 @rt_err_int(i64 %r7065)
  store i64 %r7066, ptr %t7067
  store i64 10, ptr %t7068
  %r7069 = load i64, ptr %t7068
  %r7070 = call i64 @rt_err(i64 %r7069)
  store i64 %r7070, ptr %t7071
  ret i64 0
}
define i64 @rt_m_task_args() {
entry:
  %t7072 = alloca i64
  %t7075 = alloca i64
  %t7076 = alloca i64
  %t7079 = alloca i64
  %t7080 = alloca i64
  %t7083 = alloca i64
  %t7084 = alloca i64
  %t7087 = alloca i64
  %t7088 = alloca i64
  %t7091 = alloca i64
  %t7092 = alloca i64
  %t7095 = alloca i64
  %t7096 = alloca i64
  %t7099 = alloca i64
  %t7100 = alloca i64
  %t7103 = alloca i64
  %t7104 = alloca i64
  %t7107 = alloca i64
  %t7108 = alloca i64
  %t7111 = alloca i64
  %t7112 = alloca i64
  %t7115 = alloca i64
  %t7116 = alloca i64
  %t7119 = alloca i64
  %t7120 = alloca i64
  %t7123 = alloca i64
  %t7124 = alloca i64
  %t7127 = alloca i64
  %t7128 = alloca i64
  %t7131 = alloca i64
  %t7132 = alloca i64
  %t7135 = alloca i64
  %t7136 = alloca i64
  %t7139 = alloca i64
  %t7140 = alloca i64
  %t7143 = alloca i64
  %t7144 = alloca i64
  %t7147 = alloca i64
  %t7148 = alloca i64
  %t7151 = alloca i64
  %t7152 = alloca i64
  %t7155 = alloca i64
  %t7156 = alloca i64
  %t7159 = alloca i64
  %t7160 = alloca i64
  %t7163 = alloca i64
  %t7164 = alloca i64
  %t7167 = alloca i64
  %t7168 = alloca i64
  %t7171 = alloca i64
  %t7172 = alloca i64
  %t7175 = alloca i64
  %t7176 = alloca i64
  %t7179 = alloca i64
  store i64 105, ptr %t7072
  %r7073 = load i64, ptr %t7072
  %r7074 = call i64 @rt_err(i64 %r7073)
  store i64 %r7074, ptr %t7075
  store i64 110, ptr %t7076
  %r7077 = load i64, ptr %t7076
  %r7078 = call i64 @rt_err(i64 %r7077)
  store i64 %r7078, ptr %t7079
  store i64 118, ptr %t7080
  %r7081 = load i64, ptr %t7080
  %r7082 = call i64 @rt_err(i64 %r7081)
  store i64 %r7082, ptr %t7083
  store i64 97, ptr %t7084
  %r7085 = load i64, ptr %t7084
  %r7086 = call i64 @rt_err(i64 %r7085)
  store i64 %r7086, ptr %t7087
  store i64 108, ptr %t7088
  %r7089 = load i64, ptr %t7088
  %r7090 = call i64 @rt_err(i64 %r7089)
  store i64 %r7090, ptr %t7091
  store i64 105, ptr %t7092
  %r7093 = load i64, ptr %t7092
  %r7094 = call i64 @rt_err(i64 %r7093)
  store i64 %r7094, ptr %t7095
  store i64 100, ptr %t7096
  %r7097 = load i64, ptr %t7096
  %r7098 = call i64 @rt_err(i64 %r7097)
  store i64 %r7098, ptr %t7099
  store i64 32, ptr %t7100
  %r7101 = load i64, ptr %t7100
  %r7102 = call i64 @rt_err(i64 %r7101)
  store i64 %r7102, ptr %t7103
  store i64 116, ptr %t7104
  %r7105 = load i64, ptr %t7104
  %r7106 = call i64 @rt_err(i64 %r7105)
  store i64 %r7106, ptr %t7107
  store i64 97, ptr %t7108
  %r7109 = load i64, ptr %t7108
  %r7110 = call i64 @rt_err(i64 %r7109)
  store i64 %r7110, ptr %t7111
  store i64 115, ptr %t7112
  %r7113 = load i64, ptr %t7112
  %r7114 = call i64 @rt_err(i64 %r7113)
  store i64 %r7114, ptr %t7115
  store i64 107, ptr %t7116
  %r7117 = load i64, ptr %t7116
  %r7118 = call i64 @rt_err(i64 %r7117)
  store i64 %r7118, ptr %t7119
  store i64 32, ptr %t7120
  %r7121 = load i64, ptr %t7120
  %r7122 = call i64 @rt_err(i64 %r7121)
  store i64 %r7122, ptr %t7123
  store i64 97, ptr %t7124
  %r7125 = load i64, ptr %t7124
  %r7126 = call i64 @rt_err(i64 %r7125)
  store i64 %r7126, ptr %t7127
  store i64 114, ptr %t7128
  %r7129 = load i64, ptr %t7128
  %r7130 = call i64 @rt_err(i64 %r7129)
  store i64 %r7130, ptr %t7131
  store i64 103, ptr %t7132
  %r7133 = load i64, ptr %t7132
  %r7134 = call i64 @rt_err(i64 %r7133)
  store i64 %r7134, ptr %t7135
  store i64 117, ptr %t7136
  %r7137 = load i64, ptr %t7136
  %r7138 = call i64 @rt_err(i64 %r7137)
  store i64 %r7138, ptr %t7139
  store i64 109, ptr %t7140
  %r7141 = load i64, ptr %t7140
  %r7142 = call i64 @rt_err(i64 %r7141)
  store i64 %r7142, ptr %t7143
  store i64 101, ptr %t7144
  %r7145 = load i64, ptr %t7144
  %r7146 = call i64 @rt_err(i64 %r7145)
  store i64 %r7146, ptr %t7147
  store i64 110, ptr %t7148
  %r7149 = load i64, ptr %t7148
  %r7150 = call i64 @rt_err(i64 %r7149)
  store i64 %r7150, ptr %t7151
  store i64 116, ptr %t7152
  %r7153 = load i64, ptr %t7152
  %r7154 = call i64 @rt_err(i64 %r7153)
  store i64 %r7154, ptr %t7155
  store i64 32, ptr %t7156
  %r7157 = load i64, ptr %t7156
  %r7158 = call i64 @rt_err(i64 %r7157)
  store i64 %r7158, ptr %t7159
  store i64 97, ptr %t7160
  %r7161 = load i64, ptr %t7160
  %r7162 = call i64 @rt_err(i64 %r7161)
  store i64 %r7162, ptr %t7163
  store i64 114, ptr %t7164
  %r7165 = load i64, ptr %t7164
  %r7166 = call i64 @rt_err(i64 %r7165)
  store i64 %r7166, ptr %t7167
  store i64 114, ptr %t7168
  %r7169 = load i64, ptr %t7168
  %r7170 = call i64 @rt_err(i64 %r7169)
  store i64 %r7170, ptr %t7171
  store i64 97, ptr %t7172
  %r7173 = load i64, ptr %t7172
  %r7174 = call i64 @rt_err(i64 %r7173)
  store i64 %r7174, ptr %t7175
  store i64 121, ptr %t7176
  %r7177 = load i64, ptr %t7176
  %r7178 = call i64 @rt_err(i64 %r7177)
  store i64 %r7178, ptr %t7179
  ret i64 0
}
define i64 @rt_m_task_alloc() {
entry:
  %t7180 = alloca i64
  %t7183 = alloca i64
  %t7184 = alloca i64
  %t7187 = alloca i64
  %t7188 = alloca i64
  %t7191 = alloca i64
  %t7192 = alloca i64
  %t7195 = alloca i64
  %t7196 = alloca i64
  %t7199 = alloca i64
  %t7200 = alloca i64
  %t7203 = alloca i64
  %t7204 = alloca i64
  %t7207 = alloca i64
  %t7208 = alloca i64
  %t7211 = alloca i64
  %t7212 = alloca i64
  %t7215 = alloca i64
  %t7216 = alloca i64
  %t7219 = alloca i64
  %t7220 = alloca i64
  %t7223 = alloca i64
  %t7224 = alloca i64
  %t7227 = alloca i64
  %t7228 = alloca i64
  %t7231 = alloca i64
  %t7232 = alloca i64
  %t7235 = alloca i64
  %t7236 = alloca i64
  %t7239 = alloca i64
  %t7240 = alloca i64
  %t7243 = alloca i64
  %t7244 = alloca i64
  %t7247 = alloca i64
  %t7248 = alloca i64
  %t7251 = alloca i64
  %t7252 = alloca i64
  %t7255 = alloca i64
  %t7256 = alloca i64
  %t7259 = alloca i64
  %t7260 = alloca i64
  %t7263 = alloca i64
  %t7264 = alloca i64
  %t7267 = alloca i64
  store i64 116, ptr %t7180
  %r7181 = load i64, ptr %t7180
  %r7182 = call i64 @rt_err(i64 %r7181)
  store i64 %r7182, ptr %t7183
  store i64 97, ptr %t7184
  %r7185 = load i64, ptr %t7184
  %r7186 = call i64 @rt_err(i64 %r7185)
  store i64 %r7186, ptr %t7187
  store i64 115, ptr %t7188
  %r7189 = load i64, ptr %t7188
  %r7190 = call i64 @rt_err(i64 %r7189)
  store i64 %r7190, ptr %t7191
  store i64 107, ptr %t7192
  %r7193 = load i64, ptr %t7192
  %r7194 = call i64 @rt_err(i64 %r7193)
  store i64 %r7194, ptr %t7195
  store i64 32, ptr %t7196
  %r7197 = load i64, ptr %t7196
  %r7198 = call i64 @rt_err(i64 %r7197)
  store i64 %r7198, ptr %t7199
  store i64 97, ptr %t7200
  %r7201 = load i64, ptr %t7200
  %r7202 = call i64 @rt_err(i64 %r7201)
  store i64 %r7202, ptr %t7203
  store i64 108, ptr %t7204
  %r7205 = load i64, ptr %t7204
  %r7206 = call i64 @rt_err(i64 %r7205)
  store i64 %r7206, ptr %t7207
  store i64 108, ptr %t7208
  %r7209 = load i64, ptr %t7208
  %r7210 = call i64 @rt_err(i64 %r7209)
  store i64 %r7210, ptr %t7211
  store i64 111, ptr %t7212
  %r7213 = load i64, ptr %t7212
  %r7214 = call i64 @rt_err(i64 %r7213)
  store i64 %r7214, ptr %t7215
  store i64 99, ptr %t7216
  %r7217 = load i64, ptr %t7216
  %r7218 = call i64 @rt_err(i64 %r7217)
  store i64 %r7218, ptr %t7219
  store i64 97, ptr %t7220
  %r7221 = load i64, ptr %t7220
  %r7222 = call i64 @rt_err(i64 %r7221)
  store i64 %r7222, ptr %t7223
  store i64 116, ptr %t7224
  %r7225 = load i64, ptr %t7224
  %r7226 = call i64 @rt_err(i64 %r7225)
  store i64 %r7226, ptr %t7227
  store i64 105, ptr %t7228
  %r7229 = load i64, ptr %t7228
  %r7230 = call i64 @rt_err(i64 %r7229)
  store i64 %r7230, ptr %t7231
  store i64 111, ptr %t7232
  %r7233 = load i64, ptr %t7232
  %r7234 = call i64 @rt_err(i64 %r7233)
  store i64 %r7234, ptr %t7235
  store i64 110, ptr %t7236
  %r7237 = load i64, ptr %t7236
  %r7238 = call i64 @rt_err(i64 %r7237)
  store i64 %r7238, ptr %t7239
  store i64 32, ptr %t7240
  %r7241 = load i64, ptr %t7240
  %r7242 = call i64 @rt_err(i64 %r7241)
  store i64 %r7242, ptr %t7243
  store i64 102, ptr %t7244
  %r7245 = load i64, ptr %t7244
  %r7246 = call i64 @rt_err(i64 %r7245)
  store i64 %r7246, ptr %t7247
  store i64 97, ptr %t7248
  %r7249 = load i64, ptr %t7248
  %r7250 = call i64 @rt_err(i64 %r7249)
  store i64 %r7250, ptr %t7251
  store i64 105, ptr %t7252
  %r7253 = load i64, ptr %t7252
  %r7254 = call i64 @rt_err(i64 %r7253)
  store i64 %r7254, ptr %t7255
  store i64 108, ptr %t7256
  %r7257 = load i64, ptr %t7256
  %r7258 = call i64 @rt_err(i64 %r7257)
  store i64 %r7258, ptr %t7259
  store i64 101, ptr %t7260
  %r7261 = load i64, ptr %t7260
  %r7262 = call i64 @rt_err(i64 %r7261)
  store i64 %r7262, ptr %t7263
  store i64 100, ptr %t7264
  %r7265 = load i64, ptr %t7264
  %r7266 = call i64 @rt_err(i64 %r7265)
  store i64 %r7266, ptr %t7267
  ret i64 0
}
define i64 @rt_m_task_input() {
entry:
  %t7268 = alloca i64
  %t7271 = alloca i64
  %t7272 = alloca i64
  %t7275 = alloca i64
  %t7276 = alloca i64
  %t7279 = alloca i64
  %t7280 = alloca i64
  %t7283 = alloca i64
  %t7284 = alloca i64
  %t7287 = alloca i64
  %t7288 = alloca i64
  %t7291 = alloca i64
  %t7292 = alloca i64
  %t7295 = alloca i64
  %t7296 = alloca i64
  %t7299 = alloca i64
  %t7300 = alloca i64
  %t7303 = alloca i64
  %t7304 = alloca i64
  %t7307 = alloca i64
  %t7308 = alloca i64
  %t7311 = alloca i64
  %t7312 = alloca i64
  %t7315 = alloca i64
  %t7316 = alloca i64
  %t7319 = alloca i64
  %t7320 = alloca i64
  %t7323 = alloca i64
  %t7324 = alloca i64
  %t7327 = alloca i64
  %t7328 = alloca i64
  %t7331 = alloca i64
  %t7332 = alloca i64
  %t7335 = alloca i64
  %t7336 = alloca i64
  %t7339 = alloca i64
  %t7340 = alloca i64
  %t7343 = alloca i64
  %t7344 = alloca i64
  %t7347 = alloca i64
  %t7348 = alloca i64
  %t7351 = alloca i64
  %t7352 = alloca i64
  %t7355 = alloca i64
  %t7356 = alloca i64
  %t7359 = alloca i64
  %t7360 = alloca i64
  %t7363 = alloca i64
  %t7364 = alloca i64
  %t7367 = alloca i64
  %t7368 = alloca i64
  %t7371 = alloca i64
  %t7372 = alloca i64
  %t7375 = alloca i64
  %t7376 = alloca i64
  %t7379 = alloca i64
  %t7380 = alloca i64
  %t7383 = alloca i64
  %t7384 = alloca i64
  %t7387 = alloca i64
  %t7388 = alloca i64
  %t7391 = alloca i64
  store i64 116, ptr %t7268
  %r7269 = load i64, ptr %t7268
  %r7270 = call i64 @rt_err(i64 %r7269)
  store i64 %r7270, ptr %t7271
  store i64 97, ptr %t7272
  %r7273 = load i64, ptr %t7272
  %r7274 = call i64 @rt_err(i64 %r7273)
  store i64 %r7274, ptr %t7275
  store i64 115, ptr %t7276
  %r7277 = load i64, ptr %t7276
  %r7278 = call i64 @rt_err(i64 %r7277)
  store i64 %r7278, ptr %t7279
  store i64 107, ptr %t7280
  %r7281 = load i64, ptr %t7280
  %r7282 = call i64 @rt_err(i64 %r7281)
  store i64 %r7282, ptr %t7283
  store i64 32, ptr %t7284
  %r7285 = load i64, ptr %t7284
  %r7286 = call i64 @rt_err(i64 %r7285)
  store i64 %r7286, ptr %t7287
  store i64 97, ptr %t7288
  %r7289 = load i64, ptr %t7288
  %r7290 = call i64 @rt_err(i64 %r7289)
  store i64 %r7290, ptr %t7291
  store i64 114, ptr %t7292
  %r7293 = load i64, ptr %t7292
  %r7294 = call i64 @rt_err(i64 %r7293)
  store i64 %r7294, ptr %t7295
  store i64 103, ptr %t7296
  %r7297 = load i64, ptr %t7296
  %r7298 = call i64 @rt_err(i64 %r7297)
  store i64 %r7298, ptr %t7299
  store i64 117, ptr %t7300
  %r7301 = load i64, ptr %t7300
  %r7302 = call i64 @rt_err(i64 %r7301)
  store i64 %r7302, ptr %t7303
  store i64 109, ptr %t7304
  %r7305 = load i64, ptr %t7304
  %r7306 = call i64 @rt_err(i64 %r7305)
  store i64 %r7306, ptr %t7307
  store i64 101, ptr %t7308
  %r7309 = load i64, ptr %t7308
  %r7310 = call i64 @rt_err(i64 %r7309)
  store i64 %r7310, ptr %t7311
  store i64 110, ptr %t7312
  %r7313 = load i64, ptr %t7312
  %r7314 = call i64 @rt_err(i64 %r7313)
  store i64 %r7314, ptr %t7315
  store i64 116, ptr %t7316
  %r7317 = load i64, ptr %t7316
  %r7318 = call i64 @rt_err(i64 %r7317)
  store i64 %r7318, ptr %t7319
  store i64 32, ptr %t7320
  %r7321 = load i64, ptr %t7320
  %r7322 = call i64 @rt_err(i64 %r7321)
  store i64 %r7322, ptr %t7323
  store i64 97, ptr %t7324
  %r7325 = load i64, ptr %t7324
  %r7326 = call i64 @rt_err(i64 %r7325)
  store i64 %r7326, ptr %t7327
  store i64 108, ptr %t7328
  %r7329 = load i64, ptr %t7328
  %r7330 = call i64 @rt_err(i64 %r7329)
  store i64 %r7330, ptr %t7331
  store i64 108, ptr %t7332
  %r7333 = load i64, ptr %t7332
  %r7334 = call i64 @rt_err(i64 %r7333)
  store i64 %r7334, ptr %t7335
  store i64 111, ptr %t7336
  %r7337 = load i64, ptr %t7336
  %r7338 = call i64 @rt_err(i64 %r7337)
  store i64 %r7338, ptr %t7339
  store i64 99, ptr %t7340
  %r7341 = load i64, ptr %t7340
  %r7342 = call i64 @rt_err(i64 %r7341)
  store i64 %r7342, ptr %t7343
  store i64 97, ptr %t7344
  %r7345 = load i64, ptr %t7344
  %r7346 = call i64 @rt_err(i64 %r7345)
  store i64 %r7346, ptr %t7347
  store i64 116, ptr %t7348
  %r7349 = load i64, ptr %t7348
  %r7350 = call i64 @rt_err(i64 %r7349)
  store i64 %r7350, ptr %t7351
  store i64 105, ptr %t7352
  %r7353 = load i64, ptr %t7352
  %r7354 = call i64 @rt_err(i64 %r7353)
  store i64 %r7354, ptr %t7355
  store i64 111, ptr %t7356
  %r7357 = load i64, ptr %t7356
  %r7358 = call i64 @rt_err(i64 %r7357)
  store i64 %r7358, ptr %t7359
  store i64 110, ptr %t7360
  %r7361 = load i64, ptr %t7360
  %r7362 = call i64 @rt_err(i64 %r7361)
  store i64 %r7362, ptr %t7363
  store i64 32, ptr %t7364
  %r7365 = load i64, ptr %t7364
  %r7366 = call i64 @rt_err(i64 %r7365)
  store i64 %r7366, ptr %t7367
  store i64 102, ptr %t7368
  %r7369 = load i64, ptr %t7368
  %r7370 = call i64 @rt_err(i64 %r7369)
  store i64 %r7370, ptr %t7371
  store i64 97, ptr %t7372
  %r7373 = load i64, ptr %t7372
  %r7374 = call i64 @rt_err(i64 %r7373)
  store i64 %r7374, ptr %t7375
  store i64 105, ptr %t7376
  %r7377 = load i64, ptr %t7376
  %r7378 = call i64 @rt_err(i64 %r7377)
  store i64 %r7378, ptr %t7379
  store i64 108, ptr %t7380
  %r7381 = load i64, ptr %t7380
  %r7382 = call i64 @rt_err(i64 %r7381)
  store i64 %r7382, ptr %t7383
  store i64 101, ptr %t7384
  %r7385 = load i64, ptr %t7384
  %r7386 = call i64 @rt_err(i64 %r7385)
  store i64 %r7386, ptr %t7387
  store i64 100, ptr %t7388
  %r7389 = load i64, ptr %t7388
  %r7390 = call i64 @rt_err(i64 %r7389)
  store i64 %r7390, ptr %t7391
  ret i64 0
}
define i64 @rt_m_task_start() {
entry:
  %t7392 = alloca i64
  %t7395 = alloca i64
  %t7396 = alloca i64
  %t7399 = alloca i64
  %t7400 = alloca i64
  %t7403 = alloca i64
  %t7404 = alloca i64
  %t7407 = alloca i64
  %t7408 = alloca i64
  %t7411 = alloca i64
  %t7412 = alloca i64
  %t7415 = alloca i64
  %t7416 = alloca i64
  %t7419 = alloca i64
  %t7420 = alloca i64
  %t7423 = alloca i64
  %t7424 = alloca i64
  %t7427 = alloca i64
  %t7428 = alloca i64
  %t7431 = alloca i64
  %t7432 = alloca i64
  %t7435 = alloca i64
  %t7436 = alloca i64
  %t7439 = alloca i64
  %t7440 = alloca i64
  %t7443 = alloca i64
  %t7444 = alloca i64
  %t7447 = alloca i64
  %t7448 = alloca i64
  %t7451 = alloca i64
  %t7452 = alloca i64
  %t7455 = alloca i64
  %t7456 = alloca i64
  %t7459 = alloca i64
  %t7460 = alloca i64
  %t7463 = alloca i64
  %t7464 = alloca i64
  %t7467 = alloca i64
  %t7468 = alloca i64
  %t7471 = alloca i64
  %t7472 = alloca i64
  %t7475 = alloca i64
  %t7476 = alloca i64
  %t7479 = alloca i64
  store i64 119, ptr %t7392
  %r7393 = load i64, ptr %t7392
  %r7394 = call i64 @rt_err(i64 %r7393)
  store i64 %r7394, ptr %t7395
  store i64 111, ptr %t7396
  %r7397 = load i64, ptr %t7396
  %r7398 = call i64 @rt_err(i64 %r7397)
  store i64 %r7398, ptr %t7399
  store i64 114, ptr %t7400
  %r7401 = load i64, ptr %t7400
  %r7402 = call i64 @rt_err(i64 %r7401)
  store i64 %r7402, ptr %t7403
  store i64 107, ptr %t7404
  %r7405 = load i64, ptr %t7404
  %r7406 = call i64 @rt_err(i64 %r7405)
  store i64 %r7406, ptr %t7407
  store i64 101, ptr %t7408
  %r7409 = load i64, ptr %t7408
  %r7410 = call i64 @rt_err(i64 %r7409)
  store i64 %r7410, ptr %t7411
  store i64 114, ptr %t7412
  %r7413 = load i64, ptr %t7412
  %r7414 = call i64 @rt_err(i64 %r7413)
  store i64 %r7414, ptr %t7415
  store i64 32, ptr %t7416
  %r7417 = load i64, ptr %t7416
  %r7418 = call i64 @rt_err(i64 %r7417)
  store i64 %r7418, ptr %t7419
  store i64 99, ptr %t7420
  %r7421 = load i64, ptr %t7420
  %r7422 = call i64 @rt_err(i64 %r7421)
  store i64 %r7422, ptr %t7423
  store i64 114, ptr %t7424
  %r7425 = load i64, ptr %t7424
  %r7426 = call i64 @rt_err(i64 %r7425)
  store i64 %r7426, ptr %t7427
  store i64 101, ptr %t7428
  %r7429 = load i64, ptr %t7428
  %r7430 = call i64 @rt_err(i64 %r7429)
  store i64 %r7430, ptr %t7431
  store i64 97, ptr %t7432
  %r7433 = load i64, ptr %t7432
  %r7434 = call i64 @rt_err(i64 %r7433)
  store i64 %r7434, ptr %t7435
  store i64 116, ptr %t7436
  %r7437 = load i64, ptr %t7436
  %r7438 = call i64 @rt_err(i64 %r7437)
  store i64 %r7438, ptr %t7439
  store i64 105, ptr %t7440
  %r7441 = load i64, ptr %t7440
  %r7442 = call i64 @rt_err(i64 %r7441)
  store i64 %r7442, ptr %t7443
  store i64 111, ptr %t7444
  %r7445 = load i64, ptr %t7444
  %r7446 = call i64 @rt_err(i64 %r7445)
  store i64 %r7446, ptr %t7447
  store i64 110, ptr %t7448
  %r7449 = load i64, ptr %t7448
  %r7450 = call i64 @rt_err(i64 %r7449)
  store i64 %r7450, ptr %t7451
  store i64 32, ptr %t7452
  %r7453 = load i64, ptr %t7452
  %r7454 = call i64 @rt_err(i64 %r7453)
  store i64 %r7454, ptr %t7455
  store i64 102, ptr %t7456
  %r7457 = load i64, ptr %t7456
  %r7458 = call i64 @rt_err(i64 %r7457)
  store i64 %r7458, ptr %t7459
  store i64 97, ptr %t7460
  %r7461 = load i64, ptr %t7460
  %r7462 = call i64 @rt_err(i64 %r7461)
  store i64 %r7462, ptr %t7463
  store i64 105, ptr %t7464
  %r7465 = load i64, ptr %t7464
  %r7466 = call i64 @rt_err(i64 %r7465)
  store i64 %r7466, ptr %t7467
  store i64 108, ptr %t7468
  %r7469 = load i64, ptr %t7468
  %r7470 = call i64 @rt_err(i64 %r7469)
  store i64 %r7470, ptr %t7471
  store i64 101, ptr %t7472
  %r7473 = load i64, ptr %t7472
  %r7474 = call i64 @rt_err(i64 %r7473)
  store i64 %r7474, ptr %t7475
  store i64 100, ptr %t7476
  %r7477 = load i64, ptr %t7476
  %r7478 = call i64 @rt_err(i64 %r7477)
  store i64 %r7478, ptr %t7479
  ret i64 0
}
define i64 @rt_m_task_join() {
entry:
  %t7480 = alloca i64
  %t7483 = alloca i64
  %t7484 = alloca i64
  %t7487 = alloca i64
  %t7488 = alloca i64
  %t7491 = alloca i64
  %t7492 = alloca i64
  %t7495 = alloca i64
  %t7496 = alloca i64
  %t7499 = alloca i64
  %t7500 = alloca i64
  %t7503 = alloca i64
  %t7504 = alloca i64
  %t7507 = alloca i64
  %t7508 = alloca i64
  %t7511 = alloca i64
  %t7512 = alloca i64
  %t7515 = alloca i64
  %t7516 = alloca i64
  %t7519 = alloca i64
  %t7520 = alloca i64
  %t7523 = alloca i64
  store i64 106, ptr %t7480
  %r7481 = load i64, ptr %t7480
  %r7482 = call i64 @rt_err(i64 %r7481)
  store i64 %r7482, ptr %t7483
  store i64 111, ptr %t7484
  %r7485 = load i64, ptr %t7484
  %r7486 = call i64 @rt_err(i64 %r7485)
  store i64 %r7486, ptr %t7487
  store i64 105, ptr %t7488
  %r7489 = load i64, ptr %t7488
  %r7490 = call i64 @rt_err(i64 %r7489)
  store i64 %r7490, ptr %t7491
  store i64 110, ptr %t7492
  %r7493 = load i64, ptr %t7492
  %r7494 = call i64 @rt_err(i64 %r7493)
  store i64 %r7494, ptr %t7495
  store i64 32, ptr %t7496
  %r7497 = load i64, ptr %t7496
  %r7498 = call i64 @rt_err(i64 %r7497)
  store i64 %r7498, ptr %t7499
  store i64 102, ptr %t7500
  %r7501 = load i64, ptr %t7500
  %r7502 = call i64 @rt_err(i64 %r7501)
  store i64 %r7502, ptr %t7503
  store i64 97, ptr %t7504
  %r7505 = load i64, ptr %t7504
  %r7506 = call i64 @rt_err(i64 %r7505)
  store i64 %r7506, ptr %t7507
  store i64 105, ptr %t7508
  %r7509 = load i64, ptr %t7508
  %r7510 = call i64 @rt_err(i64 %r7509)
  store i64 %r7510, ptr %t7511
  store i64 108, ptr %t7512
  %r7513 = load i64, ptr %t7512
  %r7514 = call i64 @rt_err(i64 %r7513)
  store i64 %r7514, ptr %t7515
  store i64 101, ptr %t7516
  %r7517 = load i64, ptr %t7516
  %r7518 = call i64 @rt_err(i64 %r7517)
  store i64 %r7518, ptr %t7519
  store i64 100, ptr %t7520
  %r7521 = load i64, ptr %t7520
  %r7522 = call i64 @rt_err(i64 %r7521)
  store i64 %r7522, ptr %t7523
  ret i64 0
}
define i64 @rt_m_sig_alloc() {
entry:
  %t7524 = alloca i64
  %t7527 = alloca i64
  %t7528 = alloca i64
  %t7531 = alloca i64
  %t7532 = alloca i64
  %t7535 = alloca i64
  %t7536 = alloca i64
  %t7539 = alloca i64
  %t7540 = alloca i64
  %t7543 = alloca i64
  %t7544 = alloca i64
  %t7547 = alloca i64
  %t7548 = alloca i64
  %t7551 = alloca i64
  %t7552 = alloca i64
  %t7555 = alloca i64
  %t7556 = alloca i64
  %t7559 = alloca i64
  %t7560 = alloca i64
  %t7563 = alloca i64
  %t7564 = alloca i64
  %t7567 = alloca i64
  %t7568 = alloca i64
  %t7571 = alloca i64
  %t7572 = alloca i64
  %t7575 = alloca i64
  %t7576 = alloca i64
  %t7579 = alloca i64
  %t7580 = alloca i64
  %t7583 = alloca i64
  %t7584 = alloca i64
  %t7587 = alloca i64
  %t7588 = alloca i64
  %t7591 = alloca i64
  %t7592 = alloca i64
  %t7595 = alloca i64
  %t7596 = alloca i64
  %t7599 = alloca i64
  %t7600 = alloca i64
  %t7603 = alloca i64
  %t7604 = alloca i64
  %t7607 = alloca i64
  %t7608 = alloca i64
  %t7611 = alloca i64
  %t7612 = alloca i64
  %t7615 = alloca i64
  %t7616 = alloca i64
  %t7619 = alloca i64
  store i64 115, ptr %t7524
  %r7525 = load i64, ptr %t7524
  %r7526 = call i64 @rt_err(i64 %r7525)
  store i64 %r7526, ptr %t7527
  store i64 105, ptr %t7528
  %r7529 = load i64, ptr %t7528
  %r7530 = call i64 @rt_err(i64 %r7529)
  store i64 %r7530, ptr %t7531
  store i64 103, ptr %t7532
  %r7533 = load i64, ptr %t7532
  %r7534 = call i64 @rt_err(i64 %r7533)
  store i64 %r7534, ptr %t7535
  store i64 110, ptr %t7536
  %r7537 = load i64, ptr %t7536
  %r7538 = call i64 @rt_err(i64 %r7537)
  store i64 %r7538, ptr %t7539
  store i64 97, ptr %t7540
  %r7541 = load i64, ptr %t7540
  %r7542 = call i64 @rt_err(i64 %r7541)
  store i64 %r7542, ptr %t7543
  store i64 108, ptr %t7544
  %r7545 = load i64, ptr %t7544
  %r7546 = call i64 @rt_err(i64 %r7545)
  store i64 %r7546, ptr %t7547
  store i64 32, ptr %t7548
  %r7549 = load i64, ptr %t7548
  %r7550 = call i64 @rt_err(i64 %r7549)
  store i64 %r7550, ptr %t7551
  store i64 97, ptr %t7552
  %r7553 = load i64, ptr %t7552
  %r7554 = call i64 @rt_err(i64 %r7553)
  store i64 %r7554, ptr %t7555
  store i64 108, ptr %t7556
  %r7557 = load i64, ptr %t7556
  %r7558 = call i64 @rt_err(i64 %r7557)
  store i64 %r7558, ptr %t7559
  store i64 108, ptr %t7560
  %r7561 = load i64, ptr %t7560
  %r7562 = call i64 @rt_err(i64 %r7561)
  store i64 %r7562, ptr %t7563
  store i64 111, ptr %t7564
  %r7565 = load i64, ptr %t7564
  %r7566 = call i64 @rt_err(i64 %r7565)
  store i64 %r7566, ptr %t7567
  store i64 99, ptr %t7568
  %r7569 = load i64, ptr %t7568
  %r7570 = call i64 @rt_err(i64 %r7569)
  store i64 %r7570, ptr %t7571
  store i64 97, ptr %t7572
  %r7573 = load i64, ptr %t7572
  %r7574 = call i64 @rt_err(i64 %r7573)
  store i64 %r7574, ptr %t7575
  store i64 116, ptr %t7576
  %r7577 = load i64, ptr %t7576
  %r7578 = call i64 @rt_err(i64 %r7577)
  store i64 %r7578, ptr %t7579
  store i64 105, ptr %t7580
  %r7581 = load i64, ptr %t7580
  %r7582 = call i64 @rt_err(i64 %r7581)
  store i64 %r7582, ptr %t7583
  store i64 111, ptr %t7584
  %r7585 = load i64, ptr %t7584
  %r7586 = call i64 @rt_err(i64 %r7585)
  store i64 %r7586, ptr %t7587
  store i64 110, ptr %t7588
  %r7589 = load i64, ptr %t7588
  %r7590 = call i64 @rt_err(i64 %r7589)
  store i64 %r7590, ptr %t7591
  store i64 32, ptr %t7592
  %r7593 = load i64, ptr %t7592
  %r7594 = call i64 @rt_err(i64 %r7593)
  store i64 %r7594, ptr %t7595
  store i64 102, ptr %t7596
  %r7597 = load i64, ptr %t7596
  %r7598 = call i64 @rt_err(i64 %r7597)
  store i64 %r7598, ptr %t7599
  store i64 97, ptr %t7600
  %r7601 = load i64, ptr %t7600
  %r7602 = call i64 @rt_err(i64 %r7601)
  store i64 %r7602, ptr %t7603
  store i64 105, ptr %t7604
  %r7605 = load i64, ptr %t7604
  %r7606 = call i64 @rt_err(i64 %r7605)
  store i64 %r7606, ptr %t7607
  store i64 108, ptr %t7608
  %r7609 = load i64, ptr %t7608
  %r7610 = call i64 @rt_err(i64 %r7609)
  store i64 %r7610, ptr %t7611
  store i64 101, ptr %t7612
  %r7613 = load i64, ptr %t7612
  %r7614 = call i64 @rt_err(i64 %r7613)
  store i64 %r7614, ptr %t7615
  store i64 100, ptr %t7616
  %r7617 = load i64, ptr %t7616
  %r7618 = call i64 @rt_err(i64 %r7617)
  store i64 %r7618, ptr %t7619
  ret i64 0
}
define i64 @rt_m_sig_wait() {
entry:
  %t7620 = alloca i64
  %t7623 = alloca i64
  %t7624 = alloca i64
  %t7627 = alloca i64
  %t7628 = alloca i64
  %t7631 = alloca i64
  %t7632 = alloca i64
  %t7635 = alloca i64
  %t7636 = alloca i64
  %t7639 = alloca i64
  %t7640 = alloca i64
  %t7643 = alloca i64
  %t7644 = alloca i64
  %t7647 = alloca i64
  %t7648 = alloca i64
  %t7651 = alloca i64
  %t7652 = alloca i64
  %t7655 = alloca i64
  %t7656 = alloca i64
  %t7659 = alloca i64
  %t7660 = alloca i64
  %t7663 = alloca i64
  %t7664 = alloca i64
  %t7667 = alloca i64
  %t7668 = alloca i64
  %t7671 = alloca i64
  %t7672 = alloca i64
  %t7675 = alloca i64
  %t7676 = alloca i64
  %t7679 = alloca i64
  %t7680 = alloca i64
  %t7683 = alloca i64
  %t7684 = alloca i64
  %t7687 = alloca i64
  %t7688 = alloca i64
  %t7691 = alloca i64
  store i64 115, ptr %t7620
  %r7621 = load i64, ptr %t7620
  %r7622 = call i64 @rt_err(i64 %r7621)
  store i64 %r7622, ptr %t7623
  store i64 105, ptr %t7624
  %r7625 = load i64, ptr %t7624
  %r7626 = call i64 @rt_err(i64 %r7625)
  store i64 %r7626, ptr %t7627
  store i64 103, ptr %t7628
  %r7629 = load i64, ptr %t7628
  %r7630 = call i64 @rt_err(i64 %r7629)
  store i64 %r7630, ptr %t7631
  store i64 110, ptr %t7632
  %r7633 = load i64, ptr %t7632
  %r7634 = call i64 @rt_err(i64 %r7633)
  store i64 %r7634, ptr %t7635
  store i64 97, ptr %t7636
  %r7637 = load i64, ptr %t7636
  %r7638 = call i64 @rt_err(i64 %r7637)
  store i64 %r7638, ptr %t7639
  store i64 108, ptr %t7640
  %r7641 = load i64, ptr %t7640
  %r7642 = call i64 @rt_err(i64 %r7641)
  store i64 %r7642, ptr %t7643
  store i64 32, ptr %t7644
  %r7645 = load i64, ptr %t7644
  %r7646 = call i64 @rt_err(i64 %r7645)
  store i64 %r7646, ptr %t7647
  store i64 119, ptr %t7648
  %r7649 = load i64, ptr %t7648
  %r7650 = call i64 @rt_err(i64 %r7649)
  store i64 %r7650, ptr %t7651
  store i64 97, ptr %t7652
  %r7653 = load i64, ptr %t7652
  %r7654 = call i64 @rt_err(i64 %r7653)
  store i64 %r7654, ptr %t7655
  store i64 105, ptr %t7656
  %r7657 = load i64, ptr %t7656
  %r7658 = call i64 @rt_err(i64 %r7657)
  store i64 %r7658, ptr %t7659
  store i64 116, ptr %t7660
  %r7661 = load i64, ptr %t7660
  %r7662 = call i64 @rt_err(i64 %r7661)
  store i64 %r7662, ptr %t7663
  store i64 32, ptr %t7664
  %r7665 = load i64, ptr %t7664
  %r7666 = call i64 @rt_err(i64 %r7665)
  store i64 %r7666, ptr %t7667
  store i64 102, ptr %t7668
  %r7669 = load i64, ptr %t7668
  %r7670 = call i64 @rt_err(i64 %r7669)
  store i64 %r7670, ptr %t7671
  store i64 97, ptr %t7672
  %r7673 = load i64, ptr %t7672
  %r7674 = call i64 @rt_err(i64 %r7673)
  store i64 %r7674, ptr %t7675
  store i64 105, ptr %t7676
  %r7677 = load i64, ptr %t7676
  %r7678 = call i64 @rt_err(i64 %r7677)
  store i64 %r7678, ptr %t7679
  store i64 108, ptr %t7680
  %r7681 = load i64, ptr %t7680
  %r7682 = call i64 @rt_err(i64 %r7681)
  store i64 %r7682, ptr %t7683
  store i64 101, ptr %t7684
  %r7685 = load i64, ptr %t7684
  %r7686 = call i64 @rt_err(i64 %r7685)
  store i64 %r7686, ptr %t7687
  store i64 100, ptr %t7688
  %r7689 = load i64, ptr %t7688
  %r7690 = call i64 @rt_err(i64 %r7689)
  store i64 %r7690, ptr %t7691
  ret i64 0
}
define i64 @rt_m_task_leak() {
entry:
  %t7692 = alloca i64
  %t7695 = alloca i64
  %t7696 = alloca i64
  %t7699 = alloca i64
  %t7700 = alloca i64
  %t7703 = alloca i64
  %t7704 = alloca i64
  %t7707 = alloca i64
  %t7708 = alloca i64
  %t7711 = alloca i64
  %t7712 = alloca i64
  %t7715 = alloca i64
  %t7716 = alloca i64
  %t7719 = alloca i64
  %t7720 = alloca i64
  %t7723 = alloca i64
  %t7724 = alloca i64
  %t7727 = alloca i64
  %t7728 = alloca i64
  %t7731 = alloca i64
  %t7732 = alloca i64
  %t7735 = alloca i64
  %t7736 = alloca i64
  %t7739 = alloca i64
  %t7740 = alloca i64
  %t7743 = alloca i64
  %t7744 = alloca i64
  %t7747 = alloca i64
  %t7748 = alloca i64
  %t7751 = alloca i64
  %t7752 = alloca i64
  %t7755 = alloca i64
  %t7756 = alloca i64
  %t7759 = alloca i64
  %t7760 = alloca i64
  %t7763 = alloca i64
  %t7764 = alloca i64
  %t7767 = alloca i64
  %t7768 = alloca i64
  %t7771 = alloca i64
  %t7772 = alloca i64
  %t7775 = alloca i64
  %t7776 = alloca i64
  %t7779 = alloca i64
  %t7780 = alloca i64
  %t7783 = alloca i64
  %t7784 = alloca i64
  %t7787 = alloca i64
  %t7788 = alloca i64
  %t7791 = alloca i64
  %t7792 = alloca i64
  %t7795 = alloca i64
  %t7796 = alloca i64
  %t7799 = alloca i64
  %t7800 = alloca i64
  %t7803 = alloca i64
  %t7804 = alloca i64
  %t7807 = alloca i64
  %t7808 = alloca i64
  %t7811 = alloca i64
  %t7812 = alloca i64
  %t7815 = alloca i64
  store i64 116, ptr %t7692
  %r7693 = load i64, ptr %t7692
  %r7694 = call i64 @rt_err(i64 %r7693)
  store i64 %r7694, ptr %t7695
  store i64 114, ptr %t7696
  %r7697 = load i64, ptr %t7696
  %r7698 = call i64 @rt_err(i64 %r7697)
  store i64 %r7698, ptr %t7699
  store i64 97, ptr %t7700
  %r7701 = load i64, ptr %t7700
  %r7702 = call i64 @rt_err(i64 %r7701)
  store i64 %r7702, ptr %t7703
  store i64 105, ptr %t7704
  %r7705 = load i64, ptr %t7704
  %r7706 = call i64 @rt_err(i64 %r7705)
  store i64 %r7706, ptr %t7707
  store i64 110, ptr %t7708
  %r7709 = load i64, ptr %t7708
  %r7710 = call i64 @rt_err(i64 %r7709)
  store i64 %r7710, ptr %t7711
  store i64 45, ptr %t7712
  %r7713 = load i64, ptr %t7712
  %r7714 = call i64 @rt_err(i64 %r7713)
  store i64 %r7714, ptr %t7715
  store i64 115, ptr %t7716
  %r7717 = load i64, ptr %t7716
  %r7718 = call i64 @rt_err(i64 %r7717)
  store i64 %r7718, ptr %t7719
  store i64 116, ptr %t7720
  %r7721 = load i64, ptr %t7720
  %r7722 = call i64 @rt_err(i64 %r7721)
  store i64 %r7722, ptr %t7723
  store i64 97, ptr %t7724
  %r7725 = load i64, ptr %t7724
  %r7726 = call i64 @rt_err(i64 %r7725)
  store i64 %r7726, ptr %t7727
  store i64 116, ptr %t7728
  %r7729 = load i64, ptr %t7728
  %r7730 = call i64 @rt_err(i64 %r7729)
  store i64 %r7730, ptr %t7731
  store i64 115, ptr %t7732
  %r7733 = load i64, ptr %t7732
  %r7734 = call i64 @rt_err(i64 %r7733)
  store i64 %r7734, ptr %t7735
  store i64 58, ptr %t7736
  %r7737 = load i64, ptr %t7736
  %r7738 = call i64 @rt_err(i64 %r7737)
  store i64 %r7738, ptr %t7739
  store i64 32, ptr %t7740
  %r7741 = load i64, ptr %t7740
  %r7742 = call i64 @rt_err(i64 %r7741)
  store i64 %r7742, ptr %t7743
  store i64 116, ptr %t7744
  %r7745 = load i64, ptr %t7744
  %r7746 = call i64 @rt_err(i64 %r7745)
  store i64 %r7746, ptr %t7747
  store i64 97, ptr %t7748
  %r7749 = load i64, ptr %t7748
  %r7750 = call i64 @rt_err(i64 %r7749)
  store i64 %r7750, ptr %t7751
  store i64 115, ptr %t7752
  %r7753 = load i64, ptr %t7752
  %r7754 = call i64 @rt_err(i64 %r7753)
  store i64 %r7754, ptr %t7755
  store i64 107, ptr %t7756
  %r7757 = load i64, ptr %t7756
  %r7758 = call i64 @rt_err(i64 %r7757)
  store i64 %r7758, ptr %t7759
  store i64 32, ptr %t7760
  %r7761 = load i64, ptr %t7760
  %r7762 = call i64 @rt_err(i64 %r7761)
  store i64 %r7762, ptr %t7763
  store i64 108, ptr %t7764
  %r7765 = load i64, ptr %t7764
  %r7766 = call i64 @rt_err(i64 %r7765)
  store i64 %r7766, ptr %t7767
  store i64 101, ptr %t7768
  %r7769 = load i64, ptr %t7768
  %r7770 = call i64 @rt_err(i64 %r7769)
  store i64 %r7770, ptr %t7771
  store i64 97, ptr %t7772
  %r7773 = load i64, ptr %t7772
  %r7774 = call i64 @rt_err(i64 %r7773)
  store i64 %r7774, ptr %t7775
  store i64 107, ptr %t7776
  %r7777 = load i64, ptr %t7776
  %r7778 = call i64 @rt_err(i64 %r7777)
  store i64 %r7778, ptr %t7779
  store i64 32, ptr %t7780
  %r7781 = load i64, ptr %t7780
  %r7782 = call i64 @rt_err(i64 %r7781)
  store i64 %r7782, ptr %t7783
  store i64 115, ptr %t7784
  %r7785 = load i64, ptr %t7784
  %r7786 = call i64 @rt_err(i64 %r7785)
  store i64 %r7786, ptr %t7787
  store i64 116, ptr %t7788
  %r7789 = load i64, ptr %t7788
  %r7790 = call i64 @rt_err(i64 %r7789)
  store i64 %r7790, ptr %t7791
  store i64 114, ptr %t7792
  %r7793 = load i64, ptr %t7792
  %r7794 = call i64 @rt_err(i64 %r7793)
  store i64 %r7794, ptr %t7795
  store i64 105, ptr %t7796
  %r7797 = load i64, ptr %t7796
  %r7798 = call i64 @rt_err(i64 %r7797)
  store i64 %r7798, ptr %t7799
  store i64 110, ptr %t7800
  %r7801 = load i64, ptr %t7800
  %r7802 = call i64 @rt_err(i64 %r7801)
  store i64 %r7802, ptr %t7803
  store i64 103, ptr %t7804
  %r7805 = load i64, ptr %t7804
  %r7806 = call i64 @rt_err(i64 %r7805)
  store i64 %r7806, ptr %t7807
  store i64 115, ptr %t7808
  %r7809 = load i64, ptr %t7808
  %r7810 = call i64 @rt_err(i64 %r7809)
  store i64 %r7810, ptr %t7811
  store i64 61, ptr %t7812
  %r7813 = load i64, ptr %t7812
  %r7814 = call i64 @rt_err(i64 %r7813)
  store i64 %r7814, ptr %t7815
  ret i64 0
}
define i64 @rt_task_fail() {
entry:
  %t7817 = alloca i64
  %r7816 = call i64 @rt_die()
  store i64 %r7816, ptr %t7817
  %r7818 = load i64, ptr %t7817
  ret i64 %r7818
}
define i64 @rt_shared(i64 %a209) {
entry:
  %t7819 = alloca i64
  %t7821 = alloca i64
  %t7823 = alloca i64
  %t7825 = alloca i64
  %t7828 = alloca i64
  %t7831 = alloca i64
  %t7834 = alloca i64
  store i64 %a209, ptr %t7819
  %r7820 = call i64 @tr_shared()
  store i64 %r7820, ptr %t7821
  %r7822 = load i64, ptr %t7821
  store i64 %r7822, ptr %t7823
  %r7824 = load i64, ptr %t7823
  store i64 %r7824, ptr %t7825
  %r7826 = load i64, ptr %t7825
  %r7827 = load i64, ptr %t7819
  store i64 %r7827, ptr %t7828
  %r7829 = load i64, ptr %t7828
  %r7830 = call i64 @rt_at(i64 %r7826,i64 %r7829)
  store i64 %r7830, ptr %t7831
  %r7832 = load i64, ptr %t7831
  %r7833 = call i64 @rt_peek(i64 %r7832)
  store i64 %r7833, ptr %t7834
  %r7835 = load i64, ptr %t7834
  ret i64 %r7835
}
define i64 @rt_set_shared(i64 %a210,i64 %a211) {
entry:
  %t7836 = alloca i64
  %t7837 = alloca i64
  %t7839 = alloca i64
  %t7841 = alloca i64
  %t7843 = alloca i64
  %t7846 = alloca i64
  %t7849 = alloca i64
  %t7852 = alloca i64
  %t7855 = alloca i64
  store i64 %a210, ptr %t7836
  store i64 %a211, ptr %t7837
  %r7838 = call i64 @tr_shared()
  store i64 %r7838, ptr %t7839
  %r7840 = load i64, ptr %t7839
  store i64 %r7840, ptr %t7841
  %r7842 = load i64, ptr %t7841
  store i64 %r7842, ptr %t7843
  %r7844 = load i64, ptr %t7843
  %r7845 = load i64, ptr %t7836
  store i64 %r7845, ptr %t7846
  %r7847 = load i64, ptr %t7846
  %r7848 = call i64 @rt_at(i64 %r7844,i64 %r7847)
  store i64 %r7848, ptr %t7849
  %r7850 = load i64, ptr %t7849
  %r7851 = load i64, ptr %t7837
  store i64 %r7851, ptr %t7852
  %r7853 = load i64, ptr %t7852
  %r7854 = call i64 @rt_poke(i64 %r7850,i64 %r7853)
  store i64 %r7854, ptr %t7855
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
  %t7856 = alloca i64
  %t7859 = alloca i64
  %t7860 = alloca i64
  %t7865 = alloca i64
  %t7872 = alloca i64
  %t7874 = alloca i64
  %t7877 = alloca i64
  %t7868 = alloca i64
  store i64 2, ptr %t7856
  %r7857 = load i64, ptr %t7856
  %r7858 = call i64 @rt_shared(i64 %r7857)
  store i64 %r7858, ptr %t7859
  store i64 0, ptr %t7860
  %r7861 = load i64, ptr %t7859
  %r7862 = load i64, ptr %t7860
  %r7863 = icmp eq i64 %r7861, %r7862
  %r7864 = zext i1 %r7863 to i64
  store i64 %r7864, ptr %t7865
  %r7866 = load i64, ptr %t7865
  %r7867 = icmp ne i64 %r7866, 0
  store i64 zeroinitializer, ptr %t7868
  br i1 %r7867, label %L7869, label %L7871
L7869:
  call void @tr_sync_init()
  store i64 2, ptr %t7872
  %r7873 = load i64, ptr %t7872
  store i64 1, ptr %t7874
  %r7875 = load i64, ptr %t7874
  %r7876 = call i64 @rt_set_shared(i64 %r7873,i64 %r7875)
  store i64 %r7876, ptr %t7877
  store i64 0, ptr %t7868
  br label %L7871
L7871:
  %r7878 = load i64, ptr %t7868
  ret i64 %r7878
}
define i64 @rt_task_spawn(i64 %a212,i64 %a213,i64 %a214) {
entry:
  %t7879 = alloca i64
  %t7880 = alloca i64
  %t7881 = alloca i64
  %t7883 = alloca i64
  %t7884 = alloca i64
  %t7889 = alloca i64
  %t7891 = alloca i64
  %t7897 = alloca i64
  %t7898 = alloca i64
  %t7903 = alloca i64
  %t7906 = alloca i64
  %t7912 = alloca i64
  %t7913 = alloca i64
  %t7918 = alloca i64
  %t7920 = alloca i64
  %t7926 = alloca i64
  %t7927 = alloca i64
  %t7932 = alloca i64
  %t7942 = alloca i64
  %t7944 = alloca i64
  %t7946 = alloca i64
  %t7937 = alloca i64
  %t7950 = alloca i64
  %t7951 = alloca i64
  %t7955 = alloca i64
  %t7957 = alloca i64
  %t7959 = alloca i64
  %t7960 = alloca i64
  %t7965 = alloca i64
  %t7973 = alloca i64
  %t7975 = alloca i64
  %t7977 = alloca i64
  %t7968 = alloca i64
  %t7981 = alloca i64
  %t7983 = alloca i64
  %t7986 = alloca i64
  %t7988 = alloca i64
  %t7989 = alloca i64
  %t7993 = alloca i64
  %t7995 = alloca i64
  %t7998 = alloca i64
  %t8000 = alloca i64
  %t8001 = alloca i64
  %t8005 = alloca i64
  %t8007 = alloca i64
  %t8010 = alloca i64
  %t8012 = alloca i64
  %t8013 = alloca i64
  %t8017 = alloca i64
  %t8019 = alloca i64
  %t8022 = alloca i64
  %t8024 = alloca i64
  %t8025 = alloca i64
  %t8029 = alloca i64
  %t8032 = alloca i64
  %t8035 = alloca i64
  %t8037 = alloca i64
  %t8038 = alloca i64
  %t8043 = alloca i64
  %t8051 = alloca i64
  %t8052 = alloca i64
  %t8056 = alloca i64
  %t8060 = alloca i64
  %t8062 = alloca i64
  %t8064 = alloca i64
  %t8065 = alloca i64
  %t8070 = alloca i64
  %t8078 = alloca i64
  %t8080 = alloca i64
  %t8082 = alloca i64
  %t8073 = alloca i64
  %t8086 = alloca i64
  %t8089 = alloca i64
  %t8092 = alloca i64
  %t8093 = alloca i64
  %t8097 = alloca i64
  %t8103 = alloca i64
  %t8105 = alloca i64
  %t8106 = alloca i64
  %t8110 = alloca i64
  %t8113 = alloca i64
  %t8116 = alloca i64
  %t8046 = alloca i64
  %t8118 = alloca i64
  %t8121 = alloca i64
  %t8126 = alloca i64
  %t8128 = alloca i64
  %t8130 = alloca i64
  %t8131 = alloca i64
  %t8136 = alloca i64
  %t8144 = alloca i64
  %t8146 = alloca i64
  %t8148 = alloca i64
  %t8139 = alloca i64
  %t8152 = alloca i64
  %t8155 = alloca i64
  %t8158 = alloca i64
  %t8160 = alloca i64
  store i64 %a212, ptr %t7879
  store i64 %a213, ptr %t7880
  store i64 %a214, ptr %t7881
  %r7882 = load i64, ptr %t7881
  store i64 %r7882, ptr %t7883
  store i64 0, ptr %t7884
  %r7885 = load i64, ptr %t7883
  %r7886 = load i64, ptr %t7884
  %r7887 = icmp slt i64 %r7885, %r7886
  %r7888 = zext i1 %r7887 to i64
  store i64 %r7888, ptr %t7889
  %r7890 = load i64, ptr %t7889
  store i64 %r7890, ptr %t7891
  %r7892 = load i64, ptr %t7891
  %r7893 = icmp ne i64 %r7892, 0
  br i1 %r7893, label %L7895, label %L7894
L7894:
  %r7896 = load i64, ptr %t7881
  store i64 %r7896, ptr %t7897
  store i64 64, ptr %t7898
  %r7899 = load i64, ptr %t7897
  %r7900 = load i64, ptr %t7898
  %r7901 = icmp sgt i64 %r7899, %r7900
  %r7902 = zext i1 %r7901 to i64
  store i64 %r7902, ptr %t7903
  %r7904 = load i64, ptr %t7903
  store i64 %r7904, ptr %t7891
  br label %L7895
L7895:
  %r7905 = load i64, ptr %t7891
  store i64 %r7905, ptr %t7906
  %r7907 = load i64, ptr %t7906
  %r7908 = icmp ne i64 %r7907, 0
  br i1 %r7908, label %L7910, label %L7909
L7909:
  %r7911 = load i64, ptr %t7881
  store i64 %r7911, ptr %t7912
  store i64 0, ptr %t7913
  %r7914 = load i64, ptr %t7912
  %r7915 = load i64, ptr %t7913
  %r7916 = icmp sgt i64 %r7914, %r7915
  %r7917 = zext i1 %r7916 to i64
  store i64 %r7917, ptr %t7918
  %r7919 = load i64, ptr %t7918
  store i64 %r7919, ptr %t7920
  %r7921 = load i64, ptr %t7920
  %r7922 = icmp ne i64 %r7921, 0
  br i1 %r7922, label %L7923, label %L7924
L7923:
  %r7925 = load i64, ptr %t7880
  store i64 %r7925, ptr %t7926
  store i64 0, ptr %t7927
  %r7928 = load i64, ptr %t7926
  %r7929 = load i64, ptr %t7927
  %r7930 = icmp eq i64 %r7928, %r7929
  %r7931 = zext i1 %r7930 to i64
  store i64 %r7931, ptr %t7932
  %r7933 = load i64, ptr %t7932
  store i64 %r7933, ptr %t7920
  br label %L7924
L7924:
  %r7934 = load i64, ptr %t7920
  store i64 %r7934, ptr %t7906
  br label %L7910
L7910:
  %r7935 = load i64, ptr %t7906
  %r7936 = icmp ne i64 %r7935, 0
  store i64 zeroinitializer, ptr %t7937
  br i1 %r7936, label %L7938, label %L7940
L7938:
  %r7941 = call i64 @rt_m_prefix()
  store i64 %r7941, ptr %t7942
  %r7943 = call i64 @rt_m_task_args()
  store i64 %r7943, ptr %t7944
  %r7945 = call i64 @rt_task_fail()
  store i64 %r7945, ptr %t7946
  %r7947 = load i64, ptr %t7946
  ret i64 %r7947
L7948:
  store i64 0, ptr %t7937
  br label %L7940
L7940:
  %r7949 = call i64 @rt_task_ready()
  store i64 %r7949, ptr %t7950
  store i64 40, ptr %t7951
  %r7952 = load i64, ptr %t7951
  %r7953 = load i64, ptr %t7951
  %r7954 = call i64 @malloc(i64 %r7953)
  store i64 %r7954, ptr %t7955
  %r7956 = load i64, ptr %t7955
  store i64 %r7956, ptr %t7957
  %r7958 = load i64, ptr %t7957
  store i64 %r7958, ptr %t7959
  store i64 0, ptr %t7960
  %r7961 = load i64, ptr %t7959
  %r7962 = load i64, ptr %t7960
  %r7963 = icmp eq i64 %r7961, %r7962
  %r7964 = zext i1 %r7963 to i64
  store i64 %r7964, ptr %t7965
  %r7966 = load i64, ptr %t7965
  %r7967 = icmp ne i64 %r7966, 0
  store i64 zeroinitializer, ptr %t7968
  br i1 %r7967, label %L7969, label %L7971
L7969:
  %r7972 = call i64 @rt_m_prefix()
  store i64 %r7972, ptr %t7973
  %r7974 = call i64 @rt_m_task_alloc()
  store i64 %r7974, ptr %t7975
  %r7976 = call i64 @rt_task_fail()
  store i64 %r7976, ptr %t7977
  %r7978 = load i64, ptr %t7977
  ret i64 %r7978
L7979:
  store i64 0, ptr %t7968
  br label %L7971
L7971:
  %r7980 = load i64, ptr %t7957
  store i64 %r7980, ptr %t7981
  %r7982 = load i64, ptr %t7981
  store i64 0, ptr %t7983
  %r7984 = load i64, ptr %t7983
  %r7985 = call i64 @rt_poke(i64 %r7982,i64 %r7984)
  store i64 %r7985, ptr %t7986
  %r7987 = load i64, ptr %t7957
  store i64 %r7987, ptr %t7988
  store i64 8, ptr %t7989
  %r7990 = load i64, ptr %t7988
  %r7991 = load i64, ptr %t7989
  %r7992 = call i64 @rt_add(i64 %r7990, i64 %r7991)
  store i64 %r7992, ptr %t7993
  %r7994 = load i64, ptr %t7993
  store i64 0, ptr %t7995
  %r7996 = load i64, ptr %t7995
  %r7997 = call i64 @rt_poke(i64 %r7994,i64 %r7996)
  store i64 %r7997, ptr %t7998
  %r7999 = load i64, ptr %t7957
  store i64 %r7999, ptr %t8000
  store i64 16, ptr %t8001
  %r8002 = load i64, ptr %t8000
  %r8003 = load i64, ptr %t8001
  %r8004 = call i64 @rt_add(i64 %r8002, i64 %r8003)
  store i64 %r8004, ptr %t8005
  %r8006 = load i64, ptr %t8005
  store i64 0, ptr %t8007
  %r8008 = load i64, ptr %t8007
  %r8009 = call i64 @rt_poke(i64 %r8006,i64 %r8008)
  store i64 %r8009, ptr %t8010
  %r8011 = load i64, ptr %t7957
  store i64 %r8011, ptr %t8012
  store i64 24, ptr %t8013
  %r8014 = load i64, ptr %t8012
  %r8015 = load i64, ptr %t8013
  %r8016 = call i64 @rt_add(i64 %r8014, i64 %r8015)
  store i64 %r8016, ptr %t8017
  %r8018 = load i64, ptr %t8017
  store i64 0, ptr %t8019
  %r8020 = load i64, ptr %t8019
  %r8021 = call i64 @rt_poke(i64 %r8018,i64 %r8020)
  store i64 %r8021, ptr %t8022
  %r8023 = load i64, ptr %t7957
  store i64 %r8023, ptr %t8024
  store i64 32, ptr %t8025
  %r8026 = load i64, ptr %t8024
  %r8027 = load i64, ptr %t8025
  %r8028 = call i64 @rt_add(i64 %r8026, i64 %r8027)
  store i64 %r8028, ptr %t8029
  %r8030 = load i64, ptr %t8029
  %r8031 = load i64, ptr %t7881
  store i64 %r8031, ptr %t8032
  %r8033 = load i64, ptr %t8032
  %r8034 = call i64 @rt_poke(i64 %r8030,i64 %r8033)
  store i64 %r8034, ptr %t8035
  %r8036 = load i64, ptr %t7881
  store i64 %r8036, ptr %t8037
  store i64 0, ptr %t8038
  %r8039 = load i64, ptr %t8037
  %r8040 = load i64, ptr %t8038
  %r8041 = icmp sgt i64 %r8039, %r8040
  %r8042 = zext i1 %r8041 to i64
  store i64 %r8042, ptr %t8043
  %r8044 = load i64, ptr %t8043
  %r8045 = icmp ne i64 %r8044, 0
  store i64 zeroinitializer, ptr %t8046
  br i1 %r8045, label %L8047, label %L8049
L8047:
  %r8050 = load i64, ptr %t7881
  store i64 %r8050, ptr %t8051
  store i64 8, ptr %t8052
  %r8053 = load i64, ptr %t8051
  %r8054 = load i64, ptr %t8052
  %r8055 = call i64 @rt_mul(i64 %r8053, i64 %r8054)
  store i64 %r8055, ptr %t8056
  %r8057 = load i64, ptr %t8056
  %r8058 = load i64, ptr %t8056
  %r8059 = call i64 @malloc(i64 %r8058)
  store i64 %r8059, ptr %t8060
  %r8061 = load i64, ptr %t8060
  store i64 %r8061, ptr %t8062
  %r8063 = load i64, ptr %t8062
  store i64 %r8063, ptr %t8064
  store i64 0, ptr %t8065
  %r8066 = load i64, ptr %t8064
  %r8067 = load i64, ptr %t8065
  %r8068 = icmp eq i64 %r8066, %r8067
  %r8069 = zext i1 %r8068 to i64
  store i64 %r8069, ptr %t8070
  %r8071 = load i64, ptr %t8070
  %r8072 = icmp ne i64 %r8071, 0
  store i64 zeroinitializer, ptr %t8073
  br i1 %r8072, label %L8074, label %L8076
L8074:
  %r8077 = call i64 @rt_m_prefix()
  store i64 %r8077, ptr %t8078
  %r8079 = call i64 @rt_m_task_input()
  store i64 %r8079, ptr %t8080
  %r8081 = call i64 @rt_task_fail()
  store i64 %r8081, ptr %t8082
  %r8083 = load i64, ptr %t8082
  ret i64 %r8083
L8084:
  store i64 0, ptr %t8073
  br label %L8076
L8076:
  %r8085 = load i64, ptr %t8062
  store i64 %r8085, ptr %t8086
  %r8087 = load i64, ptr %t8086
  %r8088 = load i64, ptr %t7880
  store i64 %r8088, ptr %t8089
  %r8090 = load i64, ptr %t8089
  %r8091 = load i64, ptr %t7881
  store i64 %r8091, ptr %t8092
  store i64 8, ptr %t8093
  %r8094 = load i64, ptr %t8092
  %r8095 = load i64, ptr %t8093
  %r8096 = call i64 @rt_mul(i64 %r8094, i64 %r8095)
  store i64 %r8096, ptr %t8097
  %r8098 = load i64, ptr %t8097
  %r8099 = load i64, ptr %t8086
  %r8100 = load i64, ptr %t8089
  %r8101 = load i64, ptr %t8097
  %r8102 = call i64 @memcpy(i64 %r8099, i64 %r8100, i64 %r8101)
  store i64 %r8102, ptr %t8103
  %r8104 = load i64, ptr %t7957
  store i64 %r8104, ptr %t8105
  store i64 8, ptr %t8106
  %r8107 = load i64, ptr %t8105
  %r8108 = load i64, ptr %t8106
  %r8109 = call i64 @rt_add(i64 %r8107, i64 %r8108)
  store i64 %r8109, ptr %t8110
  %r8111 = load i64, ptr %t8110
  %r8112 = load i64, ptr %t8062
  store i64 %r8112, ptr %t8113
  %r8114 = load i64, ptr %t8113
  %r8115 = call i64 @rt_poke(i64 %r8111,i64 %r8114)
  store i64 %r8115, ptr %t8116
  store i64 0, ptr %t8046
  br label %L8049
L8049:
  %r8117 = load i64, ptr %t7879
  store i64 %r8117, ptr %t8118
  %r8119 = load i64, ptr %t8118
  %r8120 = load i64, ptr %t7957
  store i64 %r8120, ptr %t8121
  %r8122 = load i64, ptr %t8121
  %r8123 = load i64, ptr %t8118
  %r8124 = load i64, ptr %t8121
  %r8125 = call i64 @tr_thread_start(i64 %r8123, i64 %r8124)
  store i64 %r8125, ptr %t8126
  %r8127 = load i64, ptr %t8126
  store i64 %r8127, ptr %t8128
  %r8129 = load i64, ptr %t8128
  store i64 %r8129, ptr %t8130
  store i64 0, ptr %t8131
  %r8132 = load i64, ptr %t8130
  %r8133 = load i64, ptr %t8131
  %r8134 = icmp eq i64 %r8132, %r8133
  %r8135 = zext i1 %r8134 to i64
  store i64 %r8135, ptr %t8136
  %r8137 = load i64, ptr %t8136
  %r8138 = icmp ne i64 %r8137, 0
  store i64 zeroinitializer, ptr %t8139
  br i1 %r8138, label %L8140, label %L8142
L8140:
  %r8143 = call i64 @rt_m_prefix()
  store i64 %r8143, ptr %t8144
  %r8145 = call i64 @rt_m_task_start()
  store i64 %r8145, ptr %t8146
  %r8147 = call i64 @rt_task_fail()
  store i64 %r8147, ptr %t8148
  %r8149 = load i64, ptr %t8148
  ret i64 %r8149
L8150:
  store i64 0, ptr %t8139
  br label %L8142
L8142:
  %r8151 = load i64, ptr %t7957
  store i64 %r8151, ptr %t8152
  %r8153 = load i64, ptr %t8152
  %r8154 = load i64, ptr %t8128
  store i64 %r8154, ptr %t8155
  %r8156 = load i64, ptr %t8155
  %r8157 = call i64 @rt_poke(i64 %r8153,i64 %r8156)
  store i64 %r8157, ptr %t8158
  %r8159 = load i64, ptr %t7957
  store i64 %r8159, ptr %t8160
  %r8161 = load i64, ptr %t8160
  ret i64 %r8161
}
define i64 @rt_task_join(i64 %a215) {
entry:
  %t8162 = alloca i64
  %t8164 = alloca i64
  %t8167 = alloca i64
  %t8171 = alloca i64
  %t8173 = alloca i64
  %t8175 = alloca i64
  %t8176 = alloca i64
  %t8181 = alloca i64
  %t8189 = alloca i64
  %t8191 = alloca i64
  %t8193 = alloca i64
  %t8184 = alloca i64
  %t8197 = alloca i64
  %t8198 = alloca i64
  %t8202 = alloca i64
  %t8205 = alloca i64
  %t8207 = alloca i64
  %t8209 = alloca i64
  %t8210 = alloca i64
  %t8214 = alloca i64
  %t8217 = alloca i64
  %t8218 = alloca i64
  %t8223 = alloca i64
  %t8231 = alloca i64
  %t8232 = alloca i64
  %t8236 = alloca i64
  %t8239 = alloca i64
  %t8226 = alloca i64
  %t8243 = alloca i64
  %t8247 = alloca i64
  store i64 %a215, ptr %t8162
  %r8163 = load i64, ptr %t8162
  store i64 %r8163, ptr %t8164
  %r8165 = load i64, ptr %t8164
  %r8166 = call i64 @rt_peek(i64 %r8165)
  store i64 %r8166, ptr %t8167
  %r8168 = load i64, ptr %t8167
  %r8169 = load i64, ptr %t8167
  %r8170 = call i64 @tr_thread_join(i64 %r8169)
  store i64 %r8170, ptr %t8171
  %r8172 = load i64, ptr %t8171
  store i64 %r8172, ptr %t8173
  %r8174 = load i64, ptr %t8173
  store i64 %r8174, ptr %t8175
  store i64 0, ptr %t8176
  %r8177 = load i64, ptr %t8175
  %r8178 = load i64, ptr %t8176
  %r8179 = icmp eq i64 %r8177, %r8178
  %r8180 = zext i1 %r8179 to i64
  store i64 %r8180, ptr %t8181
  %r8182 = load i64, ptr %t8181
  %r8183 = icmp ne i64 %r8182, 0
  store i64 zeroinitializer, ptr %t8184
  br i1 %r8183, label %L8185, label %L8187
L8185:
  %r8188 = call i64 @rt_m_prefix()
  store i64 %r8188, ptr %t8189
  %r8190 = call i64 @rt_m_task_join()
  store i64 %r8190, ptr %t8191
  %r8192 = call i64 @rt_task_fail()
  store i64 %r8192, ptr %t8193
  %r8194 = load i64, ptr %t8193
  ret i64 %r8194
L8195:
  store i64 0, ptr %t8184
  br label %L8187
L8187:
  %r8196 = load i64, ptr %t8162
  store i64 %r8196, ptr %t8197
  store i64 16, ptr %t8198
  %r8199 = load i64, ptr %t8197
  %r8200 = load i64, ptr %t8198
  %r8201 = call i64 @rt_add(i64 %r8199, i64 %r8200)
  store i64 %r8201, ptr %t8202
  %r8203 = load i64, ptr %t8202
  %r8204 = call i64 @rt_peek(i64 %r8203)
  store i64 %r8204, ptr %t8205
  %r8206 = load i64, ptr %t8205
  store i64 %r8206, ptr %t8207
  %r8208 = load i64, ptr %t8162
  store i64 %r8208, ptr %t8209
  store i64 8, ptr %t8210
  %r8211 = load i64, ptr %t8209
  %r8212 = load i64, ptr %t8210
  %r8213 = call i64 @rt_add(i64 %r8211, i64 %r8212)
  store i64 %r8213, ptr %t8214
  %r8215 = load i64, ptr %t8214
  %r8216 = call i64 @rt_peek(i64 %r8215)
  store i64 %r8216, ptr %t8217
  store i64 0, ptr %t8218
  %r8219 = load i64, ptr %t8217
  %r8220 = load i64, ptr %t8218
  %r8221 = icmp ne i64 %r8219, %r8220
  %r8222 = zext i1 %r8221 to i64
  store i64 %r8222, ptr %t8223
  %r8224 = load i64, ptr %t8223
  %r8225 = icmp ne i64 %r8224, 0
  store i64 zeroinitializer, ptr %t8226
  br i1 %r8225, label %L8227, label %L8229
L8227:
  %r8230 = load i64, ptr %t8162
  store i64 %r8230, ptr %t8231
  store i64 8, ptr %t8232
  %r8233 = load i64, ptr %t8231
  %r8234 = load i64, ptr %t8232
  %r8235 = call i64 @rt_add(i64 %r8233, i64 %r8234)
  store i64 %r8235, ptr %t8236
  %r8237 = load i64, ptr %t8236
  %r8238 = call i64 @rt_peek(i64 %r8237)
  store i64 %r8238, ptr %t8239
  %r8240 = load i64, ptr %t8239
  %r8241 = load i64, ptr %t8239
  call void @free(i64 %r8241)
  store i64 0, ptr %t8226
  br label %L8229
L8229:
  %r8242 = load i64, ptr %t8162
  store i64 %r8242, ptr %t8243
  %r8244 = load i64, ptr %t8243
  %r8245 = load i64, ptr %t8243
  call void @free(i64 %r8245)
  %r8246 = load i64, ptr %t8207
  store i64 %r8246, ptr %t8247
  %r8248 = load i64, ptr %t8247
  ret i64 %r8248
}
define i64 @rt_task_cancel(i64 %a216) {
entry:
  %t8249 = alloca i64
  %t8251 = alloca i64
  %t8253 = alloca i64
  %t8254 = alloca i64
  %t8258 = alloca i64
  %t8260 = alloca i64
  %t8263 = alloca i64
  %t8265 = alloca i64
  %t8267 = alloca i64
  %t8270 = alloca i64
  %t8271 = alloca i64
  store i64 %a216, ptr %t8249
  %r8250 = call i64 @rt_lock()
  store i64 %r8250, ptr %t8251
  %r8252 = load i64, ptr %t8249
  store i64 %r8252, ptr %t8253
  store i64 24, ptr %t8254
  %r8255 = load i64, ptr %t8253
  %r8256 = load i64, ptr %t8254
  %r8257 = call i64 @rt_add(i64 %r8255, i64 %r8256)
  store i64 %r8257, ptr %t8258
  %r8259 = load i64, ptr %t8258
  store i64 1, ptr %t8260
  %r8261 = load i64, ptr %t8260
  %r8262 = call i64 @rt_poke(i64 %r8259,i64 %r8261)
  store i64 %r8262, ptr %t8263
  %r8264 = call i64 @rt_unlock()
  store i64 %r8264, ptr %t8265
  %r8266 = load i64, ptr %t8249
  store i64 %r8266, ptr %t8267
  %r8268 = load i64, ptr %t8267
  %r8269 = call i64 @rt_task_join(i64 %r8268)
  store i64 %r8269, ptr %t8270
  store i64 0, ptr %t8271
  %r8272 = load i64, ptr %t8271
  ret i64 %r8272
}
define i64 @rt_task_cancelled() {
entry:
  %t8273 = alloca i64
  %t8276 = alloca i64
  %t8278 = alloca i64
  %t8280 = alloca i64
  %t8281 = alloca i64
  %t8286 = alloca i64
  %t8293 = alloca i64
  %t8289 = alloca i64
  %t8297 = alloca i64
  %t8299 = alloca i64
  %t8300 = alloca i64
  %t8304 = alloca i64
  %t8307 = alloca i64
  %t8309 = alloca i64
  %t8311 = alloca i64
  %t8313 = alloca i64
  %t8314 = alloca i64
  %t8319 = alloca i64
  %t8326 = alloca i64
  %t8322 = alloca i64
  %t8329 = alloca i64
  store i64 14, ptr %t8273
  %r8274 = load i64, ptr %t8273
  %r8275 = call i64 @rt_st(i64 %r8274)
  store i64 %r8275, ptr %t8276
  %r8277 = load i64, ptr %t8276
  store i64 %r8277, ptr %t8278
  %r8279 = load i64, ptr %t8278
  store i64 %r8279, ptr %t8280
  store i64 0, ptr %t8281
  %r8282 = load i64, ptr %t8280
  %r8283 = load i64, ptr %t8281
  %r8284 = icmp eq i64 %r8282, %r8283
  %r8285 = zext i1 %r8284 to i64
  store i64 %r8285, ptr %t8286
  %r8287 = load i64, ptr %t8286
  %r8288 = icmp ne i64 %r8287, 0
  store i64 zeroinitializer, ptr %t8289
  br i1 %r8288, label %L8290, label %L8292
L8290:
  store i64 0, ptr %t8293
  %r8294 = load i64, ptr %t8293
  ret i64 %r8294
L8295:
  store i64 0, ptr %t8289
  br label %L8292
L8292:
  %r8296 = call i64 @rt_lock()
  store i64 %r8296, ptr %t8297
  %r8298 = load i64, ptr %t8278
  store i64 %r8298, ptr %t8299
  store i64 24, ptr %t8300
  %r8301 = load i64, ptr %t8299
  %r8302 = load i64, ptr %t8300
  %r8303 = call i64 @rt_add(i64 %r8301, i64 %r8302)
  store i64 %r8303, ptr %t8304
  %r8305 = load i64, ptr %t8304
  %r8306 = call i64 @rt_peek(i64 %r8305)
  store i64 %r8306, ptr %t8307
  %r8308 = load i64, ptr %t8307
  store i64 %r8308, ptr %t8309
  %r8310 = call i64 @rt_unlock()
  store i64 %r8310, ptr %t8311
  %r8312 = load i64, ptr %t8309
  store i64 %r8312, ptr %t8313
  store i64 0, ptr %t8314
  %r8315 = load i64, ptr %t8313
  %r8316 = load i64, ptr %t8314
  %r8317 = icmp ne i64 %r8315, %r8316
  %r8318 = zext i1 %r8317 to i64
  store i64 %r8318, ptr %t8319
  %r8320 = load i64, ptr %t8319
  %r8321 = icmp ne i64 %r8320, 0
  store i64 zeroinitializer, ptr %t8322
  br i1 %r8321, label %L8323, label %L8325
L8323:
  store i64 1, ptr %t8326
  %r8327 = load i64, ptr %t8326
  ret i64 %r8327
L8328:
  store i64 0, ptr %t8322
  br label %L8325
L8325:
  store i64 0, ptr %t8329
  %r8330 = load i64, ptr %t8329
  ret i64 %r8330
}
define i64 @rt_task_enter(i64 %a217) {
entry:
  %t8331 = alloca i64
  %t8332 = alloca i64
  %t8335 = alloca i64
  %t8338 = alloca i64
  %t8339 = alloca i64
  store i64 %a217, ptr %t8331
  store i64 14, ptr %t8332
  %r8333 = load i64, ptr %t8332
  %r8334 = load i64, ptr %t8331
  store i64 %r8334, ptr %t8335
  %r8336 = load i64, ptr %t8335
  %r8337 = call i64 @rt_set_st(i64 %r8333,i64 %r8336)
  store i64 %r8337, ptr %t8338
  store i64 0, ptr %t8339
  %r8340 = load i64, ptr %t8339
  ret i64 %r8340
}
define i64 @rt_task_cells(i64 %a218) {
entry:
  %t8341 = alloca i64
  %t8343 = alloca i64
  %t8344 = alloca i64
  %t8348 = alloca i64
  %t8351 = alloca i64
  store i64 %a218, ptr %t8341
  %r8342 = load i64, ptr %t8341
  store i64 %r8342, ptr %t8343
  store i64 8, ptr %t8344
  %r8345 = load i64, ptr %t8343
  %r8346 = load i64, ptr %t8344
  %r8347 = call i64 @rt_add(i64 %r8345, i64 %r8346)
  store i64 %r8347, ptr %t8348
  %r8349 = load i64, ptr %t8348
  %r8350 = call i64 @rt_peek(i64 %r8349)
  store i64 %r8350, ptr %t8351
  %r8352 = load i64, ptr %t8351
  ret i64 %r8352
}
define i64 @rt_task_leave(i64 %a219,i64 %a220) {
entry:
  %t8353 = alloca i64
  %t8354 = alloca i64
  %t8356 = alloca i64
  %t8357 = alloca i64
  %t8361 = alloca i64
  %t8364 = alloca i64
  %t8367 = alloca i64
  %t8368 = alloca i64
  %t8371 = alloca i64
  %t8372 = alloca i64
  %t8377 = alloca i64
  %t8379 = alloca i64
  %t8384 = alloca i64
  %t8387 = alloca i64
  %t8388 = alloca i64
  %t8393 = alloca i64
  %t8395 = alloca i64
  %t8400 = alloca i64
  %t8403 = alloca i64
  %t8404 = alloca i64
  %t8409 = alloca i64
  %t8412 = alloca i64
  %t8417 = alloca i64
  %t8420 = alloca i64
  %t8421 = alloca i64
  %t8426 = alloca i64
  %t8436 = alloca i64
  %t8431 = alloca i64
  %t8438 = alloca i64
  %t8439 = alloca i64
  store i64 %a219, ptr %t8353
  store i64 %a220, ptr %t8354
  %r8355 = load i64, ptr %t8353
  store i64 %r8355, ptr %t8356
  store i64 16, ptr %t8357
  %r8358 = load i64, ptr %t8356
  %r8359 = load i64, ptr %t8357
  %r8360 = call i64 @rt_add(i64 %r8358, i64 %r8359)
  store i64 %r8360, ptr %t8361
  %r8362 = load i64, ptr %t8361
  %r8363 = load i64, ptr %t8354
  store i64 %r8363, ptr %t8364
  %r8365 = load i64, ptr %t8364
  %r8366 = call i64 @rt_poke(i64 %r8362,i64 %r8365)
  store i64 %r8366, ptr %t8367
  store i64 3, ptr %t8368
  %r8369 = load i64, ptr %t8368
  %r8370 = call i64 @rt_shared(i64 %r8369)
  store i64 %r8370, ptr %t8371
  store i64 0, ptr %t8372
  %r8373 = load i64, ptr %t8371
  %r8374 = load i64, ptr %t8372
  %r8375 = icmp ne i64 %r8373, %r8374
  %r8376 = zext i1 %r8375 to i64
  store i64 %r8376, ptr %t8377
  %r8378 = load i64, ptr %t8377
  store i64 %r8378, ptr %t8379
  %r8380 = load i64, ptr %t8379
  %r8381 = icmp ne i64 %r8380, 0
  br i1 %r8381, label %L8382, label %L8383
L8382:
  store i64 4, ptr %t8384
  %r8385 = load i64, ptr %t8384
  %r8386 = call i64 @rt_st(i64 %r8385)
  store i64 %r8386, ptr %t8387
  store i64 0, ptr %t8388
  %r8389 = load i64, ptr %t8387
  %r8390 = load i64, ptr %t8388
  %r8391 = icmp ne i64 %r8389, %r8390
  %r8392 = zext i1 %r8391 to i64
  store i64 %r8392, ptr %t8393
  %r8394 = load i64, ptr %t8393
  store i64 %r8394, ptr %t8395
  %r8396 = load i64, ptr %t8395
  %r8397 = icmp ne i64 %r8396, 0
  br i1 %r8397, label %L8399, label %L8398
L8398:
  store i64 9, ptr %t8400
  %r8401 = load i64, ptr %t8400
  %r8402 = call i64 @rt_st(i64 %r8401)
  store i64 %r8402, ptr %t8403
  store i64 0, ptr %t8404
  %r8405 = load i64, ptr %t8403
  %r8406 = load i64, ptr %t8404
  %r8407 = icmp ne i64 %r8405, %r8406
  %r8408 = zext i1 %r8407 to i64
  store i64 %r8408, ptr %t8409
  %r8410 = load i64, ptr %t8409
  store i64 %r8410, ptr %t8395
  br label %L8399
L8399:
  %r8411 = load i64, ptr %t8395
  store i64 %r8411, ptr %t8412
  %r8413 = load i64, ptr %t8412
  %r8414 = icmp ne i64 %r8413, 0
  br i1 %r8414, label %L8416, label %L8415
L8415:
  store i64 10, ptr %t8417
  %r8418 = load i64, ptr %t8417
  %r8419 = call i64 @rt_st(i64 %r8418)
  store i64 %r8419, ptr %t8420
  store i64 0, ptr %t8421
  %r8422 = load i64, ptr %t8420
  %r8423 = load i64, ptr %t8421
  %r8424 = icmp ne i64 %r8422, %r8423
  %r8425 = zext i1 %r8424 to i64
  store i64 %r8425, ptr %t8426
  %r8427 = load i64, ptr %t8426
  store i64 %r8427, ptr %t8412
  br label %L8416
L8416:
  %r8428 = load i64, ptr %t8412
  store i64 %r8428, ptr %t8379
  br label %L8383
L8383:
  %r8429 = load i64, ptr %t8379
  %r8430 = icmp ne i64 %r8429, 0
  store i64 zeroinitializer, ptr %t8431
  br i1 %r8430, label %L8432, label %L8434
L8432:
  %r8435 = call i64 @rt_report_leak()
  store i64 %r8435, ptr %t8436
  store i64 0, ptr %t8431
  br label %L8434
L8434:
  %r8437 = call i64 @rt_free_tables()
  store i64 %r8437, ptr %t8438
  store i64 0, ptr %t8439
  %r8440 = load i64, ptr %t8439
  ret i64 %r8440
}
define i64 @rt_report_leak() {
entry:
  %t8442 = alloca i64
  %t8443 = alloca i64
  %t8446 = alloca i64
  %t8449 = alloca i64
  %t8451 = alloca i64
  %t8452 = alloca i64
  %t8455 = alloca i64
  %t8458 = alloca i64
  %t8460 = alloca i64
  %t8461 = alloca i64
  %t8464 = alloca i64
  %t8467 = alloca i64
  %t8468 = alloca i64
  %t8471 = alloca i64
  %r8441 = call i64 @rt_m_task_leak()
  store i64 %r8441, ptr %t8442
  store i64 4, ptr %t8443
  %r8444 = load i64, ptr %t8443
  %r8445 = call i64 @rt_st(i64 %r8444)
  store i64 %r8445, ptr %t8446
  %r8447 = load i64, ptr %t8446
  %r8448 = call i64 @rt_err_int(i64 %r8447)
  store i64 %r8448, ptr %t8449
  %r8450 = call i64 @rt_m_stats_b()
  store i64 %r8450, ptr %t8451
  store i64 9, ptr %t8452
  %r8453 = load i64, ptr %t8452
  %r8454 = call i64 @rt_st(i64 %r8453)
  store i64 %r8454, ptr %t8455
  %r8456 = load i64, ptr %t8455
  %r8457 = call i64 @rt_err_int(i64 %r8456)
  store i64 %r8457, ptr %t8458
  %r8459 = call i64 @rt_m_stats_c()
  store i64 %r8459, ptr %t8460
  store i64 10, ptr %t8461
  %r8462 = load i64, ptr %t8461
  %r8463 = call i64 @rt_st(i64 %r8462)
  store i64 %r8463, ptr %t8464
  %r8465 = load i64, ptr %t8464
  %r8466 = call i64 @rt_err_int(i64 %r8465)
  store i64 %r8466, ptr %t8467
  store i64 10, ptr %t8468
  %r8469 = load i64, ptr %t8468
  %r8470 = call i64 @rt_err(i64 %r8469)
  store i64 %r8470, ptr %t8471
  ret i64 0
}
define i64 @rt_clear_string_cache() {
entry:
  %t8473 = alloca i64
  %t8475 = alloca i64
  %t8477 = alloca i64
  %r8472 = call i64 @tr_str_cache_clear()
  store i64 %r8472, ptr %t8473
  %r8474 = load i64, ptr %t8473
  store i64 %r8474, ptr %t8475
  %r8476 = load i64, ptr %t8475
  store i64 %r8476, ptr %t8477
  %r8478 = load i64, ptr %t8477
  %r8479 = load i64, ptr %t8477
  call void @free(i64 %r8479)
  ret i64 0
}
define i64 @rt_free_tables() {
entry:
  %t8481 = alloca i64
  %t8482 = alloca i64
  %t8485 = alloca i64
  %t8486 = alloca i64
  %t8491 = alloca i64
  %t8498 = alloca i64
  %t8501 = alloca i64
  %t8494 = alloca i64
  %t8504 = alloca i64
  %t8507 = alloca i64
  %t8508 = alloca i64
  %t8513 = alloca i64
  %t8520 = alloca i64
  %t8523 = alloca i64
  %t8516 = alloca i64
  %t8526 = alloca i64
  %t8528 = alloca i64
  %t8531 = alloca i64
  %t8532 = alloca i64
  %t8534 = alloca i64
  %t8537 = alloca i64
  %r8480 = call i64 @rt_clear_string_cache()
  store i64 %r8480, ptr %t8481
  store i64 0, ptr %t8482
  %r8483 = load i64, ptr %t8482
  %r8484 = call i64 @rt_st(i64 %r8483)
  store i64 %r8484, ptr %t8485
  store i64 0, ptr %t8486
  %r8487 = load i64, ptr %t8485
  %r8488 = load i64, ptr %t8486
  %r8489 = icmp ne i64 %r8487, %r8488
  %r8490 = zext i1 %r8489 to i64
  store i64 %r8490, ptr %t8491
  %r8492 = load i64, ptr %t8491
  %r8493 = icmp ne i64 %r8492, 0
  store i64 zeroinitializer, ptr %t8494
  br i1 %r8493, label %L8495, label %L8497
L8495:
  store i64 0, ptr %t8498
  %r8499 = load i64, ptr %t8498
  %r8500 = call i64 @rt_st(i64 %r8499)
  store i64 %r8500, ptr %t8501
  %r8502 = load i64, ptr %t8501
  %r8503 = load i64, ptr %t8501
  call void @free(i64 %r8503)
  store i64 0, ptr %t8494
  br label %L8497
L8497:
  store i64 5, ptr %t8504
  %r8505 = load i64, ptr %t8504
  %r8506 = call i64 @rt_st(i64 %r8505)
  store i64 %r8506, ptr %t8507
  store i64 0, ptr %t8508
  %r8509 = load i64, ptr %t8507
  %r8510 = load i64, ptr %t8508
  %r8511 = icmp ne i64 %r8509, %r8510
  %r8512 = zext i1 %r8511 to i64
  store i64 %r8512, ptr %t8513
  %r8514 = load i64, ptr %t8513
  %r8515 = icmp ne i64 %r8514, 0
  store i64 zeroinitializer, ptr %t8516
  br i1 %r8515, label %L8517, label %L8519
L8517:
  store i64 5, ptr %t8520
  %r8521 = load i64, ptr %t8520
  %r8522 = call i64 @rt_st(i64 %r8521)
  store i64 %r8522, ptr %t8523
  %r8524 = load i64, ptr %t8523
  %r8525 = load i64, ptr %t8523
  call void @free(i64 %r8525)
  store i64 0, ptr %t8516
  br label %L8519
L8519:
  store i64 0, ptr %t8526
  %r8527 = load i64, ptr %t8526
  store i64 0, ptr %t8528
  %r8529 = load i64, ptr %t8528
  %r8530 = call i64 @rt_set_st(i64 %r8527,i64 %r8529)
  store i64 %r8530, ptr %t8531
  store i64 5, ptr %t8532
  %r8533 = load i64, ptr %t8532
  store i64 0, ptr %t8534
  %r8535 = load i64, ptr %t8534
  %r8536 = call i64 @rt_set_st(i64 %r8533,i64 %r8535)
  store i64 %r8536, ptr %t8537
  ret i64 0
}
define i64 @rt_task_emit(i64 %a221,i64 %a222) {
entry:
  %t8538 = alloca i64
  %t8539 = alloca i64
  %t8541 = alloca i64
  %t8542 = alloca i64
  %t8546 = alloca i64
  %t8548 = alloca i64
  %t8550 = alloca i64
  %t8551 = alloca i64
  %t8556 = alloca i64
  %t8564 = alloca i64
  %t8566 = alloca i64
  %t8568 = alloca i64
  %t8559 = alloca i64
  %t8572 = alloca i64
  %t8575 = alloca i64
  %t8578 = alloca i64
  %t8580 = alloca i64
  %t8581 = alloca i64
  %t8585 = alloca i64
  %t8588 = alloca i64
  %t8591 = alloca i64
  %t8593 = alloca i64
  %t8594 = alloca i64
  %t8598 = alloca i64
  %t8600 = alloca i64
  %t8603 = alloca i64
  %t8605 = alloca i64
  %t8606 = alloca i64
  %t8609 = alloca i64
  %t8610 = alloca i64
  %t8615 = alloca i64
  %t8622 = alloca i64
  %t8625 = alloca i64
  %t8628 = alloca i64
  %t8629 = alloca i64
  %t8632 = alloca i64
  %t8633 = alloca i64
  %t8637 = alloca i64
  %t8640 = alloca i64
  %t8643 = alloca i64
  %t8618 = alloca i64
  %t8644 = alloca i64
  %t8647 = alloca i64
  %t8650 = alloca i64
  %t8652 = alloca i64
  %t8653 = alloca i64
  store i64 %a221, ptr %t8538
  store i64 %a222, ptr %t8539
  %r8540 = call i64 @rt_task_ready()
  store i64 %r8540, ptr %t8541
  store i64 24, ptr %t8542
  %r8543 = load i64, ptr %t8542
  %r8544 = load i64, ptr %t8542
  %r8545 = call i64 @malloc(i64 %r8544)
  store i64 %r8545, ptr %t8546
  %r8547 = load i64, ptr %t8546
  store i64 %r8547, ptr %t8548
  %r8549 = load i64, ptr %t8548
  store i64 %r8549, ptr %t8550
  store i64 0, ptr %t8551
  %r8552 = load i64, ptr %t8550
  %r8553 = load i64, ptr %t8551
  %r8554 = icmp eq i64 %r8552, %r8553
  %r8555 = zext i1 %r8554 to i64
  store i64 %r8555, ptr %t8556
  %r8557 = load i64, ptr %t8556
  %r8558 = icmp ne i64 %r8557, 0
  store i64 zeroinitializer, ptr %t8559
  br i1 %r8558, label %L8560, label %L8562
L8560:
  %r8563 = call i64 @rt_m_prefix()
  store i64 %r8563, ptr %t8564
  %r8565 = call i64 @rt_m_sig_alloc()
  store i64 %r8565, ptr %t8566
  %r8567 = call i64 @rt_task_fail()
  store i64 %r8567, ptr %t8568
  %r8569 = load i64, ptr %t8568
  ret i64 %r8569
L8570:
  store i64 0, ptr %t8559
  br label %L8562
L8562:
  %r8571 = load i64, ptr %t8548
  store i64 %r8571, ptr %t8572
  %r8573 = load i64, ptr %t8572
  %r8574 = load i64, ptr %t8538
  store i64 %r8574, ptr %t8575
  %r8576 = load i64, ptr %t8575
  %r8577 = call i64 @rt_poke(i64 %r8573,i64 %r8576)
  store i64 %r8577, ptr %t8578
  %r8579 = load i64, ptr %t8548
  store i64 %r8579, ptr %t8580
  store i64 8, ptr %t8581
  %r8582 = load i64, ptr %t8580
  %r8583 = load i64, ptr %t8581
  %r8584 = call i64 @rt_add(i64 %r8582, i64 %r8583)
  store i64 %r8584, ptr %t8585
  %r8586 = load i64, ptr %t8585
  %r8587 = load i64, ptr %t8539
  store i64 %r8587, ptr %t8588
  %r8589 = load i64, ptr %t8588
  %r8590 = call i64 @rt_poke(i64 %r8586,i64 %r8589)
  store i64 %r8590, ptr %t8591
  %r8592 = load i64, ptr %t8548
  store i64 %r8592, ptr %t8593
  store i64 16, ptr %t8594
  %r8595 = load i64, ptr %t8593
  %r8596 = load i64, ptr %t8594
  %r8597 = call i64 @rt_add(i64 %r8595, i64 %r8596)
  store i64 %r8597, ptr %t8598
  %r8599 = load i64, ptr %t8598
  store i64 0, ptr %t8600
  %r8601 = load i64, ptr %t8600
  %r8602 = call i64 @rt_poke(i64 %r8599,i64 %r8601)
  store i64 %r8602, ptr %t8603
  %r8604 = call i64 @rt_lock()
  store i64 %r8604, ptr %t8605
  store i64 1, ptr %t8606
  %r8607 = load i64, ptr %t8606
  %r8608 = call i64 @rt_shared(i64 %r8607)
  store i64 %r8608, ptr %t8609
  store i64 0, ptr %t8610
  %r8611 = load i64, ptr %t8609
  %r8612 = load i64, ptr %t8610
  %r8613 = icmp eq i64 %r8611, %r8612
  %r8614 = zext i1 %r8613 to i64
  store i64 %r8614, ptr %t8615
  %r8616 = load i64, ptr %t8615
  %r8617 = icmp ne i64 %r8616, 0
  store i64 zeroinitializer, ptr %t8618
  br i1 %r8617, label %L8619, label %L8620
L8619:
  store i64 0, ptr %t8622
  %r8623 = load i64, ptr %t8622
  %r8624 = load i64, ptr %t8548
  store i64 %r8624, ptr %t8625
  %r8626 = load i64, ptr %t8625
  %r8627 = call i64 @rt_set_shared(i64 %r8623,i64 %r8626)
  store i64 %r8627, ptr %t8628
  store i64 0, ptr %t8618
  br label %L8621
L8620:
  store i64 1, ptr %t8629
  %r8630 = load i64, ptr %t8629
  %r8631 = call i64 @rt_shared(i64 %r8630)
  store i64 %r8631, ptr %t8632
  store i64 16, ptr %t8633
  %r8634 = load i64, ptr %t8632
  %r8635 = load i64, ptr %t8633
  %r8636 = call i64 @rt_add(i64 %r8634, i64 %r8635)
  store i64 %r8636, ptr %t8637
  %r8638 = load i64, ptr %t8637
  %r8639 = load i64, ptr %t8548
  store i64 %r8639, ptr %t8640
  %r8641 = load i64, ptr %t8640
  %r8642 = call i64 @rt_poke(i64 %r8638,i64 %r8641)
  store i64 %r8642, ptr %t8643
  store i64 0, ptr %t8618
  br label %L8621
L8621:
  store i64 1, ptr %t8644
  %r8645 = load i64, ptr %t8644
  %r8646 = load i64, ptr %t8548
  store i64 %r8646, ptr %t8647
  %r8648 = load i64, ptr %t8647
  %r8649 = call i64 @rt_set_shared(i64 %r8645,i64 %r8648)
  store i64 %r8649, ptr %t8650
  call void @tr_wake()
  %r8651 = call i64 @rt_unlock()
  store i64 %r8651, ptr %t8652
  store i64 0, ptr %t8653
  %r8654 = load i64, ptr %t8653
  ret i64 %r8654
}
define i64 @rt_task_listen(i64 %a223) {
entry:
  %t8655 = alloca i64
  %t8657 = alloca i64
  %t8659 = alloca i64
  %t8662 = alloca i64
  %t8664 = alloca i64
  %t8665 = alloca i64
  %t8668 = alloca i64
  %t8670 = alloca i64
  %t8675 = alloca i64
  %t8676 = alloca i64
  %t8681 = alloca i64
  %t8685 = alloca i64
  %t8688 = alloca i64
  %t8690 = alloca i64
  %t8695 = alloca i64
  %t8703 = alloca i64
  %t8704 = alloca i64
  %t8709 = alloca i64
  %t8716 = alloca i64
  %t8719 = alloca i64
  %t8720 = alloca i64
  %t8724 = alloca i64
  %t8727 = alloca i64
  %t8730 = alloca i64
  %t8732 = alloca i64
  %t8733 = alloca i64
  %t8737 = alloca i64
  %t8740 = alloca i64
  %t8741 = alloca i64
  %t8745 = alloca i64
  %t8748 = alloca i64
  %t8751 = alloca i64
  %t8712 = alloca i64
  %t8752 = alloca i64
  %t8755 = alloca i64
  %t8757 = alloca i64
  %t8762 = alloca i64
  %t8769 = alloca i64
  %t8772 = alloca i64
  %t8775 = alloca i64
  %t8765 = alloca i64
  %t8777 = alloca i64
  %t8778 = alloca i64
  %t8782 = alloca i64
  %t8785 = alloca i64
  %t8787 = alloca i64
  %t8789 = alloca i64
  %t8793 = alloca i64
  %t8795 = alloca i64
  %t8698 = alloca i64
  %t8799 = alloca i64
  %t8802 = alloca i64
  %t8803 = alloca i64
  %t8807 = alloca i64
  %t8810 = alloca i64
  %t8813 = alloca i64
  %t8815 = alloca i64
  %t8817 = alloca i64
  %t8818 = alloca i64
  %t8823 = alloca i64
  %t8831 = alloca i64
  %t8833 = alloca i64
  %t8835 = alloca i64
  %t8837 = alloca i64
  %t8826 = alloca i64
  store i64 %a223, ptr %t8655
  %r8656 = call i64 @rt_task_ready()
  store i64 %r8656, ptr %t8657
  %r8658 = call i64 @rt_lock()
  store i64 %r8658, ptr %t8659
  br label %L8660
L8660:
  store i64 0, ptr %t8662
  %r8663 = load i64, ptr %t8662
  store i64 %r8663, ptr %t8664
  store i64 0, ptr %t8665
  %r8666 = load i64, ptr %t8665
  %r8667 = call i64 @rt_shared(i64 %r8666)
  store i64 %r8667, ptr %t8668
  %r8669 = load i64, ptr %t8668
  store i64 %r8669, ptr %t8670
  br label %L8671
L8671:
  %r8674 = load i64, ptr %t8670
  store i64 %r8674, ptr %t8675
  store i64 0, ptr %t8676
  %r8677 = load i64, ptr %t8675
  %r8678 = load i64, ptr %t8676
  %r8679 = icmp ne i64 %r8677, %r8678
  %r8680 = zext i1 %r8679 to i64
  store i64 %r8680, ptr %t8681
  %r8682 = load i64, ptr %t8681
  %r8683 = icmp ne i64 %r8682, 0
  br i1 %r8683, label %L8672, label %L8673
L8672:
  %r8684 = load i64, ptr %t8670
  store i64 %r8684, ptr %t8685
  %r8686 = load i64, ptr %t8685
  %r8687 = call i64 @rt_peek(i64 %r8686)
  store i64 %r8687, ptr %t8688
  %r8689 = load i64, ptr %t8655
  store i64 %r8689, ptr %t8690
  %r8691 = load i64, ptr %t8688
  %r8692 = load i64, ptr %t8690
  %r8693 = icmp eq i64 %r8691, %r8692
  %r8694 = zext i1 %r8693 to i64
  store i64 %r8694, ptr %t8695
  %r8696 = load i64, ptr %t8695
  %r8697 = icmp ne i64 %r8696, 0
  store i64 zeroinitializer, ptr %t8698
  br i1 %r8697, label %L8699, label %L8701
L8699:
  %r8702 = load i64, ptr %t8664
  store i64 %r8702, ptr %t8703
  store i64 0, ptr %t8704
  %r8705 = load i64, ptr %t8703
  %r8706 = load i64, ptr %t8704
  %r8707 = icmp eq i64 %r8705, %r8706
  %r8708 = zext i1 %r8707 to i64
  store i64 %r8708, ptr %t8709
  %r8710 = load i64, ptr %t8709
  %r8711 = icmp ne i64 %r8710, 0
  store i64 zeroinitializer, ptr %t8712
  br i1 %r8711, label %L8713, label %L8714
L8713:
  store i64 0, ptr %t8716
  %r8717 = load i64, ptr %t8716
  %r8718 = load i64, ptr %t8670
  store i64 %r8718, ptr %t8719
  store i64 16, ptr %t8720
  %r8721 = load i64, ptr %t8719
  %r8722 = load i64, ptr %t8720
  %r8723 = call i64 @rt_add(i64 %r8721, i64 %r8722)
  store i64 %r8723, ptr %t8724
  %r8725 = load i64, ptr %t8724
  %r8726 = call i64 @rt_peek(i64 %r8725)
  store i64 %r8726, ptr %t8727
  %r8728 = load i64, ptr %t8727
  %r8729 = call i64 @rt_set_shared(i64 %r8717,i64 %r8728)
  store i64 %r8729, ptr %t8730
  store i64 0, ptr %t8712
  br label %L8715
L8714:
  %r8731 = load i64, ptr %t8664
  store i64 %r8731, ptr %t8732
  store i64 16, ptr %t8733
  %r8734 = load i64, ptr %t8732
  %r8735 = load i64, ptr %t8733
  %r8736 = call i64 @rt_add(i64 %r8734, i64 %r8735)
  store i64 %r8736, ptr %t8737
  %r8738 = load i64, ptr %t8737
  %r8739 = load i64, ptr %t8670
  store i64 %r8739, ptr %t8740
  store i64 16, ptr %t8741
  %r8742 = load i64, ptr %t8740
  %r8743 = load i64, ptr %t8741
  %r8744 = call i64 @rt_add(i64 %r8742, i64 %r8743)
  store i64 %r8744, ptr %t8745
  %r8746 = load i64, ptr %t8745
  %r8747 = call i64 @rt_peek(i64 %r8746)
  store i64 %r8747, ptr %t8748
  %r8749 = load i64, ptr %t8748
  %r8750 = call i64 @rt_poke(i64 %r8738,i64 %r8749)
  store i64 %r8750, ptr %t8751
  store i64 0, ptr %t8712
  br label %L8715
L8715:
  store i64 1, ptr %t8752
  %r8753 = load i64, ptr %t8752
  %r8754 = call i64 @rt_shared(i64 %r8753)
  store i64 %r8754, ptr %t8755
  %r8756 = load i64, ptr %t8670
  store i64 %r8756, ptr %t8757
  %r8758 = load i64, ptr %t8755
  %r8759 = load i64, ptr %t8757
  %r8760 = icmp eq i64 %r8758, %r8759
  %r8761 = zext i1 %r8760 to i64
  store i64 %r8761, ptr %t8762
  %r8763 = load i64, ptr %t8762
  %r8764 = icmp ne i64 %r8763, 0
  store i64 zeroinitializer, ptr %t8765
  br i1 %r8764, label %L8766, label %L8768
L8766:
  store i64 1, ptr %t8769
  %r8770 = load i64, ptr %t8769
  %r8771 = load i64, ptr %t8664
  store i64 %r8771, ptr %t8772
  %r8773 = load i64, ptr %t8772
  %r8774 = call i64 @rt_set_shared(i64 %r8770,i64 %r8773)
  store i64 %r8774, ptr %t8775
  store i64 0, ptr %t8765
  br label %L8768
L8768:
  %r8776 = load i64, ptr %t8670
  store i64 %r8776, ptr %t8777
  store i64 8, ptr %t8778
  %r8779 = load i64, ptr %t8777
  %r8780 = load i64, ptr %t8778
  %r8781 = call i64 @rt_add(i64 %r8779, i64 %r8780)
  store i64 %r8781, ptr %t8782
  %r8783 = load i64, ptr %t8782
  %r8784 = call i64 @rt_peek(i64 %r8783)
  store i64 %r8784, ptr %t8785
  %r8786 = load i64, ptr %t8785
  store i64 %r8786, ptr %t8787
  %r8788 = load i64, ptr %t8670
  store i64 %r8788, ptr %t8789
  %r8790 = load i64, ptr %t8789
  %r8791 = load i64, ptr %t8789
  call void @free(i64 %r8791)
  %r8792 = call i64 @rt_unlock()
  store i64 %r8792, ptr %t8793
  %r8794 = load i64, ptr %t8787
  store i64 %r8794, ptr %t8795
  %r8796 = load i64, ptr %t8795
  ret i64 %r8796
L8797:
  store i64 0, ptr %t8698
  br label %L8701
L8701:
  %r8798 = load i64, ptr %t8670
  store i64 %r8798, ptr %t8799
  %r8800 = load i64, ptr %t8799
  store i64 %r8800, ptr %t8664
  %r8801 = load i64, ptr %t8670
  store i64 %r8801, ptr %t8802
  store i64 16, ptr %t8803
  %r8804 = load i64, ptr %t8802
  %r8805 = load i64, ptr %t8803
  %r8806 = call i64 @rt_add(i64 %r8804, i64 %r8805)
  store i64 %r8806, ptr %t8807
  %r8808 = load i64, ptr %t8807
  %r8809 = call i64 @rt_peek(i64 %r8808)
  store i64 %r8809, ptr %t8810
  %r8811 = load i64, ptr %t8810
  store i64 %r8811, ptr %t8670
  br label %L8671
L8673:
  %r8812 = call i64 @tr_wait()
  store i64 %r8812, ptr %t8813
  %r8814 = load i64, ptr %t8813
  store i64 %r8814, ptr %t8815
  %r8816 = load i64, ptr %t8815
  store i64 %r8816, ptr %t8817
  store i64 0, ptr %t8818
  %r8819 = load i64, ptr %t8817
  %r8820 = load i64, ptr %t8818
  %r8821 = icmp eq i64 %r8819, %r8820
  %r8822 = zext i1 %r8821 to i64
  store i64 %r8822, ptr %t8823
  %r8824 = load i64, ptr %t8823
  %r8825 = icmp ne i64 %r8824, 0
  store i64 zeroinitializer, ptr %t8826
  br i1 %r8825, label %L8827, label %L8829
L8827:
  %r8830 = call i64 @rt_unlock()
  store i64 %r8830, ptr %t8831
  %r8832 = call i64 @rt_m_prefix()
  store i64 %r8832, ptr %t8833
  %r8834 = call i64 @rt_m_sig_wait()
  store i64 %r8834, ptr %t8835
  %r8836 = call i64 @rt_task_fail()
  store i64 %r8836, ptr %t8837
  %r8838 = load i64, ptr %t8837
  ret i64 %r8838
L8839:
  store i64 0, ptr %t8826
  br label %L8829
L8829:
  br label %L8660
L8661:
  ret i64 0
}
@train_zero = private constant [1 x i64] zeroinitializer

