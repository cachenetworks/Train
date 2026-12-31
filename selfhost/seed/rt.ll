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
define i64 @rt_peek8(i64 %a73) {
entry:
  %t147 = alloca i64
  %t149 = alloca i64
  %t153 = alloca i64
  store i64 %a73, ptr %t147
  %r148 = load i64, ptr %t147
  store i64 %r148, ptr %t149
  %r150 = load i64, ptr %t149
  %r151 = load i64, ptr %t149
  %r152 = call i64 @tr_peek8(i64 %r151)
  store i64 %r152, ptr %t153
  %r154 = load i64, ptr %t153
  ret i64 %r154
}
define i64 @rt_poke8(i64 %a74,i64 %a75) {
entry:
  %t155 = alloca i64
  %t156 = alloca i64
  %t158 = alloca i64
  %t161 = alloca i64
  store i64 %a74, ptr %t155
  store i64 %a75, ptr %t156
  %r157 = load i64, ptr %t155
  store i64 %r157, ptr %t158
  %r159 = load i64, ptr %t158
  %r160 = load i64, ptr %t156
  store i64 %r160, ptr %t161
  %r162 = load i64, ptr %t161
  %r163 = load i64, ptr %t158
  %r164 = load i64, ptr %t161
  call void @tr_poke8(i64 %r163, i64 %r164)
  ret i64 0
}
define i64 @rt_peek(i64 %a76) {
entry:
  %t165 = alloca i64
  %t167 = alloca i64
  %t171 = alloca i64
  store i64 %a76, ptr %t165
  %r166 = load i64, ptr %t165
  store i64 %r166, ptr %t167
  %r168 = load i64, ptr %t167
  %r169 = load i64, ptr %t167
  %r170 = call i64 @tr_peek64(i64 %r169)
  store i64 %r170, ptr %t171
  %r172 = load i64, ptr %t171
  ret i64 %r172
}
define i64 @rt_poke(i64 %a77,i64 %a78) {
entry:
  %t173 = alloca i64
  %t174 = alloca i64
  %t176 = alloca i64
  %t179 = alloca i64
  store i64 %a77, ptr %t173
  store i64 %a78, ptr %t174
  %r175 = load i64, ptr %t173
  store i64 %r175, ptr %t176
  %r177 = load i64, ptr %t176
  %r178 = load i64, ptr %t174
  store i64 %r178, ptr %t179
  %r180 = load i64, ptr %t179
  %r181 = load i64, ptr %t176
  %r182 = load i64, ptr %t179
  call void @tr_poke64(i64 %r181, i64 %r182)
  ret i64 0
}
define i64 @rt_at(i64 %a79,i64 %a80) {
entry:
  %t183 = alloca i64
  %t184 = alloca i64
  %t186 = alloca i64
  %t189 = alloca i64
  %t191 = alloca i64
  %t197 = alloca i64
  store i64 %a79, ptr %t183
  store i64 %a80, ptr %t184
  %r185 = load i64, ptr %t183
  store i64 %r185, ptr %t186
  %r187 = load i64, ptr %t186
  %r188 = load i64, ptr %t184
  store i64 %r188, ptr %t189
  %r190 = load i64, ptr %t189
  store i64 8, ptr %t191
  %r192 = load i64, ptr %t191
  %r193 = load i64, ptr %t186
  %r194 = load i64, ptr %t189
  %r195 = load i64, ptr %t191
  %r196 = call i64 @tr_at(i64 %r193, i64 %r194, i64 %r195)
  store i64 %r196, ptr %t197
  %r198 = load i64, ptr %t197
  ret i64 %r198
}
define i64 @rt_slot(i64 %a81,i64 %a82,i64 %a83) {
entry:
  %t199 = alloca i64
  %t200 = alloca i64
  %t201 = alloca i64
  %t203 = alloca i64
  %t206 = alloca i64
  %t209 = alloca i64
  %t215 = alloca i64
  store i64 %a81, ptr %t199
  store i64 %a82, ptr %t200
  store i64 %a83, ptr %t201
  %r202 = load i64, ptr %t199
  store i64 %r202, ptr %t203
  %r204 = load i64, ptr %t203
  %r205 = load i64, ptr %t200
  store i64 %r205, ptr %t206
  %r207 = load i64, ptr %t206
  %r208 = load i64, ptr %t201
  store i64 %r208, ptr %t209
  %r210 = load i64, ptr %t209
  %r211 = load i64, ptr %t203
  %r212 = load i64, ptr %t206
  %r213 = load i64, ptr %t209
  %r214 = call i64 @tr_at(i64 %r211, i64 %r212, i64 %r213)
  store i64 %r214, ptr %t215
  %r216 = load i64, ptr %t215
  ret i64 %r216
}
define i64 @rt_err(i64 %a84) {
entry:
  %t217 = alloca i64
  %t219 = alloca i64
  store i64 %a84, ptr %t217
  %r218 = load i64, ptr %t217
  store i64 %r218, ptr %t219
  %r220 = load i64, ptr %t219
  %r221 = load i64, ptr %t219
  call void @tr_err(i64 %r221)
  ret i64 0
}
define i64 @rt_quit(i64 %a85) {
entry:
  %t222 = alloca i64
  %t224 = alloca i64
  store i64 %a85, ptr %t222
  %r223 = load i64, ptr %t222
  store i64 %r223, ptr %t224
  %r225 = load i64, ptr %t224
  %r226 = load i64, ptr %t224
  %r227 = trunc i64 %r226 to i32
  call void @exit(i32 %r227)
  ret i64 0
}
define i64 @rt_st(i64 %a86) {
entry:
  %t228 = alloca i64
  %t230 = alloca i64
  %t232 = alloca i64
  %t234 = alloca i64
  %t237 = alloca i64
  %t240 = alloca i64
  %t243 = alloca i64
  store i64 %a86, ptr %t228
  %r229 = call i64 @tr_state()
  store i64 %r229, ptr %t230
  %r231 = load i64, ptr %t230
  store i64 %r231, ptr %t232
  %r233 = load i64, ptr %t232
  store i64 %r233, ptr %t234
  %r235 = load i64, ptr %t234
  %r236 = load i64, ptr %t228
  store i64 %r236, ptr %t237
  %r238 = load i64, ptr %t237
  %r239 = call i64 @rt_at(i64 %r235,i64 %r238)
  store i64 %r239, ptr %t240
  %r241 = load i64, ptr %t240
  %r242 = call i64 @rt_peek(i64 %r241)
  store i64 %r242, ptr %t243
  %r244 = load i64, ptr %t243
  ret i64 %r244
}
define i64 @rt_set_st(i64 %a87,i64 %a88) {
entry:
  %t245 = alloca i64
  %t246 = alloca i64
  %t248 = alloca i64
  %t250 = alloca i64
  %t252 = alloca i64
  %t255 = alloca i64
  %t258 = alloca i64
  %t261 = alloca i64
  %t264 = alloca i64
  store i64 %a87, ptr %t245
  store i64 %a88, ptr %t246
  %r247 = call i64 @tr_state()
  store i64 %r247, ptr %t248
  %r249 = load i64, ptr %t248
  store i64 %r249, ptr %t250
  %r251 = load i64, ptr %t250
  store i64 %r251, ptr %t252
  %r253 = load i64, ptr %t252
  %r254 = load i64, ptr %t245
  store i64 %r254, ptr %t255
  %r256 = load i64, ptr %t255
  %r257 = call i64 @rt_at(i64 %r253,i64 %r256)
  store i64 %r257, ptr %t258
  %r259 = load i64, ptr %t258
  %r260 = load i64, ptr %t246
  store i64 %r260, ptr %t261
  %r262 = load i64, ptr %t261
  %r263 = call i64 @rt_poke(i64 %r259,i64 %r262)
  store i64 %r263, ptr %t264
  ret i64 0
}
define i64 @rt_m_alloc() {
entry:
  %t265 = alloca i64
  %t268 = alloca i64
  %t269 = alloca i64
  %t272 = alloca i64
  %t273 = alloca i64
  %t276 = alloca i64
  %t277 = alloca i64
  %t280 = alloca i64
  %t281 = alloca i64
  %t284 = alloca i64
  %t285 = alloca i64
  %t288 = alloca i64
  %t289 = alloca i64
  %t292 = alloca i64
  %t293 = alloca i64
  %t296 = alloca i64
  %t297 = alloca i64
  %t300 = alloca i64
  %t301 = alloca i64
  %t304 = alloca i64
  %t305 = alloca i64
  %t308 = alloca i64
  %t309 = alloca i64
  %t312 = alloca i64
  %t313 = alloca i64
  %t316 = alloca i64
  %t317 = alloca i64
  %t320 = alloca i64
  %t321 = alloca i64
  %t324 = alloca i64
  %t325 = alloca i64
  %t328 = alloca i64
  %t329 = alloca i64
  %t332 = alloca i64
  store i64 97, ptr %t265
  %r266 = load i64, ptr %t265
  %r267 = call i64 @rt_err(i64 %r266)
  store i64 %r267, ptr %t268
  store i64 108, ptr %t269
  %r270 = load i64, ptr %t269
  %r271 = call i64 @rt_err(i64 %r270)
  store i64 %r271, ptr %t272
  store i64 108, ptr %t273
  %r274 = load i64, ptr %t273
  %r275 = call i64 @rt_err(i64 %r274)
  store i64 %r275, ptr %t276
  store i64 111, ptr %t277
  %r278 = load i64, ptr %t277
  %r279 = call i64 @rt_err(i64 %r278)
  store i64 %r279, ptr %t280
  store i64 99, ptr %t281
  %r282 = load i64, ptr %t281
  %r283 = call i64 @rt_err(i64 %r282)
  store i64 %r283, ptr %t284
  store i64 97, ptr %t285
  %r286 = load i64, ptr %t285
  %r287 = call i64 @rt_err(i64 %r286)
  store i64 %r287, ptr %t288
  store i64 116, ptr %t289
  %r290 = load i64, ptr %t289
  %r291 = call i64 @rt_err(i64 %r290)
  store i64 %r291, ptr %t292
  store i64 105, ptr %t293
  %r294 = load i64, ptr %t293
  %r295 = call i64 @rt_err(i64 %r294)
  store i64 %r295, ptr %t296
  store i64 111, ptr %t297
  %r298 = load i64, ptr %t297
  %r299 = call i64 @rt_err(i64 %r298)
  store i64 %r299, ptr %t300
  store i64 110, ptr %t301
  %r302 = load i64, ptr %t301
  %r303 = call i64 @rt_err(i64 %r302)
  store i64 %r303, ptr %t304
  store i64 32, ptr %t305
  %r306 = load i64, ptr %t305
  %r307 = call i64 @rt_err(i64 %r306)
  store i64 %r307, ptr %t308
  store i64 102, ptr %t309
  %r310 = load i64, ptr %t309
  %r311 = call i64 @rt_err(i64 %r310)
  store i64 %r311, ptr %t312
  store i64 97, ptr %t313
  %r314 = load i64, ptr %t313
  %r315 = call i64 @rt_err(i64 %r314)
  store i64 %r315, ptr %t316
  store i64 105, ptr %t317
  %r318 = load i64, ptr %t317
  %r319 = call i64 @rt_err(i64 %r318)
  store i64 %r319, ptr %t320
  store i64 108, ptr %t321
  %r322 = load i64, ptr %t321
  %r323 = call i64 @rt_err(i64 %r322)
  store i64 %r323, ptr %t324
  store i64 101, ptr %t325
  %r326 = load i64, ptr %t325
  %r327 = call i64 @rt_err(i64 %r326)
  store i64 %r327, ptr %t328
  store i64 100, ptr %t329
  %r330 = load i64, ptr %t329
  %r331 = call i64 @rt_err(i64 %r330)
  store i64 %r331, ptr %t332
  ret i64 0
}
define i64 @rt_m_drop_hook() {
entry:
  %t333 = alloca i64
  %t336 = alloca i64
  %t337 = alloca i64
  %t340 = alloca i64
  %t341 = alloca i64
  %t344 = alloca i64
  %t345 = alloca i64
  %t348 = alloca i64
  %t349 = alloca i64
  %t352 = alloca i64
  %t353 = alloca i64
  %t356 = alloca i64
  %t357 = alloca i64
  %t360 = alloca i64
  %t361 = alloca i64
  %t364 = alloca i64
  %t365 = alloca i64
  %t368 = alloca i64
  %t369 = alloca i64
  %t372 = alloca i64
  %t373 = alloca i64
  %t376 = alloca i64
  %t377 = alloca i64
  %t380 = alloca i64
  %t381 = alloca i64
  %t384 = alloca i64
  %t385 = alloca i64
  %t388 = alloca i64
  %t389 = alloca i64
  %t392 = alloca i64
  %t393 = alloca i64
  %t396 = alloca i64
  %t397 = alloca i64
  %t400 = alloca i64
  store i64 109, ptr %t333
  %r334 = load i64, ptr %t333
  %r335 = call i64 @rt_err(i64 %r334)
  store i64 %r335, ptr %t336
  store i64 105, ptr %t337
  %r338 = load i64, ptr %t337
  %r339 = call i64 @rt_err(i64 %r338)
  store i64 %r339, ptr %t340
  store i64 115, ptr %t341
  %r342 = load i64, ptr %t341
  %r343 = call i64 @rt_err(i64 %r342)
  store i64 %r343, ptr %t344
  store i64 115, ptr %t345
  %r346 = load i64, ptr %t345
  %r347 = call i64 @rt_err(i64 %r346)
  store i64 %r347, ptr %t348
  store i64 105, ptr %t349
  %r350 = load i64, ptr %t349
  %r351 = call i64 @rt_err(i64 %r350)
  store i64 %r351, ptr %t352
  store i64 110, ptr %t353
  %r354 = load i64, ptr %t353
  %r355 = call i64 @rt_err(i64 %r354)
  store i64 %r355, ptr %t356
  store i64 103, ptr %t357
  %r358 = load i64, ptr %t357
  %r359 = call i64 @rt_err(i64 %r358)
  store i64 %r359, ptr %t360
  store i64 32, ptr %t361
  %r362 = load i64, ptr %t361
  %r363 = call i64 @rt_err(i64 %r362)
  store i64 %r363, ptr %t364
  store i64 100, ptr %t365
  %r366 = load i64, ptr %t365
  %r367 = call i64 @rt_err(i64 %r366)
  store i64 %r367, ptr %t368
  store i64 114, ptr %t369
  %r370 = load i64, ptr %t369
  %r371 = call i64 @rt_err(i64 %r370)
  store i64 %r371, ptr %t372
  store i64 111, ptr %t373
  %r374 = load i64, ptr %t373
  %r375 = call i64 @rt_err(i64 %r374)
  store i64 %r375, ptr %t376
  store i64 112, ptr %t377
  %r378 = load i64, ptr %t377
  %r379 = call i64 @rt_err(i64 %r378)
  store i64 %r379, ptr %t380
  store i64 32, ptr %t381
  %r382 = load i64, ptr %t381
  %r383 = call i64 @rt_err(i64 %r382)
  store i64 %r383, ptr %t384
  store i64 104, ptr %t385
  %r386 = load i64, ptr %t385
  %r387 = call i64 @rt_err(i64 %r386)
  store i64 %r387, ptr %t388
  store i64 111, ptr %t389
  %r390 = load i64, ptr %t389
  %r391 = call i64 @rt_err(i64 %r390)
  store i64 %r391, ptr %t392
  store i64 111, ptr %t393
  %r394 = load i64, ptr %t393
  %r395 = call i64 @rt_err(i64 %r394)
  store i64 %r395, ptr %t396
  store i64 107, ptr %t397
  %r398 = load i64, ptr %t397
  %r399 = call i64 @rt_err(i64 %r398)
  store i64 %r399, ptr %t400
  ret i64 0
}
define i64 @rt_m_copy_hook() {
entry:
  %t401 = alloca i64
  %t404 = alloca i64
  %t405 = alloca i64
  %t408 = alloca i64
  %t409 = alloca i64
  %t412 = alloca i64
  %t413 = alloca i64
  %t416 = alloca i64
  %t417 = alloca i64
  %t420 = alloca i64
  %t421 = alloca i64
  %t424 = alloca i64
  %t425 = alloca i64
  %t428 = alloca i64
  %t429 = alloca i64
  %t432 = alloca i64
  %t433 = alloca i64
  %t436 = alloca i64
  %t437 = alloca i64
  %t440 = alloca i64
  %t441 = alloca i64
  %t444 = alloca i64
  %t445 = alloca i64
  %t448 = alloca i64
  %t449 = alloca i64
  %t452 = alloca i64
  %t453 = alloca i64
  %t456 = alloca i64
  %t457 = alloca i64
  %t460 = alloca i64
  %t461 = alloca i64
  %t464 = alloca i64
  %t465 = alloca i64
  %t468 = alloca i64
  store i64 109, ptr %t401
  %r402 = load i64, ptr %t401
  %r403 = call i64 @rt_err(i64 %r402)
  store i64 %r403, ptr %t404
  store i64 105, ptr %t405
  %r406 = load i64, ptr %t405
  %r407 = call i64 @rt_err(i64 %r406)
  store i64 %r407, ptr %t408
  store i64 115, ptr %t409
  %r410 = load i64, ptr %t409
  %r411 = call i64 @rt_err(i64 %r410)
  store i64 %r411, ptr %t412
  store i64 115, ptr %t413
  %r414 = load i64, ptr %t413
  %r415 = call i64 @rt_err(i64 %r414)
  store i64 %r415, ptr %t416
  store i64 105, ptr %t417
  %r418 = load i64, ptr %t417
  %r419 = call i64 @rt_err(i64 %r418)
  store i64 %r419, ptr %t420
  store i64 110, ptr %t421
  %r422 = load i64, ptr %t421
  %r423 = call i64 @rt_err(i64 %r422)
  store i64 %r423, ptr %t424
  store i64 103, ptr %t425
  %r426 = load i64, ptr %t425
  %r427 = call i64 @rt_err(i64 %r426)
  store i64 %r427, ptr %t428
  store i64 32, ptr %t429
  %r430 = load i64, ptr %t429
  %r431 = call i64 @rt_err(i64 %r430)
  store i64 %r431, ptr %t432
  store i64 99, ptr %t433
  %r434 = load i64, ptr %t433
  %r435 = call i64 @rt_err(i64 %r434)
  store i64 %r435, ptr %t436
  store i64 111, ptr %t437
  %r438 = load i64, ptr %t437
  %r439 = call i64 @rt_err(i64 %r438)
  store i64 %r439, ptr %t440
  store i64 112, ptr %t441
  %r442 = load i64, ptr %t441
  %r443 = call i64 @rt_err(i64 %r442)
  store i64 %r443, ptr %t444
  store i64 121, ptr %t445
  %r446 = load i64, ptr %t445
  %r447 = call i64 @rt_err(i64 %r446)
  store i64 %r447, ptr %t448
  store i64 32, ptr %t449
  %r450 = load i64, ptr %t449
  %r451 = call i64 @rt_err(i64 %r450)
  store i64 %r451, ptr %t452
  store i64 104, ptr %t453
  %r454 = load i64, ptr %t453
  %r455 = call i64 @rt_err(i64 %r454)
  store i64 %r455, ptr %t456
  store i64 111, ptr %t457
  %r458 = load i64, ptr %t457
  %r459 = call i64 @rt_err(i64 %r458)
  store i64 %r459, ptr %t460
  store i64 111, ptr %t461
  %r462 = load i64, ptr %t461
  %r463 = call i64 @rt_err(i64 %r462)
  store i64 %r463, ptr %t464
  store i64 107, ptr %t465
  %r466 = load i64, ptr %t465
  %r467 = call i64 @rt_err(i64 %r466)
  store i64 %r467, ptr %t468
  ret i64 0
}
define i64 @rt_m_vec_index() {
entry:
  %t469 = alloca i64
  %t472 = alloca i64
  %t473 = alloca i64
  %t476 = alloca i64
  %t477 = alloca i64
  %t480 = alloca i64
  %t481 = alloca i64
  %t484 = alloca i64
  %t485 = alloca i64
  %t488 = alloca i64
  %t489 = alloca i64
  %t492 = alloca i64
  %t493 = alloca i64
  %t496 = alloca i64
  %t497 = alloca i64
  %t500 = alloca i64
  %t501 = alloca i64
  %t504 = alloca i64
  %t505 = alloca i64
  %t508 = alloca i64
  %t509 = alloca i64
  %t512 = alloca i64
  %t513 = alloca i64
  %t516 = alloca i64
  %t517 = alloca i64
  %t520 = alloca i64
  %t521 = alloca i64
  %t524 = alloca i64
  %t525 = alloca i64
  %t528 = alloca i64
  %t529 = alloca i64
  %t532 = alloca i64
  %t533 = alloca i64
  %t536 = alloca i64
  %t537 = alloca i64
  %t540 = alloca i64
  %t541 = alloca i64
  %t544 = alloca i64
  %t545 = alloca i64
  %t548 = alloca i64
  %t549 = alloca i64
  %t552 = alloca i64
  %t553 = alloca i64
  %t556 = alloca i64
  store i64 118, ptr %t469
  %r470 = load i64, ptr %t469
  %r471 = call i64 @rt_err(i64 %r470)
  store i64 %r471, ptr %t472
  store i64 101, ptr %t473
  %r474 = load i64, ptr %t473
  %r475 = call i64 @rt_err(i64 %r474)
  store i64 %r475, ptr %t476
  store i64 99, ptr %t477
  %r478 = load i64, ptr %t477
  %r479 = call i64 @rt_err(i64 %r478)
  store i64 %r479, ptr %t480
  store i64 32, ptr %t481
  %r482 = load i64, ptr %t481
  %r483 = call i64 @rt_err(i64 %r482)
  store i64 %r483, ptr %t484
  store i64 105, ptr %t485
  %r486 = load i64, ptr %t485
  %r487 = call i64 @rt_err(i64 %r486)
  store i64 %r487, ptr %t488
  store i64 110, ptr %t489
  %r490 = load i64, ptr %t489
  %r491 = call i64 @rt_err(i64 %r490)
  store i64 %r491, ptr %t492
  store i64 100, ptr %t493
  %r494 = load i64, ptr %t493
  %r495 = call i64 @rt_err(i64 %r494)
  store i64 %r495, ptr %t496
  store i64 101, ptr %t497
  %r498 = load i64, ptr %t497
  %r499 = call i64 @rt_err(i64 %r498)
  store i64 %r499, ptr %t500
  store i64 120, ptr %t501
  %r502 = load i64, ptr %t501
  %r503 = call i64 @rt_err(i64 %r502)
  store i64 %r503, ptr %t504
  store i64 32, ptr %t505
  %r506 = load i64, ptr %t505
  %r507 = call i64 @rt_err(i64 %r506)
  store i64 %r507, ptr %t508
  store i64 111, ptr %t509
  %r510 = load i64, ptr %t509
  %r511 = call i64 @rt_err(i64 %r510)
  store i64 %r511, ptr %t512
  store i64 117, ptr %t513
  %r514 = load i64, ptr %t513
  %r515 = call i64 @rt_err(i64 %r514)
  store i64 %r515, ptr %t516
  store i64 116, ptr %t517
  %r518 = load i64, ptr %t517
  %r519 = call i64 @rt_err(i64 %r518)
  store i64 %r519, ptr %t520
  store i64 32, ptr %t521
  %r522 = load i64, ptr %t521
  %r523 = call i64 @rt_err(i64 %r522)
  store i64 %r523, ptr %t524
  store i64 111, ptr %t525
  %r526 = load i64, ptr %t525
  %r527 = call i64 @rt_err(i64 %r526)
  store i64 %r527, ptr %t528
  store i64 102, ptr %t529
  %r530 = load i64, ptr %t529
  %r531 = call i64 @rt_err(i64 %r530)
  store i64 %r531, ptr %t532
  store i64 32, ptr %t533
  %r534 = load i64, ptr %t533
  %r535 = call i64 @rt_err(i64 %r534)
  store i64 %r535, ptr %t536
  store i64 114, ptr %t537
  %r538 = load i64, ptr %t537
  %r539 = call i64 @rt_err(i64 %r538)
  store i64 %r539, ptr %t540
  store i64 97, ptr %t541
  %r542 = load i64, ptr %t541
  %r543 = call i64 @rt_err(i64 %r542)
  store i64 %r543, ptr %t544
  store i64 110, ptr %t545
  %r546 = load i64, ptr %t545
  %r547 = call i64 @rt_err(i64 %r546)
  store i64 %r547, ptr %t548
  store i64 103, ptr %t549
  %r550 = load i64, ptr %t549
  %r551 = call i64 @rt_err(i64 %r550)
  store i64 %r551, ptr %t552
  store i64 101, ptr %t553
  %r554 = load i64, ptr %t553
  %r555 = call i64 @rt_err(i64 %r554)
  store i64 %r555, ptr %t556
  ret i64 0
}
define i64 @rt_m_pop() {
entry:
  %t557 = alloca i64
  %t560 = alloca i64
  %t561 = alloca i64
  %t564 = alloca i64
  %t565 = alloca i64
  %t568 = alloca i64
  %t569 = alloca i64
  %t572 = alloca i64
  %t573 = alloca i64
  %t576 = alloca i64
  %t577 = alloca i64
  %t580 = alloca i64
  %t581 = alloca i64
  %t584 = alloca i64
  %t585 = alloca i64
  %t588 = alloca i64
  %t589 = alloca i64
  %t592 = alloca i64
  %t593 = alloca i64
  %t596 = alloca i64
  %t597 = alloca i64
  %t600 = alloca i64
  %t601 = alloca i64
  %t604 = alloca i64
  %t605 = alloca i64
  %t608 = alloca i64
  %t609 = alloca i64
  %t612 = alloca i64
  %t613 = alloca i64
  %t616 = alloca i64
  %t617 = alloca i64
  %t620 = alloca i64
  %t621 = alloca i64
  %t624 = alloca i64
  %t625 = alloca i64
  %t628 = alloca i64
  %t629 = alloca i64
  %t632 = alloca i64
  %t633 = alloca i64
  %t636 = alloca i64
  %t637 = alloca i64
  %t640 = alloca i64
  store i64 112, ptr %t557
  %r558 = load i64, ptr %t557
  %r559 = call i64 @rt_err(i64 %r558)
  store i64 %r559, ptr %t560
  store i64 111, ptr %t561
  %r562 = load i64, ptr %t561
  %r563 = call i64 @rt_err(i64 %r562)
  store i64 %r563, ptr %t564
  store i64 112, ptr %t565
  %r566 = load i64, ptr %t565
  %r567 = call i64 @rt_err(i64 %r566)
  store i64 %r567, ptr %t568
  store i64 32, ptr %t569
  %r570 = load i64, ptr %t569
  %r571 = call i64 @rt_err(i64 %r570)
  store i64 %r571, ptr %t572
  store i64 102, ptr %t573
  %r574 = load i64, ptr %t573
  %r575 = call i64 @rt_err(i64 %r574)
  store i64 %r575, ptr %t576
  store i64 114, ptr %t577
  %r578 = load i64, ptr %t577
  %r579 = call i64 @rt_err(i64 %r578)
  store i64 %r579, ptr %t580
  store i64 111, ptr %t581
  %r582 = load i64, ptr %t581
  %r583 = call i64 @rt_err(i64 %r582)
  store i64 %r583, ptr %t584
  store i64 109, ptr %t585
  %r586 = load i64, ptr %t585
  %r587 = call i64 @rt_err(i64 %r586)
  store i64 %r587, ptr %t588
  store i64 32, ptr %t589
  %r590 = load i64, ptr %t589
  %r591 = call i64 @rt_err(i64 %r590)
  store i64 %r591, ptr %t592
  store i64 101, ptr %t593
  %r594 = load i64, ptr %t593
  %r595 = call i64 @rt_err(i64 %r594)
  store i64 %r595, ptr %t596
  store i64 109, ptr %t597
  %r598 = load i64, ptr %t597
  %r599 = call i64 @rt_err(i64 %r598)
  store i64 %r599, ptr %t600
  store i64 112, ptr %t601
  %r602 = load i64, ptr %t601
  %r603 = call i64 @rt_err(i64 %r602)
  store i64 %r603, ptr %t604
  store i64 116, ptr %t605
  %r606 = load i64, ptr %t605
  %r607 = call i64 @rt_err(i64 %r606)
  store i64 %r607, ptr %t608
  store i64 121, ptr %t609
  %r610 = load i64, ptr %t609
  %r611 = call i64 @rt_err(i64 %r610)
  store i64 %r611, ptr %t612
  store i64 32, ptr %t613
  %r614 = load i64, ptr %t613
  %r615 = call i64 @rt_err(i64 %r614)
  store i64 %r615, ptr %t616
  store i64 118, ptr %t617
  %r618 = load i64, ptr %t617
  %r619 = call i64 @rt_err(i64 %r618)
  store i64 %r619, ptr %t620
  store i64 101, ptr %t621
  %r622 = load i64, ptr %t621
  %r623 = call i64 @rt_err(i64 %r622)
  store i64 %r623, ptr %t624
  store i64 99, ptr %t625
  %r626 = load i64, ptr %t625
  %r627 = call i64 @rt_err(i64 %r626)
  store i64 %r627, ptr %t628
  store i64 116, ptr %t629
  %r630 = load i64, ptr %t629
  %r631 = call i64 @rt_err(i64 %r630)
  store i64 %r631, ptr %t632
  store i64 111, ptr %t633
  %r634 = load i64, ptr %t633
  %r635 = call i64 @rt_err(i64 %r634)
  store i64 %r635, ptr %t636
  store i64 114, ptr %t637
  %r638 = load i64, ptr %t637
  %r639 = call i64 @rt_err(i64 %r638)
  store i64 %r639, ptr %t640
  ret i64 0
}
define i64 @rt_m_slice() {
entry:
  %t641 = alloca i64
  %t644 = alloca i64
  %t645 = alloca i64
  %t648 = alloca i64
  %t649 = alloca i64
  %t652 = alloca i64
  %t653 = alloca i64
  %t656 = alloca i64
  %t657 = alloca i64
  %t660 = alloca i64
  %t661 = alloca i64
  %t664 = alloca i64
  %t665 = alloca i64
  %t668 = alloca i64
  %t669 = alloca i64
  %t672 = alloca i64
  %t673 = alloca i64
  %t676 = alloca i64
  %t677 = alloca i64
  %t680 = alloca i64
  %t681 = alloca i64
  %t684 = alloca i64
  %t685 = alloca i64
  %t688 = alloca i64
  %t689 = alloca i64
  %t692 = alloca i64
  %t693 = alloca i64
  %t696 = alloca i64
  %t697 = alloca i64
  %t700 = alloca i64
  %t701 = alloca i64
  %t704 = alloca i64
  %t705 = alloca i64
  %t708 = alloca i64
  %t709 = alloca i64
  %t712 = alloca i64
  %t713 = alloca i64
  %t716 = alloca i64
  store i64 115, ptr %t641
  %r642 = load i64, ptr %t641
  %r643 = call i64 @rt_err(i64 %r642)
  store i64 %r643, ptr %t644
  store i64 108, ptr %t645
  %r646 = load i64, ptr %t645
  %r647 = call i64 @rt_err(i64 %r646)
  store i64 %r647, ptr %t648
  store i64 105, ptr %t649
  %r650 = load i64, ptr %t649
  %r651 = call i64 @rt_err(i64 %r650)
  store i64 %r651, ptr %t652
  store i64 99, ptr %t653
  %r654 = load i64, ptr %t653
  %r655 = call i64 @rt_err(i64 %r654)
  store i64 %r655, ptr %t656
  store i64 101, ptr %t657
  %r658 = load i64, ptr %t657
  %r659 = call i64 @rt_err(i64 %r658)
  store i64 %r659, ptr %t660
  store i64 32, ptr %t661
  %r662 = load i64, ptr %t661
  %r663 = call i64 @rt_err(i64 %r662)
  store i64 %r663, ptr %t664
  store i64 111, ptr %t665
  %r666 = load i64, ptr %t665
  %r667 = call i64 @rt_err(i64 %r666)
  store i64 %r667, ptr %t668
  store i64 117, ptr %t669
  %r670 = load i64, ptr %t669
  %r671 = call i64 @rt_err(i64 %r670)
  store i64 %r671, ptr %t672
  store i64 116, ptr %t673
  %r674 = load i64, ptr %t673
  %r675 = call i64 @rt_err(i64 %r674)
  store i64 %r675, ptr %t676
  store i64 32, ptr %t677
  %r678 = load i64, ptr %t677
  %r679 = call i64 @rt_err(i64 %r678)
  store i64 %r679, ptr %t680
  store i64 111, ptr %t681
  %r682 = load i64, ptr %t681
  %r683 = call i64 @rt_err(i64 %r682)
  store i64 %r683, ptr %t684
  store i64 102, ptr %t685
  %r686 = load i64, ptr %t685
  %r687 = call i64 @rt_err(i64 %r686)
  store i64 %r687, ptr %t688
  store i64 32, ptr %t689
  %r690 = load i64, ptr %t689
  %r691 = call i64 @rt_err(i64 %r690)
  store i64 %r691, ptr %t692
  store i64 98, ptr %t693
  %r694 = load i64, ptr %t693
  %r695 = call i64 @rt_err(i64 %r694)
  store i64 %r695, ptr %t696
  store i64 111, ptr %t697
  %r698 = load i64, ptr %t697
  %r699 = call i64 @rt_err(i64 %r698)
  store i64 %r699, ptr %t700
  store i64 117, ptr %t701
  %r702 = load i64, ptr %t701
  %r703 = call i64 @rt_err(i64 %r702)
  store i64 %r703, ptr %t704
  store i64 110, ptr %t705
  %r706 = load i64, ptr %t705
  %r707 = call i64 @rt_err(i64 %r706)
  store i64 %r707, ptr %t708
  store i64 100, ptr %t709
  %r710 = load i64, ptr %t709
  %r711 = call i64 @rt_err(i64 %r710)
  store i64 %r711, ptr %t712
  store i64 115, ptr %t713
  %r714 = load i64, ptr %t713
  %r715 = call i64 @rt_err(i64 %r714)
  store i64 %r715, ptr %t716
  ret i64 0
}
define i64 @rt_m_prefix() {
entry:
  call void @tr_panic_prefix()
  ret i64 0
}
define i64 @rt_m_stats_a() {
entry:
  %t717 = alloca i64
  %t720 = alloca i64
  %t721 = alloca i64
  %t724 = alloca i64
  %t725 = alloca i64
  %t728 = alloca i64
  %t729 = alloca i64
  %t732 = alloca i64
  %t733 = alloca i64
  %t736 = alloca i64
  %t737 = alloca i64
  %t740 = alloca i64
  %t741 = alloca i64
  %t744 = alloca i64
  %t745 = alloca i64
  %t748 = alloca i64
  %t749 = alloca i64
  %t752 = alloca i64
  %t753 = alloca i64
  %t756 = alloca i64
  %t757 = alloca i64
  %t760 = alloca i64
  %t761 = alloca i64
  %t764 = alloca i64
  %t765 = alloca i64
  %t768 = alloca i64
  %t769 = alloca i64
  %t772 = alloca i64
  %t773 = alloca i64
  %t776 = alloca i64
  %t777 = alloca i64
  %t780 = alloca i64
  %t781 = alloca i64
  %t784 = alloca i64
  %t785 = alloca i64
  %t788 = alloca i64
  %t789 = alloca i64
  %t792 = alloca i64
  %t793 = alloca i64
  %t796 = alloca i64
  %t797 = alloca i64
  %t800 = alloca i64
  %t801 = alloca i64
  %t804 = alloca i64
  %t805 = alloca i64
  %t808 = alloca i64
  %t809 = alloca i64
  %t812 = alloca i64
  %t813 = alloca i64
  %t816 = alloca i64
  %t817 = alloca i64
  %t820 = alloca i64
  store i64 116, ptr %t717
  %r718 = load i64, ptr %t717
  %r719 = call i64 @rt_err(i64 %r718)
  store i64 %r719, ptr %t720
  store i64 114, ptr %t721
  %r722 = load i64, ptr %t721
  %r723 = call i64 @rt_err(i64 %r722)
  store i64 %r723, ptr %t724
  store i64 97, ptr %t725
  %r726 = load i64, ptr %t725
  %r727 = call i64 @rt_err(i64 %r726)
  store i64 %r727, ptr %t728
  store i64 105, ptr %t729
  %r730 = load i64, ptr %t729
  %r731 = call i64 @rt_err(i64 %r730)
  store i64 %r731, ptr %t732
  store i64 110, ptr %t733
  %r734 = load i64, ptr %t733
  %r735 = call i64 @rt_err(i64 %r734)
  store i64 %r735, ptr %t736
  store i64 45, ptr %t737
  %r738 = load i64, ptr %t737
  %r739 = call i64 @rt_err(i64 %r738)
  store i64 %r739, ptr %t740
  store i64 115, ptr %t741
  %r742 = load i64, ptr %t741
  %r743 = call i64 @rt_err(i64 %r742)
  store i64 %r743, ptr %t744
  store i64 116, ptr %t745
  %r746 = load i64, ptr %t745
  %r747 = call i64 @rt_err(i64 %r746)
  store i64 %r747, ptr %t748
  store i64 97, ptr %t749
  %r750 = load i64, ptr %t749
  %r751 = call i64 @rt_err(i64 %r750)
  store i64 %r751, ptr %t752
  store i64 116, ptr %t753
  %r754 = load i64, ptr %t753
  %r755 = call i64 @rt_err(i64 %r754)
  store i64 %r755, ptr %t756
  store i64 115, ptr %t757
  %r758 = load i64, ptr %t757
  %r759 = call i64 @rt_err(i64 %r758)
  store i64 %r759, ptr %t760
  store i64 58, ptr %t761
  %r762 = load i64, ptr %t761
  %r763 = call i64 @rt_err(i64 %r762)
  store i64 %r763, ptr %t764
  store i64 32, ptr %t765
  %r766 = load i64, ptr %t765
  %r767 = call i64 @rt_err(i64 %r766)
  store i64 %r767, ptr %t768
  store i64 108, ptr %t769
  %r770 = load i64, ptr %t769
  %r771 = call i64 @rt_err(i64 %r770)
  store i64 %r771, ptr %t772
  store i64 105, ptr %t773
  %r774 = load i64, ptr %t773
  %r775 = call i64 @rt_err(i64 %r774)
  store i64 %r775, ptr %t776
  store i64 118, ptr %t777
  %r778 = load i64, ptr %t777
  %r779 = call i64 @rt_err(i64 %r778)
  store i64 %r779, ptr %t780
  store i64 101, ptr %t781
  %r782 = load i64, ptr %t781
  %r783 = call i64 @rt_err(i64 %r782)
  store i64 %r783, ptr %t784
  store i64 32, ptr %t785
  %r786 = load i64, ptr %t785
  %r787 = call i64 @rt_err(i64 %r786)
  store i64 %r787, ptr %t788
  store i64 115, ptr %t789
  %r790 = load i64, ptr %t789
  %r791 = call i64 @rt_err(i64 %r790)
  store i64 %r791, ptr %t792
  store i64 116, ptr %t793
  %r794 = load i64, ptr %t793
  %r795 = call i64 @rt_err(i64 %r794)
  store i64 %r795, ptr %t796
  store i64 114, ptr %t797
  %r798 = load i64, ptr %t797
  %r799 = call i64 @rt_err(i64 %r798)
  store i64 %r799, ptr %t800
  store i64 105, ptr %t801
  %r802 = load i64, ptr %t801
  %r803 = call i64 @rt_err(i64 %r802)
  store i64 %r803, ptr %t804
  store i64 110, ptr %t805
  %r806 = load i64, ptr %t805
  %r807 = call i64 @rt_err(i64 %r806)
  store i64 %r807, ptr %t808
  store i64 103, ptr %t809
  %r810 = load i64, ptr %t809
  %r811 = call i64 @rt_err(i64 %r810)
  store i64 %r811, ptr %t812
  store i64 115, ptr %t813
  %r814 = load i64, ptr %t813
  %r815 = call i64 @rt_err(i64 %r814)
  store i64 %r815, ptr %t816
  store i64 61, ptr %t817
  %r818 = load i64, ptr %t817
  %r819 = call i64 @rt_err(i64 %r818)
  store i64 %r819, ptr %t820
  ret i64 0
}
define i64 @rt_m_stats_b() {
entry:
  %t821 = alloca i64
  %t824 = alloca i64
  %t825 = alloca i64
  %t828 = alloca i64
  %t829 = alloca i64
  %t832 = alloca i64
  %t833 = alloca i64
  %t836 = alloca i64
  %t837 = alloca i64
  %t840 = alloca i64
  %t841 = alloca i64
  %t844 = alloca i64
  store i64 32, ptr %t821
  %r822 = load i64, ptr %t821
  %r823 = call i64 @rt_err(i64 %r822)
  store i64 %r823, ptr %t824
  store i64 118, ptr %t825
  %r826 = load i64, ptr %t825
  %r827 = call i64 @rt_err(i64 %r826)
  store i64 %r827, ptr %t828
  store i64 101, ptr %t829
  %r830 = load i64, ptr %t829
  %r831 = call i64 @rt_err(i64 %r830)
  store i64 %r831, ptr %t832
  store i64 99, ptr %t833
  %r834 = load i64, ptr %t833
  %r835 = call i64 @rt_err(i64 %r834)
  store i64 %r835, ptr %t836
  store i64 115, ptr %t837
  %r838 = load i64, ptr %t837
  %r839 = call i64 @rt_err(i64 %r838)
  store i64 %r839, ptr %t840
  store i64 61, ptr %t841
  %r842 = load i64, ptr %t841
  %r843 = call i64 @rt_err(i64 %r842)
  store i64 %r843, ptr %t844
  ret i64 0
}
define i64 @rt_m_stats_c() {
entry:
  %t845 = alloca i64
  %t848 = alloca i64
  %t849 = alloca i64
  %t852 = alloca i64
  %t853 = alloca i64
  %t856 = alloca i64
  %t857 = alloca i64
  %t860 = alloca i64
  %t861 = alloca i64
  %t864 = alloca i64
  %t865 = alloca i64
  %t868 = alloca i64
  %t869 = alloca i64
  %t872 = alloca i64
  store i64 32, ptr %t845
  %r846 = load i64, ptr %t845
  %r847 = call i64 @rt_err(i64 %r846)
  store i64 %r847, ptr %t848
  store i64 98, ptr %t849
  %r850 = load i64, ptr %t849
  %r851 = call i64 @rt_err(i64 %r850)
  store i64 %r851, ptr %t852
  store i64 111, ptr %t853
  %r854 = load i64, ptr %t853
  %r855 = call i64 @rt_err(i64 %r854)
  store i64 %r855, ptr %t856
  store i64 120, ptr %t857
  %r858 = load i64, ptr %t857
  %r859 = call i64 @rt_err(i64 %r858)
  store i64 %r859, ptr %t860
  store i64 101, ptr %t861
  %r862 = load i64, ptr %t861
  %r863 = call i64 @rt_err(i64 %r862)
  store i64 %r863, ptr %t864
  store i64 115, ptr %t865
  %r866 = load i64, ptr %t865
  %r867 = call i64 @rt_err(i64 %r866)
  store i64 %r867, ptr %t868
  store i64 61, ptr %t869
  %r870 = load i64, ptr %t869
  %r871 = call i64 @rt_err(i64 %r870)
  store i64 %r871, ptr %t872
  ret i64 0
}
define i64 @rt_m_stats_d() {
entry:
  %t873 = alloca i64
  %t876 = alloca i64
  %t877 = alloca i64
  %t880 = alloca i64
  %t881 = alloca i64
  %t884 = alloca i64
  %t885 = alloca i64
  %t888 = alloca i64
  %t889 = alloca i64
  %t892 = alloca i64
  %t893 = alloca i64
  %t896 = alloca i64
  %t897 = alloca i64
  %t900 = alloca i64
  %t901 = alloca i64
  %t904 = alloca i64
  %t905 = alloca i64
  %t908 = alloca i64
  %t909 = alloca i64
  %t912 = alloca i64
  %t913 = alloca i64
  %t916 = alloca i64
  %t917 = alloca i64
  %t920 = alloca i64
  %t921 = alloca i64
  %t924 = alloca i64
  %t925 = alloca i64
  %t928 = alloca i64
  store i64 32, ptr %t873
  %r874 = load i64, ptr %t873
  %r875 = call i64 @rt_err(i64 %r874)
  store i64 %r875, ptr %t876
  store i64 104, ptr %t877
  %r878 = load i64, ptr %t877
  %r879 = call i64 @rt_err(i64 %r878)
  store i64 %r879, ptr %t880
  store i64 105, ptr %t881
  %r882 = load i64, ptr %t881
  %r883 = call i64 @rt_err(i64 %r882)
  store i64 %r883, ptr %t884
  store i64 103, ptr %t885
  %r886 = load i64, ptr %t885
  %r887 = call i64 @rt_err(i64 %r886)
  store i64 %r887, ptr %t888
  store i64 104, ptr %t889
  %r890 = load i64, ptr %t889
  %r891 = call i64 @rt_err(i64 %r890)
  store i64 %r891, ptr %t892
  store i64 32, ptr %t893
  %r894 = load i64, ptr %t893
  %r895 = call i64 @rt_err(i64 %r894)
  store i64 %r895, ptr %t896
  store i64 115, ptr %t897
  %r898 = load i64, ptr %t897
  %r899 = call i64 @rt_err(i64 %r898)
  store i64 %r899, ptr %t900
  store i64 116, ptr %t901
  %r902 = load i64, ptr %t901
  %r903 = call i64 @rt_err(i64 %r902)
  store i64 %r903, ptr %t904
  store i64 114, ptr %t905
  %r906 = load i64, ptr %t905
  %r907 = call i64 @rt_err(i64 %r906)
  store i64 %r907, ptr %t908
  store i64 105, ptr %t909
  %r910 = load i64, ptr %t909
  %r911 = call i64 @rt_err(i64 %r910)
  store i64 %r911, ptr %t912
  store i64 110, ptr %t913
  %r914 = load i64, ptr %t913
  %r915 = call i64 @rt_err(i64 %r914)
  store i64 %r915, ptr %t916
  store i64 103, ptr %t917
  %r918 = load i64, ptr %t917
  %r919 = call i64 @rt_err(i64 %r918)
  store i64 %r919, ptr %t920
  store i64 115, ptr %t921
  %r922 = load i64, ptr %t921
  %r923 = call i64 @rt_err(i64 %r922)
  store i64 %r923, ptr %t924
  store i64 61, ptr %t925
  %r926 = load i64, ptr %t925
  %r927 = call i64 @rt_err(i64 %r926)
  store i64 %r927, ptr %t928
  ret i64 0
}
define i64 @rt_err_cstr(i64 %a89) {
entry:
  %t929 = alloca i64
  %t931 = alloca i64
  %t933 = alloca i64
  %t937 = alloca i64
  %t940 = alloca i64
  %t942 = alloca i64
  %t944 = alloca i64
  %t945 = alloca i64
  %t950 = alloca i64
  %t953 = alloca i64
  %t959 = alloca i64
  %t962 = alloca i64
  %t963 = alloca i64
  %t967 = alloca i64
  store i64 %a89, ptr %t929
  %r930 = load i64, ptr %t929
  store i64 %r930, ptr %t931
  %r932 = load i64, ptr %t931
  store i64 %r932, ptr %t933
  br label %L934
L934:
  %r936 = load i64, ptr %t933
  store i64 %r936, ptr %t937
  %r938 = load i64, ptr %t937
  %r939 = call i64 @rt_peek8(i64 %r938)
  store i64 %r939, ptr %t940
  %r941 = load i64, ptr %t940
  store i64 %r941, ptr %t942
  %r943 = load i64, ptr %t942
  store i64 %r943, ptr %t944
  store i64 0, ptr %t945
  %r946 = load i64, ptr %t944
  %r947 = load i64, ptr %t945
  %r948 = icmp eq i64 %r946, %r947
  %r949 = zext i1 %r948 to i64
  store i64 %r949, ptr %t950
  %r951 = load i64, ptr %t950
  %r952 = icmp ne i64 %r951, 0
  store i64 zeroinitializer, ptr %t953
  br i1 %r952, label %L954, label %L956
L954:
  br label %L935
L957:
  store i64 0, ptr %t953
  br label %L956
L956:
  %r958 = load i64, ptr %t942
  store i64 %r958, ptr %t959
  %r960 = load i64, ptr %t959
  %r961 = call i64 @rt_err(i64 %r960)
  store i64 %r961, ptr %t962
  store i64 1, ptr %t963
  %r964 = load i64, ptr %t933
  %r965 = load i64, ptr %t963
  %r966 = call i64 @rt_add(i64 %r964, i64 %r965)
  store i64 %r966, ptr %t967
  %r968 = load i64, ptr %t967
  store i64 %r968, ptr %t933
  br label %L934
L935:
  ret i64 0
}
define i64 @rt_err_int(i64 %a90) {
entry:
  %t969 = alloca i64
  %t971 = alloca i64
  %t972 = alloca i64
  %t977 = alloca i64
  %t984 = alloca i64
  %t987 = alloca i64
  %t989 = alloca i64
  %t990 = alloca i64
  %t995 = alloca i64
  %t1003 = alloca i64
  %t1004 = alloca i64
  %t1008 = alloca i64
  %t1011 = alloca i64
  %t998 = alloca i64
  %t1012 = alloca i64
  %t1014 = alloca i64
  %t1015 = alloca i64
  %t1019 = alloca i64
  %t1023 = alloca i64
  %t1026 = alloca i64
  %t980 = alloca i64
  %t1029 = alloca i64
  %t1030 = alloca i64
  %t1035 = alloca i64
  %t1043 = alloca i64
  %t1044 = alloca i64
  %t1048 = alloca i64
  %t1051 = alloca i64
  %t1038 = alloca i64
  %t1052 = alloca i64
  %t1054 = alloca i64
  %t1055 = alloca i64
  %t1059 = alloca i64
  %t1063 = alloca i64
  %t1066 = alloca i64
  store i64 %a90, ptr %t969
  %r970 = load i64, ptr %t969
  store i64 %r970, ptr %t971
  store i64 0, ptr %t972
  %r973 = load i64, ptr %t971
  %r974 = load i64, ptr %t972
  %r975 = icmp slt i64 %r973, %r974
  %r976 = zext i1 %r975 to i64
  store i64 %r976, ptr %t977
  %r978 = load i64, ptr %t977
  %r979 = icmp ne i64 %r978, 0
  store i64 zeroinitializer, ptr %t980
  br i1 %r979, label %L981, label %L983
L981:
  store i64 45, ptr %t984
  %r985 = load i64, ptr %t984
  %r986 = call i64 @rt_err(i64 %r985)
  store i64 %r986, ptr %t987
  %r988 = load i64, ptr %t969
  store i64 %r988, ptr %t989
  store i64 -10, ptr %t990
  %r991 = load i64, ptr %t989
  %r992 = load i64, ptr %t990
  %r993 = icmp sle i64 %r991, %r992
  %r994 = zext i1 %r993 to i64
  store i64 %r994, ptr %t995
  %r996 = load i64, ptr %t995
  %r997 = icmp ne i64 %r996, 0
  store i64 zeroinitializer, ptr %t998
  br i1 %r997, label %L999, label %L1001
L999:
  %r1002 = load i64, ptr %t969
  store i64 %r1002, ptr %t1003
  store i64 10, ptr %t1004
  %r1005 = load i64, ptr %t1003
  %r1006 = load i64, ptr %t1004
  %r1007 = call i64 @rt_wquotient(i64 %r1005, i64 %r1006, i64 7)
  store i64 %r1007, ptr %t1008
  %r1009 = load i64, ptr %t1008
  %r1010 = call i64 @rt_err_digits_neg(i64 %r1009)
  store i64 %r1010, ptr %t1011
  store i64 0, ptr %t998
  br label %L1001
L1001:
  store i64 48, ptr %t1012
  %r1013 = load i64, ptr %t969
  store i64 %r1013, ptr %t1014
  store i64 10, ptr %t1015
  %r1016 = load i64, ptr %t1014
  %r1017 = load i64, ptr %t1015
  %r1018 = call i64 @rt_wremainder(i64 %r1016, i64 %r1017, i64 7)
  store i64 %r1018, ptr %t1019
  %r1020 = load i64, ptr %t1012
  %r1021 = load i64, ptr %t1019
  %r1022 = call i64 @rt_sub(i64 %r1020, i64 %r1021)
  store i64 %r1022, ptr %t1023
  %r1024 = load i64, ptr %t1023
  %r1025 = call i64 @rt_err(i64 %r1024)
  store i64 %r1025, ptr %t1026
  ret i64 0
L1027:
  store i64 0, ptr %t980
  br label %L983
L983:
  %r1028 = load i64, ptr %t969
  store i64 %r1028, ptr %t1029
  store i64 10, ptr %t1030
  %r1031 = load i64, ptr %t1029
  %r1032 = load i64, ptr %t1030
  %r1033 = icmp sge i64 %r1031, %r1032
  %r1034 = zext i1 %r1033 to i64
  store i64 %r1034, ptr %t1035
  %r1036 = load i64, ptr %t1035
  %r1037 = icmp ne i64 %r1036, 0
  store i64 zeroinitializer, ptr %t1038
  br i1 %r1037, label %L1039, label %L1041
L1039:
  %r1042 = load i64, ptr %t969
  store i64 %r1042, ptr %t1043
  store i64 10, ptr %t1044
  %r1045 = load i64, ptr %t1043
  %r1046 = load i64, ptr %t1044
  %r1047 = call i64 @rt_wquotient(i64 %r1045, i64 %r1046, i64 7)
  store i64 %r1047, ptr %t1048
  %r1049 = load i64, ptr %t1048
  %r1050 = call i64 @rt_err_int(i64 %r1049)
  store i64 %r1050, ptr %t1051
  store i64 0, ptr %t1038
  br label %L1041
L1041:
  store i64 48, ptr %t1052
  %r1053 = load i64, ptr %t969
  store i64 %r1053, ptr %t1054
  store i64 10, ptr %t1055
  %r1056 = load i64, ptr %t1054
  %r1057 = load i64, ptr %t1055
  %r1058 = call i64 @rt_wremainder(i64 %r1056, i64 %r1057, i64 7)
  store i64 %r1058, ptr %t1059
  %r1060 = load i64, ptr %t1052
  %r1061 = load i64, ptr %t1059
  %r1062 = call i64 @rt_add(i64 %r1060, i64 %r1061)
  store i64 %r1062, ptr %t1063
  %r1064 = load i64, ptr %t1063
  %r1065 = call i64 @rt_err(i64 %r1064)
  store i64 %r1065, ptr %t1066
  ret i64 0
}
define i64 @rt_err_digits_neg(i64 %a91) {
entry:
  %t1067 = alloca i64
  %t1069 = alloca i64
  %t1070 = alloca i64
  %t1075 = alloca i64
  %t1083 = alloca i64
  %t1084 = alloca i64
  %t1088 = alloca i64
  %t1091 = alloca i64
  %t1078 = alloca i64
  %t1092 = alloca i64
  %t1094 = alloca i64
  %t1095 = alloca i64
  %t1099 = alloca i64
  %t1103 = alloca i64
  %t1106 = alloca i64
  store i64 %a91, ptr %t1067
  %r1068 = load i64, ptr %t1067
  store i64 %r1068, ptr %t1069
  store i64 -10, ptr %t1070
  %r1071 = load i64, ptr %t1069
  %r1072 = load i64, ptr %t1070
  %r1073 = icmp sle i64 %r1071, %r1072
  %r1074 = zext i1 %r1073 to i64
  store i64 %r1074, ptr %t1075
  %r1076 = load i64, ptr %t1075
  %r1077 = icmp ne i64 %r1076, 0
  store i64 zeroinitializer, ptr %t1078
  br i1 %r1077, label %L1079, label %L1081
L1079:
  %r1082 = load i64, ptr %t1067
  store i64 %r1082, ptr %t1083
  store i64 10, ptr %t1084
  %r1085 = load i64, ptr %t1083
  %r1086 = load i64, ptr %t1084
  %r1087 = call i64 @rt_wquotient(i64 %r1085, i64 %r1086, i64 7)
  store i64 %r1087, ptr %t1088
  %r1089 = load i64, ptr %t1088
  %r1090 = call i64 @rt_err_digits_neg(i64 %r1089)
  store i64 %r1090, ptr %t1091
  store i64 0, ptr %t1078
  br label %L1081
L1081:
  store i64 48, ptr %t1092
  %r1093 = load i64, ptr %t1067
  store i64 %r1093, ptr %t1094
  store i64 10, ptr %t1095
  %r1096 = load i64, ptr %t1094
  %r1097 = load i64, ptr %t1095
  %r1098 = call i64 @rt_wremainder(i64 %r1096, i64 %r1097, i64 7)
  store i64 %r1098, ptr %t1099
  %r1100 = load i64, ptr %t1092
  %r1101 = load i64, ptr %t1099
  %r1102 = call i64 @rt_sub(i64 %r1100, i64 %r1101)
  store i64 %r1102, ptr %t1103
  %r1104 = load i64, ptr %t1103
  %r1105 = call i64 @rt_err(i64 %r1104)
  store i64 %r1105, ptr %t1106
  ret i64 0
}
define i64 @rt_die() {
entry:
  %t1107 = alloca i64
  %t1110 = alloca i64
  %t1111 = alloca i64
  %t1114 = alloca i64
  %t1115 = alloca i64
  store i64 10, ptr %t1107
  %r1108 = load i64, ptr %t1107
  %r1109 = call i64 @rt_err(i64 %r1108)
  store i64 %r1109, ptr %t1110
  store i64 101, ptr %t1111
  %r1112 = load i64, ptr %t1111
  %r1113 = call i64 @rt_quit(i64 %r1112)
  store i64 %r1113, ptr %t1114
  store i64 0, ptr %t1115
  %r1116 = load i64, ptr %t1115
  ret i64 %r1116
}
define i64 @rt_panic_train(i64 %a92) {
entry:
  %t1117 = alloca i64
  %t1119 = alloca i64
  %t1121 = alloca i64
  %t1124 = alloca i64
  %t1126 = alloca i64
  store i64 %a92, ptr %t1117
  %r1118 = call i64 @rt_m_prefix()
  store i64 %r1118, ptr %t1119
  %r1120 = load i64, ptr %t1117
  store i64 %r1120, ptr %t1121
  %r1122 = load i64, ptr %t1121
  %r1123 = call i64 @rt_err_cstr(i64 %r1122)
  store i64 %r1123, ptr %t1124
  %r1125 = call i64 @rt_die()
  store i64 %r1125, ptr %t1126
  %r1127 = load i64, ptr %t1126
  ret i64 %r1127
}
define i64 @rt_demand(i64 %a93,i64 %a94) {
entry:
  %t1128 = alloca i64
  %t1129 = alloca i64
  %t1131 = alloca i64
  %t1132 = alloca i64
  %t1137 = alloca i64
  %t1144 = alloca i64
  %t1140 = alloca i64
  %t1148 = alloca i64
  %t1151 = alloca i64
  store i64 %a93, ptr %t1128
  store i64 %a94, ptr %t1129
  %r1130 = load i64, ptr %t1128
  store i64 %r1130, ptr %t1131
  store i64 0, ptr %t1132
  %r1133 = load i64, ptr %t1131
  %r1134 = load i64, ptr %t1132
  %r1135 = icmp ne i64 %r1133, %r1134
  %r1136 = zext i1 %r1135 to i64
  store i64 %r1136, ptr %t1137
  %r1138 = load i64, ptr %t1137
  %r1139 = icmp ne i64 %r1138, 0
  store i64 zeroinitializer, ptr %t1140
  br i1 %r1139, label %L1141, label %L1143
L1141:
  store i64 0, ptr %t1144
  %r1145 = load i64, ptr %t1144
  ret i64 %r1145
L1146:
  store i64 0, ptr %t1140
  br label %L1143
L1143:
  %r1147 = load i64, ptr %t1129
  store i64 %r1147, ptr %t1148
  %r1149 = load i64, ptr %t1148
  %r1150 = call i64 @rt_panic_train(i64 %r1149)
  store i64 %r1150, ptr %t1151
  %r1152 = load i64, ptr %t1151
  ret i64 %r1152
}
define i64 @rt_sv_fail() {
entry:
  %t1154 = alloca i64
  %t1156 = alloca i64
  %t1158 = alloca i64
  %r1153 = call i64 @rt_m_prefix()
  store i64 %r1153, ptr %t1154
  %r1155 = call i64 @rt_m_alloc()
  store i64 %r1155, ptr %t1156
  %r1157 = call i64 @rt_die()
  store i64 %r1157, ptr %t1158
  %r1159 = load i64, ptr %t1158
  ret i64 %r1159
}
define i64 @rt_max_word() {
entry:
  %t1160 = alloca i64
  store i64 9223372036854775807, ptr %t1160
  %r1161 = load i64, ptr %t1160
  ret i64 %r1161
}
define i64 @rt_grown_cap(i64 %a95,i64 %a96,i64 %a97) {
entry:
  %t1162 = alloca i64
  %t1163 = alloca i64
  %t1164 = alloca i64
  %t1166 = alloca i64
  %t1168 = alloca i64
  %t1170 = alloca i64
  %t1172 = alloca i64
  %t1177 = alloca i64
  %t1185 = alloca i64
  %t1180 = alloca i64
  %t1191 = alloca i64
  %t1193 = alloca i64
  %t1198 = alloca i64
  %t1202 = alloca i64
  %t1204 = alloca i64
  %t1205 = alloca i64
  %t1209 = alloca i64
  %t1214 = alloca i64
  %t1222 = alloca i64
  %t1217 = alloca i64
  %t1223 = alloca i64
  %t1227 = alloca i64
  %t1230 = alloca i64
  store i64 %a95, ptr %t1162
  store i64 %a96, ptr %t1163
  store i64 %a97, ptr %t1164
  %r1165 = load i64, ptr %t1162
  store i64 %r1165, ptr %t1166
  %r1167 = load i64, ptr %t1166
  store i64 %r1167, ptr %t1168
  %r1169 = load i64, ptr %t1168
  store i64 %r1169, ptr %t1170
  %r1171 = load i64, ptr %t1164
  store i64 %r1171, ptr %t1172
  %r1173 = load i64, ptr %t1170
  %r1174 = load i64, ptr %t1172
  %r1175 = icmp slt i64 %r1173, %r1174
  %r1176 = zext i1 %r1175 to i64
  store i64 %r1176, ptr %t1177
  %r1178 = load i64, ptr %t1177
  %r1179 = icmp ne i64 %r1178, 0
  store i64 zeroinitializer, ptr %t1180
  br i1 %r1179, label %L1181, label %L1183
L1181:
  %r1184 = load i64, ptr %t1164
  store i64 %r1184, ptr %t1185
  %r1186 = load i64, ptr %t1185
  store i64 %r1186, ptr %t1168
  store i64 0, ptr %t1180
  br label %L1183
L1183:
  br label %L1187
L1187:
  %r1190 = load i64, ptr %t1168
  store i64 %r1190, ptr %t1191
  %r1192 = load i64, ptr %t1163
  store i64 %r1192, ptr %t1193
  %r1194 = load i64, ptr %t1191
  %r1195 = load i64, ptr %t1193
  %r1196 = icmp slt i64 %r1194, %r1195
  %r1197 = zext i1 %r1196 to i64
  store i64 %r1197, ptr %t1198
  %r1199 = load i64, ptr %t1198
  %r1200 = icmp ne i64 %r1199, 0
  br i1 %r1200, label %L1188, label %L1189
L1188:
  %r1201 = load i64, ptr %t1168
  store i64 %r1201, ptr %t1202
  %r1203 = call i64 @rt_max_word()
  store i64 %r1203, ptr %t1204
  store i64 2, ptr %t1205
  %r1206 = load i64, ptr %t1204
  %r1207 = load i64, ptr %t1205
  %r1208 = call i64 @rt_wquotient(i64 %r1206, i64 %r1207, i64 7)
  store i64 %r1208, ptr %t1209
  %r1210 = load i64, ptr %t1202
  %r1211 = load i64, ptr %t1209
  %r1212 = icmp sgt i64 %r1210, %r1211
  %r1213 = zext i1 %r1212 to i64
  store i64 %r1213, ptr %t1214
  %r1215 = load i64, ptr %t1214
  %r1216 = icmp ne i64 %r1215, 0
  store i64 zeroinitializer, ptr %t1217
  br i1 %r1216, label %L1218, label %L1220
L1218:
  %r1221 = call i64 @rt_sv_fail()
  store i64 %r1221, ptr %t1222
  store i64 0, ptr %t1217
  br label %L1220
L1220:
  store i64 2, ptr %t1223
  %r1224 = load i64, ptr %t1168
  %r1225 = load i64, ptr %t1223
  %r1226 = call i64 @rt_mul(i64 %r1224, i64 %r1225)
  store i64 %r1226, ptr %t1227
  %r1228 = load i64, ptr %t1227
  store i64 %r1228, ptr %t1168
  br label %L1187
L1189:
  %r1229 = load i64, ptr %t1168
  store i64 %r1229, ptr %t1230
  %r1231 = load i64, ptr %t1230
  ret i64 %r1231
}
define i64 @rt_resize(i64 %a98,i64 %a99) {
entry:
  %t1232 = alloca i64
  %t1233 = alloca i64
  %t1235 = alloca i64
  %t1238 = alloca i64
  %t1243 = alloca i64
  %t1245 = alloca i64
  %t1247 = alloca i64
  %t1248 = alloca i64
  %t1253 = alloca i64
  %t1261 = alloca i64
  %t1256 = alloca i64
  %t1263 = alloca i64
  store i64 %a98, ptr %t1232
  store i64 %a99, ptr %t1233
  %r1234 = load i64, ptr %t1232
  store i64 %r1234, ptr %t1235
  %r1236 = load i64, ptr %t1235
  %r1237 = load i64, ptr %t1233
  store i64 %r1237, ptr %t1238
  %r1239 = load i64, ptr %t1238
  %r1240 = load i64, ptr %t1235
  %r1241 = load i64, ptr %t1238
  %r1242 = call i64 @realloc(i64 %r1240, i64 %r1241)
  store i64 %r1242, ptr %t1243
  %r1244 = load i64, ptr %t1243
  store i64 %r1244, ptr %t1245
  %r1246 = load i64, ptr %t1245
  store i64 %r1246, ptr %t1247
  store i64 0, ptr %t1248
  %r1249 = load i64, ptr %t1247
  %r1250 = load i64, ptr %t1248
  %r1251 = icmp eq i64 %r1249, %r1250
  %r1252 = zext i1 %r1251 to i64
  store i64 %r1252, ptr %t1253
  %r1254 = load i64, ptr %t1253
  %r1255 = icmp ne i64 %r1254, 0
  store i64 zeroinitializer, ptr %t1256
  br i1 %r1255, label %L1257, label %L1259
L1257:
  %r1260 = call i64 @rt_sv_fail()
  store i64 %r1260, ptr %t1261
  store i64 0, ptr %t1256
  br label %L1259
L1259:
  %r1262 = load i64, ptr %t1245
  store i64 %r1262, ptr %t1263
  %r1264 = load i64, ptr %t1263
  ret i64 %r1264
}
define i64 @rt_s_slot(i64 %a100) {
entry:
  %t1265 = alloca i64
  %t1266 = alloca i64
  %t1269 = alloca i64
  %t1272 = alloca i64
  %t1274 = alloca i64
  %t1277 = alloca i64
  store i64 %a100, ptr %t1265
  store i64 0, ptr %t1266
  %r1267 = load i64, ptr %t1266
  %r1268 = call i64 @rt_st(i64 %r1267)
  store i64 %r1268, ptr %t1269
  %r1270 = load i64, ptr %t1269
  %r1271 = load i64, ptr %t1265
  store i64 %r1271, ptr %t1272
  %r1273 = load i64, ptr %t1272
  store i64 24, ptr %t1274
  %r1275 = load i64, ptr %t1274
  %r1276 = call i64 @rt_slot(i64 %r1270,i64 %r1273,i64 %r1275)
  store i64 %r1276, ptr %t1277
  %r1278 = load i64, ptr %t1277
  ret i64 %r1278
}
define i64 @rt_sv_handle() {
entry:
  %t1279 = alloca i64
  %t1281 = alloca i64
  %t1284 = alloca i64
  %t1285 = alloca i64
  %t1289 = alloca i64
  %t1292 = alloca i64
  %t1293 = alloca i64
  %t1296 = alloca i64
  %t1297 = alloca i64
  %t1301 = alloca i64
  %t1303 = alloca i64
  %t1305 = alloca i64
  %t1306 = alloca i64
  %t1311 = alloca i64
  %t1319 = alloca i64
  %t1322 = alloca i64
  %t1324 = alloca i64
  %t1325 = alloca i64
  %t1328 = alloca i64
  %t1331 = alloca i64
  %t1332 = alloca i64
  %t1336 = alloca i64
  %t1339 = alloca i64
  %t1341 = alloca i64
  %t1345 = alloca i64
  %t1314 = alloca i64
  %t1348 = alloca i64
  %t1351 = alloca i64
  %t1352 = alloca i64
  %t1355 = alloca i64
  %t1360 = alloca i64
  %t1367 = alloca i64
  %t1370 = alloca i64
  %t1371 = alloca i64
  %t1375 = alloca i64
  %t1377 = alloca i64
  %t1378 = alloca i64
  %t1381 = alloca i64
  %t1382 = alloca i64
  %t1387 = alloca i64
  %t1394 = alloca i64
  %t1390 = alloca i64
  %t1397 = alloca i64
  %t1399 = alloca i64
  %t1400 = alloca i64
  %t1404 = alloca i64
  %t1409 = alloca i64
  %t1417 = alloca i64
  %t1412 = alloca i64
  %t1418 = alloca i64
  %t1420 = alloca i64
  %t1423 = alloca i64
  %t1426 = alloca i64
  %t1427 = alloca i64
  %t1431 = alloca i64
  %t1434 = alloca i64
  %t1437 = alloca i64
  %t1438 = alloca i64
  %t1441 = alloca i64
  %t1444 = alloca i64
  %t1363 = alloca i64
  %t1445 = alloca i64
  %t1448 = alloca i64
  %t1450 = alloca i64
  %t1452 = alloca i64
  %t1455 = alloca i64
  %t1457 = alloca i64
  %t1459 = alloca i64
  %t1462 = alloca i64
  %t1465 = alloca i64
  %t1466 = alloca i64
  %t1470 = alloca i64
  %t1473 = alloca i64
  %t1475 = alloca i64
  store i64 4, ptr %t1279
  %r1280 = load i64, ptr %t1279
  store i64 4, ptr %t1281
  %r1282 = load i64, ptr %t1281
  %r1283 = call i64 @rt_st(i64 %r1282)
  store i64 %r1283, ptr %t1284
  store i64 1, ptr %t1285
  %r1286 = load i64, ptr %t1284
  %r1287 = load i64, ptr %t1285
  %r1288 = call i64 @rt_add(i64 %r1286, i64 %r1287)
  store i64 %r1288, ptr %t1289
  %r1290 = load i64, ptr %t1289
  %r1291 = call i64 @rt_set_st(i64 %r1280,i64 %r1290)
  store i64 %r1291, ptr %t1292
  store i64 3, ptr %t1293
  %r1294 = load i64, ptr %t1293
  %r1295 = call i64 @rt_st(i64 %r1294)
  store i64 %r1295, ptr %t1296
  store i64 1, ptr %t1297
  %r1298 = load i64, ptr %t1296
  %r1299 = load i64, ptr %t1297
  %r1300 = call i64 @rt_sub(i64 %r1298, i64 %r1299)
  store i64 %r1300, ptr %t1301
  %r1302 = load i64, ptr %t1301
  store i64 %r1302, ptr %t1303
  %r1304 = load i64, ptr %t1303
  store i64 %r1304, ptr %t1305
  store i64 0, ptr %t1306
  %r1307 = load i64, ptr %t1305
  %r1308 = load i64, ptr %t1306
  %r1309 = icmp sge i64 %r1307, %r1308
  %r1310 = zext i1 %r1309 to i64
  store i64 %r1310, ptr %t1311
  %r1312 = load i64, ptr %t1311
  %r1313 = icmp ne i64 %r1312, 0
  store i64 zeroinitializer, ptr %t1314
  br i1 %r1313, label %L1315, label %L1317
L1315:
  %r1318 = load i64, ptr %t1303
  store i64 %r1318, ptr %t1319
  %r1320 = load i64, ptr %t1319
  %r1321 = call i64 @rt_s_slot(i64 %r1320)
  store i64 %r1321, ptr %t1322
  %r1323 = load i64, ptr %t1322
  store i64 %r1323, ptr %t1324
  store i64 3, ptr %t1325
  %r1326 = load i64, ptr %t1325
  %r1327 = load i64, ptr %t1324
  store i64 %r1327, ptr %t1328
  %r1329 = load i64, ptr %t1328
  %r1330 = call i64 @rt_peek(i64 %r1329)
  store i64 %r1330, ptr %t1331
  store i64 1, ptr %t1332
  %r1333 = load i64, ptr %t1331
  %r1334 = load i64, ptr %t1332
  %r1335 = call i64 @rt_add(i64 %r1333, i64 %r1334)
  store i64 %r1335, ptr %t1336
  %r1337 = load i64, ptr %t1336
  %r1338 = call i64 @rt_set_st(i64 %r1326,i64 %r1337)
  store i64 %r1338, ptr %t1339
  %r1340 = load i64, ptr %t1324
  store i64 %r1340, ptr %t1341
  %r1342 = load i64, ptr %t1341
  %r1343 = load i64, ptr %t1341
  call void @tr_str_cache_take(i64 %r1343)
  %r1344 = load i64, ptr %t1303
  store i64 %r1344, ptr %t1345
  %r1346 = load i64, ptr %t1345
  ret i64 %r1346
L1347:
  store i64 0, ptr %t1314
  br label %L1317
L1317:
  store i64 1, ptr %t1348
  %r1349 = load i64, ptr %t1348
  %r1350 = call i64 @rt_st(i64 %r1349)
  store i64 %r1350, ptr %t1351
  store i64 2, ptr %t1352
  %r1353 = load i64, ptr %t1352
  %r1354 = call i64 @rt_st(i64 %r1353)
  store i64 %r1354, ptr %t1355
  %r1356 = load i64, ptr %t1351
  %r1357 = load i64, ptr %t1355
  %r1358 = icmp eq i64 %r1356, %r1357
  %r1359 = zext i1 %r1358 to i64
  store i64 %r1359, ptr %t1360
  %r1361 = load i64, ptr %t1360
  %r1362 = icmp ne i64 %r1361, 0
  store i64 zeroinitializer, ptr %t1363
  br i1 %r1362, label %L1364, label %L1366
L1364:
  store i64 2, ptr %t1367
  %r1368 = load i64, ptr %t1367
  %r1369 = call i64 @rt_st(i64 %r1368)
  store i64 %r1369, ptr %t1370
  store i64 2, ptr %t1371
  %r1372 = load i64, ptr %t1370
  %r1373 = load i64, ptr %t1371
  %r1374 = call i64 @rt_mul(i64 %r1372, i64 %r1373)
  store i64 %r1374, ptr %t1375
  %r1376 = load i64, ptr %t1375
  store i64 %r1376, ptr %t1377
  store i64 2, ptr %t1378
  %r1379 = load i64, ptr %t1378
  %r1380 = call i64 @rt_st(i64 %r1379)
  store i64 %r1380, ptr %t1381
  store i64 16, ptr %t1382
  %r1383 = load i64, ptr %t1381
  %r1384 = load i64, ptr %t1382
  %r1385 = icmp slt i64 %r1383, %r1384
  %r1386 = zext i1 %r1385 to i64
  store i64 %r1386, ptr %t1387
  %r1388 = load i64, ptr %t1387
  %r1389 = icmp ne i64 %r1388, 0
  store i64 zeroinitializer, ptr %t1390
  br i1 %r1389, label %L1391, label %L1393
L1391:
  store i64 16, ptr %t1394
  %r1395 = load i64, ptr %t1394
  store i64 %r1395, ptr %t1377
  store i64 0, ptr %t1390
  br label %L1393
L1393:
  %r1396 = load i64, ptr %t1377
  store i64 %r1396, ptr %t1397
  %r1398 = call i64 @rt_max_word()
  store i64 %r1398, ptr %t1399
  store i64 24, ptr %t1400
  %r1401 = load i64, ptr %t1399
  %r1402 = load i64, ptr %t1400
  %r1403 = call i64 @rt_wquotient(i64 %r1401, i64 %r1402, i64 7)
  store i64 %r1403, ptr %t1404
  %r1405 = load i64, ptr %t1397
  %r1406 = load i64, ptr %t1404
  %r1407 = icmp sgt i64 %r1405, %r1406
  %r1408 = zext i1 %r1407 to i64
  store i64 %r1408, ptr %t1409
  %r1410 = load i64, ptr %t1409
  %r1411 = icmp ne i64 %r1410, 0
  store i64 zeroinitializer, ptr %t1412
  br i1 %r1411, label %L1413, label %L1415
L1413:
  %r1416 = call i64 @rt_sv_fail()
  store i64 %r1416, ptr %t1417
  store i64 0, ptr %t1412
  br label %L1415
L1415:
  store i64 0, ptr %t1418
  %r1419 = load i64, ptr %t1418
  store i64 0, ptr %t1420
  %r1421 = load i64, ptr %t1420
  %r1422 = call i64 @rt_st(i64 %r1421)
  store i64 %r1422, ptr %t1423
  %r1424 = load i64, ptr %t1423
  %r1425 = load i64, ptr %t1377
  store i64 %r1425, ptr %t1426
  store i64 24, ptr %t1427
  %r1428 = load i64, ptr %t1426
  %r1429 = load i64, ptr %t1427
  %r1430 = call i64 @rt_mul(i64 %r1428, i64 %r1429)
  store i64 %r1430, ptr %t1431
  %r1432 = load i64, ptr %t1431
  %r1433 = call i64 @rt_resize(i64 %r1424,i64 %r1432)
  store i64 %r1433, ptr %t1434
  %r1435 = load i64, ptr %t1434
  %r1436 = call i64 @rt_set_st(i64 %r1419,i64 %r1435)
  store i64 %r1436, ptr %t1437
  store i64 2, ptr %t1438
  %r1439 = load i64, ptr %t1438
  %r1440 = load i64, ptr %t1377
  store i64 %r1440, ptr %t1441
  %r1442 = load i64, ptr %t1441
  %r1443 = call i64 @rt_set_st(i64 %r1439,i64 %r1442)
  store i64 %r1443, ptr %t1444
  store i64 0, ptr %t1363
  br label %L1366
L1366:
  store i64 1, ptr %t1445
  %r1446 = load i64, ptr %t1445
  %r1447 = call i64 @rt_st(i64 %r1446)
  store i64 %r1447, ptr %t1448
  %r1449 = load i64, ptr %t1448
  store i64 %r1449, ptr %t1450
  %r1451 = load i64, ptr %t1450
  store i64 %r1451, ptr %t1452
  %r1453 = load i64, ptr %t1452
  %r1454 = call i64 @rt_s_slot(i64 %r1453)
  store i64 %r1454, ptr %t1455
  %r1456 = load i64, ptr %t1455
  store i64 %r1456, ptr %t1457
  %r1458 = load i64, ptr %t1457
  store i64 %r1458, ptr %t1459
  %r1460 = load i64, ptr %t1459
  %r1461 = load i64, ptr %t1459
  call void @tr_str_cache_take(i64 %r1461)
  store i64 1, ptr %t1462
  %r1463 = load i64, ptr %t1462
  %r1464 = load i64, ptr %t1450
  store i64 %r1464, ptr %t1465
  store i64 1, ptr %t1466
  %r1467 = load i64, ptr %t1465
  %r1468 = load i64, ptr %t1466
  %r1469 = call i64 @rt_add(i64 %r1467, i64 %r1468)
  store i64 %r1469, ptr %t1470
  %r1471 = load i64, ptr %t1470
  %r1472 = call i64 @rt_set_st(i64 %r1463,i64 %r1471)
  store i64 %r1472, ptr %t1473
  %r1474 = load i64, ptr %t1450
  store i64 %r1474, ptr %t1475
  %r1476 = load i64, ptr %t1475
  ret i64 %r1476
}
define i64 @rt_sv_obj(i64 %a101) {
entry:
  %t1477 = alloca i64
  %t1479 = alloca i64
  %t1483 = alloca i64
  store i64 %a101, ptr %t1477
  %r1478 = load i64, ptr %t1477
  store i64 %r1478, ptr %t1479
  %r1480 = load i64, ptr %t1479
  %r1481 = load i64, ptr %t1479
  %r1482 = call i64 @tr_str_slot(i64 %r1481)
  store i64 %r1482, ptr %t1483
  %r1484 = load i64, ptr %t1483
  ret i64 %r1484
}
define i64 @rt_s_reserve(i64 %a102,i64 %a103) {
entry:
  %t1485 = alloca i64
  %t1486 = alloca i64
  %t1488 = alloca i64
  %t1490 = alloca i64
  %t1492 = alloca i64
  %t1495 = alloca i64
  %t1498 = alloca i64
  %t1503 = alloca i64
  %t1511 = alloca i64
  %t1513 = alloca i64
  %t1516 = alloca i64
  %t1519 = alloca i64
  %t1522 = alloca i64
  %t1524 = alloca i64
  %t1527 = alloca i64
  %t1529 = alloca i64
  %t1531 = alloca i64
  %t1533 = alloca i64
  %t1536 = alloca i64
  %t1539 = alloca i64
  %t1541 = alloca i64
  %t1544 = alloca i64
  %t1547 = alloca i64
  %t1550 = alloca i64
  %t1553 = alloca i64
  %t1556 = alloca i64
  %t1558 = alloca i64
  %t1560 = alloca i64
  %t1563 = alloca i64
  %t1566 = alloca i64
  %t1569 = alloca i64
  %t1506 = alloca i64
  store i64 %a102, ptr %t1485
  store i64 %a103, ptr %t1486
  %r1487 = load i64, ptr %t1486
  store i64 %r1487, ptr %t1488
  %r1489 = load i64, ptr %t1485
  store i64 %r1489, ptr %t1490
  %r1491 = load i64, ptr %t1490
  store i64 1, ptr %t1492
  %r1493 = load i64, ptr %t1492
  %r1494 = call i64 @rt_at(i64 %r1491,i64 %r1493)
  store i64 %r1494, ptr %t1495
  %r1496 = load i64, ptr %t1495
  %r1497 = call i64 @rt_peek(i64 %r1496)
  store i64 %r1497, ptr %t1498
  %r1499 = load i64, ptr %t1488
  %r1500 = load i64, ptr %t1498
  %r1501 = icmp sgt i64 %r1499, %r1500
  %r1502 = zext i1 %r1501 to i64
  store i64 %r1502, ptr %t1503
  %r1504 = load i64, ptr %t1503
  %r1505 = icmp ne i64 %r1504, 0
  store i64 zeroinitializer, ptr %t1506
  br i1 %r1505, label %L1507, label %L1509
L1507:
  %r1510 = load i64, ptr %t1485
  store i64 %r1510, ptr %t1511
  %r1512 = load i64, ptr %t1511
  store i64 1, ptr %t1513
  %r1514 = load i64, ptr %t1513
  %r1515 = call i64 @rt_at(i64 %r1512,i64 %r1514)
  store i64 %r1515, ptr %t1516
  %r1517 = load i64, ptr %t1516
  %r1518 = call i64 @rt_peek(i64 %r1517)
  store i64 %r1518, ptr %t1519
  %r1520 = load i64, ptr %t1519
  %r1521 = load i64, ptr %t1486
  store i64 %r1521, ptr %t1522
  %r1523 = load i64, ptr %t1522
  store i64 16, ptr %t1524
  %r1525 = load i64, ptr %t1524
  %r1526 = call i64 @rt_grown_cap(i64 %r1520,i64 %r1523,i64 %r1525)
  store i64 %r1526, ptr %t1527
  %r1528 = load i64, ptr %t1527
  store i64 %r1528, ptr %t1529
  %r1530 = load i64, ptr %t1485
  store i64 %r1530, ptr %t1531
  %r1532 = load i64, ptr %t1531
  store i64 2, ptr %t1533
  %r1534 = load i64, ptr %t1533
  %r1535 = call i64 @rt_at(i64 %r1532,i64 %r1534)
  store i64 %r1535, ptr %t1536
  %r1537 = load i64, ptr %t1536
  %r1538 = load i64, ptr %t1485
  store i64 %r1538, ptr %t1539
  %r1540 = load i64, ptr %t1539
  store i64 2, ptr %t1541
  %r1542 = load i64, ptr %t1541
  %r1543 = call i64 @rt_at(i64 %r1540,i64 %r1542)
  store i64 %r1543, ptr %t1544
  %r1545 = load i64, ptr %t1544
  %r1546 = call i64 @rt_peek(i64 %r1545)
  store i64 %r1546, ptr %t1547
  %r1548 = load i64, ptr %t1547
  %r1549 = load i64, ptr %t1529
  store i64 %r1549, ptr %t1550
  %r1551 = load i64, ptr %t1550
  %r1552 = call i64 @rt_resize(i64 %r1548,i64 %r1551)
  store i64 %r1552, ptr %t1553
  %r1554 = load i64, ptr %t1553
  %r1555 = call i64 @rt_poke(i64 %r1537,i64 %r1554)
  store i64 %r1555, ptr %t1556
  %r1557 = load i64, ptr %t1485
  store i64 %r1557, ptr %t1558
  %r1559 = load i64, ptr %t1558
  store i64 1, ptr %t1560
  %r1561 = load i64, ptr %t1560
  %r1562 = call i64 @rt_at(i64 %r1559,i64 %r1561)
  store i64 %r1562, ptr %t1563
  %r1564 = load i64, ptr %t1563
  %r1565 = load i64, ptr %t1529
  store i64 %r1565, ptr %t1566
  %r1567 = load i64, ptr %t1566
  %r1568 = call i64 @rt_poke(i64 %r1564,i64 %r1567)
  store i64 %r1568, ptr %t1569
  store i64 0, ptr %t1506
  br label %L1509
L1509:
  %r1570 = load i64, ptr %t1506
  ret i64 %r1570
}
define i64 @rt_str_free(i64 %a104) {
entry:
  %t1571 = alloca i64
  %t1573 = alloca i64
  %t1574 = alloca i64
  %t1579 = alloca i64
  %t1586 = alloca i64
  %t1582 = alloca i64
  %t1590 = alloca i64
  %t1593 = alloca i64
  %t1595 = alloca i64
  %t1597 = alloca i64
  %t1599 = alloca i64
  %t1602 = alloca i64
  %t1605 = alloca i64
  %t1607 = alloca i64
  %t1609 = alloca i64
  %t1611 = alloca i64
  %t1614 = alloca i64
  %t1617 = alloca i64
  %t1620 = alloca i64
  %t1625 = alloca i64
  %t1626 = alloca i64
  %t1631 = alloca i64
  %t1639 = alloca i64
  %t1634 = alloca i64
  %t1643 = alloca i64
  %t1645 = alloca i64
  %t1648 = alloca i64
  %t1650 = alloca i64
  %t1653 = alloca i64
  %t1655 = alloca i64
  %t1657 = alloca i64
  %t1660 = alloca i64
  %t1662 = alloca i64
  %t1665 = alloca i64
  %t1667 = alloca i64
  %t1669 = alloca i64
  %t1672 = alloca i64
  %t1673 = alloca i64
  %t1677 = alloca i64
  %t1680 = alloca i64
  %t1681 = alloca i64
  %t1684 = alloca i64
  %t1685 = alloca i64
  %t1689 = alloca i64
  %t1692 = alloca i64
  %t1693 = alloca i64
  %t1695 = alloca i64
  %t1698 = alloca i64
  %t1699 = alloca i64
  %t1703 = alloca i64
  %t1706 = alloca i64
  %t1707 = alloca i64
  store i64 %a104, ptr %t1571
  %r1572 = load i64, ptr %t1571
  store i64 %r1572, ptr %t1573
  store i64 -1, ptr %t1574
  %r1575 = load i64, ptr %t1573
  %r1576 = load i64, ptr %t1574
  %r1577 = icmp eq i64 %r1575, %r1576
  %r1578 = zext i1 %r1577 to i64
  store i64 %r1578, ptr %t1579
  %r1580 = load i64, ptr %t1579
  %r1581 = icmp ne i64 %r1580, 0
  store i64 zeroinitializer, ptr %t1582
  br i1 %r1581, label %L1583, label %L1585
L1583:
  store i64 0, ptr %t1586
  %r1587 = load i64, ptr %t1586
  ret i64 %r1587
L1588:
  store i64 0, ptr %t1582
  br label %L1585
L1585:
  %r1589 = load i64, ptr %t1571
  store i64 %r1589, ptr %t1590
  %r1591 = load i64, ptr %t1590
  %r1592 = call i64 @rt_sv_obj(i64 %r1591)
  store i64 %r1592, ptr %t1593
  %r1594 = load i64, ptr %t1593
  store i64 %r1594, ptr %t1595
  %r1596 = load i64, ptr %t1595
  store i64 %r1596, ptr %t1597
  %r1598 = load i64, ptr %t1597
  store i64 2, ptr %t1599
  %r1600 = load i64, ptr %t1599
  %r1601 = call i64 @rt_at(i64 %r1598,i64 %r1600)
  store i64 %r1601, ptr %t1602
  %r1603 = load i64, ptr %t1602
  %r1604 = call i64 @rt_peek(i64 %r1603)
  store i64 %r1604, ptr %t1605
  %r1606 = load i64, ptr %t1605
  store i64 %r1606, ptr %t1607
  %r1608 = load i64, ptr %t1595
  store i64 %r1608, ptr %t1609
  %r1610 = load i64, ptr %t1609
  store i64 1, ptr %t1611
  %r1612 = load i64, ptr %t1611
  %r1613 = call i64 @rt_at(i64 %r1610,i64 %r1612)
  store i64 %r1613, ptr %t1614
  %r1615 = load i64, ptr %t1614
  %r1616 = call i64 @rt_peek(i64 %r1615)
  store i64 %r1616, ptr %t1617
  %r1618 = load i64, ptr %t1617
  %r1619 = load i64, ptr %t1607
  store i64 %r1619, ptr %t1620
  %r1621 = load i64, ptr %t1620
  %r1622 = load i64, ptr %t1617
  %r1623 = load i64, ptr %t1620
  %r1624 = call i64 @tr_str_cache_put(i64 %r1622, i64 %r1623)
  store i64 %r1624, ptr %t1625
  store i64 0, ptr %t1626
  %r1627 = load i64, ptr %t1625
  %r1628 = load i64, ptr %t1626
  %r1629 = icmp eq i64 %r1627, %r1628
  %r1630 = zext i1 %r1629 to i64
  store i64 %r1630, ptr %t1631
  %r1632 = load i64, ptr %t1631
  %r1633 = icmp ne i64 %r1632, 0
  store i64 zeroinitializer, ptr %t1634
  br i1 %r1633, label %L1635, label %L1637
L1635:
  %r1638 = load i64, ptr %t1607
  store i64 %r1638, ptr %t1639
  %r1640 = load i64, ptr %t1639
  %r1641 = load i64, ptr %t1639
  call void @free(i64 %r1641)
  store i64 0, ptr %t1634
  br label %L1637
L1637:
  %r1642 = load i64, ptr %t1595
  store i64 %r1642, ptr %t1643
  %r1644 = load i64, ptr %t1643
  store i64 2, ptr %t1645
  %r1646 = load i64, ptr %t1645
  %r1647 = call i64 @rt_at(i64 %r1644,i64 %r1646)
  store i64 %r1647, ptr %t1648
  %r1649 = load i64, ptr %t1648
  store i64 0, ptr %t1650
  %r1651 = load i64, ptr %t1650
  %r1652 = call i64 @rt_poke(i64 %r1649,i64 %r1651)
  store i64 %r1652, ptr %t1653
  %r1654 = load i64, ptr %t1595
  store i64 %r1654, ptr %t1655
  %r1656 = load i64, ptr %t1655
  store i64 1, ptr %t1657
  %r1658 = load i64, ptr %t1657
  %r1659 = call i64 @rt_at(i64 %r1656,i64 %r1658)
  store i64 %r1659, ptr %t1660
  %r1661 = load i64, ptr %t1660
  store i64 -1, ptr %t1662
  %r1663 = load i64, ptr %t1662
  %r1664 = call i64 @rt_poke(i64 %r1661,i64 %r1663)
  store i64 %r1664, ptr %t1665
  %r1666 = load i64, ptr %t1595
  store i64 %r1666, ptr %t1667
  %r1668 = load i64, ptr %t1667
  store i64 3, ptr %t1669
  %r1670 = load i64, ptr %t1669
  %r1671 = call i64 @rt_st(i64 %r1670)
  store i64 %r1671, ptr %t1672
  store i64 1, ptr %t1673
  %r1674 = load i64, ptr %t1672
  %r1675 = load i64, ptr %t1673
  %r1676 = call i64 @rt_sub(i64 %r1674, i64 %r1675)
  store i64 %r1676, ptr %t1677
  %r1678 = load i64, ptr %t1677
  %r1679 = call i64 @rt_poke(i64 %r1668,i64 %r1678)
  store i64 %r1679, ptr %t1680
  store i64 3, ptr %t1681
  %r1682 = load i64, ptr %t1681
  %r1683 = load i64, ptr %t1571
  store i64 %r1683, ptr %t1684
  store i64 1, ptr %t1685
  %r1686 = load i64, ptr %t1684
  %r1687 = load i64, ptr %t1685
  %r1688 = call i64 @rt_add(i64 %r1686, i64 %r1687)
  store i64 %r1688, ptr %t1689
  %r1690 = load i64, ptr %t1689
  %r1691 = call i64 @rt_set_st(i64 %r1682,i64 %r1690)
  store i64 %r1691, ptr %t1692
  store i64 4, ptr %t1693
  %r1694 = load i64, ptr %t1693
  store i64 4, ptr %t1695
  %r1696 = load i64, ptr %t1695
  %r1697 = call i64 @rt_st(i64 %r1696)
  store i64 %r1697, ptr %t1698
  store i64 1, ptr %t1699
  %r1700 = load i64, ptr %t1698
  %r1701 = load i64, ptr %t1699
  %r1702 = call i64 @rt_sub(i64 %r1700, i64 %r1701)
  store i64 %r1702, ptr %t1703
  %r1704 = load i64, ptr %t1703
  %r1705 = call i64 @rt_set_st(i64 %r1694,i64 %r1704)
  store i64 %r1705, ptr %t1706
  store i64 0, ptr %t1707
  %r1708 = load i64, ptr %t1707
  ret i64 %r1708
}
define i64 @rt_str_new() {
entry:
  %t1710 = alloca i64
  %r1709 = call i64 @rt_sv_handle()
  store i64 %r1709, ptr %t1710
  %r1711 = load i64, ptr %t1710
  ret i64 %r1711
}
define i64 @rt_str_new_reserve(i64 %a105) {
entry:
  %t1712 = alloca i64
  %t1714 = alloca i64
  %t1716 = alloca i64
  %t1718 = alloca i64
  %t1719 = alloca i64
  %t1724 = alloca i64
  %t1732 = alloca i64
  %t1735 = alloca i64
  %t1738 = alloca i64
  %t1741 = alloca i64
  %t1727 = alloca i64
  %t1743 = alloca i64
  store i64 %a105, ptr %t1712
  %r1713 = call i64 @rt_sv_handle()
  store i64 %r1713, ptr %t1714
  %r1715 = load i64, ptr %t1714
  store i64 %r1715, ptr %t1716
  %r1717 = load i64, ptr %t1712
  store i64 %r1717, ptr %t1718
  store i64 0, ptr %t1719
  %r1720 = load i64, ptr %t1718
  %r1721 = load i64, ptr %t1719
  %r1722 = icmp sgt i64 %r1720, %r1721
  %r1723 = zext i1 %r1722 to i64
  store i64 %r1723, ptr %t1724
  %r1725 = load i64, ptr %t1724
  %r1726 = icmp ne i64 %r1725, 0
  store i64 zeroinitializer, ptr %t1727
  br i1 %r1726, label %L1728, label %L1730
L1728:
  %r1731 = load i64, ptr %t1716
  store i64 %r1731, ptr %t1732
  %r1733 = load i64, ptr %t1732
  %r1734 = call i64 @rt_sv_obj(i64 %r1733)
  store i64 %r1734, ptr %t1735
  %r1736 = load i64, ptr %t1735
  %r1737 = load i64, ptr %t1712
  store i64 %r1737, ptr %t1738
  %r1739 = load i64, ptr %t1738
  %r1740 = call i64 @rt_s_reserve(i64 %r1736,i64 %r1739)
  store i64 %r1740, ptr %t1741
  store i64 0, ptr %t1727
  br label %L1730
L1730:
  %r1742 = load i64, ptr %t1716
  store i64 %r1742, ptr %t1743
  %r1744 = load i64, ptr %t1743
  ret i64 %r1744
}
define i64 @rt_str_copy(i64 %a106) {
entry:
  %t1745 = alloca i64
  %t1747 = alloca i64
  %t1750 = alloca i64
  %t1753 = alloca i64
  %t1755 = alloca i64
  %t1757 = alloca i64
  %t1759 = alloca i64
  %t1761 = alloca i64
  %t1762 = alloca i64
  %t1767 = alloca i64
  %t1775 = alloca i64
  %t1778 = alloca i64
  %t1780 = alloca i64
  %t1782 = alloca i64
  %t1785 = alloca i64
  %t1788 = alloca i64
  %t1790 = alloca i64
  %t1792 = alloca i64
  %t1795 = alloca i64
  %t1798 = alloca i64
  %t1801 = alloca i64
  %t1804 = alloca i64
  %t1806 = alloca i64
  %t1809 = alloca i64
  %t1812 = alloca i64
  %t1815 = alloca i64
  %t1821 = alloca i64
  %t1823 = alloca i64
  %t1826 = alloca i64
  %t1829 = alloca i64
  %t1770 = alloca i64
  %t1831 = alloca i64
  store i64 %a106, ptr %t1745
  %r1746 = load i64, ptr %t1745
  store i64 %r1746, ptr %t1747
  %r1748 = load i64, ptr %t1747
  %r1749 = call i64 @rt_sv_obj(i64 %r1748)
  store i64 %r1749, ptr %t1750
  %r1751 = load i64, ptr %t1750
  %r1752 = call i64 @rt_peek(i64 %r1751)
  store i64 %r1752, ptr %t1753
  %r1754 = load i64, ptr %t1753
  store i64 %r1754, ptr %t1755
  %r1756 = call i64 @rt_sv_handle()
  store i64 %r1756, ptr %t1757
  %r1758 = load i64, ptr %t1757
  store i64 %r1758, ptr %t1759
  %r1760 = load i64, ptr %t1755
  store i64 %r1760, ptr %t1761
  store i64 0, ptr %t1762
  %r1763 = load i64, ptr %t1761
  %r1764 = load i64, ptr %t1762
  %r1765 = icmp sgt i64 %r1763, %r1764
  %r1766 = zext i1 %r1765 to i64
  store i64 %r1766, ptr %t1767
  %r1768 = load i64, ptr %t1767
  %r1769 = icmp ne i64 %r1768, 0
  store i64 zeroinitializer, ptr %t1770
  br i1 %r1769, label %L1771, label %L1773
L1771:
  %r1774 = load i64, ptr %t1759
  store i64 %r1774, ptr %t1775
  %r1776 = load i64, ptr %t1775
  %r1777 = call i64 @rt_sv_obj(i64 %r1776)
  store i64 %r1777, ptr %t1778
  %r1779 = load i64, ptr %t1778
  store i64 %r1779, ptr %t1780
  %r1781 = load i64, ptr %t1780
  store i64 %r1781, ptr %t1782
  %r1783 = load i64, ptr %t1782
  %r1784 = load i64, ptr %t1755
  store i64 %r1784, ptr %t1785
  %r1786 = load i64, ptr %t1785
  %r1787 = call i64 @rt_s_reserve(i64 %r1783,i64 %r1786)
  store i64 %r1787, ptr %t1788
  %r1789 = load i64, ptr %t1780
  store i64 %r1789, ptr %t1790
  %r1791 = load i64, ptr %t1790
  store i64 2, ptr %t1792
  %r1793 = load i64, ptr %t1792
  %r1794 = call i64 @rt_at(i64 %r1791,i64 %r1793)
  store i64 %r1794, ptr %t1795
  %r1796 = load i64, ptr %t1795
  %r1797 = call i64 @rt_peek(i64 %r1796)
  store i64 %r1797, ptr %t1798
  %r1799 = load i64, ptr %t1798
  %r1800 = load i64, ptr %t1745
  store i64 %r1800, ptr %t1801
  %r1802 = load i64, ptr %t1801
  %r1803 = call i64 @rt_sv_obj(i64 %r1802)
  store i64 %r1803, ptr %t1804
  %r1805 = load i64, ptr %t1804
  store i64 2, ptr %t1806
  %r1807 = load i64, ptr %t1806
  %r1808 = call i64 @rt_at(i64 %r1805,i64 %r1807)
  store i64 %r1808, ptr %t1809
  %r1810 = load i64, ptr %t1809
  %r1811 = call i64 @rt_peek(i64 %r1810)
  store i64 %r1811, ptr %t1812
  %r1813 = load i64, ptr %t1812
  %r1814 = load i64, ptr %t1755
  store i64 %r1814, ptr %t1815
  %r1816 = load i64, ptr %t1815
  %r1817 = load i64, ptr %t1798
  %r1818 = load i64, ptr %t1812
  %r1819 = load i64, ptr %t1815
  %r1820 = call i64 @memcpy(i64 %r1817, i64 %r1818, i64 %r1819)
  store i64 %r1820, ptr %t1821
  %r1822 = load i64, ptr %t1780
  store i64 %r1822, ptr %t1823
  %r1824 = load i64, ptr %t1823
  %r1825 = load i64, ptr %t1755
  store i64 %r1825, ptr %t1826
  %r1827 = load i64, ptr %t1826
  %r1828 = call i64 @rt_poke(i64 %r1824,i64 %r1827)
  store i64 %r1828, ptr %t1829
  store i64 0, ptr %t1770
  br label %L1773
L1773:
  %r1830 = load i64, ptr %t1759
  store i64 %r1830, ptr %t1831
  %r1832 = load i64, ptr %t1831
  ret i64 %r1832
}
define i64 @rt_str_push_byte(i64 %a107,i64 %a108) {
entry:
  %t1833 = alloca i64
  %t1834 = alloca i64
  %t1836 = alloca i64
  %t1839 = alloca i64
  %t1841 = alloca i64
  %t1843 = alloca i64
  %t1846 = alloca i64
  %t1848 = alloca i64
  %t1850 = alloca i64
  %t1853 = alloca i64
  %t1854 = alloca i64
  %t1858 = alloca i64
  %t1861 = alloca i64
  %t1863 = alloca i64
  %t1865 = alloca i64
  %t1868 = alloca i64
  %t1871 = alloca i64
  %t1873 = alloca i64
  %t1877 = alloca i64
  %t1880 = alloca i64
  %t1883 = alloca i64
  %t1885 = alloca i64
  %t1888 = alloca i64
  %t1889 = alloca i64
  %t1893 = alloca i64
  %t1896 = alloca i64
  %t1897 = alloca i64
  store i64 %a107, ptr %t1833
  store i64 %a108, ptr %t1834
  %r1835 = load i64, ptr %t1833
  store i64 %r1835, ptr %t1836
  %r1837 = load i64, ptr %t1836
  %r1838 = call i64 @rt_sv_obj(i64 %r1837)
  store i64 %r1838, ptr %t1839
  %r1840 = load i64, ptr %t1839
  store i64 %r1840, ptr %t1841
  %r1842 = load i64, ptr %t1841
  store i64 %r1842, ptr %t1843
  %r1844 = load i64, ptr %t1843
  %r1845 = call i64 @rt_peek(i64 %r1844)
  store i64 %r1845, ptr %t1846
  %r1847 = load i64, ptr %t1846
  store i64 %r1847, ptr %t1848
  %r1849 = load i64, ptr %t1841
  store i64 %r1849, ptr %t1850
  %r1851 = load i64, ptr %t1850
  %r1852 = load i64, ptr %t1848
  store i64 %r1852, ptr %t1853
  store i64 1, ptr %t1854
  %r1855 = load i64, ptr %t1853
  %r1856 = load i64, ptr %t1854
  %r1857 = call i64 @rt_add(i64 %r1855, i64 %r1856)
  store i64 %r1857, ptr %t1858
  %r1859 = load i64, ptr %t1858
  %r1860 = call i64 @rt_s_reserve(i64 %r1851,i64 %r1859)
  store i64 %r1860, ptr %t1861
  %r1862 = load i64, ptr %t1841
  store i64 %r1862, ptr %t1863
  %r1864 = load i64, ptr %t1863
  store i64 2, ptr %t1865
  %r1866 = load i64, ptr %t1865
  %r1867 = call i64 @rt_at(i64 %r1864,i64 %r1866)
  store i64 %r1867, ptr %t1868
  %r1869 = load i64, ptr %t1868
  %r1870 = call i64 @rt_peek(i64 %r1869)
  store i64 %r1870, ptr %t1871
  %r1872 = load i64, ptr %t1848
  store i64 %r1872, ptr %t1873
  %r1874 = load i64, ptr %t1871
  %r1875 = load i64, ptr %t1873
  %r1876 = call i64 @rt_add(i64 %r1874, i64 %r1875)
  store i64 %r1876, ptr %t1877
  %r1878 = load i64, ptr %t1877
  %r1879 = load i64, ptr %t1834
  store i64 %r1879, ptr %t1880
  %r1881 = load i64, ptr %t1880
  %r1882 = call i64 @rt_poke8(i64 %r1878,i64 %r1881)
  store i64 %r1882, ptr %t1883
  %r1884 = load i64, ptr %t1841
  store i64 %r1884, ptr %t1885
  %r1886 = load i64, ptr %t1885
  %r1887 = load i64, ptr %t1848
  store i64 %r1887, ptr %t1888
  store i64 1, ptr %t1889
  %r1890 = load i64, ptr %t1888
  %r1891 = load i64, ptr %t1889
  %r1892 = call i64 @rt_add(i64 %r1890, i64 %r1891)
  store i64 %r1892, ptr %t1893
  %r1894 = load i64, ptr %t1893
  %r1895 = call i64 @rt_poke(i64 %r1886,i64 %r1894)
  store i64 %r1895, ptr %t1896
  store i64 0, ptr %t1897
  %r1898 = load i64, ptr %t1897
  ret i64 %r1898
}
define i64 @rt_str_push_char(i64 %a109,i64 %a110) {
entry:
  %t1899 = alloca i64
  %t1900 = alloca i64
  %t1902 = alloca i64
  %t1905 = alloca i64
  %t1910 = alloca i64
  %t1911 = alloca i64
  %t1916 = alloca i64
  %t1923 = alloca i64
  %t1919 = alloca i64
  %t1927 = alloca i64
  %t1930 = alloca i64
  %t1933 = alloca i64
  store i64 %a109, ptr %t1899
  store i64 %a110, ptr %t1900
  %r1901 = load i64, ptr %t1899
  store i64 %r1901, ptr %t1902
  %r1903 = load i64, ptr %t1902
  %r1904 = load i64, ptr %t1900
  store i64 %r1904, ptr %t1905
  %r1906 = load i64, ptr %t1905
  %r1907 = load i64, ptr %t1902
  %r1908 = load i64, ptr %t1905
  %r1909 = call i64 @tr_str_try_append_char(i64 %r1907, i64 %r1908)
  store i64 %r1909, ptr %t1910
  store i64 0, ptr %t1911
  %r1912 = load i64, ptr %t1910
  %r1913 = load i64, ptr %t1911
  %r1914 = icmp ne i64 %r1912, %r1913
  %r1915 = zext i1 %r1914 to i64
  store i64 %r1915, ptr %t1916
  %r1917 = load i64, ptr %t1916
  %r1918 = icmp ne i64 %r1917, 0
  store i64 zeroinitializer, ptr %t1919
  br i1 %r1918, label %L1920, label %L1922
L1920:
  store i64 0, ptr %t1923
  %r1924 = load i64, ptr %t1923
  ret i64 %r1924
L1925:
  store i64 0, ptr %t1919
  br label %L1922
L1922:
  %r1926 = load i64, ptr %t1899
  store i64 %r1926, ptr %t1927
  %r1928 = load i64, ptr %t1927
  %r1929 = load i64, ptr %t1900
  store i64 %r1929, ptr %t1930
  %r1931 = load i64, ptr %t1930
  %r1932 = call i64 @rt_str_push_char_grow(i64 %r1928,i64 %r1931)
  store i64 %r1932, ptr %t1933
  %r1934 = load i64, ptr %t1933
  ret i64 %r1934
}
define i64 @rt_str_push_char_grow(i64 %a111,i64 %a112) {
entry:
  %t1935 = alloca i64
  %t1936 = alloca i64
  %t1938 = alloca i64
  %t1939 = alloca i64
  %t1944 = alloca i64
  %t1952 = alloca i64
  %t1955 = alloca i64
  %t1958 = alloca i64
  %t1947 = alloca i64
  %t1962 = alloca i64
  %t1965 = alloca i64
  %t1967 = alloca i64
  %t1969 = alloca i64
  %t1972 = alloca i64
  %t1974 = alloca i64
  %t1976 = alloca i64
  %t1977 = alloca i64
  %t1982 = alloca i64
  %t1989 = alloca i64
  %t1992 = alloca i64
  %t1993 = alloca i64
  %t1998 = alloca i64
  %t2005 = alloca i64
  %t2007 = alloca i64
  %t2001 = alloca i64
  %t1985 = alloca i64
  %t2011 = alloca i64
  %t2013 = alloca i64
  %t2016 = alloca i64
  %t2018 = alloca i64
  %t2022 = alloca i64
  %t2025 = alloca i64
  %t2027 = alloca i64
  %t2029 = alloca i64
  %t2032 = alloca i64
  %t2035 = alloca i64
  %t2037 = alloca i64
  %t2041 = alloca i64
  %t2043 = alloca i64
  %t2045 = alloca i64
  %t2048 = alloca i64
  %t2051 = alloca i64
  %t2057 = alloca i64
  %t2060 = alloca i64
  %t2062 = alloca i64
  %t2066 = alloca i64
  %t2069 = alloca i64
  %t2070 = alloca i64
  store i64 %a111, ptr %t1935
  store i64 %a112, ptr %t1936
  %r1937 = load i64, ptr %t1936
  store i64 %r1937, ptr %t1938
  store i64 128, ptr %t1939
  %r1940 = load i64, ptr %t1938
  %r1941 = load i64, ptr %t1939
  %r1942 = icmp slt i64 %r1940, %r1941
  %r1943 = zext i1 %r1942 to i64
  store i64 %r1943, ptr %t1944
  %r1945 = load i64, ptr %t1944
  %r1946 = icmp ne i64 %r1945, 0
  store i64 zeroinitializer, ptr %t1947
  br i1 %r1946, label %L1948, label %L1950
L1948:
  %r1951 = load i64, ptr %t1935
  store i64 %r1951, ptr %t1952
  %r1953 = load i64, ptr %t1952
  %r1954 = load i64, ptr %t1936
  store i64 %r1954, ptr %t1955
  %r1956 = load i64, ptr %t1955
  %r1957 = call i64 @rt_str_push_byte(i64 %r1953,i64 %r1956)
  store i64 %r1957, ptr %t1958
  %r1959 = load i64, ptr %t1958
  ret i64 %r1959
L1960:
  store i64 0, ptr %t1947
  br label %L1950
L1950:
  %r1961 = load i64, ptr %t1935
  store i64 %r1961, ptr %t1962
  %r1963 = load i64, ptr %t1962
  %r1964 = call i64 @rt_sv_obj(i64 %r1963)
  store i64 %r1964, ptr %t1965
  %r1966 = load i64, ptr %t1965
  store i64 %r1966, ptr %t1967
  %r1968 = load i64, ptr %t1967
  store i64 %r1968, ptr %t1969
  %r1970 = load i64, ptr %t1969
  %r1971 = call i64 @rt_peek(i64 %r1970)
  store i64 %r1971, ptr %t1972
  %r1973 = load i64, ptr %t1972
  store i64 %r1973, ptr %t1974
  %r1975 = load i64, ptr %t1936
  store i64 %r1975, ptr %t1976
  store i64 2048, ptr %t1977
  %r1978 = load i64, ptr %t1976
  %r1979 = load i64, ptr %t1977
  %r1980 = icmp slt i64 %r1978, %r1979
  %r1981 = zext i1 %r1980 to i64
  store i64 %r1981, ptr %t1982
  %r1983 = load i64, ptr %t1982
  %r1984 = icmp ne i64 %r1983, 0
  store i64 zeroinitializer, ptr %t1985
  br i1 %r1984, label %L1986, label %L1987
L1986:
  store i64 2, ptr %t1989
  %r1990 = load i64, ptr %t1989
  store i64 %r1990, ptr %t1985
  br label %L1988
L1987:
  %r1991 = load i64, ptr %t1936
  store i64 %r1991, ptr %t1992
  store i64 65536, ptr %t1993
  %r1994 = load i64, ptr %t1992
  %r1995 = load i64, ptr %t1993
  %r1996 = icmp slt i64 %r1994, %r1995
  %r1997 = zext i1 %r1996 to i64
  store i64 %r1997, ptr %t1998
  %r1999 = load i64, ptr %t1998
  %r2000 = icmp ne i64 %r1999, 0
  store i64 zeroinitializer, ptr %t2001
  br i1 %r2000, label %L2002, label %L2003
L2002:
  store i64 3, ptr %t2005
  %r2006 = load i64, ptr %t2005
  store i64 %r2006, ptr %t2001
  br label %L2004
L2003:
  store i64 4, ptr %t2007
  %r2008 = load i64, ptr %t2007
  store i64 %r2008, ptr %t2001
  br label %L2004
L2004:
  %r2009 = load i64, ptr %t2001
  store i64 %r2009, ptr %t1985
  br label %L1988
L1988:
  %r2010 = load i64, ptr %t1985
  store i64 %r2010, ptr %t2011
  %r2012 = load i64, ptr %t1967
  store i64 %r2012, ptr %t2013
  %r2014 = load i64, ptr %t2013
  %r2015 = load i64, ptr %t1974
  store i64 %r2015, ptr %t2016
  %r2017 = load i64, ptr %t2011
  store i64 %r2017, ptr %t2018
  %r2019 = load i64, ptr %t2016
  %r2020 = load i64, ptr %t2018
  %r2021 = call i64 @rt_add(i64 %r2019, i64 %r2020)
  store i64 %r2021, ptr %t2022
  %r2023 = load i64, ptr %t2022
  %r2024 = call i64 @rt_s_reserve(i64 %r2014,i64 %r2023)
  store i64 %r2024, ptr %t2025
  %r2026 = load i64, ptr %t1967
  store i64 %r2026, ptr %t2027
  %r2028 = load i64, ptr %t2027
  store i64 2, ptr %t2029
  %r2030 = load i64, ptr %t2029
  %r2031 = call i64 @rt_at(i64 %r2028,i64 %r2030)
  store i64 %r2031, ptr %t2032
  %r2033 = load i64, ptr %t2032
  %r2034 = call i64 @rt_peek(i64 %r2033)
  store i64 %r2034, ptr %t2035
  %r2036 = load i64, ptr %t1974
  store i64 %r2036, ptr %t2037
  %r2038 = load i64, ptr %t2035
  %r2039 = load i64, ptr %t2037
  %r2040 = call i64 @rt_add(i64 %r2038, i64 %r2039)
  store i64 %r2040, ptr %t2041
  %r2042 = load i64, ptr %t2041
  store i64 %r2042, ptr %t2043
  %r2044 = load i64, ptr %t2043
  store i64 %r2044, ptr %t2045
  %r2046 = load i64, ptr %t2045
  %r2047 = load i64, ptr %t1936
  store i64 %r2047, ptr %t2048
  %r2049 = load i64, ptr %t2048
  %r2050 = load i64, ptr %t2011
  store i64 %r2050, ptr %t2051
  %r2052 = load i64, ptr %t2051
  %r2053 = load i64, ptr %t2045
  %r2054 = load i64, ptr %t2048
  %r2055 = load i64, ptr %t2051
  call void @tr_utf8_write(i64 %r2053, i64 %r2054, i64 %r2055)
  %r2056 = load i64, ptr %t1967
  store i64 %r2056, ptr %t2057
  %r2058 = load i64, ptr %t2057
  %r2059 = load i64, ptr %t1974
  store i64 %r2059, ptr %t2060
  %r2061 = load i64, ptr %t2011
  store i64 %r2061, ptr %t2062
  %r2063 = load i64, ptr %t2060
  %r2064 = load i64, ptr %t2062
  %r2065 = call i64 @rt_add(i64 %r2063, i64 %r2064)
  store i64 %r2065, ptr %t2066
  %r2067 = load i64, ptr %t2066
  %r2068 = call i64 @rt_poke(i64 %r2058,i64 %r2067)
  store i64 %r2068, ptr %t2069
  store i64 0, ptr %t2070
  %r2071 = load i64, ptr %t2070
  ret i64 %r2071
}
define i64 @rt_str_len(i64 %a113) {
entry:
  %t2072 = alloca i64
  %t2074 = alloca i64
  %t2077 = alloca i64
  %t2080 = alloca i64
  store i64 %a113, ptr %t2072
  %r2073 = load i64, ptr %t2072
  store i64 %r2073, ptr %t2074
  %r2075 = load i64, ptr %t2074
  %r2076 = call i64 @rt_sv_obj(i64 %r2075)
  store i64 %r2076, ptr %t2077
  %r2078 = load i64, ptr %t2077
  %r2079 = call i64 @rt_peek(i64 %r2078)
  store i64 %r2079, ptr %t2080
  %r2081 = load i64, ptr %t2080
  ret i64 %r2081
}
define i64 @rt_str_cstr(i64 %a114) {
entry:
  %t2082 = alloca i64
  %t2084 = alloca i64
  %t2087 = alloca i64
  %t2089 = alloca i64
  %t2091 = alloca i64
  %t2094 = alloca i64
  %t2097 = alloca i64
  %t2098 = alloca i64
  %t2102 = alloca i64
  %t2105 = alloca i64
  %t2107 = alloca i64
  %t2109 = alloca i64
  %t2112 = alloca i64
  %t2115 = alloca i64
  %t2117 = alloca i64
  %t2120 = alloca i64
  %t2124 = alloca i64
  %t2126 = alloca i64
  %t2129 = alloca i64
  %t2131 = alloca i64
  %t2133 = alloca i64
  %t2136 = alloca i64
  %t2139 = alloca i64
  store i64 %a114, ptr %t2082
  %r2083 = load i64, ptr %t2082
  store i64 %r2083, ptr %t2084
  %r2085 = load i64, ptr %t2084
  %r2086 = call i64 @rt_sv_obj(i64 %r2085)
  store i64 %r2086, ptr %t2087
  %r2088 = load i64, ptr %t2087
  store i64 %r2088, ptr %t2089
  %r2090 = load i64, ptr %t2089
  store i64 %r2090, ptr %t2091
  %r2092 = load i64, ptr %t2091
  %r2093 = load i64, ptr %t2089
  store i64 %r2093, ptr %t2094
  %r2095 = load i64, ptr %t2094
  %r2096 = call i64 @rt_peek(i64 %r2095)
  store i64 %r2096, ptr %t2097
  store i64 1, ptr %t2098
  %r2099 = load i64, ptr %t2097
  %r2100 = load i64, ptr %t2098
  %r2101 = call i64 @rt_add(i64 %r2099, i64 %r2100)
  store i64 %r2101, ptr %t2102
  %r2103 = load i64, ptr %t2102
  %r2104 = call i64 @rt_s_reserve(i64 %r2092,i64 %r2103)
  store i64 %r2104, ptr %t2105
  %r2106 = load i64, ptr %t2089
  store i64 %r2106, ptr %t2107
  %r2108 = load i64, ptr %t2107
  store i64 2, ptr %t2109
  %r2110 = load i64, ptr %t2109
  %r2111 = call i64 @rt_at(i64 %r2108,i64 %r2110)
  store i64 %r2111, ptr %t2112
  %r2113 = load i64, ptr %t2112
  %r2114 = call i64 @rt_peek(i64 %r2113)
  store i64 %r2114, ptr %t2115
  %r2116 = load i64, ptr %t2089
  store i64 %r2116, ptr %t2117
  %r2118 = load i64, ptr %t2117
  %r2119 = call i64 @rt_peek(i64 %r2118)
  store i64 %r2119, ptr %t2120
  %r2121 = load i64, ptr %t2115
  %r2122 = load i64, ptr %t2120
  %r2123 = call i64 @rt_add(i64 %r2121, i64 %r2122)
  store i64 %r2123, ptr %t2124
  %r2125 = load i64, ptr %t2124
  store i64 0, ptr %t2126
  %r2127 = load i64, ptr %t2126
  %r2128 = call i64 @rt_poke8(i64 %r2125,i64 %r2127)
  store i64 %r2128, ptr %t2129
  %r2130 = load i64, ptr %t2089
  store i64 %r2130, ptr %t2131
  %r2132 = load i64, ptr %t2131
  store i64 2, ptr %t2133
  %r2134 = load i64, ptr %t2133
  %r2135 = call i64 @rt_at(i64 %r2132,i64 %r2134)
  store i64 %r2135, ptr %t2136
  %r2137 = load i64, ptr %t2136
  %r2138 = call i64 @rt_peek(i64 %r2137)
  store i64 %r2138, ptr %t2139
  %r2140 = load i64, ptr %t2139
  ret i64 %r2140
}
define i64 @rt_s_append(i64 %a115,i64 %a116,i64 %a117) {
entry:
  %t2141 = alloca i64
  %t2142 = alloca i64
  %t2143 = alloca i64
  %t2145 = alloca i64
  %t2148 = alloca i64
  %t2150 = alloca i64
  %t2152 = alloca i64
  %t2155 = alloca i64
  %t2157 = alloca i64
  %t2159 = alloca i64
  %t2160 = alloca i64
  %t2165 = alloca i64
  %t2173 = alloca i64
  %t2176 = alloca i64
  %t2178 = alloca i64
  %t2182 = alloca i64
  %t2185 = alloca i64
  %t2187 = alloca i64
  %t2189 = alloca i64
  %t2192 = alloca i64
  %t2195 = alloca i64
  %t2197 = alloca i64
  %t2201 = alloca i64
  %t2204 = alloca i64
  %t2207 = alloca i64
  %t2213 = alloca i64
  %t2168 = alloca i64
  %t2215 = alloca i64
  %t2218 = alloca i64
  %t2220 = alloca i64
  %t2224 = alloca i64
  %t2227 = alloca i64
  store i64 %a115, ptr %t2141
  store i64 %a116, ptr %t2142
  store i64 %a117, ptr %t2143
  %r2144 = load i64, ptr %t2141
  store i64 %r2144, ptr %t2145
  %r2146 = load i64, ptr %t2145
  %r2147 = call i64 @rt_sv_obj(i64 %r2146)
  store i64 %r2147, ptr %t2148
  %r2149 = load i64, ptr %t2148
  store i64 %r2149, ptr %t2150
  %r2151 = load i64, ptr %t2150
  store i64 %r2151, ptr %t2152
  %r2153 = load i64, ptr %t2152
  %r2154 = call i64 @rt_peek(i64 %r2153)
  store i64 %r2154, ptr %t2155
  %r2156 = load i64, ptr %t2155
  store i64 %r2156, ptr %t2157
  %r2158 = load i64, ptr %t2143
  store i64 %r2158, ptr %t2159
  store i64 0, ptr %t2160
  %r2161 = load i64, ptr %t2159
  %r2162 = load i64, ptr %t2160
  %r2163 = icmp sgt i64 %r2161, %r2162
  %r2164 = zext i1 %r2163 to i64
  store i64 %r2164, ptr %t2165
  %r2166 = load i64, ptr %t2165
  %r2167 = icmp ne i64 %r2166, 0
  store i64 zeroinitializer, ptr %t2168
  br i1 %r2167, label %L2169, label %L2171
L2169:
  %r2172 = load i64, ptr %t2150
  store i64 %r2172, ptr %t2173
  %r2174 = load i64, ptr %t2173
  %r2175 = load i64, ptr %t2157
  store i64 %r2175, ptr %t2176
  %r2177 = load i64, ptr %t2143
  store i64 %r2177, ptr %t2178
  %r2179 = load i64, ptr %t2176
  %r2180 = load i64, ptr %t2178
  %r2181 = call i64 @rt_add(i64 %r2179, i64 %r2180)
  store i64 %r2181, ptr %t2182
  %r2183 = load i64, ptr %t2182
  %r2184 = call i64 @rt_s_reserve(i64 %r2174,i64 %r2183)
  store i64 %r2184, ptr %t2185
  %r2186 = load i64, ptr %t2150
  store i64 %r2186, ptr %t2187
  %r2188 = load i64, ptr %t2187
  store i64 2, ptr %t2189
  %r2190 = load i64, ptr %t2189
  %r2191 = call i64 @rt_at(i64 %r2188,i64 %r2190)
  store i64 %r2191, ptr %t2192
  %r2193 = load i64, ptr %t2192
  %r2194 = call i64 @rt_peek(i64 %r2193)
  store i64 %r2194, ptr %t2195
  %r2196 = load i64, ptr %t2157
  store i64 %r2196, ptr %t2197
  %r2198 = load i64, ptr %t2195
  %r2199 = load i64, ptr %t2197
  %r2200 = call i64 @rt_add(i64 %r2198, i64 %r2199)
  store i64 %r2200, ptr %t2201
  %r2202 = load i64, ptr %t2201
  %r2203 = load i64, ptr %t2142
  store i64 %r2203, ptr %t2204
  %r2205 = load i64, ptr %t2204
  %r2206 = load i64, ptr %t2143
  store i64 %r2206, ptr %t2207
  %r2208 = load i64, ptr %t2207
  %r2209 = load i64, ptr %t2201
  %r2210 = load i64, ptr %t2204
  %r2211 = load i64, ptr %t2207
  %r2212 = call i64 @memcpy(i64 %r2209, i64 %r2210, i64 %r2211)
  store i64 %r2212, ptr %t2213
  store i64 0, ptr %t2168
  br label %L2171
L2171:
  %r2214 = load i64, ptr %t2150
  store i64 %r2214, ptr %t2215
  %r2216 = load i64, ptr %t2215
  %r2217 = load i64, ptr %t2157
  store i64 %r2217, ptr %t2218
  %r2219 = load i64, ptr %t2143
  store i64 %r2219, ptr %t2220
  %r2221 = load i64, ptr %t2218
  %r2222 = load i64, ptr %t2220
  %r2223 = call i64 @rt_add(i64 %r2221, i64 %r2222)
  store i64 %r2223, ptr %t2224
  %r2225 = load i64, ptr %t2224
  %r2226 = call i64 @rt_poke(i64 %r2216,i64 %r2225)
  store i64 %r2226, ptr %t2227
  ret i64 0
}
define i64 @rt_str_push_bytes(i64 %a118,i64 %a119,i64 %a120) {
entry:
  %t2228 = alloca i64
  %t2229 = alloca i64
  %t2230 = alloca i64
  %t2232 = alloca i64
  %t2233 = alloca i64
  %t2238 = alloca i64
  %t2246 = alloca i64
  %t2241 = alloca i64
  %t2248 = alloca i64
  %t2251 = alloca i64
  %t2254 = alloca i64
  %t2257 = alloca i64
  %t2258 = alloca i64
  store i64 %a118, ptr %t2228
  store i64 %a119, ptr %t2229
  store i64 %a120, ptr %t2230
  %r2231 = load i64, ptr %t2230
  store i64 %r2231, ptr %t2232
  store i64 0, ptr %t2233
  %r2234 = load i64, ptr %t2232
  %r2235 = load i64, ptr %t2233
  %r2236 = icmp slt i64 %r2234, %r2235
  %r2237 = zext i1 %r2236 to i64
  store i64 %r2237, ptr %t2238
  %r2239 = load i64, ptr %t2238
  %r2240 = icmp ne i64 %r2239, 0
  store i64 zeroinitializer, ptr %t2241
  br i1 %r2240, label %L2242, label %L2244
L2242:
  %r2245 = call i64 @rt_sv_fail()
  store i64 %r2245, ptr %t2246
  store i64 0, ptr %t2241
  br label %L2244
L2244:
  %r2247 = load i64, ptr %t2228
  store i64 %r2247, ptr %t2248
  %r2249 = load i64, ptr %t2248
  %r2250 = load i64, ptr %t2229
  store i64 %r2250, ptr %t2251
  %r2252 = load i64, ptr %t2251
  %r2253 = load i64, ptr %t2230
  store i64 %r2253, ptr %t2254
  %r2255 = load i64, ptr %t2254
  %r2256 = call i64 @rt_s_append(i64 %r2249,i64 %r2252,i64 %r2255)
  store i64 %r2256, ptr %t2257
  store i64 0, ptr %t2258
  %r2259 = load i64, ptr %t2258
  ret i64 %r2259
}
define i64 @rt_str_push_handle(i64 %a121,i64 %a122) {
entry:
  %t2260 = alloca i64
  %t2261 = alloca i64
  %t2263 = alloca i64
  %t2266 = alloca i64
  %t2269 = alloca i64
  %t2271 = alloca i64
  %t2273 = alloca i64
  %t2276 = alloca i64
  %t2278 = alloca i64
  %t2280 = alloca i64
  %t2283 = alloca i64
  %t2285 = alloca i64
  %t2287 = alloca i64
  %t2288 = alloca i64
  %t2293 = alloca i64
  %t2301 = alloca i64
  %t2304 = alloca i64
  %t2306 = alloca i64
  %t2310 = alloca i64
  %t2313 = alloca i64
  %t2315 = alloca i64
  %t2317 = alloca i64
  %t2320 = alloca i64
  %t2323 = alloca i64
  %t2325 = alloca i64
  %t2329 = alloca i64
  %t2332 = alloca i64
  %t2335 = alloca i64
  %t2337 = alloca i64
  %t2340 = alloca i64
  %t2343 = alloca i64
  %t2346 = alloca i64
  %t2352 = alloca i64
  %t2296 = alloca i64
  %t2354 = alloca i64
  %t2357 = alloca i64
  %t2359 = alloca i64
  %t2363 = alloca i64
  %t2366 = alloca i64
  %t2367 = alloca i64
  store i64 %a121, ptr %t2260
  store i64 %a122, ptr %t2261
  %r2262 = load i64, ptr %t2261
  store i64 %r2262, ptr %t2263
  %r2264 = load i64, ptr %t2263
  %r2265 = call i64 @rt_sv_obj(i64 %r2264)
  store i64 %r2265, ptr %t2266
  %r2267 = load i64, ptr %t2266
  %r2268 = call i64 @rt_peek(i64 %r2267)
  store i64 %r2268, ptr %t2269
  %r2270 = load i64, ptr %t2269
  store i64 %r2270, ptr %t2271
  %r2272 = load i64, ptr %t2260
  store i64 %r2272, ptr %t2273
  %r2274 = load i64, ptr %t2273
  %r2275 = call i64 @rt_sv_obj(i64 %r2274)
  store i64 %r2275, ptr %t2276
  %r2277 = load i64, ptr %t2276
  store i64 %r2277, ptr %t2278
  %r2279 = load i64, ptr %t2278
  store i64 %r2279, ptr %t2280
  %r2281 = load i64, ptr %t2280
  %r2282 = call i64 @rt_peek(i64 %r2281)
  store i64 %r2282, ptr %t2283
  %r2284 = load i64, ptr %t2283
  store i64 %r2284, ptr %t2285
  %r2286 = load i64, ptr %t2271
  store i64 %r2286, ptr %t2287
  store i64 0, ptr %t2288
  %r2289 = load i64, ptr %t2287
  %r2290 = load i64, ptr %t2288
  %r2291 = icmp sgt i64 %r2289, %r2290
  %r2292 = zext i1 %r2291 to i64
  store i64 %r2292, ptr %t2293
  %r2294 = load i64, ptr %t2293
  %r2295 = icmp ne i64 %r2294, 0
  store i64 zeroinitializer, ptr %t2296
  br i1 %r2295, label %L2297, label %L2299
L2297:
  %r2300 = load i64, ptr %t2278
  store i64 %r2300, ptr %t2301
  %r2302 = load i64, ptr %t2301
  %r2303 = load i64, ptr %t2285
  store i64 %r2303, ptr %t2304
  %r2305 = load i64, ptr %t2271
  store i64 %r2305, ptr %t2306
  %r2307 = load i64, ptr %t2304
  %r2308 = load i64, ptr %t2306
  %r2309 = call i64 @rt_add(i64 %r2307, i64 %r2308)
  store i64 %r2309, ptr %t2310
  %r2311 = load i64, ptr %t2310
  %r2312 = call i64 @rt_s_reserve(i64 %r2302,i64 %r2311)
  store i64 %r2312, ptr %t2313
  %r2314 = load i64, ptr %t2278
  store i64 %r2314, ptr %t2315
  %r2316 = load i64, ptr %t2315
  store i64 2, ptr %t2317
  %r2318 = load i64, ptr %t2317
  %r2319 = call i64 @rt_at(i64 %r2316,i64 %r2318)
  store i64 %r2319, ptr %t2320
  %r2321 = load i64, ptr %t2320
  %r2322 = call i64 @rt_peek(i64 %r2321)
  store i64 %r2322, ptr %t2323
  %r2324 = load i64, ptr %t2285
  store i64 %r2324, ptr %t2325
  %r2326 = load i64, ptr %t2323
  %r2327 = load i64, ptr %t2325
  %r2328 = call i64 @rt_add(i64 %r2326, i64 %r2327)
  store i64 %r2328, ptr %t2329
  %r2330 = load i64, ptr %t2329
  %r2331 = load i64, ptr %t2261
  store i64 %r2331, ptr %t2332
  %r2333 = load i64, ptr %t2332
  %r2334 = call i64 @rt_sv_obj(i64 %r2333)
  store i64 %r2334, ptr %t2335
  %r2336 = load i64, ptr %t2335
  store i64 2, ptr %t2337
  %r2338 = load i64, ptr %t2337
  %r2339 = call i64 @rt_at(i64 %r2336,i64 %r2338)
  store i64 %r2339, ptr %t2340
  %r2341 = load i64, ptr %t2340
  %r2342 = call i64 @rt_peek(i64 %r2341)
  store i64 %r2342, ptr %t2343
  %r2344 = load i64, ptr %t2343
  %r2345 = load i64, ptr %t2271
  store i64 %r2345, ptr %t2346
  %r2347 = load i64, ptr %t2346
  %r2348 = load i64, ptr %t2329
  %r2349 = load i64, ptr %t2343
  %r2350 = load i64, ptr %t2346
  %r2351 = call i64 @memcpy(i64 %r2348, i64 %r2349, i64 %r2350)
  store i64 %r2351, ptr %t2352
  store i64 0, ptr %t2296
  br label %L2299
L2299:
  %r2353 = load i64, ptr %t2278
  store i64 %r2353, ptr %t2354
  %r2355 = load i64, ptr %t2354
  %r2356 = load i64, ptr %t2285
  store i64 %r2356, ptr %t2357
  %r2358 = load i64, ptr %t2271
  store i64 %r2358, ptr %t2359
  %r2360 = load i64, ptr %t2357
  %r2361 = load i64, ptr %t2359
  %r2362 = call i64 @rt_add(i64 %r2360, i64 %r2361)
  store i64 %r2362, ptr %t2363
  %r2364 = load i64, ptr %t2363
  %r2365 = call i64 @rt_poke(i64 %r2355,i64 %r2364)
  store i64 %r2365, ptr %t2366
  store i64 0, ptr %t2367
  %r2368 = load i64, ptr %t2367
  ret i64 %r2368
}
define i64 @rt_str_push_cstr(i64 %a123,i64 %a124) {
entry:
  %t2369 = alloca i64
  %t2370 = alloca i64
  %t2371 = alloca i64
  %t2373 = alloca i64
  %t2378 = alloca i64
  %t2380 = alloca i64
  %t2384 = alloca i64
  %t2387 = alloca i64
  %t2388 = alloca i64
  %t2393 = alloca i64
  %t2396 = alloca i64
  %t2400 = alloca i64
  %t2403 = alloca i64
  %t2406 = alloca i64
  %t2409 = alloca i64
  %t2412 = alloca i64
  %t2413 = alloca i64
  store i64 %a123, ptr %t2369
  store i64 %a124, ptr %t2370
  store i64 0, ptr %t2371
  %r2372 = load i64, ptr %t2371
  store i64 %r2372, ptr %t2373
  br label %L2374
L2374:
  %r2377 = load i64, ptr %t2370
  store i64 %r2377, ptr %t2378
  %r2379 = load i64, ptr %t2373
  store i64 %r2379, ptr %t2380
  %r2381 = load i64, ptr %t2378
  %r2382 = load i64, ptr %t2380
  %r2383 = call i64 @rt_add(i64 %r2381, i64 %r2382)
  store i64 %r2383, ptr %t2384
  %r2385 = load i64, ptr %t2384
  %r2386 = call i64 @rt_peek8(i64 %r2385)
  store i64 %r2386, ptr %t2387
  store i64 0, ptr %t2388
  %r2389 = load i64, ptr %t2387
  %r2390 = load i64, ptr %t2388
  %r2391 = icmp ne i64 %r2389, %r2390
  %r2392 = zext i1 %r2391 to i64
  store i64 %r2392, ptr %t2393
  %r2394 = load i64, ptr %t2393
  %r2395 = icmp ne i64 %r2394, 0
  br i1 %r2395, label %L2375, label %L2376
L2375:
  store i64 1, ptr %t2396
  %r2397 = load i64, ptr %t2373
  %r2398 = load i64, ptr %t2396
  %r2399 = call i64 @rt_add(i64 %r2397, i64 %r2398)
  store i64 %r2399, ptr %t2400
  %r2401 = load i64, ptr %t2400
  store i64 %r2401, ptr %t2373
  br label %L2374
L2376:
  %r2402 = load i64, ptr %t2369
  store i64 %r2402, ptr %t2403
  %r2404 = load i64, ptr %t2403
  %r2405 = load i64, ptr %t2370
  store i64 %r2405, ptr %t2406
  %r2407 = load i64, ptr %t2406
  %r2408 = load i64, ptr %t2373
  store i64 %r2408, ptr %t2409
  %r2410 = load i64, ptr %t2409
  %r2411 = call i64 @rt_s_append(i64 %r2404,i64 %r2407,i64 %r2410)
  store i64 %r2411, ptr %t2412
  store i64 0, ptr %t2413
  %r2414 = load i64, ptr %t2413
  ret i64 %r2414
}
define i64 @rt_decimal_digits(i64 %a125) {
entry:
  %t2415 = alloca i64
  %t2417 = alloca i64
  %t2418 = alloca i64
  %t2423 = alloca i64
  %t2431 = alloca i64
  %t2432 = alloca i64
  %t2437 = alloca i64
  %t2445 = alloca i64
  %t2446 = alloca i64
  %t2451 = alloca i64
  %t2458 = alloca i64
  %t2454 = alloca i64
  %t2462 = alloca i64
  %t2463 = alloca i64
  %t2468 = alloca i64
  %t2475 = alloca i64
  %t2471 = alloca i64
  %t2479 = alloca i64
  %t2480 = alloca i64
  %t2485 = alloca i64
  %t2492 = alloca i64
  %t2488 = alloca i64
  %t2496 = alloca i64
  %t2497 = alloca i64
  %t2502 = alloca i64
  %t2509 = alloca i64
  %t2505 = alloca i64
  %t2512 = alloca i64
  %t2440 = alloca i64
  %t2516 = alloca i64
  %t2517 = alloca i64
  %t2522 = alloca i64
  %t2529 = alloca i64
  %t2525 = alloca i64
  %t2533 = alloca i64
  %t2534 = alloca i64
  %t2539 = alloca i64
  %t2546 = alloca i64
  %t2542 = alloca i64
  %t2550 = alloca i64
  %t2551 = alloca i64
  %t2556 = alloca i64
  %t2563 = alloca i64
  %t2559 = alloca i64
  %t2567 = alloca i64
  %t2568 = alloca i64
  %t2573 = alloca i64
  %t2580 = alloca i64
  %t2576 = alloca i64
  %t2583 = alloca i64
  %t2426 = alloca i64
  %t2587 = alloca i64
  %t2588 = alloca i64
  %t2593 = alloca i64
  %t2601 = alloca i64
  %t2602 = alloca i64
  %t2607 = alloca i64
  %t2614 = alloca i64
  %t2610 = alloca i64
  %t2618 = alloca i64
  %t2619 = alloca i64
  %t2624 = alloca i64
  %t2631 = alloca i64
  %t2627 = alloca i64
  %t2635 = alloca i64
  %t2636 = alloca i64
  %t2641 = alloca i64
  %t2648 = alloca i64
  %t2644 = alloca i64
  %t2652 = alloca i64
  %t2653 = alloca i64
  %t2658 = alloca i64
  %t2665 = alloca i64
  %t2661 = alloca i64
  %t2668 = alloca i64
  %t2596 = alloca i64
  %t2672 = alloca i64
  %t2673 = alloca i64
  %t2678 = alloca i64
  %t2685 = alloca i64
  %t2681 = alloca i64
  %t2689 = alloca i64
  %t2690 = alloca i64
  %t2695 = alloca i64
  %t2702 = alloca i64
  %t2698 = alloca i64
  %t2706 = alloca i64
  %t2707 = alloca i64
  %t2712 = alloca i64
  %t2719 = alloca i64
  %t2715 = alloca i64
  %t2722 = alloca i64
  store i64 %a125, ptr %t2415
  %r2416 = load i64, ptr %t2415
  store i64 %r2416, ptr %t2417
  store i64 -10000000000, ptr %t2418
  %r2419 = load i64, ptr %t2417
  %r2420 = load i64, ptr %t2418
  %r2421 = icmp sgt i64 %r2419, %r2420
  %r2422 = zext i1 %r2421 to i64
  store i64 %r2422, ptr %t2423
  %r2424 = load i64, ptr %t2423
  %r2425 = icmp ne i64 %r2424, 0
  store i64 zeroinitializer, ptr %t2426
  br i1 %r2425, label %L2427, label %L2429
L2427:
  %r2430 = load i64, ptr %t2415
  store i64 %r2430, ptr %t2431
  store i64 -100000, ptr %t2432
  %r2433 = load i64, ptr %t2431
  %r2434 = load i64, ptr %t2432
  %r2435 = icmp sgt i64 %r2433, %r2434
  %r2436 = zext i1 %r2435 to i64
  store i64 %r2436, ptr %t2437
  %r2438 = load i64, ptr %t2437
  %r2439 = icmp ne i64 %r2438, 0
  store i64 zeroinitializer, ptr %t2440
  br i1 %r2439, label %L2441, label %L2443
L2441:
  %r2444 = load i64, ptr %t2415
  store i64 %r2444, ptr %t2445
  store i64 -10, ptr %t2446
  %r2447 = load i64, ptr %t2445
  %r2448 = load i64, ptr %t2446
  %r2449 = icmp sgt i64 %r2447, %r2448
  %r2450 = zext i1 %r2449 to i64
  store i64 %r2450, ptr %t2451
  %r2452 = load i64, ptr %t2451
  %r2453 = icmp ne i64 %r2452, 0
  store i64 zeroinitializer, ptr %t2454
  br i1 %r2453, label %L2455, label %L2457
L2455:
  store i64 1, ptr %t2458
  %r2459 = load i64, ptr %t2458
  ret i64 %r2459
L2460:
  store i64 0, ptr %t2454
  br label %L2457
L2457:
  %r2461 = load i64, ptr %t2415
  store i64 %r2461, ptr %t2462
  store i64 -100, ptr %t2463
  %r2464 = load i64, ptr %t2462
  %r2465 = load i64, ptr %t2463
  %r2466 = icmp sgt i64 %r2464, %r2465
  %r2467 = zext i1 %r2466 to i64
  store i64 %r2467, ptr %t2468
  %r2469 = load i64, ptr %t2468
  %r2470 = icmp ne i64 %r2469, 0
  store i64 zeroinitializer, ptr %t2471
  br i1 %r2470, label %L2472, label %L2474
L2472:
  store i64 2, ptr %t2475
  %r2476 = load i64, ptr %t2475
  ret i64 %r2476
L2477:
  store i64 0, ptr %t2471
  br label %L2474
L2474:
  %r2478 = load i64, ptr %t2415
  store i64 %r2478, ptr %t2479
  store i64 -1000, ptr %t2480
  %r2481 = load i64, ptr %t2479
  %r2482 = load i64, ptr %t2480
  %r2483 = icmp sgt i64 %r2481, %r2482
  %r2484 = zext i1 %r2483 to i64
  store i64 %r2484, ptr %t2485
  %r2486 = load i64, ptr %t2485
  %r2487 = icmp ne i64 %r2486, 0
  store i64 zeroinitializer, ptr %t2488
  br i1 %r2487, label %L2489, label %L2491
L2489:
  store i64 3, ptr %t2492
  %r2493 = load i64, ptr %t2492
  ret i64 %r2493
L2494:
  store i64 0, ptr %t2488
  br label %L2491
L2491:
  %r2495 = load i64, ptr %t2415
  store i64 %r2495, ptr %t2496
  store i64 -10000, ptr %t2497
  %r2498 = load i64, ptr %t2496
  %r2499 = load i64, ptr %t2497
  %r2500 = icmp sgt i64 %r2498, %r2499
  %r2501 = zext i1 %r2500 to i64
  store i64 %r2501, ptr %t2502
  %r2503 = load i64, ptr %t2502
  %r2504 = icmp ne i64 %r2503, 0
  store i64 zeroinitializer, ptr %t2505
  br i1 %r2504, label %L2506, label %L2508
L2506:
  store i64 4, ptr %t2509
  %r2510 = load i64, ptr %t2509
  ret i64 %r2510
L2511:
  store i64 0, ptr %t2505
  br label %L2508
L2508:
  store i64 5, ptr %t2512
  %r2513 = load i64, ptr %t2512
  ret i64 %r2513
L2514:
  store i64 0, ptr %t2440
  br label %L2443
L2443:
  %r2515 = load i64, ptr %t2415
  store i64 %r2515, ptr %t2516
  store i64 -1000000, ptr %t2517
  %r2518 = load i64, ptr %t2516
  %r2519 = load i64, ptr %t2517
  %r2520 = icmp sgt i64 %r2518, %r2519
  %r2521 = zext i1 %r2520 to i64
  store i64 %r2521, ptr %t2522
  %r2523 = load i64, ptr %t2522
  %r2524 = icmp ne i64 %r2523, 0
  store i64 zeroinitializer, ptr %t2525
  br i1 %r2524, label %L2526, label %L2528
L2526:
  store i64 6, ptr %t2529
  %r2530 = load i64, ptr %t2529
  ret i64 %r2530
L2531:
  store i64 0, ptr %t2525
  br label %L2528
L2528:
  %r2532 = load i64, ptr %t2415
  store i64 %r2532, ptr %t2533
  store i64 -10000000, ptr %t2534
  %r2535 = load i64, ptr %t2533
  %r2536 = load i64, ptr %t2534
  %r2537 = icmp sgt i64 %r2535, %r2536
  %r2538 = zext i1 %r2537 to i64
  store i64 %r2538, ptr %t2539
  %r2540 = load i64, ptr %t2539
  %r2541 = icmp ne i64 %r2540, 0
  store i64 zeroinitializer, ptr %t2542
  br i1 %r2541, label %L2543, label %L2545
L2543:
  store i64 7, ptr %t2546
  %r2547 = load i64, ptr %t2546
  ret i64 %r2547
L2548:
  store i64 0, ptr %t2542
  br label %L2545
L2545:
  %r2549 = load i64, ptr %t2415
  store i64 %r2549, ptr %t2550
  store i64 -100000000, ptr %t2551
  %r2552 = load i64, ptr %t2550
  %r2553 = load i64, ptr %t2551
  %r2554 = icmp sgt i64 %r2552, %r2553
  %r2555 = zext i1 %r2554 to i64
  store i64 %r2555, ptr %t2556
  %r2557 = load i64, ptr %t2556
  %r2558 = icmp ne i64 %r2557, 0
  store i64 zeroinitializer, ptr %t2559
  br i1 %r2558, label %L2560, label %L2562
L2560:
  store i64 8, ptr %t2563
  %r2564 = load i64, ptr %t2563
  ret i64 %r2564
L2565:
  store i64 0, ptr %t2559
  br label %L2562
L2562:
  %r2566 = load i64, ptr %t2415
  store i64 %r2566, ptr %t2567
  store i64 -1000000000, ptr %t2568
  %r2569 = load i64, ptr %t2567
  %r2570 = load i64, ptr %t2568
  %r2571 = icmp sgt i64 %r2569, %r2570
  %r2572 = zext i1 %r2571 to i64
  store i64 %r2572, ptr %t2573
  %r2574 = load i64, ptr %t2573
  %r2575 = icmp ne i64 %r2574, 0
  store i64 zeroinitializer, ptr %t2576
  br i1 %r2575, label %L2577, label %L2579
L2577:
  store i64 9, ptr %t2580
  %r2581 = load i64, ptr %t2580
  ret i64 %r2581
L2582:
  store i64 0, ptr %t2576
  br label %L2579
L2579:
  store i64 10, ptr %t2583
  %r2584 = load i64, ptr %t2583
  ret i64 %r2584
L2585:
  store i64 0, ptr %t2426
  br label %L2429
L2429:
  %r2586 = load i64, ptr %t2415
  store i64 %r2586, ptr %t2587
  store i64 -1000000000000000, ptr %t2588
  %r2589 = load i64, ptr %t2587
  %r2590 = load i64, ptr %t2588
  %r2591 = icmp sgt i64 %r2589, %r2590
  %r2592 = zext i1 %r2591 to i64
  store i64 %r2592, ptr %t2593
  %r2594 = load i64, ptr %t2593
  %r2595 = icmp ne i64 %r2594, 0
  store i64 zeroinitializer, ptr %t2596
  br i1 %r2595, label %L2597, label %L2599
L2597:
  %r2600 = load i64, ptr %t2415
  store i64 %r2600, ptr %t2601
  store i64 -100000000000, ptr %t2602
  %r2603 = load i64, ptr %t2601
  %r2604 = load i64, ptr %t2602
  %r2605 = icmp sgt i64 %r2603, %r2604
  %r2606 = zext i1 %r2605 to i64
  store i64 %r2606, ptr %t2607
  %r2608 = load i64, ptr %t2607
  %r2609 = icmp ne i64 %r2608, 0
  store i64 zeroinitializer, ptr %t2610
  br i1 %r2609, label %L2611, label %L2613
L2611:
  store i64 11, ptr %t2614
  %r2615 = load i64, ptr %t2614
  ret i64 %r2615
L2616:
  store i64 0, ptr %t2610
  br label %L2613
L2613:
  %r2617 = load i64, ptr %t2415
  store i64 %r2617, ptr %t2618
  store i64 -1000000000000, ptr %t2619
  %r2620 = load i64, ptr %t2618
  %r2621 = load i64, ptr %t2619
  %r2622 = icmp sgt i64 %r2620, %r2621
  %r2623 = zext i1 %r2622 to i64
  store i64 %r2623, ptr %t2624
  %r2625 = load i64, ptr %t2624
  %r2626 = icmp ne i64 %r2625, 0
  store i64 zeroinitializer, ptr %t2627
  br i1 %r2626, label %L2628, label %L2630
L2628:
  store i64 12, ptr %t2631
  %r2632 = load i64, ptr %t2631
  ret i64 %r2632
L2633:
  store i64 0, ptr %t2627
  br label %L2630
L2630:
  %r2634 = load i64, ptr %t2415
  store i64 %r2634, ptr %t2635
  store i64 -10000000000000, ptr %t2636
  %r2637 = load i64, ptr %t2635
  %r2638 = load i64, ptr %t2636
  %r2639 = icmp sgt i64 %r2637, %r2638
  %r2640 = zext i1 %r2639 to i64
  store i64 %r2640, ptr %t2641
  %r2642 = load i64, ptr %t2641
  %r2643 = icmp ne i64 %r2642, 0
  store i64 zeroinitializer, ptr %t2644
  br i1 %r2643, label %L2645, label %L2647
L2645:
  store i64 13, ptr %t2648
  %r2649 = load i64, ptr %t2648
  ret i64 %r2649
L2650:
  store i64 0, ptr %t2644
  br label %L2647
L2647:
  %r2651 = load i64, ptr %t2415
  store i64 %r2651, ptr %t2652
  store i64 -100000000000000, ptr %t2653
  %r2654 = load i64, ptr %t2652
  %r2655 = load i64, ptr %t2653
  %r2656 = icmp sgt i64 %r2654, %r2655
  %r2657 = zext i1 %r2656 to i64
  store i64 %r2657, ptr %t2658
  %r2659 = load i64, ptr %t2658
  %r2660 = icmp ne i64 %r2659, 0
  store i64 zeroinitializer, ptr %t2661
  br i1 %r2660, label %L2662, label %L2664
L2662:
  store i64 14, ptr %t2665
  %r2666 = load i64, ptr %t2665
  ret i64 %r2666
L2667:
  store i64 0, ptr %t2661
  br label %L2664
L2664:
  store i64 15, ptr %t2668
  %r2669 = load i64, ptr %t2668
  ret i64 %r2669
L2670:
  store i64 0, ptr %t2596
  br label %L2599
L2599:
  %r2671 = load i64, ptr %t2415
  store i64 %r2671, ptr %t2672
  store i64 -10000000000000000, ptr %t2673
  %r2674 = load i64, ptr %t2672
  %r2675 = load i64, ptr %t2673
  %r2676 = icmp sgt i64 %r2674, %r2675
  %r2677 = zext i1 %r2676 to i64
  store i64 %r2677, ptr %t2678
  %r2679 = load i64, ptr %t2678
  %r2680 = icmp ne i64 %r2679, 0
  store i64 zeroinitializer, ptr %t2681
  br i1 %r2680, label %L2682, label %L2684
L2682:
  store i64 16, ptr %t2685
  %r2686 = load i64, ptr %t2685
  ret i64 %r2686
L2687:
  store i64 0, ptr %t2681
  br label %L2684
L2684:
  %r2688 = load i64, ptr %t2415
  store i64 %r2688, ptr %t2689
  store i64 -100000000000000000, ptr %t2690
  %r2691 = load i64, ptr %t2689
  %r2692 = load i64, ptr %t2690
  %r2693 = icmp sgt i64 %r2691, %r2692
  %r2694 = zext i1 %r2693 to i64
  store i64 %r2694, ptr %t2695
  %r2696 = load i64, ptr %t2695
  %r2697 = icmp ne i64 %r2696, 0
  store i64 zeroinitializer, ptr %t2698
  br i1 %r2697, label %L2699, label %L2701
L2699:
  store i64 17, ptr %t2702
  %r2703 = load i64, ptr %t2702
  ret i64 %r2703
L2704:
  store i64 0, ptr %t2698
  br label %L2701
L2701:
  %r2705 = load i64, ptr %t2415
  store i64 %r2705, ptr %t2706
  store i64 -1000000000000000000, ptr %t2707
  %r2708 = load i64, ptr %t2706
  %r2709 = load i64, ptr %t2707
  %r2710 = icmp sgt i64 %r2708, %r2709
  %r2711 = zext i1 %r2710 to i64
  store i64 %r2711, ptr %t2712
  %r2713 = load i64, ptr %t2712
  %r2714 = icmp ne i64 %r2713, 0
  store i64 zeroinitializer, ptr %t2715
  br i1 %r2714, label %L2716, label %L2718
L2716:
  store i64 18, ptr %t2719
  %r2720 = load i64, ptr %t2719
  ret i64 %r2720
L2721:
  store i64 0, ptr %t2715
  br label %L2718
L2718:
  store i64 19, ptr %t2722
  %r2723 = load i64, ptr %t2722
  ret i64 %r2723
}
define i64 @rt_push_decimal(i64 %a126,i64 %a127,i64 %a128) {
entry:
  %t2724 = alloca i64
  %t2725 = alloca i64
  %t2726 = alloca i64
  %t2728 = alloca i64
  %t2729 = alloca i64
  %t2734 = alloca i64
  %t2736 = alloca i64
  %t2742 = alloca i64
  %t2745 = alloca i64
  %t2748 = alloca i64
  %t2750 = alloca i64
  %t2752 = alloca i64
  %t2753 = alloca i64
  %t2755 = alloca i64
  %t2757 = alloca i64
  %t2759 = alloca i64
  %t2765 = alloca i64
  %t2766 = alloca i64
  %t2771 = alloca i64
  %t2780 = alloca i64
  %t2784 = alloca i64
  %t2787 = alloca i64
  %t2791 = alloca i64
  %t2775 = alloca i64
  %t2794 = alloca i64
  %t2795 = alloca i64
  %t2800 = alloca i64
  %t2807 = alloca i64
  %t2809 = alloca i64
  %t2813 = alloca i64
  %t2803 = alloca i64
  %t2816 = alloca i64
  %t2819 = alloca i64
  %t2821 = alloca i64
  %t2823 = alloca i64
  %t2824 = alloca i64
  %t2829 = alloca i64
  %t2836 = alloca i64
  %t2840 = alloca i64
  %t2832 = alloca i64
  %t2843 = alloca i64
  %t2850 = alloca i64
  %t2854 = alloca i64
  %t2846 = alloca i64
  %t2857 = alloca i64
  %t2860 = alloca i64
  %t2862 = alloca i64
  %t2864 = alloca i64
  %t2867 = alloca i64
  %t2869 = alloca i64
  %t2871 = alloca i64
  %t2873 = alloca i64
  %t2877 = alloca i64
  %t2879 = alloca i64
  %t2881 = alloca i64
  %t2884 = alloca i64
  %t2887 = alloca i64
  %t2889 = alloca i64
  %t2891 = alloca i64
  %t2894 = alloca i64
  %t2897 = alloca i64
  %t2899 = alloca i64
  %t2901 = alloca i64
  %t2903 = alloca i64
  %t2905 = alloca i64
  %t2906 = alloca i64
  %t2911 = alloca i64
  %t2918 = alloca i64
  %t2922 = alloca i64
  %t2925 = alloca i64
  %t2927 = alloca i64
  %t2931 = alloca i64
  %t2933 = alloca i64
  %t2935 = alloca i64
  %t2939 = alloca i64
  %t2942 = alloca i64
  %t2914 = alloca i64
  %t2944 = alloca i64
  %t2947 = alloca i64
  %t2950 = alloca i64
  %t2956 = alloca i64
  %t2964 = alloca i64
  %t2966 = alloca i64
  %t2970 = alloca i64
  %t2972 = alloca i64
  %t2975 = alloca i64
  %t2959 = alloca i64
  %t2977 = alloca i64
  %t2980 = alloca i64
  %t2983 = alloca i64
  store i64 %a126, ptr %t2724
  store i64 %a127, ptr %t2725
  store i64 %a128, ptr %t2726
  %r2727 = load i64, ptr %t2725
  store i64 %r2727, ptr %t2728
  store i64 0, ptr %t2729
  %r2730 = load i64, ptr %t2728
  %r2731 = load i64, ptr %t2729
  %r2732 = icmp slt i64 %r2730, %r2731
  %r2733 = zext i1 %r2732 to i64
  store i64 %r2733, ptr %t2734
  %r2735 = load i64, ptr %t2734
  store i64 %r2735, ptr %t2736
  %r2737 = load i64, ptr %t2736
  %r2738 = icmp ne i64 %r2737, 0
  br i1 %r2738, label %L2739, label %L2740
L2739:
  %r2741 = load i64, ptr %t2726
  store i64 %r2741, ptr %t2742
  %r2743 = load i64, ptr %t2742
  %r2744 = xor i64 %r2743, 1
  store i64 %r2744, ptr %t2745
  %r2746 = load i64, ptr %t2745
  store i64 %r2746, ptr %t2736
  br label %L2740
L2740:
  %r2747 = load i64, ptr %t2736
  store i64 %r2747, ptr %t2748
  %r2749 = load i64, ptr %t2725
  store i64 %r2749, ptr %t2750
  %r2751 = load i64, ptr %t2750
  store i64 %r2751, ptr %t2752
  store i64 -1, ptr %t2753
  %r2754 = load i64, ptr %t2753
  store i64 %r2754, ptr %t2755
  %r2756 = load i64, ptr %t2726
  store i64 %r2756, ptr %t2757
  %r2758 = load i64, ptr %t2757
  store i64 %r2758, ptr %t2759
  %r2760 = load i64, ptr %t2759
  %r2761 = icmp ne i64 %r2760, 0
  br i1 %r2761, label %L2762, label %L2763
L2762:
  %r2764 = load i64, ptr %t2725
  store i64 %r2764, ptr %t2765
  store i64 0, ptr %t2766
  %r2767 = load i64, ptr %t2765
  %r2768 = load i64, ptr %t2766
  %r2769 = icmp slt i64 %r2767, %r2768
  %r2770 = zext i1 %r2769 to i64
  store i64 %r2770, ptr %t2771
  %r2772 = load i64, ptr %t2771
  store i64 %r2772, ptr %t2759
  br label %L2763
L2763:
  %r2773 = load i64, ptr %t2759
  %r2774 = icmp ne i64 %r2773, 0
  store i64 zeroinitializer, ptr %t2775
  br i1 %r2774, label %L2776, label %L2778
L2776:
  %r2779 = load i64, ptr %t2725
  store i64 %r2779, ptr %t2780
  %r2781 = load i64, ptr %t2780
  %r2782 = load i64, ptr %t2780
  %r2783 = call i64 @tr_udiv10(i64 %r2782)
  store i64 %r2783, ptr %t2784
  %r2785 = load i64, ptr %t2784
  store i64 %r2785, ptr %t2752
  %r2786 = load i64, ptr %t2725
  store i64 %r2786, ptr %t2787
  %r2788 = load i64, ptr %t2787
  %r2789 = load i64, ptr %t2787
  %r2790 = call i64 @tr_urem10(i64 %r2789)
  store i64 %r2790, ptr %t2791
  %r2792 = load i64, ptr %t2791
  store i64 %r2792, ptr %t2755
  store i64 0, ptr %t2775
  br label %L2778
L2778:
  %r2793 = load i64, ptr %t2752
  store i64 %r2793, ptr %t2794
  store i64 0, ptr %t2795
  %r2796 = load i64, ptr %t2794
  %r2797 = load i64, ptr %t2795
  %r2798 = icmp sgt i64 %r2796, %r2797
  %r2799 = zext i1 %r2798 to i64
  store i64 %r2799, ptr %t2800
  %r2801 = load i64, ptr %t2800
  %r2802 = icmp ne i64 %r2801, 0
  store i64 zeroinitializer, ptr %t2803
  br i1 %r2802, label %L2804, label %L2806
L2804:
  store i64 0, ptr %t2807
  %r2808 = load i64, ptr %t2752
  store i64 %r2808, ptr %t2809
  %r2810 = load i64, ptr %t2807
  %r2811 = load i64, ptr %t2809
  %r2812 = call i64 @rt_sub(i64 %r2810, i64 %r2811)
  store i64 %r2812, ptr %t2813
  %r2814 = load i64, ptr %t2813
  store i64 %r2814, ptr %t2752
  store i64 0, ptr %t2803
  br label %L2806
L2806:
  %r2815 = load i64, ptr %t2752
  store i64 %r2815, ptr %t2816
  %r2817 = load i64, ptr %t2816
  %r2818 = call i64 @rt_decimal_digits(i64 %r2817)
  store i64 %r2818, ptr %t2819
  %r2820 = load i64, ptr %t2819
  store i64 %r2820, ptr %t2821
  %r2822 = load i64, ptr %t2755
  store i64 %r2822, ptr %t2823
  store i64 0, ptr %t2824
  %r2825 = load i64, ptr %t2823
  %r2826 = load i64, ptr %t2824
  %r2827 = icmp sge i64 %r2825, %r2826
  %r2828 = zext i1 %r2827 to i64
  store i64 %r2828, ptr %t2829
  %r2830 = load i64, ptr %t2829
  %r2831 = icmp ne i64 %r2830, 0
  store i64 zeroinitializer, ptr %t2832
  br i1 %r2831, label %L2833, label %L2835
L2833:
  store i64 1, ptr %t2836
  %r2837 = load i64, ptr %t2821
  %r2838 = load i64, ptr %t2836
  %r2839 = call i64 @rt_add(i64 %r2837, i64 %r2838)
  store i64 %r2839, ptr %t2840
  %r2841 = load i64, ptr %t2840
  store i64 %r2841, ptr %t2821
  store i64 0, ptr %t2832
  br label %L2835
L2835:
  %r2842 = load i64, ptr %t2748
  store i64 %r2842, ptr %t2843
  %r2844 = load i64, ptr %t2843
  %r2845 = icmp ne i64 %r2844, 0
  store i64 zeroinitializer, ptr %t2846
  br i1 %r2845, label %L2847, label %L2849
L2847:
  store i64 1, ptr %t2850
  %r2851 = load i64, ptr %t2821
  %r2852 = load i64, ptr %t2850
  %r2853 = call i64 @rt_add(i64 %r2851, i64 %r2852)
  store i64 %r2853, ptr %t2854
  %r2855 = load i64, ptr %t2854
  store i64 %r2855, ptr %t2821
  store i64 0, ptr %t2846
  br label %L2849
L2849:
  %r2856 = load i64, ptr %t2724
  store i64 %r2856, ptr %t2857
  %r2858 = load i64, ptr %t2857
  %r2859 = call i64 @rt_sv_obj(i64 %r2858)
  store i64 %r2859, ptr %t2860
  %r2861 = load i64, ptr %t2860
  store i64 %r2861, ptr %t2862
  %r2863 = load i64, ptr %t2862
  store i64 %r2863, ptr %t2864
  %r2865 = load i64, ptr %t2864
  %r2866 = call i64 @rt_peek(i64 %r2865)
  store i64 %r2866, ptr %t2867
  %r2868 = load i64, ptr %t2867
  store i64 %r2868, ptr %t2869
  %r2870 = load i64, ptr %t2869
  store i64 %r2870, ptr %t2871
  %r2872 = load i64, ptr %t2821
  store i64 %r2872, ptr %t2873
  %r2874 = load i64, ptr %t2871
  %r2875 = load i64, ptr %t2873
  %r2876 = call i64 @rt_add(i64 %r2874, i64 %r2875)
  store i64 %r2876, ptr %t2877
  %r2878 = load i64, ptr %t2877
  store i64 %r2878, ptr %t2879
  %r2880 = load i64, ptr %t2862
  store i64 %r2880, ptr %t2881
  %r2882 = load i64, ptr %t2881
  %r2883 = load i64, ptr %t2879
  store i64 %r2883, ptr %t2884
  %r2885 = load i64, ptr %t2884
  %r2886 = call i64 @rt_s_reserve(i64 %r2882,i64 %r2885)
  store i64 %r2886, ptr %t2887
  %r2888 = load i64, ptr %t2862
  store i64 %r2888, ptr %t2889
  %r2890 = load i64, ptr %t2889
  store i64 2, ptr %t2891
  %r2892 = load i64, ptr %t2891
  %r2893 = call i64 @rt_at(i64 %r2890,i64 %r2892)
  store i64 %r2893, ptr %t2894
  %r2895 = load i64, ptr %t2894
  %r2896 = call i64 @rt_peek(i64 %r2895)
  store i64 %r2896, ptr %t2897
  %r2898 = load i64, ptr %t2897
  store i64 %r2898, ptr %t2899
  %r2900 = load i64, ptr %t2879
  store i64 %r2900, ptr %t2901
  %r2902 = load i64, ptr %t2901
  store i64 %r2902, ptr %t2903
  %r2904 = load i64, ptr %t2755
  store i64 %r2904, ptr %t2905
  store i64 0, ptr %t2906
  %r2907 = load i64, ptr %t2905
  %r2908 = load i64, ptr %t2906
  %r2909 = icmp sge i64 %r2907, %r2908
  %r2910 = zext i1 %r2909 to i64
  store i64 %r2910, ptr %t2911
  %r2912 = load i64, ptr %t2911
  %r2913 = icmp ne i64 %r2912, 0
  store i64 zeroinitializer, ptr %t2914
  br i1 %r2913, label %L2915, label %L2917
L2915:
  store i64 1, ptr %t2918
  %r2919 = load i64, ptr %t2903
  %r2920 = load i64, ptr %t2918
  %r2921 = call i64 @rt_sub(i64 %r2919, i64 %r2920)
  store i64 %r2921, ptr %t2922
  %r2923 = load i64, ptr %t2922
  store i64 %r2923, ptr %t2903
  %r2924 = load i64, ptr %t2899
  store i64 %r2924, ptr %t2925
  %r2926 = load i64, ptr %t2903
  store i64 %r2926, ptr %t2927
  %r2928 = load i64, ptr %t2925
  %r2929 = load i64, ptr %t2927
  %r2930 = call i64 @rt_add(i64 %r2928, i64 %r2929)
  store i64 %r2930, ptr %t2931
  %r2932 = load i64, ptr %t2931
  store i64 48, ptr %t2933
  %r2934 = load i64, ptr %t2755
  store i64 %r2934, ptr %t2935
  %r2936 = load i64, ptr %t2933
  %r2937 = load i64, ptr %t2935
  %r2938 = call i64 @rt_add(i64 %r2936, i64 %r2937)
  store i64 %r2938, ptr %t2939
  %r2940 = load i64, ptr %t2939
  %r2941 = call i64 @rt_poke8(i64 %r2932,i64 %r2940)
  store i64 %r2941, ptr %t2942
  store i64 0, ptr %t2914
  br label %L2917
L2917:
  %r2943 = load i64, ptr %t2899
  store i64 %r2943, ptr %t2944
  %r2945 = load i64, ptr %t2944
  %r2946 = load i64, ptr %t2903
  store i64 %r2946, ptr %t2947
  %r2948 = load i64, ptr %t2947
  %r2949 = load i64, ptr %t2752
  store i64 %r2949, ptr %t2950
  %r2951 = load i64, ptr %t2950
  %r2952 = load i64, ptr %t2944
  %r2953 = load i64, ptr %t2947
  %r2954 = load i64, ptr %t2950
  call void @tr_decimal_write(i64 %r2952, i64 %r2953, i64 %r2954)
  %r2955 = load i64, ptr %t2748
  store i64 %r2955, ptr %t2956
  %r2957 = load i64, ptr %t2956
  %r2958 = icmp ne i64 %r2957, 0
  store i64 zeroinitializer, ptr %t2959
  br i1 %r2958, label %L2960, label %L2962
L2960:
  %r2963 = load i64, ptr %t2899
  store i64 %r2963, ptr %t2964
  %r2965 = load i64, ptr %t2869
  store i64 %r2965, ptr %t2966
  %r2967 = load i64, ptr %t2964
  %r2968 = load i64, ptr %t2966
  %r2969 = call i64 @rt_add(i64 %r2967, i64 %r2968)
  store i64 %r2969, ptr %t2970
  %r2971 = load i64, ptr %t2970
  store i64 45, ptr %t2972
  %r2973 = load i64, ptr %t2972
  %r2974 = call i64 @rt_poke8(i64 %r2971,i64 %r2973)
  store i64 %r2974, ptr %t2975
  store i64 0, ptr %t2959
  br label %L2962
L2962:
  %r2976 = load i64, ptr %t2862
  store i64 %r2976, ptr %t2977
  %r2978 = load i64, ptr %t2977
  %r2979 = load i64, ptr %t2879
  store i64 %r2979, ptr %t2980
  %r2981 = load i64, ptr %t2980
  %r2982 = call i64 @rt_poke(i64 %r2978,i64 %r2981)
  store i64 %r2982, ptr %t2983
  ret i64 0
}
define i64 @rt_push_float(i64 %a129,i64 %a130,i64 %a131) {
entry:
  %t2984 = alloca i64
  %t2985 = alloca i64
  %t2986 = alloca i64
  %t2988 = alloca i64
  %t2990 = alloca i64
  %t2992 = alloca i64
  %t2993 = alloca i64
  %t2998 = alloca i64
  %t3006 = alloca i64
  %t3010 = alloca i64
  %t3001 = alloca i64
  %t3013 = alloca i64
  %t3017 = alloca i64
  %t3019 = alloca i64
  %t3021 = alloca i64
  %t3022 = alloca i64
  %t3027 = alloca i64
  %t3035 = alloca i64
  %t3037 = alloca i64
  %t3040 = alloca i64
  %t3042 = alloca i64
  %t3044 = alloca i64
  %t3047 = alloca i64
  %t3049 = alloca i64
  %t3051 = alloca i64
  %t3054 = alloca i64
  %t3030 = alloca i64
  %t3057 = alloca i64
  %t3058 = alloca i64
  %t3063 = alloca i64
  %t3071 = alloca i64
  %t3073 = alloca i64
  %t3076 = alloca i64
  %t3066 = alloca i64
  %t3078 = alloca i64
  %t3079 = alloca i64
  %t3084 = alloca i64
  %t3092 = alloca i64
  %t3094 = alloca i64
  %t3097 = alloca i64
  %t3099 = alloca i64
  %t3101 = alloca i64
  %t3104 = alloca i64
  %t3106 = alloca i64
  %t3108 = alloca i64
  %t3111 = alloca i64
  %t3087 = alloca i64
  %t3113 = alloca i64
  %t3115 = alloca i64
  %t3118 = alloca i64
  %t3120 = alloca i64
  %t3121 = alloca i64
  %t3123 = alloca i64
  %t3124 = alloca i64
  %t3126 = alloca i64
  %t3131 = alloca i64
  %t3135 = alloca i64
  %t3137 = alloca i64
  %t3140 = alloca i64
  %t3143 = alloca i64
  %t3150 = alloca i64
  %t3152 = alloca i64
  %t3156 = alloca i64
  %t3158 = alloca i64
  %t3160 = alloca i64
  %t3163 = alloca i64
  %t3166 = alloca i64
  %t3172 = alloca i64
  %t3174 = alloca i64
  %t3176 = alloca i64
  %t3177 = alloca i64
  %t3182 = alloca i64
  %t3184 = alloca i64
  %t3190 = alloca i64
  %t3191 = alloca i64
  %t3196 = alloca i64
  %t3204 = alloca i64
  %t3206 = alloca i64
  %t3210 = alloca i64
  %t3200 = alloca i64
  %t3213 = alloca i64
  %t3216 = alloca i64
  %t3219 = alloca i64
  %t3221 = alloca i64
  store i64 %a129, ptr %t2984
  store i64 %a130, ptr %t2985
  store i64 %a131, ptr %t2986
  %r2987 = load i64, ptr %t2985
  store i64 %r2987, ptr %t2988
  %r2989 = load i64, ptr %t2988
  store i64 %r2989, ptr %t2990
  %r2991 = load i64, ptr %t2986
  store i64 %r2991, ptr %t2992
  store i64 0, ptr %t2993
  %r2994 = load i64, ptr %t2992
  %r2995 = load i64, ptr %t2993
  %r2996 = icmp ne i64 %r2994, %r2995
  %r2997 = zext i1 %r2996 to i64
  store i64 %r2997, ptr %t2998
  %r2999 = load i64, ptr %t2998
  %r3000 = icmp ne i64 %r2999, 0
  store i64 zeroinitializer, ptr %t3001
  br i1 %r3000, label %L3002, label %L3004
L3002:
  %r3005 = load i64, ptr %t2985
  store i64 %r3005, ptr %t3006
  %r3007 = load i64, ptr %t3006
  %r3008 = load i64, ptr %t3006
  %r3009 = call i64 @tr_fwiden(i64 %r3008)
  store i64 %r3009, ptr %t3010
  %r3011 = load i64, ptr %t3010
  store i64 %r3011, ptr %t2990
  store i64 0, ptr %t3001
  br label %L3004
L3004:
  %r3012 = load i64, ptr %t2990
  store i64 %r3012, ptr %t3013
  %r3014 = load i64, ptr %t3013
  %r3015 = load i64, ptr %t3013
  %r3016 = call i64 @tr_fclass(i64 %r3015)
  store i64 %r3016, ptr %t3017
  %r3018 = load i64, ptr %t3017
  store i64 %r3018, ptr %t3019
  %r3020 = load i64, ptr %t3019
  store i64 %r3020, ptr %t3021
  store i64 1, ptr %t3022
  %r3023 = load i64, ptr %t3021
  %r3024 = load i64, ptr %t3022
  %r3025 = icmp eq i64 %r3023, %r3024
  %r3026 = zext i1 %r3025 to i64
  store i64 %r3026, ptr %t3027
  %r3028 = load i64, ptr %t3027
  %r3029 = icmp ne i64 %r3028, 0
  store i64 zeroinitializer, ptr %t3030
  br i1 %r3029, label %L3031, label %L3033
L3031:
  %r3034 = load i64, ptr %t2984
  store i64 %r3034, ptr %t3035
  %r3036 = load i64, ptr %t3035
  store i64 78, ptr %t3037
  %r3038 = load i64, ptr %t3037
  %r3039 = call i64 @rt_str_push_byte(i64 %r3036,i64 %r3038)
  store i64 %r3039, ptr %t3040
  %r3041 = load i64, ptr %t2984
  store i64 %r3041, ptr %t3042
  %r3043 = load i64, ptr %t3042
  store i64 97, ptr %t3044
  %r3045 = load i64, ptr %t3044
  %r3046 = call i64 @rt_str_push_byte(i64 %r3043,i64 %r3045)
  store i64 %r3046, ptr %t3047
  %r3048 = load i64, ptr %t2984
  store i64 %r3048, ptr %t3049
  %r3050 = load i64, ptr %t3049
  store i64 78, ptr %t3051
  %r3052 = load i64, ptr %t3051
  %r3053 = call i64 @rt_str_push_byte(i64 %r3050,i64 %r3052)
  store i64 %r3053, ptr %t3054
  ret i64 0
L3055:
  store i64 0, ptr %t3030
  br label %L3033
L3033:
  %r3056 = load i64, ptr %t3019
  store i64 %r3056, ptr %t3057
  store i64 3, ptr %t3058
  %r3059 = load i64, ptr %t3057
  %r3060 = load i64, ptr %t3058
  %r3061 = icmp eq i64 %r3059, %r3060
  %r3062 = zext i1 %r3061 to i64
  store i64 %r3062, ptr %t3063
  %r3064 = load i64, ptr %t3063
  %r3065 = icmp ne i64 %r3064, 0
  store i64 zeroinitializer, ptr %t3066
  br i1 %r3065, label %L3067, label %L3069
L3067:
  %r3070 = load i64, ptr %t2984
  store i64 %r3070, ptr %t3071
  %r3072 = load i64, ptr %t3071
  store i64 45, ptr %t3073
  %r3074 = load i64, ptr %t3073
  %r3075 = call i64 @rt_str_push_byte(i64 %r3072,i64 %r3074)
  store i64 %r3075, ptr %t3076
  store i64 0, ptr %t3066
  br label %L3069
L3069:
  %r3077 = load i64, ptr %t3019
  store i64 %r3077, ptr %t3078
  store i64 2, ptr %t3079
  %r3080 = load i64, ptr %t3078
  %r3081 = load i64, ptr %t3079
  %r3082 = icmp sge i64 %r3080, %r3081
  %r3083 = zext i1 %r3082 to i64
  store i64 %r3083, ptr %t3084
  %r3085 = load i64, ptr %t3084
  %r3086 = icmp ne i64 %r3085, 0
  store i64 zeroinitializer, ptr %t3087
  br i1 %r3086, label %L3088, label %L3090
L3088:
  %r3091 = load i64, ptr %t2984
  store i64 %r3091, ptr %t3092
  %r3093 = load i64, ptr %t3092
  store i64 105, ptr %t3094
  %r3095 = load i64, ptr %t3094
  %r3096 = call i64 @rt_str_push_byte(i64 %r3093,i64 %r3095)
  store i64 %r3096, ptr %t3097
  %r3098 = load i64, ptr %t2984
  store i64 %r3098, ptr %t3099
  %r3100 = load i64, ptr %t3099
  store i64 110, ptr %t3101
  %r3102 = load i64, ptr %t3101
  %r3103 = call i64 @rt_str_push_byte(i64 %r3100,i64 %r3102)
  store i64 %r3103, ptr %t3104
  %r3105 = load i64, ptr %t2984
  store i64 %r3105, ptr %t3106
  %r3107 = load i64, ptr %t3106
  store i64 102, ptr %t3108
  %r3109 = load i64, ptr %t3108
  %r3110 = call i64 @rt_str_push_byte(i64 %r3107,i64 %r3109)
  store i64 %r3110, ptr %t3111
  ret i64 0
L3112:
  store i64 0, ptr %t3087
  br label %L3090
L3090:
  store i64 0, ptr %t3113
  %r3114 = load i64, ptr %t3113
  store i64 48, ptr %t3115
  %r3116 = load i64, ptr %t3115
  %r3117 = call i64 @rt_resize(i64 %r3114,i64 %r3116)
  store i64 %r3117, ptr %t3118
  %r3119 = load i64, ptr %t3118
  store i64 %r3119, ptr %t3120
  store i64 1, ptr %t3121
  %r3122 = load i64, ptr %t3121
  store i64 %r3122, ptr %t3123
  store i64 1, ptr %t3124
  %r3125 = load i64, ptr %t3124
  store i64 %r3125, ptr %t3126
  br label %L3127
L3127:
  %r3130 = load i64, ptr %t3126
  store i64 %r3130, ptr %t3131
  %r3132 = load i64, ptr %t3131
  %r3133 = icmp ne i64 %r3132, 0
  br i1 %r3133, label %L3128, label %L3129
L3128:
  %r3134 = load i64, ptr %t3120
  store i64 %r3134, ptr %t3135
  %r3136 = load i64, ptr %t3135
  store i64 48, ptr %t3137
  %r3138 = load i64, ptr %t3137
  %r3139 = load i64, ptr %t3123
  store i64 %r3139, ptr %t3140
  %r3141 = load i64, ptr %t3140
  %r3142 = load i64, ptr %t2990
  store i64 %r3142, ptr %t3143
  %r3144 = load i64, ptr %t3143
  %r3145 = load i64, ptr %t3135
  %r3146 = load i64, ptr %t3137
  %r3147 = load i64, ptr %t3140
  %r3148 = load i64, ptr %t3143
  %r3149 = call i64 @tr_fmt_g(i64 %r3145, i64 %r3146, i64 %r3147, i64 %r3148)
  store i64 %r3149, ptr %t3150
  %r3151 = load i64, ptr %t3120
  store i64 %r3151, ptr %t3152
  %r3153 = load i64, ptr %t3152
  %r3154 = load i64, ptr %t3152
  %r3155 = call i64 @tr_strtod(i64 %r3154)
  store i64 %r3155, ptr %t3156
  %r3157 = load i64, ptr %t3156
  store i64 %r3157, ptr %t3158
  %r3159 = load i64, ptr %t3158
  store i64 %r3159, ptr %t3160
  %r3161 = load i64, ptr %t3160
  %r3162 = load i64, ptr %t2990
  store i64 %r3162, ptr %t3163
  %r3164 = load i64, ptr %t3163
  %r3165 = load i64, ptr %t2986
  store i64 %r3165, ptr %t3166
  %r3167 = load i64, ptr %t3166
  %r3168 = load i64, ptr %t3160
  %r3169 = load i64, ptr %t3163
  %r3170 = load i64, ptr %t3166
  %r3171 = call i64 @tr_fsame(i64 %r3168, i64 %r3169, i64 %r3170)
  store i64 %r3171, ptr %t3172
  %r3173 = load i64, ptr %t3172
  store i64 %r3173, ptr %t3174
  %r3175 = load i64, ptr %t3174
  store i64 %r3175, ptr %t3176
  store i64 0, ptr %t3177
  %r3178 = load i64, ptr %t3176
  %r3179 = load i64, ptr %t3177
  %r3180 = icmp ne i64 %r3178, %r3179
  %r3181 = zext i1 %r3180 to i64
  store i64 %r3181, ptr %t3182
  %r3183 = load i64, ptr %t3182
  store i64 %r3183, ptr %t3184
  %r3185 = load i64, ptr %t3184
  %r3186 = icmp ne i64 %r3185, 0
  br i1 %r3186, label %L3188, label %L3187
L3187:
  %r3189 = load i64, ptr %t3123
  store i64 %r3189, ptr %t3190
  store i64 17, ptr %t3191
  %r3192 = load i64, ptr %t3190
  %r3193 = load i64, ptr %t3191
  %r3194 = icmp sge i64 %r3192, %r3193
  %r3195 = zext i1 %r3194 to i64
  store i64 %r3195, ptr %t3196
  %r3197 = load i64, ptr %t3196
  store i64 %r3197, ptr %t3184
  br label %L3188
L3188:
  %r3198 = load i64, ptr %t3184
  %r3199 = icmp ne i64 %r3198, 0
  store i64 zeroinitializer, ptr %t3200
  br i1 %r3199, label %L3201, label %L3202
L3201:
  store i64 0, ptr %t3204
  %r3205 = load i64, ptr %t3204
  store i64 %r3205, ptr %t3126
  store i64 0, ptr %t3200
  br label %L3203
L3202:
  store i64 1, ptr %t3206
  %r3207 = load i64, ptr %t3123
  %r3208 = load i64, ptr %t3206
  %r3209 = call i64 @rt_add(i64 %r3207, i64 %r3208)
  store i64 %r3209, ptr %t3210
  %r3211 = load i64, ptr %t3210
  store i64 %r3211, ptr %t3123
  store i64 0, ptr %t3200
  br label %L3203
L3203:
  br label %L3127
L3129:
  %r3212 = load i64, ptr %t2984
  store i64 %r3212, ptr %t3213
  %r3214 = load i64, ptr %t3213
  %r3215 = load i64, ptr %t3120
  store i64 %r3215, ptr %t3216
  %r3217 = load i64, ptr %t3216
  %r3218 = call i64 @rt_str_push_cstr(i64 %r3214,i64 %r3217)
  store i64 %r3218, ptr %t3219
  %r3220 = load i64, ptr %t3120
  store i64 %r3220, ptr %t3221
  %r3222 = load i64, ptr %t3221
  %r3223 = load i64, ptr %t3221
  call void @free(i64 %r3223)
  ret i64 0
}
define i64 @rt_str_push_value(i64 %a132,i64 %a133,i64 %a134) {
entry:
  %t3224 = alloca i64
  %t3225 = alloca i64
  %t3226 = alloca i64
  %t3228 = alloca i64
  %t3229 = alloca i64
  %t3234 = alloca i64
  %t3242 = alloca i64
  %t3245 = alloca i64
  %t3248 = alloca i64
  %t3237 = alloca i64
  %t3252 = alloca i64
  %t3253 = alloca i64
  %t3258 = alloca i64
  %t3266 = alloca i64
  %t3269 = alloca i64
  %t3272 = alloca i64
  %t3261 = alloca i64
  %t3276 = alloca i64
  %t3277 = alloca i64
  %t3282 = alloca i64
  %t3290 = alloca i64
  %t3291 = alloca i64
  %t3296 = alloca i64
  %t3304 = alloca i64
  %t3306 = alloca i64
  %t3309 = alloca i64
  %t3311 = alloca i64
  %t3313 = alloca i64
  %t3316 = alloca i64
  %t3318 = alloca i64
  %t3320 = alloca i64
  %t3323 = alloca i64
  %t3325 = alloca i64
  %t3327 = alloca i64
  %t3330 = alloca i64
  %t3332 = alloca i64
  %t3334 = alloca i64
  %t3337 = alloca i64
  %t3339 = alloca i64
  %t3341 = alloca i64
  %t3344 = alloca i64
  %t3346 = alloca i64
  %t3348 = alloca i64
  %t3351 = alloca i64
  %t3353 = alloca i64
  %t3355 = alloca i64
  %t3358 = alloca i64
  %t3360 = alloca i64
  %t3362 = alloca i64
  %t3365 = alloca i64
  %t3299 = alloca i64
  %t3366 = alloca i64
  %t3285 = alloca i64
  %t3370 = alloca i64
  %t3371 = alloca i64
  %t3376 = alloca i64
  %t3384 = alloca i64
  %t3387 = alloca i64
  %t3389 = alloca i64
  %t3392 = alloca i64
  %t3393 = alloca i64
  %t3379 = alloca i64
  %t3397 = alloca i64
  %t3398 = alloca i64
  %t3403 = alloca i64
  %t3411 = alloca i64
  %t3414 = alloca i64
  %t3416 = alloca i64
  %t3419 = alloca i64
  %t3420 = alloca i64
  %t3406 = alloca i64
  %t3424 = alloca i64
  %t3425 = alloca i64
  %t3430 = alloca i64
  %t3438 = alloca i64
  %t3441 = alloca i64
  %t3443 = alloca i64
  %t3446 = alloca i64
  %t3447 = alloca i64
  %t3433 = alloca i64
  %t3451 = alloca i64
  %t3454 = alloca i64
  %t3456 = alloca i64
  %t3459 = alloca i64
  %t3460 = alloca i64
  store i64 %a132, ptr %t3224
  store i64 %a133, ptr %t3225
  store i64 %a134, ptr %t3226
  %r3227 = load i64, ptr %t3225
  store i64 %r3227, ptr %t3228
  store i64 3, ptr %t3229
  %r3230 = load i64, ptr %t3228
  %r3231 = load i64, ptr %t3229
  %r3232 = icmp eq i64 %r3230, %r3231
  %r3233 = zext i1 %r3232 to i64
  store i64 %r3233, ptr %t3234
  %r3235 = load i64, ptr %t3234
  %r3236 = icmp ne i64 %r3235, 0
  store i64 zeroinitializer, ptr %t3237
  br i1 %r3236, label %L3238, label %L3240
L3238:
  %r3241 = load i64, ptr %t3224
  store i64 %r3241, ptr %t3242
  %r3243 = load i64, ptr %t3242
  %r3244 = load i64, ptr %t3226
  store i64 %r3244, ptr %t3245
  %r3246 = load i64, ptr %t3245
  %r3247 = call i64 @rt_str_push_handle(i64 %r3243,i64 %r3246)
  store i64 %r3247, ptr %t3248
  %r3249 = load i64, ptr %t3248
  ret i64 %r3249
L3250:
  store i64 0, ptr %t3237
  br label %L3240
L3240:
  %r3251 = load i64, ptr %t3225
  store i64 %r3251, ptr %t3252
  store i64 2, ptr %t3253
  %r3254 = load i64, ptr %t3252
  %r3255 = load i64, ptr %t3253
  %r3256 = icmp eq i64 %r3254, %r3255
  %r3257 = zext i1 %r3256 to i64
  store i64 %r3257, ptr %t3258
  %r3259 = load i64, ptr %t3258
  %r3260 = icmp ne i64 %r3259, 0
  store i64 zeroinitializer, ptr %t3261
  br i1 %r3260, label %L3262, label %L3264
L3262:
  %r3265 = load i64, ptr %t3224
  store i64 %r3265, ptr %t3266
  %r3267 = load i64, ptr %t3266
  %r3268 = load i64, ptr %t3226
  store i64 %r3268, ptr %t3269
  %r3270 = load i64, ptr %t3269
  %r3271 = call i64 @rt_str_push_char(i64 %r3267,i64 %r3270)
  store i64 %r3271, ptr %t3272
  %r3273 = load i64, ptr %t3272
  ret i64 %r3273
L3274:
  store i64 0, ptr %t3261
  br label %L3264
L3264:
  %r3275 = load i64, ptr %t3225
  store i64 %r3275, ptr %t3276
  store i64 1, ptr %t3277
  %r3278 = load i64, ptr %t3276
  %r3279 = load i64, ptr %t3277
  %r3280 = icmp eq i64 %r3278, %r3279
  %r3281 = zext i1 %r3280 to i64
  store i64 %r3281, ptr %t3282
  %r3283 = load i64, ptr %t3282
  %r3284 = icmp ne i64 %r3283, 0
  store i64 zeroinitializer, ptr %t3285
  br i1 %r3284, label %L3286, label %L3288
L3286:
  %r3289 = load i64, ptr %t3226
  store i64 %r3289, ptr %t3290
  store i64 0, ptr %t3291
  %r3292 = load i64, ptr %t3290
  %r3293 = load i64, ptr %t3291
  %r3294 = icmp ne i64 %r3292, %r3293
  %r3295 = zext i1 %r3294 to i64
  store i64 %r3295, ptr %t3296
  %r3297 = load i64, ptr %t3296
  %r3298 = icmp ne i64 %r3297, 0
  store i64 zeroinitializer, ptr %t3299
  br i1 %r3298, label %L3300, label %L3301
L3300:
  %r3303 = load i64, ptr %t3224
  store i64 %r3303, ptr %t3304
  %r3305 = load i64, ptr %t3304
  store i64 116, ptr %t3306
  %r3307 = load i64, ptr %t3306
  %r3308 = call i64 @rt_str_push_byte(i64 %r3305,i64 %r3307)
  store i64 %r3308, ptr %t3309
  %r3310 = load i64, ptr %t3224
  store i64 %r3310, ptr %t3311
  %r3312 = load i64, ptr %t3311
  store i64 114, ptr %t3313
  %r3314 = load i64, ptr %t3313
  %r3315 = call i64 @rt_str_push_byte(i64 %r3312,i64 %r3314)
  store i64 %r3315, ptr %t3316
  %r3317 = load i64, ptr %t3224
  store i64 %r3317, ptr %t3318
  %r3319 = load i64, ptr %t3318
  store i64 117, ptr %t3320
  %r3321 = load i64, ptr %t3320
  %r3322 = call i64 @rt_str_push_byte(i64 %r3319,i64 %r3321)
  store i64 %r3322, ptr %t3323
  %r3324 = load i64, ptr %t3224
  store i64 %r3324, ptr %t3325
  %r3326 = load i64, ptr %t3325
  store i64 101, ptr %t3327
  %r3328 = load i64, ptr %t3327
  %r3329 = call i64 @rt_str_push_byte(i64 %r3326,i64 %r3328)
  store i64 %r3329, ptr %t3330
  store i64 0, ptr %t3299
  br label %L3302
L3301:
  %r3331 = load i64, ptr %t3224
  store i64 %r3331, ptr %t3332
  %r3333 = load i64, ptr %t3332
  store i64 102, ptr %t3334
  %r3335 = load i64, ptr %t3334
  %r3336 = call i64 @rt_str_push_byte(i64 %r3333,i64 %r3335)
  store i64 %r3336, ptr %t3337
  %r3338 = load i64, ptr %t3224
  store i64 %r3338, ptr %t3339
  %r3340 = load i64, ptr %t3339
  store i64 97, ptr %t3341
  %r3342 = load i64, ptr %t3341
  %r3343 = call i64 @rt_str_push_byte(i64 %r3340,i64 %r3342)
  store i64 %r3343, ptr %t3344
  %r3345 = load i64, ptr %t3224
  store i64 %r3345, ptr %t3346
  %r3347 = load i64, ptr %t3346
  store i64 108, ptr %t3348
  %r3349 = load i64, ptr %t3348
  %r3350 = call i64 @rt_str_push_byte(i64 %r3347,i64 %r3349)
  store i64 %r3350, ptr %t3351
  %r3352 = load i64, ptr %t3224
  store i64 %r3352, ptr %t3353
  %r3354 = load i64, ptr %t3353
  store i64 115, ptr %t3355
  %r3356 = load i64, ptr %t3355
  %r3357 = call i64 @rt_str_push_byte(i64 %r3354,i64 %r3356)
  store i64 %r3357, ptr %t3358
  %r3359 = load i64, ptr %t3224
  store i64 %r3359, ptr %t3360
  %r3361 = load i64, ptr %t3360
  store i64 101, ptr %t3362
  %r3363 = load i64, ptr %t3362
  %r3364 = call i64 @rt_str_push_byte(i64 %r3361,i64 %r3363)
  store i64 %r3364, ptr %t3365
  store i64 0, ptr %t3299
  br label %L3302
L3302:
  store i64 0, ptr %t3366
  %r3367 = load i64, ptr %t3366
  ret i64 %r3367
L3368:
  store i64 0, ptr %t3285
  br label %L3288
L3288:
  %r3369 = load i64, ptr %t3225
  store i64 %r3369, ptr %t3370
  store i64 111, ptr %t3371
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
  %r3383 = load i64, ptr %t3224
  store i64 %r3383, ptr %t3384
  %r3385 = load i64, ptr %t3384
  %r3386 = load i64, ptr %t3226
  store i64 %r3386, ptr %t3387
  %r3388 = load i64, ptr %t3387
  store i64 1, ptr %t3389
  %r3390 = load i64, ptr %t3389
  %r3391 = call i64 @rt_push_decimal(i64 %r3385,i64 %r3388,i64 %r3390)
  store i64 %r3391, ptr %t3392
  store i64 0, ptr %t3393
  %r3394 = load i64, ptr %t3393
  ret i64 %r3394
L3395:
  store i64 0, ptr %t3379
  br label %L3382
L3382:
  %r3396 = load i64, ptr %t3225
  store i64 %r3396, ptr %t3397
  store i64 112, ptr %t3398
  %r3399 = load i64, ptr %t3397
  %r3400 = load i64, ptr %t3398
  %r3401 = icmp eq i64 %r3399, %r3400
  %r3402 = zext i1 %r3401 to i64
  store i64 %r3402, ptr %t3403
  %r3404 = load i64, ptr %t3403
  %r3405 = icmp ne i64 %r3404, 0
  store i64 zeroinitializer, ptr %t3406
  br i1 %r3405, label %L3407, label %L3409
L3407:
  %r3410 = load i64, ptr %t3224
  store i64 %r3410, ptr %t3411
  %r3412 = load i64, ptr %t3411
  %r3413 = load i64, ptr %t3226
  store i64 %r3413, ptr %t3414
  %r3415 = load i64, ptr %t3414
  store i64 1, ptr %t3416
  %r3417 = load i64, ptr %t3416
  %r3418 = call i64 @rt_push_float(i64 %r3412,i64 %r3415,i64 %r3417)
  store i64 %r3418, ptr %t3419
  store i64 0, ptr %t3420
  %r3421 = load i64, ptr %t3420
  ret i64 %r3421
L3422:
  store i64 0, ptr %t3406
  br label %L3409
L3409:
  %r3423 = load i64, ptr %t3225
  store i64 %r3423, ptr %t3424
  store i64 113, ptr %t3425
  %r3426 = load i64, ptr %t3424
  %r3427 = load i64, ptr %t3425
  %r3428 = icmp eq i64 %r3426, %r3427
  %r3429 = zext i1 %r3428 to i64
  store i64 %r3429, ptr %t3430
  %r3431 = load i64, ptr %t3430
  %r3432 = icmp ne i64 %r3431, 0
  store i64 zeroinitializer, ptr %t3433
  br i1 %r3432, label %L3434, label %L3436
L3434:
  %r3437 = load i64, ptr %t3224
  store i64 %r3437, ptr %t3438
  %r3439 = load i64, ptr %t3438
  %r3440 = load i64, ptr %t3226
  store i64 %r3440, ptr %t3441
  %r3442 = load i64, ptr %t3441
  store i64 0, ptr %t3443
  %r3444 = load i64, ptr %t3443
  %r3445 = call i64 @rt_push_float(i64 %r3439,i64 %r3442,i64 %r3444)
  store i64 %r3445, ptr %t3446
  store i64 0, ptr %t3447
  %r3448 = load i64, ptr %t3447
  ret i64 %r3448
L3449:
  store i64 0, ptr %t3433
  br label %L3436
L3436:
  %r3450 = load i64, ptr %t3224
  store i64 %r3450, ptr %t3451
  %r3452 = load i64, ptr %t3451
  %r3453 = load i64, ptr %t3226
  store i64 %r3453, ptr %t3454
  %r3455 = load i64, ptr %t3454
  store i64 0, ptr %t3456
  %r3457 = load i64, ptr %t3456
  %r3458 = call i64 @rt_push_decimal(i64 %r3452,i64 %r3455,i64 %r3457)
  store i64 %r3458, ptr %t3459
  store i64 0, ptr %t3460
  %r3461 = load i64, ptr %t3460
  ret i64 %r3461
}
define i64 @rt_str_equal(i64 %a135,i64 %a136) {
entry:
  %t3462 = alloca i64
  %t3463 = alloca i64
  %t3465 = alloca i64
  %t3468 = alloca i64
  %t3470 = alloca i64
  %t3472 = alloca i64
  %t3475 = alloca i64
  %t3477 = alloca i64
  %t3479 = alloca i64
  %t3482 = alloca i64
  %t3484 = alloca i64
  %t3486 = alloca i64
  %t3488 = alloca i64
  %t3491 = alloca i64
  %t3496 = alloca i64
  %t3503 = alloca i64
  %t3499 = alloca i64
  %t3507 = alloca i64
  %t3508 = alloca i64
  %t3513 = alloca i64
  %t3520 = alloca i64
  %t3516 = alloca i64
  %t3524 = alloca i64
  %t3525 = alloca i64
  %t3529 = alloca i64
  %t3532 = alloca i64
  %t3535 = alloca i64
  %t3536 = alloca i64
  %t3540 = alloca i64
  %t3543 = alloca i64
  %t3546 = alloca i64
  %t3553 = alloca i64
  %t3555 = alloca i64
  %t3557 = alloca i64
  %t3558 = alloca i64
  %t3563 = alloca i64
  %t3570 = alloca i64
  %t3566 = alloca i64
  %t3573 = alloca i64
  store i64 %a135, ptr %t3462
  store i64 %a136, ptr %t3463
  %r3464 = load i64, ptr %t3462
  store i64 %r3464, ptr %t3465
  %r3466 = load i64, ptr %t3465
  %r3467 = call i64 @rt_sv_obj(i64 %r3466)
  store i64 %r3467, ptr %t3468
  %r3469 = load i64, ptr %t3468
  store i64 %r3469, ptr %t3470
  %r3471 = load i64, ptr %t3463
  store i64 %r3471, ptr %t3472
  %r3473 = load i64, ptr %t3472
  %r3474 = call i64 @rt_sv_obj(i64 %r3473)
  store i64 %r3474, ptr %t3475
  %r3476 = load i64, ptr %t3475
  store i64 %r3476, ptr %t3477
  %r3478 = load i64, ptr %t3470
  store i64 %r3478, ptr %t3479
  %r3480 = load i64, ptr %t3479
  %r3481 = call i64 @rt_peek(i64 %r3480)
  store i64 %r3481, ptr %t3482
  %r3483 = load i64, ptr %t3482
  store i64 %r3483, ptr %t3484
  %r3485 = load i64, ptr %t3484
  store i64 %r3485, ptr %t3486
  %r3487 = load i64, ptr %t3477
  store i64 %r3487, ptr %t3488
  %r3489 = load i64, ptr %t3488
  %r3490 = call i64 @rt_peek(i64 %r3489)
  store i64 %r3490, ptr %t3491
  %r3492 = load i64, ptr %t3486
  %r3493 = load i64, ptr %t3491
  %r3494 = icmp ne i64 %r3492, %r3493
  %r3495 = zext i1 %r3494 to i64
  store i64 %r3495, ptr %t3496
  %r3497 = load i64, ptr %t3496
  %r3498 = icmp ne i64 %r3497, 0
  store i64 zeroinitializer, ptr %t3499
  br i1 %r3498, label %L3500, label %L3502
L3500:
  store i64 0, ptr %t3503
  %r3504 = load i64, ptr %t3503
  ret i64 %r3504
L3505:
  store i64 0, ptr %t3499
  br label %L3502
L3502:
  %r3506 = load i64, ptr %t3484
  store i64 %r3506, ptr %t3507
  store i64 0, ptr %t3508
  %r3509 = load i64, ptr %t3507
  %r3510 = load i64, ptr %t3508
  %r3511 = icmp eq i64 %r3509, %r3510
  %r3512 = zext i1 %r3511 to i64
  store i64 %r3512, ptr %t3513
  %r3514 = load i64, ptr %t3513
  %r3515 = icmp ne i64 %r3514, 0
  store i64 zeroinitializer, ptr %t3516
  br i1 %r3515, label %L3517, label %L3519
L3517:
  store i64 1, ptr %t3520
  %r3521 = load i64, ptr %t3520
  ret i64 %r3521
L3522:
  store i64 0, ptr %t3516
  br label %L3519
L3519:
  %r3523 = load i64, ptr %t3470
  store i64 %r3523, ptr %t3524
  store i64 16, ptr %t3525
  %r3526 = load i64, ptr %t3524
  %r3527 = load i64, ptr %t3525
  %r3528 = call i64 @rt_add(i64 %r3526, i64 %r3527)
  store i64 %r3528, ptr %t3529
  %r3530 = load i64, ptr %t3529
  %r3531 = call i64 @rt_peek(i64 %r3530)
  store i64 %r3531, ptr %t3532
  %r3533 = load i64, ptr %t3532
  %r3534 = load i64, ptr %t3477
  store i64 %r3534, ptr %t3535
  store i64 16, ptr %t3536
  %r3537 = load i64, ptr %t3535
  %r3538 = load i64, ptr %t3536
  %r3539 = call i64 @rt_add(i64 %r3537, i64 %r3538)
  store i64 %r3539, ptr %t3540
  %r3541 = load i64, ptr %t3540
  %r3542 = call i64 @rt_peek(i64 %r3541)
  store i64 %r3542, ptr %t3543
  %r3544 = load i64, ptr %t3543
  %r3545 = load i64, ptr %t3484
  store i64 %r3545, ptr %t3546
  %r3547 = load i64, ptr %t3546
  %r3548 = load i64, ptr %t3532
  %r3549 = load i64, ptr %t3543
  %r3550 = load i64, ptr %t3546
  %r3551 = call i32 @memcmp(i64 %r3548, i64 %r3549, i64 %r3550)
  %r3552 = sext i32 %r3551 to i64
  store i64 %r3552, ptr %t3553
  %r3554 = load i64, ptr %t3553
  store i64 %r3554, ptr %t3555
  %r3556 = load i64, ptr %t3555
  store i64 %r3556, ptr %t3557
  store i64 0, ptr %t3558
  %r3559 = load i64, ptr %t3557
  %r3560 = load i64, ptr %t3558
  %r3561 = icmp eq i64 %r3559, %r3560
  %r3562 = zext i1 %r3561 to i64
  store i64 %r3562, ptr %t3563
  %r3564 = load i64, ptr %t3563
  %r3565 = icmp ne i64 %r3564, 0
  store i64 zeroinitializer, ptr %t3566
  br i1 %r3565, label %L3567, label %L3569
L3567:
  store i64 1, ptr %t3570
  %r3571 = load i64, ptr %t3570
  ret i64 %r3571
L3572:
  store i64 0, ptr %t3566
  br label %L3569
L3569:
  store i64 0, ptr %t3573
  %r3574 = load i64, ptr %t3573
  ret i64 %r3574
}
define i64 @rt_str_say(i64 %a137) {
entry:
  %t3575 = alloca i64
  %t3577 = alloca i64
  %t3580 = alloca i64
  %t3582 = alloca i64
  %t3584 = alloca i64
  %t3586 = alloca i64
  %t3589 = alloca i64
  %t3592 = alloca i64
  %t3595 = alloca i64
  %t3598 = alloca i64
  %t3604 = alloca i64
  %t3606 = alloca i64
  %t3608 = alloca i64
  %t3609 = alloca i64
  %t3614 = alloca i64
  %t3621 = alloca i64
  %t3624 = alloca i64
  %t3617 = alloca i64
  %t3625 = alloca i64
  store i64 %a137, ptr %t3575
  %r3576 = load i64, ptr %t3575
  store i64 %r3576, ptr %t3577
  %r3578 = load i64, ptr %t3577
  %r3579 = call i64 @rt_sv_obj(i64 %r3578)
  store i64 %r3579, ptr %t3580
  %r3581 = load i64, ptr %t3580
  store i64 %r3581, ptr %t3582
  %r3583 = load i64, ptr %t3582
  store i64 %r3583, ptr %t3584
  %r3585 = load i64, ptr %t3584
  store i64 2, ptr %t3586
  %r3587 = load i64, ptr %t3586
  %r3588 = call i64 @rt_at(i64 %r3585,i64 %r3587)
  store i64 %r3588, ptr %t3589
  %r3590 = load i64, ptr %t3589
  %r3591 = call i64 @rt_peek(i64 %r3590)
  store i64 %r3591, ptr %t3592
  %r3593 = load i64, ptr %t3592
  %r3594 = load i64, ptr %t3582
  store i64 %r3594, ptr %t3595
  %r3596 = load i64, ptr %t3595
  %r3597 = call i64 @rt_peek(i64 %r3596)
  store i64 %r3597, ptr %t3598
  %r3599 = load i64, ptr %t3598
  %r3600 = load i64, ptr %t3592
  %r3601 = load i64, ptr %t3598
  %r3602 = call i32 @tr_say(i64 %r3600, i64 %r3601)
  %r3603 = sext i32 %r3602 to i64
  store i64 %r3603, ptr %t3604
  %r3605 = load i64, ptr %t3604
  store i64 %r3605, ptr %t3606
  %r3607 = load i64, ptr %t3606
  store i64 %r3607, ptr %t3608
  store i64 0, ptr %t3609
  %r3610 = load i64, ptr %t3608
  %r3611 = load i64, ptr %t3609
  %r3612 = icmp ne i64 %r3610, %r3611
  %r3613 = zext i1 %r3612 to i64
  store i64 %r3613, ptr %t3614
  %r3615 = load i64, ptr %t3614
  %r3616 = icmp ne i64 %r3615, 0
  store i64 zeroinitializer, ptr %t3617
  br i1 %r3616, label %L3618, label %L3620
L3618:
  store i64 102, ptr %t3621
  %r3622 = load i64, ptr %t3621
  %r3623 = call i64 @rt_quit(i64 %r3622)
  store i64 %r3623, ptr %t3624
  store i64 0, ptr %t3617
  br label %L3620
L3620:
  store i64 0, ptr %t3625
  %r3626 = load i64, ptr %t3625
  ret i64 %r3626
}
define i64 @rt_display(i64 %a138,i64 %a139) {
entry:
  %t3627 = alloca i64
  %t3628 = alloca i64
  %t3630 = alloca i64
  %t3632 = alloca i64
  %t3634 = alloca i64
  %t3637 = alloca i64
  %t3640 = alloca i64
  %t3643 = alloca i64
  %t3645 = alloca i64
  %t3648 = alloca i64
  %t3650 = alloca i64
  %t3653 = alloca i64
  %t3654 = alloca i64
  store i64 %a138, ptr %t3627
  store i64 %a139, ptr %t3628
  %r3629 = call i64 @rt_str_new()
  store i64 %r3629, ptr %t3630
  %r3631 = load i64, ptr %t3630
  store i64 %r3631, ptr %t3632
  %r3633 = load i64, ptr %t3632
  store i64 %r3633, ptr %t3634
  %r3635 = load i64, ptr %t3634
  %r3636 = load i64, ptr %t3628
  store i64 %r3636, ptr %t3637
  %r3638 = load i64, ptr %t3637
  %r3639 = load i64, ptr %t3627
  store i64 %r3639, ptr %t3640
  %r3641 = load i64, ptr %t3640
  %r3642 = call i64 @rt_str_push_value(i64 %r3635,i64 %r3638,i64 %r3641)
  store i64 %r3642, ptr %t3643
  %r3644 = load i64, ptr %t3632
  store i64 %r3644, ptr %t3645
  %r3646 = load i64, ptr %t3645
  %r3647 = call i64 @rt_str_say(i64 %r3646)
  store i64 %r3647, ptr %t3648
  %r3649 = load i64, ptr %t3632
  store i64 %r3649, ptr %t3650
  %r3651 = load i64, ptr %t3650
  %r3652 = call i64 @rt_str_free(i64 %r3651)
  store i64 %r3652, ptr %t3653
  store i64 0, ptr %t3654
  %r3655 = load i64, ptr %t3654
  ret i64 %r3655
}
define i64 @rt_v_slot(i64 %a140) {
entry:
  %t3656 = alloca i64
  %t3657 = alloca i64
  %t3660 = alloca i64
  %t3663 = alloca i64
  %t3665 = alloca i64
  %t3668 = alloca i64
  store i64 %a140, ptr %t3656
  store i64 5, ptr %t3657
  %r3658 = load i64, ptr %t3657
  %r3659 = call i64 @rt_st(i64 %r3658)
  store i64 %r3659, ptr %t3660
  %r3661 = load i64, ptr %t3660
  %r3662 = load i64, ptr %t3656
  store i64 %r3662, ptr %t3663
  %r3664 = load i64, ptr %t3663
  store i64 32, ptr %t3665
  %r3666 = load i64, ptr %t3665
  %r3667 = call i64 @rt_slot(i64 %r3661,i64 %r3664,i64 %r3666)
  store i64 %r3667, ptr %t3668
  %r3669 = load i64, ptr %t3668
  ret i64 %r3669
}
define i64 @rt_vec_new() {
entry:
  %t3670 = alloca i64
  %t3672 = alloca i64
  %t3675 = alloca i64
  %t3676 = alloca i64
  %t3680 = alloca i64
  %t3683 = alloca i64
  %t3684 = alloca i64
  %t3687 = alloca i64
  %t3688 = alloca i64
  %t3692 = alloca i64
  %t3694 = alloca i64
  %t3696 = alloca i64
  %t3697 = alloca i64
  %t3702 = alloca i64
  %t3710 = alloca i64
  %t3713 = alloca i64
  %t3715 = alloca i64
  %t3716 = alloca i64
  %t3719 = alloca i64
  %t3722 = alloca i64
  %t3723 = alloca i64
  %t3727 = alloca i64
  %t3730 = alloca i64
  %t3732 = alloca i64
  %t3734 = alloca i64
  %t3737 = alloca i64
  %t3739 = alloca i64
  %t3741 = alloca i64
  %t3744 = alloca i64
  %t3746 = alloca i64
  %t3749 = alloca i64
  %t3751 = alloca i64
  %t3753 = alloca i64
  %t3756 = alloca i64
  %t3758 = alloca i64
  %t3761 = alloca i64
  %t3763 = alloca i64
  %t3765 = alloca i64
  %t3768 = alloca i64
  %t3770 = alloca i64
  %t3773 = alloca i64
  %t3775 = alloca i64
  %t3705 = alloca i64
  %t3778 = alloca i64
  %t3781 = alloca i64
  %t3782 = alloca i64
  %t3785 = alloca i64
  %t3790 = alloca i64
  %t3797 = alloca i64
  %t3800 = alloca i64
  %t3801 = alloca i64
  %t3805 = alloca i64
  %t3807 = alloca i64
  %t3808 = alloca i64
  %t3811 = alloca i64
  %t3812 = alloca i64
  %t3817 = alloca i64
  %t3824 = alloca i64
  %t3820 = alloca i64
  %t3827 = alloca i64
  %t3829 = alloca i64
  %t3830 = alloca i64
  %t3834 = alloca i64
  %t3839 = alloca i64
  %t3847 = alloca i64
  %t3842 = alloca i64
  %t3848 = alloca i64
  %t3850 = alloca i64
  %t3853 = alloca i64
  %t3856 = alloca i64
  %t3857 = alloca i64
  %t3861 = alloca i64
  %t3864 = alloca i64
  %t3867 = alloca i64
  %t3868 = alloca i64
  %t3871 = alloca i64
  %t3874 = alloca i64
  %t3793 = alloca i64
  %t3875 = alloca i64
  %t3878 = alloca i64
  %t3880 = alloca i64
  %t3882 = alloca i64
  %t3885 = alloca i64
  %t3887 = alloca i64
  %t3889 = alloca i64
  %t3891 = alloca i64
  %t3894 = alloca i64
  %t3896 = alloca i64
  %t3898 = alloca i64
  %t3901 = alloca i64
  %t3903 = alloca i64
  %t3906 = alloca i64
  %t3908 = alloca i64
  %t3910 = alloca i64
  %t3913 = alloca i64
  %t3915 = alloca i64
  %t3918 = alloca i64
  %t3920 = alloca i64
  %t3922 = alloca i64
  %t3925 = alloca i64
  %t3927 = alloca i64
  %t3930 = alloca i64
  %t3931 = alloca i64
  %t3934 = alloca i64
  %t3935 = alloca i64
  %t3939 = alloca i64
  %t3942 = alloca i64
  %t3944 = alloca i64
  store i64 9, ptr %t3670
  %r3671 = load i64, ptr %t3670
  store i64 9, ptr %t3672
  %r3673 = load i64, ptr %t3672
  %r3674 = call i64 @rt_st(i64 %r3673)
  store i64 %r3674, ptr %t3675
  store i64 1, ptr %t3676
  %r3677 = load i64, ptr %t3675
  %r3678 = load i64, ptr %t3676
  %r3679 = call i64 @rt_add(i64 %r3677, i64 %r3678)
  store i64 %r3679, ptr %t3680
  %r3681 = load i64, ptr %t3680
  %r3682 = call i64 @rt_set_st(i64 %r3671,i64 %r3681)
  store i64 %r3682, ptr %t3683
  store i64 8, ptr %t3684
  %r3685 = load i64, ptr %t3684
  %r3686 = call i64 @rt_st(i64 %r3685)
  store i64 %r3686, ptr %t3687
  store i64 1, ptr %t3688
  %r3689 = load i64, ptr %t3687
  %r3690 = load i64, ptr %t3688
  %r3691 = call i64 @rt_sub(i64 %r3689, i64 %r3690)
  store i64 %r3691, ptr %t3692
  %r3693 = load i64, ptr %t3692
  store i64 %r3693, ptr %t3694
  %r3695 = load i64, ptr %t3694
  store i64 %r3695, ptr %t3696
  store i64 0, ptr %t3697
  %r3698 = load i64, ptr %t3696
  %r3699 = load i64, ptr %t3697
  %r3700 = icmp sge i64 %r3698, %r3699
  %r3701 = zext i1 %r3700 to i64
  store i64 %r3701, ptr %t3702
  %r3703 = load i64, ptr %t3702
  %r3704 = icmp ne i64 %r3703, 0
  store i64 zeroinitializer, ptr %t3705
  br i1 %r3704, label %L3706, label %L3708
L3706:
  %r3709 = load i64, ptr %t3694
  store i64 %r3709, ptr %t3710
  %r3711 = load i64, ptr %t3710
  %r3712 = call i64 @rt_v_slot(i64 %r3711)
  store i64 %r3712, ptr %t3713
  %r3714 = load i64, ptr %t3713
  store i64 %r3714, ptr %t3715
  store i64 8, ptr %t3716
  %r3717 = load i64, ptr %t3716
  %r3718 = load i64, ptr %t3715
  store i64 %r3718, ptr %t3719
  %r3720 = load i64, ptr %t3719
  %r3721 = call i64 @rt_peek(i64 %r3720)
  store i64 %r3721, ptr %t3722
  store i64 1, ptr %t3723
  %r3724 = load i64, ptr %t3722
  %r3725 = load i64, ptr %t3723
  %r3726 = call i64 @rt_add(i64 %r3724, i64 %r3725)
  store i64 %r3726, ptr %t3727
  %r3728 = load i64, ptr %t3727
  %r3729 = call i64 @rt_set_st(i64 %r3717,i64 %r3728)
  store i64 %r3729, ptr %t3730
  %r3731 = load i64, ptr %t3715
  store i64 %r3731, ptr %t3732
  %r3733 = load i64, ptr %t3732
  store i64 0, ptr %t3734
  %r3735 = load i64, ptr %t3734
  %r3736 = call i64 @rt_poke(i64 %r3733,i64 %r3735)
  store i64 %r3736, ptr %t3737
  %r3738 = load i64, ptr %t3715
  store i64 %r3738, ptr %t3739
  %r3740 = load i64, ptr %t3739
  store i64 1, ptr %t3741
  %r3742 = load i64, ptr %t3741
  %r3743 = call i64 @rt_at(i64 %r3740,i64 %r3742)
  store i64 %r3743, ptr %t3744
  %r3745 = load i64, ptr %t3744
  store i64 0, ptr %t3746
  %r3747 = load i64, ptr %t3746
  %r3748 = call i64 @rt_poke(i64 %r3745,i64 %r3747)
  store i64 %r3748, ptr %t3749
  %r3750 = load i64, ptr %t3715
  store i64 %r3750, ptr %t3751
  %r3752 = load i64, ptr %t3751
  store i64 2, ptr %t3753
  %r3754 = load i64, ptr %t3753
  %r3755 = call i64 @rt_at(i64 %r3752,i64 %r3754)
  store i64 %r3755, ptr %t3756
  %r3757 = load i64, ptr %t3756
  store i64 0, ptr %t3758
  %r3759 = load i64, ptr %t3758
  %r3760 = call i64 @rt_poke(i64 %r3757,i64 %r3759)
  store i64 %r3760, ptr %t3761
  %r3762 = load i64, ptr %t3715
  store i64 %r3762, ptr %t3763
  %r3764 = load i64, ptr %t3763
  store i64 3, ptr %t3765
  %r3766 = load i64, ptr %t3765
  %r3767 = call i64 @rt_at(i64 %r3764,i64 %r3766)
  store i64 %r3767, ptr %t3768
  %r3769 = load i64, ptr %t3768
  store i64 0, ptr %t3770
  %r3771 = load i64, ptr %t3770
  %r3772 = call i64 @rt_poke(i64 %r3769,i64 %r3771)
  store i64 %r3772, ptr %t3773
  %r3774 = load i64, ptr %t3694
  store i64 %r3774, ptr %t3775
  %r3776 = load i64, ptr %t3775
  ret i64 %r3776
L3777:
  store i64 0, ptr %t3705
  br label %L3708
L3708:
  store i64 6, ptr %t3778
  %r3779 = load i64, ptr %t3778
  %r3780 = call i64 @rt_st(i64 %r3779)
  store i64 %r3780, ptr %t3781
  store i64 7, ptr %t3782
  %r3783 = load i64, ptr %t3782
  %r3784 = call i64 @rt_st(i64 %r3783)
  store i64 %r3784, ptr %t3785
  %r3786 = load i64, ptr %t3781
  %r3787 = load i64, ptr %t3785
  %r3788 = icmp eq i64 %r3786, %r3787
  %r3789 = zext i1 %r3788 to i64
  store i64 %r3789, ptr %t3790
  %r3791 = load i64, ptr %t3790
  %r3792 = icmp ne i64 %r3791, 0
  store i64 zeroinitializer, ptr %t3793
  br i1 %r3792, label %L3794, label %L3796
L3794:
  store i64 7, ptr %t3797
  %r3798 = load i64, ptr %t3797
  %r3799 = call i64 @rt_st(i64 %r3798)
  store i64 %r3799, ptr %t3800
  store i64 2, ptr %t3801
  %r3802 = load i64, ptr %t3800
  %r3803 = load i64, ptr %t3801
  %r3804 = call i64 @rt_mul(i64 %r3802, i64 %r3803)
  store i64 %r3804, ptr %t3805
  %r3806 = load i64, ptr %t3805
  store i64 %r3806, ptr %t3807
  store i64 7, ptr %t3808
  %r3809 = load i64, ptr %t3808
  %r3810 = call i64 @rt_st(i64 %r3809)
  store i64 %r3810, ptr %t3811
  store i64 16, ptr %t3812
  %r3813 = load i64, ptr %t3811
  %r3814 = load i64, ptr %t3812
  %r3815 = icmp slt i64 %r3813, %r3814
  %r3816 = zext i1 %r3815 to i64
  store i64 %r3816, ptr %t3817
  %r3818 = load i64, ptr %t3817
  %r3819 = icmp ne i64 %r3818, 0
  store i64 zeroinitializer, ptr %t3820
  br i1 %r3819, label %L3821, label %L3823
L3821:
  store i64 16, ptr %t3824
  %r3825 = load i64, ptr %t3824
  store i64 %r3825, ptr %t3807
  store i64 0, ptr %t3820
  br label %L3823
L3823:
  %r3826 = load i64, ptr %t3807
  store i64 %r3826, ptr %t3827
  %r3828 = call i64 @rt_max_word()
  store i64 %r3828, ptr %t3829
  store i64 32, ptr %t3830
  %r3831 = load i64, ptr %t3829
  %r3832 = load i64, ptr %t3830
  %r3833 = call i64 @rt_wquotient(i64 %r3831, i64 %r3832, i64 7)
  store i64 %r3833, ptr %t3834
  %r3835 = load i64, ptr %t3827
  %r3836 = load i64, ptr %t3834
  %r3837 = icmp sgt i64 %r3835, %r3836
  %r3838 = zext i1 %r3837 to i64
  store i64 %r3838, ptr %t3839
  %r3840 = load i64, ptr %t3839
  %r3841 = icmp ne i64 %r3840, 0
  store i64 zeroinitializer, ptr %t3842
  br i1 %r3841, label %L3843, label %L3845
L3843:
  %r3846 = call i64 @rt_sv_fail()
  store i64 %r3846, ptr %t3847
  store i64 0, ptr %t3842
  br label %L3845
L3845:
  store i64 5, ptr %t3848
  %r3849 = load i64, ptr %t3848
  store i64 5, ptr %t3850
  %r3851 = load i64, ptr %t3850
  %r3852 = call i64 @rt_st(i64 %r3851)
  store i64 %r3852, ptr %t3853
  %r3854 = load i64, ptr %t3853
  %r3855 = load i64, ptr %t3807
  store i64 %r3855, ptr %t3856
  store i64 32, ptr %t3857
  %r3858 = load i64, ptr %t3856
  %r3859 = load i64, ptr %t3857
  %r3860 = call i64 @rt_mul(i64 %r3858, i64 %r3859)
  store i64 %r3860, ptr %t3861
  %r3862 = load i64, ptr %t3861
  %r3863 = call i64 @rt_resize(i64 %r3854,i64 %r3862)
  store i64 %r3863, ptr %t3864
  %r3865 = load i64, ptr %t3864
  %r3866 = call i64 @rt_set_st(i64 %r3849,i64 %r3865)
  store i64 %r3866, ptr %t3867
  store i64 7, ptr %t3868
  %r3869 = load i64, ptr %t3868
  %r3870 = load i64, ptr %t3807
  store i64 %r3870, ptr %t3871
  %r3872 = load i64, ptr %t3871
  %r3873 = call i64 @rt_set_st(i64 %r3869,i64 %r3872)
  store i64 %r3873, ptr %t3874
  store i64 0, ptr %t3793
  br label %L3796
L3796:
  store i64 6, ptr %t3875
  %r3876 = load i64, ptr %t3875
  %r3877 = call i64 @rt_st(i64 %r3876)
  store i64 %r3877, ptr %t3878
  %r3879 = load i64, ptr %t3878
  store i64 %r3879, ptr %t3880
  %r3881 = load i64, ptr %t3880
  store i64 %r3881, ptr %t3882
  %r3883 = load i64, ptr %t3882
  %r3884 = call i64 @rt_v_slot(i64 %r3883)
  store i64 %r3884, ptr %t3885
  %r3886 = load i64, ptr %t3885
  store i64 %r3886, ptr %t3887
  %r3888 = load i64, ptr %t3887
  store i64 %r3888, ptr %t3889
  %r3890 = load i64, ptr %t3889
  store i64 0, ptr %t3891
  %r3892 = load i64, ptr %t3891
  %r3893 = call i64 @rt_poke(i64 %r3890,i64 %r3892)
  store i64 %r3893, ptr %t3894
  %r3895 = load i64, ptr %t3887
  store i64 %r3895, ptr %t3896
  %r3897 = load i64, ptr %t3896
  store i64 1, ptr %t3898
  %r3899 = load i64, ptr %t3898
  %r3900 = call i64 @rt_at(i64 %r3897,i64 %r3899)
  store i64 %r3900, ptr %t3901
  %r3902 = load i64, ptr %t3901
  store i64 0, ptr %t3903
  %r3904 = load i64, ptr %t3903
  %r3905 = call i64 @rt_poke(i64 %r3902,i64 %r3904)
  store i64 %r3905, ptr %t3906
  %r3907 = load i64, ptr %t3887
  store i64 %r3907, ptr %t3908
  %r3909 = load i64, ptr %t3908
  store i64 2, ptr %t3910
  %r3911 = load i64, ptr %t3910
  %r3912 = call i64 @rt_at(i64 %r3909,i64 %r3911)
  store i64 %r3912, ptr %t3913
  %r3914 = load i64, ptr %t3913
  store i64 0, ptr %t3915
  %r3916 = load i64, ptr %t3915
  %r3917 = call i64 @rt_poke(i64 %r3914,i64 %r3916)
  store i64 %r3917, ptr %t3918
  %r3919 = load i64, ptr %t3887
  store i64 %r3919, ptr %t3920
  %r3921 = load i64, ptr %t3920
  store i64 3, ptr %t3922
  %r3923 = load i64, ptr %t3922
  %r3924 = call i64 @rt_at(i64 %r3921,i64 %r3923)
  store i64 %r3924, ptr %t3925
  %r3926 = load i64, ptr %t3925
  store i64 0, ptr %t3927
  %r3928 = load i64, ptr %t3927
  %r3929 = call i64 @rt_poke(i64 %r3926,i64 %r3928)
  store i64 %r3929, ptr %t3930
  store i64 6, ptr %t3931
  %r3932 = load i64, ptr %t3931
  %r3933 = load i64, ptr %t3880
  store i64 %r3933, ptr %t3934
  store i64 1, ptr %t3935
  %r3936 = load i64, ptr %t3934
  %r3937 = load i64, ptr %t3935
  %r3938 = call i64 @rt_add(i64 %r3936, i64 %r3937)
  store i64 %r3938, ptr %t3939
  %r3940 = load i64, ptr %t3939
  %r3941 = call i64 @rt_set_st(i64 %r3932,i64 %r3940)
  store i64 %r3941, ptr %t3942
  %r3943 = load i64, ptr %t3880
  store i64 %r3943, ptr %t3944
  %r3945 = load i64, ptr %t3944
  ret i64 %r3945
}
define i64 @rt_vec_obj(i64 %a141) {
entry:
  %t3946 = alloca i64
  %t3948 = alloca i64
  %t3952 = alloca i64
  store i64 %a141, ptr %t3946
  %r3947 = load i64, ptr %t3946
  store i64 %r3947, ptr %t3948
  %r3949 = load i64, ptr %t3948
  %r3950 = load i64, ptr %t3948
  %r3951 = call i64 @tr_vec_slot(i64 %r3950)
  store i64 %r3951, ptr %t3952
  %r3953 = load i64, ptr %t3952
  ret i64 %r3953
}
define i64 @rt_plain(i64 %a142) {
entry:
  %t3954 = alloca i64
  %t3956 = alloca i64
  %t3957 = alloca i64
  %t3962 = alloca i64
  %t3964 = alloca i64
  %t3970 = alloca i64
  %t3971 = alloca i64
  %t3976 = alloca i64
  store i64 %a142, ptr %t3954
  %r3955 = load i64, ptr %t3954
  store i64 %r3955, ptr %t3956
  store i64 3, ptr %t3957
  %r3958 = load i64, ptr %t3956
  %r3959 = load i64, ptr %t3957
  %r3960 = icmp ne i64 %r3958, %r3959
  %r3961 = zext i1 %r3960 to i64
  store i64 %r3961, ptr %t3962
  %r3963 = load i64, ptr %t3962
  store i64 %r3963, ptr %t3964
  %r3965 = load i64, ptr %t3964
  %r3966 = icmp ne i64 %r3965, 0
  br i1 %r3966, label %L3967, label %L3968
L3967:
  %r3969 = load i64, ptr %t3954
  store i64 %r3969, ptr %t3970
  store i64 1000, ptr %t3971
  %r3972 = load i64, ptr %t3970
  %r3973 = load i64, ptr %t3971
  %r3974 = icmp slt i64 %r3972, %r3973
  %r3975 = zext i1 %r3974 to i64
  store i64 %r3975, ptr %t3976
  %r3977 = load i64, ptr %t3976
  store i64 %r3977, ptr %t3964
  br label %L3968
L3968:
  %r3978 = load i64, ptr %t3964
  ret i64 %r3978
}
define i64 @rt_vec_drop_elem(i64 %a143,i64 %a144) {
entry:
  %t3979 = alloca i64
  %t3980 = alloca i64
  %t3982 = alloca i64
  %t3983 = alloca i64
  %t3988 = alloca i64
  %t3996 = alloca i64
  %t3999 = alloca i64
  %t4001 = alloca i64
  %t4002 = alloca i64
  %t4007 = alloca i64
  %t4015 = alloca i64
  %t4018 = alloca i64
  %t4020 = alloca i64
  %t4021 = alloca i64
  %t4026 = alloca i64
  %t4033 = alloca i64
  %t4036 = alloca i64
  %t4037 = alloca i64
  %t4042 = alloca i64
  %t4050 = alloca i64
  %t4052 = alloca i64
  %t4054 = alloca i64
  %t4045 = alloca i64
  %t4055 = alloca i64
  %t4058 = alloca i64
  %t4061 = alloca i64
  %t4064 = alloca i64
  %t4029 = alloca i64
  %t4010 = alloca i64
  %t3991 = alloca i64
  store i64 %a143, ptr %t3979
  store i64 %a144, ptr %t3980
  %r3981 = load i64, ptr %t3979
  store i64 %r3981, ptr %t3982
  store i64 3, ptr %t3983
  %r3984 = load i64, ptr %t3982
  %r3985 = load i64, ptr %t3983
  %r3986 = icmp eq i64 %r3984, %r3985
  %r3987 = zext i1 %r3986 to i64
  store i64 %r3987, ptr %t3988
  %r3989 = load i64, ptr %t3988
  %r3990 = icmp ne i64 %r3989, 0
  store i64 zeroinitializer, ptr %t3991
  br i1 %r3990, label %L3992, label %L3993
L3992:
  %r3995 = load i64, ptr %t3980
  store i64 %r3995, ptr %t3996
  %r3997 = load i64, ptr %t3996
  %r3998 = call i64 @rt_str_free(i64 %r3997)
  store i64 %r3998, ptr %t3999
  store i64 0, ptr %t3991
  br label %L3994
L3993:
  %r4000 = load i64, ptr %t3979
  store i64 %r4000, ptr %t4001
  store i64 1000000, ptr %t4002
  %r4003 = load i64, ptr %t4001
  %r4004 = load i64, ptr %t4002
  %r4005 = icmp sge i64 %r4003, %r4004
  %r4006 = zext i1 %r4005 to i64
  store i64 %r4006, ptr %t4007
  %r4008 = load i64, ptr %t4007
  %r4009 = icmp ne i64 %r4008, 0
  store i64 zeroinitializer, ptr %t4010
  br i1 %r4009, label %L4011, label %L4012
L4011:
  %r4014 = load i64, ptr %t3980
  store i64 %r4014, ptr %t4015
  %r4016 = load i64, ptr %t4015
  %r4017 = call i64 @rt_vec_free(i64 %r4016)
  store i64 %r4017, ptr %t4018
  store i64 0, ptr %t4010
  br label %L4013
L4012:
  %r4019 = load i64, ptr %t3979
  store i64 %r4019, ptr %t4020
  store i64 1000, ptr %t4021
  %r4022 = load i64, ptr %t4020
  %r4023 = load i64, ptr %t4021
  %r4024 = icmp sge i64 %r4022, %r4023
  %r4025 = zext i1 %r4024 to i64
  store i64 %r4025, ptr %t4026
  %r4027 = load i64, ptr %t4026
  %r4028 = icmp ne i64 %r4027, 0
  store i64 zeroinitializer, ptr %t4029
  br i1 %r4028, label %L4030, label %L4032
L4030:
  store i64 12, ptr %t4033
  %r4034 = load i64, ptr %t4033
  %r4035 = call i64 @rt_st(i64 %r4034)
  store i64 %r4035, ptr %t4036
  store i64 0, ptr %t4037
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
  %r4049 = call i64 @rt_m_prefix()
  store i64 %r4049, ptr %t4050
  %r4051 = call i64 @rt_m_drop_hook()
  store i64 %r4051, ptr %t4052
  %r4053 = call i64 @rt_die()
  store i64 %r4053, ptr %t4054
  store i64 0, ptr %t4045
  br label %L4048
L4048:
  store i64 12, ptr %t4055
  %r4056 = load i64, ptr %t4055
  %r4057 = call i64 @rt_st(i64 %r4056)
  store i64 %r4057, ptr %t4058
  %r4059 = load i64, ptr %t4058
  %r4060 = load i64, ptr %t3979
  store i64 %r4060, ptr %t4061
  %r4062 = load i64, ptr %t4061
  %r4063 = load i64, ptr %t3980
  store i64 %r4063, ptr %t4064
  %r4065 = load i64, ptr %t4064
  %r4066 = load i64, ptr %t4058
  %r4067 = load i64, ptr %t4061
  %r4068 = load i64, ptr %t4064
  call void @tr_call2v(i64 %r4066, i64 %r4067, i64 %r4068)
  store i64 0, ptr %t4029
  br label %L4032
L4032:
  %r4069 = load i64, ptr %t4029
  store i64 %r4069, ptr %t4010
  br label %L4013
L4013:
  %r4070 = load i64, ptr %t4010
  store i64 %r4070, ptr %t3991
  br label %L3994
L3994:
  %r4071 = load i64, ptr %t3991
  ret i64 %r4071
}
define i64 @rt_vec_copy_elem(i64 %a145,i64 %a146) {
entry:
  %t4072 = alloca i64
  %t4073 = alloca i64
  %t4075 = alloca i64
  %t4076 = alloca i64
  %t4081 = alloca i64
  %t4089 = alloca i64
  %t4092 = alloca i64
  %t4084 = alloca i64
  %t4096 = alloca i64
  %t4097 = alloca i64
  %t4102 = alloca i64
  %t4110 = alloca i64
  %t4113 = alloca i64
  %t4105 = alloca i64
  %t4117 = alloca i64
  %t4118 = alloca i64
  %t4123 = alloca i64
  %t4130 = alloca i64
  %t4133 = alloca i64
  %t4134 = alloca i64
  %t4139 = alloca i64
  %t4147 = alloca i64
  %t4149 = alloca i64
  %t4151 = alloca i64
  %t4142 = alloca i64
  %t4152 = alloca i64
  %t4155 = alloca i64
  %t4158 = alloca i64
  %t4161 = alloca i64
  %t4167 = alloca i64
  %t4126 = alloca i64
  %t4171 = alloca i64
  store i64 %a145, ptr %t4072
  store i64 %a146, ptr %t4073
  %r4074 = load i64, ptr %t4072
  store i64 %r4074, ptr %t4075
  store i64 3, ptr %t4076
  %r4077 = load i64, ptr %t4075
  %r4078 = load i64, ptr %t4076
  %r4079 = icmp eq i64 %r4077, %r4078
  %r4080 = zext i1 %r4079 to i64
  store i64 %r4080, ptr %t4081
  %r4082 = load i64, ptr %t4081
  %r4083 = icmp ne i64 %r4082, 0
  store i64 zeroinitializer, ptr %t4084
  br i1 %r4083, label %L4085, label %L4087
L4085:
  %r4088 = load i64, ptr %t4073
  store i64 %r4088, ptr %t4089
  %r4090 = load i64, ptr %t4089
  %r4091 = call i64 @rt_str_copy(i64 %r4090)
  store i64 %r4091, ptr %t4092
  %r4093 = load i64, ptr %t4092
  ret i64 %r4093
L4094:
  store i64 0, ptr %t4084
  br label %L4087
L4087:
  %r4095 = load i64, ptr %t4072
  store i64 %r4095, ptr %t4096
  store i64 1000000, ptr %t4097
  %r4098 = load i64, ptr %t4096
  %r4099 = load i64, ptr %t4097
  %r4100 = icmp sge i64 %r4098, %r4099
  %r4101 = zext i1 %r4100 to i64
  store i64 %r4101, ptr %t4102
  %r4103 = load i64, ptr %t4102
  %r4104 = icmp ne i64 %r4103, 0
  store i64 zeroinitializer, ptr %t4105
  br i1 %r4104, label %L4106, label %L4108
L4106:
  %r4109 = load i64, ptr %t4073
  store i64 %r4109, ptr %t4110
  %r4111 = load i64, ptr %t4110
  %r4112 = call i64 @rt_vec_copy(i64 %r4111)
  store i64 %r4112, ptr %t4113
  %r4114 = load i64, ptr %t4113
  ret i64 %r4114
L4115:
  store i64 0, ptr %t4105
  br label %L4108
L4108:
  %r4116 = load i64, ptr %t4072
  store i64 %r4116, ptr %t4117
  store i64 1000, ptr %t4118
  %r4119 = load i64, ptr %t4117
  %r4120 = load i64, ptr %t4118
  %r4121 = icmp sge i64 %r4119, %r4120
  %r4122 = zext i1 %r4121 to i64
  store i64 %r4122, ptr %t4123
  %r4124 = load i64, ptr %t4123
  %r4125 = icmp ne i64 %r4124, 0
  store i64 zeroinitializer, ptr %t4126
  br i1 %r4125, label %L4127, label %L4129
L4127:
  store i64 11, ptr %t4130
  %r4131 = load i64, ptr %t4130
  %r4132 = call i64 @rt_st(i64 %r4131)
  store i64 %r4132, ptr %t4133
  store i64 0, ptr %t4134
  %r4135 = load i64, ptr %t4133
  %r4136 = load i64, ptr %t4134
  %r4137 = icmp eq i64 %r4135, %r4136
  %r4138 = zext i1 %r4137 to i64
  store i64 %r4138, ptr %t4139
  %r4140 = load i64, ptr %t4139
  %r4141 = icmp ne i64 %r4140, 0
  store i64 zeroinitializer, ptr %t4142
  br i1 %r4141, label %L4143, label %L4145
L4143:
  %r4146 = call i64 @rt_m_prefix()
  store i64 %r4146, ptr %t4147
  %r4148 = call i64 @rt_m_copy_hook()
  store i64 %r4148, ptr %t4149
  %r4150 = call i64 @rt_die()
  store i64 %r4150, ptr %t4151
  store i64 0, ptr %t4142
  br label %L4145
L4145:
  store i64 11, ptr %t4152
  %r4153 = load i64, ptr %t4152
  %r4154 = call i64 @rt_st(i64 %r4153)
  store i64 %r4154, ptr %t4155
  %r4156 = load i64, ptr %t4155
  %r4157 = load i64, ptr %t4072
  store i64 %r4157, ptr %t4158
  %r4159 = load i64, ptr %t4158
  %r4160 = load i64, ptr %t4073
  store i64 %r4160, ptr %t4161
  %r4162 = load i64, ptr %t4161
  %r4163 = load i64, ptr %t4155
  %r4164 = load i64, ptr %t4158
  %r4165 = load i64, ptr %t4161
  %r4166 = call i64 @tr_call2(i64 %r4163, i64 %r4164, i64 %r4165)
  store i64 %r4166, ptr %t4167
  %r4168 = load i64, ptr %t4167
  ret i64 %r4168
L4169:
  store i64 0, ptr %t4126
  br label %L4129
L4129:
  %r4170 = load i64, ptr %t4073
  store i64 %r4170, ptr %t4171
  %r4172 = load i64, ptr %t4171
  ret i64 %r4172
}
define i64 @rt_vec_free(i64 %a147) {
entry:
  %t4173 = alloca i64
  %t4175 = alloca i64
  %t4176 = alloca i64
  %t4181 = alloca i64
  %t4188 = alloca i64
  %t4184 = alloca i64
  %t4192 = alloca i64
  %t4195 = alloca i64
  %t4197 = alloca i64
  %t4199 = alloca i64
  %t4202 = alloca i64
  %t4204 = alloca i64
  %t4206 = alloca i64
  %t4208 = alloca i64
  %t4211 = alloca i64
  %t4214 = alloca i64
  %t4216 = alloca i64
  %t4217 = alloca i64
  %t4219 = alloca i64
  %t4221 = alloca i64
  %t4224 = alloca i64
  %t4232 = alloca i64
  %t4227 = alloca i64
  %t4238 = alloca i64
  %t4240 = alloca i64
  %t4245 = alloca i64
  %t4249 = alloca i64
  %t4252 = alloca i64
  %t4255 = alloca i64
  %t4257 = alloca i64
  %t4260 = alloca i64
  %t4263 = alloca i64
  %t4266 = alloca i64
  %t4269 = alloca i64
  %t4272 = alloca i64
  %t4275 = alloca i64
  %t4276 = alloca i64
  %t4280 = alloca i64
  %t4283 = alloca i64
  %t4286 = alloca i64
  %t4288 = alloca i64
  %t4290 = alloca i64
  %t4292 = alloca i64
  %t4295 = alloca i64
  %t4298 = alloca i64
  %t4299 = alloca i64
  %t4304 = alloca i64
  %t4312 = alloca i64
  %t4314 = alloca i64
  %t4317 = alloca i64
  %t4320 = alloca i64
  %t4307 = alloca i64
  %t4324 = alloca i64
  %t4326 = alloca i64
  %t4329 = alloca i64
  %t4331 = alloca i64
  %t4334 = alloca i64
  %t4336 = alloca i64
  %t4338 = alloca i64
  %t4341 = alloca i64
  %t4343 = alloca i64
  %t4346 = alloca i64
  %t4348 = alloca i64
  %t4350 = alloca i64
  %t4353 = alloca i64
  %t4354 = alloca i64
  %t4358 = alloca i64
  %t4361 = alloca i64
  %t4362 = alloca i64
  %t4365 = alloca i64
  %t4366 = alloca i64
  %t4370 = alloca i64
  %t4373 = alloca i64
  %t4374 = alloca i64
  %t4376 = alloca i64
  %t4379 = alloca i64
  %t4380 = alloca i64
  %t4384 = alloca i64
  %t4387 = alloca i64
  %t4388 = alloca i64
  store i64 %a147, ptr %t4173
  %r4174 = load i64, ptr %t4173
  store i64 %r4174, ptr %t4175
  store i64 -1, ptr %t4176
  %r4177 = load i64, ptr %t4175
  %r4178 = load i64, ptr %t4176
  %r4179 = icmp eq i64 %r4177, %r4178
  %r4180 = zext i1 %r4179 to i64
  store i64 %r4180, ptr %t4181
  %r4182 = load i64, ptr %t4181
  %r4183 = icmp ne i64 %r4182, 0
  store i64 zeroinitializer, ptr %t4184
  br i1 %r4183, label %L4185, label %L4187
L4185:
  store i64 0, ptr %t4188
  %r4189 = load i64, ptr %t4188
  ret i64 %r4189
L4190:
  store i64 0, ptr %t4184
  br label %L4187
L4187:
  %r4191 = load i64, ptr %t4173
  store i64 %r4191, ptr %t4192
  %r4193 = load i64, ptr %t4192
  %r4194 = call i64 @rt_vec_obj(i64 %r4193)
  store i64 %r4194, ptr %t4195
  %r4196 = load i64, ptr %t4195
  store i64 %r4196, ptr %t4197
  %r4198 = load i64, ptr %t4197
  store i64 %r4198, ptr %t4199
  %r4200 = load i64, ptr %t4199
  %r4201 = call i64 @rt_peek(i64 %r4200)
  store i64 %r4201, ptr %t4202
  %r4203 = load i64, ptr %t4202
  store i64 %r4203, ptr %t4204
  %r4205 = load i64, ptr %t4197
  store i64 %r4205, ptr %t4206
  %r4207 = load i64, ptr %t4206
  store i64 3, ptr %t4208
  %r4209 = load i64, ptr %t4208
  %r4210 = call i64 @rt_at(i64 %r4207,i64 %r4209)
  store i64 %r4210, ptr %t4211
  %r4212 = load i64, ptr %t4211
  %r4213 = call i64 @rt_peek(i64 %r4212)
  store i64 %r4213, ptr %t4214
  %r4215 = load i64, ptr %t4214
  store i64 %r4215, ptr %t4216
  store i64 0, ptr %t4217
  %r4218 = load i64, ptr %t4217
  store i64 %r4218, ptr %t4219
  %r4220 = load i64, ptr %t4216
  store i64 %r4220, ptr %t4221
  %r4222 = load i64, ptr %t4221
  %r4223 = call i64 @rt_plain(i64 %r4222)
  store i64 %r4223, ptr %t4224
  %r4225 = load i64, ptr %t4224
  %r4226 = icmp ne i64 %r4225, 0
  store i64 zeroinitializer, ptr %t4227
  br i1 %r4226, label %L4228, label %L4230
L4228:
  %r4231 = load i64, ptr %t4204
  store i64 %r4231, ptr %t4232
  %r4233 = load i64, ptr %t4232
  store i64 %r4233, ptr %t4219
  store i64 0, ptr %t4227
  br label %L4230
L4230:
  br label %L4234
L4234:
  %r4237 = load i64, ptr %t4219
  store i64 %r4237, ptr %t4238
  %r4239 = load i64, ptr %t4204
  store i64 %r4239, ptr %t4240
  %r4241 = load i64, ptr %t4238
  %r4242 = load i64, ptr %t4240
  %r4243 = icmp slt i64 %r4241, %r4242
  %r4244 = zext i1 %r4243 to i64
  store i64 %r4244, ptr %t4245
  %r4246 = load i64, ptr %t4245
  %r4247 = icmp ne i64 %r4246, 0
  br i1 %r4247, label %L4235, label %L4236
L4235:
  %r4248 = load i64, ptr %t4216
  store i64 %r4248, ptr %t4249
  %r4250 = load i64, ptr %t4249
  %r4251 = load i64, ptr %t4173
  store i64 %r4251, ptr %t4252
  %r4253 = load i64, ptr %t4252
  %r4254 = call i64 @rt_v_slot(i64 %r4253)
  store i64 %r4254, ptr %t4255
  %r4256 = load i64, ptr %t4255
  store i64 2, ptr %t4257
  %r4258 = load i64, ptr %t4257
  %r4259 = call i64 @rt_at(i64 %r4256,i64 %r4258)
  store i64 %r4259, ptr %t4260
  %r4261 = load i64, ptr %t4260
  %r4262 = call i64 @rt_peek(i64 %r4261)
  store i64 %r4262, ptr %t4263
  %r4264 = load i64, ptr %t4263
  %r4265 = load i64, ptr %t4219
  store i64 %r4265, ptr %t4266
  %r4267 = load i64, ptr %t4266
  %r4268 = call i64 @rt_at(i64 %r4264,i64 %r4267)
  store i64 %r4268, ptr %t4269
  %r4270 = load i64, ptr %t4269
  %r4271 = call i64 @rt_peek(i64 %r4270)
  store i64 %r4271, ptr %t4272
  %r4273 = load i64, ptr %t4272
  %r4274 = call i64 @rt_vec_drop_elem(i64 %r4250,i64 %r4273)
  store i64 %r4274, ptr %t4275
  store i64 1, ptr %t4276
  %r4277 = load i64, ptr %t4219
  %r4278 = load i64, ptr %t4276
  %r4279 = call i64 @rt_add(i64 %r4277, i64 %r4278)
  store i64 %r4279, ptr %t4280
  %r4281 = load i64, ptr %t4280
  store i64 %r4281, ptr %t4219
  br label %L4234
L4236:
  %r4282 = load i64, ptr %t4173
  store i64 %r4282, ptr %t4283
  %r4284 = load i64, ptr %t4283
  %r4285 = call i64 @rt_v_slot(i64 %r4284)
  store i64 %r4285, ptr %t4286
  %r4287 = load i64, ptr %t4286
  store i64 %r4287, ptr %t4288
  %r4289 = load i64, ptr %t4288
  store i64 %r4289, ptr %t4290
  %r4291 = load i64, ptr %t4290
  store i64 1, ptr %t4292
  %r4293 = load i64, ptr %t4292
  %r4294 = call i64 @rt_at(i64 %r4291,i64 %r4293)
  store i64 %r4294, ptr %t4295
  %r4296 = load i64, ptr %t4295
  %r4297 = call i64 @rt_peek(i64 %r4296)
  store i64 %r4297, ptr %t4298
  store i64 -2, ptr %t4299
  %r4300 = load i64, ptr %t4298
  %r4301 = load i64, ptr %t4299
  %r4302 = icmp ne i64 %r4300, %r4301
  %r4303 = zext i1 %r4302 to i64
  store i64 %r4303, ptr %t4304
  %r4305 = load i64, ptr %t4304
  %r4306 = icmp ne i64 %r4305, 0
  store i64 zeroinitializer, ptr %t4307
  br i1 %r4306, label %L4308, label %L4310
L4308:
  %r4311 = load i64, ptr %t4288
  store i64 %r4311, ptr %t4312
  %r4313 = load i64, ptr %t4312
  store i64 2, ptr %t4314
  %r4315 = load i64, ptr %t4314
  %r4316 = call i64 @rt_at(i64 %r4313,i64 %r4315)
  store i64 %r4316, ptr %t4317
  %r4318 = load i64, ptr %t4317
  %r4319 = call i64 @rt_peek(i64 %r4318)
  store i64 %r4319, ptr %t4320
  %r4321 = load i64, ptr %t4320
  %r4322 = load i64, ptr %t4320
  call void @free(i64 %r4322)
  store i64 0, ptr %t4307
  br label %L4310
L4310:
  %r4323 = load i64, ptr %t4288
  store i64 %r4323, ptr %t4324
  %r4325 = load i64, ptr %t4324
  store i64 2, ptr %t4326
  %r4327 = load i64, ptr %t4326
  %r4328 = call i64 @rt_at(i64 %r4325,i64 %r4327)
  store i64 %r4328, ptr %t4329
  %r4330 = load i64, ptr %t4329
  store i64 0, ptr %t4331
  %r4332 = load i64, ptr %t4331
  %r4333 = call i64 @rt_poke(i64 %r4330,i64 %r4332)
  store i64 %r4333, ptr %t4334
  %r4335 = load i64, ptr %t4288
  store i64 %r4335, ptr %t4336
  %r4337 = load i64, ptr %t4336
  store i64 1, ptr %t4338
  %r4339 = load i64, ptr %t4338
  %r4340 = call i64 @rt_at(i64 %r4337,i64 %r4339)
  store i64 %r4340, ptr %t4341
  %r4342 = load i64, ptr %t4341
  store i64 -1, ptr %t4343
  %r4344 = load i64, ptr %t4343
  %r4345 = call i64 @rt_poke(i64 %r4342,i64 %r4344)
  store i64 %r4345, ptr %t4346
  %r4347 = load i64, ptr %t4288
  store i64 %r4347, ptr %t4348
  %r4349 = load i64, ptr %t4348
  store i64 8, ptr %t4350
  %r4351 = load i64, ptr %t4350
  %r4352 = call i64 @rt_st(i64 %r4351)
  store i64 %r4352, ptr %t4353
  store i64 1, ptr %t4354
  %r4355 = load i64, ptr %t4353
  %r4356 = load i64, ptr %t4354
  %r4357 = call i64 @rt_sub(i64 %r4355, i64 %r4356)
  store i64 %r4357, ptr %t4358
  %r4359 = load i64, ptr %t4358
  %r4360 = call i64 @rt_poke(i64 %r4349,i64 %r4359)
  store i64 %r4360, ptr %t4361
  store i64 8, ptr %t4362
  %r4363 = load i64, ptr %t4362
  %r4364 = load i64, ptr %t4173
  store i64 %r4364, ptr %t4365
  store i64 1, ptr %t4366
  %r4367 = load i64, ptr %t4365
  %r4368 = load i64, ptr %t4366
  %r4369 = call i64 @rt_add(i64 %r4367, i64 %r4368)
  store i64 %r4369, ptr %t4370
  %r4371 = load i64, ptr %t4370
  %r4372 = call i64 @rt_set_st(i64 %r4363,i64 %r4371)
  store i64 %r4372, ptr %t4373
  store i64 9, ptr %t4374
  %r4375 = load i64, ptr %t4374
  store i64 9, ptr %t4376
  %r4377 = load i64, ptr %t4376
  %r4378 = call i64 @rt_st(i64 %r4377)
  store i64 %r4378, ptr %t4379
  store i64 1, ptr %t4380
  %r4381 = load i64, ptr %t4379
  %r4382 = load i64, ptr %t4380
  %r4383 = call i64 @rt_sub(i64 %r4381, i64 %r4382)
  store i64 %r4383, ptr %t4384
  %r4385 = load i64, ptr %t4384
  %r4386 = call i64 @rt_set_st(i64 %r4375,i64 %r4385)
  store i64 %r4386, ptr %t4387
  store i64 0, ptr %t4388
  %r4389 = load i64, ptr %t4388
  ret i64 %r4389
}
define i64 @rt_vec_len(i64 %a148) {
entry:
  %t4390 = alloca i64
  %t4392 = alloca i64
  %t4395 = alloca i64
  %t4398 = alloca i64
  store i64 %a148, ptr %t4390
  %r4391 = load i64, ptr %t4390
  store i64 %r4391, ptr %t4392
  %r4393 = load i64, ptr %t4392
  %r4394 = call i64 @rt_vec_obj(i64 %r4393)
  store i64 %r4394, ptr %t4395
  %r4396 = load i64, ptr %t4395
  %r4397 = call i64 @rt_peek(i64 %r4396)
  store i64 %r4397, ptr %t4398
  %r4399 = load i64, ptr %t4398
  ret i64 %r4399
}
define i64 @rt_vec_room(i64 %a149,i64 %a150) {
entry:
  %t4400 = alloca i64
  %t4401 = alloca i64
  %t4403 = alloca i64
  %t4405 = alloca i64
  %t4408 = alloca i64
  %t4411 = alloca i64
  %t4412 = alloca i64
  %t4417 = alloca i64
  %t4425 = alloca i64
  %t4420 = alloca i64
  %t4429 = alloca i64
  %t4431 = alloca i64
  %t4433 = alloca i64
  %t4436 = alloca i64
  %t4439 = alloca i64
  %t4444 = alloca i64
  %t4452 = alloca i64
  %t4454 = alloca i64
  %t4457 = alloca i64
  %t4460 = alloca i64
  %t4463 = alloca i64
  %t4465 = alloca i64
  %t4468 = alloca i64
  %t4470 = alloca i64
  %t4472 = alloca i64
  %t4474 = alloca i64
  %t4475 = alloca i64
  %t4479 = alloca i64
  %t4484 = alloca i64
  %t4492 = alloca i64
  %t4487 = alloca i64
  %t4494 = alloca i64
  %t4496 = alloca i64
  %t4499 = alloca i64
  %t4502 = alloca i64
  %t4504 = alloca i64
  %t4507 = alloca i64
  %t4510 = alloca i64
  %t4513 = alloca i64
  %t4514 = alloca i64
  %t4518 = alloca i64
  %t4521 = alloca i64
  %t4524 = alloca i64
  %t4526 = alloca i64
  %t4528 = alloca i64
  %t4531 = alloca i64
  %t4534 = alloca i64
  %t4537 = alloca i64
  %t4447 = alloca i64
  store i64 %a149, ptr %t4400
  store i64 %a150, ptr %t4401
  %r4402 = load i64, ptr %t4400
  store i64 %r4402, ptr %t4403
  %r4404 = load i64, ptr %t4403
  store i64 1, ptr %t4405
  %r4406 = load i64, ptr %t4405
  %r4407 = call i64 @rt_at(i64 %r4404,i64 %r4406)
  store i64 %r4407, ptr %t4408
  %r4409 = load i64, ptr %t4408
  %r4410 = call i64 @rt_peek(i64 %r4409)
  store i64 %r4410, ptr %t4411
  store i64 -2, ptr %t4412
  %r4413 = load i64, ptr %t4411
  %r4414 = load i64, ptr %t4412
  %r4415 = icmp eq i64 %r4413, %r4414
  %r4416 = zext i1 %r4415 to i64
  store i64 %r4416, ptr %t4417
  %r4418 = load i64, ptr %t4417
  %r4419 = icmp ne i64 %r4418, 0
  store i64 zeroinitializer, ptr %t4420
  br i1 %r4419, label %L4421, label %L4423
L4421:
  %r4424 = load i64, ptr %t4400
  store i64 %r4424, ptr %t4425
  %r4426 = load i64, ptr %t4425
  %r4427 = load i64, ptr %t4425
  call void @tr_vec_materialize(i64 %r4427)
  store i64 0, ptr %t4420
  br label %L4423
L4423:
  %r4428 = load i64, ptr %t4401
  store i64 %r4428, ptr %t4429
  %r4430 = load i64, ptr %t4400
  store i64 %r4430, ptr %t4431
  %r4432 = load i64, ptr %t4431
  store i64 1, ptr %t4433
  %r4434 = load i64, ptr %t4433
  %r4435 = call i64 @rt_at(i64 %r4432,i64 %r4434)
  store i64 %r4435, ptr %t4436
  %r4437 = load i64, ptr %t4436
  %r4438 = call i64 @rt_peek(i64 %r4437)
  store i64 %r4438, ptr %t4439
  %r4440 = load i64, ptr %t4429
  %r4441 = load i64, ptr %t4439
  %r4442 = icmp sgt i64 %r4440, %r4441
  %r4443 = zext i1 %r4442 to i64
  store i64 %r4443, ptr %t4444
  %r4445 = load i64, ptr %t4444
  %r4446 = icmp ne i64 %r4445, 0
  store i64 zeroinitializer, ptr %t4447
  br i1 %r4446, label %L4448, label %L4450
L4448:
  %r4451 = load i64, ptr %t4400
  store i64 %r4451, ptr %t4452
  %r4453 = load i64, ptr %t4452
  store i64 1, ptr %t4454
  %r4455 = load i64, ptr %t4454
  %r4456 = call i64 @rt_at(i64 %r4453,i64 %r4455)
  store i64 %r4456, ptr %t4457
  %r4458 = load i64, ptr %t4457
  %r4459 = call i64 @rt_peek(i64 %r4458)
  store i64 %r4459, ptr %t4460
  %r4461 = load i64, ptr %t4460
  %r4462 = load i64, ptr %t4401
  store i64 %r4462, ptr %t4463
  %r4464 = load i64, ptr %t4463
  store i64 8, ptr %t4465
  %r4466 = load i64, ptr %t4465
  %r4467 = call i64 @rt_grown_cap(i64 %r4461,i64 %r4464,i64 %r4466)
  store i64 %r4467, ptr %t4468
  %r4469 = load i64, ptr %t4468
  store i64 %r4469, ptr %t4470
  %r4471 = load i64, ptr %t4470
  store i64 %r4471, ptr %t4472
  %r4473 = call i64 @rt_max_word()
  store i64 %r4473, ptr %t4474
  store i64 8, ptr %t4475
  %r4476 = load i64, ptr %t4474
  %r4477 = load i64, ptr %t4475
  %r4478 = call i64 @rt_wquotient(i64 %r4476, i64 %r4477, i64 7)
  store i64 %r4478, ptr %t4479
  %r4480 = load i64, ptr %t4472
  %r4481 = load i64, ptr %t4479
  %r4482 = icmp sgt i64 %r4480, %r4481
  %r4483 = zext i1 %r4482 to i64
  store i64 %r4483, ptr %t4484
  %r4485 = load i64, ptr %t4484
  %r4486 = icmp ne i64 %r4485, 0
  store i64 zeroinitializer, ptr %t4487
  br i1 %r4486, label %L4488, label %L4490
L4488:
  %r4491 = call i64 @rt_sv_fail()
  store i64 %r4491, ptr %t4492
  store i64 0, ptr %t4487
  br label %L4490
L4490:
  %r4493 = load i64, ptr %t4400
  store i64 %r4493, ptr %t4494
  %r4495 = load i64, ptr %t4494
  store i64 2, ptr %t4496
  %r4497 = load i64, ptr %t4496
  %r4498 = call i64 @rt_at(i64 %r4495,i64 %r4497)
  store i64 %r4498, ptr %t4499
  %r4500 = load i64, ptr %t4499
  %r4501 = load i64, ptr %t4400
  store i64 %r4501, ptr %t4502
  %r4503 = load i64, ptr %t4502
  store i64 2, ptr %t4504
  %r4505 = load i64, ptr %t4504
  %r4506 = call i64 @rt_at(i64 %r4503,i64 %r4505)
  store i64 %r4506, ptr %t4507
  %r4508 = load i64, ptr %t4507
  %r4509 = call i64 @rt_peek(i64 %r4508)
  store i64 %r4509, ptr %t4510
  %r4511 = load i64, ptr %t4510
  %r4512 = load i64, ptr %t4470
  store i64 %r4512, ptr %t4513
  store i64 8, ptr %t4514
  %r4515 = load i64, ptr %t4513
  %r4516 = load i64, ptr %t4514
  %r4517 = call i64 @rt_mul(i64 %r4515, i64 %r4516)
  store i64 %r4517, ptr %t4518
  %r4519 = load i64, ptr %t4518
  %r4520 = call i64 @rt_resize(i64 %r4511,i64 %r4519)
  store i64 %r4520, ptr %t4521
  %r4522 = load i64, ptr %t4521
  %r4523 = call i64 @rt_poke(i64 %r4500,i64 %r4522)
  store i64 %r4523, ptr %t4524
  %r4525 = load i64, ptr %t4400
  store i64 %r4525, ptr %t4526
  %r4527 = load i64, ptr %t4526
  store i64 1, ptr %t4528
  %r4529 = load i64, ptr %t4528
  %r4530 = call i64 @rt_at(i64 %r4527,i64 %r4529)
  store i64 %r4530, ptr %t4531
  %r4532 = load i64, ptr %t4531
  %r4533 = load i64, ptr %t4470
  store i64 %r4533, ptr %t4534
  %r4535 = load i64, ptr %t4534
  %r4536 = call i64 @rt_poke(i64 %r4532,i64 %r4535)
  store i64 %r4536, ptr %t4537
  store i64 0, ptr %t4447
  br label %L4450
L4450:
  %r4538 = load i64, ptr %t4447
  ret i64 %r4538
}
define i64 @rt_vec_push(i64 %a151,i64 %a152) {
entry:
  %t4539 = alloca i64
  %t4540 = alloca i64
  %t4542 = alloca i64
  %t4545 = alloca i64
  %t4547 = alloca i64
  %t4549 = alloca i64
  %t4552 = alloca i64
  %t4554 = alloca i64
  %t4556 = alloca i64
  %t4559 = alloca i64
  %t4560 = alloca i64
  %t4564 = alloca i64
  %t4567 = alloca i64
  %t4569 = alloca i64
  %t4571 = alloca i64
  %t4574 = alloca i64
  %t4577 = alloca i64
  %t4580 = alloca i64
  %t4583 = alloca i64
  %t4586 = alloca i64
  %t4589 = alloca i64
  %t4591 = alloca i64
  %t4594 = alloca i64
  %t4595 = alloca i64
  %t4599 = alloca i64
  %t4602 = alloca i64
  %t4603 = alloca i64
  store i64 %a151, ptr %t4539
  store i64 %a152, ptr %t4540
  %r4541 = load i64, ptr %t4539
  store i64 %r4541, ptr %t4542
  %r4543 = load i64, ptr %t4542
  %r4544 = call i64 @rt_vec_obj(i64 %r4543)
  store i64 %r4544, ptr %t4545
  %r4546 = load i64, ptr %t4545
  store i64 %r4546, ptr %t4547
  %r4548 = load i64, ptr %t4547
  store i64 %r4548, ptr %t4549
  %r4550 = load i64, ptr %t4549
  %r4551 = call i64 @rt_peek(i64 %r4550)
  store i64 %r4551, ptr %t4552
  %r4553 = load i64, ptr %t4552
  store i64 %r4553, ptr %t4554
  %r4555 = load i64, ptr %t4547
  store i64 %r4555, ptr %t4556
  %r4557 = load i64, ptr %t4556
  %r4558 = load i64, ptr %t4554
  store i64 %r4558, ptr %t4559
  store i64 1, ptr %t4560
  %r4561 = load i64, ptr %t4559
  %r4562 = load i64, ptr %t4560
  %r4563 = call i64 @rt_add(i64 %r4561, i64 %r4562)
  store i64 %r4563, ptr %t4564
  %r4565 = load i64, ptr %t4564
  %r4566 = call i64 @rt_vec_room(i64 %r4557,i64 %r4565)
  store i64 %r4566, ptr %t4567
  %r4568 = load i64, ptr %t4547
  store i64 %r4568, ptr %t4569
  %r4570 = load i64, ptr %t4569
  store i64 2, ptr %t4571
  %r4572 = load i64, ptr %t4571
  %r4573 = call i64 @rt_at(i64 %r4570,i64 %r4572)
  store i64 %r4573, ptr %t4574
  %r4575 = load i64, ptr %t4574
  %r4576 = call i64 @rt_peek(i64 %r4575)
  store i64 %r4576, ptr %t4577
  %r4578 = load i64, ptr %t4577
  %r4579 = load i64, ptr %t4554
  store i64 %r4579, ptr %t4580
  %r4581 = load i64, ptr %t4580
  %r4582 = call i64 @rt_at(i64 %r4578,i64 %r4581)
  store i64 %r4582, ptr %t4583
  %r4584 = load i64, ptr %t4583
  %r4585 = load i64, ptr %t4540
  store i64 %r4585, ptr %t4586
  %r4587 = load i64, ptr %t4586
  %r4588 = call i64 @rt_poke(i64 %r4584,i64 %r4587)
  store i64 %r4588, ptr %t4589
  %r4590 = load i64, ptr %t4547
  store i64 %r4590, ptr %t4591
  %r4592 = load i64, ptr %t4591
  %r4593 = load i64, ptr %t4554
  store i64 %r4593, ptr %t4594
  store i64 1, ptr %t4595
  %r4596 = load i64, ptr %t4594
  %r4597 = load i64, ptr %t4595
  %r4598 = call i64 @rt_add(i64 %r4596, i64 %r4597)
  store i64 %r4598, ptr %t4599
  %r4600 = load i64, ptr %t4599
  %r4601 = call i64 @rt_poke(i64 %r4592,i64 %r4600)
  store i64 %r4601, ptr %t4602
  store i64 0, ptr %t4603
  %r4604 = load i64, ptr %t4603
  ret i64 %r4604
}
define i64 @rt_vec_get(i64 %a153,i64 %a154) {
entry:
  %t4605 = alloca i64
  %t4606 = alloca i64
  %t4608 = alloca i64
  %t4611 = alloca i64
  %t4616 = alloca i64
  store i64 %a153, ptr %t4605
  store i64 %a154, ptr %t4606
  %r4607 = load i64, ptr %t4605
  store i64 %r4607, ptr %t4608
  %r4609 = load i64, ptr %t4608
  %r4610 = load i64, ptr %t4606
  store i64 %r4610, ptr %t4611
  %r4612 = load i64, ptr %t4611
  %r4613 = load i64, ptr %t4608
  %r4614 = load i64, ptr %t4611
  %r4615 = call i64 @tr_vec_get_word(i64 %r4613, i64 %r4614)
  store i64 %r4615, ptr %t4616
  %r4617 = load i64, ptr %t4616
  ret i64 %r4617
}
define i64 @rt_vec_set(i64 %a155,i64 %a156,i64 %a157) {
entry:
  %t4618 = alloca i64
  %t4619 = alloca i64
  %t4620 = alloca i64
  %t4622 = alloca i64
  %t4625 = alloca i64
  %t4628 = alloca i64
  %t4634 = alloca i64
  store i64 %a155, ptr %t4618
  store i64 %a156, ptr %t4619
  store i64 %a157, ptr %t4620
  %r4621 = load i64, ptr %t4618
  store i64 %r4621, ptr %t4622
  %r4623 = load i64, ptr %t4622
  %r4624 = load i64, ptr %t4619
  store i64 %r4624, ptr %t4625
  %r4626 = load i64, ptr %t4625
  %r4627 = load i64, ptr %t4620
  store i64 %r4627, ptr %t4628
  %r4629 = load i64, ptr %t4628
  %r4630 = load i64, ptr %t4622
  %r4631 = load i64, ptr %t4625
  %r4632 = load i64, ptr %t4628
  %r4633 = call i64 @tr_vec_set_word(i64 %r4630, i64 %r4631, i64 %r4632)
  store i64 %r4633, ptr %t4634
  %r4635 = load i64, ptr %t4634
  ret i64 %r4635
}
define i64 @rt_vec_pushk(i64 %a158,i64 %a159,i64 %a160) {
entry:
  %t4636 = alloca i64
  %t4637 = alloca i64
  %t4638 = alloca i64
  %t4640 = alloca i64
  %t4643 = alloca i64
  %t4645 = alloca i64
  %t4648 = alloca i64
  %t4651 = alloca i64
  %t4654 = alloca i64
  %t4656 = alloca i64
  %t4659 = alloca i64
  %t4662 = alloca i64
  store i64 %a158, ptr %t4636
  store i64 %a159, ptr %t4637
  store i64 %a160, ptr %t4638
  %r4639 = load i64, ptr %t4636
  store i64 %r4639, ptr %t4640
  %r4641 = load i64, ptr %t4640
  %r4642 = call i64 @rt_vec_obj(i64 %r4641)
  store i64 %r4642, ptr %t4643
  %r4644 = load i64, ptr %t4643
  store i64 3, ptr %t4645
  %r4646 = load i64, ptr %t4645
  %r4647 = call i64 @rt_at(i64 %r4644,i64 %r4646)
  store i64 %r4647, ptr %t4648
  %r4649 = load i64, ptr %t4648
  %r4650 = load i64, ptr %t4638
  store i64 %r4650, ptr %t4651
  %r4652 = load i64, ptr %t4651
  %r4653 = call i64 @rt_poke(i64 %r4649,i64 %r4652)
  store i64 %r4653, ptr %t4654
  %r4655 = load i64, ptr %t4636
  store i64 %r4655, ptr %t4656
  %r4657 = load i64, ptr %t4656
  %r4658 = load i64, ptr %t4637
  store i64 %r4658, ptr %t4659
  %r4660 = load i64, ptr %t4659
  %r4661 = call i64 @rt_vec_push(i64 %r4657,i64 %r4660)
  store i64 %r4661, ptr %t4662
  %r4663 = load i64, ptr %t4662
  ret i64 %r4663
}
define i64 @rt_vec_set_own(i64 %a161,i64 %a162,i64 %a163,i64 %a164) {
entry:
  %t4664 = alloca i64
  %t4665 = alloca i64
  %t4666 = alloca i64
  %t4667 = alloca i64
  %t4669 = alloca i64
  %t4672 = alloca i64
  %t4674 = alloca i64
  %t4676 = alloca i64
  %t4679 = alloca i64
  %t4684 = alloca i64
  %t4686 = alloca i64
  %t4688 = alloca i64
  %t4690 = alloca i64
  %t4693 = alloca i64
  %t4696 = alloca i64
  %t4699 = alloca i64
  %t4701 = alloca i64
  %t4704 = alloca i64
  %t4712 = alloca i64
  %t4715 = alloca i64
  %t4718 = alloca i64
  %t4720 = alloca i64
  %t4723 = alloca i64
  %t4726 = alloca i64
  %t4729 = alloca i64
  %t4707 = alloca i64
  %t4730 = alloca i64
  store i64 %a161, ptr %t4664
  store i64 %a162, ptr %t4665
  store i64 %a163, ptr %t4666
  store i64 %a164, ptr %t4667
  %r4668 = load i64, ptr %t4664
  store i64 %r4668, ptr %t4669
  %r4670 = load i64, ptr %t4669
  %r4671 = call i64 @rt_vec_obj(i64 %r4670)
  store i64 %r4671, ptr %t4672
  %r4673 = load i64, ptr %t4672
  store i64 %r4673, ptr %t4674
  %r4675 = load i64, ptr %t4674
  store i64 %r4675, ptr %t4676
  %r4677 = load i64, ptr %t4676
  %r4678 = load i64, ptr %t4665
  store i64 %r4678, ptr %t4679
  %r4680 = load i64, ptr %t4679
  %r4681 = load i64, ptr %t4676
  %r4682 = load i64, ptr %t4679
  %r4683 = call i64 @tr_vec_place(i64 %r4681, i64 %r4682)
  store i64 %r4683, ptr %t4684
  %r4685 = load i64, ptr %t4684
  store i64 %r4685, ptr %t4686
  %r4687 = load i64, ptr %t4674
  store i64 %r4687, ptr %t4688
  %r4689 = load i64, ptr %t4688
  store i64 3, ptr %t4690
  %r4691 = load i64, ptr %t4690
  %r4692 = call i64 @rt_at(i64 %r4689,i64 %r4691)
  store i64 %r4692, ptr %t4693
  %r4694 = load i64, ptr %t4693
  %r4695 = load i64, ptr %t4667
  store i64 %r4695, ptr %t4696
  %r4697 = load i64, ptr %t4696
  %r4698 = call i64 @rt_poke(i64 %r4694,i64 %r4697)
  store i64 %r4698, ptr %t4699
  %r4700 = load i64, ptr %t4667
  store i64 %r4700, ptr %t4701
  %r4702 = load i64, ptr %t4701
  %r4703 = call i64 @rt_plain(i64 %r4702)
  store i64 %r4703, ptr %t4704
  %r4705 = load i64, ptr %t4704
  %r4706 = icmp ne i64 %r4705, 0
  store i64 zeroinitializer, ptr %t4707
  br i1 %r4706, label %L4708, label %L4709
L4708:
  %r4711 = load i64, ptr %t4686
  store i64 %r4711, ptr %t4712
  %r4713 = load i64, ptr %t4712
  %r4714 = load i64, ptr %t4666
  store i64 %r4714, ptr %t4715
  %r4716 = load i64, ptr %t4715
  %r4717 = call i64 @rt_poke(i64 %r4713,i64 %r4716)
  store i64 %r4717, ptr %t4718
  store i64 0, ptr %t4707
  br label %L4710
L4709:
  %r4719 = load i64, ptr %t4686
  store i64 %r4719, ptr %t4720
  %r4721 = load i64, ptr %t4720
  %r4722 = load i64, ptr %t4666
  store i64 %r4722, ptr %t4723
  %r4724 = load i64, ptr %t4723
  %r4725 = load i64, ptr %t4667
  store i64 %r4725, ptr %t4726
  %r4727 = load i64, ptr %t4726
  %r4728 = call i64 @rt_vec_replace(i64 %r4721,i64 %r4724,i64 %r4727)
  store i64 %r4728, ptr %t4729
  store i64 0, ptr %t4707
  br label %L4710
L4710:
  store i64 0, ptr %t4730
  %r4731 = load i64, ptr %t4730
  ret i64 %r4731
}
define i64 @rt_vec_replace(i64 %a165,i64 %a166,i64 %a167) {
entry:
  %t4732 = alloca i64
  %t4733 = alloca i64
  %t4734 = alloca i64
  %t4736 = alloca i64
  %t4739 = alloca i64
  %t4741 = alloca i64
  %t4743 = alloca i64
  %t4746 = alloca i64
  %t4749 = alloca i64
  %t4751 = alloca i64
  %t4754 = alloca i64
  %t4757 = alloca i64
  store i64 %a165, ptr %t4732
  store i64 %a166, ptr %t4733
  store i64 %a167, ptr %t4734
  %r4735 = load i64, ptr %t4732
  store i64 %r4735, ptr %t4736
  %r4737 = load i64, ptr %t4736
  %r4738 = call i64 @rt_peek(i64 %r4737)
  store i64 %r4738, ptr %t4739
  %r4740 = load i64, ptr %t4739
  store i64 %r4740, ptr %t4741
  %r4742 = load i64, ptr %t4732
  store i64 %r4742, ptr %t4743
  %r4744 = load i64, ptr %t4743
  %r4745 = load i64, ptr %t4733
  store i64 %r4745, ptr %t4746
  %r4747 = load i64, ptr %t4746
  %r4748 = call i64 @rt_poke(i64 %r4744,i64 %r4747)
  store i64 %r4748, ptr %t4749
  %r4750 = load i64, ptr %t4734
  store i64 %r4750, ptr %t4751
  %r4752 = load i64, ptr %t4751
  %r4753 = load i64, ptr %t4741
  store i64 %r4753, ptr %t4754
  %r4755 = load i64, ptr %t4754
  %r4756 = call i64 @rt_vec_drop_elem(i64 %r4752,i64 %r4755)
  store i64 %r4756, ptr %t4757
  ret i64 0
}
define i64 @rt_vec_repeat(i64 %a168,i64 %a169,i64 %a170,i64 %a171) {
entry:
  %t4758 = alloca i64
  %t4759 = alloca i64
  %t4760 = alloca i64
  %t4761 = alloca i64
  %t4763 = alloca i64
  %t4764 = alloca i64
  %t4769 = alloca i64
  %t4777 = alloca i64
  %t4780 = alloca i64
  %t4783 = alloca i64
  %t4784 = alloca i64
  %t4772 = alloca i64
  %t4788 = alloca i64
  %t4791 = alloca i64
  %t4799 = alloca i64
  %t4802 = alloca i64
  %t4804 = alloca i64
  %t4806 = alloca i64
  %t4809 = alloca i64
  %t4811 = alloca i64
  %t4813 = alloca i64
  %t4815 = alloca i64
  %t4816 = alloca i64
  %t4820 = alloca i64
  %t4822 = alloca i64
  %t4826 = alloca i64
  %t4831 = alloca i64
  %t4839 = alloca i64
  %t4834 = alloca i64
  %t4841 = alloca i64
  %t4843 = alloca i64
  %t4847 = alloca i64
  %t4849 = alloca i64
  %t4851 = alloca i64
  %t4852 = alloca i64
  %t4857 = alloca i64
  %t4859 = alloca i64
  %t4865 = alloca i64
  %t4867 = alloca i64
  %t4870 = alloca i64
  %t4873 = alloca i64
  %t4874 = alloca i64
  %t4879 = alloca i64
  %t4882 = alloca i64
  %t4888 = alloca i64
  %t4889 = alloca i64
  %t4894 = alloca i64
  %t4897 = alloca i64
  %t4903 = alloca i64
  %t4904 = alloca i64
  %t4909 = alloca i64
  %t4918 = alloca i64
  %t4920 = alloca i64
  %t4923 = alloca i64
  %t4925 = alloca i64
  %t4928 = alloca i64
  %t4930 = alloca i64
  %t4932 = alloca i64
  %t4935 = alloca i64
  %t4938 = alloca i64
  %t4941 = alloca i64
  %t4943 = alloca i64
  %t4945 = alloca i64
  %t4948 = alloca i64
  %t4951 = alloca i64
  %t4954 = alloca i64
  %t4956 = alloca i64
  %t4959 = alloca i64
  %t4962 = alloca i64
  %t4963 = alloca i64
  %t4913 = alloca i64
  %t4967 = alloca i64
  %t4970 = alloca i64
  %t4973 = alloca i64
  %t4975 = alloca i64
  %t4977 = alloca i64
  %t4980 = alloca i64
  %t4983 = alloca i64
  %t4986 = alloca i64
  %t4988 = alloca i64
  %t4990 = alloca i64
  %t4993 = alloca i64
  %t4996 = alloca i64
  %t4999 = alloca i64
  %t5002 = alloca i64
  %t5004 = alloca i64
  %t5006 = alloca i64
  %t5009 = alloca i64
  %t5012 = alloca i64
  %t5013 = alloca i64
  %t5015 = alloca i64
  %t5020 = alloca i64
  %t5022 = alloca i64
  %t5027 = alloca i64
  %t5031 = alloca i64
  %t5033 = alloca i64
  %t5035 = alloca i64
  %t5037 = alloca i64
  %t5039 = alloca i64
  %t5043 = alloca i64
  %t5048 = alloca i64
  %t5056 = alloca i64
  %t5058 = alloca i64
  %t5062 = alloca i64
  %t5051 = alloca i64
  %t5065 = alloca i64
  %t5068 = alloca i64
  %t5071 = alloca i64
  %t5074 = alloca i64
  %t5077 = alloca i64
  %t5078 = alloca i64
  %t5082 = alloca i64
  %t5088 = alloca i64
  %t5090 = alloca i64
  %t5094 = alloca i64
  %t5097 = alloca i64
  %t5100 = alloca i64
  %t5103 = alloca i64
  %t5104 = alloca i64
  %t4794 = alloca i64
  %t5108 = alloca i64
  %t5111 = alloca i64
  %t5114 = alloca i64
  %t5117 = alloca i64
  %t5118 = alloca i64
  %t5120 = alloca i64
  %t5125 = alloca i64
  %t5127 = alloca i64
  %t5132 = alloca i64
  %t5136 = alloca i64
  %t5139 = alloca i64
  %t5142 = alloca i64
  %t5145 = alloca i64
  %t5148 = alloca i64
  %t5149 = alloca i64
  %t5153 = alloca i64
  %t5155 = alloca i64
  store i64 %a168, ptr %t4758
  store i64 %a169, ptr %t4759
  store i64 %a170, ptr %t4760
  store i64 %a171, ptr %t4761
  %r4762 = load i64, ptr %t4761
  store i64 %r4762, ptr %t4763
  store i64 0, ptr %t4764
  %r4765 = load i64, ptr %t4763
  %r4766 = load i64, ptr %t4764
  %r4767 = icmp sle i64 %r4765, %r4766
  %r4768 = zext i1 %r4767 to i64
  store i64 %r4768, ptr %t4769
  %r4770 = load i64, ptr %t4769
  %r4771 = icmp ne i64 %r4770, 0
  store i64 zeroinitializer, ptr %t4772
  br i1 %r4771, label %L4773, label %L4775
L4773:
  %r4776 = load i64, ptr %t4760
  store i64 %r4776, ptr %t4777
  %r4778 = load i64, ptr %t4777
  %r4779 = load i64, ptr %t4759
  store i64 %r4779, ptr %t4780
  %r4781 = load i64, ptr %t4780
  %r4782 = call i64 @rt_vec_drop_elem(i64 %r4778,i64 %r4781)
  store i64 %r4782, ptr %t4783
  store i64 0, ptr %t4784
  %r4785 = load i64, ptr %t4784
  ret i64 %r4785
L4786:
  store i64 0, ptr %t4772
  br label %L4775
L4775:
  %r4787 = load i64, ptr %t4760
  store i64 %r4787, ptr %t4788
  %r4789 = load i64, ptr %t4788
  %r4790 = call i64 @rt_plain(i64 %r4789)
  store i64 %r4790, ptr %t4791
  %r4792 = load i64, ptr %t4791
  %r4793 = icmp ne i64 %r4792, 0
  store i64 zeroinitializer, ptr %t4794
  br i1 %r4793, label %L4795, label %L4797
L4795:
  %r4798 = load i64, ptr %t4758
  store i64 %r4798, ptr %t4799
  %r4800 = load i64, ptr %t4799
  %r4801 = call i64 @rt_vec_obj(i64 %r4800)
  store i64 %r4801, ptr %t4802
  %r4803 = load i64, ptr %t4802
  store i64 %r4803, ptr %t4804
  %r4805 = load i64, ptr %t4804
  store i64 %r4805, ptr %t4806
  %r4807 = load i64, ptr %t4806
  %r4808 = call i64 @rt_peek(i64 %r4807)
  store i64 %r4808, ptr %t4809
  %r4810 = load i64, ptr %t4809
  store i64 %r4810, ptr %t4811
  %r4812 = load i64, ptr %t4761
  store i64 %r4812, ptr %t4813
  %r4814 = call i64 @rt_max_word()
  store i64 %r4814, ptr %t4815
  store i64 8, ptr %t4816
  %r4817 = load i64, ptr %t4815
  %r4818 = load i64, ptr %t4816
  %r4819 = call i64 @rt_wquotient(i64 %r4817, i64 %r4818, i64 7)
  store i64 %r4819, ptr %t4820
  %r4821 = load i64, ptr %t4811
  store i64 %r4821, ptr %t4822
  %r4823 = load i64, ptr %t4820
  %r4824 = load i64, ptr %t4822
  %r4825 = call i64 @rt_sub(i64 %r4823, i64 %r4824)
  store i64 %r4825, ptr %t4826
  %r4827 = load i64, ptr %t4813
  %r4828 = load i64, ptr %t4826
  %r4829 = icmp sgt i64 %r4827, %r4828
  %r4830 = zext i1 %r4829 to i64
  store i64 %r4830, ptr %t4831
  %r4832 = load i64, ptr %t4831
  %r4833 = icmp ne i64 %r4832, 0
  store i64 zeroinitializer, ptr %t4834
  br i1 %r4833, label %L4835, label %L4837
L4835:
  %r4838 = call i64 @rt_sv_fail()
  store i64 %r4838, ptr %t4839
  store i64 0, ptr %t4834
  br label %L4837
L4837:
  %r4840 = load i64, ptr %t4811
  store i64 %r4840, ptr %t4841
  %r4842 = load i64, ptr %t4761
  store i64 %r4842, ptr %t4843
  %r4844 = load i64, ptr %t4841
  %r4845 = load i64, ptr %t4843
  %r4846 = call i64 @rt_add(i64 %r4844, i64 %r4845)
  store i64 %r4846, ptr %t4847
  %r4848 = load i64, ptr %t4847
  store i64 %r4848, ptr %t4849
  %r4850 = load i64, ptr %t4811
  store i64 %r4850, ptr %t4851
  store i64 0, ptr %t4852
  %r4853 = load i64, ptr %t4851
  %r4854 = load i64, ptr %t4852
  %r4855 = icmp eq i64 %r4853, %r4854
  %r4856 = zext i1 %r4855 to i64
  store i64 %r4856, ptr %t4857
  %r4858 = load i64, ptr %t4857
  store i64 %r4858, ptr %t4859
  %r4860 = load i64, ptr %t4859
  %r4861 = icmp ne i64 %r4860, 0
  br i1 %r4861, label %L4862, label %L4863
L4862:
  %r4864 = load i64, ptr %t4804
  store i64 %r4864, ptr %t4865
  %r4866 = load i64, ptr %t4865
  store i64 1, ptr %t4867
  %r4868 = load i64, ptr %t4867
  %r4869 = call i64 @rt_at(i64 %r4866,i64 %r4868)
  store i64 %r4869, ptr %t4870
  %r4871 = load i64, ptr %t4870
  %r4872 = call i64 @rt_peek(i64 %r4871)
  store i64 %r4872, ptr %t4873
  store i64 0, ptr %t4874
  %r4875 = load i64, ptr %t4873
  %r4876 = load i64, ptr %t4874
  %r4877 = icmp eq i64 %r4875, %r4876
  %r4878 = zext i1 %r4877 to i64
  store i64 %r4878, ptr %t4879
  %r4880 = load i64, ptr %t4879
  store i64 %r4880, ptr %t4859
  br label %L4863
L4863:
  %r4881 = load i64, ptr %t4859
  store i64 %r4881, ptr %t4882
  %r4883 = load i64, ptr %t4882
  %r4884 = icmp ne i64 %r4883, 0
  br i1 %r4884, label %L4885, label %L4886
L4885:
  %r4887 = load i64, ptr %t4761
  store i64 %r4887, ptr %t4888
  store i64 256, ptr %t4889
  %r4890 = load i64, ptr %t4888
  %r4891 = load i64, ptr %t4889
  %r4892 = icmp sge i64 %r4890, %r4891
  %r4893 = zext i1 %r4892 to i64
  store i64 %r4893, ptr %t4894
  %r4895 = load i64, ptr %t4894
  store i64 %r4895, ptr %t4882
  br label %L4886
L4886:
  %r4896 = load i64, ptr %t4882
  store i64 %r4896, ptr %t4897
  %r4898 = load i64, ptr %t4897
  %r4899 = icmp ne i64 %r4898, 0
  br i1 %r4899, label %L4900, label %L4901
L4900:
  %r4902 = load i64, ptr %t4761
  store i64 %r4902, ptr %t4903
  store i64 4096, ptr %t4904
  %r4905 = load i64, ptr %t4903
  %r4906 = load i64, ptr %t4904
  %r4907 = icmp sle i64 %r4905, %r4906
  %r4908 = zext i1 %r4907 to i64
  store i64 %r4908, ptr %t4909
  %r4910 = load i64, ptr %t4909
  store i64 %r4910, ptr %t4897
  br label %L4901
L4901:
  %r4911 = load i64, ptr %t4897
  %r4912 = icmp ne i64 %r4911, 0
  store i64 zeroinitializer, ptr %t4913
  br i1 %r4912, label %L4914, label %L4916
L4914:
  %r4917 = load i64, ptr %t4804
  store i64 %r4917, ptr %t4918
  %r4919 = load i64, ptr %t4918
  store i64 1, ptr %t4920
  %r4921 = load i64, ptr %t4920
  %r4922 = call i64 @rt_at(i64 %r4919,i64 %r4921)
  store i64 %r4922, ptr %t4923
  %r4924 = load i64, ptr %t4923
  store i64 -2, ptr %t4925
  %r4926 = load i64, ptr %t4925
  %r4927 = call i64 @rt_poke(i64 %r4924,i64 %r4926)
  store i64 %r4927, ptr %t4928
  %r4929 = load i64, ptr %t4804
  store i64 %r4929, ptr %t4930
  %r4931 = load i64, ptr %t4930
  store i64 2, ptr %t4932
  %r4933 = load i64, ptr %t4932
  %r4934 = call i64 @rt_at(i64 %r4931,i64 %r4933)
  store i64 %r4934, ptr %t4935
  %r4936 = load i64, ptr %t4935
  %r4937 = load i64, ptr %t4759
  store i64 %r4937, ptr %t4938
  %r4939 = load i64, ptr %t4938
  %r4940 = call i64 @rt_poke(i64 %r4936,i64 %r4939)
  store i64 %r4940, ptr %t4941
  %r4942 = load i64, ptr %t4804
  store i64 %r4942, ptr %t4943
  %r4944 = load i64, ptr %t4943
  store i64 3, ptr %t4945
  %r4946 = load i64, ptr %t4945
  %r4947 = call i64 @rt_at(i64 %r4944,i64 %r4946)
  store i64 %r4947, ptr %t4948
  %r4949 = load i64, ptr %t4948
  %r4950 = load i64, ptr %t4760
  store i64 %r4950, ptr %t4951
  %r4952 = load i64, ptr %t4951
  %r4953 = call i64 @rt_poke(i64 %r4949,i64 %r4952)
  store i64 %r4953, ptr %t4954
  %r4955 = load i64, ptr %t4804
  store i64 %r4955, ptr %t4956
  %r4957 = load i64, ptr %t4956
  %r4958 = load i64, ptr %t4761
  store i64 %r4958, ptr %t4959
  %r4960 = load i64, ptr %t4959
  %r4961 = call i64 @rt_poke(i64 %r4957,i64 %r4960)
  store i64 %r4961, ptr %t4962
  store i64 0, ptr %t4963
  %r4964 = load i64, ptr %t4963
  ret i64 %r4964
L4965:
  store i64 0, ptr %t4913
  br label %L4916
L4916:
  %r4966 = load i64, ptr %t4804
  store i64 %r4966, ptr %t4967
  %r4968 = load i64, ptr %t4967
  %r4969 = load i64, ptr %t4849
  store i64 %r4969, ptr %t4970
  %r4971 = load i64, ptr %t4970
  %r4972 = call i64 @rt_vec_room(i64 %r4968,i64 %r4971)
  store i64 %r4972, ptr %t4973
  %r4974 = load i64, ptr %t4804
  store i64 %r4974, ptr %t4975
  %r4976 = load i64, ptr %t4975
  store i64 3, ptr %t4977
  %r4978 = load i64, ptr %t4977
  %r4979 = call i64 @rt_at(i64 %r4976,i64 %r4978)
  store i64 %r4979, ptr %t4980
  %r4981 = load i64, ptr %t4980
  %r4982 = load i64, ptr %t4760
  store i64 %r4982, ptr %t4983
  %r4984 = load i64, ptr %t4983
  %r4985 = call i64 @rt_poke(i64 %r4981,i64 %r4984)
  store i64 %r4985, ptr %t4986
  %r4987 = load i64, ptr %t4804
  store i64 %r4987, ptr %t4988
  %r4989 = load i64, ptr %t4988
  store i64 2, ptr %t4990
  %r4991 = load i64, ptr %t4990
  %r4992 = call i64 @rt_at(i64 %r4989,i64 %r4991)
  store i64 %r4992, ptr %t4993
  %r4994 = load i64, ptr %t4993
  %r4995 = call i64 @rt_peek(i64 %r4994)
  store i64 %r4995, ptr %t4996
  %r4997 = load i64, ptr %t4996
  %r4998 = load i64, ptr %t4811
  store i64 %r4998, ptr %t4999
  %r5000 = load i64, ptr %t4999
  %r5001 = call i64 @rt_at(i64 %r4997,i64 %r5000)
  store i64 %r5001, ptr %t5002
  %r5003 = load i64, ptr %t5002
  store i64 %r5003, ptr %t5004
  %r5005 = load i64, ptr %t5004
  store i64 %r5005, ptr %t5006
  %r5007 = load i64, ptr %t5006
  %r5008 = load i64, ptr %t4759
  store i64 %r5008, ptr %t5009
  %r5010 = load i64, ptr %t5009
  %r5011 = call i64 @rt_poke(i64 %r5007,i64 %r5010)
  store i64 %r5011, ptr %t5012
  store i64 1, ptr %t5013
  %r5014 = load i64, ptr %t5013
  store i64 %r5014, ptr %t5015
  br label %L5016
L5016:
  %r5019 = load i64, ptr %t5015
  store i64 %r5019, ptr %t5020
  %r5021 = load i64, ptr %t4761
  store i64 %r5021, ptr %t5022
  %r5023 = load i64, ptr %t5020
  %r5024 = load i64, ptr %t5022
  %r5025 = icmp slt i64 %r5023, %r5024
  %r5026 = zext i1 %r5025 to i64
  store i64 %r5026, ptr %t5027
  %r5028 = load i64, ptr %t5027
  %r5029 = icmp ne i64 %r5028, 0
  br i1 %r5029, label %L5017, label %L5018
L5017:
  %r5030 = load i64, ptr %t5015
  store i64 %r5030, ptr %t5031
  %r5032 = load i64, ptr %t5031
  store i64 %r5032, ptr %t5033
  %r5034 = load i64, ptr %t5033
  store i64 %r5034, ptr %t5035
  %r5036 = load i64, ptr %t4761
  store i64 %r5036, ptr %t5037
  %r5038 = load i64, ptr %t5015
  store i64 %r5038, ptr %t5039
  %r5040 = load i64, ptr %t5037
  %r5041 = load i64, ptr %t5039
  %r5042 = call i64 @rt_sub(i64 %r5040, i64 %r5041)
  store i64 %r5042, ptr %t5043
  %r5044 = load i64, ptr %t5035
  %r5045 = load i64, ptr %t5043
  %r5046 = icmp sgt i64 %r5044, %r5045
  %r5047 = zext i1 %r5046 to i64
  store i64 %r5047, ptr %t5048
  %r5049 = load i64, ptr %t5048
  %r5050 = icmp ne i64 %r5049, 0
  store i64 zeroinitializer, ptr %t5051
  br i1 %r5050, label %L5052, label %L5054
L5052:
  %r5055 = load i64, ptr %t4761
  store i64 %r5055, ptr %t5056
  %r5057 = load i64, ptr %t5015
  store i64 %r5057, ptr %t5058
  %r5059 = load i64, ptr %t5056
  %r5060 = load i64, ptr %t5058
  %r5061 = call i64 @rt_sub(i64 %r5059, i64 %r5060)
  store i64 %r5061, ptr %t5062
  %r5063 = load i64, ptr %t5062
  store i64 %r5063, ptr %t5033
  store i64 0, ptr %t5051
  br label %L5054
L5054:
  %r5064 = load i64, ptr %t5004
  store i64 %r5064, ptr %t5065
  %r5066 = load i64, ptr %t5065
  %r5067 = load i64, ptr %t5015
  store i64 %r5067, ptr %t5068
  %r5069 = load i64, ptr %t5068
  %r5070 = call i64 @rt_at(i64 %r5066,i64 %r5069)
  store i64 %r5070, ptr %t5071
  %r5072 = load i64, ptr %t5071
  %r5073 = load i64, ptr %t5004
  store i64 %r5073, ptr %t5074
  %r5075 = load i64, ptr %t5074
  %r5076 = load i64, ptr %t5033
  store i64 %r5076, ptr %t5077
  store i64 8, ptr %t5078
  %r5079 = load i64, ptr %t5077
  %r5080 = load i64, ptr %t5078
  %r5081 = call i64 @rt_mul(i64 %r5079, i64 %r5080)
  store i64 %r5081, ptr %t5082
  %r5083 = load i64, ptr %t5082
  %r5084 = load i64, ptr %t5071
  %r5085 = load i64, ptr %t5074
  %r5086 = load i64, ptr %t5082
  %r5087 = call i64 @memcpy(i64 %r5084, i64 %r5085, i64 %r5086)
  store i64 %r5087, ptr %t5088
  %r5089 = load i64, ptr %t5033
  store i64 %r5089, ptr %t5090
  %r5091 = load i64, ptr %t5015
  %r5092 = load i64, ptr %t5090
  %r5093 = call i64 @rt_add(i64 %r5091, i64 %r5092)
  store i64 %r5093, ptr %t5094
  %r5095 = load i64, ptr %t5094
  store i64 %r5095, ptr %t5015
  br label %L5016
L5018:
  %r5096 = load i64, ptr %t4804
  store i64 %r5096, ptr %t5097
  %r5098 = load i64, ptr %t5097
  %r5099 = load i64, ptr %t4849
  store i64 %r5099, ptr %t5100
  %r5101 = load i64, ptr %t5100
  %r5102 = call i64 @rt_poke(i64 %r5098,i64 %r5101)
  store i64 %r5102, ptr %t5103
  store i64 0, ptr %t5104
  %r5105 = load i64, ptr %t5104
  ret i64 %r5105
L5106:
  store i64 0, ptr %t4794
  br label %L4797
L4797:
  %r5107 = load i64, ptr %t4758
  store i64 %r5107, ptr %t5108
  %r5109 = load i64, ptr %t5108
  %r5110 = load i64, ptr %t4759
  store i64 %r5110, ptr %t5111
  %r5112 = load i64, ptr %t5111
  %r5113 = load i64, ptr %t4760
  store i64 %r5113, ptr %t5114
  %r5115 = load i64, ptr %t5114
  %r5116 = call i64 @rt_vec_pushk(i64 %r5109,i64 %r5112,i64 %r5115)
  store i64 %r5116, ptr %t5117
  store i64 1, ptr %t5118
  %r5119 = load i64, ptr %t5118
  store i64 %r5119, ptr %t5120
  br label %L5121
L5121:
  %r5124 = load i64, ptr %t5120
  store i64 %r5124, ptr %t5125
  %r5126 = load i64, ptr %t4761
  store i64 %r5126, ptr %t5127
  %r5128 = load i64, ptr %t5125
  %r5129 = load i64, ptr %t5127
  %r5130 = icmp slt i64 %r5128, %r5129
  %r5131 = zext i1 %r5130 to i64
  store i64 %r5131, ptr %t5132
  %r5133 = load i64, ptr %t5132
  %r5134 = icmp ne i64 %r5133, 0
  br i1 %r5134, label %L5122, label %L5123
L5122:
  %r5135 = load i64, ptr %t4758
  store i64 %r5135, ptr %t5136
  %r5137 = load i64, ptr %t5136
  %r5138 = load i64, ptr %t4760
  store i64 %r5138, ptr %t5139
  %r5140 = load i64, ptr %t5139
  %r5141 = load i64, ptr %t4759
  store i64 %r5141, ptr %t5142
  %r5143 = load i64, ptr %t5142
  %r5144 = call i64 @rt_vec_copy_elem(i64 %r5140,i64 %r5143)
  store i64 %r5144, ptr %t5145
  %r5146 = load i64, ptr %t5145
  %r5147 = call i64 @rt_vec_push(i64 %r5137,i64 %r5146)
  store i64 %r5147, ptr %t5148
  store i64 1, ptr %t5149
  %r5150 = load i64, ptr %t5120
  %r5151 = load i64, ptr %t5149
  %r5152 = call i64 @rt_add(i64 %r5150, i64 %r5151)
  store i64 %r5152, ptr %t5153
  %r5154 = load i64, ptr %t5153
  store i64 %r5154, ptr %t5120
  br label %L5121
L5123:
  store i64 0, ptr %t5155
  %r5156 = load i64, ptr %t5155
  ret i64 %r5156
}
define i64 @rt_vec_equal(i64 %a172,i64 %a173) {
entry:
  %t5157 = alloca i64
  %t5158 = alloca i64
  %t5160 = alloca i64
  %t5163 = alloca i64
  %t5165 = alloca i64
  %t5167 = alloca i64
  %t5170 = alloca i64
  %t5172 = alloca i64
  %t5174 = alloca i64
  %t5177 = alloca i64
  %t5179 = alloca i64
  %t5181 = alloca i64
  %t5183 = alloca i64
  %t5186 = alloca i64
  %t5191 = alloca i64
  %t5198 = alloca i64
  %t5194 = alloca i64
  %t5202 = alloca i64
  %t5203 = alloca i64
  %t5208 = alloca i64
  %t5215 = alloca i64
  %t5211 = alloca i64
  %t5219 = alloca i64
  %t5221 = alloca i64
  %t5224 = alloca i64
  %t5227 = alloca i64
  %t5229 = alloca i64
  %t5231 = alloca i64
  %t5233 = alloca i64
  %t5236 = alloca i64
  %t5239 = alloca i64
  %t5241 = alloca i64
  %t5243 = alloca i64
  %t5245 = alloca i64
  %t5248 = alloca i64
  %t5251 = alloca i64
  %t5253 = alloca i64
  %t5255 = alloca i64
  %t5258 = alloca i64
  %t5266 = alloca i64
  %t5268 = alloca i64
  %t5271 = alloca i64
  %t5274 = alloca i64
  %t5275 = alloca i64
  %t5280 = alloca i64
  %t5282 = alloca i64
  %t5284 = alloca i64
  %t5286 = alloca i64
  %t5289 = alloca i64
  %t5292 = alloca i64
  %t5293 = alloca i64
  %t5298 = alloca i64
  %t5300 = alloca i64
  %t5302 = alloca i64
  %t5310 = alloca i64
  %t5318 = alloca i64
  %t5320 = alloca i64
  %t5325 = alloca i64
  %t5332 = alloca i64
  %t5334 = alloca i64
  %t5328 = alloca i64
  %t5313 = alloca i64
  %t5339 = alloca i64
  %t5342 = alloca i64
  %t5345 = alloca i64
  %t5351 = alloca i64
  %t5305 = alloca i64
  %t5355 = alloca i64
  %t5363 = alloca i64
  %t5366 = alloca i64
  %t5369 = alloca i64
  %t5375 = alloca i64
  %t5358 = alloca i64
  %t5379 = alloca i64
  %t5382 = alloca i64
  %t5385 = alloca i64
  %t5386 = alloca i64
  %t5390 = alloca i64
  %t5397 = alloca i64
  %t5398 = alloca i64
  %t5403 = alloca i64
  %t5410 = alloca i64
  %t5406 = alloca i64
  %t5413 = alloca i64
  %t5261 = alloca i64
  %t5416 = alloca i64
  %t5418 = alloca i64
  %t5423 = alloca i64
  %t5425 = alloca i64
  %t5430 = alloca i64
  %t5434 = alloca i64
  %t5437 = alloca i64
  %t5440 = alloca i64
  %t5443 = alloca i64
  %t5445 = alloca i64
  %t5447 = alloca i64
  %t5450 = alloca i64
  %t5453 = alloca i64
  %t5456 = alloca i64
  %t5458 = alloca i64
  %t5460 = alloca i64
  %t5461 = alloca i64
  %t5466 = alloca i64
  %t5474 = alloca i64
  %t5477 = alloca i64
  %t5480 = alloca i64
  %t5481 = alloca i64
  %t5486 = alloca i64
  %t5493 = alloca i64
  %t5489 = alloca i64
  %t5498 = alloca i64
  %t5500 = alloca i64
  %t5505 = alloca i64
  %t5512 = alloca i64
  %t5508 = alloca i64
  %t5469 = alloca i64
  %t5516 = alloca i64
  %t5520 = alloca i64
  %t5522 = alloca i64
  store i64 %a172, ptr %t5157
  store i64 %a173, ptr %t5158
  %r5159 = load i64, ptr %t5157
  store i64 %r5159, ptr %t5160
  %r5161 = load i64, ptr %t5160
  %r5162 = call i64 @rt_vec_obj(i64 %r5161)
  store i64 %r5162, ptr %t5163
  %r5164 = load i64, ptr %t5163
  store i64 %r5164, ptr %t5165
  %r5166 = load i64, ptr %t5158
  store i64 %r5166, ptr %t5167
  %r5168 = load i64, ptr %t5167
  %r5169 = call i64 @rt_vec_obj(i64 %r5168)
  store i64 %r5169, ptr %t5170
  %r5171 = load i64, ptr %t5170
  store i64 %r5171, ptr %t5172
  %r5173 = load i64, ptr %t5165
  store i64 %r5173, ptr %t5174
  %r5175 = load i64, ptr %t5174
  %r5176 = call i64 @rt_peek(i64 %r5175)
  store i64 %r5176, ptr %t5177
  %r5178 = load i64, ptr %t5177
  store i64 %r5178, ptr %t5179
  %r5180 = load i64, ptr %t5179
  store i64 %r5180, ptr %t5181
  %r5182 = load i64, ptr %t5172
  store i64 %r5182, ptr %t5183
  %r5184 = load i64, ptr %t5183
  %r5185 = call i64 @rt_peek(i64 %r5184)
  store i64 %r5185, ptr %t5186
  %r5187 = load i64, ptr %t5181
  %r5188 = load i64, ptr %t5186
  %r5189 = icmp ne i64 %r5187, %r5188
  %r5190 = zext i1 %r5189 to i64
  store i64 %r5190, ptr %t5191
  %r5192 = load i64, ptr %t5191
  %r5193 = icmp ne i64 %r5192, 0
  store i64 zeroinitializer, ptr %t5194
  br i1 %r5193, label %L5195, label %L5197
L5195:
  store i64 0, ptr %t5198
  %r5199 = load i64, ptr %t5198
  ret i64 %r5199
L5200:
  store i64 0, ptr %t5194
  br label %L5197
L5197:
  %r5201 = load i64, ptr %t5179
  store i64 %r5201, ptr %t5202
  store i64 0, ptr %t5203
  %r5204 = load i64, ptr %t5202
  %r5205 = load i64, ptr %t5203
  %r5206 = icmp eq i64 %r5204, %r5205
  %r5207 = zext i1 %r5206 to i64
  store i64 %r5207, ptr %t5208
  %r5209 = load i64, ptr %t5208
  %r5210 = icmp ne i64 %r5209, 0
  store i64 zeroinitializer, ptr %t5211
  br i1 %r5210, label %L5212, label %L5214
L5212:
  store i64 1, ptr %t5215
  %r5216 = load i64, ptr %t5215
  ret i64 %r5216
L5217:
  store i64 0, ptr %t5211
  br label %L5214
L5214:
  %r5218 = load i64, ptr %t5165
  store i64 %r5218, ptr %t5219
  %r5220 = load i64, ptr %t5219
  store i64 3, ptr %t5221
  %r5222 = load i64, ptr %t5221
  %r5223 = call i64 @rt_at(i64 %r5220,i64 %r5222)
  store i64 %r5223, ptr %t5224
  %r5225 = load i64, ptr %t5224
  %r5226 = call i64 @rt_peek(i64 %r5225)
  store i64 %r5226, ptr %t5227
  %r5228 = load i64, ptr %t5227
  store i64 %r5228, ptr %t5229
  %r5230 = load i64, ptr %t5165
  store i64 %r5230, ptr %t5231
  %r5232 = load i64, ptr %t5231
  store i64 2, ptr %t5233
  %r5234 = load i64, ptr %t5233
  %r5235 = call i64 @rt_at(i64 %r5232,i64 %r5234)
  store i64 %r5235, ptr %t5236
  %r5237 = load i64, ptr %t5236
  %r5238 = call i64 @rt_peek(i64 %r5237)
  store i64 %r5238, ptr %t5239
  %r5240 = load i64, ptr %t5239
  store i64 %r5240, ptr %t5241
  %r5242 = load i64, ptr %t5172
  store i64 %r5242, ptr %t5243
  %r5244 = load i64, ptr %t5243
  store i64 2, ptr %t5245
  %r5246 = load i64, ptr %t5245
  %r5247 = call i64 @rt_at(i64 %r5244,i64 %r5246)
  store i64 %r5247, ptr %t5248
  %r5249 = load i64, ptr %t5248
  %r5250 = call i64 @rt_peek(i64 %r5249)
  store i64 %r5250, ptr %t5251
  %r5252 = load i64, ptr %t5251
  store i64 %r5252, ptr %t5253
  %r5254 = load i64, ptr %t5229
  store i64 %r5254, ptr %t5255
  %r5256 = load i64, ptr %t5255
  %r5257 = call i64 @rt_plain(i64 %r5256)
  store i64 %r5257, ptr %t5258
  %r5259 = load i64, ptr %t5258
  %r5260 = icmp ne i64 %r5259, 0
  store i64 zeroinitializer, ptr %t5261
  br i1 %r5260, label %L5262, label %L5264
L5262:
  %r5265 = load i64, ptr %t5165
  store i64 %r5265, ptr %t5266
  %r5267 = load i64, ptr %t5266
  store i64 1, ptr %t5268
  %r5269 = load i64, ptr %t5268
  %r5270 = call i64 @rt_at(i64 %r5267,i64 %r5269)
  store i64 %r5270, ptr %t5271
  %r5272 = load i64, ptr %t5271
  %r5273 = call i64 @rt_peek(i64 %r5272)
  store i64 %r5273, ptr %t5274
  store i64 -2, ptr %t5275
  %r5276 = load i64, ptr %t5274
  %r5277 = load i64, ptr %t5275
  %r5278 = icmp eq i64 %r5276, %r5277
  %r5279 = zext i1 %r5278 to i64
  store i64 %r5279, ptr %t5280
  %r5281 = load i64, ptr %t5280
  store i64 %r5281, ptr %t5282
  %r5283 = load i64, ptr %t5172
  store i64 %r5283, ptr %t5284
  %r5285 = load i64, ptr %t5284
  store i64 1, ptr %t5286
  %r5287 = load i64, ptr %t5286
  %r5288 = call i64 @rt_at(i64 %r5285,i64 %r5287)
  store i64 %r5288, ptr %t5289
  %r5290 = load i64, ptr %t5289
  %r5291 = call i64 @rt_peek(i64 %r5290)
  store i64 %r5291, ptr %t5292
  store i64 -2, ptr %t5293
  %r5294 = load i64, ptr %t5292
  %r5295 = load i64, ptr %t5293
  %r5296 = icmp eq i64 %r5294, %r5295
  %r5297 = zext i1 %r5296 to i64
  store i64 %r5297, ptr %t5298
  %r5299 = load i64, ptr %t5298
  store i64 %r5299, ptr %t5300
  %r5301 = load i64, ptr %t5282
  store i64 %r5301, ptr %t5302
  %r5303 = load i64, ptr %t5302
  %r5304 = icmp ne i64 %r5303, 0
  store i64 zeroinitializer, ptr %t5305
  br i1 %r5304, label %L5306, label %L5308
L5306:
  %r5309 = load i64, ptr %t5300
  store i64 %r5309, ptr %t5310
  %r5311 = load i64, ptr %t5310
  %r5312 = icmp ne i64 %r5311, 0
  store i64 zeroinitializer, ptr %t5313
  br i1 %r5312, label %L5314, label %L5316
L5314:
  %r5317 = load i64, ptr %t5241
  store i64 %r5317, ptr %t5318
  %r5319 = load i64, ptr %t5253
  store i64 %r5319, ptr %t5320
  %r5321 = load i64, ptr %t5318
  %r5322 = load i64, ptr %t5320
  %r5323 = icmp eq i64 %r5321, %r5322
  %r5324 = zext i1 %r5323 to i64
  store i64 %r5324, ptr %t5325
  %r5326 = load i64, ptr %t5325
  %r5327 = icmp ne i64 %r5326, 0
  store i64 zeroinitializer, ptr %t5328
  br i1 %r5327, label %L5329, label %L5330
L5329:
  store i64 1, ptr %t5332
  %r5333 = load i64, ptr %t5332
  store i64 %r5333, ptr %t5328
  br label %L5331
L5330:
  store i64 0, ptr %t5334
  %r5335 = load i64, ptr %t5334
  store i64 %r5335, ptr %t5328
  br label %L5331
L5331:
  %r5336 = load i64, ptr %t5328
  ret i64 %r5336
L5337:
  store i64 0, ptr %t5313
  br label %L5316
L5316:
  %r5338 = load i64, ptr %t5253
  store i64 %r5338, ptr %t5339
  %r5340 = load i64, ptr %t5339
  %r5341 = load i64, ptr %t5241
  store i64 %r5341, ptr %t5342
  %r5343 = load i64, ptr %t5342
  %r5344 = load i64, ptr %t5179
  store i64 %r5344, ptr %t5345
  %r5346 = load i64, ptr %t5345
  %r5347 = load i64, ptr %t5339
  %r5348 = load i64, ptr %t5342
  %r5349 = load i64, ptr %t5345
  %r5350 = call i64 @tr_vec_all_equal(i64 %r5347, i64 %r5348, i64 %r5349)
  store i64 %r5350, ptr %t5351
  %r5352 = load i64, ptr %t5351
  ret i64 %r5352
L5353:
  store i64 0, ptr %t5305
  br label %L5308
L5308:
  %r5354 = load i64, ptr %t5300
  store i64 %r5354, ptr %t5355
  %r5356 = load i64, ptr %t5355
  %r5357 = icmp ne i64 %r5356, 0
  store i64 zeroinitializer, ptr %t5358
  br i1 %r5357, label %L5359, label %L5361
L5359:
  %r5362 = load i64, ptr %t5241
  store i64 %r5362, ptr %t5363
  %r5364 = load i64, ptr %t5363
  %r5365 = load i64, ptr %t5253
  store i64 %r5365, ptr %t5366
  %r5367 = load i64, ptr %t5366
  %r5368 = load i64, ptr %t5179
  store i64 %r5368, ptr %t5369
  %r5370 = load i64, ptr %t5369
  %r5371 = load i64, ptr %t5363
  %r5372 = load i64, ptr %t5366
  %r5373 = load i64, ptr %t5369
  %r5374 = call i64 @tr_vec_all_equal(i64 %r5371, i64 %r5372, i64 %r5373)
  store i64 %r5374, ptr %t5375
  %r5376 = load i64, ptr %t5375
  ret i64 %r5376
L5377:
  store i64 0, ptr %t5358
  br label %L5361
L5361:
  %r5378 = load i64, ptr %t5241
  store i64 %r5378, ptr %t5379
  %r5380 = load i64, ptr %t5379
  %r5381 = load i64, ptr %t5253
  store i64 %r5381, ptr %t5382
  %r5383 = load i64, ptr %t5382
  %r5384 = load i64, ptr %t5179
  store i64 %r5384, ptr %t5385
  store i64 8, ptr %t5386
  %r5387 = load i64, ptr %t5385
  %r5388 = load i64, ptr %t5386
  %r5389 = call i64 @rt_mul(i64 %r5387, i64 %r5388)
  store i64 %r5389, ptr %t5390
  %r5391 = load i64, ptr %t5390
  %r5392 = load i64, ptr %t5379
  %r5393 = load i64, ptr %t5382
  %r5394 = load i64, ptr %t5390
  %r5395 = call i32 @memcmp(i64 %r5392, i64 %r5393, i64 %r5394)
  %r5396 = sext i32 %r5395 to i64
  store i64 %r5396, ptr %t5397
  store i64 0, ptr %t5398
  %r5399 = load i64, ptr %t5397
  %r5400 = load i64, ptr %t5398
  %r5401 = icmp eq i64 %r5399, %r5400
  %r5402 = zext i1 %r5401 to i64
  store i64 %r5402, ptr %t5403
  %r5404 = load i64, ptr %t5403
  %r5405 = icmp ne i64 %r5404, 0
  store i64 zeroinitializer, ptr %t5406
  br i1 %r5405, label %L5407, label %L5409
L5407:
  store i64 1, ptr %t5410
  %r5411 = load i64, ptr %t5410
  ret i64 %r5411
L5412:
  store i64 0, ptr %t5406
  br label %L5409
L5409:
  store i64 0, ptr %t5413
  %r5414 = load i64, ptr %t5413
  ret i64 %r5414
L5415:
  store i64 0, ptr %t5261
  br label %L5264
L5264:
  store i64 0, ptr %t5416
  %r5417 = load i64, ptr %t5416
  store i64 %r5417, ptr %t5418
  br label %L5419
L5419:
  %r5422 = load i64, ptr %t5418
  store i64 %r5422, ptr %t5423
  %r5424 = load i64, ptr %t5179
  store i64 %r5424, ptr %t5425
  %r5426 = load i64, ptr %t5423
  %r5427 = load i64, ptr %t5425
  %r5428 = icmp slt i64 %r5426, %r5427
  %r5429 = zext i1 %r5428 to i64
  store i64 %r5429, ptr %t5430
  %r5431 = load i64, ptr %t5430
  %r5432 = icmp ne i64 %r5431, 0
  br i1 %r5432, label %L5420, label %L5421
L5420:
  %r5433 = load i64, ptr %t5241
  store i64 %r5433, ptr %t5434
  %r5435 = load i64, ptr %t5434
  %r5436 = load i64, ptr %t5418
  store i64 %r5436, ptr %t5437
  %r5438 = load i64, ptr %t5437
  %r5439 = call i64 @rt_at(i64 %r5435,i64 %r5438)
  store i64 %r5439, ptr %t5440
  %r5441 = load i64, ptr %t5440
  %r5442 = call i64 @rt_peek(i64 %r5441)
  store i64 %r5442, ptr %t5443
  %r5444 = load i64, ptr %t5443
  store i64 %r5444, ptr %t5445
  %r5446 = load i64, ptr %t5253
  store i64 %r5446, ptr %t5447
  %r5448 = load i64, ptr %t5447
  %r5449 = load i64, ptr %t5418
  store i64 %r5449, ptr %t5450
  %r5451 = load i64, ptr %t5450
  %r5452 = call i64 @rt_at(i64 %r5448,i64 %r5451)
  store i64 %r5452, ptr %t5453
  %r5454 = load i64, ptr %t5453
  %r5455 = call i64 @rt_peek(i64 %r5454)
  store i64 %r5455, ptr %t5456
  %r5457 = load i64, ptr %t5456
  store i64 %r5457, ptr %t5458
  %r5459 = load i64, ptr %t5229
  store i64 %r5459, ptr %t5460
  store i64 1000000, ptr %t5461
  %r5462 = load i64, ptr %t5460
  %r5463 = load i64, ptr %t5461
  %r5464 = icmp sge i64 %r5462, %r5463
  %r5465 = zext i1 %r5464 to i64
  store i64 %r5465, ptr %t5466
  %r5467 = load i64, ptr %t5466
  %r5468 = icmp ne i64 %r5467, 0
  store i64 zeroinitializer, ptr %t5469
  br i1 %r5468, label %L5470, label %L5471
L5470:
  %r5473 = load i64, ptr %t5445
  store i64 %r5473, ptr %t5474
  %r5475 = load i64, ptr %t5474
  %r5476 = load i64, ptr %t5458
  store i64 %r5476, ptr %t5477
  %r5478 = load i64, ptr %t5477
  %r5479 = call i64 @rt_vec_equal(i64 %r5475,i64 %r5478)
  store i64 %r5479, ptr %t5480
  store i64 0, ptr %t5481
  %r5482 = load i64, ptr %t5480
  %r5483 = load i64, ptr %t5481
  %r5484 = icmp eq i64 %r5482, %r5483
  %r5485 = zext i1 %r5484 to i64
  store i64 %r5485, ptr %t5486
  %r5487 = load i64, ptr %t5486
  %r5488 = icmp ne i64 %r5487, 0
  store i64 zeroinitializer, ptr %t5489
  br i1 %r5488, label %L5490, label %L5492
L5490:
  store i64 0, ptr %t5493
  %r5494 = load i64, ptr %t5493
  ret i64 %r5494
L5495:
  store i64 0, ptr %t5489
  br label %L5492
L5492:
  %r5496 = load i64, ptr %t5489
  store i64 %r5496, ptr %t5469
  br label %L5472
L5471:
  %r5497 = load i64, ptr %t5445
  store i64 %r5497, ptr %t5498
  %r5499 = load i64, ptr %t5458
  store i64 %r5499, ptr %t5500
  %r5501 = load i64, ptr %t5498
  %r5502 = load i64, ptr %t5500
  %r5503 = icmp ne i64 %r5501, %r5502
  %r5504 = zext i1 %r5503 to i64
  store i64 %r5504, ptr %t5505
  %r5506 = load i64, ptr %t5505
  %r5507 = icmp ne i64 %r5506, 0
  store i64 zeroinitializer, ptr %t5508
  br i1 %r5507, label %L5509, label %L5511
L5509:
  store i64 0, ptr %t5512
  %r5513 = load i64, ptr %t5512
  ret i64 %r5513
L5514:
  store i64 0, ptr %t5508
  br label %L5511
L5511:
  %r5515 = load i64, ptr %t5508
  store i64 %r5515, ptr %t5469
  br label %L5472
L5472:
  store i64 1, ptr %t5516
  %r5517 = load i64, ptr %t5418
  %r5518 = load i64, ptr %t5516
  %r5519 = call i64 @rt_add(i64 %r5517, i64 %r5518)
  store i64 %r5519, ptr %t5520
  %r5521 = load i64, ptr %t5520
  store i64 %r5521, ptr %t5418
  br label %L5419
L5421:
  store i64 1, ptr %t5522
  %r5523 = load i64, ptr %t5522
  ret i64 %r5523
}
define i64 @rt_vec_pop(i64 %a174) {
entry:
  %t5524 = alloca i64
  %t5526 = alloca i64
  %t5529 = alloca i64
  %t5531 = alloca i64
  %t5533 = alloca i64
  %t5536 = alloca i64
  %t5538 = alloca i64
  %t5540 = alloca i64
  %t5541 = alloca i64
  %t5546 = alloca i64
  %t5554 = alloca i64
  %t5556 = alloca i64
  %t5558 = alloca i64
  %t5549 = alloca i64
  %t5560 = alloca i64
  %t5563 = alloca i64
  %t5564 = alloca i64
  %t5568 = alloca i64
  %t5571 = alloca i64
  %t5573 = alloca i64
  %t5575 = alloca i64
  %t5578 = alloca i64
  %t5581 = alloca i64
  %t5582 = alloca i64
  %t5587 = alloca i64
  %t5595 = alloca i64
  %t5597 = alloca i64
  %t5600 = alloca i64
  %t5603 = alloca i64
  %t5605 = alloca i64
  %t5607 = alloca i64
  %t5608 = alloca i64
  %t5613 = alloca i64
  %t5621 = alloca i64
  %t5623 = alloca i64
  %t5626 = alloca i64
  %t5628 = alloca i64
  %t5631 = alloca i64
  %t5633 = alloca i64
  %t5635 = alloca i64
  %t5638 = alloca i64
  %t5640 = alloca i64
  %t5643 = alloca i64
  %t5616 = alloca i64
  %t5645 = alloca i64
  %t5590 = alloca i64
  %t5649 = alloca i64
  %t5651 = alloca i64
  %t5654 = alloca i64
  %t5657 = alloca i64
  %t5660 = alloca i64
  %t5661 = alloca i64
  %t5665 = alloca i64
  %t5668 = alloca i64
  %t5671 = alloca i64
  store i64 %a174, ptr %t5524
  %r5525 = load i64, ptr %t5524
  store i64 %r5525, ptr %t5526
  %r5527 = load i64, ptr %t5526
  %r5528 = call i64 @rt_vec_obj(i64 %r5527)
  store i64 %r5528, ptr %t5529
  %r5530 = load i64, ptr %t5529
  store i64 %r5530, ptr %t5531
  %r5532 = load i64, ptr %t5531
  store i64 %r5532, ptr %t5533
  %r5534 = load i64, ptr %t5533
  %r5535 = call i64 @rt_peek(i64 %r5534)
  store i64 %r5535, ptr %t5536
  %r5537 = load i64, ptr %t5536
  store i64 %r5537, ptr %t5538
  %r5539 = load i64, ptr %t5538
  store i64 %r5539, ptr %t5540
  store i64 0, ptr %t5541
  %r5542 = load i64, ptr %t5540
  %r5543 = load i64, ptr %t5541
  %r5544 = icmp sle i64 %r5542, %r5543
  %r5545 = zext i1 %r5544 to i64
  store i64 %r5545, ptr %t5546
  %r5547 = load i64, ptr %t5546
  %r5548 = icmp ne i64 %r5547, 0
  store i64 zeroinitializer, ptr %t5549
  br i1 %r5548, label %L5550, label %L5552
L5550:
  %r5553 = call i64 @rt_m_prefix()
  store i64 %r5553, ptr %t5554
  %r5555 = call i64 @rt_m_pop()
  store i64 %r5555, ptr %t5556
  %r5557 = call i64 @rt_die()
  store i64 %r5557, ptr %t5558
  store i64 0, ptr %t5549
  br label %L5552
L5552:
  %r5559 = load i64, ptr %t5531
  store i64 %r5559, ptr %t5560
  %r5561 = load i64, ptr %t5560
  %r5562 = load i64, ptr %t5538
  store i64 %r5562, ptr %t5563
  store i64 1, ptr %t5564
  %r5565 = load i64, ptr %t5563
  %r5566 = load i64, ptr %t5564
  %r5567 = call i64 @rt_sub(i64 %r5565, i64 %r5566)
  store i64 %r5567, ptr %t5568
  %r5569 = load i64, ptr %t5568
  %r5570 = call i64 @rt_poke(i64 %r5561,i64 %r5569)
  store i64 %r5570, ptr %t5571
  %r5572 = load i64, ptr %t5531
  store i64 %r5572, ptr %t5573
  %r5574 = load i64, ptr %t5573
  store i64 1, ptr %t5575
  %r5576 = load i64, ptr %t5575
  %r5577 = call i64 @rt_at(i64 %r5574,i64 %r5576)
  store i64 %r5577, ptr %t5578
  %r5579 = load i64, ptr %t5578
  %r5580 = call i64 @rt_peek(i64 %r5579)
  store i64 %r5580, ptr %t5581
  store i64 -2, ptr %t5582
  %r5583 = load i64, ptr %t5581
  %r5584 = load i64, ptr %t5582
  %r5585 = icmp eq i64 %r5583, %r5584
  %r5586 = zext i1 %r5585 to i64
  store i64 %r5586, ptr %t5587
  %r5588 = load i64, ptr %t5587
  %r5589 = icmp ne i64 %r5588, 0
  store i64 zeroinitializer, ptr %t5590
  br i1 %r5589, label %L5591, label %L5593
L5591:
  %r5594 = load i64, ptr %t5531
  store i64 %r5594, ptr %t5595
  %r5596 = load i64, ptr %t5595
  store i64 2, ptr %t5597
  %r5598 = load i64, ptr %t5597
  %r5599 = call i64 @rt_at(i64 %r5596,i64 %r5598)
  store i64 %r5599, ptr %t5600
  %r5601 = load i64, ptr %t5600
  %r5602 = call i64 @rt_peek(i64 %r5601)
  store i64 %r5602, ptr %t5603
  %r5604 = load i64, ptr %t5603
  store i64 %r5604, ptr %t5605
  %r5606 = load i64, ptr %t5538
  store i64 %r5606, ptr %t5607
  store i64 1, ptr %t5608
  %r5609 = load i64, ptr %t5607
  %r5610 = load i64, ptr %t5608
  %r5611 = icmp eq i64 %r5609, %r5610
  %r5612 = zext i1 %r5611 to i64
  store i64 %r5612, ptr %t5613
  %r5614 = load i64, ptr %t5613
  %r5615 = icmp ne i64 %r5614, 0
  store i64 zeroinitializer, ptr %t5616
  br i1 %r5615, label %L5617, label %L5619
L5617:
  %r5620 = load i64, ptr %t5531
  store i64 %r5620, ptr %t5621
  %r5622 = load i64, ptr %t5621
  store i64 1, ptr %t5623
  %r5624 = load i64, ptr %t5623
  %r5625 = call i64 @rt_at(i64 %r5622,i64 %r5624)
  store i64 %r5625, ptr %t5626
  %r5627 = load i64, ptr %t5626
  store i64 0, ptr %t5628
  %r5629 = load i64, ptr %t5628
  %r5630 = call i64 @rt_poke(i64 %r5627,i64 %r5629)
  store i64 %r5630, ptr %t5631
  %r5632 = load i64, ptr %t5531
  store i64 %r5632, ptr %t5633
  %r5634 = load i64, ptr %t5633
  store i64 2, ptr %t5635
  %r5636 = load i64, ptr %t5635
  %r5637 = call i64 @rt_at(i64 %r5634,i64 %r5636)
  store i64 %r5637, ptr %t5638
  %r5639 = load i64, ptr %t5638
  store i64 0, ptr %t5640
  %r5641 = load i64, ptr %t5640
  %r5642 = call i64 @rt_poke(i64 %r5639,i64 %r5641)
  store i64 %r5642, ptr %t5643
  store i64 0, ptr %t5616
  br label %L5619
L5619:
  %r5644 = load i64, ptr %t5605
  store i64 %r5644, ptr %t5645
  %r5646 = load i64, ptr %t5645
  ret i64 %r5646
L5647:
  store i64 0, ptr %t5590
  br label %L5593
L5593:
  %r5648 = load i64, ptr %t5531
  store i64 %r5648, ptr %t5649
  %r5650 = load i64, ptr %t5649
  store i64 2, ptr %t5651
  %r5652 = load i64, ptr %t5651
  %r5653 = call i64 @rt_at(i64 %r5650,i64 %r5652)
  store i64 %r5653, ptr %t5654
  %r5655 = load i64, ptr %t5654
  %r5656 = call i64 @rt_peek(i64 %r5655)
  store i64 %r5656, ptr %t5657
  %r5658 = load i64, ptr %t5657
  %r5659 = load i64, ptr %t5538
  store i64 %r5659, ptr %t5660
  store i64 1, ptr %t5661
  %r5662 = load i64, ptr %t5660
  %r5663 = load i64, ptr %t5661
  %r5664 = call i64 @rt_sub(i64 %r5662, i64 %r5663)
  store i64 %r5664, ptr %t5665
  %r5666 = load i64, ptr %t5665
  %r5667 = call i64 @rt_at(i64 %r5658,i64 %r5666)
  store i64 %r5667, ptr %t5668
  %r5669 = load i64, ptr %t5668
  %r5670 = call i64 @rt_peek(i64 %r5669)
  store i64 %r5670, ptr %t5671
  %r5672 = load i64, ptr %t5671
  ret i64 %r5672
}
define i64 @rt_vec_slice(i64 %a175,i64 %a176,i64 %a177) {
entry:
  %t5673 = alloca i64
  %t5674 = alloca i64
  %t5675 = alloca i64
  %t5677 = alloca i64
  %t5680 = alloca i64
  %t5683 = alloca i64
  %t5685 = alloca i64
  %t5687 = alloca i64
  %t5688 = alloca i64
  %t5693 = alloca i64
  %t5695 = alloca i64
  %t5701 = alloca i64
  %t5703 = alloca i64
  %t5708 = alloca i64
  %t5711 = alloca i64
  %t5717 = alloca i64
  %t5719 = alloca i64
  %t5724 = alloca i64
  %t5733 = alloca i64
  %t5735 = alloca i64
  %t5737 = alloca i64
  %t5728 = alloca i64
  %t5739 = alloca i64
  %t5742 = alloca i64
  %t5744 = alloca i64
  %t5747 = alloca i64
  %t5750 = alloca i64
  %t5752 = alloca i64
  %t5754 = alloca i64
  %t5756 = alloca i64
  %t5758 = alloca i64
  %t5761 = alloca i64
  %t5763 = alloca i64
  %t5766 = alloca i64
  %t5769 = alloca i64
  %t5772 = alloca i64
  %t5774 = alloca i64
  %t5776 = alloca i64
  %t5781 = alloca i64
  %t5789 = alloca i64
  %t5791 = alloca i64
  %t5795 = alloca i64
  %t5797 = alloca i64
  %t5798 = alloca i64
  %t5802 = alloca i64
  %t5807 = alloca i64
  %t5815 = alloca i64
  %t5810 = alloca i64
  %t5817 = alloca i64
  %t5820 = alloca i64
  %t5822 = alloca i64
  %t5825 = alloca i64
  %t5828 = alloca i64
  %t5829 = alloca i64
  %t5834 = alloca i64
  %t5842 = alloca i64
  %t5845 = alloca i64
  %t5847 = alloca i64
  %t5850 = alloca i64
  %t5852 = alloca i64
  %t5855 = alloca i64
  %t5857 = alloca i64
  %t5860 = alloca i64
  %t5862 = alloca i64
  %t5865 = alloca i64
  %t5868 = alloca i64
  %t5871 = alloca i64
  %t5873 = alloca i64
  %t5876 = alloca i64
  %t5879 = alloca i64
  %t5882 = alloca i64
  %t5884 = alloca i64
  %t5887 = alloca i64
  %t5890 = alloca i64
  %t5892 = alloca i64
  %t5896 = alloca i64
  %t5899 = alloca i64
  %t5901 = alloca i64
  %t5837 = alloca i64
  %t5905 = alloca i64
  %t5907 = alloca i64
  %t5911 = alloca i64
  %t5912 = alloca i64
  %t5916 = alloca i64
  %t5920 = alloca i64
  %t5922 = alloca i64
  %t5924 = alloca i64
  %t5925 = alloca i64
  %t5930 = alloca i64
  %t5938 = alloca i64
  %t5933 = alloca i64
  %t5940 = alloca i64
  %t5943 = alloca i64
  %t5945 = alloca i64
  %t5948 = alloca i64
  %t5951 = alloca i64
  %t5954 = alloca i64
  %t5956 = alloca i64
  %t5959 = alloca i64
  %t5961 = alloca i64
  %t5964 = alloca i64
  %t5967 = alloca i64
  %t5969 = alloca i64
  %t5973 = alloca i64
  %t5976 = alloca i64
  %t5978 = alloca i64
  %t5980 = alloca i64
  %t5982 = alloca i64
  %t5985 = alloca i64
  %t5993 = alloca i64
  %t5996 = alloca i64
  %t5999 = alloca i64
  %t6001 = alloca i64
  %t6004 = alloca i64
  %t6007 = alloca i64
  %t6010 = alloca i64
  %t6013 = alloca i64
  %t6016 = alloca i64
  %t6018 = alloca i64
  %t6022 = alloca i64
  %t6023 = alloca i64
  %t6027 = alloca i64
  %t6033 = alloca i64
  %t6035 = alloca i64
  %t6038 = alloca i64
  %t6041 = alloca i64
  %t6043 = alloca i64
  %t6047 = alloca i64
  %t6050 = alloca i64
  %t6052 = alloca i64
  %t5988 = alloca i64
  %t6058 = alloca i64
  %t6060 = alloca i64
  %t6065 = alloca i64
  %t6069 = alloca i64
  %t6072 = alloca i64
  %t6075 = alloca i64
  %t6077 = alloca i64
  %t6080 = alloca i64
  %t6083 = alloca i64
  %t6086 = alloca i64
  %t6089 = alloca i64
  %t6092 = alloca i64
  %t6095 = alloca i64
  %t6097 = alloca i64
  %t6099 = alloca i64
  %t6102 = alloca i64
  %t6104 = alloca i64
  %t6108 = alloca i64
  %t6111 = alloca i64
  %t6114 = alloca i64
  %t6117 = alloca i64
  %t6119 = alloca i64
  %t6122 = alloca i64
  %t6125 = alloca i64
  %t6127 = alloca i64
  %t6131 = alloca i64
  %t6132 = alloca i64
  %t6136 = alloca i64
  %t6139 = alloca i64
  %t6140 = alloca i64
  %t6144 = alloca i64
  %t5784 = alloca i64
  %t6147 = alloca i64
  store i64 %a175, ptr %t5673
  store i64 %a176, ptr %t5674
  store i64 %a177, ptr %t5675
  %r5676 = load i64, ptr %t5673
  store i64 %r5676, ptr %t5677
  %r5678 = load i64, ptr %t5677
  %r5679 = call i64 @rt_vec_obj(i64 %r5678)
  store i64 %r5679, ptr %t5680
  %r5681 = load i64, ptr %t5680
  %r5682 = call i64 @rt_peek(i64 %r5681)
  store i64 %r5682, ptr %t5683
  %r5684 = load i64, ptr %t5683
  store i64 %r5684, ptr %t5685
  %r5686 = load i64, ptr %t5674
  store i64 %r5686, ptr %t5687
  store i64 0, ptr %t5688
  %r5689 = load i64, ptr %t5687
  %r5690 = load i64, ptr %t5688
  %r5691 = icmp slt i64 %r5689, %r5690
  %r5692 = zext i1 %r5691 to i64
  store i64 %r5692, ptr %t5693
  %r5694 = load i64, ptr %t5693
  store i64 %r5694, ptr %t5695
  %r5696 = load i64, ptr %t5695
  %r5697 = icmp ne i64 %r5696, 0
  br i1 %r5697, label %L5699, label %L5698
L5698:
  %r5700 = load i64, ptr %t5675
  store i64 %r5700, ptr %t5701
  %r5702 = load i64, ptr %t5674
  store i64 %r5702, ptr %t5703
  %r5704 = load i64, ptr %t5701
  %r5705 = load i64, ptr %t5703
  %r5706 = icmp slt i64 %r5704, %r5705
  %r5707 = zext i1 %r5706 to i64
  store i64 %r5707, ptr %t5708
  %r5709 = load i64, ptr %t5708
  store i64 %r5709, ptr %t5695
  br label %L5699
L5699:
  %r5710 = load i64, ptr %t5695
  store i64 %r5710, ptr %t5711
  %r5712 = load i64, ptr %t5711
  %r5713 = icmp ne i64 %r5712, 0
  br i1 %r5713, label %L5715, label %L5714
L5714:
  %r5716 = load i64, ptr %t5675
  store i64 %r5716, ptr %t5717
  %r5718 = load i64, ptr %t5685
  store i64 %r5718, ptr %t5719
  %r5720 = load i64, ptr %t5717
  %r5721 = load i64, ptr %t5719
  %r5722 = icmp sgt i64 %r5720, %r5721
  %r5723 = zext i1 %r5722 to i64
  store i64 %r5723, ptr %t5724
  %r5725 = load i64, ptr %t5724
  store i64 %r5725, ptr %t5711
  br label %L5715
L5715:
  %r5726 = load i64, ptr %t5711
  %r5727 = icmp ne i64 %r5726, 0
  store i64 zeroinitializer, ptr %t5728
  br i1 %r5727, label %L5729, label %L5731
L5729:
  %r5732 = call i64 @rt_m_prefix()
  store i64 %r5732, ptr %t5733
  %r5734 = call i64 @rt_m_slice()
  store i64 %r5734, ptr %t5735
  %r5736 = call i64 @rt_die()
  store i64 %r5736, ptr %t5737
  store i64 0, ptr %t5728
  br label %L5731
L5731:
  %r5738 = load i64, ptr %t5673
  store i64 %r5738, ptr %t5739
  %r5740 = load i64, ptr %t5739
  %r5741 = call i64 @rt_v_slot(i64 %r5740)
  store i64 %r5741, ptr %t5742
  %r5743 = load i64, ptr %t5742
  store i64 3, ptr %t5744
  %r5745 = load i64, ptr %t5744
  %r5746 = call i64 @rt_at(i64 %r5743,i64 %r5745)
  store i64 %r5746, ptr %t5747
  %r5748 = load i64, ptr %t5747
  %r5749 = call i64 @rt_peek(i64 %r5748)
  store i64 %r5749, ptr %t5750
  %r5751 = load i64, ptr %t5750
  store i64 %r5751, ptr %t5752
  %r5753 = call i64 @rt_vec_new()
  store i64 %r5753, ptr %t5754
  %r5755 = load i64, ptr %t5754
  store i64 %r5755, ptr %t5756
  %r5757 = load i64, ptr %t5756
  store i64 %r5757, ptr %t5758
  %r5759 = load i64, ptr %t5758
  %r5760 = call i64 @rt_v_slot(i64 %r5759)
  store i64 %r5760, ptr %t5761
  %r5762 = load i64, ptr %t5761
  store i64 3, ptr %t5763
  %r5764 = load i64, ptr %t5763
  %r5765 = call i64 @rt_at(i64 %r5762,i64 %r5764)
  store i64 %r5765, ptr %t5766
  %r5767 = load i64, ptr %t5766
  %r5768 = load i64, ptr %t5752
  store i64 %r5768, ptr %t5769
  %r5770 = load i64, ptr %t5769
  %r5771 = call i64 @rt_poke(i64 %r5767,i64 %r5770)
  store i64 %r5771, ptr %t5772
  %r5773 = load i64, ptr %t5675
  store i64 %r5773, ptr %t5774
  %r5775 = load i64, ptr %t5674
  store i64 %r5775, ptr %t5776
  %r5777 = load i64, ptr %t5774
  %r5778 = load i64, ptr %t5776
  %r5779 = icmp sgt i64 %r5777, %r5778
  %r5780 = zext i1 %r5779 to i64
  store i64 %r5780, ptr %t5781
  %r5782 = load i64, ptr %t5781
  %r5783 = icmp ne i64 %r5782, 0
  store i64 zeroinitializer, ptr %t5784
  br i1 %r5783, label %L5785, label %L5787
L5785:
  %r5788 = load i64, ptr %t5675
  store i64 %r5788, ptr %t5789
  %r5790 = load i64, ptr %t5674
  store i64 %r5790, ptr %t5791
  %r5792 = load i64, ptr %t5789
  %r5793 = load i64, ptr %t5791
  %r5794 = call i64 @rt_sub(i64 %r5792, i64 %r5793)
  store i64 %r5794, ptr %t5795
  %r5796 = call i64 @rt_max_word()
  store i64 %r5796, ptr %t5797
  store i64 8, ptr %t5798
  %r5799 = load i64, ptr %t5797
  %r5800 = load i64, ptr %t5798
  %r5801 = call i64 @rt_wquotient(i64 %r5799, i64 %r5800, i64 7)
  store i64 %r5801, ptr %t5802
  %r5803 = load i64, ptr %t5795
  %r5804 = load i64, ptr %t5802
  %r5805 = icmp sgt i64 %r5803, %r5804
  %r5806 = zext i1 %r5805 to i64
  store i64 %r5806, ptr %t5807
  %r5808 = load i64, ptr %t5807
  %r5809 = icmp ne i64 %r5808, 0
  store i64 zeroinitializer, ptr %t5810
  br i1 %r5809, label %L5811, label %L5813
L5811:
  %r5814 = call i64 @rt_sv_fail()
  store i64 %r5814, ptr %t5815
  store i64 0, ptr %t5810
  br label %L5813
L5813:
  %r5816 = load i64, ptr %t5673
  store i64 %r5816, ptr %t5817
  %r5818 = load i64, ptr %t5817
  %r5819 = call i64 @rt_v_slot(i64 %r5818)
  store i64 %r5819, ptr %t5820
  %r5821 = load i64, ptr %t5820
  store i64 1, ptr %t5822
  %r5823 = load i64, ptr %t5822
  %r5824 = call i64 @rt_at(i64 %r5821,i64 %r5823)
  store i64 %r5824, ptr %t5825
  %r5826 = load i64, ptr %t5825
  %r5827 = call i64 @rt_peek(i64 %r5826)
  store i64 %r5827, ptr %t5828
  store i64 -2, ptr %t5829
  %r5830 = load i64, ptr %t5828
  %r5831 = load i64, ptr %t5829
  %r5832 = icmp eq i64 %r5830, %r5831
  %r5833 = zext i1 %r5832 to i64
  store i64 %r5833, ptr %t5834
  %r5835 = load i64, ptr %t5834
  %r5836 = icmp ne i64 %r5835, 0
  store i64 zeroinitializer, ptr %t5837
  br i1 %r5836, label %L5838, label %L5840
L5838:
  %r5841 = load i64, ptr %t5756
  store i64 %r5841, ptr %t5842
  %r5843 = load i64, ptr %t5842
  %r5844 = call i64 @rt_v_slot(i64 %r5843)
  store i64 %r5844, ptr %t5845
  %r5846 = load i64, ptr %t5845
  store i64 1, ptr %t5847
  %r5848 = load i64, ptr %t5847
  %r5849 = call i64 @rt_at(i64 %r5846,i64 %r5848)
  store i64 %r5849, ptr %t5850
  %r5851 = load i64, ptr %t5850
  store i64 -2, ptr %t5852
  %r5853 = load i64, ptr %t5852
  %r5854 = call i64 @rt_poke(i64 %r5851,i64 %r5853)
  store i64 %r5854, ptr %t5855
  %r5856 = load i64, ptr %t5756
  store i64 %r5856, ptr %t5857
  %r5858 = load i64, ptr %t5857
  %r5859 = call i64 @rt_v_slot(i64 %r5858)
  store i64 %r5859, ptr %t5860
  %r5861 = load i64, ptr %t5860
  store i64 2, ptr %t5862
  %r5863 = load i64, ptr %t5862
  %r5864 = call i64 @rt_at(i64 %r5861,i64 %r5863)
  store i64 %r5864, ptr %t5865
  %r5866 = load i64, ptr %t5865
  %r5867 = load i64, ptr %t5673
  store i64 %r5867, ptr %t5868
  %r5869 = load i64, ptr %t5868
  %r5870 = call i64 @rt_v_slot(i64 %r5869)
  store i64 %r5870, ptr %t5871
  %r5872 = load i64, ptr %t5871
  store i64 2, ptr %t5873
  %r5874 = load i64, ptr %t5873
  %r5875 = call i64 @rt_at(i64 %r5872,i64 %r5874)
  store i64 %r5875, ptr %t5876
  %r5877 = load i64, ptr %t5876
  %r5878 = call i64 @rt_peek(i64 %r5877)
  store i64 %r5878, ptr %t5879
  %r5880 = load i64, ptr %t5879
  %r5881 = call i64 @rt_poke(i64 %r5866,i64 %r5880)
  store i64 %r5881, ptr %t5882
  %r5883 = load i64, ptr %t5756
  store i64 %r5883, ptr %t5884
  %r5885 = load i64, ptr %t5884
  %r5886 = call i64 @rt_v_slot(i64 %r5885)
  store i64 %r5886, ptr %t5887
  %r5888 = load i64, ptr %t5887
  %r5889 = load i64, ptr %t5675
  store i64 %r5889, ptr %t5890
  %r5891 = load i64, ptr %t5674
  store i64 %r5891, ptr %t5892
  %r5893 = load i64, ptr %t5890
  %r5894 = load i64, ptr %t5892
  %r5895 = call i64 @rt_sub(i64 %r5893, i64 %r5894)
  store i64 %r5895, ptr %t5896
  %r5897 = load i64, ptr %t5896
  %r5898 = call i64 @rt_poke(i64 %r5888,i64 %r5897)
  store i64 %r5898, ptr %t5899
  %r5900 = load i64, ptr %t5756
  store i64 %r5900, ptr %t5901
  %r5902 = load i64, ptr %t5901
  ret i64 %r5902
L5903:
  store i64 0, ptr %t5837
  br label %L5840
L5840:
  %r5904 = load i64, ptr %t5675
  store i64 %r5904, ptr %t5905
  %r5906 = load i64, ptr %t5674
  store i64 %r5906, ptr %t5907
  %r5908 = load i64, ptr %t5905
  %r5909 = load i64, ptr %t5907
  %r5910 = call i64 @rt_sub(i64 %r5908, i64 %r5909)
  store i64 %r5910, ptr %t5911
  store i64 8, ptr %t5912
  %r5913 = load i64, ptr %t5911
  %r5914 = load i64, ptr %t5912
  %r5915 = call i64 @rt_mul(i64 %r5913, i64 %r5914)
  store i64 %r5915, ptr %t5916
  %r5917 = load i64, ptr %t5916
  %r5918 = load i64, ptr %t5916
  %r5919 = call i64 @malloc(i64 %r5918)
  store i64 %r5919, ptr %t5920
  %r5921 = load i64, ptr %t5920
  store i64 %r5921, ptr %t5922
  %r5923 = load i64, ptr %t5922
  store i64 %r5923, ptr %t5924
  store i64 0, ptr %t5925
  %r5926 = load i64, ptr %t5924
  %r5927 = load i64, ptr %t5925
  %r5928 = icmp eq i64 %r5926, %r5927
  %r5929 = zext i1 %r5928 to i64
  store i64 %r5929, ptr %t5930
  %r5931 = load i64, ptr %t5930
  %r5932 = icmp ne i64 %r5931, 0
  store i64 zeroinitializer, ptr %t5933
  br i1 %r5932, label %L5934, label %L5936
L5934:
  %r5937 = call i64 @rt_sv_fail()
  store i64 %r5937, ptr %t5938
  store i64 0, ptr %t5933
  br label %L5936
L5936:
  %r5939 = load i64, ptr %t5756
  store i64 %r5939, ptr %t5940
  %r5941 = load i64, ptr %t5940
  %r5942 = call i64 @rt_v_slot(i64 %r5941)
  store i64 %r5942, ptr %t5943
  %r5944 = load i64, ptr %t5943
  store i64 2, ptr %t5945
  %r5946 = load i64, ptr %t5945
  %r5947 = call i64 @rt_at(i64 %r5944,i64 %r5946)
  store i64 %r5947, ptr %t5948
  %r5949 = load i64, ptr %t5948
  %r5950 = load i64, ptr %t5922
  store i64 %r5950, ptr %t5951
  %r5952 = load i64, ptr %t5951
  %r5953 = call i64 @rt_poke(i64 %r5949,i64 %r5952)
  store i64 %r5953, ptr %t5954
  %r5955 = load i64, ptr %t5756
  store i64 %r5955, ptr %t5956
  %r5957 = load i64, ptr %t5956
  %r5958 = call i64 @rt_v_slot(i64 %r5957)
  store i64 %r5958, ptr %t5959
  %r5960 = load i64, ptr %t5959
  store i64 1, ptr %t5961
  %r5962 = load i64, ptr %t5961
  %r5963 = call i64 @rt_at(i64 %r5960,i64 %r5962)
  store i64 %r5963, ptr %t5964
  %r5965 = load i64, ptr %t5964
  %r5966 = load i64, ptr %t5675
  store i64 %r5966, ptr %t5967
  %r5968 = load i64, ptr %t5674
  store i64 %r5968, ptr %t5969
  %r5970 = load i64, ptr %t5967
  %r5971 = load i64, ptr %t5969
  %r5972 = call i64 @rt_sub(i64 %r5970, i64 %r5971)
  store i64 %r5972, ptr %t5973
  %r5974 = load i64, ptr %t5973
  %r5975 = call i64 @rt_poke(i64 %r5965,i64 %r5974)
  store i64 %r5975, ptr %t5976
  %r5977 = load i64, ptr %t5674
  store i64 %r5977, ptr %t5978
  %r5979 = load i64, ptr %t5978
  store i64 %r5979, ptr %t5980
  %r5981 = load i64, ptr %t5752
  store i64 %r5981, ptr %t5982
  %r5983 = load i64, ptr %t5982
  %r5984 = call i64 @rt_plain(i64 %r5983)
  store i64 %r5984, ptr %t5985
  %r5986 = load i64, ptr %t5985
  %r5987 = icmp ne i64 %r5986, 0
  store i64 zeroinitializer, ptr %t5988
  br i1 %r5987, label %L5989, label %L5991
L5989:
  %r5992 = load i64, ptr %t5922
  store i64 %r5992, ptr %t5993
  %r5994 = load i64, ptr %t5993
  %r5995 = load i64, ptr %t5673
  store i64 %r5995, ptr %t5996
  %r5997 = load i64, ptr %t5996
  %r5998 = call i64 @rt_v_slot(i64 %r5997)
  store i64 %r5998, ptr %t5999
  %r6000 = load i64, ptr %t5999
  store i64 2, ptr %t6001
  %r6002 = load i64, ptr %t6001
  %r6003 = call i64 @rt_at(i64 %r6000,i64 %r6002)
  store i64 %r6003, ptr %t6004
  %r6005 = load i64, ptr %t6004
  %r6006 = call i64 @rt_peek(i64 %r6005)
  store i64 %r6006, ptr %t6007
  %r6008 = load i64, ptr %t6007
  %r6009 = load i64, ptr %t5674
  store i64 %r6009, ptr %t6010
  %r6011 = load i64, ptr %t6010
  %r6012 = call i64 @rt_at(i64 %r6008,i64 %r6011)
  store i64 %r6012, ptr %t6013
  %r6014 = load i64, ptr %t6013
  %r6015 = load i64, ptr %t5675
  store i64 %r6015, ptr %t6016
  %r6017 = load i64, ptr %t5674
  store i64 %r6017, ptr %t6018
  %r6019 = load i64, ptr %t6016
  %r6020 = load i64, ptr %t6018
  %r6021 = call i64 @rt_sub(i64 %r6019, i64 %r6020)
  store i64 %r6021, ptr %t6022
  store i64 8, ptr %t6023
  %r6024 = load i64, ptr %t6022
  %r6025 = load i64, ptr %t6023
  %r6026 = call i64 @rt_mul(i64 %r6024, i64 %r6025)
  store i64 %r6026, ptr %t6027
  %r6028 = load i64, ptr %t6027
  %r6029 = load i64, ptr %t5993
  %r6030 = load i64, ptr %t6013
  %r6031 = load i64, ptr %t6027
  %r6032 = call i64 @memcpy(i64 %r6029, i64 %r6030, i64 %r6031)
  store i64 %r6032, ptr %t6033
  %r6034 = load i64, ptr %t5756
  store i64 %r6034, ptr %t6035
  %r6036 = load i64, ptr %t6035
  %r6037 = call i64 @rt_v_slot(i64 %r6036)
  store i64 %r6037, ptr %t6038
  %r6039 = load i64, ptr %t6038
  %r6040 = load i64, ptr %t5675
  store i64 %r6040, ptr %t6041
  %r6042 = load i64, ptr %t5674
  store i64 %r6042, ptr %t6043
  %r6044 = load i64, ptr %t6041
  %r6045 = load i64, ptr %t6043
  %r6046 = call i64 @rt_sub(i64 %r6044, i64 %r6045)
  store i64 %r6046, ptr %t6047
  %r6048 = load i64, ptr %t6047
  %r6049 = call i64 @rt_poke(i64 %r6039,i64 %r6048)
  store i64 %r6049, ptr %t6050
  %r6051 = load i64, ptr %t5675
  store i64 %r6051, ptr %t6052
  %r6053 = load i64, ptr %t6052
  store i64 %r6053, ptr %t5980
  store i64 0, ptr %t5988
  br label %L5991
L5991:
  br label %L6054
L6054:
  %r6057 = load i64, ptr %t5980
  store i64 %r6057, ptr %t6058
  %r6059 = load i64, ptr %t5675
  store i64 %r6059, ptr %t6060
  %r6061 = load i64, ptr %t6058
  %r6062 = load i64, ptr %t6060
  %r6063 = icmp slt i64 %r6061, %r6062
  %r6064 = zext i1 %r6063 to i64
  store i64 %r6064, ptr %t6065
  %r6066 = load i64, ptr %t6065
  %r6067 = icmp ne i64 %r6066, 0
  br i1 %r6067, label %L6055, label %L6056
L6055:
  %r6068 = load i64, ptr %t5752
  store i64 %r6068, ptr %t6069
  %r6070 = load i64, ptr %t6069
  %r6071 = load i64, ptr %t5673
  store i64 %r6071, ptr %t6072
  %r6073 = load i64, ptr %t6072
  %r6074 = call i64 @rt_v_slot(i64 %r6073)
  store i64 %r6074, ptr %t6075
  %r6076 = load i64, ptr %t6075
  store i64 2, ptr %t6077
  %r6078 = load i64, ptr %t6077
  %r6079 = call i64 @rt_at(i64 %r6076,i64 %r6078)
  store i64 %r6079, ptr %t6080
  %r6081 = load i64, ptr %t6080
  %r6082 = call i64 @rt_peek(i64 %r6081)
  store i64 %r6082, ptr %t6083
  %r6084 = load i64, ptr %t6083
  %r6085 = load i64, ptr %t5980
  store i64 %r6085, ptr %t6086
  %r6087 = load i64, ptr %t6086
  %r6088 = call i64 @rt_at(i64 %r6084,i64 %r6087)
  store i64 %r6088, ptr %t6089
  %r6090 = load i64, ptr %t6089
  %r6091 = call i64 @rt_peek(i64 %r6090)
  store i64 %r6091, ptr %t6092
  %r6093 = load i64, ptr %t6092
  %r6094 = call i64 @rt_vec_copy_elem(i64 %r6070,i64 %r6093)
  store i64 %r6094, ptr %t6095
  %r6096 = load i64, ptr %t6095
  store i64 %r6096, ptr %t6097
  %r6098 = load i64, ptr %t5922
  store i64 %r6098, ptr %t6099
  %r6100 = load i64, ptr %t6099
  %r6101 = load i64, ptr %t5980
  store i64 %r6101, ptr %t6102
  %r6103 = load i64, ptr %t5674
  store i64 %r6103, ptr %t6104
  %r6105 = load i64, ptr %t6102
  %r6106 = load i64, ptr %t6104
  %r6107 = call i64 @rt_sub(i64 %r6105, i64 %r6106)
  store i64 %r6107, ptr %t6108
  %r6109 = load i64, ptr %t6108
  %r6110 = call i64 @rt_at(i64 %r6100,i64 %r6109)
  store i64 %r6110, ptr %t6111
  %r6112 = load i64, ptr %t6111
  %r6113 = load i64, ptr %t6097
  store i64 %r6113, ptr %t6114
  %r6115 = load i64, ptr %t6114
  %r6116 = call i64 @rt_poke(i64 %r6112,i64 %r6115)
  store i64 %r6116, ptr %t6117
  %r6118 = load i64, ptr %t5756
  store i64 %r6118, ptr %t6119
  %r6120 = load i64, ptr %t6119
  %r6121 = call i64 @rt_v_slot(i64 %r6120)
  store i64 %r6121, ptr %t6122
  %r6123 = load i64, ptr %t6122
  %r6124 = load i64, ptr %t5980
  store i64 %r6124, ptr %t6125
  %r6126 = load i64, ptr %t5674
  store i64 %r6126, ptr %t6127
  %r6128 = load i64, ptr %t6125
  %r6129 = load i64, ptr %t6127
  %r6130 = call i64 @rt_sub(i64 %r6128, i64 %r6129)
  store i64 %r6130, ptr %t6131
  store i64 1, ptr %t6132
  %r6133 = load i64, ptr %t6131
  %r6134 = load i64, ptr %t6132
  %r6135 = call i64 @rt_add(i64 %r6133, i64 %r6134)
  store i64 %r6135, ptr %t6136
  %r6137 = load i64, ptr %t6136
  %r6138 = call i64 @rt_poke(i64 %r6123,i64 %r6137)
  store i64 %r6138, ptr %t6139
  store i64 1, ptr %t6140
  %r6141 = load i64, ptr %t5980
  %r6142 = load i64, ptr %t6140
  %r6143 = call i64 @rt_add(i64 %r6141, i64 %r6142)
  store i64 %r6143, ptr %t6144
  %r6145 = load i64, ptr %t6144
  store i64 %r6145, ptr %t5980
  br label %L6054
L6056:
  store i64 0, ptr %t5784
  br label %L5787
L5787:
  %r6146 = load i64, ptr %t5756
  store i64 %r6146, ptr %t6147
  %r6148 = load i64, ptr %t6147
  ret i64 %r6148
}
define i64 @rt_vec_copy(i64 %a178) {
entry:
  %t6149 = alloca i64
  %t6151 = alloca i64
  %t6153 = alloca i64
  %t6156 = alloca i64
  %t6159 = alloca i64
  %t6162 = alloca i64
  %t6165 = alloca i64
  store i64 %a178, ptr %t6149
  %r6150 = load i64, ptr %t6149
  store i64 %r6150, ptr %t6151
  %r6152 = load i64, ptr %t6151
  store i64 0, ptr %t6153
  %r6154 = load i64, ptr %t6153
  %r6155 = load i64, ptr %t6149
  store i64 %r6155, ptr %t6156
  %r6157 = load i64, ptr %t6156
  %r6158 = call i64 @rt_vec_obj(i64 %r6157)
  store i64 %r6158, ptr %t6159
  %r6160 = load i64, ptr %t6159
  %r6161 = call i64 @rt_peek(i64 %r6160)
  store i64 %r6161, ptr %t6162
  %r6163 = load i64, ptr %t6162
  %r6164 = call i64 @rt_vec_slice(i64 %r6152,i64 %r6154,i64 %r6163)
  store i64 %r6164, ptr %t6165
  %r6166 = load i64, ptr %t6165
  ret i64 %r6166
}
define i64 @rt_box_mem(i64 %a179,i64 %a180) {
entry:
  %t6167 = alloca i64
  %t6168 = alloca i64
  %t6170 = alloca i64
  %t6174 = alloca i64
  %t6176 = alloca i64
  %t6178 = alloca i64
  %t6179 = alloca i64
  %t6184 = alloca i64
  %t6192 = alloca i64
  %t6187 = alloca i64
  %t6193 = alloca i64
  %t6195 = alloca i64
  %t6198 = alloca i64
  %t6199 = alloca i64
  %t6203 = alloca i64
  %t6206 = alloca i64
  %t6208 = alloca i64
  %t6211 = alloca i64
  %t6214 = alloca i64
  %t6220 = alloca i64
  %t6222 = alloca i64
  store i64 %a179, ptr %t6167
  store i64 %a180, ptr %t6168
  %r6169 = load i64, ptr %t6168
  store i64 %r6169, ptr %t6170
  %r6171 = load i64, ptr %t6170
  %r6172 = load i64, ptr %t6170
  %r6173 = call i64 @malloc(i64 %r6172)
  store i64 %r6173, ptr %t6174
  %r6175 = load i64, ptr %t6174
  store i64 %r6175, ptr %t6176
  %r6177 = load i64, ptr %t6176
  store i64 %r6177, ptr %t6178
  store i64 0, ptr %t6179
  %r6180 = load i64, ptr %t6178
  %r6181 = load i64, ptr %t6179
  %r6182 = icmp eq i64 %r6180, %r6181
  %r6183 = zext i1 %r6182 to i64
  store i64 %r6183, ptr %t6184
  %r6185 = load i64, ptr %t6184
  %r6186 = icmp ne i64 %r6185, 0
  store i64 zeroinitializer, ptr %t6187
  br i1 %r6186, label %L6188, label %L6190
L6188:
  %r6191 = call i64 @rt_sv_fail()
  store i64 %r6191, ptr %t6192
  store i64 0, ptr %t6187
  br label %L6190
L6190:
  store i64 10, ptr %t6193
  %r6194 = load i64, ptr %t6193
  store i64 10, ptr %t6195
  %r6196 = load i64, ptr %t6195
  %r6197 = call i64 @rt_st(i64 %r6196)
  store i64 %r6197, ptr %t6198
  store i64 1, ptr %t6199
  %r6200 = load i64, ptr %t6198
  %r6201 = load i64, ptr %t6199
  %r6202 = call i64 @rt_add(i64 %r6200, i64 %r6201)
  store i64 %r6202, ptr %t6203
  %r6204 = load i64, ptr %t6203
  %r6205 = call i64 @rt_set_st(i64 %r6194,i64 %r6204)
  store i64 %r6205, ptr %t6206
  %r6207 = load i64, ptr %t6176
  store i64 %r6207, ptr %t6208
  %r6209 = load i64, ptr %t6208
  %r6210 = load i64, ptr %t6167
  store i64 %r6210, ptr %t6211
  %r6212 = load i64, ptr %t6211
  %r6213 = load i64, ptr %t6168
  store i64 %r6213, ptr %t6214
  %r6215 = load i64, ptr %t6214
  %r6216 = load i64, ptr %t6208
  %r6217 = load i64, ptr %t6211
  %r6218 = load i64, ptr %t6214
  %r6219 = call i64 @memcpy(i64 %r6216, i64 %r6217, i64 %r6218)
  store i64 %r6219, ptr %t6220
  %r6221 = load i64, ptr %t6176
  store i64 %r6221, ptr %t6222
  %r6223 = load i64, ptr %t6222
  ret i64 %r6223
}
define i64 @rt_box_free(i64 %a181) {
entry:
  %t6224 = alloca i64
  %t6226 = alloca i64
  %t6229 = alloca i64
  %t6231 = alloca i64
  %t6234 = alloca i64
  %t6235 = alloca i64
  %t6239 = alloca i64
  %t6242 = alloca i64
  %t6243 = alloca i64
  store i64 %a181, ptr %t6224
  %r6225 = load i64, ptr %t6224
  store i64 %r6225, ptr %t6226
  %r6227 = load i64, ptr %t6226
  %r6228 = load i64, ptr %t6226
  call void @free(i64 %r6228)
  store i64 10, ptr %t6229
  %r6230 = load i64, ptr %t6229
  store i64 10, ptr %t6231
  %r6232 = load i64, ptr %t6231
  %r6233 = call i64 @rt_st(i64 %r6232)
  store i64 %r6233, ptr %t6234
  store i64 1, ptr %t6235
  %r6236 = load i64, ptr %t6234
  %r6237 = load i64, ptr %t6235
  %r6238 = call i64 @rt_sub(i64 %r6236, i64 %r6237)
  store i64 %r6238, ptr %t6239
  %r6240 = load i64, ptr %t6239
  %r6241 = call i64 @rt_set_st(i64 %r6230,i64 %r6240)
  store i64 %r6241, ptr %t6242
  store i64 0, ptr %t6243
  %r6244 = load i64, ptr %t6243
  ret i64 %r6244
}
define i64 @rt_raw_alloc(i64 %a182) {
entry:
  %t6245 = alloca i64
  %t6247 = alloca i64
  %t6249 = alloca i64
  %t6251 = alloca i64
  %t6252 = alloca i64
  %t6257 = alloca i64
  %t6264 = alloca i64
  %t6260 = alloca i64
  %t6267 = alloca i64
  %t6268 = alloca i64
  %t6273 = alloca i64
  %t6281 = alloca i64
  %t6276 = alloca i64
  %t6282 = alloca i64
  %t6285 = alloca i64
  %t6290 = alloca i64
  %t6292 = alloca i64
  %t6294 = alloca i64
  %t6295 = alloca i64
  %t6300 = alloca i64
  %t6308 = alloca i64
  %t6303 = alloca i64
  %t6309 = alloca i64
  %t6311 = alloca i64
  %t6314 = alloca i64
  %t6315 = alloca i64
  %t6319 = alloca i64
  %t6322 = alloca i64
  %t6324 = alloca i64
  store i64 %a182, ptr %t6245
  %r6246 = load i64, ptr %t6245
  store i64 %r6246, ptr %t6247
  %r6248 = load i64, ptr %t6247
  store i64 %r6248, ptr %t6249
  %r6250 = load i64, ptr %t6249
  store i64 %r6250, ptr %t6251
  store i64 0, ptr %t6252
  %r6253 = load i64, ptr %t6251
  %r6254 = load i64, ptr %t6252
  %r6255 = icmp eq i64 %r6253, %r6254
  %r6256 = zext i1 %r6255 to i64
  store i64 %r6256, ptr %t6257
  %r6258 = load i64, ptr %t6257
  %r6259 = icmp ne i64 %r6258, 0
  store i64 zeroinitializer, ptr %t6260
  br i1 %r6259, label %L6261, label %L6263
L6261:
  store i64 1, ptr %t6264
  %r6265 = load i64, ptr %t6264
  store i64 %r6265, ptr %t6249
  store i64 0, ptr %t6260
  br label %L6263
L6263:
  %r6266 = load i64, ptr %t6249
  store i64 %r6266, ptr %t6267
  store i64 0, ptr %t6268
  %r6269 = load i64, ptr %t6267
  %r6270 = load i64, ptr %t6268
  %r6271 = icmp slt i64 %r6269, %r6270
  %r6272 = zext i1 %r6271 to i64
  store i64 %r6272, ptr %t6273
  %r6274 = load i64, ptr %t6273
  %r6275 = icmp ne i64 %r6274, 0
  store i64 zeroinitializer, ptr %t6276
  br i1 %r6275, label %L6277, label %L6279
L6277:
  %r6280 = call i64 @rt_sv_fail()
  store i64 %r6280, ptr %t6281
  store i64 0, ptr %t6276
  br label %L6279
L6279:
  store i64 1, ptr %t6282
  %r6283 = load i64, ptr %t6282
  %r6284 = load i64, ptr %t6249
  store i64 %r6284, ptr %t6285
  %r6286 = load i64, ptr %t6285
  %r6287 = load i64, ptr %t6282
  %r6288 = load i64, ptr %t6285
  %r6289 = call i64 @calloc(i64 %r6287, i64 %r6288)
  store i64 %r6289, ptr %t6290
  %r6291 = load i64, ptr %t6290
  store i64 %r6291, ptr %t6292
  %r6293 = load i64, ptr %t6292
  store i64 %r6293, ptr %t6294
  store i64 0, ptr %t6295
  %r6296 = load i64, ptr %t6294
  %r6297 = load i64, ptr %t6295
  %r6298 = icmp eq i64 %r6296, %r6297
  %r6299 = zext i1 %r6298 to i64
  store i64 %r6299, ptr %t6300
  %r6301 = load i64, ptr %t6300
  %r6302 = icmp ne i64 %r6301, 0
  store i64 zeroinitializer, ptr %t6303
  br i1 %r6302, label %L6304, label %L6306
L6304:
  %r6307 = call i64 @rt_sv_fail()
  store i64 %r6307, ptr %t6308
  store i64 0, ptr %t6303
  br label %L6306
L6306:
  store i64 10, ptr %t6309
  %r6310 = load i64, ptr %t6309
  store i64 10, ptr %t6311
  %r6312 = load i64, ptr %t6311
  %r6313 = call i64 @rt_st(i64 %r6312)
  store i64 %r6313, ptr %t6314
  store i64 1, ptr %t6315
  %r6316 = load i64, ptr %t6314
  %r6317 = load i64, ptr %t6315
  %r6318 = call i64 @rt_add(i64 %r6316, i64 %r6317)
  store i64 %r6318, ptr %t6319
  %r6320 = load i64, ptr %t6319
  %r6321 = call i64 @rt_set_st(i64 %r6310,i64 %r6320)
  store i64 %r6321, ptr %t6322
  %r6323 = load i64, ptr %t6292
  store i64 %r6323, ptr %t6324
  %r6325 = load i64, ptr %t6324
  ret i64 %r6325
}
define i64 @rt_raw_free(i64 %a183) {
entry:
  %t6326 = alloca i64
  %t6328 = alloca i64
  %t6331 = alloca i64
  %t6333 = alloca i64
  %t6336 = alloca i64
  %t6337 = alloca i64
  %t6341 = alloca i64
  %t6344 = alloca i64
  %t6345 = alloca i64
  store i64 %a183, ptr %t6326
  %r6327 = load i64, ptr %t6326
  store i64 %r6327, ptr %t6328
  %r6329 = load i64, ptr %t6328
  %r6330 = load i64, ptr %t6328
  call void @free(i64 %r6330)
  store i64 10, ptr %t6331
  %r6332 = load i64, ptr %t6331
  store i64 10, ptr %t6333
  %r6334 = load i64, ptr %t6333
  %r6335 = call i64 @rt_st(i64 %r6334)
  store i64 %r6335, ptr %t6336
  store i64 1, ptr %t6337
  %r6338 = load i64, ptr %t6336
  %r6339 = load i64, ptr %t6337
  %r6340 = call i64 @rt_sub(i64 %r6338, i64 %r6339)
  store i64 %r6340, ptr %t6341
  %r6342 = load i64, ptr %t6341
  %r6343 = call i64 @rt_set_st(i64 %r6332,i64 %r6342)
  store i64 %r6343, ptr %t6344
  store i64 0, ptr %t6345
  %r6346 = load i64, ptr %t6345
  ret i64 %r6346
}
define i64 @rt_raw_read8(i64 %a184) {
entry:
  %t6347 = alloca i64
  %t6349 = alloca i64
  %t6352 = alloca i64
  store i64 %a184, ptr %t6347
  %r6348 = load i64, ptr %t6347
  store i64 %r6348, ptr %t6349
  %r6350 = load i64, ptr %t6349
  %r6351 = call i64 @rt_peek8(i64 %r6350)
  store i64 %r6351, ptr %t6352
  %r6353 = load i64, ptr %t6352
  ret i64 %r6353
}
define i64 @rt_raw_write8(i64 %a185,i64 %a186) {
entry:
  %t6354 = alloca i64
  %t6355 = alloca i64
  %t6357 = alloca i64
  %t6360 = alloca i64
  %t6363 = alloca i64
  %t6364 = alloca i64
  store i64 %a185, ptr %t6354
  store i64 %a186, ptr %t6355
  %r6356 = load i64, ptr %t6354
  store i64 %r6356, ptr %t6357
  %r6358 = load i64, ptr %t6357
  %r6359 = load i64, ptr %t6355
  store i64 %r6359, ptr %t6360
  %r6361 = load i64, ptr %t6360
  %r6362 = call i64 @rt_poke8(i64 %r6358,i64 %r6361)
  store i64 %r6362, ptr %t6363
  store i64 0, ptr %t6364
  %r6365 = load i64, ptr %t6364
  ret i64 %r6365
}
define i64 @rt_raw_read64(i64 %a187) {
entry:
  %t6366 = alloca i64
  %t6368 = alloca i64
  %t6371 = alloca i64
  store i64 %a187, ptr %t6366
  %r6367 = load i64, ptr %t6366
  store i64 %r6367, ptr %t6368
  %r6369 = load i64, ptr %t6368
  %r6370 = call i64 @rt_peek(i64 %r6369)
  store i64 %r6370, ptr %t6371
  %r6372 = load i64, ptr %t6371
  ret i64 %r6372
}
define i64 @rt_raw_write64(i64 %a188,i64 %a189) {
entry:
  %t6373 = alloca i64
  %t6374 = alloca i64
  %t6376 = alloca i64
  %t6379 = alloca i64
  %t6382 = alloca i64
  %t6383 = alloca i64
  store i64 %a188, ptr %t6373
  store i64 %a189, ptr %t6374
  %r6375 = load i64, ptr %t6373
  store i64 %r6375, ptr %t6376
  %r6377 = load i64, ptr %t6376
  %r6378 = load i64, ptr %t6374
  store i64 %r6378, ptr %t6379
  %r6380 = load i64, ptr %t6379
  %r6381 = call i64 @rt_poke(i64 %r6377,i64 %r6380)
  store i64 %r6381, ptr %t6382
  store i64 0, ptr %t6383
  %r6384 = load i64, ptr %t6383
  ret i64 %r6384
}
define i64 @rt_raw_copy(i64 %a190,i64 %a191,i64 %a192) {
entry:
  %t6385 = alloca i64
  %t6386 = alloca i64
  %t6387 = alloca i64
  %t6389 = alloca i64
  %t6392 = alloca i64
  %t6395 = alloca i64
  %t6401 = alloca i64
  %t6402 = alloca i64
  store i64 %a190, ptr %t6385
  store i64 %a191, ptr %t6386
  store i64 %a192, ptr %t6387
  %r6388 = load i64, ptr %t6385
  store i64 %r6388, ptr %t6389
  %r6390 = load i64, ptr %t6389
  %r6391 = load i64, ptr %t6386
  store i64 %r6391, ptr %t6392
  %r6393 = load i64, ptr %t6392
  %r6394 = load i64, ptr %t6387
  store i64 %r6394, ptr %t6395
  %r6396 = load i64, ptr %t6395
  %r6397 = load i64, ptr %t6389
  %r6398 = load i64, ptr %t6392
  %r6399 = load i64, ptr %t6395
  %r6400 = call i64 @memmove(i64 %r6397, i64 %r6398, i64 %r6399)
  store i64 %r6400, ptr %t6401
  store i64 0, ptr %t6402
  %r6403 = load i64, ptr %t6402
  ret i64 %r6403
}
define i64 @rt_raw_string_addr(i64 %a193) {
entry:
  %t6404 = alloca i64
  %t6406 = alloca i64
  %t6409 = alloca i64
  %t6411 = alloca i64
  %t6414 = alloca i64
  %t6417 = alloca i64
  store i64 %a193, ptr %t6404
  %r6405 = load i64, ptr %t6404
  store i64 %r6405, ptr %t6406
  %r6407 = load i64, ptr %t6406
  %r6408 = call i64 @rt_sv_obj(i64 %r6407)
  store i64 %r6408, ptr %t6409
  %r6410 = load i64, ptr %t6409
  store i64 2, ptr %t6411
  %r6412 = load i64, ptr %t6411
  %r6413 = call i64 @rt_at(i64 %r6410,i64 %r6412)
  store i64 %r6413, ptr %t6414
  %r6415 = load i64, ptr %t6414
  %r6416 = call i64 @rt_peek(i64 %r6415)
  store i64 %r6416, ptr %t6417
  %r6418 = load i64, ptr %t6417
  ret i64 %r6418
}
define i64 @rt_raw_string_from(i64 %a194,i64 %a195) {
entry:
  %t6419 = alloca i64
  %t6420 = alloca i64
  %t6422 = alloca i64
  %t6423 = alloca i64
  %t6428 = alloca i64
  %t6436 = alloca i64
  %t6431 = alloca i64
  %t6438 = alloca i64
  %t6440 = alloca i64
  %t6442 = alloca i64
  %t6443 = alloca i64
  %t6448 = alloca i64
  %t6456 = alloca i64
  %t6459 = alloca i64
  %t6461 = alloca i64
  %t6463 = alloca i64
  %t6466 = alloca i64
  %t6469 = alloca i64
  %t6471 = alloca i64
  %t6473 = alloca i64
  %t6476 = alloca i64
  %t6479 = alloca i64
  %t6482 = alloca i64
  %t6485 = alloca i64
  %t6491 = alloca i64
  %t6493 = alloca i64
  %t6496 = alloca i64
  %t6499 = alloca i64
  %t6451 = alloca i64
  %t6501 = alloca i64
  store i64 %a194, ptr %t6419
  store i64 %a195, ptr %t6420
  %r6421 = load i64, ptr %t6420
  store i64 %r6421, ptr %t6422
  store i64 0, ptr %t6423
  %r6424 = load i64, ptr %t6422
  %r6425 = load i64, ptr %t6423
  %r6426 = icmp slt i64 %r6424, %r6425
  %r6427 = zext i1 %r6426 to i64
  store i64 %r6427, ptr %t6428
  %r6429 = load i64, ptr %t6428
  %r6430 = icmp ne i64 %r6429, 0
  store i64 zeroinitializer, ptr %t6431
  br i1 %r6430, label %L6432, label %L6434
L6432:
  %r6435 = call i64 @rt_sv_fail()
  store i64 %r6435, ptr %t6436
  store i64 0, ptr %t6431
  br label %L6434
L6434:
  %r6437 = call i64 @rt_str_new()
  store i64 %r6437, ptr %t6438
  %r6439 = load i64, ptr %t6438
  store i64 %r6439, ptr %t6440
  %r6441 = load i64, ptr %t6420
  store i64 %r6441, ptr %t6442
  store i64 0, ptr %t6443
  %r6444 = load i64, ptr %t6442
  %r6445 = load i64, ptr %t6443
  %r6446 = icmp ne i64 %r6444, %r6445
  %r6447 = zext i1 %r6446 to i64
  store i64 %r6447, ptr %t6448
  %r6449 = load i64, ptr %t6448
  %r6450 = icmp ne i64 %r6449, 0
  store i64 zeroinitializer, ptr %t6451
  br i1 %r6450, label %L6452, label %L6454
L6452:
  %r6455 = load i64, ptr %t6440
  store i64 %r6455, ptr %t6456
  %r6457 = load i64, ptr %t6456
  %r6458 = call i64 @rt_sv_obj(i64 %r6457)
  store i64 %r6458, ptr %t6459
  %r6460 = load i64, ptr %t6459
  store i64 %r6460, ptr %t6461
  %r6462 = load i64, ptr %t6461
  store i64 %r6462, ptr %t6463
  %r6464 = load i64, ptr %t6463
  %r6465 = load i64, ptr %t6420
  store i64 %r6465, ptr %t6466
  %r6467 = load i64, ptr %t6466
  %r6468 = call i64 @rt_s_reserve(i64 %r6464,i64 %r6467)
  store i64 %r6468, ptr %t6469
  %r6470 = load i64, ptr %t6461
  store i64 %r6470, ptr %t6471
  %r6472 = load i64, ptr %t6471
  store i64 2, ptr %t6473
  %r6474 = load i64, ptr %t6473
  %r6475 = call i64 @rt_at(i64 %r6472,i64 %r6474)
  store i64 %r6475, ptr %t6476
  %r6477 = load i64, ptr %t6476
  %r6478 = call i64 @rt_peek(i64 %r6477)
  store i64 %r6478, ptr %t6479
  %r6480 = load i64, ptr %t6479
  %r6481 = load i64, ptr %t6419
  store i64 %r6481, ptr %t6482
  %r6483 = load i64, ptr %t6482
  %r6484 = load i64, ptr %t6420
  store i64 %r6484, ptr %t6485
  %r6486 = load i64, ptr %t6485
  %r6487 = load i64, ptr %t6479
  %r6488 = load i64, ptr %t6482
  %r6489 = load i64, ptr %t6485
  %r6490 = call i64 @memcpy(i64 %r6487, i64 %r6488, i64 %r6489)
  store i64 %r6490, ptr %t6491
  %r6492 = load i64, ptr %t6461
  store i64 %r6492, ptr %t6493
  %r6494 = load i64, ptr %t6493
  %r6495 = load i64, ptr %t6420
  store i64 %r6495, ptr %t6496
  %r6497 = load i64, ptr %t6496
  %r6498 = call i64 @rt_poke(i64 %r6494,i64 %r6497)
  store i64 %r6498, ptr %t6499
  store i64 0, ptr %t6451
  br label %L6454
L6454:
  %r6500 = load i64, ptr %t6440
  store i64 %r6500, ptr %t6501
  %r6502 = load i64, ptr %t6501
  ret i64 %r6502
}
define i64 @rt_fn_copy(i64 %a196) {
entry:
  %t6503 = alloca i64
  %t6505 = alloca i64
  %t6506 = alloca i64
  %t6511 = alloca i64
  %t6513 = alloca i64
  %t6519 = alloca i64
  %t6520 = alloca i64
  %t6525 = alloca i64
  %t6534 = alloca i64
  %t6529 = alloca i64
  %t6538 = alloca i64
  %t6539 = alloca i64
  %t6543 = alloca i64
  %t6546 = alloca i64
  %t6547 = alloca i64
  %t6551 = alloca i64
  %t6554 = alloca i64
  %t6555 = alloca i64
  %t6559 = alloca i64
  %t6562 = alloca i64
  %t6564 = alloca i64
  store i64 %a196, ptr %t6503
  %r6504 = load i64, ptr %t6503
  store i64 %r6504, ptr %t6505
  store i64 0, ptr %t6506
  %r6507 = load i64, ptr %t6505
  %r6508 = load i64, ptr %t6506
  %r6509 = icmp eq i64 %r6507, %r6508
  %r6510 = zext i1 %r6509 to i64
  store i64 %r6510, ptr %t6511
  %r6512 = load i64, ptr %t6511
  store i64 %r6512, ptr %t6513
  %r6514 = load i64, ptr %t6513
  %r6515 = icmp ne i64 %r6514, 0
  br i1 %r6515, label %L6517, label %L6516
L6516:
  %r6518 = load i64, ptr %t6503
  store i64 %r6518, ptr %t6519
  store i64 -1, ptr %t6520
  %r6521 = load i64, ptr %t6519
  %r6522 = load i64, ptr %t6520
  %r6523 = icmp eq i64 %r6521, %r6522
  %r6524 = zext i1 %r6523 to i64
  store i64 %r6524, ptr %t6525
  %r6526 = load i64, ptr %t6525
  store i64 %r6526, ptr %t6513
  br label %L6517
L6517:
  %r6527 = load i64, ptr %t6513
  %r6528 = icmp ne i64 %r6527, 0
  store i64 zeroinitializer, ptr %t6529
  br i1 %r6528, label %L6530, label %L6532
L6530:
  %r6533 = load i64, ptr %t6503
  store i64 %r6533, ptr %t6534
  %r6535 = load i64, ptr %t6534
  ret i64 %r6535
L6536:
  store i64 0, ptr %t6529
  br label %L6532
L6532:
  %r6537 = load i64, ptr %t6503
  store i64 %r6537, ptr %t6538
  store i64 8, ptr %t6539
  %r6540 = load i64, ptr %t6538
  %r6541 = load i64, ptr %t6539
  %r6542 = call i64 @rt_add(i64 %r6540, i64 %r6541)
  store i64 %r6542, ptr %t6543
  %r6544 = load i64, ptr %t6543
  %r6545 = load i64, ptr %t6503
  store i64 %r6545, ptr %t6546
  store i64 8, ptr %t6547
  %r6548 = load i64, ptr %t6546
  %r6549 = load i64, ptr %t6547
  %r6550 = call i64 @rt_add(i64 %r6548, i64 %r6549)
  store i64 %r6550, ptr %t6551
  %r6552 = load i64, ptr %t6551
  %r6553 = call i64 @rt_peek(i64 %r6552)
  store i64 %r6553, ptr %t6554
  store i64 1, ptr %t6555
  %r6556 = load i64, ptr %t6554
  %r6557 = load i64, ptr %t6555
  %r6558 = call i64 @rt_add(i64 %r6556, i64 %r6557)
  store i64 %r6558, ptr %t6559
  %r6560 = load i64, ptr %t6559
  %r6561 = call i64 @rt_poke(i64 %r6544,i64 %r6560)
  store i64 %r6561, ptr %t6562
  %r6563 = load i64, ptr %t6503
  store i64 %r6563, ptr %t6564
  %r6565 = load i64, ptr %t6564
  ret i64 %r6565
}
define i64 @rt_fn_free(i64 %a197) {
entry:
  %t6566 = alloca i64
  %t6568 = alloca i64
  %t6569 = alloca i64
  %t6574 = alloca i64
  %t6576 = alloca i64
  %t6582 = alloca i64
  %t6583 = alloca i64
  %t6588 = alloca i64
  %t6596 = alloca i64
  %t6592 = alloca i64
  %t6600 = alloca i64
  %t6601 = alloca i64
  %t6605 = alloca i64
  %t6608 = alloca i64
  %t6609 = alloca i64
  %t6613 = alloca i64
  %t6615 = alloca i64
  %t6617 = alloca i64
  %t6618 = alloca i64
  %t6623 = alloca i64
  %t6631 = alloca i64
  %t6632 = alloca i64
  %t6636 = alloca i64
  %t6639 = alloca i64
  %t6642 = alloca i64
  %t6643 = alloca i64
  %t6626 = alloca i64
  %t6647 = alloca i64
  %t6648 = alloca i64
  %t6652 = alloca i64
  %t6655 = alloca i64
  %t6657 = alloca i64
  %t6659 = alloca i64
  %t6660 = alloca i64
  %t6665 = alloca i64
  %t6673 = alloca i64
  %t6676 = alloca i64
  %t6678 = alloca i64
  %t6668 = alloca i64
  %t6684 = alloca i64
  %t6687 = alloca i64
  store i64 %a197, ptr %t6566
  %r6567 = load i64, ptr %t6566
  store i64 %r6567, ptr %t6568
  store i64 0, ptr %t6569
  %r6570 = load i64, ptr %t6568
  %r6571 = load i64, ptr %t6569
  %r6572 = icmp eq i64 %r6570, %r6571
  %r6573 = zext i1 %r6572 to i64
  store i64 %r6573, ptr %t6574
  %r6575 = load i64, ptr %t6574
  store i64 %r6575, ptr %t6576
  %r6577 = load i64, ptr %t6576
  %r6578 = icmp ne i64 %r6577, 0
  br i1 %r6578, label %L6580, label %L6579
L6579:
  %r6581 = load i64, ptr %t6566
  store i64 %r6581, ptr %t6582
  store i64 -1, ptr %t6583
  %r6584 = load i64, ptr %t6582
  %r6585 = load i64, ptr %t6583
  %r6586 = icmp eq i64 %r6584, %r6585
  %r6587 = zext i1 %r6586 to i64
  store i64 %r6587, ptr %t6588
  %r6589 = load i64, ptr %t6588
  store i64 %r6589, ptr %t6576
  br label %L6580
L6580:
  %r6590 = load i64, ptr %t6576
  %r6591 = icmp ne i64 %r6590, 0
  store i64 zeroinitializer, ptr %t6592
  br i1 %r6591, label %L6593, label %L6595
L6593:
  store i64 0, ptr %t6596
  %r6597 = load i64, ptr %t6596
  ret i64 %r6597
L6598:
  store i64 0, ptr %t6592
  br label %L6595
L6595:
  %r6599 = load i64, ptr %t6566
  store i64 %r6599, ptr %t6600
  store i64 8, ptr %t6601
  %r6602 = load i64, ptr %t6600
  %r6603 = load i64, ptr %t6601
  %r6604 = call i64 @rt_add(i64 %r6602, i64 %r6603)
  store i64 %r6604, ptr %t6605
  %r6606 = load i64, ptr %t6605
  %r6607 = call i64 @rt_peek(i64 %r6606)
  store i64 %r6607, ptr %t6608
  store i64 1, ptr %t6609
  %r6610 = load i64, ptr %t6608
  %r6611 = load i64, ptr %t6609
  %r6612 = call i64 @rt_sub(i64 %r6610, i64 %r6611)
  store i64 %r6612, ptr %t6613
  %r6614 = load i64, ptr %t6613
  store i64 %r6614, ptr %t6615
  %r6616 = load i64, ptr %t6615
  store i64 %r6616, ptr %t6617
  store i64 0, ptr %t6618
  %r6619 = load i64, ptr %t6617
  %r6620 = load i64, ptr %t6618
  %r6621 = icmp sgt i64 %r6619, %r6620
  %r6622 = zext i1 %r6621 to i64
  store i64 %r6622, ptr %t6623
  %r6624 = load i64, ptr %t6623
  %r6625 = icmp ne i64 %r6624, 0
  store i64 zeroinitializer, ptr %t6626
  br i1 %r6625, label %L6627, label %L6629
L6627:
  %r6630 = load i64, ptr %t6566
  store i64 %r6630, ptr %t6631
  store i64 8, ptr %t6632
  %r6633 = load i64, ptr %t6631
  %r6634 = load i64, ptr %t6632
  %r6635 = call i64 @rt_add(i64 %r6633, i64 %r6634)
  store i64 %r6635, ptr %t6636
  %r6637 = load i64, ptr %t6636
  %r6638 = load i64, ptr %t6615
  store i64 %r6638, ptr %t6639
  %r6640 = load i64, ptr %t6639
  %r6641 = call i64 @rt_poke(i64 %r6637,i64 %r6640)
  store i64 %r6641, ptr %t6642
  store i64 0, ptr %t6643
  %r6644 = load i64, ptr %t6643
  ret i64 %r6644
L6645:
  store i64 0, ptr %t6626
  br label %L6629
L6629:
  %r6646 = load i64, ptr %t6566
  store i64 %r6646, ptr %t6647
  store i64 16, ptr %t6648
  %r6649 = load i64, ptr %t6647
  %r6650 = load i64, ptr %t6648
  %r6651 = call i64 @rt_add(i64 %r6649, i64 %r6650)
  store i64 %r6651, ptr %t6652
  %r6653 = load i64, ptr %t6652
  %r6654 = call i64 @rt_peek(i64 %r6653)
  store i64 %r6654, ptr %t6655
  %r6656 = load i64, ptr %t6655
  store i64 %r6656, ptr %t6657
  %r6658 = load i64, ptr %t6657
  store i64 %r6658, ptr %t6659
  store i64 0, ptr %t6660
  %r6661 = load i64, ptr %t6659
  %r6662 = load i64, ptr %t6660
  %r6663 = icmp ne i64 %r6661, %r6662
  %r6664 = zext i1 %r6663 to i64
  store i64 %r6664, ptr %t6665
  %r6666 = load i64, ptr %t6665
  %r6667 = icmp ne i64 %r6666, 0
  store i64 zeroinitializer, ptr %t6668
  br i1 %r6667, label %L6669, label %L6671
L6669:
  %r6672 = load i64, ptr %t6657
  store i64 %r6672, ptr %t6673
  %r6674 = load i64, ptr %t6673
  %r6675 = load i64, ptr %t6566
  store i64 %r6675, ptr %t6676
  %r6677 = load i64, ptr %t6676
  store i64 0, ptr %t6678
  %r6679 = load i64, ptr %t6678
  %r6680 = load i64, ptr %t6673
  %r6681 = load i64, ptr %t6676
  %r6682 = load i64, ptr %t6678
  call void @tr_call2v(i64 %r6680, i64 %r6681, i64 %r6682)
  store i64 0, ptr %t6668
  br label %L6671
L6671:
  %r6683 = load i64, ptr %t6566
  store i64 %r6683, ptr %t6684
  %r6685 = load i64, ptr %t6684
  %r6686 = call i64 @rt_box_free(i64 %r6685)
  store i64 %r6686, ptr %t6687
  %r6688 = load i64, ptr %t6687
  ret i64 %r6688
}
define i64 @rt_set_hooks(i64 %a198,i64 %a199) {
entry:
  %t6689 = alloca i64
  %t6690 = alloca i64
  %t6691 = alloca i64
  %t6694 = alloca i64
  %t6697 = alloca i64
  %t6698 = alloca i64
  %t6701 = alloca i64
  %t6704 = alloca i64
  store i64 %a198, ptr %t6689
  store i64 %a199, ptr %t6690
  store i64 11, ptr %t6691
  %r6692 = load i64, ptr %t6691
  %r6693 = load i64, ptr %t6689
  store i64 %r6693, ptr %t6694
  %r6695 = load i64, ptr %t6694
  %r6696 = call i64 @rt_set_st(i64 %r6692,i64 %r6695)
  store i64 %r6696, ptr %t6697
  store i64 12, ptr %t6698
  %r6699 = load i64, ptr %t6698
  %r6700 = load i64, ptr %t6690
  store i64 %r6700, ptr %t6701
  %r6702 = load i64, ptr %t6701
  %r6703 = call i64 @rt_set_st(i64 %r6699,i64 %r6702)
  store i64 %r6703, ptr %t6704
  ret i64 0
}
define i64 @rt_export_enter(i64 %a200,i64 %a201) {
entry:
  %t6705 = alloca i64
  %t6706 = alloca i64
  %t6707 = alloca i64
  %t6710 = alloca i64
  %t6711 = alloca i64
  %t6716 = alloca i64
  %t6723 = alloca i64
  %t6719 = alloca i64
  %t6727 = alloca i64
  %t6730 = alloca i64
  %t6733 = alloca i64
  %t6734 = alloca i64
  store i64 %a200, ptr %t6705
  store i64 %a201, ptr %t6706
  store i64 11, ptr %t6707
  %r6708 = load i64, ptr %t6707
  %r6709 = call i64 @rt_st(i64 %r6708)
  store i64 %r6709, ptr %t6710
  store i64 0, ptr %t6711
  %r6712 = load i64, ptr %t6710
  %r6713 = load i64, ptr %t6711
  %r6714 = icmp ne i64 %r6712, %r6713
  %r6715 = zext i1 %r6714 to i64
  store i64 %r6715, ptr %t6716
  %r6717 = load i64, ptr %t6716
  %r6718 = icmp ne i64 %r6717, 0
  store i64 zeroinitializer, ptr %t6719
  br i1 %r6718, label %L6720, label %L6722
L6720:
  store i64 0, ptr %t6723
  %r6724 = load i64, ptr %t6723
  ret i64 %r6724
L6725:
  store i64 0, ptr %t6719
  br label %L6722
L6722:
  %r6726 = load i64, ptr %t6705
  store i64 %r6726, ptr %t6727
  %r6728 = load i64, ptr %t6727
  %r6729 = load i64, ptr %t6706
  store i64 %r6729, ptr %t6730
  %r6731 = load i64, ptr %t6730
  %r6732 = call i64 @rt_set_hooks(i64 %r6728,i64 %r6731)
  store i64 %r6732, ptr %t6733
  store i64 1, ptr %t6734
  %r6735 = load i64, ptr %t6734
  ret i64 %r6735
}
define i64 @rt_export_leave(i64 %a202) {
entry:
  %t6736 = alloca i64
  %t6738 = alloca i64
  %t6739 = alloca i64
  %t6744 = alloca i64
  %t6747 = alloca i64
  %t6752 = alloca i64
  %t6755 = alloca i64
  %t6756 = alloca i64
  %t6761 = alloca i64
  %t6763 = alloca i64
  %t6768 = alloca i64
  %t6771 = alloca i64
  %t6772 = alloca i64
  %t6777 = alloca i64
  %t6780 = alloca i64
  %t6785 = alloca i64
  %t6788 = alloca i64
  %t6789 = alloca i64
  %t6794 = alloca i64
  %t6803 = alloca i64
  %t6805 = alloca i64
  %t6807 = alloca i64
  %t6808 = alloca i64
  %t6813 = alloca i64
  %t6821 = alloca i64
  %t6816 = alloca i64
  %t6798 = alloca i64
  %t6824 = alloca i64
  %t6825 = alloca i64
  %t6827 = alloca i64
  %t6832 = alloca i64
  %t6833 = alloca i64
  %t6838 = alloca i64
  %t6842 = alloca i64
  %t6844 = alloca i64
  %t6847 = alloca i64
  %t6848 = alloca i64
  %t6852 = alloca i64
  store i64 %a202, ptr %t6736
  %r6737 = load i64, ptr %t6736
  store i64 %r6737, ptr %t6738
  store i64 0, ptr %t6739
  %r6740 = load i64, ptr %t6738
  %r6741 = load i64, ptr %t6739
  %r6742 = icmp eq i64 %r6740, %r6741
  %r6743 = zext i1 %r6742 to i64
  store i64 %r6743, ptr %t6744
  %r6745 = load i64, ptr %t6744
  %r6746 = icmp ne i64 %r6745, 0
  store i64 zeroinitializer, ptr %t6747
  br i1 %r6746, label %L6748, label %L6750
L6748:
  ret i64 0
L6751:
  store i64 0, ptr %t6747
  br label %L6750
L6750:
  store i64 4, ptr %t6752
  %r6753 = load i64, ptr %t6752
  %r6754 = call i64 @rt_st(i64 %r6753)
  store i64 %r6754, ptr %t6755
  store i64 0, ptr %t6756
  %r6757 = load i64, ptr %t6755
  %r6758 = load i64, ptr %t6756
  %r6759 = icmp ne i64 %r6757, %r6758
  %r6760 = zext i1 %r6759 to i64
  store i64 %r6760, ptr %t6761
  %r6762 = load i64, ptr %t6761
  store i64 %r6762, ptr %t6763
  %r6764 = load i64, ptr %t6763
  %r6765 = icmp ne i64 %r6764, 0
  br i1 %r6765, label %L6767, label %L6766
L6766:
  store i64 9, ptr %t6768
  %r6769 = load i64, ptr %t6768
  %r6770 = call i64 @rt_st(i64 %r6769)
  store i64 %r6770, ptr %t6771
  store i64 0, ptr %t6772
  %r6773 = load i64, ptr %t6771
  %r6774 = load i64, ptr %t6772
  %r6775 = icmp ne i64 %r6773, %r6774
  %r6776 = zext i1 %r6775 to i64
  store i64 %r6776, ptr %t6777
  %r6778 = load i64, ptr %t6777
  store i64 %r6778, ptr %t6763
  br label %L6767
L6767:
  %r6779 = load i64, ptr %t6763
  store i64 %r6779, ptr %t6780
  %r6781 = load i64, ptr %t6780
  %r6782 = icmp ne i64 %r6781, 0
  br i1 %r6782, label %L6784, label %L6783
L6783:
  store i64 10, ptr %t6785
  %r6786 = load i64, ptr %t6785
  %r6787 = call i64 @rt_st(i64 %r6786)
  store i64 %r6787, ptr %t6788
  store i64 0, ptr %t6789
  %r6790 = load i64, ptr %t6788
  %r6791 = load i64, ptr %t6789
  %r6792 = icmp ne i64 %r6790, %r6791
  %r6793 = zext i1 %r6792 to i64
  store i64 %r6793, ptr %t6794
  %r6795 = load i64, ptr %t6794
  store i64 %r6795, ptr %t6780
  br label %L6784
L6784:
  %r6796 = load i64, ptr %t6780
  %r6797 = icmp ne i64 %r6796, 0
  store i64 zeroinitializer, ptr %t6798
  br i1 %r6797, label %L6799, label %L6801
L6799:
  %r6802 = call i64 @tr_stats_wanted()
  store i64 %r6802, ptr %t6803
  %r6804 = load i64, ptr %t6803
  store i64 %r6804, ptr %t6805
  %r6806 = load i64, ptr %t6805
  store i64 %r6806, ptr %t6807
  store i64 0, ptr %t6808
  %r6809 = load i64, ptr %t6807
  %r6810 = load i64, ptr %t6808
  %r6811 = icmp ne i64 %r6809, %r6810
  %r6812 = zext i1 %r6811 to i64
  store i64 %r6812, ptr %t6813
  %r6814 = load i64, ptr %t6813
  %r6815 = icmp ne i64 %r6814, 0
  store i64 zeroinitializer, ptr %t6816
  br i1 %r6815, label %L6817, label %L6819
L6817:
  %r6820 = call i64 @rt_report_leak()
  store i64 %r6820, ptr %t6821
  store i64 0, ptr %t6816
  br label %L6819
L6819:
  %r6822 = load i64, ptr %t6816
  store i64 %r6822, ptr %t6798
  br label %L6801
L6801:
  %r6823 = call i64 @rt_free_tables()
  store i64 %r6823, ptr %t6824
  store i64 0, ptr %t6825
  %r6826 = load i64, ptr %t6825
  store i64 %r6826, ptr %t6827
  br label %L6828
L6828:
  %r6831 = load i64, ptr %t6827
  store i64 %r6831, ptr %t6832
  store i64 16, ptr %t6833
  %r6834 = load i64, ptr %t6832
  %r6835 = load i64, ptr %t6833
  %r6836 = icmp slt i64 %r6834, %r6835
  %r6837 = zext i1 %r6836 to i64
  store i64 %r6837, ptr %t6838
  %r6839 = load i64, ptr %t6838
  %r6840 = icmp ne i64 %r6839, 0
  br i1 %r6840, label %L6829, label %L6830
L6829:
  %r6841 = load i64, ptr %t6827
  store i64 %r6841, ptr %t6842
  %r6843 = load i64, ptr %t6842
  store i64 0, ptr %t6844
  %r6845 = load i64, ptr %t6844
  %r6846 = call i64 @rt_set_st(i64 %r6843,i64 %r6845)
  store i64 %r6846, ptr %t6847
  store i64 1, ptr %t6848
  %r6849 = load i64, ptr %t6827
  %r6850 = load i64, ptr %t6848
  %r6851 = call i64 @rt_add(i64 %r6849, i64 %r6850)
  store i64 %r6851, ptr %t6852
  %r6853 = load i64, ptr %t6852
  store i64 %r6853, ptr %t6827
  br label %L6828
L6830:
  ret i64 0
}
define i64 @rt_runtime_init() {
entry:
  %t6855 = alloca i64
  %t6857 = alloca i64
  %t6859 = alloca i64
  %t6860 = alloca i64
  %t6865 = alloca i64
  %t6872 = alloca i64
  %t6874 = alloca i64
  %t6877 = alloca i64
  %t6878 = alloca i64
  %t6880 = alloca i64
  %t6883 = alloca i64
  %t6868 = alloca i64
  %r6854 = call i64 @tr_stats_wanted()
  store i64 %r6854, ptr %t6855
  %r6856 = load i64, ptr %t6855
  store i64 %r6856, ptr %t6857
  %r6858 = load i64, ptr %t6857
  store i64 %r6858, ptr %t6859
  store i64 0, ptr %t6860
  %r6861 = load i64, ptr %t6859
  %r6862 = load i64, ptr %t6860
  %r6863 = icmp ne i64 %r6861, %r6862
  %r6864 = zext i1 %r6863 to i64
  store i64 %r6864, ptr %t6865
  %r6866 = load i64, ptr %t6865
  %r6867 = icmp ne i64 %r6866, 0
  store i64 zeroinitializer, ptr %t6868
  br i1 %r6867, label %L6869, label %L6871
L6869:
  store i64 13, ptr %t6872
  %r6873 = load i64, ptr %t6872
  store i64 1, ptr %t6874
  %r6875 = load i64, ptr %t6874
  %r6876 = call i64 @rt_set_st(i64 %r6873,i64 %r6875)
  store i64 %r6876, ptr %t6877
  store i64 3, ptr %t6878
  %r6879 = load i64, ptr %t6878
  store i64 1, ptr %t6880
  %r6881 = load i64, ptr %t6880
  %r6882 = call i64 @rt_set_shared(i64 %r6879,i64 %r6881)
  store i64 %r6882, ptr %t6883
  store i64 0, ptr %t6868
  br label %L6871
L6871:
  call void @tr_at_exit()
  ret i64 0
}
define i64 @rt_set_stats(i64 %a203) {
entry:
  %t6884 = alloca i64
  %t6885 = alloca i64
  %t6888 = alloca i64
  %t6891 = alloca i64
  store i64 %a203, ptr %t6884
  store i64 13, ptr %t6885
  %r6886 = load i64, ptr %t6885
  %r6887 = load i64, ptr %t6884
  store i64 %r6887, ptr %t6888
  %r6889 = load i64, ptr %t6888
  %r6890 = call i64 @rt_set_st(i64 %r6886,i64 %r6889)
  store i64 %r6890, ptr %t6891
  ret i64 0
}
define i64 @rt_runtime_finish() {
entry:
  %t6893 = alloca i64
  %t6894 = alloca i64
  %t6897 = alloca i64
  %t6898 = alloca i64
  %t6903 = alloca i64
  %t6906 = alloca i64
  %t6912 = alloca i64
  %t6913 = alloca i64
  %t6916 = alloca i64
  %t6919 = alloca i64
  %t6921 = alloca i64
  %t6922 = alloca i64
  %t6925 = alloca i64
  %t6928 = alloca i64
  %t6930 = alloca i64
  %t6931 = alloca i64
  %t6934 = alloca i64
  %t6937 = alloca i64
  %t6939 = alloca i64
  %t6940 = alloca i64
  %t6943 = alloca i64
  %t6946 = alloca i64
  %t6948 = alloca i64
  %t6949 = alloca i64
  %t6952 = alloca i64
  %t6955 = alloca i64
  %t6956 = alloca i64
  %t6959 = alloca i64
  %r6892 = call i64 @rt_clear_string_cache()
  store i64 %r6892, ptr %t6893
  store i64 13, ptr %t6894
  %r6895 = load i64, ptr %t6894
  %r6896 = call i64 @rt_st(i64 %r6895)
  store i64 %r6896, ptr %t6897
  store i64 0, ptr %t6898
  %r6899 = load i64, ptr %t6897
  %r6900 = load i64, ptr %t6898
  %r6901 = icmp eq i64 %r6899, %r6900
  %r6902 = zext i1 %r6901 to i64
  store i64 %r6902, ptr %t6903
  %r6904 = load i64, ptr %t6903
  %r6905 = icmp ne i64 %r6904, 0
  store i64 zeroinitializer, ptr %t6906
  br i1 %r6905, label %L6907, label %L6909
L6907:
  ret i64 0
L6910:
  store i64 0, ptr %t6906
  br label %L6909
L6909:
  %r6911 = call i64 @rt_m_stats_a()
  store i64 %r6911, ptr %t6912
  store i64 4, ptr %t6913
  %r6914 = load i64, ptr %t6913
  %r6915 = call i64 @rt_st(i64 %r6914)
  store i64 %r6915, ptr %t6916
  %r6917 = load i64, ptr %t6916
  %r6918 = call i64 @rt_err_int(i64 %r6917)
  store i64 %r6918, ptr %t6919
  %r6920 = call i64 @rt_m_stats_b()
  store i64 %r6920, ptr %t6921
  store i64 9, ptr %t6922
  %r6923 = load i64, ptr %t6922
  %r6924 = call i64 @rt_st(i64 %r6923)
  store i64 %r6924, ptr %t6925
  %r6926 = load i64, ptr %t6925
  %r6927 = call i64 @rt_err_int(i64 %r6926)
  store i64 %r6927, ptr %t6928
  %r6929 = call i64 @rt_m_stats_c()
  store i64 %r6929, ptr %t6930
  store i64 10, ptr %t6931
  %r6932 = load i64, ptr %t6931
  %r6933 = call i64 @rt_st(i64 %r6932)
  store i64 %r6933, ptr %t6934
  %r6935 = load i64, ptr %t6934
  %r6936 = call i64 @rt_err_int(i64 %r6935)
  store i64 %r6936, ptr %t6937
  %r6938 = call i64 @rt_m_stats_d()
  store i64 %r6938, ptr %t6939
  store i64 1, ptr %t6940
  %r6941 = load i64, ptr %t6940
  %r6942 = call i64 @rt_st(i64 %r6941)
  store i64 %r6942, ptr %t6943
  %r6944 = load i64, ptr %t6943
  %r6945 = call i64 @rt_err_int(i64 %r6944)
  store i64 %r6945, ptr %t6946
  %r6947 = call i64 @rt_m_stats_b()
  store i64 %r6947, ptr %t6948
  store i64 6, ptr %t6949
  %r6950 = load i64, ptr %t6949
  %r6951 = call i64 @rt_st(i64 %r6950)
  store i64 %r6951, ptr %t6952
  %r6953 = load i64, ptr %t6952
  %r6954 = call i64 @rt_err_int(i64 %r6953)
  store i64 %r6954, ptr %t6955
  store i64 10, ptr %t6956
  %r6957 = load i64, ptr %t6956
  %r6958 = call i64 @rt_err(i64 %r6957)
  store i64 %r6958, ptr %t6959
  ret i64 0
}
define i64 @rt_m_task_args() {
entry:
  %t6960 = alloca i64
  %t6963 = alloca i64
  %t6964 = alloca i64
  %t6967 = alloca i64
  %t6968 = alloca i64
  %t6971 = alloca i64
  %t6972 = alloca i64
  %t6975 = alloca i64
  %t6976 = alloca i64
  %t6979 = alloca i64
  %t6980 = alloca i64
  %t6983 = alloca i64
  %t6984 = alloca i64
  %t6987 = alloca i64
  %t6988 = alloca i64
  %t6991 = alloca i64
  %t6992 = alloca i64
  %t6995 = alloca i64
  %t6996 = alloca i64
  %t6999 = alloca i64
  %t7000 = alloca i64
  %t7003 = alloca i64
  %t7004 = alloca i64
  %t7007 = alloca i64
  %t7008 = alloca i64
  %t7011 = alloca i64
  %t7012 = alloca i64
  %t7015 = alloca i64
  %t7016 = alloca i64
  %t7019 = alloca i64
  %t7020 = alloca i64
  %t7023 = alloca i64
  %t7024 = alloca i64
  %t7027 = alloca i64
  %t7028 = alloca i64
  %t7031 = alloca i64
  %t7032 = alloca i64
  %t7035 = alloca i64
  %t7036 = alloca i64
  %t7039 = alloca i64
  %t7040 = alloca i64
  %t7043 = alloca i64
  %t7044 = alloca i64
  %t7047 = alloca i64
  %t7048 = alloca i64
  %t7051 = alloca i64
  %t7052 = alloca i64
  %t7055 = alloca i64
  %t7056 = alloca i64
  %t7059 = alloca i64
  %t7060 = alloca i64
  %t7063 = alloca i64
  %t7064 = alloca i64
  %t7067 = alloca i64
  store i64 105, ptr %t6960
  %r6961 = load i64, ptr %t6960
  %r6962 = call i64 @rt_err(i64 %r6961)
  store i64 %r6962, ptr %t6963
  store i64 110, ptr %t6964
  %r6965 = load i64, ptr %t6964
  %r6966 = call i64 @rt_err(i64 %r6965)
  store i64 %r6966, ptr %t6967
  store i64 118, ptr %t6968
  %r6969 = load i64, ptr %t6968
  %r6970 = call i64 @rt_err(i64 %r6969)
  store i64 %r6970, ptr %t6971
  store i64 97, ptr %t6972
  %r6973 = load i64, ptr %t6972
  %r6974 = call i64 @rt_err(i64 %r6973)
  store i64 %r6974, ptr %t6975
  store i64 108, ptr %t6976
  %r6977 = load i64, ptr %t6976
  %r6978 = call i64 @rt_err(i64 %r6977)
  store i64 %r6978, ptr %t6979
  store i64 105, ptr %t6980
  %r6981 = load i64, ptr %t6980
  %r6982 = call i64 @rt_err(i64 %r6981)
  store i64 %r6982, ptr %t6983
  store i64 100, ptr %t6984
  %r6985 = load i64, ptr %t6984
  %r6986 = call i64 @rt_err(i64 %r6985)
  store i64 %r6986, ptr %t6987
  store i64 32, ptr %t6988
  %r6989 = load i64, ptr %t6988
  %r6990 = call i64 @rt_err(i64 %r6989)
  store i64 %r6990, ptr %t6991
  store i64 116, ptr %t6992
  %r6993 = load i64, ptr %t6992
  %r6994 = call i64 @rt_err(i64 %r6993)
  store i64 %r6994, ptr %t6995
  store i64 97, ptr %t6996
  %r6997 = load i64, ptr %t6996
  %r6998 = call i64 @rt_err(i64 %r6997)
  store i64 %r6998, ptr %t6999
  store i64 115, ptr %t7000
  %r7001 = load i64, ptr %t7000
  %r7002 = call i64 @rt_err(i64 %r7001)
  store i64 %r7002, ptr %t7003
  store i64 107, ptr %t7004
  %r7005 = load i64, ptr %t7004
  %r7006 = call i64 @rt_err(i64 %r7005)
  store i64 %r7006, ptr %t7007
  store i64 32, ptr %t7008
  %r7009 = load i64, ptr %t7008
  %r7010 = call i64 @rt_err(i64 %r7009)
  store i64 %r7010, ptr %t7011
  store i64 97, ptr %t7012
  %r7013 = load i64, ptr %t7012
  %r7014 = call i64 @rt_err(i64 %r7013)
  store i64 %r7014, ptr %t7015
  store i64 114, ptr %t7016
  %r7017 = load i64, ptr %t7016
  %r7018 = call i64 @rt_err(i64 %r7017)
  store i64 %r7018, ptr %t7019
  store i64 103, ptr %t7020
  %r7021 = load i64, ptr %t7020
  %r7022 = call i64 @rt_err(i64 %r7021)
  store i64 %r7022, ptr %t7023
  store i64 117, ptr %t7024
  %r7025 = load i64, ptr %t7024
  %r7026 = call i64 @rt_err(i64 %r7025)
  store i64 %r7026, ptr %t7027
  store i64 109, ptr %t7028
  %r7029 = load i64, ptr %t7028
  %r7030 = call i64 @rt_err(i64 %r7029)
  store i64 %r7030, ptr %t7031
  store i64 101, ptr %t7032
  %r7033 = load i64, ptr %t7032
  %r7034 = call i64 @rt_err(i64 %r7033)
  store i64 %r7034, ptr %t7035
  store i64 110, ptr %t7036
  %r7037 = load i64, ptr %t7036
  %r7038 = call i64 @rt_err(i64 %r7037)
  store i64 %r7038, ptr %t7039
  store i64 116, ptr %t7040
  %r7041 = load i64, ptr %t7040
  %r7042 = call i64 @rt_err(i64 %r7041)
  store i64 %r7042, ptr %t7043
  store i64 32, ptr %t7044
  %r7045 = load i64, ptr %t7044
  %r7046 = call i64 @rt_err(i64 %r7045)
  store i64 %r7046, ptr %t7047
  store i64 97, ptr %t7048
  %r7049 = load i64, ptr %t7048
  %r7050 = call i64 @rt_err(i64 %r7049)
  store i64 %r7050, ptr %t7051
  store i64 114, ptr %t7052
  %r7053 = load i64, ptr %t7052
  %r7054 = call i64 @rt_err(i64 %r7053)
  store i64 %r7054, ptr %t7055
  store i64 114, ptr %t7056
  %r7057 = load i64, ptr %t7056
  %r7058 = call i64 @rt_err(i64 %r7057)
  store i64 %r7058, ptr %t7059
  store i64 97, ptr %t7060
  %r7061 = load i64, ptr %t7060
  %r7062 = call i64 @rt_err(i64 %r7061)
  store i64 %r7062, ptr %t7063
  store i64 121, ptr %t7064
  %r7065 = load i64, ptr %t7064
  %r7066 = call i64 @rt_err(i64 %r7065)
  store i64 %r7066, ptr %t7067
  ret i64 0
}
define i64 @rt_m_task_alloc() {
entry:
  %t7068 = alloca i64
  %t7071 = alloca i64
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
  store i64 116, ptr %t7068
  %r7069 = load i64, ptr %t7068
  %r7070 = call i64 @rt_err(i64 %r7069)
  store i64 %r7070, ptr %t7071
  store i64 97, ptr %t7072
  %r7073 = load i64, ptr %t7072
  %r7074 = call i64 @rt_err(i64 %r7073)
  store i64 %r7074, ptr %t7075
  store i64 115, ptr %t7076
  %r7077 = load i64, ptr %t7076
  %r7078 = call i64 @rt_err(i64 %r7077)
  store i64 %r7078, ptr %t7079
  store i64 107, ptr %t7080
  %r7081 = load i64, ptr %t7080
  %r7082 = call i64 @rt_err(i64 %r7081)
  store i64 %r7082, ptr %t7083
  store i64 32, ptr %t7084
  %r7085 = load i64, ptr %t7084
  %r7086 = call i64 @rt_err(i64 %r7085)
  store i64 %r7086, ptr %t7087
  store i64 97, ptr %t7088
  %r7089 = load i64, ptr %t7088
  %r7090 = call i64 @rt_err(i64 %r7089)
  store i64 %r7090, ptr %t7091
  store i64 108, ptr %t7092
  %r7093 = load i64, ptr %t7092
  %r7094 = call i64 @rt_err(i64 %r7093)
  store i64 %r7094, ptr %t7095
  store i64 108, ptr %t7096
  %r7097 = load i64, ptr %t7096
  %r7098 = call i64 @rt_err(i64 %r7097)
  store i64 %r7098, ptr %t7099
  store i64 111, ptr %t7100
  %r7101 = load i64, ptr %t7100
  %r7102 = call i64 @rt_err(i64 %r7101)
  store i64 %r7102, ptr %t7103
  store i64 99, ptr %t7104
  %r7105 = load i64, ptr %t7104
  %r7106 = call i64 @rt_err(i64 %r7105)
  store i64 %r7106, ptr %t7107
  store i64 97, ptr %t7108
  %r7109 = load i64, ptr %t7108
  %r7110 = call i64 @rt_err(i64 %r7109)
  store i64 %r7110, ptr %t7111
  store i64 116, ptr %t7112
  %r7113 = load i64, ptr %t7112
  %r7114 = call i64 @rt_err(i64 %r7113)
  store i64 %r7114, ptr %t7115
  store i64 105, ptr %t7116
  %r7117 = load i64, ptr %t7116
  %r7118 = call i64 @rt_err(i64 %r7117)
  store i64 %r7118, ptr %t7119
  store i64 111, ptr %t7120
  %r7121 = load i64, ptr %t7120
  %r7122 = call i64 @rt_err(i64 %r7121)
  store i64 %r7122, ptr %t7123
  store i64 110, ptr %t7124
  %r7125 = load i64, ptr %t7124
  %r7126 = call i64 @rt_err(i64 %r7125)
  store i64 %r7126, ptr %t7127
  store i64 32, ptr %t7128
  %r7129 = load i64, ptr %t7128
  %r7130 = call i64 @rt_err(i64 %r7129)
  store i64 %r7130, ptr %t7131
  store i64 102, ptr %t7132
  %r7133 = load i64, ptr %t7132
  %r7134 = call i64 @rt_err(i64 %r7133)
  store i64 %r7134, ptr %t7135
  store i64 97, ptr %t7136
  %r7137 = load i64, ptr %t7136
  %r7138 = call i64 @rt_err(i64 %r7137)
  store i64 %r7138, ptr %t7139
  store i64 105, ptr %t7140
  %r7141 = load i64, ptr %t7140
  %r7142 = call i64 @rt_err(i64 %r7141)
  store i64 %r7142, ptr %t7143
  store i64 108, ptr %t7144
  %r7145 = load i64, ptr %t7144
  %r7146 = call i64 @rt_err(i64 %r7145)
  store i64 %r7146, ptr %t7147
  store i64 101, ptr %t7148
  %r7149 = load i64, ptr %t7148
  %r7150 = call i64 @rt_err(i64 %r7149)
  store i64 %r7150, ptr %t7151
  store i64 100, ptr %t7152
  %r7153 = load i64, ptr %t7152
  %r7154 = call i64 @rt_err(i64 %r7153)
  store i64 %r7154, ptr %t7155
  ret i64 0
}
define i64 @rt_m_task_input() {
entry:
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
  %t7268 = alloca i64
  %t7271 = alloca i64
  %t7272 = alloca i64
  %t7275 = alloca i64
  %t7276 = alloca i64
  %t7279 = alloca i64
  store i64 116, ptr %t7156
  %r7157 = load i64, ptr %t7156
  %r7158 = call i64 @rt_err(i64 %r7157)
  store i64 %r7158, ptr %t7159
  store i64 97, ptr %t7160
  %r7161 = load i64, ptr %t7160
  %r7162 = call i64 @rt_err(i64 %r7161)
  store i64 %r7162, ptr %t7163
  store i64 115, ptr %t7164
  %r7165 = load i64, ptr %t7164
  %r7166 = call i64 @rt_err(i64 %r7165)
  store i64 %r7166, ptr %t7167
  store i64 107, ptr %t7168
  %r7169 = load i64, ptr %t7168
  %r7170 = call i64 @rt_err(i64 %r7169)
  store i64 %r7170, ptr %t7171
  store i64 32, ptr %t7172
  %r7173 = load i64, ptr %t7172
  %r7174 = call i64 @rt_err(i64 %r7173)
  store i64 %r7174, ptr %t7175
  store i64 97, ptr %t7176
  %r7177 = load i64, ptr %t7176
  %r7178 = call i64 @rt_err(i64 %r7177)
  store i64 %r7178, ptr %t7179
  store i64 114, ptr %t7180
  %r7181 = load i64, ptr %t7180
  %r7182 = call i64 @rt_err(i64 %r7181)
  store i64 %r7182, ptr %t7183
  store i64 103, ptr %t7184
  %r7185 = load i64, ptr %t7184
  %r7186 = call i64 @rt_err(i64 %r7185)
  store i64 %r7186, ptr %t7187
  store i64 117, ptr %t7188
  %r7189 = load i64, ptr %t7188
  %r7190 = call i64 @rt_err(i64 %r7189)
  store i64 %r7190, ptr %t7191
  store i64 109, ptr %t7192
  %r7193 = load i64, ptr %t7192
  %r7194 = call i64 @rt_err(i64 %r7193)
  store i64 %r7194, ptr %t7195
  store i64 101, ptr %t7196
  %r7197 = load i64, ptr %t7196
  %r7198 = call i64 @rt_err(i64 %r7197)
  store i64 %r7198, ptr %t7199
  store i64 110, ptr %t7200
  %r7201 = load i64, ptr %t7200
  %r7202 = call i64 @rt_err(i64 %r7201)
  store i64 %r7202, ptr %t7203
  store i64 116, ptr %t7204
  %r7205 = load i64, ptr %t7204
  %r7206 = call i64 @rt_err(i64 %r7205)
  store i64 %r7206, ptr %t7207
  store i64 32, ptr %t7208
  %r7209 = load i64, ptr %t7208
  %r7210 = call i64 @rt_err(i64 %r7209)
  store i64 %r7210, ptr %t7211
  store i64 97, ptr %t7212
  %r7213 = load i64, ptr %t7212
  %r7214 = call i64 @rt_err(i64 %r7213)
  store i64 %r7214, ptr %t7215
  store i64 108, ptr %t7216
  %r7217 = load i64, ptr %t7216
  %r7218 = call i64 @rt_err(i64 %r7217)
  store i64 %r7218, ptr %t7219
  store i64 108, ptr %t7220
  %r7221 = load i64, ptr %t7220
  %r7222 = call i64 @rt_err(i64 %r7221)
  store i64 %r7222, ptr %t7223
  store i64 111, ptr %t7224
  %r7225 = load i64, ptr %t7224
  %r7226 = call i64 @rt_err(i64 %r7225)
  store i64 %r7226, ptr %t7227
  store i64 99, ptr %t7228
  %r7229 = load i64, ptr %t7228
  %r7230 = call i64 @rt_err(i64 %r7229)
  store i64 %r7230, ptr %t7231
  store i64 97, ptr %t7232
  %r7233 = load i64, ptr %t7232
  %r7234 = call i64 @rt_err(i64 %r7233)
  store i64 %r7234, ptr %t7235
  store i64 116, ptr %t7236
  %r7237 = load i64, ptr %t7236
  %r7238 = call i64 @rt_err(i64 %r7237)
  store i64 %r7238, ptr %t7239
  store i64 105, ptr %t7240
  %r7241 = load i64, ptr %t7240
  %r7242 = call i64 @rt_err(i64 %r7241)
  store i64 %r7242, ptr %t7243
  store i64 111, ptr %t7244
  %r7245 = load i64, ptr %t7244
  %r7246 = call i64 @rt_err(i64 %r7245)
  store i64 %r7246, ptr %t7247
  store i64 110, ptr %t7248
  %r7249 = load i64, ptr %t7248
  %r7250 = call i64 @rt_err(i64 %r7249)
  store i64 %r7250, ptr %t7251
  store i64 32, ptr %t7252
  %r7253 = load i64, ptr %t7252
  %r7254 = call i64 @rt_err(i64 %r7253)
  store i64 %r7254, ptr %t7255
  store i64 102, ptr %t7256
  %r7257 = load i64, ptr %t7256
  %r7258 = call i64 @rt_err(i64 %r7257)
  store i64 %r7258, ptr %t7259
  store i64 97, ptr %t7260
  %r7261 = load i64, ptr %t7260
  %r7262 = call i64 @rt_err(i64 %r7261)
  store i64 %r7262, ptr %t7263
  store i64 105, ptr %t7264
  %r7265 = load i64, ptr %t7264
  %r7266 = call i64 @rt_err(i64 %r7265)
  store i64 %r7266, ptr %t7267
  store i64 108, ptr %t7268
  %r7269 = load i64, ptr %t7268
  %r7270 = call i64 @rt_err(i64 %r7269)
  store i64 %r7270, ptr %t7271
  store i64 101, ptr %t7272
  %r7273 = load i64, ptr %t7272
  %r7274 = call i64 @rt_err(i64 %r7273)
  store i64 %r7274, ptr %t7275
  store i64 100, ptr %t7276
  %r7277 = load i64, ptr %t7276
  %r7278 = call i64 @rt_err(i64 %r7277)
  store i64 %r7278, ptr %t7279
  ret i64 0
}
define i64 @rt_m_task_start() {
entry:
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
  store i64 119, ptr %t7280
  %r7281 = load i64, ptr %t7280
  %r7282 = call i64 @rt_err(i64 %r7281)
  store i64 %r7282, ptr %t7283
  store i64 111, ptr %t7284
  %r7285 = load i64, ptr %t7284
  %r7286 = call i64 @rt_err(i64 %r7285)
  store i64 %r7286, ptr %t7287
  store i64 114, ptr %t7288
  %r7289 = load i64, ptr %t7288
  %r7290 = call i64 @rt_err(i64 %r7289)
  store i64 %r7290, ptr %t7291
  store i64 107, ptr %t7292
  %r7293 = load i64, ptr %t7292
  %r7294 = call i64 @rt_err(i64 %r7293)
  store i64 %r7294, ptr %t7295
  store i64 101, ptr %t7296
  %r7297 = load i64, ptr %t7296
  %r7298 = call i64 @rt_err(i64 %r7297)
  store i64 %r7298, ptr %t7299
  store i64 114, ptr %t7300
  %r7301 = load i64, ptr %t7300
  %r7302 = call i64 @rt_err(i64 %r7301)
  store i64 %r7302, ptr %t7303
  store i64 32, ptr %t7304
  %r7305 = load i64, ptr %t7304
  %r7306 = call i64 @rt_err(i64 %r7305)
  store i64 %r7306, ptr %t7307
  store i64 99, ptr %t7308
  %r7309 = load i64, ptr %t7308
  %r7310 = call i64 @rt_err(i64 %r7309)
  store i64 %r7310, ptr %t7311
  store i64 114, ptr %t7312
  %r7313 = load i64, ptr %t7312
  %r7314 = call i64 @rt_err(i64 %r7313)
  store i64 %r7314, ptr %t7315
  store i64 101, ptr %t7316
  %r7317 = load i64, ptr %t7316
  %r7318 = call i64 @rt_err(i64 %r7317)
  store i64 %r7318, ptr %t7319
  store i64 97, ptr %t7320
  %r7321 = load i64, ptr %t7320
  %r7322 = call i64 @rt_err(i64 %r7321)
  store i64 %r7322, ptr %t7323
  store i64 116, ptr %t7324
  %r7325 = load i64, ptr %t7324
  %r7326 = call i64 @rt_err(i64 %r7325)
  store i64 %r7326, ptr %t7327
  store i64 105, ptr %t7328
  %r7329 = load i64, ptr %t7328
  %r7330 = call i64 @rt_err(i64 %r7329)
  store i64 %r7330, ptr %t7331
  store i64 111, ptr %t7332
  %r7333 = load i64, ptr %t7332
  %r7334 = call i64 @rt_err(i64 %r7333)
  store i64 %r7334, ptr %t7335
  store i64 110, ptr %t7336
  %r7337 = load i64, ptr %t7336
  %r7338 = call i64 @rt_err(i64 %r7337)
  store i64 %r7338, ptr %t7339
  store i64 32, ptr %t7340
  %r7341 = load i64, ptr %t7340
  %r7342 = call i64 @rt_err(i64 %r7341)
  store i64 %r7342, ptr %t7343
  store i64 102, ptr %t7344
  %r7345 = load i64, ptr %t7344
  %r7346 = call i64 @rt_err(i64 %r7345)
  store i64 %r7346, ptr %t7347
  store i64 97, ptr %t7348
  %r7349 = load i64, ptr %t7348
  %r7350 = call i64 @rt_err(i64 %r7349)
  store i64 %r7350, ptr %t7351
  store i64 105, ptr %t7352
  %r7353 = load i64, ptr %t7352
  %r7354 = call i64 @rt_err(i64 %r7353)
  store i64 %r7354, ptr %t7355
  store i64 108, ptr %t7356
  %r7357 = load i64, ptr %t7356
  %r7358 = call i64 @rt_err(i64 %r7357)
  store i64 %r7358, ptr %t7359
  store i64 101, ptr %t7360
  %r7361 = load i64, ptr %t7360
  %r7362 = call i64 @rt_err(i64 %r7361)
  store i64 %r7362, ptr %t7363
  store i64 100, ptr %t7364
  %r7365 = load i64, ptr %t7364
  %r7366 = call i64 @rt_err(i64 %r7365)
  store i64 %r7366, ptr %t7367
  ret i64 0
}
define i64 @rt_m_task_join() {
entry:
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
  store i64 106, ptr %t7368
  %r7369 = load i64, ptr %t7368
  %r7370 = call i64 @rt_err(i64 %r7369)
  store i64 %r7370, ptr %t7371
  store i64 111, ptr %t7372
  %r7373 = load i64, ptr %t7372
  %r7374 = call i64 @rt_err(i64 %r7373)
  store i64 %r7374, ptr %t7375
  store i64 105, ptr %t7376
  %r7377 = load i64, ptr %t7376
  %r7378 = call i64 @rt_err(i64 %r7377)
  store i64 %r7378, ptr %t7379
  store i64 110, ptr %t7380
  %r7381 = load i64, ptr %t7380
  %r7382 = call i64 @rt_err(i64 %r7381)
  store i64 %r7382, ptr %t7383
  store i64 32, ptr %t7384
  %r7385 = load i64, ptr %t7384
  %r7386 = call i64 @rt_err(i64 %r7385)
  store i64 %r7386, ptr %t7387
  store i64 102, ptr %t7388
  %r7389 = load i64, ptr %t7388
  %r7390 = call i64 @rt_err(i64 %r7389)
  store i64 %r7390, ptr %t7391
  store i64 97, ptr %t7392
  %r7393 = load i64, ptr %t7392
  %r7394 = call i64 @rt_err(i64 %r7393)
  store i64 %r7394, ptr %t7395
  store i64 105, ptr %t7396
  %r7397 = load i64, ptr %t7396
  %r7398 = call i64 @rt_err(i64 %r7397)
  store i64 %r7398, ptr %t7399
  store i64 108, ptr %t7400
  %r7401 = load i64, ptr %t7400
  %r7402 = call i64 @rt_err(i64 %r7401)
  store i64 %r7402, ptr %t7403
  store i64 101, ptr %t7404
  %r7405 = load i64, ptr %t7404
  %r7406 = call i64 @rt_err(i64 %r7405)
  store i64 %r7406, ptr %t7407
  store i64 100, ptr %t7408
  %r7409 = load i64, ptr %t7408
  %r7410 = call i64 @rt_err(i64 %r7409)
  store i64 %r7410, ptr %t7411
  ret i64 0
}
define i64 @rt_m_sig_alloc() {
entry:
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
  store i64 115, ptr %t7412
  %r7413 = load i64, ptr %t7412
  %r7414 = call i64 @rt_err(i64 %r7413)
  store i64 %r7414, ptr %t7415
  store i64 105, ptr %t7416
  %r7417 = load i64, ptr %t7416
  %r7418 = call i64 @rt_err(i64 %r7417)
  store i64 %r7418, ptr %t7419
  store i64 103, ptr %t7420
  %r7421 = load i64, ptr %t7420
  %r7422 = call i64 @rt_err(i64 %r7421)
  store i64 %r7422, ptr %t7423
  store i64 110, ptr %t7424
  %r7425 = load i64, ptr %t7424
  %r7426 = call i64 @rt_err(i64 %r7425)
  store i64 %r7426, ptr %t7427
  store i64 97, ptr %t7428
  %r7429 = load i64, ptr %t7428
  %r7430 = call i64 @rt_err(i64 %r7429)
  store i64 %r7430, ptr %t7431
  store i64 108, ptr %t7432
  %r7433 = load i64, ptr %t7432
  %r7434 = call i64 @rt_err(i64 %r7433)
  store i64 %r7434, ptr %t7435
  store i64 32, ptr %t7436
  %r7437 = load i64, ptr %t7436
  %r7438 = call i64 @rt_err(i64 %r7437)
  store i64 %r7438, ptr %t7439
  store i64 97, ptr %t7440
  %r7441 = load i64, ptr %t7440
  %r7442 = call i64 @rt_err(i64 %r7441)
  store i64 %r7442, ptr %t7443
  store i64 108, ptr %t7444
  %r7445 = load i64, ptr %t7444
  %r7446 = call i64 @rt_err(i64 %r7445)
  store i64 %r7446, ptr %t7447
  store i64 108, ptr %t7448
  %r7449 = load i64, ptr %t7448
  %r7450 = call i64 @rt_err(i64 %r7449)
  store i64 %r7450, ptr %t7451
  store i64 111, ptr %t7452
  %r7453 = load i64, ptr %t7452
  %r7454 = call i64 @rt_err(i64 %r7453)
  store i64 %r7454, ptr %t7455
  store i64 99, ptr %t7456
  %r7457 = load i64, ptr %t7456
  %r7458 = call i64 @rt_err(i64 %r7457)
  store i64 %r7458, ptr %t7459
  store i64 97, ptr %t7460
  %r7461 = load i64, ptr %t7460
  %r7462 = call i64 @rt_err(i64 %r7461)
  store i64 %r7462, ptr %t7463
  store i64 116, ptr %t7464
  %r7465 = load i64, ptr %t7464
  %r7466 = call i64 @rt_err(i64 %r7465)
  store i64 %r7466, ptr %t7467
  store i64 105, ptr %t7468
  %r7469 = load i64, ptr %t7468
  %r7470 = call i64 @rt_err(i64 %r7469)
  store i64 %r7470, ptr %t7471
  store i64 111, ptr %t7472
  %r7473 = load i64, ptr %t7472
  %r7474 = call i64 @rt_err(i64 %r7473)
  store i64 %r7474, ptr %t7475
  store i64 110, ptr %t7476
  %r7477 = load i64, ptr %t7476
  %r7478 = call i64 @rt_err(i64 %r7477)
  store i64 %r7478, ptr %t7479
  store i64 32, ptr %t7480
  %r7481 = load i64, ptr %t7480
  %r7482 = call i64 @rt_err(i64 %r7481)
  store i64 %r7482, ptr %t7483
  store i64 102, ptr %t7484
  %r7485 = load i64, ptr %t7484
  %r7486 = call i64 @rt_err(i64 %r7485)
  store i64 %r7486, ptr %t7487
  store i64 97, ptr %t7488
  %r7489 = load i64, ptr %t7488
  %r7490 = call i64 @rt_err(i64 %r7489)
  store i64 %r7490, ptr %t7491
  store i64 105, ptr %t7492
  %r7493 = load i64, ptr %t7492
  %r7494 = call i64 @rt_err(i64 %r7493)
  store i64 %r7494, ptr %t7495
  store i64 108, ptr %t7496
  %r7497 = load i64, ptr %t7496
  %r7498 = call i64 @rt_err(i64 %r7497)
  store i64 %r7498, ptr %t7499
  store i64 101, ptr %t7500
  %r7501 = load i64, ptr %t7500
  %r7502 = call i64 @rt_err(i64 %r7501)
  store i64 %r7502, ptr %t7503
  store i64 100, ptr %t7504
  %r7505 = load i64, ptr %t7504
  %r7506 = call i64 @rt_err(i64 %r7505)
  store i64 %r7506, ptr %t7507
  ret i64 0
}
define i64 @rt_m_sig_wait() {
entry:
  %t7508 = alloca i64
  %t7511 = alloca i64
  %t7512 = alloca i64
  %t7515 = alloca i64
  %t7516 = alloca i64
  %t7519 = alloca i64
  %t7520 = alloca i64
  %t7523 = alloca i64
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
  store i64 115, ptr %t7508
  %r7509 = load i64, ptr %t7508
  %r7510 = call i64 @rt_err(i64 %r7509)
  store i64 %r7510, ptr %t7511
  store i64 105, ptr %t7512
  %r7513 = load i64, ptr %t7512
  %r7514 = call i64 @rt_err(i64 %r7513)
  store i64 %r7514, ptr %t7515
  store i64 103, ptr %t7516
  %r7517 = load i64, ptr %t7516
  %r7518 = call i64 @rt_err(i64 %r7517)
  store i64 %r7518, ptr %t7519
  store i64 110, ptr %t7520
  %r7521 = load i64, ptr %t7520
  %r7522 = call i64 @rt_err(i64 %r7521)
  store i64 %r7522, ptr %t7523
  store i64 97, ptr %t7524
  %r7525 = load i64, ptr %t7524
  %r7526 = call i64 @rt_err(i64 %r7525)
  store i64 %r7526, ptr %t7527
  store i64 108, ptr %t7528
  %r7529 = load i64, ptr %t7528
  %r7530 = call i64 @rt_err(i64 %r7529)
  store i64 %r7530, ptr %t7531
  store i64 32, ptr %t7532
  %r7533 = load i64, ptr %t7532
  %r7534 = call i64 @rt_err(i64 %r7533)
  store i64 %r7534, ptr %t7535
  store i64 119, ptr %t7536
  %r7537 = load i64, ptr %t7536
  %r7538 = call i64 @rt_err(i64 %r7537)
  store i64 %r7538, ptr %t7539
  store i64 97, ptr %t7540
  %r7541 = load i64, ptr %t7540
  %r7542 = call i64 @rt_err(i64 %r7541)
  store i64 %r7542, ptr %t7543
  store i64 105, ptr %t7544
  %r7545 = load i64, ptr %t7544
  %r7546 = call i64 @rt_err(i64 %r7545)
  store i64 %r7546, ptr %t7547
  store i64 116, ptr %t7548
  %r7549 = load i64, ptr %t7548
  %r7550 = call i64 @rt_err(i64 %r7549)
  store i64 %r7550, ptr %t7551
  store i64 32, ptr %t7552
  %r7553 = load i64, ptr %t7552
  %r7554 = call i64 @rt_err(i64 %r7553)
  store i64 %r7554, ptr %t7555
  store i64 102, ptr %t7556
  %r7557 = load i64, ptr %t7556
  %r7558 = call i64 @rt_err(i64 %r7557)
  store i64 %r7558, ptr %t7559
  store i64 97, ptr %t7560
  %r7561 = load i64, ptr %t7560
  %r7562 = call i64 @rt_err(i64 %r7561)
  store i64 %r7562, ptr %t7563
  store i64 105, ptr %t7564
  %r7565 = load i64, ptr %t7564
  %r7566 = call i64 @rt_err(i64 %r7565)
  store i64 %r7566, ptr %t7567
  store i64 108, ptr %t7568
  %r7569 = load i64, ptr %t7568
  %r7570 = call i64 @rt_err(i64 %r7569)
  store i64 %r7570, ptr %t7571
  store i64 101, ptr %t7572
  %r7573 = load i64, ptr %t7572
  %r7574 = call i64 @rt_err(i64 %r7573)
  store i64 %r7574, ptr %t7575
  store i64 100, ptr %t7576
  %r7577 = load i64, ptr %t7576
  %r7578 = call i64 @rt_err(i64 %r7577)
  store i64 %r7578, ptr %t7579
  ret i64 0
}
define i64 @rt_m_task_leak() {
entry:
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
  %t7692 = alloca i64
  %t7695 = alloca i64
  %t7696 = alloca i64
  %t7699 = alloca i64
  %t7700 = alloca i64
  %t7703 = alloca i64
  store i64 116, ptr %t7580
  %r7581 = load i64, ptr %t7580
  %r7582 = call i64 @rt_err(i64 %r7581)
  store i64 %r7582, ptr %t7583
  store i64 114, ptr %t7584
  %r7585 = load i64, ptr %t7584
  %r7586 = call i64 @rt_err(i64 %r7585)
  store i64 %r7586, ptr %t7587
  store i64 97, ptr %t7588
  %r7589 = load i64, ptr %t7588
  %r7590 = call i64 @rt_err(i64 %r7589)
  store i64 %r7590, ptr %t7591
  store i64 105, ptr %t7592
  %r7593 = load i64, ptr %t7592
  %r7594 = call i64 @rt_err(i64 %r7593)
  store i64 %r7594, ptr %t7595
  store i64 110, ptr %t7596
  %r7597 = load i64, ptr %t7596
  %r7598 = call i64 @rt_err(i64 %r7597)
  store i64 %r7598, ptr %t7599
  store i64 45, ptr %t7600
  %r7601 = load i64, ptr %t7600
  %r7602 = call i64 @rt_err(i64 %r7601)
  store i64 %r7602, ptr %t7603
  store i64 115, ptr %t7604
  %r7605 = load i64, ptr %t7604
  %r7606 = call i64 @rt_err(i64 %r7605)
  store i64 %r7606, ptr %t7607
  store i64 116, ptr %t7608
  %r7609 = load i64, ptr %t7608
  %r7610 = call i64 @rt_err(i64 %r7609)
  store i64 %r7610, ptr %t7611
  store i64 97, ptr %t7612
  %r7613 = load i64, ptr %t7612
  %r7614 = call i64 @rt_err(i64 %r7613)
  store i64 %r7614, ptr %t7615
  store i64 116, ptr %t7616
  %r7617 = load i64, ptr %t7616
  %r7618 = call i64 @rt_err(i64 %r7617)
  store i64 %r7618, ptr %t7619
  store i64 115, ptr %t7620
  %r7621 = load i64, ptr %t7620
  %r7622 = call i64 @rt_err(i64 %r7621)
  store i64 %r7622, ptr %t7623
  store i64 58, ptr %t7624
  %r7625 = load i64, ptr %t7624
  %r7626 = call i64 @rt_err(i64 %r7625)
  store i64 %r7626, ptr %t7627
  store i64 32, ptr %t7628
  %r7629 = load i64, ptr %t7628
  %r7630 = call i64 @rt_err(i64 %r7629)
  store i64 %r7630, ptr %t7631
  store i64 116, ptr %t7632
  %r7633 = load i64, ptr %t7632
  %r7634 = call i64 @rt_err(i64 %r7633)
  store i64 %r7634, ptr %t7635
  store i64 97, ptr %t7636
  %r7637 = load i64, ptr %t7636
  %r7638 = call i64 @rt_err(i64 %r7637)
  store i64 %r7638, ptr %t7639
  store i64 115, ptr %t7640
  %r7641 = load i64, ptr %t7640
  %r7642 = call i64 @rt_err(i64 %r7641)
  store i64 %r7642, ptr %t7643
  store i64 107, ptr %t7644
  %r7645 = load i64, ptr %t7644
  %r7646 = call i64 @rt_err(i64 %r7645)
  store i64 %r7646, ptr %t7647
  store i64 32, ptr %t7648
  %r7649 = load i64, ptr %t7648
  %r7650 = call i64 @rt_err(i64 %r7649)
  store i64 %r7650, ptr %t7651
  store i64 108, ptr %t7652
  %r7653 = load i64, ptr %t7652
  %r7654 = call i64 @rt_err(i64 %r7653)
  store i64 %r7654, ptr %t7655
  store i64 101, ptr %t7656
  %r7657 = load i64, ptr %t7656
  %r7658 = call i64 @rt_err(i64 %r7657)
  store i64 %r7658, ptr %t7659
  store i64 97, ptr %t7660
  %r7661 = load i64, ptr %t7660
  %r7662 = call i64 @rt_err(i64 %r7661)
  store i64 %r7662, ptr %t7663
  store i64 107, ptr %t7664
  %r7665 = load i64, ptr %t7664
  %r7666 = call i64 @rt_err(i64 %r7665)
  store i64 %r7666, ptr %t7667
  store i64 32, ptr %t7668
  %r7669 = load i64, ptr %t7668
  %r7670 = call i64 @rt_err(i64 %r7669)
  store i64 %r7670, ptr %t7671
  store i64 115, ptr %t7672
  %r7673 = load i64, ptr %t7672
  %r7674 = call i64 @rt_err(i64 %r7673)
  store i64 %r7674, ptr %t7675
  store i64 116, ptr %t7676
  %r7677 = load i64, ptr %t7676
  %r7678 = call i64 @rt_err(i64 %r7677)
  store i64 %r7678, ptr %t7679
  store i64 114, ptr %t7680
  %r7681 = load i64, ptr %t7680
  %r7682 = call i64 @rt_err(i64 %r7681)
  store i64 %r7682, ptr %t7683
  store i64 105, ptr %t7684
  %r7685 = load i64, ptr %t7684
  %r7686 = call i64 @rt_err(i64 %r7685)
  store i64 %r7686, ptr %t7687
  store i64 110, ptr %t7688
  %r7689 = load i64, ptr %t7688
  %r7690 = call i64 @rt_err(i64 %r7689)
  store i64 %r7690, ptr %t7691
  store i64 103, ptr %t7692
  %r7693 = load i64, ptr %t7692
  %r7694 = call i64 @rt_err(i64 %r7693)
  store i64 %r7694, ptr %t7695
  store i64 115, ptr %t7696
  %r7697 = load i64, ptr %t7696
  %r7698 = call i64 @rt_err(i64 %r7697)
  store i64 %r7698, ptr %t7699
  store i64 61, ptr %t7700
  %r7701 = load i64, ptr %t7700
  %r7702 = call i64 @rt_err(i64 %r7701)
  store i64 %r7702, ptr %t7703
  ret i64 0
}
define i64 @rt_task_fail() {
entry:
  %t7705 = alloca i64
  %r7704 = call i64 @rt_die()
  store i64 %r7704, ptr %t7705
  %r7706 = load i64, ptr %t7705
  ret i64 %r7706
}
define i64 @rt_shared(i64 %a204) {
entry:
  %t7707 = alloca i64
  %t7709 = alloca i64
  %t7711 = alloca i64
  %t7713 = alloca i64
  %t7716 = alloca i64
  %t7719 = alloca i64
  %t7722 = alloca i64
  store i64 %a204, ptr %t7707
  %r7708 = call i64 @tr_shared()
  store i64 %r7708, ptr %t7709
  %r7710 = load i64, ptr %t7709
  store i64 %r7710, ptr %t7711
  %r7712 = load i64, ptr %t7711
  store i64 %r7712, ptr %t7713
  %r7714 = load i64, ptr %t7713
  %r7715 = load i64, ptr %t7707
  store i64 %r7715, ptr %t7716
  %r7717 = load i64, ptr %t7716
  %r7718 = call i64 @rt_at(i64 %r7714,i64 %r7717)
  store i64 %r7718, ptr %t7719
  %r7720 = load i64, ptr %t7719
  %r7721 = call i64 @rt_peek(i64 %r7720)
  store i64 %r7721, ptr %t7722
  %r7723 = load i64, ptr %t7722
  ret i64 %r7723
}
define i64 @rt_set_shared(i64 %a205,i64 %a206) {
entry:
  %t7724 = alloca i64
  %t7725 = alloca i64
  %t7727 = alloca i64
  %t7729 = alloca i64
  %t7731 = alloca i64
  %t7734 = alloca i64
  %t7737 = alloca i64
  %t7740 = alloca i64
  %t7743 = alloca i64
  store i64 %a205, ptr %t7724
  store i64 %a206, ptr %t7725
  %r7726 = call i64 @tr_shared()
  store i64 %r7726, ptr %t7727
  %r7728 = load i64, ptr %t7727
  store i64 %r7728, ptr %t7729
  %r7730 = load i64, ptr %t7729
  store i64 %r7730, ptr %t7731
  %r7732 = load i64, ptr %t7731
  %r7733 = load i64, ptr %t7724
  store i64 %r7733, ptr %t7734
  %r7735 = load i64, ptr %t7734
  %r7736 = call i64 @rt_at(i64 %r7732,i64 %r7735)
  store i64 %r7736, ptr %t7737
  %r7738 = load i64, ptr %t7737
  %r7739 = load i64, ptr %t7725
  store i64 %r7739, ptr %t7740
  %r7741 = load i64, ptr %t7740
  %r7742 = call i64 @rt_poke(i64 %r7738,i64 %r7741)
  store i64 %r7742, ptr %t7743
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
  %t7744 = alloca i64
  %t7747 = alloca i64
  %t7748 = alloca i64
  %t7753 = alloca i64
  %t7760 = alloca i64
  %t7762 = alloca i64
  %t7765 = alloca i64
  %t7756 = alloca i64
  store i64 2, ptr %t7744
  %r7745 = load i64, ptr %t7744
  %r7746 = call i64 @rt_shared(i64 %r7745)
  store i64 %r7746, ptr %t7747
  store i64 0, ptr %t7748
  %r7749 = load i64, ptr %t7747
  %r7750 = load i64, ptr %t7748
  %r7751 = icmp eq i64 %r7749, %r7750
  %r7752 = zext i1 %r7751 to i64
  store i64 %r7752, ptr %t7753
  %r7754 = load i64, ptr %t7753
  %r7755 = icmp ne i64 %r7754, 0
  store i64 zeroinitializer, ptr %t7756
  br i1 %r7755, label %L7757, label %L7759
L7757:
  call void @tr_sync_init()
  store i64 2, ptr %t7760
  %r7761 = load i64, ptr %t7760
  store i64 1, ptr %t7762
  %r7763 = load i64, ptr %t7762
  %r7764 = call i64 @rt_set_shared(i64 %r7761,i64 %r7763)
  store i64 %r7764, ptr %t7765
  store i64 0, ptr %t7756
  br label %L7759
L7759:
  %r7766 = load i64, ptr %t7756
  ret i64 %r7766
}
define i64 @rt_task_spawn(i64 %a207,i64 %a208,i64 %a209) {
entry:
  %t7767 = alloca i64
  %t7768 = alloca i64
  %t7769 = alloca i64
  %t7771 = alloca i64
  %t7772 = alloca i64
  %t7777 = alloca i64
  %t7779 = alloca i64
  %t7785 = alloca i64
  %t7786 = alloca i64
  %t7791 = alloca i64
  %t7794 = alloca i64
  %t7800 = alloca i64
  %t7801 = alloca i64
  %t7806 = alloca i64
  %t7808 = alloca i64
  %t7814 = alloca i64
  %t7815 = alloca i64
  %t7820 = alloca i64
  %t7830 = alloca i64
  %t7832 = alloca i64
  %t7834 = alloca i64
  %t7825 = alloca i64
  %t7838 = alloca i64
  %t7839 = alloca i64
  %t7843 = alloca i64
  %t7845 = alloca i64
  %t7847 = alloca i64
  %t7848 = alloca i64
  %t7853 = alloca i64
  %t7861 = alloca i64
  %t7863 = alloca i64
  %t7865 = alloca i64
  %t7856 = alloca i64
  %t7869 = alloca i64
  %t7871 = alloca i64
  %t7874 = alloca i64
  %t7876 = alloca i64
  %t7877 = alloca i64
  %t7881 = alloca i64
  %t7883 = alloca i64
  %t7886 = alloca i64
  %t7888 = alloca i64
  %t7889 = alloca i64
  %t7893 = alloca i64
  %t7895 = alloca i64
  %t7898 = alloca i64
  %t7900 = alloca i64
  %t7901 = alloca i64
  %t7905 = alloca i64
  %t7907 = alloca i64
  %t7910 = alloca i64
  %t7912 = alloca i64
  %t7913 = alloca i64
  %t7917 = alloca i64
  %t7920 = alloca i64
  %t7923 = alloca i64
  %t7925 = alloca i64
  %t7926 = alloca i64
  %t7931 = alloca i64
  %t7939 = alloca i64
  %t7940 = alloca i64
  %t7944 = alloca i64
  %t7948 = alloca i64
  %t7950 = alloca i64
  %t7952 = alloca i64
  %t7953 = alloca i64
  %t7958 = alloca i64
  %t7966 = alloca i64
  %t7968 = alloca i64
  %t7970 = alloca i64
  %t7961 = alloca i64
  %t7974 = alloca i64
  %t7977 = alloca i64
  %t7980 = alloca i64
  %t7981 = alloca i64
  %t7985 = alloca i64
  %t7991 = alloca i64
  %t7993 = alloca i64
  %t7994 = alloca i64
  %t7998 = alloca i64
  %t8001 = alloca i64
  %t8004 = alloca i64
  %t7934 = alloca i64
  %t8006 = alloca i64
  %t8009 = alloca i64
  %t8014 = alloca i64
  %t8016 = alloca i64
  %t8018 = alloca i64
  %t8019 = alloca i64
  %t8024 = alloca i64
  %t8032 = alloca i64
  %t8034 = alloca i64
  %t8036 = alloca i64
  %t8027 = alloca i64
  %t8040 = alloca i64
  %t8043 = alloca i64
  %t8046 = alloca i64
  %t8048 = alloca i64
  store i64 %a207, ptr %t7767
  store i64 %a208, ptr %t7768
  store i64 %a209, ptr %t7769
  %r7770 = load i64, ptr %t7769
  store i64 %r7770, ptr %t7771
  store i64 0, ptr %t7772
  %r7773 = load i64, ptr %t7771
  %r7774 = load i64, ptr %t7772
  %r7775 = icmp slt i64 %r7773, %r7774
  %r7776 = zext i1 %r7775 to i64
  store i64 %r7776, ptr %t7777
  %r7778 = load i64, ptr %t7777
  store i64 %r7778, ptr %t7779
  %r7780 = load i64, ptr %t7779
  %r7781 = icmp ne i64 %r7780, 0
  br i1 %r7781, label %L7783, label %L7782
L7782:
  %r7784 = load i64, ptr %t7769
  store i64 %r7784, ptr %t7785
  store i64 64, ptr %t7786
  %r7787 = load i64, ptr %t7785
  %r7788 = load i64, ptr %t7786
  %r7789 = icmp sgt i64 %r7787, %r7788
  %r7790 = zext i1 %r7789 to i64
  store i64 %r7790, ptr %t7791
  %r7792 = load i64, ptr %t7791
  store i64 %r7792, ptr %t7779
  br label %L7783
L7783:
  %r7793 = load i64, ptr %t7779
  store i64 %r7793, ptr %t7794
  %r7795 = load i64, ptr %t7794
  %r7796 = icmp ne i64 %r7795, 0
  br i1 %r7796, label %L7798, label %L7797
L7797:
  %r7799 = load i64, ptr %t7769
  store i64 %r7799, ptr %t7800
  store i64 0, ptr %t7801
  %r7802 = load i64, ptr %t7800
  %r7803 = load i64, ptr %t7801
  %r7804 = icmp sgt i64 %r7802, %r7803
  %r7805 = zext i1 %r7804 to i64
  store i64 %r7805, ptr %t7806
  %r7807 = load i64, ptr %t7806
  store i64 %r7807, ptr %t7808
  %r7809 = load i64, ptr %t7808
  %r7810 = icmp ne i64 %r7809, 0
  br i1 %r7810, label %L7811, label %L7812
L7811:
  %r7813 = load i64, ptr %t7768
  store i64 %r7813, ptr %t7814
  store i64 0, ptr %t7815
  %r7816 = load i64, ptr %t7814
  %r7817 = load i64, ptr %t7815
  %r7818 = icmp eq i64 %r7816, %r7817
  %r7819 = zext i1 %r7818 to i64
  store i64 %r7819, ptr %t7820
  %r7821 = load i64, ptr %t7820
  store i64 %r7821, ptr %t7808
  br label %L7812
L7812:
  %r7822 = load i64, ptr %t7808
  store i64 %r7822, ptr %t7794
  br label %L7798
L7798:
  %r7823 = load i64, ptr %t7794
  %r7824 = icmp ne i64 %r7823, 0
  store i64 zeroinitializer, ptr %t7825
  br i1 %r7824, label %L7826, label %L7828
L7826:
  %r7829 = call i64 @rt_m_prefix()
  store i64 %r7829, ptr %t7830
  %r7831 = call i64 @rt_m_task_args()
  store i64 %r7831, ptr %t7832
  %r7833 = call i64 @rt_task_fail()
  store i64 %r7833, ptr %t7834
  %r7835 = load i64, ptr %t7834
  ret i64 %r7835
L7836:
  store i64 0, ptr %t7825
  br label %L7828
L7828:
  %r7837 = call i64 @rt_task_ready()
  store i64 %r7837, ptr %t7838
  store i64 40, ptr %t7839
  %r7840 = load i64, ptr %t7839
  %r7841 = load i64, ptr %t7839
  %r7842 = call i64 @malloc(i64 %r7841)
  store i64 %r7842, ptr %t7843
  %r7844 = load i64, ptr %t7843
  store i64 %r7844, ptr %t7845
  %r7846 = load i64, ptr %t7845
  store i64 %r7846, ptr %t7847
  store i64 0, ptr %t7848
  %r7849 = load i64, ptr %t7847
  %r7850 = load i64, ptr %t7848
  %r7851 = icmp eq i64 %r7849, %r7850
  %r7852 = zext i1 %r7851 to i64
  store i64 %r7852, ptr %t7853
  %r7854 = load i64, ptr %t7853
  %r7855 = icmp ne i64 %r7854, 0
  store i64 zeroinitializer, ptr %t7856
  br i1 %r7855, label %L7857, label %L7859
L7857:
  %r7860 = call i64 @rt_m_prefix()
  store i64 %r7860, ptr %t7861
  %r7862 = call i64 @rt_m_task_alloc()
  store i64 %r7862, ptr %t7863
  %r7864 = call i64 @rt_task_fail()
  store i64 %r7864, ptr %t7865
  %r7866 = load i64, ptr %t7865
  ret i64 %r7866
L7867:
  store i64 0, ptr %t7856
  br label %L7859
L7859:
  %r7868 = load i64, ptr %t7845
  store i64 %r7868, ptr %t7869
  %r7870 = load i64, ptr %t7869
  store i64 0, ptr %t7871
  %r7872 = load i64, ptr %t7871
  %r7873 = call i64 @rt_poke(i64 %r7870,i64 %r7872)
  store i64 %r7873, ptr %t7874
  %r7875 = load i64, ptr %t7845
  store i64 %r7875, ptr %t7876
  store i64 8, ptr %t7877
  %r7878 = load i64, ptr %t7876
  %r7879 = load i64, ptr %t7877
  %r7880 = call i64 @rt_add(i64 %r7878, i64 %r7879)
  store i64 %r7880, ptr %t7881
  %r7882 = load i64, ptr %t7881
  store i64 0, ptr %t7883
  %r7884 = load i64, ptr %t7883
  %r7885 = call i64 @rt_poke(i64 %r7882,i64 %r7884)
  store i64 %r7885, ptr %t7886
  %r7887 = load i64, ptr %t7845
  store i64 %r7887, ptr %t7888
  store i64 16, ptr %t7889
  %r7890 = load i64, ptr %t7888
  %r7891 = load i64, ptr %t7889
  %r7892 = call i64 @rt_add(i64 %r7890, i64 %r7891)
  store i64 %r7892, ptr %t7893
  %r7894 = load i64, ptr %t7893
  store i64 0, ptr %t7895
  %r7896 = load i64, ptr %t7895
  %r7897 = call i64 @rt_poke(i64 %r7894,i64 %r7896)
  store i64 %r7897, ptr %t7898
  %r7899 = load i64, ptr %t7845
  store i64 %r7899, ptr %t7900
  store i64 24, ptr %t7901
  %r7902 = load i64, ptr %t7900
  %r7903 = load i64, ptr %t7901
  %r7904 = call i64 @rt_add(i64 %r7902, i64 %r7903)
  store i64 %r7904, ptr %t7905
  %r7906 = load i64, ptr %t7905
  store i64 0, ptr %t7907
  %r7908 = load i64, ptr %t7907
  %r7909 = call i64 @rt_poke(i64 %r7906,i64 %r7908)
  store i64 %r7909, ptr %t7910
  %r7911 = load i64, ptr %t7845
  store i64 %r7911, ptr %t7912
  store i64 32, ptr %t7913
  %r7914 = load i64, ptr %t7912
  %r7915 = load i64, ptr %t7913
  %r7916 = call i64 @rt_add(i64 %r7914, i64 %r7915)
  store i64 %r7916, ptr %t7917
  %r7918 = load i64, ptr %t7917
  %r7919 = load i64, ptr %t7769
  store i64 %r7919, ptr %t7920
  %r7921 = load i64, ptr %t7920
  %r7922 = call i64 @rt_poke(i64 %r7918,i64 %r7921)
  store i64 %r7922, ptr %t7923
  %r7924 = load i64, ptr %t7769
  store i64 %r7924, ptr %t7925
  store i64 0, ptr %t7926
  %r7927 = load i64, ptr %t7925
  %r7928 = load i64, ptr %t7926
  %r7929 = icmp sgt i64 %r7927, %r7928
  %r7930 = zext i1 %r7929 to i64
  store i64 %r7930, ptr %t7931
  %r7932 = load i64, ptr %t7931
  %r7933 = icmp ne i64 %r7932, 0
  store i64 zeroinitializer, ptr %t7934
  br i1 %r7933, label %L7935, label %L7937
L7935:
  %r7938 = load i64, ptr %t7769
  store i64 %r7938, ptr %t7939
  store i64 8, ptr %t7940
  %r7941 = load i64, ptr %t7939
  %r7942 = load i64, ptr %t7940
  %r7943 = call i64 @rt_mul(i64 %r7941, i64 %r7942)
  store i64 %r7943, ptr %t7944
  %r7945 = load i64, ptr %t7944
  %r7946 = load i64, ptr %t7944
  %r7947 = call i64 @malloc(i64 %r7946)
  store i64 %r7947, ptr %t7948
  %r7949 = load i64, ptr %t7948
  store i64 %r7949, ptr %t7950
  %r7951 = load i64, ptr %t7950
  store i64 %r7951, ptr %t7952
  store i64 0, ptr %t7953
  %r7954 = load i64, ptr %t7952
  %r7955 = load i64, ptr %t7953
  %r7956 = icmp eq i64 %r7954, %r7955
  %r7957 = zext i1 %r7956 to i64
  store i64 %r7957, ptr %t7958
  %r7959 = load i64, ptr %t7958
  %r7960 = icmp ne i64 %r7959, 0
  store i64 zeroinitializer, ptr %t7961
  br i1 %r7960, label %L7962, label %L7964
L7962:
  %r7965 = call i64 @rt_m_prefix()
  store i64 %r7965, ptr %t7966
  %r7967 = call i64 @rt_m_task_input()
  store i64 %r7967, ptr %t7968
  %r7969 = call i64 @rt_task_fail()
  store i64 %r7969, ptr %t7970
  %r7971 = load i64, ptr %t7970
  ret i64 %r7971
L7972:
  store i64 0, ptr %t7961
  br label %L7964
L7964:
  %r7973 = load i64, ptr %t7950
  store i64 %r7973, ptr %t7974
  %r7975 = load i64, ptr %t7974
  %r7976 = load i64, ptr %t7768
  store i64 %r7976, ptr %t7977
  %r7978 = load i64, ptr %t7977
  %r7979 = load i64, ptr %t7769
  store i64 %r7979, ptr %t7980
  store i64 8, ptr %t7981
  %r7982 = load i64, ptr %t7980
  %r7983 = load i64, ptr %t7981
  %r7984 = call i64 @rt_mul(i64 %r7982, i64 %r7983)
  store i64 %r7984, ptr %t7985
  %r7986 = load i64, ptr %t7985
  %r7987 = load i64, ptr %t7974
  %r7988 = load i64, ptr %t7977
  %r7989 = load i64, ptr %t7985
  %r7990 = call i64 @memcpy(i64 %r7987, i64 %r7988, i64 %r7989)
  store i64 %r7990, ptr %t7991
  %r7992 = load i64, ptr %t7845
  store i64 %r7992, ptr %t7993
  store i64 8, ptr %t7994
  %r7995 = load i64, ptr %t7993
  %r7996 = load i64, ptr %t7994
  %r7997 = call i64 @rt_add(i64 %r7995, i64 %r7996)
  store i64 %r7997, ptr %t7998
  %r7999 = load i64, ptr %t7998
  %r8000 = load i64, ptr %t7950
  store i64 %r8000, ptr %t8001
  %r8002 = load i64, ptr %t8001
  %r8003 = call i64 @rt_poke(i64 %r7999,i64 %r8002)
  store i64 %r8003, ptr %t8004
  store i64 0, ptr %t7934
  br label %L7937
L7937:
  %r8005 = load i64, ptr %t7767
  store i64 %r8005, ptr %t8006
  %r8007 = load i64, ptr %t8006
  %r8008 = load i64, ptr %t7845
  store i64 %r8008, ptr %t8009
  %r8010 = load i64, ptr %t8009
  %r8011 = load i64, ptr %t8006
  %r8012 = load i64, ptr %t8009
  %r8013 = call i64 @tr_thread_start(i64 %r8011, i64 %r8012)
  store i64 %r8013, ptr %t8014
  %r8015 = load i64, ptr %t8014
  store i64 %r8015, ptr %t8016
  %r8017 = load i64, ptr %t8016
  store i64 %r8017, ptr %t8018
  store i64 0, ptr %t8019
  %r8020 = load i64, ptr %t8018
  %r8021 = load i64, ptr %t8019
  %r8022 = icmp eq i64 %r8020, %r8021
  %r8023 = zext i1 %r8022 to i64
  store i64 %r8023, ptr %t8024
  %r8025 = load i64, ptr %t8024
  %r8026 = icmp ne i64 %r8025, 0
  store i64 zeroinitializer, ptr %t8027
  br i1 %r8026, label %L8028, label %L8030
L8028:
  %r8031 = call i64 @rt_m_prefix()
  store i64 %r8031, ptr %t8032
  %r8033 = call i64 @rt_m_task_start()
  store i64 %r8033, ptr %t8034
  %r8035 = call i64 @rt_task_fail()
  store i64 %r8035, ptr %t8036
  %r8037 = load i64, ptr %t8036
  ret i64 %r8037
L8038:
  store i64 0, ptr %t8027
  br label %L8030
L8030:
  %r8039 = load i64, ptr %t7845
  store i64 %r8039, ptr %t8040
  %r8041 = load i64, ptr %t8040
  %r8042 = load i64, ptr %t8016
  store i64 %r8042, ptr %t8043
  %r8044 = load i64, ptr %t8043
  %r8045 = call i64 @rt_poke(i64 %r8041,i64 %r8044)
  store i64 %r8045, ptr %t8046
  %r8047 = load i64, ptr %t7845
  store i64 %r8047, ptr %t8048
  %r8049 = load i64, ptr %t8048
  ret i64 %r8049
}
define i64 @rt_task_join(i64 %a210) {
entry:
  %t8050 = alloca i64
  %t8052 = alloca i64
  %t8055 = alloca i64
  %t8059 = alloca i64
  %t8061 = alloca i64
  %t8063 = alloca i64
  %t8064 = alloca i64
  %t8069 = alloca i64
  %t8077 = alloca i64
  %t8079 = alloca i64
  %t8081 = alloca i64
  %t8072 = alloca i64
  %t8085 = alloca i64
  %t8086 = alloca i64
  %t8090 = alloca i64
  %t8093 = alloca i64
  %t8095 = alloca i64
  %t8097 = alloca i64
  %t8098 = alloca i64
  %t8102 = alloca i64
  %t8105 = alloca i64
  %t8106 = alloca i64
  %t8111 = alloca i64
  %t8119 = alloca i64
  %t8120 = alloca i64
  %t8124 = alloca i64
  %t8127 = alloca i64
  %t8114 = alloca i64
  %t8131 = alloca i64
  %t8135 = alloca i64
  store i64 %a210, ptr %t8050
  %r8051 = load i64, ptr %t8050
  store i64 %r8051, ptr %t8052
  %r8053 = load i64, ptr %t8052
  %r8054 = call i64 @rt_peek(i64 %r8053)
  store i64 %r8054, ptr %t8055
  %r8056 = load i64, ptr %t8055
  %r8057 = load i64, ptr %t8055
  %r8058 = call i64 @tr_thread_join(i64 %r8057)
  store i64 %r8058, ptr %t8059
  %r8060 = load i64, ptr %t8059
  store i64 %r8060, ptr %t8061
  %r8062 = load i64, ptr %t8061
  store i64 %r8062, ptr %t8063
  store i64 0, ptr %t8064
  %r8065 = load i64, ptr %t8063
  %r8066 = load i64, ptr %t8064
  %r8067 = icmp eq i64 %r8065, %r8066
  %r8068 = zext i1 %r8067 to i64
  store i64 %r8068, ptr %t8069
  %r8070 = load i64, ptr %t8069
  %r8071 = icmp ne i64 %r8070, 0
  store i64 zeroinitializer, ptr %t8072
  br i1 %r8071, label %L8073, label %L8075
L8073:
  %r8076 = call i64 @rt_m_prefix()
  store i64 %r8076, ptr %t8077
  %r8078 = call i64 @rt_m_task_join()
  store i64 %r8078, ptr %t8079
  %r8080 = call i64 @rt_task_fail()
  store i64 %r8080, ptr %t8081
  %r8082 = load i64, ptr %t8081
  ret i64 %r8082
L8083:
  store i64 0, ptr %t8072
  br label %L8075
L8075:
  %r8084 = load i64, ptr %t8050
  store i64 %r8084, ptr %t8085
  store i64 16, ptr %t8086
  %r8087 = load i64, ptr %t8085
  %r8088 = load i64, ptr %t8086
  %r8089 = call i64 @rt_add(i64 %r8087, i64 %r8088)
  store i64 %r8089, ptr %t8090
  %r8091 = load i64, ptr %t8090
  %r8092 = call i64 @rt_peek(i64 %r8091)
  store i64 %r8092, ptr %t8093
  %r8094 = load i64, ptr %t8093
  store i64 %r8094, ptr %t8095
  %r8096 = load i64, ptr %t8050
  store i64 %r8096, ptr %t8097
  store i64 8, ptr %t8098
  %r8099 = load i64, ptr %t8097
  %r8100 = load i64, ptr %t8098
  %r8101 = call i64 @rt_add(i64 %r8099, i64 %r8100)
  store i64 %r8101, ptr %t8102
  %r8103 = load i64, ptr %t8102
  %r8104 = call i64 @rt_peek(i64 %r8103)
  store i64 %r8104, ptr %t8105
  store i64 0, ptr %t8106
  %r8107 = load i64, ptr %t8105
  %r8108 = load i64, ptr %t8106
  %r8109 = icmp ne i64 %r8107, %r8108
  %r8110 = zext i1 %r8109 to i64
  store i64 %r8110, ptr %t8111
  %r8112 = load i64, ptr %t8111
  %r8113 = icmp ne i64 %r8112, 0
  store i64 zeroinitializer, ptr %t8114
  br i1 %r8113, label %L8115, label %L8117
L8115:
  %r8118 = load i64, ptr %t8050
  store i64 %r8118, ptr %t8119
  store i64 8, ptr %t8120
  %r8121 = load i64, ptr %t8119
  %r8122 = load i64, ptr %t8120
  %r8123 = call i64 @rt_add(i64 %r8121, i64 %r8122)
  store i64 %r8123, ptr %t8124
  %r8125 = load i64, ptr %t8124
  %r8126 = call i64 @rt_peek(i64 %r8125)
  store i64 %r8126, ptr %t8127
  %r8128 = load i64, ptr %t8127
  %r8129 = load i64, ptr %t8127
  call void @free(i64 %r8129)
  store i64 0, ptr %t8114
  br label %L8117
L8117:
  %r8130 = load i64, ptr %t8050
  store i64 %r8130, ptr %t8131
  %r8132 = load i64, ptr %t8131
  %r8133 = load i64, ptr %t8131
  call void @free(i64 %r8133)
  %r8134 = load i64, ptr %t8095
  store i64 %r8134, ptr %t8135
  %r8136 = load i64, ptr %t8135
  ret i64 %r8136
}
define i64 @rt_task_cancel(i64 %a211) {
entry:
  %t8137 = alloca i64
  %t8139 = alloca i64
  %t8141 = alloca i64
  %t8142 = alloca i64
  %t8146 = alloca i64
  %t8148 = alloca i64
  %t8151 = alloca i64
  %t8153 = alloca i64
  %t8155 = alloca i64
  %t8158 = alloca i64
  %t8159 = alloca i64
  store i64 %a211, ptr %t8137
  %r8138 = call i64 @rt_lock()
  store i64 %r8138, ptr %t8139
  %r8140 = load i64, ptr %t8137
  store i64 %r8140, ptr %t8141
  store i64 24, ptr %t8142
  %r8143 = load i64, ptr %t8141
  %r8144 = load i64, ptr %t8142
  %r8145 = call i64 @rt_add(i64 %r8143, i64 %r8144)
  store i64 %r8145, ptr %t8146
  %r8147 = load i64, ptr %t8146
  store i64 1, ptr %t8148
  %r8149 = load i64, ptr %t8148
  %r8150 = call i64 @rt_poke(i64 %r8147,i64 %r8149)
  store i64 %r8150, ptr %t8151
  %r8152 = call i64 @rt_unlock()
  store i64 %r8152, ptr %t8153
  %r8154 = load i64, ptr %t8137
  store i64 %r8154, ptr %t8155
  %r8156 = load i64, ptr %t8155
  %r8157 = call i64 @rt_task_join(i64 %r8156)
  store i64 %r8157, ptr %t8158
  store i64 0, ptr %t8159
  %r8160 = load i64, ptr %t8159
  ret i64 %r8160
}
define i64 @rt_task_cancelled() {
entry:
  %t8161 = alloca i64
  %t8164 = alloca i64
  %t8166 = alloca i64
  %t8168 = alloca i64
  %t8169 = alloca i64
  %t8174 = alloca i64
  %t8181 = alloca i64
  %t8177 = alloca i64
  %t8185 = alloca i64
  %t8187 = alloca i64
  %t8188 = alloca i64
  %t8192 = alloca i64
  %t8195 = alloca i64
  %t8197 = alloca i64
  %t8199 = alloca i64
  %t8201 = alloca i64
  %t8202 = alloca i64
  %t8207 = alloca i64
  %t8214 = alloca i64
  %t8210 = alloca i64
  %t8217 = alloca i64
  store i64 14, ptr %t8161
  %r8162 = load i64, ptr %t8161
  %r8163 = call i64 @rt_st(i64 %r8162)
  store i64 %r8163, ptr %t8164
  %r8165 = load i64, ptr %t8164
  store i64 %r8165, ptr %t8166
  %r8167 = load i64, ptr %t8166
  store i64 %r8167, ptr %t8168
  store i64 0, ptr %t8169
  %r8170 = load i64, ptr %t8168
  %r8171 = load i64, ptr %t8169
  %r8172 = icmp eq i64 %r8170, %r8171
  %r8173 = zext i1 %r8172 to i64
  store i64 %r8173, ptr %t8174
  %r8175 = load i64, ptr %t8174
  %r8176 = icmp ne i64 %r8175, 0
  store i64 zeroinitializer, ptr %t8177
  br i1 %r8176, label %L8178, label %L8180
L8178:
  store i64 0, ptr %t8181
  %r8182 = load i64, ptr %t8181
  ret i64 %r8182
L8183:
  store i64 0, ptr %t8177
  br label %L8180
L8180:
  %r8184 = call i64 @rt_lock()
  store i64 %r8184, ptr %t8185
  %r8186 = load i64, ptr %t8166
  store i64 %r8186, ptr %t8187
  store i64 24, ptr %t8188
  %r8189 = load i64, ptr %t8187
  %r8190 = load i64, ptr %t8188
  %r8191 = call i64 @rt_add(i64 %r8189, i64 %r8190)
  store i64 %r8191, ptr %t8192
  %r8193 = load i64, ptr %t8192
  %r8194 = call i64 @rt_peek(i64 %r8193)
  store i64 %r8194, ptr %t8195
  %r8196 = load i64, ptr %t8195
  store i64 %r8196, ptr %t8197
  %r8198 = call i64 @rt_unlock()
  store i64 %r8198, ptr %t8199
  %r8200 = load i64, ptr %t8197
  store i64 %r8200, ptr %t8201
  store i64 0, ptr %t8202
  %r8203 = load i64, ptr %t8201
  %r8204 = load i64, ptr %t8202
  %r8205 = icmp ne i64 %r8203, %r8204
  %r8206 = zext i1 %r8205 to i64
  store i64 %r8206, ptr %t8207
  %r8208 = load i64, ptr %t8207
  %r8209 = icmp ne i64 %r8208, 0
  store i64 zeroinitializer, ptr %t8210
  br i1 %r8209, label %L8211, label %L8213
L8211:
  store i64 1, ptr %t8214
  %r8215 = load i64, ptr %t8214
  ret i64 %r8215
L8216:
  store i64 0, ptr %t8210
  br label %L8213
L8213:
  store i64 0, ptr %t8217
  %r8218 = load i64, ptr %t8217
  ret i64 %r8218
}
define i64 @rt_task_enter(i64 %a212) {
entry:
  %t8219 = alloca i64
  %t8220 = alloca i64
  %t8223 = alloca i64
  %t8226 = alloca i64
  %t8227 = alloca i64
  store i64 %a212, ptr %t8219
  store i64 14, ptr %t8220
  %r8221 = load i64, ptr %t8220
  %r8222 = load i64, ptr %t8219
  store i64 %r8222, ptr %t8223
  %r8224 = load i64, ptr %t8223
  %r8225 = call i64 @rt_set_st(i64 %r8221,i64 %r8224)
  store i64 %r8225, ptr %t8226
  store i64 0, ptr %t8227
  %r8228 = load i64, ptr %t8227
  ret i64 %r8228
}
define i64 @rt_task_cells(i64 %a213) {
entry:
  %t8229 = alloca i64
  %t8231 = alloca i64
  %t8232 = alloca i64
  %t8236 = alloca i64
  %t8239 = alloca i64
  store i64 %a213, ptr %t8229
  %r8230 = load i64, ptr %t8229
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
  ret i64 %r8240
}
define i64 @rt_task_leave(i64 %a214,i64 %a215) {
entry:
  %t8241 = alloca i64
  %t8242 = alloca i64
  %t8244 = alloca i64
  %t8245 = alloca i64
  %t8249 = alloca i64
  %t8252 = alloca i64
  %t8255 = alloca i64
  %t8256 = alloca i64
  %t8259 = alloca i64
  %t8260 = alloca i64
  %t8265 = alloca i64
  %t8267 = alloca i64
  %t8272 = alloca i64
  %t8275 = alloca i64
  %t8276 = alloca i64
  %t8281 = alloca i64
  %t8283 = alloca i64
  %t8288 = alloca i64
  %t8291 = alloca i64
  %t8292 = alloca i64
  %t8297 = alloca i64
  %t8300 = alloca i64
  %t8305 = alloca i64
  %t8308 = alloca i64
  %t8309 = alloca i64
  %t8314 = alloca i64
  %t8324 = alloca i64
  %t8319 = alloca i64
  %t8326 = alloca i64
  %t8327 = alloca i64
  store i64 %a214, ptr %t8241
  store i64 %a215, ptr %t8242
  %r8243 = load i64, ptr %t8241
  store i64 %r8243, ptr %t8244
  store i64 16, ptr %t8245
  %r8246 = load i64, ptr %t8244
  %r8247 = load i64, ptr %t8245
  %r8248 = call i64 @rt_add(i64 %r8246, i64 %r8247)
  store i64 %r8248, ptr %t8249
  %r8250 = load i64, ptr %t8249
  %r8251 = load i64, ptr %t8242
  store i64 %r8251, ptr %t8252
  %r8253 = load i64, ptr %t8252
  %r8254 = call i64 @rt_poke(i64 %r8250,i64 %r8253)
  store i64 %r8254, ptr %t8255
  store i64 3, ptr %t8256
  %r8257 = load i64, ptr %t8256
  %r8258 = call i64 @rt_shared(i64 %r8257)
  store i64 %r8258, ptr %t8259
  store i64 0, ptr %t8260
  %r8261 = load i64, ptr %t8259
  %r8262 = load i64, ptr %t8260
  %r8263 = icmp ne i64 %r8261, %r8262
  %r8264 = zext i1 %r8263 to i64
  store i64 %r8264, ptr %t8265
  %r8266 = load i64, ptr %t8265
  store i64 %r8266, ptr %t8267
  %r8268 = load i64, ptr %t8267
  %r8269 = icmp ne i64 %r8268, 0
  br i1 %r8269, label %L8270, label %L8271
L8270:
  store i64 4, ptr %t8272
  %r8273 = load i64, ptr %t8272
  %r8274 = call i64 @rt_st(i64 %r8273)
  store i64 %r8274, ptr %t8275
  store i64 0, ptr %t8276
  %r8277 = load i64, ptr %t8275
  %r8278 = load i64, ptr %t8276
  %r8279 = icmp ne i64 %r8277, %r8278
  %r8280 = zext i1 %r8279 to i64
  store i64 %r8280, ptr %t8281
  %r8282 = load i64, ptr %t8281
  store i64 %r8282, ptr %t8283
  %r8284 = load i64, ptr %t8283
  %r8285 = icmp ne i64 %r8284, 0
  br i1 %r8285, label %L8287, label %L8286
L8286:
  store i64 9, ptr %t8288
  %r8289 = load i64, ptr %t8288
  %r8290 = call i64 @rt_st(i64 %r8289)
  store i64 %r8290, ptr %t8291
  store i64 0, ptr %t8292
  %r8293 = load i64, ptr %t8291
  %r8294 = load i64, ptr %t8292
  %r8295 = icmp ne i64 %r8293, %r8294
  %r8296 = zext i1 %r8295 to i64
  store i64 %r8296, ptr %t8297
  %r8298 = load i64, ptr %t8297
  store i64 %r8298, ptr %t8283
  br label %L8287
L8287:
  %r8299 = load i64, ptr %t8283
  store i64 %r8299, ptr %t8300
  %r8301 = load i64, ptr %t8300
  %r8302 = icmp ne i64 %r8301, 0
  br i1 %r8302, label %L8304, label %L8303
L8303:
  store i64 10, ptr %t8305
  %r8306 = load i64, ptr %t8305
  %r8307 = call i64 @rt_st(i64 %r8306)
  store i64 %r8307, ptr %t8308
  store i64 0, ptr %t8309
  %r8310 = load i64, ptr %t8308
  %r8311 = load i64, ptr %t8309
  %r8312 = icmp ne i64 %r8310, %r8311
  %r8313 = zext i1 %r8312 to i64
  store i64 %r8313, ptr %t8314
  %r8315 = load i64, ptr %t8314
  store i64 %r8315, ptr %t8300
  br label %L8304
L8304:
  %r8316 = load i64, ptr %t8300
  store i64 %r8316, ptr %t8267
  br label %L8271
L8271:
  %r8317 = load i64, ptr %t8267
  %r8318 = icmp ne i64 %r8317, 0
  store i64 zeroinitializer, ptr %t8319
  br i1 %r8318, label %L8320, label %L8322
L8320:
  %r8323 = call i64 @rt_report_leak()
  store i64 %r8323, ptr %t8324
  store i64 0, ptr %t8319
  br label %L8322
L8322:
  %r8325 = call i64 @rt_free_tables()
  store i64 %r8325, ptr %t8326
  store i64 0, ptr %t8327
  %r8328 = load i64, ptr %t8327
  ret i64 %r8328
}
define i64 @rt_report_leak() {
entry:
  %t8330 = alloca i64
  %t8331 = alloca i64
  %t8334 = alloca i64
  %t8337 = alloca i64
  %t8339 = alloca i64
  %t8340 = alloca i64
  %t8343 = alloca i64
  %t8346 = alloca i64
  %t8348 = alloca i64
  %t8349 = alloca i64
  %t8352 = alloca i64
  %t8355 = alloca i64
  %t8356 = alloca i64
  %t8359 = alloca i64
  %r8329 = call i64 @rt_m_task_leak()
  store i64 %r8329, ptr %t8330
  store i64 4, ptr %t8331
  %r8332 = load i64, ptr %t8331
  %r8333 = call i64 @rt_st(i64 %r8332)
  store i64 %r8333, ptr %t8334
  %r8335 = load i64, ptr %t8334
  %r8336 = call i64 @rt_err_int(i64 %r8335)
  store i64 %r8336, ptr %t8337
  %r8338 = call i64 @rt_m_stats_b()
  store i64 %r8338, ptr %t8339
  store i64 9, ptr %t8340
  %r8341 = load i64, ptr %t8340
  %r8342 = call i64 @rt_st(i64 %r8341)
  store i64 %r8342, ptr %t8343
  %r8344 = load i64, ptr %t8343
  %r8345 = call i64 @rt_err_int(i64 %r8344)
  store i64 %r8345, ptr %t8346
  %r8347 = call i64 @rt_m_stats_c()
  store i64 %r8347, ptr %t8348
  store i64 10, ptr %t8349
  %r8350 = load i64, ptr %t8349
  %r8351 = call i64 @rt_st(i64 %r8350)
  store i64 %r8351, ptr %t8352
  %r8353 = load i64, ptr %t8352
  %r8354 = call i64 @rt_err_int(i64 %r8353)
  store i64 %r8354, ptr %t8355
  store i64 10, ptr %t8356
  %r8357 = load i64, ptr %t8356
  %r8358 = call i64 @rt_err(i64 %r8357)
  store i64 %r8358, ptr %t8359
  ret i64 0
}
define i64 @rt_clear_string_cache() {
entry:
  %t8361 = alloca i64
  %t8363 = alloca i64
  %t8365 = alloca i64
  %r8360 = call i64 @tr_str_cache_clear()
  store i64 %r8360, ptr %t8361
  %r8362 = load i64, ptr %t8361
  store i64 %r8362, ptr %t8363
  %r8364 = load i64, ptr %t8363
  store i64 %r8364, ptr %t8365
  %r8366 = load i64, ptr %t8365
  %r8367 = load i64, ptr %t8365
  call void @free(i64 %r8367)
  ret i64 0
}
define i64 @rt_free_tables() {
entry:
  %t8369 = alloca i64
  %t8370 = alloca i64
  %t8373 = alloca i64
  %t8374 = alloca i64
  %t8379 = alloca i64
  %t8386 = alloca i64
  %t8389 = alloca i64
  %t8382 = alloca i64
  %t8392 = alloca i64
  %t8395 = alloca i64
  %t8396 = alloca i64
  %t8401 = alloca i64
  %t8408 = alloca i64
  %t8411 = alloca i64
  %t8404 = alloca i64
  %t8414 = alloca i64
  %t8416 = alloca i64
  %t8419 = alloca i64
  %t8420 = alloca i64
  %t8422 = alloca i64
  %t8425 = alloca i64
  %r8368 = call i64 @rt_clear_string_cache()
  store i64 %r8368, ptr %t8369
  store i64 0, ptr %t8370
  %r8371 = load i64, ptr %t8370
  %r8372 = call i64 @rt_st(i64 %r8371)
  store i64 %r8372, ptr %t8373
  store i64 0, ptr %t8374
  %r8375 = load i64, ptr %t8373
  %r8376 = load i64, ptr %t8374
  %r8377 = icmp ne i64 %r8375, %r8376
  %r8378 = zext i1 %r8377 to i64
  store i64 %r8378, ptr %t8379
  %r8380 = load i64, ptr %t8379
  %r8381 = icmp ne i64 %r8380, 0
  store i64 zeroinitializer, ptr %t8382
  br i1 %r8381, label %L8383, label %L8385
L8383:
  store i64 0, ptr %t8386
  %r8387 = load i64, ptr %t8386
  %r8388 = call i64 @rt_st(i64 %r8387)
  store i64 %r8388, ptr %t8389
  %r8390 = load i64, ptr %t8389
  %r8391 = load i64, ptr %t8389
  call void @free(i64 %r8391)
  store i64 0, ptr %t8382
  br label %L8385
L8385:
  store i64 5, ptr %t8392
  %r8393 = load i64, ptr %t8392
  %r8394 = call i64 @rt_st(i64 %r8393)
  store i64 %r8394, ptr %t8395
  store i64 0, ptr %t8396
  %r8397 = load i64, ptr %t8395
  %r8398 = load i64, ptr %t8396
  %r8399 = icmp ne i64 %r8397, %r8398
  %r8400 = zext i1 %r8399 to i64
  store i64 %r8400, ptr %t8401
  %r8402 = load i64, ptr %t8401
  %r8403 = icmp ne i64 %r8402, 0
  store i64 zeroinitializer, ptr %t8404
  br i1 %r8403, label %L8405, label %L8407
L8405:
  store i64 5, ptr %t8408
  %r8409 = load i64, ptr %t8408
  %r8410 = call i64 @rt_st(i64 %r8409)
  store i64 %r8410, ptr %t8411
  %r8412 = load i64, ptr %t8411
  %r8413 = load i64, ptr %t8411
  call void @free(i64 %r8413)
  store i64 0, ptr %t8404
  br label %L8407
L8407:
  store i64 0, ptr %t8414
  %r8415 = load i64, ptr %t8414
  store i64 0, ptr %t8416
  %r8417 = load i64, ptr %t8416
  %r8418 = call i64 @rt_set_st(i64 %r8415,i64 %r8417)
  store i64 %r8418, ptr %t8419
  store i64 5, ptr %t8420
  %r8421 = load i64, ptr %t8420
  store i64 0, ptr %t8422
  %r8423 = load i64, ptr %t8422
  %r8424 = call i64 @rt_set_st(i64 %r8421,i64 %r8423)
  store i64 %r8424, ptr %t8425
  ret i64 0
}
define i64 @rt_task_emit(i64 %a216,i64 %a217) {
entry:
  %t8426 = alloca i64
  %t8427 = alloca i64
  %t8429 = alloca i64
  %t8430 = alloca i64
  %t8434 = alloca i64
  %t8436 = alloca i64
  %t8438 = alloca i64
  %t8439 = alloca i64
  %t8444 = alloca i64
  %t8452 = alloca i64
  %t8454 = alloca i64
  %t8456 = alloca i64
  %t8447 = alloca i64
  %t8460 = alloca i64
  %t8463 = alloca i64
  %t8466 = alloca i64
  %t8468 = alloca i64
  %t8469 = alloca i64
  %t8473 = alloca i64
  %t8476 = alloca i64
  %t8479 = alloca i64
  %t8481 = alloca i64
  %t8482 = alloca i64
  %t8486 = alloca i64
  %t8488 = alloca i64
  %t8491 = alloca i64
  %t8493 = alloca i64
  %t8494 = alloca i64
  %t8497 = alloca i64
  %t8498 = alloca i64
  %t8503 = alloca i64
  %t8510 = alloca i64
  %t8513 = alloca i64
  %t8516 = alloca i64
  %t8517 = alloca i64
  %t8520 = alloca i64
  %t8521 = alloca i64
  %t8525 = alloca i64
  %t8528 = alloca i64
  %t8531 = alloca i64
  %t8506 = alloca i64
  %t8532 = alloca i64
  %t8535 = alloca i64
  %t8538 = alloca i64
  %t8540 = alloca i64
  %t8541 = alloca i64
  store i64 %a216, ptr %t8426
  store i64 %a217, ptr %t8427
  %r8428 = call i64 @rt_task_ready()
  store i64 %r8428, ptr %t8429
  store i64 24, ptr %t8430
  %r8431 = load i64, ptr %t8430
  %r8432 = load i64, ptr %t8430
  %r8433 = call i64 @malloc(i64 %r8432)
  store i64 %r8433, ptr %t8434
  %r8435 = load i64, ptr %t8434
  store i64 %r8435, ptr %t8436
  %r8437 = load i64, ptr %t8436
  store i64 %r8437, ptr %t8438
  store i64 0, ptr %t8439
  %r8440 = load i64, ptr %t8438
  %r8441 = load i64, ptr %t8439
  %r8442 = icmp eq i64 %r8440, %r8441
  %r8443 = zext i1 %r8442 to i64
  store i64 %r8443, ptr %t8444
  %r8445 = load i64, ptr %t8444
  %r8446 = icmp ne i64 %r8445, 0
  store i64 zeroinitializer, ptr %t8447
  br i1 %r8446, label %L8448, label %L8450
L8448:
  %r8451 = call i64 @rt_m_prefix()
  store i64 %r8451, ptr %t8452
  %r8453 = call i64 @rt_m_sig_alloc()
  store i64 %r8453, ptr %t8454
  %r8455 = call i64 @rt_task_fail()
  store i64 %r8455, ptr %t8456
  %r8457 = load i64, ptr %t8456
  ret i64 %r8457
L8458:
  store i64 0, ptr %t8447
  br label %L8450
L8450:
  %r8459 = load i64, ptr %t8436
  store i64 %r8459, ptr %t8460
  %r8461 = load i64, ptr %t8460
  %r8462 = load i64, ptr %t8426
  store i64 %r8462, ptr %t8463
  %r8464 = load i64, ptr %t8463
  %r8465 = call i64 @rt_poke(i64 %r8461,i64 %r8464)
  store i64 %r8465, ptr %t8466
  %r8467 = load i64, ptr %t8436
  store i64 %r8467, ptr %t8468
  store i64 8, ptr %t8469
  %r8470 = load i64, ptr %t8468
  %r8471 = load i64, ptr %t8469
  %r8472 = call i64 @rt_add(i64 %r8470, i64 %r8471)
  store i64 %r8472, ptr %t8473
  %r8474 = load i64, ptr %t8473
  %r8475 = load i64, ptr %t8427
  store i64 %r8475, ptr %t8476
  %r8477 = load i64, ptr %t8476
  %r8478 = call i64 @rt_poke(i64 %r8474,i64 %r8477)
  store i64 %r8478, ptr %t8479
  %r8480 = load i64, ptr %t8436
  store i64 %r8480, ptr %t8481
  store i64 16, ptr %t8482
  %r8483 = load i64, ptr %t8481
  %r8484 = load i64, ptr %t8482
  %r8485 = call i64 @rt_add(i64 %r8483, i64 %r8484)
  store i64 %r8485, ptr %t8486
  %r8487 = load i64, ptr %t8486
  store i64 0, ptr %t8488
  %r8489 = load i64, ptr %t8488
  %r8490 = call i64 @rt_poke(i64 %r8487,i64 %r8489)
  store i64 %r8490, ptr %t8491
  %r8492 = call i64 @rt_lock()
  store i64 %r8492, ptr %t8493
  store i64 1, ptr %t8494
  %r8495 = load i64, ptr %t8494
  %r8496 = call i64 @rt_shared(i64 %r8495)
  store i64 %r8496, ptr %t8497
  store i64 0, ptr %t8498
  %r8499 = load i64, ptr %t8497
  %r8500 = load i64, ptr %t8498
  %r8501 = icmp eq i64 %r8499, %r8500
  %r8502 = zext i1 %r8501 to i64
  store i64 %r8502, ptr %t8503
  %r8504 = load i64, ptr %t8503
  %r8505 = icmp ne i64 %r8504, 0
  store i64 zeroinitializer, ptr %t8506
  br i1 %r8505, label %L8507, label %L8508
L8507:
  store i64 0, ptr %t8510
  %r8511 = load i64, ptr %t8510
  %r8512 = load i64, ptr %t8436
  store i64 %r8512, ptr %t8513
  %r8514 = load i64, ptr %t8513
  %r8515 = call i64 @rt_set_shared(i64 %r8511,i64 %r8514)
  store i64 %r8515, ptr %t8516
  store i64 0, ptr %t8506
  br label %L8509
L8508:
  store i64 1, ptr %t8517
  %r8518 = load i64, ptr %t8517
  %r8519 = call i64 @rt_shared(i64 %r8518)
  store i64 %r8519, ptr %t8520
  store i64 16, ptr %t8521
  %r8522 = load i64, ptr %t8520
  %r8523 = load i64, ptr %t8521
  %r8524 = call i64 @rt_add(i64 %r8522, i64 %r8523)
  store i64 %r8524, ptr %t8525
  %r8526 = load i64, ptr %t8525
  %r8527 = load i64, ptr %t8436
  store i64 %r8527, ptr %t8528
  %r8529 = load i64, ptr %t8528
  %r8530 = call i64 @rt_poke(i64 %r8526,i64 %r8529)
  store i64 %r8530, ptr %t8531
  store i64 0, ptr %t8506
  br label %L8509
L8509:
  store i64 1, ptr %t8532
  %r8533 = load i64, ptr %t8532
  %r8534 = load i64, ptr %t8436
  store i64 %r8534, ptr %t8535
  %r8536 = load i64, ptr %t8535
  %r8537 = call i64 @rt_set_shared(i64 %r8533,i64 %r8536)
  store i64 %r8537, ptr %t8538
  call void @tr_wake()
  %r8539 = call i64 @rt_unlock()
  store i64 %r8539, ptr %t8540
  store i64 0, ptr %t8541
  %r8542 = load i64, ptr %t8541
  ret i64 %r8542
}
define i64 @rt_task_listen(i64 %a218) {
entry:
  %t8543 = alloca i64
  %t8545 = alloca i64
  %t8547 = alloca i64
  %t8550 = alloca i64
  %t8552 = alloca i64
  %t8553 = alloca i64
  %t8556 = alloca i64
  %t8558 = alloca i64
  %t8563 = alloca i64
  %t8564 = alloca i64
  %t8569 = alloca i64
  %t8573 = alloca i64
  %t8576 = alloca i64
  %t8578 = alloca i64
  %t8583 = alloca i64
  %t8591 = alloca i64
  %t8592 = alloca i64
  %t8597 = alloca i64
  %t8604 = alloca i64
  %t8607 = alloca i64
  %t8608 = alloca i64
  %t8612 = alloca i64
  %t8615 = alloca i64
  %t8618 = alloca i64
  %t8620 = alloca i64
  %t8621 = alloca i64
  %t8625 = alloca i64
  %t8628 = alloca i64
  %t8629 = alloca i64
  %t8633 = alloca i64
  %t8636 = alloca i64
  %t8639 = alloca i64
  %t8600 = alloca i64
  %t8640 = alloca i64
  %t8643 = alloca i64
  %t8645 = alloca i64
  %t8650 = alloca i64
  %t8657 = alloca i64
  %t8660 = alloca i64
  %t8663 = alloca i64
  %t8653 = alloca i64
  %t8665 = alloca i64
  %t8666 = alloca i64
  %t8670 = alloca i64
  %t8673 = alloca i64
  %t8675 = alloca i64
  %t8677 = alloca i64
  %t8681 = alloca i64
  %t8683 = alloca i64
  %t8586 = alloca i64
  %t8687 = alloca i64
  %t8690 = alloca i64
  %t8691 = alloca i64
  %t8695 = alloca i64
  %t8698 = alloca i64
  %t8701 = alloca i64
  %t8703 = alloca i64
  %t8705 = alloca i64
  %t8706 = alloca i64
  %t8711 = alloca i64
  %t8719 = alloca i64
  %t8721 = alloca i64
  %t8723 = alloca i64
  %t8725 = alloca i64
  %t8714 = alloca i64
  store i64 %a218, ptr %t8543
  %r8544 = call i64 @rt_task_ready()
  store i64 %r8544, ptr %t8545
  %r8546 = call i64 @rt_lock()
  store i64 %r8546, ptr %t8547
  br label %L8548
L8548:
  store i64 0, ptr %t8550
  %r8551 = load i64, ptr %t8550
  store i64 %r8551, ptr %t8552
  store i64 0, ptr %t8553
  %r8554 = load i64, ptr %t8553
  %r8555 = call i64 @rt_shared(i64 %r8554)
  store i64 %r8555, ptr %t8556
  %r8557 = load i64, ptr %t8556
  store i64 %r8557, ptr %t8558
  br label %L8559
L8559:
  %r8562 = load i64, ptr %t8558
  store i64 %r8562, ptr %t8563
  store i64 0, ptr %t8564
  %r8565 = load i64, ptr %t8563
  %r8566 = load i64, ptr %t8564
  %r8567 = icmp ne i64 %r8565, %r8566
  %r8568 = zext i1 %r8567 to i64
  store i64 %r8568, ptr %t8569
  %r8570 = load i64, ptr %t8569
  %r8571 = icmp ne i64 %r8570, 0
  br i1 %r8571, label %L8560, label %L8561
L8560:
  %r8572 = load i64, ptr %t8558
  store i64 %r8572, ptr %t8573
  %r8574 = load i64, ptr %t8573
  %r8575 = call i64 @rt_peek(i64 %r8574)
  store i64 %r8575, ptr %t8576
  %r8577 = load i64, ptr %t8543
  store i64 %r8577, ptr %t8578
  %r8579 = load i64, ptr %t8576
  %r8580 = load i64, ptr %t8578
  %r8581 = icmp eq i64 %r8579, %r8580
  %r8582 = zext i1 %r8581 to i64
  store i64 %r8582, ptr %t8583
  %r8584 = load i64, ptr %t8583
  %r8585 = icmp ne i64 %r8584, 0
  store i64 zeroinitializer, ptr %t8586
  br i1 %r8585, label %L8587, label %L8589
L8587:
  %r8590 = load i64, ptr %t8552
  store i64 %r8590, ptr %t8591
  store i64 0, ptr %t8592
  %r8593 = load i64, ptr %t8591
  %r8594 = load i64, ptr %t8592
  %r8595 = icmp eq i64 %r8593, %r8594
  %r8596 = zext i1 %r8595 to i64
  store i64 %r8596, ptr %t8597
  %r8598 = load i64, ptr %t8597
  %r8599 = icmp ne i64 %r8598, 0
  store i64 zeroinitializer, ptr %t8600
  br i1 %r8599, label %L8601, label %L8602
L8601:
  store i64 0, ptr %t8604
  %r8605 = load i64, ptr %t8604
  %r8606 = load i64, ptr %t8558
  store i64 %r8606, ptr %t8607
  store i64 16, ptr %t8608
  %r8609 = load i64, ptr %t8607
  %r8610 = load i64, ptr %t8608
  %r8611 = call i64 @rt_add(i64 %r8609, i64 %r8610)
  store i64 %r8611, ptr %t8612
  %r8613 = load i64, ptr %t8612
  %r8614 = call i64 @rt_peek(i64 %r8613)
  store i64 %r8614, ptr %t8615
  %r8616 = load i64, ptr %t8615
  %r8617 = call i64 @rt_set_shared(i64 %r8605,i64 %r8616)
  store i64 %r8617, ptr %t8618
  store i64 0, ptr %t8600
  br label %L8603
L8602:
  %r8619 = load i64, ptr %t8552
  store i64 %r8619, ptr %t8620
  store i64 16, ptr %t8621
  %r8622 = load i64, ptr %t8620
  %r8623 = load i64, ptr %t8621
  %r8624 = call i64 @rt_add(i64 %r8622, i64 %r8623)
  store i64 %r8624, ptr %t8625
  %r8626 = load i64, ptr %t8625
  %r8627 = load i64, ptr %t8558
  store i64 %r8627, ptr %t8628
  store i64 16, ptr %t8629
  %r8630 = load i64, ptr %t8628
  %r8631 = load i64, ptr %t8629
  %r8632 = call i64 @rt_add(i64 %r8630, i64 %r8631)
  store i64 %r8632, ptr %t8633
  %r8634 = load i64, ptr %t8633
  %r8635 = call i64 @rt_peek(i64 %r8634)
  store i64 %r8635, ptr %t8636
  %r8637 = load i64, ptr %t8636
  %r8638 = call i64 @rt_poke(i64 %r8626,i64 %r8637)
  store i64 %r8638, ptr %t8639
  store i64 0, ptr %t8600
  br label %L8603
L8603:
  store i64 1, ptr %t8640
  %r8641 = load i64, ptr %t8640
  %r8642 = call i64 @rt_shared(i64 %r8641)
  store i64 %r8642, ptr %t8643
  %r8644 = load i64, ptr %t8558
  store i64 %r8644, ptr %t8645
  %r8646 = load i64, ptr %t8643
  %r8647 = load i64, ptr %t8645
  %r8648 = icmp eq i64 %r8646, %r8647
  %r8649 = zext i1 %r8648 to i64
  store i64 %r8649, ptr %t8650
  %r8651 = load i64, ptr %t8650
  %r8652 = icmp ne i64 %r8651, 0
  store i64 zeroinitializer, ptr %t8653
  br i1 %r8652, label %L8654, label %L8656
L8654:
  store i64 1, ptr %t8657
  %r8658 = load i64, ptr %t8657
  %r8659 = load i64, ptr %t8552
  store i64 %r8659, ptr %t8660
  %r8661 = load i64, ptr %t8660
  %r8662 = call i64 @rt_set_shared(i64 %r8658,i64 %r8661)
  store i64 %r8662, ptr %t8663
  store i64 0, ptr %t8653
  br label %L8656
L8656:
  %r8664 = load i64, ptr %t8558
  store i64 %r8664, ptr %t8665
  store i64 8, ptr %t8666
  %r8667 = load i64, ptr %t8665
  %r8668 = load i64, ptr %t8666
  %r8669 = call i64 @rt_add(i64 %r8667, i64 %r8668)
  store i64 %r8669, ptr %t8670
  %r8671 = load i64, ptr %t8670
  %r8672 = call i64 @rt_peek(i64 %r8671)
  store i64 %r8672, ptr %t8673
  %r8674 = load i64, ptr %t8673
  store i64 %r8674, ptr %t8675
  %r8676 = load i64, ptr %t8558
  store i64 %r8676, ptr %t8677
  %r8678 = load i64, ptr %t8677
  %r8679 = load i64, ptr %t8677
  call void @free(i64 %r8679)
  %r8680 = call i64 @rt_unlock()
  store i64 %r8680, ptr %t8681
  %r8682 = load i64, ptr %t8675
  store i64 %r8682, ptr %t8683
  %r8684 = load i64, ptr %t8683
  ret i64 %r8684
L8685:
  store i64 0, ptr %t8586
  br label %L8589
L8589:
  %r8686 = load i64, ptr %t8558
  store i64 %r8686, ptr %t8687
  %r8688 = load i64, ptr %t8687
  store i64 %r8688, ptr %t8552
  %r8689 = load i64, ptr %t8558
  store i64 %r8689, ptr %t8690
  store i64 16, ptr %t8691
  %r8692 = load i64, ptr %t8690
  %r8693 = load i64, ptr %t8691
  %r8694 = call i64 @rt_add(i64 %r8692, i64 %r8693)
  store i64 %r8694, ptr %t8695
  %r8696 = load i64, ptr %t8695
  %r8697 = call i64 @rt_peek(i64 %r8696)
  store i64 %r8697, ptr %t8698
  %r8699 = load i64, ptr %t8698
  store i64 %r8699, ptr %t8558
  br label %L8559
L8561:
  %r8700 = call i64 @tr_wait()
  store i64 %r8700, ptr %t8701
  %r8702 = load i64, ptr %t8701
  store i64 %r8702, ptr %t8703
  %r8704 = load i64, ptr %t8703
  store i64 %r8704, ptr %t8705
  store i64 0, ptr %t8706
  %r8707 = load i64, ptr %t8705
  %r8708 = load i64, ptr %t8706
  %r8709 = icmp eq i64 %r8707, %r8708
  %r8710 = zext i1 %r8709 to i64
  store i64 %r8710, ptr %t8711
  %r8712 = load i64, ptr %t8711
  %r8713 = icmp ne i64 %r8712, 0
  store i64 zeroinitializer, ptr %t8714
  br i1 %r8713, label %L8715, label %L8717
L8715:
  %r8718 = call i64 @rt_unlock()
  store i64 %r8718, ptr %t8719
  %r8720 = call i64 @rt_m_prefix()
  store i64 %r8720, ptr %t8721
  %r8722 = call i64 @rt_m_sig_wait()
  store i64 %r8722, ptr %t8723
  %r8724 = call i64 @rt_task_fail()
  store i64 %r8724, ptr %t8725
  %r8726 = load i64, ptr %t8725
  ret i64 %r8726
L8727:
  store i64 0, ptr %t8714
  br label %L8717
L8717:
  br label %L8548
L8549:
  ret i64 0
}
@train_zero = private constant [1 x i64] zeroinitializer

