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
define i64 @rt_peek8(i64 %a52) {
entry:
  %t144 = alloca i64
  %t146 = alloca i64
  %t150 = alloca i64
  store i64 %a52, ptr %t144
  %r145 = load i64, ptr %t144
  store i64 %r145, ptr %t146
  %r147 = load i64, ptr %t146
  %r148 = load i64, ptr %t146
  %r149 = call i64 @tr_peek8(i64 %r148)
  store i64 %r149, ptr %t150
  %r151 = load i64, ptr %t150
  ret i64 %r151
}
define i64 @rt_poke8(i64 %a53,i64 %a54) {
entry:
  %t152 = alloca i64
  %t153 = alloca i64
  %t155 = alloca i64
  %t158 = alloca i64
  store i64 %a53, ptr %t152
  store i64 %a54, ptr %t153
  %r154 = load i64, ptr %t152
  store i64 %r154, ptr %t155
  %r156 = load i64, ptr %t155
  %r157 = load i64, ptr %t153
  store i64 %r157, ptr %t158
  %r159 = load i64, ptr %t158
  %r160 = load i64, ptr %t155
  %r161 = load i64, ptr %t158
  call void @tr_poke8(i64 %r160, i64 %r161)
  ret i64 0
}
define i64 @rt_peek(i64 %a55) {
entry:
  %t162 = alloca i64
  %t164 = alloca i64
  %t168 = alloca i64
  store i64 %a55, ptr %t162
  %r163 = load i64, ptr %t162
  store i64 %r163, ptr %t164
  %r165 = load i64, ptr %t164
  %r166 = load i64, ptr %t164
  %r167 = call i64 @tr_peek64(i64 %r166)
  store i64 %r167, ptr %t168
  %r169 = load i64, ptr %t168
  ret i64 %r169
}
define i64 @rt_poke(i64 %a56,i64 %a57) {
entry:
  %t170 = alloca i64
  %t171 = alloca i64
  %t173 = alloca i64
  %t176 = alloca i64
  store i64 %a56, ptr %t170
  store i64 %a57, ptr %t171
  %r172 = load i64, ptr %t170
  store i64 %r172, ptr %t173
  %r174 = load i64, ptr %t173
  %r175 = load i64, ptr %t171
  store i64 %r175, ptr %t176
  %r177 = load i64, ptr %t176
  %r178 = load i64, ptr %t173
  %r179 = load i64, ptr %t176
  call void @tr_poke64(i64 %r178, i64 %r179)
  ret i64 0
}
define i64 @rt_at(i64 %a58,i64 %a59) {
entry:
  %t180 = alloca i64
  %t181 = alloca i64
  %t183 = alloca i64
  %t186 = alloca i64
  %t188 = alloca i64
  %t194 = alloca i64
  store i64 %a58, ptr %t180
  store i64 %a59, ptr %t181
  %r182 = load i64, ptr %t180
  store i64 %r182, ptr %t183
  %r184 = load i64, ptr %t183
  %r185 = load i64, ptr %t181
  store i64 %r185, ptr %t186
  %r187 = load i64, ptr %t186
  store i64 8, ptr %t188
  %r189 = load i64, ptr %t188
  %r190 = load i64, ptr %t183
  %r191 = load i64, ptr %t186
  %r192 = load i64, ptr %t188
  %r193 = call i64 @tr_at(i64 %r190, i64 %r191, i64 %r192)
  store i64 %r193, ptr %t194
  %r195 = load i64, ptr %t194
  ret i64 %r195
}
define i64 @rt_slot(i64 %a60,i64 %a61,i64 %a62) {
entry:
  %t196 = alloca i64
  %t197 = alloca i64
  %t198 = alloca i64
  %t200 = alloca i64
  %t203 = alloca i64
  %t206 = alloca i64
  %t212 = alloca i64
  store i64 %a60, ptr %t196
  store i64 %a61, ptr %t197
  store i64 %a62, ptr %t198
  %r199 = load i64, ptr %t196
  store i64 %r199, ptr %t200
  %r201 = load i64, ptr %t200
  %r202 = load i64, ptr %t197
  store i64 %r202, ptr %t203
  %r204 = load i64, ptr %t203
  %r205 = load i64, ptr %t198
  store i64 %r205, ptr %t206
  %r207 = load i64, ptr %t206
  %r208 = load i64, ptr %t200
  %r209 = load i64, ptr %t203
  %r210 = load i64, ptr %t206
  %r211 = call i64 @tr_at(i64 %r208, i64 %r209, i64 %r210)
  store i64 %r211, ptr %t212
  %r213 = load i64, ptr %t212
  ret i64 %r213
}
define i64 @rt_err(i64 %a63) {
entry:
  %t214 = alloca i64
  %t216 = alloca i64
  store i64 %a63, ptr %t214
  %r215 = load i64, ptr %t214
  store i64 %r215, ptr %t216
  %r217 = load i64, ptr %t216
  %r218 = load i64, ptr %t216
  call void @tr_err(i64 %r218)
  ret i64 0
}
define i64 @rt_quit(i64 %a64) {
entry:
  %t219 = alloca i64
  %t221 = alloca i64
  store i64 %a64, ptr %t219
  %r220 = load i64, ptr %t219
  store i64 %r220, ptr %t221
  %r222 = load i64, ptr %t221
  %r223 = load i64, ptr %t221
  %r224 = trunc i64 %r223 to i32
  call void @exit(i32 %r224)
  ret i64 0
}
define i64 @rt_st(i64 %a65) {
entry:
  %t225 = alloca i64
  %t227 = alloca i64
  %t229 = alloca i64
  %t231 = alloca i64
  %t234 = alloca i64
  %t237 = alloca i64
  %t240 = alloca i64
  store i64 %a65, ptr %t225
  %r226 = call i64 @tr_state()
  store i64 %r226, ptr %t227
  %r228 = load i64, ptr %t227
  store i64 %r228, ptr %t229
  %r230 = load i64, ptr %t229
  store i64 %r230, ptr %t231
  %r232 = load i64, ptr %t231
  %r233 = load i64, ptr %t225
  store i64 %r233, ptr %t234
  %r235 = load i64, ptr %t234
  %r236 = call i64 @rt_at(i64 %r232,i64 %r235)
  store i64 %r236, ptr %t237
  %r238 = load i64, ptr %t237
  %r239 = call i64 @rt_peek(i64 %r238)
  store i64 %r239, ptr %t240
  %r241 = load i64, ptr %t240
  ret i64 %r241
}
define i64 @rt_set_st(i64 %a66,i64 %a67) {
entry:
  %t242 = alloca i64
  %t243 = alloca i64
  %t245 = alloca i64
  %t247 = alloca i64
  %t249 = alloca i64
  %t252 = alloca i64
  %t255 = alloca i64
  %t258 = alloca i64
  %t261 = alloca i64
  store i64 %a66, ptr %t242
  store i64 %a67, ptr %t243
  %r244 = call i64 @tr_state()
  store i64 %r244, ptr %t245
  %r246 = load i64, ptr %t245
  store i64 %r246, ptr %t247
  %r248 = load i64, ptr %t247
  store i64 %r248, ptr %t249
  %r250 = load i64, ptr %t249
  %r251 = load i64, ptr %t242
  store i64 %r251, ptr %t252
  %r253 = load i64, ptr %t252
  %r254 = call i64 @rt_at(i64 %r250,i64 %r253)
  store i64 %r254, ptr %t255
  %r256 = load i64, ptr %t255
  %r257 = load i64, ptr %t243
  store i64 %r257, ptr %t258
  %r259 = load i64, ptr %t258
  %r260 = call i64 @rt_poke(i64 %r256,i64 %r259)
  store i64 %r260, ptr %t261
  ret i64 0
}
define i64 @rt_m_alloc() {
entry:
  %t262 = alloca i64
  %t265 = alloca i64
  %t266 = alloca i64
  %t269 = alloca i64
  %t270 = alloca i64
  %t273 = alloca i64
  %t274 = alloca i64
  %t277 = alloca i64
  %t278 = alloca i64
  %t281 = alloca i64
  %t282 = alloca i64
  %t285 = alloca i64
  %t286 = alloca i64
  %t289 = alloca i64
  %t290 = alloca i64
  %t293 = alloca i64
  %t294 = alloca i64
  %t297 = alloca i64
  %t298 = alloca i64
  %t301 = alloca i64
  %t302 = alloca i64
  %t305 = alloca i64
  %t306 = alloca i64
  %t309 = alloca i64
  %t310 = alloca i64
  %t313 = alloca i64
  %t314 = alloca i64
  %t317 = alloca i64
  %t318 = alloca i64
  %t321 = alloca i64
  %t322 = alloca i64
  %t325 = alloca i64
  %t326 = alloca i64
  %t329 = alloca i64
  store i64 97, ptr %t262
  %r263 = load i64, ptr %t262
  %r264 = call i64 @rt_err(i64 %r263)
  store i64 %r264, ptr %t265
  store i64 108, ptr %t266
  %r267 = load i64, ptr %t266
  %r268 = call i64 @rt_err(i64 %r267)
  store i64 %r268, ptr %t269
  store i64 108, ptr %t270
  %r271 = load i64, ptr %t270
  %r272 = call i64 @rt_err(i64 %r271)
  store i64 %r272, ptr %t273
  store i64 111, ptr %t274
  %r275 = load i64, ptr %t274
  %r276 = call i64 @rt_err(i64 %r275)
  store i64 %r276, ptr %t277
  store i64 99, ptr %t278
  %r279 = load i64, ptr %t278
  %r280 = call i64 @rt_err(i64 %r279)
  store i64 %r280, ptr %t281
  store i64 97, ptr %t282
  %r283 = load i64, ptr %t282
  %r284 = call i64 @rt_err(i64 %r283)
  store i64 %r284, ptr %t285
  store i64 116, ptr %t286
  %r287 = load i64, ptr %t286
  %r288 = call i64 @rt_err(i64 %r287)
  store i64 %r288, ptr %t289
  store i64 105, ptr %t290
  %r291 = load i64, ptr %t290
  %r292 = call i64 @rt_err(i64 %r291)
  store i64 %r292, ptr %t293
  store i64 111, ptr %t294
  %r295 = load i64, ptr %t294
  %r296 = call i64 @rt_err(i64 %r295)
  store i64 %r296, ptr %t297
  store i64 110, ptr %t298
  %r299 = load i64, ptr %t298
  %r300 = call i64 @rt_err(i64 %r299)
  store i64 %r300, ptr %t301
  store i64 32, ptr %t302
  %r303 = load i64, ptr %t302
  %r304 = call i64 @rt_err(i64 %r303)
  store i64 %r304, ptr %t305
  store i64 102, ptr %t306
  %r307 = load i64, ptr %t306
  %r308 = call i64 @rt_err(i64 %r307)
  store i64 %r308, ptr %t309
  store i64 97, ptr %t310
  %r311 = load i64, ptr %t310
  %r312 = call i64 @rt_err(i64 %r311)
  store i64 %r312, ptr %t313
  store i64 105, ptr %t314
  %r315 = load i64, ptr %t314
  %r316 = call i64 @rt_err(i64 %r315)
  store i64 %r316, ptr %t317
  store i64 108, ptr %t318
  %r319 = load i64, ptr %t318
  %r320 = call i64 @rt_err(i64 %r319)
  store i64 %r320, ptr %t321
  store i64 101, ptr %t322
  %r323 = load i64, ptr %t322
  %r324 = call i64 @rt_err(i64 %r323)
  store i64 %r324, ptr %t325
  store i64 100, ptr %t326
  %r327 = load i64, ptr %t326
  %r328 = call i64 @rt_err(i64 %r327)
  store i64 %r328, ptr %t329
  ret i64 0
}
define i64 @rt_m_str_range() {
entry:
  %t330 = alloca i64
  %t333 = alloca i64
  %t334 = alloca i64
  %t337 = alloca i64
  %t338 = alloca i64
  %t341 = alloca i64
  %t342 = alloca i64
  %t345 = alloca i64
  %t346 = alloca i64
  %t349 = alloca i64
  %t350 = alloca i64
  %t353 = alloca i64
  %t354 = alloca i64
  %t357 = alloca i64
  %t358 = alloca i64
  %t361 = alloca i64
  %t362 = alloca i64
  %t365 = alloca i64
  %t366 = alloca i64
  %t369 = alloca i64
  %t370 = alloca i64
  %t373 = alloca i64
  %t374 = alloca i64
  %t377 = alloca i64
  %t378 = alloca i64
  %t381 = alloca i64
  %t382 = alloca i64
  %t385 = alloca i64
  %t386 = alloca i64
  %t389 = alloca i64
  %t390 = alloca i64
  %t393 = alloca i64
  %t394 = alloca i64
  %t397 = alloca i64
  %t398 = alloca i64
  %t401 = alloca i64
  %t402 = alloca i64
  %t405 = alloca i64
  %t406 = alloca i64
  %t409 = alloca i64
  %t410 = alloca i64
  %t413 = alloca i64
  %t414 = alloca i64
  %t417 = alloca i64
  %t418 = alloca i64
  %t421 = alloca i64
  %t422 = alloca i64
  %t425 = alloca i64
  %t426 = alloca i64
  %t429 = alloca i64
  %t430 = alloca i64
  %t433 = alloca i64
  store i64 115, ptr %t330
  %r331 = load i64, ptr %t330
  %r332 = call i64 @rt_err(i64 %r331)
  store i64 %r332, ptr %t333
  store i64 116, ptr %t334
  %r335 = load i64, ptr %t334
  %r336 = call i64 @rt_err(i64 %r335)
  store i64 %r336, ptr %t337
  store i64 114, ptr %t338
  %r339 = load i64, ptr %t338
  %r340 = call i64 @rt_err(i64 %r339)
  store i64 %r340, ptr %t341
  store i64 105, ptr %t342
  %r343 = load i64, ptr %t342
  %r344 = call i64 @rt_err(i64 %r343)
  store i64 %r344, ptr %t345
  store i64 110, ptr %t346
  %r347 = load i64, ptr %t346
  %r348 = call i64 @rt_err(i64 %r347)
  store i64 %r348, ptr %t349
  store i64 103, ptr %t350
  %r351 = load i64, ptr %t350
  %r352 = call i64 @rt_err(i64 %r351)
  store i64 %r352, ptr %t353
  store i64 32, ptr %t354
  %r355 = load i64, ptr %t354
  %r356 = call i64 @rt_err(i64 %r355)
  store i64 %r356, ptr %t357
  store i64 104, ptr %t358
  %r359 = load i64, ptr %t358
  %r360 = call i64 @rt_err(i64 %r359)
  store i64 %r360, ptr %t361
  store i64 97, ptr %t362
  %r363 = load i64, ptr %t362
  %r364 = call i64 @rt_err(i64 %r363)
  store i64 %r364, ptr %t365
  store i64 110, ptr %t366
  %r367 = load i64, ptr %t366
  %r368 = call i64 @rt_err(i64 %r367)
  store i64 %r368, ptr %t369
  store i64 100, ptr %t370
  %r371 = load i64, ptr %t370
  %r372 = call i64 @rt_err(i64 %r371)
  store i64 %r372, ptr %t373
  store i64 108, ptr %t374
  %r375 = load i64, ptr %t374
  %r376 = call i64 @rt_err(i64 %r375)
  store i64 %r376, ptr %t377
  store i64 101, ptr %t378
  %r379 = load i64, ptr %t378
  %r380 = call i64 @rt_err(i64 %r379)
  store i64 %r380, ptr %t381
  store i64 32, ptr %t382
  %r383 = load i64, ptr %t382
  %r384 = call i64 @rt_err(i64 %r383)
  store i64 %r384, ptr %t385
  store i64 111, ptr %t386
  %r387 = load i64, ptr %t386
  %r388 = call i64 @rt_err(i64 %r387)
  store i64 %r388, ptr %t389
  store i64 117, ptr %t390
  %r391 = load i64, ptr %t390
  %r392 = call i64 @rt_err(i64 %r391)
  store i64 %r392, ptr %t393
  store i64 116, ptr %t394
  %r395 = load i64, ptr %t394
  %r396 = call i64 @rt_err(i64 %r395)
  store i64 %r396, ptr %t397
  store i64 32, ptr %t398
  %r399 = load i64, ptr %t398
  %r400 = call i64 @rt_err(i64 %r399)
  store i64 %r400, ptr %t401
  store i64 111, ptr %t402
  %r403 = load i64, ptr %t402
  %r404 = call i64 @rt_err(i64 %r403)
  store i64 %r404, ptr %t405
  store i64 102, ptr %t406
  %r407 = load i64, ptr %t406
  %r408 = call i64 @rt_err(i64 %r407)
  store i64 %r408, ptr %t409
  store i64 32, ptr %t410
  %r411 = load i64, ptr %t410
  %r412 = call i64 @rt_err(i64 %r411)
  store i64 %r412, ptr %t413
  store i64 114, ptr %t414
  %r415 = load i64, ptr %t414
  %r416 = call i64 @rt_err(i64 %r415)
  store i64 %r416, ptr %t417
  store i64 97, ptr %t418
  %r419 = load i64, ptr %t418
  %r420 = call i64 @rt_err(i64 %r419)
  store i64 %r420, ptr %t421
  store i64 110, ptr %t422
  %r423 = load i64, ptr %t422
  %r424 = call i64 @rt_err(i64 %r423)
  store i64 %r424, ptr %t425
  store i64 103, ptr %t426
  %r427 = load i64, ptr %t426
  %r428 = call i64 @rt_err(i64 %r427)
  store i64 %r428, ptr %t429
  store i64 101, ptr %t430
  %r431 = load i64, ptr %t430
  %r432 = call i64 @rt_err(i64 %r431)
  store i64 %r432, ptr %t433
  ret i64 0
}
define i64 @rt_m_str_freed() {
entry:
  %t434 = alloca i64
  %t437 = alloca i64
  %t438 = alloca i64
  %t441 = alloca i64
  %t442 = alloca i64
  %t445 = alloca i64
  %t446 = alloca i64
  %t449 = alloca i64
  %t450 = alloca i64
  %t453 = alloca i64
  %t454 = alloca i64
  %t457 = alloca i64
  %t458 = alloca i64
  %t461 = alloca i64
  %t462 = alloca i64
  %t465 = alloca i64
  %t466 = alloca i64
  %t469 = alloca i64
  %t470 = alloca i64
  %t473 = alloca i64
  %t474 = alloca i64
  %t477 = alloca i64
  %t478 = alloca i64
  %t481 = alloca i64
  %t482 = alloca i64
  %t485 = alloca i64
  %t486 = alloca i64
  %t489 = alloca i64
  %t490 = alloca i64
  %t493 = alloca i64
  %t494 = alloca i64
  %t497 = alloca i64
  %t498 = alloca i64
  %t501 = alloca i64
  %t502 = alloca i64
  %t505 = alloca i64
  %t506 = alloca i64
  %t509 = alloca i64
  %t510 = alloca i64
  %t513 = alloca i64
  %t514 = alloca i64
  %t517 = alloca i64
  store i64 117, ptr %t434
  %r435 = load i64, ptr %t434
  %r436 = call i64 @rt_err(i64 %r435)
  store i64 %r436, ptr %t437
  store i64 115, ptr %t438
  %r439 = load i64, ptr %t438
  %r440 = call i64 @rt_err(i64 %r439)
  store i64 %r440, ptr %t441
  store i64 101, ptr %t442
  %r443 = load i64, ptr %t442
  %r444 = call i64 @rt_err(i64 %r443)
  store i64 %r444, ptr %t445
  store i64 32, ptr %t446
  %r447 = load i64, ptr %t446
  %r448 = call i64 @rt_err(i64 %r447)
  store i64 %r448, ptr %t449
  store i64 111, ptr %t450
  %r451 = load i64, ptr %t450
  %r452 = call i64 @rt_err(i64 %r451)
  store i64 %r452, ptr %t453
  store i64 102, ptr %t454
  %r455 = load i64, ptr %t454
  %r456 = call i64 @rt_err(i64 %r455)
  store i64 %r456, ptr %t457
  store i64 32, ptr %t458
  %r459 = load i64, ptr %t458
  %r460 = call i64 @rt_err(i64 %r459)
  store i64 %r460, ptr %t461
  store i64 97, ptr %t462
  %r463 = load i64, ptr %t462
  %r464 = call i64 @rt_err(i64 %r463)
  store i64 %r464, ptr %t465
  store i64 32, ptr %t466
  %r467 = load i64, ptr %t466
  %r468 = call i64 @rt_err(i64 %r467)
  store i64 %r468, ptr %t469
  store i64 102, ptr %t470
  %r471 = load i64, ptr %t470
  %r472 = call i64 @rt_err(i64 %r471)
  store i64 %r472, ptr %t473
  store i64 114, ptr %t474
  %r475 = load i64, ptr %t474
  %r476 = call i64 @rt_err(i64 %r475)
  store i64 %r476, ptr %t477
  store i64 101, ptr %t478
  %r479 = load i64, ptr %t478
  %r480 = call i64 @rt_err(i64 %r479)
  store i64 %r480, ptr %t481
  store i64 101, ptr %t482
  %r483 = load i64, ptr %t482
  %r484 = call i64 @rt_err(i64 %r483)
  store i64 %r484, ptr %t485
  store i64 100, ptr %t486
  %r487 = load i64, ptr %t486
  %r488 = call i64 @rt_err(i64 %r487)
  store i64 %r488, ptr %t489
  store i64 32, ptr %t490
  %r491 = load i64, ptr %t490
  %r492 = call i64 @rt_err(i64 %r491)
  store i64 %r492, ptr %t493
  store i64 83, ptr %t494
  %r495 = load i64, ptr %t494
  %r496 = call i64 @rt_err(i64 %r495)
  store i64 %r496, ptr %t497
  store i64 116, ptr %t498
  %r499 = load i64, ptr %t498
  %r500 = call i64 @rt_err(i64 %r499)
  store i64 %r500, ptr %t501
  store i64 114, ptr %t502
  %r503 = load i64, ptr %t502
  %r504 = call i64 @rt_err(i64 %r503)
  store i64 %r504, ptr %t505
  store i64 105, ptr %t506
  %r507 = load i64, ptr %t506
  %r508 = call i64 @rt_err(i64 %r507)
  store i64 %r508, ptr %t509
  store i64 110, ptr %t510
  %r511 = load i64, ptr %t510
  %r512 = call i64 @rt_err(i64 %r511)
  store i64 %r512, ptr %t513
  store i64 103, ptr %t514
  %r515 = load i64, ptr %t514
  %r516 = call i64 @rt_err(i64 %r515)
  store i64 %r516, ptr %t517
  ret i64 0
}
define i64 @rt_m_drop_hook() {
entry:
  %t518 = alloca i64
  %t521 = alloca i64
  %t522 = alloca i64
  %t525 = alloca i64
  %t526 = alloca i64
  %t529 = alloca i64
  %t530 = alloca i64
  %t533 = alloca i64
  %t534 = alloca i64
  %t537 = alloca i64
  %t538 = alloca i64
  %t541 = alloca i64
  %t542 = alloca i64
  %t545 = alloca i64
  %t546 = alloca i64
  %t549 = alloca i64
  %t550 = alloca i64
  %t553 = alloca i64
  %t554 = alloca i64
  %t557 = alloca i64
  %t558 = alloca i64
  %t561 = alloca i64
  %t562 = alloca i64
  %t565 = alloca i64
  %t566 = alloca i64
  %t569 = alloca i64
  %t570 = alloca i64
  %t573 = alloca i64
  %t574 = alloca i64
  %t577 = alloca i64
  %t578 = alloca i64
  %t581 = alloca i64
  %t582 = alloca i64
  %t585 = alloca i64
  store i64 109, ptr %t518
  %r519 = load i64, ptr %t518
  %r520 = call i64 @rt_err(i64 %r519)
  store i64 %r520, ptr %t521
  store i64 105, ptr %t522
  %r523 = load i64, ptr %t522
  %r524 = call i64 @rt_err(i64 %r523)
  store i64 %r524, ptr %t525
  store i64 115, ptr %t526
  %r527 = load i64, ptr %t526
  %r528 = call i64 @rt_err(i64 %r527)
  store i64 %r528, ptr %t529
  store i64 115, ptr %t530
  %r531 = load i64, ptr %t530
  %r532 = call i64 @rt_err(i64 %r531)
  store i64 %r532, ptr %t533
  store i64 105, ptr %t534
  %r535 = load i64, ptr %t534
  %r536 = call i64 @rt_err(i64 %r535)
  store i64 %r536, ptr %t537
  store i64 110, ptr %t538
  %r539 = load i64, ptr %t538
  %r540 = call i64 @rt_err(i64 %r539)
  store i64 %r540, ptr %t541
  store i64 103, ptr %t542
  %r543 = load i64, ptr %t542
  %r544 = call i64 @rt_err(i64 %r543)
  store i64 %r544, ptr %t545
  store i64 32, ptr %t546
  %r547 = load i64, ptr %t546
  %r548 = call i64 @rt_err(i64 %r547)
  store i64 %r548, ptr %t549
  store i64 100, ptr %t550
  %r551 = load i64, ptr %t550
  %r552 = call i64 @rt_err(i64 %r551)
  store i64 %r552, ptr %t553
  store i64 114, ptr %t554
  %r555 = load i64, ptr %t554
  %r556 = call i64 @rt_err(i64 %r555)
  store i64 %r556, ptr %t557
  store i64 111, ptr %t558
  %r559 = load i64, ptr %t558
  %r560 = call i64 @rt_err(i64 %r559)
  store i64 %r560, ptr %t561
  store i64 112, ptr %t562
  %r563 = load i64, ptr %t562
  %r564 = call i64 @rt_err(i64 %r563)
  store i64 %r564, ptr %t565
  store i64 32, ptr %t566
  %r567 = load i64, ptr %t566
  %r568 = call i64 @rt_err(i64 %r567)
  store i64 %r568, ptr %t569
  store i64 104, ptr %t570
  %r571 = load i64, ptr %t570
  %r572 = call i64 @rt_err(i64 %r571)
  store i64 %r572, ptr %t573
  store i64 111, ptr %t574
  %r575 = load i64, ptr %t574
  %r576 = call i64 @rt_err(i64 %r575)
  store i64 %r576, ptr %t577
  store i64 111, ptr %t578
  %r579 = load i64, ptr %t578
  %r580 = call i64 @rt_err(i64 %r579)
  store i64 %r580, ptr %t581
  store i64 107, ptr %t582
  %r583 = load i64, ptr %t582
  %r584 = call i64 @rt_err(i64 %r583)
  store i64 %r584, ptr %t585
  ret i64 0
}
define i64 @rt_m_copy_hook() {
entry:
  %t586 = alloca i64
  %t589 = alloca i64
  %t590 = alloca i64
  %t593 = alloca i64
  %t594 = alloca i64
  %t597 = alloca i64
  %t598 = alloca i64
  %t601 = alloca i64
  %t602 = alloca i64
  %t605 = alloca i64
  %t606 = alloca i64
  %t609 = alloca i64
  %t610 = alloca i64
  %t613 = alloca i64
  %t614 = alloca i64
  %t617 = alloca i64
  %t618 = alloca i64
  %t621 = alloca i64
  %t622 = alloca i64
  %t625 = alloca i64
  %t626 = alloca i64
  %t629 = alloca i64
  %t630 = alloca i64
  %t633 = alloca i64
  %t634 = alloca i64
  %t637 = alloca i64
  %t638 = alloca i64
  %t641 = alloca i64
  %t642 = alloca i64
  %t645 = alloca i64
  %t646 = alloca i64
  %t649 = alloca i64
  %t650 = alloca i64
  %t653 = alloca i64
  store i64 109, ptr %t586
  %r587 = load i64, ptr %t586
  %r588 = call i64 @rt_err(i64 %r587)
  store i64 %r588, ptr %t589
  store i64 105, ptr %t590
  %r591 = load i64, ptr %t590
  %r592 = call i64 @rt_err(i64 %r591)
  store i64 %r592, ptr %t593
  store i64 115, ptr %t594
  %r595 = load i64, ptr %t594
  %r596 = call i64 @rt_err(i64 %r595)
  store i64 %r596, ptr %t597
  store i64 115, ptr %t598
  %r599 = load i64, ptr %t598
  %r600 = call i64 @rt_err(i64 %r599)
  store i64 %r600, ptr %t601
  store i64 105, ptr %t602
  %r603 = load i64, ptr %t602
  %r604 = call i64 @rt_err(i64 %r603)
  store i64 %r604, ptr %t605
  store i64 110, ptr %t606
  %r607 = load i64, ptr %t606
  %r608 = call i64 @rt_err(i64 %r607)
  store i64 %r608, ptr %t609
  store i64 103, ptr %t610
  %r611 = load i64, ptr %t610
  %r612 = call i64 @rt_err(i64 %r611)
  store i64 %r612, ptr %t613
  store i64 32, ptr %t614
  %r615 = load i64, ptr %t614
  %r616 = call i64 @rt_err(i64 %r615)
  store i64 %r616, ptr %t617
  store i64 99, ptr %t618
  %r619 = load i64, ptr %t618
  %r620 = call i64 @rt_err(i64 %r619)
  store i64 %r620, ptr %t621
  store i64 111, ptr %t622
  %r623 = load i64, ptr %t622
  %r624 = call i64 @rt_err(i64 %r623)
  store i64 %r624, ptr %t625
  store i64 112, ptr %t626
  %r627 = load i64, ptr %t626
  %r628 = call i64 @rt_err(i64 %r627)
  store i64 %r628, ptr %t629
  store i64 121, ptr %t630
  %r631 = load i64, ptr %t630
  %r632 = call i64 @rt_err(i64 %r631)
  store i64 %r632, ptr %t633
  store i64 32, ptr %t634
  %r635 = load i64, ptr %t634
  %r636 = call i64 @rt_err(i64 %r635)
  store i64 %r636, ptr %t637
  store i64 104, ptr %t638
  %r639 = load i64, ptr %t638
  %r640 = call i64 @rt_err(i64 %r639)
  store i64 %r640, ptr %t641
  store i64 111, ptr %t642
  %r643 = load i64, ptr %t642
  %r644 = call i64 @rt_err(i64 %r643)
  store i64 %r644, ptr %t645
  store i64 111, ptr %t646
  %r647 = load i64, ptr %t646
  %r648 = call i64 @rt_err(i64 %r647)
  store i64 %r648, ptr %t649
  store i64 107, ptr %t650
  %r651 = load i64, ptr %t650
  %r652 = call i64 @rt_err(i64 %r651)
  store i64 %r652, ptr %t653
  ret i64 0
}
define i64 @rt_m_vec_index() {
entry:
  %t654 = alloca i64
  %t657 = alloca i64
  %t658 = alloca i64
  %t661 = alloca i64
  %t662 = alloca i64
  %t665 = alloca i64
  %t666 = alloca i64
  %t669 = alloca i64
  %t670 = alloca i64
  %t673 = alloca i64
  %t674 = alloca i64
  %t677 = alloca i64
  %t678 = alloca i64
  %t681 = alloca i64
  %t682 = alloca i64
  %t685 = alloca i64
  %t686 = alloca i64
  %t689 = alloca i64
  %t690 = alloca i64
  %t693 = alloca i64
  %t694 = alloca i64
  %t697 = alloca i64
  %t698 = alloca i64
  %t701 = alloca i64
  %t702 = alloca i64
  %t705 = alloca i64
  %t706 = alloca i64
  %t709 = alloca i64
  %t710 = alloca i64
  %t713 = alloca i64
  %t714 = alloca i64
  %t717 = alloca i64
  %t718 = alloca i64
  %t721 = alloca i64
  %t722 = alloca i64
  %t725 = alloca i64
  %t726 = alloca i64
  %t729 = alloca i64
  %t730 = alloca i64
  %t733 = alloca i64
  %t734 = alloca i64
  %t737 = alloca i64
  %t738 = alloca i64
  %t741 = alloca i64
  store i64 118, ptr %t654
  %r655 = load i64, ptr %t654
  %r656 = call i64 @rt_err(i64 %r655)
  store i64 %r656, ptr %t657
  store i64 101, ptr %t658
  %r659 = load i64, ptr %t658
  %r660 = call i64 @rt_err(i64 %r659)
  store i64 %r660, ptr %t661
  store i64 99, ptr %t662
  %r663 = load i64, ptr %t662
  %r664 = call i64 @rt_err(i64 %r663)
  store i64 %r664, ptr %t665
  store i64 32, ptr %t666
  %r667 = load i64, ptr %t666
  %r668 = call i64 @rt_err(i64 %r667)
  store i64 %r668, ptr %t669
  store i64 105, ptr %t670
  %r671 = load i64, ptr %t670
  %r672 = call i64 @rt_err(i64 %r671)
  store i64 %r672, ptr %t673
  store i64 110, ptr %t674
  %r675 = load i64, ptr %t674
  %r676 = call i64 @rt_err(i64 %r675)
  store i64 %r676, ptr %t677
  store i64 100, ptr %t678
  %r679 = load i64, ptr %t678
  %r680 = call i64 @rt_err(i64 %r679)
  store i64 %r680, ptr %t681
  store i64 101, ptr %t682
  %r683 = load i64, ptr %t682
  %r684 = call i64 @rt_err(i64 %r683)
  store i64 %r684, ptr %t685
  store i64 120, ptr %t686
  %r687 = load i64, ptr %t686
  %r688 = call i64 @rt_err(i64 %r687)
  store i64 %r688, ptr %t689
  store i64 32, ptr %t690
  %r691 = load i64, ptr %t690
  %r692 = call i64 @rt_err(i64 %r691)
  store i64 %r692, ptr %t693
  store i64 111, ptr %t694
  %r695 = load i64, ptr %t694
  %r696 = call i64 @rt_err(i64 %r695)
  store i64 %r696, ptr %t697
  store i64 117, ptr %t698
  %r699 = load i64, ptr %t698
  %r700 = call i64 @rt_err(i64 %r699)
  store i64 %r700, ptr %t701
  store i64 116, ptr %t702
  %r703 = load i64, ptr %t702
  %r704 = call i64 @rt_err(i64 %r703)
  store i64 %r704, ptr %t705
  store i64 32, ptr %t706
  %r707 = load i64, ptr %t706
  %r708 = call i64 @rt_err(i64 %r707)
  store i64 %r708, ptr %t709
  store i64 111, ptr %t710
  %r711 = load i64, ptr %t710
  %r712 = call i64 @rt_err(i64 %r711)
  store i64 %r712, ptr %t713
  store i64 102, ptr %t714
  %r715 = load i64, ptr %t714
  %r716 = call i64 @rt_err(i64 %r715)
  store i64 %r716, ptr %t717
  store i64 32, ptr %t718
  %r719 = load i64, ptr %t718
  %r720 = call i64 @rt_err(i64 %r719)
  store i64 %r720, ptr %t721
  store i64 114, ptr %t722
  %r723 = load i64, ptr %t722
  %r724 = call i64 @rt_err(i64 %r723)
  store i64 %r724, ptr %t725
  store i64 97, ptr %t726
  %r727 = load i64, ptr %t726
  %r728 = call i64 @rt_err(i64 %r727)
  store i64 %r728, ptr %t729
  store i64 110, ptr %t730
  %r731 = load i64, ptr %t730
  %r732 = call i64 @rt_err(i64 %r731)
  store i64 %r732, ptr %t733
  store i64 103, ptr %t734
  %r735 = load i64, ptr %t734
  %r736 = call i64 @rt_err(i64 %r735)
  store i64 %r736, ptr %t737
  store i64 101, ptr %t738
  %r739 = load i64, ptr %t738
  %r740 = call i64 @rt_err(i64 %r739)
  store i64 %r740, ptr %t741
  ret i64 0
}
define i64 @rt_m_pop() {
entry:
  %t742 = alloca i64
  %t745 = alloca i64
  %t746 = alloca i64
  %t749 = alloca i64
  %t750 = alloca i64
  %t753 = alloca i64
  %t754 = alloca i64
  %t757 = alloca i64
  %t758 = alloca i64
  %t761 = alloca i64
  %t762 = alloca i64
  %t765 = alloca i64
  %t766 = alloca i64
  %t769 = alloca i64
  %t770 = alloca i64
  %t773 = alloca i64
  %t774 = alloca i64
  %t777 = alloca i64
  %t778 = alloca i64
  %t781 = alloca i64
  %t782 = alloca i64
  %t785 = alloca i64
  %t786 = alloca i64
  %t789 = alloca i64
  %t790 = alloca i64
  %t793 = alloca i64
  %t794 = alloca i64
  %t797 = alloca i64
  %t798 = alloca i64
  %t801 = alloca i64
  %t802 = alloca i64
  %t805 = alloca i64
  %t806 = alloca i64
  %t809 = alloca i64
  %t810 = alloca i64
  %t813 = alloca i64
  %t814 = alloca i64
  %t817 = alloca i64
  %t818 = alloca i64
  %t821 = alloca i64
  %t822 = alloca i64
  %t825 = alloca i64
  store i64 112, ptr %t742
  %r743 = load i64, ptr %t742
  %r744 = call i64 @rt_err(i64 %r743)
  store i64 %r744, ptr %t745
  store i64 111, ptr %t746
  %r747 = load i64, ptr %t746
  %r748 = call i64 @rt_err(i64 %r747)
  store i64 %r748, ptr %t749
  store i64 112, ptr %t750
  %r751 = load i64, ptr %t750
  %r752 = call i64 @rt_err(i64 %r751)
  store i64 %r752, ptr %t753
  store i64 32, ptr %t754
  %r755 = load i64, ptr %t754
  %r756 = call i64 @rt_err(i64 %r755)
  store i64 %r756, ptr %t757
  store i64 102, ptr %t758
  %r759 = load i64, ptr %t758
  %r760 = call i64 @rt_err(i64 %r759)
  store i64 %r760, ptr %t761
  store i64 114, ptr %t762
  %r763 = load i64, ptr %t762
  %r764 = call i64 @rt_err(i64 %r763)
  store i64 %r764, ptr %t765
  store i64 111, ptr %t766
  %r767 = load i64, ptr %t766
  %r768 = call i64 @rt_err(i64 %r767)
  store i64 %r768, ptr %t769
  store i64 109, ptr %t770
  %r771 = load i64, ptr %t770
  %r772 = call i64 @rt_err(i64 %r771)
  store i64 %r772, ptr %t773
  store i64 32, ptr %t774
  %r775 = load i64, ptr %t774
  %r776 = call i64 @rt_err(i64 %r775)
  store i64 %r776, ptr %t777
  store i64 101, ptr %t778
  %r779 = load i64, ptr %t778
  %r780 = call i64 @rt_err(i64 %r779)
  store i64 %r780, ptr %t781
  store i64 109, ptr %t782
  %r783 = load i64, ptr %t782
  %r784 = call i64 @rt_err(i64 %r783)
  store i64 %r784, ptr %t785
  store i64 112, ptr %t786
  %r787 = load i64, ptr %t786
  %r788 = call i64 @rt_err(i64 %r787)
  store i64 %r788, ptr %t789
  store i64 116, ptr %t790
  %r791 = load i64, ptr %t790
  %r792 = call i64 @rt_err(i64 %r791)
  store i64 %r792, ptr %t793
  store i64 121, ptr %t794
  %r795 = load i64, ptr %t794
  %r796 = call i64 @rt_err(i64 %r795)
  store i64 %r796, ptr %t797
  store i64 32, ptr %t798
  %r799 = load i64, ptr %t798
  %r800 = call i64 @rt_err(i64 %r799)
  store i64 %r800, ptr %t801
  store i64 118, ptr %t802
  %r803 = load i64, ptr %t802
  %r804 = call i64 @rt_err(i64 %r803)
  store i64 %r804, ptr %t805
  store i64 101, ptr %t806
  %r807 = load i64, ptr %t806
  %r808 = call i64 @rt_err(i64 %r807)
  store i64 %r808, ptr %t809
  store i64 99, ptr %t810
  %r811 = load i64, ptr %t810
  %r812 = call i64 @rt_err(i64 %r811)
  store i64 %r812, ptr %t813
  store i64 116, ptr %t814
  %r815 = load i64, ptr %t814
  %r816 = call i64 @rt_err(i64 %r815)
  store i64 %r816, ptr %t817
  store i64 111, ptr %t818
  %r819 = load i64, ptr %t818
  %r820 = call i64 @rt_err(i64 %r819)
  store i64 %r820, ptr %t821
  store i64 114, ptr %t822
  %r823 = load i64, ptr %t822
  %r824 = call i64 @rt_err(i64 %r823)
  store i64 %r824, ptr %t825
  ret i64 0
}
define i64 @rt_m_slice() {
entry:
  %t826 = alloca i64
  %t829 = alloca i64
  %t830 = alloca i64
  %t833 = alloca i64
  %t834 = alloca i64
  %t837 = alloca i64
  %t838 = alloca i64
  %t841 = alloca i64
  %t842 = alloca i64
  %t845 = alloca i64
  %t846 = alloca i64
  %t849 = alloca i64
  %t850 = alloca i64
  %t853 = alloca i64
  %t854 = alloca i64
  %t857 = alloca i64
  %t858 = alloca i64
  %t861 = alloca i64
  %t862 = alloca i64
  %t865 = alloca i64
  %t866 = alloca i64
  %t869 = alloca i64
  %t870 = alloca i64
  %t873 = alloca i64
  %t874 = alloca i64
  %t877 = alloca i64
  %t878 = alloca i64
  %t881 = alloca i64
  %t882 = alloca i64
  %t885 = alloca i64
  %t886 = alloca i64
  %t889 = alloca i64
  %t890 = alloca i64
  %t893 = alloca i64
  %t894 = alloca i64
  %t897 = alloca i64
  %t898 = alloca i64
  %t901 = alloca i64
  store i64 115, ptr %t826
  %r827 = load i64, ptr %t826
  %r828 = call i64 @rt_err(i64 %r827)
  store i64 %r828, ptr %t829
  store i64 108, ptr %t830
  %r831 = load i64, ptr %t830
  %r832 = call i64 @rt_err(i64 %r831)
  store i64 %r832, ptr %t833
  store i64 105, ptr %t834
  %r835 = load i64, ptr %t834
  %r836 = call i64 @rt_err(i64 %r835)
  store i64 %r836, ptr %t837
  store i64 99, ptr %t838
  %r839 = load i64, ptr %t838
  %r840 = call i64 @rt_err(i64 %r839)
  store i64 %r840, ptr %t841
  store i64 101, ptr %t842
  %r843 = load i64, ptr %t842
  %r844 = call i64 @rt_err(i64 %r843)
  store i64 %r844, ptr %t845
  store i64 32, ptr %t846
  %r847 = load i64, ptr %t846
  %r848 = call i64 @rt_err(i64 %r847)
  store i64 %r848, ptr %t849
  store i64 111, ptr %t850
  %r851 = load i64, ptr %t850
  %r852 = call i64 @rt_err(i64 %r851)
  store i64 %r852, ptr %t853
  store i64 117, ptr %t854
  %r855 = load i64, ptr %t854
  %r856 = call i64 @rt_err(i64 %r855)
  store i64 %r856, ptr %t857
  store i64 116, ptr %t858
  %r859 = load i64, ptr %t858
  %r860 = call i64 @rt_err(i64 %r859)
  store i64 %r860, ptr %t861
  store i64 32, ptr %t862
  %r863 = load i64, ptr %t862
  %r864 = call i64 @rt_err(i64 %r863)
  store i64 %r864, ptr %t865
  store i64 111, ptr %t866
  %r867 = load i64, ptr %t866
  %r868 = call i64 @rt_err(i64 %r867)
  store i64 %r868, ptr %t869
  store i64 102, ptr %t870
  %r871 = load i64, ptr %t870
  %r872 = call i64 @rt_err(i64 %r871)
  store i64 %r872, ptr %t873
  store i64 32, ptr %t874
  %r875 = load i64, ptr %t874
  %r876 = call i64 @rt_err(i64 %r875)
  store i64 %r876, ptr %t877
  store i64 98, ptr %t878
  %r879 = load i64, ptr %t878
  %r880 = call i64 @rt_err(i64 %r879)
  store i64 %r880, ptr %t881
  store i64 111, ptr %t882
  %r883 = load i64, ptr %t882
  %r884 = call i64 @rt_err(i64 %r883)
  store i64 %r884, ptr %t885
  store i64 117, ptr %t886
  %r887 = load i64, ptr %t886
  %r888 = call i64 @rt_err(i64 %r887)
  store i64 %r888, ptr %t889
  store i64 110, ptr %t890
  %r891 = load i64, ptr %t890
  %r892 = call i64 @rt_err(i64 %r891)
  store i64 %r892, ptr %t893
  store i64 100, ptr %t894
  %r895 = load i64, ptr %t894
  %r896 = call i64 @rt_err(i64 %r895)
  store i64 %r896, ptr %t897
  store i64 115, ptr %t898
  %r899 = load i64, ptr %t898
  %r900 = call i64 @rt_err(i64 %r899)
  store i64 %r900, ptr %t901
  ret i64 0
}
define i64 @rt_m_prefix() {
entry:
  call void @tr_panic_prefix()
  ret i64 0
}
define i64 @rt_m_stats_a() {
entry:
  %t902 = alloca i64
  %t905 = alloca i64
  %t906 = alloca i64
  %t909 = alloca i64
  %t910 = alloca i64
  %t913 = alloca i64
  %t914 = alloca i64
  %t917 = alloca i64
  %t918 = alloca i64
  %t921 = alloca i64
  %t922 = alloca i64
  %t925 = alloca i64
  %t926 = alloca i64
  %t929 = alloca i64
  %t930 = alloca i64
  %t933 = alloca i64
  %t934 = alloca i64
  %t937 = alloca i64
  %t938 = alloca i64
  %t941 = alloca i64
  %t942 = alloca i64
  %t945 = alloca i64
  %t946 = alloca i64
  %t949 = alloca i64
  %t950 = alloca i64
  %t953 = alloca i64
  %t954 = alloca i64
  %t957 = alloca i64
  %t958 = alloca i64
  %t961 = alloca i64
  %t962 = alloca i64
  %t965 = alloca i64
  %t966 = alloca i64
  %t969 = alloca i64
  %t970 = alloca i64
  %t973 = alloca i64
  %t974 = alloca i64
  %t977 = alloca i64
  %t978 = alloca i64
  %t981 = alloca i64
  %t982 = alloca i64
  %t985 = alloca i64
  %t986 = alloca i64
  %t989 = alloca i64
  %t990 = alloca i64
  %t993 = alloca i64
  %t994 = alloca i64
  %t997 = alloca i64
  %t998 = alloca i64
  %t1001 = alloca i64
  %t1002 = alloca i64
  %t1005 = alloca i64
  store i64 116, ptr %t902
  %r903 = load i64, ptr %t902
  %r904 = call i64 @rt_err(i64 %r903)
  store i64 %r904, ptr %t905
  store i64 114, ptr %t906
  %r907 = load i64, ptr %t906
  %r908 = call i64 @rt_err(i64 %r907)
  store i64 %r908, ptr %t909
  store i64 97, ptr %t910
  %r911 = load i64, ptr %t910
  %r912 = call i64 @rt_err(i64 %r911)
  store i64 %r912, ptr %t913
  store i64 105, ptr %t914
  %r915 = load i64, ptr %t914
  %r916 = call i64 @rt_err(i64 %r915)
  store i64 %r916, ptr %t917
  store i64 110, ptr %t918
  %r919 = load i64, ptr %t918
  %r920 = call i64 @rt_err(i64 %r919)
  store i64 %r920, ptr %t921
  store i64 45, ptr %t922
  %r923 = load i64, ptr %t922
  %r924 = call i64 @rt_err(i64 %r923)
  store i64 %r924, ptr %t925
  store i64 115, ptr %t926
  %r927 = load i64, ptr %t926
  %r928 = call i64 @rt_err(i64 %r927)
  store i64 %r928, ptr %t929
  store i64 116, ptr %t930
  %r931 = load i64, ptr %t930
  %r932 = call i64 @rt_err(i64 %r931)
  store i64 %r932, ptr %t933
  store i64 97, ptr %t934
  %r935 = load i64, ptr %t934
  %r936 = call i64 @rt_err(i64 %r935)
  store i64 %r936, ptr %t937
  store i64 116, ptr %t938
  %r939 = load i64, ptr %t938
  %r940 = call i64 @rt_err(i64 %r939)
  store i64 %r940, ptr %t941
  store i64 115, ptr %t942
  %r943 = load i64, ptr %t942
  %r944 = call i64 @rt_err(i64 %r943)
  store i64 %r944, ptr %t945
  store i64 58, ptr %t946
  %r947 = load i64, ptr %t946
  %r948 = call i64 @rt_err(i64 %r947)
  store i64 %r948, ptr %t949
  store i64 32, ptr %t950
  %r951 = load i64, ptr %t950
  %r952 = call i64 @rt_err(i64 %r951)
  store i64 %r952, ptr %t953
  store i64 108, ptr %t954
  %r955 = load i64, ptr %t954
  %r956 = call i64 @rt_err(i64 %r955)
  store i64 %r956, ptr %t957
  store i64 105, ptr %t958
  %r959 = load i64, ptr %t958
  %r960 = call i64 @rt_err(i64 %r959)
  store i64 %r960, ptr %t961
  store i64 118, ptr %t962
  %r963 = load i64, ptr %t962
  %r964 = call i64 @rt_err(i64 %r963)
  store i64 %r964, ptr %t965
  store i64 101, ptr %t966
  %r967 = load i64, ptr %t966
  %r968 = call i64 @rt_err(i64 %r967)
  store i64 %r968, ptr %t969
  store i64 32, ptr %t970
  %r971 = load i64, ptr %t970
  %r972 = call i64 @rt_err(i64 %r971)
  store i64 %r972, ptr %t973
  store i64 115, ptr %t974
  %r975 = load i64, ptr %t974
  %r976 = call i64 @rt_err(i64 %r975)
  store i64 %r976, ptr %t977
  store i64 116, ptr %t978
  %r979 = load i64, ptr %t978
  %r980 = call i64 @rt_err(i64 %r979)
  store i64 %r980, ptr %t981
  store i64 114, ptr %t982
  %r983 = load i64, ptr %t982
  %r984 = call i64 @rt_err(i64 %r983)
  store i64 %r984, ptr %t985
  store i64 105, ptr %t986
  %r987 = load i64, ptr %t986
  %r988 = call i64 @rt_err(i64 %r987)
  store i64 %r988, ptr %t989
  store i64 110, ptr %t990
  %r991 = load i64, ptr %t990
  %r992 = call i64 @rt_err(i64 %r991)
  store i64 %r992, ptr %t993
  store i64 103, ptr %t994
  %r995 = load i64, ptr %t994
  %r996 = call i64 @rt_err(i64 %r995)
  store i64 %r996, ptr %t997
  store i64 115, ptr %t998
  %r999 = load i64, ptr %t998
  %r1000 = call i64 @rt_err(i64 %r999)
  store i64 %r1000, ptr %t1001
  store i64 61, ptr %t1002
  %r1003 = load i64, ptr %t1002
  %r1004 = call i64 @rt_err(i64 %r1003)
  store i64 %r1004, ptr %t1005
  ret i64 0
}
define i64 @rt_m_stats_b() {
entry:
  %t1006 = alloca i64
  %t1009 = alloca i64
  %t1010 = alloca i64
  %t1013 = alloca i64
  %t1014 = alloca i64
  %t1017 = alloca i64
  %t1018 = alloca i64
  %t1021 = alloca i64
  %t1022 = alloca i64
  %t1025 = alloca i64
  %t1026 = alloca i64
  %t1029 = alloca i64
  store i64 32, ptr %t1006
  %r1007 = load i64, ptr %t1006
  %r1008 = call i64 @rt_err(i64 %r1007)
  store i64 %r1008, ptr %t1009
  store i64 118, ptr %t1010
  %r1011 = load i64, ptr %t1010
  %r1012 = call i64 @rt_err(i64 %r1011)
  store i64 %r1012, ptr %t1013
  store i64 101, ptr %t1014
  %r1015 = load i64, ptr %t1014
  %r1016 = call i64 @rt_err(i64 %r1015)
  store i64 %r1016, ptr %t1017
  store i64 99, ptr %t1018
  %r1019 = load i64, ptr %t1018
  %r1020 = call i64 @rt_err(i64 %r1019)
  store i64 %r1020, ptr %t1021
  store i64 115, ptr %t1022
  %r1023 = load i64, ptr %t1022
  %r1024 = call i64 @rt_err(i64 %r1023)
  store i64 %r1024, ptr %t1025
  store i64 61, ptr %t1026
  %r1027 = load i64, ptr %t1026
  %r1028 = call i64 @rt_err(i64 %r1027)
  store i64 %r1028, ptr %t1029
  ret i64 0
}
define i64 @rt_m_stats_c() {
entry:
  %t1030 = alloca i64
  %t1033 = alloca i64
  %t1034 = alloca i64
  %t1037 = alloca i64
  %t1038 = alloca i64
  %t1041 = alloca i64
  %t1042 = alloca i64
  %t1045 = alloca i64
  %t1046 = alloca i64
  %t1049 = alloca i64
  %t1050 = alloca i64
  %t1053 = alloca i64
  %t1054 = alloca i64
  %t1057 = alloca i64
  store i64 32, ptr %t1030
  %r1031 = load i64, ptr %t1030
  %r1032 = call i64 @rt_err(i64 %r1031)
  store i64 %r1032, ptr %t1033
  store i64 98, ptr %t1034
  %r1035 = load i64, ptr %t1034
  %r1036 = call i64 @rt_err(i64 %r1035)
  store i64 %r1036, ptr %t1037
  store i64 111, ptr %t1038
  %r1039 = load i64, ptr %t1038
  %r1040 = call i64 @rt_err(i64 %r1039)
  store i64 %r1040, ptr %t1041
  store i64 120, ptr %t1042
  %r1043 = load i64, ptr %t1042
  %r1044 = call i64 @rt_err(i64 %r1043)
  store i64 %r1044, ptr %t1045
  store i64 101, ptr %t1046
  %r1047 = load i64, ptr %t1046
  %r1048 = call i64 @rt_err(i64 %r1047)
  store i64 %r1048, ptr %t1049
  store i64 115, ptr %t1050
  %r1051 = load i64, ptr %t1050
  %r1052 = call i64 @rt_err(i64 %r1051)
  store i64 %r1052, ptr %t1053
  store i64 61, ptr %t1054
  %r1055 = load i64, ptr %t1054
  %r1056 = call i64 @rt_err(i64 %r1055)
  store i64 %r1056, ptr %t1057
  ret i64 0
}
define i64 @rt_m_stats_d() {
entry:
  %t1058 = alloca i64
  %t1061 = alloca i64
  %t1062 = alloca i64
  %t1065 = alloca i64
  %t1066 = alloca i64
  %t1069 = alloca i64
  %t1070 = alloca i64
  %t1073 = alloca i64
  %t1074 = alloca i64
  %t1077 = alloca i64
  %t1078 = alloca i64
  %t1081 = alloca i64
  %t1082 = alloca i64
  %t1085 = alloca i64
  %t1086 = alloca i64
  %t1089 = alloca i64
  %t1090 = alloca i64
  %t1093 = alloca i64
  %t1094 = alloca i64
  %t1097 = alloca i64
  %t1098 = alloca i64
  %t1101 = alloca i64
  %t1102 = alloca i64
  %t1105 = alloca i64
  %t1106 = alloca i64
  %t1109 = alloca i64
  %t1110 = alloca i64
  %t1113 = alloca i64
  store i64 32, ptr %t1058
  %r1059 = load i64, ptr %t1058
  %r1060 = call i64 @rt_err(i64 %r1059)
  store i64 %r1060, ptr %t1061
  store i64 104, ptr %t1062
  %r1063 = load i64, ptr %t1062
  %r1064 = call i64 @rt_err(i64 %r1063)
  store i64 %r1064, ptr %t1065
  store i64 105, ptr %t1066
  %r1067 = load i64, ptr %t1066
  %r1068 = call i64 @rt_err(i64 %r1067)
  store i64 %r1068, ptr %t1069
  store i64 103, ptr %t1070
  %r1071 = load i64, ptr %t1070
  %r1072 = call i64 @rt_err(i64 %r1071)
  store i64 %r1072, ptr %t1073
  store i64 104, ptr %t1074
  %r1075 = load i64, ptr %t1074
  %r1076 = call i64 @rt_err(i64 %r1075)
  store i64 %r1076, ptr %t1077
  store i64 32, ptr %t1078
  %r1079 = load i64, ptr %t1078
  %r1080 = call i64 @rt_err(i64 %r1079)
  store i64 %r1080, ptr %t1081
  store i64 115, ptr %t1082
  %r1083 = load i64, ptr %t1082
  %r1084 = call i64 @rt_err(i64 %r1083)
  store i64 %r1084, ptr %t1085
  store i64 116, ptr %t1086
  %r1087 = load i64, ptr %t1086
  %r1088 = call i64 @rt_err(i64 %r1087)
  store i64 %r1088, ptr %t1089
  store i64 114, ptr %t1090
  %r1091 = load i64, ptr %t1090
  %r1092 = call i64 @rt_err(i64 %r1091)
  store i64 %r1092, ptr %t1093
  store i64 105, ptr %t1094
  %r1095 = load i64, ptr %t1094
  %r1096 = call i64 @rt_err(i64 %r1095)
  store i64 %r1096, ptr %t1097
  store i64 110, ptr %t1098
  %r1099 = load i64, ptr %t1098
  %r1100 = call i64 @rt_err(i64 %r1099)
  store i64 %r1100, ptr %t1101
  store i64 103, ptr %t1102
  %r1103 = load i64, ptr %t1102
  %r1104 = call i64 @rt_err(i64 %r1103)
  store i64 %r1104, ptr %t1105
  store i64 115, ptr %t1106
  %r1107 = load i64, ptr %t1106
  %r1108 = call i64 @rt_err(i64 %r1107)
  store i64 %r1108, ptr %t1109
  store i64 61, ptr %t1110
  %r1111 = load i64, ptr %t1110
  %r1112 = call i64 @rt_err(i64 %r1111)
  store i64 %r1112, ptr %t1113
  ret i64 0
}
define i64 @rt_err_cstr(i64 %a68) {
entry:
  %t1114 = alloca i64
  %t1116 = alloca i64
  %t1118 = alloca i64
  %t1122 = alloca i64
  %t1125 = alloca i64
  %t1127 = alloca i64
  %t1129 = alloca i64
  %t1130 = alloca i64
  %t1135 = alloca i64
  %t1138 = alloca i64
  %t1144 = alloca i64
  %t1147 = alloca i64
  %t1148 = alloca i64
  %t1152 = alloca i64
  store i64 %a68, ptr %t1114
  %r1115 = load i64, ptr %t1114
  store i64 %r1115, ptr %t1116
  %r1117 = load i64, ptr %t1116
  store i64 %r1117, ptr %t1118
  br label %L1119
L1119:
  %r1121 = load i64, ptr %t1118
  store i64 %r1121, ptr %t1122
  %r1123 = load i64, ptr %t1122
  %r1124 = call i64 @rt_peek8(i64 %r1123)
  store i64 %r1124, ptr %t1125
  %r1126 = load i64, ptr %t1125
  store i64 %r1126, ptr %t1127
  %r1128 = load i64, ptr %t1127
  store i64 %r1128, ptr %t1129
  store i64 0, ptr %t1130
  %r1131 = load i64, ptr %t1129
  %r1132 = load i64, ptr %t1130
  %r1133 = icmp eq i64 %r1131, %r1132
  %r1134 = zext i1 %r1133 to i64
  store i64 %r1134, ptr %t1135
  %r1136 = load i64, ptr %t1135
  %r1137 = icmp ne i64 %r1136, 0
  store i64 zeroinitializer, ptr %t1138
  br i1 %r1137, label %L1139, label %L1141
L1139:
  br label %L1120
L1142:
  store i64 0, ptr %t1138
  br label %L1141
L1141:
  %r1143 = load i64, ptr %t1127
  store i64 %r1143, ptr %t1144
  %r1145 = load i64, ptr %t1144
  %r1146 = call i64 @rt_err(i64 %r1145)
  store i64 %r1146, ptr %t1147
  store i64 1, ptr %t1148
  %r1149 = load i64, ptr %t1118
  %r1150 = load i64, ptr %t1148
  %r1151 = call i64 @rt_wadd(i64 %r1149, i64 %r1150, i64 7)
  store i64 %r1151, ptr %t1152
  %r1153 = load i64, ptr %t1152
  store i64 %r1153, ptr %t1118
  br label %L1119
L1120:
  ret i64 0
}
define i64 @rt_err_int(i64 %a69) {
entry:
  %t1154 = alloca i64
  %t1156 = alloca i64
  %t1157 = alloca i64
  %t1162 = alloca i64
  %t1169 = alloca i64
  %t1172 = alloca i64
  %t1174 = alloca i64
  %t1175 = alloca i64
  %t1180 = alloca i64
  %t1188 = alloca i64
  %t1189 = alloca i64
  %t1193 = alloca i64
  %t1196 = alloca i64
  %t1183 = alloca i64
  %t1197 = alloca i64
  %t1199 = alloca i64
  %t1200 = alloca i64
  %t1204 = alloca i64
  %t1208 = alloca i64
  %t1211 = alloca i64
  %t1165 = alloca i64
  %t1214 = alloca i64
  %t1215 = alloca i64
  %t1220 = alloca i64
  %t1228 = alloca i64
  %t1229 = alloca i64
  %t1233 = alloca i64
  %t1236 = alloca i64
  %t1223 = alloca i64
  %t1237 = alloca i64
  %t1239 = alloca i64
  %t1240 = alloca i64
  %t1244 = alloca i64
  %t1248 = alloca i64
  %t1251 = alloca i64
  store i64 %a69, ptr %t1154
  %r1155 = load i64, ptr %t1154
  store i64 %r1155, ptr %t1156
  store i64 0, ptr %t1157
  %r1158 = load i64, ptr %t1156
  %r1159 = load i64, ptr %t1157
  %r1160 = icmp slt i64 %r1158, %r1159
  %r1161 = zext i1 %r1160 to i64
  store i64 %r1161, ptr %t1162
  %r1163 = load i64, ptr %t1162
  %r1164 = icmp ne i64 %r1163, 0
  store i64 zeroinitializer, ptr %t1165
  br i1 %r1164, label %L1166, label %L1168
L1166:
  store i64 45, ptr %t1169
  %r1170 = load i64, ptr %t1169
  %r1171 = call i64 @rt_err(i64 %r1170)
  store i64 %r1171, ptr %t1172
  %r1173 = load i64, ptr %t1154
  store i64 %r1173, ptr %t1174
  store i64 -10, ptr %t1175
  %r1176 = load i64, ptr %t1174
  %r1177 = load i64, ptr %t1175
  %r1178 = icmp sle i64 %r1176, %r1177
  %r1179 = zext i1 %r1178 to i64
  store i64 %r1179, ptr %t1180
  %r1181 = load i64, ptr %t1180
  %r1182 = icmp ne i64 %r1181, 0
  store i64 zeroinitializer, ptr %t1183
  br i1 %r1182, label %L1184, label %L1186
L1184:
  %r1187 = load i64, ptr %t1154
  store i64 %r1187, ptr %t1188
  store i64 10, ptr %t1189
  %r1190 = load i64, ptr %t1188
  %r1191 = load i64, ptr %t1189
  %r1192 = call i64 @rt_wquotient(i64 %r1190, i64 %r1191, i64 7)
  store i64 %r1192, ptr %t1193
  %r1194 = load i64, ptr %t1193
  %r1195 = call i64 @rt_err_digits_neg(i64 %r1194)
  store i64 %r1195, ptr %t1196
  store i64 0, ptr %t1183
  br label %L1186
L1186:
  store i64 48, ptr %t1197
  %r1198 = load i64, ptr %t1154
  store i64 %r1198, ptr %t1199
  store i64 10, ptr %t1200
  %r1201 = load i64, ptr %t1199
  %r1202 = load i64, ptr %t1200
  %r1203 = call i64 @rt_wremainder(i64 %r1201, i64 %r1202, i64 7)
  store i64 %r1203, ptr %t1204
  %r1205 = load i64, ptr %t1197
  %r1206 = load i64, ptr %t1204
  %r1207 = call i64 @rt_wsub(i64 %r1205, i64 %r1206, i64 7)
  store i64 %r1207, ptr %t1208
  %r1209 = load i64, ptr %t1208
  %r1210 = call i64 @rt_err(i64 %r1209)
  store i64 %r1210, ptr %t1211
  ret i64 0
L1212:
  store i64 0, ptr %t1165
  br label %L1168
L1168:
  %r1213 = load i64, ptr %t1154
  store i64 %r1213, ptr %t1214
  store i64 10, ptr %t1215
  %r1216 = load i64, ptr %t1214
  %r1217 = load i64, ptr %t1215
  %r1218 = icmp sge i64 %r1216, %r1217
  %r1219 = zext i1 %r1218 to i64
  store i64 %r1219, ptr %t1220
  %r1221 = load i64, ptr %t1220
  %r1222 = icmp ne i64 %r1221, 0
  store i64 zeroinitializer, ptr %t1223
  br i1 %r1222, label %L1224, label %L1226
L1224:
  %r1227 = load i64, ptr %t1154
  store i64 %r1227, ptr %t1228
  store i64 10, ptr %t1229
  %r1230 = load i64, ptr %t1228
  %r1231 = load i64, ptr %t1229
  %r1232 = call i64 @rt_wquotient(i64 %r1230, i64 %r1231, i64 7)
  store i64 %r1232, ptr %t1233
  %r1234 = load i64, ptr %t1233
  %r1235 = call i64 @rt_err_int(i64 %r1234)
  store i64 %r1235, ptr %t1236
  store i64 0, ptr %t1223
  br label %L1226
L1226:
  store i64 48, ptr %t1237
  %r1238 = load i64, ptr %t1154
  store i64 %r1238, ptr %t1239
  store i64 10, ptr %t1240
  %r1241 = load i64, ptr %t1239
  %r1242 = load i64, ptr %t1240
  %r1243 = call i64 @rt_wremainder(i64 %r1241, i64 %r1242, i64 7)
  store i64 %r1243, ptr %t1244
  %r1245 = load i64, ptr %t1237
  %r1246 = load i64, ptr %t1244
  %r1247 = call i64 @rt_wadd(i64 %r1245, i64 %r1246, i64 7)
  store i64 %r1247, ptr %t1248
  %r1249 = load i64, ptr %t1248
  %r1250 = call i64 @rt_err(i64 %r1249)
  store i64 %r1250, ptr %t1251
  ret i64 0
}
define i64 @rt_err_digits_neg(i64 %a70) {
entry:
  %t1252 = alloca i64
  %t1254 = alloca i64
  %t1255 = alloca i64
  %t1260 = alloca i64
  %t1268 = alloca i64
  %t1269 = alloca i64
  %t1273 = alloca i64
  %t1276 = alloca i64
  %t1263 = alloca i64
  %t1277 = alloca i64
  %t1279 = alloca i64
  %t1280 = alloca i64
  %t1284 = alloca i64
  %t1288 = alloca i64
  %t1291 = alloca i64
  store i64 %a70, ptr %t1252
  %r1253 = load i64, ptr %t1252
  store i64 %r1253, ptr %t1254
  store i64 -10, ptr %t1255
  %r1256 = load i64, ptr %t1254
  %r1257 = load i64, ptr %t1255
  %r1258 = icmp sle i64 %r1256, %r1257
  %r1259 = zext i1 %r1258 to i64
  store i64 %r1259, ptr %t1260
  %r1261 = load i64, ptr %t1260
  %r1262 = icmp ne i64 %r1261, 0
  store i64 zeroinitializer, ptr %t1263
  br i1 %r1262, label %L1264, label %L1266
L1264:
  %r1267 = load i64, ptr %t1252
  store i64 %r1267, ptr %t1268
  store i64 10, ptr %t1269
  %r1270 = load i64, ptr %t1268
  %r1271 = load i64, ptr %t1269
  %r1272 = call i64 @rt_wquotient(i64 %r1270, i64 %r1271, i64 7)
  store i64 %r1272, ptr %t1273
  %r1274 = load i64, ptr %t1273
  %r1275 = call i64 @rt_err_digits_neg(i64 %r1274)
  store i64 %r1275, ptr %t1276
  store i64 0, ptr %t1263
  br label %L1266
L1266:
  store i64 48, ptr %t1277
  %r1278 = load i64, ptr %t1252
  store i64 %r1278, ptr %t1279
  store i64 10, ptr %t1280
  %r1281 = load i64, ptr %t1279
  %r1282 = load i64, ptr %t1280
  %r1283 = call i64 @rt_wremainder(i64 %r1281, i64 %r1282, i64 7)
  store i64 %r1283, ptr %t1284
  %r1285 = load i64, ptr %t1277
  %r1286 = load i64, ptr %t1284
  %r1287 = call i64 @rt_wsub(i64 %r1285, i64 %r1286, i64 7)
  store i64 %r1287, ptr %t1288
  %r1289 = load i64, ptr %t1288
  %r1290 = call i64 @rt_err(i64 %r1289)
  store i64 %r1290, ptr %t1291
  ret i64 0
}
define i64 @rt_die() {
entry:
  %t1292 = alloca i64
  %t1295 = alloca i64
  %t1296 = alloca i64
  %t1299 = alloca i64
  %t1300 = alloca i64
  store i64 10, ptr %t1292
  %r1293 = load i64, ptr %t1292
  %r1294 = call i64 @rt_err(i64 %r1293)
  store i64 %r1294, ptr %t1295
  store i64 101, ptr %t1296
  %r1297 = load i64, ptr %t1296
  %r1298 = call i64 @rt_quit(i64 %r1297)
  store i64 %r1298, ptr %t1299
  store i64 0, ptr %t1300
  %r1301 = load i64, ptr %t1300
  ret i64 %r1301
}
define i64 @rt_panic_train(i64 %a71) {
entry:
  %t1302 = alloca i64
  %t1304 = alloca i64
  %t1306 = alloca i64
  %t1309 = alloca i64
  %t1311 = alloca i64
  store i64 %a71, ptr %t1302
  %r1303 = call i64 @rt_m_prefix()
  store i64 %r1303, ptr %t1304
  %r1305 = load i64, ptr %t1302
  store i64 %r1305, ptr %t1306
  %r1307 = load i64, ptr %t1306
  %r1308 = call i64 @rt_err_cstr(i64 %r1307)
  store i64 %r1308, ptr %t1309
  %r1310 = call i64 @rt_die()
  store i64 %r1310, ptr %t1311
  %r1312 = load i64, ptr %t1311
  ret i64 %r1312
}
define i64 @rt_demand(i64 %a72,i64 %a73) {
entry:
  %t1313 = alloca i64
  %t1314 = alloca i64
  %t1316 = alloca i64
  %t1317 = alloca i64
  %t1322 = alloca i64
  %t1329 = alloca i64
  %t1325 = alloca i64
  %t1333 = alloca i64
  %t1336 = alloca i64
  store i64 %a72, ptr %t1313
  store i64 %a73, ptr %t1314
  %r1315 = load i64, ptr %t1313
  store i64 %r1315, ptr %t1316
  store i64 0, ptr %t1317
  %r1318 = load i64, ptr %t1316
  %r1319 = load i64, ptr %t1317
  %r1320 = icmp ne i64 %r1318, %r1319
  %r1321 = zext i1 %r1320 to i64
  store i64 %r1321, ptr %t1322
  %r1323 = load i64, ptr %t1322
  %r1324 = icmp ne i64 %r1323, 0
  store i64 zeroinitializer, ptr %t1325
  br i1 %r1324, label %L1326, label %L1328
L1326:
  store i64 0, ptr %t1329
  %r1330 = load i64, ptr %t1329
  ret i64 %r1330
L1331:
  store i64 0, ptr %t1325
  br label %L1328
L1328:
  %r1332 = load i64, ptr %t1314
  store i64 %r1332, ptr %t1333
  %r1334 = load i64, ptr %t1333
  %r1335 = call i64 @rt_panic_train(i64 %r1334)
  store i64 %r1335, ptr %t1336
  %r1337 = load i64, ptr %t1336
  ret i64 %r1337
}
define i64 @rt_sv_fail() {
entry:
  %t1339 = alloca i64
  %t1341 = alloca i64
  %t1343 = alloca i64
  %r1338 = call i64 @rt_m_prefix()
  store i64 %r1338, ptr %t1339
  %r1340 = call i64 @rt_m_alloc()
  store i64 %r1340, ptr %t1341
  %r1342 = call i64 @rt_die()
  store i64 %r1342, ptr %t1343
  %r1344 = load i64, ptr %t1343
  ret i64 %r1344
}
define i64 @rt_max_word() {
entry:
  %t1345 = alloca i64
  store i64 9223372036854775807, ptr %t1345
  %r1346 = load i64, ptr %t1345
  ret i64 %r1346
}
define i64 @rt_grown_cap(i64 %a74,i64 %a75,i64 %a76) {
entry:
  %t1347 = alloca i64
  %t1348 = alloca i64
  %t1349 = alloca i64
  %t1351 = alloca i64
  %t1353 = alloca i64
  %t1355 = alloca i64
  %t1357 = alloca i64
  %t1362 = alloca i64
  %t1370 = alloca i64
  %t1365 = alloca i64
  %t1376 = alloca i64
  %t1378 = alloca i64
  %t1383 = alloca i64
  %t1387 = alloca i64
  %t1389 = alloca i64
  %t1390 = alloca i64
  %t1394 = alloca i64
  %t1399 = alloca i64
  %t1407 = alloca i64
  %t1402 = alloca i64
  %t1408 = alloca i64
  %t1412 = alloca i64
  %t1415 = alloca i64
  store i64 %a74, ptr %t1347
  store i64 %a75, ptr %t1348
  store i64 %a76, ptr %t1349
  %r1350 = load i64, ptr %t1347
  store i64 %r1350, ptr %t1351
  %r1352 = load i64, ptr %t1351
  store i64 %r1352, ptr %t1353
  %r1354 = load i64, ptr %t1353
  store i64 %r1354, ptr %t1355
  %r1356 = load i64, ptr %t1349
  store i64 %r1356, ptr %t1357
  %r1358 = load i64, ptr %t1355
  %r1359 = load i64, ptr %t1357
  %r1360 = icmp slt i64 %r1358, %r1359
  %r1361 = zext i1 %r1360 to i64
  store i64 %r1361, ptr %t1362
  %r1363 = load i64, ptr %t1362
  %r1364 = icmp ne i64 %r1363, 0
  store i64 zeroinitializer, ptr %t1365
  br i1 %r1364, label %L1366, label %L1368
L1366:
  %r1369 = load i64, ptr %t1349
  store i64 %r1369, ptr %t1370
  %r1371 = load i64, ptr %t1370
  store i64 %r1371, ptr %t1353
  store i64 0, ptr %t1365
  br label %L1368
L1368:
  br label %L1372
L1372:
  %r1375 = load i64, ptr %t1353
  store i64 %r1375, ptr %t1376
  %r1377 = load i64, ptr %t1348
  store i64 %r1377, ptr %t1378
  %r1379 = load i64, ptr %t1376
  %r1380 = load i64, ptr %t1378
  %r1381 = icmp slt i64 %r1379, %r1380
  %r1382 = zext i1 %r1381 to i64
  store i64 %r1382, ptr %t1383
  %r1384 = load i64, ptr %t1383
  %r1385 = icmp ne i64 %r1384, 0
  br i1 %r1385, label %L1373, label %L1374
L1373:
  %r1386 = load i64, ptr %t1353
  store i64 %r1386, ptr %t1387
  %r1388 = call i64 @rt_max_word()
  store i64 %r1388, ptr %t1389
  store i64 2, ptr %t1390
  %r1391 = load i64, ptr %t1389
  %r1392 = load i64, ptr %t1390
  %r1393 = call i64 @rt_wquotient(i64 %r1391, i64 %r1392, i64 7)
  store i64 %r1393, ptr %t1394
  %r1395 = load i64, ptr %t1387
  %r1396 = load i64, ptr %t1394
  %r1397 = icmp sgt i64 %r1395, %r1396
  %r1398 = zext i1 %r1397 to i64
  store i64 %r1398, ptr %t1399
  %r1400 = load i64, ptr %t1399
  %r1401 = icmp ne i64 %r1400, 0
  store i64 zeroinitializer, ptr %t1402
  br i1 %r1401, label %L1403, label %L1405
L1403:
  %r1406 = call i64 @rt_sv_fail()
  store i64 %r1406, ptr %t1407
  store i64 0, ptr %t1402
  br label %L1405
L1405:
  store i64 2, ptr %t1408
  %r1409 = load i64, ptr %t1353
  %r1410 = load i64, ptr %t1408
  %r1411 = call i64 @rt_wmul(i64 %r1409, i64 %r1410, i64 7)
  store i64 %r1411, ptr %t1412
  %r1413 = load i64, ptr %t1412
  store i64 %r1413, ptr %t1353
  br label %L1372
L1374:
  %r1414 = load i64, ptr %t1353
  store i64 %r1414, ptr %t1415
  %r1416 = load i64, ptr %t1415
  ret i64 %r1416
}
define i64 @rt_resize(i64 %a77,i64 %a78) {
entry:
  %t1417 = alloca i64
  %t1418 = alloca i64
  %t1420 = alloca i64
  %t1423 = alloca i64
  %t1428 = alloca i64
  %t1430 = alloca i64
  %t1432 = alloca i64
  %t1433 = alloca i64
  %t1438 = alloca i64
  %t1446 = alloca i64
  %t1441 = alloca i64
  %t1448 = alloca i64
  store i64 %a77, ptr %t1417
  store i64 %a78, ptr %t1418
  %r1419 = load i64, ptr %t1417
  store i64 %r1419, ptr %t1420
  %r1421 = load i64, ptr %t1420
  %r1422 = load i64, ptr %t1418
  store i64 %r1422, ptr %t1423
  %r1424 = load i64, ptr %t1423
  %r1425 = load i64, ptr %t1420
  %r1426 = load i64, ptr %t1423
  %r1427 = call i64 @realloc(i64 %r1425, i64 %r1426)
  store i64 %r1427, ptr %t1428
  %r1429 = load i64, ptr %t1428
  store i64 %r1429, ptr %t1430
  %r1431 = load i64, ptr %t1430
  store i64 %r1431, ptr %t1432
  store i64 0, ptr %t1433
  %r1434 = load i64, ptr %t1432
  %r1435 = load i64, ptr %t1433
  %r1436 = icmp eq i64 %r1434, %r1435
  %r1437 = zext i1 %r1436 to i64
  store i64 %r1437, ptr %t1438
  %r1439 = load i64, ptr %t1438
  %r1440 = icmp ne i64 %r1439, 0
  store i64 zeroinitializer, ptr %t1441
  br i1 %r1440, label %L1442, label %L1444
L1442:
  %r1445 = call i64 @rt_sv_fail()
  store i64 %r1445, ptr %t1446
  store i64 0, ptr %t1441
  br label %L1444
L1444:
  %r1447 = load i64, ptr %t1430
  store i64 %r1447, ptr %t1448
  %r1449 = load i64, ptr %t1448
  ret i64 %r1449
}
define i64 @rt_s_slot(i64 %a79) {
entry:
  %t1450 = alloca i64
  %t1451 = alloca i64
  %t1454 = alloca i64
  %t1457 = alloca i64
  %t1459 = alloca i64
  %t1462 = alloca i64
  store i64 %a79, ptr %t1450
  store i64 0, ptr %t1451
  %r1452 = load i64, ptr %t1451
  %r1453 = call i64 @rt_st(i64 %r1452)
  store i64 %r1453, ptr %t1454
  %r1455 = load i64, ptr %t1454
  %r1456 = load i64, ptr %t1450
  store i64 %r1456, ptr %t1457
  %r1458 = load i64, ptr %t1457
  store i64 24, ptr %t1459
  %r1460 = load i64, ptr %t1459
  %r1461 = call i64 @rt_slot(i64 %r1455,i64 %r1458,i64 %r1460)
  store i64 %r1461, ptr %t1462
  %r1463 = load i64, ptr %t1462
  ret i64 %r1463
}
define i64 @rt_sv_handle() {
entry:
  %t1464 = alloca i64
  %t1466 = alloca i64
  %t1469 = alloca i64
  %t1470 = alloca i64
  %t1474 = alloca i64
  %t1477 = alloca i64
  %t1478 = alloca i64
  %t1481 = alloca i64
  %t1482 = alloca i64
  %t1486 = alloca i64
  %t1488 = alloca i64
  %t1490 = alloca i64
  %t1491 = alloca i64
  %t1496 = alloca i64
  %t1504 = alloca i64
  %t1507 = alloca i64
  %t1509 = alloca i64
  %t1510 = alloca i64
  %t1513 = alloca i64
  %t1516 = alloca i64
  %t1517 = alloca i64
  %t1521 = alloca i64
  %t1524 = alloca i64
  %t1526 = alloca i64
  %t1528 = alloca i64
  %t1531 = alloca i64
  %t1533 = alloca i64
  %t1535 = alloca i64
  %t1538 = alloca i64
  %t1540 = alloca i64
  %t1543 = alloca i64
  %t1545 = alloca i64
  %t1547 = alloca i64
  %t1550 = alloca i64
  %t1552 = alloca i64
  %t1555 = alloca i64
  %t1557 = alloca i64
  %t1499 = alloca i64
  %t1560 = alloca i64
  %t1563 = alloca i64
  %t1564 = alloca i64
  %t1567 = alloca i64
  %t1572 = alloca i64
  %t1579 = alloca i64
  %t1582 = alloca i64
  %t1583 = alloca i64
  %t1587 = alloca i64
  %t1589 = alloca i64
  %t1590 = alloca i64
  %t1593 = alloca i64
  %t1594 = alloca i64
  %t1599 = alloca i64
  %t1606 = alloca i64
  %t1602 = alloca i64
  %t1609 = alloca i64
  %t1611 = alloca i64
  %t1612 = alloca i64
  %t1616 = alloca i64
  %t1621 = alloca i64
  %t1629 = alloca i64
  %t1624 = alloca i64
  %t1630 = alloca i64
  %t1632 = alloca i64
  %t1635 = alloca i64
  %t1638 = alloca i64
  %t1639 = alloca i64
  %t1643 = alloca i64
  %t1646 = alloca i64
  %t1649 = alloca i64
  %t1650 = alloca i64
  %t1653 = alloca i64
  %t1656 = alloca i64
  %t1575 = alloca i64
  %t1657 = alloca i64
  %t1660 = alloca i64
  %t1662 = alloca i64
  %t1664 = alloca i64
  %t1667 = alloca i64
  %t1669 = alloca i64
  %t1671 = alloca i64
  %t1673 = alloca i64
  %t1676 = alloca i64
  %t1678 = alloca i64
  %t1680 = alloca i64
  %t1683 = alloca i64
  %t1685 = alloca i64
  %t1688 = alloca i64
  %t1690 = alloca i64
  %t1692 = alloca i64
  %t1695 = alloca i64
  %t1697 = alloca i64
  %t1700 = alloca i64
  %t1701 = alloca i64
  %t1704 = alloca i64
  %t1705 = alloca i64
  %t1709 = alloca i64
  %t1712 = alloca i64
  %t1714 = alloca i64
  store i64 4, ptr %t1464
  %r1465 = load i64, ptr %t1464
  store i64 4, ptr %t1466
  %r1467 = load i64, ptr %t1466
  %r1468 = call i64 @rt_st(i64 %r1467)
  store i64 %r1468, ptr %t1469
  store i64 1, ptr %t1470
  %r1471 = load i64, ptr %t1469
  %r1472 = load i64, ptr %t1470
  %r1473 = call i64 @rt_wadd(i64 %r1471, i64 %r1472, i64 7)
  store i64 %r1473, ptr %t1474
  %r1475 = load i64, ptr %t1474
  %r1476 = call i64 @rt_set_st(i64 %r1465,i64 %r1475)
  store i64 %r1476, ptr %t1477
  store i64 3, ptr %t1478
  %r1479 = load i64, ptr %t1478
  %r1480 = call i64 @rt_st(i64 %r1479)
  store i64 %r1480, ptr %t1481
  store i64 1, ptr %t1482
  %r1483 = load i64, ptr %t1481
  %r1484 = load i64, ptr %t1482
  %r1485 = call i64 @rt_wsub(i64 %r1483, i64 %r1484, i64 7)
  store i64 %r1485, ptr %t1486
  %r1487 = load i64, ptr %t1486
  store i64 %r1487, ptr %t1488
  %r1489 = load i64, ptr %t1488
  store i64 %r1489, ptr %t1490
  store i64 0, ptr %t1491
  %r1492 = load i64, ptr %t1490
  %r1493 = load i64, ptr %t1491
  %r1494 = icmp sge i64 %r1492, %r1493
  %r1495 = zext i1 %r1494 to i64
  store i64 %r1495, ptr %t1496
  %r1497 = load i64, ptr %t1496
  %r1498 = icmp ne i64 %r1497, 0
  store i64 zeroinitializer, ptr %t1499
  br i1 %r1498, label %L1500, label %L1502
L1500:
  %r1503 = load i64, ptr %t1488
  store i64 %r1503, ptr %t1504
  %r1505 = load i64, ptr %t1504
  %r1506 = call i64 @rt_s_slot(i64 %r1505)
  store i64 %r1506, ptr %t1507
  %r1508 = load i64, ptr %t1507
  store i64 %r1508, ptr %t1509
  store i64 3, ptr %t1510
  %r1511 = load i64, ptr %t1510
  %r1512 = load i64, ptr %t1509
  store i64 %r1512, ptr %t1513
  %r1514 = load i64, ptr %t1513
  %r1515 = call i64 @rt_peek(i64 %r1514)
  store i64 %r1515, ptr %t1516
  store i64 1, ptr %t1517
  %r1518 = load i64, ptr %t1516
  %r1519 = load i64, ptr %t1517
  %r1520 = call i64 @rt_wadd(i64 %r1518, i64 %r1519, i64 7)
  store i64 %r1520, ptr %t1521
  %r1522 = load i64, ptr %t1521
  %r1523 = call i64 @rt_set_st(i64 %r1511,i64 %r1522)
  store i64 %r1523, ptr %t1524
  %r1525 = load i64, ptr %t1509
  store i64 %r1525, ptr %t1526
  %r1527 = load i64, ptr %t1526
  store i64 0, ptr %t1528
  %r1529 = load i64, ptr %t1528
  %r1530 = call i64 @rt_poke(i64 %r1527,i64 %r1529)
  store i64 %r1530, ptr %t1531
  %r1532 = load i64, ptr %t1509
  store i64 %r1532, ptr %t1533
  %r1534 = load i64, ptr %t1533
  store i64 1, ptr %t1535
  %r1536 = load i64, ptr %t1535
  %r1537 = call i64 @rt_at(i64 %r1534,i64 %r1536)
  store i64 %r1537, ptr %t1538
  %r1539 = load i64, ptr %t1538
  store i64 0, ptr %t1540
  %r1541 = load i64, ptr %t1540
  %r1542 = call i64 @rt_poke(i64 %r1539,i64 %r1541)
  store i64 %r1542, ptr %t1543
  %r1544 = load i64, ptr %t1509
  store i64 %r1544, ptr %t1545
  %r1546 = load i64, ptr %t1545
  store i64 2, ptr %t1547
  %r1548 = load i64, ptr %t1547
  %r1549 = call i64 @rt_at(i64 %r1546,i64 %r1548)
  store i64 %r1549, ptr %t1550
  %r1551 = load i64, ptr %t1550
  store i64 0, ptr %t1552
  %r1553 = load i64, ptr %t1552
  %r1554 = call i64 @rt_poke(i64 %r1551,i64 %r1553)
  store i64 %r1554, ptr %t1555
  %r1556 = load i64, ptr %t1488
  store i64 %r1556, ptr %t1557
  %r1558 = load i64, ptr %t1557
  ret i64 %r1558
L1559:
  store i64 0, ptr %t1499
  br label %L1502
L1502:
  store i64 1, ptr %t1560
  %r1561 = load i64, ptr %t1560
  %r1562 = call i64 @rt_st(i64 %r1561)
  store i64 %r1562, ptr %t1563
  store i64 2, ptr %t1564
  %r1565 = load i64, ptr %t1564
  %r1566 = call i64 @rt_st(i64 %r1565)
  store i64 %r1566, ptr %t1567
  %r1568 = load i64, ptr %t1563
  %r1569 = load i64, ptr %t1567
  %r1570 = icmp eq i64 %r1568, %r1569
  %r1571 = zext i1 %r1570 to i64
  store i64 %r1571, ptr %t1572
  %r1573 = load i64, ptr %t1572
  %r1574 = icmp ne i64 %r1573, 0
  store i64 zeroinitializer, ptr %t1575
  br i1 %r1574, label %L1576, label %L1578
L1576:
  store i64 2, ptr %t1579
  %r1580 = load i64, ptr %t1579
  %r1581 = call i64 @rt_st(i64 %r1580)
  store i64 %r1581, ptr %t1582
  store i64 2, ptr %t1583
  %r1584 = load i64, ptr %t1582
  %r1585 = load i64, ptr %t1583
  %r1586 = call i64 @rt_wmul(i64 %r1584, i64 %r1585, i64 7)
  store i64 %r1586, ptr %t1587
  %r1588 = load i64, ptr %t1587
  store i64 %r1588, ptr %t1589
  store i64 2, ptr %t1590
  %r1591 = load i64, ptr %t1590
  %r1592 = call i64 @rt_st(i64 %r1591)
  store i64 %r1592, ptr %t1593
  store i64 16, ptr %t1594
  %r1595 = load i64, ptr %t1593
  %r1596 = load i64, ptr %t1594
  %r1597 = icmp slt i64 %r1595, %r1596
  %r1598 = zext i1 %r1597 to i64
  store i64 %r1598, ptr %t1599
  %r1600 = load i64, ptr %t1599
  %r1601 = icmp ne i64 %r1600, 0
  store i64 zeroinitializer, ptr %t1602
  br i1 %r1601, label %L1603, label %L1605
L1603:
  store i64 16, ptr %t1606
  %r1607 = load i64, ptr %t1606
  store i64 %r1607, ptr %t1589
  store i64 0, ptr %t1602
  br label %L1605
L1605:
  %r1608 = load i64, ptr %t1589
  store i64 %r1608, ptr %t1609
  %r1610 = call i64 @rt_max_word()
  store i64 %r1610, ptr %t1611
  store i64 24, ptr %t1612
  %r1613 = load i64, ptr %t1611
  %r1614 = load i64, ptr %t1612
  %r1615 = call i64 @rt_wquotient(i64 %r1613, i64 %r1614, i64 7)
  store i64 %r1615, ptr %t1616
  %r1617 = load i64, ptr %t1609
  %r1618 = load i64, ptr %t1616
  %r1619 = icmp sgt i64 %r1617, %r1618
  %r1620 = zext i1 %r1619 to i64
  store i64 %r1620, ptr %t1621
  %r1622 = load i64, ptr %t1621
  %r1623 = icmp ne i64 %r1622, 0
  store i64 zeroinitializer, ptr %t1624
  br i1 %r1623, label %L1625, label %L1627
L1625:
  %r1628 = call i64 @rt_sv_fail()
  store i64 %r1628, ptr %t1629
  store i64 0, ptr %t1624
  br label %L1627
L1627:
  store i64 0, ptr %t1630
  %r1631 = load i64, ptr %t1630
  store i64 0, ptr %t1632
  %r1633 = load i64, ptr %t1632
  %r1634 = call i64 @rt_st(i64 %r1633)
  store i64 %r1634, ptr %t1635
  %r1636 = load i64, ptr %t1635
  %r1637 = load i64, ptr %t1589
  store i64 %r1637, ptr %t1638
  store i64 24, ptr %t1639
  %r1640 = load i64, ptr %t1638
  %r1641 = load i64, ptr %t1639
  %r1642 = call i64 @rt_wmul(i64 %r1640, i64 %r1641, i64 7)
  store i64 %r1642, ptr %t1643
  %r1644 = load i64, ptr %t1643
  %r1645 = call i64 @rt_resize(i64 %r1636,i64 %r1644)
  store i64 %r1645, ptr %t1646
  %r1647 = load i64, ptr %t1646
  %r1648 = call i64 @rt_set_st(i64 %r1631,i64 %r1647)
  store i64 %r1648, ptr %t1649
  store i64 2, ptr %t1650
  %r1651 = load i64, ptr %t1650
  %r1652 = load i64, ptr %t1589
  store i64 %r1652, ptr %t1653
  %r1654 = load i64, ptr %t1653
  %r1655 = call i64 @rt_set_st(i64 %r1651,i64 %r1654)
  store i64 %r1655, ptr %t1656
  store i64 0, ptr %t1575
  br label %L1578
L1578:
  store i64 1, ptr %t1657
  %r1658 = load i64, ptr %t1657
  %r1659 = call i64 @rt_st(i64 %r1658)
  store i64 %r1659, ptr %t1660
  %r1661 = load i64, ptr %t1660
  store i64 %r1661, ptr %t1662
  %r1663 = load i64, ptr %t1662
  store i64 %r1663, ptr %t1664
  %r1665 = load i64, ptr %t1664
  %r1666 = call i64 @rt_s_slot(i64 %r1665)
  store i64 %r1666, ptr %t1667
  %r1668 = load i64, ptr %t1667
  store i64 %r1668, ptr %t1669
  %r1670 = load i64, ptr %t1669
  store i64 %r1670, ptr %t1671
  %r1672 = load i64, ptr %t1671
  store i64 0, ptr %t1673
  %r1674 = load i64, ptr %t1673
  %r1675 = call i64 @rt_poke(i64 %r1672,i64 %r1674)
  store i64 %r1675, ptr %t1676
  %r1677 = load i64, ptr %t1669
  store i64 %r1677, ptr %t1678
  %r1679 = load i64, ptr %t1678
  store i64 1, ptr %t1680
  %r1681 = load i64, ptr %t1680
  %r1682 = call i64 @rt_at(i64 %r1679,i64 %r1681)
  store i64 %r1682, ptr %t1683
  %r1684 = load i64, ptr %t1683
  store i64 0, ptr %t1685
  %r1686 = load i64, ptr %t1685
  %r1687 = call i64 @rt_poke(i64 %r1684,i64 %r1686)
  store i64 %r1687, ptr %t1688
  %r1689 = load i64, ptr %t1669
  store i64 %r1689, ptr %t1690
  %r1691 = load i64, ptr %t1690
  store i64 2, ptr %t1692
  %r1693 = load i64, ptr %t1692
  %r1694 = call i64 @rt_at(i64 %r1691,i64 %r1693)
  store i64 %r1694, ptr %t1695
  %r1696 = load i64, ptr %t1695
  store i64 0, ptr %t1697
  %r1698 = load i64, ptr %t1697
  %r1699 = call i64 @rt_poke(i64 %r1696,i64 %r1698)
  store i64 %r1699, ptr %t1700
  store i64 1, ptr %t1701
  %r1702 = load i64, ptr %t1701
  %r1703 = load i64, ptr %t1662
  store i64 %r1703, ptr %t1704
  store i64 1, ptr %t1705
  %r1706 = load i64, ptr %t1704
  %r1707 = load i64, ptr %t1705
  %r1708 = call i64 @rt_wadd(i64 %r1706, i64 %r1707, i64 7)
  store i64 %r1708, ptr %t1709
  %r1710 = load i64, ptr %t1709
  %r1711 = call i64 @rt_set_st(i64 %r1702,i64 %r1710)
  store i64 %r1711, ptr %t1712
  %r1713 = load i64, ptr %t1662
  store i64 %r1713, ptr %t1714
  %r1715 = load i64, ptr %t1714
  ret i64 %r1715
}
define i64 @rt_str_range() {
entry:
  %t1717 = alloca i64
  %t1719 = alloca i64
  %t1721 = alloca i64
  %r1716 = call i64 @rt_m_prefix()
  store i64 %r1716, ptr %t1717
  %r1718 = call i64 @rt_m_str_range()
  store i64 %r1718, ptr %t1719
  %r1720 = call i64 @rt_die()
  store i64 %r1720, ptr %t1721
  ret i64 0
}
define i64 @rt_str_freed() {
entry:
  %t1723 = alloca i64
  %t1725 = alloca i64
  %t1727 = alloca i64
  %r1722 = call i64 @rt_m_prefix()
  store i64 %r1722, ptr %t1723
  %r1724 = call i64 @rt_m_str_freed()
  store i64 %r1724, ptr %t1725
  %r1726 = call i64 @rt_die()
  store i64 %r1726, ptr %t1727
  ret i64 0
}
define i64 @rt_sv_obj(i64 %a80) {
entry:
  %t1728 = alloca i64
  %t1730 = alloca i64
  %t1731 = alloca i64
  %t1736 = alloca i64
  %t1738 = alloca i64
  %t1744 = alloca i64
  %t1745 = alloca i64
  %t1748 = alloca i64
  %t1753 = alloca i64
  %t1762 = alloca i64
  %t1757 = alloca i64
  %t1764 = alloca i64
  %t1767 = alloca i64
  %t1769 = alloca i64
  %t1771 = alloca i64
  %t1773 = alloca i64
  %t1776 = alloca i64
  %t1779 = alloca i64
  %t1780 = alloca i64
  %t1785 = alloca i64
  %t1793 = alloca i64
  %t1788 = alloca i64
  %t1795 = alloca i64
  store i64 %a80, ptr %t1728
  %r1729 = load i64, ptr %t1728
  store i64 %r1729, ptr %t1730
  store i64 0, ptr %t1731
  %r1732 = load i64, ptr %t1730
  %r1733 = load i64, ptr %t1731
  %r1734 = icmp slt i64 %r1732, %r1733
  %r1735 = zext i1 %r1734 to i64
  store i64 %r1735, ptr %t1736
  %r1737 = load i64, ptr %t1736
  store i64 %r1737, ptr %t1738
  %r1739 = load i64, ptr %t1738
  %r1740 = icmp ne i64 %r1739, 0
  br i1 %r1740, label %L1742, label %L1741
L1741:
  %r1743 = load i64, ptr %t1728
  store i64 %r1743, ptr %t1744
  store i64 1, ptr %t1745
  %r1746 = load i64, ptr %t1745
  %r1747 = call i64 @rt_st(i64 %r1746)
  store i64 %r1747, ptr %t1748
  %r1749 = load i64, ptr %t1744
  %r1750 = load i64, ptr %t1748
  %r1751 = icmp sge i64 %r1749, %r1750
  %r1752 = zext i1 %r1751 to i64
  store i64 %r1752, ptr %t1753
  %r1754 = load i64, ptr %t1753
  store i64 %r1754, ptr %t1738
  br label %L1742
L1742:
  %r1755 = load i64, ptr %t1738
  %r1756 = icmp ne i64 %r1755, 0
  store i64 zeroinitializer, ptr %t1757
  br i1 %r1756, label %L1758, label %L1760
L1758:
  %r1761 = call i64 @rt_str_range()
  store i64 %r1761, ptr %t1762
  store i64 0, ptr %t1757
  br label %L1760
L1760:
  %r1763 = load i64, ptr %t1728
  store i64 %r1763, ptr %t1764
  %r1765 = load i64, ptr %t1764
  %r1766 = call i64 @rt_s_slot(i64 %r1765)
  store i64 %r1766, ptr %t1767
  %r1768 = load i64, ptr %t1767
  store i64 %r1768, ptr %t1769
  %r1770 = load i64, ptr %t1769
  store i64 %r1770, ptr %t1771
  %r1772 = load i64, ptr %t1771
  store i64 1, ptr %t1773
  %r1774 = load i64, ptr %t1773
  %r1775 = call i64 @rt_at(i64 %r1772,i64 %r1774)
  store i64 %r1775, ptr %t1776
  %r1777 = load i64, ptr %t1776
  %r1778 = call i64 @rt_peek(i64 %r1777)
  store i64 %r1778, ptr %t1779
  store i64 -1, ptr %t1780
  %r1781 = load i64, ptr %t1779
  %r1782 = load i64, ptr %t1780
  %r1783 = icmp eq i64 %r1781, %r1782
  %r1784 = zext i1 %r1783 to i64
  store i64 %r1784, ptr %t1785
  %r1786 = load i64, ptr %t1785
  %r1787 = icmp ne i64 %r1786, 0
  store i64 zeroinitializer, ptr %t1788
  br i1 %r1787, label %L1789, label %L1791
L1789:
  %r1792 = call i64 @rt_str_freed()
  store i64 %r1792, ptr %t1793
  store i64 0, ptr %t1788
  br label %L1791
L1791:
  %r1794 = load i64, ptr %t1769
  store i64 %r1794, ptr %t1795
  %r1796 = load i64, ptr %t1795
  ret i64 %r1796
}
define i64 @rt_s_reserve(i64 %a81,i64 %a82) {
entry:
  %t1797 = alloca i64
  %t1798 = alloca i64
  %t1800 = alloca i64
  %t1802 = alloca i64
  %t1804 = alloca i64
  %t1807 = alloca i64
  %t1810 = alloca i64
  %t1815 = alloca i64
  %t1823 = alloca i64
  %t1825 = alloca i64
  %t1828 = alloca i64
  %t1831 = alloca i64
  %t1834 = alloca i64
  %t1836 = alloca i64
  %t1839 = alloca i64
  %t1841 = alloca i64
  %t1843 = alloca i64
  %t1845 = alloca i64
  %t1848 = alloca i64
  %t1851 = alloca i64
  %t1853 = alloca i64
  %t1856 = alloca i64
  %t1859 = alloca i64
  %t1862 = alloca i64
  %t1865 = alloca i64
  %t1868 = alloca i64
  %t1870 = alloca i64
  %t1872 = alloca i64
  %t1875 = alloca i64
  %t1878 = alloca i64
  %t1881 = alloca i64
  %t1818 = alloca i64
  store i64 %a81, ptr %t1797
  store i64 %a82, ptr %t1798
  %r1799 = load i64, ptr %t1798
  store i64 %r1799, ptr %t1800
  %r1801 = load i64, ptr %t1797
  store i64 %r1801, ptr %t1802
  %r1803 = load i64, ptr %t1802
  store i64 1, ptr %t1804
  %r1805 = load i64, ptr %t1804
  %r1806 = call i64 @rt_at(i64 %r1803,i64 %r1805)
  store i64 %r1806, ptr %t1807
  %r1808 = load i64, ptr %t1807
  %r1809 = call i64 @rt_peek(i64 %r1808)
  store i64 %r1809, ptr %t1810
  %r1811 = load i64, ptr %t1800
  %r1812 = load i64, ptr %t1810
  %r1813 = icmp sgt i64 %r1811, %r1812
  %r1814 = zext i1 %r1813 to i64
  store i64 %r1814, ptr %t1815
  %r1816 = load i64, ptr %t1815
  %r1817 = icmp ne i64 %r1816, 0
  store i64 zeroinitializer, ptr %t1818
  br i1 %r1817, label %L1819, label %L1821
L1819:
  %r1822 = load i64, ptr %t1797
  store i64 %r1822, ptr %t1823
  %r1824 = load i64, ptr %t1823
  store i64 1, ptr %t1825
  %r1826 = load i64, ptr %t1825
  %r1827 = call i64 @rt_at(i64 %r1824,i64 %r1826)
  store i64 %r1827, ptr %t1828
  %r1829 = load i64, ptr %t1828
  %r1830 = call i64 @rt_peek(i64 %r1829)
  store i64 %r1830, ptr %t1831
  %r1832 = load i64, ptr %t1831
  %r1833 = load i64, ptr %t1798
  store i64 %r1833, ptr %t1834
  %r1835 = load i64, ptr %t1834
  store i64 16, ptr %t1836
  %r1837 = load i64, ptr %t1836
  %r1838 = call i64 @rt_grown_cap(i64 %r1832,i64 %r1835,i64 %r1837)
  store i64 %r1838, ptr %t1839
  %r1840 = load i64, ptr %t1839
  store i64 %r1840, ptr %t1841
  %r1842 = load i64, ptr %t1797
  store i64 %r1842, ptr %t1843
  %r1844 = load i64, ptr %t1843
  store i64 2, ptr %t1845
  %r1846 = load i64, ptr %t1845
  %r1847 = call i64 @rt_at(i64 %r1844,i64 %r1846)
  store i64 %r1847, ptr %t1848
  %r1849 = load i64, ptr %t1848
  %r1850 = load i64, ptr %t1797
  store i64 %r1850, ptr %t1851
  %r1852 = load i64, ptr %t1851
  store i64 2, ptr %t1853
  %r1854 = load i64, ptr %t1853
  %r1855 = call i64 @rt_at(i64 %r1852,i64 %r1854)
  store i64 %r1855, ptr %t1856
  %r1857 = load i64, ptr %t1856
  %r1858 = call i64 @rt_peek(i64 %r1857)
  store i64 %r1858, ptr %t1859
  %r1860 = load i64, ptr %t1859
  %r1861 = load i64, ptr %t1841
  store i64 %r1861, ptr %t1862
  %r1863 = load i64, ptr %t1862
  %r1864 = call i64 @rt_resize(i64 %r1860,i64 %r1863)
  store i64 %r1864, ptr %t1865
  %r1866 = load i64, ptr %t1865
  %r1867 = call i64 @rt_poke(i64 %r1849,i64 %r1866)
  store i64 %r1867, ptr %t1868
  %r1869 = load i64, ptr %t1797
  store i64 %r1869, ptr %t1870
  %r1871 = load i64, ptr %t1870
  store i64 1, ptr %t1872
  %r1873 = load i64, ptr %t1872
  %r1874 = call i64 @rt_at(i64 %r1871,i64 %r1873)
  store i64 %r1874, ptr %t1875
  %r1876 = load i64, ptr %t1875
  %r1877 = load i64, ptr %t1841
  store i64 %r1877, ptr %t1878
  %r1879 = load i64, ptr %t1878
  %r1880 = call i64 @rt_poke(i64 %r1876,i64 %r1879)
  store i64 %r1880, ptr %t1881
  store i64 0, ptr %t1818
  br label %L1821
L1821:
  %r1882 = load i64, ptr %t1818
  ret i64 %r1882
}
define i64 @rt_str_free(i64 %a83) {
entry:
  %t1883 = alloca i64
  %t1885 = alloca i64
  %t1886 = alloca i64
  %t1891 = alloca i64
  %t1898 = alloca i64
  %t1894 = alloca i64
  %t1902 = alloca i64
  %t1905 = alloca i64
  %t1907 = alloca i64
  %t1909 = alloca i64
  %t1911 = alloca i64
  %t1914 = alloca i64
  %t1917 = alloca i64
  %t1921 = alloca i64
  %t1923 = alloca i64
  %t1926 = alloca i64
  %t1928 = alloca i64
  %t1931 = alloca i64
  %t1933 = alloca i64
  %t1935 = alloca i64
  %t1938 = alloca i64
  %t1940 = alloca i64
  %t1943 = alloca i64
  %t1945 = alloca i64
  %t1947 = alloca i64
  %t1950 = alloca i64
  %t1951 = alloca i64
  %t1955 = alloca i64
  %t1958 = alloca i64
  %t1959 = alloca i64
  %t1962 = alloca i64
  %t1963 = alloca i64
  %t1967 = alloca i64
  %t1970 = alloca i64
  %t1971 = alloca i64
  %t1973 = alloca i64
  %t1976 = alloca i64
  %t1977 = alloca i64
  %t1981 = alloca i64
  %t1984 = alloca i64
  %t1985 = alloca i64
  store i64 %a83, ptr %t1883
  %r1884 = load i64, ptr %t1883
  store i64 %r1884, ptr %t1885
  store i64 -1, ptr %t1886
  %r1887 = load i64, ptr %t1885
  %r1888 = load i64, ptr %t1886
  %r1889 = icmp eq i64 %r1887, %r1888
  %r1890 = zext i1 %r1889 to i64
  store i64 %r1890, ptr %t1891
  %r1892 = load i64, ptr %t1891
  %r1893 = icmp ne i64 %r1892, 0
  store i64 zeroinitializer, ptr %t1894
  br i1 %r1893, label %L1895, label %L1897
L1895:
  store i64 0, ptr %t1898
  %r1899 = load i64, ptr %t1898
  ret i64 %r1899
L1900:
  store i64 0, ptr %t1894
  br label %L1897
L1897:
  %r1901 = load i64, ptr %t1883
  store i64 %r1901, ptr %t1902
  %r1903 = load i64, ptr %t1902
  %r1904 = call i64 @rt_sv_obj(i64 %r1903)
  store i64 %r1904, ptr %t1905
  %r1906 = load i64, ptr %t1905
  store i64 %r1906, ptr %t1907
  %r1908 = load i64, ptr %t1907
  store i64 %r1908, ptr %t1909
  %r1910 = load i64, ptr %t1909
  store i64 2, ptr %t1911
  %r1912 = load i64, ptr %t1911
  %r1913 = call i64 @rt_at(i64 %r1910,i64 %r1912)
  store i64 %r1913, ptr %t1914
  %r1915 = load i64, ptr %t1914
  %r1916 = call i64 @rt_peek(i64 %r1915)
  store i64 %r1916, ptr %t1917
  %r1918 = load i64, ptr %t1917
  %r1919 = load i64, ptr %t1917
  call void @free(i64 %r1919)
  %r1920 = load i64, ptr %t1907
  store i64 %r1920, ptr %t1921
  %r1922 = load i64, ptr %t1921
  store i64 2, ptr %t1923
  %r1924 = load i64, ptr %t1923
  %r1925 = call i64 @rt_at(i64 %r1922,i64 %r1924)
  store i64 %r1925, ptr %t1926
  %r1927 = load i64, ptr %t1926
  store i64 0, ptr %t1928
  %r1929 = load i64, ptr %t1928
  %r1930 = call i64 @rt_poke(i64 %r1927,i64 %r1929)
  store i64 %r1930, ptr %t1931
  %r1932 = load i64, ptr %t1907
  store i64 %r1932, ptr %t1933
  %r1934 = load i64, ptr %t1933
  store i64 1, ptr %t1935
  %r1936 = load i64, ptr %t1935
  %r1937 = call i64 @rt_at(i64 %r1934,i64 %r1936)
  store i64 %r1937, ptr %t1938
  %r1939 = load i64, ptr %t1938
  store i64 -1, ptr %t1940
  %r1941 = load i64, ptr %t1940
  %r1942 = call i64 @rt_poke(i64 %r1939,i64 %r1941)
  store i64 %r1942, ptr %t1943
  %r1944 = load i64, ptr %t1907
  store i64 %r1944, ptr %t1945
  %r1946 = load i64, ptr %t1945
  store i64 3, ptr %t1947
  %r1948 = load i64, ptr %t1947
  %r1949 = call i64 @rt_st(i64 %r1948)
  store i64 %r1949, ptr %t1950
  store i64 1, ptr %t1951
  %r1952 = load i64, ptr %t1950
  %r1953 = load i64, ptr %t1951
  %r1954 = call i64 @rt_wsub(i64 %r1952, i64 %r1953, i64 7)
  store i64 %r1954, ptr %t1955
  %r1956 = load i64, ptr %t1955
  %r1957 = call i64 @rt_poke(i64 %r1946,i64 %r1956)
  store i64 %r1957, ptr %t1958
  store i64 3, ptr %t1959
  %r1960 = load i64, ptr %t1959
  %r1961 = load i64, ptr %t1883
  store i64 %r1961, ptr %t1962
  store i64 1, ptr %t1963
  %r1964 = load i64, ptr %t1962
  %r1965 = load i64, ptr %t1963
  %r1966 = call i64 @rt_wadd(i64 %r1964, i64 %r1965, i64 7)
  store i64 %r1966, ptr %t1967
  %r1968 = load i64, ptr %t1967
  %r1969 = call i64 @rt_set_st(i64 %r1960,i64 %r1968)
  store i64 %r1969, ptr %t1970
  store i64 4, ptr %t1971
  %r1972 = load i64, ptr %t1971
  store i64 4, ptr %t1973
  %r1974 = load i64, ptr %t1973
  %r1975 = call i64 @rt_st(i64 %r1974)
  store i64 %r1975, ptr %t1976
  store i64 1, ptr %t1977
  %r1978 = load i64, ptr %t1976
  %r1979 = load i64, ptr %t1977
  %r1980 = call i64 @rt_wsub(i64 %r1978, i64 %r1979, i64 7)
  store i64 %r1980, ptr %t1981
  %r1982 = load i64, ptr %t1981
  %r1983 = call i64 @rt_set_st(i64 %r1972,i64 %r1982)
  store i64 %r1983, ptr %t1984
  store i64 0, ptr %t1985
  %r1986 = load i64, ptr %t1985
  ret i64 %r1986
}
define i64 @rt_str_new() {
entry:
  %t1988 = alloca i64
  %r1987 = call i64 @rt_sv_handle()
  store i64 %r1987, ptr %t1988
  %r1989 = load i64, ptr %t1988
  ret i64 %r1989
}
define i64 @rt_str_copy(i64 %a84) {
entry:
  %t1990 = alloca i64
  %t1992 = alloca i64
  %t1995 = alloca i64
  %t1998 = alloca i64
  %t2000 = alloca i64
  %t2002 = alloca i64
  %t2004 = alloca i64
  %t2006 = alloca i64
  %t2007 = alloca i64
  %t2012 = alloca i64
  %t2020 = alloca i64
  %t2023 = alloca i64
  %t2025 = alloca i64
  %t2027 = alloca i64
  %t2030 = alloca i64
  %t2033 = alloca i64
  %t2035 = alloca i64
  %t2037 = alloca i64
  %t2040 = alloca i64
  %t2043 = alloca i64
  %t2046 = alloca i64
  %t2049 = alloca i64
  %t2051 = alloca i64
  %t2054 = alloca i64
  %t2057 = alloca i64
  %t2060 = alloca i64
  %t2066 = alloca i64
  %t2068 = alloca i64
  %t2071 = alloca i64
  %t2074 = alloca i64
  %t2015 = alloca i64
  %t2076 = alloca i64
  store i64 %a84, ptr %t1990
  %r1991 = load i64, ptr %t1990
  store i64 %r1991, ptr %t1992
  %r1993 = load i64, ptr %t1992
  %r1994 = call i64 @rt_sv_obj(i64 %r1993)
  store i64 %r1994, ptr %t1995
  %r1996 = load i64, ptr %t1995
  %r1997 = call i64 @rt_peek(i64 %r1996)
  store i64 %r1997, ptr %t1998
  %r1999 = load i64, ptr %t1998
  store i64 %r1999, ptr %t2000
  %r2001 = call i64 @rt_sv_handle()
  store i64 %r2001, ptr %t2002
  %r2003 = load i64, ptr %t2002
  store i64 %r2003, ptr %t2004
  %r2005 = load i64, ptr %t2000
  store i64 %r2005, ptr %t2006
  store i64 0, ptr %t2007
  %r2008 = load i64, ptr %t2006
  %r2009 = load i64, ptr %t2007
  %r2010 = icmp sgt i64 %r2008, %r2009
  %r2011 = zext i1 %r2010 to i64
  store i64 %r2011, ptr %t2012
  %r2013 = load i64, ptr %t2012
  %r2014 = icmp ne i64 %r2013, 0
  store i64 zeroinitializer, ptr %t2015
  br i1 %r2014, label %L2016, label %L2018
L2016:
  %r2019 = load i64, ptr %t2004
  store i64 %r2019, ptr %t2020
  %r2021 = load i64, ptr %t2020
  %r2022 = call i64 @rt_sv_obj(i64 %r2021)
  store i64 %r2022, ptr %t2023
  %r2024 = load i64, ptr %t2023
  store i64 %r2024, ptr %t2025
  %r2026 = load i64, ptr %t2025
  store i64 %r2026, ptr %t2027
  %r2028 = load i64, ptr %t2027
  %r2029 = load i64, ptr %t2000
  store i64 %r2029, ptr %t2030
  %r2031 = load i64, ptr %t2030
  %r2032 = call i64 @rt_s_reserve(i64 %r2028,i64 %r2031)
  store i64 %r2032, ptr %t2033
  %r2034 = load i64, ptr %t2025
  store i64 %r2034, ptr %t2035
  %r2036 = load i64, ptr %t2035
  store i64 2, ptr %t2037
  %r2038 = load i64, ptr %t2037
  %r2039 = call i64 @rt_at(i64 %r2036,i64 %r2038)
  store i64 %r2039, ptr %t2040
  %r2041 = load i64, ptr %t2040
  %r2042 = call i64 @rt_peek(i64 %r2041)
  store i64 %r2042, ptr %t2043
  %r2044 = load i64, ptr %t2043
  %r2045 = load i64, ptr %t1990
  store i64 %r2045, ptr %t2046
  %r2047 = load i64, ptr %t2046
  %r2048 = call i64 @rt_sv_obj(i64 %r2047)
  store i64 %r2048, ptr %t2049
  %r2050 = load i64, ptr %t2049
  store i64 2, ptr %t2051
  %r2052 = load i64, ptr %t2051
  %r2053 = call i64 @rt_at(i64 %r2050,i64 %r2052)
  store i64 %r2053, ptr %t2054
  %r2055 = load i64, ptr %t2054
  %r2056 = call i64 @rt_peek(i64 %r2055)
  store i64 %r2056, ptr %t2057
  %r2058 = load i64, ptr %t2057
  %r2059 = load i64, ptr %t2000
  store i64 %r2059, ptr %t2060
  %r2061 = load i64, ptr %t2060
  %r2062 = load i64, ptr %t2043
  %r2063 = load i64, ptr %t2057
  %r2064 = load i64, ptr %t2060
  %r2065 = call i64 @memcpy(i64 %r2062, i64 %r2063, i64 %r2064)
  store i64 %r2065, ptr %t2066
  %r2067 = load i64, ptr %t2025
  store i64 %r2067, ptr %t2068
  %r2069 = load i64, ptr %t2068
  %r2070 = load i64, ptr %t2000
  store i64 %r2070, ptr %t2071
  %r2072 = load i64, ptr %t2071
  %r2073 = call i64 @rt_poke(i64 %r2069,i64 %r2072)
  store i64 %r2073, ptr %t2074
  store i64 0, ptr %t2015
  br label %L2018
L2018:
  %r2075 = load i64, ptr %t2004
  store i64 %r2075, ptr %t2076
  %r2077 = load i64, ptr %t2076
  ret i64 %r2077
}
define i64 @rt_str_push_byte(i64 %a85,i64 %a86) {
entry:
  %t2078 = alloca i64
  %t2079 = alloca i64
  %t2081 = alloca i64
  %t2084 = alloca i64
  %t2086 = alloca i64
  %t2088 = alloca i64
  %t2091 = alloca i64
  %t2093 = alloca i64
  %t2095 = alloca i64
  %t2098 = alloca i64
  %t2099 = alloca i64
  %t2103 = alloca i64
  %t2106 = alloca i64
  %t2108 = alloca i64
  %t2110 = alloca i64
  %t2113 = alloca i64
  %t2116 = alloca i64
  %t2118 = alloca i64
  %t2122 = alloca i64
  %t2125 = alloca i64
  %t2128 = alloca i64
  %t2130 = alloca i64
  %t2133 = alloca i64
  %t2134 = alloca i64
  %t2138 = alloca i64
  %t2141 = alloca i64
  %t2142 = alloca i64
  store i64 %a85, ptr %t2078
  store i64 %a86, ptr %t2079
  %r2080 = load i64, ptr %t2078
  store i64 %r2080, ptr %t2081
  %r2082 = load i64, ptr %t2081
  %r2083 = call i64 @rt_sv_obj(i64 %r2082)
  store i64 %r2083, ptr %t2084
  %r2085 = load i64, ptr %t2084
  store i64 %r2085, ptr %t2086
  %r2087 = load i64, ptr %t2086
  store i64 %r2087, ptr %t2088
  %r2089 = load i64, ptr %t2088
  %r2090 = call i64 @rt_peek(i64 %r2089)
  store i64 %r2090, ptr %t2091
  %r2092 = load i64, ptr %t2091
  store i64 %r2092, ptr %t2093
  %r2094 = load i64, ptr %t2086
  store i64 %r2094, ptr %t2095
  %r2096 = load i64, ptr %t2095
  %r2097 = load i64, ptr %t2093
  store i64 %r2097, ptr %t2098
  store i64 1, ptr %t2099
  %r2100 = load i64, ptr %t2098
  %r2101 = load i64, ptr %t2099
  %r2102 = call i64 @rt_wadd(i64 %r2100, i64 %r2101, i64 7)
  store i64 %r2102, ptr %t2103
  %r2104 = load i64, ptr %t2103
  %r2105 = call i64 @rt_s_reserve(i64 %r2096,i64 %r2104)
  store i64 %r2105, ptr %t2106
  %r2107 = load i64, ptr %t2086
  store i64 %r2107, ptr %t2108
  %r2109 = load i64, ptr %t2108
  store i64 2, ptr %t2110
  %r2111 = load i64, ptr %t2110
  %r2112 = call i64 @rt_at(i64 %r2109,i64 %r2111)
  store i64 %r2112, ptr %t2113
  %r2114 = load i64, ptr %t2113
  %r2115 = call i64 @rt_peek(i64 %r2114)
  store i64 %r2115, ptr %t2116
  %r2117 = load i64, ptr %t2093
  store i64 %r2117, ptr %t2118
  %r2119 = load i64, ptr %t2116
  %r2120 = load i64, ptr %t2118
  %r2121 = call i64 @rt_wadd(i64 %r2119, i64 %r2120, i64 7)
  store i64 %r2121, ptr %t2122
  %r2123 = load i64, ptr %t2122
  %r2124 = load i64, ptr %t2079
  store i64 %r2124, ptr %t2125
  %r2126 = load i64, ptr %t2125
  %r2127 = call i64 @rt_poke8(i64 %r2123,i64 %r2126)
  store i64 %r2127, ptr %t2128
  %r2129 = load i64, ptr %t2086
  store i64 %r2129, ptr %t2130
  %r2131 = load i64, ptr %t2130
  %r2132 = load i64, ptr %t2093
  store i64 %r2132, ptr %t2133
  store i64 1, ptr %t2134
  %r2135 = load i64, ptr %t2133
  %r2136 = load i64, ptr %t2134
  %r2137 = call i64 @rt_wadd(i64 %r2135, i64 %r2136, i64 7)
  store i64 %r2137, ptr %t2138
  %r2139 = load i64, ptr %t2138
  %r2140 = call i64 @rt_poke(i64 %r2131,i64 %r2139)
  store i64 %r2140, ptr %t2141
  store i64 0, ptr %t2142
  %r2143 = load i64, ptr %t2142
  ret i64 %r2143
}
define i64 @rt_str_push_char(i64 %a87,i64 %a88) {
entry:
  %t2144 = alloca i64
  %t2145 = alloca i64
  %t2147 = alloca i64
  %t2148 = alloca i64
  %t2153 = alloca i64
  %t2161 = alloca i64
  %t2164 = alloca i64
  %t2167 = alloca i64
  %t2156 = alloca i64
  %t2171 = alloca i64
  %t2174 = alloca i64
  %t2176 = alloca i64
  %t2178 = alloca i64
  %t2181 = alloca i64
  %t2183 = alloca i64
  %t2185 = alloca i64
  %t2186 = alloca i64
  %t2191 = alloca i64
  %t2198 = alloca i64
  %t2201 = alloca i64
  %t2202 = alloca i64
  %t2207 = alloca i64
  %t2214 = alloca i64
  %t2216 = alloca i64
  %t2210 = alloca i64
  %t2194 = alloca i64
  %t2220 = alloca i64
  %t2222 = alloca i64
  %t2225 = alloca i64
  %t2227 = alloca i64
  %t2231 = alloca i64
  %t2234 = alloca i64
  %t2236 = alloca i64
  %t2238 = alloca i64
  %t2241 = alloca i64
  %t2244 = alloca i64
  %t2246 = alloca i64
  %t2250 = alloca i64
  %t2252 = alloca i64
  %t2254 = alloca i64
  %t2255 = alloca i64
  %t2260 = alloca i64
  %t2268 = alloca i64
  %t2270 = alloca i64
  %t2272 = alloca i64
  %t2273 = alloca i64
  %t2277 = alloca i64
  %t2281 = alloca i64
  %t2284 = alloca i64
  %t2286 = alloca i64
  %t2287 = alloca i64
  %t2292 = alloca i64
  %t2300 = alloca i64
  %t2302 = alloca i64
  %t2304 = alloca i64
  %t2305 = alloca i64
  %t2309 = alloca i64
  %t2313 = alloca i64
  %t2316 = alloca i64
  %t2318 = alloca i64
  %t2319 = alloca i64
  %t2323 = alloca i64
  %t2325 = alloca i64
  %t2327 = alloca i64
  %t2328 = alloca i64
  %t2332 = alloca i64
  %t2333 = alloca i64
  %t2337 = alloca i64
  %t2341 = alloca i64
  %t2344 = alloca i64
  %t2346 = alloca i64
  %t2348 = alloca i64
  %t2350 = alloca i64
  %t2351 = alloca i64
  %t2355 = alloca i64
  %t2359 = alloca i64
  %t2362 = alloca i64
  %t2364 = alloca i64
  %t2365 = alloca i64
  %t2369 = alloca i64
  %t2371 = alloca i64
  %t2373 = alloca i64
  %t2374 = alloca i64
  %t2378 = alloca i64
  %t2379 = alloca i64
  %t2383 = alloca i64
  %t2387 = alloca i64
  %t2390 = alloca i64
  %t2392 = alloca i64
  %t2393 = alloca i64
  %t2397 = alloca i64
  %t2399 = alloca i64
  %t2401 = alloca i64
  %t2402 = alloca i64
  %t2406 = alloca i64
  %t2407 = alloca i64
  %t2411 = alloca i64
  %t2415 = alloca i64
  %t2418 = alloca i64
  %t2295 = alloca i64
  %t2263 = alloca i64
  %t2421 = alloca i64
  %t2423 = alloca i64
  %t2427 = alloca i64
  %t2428 = alloca i64
  %t2432 = alloca i64
  %t2434 = alloca i64
  %t2436 = alloca i64
  %t2437 = alloca i64
  %t2441 = alloca i64
  %t2445 = alloca i64
  %t2448 = alloca i64
  %t2450 = alloca i64
  %t2453 = alloca i64
  %t2455 = alloca i64
  %t2459 = alloca i64
  %t2462 = alloca i64
  %t2463 = alloca i64
  store i64 %a87, ptr %t2144
  store i64 %a88, ptr %t2145
  %r2146 = load i64, ptr %t2145
  store i64 %r2146, ptr %t2147
  store i64 128, ptr %t2148
  %r2149 = load i64, ptr %t2147
  %r2150 = load i64, ptr %t2148
  %r2151 = icmp slt i64 %r2149, %r2150
  %r2152 = zext i1 %r2151 to i64
  store i64 %r2152, ptr %t2153
  %r2154 = load i64, ptr %t2153
  %r2155 = icmp ne i64 %r2154, 0
  store i64 zeroinitializer, ptr %t2156
  br i1 %r2155, label %L2157, label %L2159
L2157:
  %r2160 = load i64, ptr %t2144
  store i64 %r2160, ptr %t2161
  %r2162 = load i64, ptr %t2161
  %r2163 = load i64, ptr %t2145
  store i64 %r2163, ptr %t2164
  %r2165 = load i64, ptr %t2164
  %r2166 = call i64 @rt_str_push_byte(i64 %r2162,i64 %r2165)
  store i64 %r2166, ptr %t2167
  %r2168 = load i64, ptr %t2167
  ret i64 %r2168
L2169:
  store i64 0, ptr %t2156
  br label %L2159
L2159:
  %r2170 = load i64, ptr %t2144
  store i64 %r2170, ptr %t2171
  %r2172 = load i64, ptr %t2171
  %r2173 = call i64 @rt_sv_obj(i64 %r2172)
  store i64 %r2173, ptr %t2174
  %r2175 = load i64, ptr %t2174
  store i64 %r2175, ptr %t2176
  %r2177 = load i64, ptr %t2176
  store i64 %r2177, ptr %t2178
  %r2179 = load i64, ptr %t2178
  %r2180 = call i64 @rt_peek(i64 %r2179)
  store i64 %r2180, ptr %t2181
  %r2182 = load i64, ptr %t2181
  store i64 %r2182, ptr %t2183
  %r2184 = load i64, ptr %t2145
  store i64 %r2184, ptr %t2185
  store i64 2048, ptr %t2186
  %r2187 = load i64, ptr %t2185
  %r2188 = load i64, ptr %t2186
  %r2189 = icmp slt i64 %r2187, %r2188
  %r2190 = zext i1 %r2189 to i64
  store i64 %r2190, ptr %t2191
  %r2192 = load i64, ptr %t2191
  %r2193 = icmp ne i64 %r2192, 0
  store i64 zeroinitializer, ptr %t2194
  br i1 %r2193, label %L2195, label %L2196
L2195:
  store i64 2, ptr %t2198
  %r2199 = load i64, ptr %t2198
  store i64 %r2199, ptr %t2194
  br label %L2197
L2196:
  %r2200 = load i64, ptr %t2145
  store i64 %r2200, ptr %t2201
  store i64 65536, ptr %t2202
  %r2203 = load i64, ptr %t2201
  %r2204 = load i64, ptr %t2202
  %r2205 = icmp slt i64 %r2203, %r2204
  %r2206 = zext i1 %r2205 to i64
  store i64 %r2206, ptr %t2207
  %r2208 = load i64, ptr %t2207
  %r2209 = icmp ne i64 %r2208, 0
  store i64 zeroinitializer, ptr %t2210
  br i1 %r2209, label %L2211, label %L2212
L2211:
  store i64 3, ptr %t2214
  %r2215 = load i64, ptr %t2214
  store i64 %r2215, ptr %t2210
  br label %L2213
L2212:
  store i64 4, ptr %t2216
  %r2217 = load i64, ptr %t2216
  store i64 %r2217, ptr %t2210
  br label %L2213
L2213:
  %r2218 = load i64, ptr %t2210
  store i64 %r2218, ptr %t2194
  br label %L2197
L2197:
  %r2219 = load i64, ptr %t2194
  store i64 %r2219, ptr %t2220
  %r2221 = load i64, ptr %t2176
  store i64 %r2221, ptr %t2222
  %r2223 = load i64, ptr %t2222
  %r2224 = load i64, ptr %t2183
  store i64 %r2224, ptr %t2225
  %r2226 = load i64, ptr %t2220
  store i64 %r2226, ptr %t2227
  %r2228 = load i64, ptr %t2225
  %r2229 = load i64, ptr %t2227
  %r2230 = call i64 @rt_wadd(i64 %r2228, i64 %r2229, i64 7)
  store i64 %r2230, ptr %t2231
  %r2232 = load i64, ptr %t2231
  %r2233 = call i64 @rt_s_reserve(i64 %r2223,i64 %r2232)
  store i64 %r2233, ptr %t2234
  %r2235 = load i64, ptr %t2176
  store i64 %r2235, ptr %t2236
  %r2237 = load i64, ptr %t2236
  store i64 2, ptr %t2238
  %r2239 = load i64, ptr %t2238
  %r2240 = call i64 @rt_at(i64 %r2237,i64 %r2239)
  store i64 %r2240, ptr %t2241
  %r2242 = load i64, ptr %t2241
  %r2243 = call i64 @rt_peek(i64 %r2242)
  store i64 %r2243, ptr %t2244
  %r2245 = load i64, ptr %t2183
  store i64 %r2245, ptr %t2246
  %r2247 = load i64, ptr %t2244
  %r2248 = load i64, ptr %t2246
  %r2249 = call i64 @rt_wadd(i64 %r2247, i64 %r2248, i64 7)
  store i64 %r2249, ptr %t2250
  %r2251 = load i64, ptr %t2250
  store i64 %r2251, ptr %t2252
  %r2253 = load i64, ptr %t2220
  store i64 %r2253, ptr %t2254
  store i64 2, ptr %t2255
  %r2256 = load i64, ptr %t2254
  %r2257 = load i64, ptr %t2255
  %r2258 = icmp eq i64 %r2256, %r2257
  %r2259 = zext i1 %r2258 to i64
  store i64 %r2259, ptr %t2260
  %r2261 = load i64, ptr %t2260
  %r2262 = icmp ne i64 %r2261, 0
  store i64 zeroinitializer, ptr %t2263
  br i1 %r2262, label %L2264, label %L2265
L2264:
  %r2267 = load i64, ptr %t2252
  store i64 %r2267, ptr %t2268
  %r2269 = load i64, ptr %t2268
  store i64 192, ptr %t2270
  %r2271 = load i64, ptr %t2145
  store i64 %r2271, ptr %t2272
  store i64 64, ptr %t2273
  %r2274 = load i64, ptr %t2272
  %r2275 = load i64, ptr %t2273
  %r2276 = call i64 @rt_wquotient(i64 %r2274, i64 %r2275, i64 7)
  store i64 %r2276, ptr %t2277
  %r2278 = load i64, ptr %t2270
  %r2279 = load i64, ptr %t2277
  %r2280 = call i64 @rt_wadd(i64 %r2278, i64 %r2279, i64 7)
  store i64 %r2280, ptr %t2281
  %r2282 = load i64, ptr %t2281
  %r2283 = call i64 @rt_poke8(i64 %r2269,i64 %r2282)
  store i64 %r2283, ptr %t2284
  store i64 0, ptr %t2263
  br label %L2266
L2265:
  %r2285 = load i64, ptr %t2220
  store i64 %r2285, ptr %t2286
  store i64 3, ptr %t2287
  %r2288 = load i64, ptr %t2286
  %r2289 = load i64, ptr %t2287
  %r2290 = icmp eq i64 %r2288, %r2289
  %r2291 = zext i1 %r2290 to i64
  store i64 %r2291, ptr %t2292
  %r2293 = load i64, ptr %t2292
  %r2294 = icmp ne i64 %r2293, 0
  store i64 zeroinitializer, ptr %t2295
  br i1 %r2294, label %L2296, label %L2297
L2296:
  %r2299 = load i64, ptr %t2252
  store i64 %r2299, ptr %t2300
  %r2301 = load i64, ptr %t2300
  store i64 224, ptr %t2302
  %r2303 = load i64, ptr %t2145
  store i64 %r2303, ptr %t2304
  store i64 4096, ptr %t2305
  %r2306 = load i64, ptr %t2304
  %r2307 = load i64, ptr %t2305
  %r2308 = call i64 @rt_wquotient(i64 %r2306, i64 %r2307, i64 7)
  store i64 %r2308, ptr %t2309
  %r2310 = load i64, ptr %t2302
  %r2311 = load i64, ptr %t2309
  %r2312 = call i64 @rt_wadd(i64 %r2310, i64 %r2311, i64 7)
  store i64 %r2312, ptr %t2313
  %r2314 = load i64, ptr %t2313
  %r2315 = call i64 @rt_poke8(i64 %r2301,i64 %r2314)
  store i64 %r2315, ptr %t2316
  %r2317 = load i64, ptr %t2252
  store i64 %r2317, ptr %t2318
  store i64 1, ptr %t2319
  %r2320 = load i64, ptr %t2318
  %r2321 = load i64, ptr %t2319
  %r2322 = call i64 @rt_wadd(i64 %r2320, i64 %r2321, i64 7)
  store i64 %r2322, ptr %t2323
  %r2324 = load i64, ptr %t2323
  store i64 128, ptr %t2325
  %r2326 = load i64, ptr %t2145
  store i64 %r2326, ptr %t2327
  store i64 64, ptr %t2328
  %r2329 = load i64, ptr %t2327
  %r2330 = load i64, ptr %t2328
  %r2331 = call i64 @rt_wquotient(i64 %r2329, i64 %r2330, i64 7)
  store i64 %r2331, ptr %t2332
  store i64 64, ptr %t2333
  %r2334 = load i64, ptr %t2332
  %r2335 = load i64, ptr %t2333
  %r2336 = call i64 @rt_wremainder(i64 %r2334, i64 %r2335, i64 7)
  store i64 %r2336, ptr %t2337
  %r2338 = load i64, ptr %t2325
  %r2339 = load i64, ptr %t2337
  %r2340 = call i64 @rt_wadd(i64 %r2338, i64 %r2339, i64 7)
  store i64 %r2340, ptr %t2341
  %r2342 = load i64, ptr %t2341
  %r2343 = call i64 @rt_poke8(i64 %r2324,i64 %r2342)
  store i64 %r2343, ptr %t2344
  store i64 0, ptr %t2295
  br label %L2298
L2297:
  %r2345 = load i64, ptr %t2252
  store i64 %r2345, ptr %t2346
  %r2347 = load i64, ptr %t2346
  store i64 240, ptr %t2348
  %r2349 = load i64, ptr %t2145
  store i64 %r2349, ptr %t2350
  store i64 262144, ptr %t2351
  %r2352 = load i64, ptr %t2350
  %r2353 = load i64, ptr %t2351
  %r2354 = call i64 @rt_wquotient(i64 %r2352, i64 %r2353, i64 7)
  store i64 %r2354, ptr %t2355
  %r2356 = load i64, ptr %t2348
  %r2357 = load i64, ptr %t2355
  %r2358 = call i64 @rt_wadd(i64 %r2356, i64 %r2357, i64 7)
  store i64 %r2358, ptr %t2359
  %r2360 = load i64, ptr %t2359
  %r2361 = call i64 @rt_poke8(i64 %r2347,i64 %r2360)
  store i64 %r2361, ptr %t2362
  %r2363 = load i64, ptr %t2252
  store i64 %r2363, ptr %t2364
  store i64 1, ptr %t2365
  %r2366 = load i64, ptr %t2364
  %r2367 = load i64, ptr %t2365
  %r2368 = call i64 @rt_wadd(i64 %r2366, i64 %r2367, i64 7)
  store i64 %r2368, ptr %t2369
  %r2370 = load i64, ptr %t2369
  store i64 128, ptr %t2371
  %r2372 = load i64, ptr %t2145
  store i64 %r2372, ptr %t2373
  store i64 4096, ptr %t2374
  %r2375 = load i64, ptr %t2373
  %r2376 = load i64, ptr %t2374
  %r2377 = call i64 @rt_wquotient(i64 %r2375, i64 %r2376, i64 7)
  store i64 %r2377, ptr %t2378
  store i64 64, ptr %t2379
  %r2380 = load i64, ptr %t2378
  %r2381 = load i64, ptr %t2379
  %r2382 = call i64 @rt_wremainder(i64 %r2380, i64 %r2381, i64 7)
  store i64 %r2382, ptr %t2383
  %r2384 = load i64, ptr %t2371
  %r2385 = load i64, ptr %t2383
  %r2386 = call i64 @rt_wadd(i64 %r2384, i64 %r2385, i64 7)
  store i64 %r2386, ptr %t2387
  %r2388 = load i64, ptr %t2387
  %r2389 = call i64 @rt_poke8(i64 %r2370,i64 %r2388)
  store i64 %r2389, ptr %t2390
  %r2391 = load i64, ptr %t2252
  store i64 %r2391, ptr %t2392
  store i64 2, ptr %t2393
  %r2394 = load i64, ptr %t2392
  %r2395 = load i64, ptr %t2393
  %r2396 = call i64 @rt_wadd(i64 %r2394, i64 %r2395, i64 7)
  store i64 %r2396, ptr %t2397
  %r2398 = load i64, ptr %t2397
  store i64 128, ptr %t2399
  %r2400 = load i64, ptr %t2145
  store i64 %r2400, ptr %t2401
  store i64 64, ptr %t2402
  %r2403 = load i64, ptr %t2401
  %r2404 = load i64, ptr %t2402
  %r2405 = call i64 @rt_wquotient(i64 %r2403, i64 %r2404, i64 7)
  store i64 %r2405, ptr %t2406
  store i64 64, ptr %t2407
  %r2408 = load i64, ptr %t2406
  %r2409 = load i64, ptr %t2407
  %r2410 = call i64 @rt_wremainder(i64 %r2408, i64 %r2409, i64 7)
  store i64 %r2410, ptr %t2411
  %r2412 = load i64, ptr %t2399
  %r2413 = load i64, ptr %t2411
  %r2414 = call i64 @rt_wadd(i64 %r2412, i64 %r2413, i64 7)
  store i64 %r2414, ptr %t2415
  %r2416 = load i64, ptr %t2415
  %r2417 = call i64 @rt_poke8(i64 %r2398,i64 %r2416)
  store i64 %r2417, ptr %t2418
  store i64 0, ptr %t2295
  br label %L2298
L2298:
  %r2419 = load i64, ptr %t2295
  store i64 %r2419, ptr %t2263
  br label %L2266
L2266:
  %r2420 = load i64, ptr %t2252
  store i64 %r2420, ptr %t2421
  %r2422 = load i64, ptr %t2220
  store i64 %r2422, ptr %t2423
  %r2424 = load i64, ptr %t2421
  %r2425 = load i64, ptr %t2423
  %r2426 = call i64 @rt_wadd(i64 %r2424, i64 %r2425, i64 7)
  store i64 %r2426, ptr %t2427
  store i64 1, ptr %t2428
  %r2429 = load i64, ptr %t2427
  %r2430 = load i64, ptr %t2428
  %r2431 = call i64 @rt_wsub(i64 %r2429, i64 %r2430, i64 7)
  store i64 %r2431, ptr %t2432
  %r2433 = load i64, ptr %t2432
  store i64 128, ptr %t2434
  %r2435 = load i64, ptr %t2145
  store i64 %r2435, ptr %t2436
  store i64 64, ptr %t2437
  %r2438 = load i64, ptr %t2436
  %r2439 = load i64, ptr %t2437
  %r2440 = call i64 @rt_wremainder(i64 %r2438, i64 %r2439, i64 7)
  store i64 %r2440, ptr %t2441
  %r2442 = load i64, ptr %t2434
  %r2443 = load i64, ptr %t2441
  %r2444 = call i64 @rt_wadd(i64 %r2442, i64 %r2443, i64 7)
  store i64 %r2444, ptr %t2445
  %r2446 = load i64, ptr %t2445
  %r2447 = call i64 @rt_poke8(i64 %r2433,i64 %r2446)
  store i64 %r2447, ptr %t2448
  %r2449 = load i64, ptr %t2176
  store i64 %r2449, ptr %t2450
  %r2451 = load i64, ptr %t2450
  %r2452 = load i64, ptr %t2183
  store i64 %r2452, ptr %t2453
  %r2454 = load i64, ptr %t2220
  store i64 %r2454, ptr %t2455
  %r2456 = load i64, ptr %t2453
  %r2457 = load i64, ptr %t2455
  %r2458 = call i64 @rt_wadd(i64 %r2456, i64 %r2457, i64 7)
  store i64 %r2458, ptr %t2459
  %r2460 = load i64, ptr %t2459
  %r2461 = call i64 @rt_poke(i64 %r2451,i64 %r2460)
  store i64 %r2461, ptr %t2462
  store i64 0, ptr %t2463
  %r2464 = load i64, ptr %t2463
  ret i64 %r2464
}
define i64 @rt_str_len(i64 %a89) {
entry:
  %t2465 = alloca i64
  %t2467 = alloca i64
  %t2470 = alloca i64
  %t2473 = alloca i64
  store i64 %a89, ptr %t2465
  %r2466 = load i64, ptr %t2465
  store i64 %r2466, ptr %t2467
  %r2468 = load i64, ptr %t2467
  %r2469 = call i64 @rt_sv_obj(i64 %r2468)
  store i64 %r2469, ptr %t2470
  %r2471 = load i64, ptr %t2470
  %r2472 = call i64 @rt_peek(i64 %r2471)
  store i64 %r2472, ptr %t2473
  %r2474 = load i64, ptr %t2473
  ret i64 %r2474
}
define i64 @rt_str_cstr(i64 %a90) {
entry:
  %t2475 = alloca i64
  %t2477 = alloca i64
  %t2480 = alloca i64
  %t2482 = alloca i64
  %t2484 = alloca i64
  %t2487 = alloca i64
  %t2490 = alloca i64
  %t2491 = alloca i64
  %t2495 = alloca i64
  %t2498 = alloca i64
  %t2500 = alloca i64
  %t2502 = alloca i64
  %t2505 = alloca i64
  %t2508 = alloca i64
  %t2510 = alloca i64
  %t2513 = alloca i64
  %t2517 = alloca i64
  %t2519 = alloca i64
  %t2522 = alloca i64
  %t2524 = alloca i64
  %t2526 = alloca i64
  %t2529 = alloca i64
  %t2532 = alloca i64
  store i64 %a90, ptr %t2475
  %r2476 = load i64, ptr %t2475
  store i64 %r2476, ptr %t2477
  %r2478 = load i64, ptr %t2477
  %r2479 = call i64 @rt_sv_obj(i64 %r2478)
  store i64 %r2479, ptr %t2480
  %r2481 = load i64, ptr %t2480
  store i64 %r2481, ptr %t2482
  %r2483 = load i64, ptr %t2482
  store i64 %r2483, ptr %t2484
  %r2485 = load i64, ptr %t2484
  %r2486 = load i64, ptr %t2482
  store i64 %r2486, ptr %t2487
  %r2488 = load i64, ptr %t2487
  %r2489 = call i64 @rt_peek(i64 %r2488)
  store i64 %r2489, ptr %t2490
  store i64 1, ptr %t2491
  %r2492 = load i64, ptr %t2490
  %r2493 = load i64, ptr %t2491
  %r2494 = call i64 @rt_wadd(i64 %r2492, i64 %r2493, i64 7)
  store i64 %r2494, ptr %t2495
  %r2496 = load i64, ptr %t2495
  %r2497 = call i64 @rt_s_reserve(i64 %r2485,i64 %r2496)
  store i64 %r2497, ptr %t2498
  %r2499 = load i64, ptr %t2482
  store i64 %r2499, ptr %t2500
  %r2501 = load i64, ptr %t2500
  store i64 2, ptr %t2502
  %r2503 = load i64, ptr %t2502
  %r2504 = call i64 @rt_at(i64 %r2501,i64 %r2503)
  store i64 %r2504, ptr %t2505
  %r2506 = load i64, ptr %t2505
  %r2507 = call i64 @rt_peek(i64 %r2506)
  store i64 %r2507, ptr %t2508
  %r2509 = load i64, ptr %t2482
  store i64 %r2509, ptr %t2510
  %r2511 = load i64, ptr %t2510
  %r2512 = call i64 @rt_peek(i64 %r2511)
  store i64 %r2512, ptr %t2513
  %r2514 = load i64, ptr %t2508
  %r2515 = load i64, ptr %t2513
  %r2516 = call i64 @rt_wadd(i64 %r2514, i64 %r2515, i64 7)
  store i64 %r2516, ptr %t2517
  %r2518 = load i64, ptr %t2517
  store i64 0, ptr %t2519
  %r2520 = load i64, ptr %t2519
  %r2521 = call i64 @rt_poke8(i64 %r2518,i64 %r2520)
  store i64 %r2521, ptr %t2522
  %r2523 = load i64, ptr %t2482
  store i64 %r2523, ptr %t2524
  %r2525 = load i64, ptr %t2524
  store i64 2, ptr %t2526
  %r2527 = load i64, ptr %t2526
  %r2528 = call i64 @rt_at(i64 %r2525,i64 %r2527)
  store i64 %r2528, ptr %t2529
  %r2530 = load i64, ptr %t2529
  %r2531 = call i64 @rt_peek(i64 %r2530)
  store i64 %r2531, ptr %t2532
  %r2533 = load i64, ptr %t2532
  ret i64 %r2533
}
define i64 @rt_s_append(i64 %a91,i64 %a92,i64 %a93) {
entry:
  %t2534 = alloca i64
  %t2535 = alloca i64
  %t2536 = alloca i64
  %t2538 = alloca i64
  %t2541 = alloca i64
  %t2543 = alloca i64
  %t2545 = alloca i64
  %t2548 = alloca i64
  %t2550 = alloca i64
  %t2552 = alloca i64
  %t2553 = alloca i64
  %t2558 = alloca i64
  %t2566 = alloca i64
  %t2569 = alloca i64
  %t2571 = alloca i64
  %t2575 = alloca i64
  %t2578 = alloca i64
  %t2580 = alloca i64
  %t2582 = alloca i64
  %t2585 = alloca i64
  %t2588 = alloca i64
  %t2590 = alloca i64
  %t2594 = alloca i64
  %t2597 = alloca i64
  %t2600 = alloca i64
  %t2606 = alloca i64
  %t2561 = alloca i64
  %t2608 = alloca i64
  %t2611 = alloca i64
  %t2613 = alloca i64
  %t2617 = alloca i64
  %t2620 = alloca i64
  store i64 %a91, ptr %t2534
  store i64 %a92, ptr %t2535
  store i64 %a93, ptr %t2536
  %r2537 = load i64, ptr %t2534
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
  %r2551 = load i64, ptr %t2536
  store i64 %r2551, ptr %t2552
  store i64 0, ptr %t2553
  %r2554 = load i64, ptr %t2552
  %r2555 = load i64, ptr %t2553
  %r2556 = icmp sgt i64 %r2554, %r2555
  %r2557 = zext i1 %r2556 to i64
  store i64 %r2557, ptr %t2558
  %r2559 = load i64, ptr %t2558
  %r2560 = icmp ne i64 %r2559, 0
  store i64 zeroinitializer, ptr %t2561
  br i1 %r2560, label %L2562, label %L2564
L2562:
  %r2565 = load i64, ptr %t2543
  store i64 %r2565, ptr %t2566
  %r2567 = load i64, ptr %t2566
  %r2568 = load i64, ptr %t2550
  store i64 %r2568, ptr %t2569
  %r2570 = load i64, ptr %t2536
  store i64 %r2570, ptr %t2571
  %r2572 = load i64, ptr %t2569
  %r2573 = load i64, ptr %t2571
  %r2574 = call i64 @rt_wadd(i64 %r2572, i64 %r2573, i64 7)
  store i64 %r2574, ptr %t2575
  %r2576 = load i64, ptr %t2575
  %r2577 = call i64 @rt_s_reserve(i64 %r2567,i64 %r2576)
  store i64 %r2577, ptr %t2578
  %r2579 = load i64, ptr %t2543
  store i64 %r2579, ptr %t2580
  %r2581 = load i64, ptr %t2580
  store i64 2, ptr %t2582
  %r2583 = load i64, ptr %t2582
  %r2584 = call i64 @rt_at(i64 %r2581,i64 %r2583)
  store i64 %r2584, ptr %t2585
  %r2586 = load i64, ptr %t2585
  %r2587 = call i64 @rt_peek(i64 %r2586)
  store i64 %r2587, ptr %t2588
  %r2589 = load i64, ptr %t2550
  store i64 %r2589, ptr %t2590
  %r2591 = load i64, ptr %t2588
  %r2592 = load i64, ptr %t2590
  %r2593 = call i64 @rt_wadd(i64 %r2591, i64 %r2592, i64 7)
  store i64 %r2593, ptr %t2594
  %r2595 = load i64, ptr %t2594
  %r2596 = load i64, ptr %t2535
  store i64 %r2596, ptr %t2597
  %r2598 = load i64, ptr %t2597
  %r2599 = load i64, ptr %t2536
  store i64 %r2599, ptr %t2600
  %r2601 = load i64, ptr %t2600
  %r2602 = load i64, ptr %t2594
  %r2603 = load i64, ptr %t2597
  %r2604 = load i64, ptr %t2600
  %r2605 = call i64 @memcpy(i64 %r2602, i64 %r2603, i64 %r2604)
  store i64 %r2605, ptr %t2606
  store i64 0, ptr %t2561
  br label %L2564
L2564:
  %r2607 = load i64, ptr %t2543
  store i64 %r2607, ptr %t2608
  %r2609 = load i64, ptr %t2608
  %r2610 = load i64, ptr %t2550
  store i64 %r2610, ptr %t2611
  %r2612 = load i64, ptr %t2536
  store i64 %r2612, ptr %t2613
  %r2614 = load i64, ptr %t2611
  %r2615 = load i64, ptr %t2613
  %r2616 = call i64 @rt_wadd(i64 %r2614, i64 %r2615, i64 7)
  store i64 %r2616, ptr %t2617
  %r2618 = load i64, ptr %t2617
  %r2619 = call i64 @rt_poke(i64 %r2609,i64 %r2618)
  store i64 %r2619, ptr %t2620
  ret i64 0
}
define i64 @rt_str_push_bytes(i64 %a94,i64 %a95,i64 %a96) {
entry:
  %t2621 = alloca i64
  %t2622 = alloca i64
  %t2623 = alloca i64
  %t2625 = alloca i64
  %t2626 = alloca i64
  %t2631 = alloca i64
  %t2639 = alloca i64
  %t2634 = alloca i64
  %t2641 = alloca i64
  %t2644 = alloca i64
  %t2647 = alloca i64
  %t2650 = alloca i64
  %t2651 = alloca i64
  store i64 %a94, ptr %t2621
  store i64 %a95, ptr %t2622
  store i64 %a96, ptr %t2623
  %r2624 = load i64, ptr %t2623
  store i64 %r2624, ptr %t2625
  store i64 0, ptr %t2626
  %r2627 = load i64, ptr %t2625
  %r2628 = load i64, ptr %t2626
  %r2629 = icmp slt i64 %r2627, %r2628
  %r2630 = zext i1 %r2629 to i64
  store i64 %r2630, ptr %t2631
  %r2632 = load i64, ptr %t2631
  %r2633 = icmp ne i64 %r2632, 0
  store i64 zeroinitializer, ptr %t2634
  br i1 %r2633, label %L2635, label %L2637
L2635:
  %r2638 = call i64 @rt_sv_fail()
  store i64 %r2638, ptr %t2639
  store i64 0, ptr %t2634
  br label %L2637
L2637:
  %r2640 = load i64, ptr %t2621
  store i64 %r2640, ptr %t2641
  %r2642 = load i64, ptr %t2641
  %r2643 = load i64, ptr %t2622
  store i64 %r2643, ptr %t2644
  %r2645 = load i64, ptr %t2644
  %r2646 = load i64, ptr %t2623
  store i64 %r2646, ptr %t2647
  %r2648 = load i64, ptr %t2647
  %r2649 = call i64 @rt_s_append(i64 %r2642,i64 %r2645,i64 %r2648)
  store i64 %r2649, ptr %t2650
  store i64 0, ptr %t2651
  %r2652 = load i64, ptr %t2651
  ret i64 %r2652
}
define i64 @rt_str_push_handle(i64 %a97,i64 %a98) {
entry:
  %t2653 = alloca i64
  %t2654 = alloca i64
  %t2656 = alloca i64
  %t2659 = alloca i64
  %t2662 = alloca i64
  %t2664 = alloca i64
  %t2666 = alloca i64
  %t2669 = alloca i64
  %t2671 = alloca i64
  %t2673 = alloca i64
  %t2676 = alloca i64
  %t2678 = alloca i64
  %t2680 = alloca i64
  %t2681 = alloca i64
  %t2686 = alloca i64
  %t2694 = alloca i64
  %t2697 = alloca i64
  %t2699 = alloca i64
  %t2703 = alloca i64
  %t2706 = alloca i64
  %t2708 = alloca i64
  %t2710 = alloca i64
  %t2713 = alloca i64
  %t2716 = alloca i64
  %t2718 = alloca i64
  %t2722 = alloca i64
  %t2725 = alloca i64
  %t2728 = alloca i64
  %t2730 = alloca i64
  %t2733 = alloca i64
  %t2736 = alloca i64
  %t2739 = alloca i64
  %t2745 = alloca i64
  %t2689 = alloca i64
  %t2747 = alloca i64
  %t2750 = alloca i64
  %t2752 = alloca i64
  %t2756 = alloca i64
  %t2759 = alloca i64
  %t2760 = alloca i64
  store i64 %a97, ptr %t2653
  store i64 %a98, ptr %t2654
  %r2655 = load i64, ptr %t2654
  store i64 %r2655, ptr %t2656
  %r2657 = load i64, ptr %t2656
  %r2658 = call i64 @rt_sv_obj(i64 %r2657)
  store i64 %r2658, ptr %t2659
  %r2660 = load i64, ptr %t2659
  %r2661 = call i64 @rt_peek(i64 %r2660)
  store i64 %r2661, ptr %t2662
  %r2663 = load i64, ptr %t2662
  store i64 %r2663, ptr %t2664
  %r2665 = load i64, ptr %t2653
  store i64 %r2665, ptr %t2666
  %r2667 = load i64, ptr %t2666
  %r2668 = call i64 @rt_sv_obj(i64 %r2667)
  store i64 %r2668, ptr %t2669
  %r2670 = load i64, ptr %t2669
  store i64 %r2670, ptr %t2671
  %r2672 = load i64, ptr %t2671
  store i64 %r2672, ptr %t2673
  %r2674 = load i64, ptr %t2673
  %r2675 = call i64 @rt_peek(i64 %r2674)
  store i64 %r2675, ptr %t2676
  %r2677 = load i64, ptr %t2676
  store i64 %r2677, ptr %t2678
  %r2679 = load i64, ptr %t2664
  store i64 %r2679, ptr %t2680
  store i64 0, ptr %t2681
  %r2682 = load i64, ptr %t2680
  %r2683 = load i64, ptr %t2681
  %r2684 = icmp sgt i64 %r2682, %r2683
  %r2685 = zext i1 %r2684 to i64
  store i64 %r2685, ptr %t2686
  %r2687 = load i64, ptr %t2686
  %r2688 = icmp ne i64 %r2687, 0
  store i64 zeroinitializer, ptr %t2689
  br i1 %r2688, label %L2690, label %L2692
L2690:
  %r2693 = load i64, ptr %t2671
  store i64 %r2693, ptr %t2694
  %r2695 = load i64, ptr %t2694
  %r2696 = load i64, ptr %t2678
  store i64 %r2696, ptr %t2697
  %r2698 = load i64, ptr %t2664
  store i64 %r2698, ptr %t2699
  %r2700 = load i64, ptr %t2697
  %r2701 = load i64, ptr %t2699
  %r2702 = call i64 @rt_wadd(i64 %r2700, i64 %r2701, i64 7)
  store i64 %r2702, ptr %t2703
  %r2704 = load i64, ptr %t2703
  %r2705 = call i64 @rt_s_reserve(i64 %r2695,i64 %r2704)
  store i64 %r2705, ptr %t2706
  %r2707 = load i64, ptr %t2671
  store i64 %r2707, ptr %t2708
  %r2709 = load i64, ptr %t2708
  store i64 2, ptr %t2710
  %r2711 = load i64, ptr %t2710
  %r2712 = call i64 @rt_at(i64 %r2709,i64 %r2711)
  store i64 %r2712, ptr %t2713
  %r2714 = load i64, ptr %t2713
  %r2715 = call i64 @rt_peek(i64 %r2714)
  store i64 %r2715, ptr %t2716
  %r2717 = load i64, ptr %t2678
  store i64 %r2717, ptr %t2718
  %r2719 = load i64, ptr %t2716
  %r2720 = load i64, ptr %t2718
  %r2721 = call i64 @rt_wadd(i64 %r2719, i64 %r2720, i64 7)
  store i64 %r2721, ptr %t2722
  %r2723 = load i64, ptr %t2722
  %r2724 = load i64, ptr %t2654
  store i64 %r2724, ptr %t2725
  %r2726 = load i64, ptr %t2725
  %r2727 = call i64 @rt_sv_obj(i64 %r2726)
  store i64 %r2727, ptr %t2728
  %r2729 = load i64, ptr %t2728
  store i64 2, ptr %t2730
  %r2731 = load i64, ptr %t2730
  %r2732 = call i64 @rt_at(i64 %r2729,i64 %r2731)
  store i64 %r2732, ptr %t2733
  %r2734 = load i64, ptr %t2733
  %r2735 = call i64 @rt_peek(i64 %r2734)
  store i64 %r2735, ptr %t2736
  %r2737 = load i64, ptr %t2736
  %r2738 = load i64, ptr %t2664
  store i64 %r2738, ptr %t2739
  %r2740 = load i64, ptr %t2739
  %r2741 = load i64, ptr %t2722
  %r2742 = load i64, ptr %t2736
  %r2743 = load i64, ptr %t2739
  %r2744 = call i64 @memcpy(i64 %r2741, i64 %r2742, i64 %r2743)
  store i64 %r2744, ptr %t2745
  store i64 0, ptr %t2689
  br label %L2692
L2692:
  %r2746 = load i64, ptr %t2671
  store i64 %r2746, ptr %t2747
  %r2748 = load i64, ptr %t2747
  %r2749 = load i64, ptr %t2678
  store i64 %r2749, ptr %t2750
  %r2751 = load i64, ptr %t2664
  store i64 %r2751, ptr %t2752
  %r2753 = load i64, ptr %t2750
  %r2754 = load i64, ptr %t2752
  %r2755 = call i64 @rt_wadd(i64 %r2753, i64 %r2754, i64 7)
  store i64 %r2755, ptr %t2756
  %r2757 = load i64, ptr %t2756
  %r2758 = call i64 @rt_poke(i64 %r2748,i64 %r2757)
  store i64 %r2758, ptr %t2759
  store i64 0, ptr %t2760
  %r2761 = load i64, ptr %t2760
  ret i64 %r2761
}
define i64 @rt_str_push_cstr(i64 %a99,i64 %a100) {
entry:
  %t2762 = alloca i64
  %t2763 = alloca i64
  %t2764 = alloca i64
  %t2766 = alloca i64
  %t2771 = alloca i64
  %t2773 = alloca i64
  %t2777 = alloca i64
  %t2780 = alloca i64
  %t2781 = alloca i64
  %t2786 = alloca i64
  %t2789 = alloca i64
  %t2793 = alloca i64
  %t2796 = alloca i64
  %t2799 = alloca i64
  %t2802 = alloca i64
  %t2805 = alloca i64
  %t2806 = alloca i64
  store i64 %a99, ptr %t2762
  store i64 %a100, ptr %t2763
  store i64 0, ptr %t2764
  %r2765 = load i64, ptr %t2764
  store i64 %r2765, ptr %t2766
  br label %L2767
L2767:
  %r2770 = load i64, ptr %t2763
  store i64 %r2770, ptr %t2771
  %r2772 = load i64, ptr %t2766
  store i64 %r2772, ptr %t2773
  %r2774 = load i64, ptr %t2771
  %r2775 = load i64, ptr %t2773
  %r2776 = call i64 @rt_wadd(i64 %r2774, i64 %r2775, i64 7)
  store i64 %r2776, ptr %t2777
  %r2778 = load i64, ptr %t2777
  %r2779 = call i64 @rt_peek8(i64 %r2778)
  store i64 %r2779, ptr %t2780
  store i64 0, ptr %t2781
  %r2782 = load i64, ptr %t2780
  %r2783 = load i64, ptr %t2781
  %r2784 = icmp ne i64 %r2782, %r2783
  %r2785 = zext i1 %r2784 to i64
  store i64 %r2785, ptr %t2786
  %r2787 = load i64, ptr %t2786
  %r2788 = icmp ne i64 %r2787, 0
  br i1 %r2788, label %L2768, label %L2769
L2768:
  store i64 1, ptr %t2789
  %r2790 = load i64, ptr %t2766
  %r2791 = load i64, ptr %t2789
  %r2792 = call i64 @rt_wadd(i64 %r2790, i64 %r2791, i64 7)
  store i64 %r2792, ptr %t2793
  %r2794 = load i64, ptr %t2793
  store i64 %r2794, ptr %t2766
  br label %L2767
L2769:
  %r2795 = load i64, ptr %t2762
  store i64 %r2795, ptr %t2796
  %r2797 = load i64, ptr %t2796
  %r2798 = load i64, ptr %t2763
  store i64 %r2798, ptr %t2799
  %r2800 = load i64, ptr %t2799
  %r2801 = load i64, ptr %t2766
  store i64 %r2801, ptr %t2802
  %r2803 = load i64, ptr %t2802
  %r2804 = call i64 @rt_s_append(i64 %r2797,i64 %r2800,i64 %r2803)
  store i64 %r2804, ptr %t2805
  store i64 0, ptr %t2806
  %r2807 = load i64, ptr %t2806
  ret i64 %r2807
}
define i64 @rt_decimal_digits(i64 %a101) {
entry:
  %t2808 = alloca i64
  %t2810 = alloca i64
  %t2811 = alloca i64
  %t2816 = alloca i64
  %t2824 = alloca i64
  %t2825 = alloca i64
  %t2830 = alloca i64
  %t2838 = alloca i64
  %t2839 = alloca i64
  %t2844 = alloca i64
  %t2851 = alloca i64
  %t2847 = alloca i64
  %t2855 = alloca i64
  %t2856 = alloca i64
  %t2861 = alloca i64
  %t2868 = alloca i64
  %t2864 = alloca i64
  %t2872 = alloca i64
  %t2873 = alloca i64
  %t2878 = alloca i64
  %t2885 = alloca i64
  %t2881 = alloca i64
  %t2889 = alloca i64
  %t2890 = alloca i64
  %t2895 = alloca i64
  %t2902 = alloca i64
  %t2898 = alloca i64
  %t2905 = alloca i64
  %t2833 = alloca i64
  %t2909 = alloca i64
  %t2910 = alloca i64
  %t2915 = alloca i64
  %t2922 = alloca i64
  %t2918 = alloca i64
  %t2926 = alloca i64
  %t2927 = alloca i64
  %t2932 = alloca i64
  %t2939 = alloca i64
  %t2935 = alloca i64
  %t2943 = alloca i64
  %t2944 = alloca i64
  %t2949 = alloca i64
  %t2956 = alloca i64
  %t2952 = alloca i64
  %t2960 = alloca i64
  %t2961 = alloca i64
  %t2966 = alloca i64
  %t2973 = alloca i64
  %t2969 = alloca i64
  %t2976 = alloca i64
  %t2819 = alloca i64
  %t2980 = alloca i64
  %t2981 = alloca i64
  %t2986 = alloca i64
  %t2994 = alloca i64
  %t2995 = alloca i64
  %t3000 = alloca i64
  %t3007 = alloca i64
  %t3003 = alloca i64
  %t3011 = alloca i64
  %t3012 = alloca i64
  %t3017 = alloca i64
  %t3024 = alloca i64
  %t3020 = alloca i64
  %t3028 = alloca i64
  %t3029 = alloca i64
  %t3034 = alloca i64
  %t3041 = alloca i64
  %t3037 = alloca i64
  %t3045 = alloca i64
  %t3046 = alloca i64
  %t3051 = alloca i64
  %t3058 = alloca i64
  %t3054 = alloca i64
  %t3061 = alloca i64
  %t2989 = alloca i64
  %t3065 = alloca i64
  %t3066 = alloca i64
  %t3071 = alloca i64
  %t3078 = alloca i64
  %t3074 = alloca i64
  %t3082 = alloca i64
  %t3083 = alloca i64
  %t3088 = alloca i64
  %t3095 = alloca i64
  %t3091 = alloca i64
  %t3099 = alloca i64
  %t3100 = alloca i64
  %t3105 = alloca i64
  %t3112 = alloca i64
  %t3108 = alloca i64
  %t3115 = alloca i64
  store i64 %a101, ptr %t2808
  %r2809 = load i64, ptr %t2808
  store i64 %r2809, ptr %t2810
  store i64 -10000000000, ptr %t2811
  %r2812 = load i64, ptr %t2810
  %r2813 = load i64, ptr %t2811
  %r2814 = icmp sgt i64 %r2812, %r2813
  %r2815 = zext i1 %r2814 to i64
  store i64 %r2815, ptr %t2816
  %r2817 = load i64, ptr %t2816
  %r2818 = icmp ne i64 %r2817, 0
  store i64 zeroinitializer, ptr %t2819
  br i1 %r2818, label %L2820, label %L2822
L2820:
  %r2823 = load i64, ptr %t2808
  store i64 %r2823, ptr %t2824
  store i64 -100000, ptr %t2825
  %r2826 = load i64, ptr %t2824
  %r2827 = load i64, ptr %t2825
  %r2828 = icmp sgt i64 %r2826, %r2827
  %r2829 = zext i1 %r2828 to i64
  store i64 %r2829, ptr %t2830
  %r2831 = load i64, ptr %t2830
  %r2832 = icmp ne i64 %r2831, 0
  store i64 zeroinitializer, ptr %t2833
  br i1 %r2832, label %L2834, label %L2836
L2834:
  %r2837 = load i64, ptr %t2808
  store i64 %r2837, ptr %t2838
  store i64 -10, ptr %t2839
  %r2840 = load i64, ptr %t2838
  %r2841 = load i64, ptr %t2839
  %r2842 = icmp sgt i64 %r2840, %r2841
  %r2843 = zext i1 %r2842 to i64
  store i64 %r2843, ptr %t2844
  %r2845 = load i64, ptr %t2844
  %r2846 = icmp ne i64 %r2845, 0
  store i64 zeroinitializer, ptr %t2847
  br i1 %r2846, label %L2848, label %L2850
L2848:
  store i64 1, ptr %t2851
  %r2852 = load i64, ptr %t2851
  ret i64 %r2852
L2853:
  store i64 0, ptr %t2847
  br label %L2850
L2850:
  %r2854 = load i64, ptr %t2808
  store i64 %r2854, ptr %t2855
  store i64 -100, ptr %t2856
  %r2857 = load i64, ptr %t2855
  %r2858 = load i64, ptr %t2856
  %r2859 = icmp sgt i64 %r2857, %r2858
  %r2860 = zext i1 %r2859 to i64
  store i64 %r2860, ptr %t2861
  %r2862 = load i64, ptr %t2861
  %r2863 = icmp ne i64 %r2862, 0
  store i64 zeroinitializer, ptr %t2864
  br i1 %r2863, label %L2865, label %L2867
L2865:
  store i64 2, ptr %t2868
  %r2869 = load i64, ptr %t2868
  ret i64 %r2869
L2870:
  store i64 0, ptr %t2864
  br label %L2867
L2867:
  %r2871 = load i64, ptr %t2808
  store i64 %r2871, ptr %t2872
  store i64 -1000, ptr %t2873
  %r2874 = load i64, ptr %t2872
  %r2875 = load i64, ptr %t2873
  %r2876 = icmp sgt i64 %r2874, %r2875
  %r2877 = zext i1 %r2876 to i64
  store i64 %r2877, ptr %t2878
  %r2879 = load i64, ptr %t2878
  %r2880 = icmp ne i64 %r2879, 0
  store i64 zeroinitializer, ptr %t2881
  br i1 %r2880, label %L2882, label %L2884
L2882:
  store i64 3, ptr %t2885
  %r2886 = load i64, ptr %t2885
  ret i64 %r2886
L2887:
  store i64 0, ptr %t2881
  br label %L2884
L2884:
  %r2888 = load i64, ptr %t2808
  store i64 %r2888, ptr %t2889
  store i64 -10000, ptr %t2890
  %r2891 = load i64, ptr %t2889
  %r2892 = load i64, ptr %t2890
  %r2893 = icmp sgt i64 %r2891, %r2892
  %r2894 = zext i1 %r2893 to i64
  store i64 %r2894, ptr %t2895
  %r2896 = load i64, ptr %t2895
  %r2897 = icmp ne i64 %r2896, 0
  store i64 zeroinitializer, ptr %t2898
  br i1 %r2897, label %L2899, label %L2901
L2899:
  store i64 4, ptr %t2902
  %r2903 = load i64, ptr %t2902
  ret i64 %r2903
L2904:
  store i64 0, ptr %t2898
  br label %L2901
L2901:
  store i64 5, ptr %t2905
  %r2906 = load i64, ptr %t2905
  ret i64 %r2906
L2907:
  store i64 0, ptr %t2833
  br label %L2836
L2836:
  %r2908 = load i64, ptr %t2808
  store i64 %r2908, ptr %t2909
  store i64 -1000000, ptr %t2910
  %r2911 = load i64, ptr %t2909
  %r2912 = load i64, ptr %t2910
  %r2913 = icmp sgt i64 %r2911, %r2912
  %r2914 = zext i1 %r2913 to i64
  store i64 %r2914, ptr %t2915
  %r2916 = load i64, ptr %t2915
  %r2917 = icmp ne i64 %r2916, 0
  store i64 zeroinitializer, ptr %t2918
  br i1 %r2917, label %L2919, label %L2921
L2919:
  store i64 6, ptr %t2922
  %r2923 = load i64, ptr %t2922
  ret i64 %r2923
L2924:
  store i64 0, ptr %t2918
  br label %L2921
L2921:
  %r2925 = load i64, ptr %t2808
  store i64 %r2925, ptr %t2926
  store i64 -10000000, ptr %t2927
  %r2928 = load i64, ptr %t2926
  %r2929 = load i64, ptr %t2927
  %r2930 = icmp sgt i64 %r2928, %r2929
  %r2931 = zext i1 %r2930 to i64
  store i64 %r2931, ptr %t2932
  %r2933 = load i64, ptr %t2932
  %r2934 = icmp ne i64 %r2933, 0
  store i64 zeroinitializer, ptr %t2935
  br i1 %r2934, label %L2936, label %L2938
L2936:
  store i64 7, ptr %t2939
  %r2940 = load i64, ptr %t2939
  ret i64 %r2940
L2941:
  store i64 0, ptr %t2935
  br label %L2938
L2938:
  %r2942 = load i64, ptr %t2808
  store i64 %r2942, ptr %t2943
  store i64 -100000000, ptr %t2944
  %r2945 = load i64, ptr %t2943
  %r2946 = load i64, ptr %t2944
  %r2947 = icmp sgt i64 %r2945, %r2946
  %r2948 = zext i1 %r2947 to i64
  store i64 %r2948, ptr %t2949
  %r2950 = load i64, ptr %t2949
  %r2951 = icmp ne i64 %r2950, 0
  store i64 zeroinitializer, ptr %t2952
  br i1 %r2951, label %L2953, label %L2955
L2953:
  store i64 8, ptr %t2956
  %r2957 = load i64, ptr %t2956
  ret i64 %r2957
L2958:
  store i64 0, ptr %t2952
  br label %L2955
L2955:
  %r2959 = load i64, ptr %t2808
  store i64 %r2959, ptr %t2960
  store i64 -1000000000, ptr %t2961
  %r2962 = load i64, ptr %t2960
  %r2963 = load i64, ptr %t2961
  %r2964 = icmp sgt i64 %r2962, %r2963
  %r2965 = zext i1 %r2964 to i64
  store i64 %r2965, ptr %t2966
  %r2967 = load i64, ptr %t2966
  %r2968 = icmp ne i64 %r2967, 0
  store i64 zeroinitializer, ptr %t2969
  br i1 %r2968, label %L2970, label %L2972
L2970:
  store i64 9, ptr %t2973
  %r2974 = load i64, ptr %t2973
  ret i64 %r2974
L2975:
  store i64 0, ptr %t2969
  br label %L2972
L2972:
  store i64 10, ptr %t2976
  %r2977 = load i64, ptr %t2976
  ret i64 %r2977
L2978:
  store i64 0, ptr %t2819
  br label %L2822
L2822:
  %r2979 = load i64, ptr %t2808
  store i64 %r2979, ptr %t2980
  store i64 -1000000000000000, ptr %t2981
  %r2982 = load i64, ptr %t2980
  %r2983 = load i64, ptr %t2981
  %r2984 = icmp sgt i64 %r2982, %r2983
  %r2985 = zext i1 %r2984 to i64
  store i64 %r2985, ptr %t2986
  %r2987 = load i64, ptr %t2986
  %r2988 = icmp ne i64 %r2987, 0
  store i64 zeroinitializer, ptr %t2989
  br i1 %r2988, label %L2990, label %L2992
L2990:
  %r2993 = load i64, ptr %t2808
  store i64 %r2993, ptr %t2994
  store i64 -100000000000, ptr %t2995
  %r2996 = load i64, ptr %t2994
  %r2997 = load i64, ptr %t2995
  %r2998 = icmp sgt i64 %r2996, %r2997
  %r2999 = zext i1 %r2998 to i64
  store i64 %r2999, ptr %t3000
  %r3001 = load i64, ptr %t3000
  %r3002 = icmp ne i64 %r3001, 0
  store i64 zeroinitializer, ptr %t3003
  br i1 %r3002, label %L3004, label %L3006
L3004:
  store i64 11, ptr %t3007
  %r3008 = load i64, ptr %t3007
  ret i64 %r3008
L3009:
  store i64 0, ptr %t3003
  br label %L3006
L3006:
  %r3010 = load i64, ptr %t2808
  store i64 %r3010, ptr %t3011
  store i64 -1000000000000, ptr %t3012
  %r3013 = load i64, ptr %t3011
  %r3014 = load i64, ptr %t3012
  %r3015 = icmp sgt i64 %r3013, %r3014
  %r3016 = zext i1 %r3015 to i64
  store i64 %r3016, ptr %t3017
  %r3018 = load i64, ptr %t3017
  %r3019 = icmp ne i64 %r3018, 0
  store i64 zeroinitializer, ptr %t3020
  br i1 %r3019, label %L3021, label %L3023
L3021:
  store i64 12, ptr %t3024
  %r3025 = load i64, ptr %t3024
  ret i64 %r3025
L3026:
  store i64 0, ptr %t3020
  br label %L3023
L3023:
  %r3027 = load i64, ptr %t2808
  store i64 %r3027, ptr %t3028
  store i64 -10000000000000, ptr %t3029
  %r3030 = load i64, ptr %t3028
  %r3031 = load i64, ptr %t3029
  %r3032 = icmp sgt i64 %r3030, %r3031
  %r3033 = zext i1 %r3032 to i64
  store i64 %r3033, ptr %t3034
  %r3035 = load i64, ptr %t3034
  %r3036 = icmp ne i64 %r3035, 0
  store i64 zeroinitializer, ptr %t3037
  br i1 %r3036, label %L3038, label %L3040
L3038:
  store i64 13, ptr %t3041
  %r3042 = load i64, ptr %t3041
  ret i64 %r3042
L3043:
  store i64 0, ptr %t3037
  br label %L3040
L3040:
  %r3044 = load i64, ptr %t2808
  store i64 %r3044, ptr %t3045
  store i64 -100000000000000, ptr %t3046
  %r3047 = load i64, ptr %t3045
  %r3048 = load i64, ptr %t3046
  %r3049 = icmp sgt i64 %r3047, %r3048
  %r3050 = zext i1 %r3049 to i64
  store i64 %r3050, ptr %t3051
  %r3052 = load i64, ptr %t3051
  %r3053 = icmp ne i64 %r3052, 0
  store i64 zeroinitializer, ptr %t3054
  br i1 %r3053, label %L3055, label %L3057
L3055:
  store i64 14, ptr %t3058
  %r3059 = load i64, ptr %t3058
  ret i64 %r3059
L3060:
  store i64 0, ptr %t3054
  br label %L3057
L3057:
  store i64 15, ptr %t3061
  %r3062 = load i64, ptr %t3061
  ret i64 %r3062
L3063:
  store i64 0, ptr %t2989
  br label %L2992
L2992:
  %r3064 = load i64, ptr %t2808
  store i64 %r3064, ptr %t3065
  store i64 -10000000000000000, ptr %t3066
  %r3067 = load i64, ptr %t3065
  %r3068 = load i64, ptr %t3066
  %r3069 = icmp sgt i64 %r3067, %r3068
  %r3070 = zext i1 %r3069 to i64
  store i64 %r3070, ptr %t3071
  %r3072 = load i64, ptr %t3071
  %r3073 = icmp ne i64 %r3072, 0
  store i64 zeroinitializer, ptr %t3074
  br i1 %r3073, label %L3075, label %L3077
L3075:
  store i64 16, ptr %t3078
  %r3079 = load i64, ptr %t3078
  ret i64 %r3079
L3080:
  store i64 0, ptr %t3074
  br label %L3077
L3077:
  %r3081 = load i64, ptr %t2808
  store i64 %r3081, ptr %t3082
  store i64 -100000000000000000, ptr %t3083
  %r3084 = load i64, ptr %t3082
  %r3085 = load i64, ptr %t3083
  %r3086 = icmp sgt i64 %r3084, %r3085
  %r3087 = zext i1 %r3086 to i64
  store i64 %r3087, ptr %t3088
  %r3089 = load i64, ptr %t3088
  %r3090 = icmp ne i64 %r3089, 0
  store i64 zeroinitializer, ptr %t3091
  br i1 %r3090, label %L3092, label %L3094
L3092:
  store i64 17, ptr %t3095
  %r3096 = load i64, ptr %t3095
  ret i64 %r3096
L3097:
  store i64 0, ptr %t3091
  br label %L3094
L3094:
  %r3098 = load i64, ptr %t2808
  store i64 %r3098, ptr %t3099
  store i64 -1000000000000000000, ptr %t3100
  %r3101 = load i64, ptr %t3099
  %r3102 = load i64, ptr %t3100
  %r3103 = icmp sgt i64 %r3101, %r3102
  %r3104 = zext i1 %r3103 to i64
  store i64 %r3104, ptr %t3105
  %r3106 = load i64, ptr %t3105
  %r3107 = icmp ne i64 %r3106, 0
  store i64 zeroinitializer, ptr %t3108
  br i1 %r3107, label %L3109, label %L3111
L3109:
  store i64 18, ptr %t3112
  %r3113 = load i64, ptr %t3112
  ret i64 %r3113
L3114:
  store i64 0, ptr %t3108
  br label %L3111
L3111:
  store i64 19, ptr %t3115
  %r3116 = load i64, ptr %t3115
  ret i64 %r3116
}
define i64 @rt_push_decimal(i64 %a102,i64 %a103,i64 %a104) {
entry:
  %t3117 = alloca i64
  %t3118 = alloca i64
  %t3119 = alloca i64
  %t3121 = alloca i64
  %t3122 = alloca i64
  %t3127 = alloca i64
  %t3129 = alloca i64
  %t3135 = alloca i64
  %t3138 = alloca i64
  %t3141 = alloca i64
  %t3143 = alloca i64
  %t3145 = alloca i64
  %t3146 = alloca i64
  %t3148 = alloca i64
  %t3150 = alloca i64
  %t3152 = alloca i64
  %t3158 = alloca i64
  %t3159 = alloca i64
  %t3164 = alloca i64
  %t3173 = alloca i64
  %t3177 = alloca i64
  %t3180 = alloca i64
  %t3184 = alloca i64
  %t3168 = alloca i64
  %t3187 = alloca i64
  %t3188 = alloca i64
  %t3193 = alloca i64
  %t3200 = alloca i64
  %t3202 = alloca i64
  %t3206 = alloca i64
  %t3196 = alloca i64
  %t3209 = alloca i64
  %t3212 = alloca i64
  %t3214 = alloca i64
  %t3216 = alloca i64
  %t3217 = alloca i64
  %t3222 = alloca i64
  %t3229 = alloca i64
  %t3233 = alloca i64
  %t3225 = alloca i64
  %t3236 = alloca i64
  %t3243 = alloca i64
  %t3247 = alloca i64
  %t3239 = alloca i64
  %t3250 = alloca i64
  %t3253 = alloca i64
  %t3255 = alloca i64
  %t3257 = alloca i64
  %t3260 = alloca i64
  %t3262 = alloca i64
  %t3264 = alloca i64
  %t3266 = alloca i64
  %t3270 = alloca i64
  %t3272 = alloca i64
  %t3274 = alloca i64
  %t3277 = alloca i64
  %t3280 = alloca i64
  %t3282 = alloca i64
  %t3284 = alloca i64
  %t3287 = alloca i64
  %t3290 = alloca i64
  %t3292 = alloca i64
  %t3294 = alloca i64
  %t3296 = alloca i64
  %t3298 = alloca i64
  %t3299 = alloca i64
  %t3304 = alloca i64
  %t3311 = alloca i64
  %t3315 = alloca i64
  %t3318 = alloca i64
  %t3320 = alloca i64
  %t3324 = alloca i64
  %t3326 = alloca i64
  %t3328 = alloca i64
  %t3332 = alloca i64
  %t3335 = alloca i64
  %t3307 = alloca i64
  %t3338 = alloca i64
  %t3342 = alloca i64
  %t3345 = alloca i64
  %t3347 = alloca i64
  %t3351 = alloca i64
  %t3353 = alloca i64
  %t3355 = alloca i64
  %t3356 = alloca i64
  %t3360 = alloca i64
  %t3364 = alloca i64
  %t3367 = alloca i64
  %t3368 = alloca i64
  %t3372 = alloca i64
  %t3375 = alloca i64
  %t3376 = alloca i64
  %t3381 = alloca i64
  %t3384 = alloca i64
  %t3390 = alloca i64
  %t3398 = alloca i64
  %t3400 = alloca i64
  %t3404 = alloca i64
  %t3406 = alloca i64
  %t3409 = alloca i64
  %t3393 = alloca i64
  %t3411 = alloca i64
  %t3414 = alloca i64
  %t3417 = alloca i64
  store i64 %a102, ptr %t3117
  store i64 %a103, ptr %t3118
  store i64 %a104, ptr %t3119
  %r3120 = load i64, ptr %t3118
  store i64 %r3120, ptr %t3121
  store i64 0, ptr %t3122
  %r3123 = load i64, ptr %t3121
  %r3124 = load i64, ptr %t3122
  %r3125 = icmp slt i64 %r3123, %r3124
  %r3126 = zext i1 %r3125 to i64
  store i64 %r3126, ptr %t3127
  %r3128 = load i64, ptr %t3127
  store i64 %r3128, ptr %t3129
  %r3130 = load i64, ptr %t3129
  %r3131 = icmp ne i64 %r3130, 0
  br i1 %r3131, label %L3132, label %L3133
L3132:
  %r3134 = load i64, ptr %t3119
  store i64 %r3134, ptr %t3135
  %r3136 = load i64, ptr %t3135
  %r3137 = xor i64 %r3136, 1
  store i64 %r3137, ptr %t3138
  %r3139 = load i64, ptr %t3138
  store i64 %r3139, ptr %t3129
  br label %L3133
L3133:
  %r3140 = load i64, ptr %t3129
  store i64 %r3140, ptr %t3141
  %r3142 = load i64, ptr %t3118
  store i64 %r3142, ptr %t3143
  %r3144 = load i64, ptr %t3143
  store i64 %r3144, ptr %t3145
  store i64 -1, ptr %t3146
  %r3147 = load i64, ptr %t3146
  store i64 %r3147, ptr %t3148
  %r3149 = load i64, ptr %t3119
  store i64 %r3149, ptr %t3150
  %r3151 = load i64, ptr %t3150
  store i64 %r3151, ptr %t3152
  %r3153 = load i64, ptr %t3152
  %r3154 = icmp ne i64 %r3153, 0
  br i1 %r3154, label %L3155, label %L3156
L3155:
  %r3157 = load i64, ptr %t3118
  store i64 %r3157, ptr %t3158
  store i64 0, ptr %t3159
  %r3160 = load i64, ptr %t3158
  %r3161 = load i64, ptr %t3159
  %r3162 = icmp slt i64 %r3160, %r3161
  %r3163 = zext i1 %r3162 to i64
  store i64 %r3163, ptr %t3164
  %r3165 = load i64, ptr %t3164
  store i64 %r3165, ptr %t3152
  br label %L3156
L3156:
  %r3166 = load i64, ptr %t3152
  %r3167 = icmp ne i64 %r3166, 0
  store i64 zeroinitializer, ptr %t3168
  br i1 %r3167, label %L3169, label %L3171
L3169:
  %r3172 = load i64, ptr %t3118
  store i64 %r3172, ptr %t3173
  %r3174 = load i64, ptr %t3173
  %r3175 = load i64, ptr %t3173
  %r3176 = call i64 @tr_udiv10(i64 %r3175)
  store i64 %r3176, ptr %t3177
  %r3178 = load i64, ptr %t3177
  store i64 %r3178, ptr %t3145
  %r3179 = load i64, ptr %t3118
  store i64 %r3179, ptr %t3180
  %r3181 = load i64, ptr %t3180
  %r3182 = load i64, ptr %t3180
  %r3183 = call i64 @tr_urem10(i64 %r3182)
  store i64 %r3183, ptr %t3184
  %r3185 = load i64, ptr %t3184
  store i64 %r3185, ptr %t3148
  store i64 0, ptr %t3168
  br label %L3171
L3171:
  %r3186 = load i64, ptr %t3145
  store i64 %r3186, ptr %t3187
  store i64 0, ptr %t3188
  %r3189 = load i64, ptr %t3187
  %r3190 = load i64, ptr %t3188
  %r3191 = icmp sgt i64 %r3189, %r3190
  %r3192 = zext i1 %r3191 to i64
  store i64 %r3192, ptr %t3193
  %r3194 = load i64, ptr %t3193
  %r3195 = icmp ne i64 %r3194, 0
  store i64 zeroinitializer, ptr %t3196
  br i1 %r3195, label %L3197, label %L3199
L3197:
  store i64 0, ptr %t3200
  %r3201 = load i64, ptr %t3145
  store i64 %r3201, ptr %t3202
  %r3203 = load i64, ptr %t3200
  %r3204 = load i64, ptr %t3202
  %r3205 = call i64 @rt_wsub(i64 %r3203, i64 %r3204, i64 7)
  store i64 %r3205, ptr %t3206
  %r3207 = load i64, ptr %t3206
  store i64 %r3207, ptr %t3145
  store i64 0, ptr %t3196
  br label %L3199
L3199:
  %r3208 = load i64, ptr %t3145
  store i64 %r3208, ptr %t3209
  %r3210 = load i64, ptr %t3209
  %r3211 = call i64 @rt_decimal_digits(i64 %r3210)
  store i64 %r3211, ptr %t3212
  %r3213 = load i64, ptr %t3212
  store i64 %r3213, ptr %t3214
  %r3215 = load i64, ptr %t3148
  store i64 %r3215, ptr %t3216
  store i64 0, ptr %t3217
  %r3218 = load i64, ptr %t3216
  %r3219 = load i64, ptr %t3217
  %r3220 = icmp sge i64 %r3218, %r3219
  %r3221 = zext i1 %r3220 to i64
  store i64 %r3221, ptr %t3222
  %r3223 = load i64, ptr %t3222
  %r3224 = icmp ne i64 %r3223, 0
  store i64 zeroinitializer, ptr %t3225
  br i1 %r3224, label %L3226, label %L3228
L3226:
  store i64 1, ptr %t3229
  %r3230 = load i64, ptr %t3214
  %r3231 = load i64, ptr %t3229
  %r3232 = call i64 @rt_wadd(i64 %r3230, i64 %r3231, i64 7)
  store i64 %r3232, ptr %t3233
  %r3234 = load i64, ptr %t3233
  store i64 %r3234, ptr %t3214
  store i64 0, ptr %t3225
  br label %L3228
L3228:
  %r3235 = load i64, ptr %t3141
  store i64 %r3235, ptr %t3236
  %r3237 = load i64, ptr %t3236
  %r3238 = icmp ne i64 %r3237, 0
  store i64 zeroinitializer, ptr %t3239
  br i1 %r3238, label %L3240, label %L3242
L3240:
  store i64 1, ptr %t3243
  %r3244 = load i64, ptr %t3214
  %r3245 = load i64, ptr %t3243
  %r3246 = call i64 @rt_wadd(i64 %r3244, i64 %r3245, i64 7)
  store i64 %r3246, ptr %t3247
  %r3248 = load i64, ptr %t3247
  store i64 %r3248, ptr %t3214
  store i64 0, ptr %t3239
  br label %L3242
L3242:
  %r3249 = load i64, ptr %t3117
  store i64 %r3249, ptr %t3250
  %r3251 = load i64, ptr %t3250
  %r3252 = call i64 @rt_sv_obj(i64 %r3251)
  store i64 %r3252, ptr %t3253
  %r3254 = load i64, ptr %t3253
  store i64 %r3254, ptr %t3255
  %r3256 = load i64, ptr %t3255
  store i64 %r3256, ptr %t3257
  %r3258 = load i64, ptr %t3257
  %r3259 = call i64 @rt_peek(i64 %r3258)
  store i64 %r3259, ptr %t3260
  %r3261 = load i64, ptr %t3260
  store i64 %r3261, ptr %t3262
  %r3263 = load i64, ptr %t3262
  store i64 %r3263, ptr %t3264
  %r3265 = load i64, ptr %t3214
  store i64 %r3265, ptr %t3266
  %r3267 = load i64, ptr %t3264
  %r3268 = load i64, ptr %t3266
  %r3269 = call i64 @rt_wadd(i64 %r3267, i64 %r3268, i64 7)
  store i64 %r3269, ptr %t3270
  %r3271 = load i64, ptr %t3270
  store i64 %r3271, ptr %t3272
  %r3273 = load i64, ptr %t3255
  store i64 %r3273, ptr %t3274
  %r3275 = load i64, ptr %t3274
  %r3276 = load i64, ptr %t3272
  store i64 %r3276, ptr %t3277
  %r3278 = load i64, ptr %t3277
  %r3279 = call i64 @rt_s_reserve(i64 %r3275,i64 %r3278)
  store i64 %r3279, ptr %t3280
  %r3281 = load i64, ptr %t3255
  store i64 %r3281, ptr %t3282
  %r3283 = load i64, ptr %t3282
  store i64 2, ptr %t3284
  %r3285 = load i64, ptr %t3284
  %r3286 = call i64 @rt_at(i64 %r3283,i64 %r3285)
  store i64 %r3286, ptr %t3287
  %r3288 = load i64, ptr %t3287
  %r3289 = call i64 @rt_peek(i64 %r3288)
  store i64 %r3289, ptr %t3290
  %r3291 = load i64, ptr %t3290
  store i64 %r3291, ptr %t3292
  %r3293 = load i64, ptr %t3272
  store i64 %r3293, ptr %t3294
  %r3295 = load i64, ptr %t3294
  store i64 %r3295, ptr %t3296
  %r3297 = load i64, ptr %t3148
  store i64 %r3297, ptr %t3298
  store i64 0, ptr %t3299
  %r3300 = load i64, ptr %t3298
  %r3301 = load i64, ptr %t3299
  %r3302 = icmp sge i64 %r3300, %r3301
  %r3303 = zext i1 %r3302 to i64
  store i64 %r3303, ptr %t3304
  %r3305 = load i64, ptr %t3304
  %r3306 = icmp ne i64 %r3305, 0
  store i64 zeroinitializer, ptr %t3307
  br i1 %r3306, label %L3308, label %L3310
L3308:
  store i64 1, ptr %t3311
  %r3312 = load i64, ptr %t3296
  %r3313 = load i64, ptr %t3311
  %r3314 = call i64 @rt_wsub(i64 %r3312, i64 %r3313, i64 7)
  store i64 %r3314, ptr %t3315
  %r3316 = load i64, ptr %t3315
  store i64 %r3316, ptr %t3296
  %r3317 = load i64, ptr %t3292
  store i64 %r3317, ptr %t3318
  %r3319 = load i64, ptr %t3296
  store i64 %r3319, ptr %t3320
  %r3321 = load i64, ptr %t3318
  %r3322 = load i64, ptr %t3320
  %r3323 = call i64 @rt_wadd(i64 %r3321, i64 %r3322, i64 7)
  store i64 %r3323, ptr %t3324
  %r3325 = load i64, ptr %t3324
  store i64 48, ptr %t3326
  %r3327 = load i64, ptr %t3148
  store i64 %r3327, ptr %t3328
  %r3329 = load i64, ptr %t3326
  %r3330 = load i64, ptr %t3328
  %r3331 = call i64 @rt_wadd(i64 %r3329, i64 %r3330, i64 7)
  store i64 %r3331, ptr %t3332
  %r3333 = load i64, ptr %t3332
  %r3334 = call i64 @rt_poke8(i64 %r3325,i64 %r3333)
  store i64 %r3334, ptr %t3335
  store i64 0, ptr %t3307
  br label %L3310
L3310:
  br label %L3336
L3336:
  store i64 1, ptr %t3338
  %r3339 = load i64, ptr %t3296
  %r3340 = load i64, ptr %t3338
  %r3341 = call i64 @rt_wsub(i64 %r3339, i64 %r3340, i64 7)
  store i64 %r3341, ptr %t3342
  %r3343 = load i64, ptr %t3342
  store i64 %r3343, ptr %t3296
  %r3344 = load i64, ptr %t3292
  store i64 %r3344, ptr %t3345
  %r3346 = load i64, ptr %t3296
  store i64 %r3346, ptr %t3347
  %r3348 = load i64, ptr %t3345
  %r3349 = load i64, ptr %t3347
  %r3350 = call i64 @rt_wadd(i64 %r3348, i64 %r3349, i64 7)
  store i64 %r3350, ptr %t3351
  %r3352 = load i64, ptr %t3351
  store i64 48, ptr %t3353
  %r3354 = load i64, ptr %t3145
  store i64 %r3354, ptr %t3355
  store i64 10, ptr %t3356
  %r3357 = load i64, ptr %t3355
  %r3358 = load i64, ptr %t3356
  %r3359 = call i64 @rt_wremainder(i64 %r3357, i64 %r3358, i64 7)
  store i64 %r3359, ptr %t3360
  %r3361 = load i64, ptr %t3353
  %r3362 = load i64, ptr %t3360
  %r3363 = call i64 @rt_wsub(i64 %r3361, i64 %r3362, i64 7)
  store i64 %r3363, ptr %t3364
  %r3365 = load i64, ptr %t3364
  %r3366 = call i64 @rt_poke8(i64 %r3352,i64 %r3365)
  store i64 %r3366, ptr %t3367
  store i64 10, ptr %t3368
  %r3369 = load i64, ptr %t3145
  %r3370 = load i64, ptr %t3368
  %r3371 = call i64 @rt_wquotient(i64 %r3369, i64 %r3370, i64 7)
  store i64 %r3371, ptr %t3372
  %r3373 = load i64, ptr %t3372
  store i64 %r3373, ptr %t3145
  %r3374 = load i64, ptr %t3145
  store i64 %r3374, ptr %t3375
  store i64 0, ptr %t3376
  %r3377 = load i64, ptr %t3375
  %r3378 = load i64, ptr %t3376
  %r3379 = icmp eq i64 %r3377, %r3378
  %r3380 = zext i1 %r3379 to i64
  store i64 %r3380, ptr %t3381
  %r3382 = load i64, ptr %t3381
  %r3383 = icmp ne i64 %r3382, 0
  store i64 zeroinitializer, ptr %t3384
  br i1 %r3383, label %L3385, label %L3387
L3385:
  br label %L3337
L3388:
  store i64 0, ptr %t3384
  br label %L3387
L3387:
  br label %L3336
L3337:
  %r3389 = load i64, ptr %t3141
  store i64 %r3389, ptr %t3390
  %r3391 = load i64, ptr %t3390
  %r3392 = icmp ne i64 %r3391, 0
  store i64 zeroinitializer, ptr %t3393
  br i1 %r3392, label %L3394, label %L3396
L3394:
  %r3397 = load i64, ptr %t3292
  store i64 %r3397, ptr %t3398
  %r3399 = load i64, ptr %t3262
  store i64 %r3399, ptr %t3400
  %r3401 = load i64, ptr %t3398
  %r3402 = load i64, ptr %t3400
  %r3403 = call i64 @rt_wadd(i64 %r3401, i64 %r3402, i64 7)
  store i64 %r3403, ptr %t3404
  %r3405 = load i64, ptr %t3404
  store i64 45, ptr %t3406
  %r3407 = load i64, ptr %t3406
  %r3408 = call i64 @rt_poke8(i64 %r3405,i64 %r3407)
  store i64 %r3408, ptr %t3409
  store i64 0, ptr %t3393
  br label %L3396
L3396:
  %r3410 = load i64, ptr %t3255
  store i64 %r3410, ptr %t3411
  %r3412 = load i64, ptr %t3411
  %r3413 = load i64, ptr %t3272
  store i64 %r3413, ptr %t3414
  %r3415 = load i64, ptr %t3414
  %r3416 = call i64 @rt_poke(i64 %r3412,i64 %r3415)
  store i64 %r3416, ptr %t3417
  ret i64 0
}
define i64 @rt_push_float(i64 %a105,i64 %a106,i64 %a107) {
entry:
  %t3418 = alloca i64
  %t3419 = alloca i64
  %t3420 = alloca i64
  %t3422 = alloca i64
  %t3424 = alloca i64
  %t3426 = alloca i64
  %t3427 = alloca i64
  %t3432 = alloca i64
  %t3440 = alloca i64
  %t3444 = alloca i64
  %t3435 = alloca i64
  %t3447 = alloca i64
  %t3451 = alloca i64
  %t3453 = alloca i64
  %t3455 = alloca i64
  %t3456 = alloca i64
  %t3461 = alloca i64
  %t3469 = alloca i64
  %t3471 = alloca i64
  %t3474 = alloca i64
  %t3476 = alloca i64
  %t3478 = alloca i64
  %t3481 = alloca i64
  %t3483 = alloca i64
  %t3485 = alloca i64
  %t3488 = alloca i64
  %t3464 = alloca i64
  %t3491 = alloca i64
  %t3492 = alloca i64
  %t3497 = alloca i64
  %t3505 = alloca i64
  %t3507 = alloca i64
  %t3510 = alloca i64
  %t3500 = alloca i64
  %t3512 = alloca i64
  %t3513 = alloca i64
  %t3518 = alloca i64
  %t3526 = alloca i64
  %t3528 = alloca i64
  %t3531 = alloca i64
  %t3533 = alloca i64
  %t3535 = alloca i64
  %t3538 = alloca i64
  %t3540 = alloca i64
  %t3542 = alloca i64
  %t3545 = alloca i64
  %t3521 = alloca i64
  %t3547 = alloca i64
  %t3549 = alloca i64
  %t3552 = alloca i64
  %t3554 = alloca i64
  %t3555 = alloca i64
  %t3557 = alloca i64
  %t3558 = alloca i64
  %t3560 = alloca i64
  %t3565 = alloca i64
  %t3569 = alloca i64
  %t3571 = alloca i64
  %t3574 = alloca i64
  %t3577 = alloca i64
  %t3584 = alloca i64
  %t3586 = alloca i64
  %t3590 = alloca i64
  %t3592 = alloca i64
  %t3594 = alloca i64
  %t3597 = alloca i64
  %t3600 = alloca i64
  %t3606 = alloca i64
  %t3608 = alloca i64
  %t3610 = alloca i64
  %t3611 = alloca i64
  %t3616 = alloca i64
  %t3618 = alloca i64
  %t3624 = alloca i64
  %t3625 = alloca i64
  %t3630 = alloca i64
  %t3638 = alloca i64
  %t3640 = alloca i64
  %t3644 = alloca i64
  %t3634 = alloca i64
  %t3647 = alloca i64
  %t3650 = alloca i64
  %t3653 = alloca i64
  %t3655 = alloca i64
  store i64 %a105, ptr %t3418
  store i64 %a106, ptr %t3419
  store i64 %a107, ptr %t3420
  %r3421 = load i64, ptr %t3419
  store i64 %r3421, ptr %t3422
  %r3423 = load i64, ptr %t3422
  store i64 %r3423, ptr %t3424
  %r3425 = load i64, ptr %t3420
  store i64 %r3425, ptr %t3426
  store i64 0, ptr %t3427
  %r3428 = load i64, ptr %t3426
  %r3429 = load i64, ptr %t3427
  %r3430 = icmp ne i64 %r3428, %r3429
  %r3431 = zext i1 %r3430 to i64
  store i64 %r3431, ptr %t3432
  %r3433 = load i64, ptr %t3432
  %r3434 = icmp ne i64 %r3433, 0
  store i64 zeroinitializer, ptr %t3435
  br i1 %r3434, label %L3436, label %L3438
L3436:
  %r3439 = load i64, ptr %t3419
  store i64 %r3439, ptr %t3440
  %r3441 = load i64, ptr %t3440
  %r3442 = load i64, ptr %t3440
  %r3443 = call i64 @tr_fwiden(i64 %r3442)
  store i64 %r3443, ptr %t3444
  %r3445 = load i64, ptr %t3444
  store i64 %r3445, ptr %t3424
  store i64 0, ptr %t3435
  br label %L3438
L3438:
  %r3446 = load i64, ptr %t3424
  store i64 %r3446, ptr %t3447
  %r3448 = load i64, ptr %t3447
  %r3449 = load i64, ptr %t3447
  %r3450 = call i64 @tr_fclass(i64 %r3449)
  store i64 %r3450, ptr %t3451
  %r3452 = load i64, ptr %t3451
  store i64 %r3452, ptr %t3453
  %r3454 = load i64, ptr %t3453
  store i64 %r3454, ptr %t3455
  store i64 1, ptr %t3456
  %r3457 = load i64, ptr %t3455
  %r3458 = load i64, ptr %t3456
  %r3459 = icmp eq i64 %r3457, %r3458
  %r3460 = zext i1 %r3459 to i64
  store i64 %r3460, ptr %t3461
  %r3462 = load i64, ptr %t3461
  %r3463 = icmp ne i64 %r3462, 0
  store i64 zeroinitializer, ptr %t3464
  br i1 %r3463, label %L3465, label %L3467
L3465:
  %r3468 = load i64, ptr %t3418
  store i64 %r3468, ptr %t3469
  %r3470 = load i64, ptr %t3469
  store i64 78, ptr %t3471
  %r3472 = load i64, ptr %t3471
  %r3473 = call i64 @rt_str_push_byte(i64 %r3470,i64 %r3472)
  store i64 %r3473, ptr %t3474
  %r3475 = load i64, ptr %t3418
  store i64 %r3475, ptr %t3476
  %r3477 = load i64, ptr %t3476
  store i64 97, ptr %t3478
  %r3479 = load i64, ptr %t3478
  %r3480 = call i64 @rt_str_push_byte(i64 %r3477,i64 %r3479)
  store i64 %r3480, ptr %t3481
  %r3482 = load i64, ptr %t3418
  store i64 %r3482, ptr %t3483
  %r3484 = load i64, ptr %t3483
  store i64 78, ptr %t3485
  %r3486 = load i64, ptr %t3485
  %r3487 = call i64 @rt_str_push_byte(i64 %r3484,i64 %r3486)
  store i64 %r3487, ptr %t3488
  ret i64 0
L3489:
  store i64 0, ptr %t3464
  br label %L3467
L3467:
  %r3490 = load i64, ptr %t3453
  store i64 %r3490, ptr %t3491
  store i64 3, ptr %t3492
  %r3493 = load i64, ptr %t3491
  %r3494 = load i64, ptr %t3492
  %r3495 = icmp eq i64 %r3493, %r3494
  %r3496 = zext i1 %r3495 to i64
  store i64 %r3496, ptr %t3497
  %r3498 = load i64, ptr %t3497
  %r3499 = icmp ne i64 %r3498, 0
  store i64 zeroinitializer, ptr %t3500
  br i1 %r3499, label %L3501, label %L3503
L3501:
  %r3504 = load i64, ptr %t3418
  store i64 %r3504, ptr %t3505
  %r3506 = load i64, ptr %t3505
  store i64 45, ptr %t3507
  %r3508 = load i64, ptr %t3507
  %r3509 = call i64 @rt_str_push_byte(i64 %r3506,i64 %r3508)
  store i64 %r3509, ptr %t3510
  store i64 0, ptr %t3500
  br label %L3503
L3503:
  %r3511 = load i64, ptr %t3453
  store i64 %r3511, ptr %t3512
  store i64 2, ptr %t3513
  %r3514 = load i64, ptr %t3512
  %r3515 = load i64, ptr %t3513
  %r3516 = icmp sge i64 %r3514, %r3515
  %r3517 = zext i1 %r3516 to i64
  store i64 %r3517, ptr %t3518
  %r3519 = load i64, ptr %t3518
  %r3520 = icmp ne i64 %r3519, 0
  store i64 zeroinitializer, ptr %t3521
  br i1 %r3520, label %L3522, label %L3524
L3522:
  %r3525 = load i64, ptr %t3418
  store i64 %r3525, ptr %t3526
  %r3527 = load i64, ptr %t3526
  store i64 105, ptr %t3528
  %r3529 = load i64, ptr %t3528
  %r3530 = call i64 @rt_str_push_byte(i64 %r3527,i64 %r3529)
  store i64 %r3530, ptr %t3531
  %r3532 = load i64, ptr %t3418
  store i64 %r3532, ptr %t3533
  %r3534 = load i64, ptr %t3533
  store i64 110, ptr %t3535
  %r3536 = load i64, ptr %t3535
  %r3537 = call i64 @rt_str_push_byte(i64 %r3534,i64 %r3536)
  store i64 %r3537, ptr %t3538
  %r3539 = load i64, ptr %t3418
  store i64 %r3539, ptr %t3540
  %r3541 = load i64, ptr %t3540
  store i64 102, ptr %t3542
  %r3543 = load i64, ptr %t3542
  %r3544 = call i64 @rt_str_push_byte(i64 %r3541,i64 %r3543)
  store i64 %r3544, ptr %t3545
  ret i64 0
L3546:
  store i64 0, ptr %t3521
  br label %L3524
L3524:
  store i64 0, ptr %t3547
  %r3548 = load i64, ptr %t3547
  store i64 48, ptr %t3549
  %r3550 = load i64, ptr %t3549
  %r3551 = call i64 @rt_resize(i64 %r3548,i64 %r3550)
  store i64 %r3551, ptr %t3552
  %r3553 = load i64, ptr %t3552
  store i64 %r3553, ptr %t3554
  store i64 1, ptr %t3555
  %r3556 = load i64, ptr %t3555
  store i64 %r3556, ptr %t3557
  store i64 1, ptr %t3558
  %r3559 = load i64, ptr %t3558
  store i64 %r3559, ptr %t3560
  br label %L3561
L3561:
  %r3564 = load i64, ptr %t3560
  store i64 %r3564, ptr %t3565
  %r3566 = load i64, ptr %t3565
  %r3567 = icmp ne i64 %r3566, 0
  br i1 %r3567, label %L3562, label %L3563
L3562:
  %r3568 = load i64, ptr %t3554
  store i64 %r3568, ptr %t3569
  %r3570 = load i64, ptr %t3569
  store i64 48, ptr %t3571
  %r3572 = load i64, ptr %t3571
  %r3573 = load i64, ptr %t3557
  store i64 %r3573, ptr %t3574
  %r3575 = load i64, ptr %t3574
  %r3576 = load i64, ptr %t3424
  store i64 %r3576, ptr %t3577
  %r3578 = load i64, ptr %t3577
  %r3579 = load i64, ptr %t3569
  %r3580 = load i64, ptr %t3571
  %r3581 = load i64, ptr %t3574
  %r3582 = load i64, ptr %t3577
  %r3583 = call i64 @tr_fmt_g(i64 %r3579, i64 %r3580, i64 %r3581, i64 %r3582)
  store i64 %r3583, ptr %t3584
  %r3585 = load i64, ptr %t3554
  store i64 %r3585, ptr %t3586
  %r3587 = load i64, ptr %t3586
  %r3588 = load i64, ptr %t3586
  %r3589 = call i64 @tr_strtod(i64 %r3588)
  store i64 %r3589, ptr %t3590
  %r3591 = load i64, ptr %t3590
  store i64 %r3591, ptr %t3592
  %r3593 = load i64, ptr %t3592
  store i64 %r3593, ptr %t3594
  %r3595 = load i64, ptr %t3594
  %r3596 = load i64, ptr %t3424
  store i64 %r3596, ptr %t3597
  %r3598 = load i64, ptr %t3597
  %r3599 = load i64, ptr %t3420
  store i64 %r3599, ptr %t3600
  %r3601 = load i64, ptr %t3600
  %r3602 = load i64, ptr %t3594
  %r3603 = load i64, ptr %t3597
  %r3604 = load i64, ptr %t3600
  %r3605 = call i64 @tr_fsame(i64 %r3602, i64 %r3603, i64 %r3604)
  store i64 %r3605, ptr %t3606
  %r3607 = load i64, ptr %t3606
  store i64 %r3607, ptr %t3608
  %r3609 = load i64, ptr %t3608
  store i64 %r3609, ptr %t3610
  store i64 0, ptr %t3611
  %r3612 = load i64, ptr %t3610
  %r3613 = load i64, ptr %t3611
  %r3614 = icmp ne i64 %r3612, %r3613
  %r3615 = zext i1 %r3614 to i64
  store i64 %r3615, ptr %t3616
  %r3617 = load i64, ptr %t3616
  store i64 %r3617, ptr %t3618
  %r3619 = load i64, ptr %t3618
  %r3620 = icmp ne i64 %r3619, 0
  br i1 %r3620, label %L3622, label %L3621
L3621:
  %r3623 = load i64, ptr %t3557
  store i64 %r3623, ptr %t3624
  store i64 17, ptr %t3625
  %r3626 = load i64, ptr %t3624
  %r3627 = load i64, ptr %t3625
  %r3628 = icmp sge i64 %r3626, %r3627
  %r3629 = zext i1 %r3628 to i64
  store i64 %r3629, ptr %t3630
  %r3631 = load i64, ptr %t3630
  store i64 %r3631, ptr %t3618
  br label %L3622
L3622:
  %r3632 = load i64, ptr %t3618
  %r3633 = icmp ne i64 %r3632, 0
  store i64 zeroinitializer, ptr %t3634
  br i1 %r3633, label %L3635, label %L3636
L3635:
  store i64 0, ptr %t3638
  %r3639 = load i64, ptr %t3638
  store i64 %r3639, ptr %t3560
  store i64 0, ptr %t3634
  br label %L3637
L3636:
  store i64 1, ptr %t3640
  %r3641 = load i64, ptr %t3557
  %r3642 = load i64, ptr %t3640
  %r3643 = call i64 @rt_wadd(i64 %r3641, i64 %r3642, i64 7)
  store i64 %r3643, ptr %t3644
  %r3645 = load i64, ptr %t3644
  store i64 %r3645, ptr %t3557
  store i64 0, ptr %t3634
  br label %L3637
L3637:
  br label %L3561
L3563:
  %r3646 = load i64, ptr %t3418
  store i64 %r3646, ptr %t3647
  %r3648 = load i64, ptr %t3647
  %r3649 = load i64, ptr %t3554
  store i64 %r3649, ptr %t3650
  %r3651 = load i64, ptr %t3650
  %r3652 = call i64 @rt_str_push_cstr(i64 %r3648,i64 %r3651)
  store i64 %r3652, ptr %t3653
  %r3654 = load i64, ptr %t3554
  store i64 %r3654, ptr %t3655
  %r3656 = load i64, ptr %t3655
  %r3657 = load i64, ptr %t3655
  call void @free(i64 %r3657)
  ret i64 0
}
define i64 @rt_str_push_value(i64 %a108,i64 %a109,i64 %a110) {
entry:
  %t3658 = alloca i64
  %t3659 = alloca i64
  %t3660 = alloca i64
  %t3662 = alloca i64
  %t3663 = alloca i64
  %t3668 = alloca i64
  %t3676 = alloca i64
  %t3679 = alloca i64
  %t3682 = alloca i64
  %t3671 = alloca i64
  %t3686 = alloca i64
  %t3687 = alloca i64
  %t3692 = alloca i64
  %t3700 = alloca i64
  %t3703 = alloca i64
  %t3706 = alloca i64
  %t3695 = alloca i64
  %t3710 = alloca i64
  %t3711 = alloca i64
  %t3716 = alloca i64
  %t3724 = alloca i64
  %t3725 = alloca i64
  %t3730 = alloca i64
  %t3738 = alloca i64
  %t3740 = alloca i64
  %t3743 = alloca i64
  %t3745 = alloca i64
  %t3747 = alloca i64
  %t3750 = alloca i64
  %t3752 = alloca i64
  %t3754 = alloca i64
  %t3757 = alloca i64
  %t3759 = alloca i64
  %t3761 = alloca i64
  %t3764 = alloca i64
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
  %t3792 = alloca i64
  %t3794 = alloca i64
  %t3796 = alloca i64
  %t3799 = alloca i64
  %t3733 = alloca i64
  %t3800 = alloca i64
  %t3719 = alloca i64
  %t3804 = alloca i64
  %t3805 = alloca i64
  %t3810 = alloca i64
  %t3818 = alloca i64
  %t3821 = alloca i64
  %t3823 = alloca i64
  %t3826 = alloca i64
  %t3827 = alloca i64
  %t3813 = alloca i64
  %t3831 = alloca i64
  %t3832 = alloca i64
  %t3837 = alloca i64
  %t3845 = alloca i64
  %t3848 = alloca i64
  %t3850 = alloca i64
  %t3853 = alloca i64
  %t3854 = alloca i64
  %t3840 = alloca i64
  %t3858 = alloca i64
  %t3859 = alloca i64
  %t3864 = alloca i64
  %t3872 = alloca i64
  %t3875 = alloca i64
  %t3877 = alloca i64
  %t3880 = alloca i64
  %t3881 = alloca i64
  %t3867 = alloca i64
  %t3885 = alloca i64
  %t3888 = alloca i64
  %t3890 = alloca i64
  %t3893 = alloca i64
  %t3894 = alloca i64
  store i64 %a108, ptr %t3658
  store i64 %a109, ptr %t3659
  store i64 %a110, ptr %t3660
  %r3661 = load i64, ptr %t3659
  store i64 %r3661, ptr %t3662
  store i64 3, ptr %t3663
  %r3664 = load i64, ptr %t3662
  %r3665 = load i64, ptr %t3663
  %r3666 = icmp eq i64 %r3664, %r3665
  %r3667 = zext i1 %r3666 to i64
  store i64 %r3667, ptr %t3668
  %r3669 = load i64, ptr %t3668
  %r3670 = icmp ne i64 %r3669, 0
  store i64 zeroinitializer, ptr %t3671
  br i1 %r3670, label %L3672, label %L3674
L3672:
  %r3675 = load i64, ptr %t3658
  store i64 %r3675, ptr %t3676
  %r3677 = load i64, ptr %t3676
  %r3678 = load i64, ptr %t3660
  store i64 %r3678, ptr %t3679
  %r3680 = load i64, ptr %t3679
  %r3681 = call i64 @rt_str_push_handle(i64 %r3677,i64 %r3680)
  store i64 %r3681, ptr %t3682
  %r3683 = load i64, ptr %t3682
  ret i64 %r3683
L3684:
  store i64 0, ptr %t3671
  br label %L3674
L3674:
  %r3685 = load i64, ptr %t3659
  store i64 %r3685, ptr %t3686
  store i64 2, ptr %t3687
  %r3688 = load i64, ptr %t3686
  %r3689 = load i64, ptr %t3687
  %r3690 = icmp eq i64 %r3688, %r3689
  %r3691 = zext i1 %r3690 to i64
  store i64 %r3691, ptr %t3692
  %r3693 = load i64, ptr %t3692
  %r3694 = icmp ne i64 %r3693, 0
  store i64 zeroinitializer, ptr %t3695
  br i1 %r3694, label %L3696, label %L3698
L3696:
  %r3699 = load i64, ptr %t3658
  store i64 %r3699, ptr %t3700
  %r3701 = load i64, ptr %t3700
  %r3702 = load i64, ptr %t3660
  store i64 %r3702, ptr %t3703
  %r3704 = load i64, ptr %t3703
  %r3705 = call i64 @rt_str_push_char(i64 %r3701,i64 %r3704)
  store i64 %r3705, ptr %t3706
  %r3707 = load i64, ptr %t3706
  ret i64 %r3707
L3708:
  store i64 0, ptr %t3695
  br label %L3698
L3698:
  %r3709 = load i64, ptr %t3659
  store i64 %r3709, ptr %t3710
  store i64 1, ptr %t3711
  %r3712 = load i64, ptr %t3710
  %r3713 = load i64, ptr %t3711
  %r3714 = icmp eq i64 %r3712, %r3713
  %r3715 = zext i1 %r3714 to i64
  store i64 %r3715, ptr %t3716
  %r3717 = load i64, ptr %t3716
  %r3718 = icmp ne i64 %r3717, 0
  store i64 zeroinitializer, ptr %t3719
  br i1 %r3718, label %L3720, label %L3722
L3720:
  %r3723 = load i64, ptr %t3660
  store i64 %r3723, ptr %t3724
  store i64 0, ptr %t3725
  %r3726 = load i64, ptr %t3724
  %r3727 = load i64, ptr %t3725
  %r3728 = icmp ne i64 %r3726, %r3727
  %r3729 = zext i1 %r3728 to i64
  store i64 %r3729, ptr %t3730
  %r3731 = load i64, ptr %t3730
  %r3732 = icmp ne i64 %r3731, 0
  store i64 zeroinitializer, ptr %t3733
  br i1 %r3732, label %L3734, label %L3735
L3734:
  %r3737 = load i64, ptr %t3658
  store i64 %r3737, ptr %t3738
  %r3739 = load i64, ptr %t3738
  store i64 116, ptr %t3740
  %r3741 = load i64, ptr %t3740
  %r3742 = call i64 @rt_str_push_byte(i64 %r3739,i64 %r3741)
  store i64 %r3742, ptr %t3743
  %r3744 = load i64, ptr %t3658
  store i64 %r3744, ptr %t3745
  %r3746 = load i64, ptr %t3745
  store i64 114, ptr %t3747
  %r3748 = load i64, ptr %t3747
  %r3749 = call i64 @rt_str_push_byte(i64 %r3746,i64 %r3748)
  store i64 %r3749, ptr %t3750
  %r3751 = load i64, ptr %t3658
  store i64 %r3751, ptr %t3752
  %r3753 = load i64, ptr %t3752
  store i64 117, ptr %t3754
  %r3755 = load i64, ptr %t3754
  %r3756 = call i64 @rt_str_push_byte(i64 %r3753,i64 %r3755)
  store i64 %r3756, ptr %t3757
  %r3758 = load i64, ptr %t3658
  store i64 %r3758, ptr %t3759
  %r3760 = load i64, ptr %t3759
  store i64 101, ptr %t3761
  %r3762 = load i64, ptr %t3761
  %r3763 = call i64 @rt_str_push_byte(i64 %r3760,i64 %r3762)
  store i64 %r3763, ptr %t3764
  store i64 0, ptr %t3733
  br label %L3736
L3735:
  %r3765 = load i64, ptr %t3658
  store i64 %r3765, ptr %t3766
  %r3767 = load i64, ptr %t3766
  store i64 102, ptr %t3768
  %r3769 = load i64, ptr %t3768
  %r3770 = call i64 @rt_str_push_byte(i64 %r3767,i64 %r3769)
  store i64 %r3770, ptr %t3771
  %r3772 = load i64, ptr %t3658
  store i64 %r3772, ptr %t3773
  %r3774 = load i64, ptr %t3773
  store i64 97, ptr %t3775
  %r3776 = load i64, ptr %t3775
  %r3777 = call i64 @rt_str_push_byte(i64 %r3774,i64 %r3776)
  store i64 %r3777, ptr %t3778
  %r3779 = load i64, ptr %t3658
  store i64 %r3779, ptr %t3780
  %r3781 = load i64, ptr %t3780
  store i64 108, ptr %t3782
  %r3783 = load i64, ptr %t3782
  %r3784 = call i64 @rt_str_push_byte(i64 %r3781,i64 %r3783)
  store i64 %r3784, ptr %t3785
  %r3786 = load i64, ptr %t3658
  store i64 %r3786, ptr %t3787
  %r3788 = load i64, ptr %t3787
  store i64 115, ptr %t3789
  %r3790 = load i64, ptr %t3789
  %r3791 = call i64 @rt_str_push_byte(i64 %r3788,i64 %r3790)
  store i64 %r3791, ptr %t3792
  %r3793 = load i64, ptr %t3658
  store i64 %r3793, ptr %t3794
  %r3795 = load i64, ptr %t3794
  store i64 101, ptr %t3796
  %r3797 = load i64, ptr %t3796
  %r3798 = call i64 @rt_str_push_byte(i64 %r3795,i64 %r3797)
  store i64 %r3798, ptr %t3799
  store i64 0, ptr %t3733
  br label %L3736
L3736:
  store i64 0, ptr %t3800
  %r3801 = load i64, ptr %t3800
  ret i64 %r3801
L3802:
  store i64 0, ptr %t3719
  br label %L3722
L3722:
  %r3803 = load i64, ptr %t3659
  store i64 %r3803, ptr %t3804
  store i64 111, ptr %t3805
  %r3806 = load i64, ptr %t3804
  %r3807 = load i64, ptr %t3805
  %r3808 = icmp eq i64 %r3806, %r3807
  %r3809 = zext i1 %r3808 to i64
  store i64 %r3809, ptr %t3810
  %r3811 = load i64, ptr %t3810
  %r3812 = icmp ne i64 %r3811, 0
  store i64 zeroinitializer, ptr %t3813
  br i1 %r3812, label %L3814, label %L3816
L3814:
  %r3817 = load i64, ptr %t3658
  store i64 %r3817, ptr %t3818
  %r3819 = load i64, ptr %t3818
  %r3820 = load i64, ptr %t3660
  store i64 %r3820, ptr %t3821
  %r3822 = load i64, ptr %t3821
  store i64 1, ptr %t3823
  %r3824 = load i64, ptr %t3823
  %r3825 = call i64 @rt_push_decimal(i64 %r3819,i64 %r3822,i64 %r3824)
  store i64 %r3825, ptr %t3826
  store i64 0, ptr %t3827
  %r3828 = load i64, ptr %t3827
  ret i64 %r3828
L3829:
  store i64 0, ptr %t3813
  br label %L3816
L3816:
  %r3830 = load i64, ptr %t3659
  store i64 %r3830, ptr %t3831
  store i64 112, ptr %t3832
  %r3833 = load i64, ptr %t3831
  %r3834 = load i64, ptr %t3832
  %r3835 = icmp eq i64 %r3833, %r3834
  %r3836 = zext i1 %r3835 to i64
  store i64 %r3836, ptr %t3837
  %r3838 = load i64, ptr %t3837
  %r3839 = icmp ne i64 %r3838, 0
  store i64 zeroinitializer, ptr %t3840
  br i1 %r3839, label %L3841, label %L3843
L3841:
  %r3844 = load i64, ptr %t3658
  store i64 %r3844, ptr %t3845
  %r3846 = load i64, ptr %t3845
  %r3847 = load i64, ptr %t3660
  store i64 %r3847, ptr %t3848
  %r3849 = load i64, ptr %t3848
  store i64 1, ptr %t3850
  %r3851 = load i64, ptr %t3850
  %r3852 = call i64 @rt_push_float(i64 %r3846,i64 %r3849,i64 %r3851)
  store i64 %r3852, ptr %t3853
  store i64 0, ptr %t3854
  %r3855 = load i64, ptr %t3854
  ret i64 %r3855
L3856:
  store i64 0, ptr %t3840
  br label %L3843
L3843:
  %r3857 = load i64, ptr %t3659
  store i64 %r3857, ptr %t3858
  store i64 113, ptr %t3859
  %r3860 = load i64, ptr %t3858
  %r3861 = load i64, ptr %t3859
  %r3862 = icmp eq i64 %r3860, %r3861
  %r3863 = zext i1 %r3862 to i64
  store i64 %r3863, ptr %t3864
  %r3865 = load i64, ptr %t3864
  %r3866 = icmp ne i64 %r3865, 0
  store i64 zeroinitializer, ptr %t3867
  br i1 %r3866, label %L3868, label %L3870
L3868:
  %r3871 = load i64, ptr %t3658
  store i64 %r3871, ptr %t3872
  %r3873 = load i64, ptr %t3872
  %r3874 = load i64, ptr %t3660
  store i64 %r3874, ptr %t3875
  %r3876 = load i64, ptr %t3875
  store i64 0, ptr %t3877
  %r3878 = load i64, ptr %t3877
  %r3879 = call i64 @rt_push_float(i64 %r3873,i64 %r3876,i64 %r3878)
  store i64 %r3879, ptr %t3880
  store i64 0, ptr %t3881
  %r3882 = load i64, ptr %t3881
  ret i64 %r3882
L3883:
  store i64 0, ptr %t3867
  br label %L3870
L3870:
  %r3884 = load i64, ptr %t3658
  store i64 %r3884, ptr %t3885
  %r3886 = load i64, ptr %t3885
  %r3887 = load i64, ptr %t3660
  store i64 %r3887, ptr %t3888
  %r3889 = load i64, ptr %t3888
  store i64 0, ptr %t3890
  %r3891 = load i64, ptr %t3890
  %r3892 = call i64 @rt_push_decimal(i64 %r3886,i64 %r3889,i64 %r3891)
  store i64 %r3892, ptr %t3893
  store i64 0, ptr %t3894
  %r3895 = load i64, ptr %t3894
  ret i64 %r3895
}
define i64 @rt_str_equal(i64 %a111,i64 %a112) {
entry:
  %t3896 = alloca i64
  %t3897 = alloca i64
  %t3899 = alloca i64
  %t3902 = alloca i64
  %t3904 = alloca i64
  %t3906 = alloca i64
  %t3909 = alloca i64
  %t3911 = alloca i64
  %t3913 = alloca i64
  %t3916 = alloca i64
  %t3918 = alloca i64
  %t3920 = alloca i64
  %t3922 = alloca i64
  %t3925 = alloca i64
  %t3930 = alloca i64
  %t3937 = alloca i64
  %t3933 = alloca i64
  %t3941 = alloca i64
  %t3942 = alloca i64
  %t3947 = alloca i64
  %t3954 = alloca i64
  %t3950 = alloca i64
  %t3958 = alloca i64
  %t3959 = alloca i64
  %t3963 = alloca i64
  %t3966 = alloca i64
  %t3969 = alloca i64
  %t3970 = alloca i64
  %t3974 = alloca i64
  %t3977 = alloca i64
  %t3980 = alloca i64
  %t3987 = alloca i64
  %t3989 = alloca i64
  %t3991 = alloca i64
  %t3992 = alloca i64
  %t3997 = alloca i64
  %t4004 = alloca i64
  %t4000 = alloca i64
  %t4007 = alloca i64
  store i64 %a111, ptr %t3896
  store i64 %a112, ptr %t3897
  %r3898 = load i64, ptr %t3896
  store i64 %r3898, ptr %t3899
  %r3900 = load i64, ptr %t3899
  %r3901 = call i64 @rt_sv_obj(i64 %r3900)
  store i64 %r3901, ptr %t3902
  %r3903 = load i64, ptr %t3902
  store i64 %r3903, ptr %t3904
  %r3905 = load i64, ptr %t3897
  store i64 %r3905, ptr %t3906
  %r3907 = load i64, ptr %t3906
  %r3908 = call i64 @rt_sv_obj(i64 %r3907)
  store i64 %r3908, ptr %t3909
  %r3910 = load i64, ptr %t3909
  store i64 %r3910, ptr %t3911
  %r3912 = load i64, ptr %t3904
  store i64 %r3912, ptr %t3913
  %r3914 = load i64, ptr %t3913
  %r3915 = call i64 @rt_peek(i64 %r3914)
  store i64 %r3915, ptr %t3916
  %r3917 = load i64, ptr %t3916
  store i64 %r3917, ptr %t3918
  %r3919 = load i64, ptr %t3918
  store i64 %r3919, ptr %t3920
  %r3921 = load i64, ptr %t3911
  store i64 %r3921, ptr %t3922
  %r3923 = load i64, ptr %t3922
  %r3924 = call i64 @rt_peek(i64 %r3923)
  store i64 %r3924, ptr %t3925
  %r3926 = load i64, ptr %t3920
  %r3927 = load i64, ptr %t3925
  %r3928 = icmp ne i64 %r3926, %r3927
  %r3929 = zext i1 %r3928 to i64
  store i64 %r3929, ptr %t3930
  %r3931 = load i64, ptr %t3930
  %r3932 = icmp ne i64 %r3931, 0
  store i64 zeroinitializer, ptr %t3933
  br i1 %r3932, label %L3934, label %L3936
L3934:
  store i64 0, ptr %t3937
  %r3938 = load i64, ptr %t3937
  ret i64 %r3938
L3939:
  store i64 0, ptr %t3933
  br label %L3936
L3936:
  %r3940 = load i64, ptr %t3918
  store i64 %r3940, ptr %t3941
  store i64 0, ptr %t3942
  %r3943 = load i64, ptr %t3941
  %r3944 = load i64, ptr %t3942
  %r3945 = icmp eq i64 %r3943, %r3944
  %r3946 = zext i1 %r3945 to i64
  store i64 %r3946, ptr %t3947
  %r3948 = load i64, ptr %t3947
  %r3949 = icmp ne i64 %r3948, 0
  store i64 zeroinitializer, ptr %t3950
  br i1 %r3949, label %L3951, label %L3953
L3951:
  store i64 1, ptr %t3954
  %r3955 = load i64, ptr %t3954
  ret i64 %r3955
L3956:
  store i64 0, ptr %t3950
  br label %L3953
L3953:
  %r3957 = load i64, ptr %t3904
  store i64 %r3957, ptr %t3958
  store i64 16, ptr %t3959
  %r3960 = load i64, ptr %t3958
  %r3961 = load i64, ptr %t3959
  %r3962 = call i64 @rt_wadd(i64 %r3960, i64 %r3961, i64 7)
  store i64 %r3962, ptr %t3963
  %r3964 = load i64, ptr %t3963
  %r3965 = call i64 @rt_peek(i64 %r3964)
  store i64 %r3965, ptr %t3966
  %r3967 = load i64, ptr %t3966
  %r3968 = load i64, ptr %t3911
  store i64 %r3968, ptr %t3969
  store i64 16, ptr %t3970
  %r3971 = load i64, ptr %t3969
  %r3972 = load i64, ptr %t3970
  %r3973 = call i64 @rt_wadd(i64 %r3971, i64 %r3972, i64 7)
  store i64 %r3973, ptr %t3974
  %r3975 = load i64, ptr %t3974
  %r3976 = call i64 @rt_peek(i64 %r3975)
  store i64 %r3976, ptr %t3977
  %r3978 = load i64, ptr %t3977
  %r3979 = load i64, ptr %t3918
  store i64 %r3979, ptr %t3980
  %r3981 = load i64, ptr %t3980
  %r3982 = load i64, ptr %t3966
  %r3983 = load i64, ptr %t3977
  %r3984 = load i64, ptr %t3980
  %r3985 = call i32 @memcmp(i64 %r3982, i64 %r3983, i64 %r3984)
  %r3986 = sext i32 %r3985 to i64
  store i64 %r3986, ptr %t3987
  %r3988 = load i64, ptr %t3987
  store i64 %r3988, ptr %t3989
  %r3990 = load i64, ptr %t3989
  store i64 %r3990, ptr %t3991
  store i64 0, ptr %t3992
  %r3993 = load i64, ptr %t3991
  %r3994 = load i64, ptr %t3992
  %r3995 = icmp eq i64 %r3993, %r3994
  %r3996 = zext i1 %r3995 to i64
  store i64 %r3996, ptr %t3997
  %r3998 = load i64, ptr %t3997
  %r3999 = icmp ne i64 %r3998, 0
  store i64 zeroinitializer, ptr %t4000
  br i1 %r3999, label %L4001, label %L4003
L4001:
  store i64 1, ptr %t4004
  %r4005 = load i64, ptr %t4004
  ret i64 %r4005
L4006:
  store i64 0, ptr %t4000
  br label %L4003
L4003:
  store i64 0, ptr %t4007
  %r4008 = load i64, ptr %t4007
  ret i64 %r4008
}
define i64 @rt_str_say(i64 %a113) {
entry:
  %t4009 = alloca i64
  %t4011 = alloca i64
  %t4014 = alloca i64
  %t4016 = alloca i64
  %t4018 = alloca i64
  %t4020 = alloca i64
  %t4023 = alloca i64
  %t4026 = alloca i64
  %t4029 = alloca i64
  %t4032 = alloca i64
  %t4038 = alloca i64
  %t4040 = alloca i64
  %t4042 = alloca i64
  %t4043 = alloca i64
  %t4048 = alloca i64
  %t4055 = alloca i64
  %t4058 = alloca i64
  %t4051 = alloca i64
  %t4059 = alloca i64
  store i64 %a113, ptr %t4009
  %r4010 = load i64, ptr %t4009
  store i64 %r4010, ptr %t4011
  %r4012 = load i64, ptr %t4011
  %r4013 = call i64 @rt_sv_obj(i64 %r4012)
  store i64 %r4013, ptr %t4014
  %r4015 = load i64, ptr %t4014
  store i64 %r4015, ptr %t4016
  %r4017 = load i64, ptr %t4016
  store i64 %r4017, ptr %t4018
  %r4019 = load i64, ptr %t4018
  store i64 2, ptr %t4020
  %r4021 = load i64, ptr %t4020
  %r4022 = call i64 @rt_at(i64 %r4019,i64 %r4021)
  store i64 %r4022, ptr %t4023
  %r4024 = load i64, ptr %t4023
  %r4025 = call i64 @rt_peek(i64 %r4024)
  store i64 %r4025, ptr %t4026
  %r4027 = load i64, ptr %t4026
  %r4028 = load i64, ptr %t4016
  store i64 %r4028, ptr %t4029
  %r4030 = load i64, ptr %t4029
  %r4031 = call i64 @rt_peek(i64 %r4030)
  store i64 %r4031, ptr %t4032
  %r4033 = load i64, ptr %t4032
  %r4034 = load i64, ptr %t4026
  %r4035 = load i64, ptr %t4032
  %r4036 = call i32 @tr_say(i64 %r4034, i64 %r4035)
  %r4037 = sext i32 %r4036 to i64
  store i64 %r4037, ptr %t4038
  %r4039 = load i64, ptr %t4038
  store i64 %r4039, ptr %t4040
  %r4041 = load i64, ptr %t4040
  store i64 %r4041, ptr %t4042
  store i64 0, ptr %t4043
  %r4044 = load i64, ptr %t4042
  %r4045 = load i64, ptr %t4043
  %r4046 = icmp ne i64 %r4044, %r4045
  %r4047 = zext i1 %r4046 to i64
  store i64 %r4047, ptr %t4048
  %r4049 = load i64, ptr %t4048
  %r4050 = icmp ne i64 %r4049, 0
  store i64 zeroinitializer, ptr %t4051
  br i1 %r4050, label %L4052, label %L4054
L4052:
  store i64 102, ptr %t4055
  %r4056 = load i64, ptr %t4055
  %r4057 = call i64 @rt_quit(i64 %r4056)
  store i64 %r4057, ptr %t4058
  store i64 0, ptr %t4051
  br label %L4054
L4054:
  store i64 0, ptr %t4059
  %r4060 = load i64, ptr %t4059
  ret i64 %r4060
}
define i64 @rt_display(i64 %a114,i64 %a115) {
entry:
  %t4061 = alloca i64
  %t4062 = alloca i64
  %t4064 = alloca i64
  %t4066 = alloca i64
  %t4068 = alloca i64
  %t4071 = alloca i64
  %t4074 = alloca i64
  %t4077 = alloca i64
  %t4079 = alloca i64
  %t4082 = alloca i64
  %t4084 = alloca i64
  %t4087 = alloca i64
  %t4088 = alloca i64
  store i64 %a114, ptr %t4061
  store i64 %a115, ptr %t4062
  %r4063 = call i64 @rt_str_new()
  store i64 %r4063, ptr %t4064
  %r4065 = load i64, ptr %t4064
  store i64 %r4065, ptr %t4066
  %r4067 = load i64, ptr %t4066
  store i64 %r4067, ptr %t4068
  %r4069 = load i64, ptr %t4068
  %r4070 = load i64, ptr %t4062
  store i64 %r4070, ptr %t4071
  %r4072 = load i64, ptr %t4071
  %r4073 = load i64, ptr %t4061
  store i64 %r4073, ptr %t4074
  %r4075 = load i64, ptr %t4074
  %r4076 = call i64 @rt_str_push_value(i64 %r4069,i64 %r4072,i64 %r4075)
  store i64 %r4076, ptr %t4077
  %r4078 = load i64, ptr %t4066
  store i64 %r4078, ptr %t4079
  %r4080 = load i64, ptr %t4079
  %r4081 = call i64 @rt_str_say(i64 %r4080)
  store i64 %r4081, ptr %t4082
  %r4083 = load i64, ptr %t4066
  store i64 %r4083, ptr %t4084
  %r4085 = load i64, ptr %t4084
  %r4086 = call i64 @rt_str_free(i64 %r4085)
  store i64 %r4086, ptr %t4087
  store i64 0, ptr %t4088
  %r4089 = load i64, ptr %t4088
  ret i64 %r4089
}
define i64 @rt_v_slot(i64 %a116) {
entry:
  %t4090 = alloca i64
  %t4091 = alloca i64
  %t4094 = alloca i64
  %t4097 = alloca i64
  %t4099 = alloca i64
  %t4102 = alloca i64
  store i64 %a116, ptr %t4090
  store i64 5, ptr %t4091
  %r4092 = load i64, ptr %t4091
  %r4093 = call i64 @rt_st(i64 %r4092)
  store i64 %r4093, ptr %t4094
  %r4095 = load i64, ptr %t4094
  %r4096 = load i64, ptr %t4090
  store i64 %r4096, ptr %t4097
  %r4098 = load i64, ptr %t4097
  store i64 32, ptr %t4099
  %r4100 = load i64, ptr %t4099
  %r4101 = call i64 @rt_slot(i64 %r4095,i64 %r4098,i64 %r4100)
  store i64 %r4101, ptr %t4102
  %r4103 = load i64, ptr %t4102
  ret i64 %r4103
}
define i64 @rt_vec_new() {
entry:
  %t4104 = alloca i64
  %t4106 = alloca i64
  %t4109 = alloca i64
  %t4110 = alloca i64
  %t4114 = alloca i64
  %t4117 = alloca i64
  %t4118 = alloca i64
  %t4121 = alloca i64
  %t4122 = alloca i64
  %t4126 = alloca i64
  %t4128 = alloca i64
  %t4130 = alloca i64
  %t4131 = alloca i64
  %t4136 = alloca i64
  %t4144 = alloca i64
  %t4147 = alloca i64
  %t4149 = alloca i64
  %t4150 = alloca i64
  %t4153 = alloca i64
  %t4156 = alloca i64
  %t4157 = alloca i64
  %t4161 = alloca i64
  %t4164 = alloca i64
  %t4166 = alloca i64
  %t4168 = alloca i64
  %t4171 = alloca i64
  %t4173 = alloca i64
  %t4175 = alloca i64
  %t4178 = alloca i64
  %t4180 = alloca i64
  %t4183 = alloca i64
  %t4185 = alloca i64
  %t4187 = alloca i64
  %t4190 = alloca i64
  %t4192 = alloca i64
  %t4195 = alloca i64
  %t4197 = alloca i64
  %t4199 = alloca i64
  %t4202 = alloca i64
  %t4204 = alloca i64
  %t4207 = alloca i64
  %t4209 = alloca i64
  %t4139 = alloca i64
  %t4212 = alloca i64
  %t4215 = alloca i64
  %t4216 = alloca i64
  %t4219 = alloca i64
  %t4224 = alloca i64
  %t4231 = alloca i64
  %t4234 = alloca i64
  %t4235 = alloca i64
  %t4239 = alloca i64
  %t4241 = alloca i64
  %t4242 = alloca i64
  %t4245 = alloca i64
  %t4246 = alloca i64
  %t4251 = alloca i64
  %t4258 = alloca i64
  %t4254 = alloca i64
  %t4261 = alloca i64
  %t4263 = alloca i64
  %t4264 = alloca i64
  %t4268 = alloca i64
  %t4273 = alloca i64
  %t4281 = alloca i64
  %t4276 = alloca i64
  %t4282 = alloca i64
  %t4284 = alloca i64
  %t4287 = alloca i64
  %t4290 = alloca i64
  %t4291 = alloca i64
  %t4295 = alloca i64
  %t4298 = alloca i64
  %t4301 = alloca i64
  %t4302 = alloca i64
  %t4305 = alloca i64
  %t4308 = alloca i64
  %t4227 = alloca i64
  %t4309 = alloca i64
  %t4312 = alloca i64
  %t4314 = alloca i64
  %t4316 = alloca i64
  %t4319 = alloca i64
  %t4321 = alloca i64
  %t4323 = alloca i64
  %t4325 = alloca i64
  %t4328 = alloca i64
  %t4330 = alloca i64
  %t4332 = alloca i64
  %t4335 = alloca i64
  %t4337 = alloca i64
  %t4340 = alloca i64
  %t4342 = alloca i64
  %t4344 = alloca i64
  %t4347 = alloca i64
  %t4349 = alloca i64
  %t4352 = alloca i64
  %t4354 = alloca i64
  %t4356 = alloca i64
  %t4359 = alloca i64
  %t4361 = alloca i64
  %t4364 = alloca i64
  %t4365 = alloca i64
  %t4368 = alloca i64
  %t4369 = alloca i64
  %t4373 = alloca i64
  %t4376 = alloca i64
  %t4378 = alloca i64
  store i64 9, ptr %t4104
  %r4105 = load i64, ptr %t4104
  store i64 9, ptr %t4106
  %r4107 = load i64, ptr %t4106
  %r4108 = call i64 @rt_st(i64 %r4107)
  store i64 %r4108, ptr %t4109
  store i64 1, ptr %t4110
  %r4111 = load i64, ptr %t4109
  %r4112 = load i64, ptr %t4110
  %r4113 = call i64 @rt_wadd(i64 %r4111, i64 %r4112, i64 7)
  store i64 %r4113, ptr %t4114
  %r4115 = load i64, ptr %t4114
  %r4116 = call i64 @rt_set_st(i64 %r4105,i64 %r4115)
  store i64 %r4116, ptr %t4117
  store i64 8, ptr %t4118
  %r4119 = load i64, ptr %t4118
  %r4120 = call i64 @rt_st(i64 %r4119)
  store i64 %r4120, ptr %t4121
  store i64 1, ptr %t4122
  %r4123 = load i64, ptr %t4121
  %r4124 = load i64, ptr %t4122
  %r4125 = call i64 @rt_wsub(i64 %r4123, i64 %r4124, i64 7)
  store i64 %r4125, ptr %t4126
  %r4127 = load i64, ptr %t4126
  store i64 %r4127, ptr %t4128
  %r4129 = load i64, ptr %t4128
  store i64 %r4129, ptr %t4130
  store i64 0, ptr %t4131
  %r4132 = load i64, ptr %t4130
  %r4133 = load i64, ptr %t4131
  %r4134 = icmp sge i64 %r4132, %r4133
  %r4135 = zext i1 %r4134 to i64
  store i64 %r4135, ptr %t4136
  %r4137 = load i64, ptr %t4136
  %r4138 = icmp ne i64 %r4137, 0
  store i64 zeroinitializer, ptr %t4139
  br i1 %r4138, label %L4140, label %L4142
L4140:
  %r4143 = load i64, ptr %t4128
  store i64 %r4143, ptr %t4144
  %r4145 = load i64, ptr %t4144
  %r4146 = call i64 @rt_v_slot(i64 %r4145)
  store i64 %r4146, ptr %t4147
  %r4148 = load i64, ptr %t4147
  store i64 %r4148, ptr %t4149
  store i64 8, ptr %t4150
  %r4151 = load i64, ptr %t4150
  %r4152 = load i64, ptr %t4149
  store i64 %r4152, ptr %t4153
  %r4154 = load i64, ptr %t4153
  %r4155 = call i64 @rt_peek(i64 %r4154)
  store i64 %r4155, ptr %t4156
  store i64 1, ptr %t4157
  %r4158 = load i64, ptr %t4156
  %r4159 = load i64, ptr %t4157
  %r4160 = call i64 @rt_wadd(i64 %r4158, i64 %r4159, i64 7)
  store i64 %r4160, ptr %t4161
  %r4162 = load i64, ptr %t4161
  %r4163 = call i64 @rt_set_st(i64 %r4151,i64 %r4162)
  store i64 %r4163, ptr %t4164
  %r4165 = load i64, ptr %t4149
  store i64 %r4165, ptr %t4166
  %r4167 = load i64, ptr %t4166
  store i64 0, ptr %t4168
  %r4169 = load i64, ptr %t4168
  %r4170 = call i64 @rt_poke(i64 %r4167,i64 %r4169)
  store i64 %r4170, ptr %t4171
  %r4172 = load i64, ptr %t4149
  store i64 %r4172, ptr %t4173
  %r4174 = load i64, ptr %t4173
  store i64 1, ptr %t4175
  %r4176 = load i64, ptr %t4175
  %r4177 = call i64 @rt_at(i64 %r4174,i64 %r4176)
  store i64 %r4177, ptr %t4178
  %r4179 = load i64, ptr %t4178
  store i64 0, ptr %t4180
  %r4181 = load i64, ptr %t4180
  %r4182 = call i64 @rt_poke(i64 %r4179,i64 %r4181)
  store i64 %r4182, ptr %t4183
  %r4184 = load i64, ptr %t4149
  store i64 %r4184, ptr %t4185
  %r4186 = load i64, ptr %t4185
  store i64 2, ptr %t4187
  %r4188 = load i64, ptr %t4187
  %r4189 = call i64 @rt_at(i64 %r4186,i64 %r4188)
  store i64 %r4189, ptr %t4190
  %r4191 = load i64, ptr %t4190
  store i64 0, ptr %t4192
  %r4193 = load i64, ptr %t4192
  %r4194 = call i64 @rt_poke(i64 %r4191,i64 %r4193)
  store i64 %r4194, ptr %t4195
  %r4196 = load i64, ptr %t4149
  store i64 %r4196, ptr %t4197
  %r4198 = load i64, ptr %t4197
  store i64 3, ptr %t4199
  %r4200 = load i64, ptr %t4199
  %r4201 = call i64 @rt_at(i64 %r4198,i64 %r4200)
  store i64 %r4201, ptr %t4202
  %r4203 = load i64, ptr %t4202
  store i64 0, ptr %t4204
  %r4205 = load i64, ptr %t4204
  %r4206 = call i64 @rt_poke(i64 %r4203,i64 %r4205)
  store i64 %r4206, ptr %t4207
  %r4208 = load i64, ptr %t4128
  store i64 %r4208, ptr %t4209
  %r4210 = load i64, ptr %t4209
  ret i64 %r4210
L4211:
  store i64 0, ptr %t4139
  br label %L4142
L4142:
  store i64 6, ptr %t4212
  %r4213 = load i64, ptr %t4212
  %r4214 = call i64 @rt_st(i64 %r4213)
  store i64 %r4214, ptr %t4215
  store i64 7, ptr %t4216
  %r4217 = load i64, ptr %t4216
  %r4218 = call i64 @rt_st(i64 %r4217)
  store i64 %r4218, ptr %t4219
  %r4220 = load i64, ptr %t4215
  %r4221 = load i64, ptr %t4219
  %r4222 = icmp eq i64 %r4220, %r4221
  %r4223 = zext i1 %r4222 to i64
  store i64 %r4223, ptr %t4224
  %r4225 = load i64, ptr %t4224
  %r4226 = icmp ne i64 %r4225, 0
  store i64 zeroinitializer, ptr %t4227
  br i1 %r4226, label %L4228, label %L4230
L4228:
  store i64 7, ptr %t4231
  %r4232 = load i64, ptr %t4231
  %r4233 = call i64 @rt_st(i64 %r4232)
  store i64 %r4233, ptr %t4234
  store i64 2, ptr %t4235
  %r4236 = load i64, ptr %t4234
  %r4237 = load i64, ptr %t4235
  %r4238 = call i64 @rt_wmul(i64 %r4236, i64 %r4237, i64 7)
  store i64 %r4238, ptr %t4239
  %r4240 = load i64, ptr %t4239
  store i64 %r4240, ptr %t4241
  store i64 7, ptr %t4242
  %r4243 = load i64, ptr %t4242
  %r4244 = call i64 @rt_st(i64 %r4243)
  store i64 %r4244, ptr %t4245
  store i64 16, ptr %t4246
  %r4247 = load i64, ptr %t4245
  %r4248 = load i64, ptr %t4246
  %r4249 = icmp slt i64 %r4247, %r4248
  %r4250 = zext i1 %r4249 to i64
  store i64 %r4250, ptr %t4251
  %r4252 = load i64, ptr %t4251
  %r4253 = icmp ne i64 %r4252, 0
  store i64 zeroinitializer, ptr %t4254
  br i1 %r4253, label %L4255, label %L4257
L4255:
  store i64 16, ptr %t4258
  %r4259 = load i64, ptr %t4258
  store i64 %r4259, ptr %t4241
  store i64 0, ptr %t4254
  br label %L4257
L4257:
  %r4260 = load i64, ptr %t4241
  store i64 %r4260, ptr %t4261
  %r4262 = call i64 @rt_max_word()
  store i64 %r4262, ptr %t4263
  store i64 32, ptr %t4264
  %r4265 = load i64, ptr %t4263
  %r4266 = load i64, ptr %t4264
  %r4267 = call i64 @rt_wquotient(i64 %r4265, i64 %r4266, i64 7)
  store i64 %r4267, ptr %t4268
  %r4269 = load i64, ptr %t4261
  %r4270 = load i64, ptr %t4268
  %r4271 = icmp sgt i64 %r4269, %r4270
  %r4272 = zext i1 %r4271 to i64
  store i64 %r4272, ptr %t4273
  %r4274 = load i64, ptr %t4273
  %r4275 = icmp ne i64 %r4274, 0
  store i64 zeroinitializer, ptr %t4276
  br i1 %r4275, label %L4277, label %L4279
L4277:
  %r4280 = call i64 @rt_sv_fail()
  store i64 %r4280, ptr %t4281
  store i64 0, ptr %t4276
  br label %L4279
L4279:
  store i64 5, ptr %t4282
  %r4283 = load i64, ptr %t4282
  store i64 5, ptr %t4284
  %r4285 = load i64, ptr %t4284
  %r4286 = call i64 @rt_st(i64 %r4285)
  store i64 %r4286, ptr %t4287
  %r4288 = load i64, ptr %t4287
  %r4289 = load i64, ptr %t4241
  store i64 %r4289, ptr %t4290
  store i64 32, ptr %t4291
  %r4292 = load i64, ptr %t4290
  %r4293 = load i64, ptr %t4291
  %r4294 = call i64 @rt_wmul(i64 %r4292, i64 %r4293, i64 7)
  store i64 %r4294, ptr %t4295
  %r4296 = load i64, ptr %t4295
  %r4297 = call i64 @rt_resize(i64 %r4288,i64 %r4296)
  store i64 %r4297, ptr %t4298
  %r4299 = load i64, ptr %t4298
  %r4300 = call i64 @rt_set_st(i64 %r4283,i64 %r4299)
  store i64 %r4300, ptr %t4301
  store i64 7, ptr %t4302
  %r4303 = load i64, ptr %t4302
  %r4304 = load i64, ptr %t4241
  store i64 %r4304, ptr %t4305
  %r4306 = load i64, ptr %t4305
  %r4307 = call i64 @rt_set_st(i64 %r4303,i64 %r4306)
  store i64 %r4307, ptr %t4308
  store i64 0, ptr %t4227
  br label %L4230
L4230:
  store i64 6, ptr %t4309
  %r4310 = load i64, ptr %t4309
  %r4311 = call i64 @rt_st(i64 %r4310)
  store i64 %r4311, ptr %t4312
  %r4313 = load i64, ptr %t4312
  store i64 %r4313, ptr %t4314
  %r4315 = load i64, ptr %t4314
  store i64 %r4315, ptr %t4316
  %r4317 = load i64, ptr %t4316
  %r4318 = call i64 @rt_v_slot(i64 %r4317)
  store i64 %r4318, ptr %t4319
  %r4320 = load i64, ptr %t4319
  store i64 %r4320, ptr %t4321
  %r4322 = load i64, ptr %t4321
  store i64 %r4322, ptr %t4323
  %r4324 = load i64, ptr %t4323
  store i64 0, ptr %t4325
  %r4326 = load i64, ptr %t4325
  %r4327 = call i64 @rt_poke(i64 %r4324,i64 %r4326)
  store i64 %r4327, ptr %t4328
  %r4329 = load i64, ptr %t4321
  store i64 %r4329, ptr %t4330
  %r4331 = load i64, ptr %t4330
  store i64 1, ptr %t4332
  %r4333 = load i64, ptr %t4332
  %r4334 = call i64 @rt_at(i64 %r4331,i64 %r4333)
  store i64 %r4334, ptr %t4335
  %r4336 = load i64, ptr %t4335
  store i64 0, ptr %t4337
  %r4338 = load i64, ptr %t4337
  %r4339 = call i64 @rt_poke(i64 %r4336,i64 %r4338)
  store i64 %r4339, ptr %t4340
  %r4341 = load i64, ptr %t4321
  store i64 %r4341, ptr %t4342
  %r4343 = load i64, ptr %t4342
  store i64 2, ptr %t4344
  %r4345 = load i64, ptr %t4344
  %r4346 = call i64 @rt_at(i64 %r4343,i64 %r4345)
  store i64 %r4346, ptr %t4347
  %r4348 = load i64, ptr %t4347
  store i64 0, ptr %t4349
  %r4350 = load i64, ptr %t4349
  %r4351 = call i64 @rt_poke(i64 %r4348,i64 %r4350)
  store i64 %r4351, ptr %t4352
  %r4353 = load i64, ptr %t4321
  store i64 %r4353, ptr %t4354
  %r4355 = load i64, ptr %t4354
  store i64 3, ptr %t4356
  %r4357 = load i64, ptr %t4356
  %r4358 = call i64 @rt_at(i64 %r4355,i64 %r4357)
  store i64 %r4358, ptr %t4359
  %r4360 = load i64, ptr %t4359
  store i64 0, ptr %t4361
  %r4362 = load i64, ptr %t4361
  %r4363 = call i64 @rt_poke(i64 %r4360,i64 %r4362)
  store i64 %r4363, ptr %t4364
  store i64 6, ptr %t4365
  %r4366 = load i64, ptr %t4365
  %r4367 = load i64, ptr %t4314
  store i64 %r4367, ptr %t4368
  store i64 1, ptr %t4369
  %r4370 = load i64, ptr %t4368
  %r4371 = load i64, ptr %t4369
  %r4372 = call i64 @rt_wadd(i64 %r4370, i64 %r4371, i64 7)
  store i64 %r4372, ptr %t4373
  %r4374 = load i64, ptr %t4373
  %r4375 = call i64 @rt_set_st(i64 %r4366,i64 %r4374)
  store i64 %r4375, ptr %t4376
  %r4377 = load i64, ptr %t4314
  store i64 %r4377, ptr %t4378
  %r4379 = load i64, ptr %t4378
  ret i64 %r4379
}
define i64 @rt_vec_obj(i64 %a117) {
entry:
  %t4380 = alloca i64
  %t4382 = alloca i64
  %t4386 = alloca i64
  store i64 %a117, ptr %t4380
  %r4381 = load i64, ptr %t4380
  store i64 %r4381, ptr %t4382
  %r4383 = load i64, ptr %t4382
  %r4384 = load i64, ptr %t4382
  %r4385 = call i64 @tr_vec_slot(i64 %r4384)
  store i64 %r4385, ptr %t4386
  %r4387 = load i64, ptr %t4386
  ret i64 %r4387
}
define i64 @rt_plain(i64 %a118) {
entry:
  %t4388 = alloca i64
  %t4390 = alloca i64
  %t4391 = alloca i64
  %t4396 = alloca i64
  %t4398 = alloca i64
  %t4404 = alloca i64
  %t4405 = alloca i64
  %t4410 = alloca i64
  store i64 %a118, ptr %t4388
  %r4389 = load i64, ptr %t4388
  store i64 %r4389, ptr %t4390
  store i64 3, ptr %t4391
  %r4392 = load i64, ptr %t4390
  %r4393 = load i64, ptr %t4391
  %r4394 = icmp ne i64 %r4392, %r4393
  %r4395 = zext i1 %r4394 to i64
  store i64 %r4395, ptr %t4396
  %r4397 = load i64, ptr %t4396
  store i64 %r4397, ptr %t4398
  %r4399 = load i64, ptr %t4398
  %r4400 = icmp ne i64 %r4399, 0
  br i1 %r4400, label %L4401, label %L4402
L4401:
  %r4403 = load i64, ptr %t4388
  store i64 %r4403, ptr %t4404
  store i64 1000, ptr %t4405
  %r4406 = load i64, ptr %t4404
  %r4407 = load i64, ptr %t4405
  %r4408 = icmp slt i64 %r4406, %r4407
  %r4409 = zext i1 %r4408 to i64
  store i64 %r4409, ptr %t4410
  %r4411 = load i64, ptr %t4410
  store i64 %r4411, ptr %t4398
  br label %L4402
L4402:
  %r4412 = load i64, ptr %t4398
  ret i64 %r4412
}
define i64 @rt_vec_drop_elem(i64 %a119,i64 %a120) {
entry:
  %t4413 = alloca i64
  %t4414 = alloca i64
  %t4416 = alloca i64
  %t4417 = alloca i64
  %t4422 = alloca i64
  %t4430 = alloca i64
  %t4433 = alloca i64
  %t4435 = alloca i64
  %t4436 = alloca i64
  %t4441 = alloca i64
  %t4449 = alloca i64
  %t4452 = alloca i64
  %t4454 = alloca i64
  %t4455 = alloca i64
  %t4460 = alloca i64
  %t4467 = alloca i64
  %t4470 = alloca i64
  %t4471 = alloca i64
  %t4476 = alloca i64
  %t4484 = alloca i64
  %t4486 = alloca i64
  %t4488 = alloca i64
  %t4479 = alloca i64
  %t4489 = alloca i64
  %t4492 = alloca i64
  %t4495 = alloca i64
  %t4498 = alloca i64
  %t4463 = alloca i64
  %t4444 = alloca i64
  %t4425 = alloca i64
  store i64 %a119, ptr %t4413
  store i64 %a120, ptr %t4414
  %r4415 = load i64, ptr %t4413
  store i64 %r4415, ptr %t4416
  store i64 3, ptr %t4417
  %r4418 = load i64, ptr %t4416
  %r4419 = load i64, ptr %t4417
  %r4420 = icmp eq i64 %r4418, %r4419
  %r4421 = zext i1 %r4420 to i64
  store i64 %r4421, ptr %t4422
  %r4423 = load i64, ptr %t4422
  %r4424 = icmp ne i64 %r4423, 0
  store i64 zeroinitializer, ptr %t4425
  br i1 %r4424, label %L4426, label %L4427
L4426:
  %r4429 = load i64, ptr %t4414
  store i64 %r4429, ptr %t4430
  %r4431 = load i64, ptr %t4430
  %r4432 = call i64 @rt_str_free(i64 %r4431)
  store i64 %r4432, ptr %t4433
  store i64 0, ptr %t4425
  br label %L4428
L4427:
  %r4434 = load i64, ptr %t4413
  store i64 %r4434, ptr %t4435
  store i64 1000000, ptr %t4436
  %r4437 = load i64, ptr %t4435
  %r4438 = load i64, ptr %t4436
  %r4439 = icmp sge i64 %r4437, %r4438
  %r4440 = zext i1 %r4439 to i64
  store i64 %r4440, ptr %t4441
  %r4442 = load i64, ptr %t4441
  %r4443 = icmp ne i64 %r4442, 0
  store i64 zeroinitializer, ptr %t4444
  br i1 %r4443, label %L4445, label %L4446
L4445:
  %r4448 = load i64, ptr %t4414
  store i64 %r4448, ptr %t4449
  %r4450 = load i64, ptr %t4449
  %r4451 = call i64 @rt_vec_free(i64 %r4450)
  store i64 %r4451, ptr %t4452
  store i64 0, ptr %t4444
  br label %L4447
L4446:
  %r4453 = load i64, ptr %t4413
  store i64 %r4453, ptr %t4454
  store i64 1000, ptr %t4455
  %r4456 = load i64, ptr %t4454
  %r4457 = load i64, ptr %t4455
  %r4458 = icmp sge i64 %r4456, %r4457
  %r4459 = zext i1 %r4458 to i64
  store i64 %r4459, ptr %t4460
  %r4461 = load i64, ptr %t4460
  %r4462 = icmp ne i64 %r4461, 0
  store i64 zeroinitializer, ptr %t4463
  br i1 %r4462, label %L4464, label %L4466
L4464:
  store i64 12, ptr %t4467
  %r4468 = load i64, ptr %t4467
  %r4469 = call i64 @rt_st(i64 %r4468)
  store i64 %r4469, ptr %t4470
  store i64 0, ptr %t4471
  %r4472 = load i64, ptr %t4470
  %r4473 = load i64, ptr %t4471
  %r4474 = icmp eq i64 %r4472, %r4473
  %r4475 = zext i1 %r4474 to i64
  store i64 %r4475, ptr %t4476
  %r4477 = load i64, ptr %t4476
  %r4478 = icmp ne i64 %r4477, 0
  store i64 zeroinitializer, ptr %t4479
  br i1 %r4478, label %L4480, label %L4482
L4480:
  %r4483 = call i64 @rt_m_prefix()
  store i64 %r4483, ptr %t4484
  %r4485 = call i64 @rt_m_drop_hook()
  store i64 %r4485, ptr %t4486
  %r4487 = call i64 @rt_die()
  store i64 %r4487, ptr %t4488
  store i64 0, ptr %t4479
  br label %L4482
L4482:
  store i64 12, ptr %t4489
  %r4490 = load i64, ptr %t4489
  %r4491 = call i64 @rt_st(i64 %r4490)
  store i64 %r4491, ptr %t4492
  %r4493 = load i64, ptr %t4492
  %r4494 = load i64, ptr %t4413
  store i64 %r4494, ptr %t4495
  %r4496 = load i64, ptr %t4495
  %r4497 = load i64, ptr %t4414
  store i64 %r4497, ptr %t4498
  %r4499 = load i64, ptr %t4498
  %r4500 = load i64, ptr %t4492
  %r4501 = load i64, ptr %t4495
  %r4502 = load i64, ptr %t4498
  call void @tr_call2v(i64 %r4500, i64 %r4501, i64 %r4502)
  store i64 0, ptr %t4463
  br label %L4466
L4466:
  %r4503 = load i64, ptr %t4463
  store i64 %r4503, ptr %t4444
  br label %L4447
L4447:
  %r4504 = load i64, ptr %t4444
  store i64 %r4504, ptr %t4425
  br label %L4428
L4428:
  %r4505 = load i64, ptr %t4425
  ret i64 %r4505
}
define i64 @rt_vec_copy_elem(i64 %a121,i64 %a122) {
entry:
  %t4506 = alloca i64
  %t4507 = alloca i64
  %t4509 = alloca i64
  %t4510 = alloca i64
  %t4515 = alloca i64
  %t4523 = alloca i64
  %t4526 = alloca i64
  %t4518 = alloca i64
  %t4530 = alloca i64
  %t4531 = alloca i64
  %t4536 = alloca i64
  %t4544 = alloca i64
  %t4547 = alloca i64
  %t4539 = alloca i64
  %t4551 = alloca i64
  %t4552 = alloca i64
  %t4557 = alloca i64
  %t4564 = alloca i64
  %t4567 = alloca i64
  %t4568 = alloca i64
  %t4573 = alloca i64
  %t4581 = alloca i64
  %t4583 = alloca i64
  %t4585 = alloca i64
  %t4576 = alloca i64
  %t4586 = alloca i64
  %t4589 = alloca i64
  %t4592 = alloca i64
  %t4595 = alloca i64
  %t4601 = alloca i64
  %t4560 = alloca i64
  %t4605 = alloca i64
  store i64 %a121, ptr %t4506
  store i64 %a122, ptr %t4507
  %r4508 = load i64, ptr %t4506
  store i64 %r4508, ptr %t4509
  store i64 3, ptr %t4510
  %r4511 = load i64, ptr %t4509
  %r4512 = load i64, ptr %t4510
  %r4513 = icmp eq i64 %r4511, %r4512
  %r4514 = zext i1 %r4513 to i64
  store i64 %r4514, ptr %t4515
  %r4516 = load i64, ptr %t4515
  %r4517 = icmp ne i64 %r4516, 0
  store i64 zeroinitializer, ptr %t4518
  br i1 %r4517, label %L4519, label %L4521
L4519:
  %r4522 = load i64, ptr %t4507
  store i64 %r4522, ptr %t4523
  %r4524 = load i64, ptr %t4523
  %r4525 = call i64 @rt_str_copy(i64 %r4524)
  store i64 %r4525, ptr %t4526
  %r4527 = load i64, ptr %t4526
  ret i64 %r4527
L4528:
  store i64 0, ptr %t4518
  br label %L4521
L4521:
  %r4529 = load i64, ptr %t4506
  store i64 %r4529, ptr %t4530
  store i64 1000000, ptr %t4531
  %r4532 = load i64, ptr %t4530
  %r4533 = load i64, ptr %t4531
  %r4534 = icmp sge i64 %r4532, %r4533
  %r4535 = zext i1 %r4534 to i64
  store i64 %r4535, ptr %t4536
  %r4537 = load i64, ptr %t4536
  %r4538 = icmp ne i64 %r4537, 0
  store i64 zeroinitializer, ptr %t4539
  br i1 %r4538, label %L4540, label %L4542
L4540:
  %r4543 = load i64, ptr %t4507
  store i64 %r4543, ptr %t4544
  %r4545 = load i64, ptr %t4544
  %r4546 = call i64 @rt_vec_copy(i64 %r4545)
  store i64 %r4546, ptr %t4547
  %r4548 = load i64, ptr %t4547
  ret i64 %r4548
L4549:
  store i64 0, ptr %t4539
  br label %L4542
L4542:
  %r4550 = load i64, ptr %t4506
  store i64 %r4550, ptr %t4551
  store i64 1000, ptr %t4552
  %r4553 = load i64, ptr %t4551
  %r4554 = load i64, ptr %t4552
  %r4555 = icmp sge i64 %r4553, %r4554
  %r4556 = zext i1 %r4555 to i64
  store i64 %r4556, ptr %t4557
  %r4558 = load i64, ptr %t4557
  %r4559 = icmp ne i64 %r4558, 0
  store i64 zeroinitializer, ptr %t4560
  br i1 %r4559, label %L4561, label %L4563
L4561:
  store i64 11, ptr %t4564
  %r4565 = load i64, ptr %t4564
  %r4566 = call i64 @rt_st(i64 %r4565)
  store i64 %r4566, ptr %t4567
  store i64 0, ptr %t4568
  %r4569 = load i64, ptr %t4567
  %r4570 = load i64, ptr %t4568
  %r4571 = icmp eq i64 %r4569, %r4570
  %r4572 = zext i1 %r4571 to i64
  store i64 %r4572, ptr %t4573
  %r4574 = load i64, ptr %t4573
  %r4575 = icmp ne i64 %r4574, 0
  store i64 zeroinitializer, ptr %t4576
  br i1 %r4575, label %L4577, label %L4579
L4577:
  %r4580 = call i64 @rt_m_prefix()
  store i64 %r4580, ptr %t4581
  %r4582 = call i64 @rt_m_copy_hook()
  store i64 %r4582, ptr %t4583
  %r4584 = call i64 @rt_die()
  store i64 %r4584, ptr %t4585
  store i64 0, ptr %t4576
  br label %L4579
L4579:
  store i64 11, ptr %t4586
  %r4587 = load i64, ptr %t4586
  %r4588 = call i64 @rt_st(i64 %r4587)
  store i64 %r4588, ptr %t4589
  %r4590 = load i64, ptr %t4589
  %r4591 = load i64, ptr %t4506
  store i64 %r4591, ptr %t4592
  %r4593 = load i64, ptr %t4592
  %r4594 = load i64, ptr %t4507
  store i64 %r4594, ptr %t4595
  %r4596 = load i64, ptr %t4595
  %r4597 = load i64, ptr %t4589
  %r4598 = load i64, ptr %t4592
  %r4599 = load i64, ptr %t4595
  %r4600 = call i64 @tr_call2(i64 %r4597, i64 %r4598, i64 %r4599)
  store i64 %r4600, ptr %t4601
  %r4602 = load i64, ptr %t4601
  ret i64 %r4602
L4603:
  store i64 0, ptr %t4560
  br label %L4563
L4563:
  %r4604 = load i64, ptr %t4507
  store i64 %r4604, ptr %t4605
  %r4606 = load i64, ptr %t4605
  ret i64 %r4606
}
define i64 @rt_vec_free(i64 %a123) {
entry:
  %t4607 = alloca i64
  %t4609 = alloca i64
  %t4610 = alloca i64
  %t4615 = alloca i64
  %t4622 = alloca i64
  %t4618 = alloca i64
  %t4626 = alloca i64
  %t4629 = alloca i64
  %t4631 = alloca i64
  %t4633 = alloca i64
  %t4636 = alloca i64
  %t4638 = alloca i64
  %t4640 = alloca i64
  %t4642 = alloca i64
  %t4645 = alloca i64
  %t4648 = alloca i64
  %t4650 = alloca i64
  %t4651 = alloca i64
  %t4653 = alloca i64
  %t4655 = alloca i64
  %t4658 = alloca i64
  %t4666 = alloca i64
  %t4661 = alloca i64
  %t4672 = alloca i64
  %t4674 = alloca i64
  %t4679 = alloca i64
  %t4683 = alloca i64
  %t4686 = alloca i64
  %t4689 = alloca i64
  %t4691 = alloca i64
  %t4694 = alloca i64
  %t4697 = alloca i64
  %t4700 = alloca i64
  %t4703 = alloca i64
  %t4706 = alloca i64
  %t4709 = alloca i64
  %t4710 = alloca i64
  %t4714 = alloca i64
  %t4717 = alloca i64
  %t4720 = alloca i64
  %t4722 = alloca i64
  %t4724 = alloca i64
  %t4726 = alloca i64
  %t4729 = alloca i64
  %t4732 = alloca i64
  %t4736 = alloca i64
  %t4738 = alloca i64
  %t4741 = alloca i64
  %t4743 = alloca i64
  %t4746 = alloca i64
  %t4748 = alloca i64
  %t4750 = alloca i64
  %t4753 = alloca i64
  %t4755 = alloca i64
  %t4758 = alloca i64
  %t4760 = alloca i64
  %t4762 = alloca i64
  %t4765 = alloca i64
  %t4766 = alloca i64
  %t4770 = alloca i64
  %t4773 = alloca i64
  %t4774 = alloca i64
  %t4777 = alloca i64
  %t4778 = alloca i64
  %t4782 = alloca i64
  %t4785 = alloca i64
  %t4786 = alloca i64
  %t4788 = alloca i64
  %t4791 = alloca i64
  %t4792 = alloca i64
  %t4796 = alloca i64
  %t4799 = alloca i64
  %t4800 = alloca i64
  store i64 %a123, ptr %t4607
  %r4608 = load i64, ptr %t4607
  store i64 %r4608, ptr %t4609
  store i64 -1, ptr %t4610
  %r4611 = load i64, ptr %t4609
  %r4612 = load i64, ptr %t4610
  %r4613 = icmp eq i64 %r4611, %r4612
  %r4614 = zext i1 %r4613 to i64
  store i64 %r4614, ptr %t4615
  %r4616 = load i64, ptr %t4615
  %r4617 = icmp ne i64 %r4616, 0
  store i64 zeroinitializer, ptr %t4618
  br i1 %r4617, label %L4619, label %L4621
L4619:
  store i64 0, ptr %t4622
  %r4623 = load i64, ptr %t4622
  ret i64 %r4623
L4624:
  store i64 0, ptr %t4618
  br label %L4621
L4621:
  %r4625 = load i64, ptr %t4607
  store i64 %r4625, ptr %t4626
  %r4627 = load i64, ptr %t4626
  %r4628 = call i64 @rt_vec_obj(i64 %r4627)
  store i64 %r4628, ptr %t4629
  %r4630 = load i64, ptr %t4629
  store i64 %r4630, ptr %t4631
  %r4632 = load i64, ptr %t4631
  store i64 %r4632, ptr %t4633
  %r4634 = load i64, ptr %t4633
  %r4635 = call i64 @rt_peek(i64 %r4634)
  store i64 %r4635, ptr %t4636
  %r4637 = load i64, ptr %t4636
  store i64 %r4637, ptr %t4638
  %r4639 = load i64, ptr %t4631
  store i64 %r4639, ptr %t4640
  %r4641 = load i64, ptr %t4640
  store i64 3, ptr %t4642
  %r4643 = load i64, ptr %t4642
  %r4644 = call i64 @rt_at(i64 %r4641,i64 %r4643)
  store i64 %r4644, ptr %t4645
  %r4646 = load i64, ptr %t4645
  %r4647 = call i64 @rt_peek(i64 %r4646)
  store i64 %r4647, ptr %t4648
  %r4649 = load i64, ptr %t4648
  store i64 %r4649, ptr %t4650
  store i64 0, ptr %t4651
  %r4652 = load i64, ptr %t4651
  store i64 %r4652, ptr %t4653
  %r4654 = load i64, ptr %t4650
  store i64 %r4654, ptr %t4655
  %r4656 = load i64, ptr %t4655
  %r4657 = call i64 @rt_plain(i64 %r4656)
  store i64 %r4657, ptr %t4658
  %r4659 = load i64, ptr %t4658
  %r4660 = icmp ne i64 %r4659, 0
  store i64 zeroinitializer, ptr %t4661
  br i1 %r4660, label %L4662, label %L4664
L4662:
  %r4665 = load i64, ptr %t4638
  store i64 %r4665, ptr %t4666
  %r4667 = load i64, ptr %t4666
  store i64 %r4667, ptr %t4653
  store i64 0, ptr %t4661
  br label %L4664
L4664:
  br label %L4668
L4668:
  %r4671 = load i64, ptr %t4653
  store i64 %r4671, ptr %t4672
  %r4673 = load i64, ptr %t4638
  store i64 %r4673, ptr %t4674
  %r4675 = load i64, ptr %t4672
  %r4676 = load i64, ptr %t4674
  %r4677 = icmp slt i64 %r4675, %r4676
  %r4678 = zext i1 %r4677 to i64
  store i64 %r4678, ptr %t4679
  %r4680 = load i64, ptr %t4679
  %r4681 = icmp ne i64 %r4680, 0
  br i1 %r4681, label %L4669, label %L4670
L4669:
  %r4682 = load i64, ptr %t4650
  store i64 %r4682, ptr %t4683
  %r4684 = load i64, ptr %t4683
  %r4685 = load i64, ptr %t4607
  store i64 %r4685, ptr %t4686
  %r4687 = load i64, ptr %t4686
  %r4688 = call i64 @rt_v_slot(i64 %r4687)
  store i64 %r4688, ptr %t4689
  %r4690 = load i64, ptr %t4689
  store i64 2, ptr %t4691
  %r4692 = load i64, ptr %t4691
  %r4693 = call i64 @rt_at(i64 %r4690,i64 %r4692)
  store i64 %r4693, ptr %t4694
  %r4695 = load i64, ptr %t4694
  %r4696 = call i64 @rt_peek(i64 %r4695)
  store i64 %r4696, ptr %t4697
  %r4698 = load i64, ptr %t4697
  %r4699 = load i64, ptr %t4653
  store i64 %r4699, ptr %t4700
  %r4701 = load i64, ptr %t4700
  %r4702 = call i64 @rt_at(i64 %r4698,i64 %r4701)
  store i64 %r4702, ptr %t4703
  %r4704 = load i64, ptr %t4703
  %r4705 = call i64 @rt_peek(i64 %r4704)
  store i64 %r4705, ptr %t4706
  %r4707 = load i64, ptr %t4706
  %r4708 = call i64 @rt_vec_drop_elem(i64 %r4684,i64 %r4707)
  store i64 %r4708, ptr %t4709
  store i64 1, ptr %t4710
  %r4711 = load i64, ptr %t4653
  %r4712 = load i64, ptr %t4710
  %r4713 = call i64 @rt_wadd(i64 %r4711, i64 %r4712, i64 7)
  store i64 %r4713, ptr %t4714
  %r4715 = load i64, ptr %t4714
  store i64 %r4715, ptr %t4653
  br label %L4668
L4670:
  %r4716 = load i64, ptr %t4607
  store i64 %r4716, ptr %t4717
  %r4718 = load i64, ptr %t4717
  %r4719 = call i64 @rt_v_slot(i64 %r4718)
  store i64 %r4719, ptr %t4720
  %r4721 = load i64, ptr %t4720
  store i64 %r4721, ptr %t4722
  %r4723 = load i64, ptr %t4722
  store i64 %r4723, ptr %t4724
  %r4725 = load i64, ptr %t4724
  store i64 2, ptr %t4726
  %r4727 = load i64, ptr %t4726
  %r4728 = call i64 @rt_at(i64 %r4725,i64 %r4727)
  store i64 %r4728, ptr %t4729
  %r4730 = load i64, ptr %t4729
  %r4731 = call i64 @rt_peek(i64 %r4730)
  store i64 %r4731, ptr %t4732
  %r4733 = load i64, ptr %t4732
  %r4734 = load i64, ptr %t4732
  call void @free(i64 %r4734)
  %r4735 = load i64, ptr %t4722
  store i64 %r4735, ptr %t4736
  %r4737 = load i64, ptr %t4736
  store i64 2, ptr %t4738
  %r4739 = load i64, ptr %t4738
  %r4740 = call i64 @rt_at(i64 %r4737,i64 %r4739)
  store i64 %r4740, ptr %t4741
  %r4742 = load i64, ptr %t4741
  store i64 0, ptr %t4743
  %r4744 = load i64, ptr %t4743
  %r4745 = call i64 @rt_poke(i64 %r4742,i64 %r4744)
  store i64 %r4745, ptr %t4746
  %r4747 = load i64, ptr %t4722
  store i64 %r4747, ptr %t4748
  %r4749 = load i64, ptr %t4748
  store i64 1, ptr %t4750
  %r4751 = load i64, ptr %t4750
  %r4752 = call i64 @rt_at(i64 %r4749,i64 %r4751)
  store i64 %r4752, ptr %t4753
  %r4754 = load i64, ptr %t4753
  store i64 -1, ptr %t4755
  %r4756 = load i64, ptr %t4755
  %r4757 = call i64 @rt_poke(i64 %r4754,i64 %r4756)
  store i64 %r4757, ptr %t4758
  %r4759 = load i64, ptr %t4722
  store i64 %r4759, ptr %t4760
  %r4761 = load i64, ptr %t4760
  store i64 8, ptr %t4762
  %r4763 = load i64, ptr %t4762
  %r4764 = call i64 @rt_st(i64 %r4763)
  store i64 %r4764, ptr %t4765
  store i64 1, ptr %t4766
  %r4767 = load i64, ptr %t4765
  %r4768 = load i64, ptr %t4766
  %r4769 = call i64 @rt_wsub(i64 %r4767, i64 %r4768, i64 7)
  store i64 %r4769, ptr %t4770
  %r4771 = load i64, ptr %t4770
  %r4772 = call i64 @rt_poke(i64 %r4761,i64 %r4771)
  store i64 %r4772, ptr %t4773
  store i64 8, ptr %t4774
  %r4775 = load i64, ptr %t4774
  %r4776 = load i64, ptr %t4607
  store i64 %r4776, ptr %t4777
  store i64 1, ptr %t4778
  %r4779 = load i64, ptr %t4777
  %r4780 = load i64, ptr %t4778
  %r4781 = call i64 @rt_wadd(i64 %r4779, i64 %r4780, i64 7)
  store i64 %r4781, ptr %t4782
  %r4783 = load i64, ptr %t4782
  %r4784 = call i64 @rt_set_st(i64 %r4775,i64 %r4783)
  store i64 %r4784, ptr %t4785
  store i64 9, ptr %t4786
  %r4787 = load i64, ptr %t4786
  store i64 9, ptr %t4788
  %r4789 = load i64, ptr %t4788
  %r4790 = call i64 @rt_st(i64 %r4789)
  store i64 %r4790, ptr %t4791
  store i64 1, ptr %t4792
  %r4793 = load i64, ptr %t4791
  %r4794 = load i64, ptr %t4792
  %r4795 = call i64 @rt_wsub(i64 %r4793, i64 %r4794, i64 7)
  store i64 %r4795, ptr %t4796
  %r4797 = load i64, ptr %t4796
  %r4798 = call i64 @rt_set_st(i64 %r4787,i64 %r4797)
  store i64 %r4798, ptr %t4799
  store i64 0, ptr %t4800
  %r4801 = load i64, ptr %t4800
  ret i64 %r4801
}
define i64 @rt_vec_len(i64 %a124) {
entry:
  %t4802 = alloca i64
  %t4804 = alloca i64
  %t4807 = alloca i64
  %t4810 = alloca i64
  store i64 %a124, ptr %t4802
  %r4803 = load i64, ptr %t4802
  store i64 %r4803, ptr %t4804
  %r4805 = load i64, ptr %t4804
  %r4806 = call i64 @rt_vec_obj(i64 %r4805)
  store i64 %r4806, ptr %t4807
  %r4808 = load i64, ptr %t4807
  %r4809 = call i64 @rt_peek(i64 %r4808)
  store i64 %r4809, ptr %t4810
  %r4811 = load i64, ptr %t4810
  ret i64 %r4811
}
define i64 @rt_vec_room(i64 %a125,i64 %a126) {
entry:
  %t4812 = alloca i64
  %t4813 = alloca i64
  %t4815 = alloca i64
  %t4817 = alloca i64
  %t4819 = alloca i64
  %t4822 = alloca i64
  %t4825 = alloca i64
  %t4830 = alloca i64
  %t4838 = alloca i64
  %t4840 = alloca i64
  %t4843 = alloca i64
  %t4846 = alloca i64
  %t4849 = alloca i64
  %t4851 = alloca i64
  %t4854 = alloca i64
  %t4856 = alloca i64
  %t4858 = alloca i64
  %t4860 = alloca i64
  %t4861 = alloca i64
  %t4865 = alloca i64
  %t4870 = alloca i64
  %t4878 = alloca i64
  %t4873 = alloca i64
  %t4880 = alloca i64
  %t4882 = alloca i64
  %t4885 = alloca i64
  %t4888 = alloca i64
  %t4890 = alloca i64
  %t4893 = alloca i64
  %t4896 = alloca i64
  %t4899 = alloca i64
  %t4900 = alloca i64
  %t4904 = alloca i64
  %t4907 = alloca i64
  %t4910 = alloca i64
  %t4912 = alloca i64
  %t4914 = alloca i64
  %t4917 = alloca i64
  %t4920 = alloca i64
  %t4923 = alloca i64
  %t4833 = alloca i64
  store i64 %a125, ptr %t4812
  store i64 %a126, ptr %t4813
  %r4814 = load i64, ptr %t4813
  store i64 %r4814, ptr %t4815
  %r4816 = load i64, ptr %t4812
  store i64 %r4816, ptr %t4817
  %r4818 = load i64, ptr %t4817
  store i64 1, ptr %t4819
  %r4820 = load i64, ptr %t4819
  %r4821 = call i64 @rt_at(i64 %r4818,i64 %r4820)
  store i64 %r4821, ptr %t4822
  %r4823 = load i64, ptr %t4822
  %r4824 = call i64 @rt_peek(i64 %r4823)
  store i64 %r4824, ptr %t4825
  %r4826 = load i64, ptr %t4815
  %r4827 = load i64, ptr %t4825
  %r4828 = icmp sgt i64 %r4826, %r4827
  %r4829 = zext i1 %r4828 to i64
  store i64 %r4829, ptr %t4830
  %r4831 = load i64, ptr %t4830
  %r4832 = icmp ne i64 %r4831, 0
  store i64 zeroinitializer, ptr %t4833
  br i1 %r4832, label %L4834, label %L4836
L4834:
  %r4837 = load i64, ptr %t4812
  store i64 %r4837, ptr %t4838
  %r4839 = load i64, ptr %t4838
  store i64 1, ptr %t4840
  %r4841 = load i64, ptr %t4840
  %r4842 = call i64 @rt_at(i64 %r4839,i64 %r4841)
  store i64 %r4842, ptr %t4843
  %r4844 = load i64, ptr %t4843
  %r4845 = call i64 @rt_peek(i64 %r4844)
  store i64 %r4845, ptr %t4846
  %r4847 = load i64, ptr %t4846
  %r4848 = load i64, ptr %t4813
  store i64 %r4848, ptr %t4849
  %r4850 = load i64, ptr %t4849
  store i64 8, ptr %t4851
  %r4852 = load i64, ptr %t4851
  %r4853 = call i64 @rt_grown_cap(i64 %r4847,i64 %r4850,i64 %r4852)
  store i64 %r4853, ptr %t4854
  %r4855 = load i64, ptr %t4854
  store i64 %r4855, ptr %t4856
  %r4857 = load i64, ptr %t4856
  store i64 %r4857, ptr %t4858
  %r4859 = call i64 @rt_max_word()
  store i64 %r4859, ptr %t4860
  store i64 8, ptr %t4861
  %r4862 = load i64, ptr %t4860
  %r4863 = load i64, ptr %t4861
  %r4864 = call i64 @rt_wquotient(i64 %r4862, i64 %r4863, i64 7)
  store i64 %r4864, ptr %t4865
  %r4866 = load i64, ptr %t4858
  %r4867 = load i64, ptr %t4865
  %r4868 = icmp sgt i64 %r4866, %r4867
  %r4869 = zext i1 %r4868 to i64
  store i64 %r4869, ptr %t4870
  %r4871 = load i64, ptr %t4870
  %r4872 = icmp ne i64 %r4871, 0
  store i64 zeroinitializer, ptr %t4873
  br i1 %r4872, label %L4874, label %L4876
L4874:
  %r4877 = call i64 @rt_sv_fail()
  store i64 %r4877, ptr %t4878
  store i64 0, ptr %t4873
  br label %L4876
L4876:
  %r4879 = load i64, ptr %t4812
  store i64 %r4879, ptr %t4880
  %r4881 = load i64, ptr %t4880
  store i64 2, ptr %t4882
  %r4883 = load i64, ptr %t4882
  %r4884 = call i64 @rt_at(i64 %r4881,i64 %r4883)
  store i64 %r4884, ptr %t4885
  %r4886 = load i64, ptr %t4885
  %r4887 = load i64, ptr %t4812
  store i64 %r4887, ptr %t4888
  %r4889 = load i64, ptr %t4888
  store i64 2, ptr %t4890
  %r4891 = load i64, ptr %t4890
  %r4892 = call i64 @rt_at(i64 %r4889,i64 %r4891)
  store i64 %r4892, ptr %t4893
  %r4894 = load i64, ptr %t4893
  %r4895 = call i64 @rt_peek(i64 %r4894)
  store i64 %r4895, ptr %t4896
  %r4897 = load i64, ptr %t4896
  %r4898 = load i64, ptr %t4856
  store i64 %r4898, ptr %t4899
  store i64 8, ptr %t4900
  %r4901 = load i64, ptr %t4899
  %r4902 = load i64, ptr %t4900
  %r4903 = call i64 @rt_wmul(i64 %r4901, i64 %r4902, i64 7)
  store i64 %r4903, ptr %t4904
  %r4905 = load i64, ptr %t4904
  %r4906 = call i64 @rt_resize(i64 %r4897,i64 %r4905)
  store i64 %r4906, ptr %t4907
  %r4908 = load i64, ptr %t4907
  %r4909 = call i64 @rt_poke(i64 %r4886,i64 %r4908)
  store i64 %r4909, ptr %t4910
  %r4911 = load i64, ptr %t4812
  store i64 %r4911, ptr %t4912
  %r4913 = load i64, ptr %t4912
  store i64 1, ptr %t4914
  %r4915 = load i64, ptr %t4914
  %r4916 = call i64 @rt_at(i64 %r4913,i64 %r4915)
  store i64 %r4916, ptr %t4917
  %r4918 = load i64, ptr %t4917
  %r4919 = load i64, ptr %t4856
  store i64 %r4919, ptr %t4920
  %r4921 = load i64, ptr %t4920
  %r4922 = call i64 @rt_poke(i64 %r4918,i64 %r4921)
  store i64 %r4922, ptr %t4923
  store i64 0, ptr %t4833
  br label %L4836
L4836:
  %r4924 = load i64, ptr %t4833
  ret i64 %r4924
}
define i64 @rt_vec_push(i64 %a127,i64 %a128) {
entry:
  %t4925 = alloca i64
  %t4926 = alloca i64
  %t4928 = alloca i64
  %t4931 = alloca i64
  %t4933 = alloca i64
  %t4935 = alloca i64
  %t4938 = alloca i64
  %t4940 = alloca i64
  %t4942 = alloca i64
  %t4945 = alloca i64
  %t4946 = alloca i64
  %t4950 = alloca i64
  %t4953 = alloca i64
  %t4955 = alloca i64
  %t4957 = alloca i64
  %t4960 = alloca i64
  %t4963 = alloca i64
  %t4966 = alloca i64
  %t4969 = alloca i64
  %t4972 = alloca i64
  %t4975 = alloca i64
  %t4977 = alloca i64
  %t4980 = alloca i64
  %t4981 = alloca i64
  %t4985 = alloca i64
  %t4988 = alloca i64
  %t4989 = alloca i64
  store i64 %a127, ptr %t4925
  store i64 %a128, ptr %t4926
  %r4927 = load i64, ptr %t4925
  store i64 %r4927, ptr %t4928
  %r4929 = load i64, ptr %t4928
  %r4930 = call i64 @rt_vec_obj(i64 %r4929)
  store i64 %r4930, ptr %t4931
  %r4932 = load i64, ptr %t4931
  store i64 %r4932, ptr %t4933
  %r4934 = load i64, ptr %t4933
  store i64 %r4934, ptr %t4935
  %r4936 = load i64, ptr %t4935
  %r4937 = call i64 @rt_peek(i64 %r4936)
  store i64 %r4937, ptr %t4938
  %r4939 = load i64, ptr %t4938
  store i64 %r4939, ptr %t4940
  %r4941 = load i64, ptr %t4933
  store i64 %r4941, ptr %t4942
  %r4943 = load i64, ptr %t4942
  %r4944 = load i64, ptr %t4940
  store i64 %r4944, ptr %t4945
  store i64 1, ptr %t4946
  %r4947 = load i64, ptr %t4945
  %r4948 = load i64, ptr %t4946
  %r4949 = call i64 @rt_wadd(i64 %r4947, i64 %r4948, i64 7)
  store i64 %r4949, ptr %t4950
  %r4951 = load i64, ptr %t4950
  %r4952 = call i64 @rt_vec_room(i64 %r4943,i64 %r4951)
  store i64 %r4952, ptr %t4953
  %r4954 = load i64, ptr %t4933
  store i64 %r4954, ptr %t4955
  %r4956 = load i64, ptr %t4955
  store i64 2, ptr %t4957
  %r4958 = load i64, ptr %t4957
  %r4959 = call i64 @rt_at(i64 %r4956,i64 %r4958)
  store i64 %r4959, ptr %t4960
  %r4961 = load i64, ptr %t4960
  %r4962 = call i64 @rt_peek(i64 %r4961)
  store i64 %r4962, ptr %t4963
  %r4964 = load i64, ptr %t4963
  %r4965 = load i64, ptr %t4940
  store i64 %r4965, ptr %t4966
  %r4967 = load i64, ptr %t4966
  %r4968 = call i64 @rt_at(i64 %r4964,i64 %r4967)
  store i64 %r4968, ptr %t4969
  %r4970 = load i64, ptr %t4969
  %r4971 = load i64, ptr %t4926
  store i64 %r4971, ptr %t4972
  %r4973 = load i64, ptr %t4972
  %r4974 = call i64 @rt_poke(i64 %r4970,i64 %r4973)
  store i64 %r4974, ptr %t4975
  %r4976 = load i64, ptr %t4933
  store i64 %r4976, ptr %t4977
  %r4978 = load i64, ptr %t4977
  %r4979 = load i64, ptr %t4940
  store i64 %r4979, ptr %t4980
  store i64 1, ptr %t4981
  %r4982 = load i64, ptr %t4980
  %r4983 = load i64, ptr %t4981
  %r4984 = call i64 @rt_wadd(i64 %r4982, i64 %r4983, i64 7)
  store i64 %r4984, ptr %t4985
  %r4986 = load i64, ptr %t4985
  %r4987 = call i64 @rt_poke(i64 %r4978,i64 %r4986)
  store i64 %r4987, ptr %t4988
  store i64 0, ptr %t4989
  %r4990 = load i64, ptr %t4989
  ret i64 %r4990
}
define i64 @rt_vec_get(i64 %a129,i64 %a130) {
entry:
  %t4991 = alloca i64
  %t4992 = alloca i64
  %t4994 = alloca i64
  %t4997 = alloca i64
  %t4999 = alloca i64
  %t5001 = alloca i64
  %t5004 = alloca i64
  %t5009 = alloca i64
  %t5012 = alloca i64
  store i64 %a129, ptr %t4991
  store i64 %a130, ptr %t4992
  %r4993 = load i64, ptr %t4991
  store i64 %r4993, ptr %t4994
  %r4995 = load i64, ptr %t4994
  %r4996 = call i64 @rt_vec_obj(i64 %r4995)
  store i64 %r4996, ptr %t4997
  %r4998 = load i64, ptr %t4997
  store i64 %r4998, ptr %t4999
  %r5000 = load i64, ptr %t4999
  store i64 %r5000, ptr %t5001
  %r5002 = load i64, ptr %t5001
  %r5003 = load i64, ptr %t4992
  store i64 %r5003, ptr %t5004
  %r5005 = load i64, ptr %t5004
  %r5006 = load i64, ptr %t5001
  %r5007 = load i64, ptr %t5004
  %r5008 = call i64 @tr_vec_place(i64 %r5006, i64 %r5007)
  store i64 %r5008, ptr %t5009
  %r5010 = load i64, ptr %t5009
  %r5011 = call i64 @rt_peek(i64 %r5010)
  store i64 %r5011, ptr %t5012
  %r5013 = load i64, ptr %t5012
  ret i64 %r5013
}
define i64 @rt_vec_set(i64 %a131,i64 %a132,i64 %a133) {
entry:
  %t5014 = alloca i64
  %t5015 = alloca i64
  %t5016 = alloca i64
  %t5018 = alloca i64
  %t5021 = alloca i64
  %t5023 = alloca i64
  %t5025 = alloca i64
  %t5028 = alloca i64
  %t5033 = alloca i64
  %t5036 = alloca i64
  %t5039 = alloca i64
  %t5040 = alloca i64
  store i64 %a131, ptr %t5014
  store i64 %a132, ptr %t5015
  store i64 %a133, ptr %t5016
  %r5017 = load i64, ptr %t5014
  store i64 %r5017, ptr %t5018
  %r5019 = load i64, ptr %t5018
  %r5020 = call i64 @rt_vec_obj(i64 %r5019)
  store i64 %r5020, ptr %t5021
  %r5022 = load i64, ptr %t5021
  store i64 %r5022, ptr %t5023
  %r5024 = load i64, ptr %t5023
  store i64 %r5024, ptr %t5025
  %r5026 = load i64, ptr %t5025
  %r5027 = load i64, ptr %t5015
  store i64 %r5027, ptr %t5028
  %r5029 = load i64, ptr %t5028
  %r5030 = load i64, ptr %t5025
  %r5031 = load i64, ptr %t5028
  %r5032 = call i64 @tr_vec_place(i64 %r5030, i64 %r5031)
  store i64 %r5032, ptr %t5033
  %r5034 = load i64, ptr %t5033
  %r5035 = load i64, ptr %t5016
  store i64 %r5035, ptr %t5036
  %r5037 = load i64, ptr %t5036
  %r5038 = call i64 @rt_poke(i64 %r5034,i64 %r5037)
  store i64 %r5038, ptr %t5039
  store i64 0, ptr %t5040
  %r5041 = load i64, ptr %t5040
  ret i64 %r5041
}
define i64 @rt_vec_pushk(i64 %a134,i64 %a135,i64 %a136) {
entry:
  %t5042 = alloca i64
  %t5043 = alloca i64
  %t5044 = alloca i64
  %t5046 = alloca i64
  %t5049 = alloca i64
  %t5051 = alloca i64
  %t5054 = alloca i64
  %t5057 = alloca i64
  %t5060 = alloca i64
  %t5062 = alloca i64
  %t5065 = alloca i64
  %t5068 = alloca i64
  store i64 %a134, ptr %t5042
  store i64 %a135, ptr %t5043
  store i64 %a136, ptr %t5044
  %r5045 = load i64, ptr %t5042
  store i64 %r5045, ptr %t5046
  %r5047 = load i64, ptr %t5046
  %r5048 = call i64 @rt_vec_obj(i64 %r5047)
  store i64 %r5048, ptr %t5049
  %r5050 = load i64, ptr %t5049
  store i64 3, ptr %t5051
  %r5052 = load i64, ptr %t5051
  %r5053 = call i64 @rt_at(i64 %r5050,i64 %r5052)
  store i64 %r5053, ptr %t5054
  %r5055 = load i64, ptr %t5054
  %r5056 = load i64, ptr %t5044
  store i64 %r5056, ptr %t5057
  %r5058 = load i64, ptr %t5057
  %r5059 = call i64 @rt_poke(i64 %r5055,i64 %r5058)
  store i64 %r5059, ptr %t5060
  %r5061 = load i64, ptr %t5042
  store i64 %r5061, ptr %t5062
  %r5063 = load i64, ptr %t5062
  %r5064 = load i64, ptr %t5043
  store i64 %r5064, ptr %t5065
  %r5066 = load i64, ptr %t5065
  %r5067 = call i64 @rt_vec_push(i64 %r5063,i64 %r5066)
  store i64 %r5067, ptr %t5068
  %r5069 = load i64, ptr %t5068
  ret i64 %r5069
}
define i64 @rt_vec_set_own(i64 %a137,i64 %a138,i64 %a139,i64 %a140) {
entry:
  %t5070 = alloca i64
  %t5071 = alloca i64
  %t5072 = alloca i64
  %t5073 = alloca i64
  %t5075 = alloca i64
  %t5078 = alloca i64
  %t5080 = alloca i64
  %t5082 = alloca i64
  %t5085 = alloca i64
  %t5090 = alloca i64
  %t5092 = alloca i64
  %t5094 = alloca i64
  %t5096 = alloca i64
  %t5099 = alloca i64
  %t5102 = alloca i64
  %t5105 = alloca i64
  %t5107 = alloca i64
  %t5110 = alloca i64
  %t5118 = alloca i64
  %t5121 = alloca i64
  %t5124 = alloca i64
  %t5126 = alloca i64
  %t5129 = alloca i64
  %t5132 = alloca i64
  %t5135 = alloca i64
  %t5113 = alloca i64
  %t5136 = alloca i64
  store i64 %a137, ptr %t5070
  store i64 %a138, ptr %t5071
  store i64 %a139, ptr %t5072
  store i64 %a140, ptr %t5073
  %r5074 = load i64, ptr %t5070
  store i64 %r5074, ptr %t5075
  %r5076 = load i64, ptr %t5075
  %r5077 = call i64 @rt_vec_obj(i64 %r5076)
  store i64 %r5077, ptr %t5078
  %r5079 = load i64, ptr %t5078
  store i64 %r5079, ptr %t5080
  %r5081 = load i64, ptr %t5080
  store i64 %r5081, ptr %t5082
  %r5083 = load i64, ptr %t5082
  %r5084 = load i64, ptr %t5071
  store i64 %r5084, ptr %t5085
  %r5086 = load i64, ptr %t5085
  %r5087 = load i64, ptr %t5082
  %r5088 = load i64, ptr %t5085
  %r5089 = call i64 @tr_vec_place(i64 %r5087, i64 %r5088)
  store i64 %r5089, ptr %t5090
  %r5091 = load i64, ptr %t5090
  store i64 %r5091, ptr %t5092
  %r5093 = load i64, ptr %t5080
  store i64 %r5093, ptr %t5094
  %r5095 = load i64, ptr %t5094
  store i64 3, ptr %t5096
  %r5097 = load i64, ptr %t5096
  %r5098 = call i64 @rt_at(i64 %r5095,i64 %r5097)
  store i64 %r5098, ptr %t5099
  %r5100 = load i64, ptr %t5099
  %r5101 = load i64, ptr %t5073
  store i64 %r5101, ptr %t5102
  %r5103 = load i64, ptr %t5102
  %r5104 = call i64 @rt_poke(i64 %r5100,i64 %r5103)
  store i64 %r5104, ptr %t5105
  %r5106 = load i64, ptr %t5073
  store i64 %r5106, ptr %t5107
  %r5108 = load i64, ptr %t5107
  %r5109 = call i64 @rt_plain(i64 %r5108)
  store i64 %r5109, ptr %t5110
  %r5111 = load i64, ptr %t5110
  %r5112 = icmp ne i64 %r5111, 0
  store i64 zeroinitializer, ptr %t5113
  br i1 %r5112, label %L5114, label %L5115
L5114:
  %r5117 = load i64, ptr %t5092
  store i64 %r5117, ptr %t5118
  %r5119 = load i64, ptr %t5118
  %r5120 = load i64, ptr %t5072
  store i64 %r5120, ptr %t5121
  %r5122 = load i64, ptr %t5121
  %r5123 = call i64 @rt_poke(i64 %r5119,i64 %r5122)
  store i64 %r5123, ptr %t5124
  store i64 0, ptr %t5113
  br label %L5116
L5115:
  %r5125 = load i64, ptr %t5092
  store i64 %r5125, ptr %t5126
  %r5127 = load i64, ptr %t5126
  %r5128 = load i64, ptr %t5072
  store i64 %r5128, ptr %t5129
  %r5130 = load i64, ptr %t5129
  %r5131 = load i64, ptr %t5073
  store i64 %r5131, ptr %t5132
  %r5133 = load i64, ptr %t5132
  %r5134 = call i64 @rt_vec_replace(i64 %r5127,i64 %r5130,i64 %r5133)
  store i64 %r5134, ptr %t5135
  store i64 0, ptr %t5113
  br label %L5116
L5116:
  store i64 0, ptr %t5136
  %r5137 = load i64, ptr %t5136
  ret i64 %r5137
}
define i64 @rt_vec_replace(i64 %a141,i64 %a142,i64 %a143) {
entry:
  %t5138 = alloca i64
  %t5139 = alloca i64
  %t5140 = alloca i64
  %t5142 = alloca i64
  %t5145 = alloca i64
  %t5147 = alloca i64
  %t5149 = alloca i64
  %t5152 = alloca i64
  %t5155 = alloca i64
  %t5157 = alloca i64
  %t5160 = alloca i64
  %t5163 = alloca i64
  store i64 %a141, ptr %t5138
  store i64 %a142, ptr %t5139
  store i64 %a143, ptr %t5140
  %r5141 = load i64, ptr %t5138
  store i64 %r5141, ptr %t5142
  %r5143 = load i64, ptr %t5142
  %r5144 = call i64 @rt_peek(i64 %r5143)
  store i64 %r5144, ptr %t5145
  %r5146 = load i64, ptr %t5145
  store i64 %r5146, ptr %t5147
  %r5148 = load i64, ptr %t5138
  store i64 %r5148, ptr %t5149
  %r5150 = load i64, ptr %t5149
  %r5151 = load i64, ptr %t5139
  store i64 %r5151, ptr %t5152
  %r5153 = load i64, ptr %t5152
  %r5154 = call i64 @rt_poke(i64 %r5150,i64 %r5153)
  store i64 %r5154, ptr %t5155
  %r5156 = load i64, ptr %t5140
  store i64 %r5156, ptr %t5157
  %r5158 = load i64, ptr %t5157
  %r5159 = load i64, ptr %t5147
  store i64 %r5159, ptr %t5160
  %r5161 = load i64, ptr %t5160
  %r5162 = call i64 @rt_vec_drop_elem(i64 %r5158,i64 %r5161)
  store i64 %r5162, ptr %t5163
  ret i64 0
}
define i64 @rt_vec_repeat(i64 %a144,i64 %a145,i64 %a146,i64 %a147) {
entry:
  %t5164 = alloca i64
  %t5165 = alloca i64
  %t5166 = alloca i64
  %t5167 = alloca i64
  %t5169 = alloca i64
  %t5170 = alloca i64
  %t5175 = alloca i64
  %t5183 = alloca i64
  %t5186 = alloca i64
  %t5189 = alloca i64
  %t5190 = alloca i64
  %t5178 = alloca i64
  %t5194 = alloca i64
  %t5197 = alloca i64
  %t5205 = alloca i64
  %t5208 = alloca i64
  %t5210 = alloca i64
  %t5212 = alloca i64
  %t5215 = alloca i64
  %t5217 = alloca i64
  %t5219 = alloca i64
  %t5221 = alloca i64
  %t5222 = alloca i64
  %t5226 = alloca i64
  %t5228 = alloca i64
  %t5232 = alloca i64
  %t5237 = alloca i64
  %t5245 = alloca i64
  %t5240 = alloca i64
  %t5247 = alloca i64
  %t5249 = alloca i64
  %t5253 = alloca i64
  %t5255 = alloca i64
  %t5257 = alloca i64
  %t5260 = alloca i64
  %t5263 = alloca i64
  %t5265 = alloca i64
  %t5267 = alloca i64
  %t5270 = alloca i64
  %t5273 = alloca i64
  %t5276 = alloca i64
  %t5278 = alloca i64
  %t5280 = alloca i64
  %t5283 = alloca i64
  %t5286 = alloca i64
  %t5289 = alloca i64
  %t5292 = alloca i64
  %t5294 = alloca i64
  %t5296 = alloca i64
  %t5299 = alloca i64
  %t5302 = alloca i64
  %t5303 = alloca i64
  %t5305 = alloca i64
  %t5310 = alloca i64
  %t5312 = alloca i64
  %t5317 = alloca i64
  %t5321 = alloca i64
  %t5323 = alloca i64
  %t5325 = alloca i64
  %t5327 = alloca i64
  %t5329 = alloca i64
  %t5333 = alloca i64
  %t5338 = alloca i64
  %t5346 = alloca i64
  %t5348 = alloca i64
  %t5352 = alloca i64
  %t5341 = alloca i64
  %t5355 = alloca i64
  %t5358 = alloca i64
  %t5361 = alloca i64
  %t5364 = alloca i64
  %t5367 = alloca i64
  %t5368 = alloca i64
  %t5372 = alloca i64
  %t5378 = alloca i64
  %t5380 = alloca i64
  %t5384 = alloca i64
  %t5387 = alloca i64
  %t5390 = alloca i64
  %t5393 = alloca i64
  %t5394 = alloca i64
  %t5200 = alloca i64
  %t5398 = alloca i64
  %t5401 = alloca i64
  %t5404 = alloca i64
  %t5407 = alloca i64
  %t5408 = alloca i64
  %t5410 = alloca i64
  %t5415 = alloca i64
  %t5417 = alloca i64
  %t5422 = alloca i64
  %t5426 = alloca i64
  %t5429 = alloca i64
  %t5432 = alloca i64
  %t5435 = alloca i64
  %t5438 = alloca i64
  %t5439 = alloca i64
  %t5443 = alloca i64
  %t5445 = alloca i64
  store i64 %a144, ptr %t5164
  store i64 %a145, ptr %t5165
  store i64 %a146, ptr %t5166
  store i64 %a147, ptr %t5167
  %r5168 = load i64, ptr %t5167
  store i64 %r5168, ptr %t5169
  store i64 0, ptr %t5170
  %r5171 = load i64, ptr %t5169
  %r5172 = load i64, ptr %t5170
  %r5173 = icmp sle i64 %r5171, %r5172
  %r5174 = zext i1 %r5173 to i64
  store i64 %r5174, ptr %t5175
  %r5176 = load i64, ptr %t5175
  %r5177 = icmp ne i64 %r5176, 0
  store i64 zeroinitializer, ptr %t5178
  br i1 %r5177, label %L5179, label %L5181
L5179:
  %r5182 = load i64, ptr %t5166
  store i64 %r5182, ptr %t5183
  %r5184 = load i64, ptr %t5183
  %r5185 = load i64, ptr %t5165
  store i64 %r5185, ptr %t5186
  %r5187 = load i64, ptr %t5186
  %r5188 = call i64 @rt_vec_drop_elem(i64 %r5184,i64 %r5187)
  store i64 %r5188, ptr %t5189
  store i64 0, ptr %t5190
  %r5191 = load i64, ptr %t5190
  ret i64 %r5191
L5192:
  store i64 0, ptr %t5178
  br label %L5181
L5181:
  %r5193 = load i64, ptr %t5166
  store i64 %r5193, ptr %t5194
  %r5195 = load i64, ptr %t5194
  %r5196 = call i64 @rt_plain(i64 %r5195)
  store i64 %r5196, ptr %t5197
  %r5198 = load i64, ptr %t5197
  %r5199 = icmp ne i64 %r5198, 0
  store i64 zeroinitializer, ptr %t5200
  br i1 %r5199, label %L5201, label %L5203
L5201:
  %r5204 = load i64, ptr %t5164
  store i64 %r5204, ptr %t5205
  %r5206 = load i64, ptr %t5205
  %r5207 = call i64 @rt_vec_obj(i64 %r5206)
  store i64 %r5207, ptr %t5208
  %r5209 = load i64, ptr %t5208
  store i64 %r5209, ptr %t5210
  %r5211 = load i64, ptr %t5210
  store i64 %r5211, ptr %t5212
  %r5213 = load i64, ptr %t5212
  %r5214 = call i64 @rt_peek(i64 %r5213)
  store i64 %r5214, ptr %t5215
  %r5216 = load i64, ptr %t5215
  store i64 %r5216, ptr %t5217
  %r5218 = load i64, ptr %t5167
  store i64 %r5218, ptr %t5219
  %r5220 = call i64 @rt_max_word()
  store i64 %r5220, ptr %t5221
  store i64 8, ptr %t5222
  %r5223 = load i64, ptr %t5221
  %r5224 = load i64, ptr %t5222
  %r5225 = call i64 @rt_wquotient(i64 %r5223, i64 %r5224, i64 7)
  store i64 %r5225, ptr %t5226
  %r5227 = load i64, ptr %t5217
  store i64 %r5227, ptr %t5228
  %r5229 = load i64, ptr %t5226
  %r5230 = load i64, ptr %t5228
  %r5231 = call i64 @rt_wsub(i64 %r5229, i64 %r5230, i64 7)
  store i64 %r5231, ptr %t5232
  %r5233 = load i64, ptr %t5219
  %r5234 = load i64, ptr %t5232
  %r5235 = icmp sgt i64 %r5233, %r5234
  %r5236 = zext i1 %r5235 to i64
  store i64 %r5236, ptr %t5237
  %r5238 = load i64, ptr %t5237
  %r5239 = icmp ne i64 %r5238, 0
  store i64 zeroinitializer, ptr %t5240
  br i1 %r5239, label %L5241, label %L5243
L5241:
  %r5244 = call i64 @rt_sv_fail()
  store i64 %r5244, ptr %t5245
  store i64 0, ptr %t5240
  br label %L5243
L5243:
  %r5246 = load i64, ptr %t5217
  store i64 %r5246, ptr %t5247
  %r5248 = load i64, ptr %t5167
  store i64 %r5248, ptr %t5249
  %r5250 = load i64, ptr %t5247
  %r5251 = load i64, ptr %t5249
  %r5252 = call i64 @rt_wadd(i64 %r5250, i64 %r5251, i64 7)
  store i64 %r5252, ptr %t5253
  %r5254 = load i64, ptr %t5253
  store i64 %r5254, ptr %t5255
  %r5256 = load i64, ptr %t5210
  store i64 %r5256, ptr %t5257
  %r5258 = load i64, ptr %t5257
  %r5259 = load i64, ptr %t5255
  store i64 %r5259, ptr %t5260
  %r5261 = load i64, ptr %t5260
  %r5262 = call i64 @rt_vec_room(i64 %r5258,i64 %r5261)
  store i64 %r5262, ptr %t5263
  %r5264 = load i64, ptr %t5210
  store i64 %r5264, ptr %t5265
  %r5266 = load i64, ptr %t5265
  store i64 3, ptr %t5267
  %r5268 = load i64, ptr %t5267
  %r5269 = call i64 @rt_at(i64 %r5266,i64 %r5268)
  store i64 %r5269, ptr %t5270
  %r5271 = load i64, ptr %t5270
  %r5272 = load i64, ptr %t5166
  store i64 %r5272, ptr %t5273
  %r5274 = load i64, ptr %t5273
  %r5275 = call i64 @rt_poke(i64 %r5271,i64 %r5274)
  store i64 %r5275, ptr %t5276
  %r5277 = load i64, ptr %t5210
  store i64 %r5277, ptr %t5278
  %r5279 = load i64, ptr %t5278
  store i64 2, ptr %t5280
  %r5281 = load i64, ptr %t5280
  %r5282 = call i64 @rt_at(i64 %r5279,i64 %r5281)
  store i64 %r5282, ptr %t5283
  %r5284 = load i64, ptr %t5283
  %r5285 = call i64 @rt_peek(i64 %r5284)
  store i64 %r5285, ptr %t5286
  %r5287 = load i64, ptr %t5286
  %r5288 = load i64, ptr %t5217
  store i64 %r5288, ptr %t5289
  %r5290 = load i64, ptr %t5289
  %r5291 = call i64 @rt_at(i64 %r5287,i64 %r5290)
  store i64 %r5291, ptr %t5292
  %r5293 = load i64, ptr %t5292
  store i64 %r5293, ptr %t5294
  %r5295 = load i64, ptr %t5294
  store i64 %r5295, ptr %t5296
  %r5297 = load i64, ptr %t5296
  %r5298 = load i64, ptr %t5165
  store i64 %r5298, ptr %t5299
  %r5300 = load i64, ptr %t5299
  %r5301 = call i64 @rt_poke(i64 %r5297,i64 %r5300)
  store i64 %r5301, ptr %t5302
  store i64 1, ptr %t5303
  %r5304 = load i64, ptr %t5303
  store i64 %r5304, ptr %t5305
  br label %L5306
L5306:
  %r5309 = load i64, ptr %t5305
  store i64 %r5309, ptr %t5310
  %r5311 = load i64, ptr %t5167
  store i64 %r5311, ptr %t5312
  %r5313 = load i64, ptr %t5310
  %r5314 = load i64, ptr %t5312
  %r5315 = icmp slt i64 %r5313, %r5314
  %r5316 = zext i1 %r5315 to i64
  store i64 %r5316, ptr %t5317
  %r5318 = load i64, ptr %t5317
  %r5319 = icmp ne i64 %r5318, 0
  br i1 %r5319, label %L5307, label %L5308
L5307:
  %r5320 = load i64, ptr %t5305
  store i64 %r5320, ptr %t5321
  %r5322 = load i64, ptr %t5321
  store i64 %r5322, ptr %t5323
  %r5324 = load i64, ptr %t5323
  store i64 %r5324, ptr %t5325
  %r5326 = load i64, ptr %t5167
  store i64 %r5326, ptr %t5327
  %r5328 = load i64, ptr %t5305
  store i64 %r5328, ptr %t5329
  %r5330 = load i64, ptr %t5327
  %r5331 = load i64, ptr %t5329
  %r5332 = call i64 @rt_wsub(i64 %r5330, i64 %r5331, i64 7)
  store i64 %r5332, ptr %t5333
  %r5334 = load i64, ptr %t5325
  %r5335 = load i64, ptr %t5333
  %r5336 = icmp sgt i64 %r5334, %r5335
  %r5337 = zext i1 %r5336 to i64
  store i64 %r5337, ptr %t5338
  %r5339 = load i64, ptr %t5338
  %r5340 = icmp ne i64 %r5339, 0
  store i64 zeroinitializer, ptr %t5341
  br i1 %r5340, label %L5342, label %L5344
L5342:
  %r5345 = load i64, ptr %t5167
  store i64 %r5345, ptr %t5346
  %r5347 = load i64, ptr %t5305
  store i64 %r5347, ptr %t5348
  %r5349 = load i64, ptr %t5346
  %r5350 = load i64, ptr %t5348
  %r5351 = call i64 @rt_wsub(i64 %r5349, i64 %r5350, i64 7)
  store i64 %r5351, ptr %t5352
  %r5353 = load i64, ptr %t5352
  store i64 %r5353, ptr %t5323
  store i64 0, ptr %t5341
  br label %L5344
L5344:
  %r5354 = load i64, ptr %t5294
  store i64 %r5354, ptr %t5355
  %r5356 = load i64, ptr %t5355
  %r5357 = load i64, ptr %t5305
  store i64 %r5357, ptr %t5358
  %r5359 = load i64, ptr %t5358
  %r5360 = call i64 @rt_at(i64 %r5356,i64 %r5359)
  store i64 %r5360, ptr %t5361
  %r5362 = load i64, ptr %t5361
  %r5363 = load i64, ptr %t5294
  store i64 %r5363, ptr %t5364
  %r5365 = load i64, ptr %t5364
  %r5366 = load i64, ptr %t5323
  store i64 %r5366, ptr %t5367
  store i64 8, ptr %t5368
  %r5369 = load i64, ptr %t5367
  %r5370 = load i64, ptr %t5368
  %r5371 = call i64 @rt_wmul(i64 %r5369, i64 %r5370, i64 7)
  store i64 %r5371, ptr %t5372
  %r5373 = load i64, ptr %t5372
  %r5374 = load i64, ptr %t5361
  %r5375 = load i64, ptr %t5364
  %r5376 = load i64, ptr %t5372
  %r5377 = call i64 @memcpy(i64 %r5374, i64 %r5375, i64 %r5376)
  store i64 %r5377, ptr %t5378
  %r5379 = load i64, ptr %t5323
  store i64 %r5379, ptr %t5380
  %r5381 = load i64, ptr %t5305
  %r5382 = load i64, ptr %t5380
  %r5383 = call i64 @rt_wadd(i64 %r5381, i64 %r5382, i64 7)
  store i64 %r5383, ptr %t5384
  %r5385 = load i64, ptr %t5384
  store i64 %r5385, ptr %t5305
  br label %L5306
L5308:
  %r5386 = load i64, ptr %t5210
  store i64 %r5386, ptr %t5387
  %r5388 = load i64, ptr %t5387
  %r5389 = load i64, ptr %t5255
  store i64 %r5389, ptr %t5390
  %r5391 = load i64, ptr %t5390
  %r5392 = call i64 @rt_poke(i64 %r5388,i64 %r5391)
  store i64 %r5392, ptr %t5393
  store i64 0, ptr %t5394
  %r5395 = load i64, ptr %t5394
  ret i64 %r5395
L5396:
  store i64 0, ptr %t5200
  br label %L5203
L5203:
  %r5397 = load i64, ptr %t5164
  store i64 %r5397, ptr %t5398
  %r5399 = load i64, ptr %t5398
  %r5400 = load i64, ptr %t5165
  store i64 %r5400, ptr %t5401
  %r5402 = load i64, ptr %t5401
  %r5403 = load i64, ptr %t5166
  store i64 %r5403, ptr %t5404
  %r5405 = load i64, ptr %t5404
  %r5406 = call i64 @rt_vec_pushk(i64 %r5399,i64 %r5402,i64 %r5405)
  store i64 %r5406, ptr %t5407
  store i64 1, ptr %t5408
  %r5409 = load i64, ptr %t5408
  store i64 %r5409, ptr %t5410
  br label %L5411
L5411:
  %r5414 = load i64, ptr %t5410
  store i64 %r5414, ptr %t5415
  %r5416 = load i64, ptr %t5167
  store i64 %r5416, ptr %t5417
  %r5418 = load i64, ptr %t5415
  %r5419 = load i64, ptr %t5417
  %r5420 = icmp slt i64 %r5418, %r5419
  %r5421 = zext i1 %r5420 to i64
  store i64 %r5421, ptr %t5422
  %r5423 = load i64, ptr %t5422
  %r5424 = icmp ne i64 %r5423, 0
  br i1 %r5424, label %L5412, label %L5413
L5412:
  %r5425 = load i64, ptr %t5164
  store i64 %r5425, ptr %t5426
  %r5427 = load i64, ptr %t5426
  %r5428 = load i64, ptr %t5166
  store i64 %r5428, ptr %t5429
  %r5430 = load i64, ptr %t5429
  %r5431 = load i64, ptr %t5165
  store i64 %r5431, ptr %t5432
  %r5433 = load i64, ptr %t5432
  %r5434 = call i64 @rt_vec_copy_elem(i64 %r5430,i64 %r5433)
  store i64 %r5434, ptr %t5435
  %r5436 = load i64, ptr %t5435
  %r5437 = call i64 @rt_vec_push(i64 %r5427,i64 %r5436)
  store i64 %r5437, ptr %t5438
  store i64 1, ptr %t5439
  %r5440 = load i64, ptr %t5410
  %r5441 = load i64, ptr %t5439
  %r5442 = call i64 @rt_wadd(i64 %r5440, i64 %r5441, i64 7)
  store i64 %r5442, ptr %t5443
  %r5444 = load i64, ptr %t5443
  store i64 %r5444, ptr %t5410
  br label %L5411
L5413:
  store i64 0, ptr %t5445
  %r5446 = load i64, ptr %t5445
  ret i64 %r5446
}
define i64 @rt_vec_equal(i64 %a148,i64 %a149) {
entry:
  %t5447 = alloca i64
  %t5448 = alloca i64
  %t5450 = alloca i64
  %t5453 = alloca i64
  %t5455 = alloca i64
  %t5457 = alloca i64
  %t5460 = alloca i64
  %t5462 = alloca i64
  %t5464 = alloca i64
  %t5467 = alloca i64
  %t5469 = alloca i64
  %t5471 = alloca i64
  %t5473 = alloca i64
  %t5476 = alloca i64
  %t5481 = alloca i64
  %t5488 = alloca i64
  %t5484 = alloca i64
  %t5492 = alloca i64
  %t5493 = alloca i64
  %t5498 = alloca i64
  %t5505 = alloca i64
  %t5501 = alloca i64
  %t5509 = alloca i64
  %t5511 = alloca i64
  %t5514 = alloca i64
  %t5517 = alloca i64
  %t5519 = alloca i64
  %t5521 = alloca i64
  %t5523 = alloca i64
  %t5526 = alloca i64
  %t5529 = alloca i64
  %t5531 = alloca i64
  %t5533 = alloca i64
  %t5535 = alloca i64
  %t5538 = alloca i64
  %t5541 = alloca i64
  %t5543 = alloca i64
  %t5545 = alloca i64
  %t5548 = alloca i64
  %t5556 = alloca i64
  %t5559 = alloca i64
  %t5562 = alloca i64
  %t5563 = alloca i64
  %t5567 = alloca i64
  %t5574 = alloca i64
  %t5575 = alloca i64
  %t5580 = alloca i64
  %t5587 = alloca i64
  %t5583 = alloca i64
  %t5590 = alloca i64
  %t5551 = alloca i64
  %t5593 = alloca i64
  %t5595 = alloca i64
  %t5600 = alloca i64
  %t5602 = alloca i64
  %t5607 = alloca i64
  %t5611 = alloca i64
  %t5614 = alloca i64
  %t5617 = alloca i64
  %t5620 = alloca i64
  %t5622 = alloca i64
  %t5624 = alloca i64
  %t5627 = alloca i64
  %t5630 = alloca i64
  %t5633 = alloca i64
  %t5635 = alloca i64
  %t5637 = alloca i64
  %t5638 = alloca i64
  %t5643 = alloca i64
  %t5651 = alloca i64
  %t5654 = alloca i64
  %t5657 = alloca i64
  %t5658 = alloca i64
  %t5663 = alloca i64
  %t5670 = alloca i64
  %t5666 = alloca i64
  %t5675 = alloca i64
  %t5677 = alloca i64
  %t5682 = alloca i64
  %t5689 = alloca i64
  %t5685 = alloca i64
  %t5646 = alloca i64
  %t5693 = alloca i64
  %t5697 = alloca i64
  %t5699 = alloca i64
  store i64 %a148, ptr %t5447
  store i64 %a149, ptr %t5448
  %r5449 = load i64, ptr %t5447
  store i64 %r5449, ptr %t5450
  %r5451 = load i64, ptr %t5450
  %r5452 = call i64 @rt_vec_obj(i64 %r5451)
  store i64 %r5452, ptr %t5453
  %r5454 = load i64, ptr %t5453
  store i64 %r5454, ptr %t5455
  %r5456 = load i64, ptr %t5448
  store i64 %r5456, ptr %t5457
  %r5458 = load i64, ptr %t5457
  %r5459 = call i64 @rt_vec_obj(i64 %r5458)
  store i64 %r5459, ptr %t5460
  %r5461 = load i64, ptr %t5460
  store i64 %r5461, ptr %t5462
  %r5463 = load i64, ptr %t5455
  store i64 %r5463, ptr %t5464
  %r5465 = load i64, ptr %t5464
  %r5466 = call i64 @rt_peek(i64 %r5465)
  store i64 %r5466, ptr %t5467
  %r5468 = load i64, ptr %t5467
  store i64 %r5468, ptr %t5469
  %r5470 = load i64, ptr %t5469
  store i64 %r5470, ptr %t5471
  %r5472 = load i64, ptr %t5462
  store i64 %r5472, ptr %t5473
  %r5474 = load i64, ptr %t5473
  %r5475 = call i64 @rt_peek(i64 %r5474)
  store i64 %r5475, ptr %t5476
  %r5477 = load i64, ptr %t5471
  %r5478 = load i64, ptr %t5476
  %r5479 = icmp ne i64 %r5477, %r5478
  %r5480 = zext i1 %r5479 to i64
  store i64 %r5480, ptr %t5481
  %r5482 = load i64, ptr %t5481
  %r5483 = icmp ne i64 %r5482, 0
  store i64 zeroinitializer, ptr %t5484
  br i1 %r5483, label %L5485, label %L5487
L5485:
  store i64 0, ptr %t5488
  %r5489 = load i64, ptr %t5488
  ret i64 %r5489
L5490:
  store i64 0, ptr %t5484
  br label %L5487
L5487:
  %r5491 = load i64, ptr %t5469
  store i64 %r5491, ptr %t5492
  store i64 0, ptr %t5493
  %r5494 = load i64, ptr %t5492
  %r5495 = load i64, ptr %t5493
  %r5496 = icmp eq i64 %r5494, %r5495
  %r5497 = zext i1 %r5496 to i64
  store i64 %r5497, ptr %t5498
  %r5499 = load i64, ptr %t5498
  %r5500 = icmp ne i64 %r5499, 0
  store i64 zeroinitializer, ptr %t5501
  br i1 %r5500, label %L5502, label %L5504
L5502:
  store i64 1, ptr %t5505
  %r5506 = load i64, ptr %t5505
  ret i64 %r5506
L5507:
  store i64 0, ptr %t5501
  br label %L5504
L5504:
  %r5508 = load i64, ptr %t5455
  store i64 %r5508, ptr %t5509
  %r5510 = load i64, ptr %t5509
  store i64 3, ptr %t5511
  %r5512 = load i64, ptr %t5511
  %r5513 = call i64 @rt_at(i64 %r5510,i64 %r5512)
  store i64 %r5513, ptr %t5514
  %r5515 = load i64, ptr %t5514
  %r5516 = call i64 @rt_peek(i64 %r5515)
  store i64 %r5516, ptr %t5517
  %r5518 = load i64, ptr %t5517
  store i64 %r5518, ptr %t5519
  %r5520 = load i64, ptr %t5455
  store i64 %r5520, ptr %t5521
  %r5522 = load i64, ptr %t5521
  store i64 2, ptr %t5523
  %r5524 = load i64, ptr %t5523
  %r5525 = call i64 @rt_at(i64 %r5522,i64 %r5524)
  store i64 %r5525, ptr %t5526
  %r5527 = load i64, ptr %t5526
  %r5528 = call i64 @rt_peek(i64 %r5527)
  store i64 %r5528, ptr %t5529
  %r5530 = load i64, ptr %t5529
  store i64 %r5530, ptr %t5531
  %r5532 = load i64, ptr %t5462
  store i64 %r5532, ptr %t5533
  %r5534 = load i64, ptr %t5533
  store i64 2, ptr %t5535
  %r5536 = load i64, ptr %t5535
  %r5537 = call i64 @rt_at(i64 %r5534,i64 %r5536)
  store i64 %r5537, ptr %t5538
  %r5539 = load i64, ptr %t5538
  %r5540 = call i64 @rt_peek(i64 %r5539)
  store i64 %r5540, ptr %t5541
  %r5542 = load i64, ptr %t5541
  store i64 %r5542, ptr %t5543
  %r5544 = load i64, ptr %t5519
  store i64 %r5544, ptr %t5545
  %r5546 = load i64, ptr %t5545
  %r5547 = call i64 @rt_plain(i64 %r5546)
  store i64 %r5547, ptr %t5548
  %r5549 = load i64, ptr %t5548
  %r5550 = icmp ne i64 %r5549, 0
  store i64 zeroinitializer, ptr %t5551
  br i1 %r5550, label %L5552, label %L5554
L5552:
  %r5555 = load i64, ptr %t5531
  store i64 %r5555, ptr %t5556
  %r5557 = load i64, ptr %t5556
  %r5558 = load i64, ptr %t5543
  store i64 %r5558, ptr %t5559
  %r5560 = load i64, ptr %t5559
  %r5561 = load i64, ptr %t5469
  store i64 %r5561, ptr %t5562
  store i64 8, ptr %t5563
  %r5564 = load i64, ptr %t5562
  %r5565 = load i64, ptr %t5563
  %r5566 = call i64 @rt_wmul(i64 %r5564, i64 %r5565, i64 7)
  store i64 %r5566, ptr %t5567
  %r5568 = load i64, ptr %t5567
  %r5569 = load i64, ptr %t5556
  %r5570 = load i64, ptr %t5559
  %r5571 = load i64, ptr %t5567
  %r5572 = call i32 @memcmp(i64 %r5569, i64 %r5570, i64 %r5571)
  %r5573 = sext i32 %r5572 to i64
  store i64 %r5573, ptr %t5574
  store i64 0, ptr %t5575
  %r5576 = load i64, ptr %t5574
  %r5577 = load i64, ptr %t5575
  %r5578 = icmp eq i64 %r5576, %r5577
  %r5579 = zext i1 %r5578 to i64
  store i64 %r5579, ptr %t5580
  %r5581 = load i64, ptr %t5580
  %r5582 = icmp ne i64 %r5581, 0
  store i64 zeroinitializer, ptr %t5583
  br i1 %r5582, label %L5584, label %L5586
L5584:
  store i64 1, ptr %t5587
  %r5588 = load i64, ptr %t5587
  ret i64 %r5588
L5589:
  store i64 0, ptr %t5583
  br label %L5586
L5586:
  store i64 0, ptr %t5590
  %r5591 = load i64, ptr %t5590
  ret i64 %r5591
L5592:
  store i64 0, ptr %t5551
  br label %L5554
L5554:
  store i64 0, ptr %t5593
  %r5594 = load i64, ptr %t5593
  store i64 %r5594, ptr %t5595
  br label %L5596
L5596:
  %r5599 = load i64, ptr %t5595
  store i64 %r5599, ptr %t5600
  %r5601 = load i64, ptr %t5469
  store i64 %r5601, ptr %t5602
  %r5603 = load i64, ptr %t5600
  %r5604 = load i64, ptr %t5602
  %r5605 = icmp slt i64 %r5603, %r5604
  %r5606 = zext i1 %r5605 to i64
  store i64 %r5606, ptr %t5607
  %r5608 = load i64, ptr %t5607
  %r5609 = icmp ne i64 %r5608, 0
  br i1 %r5609, label %L5597, label %L5598
L5597:
  %r5610 = load i64, ptr %t5531
  store i64 %r5610, ptr %t5611
  %r5612 = load i64, ptr %t5611
  %r5613 = load i64, ptr %t5595
  store i64 %r5613, ptr %t5614
  %r5615 = load i64, ptr %t5614
  %r5616 = call i64 @rt_at(i64 %r5612,i64 %r5615)
  store i64 %r5616, ptr %t5617
  %r5618 = load i64, ptr %t5617
  %r5619 = call i64 @rt_peek(i64 %r5618)
  store i64 %r5619, ptr %t5620
  %r5621 = load i64, ptr %t5620
  store i64 %r5621, ptr %t5622
  %r5623 = load i64, ptr %t5543
  store i64 %r5623, ptr %t5624
  %r5625 = load i64, ptr %t5624
  %r5626 = load i64, ptr %t5595
  store i64 %r5626, ptr %t5627
  %r5628 = load i64, ptr %t5627
  %r5629 = call i64 @rt_at(i64 %r5625,i64 %r5628)
  store i64 %r5629, ptr %t5630
  %r5631 = load i64, ptr %t5630
  %r5632 = call i64 @rt_peek(i64 %r5631)
  store i64 %r5632, ptr %t5633
  %r5634 = load i64, ptr %t5633
  store i64 %r5634, ptr %t5635
  %r5636 = load i64, ptr %t5519
  store i64 %r5636, ptr %t5637
  store i64 1000000, ptr %t5638
  %r5639 = load i64, ptr %t5637
  %r5640 = load i64, ptr %t5638
  %r5641 = icmp sge i64 %r5639, %r5640
  %r5642 = zext i1 %r5641 to i64
  store i64 %r5642, ptr %t5643
  %r5644 = load i64, ptr %t5643
  %r5645 = icmp ne i64 %r5644, 0
  store i64 zeroinitializer, ptr %t5646
  br i1 %r5645, label %L5647, label %L5648
L5647:
  %r5650 = load i64, ptr %t5622
  store i64 %r5650, ptr %t5651
  %r5652 = load i64, ptr %t5651
  %r5653 = load i64, ptr %t5635
  store i64 %r5653, ptr %t5654
  %r5655 = load i64, ptr %t5654
  %r5656 = call i64 @rt_vec_equal(i64 %r5652,i64 %r5655)
  store i64 %r5656, ptr %t5657
  store i64 0, ptr %t5658
  %r5659 = load i64, ptr %t5657
  %r5660 = load i64, ptr %t5658
  %r5661 = icmp eq i64 %r5659, %r5660
  %r5662 = zext i1 %r5661 to i64
  store i64 %r5662, ptr %t5663
  %r5664 = load i64, ptr %t5663
  %r5665 = icmp ne i64 %r5664, 0
  store i64 zeroinitializer, ptr %t5666
  br i1 %r5665, label %L5667, label %L5669
L5667:
  store i64 0, ptr %t5670
  %r5671 = load i64, ptr %t5670
  ret i64 %r5671
L5672:
  store i64 0, ptr %t5666
  br label %L5669
L5669:
  %r5673 = load i64, ptr %t5666
  store i64 %r5673, ptr %t5646
  br label %L5649
L5648:
  %r5674 = load i64, ptr %t5622
  store i64 %r5674, ptr %t5675
  %r5676 = load i64, ptr %t5635
  store i64 %r5676, ptr %t5677
  %r5678 = load i64, ptr %t5675
  %r5679 = load i64, ptr %t5677
  %r5680 = icmp ne i64 %r5678, %r5679
  %r5681 = zext i1 %r5680 to i64
  store i64 %r5681, ptr %t5682
  %r5683 = load i64, ptr %t5682
  %r5684 = icmp ne i64 %r5683, 0
  store i64 zeroinitializer, ptr %t5685
  br i1 %r5684, label %L5686, label %L5688
L5686:
  store i64 0, ptr %t5689
  %r5690 = load i64, ptr %t5689
  ret i64 %r5690
L5691:
  store i64 0, ptr %t5685
  br label %L5688
L5688:
  %r5692 = load i64, ptr %t5685
  store i64 %r5692, ptr %t5646
  br label %L5649
L5649:
  store i64 1, ptr %t5693
  %r5694 = load i64, ptr %t5595
  %r5695 = load i64, ptr %t5693
  %r5696 = call i64 @rt_wadd(i64 %r5694, i64 %r5695, i64 7)
  store i64 %r5696, ptr %t5697
  %r5698 = load i64, ptr %t5697
  store i64 %r5698, ptr %t5595
  br label %L5596
L5598:
  store i64 1, ptr %t5699
  %r5700 = load i64, ptr %t5699
  ret i64 %r5700
}
define i64 @rt_vec_pop(i64 %a150) {
entry:
  %t5701 = alloca i64
  %t5703 = alloca i64
  %t5706 = alloca i64
  %t5708 = alloca i64
  %t5710 = alloca i64
  %t5713 = alloca i64
  %t5715 = alloca i64
  %t5717 = alloca i64
  %t5718 = alloca i64
  %t5723 = alloca i64
  %t5731 = alloca i64
  %t5733 = alloca i64
  %t5735 = alloca i64
  %t5726 = alloca i64
  %t5737 = alloca i64
  %t5740 = alloca i64
  %t5741 = alloca i64
  %t5745 = alloca i64
  %t5748 = alloca i64
  %t5750 = alloca i64
  %t5752 = alloca i64
  %t5755 = alloca i64
  %t5758 = alloca i64
  %t5761 = alloca i64
  %t5762 = alloca i64
  %t5766 = alloca i64
  %t5769 = alloca i64
  %t5772 = alloca i64
  store i64 %a150, ptr %t5701
  %r5702 = load i64, ptr %t5701
  store i64 %r5702, ptr %t5703
  %r5704 = load i64, ptr %t5703
  %r5705 = call i64 @rt_vec_obj(i64 %r5704)
  store i64 %r5705, ptr %t5706
  %r5707 = load i64, ptr %t5706
  store i64 %r5707, ptr %t5708
  %r5709 = load i64, ptr %t5708
  store i64 %r5709, ptr %t5710
  %r5711 = load i64, ptr %t5710
  %r5712 = call i64 @rt_peek(i64 %r5711)
  store i64 %r5712, ptr %t5713
  %r5714 = load i64, ptr %t5713
  store i64 %r5714, ptr %t5715
  %r5716 = load i64, ptr %t5715
  store i64 %r5716, ptr %t5717
  store i64 0, ptr %t5718
  %r5719 = load i64, ptr %t5717
  %r5720 = load i64, ptr %t5718
  %r5721 = icmp sle i64 %r5719, %r5720
  %r5722 = zext i1 %r5721 to i64
  store i64 %r5722, ptr %t5723
  %r5724 = load i64, ptr %t5723
  %r5725 = icmp ne i64 %r5724, 0
  store i64 zeroinitializer, ptr %t5726
  br i1 %r5725, label %L5727, label %L5729
L5727:
  %r5730 = call i64 @rt_m_prefix()
  store i64 %r5730, ptr %t5731
  %r5732 = call i64 @rt_m_pop()
  store i64 %r5732, ptr %t5733
  %r5734 = call i64 @rt_die()
  store i64 %r5734, ptr %t5735
  store i64 0, ptr %t5726
  br label %L5729
L5729:
  %r5736 = load i64, ptr %t5708
  store i64 %r5736, ptr %t5737
  %r5738 = load i64, ptr %t5737
  %r5739 = load i64, ptr %t5715
  store i64 %r5739, ptr %t5740
  store i64 1, ptr %t5741
  %r5742 = load i64, ptr %t5740
  %r5743 = load i64, ptr %t5741
  %r5744 = call i64 @rt_wsub(i64 %r5742, i64 %r5743, i64 7)
  store i64 %r5744, ptr %t5745
  %r5746 = load i64, ptr %t5745
  %r5747 = call i64 @rt_poke(i64 %r5738,i64 %r5746)
  store i64 %r5747, ptr %t5748
  %r5749 = load i64, ptr %t5708
  store i64 %r5749, ptr %t5750
  %r5751 = load i64, ptr %t5750
  store i64 2, ptr %t5752
  %r5753 = load i64, ptr %t5752
  %r5754 = call i64 @rt_at(i64 %r5751,i64 %r5753)
  store i64 %r5754, ptr %t5755
  %r5756 = load i64, ptr %t5755
  %r5757 = call i64 @rt_peek(i64 %r5756)
  store i64 %r5757, ptr %t5758
  %r5759 = load i64, ptr %t5758
  %r5760 = load i64, ptr %t5715
  store i64 %r5760, ptr %t5761
  store i64 1, ptr %t5762
  %r5763 = load i64, ptr %t5761
  %r5764 = load i64, ptr %t5762
  %r5765 = call i64 @rt_wsub(i64 %r5763, i64 %r5764, i64 7)
  store i64 %r5765, ptr %t5766
  %r5767 = load i64, ptr %t5766
  %r5768 = call i64 @rt_at(i64 %r5759,i64 %r5767)
  store i64 %r5768, ptr %t5769
  %r5770 = load i64, ptr %t5769
  %r5771 = call i64 @rt_peek(i64 %r5770)
  store i64 %r5771, ptr %t5772
  %r5773 = load i64, ptr %t5772
  ret i64 %r5773
}
define i64 @rt_vec_slice(i64 %a151,i64 %a152,i64 %a153) {
entry:
  %t5774 = alloca i64
  %t5775 = alloca i64
  %t5776 = alloca i64
  %t5778 = alloca i64
  %t5781 = alloca i64
  %t5784 = alloca i64
  %t5786 = alloca i64
  %t5788 = alloca i64
  %t5789 = alloca i64
  %t5794 = alloca i64
  %t5796 = alloca i64
  %t5802 = alloca i64
  %t5804 = alloca i64
  %t5809 = alloca i64
  %t5812 = alloca i64
  %t5818 = alloca i64
  %t5820 = alloca i64
  %t5825 = alloca i64
  %t5834 = alloca i64
  %t5836 = alloca i64
  %t5838 = alloca i64
  %t5829 = alloca i64
  %t5840 = alloca i64
  %t5843 = alloca i64
  %t5845 = alloca i64
  %t5848 = alloca i64
  %t5851 = alloca i64
  %t5853 = alloca i64
  %t5855 = alloca i64
  %t5857 = alloca i64
  %t5859 = alloca i64
  %t5862 = alloca i64
  %t5864 = alloca i64
  %t5867 = alloca i64
  %t5870 = alloca i64
  %t5873 = alloca i64
  %t5875 = alloca i64
  %t5877 = alloca i64
  %t5882 = alloca i64
  %t5890 = alloca i64
  %t5892 = alloca i64
  %t5896 = alloca i64
  %t5898 = alloca i64
  %t5899 = alloca i64
  %t5903 = alloca i64
  %t5908 = alloca i64
  %t5916 = alloca i64
  %t5911 = alloca i64
  %t5918 = alloca i64
  %t5920 = alloca i64
  %t5924 = alloca i64
  %t5925 = alloca i64
  %t5929 = alloca i64
  %t5933 = alloca i64
  %t5935 = alloca i64
  %t5937 = alloca i64
  %t5938 = alloca i64
  %t5943 = alloca i64
  %t5951 = alloca i64
  %t5946 = alloca i64
  %t5953 = alloca i64
  %t5956 = alloca i64
  %t5958 = alloca i64
  %t5961 = alloca i64
  %t5964 = alloca i64
  %t5967 = alloca i64
  %t5969 = alloca i64
  %t5972 = alloca i64
  %t5974 = alloca i64
  %t5977 = alloca i64
  %t5980 = alloca i64
  %t5982 = alloca i64
  %t5986 = alloca i64
  %t5989 = alloca i64
  %t5991 = alloca i64
  %t5993 = alloca i64
  %t5995 = alloca i64
  %t5998 = alloca i64
  %t6006 = alloca i64
  %t6009 = alloca i64
  %t6012 = alloca i64
  %t6014 = alloca i64
  %t6017 = alloca i64
  %t6020 = alloca i64
  %t6023 = alloca i64
  %t6026 = alloca i64
  %t6029 = alloca i64
  %t6031 = alloca i64
  %t6035 = alloca i64
  %t6036 = alloca i64
  %t6040 = alloca i64
  %t6046 = alloca i64
  %t6048 = alloca i64
  %t6051 = alloca i64
  %t6054 = alloca i64
  %t6056 = alloca i64
  %t6060 = alloca i64
  %t6063 = alloca i64
  %t6065 = alloca i64
  %t6001 = alloca i64
  %t6071 = alloca i64
  %t6073 = alloca i64
  %t6078 = alloca i64
  %t6082 = alloca i64
  %t6085 = alloca i64
  %t6088 = alloca i64
  %t6090 = alloca i64
  %t6093 = alloca i64
  %t6096 = alloca i64
  %t6099 = alloca i64
  %t6102 = alloca i64
  %t6105 = alloca i64
  %t6108 = alloca i64
  %t6110 = alloca i64
  %t6112 = alloca i64
  %t6115 = alloca i64
  %t6117 = alloca i64
  %t6121 = alloca i64
  %t6124 = alloca i64
  %t6127 = alloca i64
  %t6130 = alloca i64
  %t6132 = alloca i64
  %t6135 = alloca i64
  %t6138 = alloca i64
  %t6140 = alloca i64
  %t6144 = alloca i64
  %t6145 = alloca i64
  %t6149 = alloca i64
  %t6152 = alloca i64
  %t6153 = alloca i64
  %t6157 = alloca i64
  %t5885 = alloca i64
  %t6160 = alloca i64
  store i64 %a151, ptr %t5774
  store i64 %a152, ptr %t5775
  store i64 %a153, ptr %t5776
  %r5777 = load i64, ptr %t5774
  store i64 %r5777, ptr %t5778
  %r5779 = load i64, ptr %t5778
  %r5780 = call i64 @rt_vec_obj(i64 %r5779)
  store i64 %r5780, ptr %t5781
  %r5782 = load i64, ptr %t5781
  %r5783 = call i64 @rt_peek(i64 %r5782)
  store i64 %r5783, ptr %t5784
  %r5785 = load i64, ptr %t5784
  store i64 %r5785, ptr %t5786
  %r5787 = load i64, ptr %t5775
  store i64 %r5787, ptr %t5788
  store i64 0, ptr %t5789
  %r5790 = load i64, ptr %t5788
  %r5791 = load i64, ptr %t5789
  %r5792 = icmp slt i64 %r5790, %r5791
  %r5793 = zext i1 %r5792 to i64
  store i64 %r5793, ptr %t5794
  %r5795 = load i64, ptr %t5794
  store i64 %r5795, ptr %t5796
  %r5797 = load i64, ptr %t5796
  %r5798 = icmp ne i64 %r5797, 0
  br i1 %r5798, label %L5800, label %L5799
L5799:
  %r5801 = load i64, ptr %t5776
  store i64 %r5801, ptr %t5802
  %r5803 = load i64, ptr %t5775
  store i64 %r5803, ptr %t5804
  %r5805 = load i64, ptr %t5802
  %r5806 = load i64, ptr %t5804
  %r5807 = icmp slt i64 %r5805, %r5806
  %r5808 = zext i1 %r5807 to i64
  store i64 %r5808, ptr %t5809
  %r5810 = load i64, ptr %t5809
  store i64 %r5810, ptr %t5796
  br label %L5800
L5800:
  %r5811 = load i64, ptr %t5796
  store i64 %r5811, ptr %t5812
  %r5813 = load i64, ptr %t5812
  %r5814 = icmp ne i64 %r5813, 0
  br i1 %r5814, label %L5816, label %L5815
L5815:
  %r5817 = load i64, ptr %t5776
  store i64 %r5817, ptr %t5818
  %r5819 = load i64, ptr %t5786
  store i64 %r5819, ptr %t5820
  %r5821 = load i64, ptr %t5818
  %r5822 = load i64, ptr %t5820
  %r5823 = icmp sgt i64 %r5821, %r5822
  %r5824 = zext i1 %r5823 to i64
  store i64 %r5824, ptr %t5825
  %r5826 = load i64, ptr %t5825
  store i64 %r5826, ptr %t5812
  br label %L5816
L5816:
  %r5827 = load i64, ptr %t5812
  %r5828 = icmp ne i64 %r5827, 0
  store i64 zeroinitializer, ptr %t5829
  br i1 %r5828, label %L5830, label %L5832
L5830:
  %r5833 = call i64 @rt_m_prefix()
  store i64 %r5833, ptr %t5834
  %r5835 = call i64 @rt_m_slice()
  store i64 %r5835, ptr %t5836
  %r5837 = call i64 @rt_die()
  store i64 %r5837, ptr %t5838
  store i64 0, ptr %t5829
  br label %L5832
L5832:
  %r5839 = load i64, ptr %t5774
  store i64 %r5839, ptr %t5840
  %r5841 = load i64, ptr %t5840
  %r5842 = call i64 @rt_v_slot(i64 %r5841)
  store i64 %r5842, ptr %t5843
  %r5844 = load i64, ptr %t5843
  store i64 3, ptr %t5845
  %r5846 = load i64, ptr %t5845
  %r5847 = call i64 @rt_at(i64 %r5844,i64 %r5846)
  store i64 %r5847, ptr %t5848
  %r5849 = load i64, ptr %t5848
  %r5850 = call i64 @rt_peek(i64 %r5849)
  store i64 %r5850, ptr %t5851
  %r5852 = load i64, ptr %t5851
  store i64 %r5852, ptr %t5853
  %r5854 = call i64 @rt_vec_new()
  store i64 %r5854, ptr %t5855
  %r5856 = load i64, ptr %t5855
  store i64 %r5856, ptr %t5857
  %r5858 = load i64, ptr %t5857
  store i64 %r5858, ptr %t5859
  %r5860 = load i64, ptr %t5859
  %r5861 = call i64 @rt_v_slot(i64 %r5860)
  store i64 %r5861, ptr %t5862
  %r5863 = load i64, ptr %t5862
  store i64 3, ptr %t5864
  %r5865 = load i64, ptr %t5864
  %r5866 = call i64 @rt_at(i64 %r5863,i64 %r5865)
  store i64 %r5866, ptr %t5867
  %r5868 = load i64, ptr %t5867
  %r5869 = load i64, ptr %t5853
  store i64 %r5869, ptr %t5870
  %r5871 = load i64, ptr %t5870
  %r5872 = call i64 @rt_poke(i64 %r5868,i64 %r5871)
  store i64 %r5872, ptr %t5873
  %r5874 = load i64, ptr %t5776
  store i64 %r5874, ptr %t5875
  %r5876 = load i64, ptr %t5775
  store i64 %r5876, ptr %t5877
  %r5878 = load i64, ptr %t5875
  %r5879 = load i64, ptr %t5877
  %r5880 = icmp sgt i64 %r5878, %r5879
  %r5881 = zext i1 %r5880 to i64
  store i64 %r5881, ptr %t5882
  %r5883 = load i64, ptr %t5882
  %r5884 = icmp ne i64 %r5883, 0
  store i64 zeroinitializer, ptr %t5885
  br i1 %r5884, label %L5886, label %L5888
L5886:
  %r5889 = load i64, ptr %t5776
  store i64 %r5889, ptr %t5890
  %r5891 = load i64, ptr %t5775
  store i64 %r5891, ptr %t5892
  %r5893 = load i64, ptr %t5890
  %r5894 = load i64, ptr %t5892
  %r5895 = call i64 @rt_wsub(i64 %r5893, i64 %r5894, i64 7)
  store i64 %r5895, ptr %t5896
  %r5897 = call i64 @rt_max_word()
  store i64 %r5897, ptr %t5898
  store i64 8, ptr %t5899
  %r5900 = load i64, ptr %t5898
  %r5901 = load i64, ptr %t5899
  %r5902 = call i64 @rt_wquotient(i64 %r5900, i64 %r5901, i64 7)
  store i64 %r5902, ptr %t5903
  %r5904 = load i64, ptr %t5896
  %r5905 = load i64, ptr %t5903
  %r5906 = icmp sgt i64 %r5904, %r5905
  %r5907 = zext i1 %r5906 to i64
  store i64 %r5907, ptr %t5908
  %r5909 = load i64, ptr %t5908
  %r5910 = icmp ne i64 %r5909, 0
  store i64 zeroinitializer, ptr %t5911
  br i1 %r5910, label %L5912, label %L5914
L5912:
  %r5915 = call i64 @rt_sv_fail()
  store i64 %r5915, ptr %t5916
  store i64 0, ptr %t5911
  br label %L5914
L5914:
  %r5917 = load i64, ptr %t5776
  store i64 %r5917, ptr %t5918
  %r5919 = load i64, ptr %t5775
  store i64 %r5919, ptr %t5920
  %r5921 = load i64, ptr %t5918
  %r5922 = load i64, ptr %t5920
  %r5923 = call i64 @rt_wsub(i64 %r5921, i64 %r5922, i64 7)
  store i64 %r5923, ptr %t5924
  store i64 8, ptr %t5925
  %r5926 = load i64, ptr %t5924
  %r5927 = load i64, ptr %t5925
  %r5928 = call i64 @rt_wmul(i64 %r5926, i64 %r5927, i64 7)
  store i64 %r5928, ptr %t5929
  %r5930 = load i64, ptr %t5929
  %r5931 = load i64, ptr %t5929
  %r5932 = call i64 @malloc(i64 %r5931)
  store i64 %r5932, ptr %t5933
  %r5934 = load i64, ptr %t5933
  store i64 %r5934, ptr %t5935
  %r5936 = load i64, ptr %t5935
  store i64 %r5936, ptr %t5937
  store i64 0, ptr %t5938
  %r5939 = load i64, ptr %t5937
  %r5940 = load i64, ptr %t5938
  %r5941 = icmp eq i64 %r5939, %r5940
  %r5942 = zext i1 %r5941 to i64
  store i64 %r5942, ptr %t5943
  %r5944 = load i64, ptr %t5943
  %r5945 = icmp ne i64 %r5944, 0
  store i64 zeroinitializer, ptr %t5946
  br i1 %r5945, label %L5947, label %L5949
L5947:
  %r5950 = call i64 @rt_sv_fail()
  store i64 %r5950, ptr %t5951
  store i64 0, ptr %t5946
  br label %L5949
L5949:
  %r5952 = load i64, ptr %t5857
  store i64 %r5952, ptr %t5953
  %r5954 = load i64, ptr %t5953
  %r5955 = call i64 @rt_v_slot(i64 %r5954)
  store i64 %r5955, ptr %t5956
  %r5957 = load i64, ptr %t5956
  store i64 2, ptr %t5958
  %r5959 = load i64, ptr %t5958
  %r5960 = call i64 @rt_at(i64 %r5957,i64 %r5959)
  store i64 %r5960, ptr %t5961
  %r5962 = load i64, ptr %t5961
  %r5963 = load i64, ptr %t5935
  store i64 %r5963, ptr %t5964
  %r5965 = load i64, ptr %t5964
  %r5966 = call i64 @rt_poke(i64 %r5962,i64 %r5965)
  store i64 %r5966, ptr %t5967
  %r5968 = load i64, ptr %t5857
  store i64 %r5968, ptr %t5969
  %r5970 = load i64, ptr %t5969
  %r5971 = call i64 @rt_v_slot(i64 %r5970)
  store i64 %r5971, ptr %t5972
  %r5973 = load i64, ptr %t5972
  store i64 1, ptr %t5974
  %r5975 = load i64, ptr %t5974
  %r5976 = call i64 @rt_at(i64 %r5973,i64 %r5975)
  store i64 %r5976, ptr %t5977
  %r5978 = load i64, ptr %t5977
  %r5979 = load i64, ptr %t5776
  store i64 %r5979, ptr %t5980
  %r5981 = load i64, ptr %t5775
  store i64 %r5981, ptr %t5982
  %r5983 = load i64, ptr %t5980
  %r5984 = load i64, ptr %t5982
  %r5985 = call i64 @rt_wsub(i64 %r5983, i64 %r5984, i64 7)
  store i64 %r5985, ptr %t5986
  %r5987 = load i64, ptr %t5986
  %r5988 = call i64 @rt_poke(i64 %r5978,i64 %r5987)
  store i64 %r5988, ptr %t5989
  %r5990 = load i64, ptr %t5775
  store i64 %r5990, ptr %t5991
  %r5992 = load i64, ptr %t5991
  store i64 %r5992, ptr %t5993
  %r5994 = load i64, ptr %t5853
  store i64 %r5994, ptr %t5995
  %r5996 = load i64, ptr %t5995
  %r5997 = call i64 @rt_plain(i64 %r5996)
  store i64 %r5997, ptr %t5998
  %r5999 = load i64, ptr %t5998
  %r6000 = icmp ne i64 %r5999, 0
  store i64 zeroinitializer, ptr %t6001
  br i1 %r6000, label %L6002, label %L6004
L6002:
  %r6005 = load i64, ptr %t5935
  store i64 %r6005, ptr %t6006
  %r6007 = load i64, ptr %t6006
  %r6008 = load i64, ptr %t5774
  store i64 %r6008, ptr %t6009
  %r6010 = load i64, ptr %t6009
  %r6011 = call i64 @rt_v_slot(i64 %r6010)
  store i64 %r6011, ptr %t6012
  %r6013 = load i64, ptr %t6012
  store i64 2, ptr %t6014
  %r6015 = load i64, ptr %t6014
  %r6016 = call i64 @rt_at(i64 %r6013,i64 %r6015)
  store i64 %r6016, ptr %t6017
  %r6018 = load i64, ptr %t6017
  %r6019 = call i64 @rt_peek(i64 %r6018)
  store i64 %r6019, ptr %t6020
  %r6021 = load i64, ptr %t6020
  %r6022 = load i64, ptr %t5775
  store i64 %r6022, ptr %t6023
  %r6024 = load i64, ptr %t6023
  %r6025 = call i64 @rt_at(i64 %r6021,i64 %r6024)
  store i64 %r6025, ptr %t6026
  %r6027 = load i64, ptr %t6026
  %r6028 = load i64, ptr %t5776
  store i64 %r6028, ptr %t6029
  %r6030 = load i64, ptr %t5775
  store i64 %r6030, ptr %t6031
  %r6032 = load i64, ptr %t6029
  %r6033 = load i64, ptr %t6031
  %r6034 = call i64 @rt_wsub(i64 %r6032, i64 %r6033, i64 7)
  store i64 %r6034, ptr %t6035
  store i64 8, ptr %t6036
  %r6037 = load i64, ptr %t6035
  %r6038 = load i64, ptr %t6036
  %r6039 = call i64 @rt_wmul(i64 %r6037, i64 %r6038, i64 7)
  store i64 %r6039, ptr %t6040
  %r6041 = load i64, ptr %t6040
  %r6042 = load i64, ptr %t6006
  %r6043 = load i64, ptr %t6026
  %r6044 = load i64, ptr %t6040
  %r6045 = call i64 @memcpy(i64 %r6042, i64 %r6043, i64 %r6044)
  store i64 %r6045, ptr %t6046
  %r6047 = load i64, ptr %t5857
  store i64 %r6047, ptr %t6048
  %r6049 = load i64, ptr %t6048
  %r6050 = call i64 @rt_v_slot(i64 %r6049)
  store i64 %r6050, ptr %t6051
  %r6052 = load i64, ptr %t6051
  %r6053 = load i64, ptr %t5776
  store i64 %r6053, ptr %t6054
  %r6055 = load i64, ptr %t5775
  store i64 %r6055, ptr %t6056
  %r6057 = load i64, ptr %t6054
  %r6058 = load i64, ptr %t6056
  %r6059 = call i64 @rt_wsub(i64 %r6057, i64 %r6058, i64 7)
  store i64 %r6059, ptr %t6060
  %r6061 = load i64, ptr %t6060
  %r6062 = call i64 @rt_poke(i64 %r6052,i64 %r6061)
  store i64 %r6062, ptr %t6063
  %r6064 = load i64, ptr %t5776
  store i64 %r6064, ptr %t6065
  %r6066 = load i64, ptr %t6065
  store i64 %r6066, ptr %t5993
  store i64 0, ptr %t6001
  br label %L6004
L6004:
  br label %L6067
L6067:
  %r6070 = load i64, ptr %t5993
  store i64 %r6070, ptr %t6071
  %r6072 = load i64, ptr %t5776
  store i64 %r6072, ptr %t6073
  %r6074 = load i64, ptr %t6071
  %r6075 = load i64, ptr %t6073
  %r6076 = icmp slt i64 %r6074, %r6075
  %r6077 = zext i1 %r6076 to i64
  store i64 %r6077, ptr %t6078
  %r6079 = load i64, ptr %t6078
  %r6080 = icmp ne i64 %r6079, 0
  br i1 %r6080, label %L6068, label %L6069
L6068:
  %r6081 = load i64, ptr %t5853
  store i64 %r6081, ptr %t6082
  %r6083 = load i64, ptr %t6082
  %r6084 = load i64, ptr %t5774
  store i64 %r6084, ptr %t6085
  %r6086 = load i64, ptr %t6085
  %r6087 = call i64 @rt_v_slot(i64 %r6086)
  store i64 %r6087, ptr %t6088
  %r6089 = load i64, ptr %t6088
  store i64 2, ptr %t6090
  %r6091 = load i64, ptr %t6090
  %r6092 = call i64 @rt_at(i64 %r6089,i64 %r6091)
  store i64 %r6092, ptr %t6093
  %r6094 = load i64, ptr %t6093
  %r6095 = call i64 @rt_peek(i64 %r6094)
  store i64 %r6095, ptr %t6096
  %r6097 = load i64, ptr %t6096
  %r6098 = load i64, ptr %t5993
  store i64 %r6098, ptr %t6099
  %r6100 = load i64, ptr %t6099
  %r6101 = call i64 @rt_at(i64 %r6097,i64 %r6100)
  store i64 %r6101, ptr %t6102
  %r6103 = load i64, ptr %t6102
  %r6104 = call i64 @rt_peek(i64 %r6103)
  store i64 %r6104, ptr %t6105
  %r6106 = load i64, ptr %t6105
  %r6107 = call i64 @rt_vec_copy_elem(i64 %r6083,i64 %r6106)
  store i64 %r6107, ptr %t6108
  %r6109 = load i64, ptr %t6108
  store i64 %r6109, ptr %t6110
  %r6111 = load i64, ptr %t5935
  store i64 %r6111, ptr %t6112
  %r6113 = load i64, ptr %t6112
  %r6114 = load i64, ptr %t5993
  store i64 %r6114, ptr %t6115
  %r6116 = load i64, ptr %t5775
  store i64 %r6116, ptr %t6117
  %r6118 = load i64, ptr %t6115
  %r6119 = load i64, ptr %t6117
  %r6120 = call i64 @rt_wsub(i64 %r6118, i64 %r6119, i64 7)
  store i64 %r6120, ptr %t6121
  %r6122 = load i64, ptr %t6121
  %r6123 = call i64 @rt_at(i64 %r6113,i64 %r6122)
  store i64 %r6123, ptr %t6124
  %r6125 = load i64, ptr %t6124
  %r6126 = load i64, ptr %t6110
  store i64 %r6126, ptr %t6127
  %r6128 = load i64, ptr %t6127
  %r6129 = call i64 @rt_poke(i64 %r6125,i64 %r6128)
  store i64 %r6129, ptr %t6130
  %r6131 = load i64, ptr %t5857
  store i64 %r6131, ptr %t6132
  %r6133 = load i64, ptr %t6132
  %r6134 = call i64 @rt_v_slot(i64 %r6133)
  store i64 %r6134, ptr %t6135
  %r6136 = load i64, ptr %t6135
  %r6137 = load i64, ptr %t5993
  store i64 %r6137, ptr %t6138
  %r6139 = load i64, ptr %t5775
  store i64 %r6139, ptr %t6140
  %r6141 = load i64, ptr %t6138
  %r6142 = load i64, ptr %t6140
  %r6143 = call i64 @rt_wsub(i64 %r6141, i64 %r6142, i64 7)
  store i64 %r6143, ptr %t6144
  store i64 1, ptr %t6145
  %r6146 = load i64, ptr %t6144
  %r6147 = load i64, ptr %t6145
  %r6148 = call i64 @rt_wadd(i64 %r6146, i64 %r6147, i64 7)
  store i64 %r6148, ptr %t6149
  %r6150 = load i64, ptr %t6149
  %r6151 = call i64 @rt_poke(i64 %r6136,i64 %r6150)
  store i64 %r6151, ptr %t6152
  store i64 1, ptr %t6153
  %r6154 = load i64, ptr %t5993
  %r6155 = load i64, ptr %t6153
  %r6156 = call i64 @rt_wadd(i64 %r6154, i64 %r6155, i64 7)
  store i64 %r6156, ptr %t6157
  %r6158 = load i64, ptr %t6157
  store i64 %r6158, ptr %t5993
  br label %L6067
L6069:
  store i64 0, ptr %t5885
  br label %L5888
L5888:
  %r6159 = load i64, ptr %t5857
  store i64 %r6159, ptr %t6160
  %r6161 = load i64, ptr %t6160
  ret i64 %r6161
}
define i64 @rt_vec_copy(i64 %a154) {
entry:
  %t6162 = alloca i64
  %t6164 = alloca i64
  %t6166 = alloca i64
  %t6169 = alloca i64
  %t6172 = alloca i64
  %t6175 = alloca i64
  %t6178 = alloca i64
  store i64 %a154, ptr %t6162
  %r6163 = load i64, ptr %t6162
  store i64 %r6163, ptr %t6164
  %r6165 = load i64, ptr %t6164
  store i64 0, ptr %t6166
  %r6167 = load i64, ptr %t6166
  %r6168 = load i64, ptr %t6162
  store i64 %r6168, ptr %t6169
  %r6170 = load i64, ptr %t6169
  %r6171 = call i64 @rt_vec_obj(i64 %r6170)
  store i64 %r6171, ptr %t6172
  %r6173 = load i64, ptr %t6172
  %r6174 = call i64 @rt_peek(i64 %r6173)
  store i64 %r6174, ptr %t6175
  %r6176 = load i64, ptr %t6175
  %r6177 = call i64 @rt_vec_slice(i64 %r6165,i64 %r6167,i64 %r6176)
  store i64 %r6177, ptr %t6178
  %r6179 = load i64, ptr %t6178
  ret i64 %r6179
}
define i64 @rt_box_mem(i64 %a155,i64 %a156) {
entry:
  %t6180 = alloca i64
  %t6181 = alloca i64
  %t6183 = alloca i64
  %t6187 = alloca i64
  %t6189 = alloca i64
  %t6191 = alloca i64
  %t6192 = alloca i64
  %t6197 = alloca i64
  %t6205 = alloca i64
  %t6200 = alloca i64
  %t6206 = alloca i64
  %t6208 = alloca i64
  %t6211 = alloca i64
  %t6212 = alloca i64
  %t6216 = alloca i64
  %t6219 = alloca i64
  %t6221 = alloca i64
  %t6224 = alloca i64
  %t6227 = alloca i64
  %t6233 = alloca i64
  %t6235 = alloca i64
  store i64 %a155, ptr %t6180
  store i64 %a156, ptr %t6181
  %r6182 = load i64, ptr %t6181
  store i64 %r6182, ptr %t6183
  %r6184 = load i64, ptr %t6183
  %r6185 = load i64, ptr %t6183
  %r6186 = call i64 @malloc(i64 %r6185)
  store i64 %r6186, ptr %t6187
  %r6188 = load i64, ptr %t6187
  store i64 %r6188, ptr %t6189
  %r6190 = load i64, ptr %t6189
  store i64 %r6190, ptr %t6191
  store i64 0, ptr %t6192
  %r6193 = load i64, ptr %t6191
  %r6194 = load i64, ptr %t6192
  %r6195 = icmp eq i64 %r6193, %r6194
  %r6196 = zext i1 %r6195 to i64
  store i64 %r6196, ptr %t6197
  %r6198 = load i64, ptr %t6197
  %r6199 = icmp ne i64 %r6198, 0
  store i64 zeroinitializer, ptr %t6200
  br i1 %r6199, label %L6201, label %L6203
L6201:
  %r6204 = call i64 @rt_sv_fail()
  store i64 %r6204, ptr %t6205
  store i64 0, ptr %t6200
  br label %L6203
L6203:
  store i64 10, ptr %t6206
  %r6207 = load i64, ptr %t6206
  store i64 10, ptr %t6208
  %r6209 = load i64, ptr %t6208
  %r6210 = call i64 @rt_st(i64 %r6209)
  store i64 %r6210, ptr %t6211
  store i64 1, ptr %t6212
  %r6213 = load i64, ptr %t6211
  %r6214 = load i64, ptr %t6212
  %r6215 = call i64 @rt_wadd(i64 %r6213, i64 %r6214, i64 7)
  store i64 %r6215, ptr %t6216
  %r6217 = load i64, ptr %t6216
  %r6218 = call i64 @rt_set_st(i64 %r6207,i64 %r6217)
  store i64 %r6218, ptr %t6219
  %r6220 = load i64, ptr %t6189
  store i64 %r6220, ptr %t6221
  %r6222 = load i64, ptr %t6221
  %r6223 = load i64, ptr %t6180
  store i64 %r6223, ptr %t6224
  %r6225 = load i64, ptr %t6224
  %r6226 = load i64, ptr %t6181
  store i64 %r6226, ptr %t6227
  %r6228 = load i64, ptr %t6227
  %r6229 = load i64, ptr %t6221
  %r6230 = load i64, ptr %t6224
  %r6231 = load i64, ptr %t6227
  %r6232 = call i64 @memcpy(i64 %r6229, i64 %r6230, i64 %r6231)
  store i64 %r6232, ptr %t6233
  %r6234 = load i64, ptr %t6189
  store i64 %r6234, ptr %t6235
  %r6236 = load i64, ptr %t6235
  ret i64 %r6236
}
define i64 @rt_box_free(i64 %a157) {
entry:
  %t6237 = alloca i64
  %t6239 = alloca i64
  %t6242 = alloca i64
  %t6244 = alloca i64
  %t6247 = alloca i64
  %t6248 = alloca i64
  %t6252 = alloca i64
  %t6255 = alloca i64
  %t6256 = alloca i64
  store i64 %a157, ptr %t6237
  %r6238 = load i64, ptr %t6237
  store i64 %r6238, ptr %t6239
  %r6240 = load i64, ptr %t6239
  %r6241 = load i64, ptr %t6239
  call void @free(i64 %r6241)
  store i64 10, ptr %t6242
  %r6243 = load i64, ptr %t6242
  store i64 10, ptr %t6244
  %r6245 = load i64, ptr %t6244
  %r6246 = call i64 @rt_st(i64 %r6245)
  store i64 %r6246, ptr %t6247
  store i64 1, ptr %t6248
  %r6249 = load i64, ptr %t6247
  %r6250 = load i64, ptr %t6248
  %r6251 = call i64 @rt_wsub(i64 %r6249, i64 %r6250, i64 7)
  store i64 %r6251, ptr %t6252
  %r6253 = load i64, ptr %t6252
  %r6254 = call i64 @rt_set_st(i64 %r6243,i64 %r6253)
  store i64 %r6254, ptr %t6255
  store i64 0, ptr %t6256
  %r6257 = load i64, ptr %t6256
  ret i64 %r6257
}
define i64 @rt_raw_alloc(i64 %a158) {
entry:
  %t6258 = alloca i64
  %t6260 = alloca i64
  %t6262 = alloca i64
  %t6264 = alloca i64
  %t6265 = alloca i64
  %t6270 = alloca i64
  %t6277 = alloca i64
  %t6273 = alloca i64
  %t6280 = alloca i64
  %t6281 = alloca i64
  %t6286 = alloca i64
  %t6294 = alloca i64
  %t6289 = alloca i64
  %t6295 = alloca i64
  %t6298 = alloca i64
  %t6303 = alloca i64
  %t6305 = alloca i64
  %t6307 = alloca i64
  %t6308 = alloca i64
  %t6313 = alloca i64
  %t6321 = alloca i64
  %t6316 = alloca i64
  %t6322 = alloca i64
  %t6324 = alloca i64
  %t6327 = alloca i64
  %t6328 = alloca i64
  %t6332 = alloca i64
  %t6335 = alloca i64
  %t6337 = alloca i64
  store i64 %a158, ptr %t6258
  %r6259 = load i64, ptr %t6258
  store i64 %r6259, ptr %t6260
  %r6261 = load i64, ptr %t6260
  store i64 %r6261, ptr %t6262
  %r6263 = load i64, ptr %t6262
  store i64 %r6263, ptr %t6264
  store i64 0, ptr %t6265
  %r6266 = load i64, ptr %t6264
  %r6267 = load i64, ptr %t6265
  %r6268 = icmp eq i64 %r6266, %r6267
  %r6269 = zext i1 %r6268 to i64
  store i64 %r6269, ptr %t6270
  %r6271 = load i64, ptr %t6270
  %r6272 = icmp ne i64 %r6271, 0
  store i64 zeroinitializer, ptr %t6273
  br i1 %r6272, label %L6274, label %L6276
L6274:
  store i64 1, ptr %t6277
  %r6278 = load i64, ptr %t6277
  store i64 %r6278, ptr %t6262
  store i64 0, ptr %t6273
  br label %L6276
L6276:
  %r6279 = load i64, ptr %t6262
  store i64 %r6279, ptr %t6280
  store i64 0, ptr %t6281
  %r6282 = load i64, ptr %t6280
  %r6283 = load i64, ptr %t6281
  %r6284 = icmp slt i64 %r6282, %r6283
  %r6285 = zext i1 %r6284 to i64
  store i64 %r6285, ptr %t6286
  %r6287 = load i64, ptr %t6286
  %r6288 = icmp ne i64 %r6287, 0
  store i64 zeroinitializer, ptr %t6289
  br i1 %r6288, label %L6290, label %L6292
L6290:
  %r6293 = call i64 @rt_sv_fail()
  store i64 %r6293, ptr %t6294
  store i64 0, ptr %t6289
  br label %L6292
L6292:
  store i64 1, ptr %t6295
  %r6296 = load i64, ptr %t6295
  %r6297 = load i64, ptr %t6262
  store i64 %r6297, ptr %t6298
  %r6299 = load i64, ptr %t6298
  %r6300 = load i64, ptr %t6295
  %r6301 = load i64, ptr %t6298
  %r6302 = call i64 @calloc(i64 %r6300, i64 %r6301)
  store i64 %r6302, ptr %t6303
  %r6304 = load i64, ptr %t6303
  store i64 %r6304, ptr %t6305
  %r6306 = load i64, ptr %t6305
  store i64 %r6306, ptr %t6307
  store i64 0, ptr %t6308
  %r6309 = load i64, ptr %t6307
  %r6310 = load i64, ptr %t6308
  %r6311 = icmp eq i64 %r6309, %r6310
  %r6312 = zext i1 %r6311 to i64
  store i64 %r6312, ptr %t6313
  %r6314 = load i64, ptr %t6313
  %r6315 = icmp ne i64 %r6314, 0
  store i64 zeroinitializer, ptr %t6316
  br i1 %r6315, label %L6317, label %L6319
L6317:
  %r6320 = call i64 @rt_sv_fail()
  store i64 %r6320, ptr %t6321
  store i64 0, ptr %t6316
  br label %L6319
L6319:
  store i64 10, ptr %t6322
  %r6323 = load i64, ptr %t6322
  store i64 10, ptr %t6324
  %r6325 = load i64, ptr %t6324
  %r6326 = call i64 @rt_st(i64 %r6325)
  store i64 %r6326, ptr %t6327
  store i64 1, ptr %t6328
  %r6329 = load i64, ptr %t6327
  %r6330 = load i64, ptr %t6328
  %r6331 = call i64 @rt_wadd(i64 %r6329, i64 %r6330, i64 7)
  store i64 %r6331, ptr %t6332
  %r6333 = load i64, ptr %t6332
  %r6334 = call i64 @rt_set_st(i64 %r6323,i64 %r6333)
  store i64 %r6334, ptr %t6335
  %r6336 = load i64, ptr %t6305
  store i64 %r6336, ptr %t6337
  %r6338 = load i64, ptr %t6337
  ret i64 %r6338
}
define i64 @rt_raw_free(i64 %a159) {
entry:
  %t6339 = alloca i64
  %t6341 = alloca i64
  %t6344 = alloca i64
  %t6346 = alloca i64
  %t6349 = alloca i64
  %t6350 = alloca i64
  %t6354 = alloca i64
  %t6357 = alloca i64
  %t6358 = alloca i64
  store i64 %a159, ptr %t6339
  %r6340 = load i64, ptr %t6339
  store i64 %r6340, ptr %t6341
  %r6342 = load i64, ptr %t6341
  %r6343 = load i64, ptr %t6341
  call void @free(i64 %r6343)
  store i64 10, ptr %t6344
  %r6345 = load i64, ptr %t6344
  store i64 10, ptr %t6346
  %r6347 = load i64, ptr %t6346
  %r6348 = call i64 @rt_st(i64 %r6347)
  store i64 %r6348, ptr %t6349
  store i64 1, ptr %t6350
  %r6351 = load i64, ptr %t6349
  %r6352 = load i64, ptr %t6350
  %r6353 = call i64 @rt_wsub(i64 %r6351, i64 %r6352, i64 7)
  store i64 %r6353, ptr %t6354
  %r6355 = load i64, ptr %t6354
  %r6356 = call i64 @rt_set_st(i64 %r6345,i64 %r6355)
  store i64 %r6356, ptr %t6357
  store i64 0, ptr %t6358
  %r6359 = load i64, ptr %t6358
  ret i64 %r6359
}
define i64 @rt_raw_read8(i64 %a160) {
entry:
  %t6360 = alloca i64
  %t6362 = alloca i64
  %t6365 = alloca i64
  store i64 %a160, ptr %t6360
  %r6361 = load i64, ptr %t6360
  store i64 %r6361, ptr %t6362
  %r6363 = load i64, ptr %t6362
  %r6364 = call i64 @rt_peek8(i64 %r6363)
  store i64 %r6364, ptr %t6365
  %r6366 = load i64, ptr %t6365
  ret i64 %r6366
}
define i64 @rt_raw_write8(i64 %a161,i64 %a162) {
entry:
  %t6367 = alloca i64
  %t6368 = alloca i64
  %t6370 = alloca i64
  %t6373 = alloca i64
  %t6376 = alloca i64
  %t6377 = alloca i64
  store i64 %a161, ptr %t6367
  store i64 %a162, ptr %t6368
  %r6369 = load i64, ptr %t6367
  store i64 %r6369, ptr %t6370
  %r6371 = load i64, ptr %t6370
  %r6372 = load i64, ptr %t6368
  store i64 %r6372, ptr %t6373
  %r6374 = load i64, ptr %t6373
  %r6375 = call i64 @rt_poke8(i64 %r6371,i64 %r6374)
  store i64 %r6375, ptr %t6376
  store i64 0, ptr %t6377
  %r6378 = load i64, ptr %t6377
  ret i64 %r6378
}
define i64 @rt_raw_read64(i64 %a163) {
entry:
  %t6379 = alloca i64
  %t6381 = alloca i64
  %t6384 = alloca i64
  store i64 %a163, ptr %t6379
  %r6380 = load i64, ptr %t6379
  store i64 %r6380, ptr %t6381
  %r6382 = load i64, ptr %t6381
  %r6383 = call i64 @rt_peek(i64 %r6382)
  store i64 %r6383, ptr %t6384
  %r6385 = load i64, ptr %t6384
  ret i64 %r6385
}
define i64 @rt_raw_write64(i64 %a164,i64 %a165) {
entry:
  %t6386 = alloca i64
  %t6387 = alloca i64
  %t6389 = alloca i64
  %t6392 = alloca i64
  %t6395 = alloca i64
  %t6396 = alloca i64
  store i64 %a164, ptr %t6386
  store i64 %a165, ptr %t6387
  %r6388 = load i64, ptr %t6386
  store i64 %r6388, ptr %t6389
  %r6390 = load i64, ptr %t6389
  %r6391 = load i64, ptr %t6387
  store i64 %r6391, ptr %t6392
  %r6393 = load i64, ptr %t6392
  %r6394 = call i64 @rt_poke(i64 %r6390,i64 %r6393)
  store i64 %r6394, ptr %t6395
  store i64 0, ptr %t6396
  %r6397 = load i64, ptr %t6396
  ret i64 %r6397
}
define i64 @rt_raw_copy(i64 %a166,i64 %a167,i64 %a168) {
entry:
  %t6398 = alloca i64
  %t6399 = alloca i64
  %t6400 = alloca i64
  %t6402 = alloca i64
  %t6405 = alloca i64
  %t6408 = alloca i64
  %t6414 = alloca i64
  %t6415 = alloca i64
  store i64 %a166, ptr %t6398
  store i64 %a167, ptr %t6399
  store i64 %a168, ptr %t6400
  %r6401 = load i64, ptr %t6398
  store i64 %r6401, ptr %t6402
  %r6403 = load i64, ptr %t6402
  %r6404 = load i64, ptr %t6399
  store i64 %r6404, ptr %t6405
  %r6406 = load i64, ptr %t6405
  %r6407 = load i64, ptr %t6400
  store i64 %r6407, ptr %t6408
  %r6409 = load i64, ptr %t6408
  %r6410 = load i64, ptr %t6402
  %r6411 = load i64, ptr %t6405
  %r6412 = load i64, ptr %t6408
  %r6413 = call i64 @memmove(i64 %r6410, i64 %r6411, i64 %r6412)
  store i64 %r6413, ptr %t6414
  store i64 0, ptr %t6415
  %r6416 = load i64, ptr %t6415
  ret i64 %r6416
}
define i64 @rt_raw_string_addr(i64 %a169) {
entry:
  %t6417 = alloca i64
  %t6419 = alloca i64
  %t6422 = alloca i64
  %t6424 = alloca i64
  %t6427 = alloca i64
  %t6430 = alloca i64
  store i64 %a169, ptr %t6417
  %r6418 = load i64, ptr %t6417
  store i64 %r6418, ptr %t6419
  %r6420 = load i64, ptr %t6419
  %r6421 = call i64 @rt_sv_obj(i64 %r6420)
  store i64 %r6421, ptr %t6422
  %r6423 = load i64, ptr %t6422
  store i64 2, ptr %t6424
  %r6425 = load i64, ptr %t6424
  %r6426 = call i64 @rt_at(i64 %r6423,i64 %r6425)
  store i64 %r6426, ptr %t6427
  %r6428 = load i64, ptr %t6427
  %r6429 = call i64 @rt_peek(i64 %r6428)
  store i64 %r6429, ptr %t6430
  %r6431 = load i64, ptr %t6430
  ret i64 %r6431
}
define i64 @rt_raw_string_from(i64 %a170,i64 %a171) {
entry:
  %t6432 = alloca i64
  %t6433 = alloca i64
  %t6435 = alloca i64
  %t6436 = alloca i64
  %t6441 = alloca i64
  %t6449 = alloca i64
  %t6444 = alloca i64
  %t6451 = alloca i64
  %t6453 = alloca i64
  %t6455 = alloca i64
  %t6456 = alloca i64
  %t6461 = alloca i64
  %t6469 = alloca i64
  %t6472 = alloca i64
  %t6474 = alloca i64
  %t6476 = alloca i64
  %t6479 = alloca i64
  %t6482 = alloca i64
  %t6484 = alloca i64
  %t6486 = alloca i64
  %t6489 = alloca i64
  %t6492 = alloca i64
  %t6495 = alloca i64
  %t6498 = alloca i64
  %t6504 = alloca i64
  %t6506 = alloca i64
  %t6509 = alloca i64
  %t6512 = alloca i64
  %t6464 = alloca i64
  %t6514 = alloca i64
  store i64 %a170, ptr %t6432
  store i64 %a171, ptr %t6433
  %r6434 = load i64, ptr %t6433
  store i64 %r6434, ptr %t6435
  store i64 0, ptr %t6436
  %r6437 = load i64, ptr %t6435
  %r6438 = load i64, ptr %t6436
  %r6439 = icmp slt i64 %r6437, %r6438
  %r6440 = zext i1 %r6439 to i64
  store i64 %r6440, ptr %t6441
  %r6442 = load i64, ptr %t6441
  %r6443 = icmp ne i64 %r6442, 0
  store i64 zeroinitializer, ptr %t6444
  br i1 %r6443, label %L6445, label %L6447
L6445:
  %r6448 = call i64 @rt_sv_fail()
  store i64 %r6448, ptr %t6449
  store i64 0, ptr %t6444
  br label %L6447
L6447:
  %r6450 = call i64 @rt_str_new()
  store i64 %r6450, ptr %t6451
  %r6452 = load i64, ptr %t6451
  store i64 %r6452, ptr %t6453
  %r6454 = load i64, ptr %t6433
  store i64 %r6454, ptr %t6455
  store i64 0, ptr %t6456
  %r6457 = load i64, ptr %t6455
  %r6458 = load i64, ptr %t6456
  %r6459 = icmp ne i64 %r6457, %r6458
  %r6460 = zext i1 %r6459 to i64
  store i64 %r6460, ptr %t6461
  %r6462 = load i64, ptr %t6461
  %r6463 = icmp ne i64 %r6462, 0
  store i64 zeroinitializer, ptr %t6464
  br i1 %r6463, label %L6465, label %L6467
L6465:
  %r6468 = load i64, ptr %t6453
  store i64 %r6468, ptr %t6469
  %r6470 = load i64, ptr %t6469
  %r6471 = call i64 @rt_sv_obj(i64 %r6470)
  store i64 %r6471, ptr %t6472
  %r6473 = load i64, ptr %t6472
  store i64 %r6473, ptr %t6474
  %r6475 = load i64, ptr %t6474
  store i64 %r6475, ptr %t6476
  %r6477 = load i64, ptr %t6476
  %r6478 = load i64, ptr %t6433
  store i64 %r6478, ptr %t6479
  %r6480 = load i64, ptr %t6479
  %r6481 = call i64 @rt_s_reserve(i64 %r6477,i64 %r6480)
  store i64 %r6481, ptr %t6482
  %r6483 = load i64, ptr %t6474
  store i64 %r6483, ptr %t6484
  %r6485 = load i64, ptr %t6484
  store i64 2, ptr %t6486
  %r6487 = load i64, ptr %t6486
  %r6488 = call i64 @rt_at(i64 %r6485,i64 %r6487)
  store i64 %r6488, ptr %t6489
  %r6490 = load i64, ptr %t6489
  %r6491 = call i64 @rt_peek(i64 %r6490)
  store i64 %r6491, ptr %t6492
  %r6493 = load i64, ptr %t6492
  %r6494 = load i64, ptr %t6432
  store i64 %r6494, ptr %t6495
  %r6496 = load i64, ptr %t6495
  %r6497 = load i64, ptr %t6433
  store i64 %r6497, ptr %t6498
  %r6499 = load i64, ptr %t6498
  %r6500 = load i64, ptr %t6492
  %r6501 = load i64, ptr %t6495
  %r6502 = load i64, ptr %t6498
  %r6503 = call i64 @memcpy(i64 %r6500, i64 %r6501, i64 %r6502)
  store i64 %r6503, ptr %t6504
  %r6505 = load i64, ptr %t6474
  store i64 %r6505, ptr %t6506
  %r6507 = load i64, ptr %t6506
  %r6508 = load i64, ptr %t6433
  store i64 %r6508, ptr %t6509
  %r6510 = load i64, ptr %t6509
  %r6511 = call i64 @rt_poke(i64 %r6507,i64 %r6510)
  store i64 %r6511, ptr %t6512
  store i64 0, ptr %t6464
  br label %L6467
L6467:
  %r6513 = load i64, ptr %t6453
  store i64 %r6513, ptr %t6514
  %r6515 = load i64, ptr %t6514
  ret i64 %r6515
}
define i64 @rt_fn_copy(i64 %a172) {
entry:
  %t6516 = alloca i64
  %t6518 = alloca i64
  %t6519 = alloca i64
  %t6524 = alloca i64
  %t6526 = alloca i64
  %t6532 = alloca i64
  %t6533 = alloca i64
  %t6538 = alloca i64
  %t6547 = alloca i64
  %t6542 = alloca i64
  %t6551 = alloca i64
  %t6552 = alloca i64
  %t6556 = alloca i64
  %t6559 = alloca i64
  %t6560 = alloca i64
  %t6564 = alloca i64
  %t6567 = alloca i64
  %t6568 = alloca i64
  %t6572 = alloca i64
  %t6575 = alloca i64
  %t6577 = alloca i64
  store i64 %a172, ptr %t6516
  %r6517 = load i64, ptr %t6516
  store i64 %r6517, ptr %t6518
  store i64 0, ptr %t6519
  %r6520 = load i64, ptr %t6518
  %r6521 = load i64, ptr %t6519
  %r6522 = icmp eq i64 %r6520, %r6521
  %r6523 = zext i1 %r6522 to i64
  store i64 %r6523, ptr %t6524
  %r6525 = load i64, ptr %t6524
  store i64 %r6525, ptr %t6526
  %r6527 = load i64, ptr %t6526
  %r6528 = icmp ne i64 %r6527, 0
  br i1 %r6528, label %L6530, label %L6529
L6529:
  %r6531 = load i64, ptr %t6516
  store i64 %r6531, ptr %t6532
  store i64 -1, ptr %t6533
  %r6534 = load i64, ptr %t6532
  %r6535 = load i64, ptr %t6533
  %r6536 = icmp eq i64 %r6534, %r6535
  %r6537 = zext i1 %r6536 to i64
  store i64 %r6537, ptr %t6538
  %r6539 = load i64, ptr %t6538
  store i64 %r6539, ptr %t6526
  br label %L6530
L6530:
  %r6540 = load i64, ptr %t6526
  %r6541 = icmp ne i64 %r6540, 0
  store i64 zeroinitializer, ptr %t6542
  br i1 %r6541, label %L6543, label %L6545
L6543:
  %r6546 = load i64, ptr %t6516
  store i64 %r6546, ptr %t6547
  %r6548 = load i64, ptr %t6547
  ret i64 %r6548
L6549:
  store i64 0, ptr %t6542
  br label %L6545
L6545:
  %r6550 = load i64, ptr %t6516
  store i64 %r6550, ptr %t6551
  store i64 8, ptr %t6552
  %r6553 = load i64, ptr %t6551
  %r6554 = load i64, ptr %t6552
  %r6555 = call i64 @rt_wadd(i64 %r6553, i64 %r6554, i64 7)
  store i64 %r6555, ptr %t6556
  %r6557 = load i64, ptr %t6556
  %r6558 = load i64, ptr %t6516
  store i64 %r6558, ptr %t6559
  store i64 8, ptr %t6560
  %r6561 = load i64, ptr %t6559
  %r6562 = load i64, ptr %t6560
  %r6563 = call i64 @rt_wadd(i64 %r6561, i64 %r6562, i64 7)
  store i64 %r6563, ptr %t6564
  %r6565 = load i64, ptr %t6564
  %r6566 = call i64 @rt_peek(i64 %r6565)
  store i64 %r6566, ptr %t6567
  store i64 1, ptr %t6568
  %r6569 = load i64, ptr %t6567
  %r6570 = load i64, ptr %t6568
  %r6571 = call i64 @rt_wadd(i64 %r6569, i64 %r6570, i64 7)
  store i64 %r6571, ptr %t6572
  %r6573 = load i64, ptr %t6572
  %r6574 = call i64 @rt_poke(i64 %r6557,i64 %r6573)
  store i64 %r6574, ptr %t6575
  %r6576 = load i64, ptr %t6516
  store i64 %r6576, ptr %t6577
  %r6578 = load i64, ptr %t6577
  ret i64 %r6578
}
define i64 @rt_fn_free(i64 %a173) {
entry:
  %t6579 = alloca i64
  %t6581 = alloca i64
  %t6582 = alloca i64
  %t6587 = alloca i64
  %t6589 = alloca i64
  %t6595 = alloca i64
  %t6596 = alloca i64
  %t6601 = alloca i64
  %t6609 = alloca i64
  %t6605 = alloca i64
  %t6613 = alloca i64
  %t6614 = alloca i64
  %t6618 = alloca i64
  %t6621 = alloca i64
  %t6622 = alloca i64
  %t6626 = alloca i64
  %t6628 = alloca i64
  %t6630 = alloca i64
  %t6631 = alloca i64
  %t6636 = alloca i64
  %t6644 = alloca i64
  %t6645 = alloca i64
  %t6649 = alloca i64
  %t6652 = alloca i64
  %t6655 = alloca i64
  %t6656 = alloca i64
  %t6639 = alloca i64
  %t6660 = alloca i64
  %t6661 = alloca i64
  %t6665 = alloca i64
  %t6668 = alloca i64
  %t6670 = alloca i64
  %t6672 = alloca i64
  %t6673 = alloca i64
  %t6678 = alloca i64
  %t6686 = alloca i64
  %t6689 = alloca i64
  %t6691 = alloca i64
  %t6681 = alloca i64
  %t6697 = alloca i64
  %t6700 = alloca i64
  store i64 %a173, ptr %t6579
  %r6580 = load i64, ptr %t6579
  store i64 %r6580, ptr %t6581
  store i64 0, ptr %t6582
  %r6583 = load i64, ptr %t6581
  %r6584 = load i64, ptr %t6582
  %r6585 = icmp eq i64 %r6583, %r6584
  %r6586 = zext i1 %r6585 to i64
  store i64 %r6586, ptr %t6587
  %r6588 = load i64, ptr %t6587
  store i64 %r6588, ptr %t6589
  %r6590 = load i64, ptr %t6589
  %r6591 = icmp ne i64 %r6590, 0
  br i1 %r6591, label %L6593, label %L6592
L6592:
  %r6594 = load i64, ptr %t6579
  store i64 %r6594, ptr %t6595
  store i64 -1, ptr %t6596
  %r6597 = load i64, ptr %t6595
  %r6598 = load i64, ptr %t6596
  %r6599 = icmp eq i64 %r6597, %r6598
  %r6600 = zext i1 %r6599 to i64
  store i64 %r6600, ptr %t6601
  %r6602 = load i64, ptr %t6601
  store i64 %r6602, ptr %t6589
  br label %L6593
L6593:
  %r6603 = load i64, ptr %t6589
  %r6604 = icmp ne i64 %r6603, 0
  store i64 zeroinitializer, ptr %t6605
  br i1 %r6604, label %L6606, label %L6608
L6606:
  store i64 0, ptr %t6609
  %r6610 = load i64, ptr %t6609
  ret i64 %r6610
L6611:
  store i64 0, ptr %t6605
  br label %L6608
L6608:
  %r6612 = load i64, ptr %t6579
  store i64 %r6612, ptr %t6613
  store i64 8, ptr %t6614
  %r6615 = load i64, ptr %t6613
  %r6616 = load i64, ptr %t6614
  %r6617 = call i64 @rt_wadd(i64 %r6615, i64 %r6616, i64 7)
  store i64 %r6617, ptr %t6618
  %r6619 = load i64, ptr %t6618
  %r6620 = call i64 @rt_peek(i64 %r6619)
  store i64 %r6620, ptr %t6621
  store i64 1, ptr %t6622
  %r6623 = load i64, ptr %t6621
  %r6624 = load i64, ptr %t6622
  %r6625 = call i64 @rt_wsub(i64 %r6623, i64 %r6624, i64 7)
  store i64 %r6625, ptr %t6626
  %r6627 = load i64, ptr %t6626
  store i64 %r6627, ptr %t6628
  %r6629 = load i64, ptr %t6628
  store i64 %r6629, ptr %t6630
  store i64 0, ptr %t6631
  %r6632 = load i64, ptr %t6630
  %r6633 = load i64, ptr %t6631
  %r6634 = icmp sgt i64 %r6632, %r6633
  %r6635 = zext i1 %r6634 to i64
  store i64 %r6635, ptr %t6636
  %r6637 = load i64, ptr %t6636
  %r6638 = icmp ne i64 %r6637, 0
  store i64 zeroinitializer, ptr %t6639
  br i1 %r6638, label %L6640, label %L6642
L6640:
  %r6643 = load i64, ptr %t6579
  store i64 %r6643, ptr %t6644
  store i64 8, ptr %t6645
  %r6646 = load i64, ptr %t6644
  %r6647 = load i64, ptr %t6645
  %r6648 = call i64 @rt_wadd(i64 %r6646, i64 %r6647, i64 7)
  store i64 %r6648, ptr %t6649
  %r6650 = load i64, ptr %t6649
  %r6651 = load i64, ptr %t6628
  store i64 %r6651, ptr %t6652
  %r6653 = load i64, ptr %t6652
  %r6654 = call i64 @rt_poke(i64 %r6650,i64 %r6653)
  store i64 %r6654, ptr %t6655
  store i64 0, ptr %t6656
  %r6657 = load i64, ptr %t6656
  ret i64 %r6657
L6658:
  store i64 0, ptr %t6639
  br label %L6642
L6642:
  %r6659 = load i64, ptr %t6579
  store i64 %r6659, ptr %t6660
  store i64 16, ptr %t6661
  %r6662 = load i64, ptr %t6660
  %r6663 = load i64, ptr %t6661
  %r6664 = call i64 @rt_wadd(i64 %r6662, i64 %r6663, i64 7)
  store i64 %r6664, ptr %t6665
  %r6666 = load i64, ptr %t6665
  %r6667 = call i64 @rt_peek(i64 %r6666)
  store i64 %r6667, ptr %t6668
  %r6669 = load i64, ptr %t6668
  store i64 %r6669, ptr %t6670
  %r6671 = load i64, ptr %t6670
  store i64 %r6671, ptr %t6672
  store i64 0, ptr %t6673
  %r6674 = load i64, ptr %t6672
  %r6675 = load i64, ptr %t6673
  %r6676 = icmp ne i64 %r6674, %r6675
  %r6677 = zext i1 %r6676 to i64
  store i64 %r6677, ptr %t6678
  %r6679 = load i64, ptr %t6678
  %r6680 = icmp ne i64 %r6679, 0
  store i64 zeroinitializer, ptr %t6681
  br i1 %r6680, label %L6682, label %L6684
L6682:
  %r6685 = load i64, ptr %t6670
  store i64 %r6685, ptr %t6686
  %r6687 = load i64, ptr %t6686
  %r6688 = load i64, ptr %t6579
  store i64 %r6688, ptr %t6689
  %r6690 = load i64, ptr %t6689
  store i64 0, ptr %t6691
  %r6692 = load i64, ptr %t6691
  %r6693 = load i64, ptr %t6686
  %r6694 = load i64, ptr %t6689
  %r6695 = load i64, ptr %t6691
  call void @tr_call2v(i64 %r6693, i64 %r6694, i64 %r6695)
  store i64 0, ptr %t6681
  br label %L6684
L6684:
  %r6696 = load i64, ptr %t6579
  store i64 %r6696, ptr %t6697
  %r6698 = load i64, ptr %t6697
  %r6699 = call i64 @rt_box_free(i64 %r6698)
  store i64 %r6699, ptr %t6700
  %r6701 = load i64, ptr %t6700
  ret i64 %r6701
}
define i64 @rt_set_hooks(i64 %a174,i64 %a175) {
entry:
  %t6702 = alloca i64
  %t6703 = alloca i64
  %t6704 = alloca i64
  %t6707 = alloca i64
  %t6710 = alloca i64
  %t6711 = alloca i64
  %t6714 = alloca i64
  %t6717 = alloca i64
  store i64 %a174, ptr %t6702
  store i64 %a175, ptr %t6703
  store i64 11, ptr %t6704
  %r6705 = load i64, ptr %t6704
  %r6706 = load i64, ptr %t6702
  store i64 %r6706, ptr %t6707
  %r6708 = load i64, ptr %t6707
  %r6709 = call i64 @rt_set_st(i64 %r6705,i64 %r6708)
  store i64 %r6709, ptr %t6710
  store i64 12, ptr %t6711
  %r6712 = load i64, ptr %t6711
  %r6713 = load i64, ptr %t6703
  store i64 %r6713, ptr %t6714
  %r6715 = load i64, ptr %t6714
  %r6716 = call i64 @rt_set_st(i64 %r6712,i64 %r6715)
  store i64 %r6716, ptr %t6717
  ret i64 0
}
define i64 @rt_export_enter(i64 %a176,i64 %a177) {
entry:
  %t6718 = alloca i64
  %t6719 = alloca i64
  %t6720 = alloca i64
  %t6723 = alloca i64
  %t6724 = alloca i64
  %t6729 = alloca i64
  %t6736 = alloca i64
  %t6732 = alloca i64
  %t6740 = alloca i64
  %t6743 = alloca i64
  %t6746 = alloca i64
  %t6747 = alloca i64
  store i64 %a176, ptr %t6718
  store i64 %a177, ptr %t6719
  store i64 11, ptr %t6720
  %r6721 = load i64, ptr %t6720
  %r6722 = call i64 @rt_st(i64 %r6721)
  store i64 %r6722, ptr %t6723
  store i64 0, ptr %t6724
  %r6725 = load i64, ptr %t6723
  %r6726 = load i64, ptr %t6724
  %r6727 = icmp ne i64 %r6725, %r6726
  %r6728 = zext i1 %r6727 to i64
  store i64 %r6728, ptr %t6729
  %r6730 = load i64, ptr %t6729
  %r6731 = icmp ne i64 %r6730, 0
  store i64 zeroinitializer, ptr %t6732
  br i1 %r6731, label %L6733, label %L6735
L6733:
  store i64 0, ptr %t6736
  %r6737 = load i64, ptr %t6736
  ret i64 %r6737
L6738:
  store i64 0, ptr %t6732
  br label %L6735
L6735:
  %r6739 = load i64, ptr %t6718
  store i64 %r6739, ptr %t6740
  %r6741 = load i64, ptr %t6740
  %r6742 = load i64, ptr %t6719
  store i64 %r6742, ptr %t6743
  %r6744 = load i64, ptr %t6743
  %r6745 = call i64 @rt_set_hooks(i64 %r6741,i64 %r6744)
  store i64 %r6745, ptr %t6746
  store i64 1, ptr %t6747
  %r6748 = load i64, ptr %t6747
  ret i64 %r6748
}
define i64 @rt_export_leave(i64 %a178) {
entry:
  %t6749 = alloca i64
  %t6751 = alloca i64
  %t6752 = alloca i64
  %t6757 = alloca i64
  %t6760 = alloca i64
  %t6765 = alloca i64
  %t6768 = alloca i64
  %t6769 = alloca i64
  %t6774 = alloca i64
  %t6776 = alloca i64
  %t6781 = alloca i64
  %t6784 = alloca i64
  %t6785 = alloca i64
  %t6790 = alloca i64
  %t6793 = alloca i64
  %t6798 = alloca i64
  %t6801 = alloca i64
  %t6802 = alloca i64
  %t6807 = alloca i64
  %t6816 = alloca i64
  %t6818 = alloca i64
  %t6820 = alloca i64
  %t6821 = alloca i64
  %t6826 = alloca i64
  %t6834 = alloca i64
  %t6829 = alloca i64
  %t6811 = alloca i64
  %t6837 = alloca i64
  %t6838 = alloca i64
  %t6840 = alloca i64
  %t6845 = alloca i64
  %t6846 = alloca i64
  %t6851 = alloca i64
  %t6855 = alloca i64
  %t6857 = alloca i64
  %t6860 = alloca i64
  %t6861 = alloca i64
  %t6865 = alloca i64
  store i64 %a178, ptr %t6749
  %r6750 = load i64, ptr %t6749
  store i64 %r6750, ptr %t6751
  store i64 0, ptr %t6752
  %r6753 = load i64, ptr %t6751
  %r6754 = load i64, ptr %t6752
  %r6755 = icmp eq i64 %r6753, %r6754
  %r6756 = zext i1 %r6755 to i64
  store i64 %r6756, ptr %t6757
  %r6758 = load i64, ptr %t6757
  %r6759 = icmp ne i64 %r6758, 0
  store i64 zeroinitializer, ptr %t6760
  br i1 %r6759, label %L6761, label %L6763
L6761:
  ret i64 0
L6764:
  store i64 0, ptr %t6760
  br label %L6763
L6763:
  store i64 4, ptr %t6765
  %r6766 = load i64, ptr %t6765
  %r6767 = call i64 @rt_st(i64 %r6766)
  store i64 %r6767, ptr %t6768
  store i64 0, ptr %t6769
  %r6770 = load i64, ptr %t6768
  %r6771 = load i64, ptr %t6769
  %r6772 = icmp ne i64 %r6770, %r6771
  %r6773 = zext i1 %r6772 to i64
  store i64 %r6773, ptr %t6774
  %r6775 = load i64, ptr %t6774
  store i64 %r6775, ptr %t6776
  %r6777 = load i64, ptr %t6776
  %r6778 = icmp ne i64 %r6777, 0
  br i1 %r6778, label %L6780, label %L6779
L6779:
  store i64 9, ptr %t6781
  %r6782 = load i64, ptr %t6781
  %r6783 = call i64 @rt_st(i64 %r6782)
  store i64 %r6783, ptr %t6784
  store i64 0, ptr %t6785
  %r6786 = load i64, ptr %t6784
  %r6787 = load i64, ptr %t6785
  %r6788 = icmp ne i64 %r6786, %r6787
  %r6789 = zext i1 %r6788 to i64
  store i64 %r6789, ptr %t6790
  %r6791 = load i64, ptr %t6790
  store i64 %r6791, ptr %t6776
  br label %L6780
L6780:
  %r6792 = load i64, ptr %t6776
  store i64 %r6792, ptr %t6793
  %r6794 = load i64, ptr %t6793
  %r6795 = icmp ne i64 %r6794, 0
  br i1 %r6795, label %L6797, label %L6796
L6796:
  store i64 10, ptr %t6798
  %r6799 = load i64, ptr %t6798
  %r6800 = call i64 @rt_st(i64 %r6799)
  store i64 %r6800, ptr %t6801
  store i64 0, ptr %t6802
  %r6803 = load i64, ptr %t6801
  %r6804 = load i64, ptr %t6802
  %r6805 = icmp ne i64 %r6803, %r6804
  %r6806 = zext i1 %r6805 to i64
  store i64 %r6806, ptr %t6807
  %r6808 = load i64, ptr %t6807
  store i64 %r6808, ptr %t6793
  br label %L6797
L6797:
  %r6809 = load i64, ptr %t6793
  %r6810 = icmp ne i64 %r6809, 0
  store i64 zeroinitializer, ptr %t6811
  br i1 %r6810, label %L6812, label %L6814
L6812:
  %r6815 = call i64 @tr_stats_wanted()
  store i64 %r6815, ptr %t6816
  %r6817 = load i64, ptr %t6816
  store i64 %r6817, ptr %t6818
  %r6819 = load i64, ptr %t6818
  store i64 %r6819, ptr %t6820
  store i64 0, ptr %t6821
  %r6822 = load i64, ptr %t6820
  %r6823 = load i64, ptr %t6821
  %r6824 = icmp ne i64 %r6822, %r6823
  %r6825 = zext i1 %r6824 to i64
  store i64 %r6825, ptr %t6826
  %r6827 = load i64, ptr %t6826
  %r6828 = icmp ne i64 %r6827, 0
  store i64 zeroinitializer, ptr %t6829
  br i1 %r6828, label %L6830, label %L6832
L6830:
  %r6833 = call i64 @rt_report_leak()
  store i64 %r6833, ptr %t6834
  store i64 0, ptr %t6829
  br label %L6832
L6832:
  %r6835 = load i64, ptr %t6829
  store i64 %r6835, ptr %t6811
  br label %L6814
L6814:
  %r6836 = call i64 @rt_free_tables()
  store i64 %r6836, ptr %t6837
  store i64 0, ptr %t6838
  %r6839 = load i64, ptr %t6838
  store i64 %r6839, ptr %t6840
  br label %L6841
L6841:
  %r6844 = load i64, ptr %t6840
  store i64 %r6844, ptr %t6845
  store i64 16, ptr %t6846
  %r6847 = load i64, ptr %t6845
  %r6848 = load i64, ptr %t6846
  %r6849 = icmp slt i64 %r6847, %r6848
  %r6850 = zext i1 %r6849 to i64
  store i64 %r6850, ptr %t6851
  %r6852 = load i64, ptr %t6851
  %r6853 = icmp ne i64 %r6852, 0
  br i1 %r6853, label %L6842, label %L6843
L6842:
  %r6854 = load i64, ptr %t6840
  store i64 %r6854, ptr %t6855
  %r6856 = load i64, ptr %t6855
  store i64 0, ptr %t6857
  %r6858 = load i64, ptr %t6857
  %r6859 = call i64 @rt_set_st(i64 %r6856,i64 %r6858)
  store i64 %r6859, ptr %t6860
  store i64 1, ptr %t6861
  %r6862 = load i64, ptr %t6840
  %r6863 = load i64, ptr %t6861
  %r6864 = call i64 @rt_wadd(i64 %r6862, i64 %r6863, i64 7)
  store i64 %r6864, ptr %t6865
  %r6866 = load i64, ptr %t6865
  store i64 %r6866, ptr %t6840
  br label %L6841
L6843:
  ret i64 0
}
define i64 @rt_runtime_init() {
entry:
  %t6868 = alloca i64
  %t6870 = alloca i64
  %t6872 = alloca i64
  %t6873 = alloca i64
  %t6878 = alloca i64
  %t6885 = alloca i64
  %t6887 = alloca i64
  %t6890 = alloca i64
  %t6891 = alloca i64
  %t6893 = alloca i64
  %t6896 = alloca i64
  %t6881 = alloca i64
  %r6867 = call i64 @tr_stats_wanted()
  store i64 %r6867, ptr %t6868
  %r6869 = load i64, ptr %t6868
  store i64 %r6869, ptr %t6870
  %r6871 = load i64, ptr %t6870
  store i64 %r6871, ptr %t6872
  store i64 0, ptr %t6873
  %r6874 = load i64, ptr %t6872
  %r6875 = load i64, ptr %t6873
  %r6876 = icmp ne i64 %r6874, %r6875
  %r6877 = zext i1 %r6876 to i64
  store i64 %r6877, ptr %t6878
  %r6879 = load i64, ptr %t6878
  %r6880 = icmp ne i64 %r6879, 0
  store i64 zeroinitializer, ptr %t6881
  br i1 %r6880, label %L6882, label %L6884
L6882:
  store i64 13, ptr %t6885
  %r6886 = load i64, ptr %t6885
  store i64 1, ptr %t6887
  %r6888 = load i64, ptr %t6887
  %r6889 = call i64 @rt_set_st(i64 %r6886,i64 %r6888)
  store i64 %r6889, ptr %t6890
  store i64 3, ptr %t6891
  %r6892 = load i64, ptr %t6891
  store i64 1, ptr %t6893
  %r6894 = load i64, ptr %t6893
  %r6895 = call i64 @rt_set_shared(i64 %r6892,i64 %r6894)
  store i64 %r6895, ptr %t6896
  call void @tr_at_exit()
  store i64 0, ptr %t6881
  br label %L6884
L6884:
  %r6897 = load i64, ptr %t6881
  ret i64 %r6897
}
define i64 @rt_set_stats(i64 %a179) {
entry:
  %t6898 = alloca i64
  %t6899 = alloca i64
  %t6902 = alloca i64
  %t6905 = alloca i64
  store i64 %a179, ptr %t6898
  store i64 13, ptr %t6899
  %r6900 = load i64, ptr %t6899
  %r6901 = load i64, ptr %t6898
  store i64 %r6901, ptr %t6902
  %r6903 = load i64, ptr %t6902
  %r6904 = call i64 @rt_set_st(i64 %r6900,i64 %r6903)
  store i64 %r6904, ptr %t6905
  ret i64 0
}
define i64 @rt_runtime_finish() {
entry:
  %t6906 = alloca i64
  %t6909 = alloca i64
  %t6910 = alloca i64
  %t6915 = alloca i64
  %t6918 = alloca i64
  %t6924 = alloca i64
  %t6925 = alloca i64
  %t6928 = alloca i64
  %t6931 = alloca i64
  %t6933 = alloca i64
  %t6934 = alloca i64
  %t6937 = alloca i64
  %t6940 = alloca i64
  %t6942 = alloca i64
  %t6943 = alloca i64
  %t6946 = alloca i64
  %t6949 = alloca i64
  %t6951 = alloca i64
  %t6952 = alloca i64
  %t6955 = alloca i64
  %t6958 = alloca i64
  %t6960 = alloca i64
  %t6961 = alloca i64
  %t6964 = alloca i64
  %t6967 = alloca i64
  %t6968 = alloca i64
  %t6971 = alloca i64
  store i64 13, ptr %t6906
  %r6907 = load i64, ptr %t6906
  %r6908 = call i64 @rt_st(i64 %r6907)
  store i64 %r6908, ptr %t6909
  store i64 0, ptr %t6910
  %r6911 = load i64, ptr %t6909
  %r6912 = load i64, ptr %t6910
  %r6913 = icmp eq i64 %r6911, %r6912
  %r6914 = zext i1 %r6913 to i64
  store i64 %r6914, ptr %t6915
  %r6916 = load i64, ptr %t6915
  %r6917 = icmp ne i64 %r6916, 0
  store i64 zeroinitializer, ptr %t6918
  br i1 %r6917, label %L6919, label %L6921
L6919:
  ret i64 0
L6922:
  store i64 0, ptr %t6918
  br label %L6921
L6921:
  %r6923 = call i64 @rt_m_stats_a()
  store i64 %r6923, ptr %t6924
  store i64 4, ptr %t6925
  %r6926 = load i64, ptr %t6925
  %r6927 = call i64 @rt_st(i64 %r6926)
  store i64 %r6927, ptr %t6928
  %r6929 = load i64, ptr %t6928
  %r6930 = call i64 @rt_err_int(i64 %r6929)
  store i64 %r6930, ptr %t6931
  %r6932 = call i64 @rt_m_stats_b()
  store i64 %r6932, ptr %t6933
  store i64 9, ptr %t6934
  %r6935 = load i64, ptr %t6934
  %r6936 = call i64 @rt_st(i64 %r6935)
  store i64 %r6936, ptr %t6937
  %r6938 = load i64, ptr %t6937
  %r6939 = call i64 @rt_err_int(i64 %r6938)
  store i64 %r6939, ptr %t6940
  %r6941 = call i64 @rt_m_stats_c()
  store i64 %r6941, ptr %t6942
  store i64 10, ptr %t6943
  %r6944 = load i64, ptr %t6943
  %r6945 = call i64 @rt_st(i64 %r6944)
  store i64 %r6945, ptr %t6946
  %r6947 = load i64, ptr %t6946
  %r6948 = call i64 @rt_err_int(i64 %r6947)
  store i64 %r6948, ptr %t6949
  %r6950 = call i64 @rt_m_stats_d()
  store i64 %r6950, ptr %t6951
  store i64 1, ptr %t6952
  %r6953 = load i64, ptr %t6952
  %r6954 = call i64 @rt_st(i64 %r6953)
  store i64 %r6954, ptr %t6955
  %r6956 = load i64, ptr %t6955
  %r6957 = call i64 @rt_err_int(i64 %r6956)
  store i64 %r6957, ptr %t6958
  %r6959 = call i64 @rt_m_stats_b()
  store i64 %r6959, ptr %t6960
  store i64 6, ptr %t6961
  %r6962 = load i64, ptr %t6961
  %r6963 = call i64 @rt_st(i64 %r6962)
  store i64 %r6963, ptr %t6964
  %r6965 = load i64, ptr %t6964
  %r6966 = call i64 @rt_err_int(i64 %r6965)
  store i64 %r6966, ptr %t6967
  store i64 10, ptr %t6968
  %r6969 = load i64, ptr %t6968
  %r6970 = call i64 @rt_err(i64 %r6969)
  store i64 %r6970, ptr %t6971
  ret i64 0
}
define i64 @rt_m_task_args() {
entry:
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
  %t7068 = alloca i64
  %t7071 = alloca i64
  %t7072 = alloca i64
  %t7075 = alloca i64
  %t7076 = alloca i64
  %t7079 = alloca i64
  store i64 105, ptr %t6972
  %r6973 = load i64, ptr %t6972
  %r6974 = call i64 @rt_err(i64 %r6973)
  store i64 %r6974, ptr %t6975
  store i64 110, ptr %t6976
  %r6977 = load i64, ptr %t6976
  %r6978 = call i64 @rt_err(i64 %r6977)
  store i64 %r6978, ptr %t6979
  store i64 118, ptr %t6980
  %r6981 = load i64, ptr %t6980
  %r6982 = call i64 @rt_err(i64 %r6981)
  store i64 %r6982, ptr %t6983
  store i64 97, ptr %t6984
  %r6985 = load i64, ptr %t6984
  %r6986 = call i64 @rt_err(i64 %r6985)
  store i64 %r6986, ptr %t6987
  store i64 108, ptr %t6988
  %r6989 = load i64, ptr %t6988
  %r6990 = call i64 @rt_err(i64 %r6989)
  store i64 %r6990, ptr %t6991
  store i64 105, ptr %t6992
  %r6993 = load i64, ptr %t6992
  %r6994 = call i64 @rt_err(i64 %r6993)
  store i64 %r6994, ptr %t6995
  store i64 100, ptr %t6996
  %r6997 = load i64, ptr %t6996
  %r6998 = call i64 @rt_err(i64 %r6997)
  store i64 %r6998, ptr %t6999
  store i64 32, ptr %t7000
  %r7001 = load i64, ptr %t7000
  %r7002 = call i64 @rt_err(i64 %r7001)
  store i64 %r7002, ptr %t7003
  store i64 116, ptr %t7004
  %r7005 = load i64, ptr %t7004
  %r7006 = call i64 @rt_err(i64 %r7005)
  store i64 %r7006, ptr %t7007
  store i64 97, ptr %t7008
  %r7009 = load i64, ptr %t7008
  %r7010 = call i64 @rt_err(i64 %r7009)
  store i64 %r7010, ptr %t7011
  store i64 115, ptr %t7012
  %r7013 = load i64, ptr %t7012
  %r7014 = call i64 @rt_err(i64 %r7013)
  store i64 %r7014, ptr %t7015
  store i64 107, ptr %t7016
  %r7017 = load i64, ptr %t7016
  %r7018 = call i64 @rt_err(i64 %r7017)
  store i64 %r7018, ptr %t7019
  store i64 32, ptr %t7020
  %r7021 = load i64, ptr %t7020
  %r7022 = call i64 @rt_err(i64 %r7021)
  store i64 %r7022, ptr %t7023
  store i64 97, ptr %t7024
  %r7025 = load i64, ptr %t7024
  %r7026 = call i64 @rt_err(i64 %r7025)
  store i64 %r7026, ptr %t7027
  store i64 114, ptr %t7028
  %r7029 = load i64, ptr %t7028
  %r7030 = call i64 @rt_err(i64 %r7029)
  store i64 %r7030, ptr %t7031
  store i64 103, ptr %t7032
  %r7033 = load i64, ptr %t7032
  %r7034 = call i64 @rt_err(i64 %r7033)
  store i64 %r7034, ptr %t7035
  store i64 117, ptr %t7036
  %r7037 = load i64, ptr %t7036
  %r7038 = call i64 @rt_err(i64 %r7037)
  store i64 %r7038, ptr %t7039
  store i64 109, ptr %t7040
  %r7041 = load i64, ptr %t7040
  %r7042 = call i64 @rt_err(i64 %r7041)
  store i64 %r7042, ptr %t7043
  store i64 101, ptr %t7044
  %r7045 = load i64, ptr %t7044
  %r7046 = call i64 @rt_err(i64 %r7045)
  store i64 %r7046, ptr %t7047
  store i64 110, ptr %t7048
  %r7049 = load i64, ptr %t7048
  %r7050 = call i64 @rt_err(i64 %r7049)
  store i64 %r7050, ptr %t7051
  store i64 116, ptr %t7052
  %r7053 = load i64, ptr %t7052
  %r7054 = call i64 @rt_err(i64 %r7053)
  store i64 %r7054, ptr %t7055
  store i64 32, ptr %t7056
  %r7057 = load i64, ptr %t7056
  %r7058 = call i64 @rt_err(i64 %r7057)
  store i64 %r7058, ptr %t7059
  store i64 97, ptr %t7060
  %r7061 = load i64, ptr %t7060
  %r7062 = call i64 @rt_err(i64 %r7061)
  store i64 %r7062, ptr %t7063
  store i64 114, ptr %t7064
  %r7065 = load i64, ptr %t7064
  %r7066 = call i64 @rt_err(i64 %r7065)
  store i64 %r7066, ptr %t7067
  store i64 114, ptr %t7068
  %r7069 = load i64, ptr %t7068
  %r7070 = call i64 @rt_err(i64 %r7069)
  store i64 %r7070, ptr %t7071
  store i64 97, ptr %t7072
  %r7073 = load i64, ptr %t7072
  %r7074 = call i64 @rt_err(i64 %r7073)
  store i64 %r7074, ptr %t7075
  store i64 121, ptr %t7076
  %r7077 = load i64, ptr %t7076
  %r7078 = call i64 @rt_err(i64 %r7077)
  store i64 %r7078, ptr %t7079
  ret i64 0
}
define i64 @rt_m_task_alloc() {
entry:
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
  store i64 116, ptr %t7080
  %r7081 = load i64, ptr %t7080
  %r7082 = call i64 @rt_err(i64 %r7081)
  store i64 %r7082, ptr %t7083
  store i64 97, ptr %t7084
  %r7085 = load i64, ptr %t7084
  %r7086 = call i64 @rt_err(i64 %r7085)
  store i64 %r7086, ptr %t7087
  store i64 115, ptr %t7088
  %r7089 = load i64, ptr %t7088
  %r7090 = call i64 @rt_err(i64 %r7089)
  store i64 %r7090, ptr %t7091
  store i64 107, ptr %t7092
  %r7093 = load i64, ptr %t7092
  %r7094 = call i64 @rt_err(i64 %r7093)
  store i64 %r7094, ptr %t7095
  store i64 32, ptr %t7096
  %r7097 = load i64, ptr %t7096
  %r7098 = call i64 @rt_err(i64 %r7097)
  store i64 %r7098, ptr %t7099
  store i64 97, ptr %t7100
  %r7101 = load i64, ptr %t7100
  %r7102 = call i64 @rt_err(i64 %r7101)
  store i64 %r7102, ptr %t7103
  store i64 108, ptr %t7104
  %r7105 = load i64, ptr %t7104
  %r7106 = call i64 @rt_err(i64 %r7105)
  store i64 %r7106, ptr %t7107
  store i64 108, ptr %t7108
  %r7109 = load i64, ptr %t7108
  %r7110 = call i64 @rt_err(i64 %r7109)
  store i64 %r7110, ptr %t7111
  store i64 111, ptr %t7112
  %r7113 = load i64, ptr %t7112
  %r7114 = call i64 @rt_err(i64 %r7113)
  store i64 %r7114, ptr %t7115
  store i64 99, ptr %t7116
  %r7117 = load i64, ptr %t7116
  %r7118 = call i64 @rt_err(i64 %r7117)
  store i64 %r7118, ptr %t7119
  store i64 97, ptr %t7120
  %r7121 = load i64, ptr %t7120
  %r7122 = call i64 @rt_err(i64 %r7121)
  store i64 %r7122, ptr %t7123
  store i64 116, ptr %t7124
  %r7125 = load i64, ptr %t7124
  %r7126 = call i64 @rt_err(i64 %r7125)
  store i64 %r7126, ptr %t7127
  store i64 105, ptr %t7128
  %r7129 = load i64, ptr %t7128
  %r7130 = call i64 @rt_err(i64 %r7129)
  store i64 %r7130, ptr %t7131
  store i64 111, ptr %t7132
  %r7133 = load i64, ptr %t7132
  %r7134 = call i64 @rt_err(i64 %r7133)
  store i64 %r7134, ptr %t7135
  store i64 110, ptr %t7136
  %r7137 = load i64, ptr %t7136
  %r7138 = call i64 @rt_err(i64 %r7137)
  store i64 %r7138, ptr %t7139
  store i64 32, ptr %t7140
  %r7141 = load i64, ptr %t7140
  %r7142 = call i64 @rt_err(i64 %r7141)
  store i64 %r7142, ptr %t7143
  store i64 102, ptr %t7144
  %r7145 = load i64, ptr %t7144
  %r7146 = call i64 @rt_err(i64 %r7145)
  store i64 %r7146, ptr %t7147
  store i64 97, ptr %t7148
  %r7149 = load i64, ptr %t7148
  %r7150 = call i64 @rt_err(i64 %r7149)
  store i64 %r7150, ptr %t7151
  store i64 105, ptr %t7152
  %r7153 = load i64, ptr %t7152
  %r7154 = call i64 @rt_err(i64 %r7153)
  store i64 %r7154, ptr %t7155
  store i64 108, ptr %t7156
  %r7157 = load i64, ptr %t7156
  %r7158 = call i64 @rt_err(i64 %r7157)
  store i64 %r7158, ptr %t7159
  store i64 101, ptr %t7160
  %r7161 = load i64, ptr %t7160
  %r7162 = call i64 @rt_err(i64 %r7161)
  store i64 %r7162, ptr %t7163
  store i64 100, ptr %t7164
  %r7165 = load i64, ptr %t7164
  %r7166 = call i64 @rt_err(i64 %r7165)
  store i64 %r7166, ptr %t7167
  ret i64 0
}
define i64 @rt_m_task_input() {
entry:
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
  %t7280 = alloca i64
  %t7283 = alloca i64
  %t7284 = alloca i64
  %t7287 = alloca i64
  %t7288 = alloca i64
  %t7291 = alloca i64
  store i64 116, ptr %t7168
  %r7169 = load i64, ptr %t7168
  %r7170 = call i64 @rt_err(i64 %r7169)
  store i64 %r7170, ptr %t7171
  store i64 97, ptr %t7172
  %r7173 = load i64, ptr %t7172
  %r7174 = call i64 @rt_err(i64 %r7173)
  store i64 %r7174, ptr %t7175
  store i64 115, ptr %t7176
  %r7177 = load i64, ptr %t7176
  %r7178 = call i64 @rt_err(i64 %r7177)
  store i64 %r7178, ptr %t7179
  store i64 107, ptr %t7180
  %r7181 = load i64, ptr %t7180
  %r7182 = call i64 @rt_err(i64 %r7181)
  store i64 %r7182, ptr %t7183
  store i64 32, ptr %t7184
  %r7185 = load i64, ptr %t7184
  %r7186 = call i64 @rt_err(i64 %r7185)
  store i64 %r7186, ptr %t7187
  store i64 97, ptr %t7188
  %r7189 = load i64, ptr %t7188
  %r7190 = call i64 @rt_err(i64 %r7189)
  store i64 %r7190, ptr %t7191
  store i64 114, ptr %t7192
  %r7193 = load i64, ptr %t7192
  %r7194 = call i64 @rt_err(i64 %r7193)
  store i64 %r7194, ptr %t7195
  store i64 103, ptr %t7196
  %r7197 = load i64, ptr %t7196
  %r7198 = call i64 @rt_err(i64 %r7197)
  store i64 %r7198, ptr %t7199
  store i64 117, ptr %t7200
  %r7201 = load i64, ptr %t7200
  %r7202 = call i64 @rt_err(i64 %r7201)
  store i64 %r7202, ptr %t7203
  store i64 109, ptr %t7204
  %r7205 = load i64, ptr %t7204
  %r7206 = call i64 @rt_err(i64 %r7205)
  store i64 %r7206, ptr %t7207
  store i64 101, ptr %t7208
  %r7209 = load i64, ptr %t7208
  %r7210 = call i64 @rt_err(i64 %r7209)
  store i64 %r7210, ptr %t7211
  store i64 110, ptr %t7212
  %r7213 = load i64, ptr %t7212
  %r7214 = call i64 @rt_err(i64 %r7213)
  store i64 %r7214, ptr %t7215
  store i64 116, ptr %t7216
  %r7217 = load i64, ptr %t7216
  %r7218 = call i64 @rt_err(i64 %r7217)
  store i64 %r7218, ptr %t7219
  store i64 32, ptr %t7220
  %r7221 = load i64, ptr %t7220
  %r7222 = call i64 @rt_err(i64 %r7221)
  store i64 %r7222, ptr %t7223
  store i64 97, ptr %t7224
  %r7225 = load i64, ptr %t7224
  %r7226 = call i64 @rt_err(i64 %r7225)
  store i64 %r7226, ptr %t7227
  store i64 108, ptr %t7228
  %r7229 = load i64, ptr %t7228
  %r7230 = call i64 @rt_err(i64 %r7229)
  store i64 %r7230, ptr %t7231
  store i64 108, ptr %t7232
  %r7233 = load i64, ptr %t7232
  %r7234 = call i64 @rt_err(i64 %r7233)
  store i64 %r7234, ptr %t7235
  store i64 111, ptr %t7236
  %r7237 = load i64, ptr %t7236
  %r7238 = call i64 @rt_err(i64 %r7237)
  store i64 %r7238, ptr %t7239
  store i64 99, ptr %t7240
  %r7241 = load i64, ptr %t7240
  %r7242 = call i64 @rt_err(i64 %r7241)
  store i64 %r7242, ptr %t7243
  store i64 97, ptr %t7244
  %r7245 = load i64, ptr %t7244
  %r7246 = call i64 @rt_err(i64 %r7245)
  store i64 %r7246, ptr %t7247
  store i64 116, ptr %t7248
  %r7249 = load i64, ptr %t7248
  %r7250 = call i64 @rt_err(i64 %r7249)
  store i64 %r7250, ptr %t7251
  store i64 105, ptr %t7252
  %r7253 = load i64, ptr %t7252
  %r7254 = call i64 @rt_err(i64 %r7253)
  store i64 %r7254, ptr %t7255
  store i64 111, ptr %t7256
  %r7257 = load i64, ptr %t7256
  %r7258 = call i64 @rt_err(i64 %r7257)
  store i64 %r7258, ptr %t7259
  store i64 110, ptr %t7260
  %r7261 = load i64, ptr %t7260
  %r7262 = call i64 @rt_err(i64 %r7261)
  store i64 %r7262, ptr %t7263
  store i64 32, ptr %t7264
  %r7265 = load i64, ptr %t7264
  %r7266 = call i64 @rt_err(i64 %r7265)
  store i64 %r7266, ptr %t7267
  store i64 102, ptr %t7268
  %r7269 = load i64, ptr %t7268
  %r7270 = call i64 @rt_err(i64 %r7269)
  store i64 %r7270, ptr %t7271
  store i64 97, ptr %t7272
  %r7273 = load i64, ptr %t7272
  %r7274 = call i64 @rt_err(i64 %r7273)
  store i64 %r7274, ptr %t7275
  store i64 105, ptr %t7276
  %r7277 = load i64, ptr %t7276
  %r7278 = call i64 @rt_err(i64 %r7277)
  store i64 %r7278, ptr %t7279
  store i64 108, ptr %t7280
  %r7281 = load i64, ptr %t7280
  %r7282 = call i64 @rt_err(i64 %r7281)
  store i64 %r7282, ptr %t7283
  store i64 101, ptr %t7284
  %r7285 = load i64, ptr %t7284
  %r7286 = call i64 @rt_err(i64 %r7285)
  store i64 %r7286, ptr %t7287
  store i64 100, ptr %t7288
  %r7289 = load i64, ptr %t7288
  %r7290 = call i64 @rt_err(i64 %r7289)
  store i64 %r7290, ptr %t7291
  ret i64 0
}
define i64 @rt_m_task_start() {
entry:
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
  store i64 119, ptr %t7292
  %r7293 = load i64, ptr %t7292
  %r7294 = call i64 @rt_err(i64 %r7293)
  store i64 %r7294, ptr %t7295
  store i64 111, ptr %t7296
  %r7297 = load i64, ptr %t7296
  %r7298 = call i64 @rt_err(i64 %r7297)
  store i64 %r7298, ptr %t7299
  store i64 114, ptr %t7300
  %r7301 = load i64, ptr %t7300
  %r7302 = call i64 @rt_err(i64 %r7301)
  store i64 %r7302, ptr %t7303
  store i64 107, ptr %t7304
  %r7305 = load i64, ptr %t7304
  %r7306 = call i64 @rt_err(i64 %r7305)
  store i64 %r7306, ptr %t7307
  store i64 101, ptr %t7308
  %r7309 = load i64, ptr %t7308
  %r7310 = call i64 @rt_err(i64 %r7309)
  store i64 %r7310, ptr %t7311
  store i64 114, ptr %t7312
  %r7313 = load i64, ptr %t7312
  %r7314 = call i64 @rt_err(i64 %r7313)
  store i64 %r7314, ptr %t7315
  store i64 32, ptr %t7316
  %r7317 = load i64, ptr %t7316
  %r7318 = call i64 @rt_err(i64 %r7317)
  store i64 %r7318, ptr %t7319
  store i64 99, ptr %t7320
  %r7321 = load i64, ptr %t7320
  %r7322 = call i64 @rt_err(i64 %r7321)
  store i64 %r7322, ptr %t7323
  store i64 114, ptr %t7324
  %r7325 = load i64, ptr %t7324
  %r7326 = call i64 @rt_err(i64 %r7325)
  store i64 %r7326, ptr %t7327
  store i64 101, ptr %t7328
  %r7329 = load i64, ptr %t7328
  %r7330 = call i64 @rt_err(i64 %r7329)
  store i64 %r7330, ptr %t7331
  store i64 97, ptr %t7332
  %r7333 = load i64, ptr %t7332
  %r7334 = call i64 @rt_err(i64 %r7333)
  store i64 %r7334, ptr %t7335
  store i64 116, ptr %t7336
  %r7337 = load i64, ptr %t7336
  %r7338 = call i64 @rt_err(i64 %r7337)
  store i64 %r7338, ptr %t7339
  store i64 105, ptr %t7340
  %r7341 = load i64, ptr %t7340
  %r7342 = call i64 @rt_err(i64 %r7341)
  store i64 %r7342, ptr %t7343
  store i64 111, ptr %t7344
  %r7345 = load i64, ptr %t7344
  %r7346 = call i64 @rt_err(i64 %r7345)
  store i64 %r7346, ptr %t7347
  store i64 110, ptr %t7348
  %r7349 = load i64, ptr %t7348
  %r7350 = call i64 @rt_err(i64 %r7349)
  store i64 %r7350, ptr %t7351
  store i64 32, ptr %t7352
  %r7353 = load i64, ptr %t7352
  %r7354 = call i64 @rt_err(i64 %r7353)
  store i64 %r7354, ptr %t7355
  store i64 102, ptr %t7356
  %r7357 = load i64, ptr %t7356
  %r7358 = call i64 @rt_err(i64 %r7357)
  store i64 %r7358, ptr %t7359
  store i64 97, ptr %t7360
  %r7361 = load i64, ptr %t7360
  %r7362 = call i64 @rt_err(i64 %r7361)
  store i64 %r7362, ptr %t7363
  store i64 105, ptr %t7364
  %r7365 = load i64, ptr %t7364
  %r7366 = call i64 @rt_err(i64 %r7365)
  store i64 %r7366, ptr %t7367
  store i64 108, ptr %t7368
  %r7369 = load i64, ptr %t7368
  %r7370 = call i64 @rt_err(i64 %r7369)
  store i64 %r7370, ptr %t7371
  store i64 101, ptr %t7372
  %r7373 = load i64, ptr %t7372
  %r7374 = call i64 @rt_err(i64 %r7373)
  store i64 %r7374, ptr %t7375
  store i64 100, ptr %t7376
  %r7377 = load i64, ptr %t7376
  %r7378 = call i64 @rt_err(i64 %r7377)
  store i64 %r7378, ptr %t7379
  ret i64 0
}
define i64 @rt_m_task_join() {
entry:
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
  %t7412 = alloca i64
  %t7415 = alloca i64
  %t7416 = alloca i64
  %t7419 = alloca i64
  %t7420 = alloca i64
  %t7423 = alloca i64
  store i64 106, ptr %t7380
  %r7381 = load i64, ptr %t7380
  %r7382 = call i64 @rt_err(i64 %r7381)
  store i64 %r7382, ptr %t7383
  store i64 111, ptr %t7384
  %r7385 = load i64, ptr %t7384
  %r7386 = call i64 @rt_err(i64 %r7385)
  store i64 %r7386, ptr %t7387
  store i64 105, ptr %t7388
  %r7389 = load i64, ptr %t7388
  %r7390 = call i64 @rt_err(i64 %r7389)
  store i64 %r7390, ptr %t7391
  store i64 110, ptr %t7392
  %r7393 = load i64, ptr %t7392
  %r7394 = call i64 @rt_err(i64 %r7393)
  store i64 %r7394, ptr %t7395
  store i64 32, ptr %t7396
  %r7397 = load i64, ptr %t7396
  %r7398 = call i64 @rt_err(i64 %r7397)
  store i64 %r7398, ptr %t7399
  store i64 102, ptr %t7400
  %r7401 = load i64, ptr %t7400
  %r7402 = call i64 @rt_err(i64 %r7401)
  store i64 %r7402, ptr %t7403
  store i64 97, ptr %t7404
  %r7405 = load i64, ptr %t7404
  %r7406 = call i64 @rt_err(i64 %r7405)
  store i64 %r7406, ptr %t7407
  store i64 105, ptr %t7408
  %r7409 = load i64, ptr %t7408
  %r7410 = call i64 @rt_err(i64 %r7409)
  store i64 %r7410, ptr %t7411
  store i64 108, ptr %t7412
  %r7413 = load i64, ptr %t7412
  %r7414 = call i64 @rt_err(i64 %r7413)
  store i64 %r7414, ptr %t7415
  store i64 101, ptr %t7416
  %r7417 = load i64, ptr %t7416
  %r7418 = call i64 @rt_err(i64 %r7417)
  store i64 %r7418, ptr %t7419
  store i64 100, ptr %t7420
  %r7421 = load i64, ptr %t7420
  %r7422 = call i64 @rt_err(i64 %r7421)
  store i64 %r7422, ptr %t7423
  ret i64 0
}
define i64 @rt_m_sig_alloc() {
entry:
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
  %t7508 = alloca i64
  %t7511 = alloca i64
  %t7512 = alloca i64
  %t7515 = alloca i64
  %t7516 = alloca i64
  %t7519 = alloca i64
  store i64 115, ptr %t7424
  %r7425 = load i64, ptr %t7424
  %r7426 = call i64 @rt_err(i64 %r7425)
  store i64 %r7426, ptr %t7427
  store i64 105, ptr %t7428
  %r7429 = load i64, ptr %t7428
  %r7430 = call i64 @rt_err(i64 %r7429)
  store i64 %r7430, ptr %t7431
  store i64 103, ptr %t7432
  %r7433 = load i64, ptr %t7432
  %r7434 = call i64 @rt_err(i64 %r7433)
  store i64 %r7434, ptr %t7435
  store i64 110, ptr %t7436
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
  store i64 32, ptr %t7448
  %r7449 = load i64, ptr %t7448
  %r7450 = call i64 @rt_err(i64 %r7449)
  store i64 %r7450, ptr %t7451
  store i64 97, ptr %t7452
  %r7453 = load i64, ptr %t7452
  %r7454 = call i64 @rt_err(i64 %r7453)
  store i64 %r7454, ptr %t7455
  store i64 108, ptr %t7456
  %r7457 = load i64, ptr %t7456
  %r7458 = call i64 @rt_err(i64 %r7457)
  store i64 %r7458, ptr %t7459
  store i64 108, ptr %t7460
  %r7461 = load i64, ptr %t7460
  %r7462 = call i64 @rt_err(i64 %r7461)
  store i64 %r7462, ptr %t7463
  store i64 111, ptr %t7464
  %r7465 = load i64, ptr %t7464
  %r7466 = call i64 @rt_err(i64 %r7465)
  store i64 %r7466, ptr %t7467
  store i64 99, ptr %t7468
  %r7469 = load i64, ptr %t7468
  %r7470 = call i64 @rt_err(i64 %r7469)
  store i64 %r7470, ptr %t7471
  store i64 97, ptr %t7472
  %r7473 = load i64, ptr %t7472
  %r7474 = call i64 @rt_err(i64 %r7473)
  store i64 %r7474, ptr %t7475
  store i64 116, ptr %t7476
  %r7477 = load i64, ptr %t7476
  %r7478 = call i64 @rt_err(i64 %r7477)
  store i64 %r7478, ptr %t7479
  store i64 105, ptr %t7480
  %r7481 = load i64, ptr %t7480
  %r7482 = call i64 @rt_err(i64 %r7481)
  store i64 %r7482, ptr %t7483
  store i64 111, ptr %t7484
  %r7485 = load i64, ptr %t7484
  %r7486 = call i64 @rt_err(i64 %r7485)
  store i64 %r7486, ptr %t7487
  store i64 110, ptr %t7488
  %r7489 = load i64, ptr %t7488
  %r7490 = call i64 @rt_err(i64 %r7489)
  store i64 %r7490, ptr %t7491
  store i64 32, ptr %t7492
  %r7493 = load i64, ptr %t7492
  %r7494 = call i64 @rt_err(i64 %r7493)
  store i64 %r7494, ptr %t7495
  store i64 102, ptr %t7496
  %r7497 = load i64, ptr %t7496
  %r7498 = call i64 @rt_err(i64 %r7497)
  store i64 %r7498, ptr %t7499
  store i64 97, ptr %t7500
  %r7501 = load i64, ptr %t7500
  %r7502 = call i64 @rt_err(i64 %r7501)
  store i64 %r7502, ptr %t7503
  store i64 105, ptr %t7504
  %r7505 = load i64, ptr %t7504
  %r7506 = call i64 @rt_err(i64 %r7505)
  store i64 %r7506, ptr %t7507
  store i64 108, ptr %t7508
  %r7509 = load i64, ptr %t7508
  %r7510 = call i64 @rt_err(i64 %r7509)
  store i64 %r7510, ptr %t7511
  store i64 101, ptr %t7512
  %r7513 = load i64, ptr %t7512
  %r7514 = call i64 @rt_err(i64 %r7513)
  store i64 %r7514, ptr %t7515
  store i64 100, ptr %t7516
  %r7517 = load i64, ptr %t7516
  %r7518 = call i64 @rt_err(i64 %r7517)
  store i64 %r7518, ptr %t7519
  ret i64 0
}
define i64 @rt_m_sig_wait() {
entry:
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
  %t7580 = alloca i64
  %t7583 = alloca i64
  %t7584 = alloca i64
  %t7587 = alloca i64
  %t7588 = alloca i64
  %t7591 = alloca i64
  store i64 115, ptr %t7520
  %r7521 = load i64, ptr %t7520
  %r7522 = call i64 @rt_err(i64 %r7521)
  store i64 %r7522, ptr %t7523
  store i64 105, ptr %t7524
  %r7525 = load i64, ptr %t7524
  %r7526 = call i64 @rt_err(i64 %r7525)
  store i64 %r7526, ptr %t7527
  store i64 103, ptr %t7528
  %r7529 = load i64, ptr %t7528
  %r7530 = call i64 @rt_err(i64 %r7529)
  store i64 %r7530, ptr %t7531
  store i64 110, ptr %t7532
  %r7533 = load i64, ptr %t7532
  %r7534 = call i64 @rt_err(i64 %r7533)
  store i64 %r7534, ptr %t7535
  store i64 97, ptr %t7536
  %r7537 = load i64, ptr %t7536
  %r7538 = call i64 @rt_err(i64 %r7537)
  store i64 %r7538, ptr %t7539
  store i64 108, ptr %t7540
  %r7541 = load i64, ptr %t7540
  %r7542 = call i64 @rt_err(i64 %r7541)
  store i64 %r7542, ptr %t7543
  store i64 32, ptr %t7544
  %r7545 = load i64, ptr %t7544
  %r7546 = call i64 @rt_err(i64 %r7545)
  store i64 %r7546, ptr %t7547
  store i64 119, ptr %t7548
  %r7549 = load i64, ptr %t7548
  %r7550 = call i64 @rt_err(i64 %r7549)
  store i64 %r7550, ptr %t7551
  store i64 97, ptr %t7552
  %r7553 = load i64, ptr %t7552
  %r7554 = call i64 @rt_err(i64 %r7553)
  store i64 %r7554, ptr %t7555
  store i64 105, ptr %t7556
  %r7557 = load i64, ptr %t7556
  %r7558 = call i64 @rt_err(i64 %r7557)
  store i64 %r7558, ptr %t7559
  store i64 116, ptr %t7560
  %r7561 = load i64, ptr %t7560
  %r7562 = call i64 @rt_err(i64 %r7561)
  store i64 %r7562, ptr %t7563
  store i64 32, ptr %t7564
  %r7565 = load i64, ptr %t7564
  %r7566 = call i64 @rt_err(i64 %r7565)
  store i64 %r7566, ptr %t7567
  store i64 102, ptr %t7568
  %r7569 = load i64, ptr %t7568
  %r7570 = call i64 @rt_err(i64 %r7569)
  store i64 %r7570, ptr %t7571
  store i64 97, ptr %t7572
  %r7573 = load i64, ptr %t7572
  %r7574 = call i64 @rt_err(i64 %r7573)
  store i64 %r7574, ptr %t7575
  store i64 105, ptr %t7576
  %r7577 = load i64, ptr %t7576
  %r7578 = call i64 @rt_err(i64 %r7577)
  store i64 %r7578, ptr %t7579
  store i64 108, ptr %t7580
  %r7581 = load i64, ptr %t7580
  %r7582 = call i64 @rt_err(i64 %r7581)
  store i64 %r7582, ptr %t7583
  store i64 101, ptr %t7584
  %r7585 = load i64, ptr %t7584
  %r7586 = call i64 @rt_err(i64 %r7585)
  store i64 %r7586, ptr %t7587
  store i64 100, ptr %t7588
  %r7589 = load i64, ptr %t7588
  %r7590 = call i64 @rt_err(i64 %r7589)
  store i64 %r7590, ptr %t7591
  ret i64 0
}
define i64 @rt_m_task_leak() {
entry:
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
  %t7704 = alloca i64
  %t7707 = alloca i64
  %t7708 = alloca i64
  %t7711 = alloca i64
  %t7712 = alloca i64
  %t7715 = alloca i64
  store i64 116, ptr %t7592
  %r7593 = load i64, ptr %t7592
  %r7594 = call i64 @rt_err(i64 %r7593)
  store i64 %r7594, ptr %t7595
  store i64 114, ptr %t7596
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
  store i64 110, ptr %t7608
  %r7609 = load i64, ptr %t7608
  %r7610 = call i64 @rt_err(i64 %r7609)
  store i64 %r7610, ptr %t7611
  store i64 45, ptr %t7612
  %r7613 = load i64, ptr %t7612
  %r7614 = call i64 @rt_err(i64 %r7613)
  store i64 %r7614, ptr %t7615
  store i64 115, ptr %t7616
  %r7617 = load i64, ptr %t7616
  %r7618 = call i64 @rt_err(i64 %r7617)
  store i64 %r7618, ptr %t7619
  store i64 116, ptr %t7620
  %r7621 = load i64, ptr %t7620
  %r7622 = call i64 @rt_err(i64 %r7621)
  store i64 %r7622, ptr %t7623
  store i64 97, ptr %t7624
  %r7625 = load i64, ptr %t7624
  %r7626 = call i64 @rt_err(i64 %r7625)
  store i64 %r7626, ptr %t7627
  store i64 116, ptr %t7628
  %r7629 = load i64, ptr %t7628
  %r7630 = call i64 @rt_err(i64 %r7629)
  store i64 %r7630, ptr %t7631
  store i64 115, ptr %t7632
  %r7633 = load i64, ptr %t7632
  %r7634 = call i64 @rt_err(i64 %r7633)
  store i64 %r7634, ptr %t7635
  store i64 58, ptr %t7636
  %r7637 = load i64, ptr %t7636
  %r7638 = call i64 @rt_err(i64 %r7637)
  store i64 %r7638, ptr %t7639
  store i64 32, ptr %t7640
  %r7641 = load i64, ptr %t7640
  %r7642 = call i64 @rt_err(i64 %r7641)
  store i64 %r7642, ptr %t7643
  store i64 116, ptr %t7644
  %r7645 = load i64, ptr %t7644
  %r7646 = call i64 @rt_err(i64 %r7645)
  store i64 %r7646, ptr %t7647
  store i64 97, ptr %t7648
  %r7649 = load i64, ptr %t7648
  %r7650 = call i64 @rt_err(i64 %r7649)
  store i64 %r7650, ptr %t7651
  store i64 115, ptr %t7652
  %r7653 = load i64, ptr %t7652
  %r7654 = call i64 @rt_err(i64 %r7653)
  store i64 %r7654, ptr %t7655
  store i64 107, ptr %t7656
  %r7657 = load i64, ptr %t7656
  %r7658 = call i64 @rt_err(i64 %r7657)
  store i64 %r7658, ptr %t7659
  store i64 32, ptr %t7660
  %r7661 = load i64, ptr %t7660
  %r7662 = call i64 @rt_err(i64 %r7661)
  store i64 %r7662, ptr %t7663
  store i64 108, ptr %t7664
  %r7665 = load i64, ptr %t7664
  %r7666 = call i64 @rt_err(i64 %r7665)
  store i64 %r7666, ptr %t7667
  store i64 101, ptr %t7668
  %r7669 = load i64, ptr %t7668
  %r7670 = call i64 @rt_err(i64 %r7669)
  store i64 %r7670, ptr %t7671
  store i64 97, ptr %t7672
  %r7673 = load i64, ptr %t7672
  %r7674 = call i64 @rt_err(i64 %r7673)
  store i64 %r7674, ptr %t7675
  store i64 107, ptr %t7676
  %r7677 = load i64, ptr %t7676
  %r7678 = call i64 @rt_err(i64 %r7677)
  store i64 %r7678, ptr %t7679
  store i64 32, ptr %t7680
  %r7681 = load i64, ptr %t7680
  %r7682 = call i64 @rt_err(i64 %r7681)
  store i64 %r7682, ptr %t7683
  store i64 115, ptr %t7684
  %r7685 = load i64, ptr %t7684
  %r7686 = call i64 @rt_err(i64 %r7685)
  store i64 %r7686, ptr %t7687
  store i64 116, ptr %t7688
  %r7689 = load i64, ptr %t7688
  %r7690 = call i64 @rt_err(i64 %r7689)
  store i64 %r7690, ptr %t7691
  store i64 114, ptr %t7692
  %r7693 = load i64, ptr %t7692
  %r7694 = call i64 @rt_err(i64 %r7693)
  store i64 %r7694, ptr %t7695
  store i64 105, ptr %t7696
  %r7697 = load i64, ptr %t7696
  %r7698 = call i64 @rt_err(i64 %r7697)
  store i64 %r7698, ptr %t7699
  store i64 110, ptr %t7700
  %r7701 = load i64, ptr %t7700
  %r7702 = call i64 @rt_err(i64 %r7701)
  store i64 %r7702, ptr %t7703
  store i64 103, ptr %t7704
  %r7705 = load i64, ptr %t7704
  %r7706 = call i64 @rt_err(i64 %r7705)
  store i64 %r7706, ptr %t7707
  store i64 115, ptr %t7708
  %r7709 = load i64, ptr %t7708
  %r7710 = call i64 @rt_err(i64 %r7709)
  store i64 %r7710, ptr %t7711
  store i64 61, ptr %t7712
  %r7713 = load i64, ptr %t7712
  %r7714 = call i64 @rt_err(i64 %r7713)
  store i64 %r7714, ptr %t7715
  ret i64 0
}
define i64 @rt_task_fail() {
entry:
  %t7717 = alloca i64
  %r7716 = call i64 @rt_die()
  store i64 %r7716, ptr %t7717
  %r7718 = load i64, ptr %t7717
  ret i64 %r7718
}
define i64 @rt_shared(i64 %a180) {
entry:
  %t7719 = alloca i64
  %t7721 = alloca i64
  %t7723 = alloca i64
  %t7725 = alloca i64
  %t7728 = alloca i64
  %t7731 = alloca i64
  %t7734 = alloca i64
  store i64 %a180, ptr %t7719
  %r7720 = call i64 @tr_shared()
  store i64 %r7720, ptr %t7721
  %r7722 = load i64, ptr %t7721
  store i64 %r7722, ptr %t7723
  %r7724 = load i64, ptr %t7723
  store i64 %r7724, ptr %t7725
  %r7726 = load i64, ptr %t7725
  %r7727 = load i64, ptr %t7719
  store i64 %r7727, ptr %t7728
  %r7729 = load i64, ptr %t7728
  %r7730 = call i64 @rt_at(i64 %r7726,i64 %r7729)
  store i64 %r7730, ptr %t7731
  %r7732 = load i64, ptr %t7731
  %r7733 = call i64 @rt_peek(i64 %r7732)
  store i64 %r7733, ptr %t7734
  %r7735 = load i64, ptr %t7734
  ret i64 %r7735
}
define i64 @rt_set_shared(i64 %a181,i64 %a182) {
entry:
  %t7736 = alloca i64
  %t7737 = alloca i64
  %t7739 = alloca i64
  %t7741 = alloca i64
  %t7743 = alloca i64
  %t7746 = alloca i64
  %t7749 = alloca i64
  %t7752 = alloca i64
  %t7755 = alloca i64
  store i64 %a181, ptr %t7736
  store i64 %a182, ptr %t7737
  %r7738 = call i64 @tr_shared()
  store i64 %r7738, ptr %t7739
  %r7740 = load i64, ptr %t7739
  store i64 %r7740, ptr %t7741
  %r7742 = load i64, ptr %t7741
  store i64 %r7742, ptr %t7743
  %r7744 = load i64, ptr %t7743
  %r7745 = load i64, ptr %t7736
  store i64 %r7745, ptr %t7746
  %r7747 = load i64, ptr %t7746
  %r7748 = call i64 @rt_at(i64 %r7744,i64 %r7747)
  store i64 %r7748, ptr %t7749
  %r7750 = load i64, ptr %t7749
  %r7751 = load i64, ptr %t7737
  store i64 %r7751, ptr %t7752
  %r7753 = load i64, ptr %t7752
  %r7754 = call i64 @rt_poke(i64 %r7750,i64 %r7753)
  store i64 %r7754, ptr %t7755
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
  %t7756 = alloca i64
  %t7759 = alloca i64
  %t7760 = alloca i64
  %t7765 = alloca i64
  %t7772 = alloca i64
  %t7774 = alloca i64
  %t7777 = alloca i64
  %t7768 = alloca i64
  store i64 2, ptr %t7756
  %r7757 = load i64, ptr %t7756
  %r7758 = call i64 @rt_shared(i64 %r7757)
  store i64 %r7758, ptr %t7759
  store i64 0, ptr %t7760
  %r7761 = load i64, ptr %t7759
  %r7762 = load i64, ptr %t7760
  %r7763 = icmp eq i64 %r7761, %r7762
  %r7764 = zext i1 %r7763 to i64
  store i64 %r7764, ptr %t7765
  %r7766 = load i64, ptr %t7765
  %r7767 = icmp ne i64 %r7766, 0
  store i64 zeroinitializer, ptr %t7768
  br i1 %r7767, label %L7769, label %L7771
L7769:
  call void @tr_sync_init()
  store i64 2, ptr %t7772
  %r7773 = load i64, ptr %t7772
  store i64 1, ptr %t7774
  %r7775 = load i64, ptr %t7774
  %r7776 = call i64 @rt_set_shared(i64 %r7773,i64 %r7775)
  store i64 %r7776, ptr %t7777
  store i64 0, ptr %t7768
  br label %L7771
L7771:
  %r7778 = load i64, ptr %t7768
  ret i64 %r7778
}
define i64 @rt_task_spawn(i64 %a183,i64 %a184,i64 %a185) {
entry:
  %t7779 = alloca i64
  %t7780 = alloca i64
  %t7781 = alloca i64
  %t7783 = alloca i64
  %t7784 = alloca i64
  %t7789 = alloca i64
  %t7791 = alloca i64
  %t7797 = alloca i64
  %t7798 = alloca i64
  %t7803 = alloca i64
  %t7806 = alloca i64
  %t7812 = alloca i64
  %t7813 = alloca i64
  %t7818 = alloca i64
  %t7820 = alloca i64
  %t7826 = alloca i64
  %t7827 = alloca i64
  %t7832 = alloca i64
  %t7842 = alloca i64
  %t7844 = alloca i64
  %t7846 = alloca i64
  %t7837 = alloca i64
  %t7850 = alloca i64
  %t7851 = alloca i64
  %t7855 = alloca i64
  %t7857 = alloca i64
  %t7859 = alloca i64
  %t7860 = alloca i64
  %t7865 = alloca i64
  %t7873 = alloca i64
  %t7875 = alloca i64
  %t7877 = alloca i64
  %t7868 = alloca i64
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
  %t7919 = alloca i64
  %t7922 = alloca i64
  %t7924 = alloca i64
  %t7925 = alloca i64
  %t7929 = alloca i64
  %t7932 = alloca i64
  %t7935 = alloca i64
  %t7937 = alloca i64
  %t7938 = alloca i64
  %t7943 = alloca i64
  %t7951 = alloca i64
  %t7952 = alloca i64
  %t7956 = alloca i64
  %t7960 = alloca i64
  %t7962 = alloca i64
  %t7964 = alloca i64
  %t7965 = alloca i64
  %t7970 = alloca i64
  %t7978 = alloca i64
  %t7980 = alloca i64
  %t7982 = alloca i64
  %t7973 = alloca i64
  %t7986 = alloca i64
  %t7989 = alloca i64
  %t7992 = alloca i64
  %t7993 = alloca i64
  %t7997 = alloca i64
  %t8003 = alloca i64
  %t8005 = alloca i64
  %t8006 = alloca i64
  %t8010 = alloca i64
  %t8013 = alloca i64
  %t8016 = alloca i64
  %t7946 = alloca i64
  %t8018 = alloca i64
  %t8021 = alloca i64
  %t8026 = alloca i64
  %t8028 = alloca i64
  %t8030 = alloca i64
  %t8031 = alloca i64
  %t8036 = alloca i64
  %t8044 = alloca i64
  %t8046 = alloca i64
  %t8048 = alloca i64
  %t8039 = alloca i64
  %t8052 = alloca i64
  %t8055 = alloca i64
  %t8058 = alloca i64
  %t8060 = alloca i64
  store i64 %a183, ptr %t7779
  store i64 %a184, ptr %t7780
  store i64 %a185, ptr %t7781
  %r7782 = load i64, ptr %t7781
  store i64 %r7782, ptr %t7783
  store i64 0, ptr %t7784
  %r7785 = load i64, ptr %t7783
  %r7786 = load i64, ptr %t7784
  %r7787 = icmp slt i64 %r7785, %r7786
  %r7788 = zext i1 %r7787 to i64
  store i64 %r7788, ptr %t7789
  %r7790 = load i64, ptr %t7789
  store i64 %r7790, ptr %t7791
  %r7792 = load i64, ptr %t7791
  %r7793 = icmp ne i64 %r7792, 0
  br i1 %r7793, label %L7795, label %L7794
L7794:
  %r7796 = load i64, ptr %t7781
  store i64 %r7796, ptr %t7797
  store i64 64, ptr %t7798
  %r7799 = load i64, ptr %t7797
  %r7800 = load i64, ptr %t7798
  %r7801 = icmp sgt i64 %r7799, %r7800
  %r7802 = zext i1 %r7801 to i64
  store i64 %r7802, ptr %t7803
  %r7804 = load i64, ptr %t7803
  store i64 %r7804, ptr %t7791
  br label %L7795
L7795:
  %r7805 = load i64, ptr %t7791
  store i64 %r7805, ptr %t7806
  %r7807 = load i64, ptr %t7806
  %r7808 = icmp ne i64 %r7807, 0
  br i1 %r7808, label %L7810, label %L7809
L7809:
  %r7811 = load i64, ptr %t7781
  store i64 %r7811, ptr %t7812
  store i64 0, ptr %t7813
  %r7814 = load i64, ptr %t7812
  %r7815 = load i64, ptr %t7813
  %r7816 = icmp sgt i64 %r7814, %r7815
  %r7817 = zext i1 %r7816 to i64
  store i64 %r7817, ptr %t7818
  %r7819 = load i64, ptr %t7818
  store i64 %r7819, ptr %t7820
  %r7821 = load i64, ptr %t7820
  %r7822 = icmp ne i64 %r7821, 0
  br i1 %r7822, label %L7823, label %L7824
L7823:
  %r7825 = load i64, ptr %t7780
  store i64 %r7825, ptr %t7826
  store i64 0, ptr %t7827
  %r7828 = load i64, ptr %t7826
  %r7829 = load i64, ptr %t7827
  %r7830 = icmp eq i64 %r7828, %r7829
  %r7831 = zext i1 %r7830 to i64
  store i64 %r7831, ptr %t7832
  %r7833 = load i64, ptr %t7832
  store i64 %r7833, ptr %t7820
  br label %L7824
L7824:
  %r7834 = load i64, ptr %t7820
  store i64 %r7834, ptr %t7806
  br label %L7810
L7810:
  %r7835 = load i64, ptr %t7806
  %r7836 = icmp ne i64 %r7835, 0
  store i64 zeroinitializer, ptr %t7837
  br i1 %r7836, label %L7838, label %L7840
L7838:
  %r7841 = call i64 @rt_m_prefix()
  store i64 %r7841, ptr %t7842
  %r7843 = call i64 @rt_m_task_args()
  store i64 %r7843, ptr %t7844
  %r7845 = call i64 @rt_task_fail()
  store i64 %r7845, ptr %t7846
  %r7847 = load i64, ptr %t7846
  ret i64 %r7847
L7848:
  store i64 0, ptr %t7837
  br label %L7840
L7840:
  %r7849 = call i64 @rt_task_ready()
  store i64 %r7849, ptr %t7850
  store i64 40, ptr %t7851
  %r7852 = load i64, ptr %t7851
  %r7853 = load i64, ptr %t7851
  %r7854 = call i64 @malloc(i64 %r7853)
  store i64 %r7854, ptr %t7855
  %r7856 = load i64, ptr %t7855
  store i64 %r7856, ptr %t7857
  %r7858 = load i64, ptr %t7857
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
  %r7872 = call i64 @rt_m_prefix()
  store i64 %r7872, ptr %t7873
  %r7874 = call i64 @rt_m_task_alloc()
  store i64 %r7874, ptr %t7875
  %r7876 = call i64 @rt_task_fail()
  store i64 %r7876, ptr %t7877
  %r7878 = load i64, ptr %t7877
  ret i64 %r7878
L7879:
  store i64 0, ptr %t7868
  br label %L7871
L7871:
  %r7880 = load i64, ptr %t7857
  store i64 %r7880, ptr %t7881
  %r7882 = load i64, ptr %t7881
  store i64 0, ptr %t7883
  %r7884 = load i64, ptr %t7883
  %r7885 = call i64 @rt_poke(i64 %r7882,i64 %r7884)
  store i64 %r7885, ptr %t7886
  %r7887 = load i64, ptr %t7857
  store i64 %r7887, ptr %t7888
  store i64 8, ptr %t7889
  %r7890 = load i64, ptr %t7888
  %r7891 = load i64, ptr %t7889
  %r7892 = call i64 @rt_wadd(i64 %r7890, i64 %r7891, i64 7)
  store i64 %r7892, ptr %t7893
  %r7894 = load i64, ptr %t7893
  store i64 0, ptr %t7895
  %r7896 = load i64, ptr %t7895
  %r7897 = call i64 @rt_poke(i64 %r7894,i64 %r7896)
  store i64 %r7897, ptr %t7898
  %r7899 = load i64, ptr %t7857
  store i64 %r7899, ptr %t7900
  store i64 16, ptr %t7901
  %r7902 = load i64, ptr %t7900
  %r7903 = load i64, ptr %t7901
  %r7904 = call i64 @rt_wadd(i64 %r7902, i64 %r7903, i64 7)
  store i64 %r7904, ptr %t7905
  %r7906 = load i64, ptr %t7905
  store i64 0, ptr %t7907
  %r7908 = load i64, ptr %t7907
  %r7909 = call i64 @rt_poke(i64 %r7906,i64 %r7908)
  store i64 %r7909, ptr %t7910
  %r7911 = load i64, ptr %t7857
  store i64 %r7911, ptr %t7912
  store i64 24, ptr %t7913
  %r7914 = load i64, ptr %t7912
  %r7915 = load i64, ptr %t7913
  %r7916 = call i64 @rt_wadd(i64 %r7914, i64 %r7915, i64 7)
  store i64 %r7916, ptr %t7917
  %r7918 = load i64, ptr %t7917
  store i64 0, ptr %t7919
  %r7920 = load i64, ptr %t7919
  %r7921 = call i64 @rt_poke(i64 %r7918,i64 %r7920)
  store i64 %r7921, ptr %t7922
  %r7923 = load i64, ptr %t7857
  store i64 %r7923, ptr %t7924
  store i64 32, ptr %t7925
  %r7926 = load i64, ptr %t7924
  %r7927 = load i64, ptr %t7925
  %r7928 = call i64 @rt_wadd(i64 %r7926, i64 %r7927, i64 7)
  store i64 %r7928, ptr %t7929
  %r7930 = load i64, ptr %t7929
  %r7931 = load i64, ptr %t7781
  store i64 %r7931, ptr %t7932
  %r7933 = load i64, ptr %t7932
  %r7934 = call i64 @rt_poke(i64 %r7930,i64 %r7933)
  store i64 %r7934, ptr %t7935
  %r7936 = load i64, ptr %t7781
  store i64 %r7936, ptr %t7937
  store i64 0, ptr %t7938
  %r7939 = load i64, ptr %t7937
  %r7940 = load i64, ptr %t7938
  %r7941 = icmp sgt i64 %r7939, %r7940
  %r7942 = zext i1 %r7941 to i64
  store i64 %r7942, ptr %t7943
  %r7944 = load i64, ptr %t7943
  %r7945 = icmp ne i64 %r7944, 0
  store i64 zeroinitializer, ptr %t7946
  br i1 %r7945, label %L7947, label %L7949
L7947:
  %r7950 = load i64, ptr %t7781
  store i64 %r7950, ptr %t7951
  store i64 8, ptr %t7952
  %r7953 = load i64, ptr %t7951
  %r7954 = load i64, ptr %t7952
  %r7955 = call i64 @rt_wmul(i64 %r7953, i64 %r7954, i64 7)
  store i64 %r7955, ptr %t7956
  %r7957 = load i64, ptr %t7956
  %r7958 = load i64, ptr %t7956
  %r7959 = call i64 @malloc(i64 %r7958)
  store i64 %r7959, ptr %t7960
  %r7961 = load i64, ptr %t7960
  store i64 %r7961, ptr %t7962
  %r7963 = load i64, ptr %t7962
  store i64 %r7963, ptr %t7964
  store i64 0, ptr %t7965
  %r7966 = load i64, ptr %t7964
  %r7967 = load i64, ptr %t7965
  %r7968 = icmp eq i64 %r7966, %r7967
  %r7969 = zext i1 %r7968 to i64
  store i64 %r7969, ptr %t7970
  %r7971 = load i64, ptr %t7970
  %r7972 = icmp ne i64 %r7971, 0
  store i64 zeroinitializer, ptr %t7973
  br i1 %r7972, label %L7974, label %L7976
L7974:
  %r7977 = call i64 @rt_m_prefix()
  store i64 %r7977, ptr %t7978
  %r7979 = call i64 @rt_m_task_input()
  store i64 %r7979, ptr %t7980
  %r7981 = call i64 @rt_task_fail()
  store i64 %r7981, ptr %t7982
  %r7983 = load i64, ptr %t7982
  ret i64 %r7983
L7984:
  store i64 0, ptr %t7973
  br label %L7976
L7976:
  %r7985 = load i64, ptr %t7962
  store i64 %r7985, ptr %t7986
  %r7987 = load i64, ptr %t7986
  %r7988 = load i64, ptr %t7780
  store i64 %r7988, ptr %t7989
  %r7990 = load i64, ptr %t7989
  %r7991 = load i64, ptr %t7781
  store i64 %r7991, ptr %t7992
  store i64 8, ptr %t7993
  %r7994 = load i64, ptr %t7992
  %r7995 = load i64, ptr %t7993
  %r7996 = call i64 @rt_wmul(i64 %r7994, i64 %r7995, i64 7)
  store i64 %r7996, ptr %t7997
  %r7998 = load i64, ptr %t7997
  %r7999 = load i64, ptr %t7986
  %r8000 = load i64, ptr %t7989
  %r8001 = load i64, ptr %t7997
  %r8002 = call i64 @memcpy(i64 %r7999, i64 %r8000, i64 %r8001)
  store i64 %r8002, ptr %t8003
  %r8004 = load i64, ptr %t7857
  store i64 %r8004, ptr %t8005
  store i64 8, ptr %t8006
  %r8007 = load i64, ptr %t8005
  %r8008 = load i64, ptr %t8006
  %r8009 = call i64 @rt_wadd(i64 %r8007, i64 %r8008, i64 7)
  store i64 %r8009, ptr %t8010
  %r8011 = load i64, ptr %t8010
  %r8012 = load i64, ptr %t7962
  store i64 %r8012, ptr %t8013
  %r8014 = load i64, ptr %t8013
  %r8015 = call i64 @rt_poke(i64 %r8011,i64 %r8014)
  store i64 %r8015, ptr %t8016
  store i64 0, ptr %t7946
  br label %L7949
L7949:
  %r8017 = load i64, ptr %t7779
  store i64 %r8017, ptr %t8018
  %r8019 = load i64, ptr %t8018
  %r8020 = load i64, ptr %t7857
  store i64 %r8020, ptr %t8021
  %r8022 = load i64, ptr %t8021
  %r8023 = load i64, ptr %t8018
  %r8024 = load i64, ptr %t8021
  %r8025 = call i64 @tr_thread_start(i64 %r8023, i64 %r8024)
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
  %r8043 = call i64 @rt_m_prefix()
  store i64 %r8043, ptr %t8044
  %r8045 = call i64 @rt_m_task_start()
  store i64 %r8045, ptr %t8046
  %r8047 = call i64 @rt_task_fail()
  store i64 %r8047, ptr %t8048
  %r8049 = load i64, ptr %t8048
  ret i64 %r8049
L8050:
  store i64 0, ptr %t8039
  br label %L8042
L8042:
  %r8051 = load i64, ptr %t7857
  store i64 %r8051, ptr %t8052
  %r8053 = load i64, ptr %t8052
  %r8054 = load i64, ptr %t8028
  store i64 %r8054, ptr %t8055
  %r8056 = load i64, ptr %t8055
  %r8057 = call i64 @rt_poke(i64 %r8053,i64 %r8056)
  store i64 %r8057, ptr %t8058
  %r8059 = load i64, ptr %t7857
  store i64 %r8059, ptr %t8060
  %r8061 = load i64, ptr %t8060
  ret i64 %r8061
}
define i64 @rt_task_join(i64 %a186) {
entry:
  %t8062 = alloca i64
  %t8064 = alloca i64
  %t8067 = alloca i64
  %t8071 = alloca i64
  %t8073 = alloca i64
  %t8075 = alloca i64
  %t8076 = alloca i64
  %t8081 = alloca i64
  %t8089 = alloca i64
  %t8091 = alloca i64
  %t8093 = alloca i64
  %t8084 = alloca i64
  %t8097 = alloca i64
  %t8098 = alloca i64
  %t8102 = alloca i64
  %t8105 = alloca i64
  %t8107 = alloca i64
  %t8109 = alloca i64
  %t8110 = alloca i64
  %t8114 = alloca i64
  %t8117 = alloca i64
  %t8118 = alloca i64
  %t8123 = alloca i64
  %t8131 = alloca i64
  %t8132 = alloca i64
  %t8136 = alloca i64
  %t8139 = alloca i64
  %t8126 = alloca i64
  %t8143 = alloca i64
  %t8147 = alloca i64
  store i64 %a186, ptr %t8062
  %r8063 = load i64, ptr %t8062
  store i64 %r8063, ptr %t8064
  %r8065 = load i64, ptr %t8064
  %r8066 = call i64 @rt_peek(i64 %r8065)
  store i64 %r8066, ptr %t8067
  %r8068 = load i64, ptr %t8067
  %r8069 = load i64, ptr %t8067
  %r8070 = call i64 @tr_thread_join(i64 %r8069)
  store i64 %r8070, ptr %t8071
  %r8072 = load i64, ptr %t8071
  store i64 %r8072, ptr %t8073
  %r8074 = load i64, ptr %t8073
  store i64 %r8074, ptr %t8075
  store i64 0, ptr %t8076
  %r8077 = load i64, ptr %t8075
  %r8078 = load i64, ptr %t8076
  %r8079 = icmp eq i64 %r8077, %r8078
  %r8080 = zext i1 %r8079 to i64
  store i64 %r8080, ptr %t8081
  %r8082 = load i64, ptr %t8081
  %r8083 = icmp ne i64 %r8082, 0
  store i64 zeroinitializer, ptr %t8084
  br i1 %r8083, label %L8085, label %L8087
L8085:
  %r8088 = call i64 @rt_m_prefix()
  store i64 %r8088, ptr %t8089
  %r8090 = call i64 @rt_m_task_join()
  store i64 %r8090, ptr %t8091
  %r8092 = call i64 @rt_task_fail()
  store i64 %r8092, ptr %t8093
  %r8094 = load i64, ptr %t8093
  ret i64 %r8094
L8095:
  store i64 0, ptr %t8084
  br label %L8087
L8087:
  %r8096 = load i64, ptr %t8062
  store i64 %r8096, ptr %t8097
  store i64 16, ptr %t8098
  %r8099 = load i64, ptr %t8097
  %r8100 = load i64, ptr %t8098
  %r8101 = call i64 @rt_wadd(i64 %r8099, i64 %r8100, i64 7)
  store i64 %r8101, ptr %t8102
  %r8103 = load i64, ptr %t8102
  %r8104 = call i64 @rt_peek(i64 %r8103)
  store i64 %r8104, ptr %t8105
  %r8106 = load i64, ptr %t8105
  store i64 %r8106, ptr %t8107
  %r8108 = load i64, ptr %t8062
  store i64 %r8108, ptr %t8109
  store i64 8, ptr %t8110
  %r8111 = load i64, ptr %t8109
  %r8112 = load i64, ptr %t8110
  %r8113 = call i64 @rt_wadd(i64 %r8111, i64 %r8112, i64 7)
  store i64 %r8113, ptr %t8114
  %r8115 = load i64, ptr %t8114
  %r8116 = call i64 @rt_peek(i64 %r8115)
  store i64 %r8116, ptr %t8117
  store i64 0, ptr %t8118
  %r8119 = load i64, ptr %t8117
  %r8120 = load i64, ptr %t8118
  %r8121 = icmp ne i64 %r8119, %r8120
  %r8122 = zext i1 %r8121 to i64
  store i64 %r8122, ptr %t8123
  %r8124 = load i64, ptr %t8123
  %r8125 = icmp ne i64 %r8124, 0
  store i64 zeroinitializer, ptr %t8126
  br i1 %r8125, label %L8127, label %L8129
L8127:
  %r8130 = load i64, ptr %t8062
  store i64 %r8130, ptr %t8131
  store i64 8, ptr %t8132
  %r8133 = load i64, ptr %t8131
  %r8134 = load i64, ptr %t8132
  %r8135 = call i64 @rt_wadd(i64 %r8133, i64 %r8134, i64 7)
  store i64 %r8135, ptr %t8136
  %r8137 = load i64, ptr %t8136
  %r8138 = call i64 @rt_peek(i64 %r8137)
  store i64 %r8138, ptr %t8139
  %r8140 = load i64, ptr %t8139
  %r8141 = load i64, ptr %t8139
  call void @free(i64 %r8141)
  store i64 0, ptr %t8126
  br label %L8129
L8129:
  %r8142 = load i64, ptr %t8062
  store i64 %r8142, ptr %t8143
  %r8144 = load i64, ptr %t8143
  %r8145 = load i64, ptr %t8143
  call void @free(i64 %r8145)
  %r8146 = load i64, ptr %t8107
  store i64 %r8146, ptr %t8147
  %r8148 = load i64, ptr %t8147
  ret i64 %r8148
}
define i64 @rt_task_cancel(i64 %a187) {
entry:
  %t8149 = alloca i64
  %t8151 = alloca i64
  %t8153 = alloca i64
  %t8154 = alloca i64
  %t8158 = alloca i64
  %t8160 = alloca i64
  %t8163 = alloca i64
  %t8165 = alloca i64
  %t8167 = alloca i64
  %t8170 = alloca i64
  %t8171 = alloca i64
  store i64 %a187, ptr %t8149
  %r8150 = call i64 @rt_lock()
  store i64 %r8150, ptr %t8151
  %r8152 = load i64, ptr %t8149
  store i64 %r8152, ptr %t8153
  store i64 24, ptr %t8154
  %r8155 = load i64, ptr %t8153
  %r8156 = load i64, ptr %t8154
  %r8157 = call i64 @rt_wadd(i64 %r8155, i64 %r8156, i64 7)
  store i64 %r8157, ptr %t8158
  %r8159 = load i64, ptr %t8158
  store i64 1, ptr %t8160
  %r8161 = load i64, ptr %t8160
  %r8162 = call i64 @rt_poke(i64 %r8159,i64 %r8161)
  store i64 %r8162, ptr %t8163
  %r8164 = call i64 @rt_unlock()
  store i64 %r8164, ptr %t8165
  %r8166 = load i64, ptr %t8149
  store i64 %r8166, ptr %t8167
  %r8168 = load i64, ptr %t8167
  %r8169 = call i64 @rt_task_join(i64 %r8168)
  store i64 %r8169, ptr %t8170
  store i64 0, ptr %t8171
  %r8172 = load i64, ptr %t8171
  ret i64 %r8172
}
define i64 @rt_task_cancelled() {
entry:
  %t8173 = alloca i64
  %t8176 = alloca i64
  %t8178 = alloca i64
  %t8180 = alloca i64
  %t8181 = alloca i64
  %t8186 = alloca i64
  %t8193 = alloca i64
  %t8189 = alloca i64
  %t8197 = alloca i64
  %t8199 = alloca i64
  %t8200 = alloca i64
  %t8204 = alloca i64
  %t8207 = alloca i64
  %t8209 = alloca i64
  %t8211 = alloca i64
  %t8213 = alloca i64
  %t8214 = alloca i64
  %t8219 = alloca i64
  %t8226 = alloca i64
  %t8222 = alloca i64
  %t8229 = alloca i64
  store i64 14, ptr %t8173
  %r8174 = load i64, ptr %t8173
  %r8175 = call i64 @rt_st(i64 %r8174)
  store i64 %r8175, ptr %t8176
  %r8177 = load i64, ptr %t8176
  store i64 %r8177, ptr %t8178
  %r8179 = load i64, ptr %t8178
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
  br i1 %r8188, label %L8190, label %L8192
L8190:
  store i64 0, ptr %t8193
  %r8194 = load i64, ptr %t8193
  ret i64 %r8194
L8195:
  store i64 0, ptr %t8189
  br label %L8192
L8192:
  %r8196 = call i64 @rt_lock()
  store i64 %r8196, ptr %t8197
  %r8198 = load i64, ptr %t8178
  store i64 %r8198, ptr %t8199
  store i64 24, ptr %t8200
  %r8201 = load i64, ptr %t8199
  %r8202 = load i64, ptr %t8200
  %r8203 = call i64 @rt_wadd(i64 %r8201, i64 %r8202, i64 7)
  store i64 %r8203, ptr %t8204
  %r8205 = load i64, ptr %t8204
  %r8206 = call i64 @rt_peek(i64 %r8205)
  store i64 %r8206, ptr %t8207
  %r8208 = load i64, ptr %t8207
  store i64 %r8208, ptr %t8209
  %r8210 = call i64 @rt_unlock()
  store i64 %r8210, ptr %t8211
  %r8212 = load i64, ptr %t8209
  store i64 %r8212, ptr %t8213
  store i64 0, ptr %t8214
  %r8215 = load i64, ptr %t8213
  %r8216 = load i64, ptr %t8214
  %r8217 = icmp ne i64 %r8215, %r8216
  %r8218 = zext i1 %r8217 to i64
  store i64 %r8218, ptr %t8219
  %r8220 = load i64, ptr %t8219
  %r8221 = icmp ne i64 %r8220, 0
  store i64 zeroinitializer, ptr %t8222
  br i1 %r8221, label %L8223, label %L8225
L8223:
  store i64 1, ptr %t8226
  %r8227 = load i64, ptr %t8226
  ret i64 %r8227
L8228:
  store i64 0, ptr %t8222
  br label %L8225
L8225:
  store i64 0, ptr %t8229
  %r8230 = load i64, ptr %t8229
  ret i64 %r8230
}
define i64 @rt_task_enter(i64 %a188) {
entry:
  %t8231 = alloca i64
  %t8232 = alloca i64
  %t8235 = alloca i64
  %t8238 = alloca i64
  %t8239 = alloca i64
  store i64 %a188, ptr %t8231
  store i64 14, ptr %t8232
  %r8233 = load i64, ptr %t8232
  %r8234 = load i64, ptr %t8231
  store i64 %r8234, ptr %t8235
  %r8236 = load i64, ptr %t8235
  %r8237 = call i64 @rt_set_st(i64 %r8233,i64 %r8236)
  store i64 %r8237, ptr %t8238
  store i64 0, ptr %t8239
  %r8240 = load i64, ptr %t8239
  ret i64 %r8240
}
define i64 @rt_task_cells(i64 %a189) {
entry:
  %t8241 = alloca i64
  %t8243 = alloca i64
  %t8244 = alloca i64
  %t8248 = alloca i64
  %t8251 = alloca i64
  store i64 %a189, ptr %t8241
  %r8242 = load i64, ptr %t8241
  store i64 %r8242, ptr %t8243
  store i64 8, ptr %t8244
  %r8245 = load i64, ptr %t8243
  %r8246 = load i64, ptr %t8244
  %r8247 = call i64 @rt_wadd(i64 %r8245, i64 %r8246, i64 7)
  store i64 %r8247, ptr %t8248
  %r8249 = load i64, ptr %t8248
  %r8250 = call i64 @rt_peek(i64 %r8249)
  store i64 %r8250, ptr %t8251
  %r8252 = load i64, ptr %t8251
  ret i64 %r8252
}
define i64 @rt_task_leave(i64 %a190,i64 %a191) {
entry:
  %t8253 = alloca i64
  %t8254 = alloca i64
  %t8256 = alloca i64
  %t8257 = alloca i64
  %t8261 = alloca i64
  %t8264 = alloca i64
  %t8267 = alloca i64
  %t8268 = alloca i64
  %t8271 = alloca i64
  %t8272 = alloca i64
  %t8277 = alloca i64
  %t8279 = alloca i64
  %t8284 = alloca i64
  %t8287 = alloca i64
  %t8288 = alloca i64
  %t8293 = alloca i64
  %t8295 = alloca i64
  %t8300 = alloca i64
  %t8303 = alloca i64
  %t8304 = alloca i64
  %t8309 = alloca i64
  %t8312 = alloca i64
  %t8317 = alloca i64
  %t8320 = alloca i64
  %t8321 = alloca i64
  %t8326 = alloca i64
  %t8336 = alloca i64
  %t8331 = alloca i64
  %t8338 = alloca i64
  %t8339 = alloca i64
  store i64 %a190, ptr %t8253
  store i64 %a191, ptr %t8254
  %r8255 = load i64, ptr %t8253
  store i64 %r8255, ptr %t8256
  store i64 16, ptr %t8257
  %r8258 = load i64, ptr %t8256
  %r8259 = load i64, ptr %t8257
  %r8260 = call i64 @rt_wadd(i64 %r8258, i64 %r8259, i64 7)
  store i64 %r8260, ptr %t8261
  %r8262 = load i64, ptr %t8261
  %r8263 = load i64, ptr %t8254
  store i64 %r8263, ptr %t8264
  %r8265 = load i64, ptr %t8264
  %r8266 = call i64 @rt_poke(i64 %r8262,i64 %r8265)
  store i64 %r8266, ptr %t8267
  store i64 3, ptr %t8268
  %r8269 = load i64, ptr %t8268
  %r8270 = call i64 @rt_shared(i64 %r8269)
  store i64 %r8270, ptr %t8271
  store i64 0, ptr %t8272
  %r8273 = load i64, ptr %t8271
  %r8274 = load i64, ptr %t8272
  %r8275 = icmp ne i64 %r8273, %r8274
  %r8276 = zext i1 %r8275 to i64
  store i64 %r8276, ptr %t8277
  %r8278 = load i64, ptr %t8277
  store i64 %r8278, ptr %t8279
  %r8280 = load i64, ptr %t8279
  %r8281 = icmp ne i64 %r8280, 0
  br i1 %r8281, label %L8282, label %L8283
L8282:
  store i64 4, ptr %t8284
  %r8285 = load i64, ptr %t8284
  %r8286 = call i64 @rt_st(i64 %r8285)
  store i64 %r8286, ptr %t8287
  store i64 0, ptr %t8288
  %r8289 = load i64, ptr %t8287
  %r8290 = load i64, ptr %t8288
  %r8291 = icmp ne i64 %r8289, %r8290
  %r8292 = zext i1 %r8291 to i64
  store i64 %r8292, ptr %t8293
  %r8294 = load i64, ptr %t8293
  store i64 %r8294, ptr %t8295
  %r8296 = load i64, ptr %t8295
  %r8297 = icmp ne i64 %r8296, 0
  br i1 %r8297, label %L8299, label %L8298
L8298:
  store i64 9, ptr %t8300
  %r8301 = load i64, ptr %t8300
  %r8302 = call i64 @rt_st(i64 %r8301)
  store i64 %r8302, ptr %t8303
  store i64 0, ptr %t8304
  %r8305 = load i64, ptr %t8303
  %r8306 = load i64, ptr %t8304
  %r8307 = icmp ne i64 %r8305, %r8306
  %r8308 = zext i1 %r8307 to i64
  store i64 %r8308, ptr %t8309
  %r8310 = load i64, ptr %t8309
  store i64 %r8310, ptr %t8295
  br label %L8299
L8299:
  %r8311 = load i64, ptr %t8295
  store i64 %r8311, ptr %t8312
  %r8313 = load i64, ptr %t8312
  %r8314 = icmp ne i64 %r8313, 0
  br i1 %r8314, label %L8316, label %L8315
L8315:
  store i64 10, ptr %t8317
  %r8318 = load i64, ptr %t8317
  %r8319 = call i64 @rt_st(i64 %r8318)
  store i64 %r8319, ptr %t8320
  store i64 0, ptr %t8321
  %r8322 = load i64, ptr %t8320
  %r8323 = load i64, ptr %t8321
  %r8324 = icmp ne i64 %r8322, %r8323
  %r8325 = zext i1 %r8324 to i64
  store i64 %r8325, ptr %t8326
  %r8327 = load i64, ptr %t8326
  store i64 %r8327, ptr %t8312
  br label %L8316
L8316:
  %r8328 = load i64, ptr %t8312
  store i64 %r8328, ptr %t8279
  br label %L8283
L8283:
  %r8329 = load i64, ptr %t8279
  %r8330 = icmp ne i64 %r8329, 0
  store i64 zeroinitializer, ptr %t8331
  br i1 %r8330, label %L8332, label %L8334
L8332:
  %r8335 = call i64 @rt_report_leak()
  store i64 %r8335, ptr %t8336
  store i64 0, ptr %t8331
  br label %L8334
L8334:
  %r8337 = call i64 @rt_free_tables()
  store i64 %r8337, ptr %t8338
  store i64 0, ptr %t8339
  %r8340 = load i64, ptr %t8339
  ret i64 %r8340
}
define i64 @rt_report_leak() {
entry:
  %t8342 = alloca i64
  %t8343 = alloca i64
  %t8346 = alloca i64
  %t8349 = alloca i64
  %t8351 = alloca i64
  %t8352 = alloca i64
  %t8355 = alloca i64
  %t8358 = alloca i64
  %t8360 = alloca i64
  %t8361 = alloca i64
  %t8364 = alloca i64
  %t8367 = alloca i64
  %t8368 = alloca i64
  %t8371 = alloca i64
  %r8341 = call i64 @rt_m_task_leak()
  store i64 %r8341, ptr %t8342
  store i64 4, ptr %t8343
  %r8344 = load i64, ptr %t8343
  %r8345 = call i64 @rt_st(i64 %r8344)
  store i64 %r8345, ptr %t8346
  %r8347 = load i64, ptr %t8346
  %r8348 = call i64 @rt_err_int(i64 %r8347)
  store i64 %r8348, ptr %t8349
  %r8350 = call i64 @rt_m_stats_b()
  store i64 %r8350, ptr %t8351
  store i64 9, ptr %t8352
  %r8353 = load i64, ptr %t8352
  %r8354 = call i64 @rt_st(i64 %r8353)
  store i64 %r8354, ptr %t8355
  %r8356 = load i64, ptr %t8355
  %r8357 = call i64 @rt_err_int(i64 %r8356)
  store i64 %r8357, ptr %t8358
  %r8359 = call i64 @rt_m_stats_c()
  store i64 %r8359, ptr %t8360
  store i64 10, ptr %t8361
  %r8362 = load i64, ptr %t8361
  %r8363 = call i64 @rt_st(i64 %r8362)
  store i64 %r8363, ptr %t8364
  %r8365 = load i64, ptr %t8364
  %r8366 = call i64 @rt_err_int(i64 %r8365)
  store i64 %r8366, ptr %t8367
  store i64 10, ptr %t8368
  %r8369 = load i64, ptr %t8368
  %r8370 = call i64 @rt_err(i64 %r8369)
  store i64 %r8370, ptr %t8371
  ret i64 0
}
define i64 @rt_free_tables() {
entry:
  %t8372 = alloca i64
  %t8375 = alloca i64
  %t8376 = alloca i64
  %t8381 = alloca i64
  %t8388 = alloca i64
  %t8391 = alloca i64
  %t8384 = alloca i64
  %t8394 = alloca i64
  %t8397 = alloca i64
  %t8398 = alloca i64
  %t8403 = alloca i64
  %t8410 = alloca i64
  %t8413 = alloca i64
  %t8406 = alloca i64
  %t8416 = alloca i64
  %t8418 = alloca i64
  %t8421 = alloca i64
  %t8422 = alloca i64
  %t8424 = alloca i64
  %t8427 = alloca i64
  store i64 0, ptr %t8372
  %r8373 = load i64, ptr %t8372
  %r8374 = call i64 @rt_st(i64 %r8373)
  store i64 %r8374, ptr %t8375
  store i64 0, ptr %t8376
  %r8377 = load i64, ptr %t8375
  %r8378 = load i64, ptr %t8376
  %r8379 = icmp ne i64 %r8377, %r8378
  %r8380 = zext i1 %r8379 to i64
  store i64 %r8380, ptr %t8381
  %r8382 = load i64, ptr %t8381
  %r8383 = icmp ne i64 %r8382, 0
  store i64 zeroinitializer, ptr %t8384
  br i1 %r8383, label %L8385, label %L8387
L8385:
  store i64 0, ptr %t8388
  %r8389 = load i64, ptr %t8388
  %r8390 = call i64 @rt_st(i64 %r8389)
  store i64 %r8390, ptr %t8391
  %r8392 = load i64, ptr %t8391
  %r8393 = load i64, ptr %t8391
  call void @free(i64 %r8393)
  store i64 0, ptr %t8384
  br label %L8387
L8387:
  store i64 5, ptr %t8394
  %r8395 = load i64, ptr %t8394
  %r8396 = call i64 @rt_st(i64 %r8395)
  store i64 %r8396, ptr %t8397
  store i64 0, ptr %t8398
  %r8399 = load i64, ptr %t8397
  %r8400 = load i64, ptr %t8398
  %r8401 = icmp ne i64 %r8399, %r8400
  %r8402 = zext i1 %r8401 to i64
  store i64 %r8402, ptr %t8403
  %r8404 = load i64, ptr %t8403
  %r8405 = icmp ne i64 %r8404, 0
  store i64 zeroinitializer, ptr %t8406
  br i1 %r8405, label %L8407, label %L8409
L8407:
  store i64 5, ptr %t8410
  %r8411 = load i64, ptr %t8410
  %r8412 = call i64 @rt_st(i64 %r8411)
  store i64 %r8412, ptr %t8413
  %r8414 = load i64, ptr %t8413
  %r8415 = load i64, ptr %t8413
  call void @free(i64 %r8415)
  store i64 0, ptr %t8406
  br label %L8409
L8409:
  store i64 0, ptr %t8416
  %r8417 = load i64, ptr %t8416
  store i64 0, ptr %t8418
  %r8419 = load i64, ptr %t8418
  %r8420 = call i64 @rt_set_st(i64 %r8417,i64 %r8419)
  store i64 %r8420, ptr %t8421
  store i64 5, ptr %t8422
  %r8423 = load i64, ptr %t8422
  store i64 0, ptr %t8424
  %r8425 = load i64, ptr %t8424
  %r8426 = call i64 @rt_set_st(i64 %r8423,i64 %r8425)
  store i64 %r8426, ptr %t8427
  ret i64 0
}
define i64 @rt_task_emit(i64 %a192,i64 %a193) {
entry:
  %t8428 = alloca i64
  %t8429 = alloca i64
  %t8431 = alloca i64
  %t8432 = alloca i64
  %t8436 = alloca i64
  %t8438 = alloca i64
  %t8440 = alloca i64
  %t8441 = alloca i64
  %t8446 = alloca i64
  %t8454 = alloca i64
  %t8456 = alloca i64
  %t8458 = alloca i64
  %t8449 = alloca i64
  %t8462 = alloca i64
  %t8465 = alloca i64
  %t8468 = alloca i64
  %t8470 = alloca i64
  %t8471 = alloca i64
  %t8475 = alloca i64
  %t8478 = alloca i64
  %t8481 = alloca i64
  %t8483 = alloca i64
  %t8484 = alloca i64
  %t8488 = alloca i64
  %t8490 = alloca i64
  %t8493 = alloca i64
  %t8495 = alloca i64
  %t8496 = alloca i64
  %t8499 = alloca i64
  %t8500 = alloca i64
  %t8505 = alloca i64
  %t8512 = alloca i64
  %t8515 = alloca i64
  %t8518 = alloca i64
  %t8519 = alloca i64
  %t8522 = alloca i64
  %t8523 = alloca i64
  %t8527 = alloca i64
  %t8530 = alloca i64
  %t8533 = alloca i64
  %t8508 = alloca i64
  %t8534 = alloca i64
  %t8537 = alloca i64
  %t8540 = alloca i64
  %t8542 = alloca i64
  %t8543 = alloca i64
  store i64 %a192, ptr %t8428
  store i64 %a193, ptr %t8429
  %r8430 = call i64 @rt_task_ready()
  store i64 %r8430, ptr %t8431
  store i64 24, ptr %t8432
  %r8433 = load i64, ptr %t8432
  %r8434 = load i64, ptr %t8432
  %r8435 = call i64 @malloc(i64 %r8434)
  store i64 %r8435, ptr %t8436
  %r8437 = load i64, ptr %t8436
  store i64 %r8437, ptr %t8438
  %r8439 = load i64, ptr %t8438
  store i64 %r8439, ptr %t8440
  store i64 0, ptr %t8441
  %r8442 = load i64, ptr %t8440
  %r8443 = load i64, ptr %t8441
  %r8444 = icmp eq i64 %r8442, %r8443
  %r8445 = zext i1 %r8444 to i64
  store i64 %r8445, ptr %t8446
  %r8447 = load i64, ptr %t8446
  %r8448 = icmp ne i64 %r8447, 0
  store i64 zeroinitializer, ptr %t8449
  br i1 %r8448, label %L8450, label %L8452
L8450:
  %r8453 = call i64 @rt_m_prefix()
  store i64 %r8453, ptr %t8454
  %r8455 = call i64 @rt_m_sig_alloc()
  store i64 %r8455, ptr %t8456
  %r8457 = call i64 @rt_task_fail()
  store i64 %r8457, ptr %t8458
  %r8459 = load i64, ptr %t8458
  ret i64 %r8459
L8460:
  store i64 0, ptr %t8449
  br label %L8452
L8452:
  %r8461 = load i64, ptr %t8438
  store i64 %r8461, ptr %t8462
  %r8463 = load i64, ptr %t8462
  %r8464 = load i64, ptr %t8428
  store i64 %r8464, ptr %t8465
  %r8466 = load i64, ptr %t8465
  %r8467 = call i64 @rt_poke(i64 %r8463,i64 %r8466)
  store i64 %r8467, ptr %t8468
  %r8469 = load i64, ptr %t8438
  store i64 %r8469, ptr %t8470
  store i64 8, ptr %t8471
  %r8472 = load i64, ptr %t8470
  %r8473 = load i64, ptr %t8471
  %r8474 = call i64 @rt_wadd(i64 %r8472, i64 %r8473, i64 7)
  store i64 %r8474, ptr %t8475
  %r8476 = load i64, ptr %t8475
  %r8477 = load i64, ptr %t8429
  store i64 %r8477, ptr %t8478
  %r8479 = load i64, ptr %t8478
  %r8480 = call i64 @rt_poke(i64 %r8476,i64 %r8479)
  store i64 %r8480, ptr %t8481
  %r8482 = load i64, ptr %t8438
  store i64 %r8482, ptr %t8483
  store i64 16, ptr %t8484
  %r8485 = load i64, ptr %t8483
  %r8486 = load i64, ptr %t8484
  %r8487 = call i64 @rt_wadd(i64 %r8485, i64 %r8486, i64 7)
  store i64 %r8487, ptr %t8488
  %r8489 = load i64, ptr %t8488
  store i64 0, ptr %t8490
  %r8491 = load i64, ptr %t8490
  %r8492 = call i64 @rt_poke(i64 %r8489,i64 %r8491)
  store i64 %r8492, ptr %t8493
  %r8494 = call i64 @rt_lock()
  store i64 %r8494, ptr %t8495
  store i64 1, ptr %t8496
  %r8497 = load i64, ptr %t8496
  %r8498 = call i64 @rt_shared(i64 %r8497)
  store i64 %r8498, ptr %t8499
  store i64 0, ptr %t8500
  %r8501 = load i64, ptr %t8499
  %r8502 = load i64, ptr %t8500
  %r8503 = icmp eq i64 %r8501, %r8502
  %r8504 = zext i1 %r8503 to i64
  store i64 %r8504, ptr %t8505
  %r8506 = load i64, ptr %t8505
  %r8507 = icmp ne i64 %r8506, 0
  store i64 zeroinitializer, ptr %t8508
  br i1 %r8507, label %L8509, label %L8510
L8509:
  store i64 0, ptr %t8512
  %r8513 = load i64, ptr %t8512
  %r8514 = load i64, ptr %t8438
  store i64 %r8514, ptr %t8515
  %r8516 = load i64, ptr %t8515
  %r8517 = call i64 @rt_set_shared(i64 %r8513,i64 %r8516)
  store i64 %r8517, ptr %t8518
  store i64 0, ptr %t8508
  br label %L8511
L8510:
  store i64 1, ptr %t8519
  %r8520 = load i64, ptr %t8519
  %r8521 = call i64 @rt_shared(i64 %r8520)
  store i64 %r8521, ptr %t8522
  store i64 16, ptr %t8523
  %r8524 = load i64, ptr %t8522
  %r8525 = load i64, ptr %t8523
  %r8526 = call i64 @rt_wadd(i64 %r8524, i64 %r8525, i64 7)
  store i64 %r8526, ptr %t8527
  %r8528 = load i64, ptr %t8527
  %r8529 = load i64, ptr %t8438
  store i64 %r8529, ptr %t8530
  %r8531 = load i64, ptr %t8530
  %r8532 = call i64 @rt_poke(i64 %r8528,i64 %r8531)
  store i64 %r8532, ptr %t8533
  store i64 0, ptr %t8508
  br label %L8511
L8511:
  store i64 1, ptr %t8534
  %r8535 = load i64, ptr %t8534
  %r8536 = load i64, ptr %t8438
  store i64 %r8536, ptr %t8537
  %r8538 = load i64, ptr %t8537
  %r8539 = call i64 @rt_set_shared(i64 %r8535,i64 %r8538)
  store i64 %r8539, ptr %t8540
  call void @tr_wake()
  %r8541 = call i64 @rt_unlock()
  store i64 %r8541, ptr %t8542
  store i64 0, ptr %t8543
  %r8544 = load i64, ptr %t8543
  ret i64 %r8544
}
define i64 @rt_task_listen(i64 %a194) {
entry:
  %t8545 = alloca i64
  %t8547 = alloca i64
  %t8549 = alloca i64
  %t8552 = alloca i64
  %t8554 = alloca i64
  %t8555 = alloca i64
  %t8558 = alloca i64
  %t8560 = alloca i64
  %t8565 = alloca i64
  %t8566 = alloca i64
  %t8571 = alloca i64
  %t8575 = alloca i64
  %t8578 = alloca i64
  %t8580 = alloca i64
  %t8585 = alloca i64
  %t8593 = alloca i64
  %t8594 = alloca i64
  %t8599 = alloca i64
  %t8606 = alloca i64
  %t8609 = alloca i64
  %t8610 = alloca i64
  %t8614 = alloca i64
  %t8617 = alloca i64
  %t8620 = alloca i64
  %t8622 = alloca i64
  %t8623 = alloca i64
  %t8627 = alloca i64
  %t8630 = alloca i64
  %t8631 = alloca i64
  %t8635 = alloca i64
  %t8638 = alloca i64
  %t8641 = alloca i64
  %t8602 = alloca i64
  %t8642 = alloca i64
  %t8645 = alloca i64
  %t8647 = alloca i64
  %t8652 = alloca i64
  %t8659 = alloca i64
  %t8662 = alloca i64
  %t8665 = alloca i64
  %t8655 = alloca i64
  %t8667 = alloca i64
  %t8668 = alloca i64
  %t8672 = alloca i64
  %t8675 = alloca i64
  %t8677 = alloca i64
  %t8679 = alloca i64
  %t8683 = alloca i64
  %t8685 = alloca i64
  %t8588 = alloca i64
  %t8689 = alloca i64
  %t8692 = alloca i64
  %t8693 = alloca i64
  %t8697 = alloca i64
  %t8700 = alloca i64
  %t8703 = alloca i64
  %t8705 = alloca i64
  %t8707 = alloca i64
  %t8708 = alloca i64
  %t8713 = alloca i64
  %t8721 = alloca i64
  %t8723 = alloca i64
  %t8725 = alloca i64
  %t8727 = alloca i64
  %t8716 = alloca i64
  store i64 %a194, ptr %t8545
  %r8546 = call i64 @rt_task_ready()
  store i64 %r8546, ptr %t8547
  %r8548 = call i64 @rt_lock()
  store i64 %r8548, ptr %t8549
  br label %L8550
L8550:
  store i64 0, ptr %t8552
  %r8553 = load i64, ptr %t8552
  store i64 %r8553, ptr %t8554
  store i64 0, ptr %t8555
  %r8556 = load i64, ptr %t8555
  %r8557 = call i64 @rt_shared(i64 %r8556)
  store i64 %r8557, ptr %t8558
  %r8559 = load i64, ptr %t8558
  store i64 %r8559, ptr %t8560
  br label %L8561
L8561:
  %r8564 = load i64, ptr %t8560
  store i64 %r8564, ptr %t8565
  store i64 0, ptr %t8566
  %r8567 = load i64, ptr %t8565
  %r8568 = load i64, ptr %t8566
  %r8569 = icmp ne i64 %r8567, %r8568
  %r8570 = zext i1 %r8569 to i64
  store i64 %r8570, ptr %t8571
  %r8572 = load i64, ptr %t8571
  %r8573 = icmp ne i64 %r8572, 0
  br i1 %r8573, label %L8562, label %L8563
L8562:
  %r8574 = load i64, ptr %t8560
  store i64 %r8574, ptr %t8575
  %r8576 = load i64, ptr %t8575
  %r8577 = call i64 @rt_peek(i64 %r8576)
  store i64 %r8577, ptr %t8578
  %r8579 = load i64, ptr %t8545
  store i64 %r8579, ptr %t8580
  %r8581 = load i64, ptr %t8578
  %r8582 = load i64, ptr %t8580
  %r8583 = icmp eq i64 %r8581, %r8582
  %r8584 = zext i1 %r8583 to i64
  store i64 %r8584, ptr %t8585
  %r8586 = load i64, ptr %t8585
  %r8587 = icmp ne i64 %r8586, 0
  store i64 zeroinitializer, ptr %t8588
  br i1 %r8587, label %L8589, label %L8591
L8589:
  %r8592 = load i64, ptr %t8554
  store i64 %r8592, ptr %t8593
  store i64 0, ptr %t8594
  %r8595 = load i64, ptr %t8593
  %r8596 = load i64, ptr %t8594
  %r8597 = icmp eq i64 %r8595, %r8596
  %r8598 = zext i1 %r8597 to i64
  store i64 %r8598, ptr %t8599
  %r8600 = load i64, ptr %t8599
  %r8601 = icmp ne i64 %r8600, 0
  store i64 zeroinitializer, ptr %t8602
  br i1 %r8601, label %L8603, label %L8604
L8603:
  store i64 0, ptr %t8606
  %r8607 = load i64, ptr %t8606
  %r8608 = load i64, ptr %t8560
  store i64 %r8608, ptr %t8609
  store i64 16, ptr %t8610
  %r8611 = load i64, ptr %t8609
  %r8612 = load i64, ptr %t8610
  %r8613 = call i64 @rt_wadd(i64 %r8611, i64 %r8612, i64 7)
  store i64 %r8613, ptr %t8614
  %r8615 = load i64, ptr %t8614
  %r8616 = call i64 @rt_peek(i64 %r8615)
  store i64 %r8616, ptr %t8617
  %r8618 = load i64, ptr %t8617
  %r8619 = call i64 @rt_set_shared(i64 %r8607,i64 %r8618)
  store i64 %r8619, ptr %t8620
  store i64 0, ptr %t8602
  br label %L8605
L8604:
  %r8621 = load i64, ptr %t8554
  store i64 %r8621, ptr %t8622
  store i64 16, ptr %t8623
  %r8624 = load i64, ptr %t8622
  %r8625 = load i64, ptr %t8623
  %r8626 = call i64 @rt_wadd(i64 %r8624, i64 %r8625, i64 7)
  store i64 %r8626, ptr %t8627
  %r8628 = load i64, ptr %t8627
  %r8629 = load i64, ptr %t8560
  store i64 %r8629, ptr %t8630
  store i64 16, ptr %t8631
  %r8632 = load i64, ptr %t8630
  %r8633 = load i64, ptr %t8631
  %r8634 = call i64 @rt_wadd(i64 %r8632, i64 %r8633, i64 7)
  store i64 %r8634, ptr %t8635
  %r8636 = load i64, ptr %t8635
  %r8637 = call i64 @rt_peek(i64 %r8636)
  store i64 %r8637, ptr %t8638
  %r8639 = load i64, ptr %t8638
  %r8640 = call i64 @rt_poke(i64 %r8628,i64 %r8639)
  store i64 %r8640, ptr %t8641
  store i64 0, ptr %t8602
  br label %L8605
L8605:
  store i64 1, ptr %t8642
  %r8643 = load i64, ptr %t8642
  %r8644 = call i64 @rt_shared(i64 %r8643)
  store i64 %r8644, ptr %t8645
  %r8646 = load i64, ptr %t8560
  store i64 %r8646, ptr %t8647
  %r8648 = load i64, ptr %t8645
  %r8649 = load i64, ptr %t8647
  %r8650 = icmp eq i64 %r8648, %r8649
  %r8651 = zext i1 %r8650 to i64
  store i64 %r8651, ptr %t8652
  %r8653 = load i64, ptr %t8652
  %r8654 = icmp ne i64 %r8653, 0
  store i64 zeroinitializer, ptr %t8655
  br i1 %r8654, label %L8656, label %L8658
L8656:
  store i64 1, ptr %t8659
  %r8660 = load i64, ptr %t8659
  %r8661 = load i64, ptr %t8554
  store i64 %r8661, ptr %t8662
  %r8663 = load i64, ptr %t8662
  %r8664 = call i64 @rt_set_shared(i64 %r8660,i64 %r8663)
  store i64 %r8664, ptr %t8665
  store i64 0, ptr %t8655
  br label %L8658
L8658:
  %r8666 = load i64, ptr %t8560
  store i64 %r8666, ptr %t8667
  store i64 8, ptr %t8668
  %r8669 = load i64, ptr %t8667
  %r8670 = load i64, ptr %t8668
  %r8671 = call i64 @rt_wadd(i64 %r8669, i64 %r8670, i64 7)
  store i64 %r8671, ptr %t8672
  %r8673 = load i64, ptr %t8672
  %r8674 = call i64 @rt_peek(i64 %r8673)
  store i64 %r8674, ptr %t8675
  %r8676 = load i64, ptr %t8675
  store i64 %r8676, ptr %t8677
  %r8678 = load i64, ptr %t8560
  store i64 %r8678, ptr %t8679
  %r8680 = load i64, ptr %t8679
  %r8681 = load i64, ptr %t8679
  call void @free(i64 %r8681)
  %r8682 = call i64 @rt_unlock()
  store i64 %r8682, ptr %t8683
  %r8684 = load i64, ptr %t8677
  store i64 %r8684, ptr %t8685
  %r8686 = load i64, ptr %t8685
  ret i64 %r8686
L8687:
  store i64 0, ptr %t8588
  br label %L8591
L8591:
  %r8688 = load i64, ptr %t8560
  store i64 %r8688, ptr %t8689
  %r8690 = load i64, ptr %t8689
  store i64 %r8690, ptr %t8554
  %r8691 = load i64, ptr %t8560
  store i64 %r8691, ptr %t8692
  store i64 16, ptr %t8693
  %r8694 = load i64, ptr %t8692
  %r8695 = load i64, ptr %t8693
  %r8696 = call i64 @rt_wadd(i64 %r8694, i64 %r8695, i64 7)
  store i64 %r8696, ptr %t8697
  %r8698 = load i64, ptr %t8697
  %r8699 = call i64 @rt_peek(i64 %r8698)
  store i64 %r8699, ptr %t8700
  %r8701 = load i64, ptr %t8700
  store i64 %r8701, ptr %t8560
  br label %L8561
L8563:
  %r8702 = call i64 @tr_wait()
  store i64 %r8702, ptr %t8703
  %r8704 = load i64, ptr %t8703
  store i64 %r8704, ptr %t8705
  %r8706 = load i64, ptr %t8705
  store i64 %r8706, ptr %t8707
  store i64 0, ptr %t8708
  %r8709 = load i64, ptr %t8707
  %r8710 = load i64, ptr %t8708
  %r8711 = icmp eq i64 %r8709, %r8710
  %r8712 = zext i1 %r8711 to i64
  store i64 %r8712, ptr %t8713
  %r8714 = load i64, ptr %t8713
  %r8715 = icmp ne i64 %r8714, 0
  store i64 zeroinitializer, ptr %t8716
  br i1 %r8715, label %L8717, label %L8719
L8717:
  %r8720 = call i64 @rt_unlock()
  store i64 %r8720, ptr %t8721
  %r8722 = call i64 @rt_m_prefix()
  store i64 %r8722, ptr %t8723
  %r8724 = call i64 @rt_m_sig_wait()
  store i64 %r8724, ptr %t8725
  %r8726 = call i64 @rt_task_fail()
  store i64 %r8726, ptr %t8727
  %r8728 = load i64, ptr %t8727
  ret i64 %r8728
L8729:
  store i64 0, ptr %t8716
  br label %L8719
L8719:
  br label %L8550
L8551:
  ret i64 0
}
@train_zero = private constant [1 x i64] zeroinitializer

