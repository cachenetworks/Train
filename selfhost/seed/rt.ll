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
declare i32 @putchar(i32)
declare void @exit(i32)
define i64 @rt_peek8(i64 %a48) {
entry:
  %t142 = alloca i64
  %t144 = alloca i64
  %t148 = alloca i64
  store i64 %a48, ptr %t142
  %r143 = load i64, ptr %t142
  store i64 %r143, ptr %t144
  %r145 = load i64, ptr %t144
  %r146 = load i64, ptr %t144
  %r147 = call i64 @tr_peek8(i64 %r146)
  store i64 %r147, ptr %t148
  %r149 = load i64, ptr %t148
  ret i64 %r149
}
define i64 @rt_poke8(i64 %a49,i64 %a50) {
entry:
  %t150 = alloca i64
  %t151 = alloca i64
  %t153 = alloca i64
  %t156 = alloca i64
  store i64 %a49, ptr %t150
  store i64 %a50, ptr %t151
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
define i64 @rt_peek(i64 %a51) {
entry:
  %t160 = alloca i64
  %t162 = alloca i64
  %t166 = alloca i64
  store i64 %a51, ptr %t160
  %r161 = load i64, ptr %t160
  store i64 %r161, ptr %t162
  %r163 = load i64, ptr %t162
  %r164 = load i64, ptr %t162
  %r165 = call i64 @tr_peek64(i64 %r164)
  store i64 %r165, ptr %t166
  %r167 = load i64, ptr %t166
  ret i64 %r167
}
define i64 @rt_poke(i64 %a52,i64 %a53) {
entry:
  %t168 = alloca i64
  %t169 = alloca i64
  %t171 = alloca i64
  %t174 = alloca i64
  store i64 %a52, ptr %t168
  store i64 %a53, ptr %t169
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
define i64 @rt_at(i64 %a54,i64 %a55) {
entry:
  %t178 = alloca i64
  %t179 = alloca i64
  %t181 = alloca i64
  %t184 = alloca i64
  %t186 = alloca i64
  %t192 = alloca i64
  store i64 %a54, ptr %t178
  store i64 %a55, ptr %t179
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
define i64 @rt_slot(i64 %a56,i64 %a57,i64 %a58) {
entry:
  %t194 = alloca i64
  %t195 = alloca i64
  %t196 = alloca i64
  %t198 = alloca i64
  %t201 = alloca i64
  %t204 = alloca i64
  %t210 = alloca i64
  store i64 %a56, ptr %t194
  store i64 %a57, ptr %t195
  store i64 %a58, ptr %t196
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
define i64 @rt_err(i64 %a59) {
entry:
  %t212 = alloca i64
  %t214 = alloca i64
  store i64 %a59, ptr %t212
  %r213 = load i64, ptr %t212
  store i64 %r213, ptr %t214
  %r215 = load i64, ptr %t214
  %r216 = load i64, ptr %t214
  call void @tr_err(i64 %r216)
  ret i64 0
}
define i64 @rt_quit(i64 %a60) {
entry:
  %t217 = alloca i64
  %t219 = alloca i64
  store i64 %a60, ptr %t217
  %r218 = load i64, ptr %t217
  store i64 %r218, ptr %t219
  %r220 = load i64, ptr %t219
  %r221 = load i64, ptr %t219
  %r222 = trunc i64 %r221 to i32
  call void @exit(i32 %r222)
  ret i64 0
}
define i64 @rt_out(i64 %a61) {
entry:
  %t223 = alloca i64
  %t225 = alloca i64
  %t228 = alloca i64
  %t234 = alloca i64
  %t236 = alloca i64
  %t238 = alloca i64
  %t239 = alloca i64
  %t244 = alloca i64
  %t251 = alloca i64
  %t254 = alloca i64
  %t247 = alloca i64
  store i64 %a61, ptr %t223
  %r224 = load i64, ptr %t223
  store i64 %r224, ptr %t225
  %r226 = load i64, ptr %t225
  %r227 = call i64 @rt_wconvert(i64 %r226, i64 7, i64 6)
  store i64 %r227, ptr %t228
  %r229 = load i64, ptr %t228
  %r230 = load i64, ptr %t228
  %r231 = trunc i64 %r230 to i32
  %r232 = call i32 @putchar(i32 %r231)
  %r233 = sext i32 %r232 to i64
  store i64 %r233, ptr %t234
  %r235 = load i64, ptr %t234
  store i64 %r235, ptr %t236
  %r237 = load i64, ptr %t236
  store i64 %r237, ptr %t238
  store i64 0, ptr %t239
  %r240 = load i64, ptr %t238
  %r241 = load i64, ptr %t239
  %r242 = icmp slt i64 %r240, %r241
  %r243 = zext i1 %r242 to i64
  store i64 %r243, ptr %t244
  %r245 = load i64, ptr %t244
  %r246 = icmp ne i64 %r245, 0
  store i64 zeroinitializer, ptr %t247
  br i1 %r246, label %L248, label %L250
L248:
  store i64 102, ptr %t251
  %r252 = load i64, ptr %t251
  %r253 = call i64 @rt_quit(i64 %r252)
  store i64 %r253, ptr %t254
  store i64 0, ptr %t247
  br label %L250
L250:
  %r255 = load i64, ptr %t247
  ret i64 %r255
}
define i64 @rt_st(i64 %a62) {
entry:
  %t256 = alloca i64
  %t258 = alloca i64
  %t260 = alloca i64
  %t262 = alloca i64
  %t265 = alloca i64
  %t268 = alloca i64
  %t271 = alloca i64
  store i64 %a62, ptr %t256
  %r257 = call i64 @tr_state()
  store i64 %r257, ptr %t258
  %r259 = load i64, ptr %t258
  store i64 %r259, ptr %t260
  %r261 = load i64, ptr %t260
  store i64 %r261, ptr %t262
  %r263 = load i64, ptr %t262
  %r264 = load i64, ptr %t256
  store i64 %r264, ptr %t265
  %r266 = load i64, ptr %t265
  %r267 = call i64 @rt_at(i64 %r263,i64 %r266)
  store i64 %r267, ptr %t268
  %r269 = load i64, ptr %t268
  %r270 = call i64 @rt_peek(i64 %r269)
  store i64 %r270, ptr %t271
  %r272 = load i64, ptr %t271
  ret i64 %r272
}
define i64 @rt_set_st(i64 %a63,i64 %a64) {
entry:
  %t273 = alloca i64
  %t274 = alloca i64
  %t276 = alloca i64
  %t278 = alloca i64
  %t280 = alloca i64
  %t283 = alloca i64
  %t286 = alloca i64
  %t289 = alloca i64
  %t292 = alloca i64
  store i64 %a63, ptr %t273
  store i64 %a64, ptr %t274
  %r275 = call i64 @tr_state()
  store i64 %r275, ptr %t276
  %r277 = load i64, ptr %t276
  store i64 %r277, ptr %t278
  %r279 = load i64, ptr %t278
  store i64 %r279, ptr %t280
  %r281 = load i64, ptr %t280
  %r282 = load i64, ptr %t273
  store i64 %r282, ptr %t283
  %r284 = load i64, ptr %t283
  %r285 = call i64 @rt_at(i64 %r281,i64 %r284)
  store i64 %r285, ptr %t286
  %r287 = load i64, ptr %t286
  %r288 = load i64, ptr %t274
  store i64 %r288, ptr %t289
  %r290 = load i64, ptr %t289
  %r291 = call i64 @rt_poke(i64 %r287,i64 %r290)
  store i64 %r291, ptr %t292
  ret i64 0
}
define i64 @rt_m_alloc() {
entry:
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
  store i64 97, ptr %t293
  %r294 = load i64, ptr %t293
  %r295 = call i64 @rt_err(i64 %r294)
  store i64 %r295, ptr %t296
  store i64 108, ptr %t297
  %r298 = load i64, ptr %t297
  %r299 = call i64 @rt_err(i64 %r298)
  store i64 %r299, ptr %t300
  store i64 108, ptr %t301
  %r302 = load i64, ptr %t301
  %r303 = call i64 @rt_err(i64 %r302)
  store i64 %r303, ptr %t304
  store i64 111, ptr %t305
  %r306 = load i64, ptr %t305
  %r307 = call i64 @rt_err(i64 %r306)
  store i64 %r307, ptr %t308
  store i64 99, ptr %t309
  %r310 = load i64, ptr %t309
  %r311 = call i64 @rt_err(i64 %r310)
  store i64 %r311, ptr %t312
  store i64 97, ptr %t313
  %r314 = load i64, ptr %t313
  %r315 = call i64 @rt_err(i64 %r314)
  store i64 %r315, ptr %t316
  store i64 116, ptr %t317
  %r318 = load i64, ptr %t317
  %r319 = call i64 @rt_err(i64 %r318)
  store i64 %r319, ptr %t320
  store i64 105, ptr %t321
  %r322 = load i64, ptr %t321
  %r323 = call i64 @rt_err(i64 %r322)
  store i64 %r323, ptr %t324
  store i64 111, ptr %t325
  %r326 = load i64, ptr %t325
  %r327 = call i64 @rt_err(i64 %r326)
  store i64 %r327, ptr %t328
  store i64 110, ptr %t329
  %r330 = load i64, ptr %t329
  %r331 = call i64 @rt_err(i64 %r330)
  store i64 %r331, ptr %t332
  store i64 32, ptr %t333
  %r334 = load i64, ptr %t333
  %r335 = call i64 @rt_err(i64 %r334)
  store i64 %r335, ptr %t336
  store i64 102, ptr %t337
  %r338 = load i64, ptr %t337
  %r339 = call i64 @rt_err(i64 %r338)
  store i64 %r339, ptr %t340
  store i64 97, ptr %t341
  %r342 = load i64, ptr %t341
  %r343 = call i64 @rt_err(i64 %r342)
  store i64 %r343, ptr %t344
  store i64 105, ptr %t345
  %r346 = load i64, ptr %t345
  %r347 = call i64 @rt_err(i64 %r346)
  store i64 %r347, ptr %t348
  store i64 108, ptr %t349
  %r350 = load i64, ptr %t349
  %r351 = call i64 @rt_err(i64 %r350)
  store i64 %r351, ptr %t352
  store i64 101, ptr %t353
  %r354 = load i64, ptr %t353
  %r355 = call i64 @rt_err(i64 %r354)
  store i64 %r355, ptr %t356
  store i64 100, ptr %t357
  %r358 = load i64, ptr %t357
  %r359 = call i64 @rt_err(i64 %r358)
  store i64 %r359, ptr %t360
  ret i64 0
}
define i64 @rt_m_str_range() {
entry:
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
  store i64 115, ptr %t361
  %r362 = load i64, ptr %t361
  %r363 = call i64 @rt_err(i64 %r362)
  store i64 %r363, ptr %t364
  store i64 116, ptr %t365
  %r366 = load i64, ptr %t365
  %r367 = call i64 @rt_err(i64 %r366)
  store i64 %r367, ptr %t368
  store i64 114, ptr %t369
  %r370 = load i64, ptr %t369
  %r371 = call i64 @rt_err(i64 %r370)
  store i64 %r371, ptr %t372
  store i64 105, ptr %t373
  %r374 = load i64, ptr %t373
  %r375 = call i64 @rt_err(i64 %r374)
  store i64 %r375, ptr %t376
  store i64 110, ptr %t377
  %r378 = load i64, ptr %t377
  %r379 = call i64 @rt_err(i64 %r378)
  store i64 %r379, ptr %t380
  store i64 103, ptr %t381
  %r382 = load i64, ptr %t381
  %r383 = call i64 @rt_err(i64 %r382)
  store i64 %r383, ptr %t384
  store i64 32, ptr %t385
  %r386 = load i64, ptr %t385
  %r387 = call i64 @rt_err(i64 %r386)
  store i64 %r387, ptr %t388
  store i64 104, ptr %t389
  %r390 = load i64, ptr %t389
  %r391 = call i64 @rt_err(i64 %r390)
  store i64 %r391, ptr %t392
  store i64 97, ptr %t393
  %r394 = load i64, ptr %t393
  %r395 = call i64 @rt_err(i64 %r394)
  store i64 %r395, ptr %t396
  store i64 110, ptr %t397
  %r398 = load i64, ptr %t397
  %r399 = call i64 @rt_err(i64 %r398)
  store i64 %r399, ptr %t400
  store i64 100, ptr %t401
  %r402 = load i64, ptr %t401
  %r403 = call i64 @rt_err(i64 %r402)
  store i64 %r403, ptr %t404
  store i64 108, ptr %t405
  %r406 = load i64, ptr %t405
  %r407 = call i64 @rt_err(i64 %r406)
  store i64 %r407, ptr %t408
  store i64 101, ptr %t409
  %r410 = load i64, ptr %t409
  %r411 = call i64 @rt_err(i64 %r410)
  store i64 %r411, ptr %t412
  store i64 32, ptr %t413
  %r414 = load i64, ptr %t413
  %r415 = call i64 @rt_err(i64 %r414)
  store i64 %r415, ptr %t416
  store i64 111, ptr %t417
  %r418 = load i64, ptr %t417
  %r419 = call i64 @rt_err(i64 %r418)
  store i64 %r419, ptr %t420
  store i64 117, ptr %t421
  %r422 = load i64, ptr %t421
  %r423 = call i64 @rt_err(i64 %r422)
  store i64 %r423, ptr %t424
  store i64 116, ptr %t425
  %r426 = load i64, ptr %t425
  %r427 = call i64 @rt_err(i64 %r426)
  store i64 %r427, ptr %t428
  store i64 32, ptr %t429
  %r430 = load i64, ptr %t429
  %r431 = call i64 @rt_err(i64 %r430)
  store i64 %r431, ptr %t432
  store i64 111, ptr %t433
  %r434 = load i64, ptr %t433
  %r435 = call i64 @rt_err(i64 %r434)
  store i64 %r435, ptr %t436
  store i64 102, ptr %t437
  %r438 = load i64, ptr %t437
  %r439 = call i64 @rt_err(i64 %r438)
  store i64 %r439, ptr %t440
  store i64 32, ptr %t441
  %r442 = load i64, ptr %t441
  %r443 = call i64 @rt_err(i64 %r442)
  store i64 %r443, ptr %t444
  store i64 114, ptr %t445
  %r446 = load i64, ptr %t445
  %r447 = call i64 @rt_err(i64 %r446)
  store i64 %r447, ptr %t448
  store i64 97, ptr %t449
  %r450 = load i64, ptr %t449
  %r451 = call i64 @rt_err(i64 %r450)
  store i64 %r451, ptr %t452
  store i64 110, ptr %t453
  %r454 = load i64, ptr %t453
  %r455 = call i64 @rt_err(i64 %r454)
  store i64 %r455, ptr %t456
  store i64 103, ptr %t457
  %r458 = load i64, ptr %t457
  %r459 = call i64 @rt_err(i64 %r458)
  store i64 %r459, ptr %t460
  store i64 101, ptr %t461
  %r462 = load i64, ptr %t461
  %r463 = call i64 @rt_err(i64 %r462)
  store i64 %r463, ptr %t464
  ret i64 0
}
define i64 @rt_m_str_freed() {
entry:
  %t465 = alloca i64
  %t468 = alloca i64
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
  store i64 117, ptr %t465
  %r466 = load i64, ptr %t465
  %r467 = call i64 @rt_err(i64 %r466)
  store i64 %r467, ptr %t468
  store i64 115, ptr %t469
  %r470 = load i64, ptr %t469
  %r471 = call i64 @rt_err(i64 %r470)
  store i64 %r471, ptr %t472
  store i64 101, ptr %t473
  %r474 = load i64, ptr %t473
  %r475 = call i64 @rt_err(i64 %r474)
  store i64 %r475, ptr %t476
  store i64 32, ptr %t477
  %r478 = load i64, ptr %t477
  %r479 = call i64 @rt_err(i64 %r478)
  store i64 %r479, ptr %t480
  store i64 111, ptr %t481
  %r482 = load i64, ptr %t481
  %r483 = call i64 @rt_err(i64 %r482)
  store i64 %r483, ptr %t484
  store i64 102, ptr %t485
  %r486 = load i64, ptr %t485
  %r487 = call i64 @rt_err(i64 %r486)
  store i64 %r487, ptr %t488
  store i64 32, ptr %t489
  %r490 = load i64, ptr %t489
  %r491 = call i64 @rt_err(i64 %r490)
  store i64 %r491, ptr %t492
  store i64 97, ptr %t493
  %r494 = load i64, ptr %t493
  %r495 = call i64 @rt_err(i64 %r494)
  store i64 %r495, ptr %t496
  store i64 32, ptr %t497
  %r498 = load i64, ptr %t497
  %r499 = call i64 @rt_err(i64 %r498)
  store i64 %r499, ptr %t500
  store i64 102, ptr %t501
  %r502 = load i64, ptr %t501
  %r503 = call i64 @rt_err(i64 %r502)
  store i64 %r503, ptr %t504
  store i64 114, ptr %t505
  %r506 = load i64, ptr %t505
  %r507 = call i64 @rt_err(i64 %r506)
  store i64 %r507, ptr %t508
  store i64 101, ptr %t509
  %r510 = load i64, ptr %t509
  %r511 = call i64 @rt_err(i64 %r510)
  store i64 %r511, ptr %t512
  store i64 101, ptr %t513
  %r514 = load i64, ptr %t513
  %r515 = call i64 @rt_err(i64 %r514)
  store i64 %r515, ptr %t516
  store i64 100, ptr %t517
  %r518 = load i64, ptr %t517
  %r519 = call i64 @rt_err(i64 %r518)
  store i64 %r519, ptr %t520
  store i64 32, ptr %t521
  %r522 = load i64, ptr %t521
  %r523 = call i64 @rt_err(i64 %r522)
  store i64 %r523, ptr %t524
  store i64 83, ptr %t525
  %r526 = load i64, ptr %t525
  %r527 = call i64 @rt_err(i64 %r526)
  store i64 %r527, ptr %t528
  store i64 116, ptr %t529
  %r530 = load i64, ptr %t529
  %r531 = call i64 @rt_err(i64 %r530)
  store i64 %r531, ptr %t532
  store i64 114, ptr %t533
  %r534 = load i64, ptr %t533
  %r535 = call i64 @rt_err(i64 %r534)
  store i64 %r535, ptr %t536
  store i64 105, ptr %t537
  %r538 = load i64, ptr %t537
  %r539 = call i64 @rt_err(i64 %r538)
  store i64 %r539, ptr %t540
  store i64 110, ptr %t541
  %r542 = load i64, ptr %t541
  %r543 = call i64 @rt_err(i64 %r542)
  store i64 %r543, ptr %t544
  store i64 103, ptr %t545
  %r546 = load i64, ptr %t545
  %r547 = call i64 @rt_err(i64 %r546)
  store i64 %r547, ptr %t548
  ret i64 0
}
define i64 @rt_m_vec_range() {
entry:
  %t549 = alloca i64
  %t552 = alloca i64
  %t553 = alloca i64
  %t556 = alloca i64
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
  store i64 118, ptr %t549
  %r550 = load i64, ptr %t549
  %r551 = call i64 @rt_err(i64 %r550)
  store i64 %r551, ptr %t552
  store i64 101, ptr %t553
  %r554 = load i64, ptr %t553
  %r555 = call i64 @rt_err(i64 %r554)
  store i64 %r555, ptr %t556
  store i64 99, ptr %t557
  %r558 = load i64, ptr %t557
  %r559 = call i64 @rt_err(i64 %r558)
  store i64 %r559, ptr %t560
  store i64 32, ptr %t561
  %r562 = load i64, ptr %t561
  %r563 = call i64 @rt_err(i64 %r562)
  store i64 %r563, ptr %t564
  store i64 104, ptr %t565
  %r566 = load i64, ptr %t565
  %r567 = call i64 @rt_err(i64 %r566)
  store i64 %r567, ptr %t568
  store i64 97, ptr %t569
  %r570 = load i64, ptr %t569
  %r571 = call i64 @rt_err(i64 %r570)
  store i64 %r571, ptr %t572
  store i64 110, ptr %t573
  %r574 = load i64, ptr %t573
  %r575 = call i64 @rt_err(i64 %r574)
  store i64 %r575, ptr %t576
  store i64 100, ptr %t577
  %r578 = load i64, ptr %t577
  %r579 = call i64 @rt_err(i64 %r578)
  store i64 %r579, ptr %t580
  store i64 108, ptr %t581
  %r582 = load i64, ptr %t581
  %r583 = call i64 @rt_err(i64 %r582)
  store i64 %r583, ptr %t584
  store i64 101, ptr %t585
  %r586 = load i64, ptr %t585
  %r587 = call i64 @rt_err(i64 %r586)
  store i64 %r587, ptr %t588
  store i64 32, ptr %t589
  %r590 = load i64, ptr %t589
  %r591 = call i64 @rt_err(i64 %r590)
  store i64 %r591, ptr %t592
  store i64 111, ptr %t593
  %r594 = load i64, ptr %t593
  %r595 = call i64 @rt_err(i64 %r594)
  store i64 %r595, ptr %t596
  store i64 117, ptr %t597
  %r598 = load i64, ptr %t597
  %r599 = call i64 @rt_err(i64 %r598)
  store i64 %r599, ptr %t600
  store i64 116, ptr %t601
  %r602 = load i64, ptr %t601
  %r603 = call i64 @rt_err(i64 %r602)
  store i64 %r603, ptr %t604
  store i64 32, ptr %t605
  %r606 = load i64, ptr %t605
  %r607 = call i64 @rt_err(i64 %r606)
  store i64 %r607, ptr %t608
  store i64 111, ptr %t609
  %r610 = load i64, ptr %t609
  %r611 = call i64 @rt_err(i64 %r610)
  store i64 %r611, ptr %t612
  store i64 102, ptr %t613
  %r614 = load i64, ptr %t613
  %r615 = call i64 @rt_err(i64 %r614)
  store i64 %r615, ptr %t616
  store i64 32, ptr %t617
  %r618 = load i64, ptr %t617
  %r619 = call i64 @rt_err(i64 %r618)
  store i64 %r619, ptr %t620
  store i64 114, ptr %t621
  %r622 = load i64, ptr %t621
  %r623 = call i64 @rt_err(i64 %r622)
  store i64 %r623, ptr %t624
  store i64 97, ptr %t625
  %r626 = load i64, ptr %t625
  %r627 = call i64 @rt_err(i64 %r626)
  store i64 %r627, ptr %t628
  store i64 110, ptr %t629
  %r630 = load i64, ptr %t629
  %r631 = call i64 @rt_err(i64 %r630)
  store i64 %r631, ptr %t632
  store i64 103, ptr %t633
  %r634 = load i64, ptr %t633
  %r635 = call i64 @rt_err(i64 %r634)
  store i64 %r635, ptr %t636
  store i64 101, ptr %t637
  %r638 = load i64, ptr %t637
  %r639 = call i64 @rt_err(i64 %r638)
  store i64 %r639, ptr %t640
  ret i64 0
}
define i64 @rt_m_vec_freed() {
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
  store i64 117, ptr %t641
  %r642 = load i64, ptr %t641
  %r643 = call i64 @rt_err(i64 %r642)
  store i64 %r643, ptr %t644
  store i64 115, ptr %t645
  %r646 = load i64, ptr %t645
  %r647 = call i64 @rt_err(i64 %r646)
  store i64 %r647, ptr %t648
  store i64 101, ptr %t649
  %r650 = load i64, ptr %t649
  %r651 = call i64 @rt_err(i64 %r650)
  store i64 %r651, ptr %t652
  store i64 32, ptr %t653
  %r654 = load i64, ptr %t653
  %r655 = call i64 @rt_err(i64 %r654)
  store i64 %r655, ptr %t656
  store i64 111, ptr %t657
  %r658 = load i64, ptr %t657
  %r659 = call i64 @rt_err(i64 %r658)
  store i64 %r659, ptr %t660
  store i64 102, ptr %t661
  %r662 = load i64, ptr %t661
  %r663 = call i64 @rt_err(i64 %r662)
  store i64 %r663, ptr %t664
  store i64 32, ptr %t665
  %r666 = load i64, ptr %t665
  %r667 = call i64 @rt_err(i64 %r666)
  store i64 %r667, ptr %t668
  store i64 97, ptr %t669
  %r670 = load i64, ptr %t669
  %r671 = call i64 @rt_err(i64 %r670)
  store i64 %r671, ptr %t672
  store i64 32, ptr %t673
  %r674 = load i64, ptr %t673
  %r675 = call i64 @rt_err(i64 %r674)
  store i64 %r675, ptr %t676
  store i64 102, ptr %t677
  %r678 = load i64, ptr %t677
  %r679 = call i64 @rt_err(i64 %r678)
  store i64 %r679, ptr %t680
  store i64 114, ptr %t681
  %r682 = load i64, ptr %t681
  %r683 = call i64 @rt_err(i64 %r682)
  store i64 %r683, ptr %t684
  store i64 101, ptr %t685
  %r686 = load i64, ptr %t685
  %r687 = call i64 @rt_err(i64 %r686)
  store i64 %r687, ptr %t688
  store i64 101, ptr %t689
  %r690 = load i64, ptr %t689
  %r691 = call i64 @rt_err(i64 %r690)
  store i64 %r691, ptr %t692
  store i64 100, ptr %t693
  %r694 = load i64, ptr %t693
  %r695 = call i64 @rt_err(i64 %r694)
  store i64 %r695, ptr %t696
  store i64 32, ptr %t697
  %r698 = load i64, ptr %t697
  %r699 = call i64 @rt_err(i64 %r698)
  store i64 %r699, ptr %t700
  store i64 86, ptr %t701
  %r702 = load i64, ptr %t701
  %r703 = call i64 @rt_err(i64 %r702)
  store i64 %r703, ptr %t704
  store i64 101, ptr %t705
  %r706 = load i64, ptr %t705
  %r707 = call i64 @rt_err(i64 %r706)
  store i64 %r707, ptr %t708
  store i64 99, ptr %t709
  %r710 = load i64, ptr %t709
  %r711 = call i64 @rt_err(i64 %r710)
  store i64 %r711, ptr %t712
  ret i64 0
}
define i64 @rt_m_drop_hook() {
entry:
  %t713 = alloca i64
  %t716 = alloca i64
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
  store i64 109, ptr %t713
  %r714 = load i64, ptr %t713
  %r715 = call i64 @rt_err(i64 %r714)
  store i64 %r715, ptr %t716
  store i64 105, ptr %t717
  %r718 = load i64, ptr %t717
  %r719 = call i64 @rt_err(i64 %r718)
  store i64 %r719, ptr %t720
  store i64 115, ptr %t721
  %r722 = load i64, ptr %t721
  %r723 = call i64 @rt_err(i64 %r722)
  store i64 %r723, ptr %t724
  store i64 115, ptr %t725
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
  store i64 103, ptr %t737
  %r738 = load i64, ptr %t737
  %r739 = call i64 @rt_err(i64 %r738)
  store i64 %r739, ptr %t740
  store i64 32, ptr %t741
  %r742 = load i64, ptr %t741
  %r743 = call i64 @rt_err(i64 %r742)
  store i64 %r743, ptr %t744
  store i64 100, ptr %t745
  %r746 = load i64, ptr %t745
  %r747 = call i64 @rt_err(i64 %r746)
  store i64 %r747, ptr %t748
  store i64 114, ptr %t749
  %r750 = load i64, ptr %t749
  %r751 = call i64 @rt_err(i64 %r750)
  store i64 %r751, ptr %t752
  store i64 111, ptr %t753
  %r754 = load i64, ptr %t753
  %r755 = call i64 @rt_err(i64 %r754)
  store i64 %r755, ptr %t756
  store i64 112, ptr %t757
  %r758 = load i64, ptr %t757
  %r759 = call i64 @rt_err(i64 %r758)
  store i64 %r759, ptr %t760
  store i64 32, ptr %t761
  %r762 = load i64, ptr %t761
  %r763 = call i64 @rt_err(i64 %r762)
  store i64 %r763, ptr %t764
  store i64 104, ptr %t765
  %r766 = load i64, ptr %t765
  %r767 = call i64 @rt_err(i64 %r766)
  store i64 %r767, ptr %t768
  store i64 111, ptr %t769
  %r770 = load i64, ptr %t769
  %r771 = call i64 @rt_err(i64 %r770)
  store i64 %r771, ptr %t772
  store i64 111, ptr %t773
  %r774 = load i64, ptr %t773
  %r775 = call i64 @rt_err(i64 %r774)
  store i64 %r775, ptr %t776
  store i64 107, ptr %t777
  %r778 = load i64, ptr %t777
  %r779 = call i64 @rt_err(i64 %r778)
  store i64 %r779, ptr %t780
  ret i64 0
}
define i64 @rt_m_copy_hook() {
entry:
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
  %t845 = alloca i64
  %t848 = alloca i64
  store i64 109, ptr %t781
  %r782 = load i64, ptr %t781
  %r783 = call i64 @rt_err(i64 %r782)
  store i64 %r783, ptr %t784
  store i64 105, ptr %t785
  %r786 = load i64, ptr %t785
  %r787 = call i64 @rt_err(i64 %r786)
  store i64 %r787, ptr %t788
  store i64 115, ptr %t789
  %r790 = load i64, ptr %t789
  %r791 = call i64 @rt_err(i64 %r790)
  store i64 %r791, ptr %t792
  store i64 115, ptr %t793
  %r794 = load i64, ptr %t793
  %r795 = call i64 @rt_err(i64 %r794)
  store i64 %r795, ptr %t796
  store i64 105, ptr %t797
  %r798 = load i64, ptr %t797
  %r799 = call i64 @rt_err(i64 %r798)
  store i64 %r799, ptr %t800
  store i64 110, ptr %t801
  %r802 = load i64, ptr %t801
  %r803 = call i64 @rt_err(i64 %r802)
  store i64 %r803, ptr %t804
  store i64 103, ptr %t805
  %r806 = load i64, ptr %t805
  %r807 = call i64 @rt_err(i64 %r806)
  store i64 %r807, ptr %t808
  store i64 32, ptr %t809
  %r810 = load i64, ptr %t809
  %r811 = call i64 @rt_err(i64 %r810)
  store i64 %r811, ptr %t812
  store i64 99, ptr %t813
  %r814 = load i64, ptr %t813
  %r815 = call i64 @rt_err(i64 %r814)
  store i64 %r815, ptr %t816
  store i64 111, ptr %t817
  %r818 = load i64, ptr %t817
  %r819 = call i64 @rt_err(i64 %r818)
  store i64 %r819, ptr %t820
  store i64 112, ptr %t821
  %r822 = load i64, ptr %t821
  %r823 = call i64 @rt_err(i64 %r822)
  store i64 %r823, ptr %t824
  store i64 121, ptr %t825
  %r826 = load i64, ptr %t825
  %r827 = call i64 @rt_err(i64 %r826)
  store i64 %r827, ptr %t828
  store i64 32, ptr %t829
  %r830 = load i64, ptr %t829
  %r831 = call i64 @rt_err(i64 %r830)
  store i64 %r831, ptr %t832
  store i64 104, ptr %t833
  %r834 = load i64, ptr %t833
  %r835 = call i64 @rt_err(i64 %r834)
  store i64 %r835, ptr %t836
  store i64 111, ptr %t837
  %r838 = load i64, ptr %t837
  %r839 = call i64 @rt_err(i64 %r838)
  store i64 %r839, ptr %t840
  store i64 111, ptr %t841
  %r842 = load i64, ptr %t841
  %r843 = call i64 @rt_err(i64 %r842)
  store i64 %r843, ptr %t844
  store i64 107, ptr %t845
  %r846 = load i64, ptr %t845
  %r847 = call i64 @rt_err(i64 %r846)
  store i64 %r847, ptr %t848
  ret i64 0
}
define i64 @rt_m_oob() {
entry:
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
  %t929 = alloca i64
  %t932 = alloca i64
  %t933 = alloca i64
  %t936 = alloca i64
  %t937 = alloca i64
  %t940 = alloca i64
  %t941 = alloca i64
  %t944 = alloca i64
  %t945 = alloca i64
  %t948 = alloca i64
  %t949 = alloca i64
  %t952 = alloca i64
  %t953 = alloca i64
  %t956 = alloca i64
  %t957 = alloca i64
  %t960 = alloca i64
  %t961 = alloca i64
  %t964 = alloca i64
  %t965 = alloca i64
  %t968 = alloca i64
  %t969 = alloca i64
  %t972 = alloca i64
  %t973 = alloca i64
  %t976 = alloca i64
  %t977 = alloca i64
  %t980 = alloca i64
  %t981 = alloca i64
  %t984 = alloca i64
  %t985 = alloca i64
  %t988 = alloca i64
  store i64 105, ptr %t849
  %r850 = load i64, ptr %t849
  %r851 = call i64 @rt_err(i64 %r850)
  store i64 %r851, ptr %t852
  store i64 110, ptr %t853
  %r854 = load i64, ptr %t853
  %r855 = call i64 @rt_err(i64 %r854)
  store i64 %r855, ptr %t856
  store i64 100, ptr %t857
  %r858 = load i64, ptr %t857
  %r859 = call i64 @rt_err(i64 %r858)
  store i64 %r859, ptr %t860
  store i64 101, ptr %t861
  %r862 = load i64, ptr %t861
  %r863 = call i64 @rt_err(i64 %r862)
  store i64 %r863, ptr %t864
  store i64 120, ptr %t865
  %r866 = load i64, ptr %t865
  %r867 = call i64 @rt_err(i64 %r866)
  store i64 %r867, ptr %t868
  store i64 32, ptr %t869
  %r870 = load i64, ptr %t869
  %r871 = call i64 @rt_err(i64 %r870)
  store i64 %r871, ptr %t872
  store i64 111, ptr %t873
  %r874 = load i64, ptr %t873
  %r875 = call i64 @rt_err(i64 %r874)
  store i64 %r875, ptr %t876
  store i64 117, ptr %t877
  %r878 = load i64, ptr %t877
  %r879 = call i64 @rt_err(i64 %r878)
  store i64 %r879, ptr %t880
  store i64 116, ptr %t881
  %r882 = load i64, ptr %t881
  %r883 = call i64 @rt_err(i64 %r882)
  store i64 %r883, ptr %t884
  store i64 32, ptr %t885
  %r886 = load i64, ptr %t885
  %r887 = call i64 @rt_err(i64 %r886)
  store i64 %r887, ptr %t888
  store i64 111, ptr %t889
  %r890 = load i64, ptr %t889
  %r891 = call i64 @rt_err(i64 %r890)
  store i64 %r891, ptr %t892
  store i64 102, ptr %t893
  %r894 = load i64, ptr %t893
  %r895 = call i64 @rt_err(i64 %r894)
  store i64 %r895, ptr %t896
  store i64 32, ptr %t897
  %r898 = load i64, ptr %t897
  %r899 = call i64 @rt_err(i64 %r898)
  store i64 %r899, ptr %t900
  store i64 98, ptr %t901
  %r902 = load i64, ptr %t901
  %r903 = call i64 @rt_err(i64 %r902)
  store i64 %r903, ptr %t904
  store i64 111, ptr %t905
  %r906 = load i64, ptr %t905
  %r907 = call i64 @rt_err(i64 %r906)
  store i64 %r907, ptr %t908
  store i64 117, ptr %t909
  %r910 = load i64, ptr %t909
  %r911 = call i64 @rt_err(i64 %r910)
  store i64 %r911, ptr %t912
  store i64 110, ptr %t913
  %r914 = load i64, ptr %t913
  %r915 = call i64 @rt_err(i64 %r914)
  store i64 %r915, ptr %t916
  store i64 100, ptr %t917
  %r918 = load i64, ptr %t917
  %r919 = call i64 @rt_err(i64 %r918)
  store i64 %r919, ptr %t920
  store i64 115, ptr %t921
  %r922 = load i64, ptr %t921
  %r923 = call i64 @rt_err(i64 %r922)
  store i64 %r923, ptr %t924
  store i64 58, ptr %t925
  %r926 = load i64, ptr %t925
  %r927 = call i64 @rt_err(i64 %r926)
  store i64 %r927, ptr %t928
  store i64 32, ptr %t929
  %r930 = load i64, ptr %t929
  %r931 = call i64 @rt_err(i64 %r930)
  store i64 %r931, ptr %t932
  store i64 116, ptr %t933
  %r934 = load i64, ptr %t933
  %r935 = call i64 @rt_err(i64 %r934)
  store i64 %r935, ptr %t936
  store i64 104, ptr %t937
  %r938 = load i64, ptr %t937
  %r939 = call i64 @rt_err(i64 %r938)
  store i64 %r939, ptr %t940
  store i64 101, ptr %t941
  %r942 = load i64, ptr %t941
  %r943 = call i64 @rt_err(i64 %r942)
  store i64 %r943, ptr %t944
  store i64 32, ptr %t945
  %r946 = load i64, ptr %t945
  %r947 = call i64 @rt_err(i64 %r946)
  store i64 %r947, ptr %t948
  store i64 108, ptr %t949
  %r950 = load i64, ptr %t949
  %r951 = call i64 @rt_err(i64 %r950)
  store i64 %r951, ptr %t952
  store i64 101, ptr %t953
  %r954 = load i64, ptr %t953
  %r955 = call i64 @rt_err(i64 %r954)
  store i64 %r955, ptr %t956
  store i64 110, ptr %t957
  %r958 = load i64, ptr %t957
  %r959 = call i64 @rt_err(i64 %r958)
  store i64 %r959, ptr %t960
  store i64 103, ptr %t961
  %r962 = load i64, ptr %t961
  %r963 = call i64 @rt_err(i64 %r962)
  store i64 %r963, ptr %t964
  store i64 116, ptr %t965
  %r966 = load i64, ptr %t965
  %r967 = call i64 @rt_err(i64 %r966)
  store i64 %r967, ptr %t968
  store i64 104, ptr %t969
  %r970 = load i64, ptr %t969
  %r971 = call i64 @rt_err(i64 %r970)
  store i64 %r971, ptr %t972
  store i64 32, ptr %t973
  %r974 = load i64, ptr %t973
  %r975 = call i64 @rt_err(i64 %r974)
  store i64 %r975, ptr %t976
  store i64 105, ptr %t977
  %r978 = load i64, ptr %t977
  %r979 = call i64 @rt_err(i64 %r978)
  store i64 %r979, ptr %t980
  store i64 115, ptr %t981
  %r982 = load i64, ptr %t981
  %r983 = call i64 @rt_err(i64 %r982)
  store i64 %r983, ptr %t984
  store i64 32, ptr %t985
  %r986 = load i64, ptr %t985
  %r987 = call i64 @rt_err(i64 %r986)
  store i64 %r987, ptr %t988
  ret i64 0
}
define i64 @rt_m_vec_index() {
entry:
  %t989 = alloca i64
  %t992 = alloca i64
  %t993 = alloca i64
  %t996 = alloca i64
  %t997 = alloca i64
  %t1000 = alloca i64
  %t1001 = alloca i64
  %t1004 = alloca i64
  %t1005 = alloca i64
  %t1008 = alloca i64
  %t1009 = alloca i64
  %t1012 = alloca i64
  %t1013 = alloca i64
  %t1016 = alloca i64
  %t1017 = alloca i64
  %t1020 = alloca i64
  %t1021 = alloca i64
  %t1024 = alloca i64
  %t1025 = alloca i64
  %t1028 = alloca i64
  %t1029 = alloca i64
  %t1032 = alloca i64
  %t1033 = alloca i64
  %t1036 = alloca i64
  %t1037 = alloca i64
  %t1040 = alloca i64
  %t1041 = alloca i64
  %t1044 = alloca i64
  %t1045 = alloca i64
  %t1048 = alloca i64
  %t1049 = alloca i64
  %t1052 = alloca i64
  %t1053 = alloca i64
  %t1056 = alloca i64
  %t1057 = alloca i64
  %t1060 = alloca i64
  %t1061 = alloca i64
  %t1064 = alloca i64
  %t1065 = alloca i64
  %t1068 = alloca i64
  %t1069 = alloca i64
  %t1072 = alloca i64
  %t1073 = alloca i64
  %t1076 = alloca i64
  store i64 118, ptr %t989
  %r990 = load i64, ptr %t989
  %r991 = call i64 @rt_err(i64 %r990)
  store i64 %r991, ptr %t992
  store i64 101, ptr %t993
  %r994 = load i64, ptr %t993
  %r995 = call i64 @rt_err(i64 %r994)
  store i64 %r995, ptr %t996
  store i64 99, ptr %t997
  %r998 = load i64, ptr %t997
  %r999 = call i64 @rt_err(i64 %r998)
  store i64 %r999, ptr %t1000
  store i64 32, ptr %t1001
  %r1002 = load i64, ptr %t1001
  %r1003 = call i64 @rt_err(i64 %r1002)
  store i64 %r1003, ptr %t1004
  store i64 105, ptr %t1005
  %r1006 = load i64, ptr %t1005
  %r1007 = call i64 @rt_err(i64 %r1006)
  store i64 %r1007, ptr %t1008
  store i64 110, ptr %t1009
  %r1010 = load i64, ptr %t1009
  %r1011 = call i64 @rt_err(i64 %r1010)
  store i64 %r1011, ptr %t1012
  store i64 100, ptr %t1013
  %r1014 = load i64, ptr %t1013
  %r1015 = call i64 @rt_err(i64 %r1014)
  store i64 %r1015, ptr %t1016
  store i64 101, ptr %t1017
  %r1018 = load i64, ptr %t1017
  %r1019 = call i64 @rt_err(i64 %r1018)
  store i64 %r1019, ptr %t1020
  store i64 120, ptr %t1021
  %r1022 = load i64, ptr %t1021
  %r1023 = call i64 @rt_err(i64 %r1022)
  store i64 %r1023, ptr %t1024
  store i64 32, ptr %t1025
  %r1026 = load i64, ptr %t1025
  %r1027 = call i64 @rt_err(i64 %r1026)
  store i64 %r1027, ptr %t1028
  store i64 111, ptr %t1029
  %r1030 = load i64, ptr %t1029
  %r1031 = call i64 @rt_err(i64 %r1030)
  store i64 %r1031, ptr %t1032
  store i64 117, ptr %t1033
  %r1034 = load i64, ptr %t1033
  %r1035 = call i64 @rt_err(i64 %r1034)
  store i64 %r1035, ptr %t1036
  store i64 116, ptr %t1037
  %r1038 = load i64, ptr %t1037
  %r1039 = call i64 @rt_err(i64 %r1038)
  store i64 %r1039, ptr %t1040
  store i64 32, ptr %t1041
  %r1042 = load i64, ptr %t1041
  %r1043 = call i64 @rt_err(i64 %r1042)
  store i64 %r1043, ptr %t1044
  store i64 111, ptr %t1045
  %r1046 = load i64, ptr %t1045
  %r1047 = call i64 @rt_err(i64 %r1046)
  store i64 %r1047, ptr %t1048
  store i64 102, ptr %t1049
  %r1050 = load i64, ptr %t1049
  %r1051 = call i64 @rt_err(i64 %r1050)
  store i64 %r1051, ptr %t1052
  store i64 32, ptr %t1053
  %r1054 = load i64, ptr %t1053
  %r1055 = call i64 @rt_err(i64 %r1054)
  store i64 %r1055, ptr %t1056
  store i64 114, ptr %t1057
  %r1058 = load i64, ptr %t1057
  %r1059 = call i64 @rt_err(i64 %r1058)
  store i64 %r1059, ptr %t1060
  store i64 97, ptr %t1061
  %r1062 = load i64, ptr %t1061
  %r1063 = call i64 @rt_err(i64 %r1062)
  store i64 %r1063, ptr %t1064
  store i64 110, ptr %t1065
  %r1066 = load i64, ptr %t1065
  %r1067 = call i64 @rt_err(i64 %r1066)
  store i64 %r1067, ptr %t1068
  store i64 103, ptr %t1069
  %r1070 = load i64, ptr %t1069
  %r1071 = call i64 @rt_err(i64 %r1070)
  store i64 %r1071, ptr %t1072
  store i64 101, ptr %t1073
  %r1074 = load i64, ptr %t1073
  %r1075 = call i64 @rt_err(i64 %r1074)
  store i64 %r1075, ptr %t1076
  ret i64 0
}
define i64 @rt_m_pop() {
entry:
  %t1077 = alloca i64
  %t1080 = alloca i64
  %t1081 = alloca i64
  %t1084 = alloca i64
  %t1085 = alloca i64
  %t1088 = alloca i64
  %t1089 = alloca i64
  %t1092 = alloca i64
  %t1093 = alloca i64
  %t1096 = alloca i64
  %t1097 = alloca i64
  %t1100 = alloca i64
  %t1101 = alloca i64
  %t1104 = alloca i64
  %t1105 = alloca i64
  %t1108 = alloca i64
  %t1109 = alloca i64
  %t1112 = alloca i64
  %t1113 = alloca i64
  %t1116 = alloca i64
  %t1117 = alloca i64
  %t1120 = alloca i64
  %t1121 = alloca i64
  %t1124 = alloca i64
  %t1125 = alloca i64
  %t1128 = alloca i64
  %t1129 = alloca i64
  %t1132 = alloca i64
  %t1133 = alloca i64
  %t1136 = alloca i64
  %t1137 = alloca i64
  %t1140 = alloca i64
  %t1141 = alloca i64
  %t1144 = alloca i64
  %t1145 = alloca i64
  %t1148 = alloca i64
  %t1149 = alloca i64
  %t1152 = alloca i64
  %t1153 = alloca i64
  %t1156 = alloca i64
  %t1157 = alloca i64
  %t1160 = alloca i64
  store i64 112, ptr %t1077
  %r1078 = load i64, ptr %t1077
  %r1079 = call i64 @rt_err(i64 %r1078)
  store i64 %r1079, ptr %t1080
  store i64 111, ptr %t1081
  %r1082 = load i64, ptr %t1081
  %r1083 = call i64 @rt_err(i64 %r1082)
  store i64 %r1083, ptr %t1084
  store i64 112, ptr %t1085
  %r1086 = load i64, ptr %t1085
  %r1087 = call i64 @rt_err(i64 %r1086)
  store i64 %r1087, ptr %t1088
  store i64 32, ptr %t1089
  %r1090 = load i64, ptr %t1089
  %r1091 = call i64 @rt_err(i64 %r1090)
  store i64 %r1091, ptr %t1092
  store i64 102, ptr %t1093
  %r1094 = load i64, ptr %t1093
  %r1095 = call i64 @rt_err(i64 %r1094)
  store i64 %r1095, ptr %t1096
  store i64 114, ptr %t1097
  %r1098 = load i64, ptr %t1097
  %r1099 = call i64 @rt_err(i64 %r1098)
  store i64 %r1099, ptr %t1100
  store i64 111, ptr %t1101
  %r1102 = load i64, ptr %t1101
  %r1103 = call i64 @rt_err(i64 %r1102)
  store i64 %r1103, ptr %t1104
  store i64 109, ptr %t1105
  %r1106 = load i64, ptr %t1105
  %r1107 = call i64 @rt_err(i64 %r1106)
  store i64 %r1107, ptr %t1108
  store i64 32, ptr %t1109
  %r1110 = load i64, ptr %t1109
  %r1111 = call i64 @rt_err(i64 %r1110)
  store i64 %r1111, ptr %t1112
  store i64 101, ptr %t1113
  %r1114 = load i64, ptr %t1113
  %r1115 = call i64 @rt_err(i64 %r1114)
  store i64 %r1115, ptr %t1116
  store i64 109, ptr %t1117
  %r1118 = load i64, ptr %t1117
  %r1119 = call i64 @rt_err(i64 %r1118)
  store i64 %r1119, ptr %t1120
  store i64 112, ptr %t1121
  %r1122 = load i64, ptr %t1121
  %r1123 = call i64 @rt_err(i64 %r1122)
  store i64 %r1123, ptr %t1124
  store i64 116, ptr %t1125
  %r1126 = load i64, ptr %t1125
  %r1127 = call i64 @rt_err(i64 %r1126)
  store i64 %r1127, ptr %t1128
  store i64 121, ptr %t1129
  %r1130 = load i64, ptr %t1129
  %r1131 = call i64 @rt_err(i64 %r1130)
  store i64 %r1131, ptr %t1132
  store i64 32, ptr %t1133
  %r1134 = load i64, ptr %t1133
  %r1135 = call i64 @rt_err(i64 %r1134)
  store i64 %r1135, ptr %t1136
  store i64 118, ptr %t1137
  %r1138 = load i64, ptr %t1137
  %r1139 = call i64 @rt_err(i64 %r1138)
  store i64 %r1139, ptr %t1140
  store i64 101, ptr %t1141
  %r1142 = load i64, ptr %t1141
  %r1143 = call i64 @rt_err(i64 %r1142)
  store i64 %r1143, ptr %t1144
  store i64 99, ptr %t1145
  %r1146 = load i64, ptr %t1145
  %r1147 = call i64 @rt_err(i64 %r1146)
  store i64 %r1147, ptr %t1148
  store i64 116, ptr %t1149
  %r1150 = load i64, ptr %t1149
  %r1151 = call i64 @rt_err(i64 %r1150)
  store i64 %r1151, ptr %t1152
  store i64 111, ptr %t1153
  %r1154 = load i64, ptr %t1153
  %r1155 = call i64 @rt_err(i64 %r1154)
  store i64 %r1155, ptr %t1156
  store i64 114, ptr %t1157
  %r1158 = load i64, ptr %t1157
  %r1159 = call i64 @rt_err(i64 %r1158)
  store i64 %r1159, ptr %t1160
  ret i64 0
}
define i64 @rt_m_slice() {
entry:
  %t1161 = alloca i64
  %t1164 = alloca i64
  %t1165 = alloca i64
  %t1168 = alloca i64
  %t1169 = alloca i64
  %t1172 = alloca i64
  %t1173 = alloca i64
  %t1176 = alloca i64
  %t1177 = alloca i64
  %t1180 = alloca i64
  %t1181 = alloca i64
  %t1184 = alloca i64
  %t1185 = alloca i64
  %t1188 = alloca i64
  %t1189 = alloca i64
  %t1192 = alloca i64
  %t1193 = alloca i64
  %t1196 = alloca i64
  %t1197 = alloca i64
  %t1200 = alloca i64
  %t1201 = alloca i64
  %t1204 = alloca i64
  %t1205 = alloca i64
  %t1208 = alloca i64
  %t1209 = alloca i64
  %t1212 = alloca i64
  %t1213 = alloca i64
  %t1216 = alloca i64
  %t1217 = alloca i64
  %t1220 = alloca i64
  %t1221 = alloca i64
  %t1224 = alloca i64
  %t1225 = alloca i64
  %t1228 = alloca i64
  %t1229 = alloca i64
  %t1232 = alloca i64
  %t1233 = alloca i64
  %t1236 = alloca i64
  store i64 115, ptr %t1161
  %r1162 = load i64, ptr %t1161
  %r1163 = call i64 @rt_err(i64 %r1162)
  store i64 %r1163, ptr %t1164
  store i64 108, ptr %t1165
  %r1166 = load i64, ptr %t1165
  %r1167 = call i64 @rt_err(i64 %r1166)
  store i64 %r1167, ptr %t1168
  store i64 105, ptr %t1169
  %r1170 = load i64, ptr %t1169
  %r1171 = call i64 @rt_err(i64 %r1170)
  store i64 %r1171, ptr %t1172
  store i64 99, ptr %t1173
  %r1174 = load i64, ptr %t1173
  %r1175 = call i64 @rt_err(i64 %r1174)
  store i64 %r1175, ptr %t1176
  store i64 101, ptr %t1177
  %r1178 = load i64, ptr %t1177
  %r1179 = call i64 @rt_err(i64 %r1178)
  store i64 %r1179, ptr %t1180
  store i64 32, ptr %t1181
  %r1182 = load i64, ptr %t1181
  %r1183 = call i64 @rt_err(i64 %r1182)
  store i64 %r1183, ptr %t1184
  store i64 111, ptr %t1185
  %r1186 = load i64, ptr %t1185
  %r1187 = call i64 @rt_err(i64 %r1186)
  store i64 %r1187, ptr %t1188
  store i64 117, ptr %t1189
  %r1190 = load i64, ptr %t1189
  %r1191 = call i64 @rt_err(i64 %r1190)
  store i64 %r1191, ptr %t1192
  store i64 116, ptr %t1193
  %r1194 = load i64, ptr %t1193
  %r1195 = call i64 @rt_err(i64 %r1194)
  store i64 %r1195, ptr %t1196
  store i64 32, ptr %t1197
  %r1198 = load i64, ptr %t1197
  %r1199 = call i64 @rt_err(i64 %r1198)
  store i64 %r1199, ptr %t1200
  store i64 111, ptr %t1201
  %r1202 = load i64, ptr %t1201
  %r1203 = call i64 @rt_err(i64 %r1202)
  store i64 %r1203, ptr %t1204
  store i64 102, ptr %t1205
  %r1206 = load i64, ptr %t1205
  %r1207 = call i64 @rt_err(i64 %r1206)
  store i64 %r1207, ptr %t1208
  store i64 32, ptr %t1209
  %r1210 = load i64, ptr %t1209
  %r1211 = call i64 @rt_err(i64 %r1210)
  store i64 %r1211, ptr %t1212
  store i64 98, ptr %t1213
  %r1214 = load i64, ptr %t1213
  %r1215 = call i64 @rt_err(i64 %r1214)
  store i64 %r1215, ptr %t1216
  store i64 111, ptr %t1217
  %r1218 = load i64, ptr %t1217
  %r1219 = call i64 @rt_err(i64 %r1218)
  store i64 %r1219, ptr %t1220
  store i64 117, ptr %t1221
  %r1222 = load i64, ptr %t1221
  %r1223 = call i64 @rt_err(i64 %r1222)
  store i64 %r1223, ptr %t1224
  store i64 110, ptr %t1225
  %r1226 = load i64, ptr %t1225
  %r1227 = call i64 @rt_err(i64 %r1226)
  store i64 %r1227, ptr %t1228
  store i64 100, ptr %t1229
  %r1230 = load i64, ptr %t1229
  %r1231 = call i64 @rt_err(i64 %r1230)
  store i64 %r1231, ptr %t1232
  store i64 115, ptr %t1233
  %r1234 = load i64, ptr %t1233
  %r1235 = call i64 @rt_err(i64 %r1234)
  store i64 %r1235, ptr %t1236
  ret i64 0
}
define i64 @rt_m_prefix() {
entry:
  %t1237 = alloca i64
  %t1240 = alloca i64
  %t1241 = alloca i64
  %t1246 = alloca i64
  %t1253 = alloca i64
  %t1255 = alloca i64
  %t1258 = alloca i64
  %t1249 = alloca i64
  %t1260 = alloca i64
  store i64 15, ptr %t1237
  %r1238 = load i64, ptr %t1237
  %r1239 = call i64 @rt_st(i64 %r1238)
  store i64 %r1239, ptr %t1240
  store i64 0, ptr %t1241
  %r1242 = load i64, ptr %t1240
  %r1243 = load i64, ptr %t1241
  %r1244 = icmp eq i64 %r1242, %r1243
  %r1245 = zext i1 %r1244 to i64
  store i64 %r1245, ptr %t1246
  %r1247 = load i64, ptr %t1246
  %r1248 = icmp ne i64 %r1247, 0
  store i64 zeroinitializer, ptr %t1249
  br i1 %r1248, label %L1250, label %L1252
L1250:
  store i64 15, ptr %t1253
  %r1254 = load i64, ptr %t1253
  store i64 1, ptr %t1255
  %r1256 = load i64, ptr %t1255
  %r1257 = call i64 @rt_set_st(i64 %r1254,i64 %r1256)
  store i64 %r1257, ptr %t1258
  call void @tr_panic_enter()
  store i64 0, ptr %t1249
  br label %L1252
L1252:
  %r1259 = call i64 @rt_m_prefix_text()
  store i64 %r1259, ptr %t1260
  ret i64 0
}
define i64 @rt_m_prefix_text() {
entry:
  %t1261 = alloca i64
  %t1264 = alloca i64
  %t1265 = alloca i64
  %t1268 = alloca i64
  %t1269 = alloca i64
  %t1272 = alloca i64
  %t1273 = alloca i64
  %t1276 = alloca i64
  %t1277 = alloca i64
  %t1280 = alloca i64
  %t1281 = alloca i64
  %t1284 = alloca i64
  %t1285 = alloca i64
  %t1288 = alloca i64
  %t1289 = alloca i64
  %t1292 = alloca i64
  %t1293 = alloca i64
  %t1296 = alloca i64
  %t1297 = alloca i64
  %t1300 = alloca i64
  %t1301 = alloca i64
  %t1304 = alloca i64
  %t1305 = alloca i64
  %t1308 = alloca i64
  %t1309 = alloca i64
  %t1312 = alloca i64
  %t1313 = alloca i64
  %t1316 = alloca i64
  store i64 116, ptr %t1261
  %r1262 = load i64, ptr %t1261
  %r1263 = call i64 @rt_err(i64 %r1262)
  store i64 %r1263, ptr %t1264
  store i64 114, ptr %t1265
  %r1266 = load i64, ptr %t1265
  %r1267 = call i64 @rt_err(i64 %r1266)
  store i64 %r1267, ptr %t1268
  store i64 97, ptr %t1269
  %r1270 = load i64, ptr %t1269
  %r1271 = call i64 @rt_err(i64 %r1270)
  store i64 %r1271, ptr %t1272
  store i64 105, ptr %t1273
  %r1274 = load i64, ptr %t1273
  %r1275 = call i64 @rt_err(i64 %r1274)
  store i64 %r1275, ptr %t1276
  store i64 110, ptr %t1277
  %r1278 = load i64, ptr %t1277
  %r1279 = call i64 @rt_err(i64 %r1278)
  store i64 %r1279, ptr %t1280
  store i64 58, ptr %t1281
  %r1282 = load i64, ptr %t1281
  %r1283 = call i64 @rt_err(i64 %r1282)
  store i64 %r1283, ptr %t1284
  store i64 32, ptr %t1285
  %r1286 = load i64, ptr %t1285
  %r1287 = call i64 @rt_err(i64 %r1286)
  store i64 %r1287, ptr %t1288
  store i64 112, ptr %t1289
  %r1290 = load i64, ptr %t1289
  %r1291 = call i64 @rt_err(i64 %r1290)
  store i64 %r1291, ptr %t1292
  store i64 97, ptr %t1293
  %r1294 = load i64, ptr %t1293
  %r1295 = call i64 @rt_err(i64 %r1294)
  store i64 %r1295, ptr %t1296
  store i64 110, ptr %t1297
  %r1298 = load i64, ptr %t1297
  %r1299 = call i64 @rt_err(i64 %r1298)
  store i64 %r1299, ptr %t1300
  store i64 105, ptr %t1301
  %r1302 = load i64, ptr %t1301
  %r1303 = call i64 @rt_err(i64 %r1302)
  store i64 %r1303, ptr %t1304
  store i64 99, ptr %t1305
  %r1306 = load i64, ptr %t1305
  %r1307 = call i64 @rt_err(i64 %r1306)
  store i64 %r1307, ptr %t1308
  store i64 58, ptr %t1309
  %r1310 = load i64, ptr %t1309
  %r1311 = call i64 @rt_err(i64 %r1310)
  store i64 %r1311, ptr %t1312
  store i64 32, ptr %t1313
  %r1314 = load i64, ptr %t1313
  %r1315 = call i64 @rt_err(i64 %r1314)
  store i64 %r1315, ptr %t1316
  ret i64 0
}
define i64 @rt_m_stats_a() {
entry:
  %t1317 = alloca i64
  %t1320 = alloca i64
  %t1321 = alloca i64
  %t1324 = alloca i64
  %t1325 = alloca i64
  %t1328 = alloca i64
  %t1329 = alloca i64
  %t1332 = alloca i64
  %t1333 = alloca i64
  %t1336 = alloca i64
  %t1337 = alloca i64
  %t1340 = alloca i64
  %t1341 = alloca i64
  %t1344 = alloca i64
  %t1345 = alloca i64
  %t1348 = alloca i64
  %t1349 = alloca i64
  %t1352 = alloca i64
  %t1353 = alloca i64
  %t1356 = alloca i64
  %t1357 = alloca i64
  %t1360 = alloca i64
  %t1361 = alloca i64
  %t1364 = alloca i64
  %t1365 = alloca i64
  %t1368 = alloca i64
  %t1369 = alloca i64
  %t1372 = alloca i64
  %t1373 = alloca i64
  %t1376 = alloca i64
  %t1377 = alloca i64
  %t1380 = alloca i64
  %t1381 = alloca i64
  %t1384 = alloca i64
  %t1385 = alloca i64
  %t1388 = alloca i64
  %t1389 = alloca i64
  %t1392 = alloca i64
  %t1393 = alloca i64
  %t1396 = alloca i64
  %t1397 = alloca i64
  %t1400 = alloca i64
  %t1401 = alloca i64
  %t1404 = alloca i64
  %t1405 = alloca i64
  %t1408 = alloca i64
  %t1409 = alloca i64
  %t1412 = alloca i64
  %t1413 = alloca i64
  %t1416 = alloca i64
  %t1417 = alloca i64
  %t1420 = alloca i64
  store i64 116, ptr %t1317
  %r1318 = load i64, ptr %t1317
  %r1319 = call i64 @rt_err(i64 %r1318)
  store i64 %r1319, ptr %t1320
  store i64 114, ptr %t1321
  %r1322 = load i64, ptr %t1321
  %r1323 = call i64 @rt_err(i64 %r1322)
  store i64 %r1323, ptr %t1324
  store i64 97, ptr %t1325
  %r1326 = load i64, ptr %t1325
  %r1327 = call i64 @rt_err(i64 %r1326)
  store i64 %r1327, ptr %t1328
  store i64 105, ptr %t1329
  %r1330 = load i64, ptr %t1329
  %r1331 = call i64 @rt_err(i64 %r1330)
  store i64 %r1331, ptr %t1332
  store i64 110, ptr %t1333
  %r1334 = load i64, ptr %t1333
  %r1335 = call i64 @rt_err(i64 %r1334)
  store i64 %r1335, ptr %t1336
  store i64 45, ptr %t1337
  %r1338 = load i64, ptr %t1337
  %r1339 = call i64 @rt_err(i64 %r1338)
  store i64 %r1339, ptr %t1340
  store i64 115, ptr %t1341
  %r1342 = load i64, ptr %t1341
  %r1343 = call i64 @rt_err(i64 %r1342)
  store i64 %r1343, ptr %t1344
  store i64 116, ptr %t1345
  %r1346 = load i64, ptr %t1345
  %r1347 = call i64 @rt_err(i64 %r1346)
  store i64 %r1347, ptr %t1348
  store i64 97, ptr %t1349
  %r1350 = load i64, ptr %t1349
  %r1351 = call i64 @rt_err(i64 %r1350)
  store i64 %r1351, ptr %t1352
  store i64 116, ptr %t1353
  %r1354 = load i64, ptr %t1353
  %r1355 = call i64 @rt_err(i64 %r1354)
  store i64 %r1355, ptr %t1356
  store i64 115, ptr %t1357
  %r1358 = load i64, ptr %t1357
  %r1359 = call i64 @rt_err(i64 %r1358)
  store i64 %r1359, ptr %t1360
  store i64 58, ptr %t1361
  %r1362 = load i64, ptr %t1361
  %r1363 = call i64 @rt_err(i64 %r1362)
  store i64 %r1363, ptr %t1364
  store i64 32, ptr %t1365
  %r1366 = load i64, ptr %t1365
  %r1367 = call i64 @rt_err(i64 %r1366)
  store i64 %r1367, ptr %t1368
  store i64 108, ptr %t1369
  %r1370 = load i64, ptr %t1369
  %r1371 = call i64 @rt_err(i64 %r1370)
  store i64 %r1371, ptr %t1372
  store i64 105, ptr %t1373
  %r1374 = load i64, ptr %t1373
  %r1375 = call i64 @rt_err(i64 %r1374)
  store i64 %r1375, ptr %t1376
  store i64 118, ptr %t1377
  %r1378 = load i64, ptr %t1377
  %r1379 = call i64 @rt_err(i64 %r1378)
  store i64 %r1379, ptr %t1380
  store i64 101, ptr %t1381
  %r1382 = load i64, ptr %t1381
  %r1383 = call i64 @rt_err(i64 %r1382)
  store i64 %r1383, ptr %t1384
  store i64 32, ptr %t1385
  %r1386 = load i64, ptr %t1385
  %r1387 = call i64 @rt_err(i64 %r1386)
  store i64 %r1387, ptr %t1388
  store i64 115, ptr %t1389
  %r1390 = load i64, ptr %t1389
  %r1391 = call i64 @rt_err(i64 %r1390)
  store i64 %r1391, ptr %t1392
  store i64 116, ptr %t1393
  %r1394 = load i64, ptr %t1393
  %r1395 = call i64 @rt_err(i64 %r1394)
  store i64 %r1395, ptr %t1396
  store i64 114, ptr %t1397
  %r1398 = load i64, ptr %t1397
  %r1399 = call i64 @rt_err(i64 %r1398)
  store i64 %r1399, ptr %t1400
  store i64 105, ptr %t1401
  %r1402 = load i64, ptr %t1401
  %r1403 = call i64 @rt_err(i64 %r1402)
  store i64 %r1403, ptr %t1404
  store i64 110, ptr %t1405
  %r1406 = load i64, ptr %t1405
  %r1407 = call i64 @rt_err(i64 %r1406)
  store i64 %r1407, ptr %t1408
  store i64 103, ptr %t1409
  %r1410 = load i64, ptr %t1409
  %r1411 = call i64 @rt_err(i64 %r1410)
  store i64 %r1411, ptr %t1412
  store i64 115, ptr %t1413
  %r1414 = load i64, ptr %t1413
  %r1415 = call i64 @rt_err(i64 %r1414)
  store i64 %r1415, ptr %t1416
  store i64 61, ptr %t1417
  %r1418 = load i64, ptr %t1417
  %r1419 = call i64 @rt_err(i64 %r1418)
  store i64 %r1419, ptr %t1420
  ret i64 0
}
define i64 @rt_m_stats_b() {
entry:
  %t1421 = alloca i64
  %t1424 = alloca i64
  %t1425 = alloca i64
  %t1428 = alloca i64
  %t1429 = alloca i64
  %t1432 = alloca i64
  %t1433 = alloca i64
  %t1436 = alloca i64
  %t1437 = alloca i64
  %t1440 = alloca i64
  %t1441 = alloca i64
  %t1444 = alloca i64
  store i64 32, ptr %t1421
  %r1422 = load i64, ptr %t1421
  %r1423 = call i64 @rt_err(i64 %r1422)
  store i64 %r1423, ptr %t1424
  store i64 118, ptr %t1425
  %r1426 = load i64, ptr %t1425
  %r1427 = call i64 @rt_err(i64 %r1426)
  store i64 %r1427, ptr %t1428
  store i64 101, ptr %t1429
  %r1430 = load i64, ptr %t1429
  %r1431 = call i64 @rt_err(i64 %r1430)
  store i64 %r1431, ptr %t1432
  store i64 99, ptr %t1433
  %r1434 = load i64, ptr %t1433
  %r1435 = call i64 @rt_err(i64 %r1434)
  store i64 %r1435, ptr %t1436
  store i64 115, ptr %t1437
  %r1438 = load i64, ptr %t1437
  %r1439 = call i64 @rt_err(i64 %r1438)
  store i64 %r1439, ptr %t1440
  store i64 61, ptr %t1441
  %r1442 = load i64, ptr %t1441
  %r1443 = call i64 @rt_err(i64 %r1442)
  store i64 %r1443, ptr %t1444
  ret i64 0
}
define i64 @rt_m_stats_c() {
entry:
  %t1445 = alloca i64
  %t1448 = alloca i64
  %t1449 = alloca i64
  %t1452 = alloca i64
  %t1453 = alloca i64
  %t1456 = alloca i64
  %t1457 = alloca i64
  %t1460 = alloca i64
  %t1461 = alloca i64
  %t1464 = alloca i64
  %t1465 = alloca i64
  %t1468 = alloca i64
  %t1469 = alloca i64
  %t1472 = alloca i64
  store i64 32, ptr %t1445
  %r1446 = load i64, ptr %t1445
  %r1447 = call i64 @rt_err(i64 %r1446)
  store i64 %r1447, ptr %t1448
  store i64 98, ptr %t1449
  %r1450 = load i64, ptr %t1449
  %r1451 = call i64 @rt_err(i64 %r1450)
  store i64 %r1451, ptr %t1452
  store i64 111, ptr %t1453
  %r1454 = load i64, ptr %t1453
  %r1455 = call i64 @rt_err(i64 %r1454)
  store i64 %r1455, ptr %t1456
  store i64 120, ptr %t1457
  %r1458 = load i64, ptr %t1457
  %r1459 = call i64 @rt_err(i64 %r1458)
  store i64 %r1459, ptr %t1460
  store i64 101, ptr %t1461
  %r1462 = load i64, ptr %t1461
  %r1463 = call i64 @rt_err(i64 %r1462)
  store i64 %r1463, ptr %t1464
  store i64 115, ptr %t1465
  %r1466 = load i64, ptr %t1465
  %r1467 = call i64 @rt_err(i64 %r1466)
  store i64 %r1467, ptr %t1468
  store i64 61, ptr %t1469
  %r1470 = load i64, ptr %t1469
  %r1471 = call i64 @rt_err(i64 %r1470)
  store i64 %r1471, ptr %t1472
  ret i64 0
}
define i64 @rt_m_stats_d() {
entry:
  %t1473 = alloca i64
  %t1476 = alloca i64
  %t1477 = alloca i64
  %t1480 = alloca i64
  %t1481 = alloca i64
  %t1484 = alloca i64
  %t1485 = alloca i64
  %t1488 = alloca i64
  %t1489 = alloca i64
  %t1492 = alloca i64
  %t1493 = alloca i64
  %t1496 = alloca i64
  %t1497 = alloca i64
  %t1500 = alloca i64
  %t1501 = alloca i64
  %t1504 = alloca i64
  %t1505 = alloca i64
  %t1508 = alloca i64
  %t1509 = alloca i64
  %t1512 = alloca i64
  %t1513 = alloca i64
  %t1516 = alloca i64
  %t1517 = alloca i64
  %t1520 = alloca i64
  %t1521 = alloca i64
  %t1524 = alloca i64
  %t1525 = alloca i64
  %t1528 = alloca i64
  store i64 32, ptr %t1473
  %r1474 = load i64, ptr %t1473
  %r1475 = call i64 @rt_err(i64 %r1474)
  store i64 %r1475, ptr %t1476
  store i64 104, ptr %t1477
  %r1478 = load i64, ptr %t1477
  %r1479 = call i64 @rt_err(i64 %r1478)
  store i64 %r1479, ptr %t1480
  store i64 105, ptr %t1481
  %r1482 = load i64, ptr %t1481
  %r1483 = call i64 @rt_err(i64 %r1482)
  store i64 %r1483, ptr %t1484
  store i64 103, ptr %t1485
  %r1486 = load i64, ptr %t1485
  %r1487 = call i64 @rt_err(i64 %r1486)
  store i64 %r1487, ptr %t1488
  store i64 104, ptr %t1489
  %r1490 = load i64, ptr %t1489
  %r1491 = call i64 @rt_err(i64 %r1490)
  store i64 %r1491, ptr %t1492
  store i64 32, ptr %t1493
  %r1494 = load i64, ptr %t1493
  %r1495 = call i64 @rt_err(i64 %r1494)
  store i64 %r1495, ptr %t1496
  store i64 115, ptr %t1497
  %r1498 = load i64, ptr %t1497
  %r1499 = call i64 @rt_err(i64 %r1498)
  store i64 %r1499, ptr %t1500
  store i64 116, ptr %t1501
  %r1502 = load i64, ptr %t1501
  %r1503 = call i64 @rt_err(i64 %r1502)
  store i64 %r1503, ptr %t1504
  store i64 114, ptr %t1505
  %r1506 = load i64, ptr %t1505
  %r1507 = call i64 @rt_err(i64 %r1506)
  store i64 %r1507, ptr %t1508
  store i64 105, ptr %t1509
  %r1510 = load i64, ptr %t1509
  %r1511 = call i64 @rt_err(i64 %r1510)
  store i64 %r1511, ptr %t1512
  store i64 110, ptr %t1513
  %r1514 = load i64, ptr %t1513
  %r1515 = call i64 @rt_err(i64 %r1514)
  store i64 %r1515, ptr %t1516
  store i64 103, ptr %t1517
  %r1518 = load i64, ptr %t1517
  %r1519 = call i64 @rt_err(i64 %r1518)
  store i64 %r1519, ptr %t1520
  store i64 115, ptr %t1521
  %r1522 = load i64, ptr %t1521
  %r1523 = call i64 @rt_err(i64 %r1522)
  store i64 %r1523, ptr %t1524
  store i64 61, ptr %t1525
  %r1526 = load i64, ptr %t1525
  %r1527 = call i64 @rt_err(i64 %r1526)
  store i64 %r1527, ptr %t1528
  ret i64 0
}
define i64 @rt_err_cstr(i64 %a65) {
entry:
  %t1529 = alloca i64
  %t1531 = alloca i64
  %t1533 = alloca i64
  %t1537 = alloca i64
  %t1540 = alloca i64
  %t1542 = alloca i64
  %t1544 = alloca i64
  %t1545 = alloca i64
  %t1550 = alloca i64
  %t1553 = alloca i64
  %t1559 = alloca i64
  %t1562 = alloca i64
  %t1563 = alloca i64
  %t1567 = alloca i64
  store i64 %a65, ptr %t1529
  %r1530 = load i64, ptr %t1529
  store i64 %r1530, ptr %t1531
  %r1532 = load i64, ptr %t1531
  store i64 %r1532, ptr %t1533
  br label %L1534
L1534:
  %r1536 = load i64, ptr %t1533
  store i64 %r1536, ptr %t1537
  %r1538 = load i64, ptr %t1537
  %r1539 = call i64 @rt_peek8(i64 %r1538)
  store i64 %r1539, ptr %t1540
  %r1541 = load i64, ptr %t1540
  store i64 %r1541, ptr %t1542
  %r1543 = load i64, ptr %t1542
  store i64 %r1543, ptr %t1544
  store i64 0, ptr %t1545
  %r1546 = load i64, ptr %t1544
  %r1547 = load i64, ptr %t1545
  %r1548 = icmp eq i64 %r1546, %r1547
  %r1549 = zext i1 %r1548 to i64
  store i64 %r1549, ptr %t1550
  %r1551 = load i64, ptr %t1550
  %r1552 = icmp ne i64 %r1551, 0
  store i64 zeroinitializer, ptr %t1553
  br i1 %r1552, label %L1554, label %L1556
L1554:
  br label %L1535
L1557:
  store i64 0, ptr %t1553
  br label %L1556
L1556:
  %r1558 = load i64, ptr %t1542
  store i64 %r1558, ptr %t1559
  %r1560 = load i64, ptr %t1559
  %r1561 = call i64 @rt_err(i64 %r1560)
  store i64 %r1561, ptr %t1562
  store i64 1, ptr %t1563
  %r1564 = load i64, ptr %t1533
  %r1565 = load i64, ptr %t1563
  %r1566 = call i64 @rt_wadd(i64 %r1564, i64 %r1565, i64 7)
  store i64 %r1566, ptr %t1567
  %r1568 = load i64, ptr %t1567
  store i64 %r1568, ptr %t1533
  br label %L1534
L1535:
  ret i64 0
}
define i64 @rt_err_int(i64 %a66) {
entry:
  %t1569 = alloca i64
  %t1571 = alloca i64
  %t1572 = alloca i64
  %t1577 = alloca i64
  %t1584 = alloca i64
  %t1587 = alloca i64
  %t1589 = alloca i64
  %t1590 = alloca i64
  %t1595 = alloca i64
  %t1603 = alloca i64
  %t1604 = alloca i64
  %t1608 = alloca i64
  %t1611 = alloca i64
  %t1598 = alloca i64
  %t1612 = alloca i64
  %t1614 = alloca i64
  %t1615 = alloca i64
  %t1619 = alloca i64
  %t1623 = alloca i64
  %t1626 = alloca i64
  %t1580 = alloca i64
  %t1629 = alloca i64
  %t1630 = alloca i64
  %t1635 = alloca i64
  %t1643 = alloca i64
  %t1644 = alloca i64
  %t1648 = alloca i64
  %t1651 = alloca i64
  %t1638 = alloca i64
  %t1652 = alloca i64
  %t1654 = alloca i64
  %t1655 = alloca i64
  %t1659 = alloca i64
  %t1663 = alloca i64
  %t1666 = alloca i64
  store i64 %a66, ptr %t1569
  %r1570 = load i64, ptr %t1569
  store i64 %r1570, ptr %t1571
  store i64 0, ptr %t1572
  %r1573 = load i64, ptr %t1571
  %r1574 = load i64, ptr %t1572
  %r1575 = icmp slt i64 %r1573, %r1574
  %r1576 = zext i1 %r1575 to i64
  store i64 %r1576, ptr %t1577
  %r1578 = load i64, ptr %t1577
  %r1579 = icmp ne i64 %r1578, 0
  store i64 zeroinitializer, ptr %t1580
  br i1 %r1579, label %L1581, label %L1583
L1581:
  store i64 45, ptr %t1584
  %r1585 = load i64, ptr %t1584
  %r1586 = call i64 @rt_err(i64 %r1585)
  store i64 %r1586, ptr %t1587
  %r1588 = load i64, ptr %t1569
  store i64 %r1588, ptr %t1589
  store i64 -10, ptr %t1590
  %r1591 = load i64, ptr %t1589
  %r1592 = load i64, ptr %t1590
  %r1593 = icmp sle i64 %r1591, %r1592
  %r1594 = zext i1 %r1593 to i64
  store i64 %r1594, ptr %t1595
  %r1596 = load i64, ptr %t1595
  %r1597 = icmp ne i64 %r1596, 0
  store i64 zeroinitializer, ptr %t1598
  br i1 %r1597, label %L1599, label %L1601
L1599:
  %r1602 = load i64, ptr %t1569
  store i64 %r1602, ptr %t1603
  store i64 10, ptr %t1604
  %r1605 = load i64, ptr %t1603
  %r1606 = load i64, ptr %t1604
  %r1607 = call i64 @rt_wquotient(i64 %r1605, i64 %r1606, i64 7)
  store i64 %r1607, ptr %t1608
  %r1609 = load i64, ptr %t1608
  %r1610 = call i64 @rt_err_digits_neg(i64 %r1609)
  store i64 %r1610, ptr %t1611
  store i64 0, ptr %t1598
  br label %L1601
L1601:
  store i64 48, ptr %t1612
  %r1613 = load i64, ptr %t1569
  store i64 %r1613, ptr %t1614
  store i64 10, ptr %t1615
  %r1616 = load i64, ptr %t1614
  %r1617 = load i64, ptr %t1615
  %r1618 = call i64 @rt_wremainder(i64 %r1616, i64 %r1617, i64 7)
  store i64 %r1618, ptr %t1619
  %r1620 = load i64, ptr %t1612
  %r1621 = load i64, ptr %t1619
  %r1622 = call i64 @rt_wsub(i64 %r1620, i64 %r1621, i64 7)
  store i64 %r1622, ptr %t1623
  %r1624 = load i64, ptr %t1623
  %r1625 = call i64 @rt_err(i64 %r1624)
  store i64 %r1625, ptr %t1626
  ret i64 0
L1627:
  store i64 0, ptr %t1580
  br label %L1583
L1583:
  %r1628 = load i64, ptr %t1569
  store i64 %r1628, ptr %t1629
  store i64 10, ptr %t1630
  %r1631 = load i64, ptr %t1629
  %r1632 = load i64, ptr %t1630
  %r1633 = icmp sge i64 %r1631, %r1632
  %r1634 = zext i1 %r1633 to i64
  store i64 %r1634, ptr %t1635
  %r1636 = load i64, ptr %t1635
  %r1637 = icmp ne i64 %r1636, 0
  store i64 zeroinitializer, ptr %t1638
  br i1 %r1637, label %L1639, label %L1641
L1639:
  %r1642 = load i64, ptr %t1569
  store i64 %r1642, ptr %t1643
  store i64 10, ptr %t1644
  %r1645 = load i64, ptr %t1643
  %r1646 = load i64, ptr %t1644
  %r1647 = call i64 @rt_wquotient(i64 %r1645, i64 %r1646, i64 7)
  store i64 %r1647, ptr %t1648
  %r1649 = load i64, ptr %t1648
  %r1650 = call i64 @rt_err_int(i64 %r1649)
  store i64 %r1650, ptr %t1651
  store i64 0, ptr %t1638
  br label %L1641
L1641:
  store i64 48, ptr %t1652
  %r1653 = load i64, ptr %t1569
  store i64 %r1653, ptr %t1654
  store i64 10, ptr %t1655
  %r1656 = load i64, ptr %t1654
  %r1657 = load i64, ptr %t1655
  %r1658 = call i64 @rt_wremainder(i64 %r1656, i64 %r1657, i64 7)
  store i64 %r1658, ptr %t1659
  %r1660 = load i64, ptr %t1652
  %r1661 = load i64, ptr %t1659
  %r1662 = call i64 @rt_wadd(i64 %r1660, i64 %r1661, i64 7)
  store i64 %r1662, ptr %t1663
  %r1664 = load i64, ptr %t1663
  %r1665 = call i64 @rt_err(i64 %r1664)
  store i64 %r1665, ptr %t1666
  ret i64 0
}
define i64 @rt_err_digits_neg(i64 %a67) {
entry:
  %t1667 = alloca i64
  %t1669 = alloca i64
  %t1670 = alloca i64
  %t1675 = alloca i64
  %t1683 = alloca i64
  %t1684 = alloca i64
  %t1688 = alloca i64
  %t1691 = alloca i64
  %t1678 = alloca i64
  %t1692 = alloca i64
  %t1694 = alloca i64
  %t1695 = alloca i64
  %t1699 = alloca i64
  %t1703 = alloca i64
  %t1706 = alloca i64
  store i64 %a67, ptr %t1667
  %r1668 = load i64, ptr %t1667
  store i64 %r1668, ptr %t1669
  store i64 -10, ptr %t1670
  %r1671 = load i64, ptr %t1669
  %r1672 = load i64, ptr %t1670
  %r1673 = icmp sle i64 %r1671, %r1672
  %r1674 = zext i1 %r1673 to i64
  store i64 %r1674, ptr %t1675
  %r1676 = load i64, ptr %t1675
  %r1677 = icmp ne i64 %r1676, 0
  store i64 zeroinitializer, ptr %t1678
  br i1 %r1677, label %L1679, label %L1681
L1679:
  %r1682 = load i64, ptr %t1667
  store i64 %r1682, ptr %t1683
  store i64 10, ptr %t1684
  %r1685 = load i64, ptr %t1683
  %r1686 = load i64, ptr %t1684
  %r1687 = call i64 @rt_wquotient(i64 %r1685, i64 %r1686, i64 7)
  store i64 %r1687, ptr %t1688
  %r1689 = load i64, ptr %t1688
  %r1690 = call i64 @rt_err_digits_neg(i64 %r1689)
  store i64 %r1690, ptr %t1691
  store i64 0, ptr %t1678
  br label %L1681
L1681:
  store i64 48, ptr %t1692
  %r1693 = load i64, ptr %t1667
  store i64 %r1693, ptr %t1694
  store i64 10, ptr %t1695
  %r1696 = load i64, ptr %t1694
  %r1697 = load i64, ptr %t1695
  %r1698 = call i64 @rt_wremainder(i64 %r1696, i64 %r1697, i64 7)
  store i64 %r1698, ptr %t1699
  %r1700 = load i64, ptr %t1692
  %r1701 = load i64, ptr %t1699
  %r1702 = call i64 @rt_wsub(i64 %r1700, i64 %r1701, i64 7)
  store i64 %r1702, ptr %t1703
  %r1704 = load i64, ptr %t1703
  %r1705 = call i64 @rt_err(i64 %r1704)
  store i64 %r1705, ptr %t1706
  ret i64 0
}
define i64 @rt_die() {
entry:
  %t1707 = alloca i64
  %t1710 = alloca i64
  %t1711 = alloca i64
  %t1714 = alloca i64
  %t1715 = alloca i64
  store i64 10, ptr %t1707
  %r1708 = load i64, ptr %t1707
  %r1709 = call i64 @rt_err(i64 %r1708)
  store i64 %r1709, ptr %t1710
  store i64 101, ptr %t1711
  %r1712 = load i64, ptr %t1711
  %r1713 = call i64 @rt_quit(i64 %r1712)
  store i64 %r1713, ptr %t1714
  store i64 0, ptr %t1715
  %r1716 = load i64, ptr %t1715
  ret i64 %r1716
}
define i64 @rt_panic_train(i64 %a68) {
entry:
  %t1717 = alloca i64
  %t1719 = alloca i64
  %t1721 = alloca i64
  %t1724 = alloca i64
  %t1726 = alloca i64
  store i64 %a68, ptr %t1717
  %r1718 = call i64 @rt_m_prefix()
  store i64 %r1718, ptr %t1719
  %r1720 = load i64, ptr %t1717
  store i64 %r1720, ptr %t1721
  %r1722 = load i64, ptr %t1721
  %r1723 = call i64 @rt_err_cstr(i64 %r1722)
  store i64 %r1723, ptr %t1724
  %r1725 = call i64 @rt_die()
  store i64 %r1725, ptr %t1726
  %r1727 = load i64, ptr %t1726
  ret i64 %r1727
}
define i64 @rt_demand(i64 %a69,i64 %a70) {
entry:
  %t1728 = alloca i64
  %t1729 = alloca i64
  %t1731 = alloca i64
  %t1732 = alloca i64
  %t1737 = alloca i64
  %t1744 = alloca i64
  %t1740 = alloca i64
  %t1748 = alloca i64
  %t1751 = alloca i64
  store i64 %a69, ptr %t1728
  store i64 %a70, ptr %t1729
  %r1730 = load i64, ptr %t1728
  store i64 %r1730, ptr %t1731
  store i64 0, ptr %t1732
  %r1733 = load i64, ptr %t1731
  %r1734 = load i64, ptr %t1732
  %r1735 = icmp ne i64 %r1733, %r1734
  %r1736 = zext i1 %r1735 to i64
  store i64 %r1736, ptr %t1737
  %r1738 = load i64, ptr %t1737
  %r1739 = icmp ne i64 %r1738, 0
  store i64 zeroinitializer, ptr %t1740
  br i1 %r1739, label %L1741, label %L1743
L1741:
  store i64 0, ptr %t1744
  %r1745 = load i64, ptr %t1744
  ret i64 %r1745
L1746:
  store i64 0, ptr %t1740
  br label %L1743
L1743:
  %r1747 = load i64, ptr %t1729
  store i64 %r1747, ptr %t1748
  %r1749 = load i64, ptr %t1748
  %r1750 = call i64 @rt_panic_train(i64 %r1749)
  store i64 %r1750, ptr %t1751
  %r1752 = load i64, ptr %t1751
  ret i64 %r1752
}
define i64 @rt_sv_fail() {
entry:
  %t1754 = alloca i64
  %t1756 = alloca i64
  %t1758 = alloca i64
  %r1753 = call i64 @rt_m_prefix()
  store i64 %r1753, ptr %t1754
  %r1755 = call i64 @rt_m_alloc()
  store i64 %r1755, ptr %t1756
  %r1757 = call i64 @rt_die()
  store i64 %r1757, ptr %t1758
  %r1759 = load i64, ptr %t1758
  ret i64 %r1759
}
define i64 @rt_max_word() {
entry:
  %t1760 = alloca i64
  store i64 9223372036854775807, ptr %t1760
  %r1761 = load i64, ptr %t1760
  ret i64 %r1761
}
define i64 @rt_grown_cap(i64 %a71,i64 %a72,i64 %a73) {
entry:
  %t1762 = alloca i64
  %t1763 = alloca i64
  %t1764 = alloca i64
  %t1766 = alloca i64
  %t1768 = alloca i64
  %t1770 = alloca i64
  %t1772 = alloca i64
  %t1777 = alloca i64
  %t1785 = alloca i64
  %t1780 = alloca i64
  %t1791 = alloca i64
  %t1793 = alloca i64
  %t1798 = alloca i64
  %t1802 = alloca i64
  %t1804 = alloca i64
  %t1805 = alloca i64
  %t1809 = alloca i64
  %t1814 = alloca i64
  %t1822 = alloca i64
  %t1817 = alloca i64
  %t1823 = alloca i64
  %t1827 = alloca i64
  %t1830 = alloca i64
  store i64 %a71, ptr %t1762
  store i64 %a72, ptr %t1763
  store i64 %a73, ptr %t1764
  %r1765 = load i64, ptr %t1762
  store i64 %r1765, ptr %t1766
  %r1767 = load i64, ptr %t1766
  store i64 %r1767, ptr %t1768
  %r1769 = load i64, ptr %t1768
  store i64 %r1769, ptr %t1770
  %r1771 = load i64, ptr %t1764
  store i64 %r1771, ptr %t1772
  %r1773 = load i64, ptr %t1770
  %r1774 = load i64, ptr %t1772
  %r1775 = icmp slt i64 %r1773, %r1774
  %r1776 = zext i1 %r1775 to i64
  store i64 %r1776, ptr %t1777
  %r1778 = load i64, ptr %t1777
  %r1779 = icmp ne i64 %r1778, 0
  store i64 zeroinitializer, ptr %t1780
  br i1 %r1779, label %L1781, label %L1783
L1781:
  %r1784 = load i64, ptr %t1764
  store i64 %r1784, ptr %t1785
  %r1786 = load i64, ptr %t1785
  store i64 %r1786, ptr %t1768
  store i64 0, ptr %t1780
  br label %L1783
L1783:
  br label %L1787
L1787:
  %r1790 = load i64, ptr %t1768
  store i64 %r1790, ptr %t1791
  %r1792 = load i64, ptr %t1763
  store i64 %r1792, ptr %t1793
  %r1794 = load i64, ptr %t1791
  %r1795 = load i64, ptr %t1793
  %r1796 = icmp slt i64 %r1794, %r1795
  %r1797 = zext i1 %r1796 to i64
  store i64 %r1797, ptr %t1798
  %r1799 = load i64, ptr %t1798
  %r1800 = icmp ne i64 %r1799, 0
  br i1 %r1800, label %L1788, label %L1789
L1788:
  %r1801 = load i64, ptr %t1768
  store i64 %r1801, ptr %t1802
  %r1803 = call i64 @rt_max_word()
  store i64 %r1803, ptr %t1804
  store i64 2, ptr %t1805
  %r1806 = load i64, ptr %t1804
  %r1807 = load i64, ptr %t1805
  %r1808 = call i64 @rt_wquotient(i64 %r1806, i64 %r1807, i64 7)
  store i64 %r1808, ptr %t1809
  %r1810 = load i64, ptr %t1802
  %r1811 = load i64, ptr %t1809
  %r1812 = icmp sgt i64 %r1810, %r1811
  %r1813 = zext i1 %r1812 to i64
  store i64 %r1813, ptr %t1814
  %r1815 = load i64, ptr %t1814
  %r1816 = icmp ne i64 %r1815, 0
  store i64 zeroinitializer, ptr %t1817
  br i1 %r1816, label %L1818, label %L1820
L1818:
  %r1821 = call i64 @rt_sv_fail()
  store i64 %r1821, ptr %t1822
  store i64 0, ptr %t1817
  br label %L1820
L1820:
  store i64 2, ptr %t1823
  %r1824 = load i64, ptr %t1768
  %r1825 = load i64, ptr %t1823
  %r1826 = call i64 @rt_wmul(i64 %r1824, i64 %r1825, i64 7)
  store i64 %r1826, ptr %t1827
  %r1828 = load i64, ptr %t1827
  store i64 %r1828, ptr %t1768
  br label %L1787
L1789:
  %r1829 = load i64, ptr %t1768
  store i64 %r1829, ptr %t1830
  %r1831 = load i64, ptr %t1830
  ret i64 %r1831
}
define i64 @rt_resize(i64 %a74,i64 %a75) {
entry:
  %t1832 = alloca i64
  %t1833 = alloca i64
  %t1835 = alloca i64
  %t1838 = alloca i64
  %t1843 = alloca i64
  %t1845 = alloca i64
  %t1847 = alloca i64
  %t1848 = alloca i64
  %t1853 = alloca i64
  %t1861 = alloca i64
  %t1856 = alloca i64
  %t1863 = alloca i64
  store i64 %a74, ptr %t1832
  store i64 %a75, ptr %t1833
  %r1834 = load i64, ptr %t1832
  store i64 %r1834, ptr %t1835
  %r1836 = load i64, ptr %t1835
  %r1837 = load i64, ptr %t1833
  store i64 %r1837, ptr %t1838
  %r1839 = load i64, ptr %t1838
  %r1840 = load i64, ptr %t1835
  %r1841 = load i64, ptr %t1838
  %r1842 = call i64 @realloc(i64 %r1840, i64 %r1841)
  store i64 %r1842, ptr %t1843
  %r1844 = load i64, ptr %t1843
  store i64 %r1844, ptr %t1845
  %r1846 = load i64, ptr %t1845
  store i64 %r1846, ptr %t1847
  store i64 0, ptr %t1848
  %r1849 = load i64, ptr %t1847
  %r1850 = load i64, ptr %t1848
  %r1851 = icmp eq i64 %r1849, %r1850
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
  %r1862 = load i64, ptr %t1845
  store i64 %r1862, ptr %t1863
  %r1864 = load i64, ptr %t1863
  ret i64 %r1864
}
define i64 @rt_s_slot(i64 %a76) {
entry:
  %t1865 = alloca i64
  %t1866 = alloca i64
  %t1869 = alloca i64
  %t1872 = alloca i64
  %t1874 = alloca i64
  %t1877 = alloca i64
  store i64 %a76, ptr %t1865
  store i64 0, ptr %t1866
  %r1867 = load i64, ptr %t1866
  %r1868 = call i64 @rt_st(i64 %r1867)
  store i64 %r1868, ptr %t1869
  %r1870 = load i64, ptr %t1869
  %r1871 = load i64, ptr %t1865
  store i64 %r1871, ptr %t1872
  %r1873 = load i64, ptr %t1872
  store i64 24, ptr %t1874
  %r1875 = load i64, ptr %t1874
  %r1876 = call i64 @rt_slot(i64 %r1870,i64 %r1873,i64 %r1875)
  store i64 %r1876, ptr %t1877
  %r1878 = load i64, ptr %t1877
  ret i64 %r1878
}
define i64 @rt_sv_handle() {
entry:
  %t1879 = alloca i64
  %t1881 = alloca i64
  %t1884 = alloca i64
  %t1885 = alloca i64
  %t1889 = alloca i64
  %t1892 = alloca i64
  %t1893 = alloca i64
  %t1896 = alloca i64
  %t1897 = alloca i64
  %t1901 = alloca i64
  %t1903 = alloca i64
  %t1905 = alloca i64
  %t1906 = alloca i64
  %t1911 = alloca i64
  %t1919 = alloca i64
  %t1922 = alloca i64
  %t1924 = alloca i64
  %t1925 = alloca i64
  %t1928 = alloca i64
  %t1931 = alloca i64
  %t1932 = alloca i64
  %t1936 = alloca i64
  %t1939 = alloca i64
  %t1941 = alloca i64
  %t1943 = alloca i64
  %t1946 = alloca i64
  %t1948 = alloca i64
  %t1950 = alloca i64
  %t1953 = alloca i64
  %t1955 = alloca i64
  %t1958 = alloca i64
  %t1960 = alloca i64
  %t1962 = alloca i64
  %t1965 = alloca i64
  %t1967 = alloca i64
  %t1970 = alloca i64
  %t1972 = alloca i64
  %t1914 = alloca i64
  %t1975 = alloca i64
  %t1978 = alloca i64
  %t1979 = alloca i64
  %t1982 = alloca i64
  %t1987 = alloca i64
  %t1994 = alloca i64
  %t1997 = alloca i64
  %t1998 = alloca i64
  %t2002 = alloca i64
  %t2004 = alloca i64
  %t2005 = alloca i64
  %t2008 = alloca i64
  %t2009 = alloca i64
  %t2014 = alloca i64
  %t2021 = alloca i64
  %t2017 = alloca i64
  %t2024 = alloca i64
  %t2026 = alloca i64
  %t2027 = alloca i64
  %t2031 = alloca i64
  %t2036 = alloca i64
  %t2044 = alloca i64
  %t2039 = alloca i64
  %t2045 = alloca i64
  %t2047 = alloca i64
  %t2050 = alloca i64
  %t2053 = alloca i64
  %t2054 = alloca i64
  %t2058 = alloca i64
  %t2061 = alloca i64
  %t2064 = alloca i64
  %t2065 = alloca i64
  %t2068 = alloca i64
  %t2071 = alloca i64
  %t1990 = alloca i64
  %t2072 = alloca i64
  %t2075 = alloca i64
  %t2077 = alloca i64
  %t2079 = alloca i64
  %t2082 = alloca i64
  %t2084 = alloca i64
  %t2086 = alloca i64
  %t2088 = alloca i64
  %t2091 = alloca i64
  %t2093 = alloca i64
  %t2095 = alloca i64
  %t2098 = alloca i64
  %t2100 = alloca i64
  %t2103 = alloca i64
  %t2105 = alloca i64
  %t2107 = alloca i64
  %t2110 = alloca i64
  %t2112 = alloca i64
  %t2115 = alloca i64
  %t2116 = alloca i64
  %t2119 = alloca i64
  %t2120 = alloca i64
  %t2124 = alloca i64
  %t2127 = alloca i64
  %t2129 = alloca i64
  store i64 4, ptr %t1879
  %r1880 = load i64, ptr %t1879
  store i64 4, ptr %t1881
  %r1882 = load i64, ptr %t1881
  %r1883 = call i64 @rt_st(i64 %r1882)
  store i64 %r1883, ptr %t1884
  store i64 1, ptr %t1885
  %r1886 = load i64, ptr %t1884
  %r1887 = load i64, ptr %t1885
  %r1888 = call i64 @rt_wadd(i64 %r1886, i64 %r1887, i64 7)
  store i64 %r1888, ptr %t1889
  %r1890 = load i64, ptr %t1889
  %r1891 = call i64 @rt_set_st(i64 %r1880,i64 %r1890)
  store i64 %r1891, ptr %t1892
  store i64 3, ptr %t1893
  %r1894 = load i64, ptr %t1893
  %r1895 = call i64 @rt_st(i64 %r1894)
  store i64 %r1895, ptr %t1896
  store i64 1, ptr %t1897
  %r1898 = load i64, ptr %t1896
  %r1899 = load i64, ptr %t1897
  %r1900 = call i64 @rt_wsub(i64 %r1898, i64 %r1899, i64 7)
  store i64 %r1900, ptr %t1901
  %r1902 = load i64, ptr %t1901
  store i64 %r1902, ptr %t1903
  %r1904 = load i64, ptr %t1903
  store i64 %r1904, ptr %t1905
  store i64 0, ptr %t1906
  %r1907 = load i64, ptr %t1905
  %r1908 = load i64, ptr %t1906
  %r1909 = icmp sge i64 %r1907, %r1908
  %r1910 = zext i1 %r1909 to i64
  store i64 %r1910, ptr %t1911
  %r1912 = load i64, ptr %t1911
  %r1913 = icmp ne i64 %r1912, 0
  store i64 zeroinitializer, ptr %t1914
  br i1 %r1913, label %L1915, label %L1917
L1915:
  %r1918 = load i64, ptr %t1903
  store i64 %r1918, ptr %t1919
  %r1920 = load i64, ptr %t1919
  %r1921 = call i64 @rt_s_slot(i64 %r1920)
  store i64 %r1921, ptr %t1922
  %r1923 = load i64, ptr %t1922
  store i64 %r1923, ptr %t1924
  store i64 3, ptr %t1925
  %r1926 = load i64, ptr %t1925
  %r1927 = load i64, ptr %t1924
  store i64 %r1927, ptr %t1928
  %r1929 = load i64, ptr %t1928
  %r1930 = call i64 @rt_peek(i64 %r1929)
  store i64 %r1930, ptr %t1931
  store i64 1, ptr %t1932
  %r1933 = load i64, ptr %t1931
  %r1934 = load i64, ptr %t1932
  %r1935 = call i64 @rt_wadd(i64 %r1933, i64 %r1934, i64 7)
  store i64 %r1935, ptr %t1936
  %r1937 = load i64, ptr %t1936
  %r1938 = call i64 @rt_set_st(i64 %r1926,i64 %r1937)
  store i64 %r1938, ptr %t1939
  %r1940 = load i64, ptr %t1924
  store i64 %r1940, ptr %t1941
  %r1942 = load i64, ptr %t1941
  store i64 0, ptr %t1943
  %r1944 = load i64, ptr %t1943
  %r1945 = call i64 @rt_poke(i64 %r1942,i64 %r1944)
  store i64 %r1945, ptr %t1946
  %r1947 = load i64, ptr %t1924
  store i64 %r1947, ptr %t1948
  %r1949 = load i64, ptr %t1948
  store i64 1, ptr %t1950
  %r1951 = load i64, ptr %t1950
  %r1952 = call i64 @rt_at(i64 %r1949,i64 %r1951)
  store i64 %r1952, ptr %t1953
  %r1954 = load i64, ptr %t1953
  store i64 0, ptr %t1955
  %r1956 = load i64, ptr %t1955
  %r1957 = call i64 @rt_poke(i64 %r1954,i64 %r1956)
  store i64 %r1957, ptr %t1958
  %r1959 = load i64, ptr %t1924
  store i64 %r1959, ptr %t1960
  %r1961 = load i64, ptr %t1960
  store i64 2, ptr %t1962
  %r1963 = load i64, ptr %t1962
  %r1964 = call i64 @rt_at(i64 %r1961,i64 %r1963)
  store i64 %r1964, ptr %t1965
  %r1966 = load i64, ptr %t1965
  store i64 0, ptr %t1967
  %r1968 = load i64, ptr %t1967
  %r1969 = call i64 @rt_poke(i64 %r1966,i64 %r1968)
  store i64 %r1969, ptr %t1970
  %r1971 = load i64, ptr %t1903
  store i64 %r1971, ptr %t1972
  %r1973 = load i64, ptr %t1972
  ret i64 %r1973
L1974:
  store i64 0, ptr %t1914
  br label %L1917
L1917:
  store i64 1, ptr %t1975
  %r1976 = load i64, ptr %t1975
  %r1977 = call i64 @rt_st(i64 %r1976)
  store i64 %r1977, ptr %t1978
  store i64 2, ptr %t1979
  %r1980 = load i64, ptr %t1979
  %r1981 = call i64 @rt_st(i64 %r1980)
  store i64 %r1981, ptr %t1982
  %r1983 = load i64, ptr %t1978
  %r1984 = load i64, ptr %t1982
  %r1985 = icmp eq i64 %r1983, %r1984
  %r1986 = zext i1 %r1985 to i64
  store i64 %r1986, ptr %t1987
  %r1988 = load i64, ptr %t1987
  %r1989 = icmp ne i64 %r1988, 0
  store i64 zeroinitializer, ptr %t1990
  br i1 %r1989, label %L1991, label %L1993
L1991:
  store i64 2, ptr %t1994
  %r1995 = load i64, ptr %t1994
  %r1996 = call i64 @rt_st(i64 %r1995)
  store i64 %r1996, ptr %t1997
  store i64 2, ptr %t1998
  %r1999 = load i64, ptr %t1997
  %r2000 = load i64, ptr %t1998
  %r2001 = call i64 @rt_wmul(i64 %r1999, i64 %r2000, i64 7)
  store i64 %r2001, ptr %t2002
  %r2003 = load i64, ptr %t2002
  store i64 %r2003, ptr %t2004
  store i64 2, ptr %t2005
  %r2006 = load i64, ptr %t2005
  %r2007 = call i64 @rt_st(i64 %r2006)
  store i64 %r2007, ptr %t2008
  store i64 16, ptr %t2009
  %r2010 = load i64, ptr %t2008
  %r2011 = load i64, ptr %t2009
  %r2012 = icmp slt i64 %r2010, %r2011
  %r2013 = zext i1 %r2012 to i64
  store i64 %r2013, ptr %t2014
  %r2015 = load i64, ptr %t2014
  %r2016 = icmp ne i64 %r2015, 0
  store i64 zeroinitializer, ptr %t2017
  br i1 %r2016, label %L2018, label %L2020
L2018:
  store i64 16, ptr %t2021
  %r2022 = load i64, ptr %t2021
  store i64 %r2022, ptr %t2004
  store i64 0, ptr %t2017
  br label %L2020
L2020:
  %r2023 = load i64, ptr %t2004
  store i64 %r2023, ptr %t2024
  %r2025 = call i64 @rt_max_word()
  store i64 %r2025, ptr %t2026
  store i64 24, ptr %t2027
  %r2028 = load i64, ptr %t2026
  %r2029 = load i64, ptr %t2027
  %r2030 = call i64 @rt_wquotient(i64 %r2028, i64 %r2029, i64 7)
  store i64 %r2030, ptr %t2031
  %r2032 = load i64, ptr %t2024
  %r2033 = load i64, ptr %t2031
  %r2034 = icmp sgt i64 %r2032, %r2033
  %r2035 = zext i1 %r2034 to i64
  store i64 %r2035, ptr %t2036
  %r2037 = load i64, ptr %t2036
  %r2038 = icmp ne i64 %r2037, 0
  store i64 zeroinitializer, ptr %t2039
  br i1 %r2038, label %L2040, label %L2042
L2040:
  %r2043 = call i64 @rt_sv_fail()
  store i64 %r2043, ptr %t2044
  store i64 0, ptr %t2039
  br label %L2042
L2042:
  store i64 0, ptr %t2045
  %r2046 = load i64, ptr %t2045
  store i64 0, ptr %t2047
  %r2048 = load i64, ptr %t2047
  %r2049 = call i64 @rt_st(i64 %r2048)
  store i64 %r2049, ptr %t2050
  %r2051 = load i64, ptr %t2050
  %r2052 = load i64, ptr %t2004
  store i64 %r2052, ptr %t2053
  store i64 24, ptr %t2054
  %r2055 = load i64, ptr %t2053
  %r2056 = load i64, ptr %t2054
  %r2057 = call i64 @rt_wmul(i64 %r2055, i64 %r2056, i64 7)
  store i64 %r2057, ptr %t2058
  %r2059 = load i64, ptr %t2058
  %r2060 = call i64 @rt_resize(i64 %r2051,i64 %r2059)
  store i64 %r2060, ptr %t2061
  %r2062 = load i64, ptr %t2061
  %r2063 = call i64 @rt_set_st(i64 %r2046,i64 %r2062)
  store i64 %r2063, ptr %t2064
  store i64 2, ptr %t2065
  %r2066 = load i64, ptr %t2065
  %r2067 = load i64, ptr %t2004
  store i64 %r2067, ptr %t2068
  %r2069 = load i64, ptr %t2068
  %r2070 = call i64 @rt_set_st(i64 %r2066,i64 %r2069)
  store i64 %r2070, ptr %t2071
  store i64 0, ptr %t1990
  br label %L1993
L1993:
  store i64 1, ptr %t2072
  %r2073 = load i64, ptr %t2072
  %r2074 = call i64 @rt_st(i64 %r2073)
  store i64 %r2074, ptr %t2075
  %r2076 = load i64, ptr %t2075
  store i64 %r2076, ptr %t2077
  %r2078 = load i64, ptr %t2077
  store i64 %r2078, ptr %t2079
  %r2080 = load i64, ptr %t2079
  %r2081 = call i64 @rt_s_slot(i64 %r2080)
  store i64 %r2081, ptr %t2082
  %r2083 = load i64, ptr %t2082
  store i64 %r2083, ptr %t2084
  %r2085 = load i64, ptr %t2084
  store i64 %r2085, ptr %t2086
  %r2087 = load i64, ptr %t2086
  store i64 0, ptr %t2088
  %r2089 = load i64, ptr %t2088
  %r2090 = call i64 @rt_poke(i64 %r2087,i64 %r2089)
  store i64 %r2090, ptr %t2091
  %r2092 = load i64, ptr %t2084
  store i64 %r2092, ptr %t2093
  %r2094 = load i64, ptr %t2093
  store i64 1, ptr %t2095
  %r2096 = load i64, ptr %t2095
  %r2097 = call i64 @rt_at(i64 %r2094,i64 %r2096)
  store i64 %r2097, ptr %t2098
  %r2099 = load i64, ptr %t2098
  store i64 0, ptr %t2100
  %r2101 = load i64, ptr %t2100
  %r2102 = call i64 @rt_poke(i64 %r2099,i64 %r2101)
  store i64 %r2102, ptr %t2103
  %r2104 = load i64, ptr %t2084
  store i64 %r2104, ptr %t2105
  %r2106 = load i64, ptr %t2105
  store i64 2, ptr %t2107
  %r2108 = load i64, ptr %t2107
  %r2109 = call i64 @rt_at(i64 %r2106,i64 %r2108)
  store i64 %r2109, ptr %t2110
  %r2111 = load i64, ptr %t2110
  store i64 0, ptr %t2112
  %r2113 = load i64, ptr %t2112
  %r2114 = call i64 @rt_poke(i64 %r2111,i64 %r2113)
  store i64 %r2114, ptr %t2115
  store i64 1, ptr %t2116
  %r2117 = load i64, ptr %t2116
  %r2118 = load i64, ptr %t2077
  store i64 %r2118, ptr %t2119
  store i64 1, ptr %t2120
  %r2121 = load i64, ptr %t2119
  %r2122 = load i64, ptr %t2120
  %r2123 = call i64 @rt_wadd(i64 %r2121, i64 %r2122, i64 7)
  store i64 %r2123, ptr %t2124
  %r2125 = load i64, ptr %t2124
  %r2126 = call i64 @rt_set_st(i64 %r2117,i64 %r2125)
  store i64 %r2126, ptr %t2127
  %r2128 = load i64, ptr %t2077
  store i64 %r2128, ptr %t2129
  %r2130 = load i64, ptr %t2129
  ret i64 %r2130
}
define i64 @rt_str_range() {
entry:
  %t2132 = alloca i64
  %t2134 = alloca i64
  %t2136 = alloca i64
  %r2131 = call i64 @rt_m_prefix()
  store i64 %r2131, ptr %t2132
  %r2133 = call i64 @rt_m_str_range()
  store i64 %r2133, ptr %t2134
  %r2135 = call i64 @rt_die()
  store i64 %r2135, ptr %t2136
  ret i64 0
}
define i64 @rt_str_freed() {
entry:
  %t2138 = alloca i64
  %t2140 = alloca i64
  %t2142 = alloca i64
  %r2137 = call i64 @rt_m_prefix()
  store i64 %r2137, ptr %t2138
  %r2139 = call i64 @rt_m_str_freed()
  store i64 %r2139, ptr %t2140
  %r2141 = call i64 @rt_die()
  store i64 %r2141, ptr %t2142
  ret i64 0
}
define i64 @rt_sv_obj(i64 %a77) {
entry:
  %t2143 = alloca i64
  %t2145 = alloca i64
  %t2146 = alloca i64
  %t2151 = alloca i64
  %t2153 = alloca i64
  %t2159 = alloca i64
  %t2160 = alloca i64
  %t2163 = alloca i64
  %t2168 = alloca i64
  %t2177 = alloca i64
  %t2172 = alloca i64
  %t2179 = alloca i64
  %t2182 = alloca i64
  %t2184 = alloca i64
  %t2186 = alloca i64
  %t2188 = alloca i64
  %t2191 = alloca i64
  %t2194 = alloca i64
  %t2195 = alloca i64
  %t2200 = alloca i64
  %t2208 = alloca i64
  %t2203 = alloca i64
  %t2210 = alloca i64
  store i64 %a77, ptr %t2143
  %r2144 = load i64, ptr %t2143
  store i64 %r2144, ptr %t2145
  store i64 0, ptr %t2146
  %r2147 = load i64, ptr %t2145
  %r2148 = load i64, ptr %t2146
  %r2149 = icmp slt i64 %r2147, %r2148
  %r2150 = zext i1 %r2149 to i64
  store i64 %r2150, ptr %t2151
  %r2152 = load i64, ptr %t2151
  store i64 %r2152, ptr %t2153
  %r2154 = load i64, ptr %t2153
  %r2155 = icmp ne i64 %r2154, 0
  br i1 %r2155, label %L2157, label %L2156
L2156:
  %r2158 = load i64, ptr %t2143
  store i64 %r2158, ptr %t2159
  store i64 1, ptr %t2160
  %r2161 = load i64, ptr %t2160
  %r2162 = call i64 @rt_st(i64 %r2161)
  store i64 %r2162, ptr %t2163
  %r2164 = load i64, ptr %t2159
  %r2165 = load i64, ptr %t2163
  %r2166 = icmp sge i64 %r2164, %r2165
  %r2167 = zext i1 %r2166 to i64
  store i64 %r2167, ptr %t2168
  %r2169 = load i64, ptr %t2168
  store i64 %r2169, ptr %t2153
  br label %L2157
L2157:
  %r2170 = load i64, ptr %t2153
  %r2171 = icmp ne i64 %r2170, 0
  store i64 zeroinitializer, ptr %t2172
  br i1 %r2171, label %L2173, label %L2175
L2173:
  %r2176 = call i64 @rt_str_range()
  store i64 %r2176, ptr %t2177
  store i64 0, ptr %t2172
  br label %L2175
L2175:
  %r2178 = load i64, ptr %t2143
  store i64 %r2178, ptr %t2179
  %r2180 = load i64, ptr %t2179
  %r2181 = call i64 @rt_s_slot(i64 %r2180)
  store i64 %r2181, ptr %t2182
  %r2183 = load i64, ptr %t2182
  store i64 %r2183, ptr %t2184
  %r2185 = load i64, ptr %t2184
  store i64 %r2185, ptr %t2186
  %r2187 = load i64, ptr %t2186
  store i64 1, ptr %t2188
  %r2189 = load i64, ptr %t2188
  %r2190 = call i64 @rt_at(i64 %r2187,i64 %r2189)
  store i64 %r2190, ptr %t2191
  %r2192 = load i64, ptr %t2191
  %r2193 = call i64 @rt_peek(i64 %r2192)
  store i64 %r2193, ptr %t2194
  store i64 -1, ptr %t2195
  %r2196 = load i64, ptr %t2194
  %r2197 = load i64, ptr %t2195
  %r2198 = icmp eq i64 %r2196, %r2197
  %r2199 = zext i1 %r2198 to i64
  store i64 %r2199, ptr %t2200
  %r2201 = load i64, ptr %t2200
  %r2202 = icmp ne i64 %r2201, 0
  store i64 zeroinitializer, ptr %t2203
  br i1 %r2202, label %L2204, label %L2206
L2204:
  %r2207 = call i64 @rt_str_freed()
  store i64 %r2207, ptr %t2208
  store i64 0, ptr %t2203
  br label %L2206
L2206:
  %r2209 = load i64, ptr %t2184
  store i64 %r2209, ptr %t2210
  %r2211 = load i64, ptr %t2210
  ret i64 %r2211
}
define i64 @rt_s_reserve(i64 %a78,i64 %a79) {
entry:
  %t2212 = alloca i64
  %t2213 = alloca i64
  %t2215 = alloca i64
  %t2217 = alloca i64
  %t2219 = alloca i64
  %t2222 = alloca i64
  %t2225 = alloca i64
  %t2230 = alloca i64
  %t2238 = alloca i64
  %t2240 = alloca i64
  %t2243 = alloca i64
  %t2246 = alloca i64
  %t2249 = alloca i64
  %t2251 = alloca i64
  %t2254 = alloca i64
  %t2256 = alloca i64
  %t2258 = alloca i64
  %t2260 = alloca i64
  %t2263 = alloca i64
  %t2266 = alloca i64
  %t2268 = alloca i64
  %t2271 = alloca i64
  %t2274 = alloca i64
  %t2277 = alloca i64
  %t2280 = alloca i64
  %t2283 = alloca i64
  %t2285 = alloca i64
  %t2287 = alloca i64
  %t2290 = alloca i64
  %t2293 = alloca i64
  %t2296 = alloca i64
  %t2233 = alloca i64
  store i64 %a78, ptr %t2212
  store i64 %a79, ptr %t2213
  %r2214 = load i64, ptr %t2213
  store i64 %r2214, ptr %t2215
  %r2216 = load i64, ptr %t2212
  store i64 %r2216, ptr %t2217
  %r2218 = load i64, ptr %t2217
  store i64 1, ptr %t2219
  %r2220 = load i64, ptr %t2219
  %r2221 = call i64 @rt_at(i64 %r2218,i64 %r2220)
  store i64 %r2221, ptr %t2222
  %r2223 = load i64, ptr %t2222
  %r2224 = call i64 @rt_peek(i64 %r2223)
  store i64 %r2224, ptr %t2225
  %r2226 = load i64, ptr %t2215
  %r2227 = load i64, ptr %t2225
  %r2228 = icmp sgt i64 %r2226, %r2227
  %r2229 = zext i1 %r2228 to i64
  store i64 %r2229, ptr %t2230
  %r2231 = load i64, ptr %t2230
  %r2232 = icmp ne i64 %r2231, 0
  store i64 zeroinitializer, ptr %t2233
  br i1 %r2232, label %L2234, label %L2236
L2234:
  %r2237 = load i64, ptr %t2212
  store i64 %r2237, ptr %t2238
  %r2239 = load i64, ptr %t2238
  store i64 1, ptr %t2240
  %r2241 = load i64, ptr %t2240
  %r2242 = call i64 @rt_at(i64 %r2239,i64 %r2241)
  store i64 %r2242, ptr %t2243
  %r2244 = load i64, ptr %t2243
  %r2245 = call i64 @rt_peek(i64 %r2244)
  store i64 %r2245, ptr %t2246
  %r2247 = load i64, ptr %t2246
  %r2248 = load i64, ptr %t2213
  store i64 %r2248, ptr %t2249
  %r2250 = load i64, ptr %t2249
  store i64 16, ptr %t2251
  %r2252 = load i64, ptr %t2251
  %r2253 = call i64 @rt_grown_cap(i64 %r2247,i64 %r2250,i64 %r2252)
  store i64 %r2253, ptr %t2254
  %r2255 = load i64, ptr %t2254
  store i64 %r2255, ptr %t2256
  %r2257 = load i64, ptr %t2212
  store i64 %r2257, ptr %t2258
  %r2259 = load i64, ptr %t2258
  store i64 2, ptr %t2260
  %r2261 = load i64, ptr %t2260
  %r2262 = call i64 @rt_at(i64 %r2259,i64 %r2261)
  store i64 %r2262, ptr %t2263
  %r2264 = load i64, ptr %t2263
  %r2265 = load i64, ptr %t2212
  store i64 %r2265, ptr %t2266
  %r2267 = load i64, ptr %t2266
  store i64 2, ptr %t2268
  %r2269 = load i64, ptr %t2268
  %r2270 = call i64 @rt_at(i64 %r2267,i64 %r2269)
  store i64 %r2270, ptr %t2271
  %r2272 = load i64, ptr %t2271
  %r2273 = call i64 @rt_peek(i64 %r2272)
  store i64 %r2273, ptr %t2274
  %r2275 = load i64, ptr %t2274
  %r2276 = load i64, ptr %t2256
  store i64 %r2276, ptr %t2277
  %r2278 = load i64, ptr %t2277
  %r2279 = call i64 @rt_resize(i64 %r2275,i64 %r2278)
  store i64 %r2279, ptr %t2280
  %r2281 = load i64, ptr %t2280
  %r2282 = call i64 @rt_poke(i64 %r2264,i64 %r2281)
  store i64 %r2282, ptr %t2283
  %r2284 = load i64, ptr %t2212
  store i64 %r2284, ptr %t2285
  %r2286 = load i64, ptr %t2285
  store i64 1, ptr %t2287
  %r2288 = load i64, ptr %t2287
  %r2289 = call i64 @rt_at(i64 %r2286,i64 %r2288)
  store i64 %r2289, ptr %t2290
  %r2291 = load i64, ptr %t2290
  %r2292 = load i64, ptr %t2256
  store i64 %r2292, ptr %t2293
  %r2294 = load i64, ptr %t2293
  %r2295 = call i64 @rt_poke(i64 %r2291,i64 %r2294)
  store i64 %r2295, ptr %t2296
  store i64 0, ptr %t2233
  br label %L2236
L2236:
  %r2297 = load i64, ptr %t2233
  ret i64 %r2297
}
define i64 @rt_str_free(i64 %a80) {
entry:
  %t2298 = alloca i64
  %t2300 = alloca i64
  %t2301 = alloca i64
  %t2306 = alloca i64
  %t2313 = alloca i64
  %t2309 = alloca i64
  %t2317 = alloca i64
  %t2320 = alloca i64
  %t2322 = alloca i64
  %t2324 = alloca i64
  %t2326 = alloca i64
  %t2329 = alloca i64
  %t2332 = alloca i64
  %t2336 = alloca i64
  %t2338 = alloca i64
  %t2341 = alloca i64
  %t2343 = alloca i64
  %t2346 = alloca i64
  %t2348 = alloca i64
  %t2350 = alloca i64
  %t2353 = alloca i64
  %t2355 = alloca i64
  %t2358 = alloca i64
  %t2360 = alloca i64
  %t2362 = alloca i64
  %t2365 = alloca i64
  %t2366 = alloca i64
  %t2370 = alloca i64
  %t2373 = alloca i64
  %t2374 = alloca i64
  %t2377 = alloca i64
  %t2378 = alloca i64
  %t2382 = alloca i64
  %t2385 = alloca i64
  %t2386 = alloca i64
  %t2388 = alloca i64
  %t2391 = alloca i64
  %t2392 = alloca i64
  %t2396 = alloca i64
  %t2399 = alloca i64
  %t2400 = alloca i64
  store i64 %a80, ptr %t2298
  %r2299 = load i64, ptr %t2298
  store i64 %r2299, ptr %t2300
  store i64 -1, ptr %t2301
  %r2302 = load i64, ptr %t2300
  %r2303 = load i64, ptr %t2301
  %r2304 = icmp eq i64 %r2302, %r2303
  %r2305 = zext i1 %r2304 to i64
  store i64 %r2305, ptr %t2306
  %r2307 = load i64, ptr %t2306
  %r2308 = icmp ne i64 %r2307, 0
  store i64 zeroinitializer, ptr %t2309
  br i1 %r2308, label %L2310, label %L2312
L2310:
  store i64 0, ptr %t2313
  %r2314 = load i64, ptr %t2313
  ret i64 %r2314
L2315:
  store i64 0, ptr %t2309
  br label %L2312
L2312:
  %r2316 = load i64, ptr %t2298
  store i64 %r2316, ptr %t2317
  %r2318 = load i64, ptr %t2317
  %r2319 = call i64 @rt_sv_obj(i64 %r2318)
  store i64 %r2319, ptr %t2320
  %r2321 = load i64, ptr %t2320
  store i64 %r2321, ptr %t2322
  %r2323 = load i64, ptr %t2322
  store i64 %r2323, ptr %t2324
  %r2325 = load i64, ptr %t2324
  store i64 2, ptr %t2326
  %r2327 = load i64, ptr %t2326
  %r2328 = call i64 @rt_at(i64 %r2325,i64 %r2327)
  store i64 %r2328, ptr %t2329
  %r2330 = load i64, ptr %t2329
  %r2331 = call i64 @rt_peek(i64 %r2330)
  store i64 %r2331, ptr %t2332
  %r2333 = load i64, ptr %t2332
  %r2334 = load i64, ptr %t2332
  call void @free(i64 %r2334)
  %r2335 = load i64, ptr %t2322
  store i64 %r2335, ptr %t2336
  %r2337 = load i64, ptr %t2336
  store i64 2, ptr %t2338
  %r2339 = load i64, ptr %t2338
  %r2340 = call i64 @rt_at(i64 %r2337,i64 %r2339)
  store i64 %r2340, ptr %t2341
  %r2342 = load i64, ptr %t2341
  store i64 0, ptr %t2343
  %r2344 = load i64, ptr %t2343
  %r2345 = call i64 @rt_poke(i64 %r2342,i64 %r2344)
  store i64 %r2345, ptr %t2346
  %r2347 = load i64, ptr %t2322
  store i64 %r2347, ptr %t2348
  %r2349 = load i64, ptr %t2348
  store i64 1, ptr %t2350
  %r2351 = load i64, ptr %t2350
  %r2352 = call i64 @rt_at(i64 %r2349,i64 %r2351)
  store i64 %r2352, ptr %t2353
  %r2354 = load i64, ptr %t2353
  store i64 -1, ptr %t2355
  %r2356 = load i64, ptr %t2355
  %r2357 = call i64 @rt_poke(i64 %r2354,i64 %r2356)
  store i64 %r2357, ptr %t2358
  %r2359 = load i64, ptr %t2322
  store i64 %r2359, ptr %t2360
  %r2361 = load i64, ptr %t2360
  store i64 3, ptr %t2362
  %r2363 = load i64, ptr %t2362
  %r2364 = call i64 @rt_st(i64 %r2363)
  store i64 %r2364, ptr %t2365
  store i64 1, ptr %t2366
  %r2367 = load i64, ptr %t2365
  %r2368 = load i64, ptr %t2366
  %r2369 = call i64 @rt_wsub(i64 %r2367, i64 %r2368, i64 7)
  store i64 %r2369, ptr %t2370
  %r2371 = load i64, ptr %t2370
  %r2372 = call i64 @rt_poke(i64 %r2361,i64 %r2371)
  store i64 %r2372, ptr %t2373
  store i64 3, ptr %t2374
  %r2375 = load i64, ptr %t2374
  %r2376 = load i64, ptr %t2298
  store i64 %r2376, ptr %t2377
  store i64 1, ptr %t2378
  %r2379 = load i64, ptr %t2377
  %r2380 = load i64, ptr %t2378
  %r2381 = call i64 @rt_wadd(i64 %r2379, i64 %r2380, i64 7)
  store i64 %r2381, ptr %t2382
  %r2383 = load i64, ptr %t2382
  %r2384 = call i64 @rt_set_st(i64 %r2375,i64 %r2383)
  store i64 %r2384, ptr %t2385
  store i64 4, ptr %t2386
  %r2387 = load i64, ptr %t2386
  store i64 4, ptr %t2388
  %r2389 = load i64, ptr %t2388
  %r2390 = call i64 @rt_st(i64 %r2389)
  store i64 %r2390, ptr %t2391
  store i64 1, ptr %t2392
  %r2393 = load i64, ptr %t2391
  %r2394 = load i64, ptr %t2392
  %r2395 = call i64 @rt_wsub(i64 %r2393, i64 %r2394, i64 7)
  store i64 %r2395, ptr %t2396
  %r2397 = load i64, ptr %t2396
  %r2398 = call i64 @rt_set_st(i64 %r2387,i64 %r2397)
  store i64 %r2398, ptr %t2399
  store i64 0, ptr %t2400
  %r2401 = load i64, ptr %t2400
  ret i64 %r2401
}
define i64 @rt_str_new() {
entry:
  %t2403 = alloca i64
  %r2402 = call i64 @rt_sv_handle()
  store i64 %r2402, ptr %t2403
  %r2404 = load i64, ptr %t2403
  ret i64 %r2404
}
define i64 @rt_str_copy(i64 %a81) {
entry:
  %t2405 = alloca i64
  %t2407 = alloca i64
  %t2410 = alloca i64
  %t2413 = alloca i64
  %t2415 = alloca i64
  %t2417 = alloca i64
  %t2419 = alloca i64
  %t2421 = alloca i64
  %t2422 = alloca i64
  %t2427 = alloca i64
  %t2435 = alloca i64
  %t2438 = alloca i64
  %t2440 = alloca i64
  %t2442 = alloca i64
  %t2445 = alloca i64
  %t2448 = alloca i64
  %t2450 = alloca i64
  %t2452 = alloca i64
  %t2455 = alloca i64
  %t2458 = alloca i64
  %t2461 = alloca i64
  %t2464 = alloca i64
  %t2466 = alloca i64
  %t2469 = alloca i64
  %t2472 = alloca i64
  %t2475 = alloca i64
  %t2481 = alloca i64
  %t2483 = alloca i64
  %t2486 = alloca i64
  %t2489 = alloca i64
  %t2430 = alloca i64
  %t2491 = alloca i64
  store i64 %a81, ptr %t2405
  %r2406 = load i64, ptr %t2405
  store i64 %r2406, ptr %t2407
  %r2408 = load i64, ptr %t2407
  %r2409 = call i64 @rt_sv_obj(i64 %r2408)
  store i64 %r2409, ptr %t2410
  %r2411 = load i64, ptr %t2410
  %r2412 = call i64 @rt_peek(i64 %r2411)
  store i64 %r2412, ptr %t2413
  %r2414 = load i64, ptr %t2413
  store i64 %r2414, ptr %t2415
  %r2416 = call i64 @rt_sv_handle()
  store i64 %r2416, ptr %t2417
  %r2418 = load i64, ptr %t2417
  store i64 %r2418, ptr %t2419
  %r2420 = load i64, ptr %t2415
  store i64 %r2420, ptr %t2421
  store i64 0, ptr %t2422
  %r2423 = load i64, ptr %t2421
  %r2424 = load i64, ptr %t2422
  %r2425 = icmp sgt i64 %r2423, %r2424
  %r2426 = zext i1 %r2425 to i64
  store i64 %r2426, ptr %t2427
  %r2428 = load i64, ptr %t2427
  %r2429 = icmp ne i64 %r2428, 0
  store i64 zeroinitializer, ptr %t2430
  br i1 %r2429, label %L2431, label %L2433
L2431:
  %r2434 = load i64, ptr %t2419
  store i64 %r2434, ptr %t2435
  %r2436 = load i64, ptr %t2435
  %r2437 = call i64 @rt_sv_obj(i64 %r2436)
  store i64 %r2437, ptr %t2438
  %r2439 = load i64, ptr %t2438
  store i64 %r2439, ptr %t2440
  %r2441 = load i64, ptr %t2440
  store i64 %r2441, ptr %t2442
  %r2443 = load i64, ptr %t2442
  %r2444 = load i64, ptr %t2415
  store i64 %r2444, ptr %t2445
  %r2446 = load i64, ptr %t2445
  %r2447 = call i64 @rt_s_reserve(i64 %r2443,i64 %r2446)
  store i64 %r2447, ptr %t2448
  %r2449 = load i64, ptr %t2440
  store i64 %r2449, ptr %t2450
  %r2451 = load i64, ptr %t2450
  store i64 2, ptr %t2452
  %r2453 = load i64, ptr %t2452
  %r2454 = call i64 @rt_at(i64 %r2451,i64 %r2453)
  store i64 %r2454, ptr %t2455
  %r2456 = load i64, ptr %t2455
  %r2457 = call i64 @rt_peek(i64 %r2456)
  store i64 %r2457, ptr %t2458
  %r2459 = load i64, ptr %t2458
  %r2460 = load i64, ptr %t2405
  store i64 %r2460, ptr %t2461
  %r2462 = load i64, ptr %t2461
  %r2463 = call i64 @rt_sv_obj(i64 %r2462)
  store i64 %r2463, ptr %t2464
  %r2465 = load i64, ptr %t2464
  store i64 2, ptr %t2466
  %r2467 = load i64, ptr %t2466
  %r2468 = call i64 @rt_at(i64 %r2465,i64 %r2467)
  store i64 %r2468, ptr %t2469
  %r2470 = load i64, ptr %t2469
  %r2471 = call i64 @rt_peek(i64 %r2470)
  store i64 %r2471, ptr %t2472
  %r2473 = load i64, ptr %t2472
  %r2474 = load i64, ptr %t2415
  store i64 %r2474, ptr %t2475
  %r2476 = load i64, ptr %t2475
  %r2477 = load i64, ptr %t2458
  %r2478 = load i64, ptr %t2472
  %r2479 = load i64, ptr %t2475
  %r2480 = call i64 @memcpy(i64 %r2477, i64 %r2478, i64 %r2479)
  store i64 %r2480, ptr %t2481
  %r2482 = load i64, ptr %t2440
  store i64 %r2482, ptr %t2483
  %r2484 = load i64, ptr %t2483
  %r2485 = load i64, ptr %t2415
  store i64 %r2485, ptr %t2486
  %r2487 = load i64, ptr %t2486
  %r2488 = call i64 @rt_poke(i64 %r2484,i64 %r2487)
  store i64 %r2488, ptr %t2489
  store i64 0, ptr %t2430
  br label %L2433
L2433:
  %r2490 = load i64, ptr %t2419
  store i64 %r2490, ptr %t2491
  %r2492 = load i64, ptr %t2491
  ret i64 %r2492
}
define i64 @rt_str_push_byte(i64 %a82,i64 %a83) {
entry:
  %t2493 = alloca i64
  %t2494 = alloca i64
  %t2496 = alloca i64
  %t2499 = alloca i64
  %t2501 = alloca i64
  %t2503 = alloca i64
  %t2506 = alloca i64
  %t2508 = alloca i64
  %t2510 = alloca i64
  %t2513 = alloca i64
  %t2514 = alloca i64
  %t2518 = alloca i64
  %t2521 = alloca i64
  %t2523 = alloca i64
  %t2525 = alloca i64
  %t2528 = alloca i64
  %t2531 = alloca i64
  %t2533 = alloca i64
  %t2537 = alloca i64
  %t2540 = alloca i64
  %t2543 = alloca i64
  %t2545 = alloca i64
  %t2548 = alloca i64
  %t2549 = alloca i64
  %t2553 = alloca i64
  %t2556 = alloca i64
  %t2557 = alloca i64
  store i64 %a82, ptr %t2493
  store i64 %a83, ptr %t2494
  %r2495 = load i64, ptr %t2493
  store i64 %r2495, ptr %t2496
  %r2497 = load i64, ptr %t2496
  %r2498 = call i64 @rt_sv_obj(i64 %r2497)
  store i64 %r2498, ptr %t2499
  %r2500 = load i64, ptr %t2499
  store i64 %r2500, ptr %t2501
  %r2502 = load i64, ptr %t2501
  store i64 %r2502, ptr %t2503
  %r2504 = load i64, ptr %t2503
  %r2505 = call i64 @rt_peek(i64 %r2504)
  store i64 %r2505, ptr %t2506
  %r2507 = load i64, ptr %t2506
  store i64 %r2507, ptr %t2508
  %r2509 = load i64, ptr %t2501
  store i64 %r2509, ptr %t2510
  %r2511 = load i64, ptr %t2510
  %r2512 = load i64, ptr %t2508
  store i64 %r2512, ptr %t2513
  store i64 1, ptr %t2514
  %r2515 = load i64, ptr %t2513
  %r2516 = load i64, ptr %t2514
  %r2517 = call i64 @rt_wadd(i64 %r2515, i64 %r2516, i64 7)
  store i64 %r2517, ptr %t2518
  %r2519 = load i64, ptr %t2518
  %r2520 = call i64 @rt_s_reserve(i64 %r2511,i64 %r2519)
  store i64 %r2520, ptr %t2521
  %r2522 = load i64, ptr %t2501
  store i64 %r2522, ptr %t2523
  %r2524 = load i64, ptr %t2523
  store i64 2, ptr %t2525
  %r2526 = load i64, ptr %t2525
  %r2527 = call i64 @rt_at(i64 %r2524,i64 %r2526)
  store i64 %r2527, ptr %t2528
  %r2529 = load i64, ptr %t2528
  %r2530 = call i64 @rt_peek(i64 %r2529)
  store i64 %r2530, ptr %t2531
  %r2532 = load i64, ptr %t2508
  store i64 %r2532, ptr %t2533
  %r2534 = load i64, ptr %t2531
  %r2535 = load i64, ptr %t2533
  %r2536 = call i64 @rt_wadd(i64 %r2534, i64 %r2535, i64 7)
  store i64 %r2536, ptr %t2537
  %r2538 = load i64, ptr %t2537
  %r2539 = load i64, ptr %t2494
  store i64 %r2539, ptr %t2540
  %r2541 = load i64, ptr %t2540
  %r2542 = call i64 @rt_poke8(i64 %r2538,i64 %r2541)
  store i64 %r2542, ptr %t2543
  %r2544 = load i64, ptr %t2501
  store i64 %r2544, ptr %t2545
  %r2546 = load i64, ptr %t2545
  %r2547 = load i64, ptr %t2508
  store i64 %r2547, ptr %t2548
  store i64 1, ptr %t2549
  %r2550 = load i64, ptr %t2548
  %r2551 = load i64, ptr %t2549
  %r2552 = call i64 @rt_wadd(i64 %r2550, i64 %r2551, i64 7)
  store i64 %r2552, ptr %t2553
  %r2554 = load i64, ptr %t2553
  %r2555 = call i64 @rt_poke(i64 %r2546,i64 %r2554)
  store i64 %r2555, ptr %t2556
  store i64 0, ptr %t2557
  %r2558 = load i64, ptr %t2557
  ret i64 %r2558
}
define i64 @rt_str_push_char(i64 %a84,i64 %a85) {
entry:
  %t2559 = alloca i64
  %t2560 = alloca i64
  %t2562 = alloca i64
  %t2563 = alloca i64
  %t2568 = alloca i64
  %t2576 = alloca i64
  %t2579 = alloca i64
  %t2582 = alloca i64
  %t2584 = alloca i64
  %t2585 = alloca i64
  %t2590 = alloca i64
  %t2598 = alloca i64
  %t2600 = alloca i64
  %t2602 = alloca i64
  %t2603 = alloca i64
  %t2607 = alloca i64
  %t2611 = alloca i64
  %t2614 = alloca i64
  %t2616 = alloca i64
  %t2618 = alloca i64
  %t2620 = alloca i64
  %t2621 = alloca i64
  %t2625 = alloca i64
  %t2629 = alloca i64
  %t2632 = alloca i64
  %t2634 = alloca i64
  %t2635 = alloca i64
  %t2640 = alloca i64
  %t2648 = alloca i64
  %t2650 = alloca i64
  %t2652 = alloca i64
  %t2653 = alloca i64
  %t2657 = alloca i64
  %t2661 = alloca i64
  %t2664 = alloca i64
  %t2666 = alloca i64
  %t2668 = alloca i64
  %t2670 = alloca i64
  %t2671 = alloca i64
  %t2675 = alloca i64
  %t2676 = alloca i64
  %t2680 = alloca i64
  %t2684 = alloca i64
  %t2687 = alloca i64
  %t2689 = alloca i64
  %t2691 = alloca i64
  %t2693 = alloca i64
  %t2694 = alloca i64
  %t2698 = alloca i64
  %t2702 = alloca i64
  %t2705 = alloca i64
  %t2707 = alloca i64
  %t2709 = alloca i64
  %t2711 = alloca i64
  %t2712 = alloca i64
  %t2716 = alloca i64
  %t2720 = alloca i64
  %t2723 = alloca i64
  %t2725 = alloca i64
  %t2727 = alloca i64
  %t2729 = alloca i64
  %t2730 = alloca i64
  %t2734 = alloca i64
  %t2735 = alloca i64
  %t2739 = alloca i64
  %t2743 = alloca i64
  %t2746 = alloca i64
  %t2748 = alloca i64
  %t2750 = alloca i64
  %t2752 = alloca i64
  %t2753 = alloca i64
  %t2757 = alloca i64
  %t2758 = alloca i64
  %t2762 = alloca i64
  %t2766 = alloca i64
  %t2769 = alloca i64
  %t2771 = alloca i64
  %t2773 = alloca i64
  %t2775 = alloca i64
  %t2776 = alloca i64
  %t2780 = alloca i64
  %t2784 = alloca i64
  %t2787 = alloca i64
  %t2643 = alloca i64
  %t2593 = alloca i64
  %t2571 = alloca i64
  %t2790 = alloca i64
  store i64 %a84, ptr %t2559
  store i64 %a85, ptr %t2560
  %r2561 = load i64, ptr %t2560
  store i64 %r2561, ptr %t2562
  store i64 128, ptr %t2563
  %r2564 = load i64, ptr %t2562
  %r2565 = load i64, ptr %t2563
  %r2566 = icmp slt i64 %r2564, %r2565
  %r2567 = zext i1 %r2566 to i64
  store i64 %r2567, ptr %t2568
  %r2569 = load i64, ptr %t2568
  %r2570 = icmp ne i64 %r2569, 0
  store i64 zeroinitializer, ptr %t2571
  br i1 %r2570, label %L2572, label %L2573
L2572:
  %r2575 = load i64, ptr %t2559
  store i64 %r2575, ptr %t2576
  %r2577 = load i64, ptr %t2576
  %r2578 = load i64, ptr %t2560
  store i64 %r2578, ptr %t2579
  %r2580 = load i64, ptr %t2579
  %r2581 = call i64 @rt_str_push_byte(i64 %r2577,i64 %r2580)
  store i64 %r2581, ptr %t2582
  store i64 0, ptr %t2571
  br label %L2574
L2573:
  %r2583 = load i64, ptr %t2560
  store i64 %r2583, ptr %t2584
  store i64 2048, ptr %t2585
  %r2586 = load i64, ptr %t2584
  %r2587 = load i64, ptr %t2585
  %r2588 = icmp slt i64 %r2586, %r2587
  %r2589 = zext i1 %r2588 to i64
  store i64 %r2589, ptr %t2590
  %r2591 = load i64, ptr %t2590
  %r2592 = icmp ne i64 %r2591, 0
  store i64 zeroinitializer, ptr %t2593
  br i1 %r2592, label %L2594, label %L2595
L2594:
  %r2597 = load i64, ptr %t2559
  store i64 %r2597, ptr %t2598
  %r2599 = load i64, ptr %t2598
  store i64 192, ptr %t2600
  %r2601 = load i64, ptr %t2560
  store i64 %r2601, ptr %t2602
  store i64 64, ptr %t2603
  %r2604 = load i64, ptr %t2602
  %r2605 = load i64, ptr %t2603
  %r2606 = call i64 @rt_wquotient(i64 %r2604, i64 %r2605, i64 7)
  store i64 %r2606, ptr %t2607
  %r2608 = load i64, ptr %t2600
  %r2609 = load i64, ptr %t2607
  %r2610 = call i64 @rt_wadd(i64 %r2608, i64 %r2609, i64 7)
  store i64 %r2610, ptr %t2611
  %r2612 = load i64, ptr %t2611
  %r2613 = call i64 @rt_str_push_byte(i64 %r2599,i64 %r2612)
  store i64 %r2613, ptr %t2614
  %r2615 = load i64, ptr %t2559
  store i64 %r2615, ptr %t2616
  %r2617 = load i64, ptr %t2616
  store i64 128, ptr %t2618
  %r2619 = load i64, ptr %t2560
  store i64 %r2619, ptr %t2620
  store i64 64, ptr %t2621
  %r2622 = load i64, ptr %t2620
  %r2623 = load i64, ptr %t2621
  %r2624 = call i64 @rt_wremainder(i64 %r2622, i64 %r2623, i64 7)
  store i64 %r2624, ptr %t2625
  %r2626 = load i64, ptr %t2618
  %r2627 = load i64, ptr %t2625
  %r2628 = call i64 @rt_wadd(i64 %r2626, i64 %r2627, i64 7)
  store i64 %r2628, ptr %t2629
  %r2630 = load i64, ptr %t2629
  %r2631 = call i64 @rt_str_push_byte(i64 %r2617,i64 %r2630)
  store i64 %r2631, ptr %t2632
  store i64 0, ptr %t2593
  br label %L2596
L2595:
  %r2633 = load i64, ptr %t2560
  store i64 %r2633, ptr %t2634
  store i64 65536, ptr %t2635
  %r2636 = load i64, ptr %t2634
  %r2637 = load i64, ptr %t2635
  %r2638 = icmp slt i64 %r2636, %r2637
  %r2639 = zext i1 %r2638 to i64
  store i64 %r2639, ptr %t2640
  %r2641 = load i64, ptr %t2640
  %r2642 = icmp ne i64 %r2641, 0
  store i64 zeroinitializer, ptr %t2643
  br i1 %r2642, label %L2644, label %L2645
L2644:
  %r2647 = load i64, ptr %t2559
  store i64 %r2647, ptr %t2648
  %r2649 = load i64, ptr %t2648
  store i64 224, ptr %t2650
  %r2651 = load i64, ptr %t2560
  store i64 %r2651, ptr %t2652
  store i64 4096, ptr %t2653
  %r2654 = load i64, ptr %t2652
  %r2655 = load i64, ptr %t2653
  %r2656 = call i64 @rt_wquotient(i64 %r2654, i64 %r2655, i64 7)
  store i64 %r2656, ptr %t2657
  %r2658 = load i64, ptr %t2650
  %r2659 = load i64, ptr %t2657
  %r2660 = call i64 @rt_wadd(i64 %r2658, i64 %r2659, i64 7)
  store i64 %r2660, ptr %t2661
  %r2662 = load i64, ptr %t2661
  %r2663 = call i64 @rt_str_push_byte(i64 %r2649,i64 %r2662)
  store i64 %r2663, ptr %t2664
  %r2665 = load i64, ptr %t2559
  store i64 %r2665, ptr %t2666
  %r2667 = load i64, ptr %t2666
  store i64 128, ptr %t2668
  %r2669 = load i64, ptr %t2560
  store i64 %r2669, ptr %t2670
  store i64 64, ptr %t2671
  %r2672 = load i64, ptr %t2670
  %r2673 = load i64, ptr %t2671
  %r2674 = call i64 @rt_wquotient(i64 %r2672, i64 %r2673, i64 7)
  store i64 %r2674, ptr %t2675
  store i64 64, ptr %t2676
  %r2677 = load i64, ptr %t2675
  %r2678 = load i64, ptr %t2676
  %r2679 = call i64 @rt_wremainder(i64 %r2677, i64 %r2678, i64 7)
  store i64 %r2679, ptr %t2680
  %r2681 = load i64, ptr %t2668
  %r2682 = load i64, ptr %t2680
  %r2683 = call i64 @rt_wadd(i64 %r2681, i64 %r2682, i64 7)
  store i64 %r2683, ptr %t2684
  %r2685 = load i64, ptr %t2684
  %r2686 = call i64 @rt_str_push_byte(i64 %r2667,i64 %r2685)
  store i64 %r2686, ptr %t2687
  %r2688 = load i64, ptr %t2559
  store i64 %r2688, ptr %t2689
  %r2690 = load i64, ptr %t2689
  store i64 128, ptr %t2691
  %r2692 = load i64, ptr %t2560
  store i64 %r2692, ptr %t2693
  store i64 64, ptr %t2694
  %r2695 = load i64, ptr %t2693
  %r2696 = load i64, ptr %t2694
  %r2697 = call i64 @rt_wremainder(i64 %r2695, i64 %r2696, i64 7)
  store i64 %r2697, ptr %t2698
  %r2699 = load i64, ptr %t2691
  %r2700 = load i64, ptr %t2698
  %r2701 = call i64 @rt_wadd(i64 %r2699, i64 %r2700, i64 7)
  store i64 %r2701, ptr %t2702
  %r2703 = load i64, ptr %t2702
  %r2704 = call i64 @rt_str_push_byte(i64 %r2690,i64 %r2703)
  store i64 %r2704, ptr %t2705
  store i64 0, ptr %t2643
  br label %L2646
L2645:
  %r2706 = load i64, ptr %t2559
  store i64 %r2706, ptr %t2707
  %r2708 = load i64, ptr %t2707
  store i64 240, ptr %t2709
  %r2710 = load i64, ptr %t2560
  store i64 %r2710, ptr %t2711
  store i64 262144, ptr %t2712
  %r2713 = load i64, ptr %t2711
  %r2714 = load i64, ptr %t2712
  %r2715 = call i64 @rt_wquotient(i64 %r2713, i64 %r2714, i64 7)
  store i64 %r2715, ptr %t2716
  %r2717 = load i64, ptr %t2709
  %r2718 = load i64, ptr %t2716
  %r2719 = call i64 @rt_wadd(i64 %r2717, i64 %r2718, i64 7)
  store i64 %r2719, ptr %t2720
  %r2721 = load i64, ptr %t2720
  %r2722 = call i64 @rt_str_push_byte(i64 %r2708,i64 %r2721)
  store i64 %r2722, ptr %t2723
  %r2724 = load i64, ptr %t2559
  store i64 %r2724, ptr %t2725
  %r2726 = load i64, ptr %t2725
  store i64 128, ptr %t2727
  %r2728 = load i64, ptr %t2560
  store i64 %r2728, ptr %t2729
  store i64 4096, ptr %t2730
  %r2731 = load i64, ptr %t2729
  %r2732 = load i64, ptr %t2730
  %r2733 = call i64 @rt_wquotient(i64 %r2731, i64 %r2732, i64 7)
  store i64 %r2733, ptr %t2734
  store i64 64, ptr %t2735
  %r2736 = load i64, ptr %t2734
  %r2737 = load i64, ptr %t2735
  %r2738 = call i64 @rt_wremainder(i64 %r2736, i64 %r2737, i64 7)
  store i64 %r2738, ptr %t2739
  %r2740 = load i64, ptr %t2727
  %r2741 = load i64, ptr %t2739
  %r2742 = call i64 @rt_wadd(i64 %r2740, i64 %r2741, i64 7)
  store i64 %r2742, ptr %t2743
  %r2744 = load i64, ptr %t2743
  %r2745 = call i64 @rt_str_push_byte(i64 %r2726,i64 %r2744)
  store i64 %r2745, ptr %t2746
  %r2747 = load i64, ptr %t2559
  store i64 %r2747, ptr %t2748
  %r2749 = load i64, ptr %t2748
  store i64 128, ptr %t2750
  %r2751 = load i64, ptr %t2560
  store i64 %r2751, ptr %t2752
  store i64 64, ptr %t2753
  %r2754 = load i64, ptr %t2752
  %r2755 = load i64, ptr %t2753
  %r2756 = call i64 @rt_wquotient(i64 %r2754, i64 %r2755, i64 7)
  store i64 %r2756, ptr %t2757
  store i64 64, ptr %t2758
  %r2759 = load i64, ptr %t2757
  %r2760 = load i64, ptr %t2758
  %r2761 = call i64 @rt_wremainder(i64 %r2759, i64 %r2760, i64 7)
  store i64 %r2761, ptr %t2762
  %r2763 = load i64, ptr %t2750
  %r2764 = load i64, ptr %t2762
  %r2765 = call i64 @rt_wadd(i64 %r2763, i64 %r2764, i64 7)
  store i64 %r2765, ptr %t2766
  %r2767 = load i64, ptr %t2766
  %r2768 = call i64 @rt_str_push_byte(i64 %r2749,i64 %r2767)
  store i64 %r2768, ptr %t2769
  %r2770 = load i64, ptr %t2559
  store i64 %r2770, ptr %t2771
  %r2772 = load i64, ptr %t2771
  store i64 128, ptr %t2773
  %r2774 = load i64, ptr %t2560
  store i64 %r2774, ptr %t2775
  store i64 64, ptr %t2776
  %r2777 = load i64, ptr %t2775
  %r2778 = load i64, ptr %t2776
  %r2779 = call i64 @rt_wremainder(i64 %r2777, i64 %r2778, i64 7)
  store i64 %r2779, ptr %t2780
  %r2781 = load i64, ptr %t2773
  %r2782 = load i64, ptr %t2780
  %r2783 = call i64 @rt_wadd(i64 %r2781, i64 %r2782, i64 7)
  store i64 %r2783, ptr %t2784
  %r2785 = load i64, ptr %t2784
  %r2786 = call i64 @rt_str_push_byte(i64 %r2772,i64 %r2785)
  store i64 %r2786, ptr %t2787
  store i64 0, ptr %t2643
  br label %L2646
L2646:
  %r2788 = load i64, ptr %t2643
  store i64 %r2788, ptr %t2593
  br label %L2596
L2596:
  %r2789 = load i64, ptr %t2593
  store i64 %r2789, ptr %t2571
  br label %L2574
L2574:
  store i64 0, ptr %t2790
  %r2791 = load i64, ptr %t2790
  ret i64 %r2791
}
define i64 @rt_str_len(i64 %a86) {
entry:
  %t2792 = alloca i64
  %t2794 = alloca i64
  %t2797 = alloca i64
  %t2800 = alloca i64
  store i64 %a86, ptr %t2792
  %r2793 = load i64, ptr %t2792
  store i64 %r2793, ptr %t2794
  %r2795 = load i64, ptr %t2794
  %r2796 = call i64 @rt_sv_obj(i64 %r2795)
  store i64 %r2796, ptr %t2797
  %r2798 = load i64, ptr %t2797
  %r2799 = call i64 @rt_peek(i64 %r2798)
  store i64 %r2799, ptr %t2800
  %r2801 = load i64, ptr %t2800
  ret i64 %r2801
}
define i64 @rt_str_cstr(i64 %a87) {
entry:
  %t2802 = alloca i64
  %t2804 = alloca i64
  %t2807 = alloca i64
  %t2809 = alloca i64
  %t2811 = alloca i64
  %t2814 = alloca i64
  %t2817 = alloca i64
  %t2818 = alloca i64
  %t2822 = alloca i64
  %t2825 = alloca i64
  %t2827 = alloca i64
  %t2829 = alloca i64
  %t2832 = alloca i64
  %t2835 = alloca i64
  %t2837 = alloca i64
  %t2840 = alloca i64
  %t2844 = alloca i64
  %t2846 = alloca i64
  %t2849 = alloca i64
  %t2851 = alloca i64
  %t2853 = alloca i64
  %t2856 = alloca i64
  %t2859 = alloca i64
  store i64 %a87, ptr %t2802
  %r2803 = load i64, ptr %t2802
  store i64 %r2803, ptr %t2804
  %r2805 = load i64, ptr %t2804
  %r2806 = call i64 @rt_sv_obj(i64 %r2805)
  store i64 %r2806, ptr %t2807
  %r2808 = load i64, ptr %t2807
  store i64 %r2808, ptr %t2809
  %r2810 = load i64, ptr %t2809
  store i64 %r2810, ptr %t2811
  %r2812 = load i64, ptr %t2811
  %r2813 = load i64, ptr %t2809
  store i64 %r2813, ptr %t2814
  %r2815 = load i64, ptr %t2814
  %r2816 = call i64 @rt_peek(i64 %r2815)
  store i64 %r2816, ptr %t2817
  store i64 1, ptr %t2818
  %r2819 = load i64, ptr %t2817
  %r2820 = load i64, ptr %t2818
  %r2821 = call i64 @rt_wadd(i64 %r2819, i64 %r2820, i64 7)
  store i64 %r2821, ptr %t2822
  %r2823 = load i64, ptr %t2822
  %r2824 = call i64 @rt_s_reserve(i64 %r2812,i64 %r2823)
  store i64 %r2824, ptr %t2825
  %r2826 = load i64, ptr %t2809
  store i64 %r2826, ptr %t2827
  %r2828 = load i64, ptr %t2827
  store i64 2, ptr %t2829
  %r2830 = load i64, ptr %t2829
  %r2831 = call i64 @rt_at(i64 %r2828,i64 %r2830)
  store i64 %r2831, ptr %t2832
  %r2833 = load i64, ptr %t2832
  %r2834 = call i64 @rt_peek(i64 %r2833)
  store i64 %r2834, ptr %t2835
  %r2836 = load i64, ptr %t2809
  store i64 %r2836, ptr %t2837
  %r2838 = load i64, ptr %t2837
  %r2839 = call i64 @rt_peek(i64 %r2838)
  store i64 %r2839, ptr %t2840
  %r2841 = load i64, ptr %t2835
  %r2842 = load i64, ptr %t2840
  %r2843 = call i64 @rt_wadd(i64 %r2841, i64 %r2842, i64 7)
  store i64 %r2843, ptr %t2844
  %r2845 = load i64, ptr %t2844
  store i64 0, ptr %t2846
  %r2847 = load i64, ptr %t2846
  %r2848 = call i64 @rt_poke8(i64 %r2845,i64 %r2847)
  store i64 %r2848, ptr %t2849
  %r2850 = load i64, ptr %t2809
  store i64 %r2850, ptr %t2851
  %r2852 = load i64, ptr %t2851
  store i64 2, ptr %t2853
  %r2854 = load i64, ptr %t2853
  %r2855 = call i64 @rt_at(i64 %r2852,i64 %r2854)
  store i64 %r2855, ptr %t2856
  %r2857 = load i64, ptr %t2856
  %r2858 = call i64 @rt_peek(i64 %r2857)
  store i64 %r2858, ptr %t2859
  %r2860 = load i64, ptr %t2859
  ret i64 %r2860
}
define i64 @rt_s_append(i64 %a88,i64 %a89,i64 %a90) {
entry:
  %t2861 = alloca i64
  %t2862 = alloca i64
  %t2863 = alloca i64
  %t2865 = alloca i64
  %t2868 = alloca i64
  %t2870 = alloca i64
  %t2872 = alloca i64
  %t2875 = alloca i64
  %t2877 = alloca i64
  %t2879 = alloca i64
  %t2880 = alloca i64
  %t2885 = alloca i64
  %t2893 = alloca i64
  %t2896 = alloca i64
  %t2898 = alloca i64
  %t2902 = alloca i64
  %t2905 = alloca i64
  %t2907 = alloca i64
  %t2909 = alloca i64
  %t2912 = alloca i64
  %t2915 = alloca i64
  %t2917 = alloca i64
  %t2921 = alloca i64
  %t2924 = alloca i64
  %t2927 = alloca i64
  %t2933 = alloca i64
  %t2888 = alloca i64
  %t2935 = alloca i64
  %t2938 = alloca i64
  %t2940 = alloca i64
  %t2944 = alloca i64
  %t2947 = alloca i64
  store i64 %a88, ptr %t2861
  store i64 %a89, ptr %t2862
  store i64 %a90, ptr %t2863
  %r2864 = load i64, ptr %t2861
  store i64 %r2864, ptr %t2865
  %r2866 = load i64, ptr %t2865
  %r2867 = call i64 @rt_sv_obj(i64 %r2866)
  store i64 %r2867, ptr %t2868
  %r2869 = load i64, ptr %t2868
  store i64 %r2869, ptr %t2870
  %r2871 = load i64, ptr %t2870
  store i64 %r2871, ptr %t2872
  %r2873 = load i64, ptr %t2872
  %r2874 = call i64 @rt_peek(i64 %r2873)
  store i64 %r2874, ptr %t2875
  %r2876 = load i64, ptr %t2875
  store i64 %r2876, ptr %t2877
  %r2878 = load i64, ptr %t2863
  store i64 %r2878, ptr %t2879
  store i64 0, ptr %t2880
  %r2881 = load i64, ptr %t2879
  %r2882 = load i64, ptr %t2880
  %r2883 = icmp sgt i64 %r2881, %r2882
  %r2884 = zext i1 %r2883 to i64
  store i64 %r2884, ptr %t2885
  %r2886 = load i64, ptr %t2885
  %r2887 = icmp ne i64 %r2886, 0
  store i64 zeroinitializer, ptr %t2888
  br i1 %r2887, label %L2889, label %L2891
L2889:
  %r2892 = load i64, ptr %t2870
  store i64 %r2892, ptr %t2893
  %r2894 = load i64, ptr %t2893
  %r2895 = load i64, ptr %t2877
  store i64 %r2895, ptr %t2896
  %r2897 = load i64, ptr %t2863
  store i64 %r2897, ptr %t2898
  %r2899 = load i64, ptr %t2896
  %r2900 = load i64, ptr %t2898
  %r2901 = call i64 @rt_wadd(i64 %r2899, i64 %r2900, i64 7)
  store i64 %r2901, ptr %t2902
  %r2903 = load i64, ptr %t2902
  %r2904 = call i64 @rt_s_reserve(i64 %r2894,i64 %r2903)
  store i64 %r2904, ptr %t2905
  %r2906 = load i64, ptr %t2870
  store i64 %r2906, ptr %t2907
  %r2908 = load i64, ptr %t2907
  store i64 2, ptr %t2909
  %r2910 = load i64, ptr %t2909
  %r2911 = call i64 @rt_at(i64 %r2908,i64 %r2910)
  store i64 %r2911, ptr %t2912
  %r2913 = load i64, ptr %t2912
  %r2914 = call i64 @rt_peek(i64 %r2913)
  store i64 %r2914, ptr %t2915
  %r2916 = load i64, ptr %t2877
  store i64 %r2916, ptr %t2917
  %r2918 = load i64, ptr %t2915
  %r2919 = load i64, ptr %t2917
  %r2920 = call i64 @rt_wadd(i64 %r2918, i64 %r2919, i64 7)
  store i64 %r2920, ptr %t2921
  %r2922 = load i64, ptr %t2921
  %r2923 = load i64, ptr %t2862
  store i64 %r2923, ptr %t2924
  %r2925 = load i64, ptr %t2924
  %r2926 = load i64, ptr %t2863
  store i64 %r2926, ptr %t2927
  %r2928 = load i64, ptr %t2927
  %r2929 = load i64, ptr %t2921
  %r2930 = load i64, ptr %t2924
  %r2931 = load i64, ptr %t2927
  %r2932 = call i64 @memcpy(i64 %r2929, i64 %r2930, i64 %r2931)
  store i64 %r2932, ptr %t2933
  store i64 0, ptr %t2888
  br label %L2891
L2891:
  %r2934 = load i64, ptr %t2870
  store i64 %r2934, ptr %t2935
  %r2936 = load i64, ptr %t2935
  %r2937 = load i64, ptr %t2877
  store i64 %r2937, ptr %t2938
  %r2939 = load i64, ptr %t2863
  store i64 %r2939, ptr %t2940
  %r2941 = load i64, ptr %t2938
  %r2942 = load i64, ptr %t2940
  %r2943 = call i64 @rt_wadd(i64 %r2941, i64 %r2942, i64 7)
  store i64 %r2943, ptr %t2944
  %r2945 = load i64, ptr %t2944
  %r2946 = call i64 @rt_poke(i64 %r2936,i64 %r2945)
  store i64 %r2946, ptr %t2947
  ret i64 0
}
define i64 @rt_str_push_handle(i64 %a91,i64 %a92) {
entry:
  %t2948 = alloca i64
  %t2949 = alloca i64
  %t2951 = alloca i64
  %t2954 = alloca i64
  %t2957 = alloca i64
  %t2959 = alloca i64
  %t2961 = alloca i64
  %t2964 = alloca i64
  %t2966 = alloca i64
  %t2968 = alloca i64
  %t2971 = alloca i64
  %t2973 = alloca i64
  %t2975 = alloca i64
  %t2976 = alloca i64
  %t2981 = alloca i64
  %t2989 = alloca i64
  %t2992 = alloca i64
  %t2994 = alloca i64
  %t2998 = alloca i64
  %t3001 = alloca i64
  %t3003 = alloca i64
  %t3005 = alloca i64
  %t3008 = alloca i64
  %t3011 = alloca i64
  %t3013 = alloca i64
  %t3017 = alloca i64
  %t3020 = alloca i64
  %t3023 = alloca i64
  %t3025 = alloca i64
  %t3028 = alloca i64
  %t3031 = alloca i64
  %t3034 = alloca i64
  %t3040 = alloca i64
  %t2984 = alloca i64
  %t3042 = alloca i64
  %t3045 = alloca i64
  %t3047 = alloca i64
  %t3051 = alloca i64
  %t3054 = alloca i64
  %t3055 = alloca i64
  store i64 %a91, ptr %t2948
  store i64 %a92, ptr %t2949
  %r2950 = load i64, ptr %t2949
  store i64 %r2950, ptr %t2951
  %r2952 = load i64, ptr %t2951
  %r2953 = call i64 @rt_sv_obj(i64 %r2952)
  store i64 %r2953, ptr %t2954
  %r2955 = load i64, ptr %t2954
  %r2956 = call i64 @rt_peek(i64 %r2955)
  store i64 %r2956, ptr %t2957
  %r2958 = load i64, ptr %t2957
  store i64 %r2958, ptr %t2959
  %r2960 = load i64, ptr %t2948
  store i64 %r2960, ptr %t2961
  %r2962 = load i64, ptr %t2961
  %r2963 = call i64 @rt_sv_obj(i64 %r2962)
  store i64 %r2963, ptr %t2964
  %r2965 = load i64, ptr %t2964
  store i64 %r2965, ptr %t2966
  %r2967 = load i64, ptr %t2966
  store i64 %r2967, ptr %t2968
  %r2969 = load i64, ptr %t2968
  %r2970 = call i64 @rt_peek(i64 %r2969)
  store i64 %r2970, ptr %t2971
  %r2972 = load i64, ptr %t2971
  store i64 %r2972, ptr %t2973
  %r2974 = load i64, ptr %t2959
  store i64 %r2974, ptr %t2975
  store i64 0, ptr %t2976
  %r2977 = load i64, ptr %t2975
  %r2978 = load i64, ptr %t2976
  %r2979 = icmp sgt i64 %r2977, %r2978
  %r2980 = zext i1 %r2979 to i64
  store i64 %r2980, ptr %t2981
  %r2982 = load i64, ptr %t2981
  %r2983 = icmp ne i64 %r2982, 0
  store i64 zeroinitializer, ptr %t2984
  br i1 %r2983, label %L2985, label %L2987
L2985:
  %r2988 = load i64, ptr %t2966
  store i64 %r2988, ptr %t2989
  %r2990 = load i64, ptr %t2989
  %r2991 = load i64, ptr %t2973
  store i64 %r2991, ptr %t2992
  %r2993 = load i64, ptr %t2959
  store i64 %r2993, ptr %t2994
  %r2995 = load i64, ptr %t2992
  %r2996 = load i64, ptr %t2994
  %r2997 = call i64 @rt_wadd(i64 %r2995, i64 %r2996, i64 7)
  store i64 %r2997, ptr %t2998
  %r2999 = load i64, ptr %t2998
  %r3000 = call i64 @rt_s_reserve(i64 %r2990,i64 %r2999)
  store i64 %r3000, ptr %t3001
  %r3002 = load i64, ptr %t2966
  store i64 %r3002, ptr %t3003
  %r3004 = load i64, ptr %t3003
  store i64 2, ptr %t3005
  %r3006 = load i64, ptr %t3005
  %r3007 = call i64 @rt_at(i64 %r3004,i64 %r3006)
  store i64 %r3007, ptr %t3008
  %r3009 = load i64, ptr %t3008
  %r3010 = call i64 @rt_peek(i64 %r3009)
  store i64 %r3010, ptr %t3011
  %r3012 = load i64, ptr %t2973
  store i64 %r3012, ptr %t3013
  %r3014 = load i64, ptr %t3011
  %r3015 = load i64, ptr %t3013
  %r3016 = call i64 @rt_wadd(i64 %r3014, i64 %r3015, i64 7)
  store i64 %r3016, ptr %t3017
  %r3018 = load i64, ptr %t3017
  %r3019 = load i64, ptr %t2949
  store i64 %r3019, ptr %t3020
  %r3021 = load i64, ptr %t3020
  %r3022 = call i64 @rt_sv_obj(i64 %r3021)
  store i64 %r3022, ptr %t3023
  %r3024 = load i64, ptr %t3023
  store i64 2, ptr %t3025
  %r3026 = load i64, ptr %t3025
  %r3027 = call i64 @rt_at(i64 %r3024,i64 %r3026)
  store i64 %r3027, ptr %t3028
  %r3029 = load i64, ptr %t3028
  %r3030 = call i64 @rt_peek(i64 %r3029)
  store i64 %r3030, ptr %t3031
  %r3032 = load i64, ptr %t3031
  %r3033 = load i64, ptr %t2959
  store i64 %r3033, ptr %t3034
  %r3035 = load i64, ptr %t3034
  %r3036 = load i64, ptr %t3017
  %r3037 = load i64, ptr %t3031
  %r3038 = load i64, ptr %t3034
  %r3039 = call i64 @memcpy(i64 %r3036, i64 %r3037, i64 %r3038)
  store i64 %r3039, ptr %t3040
  store i64 0, ptr %t2984
  br label %L2987
L2987:
  %r3041 = load i64, ptr %t2966
  store i64 %r3041, ptr %t3042
  %r3043 = load i64, ptr %t3042
  %r3044 = load i64, ptr %t2973
  store i64 %r3044, ptr %t3045
  %r3046 = load i64, ptr %t2959
  store i64 %r3046, ptr %t3047
  %r3048 = load i64, ptr %t3045
  %r3049 = load i64, ptr %t3047
  %r3050 = call i64 @rt_wadd(i64 %r3048, i64 %r3049, i64 7)
  store i64 %r3050, ptr %t3051
  %r3052 = load i64, ptr %t3051
  %r3053 = call i64 @rt_poke(i64 %r3043,i64 %r3052)
  store i64 %r3053, ptr %t3054
  store i64 0, ptr %t3055
  %r3056 = load i64, ptr %t3055
  ret i64 %r3056
}
define i64 @rt_str_push_cstr(i64 %a93,i64 %a94) {
entry:
  %t3057 = alloca i64
  %t3058 = alloca i64
  %t3059 = alloca i64
  %t3061 = alloca i64
  %t3066 = alloca i64
  %t3068 = alloca i64
  %t3072 = alloca i64
  %t3075 = alloca i64
  %t3076 = alloca i64
  %t3081 = alloca i64
  %t3084 = alloca i64
  %t3088 = alloca i64
  %t3091 = alloca i64
  %t3094 = alloca i64
  %t3097 = alloca i64
  %t3100 = alloca i64
  %t3101 = alloca i64
  store i64 %a93, ptr %t3057
  store i64 %a94, ptr %t3058
  store i64 0, ptr %t3059
  %r3060 = load i64, ptr %t3059
  store i64 %r3060, ptr %t3061
  br label %L3062
L3062:
  %r3065 = load i64, ptr %t3058
  store i64 %r3065, ptr %t3066
  %r3067 = load i64, ptr %t3061
  store i64 %r3067, ptr %t3068
  %r3069 = load i64, ptr %t3066
  %r3070 = load i64, ptr %t3068
  %r3071 = call i64 @rt_wadd(i64 %r3069, i64 %r3070, i64 7)
  store i64 %r3071, ptr %t3072
  %r3073 = load i64, ptr %t3072
  %r3074 = call i64 @rt_peek8(i64 %r3073)
  store i64 %r3074, ptr %t3075
  store i64 0, ptr %t3076
  %r3077 = load i64, ptr %t3075
  %r3078 = load i64, ptr %t3076
  %r3079 = icmp ne i64 %r3077, %r3078
  %r3080 = zext i1 %r3079 to i64
  store i64 %r3080, ptr %t3081
  %r3082 = load i64, ptr %t3081
  %r3083 = icmp ne i64 %r3082, 0
  br i1 %r3083, label %L3063, label %L3064
L3063:
  store i64 1, ptr %t3084
  %r3085 = load i64, ptr %t3061
  %r3086 = load i64, ptr %t3084
  %r3087 = call i64 @rt_wadd(i64 %r3085, i64 %r3086, i64 7)
  store i64 %r3087, ptr %t3088
  %r3089 = load i64, ptr %t3088
  store i64 %r3089, ptr %t3061
  br label %L3062
L3064:
  %r3090 = load i64, ptr %t3057
  store i64 %r3090, ptr %t3091
  %r3092 = load i64, ptr %t3091
  %r3093 = load i64, ptr %t3058
  store i64 %r3093, ptr %t3094
  %r3095 = load i64, ptr %t3094
  %r3096 = load i64, ptr %t3061
  store i64 %r3096, ptr %t3097
  %r3098 = load i64, ptr %t3097
  %r3099 = call i64 @rt_s_append(i64 %r3092,i64 %r3095,i64 %r3098)
  store i64 %r3099, ptr %t3100
  store i64 0, ptr %t3101
  %r3102 = load i64, ptr %t3101
  ret i64 %r3102
}
define i64 @rt_push_digits(i64 %a95,i64 %a96) {
entry:
  %t3103 = alloca i64
  %t3104 = alloca i64
  %t3106 = alloca i64
  %t3107 = alloca i64
  %t3112 = alloca i64
  %t3120 = alloca i64
  %t3123 = alloca i64
  %t3124 = alloca i64
  %t3128 = alloca i64
  %t3131 = alloca i64
  %t3115 = alloca i64
  %t3133 = alloca i64
  %t3135 = alloca i64
  %t3137 = alloca i64
  %t3138 = alloca i64
  %t3142 = alloca i64
  %t3146 = alloca i64
  %t3149 = alloca i64
  store i64 %a95, ptr %t3103
  store i64 %a96, ptr %t3104
  %r3105 = load i64, ptr %t3104
  store i64 %r3105, ptr %t3106
  store i64 10, ptr %t3107
  %r3108 = load i64, ptr %t3106
  %r3109 = load i64, ptr %t3107
  %r3110 = icmp sge i64 %r3108, %r3109
  %r3111 = zext i1 %r3110 to i64
  store i64 %r3111, ptr %t3112
  %r3113 = load i64, ptr %t3112
  %r3114 = icmp ne i64 %r3113, 0
  store i64 zeroinitializer, ptr %t3115
  br i1 %r3114, label %L3116, label %L3118
L3116:
  %r3119 = load i64, ptr %t3103
  store i64 %r3119, ptr %t3120
  %r3121 = load i64, ptr %t3120
  %r3122 = load i64, ptr %t3104
  store i64 %r3122, ptr %t3123
  store i64 10, ptr %t3124
  %r3125 = load i64, ptr %t3123
  %r3126 = load i64, ptr %t3124
  %r3127 = call i64 @rt_wquotient(i64 %r3125, i64 %r3126, i64 7)
  store i64 %r3127, ptr %t3128
  %r3129 = load i64, ptr %t3128
  %r3130 = call i64 @rt_push_digits(i64 %r3121,i64 %r3129)
  store i64 %r3130, ptr %t3131
  store i64 0, ptr %t3115
  br label %L3118
L3118:
  %r3132 = load i64, ptr %t3103
  store i64 %r3132, ptr %t3133
  %r3134 = load i64, ptr %t3133
  store i64 48, ptr %t3135
  %r3136 = load i64, ptr %t3104
  store i64 %r3136, ptr %t3137
  store i64 10, ptr %t3138
  %r3139 = load i64, ptr %t3137
  %r3140 = load i64, ptr %t3138
  %r3141 = call i64 @rt_wremainder(i64 %r3139, i64 %r3140, i64 7)
  store i64 %r3141, ptr %t3142
  %r3143 = load i64, ptr %t3135
  %r3144 = load i64, ptr %t3142
  %r3145 = call i64 @rt_wadd(i64 %r3143, i64 %r3144, i64 7)
  store i64 %r3145, ptr %t3146
  %r3147 = load i64, ptr %t3146
  %r3148 = call i64 @rt_str_push_byte(i64 %r3134,i64 %r3147)
  store i64 %r3148, ptr %t3149
  ret i64 0
}
define i64 @rt_push_digits_neg(i64 %a97,i64 %a98) {
entry:
  %t3150 = alloca i64
  %t3151 = alloca i64
  %t3153 = alloca i64
  %t3154 = alloca i64
  %t3159 = alloca i64
  %t3167 = alloca i64
  %t3170 = alloca i64
  %t3171 = alloca i64
  %t3175 = alloca i64
  %t3178 = alloca i64
  %t3162 = alloca i64
  %t3180 = alloca i64
  %t3182 = alloca i64
  %t3184 = alloca i64
  %t3185 = alloca i64
  %t3189 = alloca i64
  %t3193 = alloca i64
  %t3196 = alloca i64
  store i64 %a97, ptr %t3150
  store i64 %a98, ptr %t3151
  %r3152 = load i64, ptr %t3151
  store i64 %r3152, ptr %t3153
  store i64 -10, ptr %t3154
  %r3155 = load i64, ptr %t3153
  %r3156 = load i64, ptr %t3154
  %r3157 = icmp sle i64 %r3155, %r3156
  %r3158 = zext i1 %r3157 to i64
  store i64 %r3158, ptr %t3159
  %r3160 = load i64, ptr %t3159
  %r3161 = icmp ne i64 %r3160, 0
  store i64 zeroinitializer, ptr %t3162
  br i1 %r3161, label %L3163, label %L3165
L3163:
  %r3166 = load i64, ptr %t3150
  store i64 %r3166, ptr %t3167
  %r3168 = load i64, ptr %t3167
  %r3169 = load i64, ptr %t3151
  store i64 %r3169, ptr %t3170
  store i64 10, ptr %t3171
  %r3172 = load i64, ptr %t3170
  %r3173 = load i64, ptr %t3171
  %r3174 = call i64 @rt_wquotient(i64 %r3172, i64 %r3173, i64 7)
  store i64 %r3174, ptr %t3175
  %r3176 = load i64, ptr %t3175
  %r3177 = call i64 @rt_push_digits_neg(i64 %r3168,i64 %r3176)
  store i64 %r3177, ptr %t3178
  store i64 0, ptr %t3162
  br label %L3165
L3165:
  %r3179 = load i64, ptr %t3150
  store i64 %r3179, ptr %t3180
  %r3181 = load i64, ptr %t3180
  store i64 48, ptr %t3182
  %r3183 = load i64, ptr %t3151
  store i64 %r3183, ptr %t3184
  store i64 10, ptr %t3185
  %r3186 = load i64, ptr %t3184
  %r3187 = load i64, ptr %t3185
  %r3188 = call i64 @rt_wremainder(i64 %r3186, i64 %r3187, i64 7)
  store i64 %r3188, ptr %t3189
  %r3190 = load i64, ptr %t3182
  %r3191 = load i64, ptr %t3189
  %r3192 = call i64 @rt_wsub(i64 %r3190, i64 %r3191, i64 7)
  store i64 %r3192, ptr %t3193
  %r3194 = load i64, ptr %t3193
  %r3195 = call i64 @rt_str_push_byte(i64 %r3181,i64 %r3194)
  store i64 %r3195, ptr %t3196
  ret i64 0
}
define i64 @rt_push_digits_unsigned(i64 %a99,i64 %a100) {
entry:
  %t3197 = alloca i64
  %t3198 = alloca i64
  %t3200 = alloca i64
  %t3201 = alloca i64
  %t3206 = alloca i64
  %t3214 = alloca i64
  %t3217 = alloca i64
  %t3220 = alloca i64
  %t3209 = alloca i64
  %t3223 = alloca i64
  %t3227 = alloca i64
  %t3229 = alloca i64
  %t3231 = alloca i64
  %t3235 = alloca i64
  %t3237 = alloca i64
  %t3239 = alloca i64
  %t3242 = alloca i64
  %t3245 = alloca i64
  %t3247 = alloca i64
  %t3249 = alloca i64
  %t3251 = alloca i64
  %t3255 = alloca i64
  %t3258 = alloca i64
  store i64 %a99, ptr %t3197
  store i64 %a100, ptr %t3198
  %r3199 = load i64, ptr %t3198
  store i64 %r3199, ptr %t3200
  store i64 0, ptr %t3201
  %r3202 = load i64, ptr %t3200
  %r3203 = load i64, ptr %t3201
  %r3204 = icmp sge i64 %r3202, %r3203
  %r3205 = zext i1 %r3204 to i64
  store i64 %r3205, ptr %t3206
  %r3207 = load i64, ptr %t3206
  %r3208 = icmp ne i64 %r3207, 0
  store i64 zeroinitializer, ptr %t3209
  br i1 %r3208, label %L3210, label %L3212
L3210:
  %r3213 = load i64, ptr %t3197
  store i64 %r3213, ptr %t3214
  %r3215 = load i64, ptr %t3214
  %r3216 = load i64, ptr %t3198
  store i64 %r3216, ptr %t3217
  %r3218 = load i64, ptr %t3217
  %r3219 = call i64 @rt_push_digits(i64 %r3215,i64 %r3218)
  store i64 %r3219, ptr %t3220
  ret i64 0
L3221:
  store i64 0, ptr %t3209
  br label %L3212
L3212:
  %r3222 = load i64, ptr %t3198
  store i64 %r3222, ptr %t3223
  %r3224 = load i64, ptr %t3223
  %r3225 = load i64, ptr %t3223
  %r3226 = call i64 @tr_udiv10(i64 %r3225)
  store i64 %r3226, ptr %t3227
  %r3228 = load i64, ptr %t3227
  store i64 %r3228, ptr %t3229
  %r3230 = load i64, ptr %t3198
  store i64 %r3230, ptr %t3231
  %r3232 = load i64, ptr %t3231
  %r3233 = load i64, ptr %t3231
  %r3234 = call i64 @tr_urem10(i64 %r3233)
  store i64 %r3234, ptr %t3235
  %r3236 = load i64, ptr %t3235
  store i64 %r3236, ptr %t3237
  %r3238 = load i64, ptr %t3197
  store i64 %r3238, ptr %t3239
  %r3240 = load i64, ptr %t3239
  %r3241 = load i64, ptr %t3229
  store i64 %r3241, ptr %t3242
  %r3243 = load i64, ptr %t3242
  %r3244 = call i64 @rt_push_digits(i64 %r3240,i64 %r3243)
  store i64 %r3244, ptr %t3245
  %r3246 = load i64, ptr %t3197
  store i64 %r3246, ptr %t3247
  %r3248 = load i64, ptr %t3247
  store i64 48, ptr %t3249
  %r3250 = load i64, ptr %t3237
  store i64 %r3250, ptr %t3251
  %r3252 = load i64, ptr %t3249
  %r3253 = load i64, ptr %t3251
  %r3254 = call i64 @rt_wadd(i64 %r3252, i64 %r3253, i64 7)
  store i64 %r3254, ptr %t3255
  %r3256 = load i64, ptr %t3255
  %r3257 = call i64 @rt_str_push_byte(i64 %r3248,i64 %r3256)
  store i64 %r3257, ptr %t3258
  ret i64 0
}
define i64 @rt_push_float(i64 %a101,i64 %a102,i64 %a103) {
entry:
  %t3259 = alloca i64
  %t3260 = alloca i64
  %t3261 = alloca i64
  %t3263 = alloca i64
  %t3265 = alloca i64
  %t3267 = alloca i64
  %t3268 = alloca i64
  %t3273 = alloca i64
  %t3281 = alloca i64
  %t3285 = alloca i64
  %t3276 = alloca i64
  %t3288 = alloca i64
  %t3292 = alloca i64
  %t3294 = alloca i64
  %t3296 = alloca i64
  %t3297 = alloca i64
  %t3302 = alloca i64
  %t3310 = alloca i64
  %t3312 = alloca i64
  %t3315 = alloca i64
  %t3317 = alloca i64
  %t3319 = alloca i64
  %t3322 = alloca i64
  %t3324 = alloca i64
  %t3326 = alloca i64
  %t3329 = alloca i64
  %t3305 = alloca i64
  %t3332 = alloca i64
  %t3333 = alloca i64
  %t3338 = alloca i64
  %t3346 = alloca i64
  %t3348 = alloca i64
  %t3351 = alloca i64
  %t3341 = alloca i64
  %t3353 = alloca i64
  %t3354 = alloca i64
  %t3359 = alloca i64
  %t3367 = alloca i64
  %t3369 = alloca i64
  %t3372 = alloca i64
  %t3374 = alloca i64
  %t3376 = alloca i64
  %t3379 = alloca i64
  %t3381 = alloca i64
  %t3383 = alloca i64
  %t3386 = alloca i64
  %t3362 = alloca i64
  %t3388 = alloca i64
  %t3390 = alloca i64
  %t3393 = alloca i64
  %t3395 = alloca i64
  %t3396 = alloca i64
  %t3398 = alloca i64
  %t3399 = alloca i64
  %t3401 = alloca i64
  %t3406 = alloca i64
  %t3410 = alloca i64
  %t3412 = alloca i64
  %t3415 = alloca i64
  %t3418 = alloca i64
  %t3425 = alloca i64
  %t3427 = alloca i64
  %t3431 = alloca i64
  %t3433 = alloca i64
  %t3435 = alloca i64
  %t3438 = alloca i64
  %t3441 = alloca i64
  %t3447 = alloca i64
  %t3449 = alloca i64
  %t3451 = alloca i64
  %t3452 = alloca i64
  %t3457 = alloca i64
  %t3459 = alloca i64
  %t3465 = alloca i64
  %t3466 = alloca i64
  %t3471 = alloca i64
  %t3479 = alloca i64
  %t3481 = alloca i64
  %t3485 = alloca i64
  %t3475 = alloca i64
  %t3488 = alloca i64
  %t3491 = alloca i64
  %t3494 = alloca i64
  %t3496 = alloca i64
  store i64 %a101, ptr %t3259
  store i64 %a102, ptr %t3260
  store i64 %a103, ptr %t3261
  %r3262 = load i64, ptr %t3260
  store i64 %r3262, ptr %t3263
  %r3264 = load i64, ptr %t3263
  store i64 %r3264, ptr %t3265
  %r3266 = load i64, ptr %t3261
  store i64 %r3266, ptr %t3267
  store i64 0, ptr %t3268
  %r3269 = load i64, ptr %t3267
  %r3270 = load i64, ptr %t3268
  %r3271 = icmp ne i64 %r3269, %r3270
  %r3272 = zext i1 %r3271 to i64
  store i64 %r3272, ptr %t3273
  %r3274 = load i64, ptr %t3273
  %r3275 = icmp ne i64 %r3274, 0
  store i64 zeroinitializer, ptr %t3276
  br i1 %r3275, label %L3277, label %L3279
L3277:
  %r3280 = load i64, ptr %t3260
  store i64 %r3280, ptr %t3281
  %r3282 = load i64, ptr %t3281
  %r3283 = load i64, ptr %t3281
  %r3284 = call i64 @tr_fwiden(i64 %r3283)
  store i64 %r3284, ptr %t3285
  %r3286 = load i64, ptr %t3285
  store i64 %r3286, ptr %t3265
  store i64 0, ptr %t3276
  br label %L3279
L3279:
  %r3287 = load i64, ptr %t3265
  store i64 %r3287, ptr %t3288
  %r3289 = load i64, ptr %t3288
  %r3290 = load i64, ptr %t3288
  %r3291 = call i64 @tr_fclass(i64 %r3290)
  store i64 %r3291, ptr %t3292
  %r3293 = load i64, ptr %t3292
  store i64 %r3293, ptr %t3294
  %r3295 = load i64, ptr %t3294
  store i64 %r3295, ptr %t3296
  store i64 1, ptr %t3297
  %r3298 = load i64, ptr %t3296
  %r3299 = load i64, ptr %t3297
  %r3300 = icmp eq i64 %r3298, %r3299
  %r3301 = zext i1 %r3300 to i64
  store i64 %r3301, ptr %t3302
  %r3303 = load i64, ptr %t3302
  %r3304 = icmp ne i64 %r3303, 0
  store i64 zeroinitializer, ptr %t3305
  br i1 %r3304, label %L3306, label %L3308
L3306:
  %r3309 = load i64, ptr %t3259
  store i64 %r3309, ptr %t3310
  %r3311 = load i64, ptr %t3310
  store i64 78, ptr %t3312
  %r3313 = load i64, ptr %t3312
  %r3314 = call i64 @rt_str_push_byte(i64 %r3311,i64 %r3313)
  store i64 %r3314, ptr %t3315
  %r3316 = load i64, ptr %t3259
  store i64 %r3316, ptr %t3317
  %r3318 = load i64, ptr %t3317
  store i64 97, ptr %t3319
  %r3320 = load i64, ptr %t3319
  %r3321 = call i64 @rt_str_push_byte(i64 %r3318,i64 %r3320)
  store i64 %r3321, ptr %t3322
  %r3323 = load i64, ptr %t3259
  store i64 %r3323, ptr %t3324
  %r3325 = load i64, ptr %t3324
  store i64 78, ptr %t3326
  %r3327 = load i64, ptr %t3326
  %r3328 = call i64 @rt_str_push_byte(i64 %r3325,i64 %r3327)
  store i64 %r3328, ptr %t3329
  ret i64 0
L3330:
  store i64 0, ptr %t3305
  br label %L3308
L3308:
  %r3331 = load i64, ptr %t3294
  store i64 %r3331, ptr %t3332
  store i64 3, ptr %t3333
  %r3334 = load i64, ptr %t3332
  %r3335 = load i64, ptr %t3333
  %r3336 = icmp eq i64 %r3334, %r3335
  %r3337 = zext i1 %r3336 to i64
  store i64 %r3337, ptr %t3338
  %r3339 = load i64, ptr %t3338
  %r3340 = icmp ne i64 %r3339, 0
  store i64 zeroinitializer, ptr %t3341
  br i1 %r3340, label %L3342, label %L3344
L3342:
  %r3345 = load i64, ptr %t3259
  store i64 %r3345, ptr %t3346
  %r3347 = load i64, ptr %t3346
  store i64 45, ptr %t3348
  %r3349 = load i64, ptr %t3348
  %r3350 = call i64 @rt_str_push_byte(i64 %r3347,i64 %r3349)
  store i64 %r3350, ptr %t3351
  store i64 0, ptr %t3341
  br label %L3344
L3344:
  %r3352 = load i64, ptr %t3294
  store i64 %r3352, ptr %t3353
  store i64 2, ptr %t3354
  %r3355 = load i64, ptr %t3353
  %r3356 = load i64, ptr %t3354
  %r3357 = icmp sge i64 %r3355, %r3356
  %r3358 = zext i1 %r3357 to i64
  store i64 %r3358, ptr %t3359
  %r3360 = load i64, ptr %t3359
  %r3361 = icmp ne i64 %r3360, 0
  store i64 zeroinitializer, ptr %t3362
  br i1 %r3361, label %L3363, label %L3365
L3363:
  %r3366 = load i64, ptr %t3259
  store i64 %r3366, ptr %t3367
  %r3368 = load i64, ptr %t3367
  store i64 105, ptr %t3369
  %r3370 = load i64, ptr %t3369
  %r3371 = call i64 @rt_str_push_byte(i64 %r3368,i64 %r3370)
  store i64 %r3371, ptr %t3372
  %r3373 = load i64, ptr %t3259
  store i64 %r3373, ptr %t3374
  %r3375 = load i64, ptr %t3374
  store i64 110, ptr %t3376
  %r3377 = load i64, ptr %t3376
  %r3378 = call i64 @rt_str_push_byte(i64 %r3375,i64 %r3377)
  store i64 %r3378, ptr %t3379
  %r3380 = load i64, ptr %t3259
  store i64 %r3380, ptr %t3381
  %r3382 = load i64, ptr %t3381
  store i64 102, ptr %t3383
  %r3384 = load i64, ptr %t3383
  %r3385 = call i64 @rt_str_push_byte(i64 %r3382,i64 %r3384)
  store i64 %r3385, ptr %t3386
  ret i64 0
L3387:
  store i64 0, ptr %t3362
  br label %L3365
L3365:
  store i64 0, ptr %t3388
  %r3389 = load i64, ptr %t3388
  store i64 48, ptr %t3390
  %r3391 = load i64, ptr %t3390
  %r3392 = call i64 @rt_resize(i64 %r3389,i64 %r3391)
  store i64 %r3392, ptr %t3393
  %r3394 = load i64, ptr %t3393
  store i64 %r3394, ptr %t3395
  store i64 1, ptr %t3396
  %r3397 = load i64, ptr %t3396
  store i64 %r3397, ptr %t3398
  store i64 1, ptr %t3399
  %r3400 = load i64, ptr %t3399
  store i64 %r3400, ptr %t3401
  br label %L3402
L3402:
  %r3405 = load i64, ptr %t3401
  store i64 %r3405, ptr %t3406
  %r3407 = load i64, ptr %t3406
  %r3408 = icmp ne i64 %r3407, 0
  br i1 %r3408, label %L3403, label %L3404
L3403:
  %r3409 = load i64, ptr %t3395
  store i64 %r3409, ptr %t3410
  %r3411 = load i64, ptr %t3410
  store i64 48, ptr %t3412
  %r3413 = load i64, ptr %t3412
  %r3414 = load i64, ptr %t3398
  store i64 %r3414, ptr %t3415
  %r3416 = load i64, ptr %t3415
  %r3417 = load i64, ptr %t3265
  store i64 %r3417, ptr %t3418
  %r3419 = load i64, ptr %t3418
  %r3420 = load i64, ptr %t3410
  %r3421 = load i64, ptr %t3412
  %r3422 = load i64, ptr %t3415
  %r3423 = load i64, ptr %t3418
  %r3424 = call i64 @tr_fmt_g(i64 %r3420, i64 %r3421, i64 %r3422, i64 %r3423)
  store i64 %r3424, ptr %t3425
  %r3426 = load i64, ptr %t3395
  store i64 %r3426, ptr %t3427
  %r3428 = load i64, ptr %t3427
  %r3429 = load i64, ptr %t3427
  %r3430 = call i64 @tr_strtod(i64 %r3429)
  store i64 %r3430, ptr %t3431
  %r3432 = load i64, ptr %t3431
  store i64 %r3432, ptr %t3433
  %r3434 = load i64, ptr %t3433
  store i64 %r3434, ptr %t3435
  %r3436 = load i64, ptr %t3435
  %r3437 = load i64, ptr %t3265
  store i64 %r3437, ptr %t3438
  %r3439 = load i64, ptr %t3438
  %r3440 = load i64, ptr %t3261
  store i64 %r3440, ptr %t3441
  %r3442 = load i64, ptr %t3441
  %r3443 = load i64, ptr %t3435
  %r3444 = load i64, ptr %t3438
  %r3445 = load i64, ptr %t3441
  %r3446 = call i64 @tr_fsame(i64 %r3443, i64 %r3444, i64 %r3445)
  store i64 %r3446, ptr %t3447
  %r3448 = load i64, ptr %t3447
  store i64 %r3448, ptr %t3449
  %r3450 = load i64, ptr %t3449
  store i64 %r3450, ptr %t3451
  store i64 0, ptr %t3452
  %r3453 = load i64, ptr %t3451
  %r3454 = load i64, ptr %t3452
  %r3455 = icmp ne i64 %r3453, %r3454
  %r3456 = zext i1 %r3455 to i64
  store i64 %r3456, ptr %t3457
  %r3458 = load i64, ptr %t3457
  store i64 %r3458, ptr %t3459
  %r3460 = load i64, ptr %t3459
  %r3461 = icmp ne i64 %r3460, 0
  br i1 %r3461, label %L3463, label %L3462
L3462:
  %r3464 = load i64, ptr %t3398
  store i64 %r3464, ptr %t3465
  store i64 17, ptr %t3466
  %r3467 = load i64, ptr %t3465
  %r3468 = load i64, ptr %t3466
  %r3469 = icmp sge i64 %r3467, %r3468
  %r3470 = zext i1 %r3469 to i64
  store i64 %r3470, ptr %t3471
  %r3472 = load i64, ptr %t3471
  store i64 %r3472, ptr %t3459
  br label %L3463
L3463:
  %r3473 = load i64, ptr %t3459
  %r3474 = icmp ne i64 %r3473, 0
  store i64 zeroinitializer, ptr %t3475
  br i1 %r3474, label %L3476, label %L3477
L3476:
  store i64 0, ptr %t3479
  %r3480 = load i64, ptr %t3479
  store i64 %r3480, ptr %t3401
  store i64 0, ptr %t3475
  br label %L3478
L3477:
  store i64 1, ptr %t3481
  %r3482 = load i64, ptr %t3398
  %r3483 = load i64, ptr %t3481
  %r3484 = call i64 @rt_wadd(i64 %r3482, i64 %r3483, i64 7)
  store i64 %r3484, ptr %t3485
  %r3486 = load i64, ptr %t3485
  store i64 %r3486, ptr %t3398
  store i64 0, ptr %t3475
  br label %L3478
L3478:
  br label %L3402
L3404:
  %r3487 = load i64, ptr %t3259
  store i64 %r3487, ptr %t3488
  %r3489 = load i64, ptr %t3488
  %r3490 = load i64, ptr %t3395
  store i64 %r3490, ptr %t3491
  %r3492 = load i64, ptr %t3491
  %r3493 = call i64 @rt_str_push_cstr(i64 %r3489,i64 %r3492)
  store i64 %r3493, ptr %t3494
  %r3495 = load i64, ptr %t3395
  store i64 %r3495, ptr %t3496
  %r3497 = load i64, ptr %t3496
  %r3498 = load i64, ptr %t3496
  call void @free(i64 %r3498)
  ret i64 0
}
define i64 @rt_str_push_value(i64 %a104,i64 %a105,i64 %a106) {
entry:
  %t3499 = alloca i64
  %t3500 = alloca i64
  %t3501 = alloca i64
  %t3503 = alloca i64
  %t3504 = alloca i64
  %t3509 = alloca i64
  %t3517 = alloca i64
  %t3520 = alloca i64
  %t3523 = alloca i64
  %t3512 = alloca i64
  %t3527 = alloca i64
  %t3528 = alloca i64
  %t3533 = alloca i64
  %t3541 = alloca i64
  %t3544 = alloca i64
  %t3547 = alloca i64
  %t3536 = alloca i64
  %t3551 = alloca i64
  %t3552 = alloca i64
  %t3557 = alloca i64
  %t3565 = alloca i64
  %t3566 = alloca i64
  %t3571 = alloca i64
  %t3579 = alloca i64
  %t3581 = alloca i64
  %t3584 = alloca i64
  %t3586 = alloca i64
  %t3588 = alloca i64
  %t3591 = alloca i64
  %t3593 = alloca i64
  %t3595 = alloca i64
  %t3598 = alloca i64
  %t3600 = alloca i64
  %t3602 = alloca i64
  %t3605 = alloca i64
  %t3607 = alloca i64
  %t3609 = alloca i64
  %t3612 = alloca i64
  %t3614 = alloca i64
  %t3616 = alloca i64
  %t3619 = alloca i64
  %t3621 = alloca i64
  %t3623 = alloca i64
  %t3626 = alloca i64
  %t3628 = alloca i64
  %t3630 = alloca i64
  %t3633 = alloca i64
  %t3635 = alloca i64
  %t3637 = alloca i64
  %t3640 = alloca i64
  %t3574 = alloca i64
  %t3641 = alloca i64
  %t3560 = alloca i64
  %t3645 = alloca i64
  %t3646 = alloca i64
  %t3651 = alloca i64
  %t3659 = alloca i64
  %t3662 = alloca i64
  %t3665 = alloca i64
  %t3666 = alloca i64
  %t3654 = alloca i64
  %t3670 = alloca i64
  %t3671 = alloca i64
  %t3676 = alloca i64
  %t3684 = alloca i64
  %t3687 = alloca i64
  %t3689 = alloca i64
  %t3692 = alloca i64
  %t3693 = alloca i64
  %t3679 = alloca i64
  %t3697 = alloca i64
  %t3698 = alloca i64
  %t3703 = alloca i64
  %t3711 = alloca i64
  %t3714 = alloca i64
  %t3716 = alloca i64
  %t3719 = alloca i64
  %t3720 = alloca i64
  %t3706 = alloca i64
  %t3724 = alloca i64
  %t3725 = alloca i64
  %t3730 = alloca i64
  %t3738 = alloca i64
  %t3740 = alloca i64
  %t3743 = alloca i64
  %t3745 = alloca i64
  %t3748 = alloca i64
  %t3751 = alloca i64
  %t3752 = alloca i64
  %t3733 = alloca i64
  %t3756 = alloca i64
  %t3759 = alloca i64
  %t3762 = alloca i64
  %t3763 = alloca i64
  store i64 %a104, ptr %t3499
  store i64 %a105, ptr %t3500
  store i64 %a106, ptr %t3501
  %r3502 = load i64, ptr %t3500
  store i64 %r3502, ptr %t3503
  store i64 3, ptr %t3504
  %r3505 = load i64, ptr %t3503
  %r3506 = load i64, ptr %t3504
  %r3507 = icmp eq i64 %r3505, %r3506
  %r3508 = zext i1 %r3507 to i64
  store i64 %r3508, ptr %t3509
  %r3510 = load i64, ptr %t3509
  %r3511 = icmp ne i64 %r3510, 0
  store i64 zeroinitializer, ptr %t3512
  br i1 %r3511, label %L3513, label %L3515
L3513:
  %r3516 = load i64, ptr %t3499
  store i64 %r3516, ptr %t3517
  %r3518 = load i64, ptr %t3517
  %r3519 = load i64, ptr %t3501
  store i64 %r3519, ptr %t3520
  %r3521 = load i64, ptr %t3520
  %r3522 = call i64 @rt_str_push_handle(i64 %r3518,i64 %r3521)
  store i64 %r3522, ptr %t3523
  %r3524 = load i64, ptr %t3523
  ret i64 %r3524
L3525:
  store i64 0, ptr %t3512
  br label %L3515
L3515:
  %r3526 = load i64, ptr %t3500
  store i64 %r3526, ptr %t3527
  store i64 2, ptr %t3528
  %r3529 = load i64, ptr %t3527
  %r3530 = load i64, ptr %t3528
  %r3531 = icmp eq i64 %r3529, %r3530
  %r3532 = zext i1 %r3531 to i64
  store i64 %r3532, ptr %t3533
  %r3534 = load i64, ptr %t3533
  %r3535 = icmp ne i64 %r3534, 0
  store i64 zeroinitializer, ptr %t3536
  br i1 %r3535, label %L3537, label %L3539
L3537:
  %r3540 = load i64, ptr %t3499
  store i64 %r3540, ptr %t3541
  %r3542 = load i64, ptr %t3541
  %r3543 = load i64, ptr %t3501
  store i64 %r3543, ptr %t3544
  %r3545 = load i64, ptr %t3544
  %r3546 = call i64 @rt_str_push_char(i64 %r3542,i64 %r3545)
  store i64 %r3546, ptr %t3547
  %r3548 = load i64, ptr %t3547
  ret i64 %r3548
L3549:
  store i64 0, ptr %t3536
  br label %L3539
L3539:
  %r3550 = load i64, ptr %t3500
  store i64 %r3550, ptr %t3551
  store i64 1, ptr %t3552
  %r3553 = load i64, ptr %t3551
  %r3554 = load i64, ptr %t3552
  %r3555 = icmp eq i64 %r3553, %r3554
  %r3556 = zext i1 %r3555 to i64
  store i64 %r3556, ptr %t3557
  %r3558 = load i64, ptr %t3557
  %r3559 = icmp ne i64 %r3558, 0
  store i64 zeroinitializer, ptr %t3560
  br i1 %r3559, label %L3561, label %L3563
L3561:
  %r3564 = load i64, ptr %t3501
  store i64 %r3564, ptr %t3565
  store i64 0, ptr %t3566
  %r3567 = load i64, ptr %t3565
  %r3568 = load i64, ptr %t3566
  %r3569 = icmp ne i64 %r3567, %r3568
  %r3570 = zext i1 %r3569 to i64
  store i64 %r3570, ptr %t3571
  %r3572 = load i64, ptr %t3571
  %r3573 = icmp ne i64 %r3572, 0
  store i64 zeroinitializer, ptr %t3574
  br i1 %r3573, label %L3575, label %L3576
L3575:
  %r3578 = load i64, ptr %t3499
  store i64 %r3578, ptr %t3579
  %r3580 = load i64, ptr %t3579
  store i64 116, ptr %t3581
  %r3582 = load i64, ptr %t3581
  %r3583 = call i64 @rt_str_push_byte(i64 %r3580,i64 %r3582)
  store i64 %r3583, ptr %t3584
  %r3585 = load i64, ptr %t3499
  store i64 %r3585, ptr %t3586
  %r3587 = load i64, ptr %t3586
  store i64 114, ptr %t3588
  %r3589 = load i64, ptr %t3588
  %r3590 = call i64 @rt_str_push_byte(i64 %r3587,i64 %r3589)
  store i64 %r3590, ptr %t3591
  %r3592 = load i64, ptr %t3499
  store i64 %r3592, ptr %t3593
  %r3594 = load i64, ptr %t3593
  store i64 117, ptr %t3595
  %r3596 = load i64, ptr %t3595
  %r3597 = call i64 @rt_str_push_byte(i64 %r3594,i64 %r3596)
  store i64 %r3597, ptr %t3598
  %r3599 = load i64, ptr %t3499
  store i64 %r3599, ptr %t3600
  %r3601 = load i64, ptr %t3600
  store i64 101, ptr %t3602
  %r3603 = load i64, ptr %t3602
  %r3604 = call i64 @rt_str_push_byte(i64 %r3601,i64 %r3603)
  store i64 %r3604, ptr %t3605
  store i64 0, ptr %t3574
  br label %L3577
L3576:
  %r3606 = load i64, ptr %t3499
  store i64 %r3606, ptr %t3607
  %r3608 = load i64, ptr %t3607
  store i64 102, ptr %t3609
  %r3610 = load i64, ptr %t3609
  %r3611 = call i64 @rt_str_push_byte(i64 %r3608,i64 %r3610)
  store i64 %r3611, ptr %t3612
  %r3613 = load i64, ptr %t3499
  store i64 %r3613, ptr %t3614
  %r3615 = load i64, ptr %t3614
  store i64 97, ptr %t3616
  %r3617 = load i64, ptr %t3616
  %r3618 = call i64 @rt_str_push_byte(i64 %r3615,i64 %r3617)
  store i64 %r3618, ptr %t3619
  %r3620 = load i64, ptr %t3499
  store i64 %r3620, ptr %t3621
  %r3622 = load i64, ptr %t3621
  store i64 108, ptr %t3623
  %r3624 = load i64, ptr %t3623
  %r3625 = call i64 @rt_str_push_byte(i64 %r3622,i64 %r3624)
  store i64 %r3625, ptr %t3626
  %r3627 = load i64, ptr %t3499
  store i64 %r3627, ptr %t3628
  %r3629 = load i64, ptr %t3628
  store i64 115, ptr %t3630
  %r3631 = load i64, ptr %t3630
  %r3632 = call i64 @rt_str_push_byte(i64 %r3629,i64 %r3631)
  store i64 %r3632, ptr %t3633
  %r3634 = load i64, ptr %t3499
  store i64 %r3634, ptr %t3635
  %r3636 = load i64, ptr %t3635
  store i64 101, ptr %t3637
  %r3638 = load i64, ptr %t3637
  %r3639 = call i64 @rt_str_push_byte(i64 %r3636,i64 %r3638)
  store i64 %r3639, ptr %t3640
  store i64 0, ptr %t3574
  br label %L3577
L3577:
  store i64 0, ptr %t3641
  %r3642 = load i64, ptr %t3641
  ret i64 %r3642
L3643:
  store i64 0, ptr %t3560
  br label %L3563
L3563:
  %r3644 = load i64, ptr %t3500
  store i64 %r3644, ptr %t3645
  store i64 111, ptr %t3646
  %r3647 = load i64, ptr %t3645
  %r3648 = load i64, ptr %t3646
  %r3649 = icmp eq i64 %r3647, %r3648
  %r3650 = zext i1 %r3649 to i64
  store i64 %r3650, ptr %t3651
  %r3652 = load i64, ptr %t3651
  %r3653 = icmp ne i64 %r3652, 0
  store i64 zeroinitializer, ptr %t3654
  br i1 %r3653, label %L3655, label %L3657
L3655:
  %r3658 = load i64, ptr %t3499
  store i64 %r3658, ptr %t3659
  %r3660 = load i64, ptr %t3659
  %r3661 = load i64, ptr %t3501
  store i64 %r3661, ptr %t3662
  %r3663 = load i64, ptr %t3662
  %r3664 = call i64 @rt_push_digits_unsigned(i64 %r3660,i64 %r3663)
  store i64 %r3664, ptr %t3665
  store i64 0, ptr %t3666
  %r3667 = load i64, ptr %t3666
  ret i64 %r3667
L3668:
  store i64 0, ptr %t3654
  br label %L3657
L3657:
  %r3669 = load i64, ptr %t3500
  store i64 %r3669, ptr %t3670
  store i64 112, ptr %t3671
  %r3672 = load i64, ptr %t3670
  %r3673 = load i64, ptr %t3671
  %r3674 = icmp eq i64 %r3672, %r3673
  %r3675 = zext i1 %r3674 to i64
  store i64 %r3675, ptr %t3676
  %r3677 = load i64, ptr %t3676
  %r3678 = icmp ne i64 %r3677, 0
  store i64 zeroinitializer, ptr %t3679
  br i1 %r3678, label %L3680, label %L3682
L3680:
  %r3683 = load i64, ptr %t3499
  store i64 %r3683, ptr %t3684
  %r3685 = load i64, ptr %t3684
  %r3686 = load i64, ptr %t3501
  store i64 %r3686, ptr %t3687
  %r3688 = load i64, ptr %t3687
  store i64 1, ptr %t3689
  %r3690 = load i64, ptr %t3689
  %r3691 = call i64 @rt_push_float(i64 %r3685,i64 %r3688,i64 %r3690)
  store i64 %r3691, ptr %t3692
  store i64 0, ptr %t3693
  %r3694 = load i64, ptr %t3693
  ret i64 %r3694
L3695:
  store i64 0, ptr %t3679
  br label %L3682
L3682:
  %r3696 = load i64, ptr %t3500
  store i64 %r3696, ptr %t3697
  store i64 113, ptr %t3698
  %r3699 = load i64, ptr %t3697
  %r3700 = load i64, ptr %t3698
  %r3701 = icmp eq i64 %r3699, %r3700
  %r3702 = zext i1 %r3701 to i64
  store i64 %r3702, ptr %t3703
  %r3704 = load i64, ptr %t3703
  %r3705 = icmp ne i64 %r3704, 0
  store i64 zeroinitializer, ptr %t3706
  br i1 %r3705, label %L3707, label %L3709
L3707:
  %r3710 = load i64, ptr %t3499
  store i64 %r3710, ptr %t3711
  %r3712 = load i64, ptr %t3711
  %r3713 = load i64, ptr %t3501
  store i64 %r3713, ptr %t3714
  %r3715 = load i64, ptr %t3714
  store i64 0, ptr %t3716
  %r3717 = load i64, ptr %t3716
  %r3718 = call i64 @rt_push_float(i64 %r3712,i64 %r3715,i64 %r3717)
  store i64 %r3718, ptr %t3719
  store i64 0, ptr %t3720
  %r3721 = load i64, ptr %t3720
  ret i64 %r3721
L3722:
  store i64 0, ptr %t3706
  br label %L3709
L3709:
  %r3723 = load i64, ptr %t3501
  store i64 %r3723, ptr %t3724
  store i64 0, ptr %t3725
  %r3726 = load i64, ptr %t3724
  %r3727 = load i64, ptr %t3725
  %r3728 = icmp slt i64 %r3726, %r3727
  %r3729 = zext i1 %r3728 to i64
  store i64 %r3729, ptr %t3730
  %r3731 = load i64, ptr %t3730
  %r3732 = icmp ne i64 %r3731, 0
  store i64 zeroinitializer, ptr %t3733
  br i1 %r3732, label %L3734, label %L3736
L3734:
  %r3737 = load i64, ptr %t3499
  store i64 %r3737, ptr %t3738
  %r3739 = load i64, ptr %t3738
  store i64 45, ptr %t3740
  %r3741 = load i64, ptr %t3740
  %r3742 = call i64 @rt_str_push_byte(i64 %r3739,i64 %r3741)
  store i64 %r3742, ptr %t3743
  %r3744 = load i64, ptr %t3499
  store i64 %r3744, ptr %t3745
  %r3746 = load i64, ptr %t3745
  %r3747 = load i64, ptr %t3501
  store i64 %r3747, ptr %t3748
  %r3749 = load i64, ptr %t3748
  %r3750 = call i64 @rt_push_digits_neg(i64 %r3746,i64 %r3749)
  store i64 %r3750, ptr %t3751
  store i64 0, ptr %t3752
  %r3753 = load i64, ptr %t3752
  ret i64 %r3753
L3754:
  store i64 0, ptr %t3733
  br label %L3736
L3736:
  %r3755 = load i64, ptr %t3499
  store i64 %r3755, ptr %t3756
  %r3757 = load i64, ptr %t3756
  %r3758 = load i64, ptr %t3501
  store i64 %r3758, ptr %t3759
  %r3760 = load i64, ptr %t3759
  %r3761 = call i64 @rt_push_digits(i64 %r3757,i64 %r3760)
  store i64 %r3761, ptr %t3762
  store i64 0, ptr %t3763
  %r3764 = load i64, ptr %t3763
  ret i64 %r3764
}
define i64 @rt_str_equal(i64 %a107,i64 %a108) {
entry:
  %t3765 = alloca i64
  %t3766 = alloca i64
  %t3768 = alloca i64
  %t3771 = alloca i64
  %t3773 = alloca i64
  %t3775 = alloca i64
  %t3778 = alloca i64
  %t3780 = alloca i64
  %t3782 = alloca i64
  %t3785 = alloca i64
  %t3787 = alloca i64
  %t3789 = alloca i64
  %t3791 = alloca i64
  %t3794 = alloca i64
  %t3799 = alloca i64
  %t3806 = alloca i64
  %t3802 = alloca i64
  %t3810 = alloca i64
  %t3811 = alloca i64
  %t3816 = alloca i64
  %t3823 = alloca i64
  %t3819 = alloca i64
  %t3827 = alloca i64
  %t3828 = alloca i64
  %t3832 = alloca i64
  %t3835 = alloca i64
  %t3838 = alloca i64
  %t3839 = alloca i64
  %t3843 = alloca i64
  %t3846 = alloca i64
  %t3849 = alloca i64
  %t3856 = alloca i64
  %t3858 = alloca i64
  %t3860 = alloca i64
  %t3861 = alloca i64
  %t3866 = alloca i64
  %t3873 = alloca i64
  %t3869 = alloca i64
  %t3876 = alloca i64
  store i64 %a107, ptr %t3765
  store i64 %a108, ptr %t3766
  %r3767 = load i64, ptr %t3765
  store i64 %r3767, ptr %t3768
  %r3769 = load i64, ptr %t3768
  %r3770 = call i64 @rt_sv_obj(i64 %r3769)
  store i64 %r3770, ptr %t3771
  %r3772 = load i64, ptr %t3771
  store i64 %r3772, ptr %t3773
  %r3774 = load i64, ptr %t3766
  store i64 %r3774, ptr %t3775
  %r3776 = load i64, ptr %t3775
  %r3777 = call i64 @rt_sv_obj(i64 %r3776)
  store i64 %r3777, ptr %t3778
  %r3779 = load i64, ptr %t3778
  store i64 %r3779, ptr %t3780
  %r3781 = load i64, ptr %t3773
  store i64 %r3781, ptr %t3782
  %r3783 = load i64, ptr %t3782
  %r3784 = call i64 @rt_peek(i64 %r3783)
  store i64 %r3784, ptr %t3785
  %r3786 = load i64, ptr %t3785
  store i64 %r3786, ptr %t3787
  %r3788 = load i64, ptr %t3787
  store i64 %r3788, ptr %t3789
  %r3790 = load i64, ptr %t3780
  store i64 %r3790, ptr %t3791
  %r3792 = load i64, ptr %t3791
  %r3793 = call i64 @rt_peek(i64 %r3792)
  store i64 %r3793, ptr %t3794
  %r3795 = load i64, ptr %t3789
  %r3796 = load i64, ptr %t3794
  %r3797 = icmp ne i64 %r3795, %r3796
  %r3798 = zext i1 %r3797 to i64
  store i64 %r3798, ptr %t3799
  %r3800 = load i64, ptr %t3799
  %r3801 = icmp ne i64 %r3800, 0
  store i64 zeroinitializer, ptr %t3802
  br i1 %r3801, label %L3803, label %L3805
L3803:
  store i64 0, ptr %t3806
  %r3807 = load i64, ptr %t3806
  ret i64 %r3807
L3808:
  store i64 0, ptr %t3802
  br label %L3805
L3805:
  %r3809 = load i64, ptr %t3787
  store i64 %r3809, ptr %t3810
  store i64 0, ptr %t3811
  %r3812 = load i64, ptr %t3810
  %r3813 = load i64, ptr %t3811
  %r3814 = icmp eq i64 %r3812, %r3813
  %r3815 = zext i1 %r3814 to i64
  store i64 %r3815, ptr %t3816
  %r3817 = load i64, ptr %t3816
  %r3818 = icmp ne i64 %r3817, 0
  store i64 zeroinitializer, ptr %t3819
  br i1 %r3818, label %L3820, label %L3822
L3820:
  store i64 1, ptr %t3823
  %r3824 = load i64, ptr %t3823
  ret i64 %r3824
L3825:
  store i64 0, ptr %t3819
  br label %L3822
L3822:
  %r3826 = load i64, ptr %t3773
  store i64 %r3826, ptr %t3827
  store i64 16, ptr %t3828
  %r3829 = load i64, ptr %t3827
  %r3830 = load i64, ptr %t3828
  %r3831 = call i64 @rt_wadd(i64 %r3829, i64 %r3830, i64 7)
  store i64 %r3831, ptr %t3832
  %r3833 = load i64, ptr %t3832
  %r3834 = call i64 @rt_peek(i64 %r3833)
  store i64 %r3834, ptr %t3835
  %r3836 = load i64, ptr %t3835
  %r3837 = load i64, ptr %t3780
  store i64 %r3837, ptr %t3838
  store i64 16, ptr %t3839
  %r3840 = load i64, ptr %t3838
  %r3841 = load i64, ptr %t3839
  %r3842 = call i64 @rt_wadd(i64 %r3840, i64 %r3841, i64 7)
  store i64 %r3842, ptr %t3843
  %r3844 = load i64, ptr %t3843
  %r3845 = call i64 @rt_peek(i64 %r3844)
  store i64 %r3845, ptr %t3846
  %r3847 = load i64, ptr %t3846
  %r3848 = load i64, ptr %t3787
  store i64 %r3848, ptr %t3849
  %r3850 = load i64, ptr %t3849
  %r3851 = load i64, ptr %t3835
  %r3852 = load i64, ptr %t3846
  %r3853 = load i64, ptr %t3849
  %r3854 = call i32 @memcmp(i64 %r3851, i64 %r3852, i64 %r3853)
  %r3855 = sext i32 %r3854 to i64
  store i64 %r3855, ptr %t3856
  %r3857 = load i64, ptr %t3856
  store i64 %r3857, ptr %t3858
  %r3859 = load i64, ptr %t3858
  store i64 %r3859, ptr %t3860
  store i64 0, ptr %t3861
  %r3862 = load i64, ptr %t3860
  %r3863 = load i64, ptr %t3861
  %r3864 = icmp eq i64 %r3862, %r3863
  %r3865 = zext i1 %r3864 to i64
  store i64 %r3865, ptr %t3866
  %r3867 = load i64, ptr %t3866
  %r3868 = icmp ne i64 %r3867, 0
  store i64 zeroinitializer, ptr %t3869
  br i1 %r3868, label %L3870, label %L3872
L3870:
  store i64 1, ptr %t3873
  %r3874 = load i64, ptr %t3873
  ret i64 %r3874
L3875:
  store i64 0, ptr %t3869
  br label %L3872
L3872:
  store i64 0, ptr %t3876
  %r3877 = load i64, ptr %t3876
  ret i64 %r3877
}
define i64 @rt_str_say(i64 %a109) {
entry:
  %t3878 = alloca i64
  %t3880 = alloca i64
  %t3883 = alloca i64
  %t3885 = alloca i64
  %t3887 = alloca i64
  %t3890 = alloca i64
  %t3892 = alloca i64
  %t3894 = alloca i64
  %t3896 = alloca i64
  %t3899 = alloca i64
  %t3902 = alloca i64
  %t3904 = alloca i64
  %t3905 = alloca i64
  %t3907 = alloca i64
  %t3912 = alloca i64
  %t3914 = alloca i64
  %t3919 = alloca i64
  %t3923 = alloca i64
  %t3925 = alloca i64
  %t3929 = alloca i64
  %t3932 = alloca i64
  %t3935 = alloca i64
  %t3936 = alloca i64
  %t3940 = alloca i64
  %t3942 = alloca i64
  %t3945 = alloca i64
  %t3946 = alloca i64
  store i64 %a109, ptr %t3878
  %r3879 = load i64, ptr %t3878
  store i64 %r3879, ptr %t3880
  %r3881 = load i64, ptr %t3880
  %r3882 = call i64 @rt_sv_obj(i64 %r3881)
  store i64 %r3882, ptr %t3883
  %r3884 = load i64, ptr %t3883
  store i64 %r3884, ptr %t3885
  %r3886 = load i64, ptr %t3885
  store i64 %r3886, ptr %t3887
  %r3888 = load i64, ptr %t3887
  %r3889 = call i64 @rt_peek(i64 %r3888)
  store i64 %r3889, ptr %t3890
  %r3891 = load i64, ptr %t3890
  store i64 %r3891, ptr %t3892
  %r3893 = load i64, ptr %t3885
  store i64 %r3893, ptr %t3894
  %r3895 = load i64, ptr %t3894
  store i64 2, ptr %t3896
  %r3897 = load i64, ptr %t3896
  %r3898 = call i64 @rt_at(i64 %r3895,i64 %r3897)
  store i64 %r3898, ptr %t3899
  %r3900 = load i64, ptr %t3899
  %r3901 = call i64 @rt_peek(i64 %r3900)
  store i64 %r3901, ptr %t3902
  %r3903 = load i64, ptr %t3902
  store i64 %r3903, ptr %t3904
  store i64 0, ptr %t3905
  %r3906 = load i64, ptr %t3905
  store i64 %r3906, ptr %t3907
  br label %L3908
L3908:
  %r3911 = load i64, ptr %t3907
  store i64 %r3911, ptr %t3912
  %r3913 = load i64, ptr %t3892
  store i64 %r3913, ptr %t3914
  %r3915 = load i64, ptr %t3912
  %r3916 = load i64, ptr %t3914
  %r3917 = icmp slt i64 %r3915, %r3916
  %r3918 = zext i1 %r3917 to i64
  store i64 %r3918, ptr %t3919
  %r3920 = load i64, ptr %t3919
  %r3921 = icmp ne i64 %r3920, 0
  br i1 %r3921, label %L3909, label %L3910
L3909:
  %r3922 = load i64, ptr %t3904
  store i64 %r3922, ptr %t3923
  %r3924 = load i64, ptr %t3907
  store i64 %r3924, ptr %t3925
  %r3926 = load i64, ptr %t3923
  %r3927 = load i64, ptr %t3925
  %r3928 = call i64 @rt_wadd(i64 %r3926, i64 %r3927, i64 7)
  store i64 %r3928, ptr %t3929
  %r3930 = load i64, ptr %t3929
  %r3931 = call i64 @rt_peek8(i64 %r3930)
  store i64 %r3931, ptr %t3932
  %r3933 = load i64, ptr %t3932
  %r3934 = call i64 @rt_out(i64 %r3933)
  store i64 %r3934, ptr %t3935
  store i64 1, ptr %t3936
  %r3937 = load i64, ptr %t3907
  %r3938 = load i64, ptr %t3936
  %r3939 = call i64 @rt_wadd(i64 %r3937, i64 %r3938, i64 7)
  store i64 %r3939, ptr %t3940
  %r3941 = load i64, ptr %t3940
  store i64 %r3941, ptr %t3907
  br label %L3908
L3910:
  store i64 10, ptr %t3942
  %r3943 = load i64, ptr %t3942
  %r3944 = call i64 @rt_out(i64 %r3943)
  store i64 %r3944, ptr %t3945
  store i64 0, ptr %t3946
  %r3947 = load i64, ptr %t3946
  ret i64 %r3947
}
define i64 @rt_display(i64 %a110,i64 %a111) {
entry:
  %t3948 = alloca i64
  %t3949 = alloca i64
  %t3951 = alloca i64
  %t3953 = alloca i64
  %t3955 = alloca i64
  %t3958 = alloca i64
  %t3961 = alloca i64
  %t3964 = alloca i64
  %t3966 = alloca i64
  %t3969 = alloca i64
  %t3971 = alloca i64
  %t3974 = alloca i64
  %t3975 = alloca i64
  store i64 %a110, ptr %t3948
  store i64 %a111, ptr %t3949
  %r3950 = call i64 @rt_str_new()
  store i64 %r3950, ptr %t3951
  %r3952 = load i64, ptr %t3951
  store i64 %r3952, ptr %t3953
  %r3954 = load i64, ptr %t3953
  store i64 %r3954, ptr %t3955
  %r3956 = load i64, ptr %t3955
  %r3957 = load i64, ptr %t3949
  store i64 %r3957, ptr %t3958
  %r3959 = load i64, ptr %t3958
  %r3960 = load i64, ptr %t3948
  store i64 %r3960, ptr %t3961
  %r3962 = load i64, ptr %t3961
  %r3963 = call i64 @rt_str_push_value(i64 %r3956,i64 %r3959,i64 %r3962)
  store i64 %r3963, ptr %t3964
  %r3965 = load i64, ptr %t3953
  store i64 %r3965, ptr %t3966
  %r3967 = load i64, ptr %t3966
  %r3968 = call i64 @rt_str_say(i64 %r3967)
  store i64 %r3968, ptr %t3969
  %r3970 = load i64, ptr %t3953
  store i64 %r3970, ptr %t3971
  %r3972 = load i64, ptr %t3971
  %r3973 = call i64 @rt_str_free(i64 %r3972)
  store i64 %r3973, ptr %t3974
  store i64 0, ptr %t3975
  %r3976 = load i64, ptr %t3975
  ret i64 %r3976
}
define i64 @rt_v_slot(i64 %a112) {
entry:
  %t3977 = alloca i64
  %t3978 = alloca i64
  %t3981 = alloca i64
  %t3984 = alloca i64
  %t3986 = alloca i64
  %t3989 = alloca i64
  store i64 %a112, ptr %t3977
  store i64 5, ptr %t3978
  %r3979 = load i64, ptr %t3978
  %r3980 = call i64 @rt_st(i64 %r3979)
  store i64 %r3980, ptr %t3981
  %r3982 = load i64, ptr %t3981
  %r3983 = load i64, ptr %t3977
  store i64 %r3983, ptr %t3984
  %r3985 = load i64, ptr %t3984
  store i64 32, ptr %t3986
  %r3987 = load i64, ptr %t3986
  %r3988 = call i64 @rt_slot(i64 %r3982,i64 %r3985,i64 %r3987)
  store i64 %r3988, ptr %t3989
  %r3990 = load i64, ptr %t3989
  ret i64 %r3990
}
define i64 @rt_vec_new() {
entry:
  %t3991 = alloca i64
  %t3993 = alloca i64
  %t3996 = alloca i64
  %t3997 = alloca i64
  %t4001 = alloca i64
  %t4004 = alloca i64
  %t4005 = alloca i64
  %t4008 = alloca i64
  %t4009 = alloca i64
  %t4013 = alloca i64
  %t4015 = alloca i64
  %t4017 = alloca i64
  %t4018 = alloca i64
  %t4023 = alloca i64
  %t4031 = alloca i64
  %t4034 = alloca i64
  %t4036 = alloca i64
  %t4037 = alloca i64
  %t4040 = alloca i64
  %t4043 = alloca i64
  %t4044 = alloca i64
  %t4048 = alloca i64
  %t4051 = alloca i64
  %t4053 = alloca i64
  %t4055 = alloca i64
  %t4058 = alloca i64
  %t4060 = alloca i64
  %t4062 = alloca i64
  %t4065 = alloca i64
  %t4067 = alloca i64
  %t4070 = alloca i64
  %t4072 = alloca i64
  %t4074 = alloca i64
  %t4077 = alloca i64
  %t4079 = alloca i64
  %t4082 = alloca i64
  %t4084 = alloca i64
  %t4086 = alloca i64
  %t4089 = alloca i64
  %t4091 = alloca i64
  %t4094 = alloca i64
  %t4096 = alloca i64
  %t4026 = alloca i64
  %t4099 = alloca i64
  %t4102 = alloca i64
  %t4103 = alloca i64
  %t4106 = alloca i64
  %t4111 = alloca i64
  %t4118 = alloca i64
  %t4121 = alloca i64
  %t4122 = alloca i64
  %t4126 = alloca i64
  %t4128 = alloca i64
  %t4129 = alloca i64
  %t4132 = alloca i64
  %t4133 = alloca i64
  %t4138 = alloca i64
  %t4145 = alloca i64
  %t4141 = alloca i64
  %t4148 = alloca i64
  %t4150 = alloca i64
  %t4151 = alloca i64
  %t4155 = alloca i64
  %t4160 = alloca i64
  %t4168 = alloca i64
  %t4163 = alloca i64
  %t4169 = alloca i64
  %t4171 = alloca i64
  %t4174 = alloca i64
  %t4177 = alloca i64
  %t4178 = alloca i64
  %t4182 = alloca i64
  %t4185 = alloca i64
  %t4188 = alloca i64
  %t4189 = alloca i64
  %t4192 = alloca i64
  %t4195 = alloca i64
  %t4114 = alloca i64
  %t4196 = alloca i64
  %t4199 = alloca i64
  %t4201 = alloca i64
  %t4203 = alloca i64
  %t4206 = alloca i64
  %t4208 = alloca i64
  %t4210 = alloca i64
  %t4212 = alloca i64
  %t4215 = alloca i64
  %t4217 = alloca i64
  %t4219 = alloca i64
  %t4222 = alloca i64
  %t4224 = alloca i64
  %t4227 = alloca i64
  %t4229 = alloca i64
  %t4231 = alloca i64
  %t4234 = alloca i64
  %t4236 = alloca i64
  %t4239 = alloca i64
  %t4241 = alloca i64
  %t4243 = alloca i64
  %t4246 = alloca i64
  %t4248 = alloca i64
  %t4251 = alloca i64
  %t4252 = alloca i64
  %t4255 = alloca i64
  %t4256 = alloca i64
  %t4260 = alloca i64
  %t4263 = alloca i64
  %t4265 = alloca i64
  store i64 9, ptr %t3991
  %r3992 = load i64, ptr %t3991
  store i64 9, ptr %t3993
  %r3994 = load i64, ptr %t3993
  %r3995 = call i64 @rt_st(i64 %r3994)
  store i64 %r3995, ptr %t3996
  store i64 1, ptr %t3997
  %r3998 = load i64, ptr %t3996
  %r3999 = load i64, ptr %t3997
  %r4000 = call i64 @rt_wadd(i64 %r3998, i64 %r3999, i64 7)
  store i64 %r4000, ptr %t4001
  %r4002 = load i64, ptr %t4001
  %r4003 = call i64 @rt_set_st(i64 %r3992,i64 %r4002)
  store i64 %r4003, ptr %t4004
  store i64 8, ptr %t4005
  %r4006 = load i64, ptr %t4005
  %r4007 = call i64 @rt_st(i64 %r4006)
  store i64 %r4007, ptr %t4008
  store i64 1, ptr %t4009
  %r4010 = load i64, ptr %t4008
  %r4011 = load i64, ptr %t4009
  %r4012 = call i64 @rt_wsub(i64 %r4010, i64 %r4011, i64 7)
  store i64 %r4012, ptr %t4013
  %r4014 = load i64, ptr %t4013
  store i64 %r4014, ptr %t4015
  %r4016 = load i64, ptr %t4015
  store i64 %r4016, ptr %t4017
  store i64 0, ptr %t4018
  %r4019 = load i64, ptr %t4017
  %r4020 = load i64, ptr %t4018
  %r4021 = icmp sge i64 %r4019, %r4020
  %r4022 = zext i1 %r4021 to i64
  store i64 %r4022, ptr %t4023
  %r4024 = load i64, ptr %t4023
  %r4025 = icmp ne i64 %r4024, 0
  store i64 zeroinitializer, ptr %t4026
  br i1 %r4025, label %L4027, label %L4029
L4027:
  %r4030 = load i64, ptr %t4015
  store i64 %r4030, ptr %t4031
  %r4032 = load i64, ptr %t4031
  %r4033 = call i64 @rt_v_slot(i64 %r4032)
  store i64 %r4033, ptr %t4034
  %r4035 = load i64, ptr %t4034
  store i64 %r4035, ptr %t4036
  store i64 8, ptr %t4037
  %r4038 = load i64, ptr %t4037
  %r4039 = load i64, ptr %t4036
  store i64 %r4039, ptr %t4040
  %r4041 = load i64, ptr %t4040
  %r4042 = call i64 @rt_peek(i64 %r4041)
  store i64 %r4042, ptr %t4043
  store i64 1, ptr %t4044
  %r4045 = load i64, ptr %t4043
  %r4046 = load i64, ptr %t4044
  %r4047 = call i64 @rt_wadd(i64 %r4045, i64 %r4046, i64 7)
  store i64 %r4047, ptr %t4048
  %r4049 = load i64, ptr %t4048
  %r4050 = call i64 @rt_set_st(i64 %r4038,i64 %r4049)
  store i64 %r4050, ptr %t4051
  %r4052 = load i64, ptr %t4036
  store i64 %r4052, ptr %t4053
  %r4054 = load i64, ptr %t4053
  store i64 0, ptr %t4055
  %r4056 = load i64, ptr %t4055
  %r4057 = call i64 @rt_poke(i64 %r4054,i64 %r4056)
  store i64 %r4057, ptr %t4058
  %r4059 = load i64, ptr %t4036
  store i64 %r4059, ptr %t4060
  %r4061 = load i64, ptr %t4060
  store i64 1, ptr %t4062
  %r4063 = load i64, ptr %t4062
  %r4064 = call i64 @rt_at(i64 %r4061,i64 %r4063)
  store i64 %r4064, ptr %t4065
  %r4066 = load i64, ptr %t4065
  store i64 0, ptr %t4067
  %r4068 = load i64, ptr %t4067
  %r4069 = call i64 @rt_poke(i64 %r4066,i64 %r4068)
  store i64 %r4069, ptr %t4070
  %r4071 = load i64, ptr %t4036
  store i64 %r4071, ptr %t4072
  %r4073 = load i64, ptr %t4072
  store i64 2, ptr %t4074
  %r4075 = load i64, ptr %t4074
  %r4076 = call i64 @rt_at(i64 %r4073,i64 %r4075)
  store i64 %r4076, ptr %t4077
  %r4078 = load i64, ptr %t4077
  store i64 0, ptr %t4079
  %r4080 = load i64, ptr %t4079
  %r4081 = call i64 @rt_poke(i64 %r4078,i64 %r4080)
  store i64 %r4081, ptr %t4082
  %r4083 = load i64, ptr %t4036
  store i64 %r4083, ptr %t4084
  %r4085 = load i64, ptr %t4084
  store i64 3, ptr %t4086
  %r4087 = load i64, ptr %t4086
  %r4088 = call i64 @rt_at(i64 %r4085,i64 %r4087)
  store i64 %r4088, ptr %t4089
  %r4090 = load i64, ptr %t4089
  store i64 0, ptr %t4091
  %r4092 = load i64, ptr %t4091
  %r4093 = call i64 @rt_poke(i64 %r4090,i64 %r4092)
  store i64 %r4093, ptr %t4094
  %r4095 = load i64, ptr %t4015
  store i64 %r4095, ptr %t4096
  %r4097 = load i64, ptr %t4096
  ret i64 %r4097
L4098:
  store i64 0, ptr %t4026
  br label %L4029
L4029:
  store i64 6, ptr %t4099
  %r4100 = load i64, ptr %t4099
  %r4101 = call i64 @rt_st(i64 %r4100)
  store i64 %r4101, ptr %t4102
  store i64 7, ptr %t4103
  %r4104 = load i64, ptr %t4103
  %r4105 = call i64 @rt_st(i64 %r4104)
  store i64 %r4105, ptr %t4106
  %r4107 = load i64, ptr %t4102
  %r4108 = load i64, ptr %t4106
  %r4109 = icmp eq i64 %r4107, %r4108
  %r4110 = zext i1 %r4109 to i64
  store i64 %r4110, ptr %t4111
  %r4112 = load i64, ptr %t4111
  %r4113 = icmp ne i64 %r4112, 0
  store i64 zeroinitializer, ptr %t4114
  br i1 %r4113, label %L4115, label %L4117
L4115:
  store i64 7, ptr %t4118
  %r4119 = load i64, ptr %t4118
  %r4120 = call i64 @rt_st(i64 %r4119)
  store i64 %r4120, ptr %t4121
  store i64 2, ptr %t4122
  %r4123 = load i64, ptr %t4121
  %r4124 = load i64, ptr %t4122
  %r4125 = call i64 @rt_wmul(i64 %r4123, i64 %r4124, i64 7)
  store i64 %r4125, ptr %t4126
  %r4127 = load i64, ptr %t4126
  store i64 %r4127, ptr %t4128
  store i64 7, ptr %t4129
  %r4130 = load i64, ptr %t4129
  %r4131 = call i64 @rt_st(i64 %r4130)
  store i64 %r4131, ptr %t4132
  store i64 16, ptr %t4133
  %r4134 = load i64, ptr %t4132
  %r4135 = load i64, ptr %t4133
  %r4136 = icmp slt i64 %r4134, %r4135
  %r4137 = zext i1 %r4136 to i64
  store i64 %r4137, ptr %t4138
  %r4139 = load i64, ptr %t4138
  %r4140 = icmp ne i64 %r4139, 0
  store i64 zeroinitializer, ptr %t4141
  br i1 %r4140, label %L4142, label %L4144
L4142:
  store i64 16, ptr %t4145
  %r4146 = load i64, ptr %t4145
  store i64 %r4146, ptr %t4128
  store i64 0, ptr %t4141
  br label %L4144
L4144:
  %r4147 = load i64, ptr %t4128
  store i64 %r4147, ptr %t4148
  %r4149 = call i64 @rt_max_word()
  store i64 %r4149, ptr %t4150
  store i64 32, ptr %t4151
  %r4152 = load i64, ptr %t4150
  %r4153 = load i64, ptr %t4151
  %r4154 = call i64 @rt_wquotient(i64 %r4152, i64 %r4153, i64 7)
  store i64 %r4154, ptr %t4155
  %r4156 = load i64, ptr %t4148
  %r4157 = load i64, ptr %t4155
  %r4158 = icmp sgt i64 %r4156, %r4157
  %r4159 = zext i1 %r4158 to i64
  store i64 %r4159, ptr %t4160
  %r4161 = load i64, ptr %t4160
  %r4162 = icmp ne i64 %r4161, 0
  store i64 zeroinitializer, ptr %t4163
  br i1 %r4162, label %L4164, label %L4166
L4164:
  %r4167 = call i64 @rt_sv_fail()
  store i64 %r4167, ptr %t4168
  store i64 0, ptr %t4163
  br label %L4166
L4166:
  store i64 5, ptr %t4169
  %r4170 = load i64, ptr %t4169
  store i64 5, ptr %t4171
  %r4172 = load i64, ptr %t4171
  %r4173 = call i64 @rt_st(i64 %r4172)
  store i64 %r4173, ptr %t4174
  %r4175 = load i64, ptr %t4174
  %r4176 = load i64, ptr %t4128
  store i64 %r4176, ptr %t4177
  store i64 32, ptr %t4178
  %r4179 = load i64, ptr %t4177
  %r4180 = load i64, ptr %t4178
  %r4181 = call i64 @rt_wmul(i64 %r4179, i64 %r4180, i64 7)
  store i64 %r4181, ptr %t4182
  %r4183 = load i64, ptr %t4182
  %r4184 = call i64 @rt_resize(i64 %r4175,i64 %r4183)
  store i64 %r4184, ptr %t4185
  %r4186 = load i64, ptr %t4185
  %r4187 = call i64 @rt_set_st(i64 %r4170,i64 %r4186)
  store i64 %r4187, ptr %t4188
  store i64 7, ptr %t4189
  %r4190 = load i64, ptr %t4189
  %r4191 = load i64, ptr %t4128
  store i64 %r4191, ptr %t4192
  %r4193 = load i64, ptr %t4192
  %r4194 = call i64 @rt_set_st(i64 %r4190,i64 %r4193)
  store i64 %r4194, ptr %t4195
  store i64 0, ptr %t4114
  br label %L4117
L4117:
  store i64 6, ptr %t4196
  %r4197 = load i64, ptr %t4196
  %r4198 = call i64 @rt_st(i64 %r4197)
  store i64 %r4198, ptr %t4199
  %r4200 = load i64, ptr %t4199
  store i64 %r4200, ptr %t4201
  %r4202 = load i64, ptr %t4201
  store i64 %r4202, ptr %t4203
  %r4204 = load i64, ptr %t4203
  %r4205 = call i64 @rt_v_slot(i64 %r4204)
  store i64 %r4205, ptr %t4206
  %r4207 = load i64, ptr %t4206
  store i64 %r4207, ptr %t4208
  %r4209 = load i64, ptr %t4208
  store i64 %r4209, ptr %t4210
  %r4211 = load i64, ptr %t4210
  store i64 0, ptr %t4212
  %r4213 = load i64, ptr %t4212
  %r4214 = call i64 @rt_poke(i64 %r4211,i64 %r4213)
  store i64 %r4214, ptr %t4215
  %r4216 = load i64, ptr %t4208
  store i64 %r4216, ptr %t4217
  %r4218 = load i64, ptr %t4217
  store i64 1, ptr %t4219
  %r4220 = load i64, ptr %t4219
  %r4221 = call i64 @rt_at(i64 %r4218,i64 %r4220)
  store i64 %r4221, ptr %t4222
  %r4223 = load i64, ptr %t4222
  store i64 0, ptr %t4224
  %r4225 = load i64, ptr %t4224
  %r4226 = call i64 @rt_poke(i64 %r4223,i64 %r4225)
  store i64 %r4226, ptr %t4227
  %r4228 = load i64, ptr %t4208
  store i64 %r4228, ptr %t4229
  %r4230 = load i64, ptr %t4229
  store i64 2, ptr %t4231
  %r4232 = load i64, ptr %t4231
  %r4233 = call i64 @rt_at(i64 %r4230,i64 %r4232)
  store i64 %r4233, ptr %t4234
  %r4235 = load i64, ptr %t4234
  store i64 0, ptr %t4236
  %r4237 = load i64, ptr %t4236
  %r4238 = call i64 @rt_poke(i64 %r4235,i64 %r4237)
  store i64 %r4238, ptr %t4239
  %r4240 = load i64, ptr %t4208
  store i64 %r4240, ptr %t4241
  %r4242 = load i64, ptr %t4241
  store i64 3, ptr %t4243
  %r4244 = load i64, ptr %t4243
  %r4245 = call i64 @rt_at(i64 %r4242,i64 %r4244)
  store i64 %r4245, ptr %t4246
  %r4247 = load i64, ptr %t4246
  store i64 0, ptr %t4248
  %r4249 = load i64, ptr %t4248
  %r4250 = call i64 @rt_poke(i64 %r4247,i64 %r4249)
  store i64 %r4250, ptr %t4251
  store i64 6, ptr %t4252
  %r4253 = load i64, ptr %t4252
  %r4254 = load i64, ptr %t4201
  store i64 %r4254, ptr %t4255
  store i64 1, ptr %t4256
  %r4257 = load i64, ptr %t4255
  %r4258 = load i64, ptr %t4256
  %r4259 = call i64 @rt_wadd(i64 %r4257, i64 %r4258, i64 7)
  store i64 %r4259, ptr %t4260
  %r4261 = load i64, ptr %t4260
  %r4262 = call i64 @rt_set_st(i64 %r4253,i64 %r4261)
  store i64 %r4262, ptr %t4263
  %r4264 = load i64, ptr %t4201
  store i64 %r4264, ptr %t4265
  %r4266 = load i64, ptr %t4265
  ret i64 %r4266
}
define i64 @rt_vec_range() {
entry:
  %t4268 = alloca i64
  %t4270 = alloca i64
  %t4272 = alloca i64
  %r4267 = call i64 @rt_m_prefix()
  store i64 %r4267, ptr %t4268
  %r4269 = call i64 @rt_m_vec_range()
  store i64 %r4269, ptr %t4270
  %r4271 = call i64 @rt_die()
  store i64 %r4271, ptr %t4272
  ret i64 0
}
define i64 @rt_vec_freed() {
entry:
  %t4274 = alloca i64
  %t4276 = alloca i64
  %t4278 = alloca i64
  %r4273 = call i64 @rt_m_prefix()
  store i64 %r4273, ptr %t4274
  %r4275 = call i64 @rt_m_vec_freed()
  store i64 %r4275, ptr %t4276
  %r4277 = call i64 @rt_die()
  store i64 %r4277, ptr %t4278
  ret i64 0
}
define i64 @rt_vec_obj(i64 %a113) {
entry:
  %t4279 = alloca i64
  %t4281 = alloca i64
  %t4282 = alloca i64
  %t4287 = alloca i64
  %t4289 = alloca i64
  %t4295 = alloca i64
  %t4296 = alloca i64
  %t4299 = alloca i64
  %t4304 = alloca i64
  %t4313 = alloca i64
  %t4308 = alloca i64
  %t4315 = alloca i64
  %t4318 = alloca i64
  %t4320 = alloca i64
  %t4322 = alloca i64
  %t4324 = alloca i64
  %t4327 = alloca i64
  %t4330 = alloca i64
  %t4331 = alloca i64
  %t4336 = alloca i64
  %t4344 = alloca i64
  %t4339 = alloca i64
  %t4346 = alloca i64
  store i64 %a113, ptr %t4279
  %r4280 = load i64, ptr %t4279
  store i64 %r4280, ptr %t4281
  store i64 0, ptr %t4282
  %r4283 = load i64, ptr %t4281
  %r4284 = load i64, ptr %t4282
  %r4285 = icmp slt i64 %r4283, %r4284
  %r4286 = zext i1 %r4285 to i64
  store i64 %r4286, ptr %t4287
  %r4288 = load i64, ptr %t4287
  store i64 %r4288, ptr %t4289
  %r4290 = load i64, ptr %t4289
  %r4291 = icmp ne i64 %r4290, 0
  br i1 %r4291, label %L4293, label %L4292
L4292:
  %r4294 = load i64, ptr %t4279
  store i64 %r4294, ptr %t4295
  store i64 6, ptr %t4296
  %r4297 = load i64, ptr %t4296
  %r4298 = call i64 @rt_st(i64 %r4297)
  store i64 %r4298, ptr %t4299
  %r4300 = load i64, ptr %t4295
  %r4301 = load i64, ptr %t4299
  %r4302 = icmp sge i64 %r4300, %r4301
  %r4303 = zext i1 %r4302 to i64
  store i64 %r4303, ptr %t4304
  %r4305 = load i64, ptr %t4304
  store i64 %r4305, ptr %t4289
  br label %L4293
L4293:
  %r4306 = load i64, ptr %t4289
  %r4307 = icmp ne i64 %r4306, 0
  store i64 zeroinitializer, ptr %t4308
  br i1 %r4307, label %L4309, label %L4311
L4309:
  %r4312 = call i64 @rt_vec_range()
  store i64 %r4312, ptr %t4313
  store i64 0, ptr %t4308
  br label %L4311
L4311:
  %r4314 = load i64, ptr %t4279
  store i64 %r4314, ptr %t4315
  %r4316 = load i64, ptr %t4315
  %r4317 = call i64 @rt_v_slot(i64 %r4316)
  store i64 %r4317, ptr %t4318
  %r4319 = load i64, ptr %t4318
  store i64 %r4319, ptr %t4320
  %r4321 = load i64, ptr %t4320
  store i64 %r4321, ptr %t4322
  %r4323 = load i64, ptr %t4322
  store i64 1, ptr %t4324
  %r4325 = load i64, ptr %t4324
  %r4326 = call i64 @rt_at(i64 %r4323,i64 %r4325)
  store i64 %r4326, ptr %t4327
  %r4328 = load i64, ptr %t4327
  %r4329 = call i64 @rt_peek(i64 %r4328)
  store i64 %r4329, ptr %t4330
  store i64 -1, ptr %t4331
  %r4332 = load i64, ptr %t4330
  %r4333 = load i64, ptr %t4331
  %r4334 = icmp eq i64 %r4332, %r4333
  %r4335 = zext i1 %r4334 to i64
  store i64 %r4335, ptr %t4336
  %r4337 = load i64, ptr %t4336
  %r4338 = icmp ne i64 %r4337, 0
  store i64 zeroinitializer, ptr %t4339
  br i1 %r4338, label %L4340, label %L4342
L4340:
  %r4343 = call i64 @rt_vec_freed()
  store i64 %r4343, ptr %t4344
  store i64 0, ptr %t4339
  br label %L4342
L4342:
  %r4345 = load i64, ptr %t4320
  store i64 %r4345, ptr %t4346
  %r4347 = load i64, ptr %t4346
  ret i64 %r4347
}
define i64 @rt_plain(i64 %a114) {
entry:
  %t4348 = alloca i64
  %t4350 = alloca i64
  %t4351 = alloca i64
  %t4356 = alloca i64
  %t4358 = alloca i64
  %t4364 = alloca i64
  %t4365 = alloca i64
  %t4370 = alloca i64
  store i64 %a114, ptr %t4348
  %r4349 = load i64, ptr %t4348
  store i64 %r4349, ptr %t4350
  store i64 3, ptr %t4351
  %r4352 = load i64, ptr %t4350
  %r4353 = load i64, ptr %t4351
  %r4354 = icmp ne i64 %r4352, %r4353
  %r4355 = zext i1 %r4354 to i64
  store i64 %r4355, ptr %t4356
  %r4357 = load i64, ptr %t4356
  store i64 %r4357, ptr %t4358
  %r4359 = load i64, ptr %t4358
  %r4360 = icmp ne i64 %r4359, 0
  br i1 %r4360, label %L4361, label %L4362
L4361:
  %r4363 = load i64, ptr %t4348
  store i64 %r4363, ptr %t4364
  store i64 1000, ptr %t4365
  %r4366 = load i64, ptr %t4364
  %r4367 = load i64, ptr %t4365
  %r4368 = icmp slt i64 %r4366, %r4367
  %r4369 = zext i1 %r4368 to i64
  store i64 %r4369, ptr %t4370
  %r4371 = load i64, ptr %t4370
  store i64 %r4371, ptr %t4358
  br label %L4362
L4362:
  %r4372 = load i64, ptr %t4358
  ret i64 %r4372
}
define i64 @rt_vec_drop_elem(i64 %a115,i64 %a116) {
entry:
  %t4373 = alloca i64
  %t4374 = alloca i64
  %t4376 = alloca i64
  %t4377 = alloca i64
  %t4382 = alloca i64
  %t4390 = alloca i64
  %t4393 = alloca i64
  %t4395 = alloca i64
  %t4396 = alloca i64
  %t4401 = alloca i64
  %t4409 = alloca i64
  %t4412 = alloca i64
  %t4414 = alloca i64
  %t4415 = alloca i64
  %t4420 = alloca i64
  %t4427 = alloca i64
  %t4430 = alloca i64
  %t4431 = alloca i64
  %t4436 = alloca i64
  %t4444 = alloca i64
  %t4446 = alloca i64
  %t4448 = alloca i64
  %t4439 = alloca i64
  %t4449 = alloca i64
  %t4452 = alloca i64
  %t4455 = alloca i64
  %t4458 = alloca i64
  %t4423 = alloca i64
  %t4404 = alloca i64
  %t4385 = alloca i64
  store i64 %a115, ptr %t4373
  store i64 %a116, ptr %t4374
  %r4375 = load i64, ptr %t4373
  store i64 %r4375, ptr %t4376
  store i64 3, ptr %t4377
  %r4378 = load i64, ptr %t4376
  %r4379 = load i64, ptr %t4377
  %r4380 = icmp eq i64 %r4378, %r4379
  %r4381 = zext i1 %r4380 to i64
  store i64 %r4381, ptr %t4382
  %r4383 = load i64, ptr %t4382
  %r4384 = icmp ne i64 %r4383, 0
  store i64 zeroinitializer, ptr %t4385
  br i1 %r4384, label %L4386, label %L4387
L4386:
  %r4389 = load i64, ptr %t4374
  store i64 %r4389, ptr %t4390
  %r4391 = load i64, ptr %t4390
  %r4392 = call i64 @rt_str_free(i64 %r4391)
  store i64 %r4392, ptr %t4393
  store i64 0, ptr %t4385
  br label %L4388
L4387:
  %r4394 = load i64, ptr %t4373
  store i64 %r4394, ptr %t4395
  store i64 1000000, ptr %t4396
  %r4397 = load i64, ptr %t4395
  %r4398 = load i64, ptr %t4396
  %r4399 = icmp sge i64 %r4397, %r4398
  %r4400 = zext i1 %r4399 to i64
  store i64 %r4400, ptr %t4401
  %r4402 = load i64, ptr %t4401
  %r4403 = icmp ne i64 %r4402, 0
  store i64 zeroinitializer, ptr %t4404
  br i1 %r4403, label %L4405, label %L4406
L4405:
  %r4408 = load i64, ptr %t4374
  store i64 %r4408, ptr %t4409
  %r4410 = load i64, ptr %t4409
  %r4411 = call i64 @rt_vec_free(i64 %r4410)
  store i64 %r4411, ptr %t4412
  store i64 0, ptr %t4404
  br label %L4407
L4406:
  %r4413 = load i64, ptr %t4373
  store i64 %r4413, ptr %t4414
  store i64 1000, ptr %t4415
  %r4416 = load i64, ptr %t4414
  %r4417 = load i64, ptr %t4415
  %r4418 = icmp sge i64 %r4416, %r4417
  %r4419 = zext i1 %r4418 to i64
  store i64 %r4419, ptr %t4420
  %r4421 = load i64, ptr %t4420
  %r4422 = icmp ne i64 %r4421, 0
  store i64 zeroinitializer, ptr %t4423
  br i1 %r4422, label %L4424, label %L4426
L4424:
  store i64 12, ptr %t4427
  %r4428 = load i64, ptr %t4427
  %r4429 = call i64 @rt_st(i64 %r4428)
  store i64 %r4429, ptr %t4430
  store i64 0, ptr %t4431
  %r4432 = load i64, ptr %t4430
  %r4433 = load i64, ptr %t4431
  %r4434 = icmp eq i64 %r4432, %r4433
  %r4435 = zext i1 %r4434 to i64
  store i64 %r4435, ptr %t4436
  %r4437 = load i64, ptr %t4436
  %r4438 = icmp ne i64 %r4437, 0
  store i64 zeroinitializer, ptr %t4439
  br i1 %r4438, label %L4440, label %L4442
L4440:
  %r4443 = call i64 @rt_m_prefix()
  store i64 %r4443, ptr %t4444
  %r4445 = call i64 @rt_m_drop_hook()
  store i64 %r4445, ptr %t4446
  %r4447 = call i64 @rt_die()
  store i64 %r4447, ptr %t4448
  store i64 0, ptr %t4439
  br label %L4442
L4442:
  store i64 12, ptr %t4449
  %r4450 = load i64, ptr %t4449
  %r4451 = call i64 @rt_st(i64 %r4450)
  store i64 %r4451, ptr %t4452
  %r4453 = load i64, ptr %t4452
  %r4454 = load i64, ptr %t4373
  store i64 %r4454, ptr %t4455
  %r4456 = load i64, ptr %t4455
  %r4457 = load i64, ptr %t4374
  store i64 %r4457, ptr %t4458
  %r4459 = load i64, ptr %t4458
  %r4460 = load i64, ptr %t4452
  %r4461 = load i64, ptr %t4455
  %r4462 = load i64, ptr %t4458
  call void @tr_call2v(i64 %r4460, i64 %r4461, i64 %r4462)
  store i64 0, ptr %t4423
  br label %L4426
L4426:
  %r4463 = load i64, ptr %t4423
  store i64 %r4463, ptr %t4404
  br label %L4407
L4407:
  %r4464 = load i64, ptr %t4404
  store i64 %r4464, ptr %t4385
  br label %L4388
L4388:
  %r4465 = load i64, ptr %t4385
  ret i64 %r4465
}
define i64 @rt_vec_copy_elem(i64 %a117,i64 %a118) {
entry:
  %t4466 = alloca i64
  %t4467 = alloca i64
  %t4469 = alloca i64
  %t4470 = alloca i64
  %t4475 = alloca i64
  %t4483 = alloca i64
  %t4486 = alloca i64
  %t4478 = alloca i64
  %t4490 = alloca i64
  %t4491 = alloca i64
  %t4496 = alloca i64
  %t4504 = alloca i64
  %t4507 = alloca i64
  %t4499 = alloca i64
  %t4511 = alloca i64
  %t4512 = alloca i64
  %t4517 = alloca i64
  %t4524 = alloca i64
  %t4527 = alloca i64
  %t4528 = alloca i64
  %t4533 = alloca i64
  %t4541 = alloca i64
  %t4543 = alloca i64
  %t4545 = alloca i64
  %t4536 = alloca i64
  %t4546 = alloca i64
  %t4549 = alloca i64
  %t4552 = alloca i64
  %t4555 = alloca i64
  %t4561 = alloca i64
  %t4520 = alloca i64
  %t4565 = alloca i64
  store i64 %a117, ptr %t4466
  store i64 %a118, ptr %t4467
  %r4468 = load i64, ptr %t4466
  store i64 %r4468, ptr %t4469
  store i64 3, ptr %t4470
  %r4471 = load i64, ptr %t4469
  %r4472 = load i64, ptr %t4470
  %r4473 = icmp eq i64 %r4471, %r4472
  %r4474 = zext i1 %r4473 to i64
  store i64 %r4474, ptr %t4475
  %r4476 = load i64, ptr %t4475
  %r4477 = icmp ne i64 %r4476, 0
  store i64 zeroinitializer, ptr %t4478
  br i1 %r4477, label %L4479, label %L4481
L4479:
  %r4482 = load i64, ptr %t4467
  store i64 %r4482, ptr %t4483
  %r4484 = load i64, ptr %t4483
  %r4485 = call i64 @rt_str_copy(i64 %r4484)
  store i64 %r4485, ptr %t4486
  %r4487 = load i64, ptr %t4486
  ret i64 %r4487
L4488:
  store i64 0, ptr %t4478
  br label %L4481
L4481:
  %r4489 = load i64, ptr %t4466
  store i64 %r4489, ptr %t4490
  store i64 1000000, ptr %t4491
  %r4492 = load i64, ptr %t4490
  %r4493 = load i64, ptr %t4491
  %r4494 = icmp sge i64 %r4492, %r4493
  %r4495 = zext i1 %r4494 to i64
  store i64 %r4495, ptr %t4496
  %r4497 = load i64, ptr %t4496
  %r4498 = icmp ne i64 %r4497, 0
  store i64 zeroinitializer, ptr %t4499
  br i1 %r4498, label %L4500, label %L4502
L4500:
  %r4503 = load i64, ptr %t4467
  store i64 %r4503, ptr %t4504
  %r4505 = load i64, ptr %t4504
  %r4506 = call i64 @rt_vec_copy(i64 %r4505)
  store i64 %r4506, ptr %t4507
  %r4508 = load i64, ptr %t4507
  ret i64 %r4508
L4509:
  store i64 0, ptr %t4499
  br label %L4502
L4502:
  %r4510 = load i64, ptr %t4466
  store i64 %r4510, ptr %t4511
  store i64 1000, ptr %t4512
  %r4513 = load i64, ptr %t4511
  %r4514 = load i64, ptr %t4512
  %r4515 = icmp sge i64 %r4513, %r4514
  %r4516 = zext i1 %r4515 to i64
  store i64 %r4516, ptr %t4517
  %r4518 = load i64, ptr %t4517
  %r4519 = icmp ne i64 %r4518, 0
  store i64 zeroinitializer, ptr %t4520
  br i1 %r4519, label %L4521, label %L4523
L4521:
  store i64 11, ptr %t4524
  %r4525 = load i64, ptr %t4524
  %r4526 = call i64 @rt_st(i64 %r4525)
  store i64 %r4526, ptr %t4527
  store i64 0, ptr %t4528
  %r4529 = load i64, ptr %t4527
  %r4530 = load i64, ptr %t4528
  %r4531 = icmp eq i64 %r4529, %r4530
  %r4532 = zext i1 %r4531 to i64
  store i64 %r4532, ptr %t4533
  %r4534 = load i64, ptr %t4533
  %r4535 = icmp ne i64 %r4534, 0
  store i64 zeroinitializer, ptr %t4536
  br i1 %r4535, label %L4537, label %L4539
L4537:
  %r4540 = call i64 @rt_m_prefix()
  store i64 %r4540, ptr %t4541
  %r4542 = call i64 @rt_m_copy_hook()
  store i64 %r4542, ptr %t4543
  %r4544 = call i64 @rt_die()
  store i64 %r4544, ptr %t4545
  store i64 0, ptr %t4536
  br label %L4539
L4539:
  store i64 11, ptr %t4546
  %r4547 = load i64, ptr %t4546
  %r4548 = call i64 @rt_st(i64 %r4547)
  store i64 %r4548, ptr %t4549
  %r4550 = load i64, ptr %t4549
  %r4551 = load i64, ptr %t4466
  store i64 %r4551, ptr %t4552
  %r4553 = load i64, ptr %t4552
  %r4554 = load i64, ptr %t4467
  store i64 %r4554, ptr %t4555
  %r4556 = load i64, ptr %t4555
  %r4557 = load i64, ptr %t4549
  %r4558 = load i64, ptr %t4552
  %r4559 = load i64, ptr %t4555
  %r4560 = call i64 @tr_call2(i64 %r4557, i64 %r4558, i64 %r4559)
  store i64 %r4560, ptr %t4561
  %r4562 = load i64, ptr %t4561
  ret i64 %r4562
L4563:
  store i64 0, ptr %t4520
  br label %L4523
L4523:
  %r4564 = load i64, ptr %t4467
  store i64 %r4564, ptr %t4565
  %r4566 = load i64, ptr %t4565
  ret i64 %r4566
}
define i64 @rt_vec_free(i64 %a119) {
entry:
  %t4567 = alloca i64
  %t4569 = alloca i64
  %t4570 = alloca i64
  %t4575 = alloca i64
  %t4582 = alloca i64
  %t4578 = alloca i64
  %t4586 = alloca i64
  %t4589 = alloca i64
  %t4591 = alloca i64
  %t4593 = alloca i64
  %t4596 = alloca i64
  %t4598 = alloca i64
  %t4600 = alloca i64
  %t4602 = alloca i64
  %t4605 = alloca i64
  %t4608 = alloca i64
  %t4610 = alloca i64
  %t4611 = alloca i64
  %t4613 = alloca i64
  %t4615 = alloca i64
  %t4618 = alloca i64
  %t4626 = alloca i64
  %t4621 = alloca i64
  %t4632 = alloca i64
  %t4634 = alloca i64
  %t4639 = alloca i64
  %t4643 = alloca i64
  %t4646 = alloca i64
  %t4649 = alloca i64
  %t4651 = alloca i64
  %t4654 = alloca i64
  %t4657 = alloca i64
  %t4660 = alloca i64
  %t4663 = alloca i64
  %t4666 = alloca i64
  %t4669 = alloca i64
  %t4670 = alloca i64
  %t4674 = alloca i64
  %t4677 = alloca i64
  %t4680 = alloca i64
  %t4682 = alloca i64
  %t4684 = alloca i64
  %t4686 = alloca i64
  %t4689 = alloca i64
  %t4692 = alloca i64
  %t4696 = alloca i64
  %t4698 = alloca i64
  %t4701 = alloca i64
  %t4703 = alloca i64
  %t4706 = alloca i64
  %t4708 = alloca i64
  %t4710 = alloca i64
  %t4713 = alloca i64
  %t4715 = alloca i64
  %t4718 = alloca i64
  %t4720 = alloca i64
  %t4722 = alloca i64
  %t4725 = alloca i64
  %t4726 = alloca i64
  %t4730 = alloca i64
  %t4733 = alloca i64
  %t4734 = alloca i64
  %t4737 = alloca i64
  %t4738 = alloca i64
  %t4742 = alloca i64
  %t4745 = alloca i64
  %t4746 = alloca i64
  %t4748 = alloca i64
  %t4751 = alloca i64
  %t4752 = alloca i64
  %t4756 = alloca i64
  %t4759 = alloca i64
  %t4760 = alloca i64
  store i64 %a119, ptr %t4567
  %r4568 = load i64, ptr %t4567
  store i64 %r4568, ptr %t4569
  store i64 -1, ptr %t4570
  %r4571 = load i64, ptr %t4569
  %r4572 = load i64, ptr %t4570
  %r4573 = icmp eq i64 %r4571, %r4572
  %r4574 = zext i1 %r4573 to i64
  store i64 %r4574, ptr %t4575
  %r4576 = load i64, ptr %t4575
  %r4577 = icmp ne i64 %r4576, 0
  store i64 zeroinitializer, ptr %t4578
  br i1 %r4577, label %L4579, label %L4581
L4579:
  store i64 0, ptr %t4582
  %r4583 = load i64, ptr %t4582
  ret i64 %r4583
L4584:
  store i64 0, ptr %t4578
  br label %L4581
L4581:
  %r4585 = load i64, ptr %t4567
  store i64 %r4585, ptr %t4586
  %r4587 = load i64, ptr %t4586
  %r4588 = call i64 @rt_vec_obj(i64 %r4587)
  store i64 %r4588, ptr %t4589
  %r4590 = load i64, ptr %t4589
  store i64 %r4590, ptr %t4591
  %r4592 = load i64, ptr %t4591
  store i64 %r4592, ptr %t4593
  %r4594 = load i64, ptr %t4593
  %r4595 = call i64 @rt_peek(i64 %r4594)
  store i64 %r4595, ptr %t4596
  %r4597 = load i64, ptr %t4596
  store i64 %r4597, ptr %t4598
  %r4599 = load i64, ptr %t4591
  store i64 %r4599, ptr %t4600
  %r4601 = load i64, ptr %t4600
  store i64 3, ptr %t4602
  %r4603 = load i64, ptr %t4602
  %r4604 = call i64 @rt_at(i64 %r4601,i64 %r4603)
  store i64 %r4604, ptr %t4605
  %r4606 = load i64, ptr %t4605
  %r4607 = call i64 @rt_peek(i64 %r4606)
  store i64 %r4607, ptr %t4608
  %r4609 = load i64, ptr %t4608
  store i64 %r4609, ptr %t4610
  store i64 0, ptr %t4611
  %r4612 = load i64, ptr %t4611
  store i64 %r4612, ptr %t4613
  %r4614 = load i64, ptr %t4610
  store i64 %r4614, ptr %t4615
  %r4616 = load i64, ptr %t4615
  %r4617 = call i64 @rt_plain(i64 %r4616)
  store i64 %r4617, ptr %t4618
  %r4619 = load i64, ptr %t4618
  %r4620 = icmp ne i64 %r4619, 0
  store i64 zeroinitializer, ptr %t4621
  br i1 %r4620, label %L4622, label %L4624
L4622:
  %r4625 = load i64, ptr %t4598
  store i64 %r4625, ptr %t4626
  %r4627 = load i64, ptr %t4626
  store i64 %r4627, ptr %t4613
  store i64 0, ptr %t4621
  br label %L4624
L4624:
  br label %L4628
L4628:
  %r4631 = load i64, ptr %t4613
  store i64 %r4631, ptr %t4632
  %r4633 = load i64, ptr %t4598
  store i64 %r4633, ptr %t4634
  %r4635 = load i64, ptr %t4632
  %r4636 = load i64, ptr %t4634
  %r4637 = icmp slt i64 %r4635, %r4636
  %r4638 = zext i1 %r4637 to i64
  store i64 %r4638, ptr %t4639
  %r4640 = load i64, ptr %t4639
  %r4641 = icmp ne i64 %r4640, 0
  br i1 %r4641, label %L4629, label %L4630
L4629:
  %r4642 = load i64, ptr %t4610
  store i64 %r4642, ptr %t4643
  %r4644 = load i64, ptr %t4643
  %r4645 = load i64, ptr %t4567
  store i64 %r4645, ptr %t4646
  %r4647 = load i64, ptr %t4646
  %r4648 = call i64 @rt_v_slot(i64 %r4647)
  store i64 %r4648, ptr %t4649
  %r4650 = load i64, ptr %t4649
  store i64 2, ptr %t4651
  %r4652 = load i64, ptr %t4651
  %r4653 = call i64 @rt_at(i64 %r4650,i64 %r4652)
  store i64 %r4653, ptr %t4654
  %r4655 = load i64, ptr %t4654
  %r4656 = call i64 @rt_peek(i64 %r4655)
  store i64 %r4656, ptr %t4657
  %r4658 = load i64, ptr %t4657
  %r4659 = load i64, ptr %t4613
  store i64 %r4659, ptr %t4660
  %r4661 = load i64, ptr %t4660
  %r4662 = call i64 @rt_at(i64 %r4658,i64 %r4661)
  store i64 %r4662, ptr %t4663
  %r4664 = load i64, ptr %t4663
  %r4665 = call i64 @rt_peek(i64 %r4664)
  store i64 %r4665, ptr %t4666
  %r4667 = load i64, ptr %t4666
  %r4668 = call i64 @rt_vec_drop_elem(i64 %r4644,i64 %r4667)
  store i64 %r4668, ptr %t4669
  store i64 1, ptr %t4670
  %r4671 = load i64, ptr %t4613
  %r4672 = load i64, ptr %t4670
  %r4673 = call i64 @rt_wadd(i64 %r4671, i64 %r4672, i64 7)
  store i64 %r4673, ptr %t4674
  %r4675 = load i64, ptr %t4674
  store i64 %r4675, ptr %t4613
  br label %L4628
L4630:
  %r4676 = load i64, ptr %t4567
  store i64 %r4676, ptr %t4677
  %r4678 = load i64, ptr %t4677
  %r4679 = call i64 @rt_v_slot(i64 %r4678)
  store i64 %r4679, ptr %t4680
  %r4681 = load i64, ptr %t4680
  store i64 %r4681, ptr %t4682
  %r4683 = load i64, ptr %t4682
  store i64 %r4683, ptr %t4684
  %r4685 = load i64, ptr %t4684
  store i64 2, ptr %t4686
  %r4687 = load i64, ptr %t4686
  %r4688 = call i64 @rt_at(i64 %r4685,i64 %r4687)
  store i64 %r4688, ptr %t4689
  %r4690 = load i64, ptr %t4689
  %r4691 = call i64 @rt_peek(i64 %r4690)
  store i64 %r4691, ptr %t4692
  %r4693 = load i64, ptr %t4692
  %r4694 = load i64, ptr %t4692
  call void @free(i64 %r4694)
  %r4695 = load i64, ptr %t4682
  store i64 %r4695, ptr %t4696
  %r4697 = load i64, ptr %t4696
  store i64 2, ptr %t4698
  %r4699 = load i64, ptr %t4698
  %r4700 = call i64 @rt_at(i64 %r4697,i64 %r4699)
  store i64 %r4700, ptr %t4701
  %r4702 = load i64, ptr %t4701
  store i64 0, ptr %t4703
  %r4704 = load i64, ptr %t4703
  %r4705 = call i64 @rt_poke(i64 %r4702,i64 %r4704)
  store i64 %r4705, ptr %t4706
  %r4707 = load i64, ptr %t4682
  store i64 %r4707, ptr %t4708
  %r4709 = load i64, ptr %t4708
  store i64 1, ptr %t4710
  %r4711 = load i64, ptr %t4710
  %r4712 = call i64 @rt_at(i64 %r4709,i64 %r4711)
  store i64 %r4712, ptr %t4713
  %r4714 = load i64, ptr %t4713
  store i64 -1, ptr %t4715
  %r4716 = load i64, ptr %t4715
  %r4717 = call i64 @rt_poke(i64 %r4714,i64 %r4716)
  store i64 %r4717, ptr %t4718
  %r4719 = load i64, ptr %t4682
  store i64 %r4719, ptr %t4720
  %r4721 = load i64, ptr %t4720
  store i64 8, ptr %t4722
  %r4723 = load i64, ptr %t4722
  %r4724 = call i64 @rt_st(i64 %r4723)
  store i64 %r4724, ptr %t4725
  store i64 1, ptr %t4726
  %r4727 = load i64, ptr %t4725
  %r4728 = load i64, ptr %t4726
  %r4729 = call i64 @rt_wsub(i64 %r4727, i64 %r4728, i64 7)
  store i64 %r4729, ptr %t4730
  %r4731 = load i64, ptr %t4730
  %r4732 = call i64 @rt_poke(i64 %r4721,i64 %r4731)
  store i64 %r4732, ptr %t4733
  store i64 8, ptr %t4734
  %r4735 = load i64, ptr %t4734
  %r4736 = load i64, ptr %t4567
  store i64 %r4736, ptr %t4737
  store i64 1, ptr %t4738
  %r4739 = load i64, ptr %t4737
  %r4740 = load i64, ptr %t4738
  %r4741 = call i64 @rt_wadd(i64 %r4739, i64 %r4740, i64 7)
  store i64 %r4741, ptr %t4742
  %r4743 = load i64, ptr %t4742
  %r4744 = call i64 @rt_set_st(i64 %r4735,i64 %r4743)
  store i64 %r4744, ptr %t4745
  store i64 9, ptr %t4746
  %r4747 = load i64, ptr %t4746
  store i64 9, ptr %t4748
  %r4749 = load i64, ptr %t4748
  %r4750 = call i64 @rt_st(i64 %r4749)
  store i64 %r4750, ptr %t4751
  store i64 1, ptr %t4752
  %r4753 = load i64, ptr %t4751
  %r4754 = load i64, ptr %t4752
  %r4755 = call i64 @rt_wsub(i64 %r4753, i64 %r4754, i64 7)
  store i64 %r4755, ptr %t4756
  %r4757 = load i64, ptr %t4756
  %r4758 = call i64 @rt_set_st(i64 %r4747,i64 %r4757)
  store i64 %r4758, ptr %t4759
  store i64 0, ptr %t4760
  %r4761 = load i64, ptr %t4760
  ret i64 %r4761
}
define i64 @rt_vec_len(i64 %a120) {
entry:
  %t4762 = alloca i64
  %t4764 = alloca i64
  %t4767 = alloca i64
  %t4770 = alloca i64
  store i64 %a120, ptr %t4762
  %r4763 = load i64, ptr %t4762
  store i64 %r4763, ptr %t4764
  %r4765 = load i64, ptr %t4764
  %r4766 = call i64 @rt_vec_obj(i64 %r4765)
  store i64 %r4766, ptr %t4767
  %r4768 = load i64, ptr %t4767
  %r4769 = call i64 @rt_peek(i64 %r4768)
  store i64 %r4769, ptr %t4770
  %r4771 = load i64, ptr %t4770
  ret i64 %r4771
}
define i64 @rt_vec_room(i64 %a121,i64 %a122) {
entry:
  %t4772 = alloca i64
  %t4773 = alloca i64
  %t4775 = alloca i64
  %t4777 = alloca i64
  %t4779 = alloca i64
  %t4782 = alloca i64
  %t4785 = alloca i64
  %t4790 = alloca i64
  %t4798 = alloca i64
  %t4800 = alloca i64
  %t4803 = alloca i64
  %t4806 = alloca i64
  %t4809 = alloca i64
  %t4811 = alloca i64
  %t4814 = alloca i64
  %t4816 = alloca i64
  %t4818 = alloca i64
  %t4820 = alloca i64
  %t4821 = alloca i64
  %t4825 = alloca i64
  %t4830 = alloca i64
  %t4838 = alloca i64
  %t4833 = alloca i64
  %t4840 = alloca i64
  %t4842 = alloca i64
  %t4845 = alloca i64
  %t4848 = alloca i64
  %t4850 = alloca i64
  %t4853 = alloca i64
  %t4856 = alloca i64
  %t4859 = alloca i64
  %t4860 = alloca i64
  %t4864 = alloca i64
  %t4867 = alloca i64
  %t4870 = alloca i64
  %t4872 = alloca i64
  %t4874 = alloca i64
  %t4877 = alloca i64
  %t4880 = alloca i64
  %t4883 = alloca i64
  %t4793 = alloca i64
  store i64 %a121, ptr %t4772
  store i64 %a122, ptr %t4773
  %r4774 = load i64, ptr %t4773
  store i64 %r4774, ptr %t4775
  %r4776 = load i64, ptr %t4772
  store i64 %r4776, ptr %t4777
  %r4778 = load i64, ptr %t4777
  store i64 1, ptr %t4779
  %r4780 = load i64, ptr %t4779
  %r4781 = call i64 @rt_at(i64 %r4778,i64 %r4780)
  store i64 %r4781, ptr %t4782
  %r4783 = load i64, ptr %t4782
  %r4784 = call i64 @rt_peek(i64 %r4783)
  store i64 %r4784, ptr %t4785
  %r4786 = load i64, ptr %t4775
  %r4787 = load i64, ptr %t4785
  %r4788 = icmp sgt i64 %r4786, %r4787
  %r4789 = zext i1 %r4788 to i64
  store i64 %r4789, ptr %t4790
  %r4791 = load i64, ptr %t4790
  %r4792 = icmp ne i64 %r4791, 0
  store i64 zeroinitializer, ptr %t4793
  br i1 %r4792, label %L4794, label %L4796
L4794:
  %r4797 = load i64, ptr %t4772
  store i64 %r4797, ptr %t4798
  %r4799 = load i64, ptr %t4798
  store i64 1, ptr %t4800
  %r4801 = load i64, ptr %t4800
  %r4802 = call i64 @rt_at(i64 %r4799,i64 %r4801)
  store i64 %r4802, ptr %t4803
  %r4804 = load i64, ptr %t4803
  %r4805 = call i64 @rt_peek(i64 %r4804)
  store i64 %r4805, ptr %t4806
  %r4807 = load i64, ptr %t4806
  %r4808 = load i64, ptr %t4773
  store i64 %r4808, ptr %t4809
  %r4810 = load i64, ptr %t4809
  store i64 8, ptr %t4811
  %r4812 = load i64, ptr %t4811
  %r4813 = call i64 @rt_grown_cap(i64 %r4807,i64 %r4810,i64 %r4812)
  store i64 %r4813, ptr %t4814
  %r4815 = load i64, ptr %t4814
  store i64 %r4815, ptr %t4816
  %r4817 = load i64, ptr %t4816
  store i64 %r4817, ptr %t4818
  %r4819 = call i64 @rt_max_word()
  store i64 %r4819, ptr %t4820
  store i64 8, ptr %t4821
  %r4822 = load i64, ptr %t4820
  %r4823 = load i64, ptr %t4821
  %r4824 = call i64 @rt_wquotient(i64 %r4822, i64 %r4823, i64 7)
  store i64 %r4824, ptr %t4825
  %r4826 = load i64, ptr %t4818
  %r4827 = load i64, ptr %t4825
  %r4828 = icmp sgt i64 %r4826, %r4827
  %r4829 = zext i1 %r4828 to i64
  store i64 %r4829, ptr %t4830
  %r4831 = load i64, ptr %t4830
  %r4832 = icmp ne i64 %r4831, 0
  store i64 zeroinitializer, ptr %t4833
  br i1 %r4832, label %L4834, label %L4836
L4834:
  %r4837 = call i64 @rt_sv_fail()
  store i64 %r4837, ptr %t4838
  store i64 0, ptr %t4833
  br label %L4836
L4836:
  %r4839 = load i64, ptr %t4772
  store i64 %r4839, ptr %t4840
  %r4841 = load i64, ptr %t4840
  store i64 2, ptr %t4842
  %r4843 = load i64, ptr %t4842
  %r4844 = call i64 @rt_at(i64 %r4841,i64 %r4843)
  store i64 %r4844, ptr %t4845
  %r4846 = load i64, ptr %t4845
  %r4847 = load i64, ptr %t4772
  store i64 %r4847, ptr %t4848
  %r4849 = load i64, ptr %t4848
  store i64 2, ptr %t4850
  %r4851 = load i64, ptr %t4850
  %r4852 = call i64 @rt_at(i64 %r4849,i64 %r4851)
  store i64 %r4852, ptr %t4853
  %r4854 = load i64, ptr %t4853
  %r4855 = call i64 @rt_peek(i64 %r4854)
  store i64 %r4855, ptr %t4856
  %r4857 = load i64, ptr %t4856
  %r4858 = load i64, ptr %t4816
  store i64 %r4858, ptr %t4859
  store i64 8, ptr %t4860
  %r4861 = load i64, ptr %t4859
  %r4862 = load i64, ptr %t4860
  %r4863 = call i64 @rt_wmul(i64 %r4861, i64 %r4862, i64 7)
  store i64 %r4863, ptr %t4864
  %r4865 = load i64, ptr %t4864
  %r4866 = call i64 @rt_resize(i64 %r4857,i64 %r4865)
  store i64 %r4866, ptr %t4867
  %r4868 = load i64, ptr %t4867
  %r4869 = call i64 @rt_poke(i64 %r4846,i64 %r4868)
  store i64 %r4869, ptr %t4870
  %r4871 = load i64, ptr %t4772
  store i64 %r4871, ptr %t4872
  %r4873 = load i64, ptr %t4872
  store i64 1, ptr %t4874
  %r4875 = load i64, ptr %t4874
  %r4876 = call i64 @rt_at(i64 %r4873,i64 %r4875)
  store i64 %r4876, ptr %t4877
  %r4878 = load i64, ptr %t4877
  %r4879 = load i64, ptr %t4816
  store i64 %r4879, ptr %t4880
  %r4881 = load i64, ptr %t4880
  %r4882 = call i64 @rt_poke(i64 %r4878,i64 %r4881)
  store i64 %r4882, ptr %t4883
  store i64 0, ptr %t4793
  br label %L4796
L4796:
  %r4884 = load i64, ptr %t4793
  ret i64 %r4884
}
define i64 @rt_vec_push(i64 %a123,i64 %a124) {
entry:
  %t4885 = alloca i64
  %t4886 = alloca i64
  %t4888 = alloca i64
  %t4891 = alloca i64
  %t4893 = alloca i64
  %t4895 = alloca i64
  %t4898 = alloca i64
  %t4900 = alloca i64
  %t4902 = alloca i64
  %t4905 = alloca i64
  %t4906 = alloca i64
  %t4910 = alloca i64
  %t4913 = alloca i64
  %t4915 = alloca i64
  %t4917 = alloca i64
  %t4920 = alloca i64
  %t4923 = alloca i64
  %t4926 = alloca i64
  %t4929 = alloca i64
  %t4932 = alloca i64
  %t4935 = alloca i64
  %t4937 = alloca i64
  %t4940 = alloca i64
  %t4941 = alloca i64
  %t4945 = alloca i64
  %t4948 = alloca i64
  %t4949 = alloca i64
  store i64 %a123, ptr %t4885
  store i64 %a124, ptr %t4886
  %r4887 = load i64, ptr %t4885
  store i64 %r4887, ptr %t4888
  %r4889 = load i64, ptr %t4888
  %r4890 = call i64 @rt_vec_obj(i64 %r4889)
  store i64 %r4890, ptr %t4891
  %r4892 = load i64, ptr %t4891
  store i64 %r4892, ptr %t4893
  %r4894 = load i64, ptr %t4893
  store i64 %r4894, ptr %t4895
  %r4896 = load i64, ptr %t4895
  %r4897 = call i64 @rt_peek(i64 %r4896)
  store i64 %r4897, ptr %t4898
  %r4899 = load i64, ptr %t4898
  store i64 %r4899, ptr %t4900
  %r4901 = load i64, ptr %t4893
  store i64 %r4901, ptr %t4902
  %r4903 = load i64, ptr %t4902
  %r4904 = load i64, ptr %t4900
  store i64 %r4904, ptr %t4905
  store i64 1, ptr %t4906
  %r4907 = load i64, ptr %t4905
  %r4908 = load i64, ptr %t4906
  %r4909 = call i64 @rt_wadd(i64 %r4907, i64 %r4908, i64 7)
  store i64 %r4909, ptr %t4910
  %r4911 = load i64, ptr %t4910
  %r4912 = call i64 @rt_vec_room(i64 %r4903,i64 %r4911)
  store i64 %r4912, ptr %t4913
  %r4914 = load i64, ptr %t4893
  store i64 %r4914, ptr %t4915
  %r4916 = load i64, ptr %t4915
  store i64 2, ptr %t4917
  %r4918 = load i64, ptr %t4917
  %r4919 = call i64 @rt_at(i64 %r4916,i64 %r4918)
  store i64 %r4919, ptr %t4920
  %r4921 = load i64, ptr %t4920
  %r4922 = call i64 @rt_peek(i64 %r4921)
  store i64 %r4922, ptr %t4923
  %r4924 = load i64, ptr %t4923
  %r4925 = load i64, ptr %t4900
  store i64 %r4925, ptr %t4926
  %r4927 = load i64, ptr %t4926
  %r4928 = call i64 @rt_at(i64 %r4924,i64 %r4927)
  store i64 %r4928, ptr %t4929
  %r4930 = load i64, ptr %t4929
  %r4931 = load i64, ptr %t4886
  store i64 %r4931, ptr %t4932
  %r4933 = load i64, ptr %t4932
  %r4934 = call i64 @rt_poke(i64 %r4930,i64 %r4933)
  store i64 %r4934, ptr %t4935
  %r4936 = load i64, ptr %t4893
  store i64 %r4936, ptr %t4937
  %r4938 = load i64, ptr %t4937
  %r4939 = load i64, ptr %t4900
  store i64 %r4939, ptr %t4940
  store i64 1, ptr %t4941
  %r4942 = load i64, ptr %t4940
  %r4943 = load i64, ptr %t4941
  %r4944 = call i64 @rt_wadd(i64 %r4942, i64 %r4943, i64 7)
  store i64 %r4944, ptr %t4945
  %r4946 = load i64, ptr %t4945
  %r4947 = call i64 @rt_poke(i64 %r4938,i64 %r4946)
  store i64 %r4947, ptr %t4948
  store i64 0, ptr %t4949
  %r4950 = load i64, ptr %t4949
  ret i64 %r4950
}
define i64 @rt_oob(i64 %a125) {
entry:
  %t4951 = alloca i64
  %t4953 = alloca i64
  %t4955 = alloca i64
  %t4957 = alloca i64
  %t4960 = alloca i64
  %t4962 = alloca i64
  store i64 %a125, ptr %t4951
  %r4952 = call i64 @rt_m_prefix()
  store i64 %r4952, ptr %t4953
  %r4954 = call i64 @rt_m_oob()
  store i64 %r4954, ptr %t4955
  %r4956 = load i64, ptr %t4951
  store i64 %r4956, ptr %t4957
  %r4958 = load i64, ptr %t4957
  %r4959 = call i64 @rt_err_int(i64 %r4958)
  store i64 %r4959, ptr %t4960
  %r4961 = call i64 @rt_die()
  store i64 %r4961, ptr %t4962
  %r4963 = load i64, ptr %t4962
  ret i64 %r4963
}
define i64 @rt_vec_get(i64 %a126,i64 %a127) {
entry:
  %t4964 = alloca i64
  %t4965 = alloca i64
  %t4967 = alloca i64
  %t4970 = alloca i64
  %t4972 = alloca i64
  %t4974 = alloca i64
  %t4975 = alloca i64
  %t4980 = alloca i64
  %t4982 = alloca i64
  %t4988 = alloca i64
  %t4990 = alloca i64
  %t4993 = alloca i64
  %t4998 = alloca i64
  %t5007 = alloca i64
  %t5010 = alloca i64
  %t5013 = alloca i64
  %t5002 = alloca i64
  %t5015 = alloca i64
  %t5017 = alloca i64
  %t5020 = alloca i64
  %t5023 = alloca i64
  %t5026 = alloca i64
  %t5029 = alloca i64
  %t5032 = alloca i64
  store i64 %a126, ptr %t4964
  store i64 %a127, ptr %t4965
  %r4966 = load i64, ptr %t4964
  store i64 %r4966, ptr %t4967
  %r4968 = load i64, ptr %t4967
  %r4969 = call i64 @rt_vec_obj(i64 %r4968)
  store i64 %r4969, ptr %t4970
  %r4971 = load i64, ptr %t4970
  store i64 %r4971, ptr %t4972
  %r4973 = load i64, ptr %t4965
  store i64 %r4973, ptr %t4974
  store i64 0, ptr %t4975
  %r4976 = load i64, ptr %t4974
  %r4977 = load i64, ptr %t4975
  %r4978 = icmp slt i64 %r4976, %r4977
  %r4979 = zext i1 %r4978 to i64
  store i64 %r4979, ptr %t4980
  %r4981 = load i64, ptr %t4980
  store i64 %r4981, ptr %t4982
  %r4983 = load i64, ptr %t4982
  %r4984 = icmp ne i64 %r4983, 0
  br i1 %r4984, label %L4986, label %L4985
L4985:
  %r4987 = load i64, ptr %t4965
  store i64 %r4987, ptr %t4988
  %r4989 = load i64, ptr %t4972
  store i64 %r4989, ptr %t4990
  %r4991 = load i64, ptr %t4990
  %r4992 = call i64 @rt_peek(i64 %r4991)
  store i64 %r4992, ptr %t4993
  %r4994 = load i64, ptr %t4988
  %r4995 = load i64, ptr %t4993
  %r4996 = icmp sge i64 %r4994, %r4995
  %r4997 = zext i1 %r4996 to i64
  store i64 %r4997, ptr %t4998
  %r4999 = load i64, ptr %t4998
  store i64 %r4999, ptr %t4982
  br label %L4986
L4986:
  %r5000 = load i64, ptr %t4982
  %r5001 = icmp ne i64 %r5000, 0
  store i64 zeroinitializer, ptr %t5002
  br i1 %r5001, label %L5003, label %L5005
L5003:
  %r5006 = load i64, ptr %t4972
  store i64 %r5006, ptr %t5007
  %r5008 = load i64, ptr %t5007
  %r5009 = call i64 @rt_peek(i64 %r5008)
  store i64 %r5009, ptr %t5010
  %r5011 = load i64, ptr %t5010
  %r5012 = call i64 @rt_oob(i64 %r5011)
  store i64 %r5012, ptr %t5013
  store i64 0, ptr %t5002
  br label %L5005
L5005:
  %r5014 = load i64, ptr %t4972
  store i64 %r5014, ptr %t5015
  %r5016 = load i64, ptr %t5015
  store i64 2, ptr %t5017
  %r5018 = load i64, ptr %t5017
  %r5019 = call i64 @rt_at(i64 %r5016,i64 %r5018)
  store i64 %r5019, ptr %t5020
  %r5021 = load i64, ptr %t5020
  %r5022 = call i64 @rt_peek(i64 %r5021)
  store i64 %r5022, ptr %t5023
  %r5024 = load i64, ptr %t5023
  %r5025 = load i64, ptr %t4965
  store i64 %r5025, ptr %t5026
  %r5027 = load i64, ptr %t5026
  %r5028 = call i64 @rt_at(i64 %r5024,i64 %r5027)
  store i64 %r5028, ptr %t5029
  %r5030 = load i64, ptr %t5029
  %r5031 = call i64 @rt_peek(i64 %r5030)
  store i64 %r5031, ptr %t5032
  %r5033 = load i64, ptr %t5032
  ret i64 %r5033
}
define i64 @rt_vec_set(i64 %a128,i64 %a129,i64 %a130) {
entry:
  %t5034 = alloca i64
  %t5035 = alloca i64
  %t5036 = alloca i64
  %t5038 = alloca i64
  %t5041 = alloca i64
  %t5043 = alloca i64
  %t5045 = alloca i64
  %t5046 = alloca i64
  %t5051 = alloca i64
  %t5053 = alloca i64
  %t5059 = alloca i64
  %t5061 = alloca i64
  %t5064 = alloca i64
  %t5069 = alloca i64
  %t5078 = alloca i64
  %t5081 = alloca i64
  %t5084 = alloca i64
  %t5073 = alloca i64
  %t5086 = alloca i64
  %t5088 = alloca i64
  %t5091 = alloca i64
  %t5094 = alloca i64
  %t5097 = alloca i64
  %t5100 = alloca i64
  %t5103 = alloca i64
  %t5106 = alloca i64
  %t5107 = alloca i64
  store i64 %a128, ptr %t5034
  store i64 %a129, ptr %t5035
  store i64 %a130, ptr %t5036
  %r5037 = load i64, ptr %t5034
  store i64 %r5037, ptr %t5038
  %r5039 = load i64, ptr %t5038
  %r5040 = call i64 @rt_vec_obj(i64 %r5039)
  store i64 %r5040, ptr %t5041
  %r5042 = load i64, ptr %t5041
  store i64 %r5042, ptr %t5043
  %r5044 = load i64, ptr %t5035
  store i64 %r5044, ptr %t5045
  store i64 0, ptr %t5046
  %r5047 = load i64, ptr %t5045
  %r5048 = load i64, ptr %t5046
  %r5049 = icmp slt i64 %r5047, %r5048
  %r5050 = zext i1 %r5049 to i64
  store i64 %r5050, ptr %t5051
  %r5052 = load i64, ptr %t5051
  store i64 %r5052, ptr %t5053
  %r5054 = load i64, ptr %t5053
  %r5055 = icmp ne i64 %r5054, 0
  br i1 %r5055, label %L5057, label %L5056
L5056:
  %r5058 = load i64, ptr %t5035
  store i64 %r5058, ptr %t5059
  %r5060 = load i64, ptr %t5043
  store i64 %r5060, ptr %t5061
  %r5062 = load i64, ptr %t5061
  %r5063 = call i64 @rt_peek(i64 %r5062)
  store i64 %r5063, ptr %t5064
  %r5065 = load i64, ptr %t5059
  %r5066 = load i64, ptr %t5064
  %r5067 = icmp sge i64 %r5065, %r5066
  %r5068 = zext i1 %r5067 to i64
  store i64 %r5068, ptr %t5069
  %r5070 = load i64, ptr %t5069
  store i64 %r5070, ptr %t5053
  br label %L5057
L5057:
  %r5071 = load i64, ptr %t5053
  %r5072 = icmp ne i64 %r5071, 0
  store i64 zeroinitializer, ptr %t5073
  br i1 %r5072, label %L5074, label %L5076
L5074:
  %r5077 = load i64, ptr %t5043
  store i64 %r5077, ptr %t5078
  %r5079 = load i64, ptr %t5078
  %r5080 = call i64 @rt_peek(i64 %r5079)
  store i64 %r5080, ptr %t5081
  %r5082 = load i64, ptr %t5081
  %r5083 = call i64 @rt_oob(i64 %r5082)
  store i64 %r5083, ptr %t5084
  store i64 0, ptr %t5073
  br label %L5076
L5076:
  %r5085 = load i64, ptr %t5043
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
  %r5096 = load i64, ptr %t5035
  store i64 %r5096, ptr %t5097
  %r5098 = load i64, ptr %t5097
  %r5099 = call i64 @rt_at(i64 %r5095,i64 %r5098)
  store i64 %r5099, ptr %t5100
  %r5101 = load i64, ptr %t5100
  %r5102 = load i64, ptr %t5036
  store i64 %r5102, ptr %t5103
  %r5104 = load i64, ptr %t5103
  %r5105 = call i64 @rt_poke(i64 %r5101,i64 %r5104)
  store i64 %r5105, ptr %t5106
  store i64 0, ptr %t5107
  %r5108 = load i64, ptr %t5107
  ret i64 %r5108
}
define i64 @rt_vec_pushk(i64 %a131,i64 %a132,i64 %a133) {
entry:
  %t5109 = alloca i64
  %t5110 = alloca i64
  %t5111 = alloca i64
  %t5113 = alloca i64
  %t5116 = alloca i64
  %t5118 = alloca i64
  %t5121 = alloca i64
  %t5124 = alloca i64
  %t5127 = alloca i64
  %t5129 = alloca i64
  %t5132 = alloca i64
  %t5135 = alloca i64
  store i64 %a131, ptr %t5109
  store i64 %a132, ptr %t5110
  store i64 %a133, ptr %t5111
  %r5112 = load i64, ptr %t5109
  store i64 %r5112, ptr %t5113
  %r5114 = load i64, ptr %t5113
  %r5115 = call i64 @rt_vec_obj(i64 %r5114)
  store i64 %r5115, ptr %t5116
  %r5117 = load i64, ptr %t5116
  store i64 3, ptr %t5118
  %r5119 = load i64, ptr %t5118
  %r5120 = call i64 @rt_at(i64 %r5117,i64 %r5119)
  store i64 %r5120, ptr %t5121
  %r5122 = load i64, ptr %t5121
  %r5123 = load i64, ptr %t5111
  store i64 %r5123, ptr %t5124
  %r5125 = load i64, ptr %t5124
  %r5126 = call i64 @rt_poke(i64 %r5122,i64 %r5125)
  store i64 %r5126, ptr %t5127
  %r5128 = load i64, ptr %t5109
  store i64 %r5128, ptr %t5129
  %r5130 = load i64, ptr %t5129
  %r5131 = load i64, ptr %t5110
  store i64 %r5131, ptr %t5132
  %r5133 = load i64, ptr %t5132
  %r5134 = call i64 @rt_vec_push(i64 %r5130,i64 %r5133)
  store i64 %r5134, ptr %t5135
  %r5136 = load i64, ptr %t5135
  ret i64 %r5136
}
define i64 @rt_vec_set_own(i64 %a134,i64 %a135,i64 %a136,i64 %a137) {
entry:
  %t5137 = alloca i64
  %t5138 = alloca i64
  %t5139 = alloca i64
  %t5140 = alloca i64
  %t5142 = alloca i64
  %t5145 = alloca i64
  %t5147 = alloca i64
  %t5149 = alloca i64
  %t5150 = alloca i64
  %t5155 = alloca i64
  %t5157 = alloca i64
  %t5163 = alloca i64
  %t5165 = alloca i64
  %t5168 = alloca i64
  %t5173 = alloca i64
  %t5182 = alloca i64
  %t5185 = alloca i64
  %t5188 = alloca i64
  %t5177 = alloca i64
  %t5190 = alloca i64
  %t5192 = alloca i64
  %t5195 = alloca i64
  %t5198 = alloca i64
  %t5201 = alloca i64
  %t5203 = alloca i64
  %t5205 = alloca i64
  %t5208 = alloca i64
  %t5211 = alloca i64
  %t5214 = alloca i64
  %t5217 = alloca i64
  %t5219 = alloca i64
  %t5221 = alloca i64
  %t5224 = alloca i64
  %t5232 = alloca i64
  %t5235 = alloca i64
  %t5238 = alloca i64
  %t5240 = alloca i64
  %t5243 = alloca i64
  %t5246 = alloca i64
  %t5249 = alloca i64
  %t5227 = alloca i64
  %t5250 = alloca i64
  store i64 %a134, ptr %t5137
  store i64 %a135, ptr %t5138
  store i64 %a136, ptr %t5139
  store i64 %a137, ptr %t5140
  %r5141 = load i64, ptr %t5137
  store i64 %r5141, ptr %t5142
  %r5143 = load i64, ptr %t5142
  %r5144 = call i64 @rt_vec_obj(i64 %r5143)
  store i64 %r5144, ptr %t5145
  %r5146 = load i64, ptr %t5145
  store i64 %r5146, ptr %t5147
  %r5148 = load i64, ptr %t5138
  store i64 %r5148, ptr %t5149
  store i64 0, ptr %t5150
  %r5151 = load i64, ptr %t5149
  %r5152 = load i64, ptr %t5150
  %r5153 = icmp slt i64 %r5151, %r5152
  %r5154 = zext i1 %r5153 to i64
  store i64 %r5154, ptr %t5155
  %r5156 = load i64, ptr %t5155
  store i64 %r5156, ptr %t5157
  %r5158 = load i64, ptr %t5157
  %r5159 = icmp ne i64 %r5158, 0
  br i1 %r5159, label %L5161, label %L5160
L5160:
  %r5162 = load i64, ptr %t5138
  store i64 %r5162, ptr %t5163
  %r5164 = load i64, ptr %t5147
  store i64 %r5164, ptr %t5165
  %r5166 = load i64, ptr %t5165
  %r5167 = call i64 @rt_peek(i64 %r5166)
  store i64 %r5167, ptr %t5168
  %r5169 = load i64, ptr %t5163
  %r5170 = load i64, ptr %t5168
  %r5171 = icmp sge i64 %r5169, %r5170
  %r5172 = zext i1 %r5171 to i64
  store i64 %r5172, ptr %t5173
  %r5174 = load i64, ptr %t5173
  store i64 %r5174, ptr %t5157
  br label %L5161
L5161:
  %r5175 = load i64, ptr %t5157
  %r5176 = icmp ne i64 %r5175, 0
  store i64 zeroinitializer, ptr %t5177
  br i1 %r5176, label %L5178, label %L5180
L5178:
  %r5181 = load i64, ptr %t5147
  store i64 %r5181, ptr %t5182
  %r5183 = load i64, ptr %t5182
  %r5184 = call i64 @rt_peek(i64 %r5183)
  store i64 %r5184, ptr %t5185
  %r5186 = load i64, ptr %t5185
  %r5187 = call i64 @rt_oob(i64 %r5186)
  store i64 %r5187, ptr %t5188
  store i64 0, ptr %t5177
  br label %L5180
L5180:
  %r5189 = load i64, ptr %t5147
  store i64 %r5189, ptr %t5190
  %r5191 = load i64, ptr %t5190
  store i64 3, ptr %t5192
  %r5193 = load i64, ptr %t5192
  %r5194 = call i64 @rt_at(i64 %r5191,i64 %r5193)
  store i64 %r5194, ptr %t5195
  %r5196 = load i64, ptr %t5195
  %r5197 = load i64, ptr %t5140
  store i64 %r5197, ptr %t5198
  %r5199 = load i64, ptr %t5198
  %r5200 = call i64 @rt_poke(i64 %r5196,i64 %r5199)
  store i64 %r5200, ptr %t5201
  %r5202 = load i64, ptr %t5147
  store i64 %r5202, ptr %t5203
  %r5204 = load i64, ptr %t5203
  store i64 2, ptr %t5205
  %r5206 = load i64, ptr %t5205
  %r5207 = call i64 @rt_at(i64 %r5204,i64 %r5206)
  store i64 %r5207, ptr %t5208
  %r5209 = load i64, ptr %t5208
  %r5210 = call i64 @rt_peek(i64 %r5209)
  store i64 %r5210, ptr %t5211
  %r5212 = load i64, ptr %t5211
  %r5213 = load i64, ptr %t5138
  store i64 %r5213, ptr %t5214
  %r5215 = load i64, ptr %t5214
  %r5216 = call i64 @rt_at(i64 %r5212,i64 %r5215)
  store i64 %r5216, ptr %t5217
  %r5218 = load i64, ptr %t5217
  store i64 %r5218, ptr %t5219
  %r5220 = load i64, ptr %t5140
  store i64 %r5220, ptr %t5221
  %r5222 = load i64, ptr %t5221
  %r5223 = call i64 @rt_plain(i64 %r5222)
  store i64 %r5223, ptr %t5224
  %r5225 = load i64, ptr %t5224
  %r5226 = icmp ne i64 %r5225, 0
  store i64 zeroinitializer, ptr %t5227
  br i1 %r5226, label %L5228, label %L5229
L5228:
  %r5231 = load i64, ptr %t5219
  store i64 %r5231, ptr %t5232
  %r5233 = load i64, ptr %t5232
  %r5234 = load i64, ptr %t5139
  store i64 %r5234, ptr %t5235
  %r5236 = load i64, ptr %t5235
  %r5237 = call i64 @rt_poke(i64 %r5233,i64 %r5236)
  store i64 %r5237, ptr %t5238
  store i64 0, ptr %t5227
  br label %L5230
L5229:
  %r5239 = load i64, ptr %t5219
  store i64 %r5239, ptr %t5240
  %r5241 = load i64, ptr %t5240
  %r5242 = load i64, ptr %t5139
  store i64 %r5242, ptr %t5243
  %r5244 = load i64, ptr %t5243
  %r5245 = load i64, ptr %t5140
  store i64 %r5245, ptr %t5246
  %r5247 = load i64, ptr %t5246
  %r5248 = call i64 @rt_vec_replace(i64 %r5241,i64 %r5244,i64 %r5247)
  store i64 %r5248, ptr %t5249
  store i64 0, ptr %t5227
  br label %L5230
L5230:
  store i64 0, ptr %t5250
  %r5251 = load i64, ptr %t5250
  ret i64 %r5251
}
define i64 @rt_vec_replace(i64 %a138,i64 %a139,i64 %a140) {
entry:
  %t5252 = alloca i64
  %t5253 = alloca i64
  %t5254 = alloca i64
  %t5256 = alloca i64
  %t5259 = alloca i64
  %t5261 = alloca i64
  %t5263 = alloca i64
  %t5266 = alloca i64
  %t5269 = alloca i64
  %t5271 = alloca i64
  %t5274 = alloca i64
  %t5277 = alloca i64
  store i64 %a138, ptr %t5252
  store i64 %a139, ptr %t5253
  store i64 %a140, ptr %t5254
  %r5255 = load i64, ptr %t5252
  store i64 %r5255, ptr %t5256
  %r5257 = load i64, ptr %t5256
  %r5258 = call i64 @rt_peek(i64 %r5257)
  store i64 %r5258, ptr %t5259
  %r5260 = load i64, ptr %t5259
  store i64 %r5260, ptr %t5261
  %r5262 = load i64, ptr %t5252
  store i64 %r5262, ptr %t5263
  %r5264 = load i64, ptr %t5263
  %r5265 = load i64, ptr %t5253
  store i64 %r5265, ptr %t5266
  %r5267 = load i64, ptr %t5266
  %r5268 = call i64 @rt_poke(i64 %r5264,i64 %r5267)
  store i64 %r5268, ptr %t5269
  %r5270 = load i64, ptr %t5254
  store i64 %r5270, ptr %t5271
  %r5272 = load i64, ptr %t5271
  %r5273 = load i64, ptr %t5261
  store i64 %r5273, ptr %t5274
  %r5275 = load i64, ptr %t5274
  %r5276 = call i64 @rt_vec_drop_elem(i64 %r5272,i64 %r5275)
  store i64 %r5276, ptr %t5277
  ret i64 0
}
define i64 @rt_vec_repeat(i64 %a141,i64 %a142,i64 %a143,i64 %a144) {
entry:
  %t5278 = alloca i64
  %t5279 = alloca i64
  %t5280 = alloca i64
  %t5281 = alloca i64
  %t5283 = alloca i64
  %t5284 = alloca i64
  %t5289 = alloca i64
  %t5297 = alloca i64
  %t5300 = alloca i64
  %t5303 = alloca i64
  %t5304 = alloca i64
  %t5292 = alloca i64
  %t5308 = alloca i64
  %t5311 = alloca i64
  %t5314 = alloca i64
  %t5317 = alloca i64
  %t5319 = alloca i64
  %t5322 = alloca i64
  %t5324 = alloca i64
  %t5330 = alloca i64
  %t5331 = alloca i64
  %t5336 = alloca i64
  %t5345 = alloca i64
  %t5348 = alloca i64
  %t5350 = alloca i64
  %t5352 = alloca i64
  %t5355 = alloca i64
  %t5357 = alloca i64
  %t5359 = alloca i64
  %t5360 = alloca i64
  %t5364 = alloca i64
  %t5366 = alloca i64
  %t5367 = alloca i64
  %t5371 = alloca i64
  %t5373 = alloca i64
  %t5377 = alloca i64
  %t5382 = alloca i64
  %t5390 = alloca i64
  %t5385 = alloca i64
  %t5392 = alloca i64
  %t5394 = alloca i64
  %t5398 = alloca i64
  %t5399 = alloca i64
  %t5403 = alloca i64
  %t5405 = alloca i64
  %t5407 = alloca i64
  %t5410 = alloca i64
  %t5413 = alloca i64
  %t5415 = alloca i64
  %t5417 = alloca i64
  %t5420 = alloca i64
  %t5423 = alloca i64
  %t5425 = alloca i64
  %t5427 = alloca i64
  %t5429 = alloca i64
  %t5434 = alloca i64
  %t5436 = alloca i64
  %t5441 = alloca i64
  %t5445 = alloca i64
  %t5448 = alloca i64
  %t5451 = alloca i64
  %t5454 = alloca i64
  %t5457 = alloca i64
  %t5458 = alloca i64
  %t5462 = alloca i64
  %t5465 = alloca i64
  %t5468 = alloca i64
  %t5471 = alloca i64
  %t5472 = alloca i64
  %t5340 = alloca i64
  %t5475 = alloca i64
  %t5477 = alloca i64
  %t5482 = alloca i64
  %t5484 = alloca i64
  %t5489 = alloca i64
  %t5493 = alloca i64
  %t5496 = alloca i64
  %t5499 = alloca i64
  %t5502 = alloca i64
  %t5505 = alloca i64
  %t5506 = alloca i64
  %t5510 = alloca i64
  %t5512 = alloca i64
  store i64 %a141, ptr %t5278
  store i64 %a142, ptr %t5279
  store i64 %a143, ptr %t5280
  store i64 %a144, ptr %t5281
  %r5282 = load i64, ptr %t5281
  store i64 %r5282, ptr %t5283
  store i64 0, ptr %t5284
  %r5285 = load i64, ptr %t5283
  %r5286 = load i64, ptr %t5284
  %r5287 = icmp sle i64 %r5285, %r5286
  %r5288 = zext i1 %r5287 to i64
  store i64 %r5288, ptr %t5289
  %r5290 = load i64, ptr %t5289
  %r5291 = icmp ne i64 %r5290, 0
  store i64 zeroinitializer, ptr %t5292
  br i1 %r5291, label %L5293, label %L5295
L5293:
  %r5296 = load i64, ptr %t5280
  store i64 %r5296, ptr %t5297
  %r5298 = load i64, ptr %t5297
  %r5299 = load i64, ptr %t5279
  store i64 %r5299, ptr %t5300
  %r5301 = load i64, ptr %t5300
  %r5302 = call i64 @rt_vec_drop_elem(i64 %r5298,i64 %r5301)
  store i64 %r5302, ptr %t5303
  store i64 0, ptr %t5304
  %r5305 = load i64, ptr %t5304
  ret i64 %r5305
L5306:
  store i64 0, ptr %t5292
  br label %L5295
L5295:
  %r5307 = load i64, ptr %t5278
  store i64 %r5307, ptr %t5308
  %r5309 = load i64, ptr %t5308
  %r5310 = load i64, ptr %t5279
  store i64 %r5310, ptr %t5311
  %r5312 = load i64, ptr %t5311
  %r5313 = load i64, ptr %t5280
  store i64 %r5313, ptr %t5314
  %r5315 = load i64, ptr %t5314
  %r5316 = call i64 @rt_vec_pushk(i64 %r5309,i64 %r5312,i64 %r5315)
  store i64 %r5316, ptr %t5317
  %r5318 = load i64, ptr %t5280
  store i64 %r5318, ptr %t5319
  %r5320 = load i64, ptr %t5319
  %r5321 = call i64 @rt_plain(i64 %r5320)
  store i64 %r5321, ptr %t5322
  %r5323 = load i64, ptr %t5322
  store i64 %r5323, ptr %t5324
  %r5325 = load i64, ptr %t5324
  %r5326 = icmp ne i64 %r5325, 0
  br i1 %r5326, label %L5327, label %L5328
L5327:
  %r5329 = load i64, ptr %t5281
  store i64 %r5329, ptr %t5330
  store i64 1, ptr %t5331
  %r5332 = load i64, ptr %t5330
  %r5333 = load i64, ptr %t5331
  %r5334 = icmp sgt i64 %r5332, %r5333
  %r5335 = zext i1 %r5334 to i64
  store i64 %r5335, ptr %t5336
  %r5337 = load i64, ptr %t5336
  store i64 %r5337, ptr %t5324
  br label %L5328
L5328:
  %r5338 = load i64, ptr %t5324
  %r5339 = icmp ne i64 %r5338, 0
  store i64 zeroinitializer, ptr %t5340
  br i1 %r5339, label %L5341, label %L5343
L5341:
  %r5344 = load i64, ptr %t5278
  store i64 %r5344, ptr %t5345
  %r5346 = load i64, ptr %t5345
  %r5347 = call i64 @rt_vec_obj(i64 %r5346)
  store i64 %r5347, ptr %t5348
  %r5349 = load i64, ptr %t5348
  store i64 %r5349, ptr %t5350
  %r5351 = load i64, ptr %t5350
  store i64 %r5351, ptr %t5352
  %r5353 = load i64, ptr %t5352
  %r5354 = call i64 @rt_peek(i64 %r5353)
  store i64 %r5354, ptr %t5355
  %r5356 = load i64, ptr %t5355
  store i64 %r5356, ptr %t5357
  %r5358 = load i64, ptr %t5281
  store i64 %r5358, ptr %t5359
  store i64 1, ptr %t5360
  %r5361 = load i64, ptr %t5359
  %r5362 = load i64, ptr %t5360
  %r5363 = call i64 @rt_wsub(i64 %r5361, i64 %r5362, i64 7)
  store i64 %r5363, ptr %t5364
  %r5365 = call i64 @rt_max_word()
  store i64 %r5365, ptr %t5366
  store i64 8, ptr %t5367
  %r5368 = load i64, ptr %t5366
  %r5369 = load i64, ptr %t5367
  %r5370 = call i64 @rt_wquotient(i64 %r5368, i64 %r5369, i64 7)
  store i64 %r5370, ptr %t5371
  %r5372 = load i64, ptr %t5357
  store i64 %r5372, ptr %t5373
  %r5374 = load i64, ptr %t5371
  %r5375 = load i64, ptr %t5373
  %r5376 = call i64 @rt_wsub(i64 %r5374, i64 %r5375, i64 7)
  store i64 %r5376, ptr %t5377
  %r5378 = load i64, ptr %t5364
  %r5379 = load i64, ptr %t5377
  %r5380 = icmp sgt i64 %r5378, %r5379
  %r5381 = zext i1 %r5380 to i64
  store i64 %r5381, ptr %t5382
  %r5383 = load i64, ptr %t5382
  %r5384 = icmp ne i64 %r5383, 0
  store i64 zeroinitializer, ptr %t5385
  br i1 %r5384, label %L5386, label %L5388
L5386:
  %r5389 = call i64 @rt_sv_fail()
  store i64 %r5389, ptr %t5390
  store i64 0, ptr %t5385
  br label %L5388
L5388:
  %r5391 = load i64, ptr %t5357
  store i64 %r5391, ptr %t5392
  %r5393 = load i64, ptr %t5281
  store i64 %r5393, ptr %t5394
  %r5395 = load i64, ptr %t5392
  %r5396 = load i64, ptr %t5394
  %r5397 = call i64 @rt_wadd(i64 %r5395, i64 %r5396, i64 7)
  store i64 %r5397, ptr %t5398
  store i64 1, ptr %t5399
  %r5400 = load i64, ptr %t5398
  %r5401 = load i64, ptr %t5399
  %r5402 = call i64 @rt_wsub(i64 %r5400, i64 %r5401, i64 7)
  store i64 %r5402, ptr %t5403
  %r5404 = load i64, ptr %t5403
  store i64 %r5404, ptr %t5405
  %r5406 = load i64, ptr %t5350
  store i64 %r5406, ptr %t5407
  %r5408 = load i64, ptr %t5407
  %r5409 = load i64, ptr %t5405
  store i64 %r5409, ptr %t5410
  %r5411 = load i64, ptr %t5410
  %r5412 = call i64 @rt_vec_room(i64 %r5408,i64 %r5411)
  store i64 %r5412, ptr %t5413
  %r5414 = load i64, ptr %t5350
  store i64 %r5414, ptr %t5415
  %r5416 = load i64, ptr %t5415
  store i64 2, ptr %t5417
  %r5418 = load i64, ptr %t5417
  %r5419 = call i64 @rt_at(i64 %r5416,i64 %r5418)
  store i64 %r5419, ptr %t5420
  %r5421 = load i64, ptr %t5420
  %r5422 = call i64 @rt_peek(i64 %r5421)
  store i64 %r5422, ptr %t5423
  %r5424 = load i64, ptr %t5423
  store i64 %r5424, ptr %t5425
  %r5426 = load i64, ptr %t5357
  store i64 %r5426, ptr %t5427
  %r5428 = load i64, ptr %t5427
  store i64 %r5428, ptr %t5429
  br label %L5430
L5430:
  %r5433 = load i64, ptr %t5429
  store i64 %r5433, ptr %t5434
  %r5435 = load i64, ptr %t5405
  store i64 %r5435, ptr %t5436
  %r5437 = load i64, ptr %t5434
  %r5438 = load i64, ptr %t5436
  %r5439 = icmp slt i64 %r5437, %r5438
  %r5440 = zext i1 %r5439 to i64
  store i64 %r5440, ptr %t5441
  %r5442 = load i64, ptr %t5441
  %r5443 = icmp ne i64 %r5442, 0
  br i1 %r5443, label %L5431, label %L5432
L5431:
  %r5444 = load i64, ptr %t5425
  store i64 %r5444, ptr %t5445
  %r5446 = load i64, ptr %t5445
  %r5447 = load i64, ptr %t5429
  store i64 %r5447, ptr %t5448
  %r5449 = load i64, ptr %t5448
  %r5450 = call i64 @rt_at(i64 %r5446,i64 %r5449)
  store i64 %r5450, ptr %t5451
  %r5452 = load i64, ptr %t5451
  %r5453 = load i64, ptr %t5279
  store i64 %r5453, ptr %t5454
  %r5455 = load i64, ptr %t5454
  %r5456 = call i64 @rt_poke(i64 %r5452,i64 %r5455)
  store i64 %r5456, ptr %t5457
  store i64 1, ptr %t5458
  %r5459 = load i64, ptr %t5429
  %r5460 = load i64, ptr %t5458
  %r5461 = call i64 @rt_wadd(i64 %r5459, i64 %r5460, i64 7)
  store i64 %r5461, ptr %t5462
  %r5463 = load i64, ptr %t5462
  store i64 %r5463, ptr %t5429
  br label %L5430
L5432:
  %r5464 = load i64, ptr %t5350
  store i64 %r5464, ptr %t5465
  %r5466 = load i64, ptr %t5465
  %r5467 = load i64, ptr %t5405
  store i64 %r5467, ptr %t5468
  %r5469 = load i64, ptr %t5468
  %r5470 = call i64 @rt_poke(i64 %r5466,i64 %r5469)
  store i64 %r5470, ptr %t5471
  store i64 0, ptr %t5472
  %r5473 = load i64, ptr %t5472
  ret i64 %r5473
L5474:
  store i64 0, ptr %t5340
  br label %L5343
L5343:
  store i64 1, ptr %t5475
  %r5476 = load i64, ptr %t5475
  store i64 %r5476, ptr %t5477
  br label %L5478
L5478:
  %r5481 = load i64, ptr %t5477
  store i64 %r5481, ptr %t5482
  %r5483 = load i64, ptr %t5281
  store i64 %r5483, ptr %t5484
  %r5485 = load i64, ptr %t5482
  %r5486 = load i64, ptr %t5484
  %r5487 = icmp slt i64 %r5485, %r5486
  %r5488 = zext i1 %r5487 to i64
  store i64 %r5488, ptr %t5489
  %r5490 = load i64, ptr %t5489
  %r5491 = icmp ne i64 %r5490, 0
  br i1 %r5491, label %L5479, label %L5480
L5479:
  %r5492 = load i64, ptr %t5278
  store i64 %r5492, ptr %t5493
  %r5494 = load i64, ptr %t5493
  %r5495 = load i64, ptr %t5280
  store i64 %r5495, ptr %t5496
  %r5497 = load i64, ptr %t5496
  %r5498 = load i64, ptr %t5279
  store i64 %r5498, ptr %t5499
  %r5500 = load i64, ptr %t5499
  %r5501 = call i64 @rt_vec_copy_elem(i64 %r5497,i64 %r5500)
  store i64 %r5501, ptr %t5502
  %r5503 = load i64, ptr %t5502
  %r5504 = call i64 @rt_vec_push(i64 %r5494,i64 %r5503)
  store i64 %r5504, ptr %t5505
  store i64 1, ptr %t5506
  %r5507 = load i64, ptr %t5477
  %r5508 = load i64, ptr %t5506
  %r5509 = call i64 @rt_wadd(i64 %r5507, i64 %r5508, i64 7)
  store i64 %r5509, ptr %t5510
  %r5511 = load i64, ptr %t5510
  store i64 %r5511, ptr %t5477
  br label %L5478
L5480:
  store i64 0, ptr %t5512
  %r5513 = load i64, ptr %t5512
  ret i64 %r5513
}
define i64 @rt_vec_equal(i64 %a145,i64 %a146) {
entry:
  %t5514 = alloca i64
  %t5515 = alloca i64
  %t5517 = alloca i64
  %t5520 = alloca i64
  %t5522 = alloca i64
  %t5524 = alloca i64
  %t5527 = alloca i64
  %t5529 = alloca i64
  %t5531 = alloca i64
  %t5534 = alloca i64
  %t5536 = alloca i64
  %t5538 = alloca i64
  %t5540 = alloca i64
  %t5543 = alloca i64
  %t5548 = alloca i64
  %t5555 = alloca i64
  %t5551 = alloca i64
  %t5559 = alloca i64
  %t5561 = alloca i64
  %t5564 = alloca i64
  %t5567 = alloca i64
  %t5569 = alloca i64
  %t5570 = alloca i64
  %t5572 = alloca i64
  %t5577 = alloca i64
  %t5579 = alloca i64
  %t5584 = alloca i64
  %t5588 = alloca i64
  %t5591 = alloca i64
  %t5593 = alloca i64
  %t5596 = alloca i64
  %t5599 = alloca i64
  %t5602 = alloca i64
  %t5605 = alloca i64
  %t5608 = alloca i64
  %t5610 = alloca i64
  %t5612 = alloca i64
  %t5615 = alloca i64
  %t5617 = alloca i64
  %t5620 = alloca i64
  %t5623 = alloca i64
  %t5626 = alloca i64
  %t5629 = alloca i64
  %t5632 = alloca i64
  %t5634 = alloca i64
  %t5636 = alloca i64
  %t5637 = alloca i64
  %t5642 = alloca i64
  %t5650 = alloca i64
  %t5653 = alloca i64
  %t5656 = alloca i64
  %t5657 = alloca i64
  %t5662 = alloca i64
  %t5669 = alloca i64
  %t5665 = alloca i64
  %t5674 = alloca i64
  %t5676 = alloca i64
  %t5681 = alloca i64
  %t5688 = alloca i64
  %t5684 = alloca i64
  %t5645 = alloca i64
  %t5692 = alloca i64
  %t5696 = alloca i64
  %t5698 = alloca i64
  store i64 %a145, ptr %t5514
  store i64 %a146, ptr %t5515
  %r5516 = load i64, ptr %t5514
  store i64 %r5516, ptr %t5517
  %r5518 = load i64, ptr %t5517
  %r5519 = call i64 @rt_vec_obj(i64 %r5518)
  store i64 %r5519, ptr %t5520
  %r5521 = load i64, ptr %t5520
  store i64 %r5521, ptr %t5522
  %r5523 = load i64, ptr %t5515
  store i64 %r5523, ptr %t5524
  %r5525 = load i64, ptr %t5524
  %r5526 = call i64 @rt_vec_obj(i64 %r5525)
  store i64 %r5526, ptr %t5527
  %r5528 = load i64, ptr %t5527
  store i64 %r5528, ptr %t5529
  %r5530 = load i64, ptr %t5522
  store i64 %r5530, ptr %t5531
  %r5532 = load i64, ptr %t5531
  %r5533 = call i64 @rt_peek(i64 %r5532)
  store i64 %r5533, ptr %t5534
  %r5535 = load i64, ptr %t5534
  store i64 %r5535, ptr %t5536
  %r5537 = load i64, ptr %t5536
  store i64 %r5537, ptr %t5538
  %r5539 = load i64, ptr %t5529
  store i64 %r5539, ptr %t5540
  %r5541 = load i64, ptr %t5540
  %r5542 = call i64 @rt_peek(i64 %r5541)
  store i64 %r5542, ptr %t5543
  %r5544 = load i64, ptr %t5538
  %r5545 = load i64, ptr %t5543
  %r5546 = icmp ne i64 %r5544, %r5545
  %r5547 = zext i1 %r5546 to i64
  store i64 %r5547, ptr %t5548
  %r5549 = load i64, ptr %t5548
  %r5550 = icmp ne i64 %r5549, 0
  store i64 zeroinitializer, ptr %t5551
  br i1 %r5550, label %L5552, label %L5554
L5552:
  store i64 0, ptr %t5555
  %r5556 = load i64, ptr %t5555
  ret i64 %r5556
L5557:
  store i64 0, ptr %t5551
  br label %L5554
L5554:
  %r5558 = load i64, ptr %t5522
  store i64 %r5558, ptr %t5559
  %r5560 = load i64, ptr %t5559
  store i64 3, ptr %t5561
  %r5562 = load i64, ptr %t5561
  %r5563 = call i64 @rt_at(i64 %r5560,i64 %r5562)
  store i64 %r5563, ptr %t5564
  %r5565 = load i64, ptr %t5564
  %r5566 = call i64 @rt_peek(i64 %r5565)
  store i64 %r5566, ptr %t5567
  %r5568 = load i64, ptr %t5567
  store i64 %r5568, ptr %t5569
  store i64 0, ptr %t5570
  %r5571 = load i64, ptr %t5570
  store i64 %r5571, ptr %t5572
  br label %L5573
L5573:
  %r5576 = load i64, ptr %t5572
  store i64 %r5576, ptr %t5577
  %r5578 = load i64, ptr %t5536
  store i64 %r5578, ptr %t5579
  %r5580 = load i64, ptr %t5577
  %r5581 = load i64, ptr %t5579
  %r5582 = icmp slt i64 %r5580, %r5581
  %r5583 = zext i1 %r5582 to i64
  store i64 %r5583, ptr %t5584
  %r5585 = load i64, ptr %t5584
  %r5586 = icmp ne i64 %r5585, 0
  br i1 %r5586, label %L5574, label %L5575
L5574:
  %r5587 = load i64, ptr %t5514
  store i64 %r5587, ptr %t5588
  %r5589 = load i64, ptr %t5588
  %r5590 = call i64 @rt_v_slot(i64 %r5589)
  store i64 %r5590, ptr %t5591
  %r5592 = load i64, ptr %t5591
  store i64 2, ptr %t5593
  %r5594 = load i64, ptr %t5593
  %r5595 = call i64 @rt_at(i64 %r5592,i64 %r5594)
  store i64 %r5595, ptr %t5596
  %r5597 = load i64, ptr %t5596
  %r5598 = call i64 @rt_peek(i64 %r5597)
  store i64 %r5598, ptr %t5599
  %r5600 = load i64, ptr %t5599
  %r5601 = load i64, ptr %t5572
  store i64 %r5601, ptr %t5602
  %r5603 = load i64, ptr %t5602
  %r5604 = call i64 @rt_at(i64 %r5600,i64 %r5603)
  store i64 %r5604, ptr %t5605
  %r5606 = load i64, ptr %t5605
  %r5607 = call i64 @rt_peek(i64 %r5606)
  store i64 %r5607, ptr %t5608
  %r5609 = load i64, ptr %t5608
  store i64 %r5609, ptr %t5610
  %r5611 = load i64, ptr %t5515
  store i64 %r5611, ptr %t5612
  %r5613 = load i64, ptr %t5612
  %r5614 = call i64 @rt_v_slot(i64 %r5613)
  store i64 %r5614, ptr %t5615
  %r5616 = load i64, ptr %t5615
  store i64 2, ptr %t5617
  %r5618 = load i64, ptr %t5617
  %r5619 = call i64 @rt_at(i64 %r5616,i64 %r5618)
  store i64 %r5619, ptr %t5620
  %r5621 = load i64, ptr %t5620
  %r5622 = call i64 @rt_peek(i64 %r5621)
  store i64 %r5622, ptr %t5623
  %r5624 = load i64, ptr %t5623
  %r5625 = load i64, ptr %t5572
  store i64 %r5625, ptr %t5626
  %r5627 = load i64, ptr %t5626
  %r5628 = call i64 @rt_at(i64 %r5624,i64 %r5627)
  store i64 %r5628, ptr %t5629
  %r5630 = load i64, ptr %t5629
  %r5631 = call i64 @rt_peek(i64 %r5630)
  store i64 %r5631, ptr %t5632
  %r5633 = load i64, ptr %t5632
  store i64 %r5633, ptr %t5634
  %r5635 = load i64, ptr %t5569
  store i64 %r5635, ptr %t5636
  store i64 1000000, ptr %t5637
  %r5638 = load i64, ptr %t5636
  %r5639 = load i64, ptr %t5637
  %r5640 = icmp sge i64 %r5638, %r5639
  %r5641 = zext i1 %r5640 to i64
  store i64 %r5641, ptr %t5642
  %r5643 = load i64, ptr %t5642
  %r5644 = icmp ne i64 %r5643, 0
  store i64 zeroinitializer, ptr %t5645
  br i1 %r5644, label %L5646, label %L5647
L5646:
  %r5649 = load i64, ptr %t5610
  store i64 %r5649, ptr %t5650
  %r5651 = load i64, ptr %t5650
  %r5652 = load i64, ptr %t5634
  store i64 %r5652, ptr %t5653
  %r5654 = load i64, ptr %t5653
  %r5655 = call i64 @rt_vec_equal(i64 %r5651,i64 %r5654)
  store i64 %r5655, ptr %t5656
  store i64 0, ptr %t5657
  %r5658 = load i64, ptr %t5656
  %r5659 = load i64, ptr %t5657
  %r5660 = icmp eq i64 %r5658, %r5659
  %r5661 = zext i1 %r5660 to i64
  store i64 %r5661, ptr %t5662
  %r5663 = load i64, ptr %t5662
  %r5664 = icmp ne i64 %r5663, 0
  store i64 zeroinitializer, ptr %t5665
  br i1 %r5664, label %L5666, label %L5668
L5666:
  store i64 0, ptr %t5669
  %r5670 = load i64, ptr %t5669
  ret i64 %r5670
L5671:
  store i64 0, ptr %t5665
  br label %L5668
L5668:
  %r5672 = load i64, ptr %t5665
  store i64 %r5672, ptr %t5645
  br label %L5648
L5647:
  %r5673 = load i64, ptr %t5610
  store i64 %r5673, ptr %t5674
  %r5675 = load i64, ptr %t5634
  store i64 %r5675, ptr %t5676
  %r5677 = load i64, ptr %t5674
  %r5678 = load i64, ptr %t5676
  %r5679 = icmp ne i64 %r5677, %r5678
  %r5680 = zext i1 %r5679 to i64
  store i64 %r5680, ptr %t5681
  %r5682 = load i64, ptr %t5681
  %r5683 = icmp ne i64 %r5682, 0
  store i64 zeroinitializer, ptr %t5684
  br i1 %r5683, label %L5685, label %L5687
L5685:
  store i64 0, ptr %t5688
  %r5689 = load i64, ptr %t5688
  ret i64 %r5689
L5690:
  store i64 0, ptr %t5684
  br label %L5687
L5687:
  %r5691 = load i64, ptr %t5684
  store i64 %r5691, ptr %t5645
  br label %L5648
L5648:
  store i64 1, ptr %t5692
  %r5693 = load i64, ptr %t5572
  %r5694 = load i64, ptr %t5692
  %r5695 = call i64 @rt_wadd(i64 %r5693, i64 %r5694, i64 7)
  store i64 %r5695, ptr %t5696
  %r5697 = load i64, ptr %t5696
  store i64 %r5697, ptr %t5572
  br label %L5573
L5575:
  store i64 1, ptr %t5698
  %r5699 = load i64, ptr %t5698
  ret i64 %r5699
}
define i64 @rt_vec_pop(i64 %a147) {
entry:
  %t5700 = alloca i64
  %t5702 = alloca i64
  %t5705 = alloca i64
  %t5707 = alloca i64
  %t5709 = alloca i64
  %t5712 = alloca i64
  %t5714 = alloca i64
  %t5716 = alloca i64
  %t5717 = alloca i64
  %t5722 = alloca i64
  %t5730 = alloca i64
  %t5732 = alloca i64
  %t5734 = alloca i64
  %t5725 = alloca i64
  %t5736 = alloca i64
  %t5739 = alloca i64
  %t5740 = alloca i64
  %t5744 = alloca i64
  %t5747 = alloca i64
  %t5749 = alloca i64
  %t5751 = alloca i64
  %t5754 = alloca i64
  %t5757 = alloca i64
  %t5760 = alloca i64
  %t5761 = alloca i64
  %t5765 = alloca i64
  %t5768 = alloca i64
  %t5771 = alloca i64
  store i64 %a147, ptr %t5700
  %r5701 = load i64, ptr %t5700
  store i64 %r5701, ptr %t5702
  %r5703 = load i64, ptr %t5702
  %r5704 = call i64 @rt_vec_obj(i64 %r5703)
  store i64 %r5704, ptr %t5705
  %r5706 = load i64, ptr %t5705
  store i64 %r5706, ptr %t5707
  %r5708 = load i64, ptr %t5707
  store i64 %r5708, ptr %t5709
  %r5710 = load i64, ptr %t5709
  %r5711 = call i64 @rt_peek(i64 %r5710)
  store i64 %r5711, ptr %t5712
  %r5713 = load i64, ptr %t5712
  store i64 %r5713, ptr %t5714
  %r5715 = load i64, ptr %t5714
  store i64 %r5715, ptr %t5716
  store i64 0, ptr %t5717
  %r5718 = load i64, ptr %t5716
  %r5719 = load i64, ptr %t5717
  %r5720 = icmp sle i64 %r5718, %r5719
  %r5721 = zext i1 %r5720 to i64
  store i64 %r5721, ptr %t5722
  %r5723 = load i64, ptr %t5722
  %r5724 = icmp ne i64 %r5723, 0
  store i64 zeroinitializer, ptr %t5725
  br i1 %r5724, label %L5726, label %L5728
L5726:
  %r5729 = call i64 @rt_m_prefix()
  store i64 %r5729, ptr %t5730
  %r5731 = call i64 @rt_m_pop()
  store i64 %r5731, ptr %t5732
  %r5733 = call i64 @rt_die()
  store i64 %r5733, ptr %t5734
  store i64 0, ptr %t5725
  br label %L5728
L5728:
  %r5735 = load i64, ptr %t5707
  store i64 %r5735, ptr %t5736
  %r5737 = load i64, ptr %t5736
  %r5738 = load i64, ptr %t5714
  store i64 %r5738, ptr %t5739
  store i64 1, ptr %t5740
  %r5741 = load i64, ptr %t5739
  %r5742 = load i64, ptr %t5740
  %r5743 = call i64 @rt_wsub(i64 %r5741, i64 %r5742, i64 7)
  store i64 %r5743, ptr %t5744
  %r5745 = load i64, ptr %t5744
  %r5746 = call i64 @rt_poke(i64 %r5737,i64 %r5745)
  store i64 %r5746, ptr %t5747
  %r5748 = load i64, ptr %t5707
  store i64 %r5748, ptr %t5749
  %r5750 = load i64, ptr %t5749
  store i64 2, ptr %t5751
  %r5752 = load i64, ptr %t5751
  %r5753 = call i64 @rt_at(i64 %r5750,i64 %r5752)
  store i64 %r5753, ptr %t5754
  %r5755 = load i64, ptr %t5754
  %r5756 = call i64 @rt_peek(i64 %r5755)
  store i64 %r5756, ptr %t5757
  %r5758 = load i64, ptr %t5757
  %r5759 = load i64, ptr %t5714
  store i64 %r5759, ptr %t5760
  store i64 1, ptr %t5761
  %r5762 = load i64, ptr %t5760
  %r5763 = load i64, ptr %t5761
  %r5764 = call i64 @rt_wsub(i64 %r5762, i64 %r5763, i64 7)
  store i64 %r5764, ptr %t5765
  %r5766 = load i64, ptr %t5765
  %r5767 = call i64 @rt_at(i64 %r5758,i64 %r5766)
  store i64 %r5767, ptr %t5768
  %r5769 = load i64, ptr %t5768
  %r5770 = call i64 @rt_peek(i64 %r5769)
  store i64 %r5770, ptr %t5771
  %r5772 = load i64, ptr %t5771
  ret i64 %r5772
}
define i64 @rt_vec_slice(i64 %a148,i64 %a149,i64 %a150) {
entry:
  %t5773 = alloca i64
  %t5774 = alloca i64
  %t5775 = alloca i64
  %t5777 = alloca i64
  %t5780 = alloca i64
  %t5783 = alloca i64
  %t5785 = alloca i64
  %t5787 = alloca i64
  %t5788 = alloca i64
  %t5793 = alloca i64
  %t5795 = alloca i64
  %t5801 = alloca i64
  %t5803 = alloca i64
  %t5808 = alloca i64
  %t5811 = alloca i64
  %t5817 = alloca i64
  %t5819 = alloca i64
  %t5824 = alloca i64
  %t5833 = alloca i64
  %t5835 = alloca i64
  %t5837 = alloca i64
  %t5828 = alloca i64
  %t5839 = alloca i64
  %t5842 = alloca i64
  %t5844 = alloca i64
  %t5847 = alloca i64
  %t5850 = alloca i64
  %t5852 = alloca i64
  %t5854 = alloca i64
  %t5856 = alloca i64
  %t5858 = alloca i64
  %t5861 = alloca i64
  %t5863 = alloca i64
  %t5866 = alloca i64
  %t5869 = alloca i64
  %t5872 = alloca i64
  %t5874 = alloca i64
  %t5876 = alloca i64
  %t5881 = alloca i64
  %t5889 = alloca i64
  %t5891 = alloca i64
  %t5895 = alloca i64
  %t5897 = alloca i64
  %t5898 = alloca i64
  %t5902 = alloca i64
  %t5907 = alloca i64
  %t5915 = alloca i64
  %t5910 = alloca i64
  %t5917 = alloca i64
  %t5919 = alloca i64
  %t5923 = alloca i64
  %t5924 = alloca i64
  %t5928 = alloca i64
  %t5932 = alloca i64
  %t5934 = alloca i64
  %t5936 = alloca i64
  %t5937 = alloca i64
  %t5942 = alloca i64
  %t5950 = alloca i64
  %t5945 = alloca i64
  %t5952 = alloca i64
  %t5955 = alloca i64
  %t5957 = alloca i64
  %t5960 = alloca i64
  %t5963 = alloca i64
  %t5966 = alloca i64
  %t5968 = alloca i64
  %t5971 = alloca i64
  %t5973 = alloca i64
  %t5976 = alloca i64
  %t5979 = alloca i64
  %t5981 = alloca i64
  %t5985 = alloca i64
  %t5988 = alloca i64
  %t5990 = alloca i64
  %t5992 = alloca i64
  %t5994 = alloca i64
  %t5997 = alloca i64
  %t6005 = alloca i64
  %t6008 = alloca i64
  %t6011 = alloca i64
  %t6013 = alloca i64
  %t6016 = alloca i64
  %t6019 = alloca i64
  %t6022 = alloca i64
  %t6025 = alloca i64
  %t6028 = alloca i64
  %t6030 = alloca i64
  %t6034 = alloca i64
  %t6035 = alloca i64
  %t6039 = alloca i64
  %t6045 = alloca i64
  %t6047 = alloca i64
  %t6050 = alloca i64
  %t6053 = alloca i64
  %t6055 = alloca i64
  %t6059 = alloca i64
  %t6062 = alloca i64
  %t6064 = alloca i64
  %t6000 = alloca i64
  %t6070 = alloca i64
  %t6072 = alloca i64
  %t6077 = alloca i64
  %t6081 = alloca i64
  %t6084 = alloca i64
  %t6087 = alloca i64
  %t6089 = alloca i64
  %t6092 = alloca i64
  %t6095 = alloca i64
  %t6098 = alloca i64
  %t6101 = alloca i64
  %t6104 = alloca i64
  %t6107 = alloca i64
  %t6109 = alloca i64
  %t6111 = alloca i64
  %t6114 = alloca i64
  %t6116 = alloca i64
  %t6120 = alloca i64
  %t6123 = alloca i64
  %t6126 = alloca i64
  %t6129 = alloca i64
  %t6131 = alloca i64
  %t6134 = alloca i64
  %t6137 = alloca i64
  %t6139 = alloca i64
  %t6143 = alloca i64
  %t6144 = alloca i64
  %t6148 = alloca i64
  %t6151 = alloca i64
  %t6152 = alloca i64
  %t6156 = alloca i64
  %t5884 = alloca i64
  %t6159 = alloca i64
  store i64 %a148, ptr %t5773
  store i64 %a149, ptr %t5774
  store i64 %a150, ptr %t5775
  %r5776 = load i64, ptr %t5773
  store i64 %r5776, ptr %t5777
  %r5778 = load i64, ptr %t5777
  %r5779 = call i64 @rt_vec_obj(i64 %r5778)
  store i64 %r5779, ptr %t5780
  %r5781 = load i64, ptr %t5780
  %r5782 = call i64 @rt_peek(i64 %r5781)
  store i64 %r5782, ptr %t5783
  %r5784 = load i64, ptr %t5783
  store i64 %r5784, ptr %t5785
  %r5786 = load i64, ptr %t5774
  store i64 %r5786, ptr %t5787
  store i64 0, ptr %t5788
  %r5789 = load i64, ptr %t5787
  %r5790 = load i64, ptr %t5788
  %r5791 = icmp slt i64 %r5789, %r5790
  %r5792 = zext i1 %r5791 to i64
  store i64 %r5792, ptr %t5793
  %r5794 = load i64, ptr %t5793
  store i64 %r5794, ptr %t5795
  %r5796 = load i64, ptr %t5795
  %r5797 = icmp ne i64 %r5796, 0
  br i1 %r5797, label %L5799, label %L5798
L5798:
  %r5800 = load i64, ptr %t5775
  store i64 %r5800, ptr %t5801
  %r5802 = load i64, ptr %t5774
  store i64 %r5802, ptr %t5803
  %r5804 = load i64, ptr %t5801
  %r5805 = load i64, ptr %t5803
  %r5806 = icmp slt i64 %r5804, %r5805
  %r5807 = zext i1 %r5806 to i64
  store i64 %r5807, ptr %t5808
  %r5809 = load i64, ptr %t5808
  store i64 %r5809, ptr %t5795
  br label %L5799
L5799:
  %r5810 = load i64, ptr %t5795
  store i64 %r5810, ptr %t5811
  %r5812 = load i64, ptr %t5811
  %r5813 = icmp ne i64 %r5812, 0
  br i1 %r5813, label %L5815, label %L5814
L5814:
  %r5816 = load i64, ptr %t5775
  store i64 %r5816, ptr %t5817
  %r5818 = load i64, ptr %t5785
  store i64 %r5818, ptr %t5819
  %r5820 = load i64, ptr %t5817
  %r5821 = load i64, ptr %t5819
  %r5822 = icmp sgt i64 %r5820, %r5821
  %r5823 = zext i1 %r5822 to i64
  store i64 %r5823, ptr %t5824
  %r5825 = load i64, ptr %t5824
  store i64 %r5825, ptr %t5811
  br label %L5815
L5815:
  %r5826 = load i64, ptr %t5811
  %r5827 = icmp ne i64 %r5826, 0
  store i64 zeroinitializer, ptr %t5828
  br i1 %r5827, label %L5829, label %L5831
L5829:
  %r5832 = call i64 @rt_m_prefix()
  store i64 %r5832, ptr %t5833
  %r5834 = call i64 @rt_m_slice()
  store i64 %r5834, ptr %t5835
  %r5836 = call i64 @rt_die()
  store i64 %r5836, ptr %t5837
  store i64 0, ptr %t5828
  br label %L5831
L5831:
  %r5838 = load i64, ptr %t5773
  store i64 %r5838, ptr %t5839
  %r5840 = load i64, ptr %t5839
  %r5841 = call i64 @rt_v_slot(i64 %r5840)
  store i64 %r5841, ptr %t5842
  %r5843 = load i64, ptr %t5842
  store i64 3, ptr %t5844
  %r5845 = load i64, ptr %t5844
  %r5846 = call i64 @rt_at(i64 %r5843,i64 %r5845)
  store i64 %r5846, ptr %t5847
  %r5848 = load i64, ptr %t5847
  %r5849 = call i64 @rt_peek(i64 %r5848)
  store i64 %r5849, ptr %t5850
  %r5851 = load i64, ptr %t5850
  store i64 %r5851, ptr %t5852
  %r5853 = call i64 @rt_vec_new()
  store i64 %r5853, ptr %t5854
  %r5855 = load i64, ptr %t5854
  store i64 %r5855, ptr %t5856
  %r5857 = load i64, ptr %t5856
  store i64 %r5857, ptr %t5858
  %r5859 = load i64, ptr %t5858
  %r5860 = call i64 @rt_v_slot(i64 %r5859)
  store i64 %r5860, ptr %t5861
  %r5862 = load i64, ptr %t5861
  store i64 3, ptr %t5863
  %r5864 = load i64, ptr %t5863
  %r5865 = call i64 @rt_at(i64 %r5862,i64 %r5864)
  store i64 %r5865, ptr %t5866
  %r5867 = load i64, ptr %t5866
  %r5868 = load i64, ptr %t5852
  store i64 %r5868, ptr %t5869
  %r5870 = load i64, ptr %t5869
  %r5871 = call i64 @rt_poke(i64 %r5867,i64 %r5870)
  store i64 %r5871, ptr %t5872
  %r5873 = load i64, ptr %t5775
  store i64 %r5873, ptr %t5874
  %r5875 = load i64, ptr %t5774
  store i64 %r5875, ptr %t5876
  %r5877 = load i64, ptr %t5874
  %r5878 = load i64, ptr %t5876
  %r5879 = icmp sgt i64 %r5877, %r5878
  %r5880 = zext i1 %r5879 to i64
  store i64 %r5880, ptr %t5881
  %r5882 = load i64, ptr %t5881
  %r5883 = icmp ne i64 %r5882, 0
  store i64 zeroinitializer, ptr %t5884
  br i1 %r5883, label %L5885, label %L5887
L5885:
  %r5888 = load i64, ptr %t5775
  store i64 %r5888, ptr %t5889
  %r5890 = load i64, ptr %t5774
  store i64 %r5890, ptr %t5891
  %r5892 = load i64, ptr %t5889
  %r5893 = load i64, ptr %t5891
  %r5894 = call i64 @rt_wsub(i64 %r5892, i64 %r5893, i64 7)
  store i64 %r5894, ptr %t5895
  %r5896 = call i64 @rt_max_word()
  store i64 %r5896, ptr %t5897
  store i64 8, ptr %t5898
  %r5899 = load i64, ptr %t5897
  %r5900 = load i64, ptr %t5898
  %r5901 = call i64 @rt_wquotient(i64 %r5899, i64 %r5900, i64 7)
  store i64 %r5901, ptr %t5902
  %r5903 = load i64, ptr %t5895
  %r5904 = load i64, ptr %t5902
  %r5905 = icmp sgt i64 %r5903, %r5904
  %r5906 = zext i1 %r5905 to i64
  store i64 %r5906, ptr %t5907
  %r5908 = load i64, ptr %t5907
  %r5909 = icmp ne i64 %r5908, 0
  store i64 zeroinitializer, ptr %t5910
  br i1 %r5909, label %L5911, label %L5913
L5911:
  %r5914 = call i64 @rt_sv_fail()
  store i64 %r5914, ptr %t5915
  store i64 0, ptr %t5910
  br label %L5913
L5913:
  %r5916 = load i64, ptr %t5775
  store i64 %r5916, ptr %t5917
  %r5918 = load i64, ptr %t5774
  store i64 %r5918, ptr %t5919
  %r5920 = load i64, ptr %t5917
  %r5921 = load i64, ptr %t5919
  %r5922 = call i64 @rt_wsub(i64 %r5920, i64 %r5921, i64 7)
  store i64 %r5922, ptr %t5923
  store i64 8, ptr %t5924
  %r5925 = load i64, ptr %t5923
  %r5926 = load i64, ptr %t5924
  %r5927 = call i64 @rt_wmul(i64 %r5925, i64 %r5926, i64 7)
  store i64 %r5927, ptr %t5928
  %r5929 = load i64, ptr %t5928
  %r5930 = load i64, ptr %t5928
  %r5931 = call i64 @malloc(i64 %r5930)
  store i64 %r5931, ptr %t5932
  %r5933 = load i64, ptr %t5932
  store i64 %r5933, ptr %t5934
  %r5935 = load i64, ptr %t5934
  store i64 %r5935, ptr %t5936
  store i64 0, ptr %t5937
  %r5938 = load i64, ptr %t5936
  %r5939 = load i64, ptr %t5937
  %r5940 = icmp eq i64 %r5938, %r5939
  %r5941 = zext i1 %r5940 to i64
  store i64 %r5941, ptr %t5942
  %r5943 = load i64, ptr %t5942
  %r5944 = icmp ne i64 %r5943, 0
  store i64 zeroinitializer, ptr %t5945
  br i1 %r5944, label %L5946, label %L5948
L5946:
  %r5949 = call i64 @rt_sv_fail()
  store i64 %r5949, ptr %t5950
  store i64 0, ptr %t5945
  br label %L5948
L5948:
  %r5951 = load i64, ptr %t5856
  store i64 %r5951, ptr %t5952
  %r5953 = load i64, ptr %t5952
  %r5954 = call i64 @rt_v_slot(i64 %r5953)
  store i64 %r5954, ptr %t5955
  %r5956 = load i64, ptr %t5955
  store i64 2, ptr %t5957
  %r5958 = load i64, ptr %t5957
  %r5959 = call i64 @rt_at(i64 %r5956,i64 %r5958)
  store i64 %r5959, ptr %t5960
  %r5961 = load i64, ptr %t5960
  %r5962 = load i64, ptr %t5934
  store i64 %r5962, ptr %t5963
  %r5964 = load i64, ptr %t5963
  %r5965 = call i64 @rt_poke(i64 %r5961,i64 %r5964)
  store i64 %r5965, ptr %t5966
  %r5967 = load i64, ptr %t5856
  store i64 %r5967, ptr %t5968
  %r5969 = load i64, ptr %t5968
  %r5970 = call i64 @rt_v_slot(i64 %r5969)
  store i64 %r5970, ptr %t5971
  %r5972 = load i64, ptr %t5971
  store i64 1, ptr %t5973
  %r5974 = load i64, ptr %t5973
  %r5975 = call i64 @rt_at(i64 %r5972,i64 %r5974)
  store i64 %r5975, ptr %t5976
  %r5977 = load i64, ptr %t5976
  %r5978 = load i64, ptr %t5775
  store i64 %r5978, ptr %t5979
  %r5980 = load i64, ptr %t5774
  store i64 %r5980, ptr %t5981
  %r5982 = load i64, ptr %t5979
  %r5983 = load i64, ptr %t5981
  %r5984 = call i64 @rt_wsub(i64 %r5982, i64 %r5983, i64 7)
  store i64 %r5984, ptr %t5985
  %r5986 = load i64, ptr %t5985
  %r5987 = call i64 @rt_poke(i64 %r5977,i64 %r5986)
  store i64 %r5987, ptr %t5988
  %r5989 = load i64, ptr %t5774
  store i64 %r5989, ptr %t5990
  %r5991 = load i64, ptr %t5990
  store i64 %r5991, ptr %t5992
  %r5993 = load i64, ptr %t5852
  store i64 %r5993, ptr %t5994
  %r5995 = load i64, ptr %t5994
  %r5996 = call i64 @rt_plain(i64 %r5995)
  store i64 %r5996, ptr %t5997
  %r5998 = load i64, ptr %t5997
  %r5999 = icmp ne i64 %r5998, 0
  store i64 zeroinitializer, ptr %t6000
  br i1 %r5999, label %L6001, label %L6003
L6001:
  %r6004 = load i64, ptr %t5934
  store i64 %r6004, ptr %t6005
  %r6006 = load i64, ptr %t6005
  %r6007 = load i64, ptr %t5773
  store i64 %r6007, ptr %t6008
  %r6009 = load i64, ptr %t6008
  %r6010 = call i64 @rt_v_slot(i64 %r6009)
  store i64 %r6010, ptr %t6011
  %r6012 = load i64, ptr %t6011
  store i64 2, ptr %t6013
  %r6014 = load i64, ptr %t6013
  %r6015 = call i64 @rt_at(i64 %r6012,i64 %r6014)
  store i64 %r6015, ptr %t6016
  %r6017 = load i64, ptr %t6016
  %r6018 = call i64 @rt_peek(i64 %r6017)
  store i64 %r6018, ptr %t6019
  %r6020 = load i64, ptr %t6019
  %r6021 = load i64, ptr %t5774
  store i64 %r6021, ptr %t6022
  %r6023 = load i64, ptr %t6022
  %r6024 = call i64 @rt_at(i64 %r6020,i64 %r6023)
  store i64 %r6024, ptr %t6025
  %r6026 = load i64, ptr %t6025
  %r6027 = load i64, ptr %t5775
  store i64 %r6027, ptr %t6028
  %r6029 = load i64, ptr %t5774
  store i64 %r6029, ptr %t6030
  %r6031 = load i64, ptr %t6028
  %r6032 = load i64, ptr %t6030
  %r6033 = call i64 @rt_wsub(i64 %r6031, i64 %r6032, i64 7)
  store i64 %r6033, ptr %t6034
  store i64 8, ptr %t6035
  %r6036 = load i64, ptr %t6034
  %r6037 = load i64, ptr %t6035
  %r6038 = call i64 @rt_wmul(i64 %r6036, i64 %r6037, i64 7)
  store i64 %r6038, ptr %t6039
  %r6040 = load i64, ptr %t6039
  %r6041 = load i64, ptr %t6005
  %r6042 = load i64, ptr %t6025
  %r6043 = load i64, ptr %t6039
  %r6044 = call i64 @memcpy(i64 %r6041, i64 %r6042, i64 %r6043)
  store i64 %r6044, ptr %t6045
  %r6046 = load i64, ptr %t5856
  store i64 %r6046, ptr %t6047
  %r6048 = load i64, ptr %t6047
  %r6049 = call i64 @rt_v_slot(i64 %r6048)
  store i64 %r6049, ptr %t6050
  %r6051 = load i64, ptr %t6050
  %r6052 = load i64, ptr %t5775
  store i64 %r6052, ptr %t6053
  %r6054 = load i64, ptr %t5774
  store i64 %r6054, ptr %t6055
  %r6056 = load i64, ptr %t6053
  %r6057 = load i64, ptr %t6055
  %r6058 = call i64 @rt_wsub(i64 %r6056, i64 %r6057, i64 7)
  store i64 %r6058, ptr %t6059
  %r6060 = load i64, ptr %t6059
  %r6061 = call i64 @rt_poke(i64 %r6051,i64 %r6060)
  store i64 %r6061, ptr %t6062
  %r6063 = load i64, ptr %t5775
  store i64 %r6063, ptr %t6064
  %r6065 = load i64, ptr %t6064
  store i64 %r6065, ptr %t5992
  store i64 0, ptr %t6000
  br label %L6003
L6003:
  br label %L6066
L6066:
  %r6069 = load i64, ptr %t5992
  store i64 %r6069, ptr %t6070
  %r6071 = load i64, ptr %t5775
  store i64 %r6071, ptr %t6072
  %r6073 = load i64, ptr %t6070
  %r6074 = load i64, ptr %t6072
  %r6075 = icmp slt i64 %r6073, %r6074
  %r6076 = zext i1 %r6075 to i64
  store i64 %r6076, ptr %t6077
  %r6078 = load i64, ptr %t6077
  %r6079 = icmp ne i64 %r6078, 0
  br i1 %r6079, label %L6067, label %L6068
L6067:
  %r6080 = load i64, ptr %t5852
  store i64 %r6080, ptr %t6081
  %r6082 = load i64, ptr %t6081
  %r6083 = load i64, ptr %t5773
  store i64 %r6083, ptr %t6084
  %r6085 = load i64, ptr %t6084
  %r6086 = call i64 @rt_v_slot(i64 %r6085)
  store i64 %r6086, ptr %t6087
  %r6088 = load i64, ptr %t6087
  store i64 2, ptr %t6089
  %r6090 = load i64, ptr %t6089
  %r6091 = call i64 @rt_at(i64 %r6088,i64 %r6090)
  store i64 %r6091, ptr %t6092
  %r6093 = load i64, ptr %t6092
  %r6094 = call i64 @rt_peek(i64 %r6093)
  store i64 %r6094, ptr %t6095
  %r6096 = load i64, ptr %t6095
  %r6097 = load i64, ptr %t5992
  store i64 %r6097, ptr %t6098
  %r6099 = load i64, ptr %t6098
  %r6100 = call i64 @rt_at(i64 %r6096,i64 %r6099)
  store i64 %r6100, ptr %t6101
  %r6102 = load i64, ptr %t6101
  %r6103 = call i64 @rt_peek(i64 %r6102)
  store i64 %r6103, ptr %t6104
  %r6105 = load i64, ptr %t6104
  %r6106 = call i64 @rt_vec_copy_elem(i64 %r6082,i64 %r6105)
  store i64 %r6106, ptr %t6107
  %r6108 = load i64, ptr %t6107
  store i64 %r6108, ptr %t6109
  %r6110 = load i64, ptr %t5934
  store i64 %r6110, ptr %t6111
  %r6112 = load i64, ptr %t6111
  %r6113 = load i64, ptr %t5992
  store i64 %r6113, ptr %t6114
  %r6115 = load i64, ptr %t5774
  store i64 %r6115, ptr %t6116
  %r6117 = load i64, ptr %t6114
  %r6118 = load i64, ptr %t6116
  %r6119 = call i64 @rt_wsub(i64 %r6117, i64 %r6118, i64 7)
  store i64 %r6119, ptr %t6120
  %r6121 = load i64, ptr %t6120
  %r6122 = call i64 @rt_at(i64 %r6112,i64 %r6121)
  store i64 %r6122, ptr %t6123
  %r6124 = load i64, ptr %t6123
  %r6125 = load i64, ptr %t6109
  store i64 %r6125, ptr %t6126
  %r6127 = load i64, ptr %t6126
  %r6128 = call i64 @rt_poke(i64 %r6124,i64 %r6127)
  store i64 %r6128, ptr %t6129
  %r6130 = load i64, ptr %t5856
  store i64 %r6130, ptr %t6131
  %r6132 = load i64, ptr %t6131
  %r6133 = call i64 @rt_v_slot(i64 %r6132)
  store i64 %r6133, ptr %t6134
  %r6135 = load i64, ptr %t6134
  %r6136 = load i64, ptr %t5992
  store i64 %r6136, ptr %t6137
  %r6138 = load i64, ptr %t5774
  store i64 %r6138, ptr %t6139
  %r6140 = load i64, ptr %t6137
  %r6141 = load i64, ptr %t6139
  %r6142 = call i64 @rt_wsub(i64 %r6140, i64 %r6141, i64 7)
  store i64 %r6142, ptr %t6143
  store i64 1, ptr %t6144
  %r6145 = load i64, ptr %t6143
  %r6146 = load i64, ptr %t6144
  %r6147 = call i64 @rt_wadd(i64 %r6145, i64 %r6146, i64 7)
  store i64 %r6147, ptr %t6148
  %r6149 = load i64, ptr %t6148
  %r6150 = call i64 @rt_poke(i64 %r6135,i64 %r6149)
  store i64 %r6150, ptr %t6151
  store i64 1, ptr %t6152
  %r6153 = load i64, ptr %t5992
  %r6154 = load i64, ptr %t6152
  %r6155 = call i64 @rt_wadd(i64 %r6153, i64 %r6154, i64 7)
  store i64 %r6155, ptr %t6156
  %r6157 = load i64, ptr %t6156
  store i64 %r6157, ptr %t5992
  br label %L6066
L6068:
  store i64 0, ptr %t5884
  br label %L5887
L5887:
  %r6158 = load i64, ptr %t5856
  store i64 %r6158, ptr %t6159
  %r6160 = load i64, ptr %t6159
  ret i64 %r6160
}
define i64 @rt_vec_copy(i64 %a151) {
entry:
  %t6161 = alloca i64
  %t6163 = alloca i64
  %t6165 = alloca i64
  %t6168 = alloca i64
  %t6171 = alloca i64
  %t6174 = alloca i64
  %t6177 = alloca i64
  store i64 %a151, ptr %t6161
  %r6162 = load i64, ptr %t6161
  store i64 %r6162, ptr %t6163
  %r6164 = load i64, ptr %t6163
  store i64 0, ptr %t6165
  %r6166 = load i64, ptr %t6165
  %r6167 = load i64, ptr %t6161
  store i64 %r6167, ptr %t6168
  %r6169 = load i64, ptr %t6168
  %r6170 = call i64 @rt_vec_obj(i64 %r6169)
  store i64 %r6170, ptr %t6171
  %r6172 = load i64, ptr %t6171
  %r6173 = call i64 @rt_peek(i64 %r6172)
  store i64 %r6173, ptr %t6174
  %r6175 = load i64, ptr %t6174
  %r6176 = call i64 @rt_vec_slice(i64 %r6164,i64 %r6166,i64 %r6175)
  store i64 %r6176, ptr %t6177
  %r6178 = load i64, ptr %t6177
  ret i64 %r6178
}
define i64 @rt_box_mem(i64 %a152,i64 %a153) {
entry:
  %t6179 = alloca i64
  %t6180 = alloca i64
  %t6182 = alloca i64
  %t6186 = alloca i64
  %t6188 = alloca i64
  %t6190 = alloca i64
  %t6191 = alloca i64
  %t6196 = alloca i64
  %t6204 = alloca i64
  %t6199 = alloca i64
  %t6205 = alloca i64
  %t6207 = alloca i64
  %t6210 = alloca i64
  %t6211 = alloca i64
  %t6215 = alloca i64
  %t6218 = alloca i64
  %t6220 = alloca i64
  %t6223 = alloca i64
  %t6226 = alloca i64
  %t6232 = alloca i64
  %t6234 = alloca i64
  store i64 %a152, ptr %t6179
  store i64 %a153, ptr %t6180
  %r6181 = load i64, ptr %t6180
  store i64 %r6181, ptr %t6182
  %r6183 = load i64, ptr %t6182
  %r6184 = load i64, ptr %t6182
  %r6185 = call i64 @malloc(i64 %r6184)
  store i64 %r6185, ptr %t6186
  %r6187 = load i64, ptr %t6186
  store i64 %r6187, ptr %t6188
  %r6189 = load i64, ptr %t6188
  store i64 %r6189, ptr %t6190
  store i64 0, ptr %t6191
  %r6192 = load i64, ptr %t6190
  %r6193 = load i64, ptr %t6191
  %r6194 = icmp eq i64 %r6192, %r6193
  %r6195 = zext i1 %r6194 to i64
  store i64 %r6195, ptr %t6196
  %r6197 = load i64, ptr %t6196
  %r6198 = icmp ne i64 %r6197, 0
  store i64 zeroinitializer, ptr %t6199
  br i1 %r6198, label %L6200, label %L6202
L6200:
  %r6203 = call i64 @rt_sv_fail()
  store i64 %r6203, ptr %t6204
  store i64 0, ptr %t6199
  br label %L6202
L6202:
  store i64 10, ptr %t6205
  %r6206 = load i64, ptr %t6205
  store i64 10, ptr %t6207
  %r6208 = load i64, ptr %t6207
  %r6209 = call i64 @rt_st(i64 %r6208)
  store i64 %r6209, ptr %t6210
  store i64 1, ptr %t6211
  %r6212 = load i64, ptr %t6210
  %r6213 = load i64, ptr %t6211
  %r6214 = call i64 @rt_wadd(i64 %r6212, i64 %r6213, i64 7)
  store i64 %r6214, ptr %t6215
  %r6216 = load i64, ptr %t6215
  %r6217 = call i64 @rt_set_st(i64 %r6206,i64 %r6216)
  store i64 %r6217, ptr %t6218
  %r6219 = load i64, ptr %t6188
  store i64 %r6219, ptr %t6220
  %r6221 = load i64, ptr %t6220
  %r6222 = load i64, ptr %t6179
  store i64 %r6222, ptr %t6223
  %r6224 = load i64, ptr %t6223
  %r6225 = load i64, ptr %t6180
  store i64 %r6225, ptr %t6226
  %r6227 = load i64, ptr %t6226
  %r6228 = load i64, ptr %t6220
  %r6229 = load i64, ptr %t6223
  %r6230 = load i64, ptr %t6226
  %r6231 = call i64 @memcpy(i64 %r6228, i64 %r6229, i64 %r6230)
  store i64 %r6231, ptr %t6232
  %r6233 = load i64, ptr %t6188
  store i64 %r6233, ptr %t6234
  %r6235 = load i64, ptr %t6234
  ret i64 %r6235
}
define i64 @rt_box_free(i64 %a154) {
entry:
  %t6236 = alloca i64
  %t6238 = alloca i64
  %t6241 = alloca i64
  %t6243 = alloca i64
  %t6246 = alloca i64
  %t6247 = alloca i64
  %t6251 = alloca i64
  %t6254 = alloca i64
  %t6255 = alloca i64
  store i64 %a154, ptr %t6236
  %r6237 = load i64, ptr %t6236
  store i64 %r6237, ptr %t6238
  %r6239 = load i64, ptr %t6238
  %r6240 = load i64, ptr %t6238
  call void @free(i64 %r6240)
  store i64 10, ptr %t6241
  %r6242 = load i64, ptr %t6241
  store i64 10, ptr %t6243
  %r6244 = load i64, ptr %t6243
  %r6245 = call i64 @rt_st(i64 %r6244)
  store i64 %r6245, ptr %t6246
  store i64 1, ptr %t6247
  %r6248 = load i64, ptr %t6246
  %r6249 = load i64, ptr %t6247
  %r6250 = call i64 @rt_wsub(i64 %r6248, i64 %r6249, i64 7)
  store i64 %r6250, ptr %t6251
  %r6252 = load i64, ptr %t6251
  %r6253 = call i64 @rt_set_st(i64 %r6242,i64 %r6252)
  store i64 %r6253, ptr %t6254
  store i64 0, ptr %t6255
  %r6256 = load i64, ptr %t6255
  ret i64 %r6256
}
define i64 @rt_raw_alloc(i64 %a155) {
entry:
  %t6257 = alloca i64
  %t6259 = alloca i64
  %t6261 = alloca i64
  %t6263 = alloca i64
  %t6264 = alloca i64
  %t6269 = alloca i64
  %t6276 = alloca i64
  %t6272 = alloca i64
  %t6279 = alloca i64
  %t6280 = alloca i64
  %t6285 = alloca i64
  %t6293 = alloca i64
  %t6288 = alloca i64
  %t6294 = alloca i64
  %t6297 = alloca i64
  %t6302 = alloca i64
  %t6304 = alloca i64
  %t6306 = alloca i64
  %t6307 = alloca i64
  %t6312 = alloca i64
  %t6320 = alloca i64
  %t6315 = alloca i64
  %t6321 = alloca i64
  %t6323 = alloca i64
  %t6326 = alloca i64
  %t6327 = alloca i64
  %t6331 = alloca i64
  %t6334 = alloca i64
  %t6336 = alloca i64
  store i64 %a155, ptr %t6257
  %r6258 = load i64, ptr %t6257
  store i64 %r6258, ptr %t6259
  %r6260 = load i64, ptr %t6259
  store i64 %r6260, ptr %t6261
  %r6262 = load i64, ptr %t6261
  store i64 %r6262, ptr %t6263
  store i64 0, ptr %t6264
  %r6265 = load i64, ptr %t6263
  %r6266 = load i64, ptr %t6264
  %r6267 = icmp eq i64 %r6265, %r6266
  %r6268 = zext i1 %r6267 to i64
  store i64 %r6268, ptr %t6269
  %r6270 = load i64, ptr %t6269
  %r6271 = icmp ne i64 %r6270, 0
  store i64 zeroinitializer, ptr %t6272
  br i1 %r6271, label %L6273, label %L6275
L6273:
  store i64 1, ptr %t6276
  %r6277 = load i64, ptr %t6276
  store i64 %r6277, ptr %t6261
  store i64 0, ptr %t6272
  br label %L6275
L6275:
  %r6278 = load i64, ptr %t6261
  store i64 %r6278, ptr %t6279
  store i64 0, ptr %t6280
  %r6281 = load i64, ptr %t6279
  %r6282 = load i64, ptr %t6280
  %r6283 = icmp slt i64 %r6281, %r6282
  %r6284 = zext i1 %r6283 to i64
  store i64 %r6284, ptr %t6285
  %r6286 = load i64, ptr %t6285
  %r6287 = icmp ne i64 %r6286, 0
  store i64 zeroinitializer, ptr %t6288
  br i1 %r6287, label %L6289, label %L6291
L6289:
  %r6292 = call i64 @rt_sv_fail()
  store i64 %r6292, ptr %t6293
  store i64 0, ptr %t6288
  br label %L6291
L6291:
  store i64 1, ptr %t6294
  %r6295 = load i64, ptr %t6294
  %r6296 = load i64, ptr %t6261
  store i64 %r6296, ptr %t6297
  %r6298 = load i64, ptr %t6297
  %r6299 = load i64, ptr %t6294
  %r6300 = load i64, ptr %t6297
  %r6301 = call i64 @calloc(i64 %r6299, i64 %r6300)
  store i64 %r6301, ptr %t6302
  %r6303 = load i64, ptr %t6302
  store i64 %r6303, ptr %t6304
  %r6305 = load i64, ptr %t6304
  store i64 %r6305, ptr %t6306
  store i64 0, ptr %t6307
  %r6308 = load i64, ptr %t6306
  %r6309 = load i64, ptr %t6307
  %r6310 = icmp eq i64 %r6308, %r6309
  %r6311 = zext i1 %r6310 to i64
  store i64 %r6311, ptr %t6312
  %r6313 = load i64, ptr %t6312
  %r6314 = icmp ne i64 %r6313, 0
  store i64 zeroinitializer, ptr %t6315
  br i1 %r6314, label %L6316, label %L6318
L6316:
  %r6319 = call i64 @rt_sv_fail()
  store i64 %r6319, ptr %t6320
  store i64 0, ptr %t6315
  br label %L6318
L6318:
  store i64 10, ptr %t6321
  %r6322 = load i64, ptr %t6321
  store i64 10, ptr %t6323
  %r6324 = load i64, ptr %t6323
  %r6325 = call i64 @rt_st(i64 %r6324)
  store i64 %r6325, ptr %t6326
  store i64 1, ptr %t6327
  %r6328 = load i64, ptr %t6326
  %r6329 = load i64, ptr %t6327
  %r6330 = call i64 @rt_wadd(i64 %r6328, i64 %r6329, i64 7)
  store i64 %r6330, ptr %t6331
  %r6332 = load i64, ptr %t6331
  %r6333 = call i64 @rt_set_st(i64 %r6322,i64 %r6332)
  store i64 %r6333, ptr %t6334
  %r6335 = load i64, ptr %t6304
  store i64 %r6335, ptr %t6336
  %r6337 = load i64, ptr %t6336
  ret i64 %r6337
}
define i64 @rt_raw_free(i64 %a156) {
entry:
  %t6338 = alloca i64
  %t6340 = alloca i64
  %t6343 = alloca i64
  %t6345 = alloca i64
  %t6348 = alloca i64
  %t6349 = alloca i64
  %t6353 = alloca i64
  %t6356 = alloca i64
  %t6357 = alloca i64
  store i64 %a156, ptr %t6338
  %r6339 = load i64, ptr %t6338
  store i64 %r6339, ptr %t6340
  %r6341 = load i64, ptr %t6340
  %r6342 = load i64, ptr %t6340
  call void @free(i64 %r6342)
  store i64 10, ptr %t6343
  %r6344 = load i64, ptr %t6343
  store i64 10, ptr %t6345
  %r6346 = load i64, ptr %t6345
  %r6347 = call i64 @rt_st(i64 %r6346)
  store i64 %r6347, ptr %t6348
  store i64 1, ptr %t6349
  %r6350 = load i64, ptr %t6348
  %r6351 = load i64, ptr %t6349
  %r6352 = call i64 @rt_wsub(i64 %r6350, i64 %r6351, i64 7)
  store i64 %r6352, ptr %t6353
  %r6354 = load i64, ptr %t6353
  %r6355 = call i64 @rt_set_st(i64 %r6344,i64 %r6354)
  store i64 %r6355, ptr %t6356
  store i64 0, ptr %t6357
  %r6358 = load i64, ptr %t6357
  ret i64 %r6358
}
define i64 @rt_raw_read8(i64 %a157) {
entry:
  %t6359 = alloca i64
  %t6361 = alloca i64
  %t6364 = alloca i64
  store i64 %a157, ptr %t6359
  %r6360 = load i64, ptr %t6359
  store i64 %r6360, ptr %t6361
  %r6362 = load i64, ptr %t6361
  %r6363 = call i64 @rt_peek8(i64 %r6362)
  store i64 %r6363, ptr %t6364
  %r6365 = load i64, ptr %t6364
  ret i64 %r6365
}
define i64 @rt_raw_write8(i64 %a158,i64 %a159) {
entry:
  %t6366 = alloca i64
  %t6367 = alloca i64
  %t6369 = alloca i64
  %t6372 = alloca i64
  %t6375 = alloca i64
  %t6376 = alloca i64
  store i64 %a158, ptr %t6366
  store i64 %a159, ptr %t6367
  %r6368 = load i64, ptr %t6366
  store i64 %r6368, ptr %t6369
  %r6370 = load i64, ptr %t6369
  %r6371 = load i64, ptr %t6367
  store i64 %r6371, ptr %t6372
  %r6373 = load i64, ptr %t6372
  %r6374 = call i64 @rt_poke8(i64 %r6370,i64 %r6373)
  store i64 %r6374, ptr %t6375
  store i64 0, ptr %t6376
  %r6377 = load i64, ptr %t6376
  ret i64 %r6377
}
define i64 @rt_raw_read64(i64 %a160) {
entry:
  %t6378 = alloca i64
  %t6380 = alloca i64
  %t6383 = alloca i64
  store i64 %a160, ptr %t6378
  %r6379 = load i64, ptr %t6378
  store i64 %r6379, ptr %t6380
  %r6381 = load i64, ptr %t6380
  %r6382 = call i64 @rt_peek(i64 %r6381)
  store i64 %r6382, ptr %t6383
  %r6384 = load i64, ptr %t6383
  ret i64 %r6384
}
define i64 @rt_raw_write64(i64 %a161,i64 %a162) {
entry:
  %t6385 = alloca i64
  %t6386 = alloca i64
  %t6388 = alloca i64
  %t6391 = alloca i64
  %t6394 = alloca i64
  %t6395 = alloca i64
  store i64 %a161, ptr %t6385
  store i64 %a162, ptr %t6386
  %r6387 = load i64, ptr %t6385
  store i64 %r6387, ptr %t6388
  %r6389 = load i64, ptr %t6388
  %r6390 = load i64, ptr %t6386
  store i64 %r6390, ptr %t6391
  %r6392 = load i64, ptr %t6391
  %r6393 = call i64 @rt_poke(i64 %r6389,i64 %r6392)
  store i64 %r6393, ptr %t6394
  store i64 0, ptr %t6395
  %r6396 = load i64, ptr %t6395
  ret i64 %r6396
}
define i64 @rt_raw_copy(i64 %a163,i64 %a164,i64 %a165) {
entry:
  %t6397 = alloca i64
  %t6398 = alloca i64
  %t6399 = alloca i64
  %t6401 = alloca i64
  %t6404 = alloca i64
  %t6407 = alloca i64
  %t6413 = alloca i64
  %t6414 = alloca i64
  store i64 %a163, ptr %t6397
  store i64 %a164, ptr %t6398
  store i64 %a165, ptr %t6399
  %r6400 = load i64, ptr %t6397
  store i64 %r6400, ptr %t6401
  %r6402 = load i64, ptr %t6401
  %r6403 = load i64, ptr %t6398
  store i64 %r6403, ptr %t6404
  %r6405 = load i64, ptr %t6404
  %r6406 = load i64, ptr %t6399
  store i64 %r6406, ptr %t6407
  %r6408 = load i64, ptr %t6407
  %r6409 = load i64, ptr %t6401
  %r6410 = load i64, ptr %t6404
  %r6411 = load i64, ptr %t6407
  %r6412 = call i64 @memmove(i64 %r6409, i64 %r6410, i64 %r6411)
  store i64 %r6412, ptr %t6413
  store i64 0, ptr %t6414
  %r6415 = load i64, ptr %t6414
  ret i64 %r6415
}
define i64 @rt_raw_string_addr(i64 %a166) {
entry:
  %t6416 = alloca i64
  %t6418 = alloca i64
  %t6421 = alloca i64
  %t6423 = alloca i64
  %t6426 = alloca i64
  %t6429 = alloca i64
  store i64 %a166, ptr %t6416
  %r6417 = load i64, ptr %t6416
  store i64 %r6417, ptr %t6418
  %r6419 = load i64, ptr %t6418
  %r6420 = call i64 @rt_sv_obj(i64 %r6419)
  store i64 %r6420, ptr %t6421
  %r6422 = load i64, ptr %t6421
  store i64 2, ptr %t6423
  %r6424 = load i64, ptr %t6423
  %r6425 = call i64 @rt_at(i64 %r6422,i64 %r6424)
  store i64 %r6425, ptr %t6426
  %r6427 = load i64, ptr %t6426
  %r6428 = call i64 @rt_peek(i64 %r6427)
  store i64 %r6428, ptr %t6429
  %r6430 = load i64, ptr %t6429
  ret i64 %r6430
}
define i64 @rt_raw_string_from(i64 %a167,i64 %a168) {
entry:
  %t6431 = alloca i64
  %t6432 = alloca i64
  %t6434 = alloca i64
  %t6435 = alloca i64
  %t6440 = alloca i64
  %t6448 = alloca i64
  %t6443 = alloca i64
  %t6450 = alloca i64
  %t6452 = alloca i64
  %t6454 = alloca i64
  %t6455 = alloca i64
  %t6460 = alloca i64
  %t6468 = alloca i64
  %t6471 = alloca i64
  %t6473 = alloca i64
  %t6475 = alloca i64
  %t6478 = alloca i64
  %t6481 = alloca i64
  %t6483 = alloca i64
  %t6485 = alloca i64
  %t6488 = alloca i64
  %t6491 = alloca i64
  %t6494 = alloca i64
  %t6497 = alloca i64
  %t6503 = alloca i64
  %t6505 = alloca i64
  %t6508 = alloca i64
  %t6511 = alloca i64
  %t6463 = alloca i64
  %t6513 = alloca i64
  store i64 %a167, ptr %t6431
  store i64 %a168, ptr %t6432
  %r6433 = load i64, ptr %t6432
  store i64 %r6433, ptr %t6434
  store i64 0, ptr %t6435
  %r6436 = load i64, ptr %t6434
  %r6437 = load i64, ptr %t6435
  %r6438 = icmp slt i64 %r6436, %r6437
  %r6439 = zext i1 %r6438 to i64
  store i64 %r6439, ptr %t6440
  %r6441 = load i64, ptr %t6440
  %r6442 = icmp ne i64 %r6441, 0
  store i64 zeroinitializer, ptr %t6443
  br i1 %r6442, label %L6444, label %L6446
L6444:
  %r6447 = call i64 @rt_sv_fail()
  store i64 %r6447, ptr %t6448
  store i64 0, ptr %t6443
  br label %L6446
L6446:
  %r6449 = call i64 @rt_str_new()
  store i64 %r6449, ptr %t6450
  %r6451 = load i64, ptr %t6450
  store i64 %r6451, ptr %t6452
  %r6453 = load i64, ptr %t6432
  store i64 %r6453, ptr %t6454
  store i64 0, ptr %t6455
  %r6456 = load i64, ptr %t6454
  %r6457 = load i64, ptr %t6455
  %r6458 = icmp ne i64 %r6456, %r6457
  %r6459 = zext i1 %r6458 to i64
  store i64 %r6459, ptr %t6460
  %r6461 = load i64, ptr %t6460
  %r6462 = icmp ne i64 %r6461, 0
  store i64 zeroinitializer, ptr %t6463
  br i1 %r6462, label %L6464, label %L6466
L6464:
  %r6467 = load i64, ptr %t6452
  store i64 %r6467, ptr %t6468
  %r6469 = load i64, ptr %t6468
  %r6470 = call i64 @rt_sv_obj(i64 %r6469)
  store i64 %r6470, ptr %t6471
  %r6472 = load i64, ptr %t6471
  store i64 %r6472, ptr %t6473
  %r6474 = load i64, ptr %t6473
  store i64 %r6474, ptr %t6475
  %r6476 = load i64, ptr %t6475
  %r6477 = load i64, ptr %t6432
  store i64 %r6477, ptr %t6478
  %r6479 = load i64, ptr %t6478
  %r6480 = call i64 @rt_s_reserve(i64 %r6476,i64 %r6479)
  store i64 %r6480, ptr %t6481
  %r6482 = load i64, ptr %t6473
  store i64 %r6482, ptr %t6483
  %r6484 = load i64, ptr %t6483
  store i64 2, ptr %t6485
  %r6486 = load i64, ptr %t6485
  %r6487 = call i64 @rt_at(i64 %r6484,i64 %r6486)
  store i64 %r6487, ptr %t6488
  %r6489 = load i64, ptr %t6488
  %r6490 = call i64 @rt_peek(i64 %r6489)
  store i64 %r6490, ptr %t6491
  %r6492 = load i64, ptr %t6491
  %r6493 = load i64, ptr %t6431
  store i64 %r6493, ptr %t6494
  %r6495 = load i64, ptr %t6494
  %r6496 = load i64, ptr %t6432
  store i64 %r6496, ptr %t6497
  %r6498 = load i64, ptr %t6497
  %r6499 = load i64, ptr %t6491
  %r6500 = load i64, ptr %t6494
  %r6501 = load i64, ptr %t6497
  %r6502 = call i64 @memcpy(i64 %r6499, i64 %r6500, i64 %r6501)
  store i64 %r6502, ptr %t6503
  %r6504 = load i64, ptr %t6473
  store i64 %r6504, ptr %t6505
  %r6506 = load i64, ptr %t6505
  %r6507 = load i64, ptr %t6432
  store i64 %r6507, ptr %t6508
  %r6509 = load i64, ptr %t6508
  %r6510 = call i64 @rt_poke(i64 %r6506,i64 %r6509)
  store i64 %r6510, ptr %t6511
  store i64 0, ptr %t6463
  br label %L6466
L6466:
  %r6512 = load i64, ptr %t6452
  store i64 %r6512, ptr %t6513
  %r6514 = load i64, ptr %t6513
  ret i64 %r6514
}
define i64 @rt_fn_copy(i64 %a169) {
entry:
  %t6515 = alloca i64
  %t6517 = alloca i64
  %t6518 = alloca i64
  %t6523 = alloca i64
  %t6525 = alloca i64
  %t6531 = alloca i64
  %t6532 = alloca i64
  %t6537 = alloca i64
  %t6546 = alloca i64
  %t6541 = alloca i64
  %t6550 = alloca i64
  %t6551 = alloca i64
  %t6555 = alloca i64
  %t6558 = alloca i64
  %t6559 = alloca i64
  %t6563 = alloca i64
  %t6566 = alloca i64
  %t6567 = alloca i64
  %t6571 = alloca i64
  %t6574 = alloca i64
  %t6576 = alloca i64
  store i64 %a169, ptr %t6515
  %r6516 = load i64, ptr %t6515
  store i64 %r6516, ptr %t6517
  store i64 0, ptr %t6518
  %r6519 = load i64, ptr %t6517
  %r6520 = load i64, ptr %t6518
  %r6521 = icmp eq i64 %r6519, %r6520
  %r6522 = zext i1 %r6521 to i64
  store i64 %r6522, ptr %t6523
  %r6524 = load i64, ptr %t6523
  store i64 %r6524, ptr %t6525
  %r6526 = load i64, ptr %t6525
  %r6527 = icmp ne i64 %r6526, 0
  br i1 %r6527, label %L6529, label %L6528
L6528:
  %r6530 = load i64, ptr %t6515
  store i64 %r6530, ptr %t6531
  store i64 -1, ptr %t6532
  %r6533 = load i64, ptr %t6531
  %r6534 = load i64, ptr %t6532
  %r6535 = icmp eq i64 %r6533, %r6534
  %r6536 = zext i1 %r6535 to i64
  store i64 %r6536, ptr %t6537
  %r6538 = load i64, ptr %t6537
  store i64 %r6538, ptr %t6525
  br label %L6529
L6529:
  %r6539 = load i64, ptr %t6525
  %r6540 = icmp ne i64 %r6539, 0
  store i64 zeroinitializer, ptr %t6541
  br i1 %r6540, label %L6542, label %L6544
L6542:
  %r6545 = load i64, ptr %t6515
  store i64 %r6545, ptr %t6546
  %r6547 = load i64, ptr %t6546
  ret i64 %r6547
L6548:
  store i64 0, ptr %t6541
  br label %L6544
L6544:
  %r6549 = load i64, ptr %t6515
  store i64 %r6549, ptr %t6550
  store i64 8, ptr %t6551
  %r6552 = load i64, ptr %t6550
  %r6553 = load i64, ptr %t6551
  %r6554 = call i64 @rt_wadd(i64 %r6552, i64 %r6553, i64 7)
  store i64 %r6554, ptr %t6555
  %r6556 = load i64, ptr %t6555
  %r6557 = load i64, ptr %t6515
  store i64 %r6557, ptr %t6558
  store i64 8, ptr %t6559
  %r6560 = load i64, ptr %t6558
  %r6561 = load i64, ptr %t6559
  %r6562 = call i64 @rt_wadd(i64 %r6560, i64 %r6561, i64 7)
  store i64 %r6562, ptr %t6563
  %r6564 = load i64, ptr %t6563
  %r6565 = call i64 @rt_peek(i64 %r6564)
  store i64 %r6565, ptr %t6566
  store i64 1, ptr %t6567
  %r6568 = load i64, ptr %t6566
  %r6569 = load i64, ptr %t6567
  %r6570 = call i64 @rt_wadd(i64 %r6568, i64 %r6569, i64 7)
  store i64 %r6570, ptr %t6571
  %r6572 = load i64, ptr %t6571
  %r6573 = call i64 @rt_poke(i64 %r6556,i64 %r6572)
  store i64 %r6573, ptr %t6574
  %r6575 = load i64, ptr %t6515
  store i64 %r6575, ptr %t6576
  %r6577 = load i64, ptr %t6576
  ret i64 %r6577
}
define i64 @rt_fn_free(i64 %a170) {
entry:
  %t6578 = alloca i64
  %t6580 = alloca i64
  %t6581 = alloca i64
  %t6586 = alloca i64
  %t6588 = alloca i64
  %t6594 = alloca i64
  %t6595 = alloca i64
  %t6600 = alloca i64
  %t6608 = alloca i64
  %t6604 = alloca i64
  %t6612 = alloca i64
  %t6613 = alloca i64
  %t6617 = alloca i64
  %t6620 = alloca i64
  %t6621 = alloca i64
  %t6625 = alloca i64
  %t6627 = alloca i64
  %t6629 = alloca i64
  %t6630 = alloca i64
  %t6635 = alloca i64
  %t6643 = alloca i64
  %t6644 = alloca i64
  %t6648 = alloca i64
  %t6651 = alloca i64
  %t6654 = alloca i64
  %t6655 = alloca i64
  %t6638 = alloca i64
  %t6659 = alloca i64
  %t6660 = alloca i64
  %t6664 = alloca i64
  %t6667 = alloca i64
  %t6669 = alloca i64
  %t6671 = alloca i64
  %t6672 = alloca i64
  %t6677 = alloca i64
  %t6685 = alloca i64
  %t6688 = alloca i64
  %t6690 = alloca i64
  %t6680 = alloca i64
  %t6696 = alloca i64
  %t6699 = alloca i64
  store i64 %a170, ptr %t6578
  %r6579 = load i64, ptr %t6578
  store i64 %r6579, ptr %t6580
  store i64 0, ptr %t6581
  %r6582 = load i64, ptr %t6580
  %r6583 = load i64, ptr %t6581
  %r6584 = icmp eq i64 %r6582, %r6583
  %r6585 = zext i1 %r6584 to i64
  store i64 %r6585, ptr %t6586
  %r6587 = load i64, ptr %t6586
  store i64 %r6587, ptr %t6588
  %r6589 = load i64, ptr %t6588
  %r6590 = icmp ne i64 %r6589, 0
  br i1 %r6590, label %L6592, label %L6591
L6591:
  %r6593 = load i64, ptr %t6578
  store i64 %r6593, ptr %t6594
  store i64 -1, ptr %t6595
  %r6596 = load i64, ptr %t6594
  %r6597 = load i64, ptr %t6595
  %r6598 = icmp eq i64 %r6596, %r6597
  %r6599 = zext i1 %r6598 to i64
  store i64 %r6599, ptr %t6600
  %r6601 = load i64, ptr %t6600
  store i64 %r6601, ptr %t6588
  br label %L6592
L6592:
  %r6602 = load i64, ptr %t6588
  %r6603 = icmp ne i64 %r6602, 0
  store i64 zeroinitializer, ptr %t6604
  br i1 %r6603, label %L6605, label %L6607
L6605:
  store i64 0, ptr %t6608
  %r6609 = load i64, ptr %t6608
  ret i64 %r6609
L6610:
  store i64 0, ptr %t6604
  br label %L6607
L6607:
  %r6611 = load i64, ptr %t6578
  store i64 %r6611, ptr %t6612
  store i64 8, ptr %t6613
  %r6614 = load i64, ptr %t6612
  %r6615 = load i64, ptr %t6613
  %r6616 = call i64 @rt_wadd(i64 %r6614, i64 %r6615, i64 7)
  store i64 %r6616, ptr %t6617
  %r6618 = load i64, ptr %t6617
  %r6619 = call i64 @rt_peek(i64 %r6618)
  store i64 %r6619, ptr %t6620
  store i64 1, ptr %t6621
  %r6622 = load i64, ptr %t6620
  %r6623 = load i64, ptr %t6621
  %r6624 = call i64 @rt_wsub(i64 %r6622, i64 %r6623, i64 7)
  store i64 %r6624, ptr %t6625
  %r6626 = load i64, ptr %t6625
  store i64 %r6626, ptr %t6627
  %r6628 = load i64, ptr %t6627
  store i64 %r6628, ptr %t6629
  store i64 0, ptr %t6630
  %r6631 = load i64, ptr %t6629
  %r6632 = load i64, ptr %t6630
  %r6633 = icmp sgt i64 %r6631, %r6632
  %r6634 = zext i1 %r6633 to i64
  store i64 %r6634, ptr %t6635
  %r6636 = load i64, ptr %t6635
  %r6637 = icmp ne i64 %r6636, 0
  store i64 zeroinitializer, ptr %t6638
  br i1 %r6637, label %L6639, label %L6641
L6639:
  %r6642 = load i64, ptr %t6578
  store i64 %r6642, ptr %t6643
  store i64 8, ptr %t6644
  %r6645 = load i64, ptr %t6643
  %r6646 = load i64, ptr %t6644
  %r6647 = call i64 @rt_wadd(i64 %r6645, i64 %r6646, i64 7)
  store i64 %r6647, ptr %t6648
  %r6649 = load i64, ptr %t6648
  %r6650 = load i64, ptr %t6627
  store i64 %r6650, ptr %t6651
  %r6652 = load i64, ptr %t6651
  %r6653 = call i64 @rt_poke(i64 %r6649,i64 %r6652)
  store i64 %r6653, ptr %t6654
  store i64 0, ptr %t6655
  %r6656 = load i64, ptr %t6655
  ret i64 %r6656
L6657:
  store i64 0, ptr %t6638
  br label %L6641
L6641:
  %r6658 = load i64, ptr %t6578
  store i64 %r6658, ptr %t6659
  store i64 16, ptr %t6660
  %r6661 = load i64, ptr %t6659
  %r6662 = load i64, ptr %t6660
  %r6663 = call i64 @rt_wadd(i64 %r6661, i64 %r6662, i64 7)
  store i64 %r6663, ptr %t6664
  %r6665 = load i64, ptr %t6664
  %r6666 = call i64 @rt_peek(i64 %r6665)
  store i64 %r6666, ptr %t6667
  %r6668 = load i64, ptr %t6667
  store i64 %r6668, ptr %t6669
  %r6670 = load i64, ptr %t6669
  store i64 %r6670, ptr %t6671
  store i64 0, ptr %t6672
  %r6673 = load i64, ptr %t6671
  %r6674 = load i64, ptr %t6672
  %r6675 = icmp ne i64 %r6673, %r6674
  %r6676 = zext i1 %r6675 to i64
  store i64 %r6676, ptr %t6677
  %r6678 = load i64, ptr %t6677
  %r6679 = icmp ne i64 %r6678, 0
  store i64 zeroinitializer, ptr %t6680
  br i1 %r6679, label %L6681, label %L6683
L6681:
  %r6684 = load i64, ptr %t6669
  store i64 %r6684, ptr %t6685
  %r6686 = load i64, ptr %t6685
  %r6687 = load i64, ptr %t6578
  store i64 %r6687, ptr %t6688
  %r6689 = load i64, ptr %t6688
  store i64 0, ptr %t6690
  %r6691 = load i64, ptr %t6690
  %r6692 = load i64, ptr %t6685
  %r6693 = load i64, ptr %t6688
  %r6694 = load i64, ptr %t6690
  call void @tr_call2v(i64 %r6692, i64 %r6693, i64 %r6694)
  store i64 0, ptr %t6680
  br label %L6683
L6683:
  %r6695 = load i64, ptr %t6578
  store i64 %r6695, ptr %t6696
  %r6697 = load i64, ptr %t6696
  %r6698 = call i64 @rt_box_free(i64 %r6697)
  store i64 %r6698, ptr %t6699
  %r6700 = load i64, ptr %t6699
  ret i64 %r6700
}
define i64 @rt_set_hooks(i64 %a171,i64 %a172) {
entry:
  %t6701 = alloca i64
  %t6702 = alloca i64
  %t6703 = alloca i64
  %t6706 = alloca i64
  %t6709 = alloca i64
  %t6710 = alloca i64
  %t6713 = alloca i64
  %t6716 = alloca i64
  store i64 %a171, ptr %t6701
  store i64 %a172, ptr %t6702
  store i64 11, ptr %t6703
  %r6704 = load i64, ptr %t6703
  %r6705 = load i64, ptr %t6701
  store i64 %r6705, ptr %t6706
  %r6707 = load i64, ptr %t6706
  %r6708 = call i64 @rt_set_st(i64 %r6704,i64 %r6707)
  store i64 %r6708, ptr %t6709
  store i64 12, ptr %t6710
  %r6711 = load i64, ptr %t6710
  %r6712 = load i64, ptr %t6702
  store i64 %r6712, ptr %t6713
  %r6714 = load i64, ptr %t6713
  %r6715 = call i64 @rt_set_st(i64 %r6711,i64 %r6714)
  store i64 %r6715, ptr %t6716
  ret i64 0
}
define i64 @rt_runtime_init() {
entry:
  %t6718 = alloca i64
  %t6720 = alloca i64
  %t6722 = alloca i64
  %t6723 = alloca i64
  %t6728 = alloca i64
  %t6735 = alloca i64
  %t6737 = alloca i64
  %t6740 = alloca i64
  %t6741 = alloca i64
  %t6743 = alloca i64
  %t6746 = alloca i64
  %t6731 = alloca i64
  %r6717 = call i64 @tr_stats_wanted()
  store i64 %r6717, ptr %t6718
  %r6719 = load i64, ptr %t6718
  store i64 %r6719, ptr %t6720
  %r6721 = load i64, ptr %t6720
  store i64 %r6721, ptr %t6722
  store i64 0, ptr %t6723
  %r6724 = load i64, ptr %t6722
  %r6725 = load i64, ptr %t6723
  %r6726 = icmp ne i64 %r6724, %r6725
  %r6727 = zext i1 %r6726 to i64
  store i64 %r6727, ptr %t6728
  %r6729 = load i64, ptr %t6728
  %r6730 = icmp ne i64 %r6729, 0
  store i64 zeroinitializer, ptr %t6731
  br i1 %r6730, label %L6732, label %L6734
L6732:
  store i64 13, ptr %t6735
  %r6736 = load i64, ptr %t6735
  store i64 1, ptr %t6737
  %r6738 = load i64, ptr %t6737
  %r6739 = call i64 @rt_set_st(i64 %r6736,i64 %r6738)
  store i64 %r6739, ptr %t6740
  store i64 3, ptr %t6741
  %r6742 = load i64, ptr %t6741
  store i64 1, ptr %t6743
  %r6744 = load i64, ptr %t6743
  %r6745 = call i64 @rt_set_shared(i64 %r6742,i64 %r6744)
  store i64 %r6745, ptr %t6746
  call void @tr_at_exit()
  store i64 0, ptr %t6731
  br label %L6734
L6734:
  %r6747 = load i64, ptr %t6731
  ret i64 %r6747
}
define i64 @rt_set_stats(i64 %a173) {
entry:
  %t6748 = alloca i64
  %t6749 = alloca i64
  %t6752 = alloca i64
  %t6755 = alloca i64
  store i64 %a173, ptr %t6748
  store i64 13, ptr %t6749
  %r6750 = load i64, ptr %t6749
  %r6751 = load i64, ptr %t6748
  store i64 %r6751, ptr %t6752
  %r6753 = load i64, ptr %t6752
  %r6754 = call i64 @rt_set_st(i64 %r6750,i64 %r6753)
  store i64 %r6754, ptr %t6755
  ret i64 0
}
define i64 @rt_runtime_finish() {
entry:
  %t6756 = alloca i64
  %t6759 = alloca i64
  %t6760 = alloca i64
  %t6765 = alloca i64
  %t6768 = alloca i64
  %t6774 = alloca i64
  %t6775 = alloca i64
  %t6778 = alloca i64
  %t6781 = alloca i64
  %t6783 = alloca i64
  %t6784 = alloca i64
  %t6787 = alloca i64
  %t6790 = alloca i64
  %t6792 = alloca i64
  %t6793 = alloca i64
  %t6796 = alloca i64
  %t6799 = alloca i64
  %t6801 = alloca i64
  %t6802 = alloca i64
  %t6805 = alloca i64
  %t6808 = alloca i64
  %t6810 = alloca i64
  %t6811 = alloca i64
  %t6814 = alloca i64
  %t6817 = alloca i64
  %t6818 = alloca i64
  %t6821 = alloca i64
  store i64 13, ptr %t6756
  %r6757 = load i64, ptr %t6756
  %r6758 = call i64 @rt_st(i64 %r6757)
  store i64 %r6758, ptr %t6759
  store i64 0, ptr %t6760
  %r6761 = load i64, ptr %t6759
  %r6762 = load i64, ptr %t6760
  %r6763 = icmp eq i64 %r6761, %r6762
  %r6764 = zext i1 %r6763 to i64
  store i64 %r6764, ptr %t6765
  %r6766 = load i64, ptr %t6765
  %r6767 = icmp ne i64 %r6766, 0
  store i64 zeroinitializer, ptr %t6768
  br i1 %r6767, label %L6769, label %L6771
L6769:
  ret i64 0
L6772:
  store i64 0, ptr %t6768
  br label %L6771
L6771:
  %r6773 = call i64 @rt_m_stats_a()
  store i64 %r6773, ptr %t6774
  store i64 4, ptr %t6775
  %r6776 = load i64, ptr %t6775
  %r6777 = call i64 @rt_st(i64 %r6776)
  store i64 %r6777, ptr %t6778
  %r6779 = load i64, ptr %t6778
  %r6780 = call i64 @rt_err_int(i64 %r6779)
  store i64 %r6780, ptr %t6781
  %r6782 = call i64 @rt_m_stats_b()
  store i64 %r6782, ptr %t6783
  store i64 9, ptr %t6784
  %r6785 = load i64, ptr %t6784
  %r6786 = call i64 @rt_st(i64 %r6785)
  store i64 %r6786, ptr %t6787
  %r6788 = load i64, ptr %t6787
  %r6789 = call i64 @rt_err_int(i64 %r6788)
  store i64 %r6789, ptr %t6790
  %r6791 = call i64 @rt_m_stats_c()
  store i64 %r6791, ptr %t6792
  store i64 10, ptr %t6793
  %r6794 = load i64, ptr %t6793
  %r6795 = call i64 @rt_st(i64 %r6794)
  store i64 %r6795, ptr %t6796
  %r6797 = load i64, ptr %t6796
  %r6798 = call i64 @rt_err_int(i64 %r6797)
  store i64 %r6798, ptr %t6799
  %r6800 = call i64 @rt_m_stats_d()
  store i64 %r6800, ptr %t6801
  store i64 1, ptr %t6802
  %r6803 = load i64, ptr %t6802
  %r6804 = call i64 @rt_st(i64 %r6803)
  store i64 %r6804, ptr %t6805
  %r6806 = load i64, ptr %t6805
  %r6807 = call i64 @rt_err_int(i64 %r6806)
  store i64 %r6807, ptr %t6808
  %r6809 = call i64 @rt_m_stats_b()
  store i64 %r6809, ptr %t6810
  store i64 6, ptr %t6811
  %r6812 = load i64, ptr %t6811
  %r6813 = call i64 @rt_st(i64 %r6812)
  store i64 %r6813, ptr %t6814
  %r6815 = load i64, ptr %t6814
  %r6816 = call i64 @rt_err_int(i64 %r6815)
  store i64 %r6816, ptr %t6817
  store i64 10, ptr %t6818
  %r6819 = load i64, ptr %t6818
  %r6820 = call i64 @rt_err(i64 %r6819)
  store i64 %r6820, ptr %t6821
  ret i64 0
}
define i64 @rt_m_task_args() {
entry:
  %t6822 = alloca i64
  %t6825 = alloca i64
  %t6826 = alloca i64
  %t6829 = alloca i64
  %t6830 = alloca i64
  %t6833 = alloca i64
  %t6834 = alloca i64
  %t6837 = alloca i64
  %t6838 = alloca i64
  %t6841 = alloca i64
  %t6842 = alloca i64
  %t6845 = alloca i64
  %t6846 = alloca i64
  %t6849 = alloca i64
  %t6850 = alloca i64
  %t6853 = alloca i64
  %t6854 = alloca i64
  %t6857 = alloca i64
  %t6858 = alloca i64
  %t6861 = alloca i64
  %t6862 = alloca i64
  %t6865 = alloca i64
  %t6866 = alloca i64
  %t6869 = alloca i64
  %t6870 = alloca i64
  %t6873 = alloca i64
  %t6874 = alloca i64
  %t6877 = alloca i64
  %t6878 = alloca i64
  %t6881 = alloca i64
  %t6882 = alloca i64
  %t6885 = alloca i64
  %t6886 = alloca i64
  %t6889 = alloca i64
  %t6890 = alloca i64
  %t6893 = alloca i64
  %t6894 = alloca i64
  %t6897 = alloca i64
  %t6898 = alloca i64
  %t6901 = alloca i64
  %t6902 = alloca i64
  %t6905 = alloca i64
  %t6906 = alloca i64
  %t6909 = alloca i64
  %t6910 = alloca i64
  %t6913 = alloca i64
  %t6914 = alloca i64
  %t6917 = alloca i64
  %t6918 = alloca i64
  %t6921 = alloca i64
  %t6922 = alloca i64
  %t6925 = alloca i64
  %t6926 = alloca i64
  %t6929 = alloca i64
  store i64 105, ptr %t6822
  %r6823 = load i64, ptr %t6822
  %r6824 = call i64 @rt_err(i64 %r6823)
  store i64 %r6824, ptr %t6825
  store i64 110, ptr %t6826
  %r6827 = load i64, ptr %t6826
  %r6828 = call i64 @rt_err(i64 %r6827)
  store i64 %r6828, ptr %t6829
  store i64 118, ptr %t6830
  %r6831 = load i64, ptr %t6830
  %r6832 = call i64 @rt_err(i64 %r6831)
  store i64 %r6832, ptr %t6833
  store i64 97, ptr %t6834
  %r6835 = load i64, ptr %t6834
  %r6836 = call i64 @rt_err(i64 %r6835)
  store i64 %r6836, ptr %t6837
  store i64 108, ptr %t6838
  %r6839 = load i64, ptr %t6838
  %r6840 = call i64 @rt_err(i64 %r6839)
  store i64 %r6840, ptr %t6841
  store i64 105, ptr %t6842
  %r6843 = load i64, ptr %t6842
  %r6844 = call i64 @rt_err(i64 %r6843)
  store i64 %r6844, ptr %t6845
  store i64 100, ptr %t6846
  %r6847 = load i64, ptr %t6846
  %r6848 = call i64 @rt_err(i64 %r6847)
  store i64 %r6848, ptr %t6849
  store i64 32, ptr %t6850
  %r6851 = load i64, ptr %t6850
  %r6852 = call i64 @rt_err(i64 %r6851)
  store i64 %r6852, ptr %t6853
  store i64 116, ptr %t6854
  %r6855 = load i64, ptr %t6854
  %r6856 = call i64 @rt_err(i64 %r6855)
  store i64 %r6856, ptr %t6857
  store i64 97, ptr %t6858
  %r6859 = load i64, ptr %t6858
  %r6860 = call i64 @rt_err(i64 %r6859)
  store i64 %r6860, ptr %t6861
  store i64 115, ptr %t6862
  %r6863 = load i64, ptr %t6862
  %r6864 = call i64 @rt_err(i64 %r6863)
  store i64 %r6864, ptr %t6865
  store i64 107, ptr %t6866
  %r6867 = load i64, ptr %t6866
  %r6868 = call i64 @rt_err(i64 %r6867)
  store i64 %r6868, ptr %t6869
  store i64 32, ptr %t6870
  %r6871 = load i64, ptr %t6870
  %r6872 = call i64 @rt_err(i64 %r6871)
  store i64 %r6872, ptr %t6873
  store i64 97, ptr %t6874
  %r6875 = load i64, ptr %t6874
  %r6876 = call i64 @rt_err(i64 %r6875)
  store i64 %r6876, ptr %t6877
  store i64 114, ptr %t6878
  %r6879 = load i64, ptr %t6878
  %r6880 = call i64 @rt_err(i64 %r6879)
  store i64 %r6880, ptr %t6881
  store i64 103, ptr %t6882
  %r6883 = load i64, ptr %t6882
  %r6884 = call i64 @rt_err(i64 %r6883)
  store i64 %r6884, ptr %t6885
  store i64 117, ptr %t6886
  %r6887 = load i64, ptr %t6886
  %r6888 = call i64 @rt_err(i64 %r6887)
  store i64 %r6888, ptr %t6889
  store i64 109, ptr %t6890
  %r6891 = load i64, ptr %t6890
  %r6892 = call i64 @rt_err(i64 %r6891)
  store i64 %r6892, ptr %t6893
  store i64 101, ptr %t6894
  %r6895 = load i64, ptr %t6894
  %r6896 = call i64 @rt_err(i64 %r6895)
  store i64 %r6896, ptr %t6897
  store i64 110, ptr %t6898
  %r6899 = load i64, ptr %t6898
  %r6900 = call i64 @rt_err(i64 %r6899)
  store i64 %r6900, ptr %t6901
  store i64 116, ptr %t6902
  %r6903 = load i64, ptr %t6902
  %r6904 = call i64 @rt_err(i64 %r6903)
  store i64 %r6904, ptr %t6905
  store i64 32, ptr %t6906
  %r6907 = load i64, ptr %t6906
  %r6908 = call i64 @rt_err(i64 %r6907)
  store i64 %r6908, ptr %t6909
  store i64 97, ptr %t6910
  %r6911 = load i64, ptr %t6910
  %r6912 = call i64 @rt_err(i64 %r6911)
  store i64 %r6912, ptr %t6913
  store i64 114, ptr %t6914
  %r6915 = load i64, ptr %t6914
  %r6916 = call i64 @rt_err(i64 %r6915)
  store i64 %r6916, ptr %t6917
  store i64 114, ptr %t6918
  %r6919 = load i64, ptr %t6918
  %r6920 = call i64 @rt_err(i64 %r6919)
  store i64 %r6920, ptr %t6921
  store i64 97, ptr %t6922
  %r6923 = load i64, ptr %t6922
  %r6924 = call i64 @rt_err(i64 %r6923)
  store i64 %r6924, ptr %t6925
  store i64 121, ptr %t6926
  %r6927 = load i64, ptr %t6926
  %r6928 = call i64 @rt_err(i64 %r6927)
  store i64 %r6928, ptr %t6929
  ret i64 0
}
define i64 @rt_m_task_alloc() {
entry:
  %t6930 = alloca i64
  %t6933 = alloca i64
  %t6934 = alloca i64
  %t6937 = alloca i64
  %t6938 = alloca i64
  %t6941 = alloca i64
  %t6942 = alloca i64
  %t6945 = alloca i64
  %t6946 = alloca i64
  %t6949 = alloca i64
  %t6950 = alloca i64
  %t6953 = alloca i64
  %t6954 = alloca i64
  %t6957 = alloca i64
  %t6958 = alloca i64
  %t6961 = alloca i64
  %t6962 = alloca i64
  %t6965 = alloca i64
  %t6966 = alloca i64
  %t6969 = alloca i64
  %t6970 = alloca i64
  %t6973 = alloca i64
  %t6974 = alloca i64
  %t6977 = alloca i64
  %t6978 = alloca i64
  %t6981 = alloca i64
  %t6982 = alloca i64
  %t6985 = alloca i64
  %t6986 = alloca i64
  %t6989 = alloca i64
  %t6990 = alloca i64
  %t6993 = alloca i64
  %t6994 = alloca i64
  %t6997 = alloca i64
  %t6998 = alloca i64
  %t7001 = alloca i64
  %t7002 = alloca i64
  %t7005 = alloca i64
  %t7006 = alloca i64
  %t7009 = alloca i64
  %t7010 = alloca i64
  %t7013 = alloca i64
  %t7014 = alloca i64
  %t7017 = alloca i64
  store i64 116, ptr %t6930
  %r6931 = load i64, ptr %t6930
  %r6932 = call i64 @rt_err(i64 %r6931)
  store i64 %r6932, ptr %t6933
  store i64 97, ptr %t6934
  %r6935 = load i64, ptr %t6934
  %r6936 = call i64 @rt_err(i64 %r6935)
  store i64 %r6936, ptr %t6937
  store i64 115, ptr %t6938
  %r6939 = load i64, ptr %t6938
  %r6940 = call i64 @rt_err(i64 %r6939)
  store i64 %r6940, ptr %t6941
  store i64 107, ptr %t6942
  %r6943 = load i64, ptr %t6942
  %r6944 = call i64 @rt_err(i64 %r6943)
  store i64 %r6944, ptr %t6945
  store i64 32, ptr %t6946
  %r6947 = load i64, ptr %t6946
  %r6948 = call i64 @rt_err(i64 %r6947)
  store i64 %r6948, ptr %t6949
  store i64 97, ptr %t6950
  %r6951 = load i64, ptr %t6950
  %r6952 = call i64 @rt_err(i64 %r6951)
  store i64 %r6952, ptr %t6953
  store i64 108, ptr %t6954
  %r6955 = load i64, ptr %t6954
  %r6956 = call i64 @rt_err(i64 %r6955)
  store i64 %r6956, ptr %t6957
  store i64 108, ptr %t6958
  %r6959 = load i64, ptr %t6958
  %r6960 = call i64 @rt_err(i64 %r6959)
  store i64 %r6960, ptr %t6961
  store i64 111, ptr %t6962
  %r6963 = load i64, ptr %t6962
  %r6964 = call i64 @rt_err(i64 %r6963)
  store i64 %r6964, ptr %t6965
  store i64 99, ptr %t6966
  %r6967 = load i64, ptr %t6966
  %r6968 = call i64 @rt_err(i64 %r6967)
  store i64 %r6968, ptr %t6969
  store i64 97, ptr %t6970
  %r6971 = load i64, ptr %t6970
  %r6972 = call i64 @rt_err(i64 %r6971)
  store i64 %r6972, ptr %t6973
  store i64 116, ptr %t6974
  %r6975 = load i64, ptr %t6974
  %r6976 = call i64 @rt_err(i64 %r6975)
  store i64 %r6976, ptr %t6977
  store i64 105, ptr %t6978
  %r6979 = load i64, ptr %t6978
  %r6980 = call i64 @rt_err(i64 %r6979)
  store i64 %r6980, ptr %t6981
  store i64 111, ptr %t6982
  %r6983 = load i64, ptr %t6982
  %r6984 = call i64 @rt_err(i64 %r6983)
  store i64 %r6984, ptr %t6985
  store i64 110, ptr %t6986
  %r6987 = load i64, ptr %t6986
  %r6988 = call i64 @rt_err(i64 %r6987)
  store i64 %r6988, ptr %t6989
  store i64 32, ptr %t6990
  %r6991 = load i64, ptr %t6990
  %r6992 = call i64 @rt_err(i64 %r6991)
  store i64 %r6992, ptr %t6993
  store i64 102, ptr %t6994
  %r6995 = load i64, ptr %t6994
  %r6996 = call i64 @rt_err(i64 %r6995)
  store i64 %r6996, ptr %t6997
  store i64 97, ptr %t6998
  %r6999 = load i64, ptr %t6998
  %r7000 = call i64 @rt_err(i64 %r6999)
  store i64 %r7000, ptr %t7001
  store i64 105, ptr %t7002
  %r7003 = load i64, ptr %t7002
  %r7004 = call i64 @rt_err(i64 %r7003)
  store i64 %r7004, ptr %t7005
  store i64 108, ptr %t7006
  %r7007 = load i64, ptr %t7006
  %r7008 = call i64 @rt_err(i64 %r7007)
  store i64 %r7008, ptr %t7009
  store i64 101, ptr %t7010
  %r7011 = load i64, ptr %t7010
  %r7012 = call i64 @rt_err(i64 %r7011)
  store i64 %r7012, ptr %t7013
  store i64 100, ptr %t7014
  %r7015 = load i64, ptr %t7014
  %r7016 = call i64 @rt_err(i64 %r7015)
  store i64 %r7016, ptr %t7017
  ret i64 0
}
define i64 @rt_m_task_input() {
entry:
  %t7018 = alloca i64
  %t7021 = alloca i64
  %t7022 = alloca i64
  %t7025 = alloca i64
  %t7026 = alloca i64
  %t7029 = alloca i64
  %t7030 = alloca i64
  %t7033 = alloca i64
  %t7034 = alloca i64
  %t7037 = alloca i64
  %t7038 = alloca i64
  %t7041 = alloca i64
  %t7042 = alloca i64
  %t7045 = alloca i64
  %t7046 = alloca i64
  %t7049 = alloca i64
  %t7050 = alloca i64
  %t7053 = alloca i64
  %t7054 = alloca i64
  %t7057 = alloca i64
  %t7058 = alloca i64
  %t7061 = alloca i64
  %t7062 = alloca i64
  %t7065 = alloca i64
  %t7066 = alloca i64
  %t7069 = alloca i64
  %t7070 = alloca i64
  %t7073 = alloca i64
  %t7074 = alloca i64
  %t7077 = alloca i64
  %t7078 = alloca i64
  %t7081 = alloca i64
  %t7082 = alloca i64
  %t7085 = alloca i64
  %t7086 = alloca i64
  %t7089 = alloca i64
  %t7090 = alloca i64
  %t7093 = alloca i64
  %t7094 = alloca i64
  %t7097 = alloca i64
  %t7098 = alloca i64
  %t7101 = alloca i64
  %t7102 = alloca i64
  %t7105 = alloca i64
  %t7106 = alloca i64
  %t7109 = alloca i64
  %t7110 = alloca i64
  %t7113 = alloca i64
  %t7114 = alloca i64
  %t7117 = alloca i64
  %t7118 = alloca i64
  %t7121 = alloca i64
  %t7122 = alloca i64
  %t7125 = alloca i64
  %t7126 = alloca i64
  %t7129 = alloca i64
  %t7130 = alloca i64
  %t7133 = alloca i64
  %t7134 = alloca i64
  %t7137 = alloca i64
  %t7138 = alloca i64
  %t7141 = alloca i64
  store i64 116, ptr %t7018
  %r7019 = load i64, ptr %t7018
  %r7020 = call i64 @rt_err(i64 %r7019)
  store i64 %r7020, ptr %t7021
  store i64 97, ptr %t7022
  %r7023 = load i64, ptr %t7022
  %r7024 = call i64 @rt_err(i64 %r7023)
  store i64 %r7024, ptr %t7025
  store i64 115, ptr %t7026
  %r7027 = load i64, ptr %t7026
  %r7028 = call i64 @rt_err(i64 %r7027)
  store i64 %r7028, ptr %t7029
  store i64 107, ptr %t7030
  %r7031 = load i64, ptr %t7030
  %r7032 = call i64 @rt_err(i64 %r7031)
  store i64 %r7032, ptr %t7033
  store i64 32, ptr %t7034
  %r7035 = load i64, ptr %t7034
  %r7036 = call i64 @rt_err(i64 %r7035)
  store i64 %r7036, ptr %t7037
  store i64 97, ptr %t7038
  %r7039 = load i64, ptr %t7038
  %r7040 = call i64 @rt_err(i64 %r7039)
  store i64 %r7040, ptr %t7041
  store i64 114, ptr %t7042
  %r7043 = load i64, ptr %t7042
  %r7044 = call i64 @rt_err(i64 %r7043)
  store i64 %r7044, ptr %t7045
  store i64 103, ptr %t7046
  %r7047 = load i64, ptr %t7046
  %r7048 = call i64 @rt_err(i64 %r7047)
  store i64 %r7048, ptr %t7049
  store i64 117, ptr %t7050
  %r7051 = load i64, ptr %t7050
  %r7052 = call i64 @rt_err(i64 %r7051)
  store i64 %r7052, ptr %t7053
  store i64 109, ptr %t7054
  %r7055 = load i64, ptr %t7054
  %r7056 = call i64 @rt_err(i64 %r7055)
  store i64 %r7056, ptr %t7057
  store i64 101, ptr %t7058
  %r7059 = load i64, ptr %t7058
  %r7060 = call i64 @rt_err(i64 %r7059)
  store i64 %r7060, ptr %t7061
  store i64 110, ptr %t7062
  %r7063 = load i64, ptr %t7062
  %r7064 = call i64 @rt_err(i64 %r7063)
  store i64 %r7064, ptr %t7065
  store i64 116, ptr %t7066
  %r7067 = load i64, ptr %t7066
  %r7068 = call i64 @rt_err(i64 %r7067)
  store i64 %r7068, ptr %t7069
  store i64 32, ptr %t7070
  %r7071 = load i64, ptr %t7070
  %r7072 = call i64 @rt_err(i64 %r7071)
  store i64 %r7072, ptr %t7073
  store i64 97, ptr %t7074
  %r7075 = load i64, ptr %t7074
  %r7076 = call i64 @rt_err(i64 %r7075)
  store i64 %r7076, ptr %t7077
  store i64 108, ptr %t7078
  %r7079 = load i64, ptr %t7078
  %r7080 = call i64 @rt_err(i64 %r7079)
  store i64 %r7080, ptr %t7081
  store i64 108, ptr %t7082
  %r7083 = load i64, ptr %t7082
  %r7084 = call i64 @rt_err(i64 %r7083)
  store i64 %r7084, ptr %t7085
  store i64 111, ptr %t7086
  %r7087 = load i64, ptr %t7086
  %r7088 = call i64 @rt_err(i64 %r7087)
  store i64 %r7088, ptr %t7089
  store i64 99, ptr %t7090
  %r7091 = load i64, ptr %t7090
  %r7092 = call i64 @rt_err(i64 %r7091)
  store i64 %r7092, ptr %t7093
  store i64 97, ptr %t7094
  %r7095 = load i64, ptr %t7094
  %r7096 = call i64 @rt_err(i64 %r7095)
  store i64 %r7096, ptr %t7097
  store i64 116, ptr %t7098
  %r7099 = load i64, ptr %t7098
  %r7100 = call i64 @rt_err(i64 %r7099)
  store i64 %r7100, ptr %t7101
  store i64 105, ptr %t7102
  %r7103 = load i64, ptr %t7102
  %r7104 = call i64 @rt_err(i64 %r7103)
  store i64 %r7104, ptr %t7105
  store i64 111, ptr %t7106
  %r7107 = load i64, ptr %t7106
  %r7108 = call i64 @rt_err(i64 %r7107)
  store i64 %r7108, ptr %t7109
  store i64 110, ptr %t7110
  %r7111 = load i64, ptr %t7110
  %r7112 = call i64 @rt_err(i64 %r7111)
  store i64 %r7112, ptr %t7113
  store i64 32, ptr %t7114
  %r7115 = load i64, ptr %t7114
  %r7116 = call i64 @rt_err(i64 %r7115)
  store i64 %r7116, ptr %t7117
  store i64 102, ptr %t7118
  %r7119 = load i64, ptr %t7118
  %r7120 = call i64 @rt_err(i64 %r7119)
  store i64 %r7120, ptr %t7121
  store i64 97, ptr %t7122
  %r7123 = load i64, ptr %t7122
  %r7124 = call i64 @rt_err(i64 %r7123)
  store i64 %r7124, ptr %t7125
  store i64 105, ptr %t7126
  %r7127 = load i64, ptr %t7126
  %r7128 = call i64 @rt_err(i64 %r7127)
  store i64 %r7128, ptr %t7129
  store i64 108, ptr %t7130
  %r7131 = load i64, ptr %t7130
  %r7132 = call i64 @rt_err(i64 %r7131)
  store i64 %r7132, ptr %t7133
  store i64 101, ptr %t7134
  %r7135 = load i64, ptr %t7134
  %r7136 = call i64 @rt_err(i64 %r7135)
  store i64 %r7136, ptr %t7137
  store i64 100, ptr %t7138
  %r7139 = load i64, ptr %t7138
  %r7140 = call i64 @rt_err(i64 %r7139)
  store i64 %r7140, ptr %t7141
  ret i64 0
}
define i64 @rt_m_task_start() {
entry:
  %t7142 = alloca i64
  %t7145 = alloca i64
  %t7146 = alloca i64
  %t7149 = alloca i64
  %t7150 = alloca i64
  %t7153 = alloca i64
  %t7154 = alloca i64
  %t7157 = alloca i64
  %t7158 = alloca i64
  %t7161 = alloca i64
  %t7162 = alloca i64
  %t7165 = alloca i64
  %t7166 = alloca i64
  %t7169 = alloca i64
  %t7170 = alloca i64
  %t7173 = alloca i64
  %t7174 = alloca i64
  %t7177 = alloca i64
  %t7178 = alloca i64
  %t7181 = alloca i64
  %t7182 = alloca i64
  %t7185 = alloca i64
  %t7186 = alloca i64
  %t7189 = alloca i64
  %t7190 = alloca i64
  %t7193 = alloca i64
  %t7194 = alloca i64
  %t7197 = alloca i64
  %t7198 = alloca i64
  %t7201 = alloca i64
  %t7202 = alloca i64
  %t7205 = alloca i64
  %t7206 = alloca i64
  %t7209 = alloca i64
  %t7210 = alloca i64
  %t7213 = alloca i64
  %t7214 = alloca i64
  %t7217 = alloca i64
  %t7218 = alloca i64
  %t7221 = alloca i64
  %t7222 = alloca i64
  %t7225 = alloca i64
  %t7226 = alloca i64
  %t7229 = alloca i64
  store i64 119, ptr %t7142
  %r7143 = load i64, ptr %t7142
  %r7144 = call i64 @rt_err(i64 %r7143)
  store i64 %r7144, ptr %t7145
  store i64 111, ptr %t7146
  %r7147 = load i64, ptr %t7146
  %r7148 = call i64 @rt_err(i64 %r7147)
  store i64 %r7148, ptr %t7149
  store i64 114, ptr %t7150
  %r7151 = load i64, ptr %t7150
  %r7152 = call i64 @rt_err(i64 %r7151)
  store i64 %r7152, ptr %t7153
  store i64 107, ptr %t7154
  %r7155 = load i64, ptr %t7154
  %r7156 = call i64 @rt_err(i64 %r7155)
  store i64 %r7156, ptr %t7157
  store i64 101, ptr %t7158
  %r7159 = load i64, ptr %t7158
  %r7160 = call i64 @rt_err(i64 %r7159)
  store i64 %r7160, ptr %t7161
  store i64 114, ptr %t7162
  %r7163 = load i64, ptr %t7162
  %r7164 = call i64 @rt_err(i64 %r7163)
  store i64 %r7164, ptr %t7165
  store i64 32, ptr %t7166
  %r7167 = load i64, ptr %t7166
  %r7168 = call i64 @rt_err(i64 %r7167)
  store i64 %r7168, ptr %t7169
  store i64 99, ptr %t7170
  %r7171 = load i64, ptr %t7170
  %r7172 = call i64 @rt_err(i64 %r7171)
  store i64 %r7172, ptr %t7173
  store i64 114, ptr %t7174
  %r7175 = load i64, ptr %t7174
  %r7176 = call i64 @rt_err(i64 %r7175)
  store i64 %r7176, ptr %t7177
  store i64 101, ptr %t7178
  %r7179 = load i64, ptr %t7178
  %r7180 = call i64 @rt_err(i64 %r7179)
  store i64 %r7180, ptr %t7181
  store i64 97, ptr %t7182
  %r7183 = load i64, ptr %t7182
  %r7184 = call i64 @rt_err(i64 %r7183)
  store i64 %r7184, ptr %t7185
  store i64 116, ptr %t7186
  %r7187 = load i64, ptr %t7186
  %r7188 = call i64 @rt_err(i64 %r7187)
  store i64 %r7188, ptr %t7189
  store i64 105, ptr %t7190
  %r7191 = load i64, ptr %t7190
  %r7192 = call i64 @rt_err(i64 %r7191)
  store i64 %r7192, ptr %t7193
  store i64 111, ptr %t7194
  %r7195 = load i64, ptr %t7194
  %r7196 = call i64 @rt_err(i64 %r7195)
  store i64 %r7196, ptr %t7197
  store i64 110, ptr %t7198
  %r7199 = load i64, ptr %t7198
  %r7200 = call i64 @rt_err(i64 %r7199)
  store i64 %r7200, ptr %t7201
  store i64 32, ptr %t7202
  %r7203 = load i64, ptr %t7202
  %r7204 = call i64 @rt_err(i64 %r7203)
  store i64 %r7204, ptr %t7205
  store i64 102, ptr %t7206
  %r7207 = load i64, ptr %t7206
  %r7208 = call i64 @rt_err(i64 %r7207)
  store i64 %r7208, ptr %t7209
  store i64 97, ptr %t7210
  %r7211 = load i64, ptr %t7210
  %r7212 = call i64 @rt_err(i64 %r7211)
  store i64 %r7212, ptr %t7213
  store i64 105, ptr %t7214
  %r7215 = load i64, ptr %t7214
  %r7216 = call i64 @rt_err(i64 %r7215)
  store i64 %r7216, ptr %t7217
  store i64 108, ptr %t7218
  %r7219 = load i64, ptr %t7218
  %r7220 = call i64 @rt_err(i64 %r7219)
  store i64 %r7220, ptr %t7221
  store i64 101, ptr %t7222
  %r7223 = load i64, ptr %t7222
  %r7224 = call i64 @rt_err(i64 %r7223)
  store i64 %r7224, ptr %t7225
  store i64 100, ptr %t7226
  %r7227 = load i64, ptr %t7226
  %r7228 = call i64 @rt_err(i64 %r7227)
  store i64 %r7228, ptr %t7229
  ret i64 0
}
define i64 @rt_m_task_join() {
entry:
  %t7230 = alloca i64
  %t7233 = alloca i64
  %t7234 = alloca i64
  %t7237 = alloca i64
  %t7238 = alloca i64
  %t7241 = alloca i64
  %t7242 = alloca i64
  %t7245 = alloca i64
  %t7246 = alloca i64
  %t7249 = alloca i64
  %t7250 = alloca i64
  %t7253 = alloca i64
  %t7254 = alloca i64
  %t7257 = alloca i64
  %t7258 = alloca i64
  %t7261 = alloca i64
  %t7262 = alloca i64
  %t7265 = alloca i64
  %t7266 = alloca i64
  %t7269 = alloca i64
  %t7270 = alloca i64
  %t7273 = alloca i64
  store i64 106, ptr %t7230
  %r7231 = load i64, ptr %t7230
  %r7232 = call i64 @rt_err(i64 %r7231)
  store i64 %r7232, ptr %t7233
  store i64 111, ptr %t7234
  %r7235 = load i64, ptr %t7234
  %r7236 = call i64 @rt_err(i64 %r7235)
  store i64 %r7236, ptr %t7237
  store i64 105, ptr %t7238
  %r7239 = load i64, ptr %t7238
  %r7240 = call i64 @rt_err(i64 %r7239)
  store i64 %r7240, ptr %t7241
  store i64 110, ptr %t7242
  %r7243 = load i64, ptr %t7242
  %r7244 = call i64 @rt_err(i64 %r7243)
  store i64 %r7244, ptr %t7245
  store i64 32, ptr %t7246
  %r7247 = load i64, ptr %t7246
  %r7248 = call i64 @rt_err(i64 %r7247)
  store i64 %r7248, ptr %t7249
  store i64 102, ptr %t7250
  %r7251 = load i64, ptr %t7250
  %r7252 = call i64 @rt_err(i64 %r7251)
  store i64 %r7252, ptr %t7253
  store i64 97, ptr %t7254
  %r7255 = load i64, ptr %t7254
  %r7256 = call i64 @rt_err(i64 %r7255)
  store i64 %r7256, ptr %t7257
  store i64 105, ptr %t7258
  %r7259 = load i64, ptr %t7258
  %r7260 = call i64 @rt_err(i64 %r7259)
  store i64 %r7260, ptr %t7261
  store i64 108, ptr %t7262
  %r7263 = load i64, ptr %t7262
  %r7264 = call i64 @rt_err(i64 %r7263)
  store i64 %r7264, ptr %t7265
  store i64 101, ptr %t7266
  %r7267 = load i64, ptr %t7266
  %r7268 = call i64 @rt_err(i64 %r7267)
  store i64 %r7268, ptr %t7269
  store i64 100, ptr %t7270
  %r7271 = load i64, ptr %t7270
  %r7272 = call i64 @rt_err(i64 %r7271)
  store i64 %r7272, ptr %t7273
  ret i64 0
}
define i64 @rt_m_sig_alloc() {
entry:
  %t7274 = alloca i64
  %t7277 = alloca i64
  %t7278 = alloca i64
  %t7281 = alloca i64
  %t7282 = alloca i64
  %t7285 = alloca i64
  %t7286 = alloca i64
  %t7289 = alloca i64
  %t7290 = alloca i64
  %t7293 = alloca i64
  %t7294 = alloca i64
  %t7297 = alloca i64
  %t7298 = alloca i64
  %t7301 = alloca i64
  %t7302 = alloca i64
  %t7305 = alloca i64
  %t7306 = alloca i64
  %t7309 = alloca i64
  %t7310 = alloca i64
  %t7313 = alloca i64
  %t7314 = alloca i64
  %t7317 = alloca i64
  %t7318 = alloca i64
  %t7321 = alloca i64
  %t7322 = alloca i64
  %t7325 = alloca i64
  %t7326 = alloca i64
  %t7329 = alloca i64
  %t7330 = alloca i64
  %t7333 = alloca i64
  %t7334 = alloca i64
  %t7337 = alloca i64
  %t7338 = alloca i64
  %t7341 = alloca i64
  %t7342 = alloca i64
  %t7345 = alloca i64
  %t7346 = alloca i64
  %t7349 = alloca i64
  %t7350 = alloca i64
  %t7353 = alloca i64
  %t7354 = alloca i64
  %t7357 = alloca i64
  %t7358 = alloca i64
  %t7361 = alloca i64
  %t7362 = alloca i64
  %t7365 = alloca i64
  %t7366 = alloca i64
  %t7369 = alloca i64
  store i64 115, ptr %t7274
  %r7275 = load i64, ptr %t7274
  %r7276 = call i64 @rt_err(i64 %r7275)
  store i64 %r7276, ptr %t7277
  store i64 105, ptr %t7278
  %r7279 = load i64, ptr %t7278
  %r7280 = call i64 @rt_err(i64 %r7279)
  store i64 %r7280, ptr %t7281
  store i64 103, ptr %t7282
  %r7283 = load i64, ptr %t7282
  %r7284 = call i64 @rt_err(i64 %r7283)
  store i64 %r7284, ptr %t7285
  store i64 110, ptr %t7286
  %r7287 = load i64, ptr %t7286
  %r7288 = call i64 @rt_err(i64 %r7287)
  store i64 %r7288, ptr %t7289
  store i64 97, ptr %t7290
  %r7291 = load i64, ptr %t7290
  %r7292 = call i64 @rt_err(i64 %r7291)
  store i64 %r7292, ptr %t7293
  store i64 108, ptr %t7294
  %r7295 = load i64, ptr %t7294
  %r7296 = call i64 @rt_err(i64 %r7295)
  store i64 %r7296, ptr %t7297
  store i64 32, ptr %t7298
  %r7299 = load i64, ptr %t7298
  %r7300 = call i64 @rt_err(i64 %r7299)
  store i64 %r7300, ptr %t7301
  store i64 97, ptr %t7302
  %r7303 = load i64, ptr %t7302
  %r7304 = call i64 @rt_err(i64 %r7303)
  store i64 %r7304, ptr %t7305
  store i64 108, ptr %t7306
  %r7307 = load i64, ptr %t7306
  %r7308 = call i64 @rt_err(i64 %r7307)
  store i64 %r7308, ptr %t7309
  store i64 108, ptr %t7310
  %r7311 = load i64, ptr %t7310
  %r7312 = call i64 @rt_err(i64 %r7311)
  store i64 %r7312, ptr %t7313
  store i64 111, ptr %t7314
  %r7315 = load i64, ptr %t7314
  %r7316 = call i64 @rt_err(i64 %r7315)
  store i64 %r7316, ptr %t7317
  store i64 99, ptr %t7318
  %r7319 = load i64, ptr %t7318
  %r7320 = call i64 @rt_err(i64 %r7319)
  store i64 %r7320, ptr %t7321
  store i64 97, ptr %t7322
  %r7323 = load i64, ptr %t7322
  %r7324 = call i64 @rt_err(i64 %r7323)
  store i64 %r7324, ptr %t7325
  store i64 116, ptr %t7326
  %r7327 = load i64, ptr %t7326
  %r7328 = call i64 @rt_err(i64 %r7327)
  store i64 %r7328, ptr %t7329
  store i64 105, ptr %t7330
  %r7331 = load i64, ptr %t7330
  %r7332 = call i64 @rt_err(i64 %r7331)
  store i64 %r7332, ptr %t7333
  store i64 111, ptr %t7334
  %r7335 = load i64, ptr %t7334
  %r7336 = call i64 @rt_err(i64 %r7335)
  store i64 %r7336, ptr %t7337
  store i64 110, ptr %t7338
  %r7339 = load i64, ptr %t7338
  %r7340 = call i64 @rt_err(i64 %r7339)
  store i64 %r7340, ptr %t7341
  store i64 32, ptr %t7342
  %r7343 = load i64, ptr %t7342
  %r7344 = call i64 @rt_err(i64 %r7343)
  store i64 %r7344, ptr %t7345
  store i64 102, ptr %t7346
  %r7347 = load i64, ptr %t7346
  %r7348 = call i64 @rt_err(i64 %r7347)
  store i64 %r7348, ptr %t7349
  store i64 97, ptr %t7350
  %r7351 = load i64, ptr %t7350
  %r7352 = call i64 @rt_err(i64 %r7351)
  store i64 %r7352, ptr %t7353
  store i64 105, ptr %t7354
  %r7355 = load i64, ptr %t7354
  %r7356 = call i64 @rt_err(i64 %r7355)
  store i64 %r7356, ptr %t7357
  store i64 108, ptr %t7358
  %r7359 = load i64, ptr %t7358
  %r7360 = call i64 @rt_err(i64 %r7359)
  store i64 %r7360, ptr %t7361
  store i64 101, ptr %t7362
  %r7363 = load i64, ptr %t7362
  %r7364 = call i64 @rt_err(i64 %r7363)
  store i64 %r7364, ptr %t7365
  store i64 100, ptr %t7366
  %r7367 = load i64, ptr %t7366
  %r7368 = call i64 @rt_err(i64 %r7367)
  store i64 %r7368, ptr %t7369
  ret i64 0
}
define i64 @rt_m_sig_wait() {
entry:
  %t7370 = alloca i64
  %t7373 = alloca i64
  %t7374 = alloca i64
  %t7377 = alloca i64
  %t7378 = alloca i64
  %t7381 = alloca i64
  %t7382 = alloca i64
  %t7385 = alloca i64
  %t7386 = alloca i64
  %t7389 = alloca i64
  %t7390 = alloca i64
  %t7393 = alloca i64
  %t7394 = alloca i64
  %t7397 = alloca i64
  %t7398 = alloca i64
  %t7401 = alloca i64
  %t7402 = alloca i64
  %t7405 = alloca i64
  %t7406 = alloca i64
  %t7409 = alloca i64
  %t7410 = alloca i64
  %t7413 = alloca i64
  %t7414 = alloca i64
  %t7417 = alloca i64
  %t7418 = alloca i64
  %t7421 = alloca i64
  %t7422 = alloca i64
  %t7425 = alloca i64
  %t7426 = alloca i64
  %t7429 = alloca i64
  %t7430 = alloca i64
  %t7433 = alloca i64
  %t7434 = alloca i64
  %t7437 = alloca i64
  %t7438 = alloca i64
  %t7441 = alloca i64
  store i64 115, ptr %t7370
  %r7371 = load i64, ptr %t7370
  %r7372 = call i64 @rt_err(i64 %r7371)
  store i64 %r7372, ptr %t7373
  store i64 105, ptr %t7374
  %r7375 = load i64, ptr %t7374
  %r7376 = call i64 @rt_err(i64 %r7375)
  store i64 %r7376, ptr %t7377
  store i64 103, ptr %t7378
  %r7379 = load i64, ptr %t7378
  %r7380 = call i64 @rt_err(i64 %r7379)
  store i64 %r7380, ptr %t7381
  store i64 110, ptr %t7382
  %r7383 = load i64, ptr %t7382
  %r7384 = call i64 @rt_err(i64 %r7383)
  store i64 %r7384, ptr %t7385
  store i64 97, ptr %t7386
  %r7387 = load i64, ptr %t7386
  %r7388 = call i64 @rt_err(i64 %r7387)
  store i64 %r7388, ptr %t7389
  store i64 108, ptr %t7390
  %r7391 = load i64, ptr %t7390
  %r7392 = call i64 @rt_err(i64 %r7391)
  store i64 %r7392, ptr %t7393
  store i64 32, ptr %t7394
  %r7395 = load i64, ptr %t7394
  %r7396 = call i64 @rt_err(i64 %r7395)
  store i64 %r7396, ptr %t7397
  store i64 119, ptr %t7398
  %r7399 = load i64, ptr %t7398
  %r7400 = call i64 @rt_err(i64 %r7399)
  store i64 %r7400, ptr %t7401
  store i64 97, ptr %t7402
  %r7403 = load i64, ptr %t7402
  %r7404 = call i64 @rt_err(i64 %r7403)
  store i64 %r7404, ptr %t7405
  store i64 105, ptr %t7406
  %r7407 = load i64, ptr %t7406
  %r7408 = call i64 @rt_err(i64 %r7407)
  store i64 %r7408, ptr %t7409
  store i64 116, ptr %t7410
  %r7411 = load i64, ptr %t7410
  %r7412 = call i64 @rt_err(i64 %r7411)
  store i64 %r7412, ptr %t7413
  store i64 32, ptr %t7414
  %r7415 = load i64, ptr %t7414
  %r7416 = call i64 @rt_err(i64 %r7415)
  store i64 %r7416, ptr %t7417
  store i64 102, ptr %t7418
  %r7419 = load i64, ptr %t7418
  %r7420 = call i64 @rt_err(i64 %r7419)
  store i64 %r7420, ptr %t7421
  store i64 97, ptr %t7422
  %r7423 = load i64, ptr %t7422
  %r7424 = call i64 @rt_err(i64 %r7423)
  store i64 %r7424, ptr %t7425
  store i64 105, ptr %t7426
  %r7427 = load i64, ptr %t7426
  %r7428 = call i64 @rt_err(i64 %r7427)
  store i64 %r7428, ptr %t7429
  store i64 108, ptr %t7430
  %r7431 = load i64, ptr %t7430
  %r7432 = call i64 @rt_err(i64 %r7431)
  store i64 %r7432, ptr %t7433
  store i64 101, ptr %t7434
  %r7435 = load i64, ptr %t7434
  %r7436 = call i64 @rt_err(i64 %r7435)
  store i64 %r7436, ptr %t7437
  store i64 100, ptr %t7438
  %r7439 = load i64, ptr %t7438
  %r7440 = call i64 @rt_err(i64 %r7439)
  store i64 %r7440, ptr %t7441
  ret i64 0
}
define i64 @rt_m_task_leak() {
entry:
  %t7442 = alloca i64
  %t7445 = alloca i64
  %t7446 = alloca i64
  %t7449 = alloca i64
  %t7450 = alloca i64
  %t7453 = alloca i64
  %t7454 = alloca i64
  %t7457 = alloca i64
  %t7458 = alloca i64
  %t7461 = alloca i64
  %t7462 = alloca i64
  %t7465 = alloca i64
  %t7466 = alloca i64
  %t7469 = alloca i64
  %t7470 = alloca i64
  %t7473 = alloca i64
  %t7474 = alloca i64
  %t7477 = alloca i64
  %t7478 = alloca i64
  %t7481 = alloca i64
  %t7482 = alloca i64
  %t7485 = alloca i64
  %t7486 = alloca i64
  %t7489 = alloca i64
  %t7490 = alloca i64
  %t7493 = alloca i64
  %t7494 = alloca i64
  %t7497 = alloca i64
  %t7498 = alloca i64
  %t7501 = alloca i64
  %t7502 = alloca i64
  %t7505 = alloca i64
  %t7506 = alloca i64
  %t7509 = alloca i64
  %t7510 = alloca i64
  %t7513 = alloca i64
  %t7514 = alloca i64
  %t7517 = alloca i64
  %t7518 = alloca i64
  %t7521 = alloca i64
  %t7522 = alloca i64
  %t7525 = alloca i64
  %t7526 = alloca i64
  %t7529 = alloca i64
  %t7530 = alloca i64
  %t7533 = alloca i64
  %t7534 = alloca i64
  %t7537 = alloca i64
  %t7538 = alloca i64
  %t7541 = alloca i64
  %t7542 = alloca i64
  %t7545 = alloca i64
  %t7546 = alloca i64
  %t7549 = alloca i64
  %t7550 = alloca i64
  %t7553 = alloca i64
  %t7554 = alloca i64
  %t7557 = alloca i64
  %t7558 = alloca i64
  %t7561 = alloca i64
  %t7562 = alloca i64
  %t7565 = alloca i64
  store i64 116, ptr %t7442
  %r7443 = load i64, ptr %t7442
  %r7444 = call i64 @rt_err(i64 %r7443)
  store i64 %r7444, ptr %t7445
  store i64 114, ptr %t7446
  %r7447 = load i64, ptr %t7446
  %r7448 = call i64 @rt_err(i64 %r7447)
  store i64 %r7448, ptr %t7449
  store i64 97, ptr %t7450
  %r7451 = load i64, ptr %t7450
  %r7452 = call i64 @rt_err(i64 %r7451)
  store i64 %r7452, ptr %t7453
  store i64 105, ptr %t7454
  %r7455 = load i64, ptr %t7454
  %r7456 = call i64 @rt_err(i64 %r7455)
  store i64 %r7456, ptr %t7457
  store i64 110, ptr %t7458
  %r7459 = load i64, ptr %t7458
  %r7460 = call i64 @rt_err(i64 %r7459)
  store i64 %r7460, ptr %t7461
  store i64 45, ptr %t7462
  %r7463 = load i64, ptr %t7462
  %r7464 = call i64 @rt_err(i64 %r7463)
  store i64 %r7464, ptr %t7465
  store i64 115, ptr %t7466
  %r7467 = load i64, ptr %t7466
  %r7468 = call i64 @rt_err(i64 %r7467)
  store i64 %r7468, ptr %t7469
  store i64 116, ptr %t7470
  %r7471 = load i64, ptr %t7470
  %r7472 = call i64 @rt_err(i64 %r7471)
  store i64 %r7472, ptr %t7473
  store i64 97, ptr %t7474
  %r7475 = load i64, ptr %t7474
  %r7476 = call i64 @rt_err(i64 %r7475)
  store i64 %r7476, ptr %t7477
  store i64 116, ptr %t7478
  %r7479 = load i64, ptr %t7478
  %r7480 = call i64 @rt_err(i64 %r7479)
  store i64 %r7480, ptr %t7481
  store i64 115, ptr %t7482
  %r7483 = load i64, ptr %t7482
  %r7484 = call i64 @rt_err(i64 %r7483)
  store i64 %r7484, ptr %t7485
  store i64 58, ptr %t7486
  %r7487 = load i64, ptr %t7486
  %r7488 = call i64 @rt_err(i64 %r7487)
  store i64 %r7488, ptr %t7489
  store i64 32, ptr %t7490
  %r7491 = load i64, ptr %t7490
  %r7492 = call i64 @rt_err(i64 %r7491)
  store i64 %r7492, ptr %t7493
  store i64 116, ptr %t7494
  %r7495 = load i64, ptr %t7494
  %r7496 = call i64 @rt_err(i64 %r7495)
  store i64 %r7496, ptr %t7497
  store i64 97, ptr %t7498
  %r7499 = load i64, ptr %t7498
  %r7500 = call i64 @rt_err(i64 %r7499)
  store i64 %r7500, ptr %t7501
  store i64 115, ptr %t7502
  %r7503 = load i64, ptr %t7502
  %r7504 = call i64 @rt_err(i64 %r7503)
  store i64 %r7504, ptr %t7505
  store i64 107, ptr %t7506
  %r7507 = load i64, ptr %t7506
  %r7508 = call i64 @rt_err(i64 %r7507)
  store i64 %r7508, ptr %t7509
  store i64 32, ptr %t7510
  %r7511 = load i64, ptr %t7510
  %r7512 = call i64 @rt_err(i64 %r7511)
  store i64 %r7512, ptr %t7513
  store i64 108, ptr %t7514
  %r7515 = load i64, ptr %t7514
  %r7516 = call i64 @rt_err(i64 %r7515)
  store i64 %r7516, ptr %t7517
  store i64 101, ptr %t7518
  %r7519 = load i64, ptr %t7518
  %r7520 = call i64 @rt_err(i64 %r7519)
  store i64 %r7520, ptr %t7521
  store i64 97, ptr %t7522
  %r7523 = load i64, ptr %t7522
  %r7524 = call i64 @rt_err(i64 %r7523)
  store i64 %r7524, ptr %t7525
  store i64 107, ptr %t7526
  %r7527 = load i64, ptr %t7526
  %r7528 = call i64 @rt_err(i64 %r7527)
  store i64 %r7528, ptr %t7529
  store i64 32, ptr %t7530
  %r7531 = load i64, ptr %t7530
  %r7532 = call i64 @rt_err(i64 %r7531)
  store i64 %r7532, ptr %t7533
  store i64 115, ptr %t7534
  %r7535 = load i64, ptr %t7534
  %r7536 = call i64 @rt_err(i64 %r7535)
  store i64 %r7536, ptr %t7537
  store i64 116, ptr %t7538
  %r7539 = load i64, ptr %t7538
  %r7540 = call i64 @rt_err(i64 %r7539)
  store i64 %r7540, ptr %t7541
  store i64 114, ptr %t7542
  %r7543 = load i64, ptr %t7542
  %r7544 = call i64 @rt_err(i64 %r7543)
  store i64 %r7544, ptr %t7545
  store i64 105, ptr %t7546
  %r7547 = load i64, ptr %t7546
  %r7548 = call i64 @rt_err(i64 %r7547)
  store i64 %r7548, ptr %t7549
  store i64 110, ptr %t7550
  %r7551 = load i64, ptr %t7550
  %r7552 = call i64 @rt_err(i64 %r7551)
  store i64 %r7552, ptr %t7553
  store i64 103, ptr %t7554
  %r7555 = load i64, ptr %t7554
  %r7556 = call i64 @rt_err(i64 %r7555)
  store i64 %r7556, ptr %t7557
  store i64 115, ptr %t7558
  %r7559 = load i64, ptr %t7558
  %r7560 = call i64 @rt_err(i64 %r7559)
  store i64 %r7560, ptr %t7561
  store i64 61, ptr %t7562
  %r7563 = load i64, ptr %t7562
  %r7564 = call i64 @rt_err(i64 %r7563)
  store i64 %r7564, ptr %t7565
  ret i64 0
}
define i64 @rt_task_fail() {
entry:
  %t7567 = alloca i64
  %r7566 = call i64 @rt_die()
  store i64 %r7566, ptr %t7567
  %r7568 = load i64, ptr %t7567
  ret i64 %r7568
}
define i64 @rt_shared(i64 %a174) {
entry:
  %t7569 = alloca i64
  %t7571 = alloca i64
  %t7573 = alloca i64
  %t7575 = alloca i64
  %t7578 = alloca i64
  %t7581 = alloca i64
  %t7584 = alloca i64
  store i64 %a174, ptr %t7569
  %r7570 = call i64 @tr_shared()
  store i64 %r7570, ptr %t7571
  %r7572 = load i64, ptr %t7571
  store i64 %r7572, ptr %t7573
  %r7574 = load i64, ptr %t7573
  store i64 %r7574, ptr %t7575
  %r7576 = load i64, ptr %t7575
  %r7577 = load i64, ptr %t7569
  store i64 %r7577, ptr %t7578
  %r7579 = load i64, ptr %t7578
  %r7580 = call i64 @rt_at(i64 %r7576,i64 %r7579)
  store i64 %r7580, ptr %t7581
  %r7582 = load i64, ptr %t7581
  %r7583 = call i64 @rt_peek(i64 %r7582)
  store i64 %r7583, ptr %t7584
  %r7585 = load i64, ptr %t7584
  ret i64 %r7585
}
define i64 @rt_set_shared(i64 %a175,i64 %a176) {
entry:
  %t7586 = alloca i64
  %t7587 = alloca i64
  %t7589 = alloca i64
  %t7591 = alloca i64
  %t7593 = alloca i64
  %t7596 = alloca i64
  %t7599 = alloca i64
  %t7602 = alloca i64
  %t7605 = alloca i64
  store i64 %a175, ptr %t7586
  store i64 %a176, ptr %t7587
  %r7588 = call i64 @tr_shared()
  store i64 %r7588, ptr %t7589
  %r7590 = load i64, ptr %t7589
  store i64 %r7590, ptr %t7591
  %r7592 = load i64, ptr %t7591
  store i64 %r7592, ptr %t7593
  %r7594 = load i64, ptr %t7593
  %r7595 = load i64, ptr %t7586
  store i64 %r7595, ptr %t7596
  %r7597 = load i64, ptr %t7596
  %r7598 = call i64 @rt_at(i64 %r7594,i64 %r7597)
  store i64 %r7598, ptr %t7599
  %r7600 = load i64, ptr %t7599
  %r7601 = load i64, ptr %t7587
  store i64 %r7601, ptr %t7602
  %r7603 = load i64, ptr %t7602
  %r7604 = call i64 @rt_poke(i64 %r7600,i64 %r7603)
  store i64 %r7604, ptr %t7605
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
  %t7606 = alloca i64
  %t7609 = alloca i64
  %t7610 = alloca i64
  %t7615 = alloca i64
  %t7622 = alloca i64
  %t7624 = alloca i64
  %t7627 = alloca i64
  %t7618 = alloca i64
  store i64 2, ptr %t7606
  %r7607 = load i64, ptr %t7606
  %r7608 = call i64 @rt_shared(i64 %r7607)
  store i64 %r7608, ptr %t7609
  store i64 0, ptr %t7610
  %r7611 = load i64, ptr %t7609
  %r7612 = load i64, ptr %t7610
  %r7613 = icmp eq i64 %r7611, %r7612
  %r7614 = zext i1 %r7613 to i64
  store i64 %r7614, ptr %t7615
  %r7616 = load i64, ptr %t7615
  %r7617 = icmp ne i64 %r7616, 0
  store i64 zeroinitializer, ptr %t7618
  br i1 %r7617, label %L7619, label %L7621
L7619:
  call void @tr_sync_init()
  store i64 2, ptr %t7622
  %r7623 = load i64, ptr %t7622
  store i64 1, ptr %t7624
  %r7625 = load i64, ptr %t7624
  %r7626 = call i64 @rt_set_shared(i64 %r7623,i64 %r7625)
  store i64 %r7626, ptr %t7627
  store i64 0, ptr %t7618
  br label %L7621
L7621:
  %r7628 = load i64, ptr %t7618
  ret i64 %r7628
}
define i64 @rt_task_spawn(i64 %a177,i64 %a178,i64 %a179) {
entry:
  %t7629 = alloca i64
  %t7630 = alloca i64
  %t7631 = alloca i64
  %t7633 = alloca i64
  %t7634 = alloca i64
  %t7639 = alloca i64
  %t7641 = alloca i64
  %t7647 = alloca i64
  %t7648 = alloca i64
  %t7653 = alloca i64
  %t7656 = alloca i64
  %t7662 = alloca i64
  %t7663 = alloca i64
  %t7668 = alloca i64
  %t7670 = alloca i64
  %t7676 = alloca i64
  %t7677 = alloca i64
  %t7682 = alloca i64
  %t7692 = alloca i64
  %t7694 = alloca i64
  %t7696 = alloca i64
  %t7687 = alloca i64
  %t7700 = alloca i64
  %t7701 = alloca i64
  %t7705 = alloca i64
  %t7707 = alloca i64
  %t7709 = alloca i64
  %t7710 = alloca i64
  %t7715 = alloca i64
  %t7723 = alloca i64
  %t7725 = alloca i64
  %t7727 = alloca i64
  %t7718 = alloca i64
  %t7731 = alloca i64
  %t7733 = alloca i64
  %t7736 = alloca i64
  %t7738 = alloca i64
  %t7739 = alloca i64
  %t7743 = alloca i64
  %t7745 = alloca i64
  %t7748 = alloca i64
  %t7750 = alloca i64
  %t7751 = alloca i64
  %t7755 = alloca i64
  %t7757 = alloca i64
  %t7760 = alloca i64
  %t7762 = alloca i64
  %t7763 = alloca i64
  %t7767 = alloca i64
  %t7769 = alloca i64
  %t7772 = alloca i64
  %t7774 = alloca i64
  %t7775 = alloca i64
  %t7779 = alloca i64
  %t7782 = alloca i64
  %t7785 = alloca i64
  %t7787 = alloca i64
  %t7788 = alloca i64
  %t7793 = alloca i64
  %t7801 = alloca i64
  %t7802 = alloca i64
  %t7806 = alloca i64
  %t7810 = alloca i64
  %t7812 = alloca i64
  %t7814 = alloca i64
  %t7815 = alloca i64
  %t7820 = alloca i64
  %t7828 = alloca i64
  %t7830 = alloca i64
  %t7832 = alloca i64
  %t7823 = alloca i64
  %t7836 = alloca i64
  %t7839 = alloca i64
  %t7842 = alloca i64
  %t7843 = alloca i64
  %t7847 = alloca i64
  %t7853 = alloca i64
  %t7855 = alloca i64
  %t7856 = alloca i64
  %t7860 = alloca i64
  %t7863 = alloca i64
  %t7866 = alloca i64
  %t7796 = alloca i64
  %t7868 = alloca i64
  %t7871 = alloca i64
  %t7876 = alloca i64
  %t7878 = alloca i64
  %t7880 = alloca i64
  %t7881 = alloca i64
  %t7886 = alloca i64
  %t7894 = alloca i64
  %t7896 = alloca i64
  %t7898 = alloca i64
  %t7889 = alloca i64
  %t7902 = alloca i64
  %t7905 = alloca i64
  %t7908 = alloca i64
  %t7910 = alloca i64
  store i64 %a177, ptr %t7629
  store i64 %a178, ptr %t7630
  store i64 %a179, ptr %t7631
  %r7632 = load i64, ptr %t7631
  store i64 %r7632, ptr %t7633
  store i64 0, ptr %t7634
  %r7635 = load i64, ptr %t7633
  %r7636 = load i64, ptr %t7634
  %r7637 = icmp slt i64 %r7635, %r7636
  %r7638 = zext i1 %r7637 to i64
  store i64 %r7638, ptr %t7639
  %r7640 = load i64, ptr %t7639
  store i64 %r7640, ptr %t7641
  %r7642 = load i64, ptr %t7641
  %r7643 = icmp ne i64 %r7642, 0
  br i1 %r7643, label %L7645, label %L7644
L7644:
  %r7646 = load i64, ptr %t7631
  store i64 %r7646, ptr %t7647
  store i64 64, ptr %t7648
  %r7649 = load i64, ptr %t7647
  %r7650 = load i64, ptr %t7648
  %r7651 = icmp sgt i64 %r7649, %r7650
  %r7652 = zext i1 %r7651 to i64
  store i64 %r7652, ptr %t7653
  %r7654 = load i64, ptr %t7653
  store i64 %r7654, ptr %t7641
  br label %L7645
L7645:
  %r7655 = load i64, ptr %t7641
  store i64 %r7655, ptr %t7656
  %r7657 = load i64, ptr %t7656
  %r7658 = icmp ne i64 %r7657, 0
  br i1 %r7658, label %L7660, label %L7659
L7659:
  %r7661 = load i64, ptr %t7631
  store i64 %r7661, ptr %t7662
  store i64 0, ptr %t7663
  %r7664 = load i64, ptr %t7662
  %r7665 = load i64, ptr %t7663
  %r7666 = icmp sgt i64 %r7664, %r7665
  %r7667 = zext i1 %r7666 to i64
  store i64 %r7667, ptr %t7668
  %r7669 = load i64, ptr %t7668
  store i64 %r7669, ptr %t7670
  %r7671 = load i64, ptr %t7670
  %r7672 = icmp ne i64 %r7671, 0
  br i1 %r7672, label %L7673, label %L7674
L7673:
  %r7675 = load i64, ptr %t7630
  store i64 %r7675, ptr %t7676
  store i64 0, ptr %t7677
  %r7678 = load i64, ptr %t7676
  %r7679 = load i64, ptr %t7677
  %r7680 = icmp eq i64 %r7678, %r7679
  %r7681 = zext i1 %r7680 to i64
  store i64 %r7681, ptr %t7682
  %r7683 = load i64, ptr %t7682
  store i64 %r7683, ptr %t7670
  br label %L7674
L7674:
  %r7684 = load i64, ptr %t7670
  store i64 %r7684, ptr %t7656
  br label %L7660
L7660:
  %r7685 = load i64, ptr %t7656
  %r7686 = icmp ne i64 %r7685, 0
  store i64 zeroinitializer, ptr %t7687
  br i1 %r7686, label %L7688, label %L7690
L7688:
  %r7691 = call i64 @rt_m_prefix()
  store i64 %r7691, ptr %t7692
  %r7693 = call i64 @rt_m_task_args()
  store i64 %r7693, ptr %t7694
  %r7695 = call i64 @rt_task_fail()
  store i64 %r7695, ptr %t7696
  %r7697 = load i64, ptr %t7696
  ret i64 %r7697
L7698:
  store i64 0, ptr %t7687
  br label %L7690
L7690:
  %r7699 = call i64 @rt_task_ready()
  store i64 %r7699, ptr %t7700
  store i64 40, ptr %t7701
  %r7702 = load i64, ptr %t7701
  %r7703 = load i64, ptr %t7701
  %r7704 = call i64 @malloc(i64 %r7703)
  store i64 %r7704, ptr %t7705
  %r7706 = load i64, ptr %t7705
  store i64 %r7706, ptr %t7707
  %r7708 = load i64, ptr %t7707
  store i64 %r7708, ptr %t7709
  store i64 0, ptr %t7710
  %r7711 = load i64, ptr %t7709
  %r7712 = load i64, ptr %t7710
  %r7713 = icmp eq i64 %r7711, %r7712
  %r7714 = zext i1 %r7713 to i64
  store i64 %r7714, ptr %t7715
  %r7716 = load i64, ptr %t7715
  %r7717 = icmp ne i64 %r7716, 0
  store i64 zeroinitializer, ptr %t7718
  br i1 %r7717, label %L7719, label %L7721
L7719:
  %r7722 = call i64 @rt_m_prefix()
  store i64 %r7722, ptr %t7723
  %r7724 = call i64 @rt_m_task_alloc()
  store i64 %r7724, ptr %t7725
  %r7726 = call i64 @rt_task_fail()
  store i64 %r7726, ptr %t7727
  %r7728 = load i64, ptr %t7727
  ret i64 %r7728
L7729:
  store i64 0, ptr %t7718
  br label %L7721
L7721:
  %r7730 = load i64, ptr %t7707
  store i64 %r7730, ptr %t7731
  %r7732 = load i64, ptr %t7731
  store i64 0, ptr %t7733
  %r7734 = load i64, ptr %t7733
  %r7735 = call i64 @rt_poke(i64 %r7732,i64 %r7734)
  store i64 %r7735, ptr %t7736
  %r7737 = load i64, ptr %t7707
  store i64 %r7737, ptr %t7738
  store i64 8, ptr %t7739
  %r7740 = load i64, ptr %t7738
  %r7741 = load i64, ptr %t7739
  %r7742 = call i64 @rt_wadd(i64 %r7740, i64 %r7741, i64 7)
  store i64 %r7742, ptr %t7743
  %r7744 = load i64, ptr %t7743
  store i64 0, ptr %t7745
  %r7746 = load i64, ptr %t7745
  %r7747 = call i64 @rt_poke(i64 %r7744,i64 %r7746)
  store i64 %r7747, ptr %t7748
  %r7749 = load i64, ptr %t7707
  store i64 %r7749, ptr %t7750
  store i64 16, ptr %t7751
  %r7752 = load i64, ptr %t7750
  %r7753 = load i64, ptr %t7751
  %r7754 = call i64 @rt_wadd(i64 %r7752, i64 %r7753, i64 7)
  store i64 %r7754, ptr %t7755
  %r7756 = load i64, ptr %t7755
  store i64 0, ptr %t7757
  %r7758 = load i64, ptr %t7757
  %r7759 = call i64 @rt_poke(i64 %r7756,i64 %r7758)
  store i64 %r7759, ptr %t7760
  %r7761 = load i64, ptr %t7707
  store i64 %r7761, ptr %t7762
  store i64 24, ptr %t7763
  %r7764 = load i64, ptr %t7762
  %r7765 = load i64, ptr %t7763
  %r7766 = call i64 @rt_wadd(i64 %r7764, i64 %r7765, i64 7)
  store i64 %r7766, ptr %t7767
  %r7768 = load i64, ptr %t7767
  store i64 0, ptr %t7769
  %r7770 = load i64, ptr %t7769
  %r7771 = call i64 @rt_poke(i64 %r7768,i64 %r7770)
  store i64 %r7771, ptr %t7772
  %r7773 = load i64, ptr %t7707
  store i64 %r7773, ptr %t7774
  store i64 32, ptr %t7775
  %r7776 = load i64, ptr %t7774
  %r7777 = load i64, ptr %t7775
  %r7778 = call i64 @rt_wadd(i64 %r7776, i64 %r7777, i64 7)
  store i64 %r7778, ptr %t7779
  %r7780 = load i64, ptr %t7779
  %r7781 = load i64, ptr %t7631
  store i64 %r7781, ptr %t7782
  %r7783 = load i64, ptr %t7782
  %r7784 = call i64 @rt_poke(i64 %r7780,i64 %r7783)
  store i64 %r7784, ptr %t7785
  %r7786 = load i64, ptr %t7631
  store i64 %r7786, ptr %t7787
  store i64 0, ptr %t7788
  %r7789 = load i64, ptr %t7787
  %r7790 = load i64, ptr %t7788
  %r7791 = icmp sgt i64 %r7789, %r7790
  %r7792 = zext i1 %r7791 to i64
  store i64 %r7792, ptr %t7793
  %r7794 = load i64, ptr %t7793
  %r7795 = icmp ne i64 %r7794, 0
  store i64 zeroinitializer, ptr %t7796
  br i1 %r7795, label %L7797, label %L7799
L7797:
  %r7800 = load i64, ptr %t7631
  store i64 %r7800, ptr %t7801
  store i64 8, ptr %t7802
  %r7803 = load i64, ptr %t7801
  %r7804 = load i64, ptr %t7802
  %r7805 = call i64 @rt_wmul(i64 %r7803, i64 %r7804, i64 7)
  store i64 %r7805, ptr %t7806
  %r7807 = load i64, ptr %t7806
  %r7808 = load i64, ptr %t7806
  %r7809 = call i64 @malloc(i64 %r7808)
  store i64 %r7809, ptr %t7810
  %r7811 = load i64, ptr %t7810
  store i64 %r7811, ptr %t7812
  %r7813 = load i64, ptr %t7812
  store i64 %r7813, ptr %t7814
  store i64 0, ptr %t7815
  %r7816 = load i64, ptr %t7814
  %r7817 = load i64, ptr %t7815
  %r7818 = icmp eq i64 %r7816, %r7817
  %r7819 = zext i1 %r7818 to i64
  store i64 %r7819, ptr %t7820
  %r7821 = load i64, ptr %t7820
  %r7822 = icmp ne i64 %r7821, 0
  store i64 zeroinitializer, ptr %t7823
  br i1 %r7822, label %L7824, label %L7826
L7824:
  %r7827 = call i64 @rt_m_prefix()
  store i64 %r7827, ptr %t7828
  %r7829 = call i64 @rt_m_task_input()
  store i64 %r7829, ptr %t7830
  %r7831 = call i64 @rt_task_fail()
  store i64 %r7831, ptr %t7832
  %r7833 = load i64, ptr %t7832
  ret i64 %r7833
L7834:
  store i64 0, ptr %t7823
  br label %L7826
L7826:
  %r7835 = load i64, ptr %t7812
  store i64 %r7835, ptr %t7836
  %r7837 = load i64, ptr %t7836
  %r7838 = load i64, ptr %t7630
  store i64 %r7838, ptr %t7839
  %r7840 = load i64, ptr %t7839
  %r7841 = load i64, ptr %t7631
  store i64 %r7841, ptr %t7842
  store i64 8, ptr %t7843
  %r7844 = load i64, ptr %t7842
  %r7845 = load i64, ptr %t7843
  %r7846 = call i64 @rt_wmul(i64 %r7844, i64 %r7845, i64 7)
  store i64 %r7846, ptr %t7847
  %r7848 = load i64, ptr %t7847
  %r7849 = load i64, ptr %t7836
  %r7850 = load i64, ptr %t7839
  %r7851 = load i64, ptr %t7847
  %r7852 = call i64 @memcpy(i64 %r7849, i64 %r7850, i64 %r7851)
  store i64 %r7852, ptr %t7853
  %r7854 = load i64, ptr %t7707
  store i64 %r7854, ptr %t7855
  store i64 8, ptr %t7856
  %r7857 = load i64, ptr %t7855
  %r7858 = load i64, ptr %t7856
  %r7859 = call i64 @rt_wadd(i64 %r7857, i64 %r7858, i64 7)
  store i64 %r7859, ptr %t7860
  %r7861 = load i64, ptr %t7860
  %r7862 = load i64, ptr %t7812
  store i64 %r7862, ptr %t7863
  %r7864 = load i64, ptr %t7863
  %r7865 = call i64 @rt_poke(i64 %r7861,i64 %r7864)
  store i64 %r7865, ptr %t7866
  store i64 0, ptr %t7796
  br label %L7799
L7799:
  %r7867 = load i64, ptr %t7629
  store i64 %r7867, ptr %t7868
  %r7869 = load i64, ptr %t7868
  %r7870 = load i64, ptr %t7707
  store i64 %r7870, ptr %t7871
  %r7872 = load i64, ptr %t7871
  %r7873 = load i64, ptr %t7868
  %r7874 = load i64, ptr %t7871
  %r7875 = call i64 @tr_thread_start(i64 %r7873, i64 %r7874)
  store i64 %r7875, ptr %t7876
  %r7877 = load i64, ptr %t7876
  store i64 %r7877, ptr %t7878
  %r7879 = load i64, ptr %t7878
  store i64 %r7879, ptr %t7880
  store i64 0, ptr %t7881
  %r7882 = load i64, ptr %t7880
  %r7883 = load i64, ptr %t7881
  %r7884 = icmp eq i64 %r7882, %r7883
  %r7885 = zext i1 %r7884 to i64
  store i64 %r7885, ptr %t7886
  %r7887 = load i64, ptr %t7886
  %r7888 = icmp ne i64 %r7887, 0
  store i64 zeroinitializer, ptr %t7889
  br i1 %r7888, label %L7890, label %L7892
L7890:
  %r7893 = call i64 @rt_m_prefix()
  store i64 %r7893, ptr %t7894
  %r7895 = call i64 @rt_m_task_start()
  store i64 %r7895, ptr %t7896
  %r7897 = call i64 @rt_task_fail()
  store i64 %r7897, ptr %t7898
  %r7899 = load i64, ptr %t7898
  ret i64 %r7899
L7900:
  store i64 0, ptr %t7889
  br label %L7892
L7892:
  %r7901 = load i64, ptr %t7707
  store i64 %r7901, ptr %t7902
  %r7903 = load i64, ptr %t7902
  %r7904 = load i64, ptr %t7878
  store i64 %r7904, ptr %t7905
  %r7906 = load i64, ptr %t7905
  %r7907 = call i64 @rt_poke(i64 %r7903,i64 %r7906)
  store i64 %r7907, ptr %t7908
  %r7909 = load i64, ptr %t7707
  store i64 %r7909, ptr %t7910
  %r7911 = load i64, ptr %t7910
  ret i64 %r7911
}
define i64 @rt_task_join(i64 %a180) {
entry:
  %t7912 = alloca i64
  %t7914 = alloca i64
  %t7917 = alloca i64
  %t7921 = alloca i64
  %t7923 = alloca i64
  %t7925 = alloca i64
  %t7926 = alloca i64
  %t7931 = alloca i64
  %t7939 = alloca i64
  %t7941 = alloca i64
  %t7943 = alloca i64
  %t7934 = alloca i64
  %t7947 = alloca i64
  %t7948 = alloca i64
  %t7952 = alloca i64
  %t7955 = alloca i64
  %t7957 = alloca i64
  %t7959 = alloca i64
  %t7960 = alloca i64
  %t7964 = alloca i64
  %t7967 = alloca i64
  %t7968 = alloca i64
  %t7973 = alloca i64
  %t7981 = alloca i64
  %t7982 = alloca i64
  %t7986 = alloca i64
  %t7989 = alloca i64
  %t7976 = alloca i64
  %t7993 = alloca i64
  %t7997 = alloca i64
  store i64 %a180, ptr %t7912
  %r7913 = load i64, ptr %t7912
  store i64 %r7913, ptr %t7914
  %r7915 = load i64, ptr %t7914
  %r7916 = call i64 @rt_peek(i64 %r7915)
  store i64 %r7916, ptr %t7917
  %r7918 = load i64, ptr %t7917
  %r7919 = load i64, ptr %t7917
  %r7920 = call i64 @tr_thread_join(i64 %r7919)
  store i64 %r7920, ptr %t7921
  %r7922 = load i64, ptr %t7921
  store i64 %r7922, ptr %t7923
  %r7924 = load i64, ptr %t7923
  store i64 %r7924, ptr %t7925
  store i64 0, ptr %t7926
  %r7927 = load i64, ptr %t7925
  %r7928 = load i64, ptr %t7926
  %r7929 = icmp eq i64 %r7927, %r7928
  %r7930 = zext i1 %r7929 to i64
  store i64 %r7930, ptr %t7931
  %r7932 = load i64, ptr %t7931
  %r7933 = icmp ne i64 %r7932, 0
  store i64 zeroinitializer, ptr %t7934
  br i1 %r7933, label %L7935, label %L7937
L7935:
  %r7938 = call i64 @rt_m_prefix()
  store i64 %r7938, ptr %t7939
  %r7940 = call i64 @rt_m_task_join()
  store i64 %r7940, ptr %t7941
  %r7942 = call i64 @rt_task_fail()
  store i64 %r7942, ptr %t7943
  %r7944 = load i64, ptr %t7943
  ret i64 %r7944
L7945:
  store i64 0, ptr %t7934
  br label %L7937
L7937:
  %r7946 = load i64, ptr %t7912
  store i64 %r7946, ptr %t7947
  store i64 16, ptr %t7948
  %r7949 = load i64, ptr %t7947
  %r7950 = load i64, ptr %t7948
  %r7951 = call i64 @rt_wadd(i64 %r7949, i64 %r7950, i64 7)
  store i64 %r7951, ptr %t7952
  %r7953 = load i64, ptr %t7952
  %r7954 = call i64 @rt_peek(i64 %r7953)
  store i64 %r7954, ptr %t7955
  %r7956 = load i64, ptr %t7955
  store i64 %r7956, ptr %t7957
  %r7958 = load i64, ptr %t7912
  store i64 %r7958, ptr %t7959
  store i64 8, ptr %t7960
  %r7961 = load i64, ptr %t7959
  %r7962 = load i64, ptr %t7960
  %r7963 = call i64 @rt_wadd(i64 %r7961, i64 %r7962, i64 7)
  store i64 %r7963, ptr %t7964
  %r7965 = load i64, ptr %t7964
  %r7966 = call i64 @rt_peek(i64 %r7965)
  store i64 %r7966, ptr %t7967
  store i64 0, ptr %t7968
  %r7969 = load i64, ptr %t7967
  %r7970 = load i64, ptr %t7968
  %r7971 = icmp ne i64 %r7969, %r7970
  %r7972 = zext i1 %r7971 to i64
  store i64 %r7972, ptr %t7973
  %r7974 = load i64, ptr %t7973
  %r7975 = icmp ne i64 %r7974, 0
  store i64 zeroinitializer, ptr %t7976
  br i1 %r7975, label %L7977, label %L7979
L7977:
  %r7980 = load i64, ptr %t7912
  store i64 %r7980, ptr %t7981
  store i64 8, ptr %t7982
  %r7983 = load i64, ptr %t7981
  %r7984 = load i64, ptr %t7982
  %r7985 = call i64 @rt_wadd(i64 %r7983, i64 %r7984, i64 7)
  store i64 %r7985, ptr %t7986
  %r7987 = load i64, ptr %t7986
  %r7988 = call i64 @rt_peek(i64 %r7987)
  store i64 %r7988, ptr %t7989
  %r7990 = load i64, ptr %t7989
  %r7991 = load i64, ptr %t7989
  call void @free(i64 %r7991)
  store i64 0, ptr %t7976
  br label %L7979
L7979:
  %r7992 = load i64, ptr %t7912
  store i64 %r7992, ptr %t7993
  %r7994 = load i64, ptr %t7993
  %r7995 = load i64, ptr %t7993
  call void @free(i64 %r7995)
  %r7996 = load i64, ptr %t7957
  store i64 %r7996, ptr %t7997
  %r7998 = load i64, ptr %t7997
  ret i64 %r7998
}
define i64 @rt_task_cancel(i64 %a181) {
entry:
  %t7999 = alloca i64
  %t8001 = alloca i64
  %t8003 = alloca i64
  %t8004 = alloca i64
  %t8008 = alloca i64
  %t8010 = alloca i64
  %t8013 = alloca i64
  %t8015 = alloca i64
  %t8017 = alloca i64
  %t8020 = alloca i64
  %t8021 = alloca i64
  store i64 %a181, ptr %t7999
  %r8000 = call i64 @rt_lock()
  store i64 %r8000, ptr %t8001
  %r8002 = load i64, ptr %t7999
  store i64 %r8002, ptr %t8003
  store i64 24, ptr %t8004
  %r8005 = load i64, ptr %t8003
  %r8006 = load i64, ptr %t8004
  %r8007 = call i64 @rt_wadd(i64 %r8005, i64 %r8006, i64 7)
  store i64 %r8007, ptr %t8008
  %r8009 = load i64, ptr %t8008
  store i64 1, ptr %t8010
  %r8011 = load i64, ptr %t8010
  %r8012 = call i64 @rt_poke(i64 %r8009,i64 %r8011)
  store i64 %r8012, ptr %t8013
  %r8014 = call i64 @rt_unlock()
  store i64 %r8014, ptr %t8015
  %r8016 = load i64, ptr %t7999
  store i64 %r8016, ptr %t8017
  %r8018 = load i64, ptr %t8017
  %r8019 = call i64 @rt_task_join(i64 %r8018)
  store i64 %r8019, ptr %t8020
  store i64 0, ptr %t8021
  %r8022 = load i64, ptr %t8021
  ret i64 %r8022
}
define i64 @rt_task_cancelled() {
entry:
  %t8023 = alloca i64
  %t8026 = alloca i64
  %t8028 = alloca i64
  %t8030 = alloca i64
  %t8031 = alloca i64
  %t8036 = alloca i64
  %t8043 = alloca i64
  %t8039 = alloca i64
  %t8047 = alloca i64
  %t8049 = alloca i64
  %t8050 = alloca i64
  %t8054 = alloca i64
  %t8057 = alloca i64
  %t8059 = alloca i64
  %t8061 = alloca i64
  %t8063 = alloca i64
  %t8064 = alloca i64
  %t8069 = alloca i64
  %t8076 = alloca i64
  %t8072 = alloca i64
  %t8079 = alloca i64
  store i64 14, ptr %t8023
  %r8024 = load i64, ptr %t8023
  %r8025 = call i64 @rt_st(i64 %r8024)
  store i64 %r8025, ptr %t8026
  %r8027 = load i64, ptr %t8026
  store i64 %r8027, ptr %t8028
  %r8029 = load i64, ptr %t8028
  store i64 %r8029, ptr %t8030
  store i64 0, ptr %t8031
  %r8032 = load i64, ptr %t8030
  %r8033 = load i64, ptr %t8031
  %r8034 = icmp eq i64 %r8032, %r8033
  %r8035 = zext i1 %r8034 to i64
  store i64 %r8035, ptr %t8036
  %r8037 = load i64, ptr %t8036
  %r8038 = icmp ne i64 %r8037, 0
  store i64 zeroinitializer, ptr %t8039
  br i1 %r8038, label %L8040, label %L8042
L8040:
  store i64 0, ptr %t8043
  %r8044 = load i64, ptr %t8043
  ret i64 %r8044
L8045:
  store i64 0, ptr %t8039
  br label %L8042
L8042:
  %r8046 = call i64 @rt_lock()
  store i64 %r8046, ptr %t8047
  %r8048 = load i64, ptr %t8028
  store i64 %r8048, ptr %t8049
  store i64 24, ptr %t8050
  %r8051 = load i64, ptr %t8049
  %r8052 = load i64, ptr %t8050
  %r8053 = call i64 @rt_wadd(i64 %r8051, i64 %r8052, i64 7)
  store i64 %r8053, ptr %t8054
  %r8055 = load i64, ptr %t8054
  %r8056 = call i64 @rt_peek(i64 %r8055)
  store i64 %r8056, ptr %t8057
  %r8058 = load i64, ptr %t8057
  store i64 %r8058, ptr %t8059
  %r8060 = call i64 @rt_unlock()
  store i64 %r8060, ptr %t8061
  %r8062 = load i64, ptr %t8059
  store i64 %r8062, ptr %t8063
  store i64 0, ptr %t8064
  %r8065 = load i64, ptr %t8063
  %r8066 = load i64, ptr %t8064
  %r8067 = icmp ne i64 %r8065, %r8066
  %r8068 = zext i1 %r8067 to i64
  store i64 %r8068, ptr %t8069
  %r8070 = load i64, ptr %t8069
  %r8071 = icmp ne i64 %r8070, 0
  store i64 zeroinitializer, ptr %t8072
  br i1 %r8071, label %L8073, label %L8075
L8073:
  store i64 1, ptr %t8076
  %r8077 = load i64, ptr %t8076
  ret i64 %r8077
L8078:
  store i64 0, ptr %t8072
  br label %L8075
L8075:
  store i64 0, ptr %t8079
  %r8080 = load i64, ptr %t8079
  ret i64 %r8080
}
define i64 @rt_task_enter(i64 %a182) {
entry:
  %t8081 = alloca i64
  %t8082 = alloca i64
  %t8085 = alloca i64
  %t8088 = alloca i64
  %t8089 = alloca i64
  store i64 %a182, ptr %t8081
  store i64 14, ptr %t8082
  %r8083 = load i64, ptr %t8082
  %r8084 = load i64, ptr %t8081
  store i64 %r8084, ptr %t8085
  %r8086 = load i64, ptr %t8085
  %r8087 = call i64 @rt_set_st(i64 %r8083,i64 %r8086)
  store i64 %r8087, ptr %t8088
  store i64 0, ptr %t8089
  %r8090 = load i64, ptr %t8089
  ret i64 %r8090
}
define i64 @rt_task_cells(i64 %a183) {
entry:
  %t8091 = alloca i64
  %t8093 = alloca i64
  %t8094 = alloca i64
  %t8098 = alloca i64
  %t8101 = alloca i64
  store i64 %a183, ptr %t8091
  %r8092 = load i64, ptr %t8091
  store i64 %r8092, ptr %t8093
  store i64 8, ptr %t8094
  %r8095 = load i64, ptr %t8093
  %r8096 = load i64, ptr %t8094
  %r8097 = call i64 @rt_wadd(i64 %r8095, i64 %r8096, i64 7)
  store i64 %r8097, ptr %t8098
  %r8099 = load i64, ptr %t8098
  %r8100 = call i64 @rt_peek(i64 %r8099)
  store i64 %r8100, ptr %t8101
  %r8102 = load i64, ptr %t8101
  ret i64 %r8102
}
define i64 @rt_task_leave(i64 %a184,i64 %a185) {
entry:
  %t8103 = alloca i64
  %t8104 = alloca i64
  %t8106 = alloca i64
  %t8107 = alloca i64
  %t8111 = alloca i64
  %t8114 = alloca i64
  %t8117 = alloca i64
  %t8118 = alloca i64
  %t8121 = alloca i64
  %t8122 = alloca i64
  %t8127 = alloca i64
  %t8129 = alloca i64
  %t8134 = alloca i64
  %t8137 = alloca i64
  %t8138 = alloca i64
  %t8143 = alloca i64
  %t8145 = alloca i64
  %t8150 = alloca i64
  %t8153 = alloca i64
  %t8154 = alloca i64
  %t8159 = alloca i64
  %t8162 = alloca i64
  %t8167 = alloca i64
  %t8170 = alloca i64
  %t8171 = alloca i64
  %t8176 = alloca i64
  %t8186 = alloca i64
  %t8187 = alloca i64
  %t8190 = alloca i64
  %t8193 = alloca i64
  %t8195 = alloca i64
  %t8196 = alloca i64
  %t8199 = alloca i64
  %t8202 = alloca i64
  %t8204 = alloca i64
  %t8205 = alloca i64
  %t8208 = alloca i64
  %t8211 = alloca i64
  %t8212 = alloca i64
  %t8215 = alloca i64
  %t8181 = alloca i64
  %t8216 = alloca i64
  %t8219 = alloca i64
  %t8220 = alloca i64
  %t8225 = alloca i64
  %t8232 = alloca i64
  %t8235 = alloca i64
  %t8228 = alloca i64
  %t8238 = alloca i64
  %t8241 = alloca i64
  %t8242 = alloca i64
  %t8247 = alloca i64
  %t8254 = alloca i64
  %t8257 = alloca i64
  %t8250 = alloca i64
  %t8260 = alloca i64
  %t8262 = alloca i64
  %t8265 = alloca i64
  %t8266 = alloca i64
  %t8268 = alloca i64
  %t8271 = alloca i64
  %t8272 = alloca i64
  store i64 %a184, ptr %t8103
  store i64 %a185, ptr %t8104
  %r8105 = load i64, ptr %t8103
  store i64 %r8105, ptr %t8106
  store i64 16, ptr %t8107
  %r8108 = load i64, ptr %t8106
  %r8109 = load i64, ptr %t8107
  %r8110 = call i64 @rt_wadd(i64 %r8108, i64 %r8109, i64 7)
  store i64 %r8110, ptr %t8111
  %r8112 = load i64, ptr %t8111
  %r8113 = load i64, ptr %t8104
  store i64 %r8113, ptr %t8114
  %r8115 = load i64, ptr %t8114
  %r8116 = call i64 @rt_poke(i64 %r8112,i64 %r8115)
  store i64 %r8116, ptr %t8117
  store i64 3, ptr %t8118
  %r8119 = load i64, ptr %t8118
  %r8120 = call i64 @rt_shared(i64 %r8119)
  store i64 %r8120, ptr %t8121
  store i64 0, ptr %t8122
  %r8123 = load i64, ptr %t8121
  %r8124 = load i64, ptr %t8122
  %r8125 = icmp ne i64 %r8123, %r8124
  %r8126 = zext i1 %r8125 to i64
  store i64 %r8126, ptr %t8127
  %r8128 = load i64, ptr %t8127
  store i64 %r8128, ptr %t8129
  %r8130 = load i64, ptr %t8129
  %r8131 = icmp ne i64 %r8130, 0
  br i1 %r8131, label %L8132, label %L8133
L8132:
  store i64 4, ptr %t8134
  %r8135 = load i64, ptr %t8134
  %r8136 = call i64 @rt_st(i64 %r8135)
  store i64 %r8136, ptr %t8137
  store i64 0, ptr %t8138
  %r8139 = load i64, ptr %t8137
  %r8140 = load i64, ptr %t8138
  %r8141 = icmp ne i64 %r8139, %r8140
  %r8142 = zext i1 %r8141 to i64
  store i64 %r8142, ptr %t8143
  %r8144 = load i64, ptr %t8143
  store i64 %r8144, ptr %t8145
  %r8146 = load i64, ptr %t8145
  %r8147 = icmp ne i64 %r8146, 0
  br i1 %r8147, label %L8149, label %L8148
L8148:
  store i64 9, ptr %t8150
  %r8151 = load i64, ptr %t8150
  %r8152 = call i64 @rt_st(i64 %r8151)
  store i64 %r8152, ptr %t8153
  store i64 0, ptr %t8154
  %r8155 = load i64, ptr %t8153
  %r8156 = load i64, ptr %t8154
  %r8157 = icmp ne i64 %r8155, %r8156
  %r8158 = zext i1 %r8157 to i64
  store i64 %r8158, ptr %t8159
  %r8160 = load i64, ptr %t8159
  store i64 %r8160, ptr %t8145
  br label %L8149
L8149:
  %r8161 = load i64, ptr %t8145
  store i64 %r8161, ptr %t8162
  %r8163 = load i64, ptr %t8162
  %r8164 = icmp ne i64 %r8163, 0
  br i1 %r8164, label %L8166, label %L8165
L8165:
  store i64 10, ptr %t8167
  %r8168 = load i64, ptr %t8167
  %r8169 = call i64 @rt_st(i64 %r8168)
  store i64 %r8169, ptr %t8170
  store i64 0, ptr %t8171
  %r8172 = load i64, ptr %t8170
  %r8173 = load i64, ptr %t8171
  %r8174 = icmp ne i64 %r8172, %r8173
  %r8175 = zext i1 %r8174 to i64
  store i64 %r8175, ptr %t8176
  %r8177 = load i64, ptr %t8176
  store i64 %r8177, ptr %t8162
  br label %L8166
L8166:
  %r8178 = load i64, ptr %t8162
  store i64 %r8178, ptr %t8129
  br label %L8133
L8133:
  %r8179 = load i64, ptr %t8129
  %r8180 = icmp ne i64 %r8179, 0
  store i64 zeroinitializer, ptr %t8181
  br i1 %r8180, label %L8182, label %L8184
L8182:
  %r8185 = call i64 @rt_m_task_leak()
  store i64 %r8185, ptr %t8186
  store i64 4, ptr %t8187
  %r8188 = load i64, ptr %t8187
  %r8189 = call i64 @rt_st(i64 %r8188)
  store i64 %r8189, ptr %t8190
  %r8191 = load i64, ptr %t8190
  %r8192 = call i64 @rt_err_int(i64 %r8191)
  store i64 %r8192, ptr %t8193
  %r8194 = call i64 @rt_m_stats_b()
  store i64 %r8194, ptr %t8195
  store i64 9, ptr %t8196
  %r8197 = load i64, ptr %t8196
  %r8198 = call i64 @rt_st(i64 %r8197)
  store i64 %r8198, ptr %t8199
  %r8200 = load i64, ptr %t8199
  %r8201 = call i64 @rt_err_int(i64 %r8200)
  store i64 %r8201, ptr %t8202
  %r8203 = call i64 @rt_m_stats_c()
  store i64 %r8203, ptr %t8204
  store i64 10, ptr %t8205
  %r8206 = load i64, ptr %t8205
  %r8207 = call i64 @rt_st(i64 %r8206)
  store i64 %r8207, ptr %t8208
  %r8209 = load i64, ptr %t8208
  %r8210 = call i64 @rt_err_int(i64 %r8209)
  store i64 %r8210, ptr %t8211
  store i64 10, ptr %t8212
  %r8213 = load i64, ptr %t8212
  %r8214 = call i64 @rt_err(i64 %r8213)
  store i64 %r8214, ptr %t8215
  store i64 0, ptr %t8181
  br label %L8184
L8184:
  store i64 0, ptr %t8216
  %r8217 = load i64, ptr %t8216
  %r8218 = call i64 @rt_st(i64 %r8217)
  store i64 %r8218, ptr %t8219
  store i64 0, ptr %t8220
  %r8221 = load i64, ptr %t8219
  %r8222 = load i64, ptr %t8220
  %r8223 = icmp ne i64 %r8221, %r8222
  %r8224 = zext i1 %r8223 to i64
  store i64 %r8224, ptr %t8225
  %r8226 = load i64, ptr %t8225
  %r8227 = icmp ne i64 %r8226, 0
  store i64 zeroinitializer, ptr %t8228
  br i1 %r8227, label %L8229, label %L8231
L8229:
  store i64 0, ptr %t8232
  %r8233 = load i64, ptr %t8232
  %r8234 = call i64 @rt_st(i64 %r8233)
  store i64 %r8234, ptr %t8235
  %r8236 = load i64, ptr %t8235
  %r8237 = load i64, ptr %t8235
  call void @free(i64 %r8237)
  store i64 0, ptr %t8228
  br label %L8231
L8231:
  store i64 5, ptr %t8238
  %r8239 = load i64, ptr %t8238
  %r8240 = call i64 @rt_st(i64 %r8239)
  store i64 %r8240, ptr %t8241
  store i64 0, ptr %t8242
  %r8243 = load i64, ptr %t8241
  %r8244 = load i64, ptr %t8242
  %r8245 = icmp ne i64 %r8243, %r8244
  %r8246 = zext i1 %r8245 to i64
  store i64 %r8246, ptr %t8247
  %r8248 = load i64, ptr %t8247
  %r8249 = icmp ne i64 %r8248, 0
  store i64 zeroinitializer, ptr %t8250
  br i1 %r8249, label %L8251, label %L8253
L8251:
  store i64 5, ptr %t8254
  %r8255 = load i64, ptr %t8254
  %r8256 = call i64 @rt_st(i64 %r8255)
  store i64 %r8256, ptr %t8257
  %r8258 = load i64, ptr %t8257
  %r8259 = load i64, ptr %t8257
  call void @free(i64 %r8259)
  store i64 0, ptr %t8250
  br label %L8253
L8253:
  store i64 0, ptr %t8260
  %r8261 = load i64, ptr %t8260
  store i64 0, ptr %t8262
  %r8263 = load i64, ptr %t8262
  %r8264 = call i64 @rt_set_st(i64 %r8261,i64 %r8263)
  store i64 %r8264, ptr %t8265
  store i64 5, ptr %t8266
  %r8267 = load i64, ptr %t8266
  store i64 0, ptr %t8268
  %r8269 = load i64, ptr %t8268
  %r8270 = call i64 @rt_set_st(i64 %r8267,i64 %r8269)
  store i64 %r8270, ptr %t8271
  store i64 0, ptr %t8272
  %r8273 = load i64, ptr %t8272
  ret i64 %r8273
}
define i64 @rt_task_emit(i64 %a186,i64 %a187) {
entry:
  %t8274 = alloca i64
  %t8275 = alloca i64
  %t8277 = alloca i64
  %t8278 = alloca i64
  %t8282 = alloca i64
  %t8284 = alloca i64
  %t8286 = alloca i64
  %t8287 = alloca i64
  %t8292 = alloca i64
  %t8300 = alloca i64
  %t8302 = alloca i64
  %t8304 = alloca i64
  %t8295 = alloca i64
  %t8308 = alloca i64
  %t8311 = alloca i64
  %t8314 = alloca i64
  %t8316 = alloca i64
  %t8317 = alloca i64
  %t8321 = alloca i64
  %t8324 = alloca i64
  %t8327 = alloca i64
  %t8329 = alloca i64
  %t8330 = alloca i64
  %t8334 = alloca i64
  %t8336 = alloca i64
  %t8339 = alloca i64
  %t8341 = alloca i64
  %t8342 = alloca i64
  %t8345 = alloca i64
  %t8346 = alloca i64
  %t8351 = alloca i64
  %t8358 = alloca i64
  %t8361 = alloca i64
  %t8364 = alloca i64
  %t8365 = alloca i64
  %t8368 = alloca i64
  %t8369 = alloca i64
  %t8373 = alloca i64
  %t8376 = alloca i64
  %t8379 = alloca i64
  %t8354 = alloca i64
  %t8380 = alloca i64
  %t8383 = alloca i64
  %t8386 = alloca i64
  %t8388 = alloca i64
  %t8389 = alloca i64
  store i64 %a186, ptr %t8274
  store i64 %a187, ptr %t8275
  %r8276 = call i64 @rt_task_ready()
  store i64 %r8276, ptr %t8277
  store i64 24, ptr %t8278
  %r8279 = load i64, ptr %t8278
  %r8280 = load i64, ptr %t8278
  %r8281 = call i64 @malloc(i64 %r8280)
  store i64 %r8281, ptr %t8282
  %r8283 = load i64, ptr %t8282
  store i64 %r8283, ptr %t8284
  %r8285 = load i64, ptr %t8284
  store i64 %r8285, ptr %t8286
  store i64 0, ptr %t8287
  %r8288 = load i64, ptr %t8286
  %r8289 = load i64, ptr %t8287
  %r8290 = icmp eq i64 %r8288, %r8289
  %r8291 = zext i1 %r8290 to i64
  store i64 %r8291, ptr %t8292
  %r8293 = load i64, ptr %t8292
  %r8294 = icmp ne i64 %r8293, 0
  store i64 zeroinitializer, ptr %t8295
  br i1 %r8294, label %L8296, label %L8298
L8296:
  %r8299 = call i64 @rt_m_prefix()
  store i64 %r8299, ptr %t8300
  %r8301 = call i64 @rt_m_sig_alloc()
  store i64 %r8301, ptr %t8302
  %r8303 = call i64 @rt_task_fail()
  store i64 %r8303, ptr %t8304
  %r8305 = load i64, ptr %t8304
  ret i64 %r8305
L8306:
  store i64 0, ptr %t8295
  br label %L8298
L8298:
  %r8307 = load i64, ptr %t8284
  store i64 %r8307, ptr %t8308
  %r8309 = load i64, ptr %t8308
  %r8310 = load i64, ptr %t8274
  store i64 %r8310, ptr %t8311
  %r8312 = load i64, ptr %t8311
  %r8313 = call i64 @rt_poke(i64 %r8309,i64 %r8312)
  store i64 %r8313, ptr %t8314
  %r8315 = load i64, ptr %t8284
  store i64 %r8315, ptr %t8316
  store i64 8, ptr %t8317
  %r8318 = load i64, ptr %t8316
  %r8319 = load i64, ptr %t8317
  %r8320 = call i64 @rt_wadd(i64 %r8318, i64 %r8319, i64 7)
  store i64 %r8320, ptr %t8321
  %r8322 = load i64, ptr %t8321
  %r8323 = load i64, ptr %t8275
  store i64 %r8323, ptr %t8324
  %r8325 = load i64, ptr %t8324
  %r8326 = call i64 @rt_poke(i64 %r8322,i64 %r8325)
  store i64 %r8326, ptr %t8327
  %r8328 = load i64, ptr %t8284
  store i64 %r8328, ptr %t8329
  store i64 16, ptr %t8330
  %r8331 = load i64, ptr %t8329
  %r8332 = load i64, ptr %t8330
  %r8333 = call i64 @rt_wadd(i64 %r8331, i64 %r8332, i64 7)
  store i64 %r8333, ptr %t8334
  %r8335 = load i64, ptr %t8334
  store i64 0, ptr %t8336
  %r8337 = load i64, ptr %t8336
  %r8338 = call i64 @rt_poke(i64 %r8335,i64 %r8337)
  store i64 %r8338, ptr %t8339
  %r8340 = call i64 @rt_lock()
  store i64 %r8340, ptr %t8341
  store i64 1, ptr %t8342
  %r8343 = load i64, ptr %t8342
  %r8344 = call i64 @rt_shared(i64 %r8343)
  store i64 %r8344, ptr %t8345
  store i64 0, ptr %t8346
  %r8347 = load i64, ptr %t8345
  %r8348 = load i64, ptr %t8346
  %r8349 = icmp eq i64 %r8347, %r8348
  %r8350 = zext i1 %r8349 to i64
  store i64 %r8350, ptr %t8351
  %r8352 = load i64, ptr %t8351
  %r8353 = icmp ne i64 %r8352, 0
  store i64 zeroinitializer, ptr %t8354
  br i1 %r8353, label %L8355, label %L8356
L8355:
  store i64 0, ptr %t8358
  %r8359 = load i64, ptr %t8358
  %r8360 = load i64, ptr %t8284
  store i64 %r8360, ptr %t8361
  %r8362 = load i64, ptr %t8361
  %r8363 = call i64 @rt_set_shared(i64 %r8359,i64 %r8362)
  store i64 %r8363, ptr %t8364
  store i64 0, ptr %t8354
  br label %L8357
L8356:
  store i64 1, ptr %t8365
  %r8366 = load i64, ptr %t8365
  %r8367 = call i64 @rt_shared(i64 %r8366)
  store i64 %r8367, ptr %t8368
  store i64 16, ptr %t8369
  %r8370 = load i64, ptr %t8368
  %r8371 = load i64, ptr %t8369
  %r8372 = call i64 @rt_wadd(i64 %r8370, i64 %r8371, i64 7)
  store i64 %r8372, ptr %t8373
  %r8374 = load i64, ptr %t8373
  %r8375 = load i64, ptr %t8284
  store i64 %r8375, ptr %t8376
  %r8377 = load i64, ptr %t8376
  %r8378 = call i64 @rt_poke(i64 %r8374,i64 %r8377)
  store i64 %r8378, ptr %t8379
  store i64 0, ptr %t8354
  br label %L8357
L8357:
  store i64 1, ptr %t8380
  %r8381 = load i64, ptr %t8380
  %r8382 = load i64, ptr %t8284
  store i64 %r8382, ptr %t8383
  %r8384 = load i64, ptr %t8383
  %r8385 = call i64 @rt_set_shared(i64 %r8381,i64 %r8384)
  store i64 %r8385, ptr %t8386
  call void @tr_wake()
  %r8387 = call i64 @rt_unlock()
  store i64 %r8387, ptr %t8388
  store i64 0, ptr %t8389
  %r8390 = load i64, ptr %t8389
  ret i64 %r8390
}
define i64 @rt_task_listen(i64 %a188) {
entry:
  %t8391 = alloca i64
  %t8393 = alloca i64
  %t8395 = alloca i64
  %t8398 = alloca i64
  %t8400 = alloca i64
  %t8401 = alloca i64
  %t8404 = alloca i64
  %t8406 = alloca i64
  %t8411 = alloca i64
  %t8412 = alloca i64
  %t8417 = alloca i64
  %t8421 = alloca i64
  %t8424 = alloca i64
  %t8426 = alloca i64
  %t8431 = alloca i64
  %t8439 = alloca i64
  %t8440 = alloca i64
  %t8445 = alloca i64
  %t8452 = alloca i64
  %t8455 = alloca i64
  %t8456 = alloca i64
  %t8460 = alloca i64
  %t8463 = alloca i64
  %t8466 = alloca i64
  %t8468 = alloca i64
  %t8469 = alloca i64
  %t8473 = alloca i64
  %t8476 = alloca i64
  %t8477 = alloca i64
  %t8481 = alloca i64
  %t8484 = alloca i64
  %t8487 = alloca i64
  %t8448 = alloca i64
  %t8488 = alloca i64
  %t8491 = alloca i64
  %t8493 = alloca i64
  %t8498 = alloca i64
  %t8505 = alloca i64
  %t8508 = alloca i64
  %t8511 = alloca i64
  %t8501 = alloca i64
  %t8513 = alloca i64
  %t8514 = alloca i64
  %t8518 = alloca i64
  %t8521 = alloca i64
  %t8523 = alloca i64
  %t8525 = alloca i64
  %t8529 = alloca i64
  %t8531 = alloca i64
  %t8434 = alloca i64
  %t8535 = alloca i64
  %t8538 = alloca i64
  %t8539 = alloca i64
  %t8543 = alloca i64
  %t8546 = alloca i64
  %t8549 = alloca i64
  %t8551 = alloca i64
  %t8553 = alloca i64
  %t8554 = alloca i64
  %t8559 = alloca i64
  %t8567 = alloca i64
  %t8569 = alloca i64
  %t8571 = alloca i64
  %t8573 = alloca i64
  %t8562 = alloca i64
  store i64 %a188, ptr %t8391
  %r8392 = call i64 @rt_task_ready()
  store i64 %r8392, ptr %t8393
  %r8394 = call i64 @rt_lock()
  store i64 %r8394, ptr %t8395
  br label %L8396
L8396:
  store i64 0, ptr %t8398
  %r8399 = load i64, ptr %t8398
  store i64 %r8399, ptr %t8400
  store i64 0, ptr %t8401
  %r8402 = load i64, ptr %t8401
  %r8403 = call i64 @rt_shared(i64 %r8402)
  store i64 %r8403, ptr %t8404
  %r8405 = load i64, ptr %t8404
  store i64 %r8405, ptr %t8406
  br label %L8407
L8407:
  %r8410 = load i64, ptr %t8406
  store i64 %r8410, ptr %t8411
  store i64 0, ptr %t8412
  %r8413 = load i64, ptr %t8411
  %r8414 = load i64, ptr %t8412
  %r8415 = icmp ne i64 %r8413, %r8414
  %r8416 = zext i1 %r8415 to i64
  store i64 %r8416, ptr %t8417
  %r8418 = load i64, ptr %t8417
  %r8419 = icmp ne i64 %r8418, 0
  br i1 %r8419, label %L8408, label %L8409
L8408:
  %r8420 = load i64, ptr %t8406
  store i64 %r8420, ptr %t8421
  %r8422 = load i64, ptr %t8421
  %r8423 = call i64 @rt_peek(i64 %r8422)
  store i64 %r8423, ptr %t8424
  %r8425 = load i64, ptr %t8391
  store i64 %r8425, ptr %t8426
  %r8427 = load i64, ptr %t8424
  %r8428 = load i64, ptr %t8426
  %r8429 = icmp eq i64 %r8427, %r8428
  %r8430 = zext i1 %r8429 to i64
  store i64 %r8430, ptr %t8431
  %r8432 = load i64, ptr %t8431
  %r8433 = icmp ne i64 %r8432, 0
  store i64 zeroinitializer, ptr %t8434
  br i1 %r8433, label %L8435, label %L8437
L8435:
  %r8438 = load i64, ptr %t8400
  store i64 %r8438, ptr %t8439
  store i64 0, ptr %t8440
  %r8441 = load i64, ptr %t8439
  %r8442 = load i64, ptr %t8440
  %r8443 = icmp eq i64 %r8441, %r8442
  %r8444 = zext i1 %r8443 to i64
  store i64 %r8444, ptr %t8445
  %r8446 = load i64, ptr %t8445
  %r8447 = icmp ne i64 %r8446, 0
  store i64 zeroinitializer, ptr %t8448
  br i1 %r8447, label %L8449, label %L8450
L8449:
  store i64 0, ptr %t8452
  %r8453 = load i64, ptr %t8452
  %r8454 = load i64, ptr %t8406
  store i64 %r8454, ptr %t8455
  store i64 16, ptr %t8456
  %r8457 = load i64, ptr %t8455
  %r8458 = load i64, ptr %t8456
  %r8459 = call i64 @rt_wadd(i64 %r8457, i64 %r8458, i64 7)
  store i64 %r8459, ptr %t8460
  %r8461 = load i64, ptr %t8460
  %r8462 = call i64 @rt_peek(i64 %r8461)
  store i64 %r8462, ptr %t8463
  %r8464 = load i64, ptr %t8463
  %r8465 = call i64 @rt_set_shared(i64 %r8453,i64 %r8464)
  store i64 %r8465, ptr %t8466
  store i64 0, ptr %t8448
  br label %L8451
L8450:
  %r8467 = load i64, ptr %t8400
  store i64 %r8467, ptr %t8468
  store i64 16, ptr %t8469
  %r8470 = load i64, ptr %t8468
  %r8471 = load i64, ptr %t8469
  %r8472 = call i64 @rt_wadd(i64 %r8470, i64 %r8471, i64 7)
  store i64 %r8472, ptr %t8473
  %r8474 = load i64, ptr %t8473
  %r8475 = load i64, ptr %t8406
  store i64 %r8475, ptr %t8476
  store i64 16, ptr %t8477
  %r8478 = load i64, ptr %t8476
  %r8479 = load i64, ptr %t8477
  %r8480 = call i64 @rt_wadd(i64 %r8478, i64 %r8479, i64 7)
  store i64 %r8480, ptr %t8481
  %r8482 = load i64, ptr %t8481
  %r8483 = call i64 @rt_peek(i64 %r8482)
  store i64 %r8483, ptr %t8484
  %r8485 = load i64, ptr %t8484
  %r8486 = call i64 @rt_poke(i64 %r8474,i64 %r8485)
  store i64 %r8486, ptr %t8487
  store i64 0, ptr %t8448
  br label %L8451
L8451:
  store i64 1, ptr %t8488
  %r8489 = load i64, ptr %t8488
  %r8490 = call i64 @rt_shared(i64 %r8489)
  store i64 %r8490, ptr %t8491
  %r8492 = load i64, ptr %t8406
  store i64 %r8492, ptr %t8493
  %r8494 = load i64, ptr %t8491
  %r8495 = load i64, ptr %t8493
  %r8496 = icmp eq i64 %r8494, %r8495
  %r8497 = zext i1 %r8496 to i64
  store i64 %r8497, ptr %t8498
  %r8499 = load i64, ptr %t8498
  %r8500 = icmp ne i64 %r8499, 0
  store i64 zeroinitializer, ptr %t8501
  br i1 %r8500, label %L8502, label %L8504
L8502:
  store i64 1, ptr %t8505
  %r8506 = load i64, ptr %t8505
  %r8507 = load i64, ptr %t8400
  store i64 %r8507, ptr %t8508
  %r8509 = load i64, ptr %t8508
  %r8510 = call i64 @rt_set_shared(i64 %r8506,i64 %r8509)
  store i64 %r8510, ptr %t8511
  store i64 0, ptr %t8501
  br label %L8504
L8504:
  %r8512 = load i64, ptr %t8406
  store i64 %r8512, ptr %t8513
  store i64 8, ptr %t8514
  %r8515 = load i64, ptr %t8513
  %r8516 = load i64, ptr %t8514
  %r8517 = call i64 @rt_wadd(i64 %r8515, i64 %r8516, i64 7)
  store i64 %r8517, ptr %t8518
  %r8519 = load i64, ptr %t8518
  %r8520 = call i64 @rt_peek(i64 %r8519)
  store i64 %r8520, ptr %t8521
  %r8522 = load i64, ptr %t8521
  store i64 %r8522, ptr %t8523
  %r8524 = load i64, ptr %t8406
  store i64 %r8524, ptr %t8525
  %r8526 = load i64, ptr %t8525
  %r8527 = load i64, ptr %t8525
  call void @free(i64 %r8527)
  %r8528 = call i64 @rt_unlock()
  store i64 %r8528, ptr %t8529
  %r8530 = load i64, ptr %t8523
  store i64 %r8530, ptr %t8531
  %r8532 = load i64, ptr %t8531
  ret i64 %r8532
L8533:
  store i64 0, ptr %t8434
  br label %L8437
L8437:
  %r8534 = load i64, ptr %t8406
  store i64 %r8534, ptr %t8535
  %r8536 = load i64, ptr %t8535
  store i64 %r8536, ptr %t8400
  %r8537 = load i64, ptr %t8406
  store i64 %r8537, ptr %t8538
  store i64 16, ptr %t8539
  %r8540 = load i64, ptr %t8538
  %r8541 = load i64, ptr %t8539
  %r8542 = call i64 @rt_wadd(i64 %r8540, i64 %r8541, i64 7)
  store i64 %r8542, ptr %t8543
  %r8544 = load i64, ptr %t8543
  %r8545 = call i64 @rt_peek(i64 %r8544)
  store i64 %r8545, ptr %t8546
  %r8547 = load i64, ptr %t8546
  store i64 %r8547, ptr %t8406
  br label %L8407
L8409:
  %r8548 = call i64 @tr_wait()
  store i64 %r8548, ptr %t8549
  %r8550 = load i64, ptr %t8549
  store i64 %r8550, ptr %t8551
  %r8552 = load i64, ptr %t8551
  store i64 %r8552, ptr %t8553
  store i64 0, ptr %t8554
  %r8555 = load i64, ptr %t8553
  %r8556 = load i64, ptr %t8554
  %r8557 = icmp eq i64 %r8555, %r8556
  %r8558 = zext i1 %r8557 to i64
  store i64 %r8558, ptr %t8559
  %r8560 = load i64, ptr %t8559
  %r8561 = icmp ne i64 %r8560, 0
  store i64 zeroinitializer, ptr %t8562
  br i1 %r8561, label %L8563, label %L8565
L8563:
  %r8566 = call i64 @rt_unlock()
  store i64 %r8566, ptr %t8567
  %r8568 = call i64 @rt_m_prefix()
  store i64 %r8568, ptr %t8569
  %r8570 = call i64 @rt_m_sig_wait()
  store i64 %r8570, ptr %t8571
  %r8572 = call i64 @rt_task_fail()
  store i64 %r8572, ptr %t8573
  %r8574 = load i64, ptr %t8573
  ret i64 %r8574
L8575:
  store i64 0, ptr %t8562
  br label %L8565
L8565:
  br label %L8396
L8397:
  ret i64 0
}
@train_zero = private constant [1 x i64] zeroinitializer

