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
  %t131 = alloca i64
  %t133 = alloca i64
  %t137 = alloca i64
  store i64 %a45, ptr %t131
  %r132 = load i64, ptr %t131
  store i64 %r132, ptr %t133
  %r134 = load i64, ptr %t133
  %r135 = load i64, ptr %t133
  %r136 = call i64 @tr_peek8(i64 %r135)
  store i64 %r136, ptr %t137
  %r138 = load i64, ptr %t137
  ret i64 %r138
}
define i64 @rt_poke8(i64 %a46,i64 %a47) {
entry:
  %t139 = alloca i64
  %t140 = alloca i64
  %t142 = alloca i64
  %t145 = alloca i64
  store i64 %a46, ptr %t139
  store i64 %a47, ptr %t140
  %r141 = load i64, ptr %t139
  store i64 %r141, ptr %t142
  %r143 = load i64, ptr %t142
  %r144 = load i64, ptr %t140
  store i64 %r144, ptr %t145
  %r146 = load i64, ptr %t145
  %r147 = load i64, ptr %t142
  %r148 = load i64, ptr %t145
  call void @tr_poke8(i64 %r147, i64 %r148)
  ret i64 0
}
define i64 @rt_peek(i64 %a48) {
entry:
  %t149 = alloca i64
  %t151 = alloca i64
  %t155 = alloca i64
  store i64 %a48, ptr %t149
  %r150 = load i64, ptr %t149
  store i64 %r150, ptr %t151
  %r152 = load i64, ptr %t151
  %r153 = load i64, ptr %t151
  %r154 = call i64 @tr_peek64(i64 %r153)
  store i64 %r154, ptr %t155
  %r156 = load i64, ptr %t155
  ret i64 %r156
}
define i64 @rt_poke(i64 %a49,i64 %a50) {
entry:
  %t157 = alloca i64
  %t158 = alloca i64
  %t160 = alloca i64
  %t163 = alloca i64
  store i64 %a49, ptr %t157
  store i64 %a50, ptr %t158
  %r159 = load i64, ptr %t157
  store i64 %r159, ptr %t160
  %r161 = load i64, ptr %t160
  %r162 = load i64, ptr %t158
  store i64 %r162, ptr %t163
  %r164 = load i64, ptr %t163
  %r165 = load i64, ptr %t160
  %r166 = load i64, ptr %t163
  call void @tr_poke64(i64 %r165, i64 %r166)
  ret i64 0
}
define i64 @rt_err(i64 %a51) {
entry:
  %t167 = alloca i64
  %t169 = alloca i64
  store i64 %a51, ptr %t167
  %r168 = load i64, ptr %t167
  store i64 %r168, ptr %t169
  %r170 = load i64, ptr %t169
  %r171 = load i64, ptr %t169
  call void @tr_err(i64 %r171)
  ret i64 0
}
define i64 @rt_quit(i64 %a52) {
entry:
  %t172 = alloca i64
  %t174 = alloca i64
  store i64 %a52, ptr %t172
  %r173 = load i64, ptr %t172
  store i64 %r173, ptr %t174
  %r175 = load i64, ptr %t174
  %r176 = load i64, ptr %t174
  %r177 = trunc i64 %r176 to i32
  call void @exit(i32 %r177)
  ret i64 0
}
define i64 @rt_out(i64 %a53) {
entry:
  %t178 = alloca i64
  %t180 = alloca i64
  %t183 = alloca i64
  %t189 = alloca i64
  %t191 = alloca i64
  %t193 = alloca i64
  %t194 = alloca i64
  %t199 = alloca i64
  %t206 = alloca i64
  %t209 = alloca i64
  %t202 = alloca i64
  store i64 %a53, ptr %t178
  %r179 = load i64, ptr %t178
  store i64 %r179, ptr %t180
  %r181 = load i64, ptr %t180
  %r182 = call i64 @rt_wconvert(i64 %r181, i64 7, i64 6)
  store i64 %r182, ptr %t183
  %r184 = load i64, ptr %t183
  %r185 = load i64, ptr %t183
  %r186 = trunc i64 %r185 to i32
  %r187 = call i32 @putchar(i32 %r186)
  %r188 = sext i32 %r187 to i64
  store i64 %r188, ptr %t189
  %r190 = load i64, ptr %t189
  store i64 %r190, ptr %t191
  %r192 = load i64, ptr %t191
  store i64 %r192, ptr %t193
  store i64 0, ptr %t194
  %r195 = load i64, ptr %t193
  %r196 = load i64, ptr %t194
  %r197 = icmp slt i64 %r195, %r196
  %r198 = zext i1 %r197 to i64
  store i64 %r198, ptr %t199
  %r200 = load i64, ptr %t199
  %r201 = icmp ne i64 %r200, 0
  store i64 zeroinitializer, ptr %t202
  br i1 %r201, label %L203, label %L205
L203:
  store i64 102, ptr %t206
  %r207 = load i64, ptr %t206
  %r208 = call i64 @rt_quit(i64 %r207)
  store i64 %r208, ptr %t209
  store i64 0, ptr %t202
  br label %L205
L205:
  %r210 = load i64, ptr %t202
  ret i64 %r210
}
define i64 @rt_st(i64 %a54) {
entry:
  %t211 = alloca i64
  %t213 = alloca i64
  %t215 = alloca i64
  %t217 = alloca i64
  %t219 = alloca i64
  %t220 = alloca i64
  %t224 = alloca i64
  %t228 = alloca i64
  %t231 = alloca i64
  store i64 %a54, ptr %t211
  %r212 = call i64 @tr_state()
  store i64 %r212, ptr %t213
  %r214 = load i64, ptr %t213
  store i64 %r214, ptr %t215
  %r216 = load i64, ptr %t215
  store i64 %r216, ptr %t217
  %r218 = load i64, ptr %t211
  store i64 %r218, ptr %t219
  store i64 8, ptr %t220
  %r221 = load i64, ptr %t219
  %r222 = load i64, ptr %t220
  %r223 = call i64 @rt_wmul(i64 %r221, i64 %r222, i64 7)
  store i64 %r223, ptr %t224
  %r225 = load i64, ptr %t217
  %r226 = load i64, ptr %t224
  %r227 = call i64 @rt_wadd(i64 %r225, i64 %r226, i64 7)
  store i64 %r227, ptr %t228
  %r229 = load i64, ptr %t228
  %r230 = call i64 @rt_peek(i64 %r229)
  store i64 %r230, ptr %t231
  %r232 = load i64, ptr %t231
  ret i64 %r232
}
define i64 @rt_set_st(i64 %a55,i64 %a56) {
entry:
  %t233 = alloca i64
  %t234 = alloca i64
  %t236 = alloca i64
  %t238 = alloca i64
  %t240 = alloca i64
  %t242 = alloca i64
  %t243 = alloca i64
  %t247 = alloca i64
  %t251 = alloca i64
  %t254 = alloca i64
  %t257 = alloca i64
  store i64 %a55, ptr %t233
  store i64 %a56, ptr %t234
  %r235 = call i64 @tr_state()
  store i64 %r235, ptr %t236
  %r237 = load i64, ptr %t236
  store i64 %r237, ptr %t238
  %r239 = load i64, ptr %t238
  store i64 %r239, ptr %t240
  %r241 = load i64, ptr %t233
  store i64 %r241, ptr %t242
  store i64 8, ptr %t243
  %r244 = load i64, ptr %t242
  %r245 = load i64, ptr %t243
  %r246 = call i64 @rt_wmul(i64 %r244, i64 %r245, i64 7)
  store i64 %r246, ptr %t247
  %r248 = load i64, ptr %t240
  %r249 = load i64, ptr %t247
  %r250 = call i64 @rt_wadd(i64 %r248, i64 %r249, i64 7)
  store i64 %r250, ptr %t251
  %r252 = load i64, ptr %t251
  %r253 = load i64, ptr %t234
  store i64 %r253, ptr %t254
  %r255 = load i64, ptr %t254
  %r256 = call i64 @rt_poke(i64 %r252,i64 %r255)
  store i64 %r256, ptr %t257
  ret i64 0
}
define i64 @rt_m_alloc() {
entry:
  %t258 = alloca i64
  %t261 = alloca i64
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
  store i64 97, ptr %t258
  %r259 = load i64, ptr %t258
  %r260 = call i64 @rt_err(i64 %r259)
  store i64 %r260, ptr %t261
  store i64 108, ptr %t262
  %r263 = load i64, ptr %t262
  %r264 = call i64 @rt_err(i64 %r263)
  store i64 %r264, ptr %t265
  store i64 108, ptr %t266
  %r267 = load i64, ptr %t266
  %r268 = call i64 @rt_err(i64 %r267)
  store i64 %r268, ptr %t269
  store i64 111, ptr %t270
  %r271 = load i64, ptr %t270
  %r272 = call i64 @rt_err(i64 %r271)
  store i64 %r272, ptr %t273
  store i64 99, ptr %t274
  %r275 = load i64, ptr %t274
  %r276 = call i64 @rt_err(i64 %r275)
  store i64 %r276, ptr %t277
  store i64 97, ptr %t278
  %r279 = load i64, ptr %t278
  %r280 = call i64 @rt_err(i64 %r279)
  store i64 %r280, ptr %t281
  store i64 116, ptr %t282
  %r283 = load i64, ptr %t282
  %r284 = call i64 @rt_err(i64 %r283)
  store i64 %r284, ptr %t285
  store i64 105, ptr %t286
  %r287 = load i64, ptr %t286
  %r288 = call i64 @rt_err(i64 %r287)
  store i64 %r288, ptr %t289
  store i64 111, ptr %t290
  %r291 = load i64, ptr %t290
  %r292 = call i64 @rt_err(i64 %r291)
  store i64 %r292, ptr %t293
  store i64 110, ptr %t294
  %r295 = load i64, ptr %t294
  %r296 = call i64 @rt_err(i64 %r295)
  store i64 %r296, ptr %t297
  store i64 32, ptr %t298
  %r299 = load i64, ptr %t298
  %r300 = call i64 @rt_err(i64 %r299)
  store i64 %r300, ptr %t301
  store i64 102, ptr %t302
  %r303 = load i64, ptr %t302
  %r304 = call i64 @rt_err(i64 %r303)
  store i64 %r304, ptr %t305
  store i64 97, ptr %t306
  %r307 = load i64, ptr %t306
  %r308 = call i64 @rt_err(i64 %r307)
  store i64 %r308, ptr %t309
  store i64 105, ptr %t310
  %r311 = load i64, ptr %t310
  %r312 = call i64 @rt_err(i64 %r311)
  store i64 %r312, ptr %t313
  store i64 108, ptr %t314
  %r315 = load i64, ptr %t314
  %r316 = call i64 @rt_err(i64 %r315)
  store i64 %r316, ptr %t317
  store i64 101, ptr %t318
  %r319 = load i64, ptr %t318
  %r320 = call i64 @rt_err(i64 %r319)
  store i64 %r320, ptr %t321
  store i64 100, ptr %t322
  %r323 = load i64, ptr %t322
  %r324 = call i64 @rt_err(i64 %r323)
  store i64 %r324, ptr %t325
  ret i64 0
}
define i64 @rt_m_str_range() {
entry:
  %t326 = alloca i64
  %t329 = alloca i64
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
  store i64 115, ptr %t326
  %r327 = load i64, ptr %t326
  %r328 = call i64 @rt_err(i64 %r327)
  store i64 %r328, ptr %t329
  store i64 116, ptr %t330
  %r331 = load i64, ptr %t330
  %r332 = call i64 @rt_err(i64 %r331)
  store i64 %r332, ptr %t333
  store i64 114, ptr %t334
  %r335 = load i64, ptr %t334
  %r336 = call i64 @rt_err(i64 %r335)
  store i64 %r336, ptr %t337
  store i64 105, ptr %t338
  %r339 = load i64, ptr %t338
  %r340 = call i64 @rt_err(i64 %r339)
  store i64 %r340, ptr %t341
  store i64 110, ptr %t342
  %r343 = load i64, ptr %t342
  %r344 = call i64 @rt_err(i64 %r343)
  store i64 %r344, ptr %t345
  store i64 103, ptr %t346
  %r347 = load i64, ptr %t346
  %r348 = call i64 @rt_err(i64 %r347)
  store i64 %r348, ptr %t349
  store i64 32, ptr %t350
  %r351 = load i64, ptr %t350
  %r352 = call i64 @rt_err(i64 %r351)
  store i64 %r352, ptr %t353
  store i64 104, ptr %t354
  %r355 = load i64, ptr %t354
  %r356 = call i64 @rt_err(i64 %r355)
  store i64 %r356, ptr %t357
  store i64 97, ptr %t358
  %r359 = load i64, ptr %t358
  %r360 = call i64 @rt_err(i64 %r359)
  store i64 %r360, ptr %t361
  store i64 110, ptr %t362
  %r363 = load i64, ptr %t362
  %r364 = call i64 @rt_err(i64 %r363)
  store i64 %r364, ptr %t365
  store i64 100, ptr %t366
  %r367 = load i64, ptr %t366
  %r368 = call i64 @rt_err(i64 %r367)
  store i64 %r368, ptr %t369
  store i64 108, ptr %t370
  %r371 = load i64, ptr %t370
  %r372 = call i64 @rt_err(i64 %r371)
  store i64 %r372, ptr %t373
  store i64 101, ptr %t374
  %r375 = load i64, ptr %t374
  %r376 = call i64 @rt_err(i64 %r375)
  store i64 %r376, ptr %t377
  store i64 32, ptr %t378
  %r379 = load i64, ptr %t378
  %r380 = call i64 @rt_err(i64 %r379)
  store i64 %r380, ptr %t381
  store i64 111, ptr %t382
  %r383 = load i64, ptr %t382
  %r384 = call i64 @rt_err(i64 %r383)
  store i64 %r384, ptr %t385
  store i64 117, ptr %t386
  %r387 = load i64, ptr %t386
  %r388 = call i64 @rt_err(i64 %r387)
  store i64 %r388, ptr %t389
  store i64 116, ptr %t390
  %r391 = load i64, ptr %t390
  %r392 = call i64 @rt_err(i64 %r391)
  store i64 %r392, ptr %t393
  store i64 32, ptr %t394
  %r395 = load i64, ptr %t394
  %r396 = call i64 @rt_err(i64 %r395)
  store i64 %r396, ptr %t397
  store i64 111, ptr %t398
  %r399 = load i64, ptr %t398
  %r400 = call i64 @rt_err(i64 %r399)
  store i64 %r400, ptr %t401
  store i64 102, ptr %t402
  %r403 = load i64, ptr %t402
  %r404 = call i64 @rt_err(i64 %r403)
  store i64 %r404, ptr %t405
  store i64 32, ptr %t406
  %r407 = load i64, ptr %t406
  %r408 = call i64 @rt_err(i64 %r407)
  store i64 %r408, ptr %t409
  store i64 114, ptr %t410
  %r411 = load i64, ptr %t410
  %r412 = call i64 @rt_err(i64 %r411)
  store i64 %r412, ptr %t413
  store i64 97, ptr %t414
  %r415 = load i64, ptr %t414
  %r416 = call i64 @rt_err(i64 %r415)
  store i64 %r416, ptr %t417
  store i64 110, ptr %t418
  %r419 = load i64, ptr %t418
  %r420 = call i64 @rt_err(i64 %r419)
  store i64 %r420, ptr %t421
  store i64 103, ptr %t422
  %r423 = load i64, ptr %t422
  %r424 = call i64 @rt_err(i64 %r423)
  store i64 %r424, ptr %t425
  store i64 101, ptr %t426
  %r427 = load i64, ptr %t426
  %r428 = call i64 @rt_err(i64 %r427)
  store i64 %r428, ptr %t429
  ret i64 0
}
define i64 @rt_m_str_freed() {
entry:
  %t430 = alloca i64
  %t433 = alloca i64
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
  store i64 117, ptr %t430
  %r431 = load i64, ptr %t430
  %r432 = call i64 @rt_err(i64 %r431)
  store i64 %r432, ptr %t433
  store i64 115, ptr %t434
  %r435 = load i64, ptr %t434
  %r436 = call i64 @rt_err(i64 %r435)
  store i64 %r436, ptr %t437
  store i64 101, ptr %t438
  %r439 = load i64, ptr %t438
  %r440 = call i64 @rt_err(i64 %r439)
  store i64 %r440, ptr %t441
  store i64 32, ptr %t442
  %r443 = load i64, ptr %t442
  %r444 = call i64 @rt_err(i64 %r443)
  store i64 %r444, ptr %t445
  store i64 111, ptr %t446
  %r447 = load i64, ptr %t446
  %r448 = call i64 @rt_err(i64 %r447)
  store i64 %r448, ptr %t449
  store i64 102, ptr %t450
  %r451 = load i64, ptr %t450
  %r452 = call i64 @rt_err(i64 %r451)
  store i64 %r452, ptr %t453
  store i64 32, ptr %t454
  %r455 = load i64, ptr %t454
  %r456 = call i64 @rt_err(i64 %r455)
  store i64 %r456, ptr %t457
  store i64 97, ptr %t458
  %r459 = load i64, ptr %t458
  %r460 = call i64 @rt_err(i64 %r459)
  store i64 %r460, ptr %t461
  store i64 32, ptr %t462
  %r463 = load i64, ptr %t462
  %r464 = call i64 @rt_err(i64 %r463)
  store i64 %r464, ptr %t465
  store i64 102, ptr %t466
  %r467 = load i64, ptr %t466
  %r468 = call i64 @rt_err(i64 %r467)
  store i64 %r468, ptr %t469
  store i64 114, ptr %t470
  %r471 = load i64, ptr %t470
  %r472 = call i64 @rt_err(i64 %r471)
  store i64 %r472, ptr %t473
  store i64 101, ptr %t474
  %r475 = load i64, ptr %t474
  %r476 = call i64 @rt_err(i64 %r475)
  store i64 %r476, ptr %t477
  store i64 101, ptr %t478
  %r479 = load i64, ptr %t478
  %r480 = call i64 @rt_err(i64 %r479)
  store i64 %r480, ptr %t481
  store i64 100, ptr %t482
  %r483 = load i64, ptr %t482
  %r484 = call i64 @rt_err(i64 %r483)
  store i64 %r484, ptr %t485
  store i64 32, ptr %t486
  %r487 = load i64, ptr %t486
  %r488 = call i64 @rt_err(i64 %r487)
  store i64 %r488, ptr %t489
  store i64 83, ptr %t490
  %r491 = load i64, ptr %t490
  %r492 = call i64 @rt_err(i64 %r491)
  store i64 %r492, ptr %t493
  store i64 116, ptr %t494
  %r495 = load i64, ptr %t494
  %r496 = call i64 @rt_err(i64 %r495)
  store i64 %r496, ptr %t497
  store i64 114, ptr %t498
  %r499 = load i64, ptr %t498
  %r500 = call i64 @rt_err(i64 %r499)
  store i64 %r500, ptr %t501
  store i64 105, ptr %t502
  %r503 = load i64, ptr %t502
  %r504 = call i64 @rt_err(i64 %r503)
  store i64 %r504, ptr %t505
  store i64 110, ptr %t506
  %r507 = load i64, ptr %t506
  %r508 = call i64 @rt_err(i64 %r507)
  store i64 %r508, ptr %t509
  store i64 103, ptr %t510
  %r511 = load i64, ptr %t510
  %r512 = call i64 @rt_err(i64 %r511)
  store i64 %r512, ptr %t513
  ret i64 0
}
define i64 @rt_m_vec_range() {
entry:
  %t514 = alloca i64
  %t517 = alloca i64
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
  store i64 118, ptr %t514
  %r515 = load i64, ptr %t514
  %r516 = call i64 @rt_err(i64 %r515)
  store i64 %r516, ptr %t517
  store i64 101, ptr %t518
  %r519 = load i64, ptr %t518
  %r520 = call i64 @rt_err(i64 %r519)
  store i64 %r520, ptr %t521
  store i64 99, ptr %t522
  %r523 = load i64, ptr %t522
  %r524 = call i64 @rt_err(i64 %r523)
  store i64 %r524, ptr %t525
  store i64 32, ptr %t526
  %r527 = load i64, ptr %t526
  %r528 = call i64 @rt_err(i64 %r527)
  store i64 %r528, ptr %t529
  store i64 104, ptr %t530
  %r531 = load i64, ptr %t530
  %r532 = call i64 @rt_err(i64 %r531)
  store i64 %r532, ptr %t533
  store i64 97, ptr %t534
  %r535 = load i64, ptr %t534
  %r536 = call i64 @rt_err(i64 %r535)
  store i64 %r536, ptr %t537
  store i64 110, ptr %t538
  %r539 = load i64, ptr %t538
  %r540 = call i64 @rt_err(i64 %r539)
  store i64 %r540, ptr %t541
  store i64 100, ptr %t542
  %r543 = load i64, ptr %t542
  %r544 = call i64 @rt_err(i64 %r543)
  store i64 %r544, ptr %t545
  store i64 108, ptr %t546
  %r547 = load i64, ptr %t546
  %r548 = call i64 @rt_err(i64 %r547)
  store i64 %r548, ptr %t549
  store i64 101, ptr %t550
  %r551 = load i64, ptr %t550
  %r552 = call i64 @rt_err(i64 %r551)
  store i64 %r552, ptr %t553
  store i64 32, ptr %t554
  %r555 = load i64, ptr %t554
  %r556 = call i64 @rt_err(i64 %r555)
  store i64 %r556, ptr %t557
  store i64 111, ptr %t558
  %r559 = load i64, ptr %t558
  %r560 = call i64 @rt_err(i64 %r559)
  store i64 %r560, ptr %t561
  store i64 117, ptr %t562
  %r563 = load i64, ptr %t562
  %r564 = call i64 @rt_err(i64 %r563)
  store i64 %r564, ptr %t565
  store i64 116, ptr %t566
  %r567 = load i64, ptr %t566
  %r568 = call i64 @rt_err(i64 %r567)
  store i64 %r568, ptr %t569
  store i64 32, ptr %t570
  %r571 = load i64, ptr %t570
  %r572 = call i64 @rt_err(i64 %r571)
  store i64 %r572, ptr %t573
  store i64 111, ptr %t574
  %r575 = load i64, ptr %t574
  %r576 = call i64 @rt_err(i64 %r575)
  store i64 %r576, ptr %t577
  store i64 102, ptr %t578
  %r579 = load i64, ptr %t578
  %r580 = call i64 @rt_err(i64 %r579)
  store i64 %r580, ptr %t581
  store i64 32, ptr %t582
  %r583 = load i64, ptr %t582
  %r584 = call i64 @rt_err(i64 %r583)
  store i64 %r584, ptr %t585
  store i64 114, ptr %t586
  %r587 = load i64, ptr %t586
  %r588 = call i64 @rt_err(i64 %r587)
  store i64 %r588, ptr %t589
  store i64 97, ptr %t590
  %r591 = load i64, ptr %t590
  %r592 = call i64 @rt_err(i64 %r591)
  store i64 %r592, ptr %t593
  store i64 110, ptr %t594
  %r595 = load i64, ptr %t594
  %r596 = call i64 @rt_err(i64 %r595)
  store i64 %r596, ptr %t597
  store i64 103, ptr %t598
  %r599 = load i64, ptr %t598
  %r600 = call i64 @rt_err(i64 %r599)
  store i64 %r600, ptr %t601
  store i64 101, ptr %t602
  %r603 = load i64, ptr %t602
  %r604 = call i64 @rt_err(i64 %r603)
  store i64 %r604, ptr %t605
  ret i64 0
}
define i64 @rt_m_vec_freed() {
entry:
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
  store i64 117, ptr %t606
  %r607 = load i64, ptr %t606
  %r608 = call i64 @rt_err(i64 %r607)
  store i64 %r608, ptr %t609
  store i64 115, ptr %t610
  %r611 = load i64, ptr %t610
  %r612 = call i64 @rt_err(i64 %r611)
  store i64 %r612, ptr %t613
  store i64 101, ptr %t614
  %r615 = load i64, ptr %t614
  %r616 = call i64 @rt_err(i64 %r615)
  store i64 %r616, ptr %t617
  store i64 32, ptr %t618
  %r619 = load i64, ptr %t618
  %r620 = call i64 @rt_err(i64 %r619)
  store i64 %r620, ptr %t621
  store i64 111, ptr %t622
  %r623 = load i64, ptr %t622
  %r624 = call i64 @rt_err(i64 %r623)
  store i64 %r624, ptr %t625
  store i64 102, ptr %t626
  %r627 = load i64, ptr %t626
  %r628 = call i64 @rt_err(i64 %r627)
  store i64 %r628, ptr %t629
  store i64 32, ptr %t630
  %r631 = load i64, ptr %t630
  %r632 = call i64 @rt_err(i64 %r631)
  store i64 %r632, ptr %t633
  store i64 97, ptr %t634
  %r635 = load i64, ptr %t634
  %r636 = call i64 @rt_err(i64 %r635)
  store i64 %r636, ptr %t637
  store i64 32, ptr %t638
  %r639 = load i64, ptr %t638
  %r640 = call i64 @rt_err(i64 %r639)
  store i64 %r640, ptr %t641
  store i64 102, ptr %t642
  %r643 = load i64, ptr %t642
  %r644 = call i64 @rt_err(i64 %r643)
  store i64 %r644, ptr %t645
  store i64 114, ptr %t646
  %r647 = load i64, ptr %t646
  %r648 = call i64 @rt_err(i64 %r647)
  store i64 %r648, ptr %t649
  store i64 101, ptr %t650
  %r651 = load i64, ptr %t650
  %r652 = call i64 @rt_err(i64 %r651)
  store i64 %r652, ptr %t653
  store i64 101, ptr %t654
  %r655 = load i64, ptr %t654
  %r656 = call i64 @rt_err(i64 %r655)
  store i64 %r656, ptr %t657
  store i64 100, ptr %t658
  %r659 = load i64, ptr %t658
  %r660 = call i64 @rt_err(i64 %r659)
  store i64 %r660, ptr %t661
  store i64 32, ptr %t662
  %r663 = load i64, ptr %t662
  %r664 = call i64 @rt_err(i64 %r663)
  store i64 %r664, ptr %t665
  store i64 86, ptr %t666
  %r667 = load i64, ptr %t666
  %r668 = call i64 @rt_err(i64 %r667)
  store i64 %r668, ptr %t669
  store i64 101, ptr %t670
  %r671 = load i64, ptr %t670
  %r672 = call i64 @rt_err(i64 %r671)
  store i64 %r672, ptr %t673
  store i64 99, ptr %t674
  %r675 = load i64, ptr %t674
  %r676 = call i64 @rt_err(i64 %r675)
  store i64 %r676, ptr %t677
  ret i64 0
}
define i64 @rt_m_drop_hook() {
entry:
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
  %t742 = alloca i64
  %t745 = alloca i64
  store i64 109, ptr %t678
  %r679 = load i64, ptr %t678
  %r680 = call i64 @rt_err(i64 %r679)
  store i64 %r680, ptr %t681
  store i64 105, ptr %t682
  %r683 = load i64, ptr %t682
  %r684 = call i64 @rt_err(i64 %r683)
  store i64 %r684, ptr %t685
  store i64 115, ptr %t686
  %r687 = load i64, ptr %t686
  %r688 = call i64 @rt_err(i64 %r687)
  store i64 %r688, ptr %t689
  store i64 115, ptr %t690
  %r691 = load i64, ptr %t690
  %r692 = call i64 @rt_err(i64 %r691)
  store i64 %r692, ptr %t693
  store i64 105, ptr %t694
  %r695 = load i64, ptr %t694
  %r696 = call i64 @rt_err(i64 %r695)
  store i64 %r696, ptr %t697
  store i64 110, ptr %t698
  %r699 = load i64, ptr %t698
  %r700 = call i64 @rt_err(i64 %r699)
  store i64 %r700, ptr %t701
  store i64 103, ptr %t702
  %r703 = load i64, ptr %t702
  %r704 = call i64 @rt_err(i64 %r703)
  store i64 %r704, ptr %t705
  store i64 32, ptr %t706
  %r707 = load i64, ptr %t706
  %r708 = call i64 @rt_err(i64 %r707)
  store i64 %r708, ptr %t709
  store i64 100, ptr %t710
  %r711 = load i64, ptr %t710
  %r712 = call i64 @rt_err(i64 %r711)
  store i64 %r712, ptr %t713
  store i64 114, ptr %t714
  %r715 = load i64, ptr %t714
  %r716 = call i64 @rt_err(i64 %r715)
  store i64 %r716, ptr %t717
  store i64 111, ptr %t718
  %r719 = load i64, ptr %t718
  %r720 = call i64 @rt_err(i64 %r719)
  store i64 %r720, ptr %t721
  store i64 112, ptr %t722
  %r723 = load i64, ptr %t722
  %r724 = call i64 @rt_err(i64 %r723)
  store i64 %r724, ptr %t725
  store i64 32, ptr %t726
  %r727 = load i64, ptr %t726
  %r728 = call i64 @rt_err(i64 %r727)
  store i64 %r728, ptr %t729
  store i64 104, ptr %t730
  %r731 = load i64, ptr %t730
  %r732 = call i64 @rt_err(i64 %r731)
  store i64 %r732, ptr %t733
  store i64 111, ptr %t734
  %r735 = load i64, ptr %t734
  %r736 = call i64 @rt_err(i64 %r735)
  store i64 %r736, ptr %t737
  store i64 111, ptr %t738
  %r739 = load i64, ptr %t738
  %r740 = call i64 @rt_err(i64 %r739)
  store i64 %r740, ptr %t741
  store i64 107, ptr %t742
  %r743 = load i64, ptr %t742
  %r744 = call i64 @rt_err(i64 %r743)
  store i64 %r744, ptr %t745
  ret i64 0
}
define i64 @rt_m_copy_hook() {
entry:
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
  store i64 109, ptr %t746
  %r747 = load i64, ptr %t746
  %r748 = call i64 @rt_err(i64 %r747)
  store i64 %r748, ptr %t749
  store i64 105, ptr %t750
  %r751 = load i64, ptr %t750
  %r752 = call i64 @rt_err(i64 %r751)
  store i64 %r752, ptr %t753
  store i64 115, ptr %t754
  %r755 = load i64, ptr %t754
  %r756 = call i64 @rt_err(i64 %r755)
  store i64 %r756, ptr %t757
  store i64 115, ptr %t758
  %r759 = load i64, ptr %t758
  %r760 = call i64 @rt_err(i64 %r759)
  store i64 %r760, ptr %t761
  store i64 105, ptr %t762
  %r763 = load i64, ptr %t762
  %r764 = call i64 @rt_err(i64 %r763)
  store i64 %r764, ptr %t765
  store i64 110, ptr %t766
  %r767 = load i64, ptr %t766
  %r768 = call i64 @rt_err(i64 %r767)
  store i64 %r768, ptr %t769
  store i64 103, ptr %t770
  %r771 = load i64, ptr %t770
  %r772 = call i64 @rt_err(i64 %r771)
  store i64 %r772, ptr %t773
  store i64 32, ptr %t774
  %r775 = load i64, ptr %t774
  %r776 = call i64 @rt_err(i64 %r775)
  store i64 %r776, ptr %t777
  store i64 99, ptr %t778
  %r779 = load i64, ptr %t778
  %r780 = call i64 @rt_err(i64 %r779)
  store i64 %r780, ptr %t781
  store i64 111, ptr %t782
  %r783 = load i64, ptr %t782
  %r784 = call i64 @rt_err(i64 %r783)
  store i64 %r784, ptr %t785
  store i64 112, ptr %t786
  %r787 = load i64, ptr %t786
  %r788 = call i64 @rt_err(i64 %r787)
  store i64 %r788, ptr %t789
  store i64 121, ptr %t790
  %r791 = load i64, ptr %t790
  %r792 = call i64 @rt_err(i64 %r791)
  store i64 %r792, ptr %t793
  store i64 32, ptr %t794
  %r795 = load i64, ptr %t794
  %r796 = call i64 @rt_err(i64 %r795)
  store i64 %r796, ptr %t797
  store i64 104, ptr %t798
  %r799 = load i64, ptr %t798
  %r800 = call i64 @rt_err(i64 %r799)
  store i64 %r800, ptr %t801
  store i64 111, ptr %t802
  %r803 = load i64, ptr %t802
  %r804 = call i64 @rt_err(i64 %r803)
  store i64 %r804, ptr %t805
  store i64 111, ptr %t806
  %r807 = load i64, ptr %t806
  %r808 = call i64 @rt_err(i64 %r807)
  store i64 %r808, ptr %t809
  store i64 107, ptr %t810
  %r811 = load i64, ptr %t810
  %r812 = call i64 @rt_err(i64 %r811)
  store i64 %r812, ptr %t813
  ret i64 0
}
define i64 @rt_m_oob() {
entry:
  %t814 = alloca i64
  %t817 = alloca i64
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
  store i64 105, ptr %t814
  %r815 = load i64, ptr %t814
  %r816 = call i64 @rt_err(i64 %r815)
  store i64 %r816, ptr %t817
  store i64 110, ptr %t818
  %r819 = load i64, ptr %t818
  %r820 = call i64 @rt_err(i64 %r819)
  store i64 %r820, ptr %t821
  store i64 100, ptr %t822
  %r823 = load i64, ptr %t822
  %r824 = call i64 @rt_err(i64 %r823)
  store i64 %r824, ptr %t825
  store i64 101, ptr %t826
  %r827 = load i64, ptr %t826
  %r828 = call i64 @rt_err(i64 %r827)
  store i64 %r828, ptr %t829
  store i64 120, ptr %t830
  %r831 = load i64, ptr %t830
  %r832 = call i64 @rt_err(i64 %r831)
  store i64 %r832, ptr %t833
  store i64 32, ptr %t834
  %r835 = load i64, ptr %t834
  %r836 = call i64 @rt_err(i64 %r835)
  store i64 %r836, ptr %t837
  store i64 111, ptr %t838
  %r839 = load i64, ptr %t838
  %r840 = call i64 @rt_err(i64 %r839)
  store i64 %r840, ptr %t841
  store i64 117, ptr %t842
  %r843 = load i64, ptr %t842
  %r844 = call i64 @rt_err(i64 %r843)
  store i64 %r844, ptr %t845
  store i64 116, ptr %t846
  %r847 = load i64, ptr %t846
  %r848 = call i64 @rt_err(i64 %r847)
  store i64 %r848, ptr %t849
  store i64 32, ptr %t850
  %r851 = load i64, ptr %t850
  %r852 = call i64 @rt_err(i64 %r851)
  store i64 %r852, ptr %t853
  store i64 111, ptr %t854
  %r855 = load i64, ptr %t854
  %r856 = call i64 @rt_err(i64 %r855)
  store i64 %r856, ptr %t857
  store i64 102, ptr %t858
  %r859 = load i64, ptr %t858
  %r860 = call i64 @rt_err(i64 %r859)
  store i64 %r860, ptr %t861
  store i64 32, ptr %t862
  %r863 = load i64, ptr %t862
  %r864 = call i64 @rt_err(i64 %r863)
  store i64 %r864, ptr %t865
  store i64 98, ptr %t866
  %r867 = load i64, ptr %t866
  %r868 = call i64 @rt_err(i64 %r867)
  store i64 %r868, ptr %t869
  store i64 111, ptr %t870
  %r871 = load i64, ptr %t870
  %r872 = call i64 @rt_err(i64 %r871)
  store i64 %r872, ptr %t873
  store i64 117, ptr %t874
  %r875 = load i64, ptr %t874
  %r876 = call i64 @rt_err(i64 %r875)
  store i64 %r876, ptr %t877
  store i64 110, ptr %t878
  %r879 = load i64, ptr %t878
  %r880 = call i64 @rt_err(i64 %r879)
  store i64 %r880, ptr %t881
  store i64 100, ptr %t882
  %r883 = load i64, ptr %t882
  %r884 = call i64 @rt_err(i64 %r883)
  store i64 %r884, ptr %t885
  store i64 115, ptr %t886
  %r887 = load i64, ptr %t886
  %r888 = call i64 @rt_err(i64 %r887)
  store i64 %r888, ptr %t889
  store i64 58, ptr %t890
  %r891 = load i64, ptr %t890
  %r892 = call i64 @rt_err(i64 %r891)
  store i64 %r892, ptr %t893
  store i64 32, ptr %t894
  %r895 = load i64, ptr %t894
  %r896 = call i64 @rt_err(i64 %r895)
  store i64 %r896, ptr %t897
  store i64 116, ptr %t898
  %r899 = load i64, ptr %t898
  %r900 = call i64 @rt_err(i64 %r899)
  store i64 %r900, ptr %t901
  store i64 104, ptr %t902
  %r903 = load i64, ptr %t902
  %r904 = call i64 @rt_err(i64 %r903)
  store i64 %r904, ptr %t905
  store i64 101, ptr %t906
  %r907 = load i64, ptr %t906
  %r908 = call i64 @rt_err(i64 %r907)
  store i64 %r908, ptr %t909
  store i64 32, ptr %t910
  %r911 = load i64, ptr %t910
  %r912 = call i64 @rt_err(i64 %r911)
  store i64 %r912, ptr %t913
  store i64 108, ptr %t914
  %r915 = load i64, ptr %t914
  %r916 = call i64 @rt_err(i64 %r915)
  store i64 %r916, ptr %t917
  store i64 101, ptr %t918
  %r919 = load i64, ptr %t918
  %r920 = call i64 @rt_err(i64 %r919)
  store i64 %r920, ptr %t921
  store i64 110, ptr %t922
  %r923 = load i64, ptr %t922
  %r924 = call i64 @rt_err(i64 %r923)
  store i64 %r924, ptr %t925
  store i64 103, ptr %t926
  %r927 = load i64, ptr %t926
  %r928 = call i64 @rt_err(i64 %r927)
  store i64 %r928, ptr %t929
  store i64 116, ptr %t930
  %r931 = load i64, ptr %t930
  %r932 = call i64 @rt_err(i64 %r931)
  store i64 %r932, ptr %t933
  store i64 104, ptr %t934
  %r935 = load i64, ptr %t934
  %r936 = call i64 @rt_err(i64 %r935)
  store i64 %r936, ptr %t937
  store i64 32, ptr %t938
  %r939 = load i64, ptr %t938
  %r940 = call i64 @rt_err(i64 %r939)
  store i64 %r940, ptr %t941
  store i64 105, ptr %t942
  %r943 = load i64, ptr %t942
  %r944 = call i64 @rt_err(i64 %r943)
  store i64 %r944, ptr %t945
  store i64 115, ptr %t946
  %r947 = load i64, ptr %t946
  %r948 = call i64 @rt_err(i64 %r947)
  store i64 %r948, ptr %t949
  store i64 32, ptr %t950
  %r951 = load i64, ptr %t950
  %r952 = call i64 @rt_err(i64 %r951)
  store i64 %r952, ptr %t953
  ret i64 0
}
define i64 @rt_m_vec_index() {
entry:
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
  store i64 118, ptr %t954
  %r955 = load i64, ptr %t954
  %r956 = call i64 @rt_err(i64 %r955)
  store i64 %r956, ptr %t957
  store i64 101, ptr %t958
  %r959 = load i64, ptr %t958
  %r960 = call i64 @rt_err(i64 %r959)
  store i64 %r960, ptr %t961
  store i64 99, ptr %t962
  %r963 = load i64, ptr %t962
  %r964 = call i64 @rt_err(i64 %r963)
  store i64 %r964, ptr %t965
  store i64 32, ptr %t966
  %r967 = load i64, ptr %t966
  %r968 = call i64 @rt_err(i64 %r967)
  store i64 %r968, ptr %t969
  store i64 105, ptr %t970
  %r971 = load i64, ptr %t970
  %r972 = call i64 @rt_err(i64 %r971)
  store i64 %r972, ptr %t973
  store i64 110, ptr %t974
  %r975 = load i64, ptr %t974
  %r976 = call i64 @rt_err(i64 %r975)
  store i64 %r976, ptr %t977
  store i64 100, ptr %t978
  %r979 = load i64, ptr %t978
  %r980 = call i64 @rt_err(i64 %r979)
  store i64 %r980, ptr %t981
  store i64 101, ptr %t982
  %r983 = load i64, ptr %t982
  %r984 = call i64 @rt_err(i64 %r983)
  store i64 %r984, ptr %t985
  store i64 120, ptr %t986
  %r987 = load i64, ptr %t986
  %r988 = call i64 @rt_err(i64 %r987)
  store i64 %r988, ptr %t989
  store i64 32, ptr %t990
  %r991 = load i64, ptr %t990
  %r992 = call i64 @rt_err(i64 %r991)
  store i64 %r992, ptr %t993
  store i64 111, ptr %t994
  %r995 = load i64, ptr %t994
  %r996 = call i64 @rt_err(i64 %r995)
  store i64 %r996, ptr %t997
  store i64 117, ptr %t998
  %r999 = load i64, ptr %t998
  %r1000 = call i64 @rt_err(i64 %r999)
  store i64 %r1000, ptr %t1001
  store i64 116, ptr %t1002
  %r1003 = load i64, ptr %t1002
  %r1004 = call i64 @rt_err(i64 %r1003)
  store i64 %r1004, ptr %t1005
  store i64 32, ptr %t1006
  %r1007 = load i64, ptr %t1006
  %r1008 = call i64 @rt_err(i64 %r1007)
  store i64 %r1008, ptr %t1009
  store i64 111, ptr %t1010
  %r1011 = load i64, ptr %t1010
  %r1012 = call i64 @rt_err(i64 %r1011)
  store i64 %r1012, ptr %t1013
  store i64 102, ptr %t1014
  %r1015 = load i64, ptr %t1014
  %r1016 = call i64 @rt_err(i64 %r1015)
  store i64 %r1016, ptr %t1017
  store i64 32, ptr %t1018
  %r1019 = load i64, ptr %t1018
  %r1020 = call i64 @rt_err(i64 %r1019)
  store i64 %r1020, ptr %t1021
  store i64 114, ptr %t1022
  %r1023 = load i64, ptr %t1022
  %r1024 = call i64 @rt_err(i64 %r1023)
  store i64 %r1024, ptr %t1025
  store i64 97, ptr %t1026
  %r1027 = load i64, ptr %t1026
  %r1028 = call i64 @rt_err(i64 %r1027)
  store i64 %r1028, ptr %t1029
  store i64 110, ptr %t1030
  %r1031 = load i64, ptr %t1030
  %r1032 = call i64 @rt_err(i64 %r1031)
  store i64 %r1032, ptr %t1033
  store i64 103, ptr %t1034
  %r1035 = load i64, ptr %t1034
  %r1036 = call i64 @rt_err(i64 %r1035)
  store i64 %r1036, ptr %t1037
  store i64 101, ptr %t1038
  %r1039 = load i64, ptr %t1038
  %r1040 = call i64 @rt_err(i64 %r1039)
  store i64 %r1040, ptr %t1041
  ret i64 0
}
define i64 @rt_m_pop() {
entry:
  %t1042 = alloca i64
  %t1045 = alloca i64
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
  store i64 112, ptr %t1042
  %r1043 = load i64, ptr %t1042
  %r1044 = call i64 @rt_err(i64 %r1043)
  store i64 %r1044, ptr %t1045
  store i64 111, ptr %t1046
  %r1047 = load i64, ptr %t1046
  %r1048 = call i64 @rt_err(i64 %r1047)
  store i64 %r1048, ptr %t1049
  store i64 112, ptr %t1050
  %r1051 = load i64, ptr %t1050
  %r1052 = call i64 @rt_err(i64 %r1051)
  store i64 %r1052, ptr %t1053
  store i64 32, ptr %t1054
  %r1055 = load i64, ptr %t1054
  %r1056 = call i64 @rt_err(i64 %r1055)
  store i64 %r1056, ptr %t1057
  store i64 102, ptr %t1058
  %r1059 = load i64, ptr %t1058
  %r1060 = call i64 @rt_err(i64 %r1059)
  store i64 %r1060, ptr %t1061
  store i64 114, ptr %t1062
  %r1063 = load i64, ptr %t1062
  %r1064 = call i64 @rt_err(i64 %r1063)
  store i64 %r1064, ptr %t1065
  store i64 111, ptr %t1066
  %r1067 = load i64, ptr %t1066
  %r1068 = call i64 @rt_err(i64 %r1067)
  store i64 %r1068, ptr %t1069
  store i64 109, ptr %t1070
  %r1071 = load i64, ptr %t1070
  %r1072 = call i64 @rt_err(i64 %r1071)
  store i64 %r1072, ptr %t1073
  store i64 32, ptr %t1074
  %r1075 = load i64, ptr %t1074
  %r1076 = call i64 @rt_err(i64 %r1075)
  store i64 %r1076, ptr %t1077
  store i64 101, ptr %t1078
  %r1079 = load i64, ptr %t1078
  %r1080 = call i64 @rt_err(i64 %r1079)
  store i64 %r1080, ptr %t1081
  store i64 109, ptr %t1082
  %r1083 = load i64, ptr %t1082
  %r1084 = call i64 @rt_err(i64 %r1083)
  store i64 %r1084, ptr %t1085
  store i64 112, ptr %t1086
  %r1087 = load i64, ptr %t1086
  %r1088 = call i64 @rt_err(i64 %r1087)
  store i64 %r1088, ptr %t1089
  store i64 116, ptr %t1090
  %r1091 = load i64, ptr %t1090
  %r1092 = call i64 @rt_err(i64 %r1091)
  store i64 %r1092, ptr %t1093
  store i64 121, ptr %t1094
  %r1095 = load i64, ptr %t1094
  %r1096 = call i64 @rt_err(i64 %r1095)
  store i64 %r1096, ptr %t1097
  store i64 32, ptr %t1098
  %r1099 = load i64, ptr %t1098
  %r1100 = call i64 @rt_err(i64 %r1099)
  store i64 %r1100, ptr %t1101
  store i64 118, ptr %t1102
  %r1103 = load i64, ptr %t1102
  %r1104 = call i64 @rt_err(i64 %r1103)
  store i64 %r1104, ptr %t1105
  store i64 101, ptr %t1106
  %r1107 = load i64, ptr %t1106
  %r1108 = call i64 @rt_err(i64 %r1107)
  store i64 %r1108, ptr %t1109
  store i64 99, ptr %t1110
  %r1111 = load i64, ptr %t1110
  %r1112 = call i64 @rt_err(i64 %r1111)
  store i64 %r1112, ptr %t1113
  store i64 116, ptr %t1114
  %r1115 = load i64, ptr %t1114
  %r1116 = call i64 @rt_err(i64 %r1115)
  store i64 %r1116, ptr %t1117
  store i64 111, ptr %t1118
  %r1119 = load i64, ptr %t1118
  %r1120 = call i64 @rt_err(i64 %r1119)
  store i64 %r1120, ptr %t1121
  store i64 114, ptr %t1122
  %r1123 = load i64, ptr %t1122
  %r1124 = call i64 @rt_err(i64 %r1123)
  store i64 %r1124, ptr %t1125
  ret i64 0
}
define i64 @rt_m_slice() {
entry:
  %t1126 = alloca i64
  %t1129 = alloca i64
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
  store i64 115, ptr %t1126
  %r1127 = load i64, ptr %t1126
  %r1128 = call i64 @rt_err(i64 %r1127)
  store i64 %r1128, ptr %t1129
  store i64 108, ptr %t1130
  %r1131 = load i64, ptr %t1130
  %r1132 = call i64 @rt_err(i64 %r1131)
  store i64 %r1132, ptr %t1133
  store i64 105, ptr %t1134
  %r1135 = load i64, ptr %t1134
  %r1136 = call i64 @rt_err(i64 %r1135)
  store i64 %r1136, ptr %t1137
  store i64 99, ptr %t1138
  %r1139 = load i64, ptr %t1138
  %r1140 = call i64 @rt_err(i64 %r1139)
  store i64 %r1140, ptr %t1141
  store i64 101, ptr %t1142
  %r1143 = load i64, ptr %t1142
  %r1144 = call i64 @rt_err(i64 %r1143)
  store i64 %r1144, ptr %t1145
  store i64 32, ptr %t1146
  %r1147 = load i64, ptr %t1146
  %r1148 = call i64 @rt_err(i64 %r1147)
  store i64 %r1148, ptr %t1149
  store i64 111, ptr %t1150
  %r1151 = load i64, ptr %t1150
  %r1152 = call i64 @rt_err(i64 %r1151)
  store i64 %r1152, ptr %t1153
  store i64 117, ptr %t1154
  %r1155 = load i64, ptr %t1154
  %r1156 = call i64 @rt_err(i64 %r1155)
  store i64 %r1156, ptr %t1157
  store i64 116, ptr %t1158
  %r1159 = load i64, ptr %t1158
  %r1160 = call i64 @rt_err(i64 %r1159)
  store i64 %r1160, ptr %t1161
  store i64 32, ptr %t1162
  %r1163 = load i64, ptr %t1162
  %r1164 = call i64 @rt_err(i64 %r1163)
  store i64 %r1164, ptr %t1165
  store i64 111, ptr %t1166
  %r1167 = load i64, ptr %t1166
  %r1168 = call i64 @rt_err(i64 %r1167)
  store i64 %r1168, ptr %t1169
  store i64 102, ptr %t1170
  %r1171 = load i64, ptr %t1170
  %r1172 = call i64 @rt_err(i64 %r1171)
  store i64 %r1172, ptr %t1173
  store i64 32, ptr %t1174
  %r1175 = load i64, ptr %t1174
  %r1176 = call i64 @rt_err(i64 %r1175)
  store i64 %r1176, ptr %t1177
  store i64 98, ptr %t1178
  %r1179 = load i64, ptr %t1178
  %r1180 = call i64 @rt_err(i64 %r1179)
  store i64 %r1180, ptr %t1181
  store i64 111, ptr %t1182
  %r1183 = load i64, ptr %t1182
  %r1184 = call i64 @rt_err(i64 %r1183)
  store i64 %r1184, ptr %t1185
  store i64 117, ptr %t1186
  %r1187 = load i64, ptr %t1186
  %r1188 = call i64 @rt_err(i64 %r1187)
  store i64 %r1188, ptr %t1189
  store i64 110, ptr %t1190
  %r1191 = load i64, ptr %t1190
  %r1192 = call i64 @rt_err(i64 %r1191)
  store i64 %r1192, ptr %t1193
  store i64 100, ptr %t1194
  %r1195 = load i64, ptr %t1194
  %r1196 = call i64 @rt_err(i64 %r1195)
  store i64 %r1196, ptr %t1197
  store i64 115, ptr %t1198
  %r1199 = load i64, ptr %t1198
  %r1200 = call i64 @rt_err(i64 %r1199)
  store i64 %r1200, ptr %t1201
  ret i64 0
}
define i64 @rt_m_prefix() {
entry:
  %t1202 = alloca i64
  %t1205 = alloca i64
  %t1206 = alloca i64
  %t1211 = alloca i64
  %t1218 = alloca i64
  %t1220 = alloca i64
  %t1223 = alloca i64
  %t1214 = alloca i64
  %t1225 = alloca i64
  store i64 15, ptr %t1202
  %r1203 = load i64, ptr %t1202
  %r1204 = call i64 @rt_st(i64 %r1203)
  store i64 %r1204, ptr %t1205
  store i64 0, ptr %t1206
  %r1207 = load i64, ptr %t1205
  %r1208 = load i64, ptr %t1206
  %r1209 = icmp eq i64 %r1207, %r1208
  %r1210 = zext i1 %r1209 to i64
  store i64 %r1210, ptr %t1211
  %r1212 = load i64, ptr %t1211
  %r1213 = icmp ne i64 %r1212, 0
  store i64 zeroinitializer, ptr %t1214
  br i1 %r1213, label %L1215, label %L1217
L1215:
  store i64 15, ptr %t1218
  %r1219 = load i64, ptr %t1218
  store i64 1, ptr %t1220
  %r1221 = load i64, ptr %t1220
  %r1222 = call i64 @rt_set_st(i64 %r1219,i64 %r1221)
  store i64 %r1222, ptr %t1223
  call void @tr_panic_enter()
  store i64 0, ptr %t1214
  br label %L1217
L1217:
  %r1224 = call i64 @rt_m_prefix_text()
  store i64 %r1224, ptr %t1225
  ret i64 0
}
define i64 @rt_m_prefix_text() {
entry:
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
  store i64 116, ptr %t1226
  %r1227 = load i64, ptr %t1226
  %r1228 = call i64 @rt_err(i64 %r1227)
  store i64 %r1228, ptr %t1229
  store i64 114, ptr %t1230
  %r1231 = load i64, ptr %t1230
  %r1232 = call i64 @rt_err(i64 %r1231)
  store i64 %r1232, ptr %t1233
  store i64 97, ptr %t1234
  %r1235 = load i64, ptr %t1234
  %r1236 = call i64 @rt_err(i64 %r1235)
  store i64 %r1236, ptr %t1237
  store i64 105, ptr %t1238
  %r1239 = load i64, ptr %t1238
  %r1240 = call i64 @rt_err(i64 %r1239)
  store i64 %r1240, ptr %t1241
  store i64 110, ptr %t1242
  %r1243 = load i64, ptr %t1242
  %r1244 = call i64 @rt_err(i64 %r1243)
  store i64 %r1244, ptr %t1245
  store i64 58, ptr %t1246
  %r1247 = load i64, ptr %t1246
  %r1248 = call i64 @rt_err(i64 %r1247)
  store i64 %r1248, ptr %t1249
  store i64 32, ptr %t1250
  %r1251 = load i64, ptr %t1250
  %r1252 = call i64 @rt_err(i64 %r1251)
  store i64 %r1252, ptr %t1253
  store i64 112, ptr %t1254
  %r1255 = load i64, ptr %t1254
  %r1256 = call i64 @rt_err(i64 %r1255)
  store i64 %r1256, ptr %t1257
  store i64 97, ptr %t1258
  %r1259 = load i64, ptr %t1258
  %r1260 = call i64 @rt_err(i64 %r1259)
  store i64 %r1260, ptr %t1261
  store i64 110, ptr %t1262
  %r1263 = load i64, ptr %t1262
  %r1264 = call i64 @rt_err(i64 %r1263)
  store i64 %r1264, ptr %t1265
  store i64 105, ptr %t1266
  %r1267 = load i64, ptr %t1266
  %r1268 = call i64 @rt_err(i64 %r1267)
  store i64 %r1268, ptr %t1269
  store i64 99, ptr %t1270
  %r1271 = load i64, ptr %t1270
  %r1272 = call i64 @rt_err(i64 %r1271)
  store i64 %r1272, ptr %t1273
  store i64 58, ptr %t1274
  %r1275 = load i64, ptr %t1274
  %r1276 = call i64 @rt_err(i64 %r1275)
  store i64 %r1276, ptr %t1277
  store i64 32, ptr %t1278
  %r1279 = load i64, ptr %t1278
  %r1280 = call i64 @rt_err(i64 %r1279)
  store i64 %r1280, ptr %t1281
  ret i64 0
}
define i64 @rt_m_stats_a() {
entry:
  %t1282 = alloca i64
  %t1285 = alloca i64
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
  store i64 116, ptr %t1282
  %r1283 = load i64, ptr %t1282
  %r1284 = call i64 @rt_err(i64 %r1283)
  store i64 %r1284, ptr %t1285
  store i64 114, ptr %t1286
  %r1287 = load i64, ptr %t1286
  %r1288 = call i64 @rt_err(i64 %r1287)
  store i64 %r1288, ptr %t1289
  store i64 97, ptr %t1290
  %r1291 = load i64, ptr %t1290
  %r1292 = call i64 @rt_err(i64 %r1291)
  store i64 %r1292, ptr %t1293
  store i64 105, ptr %t1294
  %r1295 = load i64, ptr %t1294
  %r1296 = call i64 @rt_err(i64 %r1295)
  store i64 %r1296, ptr %t1297
  store i64 110, ptr %t1298
  %r1299 = load i64, ptr %t1298
  %r1300 = call i64 @rt_err(i64 %r1299)
  store i64 %r1300, ptr %t1301
  store i64 45, ptr %t1302
  %r1303 = load i64, ptr %t1302
  %r1304 = call i64 @rt_err(i64 %r1303)
  store i64 %r1304, ptr %t1305
  store i64 115, ptr %t1306
  %r1307 = load i64, ptr %t1306
  %r1308 = call i64 @rt_err(i64 %r1307)
  store i64 %r1308, ptr %t1309
  store i64 116, ptr %t1310
  %r1311 = load i64, ptr %t1310
  %r1312 = call i64 @rt_err(i64 %r1311)
  store i64 %r1312, ptr %t1313
  store i64 97, ptr %t1314
  %r1315 = load i64, ptr %t1314
  %r1316 = call i64 @rt_err(i64 %r1315)
  store i64 %r1316, ptr %t1317
  store i64 116, ptr %t1318
  %r1319 = load i64, ptr %t1318
  %r1320 = call i64 @rt_err(i64 %r1319)
  store i64 %r1320, ptr %t1321
  store i64 115, ptr %t1322
  %r1323 = load i64, ptr %t1322
  %r1324 = call i64 @rt_err(i64 %r1323)
  store i64 %r1324, ptr %t1325
  store i64 58, ptr %t1326
  %r1327 = load i64, ptr %t1326
  %r1328 = call i64 @rt_err(i64 %r1327)
  store i64 %r1328, ptr %t1329
  store i64 32, ptr %t1330
  %r1331 = load i64, ptr %t1330
  %r1332 = call i64 @rt_err(i64 %r1331)
  store i64 %r1332, ptr %t1333
  store i64 108, ptr %t1334
  %r1335 = load i64, ptr %t1334
  %r1336 = call i64 @rt_err(i64 %r1335)
  store i64 %r1336, ptr %t1337
  store i64 105, ptr %t1338
  %r1339 = load i64, ptr %t1338
  %r1340 = call i64 @rt_err(i64 %r1339)
  store i64 %r1340, ptr %t1341
  store i64 118, ptr %t1342
  %r1343 = load i64, ptr %t1342
  %r1344 = call i64 @rt_err(i64 %r1343)
  store i64 %r1344, ptr %t1345
  store i64 101, ptr %t1346
  %r1347 = load i64, ptr %t1346
  %r1348 = call i64 @rt_err(i64 %r1347)
  store i64 %r1348, ptr %t1349
  store i64 32, ptr %t1350
  %r1351 = load i64, ptr %t1350
  %r1352 = call i64 @rt_err(i64 %r1351)
  store i64 %r1352, ptr %t1353
  store i64 115, ptr %t1354
  %r1355 = load i64, ptr %t1354
  %r1356 = call i64 @rt_err(i64 %r1355)
  store i64 %r1356, ptr %t1357
  store i64 116, ptr %t1358
  %r1359 = load i64, ptr %t1358
  %r1360 = call i64 @rt_err(i64 %r1359)
  store i64 %r1360, ptr %t1361
  store i64 114, ptr %t1362
  %r1363 = load i64, ptr %t1362
  %r1364 = call i64 @rt_err(i64 %r1363)
  store i64 %r1364, ptr %t1365
  store i64 105, ptr %t1366
  %r1367 = load i64, ptr %t1366
  %r1368 = call i64 @rt_err(i64 %r1367)
  store i64 %r1368, ptr %t1369
  store i64 110, ptr %t1370
  %r1371 = load i64, ptr %t1370
  %r1372 = call i64 @rt_err(i64 %r1371)
  store i64 %r1372, ptr %t1373
  store i64 103, ptr %t1374
  %r1375 = load i64, ptr %t1374
  %r1376 = call i64 @rt_err(i64 %r1375)
  store i64 %r1376, ptr %t1377
  store i64 115, ptr %t1378
  %r1379 = load i64, ptr %t1378
  %r1380 = call i64 @rt_err(i64 %r1379)
  store i64 %r1380, ptr %t1381
  store i64 61, ptr %t1382
  %r1383 = load i64, ptr %t1382
  %r1384 = call i64 @rt_err(i64 %r1383)
  store i64 %r1384, ptr %t1385
  ret i64 0
}
define i64 @rt_m_stats_b() {
entry:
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
  store i64 32, ptr %t1386
  %r1387 = load i64, ptr %t1386
  %r1388 = call i64 @rt_err(i64 %r1387)
  store i64 %r1388, ptr %t1389
  store i64 118, ptr %t1390
  %r1391 = load i64, ptr %t1390
  %r1392 = call i64 @rt_err(i64 %r1391)
  store i64 %r1392, ptr %t1393
  store i64 101, ptr %t1394
  %r1395 = load i64, ptr %t1394
  %r1396 = call i64 @rt_err(i64 %r1395)
  store i64 %r1396, ptr %t1397
  store i64 99, ptr %t1398
  %r1399 = load i64, ptr %t1398
  %r1400 = call i64 @rt_err(i64 %r1399)
  store i64 %r1400, ptr %t1401
  store i64 115, ptr %t1402
  %r1403 = load i64, ptr %t1402
  %r1404 = call i64 @rt_err(i64 %r1403)
  store i64 %r1404, ptr %t1405
  store i64 61, ptr %t1406
  %r1407 = load i64, ptr %t1406
  %r1408 = call i64 @rt_err(i64 %r1407)
  store i64 %r1408, ptr %t1409
  ret i64 0
}
define i64 @rt_m_stats_c() {
entry:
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
  store i64 32, ptr %t1410
  %r1411 = load i64, ptr %t1410
  %r1412 = call i64 @rt_err(i64 %r1411)
  store i64 %r1412, ptr %t1413
  store i64 98, ptr %t1414
  %r1415 = load i64, ptr %t1414
  %r1416 = call i64 @rt_err(i64 %r1415)
  store i64 %r1416, ptr %t1417
  store i64 111, ptr %t1418
  %r1419 = load i64, ptr %t1418
  %r1420 = call i64 @rt_err(i64 %r1419)
  store i64 %r1420, ptr %t1421
  store i64 120, ptr %t1422
  %r1423 = load i64, ptr %t1422
  %r1424 = call i64 @rt_err(i64 %r1423)
  store i64 %r1424, ptr %t1425
  store i64 101, ptr %t1426
  %r1427 = load i64, ptr %t1426
  %r1428 = call i64 @rt_err(i64 %r1427)
  store i64 %r1428, ptr %t1429
  store i64 115, ptr %t1430
  %r1431 = load i64, ptr %t1430
  %r1432 = call i64 @rt_err(i64 %r1431)
  store i64 %r1432, ptr %t1433
  store i64 61, ptr %t1434
  %r1435 = load i64, ptr %t1434
  %r1436 = call i64 @rt_err(i64 %r1435)
  store i64 %r1436, ptr %t1437
  ret i64 0
}
define i64 @rt_m_stats_d() {
entry:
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
  %t1478 = alloca i64
  %t1481 = alloca i64
  %t1482 = alloca i64
  %t1485 = alloca i64
  %t1486 = alloca i64
  %t1489 = alloca i64
  %t1490 = alloca i64
  %t1493 = alloca i64
  store i64 32, ptr %t1438
  %r1439 = load i64, ptr %t1438
  %r1440 = call i64 @rt_err(i64 %r1439)
  store i64 %r1440, ptr %t1441
  store i64 104, ptr %t1442
  %r1443 = load i64, ptr %t1442
  %r1444 = call i64 @rt_err(i64 %r1443)
  store i64 %r1444, ptr %t1445
  store i64 105, ptr %t1446
  %r1447 = load i64, ptr %t1446
  %r1448 = call i64 @rt_err(i64 %r1447)
  store i64 %r1448, ptr %t1449
  store i64 103, ptr %t1450
  %r1451 = load i64, ptr %t1450
  %r1452 = call i64 @rt_err(i64 %r1451)
  store i64 %r1452, ptr %t1453
  store i64 104, ptr %t1454
  %r1455 = load i64, ptr %t1454
  %r1456 = call i64 @rt_err(i64 %r1455)
  store i64 %r1456, ptr %t1457
  store i64 32, ptr %t1458
  %r1459 = load i64, ptr %t1458
  %r1460 = call i64 @rt_err(i64 %r1459)
  store i64 %r1460, ptr %t1461
  store i64 115, ptr %t1462
  %r1463 = load i64, ptr %t1462
  %r1464 = call i64 @rt_err(i64 %r1463)
  store i64 %r1464, ptr %t1465
  store i64 116, ptr %t1466
  %r1467 = load i64, ptr %t1466
  %r1468 = call i64 @rt_err(i64 %r1467)
  store i64 %r1468, ptr %t1469
  store i64 114, ptr %t1470
  %r1471 = load i64, ptr %t1470
  %r1472 = call i64 @rt_err(i64 %r1471)
  store i64 %r1472, ptr %t1473
  store i64 105, ptr %t1474
  %r1475 = load i64, ptr %t1474
  %r1476 = call i64 @rt_err(i64 %r1475)
  store i64 %r1476, ptr %t1477
  store i64 110, ptr %t1478
  %r1479 = load i64, ptr %t1478
  %r1480 = call i64 @rt_err(i64 %r1479)
  store i64 %r1480, ptr %t1481
  store i64 103, ptr %t1482
  %r1483 = load i64, ptr %t1482
  %r1484 = call i64 @rt_err(i64 %r1483)
  store i64 %r1484, ptr %t1485
  store i64 115, ptr %t1486
  %r1487 = load i64, ptr %t1486
  %r1488 = call i64 @rt_err(i64 %r1487)
  store i64 %r1488, ptr %t1489
  store i64 61, ptr %t1490
  %r1491 = load i64, ptr %t1490
  %r1492 = call i64 @rt_err(i64 %r1491)
  store i64 %r1492, ptr %t1493
  ret i64 0
}
define i64 @rt_err_cstr(i64 %a57) {
entry:
  %t1494 = alloca i64
  %t1496 = alloca i64
  %t1498 = alloca i64
  %t1502 = alloca i64
  %t1505 = alloca i64
  %t1507 = alloca i64
  %t1509 = alloca i64
  %t1510 = alloca i64
  %t1515 = alloca i64
  %t1518 = alloca i64
  %t1524 = alloca i64
  %t1527 = alloca i64
  %t1528 = alloca i64
  %t1532 = alloca i64
  store i64 %a57, ptr %t1494
  %r1495 = load i64, ptr %t1494
  store i64 %r1495, ptr %t1496
  %r1497 = load i64, ptr %t1496
  store i64 %r1497, ptr %t1498
  br label %L1499
L1499:
  %r1501 = load i64, ptr %t1498
  store i64 %r1501, ptr %t1502
  %r1503 = load i64, ptr %t1502
  %r1504 = call i64 @rt_peek8(i64 %r1503)
  store i64 %r1504, ptr %t1505
  %r1506 = load i64, ptr %t1505
  store i64 %r1506, ptr %t1507
  %r1508 = load i64, ptr %t1507
  store i64 %r1508, ptr %t1509
  store i64 0, ptr %t1510
  %r1511 = load i64, ptr %t1509
  %r1512 = load i64, ptr %t1510
  %r1513 = icmp eq i64 %r1511, %r1512
  %r1514 = zext i1 %r1513 to i64
  store i64 %r1514, ptr %t1515
  %r1516 = load i64, ptr %t1515
  %r1517 = icmp ne i64 %r1516, 0
  store i64 zeroinitializer, ptr %t1518
  br i1 %r1517, label %L1519, label %L1521
L1519:
  br label %L1500
L1522:
  store i64 0, ptr %t1518
  br label %L1521
L1521:
  %r1523 = load i64, ptr %t1507
  store i64 %r1523, ptr %t1524
  %r1525 = load i64, ptr %t1524
  %r1526 = call i64 @rt_err(i64 %r1525)
  store i64 %r1526, ptr %t1527
  store i64 1, ptr %t1528
  %r1529 = load i64, ptr %t1498
  %r1530 = load i64, ptr %t1528
  %r1531 = call i64 @rt_wadd(i64 %r1529, i64 %r1530, i64 7)
  store i64 %r1531, ptr %t1532
  %r1533 = load i64, ptr %t1532
  store i64 %r1533, ptr %t1498
  br label %L1499
L1500:
  ret i64 0
}
define i64 @rt_err_int(i64 %a58) {
entry:
  %t1534 = alloca i64
  %t1536 = alloca i64
  %t1537 = alloca i64
  %t1542 = alloca i64
  %t1549 = alloca i64
  %t1552 = alloca i64
  %t1554 = alloca i64
  %t1555 = alloca i64
  %t1560 = alloca i64
  %t1568 = alloca i64
  %t1569 = alloca i64
  %t1573 = alloca i64
  %t1576 = alloca i64
  %t1563 = alloca i64
  %t1577 = alloca i64
  %t1579 = alloca i64
  %t1580 = alloca i64
  %t1584 = alloca i64
  %t1588 = alloca i64
  %t1591 = alloca i64
  %t1545 = alloca i64
  %t1594 = alloca i64
  %t1595 = alloca i64
  %t1600 = alloca i64
  %t1608 = alloca i64
  %t1609 = alloca i64
  %t1613 = alloca i64
  %t1616 = alloca i64
  %t1603 = alloca i64
  %t1617 = alloca i64
  %t1619 = alloca i64
  %t1620 = alloca i64
  %t1624 = alloca i64
  %t1628 = alloca i64
  %t1631 = alloca i64
  store i64 %a58, ptr %t1534
  %r1535 = load i64, ptr %t1534
  store i64 %r1535, ptr %t1536
  store i64 0, ptr %t1537
  %r1538 = load i64, ptr %t1536
  %r1539 = load i64, ptr %t1537
  %r1540 = icmp slt i64 %r1538, %r1539
  %r1541 = zext i1 %r1540 to i64
  store i64 %r1541, ptr %t1542
  %r1543 = load i64, ptr %t1542
  %r1544 = icmp ne i64 %r1543, 0
  store i64 zeroinitializer, ptr %t1545
  br i1 %r1544, label %L1546, label %L1548
L1546:
  store i64 45, ptr %t1549
  %r1550 = load i64, ptr %t1549
  %r1551 = call i64 @rt_err(i64 %r1550)
  store i64 %r1551, ptr %t1552
  %r1553 = load i64, ptr %t1534
  store i64 %r1553, ptr %t1554
  store i64 -10, ptr %t1555
  %r1556 = load i64, ptr %t1554
  %r1557 = load i64, ptr %t1555
  %r1558 = icmp sle i64 %r1556, %r1557
  %r1559 = zext i1 %r1558 to i64
  store i64 %r1559, ptr %t1560
  %r1561 = load i64, ptr %t1560
  %r1562 = icmp ne i64 %r1561, 0
  store i64 zeroinitializer, ptr %t1563
  br i1 %r1562, label %L1564, label %L1566
L1564:
  %r1567 = load i64, ptr %t1534
  store i64 %r1567, ptr %t1568
  store i64 10, ptr %t1569
  %r1570 = load i64, ptr %t1568
  %r1571 = load i64, ptr %t1569
  %r1572 = call i64 @rt_wquotient(i64 %r1570, i64 %r1571, i64 7)
  store i64 %r1572, ptr %t1573
  %r1574 = load i64, ptr %t1573
  %r1575 = call i64 @rt_err_digits_neg(i64 %r1574)
  store i64 %r1575, ptr %t1576
  store i64 0, ptr %t1563
  br label %L1566
L1566:
  store i64 48, ptr %t1577
  %r1578 = load i64, ptr %t1534
  store i64 %r1578, ptr %t1579
  store i64 10, ptr %t1580
  %r1581 = load i64, ptr %t1579
  %r1582 = load i64, ptr %t1580
  %r1583 = call i64 @rt_wremainder(i64 %r1581, i64 %r1582, i64 7)
  store i64 %r1583, ptr %t1584
  %r1585 = load i64, ptr %t1577
  %r1586 = load i64, ptr %t1584
  %r1587 = call i64 @rt_wsub(i64 %r1585, i64 %r1586, i64 7)
  store i64 %r1587, ptr %t1588
  %r1589 = load i64, ptr %t1588
  %r1590 = call i64 @rt_err(i64 %r1589)
  store i64 %r1590, ptr %t1591
  ret i64 0
L1592:
  store i64 0, ptr %t1545
  br label %L1548
L1548:
  %r1593 = load i64, ptr %t1534
  store i64 %r1593, ptr %t1594
  store i64 10, ptr %t1595
  %r1596 = load i64, ptr %t1594
  %r1597 = load i64, ptr %t1595
  %r1598 = icmp sge i64 %r1596, %r1597
  %r1599 = zext i1 %r1598 to i64
  store i64 %r1599, ptr %t1600
  %r1601 = load i64, ptr %t1600
  %r1602 = icmp ne i64 %r1601, 0
  store i64 zeroinitializer, ptr %t1603
  br i1 %r1602, label %L1604, label %L1606
L1604:
  %r1607 = load i64, ptr %t1534
  store i64 %r1607, ptr %t1608
  store i64 10, ptr %t1609
  %r1610 = load i64, ptr %t1608
  %r1611 = load i64, ptr %t1609
  %r1612 = call i64 @rt_wquotient(i64 %r1610, i64 %r1611, i64 7)
  store i64 %r1612, ptr %t1613
  %r1614 = load i64, ptr %t1613
  %r1615 = call i64 @rt_err_int(i64 %r1614)
  store i64 %r1615, ptr %t1616
  store i64 0, ptr %t1603
  br label %L1606
L1606:
  store i64 48, ptr %t1617
  %r1618 = load i64, ptr %t1534
  store i64 %r1618, ptr %t1619
  store i64 10, ptr %t1620
  %r1621 = load i64, ptr %t1619
  %r1622 = load i64, ptr %t1620
  %r1623 = call i64 @rt_wremainder(i64 %r1621, i64 %r1622, i64 7)
  store i64 %r1623, ptr %t1624
  %r1625 = load i64, ptr %t1617
  %r1626 = load i64, ptr %t1624
  %r1627 = call i64 @rt_wadd(i64 %r1625, i64 %r1626, i64 7)
  store i64 %r1627, ptr %t1628
  %r1629 = load i64, ptr %t1628
  %r1630 = call i64 @rt_err(i64 %r1629)
  store i64 %r1630, ptr %t1631
  ret i64 0
}
define i64 @rt_err_digits_neg(i64 %a59) {
entry:
  %t1632 = alloca i64
  %t1634 = alloca i64
  %t1635 = alloca i64
  %t1640 = alloca i64
  %t1648 = alloca i64
  %t1649 = alloca i64
  %t1653 = alloca i64
  %t1656 = alloca i64
  %t1643 = alloca i64
  %t1657 = alloca i64
  %t1659 = alloca i64
  %t1660 = alloca i64
  %t1664 = alloca i64
  %t1668 = alloca i64
  %t1671 = alloca i64
  store i64 %a59, ptr %t1632
  %r1633 = load i64, ptr %t1632
  store i64 %r1633, ptr %t1634
  store i64 -10, ptr %t1635
  %r1636 = load i64, ptr %t1634
  %r1637 = load i64, ptr %t1635
  %r1638 = icmp sle i64 %r1636, %r1637
  %r1639 = zext i1 %r1638 to i64
  store i64 %r1639, ptr %t1640
  %r1641 = load i64, ptr %t1640
  %r1642 = icmp ne i64 %r1641, 0
  store i64 zeroinitializer, ptr %t1643
  br i1 %r1642, label %L1644, label %L1646
L1644:
  %r1647 = load i64, ptr %t1632
  store i64 %r1647, ptr %t1648
  store i64 10, ptr %t1649
  %r1650 = load i64, ptr %t1648
  %r1651 = load i64, ptr %t1649
  %r1652 = call i64 @rt_wquotient(i64 %r1650, i64 %r1651, i64 7)
  store i64 %r1652, ptr %t1653
  %r1654 = load i64, ptr %t1653
  %r1655 = call i64 @rt_err_digits_neg(i64 %r1654)
  store i64 %r1655, ptr %t1656
  store i64 0, ptr %t1643
  br label %L1646
L1646:
  store i64 48, ptr %t1657
  %r1658 = load i64, ptr %t1632
  store i64 %r1658, ptr %t1659
  store i64 10, ptr %t1660
  %r1661 = load i64, ptr %t1659
  %r1662 = load i64, ptr %t1660
  %r1663 = call i64 @rt_wremainder(i64 %r1661, i64 %r1662, i64 7)
  store i64 %r1663, ptr %t1664
  %r1665 = load i64, ptr %t1657
  %r1666 = load i64, ptr %t1664
  %r1667 = call i64 @rt_wsub(i64 %r1665, i64 %r1666, i64 7)
  store i64 %r1667, ptr %t1668
  %r1669 = load i64, ptr %t1668
  %r1670 = call i64 @rt_err(i64 %r1669)
  store i64 %r1670, ptr %t1671
  ret i64 0
}
define i64 @rt_die() {
entry:
  %t1672 = alloca i64
  %t1675 = alloca i64
  %t1676 = alloca i64
  %t1679 = alloca i64
  %t1680 = alloca i64
  store i64 10, ptr %t1672
  %r1673 = load i64, ptr %t1672
  %r1674 = call i64 @rt_err(i64 %r1673)
  store i64 %r1674, ptr %t1675
  store i64 101, ptr %t1676
  %r1677 = load i64, ptr %t1676
  %r1678 = call i64 @rt_quit(i64 %r1677)
  store i64 %r1678, ptr %t1679
  store i64 0, ptr %t1680
  %r1681 = load i64, ptr %t1680
  ret i64 %r1681
}
define i64 @rt_panic_train(i64 %a60) {
entry:
  %t1682 = alloca i64
  %t1684 = alloca i64
  %t1686 = alloca i64
  %t1689 = alloca i64
  %t1691 = alloca i64
  store i64 %a60, ptr %t1682
  %r1683 = call i64 @rt_m_prefix()
  store i64 %r1683, ptr %t1684
  %r1685 = load i64, ptr %t1682
  store i64 %r1685, ptr %t1686
  %r1687 = load i64, ptr %t1686
  %r1688 = call i64 @rt_err_cstr(i64 %r1687)
  store i64 %r1688, ptr %t1689
  %r1690 = call i64 @rt_die()
  store i64 %r1690, ptr %t1691
  %r1692 = load i64, ptr %t1691
  ret i64 %r1692
}
define i64 @rt_demand(i64 %a61,i64 %a62) {
entry:
  %t1693 = alloca i64
  %t1694 = alloca i64
  %t1696 = alloca i64
  %t1697 = alloca i64
  %t1702 = alloca i64
  %t1709 = alloca i64
  %t1705 = alloca i64
  %t1713 = alloca i64
  %t1716 = alloca i64
  store i64 %a61, ptr %t1693
  store i64 %a62, ptr %t1694
  %r1695 = load i64, ptr %t1693
  store i64 %r1695, ptr %t1696
  store i64 0, ptr %t1697
  %r1698 = load i64, ptr %t1696
  %r1699 = load i64, ptr %t1697
  %r1700 = icmp ne i64 %r1698, %r1699
  %r1701 = zext i1 %r1700 to i64
  store i64 %r1701, ptr %t1702
  %r1703 = load i64, ptr %t1702
  %r1704 = icmp ne i64 %r1703, 0
  store i64 zeroinitializer, ptr %t1705
  br i1 %r1704, label %L1706, label %L1708
L1706:
  store i64 0, ptr %t1709
  %r1710 = load i64, ptr %t1709
  ret i64 %r1710
L1711:
  store i64 0, ptr %t1705
  br label %L1708
L1708:
  %r1712 = load i64, ptr %t1694
  store i64 %r1712, ptr %t1713
  %r1714 = load i64, ptr %t1713
  %r1715 = call i64 @rt_panic_train(i64 %r1714)
  store i64 %r1715, ptr %t1716
  %r1717 = load i64, ptr %t1716
  ret i64 %r1717
}
define i64 @rt_sv_fail() {
entry:
  %t1719 = alloca i64
  %t1721 = alloca i64
  %t1723 = alloca i64
  %r1718 = call i64 @rt_m_prefix()
  store i64 %r1718, ptr %t1719
  %r1720 = call i64 @rt_m_alloc()
  store i64 %r1720, ptr %t1721
  %r1722 = call i64 @rt_die()
  store i64 %r1722, ptr %t1723
  %r1724 = load i64, ptr %t1723
  ret i64 %r1724
}
define i64 @rt_max_word() {
entry:
  %t1725 = alloca i64
  store i64 9223372036854775807, ptr %t1725
  %r1726 = load i64, ptr %t1725
  ret i64 %r1726
}
define i64 @rt_grown_cap(i64 %a63,i64 %a64,i64 %a65) {
entry:
  %t1727 = alloca i64
  %t1728 = alloca i64
  %t1729 = alloca i64
  %t1731 = alloca i64
  %t1733 = alloca i64
  %t1735 = alloca i64
  %t1737 = alloca i64
  %t1742 = alloca i64
  %t1750 = alloca i64
  %t1745 = alloca i64
  %t1756 = alloca i64
  %t1758 = alloca i64
  %t1763 = alloca i64
  %t1767 = alloca i64
  %t1769 = alloca i64
  %t1770 = alloca i64
  %t1774 = alloca i64
  %t1779 = alloca i64
  %t1787 = alloca i64
  %t1782 = alloca i64
  %t1788 = alloca i64
  %t1792 = alloca i64
  %t1795 = alloca i64
  store i64 %a63, ptr %t1727
  store i64 %a64, ptr %t1728
  store i64 %a65, ptr %t1729
  %r1730 = load i64, ptr %t1727
  store i64 %r1730, ptr %t1731
  %r1732 = load i64, ptr %t1731
  store i64 %r1732, ptr %t1733
  %r1734 = load i64, ptr %t1733
  store i64 %r1734, ptr %t1735
  %r1736 = load i64, ptr %t1729
  store i64 %r1736, ptr %t1737
  %r1738 = load i64, ptr %t1735
  %r1739 = load i64, ptr %t1737
  %r1740 = icmp slt i64 %r1738, %r1739
  %r1741 = zext i1 %r1740 to i64
  store i64 %r1741, ptr %t1742
  %r1743 = load i64, ptr %t1742
  %r1744 = icmp ne i64 %r1743, 0
  store i64 zeroinitializer, ptr %t1745
  br i1 %r1744, label %L1746, label %L1748
L1746:
  %r1749 = load i64, ptr %t1729
  store i64 %r1749, ptr %t1750
  %r1751 = load i64, ptr %t1750
  store i64 %r1751, ptr %t1733
  store i64 0, ptr %t1745
  br label %L1748
L1748:
  br label %L1752
L1752:
  %r1755 = load i64, ptr %t1733
  store i64 %r1755, ptr %t1756
  %r1757 = load i64, ptr %t1728
  store i64 %r1757, ptr %t1758
  %r1759 = load i64, ptr %t1756
  %r1760 = load i64, ptr %t1758
  %r1761 = icmp slt i64 %r1759, %r1760
  %r1762 = zext i1 %r1761 to i64
  store i64 %r1762, ptr %t1763
  %r1764 = load i64, ptr %t1763
  %r1765 = icmp ne i64 %r1764, 0
  br i1 %r1765, label %L1753, label %L1754
L1753:
  %r1766 = load i64, ptr %t1733
  store i64 %r1766, ptr %t1767
  %r1768 = call i64 @rt_max_word()
  store i64 %r1768, ptr %t1769
  store i64 2, ptr %t1770
  %r1771 = load i64, ptr %t1769
  %r1772 = load i64, ptr %t1770
  %r1773 = call i64 @rt_wquotient(i64 %r1771, i64 %r1772, i64 7)
  store i64 %r1773, ptr %t1774
  %r1775 = load i64, ptr %t1767
  %r1776 = load i64, ptr %t1774
  %r1777 = icmp sgt i64 %r1775, %r1776
  %r1778 = zext i1 %r1777 to i64
  store i64 %r1778, ptr %t1779
  %r1780 = load i64, ptr %t1779
  %r1781 = icmp ne i64 %r1780, 0
  store i64 zeroinitializer, ptr %t1782
  br i1 %r1781, label %L1783, label %L1785
L1783:
  %r1786 = call i64 @rt_sv_fail()
  store i64 %r1786, ptr %t1787
  store i64 0, ptr %t1782
  br label %L1785
L1785:
  store i64 2, ptr %t1788
  %r1789 = load i64, ptr %t1733
  %r1790 = load i64, ptr %t1788
  %r1791 = call i64 @rt_wmul(i64 %r1789, i64 %r1790, i64 7)
  store i64 %r1791, ptr %t1792
  %r1793 = load i64, ptr %t1792
  store i64 %r1793, ptr %t1733
  br label %L1752
L1754:
  %r1794 = load i64, ptr %t1733
  store i64 %r1794, ptr %t1795
  %r1796 = load i64, ptr %t1795
  ret i64 %r1796
}
define i64 @rt_resize(i64 %a66,i64 %a67) {
entry:
  %t1797 = alloca i64
  %t1798 = alloca i64
  %t1800 = alloca i64
  %t1803 = alloca i64
  %t1808 = alloca i64
  %t1810 = alloca i64
  %t1812 = alloca i64
  %t1813 = alloca i64
  %t1818 = alloca i64
  %t1826 = alloca i64
  %t1821 = alloca i64
  %t1828 = alloca i64
  store i64 %a66, ptr %t1797
  store i64 %a67, ptr %t1798
  %r1799 = load i64, ptr %t1797
  store i64 %r1799, ptr %t1800
  %r1801 = load i64, ptr %t1800
  %r1802 = load i64, ptr %t1798
  store i64 %r1802, ptr %t1803
  %r1804 = load i64, ptr %t1803
  %r1805 = load i64, ptr %t1800
  %r1806 = load i64, ptr %t1803
  %r1807 = call i64 @realloc(i64 %r1805, i64 %r1806)
  store i64 %r1807, ptr %t1808
  %r1809 = load i64, ptr %t1808
  store i64 %r1809, ptr %t1810
  %r1811 = load i64, ptr %t1810
  store i64 %r1811, ptr %t1812
  store i64 0, ptr %t1813
  %r1814 = load i64, ptr %t1812
  %r1815 = load i64, ptr %t1813
  %r1816 = icmp eq i64 %r1814, %r1815
  %r1817 = zext i1 %r1816 to i64
  store i64 %r1817, ptr %t1818
  %r1819 = load i64, ptr %t1818
  %r1820 = icmp ne i64 %r1819, 0
  store i64 zeroinitializer, ptr %t1821
  br i1 %r1820, label %L1822, label %L1824
L1822:
  %r1825 = call i64 @rt_sv_fail()
  store i64 %r1825, ptr %t1826
  store i64 0, ptr %t1821
  br label %L1824
L1824:
  %r1827 = load i64, ptr %t1810
  store i64 %r1827, ptr %t1828
  %r1829 = load i64, ptr %t1828
  ret i64 %r1829
}
define i64 @rt_s_slot(i64 %a68) {
entry:
  %t1830 = alloca i64
  %t1831 = alloca i64
  %t1834 = alloca i64
  %t1836 = alloca i64
  %t1837 = alloca i64
  %t1841 = alloca i64
  %t1845 = alloca i64
  store i64 %a68, ptr %t1830
  store i64 0, ptr %t1831
  %r1832 = load i64, ptr %t1831
  %r1833 = call i64 @rt_st(i64 %r1832)
  store i64 %r1833, ptr %t1834
  %r1835 = load i64, ptr %t1830
  store i64 %r1835, ptr %t1836
  store i64 24, ptr %t1837
  %r1838 = load i64, ptr %t1836
  %r1839 = load i64, ptr %t1837
  %r1840 = call i64 @rt_wmul(i64 %r1838, i64 %r1839, i64 7)
  store i64 %r1840, ptr %t1841
  %r1842 = load i64, ptr %t1834
  %r1843 = load i64, ptr %t1841
  %r1844 = call i64 @rt_wadd(i64 %r1842, i64 %r1843, i64 7)
  store i64 %r1844, ptr %t1845
  %r1846 = load i64, ptr %t1845
  ret i64 %r1846
}
define i64 @rt_sv_handle() {
entry:
  %t1847 = alloca i64
  %t1849 = alloca i64
  %t1852 = alloca i64
  %t1853 = alloca i64
  %t1857 = alloca i64
  %t1860 = alloca i64
  %t1861 = alloca i64
  %t1864 = alloca i64
  %t1865 = alloca i64
  %t1869 = alloca i64
  %t1871 = alloca i64
  %t1873 = alloca i64
  %t1874 = alloca i64
  %t1879 = alloca i64
  %t1887 = alloca i64
  %t1890 = alloca i64
  %t1892 = alloca i64
  %t1893 = alloca i64
  %t1896 = alloca i64
  %t1899 = alloca i64
  %t1900 = alloca i64
  %t1904 = alloca i64
  %t1907 = alloca i64
  %t1909 = alloca i64
  %t1911 = alloca i64
  %t1914 = alloca i64
  %t1916 = alloca i64
  %t1917 = alloca i64
  %t1921 = alloca i64
  %t1923 = alloca i64
  %t1926 = alloca i64
  %t1928 = alloca i64
  %t1929 = alloca i64
  %t1933 = alloca i64
  %t1935 = alloca i64
  %t1938 = alloca i64
  %t1940 = alloca i64
  %t1882 = alloca i64
  %t1943 = alloca i64
  %t1946 = alloca i64
  %t1947 = alloca i64
  %t1950 = alloca i64
  %t1955 = alloca i64
  %t1962 = alloca i64
  %t1965 = alloca i64
  %t1966 = alloca i64
  %t1970 = alloca i64
  %t1972 = alloca i64
  %t1973 = alloca i64
  %t1976 = alloca i64
  %t1977 = alloca i64
  %t1982 = alloca i64
  %t1989 = alloca i64
  %t1985 = alloca i64
  %t1992 = alloca i64
  %t1994 = alloca i64
  %t1995 = alloca i64
  %t1999 = alloca i64
  %t2004 = alloca i64
  %t2012 = alloca i64
  %t2007 = alloca i64
  %t2013 = alloca i64
  %t2015 = alloca i64
  %t2018 = alloca i64
  %t2021 = alloca i64
  %t2022 = alloca i64
  %t2026 = alloca i64
  %t2029 = alloca i64
  %t2032 = alloca i64
  %t2033 = alloca i64
  %t2036 = alloca i64
  %t2039 = alloca i64
  %t1958 = alloca i64
  %t2040 = alloca i64
  %t2043 = alloca i64
  %t2045 = alloca i64
  %t2047 = alloca i64
  %t2050 = alloca i64
  %t2052 = alloca i64
  %t2054 = alloca i64
  %t2056 = alloca i64
  %t2059 = alloca i64
  %t2061 = alloca i64
  %t2062 = alloca i64
  %t2066 = alloca i64
  %t2068 = alloca i64
  %t2071 = alloca i64
  %t2073 = alloca i64
  %t2074 = alloca i64
  %t2078 = alloca i64
  %t2080 = alloca i64
  %t2083 = alloca i64
  %t2084 = alloca i64
  %t2087 = alloca i64
  %t2088 = alloca i64
  %t2092 = alloca i64
  %t2095 = alloca i64
  %t2097 = alloca i64
  store i64 4, ptr %t1847
  %r1848 = load i64, ptr %t1847
  store i64 4, ptr %t1849
  %r1850 = load i64, ptr %t1849
  %r1851 = call i64 @rt_st(i64 %r1850)
  store i64 %r1851, ptr %t1852
  store i64 1, ptr %t1853
  %r1854 = load i64, ptr %t1852
  %r1855 = load i64, ptr %t1853
  %r1856 = call i64 @rt_wadd(i64 %r1854, i64 %r1855, i64 7)
  store i64 %r1856, ptr %t1857
  %r1858 = load i64, ptr %t1857
  %r1859 = call i64 @rt_set_st(i64 %r1848,i64 %r1858)
  store i64 %r1859, ptr %t1860
  store i64 3, ptr %t1861
  %r1862 = load i64, ptr %t1861
  %r1863 = call i64 @rt_st(i64 %r1862)
  store i64 %r1863, ptr %t1864
  store i64 1, ptr %t1865
  %r1866 = load i64, ptr %t1864
  %r1867 = load i64, ptr %t1865
  %r1868 = call i64 @rt_wsub(i64 %r1866, i64 %r1867, i64 7)
  store i64 %r1868, ptr %t1869
  %r1870 = load i64, ptr %t1869
  store i64 %r1870, ptr %t1871
  %r1872 = load i64, ptr %t1871
  store i64 %r1872, ptr %t1873
  store i64 0, ptr %t1874
  %r1875 = load i64, ptr %t1873
  %r1876 = load i64, ptr %t1874
  %r1877 = icmp sge i64 %r1875, %r1876
  %r1878 = zext i1 %r1877 to i64
  store i64 %r1878, ptr %t1879
  %r1880 = load i64, ptr %t1879
  %r1881 = icmp ne i64 %r1880, 0
  store i64 zeroinitializer, ptr %t1882
  br i1 %r1881, label %L1883, label %L1885
L1883:
  %r1886 = load i64, ptr %t1871
  store i64 %r1886, ptr %t1887
  %r1888 = load i64, ptr %t1887
  %r1889 = call i64 @rt_s_slot(i64 %r1888)
  store i64 %r1889, ptr %t1890
  %r1891 = load i64, ptr %t1890
  store i64 %r1891, ptr %t1892
  store i64 3, ptr %t1893
  %r1894 = load i64, ptr %t1893
  %r1895 = load i64, ptr %t1892
  store i64 %r1895, ptr %t1896
  %r1897 = load i64, ptr %t1896
  %r1898 = call i64 @rt_peek(i64 %r1897)
  store i64 %r1898, ptr %t1899
  store i64 1, ptr %t1900
  %r1901 = load i64, ptr %t1899
  %r1902 = load i64, ptr %t1900
  %r1903 = call i64 @rt_wadd(i64 %r1901, i64 %r1902, i64 7)
  store i64 %r1903, ptr %t1904
  %r1905 = load i64, ptr %t1904
  %r1906 = call i64 @rt_set_st(i64 %r1894,i64 %r1905)
  store i64 %r1906, ptr %t1907
  %r1908 = load i64, ptr %t1892
  store i64 %r1908, ptr %t1909
  %r1910 = load i64, ptr %t1909
  store i64 0, ptr %t1911
  %r1912 = load i64, ptr %t1911
  %r1913 = call i64 @rt_poke(i64 %r1910,i64 %r1912)
  store i64 %r1913, ptr %t1914
  %r1915 = load i64, ptr %t1892
  store i64 %r1915, ptr %t1916
  store i64 8, ptr %t1917
  %r1918 = load i64, ptr %t1916
  %r1919 = load i64, ptr %t1917
  %r1920 = call i64 @rt_wadd(i64 %r1918, i64 %r1919, i64 7)
  store i64 %r1920, ptr %t1921
  %r1922 = load i64, ptr %t1921
  store i64 0, ptr %t1923
  %r1924 = load i64, ptr %t1923
  %r1925 = call i64 @rt_poke(i64 %r1922,i64 %r1924)
  store i64 %r1925, ptr %t1926
  %r1927 = load i64, ptr %t1892
  store i64 %r1927, ptr %t1928
  store i64 16, ptr %t1929
  %r1930 = load i64, ptr %t1928
  %r1931 = load i64, ptr %t1929
  %r1932 = call i64 @rt_wadd(i64 %r1930, i64 %r1931, i64 7)
  store i64 %r1932, ptr %t1933
  %r1934 = load i64, ptr %t1933
  store i64 0, ptr %t1935
  %r1936 = load i64, ptr %t1935
  %r1937 = call i64 @rt_poke(i64 %r1934,i64 %r1936)
  store i64 %r1937, ptr %t1938
  %r1939 = load i64, ptr %t1871
  store i64 %r1939, ptr %t1940
  %r1941 = load i64, ptr %t1940
  ret i64 %r1941
L1942:
  store i64 0, ptr %t1882
  br label %L1885
L1885:
  store i64 1, ptr %t1943
  %r1944 = load i64, ptr %t1943
  %r1945 = call i64 @rt_st(i64 %r1944)
  store i64 %r1945, ptr %t1946
  store i64 2, ptr %t1947
  %r1948 = load i64, ptr %t1947
  %r1949 = call i64 @rt_st(i64 %r1948)
  store i64 %r1949, ptr %t1950
  %r1951 = load i64, ptr %t1946
  %r1952 = load i64, ptr %t1950
  %r1953 = icmp eq i64 %r1951, %r1952
  %r1954 = zext i1 %r1953 to i64
  store i64 %r1954, ptr %t1955
  %r1956 = load i64, ptr %t1955
  %r1957 = icmp ne i64 %r1956, 0
  store i64 zeroinitializer, ptr %t1958
  br i1 %r1957, label %L1959, label %L1961
L1959:
  store i64 2, ptr %t1962
  %r1963 = load i64, ptr %t1962
  %r1964 = call i64 @rt_st(i64 %r1963)
  store i64 %r1964, ptr %t1965
  store i64 2, ptr %t1966
  %r1967 = load i64, ptr %t1965
  %r1968 = load i64, ptr %t1966
  %r1969 = call i64 @rt_wmul(i64 %r1967, i64 %r1968, i64 7)
  store i64 %r1969, ptr %t1970
  %r1971 = load i64, ptr %t1970
  store i64 %r1971, ptr %t1972
  store i64 2, ptr %t1973
  %r1974 = load i64, ptr %t1973
  %r1975 = call i64 @rt_st(i64 %r1974)
  store i64 %r1975, ptr %t1976
  store i64 16, ptr %t1977
  %r1978 = load i64, ptr %t1976
  %r1979 = load i64, ptr %t1977
  %r1980 = icmp slt i64 %r1978, %r1979
  %r1981 = zext i1 %r1980 to i64
  store i64 %r1981, ptr %t1982
  %r1983 = load i64, ptr %t1982
  %r1984 = icmp ne i64 %r1983, 0
  store i64 zeroinitializer, ptr %t1985
  br i1 %r1984, label %L1986, label %L1988
L1986:
  store i64 16, ptr %t1989
  %r1990 = load i64, ptr %t1989
  store i64 %r1990, ptr %t1972
  store i64 0, ptr %t1985
  br label %L1988
L1988:
  %r1991 = load i64, ptr %t1972
  store i64 %r1991, ptr %t1992
  %r1993 = call i64 @rt_max_word()
  store i64 %r1993, ptr %t1994
  store i64 24, ptr %t1995
  %r1996 = load i64, ptr %t1994
  %r1997 = load i64, ptr %t1995
  %r1998 = call i64 @rt_wquotient(i64 %r1996, i64 %r1997, i64 7)
  store i64 %r1998, ptr %t1999
  %r2000 = load i64, ptr %t1992
  %r2001 = load i64, ptr %t1999
  %r2002 = icmp sgt i64 %r2000, %r2001
  %r2003 = zext i1 %r2002 to i64
  store i64 %r2003, ptr %t2004
  %r2005 = load i64, ptr %t2004
  %r2006 = icmp ne i64 %r2005, 0
  store i64 zeroinitializer, ptr %t2007
  br i1 %r2006, label %L2008, label %L2010
L2008:
  %r2011 = call i64 @rt_sv_fail()
  store i64 %r2011, ptr %t2012
  store i64 0, ptr %t2007
  br label %L2010
L2010:
  store i64 0, ptr %t2013
  %r2014 = load i64, ptr %t2013
  store i64 0, ptr %t2015
  %r2016 = load i64, ptr %t2015
  %r2017 = call i64 @rt_st(i64 %r2016)
  store i64 %r2017, ptr %t2018
  %r2019 = load i64, ptr %t2018
  %r2020 = load i64, ptr %t1972
  store i64 %r2020, ptr %t2021
  store i64 24, ptr %t2022
  %r2023 = load i64, ptr %t2021
  %r2024 = load i64, ptr %t2022
  %r2025 = call i64 @rt_wmul(i64 %r2023, i64 %r2024, i64 7)
  store i64 %r2025, ptr %t2026
  %r2027 = load i64, ptr %t2026
  %r2028 = call i64 @rt_resize(i64 %r2019,i64 %r2027)
  store i64 %r2028, ptr %t2029
  %r2030 = load i64, ptr %t2029
  %r2031 = call i64 @rt_set_st(i64 %r2014,i64 %r2030)
  store i64 %r2031, ptr %t2032
  store i64 2, ptr %t2033
  %r2034 = load i64, ptr %t2033
  %r2035 = load i64, ptr %t1972
  store i64 %r2035, ptr %t2036
  %r2037 = load i64, ptr %t2036
  %r2038 = call i64 @rt_set_st(i64 %r2034,i64 %r2037)
  store i64 %r2038, ptr %t2039
  store i64 0, ptr %t1958
  br label %L1961
L1961:
  store i64 1, ptr %t2040
  %r2041 = load i64, ptr %t2040
  %r2042 = call i64 @rt_st(i64 %r2041)
  store i64 %r2042, ptr %t2043
  %r2044 = load i64, ptr %t2043
  store i64 %r2044, ptr %t2045
  %r2046 = load i64, ptr %t2045
  store i64 %r2046, ptr %t2047
  %r2048 = load i64, ptr %t2047
  %r2049 = call i64 @rt_s_slot(i64 %r2048)
  store i64 %r2049, ptr %t2050
  %r2051 = load i64, ptr %t2050
  store i64 %r2051, ptr %t2052
  %r2053 = load i64, ptr %t2052
  store i64 %r2053, ptr %t2054
  %r2055 = load i64, ptr %t2054
  store i64 0, ptr %t2056
  %r2057 = load i64, ptr %t2056
  %r2058 = call i64 @rt_poke(i64 %r2055,i64 %r2057)
  store i64 %r2058, ptr %t2059
  %r2060 = load i64, ptr %t2052
  store i64 %r2060, ptr %t2061
  store i64 8, ptr %t2062
  %r2063 = load i64, ptr %t2061
  %r2064 = load i64, ptr %t2062
  %r2065 = call i64 @rt_wadd(i64 %r2063, i64 %r2064, i64 7)
  store i64 %r2065, ptr %t2066
  %r2067 = load i64, ptr %t2066
  store i64 0, ptr %t2068
  %r2069 = load i64, ptr %t2068
  %r2070 = call i64 @rt_poke(i64 %r2067,i64 %r2069)
  store i64 %r2070, ptr %t2071
  %r2072 = load i64, ptr %t2052
  store i64 %r2072, ptr %t2073
  store i64 16, ptr %t2074
  %r2075 = load i64, ptr %t2073
  %r2076 = load i64, ptr %t2074
  %r2077 = call i64 @rt_wadd(i64 %r2075, i64 %r2076, i64 7)
  store i64 %r2077, ptr %t2078
  %r2079 = load i64, ptr %t2078
  store i64 0, ptr %t2080
  %r2081 = load i64, ptr %t2080
  %r2082 = call i64 @rt_poke(i64 %r2079,i64 %r2081)
  store i64 %r2082, ptr %t2083
  store i64 1, ptr %t2084
  %r2085 = load i64, ptr %t2084
  %r2086 = load i64, ptr %t2045
  store i64 %r2086, ptr %t2087
  store i64 1, ptr %t2088
  %r2089 = load i64, ptr %t2087
  %r2090 = load i64, ptr %t2088
  %r2091 = call i64 @rt_wadd(i64 %r2089, i64 %r2090, i64 7)
  store i64 %r2091, ptr %t2092
  %r2093 = load i64, ptr %t2092
  %r2094 = call i64 @rt_set_st(i64 %r2085,i64 %r2093)
  store i64 %r2094, ptr %t2095
  %r2096 = load i64, ptr %t2045
  store i64 %r2096, ptr %t2097
  %r2098 = load i64, ptr %t2097
  ret i64 %r2098
}
define i64 @rt_sv_obj(i64 %a69) {
entry:
  %t2099 = alloca i64
  %t2101 = alloca i64
  %t2102 = alloca i64
  %t2107 = alloca i64
  %t2109 = alloca i64
  %t2115 = alloca i64
  %t2116 = alloca i64
  %t2119 = alloca i64
  %t2124 = alloca i64
  %t2133 = alloca i64
  %t2135 = alloca i64
  %t2137 = alloca i64
  %t2128 = alloca i64
  %t2139 = alloca i64
  %t2142 = alloca i64
  %t2144 = alloca i64
  %t2146 = alloca i64
  %t2147 = alloca i64
  %t2151 = alloca i64
  %t2154 = alloca i64
  %t2155 = alloca i64
  %t2160 = alloca i64
  %t2168 = alloca i64
  %t2170 = alloca i64
  %t2172 = alloca i64
  %t2163 = alloca i64
  %t2174 = alloca i64
  store i64 %a69, ptr %t2099
  %r2100 = load i64, ptr %t2099
  store i64 %r2100, ptr %t2101
  store i64 0, ptr %t2102
  %r2103 = load i64, ptr %t2101
  %r2104 = load i64, ptr %t2102
  %r2105 = icmp slt i64 %r2103, %r2104
  %r2106 = zext i1 %r2105 to i64
  store i64 %r2106, ptr %t2107
  %r2108 = load i64, ptr %t2107
  store i64 %r2108, ptr %t2109
  %r2110 = load i64, ptr %t2109
  %r2111 = icmp ne i64 %r2110, 0
  br i1 %r2111, label %L2113, label %L2112
L2112:
  %r2114 = load i64, ptr %t2099
  store i64 %r2114, ptr %t2115
  store i64 1, ptr %t2116
  %r2117 = load i64, ptr %t2116
  %r2118 = call i64 @rt_st(i64 %r2117)
  store i64 %r2118, ptr %t2119
  %r2120 = load i64, ptr %t2115
  %r2121 = load i64, ptr %t2119
  %r2122 = icmp sge i64 %r2120, %r2121
  %r2123 = zext i1 %r2122 to i64
  store i64 %r2123, ptr %t2124
  %r2125 = load i64, ptr %t2124
  store i64 %r2125, ptr %t2109
  br label %L2113
L2113:
  %r2126 = load i64, ptr %t2109
  %r2127 = icmp ne i64 %r2126, 0
  store i64 zeroinitializer, ptr %t2128
  br i1 %r2127, label %L2129, label %L2131
L2129:
  %r2132 = call i64 @rt_m_prefix()
  store i64 %r2132, ptr %t2133
  %r2134 = call i64 @rt_m_str_range()
  store i64 %r2134, ptr %t2135
  %r2136 = call i64 @rt_die()
  store i64 %r2136, ptr %t2137
  store i64 0, ptr %t2128
  br label %L2131
L2131:
  %r2138 = load i64, ptr %t2099
  store i64 %r2138, ptr %t2139
  %r2140 = load i64, ptr %t2139
  %r2141 = call i64 @rt_s_slot(i64 %r2140)
  store i64 %r2141, ptr %t2142
  %r2143 = load i64, ptr %t2142
  store i64 %r2143, ptr %t2144
  %r2145 = load i64, ptr %t2144
  store i64 %r2145, ptr %t2146
  store i64 8, ptr %t2147
  %r2148 = load i64, ptr %t2146
  %r2149 = load i64, ptr %t2147
  %r2150 = call i64 @rt_wadd(i64 %r2148, i64 %r2149, i64 7)
  store i64 %r2150, ptr %t2151
  %r2152 = load i64, ptr %t2151
  %r2153 = call i64 @rt_peek(i64 %r2152)
  store i64 %r2153, ptr %t2154
  store i64 -1, ptr %t2155
  %r2156 = load i64, ptr %t2154
  %r2157 = load i64, ptr %t2155
  %r2158 = icmp eq i64 %r2156, %r2157
  %r2159 = zext i1 %r2158 to i64
  store i64 %r2159, ptr %t2160
  %r2161 = load i64, ptr %t2160
  %r2162 = icmp ne i64 %r2161, 0
  store i64 zeroinitializer, ptr %t2163
  br i1 %r2162, label %L2164, label %L2166
L2164:
  %r2167 = call i64 @rt_m_prefix()
  store i64 %r2167, ptr %t2168
  %r2169 = call i64 @rt_m_str_freed()
  store i64 %r2169, ptr %t2170
  %r2171 = call i64 @rt_die()
  store i64 %r2171, ptr %t2172
  store i64 0, ptr %t2163
  br label %L2166
L2166:
  %r2173 = load i64, ptr %t2144
  store i64 %r2173, ptr %t2174
  %r2175 = load i64, ptr %t2174
  ret i64 %r2175
}
define i64 @rt_s_reserve(i64 %a70,i64 %a71) {
entry:
  %t2176 = alloca i64
  %t2177 = alloca i64
  %t2179 = alloca i64
  %t2181 = alloca i64
  %t2182 = alloca i64
  %t2186 = alloca i64
  %t2189 = alloca i64
  %t2194 = alloca i64
  %t2202 = alloca i64
  %t2203 = alloca i64
  %t2207 = alloca i64
  %t2210 = alloca i64
  %t2213 = alloca i64
  %t2215 = alloca i64
  %t2218 = alloca i64
  %t2220 = alloca i64
  %t2222 = alloca i64
  %t2223 = alloca i64
  %t2227 = alloca i64
  %t2230 = alloca i64
  %t2231 = alloca i64
  %t2235 = alloca i64
  %t2238 = alloca i64
  %t2241 = alloca i64
  %t2244 = alloca i64
  %t2247 = alloca i64
  %t2249 = alloca i64
  %t2250 = alloca i64
  %t2254 = alloca i64
  %t2257 = alloca i64
  %t2260 = alloca i64
  %t2197 = alloca i64
  store i64 %a70, ptr %t2176
  store i64 %a71, ptr %t2177
  %r2178 = load i64, ptr %t2177
  store i64 %r2178, ptr %t2179
  %r2180 = load i64, ptr %t2176
  store i64 %r2180, ptr %t2181
  store i64 8, ptr %t2182
  %r2183 = load i64, ptr %t2181
  %r2184 = load i64, ptr %t2182
  %r2185 = call i64 @rt_wadd(i64 %r2183, i64 %r2184, i64 7)
  store i64 %r2185, ptr %t2186
  %r2187 = load i64, ptr %t2186
  %r2188 = call i64 @rt_peek(i64 %r2187)
  store i64 %r2188, ptr %t2189
  %r2190 = load i64, ptr %t2179
  %r2191 = load i64, ptr %t2189
  %r2192 = icmp sgt i64 %r2190, %r2191
  %r2193 = zext i1 %r2192 to i64
  store i64 %r2193, ptr %t2194
  %r2195 = load i64, ptr %t2194
  %r2196 = icmp ne i64 %r2195, 0
  store i64 zeroinitializer, ptr %t2197
  br i1 %r2196, label %L2198, label %L2200
L2198:
  %r2201 = load i64, ptr %t2176
  store i64 %r2201, ptr %t2202
  store i64 8, ptr %t2203
  %r2204 = load i64, ptr %t2202
  %r2205 = load i64, ptr %t2203
  %r2206 = call i64 @rt_wadd(i64 %r2204, i64 %r2205, i64 7)
  store i64 %r2206, ptr %t2207
  %r2208 = load i64, ptr %t2207
  %r2209 = call i64 @rt_peek(i64 %r2208)
  store i64 %r2209, ptr %t2210
  %r2211 = load i64, ptr %t2210
  %r2212 = load i64, ptr %t2177
  store i64 %r2212, ptr %t2213
  %r2214 = load i64, ptr %t2213
  store i64 16, ptr %t2215
  %r2216 = load i64, ptr %t2215
  %r2217 = call i64 @rt_grown_cap(i64 %r2211,i64 %r2214,i64 %r2216)
  store i64 %r2217, ptr %t2218
  %r2219 = load i64, ptr %t2218
  store i64 %r2219, ptr %t2220
  %r2221 = load i64, ptr %t2176
  store i64 %r2221, ptr %t2222
  store i64 16, ptr %t2223
  %r2224 = load i64, ptr %t2222
  %r2225 = load i64, ptr %t2223
  %r2226 = call i64 @rt_wadd(i64 %r2224, i64 %r2225, i64 7)
  store i64 %r2226, ptr %t2227
  %r2228 = load i64, ptr %t2227
  %r2229 = load i64, ptr %t2176
  store i64 %r2229, ptr %t2230
  store i64 16, ptr %t2231
  %r2232 = load i64, ptr %t2230
  %r2233 = load i64, ptr %t2231
  %r2234 = call i64 @rt_wadd(i64 %r2232, i64 %r2233, i64 7)
  store i64 %r2234, ptr %t2235
  %r2236 = load i64, ptr %t2235
  %r2237 = call i64 @rt_peek(i64 %r2236)
  store i64 %r2237, ptr %t2238
  %r2239 = load i64, ptr %t2238
  %r2240 = load i64, ptr %t2220
  store i64 %r2240, ptr %t2241
  %r2242 = load i64, ptr %t2241
  %r2243 = call i64 @rt_resize(i64 %r2239,i64 %r2242)
  store i64 %r2243, ptr %t2244
  %r2245 = load i64, ptr %t2244
  %r2246 = call i64 @rt_poke(i64 %r2228,i64 %r2245)
  store i64 %r2246, ptr %t2247
  %r2248 = load i64, ptr %t2176
  store i64 %r2248, ptr %t2249
  store i64 8, ptr %t2250
  %r2251 = load i64, ptr %t2249
  %r2252 = load i64, ptr %t2250
  %r2253 = call i64 @rt_wadd(i64 %r2251, i64 %r2252, i64 7)
  store i64 %r2253, ptr %t2254
  %r2255 = load i64, ptr %t2254
  %r2256 = load i64, ptr %t2220
  store i64 %r2256, ptr %t2257
  %r2258 = load i64, ptr %t2257
  %r2259 = call i64 @rt_poke(i64 %r2255,i64 %r2258)
  store i64 %r2259, ptr %t2260
  store i64 0, ptr %t2197
  br label %L2200
L2200:
  %r2261 = load i64, ptr %t2197
  ret i64 %r2261
}
define i64 @rt_str_free(i64 %a72) {
entry:
  %t2262 = alloca i64
  %t2264 = alloca i64
  %t2265 = alloca i64
  %t2270 = alloca i64
  %t2277 = alloca i64
  %t2273 = alloca i64
  %t2281 = alloca i64
  %t2284 = alloca i64
  %t2286 = alloca i64
  %t2288 = alloca i64
  %t2289 = alloca i64
  %t2293 = alloca i64
  %t2296 = alloca i64
  %t2300 = alloca i64
  %t2301 = alloca i64
  %t2305 = alloca i64
  %t2307 = alloca i64
  %t2310 = alloca i64
  %t2312 = alloca i64
  %t2313 = alloca i64
  %t2317 = alloca i64
  %t2319 = alloca i64
  %t2322 = alloca i64
  %t2324 = alloca i64
  %t2326 = alloca i64
  %t2329 = alloca i64
  %t2330 = alloca i64
  %t2334 = alloca i64
  %t2337 = alloca i64
  %t2338 = alloca i64
  %t2341 = alloca i64
  %t2342 = alloca i64
  %t2346 = alloca i64
  %t2349 = alloca i64
  %t2350 = alloca i64
  %t2352 = alloca i64
  %t2355 = alloca i64
  %t2356 = alloca i64
  %t2360 = alloca i64
  %t2363 = alloca i64
  %t2364 = alloca i64
  store i64 %a72, ptr %t2262
  %r2263 = load i64, ptr %t2262
  store i64 %r2263, ptr %t2264
  store i64 -1, ptr %t2265
  %r2266 = load i64, ptr %t2264
  %r2267 = load i64, ptr %t2265
  %r2268 = icmp eq i64 %r2266, %r2267
  %r2269 = zext i1 %r2268 to i64
  store i64 %r2269, ptr %t2270
  %r2271 = load i64, ptr %t2270
  %r2272 = icmp ne i64 %r2271, 0
  store i64 zeroinitializer, ptr %t2273
  br i1 %r2272, label %L2274, label %L2276
L2274:
  store i64 0, ptr %t2277
  %r2278 = load i64, ptr %t2277
  ret i64 %r2278
L2279:
  store i64 0, ptr %t2273
  br label %L2276
L2276:
  %r2280 = load i64, ptr %t2262
  store i64 %r2280, ptr %t2281
  %r2282 = load i64, ptr %t2281
  %r2283 = call i64 @rt_sv_obj(i64 %r2282)
  store i64 %r2283, ptr %t2284
  %r2285 = load i64, ptr %t2284
  store i64 %r2285, ptr %t2286
  %r2287 = load i64, ptr %t2286
  store i64 %r2287, ptr %t2288
  store i64 16, ptr %t2289
  %r2290 = load i64, ptr %t2288
  %r2291 = load i64, ptr %t2289
  %r2292 = call i64 @rt_wadd(i64 %r2290, i64 %r2291, i64 7)
  store i64 %r2292, ptr %t2293
  %r2294 = load i64, ptr %t2293
  %r2295 = call i64 @rt_peek(i64 %r2294)
  store i64 %r2295, ptr %t2296
  %r2297 = load i64, ptr %t2296
  %r2298 = load i64, ptr %t2296
  call void @free(i64 %r2298)
  %r2299 = load i64, ptr %t2286
  store i64 %r2299, ptr %t2300
  store i64 16, ptr %t2301
  %r2302 = load i64, ptr %t2300
  %r2303 = load i64, ptr %t2301
  %r2304 = call i64 @rt_wadd(i64 %r2302, i64 %r2303, i64 7)
  store i64 %r2304, ptr %t2305
  %r2306 = load i64, ptr %t2305
  store i64 0, ptr %t2307
  %r2308 = load i64, ptr %t2307
  %r2309 = call i64 @rt_poke(i64 %r2306,i64 %r2308)
  store i64 %r2309, ptr %t2310
  %r2311 = load i64, ptr %t2286
  store i64 %r2311, ptr %t2312
  store i64 8, ptr %t2313
  %r2314 = load i64, ptr %t2312
  %r2315 = load i64, ptr %t2313
  %r2316 = call i64 @rt_wadd(i64 %r2314, i64 %r2315, i64 7)
  store i64 %r2316, ptr %t2317
  %r2318 = load i64, ptr %t2317
  store i64 -1, ptr %t2319
  %r2320 = load i64, ptr %t2319
  %r2321 = call i64 @rt_poke(i64 %r2318,i64 %r2320)
  store i64 %r2321, ptr %t2322
  %r2323 = load i64, ptr %t2286
  store i64 %r2323, ptr %t2324
  %r2325 = load i64, ptr %t2324
  store i64 3, ptr %t2326
  %r2327 = load i64, ptr %t2326
  %r2328 = call i64 @rt_st(i64 %r2327)
  store i64 %r2328, ptr %t2329
  store i64 1, ptr %t2330
  %r2331 = load i64, ptr %t2329
  %r2332 = load i64, ptr %t2330
  %r2333 = call i64 @rt_wsub(i64 %r2331, i64 %r2332, i64 7)
  store i64 %r2333, ptr %t2334
  %r2335 = load i64, ptr %t2334
  %r2336 = call i64 @rt_poke(i64 %r2325,i64 %r2335)
  store i64 %r2336, ptr %t2337
  store i64 3, ptr %t2338
  %r2339 = load i64, ptr %t2338
  %r2340 = load i64, ptr %t2262
  store i64 %r2340, ptr %t2341
  store i64 1, ptr %t2342
  %r2343 = load i64, ptr %t2341
  %r2344 = load i64, ptr %t2342
  %r2345 = call i64 @rt_wadd(i64 %r2343, i64 %r2344, i64 7)
  store i64 %r2345, ptr %t2346
  %r2347 = load i64, ptr %t2346
  %r2348 = call i64 @rt_set_st(i64 %r2339,i64 %r2347)
  store i64 %r2348, ptr %t2349
  store i64 4, ptr %t2350
  %r2351 = load i64, ptr %t2350
  store i64 4, ptr %t2352
  %r2353 = load i64, ptr %t2352
  %r2354 = call i64 @rt_st(i64 %r2353)
  store i64 %r2354, ptr %t2355
  store i64 1, ptr %t2356
  %r2357 = load i64, ptr %t2355
  %r2358 = load i64, ptr %t2356
  %r2359 = call i64 @rt_wsub(i64 %r2357, i64 %r2358, i64 7)
  store i64 %r2359, ptr %t2360
  %r2361 = load i64, ptr %t2360
  %r2362 = call i64 @rt_set_st(i64 %r2351,i64 %r2361)
  store i64 %r2362, ptr %t2363
  store i64 0, ptr %t2364
  %r2365 = load i64, ptr %t2364
  ret i64 %r2365
}
define i64 @rt_str_new() {
entry:
  %t2367 = alloca i64
  %r2366 = call i64 @rt_sv_handle()
  store i64 %r2366, ptr %t2367
  %r2368 = load i64, ptr %t2367
  ret i64 %r2368
}
define i64 @rt_str_copy(i64 %a73) {
entry:
  %t2369 = alloca i64
  %t2371 = alloca i64
  %t2374 = alloca i64
  %t2377 = alloca i64
  %t2379 = alloca i64
  %t2381 = alloca i64
  %t2383 = alloca i64
  %t2385 = alloca i64
  %t2386 = alloca i64
  %t2391 = alloca i64
  %t2399 = alloca i64
  %t2402 = alloca i64
  %t2404 = alloca i64
  %t2406 = alloca i64
  %t2409 = alloca i64
  %t2412 = alloca i64
  %t2414 = alloca i64
  %t2415 = alloca i64
  %t2419 = alloca i64
  %t2422 = alloca i64
  %t2425 = alloca i64
  %t2428 = alloca i64
  %t2429 = alloca i64
  %t2433 = alloca i64
  %t2436 = alloca i64
  %t2439 = alloca i64
  %t2445 = alloca i64
  %t2447 = alloca i64
  %t2450 = alloca i64
  %t2453 = alloca i64
  %t2394 = alloca i64
  %t2455 = alloca i64
  store i64 %a73, ptr %t2369
  %r2370 = load i64, ptr %t2369
  store i64 %r2370, ptr %t2371
  %r2372 = load i64, ptr %t2371
  %r2373 = call i64 @rt_sv_obj(i64 %r2372)
  store i64 %r2373, ptr %t2374
  %r2375 = load i64, ptr %t2374
  %r2376 = call i64 @rt_peek(i64 %r2375)
  store i64 %r2376, ptr %t2377
  %r2378 = load i64, ptr %t2377
  store i64 %r2378, ptr %t2379
  %r2380 = call i64 @rt_sv_handle()
  store i64 %r2380, ptr %t2381
  %r2382 = load i64, ptr %t2381
  store i64 %r2382, ptr %t2383
  %r2384 = load i64, ptr %t2379
  store i64 %r2384, ptr %t2385
  store i64 0, ptr %t2386
  %r2387 = load i64, ptr %t2385
  %r2388 = load i64, ptr %t2386
  %r2389 = icmp sgt i64 %r2387, %r2388
  %r2390 = zext i1 %r2389 to i64
  store i64 %r2390, ptr %t2391
  %r2392 = load i64, ptr %t2391
  %r2393 = icmp ne i64 %r2392, 0
  store i64 zeroinitializer, ptr %t2394
  br i1 %r2393, label %L2395, label %L2397
L2395:
  %r2398 = load i64, ptr %t2383
  store i64 %r2398, ptr %t2399
  %r2400 = load i64, ptr %t2399
  %r2401 = call i64 @rt_sv_obj(i64 %r2400)
  store i64 %r2401, ptr %t2402
  %r2403 = load i64, ptr %t2402
  store i64 %r2403, ptr %t2404
  %r2405 = load i64, ptr %t2404
  store i64 %r2405, ptr %t2406
  %r2407 = load i64, ptr %t2406
  %r2408 = load i64, ptr %t2379
  store i64 %r2408, ptr %t2409
  %r2410 = load i64, ptr %t2409
  %r2411 = call i64 @rt_s_reserve(i64 %r2407,i64 %r2410)
  store i64 %r2411, ptr %t2412
  %r2413 = load i64, ptr %t2404
  store i64 %r2413, ptr %t2414
  store i64 16, ptr %t2415
  %r2416 = load i64, ptr %t2414
  %r2417 = load i64, ptr %t2415
  %r2418 = call i64 @rt_wadd(i64 %r2416, i64 %r2417, i64 7)
  store i64 %r2418, ptr %t2419
  %r2420 = load i64, ptr %t2419
  %r2421 = call i64 @rt_peek(i64 %r2420)
  store i64 %r2421, ptr %t2422
  %r2423 = load i64, ptr %t2422
  %r2424 = load i64, ptr %t2369
  store i64 %r2424, ptr %t2425
  %r2426 = load i64, ptr %t2425
  %r2427 = call i64 @rt_sv_obj(i64 %r2426)
  store i64 %r2427, ptr %t2428
  store i64 16, ptr %t2429
  %r2430 = load i64, ptr %t2428
  %r2431 = load i64, ptr %t2429
  %r2432 = call i64 @rt_wadd(i64 %r2430, i64 %r2431, i64 7)
  store i64 %r2432, ptr %t2433
  %r2434 = load i64, ptr %t2433
  %r2435 = call i64 @rt_peek(i64 %r2434)
  store i64 %r2435, ptr %t2436
  %r2437 = load i64, ptr %t2436
  %r2438 = load i64, ptr %t2379
  store i64 %r2438, ptr %t2439
  %r2440 = load i64, ptr %t2439
  %r2441 = load i64, ptr %t2422
  %r2442 = load i64, ptr %t2436
  %r2443 = load i64, ptr %t2439
  %r2444 = call i64 @memcpy(i64 %r2441, i64 %r2442, i64 %r2443)
  store i64 %r2444, ptr %t2445
  %r2446 = load i64, ptr %t2404
  store i64 %r2446, ptr %t2447
  %r2448 = load i64, ptr %t2447
  %r2449 = load i64, ptr %t2379
  store i64 %r2449, ptr %t2450
  %r2451 = load i64, ptr %t2450
  %r2452 = call i64 @rt_poke(i64 %r2448,i64 %r2451)
  store i64 %r2452, ptr %t2453
  store i64 0, ptr %t2394
  br label %L2397
L2397:
  %r2454 = load i64, ptr %t2383
  store i64 %r2454, ptr %t2455
  %r2456 = load i64, ptr %t2455
  ret i64 %r2456
}
define i64 @rt_str_push_byte(i64 %a74,i64 %a75) {
entry:
  %t2457 = alloca i64
  %t2458 = alloca i64
  %t2460 = alloca i64
  %t2463 = alloca i64
  %t2465 = alloca i64
  %t2467 = alloca i64
  %t2470 = alloca i64
  %t2472 = alloca i64
  %t2474 = alloca i64
  %t2477 = alloca i64
  %t2478 = alloca i64
  %t2482 = alloca i64
  %t2485 = alloca i64
  %t2487 = alloca i64
  %t2488 = alloca i64
  %t2492 = alloca i64
  %t2495 = alloca i64
  %t2497 = alloca i64
  %t2501 = alloca i64
  %t2504 = alloca i64
  %t2507 = alloca i64
  %t2509 = alloca i64
  %t2512 = alloca i64
  %t2513 = alloca i64
  %t2517 = alloca i64
  %t2520 = alloca i64
  %t2521 = alloca i64
  store i64 %a74, ptr %t2457
  store i64 %a75, ptr %t2458
  %r2459 = load i64, ptr %t2457
  store i64 %r2459, ptr %t2460
  %r2461 = load i64, ptr %t2460
  %r2462 = call i64 @rt_sv_obj(i64 %r2461)
  store i64 %r2462, ptr %t2463
  %r2464 = load i64, ptr %t2463
  store i64 %r2464, ptr %t2465
  %r2466 = load i64, ptr %t2465
  store i64 %r2466, ptr %t2467
  %r2468 = load i64, ptr %t2467
  %r2469 = call i64 @rt_peek(i64 %r2468)
  store i64 %r2469, ptr %t2470
  %r2471 = load i64, ptr %t2470
  store i64 %r2471, ptr %t2472
  %r2473 = load i64, ptr %t2465
  store i64 %r2473, ptr %t2474
  %r2475 = load i64, ptr %t2474
  %r2476 = load i64, ptr %t2472
  store i64 %r2476, ptr %t2477
  store i64 1, ptr %t2478
  %r2479 = load i64, ptr %t2477
  %r2480 = load i64, ptr %t2478
  %r2481 = call i64 @rt_wadd(i64 %r2479, i64 %r2480, i64 7)
  store i64 %r2481, ptr %t2482
  %r2483 = load i64, ptr %t2482
  %r2484 = call i64 @rt_s_reserve(i64 %r2475,i64 %r2483)
  store i64 %r2484, ptr %t2485
  %r2486 = load i64, ptr %t2465
  store i64 %r2486, ptr %t2487
  store i64 16, ptr %t2488
  %r2489 = load i64, ptr %t2487
  %r2490 = load i64, ptr %t2488
  %r2491 = call i64 @rt_wadd(i64 %r2489, i64 %r2490, i64 7)
  store i64 %r2491, ptr %t2492
  %r2493 = load i64, ptr %t2492
  %r2494 = call i64 @rt_peek(i64 %r2493)
  store i64 %r2494, ptr %t2495
  %r2496 = load i64, ptr %t2472
  store i64 %r2496, ptr %t2497
  %r2498 = load i64, ptr %t2495
  %r2499 = load i64, ptr %t2497
  %r2500 = call i64 @rt_wadd(i64 %r2498, i64 %r2499, i64 7)
  store i64 %r2500, ptr %t2501
  %r2502 = load i64, ptr %t2501
  %r2503 = load i64, ptr %t2458
  store i64 %r2503, ptr %t2504
  %r2505 = load i64, ptr %t2504
  %r2506 = call i64 @rt_poke8(i64 %r2502,i64 %r2505)
  store i64 %r2506, ptr %t2507
  %r2508 = load i64, ptr %t2465
  store i64 %r2508, ptr %t2509
  %r2510 = load i64, ptr %t2509
  %r2511 = load i64, ptr %t2472
  store i64 %r2511, ptr %t2512
  store i64 1, ptr %t2513
  %r2514 = load i64, ptr %t2512
  %r2515 = load i64, ptr %t2513
  %r2516 = call i64 @rt_wadd(i64 %r2514, i64 %r2515, i64 7)
  store i64 %r2516, ptr %t2517
  %r2518 = load i64, ptr %t2517
  %r2519 = call i64 @rt_poke(i64 %r2510,i64 %r2518)
  store i64 %r2519, ptr %t2520
  store i64 0, ptr %t2521
  %r2522 = load i64, ptr %t2521
  ret i64 %r2522
}
define i64 @rt_str_push_char(i64 %a76,i64 %a77) {
entry:
  %t2523 = alloca i64
  %t2524 = alloca i64
  %t2526 = alloca i64
  %t2527 = alloca i64
  %t2532 = alloca i64
  %t2540 = alloca i64
  %t2543 = alloca i64
  %t2546 = alloca i64
  %t2548 = alloca i64
  %t2549 = alloca i64
  %t2554 = alloca i64
  %t2562 = alloca i64
  %t2564 = alloca i64
  %t2566 = alloca i64
  %t2567 = alloca i64
  %t2571 = alloca i64
  %t2575 = alloca i64
  %t2578 = alloca i64
  %t2580 = alloca i64
  %t2582 = alloca i64
  %t2584 = alloca i64
  %t2585 = alloca i64
  %t2589 = alloca i64
  %t2593 = alloca i64
  %t2596 = alloca i64
  %t2598 = alloca i64
  %t2599 = alloca i64
  %t2604 = alloca i64
  %t2612 = alloca i64
  %t2614 = alloca i64
  %t2616 = alloca i64
  %t2617 = alloca i64
  %t2621 = alloca i64
  %t2625 = alloca i64
  %t2628 = alloca i64
  %t2630 = alloca i64
  %t2632 = alloca i64
  %t2634 = alloca i64
  %t2635 = alloca i64
  %t2639 = alloca i64
  %t2640 = alloca i64
  %t2644 = alloca i64
  %t2648 = alloca i64
  %t2651 = alloca i64
  %t2653 = alloca i64
  %t2655 = alloca i64
  %t2657 = alloca i64
  %t2658 = alloca i64
  %t2662 = alloca i64
  %t2666 = alloca i64
  %t2669 = alloca i64
  %t2671 = alloca i64
  %t2673 = alloca i64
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
  %t2699 = alloca i64
  %t2703 = alloca i64
  %t2707 = alloca i64
  %t2710 = alloca i64
  %t2712 = alloca i64
  %t2714 = alloca i64
  %t2716 = alloca i64
  %t2717 = alloca i64
  %t2721 = alloca i64
  %t2722 = alloca i64
  %t2726 = alloca i64
  %t2730 = alloca i64
  %t2733 = alloca i64
  %t2735 = alloca i64
  %t2737 = alloca i64
  %t2739 = alloca i64
  %t2740 = alloca i64
  %t2744 = alloca i64
  %t2748 = alloca i64
  %t2751 = alloca i64
  %t2607 = alloca i64
  %t2557 = alloca i64
  %t2535 = alloca i64
  %t2754 = alloca i64
  store i64 %a76, ptr %t2523
  store i64 %a77, ptr %t2524
  %r2525 = load i64, ptr %t2524
  store i64 %r2525, ptr %t2526
  store i64 128, ptr %t2527
  %r2528 = load i64, ptr %t2526
  %r2529 = load i64, ptr %t2527
  %r2530 = icmp slt i64 %r2528, %r2529
  %r2531 = zext i1 %r2530 to i64
  store i64 %r2531, ptr %t2532
  %r2533 = load i64, ptr %t2532
  %r2534 = icmp ne i64 %r2533, 0
  store i64 zeroinitializer, ptr %t2535
  br i1 %r2534, label %L2536, label %L2537
L2536:
  %r2539 = load i64, ptr %t2523
  store i64 %r2539, ptr %t2540
  %r2541 = load i64, ptr %t2540
  %r2542 = load i64, ptr %t2524
  store i64 %r2542, ptr %t2543
  %r2544 = load i64, ptr %t2543
  %r2545 = call i64 @rt_str_push_byte(i64 %r2541,i64 %r2544)
  store i64 %r2545, ptr %t2546
  store i64 0, ptr %t2535
  br label %L2538
L2537:
  %r2547 = load i64, ptr %t2524
  store i64 %r2547, ptr %t2548
  store i64 2048, ptr %t2549
  %r2550 = load i64, ptr %t2548
  %r2551 = load i64, ptr %t2549
  %r2552 = icmp slt i64 %r2550, %r2551
  %r2553 = zext i1 %r2552 to i64
  store i64 %r2553, ptr %t2554
  %r2555 = load i64, ptr %t2554
  %r2556 = icmp ne i64 %r2555, 0
  store i64 zeroinitializer, ptr %t2557
  br i1 %r2556, label %L2558, label %L2559
L2558:
  %r2561 = load i64, ptr %t2523
  store i64 %r2561, ptr %t2562
  %r2563 = load i64, ptr %t2562
  store i64 192, ptr %t2564
  %r2565 = load i64, ptr %t2524
  store i64 %r2565, ptr %t2566
  store i64 64, ptr %t2567
  %r2568 = load i64, ptr %t2566
  %r2569 = load i64, ptr %t2567
  %r2570 = call i64 @rt_wquotient(i64 %r2568, i64 %r2569, i64 7)
  store i64 %r2570, ptr %t2571
  %r2572 = load i64, ptr %t2564
  %r2573 = load i64, ptr %t2571
  %r2574 = call i64 @rt_wadd(i64 %r2572, i64 %r2573, i64 7)
  store i64 %r2574, ptr %t2575
  %r2576 = load i64, ptr %t2575
  %r2577 = call i64 @rt_str_push_byte(i64 %r2563,i64 %r2576)
  store i64 %r2577, ptr %t2578
  %r2579 = load i64, ptr %t2523
  store i64 %r2579, ptr %t2580
  %r2581 = load i64, ptr %t2580
  store i64 128, ptr %t2582
  %r2583 = load i64, ptr %t2524
  store i64 %r2583, ptr %t2584
  store i64 64, ptr %t2585
  %r2586 = load i64, ptr %t2584
  %r2587 = load i64, ptr %t2585
  %r2588 = call i64 @rt_wremainder(i64 %r2586, i64 %r2587, i64 7)
  store i64 %r2588, ptr %t2589
  %r2590 = load i64, ptr %t2582
  %r2591 = load i64, ptr %t2589
  %r2592 = call i64 @rt_wadd(i64 %r2590, i64 %r2591, i64 7)
  store i64 %r2592, ptr %t2593
  %r2594 = load i64, ptr %t2593
  %r2595 = call i64 @rt_str_push_byte(i64 %r2581,i64 %r2594)
  store i64 %r2595, ptr %t2596
  store i64 0, ptr %t2557
  br label %L2560
L2559:
  %r2597 = load i64, ptr %t2524
  store i64 %r2597, ptr %t2598
  store i64 65536, ptr %t2599
  %r2600 = load i64, ptr %t2598
  %r2601 = load i64, ptr %t2599
  %r2602 = icmp slt i64 %r2600, %r2601
  %r2603 = zext i1 %r2602 to i64
  store i64 %r2603, ptr %t2604
  %r2605 = load i64, ptr %t2604
  %r2606 = icmp ne i64 %r2605, 0
  store i64 zeroinitializer, ptr %t2607
  br i1 %r2606, label %L2608, label %L2609
L2608:
  %r2611 = load i64, ptr %t2523
  store i64 %r2611, ptr %t2612
  %r2613 = load i64, ptr %t2612
  store i64 224, ptr %t2614
  %r2615 = load i64, ptr %t2524
  store i64 %r2615, ptr %t2616
  store i64 4096, ptr %t2617
  %r2618 = load i64, ptr %t2616
  %r2619 = load i64, ptr %t2617
  %r2620 = call i64 @rt_wquotient(i64 %r2618, i64 %r2619, i64 7)
  store i64 %r2620, ptr %t2621
  %r2622 = load i64, ptr %t2614
  %r2623 = load i64, ptr %t2621
  %r2624 = call i64 @rt_wadd(i64 %r2622, i64 %r2623, i64 7)
  store i64 %r2624, ptr %t2625
  %r2626 = load i64, ptr %t2625
  %r2627 = call i64 @rt_str_push_byte(i64 %r2613,i64 %r2626)
  store i64 %r2627, ptr %t2628
  %r2629 = load i64, ptr %t2523
  store i64 %r2629, ptr %t2630
  %r2631 = load i64, ptr %t2630
  store i64 128, ptr %t2632
  %r2633 = load i64, ptr %t2524
  store i64 %r2633, ptr %t2634
  store i64 64, ptr %t2635
  %r2636 = load i64, ptr %t2634
  %r2637 = load i64, ptr %t2635
  %r2638 = call i64 @rt_wquotient(i64 %r2636, i64 %r2637, i64 7)
  store i64 %r2638, ptr %t2639
  store i64 64, ptr %t2640
  %r2641 = load i64, ptr %t2639
  %r2642 = load i64, ptr %t2640
  %r2643 = call i64 @rt_wremainder(i64 %r2641, i64 %r2642, i64 7)
  store i64 %r2643, ptr %t2644
  %r2645 = load i64, ptr %t2632
  %r2646 = load i64, ptr %t2644
  %r2647 = call i64 @rt_wadd(i64 %r2645, i64 %r2646, i64 7)
  store i64 %r2647, ptr %t2648
  %r2649 = load i64, ptr %t2648
  %r2650 = call i64 @rt_str_push_byte(i64 %r2631,i64 %r2649)
  store i64 %r2650, ptr %t2651
  %r2652 = load i64, ptr %t2523
  store i64 %r2652, ptr %t2653
  %r2654 = load i64, ptr %t2653
  store i64 128, ptr %t2655
  %r2656 = load i64, ptr %t2524
  store i64 %r2656, ptr %t2657
  store i64 64, ptr %t2658
  %r2659 = load i64, ptr %t2657
  %r2660 = load i64, ptr %t2658
  %r2661 = call i64 @rt_wremainder(i64 %r2659, i64 %r2660, i64 7)
  store i64 %r2661, ptr %t2662
  %r2663 = load i64, ptr %t2655
  %r2664 = load i64, ptr %t2662
  %r2665 = call i64 @rt_wadd(i64 %r2663, i64 %r2664, i64 7)
  store i64 %r2665, ptr %t2666
  %r2667 = load i64, ptr %t2666
  %r2668 = call i64 @rt_str_push_byte(i64 %r2654,i64 %r2667)
  store i64 %r2668, ptr %t2669
  store i64 0, ptr %t2607
  br label %L2610
L2609:
  %r2670 = load i64, ptr %t2523
  store i64 %r2670, ptr %t2671
  %r2672 = load i64, ptr %t2671
  store i64 240, ptr %t2673
  %r2674 = load i64, ptr %t2524
  store i64 %r2674, ptr %t2675
  store i64 262144, ptr %t2676
  %r2677 = load i64, ptr %t2675
  %r2678 = load i64, ptr %t2676
  %r2679 = call i64 @rt_wquotient(i64 %r2677, i64 %r2678, i64 7)
  store i64 %r2679, ptr %t2680
  %r2681 = load i64, ptr %t2673
  %r2682 = load i64, ptr %t2680
  %r2683 = call i64 @rt_wadd(i64 %r2681, i64 %r2682, i64 7)
  store i64 %r2683, ptr %t2684
  %r2685 = load i64, ptr %t2684
  %r2686 = call i64 @rt_str_push_byte(i64 %r2672,i64 %r2685)
  store i64 %r2686, ptr %t2687
  %r2688 = load i64, ptr %t2523
  store i64 %r2688, ptr %t2689
  %r2690 = load i64, ptr %t2689
  store i64 128, ptr %t2691
  %r2692 = load i64, ptr %t2524
  store i64 %r2692, ptr %t2693
  store i64 4096, ptr %t2694
  %r2695 = load i64, ptr %t2693
  %r2696 = load i64, ptr %t2694
  %r2697 = call i64 @rt_wquotient(i64 %r2695, i64 %r2696, i64 7)
  store i64 %r2697, ptr %t2698
  store i64 64, ptr %t2699
  %r2700 = load i64, ptr %t2698
  %r2701 = load i64, ptr %t2699
  %r2702 = call i64 @rt_wremainder(i64 %r2700, i64 %r2701, i64 7)
  store i64 %r2702, ptr %t2703
  %r2704 = load i64, ptr %t2691
  %r2705 = load i64, ptr %t2703
  %r2706 = call i64 @rt_wadd(i64 %r2704, i64 %r2705, i64 7)
  store i64 %r2706, ptr %t2707
  %r2708 = load i64, ptr %t2707
  %r2709 = call i64 @rt_str_push_byte(i64 %r2690,i64 %r2708)
  store i64 %r2709, ptr %t2710
  %r2711 = load i64, ptr %t2523
  store i64 %r2711, ptr %t2712
  %r2713 = load i64, ptr %t2712
  store i64 128, ptr %t2714
  %r2715 = load i64, ptr %t2524
  store i64 %r2715, ptr %t2716
  store i64 64, ptr %t2717
  %r2718 = load i64, ptr %t2716
  %r2719 = load i64, ptr %t2717
  %r2720 = call i64 @rt_wquotient(i64 %r2718, i64 %r2719, i64 7)
  store i64 %r2720, ptr %t2721
  store i64 64, ptr %t2722
  %r2723 = load i64, ptr %t2721
  %r2724 = load i64, ptr %t2722
  %r2725 = call i64 @rt_wremainder(i64 %r2723, i64 %r2724, i64 7)
  store i64 %r2725, ptr %t2726
  %r2727 = load i64, ptr %t2714
  %r2728 = load i64, ptr %t2726
  %r2729 = call i64 @rt_wadd(i64 %r2727, i64 %r2728, i64 7)
  store i64 %r2729, ptr %t2730
  %r2731 = load i64, ptr %t2730
  %r2732 = call i64 @rt_str_push_byte(i64 %r2713,i64 %r2731)
  store i64 %r2732, ptr %t2733
  %r2734 = load i64, ptr %t2523
  store i64 %r2734, ptr %t2735
  %r2736 = load i64, ptr %t2735
  store i64 128, ptr %t2737
  %r2738 = load i64, ptr %t2524
  store i64 %r2738, ptr %t2739
  store i64 64, ptr %t2740
  %r2741 = load i64, ptr %t2739
  %r2742 = load i64, ptr %t2740
  %r2743 = call i64 @rt_wremainder(i64 %r2741, i64 %r2742, i64 7)
  store i64 %r2743, ptr %t2744
  %r2745 = load i64, ptr %t2737
  %r2746 = load i64, ptr %t2744
  %r2747 = call i64 @rt_wadd(i64 %r2745, i64 %r2746, i64 7)
  store i64 %r2747, ptr %t2748
  %r2749 = load i64, ptr %t2748
  %r2750 = call i64 @rt_str_push_byte(i64 %r2736,i64 %r2749)
  store i64 %r2750, ptr %t2751
  store i64 0, ptr %t2607
  br label %L2610
L2610:
  %r2752 = load i64, ptr %t2607
  store i64 %r2752, ptr %t2557
  br label %L2560
L2560:
  %r2753 = load i64, ptr %t2557
  store i64 %r2753, ptr %t2535
  br label %L2538
L2538:
  store i64 0, ptr %t2754
  %r2755 = load i64, ptr %t2754
  ret i64 %r2755
}
define i64 @rt_str_len(i64 %a78) {
entry:
  %t2756 = alloca i64
  %t2758 = alloca i64
  %t2761 = alloca i64
  %t2764 = alloca i64
  store i64 %a78, ptr %t2756
  %r2757 = load i64, ptr %t2756
  store i64 %r2757, ptr %t2758
  %r2759 = load i64, ptr %t2758
  %r2760 = call i64 @rt_sv_obj(i64 %r2759)
  store i64 %r2760, ptr %t2761
  %r2762 = load i64, ptr %t2761
  %r2763 = call i64 @rt_peek(i64 %r2762)
  store i64 %r2763, ptr %t2764
  %r2765 = load i64, ptr %t2764
  ret i64 %r2765
}
define i64 @rt_str_cstr(i64 %a79) {
entry:
  %t2766 = alloca i64
  %t2768 = alloca i64
  %t2771 = alloca i64
  %t2773 = alloca i64
  %t2775 = alloca i64
  %t2778 = alloca i64
  %t2781 = alloca i64
  %t2782 = alloca i64
  %t2786 = alloca i64
  %t2789 = alloca i64
  %t2791 = alloca i64
  %t2792 = alloca i64
  %t2796 = alloca i64
  %t2799 = alloca i64
  %t2801 = alloca i64
  %t2804 = alloca i64
  %t2808 = alloca i64
  %t2810 = alloca i64
  %t2813 = alloca i64
  %t2815 = alloca i64
  %t2816 = alloca i64
  %t2820 = alloca i64
  %t2823 = alloca i64
  store i64 %a79, ptr %t2766
  %r2767 = load i64, ptr %t2766
  store i64 %r2767, ptr %t2768
  %r2769 = load i64, ptr %t2768
  %r2770 = call i64 @rt_sv_obj(i64 %r2769)
  store i64 %r2770, ptr %t2771
  %r2772 = load i64, ptr %t2771
  store i64 %r2772, ptr %t2773
  %r2774 = load i64, ptr %t2773
  store i64 %r2774, ptr %t2775
  %r2776 = load i64, ptr %t2775
  %r2777 = load i64, ptr %t2773
  store i64 %r2777, ptr %t2778
  %r2779 = load i64, ptr %t2778
  %r2780 = call i64 @rt_peek(i64 %r2779)
  store i64 %r2780, ptr %t2781
  store i64 1, ptr %t2782
  %r2783 = load i64, ptr %t2781
  %r2784 = load i64, ptr %t2782
  %r2785 = call i64 @rt_wadd(i64 %r2783, i64 %r2784, i64 7)
  store i64 %r2785, ptr %t2786
  %r2787 = load i64, ptr %t2786
  %r2788 = call i64 @rt_s_reserve(i64 %r2776,i64 %r2787)
  store i64 %r2788, ptr %t2789
  %r2790 = load i64, ptr %t2773
  store i64 %r2790, ptr %t2791
  store i64 16, ptr %t2792
  %r2793 = load i64, ptr %t2791
  %r2794 = load i64, ptr %t2792
  %r2795 = call i64 @rt_wadd(i64 %r2793, i64 %r2794, i64 7)
  store i64 %r2795, ptr %t2796
  %r2797 = load i64, ptr %t2796
  %r2798 = call i64 @rt_peek(i64 %r2797)
  store i64 %r2798, ptr %t2799
  %r2800 = load i64, ptr %t2773
  store i64 %r2800, ptr %t2801
  %r2802 = load i64, ptr %t2801
  %r2803 = call i64 @rt_peek(i64 %r2802)
  store i64 %r2803, ptr %t2804
  %r2805 = load i64, ptr %t2799
  %r2806 = load i64, ptr %t2804
  %r2807 = call i64 @rt_wadd(i64 %r2805, i64 %r2806, i64 7)
  store i64 %r2807, ptr %t2808
  %r2809 = load i64, ptr %t2808
  store i64 0, ptr %t2810
  %r2811 = load i64, ptr %t2810
  %r2812 = call i64 @rt_poke8(i64 %r2809,i64 %r2811)
  store i64 %r2812, ptr %t2813
  %r2814 = load i64, ptr %t2773
  store i64 %r2814, ptr %t2815
  store i64 16, ptr %t2816
  %r2817 = load i64, ptr %t2815
  %r2818 = load i64, ptr %t2816
  %r2819 = call i64 @rt_wadd(i64 %r2817, i64 %r2818, i64 7)
  store i64 %r2819, ptr %t2820
  %r2821 = load i64, ptr %t2820
  %r2822 = call i64 @rt_peek(i64 %r2821)
  store i64 %r2822, ptr %t2823
  %r2824 = load i64, ptr %t2823
  ret i64 %r2824
}
define i64 @rt_s_append(i64 %a80,i64 %a81,i64 %a82) {
entry:
  %t2825 = alloca i64
  %t2826 = alloca i64
  %t2827 = alloca i64
  %t2829 = alloca i64
  %t2832 = alloca i64
  %t2834 = alloca i64
  %t2836 = alloca i64
  %t2839 = alloca i64
  %t2841 = alloca i64
  %t2843 = alloca i64
  %t2844 = alloca i64
  %t2849 = alloca i64
  %t2857 = alloca i64
  %t2860 = alloca i64
  %t2862 = alloca i64
  %t2866 = alloca i64
  %t2869 = alloca i64
  %t2871 = alloca i64
  %t2872 = alloca i64
  %t2876 = alloca i64
  %t2879 = alloca i64
  %t2881 = alloca i64
  %t2885 = alloca i64
  %t2888 = alloca i64
  %t2891 = alloca i64
  %t2897 = alloca i64
  %t2852 = alloca i64
  %t2899 = alloca i64
  %t2902 = alloca i64
  %t2904 = alloca i64
  %t2908 = alloca i64
  %t2911 = alloca i64
  store i64 %a80, ptr %t2825
  store i64 %a81, ptr %t2826
  store i64 %a82, ptr %t2827
  %r2828 = load i64, ptr %t2825
  store i64 %r2828, ptr %t2829
  %r2830 = load i64, ptr %t2829
  %r2831 = call i64 @rt_sv_obj(i64 %r2830)
  store i64 %r2831, ptr %t2832
  %r2833 = load i64, ptr %t2832
  store i64 %r2833, ptr %t2834
  %r2835 = load i64, ptr %t2834
  store i64 %r2835, ptr %t2836
  %r2837 = load i64, ptr %t2836
  %r2838 = call i64 @rt_peek(i64 %r2837)
  store i64 %r2838, ptr %t2839
  %r2840 = load i64, ptr %t2839
  store i64 %r2840, ptr %t2841
  %r2842 = load i64, ptr %t2827
  store i64 %r2842, ptr %t2843
  store i64 0, ptr %t2844
  %r2845 = load i64, ptr %t2843
  %r2846 = load i64, ptr %t2844
  %r2847 = icmp sgt i64 %r2845, %r2846
  %r2848 = zext i1 %r2847 to i64
  store i64 %r2848, ptr %t2849
  %r2850 = load i64, ptr %t2849
  %r2851 = icmp ne i64 %r2850, 0
  store i64 zeroinitializer, ptr %t2852
  br i1 %r2851, label %L2853, label %L2855
L2853:
  %r2856 = load i64, ptr %t2834
  store i64 %r2856, ptr %t2857
  %r2858 = load i64, ptr %t2857
  %r2859 = load i64, ptr %t2841
  store i64 %r2859, ptr %t2860
  %r2861 = load i64, ptr %t2827
  store i64 %r2861, ptr %t2862
  %r2863 = load i64, ptr %t2860
  %r2864 = load i64, ptr %t2862
  %r2865 = call i64 @rt_wadd(i64 %r2863, i64 %r2864, i64 7)
  store i64 %r2865, ptr %t2866
  %r2867 = load i64, ptr %t2866
  %r2868 = call i64 @rt_s_reserve(i64 %r2858,i64 %r2867)
  store i64 %r2868, ptr %t2869
  %r2870 = load i64, ptr %t2834
  store i64 %r2870, ptr %t2871
  store i64 16, ptr %t2872
  %r2873 = load i64, ptr %t2871
  %r2874 = load i64, ptr %t2872
  %r2875 = call i64 @rt_wadd(i64 %r2873, i64 %r2874, i64 7)
  store i64 %r2875, ptr %t2876
  %r2877 = load i64, ptr %t2876
  %r2878 = call i64 @rt_peek(i64 %r2877)
  store i64 %r2878, ptr %t2879
  %r2880 = load i64, ptr %t2841
  store i64 %r2880, ptr %t2881
  %r2882 = load i64, ptr %t2879
  %r2883 = load i64, ptr %t2881
  %r2884 = call i64 @rt_wadd(i64 %r2882, i64 %r2883, i64 7)
  store i64 %r2884, ptr %t2885
  %r2886 = load i64, ptr %t2885
  %r2887 = load i64, ptr %t2826
  store i64 %r2887, ptr %t2888
  %r2889 = load i64, ptr %t2888
  %r2890 = load i64, ptr %t2827
  store i64 %r2890, ptr %t2891
  %r2892 = load i64, ptr %t2891
  %r2893 = load i64, ptr %t2885
  %r2894 = load i64, ptr %t2888
  %r2895 = load i64, ptr %t2891
  %r2896 = call i64 @memcpy(i64 %r2893, i64 %r2894, i64 %r2895)
  store i64 %r2896, ptr %t2897
  store i64 0, ptr %t2852
  br label %L2855
L2855:
  %r2898 = load i64, ptr %t2834
  store i64 %r2898, ptr %t2899
  %r2900 = load i64, ptr %t2899
  %r2901 = load i64, ptr %t2841
  store i64 %r2901, ptr %t2902
  %r2903 = load i64, ptr %t2827
  store i64 %r2903, ptr %t2904
  %r2905 = load i64, ptr %t2902
  %r2906 = load i64, ptr %t2904
  %r2907 = call i64 @rt_wadd(i64 %r2905, i64 %r2906, i64 7)
  store i64 %r2907, ptr %t2908
  %r2909 = load i64, ptr %t2908
  %r2910 = call i64 @rt_poke(i64 %r2900,i64 %r2909)
  store i64 %r2910, ptr %t2911
  ret i64 0
}
define i64 @rt_str_push_handle(i64 %a83,i64 %a84) {
entry:
  %t2912 = alloca i64
  %t2913 = alloca i64
  %t2915 = alloca i64
  %t2918 = alloca i64
  %t2921 = alloca i64
  %t2923 = alloca i64
  %t2925 = alloca i64
  %t2928 = alloca i64
  %t2930 = alloca i64
  %t2932 = alloca i64
  %t2935 = alloca i64
  %t2937 = alloca i64
  %t2939 = alloca i64
  %t2940 = alloca i64
  %t2945 = alloca i64
  %t2953 = alloca i64
  %t2956 = alloca i64
  %t2958 = alloca i64
  %t2962 = alloca i64
  %t2965 = alloca i64
  %t2967 = alloca i64
  %t2968 = alloca i64
  %t2972 = alloca i64
  %t2975 = alloca i64
  %t2977 = alloca i64
  %t2981 = alloca i64
  %t2984 = alloca i64
  %t2987 = alloca i64
  %t2988 = alloca i64
  %t2992 = alloca i64
  %t2995 = alloca i64
  %t2998 = alloca i64
  %t3004 = alloca i64
  %t2948 = alloca i64
  %t3006 = alloca i64
  %t3009 = alloca i64
  %t3011 = alloca i64
  %t3015 = alloca i64
  %t3018 = alloca i64
  %t3019 = alloca i64
  store i64 %a83, ptr %t2912
  store i64 %a84, ptr %t2913
  %r2914 = load i64, ptr %t2913
  store i64 %r2914, ptr %t2915
  %r2916 = load i64, ptr %t2915
  %r2917 = call i64 @rt_sv_obj(i64 %r2916)
  store i64 %r2917, ptr %t2918
  %r2919 = load i64, ptr %t2918
  %r2920 = call i64 @rt_peek(i64 %r2919)
  store i64 %r2920, ptr %t2921
  %r2922 = load i64, ptr %t2921
  store i64 %r2922, ptr %t2923
  %r2924 = load i64, ptr %t2912
  store i64 %r2924, ptr %t2925
  %r2926 = load i64, ptr %t2925
  %r2927 = call i64 @rt_sv_obj(i64 %r2926)
  store i64 %r2927, ptr %t2928
  %r2929 = load i64, ptr %t2928
  store i64 %r2929, ptr %t2930
  %r2931 = load i64, ptr %t2930
  store i64 %r2931, ptr %t2932
  %r2933 = load i64, ptr %t2932
  %r2934 = call i64 @rt_peek(i64 %r2933)
  store i64 %r2934, ptr %t2935
  %r2936 = load i64, ptr %t2935
  store i64 %r2936, ptr %t2937
  %r2938 = load i64, ptr %t2923
  store i64 %r2938, ptr %t2939
  store i64 0, ptr %t2940
  %r2941 = load i64, ptr %t2939
  %r2942 = load i64, ptr %t2940
  %r2943 = icmp sgt i64 %r2941, %r2942
  %r2944 = zext i1 %r2943 to i64
  store i64 %r2944, ptr %t2945
  %r2946 = load i64, ptr %t2945
  %r2947 = icmp ne i64 %r2946, 0
  store i64 zeroinitializer, ptr %t2948
  br i1 %r2947, label %L2949, label %L2951
L2949:
  %r2952 = load i64, ptr %t2930
  store i64 %r2952, ptr %t2953
  %r2954 = load i64, ptr %t2953
  %r2955 = load i64, ptr %t2937
  store i64 %r2955, ptr %t2956
  %r2957 = load i64, ptr %t2923
  store i64 %r2957, ptr %t2958
  %r2959 = load i64, ptr %t2956
  %r2960 = load i64, ptr %t2958
  %r2961 = call i64 @rt_wadd(i64 %r2959, i64 %r2960, i64 7)
  store i64 %r2961, ptr %t2962
  %r2963 = load i64, ptr %t2962
  %r2964 = call i64 @rt_s_reserve(i64 %r2954,i64 %r2963)
  store i64 %r2964, ptr %t2965
  %r2966 = load i64, ptr %t2930
  store i64 %r2966, ptr %t2967
  store i64 16, ptr %t2968
  %r2969 = load i64, ptr %t2967
  %r2970 = load i64, ptr %t2968
  %r2971 = call i64 @rt_wadd(i64 %r2969, i64 %r2970, i64 7)
  store i64 %r2971, ptr %t2972
  %r2973 = load i64, ptr %t2972
  %r2974 = call i64 @rt_peek(i64 %r2973)
  store i64 %r2974, ptr %t2975
  %r2976 = load i64, ptr %t2937
  store i64 %r2976, ptr %t2977
  %r2978 = load i64, ptr %t2975
  %r2979 = load i64, ptr %t2977
  %r2980 = call i64 @rt_wadd(i64 %r2978, i64 %r2979, i64 7)
  store i64 %r2980, ptr %t2981
  %r2982 = load i64, ptr %t2981
  %r2983 = load i64, ptr %t2913
  store i64 %r2983, ptr %t2984
  %r2985 = load i64, ptr %t2984
  %r2986 = call i64 @rt_sv_obj(i64 %r2985)
  store i64 %r2986, ptr %t2987
  store i64 16, ptr %t2988
  %r2989 = load i64, ptr %t2987
  %r2990 = load i64, ptr %t2988
  %r2991 = call i64 @rt_wadd(i64 %r2989, i64 %r2990, i64 7)
  store i64 %r2991, ptr %t2992
  %r2993 = load i64, ptr %t2992
  %r2994 = call i64 @rt_peek(i64 %r2993)
  store i64 %r2994, ptr %t2995
  %r2996 = load i64, ptr %t2995
  %r2997 = load i64, ptr %t2923
  store i64 %r2997, ptr %t2998
  %r2999 = load i64, ptr %t2998
  %r3000 = load i64, ptr %t2981
  %r3001 = load i64, ptr %t2995
  %r3002 = load i64, ptr %t2998
  %r3003 = call i64 @memcpy(i64 %r3000, i64 %r3001, i64 %r3002)
  store i64 %r3003, ptr %t3004
  store i64 0, ptr %t2948
  br label %L2951
L2951:
  %r3005 = load i64, ptr %t2930
  store i64 %r3005, ptr %t3006
  %r3007 = load i64, ptr %t3006
  %r3008 = load i64, ptr %t2937
  store i64 %r3008, ptr %t3009
  %r3010 = load i64, ptr %t2923
  store i64 %r3010, ptr %t3011
  %r3012 = load i64, ptr %t3009
  %r3013 = load i64, ptr %t3011
  %r3014 = call i64 @rt_wadd(i64 %r3012, i64 %r3013, i64 7)
  store i64 %r3014, ptr %t3015
  %r3016 = load i64, ptr %t3015
  %r3017 = call i64 @rt_poke(i64 %r3007,i64 %r3016)
  store i64 %r3017, ptr %t3018
  store i64 0, ptr %t3019
  %r3020 = load i64, ptr %t3019
  ret i64 %r3020
}
define i64 @rt_str_push_cstr(i64 %a85,i64 %a86) {
entry:
  %t3021 = alloca i64
  %t3022 = alloca i64
  %t3023 = alloca i64
  %t3025 = alloca i64
  %t3030 = alloca i64
  %t3032 = alloca i64
  %t3036 = alloca i64
  %t3039 = alloca i64
  %t3040 = alloca i64
  %t3045 = alloca i64
  %t3048 = alloca i64
  %t3052 = alloca i64
  %t3055 = alloca i64
  %t3058 = alloca i64
  %t3061 = alloca i64
  %t3064 = alloca i64
  %t3065 = alloca i64
  store i64 %a85, ptr %t3021
  store i64 %a86, ptr %t3022
  store i64 0, ptr %t3023
  %r3024 = load i64, ptr %t3023
  store i64 %r3024, ptr %t3025
  br label %L3026
L3026:
  %r3029 = load i64, ptr %t3022
  store i64 %r3029, ptr %t3030
  %r3031 = load i64, ptr %t3025
  store i64 %r3031, ptr %t3032
  %r3033 = load i64, ptr %t3030
  %r3034 = load i64, ptr %t3032
  %r3035 = call i64 @rt_wadd(i64 %r3033, i64 %r3034, i64 7)
  store i64 %r3035, ptr %t3036
  %r3037 = load i64, ptr %t3036
  %r3038 = call i64 @rt_peek8(i64 %r3037)
  store i64 %r3038, ptr %t3039
  store i64 0, ptr %t3040
  %r3041 = load i64, ptr %t3039
  %r3042 = load i64, ptr %t3040
  %r3043 = icmp ne i64 %r3041, %r3042
  %r3044 = zext i1 %r3043 to i64
  store i64 %r3044, ptr %t3045
  %r3046 = load i64, ptr %t3045
  %r3047 = icmp ne i64 %r3046, 0
  br i1 %r3047, label %L3027, label %L3028
L3027:
  store i64 1, ptr %t3048
  %r3049 = load i64, ptr %t3025
  %r3050 = load i64, ptr %t3048
  %r3051 = call i64 @rt_wadd(i64 %r3049, i64 %r3050, i64 7)
  store i64 %r3051, ptr %t3052
  %r3053 = load i64, ptr %t3052
  store i64 %r3053, ptr %t3025
  br label %L3026
L3028:
  %r3054 = load i64, ptr %t3021
  store i64 %r3054, ptr %t3055
  %r3056 = load i64, ptr %t3055
  %r3057 = load i64, ptr %t3022
  store i64 %r3057, ptr %t3058
  %r3059 = load i64, ptr %t3058
  %r3060 = load i64, ptr %t3025
  store i64 %r3060, ptr %t3061
  %r3062 = load i64, ptr %t3061
  %r3063 = call i64 @rt_s_append(i64 %r3056,i64 %r3059,i64 %r3062)
  store i64 %r3063, ptr %t3064
  store i64 0, ptr %t3065
  %r3066 = load i64, ptr %t3065
  ret i64 %r3066
}
define i64 @rt_push_digits(i64 %a87,i64 %a88) {
entry:
  %t3067 = alloca i64
  %t3068 = alloca i64
  %t3070 = alloca i64
  %t3071 = alloca i64
  %t3076 = alloca i64
  %t3084 = alloca i64
  %t3087 = alloca i64
  %t3088 = alloca i64
  %t3092 = alloca i64
  %t3095 = alloca i64
  %t3079 = alloca i64
  %t3097 = alloca i64
  %t3099 = alloca i64
  %t3101 = alloca i64
  %t3102 = alloca i64
  %t3106 = alloca i64
  %t3110 = alloca i64
  %t3113 = alloca i64
  store i64 %a87, ptr %t3067
  store i64 %a88, ptr %t3068
  %r3069 = load i64, ptr %t3068
  store i64 %r3069, ptr %t3070
  store i64 10, ptr %t3071
  %r3072 = load i64, ptr %t3070
  %r3073 = load i64, ptr %t3071
  %r3074 = icmp sge i64 %r3072, %r3073
  %r3075 = zext i1 %r3074 to i64
  store i64 %r3075, ptr %t3076
  %r3077 = load i64, ptr %t3076
  %r3078 = icmp ne i64 %r3077, 0
  store i64 zeroinitializer, ptr %t3079
  br i1 %r3078, label %L3080, label %L3082
L3080:
  %r3083 = load i64, ptr %t3067
  store i64 %r3083, ptr %t3084
  %r3085 = load i64, ptr %t3084
  %r3086 = load i64, ptr %t3068
  store i64 %r3086, ptr %t3087
  store i64 10, ptr %t3088
  %r3089 = load i64, ptr %t3087
  %r3090 = load i64, ptr %t3088
  %r3091 = call i64 @rt_wquotient(i64 %r3089, i64 %r3090, i64 7)
  store i64 %r3091, ptr %t3092
  %r3093 = load i64, ptr %t3092
  %r3094 = call i64 @rt_push_digits(i64 %r3085,i64 %r3093)
  store i64 %r3094, ptr %t3095
  store i64 0, ptr %t3079
  br label %L3082
L3082:
  %r3096 = load i64, ptr %t3067
  store i64 %r3096, ptr %t3097
  %r3098 = load i64, ptr %t3097
  store i64 48, ptr %t3099
  %r3100 = load i64, ptr %t3068
  store i64 %r3100, ptr %t3101
  store i64 10, ptr %t3102
  %r3103 = load i64, ptr %t3101
  %r3104 = load i64, ptr %t3102
  %r3105 = call i64 @rt_wremainder(i64 %r3103, i64 %r3104, i64 7)
  store i64 %r3105, ptr %t3106
  %r3107 = load i64, ptr %t3099
  %r3108 = load i64, ptr %t3106
  %r3109 = call i64 @rt_wadd(i64 %r3107, i64 %r3108, i64 7)
  store i64 %r3109, ptr %t3110
  %r3111 = load i64, ptr %t3110
  %r3112 = call i64 @rt_str_push_byte(i64 %r3098,i64 %r3111)
  store i64 %r3112, ptr %t3113
  ret i64 0
}
define i64 @rt_push_digits_neg(i64 %a89,i64 %a90) {
entry:
  %t3114 = alloca i64
  %t3115 = alloca i64
  %t3117 = alloca i64
  %t3118 = alloca i64
  %t3123 = alloca i64
  %t3131 = alloca i64
  %t3134 = alloca i64
  %t3135 = alloca i64
  %t3139 = alloca i64
  %t3142 = alloca i64
  %t3126 = alloca i64
  %t3144 = alloca i64
  %t3146 = alloca i64
  %t3148 = alloca i64
  %t3149 = alloca i64
  %t3153 = alloca i64
  %t3157 = alloca i64
  %t3160 = alloca i64
  store i64 %a89, ptr %t3114
  store i64 %a90, ptr %t3115
  %r3116 = load i64, ptr %t3115
  store i64 %r3116, ptr %t3117
  store i64 -10, ptr %t3118
  %r3119 = load i64, ptr %t3117
  %r3120 = load i64, ptr %t3118
  %r3121 = icmp sle i64 %r3119, %r3120
  %r3122 = zext i1 %r3121 to i64
  store i64 %r3122, ptr %t3123
  %r3124 = load i64, ptr %t3123
  %r3125 = icmp ne i64 %r3124, 0
  store i64 zeroinitializer, ptr %t3126
  br i1 %r3125, label %L3127, label %L3129
L3127:
  %r3130 = load i64, ptr %t3114
  store i64 %r3130, ptr %t3131
  %r3132 = load i64, ptr %t3131
  %r3133 = load i64, ptr %t3115
  store i64 %r3133, ptr %t3134
  store i64 10, ptr %t3135
  %r3136 = load i64, ptr %t3134
  %r3137 = load i64, ptr %t3135
  %r3138 = call i64 @rt_wquotient(i64 %r3136, i64 %r3137, i64 7)
  store i64 %r3138, ptr %t3139
  %r3140 = load i64, ptr %t3139
  %r3141 = call i64 @rt_push_digits_neg(i64 %r3132,i64 %r3140)
  store i64 %r3141, ptr %t3142
  store i64 0, ptr %t3126
  br label %L3129
L3129:
  %r3143 = load i64, ptr %t3114
  store i64 %r3143, ptr %t3144
  %r3145 = load i64, ptr %t3144
  store i64 48, ptr %t3146
  %r3147 = load i64, ptr %t3115
  store i64 %r3147, ptr %t3148
  store i64 10, ptr %t3149
  %r3150 = load i64, ptr %t3148
  %r3151 = load i64, ptr %t3149
  %r3152 = call i64 @rt_wremainder(i64 %r3150, i64 %r3151, i64 7)
  store i64 %r3152, ptr %t3153
  %r3154 = load i64, ptr %t3146
  %r3155 = load i64, ptr %t3153
  %r3156 = call i64 @rt_wsub(i64 %r3154, i64 %r3155, i64 7)
  store i64 %r3156, ptr %t3157
  %r3158 = load i64, ptr %t3157
  %r3159 = call i64 @rt_str_push_byte(i64 %r3145,i64 %r3158)
  store i64 %r3159, ptr %t3160
  ret i64 0
}
define i64 @rt_push_digits_unsigned(i64 %a91,i64 %a92) {
entry:
  %t3161 = alloca i64
  %t3162 = alloca i64
  %t3164 = alloca i64
  %t3165 = alloca i64
  %t3170 = alloca i64
  %t3178 = alloca i64
  %t3181 = alloca i64
  %t3184 = alloca i64
  %t3173 = alloca i64
  %t3187 = alloca i64
  %t3191 = alloca i64
  %t3193 = alloca i64
  %t3195 = alloca i64
  %t3199 = alloca i64
  %t3201 = alloca i64
  %t3203 = alloca i64
  %t3206 = alloca i64
  %t3209 = alloca i64
  %t3211 = alloca i64
  %t3213 = alloca i64
  %t3215 = alloca i64
  %t3219 = alloca i64
  %t3222 = alloca i64
  store i64 %a91, ptr %t3161
  store i64 %a92, ptr %t3162
  %r3163 = load i64, ptr %t3162
  store i64 %r3163, ptr %t3164
  store i64 0, ptr %t3165
  %r3166 = load i64, ptr %t3164
  %r3167 = load i64, ptr %t3165
  %r3168 = icmp sge i64 %r3166, %r3167
  %r3169 = zext i1 %r3168 to i64
  store i64 %r3169, ptr %t3170
  %r3171 = load i64, ptr %t3170
  %r3172 = icmp ne i64 %r3171, 0
  store i64 zeroinitializer, ptr %t3173
  br i1 %r3172, label %L3174, label %L3176
L3174:
  %r3177 = load i64, ptr %t3161
  store i64 %r3177, ptr %t3178
  %r3179 = load i64, ptr %t3178
  %r3180 = load i64, ptr %t3162
  store i64 %r3180, ptr %t3181
  %r3182 = load i64, ptr %t3181
  %r3183 = call i64 @rt_push_digits(i64 %r3179,i64 %r3182)
  store i64 %r3183, ptr %t3184
  ret i64 0
L3185:
  store i64 0, ptr %t3173
  br label %L3176
L3176:
  %r3186 = load i64, ptr %t3162
  store i64 %r3186, ptr %t3187
  %r3188 = load i64, ptr %t3187
  %r3189 = load i64, ptr %t3187
  %r3190 = call i64 @tr_udiv10(i64 %r3189)
  store i64 %r3190, ptr %t3191
  %r3192 = load i64, ptr %t3191
  store i64 %r3192, ptr %t3193
  %r3194 = load i64, ptr %t3162
  store i64 %r3194, ptr %t3195
  %r3196 = load i64, ptr %t3195
  %r3197 = load i64, ptr %t3195
  %r3198 = call i64 @tr_urem10(i64 %r3197)
  store i64 %r3198, ptr %t3199
  %r3200 = load i64, ptr %t3199
  store i64 %r3200, ptr %t3201
  %r3202 = load i64, ptr %t3161
  store i64 %r3202, ptr %t3203
  %r3204 = load i64, ptr %t3203
  %r3205 = load i64, ptr %t3193
  store i64 %r3205, ptr %t3206
  %r3207 = load i64, ptr %t3206
  %r3208 = call i64 @rt_push_digits(i64 %r3204,i64 %r3207)
  store i64 %r3208, ptr %t3209
  %r3210 = load i64, ptr %t3161
  store i64 %r3210, ptr %t3211
  %r3212 = load i64, ptr %t3211
  store i64 48, ptr %t3213
  %r3214 = load i64, ptr %t3201
  store i64 %r3214, ptr %t3215
  %r3216 = load i64, ptr %t3213
  %r3217 = load i64, ptr %t3215
  %r3218 = call i64 @rt_wadd(i64 %r3216, i64 %r3217, i64 7)
  store i64 %r3218, ptr %t3219
  %r3220 = load i64, ptr %t3219
  %r3221 = call i64 @rt_str_push_byte(i64 %r3212,i64 %r3220)
  store i64 %r3221, ptr %t3222
  ret i64 0
}
define i64 @rt_push_float(i64 %a93,i64 %a94,i64 %a95) {
entry:
  %t3223 = alloca i64
  %t3224 = alloca i64
  %t3225 = alloca i64
  %t3227 = alloca i64
  %t3229 = alloca i64
  %t3231 = alloca i64
  %t3232 = alloca i64
  %t3237 = alloca i64
  %t3245 = alloca i64
  %t3249 = alloca i64
  %t3240 = alloca i64
  %t3252 = alloca i64
  %t3256 = alloca i64
  %t3258 = alloca i64
  %t3260 = alloca i64
  %t3261 = alloca i64
  %t3266 = alloca i64
  %t3274 = alloca i64
  %t3276 = alloca i64
  %t3279 = alloca i64
  %t3281 = alloca i64
  %t3283 = alloca i64
  %t3286 = alloca i64
  %t3288 = alloca i64
  %t3290 = alloca i64
  %t3293 = alloca i64
  %t3269 = alloca i64
  %t3296 = alloca i64
  %t3297 = alloca i64
  %t3302 = alloca i64
  %t3310 = alloca i64
  %t3312 = alloca i64
  %t3315 = alloca i64
  %t3305 = alloca i64
  %t3317 = alloca i64
  %t3318 = alloca i64
  %t3323 = alloca i64
  %t3331 = alloca i64
  %t3333 = alloca i64
  %t3336 = alloca i64
  %t3338 = alloca i64
  %t3340 = alloca i64
  %t3343 = alloca i64
  %t3345 = alloca i64
  %t3347 = alloca i64
  %t3350 = alloca i64
  %t3326 = alloca i64
  %t3352 = alloca i64
  %t3354 = alloca i64
  %t3357 = alloca i64
  %t3359 = alloca i64
  %t3360 = alloca i64
  %t3362 = alloca i64
  %t3363 = alloca i64
  %t3365 = alloca i64
  %t3370 = alloca i64
  %t3374 = alloca i64
  %t3376 = alloca i64
  %t3379 = alloca i64
  %t3382 = alloca i64
  %t3389 = alloca i64
  %t3391 = alloca i64
  %t3395 = alloca i64
  %t3397 = alloca i64
  %t3399 = alloca i64
  %t3402 = alloca i64
  %t3405 = alloca i64
  %t3411 = alloca i64
  %t3413 = alloca i64
  %t3415 = alloca i64
  %t3416 = alloca i64
  %t3421 = alloca i64
  %t3423 = alloca i64
  %t3429 = alloca i64
  %t3430 = alloca i64
  %t3435 = alloca i64
  %t3443 = alloca i64
  %t3445 = alloca i64
  %t3449 = alloca i64
  %t3439 = alloca i64
  %t3452 = alloca i64
  %t3455 = alloca i64
  %t3458 = alloca i64
  %t3460 = alloca i64
  store i64 %a93, ptr %t3223
  store i64 %a94, ptr %t3224
  store i64 %a95, ptr %t3225
  %r3226 = load i64, ptr %t3224
  store i64 %r3226, ptr %t3227
  %r3228 = load i64, ptr %t3227
  store i64 %r3228, ptr %t3229
  %r3230 = load i64, ptr %t3225
  store i64 %r3230, ptr %t3231
  store i64 0, ptr %t3232
  %r3233 = load i64, ptr %t3231
  %r3234 = load i64, ptr %t3232
  %r3235 = icmp ne i64 %r3233, %r3234
  %r3236 = zext i1 %r3235 to i64
  store i64 %r3236, ptr %t3237
  %r3238 = load i64, ptr %t3237
  %r3239 = icmp ne i64 %r3238, 0
  store i64 zeroinitializer, ptr %t3240
  br i1 %r3239, label %L3241, label %L3243
L3241:
  %r3244 = load i64, ptr %t3224
  store i64 %r3244, ptr %t3245
  %r3246 = load i64, ptr %t3245
  %r3247 = load i64, ptr %t3245
  %r3248 = call i64 @tr_fwiden(i64 %r3247)
  store i64 %r3248, ptr %t3249
  %r3250 = load i64, ptr %t3249
  store i64 %r3250, ptr %t3229
  store i64 0, ptr %t3240
  br label %L3243
L3243:
  %r3251 = load i64, ptr %t3229
  store i64 %r3251, ptr %t3252
  %r3253 = load i64, ptr %t3252
  %r3254 = load i64, ptr %t3252
  %r3255 = call i64 @tr_fclass(i64 %r3254)
  store i64 %r3255, ptr %t3256
  %r3257 = load i64, ptr %t3256
  store i64 %r3257, ptr %t3258
  %r3259 = load i64, ptr %t3258
  store i64 %r3259, ptr %t3260
  store i64 1, ptr %t3261
  %r3262 = load i64, ptr %t3260
  %r3263 = load i64, ptr %t3261
  %r3264 = icmp eq i64 %r3262, %r3263
  %r3265 = zext i1 %r3264 to i64
  store i64 %r3265, ptr %t3266
  %r3267 = load i64, ptr %t3266
  %r3268 = icmp ne i64 %r3267, 0
  store i64 zeroinitializer, ptr %t3269
  br i1 %r3268, label %L3270, label %L3272
L3270:
  %r3273 = load i64, ptr %t3223
  store i64 %r3273, ptr %t3274
  %r3275 = load i64, ptr %t3274
  store i64 78, ptr %t3276
  %r3277 = load i64, ptr %t3276
  %r3278 = call i64 @rt_str_push_byte(i64 %r3275,i64 %r3277)
  store i64 %r3278, ptr %t3279
  %r3280 = load i64, ptr %t3223
  store i64 %r3280, ptr %t3281
  %r3282 = load i64, ptr %t3281
  store i64 97, ptr %t3283
  %r3284 = load i64, ptr %t3283
  %r3285 = call i64 @rt_str_push_byte(i64 %r3282,i64 %r3284)
  store i64 %r3285, ptr %t3286
  %r3287 = load i64, ptr %t3223
  store i64 %r3287, ptr %t3288
  %r3289 = load i64, ptr %t3288
  store i64 78, ptr %t3290
  %r3291 = load i64, ptr %t3290
  %r3292 = call i64 @rt_str_push_byte(i64 %r3289,i64 %r3291)
  store i64 %r3292, ptr %t3293
  ret i64 0
L3294:
  store i64 0, ptr %t3269
  br label %L3272
L3272:
  %r3295 = load i64, ptr %t3258
  store i64 %r3295, ptr %t3296
  store i64 3, ptr %t3297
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
  %r3309 = load i64, ptr %t3223
  store i64 %r3309, ptr %t3310
  %r3311 = load i64, ptr %t3310
  store i64 45, ptr %t3312
  %r3313 = load i64, ptr %t3312
  %r3314 = call i64 @rt_str_push_byte(i64 %r3311,i64 %r3313)
  store i64 %r3314, ptr %t3315
  store i64 0, ptr %t3305
  br label %L3308
L3308:
  %r3316 = load i64, ptr %t3258
  store i64 %r3316, ptr %t3317
  store i64 2, ptr %t3318
  %r3319 = load i64, ptr %t3317
  %r3320 = load i64, ptr %t3318
  %r3321 = icmp sge i64 %r3319, %r3320
  %r3322 = zext i1 %r3321 to i64
  store i64 %r3322, ptr %t3323
  %r3324 = load i64, ptr %t3323
  %r3325 = icmp ne i64 %r3324, 0
  store i64 zeroinitializer, ptr %t3326
  br i1 %r3325, label %L3327, label %L3329
L3327:
  %r3330 = load i64, ptr %t3223
  store i64 %r3330, ptr %t3331
  %r3332 = load i64, ptr %t3331
  store i64 105, ptr %t3333
  %r3334 = load i64, ptr %t3333
  %r3335 = call i64 @rt_str_push_byte(i64 %r3332,i64 %r3334)
  store i64 %r3335, ptr %t3336
  %r3337 = load i64, ptr %t3223
  store i64 %r3337, ptr %t3338
  %r3339 = load i64, ptr %t3338
  store i64 110, ptr %t3340
  %r3341 = load i64, ptr %t3340
  %r3342 = call i64 @rt_str_push_byte(i64 %r3339,i64 %r3341)
  store i64 %r3342, ptr %t3343
  %r3344 = load i64, ptr %t3223
  store i64 %r3344, ptr %t3345
  %r3346 = load i64, ptr %t3345
  store i64 102, ptr %t3347
  %r3348 = load i64, ptr %t3347
  %r3349 = call i64 @rt_str_push_byte(i64 %r3346,i64 %r3348)
  store i64 %r3349, ptr %t3350
  ret i64 0
L3351:
  store i64 0, ptr %t3326
  br label %L3329
L3329:
  store i64 0, ptr %t3352
  %r3353 = load i64, ptr %t3352
  store i64 48, ptr %t3354
  %r3355 = load i64, ptr %t3354
  %r3356 = call i64 @rt_resize(i64 %r3353,i64 %r3355)
  store i64 %r3356, ptr %t3357
  %r3358 = load i64, ptr %t3357
  store i64 %r3358, ptr %t3359
  store i64 1, ptr %t3360
  %r3361 = load i64, ptr %t3360
  store i64 %r3361, ptr %t3362
  store i64 1, ptr %t3363
  %r3364 = load i64, ptr %t3363
  store i64 %r3364, ptr %t3365
  br label %L3366
L3366:
  %r3369 = load i64, ptr %t3365
  store i64 %r3369, ptr %t3370
  %r3371 = load i64, ptr %t3370
  %r3372 = icmp ne i64 %r3371, 0
  br i1 %r3372, label %L3367, label %L3368
L3367:
  %r3373 = load i64, ptr %t3359
  store i64 %r3373, ptr %t3374
  %r3375 = load i64, ptr %t3374
  store i64 48, ptr %t3376
  %r3377 = load i64, ptr %t3376
  %r3378 = load i64, ptr %t3362
  store i64 %r3378, ptr %t3379
  %r3380 = load i64, ptr %t3379
  %r3381 = load i64, ptr %t3229
  store i64 %r3381, ptr %t3382
  %r3383 = load i64, ptr %t3382
  %r3384 = load i64, ptr %t3374
  %r3385 = load i64, ptr %t3376
  %r3386 = load i64, ptr %t3379
  %r3387 = load i64, ptr %t3382
  %r3388 = call i64 @tr_fmt_g(i64 %r3384, i64 %r3385, i64 %r3386, i64 %r3387)
  store i64 %r3388, ptr %t3389
  %r3390 = load i64, ptr %t3359
  store i64 %r3390, ptr %t3391
  %r3392 = load i64, ptr %t3391
  %r3393 = load i64, ptr %t3391
  %r3394 = call i64 @tr_strtod(i64 %r3393)
  store i64 %r3394, ptr %t3395
  %r3396 = load i64, ptr %t3395
  store i64 %r3396, ptr %t3397
  %r3398 = load i64, ptr %t3397
  store i64 %r3398, ptr %t3399
  %r3400 = load i64, ptr %t3399
  %r3401 = load i64, ptr %t3229
  store i64 %r3401, ptr %t3402
  %r3403 = load i64, ptr %t3402
  %r3404 = load i64, ptr %t3225
  store i64 %r3404, ptr %t3405
  %r3406 = load i64, ptr %t3405
  %r3407 = load i64, ptr %t3399
  %r3408 = load i64, ptr %t3402
  %r3409 = load i64, ptr %t3405
  %r3410 = call i64 @tr_fsame(i64 %r3407, i64 %r3408, i64 %r3409)
  store i64 %r3410, ptr %t3411
  %r3412 = load i64, ptr %t3411
  store i64 %r3412, ptr %t3413
  %r3414 = load i64, ptr %t3413
  store i64 %r3414, ptr %t3415
  store i64 0, ptr %t3416
  %r3417 = load i64, ptr %t3415
  %r3418 = load i64, ptr %t3416
  %r3419 = icmp ne i64 %r3417, %r3418
  %r3420 = zext i1 %r3419 to i64
  store i64 %r3420, ptr %t3421
  %r3422 = load i64, ptr %t3421
  store i64 %r3422, ptr %t3423
  %r3424 = load i64, ptr %t3423
  %r3425 = icmp ne i64 %r3424, 0
  br i1 %r3425, label %L3427, label %L3426
L3426:
  %r3428 = load i64, ptr %t3362
  store i64 %r3428, ptr %t3429
  store i64 17, ptr %t3430
  %r3431 = load i64, ptr %t3429
  %r3432 = load i64, ptr %t3430
  %r3433 = icmp sge i64 %r3431, %r3432
  %r3434 = zext i1 %r3433 to i64
  store i64 %r3434, ptr %t3435
  %r3436 = load i64, ptr %t3435
  store i64 %r3436, ptr %t3423
  br label %L3427
L3427:
  %r3437 = load i64, ptr %t3423
  %r3438 = icmp ne i64 %r3437, 0
  store i64 zeroinitializer, ptr %t3439
  br i1 %r3438, label %L3440, label %L3441
L3440:
  store i64 0, ptr %t3443
  %r3444 = load i64, ptr %t3443
  store i64 %r3444, ptr %t3365
  store i64 0, ptr %t3439
  br label %L3442
L3441:
  store i64 1, ptr %t3445
  %r3446 = load i64, ptr %t3362
  %r3447 = load i64, ptr %t3445
  %r3448 = call i64 @rt_wadd(i64 %r3446, i64 %r3447, i64 7)
  store i64 %r3448, ptr %t3449
  %r3450 = load i64, ptr %t3449
  store i64 %r3450, ptr %t3362
  store i64 0, ptr %t3439
  br label %L3442
L3442:
  br label %L3366
L3368:
  %r3451 = load i64, ptr %t3223
  store i64 %r3451, ptr %t3452
  %r3453 = load i64, ptr %t3452
  %r3454 = load i64, ptr %t3359
  store i64 %r3454, ptr %t3455
  %r3456 = load i64, ptr %t3455
  %r3457 = call i64 @rt_str_push_cstr(i64 %r3453,i64 %r3456)
  store i64 %r3457, ptr %t3458
  %r3459 = load i64, ptr %t3359
  store i64 %r3459, ptr %t3460
  %r3461 = load i64, ptr %t3460
  %r3462 = load i64, ptr %t3460
  call void @free(i64 %r3462)
  ret i64 0
}
define i64 @rt_str_push_value(i64 %a96,i64 %a97,i64 %a98) {
entry:
  %t3463 = alloca i64
  %t3464 = alloca i64
  %t3465 = alloca i64
  %t3467 = alloca i64
  %t3468 = alloca i64
  %t3473 = alloca i64
  %t3481 = alloca i64
  %t3484 = alloca i64
  %t3487 = alloca i64
  %t3476 = alloca i64
  %t3491 = alloca i64
  %t3492 = alloca i64
  %t3497 = alloca i64
  %t3505 = alloca i64
  %t3508 = alloca i64
  %t3511 = alloca i64
  %t3500 = alloca i64
  %t3515 = alloca i64
  %t3516 = alloca i64
  %t3521 = alloca i64
  %t3529 = alloca i64
  %t3530 = alloca i64
  %t3535 = alloca i64
  %t3543 = alloca i64
  %t3545 = alloca i64
  %t3548 = alloca i64
  %t3550 = alloca i64
  %t3552 = alloca i64
  %t3555 = alloca i64
  %t3557 = alloca i64
  %t3559 = alloca i64
  %t3562 = alloca i64
  %t3564 = alloca i64
  %t3566 = alloca i64
  %t3569 = alloca i64
  %t3571 = alloca i64
  %t3573 = alloca i64
  %t3576 = alloca i64
  %t3578 = alloca i64
  %t3580 = alloca i64
  %t3583 = alloca i64
  %t3585 = alloca i64
  %t3587 = alloca i64
  %t3590 = alloca i64
  %t3592 = alloca i64
  %t3594 = alloca i64
  %t3597 = alloca i64
  %t3599 = alloca i64
  %t3601 = alloca i64
  %t3604 = alloca i64
  %t3538 = alloca i64
  %t3605 = alloca i64
  %t3524 = alloca i64
  %t3609 = alloca i64
  %t3610 = alloca i64
  %t3615 = alloca i64
  %t3623 = alloca i64
  %t3626 = alloca i64
  %t3629 = alloca i64
  %t3630 = alloca i64
  %t3618 = alloca i64
  %t3634 = alloca i64
  %t3635 = alloca i64
  %t3640 = alloca i64
  %t3648 = alloca i64
  %t3651 = alloca i64
  %t3653 = alloca i64
  %t3656 = alloca i64
  %t3657 = alloca i64
  %t3643 = alloca i64
  %t3661 = alloca i64
  %t3662 = alloca i64
  %t3667 = alloca i64
  %t3675 = alloca i64
  %t3678 = alloca i64
  %t3680 = alloca i64
  %t3683 = alloca i64
  %t3684 = alloca i64
  %t3670 = alloca i64
  %t3688 = alloca i64
  %t3689 = alloca i64
  %t3694 = alloca i64
  %t3702 = alloca i64
  %t3704 = alloca i64
  %t3707 = alloca i64
  %t3709 = alloca i64
  %t3712 = alloca i64
  %t3715 = alloca i64
  %t3716 = alloca i64
  %t3697 = alloca i64
  %t3720 = alloca i64
  %t3723 = alloca i64
  %t3726 = alloca i64
  %t3727 = alloca i64
  store i64 %a96, ptr %t3463
  store i64 %a97, ptr %t3464
  store i64 %a98, ptr %t3465
  %r3466 = load i64, ptr %t3464
  store i64 %r3466, ptr %t3467
  store i64 3, ptr %t3468
  %r3469 = load i64, ptr %t3467
  %r3470 = load i64, ptr %t3468
  %r3471 = icmp eq i64 %r3469, %r3470
  %r3472 = zext i1 %r3471 to i64
  store i64 %r3472, ptr %t3473
  %r3474 = load i64, ptr %t3473
  %r3475 = icmp ne i64 %r3474, 0
  store i64 zeroinitializer, ptr %t3476
  br i1 %r3475, label %L3477, label %L3479
L3477:
  %r3480 = load i64, ptr %t3463
  store i64 %r3480, ptr %t3481
  %r3482 = load i64, ptr %t3481
  %r3483 = load i64, ptr %t3465
  store i64 %r3483, ptr %t3484
  %r3485 = load i64, ptr %t3484
  %r3486 = call i64 @rt_str_push_handle(i64 %r3482,i64 %r3485)
  store i64 %r3486, ptr %t3487
  %r3488 = load i64, ptr %t3487
  ret i64 %r3488
L3489:
  store i64 0, ptr %t3476
  br label %L3479
L3479:
  %r3490 = load i64, ptr %t3464
  store i64 %r3490, ptr %t3491
  store i64 2, ptr %t3492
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
  %r3504 = load i64, ptr %t3463
  store i64 %r3504, ptr %t3505
  %r3506 = load i64, ptr %t3505
  %r3507 = load i64, ptr %t3465
  store i64 %r3507, ptr %t3508
  %r3509 = load i64, ptr %t3508
  %r3510 = call i64 @rt_str_push_char(i64 %r3506,i64 %r3509)
  store i64 %r3510, ptr %t3511
  %r3512 = load i64, ptr %t3511
  ret i64 %r3512
L3513:
  store i64 0, ptr %t3500
  br label %L3503
L3503:
  %r3514 = load i64, ptr %t3464
  store i64 %r3514, ptr %t3515
  store i64 1, ptr %t3516
  %r3517 = load i64, ptr %t3515
  %r3518 = load i64, ptr %t3516
  %r3519 = icmp eq i64 %r3517, %r3518
  %r3520 = zext i1 %r3519 to i64
  store i64 %r3520, ptr %t3521
  %r3522 = load i64, ptr %t3521
  %r3523 = icmp ne i64 %r3522, 0
  store i64 zeroinitializer, ptr %t3524
  br i1 %r3523, label %L3525, label %L3527
L3525:
  %r3528 = load i64, ptr %t3465
  store i64 %r3528, ptr %t3529
  store i64 0, ptr %t3530
  %r3531 = load i64, ptr %t3529
  %r3532 = load i64, ptr %t3530
  %r3533 = icmp ne i64 %r3531, %r3532
  %r3534 = zext i1 %r3533 to i64
  store i64 %r3534, ptr %t3535
  %r3536 = load i64, ptr %t3535
  %r3537 = icmp ne i64 %r3536, 0
  store i64 zeroinitializer, ptr %t3538
  br i1 %r3537, label %L3539, label %L3540
L3539:
  %r3542 = load i64, ptr %t3463
  store i64 %r3542, ptr %t3543
  %r3544 = load i64, ptr %t3543
  store i64 116, ptr %t3545
  %r3546 = load i64, ptr %t3545
  %r3547 = call i64 @rt_str_push_byte(i64 %r3544,i64 %r3546)
  store i64 %r3547, ptr %t3548
  %r3549 = load i64, ptr %t3463
  store i64 %r3549, ptr %t3550
  %r3551 = load i64, ptr %t3550
  store i64 114, ptr %t3552
  %r3553 = load i64, ptr %t3552
  %r3554 = call i64 @rt_str_push_byte(i64 %r3551,i64 %r3553)
  store i64 %r3554, ptr %t3555
  %r3556 = load i64, ptr %t3463
  store i64 %r3556, ptr %t3557
  %r3558 = load i64, ptr %t3557
  store i64 117, ptr %t3559
  %r3560 = load i64, ptr %t3559
  %r3561 = call i64 @rt_str_push_byte(i64 %r3558,i64 %r3560)
  store i64 %r3561, ptr %t3562
  %r3563 = load i64, ptr %t3463
  store i64 %r3563, ptr %t3564
  %r3565 = load i64, ptr %t3564
  store i64 101, ptr %t3566
  %r3567 = load i64, ptr %t3566
  %r3568 = call i64 @rt_str_push_byte(i64 %r3565,i64 %r3567)
  store i64 %r3568, ptr %t3569
  store i64 0, ptr %t3538
  br label %L3541
L3540:
  %r3570 = load i64, ptr %t3463
  store i64 %r3570, ptr %t3571
  %r3572 = load i64, ptr %t3571
  store i64 102, ptr %t3573
  %r3574 = load i64, ptr %t3573
  %r3575 = call i64 @rt_str_push_byte(i64 %r3572,i64 %r3574)
  store i64 %r3575, ptr %t3576
  %r3577 = load i64, ptr %t3463
  store i64 %r3577, ptr %t3578
  %r3579 = load i64, ptr %t3578
  store i64 97, ptr %t3580
  %r3581 = load i64, ptr %t3580
  %r3582 = call i64 @rt_str_push_byte(i64 %r3579,i64 %r3581)
  store i64 %r3582, ptr %t3583
  %r3584 = load i64, ptr %t3463
  store i64 %r3584, ptr %t3585
  %r3586 = load i64, ptr %t3585
  store i64 108, ptr %t3587
  %r3588 = load i64, ptr %t3587
  %r3589 = call i64 @rt_str_push_byte(i64 %r3586,i64 %r3588)
  store i64 %r3589, ptr %t3590
  %r3591 = load i64, ptr %t3463
  store i64 %r3591, ptr %t3592
  %r3593 = load i64, ptr %t3592
  store i64 115, ptr %t3594
  %r3595 = load i64, ptr %t3594
  %r3596 = call i64 @rt_str_push_byte(i64 %r3593,i64 %r3595)
  store i64 %r3596, ptr %t3597
  %r3598 = load i64, ptr %t3463
  store i64 %r3598, ptr %t3599
  %r3600 = load i64, ptr %t3599
  store i64 101, ptr %t3601
  %r3602 = load i64, ptr %t3601
  %r3603 = call i64 @rt_str_push_byte(i64 %r3600,i64 %r3602)
  store i64 %r3603, ptr %t3604
  store i64 0, ptr %t3538
  br label %L3541
L3541:
  store i64 0, ptr %t3605
  %r3606 = load i64, ptr %t3605
  ret i64 %r3606
L3607:
  store i64 0, ptr %t3524
  br label %L3527
L3527:
  %r3608 = load i64, ptr %t3464
  store i64 %r3608, ptr %t3609
  store i64 111, ptr %t3610
  %r3611 = load i64, ptr %t3609
  %r3612 = load i64, ptr %t3610
  %r3613 = icmp eq i64 %r3611, %r3612
  %r3614 = zext i1 %r3613 to i64
  store i64 %r3614, ptr %t3615
  %r3616 = load i64, ptr %t3615
  %r3617 = icmp ne i64 %r3616, 0
  store i64 zeroinitializer, ptr %t3618
  br i1 %r3617, label %L3619, label %L3621
L3619:
  %r3622 = load i64, ptr %t3463
  store i64 %r3622, ptr %t3623
  %r3624 = load i64, ptr %t3623
  %r3625 = load i64, ptr %t3465
  store i64 %r3625, ptr %t3626
  %r3627 = load i64, ptr %t3626
  %r3628 = call i64 @rt_push_digits_unsigned(i64 %r3624,i64 %r3627)
  store i64 %r3628, ptr %t3629
  store i64 0, ptr %t3630
  %r3631 = load i64, ptr %t3630
  ret i64 %r3631
L3632:
  store i64 0, ptr %t3618
  br label %L3621
L3621:
  %r3633 = load i64, ptr %t3464
  store i64 %r3633, ptr %t3634
  store i64 112, ptr %t3635
  %r3636 = load i64, ptr %t3634
  %r3637 = load i64, ptr %t3635
  %r3638 = icmp eq i64 %r3636, %r3637
  %r3639 = zext i1 %r3638 to i64
  store i64 %r3639, ptr %t3640
  %r3641 = load i64, ptr %t3640
  %r3642 = icmp ne i64 %r3641, 0
  store i64 zeroinitializer, ptr %t3643
  br i1 %r3642, label %L3644, label %L3646
L3644:
  %r3647 = load i64, ptr %t3463
  store i64 %r3647, ptr %t3648
  %r3649 = load i64, ptr %t3648
  %r3650 = load i64, ptr %t3465
  store i64 %r3650, ptr %t3651
  %r3652 = load i64, ptr %t3651
  store i64 1, ptr %t3653
  %r3654 = load i64, ptr %t3653
  %r3655 = call i64 @rt_push_float(i64 %r3649,i64 %r3652,i64 %r3654)
  store i64 %r3655, ptr %t3656
  store i64 0, ptr %t3657
  %r3658 = load i64, ptr %t3657
  ret i64 %r3658
L3659:
  store i64 0, ptr %t3643
  br label %L3646
L3646:
  %r3660 = load i64, ptr %t3464
  store i64 %r3660, ptr %t3661
  store i64 113, ptr %t3662
  %r3663 = load i64, ptr %t3661
  %r3664 = load i64, ptr %t3662
  %r3665 = icmp eq i64 %r3663, %r3664
  %r3666 = zext i1 %r3665 to i64
  store i64 %r3666, ptr %t3667
  %r3668 = load i64, ptr %t3667
  %r3669 = icmp ne i64 %r3668, 0
  store i64 zeroinitializer, ptr %t3670
  br i1 %r3669, label %L3671, label %L3673
L3671:
  %r3674 = load i64, ptr %t3463
  store i64 %r3674, ptr %t3675
  %r3676 = load i64, ptr %t3675
  %r3677 = load i64, ptr %t3465
  store i64 %r3677, ptr %t3678
  %r3679 = load i64, ptr %t3678
  store i64 0, ptr %t3680
  %r3681 = load i64, ptr %t3680
  %r3682 = call i64 @rt_push_float(i64 %r3676,i64 %r3679,i64 %r3681)
  store i64 %r3682, ptr %t3683
  store i64 0, ptr %t3684
  %r3685 = load i64, ptr %t3684
  ret i64 %r3685
L3686:
  store i64 0, ptr %t3670
  br label %L3673
L3673:
  %r3687 = load i64, ptr %t3465
  store i64 %r3687, ptr %t3688
  store i64 0, ptr %t3689
  %r3690 = load i64, ptr %t3688
  %r3691 = load i64, ptr %t3689
  %r3692 = icmp slt i64 %r3690, %r3691
  %r3693 = zext i1 %r3692 to i64
  store i64 %r3693, ptr %t3694
  %r3695 = load i64, ptr %t3694
  %r3696 = icmp ne i64 %r3695, 0
  store i64 zeroinitializer, ptr %t3697
  br i1 %r3696, label %L3698, label %L3700
L3698:
  %r3701 = load i64, ptr %t3463
  store i64 %r3701, ptr %t3702
  %r3703 = load i64, ptr %t3702
  store i64 45, ptr %t3704
  %r3705 = load i64, ptr %t3704
  %r3706 = call i64 @rt_str_push_byte(i64 %r3703,i64 %r3705)
  store i64 %r3706, ptr %t3707
  %r3708 = load i64, ptr %t3463
  store i64 %r3708, ptr %t3709
  %r3710 = load i64, ptr %t3709
  %r3711 = load i64, ptr %t3465
  store i64 %r3711, ptr %t3712
  %r3713 = load i64, ptr %t3712
  %r3714 = call i64 @rt_push_digits_neg(i64 %r3710,i64 %r3713)
  store i64 %r3714, ptr %t3715
  store i64 0, ptr %t3716
  %r3717 = load i64, ptr %t3716
  ret i64 %r3717
L3718:
  store i64 0, ptr %t3697
  br label %L3700
L3700:
  %r3719 = load i64, ptr %t3463
  store i64 %r3719, ptr %t3720
  %r3721 = load i64, ptr %t3720
  %r3722 = load i64, ptr %t3465
  store i64 %r3722, ptr %t3723
  %r3724 = load i64, ptr %t3723
  %r3725 = call i64 @rt_push_digits(i64 %r3721,i64 %r3724)
  store i64 %r3725, ptr %t3726
  store i64 0, ptr %t3727
  %r3728 = load i64, ptr %t3727
  ret i64 %r3728
}
define i64 @rt_str_equal(i64 %a99,i64 %a100) {
entry:
  %t3729 = alloca i64
  %t3730 = alloca i64
  %t3732 = alloca i64
  %t3735 = alloca i64
  %t3737 = alloca i64
  %t3739 = alloca i64
  %t3742 = alloca i64
  %t3744 = alloca i64
  %t3746 = alloca i64
  %t3749 = alloca i64
  %t3751 = alloca i64
  %t3753 = alloca i64
  %t3755 = alloca i64
  %t3758 = alloca i64
  %t3763 = alloca i64
  %t3770 = alloca i64
  %t3766 = alloca i64
  %t3774 = alloca i64
  %t3775 = alloca i64
  %t3780 = alloca i64
  %t3787 = alloca i64
  %t3783 = alloca i64
  %t3791 = alloca i64
  %t3792 = alloca i64
  %t3796 = alloca i64
  %t3799 = alloca i64
  %t3802 = alloca i64
  %t3803 = alloca i64
  %t3807 = alloca i64
  %t3810 = alloca i64
  %t3813 = alloca i64
  %t3820 = alloca i64
  %t3822 = alloca i64
  %t3824 = alloca i64
  %t3825 = alloca i64
  %t3830 = alloca i64
  %t3837 = alloca i64
  %t3833 = alloca i64
  %t3840 = alloca i64
  store i64 %a99, ptr %t3729
  store i64 %a100, ptr %t3730
  %r3731 = load i64, ptr %t3729
  store i64 %r3731, ptr %t3732
  %r3733 = load i64, ptr %t3732
  %r3734 = call i64 @rt_sv_obj(i64 %r3733)
  store i64 %r3734, ptr %t3735
  %r3736 = load i64, ptr %t3735
  store i64 %r3736, ptr %t3737
  %r3738 = load i64, ptr %t3730
  store i64 %r3738, ptr %t3739
  %r3740 = load i64, ptr %t3739
  %r3741 = call i64 @rt_sv_obj(i64 %r3740)
  store i64 %r3741, ptr %t3742
  %r3743 = load i64, ptr %t3742
  store i64 %r3743, ptr %t3744
  %r3745 = load i64, ptr %t3737
  store i64 %r3745, ptr %t3746
  %r3747 = load i64, ptr %t3746
  %r3748 = call i64 @rt_peek(i64 %r3747)
  store i64 %r3748, ptr %t3749
  %r3750 = load i64, ptr %t3749
  store i64 %r3750, ptr %t3751
  %r3752 = load i64, ptr %t3751
  store i64 %r3752, ptr %t3753
  %r3754 = load i64, ptr %t3744
  store i64 %r3754, ptr %t3755
  %r3756 = load i64, ptr %t3755
  %r3757 = call i64 @rt_peek(i64 %r3756)
  store i64 %r3757, ptr %t3758
  %r3759 = load i64, ptr %t3753
  %r3760 = load i64, ptr %t3758
  %r3761 = icmp ne i64 %r3759, %r3760
  %r3762 = zext i1 %r3761 to i64
  store i64 %r3762, ptr %t3763
  %r3764 = load i64, ptr %t3763
  %r3765 = icmp ne i64 %r3764, 0
  store i64 zeroinitializer, ptr %t3766
  br i1 %r3765, label %L3767, label %L3769
L3767:
  store i64 0, ptr %t3770
  %r3771 = load i64, ptr %t3770
  ret i64 %r3771
L3772:
  store i64 0, ptr %t3766
  br label %L3769
L3769:
  %r3773 = load i64, ptr %t3751
  store i64 %r3773, ptr %t3774
  store i64 0, ptr %t3775
  %r3776 = load i64, ptr %t3774
  %r3777 = load i64, ptr %t3775
  %r3778 = icmp eq i64 %r3776, %r3777
  %r3779 = zext i1 %r3778 to i64
  store i64 %r3779, ptr %t3780
  %r3781 = load i64, ptr %t3780
  %r3782 = icmp ne i64 %r3781, 0
  store i64 zeroinitializer, ptr %t3783
  br i1 %r3782, label %L3784, label %L3786
L3784:
  store i64 1, ptr %t3787
  %r3788 = load i64, ptr %t3787
  ret i64 %r3788
L3789:
  store i64 0, ptr %t3783
  br label %L3786
L3786:
  %r3790 = load i64, ptr %t3737
  store i64 %r3790, ptr %t3791
  store i64 16, ptr %t3792
  %r3793 = load i64, ptr %t3791
  %r3794 = load i64, ptr %t3792
  %r3795 = call i64 @rt_wadd(i64 %r3793, i64 %r3794, i64 7)
  store i64 %r3795, ptr %t3796
  %r3797 = load i64, ptr %t3796
  %r3798 = call i64 @rt_peek(i64 %r3797)
  store i64 %r3798, ptr %t3799
  %r3800 = load i64, ptr %t3799
  %r3801 = load i64, ptr %t3744
  store i64 %r3801, ptr %t3802
  store i64 16, ptr %t3803
  %r3804 = load i64, ptr %t3802
  %r3805 = load i64, ptr %t3803
  %r3806 = call i64 @rt_wadd(i64 %r3804, i64 %r3805, i64 7)
  store i64 %r3806, ptr %t3807
  %r3808 = load i64, ptr %t3807
  %r3809 = call i64 @rt_peek(i64 %r3808)
  store i64 %r3809, ptr %t3810
  %r3811 = load i64, ptr %t3810
  %r3812 = load i64, ptr %t3751
  store i64 %r3812, ptr %t3813
  %r3814 = load i64, ptr %t3813
  %r3815 = load i64, ptr %t3799
  %r3816 = load i64, ptr %t3810
  %r3817 = load i64, ptr %t3813
  %r3818 = call i32 @memcmp(i64 %r3815, i64 %r3816, i64 %r3817)
  %r3819 = sext i32 %r3818 to i64
  store i64 %r3819, ptr %t3820
  %r3821 = load i64, ptr %t3820
  store i64 %r3821, ptr %t3822
  %r3823 = load i64, ptr %t3822
  store i64 %r3823, ptr %t3824
  store i64 0, ptr %t3825
  %r3826 = load i64, ptr %t3824
  %r3827 = load i64, ptr %t3825
  %r3828 = icmp eq i64 %r3826, %r3827
  %r3829 = zext i1 %r3828 to i64
  store i64 %r3829, ptr %t3830
  %r3831 = load i64, ptr %t3830
  %r3832 = icmp ne i64 %r3831, 0
  store i64 zeroinitializer, ptr %t3833
  br i1 %r3832, label %L3834, label %L3836
L3834:
  store i64 1, ptr %t3837
  %r3838 = load i64, ptr %t3837
  ret i64 %r3838
L3839:
  store i64 0, ptr %t3833
  br label %L3836
L3836:
  store i64 0, ptr %t3840
  %r3841 = load i64, ptr %t3840
  ret i64 %r3841
}
define i64 @rt_str_say(i64 %a101) {
entry:
  %t3842 = alloca i64
  %t3844 = alloca i64
  %t3847 = alloca i64
  %t3849 = alloca i64
  %t3851 = alloca i64
  %t3854 = alloca i64
  %t3856 = alloca i64
  %t3858 = alloca i64
  %t3859 = alloca i64
  %t3863 = alloca i64
  %t3866 = alloca i64
  %t3868 = alloca i64
  %t3869 = alloca i64
  %t3871 = alloca i64
  %t3876 = alloca i64
  %t3878 = alloca i64
  %t3883 = alloca i64
  %t3887 = alloca i64
  %t3889 = alloca i64
  %t3893 = alloca i64
  %t3896 = alloca i64
  %t3899 = alloca i64
  %t3900 = alloca i64
  %t3904 = alloca i64
  %t3906 = alloca i64
  %t3909 = alloca i64
  %t3910 = alloca i64
  store i64 %a101, ptr %t3842
  %r3843 = load i64, ptr %t3842
  store i64 %r3843, ptr %t3844
  %r3845 = load i64, ptr %t3844
  %r3846 = call i64 @rt_sv_obj(i64 %r3845)
  store i64 %r3846, ptr %t3847
  %r3848 = load i64, ptr %t3847
  store i64 %r3848, ptr %t3849
  %r3850 = load i64, ptr %t3849
  store i64 %r3850, ptr %t3851
  %r3852 = load i64, ptr %t3851
  %r3853 = call i64 @rt_peek(i64 %r3852)
  store i64 %r3853, ptr %t3854
  %r3855 = load i64, ptr %t3854
  store i64 %r3855, ptr %t3856
  %r3857 = load i64, ptr %t3849
  store i64 %r3857, ptr %t3858
  store i64 16, ptr %t3859
  %r3860 = load i64, ptr %t3858
  %r3861 = load i64, ptr %t3859
  %r3862 = call i64 @rt_wadd(i64 %r3860, i64 %r3861, i64 7)
  store i64 %r3862, ptr %t3863
  %r3864 = load i64, ptr %t3863
  %r3865 = call i64 @rt_peek(i64 %r3864)
  store i64 %r3865, ptr %t3866
  %r3867 = load i64, ptr %t3866
  store i64 %r3867, ptr %t3868
  store i64 0, ptr %t3869
  %r3870 = load i64, ptr %t3869
  store i64 %r3870, ptr %t3871
  br label %L3872
L3872:
  %r3875 = load i64, ptr %t3871
  store i64 %r3875, ptr %t3876
  %r3877 = load i64, ptr %t3856
  store i64 %r3877, ptr %t3878
  %r3879 = load i64, ptr %t3876
  %r3880 = load i64, ptr %t3878
  %r3881 = icmp slt i64 %r3879, %r3880
  %r3882 = zext i1 %r3881 to i64
  store i64 %r3882, ptr %t3883
  %r3884 = load i64, ptr %t3883
  %r3885 = icmp ne i64 %r3884, 0
  br i1 %r3885, label %L3873, label %L3874
L3873:
  %r3886 = load i64, ptr %t3868
  store i64 %r3886, ptr %t3887
  %r3888 = load i64, ptr %t3871
  store i64 %r3888, ptr %t3889
  %r3890 = load i64, ptr %t3887
  %r3891 = load i64, ptr %t3889
  %r3892 = call i64 @rt_wadd(i64 %r3890, i64 %r3891, i64 7)
  store i64 %r3892, ptr %t3893
  %r3894 = load i64, ptr %t3893
  %r3895 = call i64 @rt_peek8(i64 %r3894)
  store i64 %r3895, ptr %t3896
  %r3897 = load i64, ptr %t3896
  %r3898 = call i64 @rt_out(i64 %r3897)
  store i64 %r3898, ptr %t3899
  store i64 1, ptr %t3900
  %r3901 = load i64, ptr %t3871
  %r3902 = load i64, ptr %t3900
  %r3903 = call i64 @rt_wadd(i64 %r3901, i64 %r3902, i64 7)
  store i64 %r3903, ptr %t3904
  %r3905 = load i64, ptr %t3904
  store i64 %r3905, ptr %t3871
  br label %L3872
L3874:
  store i64 10, ptr %t3906
  %r3907 = load i64, ptr %t3906
  %r3908 = call i64 @rt_out(i64 %r3907)
  store i64 %r3908, ptr %t3909
  store i64 0, ptr %t3910
  %r3911 = load i64, ptr %t3910
  ret i64 %r3911
}
define i64 @rt_display(i64 %a102,i64 %a103) {
entry:
  %t3912 = alloca i64
  %t3913 = alloca i64
  %t3915 = alloca i64
  %t3917 = alloca i64
  %t3919 = alloca i64
  %t3922 = alloca i64
  %t3925 = alloca i64
  %t3928 = alloca i64
  %t3930 = alloca i64
  %t3933 = alloca i64
  %t3935 = alloca i64
  %t3938 = alloca i64
  %t3939 = alloca i64
  store i64 %a102, ptr %t3912
  store i64 %a103, ptr %t3913
  %r3914 = call i64 @rt_str_new()
  store i64 %r3914, ptr %t3915
  %r3916 = load i64, ptr %t3915
  store i64 %r3916, ptr %t3917
  %r3918 = load i64, ptr %t3917
  store i64 %r3918, ptr %t3919
  %r3920 = load i64, ptr %t3919
  %r3921 = load i64, ptr %t3913
  store i64 %r3921, ptr %t3922
  %r3923 = load i64, ptr %t3922
  %r3924 = load i64, ptr %t3912
  store i64 %r3924, ptr %t3925
  %r3926 = load i64, ptr %t3925
  %r3927 = call i64 @rt_str_push_value(i64 %r3920,i64 %r3923,i64 %r3926)
  store i64 %r3927, ptr %t3928
  %r3929 = load i64, ptr %t3917
  store i64 %r3929, ptr %t3930
  %r3931 = load i64, ptr %t3930
  %r3932 = call i64 @rt_str_say(i64 %r3931)
  store i64 %r3932, ptr %t3933
  %r3934 = load i64, ptr %t3917
  store i64 %r3934, ptr %t3935
  %r3936 = load i64, ptr %t3935
  %r3937 = call i64 @rt_str_free(i64 %r3936)
  store i64 %r3937, ptr %t3938
  store i64 0, ptr %t3939
  %r3940 = load i64, ptr %t3939
  ret i64 %r3940
}
define i64 @rt_v_slot(i64 %a104) {
entry:
  %t3941 = alloca i64
  %t3942 = alloca i64
  %t3945 = alloca i64
  %t3947 = alloca i64
  %t3948 = alloca i64
  %t3952 = alloca i64
  %t3956 = alloca i64
  store i64 %a104, ptr %t3941
  store i64 5, ptr %t3942
  %r3943 = load i64, ptr %t3942
  %r3944 = call i64 @rt_st(i64 %r3943)
  store i64 %r3944, ptr %t3945
  %r3946 = load i64, ptr %t3941
  store i64 %r3946, ptr %t3947
  store i64 32, ptr %t3948
  %r3949 = load i64, ptr %t3947
  %r3950 = load i64, ptr %t3948
  %r3951 = call i64 @rt_wmul(i64 %r3949, i64 %r3950, i64 7)
  store i64 %r3951, ptr %t3952
  %r3953 = load i64, ptr %t3945
  %r3954 = load i64, ptr %t3952
  %r3955 = call i64 @rt_wadd(i64 %r3953, i64 %r3954, i64 7)
  store i64 %r3955, ptr %t3956
  %r3957 = load i64, ptr %t3956
  ret i64 %r3957
}
define i64 @rt_vec_new() {
entry:
  %t3958 = alloca i64
  %t3960 = alloca i64
  %t3963 = alloca i64
  %t3964 = alloca i64
  %t3968 = alloca i64
  %t3971 = alloca i64
  %t3972 = alloca i64
  %t3975 = alloca i64
  %t3976 = alloca i64
  %t3980 = alloca i64
  %t3982 = alloca i64
  %t3984 = alloca i64
  %t3985 = alloca i64
  %t3990 = alloca i64
  %t3998 = alloca i64
  %t4001 = alloca i64
  %t4003 = alloca i64
  %t4004 = alloca i64
  %t4007 = alloca i64
  %t4010 = alloca i64
  %t4011 = alloca i64
  %t4015 = alloca i64
  %t4018 = alloca i64
  %t4020 = alloca i64
  %t4022 = alloca i64
  %t4025 = alloca i64
  %t4027 = alloca i64
  %t4028 = alloca i64
  %t4032 = alloca i64
  %t4034 = alloca i64
  %t4037 = alloca i64
  %t4039 = alloca i64
  %t4040 = alloca i64
  %t4044 = alloca i64
  %t4046 = alloca i64
  %t4049 = alloca i64
  %t4051 = alloca i64
  %t4052 = alloca i64
  %t4056 = alloca i64
  %t4058 = alloca i64
  %t4061 = alloca i64
  %t4063 = alloca i64
  %t3993 = alloca i64
  %t4066 = alloca i64
  %t4069 = alloca i64
  %t4070 = alloca i64
  %t4073 = alloca i64
  %t4078 = alloca i64
  %t4085 = alloca i64
  %t4088 = alloca i64
  %t4089 = alloca i64
  %t4093 = alloca i64
  %t4095 = alloca i64
  %t4096 = alloca i64
  %t4099 = alloca i64
  %t4100 = alloca i64
  %t4105 = alloca i64
  %t4112 = alloca i64
  %t4108 = alloca i64
  %t4115 = alloca i64
  %t4117 = alloca i64
  %t4118 = alloca i64
  %t4122 = alloca i64
  %t4127 = alloca i64
  %t4135 = alloca i64
  %t4130 = alloca i64
  %t4136 = alloca i64
  %t4138 = alloca i64
  %t4141 = alloca i64
  %t4144 = alloca i64
  %t4145 = alloca i64
  %t4149 = alloca i64
  %t4152 = alloca i64
  %t4155 = alloca i64
  %t4156 = alloca i64
  %t4159 = alloca i64
  %t4162 = alloca i64
  %t4081 = alloca i64
  %t4163 = alloca i64
  %t4166 = alloca i64
  %t4168 = alloca i64
  %t4170 = alloca i64
  %t4173 = alloca i64
  %t4175 = alloca i64
  %t4177 = alloca i64
  %t4179 = alloca i64
  %t4182 = alloca i64
  %t4184 = alloca i64
  %t4185 = alloca i64
  %t4189 = alloca i64
  %t4191 = alloca i64
  %t4194 = alloca i64
  %t4196 = alloca i64
  %t4197 = alloca i64
  %t4201 = alloca i64
  %t4203 = alloca i64
  %t4206 = alloca i64
  %t4208 = alloca i64
  %t4209 = alloca i64
  %t4213 = alloca i64
  %t4215 = alloca i64
  %t4218 = alloca i64
  %t4219 = alloca i64
  %t4222 = alloca i64
  %t4223 = alloca i64
  %t4227 = alloca i64
  %t4230 = alloca i64
  %t4232 = alloca i64
  store i64 9, ptr %t3958
  %r3959 = load i64, ptr %t3958
  store i64 9, ptr %t3960
  %r3961 = load i64, ptr %t3960
  %r3962 = call i64 @rt_st(i64 %r3961)
  store i64 %r3962, ptr %t3963
  store i64 1, ptr %t3964
  %r3965 = load i64, ptr %t3963
  %r3966 = load i64, ptr %t3964
  %r3967 = call i64 @rt_wadd(i64 %r3965, i64 %r3966, i64 7)
  store i64 %r3967, ptr %t3968
  %r3969 = load i64, ptr %t3968
  %r3970 = call i64 @rt_set_st(i64 %r3959,i64 %r3969)
  store i64 %r3970, ptr %t3971
  store i64 8, ptr %t3972
  %r3973 = load i64, ptr %t3972
  %r3974 = call i64 @rt_st(i64 %r3973)
  store i64 %r3974, ptr %t3975
  store i64 1, ptr %t3976
  %r3977 = load i64, ptr %t3975
  %r3978 = load i64, ptr %t3976
  %r3979 = call i64 @rt_wsub(i64 %r3977, i64 %r3978, i64 7)
  store i64 %r3979, ptr %t3980
  %r3981 = load i64, ptr %t3980
  store i64 %r3981, ptr %t3982
  %r3983 = load i64, ptr %t3982
  store i64 %r3983, ptr %t3984
  store i64 0, ptr %t3985
  %r3986 = load i64, ptr %t3984
  %r3987 = load i64, ptr %t3985
  %r3988 = icmp sge i64 %r3986, %r3987
  %r3989 = zext i1 %r3988 to i64
  store i64 %r3989, ptr %t3990
  %r3991 = load i64, ptr %t3990
  %r3992 = icmp ne i64 %r3991, 0
  store i64 zeroinitializer, ptr %t3993
  br i1 %r3992, label %L3994, label %L3996
L3994:
  %r3997 = load i64, ptr %t3982
  store i64 %r3997, ptr %t3998
  %r3999 = load i64, ptr %t3998
  %r4000 = call i64 @rt_v_slot(i64 %r3999)
  store i64 %r4000, ptr %t4001
  %r4002 = load i64, ptr %t4001
  store i64 %r4002, ptr %t4003
  store i64 8, ptr %t4004
  %r4005 = load i64, ptr %t4004
  %r4006 = load i64, ptr %t4003
  store i64 %r4006, ptr %t4007
  %r4008 = load i64, ptr %t4007
  %r4009 = call i64 @rt_peek(i64 %r4008)
  store i64 %r4009, ptr %t4010
  store i64 1, ptr %t4011
  %r4012 = load i64, ptr %t4010
  %r4013 = load i64, ptr %t4011
  %r4014 = call i64 @rt_wadd(i64 %r4012, i64 %r4013, i64 7)
  store i64 %r4014, ptr %t4015
  %r4016 = load i64, ptr %t4015
  %r4017 = call i64 @rt_set_st(i64 %r4005,i64 %r4016)
  store i64 %r4017, ptr %t4018
  %r4019 = load i64, ptr %t4003
  store i64 %r4019, ptr %t4020
  %r4021 = load i64, ptr %t4020
  store i64 0, ptr %t4022
  %r4023 = load i64, ptr %t4022
  %r4024 = call i64 @rt_poke(i64 %r4021,i64 %r4023)
  store i64 %r4024, ptr %t4025
  %r4026 = load i64, ptr %t4003
  store i64 %r4026, ptr %t4027
  store i64 8, ptr %t4028
  %r4029 = load i64, ptr %t4027
  %r4030 = load i64, ptr %t4028
  %r4031 = call i64 @rt_wadd(i64 %r4029, i64 %r4030, i64 7)
  store i64 %r4031, ptr %t4032
  %r4033 = load i64, ptr %t4032
  store i64 0, ptr %t4034
  %r4035 = load i64, ptr %t4034
  %r4036 = call i64 @rt_poke(i64 %r4033,i64 %r4035)
  store i64 %r4036, ptr %t4037
  %r4038 = load i64, ptr %t4003
  store i64 %r4038, ptr %t4039
  store i64 16, ptr %t4040
  %r4041 = load i64, ptr %t4039
  %r4042 = load i64, ptr %t4040
  %r4043 = call i64 @rt_wadd(i64 %r4041, i64 %r4042, i64 7)
  store i64 %r4043, ptr %t4044
  %r4045 = load i64, ptr %t4044
  store i64 0, ptr %t4046
  %r4047 = load i64, ptr %t4046
  %r4048 = call i64 @rt_poke(i64 %r4045,i64 %r4047)
  store i64 %r4048, ptr %t4049
  %r4050 = load i64, ptr %t4003
  store i64 %r4050, ptr %t4051
  store i64 24, ptr %t4052
  %r4053 = load i64, ptr %t4051
  %r4054 = load i64, ptr %t4052
  %r4055 = call i64 @rt_wadd(i64 %r4053, i64 %r4054, i64 7)
  store i64 %r4055, ptr %t4056
  %r4057 = load i64, ptr %t4056
  store i64 0, ptr %t4058
  %r4059 = load i64, ptr %t4058
  %r4060 = call i64 @rt_poke(i64 %r4057,i64 %r4059)
  store i64 %r4060, ptr %t4061
  %r4062 = load i64, ptr %t3982
  store i64 %r4062, ptr %t4063
  %r4064 = load i64, ptr %t4063
  ret i64 %r4064
L4065:
  store i64 0, ptr %t3993
  br label %L3996
L3996:
  store i64 6, ptr %t4066
  %r4067 = load i64, ptr %t4066
  %r4068 = call i64 @rt_st(i64 %r4067)
  store i64 %r4068, ptr %t4069
  store i64 7, ptr %t4070
  %r4071 = load i64, ptr %t4070
  %r4072 = call i64 @rt_st(i64 %r4071)
  store i64 %r4072, ptr %t4073
  %r4074 = load i64, ptr %t4069
  %r4075 = load i64, ptr %t4073
  %r4076 = icmp eq i64 %r4074, %r4075
  %r4077 = zext i1 %r4076 to i64
  store i64 %r4077, ptr %t4078
  %r4079 = load i64, ptr %t4078
  %r4080 = icmp ne i64 %r4079, 0
  store i64 zeroinitializer, ptr %t4081
  br i1 %r4080, label %L4082, label %L4084
L4082:
  store i64 7, ptr %t4085
  %r4086 = load i64, ptr %t4085
  %r4087 = call i64 @rt_st(i64 %r4086)
  store i64 %r4087, ptr %t4088
  store i64 2, ptr %t4089
  %r4090 = load i64, ptr %t4088
  %r4091 = load i64, ptr %t4089
  %r4092 = call i64 @rt_wmul(i64 %r4090, i64 %r4091, i64 7)
  store i64 %r4092, ptr %t4093
  %r4094 = load i64, ptr %t4093
  store i64 %r4094, ptr %t4095
  store i64 7, ptr %t4096
  %r4097 = load i64, ptr %t4096
  %r4098 = call i64 @rt_st(i64 %r4097)
  store i64 %r4098, ptr %t4099
  store i64 16, ptr %t4100
  %r4101 = load i64, ptr %t4099
  %r4102 = load i64, ptr %t4100
  %r4103 = icmp slt i64 %r4101, %r4102
  %r4104 = zext i1 %r4103 to i64
  store i64 %r4104, ptr %t4105
  %r4106 = load i64, ptr %t4105
  %r4107 = icmp ne i64 %r4106, 0
  store i64 zeroinitializer, ptr %t4108
  br i1 %r4107, label %L4109, label %L4111
L4109:
  store i64 16, ptr %t4112
  %r4113 = load i64, ptr %t4112
  store i64 %r4113, ptr %t4095
  store i64 0, ptr %t4108
  br label %L4111
L4111:
  %r4114 = load i64, ptr %t4095
  store i64 %r4114, ptr %t4115
  %r4116 = call i64 @rt_max_word()
  store i64 %r4116, ptr %t4117
  store i64 32, ptr %t4118
  %r4119 = load i64, ptr %t4117
  %r4120 = load i64, ptr %t4118
  %r4121 = call i64 @rt_wquotient(i64 %r4119, i64 %r4120, i64 7)
  store i64 %r4121, ptr %t4122
  %r4123 = load i64, ptr %t4115
  %r4124 = load i64, ptr %t4122
  %r4125 = icmp sgt i64 %r4123, %r4124
  %r4126 = zext i1 %r4125 to i64
  store i64 %r4126, ptr %t4127
  %r4128 = load i64, ptr %t4127
  %r4129 = icmp ne i64 %r4128, 0
  store i64 zeroinitializer, ptr %t4130
  br i1 %r4129, label %L4131, label %L4133
L4131:
  %r4134 = call i64 @rt_sv_fail()
  store i64 %r4134, ptr %t4135
  store i64 0, ptr %t4130
  br label %L4133
L4133:
  store i64 5, ptr %t4136
  %r4137 = load i64, ptr %t4136
  store i64 5, ptr %t4138
  %r4139 = load i64, ptr %t4138
  %r4140 = call i64 @rt_st(i64 %r4139)
  store i64 %r4140, ptr %t4141
  %r4142 = load i64, ptr %t4141
  %r4143 = load i64, ptr %t4095
  store i64 %r4143, ptr %t4144
  store i64 32, ptr %t4145
  %r4146 = load i64, ptr %t4144
  %r4147 = load i64, ptr %t4145
  %r4148 = call i64 @rt_wmul(i64 %r4146, i64 %r4147, i64 7)
  store i64 %r4148, ptr %t4149
  %r4150 = load i64, ptr %t4149
  %r4151 = call i64 @rt_resize(i64 %r4142,i64 %r4150)
  store i64 %r4151, ptr %t4152
  %r4153 = load i64, ptr %t4152
  %r4154 = call i64 @rt_set_st(i64 %r4137,i64 %r4153)
  store i64 %r4154, ptr %t4155
  store i64 7, ptr %t4156
  %r4157 = load i64, ptr %t4156
  %r4158 = load i64, ptr %t4095
  store i64 %r4158, ptr %t4159
  %r4160 = load i64, ptr %t4159
  %r4161 = call i64 @rt_set_st(i64 %r4157,i64 %r4160)
  store i64 %r4161, ptr %t4162
  store i64 0, ptr %t4081
  br label %L4084
L4084:
  store i64 6, ptr %t4163
  %r4164 = load i64, ptr %t4163
  %r4165 = call i64 @rt_st(i64 %r4164)
  store i64 %r4165, ptr %t4166
  %r4167 = load i64, ptr %t4166
  store i64 %r4167, ptr %t4168
  %r4169 = load i64, ptr %t4168
  store i64 %r4169, ptr %t4170
  %r4171 = load i64, ptr %t4170
  %r4172 = call i64 @rt_v_slot(i64 %r4171)
  store i64 %r4172, ptr %t4173
  %r4174 = load i64, ptr %t4173
  store i64 %r4174, ptr %t4175
  %r4176 = load i64, ptr %t4175
  store i64 %r4176, ptr %t4177
  %r4178 = load i64, ptr %t4177
  store i64 0, ptr %t4179
  %r4180 = load i64, ptr %t4179
  %r4181 = call i64 @rt_poke(i64 %r4178,i64 %r4180)
  store i64 %r4181, ptr %t4182
  %r4183 = load i64, ptr %t4175
  store i64 %r4183, ptr %t4184
  store i64 8, ptr %t4185
  %r4186 = load i64, ptr %t4184
  %r4187 = load i64, ptr %t4185
  %r4188 = call i64 @rt_wadd(i64 %r4186, i64 %r4187, i64 7)
  store i64 %r4188, ptr %t4189
  %r4190 = load i64, ptr %t4189
  store i64 0, ptr %t4191
  %r4192 = load i64, ptr %t4191
  %r4193 = call i64 @rt_poke(i64 %r4190,i64 %r4192)
  store i64 %r4193, ptr %t4194
  %r4195 = load i64, ptr %t4175
  store i64 %r4195, ptr %t4196
  store i64 16, ptr %t4197
  %r4198 = load i64, ptr %t4196
  %r4199 = load i64, ptr %t4197
  %r4200 = call i64 @rt_wadd(i64 %r4198, i64 %r4199, i64 7)
  store i64 %r4200, ptr %t4201
  %r4202 = load i64, ptr %t4201
  store i64 0, ptr %t4203
  %r4204 = load i64, ptr %t4203
  %r4205 = call i64 @rt_poke(i64 %r4202,i64 %r4204)
  store i64 %r4205, ptr %t4206
  %r4207 = load i64, ptr %t4175
  store i64 %r4207, ptr %t4208
  store i64 24, ptr %t4209
  %r4210 = load i64, ptr %t4208
  %r4211 = load i64, ptr %t4209
  %r4212 = call i64 @rt_wadd(i64 %r4210, i64 %r4211, i64 7)
  store i64 %r4212, ptr %t4213
  %r4214 = load i64, ptr %t4213
  store i64 0, ptr %t4215
  %r4216 = load i64, ptr %t4215
  %r4217 = call i64 @rt_poke(i64 %r4214,i64 %r4216)
  store i64 %r4217, ptr %t4218
  store i64 6, ptr %t4219
  %r4220 = load i64, ptr %t4219
  %r4221 = load i64, ptr %t4168
  store i64 %r4221, ptr %t4222
  store i64 1, ptr %t4223
  %r4224 = load i64, ptr %t4222
  %r4225 = load i64, ptr %t4223
  %r4226 = call i64 @rt_wadd(i64 %r4224, i64 %r4225, i64 7)
  store i64 %r4226, ptr %t4227
  %r4228 = load i64, ptr %t4227
  %r4229 = call i64 @rt_set_st(i64 %r4220,i64 %r4228)
  store i64 %r4229, ptr %t4230
  %r4231 = load i64, ptr %t4168
  store i64 %r4231, ptr %t4232
  %r4233 = load i64, ptr %t4232
  ret i64 %r4233
}
define i64 @rt_vec_obj(i64 %a105) {
entry:
  %t4234 = alloca i64
  %t4236 = alloca i64
  %t4237 = alloca i64
  %t4242 = alloca i64
  %t4244 = alloca i64
  %t4250 = alloca i64
  %t4251 = alloca i64
  %t4254 = alloca i64
  %t4259 = alloca i64
  %t4268 = alloca i64
  %t4270 = alloca i64
  %t4272 = alloca i64
  %t4263 = alloca i64
  %t4274 = alloca i64
  %t4277 = alloca i64
  %t4279 = alloca i64
  %t4281 = alloca i64
  %t4282 = alloca i64
  %t4286 = alloca i64
  %t4289 = alloca i64
  %t4290 = alloca i64
  %t4295 = alloca i64
  %t4303 = alloca i64
  %t4305 = alloca i64
  %t4307 = alloca i64
  %t4298 = alloca i64
  %t4309 = alloca i64
  store i64 %a105, ptr %t4234
  %r4235 = load i64, ptr %t4234
  store i64 %r4235, ptr %t4236
  store i64 0, ptr %t4237
  %r4238 = load i64, ptr %t4236
  %r4239 = load i64, ptr %t4237
  %r4240 = icmp slt i64 %r4238, %r4239
  %r4241 = zext i1 %r4240 to i64
  store i64 %r4241, ptr %t4242
  %r4243 = load i64, ptr %t4242
  store i64 %r4243, ptr %t4244
  %r4245 = load i64, ptr %t4244
  %r4246 = icmp ne i64 %r4245, 0
  br i1 %r4246, label %L4248, label %L4247
L4247:
  %r4249 = load i64, ptr %t4234
  store i64 %r4249, ptr %t4250
  store i64 6, ptr %t4251
  %r4252 = load i64, ptr %t4251
  %r4253 = call i64 @rt_st(i64 %r4252)
  store i64 %r4253, ptr %t4254
  %r4255 = load i64, ptr %t4250
  %r4256 = load i64, ptr %t4254
  %r4257 = icmp sge i64 %r4255, %r4256
  %r4258 = zext i1 %r4257 to i64
  store i64 %r4258, ptr %t4259
  %r4260 = load i64, ptr %t4259
  store i64 %r4260, ptr %t4244
  br label %L4248
L4248:
  %r4261 = load i64, ptr %t4244
  %r4262 = icmp ne i64 %r4261, 0
  store i64 zeroinitializer, ptr %t4263
  br i1 %r4262, label %L4264, label %L4266
L4264:
  %r4267 = call i64 @rt_m_prefix()
  store i64 %r4267, ptr %t4268
  %r4269 = call i64 @rt_m_vec_range()
  store i64 %r4269, ptr %t4270
  %r4271 = call i64 @rt_die()
  store i64 %r4271, ptr %t4272
  store i64 0, ptr %t4263
  br label %L4266
L4266:
  %r4273 = load i64, ptr %t4234
  store i64 %r4273, ptr %t4274
  %r4275 = load i64, ptr %t4274
  %r4276 = call i64 @rt_v_slot(i64 %r4275)
  store i64 %r4276, ptr %t4277
  %r4278 = load i64, ptr %t4277
  store i64 %r4278, ptr %t4279
  %r4280 = load i64, ptr %t4279
  store i64 %r4280, ptr %t4281
  store i64 8, ptr %t4282
  %r4283 = load i64, ptr %t4281
  %r4284 = load i64, ptr %t4282
  %r4285 = call i64 @rt_wadd(i64 %r4283, i64 %r4284, i64 7)
  store i64 %r4285, ptr %t4286
  %r4287 = load i64, ptr %t4286
  %r4288 = call i64 @rt_peek(i64 %r4287)
  store i64 %r4288, ptr %t4289
  store i64 -1, ptr %t4290
  %r4291 = load i64, ptr %t4289
  %r4292 = load i64, ptr %t4290
  %r4293 = icmp eq i64 %r4291, %r4292
  %r4294 = zext i1 %r4293 to i64
  store i64 %r4294, ptr %t4295
  %r4296 = load i64, ptr %t4295
  %r4297 = icmp ne i64 %r4296, 0
  store i64 zeroinitializer, ptr %t4298
  br i1 %r4297, label %L4299, label %L4301
L4299:
  %r4302 = call i64 @rt_m_prefix()
  store i64 %r4302, ptr %t4303
  %r4304 = call i64 @rt_m_vec_freed()
  store i64 %r4304, ptr %t4305
  %r4306 = call i64 @rt_die()
  store i64 %r4306, ptr %t4307
  store i64 0, ptr %t4298
  br label %L4301
L4301:
  %r4308 = load i64, ptr %t4279
  store i64 %r4308, ptr %t4309
  %r4310 = load i64, ptr %t4309
  ret i64 %r4310
}
define i64 @rt_vec_drop_elem(i64 %a106,i64 %a107) {
entry:
  %t4311 = alloca i64
  %t4312 = alloca i64
  %t4314 = alloca i64
  %t4315 = alloca i64
  %t4320 = alloca i64
  %t4328 = alloca i64
  %t4331 = alloca i64
  %t4333 = alloca i64
  %t4334 = alloca i64
  %t4339 = alloca i64
  %t4347 = alloca i64
  %t4350 = alloca i64
  %t4352 = alloca i64
  %t4353 = alloca i64
  %t4358 = alloca i64
  %t4365 = alloca i64
  %t4368 = alloca i64
  %t4369 = alloca i64
  %t4374 = alloca i64
  %t4382 = alloca i64
  %t4384 = alloca i64
  %t4386 = alloca i64
  %t4377 = alloca i64
  %t4387 = alloca i64
  %t4390 = alloca i64
  %t4393 = alloca i64
  %t4396 = alloca i64
  %t4361 = alloca i64
  %t4342 = alloca i64
  %t4323 = alloca i64
  store i64 %a106, ptr %t4311
  store i64 %a107, ptr %t4312
  %r4313 = load i64, ptr %t4311
  store i64 %r4313, ptr %t4314
  store i64 3, ptr %t4315
  %r4316 = load i64, ptr %t4314
  %r4317 = load i64, ptr %t4315
  %r4318 = icmp eq i64 %r4316, %r4317
  %r4319 = zext i1 %r4318 to i64
  store i64 %r4319, ptr %t4320
  %r4321 = load i64, ptr %t4320
  %r4322 = icmp ne i64 %r4321, 0
  store i64 zeroinitializer, ptr %t4323
  br i1 %r4322, label %L4324, label %L4325
L4324:
  %r4327 = load i64, ptr %t4312
  store i64 %r4327, ptr %t4328
  %r4329 = load i64, ptr %t4328
  %r4330 = call i64 @rt_str_free(i64 %r4329)
  store i64 %r4330, ptr %t4331
  store i64 0, ptr %t4323
  br label %L4326
L4325:
  %r4332 = load i64, ptr %t4311
  store i64 %r4332, ptr %t4333
  store i64 1000000, ptr %t4334
  %r4335 = load i64, ptr %t4333
  %r4336 = load i64, ptr %t4334
  %r4337 = icmp sge i64 %r4335, %r4336
  %r4338 = zext i1 %r4337 to i64
  store i64 %r4338, ptr %t4339
  %r4340 = load i64, ptr %t4339
  %r4341 = icmp ne i64 %r4340, 0
  store i64 zeroinitializer, ptr %t4342
  br i1 %r4341, label %L4343, label %L4344
L4343:
  %r4346 = load i64, ptr %t4312
  store i64 %r4346, ptr %t4347
  %r4348 = load i64, ptr %t4347
  %r4349 = call i64 @rt_vec_free(i64 %r4348)
  store i64 %r4349, ptr %t4350
  store i64 0, ptr %t4342
  br label %L4345
L4344:
  %r4351 = load i64, ptr %t4311
  store i64 %r4351, ptr %t4352
  store i64 1000, ptr %t4353
  %r4354 = load i64, ptr %t4352
  %r4355 = load i64, ptr %t4353
  %r4356 = icmp sge i64 %r4354, %r4355
  %r4357 = zext i1 %r4356 to i64
  store i64 %r4357, ptr %t4358
  %r4359 = load i64, ptr %t4358
  %r4360 = icmp ne i64 %r4359, 0
  store i64 zeroinitializer, ptr %t4361
  br i1 %r4360, label %L4362, label %L4364
L4362:
  store i64 12, ptr %t4365
  %r4366 = load i64, ptr %t4365
  %r4367 = call i64 @rt_st(i64 %r4366)
  store i64 %r4367, ptr %t4368
  store i64 0, ptr %t4369
  %r4370 = load i64, ptr %t4368
  %r4371 = load i64, ptr %t4369
  %r4372 = icmp eq i64 %r4370, %r4371
  %r4373 = zext i1 %r4372 to i64
  store i64 %r4373, ptr %t4374
  %r4375 = load i64, ptr %t4374
  %r4376 = icmp ne i64 %r4375, 0
  store i64 zeroinitializer, ptr %t4377
  br i1 %r4376, label %L4378, label %L4380
L4378:
  %r4381 = call i64 @rt_m_prefix()
  store i64 %r4381, ptr %t4382
  %r4383 = call i64 @rt_m_drop_hook()
  store i64 %r4383, ptr %t4384
  %r4385 = call i64 @rt_die()
  store i64 %r4385, ptr %t4386
  store i64 0, ptr %t4377
  br label %L4380
L4380:
  store i64 12, ptr %t4387
  %r4388 = load i64, ptr %t4387
  %r4389 = call i64 @rt_st(i64 %r4388)
  store i64 %r4389, ptr %t4390
  %r4391 = load i64, ptr %t4390
  %r4392 = load i64, ptr %t4311
  store i64 %r4392, ptr %t4393
  %r4394 = load i64, ptr %t4393
  %r4395 = load i64, ptr %t4312
  store i64 %r4395, ptr %t4396
  %r4397 = load i64, ptr %t4396
  %r4398 = load i64, ptr %t4390
  %r4399 = load i64, ptr %t4393
  %r4400 = load i64, ptr %t4396
  call void @tr_call2v(i64 %r4398, i64 %r4399, i64 %r4400)
  store i64 0, ptr %t4361
  br label %L4364
L4364:
  %r4401 = load i64, ptr %t4361
  store i64 %r4401, ptr %t4342
  br label %L4345
L4345:
  %r4402 = load i64, ptr %t4342
  store i64 %r4402, ptr %t4323
  br label %L4326
L4326:
  %r4403 = load i64, ptr %t4323
  ret i64 %r4403
}
define i64 @rt_vec_copy_elem(i64 %a108,i64 %a109) {
entry:
  %t4404 = alloca i64
  %t4405 = alloca i64
  %t4407 = alloca i64
  %t4408 = alloca i64
  %t4413 = alloca i64
  %t4421 = alloca i64
  %t4424 = alloca i64
  %t4416 = alloca i64
  %t4428 = alloca i64
  %t4429 = alloca i64
  %t4434 = alloca i64
  %t4442 = alloca i64
  %t4445 = alloca i64
  %t4437 = alloca i64
  %t4449 = alloca i64
  %t4450 = alloca i64
  %t4455 = alloca i64
  %t4462 = alloca i64
  %t4465 = alloca i64
  %t4466 = alloca i64
  %t4471 = alloca i64
  %t4479 = alloca i64
  %t4481 = alloca i64
  %t4483 = alloca i64
  %t4474 = alloca i64
  %t4484 = alloca i64
  %t4487 = alloca i64
  %t4490 = alloca i64
  %t4493 = alloca i64
  %t4499 = alloca i64
  %t4458 = alloca i64
  %t4503 = alloca i64
  store i64 %a108, ptr %t4404
  store i64 %a109, ptr %t4405
  %r4406 = load i64, ptr %t4404
  store i64 %r4406, ptr %t4407
  store i64 3, ptr %t4408
  %r4409 = load i64, ptr %t4407
  %r4410 = load i64, ptr %t4408
  %r4411 = icmp eq i64 %r4409, %r4410
  %r4412 = zext i1 %r4411 to i64
  store i64 %r4412, ptr %t4413
  %r4414 = load i64, ptr %t4413
  %r4415 = icmp ne i64 %r4414, 0
  store i64 zeroinitializer, ptr %t4416
  br i1 %r4415, label %L4417, label %L4419
L4417:
  %r4420 = load i64, ptr %t4405
  store i64 %r4420, ptr %t4421
  %r4422 = load i64, ptr %t4421
  %r4423 = call i64 @rt_str_copy(i64 %r4422)
  store i64 %r4423, ptr %t4424
  %r4425 = load i64, ptr %t4424
  ret i64 %r4425
L4426:
  store i64 0, ptr %t4416
  br label %L4419
L4419:
  %r4427 = load i64, ptr %t4404
  store i64 %r4427, ptr %t4428
  store i64 1000000, ptr %t4429
  %r4430 = load i64, ptr %t4428
  %r4431 = load i64, ptr %t4429
  %r4432 = icmp sge i64 %r4430, %r4431
  %r4433 = zext i1 %r4432 to i64
  store i64 %r4433, ptr %t4434
  %r4435 = load i64, ptr %t4434
  %r4436 = icmp ne i64 %r4435, 0
  store i64 zeroinitializer, ptr %t4437
  br i1 %r4436, label %L4438, label %L4440
L4438:
  %r4441 = load i64, ptr %t4405
  store i64 %r4441, ptr %t4442
  %r4443 = load i64, ptr %t4442
  %r4444 = call i64 @rt_vec_copy(i64 %r4443)
  store i64 %r4444, ptr %t4445
  %r4446 = load i64, ptr %t4445
  ret i64 %r4446
L4447:
  store i64 0, ptr %t4437
  br label %L4440
L4440:
  %r4448 = load i64, ptr %t4404
  store i64 %r4448, ptr %t4449
  store i64 1000, ptr %t4450
  %r4451 = load i64, ptr %t4449
  %r4452 = load i64, ptr %t4450
  %r4453 = icmp sge i64 %r4451, %r4452
  %r4454 = zext i1 %r4453 to i64
  store i64 %r4454, ptr %t4455
  %r4456 = load i64, ptr %t4455
  %r4457 = icmp ne i64 %r4456, 0
  store i64 zeroinitializer, ptr %t4458
  br i1 %r4457, label %L4459, label %L4461
L4459:
  store i64 11, ptr %t4462
  %r4463 = load i64, ptr %t4462
  %r4464 = call i64 @rt_st(i64 %r4463)
  store i64 %r4464, ptr %t4465
  store i64 0, ptr %t4466
  %r4467 = load i64, ptr %t4465
  %r4468 = load i64, ptr %t4466
  %r4469 = icmp eq i64 %r4467, %r4468
  %r4470 = zext i1 %r4469 to i64
  store i64 %r4470, ptr %t4471
  %r4472 = load i64, ptr %t4471
  %r4473 = icmp ne i64 %r4472, 0
  store i64 zeroinitializer, ptr %t4474
  br i1 %r4473, label %L4475, label %L4477
L4475:
  %r4478 = call i64 @rt_m_prefix()
  store i64 %r4478, ptr %t4479
  %r4480 = call i64 @rt_m_copy_hook()
  store i64 %r4480, ptr %t4481
  %r4482 = call i64 @rt_die()
  store i64 %r4482, ptr %t4483
  store i64 0, ptr %t4474
  br label %L4477
L4477:
  store i64 11, ptr %t4484
  %r4485 = load i64, ptr %t4484
  %r4486 = call i64 @rt_st(i64 %r4485)
  store i64 %r4486, ptr %t4487
  %r4488 = load i64, ptr %t4487
  %r4489 = load i64, ptr %t4404
  store i64 %r4489, ptr %t4490
  %r4491 = load i64, ptr %t4490
  %r4492 = load i64, ptr %t4405
  store i64 %r4492, ptr %t4493
  %r4494 = load i64, ptr %t4493
  %r4495 = load i64, ptr %t4487
  %r4496 = load i64, ptr %t4490
  %r4497 = load i64, ptr %t4493
  %r4498 = call i64 @tr_call2(i64 %r4495, i64 %r4496, i64 %r4497)
  store i64 %r4498, ptr %t4499
  %r4500 = load i64, ptr %t4499
  ret i64 %r4500
L4501:
  store i64 0, ptr %t4458
  br label %L4461
L4461:
  %r4502 = load i64, ptr %t4405
  store i64 %r4502, ptr %t4503
  %r4504 = load i64, ptr %t4503
  ret i64 %r4504
}
define i64 @rt_vec_free(i64 %a110) {
entry:
  %t4505 = alloca i64
  %t4507 = alloca i64
  %t4508 = alloca i64
  %t4513 = alloca i64
  %t4520 = alloca i64
  %t4516 = alloca i64
  %t4524 = alloca i64
  %t4527 = alloca i64
  %t4529 = alloca i64
  %t4531 = alloca i64
  %t4534 = alloca i64
  %t4536 = alloca i64
  %t4538 = alloca i64
  %t4539 = alloca i64
  %t4543 = alloca i64
  %t4546 = alloca i64
  %t4548 = alloca i64
  %t4549 = alloca i64
  %t4551 = alloca i64
  %t4556 = alloca i64
  %t4558 = alloca i64
  %t4563 = alloca i64
  %t4567 = alloca i64
  %t4570 = alloca i64
  %t4573 = alloca i64
  %t4574 = alloca i64
  %t4578 = alloca i64
  %t4581 = alloca i64
  %t4583 = alloca i64
  %t4584 = alloca i64
  %t4588 = alloca i64
  %t4592 = alloca i64
  %t4595 = alloca i64
  %t4598 = alloca i64
  %t4599 = alloca i64
  %t4603 = alloca i64
  %t4606 = alloca i64
  %t4609 = alloca i64
  %t4611 = alloca i64
  %t4613 = alloca i64
  %t4614 = alloca i64
  %t4618 = alloca i64
  %t4621 = alloca i64
  %t4625 = alloca i64
  %t4626 = alloca i64
  %t4630 = alloca i64
  %t4632 = alloca i64
  %t4635 = alloca i64
  %t4637 = alloca i64
  %t4638 = alloca i64
  %t4642 = alloca i64
  %t4644 = alloca i64
  %t4647 = alloca i64
  %t4649 = alloca i64
  %t4651 = alloca i64
  %t4654 = alloca i64
  %t4655 = alloca i64
  %t4659 = alloca i64
  %t4662 = alloca i64
  %t4663 = alloca i64
  %t4666 = alloca i64
  %t4667 = alloca i64
  %t4671 = alloca i64
  %t4674 = alloca i64
  %t4675 = alloca i64
  %t4677 = alloca i64
  %t4680 = alloca i64
  %t4681 = alloca i64
  %t4685 = alloca i64
  %t4688 = alloca i64
  %t4689 = alloca i64
  store i64 %a110, ptr %t4505
  %r4506 = load i64, ptr %t4505
  store i64 %r4506, ptr %t4507
  store i64 -1, ptr %t4508
  %r4509 = load i64, ptr %t4507
  %r4510 = load i64, ptr %t4508
  %r4511 = icmp eq i64 %r4509, %r4510
  %r4512 = zext i1 %r4511 to i64
  store i64 %r4512, ptr %t4513
  %r4514 = load i64, ptr %t4513
  %r4515 = icmp ne i64 %r4514, 0
  store i64 zeroinitializer, ptr %t4516
  br i1 %r4515, label %L4517, label %L4519
L4517:
  store i64 0, ptr %t4520
  %r4521 = load i64, ptr %t4520
  ret i64 %r4521
L4522:
  store i64 0, ptr %t4516
  br label %L4519
L4519:
  %r4523 = load i64, ptr %t4505
  store i64 %r4523, ptr %t4524
  %r4525 = load i64, ptr %t4524
  %r4526 = call i64 @rt_vec_obj(i64 %r4525)
  store i64 %r4526, ptr %t4527
  %r4528 = load i64, ptr %t4527
  store i64 %r4528, ptr %t4529
  %r4530 = load i64, ptr %t4529
  store i64 %r4530, ptr %t4531
  %r4532 = load i64, ptr %t4531
  %r4533 = call i64 @rt_peek(i64 %r4532)
  store i64 %r4533, ptr %t4534
  %r4535 = load i64, ptr %t4534
  store i64 %r4535, ptr %t4536
  %r4537 = load i64, ptr %t4529
  store i64 %r4537, ptr %t4538
  store i64 24, ptr %t4539
  %r4540 = load i64, ptr %t4538
  %r4541 = load i64, ptr %t4539
  %r4542 = call i64 @rt_wadd(i64 %r4540, i64 %r4541, i64 7)
  store i64 %r4542, ptr %t4543
  %r4544 = load i64, ptr %t4543
  %r4545 = call i64 @rt_peek(i64 %r4544)
  store i64 %r4545, ptr %t4546
  %r4547 = load i64, ptr %t4546
  store i64 %r4547, ptr %t4548
  store i64 0, ptr %t4549
  %r4550 = load i64, ptr %t4549
  store i64 %r4550, ptr %t4551
  br label %L4552
L4552:
  %r4555 = load i64, ptr %t4551
  store i64 %r4555, ptr %t4556
  %r4557 = load i64, ptr %t4536
  store i64 %r4557, ptr %t4558
  %r4559 = load i64, ptr %t4556
  %r4560 = load i64, ptr %t4558
  %r4561 = icmp slt i64 %r4559, %r4560
  %r4562 = zext i1 %r4561 to i64
  store i64 %r4562, ptr %t4563
  %r4564 = load i64, ptr %t4563
  %r4565 = icmp ne i64 %r4564, 0
  br i1 %r4565, label %L4553, label %L4554
L4553:
  %r4566 = load i64, ptr %t4548
  store i64 %r4566, ptr %t4567
  %r4568 = load i64, ptr %t4567
  %r4569 = load i64, ptr %t4505
  store i64 %r4569, ptr %t4570
  %r4571 = load i64, ptr %t4570
  %r4572 = call i64 @rt_v_slot(i64 %r4571)
  store i64 %r4572, ptr %t4573
  store i64 16, ptr %t4574
  %r4575 = load i64, ptr %t4573
  %r4576 = load i64, ptr %t4574
  %r4577 = call i64 @rt_wadd(i64 %r4575, i64 %r4576, i64 7)
  store i64 %r4577, ptr %t4578
  %r4579 = load i64, ptr %t4578
  %r4580 = call i64 @rt_peek(i64 %r4579)
  store i64 %r4580, ptr %t4581
  %r4582 = load i64, ptr %t4551
  store i64 %r4582, ptr %t4583
  store i64 8, ptr %t4584
  %r4585 = load i64, ptr %t4583
  %r4586 = load i64, ptr %t4584
  %r4587 = call i64 @rt_wmul(i64 %r4585, i64 %r4586, i64 7)
  store i64 %r4587, ptr %t4588
  %r4589 = load i64, ptr %t4581
  %r4590 = load i64, ptr %t4588
  %r4591 = call i64 @rt_wadd(i64 %r4589, i64 %r4590, i64 7)
  store i64 %r4591, ptr %t4592
  %r4593 = load i64, ptr %t4592
  %r4594 = call i64 @rt_peek(i64 %r4593)
  store i64 %r4594, ptr %t4595
  %r4596 = load i64, ptr %t4595
  %r4597 = call i64 @rt_vec_drop_elem(i64 %r4568,i64 %r4596)
  store i64 %r4597, ptr %t4598
  store i64 1, ptr %t4599
  %r4600 = load i64, ptr %t4551
  %r4601 = load i64, ptr %t4599
  %r4602 = call i64 @rt_wadd(i64 %r4600, i64 %r4601, i64 7)
  store i64 %r4602, ptr %t4603
  %r4604 = load i64, ptr %t4603
  store i64 %r4604, ptr %t4551
  br label %L4552
L4554:
  %r4605 = load i64, ptr %t4505
  store i64 %r4605, ptr %t4606
  %r4607 = load i64, ptr %t4606
  %r4608 = call i64 @rt_v_slot(i64 %r4607)
  store i64 %r4608, ptr %t4609
  %r4610 = load i64, ptr %t4609
  store i64 %r4610, ptr %t4611
  %r4612 = load i64, ptr %t4611
  store i64 %r4612, ptr %t4613
  store i64 16, ptr %t4614
  %r4615 = load i64, ptr %t4613
  %r4616 = load i64, ptr %t4614
  %r4617 = call i64 @rt_wadd(i64 %r4615, i64 %r4616, i64 7)
  store i64 %r4617, ptr %t4618
  %r4619 = load i64, ptr %t4618
  %r4620 = call i64 @rt_peek(i64 %r4619)
  store i64 %r4620, ptr %t4621
  %r4622 = load i64, ptr %t4621
  %r4623 = load i64, ptr %t4621
  call void @free(i64 %r4623)
  %r4624 = load i64, ptr %t4611
  store i64 %r4624, ptr %t4625
  store i64 16, ptr %t4626
  %r4627 = load i64, ptr %t4625
  %r4628 = load i64, ptr %t4626
  %r4629 = call i64 @rt_wadd(i64 %r4627, i64 %r4628, i64 7)
  store i64 %r4629, ptr %t4630
  %r4631 = load i64, ptr %t4630
  store i64 0, ptr %t4632
  %r4633 = load i64, ptr %t4632
  %r4634 = call i64 @rt_poke(i64 %r4631,i64 %r4633)
  store i64 %r4634, ptr %t4635
  %r4636 = load i64, ptr %t4611
  store i64 %r4636, ptr %t4637
  store i64 8, ptr %t4638
  %r4639 = load i64, ptr %t4637
  %r4640 = load i64, ptr %t4638
  %r4641 = call i64 @rt_wadd(i64 %r4639, i64 %r4640, i64 7)
  store i64 %r4641, ptr %t4642
  %r4643 = load i64, ptr %t4642
  store i64 -1, ptr %t4644
  %r4645 = load i64, ptr %t4644
  %r4646 = call i64 @rt_poke(i64 %r4643,i64 %r4645)
  store i64 %r4646, ptr %t4647
  %r4648 = load i64, ptr %t4611
  store i64 %r4648, ptr %t4649
  %r4650 = load i64, ptr %t4649
  store i64 8, ptr %t4651
  %r4652 = load i64, ptr %t4651
  %r4653 = call i64 @rt_st(i64 %r4652)
  store i64 %r4653, ptr %t4654
  store i64 1, ptr %t4655
  %r4656 = load i64, ptr %t4654
  %r4657 = load i64, ptr %t4655
  %r4658 = call i64 @rt_wsub(i64 %r4656, i64 %r4657, i64 7)
  store i64 %r4658, ptr %t4659
  %r4660 = load i64, ptr %t4659
  %r4661 = call i64 @rt_poke(i64 %r4650,i64 %r4660)
  store i64 %r4661, ptr %t4662
  store i64 8, ptr %t4663
  %r4664 = load i64, ptr %t4663
  %r4665 = load i64, ptr %t4505
  store i64 %r4665, ptr %t4666
  store i64 1, ptr %t4667
  %r4668 = load i64, ptr %t4666
  %r4669 = load i64, ptr %t4667
  %r4670 = call i64 @rt_wadd(i64 %r4668, i64 %r4669, i64 7)
  store i64 %r4670, ptr %t4671
  %r4672 = load i64, ptr %t4671
  %r4673 = call i64 @rt_set_st(i64 %r4664,i64 %r4672)
  store i64 %r4673, ptr %t4674
  store i64 9, ptr %t4675
  %r4676 = load i64, ptr %t4675
  store i64 9, ptr %t4677
  %r4678 = load i64, ptr %t4677
  %r4679 = call i64 @rt_st(i64 %r4678)
  store i64 %r4679, ptr %t4680
  store i64 1, ptr %t4681
  %r4682 = load i64, ptr %t4680
  %r4683 = load i64, ptr %t4681
  %r4684 = call i64 @rt_wsub(i64 %r4682, i64 %r4683, i64 7)
  store i64 %r4684, ptr %t4685
  %r4686 = load i64, ptr %t4685
  %r4687 = call i64 @rt_set_st(i64 %r4676,i64 %r4686)
  store i64 %r4687, ptr %t4688
  store i64 0, ptr %t4689
  %r4690 = load i64, ptr %t4689
  ret i64 %r4690
}
define i64 @rt_vec_len(i64 %a111) {
entry:
  %t4691 = alloca i64
  %t4693 = alloca i64
  %t4696 = alloca i64
  %t4699 = alloca i64
  store i64 %a111, ptr %t4691
  %r4692 = load i64, ptr %t4691
  store i64 %r4692, ptr %t4693
  %r4694 = load i64, ptr %t4693
  %r4695 = call i64 @rt_vec_obj(i64 %r4694)
  store i64 %r4695, ptr %t4696
  %r4697 = load i64, ptr %t4696
  %r4698 = call i64 @rt_peek(i64 %r4697)
  store i64 %r4698, ptr %t4699
  %r4700 = load i64, ptr %t4699
  ret i64 %r4700
}
define i64 @rt_vec_push(i64 %a112,i64 %a113) {
entry:
  %t4701 = alloca i64
  %t4702 = alloca i64
  %t4704 = alloca i64
  %t4707 = alloca i64
  %t4709 = alloca i64
  %t4711 = alloca i64
  %t4714 = alloca i64
  %t4716 = alloca i64
  %t4718 = alloca i64
  %t4719 = alloca i64
  %t4723 = alloca i64
  %t4725 = alloca i64
  %t4726 = alloca i64
  %t4730 = alloca i64
  %t4733 = alloca i64
  %t4738 = alloca i64
  %t4746 = alloca i64
  %t4747 = alloca i64
  %t4751 = alloca i64
  %t4754 = alloca i64
  %t4757 = alloca i64
  %t4758 = alloca i64
  %t4762 = alloca i64
  %t4764 = alloca i64
  %t4767 = alloca i64
  %t4769 = alloca i64
  %t4771 = alloca i64
  %t4773 = alloca i64
  %t4774 = alloca i64
  %t4778 = alloca i64
  %t4783 = alloca i64
  %t4791 = alloca i64
  %t4786 = alloca i64
  %t4793 = alloca i64
  %t4794 = alloca i64
  %t4798 = alloca i64
  %t4801 = alloca i64
  %t4802 = alloca i64
  %t4806 = alloca i64
  %t4809 = alloca i64
  %t4812 = alloca i64
  %t4813 = alloca i64
  %t4817 = alloca i64
  %t4820 = alloca i64
  %t4823 = alloca i64
  %t4825 = alloca i64
  %t4826 = alloca i64
  %t4830 = alloca i64
  %t4833 = alloca i64
  %t4836 = alloca i64
  %t4741 = alloca i64
  %t4838 = alloca i64
  %t4839 = alloca i64
  %t4843 = alloca i64
  %t4846 = alloca i64
  %t4848 = alloca i64
  %t4849 = alloca i64
  %t4853 = alloca i64
  %t4857 = alloca i64
  %t4860 = alloca i64
  %t4863 = alloca i64
  %t4865 = alloca i64
  %t4868 = alloca i64
  %t4869 = alloca i64
  %t4873 = alloca i64
  %t4876 = alloca i64
  %t4877 = alloca i64
  store i64 %a112, ptr %t4701
  store i64 %a113, ptr %t4702
  %r4703 = load i64, ptr %t4701
  store i64 %r4703, ptr %t4704
  %r4705 = load i64, ptr %t4704
  %r4706 = call i64 @rt_vec_obj(i64 %r4705)
  store i64 %r4706, ptr %t4707
  %r4708 = load i64, ptr %t4707
  store i64 %r4708, ptr %t4709
  %r4710 = load i64, ptr %t4709
  store i64 %r4710, ptr %t4711
  %r4712 = load i64, ptr %t4711
  %r4713 = call i64 @rt_peek(i64 %r4712)
  store i64 %r4713, ptr %t4714
  %r4715 = load i64, ptr %t4714
  store i64 %r4715, ptr %t4716
  %r4717 = load i64, ptr %t4716
  store i64 %r4717, ptr %t4718
  store i64 1, ptr %t4719
  %r4720 = load i64, ptr %t4718
  %r4721 = load i64, ptr %t4719
  %r4722 = call i64 @rt_wadd(i64 %r4720, i64 %r4721, i64 7)
  store i64 %r4722, ptr %t4723
  %r4724 = load i64, ptr %t4709
  store i64 %r4724, ptr %t4725
  store i64 8, ptr %t4726
  %r4727 = load i64, ptr %t4725
  %r4728 = load i64, ptr %t4726
  %r4729 = call i64 @rt_wadd(i64 %r4727, i64 %r4728, i64 7)
  store i64 %r4729, ptr %t4730
  %r4731 = load i64, ptr %t4730
  %r4732 = call i64 @rt_peek(i64 %r4731)
  store i64 %r4732, ptr %t4733
  %r4734 = load i64, ptr %t4723
  %r4735 = load i64, ptr %t4733
  %r4736 = icmp sgt i64 %r4734, %r4735
  %r4737 = zext i1 %r4736 to i64
  store i64 %r4737, ptr %t4738
  %r4739 = load i64, ptr %t4738
  %r4740 = icmp ne i64 %r4739, 0
  store i64 zeroinitializer, ptr %t4741
  br i1 %r4740, label %L4742, label %L4744
L4742:
  %r4745 = load i64, ptr %t4709
  store i64 %r4745, ptr %t4746
  store i64 8, ptr %t4747
  %r4748 = load i64, ptr %t4746
  %r4749 = load i64, ptr %t4747
  %r4750 = call i64 @rt_wadd(i64 %r4748, i64 %r4749, i64 7)
  store i64 %r4750, ptr %t4751
  %r4752 = load i64, ptr %t4751
  %r4753 = call i64 @rt_peek(i64 %r4752)
  store i64 %r4753, ptr %t4754
  %r4755 = load i64, ptr %t4754
  %r4756 = load i64, ptr %t4716
  store i64 %r4756, ptr %t4757
  store i64 1, ptr %t4758
  %r4759 = load i64, ptr %t4757
  %r4760 = load i64, ptr %t4758
  %r4761 = call i64 @rt_wadd(i64 %r4759, i64 %r4760, i64 7)
  store i64 %r4761, ptr %t4762
  %r4763 = load i64, ptr %t4762
  store i64 8, ptr %t4764
  %r4765 = load i64, ptr %t4764
  %r4766 = call i64 @rt_grown_cap(i64 %r4755,i64 %r4763,i64 %r4765)
  store i64 %r4766, ptr %t4767
  %r4768 = load i64, ptr %t4767
  store i64 %r4768, ptr %t4769
  %r4770 = load i64, ptr %t4769
  store i64 %r4770, ptr %t4771
  %r4772 = call i64 @rt_max_word()
  store i64 %r4772, ptr %t4773
  store i64 8, ptr %t4774
  %r4775 = load i64, ptr %t4773
  %r4776 = load i64, ptr %t4774
  %r4777 = call i64 @rt_wquotient(i64 %r4775, i64 %r4776, i64 7)
  store i64 %r4777, ptr %t4778
  %r4779 = load i64, ptr %t4771
  %r4780 = load i64, ptr %t4778
  %r4781 = icmp sgt i64 %r4779, %r4780
  %r4782 = zext i1 %r4781 to i64
  store i64 %r4782, ptr %t4783
  %r4784 = load i64, ptr %t4783
  %r4785 = icmp ne i64 %r4784, 0
  store i64 zeroinitializer, ptr %t4786
  br i1 %r4785, label %L4787, label %L4789
L4787:
  %r4790 = call i64 @rt_sv_fail()
  store i64 %r4790, ptr %t4791
  store i64 0, ptr %t4786
  br label %L4789
L4789:
  %r4792 = load i64, ptr %t4709
  store i64 %r4792, ptr %t4793
  store i64 16, ptr %t4794
  %r4795 = load i64, ptr %t4793
  %r4796 = load i64, ptr %t4794
  %r4797 = call i64 @rt_wadd(i64 %r4795, i64 %r4796, i64 7)
  store i64 %r4797, ptr %t4798
  %r4799 = load i64, ptr %t4798
  %r4800 = load i64, ptr %t4709
  store i64 %r4800, ptr %t4801
  store i64 16, ptr %t4802
  %r4803 = load i64, ptr %t4801
  %r4804 = load i64, ptr %t4802
  %r4805 = call i64 @rt_wadd(i64 %r4803, i64 %r4804, i64 7)
  store i64 %r4805, ptr %t4806
  %r4807 = load i64, ptr %t4806
  %r4808 = call i64 @rt_peek(i64 %r4807)
  store i64 %r4808, ptr %t4809
  %r4810 = load i64, ptr %t4809
  %r4811 = load i64, ptr %t4769
  store i64 %r4811, ptr %t4812
  store i64 8, ptr %t4813
  %r4814 = load i64, ptr %t4812
  %r4815 = load i64, ptr %t4813
  %r4816 = call i64 @rt_wmul(i64 %r4814, i64 %r4815, i64 7)
  store i64 %r4816, ptr %t4817
  %r4818 = load i64, ptr %t4817
  %r4819 = call i64 @rt_resize(i64 %r4810,i64 %r4818)
  store i64 %r4819, ptr %t4820
  %r4821 = load i64, ptr %t4820
  %r4822 = call i64 @rt_poke(i64 %r4799,i64 %r4821)
  store i64 %r4822, ptr %t4823
  %r4824 = load i64, ptr %t4709
  store i64 %r4824, ptr %t4825
  store i64 8, ptr %t4826
  %r4827 = load i64, ptr %t4825
  %r4828 = load i64, ptr %t4826
  %r4829 = call i64 @rt_wadd(i64 %r4827, i64 %r4828, i64 7)
  store i64 %r4829, ptr %t4830
  %r4831 = load i64, ptr %t4830
  %r4832 = load i64, ptr %t4769
  store i64 %r4832, ptr %t4833
  %r4834 = load i64, ptr %t4833
  %r4835 = call i64 @rt_poke(i64 %r4831,i64 %r4834)
  store i64 %r4835, ptr %t4836
  store i64 0, ptr %t4741
  br label %L4744
L4744:
  %r4837 = load i64, ptr %t4709
  store i64 %r4837, ptr %t4838
  store i64 16, ptr %t4839
  %r4840 = load i64, ptr %t4838
  %r4841 = load i64, ptr %t4839
  %r4842 = call i64 @rt_wadd(i64 %r4840, i64 %r4841, i64 7)
  store i64 %r4842, ptr %t4843
  %r4844 = load i64, ptr %t4843
  %r4845 = call i64 @rt_peek(i64 %r4844)
  store i64 %r4845, ptr %t4846
  %r4847 = load i64, ptr %t4716
  store i64 %r4847, ptr %t4848
  store i64 8, ptr %t4849
  %r4850 = load i64, ptr %t4848
  %r4851 = load i64, ptr %t4849
  %r4852 = call i64 @rt_wmul(i64 %r4850, i64 %r4851, i64 7)
  store i64 %r4852, ptr %t4853
  %r4854 = load i64, ptr %t4846
  %r4855 = load i64, ptr %t4853
  %r4856 = call i64 @rt_wadd(i64 %r4854, i64 %r4855, i64 7)
  store i64 %r4856, ptr %t4857
  %r4858 = load i64, ptr %t4857
  %r4859 = load i64, ptr %t4702
  store i64 %r4859, ptr %t4860
  %r4861 = load i64, ptr %t4860
  %r4862 = call i64 @rt_poke(i64 %r4858,i64 %r4861)
  store i64 %r4862, ptr %t4863
  %r4864 = load i64, ptr %t4709
  store i64 %r4864, ptr %t4865
  %r4866 = load i64, ptr %t4865
  %r4867 = load i64, ptr %t4716
  store i64 %r4867, ptr %t4868
  store i64 1, ptr %t4869
  %r4870 = load i64, ptr %t4868
  %r4871 = load i64, ptr %t4869
  %r4872 = call i64 @rt_wadd(i64 %r4870, i64 %r4871, i64 7)
  store i64 %r4872, ptr %t4873
  %r4874 = load i64, ptr %t4873
  %r4875 = call i64 @rt_poke(i64 %r4866,i64 %r4874)
  store i64 %r4875, ptr %t4876
  store i64 0, ptr %t4877
  %r4878 = load i64, ptr %t4877
  ret i64 %r4878
}
define i64 @rt_oob(i64 %a114) {
entry:
  %t4879 = alloca i64
  %t4881 = alloca i64
  %t4883 = alloca i64
  %t4885 = alloca i64
  %t4888 = alloca i64
  %t4890 = alloca i64
  store i64 %a114, ptr %t4879
  %r4880 = call i64 @rt_m_prefix()
  store i64 %r4880, ptr %t4881
  %r4882 = call i64 @rt_m_oob()
  store i64 %r4882, ptr %t4883
  %r4884 = load i64, ptr %t4879
  store i64 %r4884, ptr %t4885
  %r4886 = load i64, ptr %t4885
  %r4887 = call i64 @rt_err_int(i64 %r4886)
  store i64 %r4887, ptr %t4888
  %r4889 = call i64 @rt_die()
  store i64 %r4889, ptr %t4890
  %r4891 = load i64, ptr %t4890
  ret i64 %r4891
}
define i64 @rt_vec_get(i64 %a115,i64 %a116) {
entry:
  %t4892 = alloca i64
  %t4893 = alloca i64
  %t4895 = alloca i64
  %t4898 = alloca i64
  %t4900 = alloca i64
  %t4902 = alloca i64
  %t4903 = alloca i64
  %t4908 = alloca i64
  %t4910 = alloca i64
  %t4916 = alloca i64
  %t4918 = alloca i64
  %t4921 = alloca i64
  %t4926 = alloca i64
  %t4935 = alloca i64
  %t4938 = alloca i64
  %t4941 = alloca i64
  %t4930 = alloca i64
  %t4943 = alloca i64
  %t4944 = alloca i64
  %t4948 = alloca i64
  %t4951 = alloca i64
  %t4953 = alloca i64
  %t4954 = alloca i64
  %t4958 = alloca i64
  %t4962 = alloca i64
  %t4965 = alloca i64
  store i64 %a115, ptr %t4892
  store i64 %a116, ptr %t4893
  %r4894 = load i64, ptr %t4892
  store i64 %r4894, ptr %t4895
  %r4896 = load i64, ptr %t4895
  %r4897 = call i64 @rt_vec_obj(i64 %r4896)
  store i64 %r4897, ptr %t4898
  %r4899 = load i64, ptr %t4898
  store i64 %r4899, ptr %t4900
  %r4901 = load i64, ptr %t4893
  store i64 %r4901, ptr %t4902
  store i64 0, ptr %t4903
  %r4904 = load i64, ptr %t4902
  %r4905 = load i64, ptr %t4903
  %r4906 = icmp slt i64 %r4904, %r4905
  %r4907 = zext i1 %r4906 to i64
  store i64 %r4907, ptr %t4908
  %r4909 = load i64, ptr %t4908
  store i64 %r4909, ptr %t4910
  %r4911 = load i64, ptr %t4910
  %r4912 = icmp ne i64 %r4911, 0
  br i1 %r4912, label %L4914, label %L4913
L4913:
  %r4915 = load i64, ptr %t4893
  store i64 %r4915, ptr %t4916
  %r4917 = load i64, ptr %t4900
  store i64 %r4917, ptr %t4918
  %r4919 = load i64, ptr %t4918
  %r4920 = call i64 @rt_peek(i64 %r4919)
  store i64 %r4920, ptr %t4921
  %r4922 = load i64, ptr %t4916
  %r4923 = load i64, ptr %t4921
  %r4924 = icmp sge i64 %r4922, %r4923
  %r4925 = zext i1 %r4924 to i64
  store i64 %r4925, ptr %t4926
  %r4927 = load i64, ptr %t4926
  store i64 %r4927, ptr %t4910
  br label %L4914
L4914:
  %r4928 = load i64, ptr %t4910
  %r4929 = icmp ne i64 %r4928, 0
  store i64 zeroinitializer, ptr %t4930
  br i1 %r4929, label %L4931, label %L4933
L4931:
  %r4934 = load i64, ptr %t4900
  store i64 %r4934, ptr %t4935
  %r4936 = load i64, ptr %t4935
  %r4937 = call i64 @rt_peek(i64 %r4936)
  store i64 %r4937, ptr %t4938
  %r4939 = load i64, ptr %t4938
  %r4940 = call i64 @rt_oob(i64 %r4939)
  store i64 %r4940, ptr %t4941
  store i64 0, ptr %t4930
  br label %L4933
L4933:
  %r4942 = load i64, ptr %t4900
  store i64 %r4942, ptr %t4943
  store i64 16, ptr %t4944
  %r4945 = load i64, ptr %t4943
  %r4946 = load i64, ptr %t4944
  %r4947 = call i64 @rt_wadd(i64 %r4945, i64 %r4946, i64 7)
  store i64 %r4947, ptr %t4948
  %r4949 = load i64, ptr %t4948
  %r4950 = call i64 @rt_peek(i64 %r4949)
  store i64 %r4950, ptr %t4951
  %r4952 = load i64, ptr %t4893
  store i64 %r4952, ptr %t4953
  store i64 8, ptr %t4954
  %r4955 = load i64, ptr %t4953
  %r4956 = load i64, ptr %t4954
  %r4957 = call i64 @rt_wmul(i64 %r4955, i64 %r4956, i64 7)
  store i64 %r4957, ptr %t4958
  %r4959 = load i64, ptr %t4951
  %r4960 = load i64, ptr %t4958
  %r4961 = call i64 @rt_wadd(i64 %r4959, i64 %r4960, i64 7)
  store i64 %r4961, ptr %t4962
  %r4963 = load i64, ptr %t4962
  %r4964 = call i64 @rt_peek(i64 %r4963)
  store i64 %r4964, ptr %t4965
  %r4966 = load i64, ptr %t4965
  ret i64 %r4966
}
define i64 @rt_vec_set(i64 %a117,i64 %a118,i64 %a119) {
entry:
  %t4967 = alloca i64
  %t4968 = alloca i64
  %t4969 = alloca i64
  %t4971 = alloca i64
  %t4974 = alloca i64
  %t4976 = alloca i64
  %t4978 = alloca i64
  %t4979 = alloca i64
  %t4984 = alloca i64
  %t4986 = alloca i64
  %t4992 = alloca i64
  %t4994 = alloca i64
  %t4997 = alloca i64
  %t5002 = alloca i64
  %t5011 = alloca i64
  %t5014 = alloca i64
  %t5017 = alloca i64
  %t5006 = alloca i64
  %t5019 = alloca i64
  %t5020 = alloca i64
  %t5024 = alloca i64
  %t5027 = alloca i64
  %t5029 = alloca i64
  %t5030 = alloca i64
  %t5034 = alloca i64
  %t5038 = alloca i64
  %t5041 = alloca i64
  %t5044 = alloca i64
  %t5045 = alloca i64
  store i64 %a117, ptr %t4967
  store i64 %a118, ptr %t4968
  store i64 %a119, ptr %t4969
  %r4970 = load i64, ptr %t4967
  store i64 %r4970, ptr %t4971
  %r4972 = load i64, ptr %t4971
  %r4973 = call i64 @rt_vec_obj(i64 %r4972)
  store i64 %r4973, ptr %t4974
  %r4975 = load i64, ptr %t4974
  store i64 %r4975, ptr %t4976
  %r4977 = load i64, ptr %t4968
  store i64 %r4977, ptr %t4978
  store i64 0, ptr %t4979
  %r4980 = load i64, ptr %t4978
  %r4981 = load i64, ptr %t4979
  %r4982 = icmp slt i64 %r4980, %r4981
  %r4983 = zext i1 %r4982 to i64
  store i64 %r4983, ptr %t4984
  %r4985 = load i64, ptr %t4984
  store i64 %r4985, ptr %t4986
  %r4987 = load i64, ptr %t4986
  %r4988 = icmp ne i64 %r4987, 0
  br i1 %r4988, label %L4990, label %L4989
L4989:
  %r4991 = load i64, ptr %t4968
  store i64 %r4991, ptr %t4992
  %r4993 = load i64, ptr %t4976
  store i64 %r4993, ptr %t4994
  %r4995 = load i64, ptr %t4994
  %r4996 = call i64 @rt_peek(i64 %r4995)
  store i64 %r4996, ptr %t4997
  %r4998 = load i64, ptr %t4992
  %r4999 = load i64, ptr %t4997
  %r5000 = icmp sge i64 %r4998, %r4999
  %r5001 = zext i1 %r5000 to i64
  store i64 %r5001, ptr %t5002
  %r5003 = load i64, ptr %t5002
  store i64 %r5003, ptr %t4986
  br label %L4990
L4990:
  %r5004 = load i64, ptr %t4986
  %r5005 = icmp ne i64 %r5004, 0
  store i64 zeroinitializer, ptr %t5006
  br i1 %r5005, label %L5007, label %L5009
L5007:
  %r5010 = load i64, ptr %t4976
  store i64 %r5010, ptr %t5011
  %r5012 = load i64, ptr %t5011
  %r5013 = call i64 @rt_peek(i64 %r5012)
  store i64 %r5013, ptr %t5014
  %r5015 = load i64, ptr %t5014
  %r5016 = call i64 @rt_oob(i64 %r5015)
  store i64 %r5016, ptr %t5017
  store i64 0, ptr %t5006
  br label %L5009
L5009:
  %r5018 = load i64, ptr %t4976
  store i64 %r5018, ptr %t5019
  store i64 16, ptr %t5020
  %r5021 = load i64, ptr %t5019
  %r5022 = load i64, ptr %t5020
  %r5023 = call i64 @rt_wadd(i64 %r5021, i64 %r5022, i64 7)
  store i64 %r5023, ptr %t5024
  %r5025 = load i64, ptr %t5024
  %r5026 = call i64 @rt_peek(i64 %r5025)
  store i64 %r5026, ptr %t5027
  %r5028 = load i64, ptr %t4968
  store i64 %r5028, ptr %t5029
  store i64 8, ptr %t5030
  %r5031 = load i64, ptr %t5029
  %r5032 = load i64, ptr %t5030
  %r5033 = call i64 @rt_wmul(i64 %r5031, i64 %r5032, i64 7)
  store i64 %r5033, ptr %t5034
  %r5035 = load i64, ptr %t5027
  %r5036 = load i64, ptr %t5034
  %r5037 = call i64 @rt_wadd(i64 %r5035, i64 %r5036, i64 7)
  store i64 %r5037, ptr %t5038
  %r5039 = load i64, ptr %t5038
  %r5040 = load i64, ptr %t4969
  store i64 %r5040, ptr %t5041
  %r5042 = load i64, ptr %t5041
  %r5043 = call i64 @rt_poke(i64 %r5039,i64 %r5042)
  store i64 %r5043, ptr %t5044
  store i64 0, ptr %t5045
  %r5046 = load i64, ptr %t5045
  ret i64 %r5046
}
define i64 @rt_vec_pushk(i64 %a120,i64 %a121,i64 %a122) {
entry:
  %t5047 = alloca i64
  %t5048 = alloca i64
  %t5049 = alloca i64
  %t5051 = alloca i64
  %t5054 = alloca i64
  %t5055 = alloca i64
  %t5059 = alloca i64
  %t5062 = alloca i64
  %t5065 = alloca i64
  %t5067 = alloca i64
  %t5070 = alloca i64
  %t5073 = alloca i64
  store i64 %a120, ptr %t5047
  store i64 %a121, ptr %t5048
  store i64 %a122, ptr %t5049
  %r5050 = load i64, ptr %t5047
  store i64 %r5050, ptr %t5051
  %r5052 = load i64, ptr %t5051
  %r5053 = call i64 @rt_vec_obj(i64 %r5052)
  store i64 %r5053, ptr %t5054
  store i64 24, ptr %t5055
  %r5056 = load i64, ptr %t5054
  %r5057 = load i64, ptr %t5055
  %r5058 = call i64 @rt_wadd(i64 %r5056, i64 %r5057, i64 7)
  store i64 %r5058, ptr %t5059
  %r5060 = load i64, ptr %t5059
  %r5061 = load i64, ptr %t5049
  store i64 %r5061, ptr %t5062
  %r5063 = load i64, ptr %t5062
  %r5064 = call i64 @rt_poke(i64 %r5060,i64 %r5063)
  store i64 %r5064, ptr %t5065
  %r5066 = load i64, ptr %t5047
  store i64 %r5066, ptr %t5067
  %r5068 = load i64, ptr %t5067
  %r5069 = load i64, ptr %t5048
  store i64 %r5069, ptr %t5070
  %r5071 = load i64, ptr %t5070
  %r5072 = call i64 @rt_vec_push(i64 %r5068,i64 %r5071)
  store i64 %r5072, ptr %t5073
  %r5074 = load i64, ptr %t5073
  ret i64 %r5074
}
define i64 @rt_vec_set_own(i64 %a123,i64 %a124,i64 %a125,i64 %a126) {
entry:
  %t5075 = alloca i64
  %t5076 = alloca i64
  %t5077 = alloca i64
  %t5078 = alloca i64
  %t5080 = alloca i64
  %t5083 = alloca i64
  %t5085 = alloca i64
  %t5087 = alloca i64
  %t5088 = alloca i64
  %t5093 = alloca i64
  %t5095 = alloca i64
  %t5101 = alloca i64
  %t5103 = alloca i64
  %t5106 = alloca i64
  %t5111 = alloca i64
  %t5120 = alloca i64
  %t5123 = alloca i64
  %t5126 = alloca i64
  %t5115 = alloca i64
  %t5128 = alloca i64
  %t5129 = alloca i64
  %t5133 = alloca i64
  %t5136 = alloca i64
  %t5139 = alloca i64
  %t5141 = alloca i64
  %t5142 = alloca i64
  %t5146 = alloca i64
  %t5149 = alloca i64
  %t5151 = alloca i64
  %t5152 = alloca i64
  %t5156 = alloca i64
  %t5160 = alloca i64
  %t5162 = alloca i64
  %t5164 = alloca i64
  %t5167 = alloca i64
  %t5169 = alloca i64
  %t5171 = alloca i64
  %t5174 = alloca i64
  %t5177 = alloca i64
  %t5179 = alloca i64
  %t5182 = alloca i64
  %t5185 = alloca i64
  %t5186 = alloca i64
  store i64 %a123, ptr %t5075
  store i64 %a124, ptr %t5076
  store i64 %a125, ptr %t5077
  store i64 %a126, ptr %t5078
  %r5079 = load i64, ptr %t5075
  store i64 %r5079, ptr %t5080
  %r5081 = load i64, ptr %t5080
  %r5082 = call i64 @rt_vec_obj(i64 %r5081)
  store i64 %r5082, ptr %t5083
  %r5084 = load i64, ptr %t5083
  store i64 %r5084, ptr %t5085
  %r5086 = load i64, ptr %t5076
  store i64 %r5086, ptr %t5087
  store i64 0, ptr %t5088
  %r5089 = load i64, ptr %t5087
  %r5090 = load i64, ptr %t5088
  %r5091 = icmp slt i64 %r5089, %r5090
  %r5092 = zext i1 %r5091 to i64
  store i64 %r5092, ptr %t5093
  %r5094 = load i64, ptr %t5093
  store i64 %r5094, ptr %t5095
  %r5096 = load i64, ptr %t5095
  %r5097 = icmp ne i64 %r5096, 0
  br i1 %r5097, label %L5099, label %L5098
L5098:
  %r5100 = load i64, ptr %t5076
  store i64 %r5100, ptr %t5101
  %r5102 = load i64, ptr %t5085
  store i64 %r5102, ptr %t5103
  %r5104 = load i64, ptr %t5103
  %r5105 = call i64 @rt_peek(i64 %r5104)
  store i64 %r5105, ptr %t5106
  %r5107 = load i64, ptr %t5101
  %r5108 = load i64, ptr %t5106
  %r5109 = icmp sge i64 %r5107, %r5108
  %r5110 = zext i1 %r5109 to i64
  store i64 %r5110, ptr %t5111
  %r5112 = load i64, ptr %t5111
  store i64 %r5112, ptr %t5095
  br label %L5099
L5099:
  %r5113 = load i64, ptr %t5095
  %r5114 = icmp ne i64 %r5113, 0
  store i64 zeroinitializer, ptr %t5115
  br i1 %r5114, label %L5116, label %L5118
L5116:
  %r5119 = load i64, ptr %t5085
  store i64 %r5119, ptr %t5120
  %r5121 = load i64, ptr %t5120
  %r5122 = call i64 @rt_peek(i64 %r5121)
  store i64 %r5122, ptr %t5123
  %r5124 = load i64, ptr %t5123
  %r5125 = call i64 @rt_oob(i64 %r5124)
  store i64 %r5125, ptr %t5126
  store i64 0, ptr %t5115
  br label %L5118
L5118:
  %r5127 = load i64, ptr %t5085
  store i64 %r5127, ptr %t5128
  store i64 24, ptr %t5129
  %r5130 = load i64, ptr %t5128
  %r5131 = load i64, ptr %t5129
  %r5132 = call i64 @rt_wadd(i64 %r5130, i64 %r5131, i64 7)
  store i64 %r5132, ptr %t5133
  %r5134 = load i64, ptr %t5133
  %r5135 = load i64, ptr %t5078
  store i64 %r5135, ptr %t5136
  %r5137 = load i64, ptr %t5136
  %r5138 = call i64 @rt_poke(i64 %r5134,i64 %r5137)
  store i64 %r5138, ptr %t5139
  %r5140 = load i64, ptr %t5085
  store i64 %r5140, ptr %t5141
  store i64 16, ptr %t5142
  %r5143 = load i64, ptr %t5141
  %r5144 = load i64, ptr %t5142
  %r5145 = call i64 @rt_wadd(i64 %r5143, i64 %r5144, i64 7)
  store i64 %r5145, ptr %t5146
  %r5147 = load i64, ptr %t5146
  %r5148 = call i64 @rt_peek(i64 %r5147)
  store i64 %r5148, ptr %t5149
  %r5150 = load i64, ptr %t5076
  store i64 %r5150, ptr %t5151
  store i64 8, ptr %t5152
  %r5153 = load i64, ptr %t5151
  %r5154 = load i64, ptr %t5152
  %r5155 = call i64 @rt_wmul(i64 %r5153, i64 %r5154, i64 7)
  store i64 %r5155, ptr %t5156
  %r5157 = load i64, ptr %t5149
  %r5158 = load i64, ptr %t5156
  %r5159 = call i64 @rt_wadd(i64 %r5157, i64 %r5158, i64 7)
  store i64 %r5159, ptr %t5160
  %r5161 = load i64, ptr %t5160
  store i64 %r5161, ptr %t5162
  %r5163 = load i64, ptr %t5162
  store i64 %r5163, ptr %t5164
  %r5165 = load i64, ptr %t5164
  %r5166 = call i64 @rt_peek(i64 %r5165)
  store i64 %r5166, ptr %t5167
  %r5168 = load i64, ptr %t5167
  store i64 %r5168, ptr %t5169
  %r5170 = load i64, ptr %t5162
  store i64 %r5170, ptr %t5171
  %r5172 = load i64, ptr %t5171
  %r5173 = load i64, ptr %t5077
  store i64 %r5173, ptr %t5174
  %r5175 = load i64, ptr %t5174
  %r5176 = call i64 @rt_poke(i64 %r5172,i64 %r5175)
  store i64 %r5176, ptr %t5177
  %r5178 = load i64, ptr %t5078
  store i64 %r5178, ptr %t5179
  %r5180 = load i64, ptr %t5179
  %r5181 = load i64, ptr %t5169
  store i64 %r5181, ptr %t5182
  %r5183 = load i64, ptr %t5182
  %r5184 = call i64 @rt_vec_drop_elem(i64 %r5180,i64 %r5183)
  store i64 %r5184, ptr %t5185
  store i64 0, ptr %t5186
  %r5187 = load i64, ptr %t5186
  ret i64 %r5187
}
define i64 @rt_vec_repeat(i64 %a127,i64 %a128,i64 %a129,i64 %a130) {
entry:
  %t5188 = alloca i64
  %t5189 = alloca i64
  %t5190 = alloca i64
  %t5191 = alloca i64
  %t5193 = alloca i64
  %t5194 = alloca i64
  %t5199 = alloca i64
  %t5207 = alloca i64
  %t5210 = alloca i64
  %t5213 = alloca i64
  %t5214 = alloca i64
  %t5202 = alloca i64
  %t5218 = alloca i64
  %t5221 = alloca i64
  %t5224 = alloca i64
  %t5227 = alloca i64
  %t5228 = alloca i64
  %t5230 = alloca i64
  %t5235 = alloca i64
  %t5237 = alloca i64
  %t5242 = alloca i64
  %t5246 = alloca i64
  %t5249 = alloca i64
  %t5252 = alloca i64
  %t5255 = alloca i64
  %t5258 = alloca i64
  %t5259 = alloca i64
  %t5263 = alloca i64
  %t5265 = alloca i64
  store i64 %a127, ptr %t5188
  store i64 %a128, ptr %t5189
  store i64 %a129, ptr %t5190
  store i64 %a130, ptr %t5191
  %r5192 = load i64, ptr %t5191
  store i64 %r5192, ptr %t5193
  store i64 0, ptr %t5194
  %r5195 = load i64, ptr %t5193
  %r5196 = load i64, ptr %t5194
  %r5197 = icmp sle i64 %r5195, %r5196
  %r5198 = zext i1 %r5197 to i64
  store i64 %r5198, ptr %t5199
  %r5200 = load i64, ptr %t5199
  %r5201 = icmp ne i64 %r5200, 0
  store i64 zeroinitializer, ptr %t5202
  br i1 %r5201, label %L5203, label %L5205
L5203:
  %r5206 = load i64, ptr %t5190
  store i64 %r5206, ptr %t5207
  %r5208 = load i64, ptr %t5207
  %r5209 = load i64, ptr %t5189
  store i64 %r5209, ptr %t5210
  %r5211 = load i64, ptr %t5210
  %r5212 = call i64 @rt_vec_drop_elem(i64 %r5208,i64 %r5211)
  store i64 %r5212, ptr %t5213
  store i64 0, ptr %t5214
  %r5215 = load i64, ptr %t5214
  ret i64 %r5215
L5216:
  store i64 0, ptr %t5202
  br label %L5205
L5205:
  %r5217 = load i64, ptr %t5188
  store i64 %r5217, ptr %t5218
  %r5219 = load i64, ptr %t5218
  %r5220 = load i64, ptr %t5189
  store i64 %r5220, ptr %t5221
  %r5222 = load i64, ptr %t5221
  %r5223 = load i64, ptr %t5190
  store i64 %r5223, ptr %t5224
  %r5225 = load i64, ptr %t5224
  %r5226 = call i64 @rt_vec_pushk(i64 %r5219,i64 %r5222,i64 %r5225)
  store i64 %r5226, ptr %t5227
  store i64 1, ptr %t5228
  %r5229 = load i64, ptr %t5228
  store i64 %r5229, ptr %t5230
  br label %L5231
L5231:
  %r5234 = load i64, ptr %t5230
  store i64 %r5234, ptr %t5235
  %r5236 = load i64, ptr %t5191
  store i64 %r5236, ptr %t5237
  %r5238 = load i64, ptr %t5235
  %r5239 = load i64, ptr %t5237
  %r5240 = icmp slt i64 %r5238, %r5239
  %r5241 = zext i1 %r5240 to i64
  store i64 %r5241, ptr %t5242
  %r5243 = load i64, ptr %t5242
  %r5244 = icmp ne i64 %r5243, 0
  br i1 %r5244, label %L5232, label %L5233
L5232:
  %r5245 = load i64, ptr %t5188
  store i64 %r5245, ptr %t5246
  %r5247 = load i64, ptr %t5246
  %r5248 = load i64, ptr %t5190
  store i64 %r5248, ptr %t5249
  %r5250 = load i64, ptr %t5249
  %r5251 = load i64, ptr %t5189
  store i64 %r5251, ptr %t5252
  %r5253 = load i64, ptr %t5252
  %r5254 = call i64 @rt_vec_copy_elem(i64 %r5250,i64 %r5253)
  store i64 %r5254, ptr %t5255
  %r5256 = load i64, ptr %t5255
  %r5257 = call i64 @rt_vec_push(i64 %r5247,i64 %r5256)
  store i64 %r5257, ptr %t5258
  store i64 1, ptr %t5259
  %r5260 = load i64, ptr %t5230
  %r5261 = load i64, ptr %t5259
  %r5262 = call i64 @rt_wadd(i64 %r5260, i64 %r5261, i64 7)
  store i64 %r5262, ptr %t5263
  %r5264 = load i64, ptr %t5263
  store i64 %r5264, ptr %t5230
  br label %L5231
L5233:
  store i64 0, ptr %t5265
  %r5266 = load i64, ptr %t5265
  ret i64 %r5266
}
define i64 @rt_vec_equal(i64 %a131,i64 %a132) {
entry:
  %t5267 = alloca i64
  %t5268 = alloca i64
  %t5270 = alloca i64
  %t5273 = alloca i64
  %t5275 = alloca i64
  %t5277 = alloca i64
  %t5280 = alloca i64
  %t5282 = alloca i64
  %t5284 = alloca i64
  %t5287 = alloca i64
  %t5289 = alloca i64
  %t5291 = alloca i64
  %t5293 = alloca i64
  %t5296 = alloca i64
  %t5301 = alloca i64
  %t5308 = alloca i64
  %t5304 = alloca i64
  %t5312 = alloca i64
  %t5313 = alloca i64
  %t5317 = alloca i64
  %t5320 = alloca i64
  %t5322 = alloca i64
  %t5323 = alloca i64
  %t5325 = alloca i64
  %t5330 = alloca i64
  %t5332 = alloca i64
  %t5337 = alloca i64
  %t5341 = alloca i64
  %t5344 = alloca i64
  %t5345 = alloca i64
  %t5349 = alloca i64
  %t5352 = alloca i64
  %t5354 = alloca i64
  %t5355 = alloca i64
  %t5359 = alloca i64
  %t5363 = alloca i64
  %t5366 = alloca i64
  %t5368 = alloca i64
  %t5370 = alloca i64
  %t5373 = alloca i64
  %t5374 = alloca i64
  %t5378 = alloca i64
  %t5381 = alloca i64
  %t5383 = alloca i64
  %t5384 = alloca i64
  %t5388 = alloca i64
  %t5392 = alloca i64
  %t5395 = alloca i64
  %t5397 = alloca i64
  %t5399 = alloca i64
  %t5400 = alloca i64
  %t5405 = alloca i64
  %t5413 = alloca i64
  %t5416 = alloca i64
  %t5419 = alloca i64
  %t5420 = alloca i64
  %t5425 = alloca i64
  %t5432 = alloca i64
  %t5428 = alloca i64
  %t5437 = alloca i64
  %t5439 = alloca i64
  %t5444 = alloca i64
  %t5451 = alloca i64
  %t5447 = alloca i64
  %t5408 = alloca i64
  %t5455 = alloca i64
  %t5459 = alloca i64
  %t5461 = alloca i64
  store i64 %a131, ptr %t5267
  store i64 %a132, ptr %t5268
  %r5269 = load i64, ptr %t5267
  store i64 %r5269, ptr %t5270
  %r5271 = load i64, ptr %t5270
  %r5272 = call i64 @rt_vec_obj(i64 %r5271)
  store i64 %r5272, ptr %t5273
  %r5274 = load i64, ptr %t5273
  store i64 %r5274, ptr %t5275
  %r5276 = load i64, ptr %t5268
  store i64 %r5276, ptr %t5277
  %r5278 = load i64, ptr %t5277
  %r5279 = call i64 @rt_vec_obj(i64 %r5278)
  store i64 %r5279, ptr %t5280
  %r5281 = load i64, ptr %t5280
  store i64 %r5281, ptr %t5282
  %r5283 = load i64, ptr %t5275
  store i64 %r5283, ptr %t5284
  %r5285 = load i64, ptr %t5284
  %r5286 = call i64 @rt_peek(i64 %r5285)
  store i64 %r5286, ptr %t5287
  %r5288 = load i64, ptr %t5287
  store i64 %r5288, ptr %t5289
  %r5290 = load i64, ptr %t5289
  store i64 %r5290, ptr %t5291
  %r5292 = load i64, ptr %t5282
  store i64 %r5292, ptr %t5293
  %r5294 = load i64, ptr %t5293
  %r5295 = call i64 @rt_peek(i64 %r5294)
  store i64 %r5295, ptr %t5296
  %r5297 = load i64, ptr %t5291
  %r5298 = load i64, ptr %t5296
  %r5299 = icmp ne i64 %r5297, %r5298
  %r5300 = zext i1 %r5299 to i64
  store i64 %r5300, ptr %t5301
  %r5302 = load i64, ptr %t5301
  %r5303 = icmp ne i64 %r5302, 0
  store i64 zeroinitializer, ptr %t5304
  br i1 %r5303, label %L5305, label %L5307
L5305:
  store i64 0, ptr %t5308
  %r5309 = load i64, ptr %t5308
  ret i64 %r5309
L5310:
  store i64 0, ptr %t5304
  br label %L5307
L5307:
  %r5311 = load i64, ptr %t5275
  store i64 %r5311, ptr %t5312
  store i64 24, ptr %t5313
  %r5314 = load i64, ptr %t5312
  %r5315 = load i64, ptr %t5313
  %r5316 = call i64 @rt_wadd(i64 %r5314, i64 %r5315, i64 7)
  store i64 %r5316, ptr %t5317
  %r5318 = load i64, ptr %t5317
  %r5319 = call i64 @rt_peek(i64 %r5318)
  store i64 %r5319, ptr %t5320
  %r5321 = load i64, ptr %t5320
  store i64 %r5321, ptr %t5322
  store i64 0, ptr %t5323
  %r5324 = load i64, ptr %t5323
  store i64 %r5324, ptr %t5325
  br label %L5326
L5326:
  %r5329 = load i64, ptr %t5325
  store i64 %r5329, ptr %t5330
  %r5331 = load i64, ptr %t5289
  store i64 %r5331, ptr %t5332
  %r5333 = load i64, ptr %t5330
  %r5334 = load i64, ptr %t5332
  %r5335 = icmp slt i64 %r5333, %r5334
  %r5336 = zext i1 %r5335 to i64
  store i64 %r5336, ptr %t5337
  %r5338 = load i64, ptr %t5337
  %r5339 = icmp ne i64 %r5338, 0
  br i1 %r5339, label %L5327, label %L5328
L5327:
  %r5340 = load i64, ptr %t5267
  store i64 %r5340, ptr %t5341
  %r5342 = load i64, ptr %t5341
  %r5343 = call i64 @rt_v_slot(i64 %r5342)
  store i64 %r5343, ptr %t5344
  store i64 16, ptr %t5345
  %r5346 = load i64, ptr %t5344
  %r5347 = load i64, ptr %t5345
  %r5348 = call i64 @rt_wadd(i64 %r5346, i64 %r5347, i64 7)
  store i64 %r5348, ptr %t5349
  %r5350 = load i64, ptr %t5349
  %r5351 = call i64 @rt_peek(i64 %r5350)
  store i64 %r5351, ptr %t5352
  %r5353 = load i64, ptr %t5325
  store i64 %r5353, ptr %t5354
  store i64 8, ptr %t5355
  %r5356 = load i64, ptr %t5354
  %r5357 = load i64, ptr %t5355
  %r5358 = call i64 @rt_wmul(i64 %r5356, i64 %r5357, i64 7)
  store i64 %r5358, ptr %t5359
  %r5360 = load i64, ptr %t5352
  %r5361 = load i64, ptr %t5359
  %r5362 = call i64 @rt_wadd(i64 %r5360, i64 %r5361, i64 7)
  store i64 %r5362, ptr %t5363
  %r5364 = load i64, ptr %t5363
  %r5365 = call i64 @rt_peek(i64 %r5364)
  store i64 %r5365, ptr %t5366
  %r5367 = load i64, ptr %t5366
  store i64 %r5367, ptr %t5368
  %r5369 = load i64, ptr %t5268
  store i64 %r5369, ptr %t5370
  %r5371 = load i64, ptr %t5370
  %r5372 = call i64 @rt_v_slot(i64 %r5371)
  store i64 %r5372, ptr %t5373
  store i64 16, ptr %t5374
  %r5375 = load i64, ptr %t5373
  %r5376 = load i64, ptr %t5374
  %r5377 = call i64 @rt_wadd(i64 %r5375, i64 %r5376, i64 7)
  store i64 %r5377, ptr %t5378
  %r5379 = load i64, ptr %t5378
  %r5380 = call i64 @rt_peek(i64 %r5379)
  store i64 %r5380, ptr %t5381
  %r5382 = load i64, ptr %t5325
  store i64 %r5382, ptr %t5383
  store i64 8, ptr %t5384
  %r5385 = load i64, ptr %t5383
  %r5386 = load i64, ptr %t5384
  %r5387 = call i64 @rt_wmul(i64 %r5385, i64 %r5386, i64 7)
  store i64 %r5387, ptr %t5388
  %r5389 = load i64, ptr %t5381
  %r5390 = load i64, ptr %t5388
  %r5391 = call i64 @rt_wadd(i64 %r5389, i64 %r5390, i64 7)
  store i64 %r5391, ptr %t5392
  %r5393 = load i64, ptr %t5392
  %r5394 = call i64 @rt_peek(i64 %r5393)
  store i64 %r5394, ptr %t5395
  %r5396 = load i64, ptr %t5395
  store i64 %r5396, ptr %t5397
  %r5398 = load i64, ptr %t5322
  store i64 %r5398, ptr %t5399
  store i64 1000000, ptr %t5400
  %r5401 = load i64, ptr %t5399
  %r5402 = load i64, ptr %t5400
  %r5403 = icmp sge i64 %r5401, %r5402
  %r5404 = zext i1 %r5403 to i64
  store i64 %r5404, ptr %t5405
  %r5406 = load i64, ptr %t5405
  %r5407 = icmp ne i64 %r5406, 0
  store i64 zeroinitializer, ptr %t5408
  br i1 %r5407, label %L5409, label %L5410
L5409:
  %r5412 = load i64, ptr %t5368
  store i64 %r5412, ptr %t5413
  %r5414 = load i64, ptr %t5413
  %r5415 = load i64, ptr %t5397
  store i64 %r5415, ptr %t5416
  %r5417 = load i64, ptr %t5416
  %r5418 = call i64 @rt_vec_equal(i64 %r5414,i64 %r5417)
  store i64 %r5418, ptr %t5419
  store i64 0, ptr %t5420
  %r5421 = load i64, ptr %t5419
  %r5422 = load i64, ptr %t5420
  %r5423 = icmp eq i64 %r5421, %r5422
  %r5424 = zext i1 %r5423 to i64
  store i64 %r5424, ptr %t5425
  %r5426 = load i64, ptr %t5425
  %r5427 = icmp ne i64 %r5426, 0
  store i64 zeroinitializer, ptr %t5428
  br i1 %r5427, label %L5429, label %L5431
L5429:
  store i64 0, ptr %t5432
  %r5433 = load i64, ptr %t5432
  ret i64 %r5433
L5434:
  store i64 0, ptr %t5428
  br label %L5431
L5431:
  %r5435 = load i64, ptr %t5428
  store i64 %r5435, ptr %t5408
  br label %L5411
L5410:
  %r5436 = load i64, ptr %t5368
  store i64 %r5436, ptr %t5437
  %r5438 = load i64, ptr %t5397
  store i64 %r5438, ptr %t5439
  %r5440 = load i64, ptr %t5437
  %r5441 = load i64, ptr %t5439
  %r5442 = icmp ne i64 %r5440, %r5441
  %r5443 = zext i1 %r5442 to i64
  store i64 %r5443, ptr %t5444
  %r5445 = load i64, ptr %t5444
  %r5446 = icmp ne i64 %r5445, 0
  store i64 zeroinitializer, ptr %t5447
  br i1 %r5446, label %L5448, label %L5450
L5448:
  store i64 0, ptr %t5451
  %r5452 = load i64, ptr %t5451
  ret i64 %r5452
L5453:
  store i64 0, ptr %t5447
  br label %L5450
L5450:
  %r5454 = load i64, ptr %t5447
  store i64 %r5454, ptr %t5408
  br label %L5411
L5411:
  store i64 1, ptr %t5455
  %r5456 = load i64, ptr %t5325
  %r5457 = load i64, ptr %t5455
  %r5458 = call i64 @rt_wadd(i64 %r5456, i64 %r5457, i64 7)
  store i64 %r5458, ptr %t5459
  %r5460 = load i64, ptr %t5459
  store i64 %r5460, ptr %t5325
  br label %L5326
L5328:
  store i64 1, ptr %t5461
  %r5462 = load i64, ptr %t5461
  ret i64 %r5462
}
define i64 @rt_vec_pop(i64 %a133) {
entry:
  %t5463 = alloca i64
  %t5465 = alloca i64
  %t5468 = alloca i64
  %t5470 = alloca i64
  %t5472 = alloca i64
  %t5475 = alloca i64
  %t5477 = alloca i64
  %t5479 = alloca i64
  %t5480 = alloca i64
  %t5485 = alloca i64
  %t5493 = alloca i64
  %t5495 = alloca i64
  %t5497 = alloca i64
  %t5488 = alloca i64
  %t5499 = alloca i64
  %t5502 = alloca i64
  %t5503 = alloca i64
  %t5507 = alloca i64
  %t5510 = alloca i64
  %t5512 = alloca i64
  %t5513 = alloca i64
  %t5517 = alloca i64
  %t5520 = alloca i64
  %t5522 = alloca i64
  %t5523 = alloca i64
  %t5527 = alloca i64
  %t5528 = alloca i64
  %t5532 = alloca i64
  %t5536 = alloca i64
  %t5539 = alloca i64
  store i64 %a133, ptr %t5463
  %r5464 = load i64, ptr %t5463
  store i64 %r5464, ptr %t5465
  %r5466 = load i64, ptr %t5465
  %r5467 = call i64 @rt_vec_obj(i64 %r5466)
  store i64 %r5467, ptr %t5468
  %r5469 = load i64, ptr %t5468
  store i64 %r5469, ptr %t5470
  %r5471 = load i64, ptr %t5470
  store i64 %r5471, ptr %t5472
  %r5473 = load i64, ptr %t5472
  %r5474 = call i64 @rt_peek(i64 %r5473)
  store i64 %r5474, ptr %t5475
  %r5476 = load i64, ptr %t5475
  store i64 %r5476, ptr %t5477
  %r5478 = load i64, ptr %t5477
  store i64 %r5478, ptr %t5479
  store i64 0, ptr %t5480
  %r5481 = load i64, ptr %t5479
  %r5482 = load i64, ptr %t5480
  %r5483 = icmp sle i64 %r5481, %r5482
  %r5484 = zext i1 %r5483 to i64
  store i64 %r5484, ptr %t5485
  %r5486 = load i64, ptr %t5485
  %r5487 = icmp ne i64 %r5486, 0
  store i64 zeroinitializer, ptr %t5488
  br i1 %r5487, label %L5489, label %L5491
L5489:
  %r5492 = call i64 @rt_m_prefix()
  store i64 %r5492, ptr %t5493
  %r5494 = call i64 @rt_m_pop()
  store i64 %r5494, ptr %t5495
  %r5496 = call i64 @rt_die()
  store i64 %r5496, ptr %t5497
  store i64 0, ptr %t5488
  br label %L5491
L5491:
  %r5498 = load i64, ptr %t5470
  store i64 %r5498, ptr %t5499
  %r5500 = load i64, ptr %t5499
  %r5501 = load i64, ptr %t5477
  store i64 %r5501, ptr %t5502
  store i64 1, ptr %t5503
  %r5504 = load i64, ptr %t5502
  %r5505 = load i64, ptr %t5503
  %r5506 = call i64 @rt_wsub(i64 %r5504, i64 %r5505, i64 7)
  store i64 %r5506, ptr %t5507
  %r5508 = load i64, ptr %t5507
  %r5509 = call i64 @rt_poke(i64 %r5500,i64 %r5508)
  store i64 %r5509, ptr %t5510
  %r5511 = load i64, ptr %t5470
  store i64 %r5511, ptr %t5512
  store i64 16, ptr %t5513
  %r5514 = load i64, ptr %t5512
  %r5515 = load i64, ptr %t5513
  %r5516 = call i64 @rt_wadd(i64 %r5514, i64 %r5515, i64 7)
  store i64 %r5516, ptr %t5517
  %r5518 = load i64, ptr %t5517
  %r5519 = call i64 @rt_peek(i64 %r5518)
  store i64 %r5519, ptr %t5520
  %r5521 = load i64, ptr %t5477
  store i64 %r5521, ptr %t5522
  store i64 1, ptr %t5523
  %r5524 = load i64, ptr %t5522
  %r5525 = load i64, ptr %t5523
  %r5526 = call i64 @rt_wsub(i64 %r5524, i64 %r5525, i64 7)
  store i64 %r5526, ptr %t5527
  store i64 8, ptr %t5528
  %r5529 = load i64, ptr %t5527
  %r5530 = load i64, ptr %t5528
  %r5531 = call i64 @rt_wmul(i64 %r5529, i64 %r5530, i64 7)
  store i64 %r5531, ptr %t5532
  %r5533 = load i64, ptr %t5520
  %r5534 = load i64, ptr %t5532
  %r5535 = call i64 @rt_wadd(i64 %r5533, i64 %r5534, i64 7)
  store i64 %r5535, ptr %t5536
  %r5537 = load i64, ptr %t5536
  %r5538 = call i64 @rt_peek(i64 %r5537)
  store i64 %r5538, ptr %t5539
  %r5540 = load i64, ptr %t5539
  ret i64 %r5540
}
define i64 @rt_vec_slice(i64 %a134,i64 %a135,i64 %a136) {
entry:
  %t5541 = alloca i64
  %t5542 = alloca i64
  %t5543 = alloca i64
  %t5545 = alloca i64
  %t5548 = alloca i64
  %t5551 = alloca i64
  %t5553 = alloca i64
  %t5555 = alloca i64
  %t5556 = alloca i64
  %t5561 = alloca i64
  %t5563 = alloca i64
  %t5569 = alloca i64
  %t5571 = alloca i64
  %t5576 = alloca i64
  %t5579 = alloca i64
  %t5585 = alloca i64
  %t5587 = alloca i64
  %t5592 = alloca i64
  %t5601 = alloca i64
  %t5603 = alloca i64
  %t5605 = alloca i64
  %t5596 = alloca i64
  %t5607 = alloca i64
  %t5610 = alloca i64
  %t5611 = alloca i64
  %t5615 = alloca i64
  %t5618 = alloca i64
  %t5620 = alloca i64
  %t5622 = alloca i64
  %t5624 = alloca i64
  %t5626 = alloca i64
  %t5629 = alloca i64
  %t5630 = alloca i64
  %t5634 = alloca i64
  %t5637 = alloca i64
  %t5640 = alloca i64
  %t5642 = alloca i64
  %t5644 = alloca i64
  %t5649 = alloca i64
  %t5657 = alloca i64
  %t5659 = alloca i64
  %t5663 = alloca i64
  %t5665 = alloca i64
  %t5666 = alloca i64
  %t5670 = alloca i64
  %t5675 = alloca i64
  %t5683 = alloca i64
  %t5678 = alloca i64
  %t5685 = alloca i64
  %t5687 = alloca i64
  %t5691 = alloca i64
  %t5692 = alloca i64
  %t5696 = alloca i64
  %t5700 = alloca i64
  %t5702 = alloca i64
  %t5704 = alloca i64
  %t5705 = alloca i64
  %t5710 = alloca i64
  %t5718 = alloca i64
  %t5713 = alloca i64
  %t5720 = alloca i64
  %t5723 = alloca i64
  %t5724 = alloca i64
  %t5728 = alloca i64
  %t5731 = alloca i64
  %t5734 = alloca i64
  %t5736 = alloca i64
  %t5739 = alloca i64
  %t5740 = alloca i64
  %t5744 = alloca i64
  %t5747 = alloca i64
  %t5749 = alloca i64
  %t5753 = alloca i64
  %t5756 = alloca i64
  %t5758 = alloca i64
  %t5760 = alloca i64
  %t5765 = alloca i64
  %t5767 = alloca i64
  %t5772 = alloca i64
  %t5776 = alloca i64
  %t5779 = alloca i64
  %t5782 = alloca i64
  %t5783 = alloca i64
  %t5787 = alloca i64
  %t5790 = alloca i64
  %t5792 = alloca i64
  %t5793 = alloca i64
  %t5797 = alloca i64
  %t5801 = alloca i64
  %t5804 = alloca i64
  %t5807 = alloca i64
  %t5809 = alloca i64
  %t5811 = alloca i64
  %t5813 = alloca i64
  %t5815 = alloca i64
  %t5819 = alloca i64
  %t5820 = alloca i64
  %t5824 = alloca i64
  %t5828 = alloca i64
  %t5831 = alloca i64
  %t5834 = alloca i64
  %t5836 = alloca i64
  %t5839 = alloca i64
  %t5842 = alloca i64
  %t5844 = alloca i64
  %t5848 = alloca i64
  %t5849 = alloca i64
  %t5853 = alloca i64
  %t5856 = alloca i64
  %t5857 = alloca i64
  %t5861 = alloca i64
  %t5652 = alloca i64
  %t5864 = alloca i64
  store i64 %a134, ptr %t5541
  store i64 %a135, ptr %t5542
  store i64 %a136, ptr %t5543
  %r5544 = load i64, ptr %t5541
  store i64 %r5544, ptr %t5545
  %r5546 = load i64, ptr %t5545
  %r5547 = call i64 @rt_vec_obj(i64 %r5546)
  store i64 %r5547, ptr %t5548
  %r5549 = load i64, ptr %t5548
  %r5550 = call i64 @rt_peek(i64 %r5549)
  store i64 %r5550, ptr %t5551
  %r5552 = load i64, ptr %t5551
  store i64 %r5552, ptr %t5553
  %r5554 = load i64, ptr %t5542
  store i64 %r5554, ptr %t5555
  store i64 0, ptr %t5556
  %r5557 = load i64, ptr %t5555
  %r5558 = load i64, ptr %t5556
  %r5559 = icmp slt i64 %r5557, %r5558
  %r5560 = zext i1 %r5559 to i64
  store i64 %r5560, ptr %t5561
  %r5562 = load i64, ptr %t5561
  store i64 %r5562, ptr %t5563
  %r5564 = load i64, ptr %t5563
  %r5565 = icmp ne i64 %r5564, 0
  br i1 %r5565, label %L5567, label %L5566
L5566:
  %r5568 = load i64, ptr %t5543
  store i64 %r5568, ptr %t5569
  %r5570 = load i64, ptr %t5542
  store i64 %r5570, ptr %t5571
  %r5572 = load i64, ptr %t5569
  %r5573 = load i64, ptr %t5571
  %r5574 = icmp slt i64 %r5572, %r5573
  %r5575 = zext i1 %r5574 to i64
  store i64 %r5575, ptr %t5576
  %r5577 = load i64, ptr %t5576
  store i64 %r5577, ptr %t5563
  br label %L5567
L5567:
  %r5578 = load i64, ptr %t5563
  store i64 %r5578, ptr %t5579
  %r5580 = load i64, ptr %t5579
  %r5581 = icmp ne i64 %r5580, 0
  br i1 %r5581, label %L5583, label %L5582
L5582:
  %r5584 = load i64, ptr %t5543
  store i64 %r5584, ptr %t5585
  %r5586 = load i64, ptr %t5553
  store i64 %r5586, ptr %t5587
  %r5588 = load i64, ptr %t5585
  %r5589 = load i64, ptr %t5587
  %r5590 = icmp sgt i64 %r5588, %r5589
  %r5591 = zext i1 %r5590 to i64
  store i64 %r5591, ptr %t5592
  %r5593 = load i64, ptr %t5592
  store i64 %r5593, ptr %t5579
  br label %L5583
L5583:
  %r5594 = load i64, ptr %t5579
  %r5595 = icmp ne i64 %r5594, 0
  store i64 zeroinitializer, ptr %t5596
  br i1 %r5595, label %L5597, label %L5599
L5597:
  %r5600 = call i64 @rt_m_prefix()
  store i64 %r5600, ptr %t5601
  %r5602 = call i64 @rt_m_slice()
  store i64 %r5602, ptr %t5603
  %r5604 = call i64 @rt_die()
  store i64 %r5604, ptr %t5605
  store i64 0, ptr %t5596
  br label %L5599
L5599:
  %r5606 = load i64, ptr %t5541
  store i64 %r5606, ptr %t5607
  %r5608 = load i64, ptr %t5607
  %r5609 = call i64 @rt_v_slot(i64 %r5608)
  store i64 %r5609, ptr %t5610
  store i64 24, ptr %t5611
  %r5612 = load i64, ptr %t5610
  %r5613 = load i64, ptr %t5611
  %r5614 = call i64 @rt_wadd(i64 %r5612, i64 %r5613, i64 7)
  store i64 %r5614, ptr %t5615
  %r5616 = load i64, ptr %t5615
  %r5617 = call i64 @rt_peek(i64 %r5616)
  store i64 %r5617, ptr %t5618
  %r5619 = load i64, ptr %t5618
  store i64 %r5619, ptr %t5620
  %r5621 = call i64 @rt_vec_new()
  store i64 %r5621, ptr %t5622
  %r5623 = load i64, ptr %t5622
  store i64 %r5623, ptr %t5624
  %r5625 = load i64, ptr %t5624
  store i64 %r5625, ptr %t5626
  %r5627 = load i64, ptr %t5626
  %r5628 = call i64 @rt_v_slot(i64 %r5627)
  store i64 %r5628, ptr %t5629
  store i64 24, ptr %t5630
  %r5631 = load i64, ptr %t5629
  %r5632 = load i64, ptr %t5630
  %r5633 = call i64 @rt_wadd(i64 %r5631, i64 %r5632, i64 7)
  store i64 %r5633, ptr %t5634
  %r5635 = load i64, ptr %t5634
  %r5636 = load i64, ptr %t5620
  store i64 %r5636, ptr %t5637
  %r5638 = load i64, ptr %t5637
  %r5639 = call i64 @rt_poke(i64 %r5635,i64 %r5638)
  store i64 %r5639, ptr %t5640
  %r5641 = load i64, ptr %t5543
  store i64 %r5641, ptr %t5642
  %r5643 = load i64, ptr %t5542
  store i64 %r5643, ptr %t5644
  %r5645 = load i64, ptr %t5642
  %r5646 = load i64, ptr %t5644
  %r5647 = icmp sgt i64 %r5645, %r5646
  %r5648 = zext i1 %r5647 to i64
  store i64 %r5648, ptr %t5649
  %r5650 = load i64, ptr %t5649
  %r5651 = icmp ne i64 %r5650, 0
  store i64 zeroinitializer, ptr %t5652
  br i1 %r5651, label %L5653, label %L5655
L5653:
  %r5656 = load i64, ptr %t5543
  store i64 %r5656, ptr %t5657
  %r5658 = load i64, ptr %t5542
  store i64 %r5658, ptr %t5659
  %r5660 = load i64, ptr %t5657
  %r5661 = load i64, ptr %t5659
  %r5662 = call i64 @rt_wsub(i64 %r5660, i64 %r5661, i64 7)
  store i64 %r5662, ptr %t5663
  %r5664 = call i64 @rt_max_word()
  store i64 %r5664, ptr %t5665
  store i64 8, ptr %t5666
  %r5667 = load i64, ptr %t5665
  %r5668 = load i64, ptr %t5666
  %r5669 = call i64 @rt_wquotient(i64 %r5667, i64 %r5668, i64 7)
  store i64 %r5669, ptr %t5670
  %r5671 = load i64, ptr %t5663
  %r5672 = load i64, ptr %t5670
  %r5673 = icmp sgt i64 %r5671, %r5672
  %r5674 = zext i1 %r5673 to i64
  store i64 %r5674, ptr %t5675
  %r5676 = load i64, ptr %t5675
  %r5677 = icmp ne i64 %r5676, 0
  store i64 zeroinitializer, ptr %t5678
  br i1 %r5677, label %L5679, label %L5681
L5679:
  %r5682 = call i64 @rt_sv_fail()
  store i64 %r5682, ptr %t5683
  store i64 0, ptr %t5678
  br label %L5681
L5681:
  %r5684 = load i64, ptr %t5543
  store i64 %r5684, ptr %t5685
  %r5686 = load i64, ptr %t5542
  store i64 %r5686, ptr %t5687
  %r5688 = load i64, ptr %t5685
  %r5689 = load i64, ptr %t5687
  %r5690 = call i64 @rt_wsub(i64 %r5688, i64 %r5689, i64 7)
  store i64 %r5690, ptr %t5691
  store i64 8, ptr %t5692
  %r5693 = load i64, ptr %t5691
  %r5694 = load i64, ptr %t5692
  %r5695 = call i64 @rt_wmul(i64 %r5693, i64 %r5694, i64 7)
  store i64 %r5695, ptr %t5696
  %r5697 = load i64, ptr %t5696
  %r5698 = load i64, ptr %t5696
  %r5699 = call i64 @malloc(i64 %r5698)
  store i64 %r5699, ptr %t5700
  %r5701 = load i64, ptr %t5700
  store i64 %r5701, ptr %t5702
  %r5703 = load i64, ptr %t5702
  store i64 %r5703, ptr %t5704
  store i64 0, ptr %t5705
  %r5706 = load i64, ptr %t5704
  %r5707 = load i64, ptr %t5705
  %r5708 = icmp eq i64 %r5706, %r5707
  %r5709 = zext i1 %r5708 to i64
  store i64 %r5709, ptr %t5710
  %r5711 = load i64, ptr %t5710
  %r5712 = icmp ne i64 %r5711, 0
  store i64 zeroinitializer, ptr %t5713
  br i1 %r5712, label %L5714, label %L5716
L5714:
  %r5717 = call i64 @rt_sv_fail()
  store i64 %r5717, ptr %t5718
  store i64 0, ptr %t5713
  br label %L5716
L5716:
  %r5719 = load i64, ptr %t5624
  store i64 %r5719, ptr %t5720
  %r5721 = load i64, ptr %t5720
  %r5722 = call i64 @rt_v_slot(i64 %r5721)
  store i64 %r5722, ptr %t5723
  store i64 16, ptr %t5724
  %r5725 = load i64, ptr %t5723
  %r5726 = load i64, ptr %t5724
  %r5727 = call i64 @rt_wadd(i64 %r5725, i64 %r5726, i64 7)
  store i64 %r5727, ptr %t5728
  %r5729 = load i64, ptr %t5728
  %r5730 = load i64, ptr %t5702
  store i64 %r5730, ptr %t5731
  %r5732 = load i64, ptr %t5731
  %r5733 = call i64 @rt_poke(i64 %r5729,i64 %r5732)
  store i64 %r5733, ptr %t5734
  %r5735 = load i64, ptr %t5624
  store i64 %r5735, ptr %t5736
  %r5737 = load i64, ptr %t5736
  %r5738 = call i64 @rt_v_slot(i64 %r5737)
  store i64 %r5738, ptr %t5739
  store i64 8, ptr %t5740
  %r5741 = load i64, ptr %t5739
  %r5742 = load i64, ptr %t5740
  %r5743 = call i64 @rt_wadd(i64 %r5741, i64 %r5742, i64 7)
  store i64 %r5743, ptr %t5744
  %r5745 = load i64, ptr %t5744
  %r5746 = load i64, ptr %t5543
  store i64 %r5746, ptr %t5747
  %r5748 = load i64, ptr %t5542
  store i64 %r5748, ptr %t5749
  %r5750 = load i64, ptr %t5747
  %r5751 = load i64, ptr %t5749
  %r5752 = call i64 @rt_wsub(i64 %r5750, i64 %r5751, i64 7)
  store i64 %r5752, ptr %t5753
  %r5754 = load i64, ptr %t5753
  %r5755 = call i64 @rt_poke(i64 %r5745,i64 %r5754)
  store i64 %r5755, ptr %t5756
  %r5757 = load i64, ptr %t5542
  store i64 %r5757, ptr %t5758
  %r5759 = load i64, ptr %t5758
  store i64 %r5759, ptr %t5760
  br label %L5761
L5761:
  %r5764 = load i64, ptr %t5760
  store i64 %r5764, ptr %t5765
  %r5766 = load i64, ptr %t5543
  store i64 %r5766, ptr %t5767
  %r5768 = load i64, ptr %t5765
  %r5769 = load i64, ptr %t5767
  %r5770 = icmp slt i64 %r5768, %r5769
  %r5771 = zext i1 %r5770 to i64
  store i64 %r5771, ptr %t5772
  %r5773 = load i64, ptr %t5772
  %r5774 = icmp ne i64 %r5773, 0
  br i1 %r5774, label %L5762, label %L5763
L5762:
  %r5775 = load i64, ptr %t5620
  store i64 %r5775, ptr %t5776
  %r5777 = load i64, ptr %t5776
  %r5778 = load i64, ptr %t5541
  store i64 %r5778, ptr %t5779
  %r5780 = load i64, ptr %t5779
  %r5781 = call i64 @rt_v_slot(i64 %r5780)
  store i64 %r5781, ptr %t5782
  store i64 16, ptr %t5783
  %r5784 = load i64, ptr %t5782
  %r5785 = load i64, ptr %t5783
  %r5786 = call i64 @rt_wadd(i64 %r5784, i64 %r5785, i64 7)
  store i64 %r5786, ptr %t5787
  %r5788 = load i64, ptr %t5787
  %r5789 = call i64 @rt_peek(i64 %r5788)
  store i64 %r5789, ptr %t5790
  %r5791 = load i64, ptr %t5760
  store i64 %r5791, ptr %t5792
  store i64 8, ptr %t5793
  %r5794 = load i64, ptr %t5792
  %r5795 = load i64, ptr %t5793
  %r5796 = call i64 @rt_wmul(i64 %r5794, i64 %r5795, i64 7)
  store i64 %r5796, ptr %t5797
  %r5798 = load i64, ptr %t5790
  %r5799 = load i64, ptr %t5797
  %r5800 = call i64 @rt_wadd(i64 %r5798, i64 %r5799, i64 7)
  store i64 %r5800, ptr %t5801
  %r5802 = load i64, ptr %t5801
  %r5803 = call i64 @rt_peek(i64 %r5802)
  store i64 %r5803, ptr %t5804
  %r5805 = load i64, ptr %t5804
  %r5806 = call i64 @rt_vec_copy_elem(i64 %r5777,i64 %r5805)
  store i64 %r5806, ptr %t5807
  %r5808 = load i64, ptr %t5807
  store i64 %r5808, ptr %t5809
  %r5810 = load i64, ptr %t5702
  store i64 %r5810, ptr %t5811
  %r5812 = load i64, ptr %t5760
  store i64 %r5812, ptr %t5813
  %r5814 = load i64, ptr %t5542
  store i64 %r5814, ptr %t5815
  %r5816 = load i64, ptr %t5813
  %r5817 = load i64, ptr %t5815
  %r5818 = call i64 @rt_wsub(i64 %r5816, i64 %r5817, i64 7)
  store i64 %r5818, ptr %t5819
  store i64 8, ptr %t5820
  %r5821 = load i64, ptr %t5819
  %r5822 = load i64, ptr %t5820
  %r5823 = call i64 @rt_wmul(i64 %r5821, i64 %r5822, i64 7)
  store i64 %r5823, ptr %t5824
  %r5825 = load i64, ptr %t5811
  %r5826 = load i64, ptr %t5824
  %r5827 = call i64 @rt_wadd(i64 %r5825, i64 %r5826, i64 7)
  store i64 %r5827, ptr %t5828
  %r5829 = load i64, ptr %t5828
  %r5830 = load i64, ptr %t5809
  store i64 %r5830, ptr %t5831
  %r5832 = load i64, ptr %t5831
  %r5833 = call i64 @rt_poke(i64 %r5829,i64 %r5832)
  store i64 %r5833, ptr %t5834
  %r5835 = load i64, ptr %t5624
  store i64 %r5835, ptr %t5836
  %r5837 = load i64, ptr %t5836
  %r5838 = call i64 @rt_v_slot(i64 %r5837)
  store i64 %r5838, ptr %t5839
  %r5840 = load i64, ptr %t5839
  %r5841 = load i64, ptr %t5760
  store i64 %r5841, ptr %t5842
  %r5843 = load i64, ptr %t5542
  store i64 %r5843, ptr %t5844
  %r5845 = load i64, ptr %t5842
  %r5846 = load i64, ptr %t5844
  %r5847 = call i64 @rt_wsub(i64 %r5845, i64 %r5846, i64 7)
  store i64 %r5847, ptr %t5848
  store i64 1, ptr %t5849
  %r5850 = load i64, ptr %t5848
  %r5851 = load i64, ptr %t5849
  %r5852 = call i64 @rt_wadd(i64 %r5850, i64 %r5851, i64 7)
  store i64 %r5852, ptr %t5853
  %r5854 = load i64, ptr %t5853
  %r5855 = call i64 @rt_poke(i64 %r5840,i64 %r5854)
  store i64 %r5855, ptr %t5856
  store i64 1, ptr %t5857
  %r5858 = load i64, ptr %t5760
  %r5859 = load i64, ptr %t5857
  %r5860 = call i64 @rt_wadd(i64 %r5858, i64 %r5859, i64 7)
  store i64 %r5860, ptr %t5861
  %r5862 = load i64, ptr %t5861
  store i64 %r5862, ptr %t5760
  br label %L5761
L5763:
  store i64 0, ptr %t5652
  br label %L5655
L5655:
  %r5863 = load i64, ptr %t5624
  store i64 %r5863, ptr %t5864
  %r5865 = load i64, ptr %t5864
  ret i64 %r5865
}
define i64 @rt_vec_copy(i64 %a137) {
entry:
  %t5866 = alloca i64
  %t5868 = alloca i64
  %t5870 = alloca i64
  %t5873 = alloca i64
  %t5876 = alloca i64
  %t5879 = alloca i64
  %t5882 = alloca i64
  store i64 %a137, ptr %t5866
  %r5867 = load i64, ptr %t5866
  store i64 %r5867, ptr %t5868
  %r5869 = load i64, ptr %t5868
  store i64 0, ptr %t5870
  %r5871 = load i64, ptr %t5870
  %r5872 = load i64, ptr %t5866
  store i64 %r5872, ptr %t5873
  %r5874 = load i64, ptr %t5873
  %r5875 = call i64 @rt_vec_obj(i64 %r5874)
  store i64 %r5875, ptr %t5876
  %r5877 = load i64, ptr %t5876
  %r5878 = call i64 @rt_peek(i64 %r5877)
  store i64 %r5878, ptr %t5879
  %r5880 = load i64, ptr %t5879
  %r5881 = call i64 @rt_vec_slice(i64 %r5869,i64 %r5871,i64 %r5880)
  store i64 %r5881, ptr %t5882
  %r5883 = load i64, ptr %t5882
  ret i64 %r5883
}
define i64 @rt_box_mem(i64 %a138,i64 %a139) {
entry:
  %t5884 = alloca i64
  %t5885 = alloca i64
  %t5887 = alloca i64
  %t5891 = alloca i64
  %t5893 = alloca i64
  %t5895 = alloca i64
  %t5896 = alloca i64
  %t5901 = alloca i64
  %t5909 = alloca i64
  %t5904 = alloca i64
  %t5910 = alloca i64
  %t5912 = alloca i64
  %t5915 = alloca i64
  %t5916 = alloca i64
  %t5920 = alloca i64
  %t5923 = alloca i64
  %t5925 = alloca i64
  %t5928 = alloca i64
  %t5931 = alloca i64
  %t5937 = alloca i64
  %t5939 = alloca i64
  store i64 %a138, ptr %t5884
  store i64 %a139, ptr %t5885
  %r5886 = load i64, ptr %t5885
  store i64 %r5886, ptr %t5887
  %r5888 = load i64, ptr %t5887
  %r5889 = load i64, ptr %t5887
  %r5890 = call i64 @malloc(i64 %r5889)
  store i64 %r5890, ptr %t5891
  %r5892 = load i64, ptr %t5891
  store i64 %r5892, ptr %t5893
  %r5894 = load i64, ptr %t5893
  store i64 %r5894, ptr %t5895
  store i64 0, ptr %t5896
  %r5897 = load i64, ptr %t5895
  %r5898 = load i64, ptr %t5896
  %r5899 = icmp eq i64 %r5897, %r5898
  %r5900 = zext i1 %r5899 to i64
  store i64 %r5900, ptr %t5901
  %r5902 = load i64, ptr %t5901
  %r5903 = icmp ne i64 %r5902, 0
  store i64 zeroinitializer, ptr %t5904
  br i1 %r5903, label %L5905, label %L5907
L5905:
  %r5908 = call i64 @rt_sv_fail()
  store i64 %r5908, ptr %t5909
  store i64 0, ptr %t5904
  br label %L5907
L5907:
  store i64 10, ptr %t5910
  %r5911 = load i64, ptr %t5910
  store i64 10, ptr %t5912
  %r5913 = load i64, ptr %t5912
  %r5914 = call i64 @rt_st(i64 %r5913)
  store i64 %r5914, ptr %t5915
  store i64 1, ptr %t5916
  %r5917 = load i64, ptr %t5915
  %r5918 = load i64, ptr %t5916
  %r5919 = call i64 @rt_wadd(i64 %r5917, i64 %r5918, i64 7)
  store i64 %r5919, ptr %t5920
  %r5921 = load i64, ptr %t5920
  %r5922 = call i64 @rt_set_st(i64 %r5911,i64 %r5921)
  store i64 %r5922, ptr %t5923
  %r5924 = load i64, ptr %t5893
  store i64 %r5924, ptr %t5925
  %r5926 = load i64, ptr %t5925
  %r5927 = load i64, ptr %t5884
  store i64 %r5927, ptr %t5928
  %r5929 = load i64, ptr %t5928
  %r5930 = load i64, ptr %t5885
  store i64 %r5930, ptr %t5931
  %r5932 = load i64, ptr %t5931
  %r5933 = load i64, ptr %t5925
  %r5934 = load i64, ptr %t5928
  %r5935 = load i64, ptr %t5931
  %r5936 = call i64 @memcpy(i64 %r5933, i64 %r5934, i64 %r5935)
  store i64 %r5936, ptr %t5937
  %r5938 = load i64, ptr %t5893
  store i64 %r5938, ptr %t5939
  %r5940 = load i64, ptr %t5939
  ret i64 %r5940
}
define i64 @rt_box_free(i64 %a140) {
entry:
  %t5941 = alloca i64
  %t5943 = alloca i64
  %t5946 = alloca i64
  %t5948 = alloca i64
  %t5951 = alloca i64
  %t5952 = alloca i64
  %t5956 = alloca i64
  %t5959 = alloca i64
  %t5960 = alloca i64
  store i64 %a140, ptr %t5941
  %r5942 = load i64, ptr %t5941
  store i64 %r5942, ptr %t5943
  %r5944 = load i64, ptr %t5943
  %r5945 = load i64, ptr %t5943
  call void @free(i64 %r5945)
  store i64 10, ptr %t5946
  %r5947 = load i64, ptr %t5946
  store i64 10, ptr %t5948
  %r5949 = load i64, ptr %t5948
  %r5950 = call i64 @rt_st(i64 %r5949)
  store i64 %r5950, ptr %t5951
  store i64 1, ptr %t5952
  %r5953 = load i64, ptr %t5951
  %r5954 = load i64, ptr %t5952
  %r5955 = call i64 @rt_wsub(i64 %r5953, i64 %r5954, i64 7)
  store i64 %r5955, ptr %t5956
  %r5957 = load i64, ptr %t5956
  %r5958 = call i64 @rt_set_st(i64 %r5947,i64 %r5957)
  store i64 %r5958, ptr %t5959
  store i64 0, ptr %t5960
  %r5961 = load i64, ptr %t5960
  ret i64 %r5961
}
define i64 @rt_raw_alloc(i64 %a141) {
entry:
  %t5962 = alloca i64
  %t5964 = alloca i64
  %t5966 = alloca i64
  %t5968 = alloca i64
  %t5969 = alloca i64
  %t5974 = alloca i64
  %t5981 = alloca i64
  %t5977 = alloca i64
  %t5983 = alloca i64
  %t5986 = alloca i64
  %t5991 = alloca i64
  %t5993 = alloca i64
  %t5995 = alloca i64
  %t5996 = alloca i64
  %t6001 = alloca i64
  %t6009 = alloca i64
  %t6004 = alloca i64
  %t6010 = alloca i64
  %t6012 = alloca i64
  %t6015 = alloca i64
  %t6016 = alloca i64
  %t6020 = alloca i64
  %t6023 = alloca i64
  %t6025 = alloca i64
  store i64 %a141, ptr %t5962
  %r5963 = load i64, ptr %t5962
  store i64 %r5963, ptr %t5964
  %r5965 = load i64, ptr %t5964
  store i64 %r5965, ptr %t5966
  %r5967 = load i64, ptr %t5966
  store i64 %r5967, ptr %t5968
  store i64 0, ptr %t5969
  %r5970 = load i64, ptr %t5968
  %r5971 = load i64, ptr %t5969
  %r5972 = icmp eq i64 %r5970, %r5971
  %r5973 = zext i1 %r5972 to i64
  store i64 %r5973, ptr %t5974
  %r5975 = load i64, ptr %t5974
  %r5976 = icmp ne i64 %r5975, 0
  store i64 zeroinitializer, ptr %t5977
  br i1 %r5976, label %L5978, label %L5980
L5978:
  store i64 1, ptr %t5981
  %r5982 = load i64, ptr %t5981
  store i64 %r5982, ptr %t5966
  store i64 0, ptr %t5977
  br label %L5980
L5980:
  store i64 1, ptr %t5983
  %r5984 = load i64, ptr %t5983
  %r5985 = load i64, ptr %t5966
  store i64 %r5985, ptr %t5986
  %r5987 = load i64, ptr %t5986
  %r5988 = load i64, ptr %t5983
  %r5989 = load i64, ptr %t5986
  %r5990 = call i64 @calloc(i64 %r5988, i64 %r5989)
  store i64 %r5990, ptr %t5991
  %r5992 = load i64, ptr %t5991
  store i64 %r5992, ptr %t5993
  %r5994 = load i64, ptr %t5993
  store i64 %r5994, ptr %t5995
  store i64 0, ptr %t5996
  %r5997 = load i64, ptr %t5995
  %r5998 = load i64, ptr %t5996
  %r5999 = icmp eq i64 %r5997, %r5998
  %r6000 = zext i1 %r5999 to i64
  store i64 %r6000, ptr %t6001
  %r6002 = load i64, ptr %t6001
  %r6003 = icmp ne i64 %r6002, 0
  store i64 zeroinitializer, ptr %t6004
  br i1 %r6003, label %L6005, label %L6007
L6005:
  %r6008 = call i64 @rt_sv_fail()
  store i64 %r6008, ptr %t6009
  store i64 0, ptr %t6004
  br label %L6007
L6007:
  store i64 10, ptr %t6010
  %r6011 = load i64, ptr %t6010
  store i64 10, ptr %t6012
  %r6013 = load i64, ptr %t6012
  %r6014 = call i64 @rt_st(i64 %r6013)
  store i64 %r6014, ptr %t6015
  store i64 1, ptr %t6016
  %r6017 = load i64, ptr %t6015
  %r6018 = load i64, ptr %t6016
  %r6019 = call i64 @rt_wadd(i64 %r6017, i64 %r6018, i64 7)
  store i64 %r6019, ptr %t6020
  %r6021 = load i64, ptr %t6020
  %r6022 = call i64 @rt_set_st(i64 %r6011,i64 %r6021)
  store i64 %r6022, ptr %t6023
  %r6024 = load i64, ptr %t5993
  store i64 %r6024, ptr %t6025
  %r6026 = load i64, ptr %t6025
  ret i64 %r6026
}
define i64 @rt_raw_free(i64 %a142) {
entry:
  %t6027 = alloca i64
  %t6029 = alloca i64
  %t6032 = alloca i64
  %t6034 = alloca i64
  %t6037 = alloca i64
  %t6038 = alloca i64
  %t6042 = alloca i64
  %t6045 = alloca i64
  %t6046 = alloca i64
  store i64 %a142, ptr %t6027
  %r6028 = load i64, ptr %t6027
  store i64 %r6028, ptr %t6029
  %r6030 = load i64, ptr %t6029
  %r6031 = load i64, ptr %t6029
  call void @free(i64 %r6031)
  store i64 10, ptr %t6032
  %r6033 = load i64, ptr %t6032
  store i64 10, ptr %t6034
  %r6035 = load i64, ptr %t6034
  %r6036 = call i64 @rt_st(i64 %r6035)
  store i64 %r6036, ptr %t6037
  store i64 1, ptr %t6038
  %r6039 = load i64, ptr %t6037
  %r6040 = load i64, ptr %t6038
  %r6041 = call i64 @rt_wsub(i64 %r6039, i64 %r6040, i64 7)
  store i64 %r6041, ptr %t6042
  %r6043 = load i64, ptr %t6042
  %r6044 = call i64 @rt_set_st(i64 %r6033,i64 %r6043)
  store i64 %r6044, ptr %t6045
  store i64 0, ptr %t6046
  %r6047 = load i64, ptr %t6046
  ret i64 %r6047
}
define i64 @rt_raw_read8(i64 %a143) {
entry:
  %t6048 = alloca i64
  %t6050 = alloca i64
  %t6053 = alloca i64
  store i64 %a143, ptr %t6048
  %r6049 = load i64, ptr %t6048
  store i64 %r6049, ptr %t6050
  %r6051 = load i64, ptr %t6050
  %r6052 = call i64 @rt_peek8(i64 %r6051)
  store i64 %r6052, ptr %t6053
  %r6054 = load i64, ptr %t6053
  ret i64 %r6054
}
define i64 @rt_raw_write8(i64 %a144,i64 %a145) {
entry:
  %t6055 = alloca i64
  %t6056 = alloca i64
  %t6058 = alloca i64
  %t6061 = alloca i64
  %t6064 = alloca i64
  %t6065 = alloca i64
  store i64 %a144, ptr %t6055
  store i64 %a145, ptr %t6056
  %r6057 = load i64, ptr %t6055
  store i64 %r6057, ptr %t6058
  %r6059 = load i64, ptr %t6058
  %r6060 = load i64, ptr %t6056
  store i64 %r6060, ptr %t6061
  %r6062 = load i64, ptr %t6061
  %r6063 = call i64 @rt_poke8(i64 %r6059,i64 %r6062)
  store i64 %r6063, ptr %t6064
  store i64 0, ptr %t6065
  %r6066 = load i64, ptr %t6065
  ret i64 %r6066
}
define i64 @rt_raw_read64(i64 %a146) {
entry:
  %t6067 = alloca i64
  %t6069 = alloca i64
  %t6072 = alloca i64
  store i64 %a146, ptr %t6067
  %r6068 = load i64, ptr %t6067
  store i64 %r6068, ptr %t6069
  %r6070 = load i64, ptr %t6069
  %r6071 = call i64 @rt_peek(i64 %r6070)
  store i64 %r6071, ptr %t6072
  %r6073 = load i64, ptr %t6072
  ret i64 %r6073
}
define i64 @rt_raw_write64(i64 %a147,i64 %a148) {
entry:
  %t6074 = alloca i64
  %t6075 = alloca i64
  %t6077 = alloca i64
  %t6080 = alloca i64
  %t6083 = alloca i64
  %t6084 = alloca i64
  store i64 %a147, ptr %t6074
  store i64 %a148, ptr %t6075
  %r6076 = load i64, ptr %t6074
  store i64 %r6076, ptr %t6077
  %r6078 = load i64, ptr %t6077
  %r6079 = load i64, ptr %t6075
  store i64 %r6079, ptr %t6080
  %r6081 = load i64, ptr %t6080
  %r6082 = call i64 @rt_poke(i64 %r6078,i64 %r6081)
  store i64 %r6082, ptr %t6083
  store i64 0, ptr %t6084
  %r6085 = load i64, ptr %t6084
  ret i64 %r6085
}
define i64 @rt_raw_copy(i64 %a149,i64 %a150,i64 %a151) {
entry:
  %t6086 = alloca i64
  %t6087 = alloca i64
  %t6088 = alloca i64
  %t6090 = alloca i64
  %t6093 = alloca i64
  %t6096 = alloca i64
  %t6102 = alloca i64
  %t6103 = alloca i64
  store i64 %a149, ptr %t6086
  store i64 %a150, ptr %t6087
  store i64 %a151, ptr %t6088
  %r6089 = load i64, ptr %t6086
  store i64 %r6089, ptr %t6090
  %r6091 = load i64, ptr %t6090
  %r6092 = load i64, ptr %t6087
  store i64 %r6092, ptr %t6093
  %r6094 = load i64, ptr %t6093
  %r6095 = load i64, ptr %t6088
  store i64 %r6095, ptr %t6096
  %r6097 = load i64, ptr %t6096
  %r6098 = load i64, ptr %t6090
  %r6099 = load i64, ptr %t6093
  %r6100 = load i64, ptr %t6096
  %r6101 = call i64 @memmove(i64 %r6098, i64 %r6099, i64 %r6100)
  store i64 %r6101, ptr %t6102
  store i64 0, ptr %t6103
  %r6104 = load i64, ptr %t6103
  ret i64 %r6104
}
define i64 @rt_raw_string_addr(i64 %a152) {
entry:
  %t6105 = alloca i64
  %t6107 = alloca i64
  %t6110 = alloca i64
  %t6111 = alloca i64
  %t6115 = alloca i64
  %t6118 = alloca i64
  store i64 %a152, ptr %t6105
  %r6106 = load i64, ptr %t6105
  store i64 %r6106, ptr %t6107
  %r6108 = load i64, ptr %t6107
  %r6109 = call i64 @rt_sv_obj(i64 %r6108)
  store i64 %r6109, ptr %t6110
  store i64 16, ptr %t6111
  %r6112 = load i64, ptr %t6110
  %r6113 = load i64, ptr %t6111
  %r6114 = call i64 @rt_wadd(i64 %r6112, i64 %r6113, i64 7)
  store i64 %r6114, ptr %t6115
  %r6116 = load i64, ptr %t6115
  %r6117 = call i64 @rt_peek(i64 %r6116)
  store i64 %r6117, ptr %t6118
  %r6119 = load i64, ptr %t6118
  ret i64 %r6119
}
define i64 @rt_raw_string_from(i64 %a153,i64 %a154) {
entry:
  %t6120 = alloca i64
  %t6121 = alloca i64
  %t6123 = alloca i64
  %t6124 = alloca i64
  %t6129 = alloca i64
  %t6137 = alloca i64
  %t6132 = alloca i64
  %t6139 = alloca i64
  %t6141 = alloca i64
  %t6143 = alloca i64
  %t6144 = alloca i64
  %t6149 = alloca i64
  %t6157 = alloca i64
  %t6160 = alloca i64
  %t6162 = alloca i64
  %t6164 = alloca i64
  %t6167 = alloca i64
  %t6170 = alloca i64
  %t6172 = alloca i64
  %t6173 = alloca i64
  %t6177 = alloca i64
  %t6180 = alloca i64
  %t6183 = alloca i64
  %t6186 = alloca i64
  %t6192 = alloca i64
  %t6194 = alloca i64
  %t6197 = alloca i64
  %t6200 = alloca i64
  %t6152 = alloca i64
  %t6202 = alloca i64
  store i64 %a153, ptr %t6120
  store i64 %a154, ptr %t6121
  %r6122 = load i64, ptr %t6121
  store i64 %r6122, ptr %t6123
  store i64 0, ptr %t6124
  %r6125 = load i64, ptr %t6123
  %r6126 = load i64, ptr %t6124
  %r6127 = icmp slt i64 %r6125, %r6126
  %r6128 = zext i1 %r6127 to i64
  store i64 %r6128, ptr %t6129
  %r6130 = load i64, ptr %t6129
  %r6131 = icmp ne i64 %r6130, 0
  store i64 zeroinitializer, ptr %t6132
  br i1 %r6131, label %L6133, label %L6135
L6133:
  %r6136 = call i64 @rt_sv_fail()
  store i64 %r6136, ptr %t6137
  store i64 0, ptr %t6132
  br label %L6135
L6135:
  %r6138 = call i64 @rt_str_new()
  store i64 %r6138, ptr %t6139
  %r6140 = load i64, ptr %t6139
  store i64 %r6140, ptr %t6141
  %r6142 = load i64, ptr %t6121
  store i64 %r6142, ptr %t6143
  store i64 0, ptr %t6144
  %r6145 = load i64, ptr %t6143
  %r6146 = load i64, ptr %t6144
  %r6147 = icmp ne i64 %r6145, %r6146
  %r6148 = zext i1 %r6147 to i64
  store i64 %r6148, ptr %t6149
  %r6150 = load i64, ptr %t6149
  %r6151 = icmp ne i64 %r6150, 0
  store i64 zeroinitializer, ptr %t6152
  br i1 %r6151, label %L6153, label %L6155
L6153:
  %r6156 = load i64, ptr %t6141
  store i64 %r6156, ptr %t6157
  %r6158 = load i64, ptr %t6157
  %r6159 = call i64 @rt_sv_obj(i64 %r6158)
  store i64 %r6159, ptr %t6160
  %r6161 = load i64, ptr %t6160
  store i64 %r6161, ptr %t6162
  %r6163 = load i64, ptr %t6162
  store i64 %r6163, ptr %t6164
  %r6165 = load i64, ptr %t6164
  %r6166 = load i64, ptr %t6121
  store i64 %r6166, ptr %t6167
  %r6168 = load i64, ptr %t6167
  %r6169 = call i64 @rt_s_reserve(i64 %r6165,i64 %r6168)
  store i64 %r6169, ptr %t6170
  %r6171 = load i64, ptr %t6162
  store i64 %r6171, ptr %t6172
  store i64 16, ptr %t6173
  %r6174 = load i64, ptr %t6172
  %r6175 = load i64, ptr %t6173
  %r6176 = call i64 @rt_wadd(i64 %r6174, i64 %r6175, i64 7)
  store i64 %r6176, ptr %t6177
  %r6178 = load i64, ptr %t6177
  %r6179 = call i64 @rt_peek(i64 %r6178)
  store i64 %r6179, ptr %t6180
  %r6181 = load i64, ptr %t6180
  %r6182 = load i64, ptr %t6120
  store i64 %r6182, ptr %t6183
  %r6184 = load i64, ptr %t6183
  %r6185 = load i64, ptr %t6121
  store i64 %r6185, ptr %t6186
  %r6187 = load i64, ptr %t6186
  %r6188 = load i64, ptr %t6180
  %r6189 = load i64, ptr %t6183
  %r6190 = load i64, ptr %t6186
  %r6191 = call i64 @memcpy(i64 %r6188, i64 %r6189, i64 %r6190)
  store i64 %r6191, ptr %t6192
  %r6193 = load i64, ptr %t6162
  store i64 %r6193, ptr %t6194
  %r6195 = load i64, ptr %t6194
  %r6196 = load i64, ptr %t6121
  store i64 %r6196, ptr %t6197
  %r6198 = load i64, ptr %t6197
  %r6199 = call i64 @rt_poke(i64 %r6195,i64 %r6198)
  store i64 %r6199, ptr %t6200
  store i64 0, ptr %t6152
  br label %L6155
L6155:
  %r6201 = load i64, ptr %t6141
  store i64 %r6201, ptr %t6202
  %r6203 = load i64, ptr %t6202
  ret i64 %r6203
}
define i64 @rt_fn_copy(i64 %a155) {
entry:
  %t6204 = alloca i64
  %t6206 = alloca i64
  %t6207 = alloca i64
  %t6212 = alloca i64
  %t6214 = alloca i64
  %t6220 = alloca i64
  %t6221 = alloca i64
  %t6226 = alloca i64
  %t6235 = alloca i64
  %t6230 = alloca i64
  %t6239 = alloca i64
  %t6240 = alloca i64
  %t6244 = alloca i64
  %t6247 = alloca i64
  %t6248 = alloca i64
  %t6252 = alloca i64
  %t6255 = alloca i64
  %t6256 = alloca i64
  %t6260 = alloca i64
  %t6263 = alloca i64
  %t6265 = alloca i64
  store i64 %a155, ptr %t6204
  %r6205 = load i64, ptr %t6204
  store i64 %r6205, ptr %t6206
  store i64 0, ptr %t6207
  %r6208 = load i64, ptr %t6206
  %r6209 = load i64, ptr %t6207
  %r6210 = icmp eq i64 %r6208, %r6209
  %r6211 = zext i1 %r6210 to i64
  store i64 %r6211, ptr %t6212
  %r6213 = load i64, ptr %t6212
  store i64 %r6213, ptr %t6214
  %r6215 = load i64, ptr %t6214
  %r6216 = icmp ne i64 %r6215, 0
  br i1 %r6216, label %L6218, label %L6217
L6217:
  %r6219 = load i64, ptr %t6204
  store i64 %r6219, ptr %t6220
  store i64 -1, ptr %t6221
  %r6222 = load i64, ptr %t6220
  %r6223 = load i64, ptr %t6221
  %r6224 = icmp eq i64 %r6222, %r6223
  %r6225 = zext i1 %r6224 to i64
  store i64 %r6225, ptr %t6226
  %r6227 = load i64, ptr %t6226
  store i64 %r6227, ptr %t6214
  br label %L6218
L6218:
  %r6228 = load i64, ptr %t6214
  %r6229 = icmp ne i64 %r6228, 0
  store i64 zeroinitializer, ptr %t6230
  br i1 %r6229, label %L6231, label %L6233
L6231:
  %r6234 = load i64, ptr %t6204
  store i64 %r6234, ptr %t6235
  %r6236 = load i64, ptr %t6235
  ret i64 %r6236
L6237:
  store i64 0, ptr %t6230
  br label %L6233
L6233:
  %r6238 = load i64, ptr %t6204
  store i64 %r6238, ptr %t6239
  store i64 8, ptr %t6240
  %r6241 = load i64, ptr %t6239
  %r6242 = load i64, ptr %t6240
  %r6243 = call i64 @rt_wadd(i64 %r6241, i64 %r6242, i64 7)
  store i64 %r6243, ptr %t6244
  %r6245 = load i64, ptr %t6244
  %r6246 = load i64, ptr %t6204
  store i64 %r6246, ptr %t6247
  store i64 8, ptr %t6248
  %r6249 = load i64, ptr %t6247
  %r6250 = load i64, ptr %t6248
  %r6251 = call i64 @rt_wadd(i64 %r6249, i64 %r6250, i64 7)
  store i64 %r6251, ptr %t6252
  %r6253 = load i64, ptr %t6252
  %r6254 = call i64 @rt_peek(i64 %r6253)
  store i64 %r6254, ptr %t6255
  store i64 1, ptr %t6256
  %r6257 = load i64, ptr %t6255
  %r6258 = load i64, ptr %t6256
  %r6259 = call i64 @rt_wadd(i64 %r6257, i64 %r6258, i64 7)
  store i64 %r6259, ptr %t6260
  %r6261 = load i64, ptr %t6260
  %r6262 = call i64 @rt_poke(i64 %r6245,i64 %r6261)
  store i64 %r6262, ptr %t6263
  %r6264 = load i64, ptr %t6204
  store i64 %r6264, ptr %t6265
  %r6266 = load i64, ptr %t6265
  ret i64 %r6266
}
define i64 @rt_fn_free(i64 %a156) {
entry:
  %t6267 = alloca i64
  %t6269 = alloca i64
  %t6270 = alloca i64
  %t6275 = alloca i64
  %t6277 = alloca i64
  %t6283 = alloca i64
  %t6284 = alloca i64
  %t6289 = alloca i64
  %t6297 = alloca i64
  %t6293 = alloca i64
  %t6301 = alloca i64
  %t6302 = alloca i64
  %t6306 = alloca i64
  %t6309 = alloca i64
  %t6310 = alloca i64
  %t6314 = alloca i64
  %t6316 = alloca i64
  %t6318 = alloca i64
  %t6319 = alloca i64
  %t6324 = alloca i64
  %t6332 = alloca i64
  %t6333 = alloca i64
  %t6337 = alloca i64
  %t6340 = alloca i64
  %t6343 = alloca i64
  %t6344 = alloca i64
  %t6327 = alloca i64
  %t6348 = alloca i64
  %t6349 = alloca i64
  %t6353 = alloca i64
  %t6356 = alloca i64
  %t6358 = alloca i64
  %t6360 = alloca i64
  %t6361 = alloca i64
  %t6366 = alloca i64
  %t6374 = alloca i64
  %t6377 = alloca i64
  %t6379 = alloca i64
  %t6369 = alloca i64
  %t6385 = alloca i64
  %t6388 = alloca i64
  store i64 %a156, ptr %t6267
  %r6268 = load i64, ptr %t6267
  store i64 %r6268, ptr %t6269
  store i64 0, ptr %t6270
  %r6271 = load i64, ptr %t6269
  %r6272 = load i64, ptr %t6270
  %r6273 = icmp eq i64 %r6271, %r6272
  %r6274 = zext i1 %r6273 to i64
  store i64 %r6274, ptr %t6275
  %r6276 = load i64, ptr %t6275
  store i64 %r6276, ptr %t6277
  %r6278 = load i64, ptr %t6277
  %r6279 = icmp ne i64 %r6278, 0
  br i1 %r6279, label %L6281, label %L6280
L6280:
  %r6282 = load i64, ptr %t6267
  store i64 %r6282, ptr %t6283
  store i64 -1, ptr %t6284
  %r6285 = load i64, ptr %t6283
  %r6286 = load i64, ptr %t6284
  %r6287 = icmp eq i64 %r6285, %r6286
  %r6288 = zext i1 %r6287 to i64
  store i64 %r6288, ptr %t6289
  %r6290 = load i64, ptr %t6289
  store i64 %r6290, ptr %t6277
  br label %L6281
L6281:
  %r6291 = load i64, ptr %t6277
  %r6292 = icmp ne i64 %r6291, 0
  store i64 zeroinitializer, ptr %t6293
  br i1 %r6292, label %L6294, label %L6296
L6294:
  store i64 0, ptr %t6297
  %r6298 = load i64, ptr %t6297
  ret i64 %r6298
L6299:
  store i64 0, ptr %t6293
  br label %L6296
L6296:
  %r6300 = load i64, ptr %t6267
  store i64 %r6300, ptr %t6301
  store i64 8, ptr %t6302
  %r6303 = load i64, ptr %t6301
  %r6304 = load i64, ptr %t6302
  %r6305 = call i64 @rt_wadd(i64 %r6303, i64 %r6304, i64 7)
  store i64 %r6305, ptr %t6306
  %r6307 = load i64, ptr %t6306
  %r6308 = call i64 @rt_peek(i64 %r6307)
  store i64 %r6308, ptr %t6309
  store i64 1, ptr %t6310
  %r6311 = load i64, ptr %t6309
  %r6312 = load i64, ptr %t6310
  %r6313 = call i64 @rt_wsub(i64 %r6311, i64 %r6312, i64 7)
  store i64 %r6313, ptr %t6314
  %r6315 = load i64, ptr %t6314
  store i64 %r6315, ptr %t6316
  %r6317 = load i64, ptr %t6316
  store i64 %r6317, ptr %t6318
  store i64 0, ptr %t6319
  %r6320 = load i64, ptr %t6318
  %r6321 = load i64, ptr %t6319
  %r6322 = icmp sgt i64 %r6320, %r6321
  %r6323 = zext i1 %r6322 to i64
  store i64 %r6323, ptr %t6324
  %r6325 = load i64, ptr %t6324
  %r6326 = icmp ne i64 %r6325, 0
  store i64 zeroinitializer, ptr %t6327
  br i1 %r6326, label %L6328, label %L6330
L6328:
  %r6331 = load i64, ptr %t6267
  store i64 %r6331, ptr %t6332
  store i64 8, ptr %t6333
  %r6334 = load i64, ptr %t6332
  %r6335 = load i64, ptr %t6333
  %r6336 = call i64 @rt_wadd(i64 %r6334, i64 %r6335, i64 7)
  store i64 %r6336, ptr %t6337
  %r6338 = load i64, ptr %t6337
  %r6339 = load i64, ptr %t6316
  store i64 %r6339, ptr %t6340
  %r6341 = load i64, ptr %t6340
  %r6342 = call i64 @rt_poke(i64 %r6338,i64 %r6341)
  store i64 %r6342, ptr %t6343
  store i64 0, ptr %t6344
  %r6345 = load i64, ptr %t6344
  ret i64 %r6345
L6346:
  store i64 0, ptr %t6327
  br label %L6330
L6330:
  %r6347 = load i64, ptr %t6267
  store i64 %r6347, ptr %t6348
  store i64 16, ptr %t6349
  %r6350 = load i64, ptr %t6348
  %r6351 = load i64, ptr %t6349
  %r6352 = call i64 @rt_wadd(i64 %r6350, i64 %r6351, i64 7)
  store i64 %r6352, ptr %t6353
  %r6354 = load i64, ptr %t6353
  %r6355 = call i64 @rt_peek(i64 %r6354)
  store i64 %r6355, ptr %t6356
  %r6357 = load i64, ptr %t6356
  store i64 %r6357, ptr %t6358
  %r6359 = load i64, ptr %t6358
  store i64 %r6359, ptr %t6360
  store i64 0, ptr %t6361
  %r6362 = load i64, ptr %t6360
  %r6363 = load i64, ptr %t6361
  %r6364 = icmp ne i64 %r6362, %r6363
  %r6365 = zext i1 %r6364 to i64
  store i64 %r6365, ptr %t6366
  %r6367 = load i64, ptr %t6366
  %r6368 = icmp ne i64 %r6367, 0
  store i64 zeroinitializer, ptr %t6369
  br i1 %r6368, label %L6370, label %L6372
L6370:
  %r6373 = load i64, ptr %t6358
  store i64 %r6373, ptr %t6374
  %r6375 = load i64, ptr %t6374
  %r6376 = load i64, ptr %t6267
  store i64 %r6376, ptr %t6377
  %r6378 = load i64, ptr %t6377
  store i64 0, ptr %t6379
  %r6380 = load i64, ptr %t6379
  %r6381 = load i64, ptr %t6374
  %r6382 = load i64, ptr %t6377
  %r6383 = load i64, ptr %t6379
  call void @tr_call2v(i64 %r6381, i64 %r6382, i64 %r6383)
  store i64 0, ptr %t6369
  br label %L6372
L6372:
  %r6384 = load i64, ptr %t6267
  store i64 %r6384, ptr %t6385
  %r6386 = load i64, ptr %t6385
  %r6387 = call i64 @rt_box_free(i64 %r6386)
  store i64 %r6387, ptr %t6388
  %r6389 = load i64, ptr %t6388
  ret i64 %r6389
}
define i64 @rt_set_hooks(i64 %a157,i64 %a158) {
entry:
  %t6390 = alloca i64
  %t6391 = alloca i64
  %t6392 = alloca i64
  %t6395 = alloca i64
  %t6398 = alloca i64
  %t6399 = alloca i64
  %t6402 = alloca i64
  %t6405 = alloca i64
  store i64 %a157, ptr %t6390
  store i64 %a158, ptr %t6391
  store i64 11, ptr %t6392
  %r6393 = load i64, ptr %t6392
  %r6394 = load i64, ptr %t6390
  store i64 %r6394, ptr %t6395
  %r6396 = load i64, ptr %t6395
  %r6397 = call i64 @rt_set_st(i64 %r6393,i64 %r6396)
  store i64 %r6397, ptr %t6398
  store i64 12, ptr %t6399
  %r6400 = load i64, ptr %t6399
  %r6401 = load i64, ptr %t6391
  store i64 %r6401, ptr %t6402
  %r6403 = load i64, ptr %t6402
  %r6404 = call i64 @rt_set_st(i64 %r6400,i64 %r6403)
  store i64 %r6404, ptr %t6405
  ret i64 0
}
define i64 @rt_runtime_init() {
entry:
  %t6407 = alloca i64
  %t6409 = alloca i64
  %t6411 = alloca i64
  %t6412 = alloca i64
  %t6417 = alloca i64
  %t6424 = alloca i64
  %t6426 = alloca i64
  %t6429 = alloca i64
  %t6430 = alloca i64
  %t6432 = alloca i64
  %t6435 = alloca i64
  %t6420 = alloca i64
  %r6406 = call i64 @tr_stats_wanted()
  store i64 %r6406, ptr %t6407
  %r6408 = load i64, ptr %t6407
  store i64 %r6408, ptr %t6409
  %r6410 = load i64, ptr %t6409
  store i64 %r6410, ptr %t6411
  store i64 0, ptr %t6412
  %r6413 = load i64, ptr %t6411
  %r6414 = load i64, ptr %t6412
  %r6415 = icmp ne i64 %r6413, %r6414
  %r6416 = zext i1 %r6415 to i64
  store i64 %r6416, ptr %t6417
  %r6418 = load i64, ptr %t6417
  %r6419 = icmp ne i64 %r6418, 0
  store i64 zeroinitializer, ptr %t6420
  br i1 %r6419, label %L6421, label %L6423
L6421:
  store i64 13, ptr %t6424
  %r6425 = load i64, ptr %t6424
  store i64 1, ptr %t6426
  %r6427 = load i64, ptr %t6426
  %r6428 = call i64 @rt_set_st(i64 %r6425,i64 %r6427)
  store i64 %r6428, ptr %t6429
  store i64 3, ptr %t6430
  %r6431 = load i64, ptr %t6430
  store i64 1, ptr %t6432
  %r6433 = load i64, ptr %t6432
  %r6434 = call i64 @rt_set_shared(i64 %r6431,i64 %r6433)
  store i64 %r6434, ptr %t6435
  call void @tr_at_exit()
  store i64 0, ptr %t6420
  br label %L6423
L6423:
  %r6436 = load i64, ptr %t6420
  ret i64 %r6436
}
define i64 @rt_set_stats(i64 %a159) {
entry:
  %t6437 = alloca i64
  %t6438 = alloca i64
  %t6441 = alloca i64
  %t6444 = alloca i64
  store i64 %a159, ptr %t6437
  store i64 13, ptr %t6438
  %r6439 = load i64, ptr %t6438
  %r6440 = load i64, ptr %t6437
  store i64 %r6440, ptr %t6441
  %r6442 = load i64, ptr %t6441
  %r6443 = call i64 @rt_set_st(i64 %r6439,i64 %r6442)
  store i64 %r6443, ptr %t6444
  ret i64 0
}
define i64 @rt_runtime_finish() {
entry:
  %t6445 = alloca i64
  %t6448 = alloca i64
  %t6449 = alloca i64
  %t6454 = alloca i64
  %t6457 = alloca i64
  %t6463 = alloca i64
  %t6464 = alloca i64
  %t6467 = alloca i64
  %t6470 = alloca i64
  %t6472 = alloca i64
  %t6473 = alloca i64
  %t6476 = alloca i64
  %t6479 = alloca i64
  %t6481 = alloca i64
  %t6482 = alloca i64
  %t6485 = alloca i64
  %t6488 = alloca i64
  %t6490 = alloca i64
  %t6491 = alloca i64
  %t6494 = alloca i64
  %t6497 = alloca i64
  %t6499 = alloca i64
  %t6500 = alloca i64
  %t6503 = alloca i64
  %t6506 = alloca i64
  %t6507 = alloca i64
  %t6510 = alloca i64
  store i64 13, ptr %t6445
  %r6446 = load i64, ptr %t6445
  %r6447 = call i64 @rt_st(i64 %r6446)
  store i64 %r6447, ptr %t6448
  store i64 0, ptr %t6449
  %r6450 = load i64, ptr %t6448
  %r6451 = load i64, ptr %t6449
  %r6452 = icmp eq i64 %r6450, %r6451
  %r6453 = zext i1 %r6452 to i64
  store i64 %r6453, ptr %t6454
  %r6455 = load i64, ptr %t6454
  %r6456 = icmp ne i64 %r6455, 0
  store i64 zeroinitializer, ptr %t6457
  br i1 %r6456, label %L6458, label %L6460
L6458:
  ret i64 0
L6461:
  store i64 0, ptr %t6457
  br label %L6460
L6460:
  %r6462 = call i64 @rt_m_stats_a()
  store i64 %r6462, ptr %t6463
  store i64 4, ptr %t6464
  %r6465 = load i64, ptr %t6464
  %r6466 = call i64 @rt_st(i64 %r6465)
  store i64 %r6466, ptr %t6467
  %r6468 = load i64, ptr %t6467
  %r6469 = call i64 @rt_err_int(i64 %r6468)
  store i64 %r6469, ptr %t6470
  %r6471 = call i64 @rt_m_stats_b()
  store i64 %r6471, ptr %t6472
  store i64 9, ptr %t6473
  %r6474 = load i64, ptr %t6473
  %r6475 = call i64 @rt_st(i64 %r6474)
  store i64 %r6475, ptr %t6476
  %r6477 = load i64, ptr %t6476
  %r6478 = call i64 @rt_err_int(i64 %r6477)
  store i64 %r6478, ptr %t6479
  %r6480 = call i64 @rt_m_stats_c()
  store i64 %r6480, ptr %t6481
  store i64 10, ptr %t6482
  %r6483 = load i64, ptr %t6482
  %r6484 = call i64 @rt_st(i64 %r6483)
  store i64 %r6484, ptr %t6485
  %r6486 = load i64, ptr %t6485
  %r6487 = call i64 @rt_err_int(i64 %r6486)
  store i64 %r6487, ptr %t6488
  %r6489 = call i64 @rt_m_stats_d()
  store i64 %r6489, ptr %t6490
  store i64 1, ptr %t6491
  %r6492 = load i64, ptr %t6491
  %r6493 = call i64 @rt_st(i64 %r6492)
  store i64 %r6493, ptr %t6494
  %r6495 = load i64, ptr %t6494
  %r6496 = call i64 @rt_err_int(i64 %r6495)
  store i64 %r6496, ptr %t6497
  %r6498 = call i64 @rt_m_stats_b()
  store i64 %r6498, ptr %t6499
  store i64 6, ptr %t6500
  %r6501 = load i64, ptr %t6500
  %r6502 = call i64 @rt_st(i64 %r6501)
  store i64 %r6502, ptr %t6503
  %r6504 = load i64, ptr %t6503
  %r6505 = call i64 @rt_err_int(i64 %r6504)
  store i64 %r6505, ptr %t6506
  store i64 10, ptr %t6507
  %r6508 = load i64, ptr %t6507
  %r6509 = call i64 @rt_err(i64 %r6508)
  store i64 %r6509, ptr %t6510
  ret i64 0
}
define i64 @rt_m_task_args() {
entry:
  %t6511 = alloca i64
  %t6514 = alloca i64
  %t6515 = alloca i64
  %t6518 = alloca i64
  %t6519 = alloca i64
  %t6522 = alloca i64
  %t6523 = alloca i64
  %t6526 = alloca i64
  %t6527 = alloca i64
  %t6530 = alloca i64
  %t6531 = alloca i64
  %t6534 = alloca i64
  %t6535 = alloca i64
  %t6538 = alloca i64
  %t6539 = alloca i64
  %t6542 = alloca i64
  %t6543 = alloca i64
  %t6546 = alloca i64
  %t6547 = alloca i64
  %t6550 = alloca i64
  %t6551 = alloca i64
  %t6554 = alloca i64
  %t6555 = alloca i64
  %t6558 = alloca i64
  %t6559 = alloca i64
  %t6562 = alloca i64
  %t6563 = alloca i64
  %t6566 = alloca i64
  %t6567 = alloca i64
  %t6570 = alloca i64
  %t6571 = alloca i64
  %t6574 = alloca i64
  %t6575 = alloca i64
  %t6578 = alloca i64
  %t6579 = alloca i64
  %t6582 = alloca i64
  %t6583 = alloca i64
  %t6586 = alloca i64
  %t6587 = alloca i64
  %t6590 = alloca i64
  %t6591 = alloca i64
  %t6594 = alloca i64
  %t6595 = alloca i64
  %t6598 = alloca i64
  %t6599 = alloca i64
  %t6602 = alloca i64
  %t6603 = alloca i64
  %t6606 = alloca i64
  %t6607 = alloca i64
  %t6610 = alloca i64
  %t6611 = alloca i64
  %t6614 = alloca i64
  %t6615 = alloca i64
  %t6618 = alloca i64
  store i64 105, ptr %t6511
  %r6512 = load i64, ptr %t6511
  %r6513 = call i64 @rt_err(i64 %r6512)
  store i64 %r6513, ptr %t6514
  store i64 110, ptr %t6515
  %r6516 = load i64, ptr %t6515
  %r6517 = call i64 @rt_err(i64 %r6516)
  store i64 %r6517, ptr %t6518
  store i64 118, ptr %t6519
  %r6520 = load i64, ptr %t6519
  %r6521 = call i64 @rt_err(i64 %r6520)
  store i64 %r6521, ptr %t6522
  store i64 97, ptr %t6523
  %r6524 = load i64, ptr %t6523
  %r6525 = call i64 @rt_err(i64 %r6524)
  store i64 %r6525, ptr %t6526
  store i64 108, ptr %t6527
  %r6528 = load i64, ptr %t6527
  %r6529 = call i64 @rt_err(i64 %r6528)
  store i64 %r6529, ptr %t6530
  store i64 105, ptr %t6531
  %r6532 = load i64, ptr %t6531
  %r6533 = call i64 @rt_err(i64 %r6532)
  store i64 %r6533, ptr %t6534
  store i64 100, ptr %t6535
  %r6536 = load i64, ptr %t6535
  %r6537 = call i64 @rt_err(i64 %r6536)
  store i64 %r6537, ptr %t6538
  store i64 32, ptr %t6539
  %r6540 = load i64, ptr %t6539
  %r6541 = call i64 @rt_err(i64 %r6540)
  store i64 %r6541, ptr %t6542
  store i64 116, ptr %t6543
  %r6544 = load i64, ptr %t6543
  %r6545 = call i64 @rt_err(i64 %r6544)
  store i64 %r6545, ptr %t6546
  store i64 97, ptr %t6547
  %r6548 = load i64, ptr %t6547
  %r6549 = call i64 @rt_err(i64 %r6548)
  store i64 %r6549, ptr %t6550
  store i64 115, ptr %t6551
  %r6552 = load i64, ptr %t6551
  %r6553 = call i64 @rt_err(i64 %r6552)
  store i64 %r6553, ptr %t6554
  store i64 107, ptr %t6555
  %r6556 = load i64, ptr %t6555
  %r6557 = call i64 @rt_err(i64 %r6556)
  store i64 %r6557, ptr %t6558
  store i64 32, ptr %t6559
  %r6560 = load i64, ptr %t6559
  %r6561 = call i64 @rt_err(i64 %r6560)
  store i64 %r6561, ptr %t6562
  store i64 97, ptr %t6563
  %r6564 = load i64, ptr %t6563
  %r6565 = call i64 @rt_err(i64 %r6564)
  store i64 %r6565, ptr %t6566
  store i64 114, ptr %t6567
  %r6568 = load i64, ptr %t6567
  %r6569 = call i64 @rt_err(i64 %r6568)
  store i64 %r6569, ptr %t6570
  store i64 103, ptr %t6571
  %r6572 = load i64, ptr %t6571
  %r6573 = call i64 @rt_err(i64 %r6572)
  store i64 %r6573, ptr %t6574
  store i64 117, ptr %t6575
  %r6576 = load i64, ptr %t6575
  %r6577 = call i64 @rt_err(i64 %r6576)
  store i64 %r6577, ptr %t6578
  store i64 109, ptr %t6579
  %r6580 = load i64, ptr %t6579
  %r6581 = call i64 @rt_err(i64 %r6580)
  store i64 %r6581, ptr %t6582
  store i64 101, ptr %t6583
  %r6584 = load i64, ptr %t6583
  %r6585 = call i64 @rt_err(i64 %r6584)
  store i64 %r6585, ptr %t6586
  store i64 110, ptr %t6587
  %r6588 = load i64, ptr %t6587
  %r6589 = call i64 @rt_err(i64 %r6588)
  store i64 %r6589, ptr %t6590
  store i64 116, ptr %t6591
  %r6592 = load i64, ptr %t6591
  %r6593 = call i64 @rt_err(i64 %r6592)
  store i64 %r6593, ptr %t6594
  store i64 32, ptr %t6595
  %r6596 = load i64, ptr %t6595
  %r6597 = call i64 @rt_err(i64 %r6596)
  store i64 %r6597, ptr %t6598
  store i64 97, ptr %t6599
  %r6600 = load i64, ptr %t6599
  %r6601 = call i64 @rt_err(i64 %r6600)
  store i64 %r6601, ptr %t6602
  store i64 114, ptr %t6603
  %r6604 = load i64, ptr %t6603
  %r6605 = call i64 @rt_err(i64 %r6604)
  store i64 %r6605, ptr %t6606
  store i64 114, ptr %t6607
  %r6608 = load i64, ptr %t6607
  %r6609 = call i64 @rt_err(i64 %r6608)
  store i64 %r6609, ptr %t6610
  store i64 97, ptr %t6611
  %r6612 = load i64, ptr %t6611
  %r6613 = call i64 @rt_err(i64 %r6612)
  store i64 %r6613, ptr %t6614
  store i64 121, ptr %t6615
  %r6616 = load i64, ptr %t6615
  %r6617 = call i64 @rt_err(i64 %r6616)
  store i64 %r6617, ptr %t6618
  ret i64 0
}
define i64 @rt_m_task_alloc() {
entry:
  %t6619 = alloca i64
  %t6622 = alloca i64
  %t6623 = alloca i64
  %t6626 = alloca i64
  %t6627 = alloca i64
  %t6630 = alloca i64
  %t6631 = alloca i64
  %t6634 = alloca i64
  %t6635 = alloca i64
  %t6638 = alloca i64
  %t6639 = alloca i64
  %t6642 = alloca i64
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
  store i64 116, ptr %t6619
  %r6620 = load i64, ptr %t6619
  %r6621 = call i64 @rt_err(i64 %r6620)
  store i64 %r6621, ptr %t6622
  store i64 97, ptr %t6623
  %r6624 = load i64, ptr %t6623
  %r6625 = call i64 @rt_err(i64 %r6624)
  store i64 %r6625, ptr %t6626
  store i64 115, ptr %t6627
  %r6628 = load i64, ptr %t6627
  %r6629 = call i64 @rt_err(i64 %r6628)
  store i64 %r6629, ptr %t6630
  store i64 107, ptr %t6631
  %r6632 = load i64, ptr %t6631
  %r6633 = call i64 @rt_err(i64 %r6632)
  store i64 %r6633, ptr %t6634
  store i64 32, ptr %t6635
  %r6636 = load i64, ptr %t6635
  %r6637 = call i64 @rt_err(i64 %r6636)
  store i64 %r6637, ptr %t6638
  store i64 97, ptr %t6639
  %r6640 = load i64, ptr %t6639
  %r6641 = call i64 @rt_err(i64 %r6640)
  store i64 %r6641, ptr %t6642
  store i64 108, ptr %t6643
  %r6644 = load i64, ptr %t6643
  %r6645 = call i64 @rt_err(i64 %r6644)
  store i64 %r6645, ptr %t6646
  store i64 108, ptr %t6647
  %r6648 = load i64, ptr %t6647
  %r6649 = call i64 @rt_err(i64 %r6648)
  store i64 %r6649, ptr %t6650
  store i64 111, ptr %t6651
  %r6652 = load i64, ptr %t6651
  %r6653 = call i64 @rt_err(i64 %r6652)
  store i64 %r6653, ptr %t6654
  store i64 99, ptr %t6655
  %r6656 = load i64, ptr %t6655
  %r6657 = call i64 @rt_err(i64 %r6656)
  store i64 %r6657, ptr %t6658
  store i64 97, ptr %t6659
  %r6660 = load i64, ptr %t6659
  %r6661 = call i64 @rt_err(i64 %r6660)
  store i64 %r6661, ptr %t6662
  store i64 116, ptr %t6663
  %r6664 = load i64, ptr %t6663
  %r6665 = call i64 @rt_err(i64 %r6664)
  store i64 %r6665, ptr %t6666
  store i64 105, ptr %t6667
  %r6668 = load i64, ptr %t6667
  %r6669 = call i64 @rt_err(i64 %r6668)
  store i64 %r6669, ptr %t6670
  store i64 111, ptr %t6671
  %r6672 = load i64, ptr %t6671
  %r6673 = call i64 @rt_err(i64 %r6672)
  store i64 %r6673, ptr %t6674
  store i64 110, ptr %t6675
  %r6676 = load i64, ptr %t6675
  %r6677 = call i64 @rt_err(i64 %r6676)
  store i64 %r6677, ptr %t6678
  store i64 32, ptr %t6679
  %r6680 = load i64, ptr %t6679
  %r6681 = call i64 @rt_err(i64 %r6680)
  store i64 %r6681, ptr %t6682
  store i64 102, ptr %t6683
  %r6684 = load i64, ptr %t6683
  %r6685 = call i64 @rt_err(i64 %r6684)
  store i64 %r6685, ptr %t6686
  store i64 97, ptr %t6687
  %r6688 = load i64, ptr %t6687
  %r6689 = call i64 @rt_err(i64 %r6688)
  store i64 %r6689, ptr %t6690
  store i64 105, ptr %t6691
  %r6692 = load i64, ptr %t6691
  %r6693 = call i64 @rt_err(i64 %r6692)
  store i64 %r6693, ptr %t6694
  store i64 108, ptr %t6695
  %r6696 = load i64, ptr %t6695
  %r6697 = call i64 @rt_err(i64 %r6696)
  store i64 %r6697, ptr %t6698
  store i64 101, ptr %t6699
  %r6700 = load i64, ptr %t6699
  %r6701 = call i64 @rt_err(i64 %r6700)
  store i64 %r6701, ptr %t6702
  store i64 100, ptr %t6703
  %r6704 = load i64, ptr %t6703
  %r6705 = call i64 @rt_err(i64 %r6704)
  store i64 %r6705, ptr %t6706
  ret i64 0
}
define i64 @rt_m_task_input() {
entry:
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
  store i64 116, ptr %t6707
  %r6708 = load i64, ptr %t6707
  %r6709 = call i64 @rt_err(i64 %r6708)
  store i64 %r6709, ptr %t6710
  store i64 97, ptr %t6711
  %r6712 = load i64, ptr %t6711
  %r6713 = call i64 @rt_err(i64 %r6712)
  store i64 %r6713, ptr %t6714
  store i64 115, ptr %t6715
  %r6716 = load i64, ptr %t6715
  %r6717 = call i64 @rt_err(i64 %r6716)
  store i64 %r6717, ptr %t6718
  store i64 107, ptr %t6719
  %r6720 = load i64, ptr %t6719
  %r6721 = call i64 @rt_err(i64 %r6720)
  store i64 %r6721, ptr %t6722
  store i64 32, ptr %t6723
  %r6724 = load i64, ptr %t6723
  %r6725 = call i64 @rt_err(i64 %r6724)
  store i64 %r6725, ptr %t6726
  store i64 97, ptr %t6727
  %r6728 = load i64, ptr %t6727
  %r6729 = call i64 @rt_err(i64 %r6728)
  store i64 %r6729, ptr %t6730
  store i64 114, ptr %t6731
  %r6732 = load i64, ptr %t6731
  %r6733 = call i64 @rt_err(i64 %r6732)
  store i64 %r6733, ptr %t6734
  store i64 103, ptr %t6735
  %r6736 = load i64, ptr %t6735
  %r6737 = call i64 @rt_err(i64 %r6736)
  store i64 %r6737, ptr %t6738
  store i64 117, ptr %t6739
  %r6740 = load i64, ptr %t6739
  %r6741 = call i64 @rt_err(i64 %r6740)
  store i64 %r6741, ptr %t6742
  store i64 109, ptr %t6743
  %r6744 = load i64, ptr %t6743
  %r6745 = call i64 @rt_err(i64 %r6744)
  store i64 %r6745, ptr %t6746
  store i64 101, ptr %t6747
  %r6748 = load i64, ptr %t6747
  %r6749 = call i64 @rt_err(i64 %r6748)
  store i64 %r6749, ptr %t6750
  store i64 110, ptr %t6751
  %r6752 = load i64, ptr %t6751
  %r6753 = call i64 @rt_err(i64 %r6752)
  store i64 %r6753, ptr %t6754
  store i64 116, ptr %t6755
  %r6756 = load i64, ptr %t6755
  %r6757 = call i64 @rt_err(i64 %r6756)
  store i64 %r6757, ptr %t6758
  store i64 32, ptr %t6759
  %r6760 = load i64, ptr %t6759
  %r6761 = call i64 @rt_err(i64 %r6760)
  store i64 %r6761, ptr %t6762
  store i64 97, ptr %t6763
  %r6764 = load i64, ptr %t6763
  %r6765 = call i64 @rt_err(i64 %r6764)
  store i64 %r6765, ptr %t6766
  store i64 108, ptr %t6767
  %r6768 = load i64, ptr %t6767
  %r6769 = call i64 @rt_err(i64 %r6768)
  store i64 %r6769, ptr %t6770
  store i64 108, ptr %t6771
  %r6772 = load i64, ptr %t6771
  %r6773 = call i64 @rt_err(i64 %r6772)
  store i64 %r6773, ptr %t6774
  store i64 111, ptr %t6775
  %r6776 = load i64, ptr %t6775
  %r6777 = call i64 @rt_err(i64 %r6776)
  store i64 %r6777, ptr %t6778
  store i64 99, ptr %t6779
  %r6780 = load i64, ptr %t6779
  %r6781 = call i64 @rt_err(i64 %r6780)
  store i64 %r6781, ptr %t6782
  store i64 97, ptr %t6783
  %r6784 = load i64, ptr %t6783
  %r6785 = call i64 @rt_err(i64 %r6784)
  store i64 %r6785, ptr %t6786
  store i64 116, ptr %t6787
  %r6788 = load i64, ptr %t6787
  %r6789 = call i64 @rt_err(i64 %r6788)
  store i64 %r6789, ptr %t6790
  store i64 105, ptr %t6791
  %r6792 = load i64, ptr %t6791
  %r6793 = call i64 @rt_err(i64 %r6792)
  store i64 %r6793, ptr %t6794
  store i64 111, ptr %t6795
  %r6796 = load i64, ptr %t6795
  %r6797 = call i64 @rt_err(i64 %r6796)
  store i64 %r6797, ptr %t6798
  store i64 110, ptr %t6799
  %r6800 = load i64, ptr %t6799
  %r6801 = call i64 @rt_err(i64 %r6800)
  store i64 %r6801, ptr %t6802
  store i64 32, ptr %t6803
  %r6804 = load i64, ptr %t6803
  %r6805 = call i64 @rt_err(i64 %r6804)
  store i64 %r6805, ptr %t6806
  store i64 102, ptr %t6807
  %r6808 = load i64, ptr %t6807
  %r6809 = call i64 @rt_err(i64 %r6808)
  store i64 %r6809, ptr %t6810
  store i64 97, ptr %t6811
  %r6812 = load i64, ptr %t6811
  %r6813 = call i64 @rt_err(i64 %r6812)
  store i64 %r6813, ptr %t6814
  store i64 105, ptr %t6815
  %r6816 = load i64, ptr %t6815
  %r6817 = call i64 @rt_err(i64 %r6816)
  store i64 %r6817, ptr %t6818
  store i64 108, ptr %t6819
  %r6820 = load i64, ptr %t6819
  %r6821 = call i64 @rt_err(i64 %r6820)
  store i64 %r6821, ptr %t6822
  store i64 101, ptr %t6823
  %r6824 = load i64, ptr %t6823
  %r6825 = call i64 @rt_err(i64 %r6824)
  store i64 %r6825, ptr %t6826
  store i64 100, ptr %t6827
  %r6828 = load i64, ptr %t6827
  %r6829 = call i64 @rt_err(i64 %r6828)
  store i64 %r6829, ptr %t6830
  ret i64 0
}
define i64 @rt_m_task_start() {
entry:
  %t6831 = alloca i64
  %t6834 = alloca i64
  %t6835 = alloca i64
  %t6838 = alloca i64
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
  store i64 119, ptr %t6831
  %r6832 = load i64, ptr %t6831
  %r6833 = call i64 @rt_err(i64 %r6832)
  store i64 %r6833, ptr %t6834
  store i64 111, ptr %t6835
  %r6836 = load i64, ptr %t6835
  %r6837 = call i64 @rt_err(i64 %r6836)
  store i64 %r6837, ptr %t6838
  store i64 114, ptr %t6839
  %r6840 = load i64, ptr %t6839
  %r6841 = call i64 @rt_err(i64 %r6840)
  store i64 %r6841, ptr %t6842
  store i64 107, ptr %t6843
  %r6844 = load i64, ptr %t6843
  %r6845 = call i64 @rt_err(i64 %r6844)
  store i64 %r6845, ptr %t6846
  store i64 101, ptr %t6847
  %r6848 = load i64, ptr %t6847
  %r6849 = call i64 @rt_err(i64 %r6848)
  store i64 %r6849, ptr %t6850
  store i64 114, ptr %t6851
  %r6852 = load i64, ptr %t6851
  %r6853 = call i64 @rt_err(i64 %r6852)
  store i64 %r6853, ptr %t6854
  store i64 32, ptr %t6855
  %r6856 = load i64, ptr %t6855
  %r6857 = call i64 @rt_err(i64 %r6856)
  store i64 %r6857, ptr %t6858
  store i64 99, ptr %t6859
  %r6860 = load i64, ptr %t6859
  %r6861 = call i64 @rt_err(i64 %r6860)
  store i64 %r6861, ptr %t6862
  store i64 114, ptr %t6863
  %r6864 = load i64, ptr %t6863
  %r6865 = call i64 @rt_err(i64 %r6864)
  store i64 %r6865, ptr %t6866
  store i64 101, ptr %t6867
  %r6868 = load i64, ptr %t6867
  %r6869 = call i64 @rt_err(i64 %r6868)
  store i64 %r6869, ptr %t6870
  store i64 97, ptr %t6871
  %r6872 = load i64, ptr %t6871
  %r6873 = call i64 @rt_err(i64 %r6872)
  store i64 %r6873, ptr %t6874
  store i64 116, ptr %t6875
  %r6876 = load i64, ptr %t6875
  %r6877 = call i64 @rt_err(i64 %r6876)
  store i64 %r6877, ptr %t6878
  store i64 105, ptr %t6879
  %r6880 = load i64, ptr %t6879
  %r6881 = call i64 @rt_err(i64 %r6880)
  store i64 %r6881, ptr %t6882
  store i64 111, ptr %t6883
  %r6884 = load i64, ptr %t6883
  %r6885 = call i64 @rt_err(i64 %r6884)
  store i64 %r6885, ptr %t6886
  store i64 110, ptr %t6887
  %r6888 = load i64, ptr %t6887
  %r6889 = call i64 @rt_err(i64 %r6888)
  store i64 %r6889, ptr %t6890
  store i64 32, ptr %t6891
  %r6892 = load i64, ptr %t6891
  %r6893 = call i64 @rt_err(i64 %r6892)
  store i64 %r6893, ptr %t6894
  store i64 102, ptr %t6895
  %r6896 = load i64, ptr %t6895
  %r6897 = call i64 @rt_err(i64 %r6896)
  store i64 %r6897, ptr %t6898
  store i64 97, ptr %t6899
  %r6900 = load i64, ptr %t6899
  %r6901 = call i64 @rt_err(i64 %r6900)
  store i64 %r6901, ptr %t6902
  store i64 105, ptr %t6903
  %r6904 = load i64, ptr %t6903
  %r6905 = call i64 @rt_err(i64 %r6904)
  store i64 %r6905, ptr %t6906
  store i64 108, ptr %t6907
  %r6908 = load i64, ptr %t6907
  %r6909 = call i64 @rt_err(i64 %r6908)
  store i64 %r6909, ptr %t6910
  store i64 101, ptr %t6911
  %r6912 = load i64, ptr %t6911
  %r6913 = call i64 @rt_err(i64 %r6912)
  store i64 %r6913, ptr %t6914
  store i64 100, ptr %t6915
  %r6916 = load i64, ptr %t6915
  %r6917 = call i64 @rt_err(i64 %r6916)
  store i64 %r6917, ptr %t6918
  ret i64 0
}
define i64 @rt_m_task_join() {
entry:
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
  store i64 106, ptr %t6919
  %r6920 = load i64, ptr %t6919
  %r6921 = call i64 @rt_err(i64 %r6920)
  store i64 %r6921, ptr %t6922
  store i64 111, ptr %t6923
  %r6924 = load i64, ptr %t6923
  %r6925 = call i64 @rt_err(i64 %r6924)
  store i64 %r6925, ptr %t6926
  store i64 105, ptr %t6927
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
define i64 @rt_m_sig_alloc() {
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
  %t7051 = alloca i64
  %t7054 = alloca i64
  %t7055 = alloca i64
  %t7058 = alloca i64
  store i64 115, ptr %t6963
  %r6964 = load i64, ptr %t6963
  %r6965 = call i64 @rt_err(i64 %r6964)
  store i64 %r6965, ptr %t6966
  store i64 105, ptr %t6967
  %r6968 = load i64, ptr %t6967
  %r6969 = call i64 @rt_err(i64 %r6968)
  store i64 %r6969, ptr %t6970
  store i64 103, ptr %t6971
  %r6972 = load i64, ptr %t6971
  %r6973 = call i64 @rt_err(i64 %r6972)
  store i64 %r6973, ptr %t6974
  store i64 110, ptr %t6975
  %r6976 = load i64, ptr %t6975
  %r6977 = call i64 @rt_err(i64 %r6976)
  store i64 %r6977, ptr %t6978
  store i64 97, ptr %t6979
  %r6980 = load i64, ptr %t6979
  %r6981 = call i64 @rt_err(i64 %r6980)
  store i64 %r6981, ptr %t6982
  store i64 108, ptr %t6983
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
  store i64 108, ptr %t6995
  %r6996 = load i64, ptr %t6995
  %r6997 = call i64 @rt_err(i64 %r6996)
  store i64 %r6997, ptr %t6998
  store i64 108, ptr %t6999
  %r7000 = load i64, ptr %t6999
  %r7001 = call i64 @rt_err(i64 %r7000)
  store i64 %r7001, ptr %t7002
  store i64 111, ptr %t7003
  %r7004 = load i64, ptr %t7003
  %r7005 = call i64 @rt_err(i64 %r7004)
  store i64 %r7005, ptr %t7006
  store i64 99, ptr %t7007
  %r7008 = load i64, ptr %t7007
  %r7009 = call i64 @rt_err(i64 %r7008)
  store i64 %r7009, ptr %t7010
  store i64 97, ptr %t7011
  %r7012 = load i64, ptr %t7011
  %r7013 = call i64 @rt_err(i64 %r7012)
  store i64 %r7013, ptr %t7014
  store i64 116, ptr %t7015
  %r7016 = load i64, ptr %t7015
  %r7017 = call i64 @rt_err(i64 %r7016)
  store i64 %r7017, ptr %t7018
  store i64 105, ptr %t7019
  %r7020 = load i64, ptr %t7019
  %r7021 = call i64 @rt_err(i64 %r7020)
  store i64 %r7021, ptr %t7022
  store i64 111, ptr %t7023
  %r7024 = load i64, ptr %t7023
  %r7025 = call i64 @rt_err(i64 %r7024)
  store i64 %r7025, ptr %t7026
  store i64 110, ptr %t7027
  %r7028 = load i64, ptr %t7027
  %r7029 = call i64 @rt_err(i64 %r7028)
  store i64 %r7029, ptr %t7030
  store i64 32, ptr %t7031
  %r7032 = load i64, ptr %t7031
  %r7033 = call i64 @rt_err(i64 %r7032)
  store i64 %r7033, ptr %t7034
  store i64 102, ptr %t7035
  %r7036 = load i64, ptr %t7035
  %r7037 = call i64 @rt_err(i64 %r7036)
  store i64 %r7037, ptr %t7038
  store i64 97, ptr %t7039
  %r7040 = load i64, ptr %t7039
  %r7041 = call i64 @rt_err(i64 %r7040)
  store i64 %r7041, ptr %t7042
  store i64 105, ptr %t7043
  %r7044 = load i64, ptr %t7043
  %r7045 = call i64 @rt_err(i64 %r7044)
  store i64 %r7045, ptr %t7046
  store i64 108, ptr %t7047
  %r7048 = load i64, ptr %t7047
  %r7049 = call i64 @rt_err(i64 %r7048)
  store i64 %r7049, ptr %t7050
  store i64 101, ptr %t7051
  %r7052 = load i64, ptr %t7051
  %r7053 = call i64 @rt_err(i64 %r7052)
  store i64 %r7053, ptr %t7054
  store i64 100, ptr %t7055
  %r7056 = load i64, ptr %t7055
  %r7057 = call i64 @rt_err(i64 %r7056)
  store i64 %r7057, ptr %t7058
  ret i64 0
}
define i64 @rt_m_sig_wait() {
entry:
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
  store i64 115, ptr %t7059
  %r7060 = load i64, ptr %t7059
  %r7061 = call i64 @rt_err(i64 %r7060)
  store i64 %r7061, ptr %t7062
  store i64 105, ptr %t7063
  %r7064 = load i64, ptr %t7063
  %r7065 = call i64 @rt_err(i64 %r7064)
  store i64 %r7065, ptr %t7066
  store i64 103, ptr %t7067
  %r7068 = load i64, ptr %t7067
  %r7069 = call i64 @rt_err(i64 %r7068)
  store i64 %r7069, ptr %t7070
  store i64 110, ptr %t7071
  %r7072 = load i64, ptr %t7071
  %r7073 = call i64 @rt_err(i64 %r7072)
  store i64 %r7073, ptr %t7074
  store i64 97, ptr %t7075
  %r7076 = load i64, ptr %t7075
  %r7077 = call i64 @rt_err(i64 %r7076)
  store i64 %r7077, ptr %t7078
  store i64 108, ptr %t7079
  %r7080 = load i64, ptr %t7079
  %r7081 = call i64 @rt_err(i64 %r7080)
  store i64 %r7081, ptr %t7082
  store i64 32, ptr %t7083
  %r7084 = load i64, ptr %t7083
  %r7085 = call i64 @rt_err(i64 %r7084)
  store i64 %r7085, ptr %t7086
  store i64 119, ptr %t7087
  %r7088 = load i64, ptr %t7087
  %r7089 = call i64 @rt_err(i64 %r7088)
  store i64 %r7089, ptr %t7090
  store i64 97, ptr %t7091
  %r7092 = load i64, ptr %t7091
  %r7093 = call i64 @rt_err(i64 %r7092)
  store i64 %r7093, ptr %t7094
  store i64 105, ptr %t7095
  %r7096 = load i64, ptr %t7095
  %r7097 = call i64 @rt_err(i64 %r7096)
  store i64 %r7097, ptr %t7098
  store i64 116, ptr %t7099
  %r7100 = load i64, ptr %t7099
  %r7101 = call i64 @rt_err(i64 %r7100)
  store i64 %r7101, ptr %t7102
  store i64 32, ptr %t7103
  %r7104 = load i64, ptr %t7103
  %r7105 = call i64 @rt_err(i64 %r7104)
  store i64 %r7105, ptr %t7106
  store i64 102, ptr %t7107
  %r7108 = load i64, ptr %t7107
  %r7109 = call i64 @rt_err(i64 %r7108)
  store i64 %r7109, ptr %t7110
  store i64 97, ptr %t7111
  %r7112 = load i64, ptr %t7111
  %r7113 = call i64 @rt_err(i64 %r7112)
  store i64 %r7113, ptr %t7114
  store i64 105, ptr %t7115
  %r7116 = load i64, ptr %t7115
  %r7117 = call i64 @rt_err(i64 %r7116)
  store i64 %r7117, ptr %t7118
  store i64 108, ptr %t7119
  %r7120 = load i64, ptr %t7119
  %r7121 = call i64 @rt_err(i64 %r7120)
  store i64 %r7121, ptr %t7122
  store i64 101, ptr %t7123
  %r7124 = load i64, ptr %t7123
  %r7125 = call i64 @rt_err(i64 %r7124)
  store i64 %r7125, ptr %t7126
  store i64 100, ptr %t7127
  %r7128 = load i64, ptr %t7127
  %r7129 = call i64 @rt_err(i64 %r7128)
  store i64 %r7129, ptr %t7130
  ret i64 0
}
define i64 @rt_m_task_leak() {
entry:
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
  store i64 116, ptr %t7131
  %r7132 = load i64, ptr %t7131
  %r7133 = call i64 @rt_err(i64 %r7132)
  store i64 %r7133, ptr %t7134
  store i64 114, ptr %t7135
  %r7136 = load i64, ptr %t7135
  %r7137 = call i64 @rt_err(i64 %r7136)
  store i64 %r7137, ptr %t7138
  store i64 97, ptr %t7139
  %r7140 = load i64, ptr %t7139
  %r7141 = call i64 @rt_err(i64 %r7140)
  store i64 %r7141, ptr %t7142
  store i64 105, ptr %t7143
  %r7144 = load i64, ptr %t7143
  %r7145 = call i64 @rt_err(i64 %r7144)
  store i64 %r7145, ptr %t7146
  store i64 110, ptr %t7147
  %r7148 = load i64, ptr %t7147
  %r7149 = call i64 @rt_err(i64 %r7148)
  store i64 %r7149, ptr %t7150
  store i64 45, ptr %t7151
  %r7152 = load i64, ptr %t7151
  %r7153 = call i64 @rt_err(i64 %r7152)
  store i64 %r7153, ptr %t7154
  store i64 115, ptr %t7155
  %r7156 = load i64, ptr %t7155
  %r7157 = call i64 @rt_err(i64 %r7156)
  store i64 %r7157, ptr %t7158
  store i64 116, ptr %t7159
  %r7160 = load i64, ptr %t7159
  %r7161 = call i64 @rt_err(i64 %r7160)
  store i64 %r7161, ptr %t7162
  store i64 97, ptr %t7163
  %r7164 = load i64, ptr %t7163
  %r7165 = call i64 @rt_err(i64 %r7164)
  store i64 %r7165, ptr %t7166
  store i64 116, ptr %t7167
  %r7168 = load i64, ptr %t7167
  %r7169 = call i64 @rt_err(i64 %r7168)
  store i64 %r7169, ptr %t7170
  store i64 115, ptr %t7171
  %r7172 = load i64, ptr %t7171
  %r7173 = call i64 @rt_err(i64 %r7172)
  store i64 %r7173, ptr %t7174
  store i64 58, ptr %t7175
  %r7176 = load i64, ptr %t7175
  %r7177 = call i64 @rt_err(i64 %r7176)
  store i64 %r7177, ptr %t7178
  store i64 32, ptr %t7179
  %r7180 = load i64, ptr %t7179
  %r7181 = call i64 @rt_err(i64 %r7180)
  store i64 %r7181, ptr %t7182
  store i64 116, ptr %t7183
  %r7184 = load i64, ptr %t7183
  %r7185 = call i64 @rt_err(i64 %r7184)
  store i64 %r7185, ptr %t7186
  store i64 97, ptr %t7187
  %r7188 = load i64, ptr %t7187
  %r7189 = call i64 @rt_err(i64 %r7188)
  store i64 %r7189, ptr %t7190
  store i64 115, ptr %t7191
  %r7192 = load i64, ptr %t7191
  %r7193 = call i64 @rt_err(i64 %r7192)
  store i64 %r7193, ptr %t7194
  store i64 107, ptr %t7195
  %r7196 = load i64, ptr %t7195
  %r7197 = call i64 @rt_err(i64 %r7196)
  store i64 %r7197, ptr %t7198
  store i64 32, ptr %t7199
  %r7200 = load i64, ptr %t7199
  %r7201 = call i64 @rt_err(i64 %r7200)
  store i64 %r7201, ptr %t7202
  store i64 108, ptr %t7203
  %r7204 = load i64, ptr %t7203
  %r7205 = call i64 @rt_err(i64 %r7204)
  store i64 %r7205, ptr %t7206
  store i64 101, ptr %t7207
  %r7208 = load i64, ptr %t7207
  %r7209 = call i64 @rt_err(i64 %r7208)
  store i64 %r7209, ptr %t7210
  store i64 97, ptr %t7211
  %r7212 = load i64, ptr %t7211
  %r7213 = call i64 @rt_err(i64 %r7212)
  store i64 %r7213, ptr %t7214
  store i64 107, ptr %t7215
  %r7216 = load i64, ptr %t7215
  %r7217 = call i64 @rt_err(i64 %r7216)
  store i64 %r7217, ptr %t7218
  store i64 32, ptr %t7219
  %r7220 = load i64, ptr %t7219
  %r7221 = call i64 @rt_err(i64 %r7220)
  store i64 %r7221, ptr %t7222
  store i64 115, ptr %t7223
  %r7224 = load i64, ptr %t7223
  %r7225 = call i64 @rt_err(i64 %r7224)
  store i64 %r7225, ptr %t7226
  store i64 116, ptr %t7227
  %r7228 = load i64, ptr %t7227
  %r7229 = call i64 @rt_err(i64 %r7228)
  store i64 %r7229, ptr %t7230
  store i64 114, ptr %t7231
  %r7232 = load i64, ptr %t7231
  %r7233 = call i64 @rt_err(i64 %r7232)
  store i64 %r7233, ptr %t7234
  store i64 105, ptr %t7235
  %r7236 = load i64, ptr %t7235
  %r7237 = call i64 @rt_err(i64 %r7236)
  store i64 %r7237, ptr %t7238
  store i64 110, ptr %t7239
  %r7240 = load i64, ptr %t7239
  %r7241 = call i64 @rt_err(i64 %r7240)
  store i64 %r7241, ptr %t7242
  store i64 103, ptr %t7243
  %r7244 = load i64, ptr %t7243
  %r7245 = call i64 @rt_err(i64 %r7244)
  store i64 %r7245, ptr %t7246
  store i64 115, ptr %t7247
  %r7248 = load i64, ptr %t7247
  %r7249 = call i64 @rt_err(i64 %r7248)
  store i64 %r7249, ptr %t7250
  store i64 61, ptr %t7251
  %r7252 = load i64, ptr %t7251
  %r7253 = call i64 @rt_err(i64 %r7252)
  store i64 %r7253, ptr %t7254
  ret i64 0
}
define i64 @rt_task_fail() {
entry:
  %t7256 = alloca i64
  %r7255 = call i64 @rt_die()
  store i64 %r7255, ptr %t7256
  %r7257 = load i64, ptr %t7256
  ret i64 %r7257
}
define i64 @rt_shared(i64 %a160) {
entry:
  %t7258 = alloca i64
  %t7260 = alloca i64
  %t7262 = alloca i64
  %t7264 = alloca i64
  %t7266 = alloca i64
  %t7267 = alloca i64
  %t7271 = alloca i64
  %t7275 = alloca i64
  %t7278 = alloca i64
  store i64 %a160, ptr %t7258
  %r7259 = call i64 @tr_shared()
  store i64 %r7259, ptr %t7260
  %r7261 = load i64, ptr %t7260
  store i64 %r7261, ptr %t7262
  %r7263 = load i64, ptr %t7262
  store i64 %r7263, ptr %t7264
  %r7265 = load i64, ptr %t7258
  store i64 %r7265, ptr %t7266
  store i64 8, ptr %t7267
  %r7268 = load i64, ptr %t7266
  %r7269 = load i64, ptr %t7267
  %r7270 = call i64 @rt_wmul(i64 %r7268, i64 %r7269, i64 7)
  store i64 %r7270, ptr %t7271
  %r7272 = load i64, ptr %t7264
  %r7273 = load i64, ptr %t7271
  %r7274 = call i64 @rt_wadd(i64 %r7272, i64 %r7273, i64 7)
  store i64 %r7274, ptr %t7275
  %r7276 = load i64, ptr %t7275
  %r7277 = call i64 @rt_peek(i64 %r7276)
  store i64 %r7277, ptr %t7278
  %r7279 = load i64, ptr %t7278
  ret i64 %r7279
}
define i64 @rt_set_shared(i64 %a161,i64 %a162) {
entry:
  %t7280 = alloca i64
  %t7281 = alloca i64
  %t7283 = alloca i64
  %t7285 = alloca i64
  %t7287 = alloca i64
  %t7289 = alloca i64
  %t7290 = alloca i64
  %t7294 = alloca i64
  %t7298 = alloca i64
  %t7301 = alloca i64
  %t7304 = alloca i64
  store i64 %a161, ptr %t7280
  store i64 %a162, ptr %t7281
  %r7282 = call i64 @tr_shared()
  store i64 %r7282, ptr %t7283
  %r7284 = load i64, ptr %t7283
  store i64 %r7284, ptr %t7285
  %r7286 = load i64, ptr %t7285
  store i64 %r7286, ptr %t7287
  %r7288 = load i64, ptr %t7280
  store i64 %r7288, ptr %t7289
  store i64 8, ptr %t7290
  %r7291 = load i64, ptr %t7289
  %r7292 = load i64, ptr %t7290
  %r7293 = call i64 @rt_wmul(i64 %r7291, i64 %r7292, i64 7)
  store i64 %r7293, ptr %t7294
  %r7295 = load i64, ptr %t7287
  %r7296 = load i64, ptr %t7294
  %r7297 = call i64 @rt_wadd(i64 %r7295, i64 %r7296, i64 7)
  store i64 %r7297, ptr %t7298
  %r7299 = load i64, ptr %t7298
  %r7300 = load i64, ptr %t7281
  store i64 %r7300, ptr %t7301
  %r7302 = load i64, ptr %t7301
  %r7303 = call i64 @rt_poke(i64 %r7299,i64 %r7302)
  store i64 %r7303, ptr %t7304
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
  %t7305 = alloca i64
  %t7308 = alloca i64
  %t7309 = alloca i64
  %t7314 = alloca i64
  %t7321 = alloca i64
  %t7323 = alloca i64
  %t7326 = alloca i64
  %t7317 = alloca i64
  store i64 2, ptr %t7305
  %r7306 = load i64, ptr %t7305
  %r7307 = call i64 @rt_shared(i64 %r7306)
  store i64 %r7307, ptr %t7308
  store i64 0, ptr %t7309
  %r7310 = load i64, ptr %t7308
  %r7311 = load i64, ptr %t7309
  %r7312 = icmp eq i64 %r7310, %r7311
  %r7313 = zext i1 %r7312 to i64
  store i64 %r7313, ptr %t7314
  %r7315 = load i64, ptr %t7314
  %r7316 = icmp ne i64 %r7315, 0
  store i64 zeroinitializer, ptr %t7317
  br i1 %r7316, label %L7318, label %L7320
L7318:
  call void @tr_sync_init()
  store i64 2, ptr %t7321
  %r7322 = load i64, ptr %t7321
  store i64 1, ptr %t7323
  %r7324 = load i64, ptr %t7323
  %r7325 = call i64 @rt_set_shared(i64 %r7322,i64 %r7324)
  store i64 %r7325, ptr %t7326
  store i64 0, ptr %t7317
  br label %L7320
L7320:
  %r7327 = load i64, ptr %t7317
  ret i64 %r7327
}
define i64 @rt_task_spawn(i64 %a163,i64 %a164,i64 %a165) {
entry:
  %t7328 = alloca i64
  %t7329 = alloca i64
  %t7330 = alloca i64
  %t7332 = alloca i64
  %t7333 = alloca i64
  %t7338 = alloca i64
  %t7340 = alloca i64
  %t7346 = alloca i64
  %t7347 = alloca i64
  %t7352 = alloca i64
  %t7355 = alloca i64
  %t7361 = alloca i64
  %t7362 = alloca i64
  %t7367 = alloca i64
  %t7369 = alloca i64
  %t7375 = alloca i64
  %t7376 = alloca i64
  %t7381 = alloca i64
  %t7391 = alloca i64
  %t7393 = alloca i64
  %t7395 = alloca i64
  %t7386 = alloca i64
  %t7399 = alloca i64
  %t7400 = alloca i64
  %t7404 = alloca i64
  %t7406 = alloca i64
  %t7408 = alloca i64
  %t7409 = alloca i64
  %t7414 = alloca i64
  %t7422 = alloca i64
  %t7424 = alloca i64
  %t7426 = alloca i64
  %t7417 = alloca i64
  %t7430 = alloca i64
  %t7432 = alloca i64
  %t7435 = alloca i64
  %t7437 = alloca i64
  %t7438 = alloca i64
  %t7442 = alloca i64
  %t7444 = alloca i64
  %t7447 = alloca i64
  %t7449 = alloca i64
  %t7450 = alloca i64
  %t7454 = alloca i64
  %t7456 = alloca i64
  %t7459 = alloca i64
  %t7461 = alloca i64
  %t7462 = alloca i64
  %t7466 = alloca i64
  %t7468 = alloca i64
  %t7471 = alloca i64
  %t7473 = alloca i64
  %t7474 = alloca i64
  %t7478 = alloca i64
  %t7481 = alloca i64
  %t7484 = alloca i64
  %t7486 = alloca i64
  %t7487 = alloca i64
  %t7492 = alloca i64
  %t7500 = alloca i64
  %t7501 = alloca i64
  %t7505 = alloca i64
  %t7509 = alloca i64
  %t7511 = alloca i64
  %t7513 = alloca i64
  %t7514 = alloca i64
  %t7519 = alloca i64
  %t7527 = alloca i64
  %t7529 = alloca i64
  %t7531 = alloca i64
  %t7522 = alloca i64
  %t7535 = alloca i64
  %t7538 = alloca i64
  %t7541 = alloca i64
  %t7542 = alloca i64
  %t7546 = alloca i64
  %t7552 = alloca i64
  %t7554 = alloca i64
  %t7555 = alloca i64
  %t7559 = alloca i64
  %t7562 = alloca i64
  %t7565 = alloca i64
  %t7495 = alloca i64
  %t7567 = alloca i64
  %t7570 = alloca i64
  %t7575 = alloca i64
  %t7577 = alloca i64
  %t7579 = alloca i64
  %t7580 = alloca i64
  %t7585 = alloca i64
  %t7593 = alloca i64
  %t7595 = alloca i64
  %t7597 = alloca i64
  %t7588 = alloca i64
  %t7601 = alloca i64
  %t7604 = alloca i64
  %t7607 = alloca i64
  %t7609 = alloca i64
  store i64 %a163, ptr %t7328
  store i64 %a164, ptr %t7329
  store i64 %a165, ptr %t7330
  %r7331 = load i64, ptr %t7330
  store i64 %r7331, ptr %t7332
  store i64 0, ptr %t7333
  %r7334 = load i64, ptr %t7332
  %r7335 = load i64, ptr %t7333
  %r7336 = icmp slt i64 %r7334, %r7335
  %r7337 = zext i1 %r7336 to i64
  store i64 %r7337, ptr %t7338
  %r7339 = load i64, ptr %t7338
  store i64 %r7339, ptr %t7340
  %r7341 = load i64, ptr %t7340
  %r7342 = icmp ne i64 %r7341, 0
  br i1 %r7342, label %L7344, label %L7343
L7343:
  %r7345 = load i64, ptr %t7330
  store i64 %r7345, ptr %t7346
  store i64 64, ptr %t7347
  %r7348 = load i64, ptr %t7346
  %r7349 = load i64, ptr %t7347
  %r7350 = icmp sgt i64 %r7348, %r7349
  %r7351 = zext i1 %r7350 to i64
  store i64 %r7351, ptr %t7352
  %r7353 = load i64, ptr %t7352
  store i64 %r7353, ptr %t7340
  br label %L7344
L7344:
  %r7354 = load i64, ptr %t7340
  store i64 %r7354, ptr %t7355
  %r7356 = load i64, ptr %t7355
  %r7357 = icmp ne i64 %r7356, 0
  br i1 %r7357, label %L7359, label %L7358
L7358:
  %r7360 = load i64, ptr %t7330
  store i64 %r7360, ptr %t7361
  store i64 0, ptr %t7362
  %r7363 = load i64, ptr %t7361
  %r7364 = load i64, ptr %t7362
  %r7365 = icmp sgt i64 %r7363, %r7364
  %r7366 = zext i1 %r7365 to i64
  store i64 %r7366, ptr %t7367
  %r7368 = load i64, ptr %t7367
  store i64 %r7368, ptr %t7369
  %r7370 = load i64, ptr %t7369
  %r7371 = icmp ne i64 %r7370, 0
  br i1 %r7371, label %L7372, label %L7373
L7372:
  %r7374 = load i64, ptr %t7329
  store i64 %r7374, ptr %t7375
  store i64 0, ptr %t7376
  %r7377 = load i64, ptr %t7375
  %r7378 = load i64, ptr %t7376
  %r7379 = icmp eq i64 %r7377, %r7378
  %r7380 = zext i1 %r7379 to i64
  store i64 %r7380, ptr %t7381
  %r7382 = load i64, ptr %t7381
  store i64 %r7382, ptr %t7369
  br label %L7373
L7373:
  %r7383 = load i64, ptr %t7369
  store i64 %r7383, ptr %t7355
  br label %L7359
L7359:
  %r7384 = load i64, ptr %t7355
  %r7385 = icmp ne i64 %r7384, 0
  store i64 zeroinitializer, ptr %t7386
  br i1 %r7385, label %L7387, label %L7389
L7387:
  %r7390 = call i64 @rt_m_prefix()
  store i64 %r7390, ptr %t7391
  %r7392 = call i64 @rt_m_task_args()
  store i64 %r7392, ptr %t7393
  %r7394 = call i64 @rt_task_fail()
  store i64 %r7394, ptr %t7395
  %r7396 = load i64, ptr %t7395
  ret i64 %r7396
L7397:
  store i64 0, ptr %t7386
  br label %L7389
L7389:
  %r7398 = call i64 @rt_task_ready()
  store i64 %r7398, ptr %t7399
  store i64 40, ptr %t7400
  %r7401 = load i64, ptr %t7400
  %r7402 = load i64, ptr %t7400
  %r7403 = call i64 @malloc(i64 %r7402)
  store i64 %r7403, ptr %t7404
  %r7405 = load i64, ptr %t7404
  store i64 %r7405, ptr %t7406
  %r7407 = load i64, ptr %t7406
  store i64 %r7407, ptr %t7408
  store i64 0, ptr %t7409
  %r7410 = load i64, ptr %t7408
  %r7411 = load i64, ptr %t7409
  %r7412 = icmp eq i64 %r7410, %r7411
  %r7413 = zext i1 %r7412 to i64
  store i64 %r7413, ptr %t7414
  %r7415 = load i64, ptr %t7414
  %r7416 = icmp ne i64 %r7415, 0
  store i64 zeroinitializer, ptr %t7417
  br i1 %r7416, label %L7418, label %L7420
L7418:
  %r7421 = call i64 @rt_m_prefix()
  store i64 %r7421, ptr %t7422
  %r7423 = call i64 @rt_m_task_alloc()
  store i64 %r7423, ptr %t7424
  %r7425 = call i64 @rt_task_fail()
  store i64 %r7425, ptr %t7426
  %r7427 = load i64, ptr %t7426
  ret i64 %r7427
L7428:
  store i64 0, ptr %t7417
  br label %L7420
L7420:
  %r7429 = load i64, ptr %t7406
  store i64 %r7429, ptr %t7430
  %r7431 = load i64, ptr %t7430
  store i64 0, ptr %t7432
  %r7433 = load i64, ptr %t7432
  %r7434 = call i64 @rt_poke(i64 %r7431,i64 %r7433)
  store i64 %r7434, ptr %t7435
  %r7436 = load i64, ptr %t7406
  store i64 %r7436, ptr %t7437
  store i64 8, ptr %t7438
  %r7439 = load i64, ptr %t7437
  %r7440 = load i64, ptr %t7438
  %r7441 = call i64 @rt_wadd(i64 %r7439, i64 %r7440, i64 7)
  store i64 %r7441, ptr %t7442
  %r7443 = load i64, ptr %t7442
  store i64 0, ptr %t7444
  %r7445 = load i64, ptr %t7444
  %r7446 = call i64 @rt_poke(i64 %r7443,i64 %r7445)
  store i64 %r7446, ptr %t7447
  %r7448 = load i64, ptr %t7406
  store i64 %r7448, ptr %t7449
  store i64 16, ptr %t7450
  %r7451 = load i64, ptr %t7449
  %r7452 = load i64, ptr %t7450
  %r7453 = call i64 @rt_wadd(i64 %r7451, i64 %r7452, i64 7)
  store i64 %r7453, ptr %t7454
  %r7455 = load i64, ptr %t7454
  store i64 0, ptr %t7456
  %r7457 = load i64, ptr %t7456
  %r7458 = call i64 @rt_poke(i64 %r7455,i64 %r7457)
  store i64 %r7458, ptr %t7459
  %r7460 = load i64, ptr %t7406
  store i64 %r7460, ptr %t7461
  store i64 24, ptr %t7462
  %r7463 = load i64, ptr %t7461
  %r7464 = load i64, ptr %t7462
  %r7465 = call i64 @rt_wadd(i64 %r7463, i64 %r7464, i64 7)
  store i64 %r7465, ptr %t7466
  %r7467 = load i64, ptr %t7466
  store i64 0, ptr %t7468
  %r7469 = load i64, ptr %t7468
  %r7470 = call i64 @rt_poke(i64 %r7467,i64 %r7469)
  store i64 %r7470, ptr %t7471
  %r7472 = load i64, ptr %t7406
  store i64 %r7472, ptr %t7473
  store i64 32, ptr %t7474
  %r7475 = load i64, ptr %t7473
  %r7476 = load i64, ptr %t7474
  %r7477 = call i64 @rt_wadd(i64 %r7475, i64 %r7476, i64 7)
  store i64 %r7477, ptr %t7478
  %r7479 = load i64, ptr %t7478
  %r7480 = load i64, ptr %t7330
  store i64 %r7480, ptr %t7481
  %r7482 = load i64, ptr %t7481
  %r7483 = call i64 @rt_poke(i64 %r7479,i64 %r7482)
  store i64 %r7483, ptr %t7484
  %r7485 = load i64, ptr %t7330
  store i64 %r7485, ptr %t7486
  store i64 0, ptr %t7487
  %r7488 = load i64, ptr %t7486
  %r7489 = load i64, ptr %t7487
  %r7490 = icmp sgt i64 %r7488, %r7489
  %r7491 = zext i1 %r7490 to i64
  store i64 %r7491, ptr %t7492
  %r7493 = load i64, ptr %t7492
  %r7494 = icmp ne i64 %r7493, 0
  store i64 zeroinitializer, ptr %t7495
  br i1 %r7494, label %L7496, label %L7498
L7496:
  %r7499 = load i64, ptr %t7330
  store i64 %r7499, ptr %t7500
  store i64 8, ptr %t7501
  %r7502 = load i64, ptr %t7500
  %r7503 = load i64, ptr %t7501
  %r7504 = call i64 @rt_wmul(i64 %r7502, i64 %r7503, i64 7)
  store i64 %r7504, ptr %t7505
  %r7506 = load i64, ptr %t7505
  %r7507 = load i64, ptr %t7505
  %r7508 = call i64 @malloc(i64 %r7507)
  store i64 %r7508, ptr %t7509
  %r7510 = load i64, ptr %t7509
  store i64 %r7510, ptr %t7511
  %r7512 = load i64, ptr %t7511
  store i64 %r7512, ptr %t7513
  store i64 0, ptr %t7514
  %r7515 = load i64, ptr %t7513
  %r7516 = load i64, ptr %t7514
  %r7517 = icmp eq i64 %r7515, %r7516
  %r7518 = zext i1 %r7517 to i64
  store i64 %r7518, ptr %t7519
  %r7520 = load i64, ptr %t7519
  %r7521 = icmp ne i64 %r7520, 0
  store i64 zeroinitializer, ptr %t7522
  br i1 %r7521, label %L7523, label %L7525
L7523:
  %r7526 = call i64 @rt_m_prefix()
  store i64 %r7526, ptr %t7527
  %r7528 = call i64 @rt_m_task_input()
  store i64 %r7528, ptr %t7529
  %r7530 = call i64 @rt_task_fail()
  store i64 %r7530, ptr %t7531
  %r7532 = load i64, ptr %t7531
  ret i64 %r7532
L7533:
  store i64 0, ptr %t7522
  br label %L7525
L7525:
  %r7534 = load i64, ptr %t7511
  store i64 %r7534, ptr %t7535
  %r7536 = load i64, ptr %t7535
  %r7537 = load i64, ptr %t7329
  store i64 %r7537, ptr %t7538
  %r7539 = load i64, ptr %t7538
  %r7540 = load i64, ptr %t7330
  store i64 %r7540, ptr %t7541
  store i64 8, ptr %t7542
  %r7543 = load i64, ptr %t7541
  %r7544 = load i64, ptr %t7542
  %r7545 = call i64 @rt_wmul(i64 %r7543, i64 %r7544, i64 7)
  store i64 %r7545, ptr %t7546
  %r7547 = load i64, ptr %t7546
  %r7548 = load i64, ptr %t7535
  %r7549 = load i64, ptr %t7538
  %r7550 = load i64, ptr %t7546
  %r7551 = call i64 @memcpy(i64 %r7548, i64 %r7549, i64 %r7550)
  store i64 %r7551, ptr %t7552
  %r7553 = load i64, ptr %t7406
  store i64 %r7553, ptr %t7554
  store i64 8, ptr %t7555
  %r7556 = load i64, ptr %t7554
  %r7557 = load i64, ptr %t7555
  %r7558 = call i64 @rt_wadd(i64 %r7556, i64 %r7557, i64 7)
  store i64 %r7558, ptr %t7559
  %r7560 = load i64, ptr %t7559
  %r7561 = load i64, ptr %t7511
  store i64 %r7561, ptr %t7562
  %r7563 = load i64, ptr %t7562
  %r7564 = call i64 @rt_poke(i64 %r7560,i64 %r7563)
  store i64 %r7564, ptr %t7565
  store i64 0, ptr %t7495
  br label %L7498
L7498:
  %r7566 = load i64, ptr %t7328
  store i64 %r7566, ptr %t7567
  %r7568 = load i64, ptr %t7567
  %r7569 = load i64, ptr %t7406
  store i64 %r7569, ptr %t7570
  %r7571 = load i64, ptr %t7570
  %r7572 = load i64, ptr %t7567
  %r7573 = load i64, ptr %t7570
  %r7574 = call i64 @tr_thread_start(i64 %r7572, i64 %r7573)
  store i64 %r7574, ptr %t7575
  %r7576 = load i64, ptr %t7575
  store i64 %r7576, ptr %t7577
  %r7578 = load i64, ptr %t7577
  store i64 %r7578, ptr %t7579
  store i64 0, ptr %t7580
  %r7581 = load i64, ptr %t7579
  %r7582 = load i64, ptr %t7580
  %r7583 = icmp eq i64 %r7581, %r7582
  %r7584 = zext i1 %r7583 to i64
  store i64 %r7584, ptr %t7585
  %r7586 = load i64, ptr %t7585
  %r7587 = icmp ne i64 %r7586, 0
  store i64 zeroinitializer, ptr %t7588
  br i1 %r7587, label %L7589, label %L7591
L7589:
  %r7592 = call i64 @rt_m_prefix()
  store i64 %r7592, ptr %t7593
  %r7594 = call i64 @rt_m_task_start()
  store i64 %r7594, ptr %t7595
  %r7596 = call i64 @rt_task_fail()
  store i64 %r7596, ptr %t7597
  %r7598 = load i64, ptr %t7597
  ret i64 %r7598
L7599:
  store i64 0, ptr %t7588
  br label %L7591
L7591:
  %r7600 = load i64, ptr %t7406
  store i64 %r7600, ptr %t7601
  %r7602 = load i64, ptr %t7601
  %r7603 = load i64, ptr %t7577
  store i64 %r7603, ptr %t7604
  %r7605 = load i64, ptr %t7604
  %r7606 = call i64 @rt_poke(i64 %r7602,i64 %r7605)
  store i64 %r7606, ptr %t7607
  %r7608 = load i64, ptr %t7406
  store i64 %r7608, ptr %t7609
  %r7610 = load i64, ptr %t7609
  ret i64 %r7610
}
define i64 @rt_task_join(i64 %a166) {
entry:
  %t7611 = alloca i64
  %t7613 = alloca i64
  %t7616 = alloca i64
  %t7620 = alloca i64
  %t7622 = alloca i64
  %t7624 = alloca i64
  %t7625 = alloca i64
  %t7630 = alloca i64
  %t7638 = alloca i64
  %t7640 = alloca i64
  %t7642 = alloca i64
  %t7633 = alloca i64
  %t7646 = alloca i64
  %t7647 = alloca i64
  %t7651 = alloca i64
  %t7654 = alloca i64
  %t7656 = alloca i64
  %t7658 = alloca i64
  %t7659 = alloca i64
  %t7663 = alloca i64
  %t7666 = alloca i64
  %t7667 = alloca i64
  %t7672 = alloca i64
  %t7680 = alloca i64
  %t7681 = alloca i64
  %t7685 = alloca i64
  %t7688 = alloca i64
  %t7675 = alloca i64
  %t7692 = alloca i64
  %t7696 = alloca i64
  store i64 %a166, ptr %t7611
  %r7612 = load i64, ptr %t7611
  store i64 %r7612, ptr %t7613
  %r7614 = load i64, ptr %t7613
  %r7615 = call i64 @rt_peek(i64 %r7614)
  store i64 %r7615, ptr %t7616
  %r7617 = load i64, ptr %t7616
  %r7618 = load i64, ptr %t7616
  %r7619 = call i64 @tr_thread_join(i64 %r7618)
  store i64 %r7619, ptr %t7620
  %r7621 = load i64, ptr %t7620
  store i64 %r7621, ptr %t7622
  %r7623 = load i64, ptr %t7622
  store i64 %r7623, ptr %t7624
  store i64 0, ptr %t7625
  %r7626 = load i64, ptr %t7624
  %r7627 = load i64, ptr %t7625
  %r7628 = icmp eq i64 %r7626, %r7627
  %r7629 = zext i1 %r7628 to i64
  store i64 %r7629, ptr %t7630
  %r7631 = load i64, ptr %t7630
  %r7632 = icmp ne i64 %r7631, 0
  store i64 zeroinitializer, ptr %t7633
  br i1 %r7632, label %L7634, label %L7636
L7634:
  %r7637 = call i64 @rt_m_prefix()
  store i64 %r7637, ptr %t7638
  %r7639 = call i64 @rt_m_task_join()
  store i64 %r7639, ptr %t7640
  %r7641 = call i64 @rt_task_fail()
  store i64 %r7641, ptr %t7642
  %r7643 = load i64, ptr %t7642
  ret i64 %r7643
L7644:
  store i64 0, ptr %t7633
  br label %L7636
L7636:
  %r7645 = load i64, ptr %t7611
  store i64 %r7645, ptr %t7646
  store i64 16, ptr %t7647
  %r7648 = load i64, ptr %t7646
  %r7649 = load i64, ptr %t7647
  %r7650 = call i64 @rt_wadd(i64 %r7648, i64 %r7649, i64 7)
  store i64 %r7650, ptr %t7651
  %r7652 = load i64, ptr %t7651
  %r7653 = call i64 @rt_peek(i64 %r7652)
  store i64 %r7653, ptr %t7654
  %r7655 = load i64, ptr %t7654
  store i64 %r7655, ptr %t7656
  %r7657 = load i64, ptr %t7611
  store i64 %r7657, ptr %t7658
  store i64 8, ptr %t7659
  %r7660 = load i64, ptr %t7658
  %r7661 = load i64, ptr %t7659
  %r7662 = call i64 @rt_wadd(i64 %r7660, i64 %r7661, i64 7)
  store i64 %r7662, ptr %t7663
  %r7664 = load i64, ptr %t7663
  %r7665 = call i64 @rt_peek(i64 %r7664)
  store i64 %r7665, ptr %t7666
  store i64 0, ptr %t7667
  %r7668 = load i64, ptr %t7666
  %r7669 = load i64, ptr %t7667
  %r7670 = icmp ne i64 %r7668, %r7669
  %r7671 = zext i1 %r7670 to i64
  store i64 %r7671, ptr %t7672
  %r7673 = load i64, ptr %t7672
  %r7674 = icmp ne i64 %r7673, 0
  store i64 zeroinitializer, ptr %t7675
  br i1 %r7674, label %L7676, label %L7678
L7676:
  %r7679 = load i64, ptr %t7611
  store i64 %r7679, ptr %t7680
  store i64 8, ptr %t7681
  %r7682 = load i64, ptr %t7680
  %r7683 = load i64, ptr %t7681
  %r7684 = call i64 @rt_wadd(i64 %r7682, i64 %r7683, i64 7)
  store i64 %r7684, ptr %t7685
  %r7686 = load i64, ptr %t7685
  %r7687 = call i64 @rt_peek(i64 %r7686)
  store i64 %r7687, ptr %t7688
  %r7689 = load i64, ptr %t7688
  %r7690 = load i64, ptr %t7688
  call void @free(i64 %r7690)
  store i64 0, ptr %t7675
  br label %L7678
L7678:
  %r7691 = load i64, ptr %t7611
  store i64 %r7691, ptr %t7692
  %r7693 = load i64, ptr %t7692
  %r7694 = load i64, ptr %t7692
  call void @free(i64 %r7694)
  %r7695 = load i64, ptr %t7656
  store i64 %r7695, ptr %t7696
  %r7697 = load i64, ptr %t7696
  ret i64 %r7697
}
define i64 @rt_task_cancel(i64 %a167) {
entry:
  %t7698 = alloca i64
  %t7700 = alloca i64
  %t7702 = alloca i64
  %t7703 = alloca i64
  %t7707 = alloca i64
  %t7709 = alloca i64
  %t7712 = alloca i64
  %t7714 = alloca i64
  %t7716 = alloca i64
  %t7719 = alloca i64
  %t7720 = alloca i64
  store i64 %a167, ptr %t7698
  %r7699 = call i64 @rt_lock()
  store i64 %r7699, ptr %t7700
  %r7701 = load i64, ptr %t7698
  store i64 %r7701, ptr %t7702
  store i64 24, ptr %t7703
  %r7704 = load i64, ptr %t7702
  %r7705 = load i64, ptr %t7703
  %r7706 = call i64 @rt_wadd(i64 %r7704, i64 %r7705, i64 7)
  store i64 %r7706, ptr %t7707
  %r7708 = load i64, ptr %t7707
  store i64 1, ptr %t7709
  %r7710 = load i64, ptr %t7709
  %r7711 = call i64 @rt_poke(i64 %r7708,i64 %r7710)
  store i64 %r7711, ptr %t7712
  %r7713 = call i64 @rt_unlock()
  store i64 %r7713, ptr %t7714
  %r7715 = load i64, ptr %t7698
  store i64 %r7715, ptr %t7716
  %r7717 = load i64, ptr %t7716
  %r7718 = call i64 @rt_task_join(i64 %r7717)
  store i64 %r7718, ptr %t7719
  store i64 0, ptr %t7720
  %r7721 = load i64, ptr %t7720
  ret i64 %r7721
}
define i64 @rt_task_cancelled() {
entry:
  %t7722 = alloca i64
  %t7725 = alloca i64
  %t7727 = alloca i64
  %t7729 = alloca i64
  %t7730 = alloca i64
  %t7735 = alloca i64
  %t7742 = alloca i64
  %t7738 = alloca i64
  %t7746 = alloca i64
  %t7748 = alloca i64
  %t7749 = alloca i64
  %t7753 = alloca i64
  %t7756 = alloca i64
  %t7758 = alloca i64
  %t7760 = alloca i64
  %t7762 = alloca i64
  %t7763 = alloca i64
  %t7768 = alloca i64
  %t7775 = alloca i64
  %t7771 = alloca i64
  %t7778 = alloca i64
  store i64 14, ptr %t7722
  %r7723 = load i64, ptr %t7722
  %r7724 = call i64 @rt_st(i64 %r7723)
  store i64 %r7724, ptr %t7725
  %r7726 = load i64, ptr %t7725
  store i64 %r7726, ptr %t7727
  %r7728 = load i64, ptr %t7727
  store i64 %r7728, ptr %t7729
  store i64 0, ptr %t7730
  %r7731 = load i64, ptr %t7729
  %r7732 = load i64, ptr %t7730
  %r7733 = icmp eq i64 %r7731, %r7732
  %r7734 = zext i1 %r7733 to i64
  store i64 %r7734, ptr %t7735
  %r7736 = load i64, ptr %t7735
  %r7737 = icmp ne i64 %r7736, 0
  store i64 zeroinitializer, ptr %t7738
  br i1 %r7737, label %L7739, label %L7741
L7739:
  store i64 0, ptr %t7742
  %r7743 = load i64, ptr %t7742
  ret i64 %r7743
L7744:
  store i64 0, ptr %t7738
  br label %L7741
L7741:
  %r7745 = call i64 @rt_lock()
  store i64 %r7745, ptr %t7746
  %r7747 = load i64, ptr %t7727
  store i64 %r7747, ptr %t7748
  store i64 24, ptr %t7749
  %r7750 = load i64, ptr %t7748
  %r7751 = load i64, ptr %t7749
  %r7752 = call i64 @rt_wadd(i64 %r7750, i64 %r7751, i64 7)
  store i64 %r7752, ptr %t7753
  %r7754 = load i64, ptr %t7753
  %r7755 = call i64 @rt_peek(i64 %r7754)
  store i64 %r7755, ptr %t7756
  %r7757 = load i64, ptr %t7756
  store i64 %r7757, ptr %t7758
  %r7759 = call i64 @rt_unlock()
  store i64 %r7759, ptr %t7760
  %r7761 = load i64, ptr %t7758
  store i64 %r7761, ptr %t7762
  store i64 0, ptr %t7763
  %r7764 = load i64, ptr %t7762
  %r7765 = load i64, ptr %t7763
  %r7766 = icmp ne i64 %r7764, %r7765
  %r7767 = zext i1 %r7766 to i64
  store i64 %r7767, ptr %t7768
  %r7769 = load i64, ptr %t7768
  %r7770 = icmp ne i64 %r7769, 0
  store i64 zeroinitializer, ptr %t7771
  br i1 %r7770, label %L7772, label %L7774
L7772:
  store i64 1, ptr %t7775
  %r7776 = load i64, ptr %t7775
  ret i64 %r7776
L7777:
  store i64 0, ptr %t7771
  br label %L7774
L7774:
  store i64 0, ptr %t7778
  %r7779 = load i64, ptr %t7778
  ret i64 %r7779
}
define i64 @rt_task_enter(i64 %a168) {
entry:
  %t7780 = alloca i64
  %t7781 = alloca i64
  %t7784 = alloca i64
  %t7787 = alloca i64
  %t7788 = alloca i64
  store i64 %a168, ptr %t7780
  store i64 14, ptr %t7781
  %r7782 = load i64, ptr %t7781
  %r7783 = load i64, ptr %t7780
  store i64 %r7783, ptr %t7784
  %r7785 = load i64, ptr %t7784
  %r7786 = call i64 @rt_set_st(i64 %r7782,i64 %r7785)
  store i64 %r7786, ptr %t7787
  store i64 0, ptr %t7788
  %r7789 = load i64, ptr %t7788
  ret i64 %r7789
}
define i64 @rt_task_cells(i64 %a169) {
entry:
  %t7790 = alloca i64
  %t7792 = alloca i64
  %t7793 = alloca i64
  %t7797 = alloca i64
  %t7800 = alloca i64
  store i64 %a169, ptr %t7790
  %r7791 = load i64, ptr %t7790
  store i64 %r7791, ptr %t7792
  store i64 8, ptr %t7793
  %r7794 = load i64, ptr %t7792
  %r7795 = load i64, ptr %t7793
  %r7796 = call i64 @rt_wadd(i64 %r7794, i64 %r7795, i64 7)
  store i64 %r7796, ptr %t7797
  %r7798 = load i64, ptr %t7797
  %r7799 = call i64 @rt_peek(i64 %r7798)
  store i64 %r7799, ptr %t7800
  %r7801 = load i64, ptr %t7800
  ret i64 %r7801
}
define i64 @rt_task_leave(i64 %a170,i64 %a171) {
entry:
  %t7802 = alloca i64
  %t7803 = alloca i64
  %t7805 = alloca i64
  %t7806 = alloca i64
  %t7810 = alloca i64
  %t7813 = alloca i64
  %t7816 = alloca i64
  %t7817 = alloca i64
  %t7820 = alloca i64
  %t7821 = alloca i64
  %t7826 = alloca i64
  %t7828 = alloca i64
  %t7833 = alloca i64
  %t7836 = alloca i64
  %t7837 = alloca i64
  %t7842 = alloca i64
  %t7844 = alloca i64
  %t7849 = alloca i64
  %t7852 = alloca i64
  %t7853 = alloca i64
  %t7858 = alloca i64
  %t7861 = alloca i64
  %t7866 = alloca i64
  %t7869 = alloca i64
  %t7870 = alloca i64
  %t7875 = alloca i64
  %t7885 = alloca i64
  %t7886 = alloca i64
  %t7889 = alloca i64
  %t7892 = alloca i64
  %t7894 = alloca i64
  %t7895 = alloca i64
  %t7898 = alloca i64
  %t7901 = alloca i64
  %t7903 = alloca i64
  %t7904 = alloca i64
  %t7907 = alloca i64
  %t7910 = alloca i64
  %t7911 = alloca i64
  %t7914 = alloca i64
  %t7880 = alloca i64
  %t7915 = alloca i64
  %t7918 = alloca i64
  %t7919 = alloca i64
  %t7924 = alloca i64
  %t7931 = alloca i64
  %t7934 = alloca i64
  %t7927 = alloca i64
  %t7937 = alloca i64
  %t7940 = alloca i64
  %t7941 = alloca i64
  %t7946 = alloca i64
  %t7953 = alloca i64
  %t7956 = alloca i64
  %t7949 = alloca i64
  %t7959 = alloca i64
  %t7961 = alloca i64
  %t7964 = alloca i64
  %t7965 = alloca i64
  %t7967 = alloca i64
  %t7970 = alloca i64
  %t7971 = alloca i64
  store i64 %a170, ptr %t7802
  store i64 %a171, ptr %t7803
  %r7804 = load i64, ptr %t7802
  store i64 %r7804, ptr %t7805
  store i64 16, ptr %t7806
  %r7807 = load i64, ptr %t7805
  %r7808 = load i64, ptr %t7806
  %r7809 = call i64 @rt_wadd(i64 %r7807, i64 %r7808, i64 7)
  store i64 %r7809, ptr %t7810
  %r7811 = load i64, ptr %t7810
  %r7812 = load i64, ptr %t7803
  store i64 %r7812, ptr %t7813
  %r7814 = load i64, ptr %t7813
  %r7815 = call i64 @rt_poke(i64 %r7811,i64 %r7814)
  store i64 %r7815, ptr %t7816
  store i64 3, ptr %t7817
  %r7818 = load i64, ptr %t7817
  %r7819 = call i64 @rt_shared(i64 %r7818)
  store i64 %r7819, ptr %t7820
  store i64 0, ptr %t7821
  %r7822 = load i64, ptr %t7820
  %r7823 = load i64, ptr %t7821
  %r7824 = icmp ne i64 %r7822, %r7823
  %r7825 = zext i1 %r7824 to i64
  store i64 %r7825, ptr %t7826
  %r7827 = load i64, ptr %t7826
  store i64 %r7827, ptr %t7828
  %r7829 = load i64, ptr %t7828
  %r7830 = icmp ne i64 %r7829, 0
  br i1 %r7830, label %L7831, label %L7832
L7831:
  store i64 4, ptr %t7833
  %r7834 = load i64, ptr %t7833
  %r7835 = call i64 @rt_st(i64 %r7834)
  store i64 %r7835, ptr %t7836
  store i64 0, ptr %t7837
  %r7838 = load i64, ptr %t7836
  %r7839 = load i64, ptr %t7837
  %r7840 = icmp ne i64 %r7838, %r7839
  %r7841 = zext i1 %r7840 to i64
  store i64 %r7841, ptr %t7842
  %r7843 = load i64, ptr %t7842
  store i64 %r7843, ptr %t7844
  %r7845 = load i64, ptr %t7844
  %r7846 = icmp ne i64 %r7845, 0
  br i1 %r7846, label %L7848, label %L7847
L7847:
  store i64 9, ptr %t7849
  %r7850 = load i64, ptr %t7849
  %r7851 = call i64 @rt_st(i64 %r7850)
  store i64 %r7851, ptr %t7852
  store i64 0, ptr %t7853
  %r7854 = load i64, ptr %t7852
  %r7855 = load i64, ptr %t7853
  %r7856 = icmp ne i64 %r7854, %r7855
  %r7857 = zext i1 %r7856 to i64
  store i64 %r7857, ptr %t7858
  %r7859 = load i64, ptr %t7858
  store i64 %r7859, ptr %t7844
  br label %L7848
L7848:
  %r7860 = load i64, ptr %t7844
  store i64 %r7860, ptr %t7861
  %r7862 = load i64, ptr %t7861
  %r7863 = icmp ne i64 %r7862, 0
  br i1 %r7863, label %L7865, label %L7864
L7864:
  store i64 10, ptr %t7866
  %r7867 = load i64, ptr %t7866
  %r7868 = call i64 @rt_st(i64 %r7867)
  store i64 %r7868, ptr %t7869
  store i64 0, ptr %t7870
  %r7871 = load i64, ptr %t7869
  %r7872 = load i64, ptr %t7870
  %r7873 = icmp ne i64 %r7871, %r7872
  %r7874 = zext i1 %r7873 to i64
  store i64 %r7874, ptr %t7875
  %r7876 = load i64, ptr %t7875
  store i64 %r7876, ptr %t7861
  br label %L7865
L7865:
  %r7877 = load i64, ptr %t7861
  store i64 %r7877, ptr %t7828
  br label %L7832
L7832:
  %r7878 = load i64, ptr %t7828
  %r7879 = icmp ne i64 %r7878, 0
  store i64 zeroinitializer, ptr %t7880
  br i1 %r7879, label %L7881, label %L7883
L7881:
  %r7884 = call i64 @rt_m_task_leak()
  store i64 %r7884, ptr %t7885
  store i64 4, ptr %t7886
  %r7887 = load i64, ptr %t7886
  %r7888 = call i64 @rt_st(i64 %r7887)
  store i64 %r7888, ptr %t7889
  %r7890 = load i64, ptr %t7889
  %r7891 = call i64 @rt_err_int(i64 %r7890)
  store i64 %r7891, ptr %t7892
  %r7893 = call i64 @rt_m_stats_b()
  store i64 %r7893, ptr %t7894
  store i64 9, ptr %t7895
  %r7896 = load i64, ptr %t7895
  %r7897 = call i64 @rt_st(i64 %r7896)
  store i64 %r7897, ptr %t7898
  %r7899 = load i64, ptr %t7898
  %r7900 = call i64 @rt_err_int(i64 %r7899)
  store i64 %r7900, ptr %t7901
  %r7902 = call i64 @rt_m_stats_c()
  store i64 %r7902, ptr %t7903
  store i64 10, ptr %t7904
  %r7905 = load i64, ptr %t7904
  %r7906 = call i64 @rt_st(i64 %r7905)
  store i64 %r7906, ptr %t7907
  %r7908 = load i64, ptr %t7907
  %r7909 = call i64 @rt_err_int(i64 %r7908)
  store i64 %r7909, ptr %t7910
  store i64 10, ptr %t7911
  %r7912 = load i64, ptr %t7911
  %r7913 = call i64 @rt_err(i64 %r7912)
  store i64 %r7913, ptr %t7914
  store i64 0, ptr %t7880
  br label %L7883
L7883:
  store i64 0, ptr %t7915
  %r7916 = load i64, ptr %t7915
  %r7917 = call i64 @rt_st(i64 %r7916)
  store i64 %r7917, ptr %t7918
  store i64 0, ptr %t7919
  %r7920 = load i64, ptr %t7918
  %r7921 = load i64, ptr %t7919
  %r7922 = icmp ne i64 %r7920, %r7921
  %r7923 = zext i1 %r7922 to i64
  store i64 %r7923, ptr %t7924
  %r7925 = load i64, ptr %t7924
  %r7926 = icmp ne i64 %r7925, 0
  store i64 zeroinitializer, ptr %t7927
  br i1 %r7926, label %L7928, label %L7930
L7928:
  store i64 0, ptr %t7931
  %r7932 = load i64, ptr %t7931
  %r7933 = call i64 @rt_st(i64 %r7932)
  store i64 %r7933, ptr %t7934
  %r7935 = load i64, ptr %t7934
  %r7936 = load i64, ptr %t7934
  call void @free(i64 %r7936)
  store i64 0, ptr %t7927
  br label %L7930
L7930:
  store i64 5, ptr %t7937
  %r7938 = load i64, ptr %t7937
  %r7939 = call i64 @rt_st(i64 %r7938)
  store i64 %r7939, ptr %t7940
  store i64 0, ptr %t7941
  %r7942 = load i64, ptr %t7940
  %r7943 = load i64, ptr %t7941
  %r7944 = icmp ne i64 %r7942, %r7943
  %r7945 = zext i1 %r7944 to i64
  store i64 %r7945, ptr %t7946
  %r7947 = load i64, ptr %t7946
  %r7948 = icmp ne i64 %r7947, 0
  store i64 zeroinitializer, ptr %t7949
  br i1 %r7948, label %L7950, label %L7952
L7950:
  store i64 5, ptr %t7953
  %r7954 = load i64, ptr %t7953
  %r7955 = call i64 @rt_st(i64 %r7954)
  store i64 %r7955, ptr %t7956
  %r7957 = load i64, ptr %t7956
  %r7958 = load i64, ptr %t7956
  call void @free(i64 %r7958)
  store i64 0, ptr %t7949
  br label %L7952
L7952:
  store i64 0, ptr %t7959
  %r7960 = load i64, ptr %t7959
  store i64 0, ptr %t7961
  %r7962 = load i64, ptr %t7961
  %r7963 = call i64 @rt_set_st(i64 %r7960,i64 %r7962)
  store i64 %r7963, ptr %t7964
  store i64 5, ptr %t7965
  %r7966 = load i64, ptr %t7965
  store i64 0, ptr %t7967
  %r7968 = load i64, ptr %t7967
  %r7969 = call i64 @rt_set_st(i64 %r7966,i64 %r7968)
  store i64 %r7969, ptr %t7970
  store i64 0, ptr %t7971
  %r7972 = load i64, ptr %t7971
  ret i64 %r7972
}
define i64 @rt_task_emit(i64 %a172,i64 %a173) {
entry:
  %t7973 = alloca i64
  %t7974 = alloca i64
  %t7976 = alloca i64
  %t7977 = alloca i64
  %t7981 = alloca i64
  %t7983 = alloca i64
  %t7985 = alloca i64
  %t7986 = alloca i64
  %t7991 = alloca i64
  %t7999 = alloca i64
  %t8001 = alloca i64
  %t8003 = alloca i64
  %t7994 = alloca i64
  %t8007 = alloca i64
  %t8010 = alloca i64
  %t8013 = alloca i64
  %t8015 = alloca i64
  %t8016 = alloca i64
  %t8020 = alloca i64
  %t8023 = alloca i64
  %t8026 = alloca i64
  %t8028 = alloca i64
  %t8029 = alloca i64
  %t8033 = alloca i64
  %t8035 = alloca i64
  %t8038 = alloca i64
  %t8040 = alloca i64
  %t8041 = alloca i64
  %t8044 = alloca i64
  %t8045 = alloca i64
  %t8050 = alloca i64
  %t8057 = alloca i64
  %t8060 = alloca i64
  %t8063 = alloca i64
  %t8064 = alloca i64
  %t8067 = alloca i64
  %t8068 = alloca i64
  %t8072 = alloca i64
  %t8075 = alloca i64
  %t8078 = alloca i64
  %t8053 = alloca i64
  %t8079 = alloca i64
  %t8082 = alloca i64
  %t8085 = alloca i64
  %t8087 = alloca i64
  %t8088 = alloca i64
  store i64 %a172, ptr %t7973
  store i64 %a173, ptr %t7974
  %r7975 = call i64 @rt_task_ready()
  store i64 %r7975, ptr %t7976
  store i64 24, ptr %t7977
  %r7978 = load i64, ptr %t7977
  %r7979 = load i64, ptr %t7977
  %r7980 = call i64 @malloc(i64 %r7979)
  store i64 %r7980, ptr %t7981
  %r7982 = load i64, ptr %t7981
  store i64 %r7982, ptr %t7983
  %r7984 = load i64, ptr %t7983
  store i64 %r7984, ptr %t7985
  store i64 0, ptr %t7986
  %r7987 = load i64, ptr %t7985
  %r7988 = load i64, ptr %t7986
  %r7989 = icmp eq i64 %r7987, %r7988
  %r7990 = zext i1 %r7989 to i64
  store i64 %r7990, ptr %t7991
  %r7992 = load i64, ptr %t7991
  %r7993 = icmp ne i64 %r7992, 0
  store i64 zeroinitializer, ptr %t7994
  br i1 %r7993, label %L7995, label %L7997
L7995:
  %r7998 = call i64 @rt_m_prefix()
  store i64 %r7998, ptr %t7999
  %r8000 = call i64 @rt_m_sig_alloc()
  store i64 %r8000, ptr %t8001
  %r8002 = call i64 @rt_task_fail()
  store i64 %r8002, ptr %t8003
  %r8004 = load i64, ptr %t8003
  ret i64 %r8004
L8005:
  store i64 0, ptr %t7994
  br label %L7997
L7997:
  %r8006 = load i64, ptr %t7983
  store i64 %r8006, ptr %t8007
  %r8008 = load i64, ptr %t8007
  %r8009 = load i64, ptr %t7973
  store i64 %r8009, ptr %t8010
  %r8011 = load i64, ptr %t8010
  %r8012 = call i64 @rt_poke(i64 %r8008,i64 %r8011)
  store i64 %r8012, ptr %t8013
  %r8014 = load i64, ptr %t7983
  store i64 %r8014, ptr %t8015
  store i64 8, ptr %t8016
  %r8017 = load i64, ptr %t8015
  %r8018 = load i64, ptr %t8016
  %r8019 = call i64 @rt_wadd(i64 %r8017, i64 %r8018, i64 7)
  store i64 %r8019, ptr %t8020
  %r8021 = load i64, ptr %t8020
  %r8022 = load i64, ptr %t7974
  store i64 %r8022, ptr %t8023
  %r8024 = load i64, ptr %t8023
  %r8025 = call i64 @rt_poke(i64 %r8021,i64 %r8024)
  store i64 %r8025, ptr %t8026
  %r8027 = load i64, ptr %t7983
  store i64 %r8027, ptr %t8028
  store i64 16, ptr %t8029
  %r8030 = load i64, ptr %t8028
  %r8031 = load i64, ptr %t8029
  %r8032 = call i64 @rt_wadd(i64 %r8030, i64 %r8031, i64 7)
  store i64 %r8032, ptr %t8033
  %r8034 = load i64, ptr %t8033
  store i64 0, ptr %t8035
  %r8036 = load i64, ptr %t8035
  %r8037 = call i64 @rt_poke(i64 %r8034,i64 %r8036)
  store i64 %r8037, ptr %t8038
  %r8039 = call i64 @rt_lock()
  store i64 %r8039, ptr %t8040
  store i64 1, ptr %t8041
  %r8042 = load i64, ptr %t8041
  %r8043 = call i64 @rt_shared(i64 %r8042)
  store i64 %r8043, ptr %t8044
  store i64 0, ptr %t8045
  %r8046 = load i64, ptr %t8044
  %r8047 = load i64, ptr %t8045
  %r8048 = icmp eq i64 %r8046, %r8047
  %r8049 = zext i1 %r8048 to i64
  store i64 %r8049, ptr %t8050
  %r8051 = load i64, ptr %t8050
  %r8052 = icmp ne i64 %r8051, 0
  store i64 zeroinitializer, ptr %t8053
  br i1 %r8052, label %L8054, label %L8055
L8054:
  store i64 0, ptr %t8057
  %r8058 = load i64, ptr %t8057
  %r8059 = load i64, ptr %t7983
  store i64 %r8059, ptr %t8060
  %r8061 = load i64, ptr %t8060
  %r8062 = call i64 @rt_set_shared(i64 %r8058,i64 %r8061)
  store i64 %r8062, ptr %t8063
  store i64 0, ptr %t8053
  br label %L8056
L8055:
  store i64 1, ptr %t8064
  %r8065 = load i64, ptr %t8064
  %r8066 = call i64 @rt_shared(i64 %r8065)
  store i64 %r8066, ptr %t8067
  store i64 16, ptr %t8068
  %r8069 = load i64, ptr %t8067
  %r8070 = load i64, ptr %t8068
  %r8071 = call i64 @rt_wadd(i64 %r8069, i64 %r8070, i64 7)
  store i64 %r8071, ptr %t8072
  %r8073 = load i64, ptr %t8072
  %r8074 = load i64, ptr %t7983
  store i64 %r8074, ptr %t8075
  %r8076 = load i64, ptr %t8075
  %r8077 = call i64 @rt_poke(i64 %r8073,i64 %r8076)
  store i64 %r8077, ptr %t8078
  store i64 0, ptr %t8053
  br label %L8056
L8056:
  store i64 1, ptr %t8079
  %r8080 = load i64, ptr %t8079
  %r8081 = load i64, ptr %t7983
  store i64 %r8081, ptr %t8082
  %r8083 = load i64, ptr %t8082
  %r8084 = call i64 @rt_set_shared(i64 %r8080,i64 %r8083)
  store i64 %r8084, ptr %t8085
  call void @tr_wake()
  %r8086 = call i64 @rt_unlock()
  store i64 %r8086, ptr %t8087
  store i64 0, ptr %t8088
  %r8089 = load i64, ptr %t8088
  ret i64 %r8089
}
define i64 @rt_task_listen(i64 %a174) {
entry:
  %t8090 = alloca i64
  %t8092 = alloca i64
  %t8094 = alloca i64
  %t8097 = alloca i64
  %t8099 = alloca i64
  %t8100 = alloca i64
  %t8103 = alloca i64
  %t8105 = alloca i64
  %t8110 = alloca i64
  %t8111 = alloca i64
  %t8116 = alloca i64
  %t8120 = alloca i64
  %t8123 = alloca i64
  %t8125 = alloca i64
  %t8130 = alloca i64
  %t8138 = alloca i64
  %t8139 = alloca i64
  %t8144 = alloca i64
  %t8151 = alloca i64
  %t8154 = alloca i64
  %t8155 = alloca i64
  %t8159 = alloca i64
  %t8162 = alloca i64
  %t8165 = alloca i64
  %t8167 = alloca i64
  %t8168 = alloca i64
  %t8172 = alloca i64
  %t8175 = alloca i64
  %t8176 = alloca i64
  %t8180 = alloca i64
  %t8183 = alloca i64
  %t8186 = alloca i64
  %t8147 = alloca i64
  %t8187 = alloca i64
  %t8190 = alloca i64
  %t8192 = alloca i64
  %t8197 = alloca i64
  %t8204 = alloca i64
  %t8207 = alloca i64
  %t8210 = alloca i64
  %t8200 = alloca i64
  %t8212 = alloca i64
  %t8213 = alloca i64
  %t8217 = alloca i64
  %t8220 = alloca i64
  %t8222 = alloca i64
  %t8224 = alloca i64
  %t8228 = alloca i64
  %t8230 = alloca i64
  %t8133 = alloca i64
  %t8234 = alloca i64
  %t8237 = alloca i64
  %t8238 = alloca i64
  %t8242 = alloca i64
  %t8245 = alloca i64
  %t8248 = alloca i64
  %t8250 = alloca i64
  %t8252 = alloca i64
  %t8253 = alloca i64
  %t8258 = alloca i64
  %t8266 = alloca i64
  %t8268 = alloca i64
  %t8270 = alloca i64
  %t8272 = alloca i64
  %t8261 = alloca i64
  store i64 %a174, ptr %t8090
  %r8091 = call i64 @rt_task_ready()
  store i64 %r8091, ptr %t8092
  %r8093 = call i64 @rt_lock()
  store i64 %r8093, ptr %t8094
  br label %L8095
L8095:
  store i64 0, ptr %t8097
  %r8098 = load i64, ptr %t8097
  store i64 %r8098, ptr %t8099
  store i64 0, ptr %t8100
  %r8101 = load i64, ptr %t8100
  %r8102 = call i64 @rt_shared(i64 %r8101)
  store i64 %r8102, ptr %t8103
  %r8104 = load i64, ptr %t8103
  store i64 %r8104, ptr %t8105
  br label %L8106
L8106:
  %r8109 = load i64, ptr %t8105
  store i64 %r8109, ptr %t8110
  store i64 0, ptr %t8111
  %r8112 = load i64, ptr %t8110
  %r8113 = load i64, ptr %t8111
  %r8114 = icmp ne i64 %r8112, %r8113
  %r8115 = zext i1 %r8114 to i64
  store i64 %r8115, ptr %t8116
  %r8117 = load i64, ptr %t8116
  %r8118 = icmp ne i64 %r8117, 0
  br i1 %r8118, label %L8107, label %L8108
L8107:
  %r8119 = load i64, ptr %t8105
  store i64 %r8119, ptr %t8120
  %r8121 = load i64, ptr %t8120
  %r8122 = call i64 @rt_peek(i64 %r8121)
  store i64 %r8122, ptr %t8123
  %r8124 = load i64, ptr %t8090
  store i64 %r8124, ptr %t8125
  %r8126 = load i64, ptr %t8123
  %r8127 = load i64, ptr %t8125
  %r8128 = icmp eq i64 %r8126, %r8127
  %r8129 = zext i1 %r8128 to i64
  store i64 %r8129, ptr %t8130
  %r8131 = load i64, ptr %t8130
  %r8132 = icmp ne i64 %r8131, 0
  store i64 zeroinitializer, ptr %t8133
  br i1 %r8132, label %L8134, label %L8136
L8134:
  %r8137 = load i64, ptr %t8099
  store i64 %r8137, ptr %t8138
  store i64 0, ptr %t8139
  %r8140 = load i64, ptr %t8138
  %r8141 = load i64, ptr %t8139
  %r8142 = icmp eq i64 %r8140, %r8141
  %r8143 = zext i1 %r8142 to i64
  store i64 %r8143, ptr %t8144
  %r8145 = load i64, ptr %t8144
  %r8146 = icmp ne i64 %r8145, 0
  store i64 zeroinitializer, ptr %t8147
  br i1 %r8146, label %L8148, label %L8149
L8148:
  store i64 0, ptr %t8151
  %r8152 = load i64, ptr %t8151
  %r8153 = load i64, ptr %t8105
  store i64 %r8153, ptr %t8154
  store i64 16, ptr %t8155
  %r8156 = load i64, ptr %t8154
  %r8157 = load i64, ptr %t8155
  %r8158 = call i64 @rt_wadd(i64 %r8156, i64 %r8157, i64 7)
  store i64 %r8158, ptr %t8159
  %r8160 = load i64, ptr %t8159
  %r8161 = call i64 @rt_peek(i64 %r8160)
  store i64 %r8161, ptr %t8162
  %r8163 = load i64, ptr %t8162
  %r8164 = call i64 @rt_set_shared(i64 %r8152,i64 %r8163)
  store i64 %r8164, ptr %t8165
  store i64 0, ptr %t8147
  br label %L8150
L8149:
  %r8166 = load i64, ptr %t8099
  store i64 %r8166, ptr %t8167
  store i64 16, ptr %t8168
  %r8169 = load i64, ptr %t8167
  %r8170 = load i64, ptr %t8168
  %r8171 = call i64 @rt_wadd(i64 %r8169, i64 %r8170, i64 7)
  store i64 %r8171, ptr %t8172
  %r8173 = load i64, ptr %t8172
  %r8174 = load i64, ptr %t8105
  store i64 %r8174, ptr %t8175
  store i64 16, ptr %t8176
  %r8177 = load i64, ptr %t8175
  %r8178 = load i64, ptr %t8176
  %r8179 = call i64 @rt_wadd(i64 %r8177, i64 %r8178, i64 7)
  store i64 %r8179, ptr %t8180
  %r8181 = load i64, ptr %t8180
  %r8182 = call i64 @rt_peek(i64 %r8181)
  store i64 %r8182, ptr %t8183
  %r8184 = load i64, ptr %t8183
  %r8185 = call i64 @rt_poke(i64 %r8173,i64 %r8184)
  store i64 %r8185, ptr %t8186
  store i64 0, ptr %t8147
  br label %L8150
L8150:
  store i64 1, ptr %t8187
  %r8188 = load i64, ptr %t8187
  %r8189 = call i64 @rt_shared(i64 %r8188)
  store i64 %r8189, ptr %t8190
  %r8191 = load i64, ptr %t8105
  store i64 %r8191, ptr %t8192
  %r8193 = load i64, ptr %t8190
  %r8194 = load i64, ptr %t8192
  %r8195 = icmp eq i64 %r8193, %r8194
  %r8196 = zext i1 %r8195 to i64
  store i64 %r8196, ptr %t8197
  %r8198 = load i64, ptr %t8197
  %r8199 = icmp ne i64 %r8198, 0
  store i64 zeroinitializer, ptr %t8200
  br i1 %r8199, label %L8201, label %L8203
L8201:
  store i64 1, ptr %t8204
  %r8205 = load i64, ptr %t8204
  %r8206 = load i64, ptr %t8099
  store i64 %r8206, ptr %t8207
  %r8208 = load i64, ptr %t8207
  %r8209 = call i64 @rt_set_shared(i64 %r8205,i64 %r8208)
  store i64 %r8209, ptr %t8210
  store i64 0, ptr %t8200
  br label %L8203
L8203:
  %r8211 = load i64, ptr %t8105
  store i64 %r8211, ptr %t8212
  store i64 8, ptr %t8213
  %r8214 = load i64, ptr %t8212
  %r8215 = load i64, ptr %t8213
  %r8216 = call i64 @rt_wadd(i64 %r8214, i64 %r8215, i64 7)
  store i64 %r8216, ptr %t8217
  %r8218 = load i64, ptr %t8217
  %r8219 = call i64 @rt_peek(i64 %r8218)
  store i64 %r8219, ptr %t8220
  %r8221 = load i64, ptr %t8220
  store i64 %r8221, ptr %t8222
  %r8223 = load i64, ptr %t8105
  store i64 %r8223, ptr %t8224
  %r8225 = load i64, ptr %t8224
  %r8226 = load i64, ptr %t8224
  call void @free(i64 %r8226)
  %r8227 = call i64 @rt_unlock()
  store i64 %r8227, ptr %t8228
  %r8229 = load i64, ptr %t8222
  store i64 %r8229, ptr %t8230
  %r8231 = load i64, ptr %t8230
  ret i64 %r8231
L8232:
  store i64 0, ptr %t8133
  br label %L8136
L8136:
  %r8233 = load i64, ptr %t8105
  store i64 %r8233, ptr %t8234
  %r8235 = load i64, ptr %t8234
  store i64 %r8235, ptr %t8099
  %r8236 = load i64, ptr %t8105
  store i64 %r8236, ptr %t8237
  store i64 16, ptr %t8238
  %r8239 = load i64, ptr %t8237
  %r8240 = load i64, ptr %t8238
  %r8241 = call i64 @rt_wadd(i64 %r8239, i64 %r8240, i64 7)
  store i64 %r8241, ptr %t8242
  %r8243 = load i64, ptr %t8242
  %r8244 = call i64 @rt_peek(i64 %r8243)
  store i64 %r8244, ptr %t8245
  %r8246 = load i64, ptr %t8245
  store i64 %r8246, ptr %t8105
  br label %L8106
L8108:
  %r8247 = call i64 @tr_wait()
  store i64 %r8247, ptr %t8248
  %r8249 = load i64, ptr %t8248
  store i64 %r8249, ptr %t8250
  %r8251 = load i64, ptr %t8250
  store i64 %r8251, ptr %t8252
  store i64 0, ptr %t8253
  %r8254 = load i64, ptr %t8252
  %r8255 = load i64, ptr %t8253
  %r8256 = icmp eq i64 %r8254, %r8255
  %r8257 = zext i1 %r8256 to i64
  store i64 %r8257, ptr %t8258
  %r8259 = load i64, ptr %t8258
  %r8260 = icmp ne i64 %r8259, 0
  store i64 zeroinitializer, ptr %t8261
  br i1 %r8260, label %L8262, label %L8264
L8262:
  %r8265 = call i64 @rt_unlock()
  store i64 %r8265, ptr %t8266
  %r8267 = call i64 @rt_m_prefix()
  store i64 %r8267, ptr %t8268
  %r8269 = call i64 @rt_m_sig_wait()
  store i64 %r8269, ptr %t8270
  %r8271 = call i64 @rt_task_fail()
  store i64 %r8271, ptr %t8272
  %r8273 = load i64, ptr %t8272
  ret i64 %r8273
L8274:
  store i64 0, ptr %t8261
  br label %L8264
L8264:
  br label %L8095
L8096:
  ret i64 0
}
@train_zero = private constant [1 x i64] zeroinitializer

