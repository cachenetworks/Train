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
  %t144 = alloca i64
  %t146 = alloca i64
  %t150 = alloca i64
  store i64 %a49, ptr %t144
  %r145 = load i64, ptr %t144
  store i64 %r145, ptr %t146
  %r147 = load i64, ptr %t146
  %r148 = load i64, ptr %t146
  %r149 = call i64 @tr_peek8(i64 %r148)
  store i64 %r149, ptr %t150
  %r151 = load i64, ptr %t150
  ret i64 %r151
}
define i64 @rt_poke8(i64 %a50,i64 %a51) {
entry:
  %t152 = alloca i64
  %t153 = alloca i64
  %t155 = alloca i64
  %t158 = alloca i64
  store i64 %a50, ptr %t152
  store i64 %a51, ptr %t153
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
define i64 @rt_peek(i64 %a52) {
entry:
  %t162 = alloca i64
  %t164 = alloca i64
  %t168 = alloca i64
  store i64 %a52, ptr %t162
  %r163 = load i64, ptr %t162
  store i64 %r163, ptr %t164
  %r165 = load i64, ptr %t164
  %r166 = load i64, ptr %t164
  %r167 = call i64 @tr_peek64(i64 %r166)
  store i64 %r167, ptr %t168
  %r169 = load i64, ptr %t168
  ret i64 %r169
}
define i64 @rt_poke(i64 %a53,i64 %a54) {
entry:
  %t170 = alloca i64
  %t171 = alloca i64
  %t173 = alloca i64
  %t176 = alloca i64
  store i64 %a53, ptr %t170
  store i64 %a54, ptr %t171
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
define i64 @rt_at(i64 %a55,i64 %a56) {
entry:
  %t180 = alloca i64
  %t181 = alloca i64
  %t183 = alloca i64
  %t186 = alloca i64
  %t188 = alloca i64
  %t194 = alloca i64
  store i64 %a55, ptr %t180
  store i64 %a56, ptr %t181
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
define i64 @rt_slot(i64 %a57,i64 %a58,i64 %a59) {
entry:
  %t196 = alloca i64
  %t197 = alloca i64
  %t198 = alloca i64
  %t200 = alloca i64
  %t203 = alloca i64
  %t206 = alloca i64
  %t212 = alloca i64
  store i64 %a57, ptr %t196
  store i64 %a58, ptr %t197
  store i64 %a59, ptr %t198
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
define i64 @rt_err(i64 %a60) {
entry:
  %t214 = alloca i64
  %t216 = alloca i64
  store i64 %a60, ptr %t214
  %r215 = load i64, ptr %t214
  store i64 %r215, ptr %t216
  %r217 = load i64, ptr %t216
  %r218 = load i64, ptr %t216
  call void @tr_err(i64 %r218)
  ret i64 0
}
define i64 @rt_quit(i64 %a61) {
entry:
  %t219 = alloca i64
  %t221 = alloca i64
  store i64 %a61, ptr %t219
  %r220 = load i64, ptr %t219
  store i64 %r220, ptr %t221
  %r222 = load i64, ptr %t221
  %r223 = load i64, ptr %t221
  %r224 = trunc i64 %r223 to i32
  call void @exit(i32 %r224)
  ret i64 0
}
define i64 @rt_st(i64 %a62) {
entry:
  %t225 = alloca i64
  %t227 = alloca i64
  %t229 = alloca i64
  %t231 = alloca i64
  %t234 = alloca i64
  %t237 = alloca i64
  %t240 = alloca i64
  store i64 %a62, ptr %t225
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
define i64 @rt_set_st(i64 %a63,i64 %a64) {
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
  store i64 %a63, ptr %t242
  store i64 %a64, ptr %t243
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
define i64 @rt_m_vec_range() {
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
  store i64 118, ptr %t518
  %r519 = load i64, ptr %t518
  %r520 = call i64 @rt_err(i64 %r519)
  store i64 %r520, ptr %t521
  store i64 101, ptr %t522
  %r523 = load i64, ptr %t522
  %r524 = call i64 @rt_err(i64 %r523)
  store i64 %r524, ptr %t525
  store i64 99, ptr %t526
  %r527 = load i64, ptr %t526
  %r528 = call i64 @rt_err(i64 %r527)
  store i64 %r528, ptr %t529
  store i64 32, ptr %t530
  %r531 = load i64, ptr %t530
  %r532 = call i64 @rt_err(i64 %r531)
  store i64 %r532, ptr %t533
  store i64 104, ptr %t534
  %r535 = load i64, ptr %t534
  %r536 = call i64 @rt_err(i64 %r535)
  store i64 %r536, ptr %t537
  store i64 97, ptr %t538
  %r539 = load i64, ptr %t538
  %r540 = call i64 @rt_err(i64 %r539)
  store i64 %r540, ptr %t541
  store i64 110, ptr %t542
  %r543 = load i64, ptr %t542
  %r544 = call i64 @rt_err(i64 %r543)
  store i64 %r544, ptr %t545
  store i64 100, ptr %t546
  %r547 = load i64, ptr %t546
  %r548 = call i64 @rt_err(i64 %r547)
  store i64 %r548, ptr %t549
  store i64 108, ptr %t550
  %r551 = load i64, ptr %t550
  %r552 = call i64 @rt_err(i64 %r551)
  store i64 %r552, ptr %t553
  store i64 101, ptr %t554
  %r555 = load i64, ptr %t554
  %r556 = call i64 @rt_err(i64 %r555)
  store i64 %r556, ptr %t557
  store i64 32, ptr %t558
  %r559 = load i64, ptr %t558
  %r560 = call i64 @rt_err(i64 %r559)
  store i64 %r560, ptr %t561
  store i64 111, ptr %t562
  %r563 = load i64, ptr %t562
  %r564 = call i64 @rt_err(i64 %r563)
  store i64 %r564, ptr %t565
  store i64 117, ptr %t566
  %r567 = load i64, ptr %t566
  %r568 = call i64 @rt_err(i64 %r567)
  store i64 %r568, ptr %t569
  store i64 116, ptr %t570
  %r571 = load i64, ptr %t570
  %r572 = call i64 @rt_err(i64 %r571)
  store i64 %r572, ptr %t573
  store i64 32, ptr %t574
  %r575 = load i64, ptr %t574
  %r576 = call i64 @rt_err(i64 %r575)
  store i64 %r576, ptr %t577
  store i64 111, ptr %t578
  %r579 = load i64, ptr %t578
  %r580 = call i64 @rt_err(i64 %r579)
  store i64 %r580, ptr %t581
  store i64 102, ptr %t582
  %r583 = load i64, ptr %t582
  %r584 = call i64 @rt_err(i64 %r583)
  store i64 %r584, ptr %t585
  store i64 32, ptr %t586
  %r587 = load i64, ptr %t586
  %r588 = call i64 @rt_err(i64 %r587)
  store i64 %r588, ptr %t589
  store i64 114, ptr %t590
  %r591 = load i64, ptr %t590
  %r592 = call i64 @rt_err(i64 %r591)
  store i64 %r592, ptr %t593
  store i64 97, ptr %t594
  %r595 = load i64, ptr %t594
  %r596 = call i64 @rt_err(i64 %r595)
  store i64 %r596, ptr %t597
  store i64 110, ptr %t598
  %r599 = load i64, ptr %t598
  %r600 = call i64 @rt_err(i64 %r599)
  store i64 %r600, ptr %t601
  store i64 103, ptr %t602
  %r603 = load i64, ptr %t602
  %r604 = call i64 @rt_err(i64 %r603)
  store i64 %r604, ptr %t605
  store i64 101, ptr %t606
  %r607 = load i64, ptr %t606
  %r608 = call i64 @rt_err(i64 %r607)
  store i64 %r608, ptr %t609
  ret i64 0
}
define i64 @rt_m_vec_freed() {
entry:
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
  store i64 117, ptr %t610
  %r611 = load i64, ptr %t610
  %r612 = call i64 @rt_err(i64 %r611)
  store i64 %r612, ptr %t613
  store i64 115, ptr %t614
  %r615 = load i64, ptr %t614
  %r616 = call i64 @rt_err(i64 %r615)
  store i64 %r616, ptr %t617
  store i64 101, ptr %t618
  %r619 = load i64, ptr %t618
  %r620 = call i64 @rt_err(i64 %r619)
  store i64 %r620, ptr %t621
  store i64 32, ptr %t622
  %r623 = load i64, ptr %t622
  %r624 = call i64 @rt_err(i64 %r623)
  store i64 %r624, ptr %t625
  store i64 111, ptr %t626
  %r627 = load i64, ptr %t626
  %r628 = call i64 @rt_err(i64 %r627)
  store i64 %r628, ptr %t629
  store i64 102, ptr %t630
  %r631 = load i64, ptr %t630
  %r632 = call i64 @rt_err(i64 %r631)
  store i64 %r632, ptr %t633
  store i64 32, ptr %t634
  %r635 = load i64, ptr %t634
  %r636 = call i64 @rt_err(i64 %r635)
  store i64 %r636, ptr %t637
  store i64 97, ptr %t638
  %r639 = load i64, ptr %t638
  %r640 = call i64 @rt_err(i64 %r639)
  store i64 %r640, ptr %t641
  store i64 32, ptr %t642
  %r643 = load i64, ptr %t642
  %r644 = call i64 @rt_err(i64 %r643)
  store i64 %r644, ptr %t645
  store i64 102, ptr %t646
  %r647 = load i64, ptr %t646
  %r648 = call i64 @rt_err(i64 %r647)
  store i64 %r648, ptr %t649
  store i64 114, ptr %t650
  %r651 = load i64, ptr %t650
  %r652 = call i64 @rt_err(i64 %r651)
  store i64 %r652, ptr %t653
  store i64 101, ptr %t654
  %r655 = load i64, ptr %t654
  %r656 = call i64 @rt_err(i64 %r655)
  store i64 %r656, ptr %t657
  store i64 101, ptr %t658
  %r659 = load i64, ptr %t658
  %r660 = call i64 @rt_err(i64 %r659)
  store i64 %r660, ptr %t661
  store i64 100, ptr %t662
  %r663 = load i64, ptr %t662
  %r664 = call i64 @rt_err(i64 %r663)
  store i64 %r664, ptr %t665
  store i64 32, ptr %t666
  %r667 = load i64, ptr %t666
  %r668 = call i64 @rt_err(i64 %r667)
  store i64 %r668, ptr %t669
  store i64 86, ptr %t670
  %r671 = load i64, ptr %t670
  %r672 = call i64 @rt_err(i64 %r671)
  store i64 %r672, ptr %t673
  store i64 101, ptr %t674
  %r675 = load i64, ptr %t674
  %r676 = call i64 @rt_err(i64 %r675)
  store i64 %r676, ptr %t677
  store i64 99, ptr %t678
  %r679 = load i64, ptr %t678
  %r680 = call i64 @rt_err(i64 %r679)
  store i64 %r680, ptr %t681
  ret i64 0
}
define i64 @rt_m_drop_hook() {
entry:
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
  %t742 = alloca i64
  %t745 = alloca i64
  %t746 = alloca i64
  %t749 = alloca i64
  store i64 109, ptr %t682
  %r683 = load i64, ptr %t682
  %r684 = call i64 @rt_err(i64 %r683)
  store i64 %r684, ptr %t685
  store i64 105, ptr %t686
  %r687 = load i64, ptr %t686
  %r688 = call i64 @rt_err(i64 %r687)
  store i64 %r688, ptr %t689
  store i64 115, ptr %t690
  %r691 = load i64, ptr %t690
  %r692 = call i64 @rt_err(i64 %r691)
  store i64 %r692, ptr %t693
  store i64 115, ptr %t694
  %r695 = load i64, ptr %t694
  %r696 = call i64 @rt_err(i64 %r695)
  store i64 %r696, ptr %t697
  store i64 105, ptr %t698
  %r699 = load i64, ptr %t698
  %r700 = call i64 @rt_err(i64 %r699)
  store i64 %r700, ptr %t701
  store i64 110, ptr %t702
  %r703 = load i64, ptr %t702
  %r704 = call i64 @rt_err(i64 %r703)
  store i64 %r704, ptr %t705
  store i64 103, ptr %t706
  %r707 = load i64, ptr %t706
  %r708 = call i64 @rt_err(i64 %r707)
  store i64 %r708, ptr %t709
  store i64 32, ptr %t710
  %r711 = load i64, ptr %t710
  %r712 = call i64 @rt_err(i64 %r711)
  store i64 %r712, ptr %t713
  store i64 100, ptr %t714
  %r715 = load i64, ptr %t714
  %r716 = call i64 @rt_err(i64 %r715)
  store i64 %r716, ptr %t717
  store i64 114, ptr %t718
  %r719 = load i64, ptr %t718
  %r720 = call i64 @rt_err(i64 %r719)
  store i64 %r720, ptr %t721
  store i64 111, ptr %t722
  %r723 = load i64, ptr %t722
  %r724 = call i64 @rt_err(i64 %r723)
  store i64 %r724, ptr %t725
  store i64 112, ptr %t726
  %r727 = load i64, ptr %t726
  %r728 = call i64 @rt_err(i64 %r727)
  store i64 %r728, ptr %t729
  store i64 32, ptr %t730
  %r731 = load i64, ptr %t730
  %r732 = call i64 @rt_err(i64 %r731)
  store i64 %r732, ptr %t733
  store i64 104, ptr %t734
  %r735 = load i64, ptr %t734
  %r736 = call i64 @rt_err(i64 %r735)
  store i64 %r736, ptr %t737
  store i64 111, ptr %t738
  %r739 = load i64, ptr %t738
  %r740 = call i64 @rt_err(i64 %r739)
  store i64 %r740, ptr %t741
  store i64 111, ptr %t742
  %r743 = load i64, ptr %t742
  %r744 = call i64 @rt_err(i64 %r743)
  store i64 %r744, ptr %t745
  store i64 107, ptr %t746
  %r747 = load i64, ptr %t746
  %r748 = call i64 @rt_err(i64 %r747)
  store i64 %r748, ptr %t749
  ret i64 0
}
define i64 @rt_m_copy_hook() {
entry:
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
  store i64 109, ptr %t750
  %r751 = load i64, ptr %t750
  %r752 = call i64 @rt_err(i64 %r751)
  store i64 %r752, ptr %t753
  store i64 105, ptr %t754
  %r755 = load i64, ptr %t754
  %r756 = call i64 @rt_err(i64 %r755)
  store i64 %r756, ptr %t757
  store i64 115, ptr %t758
  %r759 = load i64, ptr %t758
  %r760 = call i64 @rt_err(i64 %r759)
  store i64 %r760, ptr %t761
  store i64 115, ptr %t762
  %r763 = load i64, ptr %t762
  %r764 = call i64 @rt_err(i64 %r763)
  store i64 %r764, ptr %t765
  store i64 105, ptr %t766
  %r767 = load i64, ptr %t766
  %r768 = call i64 @rt_err(i64 %r767)
  store i64 %r768, ptr %t769
  store i64 110, ptr %t770
  %r771 = load i64, ptr %t770
  %r772 = call i64 @rt_err(i64 %r771)
  store i64 %r772, ptr %t773
  store i64 103, ptr %t774
  %r775 = load i64, ptr %t774
  %r776 = call i64 @rt_err(i64 %r775)
  store i64 %r776, ptr %t777
  store i64 32, ptr %t778
  %r779 = load i64, ptr %t778
  %r780 = call i64 @rt_err(i64 %r779)
  store i64 %r780, ptr %t781
  store i64 99, ptr %t782
  %r783 = load i64, ptr %t782
  %r784 = call i64 @rt_err(i64 %r783)
  store i64 %r784, ptr %t785
  store i64 111, ptr %t786
  %r787 = load i64, ptr %t786
  %r788 = call i64 @rt_err(i64 %r787)
  store i64 %r788, ptr %t789
  store i64 112, ptr %t790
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
  store i64 104, ptr %t802
  %r803 = load i64, ptr %t802
  %r804 = call i64 @rt_err(i64 %r803)
  store i64 %r804, ptr %t805
  store i64 111, ptr %t806
  %r807 = load i64, ptr %t806
  %r808 = call i64 @rt_err(i64 %r807)
  store i64 %r808, ptr %t809
  store i64 111, ptr %t810
  %r811 = load i64, ptr %t810
  %r812 = call i64 @rt_err(i64 %r811)
  store i64 %r812, ptr %t813
  store i64 107, ptr %t814
  %r815 = load i64, ptr %t814
  %r816 = call i64 @rt_err(i64 %r815)
  store i64 %r816, ptr %t817
  ret i64 0
}
define i64 @rt_m_oob() {
entry:
  %t818 = alloca i64
  %t821 = alloca i64
  %t822 = alloca i64
  %t825 = alloca i64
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
  store i64 105, ptr %t818
  %r819 = load i64, ptr %t818
  %r820 = call i64 @rt_err(i64 %r819)
  store i64 %r820, ptr %t821
  store i64 110, ptr %t822
  %r823 = load i64, ptr %t822
  %r824 = call i64 @rt_err(i64 %r823)
  store i64 %r824, ptr %t825
  store i64 100, ptr %t826
  %r827 = load i64, ptr %t826
  %r828 = call i64 @rt_err(i64 %r827)
  store i64 %r828, ptr %t829
  store i64 101, ptr %t830
  %r831 = load i64, ptr %t830
  %r832 = call i64 @rt_err(i64 %r831)
  store i64 %r832, ptr %t833
  store i64 120, ptr %t834
  %r835 = load i64, ptr %t834
  %r836 = call i64 @rt_err(i64 %r835)
  store i64 %r836, ptr %t837
  store i64 32, ptr %t838
  %r839 = load i64, ptr %t838
  %r840 = call i64 @rt_err(i64 %r839)
  store i64 %r840, ptr %t841
  store i64 111, ptr %t842
  %r843 = load i64, ptr %t842
  %r844 = call i64 @rt_err(i64 %r843)
  store i64 %r844, ptr %t845
  store i64 117, ptr %t846
  %r847 = load i64, ptr %t846
  %r848 = call i64 @rt_err(i64 %r847)
  store i64 %r848, ptr %t849
  store i64 116, ptr %t850
  %r851 = load i64, ptr %t850
  %r852 = call i64 @rt_err(i64 %r851)
  store i64 %r852, ptr %t853
  store i64 32, ptr %t854
  %r855 = load i64, ptr %t854
  %r856 = call i64 @rt_err(i64 %r855)
  store i64 %r856, ptr %t857
  store i64 111, ptr %t858
  %r859 = load i64, ptr %t858
  %r860 = call i64 @rt_err(i64 %r859)
  store i64 %r860, ptr %t861
  store i64 102, ptr %t862
  %r863 = load i64, ptr %t862
  %r864 = call i64 @rt_err(i64 %r863)
  store i64 %r864, ptr %t865
  store i64 32, ptr %t866
  %r867 = load i64, ptr %t866
  %r868 = call i64 @rt_err(i64 %r867)
  store i64 %r868, ptr %t869
  store i64 98, ptr %t870
  %r871 = load i64, ptr %t870
  %r872 = call i64 @rt_err(i64 %r871)
  store i64 %r872, ptr %t873
  store i64 111, ptr %t874
  %r875 = load i64, ptr %t874
  %r876 = call i64 @rt_err(i64 %r875)
  store i64 %r876, ptr %t877
  store i64 117, ptr %t878
  %r879 = load i64, ptr %t878
  %r880 = call i64 @rt_err(i64 %r879)
  store i64 %r880, ptr %t881
  store i64 110, ptr %t882
  %r883 = load i64, ptr %t882
  %r884 = call i64 @rt_err(i64 %r883)
  store i64 %r884, ptr %t885
  store i64 100, ptr %t886
  %r887 = load i64, ptr %t886
  %r888 = call i64 @rt_err(i64 %r887)
  store i64 %r888, ptr %t889
  store i64 115, ptr %t890
  %r891 = load i64, ptr %t890
  %r892 = call i64 @rt_err(i64 %r891)
  store i64 %r892, ptr %t893
  store i64 58, ptr %t894
  %r895 = load i64, ptr %t894
  %r896 = call i64 @rt_err(i64 %r895)
  store i64 %r896, ptr %t897
  store i64 32, ptr %t898
  %r899 = load i64, ptr %t898
  %r900 = call i64 @rt_err(i64 %r899)
  store i64 %r900, ptr %t901
  store i64 116, ptr %t902
  %r903 = load i64, ptr %t902
  %r904 = call i64 @rt_err(i64 %r903)
  store i64 %r904, ptr %t905
  store i64 104, ptr %t906
  %r907 = load i64, ptr %t906
  %r908 = call i64 @rt_err(i64 %r907)
  store i64 %r908, ptr %t909
  store i64 101, ptr %t910
  %r911 = load i64, ptr %t910
  %r912 = call i64 @rt_err(i64 %r911)
  store i64 %r912, ptr %t913
  store i64 32, ptr %t914
  %r915 = load i64, ptr %t914
  %r916 = call i64 @rt_err(i64 %r915)
  store i64 %r916, ptr %t917
  store i64 108, ptr %t918
  %r919 = load i64, ptr %t918
  %r920 = call i64 @rt_err(i64 %r919)
  store i64 %r920, ptr %t921
  store i64 101, ptr %t922
  %r923 = load i64, ptr %t922
  %r924 = call i64 @rt_err(i64 %r923)
  store i64 %r924, ptr %t925
  store i64 110, ptr %t926
  %r927 = load i64, ptr %t926
  %r928 = call i64 @rt_err(i64 %r927)
  store i64 %r928, ptr %t929
  store i64 103, ptr %t930
  %r931 = load i64, ptr %t930
  %r932 = call i64 @rt_err(i64 %r931)
  store i64 %r932, ptr %t933
  store i64 116, ptr %t934
  %r935 = load i64, ptr %t934
  %r936 = call i64 @rt_err(i64 %r935)
  store i64 %r936, ptr %t937
  store i64 104, ptr %t938
  %r939 = load i64, ptr %t938
  %r940 = call i64 @rt_err(i64 %r939)
  store i64 %r940, ptr %t941
  store i64 32, ptr %t942
  %r943 = load i64, ptr %t942
  %r944 = call i64 @rt_err(i64 %r943)
  store i64 %r944, ptr %t945
  store i64 105, ptr %t946
  %r947 = load i64, ptr %t946
  %r948 = call i64 @rt_err(i64 %r947)
  store i64 %r948, ptr %t949
  store i64 115, ptr %t950
  %r951 = load i64, ptr %t950
  %r952 = call i64 @rt_err(i64 %r951)
  store i64 %r952, ptr %t953
  store i64 32, ptr %t954
  %r955 = load i64, ptr %t954
  %r956 = call i64 @rt_err(i64 %r955)
  store i64 %r956, ptr %t957
  ret i64 0
}
define i64 @rt_m_vec_index() {
entry:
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
  %t1030 = alloca i64
  %t1033 = alloca i64
  %t1034 = alloca i64
  %t1037 = alloca i64
  %t1038 = alloca i64
  %t1041 = alloca i64
  %t1042 = alloca i64
  %t1045 = alloca i64
  store i64 118, ptr %t958
  %r959 = load i64, ptr %t958
  %r960 = call i64 @rt_err(i64 %r959)
  store i64 %r960, ptr %t961
  store i64 101, ptr %t962
  %r963 = load i64, ptr %t962
  %r964 = call i64 @rt_err(i64 %r963)
  store i64 %r964, ptr %t965
  store i64 99, ptr %t966
  %r967 = load i64, ptr %t966
  %r968 = call i64 @rt_err(i64 %r967)
  store i64 %r968, ptr %t969
  store i64 32, ptr %t970
  %r971 = load i64, ptr %t970
  %r972 = call i64 @rt_err(i64 %r971)
  store i64 %r972, ptr %t973
  store i64 105, ptr %t974
  %r975 = load i64, ptr %t974
  %r976 = call i64 @rt_err(i64 %r975)
  store i64 %r976, ptr %t977
  store i64 110, ptr %t978
  %r979 = load i64, ptr %t978
  %r980 = call i64 @rt_err(i64 %r979)
  store i64 %r980, ptr %t981
  store i64 100, ptr %t982
  %r983 = load i64, ptr %t982
  %r984 = call i64 @rt_err(i64 %r983)
  store i64 %r984, ptr %t985
  store i64 101, ptr %t986
  %r987 = load i64, ptr %t986
  %r988 = call i64 @rt_err(i64 %r987)
  store i64 %r988, ptr %t989
  store i64 120, ptr %t990
  %r991 = load i64, ptr %t990
  %r992 = call i64 @rt_err(i64 %r991)
  store i64 %r992, ptr %t993
  store i64 32, ptr %t994
  %r995 = load i64, ptr %t994
  %r996 = call i64 @rt_err(i64 %r995)
  store i64 %r996, ptr %t997
  store i64 111, ptr %t998
  %r999 = load i64, ptr %t998
  %r1000 = call i64 @rt_err(i64 %r999)
  store i64 %r1000, ptr %t1001
  store i64 117, ptr %t1002
  %r1003 = load i64, ptr %t1002
  %r1004 = call i64 @rt_err(i64 %r1003)
  store i64 %r1004, ptr %t1005
  store i64 116, ptr %t1006
  %r1007 = load i64, ptr %t1006
  %r1008 = call i64 @rt_err(i64 %r1007)
  store i64 %r1008, ptr %t1009
  store i64 32, ptr %t1010
  %r1011 = load i64, ptr %t1010
  %r1012 = call i64 @rt_err(i64 %r1011)
  store i64 %r1012, ptr %t1013
  store i64 111, ptr %t1014
  %r1015 = load i64, ptr %t1014
  %r1016 = call i64 @rt_err(i64 %r1015)
  store i64 %r1016, ptr %t1017
  store i64 102, ptr %t1018
  %r1019 = load i64, ptr %t1018
  %r1020 = call i64 @rt_err(i64 %r1019)
  store i64 %r1020, ptr %t1021
  store i64 32, ptr %t1022
  %r1023 = load i64, ptr %t1022
  %r1024 = call i64 @rt_err(i64 %r1023)
  store i64 %r1024, ptr %t1025
  store i64 114, ptr %t1026
  %r1027 = load i64, ptr %t1026
  %r1028 = call i64 @rt_err(i64 %r1027)
  store i64 %r1028, ptr %t1029
  store i64 97, ptr %t1030
  %r1031 = load i64, ptr %t1030
  %r1032 = call i64 @rt_err(i64 %r1031)
  store i64 %r1032, ptr %t1033
  store i64 110, ptr %t1034
  %r1035 = load i64, ptr %t1034
  %r1036 = call i64 @rt_err(i64 %r1035)
  store i64 %r1036, ptr %t1037
  store i64 103, ptr %t1038
  %r1039 = load i64, ptr %t1038
  %r1040 = call i64 @rt_err(i64 %r1039)
  store i64 %r1040, ptr %t1041
  store i64 101, ptr %t1042
  %r1043 = load i64, ptr %t1042
  %r1044 = call i64 @rt_err(i64 %r1043)
  store i64 %r1044, ptr %t1045
  ret i64 0
}
define i64 @rt_m_pop() {
entry:
  %t1046 = alloca i64
  %t1049 = alloca i64
  %t1050 = alloca i64
  %t1053 = alloca i64
  %t1054 = alloca i64
  %t1057 = alloca i64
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
  %t1114 = alloca i64
  %t1117 = alloca i64
  %t1118 = alloca i64
  %t1121 = alloca i64
  %t1122 = alloca i64
  %t1125 = alloca i64
  %t1126 = alloca i64
  %t1129 = alloca i64
  store i64 112, ptr %t1046
  %r1047 = load i64, ptr %t1046
  %r1048 = call i64 @rt_err(i64 %r1047)
  store i64 %r1048, ptr %t1049
  store i64 111, ptr %t1050
  %r1051 = load i64, ptr %t1050
  %r1052 = call i64 @rt_err(i64 %r1051)
  store i64 %r1052, ptr %t1053
  store i64 112, ptr %t1054
  %r1055 = load i64, ptr %t1054
  %r1056 = call i64 @rt_err(i64 %r1055)
  store i64 %r1056, ptr %t1057
  store i64 32, ptr %t1058
  %r1059 = load i64, ptr %t1058
  %r1060 = call i64 @rt_err(i64 %r1059)
  store i64 %r1060, ptr %t1061
  store i64 102, ptr %t1062
  %r1063 = load i64, ptr %t1062
  %r1064 = call i64 @rt_err(i64 %r1063)
  store i64 %r1064, ptr %t1065
  store i64 114, ptr %t1066
  %r1067 = load i64, ptr %t1066
  %r1068 = call i64 @rt_err(i64 %r1067)
  store i64 %r1068, ptr %t1069
  store i64 111, ptr %t1070
  %r1071 = load i64, ptr %t1070
  %r1072 = call i64 @rt_err(i64 %r1071)
  store i64 %r1072, ptr %t1073
  store i64 109, ptr %t1074
  %r1075 = load i64, ptr %t1074
  %r1076 = call i64 @rt_err(i64 %r1075)
  store i64 %r1076, ptr %t1077
  store i64 32, ptr %t1078
  %r1079 = load i64, ptr %t1078
  %r1080 = call i64 @rt_err(i64 %r1079)
  store i64 %r1080, ptr %t1081
  store i64 101, ptr %t1082
  %r1083 = load i64, ptr %t1082
  %r1084 = call i64 @rt_err(i64 %r1083)
  store i64 %r1084, ptr %t1085
  store i64 109, ptr %t1086
  %r1087 = load i64, ptr %t1086
  %r1088 = call i64 @rt_err(i64 %r1087)
  store i64 %r1088, ptr %t1089
  store i64 112, ptr %t1090
  %r1091 = load i64, ptr %t1090
  %r1092 = call i64 @rt_err(i64 %r1091)
  store i64 %r1092, ptr %t1093
  store i64 116, ptr %t1094
  %r1095 = load i64, ptr %t1094
  %r1096 = call i64 @rt_err(i64 %r1095)
  store i64 %r1096, ptr %t1097
  store i64 121, ptr %t1098
  %r1099 = load i64, ptr %t1098
  %r1100 = call i64 @rt_err(i64 %r1099)
  store i64 %r1100, ptr %t1101
  store i64 32, ptr %t1102
  %r1103 = load i64, ptr %t1102
  %r1104 = call i64 @rt_err(i64 %r1103)
  store i64 %r1104, ptr %t1105
  store i64 118, ptr %t1106
  %r1107 = load i64, ptr %t1106
  %r1108 = call i64 @rt_err(i64 %r1107)
  store i64 %r1108, ptr %t1109
  store i64 101, ptr %t1110
  %r1111 = load i64, ptr %t1110
  %r1112 = call i64 @rt_err(i64 %r1111)
  store i64 %r1112, ptr %t1113
  store i64 99, ptr %t1114
  %r1115 = load i64, ptr %t1114
  %r1116 = call i64 @rt_err(i64 %r1115)
  store i64 %r1116, ptr %t1117
  store i64 116, ptr %t1118
  %r1119 = load i64, ptr %t1118
  %r1120 = call i64 @rt_err(i64 %r1119)
  store i64 %r1120, ptr %t1121
  store i64 111, ptr %t1122
  %r1123 = load i64, ptr %t1122
  %r1124 = call i64 @rt_err(i64 %r1123)
  store i64 %r1124, ptr %t1125
  store i64 114, ptr %t1126
  %r1127 = load i64, ptr %t1126
  %r1128 = call i64 @rt_err(i64 %r1127)
  store i64 %r1128, ptr %t1129
  ret i64 0
}
define i64 @rt_m_slice() {
entry:
  %t1130 = alloca i64
  %t1133 = alloca i64
  %t1134 = alloca i64
  %t1137 = alloca i64
  %t1138 = alloca i64
  %t1141 = alloca i64
  %t1142 = alloca i64
  %t1145 = alloca i64
  %t1146 = alloca i64
  %t1149 = alloca i64
  %t1150 = alloca i64
  %t1153 = alloca i64
  %t1154 = alloca i64
  %t1157 = alloca i64
  %t1158 = alloca i64
  %t1161 = alloca i64
  %t1162 = alloca i64
  %t1165 = alloca i64
  %t1166 = alloca i64
  %t1169 = alloca i64
  %t1170 = alloca i64
  %t1173 = alloca i64
  %t1174 = alloca i64
  %t1177 = alloca i64
  %t1178 = alloca i64
  %t1181 = alloca i64
  %t1182 = alloca i64
  %t1185 = alloca i64
  %t1186 = alloca i64
  %t1189 = alloca i64
  %t1190 = alloca i64
  %t1193 = alloca i64
  %t1194 = alloca i64
  %t1197 = alloca i64
  %t1198 = alloca i64
  %t1201 = alloca i64
  %t1202 = alloca i64
  %t1205 = alloca i64
  store i64 115, ptr %t1130
  %r1131 = load i64, ptr %t1130
  %r1132 = call i64 @rt_err(i64 %r1131)
  store i64 %r1132, ptr %t1133
  store i64 108, ptr %t1134
  %r1135 = load i64, ptr %t1134
  %r1136 = call i64 @rt_err(i64 %r1135)
  store i64 %r1136, ptr %t1137
  store i64 105, ptr %t1138
  %r1139 = load i64, ptr %t1138
  %r1140 = call i64 @rt_err(i64 %r1139)
  store i64 %r1140, ptr %t1141
  store i64 99, ptr %t1142
  %r1143 = load i64, ptr %t1142
  %r1144 = call i64 @rt_err(i64 %r1143)
  store i64 %r1144, ptr %t1145
  store i64 101, ptr %t1146
  %r1147 = load i64, ptr %t1146
  %r1148 = call i64 @rt_err(i64 %r1147)
  store i64 %r1148, ptr %t1149
  store i64 32, ptr %t1150
  %r1151 = load i64, ptr %t1150
  %r1152 = call i64 @rt_err(i64 %r1151)
  store i64 %r1152, ptr %t1153
  store i64 111, ptr %t1154
  %r1155 = load i64, ptr %t1154
  %r1156 = call i64 @rt_err(i64 %r1155)
  store i64 %r1156, ptr %t1157
  store i64 117, ptr %t1158
  %r1159 = load i64, ptr %t1158
  %r1160 = call i64 @rt_err(i64 %r1159)
  store i64 %r1160, ptr %t1161
  store i64 116, ptr %t1162
  %r1163 = load i64, ptr %t1162
  %r1164 = call i64 @rt_err(i64 %r1163)
  store i64 %r1164, ptr %t1165
  store i64 32, ptr %t1166
  %r1167 = load i64, ptr %t1166
  %r1168 = call i64 @rt_err(i64 %r1167)
  store i64 %r1168, ptr %t1169
  store i64 111, ptr %t1170
  %r1171 = load i64, ptr %t1170
  %r1172 = call i64 @rt_err(i64 %r1171)
  store i64 %r1172, ptr %t1173
  store i64 102, ptr %t1174
  %r1175 = load i64, ptr %t1174
  %r1176 = call i64 @rt_err(i64 %r1175)
  store i64 %r1176, ptr %t1177
  store i64 32, ptr %t1178
  %r1179 = load i64, ptr %t1178
  %r1180 = call i64 @rt_err(i64 %r1179)
  store i64 %r1180, ptr %t1181
  store i64 98, ptr %t1182
  %r1183 = load i64, ptr %t1182
  %r1184 = call i64 @rt_err(i64 %r1183)
  store i64 %r1184, ptr %t1185
  store i64 111, ptr %t1186
  %r1187 = load i64, ptr %t1186
  %r1188 = call i64 @rt_err(i64 %r1187)
  store i64 %r1188, ptr %t1189
  store i64 117, ptr %t1190
  %r1191 = load i64, ptr %t1190
  %r1192 = call i64 @rt_err(i64 %r1191)
  store i64 %r1192, ptr %t1193
  store i64 110, ptr %t1194
  %r1195 = load i64, ptr %t1194
  %r1196 = call i64 @rt_err(i64 %r1195)
  store i64 %r1196, ptr %t1197
  store i64 100, ptr %t1198
  %r1199 = load i64, ptr %t1198
  %r1200 = call i64 @rt_err(i64 %r1199)
  store i64 %r1200, ptr %t1201
  store i64 115, ptr %t1202
  %r1203 = load i64, ptr %t1202
  %r1204 = call i64 @rt_err(i64 %r1203)
  store i64 %r1204, ptr %t1205
  ret i64 0
}
define i64 @rt_m_prefix() {
entry:
  %t1206 = alloca i64
  %t1209 = alloca i64
  %t1210 = alloca i64
  %t1215 = alloca i64
  %t1222 = alloca i64
  %t1224 = alloca i64
  %t1227 = alloca i64
  %t1218 = alloca i64
  %t1229 = alloca i64
  store i64 15, ptr %t1206
  %r1207 = load i64, ptr %t1206
  %r1208 = call i64 @rt_st(i64 %r1207)
  store i64 %r1208, ptr %t1209
  store i64 0, ptr %t1210
  %r1211 = load i64, ptr %t1209
  %r1212 = load i64, ptr %t1210
  %r1213 = icmp eq i64 %r1211, %r1212
  %r1214 = zext i1 %r1213 to i64
  store i64 %r1214, ptr %t1215
  %r1216 = load i64, ptr %t1215
  %r1217 = icmp ne i64 %r1216, 0
  store i64 zeroinitializer, ptr %t1218
  br i1 %r1217, label %L1219, label %L1221
L1219:
  store i64 15, ptr %t1222
  %r1223 = load i64, ptr %t1222
  store i64 1, ptr %t1224
  %r1225 = load i64, ptr %t1224
  %r1226 = call i64 @rt_set_st(i64 %r1223,i64 %r1225)
  store i64 %r1226, ptr %t1227
  call void @tr_panic_enter()
  store i64 0, ptr %t1218
  br label %L1221
L1221:
  %r1228 = call i64 @rt_m_prefix_text()
  store i64 %r1228, ptr %t1229
  ret i64 0
}
define i64 @rt_m_prefix_text() {
entry:
  %t1230 = alloca i64
  %t1233 = alloca i64
  %t1234 = alloca i64
  %t1237 = alloca i64
  %t1238 = alloca i64
  %t1241 = alloca i64
  %t1242 = alloca i64
  %t1245 = alloca i64
  %t1246 = alloca i64
  %t1249 = alloca i64
  %t1250 = alloca i64
  %t1253 = alloca i64
  %t1254 = alloca i64
  %t1257 = alloca i64
  %t1258 = alloca i64
  %t1261 = alloca i64
  %t1262 = alloca i64
  %t1265 = alloca i64
  %t1266 = alloca i64
  %t1269 = alloca i64
  %t1270 = alloca i64
  %t1273 = alloca i64
  %t1274 = alloca i64
  %t1277 = alloca i64
  %t1278 = alloca i64
  %t1281 = alloca i64
  %t1282 = alloca i64
  %t1285 = alloca i64
  store i64 116, ptr %t1230
  %r1231 = load i64, ptr %t1230
  %r1232 = call i64 @rt_err(i64 %r1231)
  store i64 %r1232, ptr %t1233
  store i64 114, ptr %t1234
  %r1235 = load i64, ptr %t1234
  %r1236 = call i64 @rt_err(i64 %r1235)
  store i64 %r1236, ptr %t1237
  store i64 97, ptr %t1238
  %r1239 = load i64, ptr %t1238
  %r1240 = call i64 @rt_err(i64 %r1239)
  store i64 %r1240, ptr %t1241
  store i64 105, ptr %t1242
  %r1243 = load i64, ptr %t1242
  %r1244 = call i64 @rt_err(i64 %r1243)
  store i64 %r1244, ptr %t1245
  store i64 110, ptr %t1246
  %r1247 = load i64, ptr %t1246
  %r1248 = call i64 @rt_err(i64 %r1247)
  store i64 %r1248, ptr %t1249
  store i64 58, ptr %t1250
  %r1251 = load i64, ptr %t1250
  %r1252 = call i64 @rt_err(i64 %r1251)
  store i64 %r1252, ptr %t1253
  store i64 32, ptr %t1254
  %r1255 = load i64, ptr %t1254
  %r1256 = call i64 @rt_err(i64 %r1255)
  store i64 %r1256, ptr %t1257
  store i64 112, ptr %t1258
  %r1259 = load i64, ptr %t1258
  %r1260 = call i64 @rt_err(i64 %r1259)
  store i64 %r1260, ptr %t1261
  store i64 97, ptr %t1262
  %r1263 = load i64, ptr %t1262
  %r1264 = call i64 @rt_err(i64 %r1263)
  store i64 %r1264, ptr %t1265
  store i64 110, ptr %t1266
  %r1267 = load i64, ptr %t1266
  %r1268 = call i64 @rt_err(i64 %r1267)
  store i64 %r1268, ptr %t1269
  store i64 105, ptr %t1270
  %r1271 = load i64, ptr %t1270
  %r1272 = call i64 @rt_err(i64 %r1271)
  store i64 %r1272, ptr %t1273
  store i64 99, ptr %t1274
  %r1275 = load i64, ptr %t1274
  %r1276 = call i64 @rt_err(i64 %r1275)
  store i64 %r1276, ptr %t1277
  store i64 58, ptr %t1278
  %r1279 = load i64, ptr %t1278
  %r1280 = call i64 @rt_err(i64 %r1279)
  store i64 %r1280, ptr %t1281
  store i64 32, ptr %t1282
  %r1283 = load i64, ptr %t1282
  %r1284 = call i64 @rt_err(i64 %r1283)
  store i64 %r1284, ptr %t1285
  ret i64 0
}
define i64 @rt_m_stats_a() {
entry:
  %t1286 = alloca i64
  %t1289 = alloca i64
  %t1290 = alloca i64
  %t1293 = alloca i64
  %t1294 = alloca i64
  %t1297 = alloca i64
  %t1298 = alloca i64
  %t1301 = alloca i64
  %t1302 = alloca i64
  %t1305 = alloca i64
  %t1306 = alloca i64
  %t1309 = alloca i64
  %t1310 = alloca i64
  %t1313 = alloca i64
  %t1314 = alloca i64
  %t1317 = alloca i64
  %t1318 = alloca i64
  %t1321 = alloca i64
  %t1322 = alloca i64
  %t1325 = alloca i64
  %t1326 = alloca i64
  %t1329 = alloca i64
  %t1330 = alloca i64
  %t1333 = alloca i64
  %t1334 = alloca i64
  %t1337 = alloca i64
  %t1338 = alloca i64
  %t1341 = alloca i64
  %t1342 = alloca i64
  %t1345 = alloca i64
  %t1346 = alloca i64
  %t1349 = alloca i64
  %t1350 = alloca i64
  %t1353 = alloca i64
  %t1354 = alloca i64
  %t1357 = alloca i64
  %t1358 = alloca i64
  %t1361 = alloca i64
  %t1362 = alloca i64
  %t1365 = alloca i64
  %t1366 = alloca i64
  %t1369 = alloca i64
  %t1370 = alloca i64
  %t1373 = alloca i64
  %t1374 = alloca i64
  %t1377 = alloca i64
  %t1378 = alloca i64
  %t1381 = alloca i64
  %t1382 = alloca i64
  %t1385 = alloca i64
  %t1386 = alloca i64
  %t1389 = alloca i64
  store i64 116, ptr %t1286
  %r1287 = load i64, ptr %t1286
  %r1288 = call i64 @rt_err(i64 %r1287)
  store i64 %r1288, ptr %t1289
  store i64 114, ptr %t1290
  %r1291 = load i64, ptr %t1290
  %r1292 = call i64 @rt_err(i64 %r1291)
  store i64 %r1292, ptr %t1293
  store i64 97, ptr %t1294
  %r1295 = load i64, ptr %t1294
  %r1296 = call i64 @rt_err(i64 %r1295)
  store i64 %r1296, ptr %t1297
  store i64 105, ptr %t1298
  %r1299 = load i64, ptr %t1298
  %r1300 = call i64 @rt_err(i64 %r1299)
  store i64 %r1300, ptr %t1301
  store i64 110, ptr %t1302
  %r1303 = load i64, ptr %t1302
  %r1304 = call i64 @rt_err(i64 %r1303)
  store i64 %r1304, ptr %t1305
  store i64 45, ptr %t1306
  %r1307 = load i64, ptr %t1306
  %r1308 = call i64 @rt_err(i64 %r1307)
  store i64 %r1308, ptr %t1309
  store i64 115, ptr %t1310
  %r1311 = load i64, ptr %t1310
  %r1312 = call i64 @rt_err(i64 %r1311)
  store i64 %r1312, ptr %t1313
  store i64 116, ptr %t1314
  %r1315 = load i64, ptr %t1314
  %r1316 = call i64 @rt_err(i64 %r1315)
  store i64 %r1316, ptr %t1317
  store i64 97, ptr %t1318
  %r1319 = load i64, ptr %t1318
  %r1320 = call i64 @rt_err(i64 %r1319)
  store i64 %r1320, ptr %t1321
  store i64 116, ptr %t1322
  %r1323 = load i64, ptr %t1322
  %r1324 = call i64 @rt_err(i64 %r1323)
  store i64 %r1324, ptr %t1325
  store i64 115, ptr %t1326
  %r1327 = load i64, ptr %t1326
  %r1328 = call i64 @rt_err(i64 %r1327)
  store i64 %r1328, ptr %t1329
  store i64 58, ptr %t1330
  %r1331 = load i64, ptr %t1330
  %r1332 = call i64 @rt_err(i64 %r1331)
  store i64 %r1332, ptr %t1333
  store i64 32, ptr %t1334
  %r1335 = load i64, ptr %t1334
  %r1336 = call i64 @rt_err(i64 %r1335)
  store i64 %r1336, ptr %t1337
  store i64 108, ptr %t1338
  %r1339 = load i64, ptr %t1338
  %r1340 = call i64 @rt_err(i64 %r1339)
  store i64 %r1340, ptr %t1341
  store i64 105, ptr %t1342
  %r1343 = load i64, ptr %t1342
  %r1344 = call i64 @rt_err(i64 %r1343)
  store i64 %r1344, ptr %t1345
  store i64 118, ptr %t1346
  %r1347 = load i64, ptr %t1346
  %r1348 = call i64 @rt_err(i64 %r1347)
  store i64 %r1348, ptr %t1349
  store i64 101, ptr %t1350
  %r1351 = load i64, ptr %t1350
  %r1352 = call i64 @rt_err(i64 %r1351)
  store i64 %r1352, ptr %t1353
  store i64 32, ptr %t1354
  %r1355 = load i64, ptr %t1354
  %r1356 = call i64 @rt_err(i64 %r1355)
  store i64 %r1356, ptr %t1357
  store i64 115, ptr %t1358
  %r1359 = load i64, ptr %t1358
  %r1360 = call i64 @rt_err(i64 %r1359)
  store i64 %r1360, ptr %t1361
  store i64 116, ptr %t1362
  %r1363 = load i64, ptr %t1362
  %r1364 = call i64 @rt_err(i64 %r1363)
  store i64 %r1364, ptr %t1365
  store i64 114, ptr %t1366
  %r1367 = load i64, ptr %t1366
  %r1368 = call i64 @rt_err(i64 %r1367)
  store i64 %r1368, ptr %t1369
  store i64 105, ptr %t1370
  %r1371 = load i64, ptr %t1370
  %r1372 = call i64 @rt_err(i64 %r1371)
  store i64 %r1372, ptr %t1373
  store i64 110, ptr %t1374
  %r1375 = load i64, ptr %t1374
  %r1376 = call i64 @rt_err(i64 %r1375)
  store i64 %r1376, ptr %t1377
  store i64 103, ptr %t1378
  %r1379 = load i64, ptr %t1378
  %r1380 = call i64 @rt_err(i64 %r1379)
  store i64 %r1380, ptr %t1381
  store i64 115, ptr %t1382
  %r1383 = load i64, ptr %t1382
  %r1384 = call i64 @rt_err(i64 %r1383)
  store i64 %r1384, ptr %t1385
  store i64 61, ptr %t1386
  %r1387 = load i64, ptr %t1386
  %r1388 = call i64 @rt_err(i64 %r1387)
  store i64 %r1388, ptr %t1389
  ret i64 0
}
define i64 @rt_m_stats_b() {
entry:
  %t1390 = alloca i64
  %t1393 = alloca i64
  %t1394 = alloca i64
  %t1397 = alloca i64
  %t1398 = alloca i64
  %t1401 = alloca i64
  %t1402 = alloca i64
  %t1405 = alloca i64
  %t1406 = alloca i64
  %t1409 = alloca i64
  %t1410 = alloca i64
  %t1413 = alloca i64
  store i64 32, ptr %t1390
  %r1391 = load i64, ptr %t1390
  %r1392 = call i64 @rt_err(i64 %r1391)
  store i64 %r1392, ptr %t1393
  store i64 118, ptr %t1394
  %r1395 = load i64, ptr %t1394
  %r1396 = call i64 @rt_err(i64 %r1395)
  store i64 %r1396, ptr %t1397
  store i64 101, ptr %t1398
  %r1399 = load i64, ptr %t1398
  %r1400 = call i64 @rt_err(i64 %r1399)
  store i64 %r1400, ptr %t1401
  store i64 99, ptr %t1402
  %r1403 = load i64, ptr %t1402
  %r1404 = call i64 @rt_err(i64 %r1403)
  store i64 %r1404, ptr %t1405
  store i64 115, ptr %t1406
  %r1407 = load i64, ptr %t1406
  %r1408 = call i64 @rt_err(i64 %r1407)
  store i64 %r1408, ptr %t1409
  store i64 61, ptr %t1410
  %r1411 = load i64, ptr %t1410
  %r1412 = call i64 @rt_err(i64 %r1411)
  store i64 %r1412, ptr %t1413
  ret i64 0
}
define i64 @rt_m_stats_c() {
entry:
  %t1414 = alloca i64
  %t1417 = alloca i64
  %t1418 = alloca i64
  %t1421 = alloca i64
  %t1422 = alloca i64
  %t1425 = alloca i64
  %t1426 = alloca i64
  %t1429 = alloca i64
  %t1430 = alloca i64
  %t1433 = alloca i64
  %t1434 = alloca i64
  %t1437 = alloca i64
  %t1438 = alloca i64
  %t1441 = alloca i64
  store i64 32, ptr %t1414
  %r1415 = load i64, ptr %t1414
  %r1416 = call i64 @rt_err(i64 %r1415)
  store i64 %r1416, ptr %t1417
  store i64 98, ptr %t1418
  %r1419 = load i64, ptr %t1418
  %r1420 = call i64 @rt_err(i64 %r1419)
  store i64 %r1420, ptr %t1421
  store i64 111, ptr %t1422
  %r1423 = load i64, ptr %t1422
  %r1424 = call i64 @rt_err(i64 %r1423)
  store i64 %r1424, ptr %t1425
  store i64 120, ptr %t1426
  %r1427 = load i64, ptr %t1426
  %r1428 = call i64 @rt_err(i64 %r1427)
  store i64 %r1428, ptr %t1429
  store i64 101, ptr %t1430
  %r1431 = load i64, ptr %t1430
  %r1432 = call i64 @rt_err(i64 %r1431)
  store i64 %r1432, ptr %t1433
  store i64 115, ptr %t1434
  %r1435 = load i64, ptr %t1434
  %r1436 = call i64 @rt_err(i64 %r1435)
  store i64 %r1436, ptr %t1437
  store i64 61, ptr %t1438
  %r1439 = load i64, ptr %t1438
  %r1440 = call i64 @rt_err(i64 %r1439)
  store i64 %r1440, ptr %t1441
  ret i64 0
}
define i64 @rt_m_stats_d() {
entry:
  %t1442 = alloca i64
  %t1445 = alloca i64
  %t1446 = alloca i64
  %t1449 = alloca i64
  %t1450 = alloca i64
  %t1453 = alloca i64
  %t1454 = alloca i64
  %t1457 = alloca i64
  %t1458 = alloca i64
  %t1461 = alloca i64
  %t1462 = alloca i64
  %t1465 = alloca i64
  %t1466 = alloca i64
  %t1469 = alloca i64
  %t1470 = alloca i64
  %t1473 = alloca i64
  %t1474 = alloca i64
  %t1477 = alloca i64
  %t1478 = alloca i64
  %t1481 = alloca i64
  %t1482 = alloca i64
  %t1485 = alloca i64
  %t1486 = alloca i64
  %t1489 = alloca i64
  %t1490 = alloca i64
  %t1493 = alloca i64
  %t1494 = alloca i64
  %t1497 = alloca i64
  store i64 32, ptr %t1442
  %r1443 = load i64, ptr %t1442
  %r1444 = call i64 @rt_err(i64 %r1443)
  store i64 %r1444, ptr %t1445
  store i64 104, ptr %t1446
  %r1447 = load i64, ptr %t1446
  %r1448 = call i64 @rt_err(i64 %r1447)
  store i64 %r1448, ptr %t1449
  store i64 105, ptr %t1450
  %r1451 = load i64, ptr %t1450
  %r1452 = call i64 @rt_err(i64 %r1451)
  store i64 %r1452, ptr %t1453
  store i64 103, ptr %t1454
  %r1455 = load i64, ptr %t1454
  %r1456 = call i64 @rt_err(i64 %r1455)
  store i64 %r1456, ptr %t1457
  store i64 104, ptr %t1458
  %r1459 = load i64, ptr %t1458
  %r1460 = call i64 @rt_err(i64 %r1459)
  store i64 %r1460, ptr %t1461
  store i64 32, ptr %t1462
  %r1463 = load i64, ptr %t1462
  %r1464 = call i64 @rt_err(i64 %r1463)
  store i64 %r1464, ptr %t1465
  store i64 115, ptr %t1466
  %r1467 = load i64, ptr %t1466
  %r1468 = call i64 @rt_err(i64 %r1467)
  store i64 %r1468, ptr %t1469
  store i64 116, ptr %t1470
  %r1471 = load i64, ptr %t1470
  %r1472 = call i64 @rt_err(i64 %r1471)
  store i64 %r1472, ptr %t1473
  store i64 114, ptr %t1474
  %r1475 = load i64, ptr %t1474
  %r1476 = call i64 @rt_err(i64 %r1475)
  store i64 %r1476, ptr %t1477
  store i64 105, ptr %t1478
  %r1479 = load i64, ptr %t1478
  %r1480 = call i64 @rt_err(i64 %r1479)
  store i64 %r1480, ptr %t1481
  store i64 110, ptr %t1482
  %r1483 = load i64, ptr %t1482
  %r1484 = call i64 @rt_err(i64 %r1483)
  store i64 %r1484, ptr %t1485
  store i64 103, ptr %t1486
  %r1487 = load i64, ptr %t1486
  %r1488 = call i64 @rt_err(i64 %r1487)
  store i64 %r1488, ptr %t1489
  store i64 115, ptr %t1490
  %r1491 = load i64, ptr %t1490
  %r1492 = call i64 @rt_err(i64 %r1491)
  store i64 %r1492, ptr %t1493
  store i64 61, ptr %t1494
  %r1495 = load i64, ptr %t1494
  %r1496 = call i64 @rt_err(i64 %r1495)
  store i64 %r1496, ptr %t1497
  ret i64 0
}
define i64 @rt_err_cstr(i64 %a65) {
entry:
  %t1498 = alloca i64
  %t1500 = alloca i64
  %t1502 = alloca i64
  %t1506 = alloca i64
  %t1509 = alloca i64
  %t1511 = alloca i64
  %t1513 = alloca i64
  %t1514 = alloca i64
  %t1519 = alloca i64
  %t1522 = alloca i64
  %t1528 = alloca i64
  %t1531 = alloca i64
  %t1532 = alloca i64
  %t1536 = alloca i64
  store i64 %a65, ptr %t1498
  %r1499 = load i64, ptr %t1498
  store i64 %r1499, ptr %t1500
  %r1501 = load i64, ptr %t1500
  store i64 %r1501, ptr %t1502
  br label %L1503
L1503:
  %r1505 = load i64, ptr %t1502
  store i64 %r1505, ptr %t1506
  %r1507 = load i64, ptr %t1506
  %r1508 = call i64 @rt_peek8(i64 %r1507)
  store i64 %r1508, ptr %t1509
  %r1510 = load i64, ptr %t1509
  store i64 %r1510, ptr %t1511
  %r1512 = load i64, ptr %t1511
  store i64 %r1512, ptr %t1513
  store i64 0, ptr %t1514
  %r1515 = load i64, ptr %t1513
  %r1516 = load i64, ptr %t1514
  %r1517 = icmp eq i64 %r1515, %r1516
  %r1518 = zext i1 %r1517 to i64
  store i64 %r1518, ptr %t1519
  %r1520 = load i64, ptr %t1519
  %r1521 = icmp ne i64 %r1520, 0
  store i64 zeroinitializer, ptr %t1522
  br i1 %r1521, label %L1523, label %L1525
L1523:
  br label %L1504
L1526:
  store i64 0, ptr %t1522
  br label %L1525
L1525:
  %r1527 = load i64, ptr %t1511
  store i64 %r1527, ptr %t1528
  %r1529 = load i64, ptr %t1528
  %r1530 = call i64 @rt_err(i64 %r1529)
  store i64 %r1530, ptr %t1531
  store i64 1, ptr %t1532
  %r1533 = load i64, ptr %t1502
  %r1534 = load i64, ptr %t1532
  %r1535 = call i64 @rt_wadd(i64 %r1533, i64 %r1534, i64 7)
  store i64 %r1535, ptr %t1536
  %r1537 = load i64, ptr %t1536
  store i64 %r1537, ptr %t1502
  br label %L1503
L1504:
  ret i64 0
}
define i64 @rt_err_int(i64 %a66) {
entry:
  %t1538 = alloca i64
  %t1540 = alloca i64
  %t1541 = alloca i64
  %t1546 = alloca i64
  %t1553 = alloca i64
  %t1556 = alloca i64
  %t1558 = alloca i64
  %t1559 = alloca i64
  %t1564 = alloca i64
  %t1572 = alloca i64
  %t1573 = alloca i64
  %t1577 = alloca i64
  %t1580 = alloca i64
  %t1567 = alloca i64
  %t1581 = alloca i64
  %t1583 = alloca i64
  %t1584 = alloca i64
  %t1588 = alloca i64
  %t1592 = alloca i64
  %t1595 = alloca i64
  %t1549 = alloca i64
  %t1598 = alloca i64
  %t1599 = alloca i64
  %t1604 = alloca i64
  %t1612 = alloca i64
  %t1613 = alloca i64
  %t1617 = alloca i64
  %t1620 = alloca i64
  %t1607 = alloca i64
  %t1621 = alloca i64
  %t1623 = alloca i64
  %t1624 = alloca i64
  %t1628 = alloca i64
  %t1632 = alloca i64
  %t1635 = alloca i64
  store i64 %a66, ptr %t1538
  %r1539 = load i64, ptr %t1538
  store i64 %r1539, ptr %t1540
  store i64 0, ptr %t1541
  %r1542 = load i64, ptr %t1540
  %r1543 = load i64, ptr %t1541
  %r1544 = icmp slt i64 %r1542, %r1543
  %r1545 = zext i1 %r1544 to i64
  store i64 %r1545, ptr %t1546
  %r1547 = load i64, ptr %t1546
  %r1548 = icmp ne i64 %r1547, 0
  store i64 zeroinitializer, ptr %t1549
  br i1 %r1548, label %L1550, label %L1552
L1550:
  store i64 45, ptr %t1553
  %r1554 = load i64, ptr %t1553
  %r1555 = call i64 @rt_err(i64 %r1554)
  store i64 %r1555, ptr %t1556
  %r1557 = load i64, ptr %t1538
  store i64 %r1557, ptr %t1558
  store i64 -10, ptr %t1559
  %r1560 = load i64, ptr %t1558
  %r1561 = load i64, ptr %t1559
  %r1562 = icmp sle i64 %r1560, %r1561
  %r1563 = zext i1 %r1562 to i64
  store i64 %r1563, ptr %t1564
  %r1565 = load i64, ptr %t1564
  %r1566 = icmp ne i64 %r1565, 0
  store i64 zeroinitializer, ptr %t1567
  br i1 %r1566, label %L1568, label %L1570
L1568:
  %r1571 = load i64, ptr %t1538
  store i64 %r1571, ptr %t1572
  store i64 10, ptr %t1573
  %r1574 = load i64, ptr %t1572
  %r1575 = load i64, ptr %t1573
  %r1576 = call i64 @rt_wquotient(i64 %r1574, i64 %r1575, i64 7)
  store i64 %r1576, ptr %t1577
  %r1578 = load i64, ptr %t1577
  %r1579 = call i64 @rt_err_digits_neg(i64 %r1578)
  store i64 %r1579, ptr %t1580
  store i64 0, ptr %t1567
  br label %L1570
L1570:
  store i64 48, ptr %t1581
  %r1582 = load i64, ptr %t1538
  store i64 %r1582, ptr %t1583
  store i64 10, ptr %t1584
  %r1585 = load i64, ptr %t1583
  %r1586 = load i64, ptr %t1584
  %r1587 = call i64 @rt_wremainder(i64 %r1585, i64 %r1586, i64 7)
  store i64 %r1587, ptr %t1588
  %r1589 = load i64, ptr %t1581
  %r1590 = load i64, ptr %t1588
  %r1591 = call i64 @rt_wsub(i64 %r1589, i64 %r1590, i64 7)
  store i64 %r1591, ptr %t1592
  %r1593 = load i64, ptr %t1592
  %r1594 = call i64 @rt_err(i64 %r1593)
  store i64 %r1594, ptr %t1595
  ret i64 0
L1596:
  store i64 0, ptr %t1549
  br label %L1552
L1552:
  %r1597 = load i64, ptr %t1538
  store i64 %r1597, ptr %t1598
  store i64 10, ptr %t1599
  %r1600 = load i64, ptr %t1598
  %r1601 = load i64, ptr %t1599
  %r1602 = icmp sge i64 %r1600, %r1601
  %r1603 = zext i1 %r1602 to i64
  store i64 %r1603, ptr %t1604
  %r1605 = load i64, ptr %t1604
  %r1606 = icmp ne i64 %r1605, 0
  store i64 zeroinitializer, ptr %t1607
  br i1 %r1606, label %L1608, label %L1610
L1608:
  %r1611 = load i64, ptr %t1538
  store i64 %r1611, ptr %t1612
  store i64 10, ptr %t1613
  %r1614 = load i64, ptr %t1612
  %r1615 = load i64, ptr %t1613
  %r1616 = call i64 @rt_wquotient(i64 %r1614, i64 %r1615, i64 7)
  store i64 %r1616, ptr %t1617
  %r1618 = load i64, ptr %t1617
  %r1619 = call i64 @rt_err_int(i64 %r1618)
  store i64 %r1619, ptr %t1620
  store i64 0, ptr %t1607
  br label %L1610
L1610:
  store i64 48, ptr %t1621
  %r1622 = load i64, ptr %t1538
  store i64 %r1622, ptr %t1623
  store i64 10, ptr %t1624
  %r1625 = load i64, ptr %t1623
  %r1626 = load i64, ptr %t1624
  %r1627 = call i64 @rt_wremainder(i64 %r1625, i64 %r1626, i64 7)
  store i64 %r1627, ptr %t1628
  %r1629 = load i64, ptr %t1621
  %r1630 = load i64, ptr %t1628
  %r1631 = call i64 @rt_wadd(i64 %r1629, i64 %r1630, i64 7)
  store i64 %r1631, ptr %t1632
  %r1633 = load i64, ptr %t1632
  %r1634 = call i64 @rt_err(i64 %r1633)
  store i64 %r1634, ptr %t1635
  ret i64 0
}
define i64 @rt_err_digits_neg(i64 %a67) {
entry:
  %t1636 = alloca i64
  %t1638 = alloca i64
  %t1639 = alloca i64
  %t1644 = alloca i64
  %t1652 = alloca i64
  %t1653 = alloca i64
  %t1657 = alloca i64
  %t1660 = alloca i64
  %t1647 = alloca i64
  %t1661 = alloca i64
  %t1663 = alloca i64
  %t1664 = alloca i64
  %t1668 = alloca i64
  %t1672 = alloca i64
  %t1675 = alloca i64
  store i64 %a67, ptr %t1636
  %r1637 = load i64, ptr %t1636
  store i64 %r1637, ptr %t1638
  store i64 -10, ptr %t1639
  %r1640 = load i64, ptr %t1638
  %r1641 = load i64, ptr %t1639
  %r1642 = icmp sle i64 %r1640, %r1641
  %r1643 = zext i1 %r1642 to i64
  store i64 %r1643, ptr %t1644
  %r1645 = load i64, ptr %t1644
  %r1646 = icmp ne i64 %r1645, 0
  store i64 zeroinitializer, ptr %t1647
  br i1 %r1646, label %L1648, label %L1650
L1648:
  %r1651 = load i64, ptr %t1636
  store i64 %r1651, ptr %t1652
  store i64 10, ptr %t1653
  %r1654 = load i64, ptr %t1652
  %r1655 = load i64, ptr %t1653
  %r1656 = call i64 @rt_wquotient(i64 %r1654, i64 %r1655, i64 7)
  store i64 %r1656, ptr %t1657
  %r1658 = load i64, ptr %t1657
  %r1659 = call i64 @rt_err_digits_neg(i64 %r1658)
  store i64 %r1659, ptr %t1660
  store i64 0, ptr %t1647
  br label %L1650
L1650:
  store i64 48, ptr %t1661
  %r1662 = load i64, ptr %t1636
  store i64 %r1662, ptr %t1663
  store i64 10, ptr %t1664
  %r1665 = load i64, ptr %t1663
  %r1666 = load i64, ptr %t1664
  %r1667 = call i64 @rt_wremainder(i64 %r1665, i64 %r1666, i64 7)
  store i64 %r1667, ptr %t1668
  %r1669 = load i64, ptr %t1661
  %r1670 = load i64, ptr %t1668
  %r1671 = call i64 @rt_wsub(i64 %r1669, i64 %r1670, i64 7)
  store i64 %r1671, ptr %t1672
  %r1673 = load i64, ptr %t1672
  %r1674 = call i64 @rt_err(i64 %r1673)
  store i64 %r1674, ptr %t1675
  ret i64 0
}
define i64 @rt_die() {
entry:
  %t1676 = alloca i64
  %t1679 = alloca i64
  %t1680 = alloca i64
  %t1683 = alloca i64
  %t1684 = alloca i64
  store i64 10, ptr %t1676
  %r1677 = load i64, ptr %t1676
  %r1678 = call i64 @rt_err(i64 %r1677)
  store i64 %r1678, ptr %t1679
  store i64 101, ptr %t1680
  %r1681 = load i64, ptr %t1680
  %r1682 = call i64 @rt_quit(i64 %r1681)
  store i64 %r1682, ptr %t1683
  store i64 0, ptr %t1684
  %r1685 = load i64, ptr %t1684
  ret i64 %r1685
}
define i64 @rt_panic_train(i64 %a68) {
entry:
  %t1686 = alloca i64
  %t1688 = alloca i64
  %t1690 = alloca i64
  %t1693 = alloca i64
  %t1695 = alloca i64
  store i64 %a68, ptr %t1686
  %r1687 = call i64 @rt_m_prefix()
  store i64 %r1687, ptr %t1688
  %r1689 = load i64, ptr %t1686
  store i64 %r1689, ptr %t1690
  %r1691 = load i64, ptr %t1690
  %r1692 = call i64 @rt_err_cstr(i64 %r1691)
  store i64 %r1692, ptr %t1693
  %r1694 = call i64 @rt_die()
  store i64 %r1694, ptr %t1695
  %r1696 = load i64, ptr %t1695
  ret i64 %r1696
}
define i64 @rt_demand(i64 %a69,i64 %a70) {
entry:
  %t1697 = alloca i64
  %t1698 = alloca i64
  %t1700 = alloca i64
  %t1701 = alloca i64
  %t1706 = alloca i64
  %t1713 = alloca i64
  %t1709 = alloca i64
  %t1717 = alloca i64
  %t1720 = alloca i64
  store i64 %a69, ptr %t1697
  store i64 %a70, ptr %t1698
  %r1699 = load i64, ptr %t1697
  store i64 %r1699, ptr %t1700
  store i64 0, ptr %t1701
  %r1702 = load i64, ptr %t1700
  %r1703 = load i64, ptr %t1701
  %r1704 = icmp ne i64 %r1702, %r1703
  %r1705 = zext i1 %r1704 to i64
  store i64 %r1705, ptr %t1706
  %r1707 = load i64, ptr %t1706
  %r1708 = icmp ne i64 %r1707, 0
  store i64 zeroinitializer, ptr %t1709
  br i1 %r1708, label %L1710, label %L1712
L1710:
  store i64 0, ptr %t1713
  %r1714 = load i64, ptr %t1713
  ret i64 %r1714
L1715:
  store i64 0, ptr %t1709
  br label %L1712
L1712:
  %r1716 = load i64, ptr %t1698
  store i64 %r1716, ptr %t1717
  %r1718 = load i64, ptr %t1717
  %r1719 = call i64 @rt_panic_train(i64 %r1718)
  store i64 %r1719, ptr %t1720
  %r1721 = load i64, ptr %t1720
  ret i64 %r1721
}
define i64 @rt_sv_fail() {
entry:
  %t1723 = alloca i64
  %t1725 = alloca i64
  %t1727 = alloca i64
  %r1722 = call i64 @rt_m_prefix()
  store i64 %r1722, ptr %t1723
  %r1724 = call i64 @rt_m_alloc()
  store i64 %r1724, ptr %t1725
  %r1726 = call i64 @rt_die()
  store i64 %r1726, ptr %t1727
  %r1728 = load i64, ptr %t1727
  ret i64 %r1728
}
define i64 @rt_max_word() {
entry:
  %t1729 = alloca i64
  store i64 9223372036854775807, ptr %t1729
  %r1730 = load i64, ptr %t1729
  ret i64 %r1730
}
define i64 @rt_grown_cap(i64 %a71,i64 %a72,i64 %a73) {
entry:
  %t1731 = alloca i64
  %t1732 = alloca i64
  %t1733 = alloca i64
  %t1735 = alloca i64
  %t1737 = alloca i64
  %t1739 = alloca i64
  %t1741 = alloca i64
  %t1746 = alloca i64
  %t1754 = alloca i64
  %t1749 = alloca i64
  %t1760 = alloca i64
  %t1762 = alloca i64
  %t1767 = alloca i64
  %t1771 = alloca i64
  %t1773 = alloca i64
  %t1774 = alloca i64
  %t1778 = alloca i64
  %t1783 = alloca i64
  %t1791 = alloca i64
  %t1786 = alloca i64
  %t1792 = alloca i64
  %t1796 = alloca i64
  %t1799 = alloca i64
  store i64 %a71, ptr %t1731
  store i64 %a72, ptr %t1732
  store i64 %a73, ptr %t1733
  %r1734 = load i64, ptr %t1731
  store i64 %r1734, ptr %t1735
  %r1736 = load i64, ptr %t1735
  store i64 %r1736, ptr %t1737
  %r1738 = load i64, ptr %t1737
  store i64 %r1738, ptr %t1739
  %r1740 = load i64, ptr %t1733
  store i64 %r1740, ptr %t1741
  %r1742 = load i64, ptr %t1739
  %r1743 = load i64, ptr %t1741
  %r1744 = icmp slt i64 %r1742, %r1743
  %r1745 = zext i1 %r1744 to i64
  store i64 %r1745, ptr %t1746
  %r1747 = load i64, ptr %t1746
  %r1748 = icmp ne i64 %r1747, 0
  store i64 zeroinitializer, ptr %t1749
  br i1 %r1748, label %L1750, label %L1752
L1750:
  %r1753 = load i64, ptr %t1733
  store i64 %r1753, ptr %t1754
  %r1755 = load i64, ptr %t1754
  store i64 %r1755, ptr %t1737
  store i64 0, ptr %t1749
  br label %L1752
L1752:
  br label %L1756
L1756:
  %r1759 = load i64, ptr %t1737
  store i64 %r1759, ptr %t1760
  %r1761 = load i64, ptr %t1732
  store i64 %r1761, ptr %t1762
  %r1763 = load i64, ptr %t1760
  %r1764 = load i64, ptr %t1762
  %r1765 = icmp slt i64 %r1763, %r1764
  %r1766 = zext i1 %r1765 to i64
  store i64 %r1766, ptr %t1767
  %r1768 = load i64, ptr %t1767
  %r1769 = icmp ne i64 %r1768, 0
  br i1 %r1769, label %L1757, label %L1758
L1757:
  %r1770 = load i64, ptr %t1737
  store i64 %r1770, ptr %t1771
  %r1772 = call i64 @rt_max_word()
  store i64 %r1772, ptr %t1773
  store i64 2, ptr %t1774
  %r1775 = load i64, ptr %t1773
  %r1776 = load i64, ptr %t1774
  %r1777 = call i64 @rt_wquotient(i64 %r1775, i64 %r1776, i64 7)
  store i64 %r1777, ptr %t1778
  %r1779 = load i64, ptr %t1771
  %r1780 = load i64, ptr %t1778
  %r1781 = icmp sgt i64 %r1779, %r1780
  %r1782 = zext i1 %r1781 to i64
  store i64 %r1782, ptr %t1783
  %r1784 = load i64, ptr %t1783
  %r1785 = icmp ne i64 %r1784, 0
  store i64 zeroinitializer, ptr %t1786
  br i1 %r1785, label %L1787, label %L1789
L1787:
  %r1790 = call i64 @rt_sv_fail()
  store i64 %r1790, ptr %t1791
  store i64 0, ptr %t1786
  br label %L1789
L1789:
  store i64 2, ptr %t1792
  %r1793 = load i64, ptr %t1737
  %r1794 = load i64, ptr %t1792
  %r1795 = call i64 @rt_wmul(i64 %r1793, i64 %r1794, i64 7)
  store i64 %r1795, ptr %t1796
  %r1797 = load i64, ptr %t1796
  store i64 %r1797, ptr %t1737
  br label %L1756
L1758:
  %r1798 = load i64, ptr %t1737
  store i64 %r1798, ptr %t1799
  %r1800 = load i64, ptr %t1799
  ret i64 %r1800
}
define i64 @rt_resize(i64 %a74,i64 %a75) {
entry:
  %t1801 = alloca i64
  %t1802 = alloca i64
  %t1804 = alloca i64
  %t1807 = alloca i64
  %t1812 = alloca i64
  %t1814 = alloca i64
  %t1816 = alloca i64
  %t1817 = alloca i64
  %t1822 = alloca i64
  %t1830 = alloca i64
  %t1825 = alloca i64
  %t1832 = alloca i64
  store i64 %a74, ptr %t1801
  store i64 %a75, ptr %t1802
  %r1803 = load i64, ptr %t1801
  store i64 %r1803, ptr %t1804
  %r1805 = load i64, ptr %t1804
  %r1806 = load i64, ptr %t1802
  store i64 %r1806, ptr %t1807
  %r1808 = load i64, ptr %t1807
  %r1809 = load i64, ptr %t1804
  %r1810 = load i64, ptr %t1807
  %r1811 = call i64 @realloc(i64 %r1809, i64 %r1810)
  store i64 %r1811, ptr %t1812
  %r1813 = load i64, ptr %t1812
  store i64 %r1813, ptr %t1814
  %r1815 = load i64, ptr %t1814
  store i64 %r1815, ptr %t1816
  store i64 0, ptr %t1817
  %r1818 = load i64, ptr %t1816
  %r1819 = load i64, ptr %t1817
  %r1820 = icmp eq i64 %r1818, %r1819
  %r1821 = zext i1 %r1820 to i64
  store i64 %r1821, ptr %t1822
  %r1823 = load i64, ptr %t1822
  %r1824 = icmp ne i64 %r1823, 0
  store i64 zeroinitializer, ptr %t1825
  br i1 %r1824, label %L1826, label %L1828
L1826:
  %r1829 = call i64 @rt_sv_fail()
  store i64 %r1829, ptr %t1830
  store i64 0, ptr %t1825
  br label %L1828
L1828:
  %r1831 = load i64, ptr %t1814
  store i64 %r1831, ptr %t1832
  %r1833 = load i64, ptr %t1832
  ret i64 %r1833
}
define i64 @rt_s_slot(i64 %a76) {
entry:
  %t1834 = alloca i64
  %t1835 = alloca i64
  %t1838 = alloca i64
  %t1841 = alloca i64
  %t1843 = alloca i64
  %t1846 = alloca i64
  store i64 %a76, ptr %t1834
  store i64 0, ptr %t1835
  %r1836 = load i64, ptr %t1835
  %r1837 = call i64 @rt_st(i64 %r1836)
  store i64 %r1837, ptr %t1838
  %r1839 = load i64, ptr %t1838
  %r1840 = load i64, ptr %t1834
  store i64 %r1840, ptr %t1841
  %r1842 = load i64, ptr %t1841
  store i64 24, ptr %t1843
  %r1844 = load i64, ptr %t1843
  %r1845 = call i64 @rt_slot(i64 %r1839,i64 %r1842,i64 %r1844)
  store i64 %r1845, ptr %t1846
  %r1847 = load i64, ptr %t1846
  ret i64 %r1847
}
define i64 @rt_sv_handle() {
entry:
  %t1848 = alloca i64
  %t1850 = alloca i64
  %t1853 = alloca i64
  %t1854 = alloca i64
  %t1858 = alloca i64
  %t1861 = alloca i64
  %t1862 = alloca i64
  %t1865 = alloca i64
  %t1866 = alloca i64
  %t1870 = alloca i64
  %t1872 = alloca i64
  %t1874 = alloca i64
  %t1875 = alloca i64
  %t1880 = alloca i64
  %t1888 = alloca i64
  %t1891 = alloca i64
  %t1893 = alloca i64
  %t1894 = alloca i64
  %t1897 = alloca i64
  %t1900 = alloca i64
  %t1901 = alloca i64
  %t1905 = alloca i64
  %t1908 = alloca i64
  %t1910 = alloca i64
  %t1912 = alloca i64
  %t1915 = alloca i64
  %t1917 = alloca i64
  %t1919 = alloca i64
  %t1922 = alloca i64
  %t1924 = alloca i64
  %t1927 = alloca i64
  %t1929 = alloca i64
  %t1931 = alloca i64
  %t1934 = alloca i64
  %t1936 = alloca i64
  %t1939 = alloca i64
  %t1941 = alloca i64
  %t1883 = alloca i64
  %t1944 = alloca i64
  %t1947 = alloca i64
  %t1948 = alloca i64
  %t1951 = alloca i64
  %t1956 = alloca i64
  %t1963 = alloca i64
  %t1966 = alloca i64
  %t1967 = alloca i64
  %t1971 = alloca i64
  %t1973 = alloca i64
  %t1974 = alloca i64
  %t1977 = alloca i64
  %t1978 = alloca i64
  %t1983 = alloca i64
  %t1990 = alloca i64
  %t1986 = alloca i64
  %t1993 = alloca i64
  %t1995 = alloca i64
  %t1996 = alloca i64
  %t2000 = alloca i64
  %t2005 = alloca i64
  %t2013 = alloca i64
  %t2008 = alloca i64
  %t2014 = alloca i64
  %t2016 = alloca i64
  %t2019 = alloca i64
  %t2022 = alloca i64
  %t2023 = alloca i64
  %t2027 = alloca i64
  %t2030 = alloca i64
  %t2033 = alloca i64
  %t2034 = alloca i64
  %t2037 = alloca i64
  %t2040 = alloca i64
  %t1959 = alloca i64
  %t2041 = alloca i64
  %t2044 = alloca i64
  %t2046 = alloca i64
  %t2048 = alloca i64
  %t2051 = alloca i64
  %t2053 = alloca i64
  %t2055 = alloca i64
  %t2057 = alloca i64
  %t2060 = alloca i64
  %t2062 = alloca i64
  %t2064 = alloca i64
  %t2067 = alloca i64
  %t2069 = alloca i64
  %t2072 = alloca i64
  %t2074 = alloca i64
  %t2076 = alloca i64
  %t2079 = alloca i64
  %t2081 = alloca i64
  %t2084 = alloca i64
  %t2085 = alloca i64
  %t2088 = alloca i64
  %t2089 = alloca i64
  %t2093 = alloca i64
  %t2096 = alloca i64
  %t2098 = alloca i64
  store i64 4, ptr %t1848
  %r1849 = load i64, ptr %t1848
  store i64 4, ptr %t1850
  %r1851 = load i64, ptr %t1850
  %r1852 = call i64 @rt_st(i64 %r1851)
  store i64 %r1852, ptr %t1853
  store i64 1, ptr %t1854
  %r1855 = load i64, ptr %t1853
  %r1856 = load i64, ptr %t1854
  %r1857 = call i64 @rt_wadd(i64 %r1855, i64 %r1856, i64 7)
  store i64 %r1857, ptr %t1858
  %r1859 = load i64, ptr %t1858
  %r1860 = call i64 @rt_set_st(i64 %r1849,i64 %r1859)
  store i64 %r1860, ptr %t1861
  store i64 3, ptr %t1862
  %r1863 = load i64, ptr %t1862
  %r1864 = call i64 @rt_st(i64 %r1863)
  store i64 %r1864, ptr %t1865
  store i64 1, ptr %t1866
  %r1867 = load i64, ptr %t1865
  %r1868 = load i64, ptr %t1866
  %r1869 = call i64 @rt_wsub(i64 %r1867, i64 %r1868, i64 7)
  store i64 %r1869, ptr %t1870
  %r1871 = load i64, ptr %t1870
  store i64 %r1871, ptr %t1872
  %r1873 = load i64, ptr %t1872
  store i64 %r1873, ptr %t1874
  store i64 0, ptr %t1875
  %r1876 = load i64, ptr %t1874
  %r1877 = load i64, ptr %t1875
  %r1878 = icmp sge i64 %r1876, %r1877
  %r1879 = zext i1 %r1878 to i64
  store i64 %r1879, ptr %t1880
  %r1881 = load i64, ptr %t1880
  %r1882 = icmp ne i64 %r1881, 0
  store i64 zeroinitializer, ptr %t1883
  br i1 %r1882, label %L1884, label %L1886
L1884:
  %r1887 = load i64, ptr %t1872
  store i64 %r1887, ptr %t1888
  %r1889 = load i64, ptr %t1888
  %r1890 = call i64 @rt_s_slot(i64 %r1889)
  store i64 %r1890, ptr %t1891
  %r1892 = load i64, ptr %t1891
  store i64 %r1892, ptr %t1893
  store i64 3, ptr %t1894
  %r1895 = load i64, ptr %t1894
  %r1896 = load i64, ptr %t1893
  store i64 %r1896, ptr %t1897
  %r1898 = load i64, ptr %t1897
  %r1899 = call i64 @rt_peek(i64 %r1898)
  store i64 %r1899, ptr %t1900
  store i64 1, ptr %t1901
  %r1902 = load i64, ptr %t1900
  %r1903 = load i64, ptr %t1901
  %r1904 = call i64 @rt_wadd(i64 %r1902, i64 %r1903, i64 7)
  store i64 %r1904, ptr %t1905
  %r1906 = load i64, ptr %t1905
  %r1907 = call i64 @rt_set_st(i64 %r1895,i64 %r1906)
  store i64 %r1907, ptr %t1908
  %r1909 = load i64, ptr %t1893
  store i64 %r1909, ptr %t1910
  %r1911 = load i64, ptr %t1910
  store i64 0, ptr %t1912
  %r1913 = load i64, ptr %t1912
  %r1914 = call i64 @rt_poke(i64 %r1911,i64 %r1913)
  store i64 %r1914, ptr %t1915
  %r1916 = load i64, ptr %t1893
  store i64 %r1916, ptr %t1917
  %r1918 = load i64, ptr %t1917
  store i64 1, ptr %t1919
  %r1920 = load i64, ptr %t1919
  %r1921 = call i64 @rt_at(i64 %r1918,i64 %r1920)
  store i64 %r1921, ptr %t1922
  %r1923 = load i64, ptr %t1922
  store i64 0, ptr %t1924
  %r1925 = load i64, ptr %t1924
  %r1926 = call i64 @rt_poke(i64 %r1923,i64 %r1925)
  store i64 %r1926, ptr %t1927
  %r1928 = load i64, ptr %t1893
  store i64 %r1928, ptr %t1929
  %r1930 = load i64, ptr %t1929
  store i64 2, ptr %t1931
  %r1932 = load i64, ptr %t1931
  %r1933 = call i64 @rt_at(i64 %r1930,i64 %r1932)
  store i64 %r1933, ptr %t1934
  %r1935 = load i64, ptr %t1934
  store i64 0, ptr %t1936
  %r1937 = load i64, ptr %t1936
  %r1938 = call i64 @rt_poke(i64 %r1935,i64 %r1937)
  store i64 %r1938, ptr %t1939
  %r1940 = load i64, ptr %t1872
  store i64 %r1940, ptr %t1941
  %r1942 = load i64, ptr %t1941
  ret i64 %r1942
L1943:
  store i64 0, ptr %t1883
  br label %L1886
L1886:
  store i64 1, ptr %t1944
  %r1945 = load i64, ptr %t1944
  %r1946 = call i64 @rt_st(i64 %r1945)
  store i64 %r1946, ptr %t1947
  store i64 2, ptr %t1948
  %r1949 = load i64, ptr %t1948
  %r1950 = call i64 @rt_st(i64 %r1949)
  store i64 %r1950, ptr %t1951
  %r1952 = load i64, ptr %t1947
  %r1953 = load i64, ptr %t1951
  %r1954 = icmp eq i64 %r1952, %r1953
  %r1955 = zext i1 %r1954 to i64
  store i64 %r1955, ptr %t1956
  %r1957 = load i64, ptr %t1956
  %r1958 = icmp ne i64 %r1957, 0
  store i64 zeroinitializer, ptr %t1959
  br i1 %r1958, label %L1960, label %L1962
L1960:
  store i64 2, ptr %t1963
  %r1964 = load i64, ptr %t1963
  %r1965 = call i64 @rt_st(i64 %r1964)
  store i64 %r1965, ptr %t1966
  store i64 2, ptr %t1967
  %r1968 = load i64, ptr %t1966
  %r1969 = load i64, ptr %t1967
  %r1970 = call i64 @rt_wmul(i64 %r1968, i64 %r1969, i64 7)
  store i64 %r1970, ptr %t1971
  %r1972 = load i64, ptr %t1971
  store i64 %r1972, ptr %t1973
  store i64 2, ptr %t1974
  %r1975 = load i64, ptr %t1974
  %r1976 = call i64 @rt_st(i64 %r1975)
  store i64 %r1976, ptr %t1977
  store i64 16, ptr %t1978
  %r1979 = load i64, ptr %t1977
  %r1980 = load i64, ptr %t1978
  %r1981 = icmp slt i64 %r1979, %r1980
  %r1982 = zext i1 %r1981 to i64
  store i64 %r1982, ptr %t1983
  %r1984 = load i64, ptr %t1983
  %r1985 = icmp ne i64 %r1984, 0
  store i64 zeroinitializer, ptr %t1986
  br i1 %r1985, label %L1987, label %L1989
L1987:
  store i64 16, ptr %t1990
  %r1991 = load i64, ptr %t1990
  store i64 %r1991, ptr %t1973
  store i64 0, ptr %t1986
  br label %L1989
L1989:
  %r1992 = load i64, ptr %t1973
  store i64 %r1992, ptr %t1993
  %r1994 = call i64 @rt_max_word()
  store i64 %r1994, ptr %t1995
  store i64 24, ptr %t1996
  %r1997 = load i64, ptr %t1995
  %r1998 = load i64, ptr %t1996
  %r1999 = call i64 @rt_wquotient(i64 %r1997, i64 %r1998, i64 7)
  store i64 %r1999, ptr %t2000
  %r2001 = load i64, ptr %t1993
  %r2002 = load i64, ptr %t2000
  %r2003 = icmp sgt i64 %r2001, %r2002
  %r2004 = zext i1 %r2003 to i64
  store i64 %r2004, ptr %t2005
  %r2006 = load i64, ptr %t2005
  %r2007 = icmp ne i64 %r2006, 0
  store i64 zeroinitializer, ptr %t2008
  br i1 %r2007, label %L2009, label %L2011
L2009:
  %r2012 = call i64 @rt_sv_fail()
  store i64 %r2012, ptr %t2013
  store i64 0, ptr %t2008
  br label %L2011
L2011:
  store i64 0, ptr %t2014
  %r2015 = load i64, ptr %t2014
  store i64 0, ptr %t2016
  %r2017 = load i64, ptr %t2016
  %r2018 = call i64 @rt_st(i64 %r2017)
  store i64 %r2018, ptr %t2019
  %r2020 = load i64, ptr %t2019
  %r2021 = load i64, ptr %t1973
  store i64 %r2021, ptr %t2022
  store i64 24, ptr %t2023
  %r2024 = load i64, ptr %t2022
  %r2025 = load i64, ptr %t2023
  %r2026 = call i64 @rt_wmul(i64 %r2024, i64 %r2025, i64 7)
  store i64 %r2026, ptr %t2027
  %r2028 = load i64, ptr %t2027
  %r2029 = call i64 @rt_resize(i64 %r2020,i64 %r2028)
  store i64 %r2029, ptr %t2030
  %r2031 = load i64, ptr %t2030
  %r2032 = call i64 @rt_set_st(i64 %r2015,i64 %r2031)
  store i64 %r2032, ptr %t2033
  store i64 2, ptr %t2034
  %r2035 = load i64, ptr %t2034
  %r2036 = load i64, ptr %t1973
  store i64 %r2036, ptr %t2037
  %r2038 = load i64, ptr %t2037
  %r2039 = call i64 @rt_set_st(i64 %r2035,i64 %r2038)
  store i64 %r2039, ptr %t2040
  store i64 0, ptr %t1959
  br label %L1962
L1962:
  store i64 1, ptr %t2041
  %r2042 = load i64, ptr %t2041
  %r2043 = call i64 @rt_st(i64 %r2042)
  store i64 %r2043, ptr %t2044
  %r2045 = load i64, ptr %t2044
  store i64 %r2045, ptr %t2046
  %r2047 = load i64, ptr %t2046
  store i64 %r2047, ptr %t2048
  %r2049 = load i64, ptr %t2048
  %r2050 = call i64 @rt_s_slot(i64 %r2049)
  store i64 %r2050, ptr %t2051
  %r2052 = load i64, ptr %t2051
  store i64 %r2052, ptr %t2053
  %r2054 = load i64, ptr %t2053
  store i64 %r2054, ptr %t2055
  %r2056 = load i64, ptr %t2055
  store i64 0, ptr %t2057
  %r2058 = load i64, ptr %t2057
  %r2059 = call i64 @rt_poke(i64 %r2056,i64 %r2058)
  store i64 %r2059, ptr %t2060
  %r2061 = load i64, ptr %t2053
  store i64 %r2061, ptr %t2062
  %r2063 = load i64, ptr %t2062
  store i64 1, ptr %t2064
  %r2065 = load i64, ptr %t2064
  %r2066 = call i64 @rt_at(i64 %r2063,i64 %r2065)
  store i64 %r2066, ptr %t2067
  %r2068 = load i64, ptr %t2067
  store i64 0, ptr %t2069
  %r2070 = load i64, ptr %t2069
  %r2071 = call i64 @rt_poke(i64 %r2068,i64 %r2070)
  store i64 %r2071, ptr %t2072
  %r2073 = load i64, ptr %t2053
  store i64 %r2073, ptr %t2074
  %r2075 = load i64, ptr %t2074
  store i64 2, ptr %t2076
  %r2077 = load i64, ptr %t2076
  %r2078 = call i64 @rt_at(i64 %r2075,i64 %r2077)
  store i64 %r2078, ptr %t2079
  %r2080 = load i64, ptr %t2079
  store i64 0, ptr %t2081
  %r2082 = load i64, ptr %t2081
  %r2083 = call i64 @rt_poke(i64 %r2080,i64 %r2082)
  store i64 %r2083, ptr %t2084
  store i64 1, ptr %t2085
  %r2086 = load i64, ptr %t2085
  %r2087 = load i64, ptr %t2046
  store i64 %r2087, ptr %t2088
  store i64 1, ptr %t2089
  %r2090 = load i64, ptr %t2088
  %r2091 = load i64, ptr %t2089
  %r2092 = call i64 @rt_wadd(i64 %r2090, i64 %r2091, i64 7)
  store i64 %r2092, ptr %t2093
  %r2094 = load i64, ptr %t2093
  %r2095 = call i64 @rt_set_st(i64 %r2086,i64 %r2094)
  store i64 %r2095, ptr %t2096
  %r2097 = load i64, ptr %t2046
  store i64 %r2097, ptr %t2098
  %r2099 = load i64, ptr %t2098
  ret i64 %r2099
}
define i64 @rt_str_range() {
entry:
  %t2101 = alloca i64
  %t2103 = alloca i64
  %t2105 = alloca i64
  %r2100 = call i64 @rt_m_prefix()
  store i64 %r2100, ptr %t2101
  %r2102 = call i64 @rt_m_str_range()
  store i64 %r2102, ptr %t2103
  %r2104 = call i64 @rt_die()
  store i64 %r2104, ptr %t2105
  ret i64 0
}
define i64 @rt_str_freed() {
entry:
  %t2107 = alloca i64
  %t2109 = alloca i64
  %t2111 = alloca i64
  %r2106 = call i64 @rt_m_prefix()
  store i64 %r2106, ptr %t2107
  %r2108 = call i64 @rt_m_str_freed()
  store i64 %r2108, ptr %t2109
  %r2110 = call i64 @rt_die()
  store i64 %r2110, ptr %t2111
  ret i64 0
}
define i64 @rt_sv_obj(i64 %a77) {
entry:
  %t2112 = alloca i64
  %t2114 = alloca i64
  %t2115 = alloca i64
  %t2120 = alloca i64
  %t2122 = alloca i64
  %t2128 = alloca i64
  %t2129 = alloca i64
  %t2132 = alloca i64
  %t2137 = alloca i64
  %t2146 = alloca i64
  %t2141 = alloca i64
  %t2148 = alloca i64
  %t2151 = alloca i64
  %t2153 = alloca i64
  %t2155 = alloca i64
  %t2157 = alloca i64
  %t2160 = alloca i64
  %t2163 = alloca i64
  %t2164 = alloca i64
  %t2169 = alloca i64
  %t2177 = alloca i64
  %t2172 = alloca i64
  %t2179 = alloca i64
  store i64 %a77, ptr %t2112
  %r2113 = load i64, ptr %t2112
  store i64 %r2113, ptr %t2114
  store i64 0, ptr %t2115
  %r2116 = load i64, ptr %t2114
  %r2117 = load i64, ptr %t2115
  %r2118 = icmp slt i64 %r2116, %r2117
  %r2119 = zext i1 %r2118 to i64
  store i64 %r2119, ptr %t2120
  %r2121 = load i64, ptr %t2120
  store i64 %r2121, ptr %t2122
  %r2123 = load i64, ptr %t2122
  %r2124 = icmp ne i64 %r2123, 0
  br i1 %r2124, label %L2126, label %L2125
L2125:
  %r2127 = load i64, ptr %t2112
  store i64 %r2127, ptr %t2128
  store i64 1, ptr %t2129
  %r2130 = load i64, ptr %t2129
  %r2131 = call i64 @rt_st(i64 %r2130)
  store i64 %r2131, ptr %t2132
  %r2133 = load i64, ptr %t2128
  %r2134 = load i64, ptr %t2132
  %r2135 = icmp sge i64 %r2133, %r2134
  %r2136 = zext i1 %r2135 to i64
  store i64 %r2136, ptr %t2137
  %r2138 = load i64, ptr %t2137
  store i64 %r2138, ptr %t2122
  br label %L2126
L2126:
  %r2139 = load i64, ptr %t2122
  %r2140 = icmp ne i64 %r2139, 0
  store i64 zeroinitializer, ptr %t2141
  br i1 %r2140, label %L2142, label %L2144
L2142:
  %r2145 = call i64 @rt_str_range()
  store i64 %r2145, ptr %t2146
  store i64 0, ptr %t2141
  br label %L2144
L2144:
  %r2147 = load i64, ptr %t2112
  store i64 %r2147, ptr %t2148
  %r2149 = load i64, ptr %t2148
  %r2150 = call i64 @rt_s_slot(i64 %r2149)
  store i64 %r2150, ptr %t2151
  %r2152 = load i64, ptr %t2151
  store i64 %r2152, ptr %t2153
  %r2154 = load i64, ptr %t2153
  store i64 %r2154, ptr %t2155
  %r2156 = load i64, ptr %t2155
  store i64 1, ptr %t2157
  %r2158 = load i64, ptr %t2157
  %r2159 = call i64 @rt_at(i64 %r2156,i64 %r2158)
  store i64 %r2159, ptr %t2160
  %r2161 = load i64, ptr %t2160
  %r2162 = call i64 @rt_peek(i64 %r2161)
  store i64 %r2162, ptr %t2163
  store i64 -1, ptr %t2164
  %r2165 = load i64, ptr %t2163
  %r2166 = load i64, ptr %t2164
  %r2167 = icmp eq i64 %r2165, %r2166
  %r2168 = zext i1 %r2167 to i64
  store i64 %r2168, ptr %t2169
  %r2170 = load i64, ptr %t2169
  %r2171 = icmp ne i64 %r2170, 0
  store i64 zeroinitializer, ptr %t2172
  br i1 %r2171, label %L2173, label %L2175
L2173:
  %r2176 = call i64 @rt_str_freed()
  store i64 %r2176, ptr %t2177
  store i64 0, ptr %t2172
  br label %L2175
L2175:
  %r2178 = load i64, ptr %t2153
  store i64 %r2178, ptr %t2179
  %r2180 = load i64, ptr %t2179
  ret i64 %r2180
}
define i64 @rt_s_reserve(i64 %a78,i64 %a79) {
entry:
  %t2181 = alloca i64
  %t2182 = alloca i64
  %t2184 = alloca i64
  %t2186 = alloca i64
  %t2188 = alloca i64
  %t2191 = alloca i64
  %t2194 = alloca i64
  %t2199 = alloca i64
  %t2207 = alloca i64
  %t2209 = alloca i64
  %t2212 = alloca i64
  %t2215 = alloca i64
  %t2218 = alloca i64
  %t2220 = alloca i64
  %t2223 = alloca i64
  %t2225 = alloca i64
  %t2227 = alloca i64
  %t2229 = alloca i64
  %t2232 = alloca i64
  %t2235 = alloca i64
  %t2237 = alloca i64
  %t2240 = alloca i64
  %t2243 = alloca i64
  %t2246 = alloca i64
  %t2249 = alloca i64
  %t2252 = alloca i64
  %t2254 = alloca i64
  %t2256 = alloca i64
  %t2259 = alloca i64
  %t2262 = alloca i64
  %t2265 = alloca i64
  %t2202 = alloca i64
  store i64 %a78, ptr %t2181
  store i64 %a79, ptr %t2182
  %r2183 = load i64, ptr %t2182
  store i64 %r2183, ptr %t2184
  %r2185 = load i64, ptr %t2181
  store i64 %r2185, ptr %t2186
  %r2187 = load i64, ptr %t2186
  store i64 1, ptr %t2188
  %r2189 = load i64, ptr %t2188
  %r2190 = call i64 @rt_at(i64 %r2187,i64 %r2189)
  store i64 %r2190, ptr %t2191
  %r2192 = load i64, ptr %t2191
  %r2193 = call i64 @rt_peek(i64 %r2192)
  store i64 %r2193, ptr %t2194
  %r2195 = load i64, ptr %t2184
  %r2196 = load i64, ptr %t2194
  %r2197 = icmp sgt i64 %r2195, %r2196
  %r2198 = zext i1 %r2197 to i64
  store i64 %r2198, ptr %t2199
  %r2200 = load i64, ptr %t2199
  %r2201 = icmp ne i64 %r2200, 0
  store i64 zeroinitializer, ptr %t2202
  br i1 %r2201, label %L2203, label %L2205
L2203:
  %r2206 = load i64, ptr %t2181
  store i64 %r2206, ptr %t2207
  %r2208 = load i64, ptr %t2207
  store i64 1, ptr %t2209
  %r2210 = load i64, ptr %t2209
  %r2211 = call i64 @rt_at(i64 %r2208,i64 %r2210)
  store i64 %r2211, ptr %t2212
  %r2213 = load i64, ptr %t2212
  %r2214 = call i64 @rt_peek(i64 %r2213)
  store i64 %r2214, ptr %t2215
  %r2216 = load i64, ptr %t2215
  %r2217 = load i64, ptr %t2182
  store i64 %r2217, ptr %t2218
  %r2219 = load i64, ptr %t2218
  store i64 16, ptr %t2220
  %r2221 = load i64, ptr %t2220
  %r2222 = call i64 @rt_grown_cap(i64 %r2216,i64 %r2219,i64 %r2221)
  store i64 %r2222, ptr %t2223
  %r2224 = load i64, ptr %t2223
  store i64 %r2224, ptr %t2225
  %r2226 = load i64, ptr %t2181
  store i64 %r2226, ptr %t2227
  %r2228 = load i64, ptr %t2227
  store i64 2, ptr %t2229
  %r2230 = load i64, ptr %t2229
  %r2231 = call i64 @rt_at(i64 %r2228,i64 %r2230)
  store i64 %r2231, ptr %t2232
  %r2233 = load i64, ptr %t2232
  %r2234 = load i64, ptr %t2181
  store i64 %r2234, ptr %t2235
  %r2236 = load i64, ptr %t2235
  store i64 2, ptr %t2237
  %r2238 = load i64, ptr %t2237
  %r2239 = call i64 @rt_at(i64 %r2236,i64 %r2238)
  store i64 %r2239, ptr %t2240
  %r2241 = load i64, ptr %t2240
  %r2242 = call i64 @rt_peek(i64 %r2241)
  store i64 %r2242, ptr %t2243
  %r2244 = load i64, ptr %t2243
  %r2245 = load i64, ptr %t2225
  store i64 %r2245, ptr %t2246
  %r2247 = load i64, ptr %t2246
  %r2248 = call i64 @rt_resize(i64 %r2244,i64 %r2247)
  store i64 %r2248, ptr %t2249
  %r2250 = load i64, ptr %t2249
  %r2251 = call i64 @rt_poke(i64 %r2233,i64 %r2250)
  store i64 %r2251, ptr %t2252
  %r2253 = load i64, ptr %t2181
  store i64 %r2253, ptr %t2254
  %r2255 = load i64, ptr %t2254
  store i64 1, ptr %t2256
  %r2257 = load i64, ptr %t2256
  %r2258 = call i64 @rt_at(i64 %r2255,i64 %r2257)
  store i64 %r2258, ptr %t2259
  %r2260 = load i64, ptr %t2259
  %r2261 = load i64, ptr %t2225
  store i64 %r2261, ptr %t2262
  %r2263 = load i64, ptr %t2262
  %r2264 = call i64 @rt_poke(i64 %r2260,i64 %r2263)
  store i64 %r2264, ptr %t2265
  store i64 0, ptr %t2202
  br label %L2205
L2205:
  %r2266 = load i64, ptr %t2202
  ret i64 %r2266
}
define i64 @rt_str_free(i64 %a80) {
entry:
  %t2267 = alloca i64
  %t2269 = alloca i64
  %t2270 = alloca i64
  %t2275 = alloca i64
  %t2282 = alloca i64
  %t2278 = alloca i64
  %t2286 = alloca i64
  %t2289 = alloca i64
  %t2291 = alloca i64
  %t2293 = alloca i64
  %t2295 = alloca i64
  %t2298 = alloca i64
  %t2301 = alloca i64
  %t2305 = alloca i64
  %t2307 = alloca i64
  %t2310 = alloca i64
  %t2312 = alloca i64
  %t2315 = alloca i64
  %t2317 = alloca i64
  %t2319 = alloca i64
  %t2322 = alloca i64
  %t2324 = alloca i64
  %t2327 = alloca i64
  %t2329 = alloca i64
  %t2331 = alloca i64
  %t2334 = alloca i64
  %t2335 = alloca i64
  %t2339 = alloca i64
  %t2342 = alloca i64
  %t2343 = alloca i64
  %t2346 = alloca i64
  %t2347 = alloca i64
  %t2351 = alloca i64
  %t2354 = alloca i64
  %t2355 = alloca i64
  %t2357 = alloca i64
  %t2360 = alloca i64
  %t2361 = alloca i64
  %t2365 = alloca i64
  %t2368 = alloca i64
  %t2369 = alloca i64
  store i64 %a80, ptr %t2267
  %r2268 = load i64, ptr %t2267
  store i64 %r2268, ptr %t2269
  store i64 -1, ptr %t2270
  %r2271 = load i64, ptr %t2269
  %r2272 = load i64, ptr %t2270
  %r2273 = icmp eq i64 %r2271, %r2272
  %r2274 = zext i1 %r2273 to i64
  store i64 %r2274, ptr %t2275
  %r2276 = load i64, ptr %t2275
  %r2277 = icmp ne i64 %r2276, 0
  store i64 zeroinitializer, ptr %t2278
  br i1 %r2277, label %L2279, label %L2281
L2279:
  store i64 0, ptr %t2282
  %r2283 = load i64, ptr %t2282
  ret i64 %r2283
L2284:
  store i64 0, ptr %t2278
  br label %L2281
L2281:
  %r2285 = load i64, ptr %t2267
  store i64 %r2285, ptr %t2286
  %r2287 = load i64, ptr %t2286
  %r2288 = call i64 @rt_sv_obj(i64 %r2287)
  store i64 %r2288, ptr %t2289
  %r2290 = load i64, ptr %t2289
  store i64 %r2290, ptr %t2291
  %r2292 = load i64, ptr %t2291
  store i64 %r2292, ptr %t2293
  %r2294 = load i64, ptr %t2293
  store i64 2, ptr %t2295
  %r2296 = load i64, ptr %t2295
  %r2297 = call i64 @rt_at(i64 %r2294,i64 %r2296)
  store i64 %r2297, ptr %t2298
  %r2299 = load i64, ptr %t2298
  %r2300 = call i64 @rt_peek(i64 %r2299)
  store i64 %r2300, ptr %t2301
  %r2302 = load i64, ptr %t2301
  %r2303 = load i64, ptr %t2301
  call void @free(i64 %r2303)
  %r2304 = load i64, ptr %t2291
  store i64 %r2304, ptr %t2305
  %r2306 = load i64, ptr %t2305
  store i64 2, ptr %t2307
  %r2308 = load i64, ptr %t2307
  %r2309 = call i64 @rt_at(i64 %r2306,i64 %r2308)
  store i64 %r2309, ptr %t2310
  %r2311 = load i64, ptr %t2310
  store i64 0, ptr %t2312
  %r2313 = load i64, ptr %t2312
  %r2314 = call i64 @rt_poke(i64 %r2311,i64 %r2313)
  store i64 %r2314, ptr %t2315
  %r2316 = load i64, ptr %t2291
  store i64 %r2316, ptr %t2317
  %r2318 = load i64, ptr %t2317
  store i64 1, ptr %t2319
  %r2320 = load i64, ptr %t2319
  %r2321 = call i64 @rt_at(i64 %r2318,i64 %r2320)
  store i64 %r2321, ptr %t2322
  %r2323 = load i64, ptr %t2322
  store i64 -1, ptr %t2324
  %r2325 = load i64, ptr %t2324
  %r2326 = call i64 @rt_poke(i64 %r2323,i64 %r2325)
  store i64 %r2326, ptr %t2327
  %r2328 = load i64, ptr %t2291
  store i64 %r2328, ptr %t2329
  %r2330 = load i64, ptr %t2329
  store i64 3, ptr %t2331
  %r2332 = load i64, ptr %t2331
  %r2333 = call i64 @rt_st(i64 %r2332)
  store i64 %r2333, ptr %t2334
  store i64 1, ptr %t2335
  %r2336 = load i64, ptr %t2334
  %r2337 = load i64, ptr %t2335
  %r2338 = call i64 @rt_wsub(i64 %r2336, i64 %r2337, i64 7)
  store i64 %r2338, ptr %t2339
  %r2340 = load i64, ptr %t2339
  %r2341 = call i64 @rt_poke(i64 %r2330,i64 %r2340)
  store i64 %r2341, ptr %t2342
  store i64 3, ptr %t2343
  %r2344 = load i64, ptr %t2343
  %r2345 = load i64, ptr %t2267
  store i64 %r2345, ptr %t2346
  store i64 1, ptr %t2347
  %r2348 = load i64, ptr %t2346
  %r2349 = load i64, ptr %t2347
  %r2350 = call i64 @rt_wadd(i64 %r2348, i64 %r2349, i64 7)
  store i64 %r2350, ptr %t2351
  %r2352 = load i64, ptr %t2351
  %r2353 = call i64 @rt_set_st(i64 %r2344,i64 %r2352)
  store i64 %r2353, ptr %t2354
  store i64 4, ptr %t2355
  %r2356 = load i64, ptr %t2355
  store i64 4, ptr %t2357
  %r2358 = load i64, ptr %t2357
  %r2359 = call i64 @rt_st(i64 %r2358)
  store i64 %r2359, ptr %t2360
  store i64 1, ptr %t2361
  %r2362 = load i64, ptr %t2360
  %r2363 = load i64, ptr %t2361
  %r2364 = call i64 @rt_wsub(i64 %r2362, i64 %r2363, i64 7)
  store i64 %r2364, ptr %t2365
  %r2366 = load i64, ptr %t2365
  %r2367 = call i64 @rt_set_st(i64 %r2356,i64 %r2366)
  store i64 %r2367, ptr %t2368
  store i64 0, ptr %t2369
  %r2370 = load i64, ptr %t2369
  ret i64 %r2370
}
define i64 @rt_str_new() {
entry:
  %t2372 = alloca i64
  %r2371 = call i64 @rt_sv_handle()
  store i64 %r2371, ptr %t2372
  %r2373 = load i64, ptr %t2372
  ret i64 %r2373
}
define i64 @rt_str_copy(i64 %a81) {
entry:
  %t2374 = alloca i64
  %t2376 = alloca i64
  %t2379 = alloca i64
  %t2382 = alloca i64
  %t2384 = alloca i64
  %t2386 = alloca i64
  %t2388 = alloca i64
  %t2390 = alloca i64
  %t2391 = alloca i64
  %t2396 = alloca i64
  %t2404 = alloca i64
  %t2407 = alloca i64
  %t2409 = alloca i64
  %t2411 = alloca i64
  %t2414 = alloca i64
  %t2417 = alloca i64
  %t2419 = alloca i64
  %t2421 = alloca i64
  %t2424 = alloca i64
  %t2427 = alloca i64
  %t2430 = alloca i64
  %t2433 = alloca i64
  %t2435 = alloca i64
  %t2438 = alloca i64
  %t2441 = alloca i64
  %t2444 = alloca i64
  %t2450 = alloca i64
  %t2452 = alloca i64
  %t2455 = alloca i64
  %t2458 = alloca i64
  %t2399 = alloca i64
  %t2460 = alloca i64
  store i64 %a81, ptr %t2374
  %r2375 = load i64, ptr %t2374
  store i64 %r2375, ptr %t2376
  %r2377 = load i64, ptr %t2376
  %r2378 = call i64 @rt_sv_obj(i64 %r2377)
  store i64 %r2378, ptr %t2379
  %r2380 = load i64, ptr %t2379
  %r2381 = call i64 @rt_peek(i64 %r2380)
  store i64 %r2381, ptr %t2382
  %r2383 = load i64, ptr %t2382
  store i64 %r2383, ptr %t2384
  %r2385 = call i64 @rt_sv_handle()
  store i64 %r2385, ptr %t2386
  %r2387 = load i64, ptr %t2386
  store i64 %r2387, ptr %t2388
  %r2389 = load i64, ptr %t2384
  store i64 %r2389, ptr %t2390
  store i64 0, ptr %t2391
  %r2392 = load i64, ptr %t2390
  %r2393 = load i64, ptr %t2391
  %r2394 = icmp sgt i64 %r2392, %r2393
  %r2395 = zext i1 %r2394 to i64
  store i64 %r2395, ptr %t2396
  %r2397 = load i64, ptr %t2396
  %r2398 = icmp ne i64 %r2397, 0
  store i64 zeroinitializer, ptr %t2399
  br i1 %r2398, label %L2400, label %L2402
L2400:
  %r2403 = load i64, ptr %t2388
  store i64 %r2403, ptr %t2404
  %r2405 = load i64, ptr %t2404
  %r2406 = call i64 @rt_sv_obj(i64 %r2405)
  store i64 %r2406, ptr %t2407
  %r2408 = load i64, ptr %t2407
  store i64 %r2408, ptr %t2409
  %r2410 = load i64, ptr %t2409
  store i64 %r2410, ptr %t2411
  %r2412 = load i64, ptr %t2411
  %r2413 = load i64, ptr %t2384
  store i64 %r2413, ptr %t2414
  %r2415 = load i64, ptr %t2414
  %r2416 = call i64 @rt_s_reserve(i64 %r2412,i64 %r2415)
  store i64 %r2416, ptr %t2417
  %r2418 = load i64, ptr %t2409
  store i64 %r2418, ptr %t2419
  %r2420 = load i64, ptr %t2419
  store i64 2, ptr %t2421
  %r2422 = load i64, ptr %t2421
  %r2423 = call i64 @rt_at(i64 %r2420,i64 %r2422)
  store i64 %r2423, ptr %t2424
  %r2425 = load i64, ptr %t2424
  %r2426 = call i64 @rt_peek(i64 %r2425)
  store i64 %r2426, ptr %t2427
  %r2428 = load i64, ptr %t2427
  %r2429 = load i64, ptr %t2374
  store i64 %r2429, ptr %t2430
  %r2431 = load i64, ptr %t2430
  %r2432 = call i64 @rt_sv_obj(i64 %r2431)
  store i64 %r2432, ptr %t2433
  %r2434 = load i64, ptr %t2433
  store i64 2, ptr %t2435
  %r2436 = load i64, ptr %t2435
  %r2437 = call i64 @rt_at(i64 %r2434,i64 %r2436)
  store i64 %r2437, ptr %t2438
  %r2439 = load i64, ptr %t2438
  %r2440 = call i64 @rt_peek(i64 %r2439)
  store i64 %r2440, ptr %t2441
  %r2442 = load i64, ptr %t2441
  %r2443 = load i64, ptr %t2384
  store i64 %r2443, ptr %t2444
  %r2445 = load i64, ptr %t2444
  %r2446 = load i64, ptr %t2427
  %r2447 = load i64, ptr %t2441
  %r2448 = load i64, ptr %t2444
  %r2449 = call i64 @memcpy(i64 %r2446, i64 %r2447, i64 %r2448)
  store i64 %r2449, ptr %t2450
  %r2451 = load i64, ptr %t2409
  store i64 %r2451, ptr %t2452
  %r2453 = load i64, ptr %t2452
  %r2454 = load i64, ptr %t2384
  store i64 %r2454, ptr %t2455
  %r2456 = load i64, ptr %t2455
  %r2457 = call i64 @rt_poke(i64 %r2453,i64 %r2456)
  store i64 %r2457, ptr %t2458
  store i64 0, ptr %t2399
  br label %L2402
L2402:
  %r2459 = load i64, ptr %t2388
  store i64 %r2459, ptr %t2460
  %r2461 = load i64, ptr %t2460
  ret i64 %r2461
}
define i64 @rt_str_push_byte(i64 %a82,i64 %a83) {
entry:
  %t2462 = alloca i64
  %t2463 = alloca i64
  %t2465 = alloca i64
  %t2468 = alloca i64
  %t2470 = alloca i64
  %t2472 = alloca i64
  %t2475 = alloca i64
  %t2477 = alloca i64
  %t2479 = alloca i64
  %t2482 = alloca i64
  %t2483 = alloca i64
  %t2487 = alloca i64
  %t2490 = alloca i64
  %t2492 = alloca i64
  %t2494 = alloca i64
  %t2497 = alloca i64
  %t2500 = alloca i64
  %t2502 = alloca i64
  %t2506 = alloca i64
  %t2509 = alloca i64
  %t2512 = alloca i64
  %t2514 = alloca i64
  %t2517 = alloca i64
  %t2518 = alloca i64
  %t2522 = alloca i64
  %t2525 = alloca i64
  %t2526 = alloca i64
  store i64 %a82, ptr %t2462
  store i64 %a83, ptr %t2463
  %r2464 = load i64, ptr %t2462
  store i64 %r2464, ptr %t2465
  %r2466 = load i64, ptr %t2465
  %r2467 = call i64 @rt_sv_obj(i64 %r2466)
  store i64 %r2467, ptr %t2468
  %r2469 = load i64, ptr %t2468
  store i64 %r2469, ptr %t2470
  %r2471 = load i64, ptr %t2470
  store i64 %r2471, ptr %t2472
  %r2473 = load i64, ptr %t2472
  %r2474 = call i64 @rt_peek(i64 %r2473)
  store i64 %r2474, ptr %t2475
  %r2476 = load i64, ptr %t2475
  store i64 %r2476, ptr %t2477
  %r2478 = load i64, ptr %t2470
  store i64 %r2478, ptr %t2479
  %r2480 = load i64, ptr %t2479
  %r2481 = load i64, ptr %t2477
  store i64 %r2481, ptr %t2482
  store i64 1, ptr %t2483
  %r2484 = load i64, ptr %t2482
  %r2485 = load i64, ptr %t2483
  %r2486 = call i64 @rt_wadd(i64 %r2484, i64 %r2485, i64 7)
  store i64 %r2486, ptr %t2487
  %r2488 = load i64, ptr %t2487
  %r2489 = call i64 @rt_s_reserve(i64 %r2480,i64 %r2488)
  store i64 %r2489, ptr %t2490
  %r2491 = load i64, ptr %t2470
  store i64 %r2491, ptr %t2492
  %r2493 = load i64, ptr %t2492
  store i64 2, ptr %t2494
  %r2495 = load i64, ptr %t2494
  %r2496 = call i64 @rt_at(i64 %r2493,i64 %r2495)
  store i64 %r2496, ptr %t2497
  %r2498 = load i64, ptr %t2497
  %r2499 = call i64 @rt_peek(i64 %r2498)
  store i64 %r2499, ptr %t2500
  %r2501 = load i64, ptr %t2477
  store i64 %r2501, ptr %t2502
  %r2503 = load i64, ptr %t2500
  %r2504 = load i64, ptr %t2502
  %r2505 = call i64 @rt_wadd(i64 %r2503, i64 %r2504, i64 7)
  store i64 %r2505, ptr %t2506
  %r2507 = load i64, ptr %t2506
  %r2508 = load i64, ptr %t2463
  store i64 %r2508, ptr %t2509
  %r2510 = load i64, ptr %t2509
  %r2511 = call i64 @rt_poke8(i64 %r2507,i64 %r2510)
  store i64 %r2511, ptr %t2512
  %r2513 = load i64, ptr %t2470
  store i64 %r2513, ptr %t2514
  %r2515 = load i64, ptr %t2514
  %r2516 = load i64, ptr %t2477
  store i64 %r2516, ptr %t2517
  store i64 1, ptr %t2518
  %r2519 = load i64, ptr %t2517
  %r2520 = load i64, ptr %t2518
  %r2521 = call i64 @rt_wadd(i64 %r2519, i64 %r2520, i64 7)
  store i64 %r2521, ptr %t2522
  %r2523 = load i64, ptr %t2522
  %r2524 = call i64 @rt_poke(i64 %r2515,i64 %r2523)
  store i64 %r2524, ptr %t2525
  store i64 0, ptr %t2526
  %r2527 = load i64, ptr %t2526
  ret i64 %r2527
}
define i64 @rt_str_push_char(i64 %a84,i64 %a85) {
entry:
  %t2528 = alloca i64
  %t2529 = alloca i64
  %t2531 = alloca i64
  %t2532 = alloca i64
  %t2537 = alloca i64
  %t2545 = alloca i64
  %t2548 = alloca i64
  %t2551 = alloca i64
  %t2553 = alloca i64
  %t2554 = alloca i64
  %t2559 = alloca i64
  %t2567 = alloca i64
  %t2569 = alloca i64
  %t2571 = alloca i64
  %t2572 = alloca i64
  %t2576 = alloca i64
  %t2580 = alloca i64
  %t2583 = alloca i64
  %t2585 = alloca i64
  %t2587 = alloca i64
  %t2589 = alloca i64
  %t2590 = alloca i64
  %t2594 = alloca i64
  %t2598 = alloca i64
  %t2601 = alloca i64
  %t2603 = alloca i64
  %t2604 = alloca i64
  %t2609 = alloca i64
  %t2617 = alloca i64
  %t2619 = alloca i64
  %t2621 = alloca i64
  %t2622 = alloca i64
  %t2626 = alloca i64
  %t2630 = alloca i64
  %t2633 = alloca i64
  %t2635 = alloca i64
  %t2637 = alloca i64
  %t2639 = alloca i64
  %t2640 = alloca i64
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
  %t2678 = alloca i64
  %t2680 = alloca i64
  %t2681 = alloca i64
  %t2685 = alloca i64
  %t2689 = alloca i64
  %t2692 = alloca i64
  %t2694 = alloca i64
  %t2696 = alloca i64
  %t2698 = alloca i64
  %t2699 = alloca i64
  %t2703 = alloca i64
  %t2704 = alloca i64
  %t2708 = alloca i64
  %t2712 = alloca i64
  %t2715 = alloca i64
  %t2717 = alloca i64
  %t2719 = alloca i64
  %t2721 = alloca i64
  %t2722 = alloca i64
  %t2726 = alloca i64
  %t2727 = alloca i64
  %t2731 = alloca i64
  %t2735 = alloca i64
  %t2738 = alloca i64
  %t2740 = alloca i64
  %t2742 = alloca i64
  %t2744 = alloca i64
  %t2745 = alloca i64
  %t2749 = alloca i64
  %t2753 = alloca i64
  %t2756 = alloca i64
  %t2612 = alloca i64
  %t2562 = alloca i64
  %t2540 = alloca i64
  %t2759 = alloca i64
  store i64 %a84, ptr %t2528
  store i64 %a85, ptr %t2529
  %r2530 = load i64, ptr %t2529
  store i64 %r2530, ptr %t2531
  store i64 128, ptr %t2532
  %r2533 = load i64, ptr %t2531
  %r2534 = load i64, ptr %t2532
  %r2535 = icmp slt i64 %r2533, %r2534
  %r2536 = zext i1 %r2535 to i64
  store i64 %r2536, ptr %t2537
  %r2538 = load i64, ptr %t2537
  %r2539 = icmp ne i64 %r2538, 0
  store i64 zeroinitializer, ptr %t2540
  br i1 %r2539, label %L2541, label %L2542
L2541:
  %r2544 = load i64, ptr %t2528
  store i64 %r2544, ptr %t2545
  %r2546 = load i64, ptr %t2545
  %r2547 = load i64, ptr %t2529
  store i64 %r2547, ptr %t2548
  %r2549 = load i64, ptr %t2548
  %r2550 = call i64 @rt_str_push_byte(i64 %r2546,i64 %r2549)
  store i64 %r2550, ptr %t2551
  store i64 0, ptr %t2540
  br label %L2543
L2542:
  %r2552 = load i64, ptr %t2529
  store i64 %r2552, ptr %t2553
  store i64 2048, ptr %t2554
  %r2555 = load i64, ptr %t2553
  %r2556 = load i64, ptr %t2554
  %r2557 = icmp slt i64 %r2555, %r2556
  %r2558 = zext i1 %r2557 to i64
  store i64 %r2558, ptr %t2559
  %r2560 = load i64, ptr %t2559
  %r2561 = icmp ne i64 %r2560, 0
  store i64 zeroinitializer, ptr %t2562
  br i1 %r2561, label %L2563, label %L2564
L2563:
  %r2566 = load i64, ptr %t2528
  store i64 %r2566, ptr %t2567
  %r2568 = load i64, ptr %t2567
  store i64 192, ptr %t2569
  %r2570 = load i64, ptr %t2529
  store i64 %r2570, ptr %t2571
  store i64 64, ptr %t2572
  %r2573 = load i64, ptr %t2571
  %r2574 = load i64, ptr %t2572
  %r2575 = call i64 @rt_wquotient(i64 %r2573, i64 %r2574, i64 7)
  store i64 %r2575, ptr %t2576
  %r2577 = load i64, ptr %t2569
  %r2578 = load i64, ptr %t2576
  %r2579 = call i64 @rt_wadd(i64 %r2577, i64 %r2578, i64 7)
  store i64 %r2579, ptr %t2580
  %r2581 = load i64, ptr %t2580
  %r2582 = call i64 @rt_str_push_byte(i64 %r2568,i64 %r2581)
  store i64 %r2582, ptr %t2583
  %r2584 = load i64, ptr %t2528
  store i64 %r2584, ptr %t2585
  %r2586 = load i64, ptr %t2585
  store i64 128, ptr %t2587
  %r2588 = load i64, ptr %t2529
  store i64 %r2588, ptr %t2589
  store i64 64, ptr %t2590
  %r2591 = load i64, ptr %t2589
  %r2592 = load i64, ptr %t2590
  %r2593 = call i64 @rt_wremainder(i64 %r2591, i64 %r2592, i64 7)
  store i64 %r2593, ptr %t2594
  %r2595 = load i64, ptr %t2587
  %r2596 = load i64, ptr %t2594
  %r2597 = call i64 @rt_wadd(i64 %r2595, i64 %r2596, i64 7)
  store i64 %r2597, ptr %t2598
  %r2599 = load i64, ptr %t2598
  %r2600 = call i64 @rt_str_push_byte(i64 %r2586,i64 %r2599)
  store i64 %r2600, ptr %t2601
  store i64 0, ptr %t2562
  br label %L2565
L2564:
  %r2602 = load i64, ptr %t2529
  store i64 %r2602, ptr %t2603
  store i64 65536, ptr %t2604
  %r2605 = load i64, ptr %t2603
  %r2606 = load i64, ptr %t2604
  %r2607 = icmp slt i64 %r2605, %r2606
  %r2608 = zext i1 %r2607 to i64
  store i64 %r2608, ptr %t2609
  %r2610 = load i64, ptr %t2609
  %r2611 = icmp ne i64 %r2610, 0
  store i64 zeroinitializer, ptr %t2612
  br i1 %r2611, label %L2613, label %L2614
L2613:
  %r2616 = load i64, ptr %t2528
  store i64 %r2616, ptr %t2617
  %r2618 = load i64, ptr %t2617
  store i64 224, ptr %t2619
  %r2620 = load i64, ptr %t2529
  store i64 %r2620, ptr %t2621
  store i64 4096, ptr %t2622
  %r2623 = load i64, ptr %t2621
  %r2624 = load i64, ptr %t2622
  %r2625 = call i64 @rt_wquotient(i64 %r2623, i64 %r2624, i64 7)
  store i64 %r2625, ptr %t2626
  %r2627 = load i64, ptr %t2619
  %r2628 = load i64, ptr %t2626
  %r2629 = call i64 @rt_wadd(i64 %r2627, i64 %r2628, i64 7)
  store i64 %r2629, ptr %t2630
  %r2631 = load i64, ptr %t2630
  %r2632 = call i64 @rt_str_push_byte(i64 %r2618,i64 %r2631)
  store i64 %r2632, ptr %t2633
  %r2634 = load i64, ptr %t2528
  store i64 %r2634, ptr %t2635
  %r2636 = load i64, ptr %t2635
  store i64 128, ptr %t2637
  %r2638 = load i64, ptr %t2529
  store i64 %r2638, ptr %t2639
  store i64 64, ptr %t2640
  %r2641 = load i64, ptr %t2639
  %r2642 = load i64, ptr %t2640
  %r2643 = call i64 @rt_wquotient(i64 %r2641, i64 %r2642, i64 7)
  store i64 %r2643, ptr %t2644
  store i64 64, ptr %t2645
  %r2646 = load i64, ptr %t2644
  %r2647 = load i64, ptr %t2645
  %r2648 = call i64 @rt_wremainder(i64 %r2646, i64 %r2647, i64 7)
  store i64 %r2648, ptr %t2649
  %r2650 = load i64, ptr %t2637
  %r2651 = load i64, ptr %t2649
  %r2652 = call i64 @rt_wadd(i64 %r2650, i64 %r2651, i64 7)
  store i64 %r2652, ptr %t2653
  %r2654 = load i64, ptr %t2653
  %r2655 = call i64 @rt_str_push_byte(i64 %r2636,i64 %r2654)
  store i64 %r2655, ptr %t2656
  %r2657 = load i64, ptr %t2528
  store i64 %r2657, ptr %t2658
  %r2659 = load i64, ptr %t2658
  store i64 128, ptr %t2660
  %r2661 = load i64, ptr %t2529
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
  store i64 0, ptr %t2612
  br label %L2615
L2614:
  %r2675 = load i64, ptr %t2528
  store i64 %r2675, ptr %t2676
  %r2677 = load i64, ptr %t2676
  store i64 240, ptr %t2678
  %r2679 = load i64, ptr %t2529
  store i64 %r2679, ptr %t2680
  store i64 262144, ptr %t2681
  %r2682 = load i64, ptr %t2680
  %r2683 = load i64, ptr %t2681
  %r2684 = call i64 @rt_wquotient(i64 %r2682, i64 %r2683, i64 7)
  store i64 %r2684, ptr %t2685
  %r2686 = load i64, ptr %t2678
  %r2687 = load i64, ptr %t2685
  %r2688 = call i64 @rt_wadd(i64 %r2686, i64 %r2687, i64 7)
  store i64 %r2688, ptr %t2689
  %r2690 = load i64, ptr %t2689
  %r2691 = call i64 @rt_str_push_byte(i64 %r2677,i64 %r2690)
  store i64 %r2691, ptr %t2692
  %r2693 = load i64, ptr %t2528
  store i64 %r2693, ptr %t2694
  %r2695 = load i64, ptr %t2694
  store i64 128, ptr %t2696
  %r2697 = load i64, ptr %t2529
  store i64 %r2697, ptr %t2698
  store i64 4096, ptr %t2699
  %r2700 = load i64, ptr %t2698
  %r2701 = load i64, ptr %t2699
  %r2702 = call i64 @rt_wquotient(i64 %r2700, i64 %r2701, i64 7)
  store i64 %r2702, ptr %t2703
  store i64 64, ptr %t2704
  %r2705 = load i64, ptr %t2703
  %r2706 = load i64, ptr %t2704
  %r2707 = call i64 @rt_wremainder(i64 %r2705, i64 %r2706, i64 7)
  store i64 %r2707, ptr %t2708
  %r2709 = load i64, ptr %t2696
  %r2710 = load i64, ptr %t2708
  %r2711 = call i64 @rt_wadd(i64 %r2709, i64 %r2710, i64 7)
  store i64 %r2711, ptr %t2712
  %r2713 = load i64, ptr %t2712
  %r2714 = call i64 @rt_str_push_byte(i64 %r2695,i64 %r2713)
  store i64 %r2714, ptr %t2715
  %r2716 = load i64, ptr %t2528
  store i64 %r2716, ptr %t2717
  %r2718 = load i64, ptr %t2717
  store i64 128, ptr %t2719
  %r2720 = load i64, ptr %t2529
  store i64 %r2720, ptr %t2721
  store i64 64, ptr %t2722
  %r2723 = load i64, ptr %t2721
  %r2724 = load i64, ptr %t2722
  %r2725 = call i64 @rt_wquotient(i64 %r2723, i64 %r2724, i64 7)
  store i64 %r2725, ptr %t2726
  store i64 64, ptr %t2727
  %r2728 = load i64, ptr %t2726
  %r2729 = load i64, ptr %t2727
  %r2730 = call i64 @rt_wremainder(i64 %r2728, i64 %r2729, i64 7)
  store i64 %r2730, ptr %t2731
  %r2732 = load i64, ptr %t2719
  %r2733 = load i64, ptr %t2731
  %r2734 = call i64 @rt_wadd(i64 %r2732, i64 %r2733, i64 7)
  store i64 %r2734, ptr %t2735
  %r2736 = load i64, ptr %t2735
  %r2737 = call i64 @rt_str_push_byte(i64 %r2718,i64 %r2736)
  store i64 %r2737, ptr %t2738
  %r2739 = load i64, ptr %t2528
  store i64 %r2739, ptr %t2740
  %r2741 = load i64, ptr %t2740
  store i64 128, ptr %t2742
  %r2743 = load i64, ptr %t2529
  store i64 %r2743, ptr %t2744
  store i64 64, ptr %t2745
  %r2746 = load i64, ptr %t2744
  %r2747 = load i64, ptr %t2745
  %r2748 = call i64 @rt_wremainder(i64 %r2746, i64 %r2747, i64 7)
  store i64 %r2748, ptr %t2749
  %r2750 = load i64, ptr %t2742
  %r2751 = load i64, ptr %t2749
  %r2752 = call i64 @rt_wadd(i64 %r2750, i64 %r2751, i64 7)
  store i64 %r2752, ptr %t2753
  %r2754 = load i64, ptr %t2753
  %r2755 = call i64 @rt_str_push_byte(i64 %r2741,i64 %r2754)
  store i64 %r2755, ptr %t2756
  store i64 0, ptr %t2612
  br label %L2615
L2615:
  %r2757 = load i64, ptr %t2612
  store i64 %r2757, ptr %t2562
  br label %L2565
L2565:
  %r2758 = load i64, ptr %t2562
  store i64 %r2758, ptr %t2540
  br label %L2543
L2543:
  store i64 0, ptr %t2759
  %r2760 = load i64, ptr %t2759
  ret i64 %r2760
}
define i64 @rt_str_len(i64 %a86) {
entry:
  %t2761 = alloca i64
  %t2763 = alloca i64
  %t2766 = alloca i64
  %t2769 = alloca i64
  store i64 %a86, ptr %t2761
  %r2762 = load i64, ptr %t2761
  store i64 %r2762, ptr %t2763
  %r2764 = load i64, ptr %t2763
  %r2765 = call i64 @rt_sv_obj(i64 %r2764)
  store i64 %r2765, ptr %t2766
  %r2767 = load i64, ptr %t2766
  %r2768 = call i64 @rt_peek(i64 %r2767)
  store i64 %r2768, ptr %t2769
  %r2770 = load i64, ptr %t2769
  ret i64 %r2770
}
define i64 @rt_str_cstr(i64 %a87) {
entry:
  %t2771 = alloca i64
  %t2773 = alloca i64
  %t2776 = alloca i64
  %t2778 = alloca i64
  %t2780 = alloca i64
  %t2783 = alloca i64
  %t2786 = alloca i64
  %t2787 = alloca i64
  %t2791 = alloca i64
  %t2794 = alloca i64
  %t2796 = alloca i64
  %t2798 = alloca i64
  %t2801 = alloca i64
  %t2804 = alloca i64
  %t2806 = alloca i64
  %t2809 = alloca i64
  %t2813 = alloca i64
  %t2815 = alloca i64
  %t2818 = alloca i64
  %t2820 = alloca i64
  %t2822 = alloca i64
  %t2825 = alloca i64
  %t2828 = alloca i64
  store i64 %a87, ptr %t2771
  %r2772 = load i64, ptr %t2771
  store i64 %r2772, ptr %t2773
  %r2774 = load i64, ptr %t2773
  %r2775 = call i64 @rt_sv_obj(i64 %r2774)
  store i64 %r2775, ptr %t2776
  %r2777 = load i64, ptr %t2776
  store i64 %r2777, ptr %t2778
  %r2779 = load i64, ptr %t2778
  store i64 %r2779, ptr %t2780
  %r2781 = load i64, ptr %t2780
  %r2782 = load i64, ptr %t2778
  store i64 %r2782, ptr %t2783
  %r2784 = load i64, ptr %t2783
  %r2785 = call i64 @rt_peek(i64 %r2784)
  store i64 %r2785, ptr %t2786
  store i64 1, ptr %t2787
  %r2788 = load i64, ptr %t2786
  %r2789 = load i64, ptr %t2787
  %r2790 = call i64 @rt_wadd(i64 %r2788, i64 %r2789, i64 7)
  store i64 %r2790, ptr %t2791
  %r2792 = load i64, ptr %t2791
  %r2793 = call i64 @rt_s_reserve(i64 %r2781,i64 %r2792)
  store i64 %r2793, ptr %t2794
  %r2795 = load i64, ptr %t2778
  store i64 %r2795, ptr %t2796
  %r2797 = load i64, ptr %t2796
  store i64 2, ptr %t2798
  %r2799 = load i64, ptr %t2798
  %r2800 = call i64 @rt_at(i64 %r2797,i64 %r2799)
  store i64 %r2800, ptr %t2801
  %r2802 = load i64, ptr %t2801
  %r2803 = call i64 @rt_peek(i64 %r2802)
  store i64 %r2803, ptr %t2804
  %r2805 = load i64, ptr %t2778
  store i64 %r2805, ptr %t2806
  %r2807 = load i64, ptr %t2806
  %r2808 = call i64 @rt_peek(i64 %r2807)
  store i64 %r2808, ptr %t2809
  %r2810 = load i64, ptr %t2804
  %r2811 = load i64, ptr %t2809
  %r2812 = call i64 @rt_wadd(i64 %r2810, i64 %r2811, i64 7)
  store i64 %r2812, ptr %t2813
  %r2814 = load i64, ptr %t2813
  store i64 0, ptr %t2815
  %r2816 = load i64, ptr %t2815
  %r2817 = call i64 @rt_poke8(i64 %r2814,i64 %r2816)
  store i64 %r2817, ptr %t2818
  %r2819 = load i64, ptr %t2778
  store i64 %r2819, ptr %t2820
  %r2821 = load i64, ptr %t2820
  store i64 2, ptr %t2822
  %r2823 = load i64, ptr %t2822
  %r2824 = call i64 @rt_at(i64 %r2821,i64 %r2823)
  store i64 %r2824, ptr %t2825
  %r2826 = load i64, ptr %t2825
  %r2827 = call i64 @rt_peek(i64 %r2826)
  store i64 %r2827, ptr %t2828
  %r2829 = load i64, ptr %t2828
  ret i64 %r2829
}
define i64 @rt_s_append(i64 %a88,i64 %a89,i64 %a90) {
entry:
  %t2830 = alloca i64
  %t2831 = alloca i64
  %t2832 = alloca i64
  %t2834 = alloca i64
  %t2837 = alloca i64
  %t2839 = alloca i64
  %t2841 = alloca i64
  %t2844 = alloca i64
  %t2846 = alloca i64
  %t2848 = alloca i64
  %t2849 = alloca i64
  %t2854 = alloca i64
  %t2862 = alloca i64
  %t2865 = alloca i64
  %t2867 = alloca i64
  %t2871 = alloca i64
  %t2874 = alloca i64
  %t2876 = alloca i64
  %t2878 = alloca i64
  %t2881 = alloca i64
  %t2884 = alloca i64
  %t2886 = alloca i64
  %t2890 = alloca i64
  %t2893 = alloca i64
  %t2896 = alloca i64
  %t2902 = alloca i64
  %t2857 = alloca i64
  %t2904 = alloca i64
  %t2907 = alloca i64
  %t2909 = alloca i64
  %t2913 = alloca i64
  %t2916 = alloca i64
  store i64 %a88, ptr %t2830
  store i64 %a89, ptr %t2831
  store i64 %a90, ptr %t2832
  %r2833 = load i64, ptr %t2830
  store i64 %r2833, ptr %t2834
  %r2835 = load i64, ptr %t2834
  %r2836 = call i64 @rt_sv_obj(i64 %r2835)
  store i64 %r2836, ptr %t2837
  %r2838 = load i64, ptr %t2837
  store i64 %r2838, ptr %t2839
  %r2840 = load i64, ptr %t2839
  store i64 %r2840, ptr %t2841
  %r2842 = load i64, ptr %t2841
  %r2843 = call i64 @rt_peek(i64 %r2842)
  store i64 %r2843, ptr %t2844
  %r2845 = load i64, ptr %t2844
  store i64 %r2845, ptr %t2846
  %r2847 = load i64, ptr %t2832
  store i64 %r2847, ptr %t2848
  store i64 0, ptr %t2849
  %r2850 = load i64, ptr %t2848
  %r2851 = load i64, ptr %t2849
  %r2852 = icmp sgt i64 %r2850, %r2851
  %r2853 = zext i1 %r2852 to i64
  store i64 %r2853, ptr %t2854
  %r2855 = load i64, ptr %t2854
  %r2856 = icmp ne i64 %r2855, 0
  store i64 zeroinitializer, ptr %t2857
  br i1 %r2856, label %L2858, label %L2860
L2858:
  %r2861 = load i64, ptr %t2839
  store i64 %r2861, ptr %t2862
  %r2863 = load i64, ptr %t2862
  %r2864 = load i64, ptr %t2846
  store i64 %r2864, ptr %t2865
  %r2866 = load i64, ptr %t2832
  store i64 %r2866, ptr %t2867
  %r2868 = load i64, ptr %t2865
  %r2869 = load i64, ptr %t2867
  %r2870 = call i64 @rt_wadd(i64 %r2868, i64 %r2869, i64 7)
  store i64 %r2870, ptr %t2871
  %r2872 = load i64, ptr %t2871
  %r2873 = call i64 @rt_s_reserve(i64 %r2863,i64 %r2872)
  store i64 %r2873, ptr %t2874
  %r2875 = load i64, ptr %t2839
  store i64 %r2875, ptr %t2876
  %r2877 = load i64, ptr %t2876
  store i64 2, ptr %t2878
  %r2879 = load i64, ptr %t2878
  %r2880 = call i64 @rt_at(i64 %r2877,i64 %r2879)
  store i64 %r2880, ptr %t2881
  %r2882 = load i64, ptr %t2881
  %r2883 = call i64 @rt_peek(i64 %r2882)
  store i64 %r2883, ptr %t2884
  %r2885 = load i64, ptr %t2846
  store i64 %r2885, ptr %t2886
  %r2887 = load i64, ptr %t2884
  %r2888 = load i64, ptr %t2886
  %r2889 = call i64 @rt_wadd(i64 %r2887, i64 %r2888, i64 7)
  store i64 %r2889, ptr %t2890
  %r2891 = load i64, ptr %t2890
  %r2892 = load i64, ptr %t2831
  store i64 %r2892, ptr %t2893
  %r2894 = load i64, ptr %t2893
  %r2895 = load i64, ptr %t2832
  store i64 %r2895, ptr %t2896
  %r2897 = load i64, ptr %t2896
  %r2898 = load i64, ptr %t2890
  %r2899 = load i64, ptr %t2893
  %r2900 = load i64, ptr %t2896
  %r2901 = call i64 @memcpy(i64 %r2898, i64 %r2899, i64 %r2900)
  store i64 %r2901, ptr %t2902
  store i64 0, ptr %t2857
  br label %L2860
L2860:
  %r2903 = load i64, ptr %t2839
  store i64 %r2903, ptr %t2904
  %r2905 = load i64, ptr %t2904
  %r2906 = load i64, ptr %t2846
  store i64 %r2906, ptr %t2907
  %r2908 = load i64, ptr %t2832
  store i64 %r2908, ptr %t2909
  %r2910 = load i64, ptr %t2907
  %r2911 = load i64, ptr %t2909
  %r2912 = call i64 @rt_wadd(i64 %r2910, i64 %r2911, i64 7)
  store i64 %r2912, ptr %t2913
  %r2914 = load i64, ptr %t2913
  %r2915 = call i64 @rt_poke(i64 %r2905,i64 %r2914)
  store i64 %r2915, ptr %t2916
  ret i64 0
}
define i64 @rt_str_push_handle(i64 %a91,i64 %a92) {
entry:
  %t2917 = alloca i64
  %t2918 = alloca i64
  %t2920 = alloca i64
  %t2923 = alloca i64
  %t2926 = alloca i64
  %t2928 = alloca i64
  %t2930 = alloca i64
  %t2933 = alloca i64
  %t2935 = alloca i64
  %t2937 = alloca i64
  %t2940 = alloca i64
  %t2942 = alloca i64
  %t2944 = alloca i64
  %t2945 = alloca i64
  %t2950 = alloca i64
  %t2958 = alloca i64
  %t2961 = alloca i64
  %t2963 = alloca i64
  %t2967 = alloca i64
  %t2970 = alloca i64
  %t2972 = alloca i64
  %t2974 = alloca i64
  %t2977 = alloca i64
  %t2980 = alloca i64
  %t2982 = alloca i64
  %t2986 = alloca i64
  %t2989 = alloca i64
  %t2992 = alloca i64
  %t2994 = alloca i64
  %t2997 = alloca i64
  %t3000 = alloca i64
  %t3003 = alloca i64
  %t3009 = alloca i64
  %t2953 = alloca i64
  %t3011 = alloca i64
  %t3014 = alloca i64
  %t3016 = alloca i64
  %t3020 = alloca i64
  %t3023 = alloca i64
  %t3024 = alloca i64
  store i64 %a91, ptr %t2917
  store i64 %a92, ptr %t2918
  %r2919 = load i64, ptr %t2918
  store i64 %r2919, ptr %t2920
  %r2921 = load i64, ptr %t2920
  %r2922 = call i64 @rt_sv_obj(i64 %r2921)
  store i64 %r2922, ptr %t2923
  %r2924 = load i64, ptr %t2923
  %r2925 = call i64 @rt_peek(i64 %r2924)
  store i64 %r2925, ptr %t2926
  %r2927 = load i64, ptr %t2926
  store i64 %r2927, ptr %t2928
  %r2929 = load i64, ptr %t2917
  store i64 %r2929, ptr %t2930
  %r2931 = load i64, ptr %t2930
  %r2932 = call i64 @rt_sv_obj(i64 %r2931)
  store i64 %r2932, ptr %t2933
  %r2934 = load i64, ptr %t2933
  store i64 %r2934, ptr %t2935
  %r2936 = load i64, ptr %t2935
  store i64 %r2936, ptr %t2937
  %r2938 = load i64, ptr %t2937
  %r2939 = call i64 @rt_peek(i64 %r2938)
  store i64 %r2939, ptr %t2940
  %r2941 = load i64, ptr %t2940
  store i64 %r2941, ptr %t2942
  %r2943 = load i64, ptr %t2928
  store i64 %r2943, ptr %t2944
  store i64 0, ptr %t2945
  %r2946 = load i64, ptr %t2944
  %r2947 = load i64, ptr %t2945
  %r2948 = icmp sgt i64 %r2946, %r2947
  %r2949 = zext i1 %r2948 to i64
  store i64 %r2949, ptr %t2950
  %r2951 = load i64, ptr %t2950
  %r2952 = icmp ne i64 %r2951, 0
  store i64 zeroinitializer, ptr %t2953
  br i1 %r2952, label %L2954, label %L2956
L2954:
  %r2957 = load i64, ptr %t2935
  store i64 %r2957, ptr %t2958
  %r2959 = load i64, ptr %t2958
  %r2960 = load i64, ptr %t2942
  store i64 %r2960, ptr %t2961
  %r2962 = load i64, ptr %t2928
  store i64 %r2962, ptr %t2963
  %r2964 = load i64, ptr %t2961
  %r2965 = load i64, ptr %t2963
  %r2966 = call i64 @rt_wadd(i64 %r2964, i64 %r2965, i64 7)
  store i64 %r2966, ptr %t2967
  %r2968 = load i64, ptr %t2967
  %r2969 = call i64 @rt_s_reserve(i64 %r2959,i64 %r2968)
  store i64 %r2969, ptr %t2970
  %r2971 = load i64, ptr %t2935
  store i64 %r2971, ptr %t2972
  %r2973 = load i64, ptr %t2972
  store i64 2, ptr %t2974
  %r2975 = load i64, ptr %t2974
  %r2976 = call i64 @rt_at(i64 %r2973,i64 %r2975)
  store i64 %r2976, ptr %t2977
  %r2978 = load i64, ptr %t2977
  %r2979 = call i64 @rt_peek(i64 %r2978)
  store i64 %r2979, ptr %t2980
  %r2981 = load i64, ptr %t2942
  store i64 %r2981, ptr %t2982
  %r2983 = load i64, ptr %t2980
  %r2984 = load i64, ptr %t2982
  %r2985 = call i64 @rt_wadd(i64 %r2983, i64 %r2984, i64 7)
  store i64 %r2985, ptr %t2986
  %r2987 = load i64, ptr %t2986
  %r2988 = load i64, ptr %t2918
  store i64 %r2988, ptr %t2989
  %r2990 = load i64, ptr %t2989
  %r2991 = call i64 @rt_sv_obj(i64 %r2990)
  store i64 %r2991, ptr %t2992
  %r2993 = load i64, ptr %t2992
  store i64 2, ptr %t2994
  %r2995 = load i64, ptr %t2994
  %r2996 = call i64 @rt_at(i64 %r2993,i64 %r2995)
  store i64 %r2996, ptr %t2997
  %r2998 = load i64, ptr %t2997
  %r2999 = call i64 @rt_peek(i64 %r2998)
  store i64 %r2999, ptr %t3000
  %r3001 = load i64, ptr %t3000
  %r3002 = load i64, ptr %t2928
  store i64 %r3002, ptr %t3003
  %r3004 = load i64, ptr %t3003
  %r3005 = load i64, ptr %t2986
  %r3006 = load i64, ptr %t3000
  %r3007 = load i64, ptr %t3003
  %r3008 = call i64 @memcpy(i64 %r3005, i64 %r3006, i64 %r3007)
  store i64 %r3008, ptr %t3009
  store i64 0, ptr %t2953
  br label %L2956
L2956:
  %r3010 = load i64, ptr %t2935
  store i64 %r3010, ptr %t3011
  %r3012 = load i64, ptr %t3011
  %r3013 = load i64, ptr %t2942
  store i64 %r3013, ptr %t3014
  %r3015 = load i64, ptr %t2928
  store i64 %r3015, ptr %t3016
  %r3017 = load i64, ptr %t3014
  %r3018 = load i64, ptr %t3016
  %r3019 = call i64 @rt_wadd(i64 %r3017, i64 %r3018, i64 7)
  store i64 %r3019, ptr %t3020
  %r3021 = load i64, ptr %t3020
  %r3022 = call i64 @rt_poke(i64 %r3012,i64 %r3021)
  store i64 %r3022, ptr %t3023
  store i64 0, ptr %t3024
  %r3025 = load i64, ptr %t3024
  ret i64 %r3025
}
define i64 @rt_str_push_cstr(i64 %a93,i64 %a94) {
entry:
  %t3026 = alloca i64
  %t3027 = alloca i64
  %t3028 = alloca i64
  %t3030 = alloca i64
  %t3035 = alloca i64
  %t3037 = alloca i64
  %t3041 = alloca i64
  %t3044 = alloca i64
  %t3045 = alloca i64
  %t3050 = alloca i64
  %t3053 = alloca i64
  %t3057 = alloca i64
  %t3060 = alloca i64
  %t3063 = alloca i64
  %t3066 = alloca i64
  %t3069 = alloca i64
  %t3070 = alloca i64
  store i64 %a93, ptr %t3026
  store i64 %a94, ptr %t3027
  store i64 0, ptr %t3028
  %r3029 = load i64, ptr %t3028
  store i64 %r3029, ptr %t3030
  br label %L3031
L3031:
  %r3034 = load i64, ptr %t3027
  store i64 %r3034, ptr %t3035
  %r3036 = load i64, ptr %t3030
  store i64 %r3036, ptr %t3037
  %r3038 = load i64, ptr %t3035
  %r3039 = load i64, ptr %t3037
  %r3040 = call i64 @rt_wadd(i64 %r3038, i64 %r3039, i64 7)
  store i64 %r3040, ptr %t3041
  %r3042 = load i64, ptr %t3041
  %r3043 = call i64 @rt_peek8(i64 %r3042)
  store i64 %r3043, ptr %t3044
  store i64 0, ptr %t3045
  %r3046 = load i64, ptr %t3044
  %r3047 = load i64, ptr %t3045
  %r3048 = icmp ne i64 %r3046, %r3047
  %r3049 = zext i1 %r3048 to i64
  store i64 %r3049, ptr %t3050
  %r3051 = load i64, ptr %t3050
  %r3052 = icmp ne i64 %r3051, 0
  br i1 %r3052, label %L3032, label %L3033
L3032:
  store i64 1, ptr %t3053
  %r3054 = load i64, ptr %t3030
  %r3055 = load i64, ptr %t3053
  %r3056 = call i64 @rt_wadd(i64 %r3054, i64 %r3055, i64 7)
  store i64 %r3056, ptr %t3057
  %r3058 = load i64, ptr %t3057
  store i64 %r3058, ptr %t3030
  br label %L3031
L3033:
  %r3059 = load i64, ptr %t3026
  store i64 %r3059, ptr %t3060
  %r3061 = load i64, ptr %t3060
  %r3062 = load i64, ptr %t3027
  store i64 %r3062, ptr %t3063
  %r3064 = load i64, ptr %t3063
  %r3065 = load i64, ptr %t3030
  store i64 %r3065, ptr %t3066
  %r3067 = load i64, ptr %t3066
  %r3068 = call i64 @rt_s_append(i64 %r3061,i64 %r3064,i64 %r3067)
  store i64 %r3068, ptr %t3069
  store i64 0, ptr %t3070
  %r3071 = load i64, ptr %t3070
  ret i64 %r3071
}
define i64 @rt_push_digits(i64 %a95,i64 %a96) {
entry:
  %t3072 = alloca i64
  %t3073 = alloca i64
  %t3075 = alloca i64
  %t3076 = alloca i64
  %t3081 = alloca i64
  %t3089 = alloca i64
  %t3092 = alloca i64
  %t3093 = alloca i64
  %t3097 = alloca i64
  %t3100 = alloca i64
  %t3084 = alloca i64
  %t3102 = alloca i64
  %t3104 = alloca i64
  %t3106 = alloca i64
  %t3107 = alloca i64
  %t3111 = alloca i64
  %t3115 = alloca i64
  %t3118 = alloca i64
  store i64 %a95, ptr %t3072
  store i64 %a96, ptr %t3073
  %r3074 = load i64, ptr %t3073
  store i64 %r3074, ptr %t3075
  store i64 10, ptr %t3076
  %r3077 = load i64, ptr %t3075
  %r3078 = load i64, ptr %t3076
  %r3079 = icmp sge i64 %r3077, %r3078
  %r3080 = zext i1 %r3079 to i64
  store i64 %r3080, ptr %t3081
  %r3082 = load i64, ptr %t3081
  %r3083 = icmp ne i64 %r3082, 0
  store i64 zeroinitializer, ptr %t3084
  br i1 %r3083, label %L3085, label %L3087
L3085:
  %r3088 = load i64, ptr %t3072
  store i64 %r3088, ptr %t3089
  %r3090 = load i64, ptr %t3089
  %r3091 = load i64, ptr %t3073
  store i64 %r3091, ptr %t3092
  store i64 10, ptr %t3093
  %r3094 = load i64, ptr %t3092
  %r3095 = load i64, ptr %t3093
  %r3096 = call i64 @rt_wquotient(i64 %r3094, i64 %r3095, i64 7)
  store i64 %r3096, ptr %t3097
  %r3098 = load i64, ptr %t3097
  %r3099 = call i64 @rt_push_digits(i64 %r3090,i64 %r3098)
  store i64 %r3099, ptr %t3100
  store i64 0, ptr %t3084
  br label %L3087
L3087:
  %r3101 = load i64, ptr %t3072
  store i64 %r3101, ptr %t3102
  %r3103 = load i64, ptr %t3102
  store i64 48, ptr %t3104
  %r3105 = load i64, ptr %t3073
  store i64 %r3105, ptr %t3106
  store i64 10, ptr %t3107
  %r3108 = load i64, ptr %t3106
  %r3109 = load i64, ptr %t3107
  %r3110 = call i64 @rt_wremainder(i64 %r3108, i64 %r3109, i64 7)
  store i64 %r3110, ptr %t3111
  %r3112 = load i64, ptr %t3104
  %r3113 = load i64, ptr %t3111
  %r3114 = call i64 @rt_wadd(i64 %r3112, i64 %r3113, i64 7)
  store i64 %r3114, ptr %t3115
  %r3116 = load i64, ptr %t3115
  %r3117 = call i64 @rt_str_push_byte(i64 %r3103,i64 %r3116)
  store i64 %r3117, ptr %t3118
  ret i64 0
}
define i64 @rt_push_digits_neg(i64 %a97,i64 %a98) {
entry:
  %t3119 = alloca i64
  %t3120 = alloca i64
  %t3122 = alloca i64
  %t3123 = alloca i64
  %t3128 = alloca i64
  %t3136 = alloca i64
  %t3139 = alloca i64
  %t3140 = alloca i64
  %t3144 = alloca i64
  %t3147 = alloca i64
  %t3131 = alloca i64
  %t3149 = alloca i64
  %t3151 = alloca i64
  %t3153 = alloca i64
  %t3154 = alloca i64
  %t3158 = alloca i64
  %t3162 = alloca i64
  %t3165 = alloca i64
  store i64 %a97, ptr %t3119
  store i64 %a98, ptr %t3120
  %r3121 = load i64, ptr %t3120
  store i64 %r3121, ptr %t3122
  store i64 -10, ptr %t3123
  %r3124 = load i64, ptr %t3122
  %r3125 = load i64, ptr %t3123
  %r3126 = icmp sle i64 %r3124, %r3125
  %r3127 = zext i1 %r3126 to i64
  store i64 %r3127, ptr %t3128
  %r3129 = load i64, ptr %t3128
  %r3130 = icmp ne i64 %r3129, 0
  store i64 zeroinitializer, ptr %t3131
  br i1 %r3130, label %L3132, label %L3134
L3132:
  %r3135 = load i64, ptr %t3119
  store i64 %r3135, ptr %t3136
  %r3137 = load i64, ptr %t3136
  %r3138 = load i64, ptr %t3120
  store i64 %r3138, ptr %t3139
  store i64 10, ptr %t3140
  %r3141 = load i64, ptr %t3139
  %r3142 = load i64, ptr %t3140
  %r3143 = call i64 @rt_wquotient(i64 %r3141, i64 %r3142, i64 7)
  store i64 %r3143, ptr %t3144
  %r3145 = load i64, ptr %t3144
  %r3146 = call i64 @rt_push_digits_neg(i64 %r3137,i64 %r3145)
  store i64 %r3146, ptr %t3147
  store i64 0, ptr %t3131
  br label %L3134
L3134:
  %r3148 = load i64, ptr %t3119
  store i64 %r3148, ptr %t3149
  %r3150 = load i64, ptr %t3149
  store i64 48, ptr %t3151
  %r3152 = load i64, ptr %t3120
  store i64 %r3152, ptr %t3153
  store i64 10, ptr %t3154
  %r3155 = load i64, ptr %t3153
  %r3156 = load i64, ptr %t3154
  %r3157 = call i64 @rt_wremainder(i64 %r3155, i64 %r3156, i64 7)
  store i64 %r3157, ptr %t3158
  %r3159 = load i64, ptr %t3151
  %r3160 = load i64, ptr %t3158
  %r3161 = call i64 @rt_wsub(i64 %r3159, i64 %r3160, i64 7)
  store i64 %r3161, ptr %t3162
  %r3163 = load i64, ptr %t3162
  %r3164 = call i64 @rt_str_push_byte(i64 %r3150,i64 %r3163)
  store i64 %r3164, ptr %t3165
  ret i64 0
}
define i64 @rt_push_digits_unsigned(i64 %a99,i64 %a100) {
entry:
  %t3166 = alloca i64
  %t3167 = alloca i64
  %t3169 = alloca i64
  %t3170 = alloca i64
  %t3175 = alloca i64
  %t3183 = alloca i64
  %t3186 = alloca i64
  %t3189 = alloca i64
  %t3178 = alloca i64
  %t3192 = alloca i64
  %t3196 = alloca i64
  %t3198 = alloca i64
  %t3200 = alloca i64
  %t3204 = alloca i64
  %t3206 = alloca i64
  %t3208 = alloca i64
  %t3211 = alloca i64
  %t3214 = alloca i64
  %t3216 = alloca i64
  %t3218 = alloca i64
  %t3220 = alloca i64
  %t3224 = alloca i64
  %t3227 = alloca i64
  store i64 %a99, ptr %t3166
  store i64 %a100, ptr %t3167
  %r3168 = load i64, ptr %t3167
  store i64 %r3168, ptr %t3169
  store i64 0, ptr %t3170
  %r3171 = load i64, ptr %t3169
  %r3172 = load i64, ptr %t3170
  %r3173 = icmp sge i64 %r3171, %r3172
  %r3174 = zext i1 %r3173 to i64
  store i64 %r3174, ptr %t3175
  %r3176 = load i64, ptr %t3175
  %r3177 = icmp ne i64 %r3176, 0
  store i64 zeroinitializer, ptr %t3178
  br i1 %r3177, label %L3179, label %L3181
L3179:
  %r3182 = load i64, ptr %t3166
  store i64 %r3182, ptr %t3183
  %r3184 = load i64, ptr %t3183
  %r3185 = load i64, ptr %t3167
  store i64 %r3185, ptr %t3186
  %r3187 = load i64, ptr %t3186
  %r3188 = call i64 @rt_push_digits(i64 %r3184,i64 %r3187)
  store i64 %r3188, ptr %t3189
  ret i64 0
L3190:
  store i64 0, ptr %t3178
  br label %L3181
L3181:
  %r3191 = load i64, ptr %t3167
  store i64 %r3191, ptr %t3192
  %r3193 = load i64, ptr %t3192
  %r3194 = load i64, ptr %t3192
  %r3195 = call i64 @tr_udiv10(i64 %r3194)
  store i64 %r3195, ptr %t3196
  %r3197 = load i64, ptr %t3196
  store i64 %r3197, ptr %t3198
  %r3199 = load i64, ptr %t3167
  store i64 %r3199, ptr %t3200
  %r3201 = load i64, ptr %t3200
  %r3202 = load i64, ptr %t3200
  %r3203 = call i64 @tr_urem10(i64 %r3202)
  store i64 %r3203, ptr %t3204
  %r3205 = load i64, ptr %t3204
  store i64 %r3205, ptr %t3206
  %r3207 = load i64, ptr %t3166
  store i64 %r3207, ptr %t3208
  %r3209 = load i64, ptr %t3208
  %r3210 = load i64, ptr %t3198
  store i64 %r3210, ptr %t3211
  %r3212 = load i64, ptr %t3211
  %r3213 = call i64 @rt_push_digits(i64 %r3209,i64 %r3212)
  store i64 %r3213, ptr %t3214
  %r3215 = load i64, ptr %t3166
  store i64 %r3215, ptr %t3216
  %r3217 = load i64, ptr %t3216
  store i64 48, ptr %t3218
  %r3219 = load i64, ptr %t3206
  store i64 %r3219, ptr %t3220
  %r3221 = load i64, ptr %t3218
  %r3222 = load i64, ptr %t3220
  %r3223 = call i64 @rt_wadd(i64 %r3221, i64 %r3222, i64 7)
  store i64 %r3223, ptr %t3224
  %r3225 = load i64, ptr %t3224
  %r3226 = call i64 @rt_str_push_byte(i64 %r3217,i64 %r3225)
  store i64 %r3226, ptr %t3227
  ret i64 0
}
define i64 @rt_push_float(i64 %a101,i64 %a102,i64 %a103) {
entry:
  %t3228 = alloca i64
  %t3229 = alloca i64
  %t3230 = alloca i64
  %t3232 = alloca i64
  %t3234 = alloca i64
  %t3236 = alloca i64
  %t3237 = alloca i64
  %t3242 = alloca i64
  %t3250 = alloca i64
  %t3254 = alloca i64
  %t3245 = alloca i64
  %t3257 = alloca i64
  %t3261 = alloca i64
  %t3263 = alloca i64
  %t3265 = alloca i64
  %t3266 = alloca i64
  %t3271 = alloca i64
  %t3279 = alloca i64
  %t3281 = alloca i64
  %t3284 = alloca i64
  %t3286 = alloca i64
  %t3288 = alloca i64
  %t3291 = alloca i64
  %t3293 = alloca i64
  %t3295 = alloca i64
  %t3298 = alloca i64
  %t3274 = alloca i64
  %t3301 = alloca i64
  %t3302 = alloca i64
  %t3307 = alloca i64
  %t3315 = alloca i64
  %t3317 = alloca i64
  %t3320 = alloca i64
  %t3310 = alloca i64
  %t3322 = alloca i64
  %t3323 = alloca i64
  %t3328 = alloca i64
  %t3336 = alloca i64
  %t3338 = alloca i64
  %t3341 = alloca i64
  %t3343 = alloca i64
  %t3345 = alloca i64
  %t3348 = alloca i64
  %t3350 = alloca i64
  %t3352 = alloca i64
  %t3355 = alloca i64
  %t3331 = alloca i64
  %t3357 = alloca i64
  %t3359 = alloca i64
  %t3362 = alloca i64
  %t3364 = alloca i64
  %t3365 = alloca i64
  %t3367 = alloca i64
  %t3368 = alloca i64
  %t3370 = alloca i64
  %t3375 = alloca i64
  %t3379 = alloca i64
  %t3381 = alloca i64
  %t3384 = alloca i64
  %t3387 = alloca i64
  %t3394 = alloca i64
  %t3396 = alloca i64
  %t3400 = alloca i64
  %t3402 = alloca i64
  %t3404 = alloca i64
  %t3407 = alloca i64
  %t3410 = alloca i64
  %t3416 = alloca i64
  %t3418 = alloca i64
  %t3420 = alloca i64
  %t3421 = alloca i64
  %t3426 = alloca i64
  %t3428 = alloca i64
  %t3434 = alloca i64
  %t3435 = alloca i64
  %t3440 = alloca i64
  %t3448 = alloca i64
  %t3450 = alloca i64
  %t3454 = alloca i64
  %t3444 = alloca i64
  %t3457 = alloca i64
  %t3460 = alloca i64
  %t3463 = alloca i64
  %t3465 = alloca i64
  store i64 %a101, ptr %t3228
  store i64 %a102, ptr %t3229
  store i64 %a103, ptr %t3230
  %r3231 = load i64, ptr %t3229
  store i64 %r3231, ptr %t3232
  %r3233 = load i64, ptr %t3232
  store i64 %r3233, ptr %t3234
  %r3235 = load i64, ptr %t3230
  store i64 %r3235, ptr %t3236
  store i64 0, ptr %t3237
  %r3238 = load i64, ptr %t3236
  %r3239 = load i64, ptr %t3237
  %r3240 = icmp ne i64 %r3238, %r3239
  %r3241 = zext i1 %r3240 to i64
  store i64 %r3241, ptr %t3242
  %r3243 = load i64, ptr %t3242
  %r3244 = icmp ne i64 %r3243, 0
  store i64 zeroinitializer, ptr %t3245
  br i1 %r3244, label %L3246, label %L3248
L3246:
  %r3249 = load i64, ptr %t3229
  store i64 %r3249, ptr %t3250
  %r3251 = load i64, ptr %t3250
  %r3252 = load i64, ptr %t3250
  %r3253 = call i64 @tr_fwiden(i64 %r3252)
  store i64 %r3253, ptr %t3254
  %r3255 = load i64, ptr %t3254
  store i64 %r3255, ptr %t3234
  store i64 0, ptr %t3245
  br label %L3248
L3248:
  %r3256 = load i64, ptr %t3234
  store i64 %r3256, ptr %t3257
  %r3258 = load i64, ptr %t3257
  %r3259 = load i64, ptr %t3257
  %r3260 = call i64 @tr_fclass(i64 %r3259)
  store i64 %r3260, ptr %t3261
  %r3262 = load i64, ptr %t3261
  store i64 %r3262, ptr %t3263
  %r3264 = load i64, ptr %t3263
  store i64 %r3264, ptr %t3265
  store i64 1, ptr %t3266
  %r3267 = load i64, ptr %t3265
  %r3268 = load i64, ptr %t3266
  %r3269 = icmp eq i64 %r3267, %r3268
  %r3270 = zext i1 %r3269 to i64
  store i64 %r3270, ptr %t3271
  %r3272 = load i64, ptr %t3271
  %r3273 = icmp ne i64 %r3272, 0
  store i64 zeroinitializer, ptr %t3274
  br i1 %r3273, label %L3275, label %L3277
L3275:
  %r3278 = load i64, ptr %t3228
  store i64 %r3278, ptr %t3279
  %r3280 = load i64, ptr %t3279
  store i64 78, ptr %t3281
  %r3282 = load i64, ptr %t3281
  %r3283 = call i64 @rt_str_push_byte(i64 %r3280,i64 %r3282)
  store i64 %r3283, ptr %t3284
  %r3285 = load i64, ptr %t3228
  store i64 %r3285, ptr %t3286
  %r3287 = load i64, ptr %t3286
  store i64 97, ptr %t3288
  %r3289 = load i64, ptr %t3288
  %r3290 = call i64 @rt_str_push_byte(i64 %r3287,i64 %r3289)
  store i64 %r3290, ptr %t3291
  %r3292 = load i64, ptr %t3228
  store i64 %r3292, ptr %t3293
  %r3294 = load i64, ptr %t3293
  store i64 78, ptr %t3295
  %r3296 = load i64, ptr %t3295
  %r3297 = call i64 @rt_str_push_byte(i64 %r3294,i64 %r3296)
  store i64 %r3297, ptr %t3298
  ret i64 0
L3299:
  store i64 0, ptr %t3274
  br label %L3277
L3277:
  %r3300 = load i64, ptr %t3263
  store i64 %r3300, ptr %t3301
  store i64 3, ptr %t3302
  %r3303 = load i64, ptr %t3301
  %r3304 = load i64, ptr %t3302
  %r3305 = icmp eq i64 %r3303, %r3304
  %r3306 = zext i1 %r3305 to i64
  store i64 %r3306, ptr %t3307
  %r3308 = load i64, ptr %t3307
  %r3309 = icmp ne i64 %r3308, 0
  store i64 zeroinitializer, ptr %t3310
  br i1 %r3309, label %L3311, label %L3313
L3311:
  %r3314 = load i64, ptr %t3228
  store i64 %r3314, ptr %t3315
  %r3316 = load i64, ptr %t3315
  store i64 45, ptr %t3317
  %r3318 = load i64, ptr %t3317
  %r3319 = call i64 @rt_str_push_byte(i64 %r3316,i64 %r3318)
  store i64 %r3319, ptr %t3320
  store i64 0, ptr %t3310
  br label %L3313
L3313:
  %r3321 = load i64, ptr %t3263
  store i64 %r3321, ptr %t3322
  store i64 2, ptr %t3323
  %r3324 = load i64, ptr %t3322
  %r3325 = load i64, ptr %t3323
  %r3326 = icmp sge i64 %r3324, %r3325
  %r3327 = zext i1 %r3326 to i64
  store i64 %r3327, ptr %t3328
  %r3329 = load i64, ptr %t3328
  %r3330 = icmp ne i64 %r3329, 0
  store i64 zeroinitializer, ptr %t3331
  br i1 %r3330, label %L3332, label %L3334
L3332:
  %r3335 = load i64, ptr %t3228
  store i64 %r3335, ptr %t3336
  %r3337 = load i64, ptr %t3336
  store i64 105, ptr %t3338
  %r3339 = load i64, ptr %t3338
  %r3340 = call i64 @rt_str_push_byte(i64 %r3337,i64 %r3339)
  store i64 %r3340, ptr %t3341
  %r3342 = load i64, ptr %t3228
  store i64 %r3342, ptr %t3343
  %r3344 = load i64, ptr %t3343
  store i64 110, ptr %t3345
  %r3346 = load i64, ptr %t3345
  %r3347 = call i64 @rt_str_push_byte(i64 %r3344,i64 %r3346)
  store i64 %r3347, ptr %t3348
  %r3349 = load i64, ptr %t3228
  store i64 %r3349, ptr %t3350
  %r3351 = load i64, ptr %t3350
  store i64 102, ptr %t3352
  %r3353 = load i64, ptr %t3352
  %r3354 = call i64 @rt_str_push_byte(i64 %r3351,i64 %r3353)
  store i64 %r3354, ptr %t3355
  ret i64 0
L3356:
  store i64 0, ptr %t3331
  br label %L3334
L3334:
  store i64 0, ptr %t3357
  %r3358 = load i64, ptr %t3357
  store i64 48, ptr %t3359
  %r3360 = load i64, ptr %t3359
  %r3361 = call i64 @rt_resize(i64 %r3358,i64 %r3360)
  store i64 %r3361, ptr %t3362
  %r3363 = load i64, ptr %t3362
  store i64 %r3363, ptr %t3364
  store i64 1, ptr %t3365
  %r3366 = load i64, ptr %t3365
  store i64 %r3366, ptr %t3367
  store i64 1, ptr %t3368
  %r3369 = load i64, ptr %t3368
  store i64 %r3369, ptr %t3370
  br label %L3371
L3371:
  %r3374 = load i64, ptr %t3370
  store i64 %r3374, ptr %t3375
  %r3376 = load i64, ptr %t3375
  %r3377 = icmp ne i64 %r3376, 0
  br i1 %r3377, label %L3372, label %L3373
L3372:
  %r3378 = load i64, ptr %t3364
  store i64 %r3378, ptr %t3379
  %r3380 = load i64, ptr %t3379
  store i64 48, ptr %t3381
  %r3382 = load i64, ptr %t3381
  %r3383 = load i64, ptr %t3367
  store i64 %r3383, ptr %t3384
  %r3385 = load i64, ptr %t3384
  %r3386 = load i64, ptr %t3234
  store i64 %r3386, ptr %t3387
  %r3388 = load i64, ptr %t3387
  %r3389 = load i64, ptr %t3379
  %r3390 = load i64, ptr %t3381
  %r3391 = load i64, ptr %t3384
  %r3392 = load i64, ptr %t3387
  %r3393 = call i64 @tr_fmt_g(i64 %r3389, i64 %r3390, i64 %r3391, i64 %r3392)
  store i64 %r3393, ptr %t3394
  %r3395 = load i64, ptr %t3364
  store i64 %r3395, ptr %t3396
  %r3397 = load i64, ptr %t3396
  %r3398 = load i64, ptr %t3396
  %r3399 = call i64 @tr_strtod(i64 %r3398)
  store i64 %r3399, ptr %t3400
  %r3401 = load i64, ptr %t3400
  store i64 %r3401, ptr %t3402
  %r3403 = load i64, ptr %t3402
  store i64 %r3403, ptr %t3404
  %r3405 = load i64, ptr %t3404
  %r3406 = load i64, ptr %t3234
  store i64 %r3406, ptr %t3407
  %r3408 = load i64, ptr %t3407
  %r3409 = load i64, ptr %t3230
  store i64 %r3409, ptr %t3410
  %r3411 = load i64, ptr %t3410
  %r3412 = load i64, ptr %t3404
  %r3413 = load i64, ptr %t3407
  %r3414 = load i64, ptr %t3410
  %r3415 = call i64 @tr_fsame(i64 %r3412, i64 %r3413, i64 %r3414)
  store i64 %r3415, ptr %t3416
  %r3417 = load i64, ptr %t3416
  store i64 %r3417, ptr %t3418
  %r3419 = load i64, ptr %t3418
  store i64 %r3419, ptr %t3420
  store i64 0, ptr %t3421
  %r3422 = load i64, ptr %t3420
  %r3423 = load i64, ptr %t3421
  %r3424 = icmp ne i64 %r3422, %r3423
  %r3425 = zext i1 %r3424 to i64
  store i64 %r3425, ptr %t3426
  %r3427 = load i64, ptr %t3426
  store i64 %r3427, ptr %t3428
  %r3429 = load i64, ptr %t3428
  %r3430 = icmp ne i64 %r3429, 0
  br i1 %r3430, label %L3432, label %L3431
L3431:
  %r3433 = load i64, ptr %t3367
  store i64 %r3433, ptr %t3434
  store i64 17, ptr %t3435
  %r3436 = load i64, ptr %t3434
  %r3437 = load i64, ptr %t3435
  %r3438 = icmp sge i64 %r3436, %r3437
  %r3439 = zext i1 %r3438 to i64
  store i64 %r3439, ptr %t3440
  %r3441 = load i64, ptr %t3440
  store i64 %r3441, ptr %t3428
  br label %L3432
L3432:
  %r3442 = load i64, ptr %t3428
  %r3443 = icmp ne i64 %r3442, 0
  store i64 zeroinitializer, ptr %t3444
  br i1 %r3443, label %L3445, label %L3446
L3445:
  store i64 0, ptr %t3448
  %r3449 = load i64, ptr %t3448
  store i64 %r3449, ptr %t3370
  store i64 0, ptr %t3444
  br label %L3447
L3446:
  store i64 1, ptr %t3450
  %r3451 = load i64, ptr %t3367
  %r3452 = load i64, ptr %t3450
  %r3453 = call i64 @rt_wadd(i64 %r3451, i64 %r3452, i64 7)
  store i64 %r3453, ptr %t3454
  %r3455 = load i64, ptr %t3454
  store i64 %r3455, ptr %t3367
  store i64 0, ptr %t3444
  br label %L3447
L3447:
  br label %L3371
L3373:
  %r3456 = load i64, ptr %t3228
  store i64 %r3456, ptr %t3457
  %r3458 = load i64, ptr %t3457
  %r3459 = load i64, ptr %t3364
  store i64 %r3459, ptr %t3460
  %r3461 = load i64, ptr %t3460
  %r3462 = call i64 @rt_str_push_cstr(i64 %r3458,i64 %r3461)
  store i64 %r3462, ptr %t3463
  %r3464 = load i64, ptr %t3364
  store i64 %r3464, ptr %t3465
  %r3466 = load i64, ptr %t3465
  %r3467 = load i64, ptr %t3465
  call void @free(i64 %r3467)
  ret i64 0
}
define i64 @rt_str_push_value(i64 %a104,i64 %a105,i64 %a106) {
entry:
  %t3468 = alloca i64
  %t3469 = alloca i64
  %t3470 = alloca i64
  %t3472 = alloca i64
  %t3473 = alloca i64
  %t3478 = alloca i64
  %t3486 = alloca i64
  %t3489 = alloca i64
  %t3492 = alloca i64
  %t3481 = alloca i64
  %t3496 = alloca i64
  %t3497 = alloca i64
  %t3502 = alloca i64
  %t3510 = alloca i64
  %t3513 = alloca i64
  %t3516 = alloca i64
  %t3505 = alloca i64
  %t3520 = alloca i64
  %t3521 = alloca i64
  %t3526 = alloca i64
  %t3534 = alloca i64
  %t3535 = alloca i64
  %t3540 = alloca i64
  %t3548 = alloca i64
  %t3550 = alloca i64
  %t3553 = alloca i64
  %t3555 = alloca i64
  %t3557 = alloca i64
  %t3560 = alloca i64
  %t3562 = alloca i64
  %t3564 = alloca i64
  %t3567 = alloca i64
  %t3569 = alloca i64
  %t3571 = alloca i64
  %t3574 = alloca i64
  %t3576 = alloca i64
  %t3578 = alloca i64
  %t3581 = alloca i64
  %t3583 = alloca i64
  %t3585 = alloca i64
  %t3588 = alloca i64
  %t3590 = alloca i64
  %t3592 = alloca i64
  %t3595 = alloca i64
  %t3597 = alloca i64
  %t3599 = alloca i64
  %t3602 = alloca i64
  %t3604 = alloca i64
  %t3606 = alloca i64
  %t3609 = alloca i64
  %t3543 = alloca i64
  %t3610 = alloca i64
  %t3529 = alloca i64
  %t3614 = alloca i64
  %t3615 = alloca i64
  %t3620 = alloca i64
  %t3628 = alloca i64
  %t3631 = alloca i64
  %t3634 = alloca i64
  %t3635 = alloca i64
  %t3623 = alloca i64
  %t3639 = alloca i64
  %t3640 = alloca i64
  %t3645 = alloca i64
  %t3653 = alloca i64
  %t3656 = alloca i64
  %t3658 = alloca i64
  %t3661 = alloca i64
  %t3662 = alloca i64
  %t3648 = alloca i64
  %t3666 = alloca i64
  %t3667 = alloca i64
  %t3672 = alloca i64
  %t3680 = alloca i64
  %t3683 = alloca i64
  %t3685 = alloca i64
  %t3688 = alloca i64
  %t3689 = alloca i64
  %t3675 = alloca i64
  %t3693 = alloca i64
  %t3694 = alloca i64
  %t3699 = alloca i64
  %t3707 = alloca i64
  %t3709 = alloca i64
  %t3712 = alloca i64
  %t3714 = alloca i64
  %t3717 = alloca i64
  %t3720 = alloca i64
  %t3721 = alloca i64
  %t3702 = alloca i64
  %t3725 = alloca i64
  %t3728 = alloca i64
  %t3731 = alloca i64
  %t3732 = alloca i64
  store i64 %a104, ptr %t3468
  store i64 %a105, ptr %t3469
  store i64 %a106, ptr %t3470
  %r3471 = load i64, ptr %t3469
  store i64 %r3471, ptr %t3472
  store i64 3, ptr %t3473
  %r3474 = load i64, ptr %t3472
  %r3475 = load i64, ptr %t3473
  %r3476 = icmp eq i64 %r3474, %r3475
  %r3477 = zext i1 %r3476 to i64
  store i64 %r3477, ptr %t3478
  %r3479 = load i64, ptr %t3478
  %r3480 = icmp ne i64 %r3479, 0
  store i64 zeroinitializer, ptr %t3481
  br i1 %r3480, label %L3482, label %L3484
L3482:
  %r3485 = load i64, ptr %t3468
  store i64 %r3485, ptr %t3486
  %r3487 = load i64, ptr %t3486
  %r3488 = load i64, ptr %t3470
  store i64 %r3488, ptr %t3489
  %r3490 = load i64, ptr %t3489
  %r3491 = call i64 @rt_str_push_handle(i64 %r3487,i64 %r3490)
  store i64 %r3491, ptr %t3492
  %r3493 = load i64, ptr %t3492
  ret i64 %r3493
L3494:
  store i64 0, ptr %t3481
  br label %L3484
L3484:
  %r3495 = load i64, ptr %t3469
  store i64 %r3495, ptr %t3496
  store i64 2, ptr %t3497
  %r3498 = load i64, ptr %t3496
  %r3499 = load i64, ptr %t3497
  %r3500 = icmp eq i64 %r3498, %r3499
  %r3501 = zext i1 %r3500 to i64
  store i64 %r3501, ptr %t3502
  %r3503 = load i64, ptr %t3502
  %r3504 = icmp ne i64 %r3503, 0
  store i64 zeroinitializer, ptr %t3505
  br i1 %r3504, label %L3506, label %L3508
L3506:
  %r3509 = load i64, ptr %t3468
  store i64 %r3509, ptr %t3510
  %r3511 = load i64, ptr %t3510
  %r3512 = load i64, ptr %t3470
  store i64 %r3512, ptr %t3513
  %r3514 = load i64, ptr %t3513
  %r3515 = call i64 @rt_str_push_char(i64 %r3511,i64 %r3514)
  store i64 %r3515, ptr %t3516
  %r3517 = load i64, ptr %t3516
  ret i64 %r3517
L3518:
  store i64 0, ptr %t3505
  br label %L3508
L3508:
  %r3519 = load i64, ptr %t3469
  store i64 %r3519, ptr %t3520
  store i64 1, ptr %t3521
  %r3522 = load i64, ptr %t3520
  %r3523 = load i64, ptr %t3521
  %r3524 = icmp eq i64 %r3522, %r3523
  %r3525 = zext i1 %r3524 to i64
  store i64 %r3525, ptr %t3526
  %r3527 = load i64, ptr %t3526
  %r3528 = icmp ne i64 %r3527, 0
  store i64 zeroinitializer, ptr %t3529
  br i1 %r3528, label %L3530, label %L3532
L3530:
  %r3533 = load i64, ptr %t3470
  store i64 %r3533, ptr %t3534
  store i64 0, ptr %t3535
  %r3536 = load i64, ptr %t3534
  %r3537 = load i64, ptr %t3535
  %r3538 = icmp ne i64 %r3536, %r3537
  %r3539 = zext i1 %r3538 to i64
  store i64 %r3539, ptr %t3540
  %r3541 = load i64, ptr %t3540
  %r3542 = icmp ne i64 %r3541, 0
  store i64 zeroinitializer, ptr %t3543
  br i1 %r3542, label %L3544, label %L3545
L3544:
  %r3547 = load i64, ptr %t3468
  store i64 %r3547, ptr %t3548
  %r3549 = load i64, ptr %t3548
  store i64 116, ptr %t3550
  %r3551 = load i64, ptr %t3550
  %r3552 = call i64 @rt_str_push_byte(i64 %r3549,i64 %r3551)
  store i64 %r3552, ptr %t3553
  %r3554 = load i64, ptr %t3468
  store i64 %r3554, ptr %t3555
  %r3556 = load i64, ptr %t3555
  store i64 114, ptr %t3557
  %r3558 = load i64, ptr %t3557
  %r3559 = call i64 @rt_str_push_byte(i64 %r3556,i64 %r3558)
  store i64 %r3559, ptr %t3560
  %r3561 = load i64, ptr %t3468
  store i64 %r3561, ptr %t3562
  %r3563 = load i64, ptr %t3562
  store i64 117, ptr %t3564
  %r3565 = load i64, ptr %t3564
  %r3566 = call i64 @rt_str_push_byte(i64 %r3563,i64 %r3565)
  store i64 %r3566, ptr %t3567
  %r3568 = load i64, ptr %t3468
  store i64 %r3568, ptr %t3569
  %r3570 = load i64, ptr %t3569
  store i64 101, ptr %t3571
  %r3572 = load i64, ptr %t3571
  %r3573 = call i64 @rt_str_push_byte(i64 %r3570,i64 %r3572)
  store i64 %r3573, ptr %t3574
  store i64 0, ptr %t3543
  br label %L3546
L3545:
  %r3575 = load i64, ptr %t3468
  store i64 %r3575, ptr %t3576
  %r3577 = load i64, ptr %t3576
  store i64 102, ptr %t3578
  %r3579 = load i64, ptr %t3578
  %r3580 = call i64 @rt_str_push_byte(i64 %r3577,i64 %r3579)
  store i64 %r3580, ptr %t3581
  %r3582 = load i64, ptr %t3468
  store i64 %r3582, ptr %t3583
  %r3584 = load i64, ptr %t3583
  store i64 97, ptr %t3585
  %r3586 = load i64, ptr %t3585
  %r3587 = call i64 @rt_str_push_byte(i64 %r3584,i64 %r3586)
  store i64 %r3587, ptr %t3588
  %r3589 = load i64, ptr %t3468
  store i64 %r3589, ptr %t3590
  %r3591 = load i64, ptr %t3590
  store i64 108, ptr %t3592
  %r3593 = load i64, ptr %t3592
  %r3594 = call i64 @rt_str_push_byte(i64 %r3591,i64 %r3593)
  store i64 %r3594, ptr %t3595
  %r3596 = load i64, ptr %t3468
  store i64 %r3596, ptr %t3597
  %r3598 = load i64, ptr %t3597
  store i64 115, ptr %t3599
  %r3600 = load i64, ptr %t3599
  %r3601 = call i64 @rt_str_push_byte(i64 %r3598,i64 %r3600)
  store i64 %r3601, ptr %t3602
  %r3603 = load i64, ptr %t3468
  store i64 %r3603, ptr %t3604
  %r3605 = load i64, ptr %t3604
  store i64 101, ptr %t3606
  %r3607 = load i64, ptr %t3606
  %r3608 = call i64 @rt_str_push_byte(i64 %r3605,i64 %r3607)
  store i64 %r3608, ptr %t3609
  store i64 0, ptr %t3543
  br label %L3546
L3546:
  store i64 0, ptr %t3610
  %r3611 = load i64, ptr %t3610
  ret i64 %r3611
L3612:
  store i64 0, ptr %t3529
  br label %L3532
L3532:
  %r3613 = load i64, ptr %t3469
  store i64 %r3613, ptr %t3614
  store i64 111, ptr %t3615
  %r3616 = load i64, ptr %t3614
  %r3617 = load i64, ptr %t3615
  %r3618 = icmp eq i64 %r3616, %r3617
  %r3619 = zext i1 %r3618 to i64
  store i64 %r3619, ptr %t3620
  %r3621 = load i64, ptr %t3620
  %r3622 = icmp ne i64 %r3621, 0
  store i64 zeroinitializer, ptr %t3623
  br i1 %r3622, label %L3624, label %L3626
L3624:
  %r3627 = load i64, ptr %t3468
  store i64 %r3627, ptr %t3628
  %r3629 = load i64, ptr %t3628
  %r3630 = load i64, ptr %t3470
  store i64 %r3630, ptr %t3631
  %r3632 = load i64, ptr %t3631
  %r3633 = call i64 @rt_push_digits_unsigned(i64 %r3629,i64 %r3632)
  store i64 %r3633, ptr %t3634
  store i64 0, ptr %t3635
  %r3636 = load i64, ptr %t3635
  ret i64 %r3636
L3637:
  store i64 0, ptr %t3623
  br label %L3626
L3626:
  %r3638 = load i64, ptr %t3469
  store i64 %r3638, ptr %t3639
  store i64 112, ptr %t3640
  %r3641 = load i64, ptr %t3639
  %r3642 = load i64, ptr %t3640
  %r3643 = icmp eq i64 %r3641, %r3642
  %r3644 = zext i1 %r3643 to i64
  store i64 %r3644, ptr %t3645
  %r3646 = load i64, ptr %t3645
  %r3647 = icmp ne i64 %r3646, 0
  store i64 zeroinitializer, ptr %t3648
  br i1 %r3647, label %L3649, label %L3651
L3649:
  %r3652 = load i64, ptr %t3468
  store i64 %r3652, ptr %t3653
  %r3654 = load i64, ptr %t3653
  %r3655 = load i64, ptr %t3470
  store i64 %r3655, ptr %t3656
  %r3657 = load i64, ptr %t3656
  store i64 1, ptr %t3658
  %r3659 = load i64, ptr %t3658
  %r3660 = call i64 @rt_push_float(i64 %r3654,i64 %r3657,i64 %r3659)
  store i64 %r3660, ptr %t3661
  store i64 0, ptr %t3662
  %r3663 = load i64, ptr %t3662
  ret i64 %r3663
L3664:
  store i64 0, ptr %t3648
  br label %L3651
L3651:
  %r3665 = load i64, ptr %t3469
  store i64 %r3665, ptr %t3666
  store i64 113, ptr %t3667
  %r3668 = load i64, ptr %t3666
  %r3669 = load i64, ptr %t3667
  %r3670 = icmp eq i64 %r3668, %r3669
  %r3671 = zext i1 %r3670 to i64
  store i64 %r3671, ptr %t3672
  %r3673 = load i64, ptr %t3672
  %r3674 = icmp ne i64 %r3673, 0
  store i64 zeroinitializer, ptr %t3675
  br i1 %r3674, label %L3676, label %L3678
L3676:
  %r3679 = load i64, ptr %t3468
  store i64 %r3679, ptr %t3680
  %r3681 = load i64, ptr %t3680
  %r3682 = load i64, ptr %t3470
  store i64 %r3682, ptr %t3683
  %r3684 = load i64, ptr %t3683
  store i64 0, ptr %t3685
  %r3686 = load i64, ptr %t3685
  %r3687 = call i64 @rt_push_float(i64 %r3681,i64 %r3684,i64 %r3686)
  store i64 %r3687, ptr %t3688
  store i64 0, ptr %t3689
  %r3690 = load i64, ptr %t3689
  ret i64 %r3690
L3691:
  store i64 0, ptr %t3675
  br label %L3678
L3678:
  %r3692 = load i64, ptr %t3470
  store i64 %r3692, ptr %t3693
  store i64 0, ptr %t3694
  %r3695 = load i64, ptr %t3693
  %r3696 = load i64, ptr %t3694
  %r3697 = icmp slt i64 %r3695, %r3696
  %r3698 = zext i1 %r3697 to i64
  store i64 %r3698, ptr %t3699
  %r3700 = load i64, ptr %t3699
  %r3701 = icmp ne i64 %r3700, 0
  store i64 zeroinitializer, ptr %t3702
  br i1 %r3701, label %L3703, label %L3705
L3703:
  %r3706 = load i64, ptr %t3468
  store i64 %r3706, ptr %t3707
  %r3708 = load i64, ptr %t3707
  store i64 45, ptr %t3709
  %r3710 = load i64, ptr %t3709
  %r3711 = call i64 @rt_str_push_byte(i64 %r3708,i64 %r3710)
  store i64 %r3711, ptr %t3712
  %r3713 = load i64, ptr %t3468
  store i64 %r3713, ptr %t3714
  %r3715 = load i64, ptr %t3714
  %r3716 = load i64, ptr %t3470
  store i64 %r3716, ptr %t3717
  %r3718 = load i64, ptr %t3717
  %r3719 = call i64 @rt_push_digits_neg(i64 %r3715,i64 %r3718)
  store i64 %r3719, ptr %t3720
  store i64 0, ptr %t3721
  %r3722 = load i64, ptr %t3721
  ret i64 %r3722
L3723:
  store i64 0, ptr %t3702
  br label %L3705
L3705:
  %r3724 = load i64, ptr %t3468
  store i64 %r3724, ptr %t3725
  %r3726 = load i64, ptr %t3725
  %r3727 = load i64, ptr %t3470
  store i64 %r3727, ptr %t3728
  %r3729 = load i64, ptr %t3728
  %r3730 = call i64 @rt_push_digits(i64 %r3726,i64 %r3729)
  store i64 %r3730, ptr %t3731
  store i64 0, ptr %t3732
  %r3733 = load i64, ptr %t3732
  ret i64 %r3733
}
define i64 @rt_str_equal(i64 %a107,i64 %a108) {
entry:
  %t3734 = alloca i64
  %t3735 = alloca i64
  %t3737 = alloca i64
  %t3740 = alloca i64
  %t3742 = alloca i64
  %t3744 = alloca i64
  %t3747 = alloca i64
  %t3749 = alloca i64
  %t3751 = alloca i64
  %t3754 = alloca i64
  %t3756 = alloca i64
  %t3758 = alloca i64
  %t3760 = alloca i64
  %t3763 = alloca i64
  %t3768 = alloca i64
  %t3775 = alloca i64
  %t3771 = alloca i64
  %t3779 = alloca i64
  %t3780 = alloca i64
  %t3785 = alloca i64
  %t3792 = alloca i64
  %t3788 = alloca i64
  %t3796 = alloca i64
  %t3797 = alloca i64
  %t3801 = alloca i64
  %t3804 = alloca i64
  %t3807 = alloca i64
  %t3808 = alloca i64
  %t3812 = alloca i64
  %t3815 = alloca i64
  %t3818 = alloca i64
  %t3825 = alloca i64
  %t3827 = alloca i64
  %t3829 = alloca i64
  %t3830 = alloca i64
  %t3835 = alloca i64
  %t3842 = alloca i64
  %t3838 = alloca i64
  %t3845 = alloca i64
  store i64 %a107, ptr %t3734
  store i64 %a108, ptr %t3735
  %r3736 = load i64, ptr %t3734
  store i64 %r3736, ptr %t3737
  %r3738 = load i64, ptr %t3737
  %r3739 = call i64 @rt_sv_obj(i64 %r3738)
  store i64 %r3739, ptr %t3740
  %r3741 = load i64, ptr %t3740
  store i64 %r3741, ptr %t3742
  %r3743 = load i64, ptr %t3735
  store i64 %r3743, ptr %t3744
  %r3745 = load i64, ptr %t3744
  %r3746 = call i64 @rt_sv_obj(i64 %r3745)
  store i64 %r3746, ptr %t3747
  %r3748 = load i64, ptr %t3747
  store i64 %r3748, ptr %t3749
  %r3750 = load i64, ptr %t3742
  store i64 %r3750, ptr %t3751
  %r3752 = load i64, ptr %t3751
  %r3753 = call i64 @rt_peek(i64 %r3752)
  store i64 %r3753, ptr %t3754
  %r3755 = load i64, ptr %t3754
  store i64 %r3755, ptr %t3756
  %r3757 = load i64, ptr %t3756
  store i64 %r3757, ptr %t3758
  %r3759 = load i64, ptr %t3749
  store i64 %r3759, ptr %t3760
  %r3761 = load i64, ptr %t3760
  %r3762 = call i64 @rt_peek(i64 %r3761)
  store i64 %r3762, ptr %t3763
  %r3764 = load i64, ptr %t3758
  %r3765 = load i64, ptr %t3763
  %r3766 = icmp ne i64 %r3764, %r3765
  %r3767 = zext i1 %r3766 to i64
  store i64 %r3767, ptr %t3768
  %r3769 = load i64, ptr %t3768
  %r3770 = icmp ne i64 %r3769, 0
  store i64 zeroinitializer, ptr %t3771
  br i1 %r3770, label %L3772, label %L3774
L3772:
  store i64 0, ptr %t3775
  %r3776 = load i64, ptr %t3775
  ret i64 %r3776
L3777:
  store i64 0, ptr %t3771
  br label %L3774
L3774:
  %r3778 = load i64, ptr %t3756
  store i64 %r3778, ptr %t3779
  store i64 0, ptr %t3780
  %r3781 = load i64, ptr %t3779
  %r3782 = load i64, ptr %t3780
  %r3783 = icmp eq i64 %r3781, %r3782
  %r3784 = zext i1 %r3783 to i64
  store i64 %r3784, ptr %t3785
  %r3786 = load i64, ptr %t3785
  %r3787 = icmp ne i64 %r3786, 0
  store i64 zeroinitializer, ptr %t3788
  br i1 %r3787, label %L3789, label %L3791
L3789:
  store i64 1, ptr %t3792
  %r3793 = load i64, ptr %t3792
  ret i64 %r3793
L3794:
  store i64 0, ptr %t3788
  br label %L3791
L3791:
  %r3795 = load i64, ptr %t3742
  store i64 %r3795, ptr %t3796
  store i64 16, ptr %t3797
  %r3798 = load i64, ptr %t3796
  %r3799 = load i64, ptr %t3797
  %r3800 = call i64 @rt_wadd(i64 %r3798, i64 %r3799, i64 7)
  store i64 %r3800, ptr %t3801
  %r3802 = load i64, ptr %t3801
  %r3803 = call i64 @rt_peek(i64 %r3802)
  store i64 %r3803, ptr %t3804
  %r3805 = load i64, ptr %t3804
  %r3806 = load i64, ptr %t3749
  store i64 %r3806, ptr %t3807
  store i64 16, ptr %t3808
  %r3809 = load i64, ptr %t3807
  %r3810 = load i64, ptr %t3808
  %r3811 = call i64 @rt_wadd(i64 %r3809, i64 %r3810, i64 7)
  store i64 %r3811, ptr %t3812
  %r3813 = load i64, ptr %t3812
  %r3814 = call i64 @rt_peek(i64 %r3813)
  store i64 %r3814, ptr %t3815
  %r3816 = load i64, ptr %t3815
  %r3817 = load i64, ptr %t3756
  store i64 %r3817, ptr %t3818
  %r3819 = load i64, ptr %t3818
  %r3820 = load i64, ptr %t3804
  %r3821 = load i64, ptr %t3815
  %r3822 = load i64, ptr %t3818
  %r3823 = call i32 @memcmp(i64 %r3820, i64 %r3821, i64 %r3822)
  %r3824 = sext i32 %r3823 to i64
  store i64 %r3824, ptr %t3825
  %r3826 = load i64, ptr %t3825
  store i64 %r3826, ptr %t3827
  %r3828 = load i64, ptr %t3827
  store i64 %r3828, ptr %t3829
  store i64 0, ptr %t3830
  %r3831 = load i64, ptr %t3829
  %r3832 = load i64, ptr %t3830
  %r3833 = icmp eq i64 %r3831, %r3832
  %r3834 = zext i1 %r3833 to i64
  store i64 %r3834, ptr %t3835
  %r3836 = load i64, ptr %t3835
  %r3837 = icmp ne i64 %r3836, 0
  store i64 zeroinitializer, ptr %t3838
  br i1 %r3837, label %L3839, label %L3841
L3839:
  store i64 1, ptr %t3842
  %r3843 = load i64, ptr %t3842
  ret i64 %r3843
L3844:
  store i64 0, ptr %t3838
  br label %L3841
L3841:
  store i64 0, ptr %t3845
  %r3846 = load i64, ptr %t3845
  ret i64 %r3846
}
define i64 @rt_str_say(i64 %a109) {
entry:
  %t3847 = alloca i64
  %t3849 = alloca i64
  %t3852 = alloca i64
  %t3854 = alloca i64
  %t3856 = alloca i64
  %t3858 = alloca i64
  %t3861 = alloca i64
  %t3864 = alloca i64
  %t3867 = alloca i64
  %t3870 = alloca i64
  %t3876 = alloca i64
  %t3878 = alloca i64
  %t3880 = alloca i64
  %t3881 = alloca i64
  %t3886 = alloca i64
  %t3893 = alloca i64
  %t3896 = alloca i64
  %t3889 = alloca i64
  %t3897 = alloca i64
  store i64 %a109, ptr %t3847
  %r3848 = load i64, ptr %t3847
  store i64 %r3848, ptr %t3849
  %r3850 = load i64, ptr %t3849
  %r3851 = call i64 @rt_sv_obj(i64 %r3850)
  store i64 %r3851, ptr %t3852
  %r3853 = load i64, ptr %t3852
  store i64 %r3853, ptr %t3854
  %r3855 = load i64, ptr %t3854
  store i64 %r3855, ptr %t3856
  %r3857 = load i64, ptr %t3856
  store i64 2, ptr %t3858
  %r3859 = load i64, ptr %t3858
  %r3860 = call i64 @rt_at(i64 %r3857,i64 %r3859)
  store i64 %r3860, ptr %t3861
  %r3862 = load i64, ptr %t3861
  %r3863 = call i64 @rt_peek(i64 %r3862)
  store i64 %r3863, ptr %t3864
  %r3865 = load i64, ptr %t3864
  %r3866 = load i64, ptr %t3854
  store i64 %r3866, ptr %t3867
  %r3868 = load i64, ptr %t3867
  %r3869 = call i64 @rt_peek(i64 %r3868)
  store i64 %r3869, ptr %t3870
  %r3871 = load i64, ptr %t3870
  %r3872 = load i64, ptr %t3864
  %r3873 = load i64, ptr %t3870
  %r3874 = call i32 @tr_say(i64 %r3872, i64 %r3873)
  %r3875 = sext i32 %r3874 to i64
  store i64 %r3875, ptr %t3876
  %r3877 = load i64, ptr %t3876
  store i64 %r3877, ptr %t3878
  %r3879 = load i64, ptr %t3878
  store i64 %r3879, ptr %t3880
  store i64 0, ptr %t3881
  %r3882 = load i64, ptr %t3880
  %r3883 = load i64, ptr %t3881
  %r3884 = icmp ne i64 %r3882, %r3883
  %r3885 = zext i1 %r3884 to i64
  store i64 %r3885, ptr %t3886
  %r3887 = load i64, ptr %t3886
  %r3888 = icmp ne i64 %r3887, 0
  store i64 zeroinitializer, ptr %t3889
  br i1 %r3888, label %L3890, label %L3892
L3890:
  store i64 102, ptr %t3893
  %r3894 = load i64, ptr %t3893
  %r3895 = call i64 @rt_quit(i64 %r3894)
  store i64 %r3895, ptr %t3896
  store i64 0, ptr %t3889
  br label %L3892
L3892:
  store i64 0, ptr %t3897
  %r3898 = load i64, ptr %t3897
  ret i64 %r3898
}
define i64 @rt_display(i64 %a110,i64 %a111) {
entry:
  %t3899 = alloca i64
  %t3900 = alloca i64
  %t3902 = alloca i64
  %t3904 = alloca i64
  %t3906 = alloca i64
  %t3909 = alloca i64
  %t3912 = alloca i64
  %t3915 = alloca i64
  %t3917 = alloca i64
  %t3920 = alloca i64
  %t3922 = alloca i64
  %t3925 = alloca i64
  %t3926 = alloca i64
  store i64 %a110, ptr %t3899
  store i64 %a111, ptr %t3900
  %r3901 = call i64 @rt_str_new()
  store i64 %r3901, ptr %t3902
  %r3903 = load i64, ptr %t3902
  store i64 %r3903, ptr %t3904
  %r3905 = load i64, ptr %t3904
  store i64 %r3905, ptr %t3906
  %r3907 = load i64, ptr %t3906
  %r3908 = load i64, ptr %t3900
  store i64 %r3908, ptr %t3909
  %r3910 = load i64, ptr %t3909
  %r3911 = load i64, ptr %t3899
  store i64 %r3911, ptr %t3912
  %r3913 = load i64, ptr %t3912
  %r3914 = call i64 @rt_str_push_value(i64 %r3907,i64 %r3910,i64 %r3913)
  store i64 %r3914, ptr %t3915
  %r3916 = load i64, ptr %t3904
  store i64 %r3916, ptr %t3917
  %r3918 = load i64, ptr %t3917
  %r3919 = call i64 @rt_str_say(i64 %r3918)
  store i64 %r3919, ptr %t3920
  %r3921 = load i64, ptr %t3904
  store i64 %r3921, ptr %t3922
  %r3923 = load i64, ptr %t3922
  %r3924 = call i64 @rt_str_free(i64 %r3923)
  store i64 %r3924, ptr %t3925
  store i64 0, ptr %t3926
  %r3927 = load i64, ptr %t3926
  ret i64 %r3927
}
define i64 @rt_v_slot(i64 %a112) {
entry:
  %t3928 = alloca i64
  %t3929 = alloca i64
  %t3932 = alloca i64
  %t3935 = alloca i64
  %t3937 = alloca i64
  %t3940 = alloca i64
  store i64 %a112, ptr %t3928
  store i64 5, ptr %t3929
  %r3930 = load i64, ptr %t3929
  %r3931 = call i64 @rt_st(i64 %r3930)
  store i64 %r3931, ptr %t3932
  %r3933 = load i64, ptr %t3932
  %r3934 = load i64, ptr %t3928
  store i64 %r3934, ptr %t3935
  %r3936 = load i64, ptr %t3935
  store i64 32, ptr %t3937
  %r3938 = load i64, ptr %t3937
  %r3939 = call i64 @rt_slot(i64 %r3933,i64 %r3936,i64 %r3938)
  store i64 %r3939, ptr %t3940
  %r3941 = load i64, ptr %t3940
  ret i64 %r3941
}
define i64 @rt_vec_new() {
entry:
  %t3942 = alloca i64
  %t3944 = alloca i64
  %t3947 = alloca i64
  %t3948 = alloca i64
  %t3952 = alloca i64
  %t3955 = alloca i64
  %t3956 = alloca i64
  %t3959 = alloca i64
  %t3960 = alloca i64
  %t3964 = alloca i64
  %t3966 = alloca i64
  %t3968 = alloca i64
  %t3969 = alloca i64
  %t3974 = alloca i64
  %t3982 = alloca i64
  %t3985 = alloca i64
  %t3987 = alloca i64
  %t3988 = alloca i64
  %t3991 = alloca i64
  %t3994 = alloca i64
  %t3995 = alloca i64
  %t3999 = alloca i64
  %t4002 = alloca i64
  %t4004 = alloca i64
  %t4006 = alloca i64
  %t4009 = alloca i64
  %t4011 = alloca i64
  %t4013 = alloca i64
  %t4016 = alloca i64
  %t4018 = alloca i64
  %t4021 = alloca i64
  %t4023 = alloca i64
  %t4025 = alloca i64
  %t4028 = alloca i64
  %t4030 = alloca i64
  %t4033 = alloca i64
  %t4035 = alloca i64
  %t4037 = alloca i64
  %t4040 = alloca i64
  %t4042 = alloca i64
  %t4045 = alloca i64
  %t4047 = alloca i64
  %t3977 = alloca i64
  %t4050 = alloca i64
  %t4053 = alloca i64
  %t4054 = alloca i64
  %t4057 = alloca i64
  %t4062 = alloca i64
  %t4069 = alloca i64
  %t4072 = alloca i64
  %t4073 = alloca i64
  %t4077 = alloca i64
  %t4079 = alloca i64
  %t4080 = alloca i64
  %t4083 = alloca i64
  %t4084 = alloca i64
  %t4089 = alloca i64
  %t4096 = alloca i64
  %t4092 = alloca i64
  %t4099 = alloca i64
  %t4101 = alloca i64
  %t4102 = alloca i64
  %t4106 = alloca i64
  %t4111 = alloca i64
  %t4119 = alloca i64
  %t4114 = alloca i64
  %t4120 = alloca i64
  %t4122 = alloca i64
  %t4125 = alloca i64
  %t4128 = alloca i64
  %t4129 = alloca i64
  %t4133 = alloca i64
  %t4136 = alloca i64
  %t4139 = alloca i64
  %t4140 = alloca i64
  %t4143 = alloca i64
  %t4146 = alloca i64
  %t4065 = alloca i64
  %t4147 = alloca i64
  %t4150 = alloca i64
  %t4152 = alloca i64
  %t4154 = alloca i64
  %t4157 = alloca i64
  %t4159 = alloca i64
  %t4161 = alloca i64
  %t4163 = alloca i64
  %t4166 = alloca i64
  %t4168 = alloca i64
  %t4170 = alloca i64
  %t4173 = alloca i64
  %t4175 = alloca i64
  %t4178 = alloca i64
  %t4180 = alloca i64
  %t4182 = alloca i64
  %t4185 = alloca i64
  %t4187 = alloca i64
  %t4190 = alloca i64
  %t4192 = alloca i64
  %t4194 = alloca i64
  %t4197 = alloca i64
  %t4199 = alloca i64
  %t4202 = alloca i64
  %t4203 = alloca i64
  %t4206 = alloca i64
  %t4207 = alloca i64
  %t4211 = alloca i64
  %t4214 = alloca i64
  %t4216 = alloca i64
  store i64 9, ptr %t3942
  %r3943 = load i64, ptr %t3942
  store i64 9, ptr %t3944
  %r3945 = load i64, ptr %t3944
  %r3946 = call i64 @rt_st(i64 %r3945)
  store i64 %r3946, ptr %t3947
  store i64 1, ptr %t3948
  %r3949 = load i64, ptr %t3947
  %r3950 = load i64, ptr %t3948
  %r3951 = call i64 @rt_wadd(i64 %r3949, i64 %r3950, i64 7)
  store i64 %r3951, ptr %t3952
  %r3953 = load i64, ptr %t3952
  %r3954 = call i64 @rt_set_st(i64 %r3943,i64 %r3953)
  store i64 %r3954, ptr %t3955
  store i64 8, ptr %t3956
  %r3957 = load i64, ptr %t3956
  %r3958 = call i64 @rt_st(i64 %r3957)
  store i64 %r3958, ptr %t3959
  store i64 1, ptr %t3960
  %r3961 = load i64, ptr %t3959
  %r3962 = load i64, ptr %t3960
  %r3963 = call i64 @rt_wsub(i64 %r3961, i64 %r3962, i64 7)
  store i64 %r3963, ptr %t3964
  %r3965 = load i64, ptr %t3964
  store i64 %r3965, ptr %t3966
  %r3967 = load i64, ptr %t3966
  store i64 %r3967, ptr %t3968
  store i64 0, ptr %t3969
  %r3970 = load i64, ptr %t3968
  %r3971 = load i64, ptr %t3969
  %r3972 = icmp sge i64 %r3970, %r3971
  %r3973 = zext i1 %r3972 to i64
  store i64 %r3973, ptr %t3974
  %r3975 = load i64, ptr %t3974
  %r3976 = icmp ne i64 %r3975, 0
  store i64 zeroinitializer, ptr %t3977
  br i1 %r3976, label %L3978, label %L3980
L3978:
  %r3981 = load i64, ptr %t3966
  store i64 %r3981, ptr %t3982
  %r3983 = load i64, ptr %t3982
  %r3984 = call i64 @rt_v_slot(i64 %r3983)
  store i64 %r3984, ptr %t3985
  %r3986 = load i64, ptr %t3985
  store i64 %r3986, ptr %t3987
  store i64 8, ptr %t3988
  %r3989 = load i64, ptr %t3988
  %r3990 = load i64, ptr %t3987
  store i64 %r3990, ptr %t3991
  %r3992 = load i64, ptr %t3991
  %r3993 = call i64 @rt_peek(i64 %r3992)
  store i64 %r3993, ptr %t3994
  store i64 1, ptr %t3995
  %r3996 = load i64, ptr %t3994
  %r3997 = load i64, ptr %t3995
  %r3998 = call i64 @rt_wadd(i64 %r3996, i64 %r3997, i64 7)
  store i64 %r3998, ptr %t3999
  %r4000 = load i64, ptr %t3999
  %r4001 = call i64 @rt_set_st(i64 %r3989,i64 %r4000)
  store i64 %r4001, ptr %t4002
  %r4003 = load i64, ptr %t3987
  store i64 %r4003, ptr %t4004
  %r4005 = load i64, ptr %t4004
  store i64 0, ptr %t4006
  %r4007 = load i64, ptr %t4006
  %r4008 = call i64 @rt_poke(i64 %r4005,i64 %r4007)
  store i64 %r4008, ptr %t4009
  %r4010 = load i64, ptr %t3987
  store i64 %r4010, ptr %t4011
  %r4012 = load i64, ptr %t4011
  store i64 1, ptr %t4013
  %r4014 = load i64, ptr %t4013
  %r4015 = call i64 @rt_at(i64 %r4012,i64 %r4014)
  store i64 %r4015, ptr %t4016
  %r4017 = load i64, ptr %t4016
  store i64 0, ptr %t4018
  %r4019 = load i64, ptr %t4018
  %r4020 = call i64 @rt_poke(i64 %r4017,i64 %r4019)
  store i64 %r4020, ptr %t4021
  %r4022 = load i64, ptr %t3987
  store i64 %r4022, ptr %t4023
  %r4024 = load i64, ptr %t4023
  store i64 2, ptr %t4025
  %r4026 = load i64, ptr %t4025
  %r4027 = call i64 @rt_at(i64 %r4024,i64 %r4026)
  store i64 %r4027, ptr %t4028
  %r4029 = load i64, ptr %t4028
  store i64 0, ptr %t4030
  %r4031 = load i64, ptr %t4030
  %r4032 = call i64 @rt_poke(i64 %r4029,i64 %r4031)
  store i64 %r4032, ptr %t4033
  %r4034 = load i64, ptr %t3987
  store i64 %r4034, ptr %t4035
  %r4036 = load i64, ptr %t4035
  store i64 3, ptr %t4037
  %r4038 = load i64, ptr %t4037
  %r4039 = call i64 @rt_at(i64 %r4036,i64 %r4038)
  store i64 %r4039, ptr %t4040
  %r4041 = load i64, ptr %t4040
  store i64 0, ptr %t4042
  %r4043 = load i64, ptr %t4042
  %r4044 = call i64 @rt_poke(i64 %r4041,i64 %r4043)
  store i64 %r4044, ptr %t4045
  %r4046 = load i64, ptr %t3966
  store i64 %r4046, ptr %t4047
  %r4048 = load i64, ptr %t4047
  ret i64 %r4048
L4049:
  store i64 0, ptr %t3977
  br label %L3980
L3980:
  store i64 6, ptr %t4050
  %r4051 = load i64, ptr %t4050
  %r4052 = call i64 @rt_st(i64 %r4051)
  store i64 %r4052, ptr %t4053
  store i64 7, ptr %t4054
  %r4055 = load i64, ptr %t4054
  %r4056 = call i64 @rt_st(i64 %r4055)
  store i64 %r4056, ptr %t4057
  %r4058 = load i64, ptr %t4053
  %r4059 = load i64, ptr %t4057
  %r4060 = icmp eq i64 %r4058, %r4059
  %r4061 = zext i1 %r4060 to i64
  store i64 %r4061, ptr %t4062
  %r4063 = load i64, ptr %t4062
  %r4064 = icmp ne i64 %r4063, 0
  store i64 zeroinitializer, ptr %t4065
  br i1 %r4064, label %L4066, label %L4068
L4066:
  store i64 7, ptr %t4069
  %r4070 = load i64, ptr %t4069
  %r4071 = call i64 @rt_st(i64 %r4070)
  store i64 %r4071, ptr %t4072
  store i64 2, ptr %t4073
  %r4074 = load i64, ptr %t4072
  %r4075 = load i64, ptr %t4073
  %r4076 = call i64 @rt_wmul(i64 %r4074, i64 %r4075, i64 7)
  store i64 %r4076, ptr %t4077
  %r4078 = load i64, ptr %t4077
  store i64 %r4078, ptr %t4079
  store i64 7, ptr %t4080
  %r4081 = load i64, ptr %t4080
  %r4082 = call i64 @rt_st(i64 %r4081)
  store i64 %r4082, ptr %t4083
  store i64 16, ptr %t4084
  %r4085 = load i64, ptr %t4083
  %r4086 = load i64, ptr %t4084
  %r4087 = icmp slt i64 %r4085, %r4086
  %r4088 = zext i1 %r4087 to i64
  store i64 %r4088, ptr %t4089
  %r4090 = load i64, ptr %t4089
  %r4091 = icmp ne i64 %r4090, 0
  store i64 zeroinitializer, ptr %t4092
  br i1 %r4091, label %L4093, label %L4095
L4093:
  store i64 16, ptr %t4096
  %r4097 = load i64, ptr %t4096
  store i64 %r4097, ptr %t4079
  store i64 0, ptr %t4092
  br label %L4095
L4095:
  %r4098 = load i64, ptr %t4079
  store i64 %r4098, ptr %t4099
  %r4100 = call i64 @rt_max_word()
  store i64 %r4100, ptr %t4101
  store i64 32, ptr %t4102
  %r4103 = load i64, ptr %t4101
  %r4104 = load i64, ptr %t4102
  %r4105 = call i64 @rt_wquotient(i64 %r4103, i64 %r4104, i64 7)
  store i64 %r4105, ptr %t4106
  %r4107 = load i64, ptr %t4099
  %r4108 = load i64, ptr %t4106
  %r4109 = icmp sgt i64 %r4107, %r4108
  %r4110 = zext i1 %r4109 to i64
  store i64 %r4110, ptr %t4111
  %r4112 = load i64, ptr %t4111
  %r4113 = icmp ne i64 %r4112, 0
  store i64 zeroinitializer, ptr %t4114
  br i1 %r4113, label %L4115, label %L4117
L4115:
  %r4118 = call i64 @rt_sv_fail()
  store i64 %r4118, ptr %t4119
  store i64 0, ptr %t4114
  br label %L4117
L4117:
  store i64 5, ptr %t4120
  %r4121 = load i64, ptr %t4120
  store i64 5, ptr %t4122
  %r4123 = load i64, ptr %t4122
  %r4124 = call i64 @rt_st(i64 %r4123)
  store i64 %r4124, ptr %t4125
  %r4126 = load i64, ptr %t4125
  %r4127 = load i64, ptr %t4079
  store i64 %r4127, ptr %t4128
  store i64 32, ptr %t4129
  %r4130 = load i64, ptr %t4128
  %r4131 = load i64, ptr %t4129
  %r4132 = call i64 @rt_wmul(i64 %r4130, i64 %r4131, i64 7)
  store i64 %r4132, ptr %t4133
  %r4134 = load i64, ptr %t4133
  %r4135 = call i64 @rt_resize(i64 %r4126,i64 %r4134)
  store i64 %r4135, ptr %t4136
  %r4137 = load i64, ptr %t4136
  %r4138 = call i64 @rt_set_st(i64 %r4121,i64 %r4137)
  store i64 %r4138, ptr %t4139
  store i64 7, ptr %t4140
  %r4141 = load i64, ptr %t4140
  %r4142 = load i64, ptr %t4079
  store i64 %r4142, ptr %t4143
  %r4144 = load i64, ptr %t4143
  %r4145 = call i64 @rt_set_st(i64 %r4141,i64 %r4144)
  store i64 %r4145, ptr %t4146
  store i64 0, ptr %t4065
  br label %L4068
L4068:
  store i64 6, ptr %t4147
  %r4148 = load i64, ptr %t4147
  %r4149 = call i64 @rt_st(i64 %r4148)
  store i64 %r4149, ptr %t4150
  %r4151 = load i64, ptr %t4150
  store i64 %r4151, ptr %t4152
  %r4153 = load i64, ptr %t4152
  store i64 %r4153, ptr %t4154
  %r4155 = load i64, ptr %t4154
  %r4156 = call i64 @rt_v_slot(i64 %r4155)
  store i64 %r4156, ptr %t4157
  %r4158 = load i64, ptr %t4157
  store i64 %r4158, ptr %t4159
  %r4160 = load i64, ptr %t4159
  store i64 %r4160, ptr %t4161
  %r4162 = load i64, ptr %t4161
  store i64 0, ptr %t4163
  %r4164 = load i64, ptr %t4163
  %r4165 = call i64 @rt_poke(i64 %r4162,i64 %r4164)
  store i64 %r4165, ptr %t4166
  %r4167 = load i64, ptr %t4159
  store i64 %r4167, ptr %t4168
  %r4169 = load i64, ptr %t4168
  store i64 1, ptr %t4170
  %r4171 = load i64, ptr %t4170
  %r4172 = call i64 @rt_at(i64 %r4169,i64 %r4171)
  store i64 %r4172, ptr %t4173
  %r4174 = load i64, ptr %t4173
  store i64 0, ptr %t4175
  %r4176 = load i64, ptr %t4175
  %r4177 = call i64 @rt_poke(i64 %r4174,i64 %r4176)
  store i64 %r4177, ptr %t4178
  %r4179 = load i64, ptr %t4159
  store i64 %r4179, ptr %t4180
  %r4181 = load i64, ptr %t4180
  store i64 2, ptr %t4182
  %r4183 = load i64, ptr %t4182
  %r4184 = call i64 @rt_at(i64 %r4181,i64 %r4183)
  store i64 %r4184, ptr %t4185
  %r4186 = load i64, ptr %t4185
  store i64 0, ptr %t4187
  %r4188 = load i64, ptr %t4187
  %r4189 = call i64 @rt_poke(i64 %r4186,i64 %r4188)
  store i64 %r4189, ptr %t4190
  %r4191 = load i64, ptr %t4159
  store i64 %r4191, ptr %t4192
  %r4193 = load i64, ptr %t4192
  store i64 3, ptr %t4194
  %r4195 = load i64, ptr %t4194
  %r4196 = call i64 @rt_at(i64 %r4193,i64 %r4195)
  store i64 %r4196, ptr %t4197
  %r4198 = load i64, ptr %t4197
  store i64 0, ptr %t4199
  %r4200 = load i64, ptr %t4199
  %r4201 = call i64 @rt_poke(i64 %r4198,i64 %r4200)
  store i64 %r4201, ptr %t4202
  store i64 6, ptr %t4203
  %r4204 = load i64, ptr %t4203
  %r4205 = load i64, ptr %t4152
  store i64 %r4205, ptr %t4206
  store i64 1, ptr %t4207
  %r4208 = load i64, ptr %t4206
  %r4209 = load i64, ptr %t4207
  %r4210 = call i64 @rt_wadd(i64 %r4208, i64 %r4209, i64 7)
  store i64 %r4210, ptr %t4211
  %r4212 = load i64, ptr %t4211
  %r4213 = call i64 @rt_set_st(i64 %r4204,i64 %r4212)
  store i64 %r4213, ptr %t4214
  %r4215 = load i64, ptr %t4152
  store i64 %r4215, ptr %t4216
  %r4217 = load i64, ptr %t4216
  ret i64 %r4217
}
define i64 @rt_vec_range() {
entry:
  %t4219 = alloca i64
  %t4221 = alloca i64
  %t4223 = alloca i64
  %r4218 = call i64 @rt_m_prefix()
  store i64 %r4218, ptr %t4219
  %r4220 = call i64 @rt_m_vec_range()
  store i64 %r4220, ptr %t4221
  %r4222 = call i64 @rt_die()
  store i64 %r4222, ptr %t4223
  ret i64 0
}
define i64 @rt_vec_freed() {
entry:
  %t4225 = alloca i64
  %t4227 = alloca i64
  %t4229 = alloca i64
  %r4224 = call i64 @rt_m_prefix()
  store i64 %r4224, ptr %t4225
  %r4226 = call i64 @rt_m_vec_freed()
  store i64 %r4226, ptr %t4227
  %r4228 = call i64 @rt_die()
  store i64 %r4228, ptr %t4229
  ret i64 0
}
define i64 @rt_vec_obj(i64 %a113) {
entry:
  %t4230 = alloca i64
  %t4232 = alloca i64
  %t4233 = alloca i64
  %t4238 = alloca i64
  %t4240 = alloca i64
  %t4246 = alloca i64
  %t4247 = alloca i64
  %t4250 = alloca i64
  %t4255 = alloca i64
  %t4264 = alloca i64
  %t4259 = alloca i64
  %t4266 = alloca i64
  %t4269 = alloca i64
  %t4271 = alloca i64
  %t4273 = alloca i64
  %t4275 = alloca i64
  %t4278 = alloca i64
  %t4281 = alloca i64
  %t4282 = alloca i64
  %t4287 = alloca i64
  %t4295 = alloca i64
  %t4290 = alloca i64
  %t4297 = alloca i64
  store i64 %a113, ptr %t4230
  %r4231 = load i64, ptr %t4230
  store i64 %r4231, ptr %t4232
  store i64 0, ptr %t4233
  %r4234 = load i64, ptr %t4232
  %r4235 = load i64, ptr %t4233
  %r4236 = icmp slt i64 %r4234, %r4235
  %r4237 = zext i1 %r4236 to i64
  store i64 %r4237, ptr %t4238
  %r4239 = load i64, ptr %t4238
  store i64 %r4239, ptr %t4240
  %r4241 = load i64, ptr %t4240
  %r4242 = icmp ne i64 %r4241, 0
  br i1 %r4242, label %L4244, label %L4243
L4243:
  %r4245 = load i64, ptr %t4230
  store i64 %r4245, ptr %t4246
  store i64 6, ptr %t4247
  %r4248 = load i64, ptr %t4247
  %r4249 = call i64 @rt_st(i64 %r4248)
  store i64 %r4249, ptr %t4250
  %r4251 = load i64, ptr %t4246
  %r4252 = load i64, ptr %t4250
  %r4253 = icmp sge i64 %r4251, %r4252
  %r4254 = zext i1 %r4253 to i64
  store i64 %r4254, ptr %t4255
  %r4256 = load i64, ptr %t4255
  store i64 %r4256, ptr %t4240
  br label %L4244
L4244:
  %r4257 = load i64, ptr %t4240
  %r4258 = icmp ne i64 %r4257, 0
  store i64 zeroinitializer, ptr %t4259
  br i1 %r4258, label %L4260, label %L4262
L4260:
  %r4263 = call i64 @rt_vec_range()
  store i64 %r4263, ptr %t4264
  store i64 0, ptr %t4259
  br label %L4262
L4262:
  %r4265 = load i64, ptr %t4230
  store i64 %r4265, ptr %t4266
  %r4267 = load i64, ptr %t4266
  %r4268 = call i64 @rt_v_slot(i64 %r4267)
  store i64 %r4268, ptr %t4269
  %r4270 = load i64, ptr %t4269
  store i64 %r4270, ptr %t4271
  %r4272 = load i64, ptr %t4271
  store i64 %r4272, ptr %t4273
  %r4274 = load i64, ptr %t4273
  store i64 1, ptr %t4275
  %r4276 = load i64, ptr %t4275
  %r4277 = call i64 @rt_at(i64 %r4274,i64 %r4276)
  store i64 %r4277, ptr %t4278
  %r4279 = load i64, ptr %t4278
  %r4280 = call i64 @rt_peek(i64 %r4279)
  store i64 %r4280, ptr %t4281
  store i64 -1, ptr %t4282
  %r4283 = load i64, ptr %t4281
  %r4284 = load i64, ptr %t4282
  %r4285 = icmp eq i64 %r4283, %r4284
  %r4286 = zext i1 %r4285 to i64
  store i64 %r4286, ptr %t4287
  %r4288 = load i64, ptr %t4287
  %r4289 = icmp ne i64 %r4288, 0
  store i64 zeroinitializer, ptr %t4290
  br i1 %r4289, label %L4291, label %L4293
L4291:
  %r4294 = call i64 @rt_vec_freed()
  store i64 %r4294, ptr %t4295
  store i64 0, ptr %t4290
  br label %L4293
L4293:
  %r4296 = load i64, ptr %t4271
  store i64 %r4296, ptr %t4297
  %r4298 = load i64, ptr %t4297
  ret i64 %r4298
}
define i64 @rt_plain(i64 %a114) {
entry:
  %t4299 = alloca i64
  %t4301 = alloca i64
  %t4302 = alloca i64
  %t4307 = alloca i64
  %t4309 = alloca i64
  %t4315 = alloca i64
  %t4316 = alloca i64
  %t4321 = alloca i64
  store i64 %a114, ptr %t4299
  %r4300 = load i64, ptr %t4299
  store i64 %r4300, ptr %t4301
  store i64 3, ptr %t4302
  %r4303 = load i64, ptr %t4301
  %r4304 = load i64, ptr %t4302
  %r4305 = icmp ne i64 %r4303, %r4304
  %r4306 = zext i1 %r4305 to i64
  store i64 %r4306, ptr %t4307
  %r4308 = load i64, ptr %t4307
  store i64 %r4308, ptr %t4309
  %r4310 = load i64, ptr %t4309
  %r4311 = icmp ne i64 %r4310, 0
  br i1 %r4311, label %L4312, label %L4313
L4312:
  %r4314 = load i64, ptr %t4299
  store i64 %r4314, ptr %t4315
  store i64 1000, ptr %t4316
  %r4317 = load i64, ptr %t4315
  %r4318 = load i64, ptr %t4316
  %r4319 = icmp slt i64 %r4317, %r4318
  %r4320 = zext i1 %r4319 to i64
  store i64 %r4320, ptr %t4321
  %r4322 = load i64, ptr %t4321
  store i64 %r4322, ptr %t4309
  br label %L4313
L4313:
  %r4323 = load i64, ptr %t4309
  ret i64 %r4323
}
define i64 @rt_vec_drop_elem(i64 %a115,i64 %a116) {
entry:
  %t4324 = alloca i64
  %t4325 = alloca i64
  %t4327 = alloca i64
  %t4328 = alloca i64
  %t4333 = alloca i64
  %t4341 = alloca i64
  %t4344 = alloca i64
  %t4346 = alloca i64
  %t4347 = alloca i64
  %t4352 = alloca i64
  %t4360 = alloca i64
  %t4363 = alloca i64
  %t4365 = alloca i64
  %t4366 = alloca i64
  %t4371 = alloca i64
  %t4378 = alloca i64
  %t4381 = alloca i64
  %t4382 = alloca i64
  %t4387 = alloca i64
  %t4395 = alloca i64
  %t4397 = alloca i64
  %t4399 = alloca i64
  %t4390 = alloca i64
  %t4400 = alloca i64
  %t4403 = alloca i64
  %t4406 = alloca i64
  %t4409 = alloca i64
  %t4374 = alloca i64
  %t4355 = alloca i64
  %t4336 = alloca i64
  store i64 %a115, ptr %t4324
  store i64 %a116, ptr %t4325
  %r4326 = load i64, ptr %t4324
  store i64 %r4326, ptr %t4327
  store i64 3, ptr %t4328
  %r4329 = load i64, ptr %t4327
  %r4330 = load i64, ptr %t4328
  %r4331 = icmp eq i64 %r4329, %r4330
  %r4332 = zext i1 %r4331 to i64
  store i64 %r4332, ptr %t4333
  %r4334 = load i64, ptr %t4333
  %r4335 = icmp ne i64 %r4334, 0
  store i64 zeroinitializer, ptr %t4336
  br i1 %r4335, label %L4337, label %L4338
L4337:
  %r4340 = load i64, ptr %t4325
  store i64 %r4340, ptr %t4341
  %r4342 = load i64, ptr %t4341
  %r4343 = call i64 @rt_str_free(i64 %r4342)
  store i64 %r4343, ptr %t4344
  store i64 0, ptr %t4336
  br label %L4339
L4338:
  %r4345 = load i64, ptr %t4324
  store i64 %r4345, ptr %t4346
  store i64 1000000, ptr %t4347
  %r4348 = load i64, ptr %t4346
  %r4349 = load i64, ptr %t4347
  %r4350 = icmp sge i64 %r4348, %r4349
  %r4351 = zext i1 %r4350 to i64
  store i64 %r4351, ptr %t4352
  %r4353 = load i64, ptr %t4352
  %r4354 = icmp ne i64 %r4353, 0
  store i64 zeroinitializer, ptr %t4355
  br i1 %r4354, label %L4356, label %L4357
L4356:
  %r4359 = load i64, ptr %t4325
  store i64 %r4359, ptr %t4360
  %r4361 = load i64, ptr %t4360
  %r4362 = call i64 @rt_vec_free(i64 %r4361)
  store i64 %r4362, ptr %t4363
  store i64 0, ptr %t4355
  br label %L4358
L4357:
  %r4364 = load i64, ptr %t4324
  store i64 %r4364, ptr %t4365
  store i64 1000, ptr %t4366
  %r4367 = load i64, ptr %t4365
  %r4368 = load i64, ptr %t4366
  %r4369 = icmp sge i64 %r4367, %r4368
  %r4370 = zext i1 %r4369 to i64
  store i64 %r4370, ptr %t4371
  %r4372 = load i64, ptr %t4371
  %r4373 = icmp ne i64 %r4372, 0
  store i64 zeroinitializer, ptr %t4374
  br i1 %r4373, label %L4375, label %L4377
L4375:
  store i64 12, ptr %t4378
  %r4379 = load i64, ptr %t4378
  %r4380 = call i64 @rt_st(i64 %r4379)
  store i64 %r4380, ptr %t4381
  store i64 0, ptr %t4382
  %r4383 = load i64, ptr %t4381
  %r4384 = load i64, ptr %t4382
  %r4385 = icmp eq i64 %r4383, %r4384
  %r4386 = zext i1 %r4385 to i64
  store i64 %r4386, ptr %t4387
  %r4388 = load i64, ptr %t4387
  %r4389 = icmp ne i64 %r4388, 0
  store i64 zeroinitializer, ptr %t4390
  br i1 %r4389, label %L4391, label %L4393
L4391:
  %r4394 = call i64 @rt_m_prefix()
  store i64 %r4394, ptr %t4395
  %r4396 = call i64 @rt_m_drop_hook()
  store i64 %r4396, ptr %t4397
  %r4398 = call i64 @rt_die()
  store i64 %r4398, ptr %t4399
  store i64 0, ptr %t4390
  br label %L4393
L4393:
  store i64 12, ptr %t4400
  %r4401 = load i64, ptr %t4400
  %r4402 = call i64 @rt_st(i64 %r4401)
  store i64 %r4402, ptr %t4403
  %r4404 = load i64, ptr %t4403
  %r4405 = load i64, ptr %t4324
  store i64 %r4405, ptr %t4406
  %r4407 = load i64, ptr %t4406
  %r4408 = load i64, ptr %t4325
  store i64 %r4408, ptr %t4409
  %r4410 = load i64, ptr %t4409
  %r4411 = load i64, ptr %t4403
  %r4412 = load i64, ptr %t4406
  %r4413 = load i64, ptr %t4409
  call void @tr_call2v(i64 %r4411, i64 %r4412, i64 %r4413)
  store i64 0, ptr %t4374
  br label %L4377
L4377:
  %r4414 = load i64, ptr %t4374
  store i64 %r4414, ptr %t4355
  br label %L4358
L4358:
  %r4415 = load i64, ptr %t4355
  store i64 %r4415, ptr %t4336
  br label %L4339
L4339:
  %r4416 = load i64, ptr %t4336
  ret i64 %r4416
}
define i64 @rt_vec_copy_elem(i64 %a117,i64 %a118) {
entry:
  %t4417 = alloca i64
  %t4418 = alloca i64
  %t4420 = alloca i64
  %t4421 = alloca i64
  %t4426 = alloca i64
  %t4434 = alloca i64
  %t4437 = alloca i64
  %t4429 = alloca i64
  %t4441 = alloca i64
  %t4442 = alloca i64
  %t4447 = alloca i64
  %t4455 = alloca i64
  %t4458 = alloca i64
  %t4450 = alloca i64
  %t4462 = alloca i64
  %t4463 = alloca i64
  %t4468 = alloca i64
  %t4475 = alloca i64
  %t4478 = alloca i64
  %t4479 = alloca i64
  %t4484 = alloca i64
  %t4492 = alloca i64
  %t4494 = alloca i64
  %t4496 = alloca i64
  %t4487 = alloca i64
  %t4497 = alloca i64
  %t4500 = alloca i64
  %t4503 = alloca i64
  %t4506 = alloca i64
  %t4512 = alloca i64
  %t4471 = alloca i64
  %t4516 = alloca i64
  store i64 %a117, ptr %t4417
  store i64 %a118, ptr %t4418
  %r4419 = load i64, ptr %t4417
  store i64 %r4419, ptr %t4420
  store i64 3, ptr %t4421
  %r4422 = load i64, ptr %t4420
  %r4423 = load i64, ptr %t4421
  %r4424 = icmp eq i64 %r4422, %r4423
  %r4425 = zext i1 %r4424 to i64
  store i64 %r4425, ptr %t4426
  %r4427 = load i64, ptr %t4426
  %r4428 = icmp ne i64 %r4427, 0
  store i64 zeroinitializer, ptr %t4429
  br i1 %r4428, label %L4430, label %L4432
L4430:
  %r4433 = load i64, ptr %t4418
  store i64 %r4433, ptr %t4434
  %r4435 = load i64, ptr %t4434
  %r4436 = call i64 @rt_str_copy(i64 %r4435)
  store i64 %r4436, ptr %t4437
  %r4438 = load i64, ptr %t4437
  ret i64 %r4438
L4439:
  store i64 0, ptr %t4429
  br label %L4432
L4432:
  %r4440 = load i64, ptr %t4417
  store i64 %r4440, ptr %t4441
  store i64 1000000, ptr %t4442
  %r4443 = load i64, ptr %t4441
  %r4444 = load i64, ptr %t4442
  %r4445 = icmp sge i64 %r4443, %r4444
  %r4446 = zext i1 %r4445 to i64
  store i64 %r4446, ptr %t4447
  %r4448 = load i64, ptr %t4447
  %r4449 = icmp ne i64 %r4448, 0
  store i64 zeroinitializer, ptr %t4450
  br i1 %r4449, label %L4451, label %L4453
L4451:
  %r4454 = load i64, ptr %t4418
  store i64 %r4454, ptr %t4455
  %r4456 = load i64, ptr %t4455
  %r4457 = call i64 @rt_vec_copy(i64 %r4456)
  store i64 %r4457, ptr %t4458
  %r4459 = load i64, ptr %t4458
  ret i64 %r4459
L4460:
  store i64 0, ptr %t4450
  br label %L4453
L4453:
  %r4461 = load i64, ptr %t4417
  store i64 %r4461, ptr %t4462
  store i64 1000, ptr %t4463
  %r4464 = load i64, ptr %t4462
  %r4465 = load i64, ptr %t4463
  %r4466 = icmp sge i64 %r4464, %r4465
  %r4467 = zext i1 %r4466 to i64
  store i64 %r4467, ptr %t4468
  %r4469 = load i64, ptr %t4468
  %r4470 = icmp ne i64 %r4469, 0
  store i64 zeroinitializer, ptr %t4471
  br i1 %r4470, label %L4472, label %L4474
L4472:
  store i64 11, ptr %t4475
  %r4476 = load i64, ptr %t4475
  %r4477 = call i64 @rt_st(i64 %r4476)
  store i64 %r4477, ptr %t4478
  store i64 0, ptr %t4479
  %r4480 = load i64, ptr %t4478
  %r4481 = load i64, ptr %t4479
  %r4482 = icmp eq i64 %r4480, %r4481
  %r4483 = zext i1 %r4482 to i64
  store i64 %r4483, ptr %t4484
  %r4485 = load i64, ptr %t4484
  %r4486 = icmp ne i64 %r4485, 0
  store i64 zeroinitializer, ptr %t4487
  br i1 %r4486, label %L4488, label %L4490
L4488:
  %r4491 = call i64 @rt_m_prefix()
  store i64 %r4491, ptr %t4492
  %r4493 = call i64 @rt_m_copy_hook()
  store i64 %r4493, ptr %t4494
  %r4495 = call i64 @rt_die()
  store i64 %r4495, ptr %t4496
  store i64 0, ptr %t4487
  br label %L4490
L4490:
  store i64 11, ptr %t4497
  %r4498 = load i64, ptr %t4497
  %r4499 = call i64 @rt_st(i64 %r4498)
  store i64 %r4499, ptr %t4500
  %r4501 = load i64, ptr %t4500
  %r4502 = load i64, ptr %t4417
  store i64 %r4502, ptr %t4503
  %r4504 = load i64, ptr %t4503
  %r4505 = load i64, ptr %t4418
  store i64 %r4505, ptr %t4506
  %r4507 = load i64, ptr %t4506
  %r4508 = load i64, ptr %t4500
  %r4509 = load i64, ptr %t4503
  %r4510 = load i64, ptr %t4506
  %r4511 = call i64 @tr_call2(i64 %r4508, i64 %r4509, i64 %r4510)
  store i64 %r4511, ptr %t4512
  %r4513 = load i64, ptr %t4512
  ret i64 %r4513
L4514:
  store i64 0, ptr %t4471
  br label %L4474
L4474:
  %r4515 = load i64, ptr %t4418
  store i64 %r4515, ptr %t4516
  %r4517 = load i64, ptr %t4516
  ret i64 %r4517
}
define i64 @rt_vec_free(i64 %a119) {
entry:
  %t4518 = alloca i64
  %t4520 = alloca i64
  %t4521 = alloca i64
  %t4526 = alloca i64
  %t4533 = alloca i64
  %t4529 = alloca i64
  %t4537 = alloca i64
  %t4540 = alloca i64
  %t4542 = alloca i64
  %t4544 = alloca i64
  %t4547 = alloca i64
  %t4549 = alloca i64
  %t4551 = alloca i64
  %t4553 = alloca i64
  %t4556 = alloca i64
  %t4559 = alloca i64
  %t4561 = alloca i64
  %t4562 = alloca i64
  %t4564 = alloca i64
  %t4566 = alloca i64
  %t4569 = alloca i64
  %t4577 = alloca i64
  %t4572 = alloca i64
  %t4583 = alloca i64
  %t4585 = alloca i64
  %t4590 = alloca i64
  %t4594 = alloca i64
  %t4597 = alloca i64
  %t4600 = alloca i64
  %t4602 = alloca i64
  %t4605 = alloca i64
  %t4608 = alloca i64
  %t4611 = alloca i64
  %t4614 = alloca i64
  %t4617 = alloca i64
  %t4620 = alloca i64
  %t4621 = alloca i64
  %t4625 = alloca i64
  %t4628 = alloca i64
  %t4631 = alloca i64
  %t4633 = alloca i64
  %t4635 = alloca i64
  %t4637 = alloca i64
  %t4640 = alloca i64
  %t4643 = alloca i64
  %t4647 = alloca i64
  %t4649 = alloca i64
  %t4652 = alloca i64
  %t4654 = alloca i64
  %t4657 = alloca i64
  %t4659 = alloca i64
  %t4661 = alloca i64
  %t4664 = alloca i64
  %t4666 = alloca i64
  %t4669 = alloca i64
  %t4671 = alloca i64
  %t4673 = alloca i64
  %t4676 = alloca i64
  %t4677 = alloca i64
  %t4681 = alloca i64
  %t4684 = alloca i64
  %t4685 = alloca i64
  %t4688 = alloca i64
  %t4689 = alloca i64
  %t4693 = alloca i64
  %t4696 = alloca i64
  %t4697 = alloca i64
  %t4699 = alloca i64
  %t4702 = alloca i64
  %t4703 = alloca i64
  %t4707 = alloca i64
  %t4710 = alloca i64
  %t4711 = alloca i64
  store i64 %a119, ptr %t4518
  %r4519 = load i64, ptr %t4518
  store i64 %r4519, ptr %t4520
  store i64 -1, ptr %t4521
  %r4522 = load i64, ptr %t4520
  %r4523 = load i64, ptr %t4521
  %r4524 = icmp eq i64 %r4522, %r4523
  %r4525 = zext i1 %r4524 to i64
  store i64 %r4525, ptr %t4526
  %r4527 = load i64, ptr %t4526
  %r4528 = icmp ne i64 %r4527, 0
  store i64 zeroinitializer, ptr %t4529
  br i1 %r4528, label %L4530, label %L4532
L4530:
  store i64 0, ptr %t4533
  %r4534 = load i64, ptr %t4533
  ret i64 %r4534
L4535:
  store i64 0, ptr %t4529
  br label %L4532
L4532:
  %r4536 = load i64, ptr %t4518
  store i64 %r4536, ptr %t4537
  %r4538 = load i64, ptr %t4537
  %r4539 = call i64 @rt_vec_obj(i64 %r4538)
  store i64 %r4539, ptr %t4540
  %r4541 = load i64, ptr %t4540
  store i64 %r4541, ptr %t4542
  %r4543 = load i64, ptr %t4542
  store i64 %r4543, ptr %t4544
  %r4545 = load i64, ptr %t4544
  %r4546 = call i64 @rt_peek(i64 %r4545)
  store i64 %r4546, ptr %t4547
  %r4548 = load i64, ptr %t4547
  store i64 %r4548, ptr %t4549
  %r4550 = load i64, ptr %t4542
  store i64 %r4550, ptr %t4551
  %r4552 = load i64, ptr %t4551
  store i64 3, ptr %t4553
  %r4554 = load i64, ptr %t4553
  %r4555 = call i64 @rt_at(i64 %r4552,i64 %r4554)
  store i64 %r4555, ptr %t4556
  %r4557 = load i64, ptr %t4556
  %r4558 = call i64 @rt_peek(i64 %r4557)
  store i64 %r4558, ptr %t4559
  %r4560 = load i64, ptr %t4559
  store i64 %r4560, ptr %t4561
  store i64 0, ptr %t4562
  %r4563 = load i64, ptr %t4562
  store i64 %r4563, ptr %t4564
  %r4565 = load i64, ptr %t4561
  store i64 %r4565, ptr %t4566
  %r4567 = load i64, ptr %t4566
  %r4568 = call i64 @rt_plain(i64 %r4567)
  store i64 %r4568, ptr %t4569
  %r4570 = load i64, ptr %t4569
  %r4571 = icmp ne i64 %r4570, 0
  store i64 zeroinitializer, ptr %t4572
  br i1 %r4571, label %L4573, label %L4575
L4573:
  %r4576 = load i64, ptr %t4549
  store i64 %r4576, ptr %t4577
  %r4578 = load i64, ptr %t4577
  store i64 %r4578, ptr %t4564
  store i64 0, ptr %t4572
  br label %L4575
L4575:
  br label %L4579
L4579:
  %r4582 = load i64, ptr %t4564
  store i64 %r4582, ptr %t4583
  %r4584 = load i64, ptr %t4549
  store i64 %r4584, ptr %t4585
  %r4586 = load i64, ptr %t4583
  %r4587 = load i64, ptr %t4585
  %r4588 = icmp slt i64 %r4586, %r4587
  %r4589 = zext i1 %r4588 to i64
  store i64 %r4589, ptr %t4590
  %r4591 = load i64, ptr %t4590
  %r4592 = icmp ne i64 %r4591, 0
  br i1 %r4592, label %L4580, label %L4581
L4580:
  %r4593 = load i64, ptr %t4561
  store i64 %r4593, ptr %t4594
  %r4595 = load i64, ptr %t4594
  %r4596 = load i64, ptr %t4518
  store i64 %r4596, ptr %t4597
  %r4598 = load i64, ptr %t4597
  %r4599 = call i64 @rt_v_slot(i64 %r4598)
  store i64 %r4599, ptr %t4600
  %r4601 = load i64, ptr %t4600
  store i64 2, ptr %t4602
  %r4603 = load i64, ptr %t4602
  %r4604 = call i64 @rt_at(i64 %r4601,i64 %r4603)
  store i64 %r4604, ptr %t4605
  %r4606 = load i64, ptr %t4605
  %r4607 = call i64 @rt_peek(i64 %r4606)
  store i64 %r4607, ptr %t4608
  %r4609 = load i64, ptr %t4608
  %r4610 = load i64, ptr %t4564
  store i64 %r4610, ptr %t4611
  %r4612 = load i64, ptr %t4611
  %r4613 = call i64 @rt_at(i64 %r4609,i64 %r4612)
  store i64 %r4613, ptr %t4614
  %r4615 = load i64, ptr %t4614
  %r4616 = call i64 @rt_peek(i64 %r4615)
  store i64 %r4616, ptr %t4617
  %r4618 = load i64, ptr %t4617
  %r4619 = call i64 @rt_vec_drop_elem(i64 %r4595,i64 %r4618)
  store i64 %r4619, ptr %t4620
  store i64 1, ptr %t4621
  %r4622 = load i64, ptr %t4564
  %r4623 = load i64, ptr %t4621
  %r4624 = call i64 @rt_wadd(i64 %r4622, i64 %r4623, i64 7)
  store i64 %r4624, ptr %t4625
  %r4626 = load i64, ptr %t4625
  store i64 %r4626, ptr %t4564
  br label %L4579
L4581:
  %r4627 = load i64, ptr %t4518
  store i64 %r4627, ptr %t4628
  %r4629 = load i64, ptr %t4628
  %r4630 = call i64 @rt_v_slot(i64 %r4629)
  store i64 %r4630, ptr %t4631
  %r4632 = load i64, ptr %t4631
  store i64 %r4632, ptr %t4633
  %r4634 = load i64, ptr %t4633
  store i64 %r4634, ptr %t4635
  %r4636 = load i64, ptr %t4635
  store i64 2, ptr %t4637
  %r4638 = load i64, ptr %t4637
  %r4639 = call i64 @rt_at(i64 %r4636,i64 %r4638)
  store i64 %r4639, ptr %t4640
  %r4641 = load i64, ptr %t4640
  %r4642 = call i64 @rt_peek(i64 %r4641)
  store i64 %r4642, ptr %t4643
  %r4644 = load i64, ptr %t4643
  %r4645 = load i64, ptr %t4643
  call void @free(i64 %r4645)
  %r4646 = load i64, ptr %t4633
  store i64 %r4646, ptr %t4647
  %r4648 = load i64, ptr %t4647
  store i64 2, ptr %t4649
  %r4650 = load i64, ptr %t4649
  %r4651 = call i64 @rt_at(i64 %r4648,i64 %r4650)
  store i64 %r4651, ptr %t4652
  %r4653 = load i64, ptr %t4652
  store i64 0, ptr %t4654
  %r4655 = load i64, ptr %t4654
  %r4656 = call i64 @rt_poke(i64 %r4653,i64 %r4655)
  store i64 %r4656, ptr %t4657
  %r4658 = load i64, ptr %t4633
  store i64 %r4658, ptr %t4659
  %r4660 = load i64, ptr %t4659
  store i64 1, ptr %t4661
  %r4662 = load i64, ptr %t4661
  %r4663 = call i64 @rt_at(i64 %r4660,i64 %r4662)
  store i64 %r4663, ptr %t4664
  %r4665 = load i64, ptr %t4664
  store i64 -1, ptr %t4666
  %r4667 = load i64, ptr %t4666
  %r4668 = call i64 @rt_poke(i64 %r4665,i64 %r4667)
  store i64 %r4668, ptr %t4669
  %r4670 = load i64, ptr %t4633
  store i64 %r4670, ptr %t4671
  %r4672 = load i64, ptr %t4671
  store i64 8, ptr %t4673
  %r4674 = load i64, ptr %t4673
  %r4675 = call i64 @rt_st(i64 %r4674)
  store i64 %r4675, ptr %t4676
  store i64 1, ptr %t4677
  %r4678 = load i64, ptr %t4676
  %r4679 = load i64, ptr %t4677
  %r4680 = call i64 @rt_wsub(i64 %r4678, i64 %r4679, i64 7)
  store i64 %r4680, ptr %t4681
  %r4682 = load i64, ptr %t4681
  %r4683 = call i64 @rt_poke(i64 %r4672,i64 %r4682)
  store i64 %r4683, ptr %t4684
  store i64 8, ptr %t4685
  %r4686 = load i64, ptr %t4685
  %r4687 = load i64, ptr %t4518
  store i64 %r4687, ptr %t4688
  store i64 1, ptr %t4689
  %r4690 = load i64, ptr %t4688
  %r4691 = load i64, ptr %t4689
  %r4692 = call i64 @rt_wadd(i64 %r4690, i64 %r4691, i64 7)
  store i64 %r4692, ptr %t4693
  %r4694 = load i64, ptr %t4693
  %r4695 = call i64 @rt_set_st(i64 %r4686,i64 %r4694)
  store i64 %r4695, ptr %t4696
  store i64 9, ptr %t4697
  %r4698 = load i64, ptr %t4697
  store i64 9, ptr %t4699
  %r4700 = load i64, ptr %t4699
  %r4701 = call i64 @rt_st(i64 %r4700)
  store i64 %r4701, ptr %t4702
  store i64 1, ptr %t4703
  %r4704 = load i64, ptr %t4702
  %r4705 = load i64, ptr %t4703
  %r4706 = call i64 @rt_wsub(i64 %r4704, i64 %r4705, i64 7)
  store i64 %r4706, ptr %t4707
  %r4708 = load i64, ptr %t4707
  %r4709 = call i64 @rt_set_st(i64 %r4698,i64 %r4708)
  store i64 %r4709, ptr %t4710
  store i64 0, ptr %t4711
  %r4712 = load i64, ptr %t4711
  ret i64 %r4712
}
define i64 @rt_vec_len(i64 %a120) {
entry:
  %t4713 = alloca i64
  %t4715 = alloca i64
  %t4718 = alloca i64
  %t4721 = alloca i64
  store i64 %a120, ptr %t4713
  %r4714 = load i64, ptr %t4713
  store i64 %r4714, ptr %t4715
  %r4716 = load i64, ptr %t4715
  %r4717 = call i64 @rt_vec_obj(i64 %r4716)
  store i64 %r4717, ptr %t4718
  %r4719 = load i64, ptr %t4718
  %r4720 = call i64 @rt_peek(i64 %r4719)
  store i64 %r4720, ptr %t4721
  %r4722 = load i64, ptr %t4721
  ret i64 %r4722
}
define i64 @rt_vec_room(i64 %a121,i64 %a122) {
entry:
  %t4723 = alloca i64
  %t4724 = alloca i64
  %t4726 = alloca i64
  %t4728 = alloca i64
  %t4730 = alloca i64
  %t4733 = alloca i64
  %t4736 = alloca i64
  %t4741 = alloca i64
  %t4749 = alloca i64
  %t4751 = alloca i64
  %t4754 = alloca i64
  %t4757 = alloca i64
  %t4760 = alloca i64
  %t4762 = alloca i64
  %t4765 = alloca i64
  %t4767 = alloca i64
  %t4769 = alloca i64
  %t4771 = alloca i64
  %t4772 = alloca i64
  %t4776 = alloca i64
  %t4781 = alloca i64
  %t4789 = alloca i64
  %t4784 = alloca i64
  %t4791 = alloca i64
  %t4793 = alloca i64
  %t4796 = alloca i64
  %t4799 = alloca i64
  %t4801 = alloca i64
  %t4804 = alloca i64
  %t4807 = alloca i64
  %t4810 = alloca i64
  %t4811 = alloca i64
  %t4815 = alloca i64
  %t4818 = alloca i64
  %t4821 = alloca i64
  %t4823 = alloca i64
  %t4825 = alloca i64
  %t4828 = alloca i64
  %t4831 = alloca i64
  %t4834 = alloca i64
  %t4744 = alloca i64
  store i64 %a121, ptr %t4723
  store i64 %a122, ptr %t4724
  %r4725 = load i64, ptr %t4724
  store i64 %r4725, ptr %t4726
  %r4727 = load i64, ptr %t4723
  store i64 %r4727, ptr %t4728
  %r4729 = load i64, ptr %t4728
  store i64 1, ptr %t4730
  %r4731 = load i64, ptr %t4730
  %r4732 = call i64 @rt_at(i64 %r4729,i64 %r4731)
  store i64 %r4732, ptr %t4733
  %r4734 = load i64, ptr %t4733
  %r4735 = call i64 @rt_peek(i64 %r4734)
  store i64 %r4735, ptr %t4736
  %r4737 = load i64, ptr %t4726
  %r4738 = load i64, ptr %t4736
  %r4739 = icmp sgt i64 %r4737, %r4738
  %r4740 = zext i1 %r4739 to i64
  store i64 %r4740, ptr %t4741
  %r4742 = load i64, ptr %t4741
  %r4743 = icmp ne i64 %r4742, 0
  store i64 zeroinitializer, ptr %t4744
  br i1 %r4743, label %L4745, label %L4747
L4745:
  %r4748 = load i64, ptr %t4723
  store i64 %r4748, ptr %t4749
  %r4750 = load i64, ptr %t4749
  store i64 1, ptr %t4751
  %r4752 = load i64, ptr %t4751
  %r4753 = call i64 @rt_at(i64 %r4750,i64 %r4752)
  store i64 %r4753, ptr %t4754
  %r4755 = load i64, ptr %t4754
  %r4756 = call i64 @rt_peek(i64 %r4755)
  store i64 %r4756, ptr %t4757
  %r4758 = load i64, ptr %t4757
  %r4759 = load i64, ptr %t4724
  store i64 %r4759, ptr %t4760
  %r4761 = load i64, ptr %t4760
  store i64 8, ptr %t4762
  %r4763 = load i64, ptr %t4762
  %r4764 = call i64 @rt_grown_cap(i64 %r4758,i64 %r4761,i64 %r4763)
  store i64 %r4764, ptr %t4765
  %r4766 = load i64, ptr %t4765
  store i64 %r4766, ptr %t4767
  %r4768 = load i64, ptr %t4767
  store i64 %r4768, ptr %t4769
  %r4770 = call i64 @rt_max_word()
  store i64 %r4770, ptr %t4771
  store i64 8, ptr %t4772
  %r4773 = load i64, ptr %t4771
  %r4774 = load i64, ptr %t4772
  %r4775 = call i64 @rt_wquotient(i64 %r4773, i64 %r4774, i64 7)
  store i64 %r4775, ptr %t4776
  %r4777 = load i64, ptr %t4769
  %r4778 = load i64, ptr %t4776
  %r4779 = icmp sgt i64 %r4777, %r4778
  %r4780 = zext i1 %r4779 to i64
  store i64 %r4780, ptr %t4781
  %r4782 = load i64, ptr %t4781
  %r4783 = icmp ne i64 %r4782, 0
  store i64 zeroinitializer, ptr %t4784
  br i1 %r4783, label %L4785, label %L4787
L4785:
  %r4788 = call i64 @rt_sv_fail()
  store i64 %r4788, ptr %t4789
  store i64 0, ptr %t4784
  br label %L4787
L4787:
  %r4790 = load i64, ptr %t4723
  store i64 %r4790, ptr %t4791
  %r4792 = load i64, ptr %t4791
  store i64 2, ptr %t4793
  %r4794 = load i64, ptr %t4793
  %r4795 = call i64 @rt_at(i64 %r4792,i64 %r4794)
  store i64 %r4795, ptr %t4796
  %r4797 = load i64, ptr %t4796
  %r4798 = load i64, ptr %t4723
  store i64 %r4798, ptr %t4799
  %r4800 = load i64, ptr %t4799
  store i64 2, ptr %t4801
  %r4802 = load i64, ptr %t4801
  %r4803 = call i64 @rt_at(i64 %r4800,i64 %r4802)
  store i64 %r4803, ptr %t4804
  %r4805 = load i64, ptr %t4804
  %r4806 = call i64 @rt_peek(i64 %r4805)
  store i64 %r4806, ptr %t4807
  %r4808 = load i64, ptr %t4807
  %r4809 = load i64, ptr %t4767
  store i64 %r4809, ptr %t4810
  store i64 8, ptr %t4811
  %r4812 = load i64, ptr %t4810
  %r4813 = load i64, ptr %t4811
  %r4814 = call i64 @rt_wmul(i64 %r4812, i64 %r4813, i64 7)
  store i64 %r4814, ptr %t4815
  %r4816 = load i64, ptr %t4815
  %r4817 = call i64 @rt_resize(i64 %r4808,i64 %r4816)
  store i64 %r4817, ptr %t4818
  %r4819 = load i64, ptr %t4818
  %r4820 = call i64 @rt_poke(i64 %r4797,i64 %r4819)
  store i64 %r4820, ptr %t4821
  %r4822 = load i64, ptr %t4723
  store i64 %r4822, ptr %t4823
  %r4824 = load i64, ptr %t4823
  store i64 1, ptr %t4825
  %r4826 = load i64, ptr %t4825
  %r4827 = call i64 @rt_at(i64 %r4824,i64 %r4826)
  store i64 %r4827, ptr %t4828
  %r4829 = load i64, ptr %t4828
  %r4830 = load i64, ptr %t4767
  store i64 %r4830, ptr %t4831
  %r4832 = load i64, ptr %t4831
  %r4833 = call i64 @rt_poke(i64 %r4829,i64 %r4832)
  store i64 %r4833, ptr %t4834
  store i64 0, ptr %t4744
  br label %L4747
L4747:
  %r4835 = load i64, ptr %t4744
  ret i64 %r4835
}
define i64 @rt_vec_push(i64 %a123,i64 %a124) {
entry:
  %t4836 = alloca i64
  %t4837 = alloca i64
  %t4839 = alloca i64
  %t4842 = alloca i64
  %t4844 = alloca i64
  %t4846 = alloca i64
  %t4849 = alloca i64
  %t4851 = alloca i64
  %t4853 = alloca i64
  %t4856 = alloca i64
  %t4857 = alloca i64
  %t4861 = alloca i64
  %t4864 = alloca i64
  %t4866 = alloca i64
  %t4868 = alloca i64
  %t4871 = alloca i64
  %t4874 = alloca i64
  %t4877 = alloca i64
  %t4880 = alloca i64
  %t4883 = alloca i64
  %t4886 = alloca i64
  %t4888 = alloca i64
  %t4891 = alloca i64
  %t4892 = alloca i64
  %t4896 = alloca i64
  %t4899 = alloca i64
  %t4900 = alloca i64
  store i64 %a123, ptr %t4836
  store i64 %a124, ptr %t4837
  %r4838 = load i64, ptr %t4836
  store i64 %r4838, ptr %t4839
  %r4840 = load i64, ptr %t4839
  %r4841 = call i64 @rt_vec_obj(i64 %r4840)
  store i64 %r4841, ptr %t4842
  %r4843 = load i64, ptr %t4842
  store i64 %r4843, ptr %t4844
  %r4845 = load i64, ptr %t4844
  store i64 %r4845, ptr %t4846
  %r4847 = load i64, ptr %t4846
  %r4848 = call i64 @rt_peek(i64 %r4847)
  store i64 %r4848, ptr %t4849
  %r4850 = load i64, ptr %t4849
  store i64 %r4850, ptr %t4851
  %r4852 = load i64, ptr %t4844
  store i64 %r4852, ptr %t4853
  %r4854 = load i64, ptr %t4853
  %r4855 = load i64, ptr %t4851
  store i64 %r4855, ptr %t4856
  store i64 1, ptr %t4857
  %r4858 = load i64, ptr %t4856
  %r4859 = load i64, ptr %t4857
  %r4860 = call i64 @rt_wadd(i64 %r4858, i64 %r4859, i64 7)
  store i64 %r4860, ptr %t4861
  %r4862 = load i64, ptr %t4861
  %r4863 = call i64 @rt_vec_room(i64 %r4854,i64 %r4862)
  store i64 %r4863, ptr %t4864
  %r4865 = load i64, ptr %t4844
  store i64 %r4865, ptr %t4866
  %r4867 = load i64, ptr %t4866
  store i64 2, ptr %t4868
  %r4869 = load i64, ptr %t4868
  %r4870 = call i64 @rt_at(i64 %r4867,i64 %r4869)
  store i64 %r4870, ptr %t4871
  %r4872 = load i64, ptr %t4871
  %r4873 = call i64 @rt_peek(i64 %r4872)
  store i64 %r4873, ptr %t4874
  %r4875 = load i64, ptr %t4874
  %r4876 = load i64, ptr %t4851
  store i64 %r4876, ptr %t4877
  %r4878 = load i64, ptr %t4877
  %r4879 = call i64 @rt_at(i64 %r4875,i64 %r4878)
  store i64 %r4879, ptr %t4880
  %r4881 = load i64, ptr %t4880
  %r4882 = load i64, ptr %t4837
  store i64 %r4882, ptr %t4883
  %r4884 = load i64, ptr %t4883
  %r4885 = call i64 @rt_poke(i64 %r4881,i64 %r4884)
  store i64 %r4885, ptr %t4886
  %r4887 = load i64, ptr %t4844
  store i64 %r4887, ptr %t4888
  %r4889 = load i64, ptr %t4888
  %r4890 = load i64, ptr %t4851
  store i64 %r4890, ptr %t4891
  store i64 1, ptr %t4892
  %r4893 = load i64, ptr %t4891
  %r4894 = load i64, ptr %t4892
  %r4895 = call i64 @rt_wadd(i64 %r4893, i64 %r4894, i64 7)
  store i64 %r4895, ptr %t4896
  %r4897 = load i64, ptr %t4896
  %r4898 = call i64 @rt_poke(i64 %r4889,i64 %r4897)
  store i64 %r4898, ptr %t4899
  store i64 0, ptr %t4900
  %r4901 = load i64, ptr %t4900
  ret i64 %r4901
}
define i64 @rt_oob(i64 %a125) {
entry:
  %t4902 = alloca i64
  %t4904 = alloca i64
  %t4906 = alloca i64
  %t4908 = alloca i64
  %t4911 = alloca i64
  %t4913 = alloca i64
  store i64 %a125, ptr %t4902
  %r4903 = call i64 @rt_m_prefix()
  store i64 %r4903, ptr %t4904
  %r4905 = call i64 @rt_m_oob()
  store i64 %r4905, ptr %t4906
  %r4907 = load i64, ptr %t4902
  store i64 %r4907, ptr %t4908
  %r4909 = load i64, ptr %t4908
  %r4910 = call i64 @rt_err_int(i64 %r4909)
  store i64 %r4910, ptr %t4911
  %r4912 = call i64 @rt_die()
  store i64 %r4912, ptr %t4913
  %r4914 = load i64, ptr %t4913
  ret i64 %r4914
}
define i64 @rt_vec_get(i64 %a126,i64 %a127) {
entry:
  %t4915 = alloca i64
  %t4916 = alloca i64
  %t4918 = alloca i64
  %t4921 = alloca i64
  %t4923 = alloca i64
  %t4925 = alloca i64
  %t4926 = alloca i64
  %t4931 = alloca i64
  %t4933 = alloca i64
  %t4939 = alloca i64
  %t4941 = alloca i64
  %t4944 = alloca i64
  %t4949 = alloca i64
  %t4958 = alloca i64
  %t4961 = alloca i64
  %t4964 = alloca i64
  %t4953 = alloca i64
  %t4966 = alloca i64
  %t4968 = alloca i64
  %t4971 = alloca i64
  %t4974 = alloca i64
  %t4977 = alloca i64
  %t4980 = alloca i64
  %t4983 = alloca i64
  store i64 %a126, ptr %t4915
  store i64 %a127, ptr %t4916
  %r4917 = load i64, ptr %t4915
  store i64 %r4917, ptr %t4918
  %r4919 = load i64, ptr %t4918
  %r4920 = call i64 @rt_vec_obj(i64 %r4919)
  store i64 %r4920, ptr %t4921
  %r4922 = load i64, ptr %t4921
  store i64 %r4922, ptr %t4923
  %r4924 = load i64, ptr %t4916
  store i64 %r4924, ptr %t4925
  store i64 0, ptr %t4926
  %r4927 = load i64, ptr %t4925
  %r4928 = load i64, ptr %t4926
  %r4929 = icmp slt i64 %r4927, %r4928
  %r4930 = zext i1 %r4929 to i64
  store i64 %r4930, ptr %t4931
  %r4932 = load i64, ptr %t4931
  store i64 %r4932, ptr %t4933
  %r4934 = load i64, ptr %t4933
  %r4935 = icmp ne i64 %r4934, 0
  br i1 %r4935, label %L4937, label %L4936
L4936:
  %r4938 = load i64, ptr %t4916
  store i64 %r4938, ptr %t4939
  %r4940 = load i64, ptr %t4923
  store i64 %r4940, ptr %t4941
  %r4942 = load i64, ptr %t4941
  %r4943 = call i64 @rt_peek(i64 %r4942)
  store i64 %r4943, ptr %t4944
  %r4945 = load i64, ptr %t4939
  %r4946 = load i64, ptr %t4944
  %r4947 = icmp sge i64 %r4945, %r4946
  %r4948 = zext i1 %r4947 to i64
  store i64 %r4948, ptr %t4949
  %r4950 = load i64, ptr %t4949
  store i64 %r4950, ptr %t4933
  br label %L4937
L4937:
  %r4951 = load i64, ptr %t4933
  %r4952 = icmp ne i64 %r4951, 0
  store i64 zeroinitializer, ptr %t4953
  br i1 %r4952, label %L4954, label %L4956
L4954:
  %r4957 = load i64, ptr %t4923
  store i64 %r4957, ptr %t4958
  %r4959 = load i64, ptr %t4958
  %r4960 = call i64 @rt_peek(i64 %r4959)
  store i64 %r4960, ptr %t4961
  %r4962 = load i64, ptr %t4961
  %r4963 = call i64 @rt_oob(i64 %r4962)
  store i64 %r4963, ptr %t4964
  store i64 0, ptr %t4953
  br label %L4956
L4956:
  %r4965 = load i64, ptr %t4923
  store i64 %r4965, ptr %t4966
  %r4967 = load i64, ptr %t4966
  store i64 2, ptr %t4968
  %r4969 = load i64, ptr %t4968
  %r4970 = call i64 @rt_at(i64 %r4967,i64 %r4969)
  store i64 %r4970, ptr %t4971
  %r4972 = load i64, ptr %t4971
  %r4973 = call i64 @rt_peek(i64 %r4972)
  store i64 %r4973, ptr %t4974
  %r4975 = load i64, ptr %t4974
  %r4976 = load i64, ptr %t4916
  store i64 %r4976, ptr %t4977
  %r4978 = load i64, ptr %t4977
  %r4979 = call i64 @rt_at(i64 %r4975,i64 %r4978)
  store i64 %r4979, ptr %t4980
  %r4981 = load i64, ptr %t4980
  %r4982 = call i64 @rt_peek(i64 %r4981)
  store i64 %r4982, ptr %t4983
  %r4984 = load i64, ptr %t4983
  ret i64 %r4984
}
define i64 @rt_vec_set(i64 %a128,i64 %a129,i64 %a130) {
entry:
  %t4985 = alloca i64
  %t4986 = alloca i64
  %t4987 = alloca i64
  %t4989 = alloca i64
  %t4992 = alloca i64
  %t4994 = alloca i64
  %t4996 = alloca i64
  %t4997 = alloca i64
  %t5002 = alloca i64
  %t5004 = alloca i64
  %t5010 = alloca i64
  %t5012 = alloca i64
  %t5015 = alloca i64
  %t5020 = alloca i64
  %t5029 = alloca i64
  %t5032 = alloca i64
  %t5035 = alloca i64
  %t5024 = alloca i64
  %t5037 = alloca i64
  %t5039 = alloca i64
  %t5042 = alloca i64
  %t5045 = alloca i64
  %t5048 = alloca i64
  %t5051 = alloca i64
  %t5054 = alloca i64
  %t5057 = alloca i64
  %t5058 = alloca i64
  store i64 %a128, ptr %t4985
  store i64 %a129, ptr %t4986
  store i64 %a130, ptr %t4987
  %r4988 = load i64, ptr %t4985
  store i64 %r4988, ptr %t4989
  %r4990 = load i64, ptr %t4989
  %r4991 = call i64 @rt_vec_obj(i64 %r4990)
  store i64 %r4991, ptr %t4992
  %r4993 = load i64, ptr %t4992
  store i64 %r4993, ptr %t4994
  %r4995 = load i64, ptr %t4986
  store i64 %r4995, ptr %t4996
  store i64 0, ptr %t4997
  %r4998 = load i64, ptr %t4996
  %r4999 = load i64, ptr %t4997
  %r5000 = icmp slt i64 %r4998, %r4999
  %r5001 = zext i1 %r5000 to i64
  store i64 %r5001, ptr %t5002
  %r5003 = load i64, ptr %t5002
  store i64 %r5003, ptr %t5004
  %r5005 = load i64, ptr %t5004
  %r5006 = icmp ne i64 %r5005, 0
  br i1 %r5006, label %L5008, label %L5007
L5007:
  %r5009 = load i64, ptr %t4986
  store i64 %r5009, ptr %t5010
  %r5011 = load i64, ptr %t4994
  store i64 %r5011, ptr %t5012
  %r5013 = load i64, ptr %t5012
  %r5014 = call i64 @rt_peek(i64 %r5013)
  store i64 %r5014, ptr %t5015
  %r5016 = load i64, ptr %t5010
  %r5017 = load i64, ptr %t5015
  %r5018 = icmp sge i64 %r5016, %r5017
  %r5019 = zext i1 %r5018 to i64
  store i64 %r5019, ptr %t5020
  %r5021 = load i64, ptr %t5020
  store i64 %r5021, ptr %t5004
  br label %L5008
L5008:
  %r5022 = load i64, ptr %t5004
  %r5023 = icmp ne i64 %r5022, 0
  store i64 zeroinitializer, ptr %t5024
  br i1 %r5023, label %L5025, label %L5027
L5025:
  %r5028 = load i64, ptr %t4994
  store i64 %r5028, ptr %t5029
  %r5030 = load i64, ptr %t5029
  %r5031 = call i64 @rt_peek(i64 %r5030)
  store i64 %r5031, ptr %t5032
  %r5033 = load i64, ptr %t5032
  %r5034 = call i64 @rt_oob(i64 %r5033)
  store i64 %r5034, ptr %t5035
  store i64 0, ptr %t5024
  br label %L5027
L5027:
  %r5036 = load i64, ptr %t4994
  store i64 %r5036, ptr %t5037
  %r5038 = load i64, ptr %t5037
  store i64 2, ptr %t5039
  %r5040 = load i64, ptr %t5039
  %r5041 = call i64 @rt_at(i64 %r5038,i64 %r5040)
  store i64 %r5041, ptr %t5042
  %r5043 = load i64, ptr %t5042
  %r5044 = call i64 @rt_peek(i64 %r5043)
  store i64 %r5044, ptr %t5045
  %r5046 = load i64, ptr %t5045
  %r5047 = load i64, ptr %t4986
  store i64 %r5047, ptr %t5048
  %r5049 = load i64, ptr %t5048
  %r5050 = call i64 @rt_at(i64 %r5046,i64 %r5049)
  store i64 %r5050, ptr %t5051
  %r5052 = load i64, ptr %t5051
  %r5053 = load i64, ptr %t4987
  store i64 %r5053, ptr %t5054
  %r5055 = load i64, ptr %t5054
  %r5056 = call i64 @rt_poke(i64 %r5052,i64 %r5055)
  store i64 %r5056, ptr %t5057
  store i64 0, ptr %t5058
  %r5059 = load i64, ptr %t5058
  ret i64 %r5059
}
define i64 @rt_vec_pushk(i64 %a131,i64 %a132,i64 %a133) {
entry:
  %t5060 = alloca i64
  %t5061 = alloca i64
  %t5062 = alloca i64
  %t5064 = alloca i64
  %t5067 = alloca i64
  %t5069 = alloca i64
  %t5072 = alloca i64
  %t5075 = alloca i64
  %t5078 = alloca i64
  %t5080 = alloca i64
  %t5083 = alloca i64
  %t5086 = alloca i64
  store i64 %a131, ptr %t5060
  store i64 %a132, ptr %t5061
  store i64 %a133, ptr %t5062
  %r5063 = load i64, ptr %t5060
  store i64 %r5063, ptr %t5064
  %r5065 = load i64, ptr %t5064
  %r5066 = call i64 @rt_vec_obj(i64 %r5065)
  store i64 %r5066, ptr %t5067
  %r5068 = load i64, ptr %t5067
  store i64 3, ptr %t5069
  %r5070 = load i64, ptr %t5069
  %r5071 = call i64 @rt_at(i64 %r5068,i64 %r5070)
  store i64 %r5071, ptr %t5072
  %r5073 = load i64, ptr %t5072
  %r5074 = load i64, ptr %t5062
  store i64 %r5074, ptr %t5075
  %r5076 = load i64, ptr %t5075
  %r5077 = call i64 @rt_poke(i64 %r5073,i64 %r5076)
  store i64 %r5077, ptr %t5078
  %r5079 = load i64, ptr %t5060
  store i64 %r5079, ptr %t5080
  %r5081 = load i64, ptr %t5080
  %r5082 = load i64, ptr %t5061
  store i64 %r5082, ptr %t5083
  %r5084 = load i64, ptr %t5083
  %r5085 = call i64 @rt_vec_push(i64 %r5081,i64 %r5084)
  store i64 %r5085, ptr %t5086
  %r5087 = load i64, ptr %t5086
  ret i64 %r5087
}
define i64 @rt_vec_set_own(i64 %a134,i64 %a135,i64 %a136,i64 %a137) {
entry:
  %t5088 = alloca i64
  %t5089 = alloca i64
  %t5090 = alloca i64
  %t5091 = alloca i64
  %t5093 = alloca i64
  %t5096 = alloca i64
  %t5098 = alloca i64
  %t5100 = alloca i64
  %t5101 = alloca i64
  %t5106 = alloca i64
  %t5108 = alloca i64
  %t5114 = alloca i64
  %t5116 = alloca i64
  %t5119 = alloca i64
  %t5124 = alloca i64
  %t5133 = alloca i64
  %t5136 = alloca i64
  %t5139 = alloca i64
  %t5128 = alloca i64
  %t5141 = alloca i64
  %t5143 = alloca i64
  %t5146 = alloca i64
  %t5149 = alloca i64
  %t5152 = alloca i64
  %t5154 = alloca i64
  %t5156 = alloca i64
  %t5159 = alloca i64
  %t5162 = alloca i64
  %t5165 = alloca i64
  %t5168 = alloca i64
  %t5170 = alloca i64
  %t5172 = alloca i64
  %t5175 = alloca i64
  %t5183 = alloca i64
  %t5186 = alloca i64
  %t5189 = alloca i64
  %t5191 = alloca i64
  %t5194 = alloca i64
  %t5197 = alloca i64
  %t5200 = alloca i64
  %t5178 = alloca i64
  %t5201 = alloca i64
  store i64 %a134, ptr %t5088
  store i64 %a135, ptr %t5089
  store i64 %a136, ptr %t5090
  store i64 %a137, ptr %t5091
  %r5092 = load i64, ptr %t5088
  store i64 %r5092, ptr %t5093
  %r5094 = load i64, ptr %t5093
  %r5095 = call i64 @rt_vec_obj(i64 %r5094)
  store i64 %r5095, ptr %t5096
  %r5097 = load i64, ptr %t5096
  store i64 %r5097, ptr %t5098
  %r5099 = load i64, ptr %t5089
  store i64 %r5099, ptr %t5100
  store i64 0, ptr %t5101
  %r5102 = load i64, ptr %t5100
  %r5103 = load i64, ptr %t5101
  %r5104 = icmp slt i64 %r5102, %r5103
  %r5105 = zext i1 %r5104 to i64
  store i64 %r5105, ptr %t5106
  %r5107 = load i64, ptr %t5106
  store i64 %r5107, ptr %t5108
  %r5109 = load i64, ptr %t5108
  %r5110 = icmp ne i64 %r5109, 0
  br i1 %r5110, label %L5112, label %L5111
L5111:
  %r5113 = load i64, ptr %t5089
  store i64 %r5113, ptr %t5114
  %r5115 = load i64, ptr %t5098
  store i64 %r5115, ptr %t5116
  %r5117 = load i64, ptr %t5116
  %r5118 = call i64 @rt_peek(i64 %r5117)
  store i64 %r5118, ptr %t5119
  %r5120 = load i64, ptr %t5114
  %r5121 = load i64, ptr %t5119
  %r5122 = icmp sge i64 %r5120, %r5121
  %r5123 = zext i1 %r5122 to i64
  store i64 %r5123, ptr %t5124
  %r5125 = load i64, ptr %t5124
  store i64 %r5125, ptr %t5108
  br label %L5112
L5112:
  %r5126 = load i64, ptr %t5108
  %r5127 = icmp ne i64 %r5126, 0
  store i64 zeroinitializer, ptr %t5128
  br i1 %r5127, label %L5129, label %L5131
L5129:
  %r5132 = load i64, ptr %t5098
  store i64 %r5132, ptr %t5133
  %r5134 = load i64, ptr %t5133
  %r5135 = call i64 @rt_peek(i64 %r5134)
  store i64 %r5135, ptr %t5136
  %r5137 = load i64, ptr %t5136
  %r5138 = call i64 @rt_oob(i64 %r5137)
  store i64 %r5138, ptr %t5139
  store i64 0, ptr %t5128
  br label %L5131
L5131:
  %r5140 = load i64, ptr %t5098
  store i64 %r5140, ptr %t5141
  %r5142 = load i64, ptr %t5141
  store i64 3, ptr %t5143
  %r5144 = load i64, ptr %t5143
  %r5145 = call i64 @rt_at(i64 %r5142,i64 %r5144)
  store i64 %r5145, ptr %t5146
  %r5147 = load i64, ptr %t5146
  %r5148 = load i64, ptr %t5091
  store i64 %r5148, ptr %t5149
  %r5150 = load i64, ptr %t5149
  %r5151 = call i64 @rt_poke(i64 %r5147,i64 %r5150)
  store i64 %r5151, ptr %t5152
  %r5153 = load i64, ptr %t5098
  store i64 %r5153, ptr %t5154
  %r5155 = load i64, ptr %t5154
  store i64 2, ptr %t5156
  %r5157 = load i64, ptr %t5156
  %r5158 = call i64 @rt_at(i64 %r5155,i64 %r5157)
  store i64 %r5158, ptr %t5159
  %r5160 = load i64, ptr %t5159
  %r5161 = call i64 @rt_peek(i64 %r5160)
  store i64 %r5161, ptr %t5162
  %r5163 = load i64, ptr %t5162
  %r5164 = load i64, ptr %t5089
  store i64 %r5164, ptr %t5165
  %r5166 = load i64, ptr %t5165
  %r5167 = call i64 @rt_at(i64 %r5163,i64 %r5166)
  store i64 %r5167, ptr %t5168
  %r5169 = load i64, ptr %t5168
  store i64 %r5169, ptr %t5170
  %r5171 = load i64, ptr %t5091
  store i64 %r5171, ptr %t5172
  %r5173 = load i64, ptr %t5172
  %r5174 = call i64 @rt_plain(i64 %r5173)
  store i64 %r5174, ptr %t5175
  %r5176 = load i64, ptr %t5175
  %r5177 = icmp ne i64 %r5176, 0
  store i64 zeroinitializer, ptr %t5178
  br i1 %r5177, label %L5179, label %L5180
L5179:
  %r5182 = load i64, ptr %t5170
  store i64 %r5182, ptr %t5183
  %r5184 = load i64, ptr %t5183
  %r5185 = load i64, ptr %t5090
  store i64 %r5185, ptr %t5186
  %r5187 = load i64, ptr %t5186
  %r5188 = call i64 @rt_poke(i64 %r5184,i64 %r5187)
  store i64 %r5188, ptr %t5189
  store i64 0, ptr %t5178
  br label %L5181
L5180:
  %r5190 = load i64, ptr %t5170
  store i64 %r5190, ptr %t5191
  %r5192 = load i64, ptr %t5191
  %r5193 = load i64, ptr %t5090
  store i64 %r5193, ptr %t5194
  %r5195 = load i64, ptr %t5194
  %r5196 = load i64, ptr %t5091
  store i64 %r5196, ptr %t5197
  %r5198 = load i64, ptr %t5197
  %r5199 = call i64 @rt_vec_replace(i64 %r5192,i64 %r5195,i64 %r5198)
  store i64 %r5199, ptr %t5200
  store i64 0, ptr %t5178
  br label %L5181
L5181:
  store i64 0, ptr %t5201
  %r5202 = load i64, ptr %t5201
  ret i64 %r5202
}
define i64 @rt_vec_replace(i64 %a138,i64 %a139,i64 %a140) {
entry:
  %t5203 = alloca i64
  %t5204 = alloca i64
  %t5205 = alloca i64
  %t5207 = alloca i64
  %t5210 = alloca i64
  %t5212 = alloca i64
  %t5214 = alloca i64
  %t5217 = alloca i64
  %t5220 = alloca i64
  %t5222 = alloca i64
  %t5225 = alloca i64
  %t5228 = alloca i64
  store i64 %a138, ptr %t5203
  store i64 %a139, ptr %t5204
  store i64 %a140, ptr %t5205
  %r5206 = load i64, ptr %t5203
  store i64 %r5206, ptr %t5207
  %r5208 = load i64, ptr %t5207
  %r5209 = call i64 @rt_peek(i64 %r5208)
  store i64 %r5209, ptr %t5210
  %r5211 = load i64, ptr %t5210
  store i64 %r5211, ptr %t5212
  %r5213 = load i64, ptr %t5203
  store i64 %r5213, ptr %t5214
  %r5215 = load i64, ptr %t5214
  %r5216 = load i64, ptr %t5204
  store i64 %r5216, ptr %t5217
  %r5218 = load i64, ptr %t5217
  %r5219 = call i64 @rt_poke(i64 %r5215,i64 %r5218)
  store i64 %r5219, ptr %t5220
  %r5221 = load i64, ptr %t5205
  store i64 %r5221, ptr %t5222
  %r5223 = load i64, ptr %t5222
  %r5224 = load i64, ptr %t5212
  store i64 %r5224, ptr %t5225
  %r5226 = load i64, ptr %t5225
  %r5227 = call i64 @rt_vec_drop_elem(i64 %r5223,i64 %r5226)
  store i64 %r5227, ptr %t5228
  ret i64 0
}
define i64 @rt_vec_repeat(i64 %a141,i64 %a142,i64 %a143,i64 %a144) {
entry:
  %t5229 = alloca i64
  %t5230 = alloca i64
  %t5231 = alloca i64
  %t5232 = alloca i64
  %t5234 = alloca i64
  %t5235 = alloca i64
  %t5240 = alloca i64
  %t5248 = alloca i64
  %t5251 = alloca i64
  %t5254 = alloca i64
  %t5255 = alloca i64
  %t5243 = alloca i64
  %t5259 = alloca i64
  %t5262 = alloca i64
  %t5265 = alloca i64
  %t5268 = alloca i64
  %t5270 = alloca i64
  %t5273 = alloca i64
  %t5275 = alloca i64
  %t5281 = alloca i64
  %t5282 = alloca i64
  %t5287 = alloca i64
  %t5296 = alloca i64
  %t5299 = alloca i64
  %t5301 = alloca i64
  %t5303 = alloca i64
  %t5306 = alloca i64
  %t5308 = alloca i64
  %t5310 = alloca i64
  %t5311 = alloca i64
  %t5315 = alloca i64
  %t5317 = alloca i64
  %t5318 = alloca i64
  %t5322 = alloca i64
  %t5324 = alloca i64
  %t5328 = alloca i64
  %t5333 = alloca i64
  %t5341 = alloca i64
  %t5336 = alloca i64
  %t5343 = alloca i64
  %t5345 = alloca i64
  %t5349 = alloca i64
  %t5350 = alloca i64
  %t5354 = alloca i64
  %t5356 = alloca i64
  %t5358 = alloca i64
  %t5361 = alloca i64
  %t5364 = alloca i64
  %t5366 = alloca i64
  %t5368 = alloca i64
  %t5371 = alloca i64
  %t5374 = alloca i64
  %t5376 = alloca i64
  %t5378 = alloca i64
  %t5380 = alloca i64
  %t5385 = alloca i64
  %t5387 = alloca i64
  %t5392 = alloca i64
  %t5396 = alloca i64
  %t5399 = alloca i64
  %t5402 = alloca i64
  %t5405 = alloca i64
  %t5408 = alloca i64
  %t5409 = alloca i64
  %t5413 = alloca i64
  %t5416 = alloca i64
  %t5419 = alloca i64
  %t5422 = alloca i64
  %t5423 = alloca i64
  %t5291 = alloca i64
  %t5426 = alloca i64
  %t5428 = alloca i64
  %t5433 = alloca i64
  %t5435 = alloca i64
  %t5440 = alloca i64
  %t5444 = alloca i64
  %t5447 = alloca i64
  %t5450 = alloca i64
  %t5453 = alloca i64
  %t5456 = alloca i64
  %t5457 = alloca i64
  %t5461 = alloca i64
  %t5463 = alloca i64
  store i64 %a141, ptr %t5229
  store i64 %a142, ptr %t5230
  store i64 %a143, ptr %t5231
  store i64 %a144, ptr %t5232
  %r5233 = load i64, ptr %t5232
  store i64 %r5233, ptr %t5234
  store i64 0, ptr %t5235
  %r5236 = load i64, ptr %t5234
  %r5237 = load i64, ptr %t5235
  %r5238 = icmp sle i64 %r5236, %r5237
  %r5239 = zext i1 %r5238 to i64
  store i64 %r5239, ptr %t5240
  %r5241 = load i64, ptr %t5240
  %r5242 = icmp ne i64 %r5241, 0
  store i64 zeroinitializer, ptr %t5243
  br i1 %r5242, label %L5244, label %L5246
L5244:
  %r5247 = load i64, ptr %t5231
  store i64 %r5247, ptr %t5248
  %r5249 = load i64, ptr %t5248
  %r5250 = load i64, ptr %t5230
  store i64 %r5250, ptr %t5251
  %r5252 = load i64, ptr %t5251
  %r5253 = call i64 @rt_vec_drop_elem(i64 %r5249,i64 %r5252)
  store i64 %r5253, ptr %t5254
  store i64 0, ptr %t5255
  %r5256 = load i64, ptr %t5255
  ret i64 %r5256
L5257:
  store i64 0, ptr %t5243
  br label %L5246
L5246:
  %r5258 = load i64, ptr %t5229
  store i64 %r5258, ptr %t5259
  %r5260 = load i64, ptr %t5259
  %r5261 = load i64, ptr %t5230
  store i64 %r5261, ptr %t5262
  %r5263 = load i64, ptr %t5262
  %r5264 = load i64, ptr %t5231
  store i64 %r5264, ptr %t5265
  %r5266 = load i64, ptr %t5265
  %r5267 = call i64 @rt_vec_pushk(i64 %r5260,i64 %r5263,i64 %r5266)
  store i64 %r5267, ptr %t5268
  %r5269 = load i64, ptr %t5231
  store i64 %r5269, ptr %t5270
  %r5271 = load i64, ptr %t5270
  %r5272 = call i64 @rt_plain(i64 %r5271)
  store i64 %r5272, ptr %t5273
  %r5274 = load i64, ptr %t5273
  store i64 %r5274, ptr %t5275
  %r5276 = load i64, ptr %t5275
  %r5277 = icmp ne i64 %r5276, 0
  br i1 %r5277, label %L5278, label %L5279
L5278:
  %r5280 = load i64, ptr %t5232
  store i64 %r5280, ptr %t5281
  store i64 1, ptr %t5282
  %r5283 = load i64, ptr %t5281
  %r5284 = load i64, ptr %t5282
  %r5285 = icmp sgt i64 %r5283, %r5284
  %r5286 = zext i1 %r5285 to i64
  store i64 %r5286, ptr %t5287
  %r5288 = load i64, ptr %t5287
  store i64 %r5288, ptr %t5275
  br label %L5279
L5279:
  %r5289 = load i64, ptr %t5275
  %r5290 = icmp ne i64 %r5289, 0
  store i64 zeroinitializer, ptr %t5291
  br i1 %r5290, label %L5292, label %L5294
L5292:
  %r5295 = load i64, ptr %t5229
  store i64 %r5295, ptr %t5296
  %r5297 = load i64, ptr %t5296
  %r5298 = call i64 @rt_vec_obj(i64 %r5297)
  store i64 %r5298, ptr %t5299
  %r5300 = load i64, ptr %t5299
  store i64 %r5300, ptr %t5301
  %r5302 = load i64, ptr %t5301
  store i64 %r5302, ptr %t5303
  %r5304 = load i64, ptr %t5303
  %r5305 = call i64 @rt_peek(i64 %r5304)
  store i64 %r5305, ptr %t5306
  %r5307 = load i64, ptr %t5306
  store i64 %r5307, ptr %t5308
  %r5309 = load i64, ptr %t5232
  store i64 %r5309, ptr %t5310
  store i64 1, ptr %t5311
  %r5312 = load i64, ptr %t5310
  %r5313 = load i64, ptr %t5311
  %r5314 = call i64 @rt_wsub(i64 %r5312, i64 %r5313, i64 7)
  store i64 %r5314, ptr %t5315
  %r5316 = call i64 @rt_max_word()
  store i64 %r5316, ptr %t5317
  store i64 8, ptr %t5318
  %r5319 = load i64, ptr %t5317
  %r5320 = load i64, ptr %t5318
  %r5321 = call i64 @rt_wquotient(i64 %r5319, i64 %r5320, i64 7)
  store i64 %r5321, ptr %t5322
  %r5323 = load i64, ptr %t5308
  store i64 %r5323, ptr %t5324
  %r5325 = load i64, ptr %t5322
  %r5326 = load i64, ptr %t5324
  %r5327 = call i64 @rt_wsub(i64 %r5325, i64 %r5326, i64 7)
  store i64 %r5327, ptr %t5328
  %r5329 = load i64, ptr %t5315
  %r5330 = load i64, ptr %t5328
  %r5331 = icmp sgt i64 %r5329, %r5330
  %r5332 = zext i1 %r5331 to i64
  store i64 %r5332, ptr %t5333
  %r5334 = load i64, ptr %t5333
  %r5335 = icmp ne i64 %r5334, 0
  store i64 zeroinitializer, ptr %t5336
  br i1 %r5335, label %L5337, label %L5339
L5337:
  %r5340 = call i64 @rt_sv_fail()
  store i64 %r5340, ptr %t5341
  store i64 0, ptr %t5336
  br label %L5339
L5339:
  %r5342 = load i64, ptr %t5308
  store i64 %r5342, ptr %t5343
  %r5344 = load i64, ptr %t5232
  store i64 %r5344, ptr %t5345
  %r5346 = load i64, ptr %t5343
  %r5347 = load i64, ptr %t5345
  %r5348 = call i64 @rt_wadd(i64 %r5346, i64 %r5347, i64 7)
  store i64 %r5348, ptr %t5349
  store i64 1, ptr %t5350
  %r5351 = load i64, ptr %t5349
  %r5352 = load i64, ptr %t5350
  %r5353 = call i64 @rt_wsub(i64 %r5351, i64 %r5352, i64 7)
  store i64 %r5353, ptr %t5354
  %r5355 = load i64, ptr %t5354
  store i64 %r5355, ptr %t5356
  %r5357 = load i64, ptr %t5301
  store i64 %r5357, ptr %t5358
  %r5359 = load i64, ptr %t5358
  %r5360 = load i64, ptr %t5356
  store i64 %r5360, ptr %t5361
  %r5362 = load i64, ptr %t5361
  %r5363 = call i64 @rt_vec_room(i64 %r5359,i64 %r5362)
  store i64 %r5363, ptr %t5364
  %r5365 = load i64, ptr %t5301
  store i64 %r5365, ptr %t5366
  %r5367 = load i64, ptr %t5366
  store i64 2, ptr %t5368
  %r5369 = load i64, ptr %t5368
  %r5370 = call i64 @rt_at(i64 %r5367,i64 %r5369)
  store i64 %r5370, ptr %t5371
  %r5372 = load i64, ptr %t5371
  %r5373 = call i64 @rt_peek(i64 %r5372)
  store i64 %r5373, ptr %t5374
  %r5375 = load i64, ptr %t5374
  store i64 %r5375, ptr %t5376
  %r5377 = load i64, ptr %t5308
  store i64 %r5377, ptr %t5378
  %r5379 = load i64, ptr %t5378
  store i64 %r5379, ptr %t5380
  br label %L5381
L5381:
  %r5384 = load i64, ptr %t5380
  store i64 %r5384, ptr %t5385
  %r5386 = load i64, ptr %t5356
  store i64 %r5386, ptr %t5387
  %r5388 = load i64, ptr %t5385
  %r5389 = load i64, ptr %t5387
  %r5390 = icmp slt i64 %r5388, %r5389
  %r5391 = zext i1 %r5390 to i64
  store i64 %r5391, ptr %t5392
  %r5393 = load i64, ptr %t5392
  %r5394 = icmp ne i64 %r5393, 0
  br i1 %r5394, label %L5382, label %L5383
L5382:
  %r5395 = load i64, ptr %t5376
  store i64 %r5395, ptr %t5396
  %r5397 = load i64, ptr %t5396
  %r5398 = load i64, ptr %t5380
  store i64 %r5398, ptr %t5399
  %r5400 = load i64, ptr %t5399
  %r5401 = call i64 @rt_at(i64 %r5397,i64 %r5400)
  store i64 %r5401, ptr %t5402
  %r5403 = load i64, ptr %t5402
  %r5404 = load i64, ptr %t5230
  store i64 %r5404, ptr %t5405
  %r5406 = load i64, ptr %t5405
  %r5407 = call i64 @rt_poke(i64 %r5403,i64 %r5406)
  store i64 %r5407, ptr %t5408
  store i64 1, ptr %t5409
  %r5410 = load i64, ptr %t5380
  %r5411 = load i64, ptr %t5409
  %r5412 = call i64 @rt_wadd(i64 %r5410, i64 %r5411, i64 7)
  store i64 %r5412, ptr %t5413
  %r5414 = load i64, ptr %t5413
  store i64 %r5414, ptr %t5380
  br label %L5381
L5383:
  %r5415 = load i64, ptr %t5301
  store i64 %r5415, ptr %t5416
  %r5417 = load i64, ptr %t5416
  %r5418 = load i64, ptr %t5356
  store i64 %r5418, ptr %t5419
  %r5420 = load i64, ptr %t5419
  %r5421 = call i64 @rt_poke(i64 %r5417,i64 %r5420)
  store i64 %r5421, ptr %t5422
  store i64 0, ptr %t5423
  %r5424 = load i64, ptr %t5423
  ret i64 %r5424
L5425:
  store i64 0, ptr %t5291
  br label %L5294
L5294:
  store i64 1, ptr %t5426
  %r5427 = load i64, ptr %t5426
  store i64 %r5427, ptr %t5428
  br label %L5429
L5429:
  %r5432 = load i64, ptr %t5428
  store i64 %r5432, ptr %t5433
  %r5434 = load i64, ptr %t5232
  store i64 %r5434, ptr %t5435
  %r5436 = load i64, ptr %t5433
  %r5437 = load i64, ptr %t5435
  %r5438 = icmp slt i64 %r5436, %r5437
  %r5439 = zext i1 %r5438 to i64
  store i64 %r5439, ptr %t5440
  %r5441 = load i64, ptr %t5440
  %r5442 = icmp ne i64 %r5441, 0
  br i1 %r5442, label %L5430, label %L5431
L5430:
  %r5443 = load i64, ptr %t5229
  store i64 %r5443, ptr %t5444
  %r5445 = load i64, ptr %t5444
  %r5446 = load i64, ptr %t5231
  store i64 %r5446, ptr %t5447
  %r5448 = load i64, ptr %t5447
  %r5449 = load i64, ptr %t5230
  store i64 %r5449, ptr %t5450
  %r5451 = load i64, ptr %t5450
  %r5452 = call i64 @rt_vec_copy_elem(i64 %r5448,i64 %r5451)
  store i64 %r5452, ptr %t5453
  %r5454 = load i64, ptr %t5453
  %r5455 = call i64 @rt_vec_push(i64 %r5445,i64 %r5454)
  store i64 %r5455, ptr %t5456
  store i64 1, ptr %t5457
  %r5458 = load i64, ptr %t5428
  %r5459 = load i64, ptr %t5457
  %r5460 = call i64 @rt_wadd(i64 %r5458, i64 %r5459, i64 7)
  store i64 %r5460, ptr %t5461
  %r5462 = load i64, ptr %t5461
  store i64 %r5462, ptr %t5428
  br label %L5429
L5431:
  store i64 0, ptr %t5463
  %r5464 = load i64, ptr %t5463
  ret i64 %r5464
}
define i64 @rt_vec_equal(i64 %a145,i64 %a146) {
entry:
  %t5465 = alloca i64
  %t5466 = alloca i64
  %t5468 = alloca i64
  %t5471 = alloca i64
  %t5473 = alloca i64
  %t5475 = alloca i64
  %t5478 = alloca i64
  %t5480 = alloca i64
  %t5482 = alloca i64
  %t5485 = alloca i64
  %t5487 = alloca i64
  %t5489 = alloca i64
  %t5491 = alloca i64
  %t5494 = alloca i64
  %t5499 = alloca i64
  %t5506 = alloca i64
  %t5502 = alloca i64
  %t5510 = alloca i64
  %t5512 = alloca i64
  %t5515 = alloca i64
  %t5518 = alloca i64
  %t5520 = alloca i64
  %t5521 = alloca i64
  %t5523 = alloca i64
  %t5528 = alloca i64
  %t5530 = alloca i64
  %t5535 = alloca i64
  %t5539 = alloca i64
  %t5542 = alloca i64
  %t5544 = alloca i64
  %t5547 = alloca i64
  %t5550 = alloca i64
  %t5553 = alloca i64
  %t5556 = alloca i64
  %t5559 = alloca i64
  %t5561 = alloca i64
  %t5563 = alloca i64
  %t5566 = alloca i64
  %t5568 = alloca i64
  %t5571 = alloca i64
  %t5574 = alloca i64
  %t5577 = alloca i64
  %t5580 = alloca i64
  %t5583 = alloca i64
  %t5585 = alloca i64
  %t5587 = alloca i64
  %t5588 = alloca i64
  %t5593 = alloca i64
  %t5601 = alloca i64
  %t5604 = alloca i64
  %t5607 = alloca i64
  %t5608 = alloca i64
  %t5613 = alloca i64
  %t5620 = alloca i64
  %t5616 = alloca i64
  %t5625 = alloca i64
  %t5627 = alloca i64
  %t5632 = alloca i64
  %t5639 = alloca i64
  %t5635 = alloca i64
  %t5596 = alloca i64
  %t5643 = alloca i64
  %t5647 = alloca i64
  %t5649 = alloca i64
  store i64 %a145, ptr %t5465
  store i64 %a146, ptr %t5466
  %r5467 = load i64, ptr %t5465
  store i64 %r5467, ptr %t5468
  %r5469 = load i64, ptr %t5468
  %r5470 = call i64 @rt_vec_obj(i64 %r5469)
  store i64 %r5470, ptr %t5471
  %r5472 = load i64, ptr %t5471
  store i64 %r5472, ptr %t5473
  %r5474 = load i64, ptr %t5466
  store i64 %r5474, ptr %t5475
  %r5476 = load i64, ptr %t5475
  %r5477 = call i64 @rt_vec_obj(i64 %r5476)
  store i64 %r5477, ptr %t5478
  %r5479 = load i64, ptr %t5478
  store i64 %r5479, ptr %t5480
  %r5481 = load i64, ptr %t5473
  store i64 %r5481, ptr %t5482
  %r5483 = load i64, ptr %t5482
  %r5484 = call i64 @rt_peek(i64 %r5483)
  store i64 %r5484, ptr %t5485
  %r5486 = load i64, ptr %t5485
  store i64 %r5486, ptr %t5487
  %r5488 = load i64, ptr %t5487
  store i64 %r5488, ptr %t5489
  %r5490 = load i64, ptr %t5480
  store i64 %r5490, ptr %t5491
  %r5492 = load i64, ptr %t5491
  %r5493 = call i64 @rt_peek(i64 %r5492)
  store i64 %r5493, ptr %t5494
  %r5495 = load i64, ptr %t5489
  %r5496 = load i64, ptr %t5494
  %r5497 = icmp ne i64 %r5495, %r5496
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
  %r5509 = load i64, ptr %t5473
  store i64 %r5509, ptr %t5510
  %r5511 = load i64, ptr %t5510
  store i64 3, ptr %t5512
  %r5513 = load i64, ptr %t5512
  %r5514 = call i64 @rt_at(i64 %r5511,i64 %r5513)
  store i64 %r5514, ptr %t5515
  %r5516 = load i64, ptr %t5515
  %r5517 = call i64 @rt_peek(i64 %r5516)
  store i64 %r5517, ptr %t5518
  %r5519 = load i64, ptr %t5518
  store i64 %r5519, ptr %t5520
  store i64 0, ptr %t5521
  %r5522 = load i64, ptr %t5521
  store i64 %r5522, ptr %t5523
  br label %L5524
L5524:
  %r5527 = load i64, ptr %t5523
  store i64 %r5527, ptr %t5528
  %r5529 = load i64, ptr %t5487
  store i64 %r5529, ptr %t5530
  %r5531 = load i64, ptr %t5528
  %r5532 = load i64, ptr %t5530
  %r5533 = icmp slt i64 %r5531, %r5532
  %r5534 = zext i1 %r5533 to i64
  store i64 %r5534, ptr %t5535
  %r5536 = load i64, ptr %t5535
  %r5537 = icmp ne i64 %r5536, 0
  br i1 %r5537, label %L5525, label %L5526
L5525:
  %r5538 = load i64, ptr %t5465
  store i64 %r5538, ptr %t5539
  %r5540 = load i64, ptr %t5539
  %r5541 = call i64 @rt_v_slot(i64 %r5540)
  store i64 %r5541, ptr %t5542
  %r5543 = load i64, ptr %t5542
  store i64 2, ptr %t5544
  %r5545 = load i64, ptr %t5544
  %r5546 = call i64 @rt_at(i64 %r5543,i64 %r5545)
  store i64 %r5546, ptr %t5547
  %r5548 = load i64, ptr %t5547
  %r5549 = call i64 @rt_peek(i64 %r5548)
  store i64 %r5549, ptr %t5550
  %r5551 = load i64, ptr %t5550
  %r5552 = load i64, ptr %t5523
  store i64 %r5552, ptr %t5553
  %r5554 = load i64, ptr %t5553
  %r5555 = call i64 @rt_at(i64 %r5551,i64 %r5554)
  store i64 %r5555, ptr %t5556
  %r5557 = load i64, ptr %t5556
  %r5558 = call i64 @rt_peek(i64 %r5557)
  store i64 %r5558, ptr %t5559
  %r5560 = load i64, ptr %t5559
  store i64 %r5560, ptr %t5561
  %r5562 = load i64, ptr %t5466
  store i64 %r5562, ptr %t5563
  %r5564 = load i64, ptr %t5563
  %r5565 = call i64 @rt_v_slot(i64 %r5564)
  store i64 %r5565, ptr %t5566
  %r5567 = load i64, ptr %t5566
  store i64 2, ptr %t5568
  %r5569 = load i64, ptr %t5568
  %r5570 = call i64 @rt_at(i64 %r5567,i64 %r5569)
  store i64 %r5570, ptr %t5571
  %r5572 = load i64, ptr %t5571
  %r5573 = call i64 @rt_peek(i64 %r5572)
  store i64 %r5573, ptr %t5574
  %r5575 = load i64, ptr %t5574
  %r5576 = load i64, ptr %t5523
  store i64 %r5576, ptr %t5577
  %r5578 = load i64, ptr %t5577
  %r5579 = call i64 @rt_at(i64 %r5575,i64 %r5578)
  store i64 %r5579, ptr %t5580
  %r5581 = load i64, ptr %t5580
  %r5582 = call i64 @rt_peek(i64 %r5581)
  store i64 %r5582, ptr %t5583
  %r5584 = load i64, ptr %t5583
  store i64 %r5584, ptr %t5585
  %r5586 = load i64, ptr %t5520
  store i64 %r5586, ptr %t5587
  store i64 1000000, ptr %t5588
  %r5589 = load i64, ptr %t5587
  %r5590 = load i64, ptr %t5588
  %r5591 = icmp sge i64 %r5589, %r5590
  %r5592 = zext i1 %r5591 to i64
  store i64 %r5592, ptr %t5593
  %r5594 = load i64, ptr %t5593
  %r5595 = icmp ne i64 %r5594, 0
  store i64 zeroinitializer, ptr %t5596
  br i1 %r5595, label %L5597, label %L5598
L5597:
  %r5600 = load i64, ptr %t5561
  store i64 %r5600, ptr %t5601
  %r5602 = load i64, ptr %t5601
  %r5603 = load i64, ptr %t5585
  store i64 %r5603, ptr %t5604
  %r5605 = load i64, ptr %t5604
  %r5606 = call i64 @rt_vec_equal(i64 %r5602,i64 %r5605)
  store i64 %r5606, ptr %t5607
  store i64 0, ptr %t5608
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
  store i64 0, ptr %t5620
  %r5621 = load i64, ptr %t5620
  ret i64 %r5621
L5622:
  store i64 0, ptr %t5616
  br label %L5619
L5619:
  %r5623 = load i64, ptr %t5616
  store i64 %r5623, ptr %t5596
  br label %L5599
L5598:
  %r5624 = load i64, ptr %t5561
  store i64 %r5624, ptr %t5625
  %r5626 = load i64, ptr %t5585
  store i64 %r5626, ptr %t5627
  %r5628 = load i64, ptr %t5625
  %r5629 = load i64, ptr %t5627
  %r5630 = icmp ne i64 %r5628, %r5629
  %r5631 = zext i1 %r5630 to i64
  store i64 %r5631, ptr %t5632
  %r5633 = load i64, ptr %t5632
  %r5634 = icmp ne i64 %r5633, 0
  store i64 zeroinitializer, ptr %t5635
  br i1 %r5634, label %L5636, label %L5638
L5636:
  store i64 0, ptr %t5639
  %r5640 = load i64, ptr %t5639
  ret i64 %r5640
L5641:
  store i64 0, ptr %t5635
  br label %L5638
L5638:
  %r5642 = load i64, ptr %t5635
  store i64 %r5642, ptr %t5596
  br label %L5599
L5599:
  store i64 1, ptr %t5643
  %r5644 = load i64, ptr %t5523
  %r5645 = load i64, ptr %t5643
  %r5646 = call i64 @rt_wadd(i64 %r5644, i64 %r5645, i64 7)
  store i64 %r5646, ptr %t5647
  %r5648 = load i64, ptr %t5647
  store i64 %r5648, ptr %t5523
  br label %L5524
L5526:
  store i64 1, ptr %t5649
  %r5650 = load i64, ptr %t5649
  ret i64 %r5650
}
define i64 @rt_vec_pop(i64 %a147) {
entry:
  %t5651 = alloca i64
  %t5653 = alloca i64
  %t5656 = alloca i64
  %t5658 = alloca i64
  %t5660 = alloca i64
  %t5663 = alloca i64
  %t5665 = alloca i64
  %t5667 = alloca i64
  %t5668 = alloca i64
  %t5673 = alloca i64
  %t5681 = alloca i64
  %t5683 = alloca i64
  %t5685 = alloca i64
  %t5676 = alloca i64
  %t5687 = alloca i64
  %t5690 = alloca i64
  %t5691 = alloca i64
  %t5695 = alloca i64
  %t5698 = alloca i64
  %t5700 = alloca i64
  %t5702 = alloca i64
  %t5705 = alloca i64
  %t5708 = alloca i64
  %t5711 = alloca i64
  %t5712 = alloca i64
  %t5716 = alloca i64
  %t5719 = alloca i64
  %t5722 = alloca i64
  store i64 %a147, ptr %t5651
  %r5652 = load i64, ptr %t5651
  store i64 %r5652, ptr %t5653
  %r5654 = load i64, ptr %t5653
  %r5655 = call i64 @rt_vec_obj(i64 %r5654)
  store i64 %r5655, ptr %t5656
  %r5657 = load i64, ptr %t5656
  store i64 %r5657, ptr %t5658
  %r5659 = load i64, ptr %t5658
  store i64 %r5659, ptr %t5660
  %r5661 = load i64, ptr %t5660
  %r5662 = call i64 @rt_peek(i64 %r5661)
  store i64 %r5662, ptr %t5663
  %r5664 = load i64, ptr %t5663
  store i64 %r5664, ptr %t5665
  %r5666 = load i64, ptr %t5665
  store i64 %r5666, ptr %t5667
  store i64 0, ptr %t5668
  %r5669 = load i64, ptr %t5667
  %r5670 = load i64, ptr %t5668
  %r5671 = icmp sle i64 %r5669, %r5670
  %r5672 = zext i1 %r5671 to i64
  store i64 %r5672, ptr %t5673
  %r5674 = load i64, ptr %t5673
  %r5675 = icmp ne i64 %r5674, 0
  store i64 zeroinitializer, ptr %t5676
  br i1 %r5675, label %L5677, label %L5679
L5677:
  %r5680 = call i64 @rt_m_prefix()
  store i64 %r5680, ptr %t5681
  %r5682 = call i64 @rt_m_pop()
  store i64 %r5682, ptr %t5683
  %r5684 = call i64 @rt_die()
  store i64 %r5684, ptr %t5685
  store i64 0, ptr %t5676
  br label %L5679
L5679:
  %r5686 = load i64, ptr %t5658
  store i64 %r5686, ptr %t5687
  %r5688 = load i64, ptr %t5687
  %r5689 = load i64, ptr %t5665
  store i64 %r5689, ptr %t5690
  store i64 1, ptr %t5691
  %r5692 = load i64, ptr %t5690
  %r5693 = load i64, ptr %t5691
  %r5694 = call i64 @rt_wsub(i64 %r5692, i64 %r5693, i64 7)
  store i64 %r5694, ptr %t5695
  %r5696 = load i64, ptr %t5695
  %r5697 = call i64 @rt_poke(i64 %r5688,i64 %r5696)
  store i64 %r5697, ptr %t5698
  %r5699 = load i64, ptr %t5658
  store i64 %r5699, ptr %t5700
  %r5701 = load i64, ptr %t5700
  store i64 2, ptr %t5702
  %r5703 = load i64, ptr %t5702
  %r5704 = call i64 @rt_at(i64 %r5701,i64 %r5703)
  store i64 %r5704, ptr %t5705
  %r5706 = load i64, ptr %t5705
  %r5707 = call i64 @rt_peek(i64 %r5706)
  store i64 %r5707, ptr %t5708
  %r5709 = load i64, ptr %t5708
  %r5710 = load i64, ptr %t5665
  store i64 %r5710, ptr %t5711
  store i64 1, ptr %t5712
  %r5713 = load i64, ptr %t5711
  %r5714 = load i64, ptr %t5712
  %r5715 = call i64 @rt_wsub(i64 %r5713, i64 %r5714, i64 7)
  store i64 %r5715, ptr %t5716
  %r5717 = load i64, ptr %t5716
  %r5718 = call i64 @rt_at(i64 %r5709,i64 %r5717)
  store i64 %r5718, ptr %t5719
  %r5720 = load i64, ptr %t5719
  %r5721 = call i64 @rt_peek(i64 %r5720)
  store i64 %r5721, ptr %t5722
  %r5723 = load i64, ptr %t5722
  ret i64 %r5723
}
define i64 @rt_vec_slice(i64 %a148,i64 %a149,i64 %a150) {
entry:
  %t5724 = alloca i64
  %t5725 = alloca i64
  %t5726 = alloca i64
  %t5728 = alloca i64
  %t5731 = alloca i64
  %t5734 = alloca i64
  %t5736 = alloca i64
  %t5738 = alloca i64
  %t5739 = alloca i64
  %t5744 = alloca i64
  %t5746 = alloca i64
  %t5752 = alloca i64
  %t5754 = alloca i64
  %t5759 = alloca i64
  %t5762 = alloca i64
  %t5768 = alloca i64
  %t5770 = alloca i64
  %t5775 = alloca i64
  %t5784 = alloca i64
  %t5786 = alloca i64
  %t5788 = alloca i64
  %t5779 = alloca i64
  %t5790 = alloca i64
  %t5793 = alloca i64
  %t5795 = alloca i64
  %t5798 = alloca i64
  %t5801 = alloca i64
  %t5803 = alloca i64
  %t5805 = alloca i64
  %t5807 = alloca i64
  %t5809 = alloca i64
  %t5812 = alloca i64
  %t5814 = alloca i64
  %t5817 = alloca i64
  %t5820 = alloca i64
  %t5823 = alloca i64
  %t5825 = alloca i64
  %t5827 = alloca i64
  %t5832 = alloca i64
  %t5840 = alloca i64
  %t5842 = alloca i64
  %t5846 = alloca i64
  %t5848 = alloca i64
  %t5849 = alloca i64
  %t5853 = alloca i64
  %t5858 = alloca i64
  %t5866 = alloca i64
  %t5861 = alloca i64
  %t5868 = alloca i64
  %t5870 = alloca i64
  %t5874 = alloca i64
  %t5875 = alloca i64
  %t5879 = alloca i64
  %t5883 = alloca i64
  %t5885 = alloca i64
  %t5887 = alloca i64
  %t5888 = alloca i64
  %t5893 = alloca i64
  %t5901 = alloca i64
  %t5896 = alloca i64
  %t5903 = alloca i64
  %t5906 = alloca i64
  %t5908 = alloca i64
  %t5911 = alloca i64
  %t5914 = alloca i64
  %t5917 = alloca i64
  %t5919 = alloca i64
  %t5922 = alloca i64
  %t5924 = alloca i64
  %t5927 = alloca i64
  %t5930 = alloca i64
  %t5932 = alloca i64
  %t5936 = alloca i64
  %t5939 = alloca i64
  %t5941 = alloca i64
  %t5943 = alloca i64
  %t5945 = alloca i64
  %t5948 = alloca i64
  %t5956 = alloca i64
  %t5959 = alloca i64
  %t5962 = alloca i64
  %t5964 = alloca i64
  %t5967 = alloca i64
  %t5970 = alloca i64
  %t5973 = alloca i64
  %t5976 = alloca i64
  %t5979 = alloca i64
  %t5981 = alloca i64
  %t5985 = alloca i64
  %t5986 = alloca i64
  %t5990 = alloca i64
  %t5996 = alloca i64
  %t5998 = alloca i64
  %t6001 = alloca i64
  %t6004 = alloca i64
  %t6006 = alloca i64
  %t6010 = alloca i64
  %t6013 = alloca i64
  %t6015 = alloca i64
  %t5951 = alloca i64
  %t6021 = alloca i64
  %t6023 = alloca i64
  %t6028 = alloca i64
  %t6032 = alloca i64
  %t6035 = alloca i64
  %t6038 = alloca i64
  %t6040 = alloca i64
  %t6043 = alloca i64
  %t6046 = alloca i64
  %t6049 = alloca i64
  %t6052 = alloca i64
  %t6055 = alloca i64
  %t6058 = alloca i64
  %t6060 = alloca i64
  %t6062 = alloca i64
  %t6065 = alloca i64
  %t6067 = alloca i64
  %t6071 = alloca i64
  %t6074 = alloca i64
  %t6077 = alloca i64
  %t6080 = alloca i64
  %t6082 = alloca i64
  %t6085 = alloca i64
  %t6088 = alloca i64
  %t6090 = alloca i64
  %t6094 = alloca i64
  %t6095 = alloca i64
  %t6099 = alloca i64
  %t6102 = alloca i64
  %t6103 = alloca i64
  %t6107 = alloca i64
  %t5835 = alloca i64
  %t6110 = alloca i64
  store i64 %a148, ptr %t5724
  store i64 %a149, ptr %t5725
  store i64 %a150, ptr %t5726
  %r5727 = load i64, ptr %t5724
  store i64 %r5727, ptr %t5728
  %r5729 = load i64, ptr %t5728
  %r5730 = call i64 @rt_vec_obj(i64 %r5729)
  store i64 %r5730, ptr %t5731
  %r5732 = load i64, ptr %t5731
  %r5733 = call i64 @rt_peek(i64 %r5732)
  store i64 %r5733, ptr %t5734
  %r5735 = load i64, ptr %t5734
  store i64 %r5735, ptr %t5736
  %r5737 = load i64, ptr %t5725
  store i64 %r5737, ptr %t5738
  store i64 0, ptr %t5739
  %r5740 = load i64, ptr %t5738
  %r5741 = load i64, ptr %t5739
  %r5742 = icmp slt i64 %r5740, %r5741
  %r5743 = zext i1 %r5742 to i64
  store i64 %r5743, ptr %t5744
  %r5745 = load i64, ptr %t5744
  store i64 %r5745, ptr %t5746
  %r5747 = load i64, ptr %t5746
  %r5748 = icmp ne i64 %r5747, 0
  br i1 %r5748, label %L5750, label %L5749
L5749:
  %r5751 = load i64, ptr %t5726
  store i64 %r5751, ptr %t5752
  %r5753 = load i64, ptr %t5725
  store i64 %r5753, ptr %t5754
  %r5755 = load i64, ptr %t5752
  %r5756 = load i64, ptr %t5754
  %r5757 = icmp slt i64 %r5755, %r5756
  %r5758 = zext i1 %r5757 to i64
  store i64 %r5758, ptr %t5759
  %r5760 = load i64, ptr %t5759
  store i64 %r5760, ptr %t5746
  br label %L5750
L5750:
  %r5761 = load i64, ptr %t5746
  store i64 %r5761, ptr %t5762
  %r5763 = load i64, ptr %t5762
  %r5764 = icmp ne i64 %r5763, 0
  br i1 %r5764, label %L5766, label %L5765
L5765:
  %r5767 = load i64, ptr %t5726
  store i64 %r5767, ptr %t5768
  %r5769 = load i64, ptr %t5736
  store i64 %r5769, ptr %t5770
  %r5771 = load i64, ptr %t5768
  %r5772 = load i64, ptr %t5770
  %r5773 = icmp sgt i64 %r5771, %r5772
  %r5774 = zext i1 %r5773 to i64
  store i64 %r5774, ptr %t5775
  %r5776 = load i64, ptr %t5775
  store i64 %r5776, ptr %t5762
  br label %L5766
L5766:
  %r5777 = load i64, ptr %t5762
  %r5778 = icmp ne i64 %r5777, 0
  store i64 zeroinitializer, ptr %t5779
  br i1 %r5778, label %L5780, label %L5782
L5780:
  %r5783 = call i64 @rt_m_prefix()
  store i64 %r5783, ptr %t5784
  %r5785 = call i64 @rt_m_slice()
  store i64 %r5785, ptr %t5786
  %r5787 = call i64 @rt_die()
  store i64 %r5787, ptr %t5788
  store i64 0, ptr %t5779
  br label %L5782
L5782:
  %r5789 = load i64, ptr %t5724
  store i64 %r5789, ptr %t5790
  %r5791 = load i64, ptr %t5790
  %r5792 = call i64 @rt_v_slot(i64 %r5791)
  store i64 %r5792, ptr %t5793
  %r5794 = load i64, ptr %t5793
  store i64 3, ptr %t5795
  %r5796 = load i64, ptr %t5795
  %r5797 = call i64 @rt_at(i64 %r5794,i64 %r5796)
  store i64 %r5797, ptr %t5798
  %r5799 = load i64, ptr %t5798
  %r5800 = call i64 @rt_peek(i64 %r5799)
  store i64 %r5800, ptr %t5801
  %r5802 = load i64, ptr %t5801
  store i64 %r5802, ptr %t5803
  %r5804 = call i64 @rt_vec_new()
  store i64 %r5804, ptr %t5805
  %r5806 = load i64, ptr %t5805
  store i64 %r5806, ptr %t5807
  %r5808 = load i64, ptr %t5807
  store i64 %r5808, ptr %t5809
  %r5810 = load i64, ptr %t5809
  %r5811 = call i64 @rt_v_slot(i64 %r5810)
  store i64 %r5811, ptr %t5812
  %r5813 = load i64, ptr %t5812
  store i64 3, ptr %t5814
  %r5815 = load i64, ptr %t5814
  %r5816 = call i64 @rt_at(i64 %r5813,i64 %r5815)
  store i64 %r5816, ptr %t5817
  %r5818 = load i64, ptr %t5817
  %r5819 = load i64, ptr %t5803
  store i64 %r5819, ptr %t5820
  %r5821 = load i64, ptr %t5820
  %r5822 = call i64 @rt_poke(i64 %r5818,i64 %r5821)
  store i64 %r5822, ptr %t5823
  %r5824 = load i64, ptr %t5726
  store i64 %r5824, ptr %t5825
  %r5826 = load i64, ptr %t5725
  store i64 %r5826, ptr %t5827
  %r5828 = load i64, ptr %t5825
  %r5829 = load i64, ptr %t5827
  %r5830 = icmp sgt i64 %r5828, %r5829
  %r5831 = zext i1 %r5830 to i64
  store i64 %r5831, ptr %t5832
  %r5833 = load i64, ptr %t5832
  %r5834 = icmp ne i64 %r5833, 0
  store i64 zeroinitializer, ptr %t5835
  br i1 %r5834, label %L5836, label %L5838
L5836:
  %r5839 = load i64, ptr %t5726
  store i64 %r5839, ptr %t5840
  %r5841 = load i64, ptr %t5725
  store i64 %r5841, ptr %t5842
  %r5843 = load i64, ptr %t5840
  %r5844 = load i64, ptr %t5842
  %r5845 = call i64 @rt_wsub(i64 %r5843, i64 %r5844, i64 7)
  store i64 %r5845, ptr %t5846
  %r5847 = call i64 @rt_max_word()
  store i64 %r5847, ptr %t5848
  store i64 8, ptr %t5849
  %r5850 = load i64, ptr %t5848
  %r5851 = load i64, ptr %t5849
  %r5852 = call i64 @rt_wquotient(i64 %r5850, i64 %r5851, i64 7)
  store i64 %r5852, ptr %t5853
  %r5854 = load i64, ptr %t5846
  %r5855 = load i64, ptr %t5853
  %r5856 = icmp sgt i64 %r5854, %r5855
  %r5857 = zext i1 %r5856 to i64
  store i64 %r5857, ptr %t5858
  %r5859 = load i64, ptr %t5858
  %r5860 = icmp ne i64 %r5859, 0
  store i64 zeroinitializer, ptr %t5861
  br i1 %r5860, label %L5862, label %L5864
L5862:
  %r5865 = call i64 @rt_sv_fail()
  store i64 %r5865, ptr %t5866
  store i64 0, ptr %t5861
  br label %L5864
L5864:
  %r5867 = load i64, ptr %t5726
  store i64 %r5867, ptr %t5868
  %r5869 = load i64, ptr %t5725
  store i64 %r5869, ptr %t5870
  %r5871 = load i64, ptr %t5868
  %r5872 = load i64, ptr %t5870
  %r5873 = call i64 @rt_wsub(i64 %r5871, i64 %r5872, i64 7)
  store i64 %r5873, ptr %t5874
  store i64 8, ptr %t5875
  %r5876 = load i64, ptr %t5874
  %r5877 = load i64, ptr %t5875
  %r5878 = call i64 @rt_wmul(i64 %r5876, i64 %r5877, i64 7)
  store i64 %r5878, ptr %t5879
  %r5880 = load i64, ptr %t5879
  %r5881 = load i64, ptr %t5879
  %r5882 = call i64 @malloc(i64 %r5881)
  store i64 %r5882, ptr %t5883
  %r5884 = load i64, ptr %t5883
  store i64 %r5884, ptr %t5885
  %r5886 = load i64, ptr %t5885
  store i64 %r5886, ptr %t5887
  store i64 0, ptr %t5888
  %r5889 = load i64, ptr %t5887
  %r5890 = load i64, ptr %t5888
  %r5891 = icmp eq i64 %r5889, %r5890
  %r5892 = zext i1 %r5891 to i64
  store i64 %r5892, ptr %t5893
  %r5894 = load i64, ptr %t5893
  %r5895 = icmp ne i64 %r5894, 0
  store i64 zeroinitializer, ptr %t5896
  br i1 %r5895, label %L5897, label %L5899
L5897:
  %r5900 = call i64 @rt_sv_fail()
  store i64 %r5900, ptr %t5901
  store i64 0, ptr %t5896
  br label %L5899
L5899:
  %r5902 = load i64, ptr %t5807
  store i64 %r5902, ptr %t5903
  %r5904 = load i64, ptr %t5903
  %r5905 = call i64 @rt_v_slot(i64 %r5904)
  store i64 %r5905, ptr %t5906
  %r5907 = load i64, ptr %t5906
  store i64 2, ptr %t5908
  %r5909 = load i64, ptr %t5908
  %r5910 = call i64 @rt_at(i64 %r5907,i64 %r5909)
  store i64 %r5910, ptr %t5911
  %r5912 = load i64, ptr %t5911
  %r5913 = load i64, ptr %t5885
  store i64 %r5913, ptr %t5914
  %r5915 = load i64, ptr %t5914
  %r5916 = call i64 @rt_poke(i64 %r5912,i64 %r5915)
  store i64 %r5916, ptr %t5917
  %r5918 = load i64, ptr %t5807
  store i64 %r5918, ptr %t5919
  %r5920 = load i64, ptr %t5919
  %r5921 = call i64 @rt_v_slot(i64 %r5920)
  store i64 %r5921, ptr %t5922
  %r5923 = load i64, ptr %t5922
  store i64 1, ptr %t5924
  %r5925 = load i64, ptr %t5924
  %r5926 = call i64 @rt_at(i64 %r5923,i64 %r5925)
  store i64 %r5926, ptr %t5927
  %r5928 = load i64, ptr %t5927
  %r5929 = load i64, ptr %t5726
  store i64 %r5929, ptr %t5930
  %r5931 = load i64, ptr %t5725
  store i64 %r5931, ptr %t5932
  %r5933 = load i64, ptr %t5930
  %r5934 = load i64, ptr %t5932
  %r5935 = call i64 @rt_wsub(i64 %r5933, i64 %r5934, i64 7)
  store i64 %r5935, ptr %t5936
  %r5937 = load i64, ptr %t5936
  %r5938 = call i64 @rt_poke(i64 %r5928,i64 %r5937)
  store i64 %r5938, ptr %t5939
  %r5940 = load i64, ptr %t5725
  store i64 %r5940, ptr %t5941
  %r5942 = load i64, ptr %t5941
  store i64 %r5942, ptr %t5943
  %r5944 = load i64, ptr %t5803
  store i64 %r5944, ptr %t5945
  %r5946 = load i64, ptr %t5945
  %r5947 = call i64 @rt_plain(i64 %r5946)
  store i64 %r5947, ptr %t5948
  %r5949 = load i64, ptr %t5948
  %r5950 = icmp ne i64 %r5949, 0
  store i64 zeroinitializer, ptr %t5951
  br i1 %r5950, label %L5952, label %L5954
L5952:
  %r5955 = load i64, ptr %t5885
  store i64 %r5955, ptr %t5956
  %r5957 = load i64, ptr %t5956
  %r5958 = load i64, ptr %t5724
  store i64 %r5958, ptr %t5959
  %r5960 = load i64, ptr %t5959
  %r5961 = call i64 @rt_v_slot(i64 %r5960)
  store i64 %r5961, ptr %t5962
  %r5963 = load i64, ptr %t5962
  store i64 2, ptr %t5964
  %r5965 = load i64, ptr %t5964
  %r5966 = call i64 @rt_at(i64 %r5963,i64 %r5965)
  store i64 %r5966, ptr %t5967
  %r5968 = load i64, ptr %t5967
  %r5969 = call i64 @rt_peek(i64 %r5968)
  store i64 %r5969, ptr %t5970
  %r5971 = load i64, ptr %t5970
  %r5972 = load i64, ptr %t5725
  store i64 %r5972, ptr %t5973
  %r5974 = load i64, ptr %t5973
  %r5975 = call i64 @rt_at(i64 %r5971,i64 %r5974)
  store i64 %r5975, ptr %t5976
  %r5977 = load i64, ptr %t5976
  %r5978 = load i64, ptr %t5726
  store i64 %r5978, ptr %t5979
  %r5980 = load i64, ptr %t5725
  store i64 %r5980, ptr %t5981
  %r5982 = load i64, ptr %t5979
  %r5983 = load i64, ptr %t5981
  %r5984 = call i64 @rt_wsub(i64 %r5982, i64 %r5983, i64 7)
  store i64 %r5984, ptr %t5985
  store i64 8, ptr %t5986
  %r5987 = load i64, ptr %t5985
  %r5988 = load i64, ptr %t5986
  %r5989 = call i64 @rt_wmul(i64 %r5987, i64 %r5988, i64 7)
  store i64 %r5989, ptr %t5990
  %r5991 = load i64, ptr %t5990
  %r5992 = load i64, ptr %t5956
  %r5993 = load i64, ptr %t5976
  %r5994 = load i64, ptr %t5990
  %r5995 = call i64 @memcpy(i64 %r5992, i64 %r5993, i64 %r5994)
  store i64 %r5995, ptr %t5996
  %r5997 = load i64, ptr %t5807
  store i64 %r5997, ptr %t5998
  %r5999 = load i64, ptr %t5998
  %r6000 = call i64 @rt_v_slot(i64 %r5999)
  store i64 %r6000, ptr %t6001
  %r6002 = load i64, ptr %t6001
  %r6003 = load i64, ptr %t5726
  store i64 %r6003, ptr %t6004
  %r6005 = load i64, ptr %t5725
  store i64 %r6005, ptr %t6006
  %r6007 = load i64, ptr %t6004
  %r6008 = load i64, ptr %t6006
  %r6009 = call i64 @rt_wsub(i64 %r6007, i64 %r6008, i64 7)
  store i64 %r6009, ptr %t6010
  %r6011 = load i64, ptr %t6010
  %r6012 = call i64 @rt_poke(i64 %r6002,i64 %r6011)
  store i64 %r6012, ptr %t6013
  %r6014 = load i64, ptr %t5726
  store i64 %r6014, ptr %t6015
  %r6016 = load i64, ptr %t6015
  store i64 %r6016, ptr %t5943
  store i64 0, ptr %t5951
  br label %L5954
L5954:
  br label %L6017
L6017:
  %r6020 = load i64, ptr %t5943
  store i64 %r6020, ptr %t6021
  %r6022 = load i64, ptr %t5726
  store i64 %r6022, ptr %t6023
  %r6024 = load i64, ptr %t6021
  %r6025 = load i64, ptr %t6023
  %r6026 = icmp slt i64 %r6024, %r6025
  %r6027 = zext i1 %r6026 to i64
  store i64 %r6027, ptr %t6028
  %r6029 = load i64, ptr %t6028
  %r6030 = icmp ne i64 %r6029, 0
  br i1 %r6030, label %L6018, label %L6019
L6018:
  %r6031 = load i64, ptr %t5803
  store i64 %r6031, ptr %t6032
  %r6033 = load i64, ptr %t6032
  %r6034 = load i64, ptr %t5724
  store i64 %r6034, ptr %t6035
  %r6036 = load i64, ptr %t6035
  %r6037 = call i64 @rt_v_slot(i64 %r6036)
  store i64 %r6037, ptr %t6038
  %r6039 = load i64, ptr %t6038
  store i64 2, ptr %t6040
  %r6041 = load i64, ptr %t6040
  %r6042 = call i64 @rt_at(i64 %r6039,i64 %r6041)
  store i64 %r6042, ptr %t6043
  %r6044 = load i64, ptr %t6043
  %r6045 = call i64 @rt_peek(i64 %r6044)
  store i64 %r6045, ptr %t6046
  %r6047 = load i64, ptr %t6046
  %r6048 = load i64, ptr %t5943
  store i64 %r6048, ptr %t6049
  %r6050 = load i64, ptr %t6049
  %r6051 = call i64 @rt_at(i64 %r6047,i64 %r6050)
  store i64 %r6051, ptr %t6052
  %r6053 = load i64, ptr %t6052
  %r6054 = call i64 @rt_peek(i64 %r6053)
  store i64 %r6054, ptr %t6055
  %r6056 = load i64, ptr %t6055
  %r6057 = call i64 @rt_vec_copy_elem(i64 %r6033,i64 %r6056)
  store i64 %r6057, ptr %t6058
  %r6059 = load i64, ptr %t6058
  store i64 %r6059, ptr %t6060
  %r6061 = load i64, ptr %t5885
  store i64 %r6061, ptr %t6062
  %r6063 = load i64, ptr %t6062
  %r6064 = load i64, ptr %t5943
  store i64 %r6064, ptr %t6065
  %r6066 = load i64, ptr %t5725
  store i64 %r6066, ptr %t6067
  %r6068 = load i64, ptr %t6065
  %r6069 = load i64, ptr %t6067
  %r6070 = call i64 @rt_wsub(i64 %r6068, i64 %r6069, i64 7)
  store i64 %r6070, ptr %t6071
  %r6072 = load i64, ptr %t6071
  %r6073 = call i64 @rt_at(i64 %r6063,i64 %r6072)
  store i64 %r6073, ptr %t6074
  %r6075 = load i64, ptr %t6074
  %r6076 = load i64, ptr %t6060
  store i64 %r6076, ptr %t6077
  %r6078 = load i64, ptr %t6077
  %r6079 = call i64 @rt_poke(i64 %r6075,i64 %r6078)
  store i64 %r6079, ptr %t6080
  %r6081 = load i64, ptr %t5807
  store i64 %r6081, ptr %t6082
  %r6083 = load i64, ptr %t6082
  %r6084 = call i64 @rt_v_slot(i64 %r6083)
  store i64 %r6084, ptr %t6085
  %r6086 = load i64, ptr %t6085
  %r6087 = load i64, ptr %t5943
  store i64 %r6087, ptr %t6088
  %r6089 = load i64, ptr %t5725
  store i64 %r6089, ptr %t6090
  %r6091 = load i64, ptr %t6088
  %r6092 = load i64, ptr %t6090
  %r6093 = call i64 @rt_wsub(i64 %r6091, i64 %r6092, i64 7)
  store i64 %r6093, ptr %t6094
  store i64 1, ptr %t6095
  %r6096 = load i64, ptr %t6094
  %r6097 = load i64, ptr %t6095
  %r6098 = call i64 @rt_wadd(i64 %r6096, i64 %r6097, i64 7)
  store i64 %r6098, ptr %t6099
  %r6100 = load i64, ptr %t6099
  %r6101 = call i64 @rt_poke(i64 %r6086,i64 %r6100)
  store i64 %r6101, ptr %t6102
  store i64 1, ptr %t6103
  %r6104 = load i64, ptr %t5943
  %r6105 = load i64, ptr %t6103
  %r6106 = call i64 @rt_wadd(i64 %r6104, i64 %r6105, i64 7)
  store i64 %r6106, ptr %t6107
  %r6108 = load i64, ptr %t6107
  store i64 %r6108, ptr %t5943
  br label %L6017
L6019:
  store i64 0, ptr %t5835
  br label %L5838
L5838:
  %r6109 = load i64, ptr %t5807
  store i64 %r6109, ptr %t6110
  %r6111 = load i64, ptr %t6110
  ret i64 %r6111
}
define i64 @rt_vec_copy(i64 %a151) {
entry:
  %t6112 = alloca i64
  %t6114 = alloca i64
  %t6116 = alloca i64
  %t6119 = alloca i64
  %t6122 = alloca i64
  %t6125 = alloca i64
  %t6128 = alloca i64
  store i64 %a151, ptr %t6112
  %r6113 = load i64, ptr %t6112
  store i64 %r6113, ptr %t6114
  %r6115 = load i64, ptr %t6114
  store i64 0, ptr %t6116
  %r6117 = load i64, ptr %t6116
  %r6118 = load i64, ptr %t6112
  store i64 %r6118, ptr %t6119
  %r6120 = load i64, ptr %t6119
  %r6121 = call i64 @rt_vec_obj(i64 %r6120)
  store i64 %r6121, ptr %t6122
  %r6123 = load i64, ptr %t6122
  %r6124 = call i64 @rt_peek(i64 %r6123)
  store i64 %r6124, ptr %t6125
  %r6126 = load i64, ptr %t6125
  %r6127 = call i64 @rt_vec_slice(i64 %r6115,i64 %r6117,i64 %r6126)
  store i64 %r6127, ptr %t6128
  %r6129 = load i64, ptr %t6128
  ret i64 %r6129
}
define i64 @rt_box_mem(i64 %a152,i64 %a153) {
entry:
  %t6130 = alloca i64
  %t6131 = alloca i64
  %t6133 = alloca i64
  %t6137 = alloca i64
  %t6139 = alloca i64
  %t6141 = alloca i64
  %t6142 = alloca i64
  %t6147 = alloca i64
  %t6155 = alloca i64
  %t6150 = alloca i64
  %t6156 = alloca i64
  %t6158 = alloca i64
  %t6161 = alloca i64
  %t6162 = alloca i64
  %t6166 = alloca i64
  %t6169 = alloca i64
  %t6171 = alloca i64
  %t6174 = alloca i64
  %t6177 = alloca i64
  %t6183 = alloca i64
  %t6185 = alloca i64
  store i64 %a152, ptr %t6130
  store i64 %a153, ptr %t6131
  %r6132 = load i64, ptr %t6131
  store i64 %r6132, ptr %t6133
  %r6134 = load i64, ptr %t6133
  %r6135 = load i64, ptr %t6133
  %r6136 = call i64 @malloc(i64 %r6135)
  store i64 %r6136, ptr %t6137
  %r6138 = load i64, ptr %t6137
  store i64 %r6138, ptr %t6139
  %r6140 = load i64, ptr %t6139
  store i64 %r6140, ptr %t6141
  store i64 0, ptr %t6142
  %r6143 = load i64, ptr %t6141
  %r6144 = load i64, ptr %t6142
  %r6145 = icmp eq i64 %r6143, %r6144
  %r6146 = zext i1 %r6145 to i64
  store i64 %r6146, ptr %t6147
  %r6148 = load i64, ptr %t6147
  %r6149 = icmp ne i64 %r6148, 0
  store i64 zeroinitializer, ptr %t6150
  br i1 %r6149, label %L6151, label %L6153
L6151:
  %r6154 = call i64 @rt_sv_fail()
  store i64 %r6154, ptr %t6155
  store i64 0, ptr %t6150
  br label %L6153
L6153:
  store i64 10, ptr %t6156
  %r6157 = load i64, ptr %t6156
  store i64 10, ptr %t6158
  %r6159 = load i64, ptr %t6158
  %r6160 = call i64 @rt_st(i64 %r6159)
  store i64 %r6160, ptr %t6161
  store i64 1, ptr %t6162
  %r6163 = load i64, ptr %t6161
  %r6164 = load i64, ptr %t6162
  %r6165 = call i64 @rt_wadd(i64 %r6163, i64 %r6164, i64 7)
  store i64 %r6165, ptr %t6166
  %r6167 = load i64, ptr %t6166
  %r6168 = call i64 @rt_set_st(i64 %r6157,i64 %r6167)
  store i64 %r6168, ptr %t6169
  %r6170 = load i64, ptr %t6139
  store i64 %r6170, ptr %t6171
  %r6172 = load i64, ptr %t6171
  %r6173 = load i64, ptr %t6130
  store i64 %r6173, ptr %t6174
  %r6175 = load i64, ptr %t6174
  %r6176 = load i64, ptr %t6131
  store i64 %r6176, ptr %t6177
  %r6178 = load i64, ptr %t6177
  %r6179 = load i64, ptr %t6171
  %r6180 = load i64, ptr %t6174
  %r6181 = load i64, ptr %t6177
  %r6182 = call i64 @memcpy(i64 %r6179, i64 %r6180, i64 %r6181)
  store i64 %r6182, ptr %t6183
  %r6184 = load i64, ptr %t6139
  store i64 %r6184, ptr %t6185
  %r6186 = load i64, ptr %t6185
  ret i64 %r6186
}
define i64 @rt_box_free(i64 %a154) {
entry:
  %t6187 = alloca i64
  %t6189 = alloca i64
  %t6192 = alloca i64
  %t6194 = alloca i64
  %t6197 = alloca i64
  %t6198 = alloca i64
  %t6202 = alloca i64
  %t6205 = alloca i64
  %t6206 = alloca i64
  store i64 %a154, ptr %t6187
  %r6188 = load i64, ptr %t6187
  store i64 %r6188, ptr %t6189
  %r6190 = load i64, ptr %t6189
  %r6191 = load i64, ptr %t6189
  call void @free(i64 %r6191)
  store i64 10, ptr %t6192
  %r6193 = load i64, ptr %t6192
  store i64 10, ptr %t6194
  %r6195 = load i64, ptr %t6194
  %r6196 = call i64 @rt_st(i64 %r6195)
  store i64 %r6196, ptr %t6197
  store i64 1, ptr %t6198
  %r6199 = load i64, ptr %t6197
  %r6200 = load i64, ptr %t6198
  %r6201 = call i64 @rt_wsub(i64 %r6199, i64 %r6200, i64 7)
  store i64 %r6201, ptr %t6202
  %r6203 = load i64, ptr %t6202
  %r6204 = call i64 @rt_set_st(i64 %r6193,i64 %r6203)
  store i64 %r6204, ptr %t6205
  store i64 0, ptr %t6206
  %r6207 = load i64, ptr %t6206
  ret i64 %r6207
}
define i64 @rt_raw_alloc(i64 %a155) {
entry:
  %t6208 = alloca i64
  %t6210 = alloca i64
  %t6212 = alloca i64
  %t6214 = alloca i64
  %t6215 = alloca i64
  %t6220 = alloca i64
  %t6227 = alloca i64
  %t6223 = alloca i64
  %t6230 = alloca i64
  %t6231 = alloca i64
  %t6236 = alloca i64
  %t6244 = alloca i64
  %t6239 = alloca i64
  %t6245 = alloca i64
  %t6248 = alloca i64
  %t6253 = alloca i64
  %t6255 = alloca i64
  %t6257 = alloca i64
  %t6258 = alloca i64
  %t6263 = alloca i64
  %t6271 = alloca i64
  %t6266 = alloca i64
  %t6272 = alloca i64
  %t6274 = alloca i64
  %t6277 = alloca i64
  %t6278 = alloca i64
  %t6282 = alloca i64
  %t6285 = alloca i64
  %t6287 = alloca i64
  store i64 %a155, ptr %t6208
  %r6209 = load i64, ptr %t6208
  store i64 %r6209, ptr %t6210
  %r6211 = load i64, ptr %t6210
  store i64 %r6211, ptr %t6212
  %r6213 = load i64, ptr %t6212
  store i64 %r6213, ptr %t6214
  store i64 0, ptr %t6215
  %r6216 = load i64, ptr %t6214
  %r6217 = load i64, ptr %t6215
  %r6218 = icmp eq i64 %r6216, %r6217
  %r6219 = zext i1 %r6218 to i64
  store i64 %r6219, ptr %t6220
  %r6221 = load i64, ptr %t6220
  %r6222 = icmp ne i64 %r6221, 0
  store i64 zeroinitializer, ptr %t6223
  br i1 %r6222, label %L6224, label %L6226
L6224:
  store i64 1, ptr %t6227
  %r6228 = load i64, ptr %t6227
  store i64 %r6228, ptr %t6212
  store i64 0, ptr %t6223
  br label %L6226
L6226:
  %r6229 = load i64, ptr %t6212
  store i64 %r6229, ptr %t6230
  store i64 0, ptr %t6231
  %r6232 = load i64, ptr %t6230
  %r6233 = load i64, ptr %t6231
  %r6234 = icmp slt i64 %r6232, %r6233
  %r6235 = zext i1 %r6234 to i64
  store i64 %r6235, ptr %t6236
  %r6237 = load i64, ptr %t6236
  %r6238 = icmp ne i64 %r6237, 0
  store i64 zeroinitializer, ptr %t6239
  br i1 %r6238, label %L6240, label %L6242
L6240:
  %r6243 = call i64 @rt_sv_fail()
  store i64 %r6243, ptr %t6244
  store i64 0, ptr %t6239
  br label %L6242
L6242:
  store i64 1, ptr %t6245
  %r6246 = load i64, ptr %t6245
  %r6247 = load i64, ptr %t6212
  store i64 %r6247, ptr %t6248
  %r6249 = load i64, ptr %t6248
  %r6250 = load i64, ptr %t6245
  %r6251 = load i64, ptr %t6248
  %r6252 = call i64 @calloc(i64 %r6250, i64 %r6251)
  store i64 %r6252, ptr %t6253
  %r6254 = load i64, ptr %t6253
  store i64 %r6254, ptr %t6255
  %r6256 = load i64, ptr %t6255
  store i64 %r6256, ptr %t6257
  store i64 0, ptr %t6258
  %r6259 = load i64, ptr %t6257
  %r6260 = load i64, ptr %t6258
  %r6261 = icmp eq i64 %r6259, %r6260
  %r6262 = zext i1 %r6261 to i64
  store i64 %r6262, ptr %t6263
  %r6264 = load i64, ptr %t6263
  %r6265 = icmp ne i64 %r6264, 0
  store i64 zeroinitializer, ptr %t6266
  br i1 %r6265, label %L6267, label %L6269
L6267:
  %r6270 = call i64 @rt_sv_fail()
  store i64 %r6270, ptr %t6271
  store i64 0, ptr %t6266
  br label %L6269
L6269:
  store i64 10, ptr %t6272
  %r6273 = load i64, ptr %t6272
  store i64 10, ptr %t6274
  %r6275 = load i64, ptr %t6274
  %r6276 = call i64 @rt_st(i64 %r6275)
  store i64 %r6276, ptr %t6277
  store i64 1, ptr %t6278
  %r6279 = load i64, ptr %t6277
  %r6280 = load i64, ptr %t6278
  %r6281 = call i64 @rt_wadd(i64 %r6279, i64 %r6280, i64 7)
  store i64 %r6281, ptr %t6282
  %r6283 = load i64, ptr %t6282
  %r6284 = call i64 @rt_set_st(i64 %r6273,i64 %r6283)
  store i64 %r6284, ptr %t6285
  %r6286 = load i64, ptr %t6255
  store i64 %r6286, ptr %t6287
  %r6288 = load i64, ptr %t6287
  ret i64 %r6288
}
define i64 @rt_raw_free(i64 %a156) {
entry:
  %t6289 = alloca i64
  %t6291 = alloca i64
  %t6294 = alloca i64
  %t6296 = alloca i64
  %t6299 = alloca i64
  %t6300 = alloca i64
  %t6304 = alloca i64
  %t6307 = alloca i64
  %t6308 = alloca i64
  store i64 %a156, ptr %t6289
  %r6290 = load i64, ptr %t6289
  store i64 %r6290, ptr %t6291
  %r6292 = load i64, ptr %t6291
  %r6293 = load i64, ptr %t6291
  call void @free(i64 %r6293)
  store i64 10, ptr %t6294
  %r6295 = load i64, ptr %t6294
  store i64 10, ptr %t6296
  %r6297 = load i64, ptr %t6296
  %r6298 = call i64 @rt_st(i64 %r6297)
  store i64 %r6298, ptr %t6299
  store i64 1, ptr %t6300
  %r6301 = load i64, ptr %t6299
  %r6302 = load i64, ptr %t6300
  %r6303 = call i64 @rt_wsub(i64 %r6301, i64 %r6302, i64 7)
  store i64 %r6303, ptr %t6304
  %r6305 = load i64, ptr %t6304
  %r6306 = call i64 @rt_set_st(i64 %r6295,i64 %r6305)
  store i64 %r6306, ptr %t6307
  store i64 0, ptr %t6308
  %r6309 = load i64, ptr %t6308
  ret i64 %r6309
}
define i64 @rt_raw_read8(i64 %a157) {
entry:
  %t6310 = alloca i64
  %t6312 = alloca i64
  %t6315 = alloca i64
  store i64 %a157, ptr %t6310
  %r6311 = load i64, ptr %t6310
  store i64 %r6311, ptr %t6312
  %r6313 = load i64, ptr %t6312
  %r6314 = call i64 @rt_peek8(i64 %r6313)
  store i64 %r6314, ptr %t6315
  %r6316 = load i64, ptr %t6315
  ret i64 %r6316
}
define i64 @rt_raw_write8(i64 %a158,i64 %a159) {
entry:
  %t6317 = alloca i64
  %t6318 = alloca i64
  %t6320 = alloca i64
  %t6323 = alloca i64
  %t6326 = alloca i64
  %t6327 = alloca i64
  store i64 %a158, ptr %t6317
  store i64 %a159, ptr %t6318
  %r6319 = load i64, ptr %t6317
  store i64 %r6319, ptr %t6320
  %r6321 = load i64, ptr %t6320
  %r6322 = load i64, ptr %t6318
  store i64 %r6322, ptr %t6323
  %r6324 = load i64, ptr %t6323
  %r6325 = call i64 @rt_poke8(i64 %r6321,i64 %r6324)
  store i64 %r6325, ptr %t6326
  store i64 0, ptr %t6327
  %r6328 = load i64, ptr %t6327
  ret i64 %r6328
}
define i64 @rt_raw_read64(i64 %a160) {
entry:
  %t6329 = alloca i64
  %t6331 = alloca i64
  %t6334 = alloca i64
  store i64 %a160, ptr %t6329
  %r6330 = load i64, ptr %t6329
  store i64 %r6330, ptr %t6331
  %r6332 = load i64, ptr %t6331
  %r6333 = call i64 @rt_peek(i64 %r6332)
  store i64 %r6333, ptr %t6334
  %r6335 = load i64, ptr %t6334
  ret i64 %r6335
}
define i64 @rt_raw_write64(i64 %a161,i64 %a162) {
entry:
  %t6336 = alloca i64
  %t6337 = alloca i64
  %t6339 = alloca i64
  %t6342 = alloca i64
  %t6345 = alloca i64
  %t6346 = alloca i64
  store i64 %a161, ptr %t6336
  store i64 %a162, ptr %t6337
  %r6338 = load i64, ptr %t6336
  store i64 %r6338, ptr %t6339
  %r6340 = load i64, ptr %t6339
  %r6341 = load i64, ptr %t6337
  store i64 %r6341, ptr %t6342
  %r6343 = load i64, ptr %t6342
  %r6344 = call i64 @rt_poke(i64 %r6340,i64 %r6343)
  store i64 %r6344, ptr %t6345
  store i64 0, ptr %t6346
  %r6347 = load i64, ptr %t6346
  ret i64 %r6347
}
define i64 @rt_raw_copy(i64 %a163,i64 %a164,i64 %a165) {
entry:
  %t6348 = alloca i64
  %t6349 = alloca i64
  %t6350 = alloca i64
  %t6352 = alloca i64
  %t6355 = alloca i64
  %t6358 = alloca i64
  %t6364 = alloca i64
  %t6365 = alloca i64
  store i64 %a163, ptr %t6348
  store i64 %a164, ptr %t6349
  store i64 %a165, ptr %t6350
  %r6351 = load i64, ptr %t6348
  store i64 %r6351, ptr %t6352
  %r6353 = load i64, ptr %t6352
  %r6354 = load i64, ptr %t6349
  store i64 %r6354, ptr %t6355
  %r6356 = load i64, ptr %t6355
  %r6357 = load i64, ptr %t6350
  store i64 %r6357, ptr %t6358
  %r6359 = load i64, ptr %t6358
  %r6360 = load i64, ptr %t6352
  %r6361 = load i64, ptr %t6355
  %r6362 = load i64, ptr %t6358
  %r6363 = call i64 @memmove(i64 %r6360, i64 %r6361, i64 %r6362)
  store i64 %r6363, ptr %t6364
  store i64 0, ptr %t6365
  %r6366 = load i64, ptr %t6365
  ret i64 %r6366
}
define i64 @rt_raw_string_addr(i64 %a166) {
entry:
  %t6367 = alloca i64
  %t6369 = alloca i64
  %t6372 = alloca i64
  %t6374 = alloca i64
  %t6377 = alloca i64
  %t6380 = alloca i64
  store i64 %a166, ptr %t6367
  %r6368 = load i64, ptr %t6367
  store i64 %r6368, ptr %t6369
  %r6370 = load i64, ptr %t6369
  %r6371 = call i64 @rt_sv_obj(i64 %r6370)
  store i64 %r6371, ptr %t6372
  %r6373 = load i64, ptr %t6372
  store i64 2, ptr %t6374
  %r6375 = load i64, ptr %t6374
  %r6376 = call i64 @rt_at(i64 %r6373,i64 %r6375)
  store i64 %r6376, ptr %t6377
  %r6378 = load i64, ptr %t6377
  %r6379 = call i64 @rt_peek(i64 %r6378)
  store i64 %r6379, ptr %t6380
  %r6381 = load i64, ptr %t6380
  ret i64 %r6381
}
define i64 @rt_raw_string_from(i64 %a167,i64 %a168) {
entry:
  %t6382 = alloca i64
  %t6383 = alloca i64
  %t6385 = alloca i64
  %t6386 = alloca i64
  %t6391 = alloca i64
  %t6399 = alloca i64
  %t6394 = alloca i64
  %t6401 = alloca i64
  %t6403 = alloca i64
  %t6405 = alloca i64
  %t6406 = alloca i64
  %t6411 = alloca i64
  %t6419 = alloca i64
  %t6422 = alloca i64
  %t6424 = alloca i64
  %t6426 = alloca i64
  %t6429 = alloca i64
  %t6432 = alloca i64
  %t6434 = alloca i64
  %t6436 = alloca i64
  %t6439 = alloca i64
  %t6442 = alloca i64
  %t6445 = alloca i64
  %t6448 = alloca i64
  %t6454 = alloca i64
  %t6456 = alloca i64
  %t6459 = alloca i64
  %t6462 = alloca i64
  %t6414 = alloca i64
  %t6464 = alloca i64
  store i64 %a167, ptr %t6382
  store i64 %a168, ptr %t6383
  %r6384 = load i64, ptr %t6383
  store i64 %r6384, ptr %t6385
  store i64 0, ptr %t6386
  %r6387 = load i64, ptr %t6385
  %r6388 = load i64, ptr %t6386
  %r6389 = icmp slt i64 %r6387, %r6388
  %r6390 = zext i1 %r6389 to i64
  store i64 %r6390, ptr %t6391
  %r6392 = load i64, ptr %t6391
  %r6393 = icmp ne i64 %r6392, 0
  store i64 zeroinitializer, ptr %t6394
  br i1 %r6393, label %L6395, label %L6397
L6395:
  %r6398 = call i64 @rt_sv_fail()
  store i64 %r6398, ptr %t6399
  store i64 0, ptr %t6394
  br label %L6397
L6397:
  %r6400 = call i64 @rt_str_new()
  store i64 %r6400, ptr %t6401
  %r6402 = load i64, ptr %t6401
  store i64 %r6402, ptr %t6403
  %r6404 = load i64, ptr %t6383
  store i64 %r6404, ptr %t6405
  store i64 0, ptr %t6406
  %r6407 = load i64, ptr %t6405
  %r6408 = load i64, ptr %t6406
  %r6409 = icmp ne i64 %r6407, %r6408
  %r6410 = zext i1 %r6409 to i64
  store i64 %r6410, ptr %t6411
  %r6412 = load i64, ptr %t6411
  %r6413 = icmp ne i64 %r6412, 0
  store i64 zeroinitializer, ptr %t6414
  br i1 %r6413, label %L6415, label %L6417
L6415:
  %r6418 = load i64, ptr %t6403
  store i64 %r6418, ptr %t6419
  %r6420 = load i64, ptr %t6419
  %r6421 = call i64 @rt_sv_obj(i64 %r6420)
  store i64 %r6421, ptr %t6422
  %r6423 = load i64, ptr %t6422
  store i64 %r6423, ptr %t6424
  %r6425 = load i64, ptr %t6424
  store i64 %r6425, ptr %t6426
  %r6427 = load i64, ptr %t6426
  %r6428 = load i64, ptr %t6383
  store i64 %r6428, ptr %t6429
  %r6430 = load i64, ptr %t6429
  %r6431 = call i64 @rt_s_reserve(i64 %r6427,i64 %r6430)
  store i64 %r6431, ptr %t6432
  %r6433 = load i64, ptr %t6424
  store i64 %r6433, ptr %t6434
  %r6435 = load i64, ptr %t6434
  store i64 2, ptr %t6436
  %r6437 = load i64, ptr %t6436
  %r6438 = call i64 @rt_at(i64 %r6435,i64 %r6437)
  store i64 %r6438, ptr %t6439
  %r6440 = load i64, ptr %t6439
  %r6441 = call i64 @rt_peek(i64 %r6440)
  store i64 %r6441, ptr %t6442
  %r6443 = load i64, ptr %t6442
  %r6444 = load i64, ptr %t6382
  store i64 %r6444, ptr %t6445
  %r6446 = load i64, ptr %t6445
  %r6447 = load i64, ptr %t6383
  store i64 %r6447, ptr %t6448
  %r6449 = load i64, ptr %t6448
  %r6450 = load i64, ptr %t6442
  %r6451 = load i64, ptr %t6445
  %r6452 = load i64, ptr %t6448
  %r6453 = call i64 @memcpy(i64 %r6450, i64 %r6451, i64 %r6452)
  store i64 %r6453, ptr %t6454
  %r6455 = load i64, ptr %t6424
  store i64 %r6455, ptr %t6456
  %r6457 = load i64, ptr %t6456
  %r6458 = load i64, ptr %t6383
  store i64 %r6458, ptr %t6459
  %r6460 = load i64, ptr %t6459
  %r6461 = call i64 @rt_poke(i64 %r6457,i64 %r6460)
  store i64 %r6461, ptr %t6462
  store i64 0, ptr %t6414
  br label %L6417
L6417:
  %r6463 = load i64, ptr %t6403
  store i64 %r6463, ptr %t6464
  %r6465 = load i64, ptr %t6464
  ret i64 %r6465
}
define i64 @rt_fn_copy(i64 %a169) {
entry:
  %t6466 = alloca i64
  %t6468 = alloca i64
  %t6469 = alloca i64
  %t6474 = alloca i64
  %t6476 = alloca i64
  %t6482 = alloca i64
  %t6483 = alloca i64
  %t6488 = alloca i64
  %t6497 = alloca i64
  %t6492 = alloca i64
  %t6501 = alloca i64
  %t6502 = alloca i64
  %t6506 = alloca i64
  %t6509 = alloca i64
  %t6510 = alloca i64
  %t6514 = alloca i64
  %t6517 = alloca i64
  %t6518 = alloca i64
  %t6522 = alloca i64
  %t6525 = alloca i64
  %t6527 = alloca i64
  store i64 %a169, ptr %t6466
  %r6467 = load i64, ptr %t6466
  store i64 %r6467, ptr %t6468
  store i64 0, ptr %t6469
  %r6470 = load i64, ptr %t6468
  %r6471 = load i64, ptr %t6469
  %r6472 = icmp eq i64 %r6470, %r6471
  %r6473 = zext i1 %r6472 to i64
  store i64 %r6473, ptr %t6474
  %r6475 = load i64, ptr %t6474
  store i64 %r6475, ptr %t6476
  %r6477 = load i64, ptr %t6476
  %r6478 = icmp ne i64 %r6477, 0
  br i1 %r6478, label %L6480, label %L6479
L6479:
  %r6481 = load i64, ptr %t6466
  store i64 %r6481, ptr %t6482
  store i64 -1, ptr %t6483
  %r6484 = load i64, ptr %t6482
  %r6485 = load i64, ptr %t6483
  %r6486 = icmp eq i64 %r6484, %r6485
  %r6487 = zext i1 %r6486 to i64
  store i64 %r6487, ptr %t6488
  %r6489 = load i64, ptr %t6488
  store i64 %r6489, ptr %t6476
  br label %L6480
L6480:
  %r6490 = load i64, ptr %t6476
  %r6491 = icmp ne i64 %r6490, 0
  store i64 zeroinitializer, ptr %t6492
  br i1 %r6491, label %L6493, label %L6495
L6493:
  %r6496 = load i64, ptr %t6466
  store i64 %r6496, ptr %t6497
  %r6498 = load i64, ptr %t6497
  ret i64 %r6498
L6499:
  store i64 0, ptr %t6492
  br label %L6495
L6495:
  %r6500 = load i64, ptr %t6466
  store i64 %r6500, ptr %t6501
  store i64 8, ptr %t6502
  %r6503 = load i64, ptr %t6501
  %r6504 = load i64, ptr %t6502
  %r6505 = call i64 @rt_wadd(i64 %r6503, i64 %r6504, i64 7)
  store i64 %r6505, ptr %t6506
  %r6507 = load i64, ptr %t6506
  %r6508 = load i64, ptr %t6466
  store i64 %r6508, ptr %t6509
  store i64 8, ptr %t6510
  %r6511 = load i64, ptr %t6509
  %r6512 = load i64, ptr %t6510
  %r6513 = call i64 @rt_wadd(i64 %r6511, i64 %r6512, i64 7)
  store i64 %r6513, ptr %t6514
  %r6515 = load i64, ptr %t6514
  %r6516 = call i64 @rt_peek(i64 %r6515)
  store i64 %r6516, ptr %t6517
  store i64 1, ptr %t6518
  %r6519 = load i64, ptr %t6517
  %r6520 = load i64, ptr %t6518
  %r6521 = call i64 @rt_wadd(i64 %r6519, i64 %r6520, i64 7)
  store i64 %r6521, ptr %t6522
  %r6523 = load i64, ptr %t6522
  %r6524 = call i64 @rt_poke(i64 %r6507,i64 %r6523)
  store i64 %r6524, ptr %t6525
  %r6526 = load i64, ptr %t6466
  store i64 %r6526, ptr %t6527
  %r6528 = load i64, ptr %t6527
  ret i64 %r6528
}
define i64 @rt_fn_free(i64 %a170) {
entry:
  %t6529 = alloca i64
  %t6531 = alloca i64
  %t6532 = alloca i64
  %t6537 = alloca i64
  %t6539 = alloca i64
  %t6545 = alloca i64
  %t6546 = alloca i64
  %t6551 = alloca i64
  %t6559 = alloca i64
  %t6555 = alloca i64
  %t6563 = alloca i64
  %t6564 = alloca i64
  %t6568 = alloca i64
  %t6571 = alloca i64
  %t6572 = alloca i64
  %t6576 = alloca i64
  %t6578 = alloca i64
  %t6580 = alloca i64
  %t6581 = alloca i64
  %t6586 = alloca i64
  %t6594 = alloca i64
  %t6595 = alloca i64
  %t6599 = alloca i64
  %t6602 = alloca i64
  %t6605 = alloca i64
  %t6606 = alloca i64
  %t6589 = alloca i64
  %t6610 = alloca i64
  %t6611 = alloca i64
  %t6615 = alloca i64
  %t6618 = alloca i64
  %t6620 = alloca i64
  %t6622 = alloca i64
  %t6623 = alloca i64
  %t6628 = alloca i64
  %t6636 = alloca i64
  %t6639 = alloca i64
  %t6641 = alloca i64
  %t6631 = alloca i64
  %t6647 = alloca i64
  %t6650 = alloca i64
  store i64 %a170, ptr %t6529
  %r6530 = load i64, ptr %t6529
  store i64 %r6530, ptr %t6531
  store i64 0, ptr %t6532
  %r6533 = load i64, ptr %t6531
  %r6534 = load i64, ptr %t6532
  %r6535 = icmp eq i64 %r6533, %r6534
  %r6536 = zext i1 %r6535 to i64
  store i64 %r6536, ptr %t6537
  %r6538 = load i64, ptr %t6537
  store i64 %r6538, ptr %t6539
  %r6540 = load i64, ptr %t6539
  %r6541 = icmp ne i64 %r6540, 0
  br i1 %r6541, label %L6543, label %L6542
L6542:
  %r6544 = load i64, ptr %t6529
  store i64 %r6544, ptr %t6545
  store i64 -1, ptr %t6546
  %r6547 = load i64, ptr %t6545
  %r6548 = load i64, ptr %t6546
  %r6549 = icmp eq i64 %r6547, %r6548
  %r6550 = zext i1 %r6549 to i64
  store i64 %r6550, ptr %t6551
  %r6552 = load i64, ptr %t6551
  store i64 %r6552, ptr %t6539
  br label %L6543
L6543:
  %r6553 = load i64, ptr %t6539
  %r6554 = icmp ne i64 %r6553, 0
  store i64 zeroinitializer, ptr %t6555
  br i1 %r6554, label %L6556, label %L6558
L6556:
  store i64 0, ptr %t6559
  %r6560 = load i64, ptr %t6559
  ret i64 %r6560
L6561:
  store i64 0, ptr %t6555
  br label %L6558
L6558:
  %r6562 = load i64, ptr %t6529
  store i64 %r6562, ptr %t6563
  store i64 8, ptr %t6564
  %r6565 = load i64, ptr %t6563
  %r6566 = load i64, ptr %t6564
  %r6567 = call i64 @rt_wadd(i64 %r6565, i64 %r6566, i64 7)
  store i64 %r6567, ptr %t6568
  %r6569 = load i64, ptr %t6568
  %r6570 = call i64 @rt_peek(i64 %r6569)
  store i64 %r6570, ptr %t6571
  store i64 1, ptr %t6572
  %r6573 = load i64, ptr %t6571
  %r6574 = load i64, ptr %t6572
  %r6575 = call i64 @rt_wsub(i64 %r6573, i64 %r6574, i64 7)
  store i64 %r6575, ptr %t6576
  %r6577 = load i64, ptr %t6576
  store i64 %r6577, ptr %t6578
  %r6579 = load i64, ptr %t6578
  store i64 %r6579, ptr %t6580
  store i64 0, ptr %t6581
  %r6582 = load i64, ptr %t6580
  %r6583 = load i64, ptr %t6581
  %r6584 = icmp sgt i64 %r6582, %r6583
  %r6585 = zext i1 %r6584 to i64
  store i64 %r6585, ptr %t6586
  %r6587 = load i64, ptr %t6586
  %r6588 = icmp ne i64 %r6587, 0
  store i64 zeroinitializer, ptr %t6589
  br i1 %r6588, label %L6590, label %L6592
L6590:
  %r6593 = load i64, ptr %t6529
  store i64 %r6593, ptr %t6594
  store i64 8, ptr %t6595
  %r6596 = load i64, ptr %t6594
  %r6597 = load i64, ptr %t6595
  %r6598 = call i64 @rt_wadd(i64 %r6596, i64 %r6597, i64 7)
  store i64 %r6598, ptr %t6599
  %r6600 = load i64, ptr %t6599
  %r6601 = load i64, ptr %t6578
  store i64 %r6601, ptr %t6602
  %r6603 = load i64, ptr %t6602
  %r6604 = call i64 @rt_poke(i64 %r6600,i64 %r6603)
  store i64 %r6604, ptr %t6605
  store i64 0, ptr %t6606
  %r6607 = load i64, ptr %t6606
  ret i64 %r6607
L6608:
  store i64 0, ptr %t6589
  br label %L6592
L6592:
  %r6609 = load i64, ptr %t6529
  store i64 %r6609, ptr %t6610
  store i64 16, ptr %t6611
  %r6612 = load i64, ptr %t6610
  %r6613 = load i64, ptr %t6611
  %r6614 = call i64 @rt_wadd(i64 %r6612, i64 %r6613, i64 7)
  store i64 %r6614, ptr %t6615
  %r6616 = load i64, ptr %t6615
  %r6617 = call i64 @rt_peek(i64 %r6616)
  store i64 %r6617, ptr %t6618
  %r6619 = load i64, ptr %t6618
  store i64 %r6619, ptr %t6620
  %r6621 = load i64, ptr %t6620
  store i64 %r6621, ptr %t6622
  store i64 0, ptr %t6623
  %r6624 = load i64, ptr %t6622
  %r6625 = load i64, ptr %t6623
  %r6626 = icmp ne i64 %r6624, %r6625
  %r6627 = zext i1 %r6626 to i64
  store i64 %r6627, ptr %t6628
  %r6629 = load i64, ptr %t6628
  %r6630 = icmp ne i64 %r6629, 0
  store i64 zeroinitializer, ptr %t6631
  br i1 %r6630, label %L6632, label %L6634
L6632:
  %r6635 = load i64, ptr %t6620
  store i64 %r6635, ptr %t6636
  %r6637 = load i64, ptr %t6636
  %r6638 = load i64, ptr %t6529
  store i64 %r6638, ptr %t6639
  %r6640 = load i64, ptr %t6639
  store i64 0, ptr %t6641
  %r6642 = load i64, ptr %t6641
  %r6643 = load i64, ptr %t6636
  %r6644 = load i64, ptr %t6639
  %r6645 = load i64, ptr %t6641
  call void @tr_call2v(i64 %r6643, i64 %r6644, i64 %r6645)
  store i64 0, ptr %t6631
  br label %L6634
L6634:
  %r6646 = load i64, ptr %t6529
  store i64 %r6646, ptr %t6647
  %r6648 = load i64, ptr %t6647
  %r6649 = call i64 @rt_box_free(i64 %r6648)
  store i64 %r6649, ptr %t6650
  %r6651 = load i64, ptr %t6650
  ret i64 %r6651
}
define i64 @rt_set_hooks(i64 %a171,i64 %a172) {
entry:
  %t6652 = alloca i64
  %t6653 = alloca i64
  %t6654 = alloca i64
  %t6657 = alloca i64
  %t6660 = alloca i64
  %t6661 = alloca i64
  %t6664 = alloca i64
  %t6667 = alloca i64
  store i64 %a171, ptr %t6652
  store i64 %a172, ptr %t6653
  store i64 11, ptr %t6654
  %r6655 = load i64, ptr %t6654
  %r6656 = load i64, ptr %t6652
  store i64 %r6656, ptr %t6657
  %r6658 = load i64, ptr %t6657
  %r6659 = call i64 @rt_set_st(i64 %r6655,i64 %r6658)
  store i64 %r6659, ptr %t6660
  store i64 12, ptr %t6661
  %r6662 = load i64, ptr %t6661
  %r6663 = load i64, ptr %t6653
  store i64 %r6663, ptr %t6664
  %r6665 = load i64, ptr %t6664
  %r6666 = call i64 @rt_set_st(i64 %r6662,i64 %r6665)
  store i64 %r6666, ptr %t6667
  ret i64 0
}
define i64 @rt_export_enter(i64 %a173,i64 %a174) {
entry:
  %t6668 = alloca i64
  %t6669 = alloca i64
  %t6670 = alloca i64
  %t6673 = alloca i64
  %t6674 = alloca i64
  %t6679 = alloca i64
  %t6686 = alloca i64
  %t6682 = alloca i64
  %t6690 = alloca i64
  %t6693 = alloca i64
  %t6696 = alloca i64
  %t6697 = alloca i64
  store i64 %a173, ptr %t6668
  store i64 %a174, ptr %t6669
  store i64 11, ptr %t6670
  %r6671 = load i64, ptr %t6670
  %r6672 = call i64 @rt_st(i64 %r6671)
  store i64 %r6672, ptr %t6673
  store i64 0, ptr %t6674
  %r6675 = load i64, ptr %t6673
  %r6676 = load i64, ptr %t6674
  %r6677 = icmp ne i64 %r6675, %r6676
  %r6678 = zext i1 %r6677 to i64
  store i64 %r6678, ptr %t6679
  %r6680 = load i64, ptr %t6679
  %r6681 = icmp ne i64 %r6680, 0
  store i64 zeroinitializer, ptr %t6682
  br i1 %r6681, label %L6683, label %L6685
L6683:
  store i64 0, ptr %t6686
  %r6687 = load i64, ptr %t6686
  ret i64 %r6687
L6688:
  store i64 0, ptr %t6682
  br label %L6685
L6685:
  %r6689 = load i64, ptr %t6668
  store i64 %r6689, ptr %t6690
  %r6691 = load i64, ptr %t6690
  %r6692 = load i64, ptr %t6669
  store i64 %r6692, ptr %t6693
  %r6694 = load i64, ptr %t6693
  %r6695 = call i64 @rt_set_hooks(i64 %r6691,i64 %r6694)
  store i64 %r6695, ptr %t6696
  store i64 1, ptr %t6697
  %r6698 = load i64, ptr %t6697
  ret i64 %r6698
}
define i64 @rt_export_leave(i64 %a175) {
entry:
  %t6699 = alloca i64
  %t6701 = alloca i64
  %t6702 = alloca i64
  %t6707 = alloca i64
  %t6710 = alloca i64
  %t6715 = alloca i64
  %t6718 = alloca i64
  %t6719 = alloca i64
  %t6724 = alloca i64
  %t6726 = alloca i64
  %t6731 = alloca i64
  %t6734 = alloca i64
  %t6735 = alloca i64
  %t6740 = alloca i64
  %t6743 = alloca i64
  %t6748 = alloca i64
  %t6751 = alloca i64
  %t6752 = alloca i64
  %t6757 = alloca i64
  %t6766 = alloca i64
  %t6768 = alloca i64
  %t6770 = alloca i64
  %t6771 = alloca i64
  %t6776 = alloca i64
  %t6784 = alloca i64
  %t6779 = alloca i64
  %t6761 = alloca i64
  %t6787 = alloca i64
  %t6788 = alloca i64
  %t6790 = alloca i64
  %t6795 = alloca i64
  %t6796 = alloca i64
  %t6801 = alloca i64
  %t6805 = alloca i64
  %t6807 = alloca i64
  %t6810 = alloca i64
  %t6811 = alloca i64
  %t6815 = alloca i64
  store i64 %a175, ptr %t6699
  %r6700 = load i64, ptr %t6699
  store i64 %r6700, ptr %t6701
  store i64 0, ptr %t6702
  %r6703 = load i64, ptr %t6701
  %r6704 = load i64, ptr %t6702
  %r6705 = icmp eq i64 %r6703, %r6704
  %r6706 = zext i1 %r6705 to i64
  store i64 %r6706, ptr %t6707
  %r6708 = load i64, ptr %t6707
  %r6709 = icmp ne i64 %r6708, 0
  store i64 zeroinitializer, ptr %t6710
  br i1 %r6709, label %L6711, label %L6713
L6711:
  ret i64 0
L6714:
  store i64 0, ptr %t6710
  br label %L6713
L6713:
  store i64 4, ptr %t6715
  %r6716 = load i64, ptr %t6715
  %r6717 = call i64 @rt_st(i64 %r6716)
  store i64 %r6717, ptr %t6718
  store i64 0, ptr %t6719
  %r6720 = load i64, ptr %t6718
  %r6721 = load i64, ptr %t6719
  %r6722 = icmp ne i64 %r6720, %r6721
  %r6723 = zext i1 %r6722 to i64
  store i64 %r6723, ptr %t6724
  %r6725 = load i64, ptr %t6724
  store i64 %r6725, ptr %t6726
  %r6727 = load i64, ptr %t6726
  %r6728 = icmp ne i64 %r6727, 0
  br i1 %r6728, label %L6730, label %L6729
L6729:
  store i64 9, ptr %t6731
  %r6732 = load i64, ptr %t6731
  %r6733 = call i64 @rt_st(i64 %r6732)
  store i64 %r6733, ptr %t6734
  store i64 0, ptr %t6735
  %r6736 = load i64, ptr %t6734
  %r6737 = load i64, ptr %t6735
  %r6738 = icmp ne i64 %r6736, %r6737
  %r6739 = zext i1 %r6738 to i64
  store i64 %r6739, ptr %t6740
  %r6741 = load i64, ptr %t6740
  store i64 %r6741, ptr %t6726
  br label %L6730
L6730:
  %r6742 = load i64, ptr %t6726
  store i64 %r6742, ptr %t6743
  %r6744 = load i64, ptr %t6743
  %r6745 = icmp ne i64 %r6744, 0
  br i1 %r6745, label %L6747, label %L6746
L6746:
  store i64 10, ptr %t6748
  %r6749 = load i64, ptr %t6748
  %r6750 = call i64 @rt_st(i64 %r6749)
  store i64 %r6750, ptr %t6751
  store i64 0, ptr %t6752
  %r6753 = load i64, ptr %t6751
  %r6754 = load i64, ptr %t6752
  %r6755 = icmp ne i64 %r6753, %r6754
  %r6756 = zext i1 %r6755 to i64
  store i64 %r6756, ptr %t6757
  %r6758 = load i64, ptr %t6757
  store i64 %r6758, ptr %t6743
  br label %L6747
L6747:
  %r6759 = load i64, ptr %t6743
  %r6760 = icmp ne i64 %r6759, 0
  store i64 zeroinitializer, ptr %t6761
  br i1 %r6760, label %L6762, label %L6764
L6762:
  %r6765 = call i64 @tr_stats_wanted()
  store i64 %r6765, ptr %t6766
  %r6767 = load i64, ptr %t6766
  store i64 %r6767, ptr %t6768
  %r6769 = load i64, ptr %t6768
  store i64 %r6769, ptr %t6770
  store i64 0, ptr %t6771
  %r6772 = load i64, ptr %t6770
  %r6773 = load i64, ptr %t6771
  %r6774 = icmp ne i64 %r6772, %r6773
  %r6775 = zext i1 %r6774 to i64
  store i64 %r6775, ptr %t6776
  %r6777 = load i64, ptr %t6776
  %r6778 = icmp ne i64 %r6777, 0
  store i64 zeroinitializer, ptr %t6779
  br i1 %r6778, label %L6780, label %L6782
L6780:
  %r6783 = call i64 @rt_report_leak()
  store i64 %r6783, ptr %t6784
  store i64 0, ptr %t6779
  br label %L6782
L6782:
  %r6785 = load i64, ptr %t6779
  store i64 %r6785, ptr %t6761
  br label %L6764
L6764:
  %r6786 = call i64 @rt_free_tables()
  store i64 %r6786, ptr %t6787
  store i64 0, ptr %t6788
  %r6789 = load i64, ptr %t6788
  store i64 %r6789, ptr %t6790
  br label %L6791
L6791:
  %r6794 = load i64, ptr %t6790
  store i64 %r6794, ptr %t6795
  store i64 16, ptr %t6796
  %r6797 = load i64, ptr %t6795
  %r6798 = load i64, ptr %t6796
  %r6799 = icmp slt i64 %r6797, %r6798
  %r6800 = zext i1 %r6799 to i64
  store i64 %r6800, ptr %t6801
  %r6802 = load i64, ptr %t6801
  %r6803 = icmp ne i64 %r6802, 0
  br i1 %r6803, label %L6792, label %L6793
L6792:
  %r6804 = load i64, ptr %t6790
  store i64 %r6804, ptr %t6805
  %r6806 = load i64, ptr %t6805
  store i64 0, ptr %t6807
  %r6808 = load i64, ptr %t6807
  %r6809 = call i64 @rt_set_st(i64 %r6806,i64 %r6808)
  store i64 %r6809, ptr %t6810
  store i64 1, ptr %t6811
  %r6812 = load i64, ptr %t6790
  %r6813 = load i64, ptr %t6811
  %r6814 = call i64 @rt_wadd(i64 %r6812, i64 %r6813, i64 7)
  store i64 %r6814, ptr %t6815
  %r6816 = load i64, ptr %t6815
  store i64 %r6816, ptr %t6790
  br label %L6791
L6793:
  ret i64 0
}
define i64 @rt_runtime_init() {
entry:
  %t6818 = alloca i64
  %t6820 = alloca i64
  %t6822 = alloca i64
  %t6823 = alloca i64
  %t6828 = alloca i64
  %t6835 = alloca i64
  %t6837 = alloca i64
  %t6840 = alloca i64
  %t6841 = alloca i64
  %t6843 = alloca i64
  %t6846 = alloca i64
  %t6831 = alloca i64
  %r6817 = call i64 @tr_stats_wanted()
  store i64 %r6817, ptr %t6818
  %r6819 = load i64, ptr %t6818
  store i64 %r6819, ptr %t6820
  %r6821 = load i64, ptr %t6820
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
  store i64 13, ptr %t6835
  %r6836 = load i64, ptr %t6835
  store i64 1, ptr %t6837
  %r6838 = load i64, ptr %t6837
  %r6839 = call i64 @rt_set_st(i64 %r6836,i64 %r6838)
  store i64 %r6839, ptr %t6840
  store i64 3, ptr %t6841
  %r6842 = load i64, ptr %t6841
  store i64 1, ptr %t6843
  %r6844 = load i64, ptr %t6843
  %r6845 = call i64 @rt_set_shared(i64 %r6842,i64 %r6844)
  store i64 %r6845, ptr %t6846
  call void @tr_at_exit()
  store i64 0, ptr %t6831
  br label %L6834
L6834:
  %r6847 = load i64, ptr %t6831
  ret i64 %r6847
}
define i64 @rt_set_stats(i64 %a176) {
entry:
  %t6848 = alloca i64
  %t6849 = alloca i64
  %t6852 = alloca i64
  %t6855 = alloca i64
  store i64 %a176, ptr %t6848
  store i64 13, ptr %t6849
  %r6850 = load i64, ptr %t6849
  %r6851 = load i64, ptr %t6848
  store i64 %r6851, ptr %t6852
  %r6853 = load i64, ptr %t6852
  %r6854 = call i64 @rt_set_st(i64 %r6850,i64 %r6853)
  store i64 %r6854, ptr %t6855
  ret i64 0
}
define i64 @rt_runtime_finish() {
entry:
  %t6856 = alloca i64
  %t6859 = alloca i64
  %t6860 = alloca i64
  %t6865 = alloca i64
  %t6868 = alloca i64
  %t6874 = alloca i64
  %t6875 = alloca i64
  %t6878 = alloca i64
  %t6881 = alloca i64
  %t6883 = alloca i64
  %t6884 = alloca i64
  %t6887 = alloca i64
  %t6890 = alloca i64
  %t6892 = alloca i64
  %t6893 = alloca i64
  %t6896 = alloca i64
  %t6899 = alloca i64
  %t6901 = alloca i64
  %t6902 = alloca i64
  %t6905 = alloca i64
  %t6908 = alloca i64
  %t6910 = alloca i64
  %t6911 = alloca i64
  %t6914 = alloca i64
  %t6917 = alloca i64
  %t6918 = alloca i64
  %t6921 = alloca i64
  store i64 13, ptr %t6856
  %r6857 = load i64, ptr %t6856
  %r6858 = call i64 @rt_st(i64 %r6857)
  store i64 %r6858, ptr %t6859
  store i64 0, ptr %t6860
  %r6861 = load i64, ptr %t6859
  %r6862 = load i64, ptr %t6860
  %r6863 = icmp eq i64 %r6861, %r6862
  %r6864 = zext i1 %r6863 to i64
  store i64 %r6864, ptr %t6865
  %r6866 = load i64, ptr %t6865
  %r6867 = icmp ne i64 %r6866, 0
  store i64 zeroinitializer, ptr %t6868
  br i1 %r6867, label %L6869, label %L6871
L6869:
  ret i64 0
L6872:
  store i64 0, ptr %t6868
  br label %L6871
L6871:
  %r6873 = call i64 @rt_m_stats_a()
  store i64 %r6873, ptr %t6874
  store i64 4, ptr %t6875
  %r6876 = load i64, ptr %t6875
  %r6877 = call i64 @rt_st(i64 %r6876)
  store i64 %r6877, ptr %t6878
  %r6879 = load i64, ptr %t6878
  %r6880 = call i64 @rt_err_int(i64 %r6879)
  store i64 %r6880, ptr %t6881
  %r6882 = call i64 @rt_m_stats_b()
  store i64 %r6882, ptr %t6883
  store i64 9, ptr %t6884
  %r6885 = load i64, ptr %t6884
  %r6886 = call i64 @rt_st(i64 %r6885)
  store i64 %r6886, ptr %t6887
  %r6888 = load i64, ptr %t6887
  %r6889 = call i64 @rt_err_int(i64 %r6888)
  store i64 %r6889, ptr %t6890
  %r6891 = call i64 @rt_m_stats_c()
  store i64 %r6891, ptr %t6892
  store i64 10, ptr %t6893
  %r6894 = load i64, ptr %t6893
  %r6895 = call i64 @rt_st(i64 %r6894)
  store i64 %r6895, ptr %t6896
  %r6897 = load i64, ptr %t6896
  %r6898 = call i64 @rt_err_int(i64 %r6897)
  store i64 %r6898, ptr %t6899
  %r6900 = call i64 @rt_m_stats_d()
  store i64 %r6900, ptr %t6901
  store i64 1, ptr %t6902
  %r6903 = load i64, ptr %t6902
  %r6904 = call i64 @rt_st(i64 %r6903)
  store i64 %r6904, ptr %t6905
  %r6906 = load i64, ptr %t6905
  %r6907 = call i64 @rt_err_int(i64 %r6906)
  store i64 %r6907, ptr %t6908
  %r6909 = call i64 @rt_m_stats_b()
  store i64 %r6909, ptr %t6910
  store i64 6, ptr %t6911
  %r6912 = load i64, ptr %t6911
  %r6913 = call i64 @rt_st(i64 %r6912)
  store i64 %r6913, ptr %t6914
  %r6915 = load i64, ptr %t6914
  %r6916 = call i64 @rt_err_int(i64 %r6915)
  store i64 %r6916, ptr %t6917
  store i64 10, ptr %t6918
  %r6919 = load i64, ptr %t6918
  %r6920 = call i64 @rt_err(i64 %r6919)
  store i64 %r6920, ptr %t6921
  ret i64 0
}
define i64 @rt_m_task_args() {
entry:
  %t6922 = alloca i64
  %t6925 = alloca i64
  %t6926 = alloca i64
  %t6929 = alloca i64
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
  %t7018 = alloca i64
  %t7021 = alloca i64
  %t7022 = alloca i64
  %t7025 = alloca i64
  %t7026 = alloca i64
  %t7029 = alloca i64
  store i64 105, ptr %t6922
  %r6923 = load i64, ptr %t6922
  %r6924 = call i64 @rt_err(i64 %r6923)
  store i64 %r6924, ptr %t6925
  store i64 110, ptr %t6926
  %r6927 = load i64, ptr %t6926
  %r6928 = call i64 @rt_err(i64 %r6927)
  store i64 %r6928, ptr %t6929
  store i64 118, ptr %t6930
  %r6931 = load i64, ptr %t6930
  %r6932 = call i64 @rt_err(i64 %r6931)
  store i64 %r6932, ptr %t6933
  store i64 97, ptr %t6934
  %r6935 = load i64, ptr %t6934
  %r6936 = call i64 @rt_err(i64 %r6935)
  store i64 %r6936, ptr %t6937
  store i64 108, ptr %t6938
  %r6939 = load i64, ptr %t6938
  %r6940 = call i64 @rt_err(i64 %r6939)
  store i64 %r6940, ptr %t6941
  store i64 105, ptr %t6942
  %r6943 = load i64, ptr %t6942
  %r6944 = call i64 @rt_err(i64 %r6943)
  store i64 %r6944, ptr %t6945
  store i64 100, ptr %t6946
  %r6947 = load i64, ptr %t6946
  %r6948 = call i64 @rt_err(i64 %r6947)
  store i64 %r6948, ptr %t6949
  store i64 32, ptr %t6950
  %r6951 = load i64, ptr %t6950
  %r6952 = call i64 @rt_err(i64 %r6951)
  store i64 %r6952, ptr %t6953
  store i64 116, ptr %t6954
  %r6955 = load i64, ptr %t6954
  %r6956 = call i64 @rt_err(i64 %r6955)
  store i64 %r6956, ptr %t6957
  store i64 97, ptr %t6958
  %r6959 = load i64, ptr %t6958
  %r6960 = call i64 @rt_err(i64 %r6959)
  store i64 %r6960, ptr %t6961
  store i64 115, ptr %t6962
  %r6963 = load i64, ptr %t6962
  %r6964 = call i64 @rt_err(i64 %r6963)
  store i64 %r6964, ptr %t6965
  store i64 107, ptr %t6966
  %r6967 = load i64, ptr %t6966
  %r6968 = call i64 @rt_err(i64 %r6967)
  store i64 %r6968, ptr %t6969
  store i64 32, ptr %t6970
  %r6971 = load i64, ptr %t6970
  %r6972 = call i64 @rt_err(i64 %r6971)
  store i64 %r6972, ptr %t6973
  store i64 97, ptr %t6974
  %r6975 = load i64, ptr %t6974
  %r6976 = call i64 @rt_err(i64 %r6975)
  store i64 %r6976, ptr %t6977
  store i64 114, ptr %t6978
  %r6979 = load i64, ptr %t6978
  %r6980 = call i64 @rt_err(i64 %r6979)
  store i64 %r6980, ptr %t6981
  store i64 103, ptr %t6982
  %r6983 = load i64, ptr %t6982
  %r6984 = call i64 @rt_err(i64 %r6983)
  store i64 %r6984, ptr %t6985
  store i64 117, ptr %t6986
  %r6987 = load i64, ptr %t6986
  %r6988 = call i64 @rt_err(i64 %r6987)
  store i64 %r6988, ptr %t6989
  store i64 109, ptr %t6990
  %r6991 = load i64, ptr %t6990
  %r6992 = call i64 @rt_err(i64 %r6991)
  store i64 %r6992, ptr %t6993
  store i64 101, ptr %t6994
  %r6995 = load i64, ptr %t6994
  %r6996 = call i64 @rt_err(i64 %r6995)
  store i64 %r6996, ptr %t6997
  store i64 110, ptr %t6998
  %r6999 = load i64, ptr %t6998
  %r7000 = call i64 @rt_err(i64 %r6999)
  store i64 %r7000, ptr %t7001
  store i64 116, ptr %t7002
  %r7003 = load i64, ptr %t7002
  %r7004 = call i64 @rt_err(i64 %r7003)
  store i64 %r7004, ptr %t7005
  store i64 32, ptr %t7006
  %r7007 = load i64, ptr %t7006
  %r7008 = call i64 @rt_err(i64 %r7007)
  store i64 %r7008, ptr %t7009
  store i64 97, ptr %t7010
  %r7011 = load i64, ptr %t7010
  %r7012 = call i64 @rt_err(i64 %r7011)
  store i64 %r7012, ptr %t7013
  store i64 114, ptr %t7014
  %r7015 = load i64, ptr %t7014
  %r7016 = call i64 @rt_err(i64 %r7015)
  store i64 %r7016, ptr %t7017
  store i64 114, ptr %t7018
  %r7019 = load i64, ptr %t7018
  %r7020 = call i64 @rt_err(i64 %r7019)
  store i64 %r7020, ptr %t7021
  store i64 97, ptr %t7022
  %r7023 = load i64, ptr %t7022
  %r7024 = call i64 @rt_err(i64 %r7023)
  store i64 %r7024, ptr %t7025
  store i64 121, ptr %t7026
  %r7027 = load i64, ptr %t7026
  %r7028 = call i64 @rt_err(i64 %r7027)
  store i64 %r7028, ptr %t7029
  ret i64 0
}
define i64 @rt_m_task_alloc() {
entry:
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
  store i64 116, ptr %t7030
  %r7031 = load i64, ptr %t7030
  %r7032 = call i64 @rt_err(i64 %r7031)
  store i64 %r7032, ptr %t7033
  store i64 97, ptr %t7034
  %r7035 = load i64, ptr %t7034
  %r7036 = call i64 @rt_err(i64 %r7035)
  store i64 %r7036, ptr %t7037
  store i64 115, ptr %t7038
  %r7039 = load i64, ptr %t7038
  %r7040 = call i64 @rt_err(i64 %r7039)
  store i64 %r7040, ptr %t7041
  store i64 107, ptr %t7042
  %r7043 = load i64, ptr %t7042
  %r7044 = call i64 @rt_err(i64 %r7043)
  store i64 %r7044, ptr %t7045
  store i64 32, ptr %t7046
  %r7047 = load i64, ptr %t7046
  %r7048 = call i64 @rt_err(i64 %r7047)
  store i64 %r7048, ptr %t7049
  store i64 97, ptr %t7050
  %r7051 = load i64, ptr %t7050
  %r7052 = call i64 @rt_err(i64 %r7051)
  store i64 %r7052, ptr %t7053
  store i64 108, ptr %t7054
  %r7055 = load i64, ptr %t7054
  %r7056 = call i64 @rt_err(i64 %r7055)
  store i64 %r7056, ptr %t7057
  store i64 108, ptr %t7058
  %r7059 = load i64, ptr %t7058
  %r7060 = call i64 @rt_err(i64 %r7059)
  store i64 %r7060, ptr %t7061
  store i64 111, ptr %t7062
  %r7063 = load i64, ptr %t7062
  %r7064 = call i64 @rt_err(i64 %r7063)
  store i64 %r7064, ptr %t7065
  store i64 99, ptr %t7066
  %r7067 = load i64, ptr %t7066
  %r7068 = call i64 @rt_err(i64 %r7067)
  store i64 %r7068, ptr %t7069
  store i64 97, ptr %t7070
  %r7071 = load i64, ptr %t7070
  %r7072 = call i64 @rt_err(i64 %r7071)
  store i64 %r7072, ptr %t7073
  store i64 116, ptr %t7074
  %r7075 = load i64, ptr %t7074
  %r7076 = call i64 @rt_err(i64 %r7075)
  store i64 %r7076, ptr %t7077
  store i64 105, ptr %t7078
  %r7079 = load i64, ptr %t7078
  %r7080 = call i64 @rt_err(i64 %r7079)
  store i64 %r7080, ptr %t7081
  store i64 111, ptr %t7082
  %r7083 = load i64, ptr %t7082
  %r7084 = call i64 @rt_err(i64 %r7083)
  store i64 %r7084, ptr %t7085
  store i64 110, ptr %t7086
  %r7087 = load i64, ptr %t7086
  %r7088 = call i64 @rt_err(i64 %r7087)
  store i64 %r7088, ptr %t7089
  store i64 32, ptr %t7090
  %r7091 = load i64, ptr %t7090
  %r7092 = call i64 @rt_err(i64 %r7091)
  store i64 %r7092, ptr %t7093
  store i64 102, ptr %t7094
  %r7095 = load i64, ptr %t7094
  %r7096 = call i64 @rt_err(i64 %r7095)
  store i64 %r7096, ptr %t7097
  store i64 97, ptr %t7098
  %r7099 = load i64, ptr %t7098
  %r7100 = call i64 @rt_err(i64 %r7099)
  store i64 %r7100, ptr %t7101
  store i64 105, ptr %t7102
  %r7103 = load i64, ptr %t7102
  %r7104 = call i64 @rt_err(i64 %r7103)
  store i64 %r7104, ptr %t7105
  store i64 108, ptr %t7106
  %r7107 = load i64, ptr %t7106
  %r7108 = call i64 @rt_err(i64 %r7107)
  store i64 %r7108, ptr %t7109
  store i64 101, ptr %t7110
  %r7111 = load i64, ptr %t7110
  %r7112 = call i64 @rt_err(i64 %r7111)
  store i64 %r7112, ptr %t7113
  store i64 100, ptr %t7114
  %r7115 = load i64, ptr %t7114
  %r7116 = call i64 @rt_err(i64 %r7115)
  store i64 %r7116, ptr %t7117
  ret i64 0
}
define i64 @rt_m_task_input() {
entry:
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
  %t7230 = alloca i64
  %t7233 = alloca i64
  %t7234 = alloca i64
  %t7237 = alloca i64
  %t7238 = alloca i64
  %t7241 = alloca i64
  store i64 116, ptr %t7118
  %r7119 = load i64, ptr %t7118
  %r7120 = call i64 @rt_err(i64 %r7119)
  store i64 %r7120, ptr %t7121
  store i64 97, ptr %t7122
  %r7123 = load i64, ptr %t7122
  %r7124 = call i64 @rt_err(i64 %r7123)
  store i64 %r7124, ptr %t7125
  store i64 115, ptr %t7126
  %r7127 = load i64, ptr %t7126
  %r7128 = call i64 @rt_err(i64 %r7127)
  store i64 %r7128, ptr %t7129
  store i64 107, ptr %t7130
  %r7131 = load i64, ptr %t7130
  %r7132 = call i64 @rt_err(i64 %r7131)
  store i64 %r7132, ptr %t7133
  store i64 32, ptr %t7134
  %r7135 = load i64, ptr %t7134
  %r7136 = call i64 @rt_err(i64 %r7135)
  store i64 %r7136, ptr %t7137
  store i64 97, ptr %t7138
  %r7139 = load i64, ptr %t7138
  %r7140 = call i64 @rt_err(i64 %r7139)
  store i64 %r7140, ptr %t7141
  store i64 114, ptr %t7142
  %r7143 = load i64, ptr %t7142
  %r7144 = call i64 @rt_err(i64 %r7143)
  store i64 %r7144, ptr %t7145
  store i64 103, ptr %t7146
  %r7147 = load i64, ptr %t7146
  %r7148 = call i64 @rt_err(i64 %r7147)
  store i64 %r7148, ptr %t7149
  store i64 117, ptr %t7150
  %r7151 = load i64, ptr %t7150
  %r7152 = call i64 @rt_err(i64 %r7151)
  store i64 %r7152, ptr %t7153
  store i64 109, ptr %t7154
  %r7155 = load i64, ptr %t7154
  %r7156 = call i64 @rt_err(i64 %r7155)
  store i64 %r7156, ptr %t7157
  store i64 101, ptr %t7158
  %r7159 = load i64, ptr %t7158
  %r7160 = call i64 @rt_err(i64 %r7159)
  store i64 %r7160, ptr %t7161
  store i64 110, ptr %t7162
  %r7163 = load i64, ptr %t7162
  %r7164 = call i64 @rt_err(i64 %r7163)
  store i64 %r7164, ptr %t7165
  store i64 116, ptr %t7166
  %r7167 = load i64, ptr %t7166
  %r7168 = call i64 @rt_err(i64 %r7167)
  store i64 %r7168, ptr %t7169
  store i64 32, ptr %t7170
  %r7171 = load i64, ptr %t7170
  %r7172 = call i64 @rt_err(i64 %r7171)
  store i64 %r7172, ptr %t7173
  store i64 97, ptr %t7174
  %r7175 = load i64, ptr %t7174
  %r7176 = call i64 @rt_err(i64 %r7175)
  store i64 %r7176, ptr %t7177
  store i64 108, ptr %t7178
  %r7179 = load i64, ptr %t7178
  %r7180 = call i64 @rt_err(i64 %r7179)
  store i64 %r7180, ptr %t7181
  store i64 108, ptr %t7182
  %r7183 = load i64, ptr %t7182
  %r7184 = call i64 @rt_err(i64 %r7183)
  store i64 %r7184, ptr %t7185
  store i64 111, ptr %t7186
  %r7187 = load i64, ptr %t7186
  %r7188 = call i64 @rt_err(i64 %r7187)
  store i64 %r7188, ptr %t7189
  store i64 99, ptr %t7190
  %r7191 = load i64, ptr %t7190
  %r7192 = call i64 @rt_err(i64 %r7191)
  store i64 %r7192, ptr %t7193
  store i64 97, ptr %t7194
  %r7195 = load i64, ptr %t7194
  %r7196 = call i64 @rt_err(i64 %r7195)
  store i64 %r7196, ptr %t7197
  store i64 116, ptr %t7198
  %r7199 = load i64, ptr %t7198
  %r7200 = call i64 @rt_err(i64 %r7199)
  store i64 %r7200, ptr %t7201
  store i64 105, ptr %t7202
  %r7203 = load i64, ptr %t7202
  %r7204 = call i64 @rt_err(i64 %r7203)
  store i64 %r7204, ptr %t7205
  store i64 111, ptr %t7206
  %r7207 = load i64, ptr %t7206
  %r7208 = call i64 @rt_err(i64 %r7207)
  store i64 %r7208, ptr %t7209
  store i64 110, ptr %t7210
  %r7211 = load i64, ptr %t7210
  %r7212 = call i64 @rt_err(i64 %r7211)
  store i64 %r7212, ptr %t7213
  store i64 32, ptr %t7214
  %r7215 = load i64, ptr %t7214
  %r7216 = call i64 @rt_err(i64 %r7215)
  store i64 %r7216, ptr %t7217
  store i64 102, ptr %t7218
  %r7219 = load i64, ptr %t7218
  %r7220 = call i64 @rt_err(i64 %r7219)
  store i64 %r7220, ptr %t7221
  store i64 97, ptr %t7222
  %r7223 = load i64, ptr %t7222
  %r7224 = call i64 @rt_err(i64 %r7223)
  store i64 %r7224, ptr %t7225
  store i64 105, ptr %t7226
  %r7227 = load i64, ptr %t7226
  %r7228 = call i64 @rt_err(i64 %r7227)
  store i64 %r7228, ptr %t7229
  store i64 108, ptr %t7230
  %r7231 = load i64, ptr %t7230
  %r7232 = call i64 @rt_err(i64 %r7231)
  store i64 %r7232, ptr %t7233
  store i64 101, ptr %t7234
  %r7235 = load i64, ptr %t7234
  %r7236 = call i64 @rt_err(i64 %r7235)
  store i64 %r7236, ptr %t7237
  store i64 100, ptr %t7238
  %r7239 = load i64, ptr %t7238
  %r7240 = call i64 @rt_err(i64 %r7239)
  store i64 %r7240, ptr %t7241
  ret i64 0
}
define i64 @rt_m_task_start() {
entry:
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
  store i64 119, ptr %t7242
  %r7243 = load i64, ptr %t7242
  %r7244 = call i64 @rt_err(i64 %r7243)
  store i64 %r7244, ptr %t7245
  store i64 111, ptr %t7246
  %r7247 = load i64, ptr %t7246
  %r7248 = call i64 @rt_err(i64 %r7247)
  store i64 %r7248, ptr %t7249
  store i64 114, ptr %t7250
  %r7251 = load i64, ptr %t7250
  %r7252 = call i64 @rt_err(i64 %r7251)
  store i64 %r7252, ptr %t7253
  store i64 107, ptr %t7254
  %r7255 = load i64, ptr %t7254
  %r7256 = call i64 @rt_err(i64 %r7255)
  store i64 %r7256, ptr %t7257
  store i64 101, ptr %t7258
  %r7259 = load i64, ptr %t7258
  %r7260 = call i64 @rt_err(i64 %r7259)
  store i64 %r7260, ptr %t7261
  store i64 114, ptr %t7262
  %r7263 = load i64, ptr %t7262
  %r7264 = call i64 @rt_err(i64 %r7263)
  store i64 %r7264, ptr %t7265
  store i64 32, ptr %t7266
  %r7267 = load i64, ptr %t7266
  %r7268 = call i64 @rt_err(i64 %r7267)
  store i64 %r7268, ptr %t7269
  store i64 99, ptr %t7270
  %r7271 = load i64, ptr %t7270
  %r7272 = call i64 @rt_err(i64 %r7271)
  store i64 %r7272, ptr %t7273
  store i64 114, ptr %t7274
  %r7275 = load i64, ptr %t7274
  %r7276 = call i64 @rt_err(i64 %r7275)
  store i64 %r7276, ptr %t7277
  store i64 101, ptr %t7278
  %r7279 = load i64, ptr %t7278
  %r7280 = call i64 @rt_err(i64 %r7279)
  store i64 %r7280, ptr %t7281
  store i64 97, ptr %t7282
  %r7283 = load i64, ptr %t7282
  %r7284 = call i64 @rt_err(i64 %r7283)
  store i64 %r7284, ptr %t7285
  store i64 116, ptr %t7286
  %r7287 = load i64, ptr %t7286
  %r7288 = call i64 @rt_err(i64 %r7287)
  store i64 %r7288, ptr %t7289
  store i64 105, ptr %t7290
  %r7291 = load i64, ptr %t7290
  %r7292 = call i64 @rt_err(i64 %r7291)
  store i64 %r7292, ptr %t7293
  store i64 111, ptr %t7294
  %r7295 = load i64, ptr %t7294
  %r7296 = call i64 @rt_err(i64 %r7295)
  store i64 %r7296, ptr %t7297
  store i64 110, ptr %t7298
  %r7299 = load i64, ptr %t7298
  %r7300 = call i64 @rt_err(i64 %r7299)
  store i64 %r7300, ptr %t7301
  store i64 32, ptr %t7302
  %r7303 = load i64, ptr %t7302
  %r7304 = call i64 @rt_err(i64 %r7303)
  store i64 %r7304, ptr %t7305
  store i64 102, ptr %t7306
  %r7307 = load i64, ptr %t7306
  %r7308 = call i64 @rt_err(i64 %r7307)
  store i64 %r7308, ptr %t7309
  store i64 97, ptr %t7310
  %r7311 = load i64, ptr %t7310
  %r7312 = call i64 @rt_err(i64 %r7311)
  store i64 %r7312, ptr %t7313
  store i64 105, ptr %t7314
  %r7315 = load i64, ptr %t7314
  %r7316 = call i64 @rt_err(i64 %r7315)
  store i64 %r7316, ptr %t7317
  store i64 108, ptr %t7318
  %r7319 = load i64, ptr %t7318
  %r7320 = call i64 @rt_err(i64 %r7319)
  store i64 %r7320, ptr %t7321
  store i64 101, ptr %t7322
  %r7323 = load i64, ptr %t7322
  %r7324 = call i64 @rt_err(i64 %r7323)
  store i64 %r7324, ptr %t7325
  store i64 100, ptr %t7326
  %r7327 = load i64, ptr %t7326
  %r7328 = call i64 @rt_err(i64 %r7327)
  store i64 %r7328, ptr %t7329
  ret i64 0
}
define i64 @rt_m_task_join() {
entry:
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
  %t7370 = alloca i64
  %t7373 = alloca i64
  store i64 106, ptr %t7330
  %r7331 = load i64, ptr %t7330
  %r7332 = call i64 @rt_err(i64 %r7331)
  store i64 %r7332, ptr %t7333
  store i64 111, ptr %t7334
  %r7335 = load i64, ptr %t7334
  %r7336 = call i64 @rt_err(i64 %r7335)
  store i64 %r7336, ptr %t7337
  store i64 105, ptr %t7338
  %r7339 = load i64, ptr %t7338
  %r7340 = call i64 @rt_err(i64 %r7339)
  store i64 %r7340, ptr %t7341
  store i64 110, ptr %t7342
  %r7343 = load i64, ptr %t7342
  %r7344 = call i64 @rt_err(i64 %r7343)
  store i64 %r7344, ptr %t7345
  store i64 32, ptr %t7346
  %r7347 = load i64, ptr %t7346
  %r7348 = call i64 @rt_err(i64 %r7347)
  store i64 %r7348, ptr %t7349
  store i64 102, ptr %t7350
  %r7351 = load i64, ptr %t7350
  %r7352 = call i64 @rt_err(i64 %r7351)
  store i64 %r7352, ptr %t7353
  store i64 97, ptr %t7354
  %r7355 = load i64, ptr %t7354
  %r7356 = call i64 @rt_err(i64 %r7355)
  store i64 %r7356, ptr %t7357
  store i64 105, ptr %t7358
  %r7359 = load i64, ptr %t7358
  %r7360 = call i64 @rt_err(i64 %r7359)
  store i64 %r7360, ptr %t7361
  store i64 108, ptr %t7362
  %r7363 = load i64, ptr %t7362
  %r7364 = call i64 @rt_err(i64 %r7363)
  store i64 %r7364, ptr %t7365
  store i64 101, ptr %t7366
  %r7367 = load i64, ptr %t7366
  %r7368 = call i64 @rt_err(i64 %r7367)
  store i64 %r7368, ptr %t7369
  store i64 100, ptr %t7370
  %r7371 = load i64, ptr %t7370
  %r7372 = call i64 @rt_err(i64 %r7371)
  store i64 %r7372, ptr %t7373
  ret i64 0
}
define i64 @rt_m_sig_alloc() {
entry:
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
  store i64 115, ptr %t7374
  %r7375 = load i64, ptr %t7374
  %r7376 = call i64 @rt_err(i64 %r7375)
  store i64 %r7376, ptr %t7377
  store i64 105, ptr %t7378
  %r7379 = load i64, ptr %t7378
  %r7380 = call i64 @rt_err(i64 %r7379)
  store i64 %r7380, ptr %t7381
  store i64 103, ptr %t7382
  %r7383 = load i64, ptr %t7382
  %r7384 = call i64 @rt_err(i64 %r7383)
  store i64 %r7384, ptr %t7385
  store i64 110, ptr %t7386
  %r7387 = load i64, ptr %t7386
  %r7388 = call i64 @rt_err(i64 %r7387)
  store i64 %r7388, ptr %t7389
  store i64 97, ptr %t7390
  %r7391 = load i64, ptr %t7390
  %r7392 = call i64 @rt_err(i64 %r7391)
  store i64 %r7392, ptr %t7393
  store i64 108, ptr %t7394
  %r7395 = load i64, ptr %t7394
  %r7396 = call i64 @rt_err(i64 %r7395)
  store i64 %r7396, ptr %t7397
  store i64 32, ptr %t7398
  %r7399 = load i64, ptr %t7398
  %r7400 = call i64 @rt_err(i64 %r7399)
  store i64 %r7400, ptr %t7401
  store i64 97, ptr %t7402
  %r7403 = load i64, ptr %t7402
  %r7404 = call i64 @rt_err(i64 %r7403)
  store i64 %r7404, ptr %t7405
  store i64 108, ptr %t7406
  %r7407 = load i64, ptr %t7406
  %r7408 = call i64 @rt_err(i64 %r7407)
  store i64 %r7408, ptr %t7409
  store i64 108, ptr %t7410
  %r7411 = load i64, ptr %t7410
  %r7412 = call i64 @rt_err(i64 %r7411)
  store i64 %r7412, ptr %t7413
  store i64 111, ptr %t7414
  %r7415 = load i64, ptr %t7414
  %r7416 = call i64 @rt_err(i64 %r7415)
  store i64 %r7416, ptr %t7417
  store i64 99, ptr %t7418
  %r7419 = load i64, ptr %t7418
  %r7420 = call i64 @rt_err(i64 %r7419)
  store i64 %r7420, ptr %t7421
  store i64 97, ptr %t7422
  %r7423 = load i64, ptr %t7422
  %r7424 = call i64 @rt_err(i64 %r7423)
  store i64 %r7424, ptr %t7425
  store i64 116, ptr %t7426
  %r7427 = load i64, ptr %t7426
  %r7428 = call i64 @rt_err(i64 %r7427)
  store i64 %r7428, ptr %t7429
  store i64 105, ptr %t7430
  %r7431 = load i64, ptr %t7430
  %r7432 = call i64 @rt_err(i64 %r7431)
  store i64 %r7432, ptr %t7433
  store i64 111, ptr %t7434
  %r7435 = load i64, ptr %t7434
  %r7436 = call i64 @rt_err(i64 %r7435)
  store i64 %r7436, ptr %t7437
  store i64 110, ptr %t7438
  %r7439 = load i64, ptr %t7438
  %r7440 = call i64 @rt_err(i64 %r7439)
  store i64 %r7440, ptr %t7441
  store i64 32, ptr %t7442
  %r7443 = load i64, ptr %t7442
  %r7444 = call i64 @rt_err(i64 %r7443)
  store i64 %r7444, ptr %t7445
  store i64 102, ptr %t7446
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
  store i64 108, ptr %t7458
  %r7459 = load i64, ptr %t7458
  %r7460 = call i64 @rt_err(i64 %r7459)
  store i64 %r7460, ptr %t7461
  store i64 101, ptr %t7462
  %r7463 = load i64, ptr %t7462
  %r7464 = call i64 @rt_err(i64 %r7463)
  store i64 %r7464, ptr %t7465
  store i64 100, ptr %t7466
  %r7467 = load i64, ptr %t7466
  %r7468 = call i64 @rt_err(i64 %r7467)
  store i64 %r7468, ptr %t7469
  ret i64 0
}
define i64 @rt_m_sig_wait() {
entry:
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
  store i64 115, ptr %t7470
  %r7471 = load i64, ptr %t7470
  %r7472 = call i64 @rt_err(i64 %r7471)
  store i64 %r7472, ptr %t7473
  store i64 105, ptr %t7474
  %r7475 = load i64, ptr %t7474
  %r7476 = call i64 @rt_err(i64 %r7475)
  store i64 %r7476, ptr %t7477
  store i64 103, ptr %t7478
  %r7479 = load i64, ptr %t7478
  %r7480 = call i64 @rt_err(i64 %r7479)
  store i64 %r7480, ptr %t7481
  store i64 110, ptr %t7482
  %r7483 = load i64, ptr %t7482
  %r7484 = call i64 @rt_err(i64 %r7483)
  store i64 %r7484, ptr %t7485
  store i64 97, ptr %t7486
  %r7487 = load i64, ptr %t7486
  %r7488 = call i64 @rt_err(i64 %r7487)
  store i64 %r7488, ptr %t7489
  store i64 108, ptr %t7490
  %r7491 = load i64, ptr %t7490
  %r7492 = call i64 @rt_err(i64 %r7491)
  store i64 %r7492, ptr %t7493
  store i64 32, ptr %t7494
  %r7495 = load i64, ptr %t7494
  %r7496 = call i64 @rt_err(i64 %r7495)
  store i64 %r7496, ptr %t7497
  store i64 119, ptr %t7498
  %r7499 = load i64, ptr %t7498
  %r7500 = call i64 @rt_err(i64 %r7499)
  store i64 %r7500, ptr %t7501
  store i64 97, ptr %t7502
  %r7503 = load i64, ptr %t7502
  %r7504 = call i64 @rt_err(i64 %r7503)
  store i64 %r7504, ptr %t7505
  store i64 105, ptr %t7506
  %r7507 = load i64, ptr %t7506
  %r7508 = call i64 @rt_err(i64 %r7507)
  store i64 %r7508, ptr %t7509
  store i64 116, ptr %t7510
  %r7511 = load i64, ptr %t7510
  %r7512 = call i64 @rt_err(i64 %r7511)
  store i64 %r7512, ptr %t7513
  store i64 32, ptr %t7514
  %r7515 = load i64, ptr %t7514
  %r7516 = call i64 @rt_err(i64 %r7515)
  store i64 %r7516, ptr %t7517
  store i64 102, ptr %t7518
  %r7519 = load i64, ptr %t7518
  %r7520 = call i64 @rt_err(i64 %r7519)
  store i64 %r7520, ptr %t7521
  store i64 97, ptr %t7522
  %r7523 = load i64, ptr %t7522
  %r7524 = call i64 @rt_err(i64 %r7523)
  store i64 %r7524, ptr %t7525
  store i64 105, ptr %t7526
  %r7527 = load i64, ptr %t7526
  %r7528 = call i64 @rt_err(i64 %r7527)
  store i64 %r7528, ptr %t7529
  store i64 108, ptr %t7530
  %r7531 = load i64, ptr %t7530
  %r7532 = call i64 @rt_err(i64 %r7531)
  store i64 %r7532, ptr %t7533
  store i64 101, ptr %t7534
  %r7535 = load i64, ptr %t7534
  %r7536 = call i64 @rt_err(i64 %r7535)
  store i64 %r7536, ptr %t7537
  store i64 100, ptr %t7538
  %r7539 = load i64, ptr %t7538
  %r7540 = call i64 @rt_err(i64 %r7539)
  store i64 %r7540, ptr %t7541
  ret i64 0
}
define i64 @rt_m_task_leak() {
entry:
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
  %t7566 = alloca i64
  %t7569 = alloca i64
  %t7570 = alloca i64
  %t7573 = alloca i64
  %t7574 = alloca i64
  %t7577 = alloca i64
  %t7578 = alloca i64
  %t7581 = alloca i64
  %t7582 = alloca i64
  %t7585 = alloca i64
  %t7586 = alloca i64
  %t7589 = alloca i64
  %t7590 = alloca i64
  %t7593 = alloca i64
  %t7594 = alloca i64
  %t7597 = alloca i64
  %t7598 = alloca i64
  %t7601 = alloca i64
  %t7602 = alloca i64
  %t7605 = alloca i64
  %t7606 = alloca i64
  %t7609 = alloca i64
  %t7610 = alloca i64
  %t7613 = alloca i64
  %t7614 = alloca i64
  %t7617 = alloca i64
  %t7618 = alloca i64
  %t7621 = alloca i64
  %t7622 = alloca i64
  %t7625 = alloca i64
  %t7626 = alloca i64
  %t7629 = alloca i64
  %t7630 = alloca i64
  %t7633 = alloca i64
  %t7634 = alloca i64
  %t7637 = alloca i64
  %t7638 = alloca i64
  %t7641 = alloca i64
  %t7642 = alloca i64
  %t7645 = alloca i64
  %t7646 = alloca i64
  %t7649 = alloca i64
  %t7650 = alloca i64
  %t7653 = alloca i64
  %t7654 = alloca i64
  %t7657 = alloca i64
  %t7658 = alloca i64
  %t7661 = alloca i64
  %t7662 = alloca i64
  %t7665 = alloca i64
  store i64 116, ptr %t7542
  %r7543 = load i64, ptr %t7542
  %r7544 = call i64 @rt_err(i64 %r7543)
  store i64 %r7544, ptr %t7545
  store i64 114, ptr %t7546
  %r7547 = load i64, ptr %t7546
  %r7548 = call i64 @rt_err(i64 %r7547)
  store i64 %r7548, ptr %t7549
  store i64 97, ptr %t7550
  %r7551 = load i64, ptr %t7550
  %r7552 = call i64 @rt_err(i64 %r7551)
  store i64 %r7552, ptr %t7553
  store i64 105, ptr %t7554
  %r7555 = load i64, ptr %t7554
  %r7556 = call i64 @rt_err(i64 %r7555)
  store i64 %r7556, ptr %t7557
  store i64 110, ptr %t7558
  %r7559 = load i64, ptr %t7558
  %r7560 = call i64 @rt_err(i64 %r7559)
  store i64 %r7560, ptr %t7561
  store i64 45, ptr %t7562
  %r7563 = load i64, ptr %t7562
  %r7564 = call i64 @rt_err(i64 %r7563)
  store i64 %r7564, ptr %t7565
  store i64 115, ptr %t7566
  %r7567 = load i64, ptr %t7566
  %r7568 = call i64 @rt_err(i64 %r7567)
  store i64 %r7568, ptr %t7569
  store i64 116, ptr %t7570
  %r7571 = load i64, ptr %t7570
  %r7572 = call i64 @rt_err(i64 %r7571)
  store i64 %r7572, ptr %t7573
  store i64 97, ptr %t7574
  %r7575 = load i64, ptr %t7574
  %r7576 = call i64 @rt_err(i64 %r7575)
  store i64 %r7576, ptr %t7577
  store i64 116, ptr %t7578
  %r7579 = load i64, ptr %t7578
  %r7580 = call i64 @rt_err(i64 %r7579)
  store i64 %r7580, ptr %t7581
  store i64 115, ptr %t7582
  %r7583 = load i64, ptr %t7582
  %r7584 = call i64 @rt_err(i64 %r7583)
  store i64 %r7584, ptr %t7585
  store i64 58, ptr %t7586
  %r7587 = load i64, ptr %t7586
  %r7588 = call i64 @rt_err(i64 %r7587)
  store i64 %r7588, ptr %t7589
  store i64 32, ptr %t7590
  %r7591 = load i64, ptr %t7590
  %r7592 = call i64 @rt_err(i64 %r7591)
  store i64 %r7592, ptr %t7593
  store i64 116, ptr %t7594
  %r7595 = load i64, ptr %t7594
  %r7596 = call i64 @rt_err(i64 %r7595)
  store i64 %r7596, ptr %t7597
  store i64 97, ptr %t7598
  %r7599 = load i64, ptr %t7598
  %r7600 = call i64 @rt_err(i64 %r7599)
  store i64 %r7600, ptr %t7601
  store i64 115, ptr %t7602
  %r7603 = load i64, ptr %t7602
  %r7604 = call i64 @rt_err(i64 %r7603)
  store i64 %r7604, ptr %t7605
  store i64 107, ptr %t7606
  %r7607 = load i64, ptr %t7606
  %r7608 = call i64 @rt_err(i64 %r7607)
  store i64 %r7608, ptr %t7609
  store i64 32, ptr %t7610
  %r7611 = load i64, ptr %t7610
  %r7612 = call i64 @rt_err(i64 %r7611)
  store i64 %r7612, ptr %t7613
  store i64 108, ptr %t7614
  %r7615 = load i64, ptr %t7614
  %r7616 = call i64 @rt_err(i64 %r7615)
  store i64 %r7616, ptr %t7617
  store i64 101, ptr %t7618
  %r7619 = load i64, ptr %t7618
  %r7620 = call i64 @rt_err(i64 %r7619)
  store i64 %r7620, ptr %t7621
  store i64 97, ptr %t7622
  %r7623 = load i64, ptr %t7622
  %r7624 = call i64 @rt_err(i64 %r7623)
  store i64 %r7624, ptr %t7625
  store i64 107, ptr %t7626
  %r7627 = load i64, ptr %t7626
  %r7628 = call i64 @rt_err(i64 %r7627)
  store i64 %r7628, ptr %t7629
  store i64 32, ptr %t7630
  %r7631 = load i64, ptr %t7630
  %r7632 = call i64 @rt_err(i64 %r7631)
  store i64 %r7632, ptr %t7633
  store i64 115, ptr %t7634
  %r7635 = load i64, ptr %t7634
  %r7636 = call i64 @rt_err(i64 %r7635)
  store i64 %r7636, ptr %t7637
  store i64 116, ptr %t7638
  %r7639 = load i64, ptr %t7638
  %r7640 = call i64 @rt_err(i64 %r7639)
  store i64 %r7640, ptr %t7641
  store i64 114, ptr %t7642
  %r7643 = load i64, ptr %t7642
  %r7644 = call i64 @rt_err(i64 %r7643)
  store i64 %r7644, ptr %t7645
  store i64 105, ptr %t7646
  %r7647 = load i64, ptr %t7646
  %r7648 = call i64 @rt_err(i64 %r7647)
  store i64 %r7648, ptr %t7649
  store i64 110, ptr %t7650
  %r7651 = load i64, ptr %t7650
  %r7652 = call i64 @rt_err(i64 %r7651)
  store i64 %r7652, ptr %t7653
  store i64 103, ptr %t7654
  %r7655 = load i64, ptr %t7654
  %r7656 = call i64 @rt_err(i64 %r7655)
  store i64 %r7656, ptr %t7657
  store i64 115, ptr %t7658
  %r7659 = load i64, ptr %t7658
  %r7660 = call i64 @rt_err(i64 %r7659)
  store i64 %r7660, ptr %t7661
  store i64 61, ptr %t7662
  %r7663 = load i64, ptr %t7662
  %r7664 = call i64 @rt_err(i64 %r7663)
  store i64 %r7664, ptr %t7665
  ret i64 0
}
define i64 @rt_task_fail() {
entry:
  %t7667 = alloca i64
  %r7666 = call i64 @rt_die()
  store i64 %r7666, ptr %t7667
  %r7668 = load i64, ptr %t7667
  ret i64 %r7668
}
define i64 @rt_shared(i64 %a177) {
entry:
  %t7669 = alloca i64
  %t7671 = alloca i64
  %t7673 = alloca i64
  %t7675 = alloca i64
  %t7678 = alloca i64
  %t7681 = alloca i64
  %t7684 = alloca i64
  store i64 %a177, ptr %t7669
  %r7670 = call i64 @tr_shared()
  store i64 %r7670, ptr %t7671
  %r7672 = load i64, ptr %t7671
  store i64 %r7672, ptr %t7673
  %r7674 = load i64, ptr %t7673
  store i64 %r7674, ptr %t7675
  %r7676 = load i64, ptr %t7675
  %r7677 = load i64, ptr %t7669
  store i64 %r7677, ptr %t7678
  %r7679 = load i64, ptr %t7678
  %r7680 = call i64 @rt_at(i64 %r7676,i64 %r7679)
  store i64 %r7680, ptr %t7681
  %r7682 = load i64, ptr %t7681
  %r7683 = call i64 @rt_peek(i64 %r7682)
  store i64 %r7683, ptr %t7684
  %r7685 = load i64, ptr %t7684
  ret i64 %r7685
}
define i64 @rt_set_shared(i64 %a178,i64 %a179) {
entry:
  %t7686 = alloca i64
  %t7687 = alloca i64
  %t7689 = alloca i64
  %t7691 = alloca i64
  %t7693 = alloca i64
  %t7696 = alloca i64
  %t7699 = alloca i64
  %t7702 = alloca i64
  %t7705 = alloca i64
  store i64 %a178, ptr %t7686
  store i64 %a179, ptr %t7687
  %r7688 = call i64 @tr_shared()
  store i64 %r7688, ptr %t7689
  %r7690 = load i64, ptr %t7689
  store i64 %r7690, ptr %t7691
  %r7692 = load i64, ptr %t7691
  store i64 %r7692, ptr %t7693
  %r7694 = load i64, ptr %t7693
  %r7695 = load i64, ptr %t7686
  store i64 %r7695, ptr %t7696
  %r7697 = load i64, ptr %t7696
  %r7698 = call i64 @rt_at(i64 %r7694,i64 %r7697)
  store i64 %r7698, ptr %t7699
  %r7700 = load i64, ptr %t7699
  %r7701 = load i64, ptr %t7687
  store i64 %r7701, ptr %t7702
  %r7703 = load i64, ptr %t7702
  %r7704 = call i64 @rt_poke(i64 %r7700,i64 %r7703)
  store i64 %r7704, ptr %t7705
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
  %t7706 = alloca i64
  %t7709 = alloca i64
  %t7710 = alloca i64
  %t7715 = alloca i64
  %t7722 = alloca i64
  %t7724 = alloca i64
  %t7727 = alloca i64
  %t7718 = alloca i64
  store i64 2, ptr %t7706
  %r7707 = load i64, ptr %t7706
  %r7708 = call i64 @rt_shared(i64 %r7707)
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
  call void @tr_sync_init()
  store i64 2, ptr %t7722
  %r7723 = load i64, ptr %t7722
  store i64 1, ptr %t7724
  %r7725 = load i64, ptr %t7724
  %r7726 = call i64 @rt_set_shared(i64 %r7723,i64 %r7725)
  store i64 %r7726, ptr %t7727
  store i64 0, ptr %t7718
  br label %L7721
L7721:
  %r7728 = load i64, ptr %t7718
  ret i64 %r7728
}
define i64 @rt_task_spawn(i64 %a180,i64 %a181,i64 %a182) {
entry:
  %t7729 = alloca i64
  %t7730 = alloca i64
  %t7731 = alloca i64
  %t7733 = alloca i64
  %t7734 = alloca i64
  %t7739 = alloca i64
  %t7741 = alloca i64
  %t7747 = alloca i64
  %t7748 = alloca i64
  %t7753 = alloca i64
  %t7756 = alloca i64
  %t7762 = alloca i64
  %t7763 = alloca i64
  %t7768 = alloca i64
  %t7770 = alloca i64
  %t7776 = alloca i64
  %t7777 = alloca i64
  %t7782 = alloca i64
  %t7792 = alloca i64
  %t7794 = alloca i64
  %t7796 = alloca i64
  %t7787 = alloca i64
  %t7800 = alloca i64
  %t7801 = alloca i64
  %t7805 = alloca i64
  %t7807 = alloca i64
  %t7809 = alloca i64
  %t7810 = alloca i64
  %t7815 = alloca i64
  %t7823 = alloca i64
  %t7825 = alloca i64
  %t7827 = alloca i64
  %t7818 = alloca i64
  %t7831 = alloca i64
  %t7833 = alloca i64
  %t7836 = alloca i64
  %t7838 = alloca i64
  %t7839 = alloca i64
  %t7843 = alloca i64
  %t7845 = alloca i64
  %t7848 = alloca i64
  %t7850 = alloca i64
  %t7851 = alloca i64
  %t7855 = alloca i64
  %t7857 = alloca i64
  %t7860 = alloca i64
  %t7862 = alloca i64
  %t7863 = alloca i64
  %t7867 = alloca i64
  %t7869 = alloca i64
  %t7872 = alloca i64
  %t7874 = alloca i64
  %t7875 = alloca i64
  %t7879 = alloca i64
  %t7882 = alloca i64
  %t7885 = alloca i64
  %t7887 = alloca i64
  %t7888 = alloca i64
  %t7893 = alloca i64
  %t7901 = alloca i64
  %t7902 = alloca i64
  %t7906 = alloca i64
  %t7910 = alloca i64
  %t7912 = alloca i64
  %t7914 = alloca i64
  %t7915 = alloca i64
  %t7920 = alloca i64
  %t7928 = alloca i64
  %t7930 = alloca i64
  %t7932 = alloca i64
  %t7923 = alloca i64
  %t7936 = alloca i64
  %t7939 = alloca i64
  %t7942 = alloca i64
  %t7943 = alloca i64
  %t7947 = alloca i64
  %t7953 = alloca i64
  %t7955 = alloca i64
  %t7956 = alloca i64
  %t7960 = alloca i64
  %t7963 = alloca i64
  %t7966 = alloca i64
  %t7896 = alloca i64
  %t7968 = alloca i64
  %t7971 = alloca i64
  %t7976 = alloca i64
  %t7978 = alloca i64
  %t7980 = alloca i64
  %t7981 = alloca i64
  %t7986 = alloca i64
  %t7994 = alloca i64
  %t7996 = alloca i64
  %t7998 = alloca i64
  %t7989 = alloca i64
  %t8002 = alloca i64
  %t8005 = alloca i64
  %t8008 = alloca i64
  %t8010 = alloca i64
  store i64 %a180, ptr %t7729
  store i64 %a181, ptr %t7730
  store i64 %a182, ptr %t7731
  %r7732 = load i64, ptr %t7731
  store i64 %r7732, ptr %t7733
  store i64 0, ptr %t7734
  %r7735 = load i64, ptr %t7733
  %r7736 = load i64, ptr %t7734
  %r7737 = icmp slt i64 %r7735, %r7736
  %r7738 = zext i1 %r7737 to i64
  store i64 %r7738, ptr %t7739
  %r7740 = load i64, ptr %t7739
  store i64 %r7740, ptr %t7741
  %r7742 = load i64, ptr %t7741
  %r7743 = icmp ne i64 %r7742, 0
  br i1 %r7743, label %L7745, label %L7744
L7744:
  %r7746 = load i64, ptr %t7731
  store i64 %r7746, ptr %t7747
  store i64 64, ptr %t7748
  %r7749 = load i64, ptr %t7747
  %r7750 = load i64, ptr %t7748
  %r7751 = icmp sgt i64 %r7749, %r7750
  %r7752 = zext i1 %r7751 to i64
  store i64 %r7752, ptr %t7753
  %r7754 = load i64, ptr %t7753
  store i64 %r7754, ptr %t7741
  br label %L7745
L7745:
  %r7755 = load i64, ptr %t7741
  store i64 %r7755, ptr %t7756
  %r7757 = load i64, ptr %t7756
  %r7758 = icmp ne i64 %r7757, 0
  br i1 %r7758, label %L7760, label %L7759
L7759:
  %r7761 = load i64, ptr %t7731
  store i64 %r7761, ptr %t7762
  store i64 0, ptr %t7763
  %r7764 = load i64, ptr %t7762
  %r7765 = load i64, ptr %t7763
  %r7766 = icmp sgt i64 %r7764, %r7765
  %r7767 = zext i1 %r7766 to i64
  store i64 %r7767, ptr %t7768
  %r7769 = load i64, ptr %t7768
  store i64 %r7769, ptr %t7770
  %r7771 = load i64, ptr %t7770
  %r7772 = icmp ne i64 %r7771, 0
  br i1 %r7772, label %L7773, label %L7774
L7773:
  %r7775 = load i64, ptr %t7730
  store i64 %r7775, ptr %t7776
  store i64 0, ptr %t7777
  %r7778 = load i64, ptr %t7776
  %r7779 = load i64, ptr %t7777
  %r7780 = icmp eq i64 %r7778, %r7779
  %r7781 = zext i1 %r7780 to i64
  store i64 %r7781, ptr %t7782
  %r7783 = load i64, ptr %t7782
  store i64 %r7783, ptr %t7770
  br label %L7774
L7774:
  %r7784 = load i64, ptr %t7770
  store i64 %r7784, ptr %t7756
  br label %L7760
L7760:
  %r7785 = load i64, ptr %t7756
  %r7786 = icmp ne i64 %r7785, 0
  store i64 zeroinitializer, ptr %t7787
  br i1 %r7786, label %L7788, label %L7790
L7788:
  %r7791 = call i64 @rt_m_prefix()
  store i64 %r7791, ptr %t7792
  %r7793 = call i64 @rt_m_task_args()
  store i64 %r7793, ptr %t7794
  %r7795 = call i64 @rt_task_fail()
  store i64 %r7795, ptr %t7796
  %r7797 = load i64, ptr %t7796
  ret i64 %r7797
L7798:
  store i64 0, ptr %t7787
  br label %L7790
L7790:
  %r7799 = call i64 @rt_task_ready()
  store i64 %r7799, ptr %t7800
  store i64 40, ptr %t7801
  %r7802 = load i64, ptr %t7801
  %r7803 = load i64, ptr %t7801
  %r7804 = call i64 @malloc(i64 %r7803)
  store i64 %r7804, ptr %t7805
  %r7806 = load i64, ptr %t7805
  store i64 %r7806, ptr %t7807
  %r7808 = load i64, ptr %t7807
  store i64 %r7808, ptr %t7809
  store i64 0, ptr %t7810
  %r7811 = load i64, ptr %t7809
  %r7812 = load i64, ptr %t7810
  %r7813 = icmp eq i64 %r7811, %r7812
  %r7814 = zext i1 %r7813 to i64
  store i64 %r7814, ptr %t7815
  %r7816 = load i64, ptr %t7815
  %r7817 = icmp ne i64 %r7816, 0
  store i64 zeroinitializer, ptr %t7818
  br i1 %r7817, label %L7819, label %L7821
L7819:
  %r7822 = call i64 @rt_m_prefix()
  store i64 %r7822, ptr %t7823
  %r7824 = call i64 @rt_m_task_alloc()
  store i64 %r7824, ptr %t7825
  %r7826 = call i64 @rt_task_fail()
  store i64 %r7826, ptr %t7827
  %r7828 = load i64, ptr %t7827
  ret i64 %r7828
L7829:
  store i64 0, ptr %t7818
  br label %L7821
L7821:
  %r7830 = load i64, ptr %t7807
  store i64 %r7830, ptr %t7831
  %r7832 = load i64, ptr %t7831
  store i64 0, ptr %t7833
  %r7834 = load i64, ptr %t7833
  %r7835 = call i64 @rt_poke(i64 %r7832,i64 %r7834)
  store i64 %r7835, ptr %t7836
  %r7837 = load i64, ptr %t7807
  store i64 %r7837, ptr %t7838
  store i64 8, ptr %t7839
  %r7840 = load i64, ptr %t7838
  %r7841 = load i64, ptr %t7839
  %r7842 = call i64 @rt_wadd(i64 %r7840, i64 %r7841, i64 7)
  store i64 %r7842, ptr %t7843
  %r7844 = load i64, ptr %t7843
  store i64 0, ptr %t7845
  %r7846 = load i64, ptr %t7845
  %r7847 = call i64 @rt_poke(i64 %r7844,i64 %r7846)
  store i64 %r7847, ptr %t7848
  %r7849 = load i64, ptr %t7807
  store i64 %r7849, ptr %t7850
  store i64 16, ptr %t7851
  %r7852 = load i64, ptr %t7850
  %r7853 = load i64, ptr %t7851
  %r7854 = call i64 @rt_wadd(i64 %r7852, i64 %r7853, i64 7)
  store i64 %r7854, ptr %t7855
  %r7856 = load i64, ptr %t7855
  store i64 0, ptr %t7857
  %r7858 = load i64, ptr %t7857
  %r7859 = call i64 @rt_poke(i64 %r7856,i64 %r7858)
  store i64 %r7859, ptr %t7860
  %r7861 = load i64, ptr %t7807
  store i64 %r7861, ptr %t7862
  store i64 24, ptr %t7863
  %r7864 = load i64, ptr %t7862
  %r7865 = load i64, ptr %t7863
  %r7866 = call i64 @rt_wadd(i64 %r7864, i64 %r7865, i64 7)
  store i64 %r7866, ptr %t7867
  %r7868 = load i64, ptr %t7867
  store i64 0, ptr %t7869
  %r7870 = load i64, ptr %t7869
  %r7871 = call i64 @rt_poke(i64 %r7868,i64 %r7870)
  store i64 %r7871, ptr %t7872
  %r7873 = load i64, ptr %t7807
  store i64 %r7873, ptr %t7874
  store i64 32, ptr %t7875
  %r7876 = load i64, ptr %t7874
  %r7877 = load i64, ptr %t7875
  %r7878 = call i64 @rt_wadd(i64 %r7876, i64 %r7877, i64 7)
  store i64 %r7878, ptr %t7879
  %r7880 = load i64, ptr %t7879
  %r7881 = load i64, ptr %t7731
  store i64 %r7881, ptr %t7882
  %r7883 = load i64, ptr %t7882
  %r7884 = call i64 @rt_poke(i64 %r7880,i64 %r7883)
  store i64 %r7884, ptr %t7885
  %r7886 = load i64, ptr %t7731
  store i64 %r7886, ptr %t7887
  store i64 0, ptr %t7888
  %r7889 = load i64, ptr %t7887
  %r7890 = load i64, ptr %t7888
  %r7891 = icmp sgt i64 %r7889, %r7890
  %r7892 = zext i1 %r7891 to i64
  store i64 %r7892, ptr %t7893
  %r7894 = load i64, ptr %t7893
  %r7895 = icmp ne i64 %r7894, 0
  store i64 zeroinitializer, ptr %t7896
  br i1 %r7895, label %L7897, label %L7899
L7897:
  %r7900 = load i64, ptr %t7731
  store i64 %r7900, ptr %t7901
  store i64 8, ptr %t7902
  %r7903 = load i64, ptr %t7901
  %r7904 = load i64, ptr %t7902
  %r7905 = call i64 @rt_wmul(i64 %r7903, i64 %r7904, i64 7)
  store i64 %r7905, ptr %t7906
  %r7907 = load i64, ptr %t7906
  %r7908 = load i64, ptr %t7906
  %r7909 = call i64 @malloc(i64 %r7908)
  store i64 %r7909, ptr %t7910
  %r7911 = load i64, ptr %t7910
  store i64 %r7911, ptr %t7912
  %r7913 = load i64, ptr %t7912
  store i64 %r7913, ptr %t7914
  store i64 0, ptr %t7915
  %r7916 = load i64, ptr %t7914
  %r7917 = load i64, ptr %t7915
  %r7918 = icmp eq i64 %r7916, %r7917
  %r7919 = zext i1 %r7918 to i64
  store i64 %r7919, ptr %t7920
  %r7921 = load i64, ptr %t7920
  %r7922 = icmp ne i64 %r7921, 0
  store i64 zeroinitializer, ptr %t7923
  br i1 %r7922, label %L7924, label %L7926
L7924:
  %r7927 = call i64 @rt_m_prefix()
  store i64 %r7927, ptr %t7928
  %r7929 = call i64 @rt_m_task_input()
  store i64 %r7929, ptr %t7930
  %r7931 = call i64 @rt_task_fail()
  store i64 %r7931, ptr %t7932
  %r7933 = load i64, ptr %t7932
  ret i64 %r7933
L7934:
  store i64 0, ptr %t7923
  br label %L7926
L7926:
  %r7935 = load i64, ptr %t7912
  store i64 %r7935, ptr %t7936
  %r7937 = load i64, ptr %t7936
  %r7938 = load i64, ptr %t7730
  store i64 %r7938, ptr %t7939
  %r7940 = load i64, ptr %t7939
  %r7941 = load i64, ptr %t7731
  store i64 %r7941, ptr %t7942
  store i64 8, ptr %t7943
  %r7944 = load i64, ptr %t7942
  %r7945 = load i64, ptr %t7943
  %r7946 = call i64 @rt_wmul(i64 %r7944, i64 %r7945, i64 7)
  store i64 %r7946, ptr %t7947
  %r7948 = load i64, ptr %t7947
  %r7949 = load i64, ptr %t7936
  %r7950 = load i64, ptr %t7939
  %r7951 = load i64, ptr %t7947
  %r7952 = call i64 @memcpy(i64 %r7949, i64 %r7950, i64 %r7951)
  store i64 %r7952, ptr %t7953
  %r7954 = load i64, ptr %t7807
  store i64 %r7954, ptr %t7955
  store i64 8, ptr %t7956
  %r7957 = load i64, ptr %t7955
  %r7958 = load i64, ptr %t7956
  %r7959 = call i64 @rt_wadd(i64 %r7957, i64 %r7958, i64 7)
  store i64 %r7959, ptr %t7960
  %r7961 = load i64, ptr %t7960
  %r7962 = load i64, ptr %t7912
  store i64 %r7962, ptr %t7963
  %r7964 = load i64, ptr %t7963
  %r7965 = call i64 @rt_poke(i64 %r7961,i64 %r7964)
  store i64 %r7965, ptr %t7966
  store i64 0, ptr %t7896
  br label %L7899
L7899:
  %r7967 = load i64, ptr %t7729
  store i64 %r7967, ptr %t7968
  %r7969 = load i64, ptr %t7968
  %r7970 = load i64, ptr %t7807
  store i64 %r7970, ptr %t7971
  %r7972 = load i64, ptr %t7971
  %r7973 = load i64, ptr %t7968
  %r7974 = load i64, ptr %t7971
  %r7975 = call i64 @tr_thread_start(i64 %r7973, i64 %r7974)
  store i64 %r7975, ptr %t7976
  %r7977 = load i64, ptr %t7976
  store i64 %r7977, ptr %t7978
  %r7979 = load i64, ptr %t7978
  store i64 %r7979, ptr %t7980
  store i64 0, ptr %t7981
  %r7982 = load i64, ptr %t7980
  %r7983 = load i64, ptr %t7981
  %r7984 = icmp eq i64 %r7982, %r7983
  %r7985 = zext i1 %r7984 to i64
  store i64 %r7985, ptr %t7986
  %r7987 = load i64, ptr %t7986
  %r7988 = icmp ne i64 %r7987, 0
  store i64 zeroinitializer, ptr %t7989
  br i1 %r7988, label %L7990, label %L7992
L7990:
  %r7993 = call i64 @rt_m_prefix()
  store i64 %r7993, ptr %t7994
  %r7995 = call i64 @rt_m_task_start()
  store i64 %r7995, ptr %t7996
  %r7997 = call i64 @rt_task_fail()
  store i64 %r7997, ptr %t7998
  %r7999 = load i64, ptr %t7998
  ret i64 %r7999
L8000:
  store i64 0, ptr %t7989
  br label %L7992
L7992:
  %r8001 = load i64, ptr %t7807
  store i64 %r8001, ptr %t8002
  %r8003 = load i64, ptr %t8002
  %r8004 = load i64, ptr %t7978
  store i64 %r8004, ptr %t8005
  %r8006 = load i64, ptr %t8005
  %r8007 = call i64 @rt_poke(i64 %r8003,i64 %r8006)
  store i64 %r8007, ptr %t8008
  %r8009 = load i64, ptr %t7807
  store i64 %r8009, ptr %t8010
  %r8011 = load i64, ptr %t8010
  ret i64 %r8011
}
define i64 @rt_task_join(i64 %a183) {
entry:
  %t8012 = alloca i64
  %t8014 = alloca i64
  %t8017 = alloca i64
  %t8021 = alloca i64
  %t8023 = alloca i64
  %t8025 = alloca i64
  %t8026 = alloca i64
  %t8031 = alloca i64
  %t8039 = alloca i64
  %t8041 = alloca i64
  %t8043 = alloca i64
  %t8034 = alloca i64
  %t8047 = alloca i64
  %t8048 = alloca i64
  %t8052 = alloca i64
  %t8055 = alloca i64
  %t8057 = alloca i64
  %t8059 = alloca i64
  %t8060 = alloca i64
  %t8064 = alloca i64
  %t8067 = alloca i64
  %t8068 = alloca i64
  %t8073 = alloca i64
  %t8081 = alloca i64
  %t8082 = alloca i64
  %t8086 = alloca i64
  %t8089 = alloca i64
  %t8076 = alloca i64
  %t8093 = alloca i64
  %t8097 = alloca i64
  store i64 %a183, ptr %t8012
  %r8013 = load i64, ptr %t8012
  store i64 %r8013, ptr %t8014
  %r8015 = load i64, ptr %t8014
  %r8016 = call i64 @rt_peek(i64 %r8015)
  store i64 %r8016, ptr %t8017
  %r8018 = load i64, ptr %t8017
  %r8019 = load i64, ptr %t8017
  %r8020 = call i64 @tr_thread_join(i64 %r8019)
  store i64 %r8020, ptr %t8021
  %r8022 = load i64, ptr %t8021
  store i64 %r8022, ptr %t8023
  %r8024 = load i64, ptr %t8023
  store i64 %r8024, ptr %t8025
  store i64 0, ptr %t8026
  %r8027 = load i64, ptr %t8025
  %r8028 = load i64, ptr %t8026
  %r8029 = icmp eq i64 %r8027, %r8028
  %r8030 = zext i1 %r8029 to i64
  store i64 %r8030, ptr %t8031
  %r8032 = load i64, ptr %t8031
  %r8033 = icmp ne i64 %r8032, 0
  store i64 zeroinitializer, ptr %t8034
  br i1 %r8033, label %L8035, label %L8037
L8035:
  %r8038 = call i64 @rt_m_prefix()
  store i64 %r8038, ptr %t8039
  %r8040 = call i64 @rt_m_task_join()
  store i64 %r8040, ptr %t8041
  %r8042 = call i64 @rt_task_fail()
  store i64 %r8042, ptr %t8043
  %r8044 = load i64, ptr %t8043
  ret i64 %r8044
L8045:
  store i64 0, ptr %t8034
  br label %L8037
L8037:
  %r8046 = load i64, ptr %t8012
  store i64 %r8046, ptr %t8047
  store i64 16, ptr %t8048
  %r8049 = load i64, ptr %t8047
  %r8050 = load i64, ptr %t8048
  %r8051 = call i64 @rt_wadd(i64 %r8049, i64 %r8050, i64 7)
  store i64 %r8051, ptr %t8052
  %r8053 = load i64, ptr %t8052
  %r8054 = call i64 @rt_peek(i64 %r8053)
  store i64 %r8054, ptr %t8055
  %r8056 = load i64, ptr %t8055
  store i64 %r8056, ptr %t8057
  %r8058 = load i64, ptr %t8012
  store i64 %r8058, ptr %t8059
  store i64 8, ptr %t8060
  %r8061 = load i64, ptr %t8059
  %r8062 = load i64, ptr %t8060
  %r8063 = call i64 @rt_wadd(i64 %r8061, i64 %r8062, i64 7)
  store i64 %r8063, ptr %t8064
  %r8065 = load i64, ptr %t8064
  %r8066 = call i64 @rt_peek(i64 %r8065)
  store i64 %r8066, ptr %t8067
  store i64 0, ptr %t8068
  %r8069 = load i64, ptr %t8067
  %r8070 = load i64, ptr %t8068
  %r8071 = icmp ne i64 %r8069, %r8070
  %r8072 = zext i1 %r8071 to i64
  store i64 %r8072, ptr %t8073
  %r8074 = load i64, ptr %t8073
  %r8075 = icmp ne i64 %r8074, 0
  store i64 zeroinitializer, ptr %t8076
  br i1 %r8075, label %L8077, label %L8079
L8077:
  %r8080 = load i64, ptr %t8012
  store i64 %r8080, ptr %t8081
  store i64 8, ptr %t8082
  %r8083 = load i64, ptr %t8081
  %r8084 = load i64, ptr %t8082
  %r8085 = call i64 @rt_wadd(i64 %r8083, i64 %r8084, i64 7)
  store i64 %r8085, ptr %t8086
  %r8087 = load i64, ptr %t8086
  %r8088 = call i64 @rt_peek(i64 %r8087)
  store i64 %r8088, ptr %t8089
  %r8090 = load i64, ptr %t8089
  %r8091 = load i64, ptr %t8089
  call void @free(i64 %r8091)
  store i64 0, ptr %t8076
  br label %L8079
L8079:
  %r8092 = load i64, ptr %t8012
  store i64 %r8092, ptr %t8093
  %r8094 = load i64, ptr %t8093
  %r8095 = load i64, ptr %t8093
  call void @free(i64 %r8095)
  %r8096 = load i64, ptr %t8057
  store i64 %r8096, ptr %t8097
  %r8098 = load i64, ptr %t8097
  ret i64 %r8098
}
define i64 @rt_task_cancel(i64 %a184) {
entry:
  %t8099 = alloca i64
  %t8101 = alloca i64
  %t8103 = alloca i64
  %t8104 = alloca i64
  %t8108 = alloca i64
  %t8110 = alloca i64
  %t8113 = alloca i64
  %t8115 = alloca i64
  %t8117 = alloca i64
  %t8120 = alloca i64
  %t8121 = alloca i64
  store i64 %a184, ptr %t8099
  %r8100 = call i64 @rt_lock()
  store i64 %r8100, ptr %t8101
  %r8102 = load i64, ptr %t8099
  store i64 %r8102, ptr %t8103
  store i64 24, ptr %t8104
  %r8105 = load i64, ptr %t8103
  %r8106 = load i64, ptr %t8104
  %r8107 = call i64 @rt_wadd(i64 %r8105, i64 %r8106, i64 7)
  store i64 %r8107, ptr %t8108
  %r8109 = load i64, ptr %t8108
  store i64 1, ptr %t8110
  %r8111 = load i64, ptr %t8110
  %r8112 = call i64 @rt_poke(i64 %r8109,i64 %r8111)
  store i64 %r8112, ptr %t8113
  %r8114 = call i64 @rt_unlock()
  store i64 %r8114, ptr %t8115
  %r8116 = load i64, ptr %t8099
  store i64 %r8116, ptr %t8117
  %r8118 = load i64, ptr %t8117
  %r8119 = call i64 @rt_task_join(i64 %r8118)
  store i64 %r8119, ptr %t8120
  store i64 0, ptr %t8121
  %r8122 = load i64, ptr %t8121
  ret i64 %r8122
}
define i64 @rt_task_cancelled() {
entry:
  %t8123 = alloca i64
  %t8126 = alloca i64
  %t8128 = alloca i64
  %t8130 = alloca i64
  %t8131 = alloca i64
  %t8136 = alloca i64
  %t8143 = alloca i64
  %t8139 = alloca i64
  %t8147 = alloca i64
  %t8149 = alloca i64
  %t8150 = alloca i64
  %t8154 = alloca i64
  %t8157 = alloca i64
  %t8159 = alloca i64
  %t8161 = alloca i64
  %t8163 = alloca i64
  %t8164 = alloca i64
  %t8169 = alloca i64
  %t8176 = alloca i64
  %t8172 = alloca i64
  %t8179 = alloca i64
  store i64 14, ptr %t8123
  %r8124 = load i64, ptr %t8123
  %r8125 = call i64 @rt_st(i64 %r8124)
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
  store i64 0, ptr %t8143
  %r8144 = load i64, ptr %t8143
  ret i64 %r8144
L8145:
  store i64 0, ptr %t8139
  br label %L8142
L8142:
  %r8146 = call i64 @rt_lock()
  store i64 %r8146, ptr %t8147
  %r8148 = load i64, ptr %t8128
  store i64 %r8148, ptr %t8149
  store i64 24, ptr %t8150
  %r8151 = load i64, ptr %t8149
  %r8152 = load i64, ptr %t8150
  %r8153 = call i64 @rt_wadd(i64 %r8151, i64 %r8152, i64 7)
  store i64 %r8153, ptr %t8154
  %r8155 = load i64, ptr %t8154
  %r8156 = call i64 @rt_peek(i64 %r8155)
  store i64 %r8156, ptr %t8157
  %r8158 = load i64, ptr %t8157
  store i64 %r8158, ptr %t8159
  %r8160 = call i64 @rt_unlock()
  store i64 %r8160, ptr %t8161
  %r8162 = load i64, ptr %t8159
  store i64 %r8162, ptr %t8163
  store i64 0, ptr %t8164
  %r8165 = load i64, ptr %t8163
  %r8166 = load i64, ptr %t8164
  %r8167 = icmp ne i64 %r8165, %r8166
  %r8168 = zext i1 %r8167 to i64
  store i64 %r8168, ptr %t8169
  %r8170 = load i64, ptr %t8169
  %r8171 = icmp ne i64 %r8170, 0
  store i64 zeroinitializer, ptr %t8172
  br i1 %r8171, label %L8173, label %L8175
L8173:
  store i64 1, ptr %t8176
  %r8177 = load i64, ptr %t8176
  ret i64 %r8177
L8178:
  store i64 0, ptr %t8172
  br label %L8175
L8175:
  store i64 0, ptr %t8179
  %r8180 = load i64, ptr %t8179
  ret i64 %r8180
}
define i64 @rt_task_enter(i64 %a185) {
entry:
  %t8181 = alloca i64
  %t8182 = alloca i64
  %t8185 = alloca i64
  %t8188 = alloca i64
  %t8189 = alloca i64
  store i64 %a185, ptr %t8181
  store i64 14, ptr %t8182
  %r8183 = load i64, ptr %t8182
  %r8184 = load i64, ptr %t8181
  store i64 %r8184, ptr %t8185
  %r8186 = load i64, ptr %t8185
  %r8187 = call i64 @rt_set_st(i64 %r8183,i64 %r8186)
  store i64 %r8187, ptr %t8188
  store i64 0, ptr %t8189
  %r8190 = load i64, ptr %t8189
  ret i64 %r8190
}
define i64 @rt_task_cells(i64 %a186) {
entry:
  %t8191 = alloca i64
  %t8193 = alloca i64
  %t8194 = alloca i64
  %t8198 = alloca i64
  %t8201 = alloca i64
  store i64 %a186, ptr %t8191
  %r8192 = load i64, ptr %t8191
  store i64 %r8192, ptr %t8193
  store i64 8, ptr %t8194
  %r8195 = load i64, ptr %t8193
  %r8196 = load i64, ptr %t8194
  %r8197 = call i64 @rt_wadd(i64 %r8195, i64 %r8196, i64 7)
  store i64 %r8197, ptr %t8198
  %r8199 = load i64, ptr %t8198
  %r8200 = call i64 @rt_peek(i64 %r8199)
  store i64 %r8200, ptr %t8201
  %r8202 = load i64, ptr %t8201
  ret i64 %r8202
}
define i64 @rt_task_leave(i64 %a187,i64 %a188) {
entry:
  %t8203 = alloca i64
  %t8204 = alloca i64
  %t8206 = alloca i64
  %t8207 = alloca i64
  %t8211 = alloca i64
  %t8214 = alloca i64
  %t8217 = alloca i64
  %t8218 = alloca i64
  %t8221 = alloca i64
  %t8222 = alloca i64
  %t8227 = alloca i64
  %t8229 = alloca i64
  %t8234 = alloca i64
  %t8237 = alloca i64
  %t8238 = alloca i64
  %t8243 = alloca i64
  %t8245 = alloca i64
  %t8250 = alloca i64
  %t8253 = alloca i64
  %t8254 = alloca i64
  %t8259 = alloca i64
  %t8262 = alloca i64
  %t8267 = alloca i64
  %t8270 = alloca i64
  %t8271 = alloca i64
  %t8276 = alloca i64
  %t8286 = alloca i64
  %t8281 = alloca i64
  %t8288 = alloca i64
  %t8289 = alloca i64
  store i64 %a187, ptr %t8203
  store i64 %a188, ptr %t8204
  %r8205 = load i64, ptr %t8203
  store i64 %r8205, ptr %t8206
  store i64 16, ptr %t8207
  %r8208 = load i64, ptr %t8206
  %r8209 = load i64, ptr %t8207
  %r8210 = call i64 @rt_wadd(i64 %r8208, i64 %r8209, i64 7)
  store i64 %r8210, ptr %t8211
  %r8212 = load i64, ptr %t8211
  %r8213 = load i64, ptr %t8204
  store i64 %r8213, ptr %t8214
  %r8215 = load i64, ptr %t8214
  %r8216 = call i64 @rt_poke(i64 %r8212,i64 %r8215)
  store i64 %r8216, ptr %t8217
  store i64 3, ptr %t8218
  %r8219 = load i64, ptr %t8218
  %r8220 = call i64 @rt_shared(i64 %r8219)
  store i64 %r8220, ptr %t8221
  store i64 0, ptr %t8222
  %r8223 = load i64, ptr %t8221
  %r8224 = load i64, ptr %t8222
  %r8225 = icmp ne i64 %r8223, %r8224
  %r8226 = zext i1 %r8225 to i64
  store i64 %r8226, ptr %t8227
  %r8228 = load i64, ptr %t8227
  store i64 %r8228, ptr %t8229
  %r8230 = load i64, ptr %t8229
  %r8231 = icmp ne i64 %r8230, 0
  br i1 %r8231, label %L8232, label %L8233
L8232:
  store i64 4, ptr %t8234
  %r8235 = load i64, ptr %t8234
  %r8236 = call i64 @rt_st(i64 %r8235)
  store i64 %r8236, ptr %t8237
  store i64 0, ptr %t8238
  %r8239 = load i64, ptr %t8237
  %r8240 = load i64, ptr %t8238
  %r8241 = icmp ne i64 %r8239, %r8240
  %r8242 = zext i1 %r8241 to i64
  store i64 %r8242, ptr %t8243
  %r8244 = load i64, ptr %t8243
  store i64 %r8244, ptr %t8245
  %r8246 = load i64, ptr %t8245
  %r8247 = icmp ne i64 %r8246, 0
  br i1 %r8247, label %L8249, label %L8248
L8248:
  store i64 9, ptr %t8250
  %r8251 = load i64, ptr %t8250
  %r8252 = call i64 @rt_st(i64 %r8251)
  store i64 %r8252, ptr %t8253
  store i64 0, ptr %t8254
  %r8255 = load i64, ptr %t8253
  %r8256 = load i64, ptr %t8254
  %r8257 = icmp ne i64 %r8255, %r8256
  %r8258 = zext i1 %r8257 to i64
  store i64 %r8258, ptr %t8259
  %r8260 = load i64, ptr %t8259
  store i64 %r8260, ptr %t8245
  br label %L8249
L8249:
  %r8261 = load i64, ptr %t8245
  store i64 %r8261, ptr %t8262
  %r8263 = load i64, ptr %t8262
  %r8264 = icmp ne i64 %r8263, 0
  br i1 %r8264, label %L8266, label %L8265
L8265:
  store i64 10, ptr %t8267
  %r8268 = load i64, ptr %t8267
  %r8269 = call i64 @rt_st(i64 %r8268)
  store i64 %r8269, ptr %t8270
  store i64 0, ptr %t8271
  %r8272 = load i64, ptr %t8270
  %r8273 = load i64, ptr %t8271
  %r8274 = icmp ne i64 %r8272, %r8273
  %r8275 = zext i1 %r8274 to i64
  store i64 %r8275, ptr %t8276
  %r8277 = load i64, ptr %t8276
  store i64 %r8277, ptr %t8262
  br label %L8266
L8266:
  %r8278 = load i64, ptr %t8262
  store i64 %r8278, ptr %t8229
  br label %L8233
L8233:
  %r8279 = load i64, ptr %t8229
  %r8280 = icmp ne i64 %r8279, 0
  store i64 zeroinitializer, ptr %t8281
  br i1 %r8280, label %L8282, label %L8284
L8282:
  %r8285 = call i64 @rt_report_leak()
  store i64 %r8285, ptr %t8286
  store i64 0, ptr %t8281
  br label %L8284
L8284:
  %r8287 = call i64 @rt_free_tables()
  store i64 %r8287, ptr %t8288
  store i64 0, ptr %t8289
  %r8290 = load i64, ptr %t8289
  ret i64 %r8290
}
define i64 @rt_report_leak() {
entry:
  %t8292 = alloca i64
  %t8293 = alloca i64
  %t8296 = alloca i64
  %t8299 = alloca i64
  %t8301 = alloca i64
  %t8302 = alloca i64
  %t8305 = alloca i64
  %t8308 = alloca i64
  %t8310 = alloca i64
  %t8311 = alloca i64
  %t8314 = alloca i64
  %t8317 = alloca i64
  %t8318 = alloca i64
  %t8321 = alloca i64
  %r8291 = call i64 @rt_m_task_leak()
  store i64 %r8291, ptr %t8292
  store i64 4, ptr %t8293
  %r8294 = load i64, ptr %t8293
  %r8295 = call i64 @rt_st(i64 %r8294)
  store i64 %r8295, ptr %t8296
  %r8297 = load i64, ptr %t8296
  %r8298 = call i64 @rt_err_int(i64 %r8297)
  store i64 %r8298, ptr %t8299
  %r8300 = call i64 @rt_m_stats_b()
  store i64 %r8300, ptr %t8301
  store i64 9, ptr %t8302
  %r8303 = load i64, ptr %t8302
  %r8304 = call i64 @rt_st(i64 %r8303)
  store i64 %r8304, ptr %t8305
  %r8306 = load i64, ptr %t8305
  %r8307 = call i64 @rt_err_int(i64 %r8306)
  store i64 %r8307, ptr %t8308
  %r8309 = call i64 @rt_m_stats_c()
  store i64 %r8309, ptr %t8310
  store i64 10, ptr %t8311
  %r8312 = load i64, ptr %t8311
  %r8313 = call i64 @rt_st(i64 %r8312)
  store i64 %r8313, ptr %t8314
  %r8315 = load i64, ptr %t8314
  %r8316 = call i64 @rt_err_int(i64 %r8315)
  store i64 %r8316, ptr %t8317
  store i64 10, ptr %t8318
  %r8319 = load i64, ptr %t8318
  %r8320 = call i64 @rt_err(i64 %r8319)
  store i64 %r8320, ptr %t8321
  ret i64 0
}
define i64 @rt_free_tables() {
entry:
  %t8322 = alloca i64
  %t8325 = alloca i64
  %t8326 = alloca i64
  %t8331 = alloca i64
  %t8338 = alloca i64
  %t8341 = alloca i64
  %t8334 = alloca i64
  %t8344 = alloca i64
  %t8347 = alloca i64
  %t8348 = alloca i64
  %t8353 = alloca i64
  %t8360 = alloca i64
  %t8363 = alloca i64
  %t8356 = alloca i64
  %t8366 = alloca i64
  %t8368 = alloca i64
  %t8371 = alloca i64
  %t8372 = alloca i64
  %t8374 = alloca i64
  %t8377 = alloca i64
  store i64 0, ptr %t8322
  %r8323 = load i64, ptr %t8322
  %r8324 = call i64 @rt_st(i64 %r8323)
  store i64 %r8324, ptr %t8325
  store i64 0, ptr %t8326
  %r8327 = load i64, ptr %t8325
  %r8328 = load i64, ptr %t8326
  %r8329 = icmp ne i64 %r8327, %r8328
  %r8330 = zext i1 %r8329 to i64
  store i64 %r8330, ptr %t8331
  %r8332 = load i64, ptr %t8331
  %r8333 = icmp ne i64 %r8332, 0
  store i64 zeroinitializer, ptr %t8334
  br i1 %r8333, label %L8335, label %L8337
L8335:
  store i64 0, ptr %t8338
  %r8339 = load i64, ptr %t8338
  %r8340 = call i64 @rt_st(i64 %r8339)
  store i64 %r8340, ptr %t8341
  %r8342 = load i64, ptr %t8341
  %r8343 = load i64, ptr %t8341
  call void @free(i64 %r8343)
  store i64 0, ptr %t8334
  br label %L8337
L8337:
  store i64 5, ptr %t8344
  %r8345 = load i64, ptr %t8344
  %r8346 = call i64 @rt_st(i64 %r8345)
  store i64 %r8346, ptr %t8347
  store i64 0, ptr %t8348
  %r8349 = load i64, ptr %t8347
  %r8350 = load i64, ptr %t8348
  %r8351 = icmp ne i64 %r8349, %r8350
  %r8352 = zext i1 %r8351 to i64
  store i64 %r8352, ptr %t8353
  %r8354 = load i64, ptr %t8353
  %r8355 = icmp ne i64 %r8354, 0
  store i64 zeroinitializer, ptr %t8356
  br i1 %r8355, label %L8357, label %L8359
L8357:
  store i64 5, ptr %t8360
  %r8361 = load i64, ptr %t8360
  %r8362 = call i64 @rt_st(i64 %r8361)
  store i64 %r8362, ptr %t8363
  %r8364 = load i64, ptr %t8363
  %r8365 = load i64, ptr %t8363
  call void @free(i64 %r8365)
  store i64 0, ptr %t8356
  br label %L8359
L8359:
  store i64 0, ptr %t8366
  %r8367 = load i64, ptr %t8366
  store i64 0, ptr %t8368
  %r8369 = load i64, ptr %t8368
  %r8370 = call i64 @rt_set_st(i64 %r8367,i64 %r8369)
  store i64 %r8370, ptr %t8371
  store i64 5, ptr %t8372
  %r8373 = load i64, ptr %t8372
  store i64 0, ptr %t8374
  %r8375 = load i64, ptr %t8374
  %r8376 = call i64 @rt_set_st(i64 %r8373,i64 %r8375)
  store i64 %r8376, ptr %t8377
  ret i64 0
}
define i64 @rt_task_emit(i64 %a189,i64 %a190) {
entry:
  %t8378 = alloca i64
  %t8379 = alloca i64
  %t8381 = alloca i64
  %t8382 = alloca i64
  %t8386 = alloca i64
  %t8388 = alloca i64
  %t8390 = alloca i64
  %t8391 = alloca i64
  %t8396 = alloca i64
  %t8404 = alloca i64
  %t8406 = alloca i64
  %t8408 = alloca i64
  %t8399 = alloca i64
  %t8412 = alloca i64
  %t8415 = alloca i64
  %t8418 = alloca i64
  %t8420 = alloca i64
  %t8421 = alloca i64
  %t8425 = alloca i64
  %t8428 = alloca i64
  %t8431 = alloca i64
  %t8433 = alloca i64
  %t8434 = alloca i64
  %t8438 = alloca i64
  %t8440 = alloca i64
  %t8443 = alloca i64
  %t8445 = alloca i64
  %t8446 = alloca i64
  %t8449 = alloca i64
  %t8450 = alloca i64
  %t8455 = alloca i64
  %t8462 = alloca i64
  %t8465 = alloca i64
  %t8468 = alloca i64
  %t8469 = alloca i64
  %t8472 = alloca i64
  %t8473 = alloca i64
  %t8477 = alloca i64
  %t8480 = alloca i64
  %t8483 = alloca i64
  %t8458 = alloca i64
  %t8484 = alloca i64
  %t8487 = alloca i64
  %t8490 = alloca i64
  %t8492 = alloca i64
  %t8493 = alloca i64
  store i64 %a189, ptr %t8378
  store i64 %a190, ptr %t8379
  %r8380 = call i64 @rt_task_ready()
  store i64 %r8380, ptr %t8381
  store i64 24, ptr %t8382
  %r8383 = load i64, ptr %t8382
  %r8384 = load i64, ptr %t8382
  %r8385 = call i64 @malloc(i64 %r8384)
  store i64 %r8385, ptr %t8386
  %r8387 = load i64, ptr %t8386
  store i64 %r8387, ptr %t8388
  %r8389 = load i64, ptr %t8388
  store i64 %r8389, ptr %t8390
  store i64 0, ptr %t8391
  %r8392 = load i64, ptr %t8390
  %r8393 = load i64, ptr %t8391
  %r8394 = icmp eq i64 %r8392, %r8393
  %r8395 = zext i1 %r8394 to i64
  store i64 %r8395, ptr %t8396
  %r8397 = load i64, ptr %t8396
  %r8398 = icmp ne i64 %r8397, 0
  store i64 zeroinitializer, ptr %t8399
  br i1 %r8398, label %L8400, label %L8402
L8400:
  %r8403 = call i64 @rt_m_prefix()
  store i64 %r8403, ptr %t8404
  %r8405 = call i64 @rt_m_sig_alloc()
  store i64 %r8405, ptr %t8406
  %r8407 = call i64 @rt_task_fail()
  store i64 %r8407, ptr %t8408
  %r8409 = load i64, ptr %t8408
  ret i64 %r8409
L8410:
  store i64 0, ptr %t8399
  br label %L8402
L8402:
  %r8411 = load i64, ptr %t8388
  store i64 %r8411, ptr %t8412
  %r8413 = load i64, ptr %t8412
  %r8414 = load i64, ptr %t8378
  store i64 %r8414, ptr %t8415
  %r8416 = load i64, ptr %t8415
  %r8417 = call i64 @rt_poke(i64 %r8413,i64 %r8416)
  store i64 %r8417, ptr %t8418
  %r8419 = load i64, ptr %t8388
  store i64 %r8419, ptr %t8420
  store i64 8, ptr %t8421
  %r8422 = load i64, ptr %t8420
  %r8423 = load i64, ptr %t8421
  %r8424 = call i64 @rt_wadd(i64 %r8422, i64 %r8423, i64 7)
  store i64 %r8424, ptr %t8425
  %r8426 = load i64, ptr %t8425
  %r8427 = load i64, ptr %t8379
  store i64 %r8427, ptr %t8428
  %r8429 = load i64, ptr %t8428
  %r8430 = call i64 @rt_poke(i64 %r8426,i64 %r8429)
  store i64 %r8430, ptr %t8431
  %r8432 = load i64, ptr %t8388
  store i64 %r8432, ptr %t8433
  store i64 16, ptr %t8434
  %r8435 = load i64, ptr %t8433
  %r8436 = load i64, ptr %t8434
  %r8437 = call i64 @rt_wadd(i64 %r8435, i64 %r8436, i64 7)
  store i64 %r8437, ptr %t8438
  %r8439 = load i64, ptr %t8438
  store i64 0, ptr %t8440
  %r8441 = load i64, ptr %t8440
  %r8442 = call i64 @rt_poke(i64 %r8439,i64 %r8441)
  store i64 %r8442, ptr %t8443
  %r8444 = call i64 @rt_lock()
  store i64 %r8444, ptr %t8445
  store i64 1, ptr %t8446
  %r8447 = load i64, ptr %t8446
  %r8448 = call i64 @rt_shared(i64 %r8447)
  store i64 %r8448, ptr %t8449
  store i64 0, ptr %t8450
  %r8451 = load i64, ptr %t8449
  %r8452 = load i64, ptr %t8450
  %r8453 = icmp eq i64 %r8451, %r8452
  %r8454 = zext i1 %r8453 to i64
  store i64 %r8454, ptr %t8455
  %r8456 = load i64, ptr %t8455
  %r8457 = icmp ne i64 %r8456, 0
  store i64 zeroinitializer, ptr %t8458
  br i1 %r8457, label %L8459, label %L8460
L8459:
  store i64 0, ptr %t8462
  %r8463 = load i64, ptr %t8462
  %r8464 = load i64, ptr %t8388
  store i64 %r8464, ptr %t8465
  %r8466 = load i64, ptr %t8465
  %r8467 = call i64 @rt_set_shared(i64 %r8463,i64 %r8466)
  store i64 %r8467, ptr %t8468
  store i64 0, ptr %t8458
  br label %L8461
L8460:
  store i64 1, ptr %t8469
  %r8470 = load i64, ptr %t8469
  %r8471 = call i64 @rt_shared(i64 %r8470)
  store i64 %r8471, ptr %t8472
  store i64 16, ptr %t8473
  %r8474 = load i64, ptr %t8472
  %r8475 = load i64, ptr %t8473
  %r8476 = call i64 @rt_wadd(i64 %r8474, i64 %r8475, i64 7)
  store i64 %r8476, ptr %t8477
  %r8478 = load i64, ptr %t8477
  %r8479 = load i64, ptr %t8388
  store i64 %r8479, ptr %t8480
  %r8481 = load i64, ptr %t8480
  %r8482 = call i64 @rt_poke(i64 %r8478,i64 %r8481)
  store i64 %r8482, ptr %t8483
  store i64 0, ptr %t8458
  br label %L8461
L8461:
  store i64 1, ptr %t8484
  %r8485 = load i64, ptr %t8484
  %r8486 = load i64, ptr %t8388
  store i64 %r8486, ptr %t8487
  %r8488 = load i64, ptr %t8487
  %r8489 = call i64 @rt_set_shared(i64 %r8485,i64 %r8488)
  store i64 %r8489, ptr %t8490
  call void @tr_wake()
  %r8491 = call i64 @rt_unlock()
  store i64 %r8491, ptr %t8492
  store i64 0, ptr %t8493
  %r8494 = load i64, ptr %t8493
  ret i64 %r8494
}
define i64 @rt_task_listen(i64 %a191) {
entry:
  %t8495 = alloca i64
  %t8497 = alloca i64
  %t8499 = alloca i64
  %t8502 = alloca i64
  %t8504 = alloca i64
  %t8505 = alloca i64
  %t8508 = alloca i64
  %t8510 = alloca i64
  %t8515 = alloca i64
  %t8516 = alloca i64
  %t8521 = alloca i64
  %t8525 = alloca i64
  %t8528 = alloca i64
  %t8530 = alloca i64
  %t8535 = alloca i64
  %t8543 = alloca i64
  %t8544 = alloca i64
  %t8549 = alloca i64
  %t8556 = alloca i64
  %t8559 = alloca i64
  %t8560 = alloca i64
  %t8564 = alloca i64
  %t8567 = alloca i64
  %t8570 = alloca i64
  %t8572 = alloca i64
  %t8573 = alloca i64
  %t8577 = alloca i64
  %t8580 = alloca i64
  %t8581 = alloca i64
  %t8585 = alloca i64
  %t8588 = alloca i64
  %t8591 = alloca i64
  %t8552 = alloca i64
  %t8592 = alloca i64
  %t8595 = alloca i64
  %t8597 = alloca i64
  %t8602 = alloca i64
  %t8609 = alloca i64
  %t8612 = alloca i64
  %t8615 = alloca i64
  %t8605 = alloca i64
  %t8617 = alloca i64
  %t8618 = alloca i64
  %t8622 = alloca i64
  %t8625 = alloca i64
  %t8627 = alloca i64
  %t8629 = alloca i64
  %t8633 = alloca i64
  %t8635 = alloca i64
  %t8538 = alloca i64
  %t8639 = alloca i64
  %t8642 = alloca i64
  %t8643 = alloca i64
  %t8647 = alloca i64
  %t8650 = alloca i64
  %t8653 = alloca i64
  %t8655 = alloca i64
  %t8657 = alloca i64
  %t8658 = alloca i64
  %t8663 = alloca i64
  %t8671 = alloca i64
  %t8673 = alloca i64
  %t8675 = alloca i64
  %t8677 = alloca i64
  %t8666 = alloca i64
  store i64 %a191, ptr %t8495
  %r8496 = call i64 @rt_task_ready()
  store i64 %r8496, ptr %t8497
  %r8498 = call i64 @rt_lock()
  store i64 %r8498, ptr %t8499
  br label %L8500
L8500:
  store i64 0, ptr %t8502
  %r8503 = load i64, ptr %t8502
  store i64 %r8503, ptr %t8504
  store i64 0, ptr %t8505
  %r8506 = load i64, ptr %t8505
  %r8507 = call i64 @rt_shared(i64 %r8506)
  store i64 %r8507, ptr %t8508
  %r8509 = load i64, ptr %t8508
  store i64 %r8509, ptr %t8510
  br label %L8511
L8511:
  %r8514 = load i64, ptr %t8510
  store i64 %r8514, ptr %t8515
  store i64 0, ptr %t8516
  %r8517 = load i64, ptr %t8515
  %r8518 = load i64, ptr %t8516
  %r8519 = icmp ne i64 %r8517, %r8518
  %r8520 = zext i1 %r8519 to i64
  store i64 %r8520, ptr %t8521
  %r8522 = load i64, ptr %t8521
  %r8523 = icmp ne i64 %r8522, 0
  br i1 %r8523, label %L8512, label %L8513
L8512:
  %r8524 = load i64, ptr %t8510
  store i64 %r8524, ptr %t8525
  %r8526 = load i64, ptr %t8525
  %r8527 = call i64 @rt_peek(i64 %r8526)
  store i64 %r8527, ptr %t8528
  %r8529 = load i64, ptr %t8495
  store i64 %r8529, ptr %t8530
  %r8531 = load i64, ptr %t8528
  %r8532 = load i64, ptr %t8530
  %r8533 = icmp eq i64 %r8531, %r8532
  %r8534 = zext i1 %r8533 to i64
  store i64 %r8534, ptr %t8535
  %r8536 = load i64, ptr %t8535
  %r8537 = icmp ne i64 %r8536, 0
  store i64 zeroinitializer, ptr %t8538
  br i1 %r8537, label %L8539, label %L8541
L8539:
  %r8542 = load i64, ptr %t8504
  store i64 %r8542, ptr %t8543
  store i64 0, ptr %t8544
  %r8545 = load i64, ptr %t8543
  %r8546 = load i64, ptr %t8544
  %r8547 = icmp eq i64 %r8545, %r8546
  %r8548 = zext i1 %r8547 to i64
  store i64 %r8548, ptr %t8549
  %r8550 = load i64, ptr %t8549
  %r8551 = icmp ne i64 %r8550, 0
  store i64 zeroinitializer, ptr %t8552
  br i1 %r8551, label %L8553, label %L8554
L8553:
  store i64 0, ptr %t8556
  %r8557 = load i64, ptr %t8556
  %r8558 = load i64, ptr %t8510
  store i64 %r8558, ptr %t8559
  store i64 16, ptr %t8560
  %r8561 = load i64, ptr %t8559
  %r8562 = load i64, ptr %t8560
  %r8563 = call i64 @rt_wadd(i64 %r8561, i64 %r8562, i64 7)
  store i64 %r8563, ptr %t8564
  %r8565 = load i64, ptr %t8564
  %r8566 = call i64 @rt_peek(i64 %r8565)
  store i64 %r8566, ptr %t8567
  %r8568 = load i64, ptr %t8567
  %r8569 = call i64 @rt_set_shared(i64 %r8557,i64 %r8568)
  store i64 %r8569, ptr %t8570
  store i64 0, ptr %t8552
  br label %L8555
L8554:
  %r8571 = load i64, ptr %t8504
  store i64 %r8571, ptr %t8572
  store i64 16, ptr %t8573
  %r8574 = load i64, ptr %t8572
  %r8575 = load i64, ptr %t8573
  %r8576 = call i64 @rt_wadd(i64 %r8574, i64 %r8575, i64 7)
  store i64 %r8576, ptr %t8577
  %r8578 = load i64, ptr %t8577
  %r8579 = load i64, ptr %t8510
  store i64 %r8579, ptr %t8580
  store i64 16, ptr %t8581
  %r8582 = load i64, ptr %t8580
  %r8583 = load i64, ptr %t8581
  %r8584 = call i64 @rt_wadd(i64 %r8582, i64 %r8583, i64 7)
  store i64 %r8584, ptr %t8585
  %r8586 = load i64, ptr %t8585
  %r8587 = call i64 @rt_peek(i64 %r8586)
  store i64 %r8587, ptr %t8588
  %r8589 = load i64, ptr %t8588
  %r8590 = call i64 @rt_poke(i64 %r8578,i64 %r8589)
  store i64 %r8590, ptr %t8591
  store i64 0, ptr %t8552
  br label %L8555
L8555:
  store i64 1, ptr %t8592
  %r8593 = load i64, ptr %t8592
  %r8594 = call i64 @rt_shared(i64 %r8593)
  store i64 %r8594, ptr %t8595
  %r8596 = load i64, ptr %t8510
  store i64 %r8596, ptr %t8597
  %r8598 = load i64, ptr %t8595
  %r8599 = load i64, ptr %t8597
  %r8600 = icmp eq i64 %r8598, %r8599
  %r8601 = zext i1 %r8600 to i64
  store i64 %r8601, ptr %t8602
  %r8603 = load i64, ptr %t8602
  %r8604 = icmp ne i64 %r8603, 0
  store i64 zeroinitializer, ptr %t8605
  br i1 %r8604, label %L8606, label %L8608
L8606:
  store i64 1, ptr %t8609
  %r8610 = load i64, ptr %t8609
  %r8611 = load i64, ptr %t8504
  store i64 %r8611, ptr %t8612
  %r8613 = load i64, ptr %t8612
  %r8614 = call i64 @rt_set_shared(i64 %r8610,i64 %r8613)
  store i64 %r8614, ptr %t8615
  store i64 0, ptr %t8605
  br label %L8608
L8608:
  %r8616 = load i64, ptr %t8510
  store i64 %r8616, ptr %t8617
  store i64 8, ptr %t8618
  %r8619 = load i64, ptr %t8617
  %r8620 = load i64, ptr %t8618
  %r8621 = call i64 @rt_wadd(i64 %r8619, i64 %r8620, i64 7)
  store i64 %r8621, ptr %t8622
  %r8623 = load i64, ptr %t8622
  %r8624 = call i64 @rt_peek(i64 %r8623)
  store i64 %r8624, ptr %t8625
  %r8626 = load i64, ptr %t8625
  store i64 %r8626, ptr %t8627
  %r8628 = load i64, ptr %t8510
  store i64 %r8628, ptr %t8629
  %r8630 = load i64, ptr %t8629
  %r8631 = load i64, ptr %t8629
  call void @free(i64 %r8631)
  %r8632 = call i64 @rt_unlock()
  store i64 %r8632, ptr %t8633
  %r8634 = load i64, ptr %t8627
  store i64 %r8634, ptr %t8635
  %r8636 = load i64, ptr %t8635
  ret i64 %r8636
L8637:
  store i64 0, ptr %t8538
  br label %L8541
L8541:
  %r8638 = load i64, ptr %t8510
  store i64 %r8638, ptr %t8639
  %r8640 = load i64, ptr %t8639
  store i64 %r8640, ptr %t8504
  %r8641 = load i64, ptr %t8510
  store i64 %r8641, ptr %t8642
  store i64 16, ptr %t8643
  %r8644 = load i64, ptr %t8642
  %r8645 = load i64, ptr %t8643
  %r8646 = call i64 @rt_wadd(i64 %r8644, i64 %r8645, i64 7)
  store i64 %r8646, ptr %t8647
  %r8648 = load i64, ptr %t8647
  %r8649 = call i64 @rt_peek(i64 %r8648)
  store i64 %r8649, ptr %t8650
  %r8651 = load i64, ptr %t8650
  store i64 %r8651, ptr %t8510
  br label %L8511
L8513:
  %r8652 = call i64 @tr_wait()
  store i64 %r8652, ptr %t8653
  %r8654 = load i64, ptr %t8653
  store i64 %r8654, ptr %t8655
  %r8656 = load i64, ptr %t8655
  store i64 %r8656, ptr %t8657
  store i64 0, ptr %t8658
  %r8659 = load i64, ptr %t8657
  %r8660 = load i64, ptr %t8658
  %r8661 = icmp eq i64 %r8659, %r8660
  %r8662 = zext i1 %r8661 to i64
  store i64 %r8662, ptr %t8663
  %r8664 = load i64, ptr %t8663
  %r8665 = icmp ne i64 %r8664, 0
  store i64 zeroinitializer, ptr %t8666
  br i1 %r8665, label %L8667, label %L8669
L8667:
  %r8670 = call i64 @rt_unlock()
  store i64 %r8670, ptr %t8671
  %r8672 = call i64 @rt_m_prefix()
  store i64 %r8672, ptr %t8673
  %r8674 = call i64 @rt_m_sig_wait()
  store i64 %r8674, ptr %t8675
  %r8676 = call i64 @rt_task_fail()
  store i64 %r8676, ptr %t8677
  %r8678 = load i64, ptr %t8677
  ret i64 %r8678
L8679:
  store i64 0, ptr %t8666
  br label %L8669
L8669:
  br label %L8500
L8501:
  ret i64 0
}
@train_zero = private constant [1 x i64] zeroinitializer

