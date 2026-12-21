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
declare i64 @calloc(i64, i64)
declare i64 @memmove(i64, i64, i64)
declare i64 @realloc(i64, i64)
declare void @free(i64)
declare i64 @memcpy(i64, i64, i64)
declare i32 @memcmp(i64, i64, i64)
declare i32 @putchar(i32)
declare void @exit(i32)
define i64 @rt_peek8(i64 %a45) {
entry:
  %t135 = alloca i64
  %t137 = alloca i64
  %t141 = alloca i64
  store i64 %a45, ptr %t135
  %r136 = load i64, ptr %t135
  store i64 %r136, ptr %t137
  %r138 = load i64, ptr %t137
  %r139 = load i64, ptr %t137
  %r140 = call i64 @tr_peek8(i64 %r139)
  store i64 %r140, ptr %t141
  %r142 = load i64, ptr %t141
  ret i64 %r142
}
define i64 @rt_poke8(i64 %a46,i64 %a47) {
entry:
  %t143 = alloca i64
  %t144 = alloca i64
  %t146 = alloca i64
  %t149 = alloca i64
  store i64 %a46, ptr %t143
  store i64 %a47, ptr %t144
  %r145 = load i64, ptr %t143
  store i64 %r145, ptr %t146
  %r147 = load i64, ptr %t146
  %r148 = load i64, ptr %t144
  store i64 %r148, ptr %t149
  %r150 = load i64, ptr %t149
  %r151 = load i64, ptr %t146
  %r152 = load i64, ptr %t149
  call void @tr_poke8(i64 %r151, i64 %r152)
  ret i64 0
}
define i64 @rt_peek(i64 %a48) {
entry:
  %t153 = alloca i64
  %t155 = alloca i64
  %t159 = alloca i64
  store i64 %a48, ptr %t153
  %r154 = load i64, ptr %t153
  store i64 %r154, ptr %t155
  %r156 = load i64, ptr %t155
  %r157 = load i64, ptr %t155
  %r158 = call i64 @tr_peek64(i64 %r157)
  store i64 %r158, ptr %t159
  %r160 = load i64, ptr %t159
  ret i64 %r160
}
define i64 @rt_poke(i64 %a49,i64 %a50) {
entry:
  %t161 = alloca i64
  %t162 = alloca i64
  %t164 = alloca i64
  %t167 = alloca i64
  store i64 %a49, ptr %t161
  store i64 %a50, ptr %t162
  %r163 = load i64, ptr %t161
  store i64 %r163, ptr %t164
  %r165 = load i64, ptr %t164
  %r166 = load i64, ptr %t162
  store i64 %r166, ptr %t167
  %r168 = load i64, ptr %t167
  %r169 = load i64, ptr %t164
  %r170 = load i64, ptr %t167
  call void @tr_poke64(i64 %r169, i64 %r170)
  ret i64 0
}
define i64 @rt_err(i64 %a51) {
entry:
  %t171 = alloca i64
  %t173 = alloca i64
  store i64 %a51, ptr %t171
  %r172 = load i64, ptr %t171
  store i64 %r172, ptr %t173
  %r174 = load i64, ptr %t173
  %r175 = load i64, ptr %t173
  call void @tr_err(i64 %r175)
  ret i64 0
}
define i64 @rt_quit(i64 %a52) {
entry:
  %t176 = alloca i64
  %t178 = alloca i64
  store i64 %a52, ptr %t176
  %r177 = load i64, ptr %t176
  store i64 %r177, ptr %t178
  %r179 = load i64, ptr %t178
  %r180 = load i64, ptr %t178
  %r181 = trunc i64 %r180 to i32
  call void @exit(i32 %r181)
  ret i64 0
}
define i64 @rt_out(i64 %a53) {
entry:
  %t182 = alloca i64
  %t184 = alloca i64
  %t187 = alloca i64
  %t193 = alloca i64
  %t195 = alloca i64
  %t197 = alloca i64
  %t198 = alloca i64
  %t203 = alloca i64
  %t210 = alloca i64
  %t213 = alloca i64
  %t206 = alloca i64
  store i64 %a53, ptr %t182
  %r183 = load i64, ptr %t182
  store i64 %r183, ptr %t184
  %r185 = load i64, ptr %t184
  %r186 = call i64 @rt_wconvert(i64 %r185, i64 7, i64 6)
  store i64 %r186, ptr %t187
  %r188 = load i64, ptr %t187
  %r189 = load i64, ptr %t187
  %r190 = trunc i64 %r189 to i32
  %r191 = call i32 @putchar(i32 %r190)
  %r192 = sext i32 %r191 to i64
  store i64 %r192, ptr %t193
  %r194 = load i64, ptr %t193
  store i64 %r194, ptr %t195
  %r196 = load i64, ptr %t195
  store i64 %r196, ptr %t197
  store i64 0, ptr %t198
  %r199 = load i64, ptr %t197
  %r200 = load i64, ptr %t198
  %r201 = icmp slt i64 %r199, %r200
  %r202 = zext i1 %r201 to i64
  store i64 %r202, ptr %t203
  %r204 = load i64, ptr %t203
  %r205 = icmp ne i64 %r204, 0
  store i64 zeroinitializer, ptr %t206
  br i1 %r205, label %L207, label %L209
L207:
  store i64 102, ptr %t210
  %r211 = load i64, ptr %t210
  %r212 = call i64 @rt_quit(i64 %r211)
  store i64 %r212, ptr %t213
  store i64 0, ptr %t206
  br label %L209
L209:
  %r214 = load i64, ptr %t206
  ret i64 %r214
}
define i64 @rt_st(i64 %a54) {
entry:
  %t215 = alloca i64
  %t217 = alloca i64
  %t219 = alloca i64
  %t221 = alloca i64
  %t223 = alloca i64
  %t224 = alloca i64
  %t228 = alloca i64
  %t232 = alloca i64
  %t235 = alloca i64
  store i64 %a54, ptr %t215
  %r216 = call i64 @tr_state()
  store i64 %r216, ptr %t217
  %r218 = load i64, ptr %t217
  store i64 %r218, ptr %t219
  %r220 = load i64, ptr %t219
  store i64 %r220, ptr %t221
  %r222 = load i64, ptr %t215
  store i64 %r222, ptr %t223
  store i64 8, ptr %t224
  %r225 = load i64, ptr %t223
  %r226 = load i64, ptr %t224
  %r227 = call i64 @rt_wmul(i64 %r225, i64 %r226, i64 7)
  store i64 %r227, ptr %t228
  %r229 = load i64, ptr %t221
  %r230 = load i64, ptr %t228
  %r231 = call i64 @rt_wadd(i64 %r229, i64 %r230, i64 7)
  store i64 %r231, ptr %t232
  %r233 = load i64, ptr %t232
  %r234 = call i64 @rt_peek(i64 %r233)
  store i64 %r234, ptr %t235
  %r236 = load i64, ptr %t235
  ret i64 %r236
}
define i64 @rt_set_st(i64 %a55,i64 %a56) {
entry:
  %t237 = alloca i64
  %t238 = alloca i64
  %t240 = alloca i64
  %t242 = alloca i64
  %t244 = alloca i64
  %t246 = alloca i64
  %t247 = alloca i64
  %t251 = alloca i64
  %t255 = alloca i64
  %t258 = alloca i64
  %t261 = alloca i64
  store i64 %a55, ptr %t237
  store i64 %a56, ptr %t238
  %r239 = call i64 @tr_state()
  store i64 %r239, ptr %t240
  %r241 = load i64, ptr %t240
  store i64 %r241, ptr %t242
  %r243 = load i64, ptr %t242
  store i64 %r243, ptr %t244
  %r245 = load i64, ptr %t237
  store i64 %r245, ptr %t246
  store i64 8, ptr %t247
  %r248 = load i64, ptr %t246
  %r249 = load i64, ptr %t247
  %r250 = call i64 @rt_wmul(i64 %r248, i64 %r249, i64 7)
  store i64 %r250, ptr %t251
  %r252 = load i64, ptr %t244
  %r253 = load i64, ptr %t251
  %r254 = call i64 @rt_wadd(i64 %r252, i64 %r253, i64 7)
  store i64 %r254, ptr %t255
  %r256 = load i64, ptr %t255
  %r257 = load i64, ptr %t238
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
define i64 @rt_m_utf8() {
entry:
  %t1206 = alloca i64
  %t1209 = alloca i64
  %t1210 = alloca i64
  %t1213 = alloca i64
  %t1214 = alloca i64
  %t1217 = alloca i64
  %t1218 = alloca i64
  %t1221 = alloca i64
  %t1222 = alloca i64
  %t1225 = alloca i64
  %t1226 = alloca i64
  %t1229 = alloca i64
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
  %t1286 = alloca i64
  %t1289 = alloca i64
  %t1290 = alloca i64
  %t1293 = alloca i64
  store i64 105, ptr %t1206
  %r1207 = load i64, ptr %t1206
  %r1208 = call i64 @rt_err(i64 %r1207)
  store i64 %r1208, ptr %t1209
  store i64 110, ptr %t1210
  %r1211 = load i64, ptr %t1210
  %r1212 = call i64 @rt_err(i64 %r1211)
  store i64 %r1212, ptr %t1213
  store i64 118, ptr %t1214
  %r1215 = load i64, ptr %t1214
  %r1216 = call i64 @rt_err(i64 %r1215)
  store i64 %r1216, ptr %t1217
  store i64 97, ptr %t1218
  %r1219 = load i64, ptr %t1218
  %r1220 = call i64 @rt_err(i64 %r1219)
  store i64 %r1220, ptr %t1221
  store i64 108, ptr %t1222
  %r1223 = load i64, ptr %t1222
  %r1224 = call i64 @rt_err(i64 %r1223)
  store i64 %r1224, ptr %t1225
  store i64 105, ptr %t1226
  %r1227 = load i64, ptr %t1226
  %r1228 = call i64 @rt_err(i64 %r1227)
  store i64 %r1228, ptr %t1229
  store i64 100, ptr %t1230
  %r1231 = load i64, ptr %t1230
  %r1232 = call i64 @rt_err(i64 %r1231)
  store i64 %r1232, ptr %t1233
  store i64 32, ptr %t1234
  %r1235 = load i64, ptr %t1234
  %r1236 = call i64 @rt_err(i64 %r1235)
  store i64 %r1236, ptr %t1237
  store i64 85, ptr %t1238
  %r1239 = load i64, ptr %t1238
  %r1240 = call i64 @rt_err(i64 %r1239)
  store i64 %r1240, ptr %t1241
  store i64 84, ptr %t1242
  %r1243 = load i64, ptr %t1242
  %r1244 = call i64 @rt_err(i64 %r1243)
  store i64 %r1244, ptr %t1245
  store i64 70, ptr %t1246
  %r1247 = load i64, ptr %t1246
  %r1248 = call i64 @rt_err(i64 %r1247)
  store i64 %r1248, ptr %t1249
  store i64 45, ptr %t1250
  %r1251 = load i64, ptr %t1250
  %r1252 = call i64 @rt_err(i64 %r1251)
  store i64 %r1252, ptr %t1253
  store i64 56, ptr %t1254
  %r1255 = load i64, ptr %t1254
  %r1256 = call i64 @rt_err(i64 %r1255)
  store i64 %r1256, ptr %t1257
  store i64 32, ptr %t1258
  %r1259 = load i64, ptr %t1258
  %r1260 = call i64 @rt_err(i64 %r1259)
  store i64 %r1260, ptr %t1261
  store i64 98, ptr %t1262
  %r1263 = load i64, ptr %t1262
  %r1264 = call i64 @rt_err(i64 %r1263)
  store i64 %r1264, ptr %t1265
  store i64 111, ptr %t1266
  %r1267 = load i64, ptr %t1266
  %r1268 = call i64 @rt_err(i64 %r1267)
  store i64 %r1268, ptr %t1269
  store i64 117, ptr %t1270
  %r1271 = load i64, ptr %t1270
  %r1272 = call i64 @rt_err(i64 %r1271)
  store i64 %r1272, ptr %t1273
  store i64 110, ptr %t1274
  %r1275 = load i64, ptr %t1274
  %r1276 = call i64 @rt_err(i64 %r1275)
  store i64 %r1276, ptr %t1277
  store i64 100, ptr %t1278
  %r1279 = load i64, ptr %t1278
  %r1280 = call i64 @rt_err(i64 %r1279)
  store i64 %r1280, ptr %t1281
  store i64 97, ptr %t1282
  %r1283 = load i64, ptr %t1282
  %r1284 = call i64 @rt_err(i64 %r1283)
  store i64 %r1284, ptr %t1285
  store i64 114, ptr %t1286
  %r1287 = load i64, ptr %t1286
  %r1288 = call i64 @rt_err(i64 %r1287)
  store i64 %r1288, ptr %t1289
  store i64 121, ptr %t1290
  %r1291 = load i64, ptr %t1290
  %r1292 = call i64 @rt_err(i64 %r1291)
  store i64 %r1292, ptr %t1293
  ret i64 0
}
define i64 @rt_m_prefix() {
entry:
  %t1294 = alloca i64
  %t1297 = alloca i64
  %t1298 = alloca i64
  %t1303 = alloca i64
  %t1310 = alloca i64
  %t1312 = alloca i64
  %t1315 = alloca i64
  %t1306 = alloca i64
  %t1317 = alloca i64
  store i64 15, ptr %t1294
  %r1295 = load i64, ptr %t1294
  %r1296 = call i64 @rt_st(i64 %r1295)
  store i64 %r1296, ptr %t1297
  store i64 0, ptr %t1298
  %r1299 = load i64, ptr %t1297
  %r1300 = load i64, ptr %t1298
  %r1301 = icmp eq i64 %r1299, %r1300
  %r1302 = zext i1 %r1301 to i64
  store i64 %r1302, ptr %t1303
  %r1304 = load i64, ptr %t1303
  %r1305 = icmp ne i64 %r1304, 0
  store i64 zeroinitializer, ptr %t1306
  br i1 %r1305, label %L1307, label %L1309
L1307:
  store i64 15, ptr %t1310
  %r1311 = load i64, ptr %t1310
  store i64 1, ptr %t1312
  %r1313 = load i64, ptr %t1312
  %r1314 = call i64 @rt_set_st(i64 %r1311,i64 %r1313)
  store i64 %r1314, ptr %t1315
  call void @tr_panic_enter()
  store i64 0, ptr %t1306
  br label %L1309
L1309:
  %r1316 = call i64 @rt_m_prefix_text()
  store i64 %r1316, ptr %t1317
  ret i64 0
}
define i64 @rt_m_prefix_text() {
entry:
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
  store i64 116, ptr %t1318
  %r1319 = load i64, ptr %t1318
  %r1320 = call i64 @rt_err(i64 %r1319)
  store i64 %r1320, ptr %t1321
  store i64 114, ptr %t1322
  %r1323 = load i64, ptr %t1322
  %r1324 = call i64 @rt_err(i64 %r1323)
  store i64 %r1324, ptr %t1325
  store i64 97, ptr %t1326
  %r1327 = load i64, ptr %t1326
  %r1328 = call i64 @rt_err(i64 %r1327)
  store i64 %r1328, ptr %t1329
  store i64 105, ptr %t1330
  %r1331 = load i64, ptr %t1330
  %r1332 = call i64 @rt_err(i64 %r1331)
  store i64 %r1332, ptr %t1333
  store i64 110, ptr %t1334
  %r1335 = load i64, ptr %t1334
  %r1336 = call i64 @rt_err(i64 %r1335)
  store i64 %r1336, ptr %t1337
  store i64 58, ptr %t1338
  %r1339 = load i64, ptr %t1338
  %r1340 = call i64 @rt_err(i64 %r1339)
  store i64 %r1340, ptr %t1341
  store i64 32, ptr %t1342
  %r1343 = load i64, ptr %t1342
  %r1344 = call i64 @rt_err(i64 %r1343)
  store i64 %r1344, ptr %t1345
  store i64 112, ptr %t1346
  %r1347 = load i64, ptr %t1346
  %r1348 = call i64 @rt_err(i64 %r1347)
  store i64 %r1348, ptr %t1349
  store i64 97, ptr %t1350
  %r1351 = load i64, ptr %t1350
  %r1352 = call i64 @rt_err(i64 %r1351)
  store i64 %r1352, ptr %t1353
  store i64 110, ptr %t1354
  %r1355 = load i64, ptr %t1354
  %r1356 = call i64 @rt_err(i64 %r1355)
  store i64 %r1356, ptr %t1357
  store i64 105, ptr %t1358
  %r1359 = load i64, ptr %t1358
  %r1360 = call i64 @rt_err(i64 %r1359)
  store i64 %r1360, ptr %t1361
  store i64 99, ptr %t1362
  %r1363 = load i64, ptr %t1362
  %r1364 = call i64 @rt_err(i64 %r1363)
  store i64 %r1364, ptr %t1365
  store i64 58, ptr %t1366
  %r1367 = load i64, ptr %t1366
  %r1368 = call i64 @rt_err(i64 %r1367)
  store i64 %r1368, ptr %t1369
  store i64 32, ptr %t1370
  %r1371 = load i64, ptr %t1370
  %r1372 = call i64 @rt_err(i64 %r1371)
  store i64 %r1372, ptr %t1373
  ret i64 0
}
define i64 @rt_m_stats_a() {
entry:
  %t1374 = alloca i64
  %t1377 = alloca i64
  %t1378 = alloca i64
  %t1381 = alloca i64
  %t1382 = alloca i64
  %t1385 = alloca i64
  %t1386 = alloca i64
  %t1389 = alloca i64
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
  store i64 116, ptr %t1374
  %r1375 = load i64, ptr %t1374
  %r1376 = call i64 @rt_err(i64 %r1375)
  store i64 %r1376, ptr %t1377
  store i64 114, ptr %t1378
  %r1379 = load i64, ptr %t1378
  %r1380 = call i64 @rt_err(i64 %r1379)
  store i64 %r1380, ptr %t1381
  store i64 97, ptr %t1382
  %r1383 = load i64, ptr %t1382
  %r1384 = call i64 @rt_err(i64 %r1383)
  store i64 %r1384, ptr %t1385
  store i64 105, ptr %t1386
  %r1387 = load i64, ptr %t1386
  %r1388 = call i64 @rt_err(i64 %r1387)
  store i64 %r1388, ptr %t1389
  store i64 110, ptr %t1390
  %r1391 = load i64, ptr %t1390
  %r1392 = call i64 @rt_err(i64 %r1391)
  store i64 %r1392, ptr %t1393
  store i64 45, ptr %t1394
  %r1395 = load i64, ptr %t1394
  %r1396 = call i64 @rt_err(i64 %r1395)
  store i64 %r1396, ptr %t1397
  store i64 115, ptr %t1398
  %r1399 = load i64, ptr %t1398
  %r1400 = call i64 @rt_err(i64 %r1399)
  store i64 %r1400, ptr %t1401
  store i64 116, ptr %t1402
  %r1403 = load i64, ptr %t1402
  %r1404 = call i64 @rt_err(i64 %r1403)
  store i64 %r1404, ptr %t1405
  store i64 97, ptr %t1406
  %r1407 = load i64, ptr %t1406
  %r1408 = call i64 @rt_err(i64 %r1407)
  store i64 %r1408, ptr %t1409
  store i64 116, ptr %t1410
  %r1411 = load i64, ptr %t1410
  %r1412 = call i64 @rt_err(i64 %r1411)
  store i64 %r1412, ptr %t1413
  store i64 115, ptr %t1414
  %r1415 = load i64, ptr %t1414
  %r1416 = call i64 @rt_err(i64 %r1415)
  store i64 %r1416, ptr %t1417
  store i64 58, ptr %t1418
  %r1419 = load i64, ptr %t1418
  %r1420 = call i64 @rt_err(i64 %r1419)
  store i64 %r1420, ptr %t1421
  store i64 32, ptr %t1422
  %r1423 = load i64, ptr %t1422
  %r1424 = call i64 @rt_err(i64 %r1423)
  store i64 %r1424, ptr %t1425
  store i64 108, ptr %t1426
  %r1427 = load i64, ptr %t1426
  %r1428 = call i64 @rt_err(i64 %r1427)
  store i64 %r1428, ptr %t1429
  store i64 105, ptr %t1430
  %r1431 = load i64, ptr %t1430
  %r1432 = call i64 @rt_err(i64 %r1431)
  store i64 %r1432, ptr %t1433
  store i64 118, ptr %t1434
  %r1435 = load i64, ptr %t1434
  %r1436 = call i64 @rt_err(i64 %r1435)
  store i64 %r1436, ptr %t1437
  store i64 101, ptr %t1438
  %r1439 = load i64, ptr %t1438
  %r1440 = call i64 @rt_err(i64 %r1439)
  store i64 %r1440, ptr %t1441
  store i64 32, ptr %t1442
  %r1443 = load i64, ptr %t1442
  %r1444 = call i64 @rt_err(i64 %r1443)
  store i64 %r1444, ptr %t1445
  store i64 115, ptr %t1446
  %r1447 = load i64, ptr %t1446
  %r1448 = call i64 @rt_err(i64 %r1447)
  store i64 %r1448, ptr %t1449
  store i64 116, ptr %t1450
  %r1451 = load i64, ptr %t1450
  %r1452 = call i64 @rt_err(i64 %r1451)
  store i64 %r1452, ptr %t1453
  store i64 114, ptr %t1454
  %r1455 = load i64, ptr %t1454
  %r1456 = call i64 @rt_err(i64 %r1455)
  store i64 %r1456, ptr %t1457
  store i64 105, ptr %t1458
  %r1459 = load i64, ptr %t1458
  %r1460 = call i64 @rt_err(i64 %r1459)
  store i64 %r1460, ptr %t1461
  store i64 110, ptr %t1462
  %r1463 = load i64, ptr %t1462
  %r1464 = call i64 @rt_err(i64 %r1463)
  store i64 %r1464, ptr %t1465
  store i64 103, ptr %t1466
  %r1467 = load i64, ptr %t1466
  %r1468 = call i64 @rt_err(i64 %r1467)
  store i64 %r1468, ptr %t1469
  store i64 115, ptr %t1470
  %r1471 = load i64, ptr %t1470
  %r1472 = call i64 @rt_err(i64 %r1471)
  store i64 %r1472, ptr %t1473
  store i64 61, ptr %t1474
  %r1475 = load i64, ptr %t1474
  %r1476 = call i64 @rt_err(i64 %r1475)
  store i64 %r1476, ptr %t1477
  ret i64 0
}
define i64 @rt_m_stats_b() {
entry:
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
  %t1498 = alloca i64
  %t1501 = alloca i64
  store i64 32, ptr %t1478
  %r1479 = load i64, ptr %t1478
  %r1480 = call i64 @rt_err(i64 %r1479)
  store i64 %r1480, ptr %t1481
  store i64 118, ptr %t1482
  %r1483 = load i64, ptr %t1482
  %r1484 = call i64 @rt_err(i64 %r1483)
  store i64 %r1484, ptr %t1485
  store i64 101, ptr %t1486
  %r1487 = load i64, ptr %t1486
  %r1488 = call i64 @rt_err(i64 %r1487)
  store i64 %r1488, ptr %t1489
  store i64 99, ptr %t1490
  %r1491 = load i64, ptr %t1490
  %r1492 = call i64 @rt_err(i64 %r1491)
  store i64 %r1492, ptr %t1493
  store i64 115, ptr %t1494
  %r1495 = load i64, ptr %t1494
  %r1496 = call i64 @rt_err(i64 %r1495)
  store i64 %r1496, ptr %t1497
  store i64 61, ptr %t1498
  %r1499 = load i64, ptr %t1498
  %r1500 = call i64 @rt_err(i64 %r1499)
  store i64 %r1500, ptr %t1501
  ret i64 0
}
define i64 @rt_m_stats_c() {
entry:
  %t1502 = alloca i64
  %t1505 = alloca i64
  %t1506 = alloca i64
  %t1509 = alloca i64
  %t1510 = alloca i64
  %t1513 = alloca i64
  %t1514 = alloca i64
  %t1517 = alloca i64
  %t1518 = alloca i64
  %t1521 = alloca i64
  %t1522 = alloca i64
  %t1525 = alloca i64
  %t1526 = alloca i64
  %t1529 = alloca i64
  store i64 32, ptr %t1502
  %r1503 = load i64, ptr %t1502
  %r1504 = call i64 @rt_err(i64 %r1503)
  store i64 %r1504, ptr %t1505
  store i64 98, ptr %t1506
  %r1507 = load i64, ptr %t1506
  %r1508 = call i64 @rt_err(i64 %r1507)
  store i64 %r1508, ptr %t1509
  store i64 111, ptr %t1510
  %r1511 = load i64, ptr %t1510
  %r1512 = call i64 @rt_err(i64 %r1511)
  store i64 %r1512, ptr %t1513
  store i64 120, ptr %t1514
  %r1515 = load i64, ptr %t1514
  %r1516 = call i64 @rt_err(i64 %r1515)
  store i64 %r1516, ptr %t1517
  store i64 101, ptr %t1518
  %r1519 = load i64, ptr %t1518
  %r1520 = call i64 @rt_err(i64 %r1519)
  store i64 %r1520, ptr %t1521
  store i64 115, ptr %t1522
  %r1523 = load i64, ptr %t1522
  %r1524 = call i64 @rt_err(i64 %r1523)
  store i64 %r1524, ptr %t1525
  store i64 61, ptr %t1526
  %r1527 = load i64, ptr %t1526
  %r1528 = call i64 @rt_err(i64 %r1527)
  store i64 %r1528, ptr %t1529
  ret i64 0
}
define i64 @rt_m_stats_d() {
entry:
  %t1530 = alloca i64
  %t1533 = alloca i64
  %t1534 = alloca i64
  %t1537 = alloca i64
  %t1538 = alloca i64
  %t1541 = alloca i64
  %t1542 = alloca i64
  %t1545 = alloca i64
  %t1546 = alloca i64
  %t1549 = alloca i64
  %t1550 = alloca i64
  %t1553 = alloca i64
  %t1554 = alloca i64
  %t1557 = alloca i64
  %t1558 = alloca i64
  %t1561 = alloca i64
  %t1562 = alloca i64
  %t1565 = alloca i64
  %t1566 = alloca i64
  %t1569 = alloca i64
  %t1570 = alloca i64
  %t1573 = alloca i64
  %t1574 = alloca i64
  %t1577 = alloca i64
  %t1578 = alloca i64
  %t1581 = alloca i64
  %t1582 = alloca i64
  %t1585 = alloca i64
  store i64 32, ptr %t1530
  %r1531 = load i64, ptr %t1530
  %r1532 = call i64 @rt_err(i64 %r1531)
  store i64 %r1532, ptr %t1533
  store i64 104, ptr %t1534
  %r1535 = load i64, ptr %t1534
  %r1536 = call i64 @rt_err(i64 %r1535)
  store i64 %r1536, ptr %t1537
  store i64 105, ptr %t1538
  %r1539 = load i64, ptr %t1538
  %r1540 = call i64 @rt_err(i64 %r1539)
  store i64 %r1540, ptr %t1541
  store i64 103, ptr %t1542
  %r1543 = load i64, ptr %t1542
  %r1544 = call i64 @rt_err(i64 %r1543)
  store i64 %r1544, ptr %t1545
  store i64 104, ptr %t1546
  %r1547 = load i64, ptr %t1546
  %r1548 = call i64 @rt_err(i64 %r1547)
  store i64 %r1548, ptr %t1549
  store i64 32, ptr %t1550
  %r1551 = load i64, ptr %t1550
  %r1552 = call i64 @rt_err(i64 %r1551)
  store i64 %r1552, ptr %t1553
  store i64 115, ptr %t1554
  %r1555 = load i64, ptr %t1554
  %r1556 = call i64 @rt_err(i64 %r1555)
  store i64 %r1556, ptr %t1557
  store i64 116, ptr %t1558
  %r1559 = load i64, ptr %t1558
  %r1560 = call i64 @rt_err(i64 %r1559)
  store i64 %r1560, ptr %t1561
  store i64 114, ptr %t1562
  %r1563 = load i64, ptr %t1562
  %r1564 = call i64 @rt_err(i64 %r1563)
  store i64 %r1564, ptr %t1565
  store i64 105, ptr %t1566
  %r1567 = load i64, ptr %t1566
  %r1568 = call i64 @rt_err(i64 %r1567)
  store i64 %r1568, ptr %t1569
  store i64 110, ptr %t1570
  %r1571 = load i64, ptr %t1570
  %r1572 = call i64 @rt_err(i64 %r1571)
  store i64 %r1572, ptr %t1573
  store i64 103, ptr %t1574
  %r1575 = load i64, ptr %t1574
  %r1576 = call i64 @rt_err(i64 %r1575)
  store i64 %r1576, ptr %t1577
  store i64 115, ptr %t1578
  %r1579 = load i64, ptr %t1578
  %r1580 = call i64 @rt_err(i64 %r1579)
  store i64 %r1580, ptr %t1581
  store i64 61, ptr %t1582
  %r1583 = load i64, ptr %t1582
  %r1584 = call i64 @rt_err(i64 %r1583)
  store i64 %r1584, ptr %t1585
  ret i64 0
}
define i64 @rt_err_cstr(i64 %a57) {
entry:
  %t1586 = alloca i64
  %t1588 = alloca i64
  %t1590 = alloca i64
  %t1594 = alloca i64
  %t1597 = alloca i64
  %t1599 = alloca i64
  %t1601 = alloca i64
  %t1602 = alloca i64
  %t1607 = alloca i64
  %t1610 = alloca i64
  %t1616 = alloca i64
  %t1619 = alloca i64
  %t1620 = alloca i64
  %t1624 = alloca i64
  store i64 %a57, ptr %t1586
  %r1587 = load i64, ptr %t1586
  store i64 %r1587, ptr %t1588
  %r1589 = load i64, ptr %t1588
  store i64 %r1589, ptr %t1590
  br label %L1591
L1591:
  %r1593 = load i64, ptr %t1590
  store i64 %r1593, ptr %t1594
  %r1595 = load i64, ptr %t1594
  %r1596 = call i64 @rt_peek8(i64 %r1595)
  store i64 %r1596, ptr %t1597
  %r1598 = load i64, ptr %t1597
  store i64 %r1598, ptr %t1599
  %r1600 = load i64, ptr %t1599
  store i64 %r1600, ptr %t1601
  store i64 0, ptr %t1602
  %r1603 = load i64, ptr %t1601
  %r1604 = load i64, ptr %t1602
  %r1605 = icmp eq i64 %r1603, %r1604
  %r1606 = zext i1 %r1605 to i64
  store i64 %r1606, ptr %t1607
  %r1608 = load i64, ptr %t1607
  %r1609 = icmp ne i64 %r1608, 0
  store i64 zeroinitializer, ptr %t1610
  br i1 %r1609, label %L1611, label %L1613
L1611:
  br label %L1592
L1614:
  store i64 0, ptr %t1610
  br label %L1613
L1613:
  %r1615 = load i64, ptr %t1599
  store i64 %r1615, ptr %t1616
  %r1617 = load i64, ptr %t1616
  %r1618 = call i64 @rt_err(i64 %r1617)
  store i64 %r1618, ptr %t1619
  store i64 1, ptr %t1620
  %r1621 = load i64, ptr %t1590
  %r1622 = load i64, ptr %t1620
  %r1623 = call i64 @rt_wadd(i64 %r1621, i64 %r1622, i64 7)
  store i64 %r1623, ptr %t1624
  %r1625 = load i64, ptr %t1624
  store i64 %r1625, ptr %t1590
  br label %L1591
L1592:
  ret i64 0
}
define i64 @rt_err_int(i64 %a58) {
entry:
  %t1626 = alloca i64
  %t1628 = alloca i64
  %t1629 = alloca i64
  %t1634 = alloca i64
  %t1641 = alloca i64
  %t1644 = alloca i64
  %t1646 = alloca i64
  %t1647 = alloca i64
  %t1652 = alloca i64
  %t1660 = alloca i64
  %t1661 = alloca i64
  %t1665 = alloca i64
  %t1668 = alloca i64
  %t1655 = alloca i64
  %t1669 = alloca i64
  %t1671 = alloca i64
  %t1672 = alloca i64
  %t1676 = alloca i64
  %t1680 = alloca i64
  %t1683 = alloca i64
  %t1637 = alloca i64
  %t1686 = alloca i64
  %t1687 = alloca i64
  %t1692 = alloca i64
  %t1700 = alloca i64
  %t1701 = alloca i64
  %t1705 = alloca i64
  %t1708 = alloca i64
  %t1695 = alloca i64
  %t1709 = alloca i64
  %t1711 = alloca i64
  %t1712 = alloca i64
  %t1716 = alloca i64
  %t1720 = alloca i64
  %t1723 = alloca i64
  store i64 %a58, ptr %t1626
  %r1627 = load i64, ptr %t1626
  store i64 %r1627, ptr %t1628
  store i64 0, ptr %t1629
  %r1630 = load i64, ptr %t1628
  %r1631 = load i64, ptr %t1629
  %r1632 = icmp slt i64 %r1630, %r1631
  %r1633 = zext i1 %r1632 to i64
  store i64 %r1633, ptr %t1634
  %r1635 = load i64, ptr %t1634
  %r1636 = icmp ne i64 %r1635, 0
  store i64 zeroinitializer, ptr %t1637
  br i1 %r1636, label %L1638, label %L1640
L1638:
  store i64 45, ptr %t1641
  %r1642 = load i64, ptr %t1641
  %r1643 = call i64 @rt_err(i64 %r1642)
  store i64 %r1643, ptr %t1644
  %r1645 = load i64, ptr %t1626
  store i64 %r1645, ptr %t1646
  store i64 -10, ptr %t1647
  %r1648 = load i64, ptr %t1646
  %r1649 = load i64, ptr %t1647
  %r1650 = icmp sle i64 %r1648, %r1649
  %r1651 = zext i1 %r1650 to i64
  store i64 %r1651, ptr %t1652
  %r1653 = load i64, ptr %t1652
  %r1654 = icmp ne i64 %r1653, 0
  store i64 zeroinitializer, ptr %t1655
  br i1 %r1654, label %L1656, label %L1658
L1656:
  %r1659 = load i64, ptr %t1626
  store i64 %r1659, ptr %t1660
  store i64 10, ptr %t1661
  %r1662 = load i64, ptr %t1660
  %r1663 = load i64, ptr %t1661
  %r1664 = call i64 @rt_wquotient(i64 %r1662, i64 %r1663, i64 7)
  store i64 %r1664, ptr %t1665
  %r1666 = load i64, ptr %t1665
  %r1667 = call i64 @rt_err_digits_neg(i64 %r1666)
  store i64 %r1667, ptr %t1668
  store i64 0, ptr %t1655
  br label %L1658
L1658:
  store i64 48, ptr %t1669
  %r1670 = load i64, ptr %t1626
  store i64 %r1670, ptr %t1671
  store i64 10, ptr %t1672
  %r1673 = load i64, ptr %t1671
  %r1674 = load i64, ptr %t1672
  %r1675 = call i64 @rt_wremainder(i64 %r1673, i64 %r1674, i64 7)
  store i64 %r1675, ptr %t1676
  %r1677 = load i64, ptr %t1669
  %r1678 = load i64, ptr %t1676
  %r1679 = call i64 @rt_wsub(i64 %r1677, i64 %r1678, i64 7)
  store i64 %r1679, ptr %t1680
  %r1681 = load i64, ptr %t1680
  %r1682 = call i64 @rt_err(i64 %r1681)
  store i64 %r1682, ptr %t1683
  ret i64 0
L1684:
  store i64 0, ptr %t1637
  br label %L1640
L1640:
  %r1685 = load i64, ptr %t1626
  store i64 %r1685, ptr %t1686
  store i64 10, ptr %t1687
  %r1688 = load i64, ptr %t1686
  %r1689 = load i64, ptr %t1687
  %r1690 = icmp sge i64 %r1688, %r1689
  %r1691 = zext i1 %r1690 to i64
  store i64 %r1691, ptr %t1692
  %r1693 = load i64, ptr %t1692
  %r1694 = icmp ne i64 %r1693, 0
  store i64 zeroinitializer, ptr %t1695
  br i1 %r1694, label %L1696, label %L1698
L1696:
  %r1699 = load i64, ptr %t1626
  store i64 %r1699, ptr %t1700
  store i64 10, ptr %t1701
  %r1702 = load i64, ptr %t1700
  %r1703 = load i64, ptr %t1701
  %r1704 = call i64 @rt_wquotient(i64 %r1702, i64 %r1703, i64 7)
  store i64 %r1704, ptr %t1705
  %r1706 = load i64, ptr %t1705
  %r1707 = call i64 @rt_err_int(i64 %r1706)
  store i64 %r1707, ptr %t1708
  store i64 0, ptr %t1695
  br label %L1698
L1698:
  store i64 48, ptr %t1709
  %r1710 = load i64, ptr %t1626
  store i64 %r1710, ptr %t1711
  store i64 10, ptr %t1712
  %r1713 = load i64, ptr %t1711
  %r1714 = load i64, ptr %t1712
  %r1715 = call i64 @rt_wremainder(i64 %r1713, i64 %r1714, i64 7)
  store i64 %r1715, ptr %t1716
  %r1717 = load i64, ptr %t1709
  %r1718 = load i64, ptr %t1716
  %r1719 = call i64 @rt_wadd(i64 %r1717, i64 %r1718, i64 7)
  store i64 %r1719, ptr %t1720
  %r1721 = load i64, ptr %t1720
  %r1722 = call i64 @rt_err(i64 %r1721)
  store i64 %r1722, ptr %t1723
  ret i64 0
}
define i64 @rt_err_digits_neg(i64 %a59) {
entry:
  %t1724 = alloca i64
  %t1726 = alloca i64
  %t1727 = alloca i64
  %t1732 = alloca i64
  %t1740 = alloca i64
  %t1741 = alloca i64
  %t1745 = alloca i64
  %t1748 = alloca i64
  %t1735 = alloca i64
  %t1749 = alloca i64
  %t1751 = alloca i64
  %t1752 = alloca i64
  %t1756 = alloca i64
  %t1760 = alloca i64
  %t1763 = alloca i64
  store i64 %a59, ptr %t1724
  %r1725 = load i64, ptr %t1724
  store i64 %r1725, ptr %t1726
  store i64 -10, ptr %t1727
  %r1728 = load i64, ptr %t1726
  %r1729 = load i64, ptr %t1727
  %r1730 = icmp sle i64 %r1728, %r1729
  %r1731 = zext i1 %r1730 to i64
  store i64 %r1731, ptr %t1732
  %r1733 = load i64, ptr %t1732
  %r1734 = icmp ne i64 %r1733, 0
  store i64 zeroinitializer, ptr %t1735
  br i1 %r1734, label %L1736, label %L1738
L1736:
  %r1739 = load i64, ptr %t1724
  store i64 %r1739, ptr %t1740
  store i64 10, ptr %t1741
  %r1742 = load i64, ptr %t1740
  %r1743 = load i64, ptr %t1741
  %r1744 = call i64 @rt_wquotient(i64 %r1742, i64 %r1743, i64 7)
  store i64 %r1744, ptr %t1745
  %r1746 = load i64, ptr %t1745
  %r1747 = call i64 @rt_err_digits_neg(i64 %r1746)
  store i64 %r1747, ptr %t1748
  store i64 0, ptr %t1735
  br label %L1738
L1738:
  store i64 48, ptr %t1749
  %r1750 = load i64, ptr %t1724
  store i64 %r1750, ptr %t1751
  store i64 10, ptr %t1752
  %r1753 = load i64, ptr %t1751
  %r1754 = load i64, ptr %t1752
  %r1755 = call i64 @rt_wremainder(i64 %r1753, i64 %r1754, i64 7)
  store i64 %r1755, ptr %t1756
  %r1757 = load i64, ptr %t1749
  %r1758 = load i64, ptr %t1756
  %r1759 = call i64 @rt_wsub(i64 %r1757, i64 %r1758, i64 7)
  store i64 %r1759, ptr %t1760
  %r1761 = load i64, ptr %t1760
  %r1762 = call i64 @rt_err(i64 %r1761)
  store i64 %r1762, ptr %t1763
  ret i64 0
}
define i64 @rt_die() {
entry:
  %t1764 = alloca i64
  %t1767 = alloca i64
  %t1768 = alloca i64
  %t1771 = alloca i64
  %t1772 = alloca i64
  store i64 10, ptr %t1764
  %r1765 = load i64, ptr %t1764
  %r1766 = call i64 @rt_err(i64 %r1765)
  store i64 %r1766, ptr %t1767
  store i64 101, ptr %t1768
  %r1769 = load i64, ptr %t1768
  %r1770 = call i64 @rt_quit(i64 %r1769)
  store i64 %r1770, ptr %t1771
  store i64 0, ptr %t1772
  %r1773 = load i64, ptr %t1772
  ret i64 %r1773
}
define i64 @rt_panic_train(i64 %a60) {
entry:
  %t1774 = alloca i64
  %t1776 = alloca i64
  %t1778 = alloca i64
  %t1781 = alloca i64
  %t1783 = alloca i64
  store i64 %a60, ptr %t1774
  %r1775 = call i64 @rt_m_prefix()
  store i64 %r1775, ptr %t1776
  %r1777 = load i64, ptr %t1774
  store i64 %r1777, ptr %t1778
  %r1779 = load i64, ptr %t1778
  %r1780 = call i64 @rt_err_cstr(i64 %r1779)
  store i64 %r1780, ptr %t1781
  %r1782 = call i64 @rt_die()
  store i64 %r1782, ptr %t1783
  %r1784 = load i64, ptr %t1783
  ret i64 %r1784
}
define i64 @rt_demand(i64 %a61,i64 %a62) {
entry:
  %t1785 = alloca i64
  %t1786 = alloca i64
  %t1788 = alloca i64
  %t1789 = alloca i64
  %t1794 = alloca i64
  %t1801 = alloca i64
  %t1797 = alloca i64
  %t1805 = alloca i64
  %t1808 = alloca i64
  store i64 %a61, ptr %t1785
  store i64 %a62, ptr %t1786
  %r1787 = load i64, ptr %t1785
  store i64 %r1787, ptr %t1788
  store i64 0, ptr %t1789
  %r1790 = load i64, ptr %t1788
  %r1791 = load i64, ptr %t1789
  %r1792 = icmp ne i64 %r1790, %r1791
  %r1793 = zext i1 %r1792 to i64
  store i64 %r1793, ptr %t1794
  %r1795 = load i64, ptr %t1794
  %r1796 = icmp ne i64 %r1795, 0
  store i64 zeroinitializer, ptr %t1797
  br i1 %r1796, label %L1798, label %L1800
L1798:
  store i64 0, ptr %t1801
  %r1802 = load i64, ptr %t1801
  ret i64 %r1802
L1803:
  store i64 0, ptr %t1797
  br label %L1800
L1800:
  %r1804 = load i64, ptr %t1786
  store i64 %r1804, ptr %t1805
  %r1806 = load i64, ptr %t1805
  %r1807 = call i64 @rt_panic_train(i64 %r1806)
  store i64 %r1807, ptr %t1808
  %r1809 = load i64, ptr %t1808
  ret i64 %r1809
}
define i64 @rt_sv_fail() {
entry:
  %t1811 = alloca i64
  %t1813 = alloca i64
  %t1815 = alloca i64
  %r1810 = call i64 @rt_m_prefix()
  store i64 %r1810, ptr %t1811
  %r1812 = call i64 @rt_m_alloc()
  store i64 %r1812, ptr %t1813
  %r1814 = call i64 @rt_die()
  store i64 %r1814, ptr %t1815
  %r1816 = load i64, ptr %t1815
  ret i64 %r1816
}
define i64 @rt_max_word() {
entry:
  %t1817 = alloca i64
  store i64 9223372036854775807, ptr %t1817
  %r1818 = load i64, ptr %t1817
  ret i64 %r1818
}
define i64 @rt_grown_cap(i64 %a63,i64 %a64,i64 %a65) {
entry:
  %t1819 = alloca i64
  %t1820 = alloca i64
  %t1821 = alloca i64
  %t1823 = alloca i64
  %t1825 = alloca i64
  %t1827 = alloca i64
  %t1829 = alloca i64
  %t1834 = alloca i64
  %t1842 = alloca i64
  %t1837 = alloca i64
  %t1848 = alloca i64
  %t1850 = alloca i64
  %t1855 = alloca i64
  %t1859 = alloca i64
  %t1861 = alloca i64
  %t1862 = alloca i64
  %t1866 = alloca i64
  %t1871 = alloca i64
  %t1879 = alloca i64
  %t1874 = alloca i64
  %t1880 = alloca i64
  %t1884 = alloca i64
  %t1887 = alloca i64
  store i64 %a63, ptr %t1819
  store i64 %a64, ptr %t1820
  store i64 %a65, ptr %t1821
  %r1822 = load i64, ptr %t1819
  store i64 %r1822, ptr %t1823
  %r1824 = load i64, ptr %t1823
  store i64 %r1824, ptr %t1825
  %r1826 = load i64, ptr %t1825
  store i64 %r1826, ptr %t1827
  %r1828 = load i64, ptr %t1821
  store i64 %r1828, ptr %t1829
  %r1830 = load i64, ptr %t1827
  %r1831 = load i64, ptr %t1829
  %r1832 = icmp slt i64 %r1830, %r1831
  %r1833 = zext i1 %r1832 to i64
  store i64 %r1833, ptr %t1834
  %r1835 = load i64, ptr %t1834
  %r1836 = icmp ne i64 %r1835, 0
  store i64 zeroinitializer, ptr %t1837
  br i1 %r1836, label %L1838, label %L1840
L1838:
  %r1841 = load i64, ptr %t1821
  store i64 %r1841, ptr %t1842
  %r1843 = load i64, ptr %t1842
  store i64 %r1843, ptr %t1825
  store i64 0, ptr %t1837
  br label %L1840
L1840:
  br label %L1844
L1844:
  %r1847 = load i64, ptr %t1825
  store i64 %r1847, ptr %t1848
  %r1849 = load i64, ptr %t1820
  store i64 %r1849, ptr %t1850
  %r1851 = load i64, ptr %t1848
  %r1852 = load i64, ptr %t1850
  %r1853 = icmp slt i64 %r1851, %r1852
  %r1854 = zext i1 %r1853 to i64
  store i64 %r1854, ptr %t1855
  %r1856 = load i64, ptr %t1855
  %r1857 = icmp ne i64 %r1856, 0
  br i1 %r1857, label %L1845, label %L1846
L1845:
  %r1858 = load i64, ptr %t1825
  store i64 %r1858, ptr %t1859
  %r1860 = call i64 @rt_max_word()
  store i64 %r1860, ptr %t1861
  store i64 2, ptr %t1862
  %r1863 = load i64, ptr %t1861
  %r1864 = load i64, ptr %t1862
  %r1865 = call i64 @rt_wquotient(i64 %r1863, i64 %r1864, i64 7)
  store i64 %r1865, ptr %t1866
  %r1867 = load i64, ptr %t1859
  %r1868 = load i64, ptr %t1866
  %r1869 = icmp sgt i64 %r1867, %r1868
  %r1870 = zext i1 %r1869 to i64
  store i64 %r1870, ptr %t1871
  %r1872 = load i64, ptr %t1871
  %r1873 = icmp ne i64 %r1872, 0
  store i64 zeroinitializer, ptr %t1874
  br i1 %r1873, label %L1875, label %L1877
L1875:
  %r1878 = call i64 @rt_sv_fail()
  store i64 %r1878, ptr %t1879
  store i64 0, ptr %t1874
  br label %L1877
L1877:
  store i64 2, ptr %t1880
  %r1881 = load i64, ptr %t1825
  %r1882 = load i64, ptr %t1880
  %r1883 = call i64 @rt_wmul(i64 %r1881, i64 %r1882, i64 7)
  store i64 %r1883, ptr %t1884
  %r1885 = load i64, ptr %t1884
  store i64 %r1885, ptr %t1825
  br label %L1844
L1846:
  %r1886 = load i64, ptr %t1825
  store i64 %r1886, ptr %t1887
  %r1888 = load i64, ptr %t1887
  ret i64 %r1888
}
define i64 @rt_resize(i64 %a66,i64 %a67) {
entry:
  %t1889 = alloca i64
  %t1890 = alloca i64
  %t1892 = alloca i64
  %t1895 = alloca i64
  %t1900 = alloca i64
  %t1902 = alloca i64
  %t1904 = alloca i64
  %t1905 = alloca i64
  %t1910 = alloca i64
  %t1918 = alloca i64
  %t1913 = alloca i64
  %t1920 = alloca i64
  store i64 %a66, ptr %t1889
  store i64 %a67, ptr %t1890
  %r1891 = load i64, ptr %t1889
  store i64 %r1891, ptr %t1892
  %r1893 = load i64, ptr %t1892
  %r1894 = load i64, ptr %t1890
  store i64 %r1894, ptr %t1895
  %r1896 = load i64, ptr %t1895
  %r1897 = load i64, ptr %t1892
  %r1898 = load i64, ptr %t1895
  %r1899 = call i64 @realloc(i64 %r1897, i64 %r1898)
  store i64 %r1899, ptr %t1900
  %r1901 = load i64, ptr %t1900
  store i64 %r1901, ptr %t1902
  %r1903 = load i64, ptr %t1902
  store i64 %r1903, ptr %t1904
  store i64 0, ptr %t1905
  %r1906 = load i64, ptr %t1904
  %r1907 = load i64, ptr %t1905
  %r1908 = icmp eq i64 %r1906, %r1907
  %r1909 = zext i1 %r1908 to i64
  store i64 %r1909, ptr %t1910
  %r1911 = load i64, ptr %t1910
  %r1912 = icmp ne i64 %r1911, 0
  store i64 zeroinitializer, ptr %t1913
  br i1 %r1912, label %L1914, label %L1916
L1914:
  %r1917 = call i64 @rt_sv_fail()
  store i64 %r1917, ptr %t1918
  store i64 0, ptr %t1913
  br label %L1916
L1916:
  %r1919 = load i64, ptr %t1902
  store i64 %r1919, ptr %t1920
  %r1921 = load i64, ptr %t1920
  ret i64 %r1921
}
define i64 @rt_s_slot(i64 %a68) {
entry:
  %t1922 = alloca i64
  %t1923 = alloca i64
  %t1926 = alloca i64
  %t1928 = alloca i64
  %t1929 = alloca i64
  %t1933 = alloca i64
  %t1937 = alloca i64
  store i64 %a68, ptr %t1922
  store i64 0, ptr %t1923
  %r1924 = load i64, ptr %t1923
  %r1925 = call i64 @rt_st(i64 %r1924)
  store i64 %r1925, ptr %t1926
  %r1927 = load i64, ptr %t1922
  store i64 %r1927, ptr %t1928
  store i64 24, ptr %t1929
  %r1930 = load i64, ptr %t1928
  %r1931 = load i64, ptr %t1929
  %r1932 = call i64 @rt_wmul(i64 %r1930, i64 %r1931, i64 7)
  store i64 %r1932, ptr %t1933
  %r1934 = load i64, ptr %t1926
  %r1935 = load i64, ptr %t1933
  %r1936 = call i64 @rt_wadd(i64 %r1934, i64 %r1935, i64 7)
  store i64 %r1936, ptr %t1937
  %r1938 = load i64, ptr %t1937
  ret i64 %r1938
}
define i64 @rt_sv_handle() {
entry:
  %t1939 = alloca i64
  %t1941 = alloca i64
  %t1944 = alloca i64
  %t1945 = alloca i64
  %t1949 = alloca i64
  %t1952 = alloca i64
  %t1953 = alloca i64
  %t1956 = alloca i64
  %t1957 = alloca i64
  %t1961 = alloca i64
  %t1963 = alloca i64
  %t1965 = alloca i64
  %t1966 = alloca i64
  %t1971 = alloca i64
  %t1979 = alloca i64
  %t1982 = alloca i64
  %t1984 = alloca i64
  %t1985 = alloca i64
  %t1988 = alloca i64
  %t1991 = alloca i64
  %t1992 = alloca i64
  %t1996 = alloca i64
  %t1999 = alloca i64
  %t2001 = alloca i64
  %t2003 = alloca i64
  %t2006 = alloca i64
  %t2008 = alloca i64
  %t2009 = alloca i64
  %t2013 = alloca i64
  %t2015 = alloca i64
  %t2018 = alloca i64
  %t2020 = alloca i64
  %t2021 = alloca i64
  %t2025 = alloca i64
  %t2027 = alloca i64
  %t2030 = alloca i64
  %t2032 = alloca i64
  %t1974 = alloca i64
  %t2035 = alloca i64
  %t2038 = alloca i64
  %t2039 = alloca i64
  %t2042 = alloca i64
  %t2047 = alloca i64
  %t2054 = alloca i64
  %t2057 = alloca i64
  %t2058 = alloca i64
  %t2062 = alloca i64
  %t2064 = alloca i64
  %t2065 = alloca i64
  %t2068 = alloca i64
  %t2069 = alloca i64
  %t2074 = alloca i64
  %t2081 = alloca i64
  %t2077 = alloca i64
  %t2084 = alloca i64
  %t2086 = alloca i64
  %t2087 = alloca i64
  %t2091 = alloca i64
  %t2096 = alloca i64
  %t2104 = alloca i64
  %t2099 = alloca i64
  %t2105 = alloca i64
  %t2107 = alloca i64
  %t2110 = alloca i64
  %t2113 = alloca i64
  %t2114 = alloca i64
  %t2118 = alloca i64
  %t2121 = alloca i64
  %t2124 = alloca i64
  %t2125 = alloca i64
  %t2128 = alloca i64
  %t2131 = alloca i64
  %t2050 = alloca i64
  %t2132 = alloca i64
  %t2135 = alloca i64
  %t2137 = alloca i64
  %t2139 = alloca i64
  %t2142 = alloca i64
  %t2144 = alloca i64
  %t2146 = alloca i64
  %t2148 = alloca i64
  %t2151 = alloca i64
  %t2153 = alloca i64
  %t2154 = alloca i64
  %t2158 = alloca i64
  %t2160 = alloca i64
  %t2163 = alloca i64
  %t2165 = alloca i64
  %t2166 = alloca i64
  %t2170 = alloca i64
  %t2172 = alloca i64
  %t2175 = alloca i64
  %t2176 = alloca i64
  %t2179 = alloca i64
  %t2180 = alloca i64
  %t2184 = alloca i64
  %t2187 = alloca i64
  %t2189 = alloca i64
  store i64 4, ptr %t1939
  %r1940 = load i64, ptr %t1939
  store i64 4, ptr %t1941
  %r1942 = load i64, ptr %t1941
  %r1943 = call i64 @rt_st(i64 %r1942)
  store i64 %r1943, ptr %t1944
  store i64 1, ptr %t1945
  %r1946 = load i64, ptr %t1944
  %r1947 = load i64, ptr %t1945
  %r1948 = call i64 @rt_wadd(i64 %r1946, i64 %r1947, i64 7)
  store i64 %r1948, ptr %t1949
  %r1950 = load i64, ptr %t1949
  %r1951 = call i64 @rt_set_st(i64 %r1940,i64 %r1950)
  store i64 %r1951, ptr %t1952
  store i64 3, ptr %t1953
  %r1954 = load i64, ptr %t1953
  %r1955 = call i64 @rt_st(i64 %r1954)
  store i64 %r1955, ptr %t1956
  store i64 1, ptr %t1957
  %r1958 = load i64, ptr %t1956
  %r1959 = load i64, ptr %t1957
  %r1960 = call i64 @rt_wsub(i64 %r1958, i64 %r1959, i64 7)
  store i64 %r1960, ptr %t1961
  %r1962 = load i64, ptr %t1961
  store i64 %r1962, ptr %t1963
  %r1964 = load i64, ptr %t1963
  store i64 %r1964, ptr %t1965
  store i64 0, ptr %t1966
  %r1967 = load i64, ptr %t1965
  %r1968 = load i64, ptr %t1966
  %r1969 = icmp sge i64 %r1967, %r1968
  %r1970 = zext i1 %r1969 to i64
  store i64 %r1970, ptr %t1971
  %r1972 = load i64, ptr %t1971
  %r1973 = icmp ne i64 %r1972, 0
  store i64 zeroinitializer, ptr %t1974
  br i1 %r1973, label %L1975, label %L1977
L1975:
  %r1978 = load i64, ptr %t1963
  store i64 %r1978, ptr %t1979
  %r1980 = load i64, ptr %t1979
  %r1981 = call i64 @rt_s_slot(i64 %r1980)
  store i64 %r1981, ptr %t1982
  %r1983 = load i64, ptr %t1982
  store i64 %r1983, ptr %t1984
  store i64 3, ptr %t1985
  %r1986 = load i64, ptr %t1985
  %r1987 = load i64, ptr %t1984
  store i64 %r1987, ptr %t1988
  %r1989 = load i64, ptr %t1988
  %r1990 = call i64 @rt_peek(i64 %r1989)
  store i64 %r1990, ptr %t1991
  store i64 1, ptr %t1992
  %r1993 = load i64, ptr %t1991
  %r1994 = load i64, ptr %t1992
  %r1995 = call i64 @rt_wadd(i64 %r1993, i64 %r1994, i64 7)
  store i64 %r1995, ptr %t1996
  %r1997 = load i64, ptr %t1996
  %r1998 = call i64 @rt_set_st(i64 %r1986,i64 %r1997)
  store i64 %r1998, ptr %t1999
  %r2000 = load i64, ptr %t1984
  store i64 %r2000, ptr %t2001
  %r2002 = load i64, ptr %t2001
  store i64 0, ptr %t2003
  %r2004 = load i64, ptr %t2003
  %r2005 = call i64 @rt_poke(i64 %r2002,i64 %r2004)
  store i64 %r2005, ptr %t2006
  %r2007 = load i64, ptr %t1984
  store i64 %r2007, ptr %t2008
  store i64 8, ptr %t2009
  %r2010 = load i64, ptr %t2008
  %r2011 = load i64, ptr %t2009
  %r2012 = call i64 @rt_wadd(i64 %r2010, i64 %r2011, i64 7)
  store i64 %r2012, ptr %t2013
  %r2014 = load i64, ptr %t2013
  store i64 0, ptr %t2015
  %r2016 = load i64, ptr %t2015
  %r2017 = call i64 @rt_poke(i64 %r2014,i64 %r2016)
  store i64 %r2017, ptr %t2018
  %r2019 = load i64, ptr %t1984
  store i64 %r2019, ptr %t2020
  store i64 16, ptr %t2021
  %r2022 = load i64, ptr %t2020
  %r2023 = load i64, ptr %t2021
  %r2024 = call i64 @rt_wadd(i64 %r2022, i64 %r2023, i64 7)
  store i64 %r2024, ptr %t2025
  %r2026 = load i64, ptr %t2025
  store i64 0, ptr %t2027
  %r2028 = load i64, ptr %t2027
  %r2029 = call i64 @rt_poke(i64 %r2026,i64 %r2028)
  store i64 %r2029, ptr %t2030
  %r2031 = load i64, ptr %t1963
  store i64 %r2031, ptr %t2032
  %r2033 = load i64, ptr %t2032
  ret i64 %r2033
L2034:
  store i64 0, ptr %t1974
  br label %L1977
L1977:
  store i64 1, ptr %t2035
  %r2036 = load i64, ptr %t2035
  %r2037 = call i64 @rt_st(i64 %r2036)
  store i64 %r2037, ptr %t2038
  store i64 2, ptr %t2039
  %r2040 = load i64, ptr %t2039
  %r2041 = call i64 @rt_st(i64 %r2040)
  store i64 %r2041, ptr %t2042
  %r2043 = load i64, ptr %t2038
  %r2044 = load i64, ptr %t2042
  %r2045 = icmp eq i64 %r2043, %r2044
  %r2046 = zext i1 %r2045 to i64
  store i64 %r2046, ptr %t2047
  %r2048 = load i64, ptr %t2047
  %r2049 = icmp ne i64 %r2048, 0
  store i64 zeroinitializer, ptr %t2050
  br i1 %r2049, label %L2051, label %L2053
L2051:
  store i64 2, ptr %t2054
  %r2055 = load i64, ptr %t2054
  %r2056 = call i64 @rt_st(i64 %r2055)
  store i64 %r2056, ptr %t2057
  store i64 2, ptr %t2058
  %r2059 = load i64, ptr %t2057
  %r2060 = load i64, ptr %t2058
  %r2061 = call i64 @rt_wmul(i64 %r2059, i64 %r2060, i64 7)
  store i64 %r2061, ptr %t2062
  %r2063 = load i64, ptr %t2062
  store i64 %r2063, ptr %t2064
  store i64 2, ptr %t2065
  %r2066 = load i64, ptr %t2065
  %r2067 = call i64 @rt_st(i64 %r2066)
  store i64 %r2067, ptr %t2068
  store i64 16, ptr %t2069
  %r2070 = load i64, ptr %t2068
  %r2071 = load i64, ptr %t2069
  %r2072 = icmp slt i64 %r2070, %r2071
  %r2073 = zext i1 %r2072 to i64
  store i64 %r2073, ptr %t2074
  %r2075 = load i64, ptr %t2074
  %r2076 = icmp ne i64 %r2075, 0
  store i64 zeroinitializer, ptr %t2077
  br i1 %r2076, label %L2078, label %L2080
L2078:
  store i64 16, ptr %t2081
  %r2082 = load i64, ptr %t2081
  store i64 %r2082, ptr %t2064
  store i64 0, ptr %t2077
  br label %L2080
L2080:
  %r2083 = load i64, ptr %t2064
  store i64 %r2083, ptr %t2084
  %r2085 = call i64 @rt_max_word()
  store i64 %r2085, ptr %t2086
  store i64 24, ptr %t2087
  %r2088 = load i64, ptr %t2086
  %r2089 = load i64, ptr %t2087
  %r2090 = call i64 @rt_wquotient(i64 %r2088, i64 %r2089, i64 7)
  store i64 %r2090, ptr %t2091
  %r2092 = load i64, ptr %t2084
  %r2093 = load i64, ptr %t2091
  %r2094 = icmp sgt i64 %r2092, %r2093
  %r2095 = zext i1 %r2094 to i64
  store i64 %r2095, ptr %t2096
  %r2097 = load i64, ptr %t2096
  %r2098 = icmp ne i64 %r2097, 0
  store i64 zeroinitializer, ptr %t2099
  br i1 %r2098, label %L2100, label %L2102
L2100:
  %r2103 = call i64 @rt_sv_fail()
  store i64 %r2103, ptr %t2104
  store i64 0, ptr %t2099
  br label %L2102
L2102:
  store i64 0, ptr %t2105
  %r2106 = load i64, ptr %t2105
  store i64 0, ptr %t2107
  %r2108 = load i64, ptr %t2107
  %r2109 = call i64 @rt_st(i64 %r2108)
  store i64 %r2109, ptr %t2110
  %r2111 = load i64, ptr %t2110
  %r2112 = load i64, ptr %t2064
  store i64 %r2112, ptr %t2113
  store i64 24, ptr %t2114
  %r2115 = load i64, ptr %t2113
  %r2116 = load i64, ptr %t2114
  %r2117 = call i64 @rt_wmul(i64 %r2115, i64 %r2116, i64 7)
  store i64 %r2117, ptr %t2118
  %r2119 = load i64, ptr %t2118
  %r2120 = call i64 @rt_resize(i64 %r2111,i64 %r2119)
  store i64 %r2120, ptr %t2121
  %r2122 = load i64, ptr %t2121
  %r2123 = call i64 @rt_set_st(i64 %r2106,i64 %r2122)
  store i64 %r2123, ptr %t2124
  store i64 2, ptr %t2125
  %r2126 = load i64, ptr %t2125
  %r2127 = load i64, ptr %t2064
  store i64 %r2127, ptr %t2128
  %r2129 = load i64, ptr %t2128
  %r2130 = call i64 @rt_set_st(i64 %r2126,i64 %r2129)
  store i64 %r2130, ptr %t2131
  store i64 0, ptr %t2050
  br label %L2053
L2053:
  store i64 1, ptr %t2132
  %r2133 = load i64, ptr %t2132
  %r2134 = call i64 @rt_st(i64 %r2133)
  store i64 %r2134, ptr %t2135
  %r2136 = load i64, ptr %t2135
  store i64 %r2136, ptr %t2137
  %r2138 = load i64, ptr %t2137
  store i64 %r2138, ptr %t2139
  %r2140 = load i64, ptr %t2139
  %r2141 = call i64 @rt_s_slot(i64 %r2140)
  store i64 %r2141, ptr %t2142
  %r2143 = load i64, ptr %t2142
  store i64 %r2143, ptr %t2144
  %r2145 = load i64, ptr %t2144
  store i64 %r2145, ptr %t2146
  %r2147 = load i64, ptr %t2146
  store i64 0, ptr %t2148
  %r2149 = load i64, ptr %t2148
  %r2150 = call i64 @rt_poke(i64 %r2147,i64 %r2149)
  store i64 %r2150, ptr %t2151
  %r2152 = load i64, ptr %t2144
  store i64 %r2152, ptr %t2153
  store i64 8, ptr %t2154
  %r2155 = load i64, ptr %t2153
  %r2156 = load i64, ptr %t2154
  %r2157 = call i64 @rt_wadd(i64 %r2155, i64 %r2156, i64 7)
  store i64 %r2157, ptr %t2158
  %r2159 = load i64, ptr %t2158
  store i64 0, ptr %t2160
  %r2161 = load i64, ptr %t2160
  %r2162 = call i64 @rt_poke(i64 %r2159,i64 %r2161)
  store i64 %r2162, ptr %t2163
  %r2164 = load i64, ptr %t2144
  store i64 %r2164, ptr %t2165
  store i64 16, ptr %t2166
  %r2167 = load i64, ptr %t2165
  %r2168 = load i64, ptr %t2166
  %r2169 = call i64 @rt_wadd(i64 %r2167, i64 %r2168, i64 7)
  store i64 %r2169, ptr %t2170
  %r2171 = load i64, ptr %t2170
  store i64 0, ptr %t2172
  %r2173 = load i64, ptr %t2172
  %r2174 = call i64 @rt_poke(i64 %r2171,i64 %r2173)
  store i64 %r2174, ptr %t2175
  store i64 1, ptr %t2176
  %r2177 = load i64, ptr %t2176
  %r2178 = load i64, ptr %t2137
  store i64 %r2178, ptr %t2179
  store i64 1, ptr %t2180
  %r2181 = load i64, ptr %t2179
  %r2182 = load i64, ptr %t2180
  %r2183 = call i64 @rt_wadd(i64 %r2181, i64 %r2182, i64 7)
  store i64 %r2183, ptr %t2184
  %r2185 = load i64, ptr %t2184
  %r2186 = call i64 @rt_set_st(i64 %r2177,i64 %r2185)
  store i64 %r2186, ptr %t2187
  %r2188 = load i64, ptr %t2137
  store i64 %r2188, ptr %t2189
  %r2190 = load i64, ptr %t2189
  ret i64 %r2190
}
define i64 @rt_sv_obj(i64 %a69) {
entry:
  %t2191 = alloca i64
  %t2193 = alloca i64
  %t2194 = alloca i64
  %t2199 = alloca i64
  %t2201 = alloca i64
  %t2207 = alloca i64
  %t2208 = alloca i64
  %t2211 = alloca i64
  %t2216 = alloca i64
  %t2225 = alloca i64
  %t2227 = alloca i64
  %t2229 = alloca i64
  %t2220 = alloca i64
  %t2231 = alloca i64
  %t2234 = alloca i64
  %t2236 = alloca i64
  %t2238 = alloca i64
  %t2239 = alloca i64
  %t2243 = alloca i64
  %t2246 = alloca i64
  %t2247 = alloca i64
  %t2252 = alloca i64
  %t2260 = alloca i64
  %t2262 = alloca i64
  %t2264 = alloca i64
  %t2255 = alloca i64
  %t2266 = alloca i64
  store i64 %a69, ptr %t2191
  %r2192 = load i64, ptr %t2191
  store i64 %r2192, ptr %t2193
  store i64 0, ptr %t2194
  %r2195 = load i64, ptr %t2193
  %r2196 = load i64, ptr %t2194
  %r2197 = icmp slt i64 %r2195, %r2196
  %r2198 = zext i1 %r2197 to i64
  store i64 %r2198, ptr %t2199
  %r2200 = load i64, ptr %t2199
  store i64 %r2200, ptr %t2201
  %r2202 = load i64, ptr %t2201
  %r2203 = icmp ne i64 %r2202, 0
  br i1 %r2203, label %L2205, label %L2204
L2204:
  %r2206 = load i64, ptr %t2191
  store i64 %r2206, ptr %t2207
  store i64 1, ptr %t2208
  %r2209 = load i64, ptr %t2208
  %r2210 = call i64 @rt_st(i64 %r2209)
  store i64 %r2210, ptr %t2211
  %r2212 = load i64, ptr %t2207
  %r2213 = load i64, ptr %t2211
  %r2214 = icmp sge i64 %r2212, %r2213
  %r2215 = zext i1 %r2214 to i64
  store i64 %r2215, ptr %t2216
  %r2217 = load i64, ptr %t2216
  store i64 %r2217, ptr %t2201
  br label %L2205
L2205:
  %r2218 = load i64, ptr %t2201
  %r2219 = icmp ne i64 %r2218, 0
  store i64 zeroinitializer, ptr %t2220
  br i1 %r2219, label %L2221, label %L2223
L2221:
  %r2224 = call i64 @rt_m_prefix()
  store i64 %r2224, ptr %t2225
  %r2226 = call i64 @rt_m_str_range()
  store i64 %r2226, ptr %t2227
  %r2228 = call i64 @rt_die()
  store i64 %r2228, ptr %t2229
  store i64 0, ptr %t2220
  br label %L2223
L2223:
  %r2230 = load i64, ptr %t2191
  store i64 %r2230, ptr %t2231
  %r2232 = load i64, ptr %t2231
  %r2233 = call i64 @rt_s_slot(i64 %r2232)
  store i64 %r2233, ptr %t2234
  %r2235 = load i64, ptr %t2234
  store i64 %r2235, ptr %t2236
  %r2237 = load i64, ptr %t2236
  store i64 %r2237, ptr %t2238
  store i64 8, ptr %t2239
  %r2240 = load i64, ptr %t2238
  %r2241 = load i64, ptr %t2239
  %r2242 = call i64 @rt_wadd(i64 %r2240, i64 %r2241, i64 7)
  store i64 %r2242, ptr %t2243
  %r2244 = load i64, ptr %t2243
  %r2245 = call i64 @rt_peek(i64 %r2244)
  store i64 %r2245, ptr %t2246
  store i64 -1, ptr %t2247
  %r2248 = load i64, ptr %t2246
  %r2249 = load i64, ptr %t2247
  %r2250 = icmp eq i64 %r2248, %r2249
  %r2251 = zext i1 %r2250 to i64
  store i64 %r2251, ptr %t2252
  %r2253 = load i64, ptr %t2252
  %r2254 = icmp ne i64 %r2253, 0
  store i64 zeroinitializer, ptr %t2255
  br i1 %r2254, label %L2256, label %L2258
L2256:
  %r2259 = call i64 @rt_m_prefix()
  store i64 %r2259, ptr %t2260
  %r2261 = call i64 @rt_m_str_freed()
  store i64 %r2261, ptr %t2262
  %r2263 = call i64 @rt_die()
  store i64 %r2263, ptr %t2264
  store i64 0, ptr %t2255
  br label %L2258
L2258:
  %r2265 = load i64, ptr %t2236
  store i64 %r2265, ptr %t2266
  %r2267 = load i64, ptr %t2266
  ret i64 %r2267
}
define i64 @rt_s_reserve(i64 %a70,i64 %a71) {
entry:
  %t2268 = alloca i64
  %t2269 = alloca i64
  %t2271 = alloca i64
  %t2273 = alloca i64
  %t2274 = alloca i64
  %t2278 = alloca i64
  %t2281 = alloca i64
  %t2286 = alloca i64
  %t2294 = alloca i64
  %t2295 = alloca i64
  %t2299 = alloca i64
  %t2302 = alloca i64
  %t2305 = alloca i64
  %t2307 = alloca i64
  %t2310 = alloca i64
  %t2312 = alloca i64
  %t2314 = alloca i64
  %t2315 = alloca i64
  %t2319 = alloca i64
  %t2322 = alloca i64
  %t2323 = alloca i64
  %t2327 = alloca i64
  %t2330 = alloca i64
  %t2333 = alloca i64
  %t2336 = alloca i64
  %t2339 = alloca i64
  %t2341 = alloca i64
  %t2342 = alloca i64
  %t2346 = alloca i64
  %t2349 = alloca i64
  %t2352 = alloca i64
  %t2289 = alloca i64
  store i64 %a70, ptr %t2268
  store i64 %a71, ptr %t2269
  %r2270 = load i64, ptr %t2269
  store i64 %r2270, ptr %t2271
  %r2272 = load i64, ptr %t2268
  store i64 %r2272, ptr %t2273
  store i64 8, ptr %t2274
  %r2275 = load i64, ptr %t2273
  %r2276 = load i64, ptr %t2274
  %r2277 = call i64 @rt_wadd(i64 %r2275, i64 %r2276, i64 7)
  store i64 %r2277, ptr %t2278
  %r2279 = load i64, ptr %t2278
  %r2280 = call i64 @rt_peek(i64 %r2279)
  store i64 %r2280, ptr %t2281
  %r2282 = load i64, ptr %t2271
  %r2283 = load i64, ptr %t2281
  %r2284 = icmp sgt i64 %r2282, %r2283
  %r2285 = zext i1 %r2284 to i64
  store i64 %r2285, ptr %t2286
  %r2287 = load i64, ptr %t2286
  %r2288 = icmp ne i64 %r2287, 0
  store i64 zeroinitializer, ptr %t2289
  br i1 %r2288, label %L2290, label %L2292
L2290:
  %r2293 = load i64, ptr %t2268
  store i64 %r2293, ptr %t2294
  store i64 8, ptr %t2295
  %r2296 = load i64, ptr %t2294
  %r2297 = load i64, ptr %t2295
  %r2298 = call i64 @rt_wadd(i64 %r2296, i64 %r2297, i64 7)
  store i64 %r2298, ptr %t2299
  %r2300 = load i64, ptr %t2299
  %r2301 = call i64 @rt_peek(i64 %r2300)
  store i64 %r2301, ptr %t2302
  %r2303 = load i64, ptr %t2302
  %r2304 = load i64, ptr %t2269
  store i64 %r2304, ptr %t2305
  %r2306 = load i64, ptr %t2305
  store i64 16, ptr %t2307
  %r2308 = load i64, ptr %t2307
  %r2309 = call i64 @rt_grown_cap(i64 %r2303,i64 %r2306,i64 %r2308)
  store i64 %r2309, ptr %t2310
  %r2311 = load i64, ptr %t2310
  store i64 %r2311, ptr %t2312
  %r2313 = load i64, ptr %t2268
  store i64 %r2313, ptr %t2314
  store i64 16, ptr %t2315
  %r2316 = load i64, ptr %t2314
  %r2317 = load i64, ptr %t2315
  %r2318 = call i64 @rt_wadd(i64 %r2316, i64 %r2317, i64 7)
  store i64 %r2318, ptr %t2319
  %r2320 = load i64, ptr %t2319
  %r2321 = load i64, ptr %t2268
  store i64 %r2321, ptr %t2322
  store i64 16, ptr %t2323
  %r2324 = load i64, ptr %t2322
  %r2325 = load i64, ptr %t2323
  %r2326 = call i64 @rt_wadd(i64 %r2324, i64 %r2325, i64 7)
  store i64 %r2326, ptr %t2327
  %r2328 = load i64, ptr %t2327
  %r2329 = call i64 @rt_peek(i64 %r2328)
  store i64 %r2329, ptr %t2330
  %r2331 = load i64, ptr %t2330
  %r2332 = load i64, ptr %t2312
  store i64 %r2332, ptr %t2333
  %r2334 = load i64, ptr %t2333
  %r2335 = call i64 @rt_resize(i64 %r2331,i64 %r2334)
  store i64 %r2335, ptr %t2336
  %r2337 = load i64, ptr %t2336
  %r2338 = call i64 @rt_poke(i64 %r2320,i64 %r2337)
  store i64 %r2338, ptr %t2339
  %r2340 = load i64, ptr %t2268
  store i64 %r2340, ptr %t2341
  store i64 8, ptr %t2342
  %r2343 = load i64, ptr %t2341
  %r2344 = load i64, ptr %t2342
  %r2345 = call i64 @rt_wadd(i64 %r2343, i64 %r2344, i64 7)
  store i64 %r2345, ptr %t2346
  %r2347 = load i64, ptr %t2346
  %r2348 = load i64, ptr %t2312
  store i64 %r2348, ptr %t2349
  %r2350 = load i64, ptr %t2349
  %r2351 = call i64 @rt_poke(i64 %r2347,i64 %r2350)
  store i64 %r2351, ptr %t2352
  store i64 0, ptr %t2289
  br label %L2292
L2292:
  %r2353 = load i64, ptr %t2289
  ret i64 %r2353
}
define i64 @rt_str_free(i64 %a72) {
entry:
  %t2354 = alloca i64
  %t2356 = alloca i64
  %t2357 = alloca i64
  %t2362 = alloca i64
  %t2369 = alloca i64
  %t2365 = alloca i64
  %t2373 = alloca i64
  %t2376 = alloca i64
  %t2378 = alloca i64
  %t2380 = alloca i64
  %t2381 = alloca i64
  %t2385 = alloca i64
  %t2388 = alloca i64
  %t2392 = alloca i64
  %t2393 = alloca i64
  %t2397 = alloca i64
  %t2399 = alloca i64
  %t2402 = alloca i64
  %t2404 = alloca i64
  %t2405 = alloca i64
  %t2409 = alloca i64
  %t2411 = alloca i64
  %t2414 = alloca i64
  %t2416 = alloca i64
  %t2418 = alloca i64
  %t2421 = alloca i64
  %t2422 = alloca i64
  %t2426 = alloca i64
  %t2429 = alloca i64
  %t2430 = alloca i64
  %t2433 = alloca i64
  %t2434 = alloca i64
  %t2438 = alloca i64
  %t2441 = alloca i64
  %t2442 = alloca i64
  %t2444 = alloca i64
  %t2447 = alloca i64
  %t2448 = alloca i64
  %t2452 = alloca i64
  %t2455 = alloca i64
  %t2456 = alloca i64
  store i64 %a72, ptr %t2354
  %r2355 = load i64, ptr %t2354
  store i64 %r2355, ptr %t2356
  store i64 -1, ptr %t2357
  %r2358 = load i64, ptr %t2356
  %r2359 = load i64, ptr %t2357
  %r2360 = icmp eq i64 %r2358, %r2359
  %r2361 = zext i1 %r2360 to i64
  store i64 %r2361, ptr %t2362
  %r2363 = load i64, ptr %t2362
  %r2364 = icmp ne i64 %r2363, 0
  store i64 zeroinitializer, ptr %t2365
  br i1 %r2364, label %L2366, label %L2368
L2366:
  store i64 0, ptr %t2369
  %r2370 = load i64, ptr %t2369
  ret i64 %r2370
L2371:
  store i64 0, ptr %t2365
  br label %L2368
L2368:
  %r2372 = load i64, ptr %t2354
  store i64 %r2372, ptr %t2373
  %r2374 = load i64, ptr %t2373
  %r2375 = call i64 @rt_sv_obj(i64 %r2374)
  store i64 %r2375, ptr %t2376
  %r2377 = load i64, ptr %t2376
  store i64 %r2377, ptr %t2378
  %r2379 = load i64, ptr %t2378
  store i64 %r2379, ptr %t2380
  store i64 16, ptr %t2381
  %r2382 = load i64, ptr %t2380
  %r2383 = load i64, ptr %t2381
  %r2384 = call i64 @rt_wadd(i64 %r2382, i64 %r2383, i64 7)
  store i64 %r2384, ptr %t2385
  %r2386 = load i64, ptr %t2385
  %r2387 = call i64 @rt_peek(i64 %r2386)
  store i64 %r2387, ptr %t2388
  %r2389 = load i64, ptr %t2388
  %r2390 = load i64, ptr %t2388
  call void @free(i64 %r2390)
  %r2391 = load i64, ptr %t2378
  store i64 %r2391, ptr %t2392
  store i64 16, ptr %t2393
  %r2394 = load i64, ptr %t2392
  %r2395 = load i64, ptr %t2393
  %r2396 = call i64 @rt_wadd(i64 %r2394, i64 %r2395, i64 7)
  store i64 %r2396, ptr %t2397
  %r2398 = load i64, ptr %t2397
  store i64 0, ptr %t2399
  %r2400 = load i64, ptr %t2399
  %r2401 = call i64 @rt_poke(i64 %r2398,i64 %r2400)
  store i64 %r2401, ptr %t2402
  %r2403 = load i64, ptr %t2378
  store i64 %r2403, ptr %t2404
  store i64 8, ptr %t2405
  %r2406 = load i64, ptr %t2404
  %r2407 = load i64, ptr %t2405
  %r2408 = call i64 @rt_wadd(i64 %r2406, i64 %r2407, i64 7)
  store i64 %r2408, ptr %t2409
  %r2410 = load i64, ptr %t2409
  store i64 -1, ptr %t2411
  %r2412 = load i64, ptr %t2411
  %r2413 = call i64 @rt_poke(i64 %r2410,i64 %r2412)
  store i64 %r2413, ptr %t2414
  %r2415 = load i64, ptr %t2378
  store i64 %r2415, ptr %t2416
  %r2417 = load i64, ptr %t2416
  store i64 3, ptr %t2418
  %r2419 = load i64, ptr %t2418
  %r2420 = call i64 @rt_st(i64 %r2419)
  store i64 %r2420, ptr %t2421
  store i64 1, ptr %t2422
  %r2423 = load i64, ptr %t2421
  %r2424 = load i64, ptr %t2422
  %r2425 = call i64 @rt_wsub(i64 %r2423, i64 %r2424, i64 7)
  store i64 %r2425, ptr %t2426
  %r2427 = load i64, ptr %t2426
  %r2428 = call i64 @rt_poke(i64 %r2417,i64 %r2427)
  store i64 %r2428, ptr %t2429
  store i64 3, ptr %t2430
  %r2431 = load i64, ptr %t2430
  %r2432 = load i64, ptr %t2354
  store i64 %r2432, ptr %t2433
  store i64 1, ptr %t2434
  %r2435 = load i64, ptr %t2433
  %r2436 = load i64, ptr %t2434
  %r2437 = call i64 @rt_wadd(i64 %r2435, i64 %r2436, i64 7)
  store i64 %r2437, ptr %t2438
  %r2439 = load i64, ptr %t2438
  %r2440 = call i64 @rt_set_st(i64 %r2431,i64 %r2439)
  store i64 %r2440, ptr %t2441
  store i64 4, ptr %t2442
  %r2443 = load i64, ptr %t2442
  store i64 4, ptr %t2444
  %r2445 = load i64, ptr %t2444
  %r2446 = call i64 @rt_st(i64 %r2445)
  store i64 %r2446, ptr %t2447
  store i64 1, ptr %t2448
  %r2449 = load i64, ptr %t2447
  %r2450 = load i64, ptr %t2448
  %r2451 = call i64 @rt_wsub(i64 %r2449, i64 %r2450, i64 7)
  store i64 %r2451, ptr %t2452
  %r2453 = load i64, ptr %t2452
  %r2454 = call i64 @rt_set_st(i64 %r2443,i64 %r2453)
  store i64 %r2454, ptr %t2455
  store i64 0, ptr %t2456
  %r2457 = load i64, ptr %t2456
  ret i64 %r2457
}
define i64 @rt_str_new() {
entry:
  %t2459 = alloca i64
  %r2458 = call i64 @rt_sv_handle()
  store i64 %r2458, ptr %t2459
  %r2460 = load i64, ptr %t2459
  ret i64 %r2460
}
define i64 @rt_str_copy(i64 %a73) {
entry:
  %t2461 = alloca i64
  %t2463 = alloca i64
  %t2466 = alloca i64
  %t2469 = alloca i64
  %t2471 = alloca i64
  %t2473 = alloca i64
  %t2475 = alloca i64
  %t2477 = alloca i64
  %t2478 = alloca i64
  %t2483 = alloca i64
  %t2491 = alloca i64
  %t2494 = alloca i64
  %t2496 = alloca i64
  %t2498 = alloca i64
  %t2501 = alloca i64
  %t2504 = alloca i64
  %t2506 = alloca i64
  %t2507 = alloca i64
  %t2511 = alloca i64
  %t2514 = alloca i64
  %t2517 = alloca i64
  %t2520 = alloca i64
  %t2521 = alloca i64
  %t2525 = alloca i64
  %t2528 = alloca i64
  %t2531 = alloca i64
  %t2537 = alloca i64
  %t2539 = alloca i64
  %t2542 = alloca i64
  %t2545 = alloca i64
  %t2486 = alloca i64
  %t2547 = alloca i64
  store i64 %a73, ptr %t2461
  %r2462 = load i64, ptr %t2461
  store i64 %r2462, ptr %t2463
  %r2464 = load i64, ptr %t2463
  %r2465 = call i64 @rt_sv_obj(i64 %r2464)
  store i64 %r2465, ptr %t2466
  %r2467 = load i64, ptr %t2466
  %r2468 = call i64 @rt_peek(i64 %r2467)
  store i64 %r2468, ptr %t2469
  %r2470 = load i64, ptr %t2469
  store i64 %r2470, ptr %t2471
  %r2472 = call i64 @rt_sv_handle()
  store i64 %r2472, ptr %t2473
  %r2474 = load i64, ptr %t2473
  store i64 %r2474, ptr %t2475
  %r2476 = load i64, ptr %t2471
  store i64 %r2476, ptr %t2477
  store i64 0, ptr %t2478
  %r2479 = load i64, ptr %t2477
  %r2480 = load i64, ptr %t2478
  %r2481 = icmp sgt i64 %r2479, %r2480
  %r2482 = zext i1 %r2481 to i64
  store i64 %r2482, ptr %t2483
  %r2484 = load i64, ptr %t2483
  %r2485 = icmp ne i64 %r2484, 0
  store i64 zeroinitializer, ptr %t2486
  br i1 %r2485, label %L2487, label %L2489
L2487:
  %r2490 = load i64, ptr %t2475
  store i64 %r2490, ptr %t2491
  %r2492 = load i64, ptr %t2491
  %r2493 = call i64 @rt_sv_obj(i64 %r2492)
  store i64 %r2493, ptr %t2494
  %r2495 = load i64, ptr %t2494
  store i64 %r2495, ptr %t2496
  %r2497 = load i64, ptr %t2496
  store i64 %r2497, ptr %t2498
  %r2499 = load i64, ptr %t2498
  %r2500 = load i64, ptr %t2471
  store i64 %r2500, ptr %t2501
  %r2502 = load i64, ptr %t2501
  %r2503 = call i64 @rt_s_reserve(i64 %r2499,i64 %r2502)
  store i64 %r2503, ptr %t2504
  %r2505 = load i64, ptr %t2496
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
  %r2516 = load i64, ptr %t2461
  store i64 %r2516, ptr %t2517
  %r2518 = load i64, ptr %t2517
  %r2519 = call i64 @rt_sv_obj(i64 %r2518)
  store i64 %r2519, ptr %t2520
  store i64 16, ptr %t2521
  %r2522 = load i64, ptr %t2520
  %r2523 = load i64, ptr %t2521
  %r2524 = call i64 @rt_wadd(i64 %r2522, i64 %r2523, i64 7)
  store i64 %r2524, ptr %t2525
  %r2526 = load i64, ptr %t2525
  %r2527 = call i64 @rt_peek(i64 %r2526)
  store i64 %r2527, ptr %t2528
  %r2529 = load i64, ptr %t2528
  %r2530 = load i64, ptr %t2471
  store i64 %r2530, ptr %t2531
  %r2532 = load i64, ptr %t2531
  %r2533 = load i64, ptr %t2514
  %r2534 = load i64, ptr %t2528
  %r2535 = load i64, ptr %t2531
  %r2536 = call i64 @memcpy(i64 %r2533, i64 %r2534, i64 %r2535)
  store i64 %r2536, ptr %t2537
  %r2538 = load i64, ptr %t2496
  store i64 %r2538, ptr %t2539
  %r2540 = load i64, ptr %t2539
  %r2541 = load i64, ptr %t2471
  store i64 %r2541, ptr %t2542
  %r2543 = load i64, ptr %t2542
  %r2544 = call i64 @rt_poke(i64 %r2540,i64 %r2543)
  store i64 %r2544, ptr %t2545
  store i64 0, ptr %t2486
  br label %L2489
L2489:
  %r2546 = load i64, ptr %t2475
  store i64 %r2546, ptr %t2547
  %r2548 = load i64, ptr %t2547
  ret i64 %r2548
}
define i64 @rt_str_push_byte(i64 %a74,i64 %a75) {
entry:
  %t2549 = alloca i64
  %t2550 = alloca i64
  %t2552 = alloca i64
  %t2555 = alloca i64
  %t2557 = alloca i64
  %t2559 = alloca i64
  %t2562 = alloca i64
  %t2564 = alloca i64
  %t2566 = alloca i64
  %t2569 = alloca i64
  %t2570 = alloca i64
  %t2574 = alloca i64
  %t2577 = alloca i64
  %t2579 = alloca i64
  %t2580 = alloca i64
  %t2584 = alloca i64
  %t2587 = alloca i64
  %t2589 = alloca i64
  %t2593 = alloca i64
  %t2596 = alloca i64
  %t2599 = alloca i64
  %t2601 = alloca i64
  %t2604 = alloca i64
  %t2605 = alloca i64
  %t2609 = alloca i64
  %t2612 = alloca i64
  %t2613 = alloca i64
  store i64 %a74, ptr %t2549
  store i64 %a75, ptr %t2550
  %r2551 = load i64, ptr %t2549
  store i64 %r2551, ptr %t2552
  %r2553 = load i64, ptr %t2552
  %r2554 = call i64 @rt_sv_obj(i64 %r2553)
  store i64 %r2554, ptr %t2555
  %r2556 = load i64, ptr %t2555
  store i64 %r2556, ptr %t2557
  %r2558 = load i64, ptr %t2557
  store i64 %r2558, ptr %t2559
  %r2560 = load i64, ptr %t2559
  %r2561 = call i64 @rt_peek(i64 %r2560)
  store i64 %r2561, ptr %t2562
  %r2563 = load i64, ptr %t2562
  store i64 %r2563, ptr %t2564
  %r2565 = load i64, ptr %t2557
  store i64 %r2565, ptr %t2566
  %r2567 = load i64, ptr %t2566
  %r2568 = load i64, ptr %t2564
  store i64 %r2568, ptr %t2569
  store i64 1, ptr %t2570
  %r2571 = load i64, ptr %t2569
  %r2572 = load i64, ptr %t2570
  %r2573 = call i64 @rt_wadd(i64 %r2571, i64 %r2572, i64 7)
  store i64 %r2573, ptr %t2574
  %r2575 = load i64, ptr %t2574
  %r2576 = call i64 @rt_s_reserve(i64 %r2567,i64 %r2575)
  store i64 %r2576, ptr %t2577
  %r2578 = load i64, ptr %t2557
  store i64 %r2578, ptr %t2579
  store i64 16, ptr %t2580
  %r2581 = load i64, ptr %t2579
  %r2582 = load i64, ptr %t2580
  %r2583 = call i64 @rt_wadd(i64 %r2581, i64 %r2582, i64 7)
  store i64 %r2583, ptr %t2584
  %r2585 = load i64, ptr %t2584
  %r2586 = call i64 @rt_peek(i64 %r2585)
  store i64 %r2586, ptr %t2587
  %r2588 = load i64, ptr %t2564
  store i64 %r2588, ptr %t2589
  %r2590 = load i64, ptr %t2587
  %r2591 = load i64, ptr %t2589
  %r2592 = call i64 @rt_wadd(i64 %r2590, i64 %r2591, i64 7)
  store i64 %r2592, ptr %t2593
  %r2594 = load i64, ptr %t2593
  %r2595 = load i64, ptr %t2550
  store i64 %r2595, ptr %t2596
  %r2597 = load i64, ptr %t2596
  %r2598 = call i64 @rt_poke8(i64 %r2594,i64 %r2597)
  store i64 %r2598, ptr %t2599
  %r2600 = load i64, ptr %t2557
  store i64 %r2600, ptr %t2601
  %r2602 = load i64, ptr %t2601
  %r2603 = load i64, ptr %t2564
  store i64 %r2603, ptr %t2604
  store i64 1, ptr %t2605
  %r2606 = load i64, ptr %t2604
  %r2607 = load i64, ptr %t2605
  %r2608 = call i64 @rt_wadd(i64 %r2606, i64 %r2607, i64 7)
  store i64 %r2608, ptr %t2609
  %r2610 = load i64, ptr %t2609
  %r2611 = call i64 @rt_poke(i64 %r2602,i64 %r2610)
  store i64 %r2611, ptr %t2612
  store i64 0, ptr %t2613
  %r2614 = load i64, ptr %t2613
  ret i64 %r2614
}
define i64 @rt_str_push_char(i64 %a76,i64 %a77) {
entry:
  %t2615 = alloca i64
  %t2616 = alloca i64
  %t2618 = alloca i64
  %t2619 = alloca i64
  %t2624 = alloca i64
  %t2632 = alloca i64
  %t2635 = alloca i64
  %t2638 = alloca i64
  %t2640 = alloca i64
  %t2641 = alloca i64
  %t2646 = alloca i64
  %t2654 = alloca i64
  %t2656 = alloca i64
  %t2658 = alloca i64
  %t2659 = alloca i64
  %t2663 = alloca i64
  %t2667 = alloca i64
  %t2670 = alloca i64
  %t2672 = alloca i64
  %t2674 = alloca i64
  %t2676 = alloca i64
  %t2677 = alloca i64
  %t2681 = alloca i64
  %t2685 = alloca i64
  %t2688 = alloca i64
  %t2690 = alloca i64
  %t2691 = alloca i64
  %t2696 = alloca i64
  %t2704 = alloca i64
  %t2706 = alloca i64
  %t2708 = alloca i64
  %t2709 = alloca i64
  %t2713 = alloca i64
  %t2717 = alloca i64
  %t2720 = alloca i64
  %t2722 = alloca i64
  %t2724 = alloca i64
  %t2726 = alloca i64
  %t2727 = alloca i64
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
  %t2776 = alloca i64
  %t2779 = alloca i64
  %t2781 = alloca i64
  %t2783 = alloca i64
  %t2785 = alloca i64
  %t2786 = alloca i64
  %t2790 = alloca i64
  %t2791 = alloca i64
  %t2795 = alloca i64
  %t2799 = alloca i64
  %t2802 = alloca i64
  %t2804 = alloca i64
  %t2806 = alloca i64
  %t2808 = alloca i64
  %t2809 = alloca i64
  %t2813 = alloca i64
  %t2814 = alloca i64
  %t2818 = alloca i64
  %t2822 = alloca i64
  %t2825 = alloca i64
  %t2827 = alloca i64
  %t2829 = alloca i64
  %t2831 = alloca i64
  %t2832 = alloca i64
  %t2836 = alloca i64
  %t2840 = alloca i64
  %t2843 = alloca i64
  %t2699 = alloca i64
  %t2649 = alloca i64
  %t2627 = alloca i64
  %t2846 = alloca i64
  store i64 %a76, ptr %t2615
  store i64 %a77, ptr %t2616
  %r2617 = load i64, ptr %t2616
  store i64 %r2617, ptr %t2618
  store i64 128, ptr %t2619
  %r2620 = load i64, ptr %t2618
  %r2621 = load i64, ptr %t2619
  %r2622 = icmp slt i64 %r2620, %r2621
  %r2623 = zext i1 %r2622 to i64
  store i64 %r2623, ptr %t2624
  %r2625 = load i64, ptr %t2624
  %r2626 = icmp ne i64 %r2625, 0
  store i64 zeroinitializer, ptr %t2627
  br i1 %r2626, label %L2628, label %L2629
L2628:
  %r2631 = load i64, ptr %t2615
  store i64 %r2631, ptr %t2632
  %r2633 = load i64, ptr %t2632
  %r2634 = load i64, ptr %t2616
  store i64 %r2634, ptr %t2635
  %r2636 = load i64, ptr %t2635
  %r2637 = call i64 @rt_str_push_byte(i64 %r2633,i64 %r2636)
  store i64 %r2637, ptr %t2638
  store i64 0, ptr %t2627
  br label %L2630
L2629:
  %r2639 = load i64, ptr %t2616
  store i64 %r2639, ptr %t2640
  store i64 2048, ptr %t2641
  %r2642 = load i64, ptr %t2640
  %r2643 = load i64, ptr %t2641
  %r2644 = icmp slt i64 %r2642, %r2643
  %r2645 = zext i1 %r2644 to i64
  store i64 %r2645, ptr %t2646
  %r2647 = load i64, ptr %t2646
  %r2648 = icmp ne i64 %r2647, 0
  store i64 zeroinitializer, ptr %t2649
  br i1 %r2648, label %L2650, label %L2651
L2650:
  %r2653 = load i64, ptr %t2615
  store i64 %r2653, ptr %t2654
  %r2655 = load i64, ptr %t2654
  store i64 192, ptr %t2656
  %r2657 = load i64, ptr %t2616
  store i64 %r2657, ptr %t2658
  store i64 64, ptr %t2659
  %r2660 = load i64, ptr %t2658
  %r2661 = load i64, ptr %t2659
  %r2662 = call i64 @rt_wquotient(i64 %r2660, i64 %r2661, i64 7)
  store i64 %r2662, ptr %t2663
  %r2664 = load i64, ptr %t2656
  %r2665 = load i64, ptr %t2663
  %r2666 = call i64 @rt_wadd(i64 %r2664, i64 %r2665, i64 7)
  store i64 %r2666, ptr %t2667
  %r2668 = load i64, ptr %t2667
  %r2669 = call i64 @rt_str_push_byte(i64 %r2655,i64 %r2668)
  store i64 %r2669, ptr %t2670
  %r2671 = load i64, ptr %t2615
  store i64 %r2671, ptr %t2672
  %r2673 = load i64, ptr %t2672
  store i64 128, ptr %t2674
  %r2675 = load i64, ptr %t2616
  store i64 %r2675, ptr %t2676
  store i64 64, ptr %t2677
  %r2678 = load i64, ptr %t2676
  %r2679 = load i64, ptr %t2677
  %r2680 = call i64 @rt_wremainder(i64 %r2678, i64 %r2679, i64 7)
  store i64 %r2680, ptr %t2681
  %r2682 = load i64, ptr %t2674
  %r2683 = load i64, ptr %t2681
  %r2684 = call i64 @rt_wadd(i64 %r2682, i64 %r2683, i64 7)
  store i64 %r2684, ptr %t2685
  %r2686 = load i64, ptr %t2685
  %r2687 = call i64 @rt_str_push_byte(i64 %r2673,i64 %r2686)
  store i64 %r2687, ptr %t2688
  store i64 0, ptr %t2649
  br label %L2652
L2651:
  %r2689 = load i64, ptr %t2616
  store i64 %r2689, ptr %t2690
  store i64 65536, ptr %t2691
  %r2692 = load i64, ptr %t2690
  %r2693 = load i64, ptr %t2691
  %r2694 = icmp slt i64 %r2692, %r2693
  %r2695 = zext i1 %r2694 to i64
  store i64 %r2695, ptr %t2696
  %r2697 = load i64, ptr %t2696
  %r2698 = icmp ne i64 %r2697, 0
  store i64 zeroinitializer, ptr %t2699
  br i1 %r2698, label %L2700, label %L2701
L2700:
  %r2703 = load i64, ptr %t2615
  store i64 %r2703, ptr %t2704
  %r2705 = load i64, ptr %t2704
  store i64 224, ptr %t2706
  %r2707 = load i64, ptr %t2616
  store i64 %r2707, ptr %t2708
  store i64 4096, ptr %t2709
  %r2710 = load i64, ptr %t2708
  %r2711 = load i64, ptr %t2709
  %r2712 = call i64 @rt_wquotient(i64 %r2710, i64 %r2711, i64 7)
  store i64 %r2712, ptr %t2713
  %r2714 = load i64, ptr %t2706
  %r2715 = load i64, ptr %t2713
  %r2716 = call i64 @rt_wadd(i64 %r2714, i64 %r2715, i64 7)
  store i64 %r2716, ptr %t2717
  %r2718 = load i64, ptr %t2717
  %r2719 = call i64 @rt_str_push_byte(i64 %r2705,i64 %r2718)
  store i64 %r2719, ptr %t2720
  %r2721 = load i64, ptr %t2615
  store i64 %r2721, ptr %t2722
  %r2723 = load i64, ptr %t2722
  store i64 128, ptr %t2724
  %r2725 = load i64, ptr %t2616
  store i64 %r2725, ptr %t2726
  store i64 64, ptr %t2727
  %r2728 = load i64, ptr %t2726
  %r2729 = load i64, ptr %t2727
  %r2730 = call i64 @rt_wquotient(i64 %r2728, i64 %r2729, i64 7)
  store i64 %r2730, ptr %t2731
  store i64 64, ptr %t2732
  %r2733 = load i64, ptr %t2731
  %r2734 = load i64, ptr %t2732
  %r2735 = call i64 @rt_wremainder(i64 %r2733, i64 %r2734, i64 7)
  store i64 %r2735, ptr %t2736
  %r2737 = load i64, ptr %t2724
  %r2738 = load i64, ptr %t2736
  %r2739 = call i64 @rt_wadd(i64 %r2737, i64 %r2738, i64 7)
  store i64 %r2739, ptr %t2740
  %r2741 = load i64, ptr %t2740
  %r2742 = call i64 @rt_str_push_byte(i64 %r2723,i64 %r2741)
  store i64 %r2742, ptr %t2743
  %r2744 = load i64, ptr %t2615
  store i64 %r2744, ptr %t2745
  %r2746 = load i64, ptr %t2745
  store i64 128, ptr %t2747
  %r2748 = load i64, ptr %t2616
  store i64 %r2748, ptr %t2749
  store i64 64, ptr %t2750
  %r2751 = load i64, ptr %t2749
  %r2752 = load i64, ptr %t2750
  %r2753 = call i64 @rt_wremainder(i64 %r2751, i64 %r2752, i64 7)
  store i64 %r2753, ptr %t2754
  %r2755 = load i64, ptr %t2747
  %r2756 = load i64, ptr %t2754
  %r2757 = call i64 @rt_wadd(i64 %r2755, i64 %r2756, i64 7)
  store i64 %r2757, ptr %t2758
  %r2759 = load i64, ptr %t2758
  %r2760 = call i64 @rt_str_push_byte(i64 %r2746,i64 %r2759)
  store i64 %r2760, ptr %t2761
  store i64 0, ptr %t2699
  br label %L2702
L2701:
  %r2762 = load i64, ptr %t2615
  store i64 %r2762, ptr %t2763
  %r2764 = load i64, ptr %t2763
  store i64 240, ptr %t2765
  %r2766 = load i64, ptr %t2616
  store i64 %r2766, ptr %t2767
  store i64 262144, ptr %t2768
  %r2769 = load i64, ptr %t2767
  %r2770 = load i64, ptr %t2768
  %r2771 = call i64 @rt_wquotient(i64 %r2769, i64 %r2770, i64 7)
  store i64 %r2771, ptr %t2772
  %r2773 = load i64, ptr %t2765
  %r2774 = load i64, ptr %t2772
  %r2775 = call i64 @rt_wadd(i64 %r2773, i64 %r2774, i64 7)
  store i64 %r2775, ptr %t2776
  %r2777 = load i64, ptr %t2776
  %r2778 = call i64 @rt_str_push_byte(i64 %r2764,i64 %r2777)
  store i64 %r2778, ptr %t2779
  %r2780 = load i64, ptr %t2615
  store i64 %r2780, ptr %t2781
  %r2782 = load i64, ptr %t2781
  store i64 128, ptr %t2783
  %r2784 = load i64, ptr %t2616
  store i64 %r2784, ptr %t2785
  store i64 4096, ptr %t2786
  %r2787 = load i64, ptr %t2785
  %r2788 = load i64, ptr %t2786
  %r2789 = call i64 @rt_wquotient(i64 %r2787, i64 %r2788, i64 7)
  store i64 %r2789, ptr %t2790
  store i64 64, ptr %t2791
  %r2792 = load i64, ptr %t2790
  %r2793 = load i64, ptr %t2791
  %r2794 = call i64 @rt_wremainder(i64 %r2792, i64 %r2793, i64 7)
  store i64 %r2794, ptr %t2795
  %r2796 = load i64, ptr %t2783
  %r2797 = load i64, ptr %t2795
  %r2798 = call i64 @rt_wadd(i64 %r2796, i64 %r2797, i64 7)
  store i64 %r2798, ptr %t2799
  %r2800 = load i64, ptr %t2799
  %r2801 = call i64 @rt_str_push_byte(i64 %r2782,i64 %r2800)
  store i64 %r2801, ptr %t2802
  %r2803 = load i64, ptr %t2615
  store i64 %r2803, ptr %t2804
  %r2805 = load i64, ptr %t2804
  store i64 128, ptr %t2806
  %r2807 = load i64, ptr %t2616
  store i64 %r2807, ptr %t2808
  store i64 64, ptr %t2809
  %r2810 = load i64, ptr %t2808
  %r2811 = load i64, ptr %t2809
  %r2812 = call i64 @rt_wquotient(i64 %r2810, i64 %r2811, i64 7)
  store i64 %r2812, ptr %t2813
  store i64 64, ptr %t2814
  %r2815 = load i64, ptr %t2813
  %r2816 = load i64, ptr %t2814
  %r2817 = call i64 @rt_wremainder(i64 %r2815, i64 %r2816, i64 7)
  store i64 %r2817, ptr %t2818
  %r2819 = load i64, ptr %t2806
  %r2820 = load i64, ptr %t2818
  %r2821 = call i64 @rt_wadd(i64 %r2819, i64 %r2820, i64 7)
  store i64 %r2821, ptr %t2822
  %r2823 = load i64, ptr %t2822
  %r2824 = call i64 @rt_str_push_byte(i64 %r2805,i64 %r2823)
  store i64 %r2824, ptr %t2825
  %r2826 = load i64, ptr %t2615
  store i64 %r2826, ptr %t2827
  %r2828 = load i64, ptr %t2827
  store i64 128, ptr %t2829
  %r2830 = load i64, ptr %t2616
  store i64 %r2830, ptr %t2831
  store i64 64, ptr %t2832
  %r2833 = load i64, ptr %t2831
  %r2834 = load i64, ptr %t2832
  %r2835 = call i64 @rt_wremainder(i64 %r2833, i64 %r2834, i64 7)
  store i64 %r2835, ptr %t2836
  %r2837 = load i64, ptr %t2829
  %r2838 = load i64, ptr %t2836
  %r2839 = call i64 @rt_wadd(i64 %r2837, i64 %r2838, i64 7)
  store i64 %r2839, ptr %t2840
  %r2841 = load i64, ptr %t2840
  %r2842 = call i64 @rt_str_push_byte(i64 %r2828,i64 %r2841)
  store i64 %r2842, ptr %t2843
  store i64 0, ptr %t2699
  br label %L2702
L2702:
  %r2844 = load i64, ptr %t2699
  store i64 %r2844, ptr %t2649
  br label %L2652
L2652:
  %r2845 = load i64, ptr %t2649
  store i64 %r2845, ptr %t2627
  br label %L2630
L2630:
  store i64 0, ptr %t2846
  %r2847 = load i64, ptr %t2846
  ret i64 %r2847
}
define i64 @rt_str_len(i64 %a78) {
entry:
  %t2848 = alloca i64
  %t2850 = alloca i64
  %t2853 = alloca i64
  %t2856 = alloca i64
  store i64 %a78, ptr %t2848
  %r2849 = load i64, ptr %t2848
  store i64 %r2849, ptr %t2850
  %r2851 = load i64, ptr %t2850
  %r2852 = call i64 @rt_sv_obj(i64 %r2851)
  store i64 %r2852, ptr %t2853
  %r2854 = load i64, ptr %t2853
  %r2855 = call i64 @rt_peek(i64 %r2854)
  store i64 %r2855, ptr %t2856
  %r2857 = load i64, ptr %t2856
  ret i64 %r2857
}
define i64 @rt_str_cstr(i64 %a79) {
entry:
  %t2858 = alloca i64
  %t2860 = alloca i64
  %t2863 = alloca i64
  %t2865 = alloca i64
  %t2867 = alloca i64
  %t2870 = alloca i64
  %t2873 = alloca i64
  %t2874 = alloca i64
  %t2878 = alloca i64
  %t2881 = alloca i64
  %t2883 = alloca i64
  %t2884 = alloca i64
  %t2888 = alloca i64
  %t2891 = alloca i64
  %t2893 = alloca i64
  %t2896 = alloca i64
  %t2900 = alloca i64
  %t2902 = alloca i64
  %t2905 = alloca i64
  %t2907 = alloca i64
  %t2908 = alloca i64
  %t2912 = alloca i64
  %t2915 = alloca i64
  store i64 %a79, ptr %t2858
  %r2859 = load i64, ptr %t2858
  store i64 %r2859, ptr %t2860
  %r2861 = load i64, ptr %t2860
  %r2862 = call i64 @rt_sv_obj(i64 %r2861)
  store i64 %r2862, ptr %t2863
  %r2864 = load i64, ptr %t2863
  store i64 %r2864, ptr %t2865
  %r2866 = load i64, ptr %t2865
  store i64 %r2866, ptr %t2867
  %r2868 = load i64, ptr %t2867
  %r2869 = load i64, ptr %t2865
  store i64 %r2869, ptr %t2870
  %r2871 = load i64, ptr %t2870
  %r2872 = call i64 @rt_peek(i64 %r2871)
  store i64 %r2872, ptr %t2873
  store i64 1, ptr %t2874
  %r2875 = load i64, ptr %t2873
  %r2876 = load i64, ptr %t2874
  %r2877 = call i64 @rt_wadd(i64 %r2875, i64 %r2876, i64 7)
  store i64 %r2877, ptr %t2878
  %r2879 = load i64, ptr %t2878
  %r2880 = call i64 @rt_s_reserve(i64 %r2868,i64 %r2879)
  store i64 %r2880, ptr %t2881
  %r2882 = load i64, ptr %t2865
  store i64 %r2882, ptr %t2883
  store i64 16, ptr %t2884
  %r2885 = load i64, ptr %t2883
  %r2886 = load i64, ptr %t2884
  %r2887 = call i64 @rt_wadd(i64 %r2885, i64 %r2886, i64 7)
  store i64 %r2887, ptr %t2888
  %r2889 = load i64, ptr %t2888
  %r2890 = call i64 @rt_peek(i64 %r2889)
  store i64 %r2890, ptr %t2891
  %r2892 = load i64, ptr %t2865
  store i64 %r2892, ptr %t2893
  %r2894 = load i64, ptr %t2893
  %r2895 = call i64 @rt_peek(i64 %r2894)
  store i64 %r2895, ptr %t2896
  %r2897 = load i64, ptr %t2891
  %r2898 = load i64, ptr %t2896
  %r2899 = call i64 @rt_wadd(i64 %r2897, i64 %r2898, i64 7)
  store i64 %r2899, ptr %t2900
  %r2901 = load i64, ptr %t2900
  store i64 0, ptr %t2902
  %r2903 = load i64, ptr %t2902
  %r2904 = call i64 @rt_poke8(i64 %r2901,i64 %r2903)
  store i64 %r2904, ptr %t2905
  %r2906 = load i64, ptr %t2865
  store i64 %r2906, ptr %t2907
  store i64 16, ptr %t2908
  %r2909 = load i64, ptr %t2907
  %r2910 = load i64, ptr %t2908
  %r2911 = call i64 @rt_wadd(i64 %r2909, i64 %r2910, i64 7)
  store i64 %r2911, ptr %t2912
  %r2913 = load i64, ptr %t2912
  %r2914 = call i64 @rt_peek(i64 %r2913)
  store i64 %r2914, ptr %t2915
  %r2916 = load i64, ptr %t2915
  ret i64 %r2916
}
define i64 @rt_s_append(i64 %a80,i64 %a81,i64 %a82) {
entry:
  %t2917 = alloca i64
  %t2918 = alloca i64
  %t2919 = alloca i64
  %t2921 = alloca i64
  %t2924 = alloca i64
  %t2926 = alloca i64
  %t2928 = alloca i64
  %t2931 = alloca i64
  %t2933 = alloca i64
  %t2935 = alloca i64
  %t2936 = alloca i64
  %t2941 = alloca i64
  %t2949 = alloca i64
  %t2952 = alloca i64
  %t2954 = alloca i64
  %t2958 = alloca i64
  %t2961 = alloca i64
  %t2963 = alloca i64
  %t2964 = alloca i64
  %t2968 = alloca i64
  %t2971 = alloca i64
  %t2973 = alloca i64
  %t2977 = alloca i64
  %t2980 = alloca i64
  %t2983 = alloca i64
  %t2989 = alloca i64
  %t2944 = alloca i64
  %t2991 = alloca i64
  %t2994 = alloca i64
  %t2996 = alloca i64
  %t3000 = alloca i64
  %t3003 = alloca i64
  store i64 %a80, ptr %t2917
  store i64 %a81, ptr %t2918
  store i64 %a82, ptr %t2919
  %r2920 = load i64, ptr %t2917
  store i64 %r2920, ptr %t2921
  %r2922 = load i64, ptr %t2921
  %r2923 = call i64 @rt_sv_obj(i64 %r2922)
  store i64 %r2923, ptr %t2924
  %r2925 = load i64, ptr %t2924
  store i64 %r2925, ptr %t2926
  %r2927 = load i64, ptr %t2926
  store i64 %r2927, ptr %t2928
  %r2929 = load i64, ptr %t2928
  %r2930 = call i64 @rt_peek(i64 %r2929)
  store i64 %r2930, ptr %t2931
  %r2932 = load i64, ptr %t2931
  store i64 %r2932, ptr %t2933
  %r2934 = load i64, ptr %t2919
  store i64 %r2934, ptr %t2935
  store i64 0, ptr %t2936
  %r2937 = load i64, ptr %t2935
  %r2938 = load i64, ptr %t2936
  %r2939 = icmp sgt i64 %r2937, %r2938
  %r2940 = zext i1 %r2939 to i64
  store i64 %r2940, ptr %t2941
  %r2942 = load i64, ptr %t2941
  %r2943 = icmp ne i64 %r2942, 0
  store i64 zeroinitializer, ptr %t2944
  br i1 %r2943, label %L2945, label %L2947
L2945:
  %r2948 = load i64, ptr %t2926
  store i64 %r2948, ptr %t2949
  %r2950 = load i64, ptr %t2949
  %r2951 = load i64, ptr %t2933
  store i64 %r2951, ptr %t2952
  %r2953 = load i64, ptr %t2919
  store i64 %r2953, ptr %t2954
  %r2955 = load i64, ptr %t2952
  %r2956 = load i64, ptr %t2954
  %r2957 = call i64 @rt_wadd(i64 %r2955, i64 %r2956, i64 7)
  store i64 %r2957, ptr %t2958
  %r2959 = load i64, ptr %t2958
  %r2960 = call i64 @rt_s_reserve(i64 %r2950,i64 %r2959)
  store i64 %r2960, ptr %t2961
  %r2962 = load i64, ptr %t2926
  store i64 %r2962, ptr %t2963
  store i64 16, ptr %t2964
  %r2965 = load i64, ptr %t2963
  %r2966 = load i64, ptr %t2964
  %r2967 = call i64 @rt_wadd(i64 %r2965, i64 %r2966, i64 7)
  store i64 %r2967, ptr %t2968
  %r2969 = load i64, ptr %t2968
  %r2970 = call i64 @rt_peek(i64 %r2969)
  store i64 %r2970, ptr %t2971
  %r2972 = load i64, ptr %t2933
  store i64 %r2972, ptr %t2973
  %r2974 = load i64, ptr %t2971
  %r2975 = load i64, ptr %t2973
  %r2976 = call i64 @rt_wadd(i64 %r2974, i64 %r2975, i64 7)
  store i64 %r2976, ptr %t2977
  %r2978 = load i64, ptr %t2977
  %r2979 = load i64, ptr %t2918
  store i64 %r2979, ptr %t2980
  %r2981 = load i64, ptr %t2980
  %r2982 = load i64, ptr %t2919
  store i64 %r2982, ptr %t2983
  %r2984 = load i64, ptr %t2983
  %r2985 = load i64, ptr %t2977
  %r2986 = load i64, ptr %t2980
  %r2987 = load i64, ptr %t2983
  %r2988 = call i64 @memcpy(i64 %r2985, i64 %r2986, i64 %r2987)
  store i64 %r2988, ptr %t2989
  store i64 0, ptr %t2944
  br label %L2947
L2947:
  %r2990 = load i64, ptr %t2926
  store i64 %r2990, ptr %t2991
  %r2992 = load i64, ptr %t2991
  %r2993 = load i64, ptr %t2933
  store i64 %r2993, ptr %t2994
  %r2995 = load i64, ptr %t2919
  store i64 %r2995, ptr %t2996
  %r2997 = load i64, ptr %t2994
  %r2998 = load i64, ptr %t2996
  %r2999 = call i64 @rt_wadd(i64 %r2997, i64 %r2998, i64 7)
  store i64 %r2999, ptr %t3000
  %r3001 = load i64, ptr %t3000
  %r3002 = call i64 @rt_poke(i64 %r2992,i64 %r3001)
  store i64 %r3002, ptr %t3003
  ret i64 0
}
define i64 @rt_str_push_handle(i64 %a83,i64 %a84) {
entry:
  %t3004 = alloca i64
  %t3005 = alloca i64
  %t3007 = alloca i64
  %t3010 = alloca i64
  %t3013 = alloca i64
  %t3015 = alloca i64
  %t3017 = alloca i64
  %t3020 = alloca i64
  %t3022 = alloca i64
  %t3024 = alloca i64
  %t3027 = alloca i64
  %t3029 = alloca i64
  %t3031 = alloca i64
  %t3032 = alloca i64
  %t3037 = alloca i64
  %t3045 = alloca i64
  %t3048 = alloca i64
  %t3050 = alloca i64
  %t3054 = alloca i64
  %t3057 = alloca i64
  %t3059 = alloca i64
  %t3060 = alloca i64
  %t3064 = alloca i64
  %t3067 = alloca i64
  %t3069 = alloca i64
  %t3073 = alloca i64
  %t3076 = alloca i64
  %t3079 = alloca i64
  %t3080 = alloca i64
  %t3084 = alloca i64
  %t3087 = alloca i64
  %t3090 = alloca i64
  %t3096 = alloca i64
  %t3040 = alloca i64
  %t3098 = alloca i64
  %t3101 = alloca i64
  %t3103 = alloca i64
  %t3107 = alloca i64
  %t3110 = alloca i64
  %t3111 = alloca i64
  store i64 %a83, ptr %t3004
  store i64 %a84, ptr %t3005
  %r3006 = load i64, ptr %t3005
  store i64 %r3006, ptr %t3007
  %r3008 = load i64, ptr %t3007
  %r3009 = call i64 @rt_sv_obj(i64 %r3008)
  store i64 %r3009, ptr %t3010
  %r3011 = load i64, ptr %t3010
  %r3012 = call i64 @rt_peek(i64 %r3011)
  store i64 %r3012, ptr %t3013
  %r3014 = load i64, ptr %t3013
  store i64 %r3014, ptr %t3015
  %r3016 = load i64, ptr %t3004
  store i64 %r3016, ptr %t3017
  %r3018 = load i64, ptr %t3017
  %r3019 = call i64 @rt_sv_obj(i64 %r3018)
  store i64 %r3019, ptr %t3020
  %r3021 = load i64, ptr %t3020
  store i64 %r3021, ptr %t3022
  %r3023 = load i64, ptr %t3022
  store i64 %r3023, ptr %t3024
  %r3025 = load i64, ptr %t3024
  %r3026 = call i64 @rt_peek(i64 %r3025)
  store i64 %r3026, ptr %t3027
  %r3028 = load i64, ptr %t3027
  store i64 %r3028, ptr %t3029
  %r3030 = load i64, ptr %t3015
  store i64 %r3030, ptr %t3031
  store i64 0, ptr %t3032
  %r3033 = load i64, ptr %t3031
  %r3034 = load i64, ptr %t3032
  %r3035 = icmp sgt i64 %r3033, %r3034
  %r3036 = zext i1 %r3035 to i64
  store i64 %r3036, ptr %t3037
  %r3038 = load i64, ptr %t3037
  %r3039 = icmp ne i64 %r3038, 0
  store i64 zeroinitializer, ptr %t3040
  br i1 %r3039, label %L3041, label %L3043
L3041:
  %r3044 = load i64, ptr %t3022
  store i64 %r3044, ptr %t3045
  %r3046 = load i64, ptr %t3045
  %r3047 = load i64, ptr %t3029
  store i64 %r3047, ptr %t3048
  %r3049 = load i64, ptr %t3015
  store i64 %r3049, ptr %t3050
  %r3051 = load i64, ptr %t3048
  %r3052 = load i64, ptr %t3050
  %r3053 = call i64 @rt_wadd(i64 %r3051, i64 %r3052, i64 7)
  store i64 %r3053, ptr %t3054
  %r3055 = load i64, ptr %t3054
  %r3056 = call i64 @rt_s_reserve(i64 %r3046,i64 %r3055)
  store i64 %r3056, ptr %t3057
  %r3058 = load i64, ptr %t3022
  store i64 %r3058, ptr %t3059
  store i64 16, ptr %t3060
  %r3061 = load i64, ptr %t3059
  %r3062 = load i64, ptr %t3060
  %r3063 = call i64 @rt_wadd(i64 %r3061, i64 %r3062, i64 7)
  store i64 %r3063, ptr %t3064
  %r3065 = load i64, ptr %t3064
  %r3066 = call i64 @rt_peek(i64 %r3065)
  store i64 %r3066, ptr %t3067
  %r3068 = load i64, ptr %t3029
  store i64 %r3068, ptr %t3069
  %r3070 = load i64, ptr %t3067
  %r3071 = load i64, ptr %t3069
  %r3072 = call i64 @rt_wadd(i64 %r3070, i64 %r3071, i64 7)
  store i64 %r3072, ptr %t3073
  %r3074 = load i64, ptr %t3073
  %r3075 = load i64, ptr %t3005
  store i64 %r3075, ptr %t3076
  %r3077 = load i64, ptr %t3076
  %r3078 = call i64 @rt_sv_obj(i64 %r3077)
  store i64 %r3078, ptr %t3079
  store i64 16, ptr %t3080
  %r3081 = load i64, ptr %t3079
  %r3082 = load i64, ptr %t3080
  %r3083 = call i64 @rt_wadd(i64 %r3081, i64 %r3082, i64 7)
  store i64 %r3083, ptr %t3084
  %r3085 = load i64, ptr %t3084
  %r3086 = call i64 @rt_peek(i64 %r3085)
  store i64 %r3086, ptr %t3087
  %r3088 = load i64, ptr %t3087
  %r3089 = load i64, ptr %t3015
  store i64 %r3089, ptr %t3090
  %r3091 = load i64, ptr %t3090
  %r3092 = load i64, ptr %t3073
  %r3093 = load i64, ptr %t3087
  %r3094 = load i64, ptr %t3090
  %r3095 = call i64 @memcpy(i64 %r3092, i64 %r3093, i64 %r3094)
  store i64 %r3095, ptr %t3096
  store i64 0, ptr %t3040
  br label %L3043
L3043:
  %r3097 = load i64, ptr %t3022
  store i64 %r3097, ptr %t3098
  %r3099 = load i64, ptr %t3098
  %r3100 = load i64, ptr %t3029
  store i64 %r3100, ptr %t3101
  %r3102 = load i64, ptr %t3015
  store i64 %r3102, ptr %t3103
  %r3104 = load i64, ptr %t3101
  %r3105 = load i64, ptr %t3103
  %r3106 = call i64 @rt_wadd(i64 %r3104, i64 %r3105, i64 7)
  store i64 %r3106, ptr %t3107
  %r3108 = load i64, ptr %t3107
  %r3109 = call i64 @rt_poke(i64 %r3099,i64 %r3108)
  store i64 %r3109, ptr %t3110
  store i64 0, ptr %t3111
  %r3112 = load i64, ptr %t3111
  ret i64 %r3112
}
define i64 @rt_str_push_cstr(i64 %a85,i64 %a86) {
entry:
  %t3113 = alloca i64
  %t3114 = alloca i64
  %t3115 = alloca i64
  %t3117 = alloca i64
  %t3122 = alloca i64
  %t3124 = alloca i64
  %t3128 = alloca i64
  %t3131 = alloca i64
  %t3132 = alloca i64
  %t3137 = alloca i64
  %t3140 = alloca i64
  %t3144 = alloca i64
  %t3147 = alloca i64
  %t3150 = alloca i64
  %t3153 = alloca i64
  %t3156 = alloca i64
  %t3157 = alloca i64
  store i64 %a85, ptr %t3113
  store i64 %a86, ptr %t3114
  store i64 0, ptr %t3115
  %r3116 = load i64, ptr %t3115
  store i64 %r3116, ptr %t3117
  br label %L3118
L3118:
  %r3121 = load i64, ptr %t3114
  store i64 %r3121, ptr %t3122
  %r3123 = load i64, ptr %t3117
  store i64 %r3123, ptr %t3124
  %r3125 = load i64, ptr %t3122
  %r3126 = load i64, ptr %t3124
  %r3127 = call i64 @rt_wadd(i64 %r3125, i64 %r3126, i64 7)
  store i64 %r3127, ptr %t3128
  %r3129 = load i64, ptr %t3128
  %r3130 = call i64 @rt_peek8(i64 %r3129)
  store i64 %r3130, ptr %t3131
  store i64 0, ptr %t3132
  %r3133 = load i64, ptr %t3131
  %r3134 = load i64, ptr %t3132
  %r3135 = icmp ne i64 %r3133, %r3134
  %r3136 = zext i1 %r3135 to i64
  store i64 %r3136, ptr %t3137
  %r3138 = load i64, ptr %t3137
  %r3139 = icmp ne i64 %r3138, 0
  br i1 %r3139, label %L3119, label %L3120
L3119:
  store i64 1, ptr %t3140
  %r3141 = load i64, ptr %t3117
  %r3142 = load i64, ptr %t3140
  %r3143 = call i64 @rt_wadd(i64 %r3141, i64 %r3142, i64 7)
  store i64 %r3143, ptr %t3144
  %r3145 = load i64, ptr %t3144
  store i64 %r3145, ptr %t3117
  br label %L3118
L3120:
  %r3146 = load i64, ptr %t3113
  store i64 %r3146, ptr %t3147
  %r3148 = load i64, ptr %t3147
  %r3149 = load i64, ptr %t3114
  store i64 %r3149, ptr %t3150
  %r3151 = load i64, ptr %t3150
  %r3152 = load i64, ptr %t3117
  store i64 %r3152, ptr %t3153
  %r3154 = load i64, ptr %t3153
  %r3155 = call i64 @rt_s_append(i64 %r3148,i64 %r3151,i64 %r3154)
  store i64 %r3155, ptr %t3156
  store i64 0, ptr %t3157
  %r3158 = load i64, ptr %t3157
  ret i64 %r3158
}
define i64 @rt_push_digits(i64 %a87,i64 %a88) {
entry:
  %t3159 = alloca i64
  %t3160 = alloca i64
  %t3162 = alloca i64
  %t3163 = alloca i64
  %t3168 = alloca i64
  %t3176 = alloca i64
  %t3179 = alloca i64
  %t3180 = alloca i64
  %t3184 = alloca i64
  %t3187 = alloca i64
  %t3171 = alloca i64
  %t3189 = alloca i64
  %t3191 = alloca i64
  %t3193 = alloca i64
  %t3194 = alloca i64
  %t3198 = alloca i64
  %t3202 = alloca i64
  %t3205 = alloca i64
  store i64 %a87, ptr %t3159
  store i64 %a88, ptr %t3160
  %r3161 = load i64, ptr %t3160
  store i64 %r3161, ptr %t3162
  store i64 10, ptr %t3163
  %r3164 = load i64, ptr %t3162
  %r3165 = load i64, ptr %t3163
  %r3166 = icmp sge i64 %r3164, %r3165
  %r3167 = zext i1 %r3166 to i64
  store i64 %r3167, ptr %t3168
  %r3169 = load i64, ptr %t3168
  %r3170 = icmp ne i64 %r3169, 0
  store i64 zeroinitializer, ptr %t3171
  br i1 %r3170, label %L3172, label %L3174
L3172:
  %r3175 = load i64, ptr %t3159
  store i64 %r3175, ptr %t3176
  %r3177 = load i64, ptr %t3176
  %r3178 = load i64, ptr %t3160
  store i64 %r3178, ptr %t3179
  store i64 10, ptr %t3180
  %r3181 = load i64, ptr %t3179
  %r3182 = load i64, ptr %t3180
  %r3183 = call i64 @rt_wquotient(i64 %r3181, i64 %r3182, i64 7)
  store i64 %r3183, ptr %t3184
  %r3185 = load i64, ptr %t3184
  %r3186 = call i64 @rt_push_digits(i64 %r3177,i64 %r3185)
  store i64 %r3186, ptr %t3187
  store i64 0, ptr %t3171
  br label %L3174
L3174:
  %r3188 = load i64, ptr %t3159
  store i64 %r3188, ptr %t3189
  %r3190 = load i64, ptr %t3189
  store i64 48, ptr %t3191
  %r3192 = load i64, ptr %t3160
  store i64 %r3192, ptr %t3193
  store i64 10, ptr %t3194
  %r3195 = load i64, ptr %t3193
  %r3196 = load i64, ptr %t3194
  %r3197 = call i64 @rt_wremainder(i64 %r3195, i64 %r3196, i64 7)
  store i64 %r3197, ptr %t3198
  %r3199 = load i64, ptr %t3191
  %r3200 = load i64, ptr %t3198
  %r3201 = call i64 @rt_wadd(i64 %r3199, i64 %r3200, i64 7)
  store i64 %r3201, ptr %t3202
  %r3203 = load i64, ptr %t3202
  %r3204 = call i64 @rt_str_push_byte(i64 %r3190,i64 %r3203)
  store i64 %r3204, ptr %t3205
  ret i64 0
}
define i64 @rt_push_digits_neg(i64 %a89,i64 %a90) {
entry:
  %t3206 = alloca i64
  %t3207 = alloca i64
  %t3209 = alloca i64
  %t3210 = alloca i64
  %t3215 = alloca i64
  %t3223 = alloca i64
  %t3226 = alloca i64
  %t3227 = alloca i64
  %t3231 = alloca i64
  %t3234 = alloca i64
  %t3218 = alloca i64
  %t3236 = alloca i64
  %t3238 = alloca i64
  %t3240 = alloca i64
  %t3241 = alloca i64
  %t3245 = alloca i64
  %t3249 = alloca i64
  %t3252 = alloca i64
  store i64 %a89, ptr %t3206
  store i64 %a90, ptr %t3207
  %r3208 = load i64, ptr %t3207
  store i64 %r3208, ptr %t3209
  store i64 -10, ptr %t3210
  %r3211 = load i64, ptr %t3209
  %r3212 = load i64, ptr %t3210
  %r3213 = icmp sle i64 %r3211, %r3212
  %r3214 = zext i1 %r3213 to i64
  store i64 %r3214, ptr %t3215
  %r3216 = load i64, ptr %t3215
  %r3217 = icmp ne i64 %r3216, 0
  store i64 zeroinitializer, ptr %t3218
  br i1 %r3217, label %L3219, label %L3221
L3219:
  %r3222 = load i64, ptr %t3206
  store i64 %r3222, ptr %t3223
  %r3224 = load i64, ptr %t3223
  %r3225 = load i64, ptr %t3207
  store i64 %r3225, ptr %t3226
  store i64 10, ptr %t3227
  %r3228 = load i64, ptr %t3226
  %r3229 = load i64, ptr %t3227
  %r3230 = call i64 @rt_wquotient(i64 %r3228, i64 %r3229, i64 7)
  store i64 %r3230, ptr %t3231
  %r3232 = load i64, ptr %t3231
  %r3233 = call i64 @rt_push_digits_neg(i64 %r3224,i64 %r3232)
  store i64 %r3233, ptr %t3234
  store i64 0, ptr %t3218
  br label %L3221
L3221:
  %r3235 = load i64, ptr %t3206
  store i64 %r3235, ptr %t3236
  %r3237 = load i64, ptr %t3236
  store i64 48, ptr %t3238
  %r3239 = load i64, ptr %t3207
  store i64 %r3239, ptr %t3240
  store i64 10, ptr %t3241
  %r3242 = load i64, ptr %t3240
  %r3243 = load i64, ptr %t3241
  %r3244 = call i64 @rt_wremainder(i64 %r3242, i64 %r3243, i64 7)
  store i64 %r3244, ptr %t3245
  %r3246 = load i64, ptr %t3238
  %r3247 = load i64, ptr %t3245
  %r3248 = call i64 @rt_wsub(i64 %r3246, i64 %r3247, i64 7)
  store i64 %r3248, ptr %t3249
  %r3250 = load i64, ptr %t3249
  %r3251 = call i64 @rt_str_push_byte(i64 %r3237,i64 %r3250)
  store i64 %r3251, ptr %t3252
  ret i64 0
}
define i64 @rt_push_digits_unsigned(i64 %a91,i64 %a92) {
entry:
  %t3253 = alloca i64
  %t3254 = alloca i64
  %t3256 = alloca i64
  %t3257 = alloca i64
  %t3262 = alloca i64
  %t3270 = alloca i64
  %t3273 = alloca i64
  %t3276 = alloca i64
  %t3265 = alloca i64
  %t3279 = alloca i64
  %t3283 = alloca i64
  %t3285 = alloca i64
  %t3287 = alloca i64
  %t3291 = alloca i64
  %t3293 = alloca i64
  %t3295 = alloca i64
  %t3298 = alloca i64
  %t3301 = alloca i64
  %t3303 = alloca i64
  %t3305 = alloca i64
  %t3307 = alloca i64
  %t3311 = alloca i64
  %t3314 = alloca i64
  store i64 %a91, ptr %t3253
  store i64 %a92, ptr %t3254
  %r3255 = load i64, ptr %t3254
  store i64 %r3255, ptr %t3256
  store i64 0, ptr %t3257
  %r3258 = load i64, ptr %t3256
  %r3259 = load i64, ptr %t3257
  %r3260 = icmp sge i64 %r3258, %r3259
  %r3261 = zext i1 %r3260 to i64
  store i64 %r3261, ptr %t3262
  %r3263 = load i64, ptr %t3262
  %r3264 = icmp ne i64 %r3263, 0
  store i64 zeroinitializer, ptr %t3265
  br i1 %r3264, label %L3266, label %L3268
L3266:
  %r3269 = load i64, ptr %t3253
  store i64 %r3269, ptr %t3270
  %r3271 = load i64, ptr %t3270
  %r3272 = load i64, ptr %t3254
  store i64 %r3272, ptr %t3273
  %r3274 = load i64, ptr %t3273
  %r3275 = call i64 @rt_push_digits(i64 %r3271,i64 %r3274)
  store i64 %r3275, ptr %t3276
  ret i64 0
L3277:
  store i64 0, ptr %t3265
  br label %L3268
L3268:
  %r3278 = load i64, ptr %t3254
  store i64 %r3278, ptr %t3279
  %r3280 = load i64, ptr %t3279
  %r3281 = load i64, ptr %t3279
  %r3282 = call i64 @tr_udiv10(i64 %r3281)
  store i64 %r3282, ptr %t3283
  %r3284 = load i64, ptr %t3283
  store i64 %r3284, ptr %t3285
  %r3286 = load i64, ptr %t3254
  store i64 %r3286, ptr %t3287
  %r3288 = load i64, ptr %t3287
  %r3289 = load i64, ptr %t3287
  %r3290 = call i64 @tr_urem10(i64 %r3289)
  store i64 %r3290, ptr %t3291
  %r3292 = load i64, ptr %t3291
  store i64 %r3292, ptr %t3293
  %r3294 = load i64, ptr %t3253
  store i64 %r3294, ptr %t3295
  %r3296 = load i64, ptr %t3295
  %r3297 = load i64, ptr %t3285
  store i64 %r3297, ptr %t3298
  %r3299 = load i64, ptr %t3298
  %r3300 = call i64 @rt_push_digits(i64 %r3296,i64 %r3299)
  store i64 %r3300, ptr %t3301
  %r3302 = load i64, ptr %t3253
  store i64 %r3302, ptr %t3303
  %r3304 = load i64, ptr %t3303
  store i64 48, ptr %t3305
  %r3306 = load i64, ptr %t3293
  store i64 %r3306, ptr %t3307
  %r3308 = load i64, ptr %t3305
  %r3309 = load i64, ptr %t3307
  %r3310 = call i64 @rt_wadd(i64 %r3308, i64 %r3309, i64 7)
  store i64 %r3310, ptr %t3311
  %r3312 = load i64, ptr %t3311
  %r3313 = call i64 @rt_str_push_byte(i64 %r3304,i64 %r3312)
  store i64 %r3313, ptr %t3314
  ret i64 0
}
define i64 @rt_push_float(i64 %a93,i64 %a94,i64 %a95) {
entry:
  %t3315 = alloca i64
  %t3316 = alloca i64
  %t3317 = alloca i64
  %t3319 = alloca i64
  %t3321 = alloca i64
  %t3323 = alloca i64
  %t3324 = alloca i64
  %t3329 = alloca i64
  %t3337 = alloca i64
  %t3341 = alloca i64
  %t3332 = alloca i64
  %t3344 = alloca i64
  %t3348 = alloca i64
  %t3350 = alloca i64
  %t3352 = alloca i64
  %t3353 = alloca i64
  %t3358 = alloca i64
  %t3366 = alloca i64
  %t3368 = alloca i64
  %t3371 = alloca i64
  %t3373 = alloca i64
  %t3375 = alloca i64
  %t3378 = alloca i64
  %t3380 = alloca i64
  %t3382 = alloca i64
  %t3385 = alloca i64
  %t3361 = alloca i64
  %t3388 = alloca i64
  %t3389 = alloca i64
  %t3394 = alloca i64
  %t3402 = alloca i64
  %t3404 = alloca i64
  %t3407 = alloca i64
  %t3397 = alloca i64
  %t3409 = alloca i64
  %t3410 = alloca i64
  %t3415 = alloca i64
  %t3423 = alloca i64
  %t3425 = alloca i64
  %t3428 = alloca i64
  %t3430 = alloca i64
  %t3432 = alloca i64
  %t3435 = alloca i64
  %t3437 = alloca i64
  %t3439 = alloca i64
  %t3442 = alloca i64
  %t3418 = alloca i64
  %t3444 = alloca i64
  %t3446 = alloca i64
  %t3449 = alloca i64
  %t3451 = alloca i64
  %t3452 = alloca i64
  %t3454 = alloca i64
  %t3455 = alloca i64
  %t3457 = alloca i64
  %t3462 = alloca i64
  %t3466 = alloca i64
  %t3468 = alloca i64
  %t3471 = alloca i64
  %t3474 = alloca i64
  %t3481 = alloca i64
  %t3483 = alloca i64
  %t3487 = alloca i64
  %t3489 = alloca i64
  %t3491 = alloca i64
  %t3494 = alloca i64
  %t3497 = alloca i64
  %t3503 = alloca i64
  %t3505 = alloca i64
  %t3507 = alloca i64
  %t3508 = alloca i64
  %t3513 = alloca i64
  %t3515 = alloca i64
  %t3521 = alloca i64
  %t3522 = alloca i64
  %t3527 = alloca i64
  %t3535 = alloca i64
  %t3537 = alloca i64
  %t3541 = alloca i64
  %t3531 = alloca i64
  %t3544 = alloca i64
  %t3547 = alloca i64
  %t3550 = alloca i64
  %t3552 = alloca i64
  store i64 %a93, ptr %t3315
  store i64 %a94, ptr %t3316
  store i64 %a95, ptr %t3317
  %r3318 = load i64, ptr %t3316
  store i64 %r3318, ptr %t3319
  %r3320 = load i64, ptr %t3319
  store i64 %r3320, ptr %t3321
  %r3322 = load i64, ptr %t3317
  store i64 %r3322, ptr %t3323
  store i64 0, ptr %t3324
  %r3325 = load i64, ptr %t3323
  %r3326 = load i64, ptr %t3324
  %r3327 = icmp ne i64 %r3325, %r3326
  %r3328 = zext i1 %r3327 to i64
  store i64 %r3328, ptr %t3329
  %r3330 = load i64, ptr %t3329
  %r3331 = icmp ne i64 %r3330, 0
  store i64 zeroinitializer, ptr %t3332
  br i1 %r3331, label %L3333, label %L3335
L3333:
  %r3336 = load i64, ptr %t3316
  store i64 %r3336, ptr %t3337
  %r3338 = load i64, ptr %t3337
  %r3339 = load i64, ptr %t3337
  %r3340 = call i64 @tr_fwiden(i64 %r3339)
  store i64 %r3340, ptr %t3341
  %r3342 = load i64, ptr %t3341
  store i64 %r3342, ptr %t3321
  store i64 0, ptr %t3332
  br label %L3335
L3335:
  %r3343 = load i64, ptr %t3321
  store i64 %r3343, ptr %t3344
  %r3345 = load i64, ptr %t3344
  %r3346 = load i64, ptr %t3344
  %r3347 = call i64 @tr_fclass(i64 %r3346)
  store i64 %r3347, ptr %t3348
  %r3349 = load i64, ptr %t3348
  store i64 %r3349, ptr %t3350
  %r3351 = load i64, ptr %t3350
  store i64 %r3351, ptr %t3352
  store i64 1, ptr %t3353
  %r3354 = load i64, ptr %t3352
  %r3355 = load i64, ptr %t3353
  %r3356 = icmp eq i64 %r3354, %r3355
  %r3357 = zext i1 %r3356 to i64
  store i64 %r3357, ptr %t3358
  %r3359 = load i64, ptr %t3358
  %r3360 = icmp ne i64 %r3359, 0
  store i64 zeroinitializer, ptr %t3361
  br i1 %r3360, label %L3362, label %L3364
L3362:
  %r3365 = load i64, ptr %t3315
  store i64 %r3365, ptr %t3366
  %r3367 = load i64, ptr %t3366
  store i64 78, ptr %t3368
  %r3369 = load i64, ptr %t3368
  %r3370 = call i64 @rt_str_push_byte(i64 %r3367,i64 %r3369)
  store i64 %r3370, ptr %t3371
  %r3372 = load i64, ptr %t3315
  store i64 %r3372, ptr %t3373
  %r3374 = load i64, ptr %t3373
  store i64 97, ptr %t3375
  %r3376 = load i64, ptr %t3375
  %r3377 = call i64 @rt_str_push_byte(i64 %r3374,i64 %r3376)
  store i64 %r3377, ptr %t3378
  %r3379 = load i64, ptr %t3315
  store i64 %r3379, ptr %t3380
  %r3381 = load i64, ptr %t3380
  store i64 78, ptr %t3382
  %r3383 = load i64, ptr %t3382
  %r3384 = call i64 @rt_str_push_byte(i64 %r3381,i64 %r3383)
  store i64 %r3384, ptr %t3385
  ret i64 0
L3386:
  store i64 0, ptr %t3361
  br label %L3364
L3364:
  %r3387 = load i64, ptr %t3350
  store i64 %r3387, ptr %t3388
  store i64 3, ptr %t3389
  %r3390 = load i64, ptr %t3388
  %r3391 = load i64, ptr %t3389
  %r3392 = icmp eq i64 %r3390, %r3391
  %r3393 = zext i1 %r3392 to i64
  store i64 %r3393, ptr %t3394
  %r3395 = load i64, ptr %t3394
  %r3396 = icmp ne i64 %r3395, 0
  store i64 zeroinitializer, ptr %t3397
  br i1 %r3396, label %L3398, label %L3400
L3398:
  %r3401 = load i64, ptr %t3315
  store i64 %r3401, ptr %t3402
  %r3403 = load i64, ptr %t3402
  store i64 45, ptr %t3404
  %r3405 = load i64, ptr %t3404
  %r3406 = call i64 @rt_str_push_byte(i64 %r3403,i64 %r3405)
  store i64 %r3406, ptr %t3407
  store i64 0, ptr %t3397
  br label %L3400
L3400:
  %r3408 = load i64, ptr %t3350
  store i64 %r3408, ptr %t3409
  store i64 2, ptr %t3410
  %r3411 = load i64, ptr %t3409
  %r3412 = load i64, ptr %t3410
  %r3413 = icmp sge i64 %r3411, %r3412
  %r3414 = zext i1 %r3413 to i64
  store i64 %r3414, ptr %t3415
  %r3416 = load i64, ptr %t3415
  %r3417 = icmp ne i64 %r3416, 0
  store i64 zeroinitializer, ptr %t3418
  br i1 %r3417, label %L3419, label %L3421
L3419:
  %r3422 = load i64, ptr %t3315
  store i64 %r3422, ptr %t3423
  %r3424 = load i64, ptr %t3423
  store i64 105, ptr %t3425
  %r3426 = load i64, ptr %t3425
  %r3427 = call i64 @rt_str_push_byte(i64 %r3424,i64 %r3426)
  store i64 %r3427, ptr %t3428
  %r3429 = load i64, ptr %t3315
  store i64 %r3429, ptr %t3430
  %r3431 = load i64, ptr %t3430
  store i64 110, ptr %t3432
  %r3433 = load i64, ptr %t3432
  %r3434 = call i64 @rt_str_push_byte(i64 %r3431,i64 %r3433)
  store i64 %r3434, ptr %t3435
  %r3436 = load i64, ptr %t3315
  store i64 %r3436, ptr %t3437
  %r3438 = load i64, ptr %t3437
  store i64 102, ptr %t3439
  %r3440 = load i64, ptr %t3439
  %r3441 = call i64 @rt_str_push_byte(i64 %r3438,i64 %r3440)
  store i64 %r3441, ptr %t3442
  ret i64 0
L3443:
  store i64 0, ptr %t3418
  br label %L3421
L3421:
  store i64 0, ptr %t3444
  %r3445 = load i64, ptr %t3444
  store i64 48, ptr %t3446
  %r3447 = load i64, ptr %t3446
  %r3448 = call i64 @rt_resize(i64 %r3445,i64 %r3447)
  store i64 %r3448, ptr %t3449
  %r3450 = load i64, ptr %t3449
  store i64 %r3450, ptr %t3451
  store i64 1, ptr %t3452
  %r3453 = load i64, ptr %t3452
  store i64 %r3453, ptr %t3454
  store i64 1, ptr %t3455
  %r3456 = load i64, ptr %t3455
  store i64 %r3456, ptr %t3457
  br label %L3458
L3458:
  %r3461 = load i64, ptr %t3457
  store i64 %r3461, ptr %t3462
  %r3463 = load i64, ptr %t3462
  %r3464 = icmp ne i64 %r3463, 0
  br i1 %r3464, label %L3459, label %L3460
L3459:
  %r3465 = load i64, ptr %t3451
  store i64 %r3465, ptr %t3466
  %r3467 = load i64, ptr %t3466
  store i64 48, ptr %t3468
  %r3469 = load i64, ptr %t3468
  %r3470 = load i64, ptr %t3454
  store i64 %r3470, ptr %t3471
  %r3472 = load i64, ptr %t3471
  %r3473 = load i64, ptr %t3321
  store i64 %r3473, ptr %t3474
  %r3475 = load i64, ptr %t3474
  %r3476 = load i64, ptr %t3466
  %r3477 = load i64, ptr %t3468
  %r3478 = load i64, ptr %t3471
  %r3479 = load i64, ptr %t3474
  %r3480 = call i64 @tr_fmt_g(i64 %r3476, i64 %r3477, i64 %r3478, i64 %r3479)
  store i64 %r3480, ptr %t3481
  %r3482 = load i64, ptr %t3451
  store i64 %r3482, ptr %t3483
  %r3484 = load i64, ptr %t3483
  %r3485 = load i64, ptr %t3483
  %r3486 = call i64 @tr_strtod(i64 %r3485)
  store i64 %r3486, ptr %t3487
  %r3488 = load i64, ptr %t3487
  store i64 %r3488, ptr %t3489
  %r3490 = load i64, ptr %t3489
  store i64 %r3490, ptr %t3491
  %r3492 = load i64, ptr %t3491
  %r3493 = load i64, ptr %t3321
  store i64 %r3493, ptr %t3494
  %r3495 = load i64, ptr %t3494
  %r3496 = load i64, ptr %t3317
  store i64 %r3496, ptr %t3497
  %r3498 = load i64, ptr %t3497
  %r3499 = load i64, ptr %t3491
  %r3500 = load i64, ptr %t3494
  %r3501 = load i64, ptr %t3497
  %r3502 = call i64 @tr_fsame(i64 %r3499, i64 %r3500, i64 %r3501)
  store i64 %r3502, ptr %t3503
  %r3504 = load i64, ptr %t3503
  store i64 %r3504, ptr %t3505
  %r3506 = load i64, ptr %t3505
  store i64 %r3506, ptr %t3507
  store i64 0, ptr %t3508
  %r3509 = load i64, ptr %t3507
  %r3510 = load i64, ptr %t3508
  %r3511 = icmp ne i64 %r3509, %r3510
  %r3512 = zext i1 %r3511 to i64
  store i64 %r3512, ptr %t3513
  %r3514 = load i64, ptr %t3513
  store i64 %r3514, ptr %t3515
  %r3516 = load i64, ptr %t3515
  %r3517 = icmp ne i64 %r3516, 0
  br i1 %r3517, label %L3519, label %L3518
L3518:
  %r3520 = load i64, ptr %t3454
  store i64 %r3520, ptr %t3521
  store i64 17, ptr %t3522
  %r3523 = load i64, ptr %t3521
  %r3524 = load i64, ptr %t3522
  %r3525 = icmp sge i64 %r3523, %r3524
  %r3526 = zext i1 %r3525 to i64
  store i64 %r3526, ptr %t3527
  %r3528 = load i64, ptr %t3527
  store i64 %r3528, ptr %t3515
  br label %L3519
L3519:
  %r3529 = load i64, ptr %t3515
  %r3530 = icmp ne i64 %r3529, 0
  store i64 zeroinitializer, ptr %t3531
  br i1 %r3530, label %L3532, label %L3533
L3532:
  store i64 0, ptr %t3535
  %r3536 = load i64, ptr %t3535
  store i64 %r3536, ptr %t3457
  store i64 0, ptr %t3531
  br label %L3534
L3533:
  store i64 1, ptr %t3537
  %r3538 = load i64, ptr %t3454
  %r3539 = load i64, ptr %t3537
  %r3540 = call i64 @rt_wadd(i64 %r3538, i64 %r3539, i64 7)
  store i64 %r3540, ptr %t3541
  %r3542 = load i64, ptr %t3541
  store i64 %r3542, ptr %t3454
  store i64 0, ptr %t3531
  br label %L3534
L3534:
  br label %L3458
L3460:
  %r3543 = load i64, ptr %t3315
  store i64 %r3543, ptr %t3544
  %r3545 = load i64, ptr %t3544
  %r3546 = load i64, ptr %t3451
  store i64 %r3546, ptr %t3547
  %r3548 = load i64, ptr %t3547
  %r3549 = call i64 @rt_str_push_cstr(i64 %r3545,i64 %r3548)
  store i64 %r3549, ptr %t3550
  %r3551 = load i64, ptr %t3451
  store i64 %r3551, ptr %t3552
  %r3553 = load i64, ptr %t3552
  %r3554 = load i64, ptr %t3552
  call void @free(i64 %r3554)
  ret i64 0
}
define i64 @rt_str_push_value(i64 %a96,i64 %a97,i64 %a98) {
entry:
  %t3555 = alloca i64
  %t3556 = alloca i64
  %t3557 = alloca i64
  %t3559 = alloca i64
  %t3560 = alloca i64
  %t3565 = alloca i64
  %t3573 = alloca i64
  %t3576 = alloca i64
  %t3579 = alloca i64
  %t3568 = alloca i64
  %t3583 = alloca i64
  %t3584 = alloca i64
  %t3589 = alloca i64
  %t3597 = alloca i64
  %t3600 = alloca i64
  %t3603 = alloca i64
  %t3592 = alloca i64
  %t3607 = alloca i64
  %t3608 = alloca i64
  %t3613 = alloca i64
  %t3621 = alloca i64
  %t3622 = alloca i64
  %t3627 = alloca i64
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
  %t3684 = alloca i64
  %t3686 = alloca i64
  %t3689 = alloca i64
  %t3691 = alloca i64
  %t3693 = alloca i64
  %t3696 = alloca i64
  %t3630 = alloca i64
  %t3697 = alloca i64
  %t3616 = alloca i64
  %t3701 = alloca i64
  %t3702 = alloca i64
  %t3707 = alloca i64
  %t3715 = alloca i64
  %t3718 = alloca i64
  %t3721 = alloca i64
  %t3722 = alloca i64
  %t3710 = alloca i64
  %t3726 = alloca i64
  %t3727 = alloca i64
  %t3732 = alloca i64
  %t3740 = alloca i64
  %t3743 = alloca i64
  %t3745 = alloca i64
  %t3748 = alloca i64
  %t3749 = alloca i64
  %t3735 = alloca i64
  %t3753 = alloca i64
  %t3754 = alloca i64
  %t3759 = alloca i64
  %t3767 = alloca i64
  %t3770 = alloca i64
  %t3772 = alloca i64
  %t3775 = alloca i64
  %t3776 = alloca i64
  %t3762 = alloca i64
  %t3780 = alloca i64
  %t3781 = alloca i64
  %t3786 = alloca i64
  %t3794 = alloca i64
  %t3796 = alloca i64
  %t3799 = alloca i64
  %t3801 = alloca i64
  %t3804 = alloca i64
  %t3807 = alloca i64
  %t3808 = alloca i64
  %t3789 = alloca i64
  %t3812 = alloca i64
  %t3815 = alloca i64
  %t3818 = alloca i64
  %t3819 = alloca i64
  store i64 %a96, ptr %t3555
  store i64 %a97, ptr %t3556
  store i64 %a98, ptr %t3557
  %r3558 = load i64, ptr %t3556
  store i64 %r3558, ptr %t3559
  store i64 3, ptr %t3560
  %r3561 = load i64, ptr %t3559
  %r3562 = load i64, ptr %t3560
  %r3563 = icmp eq i64 %r3561, %r3562
  %r3564 = zext i1 %r3563 to i64
  store i64 %r3564, ptr %t3565
  %r3566 = load i64, ptr %t3565
  %r3567 = icmp ne i64 %r3566, 0
  store i64 zeroinitializer, ptr %t3568
  br i1 %r3567, label %L3569, label %L3571
L3569:
  %r3572 = load i64, ptr %t3555
  store i64 %r3572, ptr %t3573
  %r3574 = load i64, ptr %t3573
  %r3575 = load i64, ptr %t3557
  store i64 %r3575, ptr %t3576
  %r3577 = load i64, ptr %t3576
  %r3578 = call i64 @rt_str_push_handle(i64 %r3574,i64 %r3577)
  store i64 %r3578, ptr %t3579
  %r3580 = load i64, ptr %t3579
  ret i64 %r3580
L3581:
  store i64 0, ptr %t3568
  br label %L3571
L3571:
  %r3582 = load i64, ptr %t3556
  store i64 %r3582, ptr %t3583
  store i64 2, ptr %t3584
  %r3585 = load i64, ptr %t3583
  %r3586 = load i64, ptr %t3584
  %r3587 = icmp eq i64 %r3585, %r3586
  %r3588 = zext i1 %r3587 to i64
  store i64 %r3588, ptr %t3589
  %r3590 = load i64, ptr %t3589
  %r3591 = icmp ne i64 %r3590, 0
  store i64 zeroinitializer, ptr %t3592
  br i1 %r3591, label %L3593, label %L3595
L3593:
  %r3596 = load i64, ptr %t3555
  store i64 %r3596, ptr %t3597
  %r3598 = load i64, ptr %t3597
  %r3599 = load i64, ptr %t3557
  store i64 %r3599, ptr %t3600
  %r3601 = load i64, ptr %t3600
  %r3602 = call i64 @rt_str_push_char(i64 %r3598,i64 %r3601)
  store i64 %r3602, ptr %t3603
  %r3604 = load i64, ptr %t3603
  ret i64 %r3604
L3605:
  store i64 0, ptr %t3592
  br label %L3595
L3595:
  %r3606 = load i64, ptr %t3556
  store i64 %r3606, ptr %t3607
  store i64 1, ptr %t3608
  %r3609 = load i64, ptr %t3607
  %r3610 = load i64, ptr %t3608
  %r3611 = icmp eq i64 %r3609, %r3610
  %r3612 = zext i1 %r3611 to i64
  store i64 %r3612, ptr %t3613
  %r3614 = load i64, ptr %t3613
  %r3615 = icmp ne i64 %r3614, 0
  store i64 zeroinitializer, ptr %t3616
  br i1 %r3615, label %L3617, label %L3619
L3617:
  %r3620 = load i64, ptr %t3557
  store i64 %r3620, ptr %t3621
  store i64 0, ptr %t3622
  %r3623 = load i64, ptr %t3621
  %r3624 = load i64, ptr %t3622
  %r3625 = icmp ne i64 %r3623, %r3624
  %r3626 = zext i1 %r3625 to i64
  store i64 %r3626, ptr %t3627
  %r3628 = load i64, ptr %t3627
  %r3629 = icmp ne i64 %r3628, 0
  store i64 zeroinitializer, ptr %t3630
  br i1 %r3629, label %L3631, label %L3632
L3631:
  %r3634 = load i64, ptr %t3555
  store i64 %r3634, ptr %t3635
  %r3636 = load i64, ptr %t3635
  store i64 116, ptr %t3637
  %r3638 = load i64, ptr %t3637
  %r3639 = call i64 @rt_str_push_byte(i64 %r3636,i64 %r3638)
  store i64 %r3639, ptr %t3640
  %r3641 = load i64, ptr %t3555
  store i64 %r3641, ptr %t3642
  %r3643 = load i64, ptr %t3642
  store i64 114, ptr %t3644
  %r3645 = load i64, ptr %t3644
  %r3646 = call i64 @rt_str_push_byte(i64 %r3643,i64 %r3645)
  store i64 %r3646, ptr %t3647
  %r3648 = load i64, ptr %t3555
  store i64 %r3648, ptr %t3649
  %r3650 = load i64, ptr %t3649
  store i64 117, ptr %t3651
  %r3652 = load i64, ptr %t3651
  %r3653 = call i64 @rt_str_push_byte(i64 %r3650,i64 %r3652)
  store i64 %r3653, ptr %t3654
  %r3655 = load i64, ptr %t3555
  store i64 %r3655, ptr %t3656
  %r3657 = load i64, ptr %t3656
  store i64 101, ptr %t3658
  %r3659 = load i64, ptr %t3658
  %r3660 = call i64 @rt_str_push_byte(i64 %r3657,i64 %r3659)
  store i64 %r3660, ptr %t3661
  store i64 0, ptr %t3630
  br label %L3633
L3632:
  %r3662 = load i64, ptr %t3555
  store i64 %r3662, ptr %t3663
  %r3664 = load i64, ptr %t3663
  store i64 102, ptr %t3665
  %r3666 = load i64, ptr %t3665
  %r3667 = call i64 @rt_str_push_byte(i64 %r3664,i64 %r3666)
  store i64 %r3667, ptr %t3668
  %r3669 = load i64, ptr %t3555
  store i64 %r3669, ptr %t3670
  %r3671 = load i64, ptr %t3670
  store i64 97, ptr %t3672
  %r3673 = load i64, ptr %t3672
  %r3674 = call i64 @rt_str_push_byte(i64 %r3671,i64 %r3673)
  store i64 %r3674, ptr %t3675
  %r3676 = load i64, ptr %t3555
  store i64 %r3676, ptr %t3677
  %r3678 = load i64, ptr %t3677
  store i64 108, ptr %t3679
  %r3680 = load i64, ptr %t3679
  %r3681 = call i64 @rt_str_push_byte(i64 %r3678,i64 %r3680)
  store i64 %r3681, ptr %t3682
  %r3683 = load i64, ptr %t3555
  store i64 %r3683, ptr %t3684
  %r3685 = load i64, ptr %t3684
  store i64 115, ptr %t3686
  %r3687 = load i64, ptr %t3686
  %r3688 = call i64 @rt_str_push_byte(i64 %r3685,i64 %r3687)
  store i64 %r3688, ptr %t3689
  %r3690 = load i64, ptr %t3555
  store i64 %r3690, ptr %t3691
  %r3692 = load i64, ptr %t3691
  store i64 101, ptr %t3693
  %r3694 = load i64, ptr %t3693
  %r3695 = call i64 @rt_str_push_byte(i64 %r3692,i64 %r3694)
  store i64 %r3695, ptr %t3696
  store i64 0, ptr %t3630
  br label %L3633
L3633:
  store i64 0, ptr %t3697
  %r3698 = load i64, ptr %t3697
  ret i64 %r3698
L3699:
  store i64 0, ptr %t3616
  br label %L3619
L3619:
  %r3700 = load i64, ptr %t3556
  store i64 %r3700, ptr %t3701
  store i64 111, ptr %t3702
  %r3703 = load i64, ptr %t3701
  %r3704 = load i64, ptr %t3702
  %r3705 = icmp eq i64 %r3703, %r3704
  %r3706 = zext i1 %r3705 to i64
  store i64 %r3706, ptr %t3707
  %r3708 = load i64, ptr %t3707
  %r3709 = icmp ne i64 %r3708, 0
  store i64 zeroinitializer, ptr %t3710
  br i1 %r3709, label %L3711, label %L3713
L3711:
  %r3714 = load i64, ptr %t3555
  store i64 %r3714, ptr %t3715
  %r3716 = load i64, ptr %t3715
  %r3717 = load i64, ptr %t3557
  store i64 %r3717, ptr %t3718
  %r3719 = load i64, ptr %t3718
  %r3720 = call i64 @rt_push_digits_unsigned(i64 %r3716,i64 %r3719)
  store i64 %r3720, ptr %t3721
  store i64 0, ptr %t3722
  %r3723 = load i64, ptr %t3722
  ret i64 %r3723
L3724:
  store i64 0, ptr %t3710
  br label %L3713
L3713:
  %r3725 = load i64, ptr %t3556
  store i64 %r3725, ptr %t3726
  store i64 112, ptr %t3727
  %r3728 = load i64, ptr %t3726
  %r3729 = load i64, ptr %t3727
  %r3730 = icmp eq i64 %r3728, %r3729
  %r3731 = zext i1 %r3730 to i64
  store i64 %r3731, ptr %t3732
  %r3733 = load i64, ptr %t3732
  %r3734 = icmp ne i64 %r3733, 0
  store i64 zeroinitializer, ptr %t3735
  br i1 %r3734, label %L3736, label %L3738
L3736:
  %r3739 = load i64, ptr %t3555
  store i64 %r3739, ptr %t3740
  %r3741 = load i64, ptr %t3740
  %r3742 = load i64, ptr %t3557
  store i64 %r3742, ptr %t3743
  %r3744 = load i64, ptr %t3743
  store i64 1, ptr %t3745
  %r3746 = load i64, ptr %t3745
  %r3747 = call i64 @rt_push_float(i64 %r3741,i64 %r3744,i64 %r3746)
  store i64 %r3747, ptr %t3748
  store i64 0, ptr %t3749
  %r3750 = load i64, ptr %t3749
  ret i64 %r3750
L3751:
  store i64 0, ptr %t3735
  br label %L3738
L3738:
  %r3752 = load i64, ptr %t3556
  store i64 %r3752, ptr %t3753
  store i64 113, ptr %t3754
  %r3755 = load i64, ptr %t3753
  %r3756 = load i64, ptr %t3754
  %r3757 = icmp eq i64 %r3755, %r3756
  %r3758 = zext i1 %r3757 to i64
  store i64 %r3758, ptr %t3759
  %r3760 = load i64, ptr %t3759
  %r3761 = icmp ne i64 %r3760, 0
  store i64 zeroinitializer, ptr %t3762
  br i1 %r3761, label %L3763, label %L3765
L3763:
  %r3766 = load i64, ptr %t3555
  store i64 %r3766, ptr %t3767
  %r3768 = load i64, ptr %t3767
  %r3769 = load i64, ptr %t3557
  store i64 %r3769, ptr %t3770
  %r3771 = load i64, ptr %t3770
  store i64 0, ptr %t3772
  %r3773 = load i64, ptr %t3772
  %r3774 = call i64 @rt_push_float(i64 %r3768,i64 %r3771,i64 %r3773)
  store i64 %r3774, ptr %t3775
  store i64 0, ptr %t3776
  %r3777 = load i64, ptr %t3776
  ret i64 %r3777
L3778:
  store i64 0, ptr %t3762
  br label %L3765
L3765:
  %r3779 = load i64, ptr %t3557
  store i64 %r3779, ptr %t3780
  store i64 0, ptr %t3781
  %r3782 = load i64, ptr %t3780
  %r3783 = load i64, ptr %t3781
  %r3784 = icmp slt i64 %r3782, %r3783
  %r3785 = zext i1 %r3784 to i64
  store i64 %r3785, ptr %t3786
  %r3787 = load i64, ptr %t3786
  %r3788 = icmp ne i64 %r3787, 0
  store i64 zeroinitializer, ptr %t3789
  br i1 %r3788, label %L3790, label %L3792
L3790:
  %r3793 = load i64, ptr %t3555
  store i64 %r3793, ptr %t3794
  %r3795 = load i64, ptr %t3794
  store i64 45, ptr %t3796
  %r3797 = load i64, ptr %t3796
  %r3798 = call i64 @rt_str_push_byte(i64 %r3795,i64 %r3797)
  store i64 %r3798, ptr %t3799
  %r3800 = load i64, ptr %t3555
  store i64 %r3800, ptr %t3801
  %r3802 = load i64, ptr %t3801
  %r3803 = load i64, ptr %t3557
  store i64 %r3803, ptr %t3804
  %r3805 = load i64, ptr %t3804
  %r3806 = call i64 @rt_push_digits_neg(i64 %r3802,i64 %r3805)
  store i64 %r3806, ptr %t3807
  store i64 0, ptr %t3808
  %r3809 = load i64, ptr %t3808
  ret i64 %r3809
L3810:
  store i64 0, ptr %t3789
  br label %L3792
L3792:
  %r3811 = load i64, ptr %t3555
  store i64 %r3811, ptr %t3812
  %r3813 = load i64, ptr %t3812
  %r3814 = load i64, ptr %t3557
  store i64 %r3814, ptr %t3815
  %r3816 = load i64, ptr %t3815
  %r3817 = call i64 @rt_push_digits(i64 %r3813,i64 %r3816)
  store i64 %r3817, ptr %t3818
  store i64 0, ptr %t3819
  %r3820 = load i64, ptr %t3819
  ret i64 %r3820
}
define i64 @rt_str_equal(i64 %a99,i64 %a100) {
entry:
  %t3821 = alloca i64
  %t3822 = alloca i64
  %t3824 = alloca i64
  %t3827 = alloca i64
  %t3829 = alloca i64
  %t3831 = alloca i64
  %t3834 = alloca i64
  %t3836 = alloca i64
  %t3838 = alloca i64
  %t3841 = alloca i64
  %t3843 = alloca i64
  %t3845 = alloca i64
  %t3847 = alloca i64
  %t3850 = alloca i64
  %t3855 = alloca i64
  %t3862 = alloca i64
  %t3858 = alloca i64
  %t3866 = alloca i64
  %t3867 = alloca i64
  %t3872 = alloca i64
  %t3879 = alloca i64
  %t3875 = alloca i64
  %t3883 = alloca i64
  %t3884 = alloca i64
  %t3888 = alloca i64
  %t3891 = alloca i64
  %t3894 = alloca i64
  %t3895 = alloca i64
  %t3899 = alloca i64
  %t3902 = alloca i64
  %t3905 = alloca i64
  %t3912 = alloca i64
  %t3914 = alloca i64
  %t3916 = alloca i64
  %t3917 = alloca i64
  %t3922 = alloca i64
  %t3929 = alloca i64
  %t3925 = alloca i64
  %t3932 = alloca i64
  store i64 %a99, ptr %t3821
  store i64 %a100, ptr %t3822
  %r3823 = load i64, ptr %t3821
  store i64 %r3823, ptr %t3824
  %r3825 = load i64, ptr %t3824
  %r3826 = call i64 @rt_sv_obj(i64 %r3825)
  store i64 %r3826, ptr %t3827
  %r3828 = load i64, ptr %t3827
  store i64 %r3828, ptr %t3829
  %r3830 = load i64, ptr %t3822
  store i64 %r3830, ptr %t3831
  %r3832 = load i64, ptr %t3831
  %r3833 = call i64 @rt_sv_obj(i64 %r3832)
  store i64 %r3833, ptr %t3834
  %r3835 = load i64, ptr %t3834
  store i64 %r3835, ptr %t3836
  %r3837 = load i64, ptr %t3829
  store i64 %r3837, ptr %t3838
  %r3839 = load i64, ptr %t3838
  %r3840 = call i64 @rt_peek(i64 %r3839)
  store i64 %r3840, ptr %t3841
  %r3842 = load i64, ptr %t3841
  store i64 %r3842, ptr %t3843
  %r3844 = load i64, ptr %t3843
  store i64 %r3844, ptr %t3845
  %r3846 = load i64, ptr %t3836
  store i64 %r3846, ptr %t3847
  %r3848 = load i64, ptr %t3847
  %r3849 = call i64 @rt_peek(i64 %r3848)
  store i64 %r3849, ptr %t3850
  %r3851 = load i64, ptr %t3845
  %r3852 = load i64, ptr %t3850
  %r3853 = icmp ne i64 %r3851, %r3852
  %r3854 = zext i1 %r3853 to i64
  store i64 %r3854, ptr %t3855
  %r3856 = load i64, ptr %t3855
  %r3857 = icmp ne i64 %r3856, 0
  store i64 zeroinitializer, ptr %t3858
  br i1 %r3857, label %L3859, label %L3861
L3859:
  store i64 0, ptr %t3862
  %r3863 = load i64, ptr %t3862
  ret i64 %r3863
L3864:
  store i64 0, ptr %t3858
  br label %L3861
L3861:
  %r3865 = load i64, ptr %t3843
  store i64 %r3865, ptr %t3866
  store i64 0, ptr %t3867
  %r3868 = load i64, ptr %t3866
  %r3869 = load i64, ptr %t3867
  %r3870 = icmp eq i64 %r3868, %r3869
  %r3871 = zext i1 %r3870 to i64
  store i64 %r3871, ptr %t3872
  %r3873 = load i64, ptr %t3872
  %r3874 = icmp ne i64 %r3873, 0
  store i64 zeroinitializer, ptr %t3875
  br i1 %r3874, label %L3876, label %L3878
L3876:
  store i64 1, ptr %t3879
  %r3880 = load i64, ptr %t3879
  ret i64 %r3880
L3881:
  store i64 0, ptr %t3875
  br label %L3878
L3878:
  %r3882 = load i64, ptr %t3829
  store i64 %r3882, ptr %t3883
  store i64 16, ptr %t3884
  %r3885 = load i64, ptr %t3883
  %r3886 = load i64, ptr %t3884
  %r3887 = call i64 @rt_wadd(i64 %r3885, i64 %r3886, i64 7)
  store i64 %r3887, ptr %t3888
  %r3889 = load i64, ptr %t3888
  %r3890 = call i64 @rt_peek(i64 %r3889)
  store i64 %r3890, ptr %t3891
  %r3892 = load i64, ptr %t3891
  %r3893 = load i64, ptr %t3836
  store i64 %r3893, ptr %t3894
  store i64 16, ptr %t3895
  %r3896 = load i64, ptr %t3894
  %r3897 = load i64, ptr %t3895
  %r3898 = call i64 @rt_wadd(i64 %r3896, i64 %r3897, i64 7)
  store i64 %r3898, ptr %t3899
  %r3900 = load i64, ptr %t3899
  %r3901 = call i64 @rt_peek(i64 %r3900)
  store i64 %r3901, ptr %t3902
  %r3903 = load i64, ptr %t3902
  %r3904 = load i64, ptr %t3843
  store i64 %r3904, ptr %t3905
  %r3906 = load i64, ptr %t3905
  %r3907 = load i64, ptr %t3891
  %r3908 = load i64, ptr %t3902
  %r3909 = load i64, ptr %t3905
  %r3910 = call i32 @memcmp(i64 %r3907, i64 %r3908, i64 %r3909)
  %r3911 = sext i32 %r3910 to i64
  store i64 %r3911, ptr %t3912
  %r3913 = load i64, ptr %t3912
  store i64 %r3913, ptr %t3914
  %r3915 = load i64, ptr %t3914
  store i64 %r3915, ptr %t3916
  store i64 0, ptr %t3917
  %r3918 = load i64, ptr %t3916
  %r3919 = load i64, ptr %t3917
  %r3920 = icmp eq i64 %r3918, %r3919
  %r3921 = zext i1 %r3920 to i64
  store i64 %r3921, ptr %t3922
  %r3923 = load i64, ptr %t3922
  %r3924 = icmp ne i64 %r3923, 0
  store i64 zeroinitializer, ptr %t3925
  br i1 %r3924, label %L3926, label %L3928
L3926:
  store i64 1, ptr %t3929
  %r3930 = load i64, ptr %t3929
  ret i64 %r3930
L3931:
  store i64 0, ptr %t3925
  br label %L3928
L3928:
  store i64 0, ptr %t3932
  %r3933 = load i64, ptr %t3932
  ret i64 %r3933
}
define i64 @rt_str_say(i64 %a101) {
entry:
  %t3934 = alloca i64
  %t3936 = alloca i64
  %t3939 = alloca i64
  %t3941 = alloca i64
  %t3943 = alloca i64
  %t3946 = alloca i64
  %t3948 = alloca i64
  %t3950 = alloca i64
  %t3951 = alloca i64
  %t3955 = alloca i64
  %t3958 = alloca i64
  %t3960 = alloca i64
  %t3961 = alloca i64
  %t3963 = alloca i64
  %t3968 = alloca i64
  %t3970 = alloca i64
  %t3975 = alloca i64
  %t3979 = alloca i64
  %t3981 = alloca i64
  %t3985 = alloca i64
  %t3988 = alloca i64
  %t3991 = alloca i64
  %t3992 = alloca i64
  %t3996 = alloca i64
  %t3998 = alloca i64
  %t4001 = alloca i64
  %t4002 = alloca i64
  store i64 %a101, ptr %t3934
  %r3935 = load i64, ptr %t3934
  store i64 %r3935, ptr %t3936
  %r3937 = load i64, ptr %t3936
  %r3938 = call i64 @rt_sv_obj(i64 %r3937)
  store i64 %r3938, ptr %t3939
  %r3940 = load i64, ptr %t3939
  store i64 %r3940, ptr %t3941
  %r3942 = load i64, ptr %t3941
  store i64 %r3942, ptr %t3943
  %r3944 = load i64, ptr %t3943
  %r3945 = call i64 @rt_peek(i64 %r3944)
  store i64 %r3945, ptr %t3946
  %r3947 = load i64, ptr %t3946
  store i64 %r3947, ptr %t3948
  %r3949 = load i64, ptr %t3941
  store i64 %r3949, ptr %t3950
  store i64 16, ptr %t3951
  %r3952 = load i64, ptr %t3950
  %r3953 = load i64, ptr %t3951
  %r3954 = call i64 @rt_wadd(i64 %r3952, i64 %r3953, i64 7)
  store i64 %r3954, ptr %t3955
  %r3956 = load i64, ptr %t3955
  %r3957 = call i64 @rt_peek(i64 %r3956)
  store i64 %r3957, ptr %t3958
  %r3959 = load i64, ptr %t3958
  store i64 %r3959, ptr %t3960
  store i64 0, ptr %t3961
  %r3962 = load i64, ptr %t3961
  store i64 %r3962, ptr %t3963
  br label %L3964
L3964:
  %r3967 = load i64, ptr %t3963
  store i64 %r3967, ptr %t3968
  %r3969 = load i64, ptr %t3948
  store i64 %r3969, ptr %t3970
  %r3971 = load i64, ptr %t3968
  %r3972 = load i64, ptr %t3970
  %r3973 = icmp slt i64 %r3971, %r3972
  %r3974 = zext i1 %r3973 to i64
  store i64 %r3974, ptr %t3975
  %r3976 = load i64, ptr %t3975
  %r3977 = icmp ne i64 %r3976, 0
  br i1 %r3977, label %L3965, label %L3966
L3965:
  %r3978 = load i64, ptr %t3960
  store i64 %r3978, ptr %t3979
  %r3980 = load i64, ptr %t3963
  store i64 %r3980, ptr %t3981
  %r3982 = load i64, ptr %t3979
  %r3983 = load i64, ptr %t3981
  %r3984 = call i64 @rt_wadd(i64 %r3982, i64 %r3983, i64 7)
  store i64 %r3984, ptr %t3985
  %r3986 = load i64, ptr %t3985
  %r3987 = call i64 @rt_peek8(i64 %r3986)
  store i64 %r3987, ptr %t3988
  %r3989 = load i64, ptr %t3988
  %r3990 = call i64 @rt_out(i64 %r3989)
  store i64 %r3990, ptr %t3991
  store i64 1, ptr %t3992
  %r3993 = load i64, ptr %t3963
  %r3994 = load i64, ptr %t3992
  %r3995 = call i64 @rt_wadd(i64 %r3993, i64 %r3994, i64 7)
  store i64 %r3995, ptr %t3996
  %r3997 = load i64, ptr %t3996
  store i64 %r3997, ptr %t3963
  br label %L3964
L3966:
  store i64 10, ptr %t3998
  %r3999 = load i64, ptr %t3998
  %r4000 = call i64 @rt_out(i64 %r3999)
  store i64 %r4000, ptr %t4001
  store i64 0, ptr %t4002
  %r4003 = load i64, ptr %t4002
  ret i64 %r4003
}
define i64 @rt_display(i64 %a102,i64 %a103) {
entry:
  %t4004 = alloca i64
  %t4005 = alloca i64
  %t4007 = alloca i64
  %t4009 = alloca i64
  %t4011 = alloca i64
  %t4014 = alloca i64
  %t4017 = alloca i64
  %t4020 = alloca i64
  %t4022 = alloca i64
  %t4025 = alloca i64
  %t4027 = alloca i64
  %t4030 = alloca i64
  %t4031 = alloca i64
  store i64 %a102, ptr %t4004
  store i64 %a103, ptr %t4005
  %r4006 = call i64 @rt_str_new()
  store i64 %r4006, ptr %t4007
  %r4008 = load i64, ptr %t4007
  store i64 %r4008, ptr %t4009
  %r4010 = load i64, ptr %t4009
  store i64 %r4010, ptr %t4011
  %r4012 = load i64, ptr %t4011
  %r4013 = load i64, ptr %t4005
  store i64 %r4013, ptr %t4014
  %r4015 = load i64, ptr %t4014
  %r4016 = load i64, ptr %t4004
  store i64 %r4016, ptr %t4017
  %r4018 = load i64, ptr %t4017
  %r4019 = call i64 @rt_str_push_value(i64 %r4012,i64 %r4015,i64 %r4018)
  store i64 %r4019, ptr %t4020
  %r4021 = load i64, ptr %t4009
  store i64 %r4021, ptr %t4022
  %r4023 = load i64, ptr %t4022
  %r4024 = call i64 @rt_str_say(i64 %r4023)
  store i64 %r4024, ptr %t4025
  %r4026 = load i64, ptr %t4009
  store i64 %r4026, ptr %t4027
  %r4028 = load i64, ptr %t4027
  %r4029 = call i64 @rt_str_free(i64 %r4028)
  store i64 %r4029, ptr %t4030
  store i64 0, ptr %t4031
  %r4032 = load i64, ptr %t4031
  ret i64 %r4032
}
define i64 @rt_v_slot(i64 %a104) {
entry:
  %t4033 = alloca i64
  %t4034 = alloca i64
  %t4037 = alloca i64
  %t4039 = alloca i64
  %t4040 = alloca i64
  %t4044 = alloca i64
  %t4048 = alloca i64
  store i64 %a104, ptr %t4033
  store i64 5, ptr %t4034
  %r4035 = load i64, ptr %t4034
  %r4036 = call i64 @rt_st(i64 %r4035)
  store i64 %r4036, ptr %t4037
  %r4038 = load i64, ptr %t4033
  store i64 %r4038, ptr %t4039
  store i64 32, ptr %t4040
  %r4041 = load i64, ptr %t4039
  %r4042 = load i64, ptr %t4040
  %r4043 = call i64 @rt_wmul(i64 %r4041, i64 %r4042, i64 7)
  store i64 %r4043, ptr %t4044
  %r4045 = load i64, ptr %t4037
  %r4046 = load i64, ptr %t4044
  %r4047 = call i64 @rt_wadd(i64 %r4045, i64 %r4046, i64 7)
  store i64 %r4047, ptr %t4048
  %r4049 = load i64, ptr %t4048
  ret i64 %r4049
}
define i64 @rt_vec_new() {
entry:
  %t4050 = alloca i64
  %t4052 = alloca i64
  %t4055 = alloca i64
  %t4056 = alloca i64
  %t4060 = alloca i64
  %t4063 = alloca i64
  %t4064 = alloca i64
  %t4067 = alloca i64
  %t4068 = alloca i64
  %t4072 = alloca i64
  %t4074 = alloca i64
  %t4076 = alloca i64
  %t4077 = alloca i64
  %t4082 = alloca i64
  %t4090 = alloca i64
  %t4093 = alloca i64
  %t4095 = alloca i64
  %t4096 = alloca i64
  %t4099 = alloca i64
  %t4102 = alloca i64
  %t4103 = alloca i64
  %t4107 = alloca i64
  %t4110 = alloca i64
  %t4112 = alloca i64
  %t4114 = alloca i64
  %t4117 = alloca i64
  %t4119 = alloca i64
  %t4120 = alloca i64
  %t4124 = alloca i64
  %t4126 = alloca i64
  %t4129 = alloca i64
  %t4131 = alloca i64
  %t4132 = alloca i64
  %t4136 = alloca i64
  %t4138 = alloca i64
  %t4141 = alloca i64
  %t4143 = alloca i64
  %t4144 = alloca i64
  %t4148 = alloca i64
  %t4150 = alloca i64
  %t4153 = alloca i64
  %t4155 = alloca i64
  %t4085 = alloca i64
  %t4158 = alloca i64
  %t4161 = alloca i64
  %t4162 = alloca i64
  %t4165 = alloca i64
  %t4170 = alloca i64
  %t4177 = alloca i64
  %t4180 = alloca i64
  %t4181 = alloca i64
  %t4185 = alloca i64
  %t4187 = alloca i64
  %t4188 = alloca i64
  %t4191 = alloca i64
  %t4192 = alloca i64
  %t4197 = alloca i64
  %t4204 = alloca i64
  %t4200 = alloca i64
  %t4207 = alloca i64
  %t4209 = alloca i64
  %t4210 = alloca i64
  %t4214 = alloca i64
  %t4219 = alloca i64
  %t4227 = alloca i64
  %t4222 = alloca i64
  %t4228 = alloca i64
  %t4230 = alloca i64
  %t4233 = alloca i64
  %t4236 = alloca i64
  %t4237 = alloca i64
  %t4241 = alloca i64
  %t4244 = alloca i64
  %t4247 = alloca i64
  %t4248 = alloca i64
  %t4251 = alloca i64
  %t4254 = alloca i64
  %t4173 = alloca i64
  %t4255 = alloca i64
  %t4258 = alloca i64
  %t4260 = alloca i64
  %t4262 = alloca i64
  %t4265 = alloca i64
  %t4267 = alloca i64
  %t4269 = alloca i64
  %t4271 = alloca i64
  %t4274 = alloca i64
  %t4276 = alloca i64
  %t4277 = alloca i64
  %t4281 = alloca i64
  %t4283 = alloca i64
  %t4286 = alloca i64
  %t4288 = alloca i64
  %t4289 = alloca i64
  %t4293 = alloca i64
  %t4295 = alloca i64
  %t4298 = alloca i64
  %t4300 = alloca i64
  %t4301 = alloca i64
  %t4305 = alloca i64
  %t4307 = alloca i64
  %t4310 = alloca i64
  %t4311 = alloca i64
  %t4314 = alloca i64
  %t4315 = alloca i64
  %t4319 = alloca i64
  %t4322 = alloca i64
  %t4324 = alloca i64
  store i64 9, ptr %t4050
  %r4051 = load i64, ptr %t4050
  store i64 9, ptr %t4052
  %r4053 = load i64, ptr %t4052
  %r4054 = call i64 @rt_st(i64 %r4053)
  store i64 %r4054, ptr %t4055
  store i64 1, ptr %t4056
  %r4057 = load i64, ptr %t4055
  %r4058 = load i64, ptr %t4056
  %r4059 = call i64 @rt_wadd(i64 %r4057, i64 %r4058, i64 7)
  store i64 %r4059, ptr %t4060
  %r4061 = load i64, ptr %t4060
  %r4062 = call i64 @rt_set_st(i64 %r4051,i64 %r4061)
  store i64 %r4062, ptr %t4063
  store i64 8, ptr %t4064
  %r4065 = load i64, ptr %t4064
  %r4066 = call i64 @rt_st(i64 %r4065)
  store i64 %r4066, ptr %t4067
  store i64 1, ptr %t4068
  %r4069 = load i64, ptr %t4067
  %r4070 = load i64, ptr %t4068
  %r4071 = call i64 @rt_wsub(i64 %r4069, i64 %r4070, i64 7)
  store i64 %r4071, ptr %t4072
  %r4073 = load i64, ptr %t4072
  store i64 %r4073, ptr %t4074
  %r4075 = load i64, ptr %t4074
  store i64 %r4075, ptr %t4076
  store i64 0, ptr %t4077
  %r4078 = load i64, ptr %t4076
  %r4079 = load i64, ptr %t4077
  %r4080 = icmp sge i64 %r4078, %r4079
  %r4081 = zext i1 %r4080 to i64
  store i64 %r4081, ptr %t4082
  %r4083 = load i64, ptr %t4082
  %r4084 = icmp ne i64 %r4083, 0
  store i64 zeroinitializer, ptr %t4085
  br i1 %r4084, label %L4086, label %L4088
L4086:
  %r4089 = load i64, ptr %t4074
  store i64 %r4089, ptr %t4090
  %r4091 = load i64, ptr %t4090
  %r4092 = call i64 @rt_v_slot(i64 %r4091)
  store i64 %r4092, ptr %t4093
  %r4094 = load i64, ptr %t4093
  store i64 %r4094, ptr %t4095
  store i64 8, ptr %t4096
  %r4097 = load i64, ptr %t4096
  %r4098 = load i64, ptr %t4095
  store i64 %r4098, ptr %t4099
  %r4100 = load i64, ptr %t4099
  %r4101 = call i64 @rt_peek(i64 %r4100)
  store i64 %r4101, ptr %t4102
  store i64 1, ptr %t4103
  %r4104 = load i64, ptr %t4102
  %r4105 = load i64, ptr %t4103
  %r4106 = call i64 @rt_wadd(i64 %r4104, i64 %r4105, i64 7)
  store i64 %r4106, ptr %t4107
  %r4108 = load i64, ptr %t4107
  %r4109 = call i64 @rt_set_st(i64 %r4097,i64 %r4108)
  store i64 %r4109, ptr %t4110
  %r4111 = load i64, ptr %t4095
  store i64 %r4111, ptr %t4112
  %r4113 = load i64, ptr %t4112
  store i64 0, ptr %t4114
  %r4115 = load i64, ptr %t4114
  %r4116 = call i64 @rt_poke(i64 %r4113,i64 %r4115)
  store i64 %r4116, ptr %t4117
  %r4118 = load i64, ptr %t4095
  store i64 %r4118, ptr %t4119
  store i64 8, ptr %t4120
  %r4121 = load i64, ptr %t4119
  %r4122 = load i64, ptr %t4120
  %r4123 = call i64 @rt_wadd(i64 %r4121, i64 %r4122, i64 7)
  store i64 %r4123, ptr %t4124
  %r4125 = load i64, ptr %t4124
  store i64 0, ptr %t4126
  %r4127 = load i64, ptr %t4126
  %r4128 = call i64 @rt_poke(i64 %r4125,i64 %r4127)
  store i64 %r4128, ptr %t4129
  %r4130 = load i64, ptr %t4095
  store i64 %r4130, ptr %t4131
  store i64 16, ptr %t4132
  %r4133 = load i64, ptr %t4131
  %r4134 = load i64, ptr %t4132
  %r4135 = call i64 @rt_wadd(i64 %r4133, i64 %r4134, i64 7)
  store i64 %r4135, ptr %t4136
  %r4137 = load i64, ptr %t4136
  store i64 0, ptr %t4138
  %r4139 = load i64, ptr %t4138
  %r4140 = call i64 @rt_poke(i64 %r4137,i64 %r4139)
  store i64 %r4140, ptr %t4141
  %r4142 = load i64, ptr %t4095
  store i64 %r4142, ptr %t4143
  store i64 24, ptr %t4144
  %r4145 = load i64, ptr %t4143
  %r4146 = load i64, ptr %t4144
  %r4147 = call i64 @rt_wadd(i64 %r4145, i64 %r4146, i64 7)
  store i64 %r4147, ptr %t4148
  %r4149 = load i64, ptr %t4148
  store i64 0, ptr %t4150
  %r4151 = load i64, ptr %t4150
  %r4152 = call i64 @rt_poke(i64 %r4149,i64 %r4151)
  store i64 %r4152, ptr %t4153
  %r4154 = load i64, ptr %t4074
  store i64 %r4154, ptr %t4155
  %r4156 = load i64, ptr %t4155
  ret i64 %r4156
L4157:
  store i64 0, ptr %t4085
  br label %L4088
L4088:
  store i64 6, ptr %t4158
  %r4159 = load i64, ptr %t4158
  %r4160 = call i64 @rt_st(i64 %r4159)
  store i64 %r4160, ptr %t4161
  store i64 7, ptr %t4162
  %r4163 = load i64, ptr %t4162
  %r4164 = call i64 @rt_st(i64 %r4163)
  store i64 %r4164, ptr %t4165
  %r4166 = load i64, ptr %t4161
  %r4167 = load i64, ptr %t4165
  %r4168 = icmp eq i64 %r4166, %r4167
  %r4169 = zext i1 %r4168 to i64
  store i64 %r4169, ptr %t4170
  %r4171 = load i64, ptr %t4170
  %r4172 = icmp ne i64 %r4171, 0
  store i64 zeroinitializer, ptr %t4173
  br i1 %r4172, label %L4174, label %L4176
L4174:
  store i64 7, ptr %t4177
  %r4178 = load i64, ptr %t4177
  %r4179 = call i64 @rt_st(i64 %r4178)
  store i64 %r4179, ptr %t4180
  store i64 2, ptr %t4181
  %r4182 = load i64, ptr %t4180
  %r4183 = load i64, ptr %t4181
  %r4184 = call i64 @rt_wmul(i64 %r4182, i64 %r4183, i64 7)
  store i64 %r4184, ptr %t4185
  %r4186 = load i64, ptr %t4185
  store i64 %r4186, ptr %t4187
  store i64 7, ptr %t4188
  %r4189 = load i64, ptr %t4188
  %r4190 = call i64 @rt_st(i64 %r4189)
  store i64 %r4190, ptr %t4191
  store i64 16, ptr %t4192
  %r4193 = load i64, ptr %t4191
  %r4194 = load i64, ptr %t4192
  %r4195 = icmp slt i64 %r4193, %r4194
  %r4196 = zext i1 %r4195 to i64
  store i64 %r4196, ptr %t4197
  %r4198 = load i64, ptr %t4197
  %r4199 = icmp ne i64 %r4198, 0
  store i64 zeroinitializer, ptr %t4200
  br i1 %r4199, label %L4201, label %L4203
L4201:
  store i64 16, ptr %t4204
  %r4205 = load i64, ptr %t4204
  store i64 %r4205, ptr %t4187
  store i64 0, ptr %t4200
  br label %L4203
L4203:
  %r4206 = load i64, ptr %t4187
  store i64 %r4206, ptr %t4207
  %r4208 = call i64 @rt_max_word()
  store i64 %r4208, ptr %t4209
  store i64 32, ptr %t4210
  %r4211 = load i64, ptr %t4209
  %r4212 = load i64, ptr %t4210
  %r4213 = call i64 @rt_wquotient(i64 %r4211, i64 %r4212, i64 7)
  store i64 %r4213, ptr %t4214
  %r4215 = load i64, ptr %t4207
  %r4216 = load i64, ptr %t4214
  %r4217 = icmp sgt i64 %r4215, %r4216
  %r4218 = zext i1 %r4217 to i64
  store i64 %r4218, ptr %t4219
  %r4220 = load i64, ptr %t4219
  %r4221 = icmp ne i64 %r4220, 0
  store i64 zeroinitializer, ptr %t4222
  br i1 %r4221, label %L4223, label %L4225
L4223:
  %r4226 = call i64 @rt_sv_fail()
  store i64 %r4226, ptr %t4227
  store i64 0, ptr %t4222
  br label %L4225
L4225:
  store i64 5, ptr %t4228
  %r4229 = load i64, ptr %t4228
  store i64 5, ptr %t4230
  %r4231 = load i64, ptr %t4230
  %r4232 = call i64 @rt_st(i64 %r4231)
  store i64 %r4232, ptr %t4233
  %r4234 = load i64, ptr %t4233
  %r4235 = load i64, ptr %t4187
  store i64 %r4235, ptr %t4236
  store i64 32, ptr %t4237
  %r4238 = load i64, ptr %t4236
  %r4239 = load i64, ptr %t4237
  %r4240 = call i64 @rt_wmul(i64 %r4238, i64 %r4239, i64 7)
  store i64 %r4240, ptr %t4241
  %r4242 = load i64, ptr %t4241
  %r4243 = call i64 @rt_resize(i64 %r4234,i64 %r4242)
  store i64 %r4243, ptr %t4244
  %r4245 = load i64, ptr %t4244
  %r4246 = call i64 @rt_set_st(i64 %r4229,i64 %r4245)
  store i64 %r4246, ptr %t4247
  store i64 7, ptr %t4248
  %r4249 = load i64, ptr %t4248
  %r4250 = load i64, ptr %t4187
  store i64 %r4250, ptr %t4251
  %r4252 = load i64, ptr %t4251
  %r4253 = call i64 @rt_set_st(i64 %r4249,i64 %r4252)
  store i64 %r4253, ptr %t4254
  store i64 0, ptr %t4173
  br label %L4176
L4176:
  store i64 6, ptr %t4255
  %r4256 = load i64, ptr %t4255
  %r4257 = call i64 @rt_st(i64 %r4256)
  store i64 %r4257, ptr %t4258
  %r4259 = load i64, ptr %t4258
  store i64 %r4259, ptr %t4260
  %r4261 = load i64, ptr %t4260
  store i64 %r4261, ptr %t4262
  %r4263 = load i64, ptr %t4262
  %r4264 = call i64 @rt_v_slot(i64 %r4263)
  store i64 %r4264, ptr %t4265
  %r4266 = load i64, ptr %t4265
  store i64 %r4266, ptr %t4267
  %r4268 = load i64, ptr %t4267
  store i64 %r4268, ptr %t4269
  %r4270 = load i64, ptr %t4269
  store i64 0, ptr %t4271
  %r4272 = load i64, ptr %t4271
  %r4273 = call i64 @rt_poke(i64 %r4270,i64 %r4272)
  store i64 %r4273, ptr %t4274
  %r4275 = load i64, ptr %t4267
  store i64 %r4275, ptr %t4276
  store i64 8, ptr %t4277
  %r4278 = load i64, ptr %t4276
  %r4279 = load i64, ptr %t4277
  %r4280 = call i64 @rt_wadd(i64 %r4278, i64 %r4279, i64 7)
  store i64 %r4280, ptr %t4281
  %r4282 = load i64, ptr %t4281
  store i64 0, ptr %t4283
  %r4284 = load i64, ptr %t4283
  %r4285 = call i64 @rt_poke(i64 %r4282,i64 %r4284)
  store i64 %r4285, ptr %t4286
  %r4287 = load i64, ptr %t4267
  store i64 %r4287, ptr %t4288
  store i64 16, ptr %t4289
  %r4290 = load i64, ptr %t4288
  %r4291 = load i64, ptr %t4289
  %r4292 = call i64 @rt_wadd(i64 %r4290, i64 %r4291, i64 7)
  store i64 %r4292, ptr %t4293
  %r4294 = load i64, ptr %t4293
  store i64 0, ptr %t4295
  %r4296 = load i64, ptr %t4295
  %r4297 = call i64 @rt_poke(i64 %r4294,i64 %r4296)
  store i64 %r4297, ptr %t4298
  %r4299 = load i64, ptr %t4267
  store i64 %r4299, ptr %t4300
  store i64 24, ptr %t4301
  %r4302 = load i64, ptr %t4300
  %r4303 = load i64, ptr %t4301
  %r4304 = call i64 @rt_wadd(i64 %r4302, i64 %r4303, i64 7)
  store i64 %r4304, ptr %t4305
  %r4306 = load i64, ptr %t4305
  store i64 0, ptr %t4307
  %r4308 = load i64, ptr %t4307
  %r4309 = call i64 @rt_poke(i64 %r4306,i64 %r4308)
  store i64 %r4309, ptr %t4310
  store i64 6, ptr %t4311
  %r4312 = load i64, ptr %t4311
  %r4313 = load i64, ptr %t4260
  store i64 %r4313, ptr %t4314
  store i64 1, ptr %t4315
  %r4316 = load i64, ptr %t4314
  %r4317 = load i64, ptr %t4315
  %r4318 = call i64 @rt_wadd(i64 %r4316, i64 %r4317, i64 7)
  store i64 %r4318, ptr %t4319
  %r4320 = load i64, ptr %t4319
  %r4321 = call i64 @rt_set_st(i64 %r4312,i64 %r4320)
  store i64 %r4321, ptr %t4322
  %r4323 = load i64, ptr %t4260
  store i64 %r4323, ptr %t4324
  %r4325 = load i64, ptr %t4324
  ret i64 %r4325
}
define i64 @rt_vec_obj(i64 %a105) {
entry:
  %t4326 = alloca i64
  %t4328 = alloca i64
  %t4329 = alloca i64
  %t4334 = alloca i64
  %t4336 = alloca i64
  %t4342 = alloca i64
  %t4343 = alloca i64
  %t4346 = alloca i64
  %t4351 = alloca i64
  %t4360 = alloca i64
  %t4362 = alloca i64
  %t4364 = alloca i64
  %t4355 = alloca i64
  %t4366 = alloca i64
  %t4369 = alloca i64
  %t4371 = alloca i64
  %t4373 = alloca i64
  %t4374 = alloca i64
  %t4378 = alloca i64
  %t4381 = alloca i64
  %t4382 = alloca i64
  %t4387 = alloca i64
  %t4395 = alloca i64
  %t4397 = alloca i64
  %t4399 = alloca i64
  %t4390 = alloca i64
  %t4401 = alloca i64
  store i64 %a105, ptr %t4326
  %r4327 = load i64, ptr %t4326
  store i64 %r4327, ptr %t4328
  store i64 0, ptr %t4329
  %r4330 = load i64, ptr %t4328
  %r4331 = load i64, ptr %t4329
  %r4332 = icmp slt i64 %r4330, %r4331
  %r4333 = zext i1 %r4332 to i64
  store i64 %r4333, ptr %t4334
  %r4335 = load i64, ptr %t4334
  store i64 %r4335, ptr %t4336
  %r4337 = load i64, ptr %t4336
  %r4338 = icmp ne i64 %r4337, 0
  br i1 %r4338, label %L4340, label %L4339
L4339:
  %r4341 = load i64, ptr %t4326
  store i64 %r4341, ptr %t4342
  store i64 6, ptr %t4343
  %r4344 = load i64, ptr %t4343
  %r4345 = call i64 @rt_st(i64 %r4344)
  store i64 %r4345, ptr %t4346
  %r4347 = load i64, ptr %t4342
  %r4348 = load i64, ptr %t4346
  %r4349 = icmp sge i64 %r4347, %r4348
  %r4350 = zext i1 %r4349 to i64
  store i64 %r4350, ptr %t4351
  %r4352 = load i64, ptr %t4351
  store i64 %r4352, ptr %t4336
  br label %L4340
L4340:
  %r4353 = load i64, ptr %t4336
  %r4354 = icmp ne i64 %r4353, 0
  store i64 zeroinitializer, ptr %t4355
  br i1 %r4354, label %L4356, label %L4358
L4356:
  %r4359 = call i64 @rt_m_prefix()
  store i64 %r4359, ptr %t4360
  %r4361 = call i64 @rt_m_vec_range()
  store i64 %r4361, ptr %t4362
  %r4363 = call i64 @rt_die()
  store i64 %r4363, ptr %t4364
  store i64 0, ptr %t4355
  br label %L4358
L4358:
  %r4365 = load i64, ptr %t4326
  store i64 %r4365, ptr %t4366
  %r4367 = load i64, ptr %t4366
  %r4368 = call i64 @rt_v_slot(i64 %r4367)
  store i64 %r4368, ptr %t4369
  %r4370 = load i64, ptr %t4369
  store i64 %r4370, ptr %t4371
  %r4372 = load i64, ptr %t4371
  store i64 %r4372, ptr %t4373
  store i64 8, ptr %t4374
  %r4375 = load i64, ptr %t4373
  %r4376 = load i64, ptr %t4374
  %r4377 = call i64 @rt_wadd(i64 %r4375, i64 %r4376, i64 7)
  store i64 %r4377, ptr %t4378
  %r4379 = load i64, ptr %t4378
  %r4380 = call i64 @rt_peek(i64 %r4379)
  store i64 %r4380, ptr %t4381
  store i64 -1, ptr %t4382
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
  %r4396 = call i64 @rt_m_vec_freed()
  store i64 %r4396, ptr %t4397
  %r4398 = call i64 @rt_die()
  store i64 %r4398, ptr %t4399
  store i64 0, ptr %t4390
  br label %L4393
L4393:
  %r4400 = load i64, ptr %t4371
  store i64 %r4400, ptr %t4401
  %r4402 = load i64, ptr %t4401
  ret i64 %r4402
}
define i64 @rt_vec_drop_elem(i64 %a106,i64 %a107) {
entry:
  %t4403 = alloca i64
  %t4404 = alloca i64
  %t4406 = alloca i64
  %t4407 = alloca i64
  %t4412 = alloca i64
  %t4420 = alloca i64
  %t4423 = alloca i64
  %t4425 = alloca i64
  %t4426 = alloca i64
  %t4431 = alloca i64
  %t4439 = alloca i64
  %t4442 = alloca i64
  %t4444 = alloca i64
  %t4445 = alloca i64
  %t4450 = alloca i64
  %t4457 = alloca i64
  %t4460 = alloca i64
  %t4461 = alloca i64
  %t4466 = alloca i64
  %t4474 = alloca i64
  %t4476 = alloca i64
  %t4478 = alloca i64
  %t4469 = alloca i64
  %t4479 = alloca i64
  %t4482 = alloca i64
  %t4485 = alloca i64
  %t4488 = alloca i64
  %t4453 = alloca i64
  %t4434 = alloca i64
  %t4415 = alloca i64
  store i64 %a106, ptr %t4403
  store i64 %a107, ptr %t4404
  %r4405 = load i64, ptr %t4403
  store i64 %r4405, ptr %t4406
  store i64 3, ptr %t4407
  %r4408 = load i64, ptr %t4406
  %r4409 = load i64, ptr %t4407
  %r4410 = icmp eq i64 %r4408, %r4409
  %r4411 = zext i1 %r4410 to i64
  store i64 %r4411, ptr %t4412
  %r4413 = load i64, ptr %t4412
  %r4414 = icmp ne i64 %r4413, 0
  store i64 zeroinitializer, ptr %t4415
  br i1 %r4414, label %L4416, label %L4417
L4416:
  %r4419 = load i64, ptr %t4404
  store i64 %r4419, ptr %t4420
  %r4421 = load i64, ptr %t4420
  %r4422 = call i64 @rt_str_free(i64 %r4421)
  store i64 %r4422, ptr %t4423
  store i64 0, ptr %t4415
  br label %L4418
L4417:
  %r4424 = load i64, ptr %t4403
  store i64 %r4424, ptr %t4425
  store i64 1000000, ptr %t4426
  %r4427 = load i64, ptr %t4425
  %r4428 = load i64, ptr %t4426
  %r4429 = icmp sge i64 %r4427, %r4428
  %r4430 = zext i1 %r4429 to i64
  store i64 %r4430, ptr %t4431
  %r4432 = load i64, ptr %t4431
  %r4433 = icmp ne i64 %r4432, 0
  store i64 zeroinitializer, ptr %t4434
  br i1 %r4433, label %L4435, label %L4436
L4435:
  %r4438 = load i64, ptr %t4404
  store i64 %r4438, ptr %t4439
  %r4440 = load i64, ptr %t4439
  %r4441 = call i64 @rt_vec_free(i64 %r4440)
  store i64 %r4441, ptr %t4442
  store i64 0, ptr %t4434
  br label %L4437
L4436:
  %r4443 = load i64, ptr %t4403
  store i64 %r4443, ptr %t4444
  store i64 1000, ptr %t4445
  %r4446 = load i64, ptr %t4444
  %r4447 = load i64, ptr %t4445
  %r4448 = icmp sge i64 %r4446, %r4447
  %r4449 = zext i1 %r4448 to i64
  store i64 %r4449, ptr %t4450
  %r4451 = load i64, ptr %t4450
  %r4452 = icmp ne i64 %r4451, 0
  store i64 zeroinitializer, ptr %t4453
  br i1 %r4452, label %L4454, label %L4456
L4454:
  store i64 12, ptr %t4457
  %r4458 = load i64, ptr %t4457
  %r4459 = call i64 @rt_st(i64 %r4458)
  store i64 %r4459, ptr %t4460
  store i64 0, ptr %t4461
  %r4462 = load i64, ptr %t4460
  %r4463 = load i64, ptr %t4461
  %r4464 = icmp eq i64 %r4462, %r4463
  %r4465 = zext i1 %r4464 to i64
  store i64 %r4465, ptr %t4466
  %r4467 = load i64, ptr %t4466
  %r4468 = icmp ne i64 %r4467, 0
  store i64 zeroinitializer, ptr %t4469
  br i1 %r4468, label %L4470, label %L4472
L4470:
  %r4473 = call i64 @rt_m_prefix()
  store i64 %r4473, ptr %t4474
  %r4475 = call i64 @rt_m_drop_hook()
  store i64 %r4475, ptr %t4476
  %r4477 = call i64 @rt_die()
  store i64 %r4477, ptr %t4478
  store i64 0, ptr %t4469
  br label %L4472
L4472:
  store i64 12, ptr %t4479
  %r4480 = load i64, ptr %t4479
  %r4481 = call i64 @rt_st(i64 %r4480)
  store i64 %r4481, ptr %t4482
  %r4483 = load i64, ptr %t4482
  %r4484 = load i64, ptr %t4403
  store i64 %r4484, ptr %t4485
  %r4486 = load i64, ptr %t4485
  %r4487 = load i64, ptr %t4404
  store i64 %r4487, ptr %t4488
  %r4489 = load i64, ptr %t4488
  %r4490 = load i64, ptr %t4482
  %r4491 = load i64, ptr %t4485
  %r4492 = load i64, ptr %t4488
  call void @tr_call2v(i64 %r4490, i64 %r4491, i64 %r4492)
  store i64 0, ptr %t4453
  br label %L4456
L4456:
  %r4493 = load i64, ptr %t4453
  store i64 %r4493, ptr %t4434
  br label %L4437
L4437:
  %r4494 = load i64, ptr %t4434
  store i64 %r4494, ptr %t4415
  br label %L4418
L4418:
  %r4495 = load i64, ptr %t4415
  ret i64 %r4495
}
define i64 @rt_vec_copy_elem(i64 %a108,i64 %a109) {
entry:
  %t4496 = alloca i64
  %t4497 = alloca i64
  %t4499 = alloca i64
  %t4500 = alloca i64
  %t4505 = alloca i64
  %t4513 = alloca i64
  %t4516 = alloca i64
  %t4508 = alloca i64
  %t4520 = alloca i64
  %t4521 = alloca i64
  %t4526 = alloca i64
  %t4534 = alloca i64
  %t4537 = alloca i64
  %t4529 = alloca i64
  %t4541 = alloca i64
  %t4542 = alloca i64
  %t4547 = alloca i64
  %t4554 = alloca i64
  %t4557 = alloca i64
  %t4558 = alloca i64
  %t4563 = alloca i64
  %t4571 = alloca i64
  %t4573 = alloca i64
  %t4575 = alloca i64
  %t4566 = alloca i64
  %t4576 = alloca i64
  %t4579 = alloca i64
  %t4582 = alloca i64
  %t4585 = alloca i64
  %t4591 = alloca i64
  %t4550 = alloca i64
  %t4595 = alloca i64
  store i64 %a108, ptr %t4496
  store i64 %a109, ptr %t4497
  %r4498 = load i64, ptr %t4496
  store i64 %r4498, ptr %t4499
  store i64 3, ptr %t4500
  %r4501 = load i64, ptr %t4499
  %r4502 = load i64, ptr %t4500
  %r4503 = icmp eq i64 %r4501, %r4502
  %r4504 = zext i1 %r4503 to i64
  store i64 %r4504, ptr %t4505
  %r4506 = load i64, ptr %t4505
  %r4507 = icmp ne i64 %r4506, 0
  store i64 zeroinitializer, ptr %t4508
  br i1 %r4507, label %L4509, label %L4511
L4509:
  %r4512 = load i64, ptr %t4497
  store i64 %r4512, ptr %t4513
  %r4514 = load i64, ptr %t4513
  %r4515 = call i64 @rt_str_copy(i64 %r4514)
  store i64 %r4515, ptr %t4516
  %r4517 = load i64, ptr %t4516
  ret i64 %r4517
L4518:
  store i64 0, ptr %t4508
  br label %L4511
L4511:
  %r4519 = load i64, ptr %t4496
  store i64 %r4519, ptr %t4520
  store i64 1000000, ptr %t4521
  %r4522 = load i64, ptr %t4520
  %r4523 = load i64, ptr %t4521
  %r4524 = icmp sge i64 %r4522, %r4523
  %r4525 = zext i1 %r4524 to i64
  store i64 %r4525, ptr %t4526
  %r4527 = load i64, ptr %t4526
  %r4528 = icmp ne i64 %r4527, 0
  store i64 zeroinitializer, ptr %t4529
  br i1 %r4528, label %L4530, label %L4532
L4530:
  %r4533 = load i64, ptr %t4497
  store i64 %r4533, ptr %t4534
  %r4535 = load i64, ptr %t4534
  %r4536 = call i64 @rt_vec_copy(i64 %r4535)
  store i64 %r4536, ptr %t4537
  %r4538 = load i64, ptr %t4537
  ret i64 %r4538
L4539:
  store i64 0, ptr %t4529
  br label %L4532
L4532:
  %r4540 = load i64, ptr %t4496
  store i64 %r4540, ptr %t4541
  store i64 1000, ptr %t4542
  %r4543 = load i64, ptr %t4541
  %r4544 = load i64, ptr %t4542
  %r4545 = icmp sge i64 %r4543, %r4544
  %r4546 = zext i1 %r4545 to i64
  store i64 %r4546, ptr %t4547
  %r4548 = load i64, ptr %t4547
  %r4549 = icmp ne i64 %r4548, 0
  store i64 zeroinitializer, ptr %t4550
  br i1 %r4549, label %L4551, label %L4553
L4551:
  store i64 11, ptr %t4554
  %r4555 = load i64, ptr %t4554
  %r4556 = call i64 @rt_st(i64 %r4555)
  store i64 %r4556, ptr %t4557
  store i64 0, ptr %t4558
  %r4559 = load i64, ptr %t4557
  %r4560 = load i64, ptr %t4558
  %r4561 = icmp eq i64 %r4559, %r4560
  %r4562 = zext i1 %r4561 to i64
  store i64 %r4562, ptr %t4563
  %r4564 = load i64, ptr %t4563
  %r4565 = icmp ne i64 %r4564, 0
  store i64 zeroinitializer, ptr %t4566
  br i1 %r4565, label %L4567, label %L4569
L4567:
  %r4570 = call i64 @rt_m_prefix()
  store i64 %r4570, ptr %t4571
  %r4572 = call i64 @rt_m_copy_hook()
  store i64 %r4572, ptr %t4573
  %r4574 = call i64 @rt_die()
  store i64 %r4574, ptr %t4575
  store i64 0, ptr %t4566
  br label %L4569
L4569:
  store i64 11, ptr %t4576
  %r4577 = load i64, ptr %t4576
  %r4578 = call i64 @rt_st(i64 %r4577)
  store i64 %r4578, ptr %t4579
  %r4580 = load i64, ptr %t4579
  %r4581 = load i64, ptr %t4496
  store i64 %r4581, ptr %t4582
  %r4583 = load i64, ptr %t4582
  %r4584 = load i64, ptr %t4497
  store i64 %r4584, ptr %t4585
  %r4586 = load i64, ptr %t4585
  %r4587 = load i64, ptr %t4579
  %r4588 = load i64, ptr %t4582
  %r4589 = load i64, ptr %t4585
  %r4590 = call i64 @tr_call2(i64 %r4587, i64 %r4588, i64 %r4589)
  store i64 %r4590, ptr %t4591
  %r4592 = load i64, ptr %t4591
  ret i64 %r4592
L4593:
  store i64 0, ptr %t4550
  br label %L4553
L4553:
  %r4594 = load i64, ptr %t4497
  store i64 %r4594, ptr %t4595
  %r4596 = load i64, ptr %t4595
  ret i64 %r4596
}
define i64 @rt_vec_free(i64 %a110) {
entry:
  %t4597 = alloca i64
  %t4599 = alloca i64
  %t4600 = alloca i64
  %t4605 = alloca i64
  %t4612 = alloca i64
  %t4608 = alloca i64
  %t4616 = alloca i64
  %t4619 = alloca i64
  %t4621 = alloca i64
  %t4623 = alloca i64
  %t4626 = alloca i64
  %t4628 = alloca i64
  %t4630 = alloca i64
  %t4631 = alloca i64
  %t4635 = alloca i64
  %t4638 = alloca i64
  %t4640 = alloca i64
  %t4641 = alloca i64
  %t4643 = alloca i64
  %t4648 = alloca i64
  %t4650 = alloca i64
  %t4655 = alloca i64
  %t4659 = alloca i64
  %t4662 = alloca i64
  %t4665 = alloca i64
  %t4666 = alloca i64
  %t4670 = alloca i64
  %t4673 = alloca i64
  %t4675 = alloca i64
  %t4676 = alloca i64
  %t4680 = alloca i64
  %t4684 = alloca i64
  %t4687 = alloca i64
  %t4690 = alloca i64
  %t4691 = alloca i64
  %t4695 = alloca i64
  %t4698 = alloca i64
  %t4701 = alloca i64
  %t4703 = alloca i64
  %t4705 = alloca i64
  %t4706 = alloca i64
  %t4710 = alloca i64
  %t4713 = alloca i64
  %t4717 = alloca i64
  %t4718 = alloca i64
  %t4722 = alloca i64
  %t4724 = alloca i64
  %t4727 = alloca i64
  %t4729 = alloca i64
  %t4730 = alloca i64
  %t4734 = alloca i64
  %t4736 = alloca i64
  %t4739 = alloca i64
  %t4741 = alloca i64
  %t4743 = alloca i64
  %t4746 = alloca i64
  %t4747 = alloca i64
  %t4751 = alloca i64
  %t4754 = alloca i64
  %t4755 = alloca i64
  %t4758 = alloca i64
  %t4759 = alloca i64
  %t4763 = alloca i64
  %t4766 = alloca i64
  %t4767 = alloca i64
  %t4769 = alloca i64
  %t4772 = alloca i64
  %t4773 = alloca i64
  %t4777 = alloca i64
  %t4780 = alloca i64
  %t4781 = alloca i64
  store i64 %a110, ptr %t4597
  %r4598 = load i64, ptr %t4597
  store i64 %r4598, ptr %t4599
  store i64 -1, ptr %t4600
  %r4601 = load i64, ptr %t4599
  %r4602 = load i64, ptr %t4600
  %r4603 = icmp eq i64 %r4601, %r4602
  %r4604 = zext i1 %r4603 to i64
  store i64 %r4604, ptr %t4605
  %r4606 = load i64, ptr %t4605
  %r4607 = icmp ne i64 %r4606, 0
  store i64 zeroinitializer, ptr %t4608
  br i1 %r4607, label %L4609, label %L4611
L4609:
  store i64 0, ptr %t4612
  %r4613 = load i64, ptr %t4612
  ret i64 %r4613
L4614:
  store i64 0, ptr %t4608
  br label %L4611
L4611:
  %r4615 = load i64, ptr %t4597
  store i64 %r4615, ptr %t4616
  %r4617 = load i64, ptr %t4616
  %r4618 = call i64 @rt_vec_obj(i64 %r4617)
  store i64 %r4618, ptr %t4619
  %r4620 = load i64, ptr %t4619
  store i64 %r4620, ptr %t4621
  %r4622 = load i64, ptr %t4621
  store i64 %r4622, ptr %t4623
  %r4624 = load i64, ptr %t4623
  %r4625 = call i64 @rt_peek(i64 %r4624)
  store i64 %r4625, ptr %t4626
  %r4627 = load i64, ptr %t4626
  store i64 %r4627, ptr %t4628
  %r4629 = load i64, ptr %t4621
  store i64 %r4629, ptr %t4630
  store i64 24, ptr %t4631
  %r4632 = load i64, ptr %t4630
  %r4633 = load i64, ptr %t4631
  %r4634 = call i64 @rt_wadd(i64 %r4632, i64 %r4633, i64 7)
  store i64 %r4634, ptr %t4635
  %r4636 = load i64, ptr %t4635
  %r4637 = call i64 @rt_peek(i64 %r4636)
  store i64 %r4637, ptr %t4638
  %r4639 = load i64, ptr %t4638
  store i64 %r4639, ptr %t4640
  store i64 0, ptr %t4641
  %r4642 = load i64, ptr %t4641
  store i64 %r4642, ptr %t4643
  br label %L4644
L4644:
  %r4647 = load i64, ptr %t4643
  store i64 %r4647, ptr %t4648
  %r4649 = load i64, ptr %t4628
  store i64 %r4649, ptr %t4650
  %r4651 = load i64, ptr %t4648
  %r4652 = load i64, ptr %t4650
  %r4653 = icmp slt i64 %r4651, %r4652
  %r4654 = zext i1 %r4653 to i64
  store i64 %r4654, ptr %t4655
  %r4656 = load i64, ptr %t4655
  %r4657 = icmp ne i64 %r4656, 0
  br i1 %r4657, label %L4645, label %L4646
L4645:
  %r4658 = load i64, ptr %t4640
  store i64 %r4658, ptr %t4659
  %r4660 = load i64, ptr %t4659
  %r4661 = load i64, ptr %t4597
  store i64 %r4661, ptr %t4662
  %r4663 = load i64, ptr %t4662
  %r4664 = call i64 @rt_v_slot(i64 %r4663)
  store i64 %r4664, ptr %t4665
  store i64 16, ptr %t4666
  %r4667 = load i64, ptr %t4665
  %r4668 = load i64, ptr %t4666
  %r4669 = call i64 @rt_wadd(i64 %r4667, i64 %r4668, i64 7)
  store i64 %r4669, ptr %t4670
  %r4671 = load i64, ptr %t4670
  %r4672 = call i64 @rt_peek(i64 %r4671)
  store i64 %r4672, ptr %t4673
  %r4674 = load i64, ptr %t4643
  store i64 %r4674, ptr %t4675
  store i64 8, ptr %t4676
  %r4677 = load i64, ptr %t4675
  %r4678 = load i64, ptr %t4676
  %r4679 = call i64 @rt_wmul(i64 %r4677, i64 %r4678, i64 7)
  store i64 %r4679, ptr %t4680
  %r4681 = load i64, ptr %t4673
  %r4682 = load i64, ptr %t4680
  %r4683 = call i64 @rt_wadd(i64 %r4681, i64 %r4682, i64 7)
  store i64 %r4683, ptr %t4684
  %r4685 = load i64, ptr %t4684
  %r4686 = call i64 @rt_peek(i64 %r4685)
  store i64 %r4686, ptr %t4687
  %r4688 = load i64, ptr %t4687
  %r4689 = call i64 @rt_vec_drop_elem(i64 %r4660,i64 %r4688)
  store i64 %r4689, ptr %t4690
  store i64 1, ptr %t4691
  %r4692 = load i64, ptr %t4643
  %r4693 = load i64, ptr %t4691
  %r4694 = call i64 @rt_wadd(i64 %r4692, i64 %r4693, i64 7)
  store i64 %r4694, ptr %t4695
  %r4696 = load i64, ptr %t4695
  store i64 %r4696, ptr %t4643
  br label %L4644
L4646:
  %r4697 = load i64, ptr %t4597
  store i64 %r4697, ptr %t4698
  %r4699 = load i64, ptr %t4698
  %r4700 = call i64 @rt_v_slot(i64 %r4699)
  store i64 %r4700, ptr %t4701
  %r4702 = load i64, ptr %t4701
  store i64 %r4702, ptr %t4703
  %r4704 = load i64, ptr %t4703
  store i64 %r4704, ptr %t4705
  store i64 16, ptr %t4706
  %r4707 = load i64, ptr %t4705
  %r4708 = load i64, ptr %t4706
  %r4709 = call i64 @rt_wadd(i64 %r4707, i64 %r4708, i64 7)
  store i64 %r4709, ptr %t4710
  %r4711 = load i64, ptr %t4710
  %r4712 = call i64 @rt_peek(i64 %r4711)
  store i64 %r4712, ptr %t4713
  %r4714 = load i64, ptr %t4713
  %r4715 = load i64, ptr %t4713
  call void @free(i64 %r4715)
  %r4716 = load i64, ptr %t4703
  store i64 %r4716, ptr %t4717
  store i64 16, ptr %t4718
  %r4719 = load i64, ptr %t4717
  %r4720 = load i64, ptr %t4718
  %r4721 = call i64 @rt_wadd(i64 %r4719, i64 %r4720, i64 7)
  store i64 %r4721, ptr %t4722
  %r4723 = load i64, ptr %t4722
  store i64 0, ptr %t4724
  %r4725 = load i64, ptr %t4724
  %r4726 = call i64 @rt_poke(i64 %r4723,i64 %r4725)
  store i64 %r4726, ptr %t4727
  %r4728 = load i64, ptr %t4703
  store i64 %r4728, ptr %t4729
  store i64 8, ptr %t4730
  %r4731 = load i64, ptr %t4729
  %r4732 = load i64, ptr %t4730
  %r4733 = call i64 @rt_wadd(i64 %r4731, i64 %r4732, i64 7)
  store i64 %r4733, ptr %t4734
  %r4735 = load i64, ptr %t4734
  store i64 -1, ptr %t4736
  %r4737 = load i64, ptr %t4736
  %r4738 = call i64 @rt_poke(i64 %r4735,i64 %r4737)
  store i64 %r4738, ptr %t4739
  %r4740 = load i64, ptr %t4703
  store i64 %r4740, ptr %t4741
  %r4742 = load i64, ptr %t4741
  store i64 8, ptr %t4743
  %r4744 = load i64, ptr %t4743
  %r4745 = call i64 @rt_st(i64 %r4744)
  store i64 %r4745, ptr %t4746
  store i64 1, ptr %t4747
  %r4748 = load i64, ptr %t4746
  %r4749 = load i64, ptr %t4747
  %r4750 = call i64 @rt_wsub(i64 %r4748, i64 %r4749, i64 7)
  store i64 %r4750, ptr %t4751
  %r4752 = load i64, ptr %t4751
  %r4753 = call i64 @rt_poke(i64 %r4742,i64 %r4752)
  store i64 %r4753, ptr %t4754
  store i64 8, ptr %t4755
  %r4756 = load i64, ptr %t4755
  %r4757 = load i64, ptr %t4597
  store i64 %r4757, ptr %t4758
  store i64 1, ptr %t4759
  %r4760 = load i64, ptr %t4758
  %r4761 = load i64, ptr %t4759
  %r4762 = call i64 @rt_wadd(i64 %r4760, i64 %r4761, i64 7)
  store i64 %r4762, ptr %t4763
  %r4764 = load i64, ptr %t4763
  %r4765 = call i64 @rt_set_st(i64 %r4756,i64 %r4764)
  store i64 %r4765, ptr %t4766
  store i64 9, ptr %t4767
  %r4768 = load i64, ptr %t4767
  store i64 9, ptr %t4769
  %r4770 = load i64, ptr %t4769
  %r4771 = call i64 @rt_st(i64 %r4770)
  store i64 %r4771, ptr %t4772
  store i64 1, ptr %t4773
  %r4774 = load i64, ptr %t4772
  %r4775 = load i64, ptr %t4773
  %r4776 = call i64 @rt_wsub(i64 %r4774, i64 %r4775, i64 7)
  store i64 %r4776, ptr %t4777
  %r4778 = load i64, ptr %t4777
  %r4779 = call i64 @rt_set_st(i64 %r4768,i64 %r4778)
  store i64 %r4779, ptr %t4780
  store i64 0, ptr %t4781
  %r4782 = load i64, ptr %t4781
  ret i64 %r4782
}
define i64 @rt_vec_len(i64 %a111) {
entry:
  %t4783 = alloca i64
  %t4785 = alloca i64
  %t4788 = alloca i64
  %t4791 = alloca i64
  store i64 %a111, ptr %t4783
  %r4784 = load i64, ptr %t4783
  store i64 %r4784, ptr %t4785
  %r4786 = load i64, ptr %t4785
  %r4787 = call i64 @rt_vec_obj(i64 %r4786)
  store i64 %r4787, ptr %t4788
  %r4789 = load i64, ptr %t4788
  %r4790 = call i64 @rt_peek(i64 %r4789)
  store i64 %r4790, ptr %t4791
  %r4792 = load i64, ptr %t4791
  ret i64 %r4792
}
define i64 @rt_vec_push(i64 %a112,i64 %a113) {
entry:
  %t4793 = alloca i64
  %t4794 = alloca i64
  %t4796 = alloca i64
  %t4799 = alloca i64
  %t4801 = alloca i64
  %t4803 = alloca i64
  %t4806 = alloca i64
  %t4808 = alloca i64
  %t4810 = alloca i64
  %t4811 = alloca i64
  %t4815 = alloca i64
  %t4817 = alloca i64
  %t4818 = alloca i64
  %t4822 = alloca i64
  %t4825 = alloca i64
  %t4830 = alloca i64
  %t4838 = alloca i64
  %t4839 = alloca i64
  %t4843 = alloca i64
  %t4846 = alloca i64
  %t4849 = alloca i64
  %t4850 = alloca i64
  %t4854 = alloca i64
  %t4856 = alloca i64
  %t4859 = alloca i64
  %t4861 = alloca i64
  %t4863 = alloca i64
  %t4865 = alloca i64
  %t4866 = alloca i64
  %t4870 = alloca i64
  %t4875 = alloca i64
  %t4883 = alloca i64
  %t4878 = alloca i64
  %t4885 = alloca i64
  %t4886 = alloca i64
  %t4890 = alloca i64
  %t4893 = alloca i64
  %t4894 = alloca i64
  %t4898 = alloca i64
  %t4901 = alloca i64
  %t4904 = alloca i64
  %t4905 = alloca i64
  %t4909 = alloca i64
  %t4912 = alloca i64
  %t4915 = alloca i64
  %t4917 = alloca i64
  %t4918 = alloca i64
  %t4922 = alloca i64
  %t4925 = alloca i64
  %t4928 = alloca i64
  %t4833 = alloca i64
  %t4930 = alloca i64
  %t4931 = alloca i64
  %t4935 = alloca i64
  %t4938 = alloca i64
  %t4940 = alloca i64
  %t4941 = alloca i64
  %t4945 = alloca i64
  %t4949 = alloca i64
  %t4952 = alloca i64
  %t4955 = alloca i64
  %t4957 = alloca i64
  %t4960 = alloca i64
  %t4961 = alloca i64
  %t4965 = alloca i64
  %t4968 = alloca i64
  %t4969 = alloca i64
  store i64 %a112, ptr %t4793
  store i64 %a113, ptr %t4794
  %r4795 = load i64, ptr %t4793
  store i64 %r4795, ptr %t4796
  %r4797 = load i64, ptr %t4796
  %r4798 = call i64 @rt_vec_obj(i64 %r4797)
  store i64 %r4798, ptr %t4799
  %r4800 = load i64, ptr %t4799
  store i64 %r4800, ptr %t4801
  %r4802 = load i64, ptr %t4801
  store i64 %r4802, ptr %t4803
  %r4804 = load i64, ptr %t4803
  %r4805 = call i64 @rt_peek(i64 %r4804)
  store i64 %r4805, ptr %t4806
  %r4807 = load i64, ptr %t4806
  store i64 %r4807, ptr %t4808
  %r4809 = load i64, ptr %t4808
  store i64 %r4809, ptr %t4810
  store i64 1, ptr %t4811
  %r4812 = load i64, ptr %t4810
  %r4813 = load i64, ptr %t4811
  %r4814 = call i64 @rt_wadd(i64 %r4812, i64 %r4813, i64 7)
  store i64 %r4814, ptr %t4815
  %r4816 = load i64, ptr %t4801
  store i64 %r4816, ptr %t4817
  store i64 8, ptr %t4818
  %r4819 = load i64, ptr %t4817
  %r4820 = load i64, ptr %t4818
  %r4821 = call i64 @rt_wadd(i64 %r4819, i64 %r4820, i64 7)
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
  %r4837 = load i64, ptr %t4801
  store i64 %r4837, ptr %t4838
  store i64 8, ptr %t4839
  %r4840 = load i64, ptr %t4838
  %r4841 = load i64, ptr %t4839
  %r4842 = call i64 @rt_wadd(i64 %r4840, i64 %r4841, i64 7)
  store i64 %r4842, ptr %t4843
  %r4844 = load i64, ptr %t4843
  %r4845 = call i64 @rt_peek(i64 %r4844)
  store i64 %r4845, ptr %t4846
  %r4847 = load i64, ptr %t4846
  %r4848 = load i64, ptr %t4808
  store i64 %r4848, ptr %t4849
  store i64 1, ptr %t4850
  %r4851 = load i64, ptr %t4849
  %r4852 = load i64, ptr %t4850
  %r4853 = call i64 @rt_wadd(i64 %r4851, i64 %r4852, i64 7)
  store i64 %r4853, ptr %t4854
  %r4855 = load i64, ptr %t4854
  store i64 8, ptr %t4856
  %r4857 = load i64, ptr %t4856
  %r4858 = call i64 @rt_grown_cap(i64 %r4847,i64 %r4855,i64 %r4857)
  store i64 %r4858, ptr %t4859
  %r4860 = load i64, ptr %t4859
  store i64 %r4860, ptr %t4861
  %r4862 = load i64, ptr %t4861
  store i64 %r4862, ptr %t4863
  %r4864 = call i64 @rt_max_word()
  store i64 %r4864, ptr %t4865
  store i64 8, ptr %t4866
  %r4867 = load i64, ptr %t4865
  %r4868 = load i64, ptr %t4866
  %r4869 = call i64 @rt_wquotient(i64 %r4867, i64 %r4868, i64 7)
  store i64 %r4869, ptr %t4870
  %r4871 = load i64, ptr %t4863
  %r4872 = load i64, ptr %t4870
  %r4873 = icmp sgt i64 %r4871, %r4872
  %r4874 = zext i1 %r4873 to i64
  store i64 %r4874, ptr %t4875
  %r4876 = load i64, ptr %t4875
  %r4877 = icmp ne i64 %r4876, 0
  store i64 zeroinitializer, ptr %t4878
  br i1 %r4877, label %L4879, label %L4881
L4879:
  %r4882 = call i64 @rt_sv_fail()
  store i64 %r4882, ptr %t4883
  store i64 0, ptr %t4878
  br label %L4881
L4881:
  %r4884 = load i64, ptr %t4801
  store i64 %r4884, ptr %t4885
  store i64 16, ptr %t4886
  %r4887 = load i64, ptr %t4885
  %r4888 = load i64, ptr %t4886
  %r4889 = call i64 @rt_wadd(i64 %r4887, i64 %r4888, i64 7)
  store i64 %r4889, ptr %t4890
  %r4891 = load i64, ptr %t4890
  %r4892 = load i64, ptr %t4801
  store i64 %r4892, ptr %t4893
  store i64 16, ptr %t4894
  %r4895 = load i64, ptr %t4893
  %r4896 = load i64, ptr %t4894
  %r4897 = call i64 @rt_wadd(i64 %r4895, i64 %r4896, i64 7)
  store i64 %r4897, ptr %t4898
  %r4899 = load i64, ptr %t4898
  %r4900 = call i64 @rt_peek(i64 %r4899)
  store i64 %r4900, ptr %t4901
  %r4902 = load i64, ptr %t4901
  %r4903 = load i64, ptr %t4861
  store i64 %r4903, ptr %t4904
  store i64 8, ptr %t4905
  %r4906 = load i64, ptr %t4904
  %r4907 = load i64, ptr %t4905
  %r4908 = call i64 @rt_wmul(i64 %r4906, i64 %r4907, i64 7)
  store i64 %r4908, ptr %t4909
  %r4910 = load i64, ptr %t4909
  %r4911 = call i64 @rt_resize(i64 %r4902,i64 %r4910)
  store i64 %r4911, ptr %t4912
  %r4913 = load i64, ptr %t4912
  %r4914 = call i64 @rt_poke(i64 %r4891,i64 %r4913)
  store i64 %r4914, ptr %t4915
  %r4916 = load i64, ptr %t4801
  store i64 %r4916, ptr %t4917
  store i64 8, ptr %t4918
  %r4919 = load i64, ptr %t4917
  %r4920 = load i64, ptr %t4918
  %r4921 = call i64 @rt_wadd(i64 %r4919, i64 %r4920, i64 7)
  store i64 %r4921, ptr %t4922
  %r4923 = load i64, ptr %t4922
  %r4924 = load i64, ptr %t4861
  store i64 %r4924, ptr %t4925
  %r4926 = load i64, ptr %t4925
  %r4927 = call i64 @rt_poke(i64 %r4923,i64 %r4926)
  store i64 %r4927, ptr %t4928
  store i64 0, ptr %t4833
  br label %L4836
L4836:
  %r4929 = load i64, ptr %t4801
  store i64 %r4929, ptr %t4930
  store i64 16, ptr %t4931
  %r4932 = load i64, ptr %t4930
  %r4933 = load i64, ptr %t4931
  %r4934 = call i64 @rt_wadd(i64 %r4932, i64 %r4933, i64 7)
  store i64 %r4934, ptr %t4935
  %r4936 = load i64, ptr %t4935
  %r4937 = call i64 @rt_peek(i64 %r4936)
  store i64 %r4937, ptr %t4938
  %r4939 = load i64, ptr %t4808
  store i64 %r4939, ptr %t4940
  store i64 8, ptr %t4941
  %r4942 = load i64, ptr %t4940
  %r4943 = load i64, ptr %t4941
  %r4944 = call i64 @rt_wmul(i64 %r4942, i64 %r4943, i64 7)
  store i64 %r4944, ptr %t4945
  %r4946 = load i64, ptr %t4938
  %r4947 = load i64, ptr %t4945
  %r4948 = call i64 @rt_wadd(i64 %r4946, i64 %r4947, i64 7)
  store i64 %r4948, ptr %t4949
  %r4950 = load i64, ptr %t4949
  %r4951 = load i64, ptr %t4794
  store i64 %r4951, ptr %t4952
  %r4953 = load i64, ptr %t4952
  %r4954 = call i64 @rt_poke(i64 %r4950,i64 %r4953)
  store i64 %r4954, ptr %t4955
  %r4956 = load i64, ptr %t4801
  store i64 %r4956, ptr %t4957
  %r4958 = load i64, ptr %t4957
  %r4959 = load i64, ptr %t4808
  store i64 %r4959, ptr %t4960
  store i64 1, ptr %t4961
  %r4962 = load i64, ptr %t4960
  %r4963 = load i64, ptr %t4961
  %r4964 = call i64 @rt_wadd(i64 %r4962, i64 %r4963, i64 7)
  store i64 %r4964, ptr %t4965
  %r4966 = load i64, ptr %t4965
  %r4967 = call i64 @rt_poke(i64 %r4958,i64 %r4966)
  store i64 %r4967, ptr %t4968
  store i64 0, ptr %t4969
  %r4970 = load i64, ptr %t4969
  ret i64 %r4970
}
define i64 @rt_oob(i64 %a114) {
entry:
  %t4971 = alloca i64
  %t4973 = alloca i64
  %t4975 = alloca i64
  %t4977 = alloca i64
  %t4980 = alloca i64
  %t4982 = alloca i64
  store i64 %a114, ptr %t4971
  %r4972 = call i64 @rt_m_prefix()
  store i64 %r4972, ptr %t4973
  %r4974 = call i64 @rt_m_oob()
  store i64 %r4974, ptr %t4975
  %r4976 = load i64, ptr %t4971
  store i64 %r4976, ptr %t4977
  %r4978 = load i64, ptr %t4977
  %r4979 = call i64 @rt_err_int(i64 %r4978)
  store i64 %r4979, ptr %t4980
  %r4981 = call i64 @rt_die()
  store i64 %r4981, ptr %t4982
  %r4983 = load i64, ptr %t4982
  ret i64 %r4983
}
define i64 @rt_vec_get(i64 %a115,i64 %a116) {
entry:
  %t4984 = alloca i64
  %t4985 = alloca i64
  %t4987 = alloca i64
  %t4990 = alloca i64
  %t4992 = alloca i64
  %t4994 = alloca i64
  %t4995 = alloca i64
  %t5000 = alloca i64
  %t5002 = alloca i64
  %t5008 = alloca i64
  %t5010 = alloca i64
  %t5013 = alloca i64
  %t5018 = alloca i64
  %t5027 = alloca i64
  %t5030 = alloca i64
  %t5033 = alloca i64
  %t5022 = alloca i64
  %t5035 = alloca i64
  %t5036 = alloca i64
  %t5040 = alloca i64
  %t5043 = alloca i64
  %t5045 = alloca i64
  %t5046 = alloca i64
  %t5050 = alloca i64
  %t5054 = alloca i64
  %t5057 = alloca i64
  store i64 %a115, ptr %t4984
  store i64 %a116, ptr %t4985
  %r4986 = load i64, ptr %t4984
  store i64 %r4986, ptr %t4987
  %r4988 = load i64, ptr %t4987
  %r4989 = call i64 @rt_vec_obj(i64 %r4988)
  store i64 %r4989, ptr %t4990
  %r4991 = load i64, ptr %t4990
  store i64 %r4991, ptr %t4992
  %r4993 = load i64, ptr %t4985
  store i64 %r4993, ptr %t4994
  store i64 0, ptr %t4995
  %r4996 = load i64, ptr %t4994
  %r4997 = load i64, ptr %t4995
  %r4998 = icmp slt i64 %r4996, %r4997
  %r4999 = zext i1 %r4998 to i64
  store i64 %r4999, ptr %t5000
  %r5001 = load i64, ptr %t5000
  store i64 %r5001, ptr %t5002
  %r5003 = load i64, ptr %t5002
  %r5004 = icmp ne i64 %r5003, 0
  br i1 %r5004, label %L5006, label %L5005
L5005:
  %r5007 = load i64, ptr %t4985
  store i64 %r5007, ptr %t5008
  %r5009 = load i64, ptr %t4992
  store i64 %r5009, ptr %t5010
  %r5011 = load i64, ptr %t5010
  %r5012 = call i64 @rt_peek(i64 %r5011)
  store i64 %r5012, ptr %t5013
  %r5014 = load i64, ptr %t5008
  %r5015 = load i64, ptr %t5013
  %r5016 = icmp sge i64 %r5014, %r5015
  %r5017 = zext i1 %r5016 to i64
  store i64 %r5017, ptr %t5018
  %r5019 = load i64, ptr %t5018
  store i64 %r5019, ptr %t5002
  br label %L5006
L5006:
  %r5020 = load i64, ptr %t5002
  %r5021 = icmp ne i64 %r5020, 0
  store i64 zeroinitializer, ptr %t5022
  br i1 %r5021, label %L5023, label %L5025
L5023:
  %r5026 = load i64, ptr %t4992
  store i64 %r5026, ptr %t5027
  %r5028 = load i64, ptr %t5027
  %r5029 = call i64 @rt_peek(i64 %r5028)
  store i64 %r5029, ptr %t5030
  %r5031 = load i64, ptr %t5030
  %r5032 = call i64 @rt_oob(i64 %r5031)
  store i64 %r5032, ptr %t5033
  store i64 0, ptr %t5022
  br label %L5025
L5025:
  %r5034 = load i64, ptr %t4992
  store i64 %r5034, ptr %t5035
  store i64 16, ptr %t5036
  %r5037 = load i64, ptr %t5035
  %r5038 = load i64, ptr %t5036
  %r5039 = call i64 @rt_wadd(i64 %r5037, i64 %r5038, i64 7)
  store i64 %r5039, ptr %t5040
  %r5041 = load i64, ptr %t5040
  %r5042 = call i64 @rt_peek(i64 %r5041)
  store i64 %r5042, ptr %t5043
  %r5044 = load i64, ptr %t4985
  store i64 %r5044, ptr %t5045
  store i64 8, ptr %t5046
  %r5047 = load i64, ptr %t5045
  %r5048 = load i64, ptr %t5046
  %r5049 = call i64 @rt_wmul(i64 %r5047, i64 %r5048, i64 7)
  store i64 %r5049, ptr %t5050
  %r5051 = load i64, ptr %t5043
  %r5052 = load i64, ptr %t5050
  %r5053 = call i64 @rt_wadd(i64 %r5051, i64 %r5052, i64 7)
  store i64 %r5053, ptr %t5054
  %r5055 = load i64, ptr %t5054
  %r5056 = call i64 @rt_peek(i64 %r5055)
  store i64 %r5056, ptr %t5057
  %r5058 = load i64, ptr %t5057
  ret i64 %r5058
}
define i64 @rt_vec_set(i64 %a117,i64 %a118,i64 %a119) {
entry:
  %t5059 = alloca i64
  %t5060 = alloca i64
  %t5061 = alloca i64
  %t5063 = alloca i64
  %t5066 = alloca i64
  %t5068 = alloca i64
  %t5070 = alloca i64
  %t5071 = alloca i64
  %t5076 = alloca i64
  %t5078 = alloca i64
  %t5084 = alloca i64
  %t5086 = alloca i64
  %t5089 = alloca i64
  %t5094 = alloca i64
  %t5103 = alloca i64
  %t5106 = alloca i64
  %t5109 = alloca i64
  %t5098 = alloca i64
  %t5111 = alloca i64
  %t5112 = alloca i64
  %t5116 = alloca i64
  %t5119 = alloca i64
  %t5121 = alloca i64
  %t5122 = alloca i64
  %t5126 = alloca i64
  %t5130 = alloca i64
  %t5133 = alloca i64
  %t5136 = alloca i64
  %t5137 = alloca i64
  store i64 %a117, ptr %t5059
  store i64 %a118, ptr %t5060
  store i64 %a119, ptr %t5061
  %r5062 = load i64, ptr %t5059
  store i64 %r5062, ptr %t5063
  %r5064 = load i64, ptr %t5063
  %r5065 = call i64 @rt_vec_obj(i64 %r5064)
  store i64 %r5065, ptr %t5066
  %r5067 = load i64, ptr %t5066
  store i64 %r5067, ptr %t5068
  %r5069 = load i64, ptr %t5060
  store i64 %r5069, ptr %t5070
  store i64 0, ptr %t5071
  %r5072 = load i64, ptr %t5070
  %r5073 = load i64, ptr %t5071
  %r5074 = icmp slt i64 %r5072, %r5073
  %r5075 = zext i1 %r5074 to i64
  store i64 %r5075, ptr %t5076
  %r5077 = load i64, ptr %t5076
  store i64 %r5077, ptr %t5078
  %r5079 = load i64, ptr %t5078
  %r5080 = icmp ne i64 %r5079, 0
  br i1 %r5080, label %L5082, label %L5081
L5081:
  %r5083 = load i64, ptr %t5060
  store i64 %r5083, ptr %t5084
  %r5085 = load i64, ptr %t5068
  store i64 %r5085, ptr %t5086
  %r5087 = load i64, ptr %t5086
  %r5088 = call i64 @rt_peek(i64 %r5087)
  store i64 %r5088, ptr %t5089
  %r5090 = load i64, ptr %t5084
  %r5091 = load i64, ptr %t5089
  %r5092 = icmp sge i64 %r5090, %r5091
  %r5093 = zext i1 %r5092 to i64
  store i64 %r5093, ptr %t5094
  %r5095 = load i64, ptr %t5094
  store i64 %r5095, ptr %t5078
  br label %L5082
L5082:
  %r5096 = load i64, ptr %t5078
  %r5097 = icmp ne i64 %r5096, 0
  store i64 zeroinitializer, ptr %t5098
  br i1 %r5097, label %L5099, label %L5101
L5099:
  %r5102 = load i64, ptr %t5068
  store i64 %r5102, ptr %t5103
  %r5104 = load i64, ptr %t5103
  %r5105 = call i64 @rt_peek(i64 %r5104)
  store i64 %r5105, ptr %t5106
  %r5107 = load i64, ptr %t5106
  %r5108 = call i64 @rt_oob(i64 %r5107)
  store i64 %r5108, ptr %t5109
  store i64 0, ptr %t5098
  br label %L5101
L5101:
  %r5110 = load i64, ptr %t5068
  store i64 %r5110, ptr %t5111
  store i64 16, ptr %t5112
  %r5113 = load i64, ptr %t5111
  %r5114 = load i64, ptr %t5112
  %r5115 = call i64 @rt_wadd(i64 %r5113, i64 %r5114, i64 7)
  store i64 %r5115, ptr %t5116
  %r5117 = load i64, ptr %t5116
  %r5118 = call i64 @rt_peek(i64 %r5117)
  store i64 %r5118, ptr %t5119
  %r5120 = load i64, ptr %t5060
  store i64 %r5120, ptr %t5121
  store i64 8, ptr %t5122
  %r5123 = load i64, ptr %t5121
  %r5124 = load i64, ptr %t5122
  %r5125 = call i64 @rt_wmul(i64 %r5123, i64 %r5124, i64 7)
  store i64 %r5125, ptr %t5126
  %r5127 = load i64, ptr %t5119
  %r5128 = load i64, ptr %t5126
  %r5129 = call i64 @rt_wadd(i64 %r5127, i64 %r5128, i64 7)
  store i64 %r5129, ptr %t5130
  %r5131 = load i64, ptr %t5130
  %r5132 = load i64, ptr %t5061
  store i64 %r5132, ptr %t5133
  %r5134 = load i64, ptr %t5133
  %r5135 = call i64 @rt_poke(i64 %r5131,i64 %r5134)
  store i64 %r5135, ptr %t5136
  store i64 0, ptr %t5137
  %r5138 = load i64, ptr %t5137
  ret i64 %r5138
}
define i64 @rt_vec_pushk(i64 %a120,i64 %a121,i64 %a122) {
entry:
  %t5139 = alloca i64
  %t5140 = alloca i64
  %t5141 = alloca i64
  %t5143 = alloca i64
  %t5146 = alloca i64
  %t5147 = alloca i64
  %t5151 = alloca i64
  %t5154 = alloca i64
  %t5157 = alloca i64
  %t5159 = alloca i64
  %t5162 = alloca i64
  %t5165 = alloca i64
  store i64 %a120, ptr %t5139
  store i64 %a121, ptr %t5140
  store i64 %a122, ptr %t5141
  %r5142 = load i64, ptr %t5139
  store i64 %r5142, ptr %t5143
  %r5144 = load i64, ptr %t5143
  %r5145 = call i64 @rt_vec_obj(i64 %r5144)
  store i64 %r5145, ptr %t5146
  store i64 24, ptr %t5147
  %r5148 = load i64, ptr %t5146
  %r5149 = load i64, ptr %t5147
  %r5150 = call i64 @rt_wadd(i64 %r5148, i64 %r5149, i64 7)
  store i64 %r5150, ptr %t5151
  %r5152 = load i64, ptr %t5151
  %r5153 = load i64, ptr %t5141
  store i64 %r5153, ptr %t5154
  %r5155 = load i64, ptr %t5154
  %r5156 = call i64 @rt_poke(i64 %r5152,i64 %r5155)
  store i64 %r5156, ptr %t5157
  %r5158 = load i64, ptr %t5139
  store i64 %r5158, ptr %t5159
  %r5160 = load i64, ptr %t5159
  %r5161 = load i64, ptr %t5140
  store i64 %r5161, ptr %t5162
  %r5163 = load i64, ptr %t5162
  %r5164 = call i64 @rt_vec_push(i64 %r5160,i64 %r5163)
  store i64 %r5164, ptr %t5165
  %r5166 = load i64, ptr %t5165
  ret i64 %r5166
}
define i64 @rt_vec_set_own(i64 %a123,i64 %a124,i64 %a125,i64 %a126) {
entry:
  %t5167 = alloca i64
  %t5168 = alloca i64
  %t5169 = alloca i64
  %t5170 = alloca i64
  %t5172 = alloca i64
  %t5175 = alloca i64
  %t5177 = alloca i64
  %t5179 = alloca i64
  %t5180 = alloca i64
  %t5185 = alloca i64
  %t5187 = alloca i64
  %t5193 = alloca i64
  %t5195 = alloca i64
  %t5198 = alloca i64
  %t5203 = alloca i64
  %t5212 = alloca i64
  %t5215 = alloca i64
  %t5218 = alloca i64
  %t5207 = alloca i64
  %t5220 = alloca i64
  %t5221 = alloca i64
  %t5225 = alloca i64
  %t5228 = alloca i64
  %t5231 = alloca i64
  %t5233 = alloca i64
  %t5234 = alloca i64
  %t5238 = alloca i64
  %t5241 = alloca i64
  %t5243 = alloca i64
  %t5244 = alloca i64
  %t5248 = alloca i64
  %t5252 = alloca i64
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
  %t5278 = alloca i64
  store i64 %a123, ptr %t5167
  store i64 %a124, ptr %t5168
  store i64 %a125, ptr %t5169
  store i64 %a126, ptr %t5170
  %r5171 = load i64, ptr %t5167
  store i64 %r5171, ptr %t5172
  %r5173 = load i64, ptr %t5172
  %r5174 = call i64 @rt_vec_obj(i64 %r5173)
  store i64 %r5174, ptr %t5175
  %r5176 = load i64, ptr %t5175
  store i64 %r5176, ptr %t5177
  %r5178 = load i64, ptr %t5168
  store i64 %r5178, ptr %t5179
  store i64 0, ptr %t5180
  %r5181 = load i64, ptr %t5179
  %r5182 = load i64, ptr %t5180
  %r5183 = icmp slt i64 %r5181, %r5182
  %r5184 = zext i1 %r5183 to i64
  store i64 %r5184, ptr %t5185
  %r5186 = load i64, ptr %t5185
  store i64 %r5186, ptr %t5187
  %r5188 = load i64, ptr %t5187
  %r5189 = icmp ne i64 %r5188, 0
  br i1 %r5189, label %L5191, label %L5190
L5190:
  %r5192 = load i64, ptr %t5168
  store i64 %r5192, ptr %t5193
  %r5194 = load i64, ptr %t5177
  store i64 %r5194, ptr %t5195
  %r5196 = load i64, ptr %t5195
  %r5197 = call i64 @rt_peek(i64 %r5196)
  store i64 %r5197, ptr %t5198
  %r5199 = load i64, ptr %t5193
  %r5200 = load i64, ptr %t5198
  %r5201 = icmp sge i64 %r5199, %r5200
  %r5202 = zext i1 %r5201 to i64
  store i64 %r5202, ptr %t5203
  %r5204 = load i64, ptr %t5203
  store i64 %r5204, ptr %t5187
  br label %L5191
L5191:
  %r5205 = load i64, ptr %t5187
  %r5206 = icmp ne i64 %r5205, 0
  store i64 zeroinitializer, ptr %t5207
  br i1 %r5206, label %L5208, label %L5210
L5208:
  %r5211 = load i64, ptr %t5177
  store i64 %r5211, ptr %t5212
  %r5213 = load i64, ptr %t5212
  %r5214 = call i64 @rt_peek(i64 %r5213)
  store i64 %r5214, ptr %t5215
  %r5216 = load i64, ptr %t5215
  %r5217 = call i64 @rt_oob(i64 %r5216)
  store i64 %r5217, ptr %t5218
  store i64 0, ptr %t5207
  br label %L5210
L5210:
  %r5219 = load i64, ptr %t5177
  store i64 %r5219, ptr %t5220
  store i64 24, ptr %t5221
  %r5222 = load i64, ptr %t5220
  %r5223 = load i64, ptr %t5221
  %r5224 = call i64 @rt_wadd(i64 %r5222, i64 %r5223, i64 7)
  store i64 %r5224, ptr %t5225
  %r5226 = load i64, ptr %t5225
  %r5227 = load i64, ptr %t5170
  store i64 %r5227, ptr %t5228
  %r5229 = load i64, ptr %t5228
  %r5230 = call i64 @rt_poke(i64 %r5226,i64 %r5229)
  store i64 %r5230, ptr %t5231
  %r5232 = load i64, ptr %t5177
  store i64 %r5232, ptr %t5233
  store i64 16, ptr %t5234
  %r5235 = load i64, ptr %t5233
  %r5236 = load i64, ptr %t5234
  %r5237 = call i64 @rt_wadd(i64 %r5235, i64 %r5236, i64 7)
  store i64 %r5237, ptr %t5238
  %r5239 = load i64, ptr %t5238
  %r5240 = call i64 @rt_peek(i64 %r5239)
  store i64 %r5240, ptr %t5241
  %r5242 = load i64, ptr %t5168
  store i64 %r5242, ptr %t5243
  store i64 8, ptr %t5244
  %r5245 = load i64, ptr %t5243
  %r5246 = load i64, ptr %t5244
  %r5247 = call i64 @rt_wmul(i64 %r5245, i64 %r5246, i64 7)
  store i64 %r5247, ptr %t5248
  %r5249 = load i64, ptr %t5241
  %r5250 = load i64, ptr %t5248
  %r5251 = call i64 @rt_wadd(i64 %r5249, i64 %r5250, i64 7)
  store i64 %r5251, ptr %t5252
  %r5253 = load i64, ptr %t5252
  store i64 %r5253, ptr %t5254
  %r5255 = load i64, ptr %t5254
  store i64 %r5255, ptr %t5256
  %r5257 = load i64, ptr %t5256
  %r5258 = call i64 @rt_peek(i64 %r5257)
  store i64 %r5258, ptr %t5259
  %r5260 = load i64, ptr %t5259
  store i64 %r5260, ptr %t5261
  %r5262 = load i64, ptr %t5254
  store i64 %r5262, ptr %t5263
  %r5264 = load i64, ptr %t5263
  %r5265 = load i64, ptr %t5169
  store i64 %r5265, ptr %t5266
  %r5267 = load i64, ptr %t5266
  %r5268 = call i64 @rt_poke(i64 %r5264,i64 %r5267)
  store i64 %r5268, ptr %t5269
  %r5270 = load i64, ptr %t5170
  store i64 %r5270, ptr %t5271
  %r5272 = load i64, ptr %t5271
  %r5273 = load i64, ptr %t5261
  store i64 %r5273, ptr %t5274
  %r5275 = load i64, ptr %t5274
  %r5276 = call i64 @rt_vec_drop_elem(i64 %r5272,i64 %r5275)
  store i64 %r5276, ptr %t5277
  store i64 0, ptr %t5278
  %r5279 = load i64, ptr %t5278
  ret i64 %r5279
}
define i64 @rt_vec_repeat(i64 %a127,i64 %a128,i64 %a129,i64 %a130) {
entry:
  %t5280 = alloca i64
  %t5281 = alloca i64
  %t5282 = alloca i64
  %t5283 = alloca i64
  %t5285 = alloca i64
  %t5286 = alloca i64
  %t5291 = alloca i64
  %t5299 = alloca i64
  %t5302 = alloca i64
  %t5305 = alloca i64
  %t5306 = alloca i64
  %t5294 = alloca i64
  %t5310 = alloca i64
  %t5313 = alloca i64
  %t5316 = alloca i64
  %t5319 = alloca i64
  %t5320 = alloca i64
  %t5322 = alloca i64
  %t5327 = alloca i64
  %t5329 = alloca i64
  %t5334 = alloca i64
  %t5338 = alloca i64
  %t5341 = alloca i64
  %t5344 = alloca i64
  %t5347 = alloca i64
  %t5350 = alloca i64
  %t5351 = alloca i64
  %t5355 = alloca i64
  %t5357 = alloca i64
  store i64 %a127, ptr %t5280
  store i64 %a128, ptr %t5281
  store i64 %a129, ptr %t5282
  store i64 %a130, ptr %t5283
  %r5284 = load i64, ptr %t5283
  store i64 %r5284, ptr %t5285
  store i64 0, ptr %t5286
  %r5287 = load i64, ptr %t5285
  %r5288 = load i64, ptr %t5286
  %r5289 = icmp sle i64 %r5287, %r5288
  %r5290 = zext i1 %r5289 to i64
  store i64 %r5290, ptr %t5291
  %r5292 = load i64, ptr %t5291
  %r5293 = icmp ne i64 %r5292, 0
  store i64 zeroinitializer, ptr %t5294
  br i1 %r5293, label %L5295, label %L5297
L5295:
  %r5298 = load i64, ptr %t5282
  store i64 %r5298, ptr %t5299
  %r5300 = load i64, ptr %t5299
  %r5301 = load i64, ptr %t5281
  store i64 %r5301, ptr %t5302
  %r5303 = load i64, ptr %t5302
  %r5304 = call i64 @rt_vec_drop_elem(i64 %r5300,i64 %r5303)
  store i64 %r5304, ptr %t5305
  store i64 0, ptr %t5306
  %r5307 = load i64, ptr %t5306
  ret i64 %r5307
L5308:
  store i64 0, ptr %t5294
  br label %L5297
L5297:
  %r5309 = load i64, ptr %t5280
  store i64 %r5309, ptr %t5310
  %r5311 = load i64, ptr %t5310
  %r5312 = load i64, ptr %t5281
  store i64 %r5312, ptr %t5313
  %r5314 = load i64, ptr %t5313
  %r5315 = load i64, ptr %t5282
  store i64 %r5315, ptr %t5316
  %r5317 = load i64, ptr %t5316
  %r5318 = call i64 @rt_vec_pushk(i64 %r5311,i64 %r5314,i64 %r5317)
  store i64 %r5318, ptr %t5319
  store i64 1, ptr %t5320
  %r5321 = load i64, ptr %t5320
  store i64 %r5321, ptr %t5322
  br label %L5323
L5323:
  %r5326 = load i64, ptr %t5322
  store i64 %r5326, ptr %t5327
  %r5328 = load i64, ptr %t5283
  store i64 %r5328, ptr %t5329
  %r5330 = load i64, ptr %t5327
  %r5331 = load i64, ptr %t5329
  %r5332 = icmp slt i64 %r5330, %r5331
  %r5333 = zext i1 %r5332 to i64
  store i64 %r5333, ptr %t5334
  %r5335 = load i64, ptr %t5334
  %r5336 = icmp ne i64 %r5335, 0
  br i1 %r5336, label %L5324, label %L5325
L5324:
  %r5337 = load i64, ptr %t5280
  store i64 %r5337, ptr %t5338
  %r5339 = load i64, ptr %t5338
  %r5340 = load i64, ptr %t5282
  store i64 %r5340, ptr %t5341
  %r5342 = load i64, ptr %t5341
  %r5343 = load i64, ptr %t5281
  store i64 %r5343, ptr %t5344
  %r5345 = load i64, ptr %t5344
  %r5346 = call i64 @rt_vec_copy_elem(i64 %r5342,i64 %r5345)
  store i64 %r5346, ptr %t5347
  %r5348 = load i64, ptr %t5347
  %r5349 = call i64 @rt_vec_push(i64 %r5339,i64 %r5348)
  store i64 %r5349, ptr %t5350
  store i64 1, ptr %t5351
  %r5352 = load i64, ptr %t5322
  %r5353 = load i64, ptr %t5351
  %r5354 = call i64 @rt_wadd(i64 %r5352, i64 %r5353, i64 7)
  store i64 %r5354, ptr %t5355
  %r5356 = load i64, ptr %t5355
  store i64 %r5356, ptr %t5322
  br label %L5323
L5325:
  store i64 0, ptr %t5357
  %r5358 = load i64, ptr %t5357
  ret i64 %r5358
}
define i64 @rt_vec_equal(i64 %a131,i64 %a132) {
entry:
  %t5359 = alloca i64
  %t5360 = alloca i64
  %t5362 = alloca i64
  %t5365 = alloca i64
  %t5367 = alloca i64
  %t5369 = alloca i64
  %t5372 = alloca i64
  %t5374 = alloca i64
  %t5376 = alloca i64
  %t5379 = alloca i64
  %t5381 = alloca i64
  %t5383 = alloca i64
  %t5385 = alloca i64
  %t5388 = alloca i64
  %t5393 = alloca i64
  %t5400 = alloca i64
  %t5396 = alloca i64
  %t5404 = alloca i64
  %t5405 = alloca i64
  %t5409 = alloca i64
  %t5412 = alloca i64
  %t5414 = alloca i64
  %t5415 = alloca i64
  %t5417 = alloca i64
  %t5422 = alloca i64
  %t5424 = alloca i64
  %t5429 = alloca i64
  %t5433 = alloca i64
  %t5436 = alloca i64
  %t5437 = alloca i64
  %t5441 = alloca i64
  %t5444 = alloca i64
  %t5446 = alloca i64
  %t5447 = alloca i64
  %t5451 = alloca i64
  %t5455 = alloca i64
  %t5458 = alloca i64
  %t5460 = alloca i64
  %t5462 = alloca i64
  %t5465 = alloca i64
  %t5466 = alloca i64
  %t5470 = alloca i64
  %t5473 = alloca i64
  %t5475 = alloca i64
  %t5476 = alloca i64
  %t5480 = alloca i64
  %t5484 = alloca i64
  %t5487 = alloca i64
  %t5489 = alloca i64
  %t5491 = alloca i64
  %t5492 = alloca i64
  %t5497 = alloca i64
  %t5505 = alloca i64
  %t5508 = alloca i64
  %t5511 = alloca i64
  %t5512 = alloca i64
  %t5517 = alloca i64
  %t5524 = alloca i64
  %t5520 = alloca i64
  %t5529 = alloca i64
  %t5531 = alloca i64
  %t5536 = alloca i64
  %t5543 = alloca i64
  %t5539 = alloca i64
  %t5500 = alloca i64
  %t5547 = alloca i64
  %t5551 = alloca i64
  %t5553 = alloca i64
  store i64 %a131, ptr %t5359
  store i64 %a132, ptr %t5360
  %r5361 = load i64, ptr %t5359
  store i64 %r5361, ptr %t5362
  %r5363 = load i64, ptr %t5362
  %r5364 = call i64 @rt_vec_obj(i64 %r5363)
  store i64 %r5364, ptr %t5365
  %r5366 = load i64, ptr %t5365
  store i64 %r5366, ptr %t5367
  %r5368 = load i64, ptr %t5360
  store i64 %r5368, ptr %t5369
  %r5370 = load i64, ptr %t5369
  %r5371 = call i64 @rt_vec_obj(i64 %r5370)
  store i64 %r5371, ptr %t5372
  %r5373 = load i64, ptr %t5372
  store i64 %r5373, ptr %t5374
  %r5375 = load i64, ptr %t5367
  store i64 %r5375, ptr %t5376
  %r5377 = load i64, ptr %t5376
  %r5378 = call i64 @rt_peek(i64 %r5377)
  store i64 %r5378, ptr %t5379
  %r5380 = load i64, ptr %t5379
  store i64 %r5380, ptr %t5381
  %r5382 = load i64, ptr %t5381
  store i64 %r5382, ptr %t5383
  %r5384 = load i64, ptr %t5374
  store i64 %r5384, ptr %t5385
  %r5386 = load i64, ptr %t5385
  %r5387 = call i64 @rt_peek(i64 %r5386)
  store i64 %r5387, ptr %t5388
  %r5389 = load i64, ptr %t5383
  %r5390 = load i64, ptr %t5388
  %r5391 = icmp ne i64 %r5389, %r5390
  %r5392 = zext i1 %r5391 to i64
  store i64 %r5392, ptr %t5393
  %r5394 = load i64, ptr %t5393
  %r5395 = icmp ne i64 %r5394, 0
  store i64 zeroinitializer, ptr %t5396
  br i1 %r5395, label %L5397, label %L5399
L5397:
  store i64 0, ptr %t5400
  %r5401 = load i64, ptr %t5400
  ret i64 %r5401
L5402:
  store i64 0, ptr %t5396
  br label %L5399
L5399:
  %r5403 = load i64, ptr %t5367
  store i64 %r5403, ptr %t5404
  store i64 24, ptr %t5405
  %r5406 = load i64, ptr %t5404
  %r5407 = load i64, ptr %t5405
  %r5408 = call i64 @rt_wadd(i64 %r5406, i64 %r5407, i64 7)
  store i64 %r5408, ptr %t5409
  %r5410 = load i64, ptr %t5409
  %r5411 = call i64 @rt_peek(i64 %r5410)
  store i64 %r5411, ptr %t5412
  %r5413 = load i64, ptr %t5412
  store i64 %r5413, ptr %t5414
  store i64 0, ptr %t5415
  %r5416 = load i64, ptr %t5415
  store i64 %r5416, ptr %t5417
  br label %L5418
L5418:
  %r5421 = load i64, ptr %t5417
  store i64 %r5421, ptr %t5422
  %r5423 = load i64, ptr %t5381
  store i64 %r5423, ptr %t5424
  %r5425 = load i64, ptr %t5422
  %r5426 = load i64, ptr %t5424
  %r5427 = icmp slt i64 %r5425, %r5426
  %r5428 = zext i1 %r5427 to i64
  store i64 %r5428, ptr %t5429
  %r5430 = load i64, ptr %t5429
  %r5431 = icmp ne i64 %r5430, 0
  br i1 %r5431, label %L5419, label %L5420
L5419:
  %r5432 = load i64, ptr %t5359
  store i64 %r5432, ptr %t5433
  %r5434 = load i64, ptr %t5433
  %r5435 = call i64 @rt_v_slot(i64 %r5434)
  store i64 %r5435, ptr %t5436
  store i64 16, ptr %t5437
  %r5438 = load i64, ptr %t5436
  %r5439 = load i64, ptr %t5437
  %r5440 = call i64 @rt_wadd(i64 %r5438, i64 %r5439, i64 7)
  store i64 %r5440, ptr %t5441
  %r5442 = load i64, ptr %t5441
  %r5443 = call i64 @rt_peek(i64 %r5442)
  store i64 %r5443, ptr %t5444
  %r5445 = load i64, ptr %t5417
  store i64 %r5445, ptr %t5446
  store i64 8, ptr %t5447
  %r5448 = load i64, ptr %t5446
  %r5449 = load i64, ptr %t5447
  %r5450 = call i64 @rt_wmul(i64 %r5448, i64 %r5449, i64 7)
  store i64 %r5450, ptr %t5451
  %r5452 = load i64, ptr %t5444
  %r5453 = load i64, ptr %t5451
  %r5454 = call i64 @rt_wadd(i64 %r5452, i64 %r5453, i64 7)
  store i64 %r5454, ptr %t5455
  %r5456 = load i64, ptr %t5455
  %r5457 = call i64 @rt_peek(i64 %r5456)
  store i64 %r5457, ptr %t5458
  %r5459 = load i64, ptr %t5458
  store i64 %r5459, ptr %t5460
  %r5461 = load i64, ptr %t5360
  store i64 %r5461, ptr %t5462
  %r5463 = load i64, ptr %t5462
  %r5464 = call i64 @rt_v_slot(i64 %r5463)
  store i64 %r5464, ptr %t5465
  store i64 16, ptr %t5466
  %r5467 = load i64, ptr %t5465
  %r5468 = load i64, ptr %t5466
  %r5469 = call i64 @rt_wadd(i64 %r5467, i64 %r5468, i64 7)
  store i64 %r5469, ptr %t5470
  %r5471 = load i64, ptr %t5470
  %r5472 = call i64 @rt_peek(i64 %r5471)
  store i64 %r5472, ptr %t5473
  %r5474 = load i64, ptr %t5417
  store i64 %r5474, ptr %t5475
  store i64 8, ptr %t5476
  %r5477 = load i64, ptr %t5475
  %r5478 = load i64, ptr %t5476
  %r5479 = call i64 @rt_wmul(i64 %r5477, i64 %r5478, i64 7)
  store i64 %r5479, ptr %t5480
  %r5481 = load i64, ptr %t5473
  %r5482 = load i64, ptr %t5480
  %r5483 = call i64 @rt_wadd(i64 %r5481, i64 %r5482, i64 7)
  store i64 %r5483, ptr %t5484
  %r5485 = load i64, ptr %t5484
  %r5486 = call i64 @rt_peek(i64 %r5485)
  store i64 %r5486, ptr %t5487
  %r5488 = load i64, ptr %t5487
  store i64 %r5488, ptr %t5489
  %r5490 = load i64, ptr %t5414
  store i64 %r5490, ptr %t5491
  store i64 1000000, ptr %t5492
  %r5493 = load i64, ptr %t5491
  %r5494 = load i64, ptr %t5492
  %r5495 = icmp sge i64 %r5493, %r5494
  %r5496 = zext i1 %r5495 to i64
  store i64 %r5496, ptr %t5497
  %r5498 = load i64, ptr %t5497
  %r5499 = icmp ne i64 %r5498, 0
  store i64 zeroinitializer, ptr %t5500
  br i1 %r5499, label %L5501, label %L5502
L5501:
  %r5504 = load i64, ptr %t5460
  store i64 %r5504, ptr %t5505
  %r5506 = load i64, ptr %t5505
  %r5507 = load i64, ptr %t5489
  store i64 %r5507, ptr %t5508
  %r5509 = load i64, ptr %t5508
  %r5510 = call i64 @rt_vec_equal(i64 %r5506,i64 %r5509)
  store i64 %r5510, ptr %t5511
  store i64 0, ptr %t5512
  %r5513 = load i64, ptr %t5511
  %r5514 = load i64, ptr %t5512
  %r5515 = icmp eq i64 %r5513, %r5514
  %r5516 = zext i1 %r5515 to i64
  store i64 %r5516, ptr %t5517
  %r5518 = load i64, ptr %t5517
  %r5519 = icmp ne i64 %r5518, 0
  store i64 zeroinitializer, ptr %t5520
  br i1 %r5519, label %L5521, label %L5523
L5521:
  store i64 0, ptr %t5524
  %r5525 = load i64, ptr %t5524
  ret i64 %r5525
L5526:
  store i64 0, ptr %t5520
  br label %L5523
L5523:
  %r5527 = load i64, ptr %t5520
  store i64 %r5527, ptr %t5500
  br label %L5503
L5502:
  %r5528 = load i64, ptr %t5460
  store i64 %r5528, ptr %t5529
  %r5530 = load i64, ptr %t5489
  store i64 %r5530, ptr %t5531
  %r5532 = load i64, ptr %t5529
  %r5533 = load i64, ptr %t5531
  %r5534 = icmp ne i64 %r5532, %r5533
  %r5535 = zext i1 %r5534 to i64
  store i64 %r5535, ptr %t5536
  %r5537 = load i64, ptr %t5536
  %r5538 = icmp ne i64 %r5537, 0
  store i64 zeroinitializer, ptr %t5539
  br i1 %r5538, label %L5540, label %L5542
L5540:
  store i64 0, ptr %t5543
  %r5544 = load i64, ptr %t5543
  ret i64 %r5544
L5545:
  store i64 0, ptr %t5539
  br label %L5542
L5542:
  %r5546 = load i64, ptr %t5539
  store i64 %r5546, ptr %t5500
  br label %L5503
L5503:
  store i64 1, ptr %t5547
  %r5548 = load i64, ptr %t5417
  %r5549 = load i64, ptr %t5547
  %r5550 = call i64 @rt_wadd(i64 %r5548, i64 %r5549, i64 7)
  store i64 %r5550, ptr %t5551
  %r5552 = load i64, ptr %t5551
  store i64 %r5552, ptr %t5417
  br label %L5418
L5420:
  store i64 1, ptr %t5553
  %r5554 = load i64, ptr %t5553
  ret i64 %r5554
}
define i64 @rt_vec_pop(i64 %a133) {
entry:
  %t5555 = alloca i64
  %t5557 = alloca i64
  %t5560 = alloca i64
  %t5562 = alloca i64
  %t5564 = alloca i64
  %t5567 = alloca i64
  %t5569 = alloca i64
  %t5571 = alloca i64
  %t5572 = alloca i64
  %t5577 = alloca i64
  %t5585 = alloca i64
  %t5587 = alloca i64
  %t5589 = alloca i64
  %t5580 = alloca i64
  %t5591 = alloca i64
  %t5594 = alloca i64
  %t5595 = alloca i64
  %t5599 = alloca i64
  %t5602 = alloca i64
  %t5604 = alloca i64
  %t5605 = alloca i64
  %t5609 = alloca i64
  %t5612 = alloca i64
  %t5614 = alloca i64
  %t5615 = alloca i64
  %t5619 = alloca i64
  %t5620 = alloca i64
  %t5624 = alloca i64
  %t5628 = alloca i64
  %t5631 = alloca i64
  store i64 %a133, ptr %t5555
  %r5556 = load i64, ptr %t5555
  store i64 %r5556, ptr %t5557
  %r5558 = load i64, ptr %t5557
  %r5559 = call i64 @rt_vec_obj(i64 %r5558)
  store i64 %r5559, ptr %t5560
  %r5561 = load i64, ptr %t5560
  store i64 %r5561, ptr %t5562
  %r5563 = load i64, ptr %t5562
  store i64 %r5563, ptr %t5564
  %r5565 = load i64, ptr %t5564
  %r5566 = call i64 @rt_peek(i64 %r5565)
  store i64 %r5566, ptr %t5567
  %r5568 = load i64, ptr %t5567
  store i64 %r5568, ptr %t5569
  %r5570 = load i64, ptr %t5569
  store i64 %r5570, ptr %t5571
  store i64 0, ptr %t5572
  %r5573 = load i64, ptr %t5571
  %r5574 = load i64, ptr %t5572
  %r5575 = icmp sle i64 %r5573, %r5574
  %r5576 = zext i1 %r5575 to i64
  store i64 %r5576, ptr %t5577
  %r5578 = load i64, ptr %t5577
  %r5579 = icmp ne i64 %r5578, 0
  store i64 zeroinitializer, ptr %t5580
  br i1 %r5579, label %L5581, label %L5583
L5581:
  %r5584 = call i64 @rt_m_prefix()
  store i64 %r5584, ptr %t5585
  %r5586 = call i64 @rt_m_pop()
  store i64 %r5586, ptr %t5587
  %r5588 = call i64 @rt_die()
  store i64 %r5588, ptr %t5589
  store i64 0, ptr %t5580
  br label %L5583
L5583:
  %r5590 = load i64, ptr %t5562
  store i64 %r5590, ptr %t5591
  %r5592 = load i64, ptr %t5591
  %r5593 = load i64, ptr %t5569
  store i64 %r5593, ptr %t5594
  store i64 1, ptr %t5595
  %r5596 = load i64, ptr %t5594
  %r5597 = load i64, ptr %t5595
  %r5598 = call i64 @rt_wsub(i64 %r5596, i64 %r5597, i64 7)
  store i64 %r5598, ptr %t5599
  %r5600 = load i64, ptr %t5599
  %r5601 = call i64 @rt_poke(i64 %r5592,i64 %r5600)
  store i64 %r5601, ptr %t5602
  %r5603 = load i64, ptr %t5562
  store i64 %r5603, ptr %t5604
  store i64 16, ptr %t5605
  %r5606 = load i64, ptr %t5604
  %r5607 = load i64, ptr %t5605
  %r5608 = call i64 @rt_wadd(i64 %r5606, i64 %r5607, i64 7)
  store i64 %r5608, ptr %t5609
  %r5610 = load i64, ptr %t5609
  %r5611 = call i64 @rt_peek(i64 %r5610)
  store i64 %r5611, ptr %t5612
  %r5613 = load i64, ptr %t5569
  store i64 %r5613, ptr %t5614
  store i64 1, ptr %t5615
  %r5616 = load i64, ptr %t5614
  %r5617 = load i64, ptr %t5615
  %r5618 = call i64 @rt_wsub(i64 %r5616, i64 %r5617, i64 7)
  store i64 %r5618, ptr %t5619
  store i64 8, ptr %t5620
  %r5621 = load i64, ptr %t5619
  %r5622 = load i64, ptr %t5620
  %r5623 = call i64 @rt_wmul(i64 %r5621, i64 %r5622, i64 7)
  store i64 %r5623, ptr %t5624
  %r5625 = load i64, ptr %t5612
  %r5626 = load i64, ptr %t5624
  %r5627 = call i64 @rt_wadd(i64 %r5625, i64 %r5626, i64 7)
  store i64 %r5627, ptr %t5628
  %r5629 = load i64, ptr %t5628
  %r5630 = call i64 @rt_peek(i64 %r5629)
  store i64 %r5630, ptr %t5631
  %r5632 = load i64, ptr %t5631
  ret i64 %r5632
}
define i64 @rt_continuation(i64 %a134) {
entry:
  %t5633 = alloca i64
  %t5635 = alloca i64
  %t5636 = alloca i64
  %t5641 = alloca i64
  %t5643 = alloca i64
  %t5649 = alloca i64
  %t5650 = alloca i64
  %t5655 = alloca i64
  store i64 %a134, ptr %t5633
  %r5634 = load i64, ptr %t5633
  store i64 %r5634, ptr %t5635
  store i64 128, ptr %t5636
  %r5637 = load i64, ptr %t5635
  %r5638 = load i64, ptr %t5636
  %r5639 = icmp sge i64 %r5637, %r5638
  %r5640 = zext i1 %r5639 to i64
  store i64 %r5640, ptr %t5641
  %r5642 = load i64, ptr %t5641
  store i64 %r5642, ptr %t5643
  %r5644 = load i64, ptr %t5643
  %r5645 = icmp ne i64 %r5644, 0
  br i1 %r5645, label %L5646, label %L5647
L5646:
  %r5648 = load i64, ptr %t5633
  store i64 %r5648, ptr %t5649
  store i64 192, ptr %t5650
  %r5651 = load i64, ptr %t5649
  %r5652 = load i64, ptr %t5650
  %r5653 = icmp slt i64 %r5651, %r5652
  %r5654 = zext i1 %r5653 to i64
  store i64 %r5654, ptr %t5655
  %r5656 = load i64, ptr %t5655
  store i64 %r5656, ptr %t5643
  br label %L5647
L5647:
  %r5657 = load i64, ptr %t5643
  ret i64 %r5657
}
define i64 @rt_str_slice(i64 %a135,i64 %a136,i64 %a137) {
entry:
  %t5658 = alloca i64
  %t5659 = alloca i64
  %t5660 = alloca i64
  %t5662 = alloca i64
  %t5665 = alloca i64
  %t5668 = alloca i64
  %t5670 = alloca i64
  %t5672 = alloca i64
  %t5673 = alloca i64
  %t5678 = alloca i64
  %t5680 = alloca i64
  %t5686 = alloca i64
  %t5688 = alloca i64
  %t5693 = alloca i64
  %t5696 = alloca i64
  %t5702 = alloca i64
  %t5704 = alloca i64
  %t5709 = alloca i64
  %t5718 = alloca i64
  %t5720 = alloca i64
  %t5722 = alloca i64
  %t5713 = alloca i64
  %t5724 = alloca i64
  %t5727 = alloca i64
  %t5728 = alloca i64
  %t5732 = alloca i64
  %t5735 = alloca i64
  %t5737 = alloca i64
  %t5738 = alloca i64
  %t5740 = alloca i64
  %t5742 = alloca i64
  %t5744 = alloca i64
  %t5749 = alloca i64
  %t5757 = alloca i64
  %t5759 = alloca i64
  %t5763 = alloca i64
  %t5766 = alloca i64
  %t5769 = alloca i64
  %t5776 = alloca i64
  %t5772 = alloca i64
  %t5752 = alloca i64
  %t5780 = alloca i64
  %t5782 = alloca i64
  %t5787 = alloca i64
  %t5795 = alloca i64
  %t5797 = alloca i64
  %t5801 = alloca i64
  %t5804 = alloca i64
  %t5807 = alloca i64
  %t5814 = alloca i64
  %t5810 = alloca i64
  %t5790 = alloca i64
  %t5818 = alloca i64
  %t5826 = alloca i64
  %t5828 = alloca i64
  %t5830 = alloca i64
  %t5821 = alloca i64
  %t5832 = alloca i64
  %t5834 = alloca i64
  %t5836 = alloca i64
  %t5838 = alloca i64
  %t5843 = alloca i64
  %t5851 = alloca i64
  %t5854 = alloca i64
  %t5856 = alloca i64
  %t5858 = alloca i64
  %t5861 = alloca i64
  %t5863 = alloca i64
  %t5867 = alloca i64
  %t5870 = alloca i64
  %t5872 = alloca i64
  %t5873 = alloca i64
  %t5877 = alloca i64
  %t5880 = alloca i64
  %t5883 = alloca i64
  %t5886 = alloca i64
  %t5887 = alloca i64
  %t5891 = alloca i64
  %t5894 = alloca i64
  %t5896 = alloca i64
  %t5900 = alloca i64
  %t5903 = alloca i64
  %t5905 = alloca i64
  %t5909 = alloca i64
  %t5915 = alloca i64
  %t5917 = alloca i64
  %t5920 = alloca i64
  %t5922 = alloca i64
  %t5926 = alloca i64
  %t5929 = alloca i64
  %t5846 = alloca i64
  %t5931 = alloca i64
  store i64 %a135, ptr %t5658
  store i64 %a136, ptr %t5659
  store i64 %a137, ptr %t5660
  %r5661 = load i64, ptr %t5658
  store i64 %r5661, ptr %t5662
  %r5663 = load i64, ptr %t5662
  %r5664 = call i64 @rt_sv_obj(i64 %r5663)
  store i64 %r5664, ptr %t5665
  %r5666 = load i64, ptr %t5665
  %r5667 = call i64 @rt_peek(i64 %r5666)
  store i64 %r5667, ptr %t5668
  %r5669 = load i64, ptr %t5668
  store i64 %r5669, ptr %t5670
  %r5671 = load i64, ptr %t5659
  store i64 %r5671, ptr %t5672
  store i64 0, ptr %t5673
  %r5674 = load i64, ptr %t5672
  %r5675 = load i64, ptr %t5673
  %r5676 = icmp slt i64 %r5674, %r5675
  %r5677 = zext i1 %r5676 to i64
  store i64 %r5677, ptr %t5678
  %r5679 = load i64, ptr %t5678
  store i64 %r5679, ptr %t5680
  %r5681 = load i64, ptr %t5680
  %r5682 = icmp ne i64 %r5681, 0
  br i1 %r5682, label %L5684, label %L5683
L5683:
  %r5685 = load i64, ptr %t5660
  store i64 %r5685, ptr %t5686
  %r5687 = load i64, ptr %t5659
  store i64 %r5687, ptr %t5688
  %r5689 = load i64, ptr %t5686
  %r5690 = load i64, ptr %t5688
  %r5691 = icmp slt i64 %r5689, %r5690
  %r5692 = zext i1 %r5691 to i64
  store i64 %r5692, ptr %t5693
  %r5694 = load i64, ptr %t5693
  store i64 %r5694, ptr %t5680
  br label %L5684
L5684:
  %r5695 = load i64, ptr %t5680
  store i64 %r5695, ptr %t5696
  %r5697 = load i64, ptr %t5696
  %r5698 = icmp ne i64 %r5697, 0
  br i1 %r5698, label %L5700, label %L5699
L5699:
  %r5701 = load i64, ptr %t5660
  store i64 %r5701, ptr %t5702
  %r5703 = load i64, ptr %t5670
  store i64 %r5703, ptr %t5704
  %r5705 = load i64, ptr %t5702
  %r5706 = load i64, ptr %t5704
  %r5707 = icmp sgt i64 %r5705, %r5706
  %r5708 = zext i1 %r5707 to i64
  store i64 %r5708, ptr %t5709
  %r5710 = load i64, ptr %t5709
  store i64 %r5710, ptr %t5696
  br label %L5700
L5700:
  %r5711 = load i64, ptr %t5696
  %r5712 = icmp ne i64 %r5711, 0
  store i64 zeroinitializer, ptr %t5713
  br i1 %r5712, label %L5714, label %L5716
L5714:
  %r5717 = call i64 @rt_m_prefix()
  store i64 %r5717, ptr %t5718
  %r5719 = call i64 @rt_m_slice()
  store i64 %r5719, ptr %t5720
  %r5721 = call i64 @rt_die()
  store i64 %r5721, ptr %t5722
  store i64 0, ptr %t5713
  br label %L5716
L5716:
  %r5723 = load i64, ptr %t5658
  store i64 %r5723, ptr %t5724
  %r5725 = load i64, ptr %t5724
  %r5726 = call i64 @rt_sv_obj(i64 %r5725)
  store i64 %r5726, ptr %t5727
  store i64 16, ptr %t5728
  %r5729 = load i64, ptr %t5727
  %r5730 = load i64, ptr %t5728
  %r5731 = call i64 @rt_wadd(i64 %r5729, i64 %r5730, i64 7)
  store i64 %r5731, ptr %t5732
  %r5733 = load i64, ptr %t5732
  %r5734 = call i64 @rt_peek(i64 %r5733)
  store i64 %r5734, ptr %t5735
  %r5736 = load i64, ptr %t5735
  store i64 %r5736, ptr %t5737
  store i64 0, ptr %t5738
  %r5739 = load i64, ptr %t5738
  store i64 %r5739, ptr %t5740
  %r5741 = load i64, ptr %t5659
  store i64 %r5741, ptr %t5742
  %r5743 = load i64, ptr %t5670
  store i64 %r5743, ptr %t5744
  %r5745 = load i64, ptr %t5742
  %r5746 = load i64, ptr %t5744
  %r5747 = icmp slt i64 %r5745, %r5746
  %r5748 = zext i1 %r5747 to i64
  store i64 %r5748, ptr %t5749
  %r5750 = load i64, ptr %t5749
  %r5751 = icmp ne i64 %r5750, 0
  store i64 zeroinitializer, ptr %t5752
  br i1 %r5751, label %L5753, label %L5755
L5753:
  %r5756 = load i64, ptr %t5737
  store i64 %r5756, ptr %t5757
  %r5758 = load i64, ptr %t5659
  store i64 %r5758, ptr %t5759
  %r5760 = load i64, ptr %t5757
  %r5761 = load i64, ptr %t5759
  %r5762 = call i64 @rt_wadd(i64 %r5760, i64 %r5761, i64 7)
  store i64 %r5762, ptr %t5763
  %r5764 = load i64, ptr %t5763
  %r5765 = call i64 @rt_peek8(i64 %r5764)
  store i64 %r5765, ptr %t5766
  %r5767 = load i64, ptr %t5766
  %r5768 = call i64 @rt_continuation(i64 %r5767)
  store i64 %r5768, ptr %t5769
  %r5770 = load i64, ptr %t5769
  %r5771 = icmp ne i64 %r5770, 0
  store i64 zeroinitializer, ptr %t5772
  br i1 %r5771, label %L5773, label %L5775
L5773:
  store i64 1, ptr %t5776
  %r5777 = load i64, ptr %t5776
  store i64 %r5777, ptr %t5740
  store i64 0, ptr %t5772
  br label %L5775
L5775:
  %r5778 = load i64, ptr %t5772
  store i64 %r5778, ptr %t5752
  br label %L5755
L5755:
  %r5779 = load i64, ptr %t5660
  store i64 %r5779, ptr %t5780
  %r5781 = load i64, ptr %t5670
  store i64 %r5781, ptr %t5782
  %r5783 = load i64, ptr %t5780
  %r5784 = load i64, ptr %t5782
  %r5785 = icmp slt i64 %r5783, %r5784
  %r5786 = zext i1 %r5785 to i64
  store i64 %r5786, ptr %t5787
  %r5788 = load i64, ptr %t5787
  %r5789 = icmp ne i64 %r5788, 0
  store i64 zeroinitializer, ptr %t5790
  br i1 %r5789, label %L5791, label %L5793
L5791:
  %r5794 = load i64, ptr %t5737
  store i64 %r5794, ptr %t5795
  %r5796 = load i64, ptr %t5660
  store i64 %r5796, ptr %t5797
  %r5798 = load i64, ptr %t5795
  %r5799 = load i64, ptr %t5797
  %r5800 = call i64 @rt_wadd(i64 %r5798, i64 %r5799, i64 7)
  store i64 %r5800, ptr %t5801
  %r5802 = load i64, ptr %t5801
  %r5803 = call i64 @rt_peek8(i64 %r5802)
  store i64 %r5803, ptr %t5804
  %r5805 = load i64, ptr %t5804
  %r5806 = call i64 @rt_continuation(i64 %r5805)
  store i64 %r5806, ptr %t5807
  %r5808 = load i64, ptr %t5807
  %r5809 = icmp ne i64 %r5808, 0
  store i64 zeroinitializer, ptr %t5810
  br i1 %r5809, label %L5811, label %L5813
L5811:
  store i64 1, ptr %t5814
  %r5815 = load i64, ptr %t5814
  store i64 %r5815, ptr %t5740
  store i64 0, ptr %t5810
  br label %L5813
L5813:
  %r5816 = load i64, ptr %t5810
  store i64 %r5816, ptr %t5790
  br label %L5793
L5793:
  %r5817 = load i64, ptr %t5740
  store i64 %r5817, ptr %t5818
  %r5819 = load i64, ptr %t5818
  %r5820 = icmp ne i64 %r5819, 0
  store i64 zeroinitializer, ptr %t5821
  br i1 %r5820, label %L5822, label %L5824
L5822:
  %r5825 = call i64 @rt_m_prefix()
  store i64 %r5825, ptr %t5826
  %r5827 = call i64 @rt_m_utf8()
  store i64 %r5827, ptr %t5828
  %r5829 = call i64 @rt_die()
  store i64 %r5829, ptr %t5830
  store i64 0, ptr %t5821
  br label %L5824
L5824:
  %r5831 = call i64 @rt_str_new()
  store i64 %r5831, ptr %t5832
  %r5833 = load i64, ptr %t5832
  store i64 %r5833, ptr %t5834
  %r5835 = load i64, ptr %t5660
  store i64 %r5835, ptr %t5836
  %r5837 = load i64, ptr %t5659
  store i64 %r5837, ptr %t5838
  %r5839 = load i64, ptr %t5836
  %r5840 = load i64, ptr %t5838
  %r5841 = icmp sgt i64 %r5839, %r5840
  %r5842 = zext i1 %r5841 to i64
  store i64 %r5842, ptr %t5843
  %r5844 = load i64, ptr %t5843
  %r5845 = icmp ne i64 %r5844, 0
  store i64 zeroinitializer, ptr %t5846
  br i1 %r5845, label %L5847, label %L5849
L5847:
  %r5850 = load i64, ptr %t5834
  store i64 %r5850, ptr %t5851
  %r5852 = load i64, ptr %t5851
  %r5853 = call i64 @rt_sv_obj(i64 %r5852)
  store i64 %r5853, ptr %t5854
  %r5855 = load i64, ptr %t5854
  store i64 %r5855, ptr %t5856
  %r5857 = load i64, ptr %t5856
  store i64 %r5857, ptr %t5858
  %r5859 = load i64, ptr %t5858
  %r5860 = load i64, ptr %t5660
  store i64 %r5860, ptr %t5861
  %r5862 = load i64, ptr %t5659
  store i64 %r5862, ptr %t5863
  %r5864 = load i64, ptr %t5861
  %r5865 = load i64, ptr %t5863
  %r5866 = call i64 @rt_wsub(i64 %r5864, i64 %r5865, i64 7)
  store i64 %r5866, ptr %t5867
  %r5868 = load i64, ptr %t5867
  %r5869 = call i64 @rt_s_reserve(i64 %r5859,i64 %r5868)
  store i64 %r5869, ptr %t5870
  %r5871 = load i64, ptr %t5856
  store i64 %r5871, ptr %t5872
  store i64 16, ptr %t5873
  %r5874 = load i64, ptr %t5872
  %r5875 = load i64, ptr %t5873
  %r5876 = call i64 @rt_wadd(i64 %r5874, i64 %r5875, i64 7)
  store i64 %r5876, ptr %t5877
  %r5878 = load i64, ptr %t5877
  %r5879 = call i64 @rt_peek(i64 %r5878)
  store i64 %r5879, ptr %t5880
  %r5881 = load i64, ptr %t5880
  %r5882 = load i64, ptr %t5658
  store i64 %r5882, ptr %t5883
  %r5884 = load i64, ptr %t5883
  %r5885 = call i64 @rt_sv_obj(i64 %r5884)
  store i64 %r5885, ptr %t5886
  store i64 16, ptr %t5887
  %r5888 = load i64, ptr %t5886
  %r5889 = load i64, ptr %t5887
  %r5890 = call i64 @rt_wadd(i64 %r5888, i64 %r5889, i64 7)
  store i64 %r5890, ptr %t5891
  %r5892 = load i64, ptr %t5891
  %r5893 = call i64 @rt_peek(i64 %r5892)
  store i64 %r5893, ptr %t5894
  %r5895 = load i64, ptr %t5659
  store i64 %r5895, ptr %t5896
  %r5897 = load i64, ptr %t5894
  %r5898 = load i64, ptr %t5896
  %r5899 = call i64 @rt_wadd(i64 %r5897, i64 %r5898, i64 7)
  store i64 %r5899, ptr %t5900
  %r5901 = load i64, ptr %t5900
  %r5902 = load i64, ptr %t5660
  store i64 %r5902, ptr %t5903
  %r5904 = load i64, ptr %t5659
  store i64 %r5904, ptr %t5905
  %r5906 = load i64, ptr %t5903
  %r5907 = load i64, ptr %t5905
  %r5908 = call i64 @rt_wsub(i64 %r5906, i64 %r5907, i64 7)
  store i64 %r5908, ptr %t5909
  %r5910 = load i64, ptr %t5909
  %r5911 = load i64, ptr %t5880
  %r5912 = load i64, ptr %t5900
  %r5913 = load i64, ptr %t5909
  %r5914 = call i64 @memcpy(i64 %r5911, i64 %r5912, i64 %r5913)
  store i64 %r5914, ptr %t5915
  %r5916 = load i64, ptr %t5856
  store i64 %r5916, ptr %t5917
  %r5918 = load i64, ptr %t5917
  %r5919 = load i64, ptr %t5660
  store i64 %r5919, ptr %t5920
  %r5921 = load i64, ptr %t5659
  store i64 %r5921, ptr %t5922
  %r5923 = load i64, ptr %t5920
  %r5924 = load i64, ptr %t5922
  %r5925 = call i64 @rt_wsub(i64 %r5923, i64 %r5924, i64 7)
  store i64 %r5925, ptr %t5926
  %r5927 = load i64, ptr %t5926
  %r5928 = call i64 @rt_poke(i64 %r5918,i64 %r5927)
  store i64 %r5928, ptr %t5929
  store i64 0, ptr %t5846
  br label %L5849
L5849:
  %r5930 = load i64, ptr %t5834
  store i64 %r5930, ptr %t5931
  %r5932 = load i64, ptr %t5931
  ret i64 %r5932
}
define i64 @rt_vec_slice(i64 %a138,i64 %a139,i64 %a140) {
entry:
  %t5933 = alloca i64
  %t5934 = alloca i64
  %t5935 = alloca i64
  %t5937 = alloca i64
  %t5940 = alloca i64
  %t5943 = alloca i64
  %t5945 = alloca i64
  %t5947 = alloca i64
  %t5948 = alloca i64
  %t5953 = alloca i64
  %t5955 = alloca i64
  %t5961 = alloca i64
  %t5963 = alloca i64
  %t5968 = alloca i64
  %t5971 = alloca i64
  %t5977 = alloca i64
  %t5979 = alloca i64
  %t5984 = alloca i64
  %t5993 = alloca i64
  %t5995 = alloca i64
  %t5997 = alloca i64
  %t5988 = alloca i64
  %t5999 = alloca i64
  %t6002 = alloca i64
  %t6003 = alloca i64
  %t6007 = alloca i64
  %t6010 = alloca i64
  %t6012 = alloca i64
  %t6014 = alloca i64
  %t6016 = alloca i64
  %t6018 = alloca i64
  %t6021 = alloca i64
  %t6022 = alloca i64
  %t6026 = alloca i64
  %t6029 = alloca i64
  %t6032 = alloca i64
  %t6034 = alloca i64
  %t6036 = alloca i64
  %t6041 = alloca i64
  %t6049 = alloca i64
  %t6051 = alloca i64
  %t6055 = alloca i64
  %t6057 = alloca i64
  %t6058 = alloca i64
  %t6062 = alloca i64
  %t6067 = alloca i64
  %t6075 = alloca i64
  %t6070 = alloca i64
  %t6077 = alloca i64
  %t6079 = alloca i64
  %t6083 = alloca i64
  %t6084 = alloca i64
  %t6088 = alloca i64
  %t6092 = alloca i64
  %t6094 = alloca i64
  %t6096 = alloca i64
  %t6097 = alloca i64
  %t6102 = alloca i64
  %t6110 = alloca i64
  %t6105 = alloca i64
  %t6112 = alloca i64
  %t6115 = alloca i64
  %t6116 = alloca i64
  %t6120 = alloca i64
  %t6123 = alloca i64
  %t6126 = alloca i64
  %t6128 = alloca i64
  %t6131 = alloca i64
  %t6132 = alloca i64
  %t6136 = alloca i64
  %t6139 = alloca i64
  %t6141 = alloca i64
  %t6145 = alloca i64
  %t6148 = alloca i64
  %t6150 = alloca i64
  %t6152 = alloca i64
  %t6157 = alloca i64
  %t6159 = alloca i64
  %t6164 = alloca i64
  %t6168 = alloca i64
  %t6171 = alloca i64
  %t6174 = alloca i64
  %t6175 = alloca i64
  %t6179 = alloca i64
  %t6182 = alloca i64
  %t6184 = alloca i64
  %t6185 = alloca i64
  %t6189 = alloca i64
  %t6193 = alloca i64
  %t6196 = alloca i64
  %t6199 = alloca i64
  %t6201 = alloca i64
  %t6203 = alloca i64
  %t6205 = alloca i64
  %t6207 = alloca i64
  %t6211 = alloca i64
  %t6212 = alloca i64
  %t6216 = alloca i64
  %t6220 = alloca i64
  %t6223 = alloca i64
  %t6226 = alloca i64
  %t6228 = alloca i64
  %t6231 = alloca i64
  %t6234 = alloca i64
  %t6236 = alloca i64
  %t6240 = alloca i64
  %t6241 = alloca i64
  %t6245 = alloca i64
  %t6248 = alloca i64
  %t6249 = alloca i64
  %t6253 = alloca i64
  %t6044 = alloca i64
  %t6256 = alloca i64
  store i64 %a138, ptr %t5933
  store i64 %a139, ptr %t5934
  store i64 %a140, ptr %t5935
  %r5936 = load i64, ptr %t5933
  store i64 %r5936, ptr %t5937
  %r5938 = load i64, ptr %t5937
  %r5939 = call i64 @rt_vec_obj(i64 %r5938)
  store i64 %r5939, ptr %t5940
  %r5941 = load i64, ptr %t5940
  %r5942 = call i64 @rt_peek(i64 %r5941)
  store i64 %r5942, ptr %t5943
  %r5944 = load i64, ptr %t5943
  store i64 %r5944, ptr %t5945
  %r5946 = load i64, ptr %t5934
  store i64 %r5946, ptr %t5947
  store i64 0, ptr %t5948
  %r5949 = load i64, ptr %t5947
  %r5950 = load i64, ptr %t5948
  %r5951 = icmp slt i64 %r5949, %r5950
  %r5952 = zext i1 %r5951 to i64
  store i64 %r5952, ptr %t5953
  %r5954 = load i64, ptr %t5953
  store i64 %r5954, ptr %t5955
  %r5956 = load i64, ptr %t5955
  %r5957 = icmp ne i64 %r5956, 0
  br i1 %r5957, label %L5959, label %L5958
L5958:
  %r5960 = load i64, ptr %t5935
  store i64 %r5960, ptr %t5961
  %r5962 = load i64, ptr %t5934
  store i64 %r5962, ptr %t5963
  %r5964 = load i64, ptr %t5961
  %r5965 = load i64, ptr %t5963
  %r5966 = icmp slt i64 %r5964, %r5965
  %r5967 = zext i1 %r5966 to i64
  store i64 %r5967, ptr %t5968
  %r5969 = load i64, ptr %t5968
  store i64 %r5969, ptr %t5955
  br label %L5959
L5959:
  %r5970 = load i64, ptr %t5955
  store i64 %r5970, ptr %t5971
  %r5972 = load i64, ptr %t5971
  %r5973 = icmp ne i64 %r5972, 0
  br i1 %r5973, label %L5975, label %L5974
L5974:
  %r5976 = load i64, ptr %t5935
  store i64 %r5976, ptr %t5977
  %r5978 = load i64, ptr %t5945
  store i64 %r5978, ptr %t5979
  %r5980 = load i64, ptr %t5977
  %r5981 = load i64, ptr %t5979
  %r5982 = icmp sgt i64 %r5980, %r5981
  %r5983 = zext i1 %r5982 to i64
  store i64 %r5983, ptr %t5984
  %r5985 = load i64, ptr %t5984
  store i64 %r5985, ptr %t5971
  br label %L5975
L5975:
  %r5986 = load i64, ptr %t5971
  %r5987 = icmp ne i64 %r5986, 0
  store i64 zeroinitializer, ptr %t5988
  br i1 %r5987, label %L5989, label %L5991
L5989:
  %r5992 = call i64 @rt_m_prefix()
  store i64 %r5992, ptr %t5993
  %r5994 = call i64 @rt_m_slice()
  store i64 %r5994, ptr %t5995
  %r5996 = call i64 @rt_die()
  store i64 %r5996, ptr %t5997
  store i64 0, ptr %t5988
  br label %L5991
L5991:
  %r5998 = load i64, ptr %t5933
  store i64 %r5998, ptr %t5999
  %r6000 = load i64, ptr %t5999
  %r6001 = call i64 @rt_v_slot(i64 %r6000)
  store i64 %r6001, ptr %t6002
  store i64 24, ptr %t6003
  %r6004 = load i64, ptr %t6002
  %r6005 = load i64, ptr %t6003
  %r6006 = call i64 @rt_wadd(i64 %r6004, i64 %r6005, i64 7)
  store i64 %r6006, ptr %t6007
  %r6008 = load i64, ptr %t6007
  %r6009 = call i64 @rt_peek(i64 %r6008)
  store i64 %r6009, ptr %t6010
  %r6011 = load i64, ptr %t6010
  store i64 %r6011, ptr %t6012
  %r6013 = call i64 @rt_vec_new()
  store i64 %r6013, ptr %t6014
  %r6015 = load i64, ptr %t6014
  store i64 %r6015, ptr %t6016
  %r6017 = load i64, ptr %t6016
  store i64 %r6017, ptr %t6018
  %r6019 = load i64, ptr %t6018
  %r6020 = call i64 @rt_v_slot(i64 %r6019)
  store i64 %r6020, ptr %t6021
  store i64 24, ptr %t6022
  %r6023 = load i64, ptr %t6021
  %r6024 = load i64, ptr %t6022
  %r6025 = call i64 @rt_wadd(i64 %r6023, i64 %r6024, i64 7)
  store i64 %r6025, ptr %t6026
  %r6027 = load i64, ptr %t6026
  %r6028 = load i64, ptr %t6012
  store i64 %r6028, ptr %t6029
  %r6030 = load i64, ptr %t6029
  %r6031 = call i64 @rt_poke(i64 %r6027,i64 %r6030)
  store i64 %r6031, ptr %t6032
  %r6033 = load i64, ptr %t5935
  store i64 %r6033, ptr %t6034
  %r6035 = load i64, ptr %t5934
  store i64 %r6035, ptr %t6036
  %r6037 = load i64, ptr %t6034
  %r6038 = load i64, ptr %t6036
  %r6039 = icmp sgt i64 %r6037, %r6038
  %r6040 = zext i1 %r6039 to i64
  store i64 %r6040, ptr %t6041
  %r6042 = load i64, ptr %t6041
  %r6043 = icmp ne i64 %r6042, 0
  store i64 zeroinitializer, ptr %t6044
  br i1 %r6043, label %L6045, label %L6047
L6045:
  %r6048 = load i64, ptr %t5935
  store i64 %r6048, ptr %t6049
  %r6050 = load i64, ptr %t5934
  store i64 %r6050, ptr %t6051
  %r6052 = load i64, ptr %t6049
  %r6053 = load i64, ptr %t6051
  %r6054 = call i64 @rt_wsub(i64 %r6052, i64 %r6053, i64 7)
  store i64 %r6054, ptr %t6055
  %r6056 = call i64 @rt_max_word()
  store i64 %r6056, ptr %t6057
  store i64 8, ptr %t6058
  %r6059 = load i64, ptr %t6057
  %r6060 = load i64, ptr %t6058
  %r6061 = call i64 @rt_wquotient(i64 %r6059, i64 %r6060, i64 7)
  store i64 %r6061, ptr %t6062
  %r6063 = load i64, ptr %t6055
  %r6064 = load i64, ptr %t6062
  %r6065 = icmp sgt i64 %r6063, %r6064
  %r6066 = zext i1 %r6065 to i64
  store i64 %r6066, ptr %t6067
  %r6068 = load i64, ptr %t6067
  %r6069 = icmp ne i64 %r6068, 0
  store i64 zeroinitializer, ptr %t6070
  br i1 %r6069, label %L6071, label %L6073
L6071:
  %r6074 = call i64 @rt_sv_fail()
  store i64 %r6074, ptr %t6075
  store i64 0, ptr %t6070
  br label %L6073
L6073:
  %r6076 = load i64, ptr %t5935
  store i64 %r6076, ptr %t6077
  %r6078 = load i64, ptr %t5934
  store i64 %r6078, ptr %t6079
  %r6080 = load i64, ptr %t6077
  %r6081 = load i64, ptr %t6079
  %r6082 = call i64 @rt_wsub(i64 %r6080, i64 %r6081, i64 7)
  store i64 %r6082, ptr %t6083
  store i64 8, ptr %t6084
  %r6085 = load i64, ptr %t6083
  %r6086 = load i64, ptr %t6084
  %r6087 = call i64 @rt_wmul(i64 %r6085, i64 %r6086, i64 7)
  store i64 %r6087, ptr %t6088
  %r6089 = load i64, ptr %t6088
  %r6090 = load i64, ptr %t6088
  %r6091 = call i64 @malloc(i64 %r6090)
  store i64 %r6091, ptr %t6092
  %r6093 = load i64, ptr %t6092
  store i64 %r6093, ptr %t6094
  %r6095 = load i64, ptr %t6094
  store i64 %r6095, ptr %t6096
  store i64 0, ptr %t6097
  %r6098 = load i64, ptr %t6096
  %r6099 = load i64, ptr %t6097
  %r6100 = icmp eq i64 %r6098, %r6099
  %r6101 = zext i1 %r6100 to i64
  store i64 %r6101, ptr %t6102
  %r6103 = load i64, ptr %t6102
  %r6104 = icmp ne i64 %r6103, 0
  store i64 zeroinitializer, ptr %t6105
  br i1 %r6104, label %L6106, label %L6108
L6106:
  %r6109 = call i64 @rt_sv_fail()
  store i64 %r6109, ptr %t6110
  store i64 0, ptr %t6105
  br label %L6108
L6108:
  %r6111 = load i64, ptr %t6016
  store i64 %r6111, ptr %t6112
  %r6113 = load i64, ptr %t6112
  %r6114 = call i64 @rt_v_slot(i64 %r6113)
  store i64 %r6114, ptr %t6115
  store i64 16, ptr %t6116
  %r6117 = load i64, ptr %t6115
  %r6118 = load i64, ptr %t6116
  %r6119 = call i64 @rt_wadd(i64 %r6117, i64 %r6118, i64 7)
  store i64 %r6119, ptr %t6120
  %r6121 = load i64, ptr %t6120
  %r6122 = load i64, ptr %t6094
  store i64 %r6122, ptr %t6123
  %r6124 = load i64, ptr %t6123
  %r6125 = call i64 @rt_poke(i64 %r6121,i64 %r6124)
  store i64 %r6125, ptr %t6126
  %r6127 = load i64, ptr %t6016
  store i64 %r6127, ptr %t6128
  %r6129 = load i64, ptr %t6128
  %r6130 = call i64 @rt_v_slot(i64 %r6129)
  store i64 %r6130, ptr %t6131
  store i64 8, ptr %t6132
  %r6133 = load i64, ptr %t6131
  %r6134 = load i64, ptr %t6132
  %r6135 = call i64 @rt_wadd(i64 %r6133, i64 %r6134, i64 7)
  store i64 %r6135, ptr %t6136
  %r6137 = load i64, ptr %t6136
  %r6138 = load i64, ptr %t5935
  store i64 %r6138, ptr %t6139
  %r6140 = load i64, ptr %t5934
  store i64 %r6140, ptr %t6141
  %r6142 = load i64, ptr %t6139
  %r6143 = load i64, ptr %t6141
  %r6144 = call i64 @rt_wsub(i64 %r6142, i64 %r6143, i64 7)
  store i64 %r6144, ptr %t6145
  %r6146 = load i64, ptr %t6145
  %r6147 = call i64 @rt_poke(i64 %r6137,i64 %r6146)
  store i64 %r6147, ptr %t6148
  %r6149 = load i64, ptr %t5934
  store i64 %r6149, ptr %t6150
  %r6151 = load i64, ptr %t6150
  store i64 %r6151, ptr %t6152
  br label %L6153
L6153:
  %r6156 = load i64, ptr %t6152
  store i64 %r6156, ptr %t6157
  %r6158 = load i64, ptr %t5935
  store i64 %r6158, ptr %t6159
  %r6160 = load i64, ptr %t6157
  %r6161 = load i64, ptr %t6159
  %r6162 = icmp slt i64 %r6160, %r6161
  %r6163 = zext i1 %r6162 to i64
  store i64 %r6163, ptr %t6164
  %r6165 = load i64, ptr %t6164
  %r6166 = icmp ne i64 %r6165, 0
  br i1 %r6166, label %L6154, label %L6155
L6154:
  %r6167 = load i64, ptr %t6012
  store i64 %r6167, ptr %t6168
  %r6169 = load i64, ptr %t6168
  %r6170 = load i64, ptr %t5933
  store i64 %r6170, ptr %t6171
  %r6172 = load i64, ptr %t6171
  %r6173 = call i64 @rt_v_slot(i64 %r6172)
  store i64 %r6173, ptr %t6174
  store i64 16, ptr %t6175
  %r6176 = load i64, ptr %t6174
  %r6177 = load i64, ptr %t6175
  %r6178 = call i64 @rt_wadd(i64 %r6176, i64 %r6177, i64 7)
  store i64 %r6178, ptr %t6179
  %r6180 = load i64, ptr %t6179
  %r6181 = call i64 @rt_peek(i64 %r6180)
  store i64 %r6181, ptr %t6182
  %r6183 = load i64, ptr %t6152
  store i64 %r6183, ptr %t6184
  store i64 8, ptr %t6185
  %r6186 = load i64, ptr %t6184
  %r6187 = load i64, ptr %t6185
  %r6188 = call i64 @rt_wmul(i64 %r6186, i64 %r6187, i64 7)
  store i64 %r6188, ptr %t6189
  %r6190 = load i64, ptr %t6182
  %r6191 = load i64, ptr %t6189
  %r6192 = call i64 @rt_wadd(i64 %r6190, i64 %r6191, i64 7)
  store i64 %r6192, ptr %t6193
  %r6194 = load i64, ptr %t6193
  %r6195 = call i64 @rt_peek(i64 %r6194)
  store i64 %r6195, ptr %t6196
  %r6197 = load i64, ptr %t6196
  %r6198 = call i64 @rt_vec_copy_elem(i64 %r6169,i64 %r6197)
  store i64 %r6198, ptr %t6199
  %r6200 = load i64, ptr %t6199
  store i64 %r6200, ptr %t6201
  %r6202 = load i64, ptr %t6094
  store i64 %r6202, ptr %t6203
  %r6204 = load i64, ptr %t6152
  store i64 %r6204, ptr %t6205
  %r6206 = load i64, ptr %t5934
  store i64 %r6206, ptr %t6207
  %r6208 = load i64, ptr %t6205
  %r6209 = load i64, ptr %t6207
  %r6210 = call i64 @rt_wsub(i64 %r6208, i64 %r6209, i64 7)
  store i64 %r6210, ptr %t6211
  store i64 8, ptr %t6212
  %r6213 = load i64, ptr %t6211
  %r6214 = load i64, ptr %t6212
  %r6215 = call i64 @rt_wmul(i64 %r6213, i64 %r6214, i64 7)
  store i64 %r6215, ptr %t6216
  %r6217 = load i64, ptr %t6203
  %r6218 = load i64, ptr %t6216
  %r6219 = call i64 @rt_wadd(i64 %r6217, i64 %r6218, i64 7)
  store i64 %r6219, ptr %t6220
  %r6221 = load i64, ptr %t6220
  %r6222 = load i64, ptr %t6201
  store i64 %r6222, ptr %t6223
  %r6224 = load i64, ptr %t6223
  %r6225 = call i64 @rt_poke(i64 %r6221,i64 %r6224)
  store i64 %r6225, ptr %t6226
  %r6227 = load i64, ptr %t6016
  store i64 %r6227, ptr %t6228
  %r6229 = load i64, ptr %t6228
  %r6230 = call i64 @rt_v_slot(i64 %r6229)
  store i64 %r6230, ptr %t6231
  %r6232 = load i64, ptr %t6231
  %r6233 = load i64, ptr %t6152
  store i64 %r6233, ptr %t6234
  %r6235 = load i64, ptr %t5934
  store i64 %r6235, ptr %t6236
  %r6237 = load i64, ptr %t6234
  %r6238 = load i64, ptr %t6236
  %r6239 = call i64 @rt_wsub(i64 %r6237, i64 %r6238, i64 7)
  store i64 %r6239, ptr %t6240
  store i64 1, ptr %t6241
  %r6242 = load i64, ptr %t6240
  %r6243 = load i64, ptr %t6241
  %r6244 = call i64 @rt_wadd(i64 %r6242, i64 %r6243, i64 7)
  store i64 %r6244, ptr %t6245
  %r6246 = load i64, ptr %t6245
  %r6247 = call i64 @rt_poke(i64 %r6232,i64 %r6246)
  store i64 %r6247, ptr %t6248
  store i64 1, ptr %t6249
  %r6250 = load i64, ptr %t6152
  %r6251 = load i64, ptr %t6249
  %r6252 = call i64 @rt_wadd(i64 %r6250, i64 %r6251, i64 7)
  store i64 %r6252, ptr %t6253
  %r6254 = load i64, ptr %t6253
  store i64 %r6254, ptr %t6152
  br label %L6153
L6155:
  store i64 0, ptr %t6044
  br label %L6047
L6047:
  %r6255 = load i64, ptr %t6016
  store i64 %r6255, ptr %t6256
  %r6257 = load i64, ptr %t6256
  ret i64 %r6257
}
define i64 @rt_vec_copy(i64 %a141) {
entry:
  %t6258 = alloca i64
  %t6260 = alloca i64
  %t6262 = alloca i64
  %t6265 = alloca i64
  %t6268 = alloca i64
  %t6271 = alloca i64
  %t6274 = alloca i64
  store i64 %a141, ptr %t6258
  %r6259 = load i64, ptr %t6258
  store i64 %r6259, ptr %t6260
  %r6261 = load i64, ptr %t6260
  store i64 0, ptr %t6262
  %r6263 = load i64, ptr %t6262
  %r6264 = load i64, ptr %t6258
  store i64 %r6264, ptr %t6265
  %r6266 = load i64, ptr %t6265
  %r6267 = call i64 @rt_vec_obj(i64 %r6266)
  store i64 %r6267, ptr %t6268
  %r6269 = load i64, ptr %t6268
  %r6270 = call i64 @rt_peek(i64 %r6269)
  store i64 %r6270, ptr %t6271
  %r6272 = load i64, ptr %t6271
  %r6273 = call i64 @rt_vec_slice(i64 %r6261,i64 %r6263,i64 %r6272)
  store i64 %r6273, ptr %t6274
  %r6275 = load i64, ptr %t6274
  ret i64 %r6275
}
define i64 @rt_box_mem(i64 %a142,i64 %a143) {
entry:
  %t6276 = alloca i64
  %t6277 = alloca i64
  %t6279 = alloca i64
  %t6283 = alloca i64
  %t6285 = alloca i64
  %t6287 = alloca i64
  %t6288 = alloca i64
  %t6293 = alloca i64
  %t6301 = alloca i64
  %t6296 = alloca i64
  %t6302 = alloca i64
  %t6304 = alloca i64
  %t6307 = alloca i64
  %t6308 = alloca i64
  %t6312 = alloca i64
  %t6315 = alloca i64
  %t6317 = alloca i64
  %t6320 = alloca i64
  %t6323 = alloca i64
  %t6329 = alloca i64
  %t6331 = alloca i64
  store i64 %a142, ptr %t6276
  store i64 %a143, ptr %t6277
  %r6278 = load i64, ptr %t6277
  store i64 %r6278, ptr %t6279
  %r6280 = load i64, ptr %t6279
  %r6281 = load i64, ptr %t6279
  %r6282 = call i64 @malloc(i64 %r6281)
  store i64 %r6282, ptr %t6283
  %r6284 = load i64, ptr %t6283
  store i64 %r6284, ptr %t6285
  %r6286 = load i64, ptr %t6285
  store i64 %r6286, ptr %t6287
  store i64 0, ptr %t6288
  %r6289 = load i64, ptr %t6287
  %r6290 = load i64, ptr %t6288
  %r6291 = icmp eq i64 %r6289, %r6290
  %r6292 = zext i1 %r6291 to i64
  store i64 %r6292, ptr %t6293
  %r6294 = load i64, ptr %t6293
  %r6295 = icmp ne i64 %r6294, 0
  store i64 zeroinitializer, ptr %t6296
  br i1 %r6295, label %L6297, label %L6299
L6297:
  %r6300 = call i64 @rt_sv_fail()
  store i64 %r6300, ptr %t6301
  store i64 0, ptr %t6296
  br label %L6299
L6299:
  store i64 10, ptr %t6302
  %r6303 = load i64, ptr %t6302
  store i64 10, ptr %t6304
  %r6305 = load i64, ptr %t6304
  %r6306 = call i64 @rt_st(i64 %r6305)
  store i64 %r6306, ptr %t6307
  store i64 1, ptr %t6308
  %r6309 = load i64, ptr %t6307
  %r6310 = load i64, ptr %t6308
  %r6311 = call i64 @rt_wadd(i64 %r6309, i64 %r6310, i64 7)
  store i64 %r6311, ptr %t6312
  %r6313 = load i64, ptr %t6312
  %r6314 = call i64 @rt_set_st(i64 %r6303,i64 %r6313)
  store i64 %r6314, ptr %t6315
  %r6316 = load i64, ptr %t6285
  store i64 %r6316, ptr %t6317
  %r6318 = load i64, ptr %t6317
  %r6319 = load i64, ptr %t6276
  store i64 %r6319, ptr %t6320
  %r6321 = load i64, ptr %t6320
  %r6322 = load i64, ptr %t6277
  store i64 %r6322, ptr %t6323
  %r6324 = load i64, ptr %t6323
  %r6325 = load i64, ptr %t6317
  %r6326 = load i64, ptr %t6320
  %r6327 = load i64, ptr %t6323
  %r6328 = call i64 @memcpy(i64 %r6325, i64 %r6326, i64 %r6327)
  store i64 %r6328, ptr %t6329
  %r6330 = load i64, ptr %t6285
  store i64 %r6330, ptr %t6331
  %r6332 = load i64, ptr %t6331
  ret i64 %r6332
}
define i64 @rt_box_free(i64 %a144) {
entry:
  %t6333 = alloca i64
  %t6335 = alloca i64
  %t6338 = alloca i64
  %t6340 = alloca i64
  %t6343 = alloca i64
  %t6344 = alloca i64
  %t6348 = alloca i64
  %t6351 = alloca i64
  %t6352 = alloca i64
  store i64 %a144, ptr %t6333
  %r6334 = load i64, ptr %t6333
  store i64 %r6334, ptr %t6335
  %r6336 = load i64, ptr %t6335
  %r6337 = load i64, ptr %t6335
  call void @free(i64 %r6337)
  store i64 10, ptr %t6338
  %r6339 = load i64, ptr %t6338
  store i64 10, ptr %t6340
  %r6341 = load i64, ptr %t6340
  %r6342 = call i64 @rt_st(i64 %r6341)
  store i64 %r6342, ptr %t6343
  store i64 1, ptr %t6344
  %r6345 = load i64, ptr %t6343
  %r6346 = load i64, ptr %t6344
  %r6347 = call i64 @rt_wsub(i64 %r6345, i64 %r6346, i64 7)
  store i64 %r6347, ptr %t6348
  %r6349 = load i64, ptr %t6348
  %r6350 = call i64 @rt_set_st(i64 %r6339,i64 %r6349)
  store i64 %r6350, ptr %t6351
  store i64 0, ptr %t6352
  %r6353 = load i64, ptr %t6352
  ret i64 %r6353
}
define i64 @rt_raw_alloc(i64 %a145) {
entry:
  %t6354 = alloca i64
  %t6356 = alloca i64
  %t6358 = alloca i64
  %t6360 = alloca i64
  %t6361 = alloca i64
  %t6366 = alloca i64
  %t6373 = alloca i64
  %t6369 = alloca i64
  %t6375 = alloca i64
  %t6378 = alloca i64
  %t6383 = alloca i64
  %t6385 = alloca i64
  %t6387 = alloca i64
  %t6388 = alloca i64
  %t6393 = alloca i64
  %t6401 = alloca i64
  %t6396 = alloca i64
  %t6402 = alloca i64
  %t6404 = alloca i64
  %t6407 = alloca i64
  %t6408 = alloca i64
  %t6412 = alloca i64
  %t6415 = alloca i64
  %t6417 = alloca i64
  store i64 %a145, ptr %t6354
  %r6355 = load i64, ptr %t6354
  store i64 %r6355, ptr %t6356
  %r6357 = load i64, ptr %t6356
  store i64 %r6357, ptr %t6358
  %r6359 = load i64, ptr %t6358
  store i64 %r6359, ptr %t6360
  store i64 0, ptr %t6361
  %r6362 = load i64, ptr %t6360
  %r6363 = load i64, ptr %t6361
  %r6364 = icmp eq i64 %r6362, %r6363
  %r6365 = zext i1 %r6364 to i64
  store i64 %r6365, ptr %t6366
  %r6367 = load i64, ptr %t6366
  %r6368 = icmp ne i64 %r6367, 0
  store i64 zeroinitializer, ptr %t6369
  br i1 %r6368, label %L6370, label %L6372
L6370:
  store i64 1, ptr %t6373
  %r6374 = load i64, ptr %t6373
  store i64 %r6374, ptr %t6358
  store i64 0, ptr %t6369
  br label %L6372
L6372:
  store i64 1, ptr %t6375
  %r6376 = load i64, ptr %t6375
  %r6377 = load i64, ptr %t6358
  store i64 %r6377, ptr %t6378
  %r6379 = load i64, ptr %t6378
  %r6380 = load i64, ptr %t6375
  %r6381 = load i64, ptr %t6378
  %r6382 = call i64 @calloc(i64 %r6380, i64 %r6381)
  store i64 %r6382, ptr %t6383
  %r6384 = load i64, ptr %t6383
  store i64 %r6384, ptr %t6385
  %r6386 = load i64, ptr %t6385
  store i64 %r6386, ptr %t6387
  store i64 0, ptr %t6388
  %r6389 = load i64, ptr %t6387
  %r6390 = load i64, ptr %t6388
  %r6391 = icmp eq i64 %r6389, %r6390
  %r6392 = zext i1 %r6391 to i64
  store i64 %r6392, ptr %t6393
  %r6394 = load i64, ptr %t6393
  %r6395 = icmp ne i64 %r6394, 0
  store i64 zeroinitializer, ptr %t6396
  br i1 %r6395, label %L6397, label %L6399
L6397:
  %r6400 = call i64 @rt_sv_fail()
  store i64 %r6400, ptr %t6401
  store i64 0, ptr %t6396
  br label %L6399
L6399:
  store i64 10, ptr %t6402
  %r6403 = load i64, ptr %t6402
  store i64 10, ptr %t6404
  %r6405 = load i64, ptr %t6404
  %r6406 = call i64 @rt_st(i64 %r6405)
  store i64 %r6406, ptr %t6407
  store i64 1, ptr %t6408
  %r6409 = load i64, ptr %t6407
  %r6410 = load i64, ptr %t6408
  %r6411 = call i64 @rt_wadd(i64 %r6409, i64 %r6410, i64 7)
  store i64 %r6411, ptr %t6412
  %r6413 = load i64, ptr %t6412
  %r6414 = call i64 @rt_set_st(i64 %r6403,i64 %r6413)
  store i64 %r6414, ptr %t6415
  %r6416 = load i64, ptr %t6385
  store i64 %r6416, ptr %t6417
  %r6418 = load i64, ptr %t6417
  ret i64 %r6418
}
define i64 @rt_raw_free(i64 %a146) {
entry:
  %t6419 = alloca i64
  %t6421 = alloca i64
  %t6424 = alloca i64
  %t6426 = alloca i64
  %t6429 = alloca i64
  %t6430 = alloca i64
  %t6434 = alloca i64
  %t6437 = alloca i64
  %t6438 = alloca i64
  store i64 %a146, ptr %t6419
  %r6420 = load i64, ptr %t6419
  store i64 %r6420, ptr %t6421
  %r6422 = load i64, ptr %t6421
  %r6423 = load i64, ptr %t6421
  call void @free(i64 %r6423)
  store i64 10, ptr %t6424
  %r6425 = load i64, ptr %t6424
  store i64 10, ptr %t6426
  %r6427 = load i64, ptr %t6426
  %r6428 = call i64 @rt_st(i64 %r6427)
  store i64 %r6428, ptr %t6429
  store i64 1, ptr %t6430
  %r6431 = load i64, ptr %t6429
  %r6432 = load i64, ptr %t6430
  %r6433 = call i64 @rt_wsub(i64 %r6431, i64 %r6432, i64 7)
  store i64 %r6433, ptr %t6434
  %r6435 = load i64, ptr %t6434
  %r6436 = call i64 @rt_set_st(i64 %r6425,i64 %r6435)
  store i64 %r6436, ptr %t6437
  store i64 0, ptr %t6438
  %r6439 = load i64, ptr %t6438
  ret i64 %r6439
}
define i64 @rt_raw_read8(i64 %a147) {
entry:
  %t6440 = alloca i64
  %t6442 = alloca i64
  %t6445 = alloca i64
  store i64 %a147, ptr %t6440
  %r6441 = load i64, ptr %t6440
  store i64 %r6441, ptr %t6442
  %r6443 = load i64, ptr %t6442
  %r6444 = call i64 @rt_peek8(i64 %r6443)
  store i64 %r6444, ptr %t6445
  %r6446 = load i64, ptr %t6445
  ret i64 %r6446
}
define i64 @rt_raw_write8(i64 %a148,i64 %a149) {
entry:
  %t6447 = alloca i64
  %t6448 = alloca i64
  %t6450 = alloca i64
  %t6453 = alloca i64
  %t6456 = alloca i64
  %t6457 = alloca i64
  store i64 %a148, ptr %t6447
  store i64 %a149, ptr %t6448
  %r6449 = load i64, ptr %t6447
  store i64 %r6449, ptr %t6450
  %r6451 = load i64, ptr %t6450
  %r6452 = load i64, ptr %t6448
  store i64 %r6452, ptr %t6453
  %r6454 = load i64, ptr %t6453
  %r6455 = call i64 @rt_poke8(i64 %r6451,i64 %r6454)
  store i64 %r6455, ptr %t6456
  store i64 0, ptr %t6457
  %r6458 = load i64, ptr %t6457
  ret i64 %r6458
}
define i64 @rt_raw_read64(i64 %a150) {
entry:
  %t6459 = alloca i64
  %t6461 = alloca i64
  %t6464 = alloca i64
  store i64 %a150, ptr %t6459
  %r6460 = load i64, ptr %t6459
  store i64 %r6460, ptr %t6461
  %r6462 = load i64, ptr %t6461
  %r6463 = call i64 @rt_peek(i64 %r6462)
  store i64 %r6463, ptr %t6464
  %r6465 = load i64, ptr %t6464
  ret i64 %r6465
}
define i64 @rt_raw_write64(i64 %a151,i64 %a152) {
entry:
  %t6466 = alloca i64
  %t6467 = alloca i64
  %t6469 = alloca i64
  %t6472 = alloca i64
  %t6475 = alloca i64
  %t6476 = alloca i64
  store i64 %a151, ptr %t6466
  store i64 %a152, ptr %t6467
  %r6468 = load i64, ptr %t6466
  store i64 %r6468, ptr %t6469
  %r6470 = load i64, ptr %t6469
  %r6471 = load i64, ptr %t6467
  store i64 %r6471, ptr %t6472
  %r6473 = load i64, ptr %t6472
  %r6474 = call i64 @rt_poke(i64 %r6470,i64 %r6473)
  store i64 %r6474, ptr %t6475
  store i64 0, ptr %t6476
  %r6477 = load i64, ptr %t6476
  ret i64 %r6477
}
define i64 @rt_raw_copy(i64 %a153,i64 %a154,i64 %a155) {
entry:
  %t6478 = alloca i64
  %t6479 = alloca i64
  %t6480 = alloca i64
  %t6482 = alloca i64
  %t6485 = alloca i64
  %t6488 = alloca i64
  %t6494 = alloca i64
  %t6495 = alloca i64
  store i64 %a153, ptr %t6478
  store i64 %a154, ptr %t6479
  store i64 %a155, ptr %t6480
  %r6481 = load i64, ptr %t6478
  store i64 %r6481, ptr %t6482
  %r6483 = load i64, ptr %t6482
  %r6484 = load i64, ptr %t6479
  store i64 %r6484, ptr %t6485
  %r6486 = load i64, ptr %t6485
  %r6487 = load i64, ptr %t6480
  store i64 %r6487, ptr %t6488
  %r6489 = load i64, ptr %t6488
  %r6490 = load i64, ptr %t6482
  %r6491 = load i64, ptr %t6485
  %r6492 = load i64, ptr %t6488
  %r6493 = call i64 @memmove(i64 %r6490, i64 %r6491, i64 %r6492)
  store i64 %r6493, ptr %t6494
  store i64 0, ptr %t6495
  %r6496 = load i64, ptr %t6495
  ret i64 %r6496
}
define i64 @rt_raw_string_addr(i64 %a156) {
entry:
  %t6497 = alloca i64
  %t6499 = alloca i64
  %t6502 = alloca i64
  %t6503 = alloca i64
  %t6507 = alloca i64
  %t6510 = alloca i64
  store i64 %a156, ptr %t6497
  %r6498 = load i64, ptr %t6497
  store i64 %r6498, ptr %t6499
  %r6500 = load i64, ptr %t6499
  %r6501 = call i64 @rt_sv_obj(i64 %r6500)
  store i64 %r6501, ptr %t6502
  store i64 16, ptr %t6503
  %r6504 = load i64, ptr %t6502
  %r6505 = load i64, ptr %t6503
  %r6506 = call i64 @rt_wadd(i64 %r6504, i64 %r6505, i64 7)
  store i64 %r6506, ptr %t6507
  %r6508 = load i64, ptr %t6507
  %r6509 = call i64 @rt_peek(i64 %r6508)
  store i64 %r6509, ptr %t6510
  %r6511 = load i64, ptr %t6510
  ret i64 %r6511
}
define i64 @rt_raw_string_from(i64 %a157,i64 %a158) {
entry:
  %t6512 = alloca i64
  %t6513 = alloca i64
  %t6515 = alloca i64
  %t6516 = alloca i64
  %t6521 = alloca i64
  %t6529 = alloca i64
  %t6524 = alloca i64
  %t6531 = alloca i64
  %t6533 = alloca i64
  %t6535 = alloca i64
  %t6536 = alloca i64
  %t6541 = alloca i64
  %t6549 = alloca i64
  %t6552 = alloca i64
  %t6554 = alloca i64
  %t6556 = alloca i64
  %t6559 = alloca i64
  %t6562 = alloca i64
  %t6564 = alloca i64
  %t6565 = alloca i64
  %t6569 = alloca i64
  %t6572 = alloca i64
  %t6575 = alloca i64
  %t6578 = alloca i64
  %t6584 = alloca i64
  %t6586 = alloca i64
  %t6589 = alloca i64
  %t6592 = alloca i64
  %t6544 = alloca i64
  %t6594 = alloca i64
  store i64 %a157, ptr %t6512
  store i64 %a158, ptr %t6513
  %r6514 = load i64, ptr %t6513
  store i64 %r6514, ptr %t6515
  store i64 0, ptr %t6516
  %r6517 = load i64, ptr %t6515
  %r6518 = load i64, ptr %t6516
  %r6519 = icmp slt i64 %r6517, %r6518
  %r6520 = zext i1 %r6519 to i64
  store i64 %r6520, ptr %t6521
  %r6522 = load i64, ptr %t6521
  %r6523 = icmp ne i64 %r6522, 0
  store i64 zeroinitializer, ptr %t6524
  br i1 %r6523, label %L6525, label %L6527
L6525:
  %r6528 = call i64 @rt_sv_fail()
  store i64 %r6528, ptr %t6529
  store i64 0, ptr %t6524
  br label %L6527
L6527:
  %r6530 = call i64 @rt_str_new()
  store i64 %r6530, ptr %t6531
  %r6532 = load i64, ptr %t6531
  store i64 %r6532, ptr %t6533
  %r6534 = load i64, ptr %t6513
  store i64 %r6534, ptr %t6535
  store i64 0, ptr %t6536
  %r6537 = load i64, ptr %t6535
  %r6538 = load i64, ptr %t6536
  %r6539 = icmp ne i64 %r6537, %r6538
  %r6540 = zext i1 %r6539 to i64
  store i64 %r6540, ptr %t6541
  %r6542 = load i64, ptr %t6541
  %r6543 = icmp ne i64 %r6542, 0
  store i64 zeroinitializer, ptr %t6544
  br i1 %r6543, label %L6545, label %L6547
L6545:
  %r6548 = load i64, ptr %t6533
  store i64 %r6548, ptr %t6549
  %r6550 = load i64, ptr %t6549
  %r6551 = call i64 @rt_sv_obj(i64 %r6550)
  store i64 %r6551, ptr %t6552
  %r6553 = load i64, ptr %t6552
  store i64 %r6553, ptr %t6554
  %r6555 = load i64, ptr %t6554
  store i64 %r6555, ptr %t6556
  %r6557 = load i64, ptr %t6556
  %r6558 = load i64, ptr %t6513
  store i64 %r6558, ptr %t6559
  %r6560 = load i64, ptr %t6559
  %r6561 = call i64 @rt_s_reserve(i64 %r6557,i64 %r6560)
  store i64 %r6561, ptr %t6562
  %r6563 = load i64, ptr %t6554
  store i64 %r6563, ptr %t6564
  store i64 16, ptr %t6565
  %r6566 = load i64, ptr %t6564
  %r6567 = load i64, ptr %t6565
  %r6568 = call i64 @rt_wadd(i64 %r6566, i64 %r6567, i64 7)
  store i64 %r6568, ptr %t6569
  %r6570 = load i64, ptr %t6569
  %r6571 = call i64 @rt_peek(i64 %r6570)
  store i64 %r6571, ptr %t6572
  %r6573 = load i64, ptr %t6572
  %r6574 = load i64, ptr %t6512
  store i64 %r6574, ptr %t6575
  %r6576 = load i64, ptr %t6575
  %r6577 = load i64, ptr %t6513
  store i64 %r6577, ptr %t6578
  %r6579 = load i64, ptr %t6578
  %r6580 = load i64, ptr %t6572
  %r6581 = load i64, ptr %t6575
  %r6582 = load i64, ptr %t6578
  %r6583 = call i64 @memcpy(i64 %r6580, i64 %r6581, i64 %r6582)
  store i64 %r6583, ptr %t6584
  %r6585 = load i64, ptr %t6554
  store i64 %r6585, ptr %t6586
  %r6587 = load i64, ptr %t6586
  %r6588 = load i64, ptr %t6513
  store i64 %r6588, ptr %t6589
  %r6590 = load i64, ptr %t6589
  %r6591 = call i64 @rt_poke(i64 %r6587,i64 %r6590)
  store i64 %r6591, ptr %t6592
  store i64 0, ptr %t6544
  br label %L6547
L6547:
  %r6593 = load i64, ptr %t6533
  store i64 %r6593, ptr %t6594
  %r6595 = load i64, ptr %t6594
  ret i64 %r6595
}
define i64 @rt_fn_copy(i64 %a159) {
entry:
  %t6596 = alloca i64
  %t6598 = alloca i64
  %t6599 = alloca i64
  %t6604 = alloca i64
  %t6606 = alloca i64
  %t6612 = alloca i64
  %t6613 = alloca i64
  %t6618 = alloca i64
  %t6627 = alloca i64
  %t6622 = alloca i64
  %t6631 = alloca i64
  %t6632 = alloca i64
  %t6636 = alloca i64
  %t6639 = alloca i64
  %t6640 = alloca i64
  %t6644 = alloca i64
  %t6647 = alloca i64
  %t6648 = alloca i64
  %t6652 = alloca i64
  %t6655 = alloca i64
  %t6657 = alloca i64
  store i64 %a159, ptr %t6596
  %r6597 = load i64, ptr %t6596
  store i64 %r6597, ptr %t6598
  store i64 0, ptr %t6599
  %r6600 = load i64, ptr %t6598
  %r6601 = load i64, ptr %t6599
  %r6602 = icmp eq i64 %r6600, %r6601
  %r6603 = zext i1 %r6602 to i64
  store i64 %r6603, ptr %t6604
  %r6605 = load i64, ptr %t6604
  store i64 %r6605, ptr %t6606
  %r6607 = load i64, ptr %t6606
  %r6608 = icmp ne i64 %r6607, 0
  br i1 %r6608, label %L6610, label %L6609
L6609:
  %r6611 = load i64, ptr %t6596
  store i64 %r6611, ptr %t6612
  store i64 -1, ptr %t6613
  %r6614 = load i64, ptr %t6612
  %r6615 = load i64, ptr %t6613
  %r6616 = icmp eq i64 %r6614, %r6615
  %r6617 = zext i1 %r6616 to i64
  store i64 %r6617, ptr %t6618
  %r6619 = load i64, ptr %t6618
  store i64 %r6619, ptr %t6606
  br label %L6610
L6610:
  %r6620 = load i64, ptr %t6606
  %r6621 = icmp ne i64 %r6620, 0
  store i64 zeroinitializer, ptr %t6622
  br i1 %r6621, label %L6623, label %L6625
L6623:
  %r6626 = load i64, ptr %t6596
  store i64 %r6626, ptr %t6627
  %r6628 = load i64, ptr %t6627
  ret i64 %r6628
L6629:
  store i64 0, ptr %t6622
  br label %L6625
L6625:
  %r6630 = load i64, ptr %t6596
  store i64 %r6630, ptr %t6631
  store i64 8, ptr %t6632
  %r6633 = load i64, ptr %t6631
  %r6634 = load i64, ptr %t6632
  %r6635 = call i64 @rt_wadd(i64 %r6633, i64 %r6634, i64 7)
  store i64 %r6635, ptr %t6636
  %r6637 = load i64, ptr %t6636
  %r6638 = load i64, ptr %t6596
  store i64 %r6638, ptr %t6639
  store i64 8, ptr %t6640
  %r6641 = load i64, ptr %t6639
  %r6642 = load i64, ptr %t6640
  %r6643 = call i64 @rt_wadd(i64 %r6641, i64 %r6642, i64 7)
  store i64 %r6643, ptr %t6644
  %r6645 = load i64, ptr %t6644
  %r6646 = call i64 @rt_peek(i64 %r6645)
  store i64 %r6646, ptr %t6647
  store i64 1, ptr %t6648
  %r6649 = load i64, ptr %t6647
  %r6650 = load i64, ptr %t6648
  %r6651 = call i64 @rt_wadd(i64 %r6649, i64 %r6650, i64 7)
  store i64 %r6651, ptr %t6652
  %r6653 = load i64, ptr %t6652
  %r6654 = call i64 @rt_poke(i64 %r6637,i64 %r6653)
  store i64 %r6654, ptr %t6655
  %r6656 = load i64, ptr %t6596
  store i64 %r6656, ptr %t6657
  %r6658 = load i64, ptr %t6657
  ret i64 %r6658
}
define i64 @rt_fn_free(i64 %a160) {
entry:
  %t6659 = alloca i64
  %t6661 = alloca i64
  %t6662 = alloca i64
  %t6667 = alloca i64
  %t6669 = alloca i64
  %t6675 = alloca i64
  %t6676 = alloca i64
  %t6681 = alloca i64
  %t6689 = alloca i64
  %t6685 = alloca i64
  %t6693 = alloca i64
  %t6694 = alloca i64
  %t6698 = alloca i64
  %t6701 = alloca i64
  %t6702 = alloca i64
  %t6706 = alloca i64
  %t6708 = alloca i64
  %t6710 = alloca i64
  %t6711 = alloca i64
  %t6716 = alloca i64
  %t6724 = alloca i64
  %t6725 = alloca i64
  %t6729 = alloca i64
  %t6732 = alloca i64
  %t6735 = alloca i64
  %t6736 = alloca i64
  %t6719 = alloca i64
  %t6740 = alloca i64
  %t6741 = alloca i64
  %t6745 = alloca i64
  %t6748 = alloca i64
  %t6750 = alloca i64
  %t6752 = alloca i64
  %t6753 = alloca i64
  %t6758 = alloca i64
  %t6766 = alloca i64
  %t6769 = alloca i64
  %t6771 = alloca i64
  %t6761 = alloca i64
  %t6777 = alloca i64
  %t6780 = alloca i64
  store i64 %a160, ptr %t6659
  %r6660 = load i64, ptr %t6659
  store i64 %r6660, ptr %t6661
  store i64 0, ptr %t6662
  %r6663 = load i64, ptr %t6661
  %r6664 = load i64, ptr %t6662
  %r6665 = icmp eq i64 %r6663, %r6664
  %r6666 = zext i1 %r6665 to i64
  store i64 %r6666, ptr %t6667
  %r6668 = load i64, ptr %t6667
  store i64 %r6668, ptr %t6669
  %r6670 = load i64, ptr %t6669
  %r6671 = icmp ne i64 %r6670, 0
  br i1 %r6671, label %L6673, label %L6672
L6672:
  %r6674 = load i64, ptr %t6659
  store i64 %r6674, ptr %t6675
  store i64 -1, ptr %t6676
  %r6677 = load i64, ptr %t6675
  %r6678 = load i64, ptr %t6676
  %r6679 = icmp eq i64 %r6677, %r6678
  %r6680 = zext i1 %r6679 to i64
  store i64 %r6680, ptr %t6681
  %r6682 = load i64, ptr %t6681
  store i64 %r6682, ptr %t6669
  br label %L6673
L6673:
  %r6683 = load i64, ptr %t6669
  %r6684 = icmp ne i64 %r6683, 0
  store i64 zeroinitializer, ptr %t6685
  br i1 %r6684, label %L6686, label %L6688
L6686:
  store i64 0, ptr %t6689
  %r6690 = load i64, ptr %t6689
  ret i64 %r6690
L6691:
  store i64 0, ptr %t6685
  br label %L6688
L6688:
  %r6692 = load i64, ptr %t6659
  store i64 %r6692, ptr %t6693
  store i64 8, ptr %t6694
  %r6695 = load i64, ptr %t6693
  %r6696 = load i64, ptr %t6694
  %r6697 = call i64 @rt_wadd(i64 %r6695, i64 %r6696, i64 7)
  store i64 %r6697, ptr %t6698
  %r6699 = load i64, ptr %t6698
  %r6700 = call i64 @rt_peek(i64 %r6699)
  store i64 %r6700, ptr %t6701
  store i64 1, ptr %t6702
  %r6703 = load i64, ptr %t6701
  %r6704 = load i64, ptr %t6702
  %r6705 = call i64 @rt_wsub(i64 %r6703, i64 %r6704, i64 7)
  store i64 %r6705, ptr %t6706
  %r6707 = load i64, ptr %t6706
  store i64 %r6707, ptr %t6708
  %r6709 = load i64, ptr %t6708
  store i64 %r6709, ptr %t6710
  store i64 0, ptr %t6711
  %r6712 = load i64, ptr %t6710
  %r6713 = load i64, ptr %t6711
  %r6714 = icmp sgt i64 %r6712, %r6713
  %r6715 = zext i1 %r6714 to i64
  store i64 %r6715, ptr %t6716
  %r6717 = load i64, ptr %t6716
  %r6718 = icmp ne i64 %r6717, 0
  store i64 zeroinitializer, ptr %t6719
  br i1 %r6718, label %L6720, label %L6722
L6720:
  %r6723 = load i64, ptr %t6659
  store i64 %r6723, ptr %t6724
  store i64 8, ptr %t6725
  %r6726 = load i64, ptr %t6724
  %r6727 = load i64, ptr %t6725
  %r6728 = call i64 @rt_wadd(i64 %r6726, i64 %r6727, i64 7)
  store i64 %r6728, ptr %t6729
  %r6730 = load i64, ptr %t6729
  %r6731 = load i64, ptr %t6708
  store i64 %r6731, ptr %t6732
  %r6733 = load i64, ptr %t6732
  %r6734 = call i64 @rt_poke(i64 %r6730,i64 %r6733)
  store i64 %r6734, ptr %t6735
  store i64 0, ptr %t6736
  %r6737 = load i64, ptr %t6736
  ret i64 %r6737
L6738:
  store i64 0, ptr %t6719
  br label %L6722
L6722:
  %r6739 = load i64, ptr %t6659
  store i64 %r6739, ptr %t6740
  store i64 16, ptr %t6741
  %r6742 = load i64, ptr %t6740
  %r6743 = load i64, ptr %t6741
  %r6744 = call i64 @rt_wadd(i64 %r6742, i64 %r6743, i64 7)
  store i64 %r6744, ptr %t6745
  %r6746 = load i64, ptr %t6745
  %r6747 = call i64 @rt_peek(i64 %r6746)
  store i64 %r6747, ptr %t6748
  %r6749 = load i64, ptr %t6748
  store i64 %r6749, ptr %t6750
  %r6751 = load i64, ptr %t6750
  store i64 %r6751, ptr %t6752
  store i64 0, ptr %t6753
  %r6754 = load i64, ptr %t6752
  %r6755 = load i64, ptr %t6753
  %r6756 = icmp ne i64 %r6754, %r6755
  %r6757 = zext i1 %r6756 to i64
  store i64 %r6757, ptr %t6758
  %r6759 = load i64, ptr %t6758
  %r6760 = icmp ne i64 %r6759, 0
  store i64 zeroinitializer, ptr %t6761
  br i1 %r6760, label %L6762, label %L6764
L6762:
  %r6765 = load i64, ptr %t6750
  store i64 %r6765, ptr %t6766
  %r6767 = load i64, ptr %t6766
  %r6768 = load i64, ptr %t6659
  store i64 %r6768, ptr %t6769
  %r6770 = load i64, ptr %t6769
  store i64 0, ptr %t6771
  %r6772 = load i64, ptr %t6771
  %r6773 = load i64, ptr %t6766
  %r6774 = load i64, ptr %t6769
  %r6775 = load i64, ptr %t6771
  call void @tr_call2v(i64 %r6773, i64 %r6774, i64 %r6775)
  store i64 0, ptr %t6761
  br label %L6764
L6764:
  %r6776 = load i64, ptr %t6659
  store i64 %r6776, ptr %t6777
  %r6778 = load i64, ptr %t6777
  %r6779 = call i64 @rt_box_free(i64 %r6778)
  store i64 %r6779, ptr %t6780
  %r6781 = load i64, ptr %t6780
  ret i64 %r6781
}
define i64 @rt_set_hooks(i64 %a161,i64 %a162) {
entry:
  %t6782 = alloca i64
  %t6783 = alloca i64
  %t6784 = alloca i64
  %t6787 = alloca i64
  %t6790 = alloca i64
  %t6791 = alloca i64
  %t6794 = alloca i64
  %t6797 = alloca i64
  store i64 %a161, ptr %t6782
  store i64 %a162, ptr %t6783
  store i64 11, ptr %t6784
  %r6785 = load i64, ptr %t6784
  %r6786 = load i64, ptr %t6782
  store i64 %r6786, ptr %t6787
  %r6788 = load i64, ptr %t6787
  %r6789 = call i64 @rt_set_st(i64 %r6785,i64 %r6788)
  store i64 %r6789, ptr %t6790
  store i64 12, ptr %t6791
  %r6792 = load i64, ptr %t6791
  %r6793 = load i64, ptr %t6783
  store i64 %r6793, ptr %t6794
  %r6795 = load i64, ptr %t6794
  %r6796 = call i64 @rt_set_st(i64 %r6792,i64 %r6795)
  store i64 %r6796, ptr %t6797
  ret i64 0
}
define i64 @rt_runtime_init() {
entry:
  %t6799 = alloca i64
  %t6801 = alloca i64
  %t6803 = alloca i64
  %t6804 = alloca i64
  %t6809 = alloca i64
  %t6816 = alloca i64
  %t6818 = alloca i64
  %t6821 = alloca i64
  %t6822 = alloca i64
  %t6824 = alloca i64
  %t6827 = alloca i64
  %t6812 = alloca i64
  %r6798 = call i64 @tr_stats_wanted()
  store i64 %r6798, ptr %t6799
  %r6800 = load i64, ptr %t6799
  store i64 %r6800, ptr %t6801
  %r6802 = load i64, ptr %t6801
  store i64 %r6802, ptr %t6803
  store i64 0, ptr %t6804
  %r6805 = load i64, ptr %t6803
  %r6806 = load i64, ptr %t6804
  %r6807 = icmp ne i64 %r6805, %r6806
  %r6808 = zext i1 %r6807 to i64
  store i64 %r6808, ptr %t6809
  %r6810 = load i64, ptr %t6809
  %r6811 = icmp ne i64 %r6810, 0
  store i64 zeroinitializer, ptr %t6812
  br i1 %r6811, label %L6813, label %L6815
L6813:
  store i64 13, ptr %t6816
  %r6817 = load i64, ptr %t6816
  store i64 1, ptr %t6818
  %r6819 = load i64, ptr %t6818
  %r6820 = call i64 @rt_set_st(i64 %r6817,i64 %r6819)
  store i64 %r6820, ptr %t6821
  store i64 3, ptr %t6822
  %r6823 = load i64, ptr %t6822
  store i64 1, ptr %t6824
  %r6825 = load i64, ptr %t6824
  %r6826 = call i64 @rt_set_shared(i64 %r6823,i64 %r6825)
  store i64 %r6826, ptr %t6827
  call void @tr_at_exit()
  store i64 0, ptr %t6812
  br label %L6815
L6815:
  %r6828 = load i64, ptr %t6812
  ret i64 %r6828
}
define i64 @rt_set_stats(i64 %a163) {
entry:
  %t6829 = alloca i64
  %t6830 = alloca i64
  %t6833 = alloca i64
  %t6836 = alloca i64
  store i64 %a163, ptr %t6829
  store i64 13, ptr %t6830
  %r6831 = load i64, ptr %t6830
  %r6832 = load i64, ptr %t6829
  store i64 %r6832, ptr %t6833
  %r6834 = load i64, ptr %t6833
  %r6835 = call i64 @rt_set_st(i64 %r6831,i64 %r6834)
  store i64 %r6835, ptr %t6836
  ret i64 0
}
define i64 @rt_runtime_finish() {
entry:
  %t6837 = alloca i64
  %t6840 = alloca i64
  %t6841 = alloca i64
  %t6846 = alloca i64
  %t6849 = alloca i64
  %t6855 = alloca i64
  %t6856 = alloca i64
  %t6859 = alloca i64
  %t6862 = alloca i64
  %t6864 = alloca i64
  %t6865 = alloca i64
  %t6868 = alloca i64
  %t6871 = alloca i64
  %t6873 = alloca i64
  %t6874 = alloca i64
  %t6877 = alloca i64
  %t6880 = alloca i64
  %t6882 = alloca i64
  %t6883 = alloca i64
  %t6886 = alloca i64
  %t6889 = alloca i64
  %t6891 = alloca i64
  %t6892 = alloca i64
  %t6895 = alloca i64
  %t6898 = alloca i64
  %t6899 = alloca i64
  %t6902 = alloca i64
  store i64 13, ptr %t6837
  %r6838 = load i64, ptr %t6837
  %r6839 = call i64 @rt_st(i64 %r6838)
  store i64 %r6839, ptr %t6840
  store i64 0, ptr %t6841
  %r6842 = load i64, ptr %t6840
  %r6843 = load i64, ptr %t6841
  %r6844 = icmp eq i64 %r6842, %r6843
  %r6845 = zext i1 %r6844 to i64
  store i64 %r6845, ptr %t6846
  %r6847 = load i64, ptr %t6846
  %r6848 = icmp ne i64 %r6847, 0
  store i64 zeroinitializer, ptr %t6849
  br i1 %r6848, label %L6850, label %L6852
L6850:
  ret i64 0
L6853:
  store i64 0, ptr %t6849
  br label %L6852
L6852:
  %r6854 = call i64 @rt_m_stats_a()
  store i64 %r6854, ptr %t6855
  store i64 4, ptr %t6856
  %r6857 = load i64, ptr %t6856
  %r6858 = call i64 @rt_st(i64 %r6857)
  store i64 %r6858, ptr %t6859
  %r6860 = load i64, ptr %t6859
  %r6861 = call i64 @rt_err_int(i64 %r6860)
  store i64 %r6861, ptr %t6862
  %r6863 = call i64 @rt_m_stats_b()
  store i64 %r6863, ptr %t6864
  store i64 9, ptr %t6865
  %r6866 = load i64, ptr %t6865
  %r6867 = call i64 @rt_st(i64 %r6866)
  store i64 %r6867, ptr %t6868
  %r6869 = load i64, ptr %t6868
  %r6870 = call i64 @rt_err_int(i64 %r6869)
  store i64 %r6870, ptr %t6871
  %r6872 = call i64 @rt_m_stats_c()
  store i64 %r6872, ptr %t6873
  store i64 10, ptr %t6874
  %r6875 = load i64, ptr %t6874
  %r6876 = call i64 @rt_st(i64 %r6875)
  store i64 %r6876, ptr %t6877
  %r6878 = load i64, ptr %t6877
  %r6879 = call i64 @rt_err_int(i64 %r6878)
  store i64 %r6879, ptr %t6880
  %r6881 = call i64 @rt_m_stats_d()
  store i64 %r6881, ptr %t6882
  store i64 1, ptr %t6883
  %r6884 = load i64, ptr %t6883
  %r6885 = call i64 @rt_st(i64 %r6884)
  store i64 %r6885, ptr %t6886
  %r6887 = load i64, ptr %t6886
  %r6888 = call i64 @rt_err_int(i64 %r6887)
  store i64 %r6888, ptr %t6889
  %r6890 = call i64 @rt_m_stats_b()
  store i64 %r6890, ptr %t6891
  store i64 6, ptr %t6892
  %r6893 = load i64, ptr %t6892
  %r6894 = call i64 @rt_st(i64 %r6893)
  store i64 %r6894, ptr %t6895
  %r6896 = load i64, ptr %t6895
  %r6897 = call i64 @rt_err_int(i64 %r6896)
  store i64 %r6897, ptr %t6898
  store i64 10, ptr %t6899
  %r6900 = load i64, ptr %t6899
  %r6901 = call i64 @rt_err(i64 %r6900)
  store i64 %r6901, ptr %t6902
  ret i64 0
}
define i64 @rt_m_task_args() {
entry:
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
  store i64 105, ptr %t6903
  %r6904 = load i64, ptr %t6903
  %r6905 = call i64 @rt_err(i64 %r6904)
  store i64 %r6905, ptr %t6906
  store i64 110, ptr %t6907
  %r6908 = load i64, ptr %t6907
  %r6909 = call i64 @rt_err(i64 %r6908)
  store i64 %r6909, ptr %t6910
  store i64 118, ptr %t6911
  %r6912 = load i64, ptr %t6911
  %r6913 = call i64 @rt_err(i64 %r6912)
  store i64 %r6913, ptr %t6914
  store i64 97, ptr %t6915
  %r6916 = load i64, ptr %t6915
  %r6917 = call i64 @rt_err(i64 %r6916)
  store i64 %r6917, ptr %t6918
  store i64 108, ptr %t6919
  %r6920 = load i64, ptr %t6919
  %r6921 = call i64 @rt_err(i64 %r6920)
  store i64 %r6921, ptr %t6922
  store i64 105, ptr %t6923
  %r6924 = load i64, ptr %t6923
  %r6925 = call i64 @rt_err(i64 %r6924)
  store i64 %r6925, ptr %t6926
  store i64 100, ptr %t6927
  %r6928 = load i64, ptr %t6927
  %r6929 = call i64 @rt_err(i64 %r6928)
  store i64 %r6929, ptr %t6930
  store i64 32, ptr %t6931
  %r6932 = load i64, ptr %t6931
  %r6933 = call i64 @rt_err(i64 %r6932)
  store i64 %r6933, ptr %t6934
  store i64 116, ptr %t6935
  %r6936 = load i64, ptr %t6935
  %r6937 = call i64 @rt_err(i64 %r6936)
  store i64 %r6937, ptr %t6938
  store i64 97, ptr %t6939
  %r6940 = load i64, ptr %t6939
  %r6941 = call i64 @rt_err(i64 %r6940)
  store i64 %r6941, ptr %t6942
  store i64 115, ptr %t6943
  %r6944 = load i64, ptr %t6943
  %r6945 = call i64 @rt_err(i64 %r6944)
  store i64 %r6945, ptr %t6946
  store i64 107, ptr %t6947
  %r6948 = load i64, ptr %t6947
  %r6949 = call i64 @rt_err(i64 %r6948)
  store i64 %r6949, ptr %t6950
  store i64 32, ptr %t6951
  %r6952 = load i64, ptr %t6951
  %r6953 = call i64 @rt_err(i64 %r6952)
  store i64 %r6953, ptr %t6954
  store i64 97, ptr %t6955
  %r6956 = load i64, ptr %t6955
  %r6957 = call i64 @rt_err(i64 %r6956)
  store i64 %r6957, ptr %t6958
  store i64 114, ptr %t6959
  %r6960 = load i64, ptr %t6959
  %r6961 = call i64 @rt_err(i64 %r6960)
  store i64 %r6961, ptr %t6962
  store i64 103, ptr %t6963
  %r6964 = load i64, ptr %t6963
  %r6965 = call i64 @rt_err(i64 %r6964)
  store i64 %r6965, ptr %t6966
  store i64 117, ptr %t6967
  %r6968 = load i64, ptr %t6967
  %r6969 = call i64 @rt_err(i64 %r6968)
  store i64 %r6969, ptr %t6970
  store i64 109, ptr %t6971
  %r6972 = load i64, ptr %t6971
  %r6973 = call i64 @rt_err(i64 %r6972)
  store i64 %r6973, ptr %t6974
  store i64 101, ptr %t6975
  %r6976 = load i64, ptr %t6975
  %r6977 = call i64 @rt_err(i64 %r6976)
  store i64 %r6977, ptr %t6978
  store i64 110, ptr %t6979
  %r6980 = load i64, ptr %t6979
  %r6981 = call i64 @rt_err(i64 %r6980)
  store i64 %r6981, ptr %t6982
  store i64 116, ptr %t6983
  %r6984 = load i64, ptr %t6983
  %r6985 = call i64 @rt_err(i64 %r6984)
  store i64 %r6985, ptr %t6986
  store i64 32, ptr %t6987
  %r6988 = load i64, ptr %t6987
  %r6989 = call i64 @rt_err(i64 %r6988)
  store i64 %r6989, ptr %t6990
  store i64 97, ptr %t6991
  %r6992 = load i64, ptr %t6991
  %r6993 = call i64 @rt_err(i64 %r6992)
  store i64 %r6993, ptr %t6994
  store i64 114, ptr %t6995
  %r6996 = load i64, ptr %t6995
  %r6997 = call i64 @rt_err(i64 %r6996)
  store i64 %r6997, ptr %t6998
  store i64 114, ptr %t6999
  %r7000 = load i64, ptr %t6999
  %r7001 = call i64 @rt_err(i64 %r7000)
  store i64 %r7001, ptr %t7002
  store i64 97, ptr %t7003
  %r7004 = load i64, ptr %t7003
  %r7005 = call i64 @rt_err(i64 %r7004)
  store i64 %r7005, ptr %t7006
  store i64 121, ptr %t7007
  %r7008 = load i64, ptr %t7007
  %r7009 = call i64 @rt_err(i64 %r7008)
  store i64 %r7009, ptr %t7010
  ret i64 0
}
define i64 @rt_m_task_alloc() {
entry:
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
  store i64 116, ptr %t7011
  %r7012 = load i64, ptr %t7011
  %r7013 = call i64 @rt_err(i64 %r7012)
  store i64 %r7013, ptr %t7014
  store i64 97, ptr %t7015
  %r7016 = load i64, ptr %t7015
  %r7017 = call i64 @rt_err(i64 %r7016)
  store i64 %r7017, ptr %t7018
  store i64 115, ptr %t7019
  %r7020 = load i64, ptr %t7019
  %r7021 = call i64 @rt_err(i64 %r7020)
  store i64 %r7021, ptr %t7022
  store i64 107, ptr %t7023
  %r7024 = load i64, ptr %t7023
  %r7025 = call i64 @rt_err(i64 %r7024)
  store i64 %r7025, ptr %t7026
  store i64 32, ptr %t7027
  %r7028 = load i64, ptr %t7027
  %r7029 = call i64 @rt_err(i64 %r7028)
  store i64 %r7029, ptr %t7030
  store i64 97, ptr %t7031
  %r7032 = load i64, ptr %t7031
  %r7033 = call i64 @rt_err(i64 %r7032)
  store i64 %r7033, ptr %t7034
  store i64 108, ptr %t7035
  %r7036 = load i64, ptr %t7035
  %r7037 = call i64 @rt_err(i64 %r7036)
  store i64 %r7037, ptr %t7038
  store i64 108, ptr %t7039
  %r7040 = load i64, ptr %t7039
  %r7041 = call i64 @rt_err(i64 %r7040)
  store i64 %r7041, ptr %t7042
  store i64 111, ptr %t7043
  %r7044 = load i64, ptr %t7043
  %r7045 = call i64 @rt_err(i64 %r7044)
  store i64 %r7045, ptr %t7046
  store i64 99, ptr %t7047
  %r7048 = load i64, ptr %t7047
  %r7049 = call i64 @rt_err(i64 %r7048)
  store i64 %r7049, ptr %t7050
  store i64 97, ptr %t7051
  %r7052 = load i64, ptr %t7051
  %r7053 = call i64 @rt_err(i64 %r7052)
  store i64 %r7053, ptr %t7054
  store i64 116, ptr %t7055
  %r7056 = load i64, ptr %t7055
  %r7057 = call i64 @rt_err(i64 %r7056)
  store i64 %r7057, ptr %t7058
  store i64 105, ptr %t7059
  %r7060 = load i64, ptr %t7059
  %r7061 = call i64 @rt_err(i64 %r7060)
  store i64 %r7061, ptr %t7062
  store i64 111, ptr %t7063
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
define i64 @rt_m_task_input() {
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
  store i64 116, ptr %t7099
  %r7100 = load i64, ptr %t7099
  %r7101 = call i64 @rt_err(i64 %r7100)
  store i64 %r7101, ptr %t7102
  store i64 97, ptr %t7103
  %r7104 = load i64, ptr %t7103
  %r7105 = call i64 @rt_err(i64 %r7104)
  store i64 %r7105, ptr %t7106
  store i64 115, ptr %t7107
  %r7108 = load i64, ptr %t7107
  %r7109 = call i64 @rt_err(i64 %r7108)
  store i64 %r7109, ptr %t7110
  store i64 107, ptr %t7111
  %r7112 = load i64, ptr %t7111
  %r7113 = call i64 @rt_err(i64 %r7112)
  store i64 %r7113, ptr %t7114
  store i64 32, ptr %t7115
  %r7116 = load i64, ptr %t7115
  %r7117 = call i64 @rt_err(i64 %r7116)
  store i64 %r7117, ptr %t7118
  store i64 97, ptr %t7119
  %r7120 = load i64, ptr %t7119
  %r7121 = call i64 @rt_err(i64 %r7120)
  store i64 %r7121, ptr %t7122
  store i64 114, ptr %t7123
  %r7124 = load i64, ptr %t7123
  %r7125 = call i64 @rt_err(i64 %r7124)
  store i64 %r7125, ptr %t7126
  store i64 103, ptr %t7127
  %r7128 = load i64, ptr %t7127
  %r7129 = call i64 @rt_err(i64 %r7128)
  store i64 %r7129, ptr %t7130
  store i64 117, ptr %t7131
  %r7132 = load i64, ptr %t7131
  %r7133 = call i64 @rt_err(i64 %r7132)
  store i64 %r7133, ptr %t7134
  store i64 109, ptr %t7135
  %r7136 = load i64, ptr %t7135
  %r7137 = call i64 @rt_err(i64 %r7136)
  store i64 %r7137, ptr %t7138
  store i64 101, ptr %t7139
  %r7140 = load i64, ptr %t7139
  %r7141 = call i64 @rt_err(i64 %r7140)
  store i64 %r7141, ptr %t7142
  store i64 110, ptr %t7143
  %r7144 = load i64, ptr %t7143
  %r7145 = call i64 @rt_err(i64 %r7144)
  store i64 %r7145, ptr %t7146
  store i64 116, ptr %t7147
  %r7148 = load i64, ptr %t7147
  %r7149 = call i64 @rt_err(i64 %r7148)
  store i64 %r7149, ptr %t7150
  store i64 32, ptr %t7151
  %r7152 = load i64, ptr %t7151
  %r7153 = call i64 @rt_err(i64 %r7152)
  store i64 %r7153, ptr %t7154
  store i64 97, ptr %t7155
  %r7156 = load i64, ptr %t7155
  %r7157 = call i64 @rt_err(i64 %r7156)
  store i64 %r7157, ptr %t7158
  store i64 108, ptr %t7159
  %r7160 = load i64, ptr %t7159
  %r7161 = call i64 @rt_err(i64 %r7160)
  store i64 %r7161, ptr %t7162
  store i64 108, ptr %t7163
  %r7164 = load i64, ptr %t7163
  %r7165 = call i64 @rt_err(i64 %r7164)
  store i64 %r7165, ptr %t7166
  store i64 111, ptr %t7167
  %r7168 = load i64, ptr %t7167
  %r7169 = call i64 @rt_err(i64 %r7168)
  store i64 %r7169, ptr %t7170
  store i64 99, ptr %t7171
  %r7172 = load i64, ptr %t7171
  %r7173 = call i64 @rt_err(i64 %r7172)
  store i64 %r7173, ptr %t7174
  store i64 97, ptr %t7175
  %r7176 = load i64, ptr %t7175
  %r7177 = call i64 @rt_err(i64 %r7176)
  store i64 %r7177, ptr %t7178
  store i64 116, ptr %t7179
  %r7180 = load i64, ptr %t7179
  %r7181 = call i64 @rt_err(i64 %r7180)
  store i64 %r7181, ptr %t7182
  store i64 105, ptr %t7183
  %r7184 = load i64, ptr %t7183
  %r7185 = call i64 @rt_err(i64 %r7184)
  store i64 %r7185, ptr %t7186
  store i64 111, ptr %t7187
  %r7188 = load i64, ptr %t7187
  %r7189 = call i64 @rt_err(i64 %r7188)
  store i64 %r7189, ptr %t7190
  store i64 110, ptr %t7191
  %r7192 = load i64, ptr %t7191
  %r7193 = call i64 @rt_err(i64 %r7192)
  store i64 %r7193, ptr %t7194
  store i64 32, ptr %t7195
  %r7196 = load i64, ptr %t7195
  %r7197 = call i64 @rt_err(i64 %r7196)
  store i64 %r7197, ptr %t7198
  store i64 102, ptr %t7199
  %r7200 = load i64, ptr %t7199
  %r7201 = call i64 @rt_err(i64 %r7200)
  store i64 %r7201, ptr %t7202
  store i64 97, ptr %t7203
  %r7204 = load i64, ptr %t7203
  %r7205 = call i64 @rt_err(i64 %r7204)
  store i64 %r7205, ptr %t7206
  store i64 105, ptr %t7207
  %r7208 = load i64, ptr %t7207
  %r7209 = call i64 @rt_err(i64 %r7208)
  store i64 %r7209, ptr %t7210
  store i64 108, ptr %t7211
  %r7212 = load i64, ptr %t7211
  %r7213 = call i64 @rt_err(i64 %r7212)
  store i64 %r7213, ptr %t7214
  store i64 101, ptr %t7215
  %r7216 = load i64, ptr %t7215
  %r7217 = call i64 @rt_err(i64 %r7216)
  store i64 %r7217, ptr %t7218
  store i64 100, ptr %t7219
  %r7220 = load i64, ptr %t7219
  %r7221 = call i64 @rt_err(i64 %r7220)
  store i64 %r7221, ptr %t7222
  ret i64 0
}
define i64 @rt_m_task_start() {
entry:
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
  store i64 119, ptr %t7223
  %r7224 = load i64, ptr %t7223
  %r7225 = call i64 @rt_err(i64 %r7224)
  store i64 %r7225, ptr %t7226
  store i64 111, ptr %t7227
  %r7228 = load i64, ptr %t7227
  %r7229 = call i64 @rt_err(i64 %r7228)
  store i64 %r7229, ptr %t7230
  store i64 114, ptr %t7231
  %r7232 = load i64, ptr %t7231
  %r7233 = call i64 @rt_err(i64 %r7232)
  store i64 %r7233, ptr %t7234
  store i64 107, ptr %t7235
  %r7236 = load i64, ptr %t7235
  %r7237 = call i64 @rt_err(i64 %r7236)
  store i64 %r7237, ptr %t7238
  store i64 101, ptr %t7239
  %r7240 = load i64, ptr %t7239
  %r7241 = call i64 @rt_err(i64 %r7240)
  store i64 %r7241, ptr %t7242
  store i64 114, ptr %t7243
  %r7244 = load i64, ptr %t7243
  %r7245 = call i64 @rt_err(i64 %r7244)
  store i64 %r7245, ptr %t7246
  store i64 32, ptr %t7247
  %r7248 = load i64, ptr %t7247
  %r7249 = call i64 @rt_err(i64 %r7248)
  store i64 %r7249, ptr %t7250
  store i64 99, ptr %t7251
  %r7252 = load i64, ptr %t7251
  %r7253 = call i64 @rt_err(i64 %r7252)
  store i64 %r7253, ptr %t7254
  store i64 114, ptr %t7255
  %r7256 = load i64, ptr %t7255
  %r7257 = call i64 @rt_err(i64 %r7256)
  store i64 %r7257, ptr %t7258
  store i64 101, ptr %t7259
  %r7260 = load i64, ptr %t7259
  %r7261 = call i64 @rt_err(i64 %r7260)
  store i64 %r7261, ptr %t7262
  store i64 97, ptr %t7263
  %r7264 = load i64, ptr %t7263
  %r7265 = call i64 @rt_err(i64 %r7264)
  store i64 %r7265, ptr %t7266
  store i64 116, ptr %t7267
  %r7268 = load i64, ptr %t7267
  %r7269 = call i64 @rt_err(i64 %r7268)
  store i64 %r7269, ptr %t7270
  store i64 105, ptr %t7271
  %r7272 = load i64, ptr %t7271
  %r7273 = call i64 @rt_err(i64 %r7272)
  store i64 %r7273, ptr %t7274
  store i64 111, ptr %t7275
  %r7276 = load i64, ptr %t7275
  %r7277 = call i64 @rt_err(i64 %r7276)
  store i64 %r7277, ptr %t7278
  store i64 110, ptr %t7279
  %r7280 = load i64, ptr %t7279
  %r7281 = call i64 @rt_err(i64 %r7280)
  store i64 %r7281, ptr %t7282
  store i64 32, ptr %t7283
  %r7284 = load i64, ptr %t7283
  %r7285 = call i64 @rt_err(i64 %r7284)
  store i64 %r7285, ptr %t7286
  store i64 102, ptr %t7287
  %r7288 = load i64, ptr %t7287
  %r7289 = call i64 @rt_err(i64 %r7288)
  store i64 %r7289, ptr %t7290
  store i64 97, ptr %t7291
  %r7292 = load i64, ptr %t7291
  %r7293 = call i64 @rt_err(i64 %r7292)
  store i64 %r7293, ptr %t7294
  store i64 105, ptr %t7295
  %r7296 = load i64, ptr %t7295
  %r7297 = call i64 @rt_err(i64 %r7296)
  store i64 %r7297, ptr %t7298
  store i64 108, ptr %t7299
  %r7300 = load i64, ptr %t7299
  %r7301 = call i64 @rt_err(i64 %r7300)
  store i64 %r7301, ptr %t7302
  store i64 101, ptr %t7303
  %r7304 = load i64, ptr %t7303
  %r7305 = call i64 @rt_err(i64 %r7304)
  store i64 %r7305, ptr %t7306
  store i64 100, ptr %t7307
  %r7308 = load i64, ptr %t7307
  %r7309 = call i64 @rt_err(i64 %r7308)
  store i64 %r7309, ptr %t7310
  ret i64 0
}
define i64 @rt_m_task_join() {
entry:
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
  store i64 106, ptr %t7311
  %r7312 = load i64, ptr %t7311
  %r7313 = call i64 @rt_err(i64 %r7312)
  store i64 %r7313, ptr %t7314
  store i64 111, ptr %t7315
  %r7316 = load i64, ptr %t7315
  %r7317 = call i64 @rt_err(i64 %r7316)
  store i64 %r7317, ptr %t7318
  store i64 105, ptr %t7319
  %r7320 = load i64, ptr %t7319
  %r7321 = call i64 @rt_err(i64 %r7320)
  store i64 %r7321, ptr %t7322
  store i64 110, ptr %t7323
  %r7324 = load i64, ptr %t7323
  %r7325 = call i64 @rt_err(i64 %r7324)
  store i64 %r7325, ptr %t7326
  store i64 32, ptr %t7327
  %r7328 = load i64, ptr %t7327
  %r7329 = call i64 @rt_err(i64 %r7328)
  store i64 %r7329, ptr %t7330
  store i64 102, ptr %t7331
  %r7332 = load i64, ptr %t7331
  %r7333 = call i64 @rt_err(i64 %r7332)
  store i64 %r7333, ptr %t7334
  store i64 97, ptr %t7335
  %r7336 = load i64, ptr %t7335
  %r7337 = call i64 @rt_err(i64 %r7336)
  store i64 %r7337, ptr %t7338
  store i64 105, ptr %t7339
  %r7340 = load i64, ptr %t7339
  %r7341 = call i64 @rt_err(i64 %r7340)
  store i64 %r7341, ptr %t7342
  store i64 108, ptr %t7343
  %r7344 = load i64, ptr %t7343
  %r7345 = call i64 @rt_err(i64 %r7344)
  store i64 %r7345, ptr %t7346
  store i64 101, ptr %t7347
  %r7348 = load i64, ptr %t7347
  %r7349 = call i64 @rt_err(i64 %r7348)
  store i64 %r7349, ptr %t7350
  store i64 100, ptr %t7351
  %r7352 = load i64, ptr %t7351
  %r7353 = call i64 @rt_err(i64 %r7352)
  store i64 %r7353, ptr %t7354
  ret i64 0
}
define i64 @rt_m_sig_alloc() {
entry:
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
  store i64 115, ptr %t7355
  %r7356 = load i64, ptr %t7355
  %r7357 = call i64 @rt_err(i64 %r7356)
  store i64 %r7357, ptr %t7358
  store i64 105, ptr %t7359
  %r7360 = load i64, ptr %t7359
  %r7361 = call i64 @rt_err(i64 %r7360)
  store i64 %r7361, ptr %t7362
  store i64 103, ptr %t7363
  %r7364 = load i64, ptr %t7363
  %r7365 = call i64 @rt_err(i64 %r7364)
  store i64 %r7365, ptr %t7366
  store i64 110, ptr %t7367
  %r7368 = load i64, ptr %t7367
  %r7369 = call i64 @rt_err(i64 %r7368)
  store i64 %r7369, ptr %t7370
  store i64 97, ptr %t7371
  %r7372 = load i64, ptr %t7371
  %r7373 = call i64 @rt_err(i64 %r7372)
  store i64 %r7373, ptr %t7374
  store i64 108, ptr %t7375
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
define i64 @rt_m_sig_wait() {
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
  store i64 115, ptr %t7451
  %r7452 = load i64, ptr %t7451
  %r7453 = call i64 @rt_err(i64 %r7452)
  store i64 %r7453, ptr %t7454
  store i64 105, ptr %t7455
  %r7456 = load i64, ptr %t7455
  %r7457 = call i64 @rt_err(i64 %r7456)
  store i64 %r7457, ptr %t7458
  store i64 103, ptr %t7459
  %r7460 = load i64, ptr %t7459
  %r7461 = call i64 @rt_err(i64 %r7460)
  store i64 %r7461, ptr %t7462
  store i64 110, ptr %t7463
  %r7464 = load i64, ptr %t7463
  %r7465 = call i64 @rt_err(i64 %r7464)
  store i64 %r7465, ptr %t7466
  store i64 97, ptr %t7467
  %r7468 = load i64, ptr %t7467
  %r7469 = call i64 @rt_err(i64 %r7468)
  store i64 %r7469, ptr %t7470
  store i64 108, ptr %t7471
  %r7472 = load i64, ptr %t7471
  %r7473 = call i64 @rt_err(i64 %r7472)
  store i64 %r7473, ptr %t7474
  store i64 32, ptr %t7475
  %r7476 = load i64, ptr %t7475
  %r7477 = call i64 @rt_err(i64 %r7476)
  store i64 %r7477, ptr %t7478
  store i64 119, ptr %t7479
  %r7480 = load i64, ptr %t7479
  %r7481 = call i64 @rt_err(i64 %r7480)
  store i64 %r7481, ptr %t7482
  store i64 97, ptr %t7483
  %r7484 = load i64, ptr %t7483
  %r7485 = call i64 @rt_err(i64 %r7484)
  store i64 %r7485, ptr %t7486
  store i64 105, ptr %t7487
  %r7488 = load i64, ptr %t7487
  %r7489 = call i64 @rt_err(i64 %r7488)
  store i64 %r7489, ptr %t7490
  store i64 116, ptr %t7491
  %r7492 = load i64, ptr %t7491
  %r7493 = call i64 @rt_err(i64 %r7492)
  store i64 %r7493, ptr %t7494
  store i64 32, ptr %t7495
  %r7496 = load i64, ptr %t7495
  %r7497 = call i64 @rt_err(i64 %r7496)
  store i64 %r7497, ptr %t7498
  store i64 102, ptr %t7499
  %r7500 = load i64, ptr %t7499
  %r7501 = call i64 @rt_err(i64 %r7500)
  store i64 %r7501, ptr %t7502
  store i64 97, ptr %t7503
  %r7504 = load i64, ptr %t7503
  %r7505 = call i64 @rt_err(i64 %r7504)
  store i64 %r7505, ptr %t7506
  store i64 105, ptr %t7507
  %r7508 = load i64, ptr %t7507
  %r7509 = call i64 @rt_err(i64 %r7508)
  store i64 %r7509, ptr %t7510
  store i64 108, ptr %t7511
  %r7512 = load i64, ptr %t7511
  %r7513 = call i64 @rt_err(i64 %r7512)
  store i64 %r7513, ptr %t7514
  store i64 101, ptr %t7515
  %r7516 = load i64, ptr %t7515
  %r7517 = call i64 @rt_err(i64 %r7516)
  store i64 %r7517, ptr %t7518
  store i64 100, ptr %t7519
  %r7520 = load i64, ptr %t7519
  %r7521 = call i64 @rt_err(i64 %r7520)
  store i64 %r7521, ptr %t7522
  ret i64 0
}
define i64 @rt_m_task_leak() {
entry:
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
  store i64 116, ptr %t7523
  %r7524 = load i64, ptr %t7523
  %r7525 = call i64 @rt_err(i64 %r7524)
  store i64 %r7525, ptr %t7526
  store i64 114, ptr %t7527
  %r7528 = load i64, ptr %t7527
  %r7529 = call i64 @rt_err(i64 %r7528)
  store i64 %r7529, ptr %t7530
  store i64 97, ptr %t7531
  %r7532 = load i64, ptr %t7531
  %r7533 = call i64 @rt_err(i64 %r7532)
  store i64 %r7533, ptr %t7534
  store i64 105, ptr %t7535
  %r7536 = load i64, ptr %t7535
  %r7537 = call i64 @rt_err(i64 %r7536)
  store i64 %r7537, ptr %t7538
  store i64 110, ptr %t7539
  %r7540 = load i64, ptr %t7539
  %r7541 = call i64 @rt_err(i64 %r7540)
  store i64 %r7541, ptr %t7542
  store i64 45, ptr %t7543
  %r7544 = load i64, ptr %t7543
  %r7545 = call i64 @rt_err(i64 %r7544)
  store i64 %r7545, ptr %t7546
  store i64 115, ptr %t7547
  %r7548 = load i64, ptr %t7547
  %r7549 = call i64 @rt_err(i64 %r7548)
  store i64 %r7549, ptr %t7550
  store i64 116, ptr %t7551
  %r7552 = load i64, ptr %t7551
  %r7553 = call i64 @rt_err(i64 %r7552)
  store i64 %r7553, ptr %t7554
  store i64 97, ptr %t7555
  %r7556 = load i64, ptr %t7555
  %r7557 = call i64 @rt_err(i64 %r7556)
  store i64 %r7557, ptr %t7558
  store i64 116, ptr %t7559
  %r7560 = load i64, ptr %t7559
  %r7561 = call i64 @rt_err(i64 %r7560)
  store i64 %r7561, ptr %t7562
  store i64 115, ptr %t7563
  %r7564 = load i64, ptr %t7563
  %r7565 = call i64 @rt_err(i64 %r7564)
  store i64 %r7565, ptr %t7566
  store i64 58, ptr %t7567
  %r7568 = load i64, ptr %t7567
  %r7569 = call i64 @rt_err(i64 %r7568)
  store i64 %r7569, ptr %t7570
  store i64 32, ptr %t7571
  %r7572 = load i64, ptr %t7571
  %r7573 = call i64 @rt_err(i64 %r7572)
  store i64 %r7573, ptr %t7574
  store i64 116, ptr %t7575
  %r7576 = load i64, ptr %t7575
  %r7577 = call i64 @rt_err(i64 %r7576)
  store i64 %r7577, ptr %t7578
  store i64 97, ptr %t7579
  %r7580 = load i64, ptr %t7579
  %r7581 = call i64 @rt_err(i64 %r7580)
  store i64 %r7581, ptr %t7582
  store i64 115, ptr %t7583
  %r7584 = load i64, ptr %t7583
  %r7585 = call i64 @rt_err(i64 %r7584)
  store i64 %r7585, ptr %t7586
  store i64 107, ptr %t7587
  %r7588 = load i64, ptr %t7587
  %r7589 = call i64 @rt_err(i64 %r7588)
  store i64 %r7589, ptr %t7590
  store i64 32, ptr %t7591
  %r7592 = load i64, ptr %t7591
  %r7593 = call i64 @rt_err(i64 %r7592)
  store i64 %r7593, ptr %t7594
  store i64 108, ptr %t7595
  %r7596 = load i64, ptr %t7595
  %r7597 = call i64 @rt_err(i64 %r7596)
  store i64 %r7597, ptr %t7598
  store i64 101, ptr %t7599
  %r7600 = load i64, ptr %t7599
  %r7601 = call i64 @rt_err(i64 %r7600)
  store i64 %r7601, ptr %t7602
  store i64 97, ptr %t7603
  %r7604 = load i64, ptr %t7603
  %r7605 = call i64 @rt_err(i64 %r7604)
  store i64 %r7605, ptr %t7606
  store i64 107, ptr %t7607
  %r7608 = load i64, ptr %t7607
  %r7609 = call i64 @rt_err(i64 %r7608)
  store i64 %r7609, ptr %t7610
  store i64 32, ptr %t7611
  %r7612 = load i64, ptr %t7611
  %r7613 = call i64 @rt_err(i64 %r7612)
  store i64 %r7613, ptr %t7614
  store i64 115, ptr %t7615
  %r7616 = load i64, ptr %t7615
  %r7617 = call i64 @rt_err(i64 %r7616)
  store i64 %r7617, ptr %t7618
  store i64 116, ptr %t7619
  %r7620 = load i64, ptr %t7619
  %r7621 = call i64 @rt_err(i64 %r7620)
  store i64 %r7621, ptr %t7622
  store i64 114, ptr %t7623
  %r7624 = load i64, ptr %t7623
  %r7625 = call i64 @rt_err(i64 %r7624)
  store i64 %r7625, ptr %t7626
  store i64 105, ptr %t7627
  %r7628 = load i64, ptr %t7627
  %r7629 = call i64 @rt_err(i64 %r7628)
  store i64 %r7629, ptr %t7630
  store i64 110, ptr %t7631
  %r7632 = load i64, ptr %t7631
  %r7633 = call i64 @rt_err(i64 %r7632)
  store i64 %r7633, ptr %t7634
  store i64 103, ptr %t7635
  %r7636 = load i64, ptr %t7635
  %r7637 = call i64 @rt_err(i64 %r7636)
  store i64 %r7637, ptr %t7638
  store i64 115, ptr %t7639
  %r7640 = load i64, ptr %t7639
  %r7641 = call i64 @rt_err(i64 %r7640)
  store i64 %r7641, ptr %t7642
  store i64 61, ptr %t7643
  %r7644 = load i64, ptr %t7643
  %r7645 = call i64 @rt_err(i64 %r7644)
  store i64 %r7645, ptr %t7646
  ret i64 0
}
define i64 @rt_task_fail() {
entry:
  %t7648 = alloca i64
  %r7647 = call i64 @rt_die()
  store i64 %r7647, ptr %t7648
  %r7649 = load i64, ptr %t7648
  ret i64 %r7649
}
define i64 @rt_shared(i64 %a164) {
entry:
  %t7650 = alloca i64
  %t7652 = alloca i64
  %t7654 = alloca i64
  %t7656 = alloca i64
  %t7658 = alloca i64
  %t7659 = alloca i64
  %t7663 = alloca i64
  %t7667 = alloca i64
  %t7670 = alloca i64
  store i64 %a164, ptr %t7650
  %r7651 = call i64 @tr_shared()
  store i64 %r7651, ptr %t7652
  %r7653 = load i64, ptr %t7652
  store i64 %r7653, ptr %t7654
  %r7655 = load i64, ptr %t7654
  store i64 %r7655, ptr %t7656
  %r7657 = load i64, ptr %t7650
  store i64 %r7657, ptr %t7658
  store i64 8, ptr %t7659
  %r7660 = load i64, ptr %t7658
  %r7661 = load i64, ptr %t7659
  %r7662 = call i64 @rt_wmul(i64 %r7660, i64 %r7661, i64 7)
  store i64 %r7662, ptr %t7663
  %r7664 = load i64, ptr %t7656
  %r7665 = load i64, ptr %t7663
  %r7666 = call i64 @rt_wadd(i64 %r7664, i64 %r7665, i64 7)
  store i64 %r7666, ptr %t7667
  %r7668 = load i64, ptr %t7667
  %r7669 = call i64 @rt_peek(i64 %r7668)
  store i64 %r7669, ptr %t7670
  %r7671 = load i64, ptr %t7670
  ret i64 %r7671
}
define i64 @rt_set_shared(i64 %a165,i64 %a166) {
entry:
  %t7672 = alloca i64
  %t7673 = alloca i64
  %t7675 = alloca i64
  %t7677 = alloca i64
  %t7679 = alloca i64
  %t7681 = alloca i64
  %t7682 = alloca i64
  %t7686 = alloca i64
  %t7690 = alloca i64
  %t7693 = alloca i64
  %t7696 = alloca i64
  store i64 %a165, ptr %t7672
  store i64 %a166, ptr %t7673
  %r7674 = call i64 @tr_shared()
  store i64 %r7674, ptr %t7675
  %r7676 = load i64, ptr %t7675
  store i64 %r7676, ptr %t7677
  %r7678 = load i64, ptr %t7677
  store i64 %r7678, ptr %t7679
  %r7680 = load i64, ptr %t7672
  store i64 %r7680, ptr %t7681
  store i64 8, ptr %t7682
  %r7683 = load i64, ptr %t7681
  %r7684 = load i64, ptr %t7682
  %r7685 = call i64 @rt_wmul(i64 %r7683, i64 %r7684, i64 7)
  store i64 %r7685, ptr %t7686
  %r7687 = load i64, ptr %t7679
  %r7688 = load i64, ptr %t7686
  %r7689 = call i64 @rt_wadd(i64 %r7687, i64 %r7688, i64 7)
  store i64 %r7689, ptr %t7690
  %r7691 = load i64, ptr %t7690
  %r7692 = load i64, ptr %t7673
  store i64 %r7692, ptr %t7693
  %r7694 = load i64, ptr %t7693
  %r7695 = call i64 @rt_poke(i64 %r7691,i64 %r7694)
  store i64 %r7695, ptr %t7696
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
  %t7697 = alloca i64
  %t7700 = alloca i64
  %t7701 = alloca i64
  %t7706 = alloca i64
  %t7713 = alloca i64
  %t7715 = alloca i64
  %t7718 = alloca i64
  %t7709 = alloca i64
  store i64 2, ptr %t7697
  %r7698 = load i64, ptr %t7697
  %r7699 = call i64 @rt_shared(i64 %r7698)
  store i64 %r7699, ptr %t7700
  store i64 0, ptr %t7701
  %r7702 = load i64, ptr %t7700
  %r7703 = load i64, ptr %t7701
  %r7704 = icmp eq i64 %r7702, %r7703
  %r7705 = zext i1 %r7704 to i64
  store i64 %r7705, ptr %t7706
  %r7707 = load i64, ptr %t7706
  %r7708 = icmp ne i64 %r7707, 0
  store i64 zeroinitializer, ptr %t7709
  br i1 %r7708, label %L7710, label %L7712
L7710:
  call void @tr_sync_init()
  store i64 2, ptr %t7713
  %r7714 = load i64, ptr %t7713
  store i64 1, ptr %t7715
  %r7716 = load i64, ptr %t7715
  %r7717 = call i64 @rt_set_shared(i64 %r7714,i64 %r7716)
  store i64 %r7717, ptr %t7718
  store i64 0, ptr %t7709
  br label %L7712
L7712:
  %r7719 = load i64, ptr %t7709
  ret i64 %r7719
}
define i64 @rt_task_spawn(i64 %a167,i64 %a168,i64 %a169) {
entry:
  %t7720 = alloca i64
  %t7721 = alloca i64
  %t7722 = alloca i64
  %t7724 = alloca i64
  %t7725 = alloca i64
  %t7730 = alloca i64
  %t7732 = alloca i64
  %t7738 = alloca i64
  %t7739 = alloca i64
  %t7744 = alloca i64
  %t7747 = alloca i64
  %t7753 = alloca i64
  %t7754 = alloca i64
  %t7759 = alloca i64
  %t7761 = alloca i64
  %t7767 = alloca i64
  %t7768 = alloca i64
  %t7773 = alloca i64
  %t7783 = alloca i64
  %t7785 = alloca i64
  %t7787 = alloca i64
  %t7778 = alloca i64
  %t7791 = alloca i64
  %t7792 = alloca i64
  %t7796 = alloca i64
  %t7798 = alloca i64
  %t7800 = alloca i64
  %t7801 = alloca i64
  %t7806 = alloca i64
  %t7814 = alloca i64
  %t7816 = alloca i64
  %t7818 = alloca i64
  %t7809 = alloca i64
  %t7822 = alloca i64
  %t7824 = alloca i64
  %t7827 = alloca i64
  %t7829 = alloca i64
  %t7830 = alloca i64
  %t7834 = alloca i64
  %t7836 = alloca i64
  %t7839 = alloca i64
  %t7841 = alloca i64
  %t7842 = alloca i64
  %t7846 = alloca i64
  %t7848 = alloca i64
  %t7851 = alloca i64
  %t7853 = alloca i64
  %t7854 = alloca i64
  %t7858 = alloca i64
  %t7860 = alloca i64
  %t7863 = alloca i64
  %t7865 = alloca i64
  %t7866 = alloca i64
  %t7870 = alloca i64
  %t7873 = alloca i64
  %t7876 = alloca i64
  %t7878 = alloca i64
  %t7879 = alloca i64
  %t7884 = alloca i64
  %t7892 = alloca i64
  %t7893 = alloca i64
  %t7897 = alloca i64
  %t7901 = alloca i64
  %t7903 = alloca i64
  %t7905 = alloca i64
  %t7906 = alloca i64
  %t7911 = alloca i64
  %t7919 = alloca i64
  %t7921 = alloca i64
  %t7923 = alloca i64
  %t7914 = alloca i64
  %t7927 = alloca i64
  %t7930 = alloca i64
  %t7933 = alloca i64
  %t7934 = alloca i64
  %t7938 = alloca i64
  %t7944 = alloca i64
  %t7946 = alloca i64
  %t7947 = alloca i64
  %t7951 = alloca i64
  %t7954 = alloca i64
  %t7957 = alloca i64
  %t7887 = alloca i64
  %t7959 = alloca i64
  %t7962 = alloca i64
  %t7967 = alloca i64
  %t7969 = alloca i64
  %t7971 = alloca i64
  %t7972 = alloca i64
  %t7977 = alloca i64
  %t7985 = alloca i64
  %t7987 = alloca i64
  %t7989 = alloca i64
  %t7980 = alloca i64
  %t7993 = alloca i64
  %t7996 = alloca i64
  %t7999 = alloca i64
  %t8001 = alloca i64
  store i64 %a167, ptr %t7720
  store i64 %a168, ptr %t7721
  store i64 %a169, ptr %t7722
  %r7723 = load i64, ptr %t7722
  store i64 %r7723, ptr %t7724
  store i64 0, ptr %t7725
  %r7726 = load i64, ptr %t7724
  %r7727 = load i64, ptr %t7725
  %r7728 = icmp slt i64 %r7726, %r7727
  %r7729 = zext i1 %r7728 to i64
  store i64 %r7729, ptr %t7730
  %r7731 = load i64, ptr %t7730
  store i64 %r7731, ptr %t7732
  %r7733 = load i64, ptr %t7732
  %r7734 = icmp ne i64 %r7733, 0
  br i1 %r7734, label %L7736, label %L7735
L7735:
  %r7737 = load i64, ptr %t7722
  store i64 %r7737, ptr %t7738
  store i64 64, ptr %t7739
  %r7740 = load i64, ptr %t7738
  %r7741 = load i64, ptr %t7739
  %r7742 = icmp sgt i64 %r7740, %r7741
  %r7743 = zext i1 %r7742 to i64
  store i64 %r7743, ptr %t7744
  %r7745 = load i64, ptr %t7744
  store i64 %r7745, ptr %t7732
  br label %L7736
L7736:
  %r7746 = load i64, ptr %t7732
  store i64 %r7746, ptr %t7747
  %r7748 = load i64, ptr %t7747
  %r7749 = icmp ne i64 %r7748, 0
  br i1 %r7749, label %L7751, label %L7750
L7750:
  %r7752 = load i64, ptr %t7722
  store i64 %r7752, ptr %t7753
  store i64 0, ptr %t7754
  %r7755 = load i64, ptr %t7753
  %r7756 = load i64, ptr %t7754
  %r7757 = icmp sgt i64 %r7755, %r7756
  %r7758 = zext i1 %r7757 to i64
  store i64 %r7758, ptr %t7759
  %r7760 = load i64, ptr %t7759
  store i64 %r7760, ptr %t7761
  %r7762 = load i64, ptr %t7761
  %r7763 = icmp ne i64 %r7762, 0
  br i1 %r7763, label %L7764, label %L7765
L7764:
  %r7766 = load i64, ptr %t7721
  store i64 %r7766, ptr %t7767
  store i64 0, ptr %t7768
  %r7769 = load i64, ptr %t7767
  %r7770 = load i64, ptr %t7768
  %r7771 = icmp eq i64 %r7769, %r7770
  %r7772 = zext i1 %r7771 to i64
  store i64 %r7772, ptr %t7773
  %r7774 = load i64, ptr %t7773
  store i64 %r7774, ptr %t7761
  br label %L7765
L7765:
  %r7775 = load i64, ptr %t7761
  store i64 %r7775, ptr %t7747
  br label %L7751
L7751:
  %r7776 = load i64, ptr %t7747
  %r7777 = icmp ne i64 %r7776, 0
  store i64 zeroinitializer, ptr %t7778
  br i1 %r7777, label %L7779, label %L7781
L7779:
  %r7782 = call i64 @rt_m_prefix()
  store i64 %r7782, ptr %t7783
  %r7784 = call i64 @rt_m_task_args()
  store i64 %r7784, ptr %t7785
  %r7786 = call i64 @rt_task_fail()
  store i64 %r7786, ptr %t7787
  %r7788 = load i64, ptr %t7787
  ret i64 %r7788
L7789:
  store i64 0, ptr %t7778
  br label %L7781
L7781:
  %r7790 = call i64 @rt_task_ready()
  store i64 %r7790, ptr %t7791
  store i64 40, ptr %t7792
  %r7793 = load i64, ptr %t7792
  %r7794 = load i64, ptr %t7792
  %r7795 = call i64 @malloc(i64 %r7794)
  store i64 %r7795, ptr %t7796
  %r7797 = load i64, ptr %t7796
  store i64 %r7797, ptr %t7798
  %r7799 = load i64, ptr %t7798
  store i64 %r7799, ptr %t7800
  store i64 0, ptr %t7801
  %r7802 = load i64, ptr %t7800
  %r7803 = load i64, ptr %t7801
  %r7804 = icmp eq i64 %r7802, %r7803
  %r7805 = zext i1 %r7804 to i64
  store i64 %r7805, ptr %t7806
  %r7807 = load i64, ptr %t7806
  %r7808 = icmp ne i64 %r7807, 0
  store i64 zeroinitializer, ptr %t7809
  br i1 %r7808, label %L7810, label %L7812
L7810:
  %r7813 = call i64 @rt_m_prefix()
  store i64 %r7813, ptr %t7814
  %r7815 = call i64 @rt_m_task_alloc()
  store i64 %r7815, ptr %t7816
  %r7817 = call i64 @rt_task_fail()
  store i64 %r7817, ptr %t7818
  %r7819 = load i64, ptr %t7818
  ret i64 %r7819
L7820:
  store i64 0, ptr %t7809
  br label %L7812
L7812:
  %r7821 = load i64, ptr %t7798
  store i64 %r7821, ptr %t7822
  %r7823 = load i64, ptr %t7822
  store i64 0, ptr %t7824
  %r7825 = load i64, ptr %t7824
  %r7826 = call i64 @rt_poke(i64 %r7823,i64 %r7825)
  store i64 %r7826, ptr %t7827
  %r7828 = load i64, ptr %t7798
  store i64 %r7828, ptr %t7829
  store i64 8, ptr %t7830
  %r7831 = load i64, ptr %t7829
  %r7832 = load i64, ptr %t7830
  %r7833 = call i64 @rt_wadd(i64 %r7831, i64 %r7832, i64 7)
  store i64 %r7833, ptr %t7834
  %r7835 = load i64, ptr %t7834
  store i64 0, ptr %t7836
  %r7837 = load i64, ptr %t7836
  %r7838 = call i64 @rt_poke(i64 %r7835,i64 %r7837)
  store i64 %r7838, ptr %t7839
  %r7840 = load i64, ptr %t7798
  store i64 %r7840, ptr %t7841
  store i64 16, ptr %t7842
  %r7843 = load i64, ptr %t7841
  %r7844 = load i64, ptr %t7842
  %r7845 = call i64 @rt_wadd(i64 %r7843, i64 %r7844, i64 7)
  store i64 %r7845, ptr %t7846
  %r7847 = load i64, ptr %t7846
  store i64 0, ptr %t7848
  %r7849 = load i64, ptr %t7848
  %r7850 = call i64 @rt_poke(i64 %r7847,i64 %r7849)
  store i64 %r7850, ptr %t7851
  %r7852 = load i64, ptr %t7798
  store i64 %r7852, ptr %t7853
  store i64 24, ptr %t7854
  %r7855 = load i64, ptr %t7853
  %r7856 = load i64, ptr %t7854
  %r7857 = call i64 @rt_wadd(i64 %r7855, i64 %r7856, i64 7)
  store i64 %r7857, ptr %t7858
  %r7859 = load i64, ptr %t7858
  store i64 0, ptr %t7860
  %r7861 = load i64, ptr %t7860
  %r7862 = call i64 @rt_poke(i64 %r7859,i64 %r7861)
  store i64 %r7862, ptr %t7863
  %r7864 = load i64, ptr %t7798
  store i64 %r7864, ptr %t7865
  store i64 32, ptr %t7866
  %r7867 = load i64, ptr %t7865
  %r7868 = load i64, ptr %t7866
  %r7869 = call i64 @rt_wadd(i64 %r7867, i64 %r7868, i64 7)
  store i64 %r7869, ptr %t7870
  %r7871 = load i64, ptr %t7870
  %r7872 = load i64, ptr %t7722
  store i64 %r7872, ptr %t7873
  %r7874 = load i64, ptr %t7873
  %r7875 = call i64 @rt_poke(i64 %r7871,i64 %r7874)
  store i64 %r7875, ptr %t7876
  %r7877 = load i64, ptr %t7722
  store i64 %r7877, ptr %t7878
  store i64 0, ptr %t7879
  %r7880 = load i64, ptr %t7878
  %r7881 = load i64, ptr %t7879
  %r7882 = icmp sgt i64 %r7880, %r7881
  %r7883 = zext i1 %r7882 to i64
  store i64 %r7883, ptr %t7884
  %r7885 = load i64, ptr %t7884
  %r7886 = icmp ne i64 %r7885, 0
  store i64 zeroinitializer, ptr %t7887
  br i1 %r7886, label %L7888, label %L7890
L7888:
  %r7891 = load i64, ptr %t7722
  store i64 %r7891, ptr %t7892
  store i64 8, ptr %t7893
  %r7894 = load i64, ptr %t7892
  %r7895 = load i64, ptr %t7893
  %r7896 = call i64 @rt_wmul(i64 %r7894, i64 %r7895, i64 7)
  store i64 %r7896, ptr %t7897
  %r7898 = load i64, ptr %t7897
  %r7899 = load i64, ptr %t7897
  %r7900 = call i64 @malloc(i64 %r7899)
  store i64 %r7900, ptr %t7901
  %r7902 = load i64, ptr %t7901
  store i64 %r7902, ptr %t7903
  %r7904 = load i64, ptr %t7903
  store i64 %r7904, ptr %t7905
  store i64 0, ptr %t7906
  %r7907 = load i64, ptr %t7905
  %r7908 = load i64, ptr %t7906
  %r7909 = icmp eq i64 %r7907, %r7908
  %r7910 = zext i1 %r7909 to i64
  store i64 %r7910, ptr %t7911
  %r7912 = load i64, ptr %t7911
  %r7913 = icmp ne i64 %r7912, 0
  store i64 zeroinitializer, ptr %t7914
  br i1 %r7913, label %L7915, label %L7917
L7915:
  %r7918 = call i64 @rt_m_prefix()
  store i64 %r7918, ptr %t7919
  %r7920 = call i64 @rt_m_task_input()
  store i64 %r7920, ptr %t7921
  %r7922 = call i64 @rt_task_fail()
  store i64 %r7922, ptr %t7923
  %r7924 = load i64, ptr %t7923
  ret i64 %r7924
L7925:
  store i64 0, ptr %t7914
  br label %L7917
L7917:
  %r7926 = load i64, ptr %t7903
  store i64 %r7926, ptr %t7927
  %r7928 = load i64, ptr %t7927
  %r7929 = load i64, ptr %t7721
  store i64 %r7929, ptr %t7930
  %r7931 = load i64, ptr %t7930
  %r7932 = load i64, ptr %t7722
  store i64 %r7932, ptr %t7933
  store i64 8, ptr %t7934
  %r7935 = load i64, ptr %t7933
  %r7936 = load i64, ptr %t7934
  %r7937 = call i64 @rt_wmul(i64 %r7935, i64 %r7936, i64 7)
  store i64 %r7937, ptr %t7938
  %r7939 = load i64, ptr %t7938
  %r7940 = load i64, ptr %t7927
  %r7941 = load i64, ptr %t7930
  %r7942 = load i64, ptr %t7938
  %r7943 = call i64 @memcpy(i64 %r7940, i64 %r7941, i64 %r7942)
  store i64 %r7943, ptr %t7944
  %r7945 = load i64, ptr %t7798
  store i64 %r7945, ptr %t7946
  store i64 8, ptr %t7947
  %r7948 = load i64, ptr %t7946
  %r7949 = load i64, ptr %t7947
  %r7950 = call i64 @rt_wadd(i64 %r7948, i64 %r7949, i64 7)
  store i64 %r7950, ptr %t7951
  %r7952 = load i64, ptr %t7951
  %r7953 = load i64, ptr %t7903
  store i64 %r7953, ptr %t7954
  %r7955 = load i64, ptr %t7954
  %r7956 = call i64 @rt_poke(i64 %r7952,i64 %r7955)
  store i64 %r7956, ptr %t7957
  store i64 0, ptr %t7887
  br label %L7890
L7890:
  %r7958 = load i64, ptr %t7720
  store i64 %r7958, ptr %t7959
  %r7960 = load i64, ptr %t7959
  %r7961 = load i64, ptr %t7798
  store i64 %r7961, ptr %t7962
  %r7963 = load i64, ptr %t7962
  %r7964 = load i64, ptr %t7959
  %r7965 = load i64, ptr %t7962
  %r7966 = call i64 @tr_thread_start(i64 %r7964, i64 %r7965)
  store i64 %r7966, ptr %t7967
  %r7968 = load i64, ptr %t7967
  store i64 %r7968, ptr %t7969
  %r7970 = load i64, ptr %t7969
  store i64 %r7970, ptr %t7971
  store i64 0, ptr %t7972
  %r7973 = load i64, ptr %t7971
  %r7974 = load i64, ptr %t7972
  %r7975 = icmp eq i64 %r7973, %r7974
  %r7976 = zext i1 %r7975 to i64
  store i64 %r7976, ptr %t7977
  %r7978 = load i64, ptr %t7977
  %r7979 = icmp ne i64 %r7978, 0
  store i64 zeroinitializer, ptr %t7980
  br i1 %r7979, label %L7981, label %L7983
L7981:
  %r7984 = call i64 @rt_m_prefix()
  store i64 %r7984, ptr %t7985
  %r7986 = call i64 @rt_m_task_start()
  store i64 %r7986, ptr %t7987
  %r7988 = call i64 @rt_task_fail()
  store i64 %r7988, ptr %t7989
  %r7990 = load i64, ptr %t7989
  ret i64 %r7990
L7991:
  store i64 0, ptr %t7980
  br label %L7983
L7983:
  %r7992 = load i64, ptr %t7798
  store i64 %r7992, ptr %t7993
  %r7994 = load i64, ptr %t7993
  %r7995 = load i64, ptr %t7969
  store i64 %r7995, ptr %t7996
  %r7997 = load i64, ptr %t7996
  %r7998 = call i64 @rt_poke(i64 %r7994,i64 %r7997)
  store i64 %r7998, ptr %t7999
  %r8000 = load i64, ptr %t7798
  store i64 %r8000, ptr %t8001
  %r8002 = load i64, ptr %t8001
  ret i64 %r8002
}
define i64 @rt_task_join(i64 %a170) {
entry:
  %t8003 = alloca i64
  %t8005 = alloca i64
  %t8008 = alloca i64
  %t8012 = alloca i64
  %t8014 = alloca i64
  %t8016 = alloca i64
  %t8017 = alloca i64
  %t8022 = alloca i64
  %t8030 = alloca i64
  %t8032 = alloca i64
  %t8034 = alloca i64
  %t8025 = alloca i64
  %t8038 = alloca i64
  %t8039 = alloca i64
  %t8043 = alloca i64
  %t8046 = alloca i64
  %t8048 = alloca i64
  %t8050 = alloca i64
  %t8051 = alloca i64
  %t8055 = alloca i64
  %t8058 = alloca i64
  %t8059 = alloca i64
  %t8064 = alloca i64
  %t8072 = alloca i64
  %t8073 = alloca i64
  %t8077 = alloca i64
  %t8080 = alloca i64
  %t8067 = alloca i64
  %t8084 = alloca i64
  %t8088 = alloca i64
  store i64 %a170, ptr %t8003
  %r8004 = load i64, ptr %t8003
  store i64 %r8004, ptr %t8005
  %r8006 = load i64, ptr %t8005
  %r8007 = call i64 @rt_peek(i64 %r8006)
  store i64 %r8007, ptr %t8008
  %r8009 = load i64, ptr %t8008
  %r8010 = load i64, ptr %t8008
  %r8011 = call i64 @tr_thread_join(i64 %r8010)
  store i64 %r8011, ptr %t8012
  %r8013 = load i64, ptr %t8012
  store i64 %r8013, ptr %t8014
  %r8015 = load i64, ptr %t8014
  store i64 %r8015, ptr %t8016
  store i64 0, ptr %t8017
  %r8018 = load i64, ptr %t8016
  %r8019 = load i64, ptr %t8017
  %r8020 = icmp eq i64 %r8018, %r8019
  %r8021 = zext i1 %r8020 to i64
  store i64 %r8021, ptr %t8022
  %r8023 = load i64, ptr %t8022
  %r8024 = icmp ne i64 %r8023, 0
  store i64 zeroinitializer, ptr %t8025
  br i1 %r8024, label %L8026, label %L8028
L8026:
  %r8029 = call i64 @rt_m_prefix()
  store i64 %r8029, ptr %t8030
  %r8031 = call i64 @rt_m_task_join()
  store i64 %r8031, ptr %t8032
  %r8033 = call i64 @rt_task_fail()
  store i64 %r8033, ptr %t8034
  %r8035 = load i64, ptr %t8034
  ret i64 %r8035
L8036:
  store i64 0, ptr %t8025
  br label %L8028
L8028:
  %r8037 = load i64, ptr %t8003
  store i64 %r8037, ptr %t8038
  store i64 16, ptr %t8039
  %r8040 = load i64, ptr %t8038
  %r8041 = load i64, ptr %t8039
  %r8042 = call i64 @rt_wadd(i64 %r8040, i64 %r8041, i64 7)
  store i64 %r8042, ptr %t8043
  %r8044 = load i64, ptr %t8043
  %r8045 = call i64 @rt_peek(i64 %r8044)
  store i64 %r8045, ptr %t8046
  %r8047 = load i64, ptr %t8046
  store i64 %r8047, ptr %t8048
  %r8049 = load i64, ptr %t8003
  store i64 %r8049, ptr %t8050
  store i64 8, ptr %t8051
  %r8052 = load i64, ptr %t8050
  %r8053 = load i64, ptr %t8051
  %r8054 = call i64 @rt_wadd(i64 %r8052, i64 %r8053, i64 7)
  store i64 %r8054, ptr %t8055
  %r8056 = load i64, ptr %t8055
  %r8057 = call i64 @rt_peek(i64 %r8056)
  store i64 %r8057, ptr %t8058
  store i64 0, ptr %t8059
  %r8060 = load i64, ptr %t8058
  %r8061 = load i64, ptr %t8059
  %r8062 = icmp ne i64 %r8060, %r8061
  %r8063 = zext i1 %r8062 to i64
  store i64 %r8063, ptr %t8064
  %r8065 = load i64, ptr %t8064
  %r8066 = icmp ne i64 %r8065, 0
  store i64 zeroinitializer, ptr %t8067
  br i1 %r8066, label %L8068, label %L8070
L8068:
  %r8071 = load i64, ptr %t8003
  store i64 %r8071, ptr %t8072
  store i64 8, ptr %t8073
  %r8074 = load i64, ptr %t8072
  %r8075 = load i64, ptr %t8073
  %r8076 = call i64 @rt_wadd(i64 %r8074, i64 %r8075, i64 7)
  store i64 %r8076, ptr %t8077
  %r8078 = load i64, ptr %t8077
  %r8079 = call i64 @rt_peek(i64 %r8078)
  store i64 %r8079, ptr %t8080
  %r8081 = load i64, ptr %t8080
  %r8082 = load i64, ptr %t8080
  call void @free(i64 %r8082)
  store i64 0, ptr %t8067
  br label %L8070
L8070:
  %r8083 = load i64, ptr %t8003
  store i64 %r8083, ptr %t8084
  %r8085 = load i64, ptr %t8084
  %r8086 = load i64, ptr %t8084
  call void @free(i64 %r8086)
  %r8087 = load i64, ptr %t8048
  store i64 %r8087, ptr %t8088
  %r8089 = load i64, ptr %t8088
  ret i64 %r8089
}
define i64 @rt_task_cancel(i64 %a171) {
entry:
  %t8090 = alloca i64
  %t8092 = alloca i64
  %t8094 = alloca i64
  %t8095 = alloca i64
  %t8099 = alloca i64
  %t8101 = alloca i64
  %t8104 = alloca i64
  %t8106 = alloca i64
  %t8108 = alloca i64
  %t8111 = alloca i64
  %t8112 = alloca i64
  store i64 %a171, ptr %t8090
  %r8091 = call i64 @rt_lock()
  store i64 %r8091, ptr %t8092
  %r8093 = load i64, ptr %t8090
  store i64 %r8093, ptr %t8094
  store i64 24, ptr %t8095
  %r8096 = load i64, ptr %t8094
  %r8097 = load i64, ptr %t8095
  %r8098 = call i64 @rt_wadd(i64 %r8096, i64 %r8097, i64 7)
  store i64 %r8098, ptr %t8099
  %r8100 = load i64, ptr %t8099
  store i64 1, ptr %t8101
  %r8102 = load i64, ptr %t8101
  %r8103 = call i64 @rt_poke(i64 %r8100,i64 %r8102)
  store i64 %r8103, ptr %t8104
  %r8105 = call i64 @rt_unlock()
  store i64 %r8105, ptr %t8106
  %r8107 = load i64, ptr %t8090
  store i64 %r8107, ptr %t8108
  %r8109 = load i64, ptr %t8108
  %r8110 = call i64 @rt_task_join(i64 %r8109)
  store i64 %r8110, ptr %t8111
  store i64 0, ptr %t8112
  %r8113 = load i64, ptr %t8112
  ret i64 %r8113
}
define i64 @rt_task_cancelled() {
entry:
  %t8114 = alloca i64
  %t8117 = alloca i64
  %t8119 = alloca i64
  %t8121 = alloca i64
  %t8122 = alloca i64
  %t8127 = alloca i64
  %t8134 = alloca i64
  %t8130 = alloca i64
  %t8138 = alloca i64
  %t8140 = alloca i64
  %t8141 = alloca i64
  %t8145 = alloca i64
  %t8148 = alloca i64
  %t8150 = alloca i64
  %t8152 = alloca i64
  %t8154 = alloca i64
  %t8155 = alloca i64
  %t8160 = alloca i64
  %t8167 = alloca i64
  %t8163 = alloca i64
  %t8170 = alloca i64
  store i64 14, ptr %t8114
  %r8115 = load i64, ptr %t8114
  %r8116 = call i64 @rt_st(i64 %r8115)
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
  store i64 0, ptr %t8134
  %r8135 = load i64, ptr %t8134
  ret i64 %r8135
L8136:
  store i64 0, ptr %t8130
  br label %L8133
L8133:
  %r8137 = call i64 @rt_lock()
  store i64 %r8137, ptr %t8138
  %r8139 = load i64, ptr %t8119
  store i64 %r8139, ptr %t8140
  store i64 24, ptr %t8141
  %r8142 = load i64, ptr %t8140
  %r8143 = load i64, ptr %t8141
  %r8144 = call i64 @rt_wadd(i64 %r8142, i64 %r8143, i64 7)
  store i64 %r8144, ptr %t8145
  %r8146 = load i64, ptr %t8145
  %r8147 = call i64 @rt_peek(i64 %r8146)
  store i64 %r8147, ptr %t8148
  %r8149 = load i64, ptr %t8148
  store i64 %r8149, ptr %t8150
  %r8151 = call i64 @rt_unlock()
  store i64 %r8151, ptr %t8152
  %r8153 = load i64, ptr %t8150
  store i64 %r8153, ptr %t8154
  store i64 0, ptr %t8155
  %r8156 = load i64, ptr %t8154
  %r8157 = load i64, ptr %t8155
  %r8158 = icmp ne i64 %r8156, %r8157
  %r8159 = zext i1 %r8158 to i64
  store i64 %r8159, ptr %t8160
  %r8161 = load i64, ptr %t8160
  %r8162 = icmp ne i64 %r8161, 0
  store i64 zeroinitializer, ptr %t8163
  br i1 %r8162, label %L8164, label %L8166
L8164:
  store i64 1, ptr %t8167
  %r8168 = load i64, ptr %t8167
  ret i64 %r8168
L8169:
  store i64 0, ptr %t8163
  br label %L8166
L8166:
  store i64 0, ptr %t8170
  %r8171 = load i64, ptr %t8170
  ret i64 %r8171
}
define i64 @rt_task_enter(i64 %a172) {
entry:
  %t8172 = alloca i64
  %t8173 = alloca i64
  %t8176 = alloca i64
  %t8179 = alloca i64
  %t8180 = alloca i64
  store i64 %a172, ptr %t8172
  store i64 14, ptr %t8173
  %r8174 = load i64, ptr %t8173
  %r8175 = load i64, ptr %t8172
  store i64 %r8175, ptr %t8176
  %r8177 = load i64, ptr %t8176
  %r8178 = call i64 @rt_set_st(i64 %r8174,i64 %r8177)
  store i64 %r8178, ptr %t8179
  store i64 0, ptr %t8180
  %r8181 = load i64, ptr %t8180
  ret i64 %r8181
}
define i64 @rt_task_cells(i64 %a173) {
entry:
  %t8182 = alloca i64
  %t8184 = alloca i64
  %t8185 = alloca i64
  %t8189 = alloca i64
  %t8192 = alloca i64
  store i64 %a173, ptr %t8182
  %r8183 = load i64, ptr %t8182
  store i64 %r8183, ptr %t8184
  store i64 8, ptr %t8185
  %r8186 = load i64, ptr %t8184
  %r8187 = load i64, ptr %t8185
  %r8188 = call i64 @rt_wadd(i64 %r8186, i64 %r8187, i64 7)
  store i64 %r8188, ptr %t8189
  %r8190 = load i64, ptr %t8189
  %r8191 = call i64 @rt_peek(i64 %r8190)
  store i64 %r8191, ptr %t8192
  %r8193 = load i64, ptr %t8192
  ret i64 %r8193
}
define i64 @rt_task_leave(i64 %a174,i64 %a175) {
entry:
  %t8194 = alloca i64
  %t8195 = alloca i64
  %t8197 = alloca i64
  %t8198 = alloca i64
  %t8202 = alloca i64
  %t8205 = alloca i64
  %t8208 = alloca i64
  %t8209 = alloca i64
  %t8212 = alloca i64
  %t8213 = alloca i64
  %t8218 = alloca i64
  %t8220 = alloca i64
  %t8225 = alloca i64
  %t8228 = alloca i64
  %t8229 = alloca i64
  %t8234 = alloca i64
  %t8236 = alloca i64
  %t8241 = alloca i64
  %t8244 = alloca i64
  %t8245 = alloca i64
  %t8250 = alloca i64
  %t8253 = alloca i64
  %t8258 = alloca i64
  %t8261 = alloca i64
  %t8262 = alloca i64
  %t8267 = alloca i64
  %t8277 = alloca i64
  %t8278 = alloca i64
  %t8281 = alloca i64
  %t8284 = alloca i64
  %t8286 = alloca i64
  %t8287 = alloca i64
  %t8290 = alloca i64
  %t8293 = alloca i64
  %t8295 = alloca i64
  %t8296 = alloca i64
  %t8299 = alloca i64
  %t8302 = alloca i64
  %t8303 = alloca i64
  %t8306 = alloca i64
  %t8272 = alloca i64
  %t8307 = alloca i64
  %t8310 = alloca i64
  %t8311 = alloca i64
  %t8316 = alloca i64
  %t8323 = alloca i64
  %t8326 = alloca i64
  %t8319 = alloca i64
  %t8329 = alloca i64
  %t8332 = alloca i64
  %t8333 = alloca i64
  %t8338 = alloca i64
  %t8345 = alloca i64
  %t8348 = alloca i64
  %t8341 = alloca i64
  %t8351 = alloca i64
  %t8353 = alloca i64
  %t8356 = alloca i64
  %t8357 = alloca i64
  %t8359 = alloca i64
  %t8362 = alloca i64
  %t8363 = alloca i64
  store i64 %a174, ptr %t8194
  store i64 %a175, ptr %t8195
  %r8196 = load i64, ptr %t8194
  store i64 %r8196, ptr %t8197
  store i64 16, ptr %t8198
  %r8199 = load i64, ptr %t8197
  %r8200 = load i64, ptr %t8198
  %r8201 = call i64 @rt_wadd(i64 %r8199, i64 %r8200, i64 7)
  store i64 %r8201, ptr %t8202
  %r8203 = load i64, ptr %t8202
  %r8204 = load i64, ptr %t8195
  store i64 %r8204, ptr %t8205
  %r8206 = load i64, ptr %t8205
  %r8207 = call i64 @rt_poke(i64 %r8203,i64 %r8206)
  store i64 %r8207, ptr %t8208
  store i64 3, ptr %t8209
  %r8210 = load i64, ptr %t8209
  %r8211 = call i64 @rt_shared(i64 %r8210)
  store i64 %r8211, ptr %t8212
  store i64 0, ptr %t8213
  %r8214 = load i64, ptr %t8212
  %r8215 = load i64, ptr %t8213
  %r8216 = icmp ne i64 %r8214, %r8215
  %r8217 = zext i1 %r8216 to i64
  store i64 %r8217, ptr %t8218
  %r8219 = load i64, ptr %t8218
  store i64 %r8219, ptr %t8220
  %r8221 = load i64, ptr %t8220
  %r8222 = icmp ne i64 %r8221, 0
  br i1 %r8222, label %L8223, label %L8224
L8223:
  store i64 4, ptr %t8225
  %r8226 = load i64, ptr %t8225
  %r8227 = call i64 @rt_st(i64 %r8226)
  store i64 %r8227, ptr %t8228
  store i64 0, ptr %t8229
  %r8230 = load i64, ptr %t8228
  %r8231 = load i64, ptr %t8229
  %r8232 = icmp ne i64 %r8230, %r8231
  %r8233 = zext i1 %r8232 to i64
  store i64 %r8233, ptr %t8234
  %r8235 = load i64, ptr %t8234
  store i64 %r8235, ptr %t8236
  %r8237 = load i64, ptr %t8236
  %r8238 = icmp ne i64 %r8237, 0
  br i1 %r8238, label %L8240, label %L8239
L8239:
  store i64 9, ptr %t8241
  %r8242 = load i64, ptr %t8241
  %r8243 = call i64 @rt_st(i64 %r8242)
  store i64 %r8243, ptr %t8244
  store i64 0, ptr %t8245
  %r8246 = load i64, ptr %t8244
  %r8247 = load i64, ptr %t8245
  %r8248 = icmp ne i64 %r8246, %r8247
  %r8249 = zext i1 %r8248 to i64
  store i64 %r8249, ptr %t8250
  %r8251 = load i64, ptr %t8250
  store i64 %r8251, ptr %t8236
  br label %L8240
L8240:
  %r8252 = load i64, ptr %t8236
  store i64 %r8252, ptr %t8253
  %r8254 = load i64, ptr %t8253
  %r8255 = icmp ne i64 %r8254, 0
  br i1 %r8255, label %L8257, label %L8256
L8256:
  store i64 10, ptr %t8258
  %r8259 = load i64, ptr %t8258
  %r8260 = call i64 @rt_st(i64 %r8259)
  store i64 %r8260, ptr %t8261
  store i64 0, ptr %t8262
  %r8263 = load i64, ptr %t8261
  %r8264 = load i64, ptr %t8262
  %r8265 = icmp ne i64 %r8263, %r8264
  %r8266 = zext i1 %r8265 to i64
  store i64 %r8266, ptr %t8267
  %r8268 = load i64, ptr %t8267
  store i64 %r8268, ptr %t8253
  br label %L8257
L8257:
  %r8269 = load i64, ptr %t8253
  store i64 %r8269, ptr %t8220
  br label %L8224
L8224:
  %r8270 = load i64, ptr %t8220
  %r8271 = icmp ne i64 %r8270, 0
  store i64 zeroinitializer, ptr %t8272
  br i1 %r8271, label %L8273, label %L8275
L8273:
  %r8276 = call i64 @rt_m_task_leak()
  store i64 %r8276, ptr %t8277
  store i64 4, ptr %t8278
  %r8279 = load i64, ptr %t8278
  %r8280 = call i64 @rt_st(i64 %r8279)
  store i64 %r8280, ptr %t8281
  %r8282 = load i64, ptr %t8281
  %r8283 = call i64 @rt_err_int(i64 %r8282)
  store i64 %r8283, ptr %t8284
  %r8285 = call i64 @rt_m_stats_b()
  store i64 %r8285, ptr %t8286
  store i64 9, ptr %t8287
  %r8288 = load i64, ptr %t8287
  %r8289 = call i64 @rt_st(i64 %r8288)
  store i64 %r8289, ptr %t8290
  %r8291 = load i64, ptr %t8290
  %r8292 = call i64 @rt_err_int(i64 %r8291)
  store i64 %r8292, ptr %t8293
  %r8294 = call i64 @rt_m_stats_c()
  store i64 %r8294, ptr %t8295
  store i64 10, ptr %t8296
  %r8297 = load i64, ptr %t8296
  %r8298 = call i64 @rt_st(i64 %r8297)
  store i64 %r8298, ptr %t8299
  %r8300 = load i64, ptr %t8299
  %r8301 = call i64 @rt_err_int(i64 %r8300)
  store i64 %r8301, ptr %t8302
  store i64 10, ptr %t8303
  %r8304 = load i64, ptr %t8303
  %r8305 = call i64 @rt_err(i64 %r8304)
  store i64 %r8305, ptr %t8306
  store i64 0, ptr %t8272
  br label %L8275
L8275:
  store i64 0, ptr %t8307
  %r8308 = load i64, ptr %t8307
  %r8309 = call i64 @rt_st(i64 %r8308)
  store i64 %r8309, ptr %t8310
  store i64 0, ptr %t8311
  %r8312 = load i64, ptr %t8310
  %r8313 = load i64, ptr %t8311
  %r8314 = icmp ne i64 %r8312, %r8313
  %r8315 = zext i1 %r8314 to i64
  store i64 %r8315, ptr %t8316
  %r8317 = load i64, ptr %t8316
  %r8318 = icmp ne i64 %r8317, 0
  store i64 zeroinitializer, ptr %t8319
  br i1 %r8318, label %L8320, label %L8322
L8320:
  store i64 0, ptr %t8323
  %r8324 = load i64, ptr %t8323
  %r8325 = call i64 @rt_st(i64 %r8324)
  store i64 %r8325, ptr %t8326
  %r8327 = load i64, ptr %t8326
  %r8328 = load i64, ptr %t8326
  call void @free(i64 %r8328)
  store i64 0, ptr %t8319
  br label %L8322
L8322:
  store i64 5, ptr %t8329
  %r8330 = load i64, ptr %t8329
  %r8331 = call i64 @rt_st(i64 %r8330)
  store i64 %r8331, ptr %t8332
  store i64 0, ptr %t8333
  %r8334 = load i64, ptr %t8332
  %r8335 = load i64, ptr %t8333
  %r8336 = icmp ne i64 %r8334, %r8335
  %r8337 = zext i1 %r8336 to i64
  store i64 %r8337, ptr %t8338
  %r8339 = load i64, ptr %t8338
  %r8340 = icmp ne i64 %r8339, 0
  store i64 zeroinitializer, ptr %t8341
  br i1 %r8340, label %L8342, label %L8344
L8342:
  store i64 5, ptr %t8345
  %r8346 = load i64, ptr %t8345
  %r8347 = call i64 @rt_st(i64 %r8346)
  store i64 %r8347, ptr %t8348
  %r8349 = load i64, ptr %t8348
  %r8350 = load i64, ptr %t8348
  call void @free(i64 %r8350)
  store i64 0, ptr %t8341
  br label %L8344
L8344:
  store i64 0, ptr %t8351
  %r8352 = load i64, ptr %t8351
  store i64 0, ptr %t8353
  %r8354 = load i64, ptr %t8353
  %r8355 = call i64 @rt_set_st(i64 %r8352,i64 %r8354)
  store i64 %r8355, ptr %t8356
  store i64 5, ptr %t8357
  %r8358 = load i64, ptr %t8357
  store i64 0, ptr %t8359
  %r8360 = load i64, ptr %t8359
  %r8361 = call i64 @rt_set_st(i64 %r8358,i64 %r8360)
  store i64 %r8361, ptr %t8362
  store i64 0, ptr %t8363
  %r8364 = load i64, ptr %t8363
  ret i64 %r8364
}
define i64 @rt_task_emit(i64 %a176,i64 %a177) {
entry:
  %t8365 = alloca i64
  %t8366 = alloca i64
  %t8368 = alloca i64
  %t8369 = alloca i64
  %t8373 = alloca i64
  %t8375 = alloca i64
  %t8377 = alloca i64
  %t8378 = alloca i64
  %t8383 = alloca i64
  %t8391 = alloca i64
  %t8393 = alloca i64
  %t8395 = alloca i64
  %t8386 = alloca i64
  %t8399 = alloca i64
  %t8402 = alloca i64
  %t8405 = alloca i64
  %t8407 = alloca i64
  %t8408 = alloca i64
  %t8412 = alloca i64
  %t8415 = alloca i64
  %t8418 = alloca i64
  %t8420 = alloca i64
  %t8421 = alloca i64
  %t8425 = alloca i64
  %t8427 = alloca i64
  %t8430 = alloca i64
  %t8432 = alloca i64
  %t8433 = alloca i64
  %t8436 = alloca i64
  %t8437 = alloca i64
  %t8442 = alloca i64
  %t8449 = alloca i64
  %t8452 = alloca i64
  %t8455 = alloca i64
  %t8456 = alloca i64
  %t8459 = alloca i64
  %t8460 = alloca i64
  %t8464 = alloca i64
  %t8467 = alloca i64
  %t8470 = alloca i64
  %t8445 = alloca i64
  %t8471 = alloca i64
  %t8474 = alloca i64
  %t8477 = alloca i64
  %t8479 = alloca i64
  %t8480 = alloca i64
  store i64 %a176, ptr %t8365
  store i64 %a177, ptr %t8366
  %r8367 = call i64 @rt_task_ready()
  store i64 %r8367, ptr %t8368
  store i64 24, ptr %t8369
  %r8370 = load i64, ptr %t8369
  %r8371 = load i64, ptr %t8369
  %r8372 = call i64 @malloc(i64 %r8371)
  store i64 %r8372, ptr %t8373
  %r8374 = load i64, ptr %t8373
  store i64 %r8374, ptr %t8375
  %r8376 = load i64, ptr %t8375
  store i64 %r8376, ptr %t8377
  store i64 0, ptr %t8378
  %r8379 = load i64, ptr %t8377
  %r8380 = load i64, ptr %t8378
  %r8381 = icmp eq i64 %r8379, %r8380
  %r8382 = zext i1 %r8381 to i64
  store i64 %r8382, ptr %t8383
  %r8384 = load i64, ptr %t8383
  %r8385 = icmp ne i64 %r8384, 0
  store i64 zeroinitializer, ptr %t8386
  br i1 %r8385, label %L8387, label %L8389
L8387:
  %r8390 = call i64 @rt_m_prefix()
  store i64 %r8390, ptr %t8391
  %r8392 = call i64 @rt_m_sig_alloc()
  store i64 %r8392, ptr %t8393
  %r8394 = call i64 @rt_task_fail()
  store i64 %r8394, ptr %t8395
  %r8396 = load i64, ptr %t8395
  ret i64 %r8396
L8397:
  store i64 0, ptr %t8386
  br label %L8389
L8389:
  %r8398 = load i64, ptr %t8375
  store i64 %r8398, ptr %t8399
  %r8400 = load i64, ptr %t8399
  %r8401 = load i64, ptr %t8365
  store i64 %r8401, ptr %t8402
  %r8403 = load i64, ptr %t8402
  %r8404 = call i64 @rt_poke(i64 %r8400,i64 %r8403)
  store i64 %r8404, ptr %t8405
  %r8406 = load i64, ptr %t8375
  store i64 %r8406, ptr %t8407
  store i64 8, ptr %t8408
  %r8409 = load i64, ptr %t8407
  %r8410 = load i64, ptr %t8408
  %r8411 = call i64 @rt_wadd(i64 %r8409, i64 %r8410, i64 7)
  store i64 %r8411, ptr %t8412
  %r8413 = load i64, ptr %t8412
  %r8414 = load i64, ptr %t8366
  store i64 %r8414, ptr %t8415
  %r8416 = load i64, ptr %t8415
  %r8417 = call i64 @rt_poke(i64 %r8413,i64 %r8416)
  store i64 %r8417, ptr %t8418
  %r8419 = load i64, ptr %t8375
  store i64 %r8419, ptr %t8420
  store i64 16, ptr %t8421
  %r8422 = load i64, ptr %t8420
  %r8423 = load i64, ptr %t8421
  %r8424 = call i64 @rt_wadd(i64 %r8422, i64 %r8423, i64 7)
  store i64 %r8424, ptr %t8425
  %r8426 = load i64, ptr %t8425
  store i64 0, ptr %t8427
  %r8428 = load i64, ptr %t8427
  %r8429 = call i64 @rt_poke(i64 %r8426,i64 %r8428)
  store i64 %r8429, ptr %t8430
  %r8431 = call i64 @rt_lock()
  store i64 %r8431, ptr %t8432
  store i64 1, ptr %t8433
  %r8434 = load i64, ptr %t8433
  %r8435 = call i64 @rt_shared(i64 %r8434)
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
  br i1 %r8444, label %L8446, label %L8447
L8446:
  store i64 0, ptr %t8449
  %r8450 = load i64, ptr %t8449
  %r8451 = load i64, ptr %t8375
  store i64 %r8451, ptr %t8452
  %r8453 = load i64, ptr %t8452
  %r8454 = call i64 @rt_set_shared(i64 %r8450,i64 %r8453)
  store i64 %r8454, ptr %t8455
  store i64 0, ptr %t8445
  br label %L8448
L8447:
  store i64 1, ptr %t8456
  %r8457 = load i64, ptr %t8456
  %r8458 = call i64 @rt_shared(i64 %r8457)
  store i64 %r8458, ptr %t8459
  store i64 16, ptr %t8460
  %r8461 = load i64, ptr %t8459
  %r8462 = load i64, ptr %t8460
  %r8463 = call i64 @rt_wadd(i64 %r8461, i64 %r8462, i64 7)
  store i64 %r8463, ptr %t8464
  %r8465 = load i64, ptr %t8464
  %r8466 = load i64, ptr %t8375
  store i64 %r8466, ptr %t8467
  %r8468 = load i64, ptr %t8467
  %r8469 = call i64 @rt_poke(i64 %r8465,i64 %r8468)
  store i64 %r8469, ptr %t8470
  store i64 0, ptr %t8445
  br label %L8448
L8448:
  store i64 1, ptr %t8471
  %r8472 = load i64, ptr %t8471
  %r8473 = load i64, ptr %t8375
  store i64 %r8473, ptr %t8474
  %r8475 = load i64, ptr %t8474
  %r8476 = call i64 @rt_set_shared(i64 %r8472,i64 %r8475)
  store i64 %r8476, ptr %t8477
  call void @tr_wake()
  %r8478 = call i64 @rt_unlock()
  store i64 %r8478, ptr %t8479
  store i64 0, ptr %t8480
  %r8481 = load i64, ptr %t8480
  ret i64 %r8481
}
define i64 @rt_task_listen(i64 %a178) {
entry:
  %t8482 = alloca i64
  %t8484 = alloca i64
  %t8486 = alloca i64
  %t8489 = alloca i64
  %t8491 = alloca i64
  %t8492 = alloca i64
  %t8495 = alloca i64
  %t8497 = alloca i64
  %t8502 = alloca i64
  %t8503 = alloca i64
  %t8508 = alloca i64
  %t8512 = alloca i64
  %t8515 = alloca i64
  %t8517 = alloca i64
  %t8522 = alloca i64
  %t8530 = alloca i64
  %t8531 = alloca i64
  %t8536 = alloca i64
  %t8543 = alloca i64
  %t8546 = alloca i64
  %t8547 = alloca i64
  %t8551 = alloca i64
  %t8554 = alloca i64
  %t8557 = alloca i64
  %t8559 = alloca i64
  %t8560 = alloca i64
  %t8564 = alloca i64
  %t8567 = alloca i64
  %t8568 = alloca i64
  %t8572 = alloca i64
  %t8575 = alloca i64
  %t8578 = alloca i64
  %t8539 = alloca i64
  %t8579 = alloca i64
  %t8582 = alloca i64
  %t8584 = alloca i64
  %t8589 = alloca i64
  %t8596 = alloca i64
  %t8599 = alloca i64
  %t8602 = alloca i64
  %t8592 = alloca i64
  %t8604 = alloca i64
  %t8605 = alloca i64
  %t8609 = alloca i64
  %t8612 = alloca i64
  %t8614 = alloca i64
  %t8616 = alloca i64
  %t8620 = alloca i64
  %t8622 = alloca i64
  %t8525 = alloca i64
  %t8626 = alloca i64
  %t8629 = alloca i64
  %t8630 = alloca i64
  %t8634 = alloca i64
  %t8637 = alloca i64
  %t8640 = alloca i64
  %t8642 = alloca i64
  %t8644 = alloca i64
  %t8645 = alloca i64
  %t8650 = alloca i64
  %t8658 = alloca i64
  %t8660 = alloca i64
  %t8662 = alloca i64
  %t8664 = alloca i64
  %t8653 = alloca i64
  store i64 %a178, ptr %t8482
  %r8483 = call i64 @rt_task_ready()
  store i64 %r8483, ptr %t8484
  %r8485 = call i64 @rt_lock()
  store i64 %r8485, ptr %t8486
  br label %L8487
L8487:
  store i64 0, ptr %t8489
  %r8490 = load i64, ptr %t8489
  store i64 %r8490, ptr %t8491
  store i64 0, ptr %t8492
  %r8493 = load i64, ptr %t8492
  %r8494 = call i64 @rt_shared(i64 %r8493)
  store i64 %r8494, ptr %t8495
  %r8496 = load i64, ptr %t8495
  store i64 %r8496, ptr %t8497
  br label %L8498
L8498:
  %r8501 = load i64, ptr %t8497
  store i64 %r8501, ptr %t8502
  store i64 0, ptr %t8503
  %r8504 = load i64, ptr %t8502
  %r8505 = load i64, ptr %t8503
  %r8506 = icmp ne i64 %r8504, %r8505
  %r8507 = zext i1 %r8506 to i64
  store i64 %r8507, ptr %t8508
  %r8509 = load i64, ptr %t8508
  %r8510 = icmp ne i64 %r8509, 0
  br i1 %r8510, label %L8499, label %L8500
L8499:
  %r8511 = load i64, ptr %t8497
  store i64 %r8511, ptr %t8512
  %r8513 = load i64, ptr %t8512
  %r8514 = call i64 @rt_peek(i64 %r8513)
  store i64 %r8514, ptr %t8515
  %r8516 = load i64, ptr %t8482
  store i64 %r8516, ptr %t8517
  %r8518 = load i64, ptr %t8515
  %r8519 = load i64, ptr %t8517
  %r8520 = icmp eq i64 %r8518, %r8519
  %r8521 = zext i1 %r8520 to i64
  store i64 %r8521, ptr %t8522
  %r8523 = load i64, ptr %t8522
  %r8524 = icmp ne i64 %r8523, 0
  store i64 zeroinitializer, ptr %t8525
  br i1 %r8524, label %L8526, label %L8528
L8526:
  %r8529 = load i64, ptr %t8491
  store i64 %r8529, ptr %t8530
  store i64 0, ptr %t8531
  %r8532 = load i64, ptr %t8530
  %r8533 = load i64, ptr %t8531
  %r8534 = icmp eq i64 %r8532, %r8533
  %r8535 = zext i1 %r8534 to i64
  store i64 %r8535, ptr %t8536
  %r8537 = load i64, ptr %t8536
  %r8538 = icmp ne i64 %r8537, 0
  store i64 zeroinitializer, ptr %t8539
  br i1 %r8538, label %L8540, label %L8541
L8540:
  store i64 0, ptr %t8543
  %r8544 = load i64, ptr %t8543
  %r8545 = load i64, ptr %t8497
  store i64 %r8545, ptr %t8546
  store i64 16, ptr %t8547
  %r8548 = load i64, ptr %t8546
  %r8549 = load i64, ptr %t8547
  %r8550 = call i64 @rt_wadd(i64 %r8548, i64 %r8549, i64 7)
  store i64 %r8550, ptr %t8551
  %r8552 = load i64, ptr %t8551
  %r8553 = call i64 @rt_peek(i64 %r8552)
  store i64 %r8553, ptr %t8554
  %r8555 = load i64, ptr %t8554
  %r8556 = call i64 @rt_set_shared(i64 %r8544,i64 %r8555)
  store i64 %r8556, ptr %t8557
  store i64 0, ptr %t8539
  br label %L8542
L8541:
  %r8558 = load i64, ptr %t8491
  store i64 %r8558, ptr %t8559
  store i64 16, ptr %t8560
  %r8561 = load i64, ptr %t8559
  %r8562 = load i64, ptr %t8560
  %r8563 = call i64 @rt_wadd(i64 %r8561, i64 %r8562, i64 7)
  store i64 %r8563, ptr %t8564
  %r8565 = load i64, ptr %t8564
  %r8566 = load i64, ptr %t8497
  store i64 %r8566, ptr %t8567
  store i64 16, ptr %t8568
  %r8569 = load i64, ptr %t8567
  %r8570 = load i64, ptr %t8568
  %r8571 = call i64 @rt_wadd(i64 %r8569, i64 %r8570, i64 7)
  store i64 %r8571, ptr %t8572
  %r8573 = load i64, ptr %t8572
  %r8574 = call i64 @rt_peek(i64 %r8573)
  store i64 %r8574, ptr %t8575
  %r8576 = load i64, ptr %t8575
  %r8577 = call i64 @rt_poke(i64 %r8565,i64 %r8576)
  store i64 %r8577, ptr %t8578
  store i64 0, ptr %t8539
  br label %L8542
L8542:
  store i64 1, ptr %t8579
  %r8580 = load i64, ptr %t8579
  %r8581 = call i64 @rt_shared(i64 %r8580)
  store i64 %r8581, ptr %t8582
  %r8583 = load i64, ptr %t8497
  store i64 %r8583, ptr %t8584
  %r8585 = load i64, ptr %t8582
  %r8586 = load i64, ptr %t8584
  %r8587 = icmp eq i64 %r8585, %r8586
  %r8588 = zext i1 %r8587 to i64
  store i64 %r8588, ptr %t8589
  %r8590 = load i64, ptr %t8589
  %r8591 = icmp ne i64 %r8590, 0
  store i64 zeroinitializer, ptr %t8592
  br i1 %r8591, label %L8593, label %L8595
L8593:
  store i64 1, ptr %t8596
  %r8597 = load i64, ptr %t8596
  %r8598 = load i64, ptr %t8491
  store i64 %r8598, ptr %t8599
  %r8600 = load i64, ptr %t8599
  %r8601 = call i64 @rt_set_shared(i64 %r8597,i64 %r8600)
  store i64 %r8601, ptr %t8602
  store i64 0, ptr %t8592
  br label %L8595
L8595:
  %r8603 = load i64, ptr %t8497
  store i64 %r8603, ptr %t8604
  store i64 8, ptr %t8605
  %r8606 = load i64, ptr %t8604
  %r8607 = load i64, ptr %t8605
  %r8608 = call i64 @rt_wadd(i64 %r8606, i64 %r8607, i64 7)
  store i64 %r8608, ptr %t8609
  %r8610 = load i64, ptr %t8609
  %r8611 = call i64 @rt_peek(i64 %r8610)
  store i64 %r8611, ptr %t8612
  %r8613 = load i64, ptr %t8612
  store i64 %r8613, ptr %t8614
  %r8615 = load i64, ptr %t8497
  store i64 %r8615, ptr %t8616
  %r8617 = load i64, ptr %t8616
  %r8618 = load i64, ptr %t8616
  call void @free(i64 %r8618)
  %r8619 = call i64 @rt_unlock()
  store i64 %r8619, ptr %t8620
  %r8621 = load i64, ptr %t8614
  store i64 %r8621, ptr %t8622
  %r8623 = load i64, ptr %t8622
  ret i64 %r8623
L8624:
  store i64 0, ptr %t8525
  br label %L8528
L8528:
  %r8625 = load i64, ptr %t8497
  store i64 %r8625, ptr %t8626
  %r8627 = load i64, ptr %t8626
  store i64 %r8627, ptr %t8491
  %r8628 = load i64, ptr %t8497
  store i64 %r8628, ptr %t8629
  store i64 16, ptr %t8630
  %r8631 = load i64, ptr %t8629
  %r8632 = load i64, ptr %t8630
  %r8633 = call i64 @rt_wadd(i64 %r8631, i64 %r8632, i64 7)
  store i64 %r8633, ptr %t8634
  %r8635 = load i64, ptr %t8634
  %r8636 = call i64 @rt_peek(i64 %r8635)
  store i64 %r8636, ptr %t8637
  %r8638 = load i64, ptr %t8637
  store i64 %r8638, ptr %t8497
  br label %L8498
L8500:
  %r8639 = call i64 @tr_wait()
  store i64 %r8639, ptr %t8640
  %r8641 = load i64, ptr %t8640
  store i64 %r8641, ptr %t8642
  %r8643 = load i64, ptr %t8642
  store i64 %r8643, ptr %t8644
  store i64 0, ptr %t8645
  %r8646 = load i64, ptr %t8644
  %r8647 = load i64, ptr %t8645
  %r8648 = icmp eq i64 %r8646, %r8647
  %r8649 = zext i1 %r8648 to i64
  store i64 %r8649, ptr %t8650
  %r8651 = load i64, ptr %t8650
  %r8652 = icmp ne i64 %r8651, 0
  store i64 zeroinitializer, ptr %t8653
  br i1 %r8652, label %L8654, label %L8656
L8654:
  %r8657 = call i64 @rt_unlock()
  store i64 %r8657, ptr %t8658
  %r8659 = call i64 @rt_m_prefix()
  store i64 %r8659, ptr %t8660
  %r8661 = call i64 @rt_m_sig_wait()
  store i64 %r8661, ptr %t8662
  %r8663 = call i64 @rt_task_fail()
  store i64 %r8663, ptr %t8664
  %r8665 = load i64, ptr %t8664
  ret i64 %r8665
L8666:
  store i64 0, ptr %t8653
  br label %L8656
L8656:
  br label %L8487
L8488:
  ret i64 0
}
@train_zero = private constant [1 x i64] zeroinitializer

