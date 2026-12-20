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
  ret i64 %w
}
define internal void @dr_elem(i64 %ek, i64 %w) {
entry:
  switch i64 %ek, label %ddef [ ]
ddef:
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
declare i64 @realloc(i64, i64)
declare void @free(i64)
declare i64 @memcpy(i64, i64, i64)
declare i32 @memcmp(i64, i64, i64)
declare i32 @putchar(i32)
declare void @exit(i32)
define i64 @rt_peek8(i64 %a40) {
entry:
  %t119 = alloca i64
  %t121 = alloca i64
  %t125 = alloca i64
  store i64 %a40, ptr %t119
  %r120 = load i64, ptr %t119
  store i64 %r120, ptr %t121
  %r122 = load i64, ptr %t121
  %r123 = load i64, ptr %t121
  %r124 = call i64 @tr_peek8(i64 %r123)
  store i64 %r124, ptr %t125
  %r126 = load i64, ptr %t125
  ret i64 %r126
}
define i64 @rt_poke8(i64 %a41,i64 %a42) {
entry:
  %t127 = alloca i64
  %t128 = alloca i64
  %t130 = alloca i64
  %t133 = alloca i64
  store i64 %a41, ptr %t127
  store i64 %a42, ptr %t128
  %r129 = load i64, ptr %t127
  store i64 %r129, ptr %t130
  %r131 = load i64, ptr %t130
  %r132 = load i64, ptr %t128
  store i64 %r132, ptr %t133
  %r134 = load i64, ptr %t133
  %r135 = load i64, ptr %t130
  %r136 = load i64, ptr %t133
  call void @tr_poke8(i64 %r135, i64 %r136)
  ret i64 0
}
define i64 @rt_peek(i64 %a43) {
entry:
  %t137 = alloca i64
  %t139 = alloca i64
  %t143 = alloca i64
  store i64 %a43, ptr %t137
  %r138 = load i64, ptr %t137
  store i64 %r138, ptr %t139
  %r140 = load i64, ptr %t139
  %r141 = load i64, ptr %t139
  %r142 = call i64 @tr_peek64(i64 %r141)
  store i64 %r142, ptr %t143
  %r144 = load i64, ptr %t143
  ret i64 %r144
}
define i64 @rt_poke(i64 %a44,i64 %a45) {
entry:
  %t145 = alloca i64
  %t146 = alloca i64
  %t148 = alloca i64
  %t151 = alloca i64
  store i64 %a44, ptr %t145
  store i64 %a45, ptr %t146
  %r147 = load i64, ptr %t145
  store i64 %r147, ptr %t148
  %r149 = load i64, ptr %t148
  %r150 = load i64, ptr %t146
  store i64 %r150, ptr %t151
  %r152 = load i64, ptr %t151
  %r153 = load i64, ptr %t148
  %r154 = load i64, ptr %t151
  call void @tr_poke64(i64 %r153, i64 %r154)
  ret i64 0
}
define i64 @rt_err(i64 %a46) {
entry:
  %t155 = alloca i64
  %t157 = alloca i64
  store i64 %a46, ptr %t155
  %r156 = load i64, ptr %t155
  store i64 %r156, ptr %t157
  %r158 = load i64, ptr %t157
  %r159 = load i64, ptr %t157
  call void @tr_err(i64 %r159)
  ret i64 0
}
define i64 @rt_quit(i64 %a47) {
entry:
  %t160 = alloca i64
  %t162 = alloca i64
  store i64 %a47, ptr %t160
  %r161 = load i64, ptr %t160
  store i64 %r161, ptr %t162
  %r163 = load i64, ptr %t162
  %r164 = load i64, ptr %t162
  %r165 = trunc i64 %r164 to i32
  call void @exit(i32 %r165)
  ret i64 0
}
define i64 @rt_out(i64 %a48) {
entry:
  %t166 = alloca i64
  %t168 = alloca i64
  %t171 = alloca i64
  %t177 = alloca i64
  %t179 = alloca i64
  %t181 = alloca i64
  %t182 = alloca i64
  %t187 = alloca i64
  %t194 = alloca i64
  %t197 = alloca i64
  %t190 = alloca i64
  store i64 %a48, ptr %t166
  %r167 = load i64, ptr %t166
  store i64 %r167, ptr %t168
  %r169 = load i64, ptr %t168
  %r170 = call i64 @rt_wconvert(i64 %r169, i64 7, i64 6)
  store i64 %r170, ptr %t171
  %r172 = load i64, ptr %t171
  %r173 = load i64, ptr %t171
  %r174 = trunc i64 %r173 to i32
  %r175 = call i32 @putchar(i32 %r174)
  %r176 = sext i32 %r175 to i64
  store i64 %r176, ptr %t177
  %r178 = load i64, ptr %t177
  store i64 %r178, ptr %t179
  %r180 = load i64, ptr %t179
  store i64 %r180, ptr %t181
  store i64 0, ptr %t182
  %r183 = load i64, ptr %t181
  %r184 = load i64, ptr %t182
  %r185 = icmp slt i64 %r183, %r184
  %r186 = zext i1 %r185 to i64
  store i64 %r186, ptr %t187
  %r188 = load i64, ptr %t187
  %r189 = icmp ne i64 %r188, 0
  store i64 zeroinitializer, ptr %t190
  br i1 %r189, label %L191, label %L193
L191:
  store i64 102, ptr %t194
  %r195 = load i64, ptr %t194
  %r196 = call i64 @rt_quit(i64 %r195)
  store i64 %r196, ptr %t197
  store i64 0, ptr %t190
  br label %L193
L193:
  %r198 = load i64, ptr %t190
  ret i64 %r198
}
define i64 @rt_st(i64 %a49) {
entry:
  %t199 = alloca i64
  %t201 = alloca i64
  %t203 = alloca i64
  %t205 = alloca i64
  %t207 = alloca i64
  %t208 = alloca i64
  %t212 = alloca i64
  %t216 = alloca i64
  %t219 = alloca i64
  store i64 %a49, ptr %t199
  %r200 = call i64 @tr_state()
  store i64 %r200, ptr %t201
  %r202 = load i64, ptr %t201
  store i64 %r202, ptr %t203
  %r204 = load i64, ptr %t203
  store i64 %r204, ptr %t205
  %r206 = load i64, ptr %t199
  store i64 %r206, ptr %t207
  store i64 8, ptr %t208
  %r209 = load i64, ptr %t207
  %r210 = load i64, ptr %t208
  %r211 = call i64 @rt_wmul(i64 %r209, i64 %r210, i64 7)
  store i64 %r211, ptr %t212
  %r213 = load i64, ptr %t205
  %r214 = load i64, ptr %t212
  %r215 = call i64 @rt_wadd(i64 %r213, i64 %r214, i64 7)
  store i64 %r215, ptr %t216
  %r217 = load i64, ptr %t216
  %r218 = call i64 @rt_peek(i64 %r217)
  store i64 %r218, ptr %t219
  %r220 = load i64, ptr %t219
  ret i64 %r220
}
define i64 @rt_set_st(i64 %a50,i64 %a51) {
entry:
  %t221 = alloca i64
  %t222 = alloca i64
  %t224 = alloca i64
  %t226 = alloca i64
  %t228 = alloca i64
  %t230 = alloca i64
  %t231 = alloca i64
  %t235 = alloca i64
  %t239 = alloca i64
  %t242 = alloca i64
  %t245 = alloca i64
  store i64 %a50, ptr %t221
  store i64 %a51, ptr %t222
  %r223 = call i64 @tr_state()
  store i64 %r223, ptr %t224
  %r225 = load i64, ptr %t224
  store i64 %r225, ptr %t226
  %r227 = load i64, ptr %t226
  store i64 %r227, ptr %t228
  %r229 = load i64, ptr %t221
  store i64 %r229, ptr %t230
  store i64 8, ptr %t231
  %r232 = load i64, ptr %t230
  %r233 = load i64, ptr %t231
  %r234 = call i64 @rt_wmul(i64 %r232, i64 %r233, i64 7)
  store i64 %r234, ptr %t235
  %r236 = load i64, ptr %t228
  %r237 = load i64, ptr %t235
  %r238 = call i64 @rt_wadd(i64 %r236, i64 %r237, i64 7)
  store i64 %r238, ptr %t239
  %r240 = load i64, ptr %t239
  %r241 = load i64, ptr %t222
  store i64 %r241, ptr %t242
  %r243 = load i64, ptr %t242
  %r244 = call i64 @rt_poke(i64 %r240,i64 %r243)
  store i64 %r244, ptr %t245
  ret i64 0
}
define i64 @rt_m_alloc() {
entry:
  %t246 = alloca i64
  %t249 = alloca i64
  %t250 = alloca i64
  %t253 = alloca i64
  %t254 = alloca i64
  %t257 = alloca i64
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
  store i64 97, ptr %t246
  %r247 = load i64, ptr %t246
  %r248 = call i64 @rt_err(i64 %r247)
  store i64 %r248, ptr %t249
  store i64 108, ptr %t250
  %r251 = load i64, ptr %t250
  %r252 = call i64 @rt_err(i64 %r251)
  store i64 %r252, ptr %t253
  store i64 108, ptr %t254
  %r255 = load i64, ptr %t254
  %r256 = call i64 @rt_err(i64 %r255)
  store i64 %r256, ptr %t257
  store i64 111, ptr %t258
  %r259 = load i64, ptr %t258
  %r260 = call i64 @rt_err(i64 %r259)
  store i64 %r260, ptr %t261
  store i64 99, ptr %t262
  %r263 = load i64, ptr %t262
  %r264 = call i64 @rt_err(i64 %r263)
  store i64 %r264, ptr %t265
  store i64 97, ptr %t266
  %r267 = load i64, ptr %t266
  %r268 = call i64 @rt_err(i64 %r267)
  store i64 %r268, ptr %t269
  store i64 116, ptr %t270
  %r271 = load i64, ptr %t270
  %r272 = call i64 @rt_err(i64 %r271)
  store i64 %r272, ptr %t273
  store i64 105, ptr %t274
  %r275 = load i64, ptr %t274
  %r276 = call i64 @rt_err(i64 %r275)
  store i64 %r276, ptr %t277
  store i64 111, ptr %t278
  %r279 = load i64, ptr %t278
  %r280 = call i64 @rt_err(i64 %r279)
  store i64 %r280, ptr %t281
  store i64 110, ptr %t282
  %r283 = load i64, ptr %t282
  %r284 = call i64 @rt_err(i64 %r283)
  store i64 %r284, ptr %t285
  store i64 32, ptr %t286
  %r287 = load i64, ptr %t286
  %r288 = call i64 @rt_err(i64 %r287)
  store i64 %r288, ptr %t289
  store i64 102, ptr %t290
  %r291 = load i64, ptr %t290
  %r292 = call i64 @rt_err(i64 %r291)
  store i64 %r292, ptr %t293
  store i64 97, ptr %t294
  %r295 = load i64, ptr %t294
  %r296 = call i64 @rt_err(i64 %r295)
  store i64 %r296, ptr %t297
  store i64 105, ptr %t298
  %r299 = load i64, ptr %t298
  %r300 = call i64 @rt_err(i64 %r299)
  store i64 %r300, ptr %t301
  store i64 108, ptr %t302
  %r303 = load i64, ptr %t302
  %r304 = call i64 @rt_err(i64 %r303)
  store i64 %r304, ptr %t305
  store i64 101, ptr %t306
  %r307 = load i64, ptr %t306
  %r308 = call i64 @rt_err(i64 %r307)
  store i64 %r308, ptr %t309
  store i64 100, ptr %t310
  %r311 = load i64, ptr %t310
  %r312 = call i64 @rt_err(i64 %r311)
  store i64 %r312, ptr %t313
  ret i64 0
}
define i64 @rt_m_str_range() {
entry:
  %t314 = alloca i64
  %t317 = alloca i64
  %t318 = alloca i64
  %t321 = alloca i64
  %t322 = alloca i64
  %t325 = alloca i64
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
  store i64 115, ptr %t314
  %r315 = load i64, ptr %t314
  %r316 = call i64 @rt_err(i64 %r315)
  store i64 %r316, ptr %t317
  store i64 116, ptr %t318
  %r319 = load i64, ptr %t318
  %r320 = call i64 @rt_err(i64 %r319)
  store i64 %r320, ptr %t321
  store i64 114, ptr %t322
  %r323 = load i64, ptr %t322
  %r324 = call i64 @rt_err(i64 %r323)
  store i64 %r324, ptr %t325
  store i64 105, ptr %t326
  %r327 = load i64, ptr %t326
  %r328 = call i64 @rt_err(i64 %r327)
  store i64 %r328, ptr %t329
  store i64 110, ptr %t330
  %r331 = load i64, ptr %t330
  %r332 = call i64 @rt_err(i64 %r331)
  store i64 %r332, ptr %t333
  store i64 103, ptr %t334
  %r335 = load i64, ptr %t334
  %r336 = call i64 @rt_err(i64 %r335)
  store i64 %r336, ptr %t337
  store i64 32, ptr %t338
  %r339 = load i64, ptr %t338
  %r340 = call i64 @rt_err(i64 %r339)
  store i64 %r340, ptr %t341
  store i64 104, ptr %t342
  %r343 = load i64, ptr %t342
  %r344 = call i64 @rt_err(i64 %r343)
  store i64 %r344, ptr %t345
  store i64 97, ptr %t346
  %r347 = load i64, ptr %t346
  %r348 = call i64 @rt_err(i64 %r347)
  store i64 %r348, ptr %t349
  store i64 110, ptr %t350
  %r351 = load i64, ptr %t350
  %r352 = call i64 @rt_err(i64 %r351)
  store i64 %r352, ptr %t353
  store i64 100, ptr %t354
  %r355 = load i64, ptr %t354
  %r356 = call i64 @rt_err(i64 %r355)
  store i64 %r356, ptr %t357
  store i64 108, ptr %t358
  %r359 = load i64, ptr %t358
  %r360 = call i64 @rt_err(i64 %r359)
  store i64 %r360, ptr %t361
  store i64 101, ptr %t362
  %r363 = load i64, ptr %t362
  %r364 = call i64 @rt_err(i64 %r363)
  store i64 %r364, ptr %t365
  store i64 32, ptr %t366
  %r367 = load i64, ptr %t366
  %r368 = call i64 @rt_err(i64 %r367)
  store i64 %r368, ptr %t369
  store i64 111, ptr %t370
  %r371 = load i64, ptr %t370
  %r372 = call i64 @rt_err(i64 %r371)
  store i64 %r372, ptr %t373
  store i64 117, ptr %t374
  %r375 = load i64, ptr %t374
  %r376 = call i64 @rt_err(i64 %r375)
  store i64 %r376, ptr %t377
  store i64 116, ptr %t378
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
  store i64 102, ptr %t390
  %r391 = load i64, ptr %t390
  %r392 = call i64 @rt_err(i64 %r391)
  store i64 %r392, ptr %t393
  store i64 32, ptr %t394
  %r395 = load i64, ptr %t394
  %r396 = call i64 @rt_err(i64 %r395)
  store i64 %r396, ptr %t397
  store i64 114, ptr %t398
  %r399 = load i64, ptr %t398
  %r400 = call i64 @rt_err(i64 %r399)
  store i64 %r400, ptr %t401
  store i64 97, ptr %t402
  %r403 = load i64, ptr %t402
  %r404 = call i64 @rt_err(i64 %r403)
  store i64 %r404, ptr %t405
  store i64 110, ptr %t406
  %r407 = load i64, ptr %t406
  %r408 = call i64 @rt_err(i64 %r407)
  store i64 %r408, ptr %t409
  store i64 103, ptr %t410
  %r411 = load i64, ptr %t410
  %r412 = call i64 @rt_err(i64 %r411)
  store i64 %r412, ptr %t413
  store i64 101, ptr %t414
  %r415 = load i64, ptr %t414
  %r416 = call i64 @rt_err(i64 %r415)
  store i64 %r416, ptr %t417
  ret i64 0
}
define i64 @rt_m_str_freed() {
entry:
  %t418 = alloca i64
  %t421 = alloca i64
  %t422 = alloca i64
  %t425 = alloca i64
  %t426 = alloca i64
  %t429 = alloca i64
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
  store i64 117, ptr %t418
  %r419 = load i64, ptr %t418
  %r420 = call i64 @rt_err(i64 %r419)
  store i64 %r420, ptr %t421
  store i64 115, ptr %t422
  %r423 = load i64, ptr %t422
  %r424 = call i64 @rt_err(i64 %r423)
  store i64 %r424, ptr %t425
  store i64 101, ptr %t426
  %r427 = load i64, ptr %t426
  %r428 = call i64 @rt_err(i64 %r427)
  store i64 %r428, ptr %t429
  store i64 32, ptr %t430
  %r431 = load i64, ptr %t430
  %r432 = call i64 @rt_err(i64 %r431)
  store i64 %r432, ptr %t433
  store i64 111, ptr %t434
  %r435 = load i64, ptr %t434
  %r436 = call i64 @rt_err(i64 %r435)
  store i64 %r436, ptr %t437
  store i64 102, ptr %t438
  %r439 = load i64, ptr %t438
  %r440 = call i64 @rt_err(i64 %r439)
  store i64 %r440, ptr %t441
  store i64 32, ptr %t442
  %r443 = load i64, ptr %t442
  %r444 = call i64 @rt_err(i64 %r443)
  store i64 %r444, ptr %t445
  store i64 97, ptr %t446
  %r447 = load i64, ptr %t446
  %r448 = call i64 @rt_err(i64 %r447)
  store i64 %r448, ptr %t449
  store i64 32, ptr %t450
  %r451 = load i64, ptr %t450
  %r452 = call i64 @rt_err(i64 %r451)
  store i64 %r452, ptr %t453
  store i64 102, ptr %t454
  %r455 = load i64, ptr %t454
  %r456 = call i64 @rt_err(i64 %r455)
  store i64 %r456, ptr %t457
  store i64 114, ptr %t458
  %r459 = load i64, ptr %t458
  %r460 = call i64 @rt_err(i64 %r459)
  store i64 %r460, ptr %t461
  store i64 101, ptr %t462
  %r463 = load i64, ptr %t462
  %r464 = call i64 @rt_err(i64 %r463)
  store i64 %r464, ptr %t465
  store i64 101, ptr %t466
  %r467 = load i64, ptr %t466
  %r468 = call i64 @rt_err(i64 %r467)
  store i64 %r468, ptr %t469
  store i64 100, ptr %t470
  %r471 = load i64, ptr %t470
  %r472 = call i64 @rt_err(i64 %r471)
  store i64 %r472, ptr %t473
  store i64 32, ptr %t474
  %r475 = load i64, ptr %t474
  %r476 = call i64 @rt_err(i64 %r475)
  store i64 %r476, ptr %t477
  store i64 83, ptr %t478
  %r479 = load i64, ptr %t478
  %r480 = call i64 @rt_err(i64 %r479)
  store i64 %r480, ptr %t481
  store i64 116, ptr %t482
  %r483 = load i64, ptr %t482
  %r484 = call i64 @rt_err(i64 %r483)
  store i64 %r484, ptr %t485
  store i64 114, ptr %t486
  %r487 = load i64, ptr %t486
  %r488 = call i64 @rt_err(i64 %r487)
  store i64 %r488, ptr %t489
  store i64 105, ptr %t490
  %r491 = load i64, ptr %t490
  %r492 = call i64 @rt_err(i64 %r491)
  store i64 %r492, ptr %t493
  store i64 110, ptr %t494
  %r495 = load i64, ptr %t494
  %r496 = call i64 @rt_err(i64 %r495)
  store i64 %r496, ptr %t497
  store i64 103, ptr %t498
  %r499 = load i64, ptr %t498
  %r500 = call i64 @rt_err(i64 %r499)
  store i64 %r500, ptr %t501
  ret i64 0
}
define i64 @rt_m_vec_range() {
entry:
  %t502 = alloca i64
  %t505 = alloca i64
  %t506 = alloca i64
  %t509 = alloca i64
  %t510 = alloca i64
  %t513 = alloca i64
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
  store i64 118, ptr %t502
  %r503 = load i64, ptr %t502
  %r504 = call i64 @rt_err(i64 %r503)
  store i64 %r504, ptr %t505
  store i64 101, ptr %t506
  %r507 = load i64, ptr %t506
  %r508 = call i64 @rt_err(i64 %r507)
  store i64 %r508, ptr %t509
  store i64 99, ptr %t510
  %r511 = load i64, ptr %t510
  %r512 = call i64 @rt_err(i64 %r511)
  store i64 %r512, ptr %t513
  store i64 32, ptr %t514
  %r515 = load i64, ptr %t514
  %r516 = call i64 @rt_err(i64 %r515)
  store i64 %r516, ptr %t517
  store i64 104, ptr %t518
  %r519 = load i64, ptr %t518
  %r520 = call i64 @rt_err(i64 %r519)
  store i64 %r520, ptr %t521
  store i64 97, ptr %t522
  %r523 = load i64, ptr %t522
  %r524 = call i64 @rt_err(i64 %r523)
  store i64 %r524, ptr %t525
  store i64 110, ptr %t526
  %r527 = load i64, ptr %t526
  %r528 = call i64 @rt_err(i64 %r527)
  store i64 %r528, ptr %t529
  store i64 100, ptr %t530
  %r531 = load i64, ptr %t530
  %r532 = call i64 @rt_err(i64 %r531)
  store i64 %r532, ptr %t533
  store i64 108, ptr %t534
  %r535 = load i64, ptr %t534
  %r536 = call i64 @rt_err(i64 %r535)
  store i64 %r536, ptr %t537
  store i64 101, ptr %t538
  %r539 = load i64, ptr %t538
  %r540 = call i64 @rt_err(i64 %r539)
  store i64 %r540, ptr %t541
  store i64 32, ptr %t542
  %r543 = load i64, ptr %t542
  %r544 = call i64 @rt_err(i64 %r543)
  store i64 %r544, ptr %t545
  store i64 111, ptr %t546
  %r547 = load i64, ptr %t546
  %r548 = call i64 @rt_err(i64 %r547)
  store i64 %r548, ptr %t549
  store i64 117, ptr %t550
  %r551 = load i64, ptr %t550
  %r552 = call i64 @rt_err(i64 %r551)
  store i64 %r552, ptr %t553
  store i64 116, ptr %t554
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
  store i64 102, ptr %t566
  %r567 = load i64, ptr %t566
  %r568 = call i64 @rt_err(i64 %r567)
  store i64 %r568, ptr %t569
  store i64 32, ptr %t570
  %r571 = load i64, ptr %t570
  %r572 = call i64 @rt_err(i64 %r571)
  store i64 %r572, ptr %t573
  store i64 114, ptr %t574
  %r575 = load i64, ptr %t574
  %r576 = call i64 @rt_err(i64 %r575)
  store i64 %r576, ptr %t577
  store i64 97, ptr %t578
  %r579 = load i64, ptr %t578
  %r580 = call i64 @rt_err(i64 %r579)
  store i64 %r580, ptr %t581
  store i64 110, ptr %t582
  %r583 = load i64, ptr %t582
  %r584 = call i64 @rt_err(i64 %r583)
  store i64 %r584, ptr %t585
  store i64 103, ptr %t586
  %r587 = load i64, ptr %t586
  %r588 = call i64 @rt_err(i64 %r587)
  store i64 %r588, ptr %t589
  store i64 101, ptr %t590
  %r591 = load i64, ptr %t590
  %r592 = call i64 @rt_err(i64 %r591)
  store i64 %r592, ptr %t593
  ret i64 0
}
define i64 @rt_m_vec_freed() {
entry:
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
  %t654 = alloca i64
  %t657 = alloca i64
  %t658 = alloca i64
  %t661 = alloca i64
  %t662 = alloca i64
  %t665 = alloca i64
  store i64 117, ptr %t594
  %r595 = load i64, ptr %t594
  %r596 = call i64 @rt_err(i64 %r595)
  store i64 %r596, ptr %t597
  store i64 115, ptr %t598
  %r599 = load i64, ptr %t598
  %r600 = call i64 @rt_err(i64 %r599)
  store i64 %r600, ptr %t601
  store i64 101, ptr %t602
  %r603 = load i64, ptr %t602
  %r604 = call i64 @rt_err(i64 %r603)
  store i64 %r604, ptr %t605
  store i64 32, ptr %t606
  %r607 = load i64, ptr %t606
  %r608 = call i64 @rt_err(i64 %r607)
  store i64 %r608, ptr %t609
  store i64 111, ptr %t610
  %r611 = load i64, ptr %t610
  %r612 = call i64 @rt_err(i64 %r611)
  store i64 %r612, ptr %t613
  store i64 102, ptr %t614
  %r615 = load i64, ptr %t614
  %r616 = call i64 @rt_err(i64 %r615)
  store i64 %r616, ptr %t617
  store i64 32, ptr %t618
  %r619 = load i64, ptr %t618
  %r620 = call i64 @rt_err(i64 %r619)
  store i64 %r620, ptr %t621
  store i64 97, ptr %t622
  %r623 = load i64, ptr %t622
  %r624 = call i64 @rt_err(i64 %r623)
  store i64 %r624, ptr %t625
  store i64 32, ptr %t626
  %r627 = load i64, ptr %t626
  %r628 = call i64 @rt_err(i64 %r627)
  store i64 %r628, ptr %t629
  store i64 102, ptr %t630
  %r631 = load i64, ptr %t630
  %r632 = call i64 @rt_err(i64 %r631)
  store i64 %r632, ptr %t633
  store i64 114, ptr %t634
  %r635 = load i64, ptr %t634
  %r636 = call i64 @rt_err(i64 %r635)
  store i64 %r636, ptr %t637
  store i64 101, ptr %t638
  %r639 = load i64, ptr %t638
  %r640 = call i64 @rt_err(i64 %r639)
  store i64 %r640, ptr %t641
  store i64 101, ptr %t642
  %r643 = load i64, ptr %t642
  %r644 = call i64 @rt_err(i64 %r643)
  store i64 %r644, ptr %t645
  store i64 100, ptr %t646
  %r647 = load i64, ptr %t646
  %r648 = call i64 @rt_err(i64 %r647)
  store i64 %r648, ptr %t649
  store i64 32, ptr %t650
  %r651 = load i64, ptr %t650
  %r652 = call i64 @rt_err(i64 %r651)
  store i64 %r652, ptr %t653
  store i64 86, ptr %t654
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
  ret i64 0
}
define i64 @rt_m_drop_hook() {
entry:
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
  store i64 109, ptr %t666
  %r667 = load i64, ptr %t666
  %r668 = call i64 @rt_err(i64 %r667)
  store i64 %r668, ptr %t669
  store i64 105, ptr %t670
  %r671 = load i64, ptr %t670
  %r672 = call i64 @rt_err(i64 %r671)
  store i64 %r672, ptr %t673
  store i64 115, ptr %t674
  %r675 = load i64, ptr %t674
  %r676 = call i64 @rt_err(i64 %r675)
  store i64 %r676, ptr %t677
  store i64 115, ptr %t678
  %r679 = load i64, ptr %t678
  %r680 = call i64 @rt_err(i64 %r679)
  store i64 %r680, ptr %t681
  store i64 105, ptr %t682
  %r683 = load i64, ptr %t682
  %r684 = call i64 @rt_err(i64 %r683)
  store i64 %r684, ptr %t685
  store i64 110, ptr %t686
  %r687 = load i64, ptr %t686
  %r688 = call i64 @rt_err(i64 %r687)
  store i64 %r688, ptr %t689
  store i64 103, ptr %t690
  %r691 = load i64, ptr %t690
  %r692 = call i64 @rt_err(i64 %r691)
  store i64 %r692, ptr %t693
  store i64 32, ptr %t694
  %r695 = load i64, ptr %t694
  %r696 = call i64 @rt_err(i64 %r695)
  store i64 %r696, ptr %t697
  store i64 100, ptr %t698
  %r699 = load i64, ptr %t698
  %r700 = call i64 @rt_err(i64 %r699)
  store i64 %r700, ptr %t701
  store i64 114, ptr %t702
  %r703 = load i64, ptr %t702
  %r704 = call i64 @rt_err(i64 %r703)
  store i64 %r704, ptr %t705
  store i64 111, ptr %t706
  %r707 = load i64, ptr %t706
  %r708 = call i64 @rt_err(i64 %r707)
  store i64 %r708, ptr %t709
  store i64 112, ptr %t710
  %r711 = load i64, ptr %t710
  %r712 = call i64 @rt_err(i64 %r711)
  store i64 %r712, ptr %t713
  store i64 32, ptr %t714
  %r715 = load i64, ptr %t714
  %r716 = call i64 @rt_err(i64 %r715)
  store i64 %r716, ptr %t717
  store i64 104, ptr %t718
  %r719 = load i64, ptr %t718
  %r720 = call i64 @rt_err(i64 %r719)
  store i64 %r720, ptr %t721
  store i64 111, ptr %t722
  %r723 = load i64, ptr %t722
  %r724 = call i64 @rt_err(i64 %r723)
  store i64 %r724, ptr %t725
  store i64 111, ptr %t726
  %r727 = load i64, ptr %t726
  %r728 = call i64 @rt_err(i64 %r727)
  store i64 %r728, ptr %t729
  store i64 107, ptr %t730
  %r731 = load i64, ptr %t730
  %r732 = call i64 @rt_err(i64 %r731)
  store i64 %r732, ptr %t733
  ret i64 0
}
define i64 @rt_m_copy_hook() {
entry:
  %t734 = alloca i64
  %t737 = alloca i64
  %t738 = alloca i64
  %t741 = alloca i64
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
  store i64 109, ptr %t734
  %r735 = load i64, ptr %t734
  %r736 = call i64 @rt_err(i64 %r735)
  store i64 %r736, ptr %t737
  store i64 105, ptr %t738
  %r739 = load i64, ptr %t738
  %r740 = call i64 @rt_err(i64 %r739)
  store i64 %r740, ptr %t741
  store i64 115, ptr %t742
  %r743 = load i64, ptr %t742
  %r744 = call i64 @rt_err(i64 %r743)
  store i64 %r744, ptr %t745
  store i64 115, ptr %t746
  %r747 = load i64, ptr %t746
  %r748 = call i64 @rt_err(i64 %r747)
  store i64 %r748, ptr %t749
  store i64 105, ptr %t750
  %r751 = load i64, ptr %t750
  %r752 = call i64 @rt_err(i64 %r751)
  store i64 %r752, ptr %t753
  store i64 110, ptr %t754
  %r755 = load i64, ptr %t754
  %r756 = call i64 @rt_err(i64 %r755)
  store i64 %r756, ptr %t757
  store i64 103, ptr %t758
  %r759 = load i64, ptr %t758
  %r760 = call i64 @rt_err(i64 %r759)
  store i64 %r760, ptr %t761
  store i64 32, ptr %t762
  %r763 = load i64, ptr %t762
  %r764 = call i64 @rt_err(i64 %r763)
  store i64 %r764, ptr %t765
  store i64 99, ptr %t766
  %r767 = load i64, ptr %t766
  %r768 = call i64 @rt_err(i64 %r767)
  store i64 %r768, ptr %t769
  store i64 111, ptr %t770
  %r771 = load i64, ptr %t770
  %r772 = call i64 @rt_err(i64 %r771)
  store i64 %r772, ptr %t773
  store i64 112, ptr %t774
  %r775 = load i64, ptr %t774
  %r776 = call i64 @rt_err(i64 %r775)
  store i64 %r776, ptr %t777
  store i64 121, ptr %t778
  %r779 = load i64, ptr %t778
  %r780 = call i64 @rt_err(i64 %r779)
  store i64 %r780, ptr %t781
  store i64 32, ptr %t782
  %r783 = load i64, ptr %t782
  %r784 = call i64 @rt_err(i64 %r783)
  store i64 %r784, ptr %t785
  store i64 104, ptr %t786
  %r787 = load i64, ptr %t786
  %r788 = call i64 @rt_err(i64 %r787)
  store i64 %r788, ptr %t789
  store i64 111, ptr %t790
  %r791 = load i64, ptr %t790
  %r792 = call i64 @rt_err(i64 %r791)
  store i64 %r792, ptr %t793
  store i64 111, ptr %t794
  %r795 = load i64, ptr %t794
  %r796 = call i64 @rt_err(i64 %r795)
  store i64 %r796, ptr %t797
  store i64 107, ptr %t798
  %r799 = load i64, ptr %t798
  %r800 = call i64 @rt_err(i64 %r799)
  store i64 %r800, ptr %t801
  ret i64 0
}
define i64 @rt_m_oob() {
entry:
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
  store i64 105, ptr %t802
  %r803 = load i64, ptr %t802
  %r804 = call i64 @rt_err(i64 %r803)
  store i64 %r804, ptr %t805
  store i64 110, ptr %t806
  %r807 = load i64, ptr %t806
  %r808 = call i64 @rt_err(i64 %r807)
  store i64 %r808, ptr %t809
  store i64 100, ptr %t810
  %r811 = load i64, ptr %t810
  %r812 = call i64 @rt_err(i64 %r811)
  store i64 %r812, ptr %t813
  store i64 101, ptr %t814
  %r815 = load i64, ptr %t814
  %r816 = call i64 @rt_err(i64 %r815)
  store i64 %r816, ptr %t817
  store i64 120, ptr %t818
  %r819 = load i64, ptr %t818
  %r820 = call i64 @rt_err(i64 %r819)
  store i64 %r820, ptr %t821
  store i64 32, ptr %t822
  %r823 = load i64, ptr %t822
  %r824 = call i64 @rt_err(i64 %r823)
  store i64 %r824, ptr %t825
  store i64 111, ptr %t826
  %r827 = load i64, ptr %t826
  %r828 = call i64 @rt_err(i64 %r827)
  store i64 %r828, ptr %t829
  store i64 117, ptr %t830
  %r831 = load i64, ptr %t830
  %r832 = call i64 @rt_err(i64 %r831)
  store i64 %r832, ptr %t833
  store i64 116, ptr %t834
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
  store i64 102, ptr %t846
  %r847 = load i64, ptr %t846
  %r848 = call i64 @rt_err(i64 %r847)
  store i64 %r848, ptr %t849
  store i64 32, ptr %t850
  %r851 = load i64, ptr %t850
  %r852 = call i64 @rt_err(i64 %r851)
  store i64 %r852, ptr %t853
  store i64 98, ptr %t854
  %r855 = load i64, ptr %t854
  %r856 = call i64 @rt_err(i64 %r855)
  store i64 %r856, ptr %t857
  store i64 111, ptr %t858
  %r859 = load i64, ptr %t858
  %r860 = call i64 @rt_err(i64 %r859)
  store i64 %r860, ptr %t861
  store i64 117, ptr %t862
  %r863 = load i64, ptr %t862
  %r864 = call i64 @rt_err(i64 %r863)
  store i64 %r864, ptr %t865
  store i64 110, ptr %t866
  %r867 = load i64, ptr %t866
  %r868 = call i64 @rt_err(i64 %r867)
  store i64 %r868, ptr %t869
  store i64 100, ptr %t870
  %r871 = load i64, ptr %t870
  %r872 = call i64 @rt_err(i64 %r871)
  store i64 %r872, ptr %t873
  store i64 115, ptr %t874
  %r875 = load i64, ptr %t874
  %r876 = call i64 @rt_err(i64 %r875)
  store i64 %r876, ptr %t877
  store i64 58, ptr %t878
  %r879 = load i64, ptr %t878
  %r880 = call i64 @rt_err(i64 %r879)
  store i64 %r880, ptr %t881
  store i64 32, ptr %t882
  %r883 = load i64, ptr %t882
  %r884 = call i64 @rt_err(i64 %r883)
  store i64 %r884, ptr %t885
  store i64 116, ptr %t886
  %r887 = load i64, ptr %t886
  %r888 = call i64 @rt_err(i64 %r887)
  store i64 %r888, ptr %t889
  store i64 104, ptr %t890
  %r891 = load i64, ptr %t890
  %r892 = call i64 @rt_err(i64 %r891)
  store i64 %r892, ptr %t893
  store i64 101, ptr %t894
  %r895 = load i64, ptr %t894
  %r896 = call i64 @rt_err(i64 %r895)
  store i64 %r896, ptr %t897
  store i64 32, ptr %t898
  %r899 = load i64, ptr %t898
  %r900 = call i64 @rt_err(i64 %r899)
  store i64 %r900, ptr %t901
  store i64 108, ptr %t902
  %r903 = load i64, ptr %t902
  %r904 = call i64 @rt_err(i64 %r903)
  store i64 %r904, ptr %t905
  store i64 101, ptr %t906
  %r907 = load i64, ptr %t906
  %r908 = call i64 @rt_err(i64 %r907)
  store i64 %r908, ptr %t909
  store i64 110, ptr %t910
  %r911 = load i64, ptr %t910
  %r912 = call i64 @rt_err(i64 %r911)
  store i64 %r912, ptr %t913
  store i64 103, ptr %t914
  %r915 = load i64, ptr %t914
  %r916 = call i64 @rt_err(i64 %r915)
  store i64 %r916, ptr %t917
  store i64 116, ptr %t918
  %r919 = load i64, ptr %t918
  %r920 = call i64 @rt_err(i64 %r919)
  store i64 %r920, ptr %t921
  store i64 104, ptr %t922
  %r923 = load i64, ptr %t922
  %r924 = call i64 @rt_err(i64 %r923)
  store i64 %r924, ptr %t925
  store i64 32, ptr %t926
  %r927 = load i64, ptr %t926
  %r928 = call i64 @rt_err(i64 %r927)
  store i64 %r928, ptr %t929
  store i64 105, ptr %t930
  %r931 = load i64, ptr %t930
  %r932 = call i64 @rt_err(i64 %r931)
  store i64 %r932, ptr %t933
  store i64 115, ptr %t934
  %r935 = load i64, ptr %t934
  %r936 = call i64 @rt_err(i64 %r935)
  store i64 %r936, ptr %t937
  store i64 32, ptr %t938
  %r939 = load i64, ptr %t938
  %r940 = call i64 @rt_err(i64 %r939)
  store i64 %r940, ptr %t941
  ret i64 0
}
define i64 @rt_m_vec_index() {
entry:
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
  store i64 118, ptr %t942
  %r943 = load i64, ptr %t942
  %r944 = call i64 @rt_err(i64 %r943)
  store i64 %r944, ptr %t945
  store i64 101, ptr %t946
  %r947 = load i64, ptr %t946
  %r948 = call i64 @rt_err(i64 %r947)
  store i64 %r948, ptr %t949
  store i64 99, ptr %t950
  %r951 = load i64, ptr %t950
  %r952 = call i64 @rt_err(i64 %r951)
  store i64 %r952, ptr %t953
  store i64 32, ptr %t954
  %r955 = load i64, ptr %t954
  %r956 = call i64 @rt_err(i64 %r955)
  store i64 %r956, ptr %t957
  store i64 105, ptr %t958
  %r959 = load i64, ptr %t958
  %r960 = call i64 @rt_err(i64 %r959)
  store i64 %r960, ptr %t961
  store i64 110, ptr %t962
  %r963 = load i64, ptr %t962
  %r964 = call i64 @rt_err(i64 %r963)
  store i64 %r964, ptr %t965
  store i64 100, ptr %t966
  %r967 = load i64, ptr %t966
  %r968 = call i64 @rt_err(i64 %r967)
  store i64 %r968, ptr %t969
  store i64 101, ptr %t970
  %r971 = load i64, ptr %t970
  %r972 = call i64 @rt_err(i64 %r971)
  store i64 %r972, ptr %t973
  store i64 120, ptr %t974
  %r975 = load i64, ptr %t974
  %r976 = call i64 @rt_err(i64 %r975)
  store i64 %r976, ptr %t977
  store i64 32, ptr %t978
  %r979 = load i64, ptr %t978
  %r980 = call i64 @rt_err(i64 %r979)
  store i64 %r980, ptr %t981
  store i64 111, ptr %t982
  %r983 = load i64, ptr %t982
  %r984 = call i64 @rt_err(i64 %r983)
  store i64 %r984, ptr %t985
  store i64 117, ptr %t986
  %r987 = load i64, ptr %t986
  %r988 = call i64 @rt_err(i64 %r987)
  store i64 %r988, ptr %t989
  store i64 116, ptr %t990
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
  store i64 102, ptr %t1002
  %r1003 = load i64, ptr %t1002
  %r1004 = call i64 @rt_err(i64 %r1003)
  store i64 %r1004, ptr %t1005
  store i64 32, ptr %t1006
  %r1007 = load i64, ptr %t1006
  %r1008 = call i64 @rt_err(i64 %r1007)
  store i64 %r1008, ptr %t1009
  store i64 114, ptr %t1010
  %r1011 = load i64, ptr %t1010
  %r1012 = call i64 @rt_err(i64 %r1011)
  store i64 %r1012, ptr %t1013
  store i64 97, ptr %t1014
  %r1015 = load i64, ptr %t1014
  %r1016 = call i64 @rt_err(i64 %r1015)
  store i64 %r1016, ptr %t1017
  store i64 110, ptr %t1018
  %r1019 = load i64, ptr %t1018
  %r1020 = call i64 @rt_err(i64 %r1019)
  store i64 %r1020, ptr %t1021
  store i64 103, ptr %t1022
  %r1023 = load i64, ptr %t1022
  %r1024 = call i64 @rt_err(i64 %r1023)
  store i64 %r1024, ptr %t1025
  store i64 101, ptr %t1026
  %r1027 = load i64, ptr %t1026
  %r1028 = call i64 @rt_err(i64 %r1027)
  store i64 %r1028, ptr %t1029
  ret i64 0
}
define i64 @rt_m_pop() {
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
  store i64 112, ptr %t1030
  %r1031 = load i64, ptr %t1030
  %r1032 = call i64 @rt_err(i64 %r1031)
  store i64 %r1032, ptr %t1033
  store i64 111, ptr %t1034
  %r1035 = load i64, ptr %t1034
  %r1036 = call i64 @rt_err(i64 %r1035)
  store i64 %r1036, ptr %t1037
  store i64 112, ptr %t1038
  %r1039 = load i64, ptr %t1038
  %r1040 = call i64 @rt_err(i64 %r1039)
  store i64 %r1040, ptr %t1041
  store i64 32, ptr %t1042
  %r1043 = load i64, ptr %t1042
  %r1044 = call i64 @rt_err(i64 %r1043)
  store i64 %r1044, ptr %t1045
  store i64 102, ptr %t1046
  %r1047 = load i64, ptr %t1046
  %r1048 = call i64 @rt_err(i64 %r1047)
  store i64 %r1048, ptr %t1049
  store i64 114, ptr %t1050
  %r1051 = load i64, ptr %t1050
  %r1052 = call i64 @rt_err(i64 %r1051)
  store i64 %r1052, ptr %t1053
  store i64 111, ptr %t1054
  %r1055 = load i64, ptr %t1054
  %r1056 = call i64 @rt_err(i64 %r1055)
  store i64 %r1056, ptr %t1057
  store i64 109, ptr %t1058
  %r1059 = load i64, ptr %t1058
  %r1060 = call i64 @rt_err(i64 %r1059)
  store i64 %r1060, ptr %t1061
  store i64 32, ptr %t1062
  %r1063 = load i64, ptr %t1062
  %r1064 = call i64 @rt_err(i64 %r1063)
  store i64 %r1064, ptr %t1065
  store i64 101, ptr %t1066
  %r1067 = load i64, ptr %t1066
  %r1068 = call i64 @rt_err(i64 %r1067)
  store i64 %r1068, ptr %t1069
  store i64 109, ptr %t1070
  %r1071 = load i64, ptr %t1070
  %r1072 = call i64 @rt_err(i64 %r1071)
  store i64 %r1072, ptr %t1073
  store i64 112, ptr %t1074
  %r1075 = load i64, ptr %t1074
  %r1076 = call i64 @rt_err(i64 %r1075)
  store i64 %r1076, ptr %t1077
  store i64 116, ptr %t1078
  %r1079 = load i64, ptr %t1078
  %r1080 = call i64 @rt_err(i64 %r1079)
  store i64 %r1080, ptr %t1081
  store i64 121, ptr %t1082
  %r1083 = load i64, ptr %t1082
  %r1084 = call i64 @rt_err(i64 %r1083)
  store i64 %r1084, ptr %t1085
  store i64 32, ptr %t1086
  %r1087 = load i64, ptr %t1086
  %r1088 = call i64 @rt_err(i64 %r1087)
  store i64 %r1088, ptr %t1089
  store i64 118, ptr %t1090
  %r1091 = load i64, ptr %t1090
  %r1092 = call i64 @rt_err(i64 %r1091)
  store i64 %r1092, ptr %t1093
  store i64 101, ptr %t1094
  %r1095 = load i64, ptr %t1094
  %r1096 = call i64 @rt_err(i64 %r1095)
  store i64 %r1096, ptr %t1097
  store i64 99, ptr %t1098
  %r1099 = load i64, ptr %t1098
  %r1100 = call i64 @rt_err(i64 %r1099)
  store i64 %r1100, ptr %t1101
  store i64 116, ptr %t1102
  %r1103 = load i64, ptr %t1102
  %r1104 = call i64 @rt_err(i64 %r1103)
  store i64 %r1104, ptr %t1105
  store i64 111, ptr %t1106
  %r1107 = load i64, ptr %t1106
  %r1108 = call i64 @rt_err(i64 %r1107)
  store i64 %r1108, ptr %t1109
  store i64 114, ptr %t1110
  %r1111 = load i64, ptr %t1110
  %r1112 = call i64 @rt_err(i64 %r1111)
  store i64 %r1112, ptr %t1113
  ret i64 0
}
define i64 @rt_m_slice() {
entry:
  %t1114 = alloca i64
  %t1117 = alloca i64
  %t1118 = alloca i64
  %t1121 = alloca i64
  %t1122 = alloca i64
  %t1125 = alloca i64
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
  store i64 115, ptr %t1114
  %r1115 = load i64, ptr %t1114
  %r1116 = call i64 @rt_err(i64 %r1115)
  store i64 %r1116, ptr %t1117
  store i64 108, ptr %t1118
  %r1119 = load i64, ptr %t1118
  %r1120 = call i64 @rt_err(i64 %r1119)
  store i64 %r1120, ptr %t1121
  store i64 105, ptr %t1122
  %r1123 = load i64, ptr %t1122
  %r1124 = call i64 @rt_err(i64 %r1123)
  store i64 %r1124, ptr %t1125
  store i64 99, ptr %t1126
  %r1127 = load i64, ptr %t1126
  %r1128 = call i64 @rt_err(i64 %r1127)
  store i64 %r1128, ptr %t1129
  store i64 101, ptr %t1130
  %r1131 = load i64, ptr %t1130
  %r1132 = call i64 @rt_err(i64 %r1131)
  store i64 %r1132, ptr %t1133
  store i64 32, ptr %t1134
  %r1135 = load i64, ptr %t1134
  %r1136 = call i64 @rt_err(i64 %r1135)
  store i64 %r1136, ptr %t1137
  store i64 111, ptr %t1138
  %r1139 = load i64, ptr %t1138
  %r1140 = call i64 @rt_err(i64 %r1139)
  store i64 %r1140, ptr %t1141
  store i64 117, ptr %t1142
  %r1143 = load i64, ptr %t1142
  %r1144 = call i64 @rt_err(i64 %r1143)
  store i64 %r1144, ptr %t1145
  store i64 116, ptr %t1146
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
  store i64 102, ptr %t1158
  %r1159 = load i64, ptr %t1158
  %r1160 = call i64 @rt_err(i64 %r1159)
  store i64 %r1160, ptr %t1161
  store i64 32, ptr %t1162
  %r1163 = load i64, ptr %t1162
  %r1164 = call i64 @rt_err(i64 %r1163)
  store i64 %r1164, ptr %t1165
  store i64 98, ptr %t1166
  %r1167 = load i64, ptr %t1166
  %r1168 = call i64 @rt_err(i64 %r1167)
  store i64 %r1168, ptr %t1169
  store i64 111, ptr %t1170
  %r1171 = load i64, ptr %t1170
  %r1172 = call i64 @rt_err(i64 %r1171)
  store i64 %r1172, ptr %t1173
  store i64 117, ptr %t1174
  %r1175 = load i64, ptr %t1174
  %r1176 = call i64 @rt_err(i64 %r1175)
  store i64 %r1176, ptr %t1177
  store i64 110, ptr %t1178
  %r1179 = load i64, ptr %t1178
  %r1180 = call i64 @rt_err(i64 %r1179)
  store i64 %r1180, ptr %t1181
  store i64 100, ptr %t1182
  %r1183 = load i64, ptr %t1182
  %r1184 = call i64 @rt_err(i64 %r1183)
  store i64 %r1184, ptr %t1185
  store i64 115, ptr %t1186
  %r1187 = load i64, ptr %t1186
  %r1188 = call i64 @rt_err(i64 %r1187)
  store i64 %r1188, ptr %t1189
  ret i64 0
}
define i64 @rt_m_utf8() {
entry:
  %t1190 = alloca i64
  %t1193 = alloca i64
  %t1194 = alloca i64
  %t1197 = alloca i64
  %t1198 = alloca i64
  %t1201 = alloca i64
  %t1202 = alloca i64
  %t1205 = alloca i64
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
  store i64 105, ptr %t1190
  %r1191 = load i64, ptr %t1190
  %r1192 = call i64 @rt_err(i64 %r1191)
  store i64 %r1192, ptr %t1193
  store i64 110, ptr %t1194
  %r1195 = load i64, ptr %t1194
  %r1196 = call i64 @rt_err(i64 %r1195)
  store i64 %r1196, ptr %t1197
  store i64 118, ptr %t1198
  %r1199 = load i64, ptr %t1198
  %r1200 = call i64 @rt_err(i64 %r1199)
  store i64 %r1200, ptr %t1201
  store i64 97, ptr %t1202
  %r1203 = load i64, ptr %t1202
  %r1204 = call i64 @rt_err(i64 %r1203)
  store i64 %r1204, ptr %t1205
  store i64 108, ptr %t1206
  %r1207 = load i64, ptr %t1206
  %r1208 = call i64 @rt_err(i64 %r1207)
  store i64 %r1208, ptr %t1209
  store i64 105, ptr %t1210
  %r1211 = load i64, ptr %t1210
  %r1212 = call i64 @rt_err(i64 %r1211)
  store i64 %r1212, ptr %t1213
  store i64 100, ptr %t1214
  %r1215 = load i64, ptr %t1214
  %r1216 = call i64 @rt_err(i64 %r1215)
  store i64 %r1216, ptr %t1217
  store i64 32, ptr %t1218
  %r1219 = load i64, ptr %t1218
  %r1220 = call i64 @rt_err(i64 %r1219)
  store i64 %r1220, ptr %t1221
  store i64 85, ptr %t1222
  %r1223 = load i64, ptr %t1222
  %r1224 = call i64 @rt_err(i64 %r1223)
  store i64 %r1224, ptr %t1225
  store i64 84, ptr %t1226
  %r1227 = load i64, ptr %t1226
  %r1228 = call i64 @rt_err(i64 %r1227)
  store i64 %r1228, ptr %t1229
  store i64 70, ptr %t1230
  %r1231 = load i64, ptr %t1230
  %r1232 = call i64 @rt_err(i64 %r1231)
  store i64 %r1232, ptr %t1233
  store i64 45, ptr %t1234
  %r1235 = load i64, ptr %t1234
  %r1236 = call i64 @rt_err(i64 %r1235)
  store i64 %r1236, ptr %t1237
  store i64 56, ptr %t1238
  %r1239 = load i64, ptr %t1238
  %r1240 = call i64 @rt_err(i64 %r1239)
  store i64 %r1240, ptr %t1241
  store i64 32, ptr %t1242
  %r1243 = load i64, ptr %t1242
  %r1244 = call i64 @rt_err(i64 %r1243)
  store i64 %r1244, ptr %t1245
  store i64 98, ptr %t1246
  %r1247 = load i64, ptr %t1246
  %r1248 = call i64 @rt_err(i64 %r1247)
  store i64 %r1248, ptr %t1249
  store i64 111, ptr %t1250
  %r1251 = load i64, ptr %t1250
  %r1252 = call i64 @rt_err(i64 %r1251)
  store i64 %r1252, ptr %t1253
  store i64 117, ptr %t1254
  %r1255 = load i64, ptr %t1254
  %r1256 = call i64 @rt_err(i64 %r1255)
  store i64 %r1256, ptr %t1257
  store i64 110, ptr %t1258
  %r1259 = load i64, ptr %t1258
  %r1260 = call i64 @rt_err(i64 %r1259)
  store i64 %r1260, ptr %t1261
  store i64 100, ptr %t1262
  %r1263 = load i64, ptr %t1262
  %r1264 = call i64 @rt_err(i64 %r1263)
  store i64 %r1264, ptr %t1265
  store i64 97, ptr %t1266
  %r1267 = load i64, ptr %t1266
  %r1268 = call i64 @rt_err(i64 %r1267)
  store i64 %r1268, ptr %t1269
  store i64 114, ptr %t1270
  %r1271 = load i64, ptr %t1270
  %r1272 = call i64 @rt_err(i64 %r1271)
  store i64 %r1272, ptr %t1273
  store i64 121, ptr %t1274
  %r1275 = load i64, ptr %t1274
  %r1276 = call i64 @rt_err(i64 %r1275)
  store i64 %r1276, ptr %t1277
  ret i64 0
}
define i64 @rt_m_prefix() {
entry:
  %t1278 = alloca i64
  %t1281 = alloca i64
  %t1282 = alloca i64
  %t1287 = alloca i64
  %t1294 = alloca i64
  %t1296 = alloca i64
  %t1299 = alloca i64
  %t1290 = alloca i64
  %t1301 = alloca i64
  store i64 15, ptr %t1278
  %r1279 = load i64, ptr %t1278
  %r1280 = call i64 @rt_st(i64 %r1279)
  store i64 %r1280, ptr %t1281
  store i64 0, ptr %t1282
  %r1283 = load i64, ptr %t1281
  %r1284 = load i64, ptr %t1282
  %r1285 = icmp eq i64 %r1283, %r1284
  %r1286 = zext i1 %r1285 to i64
  store i64 %r1286, ptr %t1287
  %r1288 = load i64, ptr %t1287
  %r1289 = icmp ne i64 %r1288, 0
  store i64 zeroinitializer, ptr %t1290
  br i1 %r1289, label %L1291, label %L1293
L1291:
  store i64 15, ptr %t1294
  %r1295 = load i64, ptr %t1294
  store i64 1, ptr %t1296
  %r1297 = load i64, ptr %t1296
  %r1298 = call i64 @rt_set_st(i64 %r1295,i64 %r1297)
  store i64 %r1298, ptr %t1299
  call void @tr_panic_enter()
  store i64 0, ptr %t1290
  br label %L1293
L1293:
  %r1300 = call i64 @rt_m_prefix_text()
  store i64 %r1300, ptr %t1301
  ret i64 0
}
define i64 @rt_m_prefix_text() {
entry:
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
  store i64 116, ptr %t1302
  %r1303 = load i64, ptr %t1302
  %r1304 = call i64 @rt_err(i64 %r1303)
  store i64 %r1304, ptr %t1305
  store i64 114, ptr %t1306
  %r1307 = load i64, ptr %t1306
  %r1308 = call i64 @rt_err(i64 %r1307)
  store i64 %r1308, ptr %t1309
  store i64 97, ptr %t1310
  %r1311 = load i64, ptr %t1310
  %r1312 = call i64 @rt_err(i64 %r1311)
  store i64 %r1312, ptr %t1313
  store i64 105, ptr %t1314
  %r1315 = load i64, ptr %t1314
  %r1316 = call i64 @rt_err(i64 %r1315)
  store i64 %r1316, ptr %t1317
  store i64 110, ptr %t1318
  %r1319 = load i64, ptr %t1318
  %r1320 = call i64 @rt_err(i64 %r1319)
  store i64 %r1320, ptr %t1321
  store i64 58, ptr %t1322
  %r1323 = load i64, ptr %t1322
  %r1324 = call i64 @rt_err(i64 %r1323)
  store i64 %r1324, ptr %t1325
  store i64 32, ptr %t1326
  %r1327 = load i64, ptr %t1326
  %r1328 = call i64 @rt_err(i64 %r1327)
  store i64 %r1328, ptr %t1329
  store i64 112, ptr %t1330
  %r1331 = load i64, ptr %t1330
  %r1332 = call i64 @rt_err(i64 %r1331)
  store i64 %r1332, ptr %t1333
  store i64 97, ptr %t1334
  %r1335 = load i64, ptr %t1334
  %r1336 = call i64 @rt_err(i64 %r1335)
  store i64 %r1336, ptr %t1337
  store i64 110, ptr %t1338
  %r1339 = load i64, ptr %t1338
  %r1340 = call i64 @rt_err(i64 %r1339)
  store i64 %r1340, ptr %t1341
  store i64 105, ptr %t1342
  %r1343 = load i64, ptr %t1342
  %r1344 = call i64 @rt_err(i64 %r1343)
  store i64 %r1344, ptr %t1345
  store i64 99, ptr %t1346
  %r1347 = load i64, ptr %t1346
  %r1348 = call i64 @rt_err(i64 %r1347)
  store i64 %r1348, ptr %t1349
  store i64 58, ptr %t1350
  %r1351 = load i64, ptr %t1350
  %r1352 = call i64 @rt_err(i64 %r1351)
  store i64 %r1352, ptr %t1353
  store i64 32, ptr %t1354
  %r1355 = load i64, ptr %t1354
  %r1356 = call i64 @rt_err(i64 %r1355)
  store i64 %r1356, ptr %t1357
  ret i64 0
}
define i64 @rt_m_stats_a() {
entry:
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
  store i64 116, ptr %t1358
  %r1359 = load i64, ptr %t1358
  %r1360 = call i64 @rt_err(i64 %r1359)
  store i64 %r1360, ptr %t1361
  store i64 114, ptr %t1362
  %r1363 = load i64, ptr %t1362
  %r1364 = call i64 @rt_err(i64 %r1363)
  store i64 %r1364, ptr %t1365
  store i64 97, ptr %t1366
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
  store i64 45, ptr %t1378
  %r1379 = load i64, ptr %t1378
  %r1380 = call i64 @rt_err(i64 %r1379)
  store i64 %r1380, ptr %t1381
  store i64 115, ptr %t1382
  %r1383 = load i64, ptr %t1382
  %r1384 = call i64 @rt_err(i64 %r1383)
  store i64 %r1384, ptr %t1385
  store i64 116, ptr %t1386
  %r1387 = load i64, ptr %t1386
  %r1388 = call i64 @rt_err(i64 %r1387)
  store i64 %r1388, ptr %t1389
  store i64 97, ptr %t1390
  %r1391 = load i64, ptr %t1390
  %r1392 = call i64 @rt_err(i64 %r1391)
  store i64 %r1392, ptr %t1393
  store i64 116, ptr %t1394
  %r1395 = load i64, ptr %t1394
  %r1396 = call i64 @rt_err(i64 %r1395)
  store i64 %r1396, ptr %t1397
  store i64 115, ptr %t1398
  %r1399 = load i64, ptr %t1398
  %r1400 = call i64 @rt_err(i64 %r1399)
  store i64 %r1400, ptr %t1401
  store i64 58, ptr %t1402
  %r1403 = load i64, ptr %t1402
  %r1404 = call i64 @rt_err(i64 %r1403)
  store i64 %r1404, ptr %t1405
  store i64 32, ptr %t1406
  %r1407 = load i64, ptr %t1406
  %r1408 = call i64 @rt_err(i64 %r1407)
  store i64 %r1408, ptr %t1409
  store i64 108, ptr %t1410
  %r1411 = load i64, ptr %t1410
  %r1412 = call i64 @rt_err(i64 %r1411)
  store i64 %r1412, ptr %t1413
  store i64 105, ptr %t1414
  %r1415 = load i64, ptr %t1414
  %r1416 = call i64 @rt_err(i64 %r1415)
  store i64 %r1416, ptr %t1417
  store i64 118, ptr %t1418
  %r1419 = load i64, ptr %t1418
  %r1420 = call i64 @rt_err(i64 %r1419)
  store i64 %r1420, ptr %t1421
  store i64 101, ptr %t1422
  %r1423 = load i64, ptr %t1422
  %r1424 = call i64 @rt_err(i64 %r1423)
  store i64 %r1424, ptr %t1425
  store i64 32, ptr %t1426
  %r1427 = load i64, ptr %t1426
  %r1428 = call i64 @rt_err(i64 %r1427)
  store i64 %r1428, ptr %t1429
  store i64 115, ptr %t1430
  %r1431 = load i64, ptr %t1430
  %r1432 = call i64 @rt_err(i64 %r1431)
  store i64 %r1432, ptr %t1433
  store i64 116, ptr %t1434
  %r1435 = load i64, ptr %t1434
  %r1436 = call i64 @rt_err(i64 %r1435)
  store i64 %r1436, ptr %t1437
  store i64 114, ptr %t1438
  %r1439 = load i64, ptr %t1438
  %r1440 = call i64 @rt_err(i64 %r1439)
  store i64 %r1440, ptr %t1441
  store i64 105, ptr %t1442
  %r1443 = load i64, ptr %t1442
  %r1444 = call i64 @rt_err(i64 %r1443)
  store i64 %r1444, ptr %t1445
  store i64 110, ptr %t1446
  %r1447 = load i64, ptr %t1446
  %r1448 = call i64 @rt_err(i64 %r1447)
  store i64 %r1448, ptr %t1449
  store i64 103, ptr %t1450
  %r1451 = load i64, ptr %t1450
  %r1452 = call i64 @rt_err(i64 %r1451)
  store i64 %r1452, ptr %t1453
  store i64 115, ptr %t1454
  %r1455 = load i64, ptr %t1454
  %r1456 = call i64 @rt_err(i64 %r1455)
  store i64 %r1456, ptr %t1457
  store i64 61, ptr %t1458
  %r1459 = load i64, ptr %t1458
  %r1460 = call i64 @rt_err(i64 %r1459)
  store i64 %r1460, ptr %t1461
  ret i64 0
}
define i64 @rt_m_stats_b() {
entry:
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
  store i64 32, ptr %t1462
  %r1463 = load i64, ptr %t1462
  %r1464 = call i64 @rt_err(i64 %r1463)
  store i64 %r1464, ptr %t1465
  store i64 118, ptr %t1466
  %r1467 = load i64, ptr %t1466
  %r1468 = call i64 @rt_err(i64 %r1467)
  store i64 %r1468, ptr %t1469
  store i64 101, ptr %t1470
  %r1471 = load i64, ptr %t1470
  %r1472 = call i64 @rt_err(i64 %r1471)
  store i64 %r1472, ptr %t1473
  store i64 99, ptr %t1474
  %r1475 = load i64, ptr %t1474
  %r1476 = call i64 @rt_err(i64 %r1475)
  store i64 %r1476, ptr %t1477
  store i64 115, ptr %t1478
  %r1479 = load i64, ptr %t1478
  %r1480 = call i64 @rt_err(i64 %r1479)
  store i64 %r1480, ptr %t1481
  store i64 61, ptr %t1482
  %r1483 = load i64, ptr %t1482
  %r1484 = call i64 @rt_err(i64 %r1483)
  store i64 %r1484, ptr %t1485
  ret i64 0
}
define i64 @rt_m_stats_c() {
entry:
  %t1486 = alloca i64
  %t1489 = alloca i64
  %t1490 = alloca i64
  %t1493 = alloca i64
  %t1494 = alloca i64
  %t1497 = alloca i64
  %t1498 = alloca i64
  %t1501 = alloca i64
  %t1502 = alloca i64
  %t1505 = alloca i64
  %t1506 = alloca i64
  %t1509 = alloca i64
  %t1510 = alloca i64
  %t1513 = alloca i64
  store i64 32, ptr %t1486
  %r1487 = load i64, ptr %t1486
  %r1488 = call i64 @rt_err(i64 %r1487)
  store i64 %r1488, ptr %t1489
  store i64 98, ptr %t1490
  %r1491 = load i64, ptr %t1490
  %r1492 = call i64 @rt_err(i64 %r1491)
  store i64 %r1492, ptr %t1493
  store i64 111, ptr %t1494
  %r1495 = load i64, ptr %t1494
  %r1496 = call i64 @rt_err(i64 %r1495)
  store i64 %r1496, ptr %t1497
  store i64 120, ptr %t1498
  %r1499 = load i64, ptr %t1498
  %r1500 = call i64 @rt_err(i64 %r1499)
  store i64 %r1500, ptr %t1501
  store i64 101, ptr %t1502
  %r1503 = load i64, ptr %t1502
  %r1504 = call i64 @rt_err(i64 %r1503)
  store i64 %r1504, ptr %t1505
  store i64 115, ptr %t1506
  %r1507 = load i64, ptr %t1506
  %r1508 = call i64 @rt_err(i64 %r1507)
  store i64 %r1508, ptr %t1509
  store i64 61, ptr %t1510
  %r1511 = load i64, ptr %t1510
  %r1512 = call i64 @rt_err(i64 %r1511)
  store i64 %r1512, ptr %t1513
  ret i64 0
}
define i64 @rt_m_stats_d() {
entry:
  %t1514 = alloca i64
  %t1517 = alloca i64
  %t1518 = alloca i64
  %t1521 = alloca i64
  %t1522 = alloca i64
  %t1525 = alloca i64
  %t1526 = alloca i64
  %t1529 = alloca i64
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
  store i64 32, ptr %t1514
  %r1515 = load i64, ptr %t1514
  %r1516 = call i64 @rt_err(i64 %r1515)
  store i64 %r1516, ptr %t1517
  store i64 104, ptr %t1518
  %r1519 = load i64, ptr %t1518
  %r1520 = call i64 @rt_err(i64 %r1519)
  store i64 %r1520, ptr %t1521
  store i64 105, ptr %t1522
  %r1523 = load i64, ptr %t1522
  %r1524 = call i64 @rt_err(i64 %r1523)
  store i64 %r1524, ptr %t1525
  store i64 103, ptr %t1526
  %r1527 = load i64, ptr %t1526
  %r1528 = call i64 @rt_err(i64 %r1527)
  store i64 %r1528, ptr %t1529
  store i64 104, ptr %t1530
  %r1531 = load i64, ptr %t1530
  %r1532 = call i64 @rt_err(i64 %r1531)
  store i64 %r1532, ptr %t1533
  store i64 32, ptr %t1534
  %r1535 = load i64, ptr %t1534
  %r1536 = call i64 @rt_err(i64 %r1535)
  store i64 %r1536, ptr %t1537
  store i64 115, ptr %t1538
  %r1539 = load i64, ptr %t1538
  %r1540 = call i64 @rt_err(i64 %r1539)
  store i64 %r1540, ptr %t1541
  store i64 116, ptr %t1542
  %r1543 = load i64, ptr %t1542
  %r1544 = call i64 @rt_err(i64 %r1543)
  store i64 %r1544, ptr %t1545
  store i64 114, ptr %t1546
  %r1547 = load i64, ptr %t1546
  %r1548 = call i64 @rt_err(i64 %r1547)
  store i64 %r1548, ptr %t1549
  store i64 105, ptr %t1550
  %r1551 = load i64, ptr %t1550
  %r1552 = call i64 @rt_err(i64 %r1551)
  store i64 %r1552, ptr %t1553
  store i64 110, ptr %t1554
  %r1555 = load i64, ptr %t1554
  %r1556 = call i64 @rt_err(i64 %r1555)
  store i64 %r1556, ptr %t1557
  store i64 103, ptr %t1558
  %r1559 = load i64, ptr %t1558
  %r1560 = call i64 @rt_err(i64 %r1559)
  store i64 %r1560, ptr %t1561
  store i64 115, ptr %t1562
  %r1563 = load i64, ptr %t1562
  %r1564 = call i64 @rt_err(i64 %r1563)
  store i64 %r1564, ptr %t1565
  store i64 61, ptr %t1566
  %r1567 = load i64, ptr %t1566
  %r1568 = call i64 @rt_err(i64 %r1567)
  store i64 %r1568, ptr %t1569
  ret i64 0
}
define i64 @rt_err_cstr(i64 %a52) {
entry:
  %t1570 = alloca i64
  %t1572 = alloca i64
  %t1574 = alloca i64
  %t1578 = alloca i64
  %t1581 = alloca i64
  %t1583 = alloca i64
  %t1585 = alloca i64
  %t1586 = alloca i64
  %t1591 = alloca i64
  %t1594 = alloca i64
  %t1600 = alloca i64
  %t1603 = alloca i64
  %t1604 = alloca i64
  %t1608 = alloca i64
  store i64 %a52, ptr %t1570
  %r1571 = load i64, ptr %t1570
  store i64 %r1571, ptr %t1572
  %r1573 = load i64, ptr %t1572
  store i64 %r1573, ptr %t1574
  br label %L1575
L1575:
  %r1577 = load i64, ptr %t1574
  store i64 %r1577, ptr %t1578
  %r1579 = load i64, ptr %t1578
  %r1580 = call i64 @rt_peek8(i64 %r1579)
  store i64 %r1580, ptr %t1581
  %r1582 = load i64, ptr %t1581
  store i64 %r1582, ptr %t1583
  %r1584 = load i64, ptr %t1583
  store i64 %r1584, ptr %t1585
  store i64 0, ptr %t1586
  %r1587 = load i64, ptr %t1585
  %r1588 = load i64, ptr %t1586
  %r1589 = icmp eq i64 %r1587, %r1588
  %r1590 = zext i1 %r1589 to i64
  store i64 %r1590, ptr %t1591
  %r1592 = load i64, ptr %t1591
  %r1593 = icmp ne i64 %r1592, 0
  store i64 zeroinitializer, ptr %t1594
  br i1 %r1593, label %L1595, label %L1597
L1595:
  br label %L1576
L1598:
  store i64 0, ptr %t1594
  br label %L1597
L1597:
  %r1599 = load i64, ptr %t1583
  store i64 %r1599, ptr %t1600
  %r1601 = load i64, ptr %t1600
  %r1602 = call i64 @rt_err(i64 %r1601)
  store i64 %r1602, ptr %t1603
  store i64 1, ptr %t1604
  %r1605 = load i64, ptr %t1574
  %r1606 = load i64, ptr %t1604
  %r1607 = call i64 @rt_wadd(i64 %r1605, i64 %r1606, i64 7)
  store i64 %r1607, ptr %t1608
  %r1609 = load i64, ptr %t1608
  store i64 %r1609, ptr %t1574
  br label %L1575
L1576:
  ret i64 0
}
define i64 @rt_err_int(i64 %a53) {
entry:
  %t1610 = alloca i64
  %t1612 = alloca i64
  %t1613 = alloca i64
  %t1618 = alloca i64
  %t1625 = alloca i64
  %t1628 = alloca i64
  %t1630 = alloca i64
  %t1631 = alloca i64
  %t1636 = alloca i64
  %t1644 = alloca i64
  %t1645 = alloca i64
  %t1649 = alloca i64
  %t1652 = alloca i64
  %t1639 = alloca i64
  %t1653 = alloca i64
  %t1655 = alloca i64
  %t1656 = alloca i64
  %t1660 = alloca i64
  %t1664 = alloca i64
  %t1667 = alloca i64
  %t1621 = alloca i64
  %t1670 = alloca i64
  %t1671 = alloca i64
  %t1676 = alloca i64
  %t1684 = alloca i64
  %t1685 = alloca i64
  %t1689 = alloca i64
  %t1692 = alloca i64
  %t1679 = alloca i64
  %t1693 = alloca i64
  %t1695 = alloca i64
  %t1696 = alloca i64
  %t1700 = alloca i64
  %t1704 = alloca i64
  %t1707 = alloca i64
  store i64 %a53, ptr %t1610
  %r1611 = load i64, ptr %t1610
  store i64 %r1611, ptr %t1612
  store i64 0, ptr %t1613
  %r1614 = load i64, ptr %t1612
  %r1615 = load i64, ptr %t1613
  %r1616 = icmp slt i64 %r1614, %r1615
  %r1617 = zext i1 %r1616 to i64
  store i64 %r1617, ptr %t1618
  %r1619 = load i64, ptr %t1618
  %r1620 = icmp ne i64 %r1619, 0
  store i64 zeroinitializer, ptr %t1621
  br i1 %r1620, label %L1622, label %L1624
L1622:
  store i64 45, ptr %t1625
  %r1626 = load i64, ptr %t1625
  %r1627 = call i64 @rt_err(i64 %r1626)
  store i64 %r1627, ptr %t1628
  %r1629 = load i64, ptr %t1610
  store i64 %r1629, ptr %t1630
  store i64 -10, ptr %t1631
  %r1632 = load i64, ptr %t1630
  %r1633 = load i64, ptr %t1631
  %r1634 = icmp sle i64 %r1632, %r1633
  %r1635 = zext i1 %r1634 to i64
  store i64 %r1635, ptr %t1636
  %r1637 = load i64, ptr %t1636
  %r1638 = icmp ne i64 %r1637, 0
  store i64 zeroinitializer, ptr %t1639
  br i1 %r1638, label %L1640, label %L1642
L1640:
  %r1643 = load i64, ptr %t1610
  store i64 %r1643, ptr %t1644
  store i64 10, ptr %t1645
  %r1646 = load i64, ptr %t1644
  %r1647 = load i64, ptr %t1645
  %r1648 = call i64 @rt_wquotient(i64 %r1646, i64 %r1647, i64 7)
  store i64 %r1648, ptr %t1649
  %r1650 = load i64, ptr %t1649
  %r1651 = call i64 @rt_err_digits_neg(i64 %r1650)
  store i64 %r1651, ptr %t1652
  store i64 0, ptr %t1639
  br label %L1642
L1642:
  store i64 48, ptr %t1653
  %r1654 = load i64, ptr %t1610
  store i64 %r1654, ptr %t1655
  store i64 10, ptr %t1656
  %r1657 = load i64, ptr %t1655
  %r1658 = load i64, ptr %t1656
  %r1659 = call i64 @rt_wremainder(i64 %r1657, i64 %r1658, i64 7)
  store i64 %r1659, ptr %t1660
  %r1661 = load i64, ptr %t1653
  %r1662 = load i64, ptr %t1660
  %r1663 = call i64 @rt_wsub(i64 %r1661, i64 %r1662, i64 7)
  store i64 %r1663, ptr %t1664
  %r1665 = load i64, ptr %t1664
  %r1666 = call i64 @rt_err(i64 %r1665)
  store i64 %r1666, ptr %t1667
  ret i64 0
L1668:
  store i64 0, ptr %t1621
  br label %L1624
L1624:
  %r1669 = load i64, ptr %t1610
  store i64 %r1669, ptr %t1670
  store i64 10, ptr %t1671
  %r1672 = load i64, ptr %t1670
  %r1673 = load i64, ptr %t1671
  %r1674 = icmp sge i64 %r1672, %r1673
  %r1675 = zext i1 %r1674 to i64
  store i64 %r1675, ptr %t1676
  %r1677 = load i64, ptr %t1676
  %r1678 = icmp ne i64 %r1677, 0
  store i64 zeroinitializer, ptr %t1679
  br i1 %r1678, label %L1680, label %L1682
L1680:
  %r1683 = load i64, ptr %t1610
  store i64 %r1683, ptr %t1684
  store i64 10, ptr %t1685
  %r1686 = load i64, ptr %t1684
  %r1687 = load i64, ptr %t1685
  %r1688 = call i64 @rt_wquotient(i64 %r1686, i64 %r1687, i64 7)
  store i64 %r1688, ptr %t1689
  %r1690 = load i64, ptr %t1689
  %r1691 = call i64 @rt_err_int(i64 %r1690)
  store i64 %r1691, ptr %t1692
  store i64 0, ptr %t1679
  br label %L1682
L1682:
  store i64 48, ptr %t1693
  %r1694 = load i64, ptr %t1610
  store i64 %r1694, ptr %t1695
  store i64 10, ptr %t1696
  %r1697 = load i64, ptr %t1695
  %r1698 = load i64, ptr %t1696
  %r1699 = call i64 @rt_wremainder(i64 %r1697, i64 %r1698, i64 7)
  store i64 %r1699, ptr %t1700
  %r1701 = load i64, ptr %t1693
  %r1702 = load i64, ptr %t1700
  %r1703 = call i64 @rt_wadd(i64 %r1701, i64 %r1702, i64 7)
  store i64 %r1703, ptr %t1704
  %r1705 = load i64, ptr %t1704
  %r1706 = call i64 @rt_err(i64 %r1705)
  store i64 %r1706, ptr %t1707
  ret i64 0
}
define i64 @rt_err_digits_neg(i64 %a54) {
entry:
  %t1708 = alloca i64
  %t1710 = alloca i64
  %t1711 = alloca i64
  %t1716 = alloca i64
  %t1724 = alloca i64
  %t1725 = alloca i64
  %t1729 = alloca i64
  %t1732 = alloca i64
  %t1719 = alloca i64
  %t1733 = alloca i64
  %t1735 = alloca i64
  %t1736 = alloca i64
  %t1740 = alloca i64
  %t1744 = alloca i64
  %t1747 = alloca i64
  store i64 %a54, ptr %t1708
  %r1709 = load i64, ptr %t1708
  store i64 %r1709, ptr %t1710
  store i64 -10, ptr %t1711
  %r1712 = load i64, ptr %t1710
  %r1713 = load i64, ptr %t1711
  %r1714 = icmp sle i64 %r1712, %r1713
  %r1715 = zext i1 %r1714 to i64
  store i64 %r1715, ptr %t1716
  %r1717 = load i64, ptr %t1716
  %r1718 = icmp ne i64 %r1717, 0
  store i64 zeroinitializer, ptr %t1719
  br i1 %r1718, label %L1720, label %L1722
L1720:
  %r1723 = load i64, ptr %t1708
  store i64 %r1723, ptr %t1724
  store i64 10, ptr %t1725
  %r1726 = load i64, ptr %t1724
  %r1727 = load i64, ptr %t1725
  %r1728 = call i64 @rt_wquotient(i64 %r1726, i64 %r1727, i64 7)
  store i64 %r1728, ptr %t1729
  %r1730 = load i64, ptr %t1729
  %r1731 = call i64 @rt_err_digits_neg(i64 %r1730)
  store i64 %r1731, ptr %t1732
  store i64 0, ptr %t1719
  br label %L1722
L1722:
  store i64 48, ptr %t1733
  %r1734 = load i64, ptr %t1708
  store i64 %r1734, ptr %t1735
  store i64 10, ptr %t1736
  %r1737 = load i64, ptr %t1735
  %r1738 = load i64, ptr %t1736
  %r1739 = call i64 @rt_wremainder(i64 %r1737, i64 %r1738, i64 7)
  store i64 %r1739, ptr %t1740
  %r1741 = load i64, ptr %t1733
  %r1742 = load i64, ptr %t1740
  %r1743 = call i64 @rt_wsub(i64 %r1741, i64 %r1742, i64 7)
  store i64 %r1743, ptr %t1744
  %r1745 = load i64, ptr %t1744
  %r1746 = call i64 @rt_err(i64 %r1745)
  store i64 %r1746, ptr %t1747
  ret i64 0
}
define i64 @rt_die() {
entry:
  %t1748 = alloca i64
  %t1751 = alloca i64
  %t1752 = alloca i64
  %t1755 = alloca i64
  %t1756 = alloca i64
  store i64 10, ptr %t1748
  %r1749 = load i64, ptr %t1748
  %r1750 = call i64 @rt_err(i64 %r1749)
  store i64 %r1750, ptr %t1751
  store i64 101, ptr %t1752
  %r1753 = load i64, ptr %t1752
  %r1754 = call i64 @rt_quit(i64 %r1753)
  store i64 %r1754, ptr %t1755
  store i64 0, ptr %t1756
  %r1757 = load i64, ptr %t1756
  ret i64 %r1757
}
define i64 @rt_panic_train(i64 %a55) {
entry:
  %t1758 = alloca i64
  %t1760 = alloca i64
  %t1762 = alloca i64
  %t1765 = alloca i64
  %t1767 = alloca i64
  store i64 %a55, ptr %t1758
  %r1759 = call i64 @rt_m_prefix()
  store i64 %r1759, ptr %t1760
  %r1761 = load i64, ptr %t1758
  store i64 %r1761, ptr %t1762
  %r1763 = load i64, ptr %t1762
  %r1764 = call i64 @rt_err_cstr(i64 %r1763)
  store i64 %r1764, ptr %t1765
  %r1766 = call i64 @rt_die()
  store i64 %r1766, ptr %t1767
  %r1768 = load i64, ptr %t1767
  ret i64 %r1768
}
define i64 @rt_demand(i64 %a56,i64 %a57) {
entry:
  %t1769 = alloca i64
  %t1770 = alloca i64
  %t1772 = alloca i64
  %t1773 = alloca i64
  %t1778 = alloca i64
  %t1785 = alloca i64
  %t1781 = alloca i64
  %t1789 = alloca i64
  %t1792 = alloca i64
  store i64 %a56, ptr %t1769
  store i64 %a57, ptr %t1770
  %r1771 = load i64, ptr %t1769
  store i64 %r1771, ptr %t1772
  store i64 0, ptr %t1773
  %r1774 = load i64, ptr %t1772
  %r1775 = load i64, ptr %t1773
  %r1776 = icmp ne i64 %r1774, %r1775
  %r1777 = zext i1 %r1776 to i64
  store i64 %r1777, ptr %t1778
  %r1779 = load i64, ptr %t1778
  %r1780 = icmp ne i64 %r1779, 0
  store i64 zeroinitializer, ptr %t1781
  br i1 %r1780, label %L1782, label %L1784
L1782:
  store i64 0, ptr %t1785
  %r1786 = load i64, ptr %t1785
  ret i64 %r1786
L1787:
  store i64 0, ptr %t1781
  br label %L1784
L1784:
  %r1788 = load i64, ptr %t1770
  store i64 %r1788, ptr %t1789
  %r1790 = load i64, ptr %t1789
  %r1791 = call i64 @rt_panic_train(i64 %r1790)
  store i64 %r1791, ptr %t1792
  %r1793 = load i64, ptr %t1792
  ret i64 %r1793
}
define i64 @rt_sv_fail() {
entry:
  %t1795 = alloca i64
  %t1797 = alloca i64
  %t1799 = alloca i64
  %r1794 = call i64 @rt_m_prefix()
  store i64 %r1794, ptr %t1795
  %r1796 = call i64 @rt_m_alloc()
  store i64 %r1796, ptr %t1797
  %r1798 = call i64 @rt_die()
  store i64 %r1798, ptr %t1799
  %r1800 = load i64, ptr %t1799
  ret i64 %r1800
}
define i64 @rt_max_word() {
entry:
  %t1801 = alloca i64
  store i64 9223372036854775807, ptr %t1801
  %r1802 = load i64, ptr %t1801
  ret i64 %r1802
}
define i64 @rt_grown_cap(i64 %a58,i64 %a59,i64 %a60) {
entry:
  %t1803 = alloca i64
  %t1804 = alloca i64
  %t1805 = alloca i64
  %t1807 = alloca i64
  %t1809 = alloca i64
  %t1811 = alloca i64
  %t1813 = alloca i64
  %t1818 = alloca i64
  %t1826 = alloca i64
  %t1821 = alloca i64
  %t1832 = alloca i64
  %t1834 = alloca i64
  %t1839 = alloca i64
  %t1843 = alloca i64
  %t1845 = alloca i64
  %t1846 = alloca i64
  %t1850 = alloca i64
  %t1855 = alloca i64
  %t1863 = alloca i64
  %t1858 = alloca i64
  %t1864 = alloca i64
  %t1868 = alloca i64
  %t1871 = alloca i64
  store i64 %a58, ptr %t1803
  store i64 %a59, ptr %t1804
  store i64 %a60, ptr %t1805
  %r1806 = load i64, ptr %t1803
  store i64 %r1806, ptr %t1807
  %r1808 = load i64, ptr %t1807
  store i64 %r1808, ptr %t1809
  %r1810 = load i64, ptr %t1809
  store i64 %r1810, ptr %t1811
  %r1812 = load i64, ptr %t1805
  store i64 %r1812, ptr %t1813
  %r1814 = load i64, ptr %t1811
  %r1815 = load i64, ptr %t1813
  %r1816 = icmp slt i64 %r1814, %r1815
  %r1817 = zext i1 %r1816 to i64
  store i64 %r1817, ptr %t1818
  %r1819 = load i64, ptr %t1818
  %r1820 = icmp ne i64 %r1819, 0
  store i64 zeroinitializer, ptr %t1821
  br i1 %r1820, label %L1822, label %L1824
L1822:
  %r1825 = load i64, ptr %t1805
  store i64 %r1825, ptr %t1826
  %r1827 = load i64, ptr %t1826
  store i64 %r1827, ptr %t1809
  store i64 0, ptr %t1821
  br label %L1824
L1824:
  br label %L1828
L1828:
  %r1831 = load i64, ptr %t1809
  store i64 %r1831, ptr %t1832
  %r1833 = load i64, ptr %t1804
  store i64 %r1833, ptr %t1834
  %r1835 = load i64, ptr %t1832
  %r1836 = load i64, ptr %t1834
  %r1837 = icmp slt i64 %r1835, %r1836
  %r1838 = zext i1 %r1837 to i64
  store i64 %r1838, ptr %t1839
  %r1840 = load i64, ptr %t1839
  %r1841 = icmp ne i64 %r1840, 0
  br i1 %r1841, label %L1829, label %L1830
L1829:
  %r1842 = load i64, ptr %t1809
  store i64 %r1842, ptr %t1843
  %r1844 = call i64 @rt_max_word()
  store i64 %r1844, ptr %t1845
  store i64 2, ptr %t1846
  %r1847 = load i64, ptr %t1845
  %r1848 = load i64, ptr %t1846
  %r1849 = call i64 @rt_wquotient(i64 %r1847, i64 %r1848, i64 7)
  store i64 %r1849, ptr %t1850
  %r1851 = load i64, ptr %t1843
  %r1852 = load i64, ptr %t1850
  %r1853 = icmp sgt i64 %r1851, %r1852
  %r1854 = zext i1 %r1853 to i64
  store i64 %r1854, ptr %t1855
  %r1856 = load i64, ptr %t1855
  %r1857 = icmp ne i64 %r1856, 0
  store i64 zeroinitializer, ptr %t1858
  br i1 %r1857, label %L1859, label %L1861
L1859:
  %r1862 = call i64 @rt_sv_fail()
  store i64 %r1862, ptr %t1863
  store i64 0, ptr %t1858
  br label %L1861
L1861:
  store i64 2, ptr %t1864
  %r1865 = load i64, ptr %t1809
  %r1866 = load i64, ptr %t1864
  %r1867 = call i64 @rt_wmul(i64 %r1865, i64 %r1866, i64 7)
  store i64 %r1867, ptr %t1868
  %r1869 = load i64, ptr %t1868
  store i64 %r1869, ptr %t1809
  br label %L1828
L1830:
  %r1870 = load i64, ptr %t1809
  store i64 %r1870, ptr %t1871
  %r1872 = load i64, ptr %t1871
  ret i64 %r1872
}
define i64 @rt_resize(i64 %a61,i64 %a62) {
entry:
  %t1873 = alloca i64
  %t1874 = alloca i64
  %t1876 = alloca i64
  %t1879 = alloca i64
  %t1884 = alloca i64
  %t1886 = alloca i64
  %t1888 = alloca i64
  %t1889 = alloca i64
  %t1894 = alloca i64
  %t1902 = alloca i64
  %t1897 = alloca i64
  %t1904 = alloca i64
  store i64 %a61, ptr %t1873
  store i64 %a62, ptr %t1874
  %r1875 = load i64, ptr %t1873
  store i64 %r1875, ptr %t1876
  %r1877 = load i64, ptr %t1876
  %r1878 = load i64, ptr %t1874
  store i64 %r1878, ptr %t1879
  %r1880 = load i64, ptr %t1879
  %r1881 = load i64, ptr %t1876
  %r1882 = load i64, ptr %t1879
  %r1883 = call i64 @realloc(i64 %r1881, i64 %r1882)
  store i64 %r1883, ptr %t1884
  %r1885 = load i64, ptr %t1884
  store i64 %r1885, ptr %t1886
  %r1887 = load i64, ptr %t1886
  store i64 %r1887, ptr %t1888
  store i64 0, ptr %t1889
  %r1890 = load i64, ptr %t1888
  %r1891 = load i64, ptr %t1889
  %r1892 = icmp eq i64 %r1890, %r1891
  %r1893 = zext i1 %r1892 to i64
  store i64 %r1893, ptr %t1894
  %r1895 = load i64, ptr %t1894
  %r1896 = icmp ne i64 %r1895, 0
  store i64 zeroinitializer, ptr %t1897
  br i1 %r1896, label %L1898, label %L1900
L1898:
  %r1901 = call i64 @rt_sv_fail()
  store i64 %r1901, ptr %t1902
  store i64 0, ptr %t1897
  br label %L1900
L1900:
  %r1903 = load i64, ptr %t1886
  store i64 %r1903, ptr %t1904
  %r1905 = load i64, ptr %t1904
  ret i64 %r1905
}
define i64 @rt_s_slot(i64 %a63) {
entry:
  %t1906 = alloca i64
  %t1907 = alloca i64
  %t1910 = alloca i64
  %t1912 = alloca i64
  %t1913 = alloca i64
  %t1917 = alloca i64
  %t1921 = alloca i64
  store i64 %a63, ptr %t1906
  store i64 0, ptr %t1907
  %r1908 = load i64, ptr %t1907
  %r1909 = call i64 @rt_st(i64 %r1908)
  store i64 %r1909, ptr %t1910
  %r1911 = load i64, ptr %t1906
  store i64 %r1911, ptr %t1912
  store i64 24, ptr %t1913
  %r1914 = load i64, ptr %t1912
  %r1915 = load i64, ptr %t1913
  %r1916 = call i64 @rt_wmul(i64 %r1914, i64 %r1915, i64 7)
  store i64 %r1916, ptr %t1917
  %r1918 = load i64, ptr %t1910
  %r1919 = load i64, ptr %t1917
  %r1920 = call i64 @rt_wadd(i64 %r1918, i64 %r1919, i64 7)
  store i64 %r1920, ptr %t1921
  %r1922 = load i64, ptr %t1921
  ret i64 %r1922
}
define i64 @rt_sv_handle() {
entry:
  %t1923 = alloca i64
  %t1925 = alloca i64
  %t1928 = alloca i64
  %t1929 = alloca i64
  %t1933 = alloca i64
  %t1936 = alloca i64
  %t1937 = alloca i64
  %t1940 = alloca i64
  %t1941 = alloca i64
  %t1945 = alloca i64
  %t1947 = alloca i64
  %t1949 = alloca i64
  %t1950 = alloca i64
  %t1955 = alloca i64
  %t1963 = alloca i64
  %t1966 = alloca i64
  %t1968 = alloca i64
  %t1969 = alloca i64
  %t1972 = alloca i64
  %t1975 = alloca i64
  %t1976 = alloca i64
  %t1980 = alloca i64
  %t1983 = alloca i64
  %t1985 = alloca i64
  %t1987 = alloca i64
  %t1990 = alloca i64
  %t1992 = alloca i64
  %t1993 = alloca i64
  %t1997 = alloca i64
  %t1999 = alloca i64
  %t2002 = alloca i64
  %t2004 = alloca i64
  %t2005 = alloca i64
  %t2009 = alloca i64
  %t2011 = alloca i64
  %t2014 = alloca i64
  %t2016 = alloca i64
  %t1958 = alloca i64
  %t2019 = alloca i64
  %t2022 = alloca i64
  %t2023 = alloca i64
  %t2026 = alloca i64
  %t2031 = alloca i64
  %t2038 = alloca i64
  %t2041 = alloca i64
  %t2042 = alloca i64
  %t2046 = alloca i64
  %t2048 = alloca i64
  %t2049 = alloca i64
  %t2052 = alloca i64
  %t2053 = alloca i64
  %t2058 = alloca i64
  %t2065 = alloca i64
  %t2061 = alloca i64
  %t2068 = alloca i64
  %t2070 = alloca i64
  %t2071 = alloca i64
  %t2075 = alloca i64
  %t2080 = alloca i64
  %t2088 = alloca i64
  %t2083 = alloca i64
  %t2089 = alloca i64
  %t2091 = alloca i64
  %t2094 = alloca i64
  %t2097 = alloca i64
  %t2098 = alloca i64
  %t2102 = alloca i64
  %t2105 = alloca i64
  %t2108 = alloca i64
  %t2109 = alloca i64
  %t2112 = alloca i64
  %t2115 = alloca i64
  %t2034 = alloca i64
  %t2116 = alloca i64
  %t2119 = alloca i64
  %t2121 = alloca i64
  %t2123 = alloca i64
  %t2126 = alloca i64
  %t2128 = alloca i64
  %t2130 = alloca i64
  %t2132 = alloca i64
  %t2135 = alloca i64
  %t2137 = alloca i64
  %t2138 = alloca i64
  %t2142 = alloca i64
  %t2144 = alloca i64
  %t2147 = alloca i64
  %t2149 = alloca i64
  %t2150 = alloca i64
  %t2154 = alloca i64
  %t2156 = alloca i64
  %t2159 = alloca i64
  %t2160 = alloca i64
  %t2163 = alloca i64
  %t2164 = alloca i64
  %t2168 = alloca i64
  %t2171 = alloca i64
  %t2173 = alloca i64
  store i64 4, ptr %t1923
  %r1924 = load i64, ptr %t1923
  store i64 4, ptr %t1925
  %r1926 = load i64, ptr %t1925
  %r1927 = call i64 @rt_st(i64 %r1926)
  store i64 %r1927, ptr %t1928
  store i64 1, ptr %t1929
  %r1930 = load i64, ptr %t1928
  %r1931 = load i64, ptr %t1929
  %r1932 = call i64 @rt_wadd(i64 %r1930, i64 %r1931, i64 7)
  store i64 %r1932, ptr %t1933
  %r1934 = load i64, ptr %t1933
  %r1935 = call i64 @rt_set_st(i64 %r1924,i64 %r1934)
  store i64 %r1935, ptr %t1936
  store i64 3, ptr %t1937
  %r1938 = load i64, ptr %t1937
  %r1939 = call i64 @rt_st(i64 %r1938)
  store i64 %r1939, ptr %t1940
  store i64 1, ptr %t1941
  %r1942 = load i64, ptr %t1940
  %r1943 = load i64, ptr %t1941
  %r1944 = call i64 @rt_wsub(i64 %r1942, i64 %r1943, i64 7)
  store i64 %r1944, ptr %t1945
  %r1946 = load i64, ptr %t1945
  store i64 %r1946, ptr %t1947
  %r1948 = load i64, ptr %t1947
  store i64 %r1948, ptr %t1949
  store i64 0, ptr %t1950
  %r1951 = load i64, ptr %t1949
  %r1952 = load i64, ptr %t1950
  %r1953 = icmp sge i64 %r1951, %r1952
  %r1954 = zext i1 %r1953 to i64
  store i64 %r1954, ptr %t1955
  %r1956 = load i64, ptr %t1955
  %r1957 = icmp ne i64 %r1956, 0
  store i64 zeroinitializer, ptr %t1958
  br i1 %r1957, label %L1959, label %L1961
L1959:
  %r1962 = load i64, ptr %t1947
  store i64 %r1962, ptr %t1963
  %r1964 = load i64, ptr %t1963
  %r1965 = call i64 @rt_s_slot(i64 %r1964)
  store i64 %r1965, ptr %t1966
  %r1967 = load i64, ptr %t1966
  store i64 %r1967, ptr %t1968
  store i64 3, ptr %t1969
  %r1970 = load i64, ptr %t1969
  %r1971 = load i64, ptr %t1968
  store i64 %r1971, ptr %t1972
  %r1973 = load i64, ptr %t1972
  %r1974 = call i64 @rt_peek(i64 %r1973)
  store i64 %r1974, ptr %t1975
  store i64 1, ptr %t1976
  %r1977 = load i64, ptr %t1975
  %r1978 = load i64, ptr %t1976
  %r1979 = call i64 @rt_wadd(i64 %r1977, i64 %r1978, i64 7)
  store i64 %r1979, ptr %t1980
  %r1981 = load i64, ptr %t1980
  %r1982 = call i64 @rt_set_st(i64 %r1970,i64 %r1981)
  store i64 %r1982, ptr %t1983
  %r1984 = load i64, ptr %t1968
  store i64 %r1984, ptr %t1985
  %r1986 = load i64, ptr %t1985
  store i64 0, ptr %t1987
  %r1988 = load i64, ptr %t1987
  %r1989 = call i64 @rt_poke(i64 %r1986,i64 %r1988)
  store i64 %r1989, ptr %t1990
  %r1991 = load i64, ptr %t1968
  store i64 %r1991, ptr %t1992
  store i64 8, ptr %t1993
  %r1994 = load i64, ptr %t1992
  %r1995 = load i64, ptr %t1993
  %r1996 = call i64 @rt_wadd(i64 %r1994, i64 %r1995, i64 7)
  store i64 %r1996, ptr %t1997
  %r1998 = load i64, ptr %t1997
  store i64 0, ptr %t1999
  %r2000 = load i64, ptr %t1999
  %r2001 = call i64 @rt_poke(i64 %r1998,i64 %r2000)
  store i64 %r2001, ptr %t2002
  %r2003 = load i64, ptr %t1968
  store i64 %r2003, ptr %t2004
  store i64 16, ptr %t2005
  %r2006 = load i64, ptr %t2004
  %r2007 = load i64, ptr %t2005
  %r2008 = call i64 @rt_wadd(i64 %r2006, i64 %r2007, i64 7)
  store i64 %r2008, ptr %t2009
  %r2010 = load i64, ptr %t2009
  store i64 0, ptr %t2011
  %r2012 = load i64, ptr %t2011
  %r2013 = call i64 @rt_poke(i64 %r2010,i64 %r2012)
  store i64 %r2013, ptr %t2014
  %r2015 = load i64, ptr %t1947
  store i64 %r2015, ptr %t2016
  %r2017 = load i64, ptr %t2016
  ret i64 %r2017
L2018:
  store i64 0, ptr %t1958
  br label %L1961
L1961:
  store i64 1, ptr %t2019
  %r2020 = load i64, ptr %t2019
  %r2021 = call i64 @rt_st(i64 %r2020)
  store i64 %r2021, ptr %t2022
  store i64 2, ptr %t2023
  %r2024 = load i64, ptr %t2023
  %r2025 = call i64 @rt_st(i64 %r2024)
  store i64 %r2025, ptr %t2026
  %r2027 = load i64, ptr %t2022
  %r2028 = load i64, ptr %t2026
  %r2029 = icmp eq i64 %r2027, %r2028
  %r2030 = zext i1 %r2029 to i64
  store i64 %r2030, ptr %t2031
  %r2032 = load i64, ptr %t2031
  %r2033 = icmp ne i64 %r2032, 0
  store i64 zeroinitializer, ptr %t2034
  br i1 %r2033, label %L2035, label %L2037
L2035:
  store i64 2, ptr %t2038
  %r2039 = load i64, ptr %t2038
  %r2040 = call i64 @rt_st(i64 %r2039)
  store i64 %r2040, ptr %t2041
  store i64 2, ptr %t2042
  %r2043 = load i64, ptr %t2041
  %r2044 = load i64, ptr %t2042
  %r2045 = call i64 @rt_wmul(i64 %r2043, i64 %r2044, i64 7)
  store i64 %r2045, ptr %t2046
  %r2047 = load i64, ptr %t2046
  store i64 %r2047, ptr %t2048
  store i64 2, ptr %t2049
  %r2050 = load i64, ptr %t2049
  %r2051 = call i64 @rt_st(i64 %r2050)
  store i64 %r2051, ptr %t2052
  store i64 16, ptr %t2053
  %r2054 = load i64, ptr %t2052
  %r2055 = load i64, ptr %t2053
  %r2056 = icmp slt i64 %r2054, %r2055
  %r2057 = zext i1 %r2056 to i64
  store i64 %r2057, ptr %t2058
  %r2059 = load i64, ptr %t2058
  %r2060 = icmp ne i64 %r2059, 0
  store i64 zeroinitializer, ptr %t2061
  br i1 %r2060, label %L2062, label %L2064
L2062:
  store i64 16, ptr %t2065
  %r2066 = load i64, ptr %t2065
  store i64 %r2066, ptr %t2048
  store i64 0, ptr %t2061
  br label %L2064
L2064:
  %r2067 = load i64, ptr %t2048
  store i64 %r2067, ptr %t2068
  %r2069 = call i64 @rt_max_word()
  store i64 %r2069, ptr %t2070
  store i64 24, ptr %t2071
  %r2072 = load i64, ptr %t2070
  %r2073 = load i64, ptr %t2071
  %r2074 = call i64 @rt_wquotient(i64 %r2072, i64 %r2073, i64 7)
  store i64 %r2074, ptr %t2075
  %r2076 = load i64, ptr %t2068
  %r2077 = load i64, ptr %t2075
  %r2078 = icmp sgt i64 %r2076, %r2077
  %r2079 = zext i1 %r2078 to i64
  store i64 %r2079, ptr %t2080
  %r2081 = load i64, ptr %t2080
  %r2082 = icmp ne i64 %r2081, 0
  store i64 zeroinitializer, ptr %t2083
  br i1 %r2082, label %L2084, label %L2086
L2084:
  %r2087 = call i64 @rt_sv_fail()
  store i64 %r2087, ptr %t2088
  store i64 0, ptr %t2083
  br label %L2086
L2086:
  store i64 0, ptr %t2089
  %r2090 = load i64, ptr %t2089
  store i64 0, ptr %t2091
  %r2092 = load i64, ptr %t2091
  %r2093 = call i64 @rt_st(i64 %r2092)
  store i64 %r2093, ptr %t2094
  %r2095 = load i64, ptr %t2094
  %r2096 = load i64, ptr %t2048
  store i64 %r2096, ptr %t2097
  store i64 24, ptr %t2098
  %r2099 = load i64, ptr %t2097
  %r2100 = load i64, ptr %t2098
  %r2101 = call i64 @rt_wmul(i64 %r2099, i64 %r2100, i64 7)
  store i64 %r2101, ptr %t2102
  %r2103 = load i64, ptr %t2102
  %r2104 = call i64 @rt_resize(i64 %r2095,i64 %r2103)
  store i64 %r2104, ptr %t2105
  %r2106 = load i64, ptr %t2105
  %r2107 = call i64 @rt_set_st(i64 %r2090,i64 %r2106)
  store i64 %r2107, ptr %t2108
  store i64 2, ptr %t2109
  %r2110 = load i64, ptr %t2109
  %r2111 = load i64, ptr %t2048
  store i64 %r2111, ptr %t2112
  %r2113 = load i64, ptr %t2112
  %r2114 = call i64 @rt_set_st(i64 %r2110,i64 %r2113)
  store i64 %r2114, ptr %t2115
  store i64 0, ptr %t2034
  br label %L2037
L2037:
  store i64 1, ptr %t2116
  %r2117 = load i64, ptr %t2116
  %r2118 = call i64 @rt_st(i64 %r2117)
  store i64 %r2118, ptr %t2119
  %r2120 = load i64, ptr %t2119
  store i64 %r2120, ptr %t2121
  %r2122 = load i64, ptr %t2121
  store i64 %r2122, ptr %t2123
  %r2124 = load i64, ptr %t2123
  %r2125 = call i64 @rt_s_slot(i64 %r2124)
  store i64 %r2125, ptr %t2126
  %r2127 = load i64, ptr %t2126
  store i64 %r2127, ptr %t2128
  %r2129 = load i64, ptr %t2128
  store i64 %r2129, ptr %t2130
  %r2131 = load i64, ptr %t2130
  store i64 0, ptr %t2132
  %r2133 = load i64, ptr %t2132
  %r2134 = call i64 @rt_poke(i64 %r2131,i64 %r2133)
  store i64 %r2134, ptr %t2135
  %r2136 = load i64, ptr %t2128
  store i64 %r2136, ptr %t2137
  store i64 8, ptr %t2138
  %r2139 = load i64, ptr %t2137
  %r2140 = load i64, ptr %t2138
  %r2141 = call i64 @rt_wadd(i64 %r2139, i64 %r2140, i64 7)
  store i64 %r2141, ptr %t2142
  %r2143 = load i64, ptr %t2142
  store i64 0, ptr %t2144
  %r2145 = load i64, ptr %t2144
  %r2146 = call i64 @rt_poke(i64 %r2143,i64 %r2145)
  store i64 %r2146, ptr %t2147
  %r2148 = load i64, ptr %t2128
  store i64 %r2148, ptr %t2149
  store i64 16, ptr %t2150
  %r2151 = load i64, ptr %t2149
  %r2152 = load i64, ptr %t2150
  %r2153 = call i64 @rt_wadd(i64 %r2151, i64 %r2152, i64 7)
  store i64 %r2153, ptr %t2154
  %r2155 = load i64, ptr %t2154
  store i64 0, ptr %t2156
  %r2157 = load i64, ptr %t2156
  %r2158 = call i64 @rt_poke(i64 %r2155,i64 %r2157)
  store i64 %r2158, ptr %t2159
  store i64 1, ptr %t2160
  %r2161 = load i64, ptr %t2160
  %r2162 = load i64, ptr %t2121
  store i64 %r2162, ptr %t2163
  store i64 1, ptr %t2164
  %r2165 = load i64, ptr %t2163
  %r2166 = load i64, ptr %t2164
  %r2167 = call i64 @rt_wadd(i64 %r2165, i64 %r2166, i64 7)
  store i64 %r2167, ptr %t2168
  %r2169 = load i64, ptr %t2168
  %r2170 = call i64 @rt_set_st(i64 %r2161,i64 %r2169)
  store i64 %r2170, ptr %t2171
  %r2172 = load i64, ptr %t2121
  store i64 %r2172, ptr %t2173
  %r2174 = load i64, ptr %t2173
  ret i64 %r2174
}
define i64 @rt_sv_obj(i64 %a64) {
entry:
  %t2175 = alloca i64
  %t2177 = alloca i64
  %t2178 = alloca i64
  %t2183 = alloca i64
  %t2185 = alloca i64
  %t2191 = alloca i64
  %t2192 = alloca i64
  %t2195 = alloca i64
  %t2200 = alloca i64
  %t2209 = alloca i64
  %t2211 = alloca i64
  %t2213 = alloca i64
  %t2204 = alloca i64
  %t2215 = alloca i64
  %t2218 = alloca i64
  %t2220 = alloca i64
  %t2222 = alloca i64
  %t2223 = alloca i64
  %t2227 = alloca i64
  %t2230 = alloca i64
  %t2231 = alloca i64
  %t2236 = alloca i64
  %t2244 = alloca i64
  %t2246 = alloca i64
  %t2248 = alloca i64
  %t2239 = alloca i64
  %t2250 = alloca i64
  store i64 %a64, ptr %t2175
  %r2176 = load i64, ptr %t2175
  store i64 %r2176, ptr %t2177
  store i64 0, ptr %t2178
  %r2179 = load i64, ptr %t2177
  %r2180 = load i64, ptr %t2178
  %r2181 = icmp slt i64 %r2179, %r2180
  %r2182 = zext i1 %r2181 to i64
  store i64 %r2182, ptr %t2183
  %r2184 = load i64, ptr %t2183
  store i64 %r2184, ptr %t2185
  %r2186 = load i64, ptr %t2185
  %r2187 = icmp ne i64 %r2186, 0
  br i1 %r2187, label %L2189, label %L2188
L2188:
  %r2190 = load i64, ptr %t2175
  store i64 %r2190, ptr %t2191
  store i64 1, ptr %t2192
  %r2193 = load i64, ptr %t2192
  %r2194 = call i64 @rt_st(i64 %r2193)
  store i64 %r2194, ptr %t2195
  %r2196 = load i64, ptr %t2191
  %r2197 = load i64, ptr %t2195
  %r2198 = icmp sge i64 %r2196, %r2197
  %r2199 = zext i1 %r2198 to i64
  store i64 %r2199, ptr %t2200
  %r2201 = load i64, ptr %t2200
  store i64 %r2201, ptr %t2185
  br label %L2189
L2189:
  %r2202 = load i64, ptr %t2185
  %r2203 = icmp ne i64 %r2202, 0
  store i64 zeroinitializer, ptr %t2204
  br i1 %r2203, label %L2205, label %L2207
L2205:
  %r2208 = call i64 @rt_m_prefix()
  store i64 %r2208, ptr %t2209
  %r2210 = call i64 @rt_m_str_range()
  store i64 %r2210, ptr %t2211
  %r2212 = call i64 @rt_die()
  store i64 %r2212, ptr %t2213
  store i64 0, ptr %t2204
  br label %L2207
L2207:
  %r2214 = load i64, ptr %t2175
  store i64 %r2214, ptr %t2215
  %r2216 = load i64, ptr %t2215
  %r2217 = call i64 @rt_s_slot(i64 %r2216)
  store i64 %r2217, ptr %t2218
  %r2219 = load i64, ptr %t2218
  store i64 %r2219, ptr %t2220
  %r2221 = load i64, ptr %t2220
  store i64 %r2221, ptr %t2222
  store i64 8, ptr %t2223
  %r2224 = load i64, ptr %t2222
  %r2225 = load i64, ptr %t2223
  %r2226 = call i64 @rt_wadd(i64 %r2224, i64 %r2225, i64 7)
  store i64 %r2226, ptr %t2227
  %r2228 = load i64, ptr %t2227
  %r2229 = call i64 @rt_peek(i64 %r2228)
  store i64 %r2229, ptr %t2230
  store i64 -1, ptr %t2231
  %r2232 = load i64, ptr %t2230
  %r2233 = load i64, ptr %t2231
  %r2234 = icmp eq i64 %r2232, %r2233
  %r2235 = zext i1 %r2234 to i64
  store i64 %r2235, ptr %t2236
  %r2237 = load i64, ptr %t2236
  %r2238 = icmp ne i64 %r2237, 0
  store i64 zeroinitializer, ptr %t2239
  br i1 %r2238, label %L2240, label %L2242
L2240:
  %r2243 = call i64 @rt_m_prefix()
  store i64 %r2243, ptr %t2244
  %r2245 = call i64 @rt_m_str_freed()
  store i64 %r2245, ptr %t2246
  %r2247 = call i64 @rt_die()
  store i64 %r2247, ptr %t2248
  store i64 0, ptr %t2239
  br label %L2242
L2242:
  %r2249 = load i64, ptr %t2220
  store i64 %r2249, ptr %t2250
  %r2251 = load i64, ptr %t2250
  ret i64 %r2251
}
define i64 @rt_s_reserve(i64 %a65,i64 %a66) {
entry:
  %t2252 = alloca i64
  %t2253 = alloca i64
  %t2255 = alloca i64
  %t2257 = alloca i64
  %t2258 = alloca i64
  %t2262 = alloca i64
  %t2265 = alloca i64
  %t2270 = alloca i64
  %t2278 = alloca i64
  %t2279 = alloca i64
  %t2283 = alloca i64
  %t2286 = alloca i64
  %t2289 = alloca i64
  %t2291 = alloca i64
  %t2294 = alloca i64
  %t2296 = alloca i64
  %t2298 = alloca i64
  %t2299 = alloca i64
  %t2303 = alloca i64
  %t2306 = alloca i64
  %t2307 = alloca i64
  %t2311 = alloca i64
  %t2314 = alloca i64
  %t2317 = alloca i64
  %t2320 = alloca i64
  %t2323 = alloca i64
  %t2325 = alloca i64
  %t2326 = alloca i64
  %t2330 = alloca i64
  %t2333 = alloca i64
  %t2336 = alloca i64
  %t2273 = alloca i64
  store i64 %a65, ptr %t2252
  store i64 %a66, ptr %t2253
  %r2254 = load i64, ptr %t2253
  store i64 %r2254, ptr %t2255
  %r2256 = load i64, ptr %t2252
  store i64 %r2256, ptr %t2257
  store i64 8, ptr %t2258
  %r2259 = load i64, ptr %t2257
  %r2260 = load i64, ptr %t2258
  %r2261 = call i64 @rt_wadd(i64 %r2259, i64 %r2260, i64 7)
  store i64 %r2261, ptr %t2262
  %r2263 = load i64, ptr %t2262
  %r2264 = call i64 @rt_peek(i64 %r2263)
  store i64 %r2264, ptr %t2265
  %r2266 = load i64, ptr %t2255
  %r2267 = load i64, ptr %t2265
  %r2268 = icmp sgt i64 %r2266, %r2267
  %r2269 = zext i1 %r2268 to i64
  store i64 %r2269, ptr %t2270
  %r2271 = load i64, ptr %t2270
  %r2272 = icmp ne i64 %r2271, 0
  store i64 zeroinitializer, ptr %t2273
  br i1 %r2272, label %L2274, label %L2276
L2274:
  %r2277 = load i64, ptr %t2252
  store i64 %r2277, ptr %t2278
  store i64 8, ptr %t2279
  %r2280 = load i64, ptr %t2278
  %r2281 = load i64, ptr %t2279
  %r2282 = call i64 @rt_wadd(i64 %r2280, i64 %r2281, i64 7)
  store i64 %r2282, ptr %t2283
  %r2284 = load i64, ptr %t2283
  %r2285 = call i64 @rt_peek(i64 %r2284)
  store i64 %r2285, ptr %t2286
  %r2287 = load i64, ptr %t2286
  %r2288 = load i64, ptr %t2253
  store i64 %r2288, ptr %t2289
  %r2290 = load i64, ptr %t2289
  store i64 16, ptr %t2291
  %r2292 = load i64, ptr %t2291
  %r2293 = call i64 @rt_grown_cap(i64 %r2287,i64 %r2290,i64 %r2292)
  store i64 %r2293, ptr %t2294
  %r2295 = load i64, ptr %t2294
  store i64 %r2295, ptr %t2296
  %r2297 = load i64, ptr %t2252
  store i64 %r2297, ptr %t2298
  store i64 16, ptr %t2299
  %r2300 = load i64, ptr %t2298
  %r2301 = load i64, ptr %t2299
  %r2302 = call i64 @rt_wadd(i64 %r2300, i64 %r2301, i64 7)
  store i64 %r2302, ptr %t2303
  %r2304 = load i64, ptr %t2303
  %r2305 = load i64, ptr %t2252
  store i64 %r2305, ptr %t2306
  store i64 16, ptr %t2307
  %r2308 = load i64, ptr %t2306
  %r2309 = load i64, ptr %t2307
  %r2310 = call i64 @rt_wadd(i64 %r2308, i64 %r2309, i64 7)
  store i64 %r2310, ptr %t2311
  %r2312 = load i64, ptr %t2311
  %r2313 = call i64 @rt_peek(i64 %r2312)
  store i64 %r2313, ptr %t2314
  %r2315 = load i64, ptr %t2314
  %r2316 = load i64, ptr %t2296
  store i64 %r2316, ptr %t2317
  %r2318 = load i64, ptr %t2317
  %r2319 = call i64 @rt_resize(i64 %r2315,i64 %r2318)
  store i64 %r2319, ptr %t2320
  %r2321 = load i64, ptr %t2320
  %r2322 = call i64 @rt_poke(i64 %r2304,i64 %r2321)
  store i64 %r2322, ptr %t2323
  %r2324 = load i64, ptr %t2252
  store i64 %r2324, ptr %t2325
  store i64 8, ptr %t2326
  %r2327 = load i64, ptr %t2325
  %r2328 = load i64, ptr %t2326
  %r2329 = call i64 @rt_wadd(i64 %r2327, i64 %r2328, i64 7)
  store i64 %r2329, ptr %t2330
  %r2331 = load i64, ptr %t2330
  %r2332 = load i64, ptr %t2296
  store i64 %r2332, ptr %t2333
  %r2334 = load i64, ptr %t2333
  %r2335 = call i64 @rt_poke(i64 %r2331,i64 %r2334)
  store i64 %r2335, ptr %t2336
  store i64 0, ptr %t2273
  br label %L2276
L2276:
  %r2337 = load i64, ptr %t2273
  ret i64 %r2337
}
define i64 @rt_str_free(i64 %a67) {
entry:
  %t2338 = alloca i64
  %t2340 = alloca i64
  %t2341 = alloca i64
  %t2346 = alloca i64
  %t2353 = alloca i64
  %t2349 = alloca i64
  %t2357 = alloca i64
  %t2360 = alloca i64
  %t2362 = alloca i64
  %t2364 = alloca i64
  %t2365 = alloca i64
  %t2369 = alloca i64
  %t2372 = alloca i64
  %t2376 = alloca i64
  %t2377 = alloca i64
  %t2381 = alloca i64
  %t2383 = alloca i64
  %t2386 = alloca i64
  %t2388 = alloca i64
  %t2389 = alloca i64
  %t2393 = alloca i64
  %t2395 = alloca i64
  %t2398 = alloca i64
  %t2400 = alloca i64
  %t2402 = alloca i64
  %t2405 = alloca i64
  %t2406 = alloca i64
  %t2410 = alloca i64
  %t2413 = alloca i64
  %t2414 = alloca i64
  %t2417 = alloca i64
  %t2418 = alloca i64
  %t2422 = alloca i64
  %t2425 = alloca i64
  %t2426 = alloca i64
  %t2428 = alloca i64
  %t2431 = alloca i64
  %t2432 = alloca i64
  %t2436 = alloca i64
  %t2439 = alloca i64
  %t2440 = alloca i64
  store i64 %a67, ptr %t2338
  %r2339 = load i64, ptr %t2338
  store i64 %r2339, ptr %t2340
  store i64 -1, ptr %t2341
  %r2342 = load i64, ptr %t2340
  %r2343 = load i64, ptr %t2341
  %r2344 = icmp eq i64 %r2342, %r2343
  %r2345 = zext i1 %r2344 to i64
  store i64 %r2345, ptr %t2346
  %r2347 = load i64, ptr %t2346
  %r2348 = icmp ne i64 %r2347, 0
  store i64 zeroinitializer, ptr %t2349
  br i1 %r2348, label %L2350, label %L2352
L2350:
  store i64 0, ptr %t2353
  %r2354 = load i64, ptr %t2353
  ret i64 %r2354
L2355:
  store i64 0, ptr %t2349
  br label %L2352
L2352:
  %r2356 = load i64, ptr %t2338
  store i64 %r2356, ptr %t2357
  %r2358 = load i64, ptr %t2357
  %r2359 = call i64 @rt_sv_obj(i64 %r2358)
  store i64 %r2359, ptr %t2360
  %r2361 = load i64, ptr %t2360
  store i64 %r2361, ptr %t2362
  %r2363 = load i64, ptr %t2362
  store i64 %r2363, ptr %t2364
  store i64 16, ptr %t2365
  %r2366 = load i64, ptr %t2364
  %r2367 = load i64, ptr %t2365
  %r2368 = call i64 @rt_wadd(i64 %r2366, i64 %r2367, i64 7)
  store i64 %r2368, ptr %t2369
  %r2370 = load i64, ptr %t2369
  %r2371 = call i64 @rt_peek(i64 %r2370)
  store i64 %r2371, ptr %t2372
  %r2373 = load i64, ptr %t2372
  %r2374 = load i64, ptr %t2372
  call void @free(i64 %r2374)
  %r2375 = load i64, ptr %t2362
  store i64 %r2375, ptr %t2376
  store i64 16, ptr %t2377
  %r2378 = load i64, ptr %t2376
  %r2379 = load i64, ptr %t2377
  %r2380 = call i64 @rt_wadd(i64 %r2378, i64 %r2379, i64 7)
  store i64 %r2380, ptr %t2381
  %r2382 = load i64, ptr %t2381
  store i64 0, ptr %t2383
  %r2384 = load i64, ptr %t2383
  %r2385 = call i64 @rt_poke(i64 %r2382,i64 %r2384)
  store i64 %r2385, ptr %t2386
  %r2387 = load i64, ptr %t2362
  store i64 %r2387, ptr %t2388
  store i64 8, ptr %t2389
  %r2390 = load i64, ptr %t2388
  %r2391 = load i64, ptr %t2389
  %r2392 = call i64 @rt_wadd(i64 %r2390, i64 %r2391, i64 7)
  store i64 %r2392, ptr %t2393
  %r2394 = load i64, ptr %t2393
  store i64 -1, ptr %t2395
  %r2396 = load i64, ptr %t2395
  %r2397 = call i64 @rt_poke(i64 %r2394,i64 %r2396)
  store i64 %r2397, ptr %t2398
  %r2399 = load i64, ptr %t2362
  store i64 %r2399, ptr %t2400
  %r2401 = load i64, ptr %t2400
  store i64 3, ptr %t2402
  %r2403 = load i64, ptr %t2402
  %r2404 = call i64 @rt_st(i64 %r2403)
  store i64 %r2404, ptr %t2405
  store i64 1, ptr %t2406
  %r2407 = load i64, ptr %t2405
  %r2408 = load i64, ptr %t2406
  %r2409 = call i64 @rt_wsub(i64 %r2407, i64 %r2408, i64 7)
  store i64 %r2409, ptr %t2410
  %r2411 = load i64, ptr %t2410
  %r2412 = call i64 @rt_poke(i64 %r2401,i64 %r2411)
  store i64 %r2412, ptr %t2413
  store i64 3, ptr %t2414
  %r2415 = load i64, ptr %t2414
  %r2416 = load i64, ptr %t2338
  store i64 %r2416, ptr %t2417
  store i64 1, ptr %t2418
  %r2419 = load i64, ptr %t2417
  %r2420 = load i64, ptr %t2418
  %r2421 = call i64 @rt_wadd(i64 %r2419, i64 %r2420, i64 7)
  store i64 %r2421, ptr %t2422
  %r2423 = load i64, ptr %t2422
  %r2424 = call i64 @rt_set_st(i64 %r2415,i64 %r2423)
  store i64 %r2424, ptr %t2425
  store i64 4, ptr %t2426
  %r2427 = load i64, ptr %t2426
  store i64 4, ptr %t2428
  %r2429 = load i64, ptr %t2428
  %r2430 = call i64 @rt_st(i64 %r2429)
  store i64 %r2430, ptr %t2431
  store i64 1, ptr %t2432
  %r2433 = load i64, ptr %t2431
  %r2434 = load i64, ptr %t2432
  %r2435 = call i64 @rt_wsub(i64 %r2433, i64 %r2434, i64 7)
  store i64 %r2435, ptr %t2436
  %r2437 = load i64, ptr %t2436
  %r2438 = call i64 @rt_set_st(i64 %r2427,i64 %r2437)
  store i64 %r2438, ptr %t2439
  store i64 0, ptr %t2440
  %r2441 = load i64, ptr %t2440
  ret i64 %r2441
}
define i64 @rt_str_new() {
entry:
  %t2443 = alloca i64
  %r2442 = call i64 @rt_sv_handle()
  store i64 %r2442, ptr %t2443
  %r2444 = load i64, ptr %t2443
  ret i64 %r2444
}
define i64 @rt_str_copy(i64 %a68) {
entry:
  %t2445 = alloca i64
  %t2447 = alloca i64
  %t2450 = alloca i64
  %t2453 = alloca i64
  %t2455 = alloca i64
  %t2457 = alloca i64
  %t2459 = alloca i64
  %t2461 = alloca i64
  %t2462 = alloca i64
  %t2467 = alloca i64
  %t2475 = alloca i64
  %t2478 = alloca i64
  %t2480 = alloca i64
  %t2482 = alloca i64
  %t2485 = alloca i64
  %t2488 = alloca i64
  %t2490 = alloca i64
  %t2491 = alloca i64
  %t2495 = alloca i64
  %t2498 = alloca i64
  %t2501 = alloca i64
  %t2504 = alloca i64
  %t2505 = alloca i64
  %t2509 = alloca i64
  %t2512 = alloca i64
  %t2515 = alloca i64
  %t2521 = alloca i64
  %t2523 = alloca i64
  %t2526 = alloca i64
  %t2529 = alloca i64
  %t2470 = alloca i64
  %t2531 = alloca i64
  store i64 %a68, ptr %t2445
  %r2446 = load i64, ptr %t2445
  store i64 %r2446, ptr %t2447
  %r2448 = load i64, ptr %t2447
  %r2449 = call i64 @rt_sv_obj(i64 %r2448)
  store i64 %r2449, ptr %t2450
  %r2451 = load i64, ptr %t2450
  %r2452 = call i64 @rt_peek(i64 %r2451)
  store i64 %r2452, ptr %t2453
  %r2454 = load i64, ptr %t2453
  store i64 %r2454, ptr %t2455
  %r2456 = call i64 @rt_sv_handle()
  store i64 %r2456, ptr %t2457
  %r2458 = load i64, ptr %t2457
  store i64 %r2458, ptr %t2459
  %r2460 = load i64, ptr %t2455
  store i64 %r2460, ptr %t2461
  store i64 0, ptr %t2462
  %r2463 = load i64, ptr %t2461
  %r2464 = load i64, ptr %t2462
  %r2465 = icmp sgt i64 %r2463, %r2464
  %r2466 = zext i1 %r2465 to i64
  store i64 %r2466, ptr %t2467
  %r2468 = load i64, ptr %t2467
  %r2469 = icmp ne i64 %r2468, 0
  store i64 zeroinitializer, ptr %t2470
  br i1 %r2469, label %L2471, label %L2473
L2471:
  %r2474 = load i64, ptr %t2459
  store i64 %r2474, ptr %t2475
  %r2476 = load i64, ptr %t2475
  %r2477 = call i64 @rt_sv_obj(i64 %r2476)
  store i64 %r2477, ptr %t2478
  %r2479 = load i64, ptr %t2478
  store i64 %r2479, ptr %t2480
  %r2481 = load i64, ptr %t2480
  store i64 %r2481, ptr %t2482
  %r2483 = load i64, ptr %t2482
  %r2484 = load i64, ptr %t2455
  store i64 %r2484, ptr %t2485
  %r2486 = load i64, ptr %t2485
  %r2487 = call i64 @rt_s_reserve(i64 %r2483,i64 %r2486)
  store i64 %r2487, ptr %t2488
  %r2489 = load i64, ptr %t2480
  store i64 %r2489, ptr %t2490
  store i64 16, ptr %t2491
  %r2492 = load i64, ptr %t2490
  %r2493 = load i64, ptr %t2491
  %r2494 = call i64 @rt_wadd(i64 %r2492, i64 %r2493, i64 7)
  store i64 %r2494, ptr %t2495
  %r2496 = load i64, ptr %t2495
  %r2497 = call i64 @rt_peek(i64 %r2496)
  store i64 %r2497, ptr %t2498
  %r2499 = load i64, ptr %t2498
  %r2500 = load i64, ptr %t2445
  store i64 %r2500, ptr %t2501
  %r2502 = load i64, ptr %t2501
  %r2503 = call i64 @rt_sv_obj(i64 %r2502)
  store i64 %r2503, ptr %t2504
  store i64 16, ptr %t2505
  %r2506 = load i64, ptr %t2504
  %r2507 = load i64, ptr %t2505
  %r2508 = call i64 @rt_wadd(i64 %r2506, i64 %r2507, i64 7)
  store i64 %r2508, ptr %t2509
  %r2510 = load i64, ptr %t2509
  %r2511 = call i64 @rt_peek(i64 %r2510)
  store i64 %r2511, ptr %t2512
  %r2513 = load i64, ptr %t2512
  %r2514 = load i64, ptr %t2455
  store i64 %r2514, ptr %t2515
  %r2516 = load i64, ptr %t2515
  %r2517 = load i64, ptr %t2498
  %r2518 = load i64, ptr %t2512
  %r2519 = load i64, ptr %t2515
  %r2520 = call i64 @memcpy(i64 %r2517, i64 %r2518, i64 %r2519)
  store i64 %r2520, ptr %t2521
  %r2522 = load i64, ptr %t2480
  store i64 %r2522, ptr %t2523
  %r2524 = load i64, ptr %t2523
  %r2525 = load i64, ptr %t2455
  store i64 %r2525, ptr %t2526
  %r2527 = load i64, ptr %t2526
  %r2528 = call i64 @rt_poke(i64 %r2524,i64 %r2527)
  store i64 %r2528, ptr %t2529
  store i64 0, ptr %t2470
  br label %L2473
L2473:
  %r2530 = load i64, ptr %t2459
  store i64 %r2530, ptr %t2531
  %r2532 = load i64, ptr %t2531
  ret i64 %r2532
}
define i64 @rt_str_push_byte(i64 %a69,i64 %a70) {
entry:
  %t2533 = alloca i64
  %t2534 = alloca i64
  %t2536 = alloca i64
  %t2539 = alloca i64
  %t2541 = alloca i64
  %t2543 = alloca i64
  %t2546 = alloca i64
  %t2548 = alloca i64
  %t2550 = alloca i64
  %t2553 = alloca i64
  %t2554 = alloca i64
  %t2558 = alloca i64
  %t2561 = alloca i64
  %t2563 = alloca i64
  %t2564 = alloca i64
  %t2568 = alloca i64
  %t2571 = alloca i64
  %t2573 = alloca i64
  %t2577 = alloca i64
  %t2580 = alloca i64
  %t2583 = alloca i64
  %t2585 = alloca i64
  %t2588 = alloca i64
  %t2589 = alloca i64
  %t2593 = alloca i64
  %t2596 = alloca i64
  %t2597 = alloca i64
  store i64 %a69, ptr %t2533
  store i64 %a70, ptr %t2534
  %r2535 = load i64, ptr %t2533
  store i64 %r2535, ptr %t2536
  %r2537 = load i64, ptr %t2536
  %r2538 = call i64 @rt_sv_obj(i64 %r2537)
  store i64 %r2538, ptr %t2539
  %r2540 = load i64, ptr %t2539
  store i64 %r2540, ptr %t2541
  %r2542 = load i64, ptr %t2541
  store i64 %r2542, ptr %t2543
  %r2544 = load i64, ptr %t2543
  %r2545 = call i64 @rt_peek(i64 %r2544)
  store i64 %r2545, ptr %t2546
  %r2547 = load i64, ptr %t2546
  store i64 %r2547, ptr %t2548
  %r2549 = load i64, ptr %t2541
  store i64 %r2549, ptr %t2550
  %r2551 = load i64, ptr %t2550
  %r2552 = load i64, ptr %t2548
  store i64 %r2552, ptr %t2553
  store i64 1, ptr %t2554
  %r2555 = load i64, ptr %t2553
  %r2556 = load i64, ptr %t2554
  %r2557 = call i64 @rt_wadd(i64 %r2555, i64 %r2556, i64 7)
  store i64 %r2557, ptr %t2558
  %r2559 = load i64, ptr %t2558
  %r2560 = call i64 @rt_s_reserve(i64 %r2551,i64 %r2559)
  store i64 %r2560, ptr %t2561
  %r2562 = load i64, ptr %t2541
  store i64 %r2562, ptr %t2563
  store i64 16, ptr %t2564
  %r2565 = load i64, ptr %t2563
  %r2566 = load i64, ptr %t2564
  %r2567 = call i64 @rt_wadd(i64 %r2565, i64 %r2566, i64 7)
  store i64 %r2567, ptr %t2568
  %r2569 = load i64, ptr %t2568
  %r2570 = call i64 @rt_peek(i64 %r2569)
  store i64 %r2570, ptr %t2571
  %r2572 = load i64, ptr %t2548
  store i64 %r2572, ptr %t2573
  %r2574 = load i64, ptr %t2571
  %r2575 = load i64, ptr %t2573
  %r2576 = call i64 @rt_wadd(i64 %r2574, i64 %r2575, i64 7)
  store i64 %r2576, ptr %t2577
  %r2578 = load i64, ptr %t2577
  %r2579 = load i64, ptr %t2534
  store i64 %r2579, ptr %t2580
  %r2581 = load i64, ptr %t2580
  %r2582 = call i64 @rt_poke8(i64 %r2578,i64 %r2581)
  store i64 %r2582, ptr %t2583
  %r2584 = load i64, ptr %t2541
  store i64 %r2584, ptr %t2585
  %r2586 = load i64, ptr %t2585
  %r2587 = load i64, ptr %t2548
  store i64 %r2587, ptr %t2588
  store i64 1, ptr %t2589
  %r2590 = load i64, ptr %t2588
  %r2591 = load i64, ptr %t2589
  %r2592 = call i64 @rt_wadd(i64 %r2590, i64 %r2591, i64 7)
  store i64 %r2592, ptr %t2593
  %r2594 = load i64, ptr %t2593
  %r2595 = call i64 @rt_poke(i64 %r2586,i64 %r2594)
  store i64 %r2595, ptr %t2596
  store i64 0, ptr %t2597
  %r2598 = load i64, ptr %t2597
  ret i64 %r2598
}
define i64 @rt_str_push_char(i64 %a71,i64 %a72) {
entry:
  %t2599 = alloca i64
  %t2600 = alloca i64
  %t2602 = alloca i64
  %t2603 = alloca i64
  %t2608 = alloca i64
  %t2616 = alloca i64
  %t2619 = alloca i64
  %t2622 = alloca i64
  %t2624 = alloca i64
  %t2625 = alloca i64
  %t2630 = alloca i64
  %t2638 = alloca i64
  %t2640 = alloca i64
  %t2642 = alloca i64
  %t2643 = alloca i64
  %t2647 = alloca i64
  %t2651 = alloca i64
  %t2654 = alloca i64
  %t2656 = alloca i64
  %t2658 = alloca i64
  %t2660 = alloca i64
  %t2661 = alloca i64
  %t2665 = alloca i64
  %t2669 = alloca i64
  %t2672 = alloca i64
  %t2674 = alloca i64
  %t2675 = alloca i64
  %t2680 = alloca i64
  %t2688 = alloca i64
  %t2690 = alloca i64
  %t2692 = alloca i64
  %t2693 = alloca i64
  %t2697 = alloca i64
  %t2701 = alloca i64
  %t2704 = alloca i64
  %t2706 = alloca i64
  %t2708 = alloca i64
  %t2710 = alloca i64
  %t2711 = alloca i64
  %t2715 = alloca i64
  %t2716 = alloca i64
  %t2720 = alloca i64
  %t2724 = alloca i64
  %t2727 = alloca i64
  %t2729 = alloca i64
  %t2731 = alloca i64
  %t2733 = alloca i64
  %t2734 = alloca i64
  %t2738 = alloca i64
  %t2742 = alloca i64
  %t2745 = alloca i64
  %t2747 = alloca i64
  %t2749 = alloca i64
  %t2751 = alloca i64
  %t2752 = alloca i64
  %t2756 = alloca i64
  %t2760 = alloca i64
  %t2763 = alloca i64
  %t2765 = alloca i64
  %t2767 = alloca i64
  %t2769 = alloca i64
  %t2770 = alloca i64
  %t2774 = alloca i64
  %t2775 = alloca i64
  %t2779 = alloca i64
  %t2783 = alloca i64
  %t2786 = alloca i64
  %t2788 = alloca i64
  %t2790 = alloca i64
  %t2792 = alloca i64
  %t2793 = alloca i64
  %t2797 = alloca i64
  %t2798 = alloca i64
  %t2802 = alloca i64
  %t2806 = alloca i64
  %t2809 = alloca i64
  %t2811 = alloca i64
  %t2813 = alloca i64
  %t2815 = alloca i64
  %t2816 = alloca i64
  %t2820 = alloca i64
  %t2824 = alloca i64
  %t2827 = alloca i64
  %t2683 = alloca i64
  %t2633 = alloca i64
  %t2611 = alloca i64
  %t2830 = alloca i64
  store i64 %a71, ptr %t2599
  store i64 %a72, ptr %t2600
  %r2601 = load i64, ptr %t2600
  store i64 %r2601, ptr %t2602
  store i64 128, ptr %t2603
  %r2604 = load i64, ptr %t2602
  %r2605 = load i64, ptr %t2603
  %r2606 = icmp slt i64 %r2604, %r2605
  %r2607 = zext i1 %r2606 to i64
  store i64 %r2607, ptr %t2608
  %r2609 = load i64, ptr %t2608
  %r2610 = icmp ne i64 %r2609, 0
  store i64 zeroinitializer, ptr %t2611
  br i1 %r2610, label %L2612, label %L2613
L2612:
  %r2615 = load i64, ptr %t2599
  store i64 %r2615, ptr %t2616
  %r2617 = load i64, ptr %t2616
  %r2618 = load i64, ptr %t2600
  store i64 %r2618, ptr %t2619
  %r2620 = load i64, ptr %t2619
  %r2621 = call i64 @rt_str_push_byte(i64 %r2617,i64 %r2620)
  store i64 %r2621, ptr %t2622
  store i64 0, ptr %t2611
  br label %L2614
L2613:
  %r2623 = load i64, ptr %t2600
  store i64 %r2623, ptr %t2624
  store i64 2048, ptr %t2625
  %r2626 = load i64, ptr %t2624
  %r2627 = load i64, ptr %t2625
  %r2628 = icmp slt i64 %r2626, %r2627
  %r2629 = zext i1 %r2628 to i64
  store i64 %r2629, ptr %t2630
  %r2631 = load i64, ptr %t2630
  %r2632 = icmp ne i64 %r2631, 0
  store i64 zeroinitializer, ptr %t2633
  br i1 %r2632, label %L2634, label %L2635
L2634:
  %r2637 = load i64, ptr %t2599
  store i64 %r2637, ptr %t2638
  %r2639 = load i64, ptr %t2638
  store i64 192, ptr %t2640
  %r2641 = load i64, ptr %t2600
  store i64 %r2641, ptr %t2642
  store i64 64, ptr %t2643
  %r2644 = load i64, ptr %t2642
  %r2645 = load i64, ptr %t2643
  %r2646 = call i64 @rt_wquotient(i64 %r2644, i64 %r2645, i64 7)
  store i64 %r2646, ptr %t2647
  %r2648 = load i64, ptr %t2640
  %r2649 = load i64, ptr %t2647
  %r2650 = call i64 @rt_wadd(i64 %r2648, i64 %r2649, i64 7)
  store i64 %r2650, ptr %t2651
  %r2652 = load i64, ptr %t2651
  %r2653 = call i64 @rt_str_push_byte(i64 %r2639,i64 %r2652)
  store i64 %r2653, ptr %t2654
  %r2655 = load i64, ptr %t2599
  store i64 %r2655, ptr %t2656
  %r2657 = load i64, ptr %t2656
  store i64 128, ptr %t2658
  %r2659 = load i64, ptr %t2600
  store i64 %r2659, ptr %t2660
  store i64 64, ptr %t2661
  %r2662 = load i64, ptr %t2660
  %r2663 = load i64, ptr %t2661
  %r2664 = call i64 @rt_wremainder(i64 %r2662, i64 %r2663, i64 7)
  store i64 %r2664, ptr %t2665
  %r2666 = load i64, ptr %t2658
  %r2667 = load i64, ptr %t2665
  %r2668 = call i64 @rt_wadd(i64 %r2666, i64 %r2667, i64 7)
  store i64 %r2668, ptr %t2669
  %r2670 = load i64, ptr %t2669
  %r2671 = call i64 @rt_str_push_byte(i64 %r2657,i64 %r2670)
  store i64 %r2671, ptr %t2672
  store i64 0, ptr %t2633
  br label %L2636
L2635:
  %r2673 = load i64, ptr %t2600
  store i64 %r2673, ptr %t2674
  store i64 65536, ptr %t2675
  %r2676 = load i64, ptr %t2674
  %r2677 = load i64, ptr %t2675
  %r2678 = icmp slt i64 %r2676, %r2677
  %r2679 = zext i1 %r2678 to i64
  store i64 %r2679, ptr %t2680
  %r2681 = load i64, ptr %t2680
  %r2682 = icmp ne i64 %r2681, 0
  store i64 zeroinitializer, ptr %t2683
  br i1 %r2682, label %L2684, label %L2685
L2684:
  %r2687 = load i64, ptr %t2599
  store i64 %r2687, ptr %t2688
  %r2689 = load i64, ptr %t2688
  store i64 224, ptr %t2690
  %r2691 = load i64, ptr %t2600
  store i64 %r2691, ptr %t2692
  store i64 4096, ptr %t2693
  %r2694 = load i64, ptr %t2692
  %r2695 = load i64, ptr %t2693
  %r2696 = call i64 @rt_wquotient(i64 %r2694, i64 %r2695, i64 7)
  store i64 %r2696, ptr %t2697
  %r2698 = load i64, ptr %t2690
  %r2699 = load i64, ptr %t2697
  %r2700 = call i64 @rt_wadd(i64 %r2698, i64 %r2699, i64 7)
  store i64 %r2700, ptr %t2701
  %r2702 = load i64, ptr %t2701
  %r2703 = call i64 @rt_str_push_byte(i64 %r2689,i64 %r2702)
  store i64 %r2703, ptr %t2704
  %r2705 = load i64, ptr %t2599
  store i64 %r2705, ptr %t2706
  %r2707 = load i64, ptr %t2706
  store i64 128, ptr %t2708
  %r2709 = load i64, ptr %t2600
  store i64 %r2709, ptr %t2710
  store i64 64, ptr %t2711
  %r2712 = load i64, ptr %t2710
  %r2713 = load i64, ptr %t2711
  %r2714 = call i64 @rt_wquotient(i64 %r2712, i64 %r2713, i64 7)
  store i64 %r2714, ptr %t2715
  store i64 64, ptr %t2716
  %r2717 = load i64, ptr %t2715
  %r2718 = load i64, ptr %t2716
  %r2719 = call i64 @rt_wremainder(i64 %r2717, i64 %r2718, i64 7)
  store i64 %r2719, ptr %t2720
  %r2721 = load i64, ptr %t2708
  %r2722 = load i64, ptr %t2720
  %r2723 = call i64 @rt_wadd(i64 %r2721, i64 %r2722, i64 7)
  store i64 %r2723, ptr %t2724
  %r2725 = load i64, ptr %t2724
  %r2726 = call i64 @rt_str_push_byte(i64 %r2707,i64 %r2725)
  store i64 %r2726, ptr %t2727
  %r2728 = load i64, ptr %t2599
  store i64 %r2728, ptr %t2729
  %r2730 = load i64, ptr %t2729
  store i64 128, ptr %t2731
  %r2732 = load i64, ptr %t2600
  store i64 %r2732, ptr %t2733
  store i64 64, ptr %t2734
  %r2735 = load i64, ptr %t2733
  %r2736 = load i64, ptr %t2734
  %r2737 = call i64 @rt_wremainder(i64 %r2735, i64 %r2736, i64 7)
  store i64 %r2737, ptr %t2738
  %r2739 = load i64, ptr %t2731
  %r2740 = load i64, ptr %t2738
  %r2741 = call i64 @rt_wadd(i64 %r2739, i64 %r2740, i64 7)
  store i64 %r2741, ptr %t2742
  %r2743 = load i64, ptr %t2742
  %r2744 = call i64 @rt_str_push_byte(i64 %r2730,i64 %r2743)
  store i64 %r2744, ptr %t2745
  store i64 0, ptr %t2683
  br label %L2686
L2685:
  %r2746 = load i64, ptr %t2599
  store i64 %r2746, ptr %t2747
  %r2748 = load i64, ptr %t2747
  store i64 240, ptr %t2749
  %r2750 = load i64, ptr %t2600
  store i64 %r2750, ptr %t2751
  store i64 262144, ptr %t2752
  %r2753 = load i64, ptr %t2751
  %r2754 = load i64, ptr %t2752
  %r2755 = call i64 @rt_wquotient(i64 %r2753, i64 %r2754, i64 7)
  store i64 %r2755, ptr %t2756
  %r2757 = load i64, ptr %t2749
  %r2758 = load i64, ptr %t2756
  %r2759 = call i64 @rt_wadd(i64 %r2757, i64 %r2758, i64 7)
  store i64 %r2759, ptr %t2760
  %r2761 = load i64, ptr %t2760
  %r2762 = call i64 @rt_str_push_byte(i64 %r2748,i64 %r2761)
  store i64 %r2762, ptr %t2763
  %r2764 = load i64, ptr %t2599
  store i64 %r2764, ptr %t2765
  %r2766 = load i64, ptr %t2765
  store i64 128, ptr %t2767
  %r2768 = load i64, ptr %t2600
  store i64 %r2768, ptr %t2769
  store i64 4096, ptr %t2770
  %r2771 = load i64, ptr %t2769
  %r2772 = load i64, ptr %t2770
  %r2773 = call i64 @rt_wquotient(i64 %r2771, i64 %r2772, i64 7)
  store i64 %r2773, ptr %t2774
  store i64 64, ptr %t2775
  %r2776 = load i64, ptr %t2774
  %r2777 = load i64, ptr %t2775
  %r2778 = call i64 @rt_wremainder(i64 %r2776, i64 %r2777, i64 7)
  store i64 %r2778, ptr %t2779
  %r2780 = load i64, ptr %t2767
  %r2781 = load i64, ptr %t2779
  %r2782 = call i64 @rt_wadd(i64 %r2780, i64 %r2781, i64 7)
  store i64 %r2782, ptr %t2783
  %r2784 = load i64, ptr %t2783
  %r2785 = call i64 @rt_str_push_byte(i64 %r2766,i64 %r2784)
  store i64 %r2785, ptr %t2786
  %r2787 = load i64, ptr %t2599
  store i64 %r2787, ptr %t2788
  %r2789 = load i64, ptr %t2788
  store i64 128, ptr %t2790
  %r2791 = load i64, ptr %t2600
  store i64 %r2791, ptr %t2792
  store i64 64, ptr %t2793
  %r2794 = load i64, ptr %t2792
  %r2795 = load i64, ptr %t2793
  %r2796 = call i64 @rt_wquotient(i64 %r2794, i64 %r2795, i64 7)
  store i64 %r2796, ptr %t2797
  store i64 64, ptr %t2798
  %r2799 = load i64, ptr %t2797
  %r2800 = load i64, ptr %t2798
  %r2801 = call i64 @rt_wremainder(i64 %r2799, i64 %r2800, i64 7)
  store i64 %r2801, ptr %t2802
  %r2803 = load i64, ptr %t2790
  %r2804 = load i64, ptr %t2802
  %r2805 = call i64 @rt_wadd(i64 %r2803, i64 %r2804, i64 7)
  store i64 %r2805, ptr %t2806
  %r2807 = load i64, ptr %t2806
  %r2808 = call i64 @rt_str_push_byte(i64 %r2789,i64 %r2807)
  store i64 %r2808, ptr %t2809
  %r2810 = load i64, ptr %t2599
  store i64 %r2810, ptr %t2811
  %r2812 = load i64, ptr %t2811
  store i64 128, ptr %t2813
  %r2814 = load i64, ptr %t2600
  store i64 %r2814, ptr %t2815
  store i64 64, ptr %t2816
  %r2817 = load i64, ptr %t2815
  %r2818 = load i64, ptr %t2816
  %r2819 = call i64 @rt_wremainder(i64 %r2817, i64 %r2818, i64 7)
  store i64 %r2819, ptr %t2820
  %r2821 = load i64, ptr %t2813
  %r2822 = load i64, ptr %t2820
  %r2823 = call i64 @rt_wadd(i64 %r2821, i64 %r2822, i64 7)
  store i64 %r2823, ptr %t2824
  %r2825 = load i64, ptr %t2824
  %r2826 = call i64 @rt_str_push_byte(i64 %r2812,i64 %r2825)
  store i64 %r2826, ptr %t2827
  store i64 0, ptr %t2683
  br label %L2686
L2686:
  %r2828 = load i64, ptr %t2683
  store i64 %r2828, ptr %t2633
  br label %L2636
L2636:
  %r2829 = load i64, ptr %t2633
  store i64 %r2829, ptr %t2611
  br label %L2614
L2614:
  store i64 0, ptr %t2830
  %r2831 = load i64, ptr %t2830
  ret i64 %r2831
}
define i64 @rt_str_len(i64 %a73) {
entry:
  %t2832 = alloca i64
  %t2834 = alloca i64
  %t2837 = alloca i64
  %t2840 = alloca i64
  store i64 %a73, ptr %t2832
  %r2833 = load i64, ptr %t2832
  store i64 %r2833, ptr %t2834
  %r2835 = load i64, ptr %t2834
  %r2836 = call i64 @rt_sv_obj(i64 %r2835)
  store i64 %r2836, ptr %t2837
  %r2838 = load i64, ptr %t2837
  %r2839 = call i64 @rt_peek(i64 %r2838)
  store i64 %r2839, ptr %t2840
  %r2841 = load i64, ptr %t2840
  ret i64 %r2841
}
define i64 @rt_str_cstr(i64 %a74) {
entry:
  %t2842 = alloca i64
  %t2844 = alloca i64
  %t2847 = alloca i64
  %t2849 = alloca i64
  %t2851 = alloca i64
  %t2854 = alloca i64
  %t2857 = alloca i64
  %t2858 = alloca i64
  %t2862 = alloca i64
  %t2865 = alloca i64
  %t2867 = alloca i64
  %t2868 = alloca i64
  %t2872 = alloca i64
  %t2875 = alloca i64
  %t2877 = alloca i64
  %t2880 = alloca i64
  %t2884 = alloca i64
  %t2886 = alloca i64
  %t2889 = alloca i64
  %t2891 = alloca i64
  %t2892 = alloca i64
  %t2896 = alloca i64
  %t2899 = alloca i64
  store i64 %a74, ptr %t2842
  %r2843 = load i64, ptr %t2842
  store i64 %r2843, ptr %t2844
  %r2845 = load i64, ptr %t2844
  %r2846 = call i64 @rt_sv_obj(i64 %r2845)
  store i64 %r2846, ptr %t2847
  %r2848 = load i64, ptr %t2847
  store i64 %r2848, ptr %t2849
  %r2850 = load i64, ptr %t2849
  store i64 %r2850, ptr %t2851
  %r2852 = load i64, ptr %t2851
  %r2853 = load i64, ptr %t2849
  store i64 %r2853, ptr %t2854
  %r2855 = load i64, ptr %t2854
  %r2856 = call i64 @rt_peek(i64 %r2855)
  store i64 %r2856, ptr %t2857
  store i64 1, ptr %t2858
  %r2859 = load i64, ptr %t2857
  %r2860 = load i64, ptr %t2858
  %r2861 = call i64 @rt_wadd(i64 %r2859, i64 %r2860, i64 7)
  store i64 %r2861, ptr %t2862
  %r2863 = load i64, ptr %t2862
  %r2864 = call i64 @rt_s_reserve(i64 %r2852,i64 %r2863)
  store i64 %r2864, ptr %t2865
  %r2866 = load i64, ptr %t2849
  store i64 %r2866, ptr %t2867
  store i64 16, ptr %t2868
  %r2869 = load i64, ptr %t2867
  %r2870 = load i64, ptr %t2868
  %r2871 = call i64 @rt_wadd(i64 %r2869, i64 %r2870, i64 7)
  store i64 %r2871, ptr %t2872
  %r2873 = load i64, ptr %t2872
  %r2874 = call i64 @rt_peek(i64 %r2873)
  store i64 %r2874, ptr %t2875
  %r2876 = load i64, ptr %t2849
  store i64 %r2876, ptr %t2877
  %r2878 = load i64, ptr %t2877
  %r2879 = call i64 @rt_peek(i64 %r2878)
  store i64 %r2879, ptr %t2880
  %r2881 = load i64, ptr %t2875
  %r2882 = load i64, ptr %t2880
  %r2883 = call i64 @rt_wadd(i64 %r2881, i64 %r2882, i64 7)
  store i64 %r2883, ptr %t2884
  %r2885 = load i64, ptr %t2884
  store i64 0, ptr %t2886
  %r2887 = load i64, ptr %t2886
  %r2888 = call i64 @rt_poke8(i64 %r2885,i64 %r2887)
  store i64 %r2888, ptr %t2889
  %r2890 = load i64, ptr %t2849
  store i64 %r2890, ptr %t2891
  store i64 16, ptr %t2892
  %r2893 = load i64, ptr %t2891
  %r2894 = load i64, ptr %t2892
  %r2895 = call i64 @rt_wadd(i64 %r2893, i64 %r2894, i64 7)
  store i64 %r2895, ptr %t2896
  %r2897 = load i64, ptr %t2896
  %r2898 = call i64 @rt_peek(i64 %r2897)
  store i64 %r2898, ptr %t2899
  %r2900 = load i64, ptr %t2899
  ret i64 %r2900
}
define i64 @rt_s_append(i64 %a75,i64 %a76,i64 %a77) {
entry:
  %t2901 = alloca i64
  %t2902 = alloca i64
  %t2903 = alloca i64
  %t2905 = alloca i64
  %t2908 = alloca i64
  %t2910 = alloca i64
  %t2912 = alloca i64
  %t2915 = alloca i64
  %t2917 = alloca i64
  %t2919 = alloca i64
  %t2920 = alloca i64
  %t2925 = alloca i64
  %t2933 = alloca i64
  %t2936 = alloca i64
  %t2938 = alloca i64
  %t2942 = alloca i64
  %t2945 = alloca i64
  %t2947 = alloca i64
  %t2948 = alloca i64
  %t2952 = alloca i64
  %t2955 = alloca i64
  %t2957 = alloca i64
  %t2961 = alloca i64
  %t2964 = alloca i64
  %t2967 = alloca i64
  %t2973 = alloca i64
  %t2928 = alloca i64
  %t2975 = alloca i64
  %t2978 = alloca i64
  %t2980 = alloca i64
  %t2984 = alloca i64
  %t2987 = alloca i64
  store i64 %a75, ptr %t2901
  store i64 %a76, ptr %t2902
  store i64 %a77, ptr %t2903
  %r2904 = load i64, ptr %t2901
  store i64 %r2904, ptr %t2905
  %r2906 = load i64, ptr %t2905
  %r2907 = call i64 @rt_sv_obj(i64 %r2906)
  store i64 %r2907, ptr %t2908
  %r2909 = load i64, ptr %t2908
  store i64 %r2909, ptr %t2910
  %r2911 = load i64, ptr %t2910
  store i64 %r2911, ptr %t2912
  %r2913 = load i64, ptr %t2912
  %r2914 = call i64 @rt_peek(i64 %r2913)
  store i64 %r2914, ptr %t2915
  %r2916 = load i64, ptr %t2915
  store i64 %r2916, ptr %t2917
  %r2918 = load i64, ptr %t2903
  store i64 %r2918, ptr %t2919
  store i64 0, ptr %t2920
  %r2921 = load i64, ptr %t2919
  %r2922 = load i64, ptr %t2920
  %r2923 = icmp sgt i64 %r2921, %r2922
  %r2924 = zext i1 %r2923 to i64
  store i64 %r2924, ptr %t2925
  %r2926 = load i64, ptr %t2925
  %r2927 = icmp ne i64 %r2926, 0
  store i64 zeroinitializer, ptr %t2928
  br i1 %r2927, label %L2929, label %L2931
L2929:
  %r2932 = load i64, ptr %t2910
  store i64 %r2932, ptr %t2933
  %r2934 = load i64, ptr %t2933
  %r2935 = load i64, ptr %t2917
  store i64 %r2935, ptr %t2936
  %r2937 = load i64, ptr %t2903
  store i64 %r2937, ptr %t2938
  %r2939 = load i64, ptr %t2936
  %r2940 = load i64, ptr %t2938
  %r2941 = call i64 @rt_wadd(i64 %r2939, i64 %r2940, i64 7)
  store i64 %r2941, ptr %t2942
  %r2943 = load i64, ptr %t2942
  %r2944 = call i64 @rt_s_reserve(i64 %r2934,i64 %r2943)
  store i64 %r2944, ptr %t2945
  %r2946 = load i64, ptr %t2910
  store i64 %r2946, ptr %t2947
  store i64 16, ptr %t2948
  %r2949 = load i64, ptr %t2947
  %r2950 = load i64, ptr %t2948
  %r2951 = call i64 @rt_wadd(i64 %r2949, i64 %r2950, i64 7)
  store i64 %r2951, ptr %t2952
  %r2953 = load i64, ptr %t2952
  %r2954 = call i64 @rt_peek(i64 %r2953)
  store i64 %r2954, ptr %t2955
  %r2956 = load i64, ptr %t2917
  store i64 %r2956, ptr %t2957
  %r2958 = load i64, ptr %t2955
  %r2959 = load i64, ptr %t2957
  %r2960 = call i64 @rt_wadd(i64 %r2958, i64 %r2959, i64 7)
  store i64 %r2960, ptr %t2961
  %r2962 = load i64, ptr %t2961
  %r2963 = load i64, ptr %t2902
  store i64 %r2963, ptr %t2964
  %r2965 = load i64, ptr %t2964
  %r2966 = load i64, ptr %t2903
  store i64 %r2966, ptr %t2967
  %r2968 = load i64, ptr %t2967
  %r2969 = load i64, ptr %t2961
  %r2970 = load i64, ptr %t2964
  %r2971 = load i64, ptr %t2967
  %r2972 = call i64 @memcpy(i64 %r2969, i64 %r2970, i64 %r2971)
  store i64 %r2972, ptr %t2973
  store i64 0, ptr %t2928
  br label %L2931
L2931:
  %r2974 = load i64, ptr %t2910
  store i64 %r2974, ptr %t2975
  %r2976 = load i64, ptr %t2975
  %r2977 = load i64, ptr %t2917
  store i64 %r2977, ptr %t2978
  %r2979 = load i64, ptr %t2903
  store i64 %r2979, ptr %t2980
  %r2981 = load i64, ptr %t2978
  %r2982 = load i64, ptr %t2980
  %r2983 = call i64 @rt_wadd(i64 %r2981, i64 %r2982, i64 7)
  store i64 %r2983, ptr %t2984
  %r2985 = load i64, ptr %t2984
  %r2986 = call i64 @rt_poke(i64 %r2976,i64 %r2985)
  store i64 %r2986, ptr %t2987
  ret i64 0
}
define i64 @rt_str_push_handle(i64 %a78,i64 %a79) {
entry:
  %t2988 = alloca i64
  %t2989 = alloca i64
  %t2991 = alloca i64
  %t2994 = alloca i64
  %t2997 = alloca i64
  %t2999 = alloca i64
  %t3001 = alloca i64
  %t3004 = alloca i64
  %t3006 = alloca i64
  %t3008 = alloca i64
  %t3011 = alloca i64
  %t3013 = alloca i64
  %t3015 = alloca i64
  %t3016 = alloca i64
  %t3021 = alloca i64
  %t3029 = alloca i64
  %t3032 = alloca i64
  %t3034 = alloca i64
  %t3038 = alloca i64
  %t3041 = alloca i64
  %t3043 = alloca i64
  %t3044 = alloca i64
  %t3048 = alloca i64
  %t3051 = alloca i64
  %t3053 = alloca i64
  %t3057 = alloca i64
  %t3060 = alloca i64
  %t3063 = alloca i64
  %t3064 = alloca i64
  %t3068 = alloca i64
  %t3071 = alloca i64
  %t3074 = alloca i64
  %t3080 = alloca i64
  %t3024 = alloca i64
  %t3082 = alloca i64
  %t3085 = alloca i64
  %t3087 = alloca i64
  %t3091 = alloca i64
  %t3094 = alloca i64
  %t3095 = alloca i64
  store i64 %a78, ptr %t2988
  store i64 %a79, ptr %t2989
  %r2990 = load i64, ptr %t2989
  store i64 %r2990, ptr %t2991
  %r2992 = load i64, ptr %t2991
  %r2993 = call i64 @rt_sv_obj(i64 %r2992)
  store i64 %r2993, ptr %t2994
  %r2995 = load i64, ptr %t2994
  %r2996 = call i64 @rt_peek(i64 %r2995)
  store i64 %r2996, ptr %t2997
  %r2998 = load i64, ptr %t2997
  store i64 %r2998, ptr %t2999
  %r3000 = load i64, ptr %t2988
  store i64 %r3000, ptr %t3001
  %r3002 = load i64, ptr %t3001
  %r3003 = call i64 @rt_sv_obj(i64 %r3002)
  store i64 %r3003, ptr %t3004
  %r3005 = load i64, ptr %t3004
  store i64 %r3005, ptr %t3006
  %r3007 = load i64, ptr %t3006
  store i64 %r3007, ptr %t3008
  %r3009 = load i64, ptr %t3008
  %r3010 = call i64 @rt_peek(i64 %r3009)
  store i64 %r3010, ptr %t3011
  %r3012 = load i64, ptr %t3011
  store i64 %r3012, ptr %t3013
  %r3014 = load i64, ptr %t2999
  store i64 %r3014, ptr %t3015
  store i64 0, ptr %t3016
  %r3017 = load i64, ptr %t3015
  %r3018 = load i64, ptr %t3016
  %r3019 = icmp sgt i64 %r3017, %r3018
  %r3020 = zext i1 %r3019 to i64
  store i64 %r3020, ptr %t3021
  %r3022 = load i64, ptr %t3021
  %r3023 = icmp ne i64 %r3022, 0
  store i64 zeroinitializer, ptr %t3024
  br i1 %r3023, label %L3025, label %L3027
L3025:
  %r3028 = load i64, ptr %t3006
  store i64 %r3028, ptr %t3029
  %r3030 = load i64, ptr %t3029
  %r3031 = load i64, ptr %t3013
  store i64 %r3031, ptr %t3032
  %r3033 = load i64, ptr %t2999
  store i64 %r3033, ptr %t3034
  %r3035 = load i64, ptr %t3032
  %r3036 = load i64, ptr %t3034
  %r3037 = call i64 @rt_wadd(i64 %r3035, i64 %r3036, i64 7)
  store i64 %r3037, ptr %t3038
  %r3039 = load i64, ptr %t3038
  %r3040 = call i64 @rt_s_reserve(i64 %r3030,i64 %r3039)
  store i64 %r3040, ptr %t3041
  %r3042 = load i64, ptr %t3006
  store i64 %r3042, ptr %t3043
  store i64 16, ptr %t3044
  %r3045 = load i64, ptr %t3043
  %r3046 = load i64, ptr %t3044
  %r3047 = call i64 @rt_wadd(i64 %r3045, i64 %r3046, i64 7)
  store i64 %r3047, ptr %t3048
  %r3049 = load i64, ptr %t3048
  %r3050 = call i64 @rt_peek(i64 %r3049)
  store i64 %r3050, ptr %t3051
  %r3052 = load i64, ptr %t3013
  store i64 %r3052, ptr %t3053
  %r3054 = load i64, ptr %t3051
  %r3055 = load i64, ptr %t3053
  %r3056 = call i64 @rt_wadd(i64 %r3054, i64 %r3055, i64 7)
  store i64 %r3056, ptr %t3057
  %r3058 = load i64, ptr %t3057
  %r3059 = load i64, ptr %t2989
  store i64 %r3059, ptr %t3060
  %r3061 = load i64, ptr %t3060
  %r3062 = call i64 @rt_sv_obj(i64 %r3061)
  store i64 %r3062, ptr %t3063
  store i64 16, ptr %t3064
  %r3065 = load i64, ptr %t3063
  %r3066 = load i64, ptr %t3064
  %r3067 = call i64 @rt_wadd(i64 %r3065, i64 %r3066, i64 7)
  store i64 %r3067, ptr %t3068
  %r3069 = load i64, ptr %t3068
  %r3070 = call i64 @rt_peek(i64 %r3069)
  store i64 %r3070, ptr %t3071
  %r3072 = load i64, ptr %t3071
  %r3073 = load i64, ptr %t2999
  store i64 %r3073, ptr %t3074
  %r3075 = load i64, ptr %t3074
  %r3076 = load i64, ptr %t3057
  %r3077 = load i64, ptr %t3071
  %r3078 = load i64, ptr %t3074
  %r3079 = call i64 @memcpy(i64 %r3076, i64 %r3077, i64 %r3078)
  store i64 %r3079, ptr %t3080
  store i64 0, ptr %t3024
  br label %L3027
L3027:
  %r3081 = load i64, ptr %t3006
  store i64 %r3081, ptr %t3082
  %r3083 = load i64, ptr %t3082
  %r3084 = load i64, ptr %t3013
  store i64 %r3084, ptr %t3085
  %r3086 = load i64, ptr %t2999
  store i64 %r3086, ptr %t3087
  %r3088 = load i64, ptr %t3085
  %r3089 = load i64, ptr %t3087
  %r3090 = call i64 @rt_wadd(i64 %r3088, i64 %r3089, i64 7)
  store i64 %r3090, ptr %t3091
  %r3092 = load i64, ptr %t3091
  %r3093 = call i64 @rt_poke(i64 %r3083,i64 %r3092)
  store i64 %r3093, ptr %t3094
  store i64 0, ptr %t3095
  %r3096 = load i64, ptr %t3095
  ret i64 %r3096
}
define i64 @rt_str_push_cstr(i64 %a80,i64 %a81) {
entry:
  %t3097 = alloca i64
  %t3098 = alloca i64
  %t3099 = alloca i64
  %t3101 = alloca i64
  %t3106 = alloca i64
  %t3108 = alloca i64
  %t3112 = alloca i64
  %t3115 = alloca i64
  %t3116 = alloca i64
  %t3121 = alloca i64
  %t3124 = alloca i64
  %t3128 = alloca i64
  %t3131 = alloca i64
  %t3134 = alloca i64
  %t3137 = alloca i64
  %t3140 = alloca i64
  %t3141 = alloca i64
  store i64 %a80, ptr %t3097
  store i64 %a81, ptr %t3098
  store i64 0, ptr %t3099
  %r3100 = load i64, ptr %t3099
  store i64 %r3100, ptr %t3101
  br label %L3102
L3102:
  %r3105 = load i64, ptr %t3098
  store i64 %r3105, ptr %t3106
  %r3107 = load i64, ptr %t3101
  store i64 %r3107, ptr %t3108
  %r3109 = load i64, ptr %t3106
  %r3110 = load i64, ptr %t3108
  %r3111 = call i64 @rt_wadd(i64 %r3109, i64 %r3110, i64 7)
  store i64 %r3111, ptr %t3112
  %r3113 = load i64, ptr %t3112
  %r3114 = call i64 @rt_peek8(i64 %r3113)
  store i64 %r3114, ptr %t3115
  store i64 0, ptr %t3116
  %r3117 = load i64, ptr %t3115
  %r3118 = load i64, ptr %t3116
  %r3119 = icmp ne i64 %r3117, %r3118
  %r3120 = zext i1 %r3119 to i64
  store i64 %r3120, ptr %t3121
  %r3122 = load i64, ptr %t3121
  %r3123 = icmp ne i64 %r3122, 0
  br i1 %r3123, label %L3103, label %L3104
L3103:
  store i64 1, ptr %t3124
  %r3125 = load i64, ptr %t3101
  %r3126 = load i64, ptr %t3124
  %r3127 = call i64 @rt_wadd(i64 %r3125, i64 %r3126, i64 7)
  store i64 %r3127, ptr %t3128
  %r3129 = load i64, ptr %t3128
  store i64 %r3129, ptr %t3101
  br label %L3102
L3104:
  %r3130 = load i64, ptr %t3097
  store i64 %r3130, ptr %t3131
  %r3132 = load i64, ptr %t3131
  %r3133 = load i64, ptr %t3098
  store i64 %r3133, ptr %t3134
  %r3135 = load i64, ptr %t3134
  %r3136 = load i64, ptr %t3101
  store i64 %r3136, ptr %t3137
  %r3138 = load i64, ptr %t3137
  %r3139 = call i64 @rt_s_append(i64 %r3132,i64 %r3135,i64 %r3138)
  store i64 %r3139, ptr %t3140
  store i64 0, ptr %t3141
  %r3142 = load i64, ptr %t3141
  ret i64 %r3142
}
define i64 @rt_push_digits(i64 %a82,i64 %a83) {
entry:
  %t3143 = alloca i64
  %t3144 = alloca i64
  %t3146 = alloca i64
  %t3147 = alloca i64
  %t3152 = alloca i64
  %t3160 = alloca i64
  %t3163 = alloca i64
  %t3164 = alloca i64
  %t3168 = alloca i64
  %t3171 = alloca i64
  %t3155 = alloca i64
  %t3173 = alloca i64
  %t3175 = alloca i64
  %t3177 = alloca i64
  %t3178 = alloca i64
  %t3182 = alloca i64
  %t3186 = alloca i64
  %t3189 = alloca i64
  store i64 %a82, ptr %t3143
  store i64 %a83, ptr %t3144
  %r3145 = load i64, ptr %t3144
  store i64 %r3145, ptr %t3146
  store i64 10, ptr %t3147
  %r3148 = load i64, ptr %t3146
  %r3149 = load i64, ptr %t3147
  %r3150 = icmp sge i64 %r3148, %r3149
  %r3151 = zext i1 %r3150 to i64
  store i64 %r3151, ptr %t3152
  %r3153 = load i64, ptr %t3152
  %r3154 = icmp ne i64 %r3153, 0
  store i64 zeroinitializer, ptr %t3155
  br i1 %r3154, label %L3156, label %L3158
L3156:
  %r3159 = load i64, ptr %t3143
  store i64 %r3159, ptr %t3160
  %r3161 = load i64, ptr %t3160
  %r3162 = load i64, ptr %t3144
  store i64 %r3162, ptr %t3163
  store i64 10, ptr %t3164
  %r3165 = load i64, ptr %t3163
  %r3166 = load i64, ptr %t3164
  %r3167 = call i64 @rt_wquotient(i64 %r3165, i64 %r3166, i64 7)
  store i64 %r3167, ptr %t3168
  %r3169 = load i64, ptr %t3168
  %r3170 = call i64 @rt_push_digits(i64 %r3161,i64 %r3169)
  store i64 %r3170, ptr %t3171
  store i64 0, ptr %t3155
  br label %L3158
L3158:
  %r3172 = load i64, ptr %t3143
  store i64 %r3172, ptr %t3173
  %r3174 = load i64, ptr %t3173
  store i64 48, ptr %t3175
  %r3176 = load i64, ptr %t3144
  store i64 %r3176, ptr %t3177
  store i64 10, ptr %t3178
  %r3179 = load i64, ptr %t3177
  %r3180 = load i64, ptr %t3178
  %r3181 = call i64 @rt_wremainder(i64 %r3179, i64 %r3180, i64 7)
  store i64 %r3181, ptr %t3182
  %r3183 = load i64, ptr %t3175
  %r3184 = load i64, ptr %t3182
  %r3185 = call i64 @rt_wadd(i64 %r3183, i64 %r3184, i64 7)
  store i64 %r3185, ptr %t3186
  %r3187 = load i64, ptr %t3186
  %r3188 = call i64 @rt_str_push_byte(i64 %r3174,i64 %r3187)
  store i64 %r3188, ptr %t3189
  ret i64 0
}
define i64 @rt_push_digits_neg(i64 %a84,i64 %a85) {
entry:
  %t3190 = alloca i64
  %t3191 = alloca i64
  %t3193 = alloca i64
  %t3194 = alloca i64
  %t3199 = alloca i64
  %t3207 = alloca i64
  %t3210 = alloca i64
  %t3211 = alloca i64
  %t3215 = alloca i64
  %t3218 = alloca i64
  %t3202 = alloca i64
  %t3220 = alloca i64
  %t3222 = alloca i64
  %t3224 = alloca i64
  %t3225 = alloca i64
  %t3229 = alloca i64
  %t3233 = alloca i64
  %t3236 = alloca i64
  store i64 %a84, ptr %t3190
  store i64 %a85, ptr %t3191
  %r3192 = load i64, ptr %t3191
  store i64 %r3192, ptr %t3193
  store i64 -10, ptr %t3194
  %r3195 = load i64, ptr %t3193
  %r3196 = load i64, ptr %t3194
  %r3197 = icmp sle i64 %r3195, %r3196
  %r3198 = zext i1 %r3197 to i64
  store i64 %r3198, ptr %t3199
  %r3200 = load i64, ptr %t3199
  %r3201 = icmp ne i64 %r3200, 0
  store i64 zeroinitializer, ptr %t3202
  br i1 %r3201, label %L3203, label %L3205
L3203:
  %r3206 = load i64, ptr %t3190
  store i64 %r3206, ptr %t3207
  %r3208 = load i64, ptr %t3207
  %r3209 = load i64, ptr %t3191
  store i64 %r3209, ptr %t3210
  store i64 10, ptr %t3211
  %r3212 = load i64, ptr %t3210
  %r3213 = load i64, ptr %t3211
  %r3214 = call i64 @rt_wquotient(i64 %r3212, i64 %r3213, i64 7)
  store i64 %r3214, ptr %t3215
  %r3216 = load i64, ptr %t3215
  %r3217 = call i64 @rt_push_digits_neg(i64 %r3208,i64 %r3216)
  store i64 %r3217, ptr %t3218
  store i64 0, ptr %t3202
  br label %L3205
L3205:
  %r3219 = load i64, ptr %t3190
  store i64 %r3219, ptr %t3220
  %r3221 = load i64, ptr %t3220
  store i64 48, ptr %t3222
  %r3223 = load i64, ptr %t3191
  store i64 %r3223, ptr %t3224
  store i64 10, ptr %t3225
  %r3226 = load i64, ptr %t3224
  %r3227 = load i64, ptr %t3225
  %r3228 = call i64 @rt_wremainder(i64 %r3226, i64 %r3227, i64 7)
  store i64 %r3228, ptr %t3229
  %r3230 = load i64, ptr %t3222
  %r3231 = load i64, ptr %t3229
  %r3232 = call i64 @rt_wsub(i64 %r3230, i64 %r3231, i64 7)
  store i64 %r3232, ptr %t3233
  %r3234 = load i64, ptr %t3233
  %r3235 = call i64 @rt_str_push_byte(i64 %r3221,i64 %r3234)
  store i64 %r3235, ptr %t3236
  ret i64 0
}
define i64 @rt_push_digits_unsigned(i64 %a86,i64 %a87) {
entry:
  %t3237 = alloca i64
  %t3238 = alloca i64
  %t3240 = alloca i64
  %t3241 = alloca i64
  %t3246 = alloca i64
  %t3254 = alloca i64
  %t3257 = alloca i64
  %t3260 = alloca i64
  %t3249 = alloca i64
  %t3263 = alloca i64
  %t3267 = alloca i64
  %t3269 = alloca i64
  %t3271 = alloca i64
  %t3275 = alloca i64
  %t3277 = alloca i64
  %t3279 = alloca i64
  %t3282 = alloca i64
  %t3285 = alloca i64
  %t3287 = alloca i64
  %t3289 = alloca i64
  %t3291 = alloca i64
  %t3295 = alloca i64
  %t3298 = alloca i64
  store i64 %a86, ptr %t3237
  store i64 %a87, ptr %t3238
  %r3239 = load i64, ptr %t3238
  store i64 %r3239, ptr %t3240
  store i64 0, ptr %t3241
  %r3242 = load i64, ptr %t3240
  %r3243 = load i64, ptr %t3241
  %r3244 = icmp sge i64 %r3242, %r3243
  %r3245 = zext i1 %r3244 to i64
  store i64 %r3245, ptr %t3246
  %r3247 = load i64, ptr %t3246
  %r3248 = icmp ne i64 %r3247, 0
  store i64 zeroinitializer, ptr %t3249
  br i1 %r3248, label %L3250, label %L3252
L3250:
  %r3253 = load i64, ptr %t3237
  store i64 %r3253, ptr %t3254
  %r3255 = load i64, ptr %t3254
  %r3256 = load i64, ptr %t3238
  store i64 %r3256, ptr %t3257
  %r3258 = load i64, ptr %t3257
  %r3259 = call i64 @rt_push_digits(i64 %r3255,i64 %r3258)
  store i64 %r3259, ptr %t3260
  ret i64 0
L3261:
  store i64 0, ptr %t3249
  br label %L3252
L3252:
  %r3262 = load i64, ptr %t3238
  store i64 %r3262, ptr %t3263
  %r3264 = load i64, ptr %t3263
  %r3265 = load i64, ptr %t3263
  %r3266 = call i64 @tr_udiv10(i64 %r3265)
  store i64 %r3266, ptr %t3267
  %r3268 = load i64, ptr %t3267
  store i64 %r3268, ptr %t3269
  %r3270 = load i64, ptr %t3238
  store i64 %r3270, ptr %t3271
  %r3272 = load i64, ptr %t3271
  %r3273 = load i64, ptr %t3271
  %r3274 = call i64 @tr_urem10(i64 %r3273)
  store i64 %r3274, ptr %t3275
  %r3276 = load i64, ptr %t3275
  store i64 %r3276, ptr %t3277
  %r3278 = load i64, ptr %t3237
  store i64 %r3278, ptr %t3279
  %r3280 = load i64, ptr %t3279
  %r3281 = load i64, ptr %t3269
  store i64 %r3281, ptr %t3282
  %r3283 = load i64, ptr %t3282
  %r3284 = call i64 @rt_push_digits(i64 %r3280,i64 %r3283)
  store i64 %r3284, ptr %t3285
  %r3286 = load i64, ptr %t3237
  store i64 %r3286, ptr %t3287
  %r3288 = load i64, ptr %t3287
  store i64 48, ptr %t3289
  %r3290 = load i64, ptr %t3277
  store i64 %r3290, ptr %t3291
  %r3292 = load i64, ptr %t3289
  %r3293 = load i64, ptr %t3291
  %r3294 = call i64 @rt_wadd(i64 %r3292, i64 %r3293, i64 7)
  store i64 %r3294, ptr %t3295
  %r3296 = load i64, ptr %t3295
  %r3297 = call i64 @rt_str_push_byte(i64 %r3288,i64 %r3296)
  store i64 %r3297, ptr %t3298
  ret i64 0
}
define i64 @rt_push_float(i64 %a88,i64 %a89,i64 %a90) {
entry:
  %t3299 = alloca i64
  %t3300 = alloca i64
  %t3301 = alloca i64
  %t3303 = alloca i64
  %t3305 = alloca i64
  %t3307 = alloca i64
  %t3308 = alloca i64
  %t3313 = alloca i64
  %t3321 = alloca i64
  %t3325 = alloca i64
  %t3316 = alloca i64
  %t3328 = alloca i64
  %t3332 = alloca i64
  %t3334 = alloca i64
  %t3336 = alloca i64
  %t3337 = alloca i64
  %t3342 = alloca i64
  %t3350 = alloca i64
  %t3352 = alloca i64
  %t3355 = alloca i64
  %t3357 = alloca i64
  %t3359 = alloca i64
  %t3362 = alloca i64
  %t3364 = alloca i64
  %t3366 = alloca i64
  %t3369 = alloca i64
  %t3345 = alloca i64
  %t3372 = alloca i64
  %t3373 = alloca i64
  %t3378 = alloca i64
  %t3386 = alloca i64
  %t3388 = alloca i64
  %t3391 = alloca i64
  %t3381 = alloca i64
  %t3393 = alloca i64
  %t3394 = alloca i64
  %t3399 = alloca i64
  %t3407 = alloca i64
  %t3409 = alloca i64
  %t3412 = alloca i64
  %t3414 = alloca i64
  %t3416 = alloca i64
  %t3419 = alloca i64
  %t3421 = alloca i64
  %t3423 = alloca i64
  %t3426 = alloca i64
  %t3402 = alloca i64
  %t3428 = alloca i64
  %t3430 = alloca i64
  %t3433 = alloca i64
  %t3435 = alloca i64
  %t3436 = alloca i64
  %t3438 = alloca i64
  %t3439 = alloca i64
  %t3441 = alloca i64
  %t3446 = alloca i64
  %t3450 = alloca i64
  %t3452 = alloca i64
  %t3455 = alloca i64
  %t3458 = alloca i64
  %t3465 = alloca i64
  %t3467 = alloca i64
  %t3471 = alloca i64
  %t3473 = alloca i64
  %t3475 = alloca i64
  %t3478 = alloca i64
  %t3481 = alloca i64
  %t3487 = alloca i64
  %t3489 = alloca i64
  %t3491 = alloca i64
  %t3492 = alloca i64
  %t3497 = alloca i64
  %t3499 = alloca i64
  %t3505 = alloca i64
  %t3506 = alloca i64
  %t3511 = alloca i64
  %t3519 = alloca i64
  %t3521 = alloca i64
  %t3525 = alloca i64
  %t3515 = alloca i64
  %t3528 = alloca i64
  %t3531 = alloca i64
  %t3534 = alloca i64
  %t3536 = alloca i64
  store i64 %a88, ptr %t3299
  store i64 %a89, ptr %t3300
  store i64 %a90, ptr %t3301
  %r3302 = load i64, ptr %t3300
  store i64 %r3302, ptr %t3303
  %r3304 = load i64, ptr %t3303
  store i64 %r3304, ptr %t3305
  %r3306 = load i64, ptr %t3301
  store i64 %r3306, ptr %t3307
  store i64 0, ptr %t3308
  %r3309 = load i64, ptr %t3307
  %r3310 = load i64, ptr %t3308
  %r3311 = icmp ne i64 %r3309, %r3310
  %r3312 = zext i1 %r3311 to i64
  store i64 %r3312, ptr %t3313
  %r3314 = load i64, ptr %t3313
  %r3315 = icmp ne i64 %r3314, 0
  store i64 zeroinitializer, ptr %t3316
  br i1 %r3315, label %L3317, label %L3319
L3317:
  %r3320 = load i64, ptr %t3300
  store i64 %r3320, ptr %t3321
  %r3322 = load i64, ptr %t3321
  %r3323 = load i64, ptr %t3321
  %r3324 = call i64 @tr_fwiden(i64 %r3323)
  store i64 %r3324, ptr %t3325
  %r3326 = load i64, ptr %t3325
  store i64 %r3326, ptr %t3305
  store i64 0, ptr %t3316
  br label %L3319
L3319:
  %r3327 = load i64, ptr %t3305
  store i64 %r3327, ptr %t3328
  %r3329 = load i64, ptr %t3328
  %r3330 = load i64, ptr %t3328
  %r3331 = call i64 @tr_fclass(i64 %r3330)
  store i64 %r3331, ptr %t3332
  %r3333 = load i64, ptr %t3332
  store i64 %r3333, ptr %t3334
  %r3335 = load i64, ptr %t3334
  store i64 %r3335, ptr %t3336
  store i64 1, ptr %t3337
  %r3338 = load i64, ptr %t3336
  %r3339 = load i64, ptr %t3337
  %r3340 = icmp eq i64 %r3338, %r3339
  %r3341 = zext i1 %r3340 to i64
  store i64 %r3341, ptr %t3342
  %r3343 = load i64, ptr %t3342
  %r3344 = icmp ne i64 %r3343, 0
  store i64 zeroinitializer, ptr %t3345
  br i1 %r3344, label %L3346, label %L3348
L3346:
  %r3349 = load i64, ptr %t3299
  store i64 %r3349, ptr %t3350
  %r3351 = load i64, ptr %t3350
  store i64 78, ptr %t3352
  %r3353 = load i64, ptr %t3352
  %r3354 = call i64 @rt_str_push_byte(i64 %r3351,i64 %r3353)
  store i64 %r3354, ptr %t3355
  %r3356 = load i64, ptr %t3299
  store i64 %r3356, ptr %t3357
  %r3358 = load i64, ptr %t3357
  store i64 97, ptr %t3359
  %r3360 = load i64, ptr %t3359
  %r3361 = call i64 @rt_str_push_byte(i64 %r3358,i64 %r3360)
  store i64 %r3361, ptr %t3362
  %r3363 = load i64, ptr %t3299
  store i64 %r3363, ptr %t3364
  %r3365 = load i64, ptr %t3364
  store i64 78, ptr %t3366
  %r3367 = load i64, ptr %t3366
  %r3368 = call i64 @rt_str_push_byte(i64 %r3365,i64 %r3367)
  store i64 %r3368, ptr %t3369
  ret i64 0
L3370:
  store i64 0, ptr %t3345
  br label %L3348
L3348:
  %r3371 = load i64, ptr %t3334
  store i64 %r3371, ptr %t3372
  store i64 3, ptr %t3373
  %r3374 = load i64, ptr %t3372
  %r3375 = load i64, ptr %t3373
  %r3376 = icmp eq i64 %r3374, %r3375
  %r3377 = zext i1 %r3376 to i64
  store i64 %r3377, ptr %t3378
  %r3379 = load i64, ptr %t3378
  %r3380 = icmp ne i64 %r3379, 0
  store i64 zeroinitializer, ptr %t3381
  br i1 %r3380, label %L3382, label %L3384
L3382:
  %r3385 = load i64, ptr %t3299
  store i64 %r3385, ptr %t3386
  %r3387 = load i64, ptr %t3386
  store i64 45, ptr %t3388
  %r3389 = load i64, ptr %t3388
  %r3390 = call i64 @rt_str_push_byte(i64 %r3387,i64 %r3389)
  store i64 %r3390, ptr %t3391
  store i64 0, ptr %t3381
  br label %L3384
L3384:
  %r3392 = load i64, ptr %t3334
  store i64 %r3392, ptr %t3393
  store i64 2, ptr %t3394
  %r3395 = load i64, ptr %t3393
  %r3396 = load i64, ptr %t3394
  %r3397 = icmp sge i64 %r3395, %r3396
  %r3398 = zext i1 %r3397 to i64
  store i64 %r3398, ptr %t3399
  %r3400 = load i64, ptr %t3399
  %r3401 = icmp ne i64 %r3400, 0
  store i64 zeroinitializer, ptr %t3402
  br i1 %r3401, label %L3403, label %L3405
L3403:
  %r3406 = load i64, ptr %t3299
  store i64 %r3406, ptr %t3407
  %r3408 = load i64, ptr %t3407
  store i64 105, ptr %t3409
  %r3410 = load i64, ptr %t3409
  %r3411 = call i64 @rt_str_push_byte(i64 %r3408,i64 %r3410)
  store i64 %r3411, ptr %t3412
  %r3413 = load i64, ptr %t3299
  store i64 %r3413, ptr %t3414
  %r3415 = load i64, ptr %t3414
  store i64 110, ptr %t3416
  %r3417 = load i64, ptr %t3416
  %r3418 = call i64 @rt_str_push_byte(i64 %r3415,i64 %r3417)
  store i64 %r3418, ptr %t3419
  %r3420 = load i64, ptr %t3299
  store i64 %r3420, ptr %t3421
  %r3422 = load i64, ptr %t3421
  store i64 102, ptr %t3423
  %r3424 = load i64, ptr %t3423
  %r3425 = call i64 @rt_str_push_byte(i64 %r3422,i64 %r3424)
  store i64 %r3425, ptr %t3426
  ret i64 0
L3427:
  store i64 0, ptr %t3402
  br label %L3405
L3405:
  store i64 0, ptr %t3428
  %r3429 = load i64, ptr %t3428
  store i64 48, ptr %t3430
  %r3431 = load i64, ptr %t3430
  %r3432 = call i64 @rt_resize(i64 %r3429,i64 %r3431)
  store i64 %r3432, ptr %t3433
  %r3434 = load i64, ptr %t3433
  store i64 %r3434, ptr %t3435
  store i64 1, ptr %t3436
  %r3437 = load i64, ptr %t3436
  store i64 %r3437, ptr %t3438
  store i64 1, ptr %t3439
  %r3440 = load i64, ptr %t3439
  store i64 %r3440, ptr %t3441
  br label %L3442
L3442:
  %r3445 = load i64, ptr %t3441
  store i64 %r3445, ptr %t3446
  %r3447 = load i64, ptr %t3446
  %r3448 = icmp ne i64 %r3447, 0
  br i1 %r3448, label %L3443, label %L3444
L3443:
  %r3449 = load i64, ptr %t3435
  store i64 %r3449, ptr %t3450
  %r3451 = load i64, ptr %t3450
  store i64 48, ptr %t3452
  %r3453 = load i64, ptr %t3452
  %r3454 = load i64, ptr %t3438
  store i64 %r3454, ptr %t3455
  %r3456 = load i64, ptr %t3455
  %r3457 = load i64, ptr %t3305
  store i64 %r3457, ptr %t3458
  %r3459 = load i64, ptr %t3458
  %r3460 = load i64, ptr %t3450
  %r3461 = load i64, ptr %t3452
  %r3462 = load i64, ptr %t3455
  %r3463 = load i64, ptr %t3458
  %r3464 = call i64 @tr_fmt_g(i64 %r3460, i64 %r3461, i64 %r3462, i64 %r3463)
  store i64 %r3464, ptr %t3465
  %r3466 = load i64, ptr %t3435
  store i64 %r3466, ptr %t3467
  %r3468 = load i64, ptr %t3467
  %r3469 = load i64, ptr %t3467
  %r3470 = call i64 @tr_strtod(i64 %r3469)
  store i64 %r3470, ptr %t3471
  %r3472 = load i64, ptr %t3471
  store i64 %r3472, ptr %t3473
  %r3474 = load i64, ptr %t3473
  store i64 %r3474, ptr %t3475
  %r3476 = load i64, ptr %t3475
  %r3477 = load i64, ptr %t3305
  store i64 %r3477, ptr %t3478
  %r3479 = load i64, ptr %t3478
  %r3480 = load i64, ptr %t3301
  store i64 %r3480, ptr %t3481
  %r3482 = load i64, ptr %t3481
  %r3483 = load i64, ptr %t3475
  %r3484 = load i64, ptr %t3478
  %r3485 = load i64, ptr %t3481
  %r3486 = call i64 @tr_fsame(i64 %r3483, i64 %r3484, i64 %r3485)
  store i64 %r3486, ptr %t3487
  %r3488 = load i64, ptr %t3487
  store i64 %r3488, ptr %t3489
  %r3490 = load i64, ptr %t3489
  store i64 %r3490, ptr %t3491
  store i64 0, ptr %t3492
  %r3493 = load i64, ptr %t3491
  %r3494 = load i64, ptr %t3492
  %r3495 = icmp ne i64 %r3493, %r3494
  %r3496 = zext i1 %r3495 to i64
  store i64 %r3496, ptr %t3497
  %r3498 = load i64, ptr %t3497
  store i64 %r3498, ptr %t3499
  %r3500 = load i64, ptr %t3499
  %r3501 = icmp ne i64 %r3500, 0
  br i1 %r3501, label %L3503, label %L3502
L3502:
  %r3504 = load i64, ptr %t3438
  store i64 %r3504, ptr %t3505
  store i64 17, ptr %t3506
  %r3507 = load i64, ptr %t3505
  %r3508 = load i64, ptr %t3506
  %r3509 = icmp sge i64 %r3507, %r3508
  %r3510 = zext i1 %r3509 to i64
  store i64 %r3510, ptr %t3511
  %r3512 = load i64, ptr %t3511
  store i64 %r3512, ptr %t3499
  br label %L3503
L3503:
  %r3513 = load i64, ptr %t3499
  %r3514 = icmp ne i64 %r3513, 0
  store i64 zeroinitializer, ptr %t3515
  br i1 %r3514, label %L3516, label %L3517
L3516:
  store i64 0, ptr %t3519
  %r3520 = load i64, ptr %t3519
  store i64 %r3520, ptr %t3441
  store i64 0, ptr %t3515
  br label %L3518
L3517:
  store i64 1, ptr %t3521
  %r3522 = load i64, ptr %t3438
  %r3523 = load i64, ptr %t3521
  %r3524 = call i64 @rt_wadd(i64 %r3522, i64 %r3523, i64 7)
  store i64 %r3524, ptr %t3525
  %r3526 = load i64, ptr %t3525
  store i64 %r3526, ptr %t3438
  store i64 0, ptr %t3515
  br label %L3518
L3518:
  br label %L3442
L3444:
  %r3527 = load i64, ptr %t3299
  store i64 %r3527, ptr %t3528
  %r3529 = load i64, ptr %t3528
  %r3530 = load i64, ptr %t3435
  store i64 %r3530, ptr %t3531
  %r3532 = load i64, ptr %t3531
  %r3533 = call i64 @rt_str_push_cstr(i64 %r3529,i64 %r3532)
  store i64 %r3533, ptr %t3534
  %r3535 = load i64, ptr %t3435
  store i64 %r3535, ptr %t3536
  %r3537 = load i64, ptr %t3536
  %r3538 = load i64, ptr %t3536
  call void @free(i64 %r3538)
  ret i64 0
}
define i64 @rt_str_push_value(i64 %a91,i64 %a92,i64 %a93) {
entry:
  %t3539 = alloca i64
  %t3540 = alloca i64
  %t3541 = alloca i64
  %t3543 = alloca i64
  %t3544 = alloca i64
  %t3549 = alloca i64
  %t3557 = alloca i64
  %t3560 = alloca i64
  %t3563 = alloca i64
  %t3552 = alloca i64
  %t3567 = alloca i64
  %t3568 = alloca i64
  %t3573 = alloca i64
  %t3581 = alloca i64
  %t3584 = alloca i64
  %t3587 = alloca i64
  %t3576 = alloca i64
  %t3591 = alloca i64
  %t3592 = alloca i64
  %t3597 = alloca i64
  %t3605 = alloca i64
  %t3606 = alloca i64
  %t3611 = alloca i64
  %t3619 = alloca i64
  %t3621 = alloca i64
  %t3624 = alloca i64
  %t3626 = alloca i64
  %t3628 = alloca i64
  %t3631 = alloca i64
  %t3633 = alloca i64
  %t3635 = alloca i64
  %t3638 = alloca i64
  %t3640 = alloca i64
  %t3642 = alloca i64
  %t3645 = alloca i64
  %t3647 = alloca i64
  %t3649 = alloca i64
  %t3652 = alloca i64
  %t3654 = alloca i64
  %t3656 = alloca i64
  %t3659 = alloca i64
  %t3661 = alloca i64
  %t3663 = alloca i64
  %t3666 = alloca i64
  %t3668 = alloca i64
  %t3670 = alloca i64
  %t3673 = alloca i64
  %t3675 = alloca i64
  %t3677 = alloca i64
  %t3680 = alloca i64
  %t3614 = alloca i64
  %t3681 = alloca i64
  %t3600 = alloca i64
  %t3685 = alloca i64
  %t3686 = alloca i64
  %t3691 = alloca i64
  %t3699 = alloca i64
  %t3702 = alloca i64
  %t3705 = alloca i64
  %t3706 = alloca i64
  %t3694 = alloca i64
  %t3710 = alloca i64
  %t3711 = alloca i64
  %t3716 = alloca i64
  %t3724 = alloca i64
  %t3727 = alloca i64
  %t3729 = alloca i64
  %t3732 = alloca i64
  %t3733 = alloca i64
  %t3719 = alloca i64
  %t3737 = alloca i64
  %t3738 = alloca i64
  %t3743 = alloca i64
  %t3751 = alloca i64
  %t3754 = alloca i64
  %t3756 = alloca i64
  %t3759 = alloca i64
  %t3760 = alloca i64
  %t3746 = alloca i64
  %t3764 = alloca i64
  %t3765 = alloca i64
  %t3770 = alloca i64
  %t3778 = alloca i64
  %t3780 = alloca i64
  %t3783 = alloca i64
  %t3785 = alloca i64
  %t3788 = alloca i64
  %t3791 = alloca i64
  %t3792 = alloca i64
  %t3773 = alloca i64
  %t3796 = alloca i64
  %t3799 = alloca i64
  %t3802 = alloca i64
  %t3803 = alloca i64
  store i64 %a91, ptr %t3539
  store i64 %a92, ptr %t3540
  store i64 %a93, ptr %t3541
  %r3542 = load i64, ptr %t3540
  store i64 %r3542, ptr %t3543
  store i64 3, ptr %t3544
  %r3545 = load i64, ptr %t3543
  %r3546 = load i64, ptr %t3544
  %r3547 = icmp eq i64 %r3545, %r3546
  %r3548 = zext i1 %r3547 to i64
  store i64 %r3548, ptr %t3549
  %r3550 = load i64, ptr %t3549
  %r3551 = icmp ne i64 %r3550, 0
  store i64 zeroinitializer, ptr %t3552
  br i1 %r3551, label %L3553, label %L3555
L3553:
  %r3556 = load i64, ptr %t3539
  store i64 %r3556, ptr %t3557
  %r3558 = load i64, ptr %t3557
  %r3559 = load i64, ptr %t3541
  store i64 %r3559, ptr %t3560
  %r3561 = load i64, ptr %t3560
  %r3562 = call i64 @rt_str_push_handle(i64 %r3558,i64 %r3561)
  store i64 %r3562, ptr %t3563
  %r3564 = load i64, ptr %t3563
  ret i64 %r3564
L3565:
  store i64 0, ptr %t3552
  br label %L3555
L3555:
  %r3566 = load i64, ptr %t3540
  store i64 %r3566, ptr %t3567
  store i64 2, ptr %t3568
  %r3569 = load i64, ptr %t3567
  %r3570 = load i64, ptr %t3568
  %r3571 = icmp eq i64 %r3569, %r3570
  %r3572 = zext i1 %r3571 to i64
  store i64 %r3572, ptr %t3573
  %r3574 = load i64, ptr %t3573
  %r3575 = icmp ne i64 %r3574, 0
  store i64 zeroinitializer, ptr %t3576
  br i1 %r3575, label %L3577, label %L3579
L3577:
  %r3580 = load i64, ptr %t3539
  store i64 %r3580, ptr %t3581
  %r3582 = load i64, ptr %t3581
  %r3583 = load i64, ptr %t3541
  store i64 %r3583, ptr %t3584
  %r3585 = load i64, ptr %t3584
  %r3586 = call i64 @rt_str_push_char(i64 %r3582,i64 %r3585)
  store i64 %r3586, ptr %t3587
  %r3588 = load i64, ptr %t3587
  ret i64 %r3588
L3589:
  store i64 0, ptr %t3576
  br label %L3579
L3579:
  %r3590 = load i64, ptr %t3540
  store i64 %r3590, ptr %t3591
  store i64 1, ptr %t3592
  %r3593 = load i64, ptr %t3591
  %r3594 = load i64, ptr %t3592
  %r3595 = icmp eq i64 %r3593, %r3594
  %r3596 = zext i1 %r3595 to i64
  store i64 %r3596, ptr %t3597
  %r3598 = load i64, ptr %t3597
  %r3599 = icmp ne i64 %r3598, 0
  store i64 zeroinitializer, ptr %t3600
  br i1 %r3599, label %L3601, label %L3603
L3601:
  %r3604 = load i64, ptr %t3541
  store i64 %r3604, ptr %t3605
  store i64 0, ptr %t3606
  %r3607 = load i64, ptr %t3605
  %r3608 = load i64, ptr %t3606
  %r3609 = icmp ne i64 %r3607, %r3608
  %r3610 = zext i1 %r3609 to i64
  store i64 %r3610, ptr %t3611
  %r3612 = load i64, ptr %t3611
  %r3613 = icmp ne i64 %r3612, 0
  store i64 zeroinitializer, ptr %t3614
  br i1 %r3613, label %L3615, label %L3616
L3615:
  %r3618 = load i64, ptr %t3539
  store i64 %r3618, ptr %t3619
  %r3620 = load i64, ptr %t3619
  store i64 116, ptr %t3621
  %r3622 = load i64, ptr %t3621
  %r3623 = call i64 @rt_str_push_byte(i64 %r3620,i64 %r3622)
  store i64 %r3623, ptr %t3624
  %r3625 = load i64, ptr %t3539
  store i64 %r3625, ptr %t3626
  %r3627 = load i64, ptr %t3626
  store i64 114, ptr %t3628
  %r3629 = load i64, ptr %t3628
  %r3630 = call i64 @rt_str_push_byte(i64 %r3627,i64 %r3629)
  store i64 %r3630, ptr %t3631
  %r3632 = load i64, ptr %t3539
  store i64 %r3632, ptr %t3633
  %r3634 = load i64, ptr %t3633
  store i64 117, ptr %t3635
  %r3636 = load i64, ptr %t3635
  %r3637 = call i64 @rt_str_push_byte(i64 %r3634,i64 %r3636)
  store i64 %r3637, ptr %t3638
  %r3639 = load i64, ptr %t3539
  store i64 %r3639, ptr %t3640
  %r3641 = load i64, ptr %t3640
  store i64 101, ptr %t3642
  %r3643 = load i64, ptr %t3642
  %r3644 = call i64 @rt_str_push_byte(i64 %r3641,i64 %r3643)
  store i64 %r3644, ptr %t3645
  store i64 0, ptr %t3614
  br label %L3617
L3616:
  %r3646 = load i64, ptr %t3539
  store i64 %r3646, ptr %t3647
  %r3648 = load i64, ptr %t3647
  store i64 102, ptr %t3649
  %r3650 = load i64, ptr %t3649
  %r3651 = call i64 @rt_str_push_byte(i64 %r3648,i64 %r3650)
  store i64 %r3651, ptr %t3652
  %r3653 = load i64, ptr %t3539
  store i64 %r3653, ptr %t3654
  %r3655 = load i64, ptr %t3654
  store i64 97, ptr %t3656
  %r3657 = load i64, ptr %t3656
  %r3658 = call i64 @rt_str_push_byte(i64 %r3655,i64 %r3657)
  store i64 %r3658, ptr %t3659
  %r3660 = load i64, ptr %t3539
  store i64 %r3660, ptr %t3661
  %r3662 = load i64, ptr %t3661
  store i64 108, ptr %t3663
  %r3664 = load i64, ptr %t3663
  %r3665 = call i64 @rt_str_push_byte(i64 %r3662,i64 %r3664)
  store i64 %r3665, ptr %t3666
  %r3667 = load i64, ptr %t3539
  store i64 %r3667, ptr %t3668
  %r3669 = load i64, ptr %t3668
  store i64 115, ptr %t3670
  %r3671 = load i64, ptr %t3670
  %r3672 = call i64 @rt_str_push_byte(i64 %r3669,i64 %r3671)
  store i64 %r3672, ptr %t3673
  %r3674 = load i64, ptr %t3539
  store i64 %r3674, ptr %t3675
  %r3676 = load i64, ptr %t3675
  store i64 101, ptr %t3677
  %r3678 = load i64, ptr %t3677
  %r3679 = call i64 @rt_str_push_byte(i64 %r3676,i64 %r3678)
  store i64 %r3679, ptr %t3680
  store i64 0, ptr %t3614
  br label %L3617
L3617:
  store i64 0, ptr %t3681
  %r3682 = load i64, ptr %t3681
  ret i64 %r3682
L3683:
  store i64 0, ptr %t3600
  br label %L3603
L3603:
  %r3684 = load i64, ptr %t3540
  store i64 %r3684, ptr %t3685
  store i64 111, ptr %t3686
  %r3687 = load i64, ptr %t3685
  %r3688 = load i64, ptr %t3686
  %r3689 = icmp eq i64 %r3687, %r3688
  %r3690 = zext i1 %r3689 to i64
  store i64 %r3690, ptr %t3691
  %r3692 = load i64, ptr %t3691
  %r3693 = icmp ne i64 %r3692, 0
  store i64 zeroinitializer, ptr %t3694
  br i1 %r3693, label %L3695, label %L3697
L3695:
  %r3698 = load i64, ptr %t3539
  store i64 %r3698, ptr %t3699
  %r3700 = load i64, ptr %t3699
  %r3701 = load i64, ptr %t3541
  store i64 %r3701, ptr %t3702
  %r3703 = load i64, ptr %t3702
  %r3704 = call i64 @rt_push_digits_unsigned(i64 %r3700,i64 %r3703)
  store i64 %r3704, ptr %t3705
  store i64 0, ptr %t3706
  %r3707 = load i64, ptr %t3706
  ret i64 %r3707
L3708:
  store i64 0, ptr %t3694
  br label %L3697
L3697:
  %r3709 = load i64, ptr %t3540
  store i64 %r3709, ptr %t3710
  store i64 112, ptr %t3711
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
  %r3723 = load i64, ptr %t3539
  store i64 %r3723, ptr %t3724
  %r3725 = load i64, ptr %t3724
  %r3726 = load i64, ptr %t3541
  store i64 %r3726, ptr %t3727
  %r3728 = load i64, ptr %t3727
  store i64 1, ptr %t3729
  %r3730 = load i64, ptr %t3729
  %r3731 = call i64 @rt_push_float(i64 %r3725,i64 %r3728,i64 %r3730)
  store i64 %r3731, ptr %t3732
  store i64 0, ptr %t3733
  %r3734 = load i64, ptr %t3733
  ret i64 %r3734
L3735:
  store i64 0, ptr %t3719
  br label %L3722
L3722:
  %r3736 = load i64, ptr %t3540
  store i64 %r3736, ptr %t3737
  store i64 113, ptr %t3738
  %r3739 = load i64, ptr %t3737
  %r3740 = load i64, ptr %t3738
  %r3741 = icmp eq i64 %r3739, %r3740
  %r3742 = zext i1 %r3741 to i64
  store i64 %r3742, ptr %t3743
  %r3744 = load i64, ptr %t3743
  %r3745 = icmp ne i64 %r3744, 0
  store i64 zeroinitializer, ptr %t3746
  br i1 %r3745, label %L3747, label %L3749
L3747:
  %r3750 = load i64, ptr %t3539
  store i64 %r3750, ptr %t3751
  %r3752 = load i64, ptr %t3751
  %r3753 = load i64, ptr %t3541
  store i64 %r3753, ptr %t3754
  %r3755 = load i64, ptr %t3754
  store i64 0, ptr %t3756
  %r3757 = load i64, ptr %t3756
  %r3758 = call i64 @rt_push_float(i64 %r3752,i64 %r3755,i64 %r3757)
  store i64 %r3758, ptr %t3759
  store i64 0, ptr %t3760
  %r3761 = load i64, ptr %t3760
  ret i64 %r3761
L3762:
  store i64 0, ptr %t3746
  br label %L3749
L3749:
  %r3763 = load i64, ptr %t3541
  store i64 %r3763, ptr %t3764
  store i64 0, ptr %t3765
  %r3766 = load i64, ptr %t3764
  %r3767 = load i64, ptr %t3765
  %r3768 = icmp slt i64 %r3766, %r3767
  %r3769 = zext i1 %r3768 to i64
  store i64 %r3769, ptr %t3770
  %r3771 = load i64, ptr %t3770
  %r3772 = icmp ne i64 %r3771, 0
  store i64 zeroinitializer, ptr %t3773
  br i1 %r3772, label %L3774, label %L3776
L3774:
  %r3777 = load i64, ptr %t3539
  store i64 %r3777, ptr %t3778
  %r3779 = load i64, ptr %t3778
  store i64 45, ptr %t3780
  %r3781 = load i64, ptr %t3780
  %r3782 = call i64 @rt_str_push_byte(i64 %r3779,i64 %r3781)
  store i64 %r3782, ptr %t3783
  %r3784 = load i64, ptr %t3539
  store i64 %r3784, ptr %t3785
  %r3786 = load i64, ptr %t3785
  %r3787 = load i64, ptr %t3541
  store i64 %r3787, ptr %t3788
  %r3789 = load i64, ptr %t3788
  %r3790 = call i64 @rt_push_digits_neg(i64 %r3786,i64 %r3789)
  store i64 %r3790, ptr %t3791
  store i64 0, ptr %t3792
  %r3793 = load i64, ptr %t3792
  ret i64 %r3793
L3794:
  store i64 0, ptr %t3773
  br label %L3776
L3776:
  %r3795 = load i64, ptr %t3539
  store i64 %r3795, ptr %t3796
  %r3797 = load i64, ptr %t3796
  %r3798 = load i64, ptr %t3541
  store i64 %r3798, ptr %t3799
  %r3800 = load i64, ptr %t3799
  %r3801 = call i64 @rt_push_digits(i64 %r3797,i64 %r3800)
  store i64 %r3801, ptr %t3802
  store i64 0, ptr %t3803
  %r3804 = load i64, ptr %t3803
  ret i64 %r3804
}
define i64 @rt_str_equal(i64 %a94,i64 %a95) {
entry:
  %t3805 = alloca i64
  %t3806 = alloca i64
  %t3808 = alloca i64
  %t3811 = alloca i64
  %t3813 = alloca i64
  %t3815 = alloca i64
  %t3818 = alloca i64
  %t3820 = alloca i64
  %t3822 = alloca i64
  %t3825 = alloca i64
  %t3827 = alloca i64
  %t3829 = alloca i64
  %t3831 = alloca i64
  %t3834 = alloca i64
  %t3839 = alloca i64
  %t3846 = alloca i64
  %t3842 = alloca i64
  %t3850 = alloca i64
  %t3851 = alloca i64
  %t3856 = alloca i64
  %t3863 = alloca i64
  %t3859 = alloca i64
  %t3867 = alloca i64
  %t3868 = alloca i64
  %t3872 = alloca i64
  %t3875 = alloca i64
  %t3878 = alloca i64
  %t3879 = alloca i64
  %t3883 = alloca i64
  %t3886 = alloca i64
  %t3889 = alloca i64
  %t3896 = alloca i64
  %t3898 = alloca i64
  %t3900 = alloca i64
  %t3901 = alloca i64
  %t3906 = alloca i64
  %t3913 = alloca i64
  %t3909 = alloca i64
  %t3916 = alloca i64
  store i64 %a94, ptr %t3805
  store i64 %a95, ptr %t3806
  %r3807 = load i64, ptr %t3805
  store i64 %r3807, ptr %t3808
  %r3809 = load i64, ptr %t3808
  %r3810 = call i64 @rt_sv_obj(i64 %r3809)
  store i64 %r3810, ptr %t3811
  %r3812 = load i64, ptr %t3811
  store i64 %r3812, ptr %t3813
  %r3814 = load i64, ptr %t3806
  store i64 %r3814, ptr %t3815
  %r3816 = load i64, ptr %t3815
  %r3817 = call i64 @rt_sv_obj(i64 %r3816)
  store i64 %r3817, ptr %t3818
  %r3819 = load i64, ptr %t3818
  store i64 %r3819, ptr %t3820
  %r3821 = load i64, ptr %t3813
  store i64 %r3821, ptr %t3822
  %r3823 = load i64, ptr %t3822
  %r3824 = call i64 @rt_peek(i64 %r3823)
  store i64 %r3824, ptr %t3825
  %r3826 = load i64, ptr %t3825
  store i64 %r3826, ptr %t3827
  %r3828 = load i64, ptr %t3827
  store i64 %r3828, ptr %t3829
  %r3830 = load i64, ptr %t3820
  store i64 %r3830, ptr %t3831
  %r3832 = load i64, ptr %t3831
  %r3833 = call i64 @rt_peek(i64 %r3832)
  store i64 %r3833, ptr %t3834
  %r3835 = load i64, ptr %t3829
  %r3836 = load i64, ptr %t3834
  %r3837 = icmp ne i64 %r3835, %r3836
  %r3838 = zext i1 %r3837 to i64
  store i64 %r3838, ptr %t3839
  %r3840 = load i64, ptr %t3839
  %r3841 = icmp ne i64 %r3840, 0
  store i64 zeroinitializer, ptr %t3842
  br i1 %r3841, label %L3843, label %L3845
L3843:
  store i64 0, ptr %t3846
  %r3847 = load i64, ptr %t3846
  ret i64 %r3847
L3848:
  store i64 0, ptr %t3842
  br label %L3845
L3845:
  %r3849 = load i64, ptr %t3827
  store i64 %r3849, ptr %t3850
  store i64 0, ptr %t3851
  %r3852 = load i64, ptr %t3850
  %r3853 = load i64, ptr %t3851
  %r3854 = icmp eq i64 %r3852, %r3853
  %r3855 = zext i1 %r3854 to i64
  store i64 %r3855, ptr %t3856
  %r3857 = load i64, ptr %t3856
  %r3858 = icmp ne i64 %r3857, 0
  store i64 zeroinitializer, ptr %t3859
  br i1 %r3858, label %L3860, label %L3862
L3860:
  store i64 1, ptr %t3863
  %r3864 = load i64, ptr %t3863
  ret i64 %r3864
L3865:
  store i64 0, ptr %t3859
  br label %L3862
L3862:
  %r3866 = load i64, ptr %t3813
  store i64 %r3866, ptr %t3867
  store i64 16, ptr %t3868
  %r3869 = load i64, ptr %t3867
  %r3870 = load i64, ptr %t3868
  %r3871 = call i64 @rt_wadd(i64 %r3869, i64 %r3870, i64 7)
  store i64 %r3871, ptr %t3872
  %r3873 = load i64, ptr %t3872
  %r3874 = call i64 @rt_peek(i64 %r3873)
  store i64 %r3874, ptr %t3875
  %r3876 = load i64, ptr %t3875
  %r3877 = load i64, ptr %t3820
  store i64 %r3877, ptr %t3878
  store i64 16, ptr %t3879
  %r3880 = load i64, ptr %t3878
  %r3881 = load i64, ptr %t3879
  %r3882 = call i64 @rt_wadd(i64 %r3880, i64 %r3881, i64 7)
  store i64 %r3882, ptr %t3883
  %r3884 = load i64, ptr %t3883
  %r3885 = call i64 @rt_peek(i64 %r3884)
  store i64 %r3885, ptr %t3886
  %r3887 = load i64, ptr %t3886
  %r3888 = load i64, ptr %t3827
  store i64 %r3888, ptr %t3889
  %r3890 = load i64, ptr %t3889
  %r3891 = load i64, ptr %t3875
  %r3892 = load i64, ptr %t3886
  %r3893 = load i64, ptr %t3889
  %r3894 = call i32 @memcmp(i64 %r3891, i64 %r3892, i64 %r3893)
  %r3895 = sext i32 %r3894 to i64
  store i64 %r3895, ptr %t3896
  %r3897 = load i64, ptr %t3896
  store i64 %r3897, ptr %t3898
  %r3899 = load i64, ptr %t3898
  store i64 %r3899, ptr %t3900
  store i64 0, ptr %t3901
  %r3902 = load i64, ptr %t3900
  %r3903 = load i64, ptr %t3901
  %r3904 = icmp eq i64 %r3902, %r3903
  %r3905 = zext i1 %r3904 to i64
  store i64 %r3905, ptr %t3906
  %r3907 = load i64, ptr %t3906
  %r3908 = icmp ne i64 %r3907, 0
  store i64 zeroinitializer, ptr %t3909
  br i1 %r3908, label %L3910, label %L3912
L3910:
  store i64 1, ptr %t3913
  %r3914 = load i64, ptr %t3913
  ret i64 %r3914
L3915:
  store i64 0, ptr %t3909
  br label %L3912
L3912:
  store i64 0, ptr %t3916
  %r3917 = load i64, ptr %t3916
  ret i64 %r3917
}
define i64 @rt_str_say(i64 %a96) {
entry:
  %t3918 = alloca i64
  %t3920 = alloca i64
  %t3923 = alloca i64
  %t3925 = alloca i64
  %t3927 = alloca i64
  %t3930 = alloca i64
  %t3932 = alloca i64
  %t3934 = alloca i64
  %t3935 = alloca i64
  %t3939 = alloca i64
  %t3942 = alloca i64
  %t3944 = alloca i64
  %t3945 = alloca i64
  %t3947 = alloca i64
  %t3952 = alloca i64
  %t3954 = alloca i64
  %t3959 = alloca i64
  %t3963 = alloca i64
  %t3965 = alloca i64
  %t3969 = alloca i64
  %t3972 = alloca i64
  %t3975 = alloca i64
  %t3976 = alloca i64
  %t3980 = alloca i64
  %t3982 = alloca i64
  %t3985 = alloca i64
  %t3986 = alloca i64
  store i64 %a96, ptr %t3918
  %r3919 = load i64, ptr %t3918
  store i64 %r3919, ptr %t3920
  %r3921 = load i64, ptr %t3920
  %r3922 = call i64 @rt_sv_obj(i64 %r3921)
  store i64 %r3922, ptr %t3923
  %r3924 = load i64, ptr %t3923
  store i64 %r3924, ptr %t3925
  %r3926 = load i64, ptr %t3925
  store i64 %r3926, ptr %t3927
  %r3928 = load i64, ptr %t3927
  %r3929 = call i64 @rt_peek(i64 %r3928)
  store i64 %r3929, ptr %t3930
  %r3931 = load i64, ptr %t3930
  store i64 %r3931, ptr %t3932
  %r3933 = load i64, ptr %t3925
  store i64 %r3933, ptr %t3934
  store i64 16, ptr %t3935
  %r3936 = load i64, ptr %t3934
  %r3937 = load i64, ptr %t3935
  %r3938 = call i64 @rt_wadd(i64 %r3936, i64 %r3937, i64 7)
  store i64 %r3938, ptr %t3939
  %r3940 = load i64, ptr %t3939
  %r3941 = call i64 @rt_peek(i64 %r3940)
  store i64 %r3941, ptr %t3942
  %r3943 = load i64, ptr %t3942
  store i64 %r3943, ptr %t3944
  store i64 0, ptr %t3945
  %r3946 = load i64, ptr %t3945
  store i64 %r3946, ptr %t3947
  br label %L3948
L3948:
  %r3951 = load i64, ptr %t3947
  store i64 %r3951, ptr %t3952
  %r3953 = load i64, ptr %t3932
  store i64 %r3953, ptr %t3954
  %r3955 = load i64, ptr %t3952
  %r3956 = load i64, ptr %t3954
  %r3957 = icmp slt i64 %r3955, %r3956
  %r3958 = zext i1 %r3957 to i64
  store i64 %r3958, ptr %t3959
  %r3960 = load i64, ptr %t3959
  %r3961 = icmp ne i64 %r3960, 0
  br i1 %r3961, label %L3949, label %L3950
L3949:
  %r3962 = load i64, ptr %t3944
  store i64 %r3962, ptr %t3963
  %r3964 = load i64, ptr %t3947
  store i64 %r3964, ptr %t3965
  %r3966 = load i64, ptr %t3963
  %r3967 = load i64, ptr %t3965
  %r3968 = call i64 @rt_wadd(i64 %r3966, i64 %r3967, i64 7)
  store i64 %r3968, ptr %t3969
  %r3970 = load i64, ptr %t3969
  %r3971 = call i64 @rt_peek8(i64 %r3970)
  store i64 %r3971, ptr %t3972
  %r3973 = load i64, ptr %t3972
  %r3974 = call i64 @rt_out(i64 %r3973)
  store i64 %r3974, ptr %t3975
  store i64 1, ptr %t3976
  %r3977 = load i64, ptr %t3947
  %r3978 = load i64, ptr %t3976
  %r3979 = call i64 @rt_wadd(i64 %r3977, i64 %r3978, i64 7)
  store i64 %r3979, ptr %t3980
  %r3981 = load i64, ptr %t3980
  store i64 %r3981, ptr %t3947
  br label %L3948
L3950:
  store i64 10, ptr %t3982
  %r3983 = load i64, ptr %t3982
  %r3984 = call i64 @rt_out(i64 %r3983)
  store i64 %r3984, ptr %t3985
  store i64 0, ptr %t3986
  %r3987 = load i64, ptr %t3986
  ret i64 %r3987
}
define i64 @rt_display(i64 %a97,i64 %a98) {
entry:
  %t3988 = alloca i64
  %t3989 = alloca i64
  %t3991 = alloca i64
  %t3993 = alloca i64
  %t3995 = alloca i64
  %t3998 = alloca i64
  %t4001 = alloca i64
  %t4004 = alloca i64
  %t4006 = alloca i64
  %t4009 = alloca i64
  %t4011 = alloca i64
  %t4014 = alloca i64
  %t4015 = alloca i64
  store i64 %a97, ptr %t3988
  store i64 %a98, ptr %t3989
  %r3990 = call i64 @rt_str_new()
  store i64 %r3990, ptr %t3991
  %r3992 = load i64, ptr %t3991
  store i64 %r3992, ptr %t3993
  %r3994 = load i64, ptr %t3993
  store i64 %r3994, ptr %t3995
  %r3996 = load i64, ptr %t3995
  %r3997 = load i64, ptr %t3989
  store i64 %r3997, ptr %t3998
  %r3999 = load i64, ptr %t3998
  %r4000 = load i64, ptr %t3988
  store i64 %r4000, ptr %t4001
  %r4002 = load i64, ptr %t4001
  %r4003 = call i64 @rt_str_push_value(i64 %r3996,i64 %r3999,i64 %r4002)
  store i64 %r4003, ptr %t4004
  %r4005 = load i64, ptr %t3993
  store i64 %r4005, ptr %t4006
  %r4007 = load i64, ptr %t4006
  %r4008 = call i64 @rt_str_say(i64 %r4007)
  store i64 %r4008, ptr %t4009
  %r4010 = load i64, ptr %t3993
  store i64 %r4010, ptr %t4011
  %r4012 = load i64, ptr %t4011
  %r4013 = call i64 @rt_str_free(i64 %r4012)
  store i64 %r4013, ptr %t4014
  store i64 0, ptr %t4015
  %r4016 = load i64, ptr %t4015
  ret i64 %r4016
}
define i64 @rt_v_slot(i64 %a99) {
entry:
  %t4017 = alloca i64
  %t4018 = alloca i64
  %t4021 = alloca i64
  %t4023 = alloca i64
  %t4024 = alloca i64
  %t4028 = alloca i64
  %t4032 = alloca i64
  store i64 %a99, ptr %t4017
  store i64 5, ptr %t4018
  %r4019 = load i64, ptr %t4018
  %r4020 = call i64 @rt_st(i64 %r4019)
  store i64 %r4020, ptr %t4021
  %r4022 = load i64, ptr %t4017
  store i64 %r4022, ptr %t4023
  store i64 32, ptr %t4024
  %r4025 = load i64, ptr %t4023
  %r4026 = load i64, ptr %t4024
  %r4027 = call i64 @rt_wmul(i64 %r4025, i64 %r4026, i64 7)
  store i64 %r4027, ptr %t4028
  %r4029 = load i64, ptr %t4021
  %r4030 = load i64, ptr %t4028
  %r4031 = call i64 @rt_wadd(i64 %r4029, i64 %r4030, i64 7)
  store i64 %r4031, ptr %t4032
  %r4033 = load i64, ptr %t4032
  ret i64 %r4033
}
define i64 @rt_vec_new() {
entry:
  %t4034 = alloca i64
  %t4036 = alloca i64
  %t4039 = alloca i64
  %t4040 = alloca i64
  %t4044 = alloca i64
  %t4047 = alloca i64
  %t4048 = alloca i64
  %t4051 = alloca i64
  %t4052 = alloca i64
  %t4056 = alloca i64
  %t4058 = alloca i64
  %t4060 = alloca i64
  %t4061 = alloca i64
  %t4066 = alloca i64
  %t4074 = alloca i64
  %t4077 = alloca i64
  %t4079 = alloca i64
  %t4080 = alloca i64
  %t4083 = alloca i64
  %t4086 = alloca i64
  %t4087 = alloca i64
  %t4091 = alloca i64
  %t4094 = alloca i64
  %t4096 = alloca i64
  %t4098 = alloca i64
  %t4101 = alloca i64
  %t4103 = alloca i64
  %t4104 = alloca i64
  %t4108 = alloca i64
  %t4110 = alloca i64
  %t4113 = alloca i64
  %t4115 = alloca i64
  %t4116 = alloca i64
  %t4120 = alloca i64
  %t4122 = alloca i64
  %t4125 = alloca i64
  %t4127 = alloca i64
  %t4128 = alloca i64
  %t4132 = alloca i64
  %t4134 = alloca i64
  %t4137 = alloca i64
  %t4139 = alloca i64
  %t4069 = alloca i64
  %t4142 = alloca i64
  %t4145 = alloca i64
  %t4146 = alloca i64
  %t4149 = alloca i64
  %t4154 = alloca i64
  %t4161 = alloca i64
  %t4164 = alloca i64
  %t4165 = alloca i64
  %t4169 = alloca i64
  %t4171 = alloca i64
  %t4172 = alloca i64
  %t4175 = alloca i64
  %t4176 = alloca i64
  %t4181 = alloca i64
  %t4188 = alloca i64
  %t4184 = alloca i64
  %t4191 = alloca i64
  %t4193 = alloca i64
  %t4194 = alloca i64
  %t4198 = alloca i64
  %t4203 = alloca i64
  %t4211 = alloca i64
  %t4206 = alloca i64
  %t4212 = alloca i64
  %t4214 = alloca i64
  %t4217 = alloca i64
  %t4220 = alloca i64
  %t4221 = alloca i64
  %t4225 = alloca i64
  %t4228 = alloca i64
  %t4231 = alloca i64
  %t4232 = alloca i64
  %t4235 = alloca i64
  %t4238 = alloca i64
  %t4157 = alloca i64
  %t4239 = alloca i64
  %t4242 = alloca i64
  %t4244 = alloca i64
  %t4246 = alloca i64
  %t4249 = alloca i64
  %t4251 = alloca i64
  %t4253 = alloca i64
  %t4255 = alloca i64
  %t4258 = alloca i64
  %t4260 = alloca i64
  %t4261 = alloca i64
  %t4265 = alloca i64
  %t4267 = alloca i64
  %t4270 = alloca i64
  %t4272 = alloca i64
  %t4273 = alloca i64
  %t4277 = alloca i64
  %t4279 = alloca i64
  %t4282 = alloca i64
  %t4284 = alloca i64
  %t4285 = alloca i64
  %t4289 = alloca i64
  %t4291 = alloca i64
  %t4294 = alloca i64
  %t4295 = alloca i64
  %t4298 = alloca i64
  %t4299 = alloca i64
  %t4303 = alloca i64
  %t4306 = alloca i64
  %t4308 = alloca i64
  store i64 9, ptr %t4034
  %r4035 = load i64, ptr %t4034
  store i64 9, ptr %t4036
  %r4037 = load i64, ptr %t4036
  %r4038 = call i64 @rt_st(i64 %r4037)
  store i64 %r4038, ptr %t4039
  store i64 1, ptr %t4040
  %r4041 = load i64, ptr %t4039
  %r4042 = load i64, ptr %t4040
  %r4043 = call i64 @rt_wadd(i64 %r4041, i64 %r4042, i64 7)
  store i64 %r4043, ptr %t4044
  %r4045 = load i64, ptr %t4044
  %r4046 = call i64 @rt_set_st(i64 %r4035,i64 %r4045)
  store i64 %r4046, ptr %t4047
  store i64 8, ptr %t4048
  %r4049 = load i64, ptr %t4048
  %r4050 = call i64 @rt_st(i64 %r4049)
  store i64 %r4050, ptr %t4051
  store i64 1, ptr %t4052
  %r4053 = load i64, ptr %t4051
  %r4054 = load i64, ptr %t4052
  %r4055 = call i64 @rt_wsub(i64 %r4053, i64 %r4054, i64 7)
  store i64 %r4055, ptr %t4056
  %r4057 = load i64, ptr %t4056
  store i64 %r4057, ptr %t4058
  %r4059 = load i64, ptr %t4058
  store i64 %r4059, ptr %t4060
  store i64 0, ptr %t4061
  %r4062 = load i64, ptr %t4060
  %r4063 = load i64, ptr %t4061
  %r4064 = icmp sge i64 %r4062, %r4063
  %r4065 = zext i1 %r4064 to i64
  store i64 %r4065, ptr %t4066
  %r4067 = load i64, ptr %t4066
  %r4068 = icmp ne i64 %r4067, 0
  store i64 zeroinitializer, ptr %t4069
  br i1 %r4068, label %L4070, label %L4072
L4070:
  %r4073 = load i64, ptr %t4058
  store i64 %r4073, ptr %t4074
  %r4075 = load i64, ptr %t4074
  %r4076 = call i64 @rt_v_slot(i64 %r4075)
  store i64 %r4076, ptr %t4077
  %r4078 = load i64, ptr %t4077
  store i64 %r4078, ptr %t4079
  store i64 8, ptr %t4080
  %r4081 = load i64, ptr %t4080
  %r4082 = load i64, ptr %t4079
  store i64 %r4082, ptr %t4083
  %r4084 = load i64, ptr %t4083
  %r4085 = call i64 @rt_peek(i64 %r4084)
  store i64 %r4085, ptr %t4086
  store i64 1, ptr %t4087
  %r4088 = load i64, ptr %t4086
  %r4089 = load i64, ptr %t4087
  %r4090 = call i64 @rt_wadd(i64 %r4088, i64 %r4089, i64 7)
  store i64 %r4090, ptr %t4091
  %r4092 = load i64, ptr %t4091
  %r4093 = call i64 @rt_set_st(i64 %r4081,i64 %r4092)
  store i64 %r4093, ptr %t4094
  %r4095 = load i64, ptr %t4079
  store i64 %r4095, ptr %t4096
  %r4097 = load i64, ptr %t4096
  store i64 0, ptr %t4098
  %r4099 = load i64, ptr %t4098
  %r4100 = call i64 @rt_poke(i64 %r4097,i64 %r4099)
  store i64 %r4100, ptr %t4101
  %r4102 = load i64, ptr %t4079
  store i64 %r4102, ptr %t4103
  store i64 8, ptr %t4104
  %r4105 = load i64, ptr %t4103
  %r4106 = load i64, ptr %t4104
  %r4107 = call i64 @rt_wadd(i64 %r4105, i64 %r4106, i64 7)
  store i64 %r4107, ptr %t4108
  %r4109 = load i64, ptr %t4108
  store i64 0, ptr %t4110
  %r4111 = load i64, ptr %t4110
  %r4112 = call i64 @rt_poke(i64 %r4109,i64 %r4111)
  store i64 %r4112, ptr %t4113
  %r4114 = load i64, ptr %t4079
  store i64 %r4114, ptr %t4115
  store i64 16, ptr %t4116
  %r4117 = load i64, ptr %t4115
  %r4118 = load i64, ptr %t4116
  %r4119 = call i64 @rt_wadd(i64 %r4117, i64 %r4118, i64 7)
  store i64 %r4119, ptr %t4120
  %r4121 = load i64, ptr %t4120
  store i64 0, ptr %t4122
  %r4123 = load i64, ptr %t4122
  %r4124 = call i64 @rt_poke(i64 %r4121,i64 %r4123)
  store i64 %r4124, ptr %t4125
  %r4126 = load i64, ptr %t4079
  store i64 %r4126, ptr %t4127
  store i64 24, ptr %t4128
  %r4129 = load i64, ptr %t4127
  %r4130 = load i64, ptr %t4128
  %r4131 = call i64 @rt_wadd(i64 %r4129, i64 %r4130, i64 7)
  store i64 %r4131, ptr %t4132
  %r4133 = load i64, ptr %t4132
  store i64 0, ptr %t4134
  %r4135 = load i64, ptr %t4134
  %r4136 = call i64 @rt_poke(i64 %r4133,i64 %r4135)
  store i64 %r4136, ptr %t4137
  %r4138 = load i64, ptr %t4058
  store i64 %r4138, ptr %t4139
  %r4140 = load i64, ptr %t4139
  ret i64 %r4140
L4141:
  store i64 0, ptr %t4069
  br label %L4072
L4072:
  store i64 6, ptr %t4142
  %r4143 = load i64, ptr %t4142
  %r4144 = call i64 @rt_st(i64 %r4143)
  store i64 %r4144, ptr %t4145
  store i64 7, ptr %t4146
  %r4147 = load i64, ptr %t4146
  %r4148 = call i64 @rt_st(i64 %r4147)
  store i64 %r4148, ptr %t4149
  %r4150 = load i64, ptr %t4145
  %r4151 = load i64, ptr %t4149
  %r4152 = icmp eq i64 %r4150, %r4151
  %r4153 = zext i1 %r4152 to i64
  store i64 %r4153, ptr %t4154
  %r4155 = load i64, ptr %t4154
  %r4156 = icmp ne i64 %r4155, 0
  store i64 zeroinitializer, ptr %t4157
  br i1 %r4156, label %L4158, label %L4160
L4158:
  store i64 7, ptr %t4161
  %r4162 = load i64, ptr %t4161
  %r4163 = call i64 @rt_st(i64 %r4162)
  store i64 %r4163, ptr %t4164
  store i64 2, ptr %t4165
  %r4166 = load i64, ptr %t4164
  %r4167 = load i64, ptr %t4165
  %r4168 = call i64 @rt_wmul(i64 %r4166, i64 %r4167, i64 7)
  store i64 %r4168, ptr %t4169
  %r4170 = load i64, ptr %t4169
  store i64 %r4170, ptr %t4171
  store i64 7, ptr %t4172
  %r4173 = load i64, ptr %t4172
  %r4174 = call i64 @rt_st(i64 %r4173)
  store i64 %r4174, ptr %t4175
  store i64 16, ptr %t4176
  %r4177 = load i64, ptr %t4175
  %r4178 = load i64, ptr %t4176
  %r4179 = icmp slt i64 %r4177, %r4178
  %r4180 = zext i1 %r4179 to i64
  store i64 %r4180, ptr %t4181
  %r4182 = load i64, ptr %t4181
  %r4183 = icmp ne i64 %r4182, 0
  store i64 zeroinitializer, ptr %t4184
  br i1 %r4183, label %L4185, label %L4187
L4185:
  store i64 16, ptr %t4188
  %r4189 = load i64, ptr %t4188
  store i64 %r4189, ptr %t4171
  store i64 0, ptr %t4184
  br label %L4187
L4187:
  %r4190 = load i64, ptr %t4171
  store i64 %r4190, ptr %t4191
  %r4192 = call i64 @rt_max_word()
  store i64 %r4192, ptr %t4193
  store i64 32, ptr %t4194
  %r4195 = load i64, ptr %t4193
  %r4196 = load i64, ptr %t4194
  %r4197 = call i64 @rt_wquotient(i64 %r4195, i64 %r4196, i64 7)
  store i64 %r4197, ptr %t4198
  %r4199 = load i64, ptr %t4191
  %r4200 = load i64, ptr %t4198
  %r4201 = icmp sgt i64 %r4199, %r4200
  %r4202 = zext i1 %r4201 to i64
  store i64 %r4202, ptr %t4203
  %r4204 = load i64, ptr %t4203
  %r4205 = icmp ne i64 %r4204, 0
  store i64 zeroinitializer, ptr %t4206
  br i1 %r4205, label %L4207, label %L4209
L4207:
  %r4210 = call i64 @rt_sv_fail()
  store i64 %r4210, ptr %t4211
  store i64 0, ptr %t4206
  br label %L4209
L4209:
  store i64 5, ptr %t4212
  %r4213 = load i64, ptr %t4212
  store i64 5, ptr %t4214
  %r4215 = load i64, ptr %t4214
  %r4216 = call i64 @rt_st(i64 %r4215)
  store i64 %r4216, ptr %t4217
  %r4218 = load i64, ptr %t4217
  %r4219 = load i64, ptr %t4171
  store i64 %r4219, ptr %t4220
  store i64 32, ptr %t4221
  %r4222 = load i64, ptr %t4220
  %r4223 = load i64, ptr %t4221
  %r4224 = call i64 @rt_wmul(i64 %r4222, i64 %r4223, i64 7)
  store i64 %r4224, ptr %t4225
  %r4226 = load i64, ptr %t4225
  %r4227 = call i64 @rt_resize(i64 %r4218,i64 %r4226)
  store i64 %r4227, ptr %t4228
  %r4229 = load i64, ptr %t4228
  %r4230 = call i64 @rt_set_st(i64 %r4213,i64 %r4229)
  store i64 %r4230, ptr %t4231
  store i64 7, ptr %t4232
  %r4233 = load i64, ptr %t4232
  %r4234 = load i64, ptr %t4171
  store i64 %r4234, ptr %t4235
  %r4236 = load i64, ptr %t4235
  %r4237 = call i64 @rt_set_st(i64 %r4233,i64 %r4236)
  store i64 %r4237, ptr %t4238
  store i64 0, ptr %t4157
  br label %L4160
L4160:
  store i64 6, ptr %t4239
  %r4240 = load i64, ptr %t4239
  %r4241 = call i64 @rt_st(i64 %r4240)
  store i64 %r4241, ptr %t4242
  %r4243 = load i64, ptr %t4242
  store i64 %r4243, ptr %t4244
  %r4245 = load i64, ptr %t4244
  store i64 %r4245, ptr %t4246
  %r4247 = load i64, ptr %t4246
  %r4248 = call i64 @rt_v_slot(i64 %r4247)
  store i64 %r4248, ptr %t4249
  %r4250 = load i64, ptr %t4249
  store i64 %r4250, ptr %t4251
  %r4252 = load i64, ptr %t4251
  store i64 %r4252, ptr %t4253
  %r4254 = load i64, ptr %t4253
  store i64 0, ptr %t4255
  %r4256 = load i64, ptr %t4255
  %r4257 = call i64 @rt_poke(i64 %r4254,i64 %r4256)
  store i64 %r4257, ptr %t4258
  %r4259 = load i64, ptr %t4251
  store i64 %r4259, ptr %t4260
  store i64 8, ptr %t4261
  %r4262 = load i64, ptr %t4260
  %r4263 = load i64, ptr %t4261
  %r4264 = call i64 @rt_wadd(i64 %r4262, i64 %r4263, i64 7)
  store i64 %r4264, ptr %t4265
  %r4266 = load i64, ptr %t4265
  store i64 0, ptr %t4267
  %r4268 = load i64, ptr %t4267
  %r4269 = call i64 @rt_poke(i64 %r4266,i64 %r4268)
  store i64 %r4269, ptr %t4270
  %r4271 = load i64, ptr %t4251
  store i64 %r4271, ptr %t4272
  store i64 16, ptr %t4273
  %r4274 = load i64, ptr %t4272
  %r4275 = load i64, ptr %t4273
  %r4276 = call i64 @rt_wadd(i64 %r4274, i64 %r4275, i64 7)
  store i64 %r4276, ptr %t4277
  %r4278 = load i64, ptr %t4277
  store i64 0, ptr %t4279
  %r4280 = load i64, ptr %t4279
  %r4281 = call i64 @rt_poke(i64 %r4278,i64 %r4280)
  store i64 %r4281, ptr %t4282
  %r4283 = load i64, ptr %t4251
  store i64 %r4283, ptr %t4284
  store i64 24, ptr %t4285
  %r4286 = load i64, ptr %t4284
  %r4287 = load i64, ptr %t4285
  %r4288 = call i64 @rt_wadd(i64 %r4286, i64 %r4287, i64 7)
  store i64 %r4288, ptr %t4289
  %r4290 = load i64, ptr %t4289
  store i64 0, ptr %t4291
  %r4292 = load i64, ptr %t4291
  %r4293 = call i64 @rt_poke(i64 %r4290,i64 %r4292)
  store i64 %r4293, ptr %t4294
  store i64 6, ptr %t4295
  %r4296 = load i64, ptr %t4295
  %r4297 = load i64, ptr %t4244
  store i64 %r4297, ptr %t4298
  store i64 1, ptr %t4299
  %r4300 = load i64, ptr %t4298
  %r4301 = load i64, ptr %t4299
  %r4302 = call i64 @rt_wadd(i64 %r4300, i64 %r4301, i64 7)
  store i64 %r4302, ptr %t4303
  %r4304 = load i64, ptr %t4303
  %r4305 = call i64 @rt_set_st(i64 %r4296,i64 %r4304)
  store i64 %r4305, ptr %t4306
  %r4307 = load i64, ptr %t4244
  store i64 %r4307, ptr %t4308
  %r4309 = load i64, ptr %t4308
  ret i64 %r4309
}
define i64 @rt_vec_obj(i64 %a100) {
entry:
  %t4310 = alloca i64
  %t4312 = alloca i64
  %t4313 = alloca i64
  %t4318 = alloca i64
  %t4320 = alloca i64
  %t4326 = alloca i64
  %t4327 = alloca i64
  %t4330 = alloca i64
  %t4335 = alloca i64
  %t4344 = alloca i64
  %t4346 = alloca i64
  %t4348 = alloca i64
  %t4339 = alloca i64
  %t4350 = alloca i64
  %t4353 = alloca i64
  %t4355 = alloca i64
  %t4357 = alloca i64
  %t4358 = alloca i64
  %t4362 = alloca i64
  %t4365 = alloca i64
  %t4366 = alloca i64
  %t4371 = alloca i64
  %t4379 = alloca i64
  %t4381 = alloca i64
  %t4383 = alloca i64
  %t4374 = alloca i64
  %t4385 = alloca i64
  store i64 %a100, ptr %t4310
  %r4311 = load i64, ptr %t4310
  store i64 %r4311, ptr %t4312
  store i64 0, ptr %t4313
  %r4314 = load i64, ptr %t4312
  %r4315 = load i64, ptr %t4313
  %r4316 = icmp slt i64 %r4314, %r4315
  %r4317 = zext i1 %r4316 to i64
  store i64 %r4317, ptr %t4318
  %r4319 = load i64, ptr %t4318
  store i64 %r4319, ptr %t4320
  %r4321 = load i64, ptr %t4320
  %r4322 = icmp ne i64 %r4321, 0
  br i1 %r4322, label %L4324, label %L4323
L4323:
  %r4325 = load i64, ptr %t4310
  store i64 %r4325, ptr %t4326
  store i64 6, ptr %t4327
  %r4328 = load i64, ptr %t4327
  %r4329 = call i64 @rt_st(i64 %r4328)
  store i64 %r4329, ptr %t4330
  %r4331 = load i64, ptr %t4326
  %r4332 = load i64, ptr %t4330
  %r4333 = icmp sge i64 %r4331, %r4332
  %r4334 = zext i1 %r4333 to i64
  store i64 %r4334, ptr %t4335
  %r4336 = load i64, ptr %t4335
  store i64 %r4336, ptr %t4320
  br label %L4324
L4324:
  %r4337 = load i64, ptr %t4320
  %r4338 = icmp ne i64 %r4337, 0
  store i64 zeroinitializer, ptr %t4339
  br i1 %r4338, label %L4340, label %L4342
L4340:
  %r4343 = call i64 @rt_m_prefix()
  store i64 %r4343, ptr %t4344
  %r4345 = call i64 @rt_m_vec_range()
  store i64 %r4345, ptr %t4346
  %r4347 = call i64 @rt_die()
  store i64 %r4347, ptr %t4348
  store i64 0, ptr %t4339
  br label %L4342
L4342:
  %r4349 = load i64, ptr %t4310
  store i64 %r4349, ptr %t4350
  %r4351 = load i64, ptr %t4350
  %r4352 = call i64 @rt_v_slot(i64 %r4351)
  store i64 %r4352, ptr %t4353
  %r4354 = load i64, ptr %t4353
  store i64 %r4354, ptr %t4355
  %r4356 = load i64, ptr %t4355
  store i64 %r4356, ptr %t4357
  store i64 8, ptr %t4358
  %r4359 = load i64, ptr %t4357
  %r4360 = load i64, ptr %t4358
  %r4361 = call i64 @rt_wadd(i64 %r4359, i64 %r4360, i64 7)
  store i64 %r4361, ptr %t4362
  %r4363 = load i64, ptr %t4362
  %r4364 = call i64 @rt_peek(i64 %r4363)
  store i64 %r4364, ptr %t4365
  store i64 -1, ptr %t4366
  %r4367 = load i64, ptr %t4365
  %r4368 = load i64, ptr %t4366
  %r4369 = icmp eq i64 %r4367, %r4368
  %r4370 = zext i1 %r4369 to i64
  store i64 %r4370, ptr %t4371
  %r4372 = load i64, ptr %t4371
  %r4373 = icmp ne i64 %r4372, 0
  store i64 zeroinitializer, ptr %t4374
  br i1 %r4373, label %L4375, label %L4377
L4375:
  %r4378 = call i64 @rt_m_prefix()
  store i64 %r4378, ptr %t4379
  %r4380 = call i64 @rt_m_vec_freed()
  store i64 %r4380, ptr %t4381
  %r4382 = call i64 @rt_die()
  store i64 %r4382, ptr %t4383
  store i64 0, ptr %t4374
  br label %L4377
L4377:
  %r4384 = load i64, ptr %t4355
  store i64 %r4384, ptr %t4385
  %r4386 = load i64, ptr %t4385
  ret i64 %r4386
}
define i64 @rt_vec_drop_elem(i64 %a101,i64 %a102) {
entry:
  %t4387 = alloca i64
  %t4388 = alloca i64
  %t4390 = alloca i64
  %t4391 = alloca i64
  %t4396 = alloca i64
  %t4404 = alloca i64
  %t4407 = alloca i64
  %t4409 = alloca i64
  %t4410 = alloca i64
  %t4415 = alloca i64
  %t4423 = alloca i64
  %t4426 = alloca i64
  %t4428 = alloca i64
  %t4429 = alloca i64
  %t4434 = alloca i64
  %t4441 = alloca i64
  %t4444 = alloca i64
  %t4445 = alloca i64
  %t4450 = alloca i64
  %t4458 = alloca i64
  %t4460 = alloca i64
  %t4462 = alloca i64
  %t4453 = alloca i64
  %t4463 = alloca i64
  %t4466 = alloca i64
  %t4469 = alloca i64
  %t4472 = alloca i64
  %t4437 = alloca i64
  %t4418 = alloca i64
  %t4399 = alloca i64
  store i64 %a101, ptr %t4387
  store i64 %a102, ptr %t4388
  %r4389 = load i64, ptr %t4387
  store i64 %r4389, ptr %t4390
  store i64 3, ptr %t4391
  %r4392 = load i64, ptr %t4390
  %r4393 = load i64, ptr %t4391
  %r4394 = icmp eq i64 %r4392, %r4393
  %r4395 = zext i1 %r4394 to i64
  store i64 %r4395, ptr %t4396
  %r4397 = load i64, ptr %t4396
  %r4398 = icmp ne i64 %r4397, 0
  store i64 zeroinitializer, ptr %t4399
  br i1 %r4398, label %L4400, label %L4401
L4400:
  %r4403 = load i64, ptr %t4388
  store i64 %r4403, ptr %t4404
  %r4405 = load i64, ptr %t4404
  %r4406 = call i64 @rt_str_free(i64 %r4405)
  store i64 %r4406, ptr %t4407
  store i64 0, ptr %t4399
  br label %L4402
L4401:
  %r4408 = load i64, ptr %t4387
  store i64 %r4408, ptr %t4409
  store i64 1000000, ptr %t4410
  %r4411 = load i64, ptr %t4409
  %r4412 = load i64, ptr %t4410
  %r4413 = icmp sge i64 %r4411, %r4412
  %r4414 = zext i1 %r4413 to i64
  store i64 %r4414, ptr %t4415
  %r4416 = load i64, ptr %t4415
  %r4417 = icmp ne i64 %r4416, 0
  store i64 zeroinitializer, ptr %t4418
  br i1 %r4417, label %L4419, label %L4420
L4419:
  %r4422 = load i64, ptr %t4388
  store i64 %r4422, ptr %t4423
  %r4424 = load i64, ptr %t4423
  %r4425 = call i64 @rt_vec_free(i64 %r4424)
  store i64 %r4425, ptr %t4426
  store i64 0, ptr %t4418
  br label %L4421
L4420:
  %r4427 = load i64, ptr %t4387
  store i64 %r4427, ptr %t4428
  store i64 1000, ptr %t4429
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
  store i64 12, ptr %t4441
  %r4442 = load i64, ptr %t4441
  %r4443 = call i64 @rt_st(i64 %r4442)
  store i64 %r4443, ptr %t4444
  store i64 0, ptr %t4445
  %r4446 = load i64, ptr %t4444
  %r4447 = load i64, ptr %t4445
  %r4448 = icmp eq i64 %r4446, %r4447
  %r4449 = zext i1 %r4448 to i64
  store i64 %r4449, ptr %t4450
  %r4451 = load i64, ptr %t4450
  %r4452 = icmp ne i64 %r4451, 0
  store i64 zeroinitializer, ptr %t4453
  br i1 %r4452, label %L4454, label %L4456
L4454:
  %r4457 = call i64 @rt_m_prefix()
  store i64 %r4457, ptr %t4458
  %r4459 = call i64 @rt_m_drop_hook()
  store i64 %r4459, ptr %t4460
  %r4461 = call i64 @rt_die()
  store i64 %r4461, ptr %t4462
  store i64 0, ptr %t4453
  br label %L4456
L4456:
  store i64 12, ptr %t4463
  %r4464 = load i64, ptr %t4463
  %r4465 = call i64 @rt_st(i64 %r4464)
  store i64 %r4465, ptr %t4466
  %r4467 = load i64, ptr %t4466
  %r4468 = load i64, ptr %t4387
  store i64 %r4468, ptr %t4469
  %r4470 = load i64, ptr %t4469
  %r4471 = load i64, ptr %t4388
  store i64 %r4471, ptr %t4472
  %r4473 = load i64, ptr %t4472
  %r4474 = load i64, ptr %t4466
  %r4475 = load i64, ptr %t4469
  %r4476 = load i64, ptr %t4472
  call void @tr_call2v(i64 %r4474, i64 %r4475, i64 %r4476)
  store i64 0, ptr %t4437
  br label %L4440
L4440:
  %r4477 = load i64, ptr %t4437
  store i64 %r4477, ptr %t4418
  br label %L4421
L4421:
  %r4478 = load i64, ptr %t4418
  store i64 %r4478, ptr %t4399
  br label %L4402
L4402:
  %r4479 = load i64, ptr %t4399
  ret i64 %r4479
}
define i64 @rt_vec_copy_elem(i64 %a103,i64 %a104) {
entry:
  %t4480 = alloca i64
  %t4481 = alloca i64
  %t4483 = alloca i64
  %t4484 = alloca i64
  %t4489 = alloca i64
  %t4497 = alloca i64
  %t4500 = alloca i64
  %t4492 = alloca i64
  %t4504 = alloca i64
  %t4505 = alloca i64
  %t4510 = alloca i64
  %t4518 = alloca i64
  %t4521 = alloca i64
  %t4513 = alloca i64
  %t4525 = alloca i64
  %t4526 = alloca i64
  %t4531 = alloca i64
  %t4538 = alloca i64
  %t4541 = alloca i64
  %t4542 = alloca i64
  %t4547 = alloca i64
  %t4555 = alloca i64
  %t4557 = alloca i64
  %t4559 = alloca i64
  %t4550 = alloca i64
  %t4560 = alloca i64
  %t4563 = alloca i64
  %t4566 = alloca i64
  %t4569 = alloca i64
  %t4575 = alloca i64
  %t4534 = alloca i64
  %t4579 = alloca i64
  store i64 %a103, ptr %t4480
  store i64 %a104, ptr %t4481
  %r4482 = load i64, ptr %t4480
  store i64 %r4482, ptr %t4483
  store i64 3, ptr %t4484
  %r4485 = load i64, ptr %t4483
  %r4486 = load i64, ptr %t4484
  %r4487 = icmp eq i64 %r4485, %r4486
  %r4488 = zext i1 %r4487 to i64
  store i64 %r4488, ptr %t4489
  %r4490 = load i64, ptr %t4489
  %r4491 = icmp ne i64 %r4490, 0
  store i64 zeroinitializer, ptr %t4492
  br i1 %r4491, label %L4493, label %L4495
L4493:
  %r4496 = load i64, ptr %t4481
  store i64 %r4496, ptr %t4497
  %r4498 = load i64, ptr %t4497
  %r4499 = call i64 @rt_str_copy(i64 %r4498)
  store i64 %r4499, ptr %t4500
  %r4501 = load i64, ptr %t4500
  ret i64 %r4501
L4502:
  store i64 0, ptr %t4492
  br label %L4495
L4495:
  %r4503 = load i64, ptr %t4480
  store i64 %r4503, ptr %t4504
  store i64 1000000, ptr %t4505
  %r4506 = load i64, ptr %t4504
  %r4507 = load i64, ptr %t4505
  %r4508 = icmp sge i64 %r4506, %r4507
  %r4509 = zext i1 %r4508 to i64
  store i64 %r4509, ptr %t4510
  %r4511 = load i64, ptr %t4510
  %r4512 = icmp ne i64 %r4511, 0
  store i64 zeroinitializer, ptr %t4513
  br i1 %r4512, label %L4514, label %L4516
L4514:
  %r4517 = load i64, ptr %t4481
  store i64 %r4517, ptr %t4518
  %r4519 = load i64, ptr %t4518
  %r4520 = call i64 @rt_vec_copy(i64 %r4519)
  store i64 %r4520, ptr %t4521
  %r4522 = load i64, ptr %t4521
  ret i64 %r4522
L4523:
  store i64 0, ptr %t4513
  br label %L4516
L4516:
  %r4524 = load i64, ptr %t4480
  store i64 %r4524, ptr %t4525
  store i64 1000, ptr %t4526
  %r4527 = load i64, ptr %t4525
  %r4528 = load i64, ptr %t4526
  %r4529 = icmp sge i64 %r4527, %r4528
  %r4530 = zext i1 %r4529 to i64
  store i64 %r4530, ptr %t4531
  %r4532 = load i64, ptr %t4531
  %r4533 = icmp ne i64 %r4532, 0
  store i64 zeroinitializer, ptr %t4534
  br i1 %r4533, label %L4535, label %L4537
L4535:
  store i64 11, ptr %t4538
  %r4539 = load i64, ptr %t4538
  %r4540 = call i64 @rt_st(i64 %r4539)
  store i64 %r4540, ptr %t4541
  store i64 0, ptr %t4542
  %r4543 = load i64, ptr %t4541
  %r4544 = load i64, ptr %t4542
  %r4545 = icmp eq i64 %r4543, %r4544
  %r4546 = zext i1 %r4545 to i64
  store i64 %r4546, ptr %t4547
  %r4548 = load i64, ptr %t4547
  %r4549 = icmp ne i64 %r4548, 0
  store i64 zeroinitializer, ptr %t4550
  br i1 %r4549, label %L4551, label %L4553
L4551:
  %r4554 = call i64 @rt_m_prefix()
  store i64 %r4554, ptr %t4555
  %r4556 = call i64 @rt_m_copy_hook()
  store i64 %r4556, ptr %t4557
  %r4558 = call i64 @rt_die()
  store i64 %r4558, ptr %t4559
  store i64 0, ptr %t4550
  br label %L4553
L4553:
  store i64 11, ptr %t4560
  %r4561 = load i64, ptr %t4560
  %r4562 = call i64 @rt_st(i64 %r4561)
  store i64 %r4562, ptr %t4563
  %r4564 = load i64, ptr %t4563
  %r4565 = load i64, ptr %t4480
  store i64 %r4565, ptr %t4566
  %r4567 = load i64, ptr %t4566
  %r4568 = load i64, ptr %t4481
  store i64 %r4568, ptr %t4569
  %r4570 = load i64, ptr %t4569
  %r4571 = load i64, ptr %t4563
  %r4572 = load i64, ptr %t4566
  %r4573 = load i64, ptr %t4569
  %r4574 = call i64 @tr_call2(i64 %r4571, i64 %r4572, i64 %r4573)
  store i64 %r4574, ptr %t4575
  %r4576 = load i64, ptr %t4575
  ret i64 %r4576
L4577:
  store i64 0, ptr %t4534
  br label %L4537
L4537:
  %r4578 = load i64, ptr %t4481
  store i64 %r4578, ptr %t4579
  %r4580 = load i64, ptr %t4579
  ret i64 %r4580
}
define i64 @rt_vec_free(i64 %a105) {
entry:
  %t4581 = alloca i64
  %t4583 = alloca i64
  %t4584 = alloca i64
  %t4589 = alloca i64
  %t4596 = alloca i64
  %t4592 = alloca i64
  %t4600 = alloca i64
  %t4603 = alloca i64
  %t4605 = alloca i64
  %t4607 = alloca i64
  %t4610 = alloca i64
  %t4612 = alloca i64
  %t4614 = alloca i64
  %t4615 = alloca i64
  %t4619 = alloca i64
  %t4622 = alloca i64
  %t4624 = alloca i64
  %t4625 = alloca i64
  %t4627 = alloca i64
  %t4632 = alloca i64
  %t4634 = alloca i64
  %t4639 = alloca i64
  %t4643 = alloca i64
  %t4646 = alloca i64
  %t4649 = alloca i64
  %t4650 = alloca i64
  %t4654 = alloca i64
  %t4657 = alloca i64
  %t4659 = alloca i64
  %t4660 = alloca i64
  %t4664 = alloca i64
  %t4668 = alloca i64
  %t4671 = alloca i64
  %t4674 = alloca i64
  %t4675 = alloca i64
  %t4679 = alloca i64
  %t4682 = alloca i64
  %t4685 = alloca i64
  %t4687 = alloca i64
  %t4689 = alloca i64
  %t4690 = alloca i64
  %t4694 = alloca i64
  %t4697 = alloca i64
  %t4701 = alloca i64
  %t4702 = alloca i64
  %t4706 = alloca i64
  %t4708 = alloca i64
  %t4711 = alloca i64
  %t4713 = alloca i64
  %t4714 = alloca i64
  %t4718 = alloca i64
  %t4720 = alloca i64
  %t4723 = alloca i64
  %t4725 = alloca i64
  %t4727 = alloca i64
  %t4730 = alloca i64
  %t4731 = alloca i64
  %t4735 = alloca i64
  %t4738 = alloca i64
  %t4739 = alloca i64
  %t4742 = alloca i64
  %t4743 = alloca i64
  %t4747 = alloca i64
  %t4750 = alloca i64
  %t4751 = alloca i64
  %t4753 = alloca i64
  %t4756 = alloca i64
  %t4757 = alloca i64
  %t4761 = alloca i64
  %t4764 = alloca i64
  %t4765 = alloca i64
  store i64 %a105, ptr %t4581
  %r4582 = load i64, ptr %t4581
  store i64 %r4582, ptr %t4583
  store i64 -1, ptr %t4584
  %r4585 = load i64, ptr %t4583
  %r4586 = load i64, ptr %t4584
  %r4587 = icmp eq i64 %r4585, %r4586
  %r4588 = zext i1 %r4587 to i64
  store i64 %r4588, ptr %t4589
  %r4590 = load i64, ptr %t4589
  %r4591 = icmp ne i64 %r4590, 0
  store i64 zeroinitializer, ptr %t4592
  br i1 %r4591, label %L4593, label %L4595
L4593:
  store i64 0, ptr %t4596
  %r4597 = load i64, ptr %t4596
  ret i64 %r4597
L4598:
  store i64 0, ptr %t4592
  br label %L4595
L4595:
  %r4599 = load i64, ptr %t4581
  store i64 %r4599, ptr %t4600
  %r4601 = load i64, ptr %t4600
  %r4602 = call i64 @rt_vec_obj(i64 %r4601)
  store i64 %r4602, ptr %t4603
  %r4604 = load i64, ptr %t4603
  store i64 %r4604, ptr %t4605
  %r4606 = load i64, ptr %t4605
  store i64 %r4606, ptr %t4607
  %r4608 = load i64, ptr %t4607
  %r4609 = call i64 @rt_peek(i64 %r4608)
  store i64 %r4609, ptr %t4610
  %r4611 = load i64, ptr %t4610
  store i64 %r4611, ptr %t4612
  %r4613 = load i64, ptr %t4605
  store i64 %r4613, ptr %t4614
  store i64 24, ptr %t4615
  %r4616 = load i64, ptr %t4614
  %r4617 = load i64, ptr %t4615
  %r4618 = call i64 @rt_wadd(i64 %r4616, i64 %r4617, i64 7)
  store i64 %r4618, ptr %t4619
  %r4620 = load i64, ptr %t4619
  %r4621 = call i64 @rt_peek(i64 %r4620)
  store i64 %r4621, ptr %t4622
  %r4623 = load i64, ptr %t4622
  store i64 %r4623, ptr %t4624
  store i64 0, ptr %t4625
  %r4626 = load i64, ptr %t4625
  store i64 %r4626, ptr %t4627
  br label %L4628
L4628:
  %r4631 = load i64, ptr %t4627
  store i64 %r4631, ptr %t4632
  %r4633 = load i64, ptr %t4612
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
  %r4642 = load i64, ptr %t4624
  store i64 %r4642, ptr %t4643
  %r4644 = load i64, ptr %t4643
  %r4645 = load i64, ptr %t4581
  store i64 %r4645, ptr %t4646
  %r4647 = load i64, ptr %t4646
  %r4648 = call i64 @rt_v_slot(i64 %r4647)
  store i64 %r4648, ptr %t4649
  store i64 16, ptr %t4650
  %r4651 = load i64, ptr %t4649
  %r4652 = load i64, ptr %t4650
  %r4653 = call i64 @rt_wadd(i64 %r4651, i64 %r4652, i64 7)
  store i64 %r4653, ptr %t4654
  %r4655 = load i64, ptr %t4654
  %r4656 = call i64 @rt_peek(i64 %r4655)
  store i64 %r4656, ptr %t4657
  %r4658 = load i64, ptr %t4627
  store i64 %r4658, ptr %t4659
  store i64 8, ptr %t4660
  %r4661 = load i64, ptr %t4659
  %r4662 = load i64, ptr %t4660
  %r4663 = call i64 @rt_wmul(i64 %r4661, i64 %r4662, i64 7)
  store i64 %r4663, ptr %t4664
  %r4665 = load i64, ptr %t4657
  %r4666 = load i64, ptr %t4664
  %r4667 = call i64 @rt_wadd(i64 %r4665, i64 %r4666, i64 7)
  store i64 %r4667, ptr %t4668
  %r4669 = load i64, ptr %t4668
  %r4670 = call i64 @rt_peek(i64 %r4669)
  store i64 %r4670, ptr %t4671
  %r4672 = load i64, ptr %t4671
  %r4673 = call i64 @rt_vec_drop_elem(i64 %r4644,i64 %r4672)
  store i64 %r4673, ptr %t4674
  store i64 1, ptr %t4675
  %r4676 = load i64, ptr %t4627
  %r4677 = load i64, ptr %t4675
  %r4678 = call i64 @rt_wadd(i64 %r4676, i64 %r4677, i64 7)
  store i64 %r4678, ptr %t4679
  %r4680 = load i64, ptr %t4679
  store i64 %r4680, ptr %t4627
  br label %L4628
L4630:
  %r4681 = load i64, ptr %t4581
  store i64 %r4681, ptr %t4682
  %r4683 = load i64, ptr %t4682
  %r4684 = call i64 @rt_v_slot(i64 %r4683)
  store i64 %r4684, ptr %t4685
  %r4686 = load i64, ptr %t4685
  store i64 %r4686, ptr %t4687
  %r4688 = load i64, ptr %t4687
  store i64 %r4688, ptr %t4689
  store i64 16, ptr %t4690
  %r4691 = load i64, ptr %t4689
  %r4692 = load i64, ptr %t4690
  %r4693 = call i64 @rt_wadd(i64 %r4691, i64 %r4692, i64 7)
  store i64 %r4693, ptr %t4694
  %r4695 = load i64, ptr %t4694
  %r4696 = call i64 @rt_peek(i64 %r4695)
  store i64 %r4696, ptr %t4697
  %r4698 = load i64, ptr %t4697
  %r4699 = load i64, ptr %t4697
  call void @free(i64 %r4699)
  %r4700 = load i64, ptr %t4687
  store i64 %r4700, ptr %t4701
  store i64 16, ptr %t4702
  %r4703 = load i64, ptr %t4701
  %r4704 = load i64, ptr %t4702
  %r4705 = call i64 @rt_wadd(i64 %r4703, i64 %r4704, i64 7)
  store i64 %r4705, ptr %t4706
  %r4707 = load i64, ptr %t4706
  store i64 0, ptr %t4708
  %r4709 = load i64, ptr %t4708
  %r4710 = call i64 @rt_poke(i64 %r4707,i64 %r4709)
  store i64 %r4710, ptr %t4711
  %r4712 = load i64, ptr %t4687
  store i64 %r4712, ptr %t4713
  store i64 8, ptr %t4714
  %r4715 = load i64, ptr %t4713
  %r4716 = load i64, ptr %t4714
  %r4717 = call i64 @rt_wadd(i64 %r4715, i64 %r4716, i64 7)
  store i64 %r4717, ptr %t4718
  %r4719 = load i64, ptr %t4718
  store i64 -1, ptr %t4720
  %r4721 = load i64, ptr %t4720
  %r4722 = call i64 @rt_poke(i64 %r4719,i64 %r4721)
  store i64 %r4722, ptr %t4723
  %r4724 = load i64, ptr %t4687
  store i64 %r4724, ptr %t4725
  %r4726 = load i64, ptr %t4725
  store i64 8, ptr %t4727
  %r4728 = load i64, ptr %t4727
  %r4729 = call i64 @rt_st(i64 %r4728)
  store i64 %r4729, ptr %t4730
  store i64 1, ptr %t4731
  %r4732 = load i64, ptr %t4730
  %r4733 = load i64, ptr %t4731
  %r4734 = call i64 @rt_wsub(i64 %r4732, i64 %r4733, i64 7)
  store i64 %r4734, ptr %t4735
  %r4736 = load i64, ptr %t4735
  %r4737 = call i64 @rt_poke(i64 %r4726,i64 %r4736)
  store i64 %r4737, ptr %t4738
  store i64 8, ptr %t4739
  %r4740 = load i64, ptr %t4739
  %r4741 = load i64, ptr %t4581
  store i64 %r4741, ptr %t4742
  store i64 1, ptr %t4743
  %r4744 = load i64, ptr %t4742
  %r4745 = load i64, ptr %t4743
  %r4746 = call i64 @rt_wadd(i64 %r4744, i64 %r4745, i64 7)
  store i64 %r4746, ptr %t4747
  %r4748 = load i64, ptr %t4747
  %r4749 = call i64 @rt_set_st(i64 %r4740,i64 %r4748)
  store i64 %r4749, ptr %t4750
  store i64 9, ptr %t4751
  %r4752 = load i64, ptr %t4751
  store i64 9, ptr %t4753
  %r4754 = load i64, ptr %t4753
  %r4755 = call i64 @rt_st(i64 %r4754)
  store i64 %r4755, ptr %t4756
  store i64 1, ptr %t4757
  %r4758 = load i64, ptr %t4756
  %r4759 = load i64, ptr %t4757
  %r4760 = call i64 @rt_wsub(i64 %r4758, i64 %r4759, i64 7)
  store i64 %r4760, ptr %t4761
  %r4762 = load i64, ptr %t4761
  %r4763 = call i64 @rt_set_st(i64 %r4752,i64 %r4762)
  store i64 %r4763, ptr %t4764
  store i64 0, ptr %t4765
  %r4766 = load i64, ptr %t4765
  ret i64 %r4766
}
define i64 @rt_vec_len(i64 %a106) {
entry:
  %t4767 = alloca i64
  %t4769 = alloca i64
  %t4772 = alloca i64
  %t4775 = alloca i64
  store i64 %a106, ptr %t4767
  %r4768 = load i64, ptr %t4767
  store i64 %r4768, ptr %t4769
  %r4770 = load i64, ptr %t4769
  %r4771 = call i64 @rt_vec_obj(i64 %r4770)
  store i64 %r4771, ptr %t4772
  %r4773 = load i64, ptr %t4772
  %r4774 = call i64 @rt_peek(i64 %r4773)
  store i64 %r4774, ptr %t4775
  %r4776 = load i64, ptr %t4775
  ret i64 %r4776
}
define i64 @rt_vec_push(i64 %a107,i64 %a108) {
entry:
  %t4777 = alloca i64
  %t4778 = alloca i64
  %t4780 = alloca i64
  %t4783 = alloca i64
  %t4785 = alloca i64
  %t4787 = alloca i64
  %t4790 = alloca i64
  %t4792 = alloca i64
  %t4794 = alloca i64
  %t4795 = alloca i64
  %t4799 = alloca i64
  %t4801 = alloca i64
  %t4802 = alloca i64
  %t4806 = alloca i64
  %t4809 = alloca i64
  %t4814 = alloca i64
  %t4822 = alloca i64
  %t4823 = alloca i64
  %t4827 = alloca i64
  %t4830 = alloca i64
  %t4833 = alloca i64
  %t4834 = alloca i64
  %t4838 = alloca i64
  %t4840 = alloca i64
  %t4843 = alloca i64
  %t4845 = alloca i64
  %t4847 = alloca i64
  %t4849 = alloca i64
  %t4850 = alloca i64
  %t4854 = alloca i64
  %t4859 = alloca i64
  %t4867 = alloca i64
  %t4862 = alloca i64
  %t4869 = alloca i64
  %t4870 = alloca i64
  %t4874 = alloca i64
  %t4877 = alloca i64
  %t4878 = alloca i64
  %t4882 = alloca i64
  %t4885 = alloca i64
  %t4888 = alloca i64
  %t4889 = alloca i64
  %t4893 = alloca i64
  %t4896 = alloca i64
  %t4899 = alloca i64
  %t4901 = alloca i64
  %t4902 = alloca i64
  %t4906 = alloca i64
  %t4909 = alloca i64
  %t4912 = alloca i64
  %t4817 = alloca i64
  %t4914 = alloca i64
  %t4915 = alloca i64
  %t4919 = alloca i64
  %t4922 = alloca i64
  %t4924 = alloca i64
  %t4925 = alloca i64
  %t4929 = alloca i64
  %t4933 = alloca i64
  %t4936 = alloca i64
  %t4939 = alloca i64
  %t4941 = alloca i64
  %t4944 = alloca i64
  %t4945 = alloca i64
  %t4949 = alloca i64
  %t4952 = alloca i64
  %t4953 = alloca i64
  store i64 %a107, ptr %t4777
  store i64 %a108, ptr %t4778
  %r4779 = load i64, ptr %t4777
  store i64 %r4779, ptr %t4780
  %r4781 = load i64, ptr %t4780
  %r4782 = call i64 @rt_vec_obj(i64 %r4781)
  store i64 %r4782, ptr %t4783
  %r4784 = load i64, ptr %t4783
  store i64 %r4784, ptr %t4785
  %r4786 = load i64, ptr %t4785
  store i64 %r4786, ptr %t4787
  %r4788 = load i64, ptr %t4787
  %r4789 = call i64 @rt_peek(i64 %r4788)
  store i64 %r4789, ptr %t4790
  %r4791 = load i64, ptr %t4790
  store i64 %r4791, ptr %t4792
  %r4793 = load i64, ptr %t4792
  store i64 %r4793, ptr %t4794
  store i64 1, ptr %t4795
  %r4796 = load i64, ptr %t4794
  %r4797 = load i64, ptr %t4795
  %r4798 = call i64 @rt_wadd(i64 %r4796, i64 %r4797, i64 7)
  store i64 %r4798, ptr %t4799
  %r4800 = load i64, ptr %t4785
  store i64 %r4800, ptr %t4801
  store i64 8, ptr %t4802
  %r4803 = load i64, ptr %t4801
  %r4804 = load i64, ptr %t4802
  %r4805 = call i64 @rt_wadd(i64 %r4803, i64 %r4804, i64 7)
  store i64 %r4805, ptr %t4806
  %r4807 = load i64, ptr %t4806
  %r4808 = call i64 @rt_peek(i64 %r4807)
  store i64 %r4808, ptr %t4809
  %r4810 = load i64, ptr %t4799
  %r4811 = load i64, ptr %t4809
  %r4812 = icmp sgt i64 %r4810, %r4811
  %r4813 = zext i1 %r4812 to i64
  store i64 %r4813, ptr %t4814
  %r4815 = load i64, ptr %t4814
  %r4816 = icmp ne i64 %r4815, 0
  store i64 zeroinitializer, ptr %t4817
  br i1 %r4816, label %L4818, label %L4820
L4818:
  %r4821 = load i64, ptr %t4785
  store i64 %r4821, ptr %t4822
  store i64 8, ptr %t4823
  %r4824 = load i64, ptr %t4822
  %r4825 = load i64, ptr %t4823
  %r4826 = call i64 @rt_wadd(i64 %r4824, i64 %r4825, i64 7)
  store i64 %r4826, ptr %t4827
  %r4828 = load i64, ptr %t4827
  %r4829 = call i64 @rt_peek(i64 %r4828)
  store i64 %r4829, ptr %t4830
  %r4831 = load i64, ptr %t4830
  %r4832 = load i64, ptr %t4792
  store i64 %r4832, ptr %t4833
  store i64 1, ptr %t4834
  %r4835 = load i64, ptr %t4833
  %r4836 = load i64, ptr %t4834
  %r4837 = call i64 @rt_wadd(i64 %r4835, i64 %r4836, i64 7)
  store i64 %r4837, ptr %t4838
  %r4839 = load i64, ptr %t4838
  store i64 8, ptr %t4840
  %r4841 = load i64, ptr %t4840
  %r4842 = call i64 @rt_grown_cap(i64 %r4831,i64 %r4839,i64 %r4841)
  store i64 %r4842, ptr %t4843
  %r4844 = load i64, ptr %t4843
  store i64 %r4844, ptr %t4845
  %r4846 = load i64, ptr %t4845
  store i64 %r4846, ptr %t4847
  %r4848 = call i64 @rt_max_word()
  store i64 %r4848, ptr %t4849
  store i64 8, ptr %t4850
  %r4851 = load i64, ptr %t4849
  %r4852 = load i64, ptr %t4850
  %r4853 = call i64 @rt_wquotient(i64 %r4851, i64 %r4852, i64 7)
  store i64 %r4853, ptr %t4854
  %r4855 = load i64, ptr %t4847
  %r4856 = load i64, ptr %t4854
  %r4857 = icmp sgt i64 %r4855, %r4856
  %r4858 = zext i1 %r4857 to i64
  store i64 %r4858, ptr %t4859
  %r4860 = load i64, ptr %t4859
  %r4861 = icmp ne i64 %r4860, 0
  store i64 zeroinitializer, ptr %t4862
  br i1 %r4861, label %L4863, label %L4865
L4863:
  %r4866 = call i64 @rt_sv_fail()
  store i64 %r4866, ptr %t4867
  store i64 0, ptr %t4862
  br label %L4865
L4865:
  %r4868 = load i64, ptr %t4785
  store i64 %r4868, ptr %t4869
  store i64 16, ptr %t4870
  %r4871 = load i64, ptr %t4869
  %r4872 = load i64, ptr %t4870
  %r4873 = call i64 @rt_wadd(i64 %r4871, i64 %r4872, i64 7)
  store i64 %r4873, ptr %t4874
  %r4875 = load i64, ptr %t4874
  %r4876 = load i64, ptr %t4785
  store i64 %r4876, ptr %t4877
  store i64 16, ptr %t4878
  %r4879 = load i64, ptr %t4877
  %r4880 = load i64, ptr %t4878
  %r4881 = call i64 @rt_wadd(i64 %r4879, i64 %r4880, i64 7)
  store i64 %r4881, ptr %t4882
  %r4883 = load i64, ptr %t4882
  %r4884 = call i64 @rt_peek(i64 %r4883)
  store i64 %r4884, ptr %t4885
  %r4886 = load i64, ptr %t4885
  %r4887 = load i64, ptr %t4845
  store i64 %r4887, ptr %t4888
  store i64 8, ptr %t4889
  %r4890 = load i64, ptr %t4888
  %r4891 = load i64, ptr %t4889
  %r4892 = call i64 @rt_wmul(i64 %r4890, i64 %r4891, i64 7)
  store i64 %r4892, ptr %t4893
  %r4894 = load i64, ptr %t4893
  %r4895 = call i64 @rt_resize(i64 %r4886,i64 %r4894)
  store i64 %r4895, ptr %t4896
  %r4897 = load i64, ptr %t4896
  %r4898 = call i64 @rt_poke(i64 %r4875,i64 %r4897)
  store i64 %r4898, ptr %t4899
  %r4900 = load i64, ptr %t4785
  store i64 %r4900, ptr %t4901
  store i64 8, ptr %t4902
  %r4903 = load i64, ptr %t4901
  %r4904 = load i64, ptr %t4902
  %r4905 = call i64 @rt_wadd(i64 %r4903, i64 %r4904, i64 7)
  store i64 %r4905, ptr %t4906
  %r4907 = load i64, ptr %t4906
  %r4908 = load i64, ptr %t4845
  store i64 %r4908, ptr %t4909
  %r4910 = load i64, ptr %t4909
  %r4911 = call i64 @rt_poke(i64 %r4907,i64 %r4910)
  store i64 %r4911, ptr %t4912
  store i64 0, ptr %t4817
  br label %L4820
L4820:
  %r4913 = load i64, ptr %t4785
  store i64 %r4913, ptr %t4914
  store i64 16, ptr %t4915
  %r4916 = load i64, ptr %t4914
  %r4917 = load i64, ptr %t4915
  %r4918 = call i64 @rt_wadd(i64 %r4916, i64 %r4917, i64 7)
  store i64 %r4918, ptr %t4919
  %r4920 = load i64, ptr %t4919
  %r4921 = call i64 @rt_peek(i64 %r4920)
  store i64 %r4921, ptr %t4922
  %r4923 = load i64, ptr %t4792
  store i64 %r4923, ptr %t4924
  store i64 8, ptr %t4925
  %r4926 = load i64, ptr %t4924
  %r4927 = load i64, ptr %t4925
  %r4928 = call i64 @rt_wmul(i64 %r4926, i64 %r4927, i64 7)
  store i64 %r4928, ptr %t4929
  %r4930 = load i64, ptr %t4922
  %r4931 = load i64, ptr %t4929
  %r4932 = call i64 @rt_wadd(i64 %r4930, i64 %r4931, i64 7)
  store i64 %r4932, ptr %t4933
  %r4934 = load i64, ptr %t4933
  %r4935 = load i64, ptr %t4778
  store i64 %r4935, ptr %t4936
  %r4937 = load i64, ptr %t4936
  %r4938 = call i64 @rt_poke(i64 %r4934,i64 %r4937)
  store i64 %r4938, ptr %t4939
  %r4940 = load i64, ptr %t4785
  store i64 %r4940, ptr %t4941
  %r4942 = load i64, ptr %t4941
  %r4943 = load i64, ptr %t4792
  store i64 %r4943, ptr %t4944
  store i64 1, ptr %t4945
  %r4946 = load i64, ptr %t4944
  %r4947 = load i64, ptr %t4945
  %r4948 = call i64 @rt_wadd(i64 %r4946, i64 %r4947, i64 7)
  store i64 %r4948, ptr %t4949
  %r4950 = load i64, ptr %t4949
  %r4951 = call i64 @rt_poke(i64 %r4942,i64 %r4950)
  store i64 %r4951, ptr %t4952
  store i64 0, ptr %t4953
  %r4954 = load i64, ptr %t4953
  ret i64 %r4954
}
define i64 @rt_oob(i64 %a109) {
entry:
  %t4955 = alloca i64
  %t4957 = alloca i64
  %t4959 = alloca i64
  %t4961 = alloca i64
  %t4964 = alloca i64
  %t4966 = alloca i64
  store i64 %a109, ptr %t4955
  %r4956 = call i64 @rt_m_prefix()
  store i64 %r4956, ptr %t4957
  %r4958 = call i64 @rt_m_oob()
  store i64 %r4958, ptr %t4959
  %r4960 = load i64, ptr %t4955
  store i64 %r4960, ptr %t4961
  %r4962 = load i64, ptr %t4961
  %r4963 = call i64 @rt_err_int(i64 %r4962)
  store i64 %r4963, ptr %t4964
  %r4965 = call i64 @rt_die()
  store i64 %r4965, ptr %t4966
  %r4967 = load i64, ptr %t4966
  ret i64 %r4967
}
define i64 @rt_vec_get(i64 %a110,i64 %a111) {
entry:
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
  store i64 %a110, ptr %t4968
  store i64 %a111, ptr %t4969
  %r4970 = load i64, ptr %t4968
  store i64 %r4970, ptr %t4971
  %r4972 = load i64, ptr %t4971
  %r4973 = call i64 @rt_vec_obj(i64 %r4972)
  store i64 %r4973, ptr %t4974
  %r4975 = load i64, ptr %t4974
  store i64 %r4975, ptr %t4976
  %r4977 = load i64, ptr %t4969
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
  %r4991 = load i64, ptr %t4969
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
  %r5028 = load i64, ptr %t4969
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
  %r5040 = call i64 @rt_peek(i64 %r5039)
  store i64 %r5040, ptr %t5041
  %r5042 = load i64, ptr %t5041
  ret i64 %r5042
}
define i64 @rt_vec_set(i64 %a112,i64 %a113,i64 %a114) {
entry:
  %t5043 = alloca i64
  %t5044 = alloca i64
  %t5045 = alloca i64
  %t5047 = alloca i64
  %t5050 = alloca i64
  %t5052 = alloca i64
  %t5054 = alloca i64
  %t5055 = alloca i64
  %t5060 = alloca i64
  %t5062 = alloca i64
  %t5068 = alloca i64
  %t5070 = alloca i64
  %t5073 = alloca i64
  %t5078 = alloca i64
  %t5087 = alloca i64
  %t5090 = alloca i64
  %t5093 = alloca i64
  %t5082 = alloca i64
  %t5095 = alloca i64
  %t5096 = alloca i64
  %t5100 = alloca i64
  %t5103 = alloca i64
  %t5105 = alloca i64
  %t5106 = alloca i64
  %t5110 = alloca i64
  %t5114 = alloca i64
  %t5117 = alloca i64
  %t5120 = alloca i64
  %t5121 = alloca i64
  store i64 %a112, ptr %t5043
  store i64 %a113, ptr %t5044
  store i64 %a114, ptr %t5045
  %r5046 = load i64, ptr %t5043
  store i64 %r5046, ptr %t5047
  %r5048 = load i64, ptr %t5047
  %r5049 = call i64 @rt_vec_obj(i64 %r5048)
  store i64 %r5049, ptr %t5050
  %r5051 = load i64, ptr %t5050
  store i64 %r5051, ptr %t5052
  %r5053 = load i64, ptr %t5044
  store i64 %r5053, ptr %t5054
  store i64 0, ptr %t5055
  %r5056 = load i64, ptr %t5054
  %r5057 = load i64, ptr %t5055
  %r5058 = icmp slt i64 %r5056, %r5057
  %r5059 = zext i1 %r5058 to i64
  store i64 %r5059, ptr %t5060
  %r5061 = load i64, ptr %t5060
  store i64 %r5061, ptr %t5062
  %r5063 = load i64, ptr %t5062
  %r5064 = icmp ne i64 %r5063, 0
  br i1 %r5064, label %L5066, label %L5065
L5065:
  %r5067 = load i64, ptr %t5044
  store i64 %r5067, ptr %t5068
  %r5069 = load i64, ptr %t5052
  store i64 %r5069, ptr %t5070
  %r5071 = load i64, ptr %t5070
  %r5072 = call i64 @rt_peek(i64 %r5071)
  store i64 %r5072, ptr %t5073
  %r5074 = load i64, ptr %t5068
  %r5075 = load i64, ptr %t5073
  %r5076 = icmp sge i64 %r5074, %r5075
  %r5077 = zext i1 %r5076 to i64
  store i64 %r5077, ptr %t5078
  %r5079 = load i64, ptr %t5078
  store i64 %r5079, ptr %t5062
  br label %L5066
L5066:
  %r5080 = load i64, ptr %t5062
  %r5081 = icmp ne i64 %r5080, 0
  store i64 zeroinitializer, ptr %t5082
  br i1 %r5081, label %L5083, label %L5085
L5083:
  %r5086 = load i64, ptr %t5052
  store i64 %r5086, ptr %t5087
  %r5088 = load i64, ptr %t5087
  %r5089 = call i64 @rt_peek(i64 %r5088)
  store i64 %r5089, ptr %t5090
  %r5091 = load i64, ptr %t5090
  %r5092 = call i64 @rt_oob(i64 %r5091)
  store i64 %r5092, ptr %t5093
  store i64 0, ptr %t5082
  br label %L5085
L5085:
  %r5094 = load i64, ptr %t5052
  store i64 %r5094, ptr %t5095
  store i64 16, ptr %t5096
  %r5097 = load i64, ptr %t5095
  %r5098 = load i64, ptr %t5096
  %r5099 = call i64 @rt_wadd(i64 %r5097, i64 %r5098, i64 7)
  store i64 %r5099, ptr %t5100
  %r5101 = load i64, ptr %t5100
  %r5102 = call i64 @rt_peek(i64 %r5101)
  store i64 %r5102, ptr %t5103
  %r5104 = load i64, ptr %t5044
  store i64 %r5104, ptr %t5105
  store i64 8, ptr %t5106
  %r5107 = load i64, ptr %t5105
  %r5108 = load i64, ptr %t5106
  %r5109 = call i64 @rt_wmul(i64 %r5107, i64 %r5108, i64 7)
  store i64 %r5109, ptr %t5110
  %r5111 = load i64, ptr %t5103
  %r5112 = load i64, ptr %t5110
  %r5113 = call i64 @rt_wadd(i64 %r5111, i64 %r5112, i64 7)
  store i64 %r5113, ptr %t5114
  %r5115 = load i64, ptr %t5114
  %r5116 = load i64, ptr %t5045
  store i64 %r5116, ptr %t5117
  %r5118 = load i64, ptr %t5117
  %r5119 = call i64 @rt_poke(i64 %r5115,i64 %r5118)
  store i64 %r5119, ptr %t5120
  store i64 0, ptr %t5121
  %r5122 = load i64, ptr %t5121
  ret i64 %r5122
}
define i64 @rt_vec_pushk(i64 %a115,i64 %a116,i64 %a117) {
entry:
  %t5123 = alloca i64
  %t5124 = alloca i64
  %t5125 = alloca i64
  %t5127 = alloca i64
  %t5130 = alloca i64
  %t5131 = alloca i64
  %t5135 = alloca i64
  %t5138 = alloca i64
  %t5141 = alloca i64
  %t5143 = alloca i64
  %t5146 = alloca i64
  %t5149 = alloca i64
  store i64 %a115, ptr %t5123
  store i64 %a116, ptr %t5124
  store i64 %a117, ptr %t5125
  %r5126 = load i64, ptr %t5123
  store i64 %r5126, ptr %t5127
  %r5128 = load i64, ptr %t5127
  %r5129 = call i64 @rt_vec_obj(i64 %r5128)
  store i64 %r5129, ptr %t5130
  store i64 24, ptr %t5131
  %r5132 = load i64, ptr %t5130
  %r5133 = load i64, ptr %t5131
  %r5134 = call i64 @rt_wadd(i64 %r5132, i64 %r5133, i64 7)
  store i64 %r5134, ptr %t5135
  %r5136 = load i64, ptr %t5135
  %r5137 = load i64, ptr %t5125
  store i64 %r5137, ptr %t5138
  %r5139 = load i64, ptr %t5138
  %r5140 = call i64 @rt_poke(i64 %r5136,i64 %r5139)
  store i64 %r5140, ptr %t5141
  %r5142 = load i64, ptr %t5123
  store i64 %r5142, ptr %t5143
  %r5144 = load i64, ptr %t5143
  %r5145 = load i64, ptr %t5124
  store i64 %r5145, ptr %t5146
  %r5147 = load i64, ptr %t5146
  %r5148 = call i64 @rt_vec_push(i64 %r5144,i64 %r5147)
  store i64 %r5148, ptr %t5149
  %r5150 = load i64, ptr %t5149
  ret i64 %r5150
}
define i64 @rt_vec_set_own(i64 %a118,i64 %a119,i64 %a120,i64 %a121) {
entry:
  %t5151 = alloca i64
  %t5152 = alloca i64
  %t5153 = alloca i64
  %t5154 = alloca i64
  %t5156 = alloca i64
  %t5159 = alloca i64
  %t5161 = alloca i64
  %t5163 = alloca i64
  %t5164 = alloca i64
  %t5169 = alloca i64
  %t5171 = alloca i64
  %t5177 = alloca i64
  %t5179 = alloca i64
  %t5182 = alloca i64
  %t5187 = alloca i64
  %t5196 = alloca i64
  %t5199 = alloca i64
  %t5202 = alloca i64
  %t5191 = alloca i64
  %t5204 = alloca i64
  %t5205 = alloca i64
  %t5209 = alloca i64
  %t5212 = alloca i64
  %t5215 = alloca i64
  %t5217 = alloca i64
  %t5218 = alloca i64
  %t5222 = alloca i64
  %t5225 = alloca i64
  %t5227 = alloca i64
  %t5228 = alloca i64
  %t5232 = alloca i64
  %t5236 = alloca i64
  %t5238 = alloca i64
  %t5240 = alloca i64
  %t5243 = alloca i64
  %t5245 = alloca i64
  %t5247 = alloca i64
  %t5250 = alloca i64
  %t5253 = alloca i64
  %t5255 = alloca i64
  %t5258 = alloca i64
  %t5261 = alloca i64
  %t5262 = alloca i64
  store i64 %a118, ptr %t5151
  store i64 %a119, ptr %t5152
  store i64 %a120, ptr %t5153
  store i64 %a121, ptr %t5154
  %r5155 = load i64, ptr %t5151
  store i64 %r5155, ptr %t5156
  %r5157 = load i64, ptr %t5156
  %r5158 = call i64 @rt_vec_obj(i64 %r5157)
  store i64 %r5158, ptr %t5159
  %r5160 = load i64, ptr %t5159
  store i64 %r5160, ptr %t5161
  %r5162 = load i64, ptr %t5152
  store i64 %r5162, ptr %t5163
  store i64 0, ptr %t5164
  %r5165 = load i64, ptr %t5163
  %r5166 = load i64, ptr %t5164
  %r5167 = icmp slt i64 %r5165, %r5166
  %r5168 = zext i1 %r5167 to i64
  store i64 %r5168, ptr %t5169
  %r5170 = load i64, ptr %t5169
  store i64 %r5170, ptr %t5171
  %r5172 = load i64, ptr %t5171
  %r5173 = icmp ne i64 %r5172, 0
  br i1 %r5173, label %L5175, label %L5174
L5174:
  %r5176 = load i64, ptr %t5152
  store i64 %r5176, ptr %t5177
  %r5178 = load i64, ptr %t5161
  store i64 %r5178, ptr %t5179
  %r5180 = load i64, ptr %t5179
  %r5181 = call i64 @rt_peek(i64 %r5180)
  store i64 %r5181, ptr %t5182
  %r5183 = load i64, ptr %t5177
  %r5184 = load i64, ptr %t5182
  %r5185 = icmp sge i64 %r5183, %r5184
  %r5186 = zext i1 %r5185 to i64
  store i64 %r5186, ptr %t5187
  %r5188 = load i64, ptr %t5187
  store i64 %r5188, ptr %t5171
  br label %L5175
L5175:
  %r5189 = load i64, ptr %t5171
  %r5190 = icmp ne i64 %r5189, 0
  store i64 zeroinitializer, ptr %t5191
  br i1 %r5190, label %L5192, label %L5194
L5192:
  %r5195 = load i64, ptr %t5161
  store i64 %r5195, ptr %t5196
  %r5197 = load i64, ptr %t5196
  %r5198 = call i64 @rt_peek(i64 %r5197)
  store i64 %r5198, ptr %t5199
  %r5200 = load i64, ptr %t5199
  %r5201 = call i64 @rt_oob(i64 %r5200)
  store i64 %r5201, ptr %t5202
  store i64 0, ptr %t5191
  br label %L5194
L5194:
  %r5203 = load i64, ptr %t5161
  store i64 %r5203, ptr %t5204
  store i64 24, ptr %t5205
  %r5206 = load i64, ptr %t5204
  %r5207 = load i64, ptr %t5205
  %r5208 = call i64 @rt_wadd(i64 %r5206, i64 %r5207, i64 7)
  store i64 %r5208, ptr %t5209
  %r5210 = load i64, ptr %t5209
  %r5211 = load i64, ptr %t5154
  store i64 %r5211, ptr %t5212
  %r5213 = load i64, ptr %t5212
  %r5214 = call i64 @rt_poke(i64 %r5210,i64 %r5213)
  store i64 %r5214, ptr %t5215
  %r5216 = load i64, ptr %t5161
  store i64 %r5216, ptr %t5217
  store i64 16, ptr %t5218
  %r5219 = load i64, ptr %t5217
  %r5220 = load i64, ptr %t5218
  %r5221 = call i64 @rt_wadd(i64 %r5219, i64 %r5220, i64 7)
  store i64 %r5221, ptr %t5222
  %r5223 = load i64, ptr %t5222
  %r5224 = call i64 @rt_peek(i64 %r5223)
  store i64 %r5224, ptr %t5225
  %r5226 = load i64, ptr %t5152
  store i64 %r5226, ptr %t5227
  store i64 8, ptr %t5228
  %r5229 = load i64, ptr %t5227
  %r5230 = load i64, ptr %t5228
  %r5231 = call i64 @rt_wmul(i64 %r5229, i64 %r5230, i64 7)
  store i64 %r5231, ptr %t5232
  %r5233 = load i64, ptr %t5225
  %r5234 = load i64, ptr %t5232
  %r5235 = call i64 @rt_wadd(i64 %r5233, i64 %r5234, i64 7)
  store i64 %r5235, ptr %t5236
  %r5237 = load i64, ptr %t5236
  store i64 %r5237, ptr %t5238
  %r5239 = load i64, ptr %t5238
  store i64 %r5239, ptr %t5240
  %r5241 = load i64, ptr %t5240
  %r5242 = call i64 @rt_peek(i64 %r5241)
  store i64 %r5242, ptr %t5243
  %r5244 = load i64, ptr %t5243
  store i64 %r5244, ptr %t5245
  %r5246 = load i64, ptr %t5238
  store i64 %r5246, ptr %t5247
  %r5248 = load i64, ptr %t5247
  %r5249 = load i64, ptr %t5153
  store i64 %r5249, ptr %t5250
  %r5251 = load i64, ptr %t5250
  %r5252 = call i64 @rt_poke(i64 %r5248,i64 %r5251)
  store i64 %r5252, ptr %t5253
  %r5254 = load i64, ptr %t5154
  store i64 %r5254, ptr %t5255
  %r5256 = load i64, ptr %t5255
  %r5257 = load i64, ptr %t5245
  store i64 %r5257, ptr %t5258
  %r5259 = load i64, ptr %t5258
  %r5260 = call i64 @rt_vec_drop_elem(i64 %r5256,i64 %r5259)
  store i64 %r5260, ptr %t5261
  store i64 0, ptr %t5262
  %r5263 = load i64, ptr %t5262
  ret i64 %r5263
}
define i64 @rt_vec_repeat(i64 %a122,i64 %a123,i64 %a124,i64 %a125) {
entry:
  %t5264 = alloca i64
  %t5265 = alloca i64
  %t5266 = alloca i64
  %t5267 = alloca i64
  %t5269 = alloca i64
  %t5270 = alloca i64
  %t5275 = alloca i64
  %t5283 = alloca i64
  %t5286 = alloca i64
  %t5289 = alloca i64
  %t5290 = alloca i64
  %t5278 = alloca i64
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
  store i64 %a122, ptr %t5264
  store i64 %a123, ptr %t5265
  store i64 %a124, ptr %t5266
  store i64 %a125, ptr %t5267
  %r5268 = load i64, ptr %t5267
  store i64 %r5268, ptr %t5269
  store i64 0, ptr %t5270
  %r5271 = load i64, ptr %t5269
  %r5272 = load i64, ptr %t5270
  %r5273 = icmp sle i64 %r5271, %r5272
  %r5274 = zext i1 %r5273 to i64
  store i64 %r5274, ptr %t5275
  %r5276 = load i64, ptr %t5275
  %r5277 = icmp ne i64 %r5276, 0
  store i64 zeroinitializer, ptr %t5278
  br i1 %r5277, label %L5279, label %L5281
L5279:
  %r5282 = load i64, ptr %t5266
  store i64 %r5282, ptr %t5283
  %r5284 = load i64, ptr %t5283
  %r5285 = load i64, ptr %t5265
  store i64 %r5285, ptr %t5286
  %r5287 = load i64, ptr %t5286
  %r5288 = call i64 @rt_vec_drop_elem(i64 %r5284,i64 %r5287)
  store i64 %r5288, ptr %t5289
  store i64 0, ptr %t5290
  %r5291 = load i64, ptr %t5290
  ret i64 %r5291
L5292:
  store i64 0, ptr %t5278
  br label %L5281
L5281:
  %r5293 = load i64, ptr %t5264
  store i64 %r5293, ptr %t5294
  %r5295 = load i64, ptr %t5294
  %r5296 = load i64, ptr %t5265
  store i64 %r5296, ptr %t5297
  %r5298 = load i64, ptr %t5297
  %r5299 = load i64, ptr %t5266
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
  %r5312 = load i64, ptr %t5267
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
  %r5321 = load i64, ptr %t5264
  store i64 %r5321, ptr %t5322
  %r5323 = load i64, ptr %t5322
  %r5324 = load i64, ptr %t5266
  store i64 %r5324, ptr %t5325
  %r5326 = load i64, ptr %t5325
  %r5327 = load i64, ptr %t5265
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
  %r5338 = call i64 @rt_wadd(i64 %r5336, i64 %r5337, i64 7)
  store i64 %r5338, ptr %t5339
  %r5340 = load i64, ptr %t5339
  store i64 %r5340, ptr %t5306
  br label %L5307
L5309:
  store i64 0, ptr %t5341
  %r5342 = load i64, ptr %t5341
  ret i64 %r5342
}
define i64 @rt_vec_equal(i64 %a126,i64 %a127) {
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
  %t5393 = alloca i64
  %t5396 = alloca i64
  %t5398 = alloca i64
  %t5399 = alloca i64
  %t5401 = alloca i64
  %t5406 = alloca i64
  %t5408 = alloca i64
  %t5413 = alloca i64
  %t5417 = alloca i64
  %t5420 = alloca i64
  %t5421 = alloca i64
  %t5425 = alloca i64
  %t5428 = alloca i64
  %t5430 = alloca i64
  %t5431 = alloca i64
  %t5435 = alloca i64
  %t5439 = alloca i64
  %t5442 = alloca i64
  %t5444 = alloca i64
  %t5446 = alloca i64
  %t5449 = alloca i64
  %t5450 = alloca i64
  %t5454 = alloca i64
  %t5457 = alloca i64
  %t5459 = alloca i64
  %t5460 = alloca i64
  %t5464 = alloca i64
  %t5468 = alloca i64
  %t5471 = alloca i64
  %t5473 = alloca i64
  %t5475 = alloca i64
  %t5476 = alloca i64
  %t5481 = alloca i64
  %t5489 = alloca i64
  %t5492 = alloca i64
  %t5495 = alloca i64
  %t5496 = alloca i64
  %t5501 = alloca i64
  %t5508 = alloca i64
  %t5504 = alloca i64
  %t5513 = alloca i64
  %t5515 = alloca i64
  %t5520 = alloca i64
  %t5527 = alloca i64
  %t5523 = alloca i64
  %t5484 = alloca i64
  %t5531 = alloca i64
  %t5535 = alloca i64
  %t5537 = alloca i64
  store i64 %a126, ptr %t5343
  store i64 %a127, ptr %t5344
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
  %r5387 = load i64, ptr %t5351
  store i64 %r5387, ptr %t5388
  store i64 24, ptr %t5389
  %r5390 = load i64, ptr %t5388
  %r5391 = load i64, ptr %t5389
  %r5392 = call i64 @rt_wadd(i64 %r5390, i64 %r5391, i64 7)
  store i64 %r5392, ptr %t5393
  %r5394 = load i64, ptr %t5393
  %r5395 = call i64 @rt_peek(i64 %r5394)
  store i64 %r5395, ptr %t5396
  %r5397 = load i64, ptr %t5396
  store i64 %r5397, ptr %t5398
  store i64 0, ptr %t5399
  %r5400 = load i64, ptr %t5399
  store i64 %r5400, ptr %t5401
  br label %L5402
L5402:
  %r5405 = load i64, ptr %t5401
  store i64 %r5405, ptr %t5406
  %r5407 = load i64, ptr %t5365
  store i64 %r5407, ptr %t5408
  %r5409 = load i64, ptr %t5406
  %r5410 = load i64, ptr %t5408
  %r5411 = icmp slt i64 %r5409, %r5410
  %r5412 = zext i1 %r5411 to i64
  store i64 %r5412, ptr %t5413
  %r5414 = load i64, ptr %t5413
  %r5415 = icmp ne i64 %r5414, 0
  br i1 %r5415, label %L5403, label %L5404
L5403:
  %r5416 = load i64, ptr %t5343
  store i64 %r5416, ptr %t5417
  %r5418 = load i64, ptr %t5417
  %r5419 = call i64 @rt_v_slot(i64 %r5418)
  store i64 %r5419, ptr %t5420
  store i64 16, ptr %t5421
  %r5422 = load i64, ptr %t5420
  %r5423 = load i64, ptr %t5421
  %r5424 = call i64 @rt_wadd(i64 %r5422, i64 %r5423, i64 7)
  store i64 %r5424, ptr %t5425
  %r5426 = load i64, ptr %t5425
  %r5427 = call i64 @rt_peek(i64 %r5426)
  store i64 %r5427, ptr %t5428
  %r5429 = load i64, ptr %t5401
  store i64 %r5429, ptr %t5430
  store i64 8, ptr %t5431
  %r5432 = load i64, ptr %t5430
  %r5433 = load i64, ptr %t5431
  %r5434 = call i64 @rt_wmul(i64 %r5432, i64 %r5433, i64 7)
  store i64 %r5434, ptr %t5435
  %r5436 = load i64, ptr %t5428
  %r5437 = load i64, ptr %t5435
  %r5438 = call i64 @rt_wadd(i64 %r5436, i64 %r5437, i64 7)
  store i64 %r5438, ptr %t5439
  %r5440 = load i64, ptr %t5439
  %r5441 = call i64 @rt_peek(i64 %r5440)
  store i64 %r5441, ptr %t5442
  %r5443 = load i64, ptr %t5442
  store i64 %r5443, ptr %t5444
  %r5445 = load i64, ptr %t5344
  store i64 %r5445, ptr %t5446
  %r5447 = load i64, ptr %t5446
  %r5448 = call i64 @rt_v_slot(i64 %r5447)
  store i64 %r5448, ptr %t5449
  store i64 16, ptr %t5450
  %r5451 = load i64, ptr %t5449
  %r5452 = load i64, ptr %t5450
  %r5453 = call i64 @rt_wadd(i64 %r5451, i64 %r5452, i64 7)
  store i64 %r5453, ptr %t5454
  %r5455 = load i64, ptr %t5454
  %r5456 = call i64 @rt_peek(i64 %r5455)
  store i64 %r5456, ptr %t5457
  %r5458 = load i64, ptr %t5401
  store i64 %r5458, ptr %t5459
  store i64 8, ptr %t5460
  %r5461 = load i64, ptr %t5459
  %r5462 = load i64, ptr %t5460
  %r5463 = call i64 @rt_wmul(i64 %r5461, i64 %r5462, i64 7)
  store i64 %r5463, ptr %t5464
  %r5465 = load i64, ptr %t5457
  %r5466 = load i64, ptr %t5464
  %r5467 = call i64 @rt_wadd(i64 %r5465, i64 %r5466, i64 7)
  store i64 %r5467, ptr %t5468
  %r5469 = load i64, ptr %t5468
  %r5470 = call i64 @rt_peek(i64 %r5469)
  store i64 %r5470, ptr %t5471
  %r5472 = load i64, ptr %t5471
  store i64 %r5472, ptr %t5473
  %r5474 = load i64, ptr %t5398
  store i64 %r5474, ptr %t5475
  store i64 1000000, ptr %t5476
  %r5477 = load i64, ptr %t5475
  %r5478 = load i64, ptr %t5476
  %r5479 = icmp sge i64 %r5477, %r5478
  %r5480 = zext i1 %r5479 to i64
  store i64 %r5480, ptr %t5481
  %r5482 = load i64, ptr %t5481
  %r5483 = icmp ne i64 %r5482, 0
  store i64 zeroinitializer, ptr %t5484
  br i1 %r5483, label %L5485, label %L5486
L5485:
  %r5488 = load i64, ptr %t5444
  store i64 %r5488, ptr %t5489
  %r5490 = load i64, ptr %t5489
  %r5491 = load i64, ptr %t5473
  store i64 %r5491, ptr %t5492
  %r5493 = load i64, ptr %t5492
  %r5494 = call i64 @rt_vec_equal(i64 %r5490,i64 %r5493)
  store i64 %r5494, ptr %t5495
  store i64 0, ptr %t5496
  %r5497 = load i64, ptr %t5495
  %r5498 = load i64, ptr %t5496
  %r5499 = icmp eq i64 %r5497, %r5498
  %r5500 = zext i1 %r5499 to i64
  store i64 %r5500, ptr %t5501
  %r5502 = load i64, ptr %t5501
  %r5503 = icmp ne i64 %r5502, 0
  store i64 zeroinitializer, ptr %t5504
  br i1 %r5503, label %L5505, label %L5507
L5505:
  store i64 0, ptr %t5508
  %r5509 = load i64, ptr %t5508
  ret i64 %r5509
L5510:
  store i64 0, ptr %t5504
  br label %L5507
L5507:
  %r5511 = load i64, ptr %t5504
  store i64 %r5511, ptr %t5484
  br label %L5487
L5486:
  %r5512 = load i64, ptr %t5444
  store i64 %r5512, ptr %t5513
  %r5514 = load i64, ptr %t5473
  store i64 %r5514, ptr %t5515
  %r5516 = load i64, ptr %t5513
  %r5517 = load i64, ptr %t5515
  %r5518 = icmp ne i64 %r5516, %r5517
  %r5519 = zext i1 %r5518 to i64
  store i64 %r5519, ptr %t5520
  %r5521 = load i64, ptr %t5520
  %r5522 = icmp ne i64 %r5521, 0
  store i64 zeroinitializer, ptr %t5523
  br i1 %r5522, label %L5524, label %L5526
L5524:
  store i64 0, ptr %t5527
  %r5528 = load i64, ptr %t5527
  ret i64 %r5528
L5529:
  store i64 0, ptr %t5523
  br label %L5526
L5526:
  %r5530 = load i64, ptr %t5523
  store i64 %r5530, ptr %t5484
  br label %L5487
L5487:
  store i64 1, ptr %t5531
  %r5532 = load i64, ptr %t5401
  %r5533 = load i64, ptr %t5531
  %r5534 = call i64 @rt_wadd(i64 %r5532, i64 %r5533, i64 7)
  store i64 %r5534, ptr %t5535
  %r5536 = load i64, ptr %t5535
  store i64 %r5536, ptr %t5401
  br label %L5402
L5404:
  store i64 1, ptr %t5537
  %r5538 = load i64, ptr %t5537
  ret i64 %r5538
}
define i64 @rt_vec_pop(i64 %a128) {
entry:
  %t5539 = alloca i64
  %t5541 = alloca i64
  %t5544 = alloca i64
  %t5546 = alloca i64
  %t5548 = alloca i64
  %t5551 = alloca i64
  %t5553 = alloca i64
  %t5555 = alloca i64
  %t5556 = alloca i64
  %t5561 = alloca i64
  %t5569 = alloca i64
  %t5571 = alloca i64
  %t5573 = alloca i64
  %t5564 = alloca i64
  %t5575 = alloca i64
  %t5578 = alloca i64
  %t5579 = alloca i64
  %t5583 = alloca i64
  %t5586 = alloca i64
  %t5588 = alloca i64
  %t5589 = alloca i64
  %t5593 = alloca i64
  %t5596 = alloca i64
  %t5598 = alloca i64
  %t5599 = alloca i64
  %t5603 = alloca i64
  %t5604 = alloca i64
  %t5608 = alloca i64
  %t5612 = alloca i64
  %t5615 = alloca i64
  store i64 %a128, ptr %t5539
  %r5540 = load i64, ptr %t5539
  store i64 %r5540, ptr %t5541
  %r5542 = load i64, ptr %t5541
  %r5543 = call i64 @rt_vec_obj(i64 %r5542)
  store i64 %r5543, ptr %t5544
  %r5545 = load i64, ptr %t5544
  store i64 %r5545, ptr %t5546
  %r5547 = load i64, ptr %t5546
  store i64 %r5547, ptr %t5548
  %r5549 = load i64, ptr %t5548
  %r5550 = call i64 @rt_peek(i64 %r5549)
  store i64 %r5550, ptr %t5551
  %r5552 = load i64, ptr %t5551
  store i64 %r5552, ptr %t5553
  %r5554 = load i64, ptr %t5553
  store i64 %r5554, ptr %t5555
  store i64 0, ptr %t5556
  %r5557 = load i64, ptr %t5555
  %r5558 = load i64, ptr %t5556
  %r5559 = icmp sle i64 %r5557, %r5558
  %r5560 = zext i1 %r5559 to i64
  store i64 %r5560, ptr %t5561
  %r5562 = load i64, ptr %t5561
  %r5563 = icmp ne i64 %r5562, 0
  store i64 zeroinitializer, ptr %t5564
  br i1 %r5563, label %L5565, label %L5567
L5565:
  %r5568 = call i64 @rt_m_prefix()
  store i64 %r5568, ptr %t5569
  %r5570 = call i64 @rt_m_pop()
  store i64 %r5570, ptr %t5571
  %r5572 = call i64 @rt_die()
  store i64 %r5572, ptr %t5573
  store i64 0, ptr %t5564
  br label %L5567
L5567:
  %r5574 = load i64, ptr %t5546
  store i64 %r5574, ptr %t5575
  %r5576 = load i64, ptr %t5575
  %r5577 = load i64, ptr %t5553
  store i64 %r5577, ptr %t5578
  store i64 1, ptr %t5579
  %r5580 = load i64, ptr %t5578
  %r5581 = load i64, ptr %t5579
  %r5582 = call i64 @rt_wsub(i64 %r5580, i64 %r5581, i64 7)
  store i64 %r5582, ptr %t5583
  %r5584 = load i64, ptr %t5583
  %r5585 = call i64 @rt_poke(i64 %r5576,i64 %r5584)
  store i64 %r5585, ptr %t5586
  %r5587 = load i64, ptr %t5546
  store i64 %r5587, ptr %t5588
  store i64 16, ptr %t5589
  %r5590 = load i64, ptr %t5588
  %r5591 = load i64, ptr %t5589
  %r5592 = call i64 @rt_wadd(i64 %r5590, i64 %r5591, i64 7)
  store i64 %r5592, ptr %t5593
  %r5594 = load i64, ptr %t5593
  %r5595 = call i64 @rt_peek(i64 %r5594)
  store i64 %r5595, ptr %t5596
  %r5597 = load i64, ptr %t5553
  store i64 %r5597, ptr %t5598
  store i64 1, ptr %t5599
  %r5600 = load i64, ptr %t5598
  %r5601 = load i64, ptr %t5599
  %r5602 = call i64 @rt_wsub(i64 %r5600, i64 %r5601, i64 7)
  store i64 %r5602, ptr %t5603
  store i64 8, ptr %t5604
  %r5605 = load i64, ptr %t5603
  %r5606 = load i64, ptr %t5604
  %r5607 = call i64 @rt_wmul(i64 %r5605, i64 %r5606, i64 7)
  store i64 %r5607, ptr %t5608
  %r5609 = load i64, ptr %t5596
  %r5610 = load i64, ptr %t5608
  %r5611 = call i64 @rt_wadd(i64 %r5609, i64 %r5610, i64 7)
  store i64 %r5611, ptr %t5612
  %r5613 = load i64, ptr %t5612
  %r5614 = call i64 @rt_peek(i64 %r5613)
  store i64 %r5614, ptr %t5615
  %r5616 = load i64, ptr %t5615
  ret i64 %r5616
}
define i64 @rt_continuation(i64 %a129) {
entry:
  %t5617 = alloca i64
  %t5619 = alloca i64
  %t5620 = alloca i64
  %t5625 = alloca i64
  %t5627 = alloca i64
  %t5633 = alloca i64
  %t5634 = alloca i64
  %t5639 = alloca i64
  store i64 %a129, ptr %t5617
  %r5618 = load i64, ptr %t5617
  store i64 %r5618, ptr %t5619
  store i64 128, ptr %t5620
  %r5621 = load i64, ptr %t5619
  %r5622 = load i64, ptr %t5620
  %r5623 = icmp sge i64 %r5621, %r5622
  %r5624 = zext i1 %r5623 to i64
  store i64 %r5624, ptr %t5625
  %r5626 = load i64, ptr %t5625
  store i64 %r5626, ptr %t5627
  %r5628 = load i64, ptr %t5627
  %r5629 = icmp ne i64 %r5628, 0
  br i1 %r5629, label %L5630, label %L5631
L5630:
  %r5632 = load i64, ptr %t5617
  store i64 %r5632, ptr %t5633
  store i64 192, ptr %t5634
  %r5635 = load i64, ptr %t5633
  %r5636 = load i64, ptr %t5634
  %r5637 = icmp slt i64 %r5635, %r5636
  %r5638 = zext i1 %r5637 to i64
  store i64 %r5638, ptr %t5639
  %r5640 = load i64, ptr %t5639
  store i64 %r5640, ptr %t5627
  br label %L5631
L5631:
  %r5641 = load i64, ptr %t5627
  ret i64 %r5641
}
define i64 @rt_str_slice(i64 %a130,i64 %a131,i64 %a132) {
entry:
  %t5642 = alloca i64
  %t5643 = alloca i64
  %t5644 = alloca i64
  %t5646 = alloca i64
  %t5649 = alloca i64
  %t5652 = alloca i64
  %t5654 = alloca i64
  %t5656 = alloca i64
  %t5657 = alloca i64
  %t5662 = alloca i64
  %t5664 = alloca i64
  %t5670 = alloca i64
  %t5672 = alloca i64
  %t5677 = alloca i64
  %t5680 = alloca i64
  %t5686 = alloca i64
  %t5688 = alloca i64
  %t5693 = alloca i64
  %t5702 = alloca i64
  %t5704 = alloca i64
  %t5706 = alloca i64
  %t5697 = alloca i64
  %t5708 = alloca i64
  %t5711 = alloca i64
  %t5712 = alloca i64
  %t5716 = alloca i64
  %t5719 = alloca i64
  %t5721 = alloca i64
  %t5722 = alloca i64
  %t5724 = alloca i64
  %t5726 = alloca i64
  %t5728 = alloca i64
  %t5733 = alloca i64
  %t5741 = alloca i64
  %t5743 = alloca i64
  %t5747 = alloca i64
  %t5750 = alloca i64
  %t5753 = alloca i64
  %t5760 = alloca i64
  %t5756 = alloca i64
  %t5736 = alloca i64
  %t5764 = alloca i64
  %t5766 = alloca i64
  %t5771 = alloca i64
  %t5779 = alloca i64
  %t5781 = alloca i64
  %t5785 = alloca i64
  %t5788 = alloca i64
  %t5791 = alloca i64
  %t5798 = alloca i64
  %t5794 = alloca i64
  %t5774 = alloca i64
  %t5802 = alloca i64
  %t5810 = alloca i64
  %t5812 = alloca i64
  %t5814 = alloca i64
  %t5805 = alloca i64
  %t5816 = alloca i64
  %t5818 = alloca i64
  %t5820 = alloca i64
  %t5822 = alloca i64
  %t5827 = alloca i64
  %t5835 = alloca i64
  %t5838 = alloca i64
  %t5840 = alloca i64
  %t5842 = alloca i64
  %t5845 = alloca i64
  %t5847 = alloca i64
  %t5851 = alloca i64
  %t5854 = alloca i64
  %t5856 = alloca i64
  %t5857 = alloca i64
  %t5861 = alloca i64
  %t5864 = alloca i64
  %t5867 = alloca i64
  %t5870 = alloca i64
  %t5871 = alloca i64
  %t5875 = alloca i64
  %t5878 = alloca i64
  %t5880 = alloca i64
  %t5884 = alloca i64
  %t5887 = alloca i64
  %t5889 = alloca i64
  %t5893 = alloca i64
  %t5899 = alloca i64
  %t5901 = alloca i64
  %t5904 = alloca i64
  %t5906 = alloca i64
  %t5910 = alloca i64
  %t5913 = alloca i64
  %t5830 = alloca i64
  %t5915 = alloca i64
  store i64 %a130, ptr %t5642
  store i64 %a131, ptr %t5643
  store i64 %a132, ptr %t5644
  %r5645 = load i64, ptr %t5642
  store i64 %r5645, ptr %t5646
  %r5647 = load i64, ptr %t5646
  %r5648 = call i64 @rt_sv_obj(i64 %r5647)
  store i64 %r5648, ptr %t5649
  %r5650 = load i64, ptr %t5649
  %r5651 = call i64 @rt_peek(i64 %r5650)
  store i64 %r5651, ptr %t5652
  %r5653 = load i64, ptr %t5652
  store i64 %r5653, ptr %t5654
  %r5655 = load i64, ptr %t5643
  store i64 %r5655, ptr %t5656
  store i64 0, ptr %t5657
  %r5658 = load i64, ptr %t5656
  %r5659 = load i64, ptr %t5657
  %r5660 = icmp slt i64 %r5658, %r5659
  %r5661 = zext i1 %r5660 to i64
  store i64 %r5661, ptr %t5662
  %r5663 = load i64, ptr %t5662
  store i64 %r5663, ptr %t5664
  %r5665 = load i64, ptr %t5664
  %r5666 = icmp ne i64 %r5665, 0
  br i1 %r5666, label %L5668, label %L5667
L5667:
  %r5669 = load i64, ptr %t5644
  store i64 %r5669, ptr %t5670
  %r5671 = load i64, ptr %t5643
  store i64 %r5671, ptr %t5672
  %r5673 = load i64, ptr %t5670
  %r5674 = load i64, ptr %t5672
  %r5675 = icmp slt i64 %r5673, %r5674
  %r5676 = zext i1 %r5675 to i64
  store i64 %r5676, ptr %t5677
  %r5678 = load i64, ptr %t5677
  store i64 %r5678, ptr %t5664
  br label %L5668
L5668:
  %r5679 = load i64, ptr %t5664
  store i64 %r5679, ptr %t5680
  %r5681 = load i64, ptr %t5680
  %r5682 = icmp ne i64 %r5681, 0
  br i1 %r5682, label %L5684, label %L5683
L5683:
  %r5685 = load i64, ptr %t5644
  store i64 %r5685, ptr %t5686
  %r5687 = load i64, ptr %t5654
  store i64 %r5687, ptr %t5688
  %r5689 = load i64, ptr %t5686
  %r5690 = load i64, ptr %t5688
  %r5691 = icmp sgt i64 %r5689, %r5690
  %r5692 = zext i1 %r5691 to i64
  store i64 %r5692, ptr %t5693
  %r5694 = load i64, ptr %t5693
  store i64 %r5694, ptr %t5680
  br label %L5684
L5684:
  %r5695 = load i64, ptr %t5680
  %r5696 = icmp ne i64 %r5695, 0
  store i64 zeroinitializer, ptr %t5697
  br i1 %r5696, label %L5698, label %L5700
L5698:
  %r5701 = call i64 @rt_m_prefix()
  store i64 %r5701, ptr %t5702
  %r5703 = call i64 @rt_m_slice()
  store i64 %r5703, ptr %t5704
  %r5705 = call i64 @rt_die()
  store i64 %r5705, ptr %t5706
  store i64 0, ptr %t5697
  br label %L5700
L5700:
  %r5707 = load i64, ptr %t5642
  store i64 %r5707, ptr %t5708
  %r5709 = load i64, ptr %t5708
  %r5710 = call i64 @rt_sv_obj(i64 %r5709)
  store i64 %r5710, ptr %t5711
  store i64 16, ptr %t5712
  %r5713 = load i64, ptr %t5711
  %r5714 = load i64, ptr %t5712
  %r5715 = call i64 @rt_wadd(i64 %r5713, i64 %r5714, i64 7)
  store i64 %r5715, ptr %t5716
  %r5717 = load i64, ptr %t5716
  %r5718 = call i64 @rt_peek(i64 %r5717)
  store i64 %r5718, ptr %t5719
  %r5720 = load i64, ptr %t5719
  store i64 %r5720, ptr %t5721
  store i64 0, ptr %t5722
  %r5723 = load i64, ptr %t5722
  store i64 %r5723, ptr %t5724
  %r5725 = load i64, ptr %t5643
  store i64 %r5725, ptr %t5726
  %r5727 = load i64, ptr %t5654
  store i64 %r5727, ptr %t5728
  %r5729 = load i64, ptr %t5726
  %r5730 = load i64, ptr %t5728
  %r5731 = icmp slt i64 %r5729, %r5730
  %r5732 = zext i1 %r5731 to i64
  store i64 %r5732, ptr %t5733
  %r5734 = load i64, ptr %t5733
  %r5735 = icmp ne i64 %r5734, 0
  store i64 zeroinitializer, ptr %t5736
  br i1 %r5735, label %L5737, label %L5739
L5737:
  %r5740 = load i64, ptr %t5721
  store i64 %r5740, ptr %t5741
  %r5742 = load i64, ptr %t5643
  store i64 %r5742, ptr %t5743
  %r5744 = load i64, ptr %t5741
  %r5745 = load i64, ptr %t5743
  %r5746 = call i64 @rt_wadd(i64 %r5744, i64 %r5745, i64 7)
  store i64 %r5746, ptr %t5747
  %r5748 = load i64, ptr %t5747
  %r5749 = call i64 @rt_peek8(i64 %r5748)
  store i64 %r5749, ptr %t5750
  %r5751 = load i64, ptr %t5750
  %r5752 = call i64 @rt_continuation(i64 %r5751)
  store i64 %r5752, ptr %t5753
  %r5754 = load i64, ptr %t5753
  %r5755 = icmp ne i64 %r5754, 0
  store i64 zeroinitializer, ptr %t5756
  br i1 %r5755, label %L5757, label %L5759
L5757:
  store i64 1, ptr %t5760
  %r5761 = load i64, ptr %t5760
  store i64 %r5761, ptr %t5724
  store i64 0, ptr %t5756
  br label %L5759
L5759:
  %r5762 = load i64, ptr %t5756
  store i64 %r5762, ptr %t5736
  br label %L5739
L5739:
  %r5763 = load i64, ptr %t5644
  store i64 %r5763, ptr %t5764
  %r5765 = load i64, ptr %t5654
  store i64 %r5765, ptr %t5766
  %r5767 = load i64, ptr %t5764
  %r5768 = load i64, ptr %t5766
  %r5769 = icmp slt i64 %r5767, %r5768
  %r5770 = zext i1 %r5769 to i64
  store i64 %r5770, ptr %t5771
  %r5772 = load i64, ptr %t5771
  %r5773 = icmp ne i64 %r5772, 0
  store i64 zeroinitializer, ptr %t5774
  br i1 %r5773, label %L5775, label %L5777
L5775:
  %r5778 = load i64, ptr %t5721
  store i64 %r5778, ptr %t5779
  %r5780 = load i64, ptr %t5644
  store i64 %r5780, ptr %t5781
  %r5782 = load i64, ptr %t5779
  %r5783 = load i64, ptr %t5781
  %r5784 = call i64 @rt_wadd(i64 %r5782, i64 %r5783, i64 7)
  store i64 %r5784, ptr %t5785
  %r5786 = load i64, ptr %t5785
  %r5787 = call i64 @rt_peek8(i64 %r5786)
  store i64 %r5787, ptr %t5788
  %r5789 = load i64, ptr %t5788
  %r5790 = call i64 @rt_continuation(i64 %r5789)
  store i64 %r5790, ptr %t5791
  %r5792 = load i64, ptr %t5791
  %r5793 = icmp ne i64 %r5792, 0
  store i64 zeroinitializer, ptr %t5794
  br i1 %r5793, label %L5795, label %L5797
L5795:
  store i64 1, ptr %t5798
  %r5799 = load i64, ptr %t5798
  store i64 %r5799, ptr %t5724
  store i64 0, ptr %t5794
  br label %L5797
L5797:
  %r5800 = load i64, ptr %t5794
  store i64 %r5800, ptr %t5774
  br label %L5777
L5777:
  %r5801 = load i64, ptr %t5724
  store i64 %r5801, ptr %t5802
  %r5803 = load i64, ptr %t5802
  %r5804 = icmp ne i64 %r5803, 0
  store i64 zeroinitializer, ptr %t5805
  br i1 %r5804, label %L5806, label %L5808
L5806:
  %r5809 = call i64 @rt_m_prefix()
  store i64 %r5809, ptr %t5810
  %r5811 = call i64 @rt_m_utf8()
  store i64 %r5811, ptr %t5812
  %r5813 = call i64 @rt_die()
  store i64 %r5813, ptr %t5814
  store i64 0, ptr %t5805
  br label %L5808
L5808:
  %r5815 = call i64 @rt_str_new()
  store i64 %r5815, ptr %t5816
  %r5817 = load i64, ptr %t5816
  store i64 %r5817, ptr %t5818
  %r5819 = load i64, ptr %t5644
  store i64 %r5819, ptr %t5820
  %r5821 = load i64, ptr %t5643
  store i64 %r5821, ptr %t5822
  %r5823 = load i64, ptr %t5820
  %r5824 = load i64, ptr %t5822
  %r5825 = icmp sgt i64 %r5823, %r5824
  %r5826 = zext i1 %r5825 to i64
  store i64 %r5826, ptr %t5827
  %r5828 = load i64, ptr %t5827
  %r5829 = icmp ne i64 %r5828, 0
  store i64 zeroinitializer, ptr %t5830
  br i1 %r5829, label %L5831, label %L5833
L5831:
  %r5834 = load i64, ptr %t5818
  store i64 %r5834, ptr %t5835
  %r5836 = load i64, ptr %t5835
  %r5837 = call i64 @rt_sv_obj(i64 %r5836)
  store i64 %r5837, ptr %t5838
  %r5839 = load i64, ptr %t5838
  store i64 %r5839, ptr %t5840
  %r5841 = load i64, ptr %t5840
  store i64 %r5841, ptr %t5842
  %r5843 = load i64, ptr %t5842
  %r5844 = load i64, ptr %t5644
  store i64 %r5844, ptr %t5845
  %r5846 = load i64, ptr %t5643
  store i64 %r5846, ptr %t5847
  %r5848 = load i64, ptr %t5845
  %r5849 = load i64, ptr %t5847
  %r5850 = call i64 @rt_wsub(i64 %r5848, i64 %r5849, i64 7)
  store i64 %r5850, ptr %t5851
  %r5852 = load i64, ptr %t5851
  %r5853 = call i64 @rt_s_reserve(i64 %r5843,i64 %r5852)
  store i64 %r5853, ptr %t5854
  %r5855 = load i64, ptr %t5840
  store i64 %r5855, ptr %t5856
  store i64 16, ptr %t5857
  %r5858 = load i64, ptr %t5856
  %r5859 = load i64, ptr %t5857
  %r5860 = call i64 @rt_wadd(i64 %r5858, i64 %r5859, i64 7)
  store i64 %r5860, ptr %t5861
  %r5862 = load i64, ptr %t5861
  %r5863 = call i64 @rt_peek(i64 %r5862)
  store i64 %r5863, ptr %t5864
  %r5865 = load i64, ptr %t5864
  %r5866 = load i64, ptr %t5642
  store i64 %r5866, ptr %t5867
  %r5868 = load i64, ptr %t5867
  %r5869 = call i64 @rt_sv_obj(i64 %r5868)
  store i64 %r5869, ptr %t5870
  store i64 16, ptr %t5871
  %r5872 = load i64, ptr %t5870
  %r5873 = load i64, ptr %t5871
  %r5874 = call i64 @rt_wadd(i64 %r5872, i64 %r5873, i64 7)
  store i64 %r5874, ptr %t5875
  %r5876 = load i64, ptr %t5875
  %r5877 = call i64 @rt_peek(i64 %r5876)
  store i64 %r5877, ptr %t5878
  %r5879 = load i64, ptr %t5643
  store i64 %r5879, ptr %t5880
  %r5881 = load i64, ptr %t5878
  %r5882 = load i64, ptr %t5880
  %r5883 = call i64 @rt_wadd(i64 %r5881, i64 %r5882, i64 7)
  store i64 %r5883, ptr %t5884
  %r5885 = load i64, ptr %t5884
  %r5886 = load i64, ptr %t5644
  store i64 %r5886, ptr %t5887
  %r5888 = load i64, ptr %t5643
  store i64 %r5888, ptr %t5889
  %r5890 = load i64, ptr %t5887
  %r5891 = load i64, ptr %t5889
  %r5892 = call i64 @rt_wsub(i64 %r5890, i64 %r5891, i64 7)
  store i64 %r5892, ptr %t5893
  %r5894 = load i64, ptr %t5893
  %r5895 = load i64, ptr %t5864
  %r5896 = load i64, ptr %t5884
  %r5897 = load i64, ptr %t5893
  %r5898 = call i64 @memcpy(i64 %r5895, i64 %r5896, i64 %r5897)
  store i64 %r5898, ptr %t5899
  %r5900 = load i64, ptr %t5840
  store i64 %r5900, ptr %t5901
  %r5902 = load i64, ptr %t5901
  %r5903 = load i64, ptr %t5644
  store i64 %r5903, ptr %t5904
  %r5905 = load i64, ptr %t5643
  store i64 %r5905, ptr %t5906
  %r5907 = load i64, ptr %t5904
  %r5908 = load i64, ptr %t5906
  %r5909 = call i64 @rt_wsub(i64 %r5907, i64 %r5908, i64 7)
  store i64 %r5909, ptr %t5910
  %r5911 = load i64, ptr %t5910
  %r5912 = call i64 @rt_poke(i64 %r5902,i64 %r5911)
  store i64 %r5912, ptr %t5913
  store i64 0, ptr %t5830
  br label %L5833
L5833:
  %r5914 = load i64, ptr %t5818
  store i64 %r5914, ptr %t5915
  %r5916 = load i64, ptr %t5915
  ret i64 %r5916
}
define i64 @rt_vec_slice(i64 %a133,i64 %a134,i64 %a135) {
entry:
  %t5917 = alloca i64
  %t5918 = alloca i64
  %t5919 = alloca i64
  %t5921 = alloca i64
  %t5924 = alloca i64
  %t5927 = alloca i64
  %t5929 = alloca i64
  %t5931 = alloca i64
  %t5932 = alloca i64
  %t5937 = alloca i64
  %t5939 = alloca i64
  %t5945 = alloca i64
  %t5947 = alloca i64
  %t5952 = alloca i64
  %t5955 = alloca i64
  %t5961 = alloca i64
  %t5963 = alloca i64
  %t5968 = alloca i64
  %t5977 = alloca i64
  %t5979 = alloca i64
  %t5981 = alloca i64
  %t5972 = alloca i64
  %t5983 = alloca i64
  %t5986 = alloca i64
  %t5987 = alloca i64
  %t5991 = alloca i64
  %t5994 = alloca i64
  %t5996 = alloca i64
  %t5998 = alloca i64
  %t6000 = alloca i64
  %t6002 = alloca i64
  %t6005 = alloca i64
  %t6006 = alloca i64
  %t6010 = alloca i64
  %t6013 = alloca i64
  %t6016 = alloca i64
  %t6018 = alloca i64
  %t6020 = alloca i64
  %t6025 = alloca i64
  %t6033 = alloca i64
  %t6035 = alloca i64
  %t6039 = alloca i64
  %t6041 = alloca i64
  %t6042 = alloca i64
  %t6046 = alloca i64
  %t6051 = alloca i64
  %t6059 = alloca i64
  %t6054 = alloca i64
  %t6061 = alloca i64
  %t6063 = alloca i64
  %t6067 = alloca i64
  %t6068 = alloca i64
  %t6072 = alloca i64
  %t6076 = alloca i64
  %t6078 = alloca i64
  %t6080 = alloca i64
  %t6081 = alloca i64
  %t6086 = alloca i64
  %t6094 = alloca i64
  %t6089 = alloca i64
  %t6096 = alloca i64
  %t6099 = alloca i64
  %t6100 = alloca i64
  %t6104 = alloca i64
  %t6107 = alloca i64
  %t6110 = alloca i64
  %t6112 = alloca i64
  %t6115 = alloca i64
  %t6116 = alloca i64
  %t6120 = alloca i64
  %t6123 = alloca i64
  %t6125 = alloca i64
  %t6129 = alloca i64
  %t6132 = alloca i64
  %t6134 = alloca i64
  %t6136 = alloca i64
  %t6141 = alloca i64
  %t6143 = alloca i64
  %t6148 = alloca i64
  %t6152 = alloca i64
  %t6155 = alloca i64
  %t6158 = alloca i64
  %t6159 = alloca i64
  %t6163 = alloca i64
  %t6166 = alloca i64
  %t6168 = alloca i64
  %t6169 = alloca i64
  %t6173 = alloca i64
  %t6177 = alloca i64
  %t6180 = alloca i64
  %t6183 = alloca i64
  %t6185 = alloca i64
  %t6187 = alloca i64
  %t6189 = alloca i64
  %t6191 = alloca i64
  %t6195 = alloca i64
  %t6196 = alloca i64
  %t6200 = alloca i64
  %t6204 = alloca i64
  %t6207 = alloca i64
  %t6210 = alloca i64
  %t6212 = alloca i64
  %t6215 = alloca i64
  %t6218 = alloca i64
  %t6220 = alloca i64
  %t6224 = alloca i64
  %t6225 = alloca i64
  %t6229 = alloca i64
  %t6232 = alloca i64
  %t6233 = alloca i64
  %t6237 = alloca i64
  %t6028 = alloca i64
  %t6240 = alloca i64
  store i64 %a133, ptr %t5917
  store i64 %a134, ptr %t5918
  store i64 %a135, ptr %t5919
  %r5920 = load i64, ptr %t5917
  store i64 %r5920, ptr %t5921
  %r5922 = load i64, ptr %t5921
  %r5923 = call i64 @rt_vec_obj(i64 %r5922)
  store i64 %r5923, ptr %t5924
  %r5925 = load i64, ptr %t5924
  %r5926 = call i64 @rt_peek(i64 %r5925)
  store i64 %r5926, ptr %t5927
  %r5928 = load i64, ptr %t5927
  store i64 %r5928, ptr %t5929
  %r5930 = load i64, ptr %t5918
  store i64 %r5930, ptr %t5931
  store i64 0, ptr %t5932
  %r5933 = load i64, ptr %t5931
  %r5934 = load i64, ptr %t5932
  %r5935 = icmp slt i64 %r5933, %r5934
  %r5936 = zext i1 %r5935 to i64
  store i64 %r5936, ptr %t5937
  %r5938 = load i64, ptr %t5937
  store i64 %r5938, ptr %t5939
  %r5940 = load i64, ptr %t5939
  %r5941 = icmp ne i64 %r5940, 0
  br i1 %r5941, label %L5943, label %L5942
L5942:
  %r5944 = load i64, ptr %t5919
  store i64 %r5944, ptr %t5945
  %r5946 = load i64, ptr %t5918
  store i64 %r5946, ptr %t5947
  %r5948 = load i64, ptr %t5945
  %r5949 = load i64, ptr %t5947
  %r5950 = icmp slt i64 %r5948, %r5949
  %r5951 = zext i1 %r5950 to i64
  store i64 %r5951, ptr %t5952
  %r5953 = load i64, ptr %t5952
  store i64 %r5953, ptr %t5939
  br label %L5943
L5943:
  %r5954 = load i64, ptr %t5939
  store i64 %r5954, ptr %t5955
  %r5956 = load i64, ptr %t5955
  %r5957 = icmp ne i64 %r5956, 0
  br i1 %r5957, label %L5959, label %L5958
L5958:
  %r5960 = load i64, ptr %t5919
  store i64 %r5960, ptr %t5961
  %r5962 = load i64, ptr %t5929
  store i64 %r5962, ptr %t5963
  %r5964 = load i64, ptr %t5961
  %r5965 = load i64, ptr %t5963
  %r5966 = icmp sgt i64 %r5964, %r5965
  %r5967 = zext i1 %r5966 to i64
  store i64 %r5967, ptr %t5968
  %r5969 = load i64, ptr %t5968
  store i64 %r5969, ptr %t5955
  br label %L5959
L5959:
  %r5970 = load i64, ptr %t5955
  %r5971 = icmp ne i64 %r5970, 0
  store i64 zeroinitializer, ptr %t5972
  br i1 %r5971, label %L5973, label %L5975
L5973:
  %r5976 = call i64 @rt_m_prefix()
  store i64 %r5976, ptr %t5977
  %r5978 = call i64 @rt_m_slice()
  store i64 %r5978, ptr %t5979
  %r5980 = call i64 @rt_die()
  store i64 %r5980, ptr %t5981
  store i64 0, ptr %t5972
  br label %L5975
L5975:
  %r5982 = load i64, ptr %t5917
  store i64 %r5982, ptr %t5983
  %r5984 = load i64, ptr %t5983
  %r5985 = call i64 @rt_v_slot(i64 %r5984)
  store i64 %r5985, ptr %t5986
  store i64 24, ptr %t5987
  %r5988 = load i64, ptr %t5986
  %r5989 = load i64, ptr %t5987
  %r5990 = call i64 @rt_wadd(i64 %r5988, i64 %r5989, i64 7)
  store i64 %r5990, ptr %t5991
  %r5992 = load i64, ptr %t5991
  %r5993 = call i64 @rt_peek(i64 %r5992)
  store i64 %r5993, ptr %t5994
  %r5995 = load i64, ptr %t5994
  store i64 %r5995, ptr %t5996
  %r5997 = call i64 @rt_vec_new()
  store i64 %r5997, ptr %t5998
  %r5999 = load i64, ptr %t5998
  store i64 %r5999, ptr %t6000
  %r6001 = load i64, ptr %t6000
  store i64 %r6001, ptr %t6002
  %r6003 = load i64, ptr %t6002
  %r6004 = call i64 @rt_v_slot(i64 %r6003)
  store i64 %r6004, ptr %t6005
  store i64 24, ptr %t6006
  %r6007 = load i64, ptr %t6005
  %r6008 = load i64, ptr %t6006
  %r6009 = call i64 @rt_wadd(i64 %r6007, i64 %r6008, i64 7)
  store i64 %r6009, ptr %t6010
  %r6011 = load i64, ptr %t6010
  %r6012 = load i64, ptr %t5996
  store i64 %r6012, ptr %t6013
  %r6014 = load i64, ptr %t6013
  %r6015 = call i64 @rt_poke(i64 %r6011,i64 %r6014)
  store i64 %r6015, ptr %t6016
  %r6017 = load i64, ptr %t5919
  store i64 %r6017, ptr %t6018
  %r6019 = load i64, ptr %t5918
  store i64 %r6019, ptr %t6020
  %r6021 = load i64, ptr %t6018
  %r6022 = load i64, ptr %t6020
  %r6023 = icmp sgt i64 %r6021, %r6022
  %r6024 = zext i1 %r6023 to i64
  store i64 %r6024, ptr %t6025
  %r6026 = load i64, ptr %t6025
  %r6027 = icmp ne i64 %r6026, 0
  store i64 zeroinitializer, ptr %t6028
  br i1 %r6027, label %L6029, label %L6031
L6029:
  %r6032 = load i64, ptr %t5919
  store i64 %r6032, ptr %t6033
  %r6034 = load i64, ptr %t5918
  store i64 %r6034, ptr %t6035
  %r6036 = load i64, ptr %t6033
  %r6037 = load i64, ptr %t6035
  %r6038 = call i64 @rt_wsub(i64 %r6036, i64 %r6037, i64 7)
  store i64 %r6038, ptr %t6039
  %r6040 = call i64 @rt_max_word()
  store i64 %r6040, ptr %t6041
  store i64 8, ptr %t6042
  %r6043 = load i64, ptr %t6041
  %r6044 = load i64, ptr %t6042
  %r6045 = call i64 @rt_wquotient(i64 %r6043, i64 %r6044, i64 7)
  store i64 %r6045, ptr %t6046
  %r6047 = load i64, ptr %t6039
  %r6048 = load i64, ptr %t6046
  %r6049 = icmp sgt i64 %r6047, %r6048
  %r6050 = zext i1 %r6049 to i64
  store i64 %r6050, ptr %t6051
  %r6052 = load i64, ptr %t6051
  %r6053 = icmp ne i64 %r6052, 0
  store i64 zeroinitializer, ptr %t6054
  br i1 %r6053, label %L6055, label %L6057
L6055:
  %r6058 = call i64 @rt_sv_fail()
  store i64 %r6058, ptr %t6059
  store i64 0, ptr %t6054
  br label %L6057
L6057:
  %r6060 = load i64, ptr %t5919
  store i64 %r6060, ptr %t6061
  %r6062 = load i64, ptr %t5918
  store i64 %r6062, ptr %t6063
  %r6064 = load i64, ptr %t6061
  %r6065 = load i64, ptr %t6063
  %r6066 = call i64 @rt_wsub(i64 %r6064, i64 %r6065, i64 7)
  store i64 %r6066, ptr %t6067
  store i64 8, ptr %t6068
  %r6069 = load i64, ptr %t6067
  %r6070 = load i64, ptr %t6068
  %r6071 = call i64 @rt_wmul(i64 %r6069, i64 %r6070, i64 7)
  store i64 %r6071, ptr %t6072
  %r6073 = load i64, ptr %t6072
  %r6074 = load i64, ptr %t6072
  %r6075 = call i64 @malloc(i64 %r6074)
  store i64 %r6075, ptr %t6076
  %r6077 = load i64, ptr %t6076
  store i64 %r6077, ptr %t6078
  %r6079 = load i64, ptr %t6078
  store i64 %r6079, ptr %t6080
  store i64 0, ptr %t6081
  %r6082 = load i64, ptr %t6080
  %r6083 = load i64, ptr %t6081
  %r6084 = icmp eq i64 %r6082, %r6083
  %r6085 = zext i1 %r6084 to i64
  store i64 %r6085, ptr %t6086
  %r6087 = load i64, ptr %t6086
  %r6088 = icmp ne i64 %r6087, 0
  store i64 zeroinitializer, ptr %t6089
  br i1 %r6088, label %L6090, label %L6092
L6090:
  %r6093 = call i64 @rt_sv_fail()
  store i64 %r6093, ptr %t6094
  store i64 0, ptr %t6089
  br label %L6092
L6092:
  %r6095 = load i64, ptr %t6000
  store i64 %r6095, ptr %t6096
  %r6097 = load i64, ptr %t6096
  %r6098 = call i64 @rt_v_slot(i64 %r6097)
  store i64 %r6098, ptr %t6099
  store i64 16, ptr %t6100
  %r6101 = load i64, ptr %t6099
  %r6102 = load i64, ptr %t6100
  %r6103 = call i64 @rt_wadd(i64 %r6101, i64 %r6102, i64 7)
  store i64 %r6103, ptr %t6104
  %r6105 = load i64, ptr %t6104
  %r6106 = load i64, ptr %t6078
  store i64 %r6106, ptr %t6107
  %r6108 = load i64, ptr %t6107
  %r6109 = call i64 @rt_poke(i64 %r6105,i64 %r6108)
  store i64 %r6109, ptr %t6110
  %r6111 = load i64, ptr %t6000
  store i64 %r6111, ptr %t6112
  %r6113 = load i64, ptr %t6112
  %r6114 = call i64 @rt_v_slot(i64 %r6113)
  store i64 %r6114, ptr %t6115
  store i64 8, ptr %t6116
  %r6117 = load i64, ptr %t6115
  %r6118 = load i64, ptr %t6116
  %r6119 = call i64 @rt_wadd(i64 %r6117, i64 %r6118, i64 7)
  store i64 %r6119, ptr %t6120
  %r6121 = load i64, ptr %t6120
  %r6122 = load i64, ptr %t5919
  store i64 %r6122, ptr %t6123
  %r6124 = load i64, ptr %t5918
  store i64 %r6124, ptr %t6125
  %r6126 = load i64, ptr %t6123
  %r6127 = load i64, ptr %t6125
  %r6128 = call i64 @rt_wsub(i64 %r6126, i64 %r6127, i64 7)
  store i64 %r6128, ptr %t6129
  %r6130 = load i64, ptr %t6129
  %r6131 = call i64 @rt_poke(i64 %r6121,i64 %r6130)
  store i64 %r6131, ptr %t6132
  %r6133 = load i64, ptr %t5918
  store i64 %r6133, ptr %t6134
  %r6135 = load i64, ptr %t6134
  store i64 %r6135, ptr %t6136
  br label %L6137
L6137:
  %r6140 = load i64, ptr %t6136
  store i64 %r6140, ptr %t6141
  %r6142 = load i64, ptr %t5919
  store i64 %r6142, ptr %t6143
  %r6144 = load i64, ptr %t6141
  %r6145 = load i64, ptr %t6143
  %r6146 = icmp slt i64 %r6144, %r6145
  %r6147 = zext i1 %r6146 to i64
  store i64 %r6147, ptr %t6148
  %r6149 = load i64, ptr %t6148
  %r6150 = icmp ne i64 %r6149, 0
  br i1 %r6150, label %L6138, label %L6139
L6138:
  %r6151 = load i64, ptr %t5996
  store i64 %r6151, ptr %t6152
  %r6153 = load i64, ptr %t6152
  %r6154 = load i64, ptr %t5917
  store i64 %r6154, ptr %t6155
  %r6156 = load i64, ptr %t6155
  %r6157 = call i64 @rt_v_slot(i64 %r6156)
  store i64 %r6157, ptr %t6158
  store i64 16, ptr %t6159
  %r6160 = load i64, ptr %t6158
  %r6161 = load i64, ptr %t6159
  %r6162 = call i64 @rt_wadd(i64 %r6160, i64 %r6161, i64 7)
  store i64 %r6162, ptr %t6163
  %r6164 = load i64, ptr %t6163
  %r6165 = call i64 @rt_peek(i64 %r6164)
  store i64 %r6165, ptr %t6166
  %r6167 = load i64, ptr %t6136
  store i64 %r6167, ptr %t6168
  store i64 8, ptr %t6169
  %r6170 = load i64, ptr %t6168
  %r6171 = load i64, ptr %t6169
  %r6172 = call i64 @rt_wmul(i64 %r6170, i64 %r6171, i64 7)
  store i64 %r6172, ptr %t6173
  %r6174 = load i64, ptr %t6166
  %r6175 = load i64, ptr %t6173
  %r6176 = call i64 @rt_wadd(i64 %r6174, i64 %r6175, i64 7)
  store i64 %r6176, ptr %t6177
  %r6178 = load i64, ptr %t6177
  %r6179 = call i64 @rt_peek(i64 %r6178)
  store i64 %r6179, ptr %t6180
  %r6181 = load i64, ptr %t6180
  %r6182 = call i64 @rt_vec_copy_elem(i64 %r6153,i64 %r6181)
  store i64 %r6182, ptr %t6183
  %r6184 = load i64, ptr %t6183
  store i64 %r6184, ptr %t6185
  %r6186 = load i64, ptr %t6078
  store i64 %r6186, ptr %t6187
  %r6188 = load i64, ptr %t6136
  store i64 %r6188, ptr %t6189
  %r6190 = load i64, ptr %t5918
  store i64 %r6190, ptr %t6191
  %r6192 = load i64, ptr %t6189
  %r6193 = load i64, ptr %t6191
  %r6194 = call i64 @rt_wsub(i64 %r6192, i64 %r6193, i64 7)
  store i64 %r6194, ptr %t6195
  store i64 8, ptr %t6196
  %r6197 = load i64, ptr %t6195
  %r6198 = load i64, ptr %t6196
  %r6199 = call i64 @rt_wmul(i64 %r6197, i64 %r6198, i64 7)
  store i64 %r6199, ptr %t6200
  %r6201 = load i64, ptr %t6187
  %r6202 = load i64, ptr %t6200
  %r6203 = call i64 @rt_wadd(i64 %r6201, i64 %r6202, i64 7)
  store i64 %r6203, ptr %t6204
  %r6205 = load i64, ptr %t6204
  %r6206 = load i64, ptr %t6185
  store i64 %r6206, ptr %t6207
  %r6208 = load i64, ptr %t6207
  %r6209 = call i64 @rt_poke(i64 %r6205,i64 %r6208)
  store i64 %r6209, ptr %t6210
  %r6211 = load i64, ptr %t6000
  store i64 %r6211, ptr %t6212
  %r6213 = load i64, ptr %t6212
  %r6214 = call i64 @rt_v_slot(i64 %r6213)
  store i64 %r6214, ptr %t6215
  %r6216 = load i64, ptr %t6215
  %r6217 = load i64, ptr %t6136
  store i64 %r6217, ptr %t6218
  %r6219 = load i64, ptr %t5918
  store i64 %r6219, ptr %t6220
  %r6221 = load i64, ptr %t6218
  %r6222 = load i64, ptr %t6220
  %r6223 = call i64 @rt_wsub(i64 %r6221, i64 %r6222, i64 7)
  store i64 %r6223, ptr %t6224
  store i64 1, ptr %t6225
  %r6226 = load i64, ptr %t6224
  %r6227 = load i64, ptr %t6225
  %r6228 = call i64 @rt_wadd(i64 %r6226, i64 %r6227, i64 7)
  store i64 %r6228, ptr %t6229
  %r6230 = load i64, ptr %t6229
  %r6231 = call i64 @rt_poke(i64 %r6216,i64 %r6230)
  store i64 %r6231, ptr %t6232
  store i64 1, ptr %t6233
  %r6234 = load i64, ptr %t6136
  %r6235 = load i64, ptr %t6233
  %r6236 = call i64 @rt_wadd(i64 %r6234, i64 %r6235, i64 7)
  store i64 %r6236, ptr %t6237
  %r6238 = load i64, ptr %t6237
  store i64 %r6238, ptr %t6136
  br label %L6137
L6139:
  store i64 0, ptr %t6028
  br label %L6031
L6031:
  %r6239 = load i64, ptr %t6000
  store i64 %r6239, ptr %t6240
  %r6241 = load i64, ptr %t6240
  ret i64 %r6241
}
define i64 @rt_vec_copy(i64 %a136) {
entry:
  %t6242 = alloca i64
  %t6244 = alloca i64
  %t6246 = alloca i64
  %t6249 = alloca i64
  %t6252 = alloca i64
  %t6255 = alloca i64
  %t6258 = alloca i64
  store i64 %a136, ptr %t6242
  %r6243 = load i64, ptr %t6242
  store i64 %r6243, ptr %t6244
  %r6245 = load i64, ptr %t6244
  store i64 0, ptr %t6246
  %r6247 = load i64, ptr %t6246
  %r6248 = load i64, ptr %t6242
  store i64 %r6248, ptr %t6249
  %r6250 = load i64, ptr %t6249
  %r6251 = call i64 @rt_vec_obj(i64 %r6250)
  store i64 %r6251, ptr %t6252
  %r6253 = load i64, ptr %t6252
  %r6254 = call i64 @rt_peek(i64 %r6253)
  store i64 %r6254, ptr %t6255
  %r6256 = load i64, ptr %t6255
  %r6257 = call i64 @rt_vec_slice(i64 %r6245,i64 %r6247,i64 %r6256)
  store i64 %r6257, ptr %t6258
  %r6259 = load i64, ptr %t6258
  ret i64 %r6259
}
define i64 @rt_box_mem(i64 %a137,i64 %a138) {
entry:
  %t6260 = alloca i64
  %t6261 = alloca i64
  %t6263 = alloca i64
  %t6267 = alloca i64
  %t6269 = alloca i64
  %t6271 = alloca i64
  %t6272 = alloca i64
  %t6277 = alloca i64
  %t6285 = alloca i64
  %t6280 = alloca i64
  %t6286 = alloca i64
  %t6288 = alloca i64
  %t6291 = alloca i64
  %t6292 = alloca i64
  %t6296 = alloca i64
  %t6299 = alloca i64
  %t6301 = alloca i64
  %t6304 = alloca i64
  %t6307 = alloca i64
  %t6313 = alloca i64
  %t6315 = alloca i64
  store i64 %a137, ptr %t6260
  store i64 %a138, ptr %t6261
  %r6262 = load i64, ptr %t6261
  store i64 %r6262, ptr %t6263
  %r6264 = load i64, ptr %t6263
  %r6265 = load i64, ptr %t6263
  %r6266 = call i64 @malloc(i64 %r6265)
  store i64 %r6266, ptr %t6267
  %r6268 = load i64, ptr %t6267
  store i64 %r6268, ptr %t6269
  %r6270 = load i64, ptr %t6269
  store i64 %r6270, ptr %t6271
  store i64 0, ptr %t6272
  %r6273 = load i64, ptr %t6271
  %r6274 = load i64, ptr %t6272
  %r6275 = icmp eq i64 %r6273, %r6274
  %r6276 = zext i1 %r6275 to i64
  store i64 %r6276, ptr %t6277
  %r6278 = load i64, ptr %t6277
  %r6279 = icmp ne i64 %r6278, 0
  store i64 zeroinitializer, ptr %t6280
  br i1 %r6279, label %L6281, label %L6283
L6281:
  %r6284 = call i64 @rt_sv_fail()
  store i64 %r6284, ptr %t6285
  store i64 0, ptr %t6280
  br label %L6283
L6283:
  store i64 10, ptr %t6286
  %r6287 = load i64, ptr %t6286
  store i64 10, ptr %t6288
  %r6289 = load i64, ptr %t6288
  %r6290 = call i64 @rt_st(i64 %r6289)
  store i64 %r6290, ptr %t6291
  store i64 1, ptr %t6292
  %r6293 = load i64, ptr %t6291
  %r6294 = load i64, ptr %t6292
  %r6295 = call i64 @rt_wadd(i64 %r6293, i64 %r6294, i64 7)
  store i64 %r6295, ptr %t6296
  %r6297 = load i64, ptr %t6296
  %r6298 = call i64 @rt_set_st(i64 %r6287,i64 %r6297)
  store i64 %r6298, ptr %t6299
  %r6300 = load i64, ptr %t6269
  store i64 %r6300, ptr %t6301
  %r6302 = load i64, ptr %t6301
  %r6303 = load i64, ptr %t6260
  store i64 %r6303, ptr %t6304
  %r6305 = load i64, ptr %t6304
  %r6306 = load i64, ptr %t6261
  store i64 %r6306, ptr %t6307
  %r6308 = load i64, ptr %t6307
  %r6309 = load i64, ptr %t6301
  %r6310 = load i64, ptr %t6304
  %r6311 = load i64, ptr %t6307
  %r6312 = call i64 @memcpy(i64 %r6309, i64 %r6310, i64 %r6311)
  store i64 %r6312, ptr %t6313
  %r6314 = load i64, ptr %t6269
  store i64 %r6314, ptr %t6315
  %r6316 = load i64, ptr %t6315
  ret i64 %r6316
}
define i64 @rt_box_free(i64 %a139) {
entry:
  %t6317 = alloca i64
  %t6319 = alloca i64
  %t6322 = alloca i64
  %t6324 = alloca i64
  %t6327 = alloca i64
  %t6328 = alloca i64
  %t6332 = alloca i64
  %t6335 = alloca i64
  %t6336 = alloca i64
  store i64 %a139, ptr %t6317
  %r6318 = load i64, ptr %t6317
  store i64 %r6318, ptr %t6319
  %r6320 = load i64, ptr %t6319
  %r6321 = load i64, ptr %t6319
  call void @free(i64 %r6321)
  store i64 10, ptr %t6322
  %r6323 = load i64, ptr %t6322
  store i64 10, ptr %t6324
  %r6325 = load i64, ptr %t6324
  %r6326 = call i64 @rt_st(i64 %r6325)
  store i64 %r6326, ptr %t6327
  store i64 1, ptr %t6328
  %r6329 = load i64, ptr %t6327
  %r6330 = load i64, ptr %t6328
  %r6331 = call i64 @rt_wsub(i64 %r6329, i64 %r6330, i64 7)
  store i64 %r6331, ptr %t6332
  %r6333 = load i64, ptr %t6332
  %r6334 = call i64 @rt_set_st(i64 %r6323,i64 %r6333)
  store i64 %r6334, ptr %t6335
  store i64 0, ptr %t6336
  %r6337 = load i64, ptr %t6336
  ret i64 %r6337
}
define i64 @rt_set_hooks(i64 %a140,i64 %a141) {
entry:
  %t6338 = alloca i64
  %t6339 = alloca i64
  %t6340 = alloca i64
  %t6343 = alloca i64
  %t6346 = alloca i64
  %t6347 = alloca i64
  %t6350 = alloca i64
  %t6353 = alloca i64
  store i64 %a140, ptr %t6338
  store i64 %a141, ptr %t6339
  store i64 11, ptr %t6340
  %r6341 = load i64, ptr %t6340
  %r6342 = load i64, ptr %t6338
  store i64 %r6342, ptr %t6343
  %r6344 = load i64, ptr %t6343
  %r6345 = call i64 @rt_set_st(i64 %r6341,i64 %r6344)
  store i64 %r6345, ptr %t6346
  store i64 12, ptr %t6347
  %r6348 = load i64, ptr %t6347
  %r6349 = load i64, ptr %t6339
  store i64 %r6349, ptr %t6350
  %r6351 = load i64, ptr %t6350
  %r6352 = call i64 @rt_set_st(i64 %r6348,i64 %r6351)
  store i64 %r6352, ptr %t6353
  ret i64 0
}
define i64 @rt_runtime_init() {
entry:
  %t6355 = alloca i64
  %t6357 = alloca i64
  %t6359 = alloca i64
  %t6360 = alloca i64
  %t6365 = alloca i64
  %t6372 = alloca i64
  %t6374 = alloca i64
  %t6377 = alloca i64
  %t6378 = alloca i64
  %t6380 = alloca i64
  %t6383 = alloca i64
  %t6368 = alloca i64
  %r6354 = call i64 @tr_stats_wanted()
  store i64 %r6354, ptr %t6355
  %r6356 = load i64, ptr %t6355
  store i64 %r6356, ptr %t6357
  %r6358 = load i64, ptr %t6357
  store i64 %r6358, ptr %t6359
  store i64 0, ptr %t6360
  %r6361 = load i64, ptr %t6359
  %r6362 = load i64, ptr %t6360
  %r6363 = icmp ne i64 %r6361, %r6362
  %r6364 = zext i1 %r6363 to i64
  store i64 %r6364, ptr %t6365
  %r6366 = load i64, ptr %t6365
  %r6367 = icmp ne i64 %r6366, 0
  store i64 zeroinitializer, ptr %t6368
  br i1 %r6367, label %L6369, label %L6371
L6369:
  store i64 13, ptr %t6372
  %r6373 = load i64, ptr %t6372
  store i64 1, ptr %t6374
  %r6375 = load i64, ptr %t6374
  %r6376 = call i64 @rt_set_st(i64 %r6373,i64 %r6375)
  store i64 %r6376, ptr %t6377
  store i64 3, ptr %t6378
  %r6379 = load i64, ptr %t6378
  store i64 1, ptr %t6380
  %r6381 = load i64, ptr %t6380
  %r6382 = call i64 @rt_set_shared(i64 %r6379,i64 %r6381)
  store i64 %r6382, ptr %t6383
  call void @tr_at_exit()
  store i64 0, ptr %t6368
  br label %L6371
L6371:
  %r6384 = load i64, ptr %t6368
  ret i64 %r6384
}
define i64 @rt_set_stats(i64 %a142) {
entry:
  %t6385 = alloca i64
  %t6386 = alloca i64
  %t6389 = alloca i64
  %t6392 = alloca i64
  store i64 %a142, ptr %t6385
  store i64 13, ptr %t6386
  %r6387 = load i64, ptr %t6386
  %r6388 = load i64, ptr %t6385
  store i64 %r6388, ptr %t6389
  %r6390 = load i64, ptr %t6389
  %r6391 = call i64 @rt_set_st(i64 %r6387,i64 %r6390)
  store i64 %r6391, ptr %t6392
  ret i64 0
}
define i64 @rt_runtime_finish() {
entry:
  %t6393 = alloca i64
  %t6396 = alloca i64
  %t6397 = alloca i64
  %t6402 = alloca i64
  %t6405 = alloca i64
  %t6411 = alloca i64
  %t6412 = alloca i64
  %t6415 = alloca i64
  %t6418 = alloca i64
  %t6420 = alloca i64
  %t6421 = alloca i64
  %t6424 = alloca i64
  %t6427 = alloca i64
  %t6429 = alloca i64
  %t6430 = alloca i64
  %t6433 = alloca i64
  %t6436 = alloca i64
  %t6438 = alloca i64
  %t6439 = alloca i64
  %t6442 = alloca i64
  %t6445 = alloca i64
  %t6447 = alloca i64
  %t6448 = alloca i64
  %t6451 = alloca i64
  %t6454 = alloca i64
  %t6455 = alloca i64
  %t6458 = alloca i64
  store i64 13, ptr %t6393
  %r6394 = load i64, ptr %t6393
  %r6395 = call i64 @rt_st(i64 %r6394)
  store i64 %r6395, ptr %t6396
  store i64 0, ptr %t6397
  %r6398 = load i64, ptr %t6396
  %r6399 = load i64, ptr %t6397
  %r6400 = icmp eq i64 %r6398, %r6399
  %r6401 = zext i1 %r6400 to i64
  store i64 %r6401, ptr %t6402
  %r6403 = load i64, ptr %t6402
  %r6404 = icmp ne i64 %r6403, 0
  store i64 zeroinitializer, ptr %t6405
  br i1 %r6404, label %L6406, label %L6408
L6406:
  ret i64 0
L6409:
  store i64 0, ptr %t6405
  br label %L6408
L6408:
  %r6410 = call i64 @rt_m_stats_a()
  store i64 %r6410, ptr %t6411
  store i64 4, ptr %t6412
  %r6413 = load i64, ptr %t6412
  %r6414 = call i64 @rt_st(i64 %r6413)
  store i64 %r6414, ptr %t6415
  %r6416 = load i64, ptr %t6415
  %r6417 = call i64 @rt_err_int(i64 %r6416)
  store i64 %r6417, ptr %t6418
  %r6419 = call i64 @rt_m_stats_b()
  store i64 %r6419, ptr %t6420
  store i64 9, ptr %t6421
  %r6422 = load i64, ptr %t6421
  %r6423 = call i64 @rt_st(i64 %r6422)
  store i64 %r6423, ptr %t6424
  %r6425 = load i64, ptr %t6424
  %r6426 = call i64 @rt_err_int(i64 %r6425)
  store i64 %r6426, ptr %t6427
  %r6428 = call i64 @rt_m_stats_c()
  store i64 %r6428, ptr %t6429
  store i64 10, ptr %t6430
  %r6431 = load i64, ptr %t6430
  %r6432 = call i64 @rt_st(i64 %r6431)
  store i64 %r6432, ptr %t6433
  %r6434 = load i64, ptr %t6433
  %r6435 = call i64 @rt_err_int(i64 %r6434)
  store i64 %r6435, ptr %t6436
  %r6437 = call i64 @rt_m_stats_d()
  store i64 %r6437, ptr %t6438
  store i64 1, ptr %t6439
  %r6440 = load i64, ptr %t6439
  %r6441 = call i64 @rt_st(i64 %r6440)
  store i64 %r6441, ptr %t6442
  %r6443 = load i64, ptr %t6442
  %r6444 = call i64 @rt_err_int(i64 %r6443)
  store i64 %r6444, ptr %t6445
  %r6446 = call i64 @rt_m_stats_b()
  store i64 %r6446, ptr %t6447
  store i64 6, ptr %t6448
  %r6449 = load i64, ptr %t6448
  %r6450 = call i64 @rt_st(i64 %r6449)
  store i64 %r6450, ptr %t6451
  %r6452 = load i64, ptr %t6451
  %r6453 = call i64 @rt_err_int(i64 %r6452)
  store i64 %r6453, ptr %t6454
  store i64 10, ptr %t6455
  %r6456 = load i64, ptr %t6455
  %r6457 = call i64 @rt_err(i64 %r6456)
  store i64 %r6457, ptr %t6458
  ret i64 0
}
define i64 @rt_m_task_args() {
entry:
  %t6459 = alloca i64
  %t6462 = alloca i64
  %t6463 = alloca i64
  %t6466 = alloca i64
  %t6467 = alloca i64
  %t6470 = alloca i64
  %t6471 = alloca i64
  %t6474 = alloca i64
  %t6475 = alloca i64
  %t6478 = alloca i64
  %t6479 = alloca i64
  %t6482 = alloca i64
  %t6483 = alloca i64
  %t6486 = alloca i64
  %t6487 = alloca i64
  %t6490 = alloca i64
  %t6491 = alloca i64
  %t6494 = alloca i64
  %t6495 = alloca i64
  %t6498 = alloca i64
  %t6499 = alloca i64
  %t6502 = alloca i64
  %t6503 = alloca i64
  %t6506 = alloca i64
  %t6507 = alloca i64
  %t6510 = alloca i64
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
  store i64 105, ptr %t6459
  %r6460 = load i64, ptr %t6459
  %r6461 = call i64 @rt_err(i64 %r6460)
  store i64 %r6461, ptr %t6462
  store i64 110, ptr %t6463
  %r6464 = load i64, ptr %t6463
  %r6465 = call i64 @rt_err(i64 %r6464)
  store i64 %r6465, ptr %t6466
  store i64 118, ptr %t6467
  %r6468 = load i64, ptr %t6467
  %r6469 = call i64 @rt_err(i64 %r6468)
  store i64 %r6469, ptr %t6470
  store i64 97, ptr %t6471
  %r6472 = load i64, ptr %t6471
  %r6473 = call i64 @rt_err(i64 %r6472)
  store i64 %r6473, ptr %t6474
  store i64 108, ptr %t6475
  %r6476 = load i64, ptr %t6475
  %r6477 = call i64 @rt_err(i64 %r6476)
  store i64 %r6477, ptr %t6478
  store i64 105, ptr %t6479
  %r6480 = load i64, ptr %t6479
  %r6481 = call i64 @rt_err(i64 %r6480)
  store i64 %r6481, ptr %t6482
  store i64 100, ptr %t6483
  %r6484 = load i64, ptr %t6483
  %r6485 = call i64 @rt_err(i64 %r6484)
  store i64 %r6485, ptr %t6486
  store i64 32, ptr %t6487
  %r6488 = load i64, ptr %t6487
  %r6489 = call i64 @rt_err(i64 %r6488)
  store i64 %r6489, ptr %t6490
  store i64 116, ptr %t6491
  %r6492 = load i64, ptr %t6491
  %r6493 = call i64 @rt_err(i64 %r6492)
  store i64 %r6493, ptr %t6494
  store i64 97, ptr %t6495
  %r6496 = load i64, ptr %t6495
  %r6497 = call i64 @rt_err(i64 %r6496)
  store i64 %r6497, ptr %t6498
  store i64 115, ptr %t6499
  %r6500 = load i64, ptr %t6499
  %r6501 = call i64 @rt_err(i64 %r6500)
  store i64 %r6501, ptr %t6502
  store i64 107, ptr %t6503
  %r6504 = load i64, ptr %t6503
  %r6505 = call i64 @rt_err(i64 %r6504)
  store i64 %r6505, ptr %t6506
  store i64 32, ptr %t6507
  %r6508 = load i64, ptr %t6507
  %r6509 = call i64 @rt_err(i64 %r6508)
  store i64 %r6509, ptr %t6510
  store i64 97, ptr %t6511
  %r6512 = load i64, ptr %t6511
  %r6513 = call i64 @rt_err(i64 %r6512)
  store i64 %r6513, ptr %t6514
  store i64 114, ptr %t6515
  %r6516 = load i64, ptr %t6515
  %r6517 = call i64 @rt_err(i64 %r6516)
  store i64 %r6517, ptr %t6518
  store i64 103, ptr %t6519
  %r6520 = load i64, ptr %t6519
  %r6521 = call i64 @rt_err(i64 %r6520)
  store i64 %r6521, ptr %t6522
  store i64 117, ptr %t6523
  %r6524 = load i64, ptr %t6523
  %r6525 = call i64 @rt_err(i64 %r6524)
  store i64 %r6525, ptr %t6526
  store i64 109, ptr %t6527
  %r6528 = load i64, ptr %t6527
  %r6529 = call i64 @rt_err(i64 %r6528)
  store i64 %r6529, ptr %t6530
  store i64 101, ptr %t6531
  %r6532 = load i64, ptr %t6531
  %r6533 = call i64 @rt_err(i64 %r6532)
  store i64 %r6533, ptr %t6534
  store i64 110, ptr %t6535
  %r6536 = load i64, ptr %t6535
  %r6537 = call i64 @rt_err(i64 %r6536)
  store i64 %r6537, ptr %t6538
  store i64 116, ptr %t6539
  %r6540 = load i64, ptr %t6539
  %r6541 = call i64 @rt_err(i64 %r6540)
  store i64 %r6541, ptr %t6542
  store i64 32, ptr %t6543
  %r6544 = load i64, ptr %t6543
  %r6545 = call i64 @rt_err(i64 %r6544)
  store i64 %r6545, ptr %t6546
  store i64 97, ptr %t6547
  %r6548 = load i64, ptr %t6547
  %r6549 = call i64 @rt_err(i64 %r6548)
  store i64 %r6549, ptr %t6550
  store i64 114, ptr %t6551
  %r6552 = load i64, ptr %t6551
  %r6553 = call i64 @rt_err(i64 %r6552)
  store i64 %r6553, ptr %t6554
  store i64 114, ptr %t6555
  %r6556 = load i64, ptr %t6555
  %r6557 = call i64 @rt_err(i64 %r6556)
  store i64 %r6557, ptr %t6558
  store i64 97, ptr %t6559
  %r6560 = load i64, ptr %t6559
  %r6561 = call i64 @rt_err(i64 %r6560)
  store i64 %r6561, ptr %t6562
  store i64 121, ptr %t6563
  %r6564 = load i64, ptr %t6563
  %r6565 = call i64 @rt_err(i64 %r6564)
  store i64 %r6565, ptr %t6566
  ret i64 0
}
define i64 @rt_m_task_alloc() {
entry:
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
  store i64 116, ptr %t6567
  %r6568 = load i64, ptr %t6567
  %r6569 = call i64 @rt_err(i64 %r6568)
  store i64 %r6569, ptr %t6570
  store i64 97, ptr %t6571
  %r6572 = load i64, ptr %t6571
  %r6573 = call i64 @rt_err(i64 %r6572)
  store i64 %r6573, ptr %t6574
  store i64 115, ptr %t6575
  %r6576 = load i64, ptr %t6575
  %r6577 = call i64 @rt_err(i64 %r6576)
  store i64 %r6577, ptr %t6578
  store i64 107, ptr %t6579
  %r6580 = load i64, ptr %t6579
  %r6581 = call i64 @rt_err(i64 %r6580)
  store i64 %r6581, ptr %t6582
  store i64 32, ptr %t6583
  %r6584 = load i64, ptr %t6583
  %r6585 = call i64 @rt_err(i64 %r6584)
  store i64 %r6585, ptr %t6586
  store i64 97, ptr %t6587
  %r6588 = load i64, ptr %t6587
  %r6589 = call i64 @rt_err(i64 %r6588)
  store i64 %r6589, ptr %t6590
  store i64 108, ptr %t6591
  %r6592 = load i64, ptr %t6591
  %r6593 = call i64 @rt_err(i64 %r6592)
  store i64 %r6593, ptr %t6594
  store i64 108, ptr %t6595
  %r6596 = load i64, ptr %t6595
  %r6597 = call i64 @rt_err(i64 %r6596)
  store i64 %r6597, ptr %t6598
  store i64 111, ptr %t6599
  %r6600 = load i64, ptr %t6599
  %r6601 = call i64 @rt_err(i64 %r6600)
  store i64 %r6601, ptr %t6602
  store i64 99, ptr %t6603
  %r6604 = load i64, ptr %t6603
  %r6605 = call i64 @rt_err(i64 %r6604)
  store i64 %r6605, ptr %t6606
  store i64 97, ptr %t6607
  %r6608 = load i64, ptr %t6607
  %r6609 = call i64 @rt_err(i64 %r6608)
  store i64 %r6609, ptr %t6610
  store i64 116, ptr %t6611
  %r6612 = load i64, ptr %t6611
  %r6613 = call i64 @rt_err(i64 %r6612)
  store i64 %r6613, ptr %t6614
  store i64 105, ptr %t6615
  %r6616 = load i64, ptr %t6615
  %r6617 = call i64 @rt_err(i64 %r6616)
  store i64 %r6617, ptr %t6618
  store i64 111, ptr %t6619
  %r6620 = load i64, ptr %t6619
  %r6621 = call i64 @rt_err(i64 %r6620)
  store i64 %r6621, ptr %t6622
  store i64 110, ptr %t6623
  %r6624 = load i64, ptr %t6623
  %r6625 = call i64 @rt_err(i64 %r6624)
  store i64 %r6625, ptr %t6626
  store i64 32, ptr %t6627
  %r6628 = load i64, ptr %t6627
  %r6629 = call i64 @rt_err(i64 %r6628)
  store i64 %r6629, ptr %t6630
  store i64 102, ptr %t6631
  %r6632 = load i64, ptr %t6631
  %r6633 = call i64 @rt_err(i64 %r6632)
  store i64 %r6633, ptr %t6634
  store i64 97, ptr %t6635
  %r6636 = load i64, ptr %t6635
  %r6637 = call i64 @rt_err(i64 %r6636)
  store i64 %r6637, ptr %t6638
  store i64 105, ptr %t6639
  %r6640 = load i64, ptr %t6639
  %r6641 = call i64 @rt_err(i64 %r6640)
  store i64 %r6641, ptr %t6642
  store i64 108, ptr %t6643
  %r6644 = load i64, ptr %t6643
  %r6645 = call i64 @rt_err(i64 %r6644)
  store i64 %r6645, ptr %t6646
  store i64 101, ptr %t6647
  %r6648 = load i64, ptr %t6647
  %r6649 = call i64 @rt_err(i64 %r6648)
  store i64 %r6649, ptr %t6650
  store i64 100, ptr %t6651
  %r6652 = load i64, ptr %t6651
  %r6653 = call i64 @rt_err(i64 %r6652)
  store i64 %r6653, ptr %t6654
  ret i64 0
}
define i64 @rt_m_task_input() {
entry:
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
  store i64 116, ptr %t6655
  %r6656 = load i64, ptr %t6655
  %r6657 = call i64 @rt_err(i64 %r6656)
  store i64 %r6657, ptr %t6658
  store i64 97, ptr %t6659
  %r6660 = load i64, ptr %t6659
  %r6661 = call i64 @rt_err(i64 %r6660)
  store i64 %r6661, ptr %t6662
  store i64 115, ptr %t6663
  %r6664 = load i64, ptr %t6663
  %r6665 = call i64 @rt_err(i64 %r6664)
  store i64 %r6665, ptr %t6666
  store i64 107, ptr %t6667
  %r6668 = load i64, ptr %t6667
  %r6669 = call i64 @rt_err(i64 %r6668)
  store i64 %r6669, ptr %t6670
  store i64 32, ptr %t6671
  %r6672 = load i64, ptr %t6671
  %r6673 = call i64 @rt_err(i64 %r6672)
  store i64 %r6673, ptr %t6674
  store i64 97, ptr %t6675
  %r6676 = load i64, ptr %t6675
  %r6677 = call i64 @rt_err(i64 %r6676)
  store i64 %r6677, ptr %t6678
  store i64 114, ptr %t6679
  %r6680 = load i64, ptr %t6679
  %r6681 = call i64 @rt_err(i64 %r6680)
  store i64 %r6681, ptr %t6682
  store i64 103, ptr %t6683
  %r6684 = load i64, ptr %t6683
  %r6685 = call i64 @rt_err(i64 %r6684)
  store i64 %r6685, ptr %t6686
  store i64 117, ptr %t6687
  %r6688 = load i64, ptr %t6687
  %r6689 = call i64 @rt_err(i64 %r6688)
  store i64 %r6689, ptr %t6690
  store i64 109, ptr %t6691
  %r6692 = load i64, ptr %t6691
  %r6693 = call i64 @rt_err(i64 %r6692)
  store i64 %r6693, ptr %t6694
  store i64 101, ptr %t6695
  %r6696 = load i64, ptr %t6695
  %r6697 = call i64 @rt_err(i64 %r6696)
  store i64 %r6697, ptr %t6698
  store i64 110, ptr %t6699
  %r6700 = load i64, ptr %t6699
  %r6701 = call i64 @rt_err(i64 %r6700)
  store i64 %r6701, ptr %t6702
  store i64 116, ptr %t6703
  %r6704 = load i64, ptr %t6703
  %r6705 = call i64 @rt_err(i64 %r6704)
  store i64 %r6705, ptr %t6706
  store i64 32, ptr %t6707
  %r6708 = load i64, ptr %t6707
  %r6709 = call i64 @rt_err(i64 %r6708)
  store i64 %r6709, ptr %t6710
  store i64 97, ptr %t6711
  %r6712 = load i64, ptr %t6711
  %r6713 = call i64 @rt_err(i64 %r6712)
  store i64 %r6713, ptr %t6714
  store i64 108, ptr %t6715
  %r6716 = load i64, ptr %t6715
  %r6717 = call i64 @rt_err(i64 %r6716)
  store i64 %r6717, ptr %t6718
  store i64 108, ptr %t6719
  %r6720 = load i64, ptr %t6719
  %r6721 = call i64 @rt_err(i64 %r6720)
  store i64 %r6721, ptr %t6722
  store i64 111, ptr %t6723
  %r6724 = load i64, ptr %t6723
  %r6725 = call i64 @rt_err(i64 %r6724)
  store i64 %r6725, ptr %t6726
  store i64 99, ptr %t6727
  %r6728 = load i64, ptr %t6727
  %r6729 = call i64 @rt_err(i64 %r6728)
  store i64 %r6729, ptr %t6730
  store i64 97, ptr %t6731
  %r6732 = load i64, ptr %t6731
  %r6733 = call i64 @rt_err(i64 %r6732)
  store i64 %r6733, ptr %t6734
  store i64 116, ptr %t6735
  %r6736 = load i64, ptr %t6735
  %r6737 = call i64 @rt_err(i64 %r6736)
  store i64 %r6737, ptr %t6738
  store i64 105, ptr %t6739
  %r6740 = load i64, ptr %t6739
  %r6741 = call i64 @rt_err(i64 %r6740)
  store i64 %r6741, ptr %t6742
  store i64 111, ptr %t6743
  %r6744 = load i64, ptr %t6743
  %r6745 = call i64 @rt_err(i64 %r6744)
  store i64 %r6745, ptr %t6746
  store i64 110, ptr %t6747
  %r6748 = load i64, ptr %t6747
  %r6749 = call i64 @rt_err(i64 %r6748)
  store i64 %r6749, ptr %t6750
  store i64 32, ptr %t6751
  %r6752 = load i64, ptr %t6751
  %r6753 = call i64 @rt_err(i64 %r6752)
  store i64 %r6753, ptr %t6754
  store i64 102, ptr %t6755
  %r6756 = load i64, ptr %t6755
  %r6757 = call i64 @rt_err(i64 %r6756)
  store i64 %r6757, ptr %t6758
  store i64 97, ptr %t6759
  %r6760 = load i64, ptr %t6759
  %r6761 = call i64 @rt_err(i64 %r6760)
  store i64 %r6761, ptr %t6762
  store i64 105, ptr %t6763
  %r6764 = load i64, ptr %t6763
  %r6765 = call i64 @rt_err(i64 %r6764)
  store i64 %r6765, ptr %t6766
  store i64 108, ptr %t6767
  %r6768 = load i64, ptr %t6767
  %r6769 = call i64 @rt_err(i64 %r6768)
  store i64 %r6769, ptr %t6770
  store i64 101, ptr %t6771
  %r6772 = load i64, ptr %t6771
  %r6773 = call i64 @rt_err(i64 %r6772)
  store i64 %r6773, ptr %t6774
  store i64 100, ptr %t6775
  %r6776 = load i64, ptr %t6775
  %r6777 = call i64 @rt_err(i64 %r6776)
  store i64 %r6777, ptr %t6778
  ret i64 0
}
define i64 @rt_m_task_start() {
entry:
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
  store i64 119, ptr %t6779
  %r6780 = load i64, ptr %t6779
  %r6781 = call i64 @rt_err(i64 %r6780)
  store i64 %r6781, ptr %t6782
  store i64 111, ptr %t6783
  %r6784 = load i64, ptr %t6783
  %r6785 = call i64 @rt_err(i64 %r6784)
  store i64 %r6785, ptr %t6786
  store i64 114, ptr %t6787
  %r6788 = load i64, ptr %t6787
  %r6789 = call i64 @rt_err(i64 %r6788)
  store i64 %r6789, ptr %t6790
  store i64 107, ptr %t6791
  %r6792 = load i64, ptr %t6791
  %r6793 = call i64 @rt_err(i64 %r6792)
  store i64 %r6793, ptr %t6794
  store i64 101, ptr %t6795
  %r6796 = load i64, ptr %t6795
  %r6797 = call i64 @rt_err(i64 %r6796)
  store i64 %r6797, ptr %t6798
  store i64 114, ptr %t6799
  %r6800 = load i64, ptr %t6799
  %r6801 = call i64 @rt_err(i64 %r6800)
  store i64 %r6801, ptr %t6802
  store i64 32, ptr %t6803
  %r6804 = load i64, ptr %t6803
  %r6805 = call i64 @rt_err(i64 %r6804)
  store i64 %r6805, ptr %t6806
  store i64 99, ptr %t6807
  %r6808 = load i64, ptr %t6807
  %r6809 = call i64 @rt_err(i64 %r6808)
  store i64 %r6809, ptr %t6810
  store i64 114, ptr %t6811
  %r6812 = load i64, ptr %t6811
  %r6813 = call i64 @rt_err(i64 %r6812)
  store i64 %r6813, ptr %t6814
  store i64 101, ptr %t6815
  %r6816 = load i64, ptr %t6815
  %r6817 = call i64 @rt_err(i64 %r6816)
  store i64 %r6817, ptr %t6818
  store i64 97, ptr %t6819
  %r6820 = load i64, ptr %t6819
  %r6821 = call i64 @rt_err(i64 %r6820)
  store i64 %r6821, ptr %t6822
  store i64 116, ptr %t6823
  %r6824 = load i64, ptr %t6823
  %r6825 = call i64 @rt_err(i64 %r6824)
  store i64 %r6825, ptr %t6826
  store i64 105, ptr %t6827
  %r6828 = load i64, ptr %t6827
  %r6829 = call i64 @rt_err(i64 %r6828)
  store i64 %r6829, ptr %t6830
  store i64 111, ptr %t6831
  %r6832 = load i64, ptr %t6831
  %r6833 = call i64 @rt_err(i64 %r6832)
  store i64 %r6833, ptr %t6834
  store i64 110, ptr %t6835
  %r6836 = load i64, ptr %t6835
  %r6837 = call i64 @rt_err(i64 %r6836)
  store i64 %r6837, ptr %t6838
  store i64 32, ptr %t6839
  %r6840 = load i64, ptr %t6839
  %r6841 = call i64 @rt_err(i64 %r6840)
  store i64 %r6841, ptr %t6842
  store i64 102, ptr %t6843
  %r6844 = load i64, ptr %t6843
  %r6845 = call i64 @rt_err(i64 %r6844)
  store i64 %r6845, ptr %t6846
  store i64 97, ptr %t6847
  %r6848 = load i64, ptr %t6847
  %r6849 = call i64 @rt_err(i64 %r6848)
  store i64 %r6849, ptr %t6850
  store i64 105, ptr %t6851
  %r6852 = load i64, ptr %t6851
  %r6853 = call i64 @rt_err(i64 %r6852)
  store i64 %r6853, ptr %t6854
  store i64 108, ptr %t6855
  %r6856 = load i64, ptr %t6855
  %r6857 = call i64 @rt_err(i64 %r6856)
  store i64 %r6857, ptr %t6858
  store i64 101, ptr %t6859
  %r6860 = load i64, ptr %t6859
  %r6861 = call i64 @rt_err(i64 %r6860)
  store i64 %r6861, ptr %t6862
  store i64 100, ptr %t6863
  %r6864 = load i64, ptr %t6863
  %r6865 = call i64 @rt_err(i64 %r6864)
  store i64 %r6865, ptr %t6866
  ret i64 0
}
define i64 @rt_m_task_join() {
entry:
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
  store i64 106, ptr %t6867
  %r6868 = load i64, ptr %t6867
  %r6869 = call i64 @rt_err(i64 %r6868)
  store i64 %r6869, ptr %t6870
  store i64 111, ptr %t6871
  %r6872 = load i64, ptr %t6871
  %r6873 = call i64 @rt_err(i64 %r6872)
  store i64 %r6873, ptr %t6874
  store i64 105, ptr %t6875
  %r6876 = load i64, ptr %t6875
  %r6877 = call i64 @rt_err(i64 %r6876)
  store i64 %r6877, ptr %t6878
  store i64 110, ptr %t6879
  %r6880 = load i64, ptr %t6879
  %r6881 = call i64 @rt_err(i64 %r6880)
  store i64 %r6881, ptr %t6882
  store i64 32, ptr %t6883
  %r6884 = load i64, ptr %t6883
  %r6885 = call i64 @rt_err(i64 %r6884)
  store i64 %r6885, ptr %t6886
  store i64 102, ptr %t6887
  %r6888 = load i64, ptr %t6887
  %r6889 = call i64 @rt_err(i64 %r6888)
  store i64 %r6889, ptr %t6890
  store i64 97, ptr %t6891
  %r6892 = load i64, ptr %t6891
  %r6893 = call i64 @rt_err(i64 %r6892)
  store i64 %r6893, ptr %t6894
  store i64 105, ptr %t6895
  %r6896 = load i64, ptr %t6895
  %r6897 = call i64 @rt_err(i64 %r6896)
  store i64 %r6897, ptr %t6898
  store i64 108, ptr %t6899
  %r6900 = load i64, ptr %t6899
  %r6901 = call i64 @rt_err(i64 %r6900)
  store i64 %r6901, ptr %t6902
  store i64 101, ptr %t6903
  %r6904 = load i64, ptr %t6903
  %r6905 = call i64 @rt_err(i64 %r6904)
  store i64 %r6905, ptr %t6906
  store i64 100, ptr %t6907
  %r6908 = load i64, ptr %t6907
  %r6909 = call i64 @rt_err(i64 %r6908)
  store i64 %r6909, ptr %t6910
  ret i64 0
}
define i64 @rt_m_sig_alloc() {
entry:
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
  store i64 115, ptr %t6911
  %r6912 = load i64, ptr %t6911
  %r6913 = call i64 @rt_err(i64 %r6912)
  store i64 %r6913, ptr %t6914
  store i64 105, ptr %t6915
  %r6916 = load i64, ptr %t6915
  %r6917 = call i64 @rt_err(i64 %r6916)
  store i64 %r6917, ptr %t6918
  store i64 103, ptr %t6919
  %r6920 = load i64, ptr %t6919
  %r6921 = call i64 @rt_err(i64 %r6920)
  store i64 %r6921, ptr %t6922
  store i64 110, ptr %t6923
  %r6924 = load i64, ptr %t6923
  %r6925 = call i64 @rt_err(i64 %r6924)
  store i64 %r6925, ptr %t6926
  store i64 97, ptr %t6927
  %r6928 = load i64, ptr %t6927
  %r6929 = call i64 @rt_err(i64 %r6928)
  store i64 %r6929, ptr %t6930
  store i64 108, ptr %t6931
  %r6932 = load i64, ptr %t6931
  %r6933 = call i64 @rt_err(i64 %r6932)
  store i64 %r6933, ptr %t6934
  store i64 32, ptr %t6935
  %r6936 = load i64, ptr %t6935
  %r6937 = call i64 @rt_err(i64 %r6936)
  store i64 %r6937, ptr %t6938
  store i64 97, ptr %t6939
  %r6940 = load i64, ptr %t6939
  %r6941 = call i64 @rt_err(i64 %r6940)
  store i64 %r6941, ptr %t6942
  store i64 108, ptr %t6943
  %r6944 = load i64, ptr %t6943
  %r6945 = call i64 @rt_err(i64 %r6944)
  store i64 %r6945, ptr %t6946
  store i64 108, ptr %t6947
  %r6948 = load i64, ptr %t6947
  %r6949 = call i64 @rt_err(i64 %r6948)
  store i64 %r6949, ptr %t6950
  store i64 111, ptr %t6951
  %r6952 = load i64, ptr %t6951
  %r6953 = call i64 @rt_err(i64 %r6952)
  store i64 %r6953, ptr %t6954
  store i64 99, ptr %t6955
  %r6956 = load i64, ptr %t6955
  %r6957 = call i64 @rt_err(i64 %r6956)
  store i64 %r6957, ptr %t6958
  store i64 97, ptr %t6959
  %r6960 = load i64, ptr %t6959
  %r6961 = call i64 @rt_err(i64 %r6960)
  store i64 %r6961, ptr %t6962
  store i64 116, ptr %t6963
  %r6964 = load i64, ptr %t6963
  %r6965 = call i64 @rt_err(i64 %r6964)
  store i64 %r6965, ptr %t6966
  store i64 105, ptr %t6967
  %r6968 = load i64, ptr %t6967
  %r6969 = call i64 @rt_err(i64 %r6968)
  store i64 %r6969, ptr %t6970
  store i64 111, ptr %t6971
  %r6972 = load i64, ptr %t6971
  %r6973 = call i64 @rt_err(i64 %r6972)
  store i64 %r6973, ptr %t6974
  store i64 110, ptr %t6975
  %r6976 = load i64, ptr %t6975
  %r6977 = call i64 @rt_err(i64 %r6976)
  store i64 %r6977, ptr %t6978
  store i64 32, ptr %t6979
  %r6980 = load i64, ptr %t6979
  %r6981 = call i64 @rt_err(i64 %r6980)
  store i64 %r6981, ptr %t6982
  store i64 102, ptr %t6983
  %r6984 = load i64, ptr %t6983
  %r6985 = call i64 @rt_err(i64 %r6984)
  store i64 %r6985, ptr %t6986
  store i64 97, ptr %t6987
  %r6988 = load i64, ptr %t6987
  %r6989 = call i64 @rt_err(i64 %r6988)
  store i64 %r6989, ptr %t6990
  store i64 105, ptr %t6991
  %r6992 = load i64, ptr %t6991
  %r6993 = call i64 @rt_err(i64 %r6992)
  store i64 %r6993, ptr %t6994
  store i64 108, ptr %t6995
  %r6996 = load i64, ptr %t6995
  %r6997 = call i64 @rt_err(i64 %r6996)
  store i64 %r6997, ptr %t6998
  store i64 101, ptr %t6999
  %r7000 = load i64, ptr %t6999
  %r7001 = call i64 @rt_err(i64 %r7000)
  store i64 %r7001, ptr %t7002
  store i64 100, ptr %t7003
  %r7004 = load i64, ptr %t7003
  %r7005 = call i64 @rt_err(i64 %r7004)
  store i64 %r7005, ptr %t7006
  ret i64 0
}
define i64 @rt_m_sig_wait() {
entry:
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
  store i64 115, ptr %t7007
  %r7008 = load i64, ptr %t7007
  %r7009 = call i64 @rt_err(i64 %r7008)
  store i64 %r7009, ptr %t7010
  store i64 105, ptr %t7011
  %r7012 = load i64, ptr %t7011
  %r7013 = call i64 @rt_err(i64 %r7012)
  store i64 %r7013, ptr %t7014
  store i64 103, ptr %t7015
  %r7016 = load i64, ptr %t7015
  %r7017 = call i64 @rt_err(i64 %r7016)
  store i64 %r7017, ptr %t7018
  store i64 110, ptr %t7019
  %r7020 = load i64, ptr %t7019
  %r7021 = call i64 @rt_err(i64 %r7020)
  store i64 %r7021, ptr %t7022
  store i64 97, ptr %t7023
  %r7024 = load i64, ptr %t7023
  %r7025 = call i64 @rt_err(i64 %r7024)
  store i64 %r7025, ptr %t7026
  store i64 108, ptr %t7027
  %r7028 = load i64, ptr %t7027
  %r7029 = call i64 @rt_err(i64 %r7028)
  store i64 %r7029, ptr %t7030
  store i64 32, ptr %t7031
  %r7032 = load i64, ptr %t7031
  %r7033 = call i64 @rt_err(i64 %r7032)
  store i64 %r7033, ptr %t7034
  store i64 119, ptr %t7035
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
  store i64 116, ptr %t7047
  %r7048 = load i64, ptr %t7047
  %r7049 = call i64 @rt_err(i64 %r7048)
  store i64 %r7049, ptr %t7050
  store i64 32, ptr %t7051
  %r7052 = load i64, ptr %t7051
  %r7053 = call i64 @rt_err(i64 %r7052)
  store i64 %r7053, ptr %t7054
  store i64 102, ptr %t7055
  %r7056 = load i64, ptr %t7055
  %r7057 = call i64 @rt_err(i64 %r7056)
  store i64 %r7057, ptr %t7058
  store i64 97, ptr %t7059
  %r7060 = load i64, ptr %t7059
  %r7061 = call i64 @rt_err(i64 %r7060)
  store i64 %r7061, ptr %t7062
  store i64 105, ptr %t7063
  %r7064 = load i64, ptr %t7063
  %r7065 = call i64 @rt_err(i64 %r7064)
  store i64 %r7065, ptr %t7066
  store i64 108, ptr %t7067
  %r7068 = load i64, ptr %t7067
  %r7069 = call i64 @rt_err(i64 %r7068)
  store i64 %r7069, ptr %t7070
  store i64 101, ptr %t7071
  %r7072 = load i64, ptr %t7071
  %r7073 = call i64 @rt_err(i64 %r7072)
  store i64 %r7073, ptr %t7074
  store i64 100, ptr %t7075
  %r7076 = load i64, ptr %t7075
  %r7077 = call i64 @rt_err(i64 %r7076)
  store i64 %r7077, ptr %t7078
  ret i64 0
}
define i64 @rt_m_task_leak() {
entry:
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
  store i64 116, ptr %t7079
  %r7080 = load i64, ptr %t7079
  %r7081 = call i64 @rt_err(i64 %r7080)
  store i64 %r7081, ptr %t7082
  store i64 114, ptr %t7083
  %r7084 = load i64, ptr %t7083
  %r7085 = call i64 @rt_err(i64 %r7084)
  store i64 %r7085, ptr %t7086
  store i64 97, ptr %t7087
  %r7088 = load i64, ptr %t7087
  %r7089 = call i64 @rt_err(i64 %r7088)
  store i64 %r7089, ptr %t7090
  store i64 105, ptr %t7091
  %r7092 = load i64, ptr %t7091
  %r7093 = call i64 @rt_err(i64 %r7092)
  store i64 %r7093, ptr %t7094
  store i64 110, ptr %t7095
  %r7096 = load i64, ptr %t7095
  %r7097 = call i64 @rt_err(i64 %r7096)
  store i64 %r7097, ptr %t7098
  store i64 45, ptr %t7099
  %r7100 = load i64, ptr %t7099
  %r7101 = call i64 @rt_err(i64 %r7100)
  store i64 %r7101, ptr %t7102
  store i64 115, ptr %t7103
  %r7104 = load i64, ptr %t7103
  %r7105 = call i64 @rt_err(i64 %r7104)
  store i64 %r7105, ptr %t7106
  store i64 116, ptr %t7107
  %r7108 = load i64, ptr %t7107
  %r7109 = call i64 @rt_err(i64 %r7108)
  store i64 %r7109, ptr %t7110
  store i64 97, ptr %t7111
  %r7112 = load i64, ptr %t7111
  %r7113 = call i64 @rt_err(i64 %r7112)
  store i64 %r7113, ptr %t7114
  store i64 116, ptr %t7115
  %r7116 = load i64, ptr %t7115
  %r7117 = call i64 @rt_err(i64 %r7116)
  store i64 %r7117, ptr %t7118
  store i64 115, ptr %t7119
  %r7120 = load i64, ptr %t7119
  %r7121 = call i64 @rt_err(i64 %r7120)
  store i64 %r7121, ptr %t7122
  store i64 58, ptr %t7123
  %r7124 = load i64, ptr %t7123
  %r7125 = call i64 @rt_err(i64 %r7124)
  store i64 %r7125, ptr %t7126
  store i64 32, ptr %t7127
  %r7128 = load i64, ptr %t7127
  %r7129 = call i64 @rt_err(i64 %r7128)
  store i64 %r7129, ptr %t7130
  store i64 116, ptr %t7131
  %r7132 = load i64, ptr %t7131
  %r7133 = call i64 @rt_err(i64 %r7132)
  store i64 %r7133, ptr %t7134
  store i64 97, ptr %t7135
  %r7136 = load i64, ptr %t7135
  %r7137 = call i64 @rt_err(i64 %r7136)
  store i64 %r7137, ptr %t7138
  store i64 115, ptr %t7139
  %r7140 = load i64, ptr %t7139
  %r7141 = call i64 @rt_err(i64 %r7140)
  store i64 %r7141, ptr %t7142
  store i64 107, ptr %t7143
  %r7144 = load i64, ptr %t7143
  %r7145 = call i64 @rt_err(i64 %r7144)
  store i64 %r7145, ptr %t7146
  store i64 32, ptr %t7147
  %r7148 = load i64, ptr %t7147
  %r7149 = call i64 @rt_err(i64 %r7148)
  store i64 %r7149, ptr %t7150
  store i64 108, ptr %t7151
  %r7152 = load i64, ptr %t7151
  %r7153 = call i64 @rt_err(i64 %r7152)
  store i64 %r7153, ptr %t7154
  store i64 101, ptr %t7155
  %r7156 = load i64, ptr %t7155
  %r7157 = call i64 @rt_err(i64 %r7156)
  store i64 %r7157, ptr %t7158
  store i64 97, ptr %t7159
  %r7160 = load i64, ptr %t7159
  %r7161 = call i64 @rt_err(i64 %r7160)
  store i64 %r7161, ptr %t7162
  store i64 107, ptr %t7163
  %r7164 = load i64, ptr %t7163
  %r7165 = call i64 @rt_err(i64 %r7164)
  store i64 %r7165, ptr %t7166
  store i64 32, ptr %t7167
  %r7168 = load i64, ptr %t7167
  %r7169 = call i64 @rt_err(i64 %r7168)
  store i64 %r7169, ptr %t7170
  store i64 115, ptr %t7171
  %r7172 = load i64, ptr %t7171
  %r7173 = call i64 @rt_err(i64 %r7172)
  store i64 %r7173, ptr %t7174
  store i64 116, ptr %t7175
  %r7176 = load i64, ptr %t7175
  %r7177 = call i64 @rt_err(i64 %r7176)
  store i64 %r7177, ptr %t7178
  store i64 114, ptr %t7179
  %r7180 = load i64, ptr %t7179
  %r7181 = call i64 @rt_err(i64 %r7180)
  store i64 %r7181, ptr %t7182
  store i64 105, ptr %t7183
  %r7184 = load i64, ptr %t7183
  %r7185 = call i64 @rt_err(i64 %r7184)
  store i64 %r7185, ptr %t7186
  store i64 110, ptr %t7187
  %r7188 = load i64, ptr %t7187
  %r7189 = call i64 @rt_err(i64 %r7188)
  store i64 %r7189, ptr %t7190
  store i64 103, ptr %t7191
  %r7192 = load i64, ptr %t7191
  %r7193 = call i64 @rt_err(i64 %r7192)
  store i64 %r7193, ptr %t7194
  store i64 115, ptr %t7195
  %r7196 = load i64, ptr %t7195
  %r7197 = call i64 @rt_err(i64 %r7196)
  store i64 %r7197, ptr %t7198
  store i64 61, ptr %t7199
  %r7200 = load i64, ptr %t7199
  %r7201 = call i64 @rt_err(i64 %r7200)
  store i64 %r7201, ptr %t7202
  ret i64 0
}
define i64 @rt_task_fail() {
entry:
  %t7204 = alloca i64
  %r7203 = call i64 @rt_die()
  store i64 %r7203, ptr %t7204
  %r7205 = load i64, ptr %t7204
  ret i64 %r7205
}
define i64 @rt_shared(i64 %a143) {
entry:
  %t7206 = alloca i64
  %t7208 = alloca i64
  %t7210 = alloca i64
  %t7212 = alloca i64
  %t7214 = alloca i64
  %t7215 = alloca i64
  %t7219 = alloca i64
  %t7223 = alloca i64
  %t7226 = alloca i64
  store i64 %a143, ptr %t7206
  %r7207 = call i64 @tr_shared()
  store i64 %r7207, ptr %t7208
  %r7209 = load i64, ptr %t7208
  store i64 %r7209, ptr %t7210
  %r7211 = load i64, ptr %t7210
  store i64 %r7211, ptr %t7212
  %r7213 = load i64, ptr %t7206
  store i64 %r7213, ptr %t7214
  store i64 8, ptr %t7215
  %r7216 = load i64, ptr %t7214
  %r7217 = load i64, ptr %t7215
  %r7218 = call i64 @rt_wmul(i64 %r7216, i64 %r7217, i64 7)
  store i64 %r7218, ptr %t7219
  %r7220 = load i64, ptr %t7212
  %r7221 = load i64, ptr %t7219
  %r7222 = call i64 @rt_wadd(i64 %r7220, i64 %r7221, i64 7)
  store i64 %r7222, ptr %t7223
  %r7224 = load i64, ptr %t7223
  %r7225 = call i64 @rt_peek(i64 %r7224)
  store i64 %r7225, ptr %t7226
  %r7227 = load i64, ptr %t7226
  ret i64 %r7227
}
define i64 @rt_set_shared(i64 %a144,i64 %a145) {
entry:
  %t7228 = alloca i64
  %t7229 = alloca i64
  %t7231 = alloca i64
  %t7233 = alloca i64
  %t7235 = alloca i64
  %t7237 = alloca i64
  %t7238 = alloca i64
  %t7242 = alloca i64
  %t7246 = alloca i64
  %t7249 = alloca i64
  %t7252 = alloca i64
  store i64 %a144, ptr %t7228
  store i64 %a145, ptr %t7229
  %r7230 = call i64 @tr_shared()
  store i64 %r7230, ptr %t7231
  %r7232 = load i64, ptr %t7231
  store i64 %r7232, ptr %t7233
  %r7234 = load i64, ptr %t7233
  store i64 %r7234, ptr %t7235
  %r7236 = load i64, ptr %t7228
  store i64 %r7236, ptr %t7237
  store i64 8, ptr %t7238
  %r7239 = load i64, ptr %t7237
  %r7240 = load i64, ptr %t7238
  %r7241 = call i64 @rt_wmul(i64 %r7239, i64 %r7240, i64 7)
  store i64 %r7241, ptr %t7242
  %r7243 = load i64, ptr %t7235
  %r7244 = load i64, ptr %t7242
  %r7245 = call i64 @rt_wadd(i64 %r7243, i64 %r7244, i64 7)
  store i64 %r7245, ptr %t7246
  %r7247 = load i64, ptr %t7246
  %r7248 = load i64, ptr %t7229
  store i64 %r7248, ptr %t7249
  %r7250 = load i64, ptr %t7249
  %r7251 = call i64 @rt_poke(i64 %r7247,i64 %r7250)
  store i64 %r7251, ptr %t7252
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
  %t7253 = alloca i64
  %t7256 = alloca i64
  %t7257 = alloca i64
  %t7262 = alloca i64
  %t7269 = alloca i64
  %t7271 = alloca i64
  %t7274 = alloca i64
  %t7265 = alloca i64
  store i64 2, ptr %t7253
  %r7254 = load i64, ptr %t7253
  %r7255 = call i64 @rt_shared(i64 %r7254)
  store i64 %r7255, ptr %t7256
  store i64 0, ptr %t7257
  %r7258 = load i64, ptr %t7256
  %r7259 = load i64, ptr %t7257
  %r7260 = icmp eq i64 %r7258, %r7259
  %r7261 = zext i1 %r7260 to i64
  store i64 %r7261, ptr %t7262
  %r7263 = load i64, ptr %t7262
  %r7264 = icmp ne i64 %r7263, 0
  store i64 zeroinitializer, ptr %t7265
  br i1 %r7264, label %L7266, label %L7268
L7266:
  call void @tr_sync_init()
  store i64 2, ptr %t7269
  %r7270 = load i64, ptr %t7269
  store i64 1, ptr %t7271
  %r7272 = load i64, ptr %t7271
  %r7273 = call i64 @rt_set_shared(i64 %r7270,i64 %r7272)
  store i64 %r7273, ptr %t7274
  store i64 0, ptr %t7265
  br label %L7268
L7268:
  %r7275 = load i64, ptr %t7265
  ret i64 %r7275
}
define i64 @rt_task_spawn(i64 %a146,i64 %a147,i64 %a148) {
entry:
  %t7276 = alloca i64
  %t7277 = alloca i64
  %t7278 = alloca i64
  %t7280 = alloca i64
  %t7281 = alloca i64
  %t7286 = alloca i64
  %t7288 = alloca i64
  %t7294 = alloca i64
  %t7295 = alloca i64
  %t7300 = alloca i64
  %t7303 = alloca i64
  %t7309 = alloca i64
  %t7310 = alloca i64
  %t7315 = alloca i64
  %t7317 = alloca i64
  %t7323 = alloca i64
  %t7324 = alloca i64
  %t7329 = alloca i64
  %t7339 = alloca i64
  %t7341 = alloca i64
  %t7343 = alloca i64
  %t7334 = alloca i64
  %t7347 = alloca i64
  %t7348 = alloca i64
  %t7352 = alloca i64
  %t7354 = alloca i64
  %t7356 = alloca i64
  %t7357 = alloca i64
  %t7362 = alloca i64
  %t7370 = alloca i64
  %t7372 = alloca i64
  %t7374 = alloca i64
  %t7365 = alloca i64
  %t7378 = alloca i64
  %t7380 = alloca i64
  %t7383 = alloca i64
  %t7385 = alloca i64
  %t7386 = alloca i64
  %t7390 = alloca i64
  %t7392 = alloca i64
  %t7395 = alloca i64
  %t7397 = alloca i64
  %t7398 = alloca i64
  %t7402 = alloca i64
  %t7404 = alloca i64
  %t7407 = alloca i64
  %t7409 = alloca i64
  %t7410 = alloca i64
  %t7414 = alloca i64
  %t7416 = alloca i64
  %t7419 = alloca i64
  %t7421 = alloca i64
  %t7422 = alloca i64
  %t7426 = alloca i64
  %t7429 = alloca i64
  %t7432 = alloca i64
  %t7434 = alloca i64
  %t7435 = alloca i64
  %t7440 = alloca i64
  %t7448 = alloca i64
  %t7449 = alloca i64
  %t7453 = alloca i64
  %t7457 = alloca i64
  %t7459 = alloca i64
  %t7461 = alloca i64
  %t7462 = alloca i64
  %t7467 = alloca i64
  %t7475 = alloca i64
  %t7477 = alloca i64
  %t7479 = alloca i64
  %t7470 = alloca i64
  %t7483 = alloca i64
  %t7486 = alloca i64
  %t7489 = alloca i64
  %t7490 = alloca i64
  %t7494 = alloca i64
  %t7500 = alloca i64
  %t7502 = alloca i64
  %t7503 = alloca i64
  %t7507 = alloca i64
  %t7510 = alloca i64
  %t7513 = alloca i64
  %t7443 = alloca i64
  %t7515 = alloca i64
  %t7518 = alloca i64
  %t7523 = alloca i64
  %t7525 = alloca i64
  %t7527 = alloca i64
  %t7528 = alloca i64
  %t7533 = alloca i64
  %t7541 = alloca i64
  %t7543 = alloca i64
  %t7545 = alloca i64
  %t7536 = alloca i64
  %t7549 = alloca i64
  %t7552 = alloca i64
  %t7555 = alloca i64
  %t7557 = alloca i64
  store i64 %a146, ptr %t7276
  store i64 %a147, ptr %t7277
  store i64 %a148, ptr %t7278
  %r7279 = load i64, ptr %t7278
  store i64 %r7279, ptr %t7280
  store i64 0, ptr %t7281
  %r7282 = load i64, ptr %t7280
  %r7283 = load i64, ptr %t7281
  %r7284 = icmp slt i64 %r7282, %r7283
  %r7285 = zext i1 %r7284 to i64
  store i64 %r7285, ptr %t7286
  %r7287 = load i64, ptr %t7286
  store i64 %r7287, ptr %t7288
  %r7289 = load i64, ptr %t7288
  %r7290 = icmp ne i64 %r7289, 0
  br i1 %r7290, label %L7292, label %L7291
L7291:
  %r7293 = load i64, ptr %t7278
  store i64 %r7293, ptr %t7294
  store i64 64, ptr %t7295
  %r7296 = load i64, ptr %t7294
  %r7297 = load i64, ptr %t7295
  %r7298 = icmp sgt i64 %r7296, %r7297
  %r7299 = zext i1 %r7298 to i64
  store i64 %r7299, ptr %t7300
  %r7301 = load i64, ptr %t7300
  store i64 %r7301, ptr %t7288
  br label %L7292
L7292:
  %r7302 = load i64, ptr %t7288
  store i64 %r7302, ptr %t7303
  %r7304 = load i64, ptr %t7303
  %r7305 = icmp ne i64 %r7304, 0
  br i1 %r7305, label %L7307, label %L7306
L7306:
  %r7308 = load i64, ptr %t7278
  store i64 %r7308, ptr %t7309
  store i64 0, ptr %t7310
  %r7311 = load i64, ptr %t7309
  %r7312 = load i64, ptr %t7310
  %r7313 = icmp sgt i64 %r7311, %r7312
  %r7314 = zext i1 %r7313 to i64
  store i64 %r7314, ptr %t7315
  %r7316 = load i64, ptr %t7315
  store i64 %r7316, ptr %t7317
  %r7318 = load i64, ptr %t7317
  %r7319 = icmp ne i64 %r7318, 0
  br i1 %r7319, label %L7320, label %L7321
L7320:
  %r7322 = load i64, ptr %t7277
  store i64 %r7322, ptr %t7323
  store i64 0, ptr %t7324
  %r7325 = load i64, ptr %t7323
  %r7326 = load i64, ptr %t7324
  %r7327 = icmp eq i64 %r7325, %r7326
  %r7328 = zext i1 %r7327 to i64
  store i64 %r7328, ptr %t7329
  %r7330 = load i64, ptr %t7329
  store i64 %r7330, ptr %t7317
  br label %L7321
L7321:
  %r7331 = load i64, ptr %t7317
  store i64 %r7331, ptr %t7303
  br label %L7307
L7307:
  %r7332 = load i64, ptr %t7303
  %r7333 = icmp ne i64 %r7332, 0
  store i64 zeroinitializer, ptr %t7334
  br i1 %r7333, label %L7335, label %L7337
L7335:
  %r7338 = call i64 @rt_m_prefix()
  store i64 %r7338, ptr %t7339
  %r7340 = call i64 @rt_m_task_args()
  store i64 %r7340, ptr %t7341
  %r7342 = call i64 @rt_task_fail()
  store i64 %r7342, ptr %t7343
  %r7344 = load i64, ptr %t7343
  ret i64 %r7344
L7345:
  store i64 0, ptr %t7334
  br label %L7337
L7337:
  %r7346 = call i64 @rt_task_ready()
  store i64 %r7346, ptr %t7347
  store i64 40, ptr %t7348
  %r7349 = load i64, ptr %t7348
  %r7350 = load i64, ptr %t7348
  %r7351 = call i64 @malloc(i64 %r7350)
  store i64 %r7351, ptr %t7352
  %r7353 = load i64, ptr %t7352
  store i64 %r7353, ptr %t7354
  %r7355 = load i64, ptr %t7354
  store i64 %r7355, ptr %t7356
  store i64 0, ptr %t7357
  %r7358 = load i64, ptr %t7356
  %r7359 = load i64, ptr %t7357
  %r7360 = icmp eq i64 %r7358, %r7359
  %r7361 = zext i1 %r7360 to i64
  store i64 %r7361, ptr %t7362
  %r7363 = load i64, ptr %t7362
  %r7364 = icmp ne i64 %r7363, 0
  store i64 zeroinitializer, ptr %t7365
  br i1 %r7364, label %L7366, label %L7368
L7366:
  %r7369 = call i64 @rt_m_prefix()
  store i64 %r7369, ptr %t7370
  %r7371 = call i64 @rt_m_task_alloc()
  store i64 %r7371, ptr %t7372
  %r7373 = call i64 @rt_task_fail()
  store i64 %r7373, ptr %t7374
  %r7375 = load i64, ptr %t7374
  ret i64 %r7375
L7376:
  store i64 0, ptr %t7365
  br label %L7368
L7368:
  %r7377 = load i64, ptr %t7354
  store i64 %r7377, ptr %t7378
  %r7379 = load i64, ptr %t7378
  store i64 0, ptr %t7380
  %r7381 = load i64, ptr %t7380
  %r7382 = call i64 @rt_poke(i64 %r7379,i64 %r7381)
  store i64 %r7382, ptr %t7383
  %r7384 = load i64, ptr %t7354
  store i64 %r7384, ptr %t7385
  store i64 8, ptr %t7386
  %r7387 = load i64, ptr %t7385
  %r7388 = load i64, ptr %t7386
  %r7389 = call i64 @rt_wadd(i64 %r7387, i64 %r7388, i64 7)
  store i64 %r7389, ptr %t7390
  %r7391 = load i64, ptr %t7390
  store i64 0, ptr %t7392
  %r7393 = load i64, ptr %t7392
  %r7394 = call i64 @rt_poke(i64 %r7391,i64 %r7393)
  store i64 %r7394, ptr %t7395
  %r7396 = load i64, ptr %t7354
  store i64 %r7396, ptr %t7397
  store i64 16, ptr %t7398
  %r7399 = load i64, ptr %t7397
  %r7400 = load i64, ptr %t7398
  %r7401 = call i64 @rt_wadd(i64 %r7399, i64 %r7400, i64 7)
  store i64 %r7401, ptr %t7402
  %r7403 = load i64, ptr %t7402
  store i64 0, ptr %t7404
  %r7405 = load i64, ptr %t7404
  %r7406 = call i64 @rt_poke(i64 %r7403,i64 %r7405)
  store i64 %r7406, ptr %t7407
  %r7408 = load i64, ptr %t7354
  store i64 %r7408, ptr %t7409
  store i64 24, ptr %t7410
  %r7411 = load i64, ptr %t7409
  %r7412 = load i64, ptr %t7410
  %r7413 = call i64 @rt_wadd(i64 %r7411, i64 %r7412, i64 7)
  store i64 %r7413, ptr %t7414
  %r7415 = load i64, ptr %t7414
  store i64 0, ptr %t7416
  %r7417 = load i64, ptr %t7416
  %r7418 = call i64 @rt_poke(i64 %r7415,i64 %r7417)
  store i64 %r7418, ptr %t7419
  %r7420 = load i64, ptr %t7354
  store i64 %r7420, ptr %t7421
  store i64 32, ptr %t7422
  %r7423 = load i64, ptr %t7421
  %r7424 = load i64, ptr %t7422
  %r7425 = call i64 @rt_wadd(i64 %r7423, i64 %r7424, i64 7)
  store i64 %r7425, ptr %t7426
  %r7427 = load i64, ptr %t7426
  %r7428 = load i64, ptr %t7278
  store i64 %r7428, ptr %t7429
  %r7430 = load i64, ptr %t7429
  %r7431 = call i64 @rt_poke(i64 %r7427,i64 %r7430)
  store i64 %r7431, ptr %t7432
  %r7433 = load i64, ptr %t7278
  store i64 %r7433, ptr %t7434
  store i64 0, ptr %t7435
  %r7436 = load i64, ptr %t7434
  %r7437 = load i64, ptr %t7435
  %r7438 = icmp sgt i64 %r7436, %r7437
  %r7439 = zext i1 %r7438 to i64
  store i64 %r7439, ptr %t7440
  %r7441 = load i64, ptr %t7440
  %r7442 = icmp ne i64 %r7441, 0
  store i64 zeroinitializer, ptr %t7443
  br i1 %r7442, label %L7444, label %L7446
L7444:
  %r7447 = load i64, ptr %t7278
  store i64 %r7447, ptr %t7448
  store i64 8, ptr %t7449
  %r7450 = load i64, ptr %t7448
  %r7451 = load i64, ptr %t7449
  %r7452 = call i64 @rt_wmul(i64 %r7450, i64 %r7451, i64 7)
  store i64 %r7452, ptr %t7453
  %r7454 = load i64, ptr %t7453
  %r7455 = load i64, ptr %t7453
  %r7456 = call i64 @malloc(i64 %r7455)
  store i64 %r7456, ptr %t7457
  %r7458 = load i64, ptr %t7457
  store i64 %r7458, ptr %t7459
  %r7460 = load i64, ptr %t7459
  store i64 %r7460, ptr %t7461
  store i64 0, ptr %t7462
  %r7463 = load i64, ptr %t7461
  %r7464 = load i64, ptr %t7462
  %r7465 = icmp eq i64 %r7463, %r7464
  %r7466 = zext i1 %r7465 to i64
  store i64 %r7466, ptr %t7467
  %r7468 = load i64, ptr %t7467
  %r7469 = icmp ne i64 %r7468, 0
  store i64 zeroinitializer, ptr %t7470
  br i1 %r7469, label %L7471, label %L7473
L7471:
  %r7474 = call i64 @rt_m_prefix()
  store i64 %r7474, ptr %t7475
  %r7476 = call i64 @rt_m_task_input()
  store i64 %r7476, ptr %t7477
  %r7478 = call i64 @rt_task_fail()
  store i64 %r7478, ptr %t7479
  %r7480 = load i64, ptr %t7479
  ret i64 %r7480
L7481:
  store i64 0, ptr %t7470
  br label %L7473
L7473:
  %r7482 = load i64, ptr %t7459
  store i64 %r7482, ptr %t7483
  %r7484 = load i64, ptr %t7483
  %r7485 = load i64, ptr %t7277
  store i64 %r7485, ptr %t7486
  %r7487 = load i64, ptr %t7486
  %r7488 = load i64, ptr %t7278
  store i64 %r7488, ptr %t7489
  store i64 8, ptr %t7490
  %r7491 = load i64, ptr %t7489
  %r7492 = load i64, ptr %t7490
  %r7493 = call i64 @rt_wmul(i64 %r7491, i64 %r7492, i64 7)
  store i64 %r7493, ptr %t7494
  %r7495 = load i64, ptr %t7494
  %r7496 = load i64, ptr %t7483
  %r7497 = load i64, ptr %t7486
  %r7498 = load i64, ptr %t7494
  %r7499 = call i64 @memcpy(i64 %r7496, i64 %r7497, i64 %r7498)
  store i64 %r7499, ptr %t7500
  %r7501 = load i64, ptr %t7354
  store i64 %r7501, ptr %t7502
  store i64 8, ptr %t7503
  %r7504 = load i64, ptr %t7502
  %r7505 = load i64, ptr %t7503
  %r7506 = call i64 @rt_wadd(i64 %r7504, i64 %r7505, i64 7)
  store i64 %r7506, ptr %t7507
  %r7508 = load i64, ptr %t7507
  %r7509 = load i64, ptr %t7459
  store i64 %r7509, ptr %t7510
  %r7511 = load i64, ptr %t7510
  %r7512 = call i64 @rt_poke(i64 %r7508,i64 %r7511)
  store i64 %r7512, ptr %t7513
  store i64 0, ptr %t7443
  br label %L7446
L7446:
  %r7514 = load i64, ptr %t7276
  store i64 %r7514, ptr %t7515
  %r7516 = load i64, ptr %t7515
  %r7517 = load i64, ptr %t7354
  store i64 %r7517, ptr %t7518
  %r7519 = load i64, ptr %t7518
  %r7520 = load i64, ptr %t7515
  %r7521 = load i64, ptr %t7518
  %r7522 = call i64 @tr_thread_start(i64 %r7520, i64 %r7521)
  store i64 %r7522, ptr %t7523
  %r7524 = load i64, ptr %t7523
  store i64 %r7524, ptr %t7525
  %r7526 = load i64, ptr %t7525
  store i64 %r7526, ptr %t7527
  store i64 0, ptr %t7528
  %r7529 = load i64, ptr %t7527
  %r7530 = load i64, ptr %t7528
  %r7531 = icmp eq i64 %r7529, %r7530
  %r7532 = zext i1 %r7531 to i64
  store i64 %r7532, ptr %t7533
  %r7534 = load i64, ptr %t7533
  %r7535 = icmp ne i64 %r7534, 0
  store i64 zeroinitializer, ptr %t7536
  br i1 %r7535, label %L7537, label %L7539
L7537:
  %r7540 = call i64 @rt_m_prefix()
  store i64 %r7540, ptr %t7541
  %r7542 = call i64 @rt_m_task_start()
  store i64 %r7542, ptr %t7543
  %r7544 = call i64 @rt_task_fail()
  store i64 %r7544, ptr %t7545
  %r7546 = load i64, ptr %t7545
  ret i64 %r7546
L7547:
  store i64 0, ptr %t7536
  br label %L7539
L7539:
  %r7548 = load i64, ptr %t7354
  store i64 %r7548, ptr %t7549
  %r7550 = load i64, ptr %t7549
  %r7551 = load i64, ptr %t7525
  store i64 %r7551, ptr %t7552
  %r7553 = load i64, ptr %t7552
  %r7554 = call i64 @rt_poke(i64 %r7550,i64 %r7553)
  store i64 %r7554, ptr %t7555
  %r7556 = load i64, ptr %t7354
  store i64 %r7556, ptr %t7557
  %r7558 = load i64, ptr %t7557
  ret i64 %r7558
}
define i64 @rt_task_join(i64 %a149) {
entry:
  %t7559 = alloca i64
  %t7561 = alloca i64
  %t7564 = alloca i64
  %t7568 = alloca i64
  %t7570 = alloca i64
  %t7572 = alloca i64
  %t7573 = alloca i64
  %t7578 = alloca i64
  %t7586 = alloca i64
  %t7588 = alloca i64
  %t7590 = alloca i64
  %t7581 = alloca i64
  %t7594 = alloca i64
  %t7595 = alloca i64
  %t7599 = alloca i64
  %t7602 = alloca i64
  %t7604 = alloca i64
  %t7606 = alloca i64
  %t7607 = alloca i64
  %t7611 = alloca i64
  %t7614 = alloca i64
  %t7615 = alloca i64
  %t7620 = alloca i64
  %t7628 = alloca i64
  %t7629 = alloca i64
  %t7633 = alloca i64
  %t7636 = alloca i64
  %t7623 = alloca i64
  %t7640 = alloca i64
  %t7644 = alloca i64
  store i64 %a149, ptr %t7559
  %r7560 = load i64, ptr %t7559
  store i64 %r7560, ptr %t7561
  %r7562 = load i64, ptr %t7561
  %r7563 = call i64 @rt_peek(i64 %r7562)
  store i64 %r7563, ptr %t7564
  %r7565 = load i64, ptr %t7564
  %r7566 = load i64, ptr %t7564
  %r7567 = call i64 @tr_thread_join(i64 %r7566)
  store i64 %r7567, ptr %t7568
  %r7569 = load i64, ptr %t7568
  store i64 %r7569, ptr %t7570
  %r7571 = load i64, ptr %t7570
  store i64 %r7571, ptr %t7572
  store i64 0, ptr %t7573
  %r7574 = load i64, ptr %t7572
  %r7575 = load i64, ptr %t7573
  %r7576 = icmp eq i64 %r7574, %r7575
  %r7577 = zext i1 %r7576 to i64
  store i64 %r7577, ptr %t7578
  %r7579 = load i64, ptr %t7578
  %r7580 = icmp ne i64 %r7579, 0
  store i64 zeroinitializer, ptr %t7581
  br i1 %r7580, label %L7582, label %L7584
L7582:
  %r7585 = call i64 @rt_m_prefix()
  store i64 %r7585, ptr %t7586
  %r7587 = call i64 @rt_m_task_join()
  store i64 %r7587, ptr %t7588
  %r7589 = call i64 @rt_task_fail()
  store i64 %r7589, ptr %t7590
  %r7591 = load i64, ptr %t7590
  ret i64 %r7591
L7592:
  store i64 0, ptr %t7581
  br label %L7584
L7584:
  %r7593 = load i64, ptr %t7559
  store i64 %r7593, ptr %t7594
  store i64 16, ptr %t7595
  %r7596 = load i64, ptr %t7594
  %r7597 = load i64, ptr %t7595
  %r7598 = call i64 @rt_wadd(i64 %r7596, i64 %r7597, i64 7)
  store i64 %r7598, ptr %t7599
  %r7600 = load i64, ptr %t7599
  %r7601 = call i64 @rt_peek(i64 %r7600)
  store i64 %r7601, ptr %t7602
  %r7603 = load i64, ptr %t7602
  store i64 %r7603, ptr %t7604
  %r7605 = load i64, ptr %t7559
  store i64 %r7605, ptr %t7606
  store i64 8, ptr %t7607
  %r7608 = load i64, ptr %t7606
  %r7609 = load i64, ptr %t7607
  %r7610 = call i64 @rt_wadd(i64 %r7608, i64 %r7609, i64 7)
  store i64 %r7610, ptr %t7611
  %r7612 = load i64, ptr %t7611
  %r7613 = call i64 @rt_peek(i64 %r7612)
  store i64 %r7613, ptr %t7614
  store i64 0, ptr %t7615
  %r7616 = load i64, ptr %t7614
  %r7617 = load i64, ptr %t7615
  %r7618 = icmp ne i64 %r7616, %r7617
  %r7619 = zext i1 %r7618 to i64
  store i64 %r7619, ptr %t7620
  %r7621 = load i64, ptr %t7620
  %r7622 = icmp ne i64 %r7621, 0
  store i64 zeroinitializer, ptr %t7623
  br i1 %r7622, label %L7624, label %L7626
L7624:
  %r7627 = load i64, ptr %t7559
  store i64 %r7627, ptr %t7628
  store i64 8, ptr %t7629
  %r7630 = load i64, ptr %t7628
  %r7631 = load i64, ptr %t7629
  %r7632 = call i64 @rt_wadd(i64 %r7630, i64 %r7631, i64 7)
  store i64 %r7632, ptr %t7633
  %r7634 = load i64, ptr %t7633
  %r7635 = call i64 @rt_peek(i64 %r7634)
  store i64 %r7635, ptr %t7636
  %r7637 = load i64, ptr %t7636
  %r7638 = load i64, ptr %t7636
  call void @free(i64 %r7638)
  store i64 0, ptr %t7623
  br label %L7626
L7626:
  %r7639 = load i64, ptr %t7559
  store i64 %r7639, ptr %t7640
  %r7641 = load i64, ptr %t7640
  %r7642 = load i64, ptr %t7640
  call void @free(i64 %r7642)
  %r7643 = load i64, ptr %t7604
  store i64 %r7643, ptr %t7644
  %r7645 = load i64, ptr %t7644
  ret i64 %r7645
}
define i64 @rt_task_cancel(i64 %a150) {
entry:
  %t7646 = alloca i64
  %t7648 = alloca i64
  %t7650 = alloca i64
  %t7651 = alloca i64
  %t7655 = alloca i64
  %t7657 = alloca i64
  %t7660 = alloca i64
  %t7662 = alloca i64
  %t7664 = alloca i64
  %t7667 = alloca i64
  %t7668 = alloca i64
  store i64 %a150, ptr %t7646
  %r7647 = call i64 @rt_lock()
  store i64 %r7647, ptr %t7648
  %r7649 = load i64, ptr %t7646
  store i64 %r7649, ptr %t7650
  store i64 24, ptr %t7651
  %r7652 = load i64, ptr %t7650
  %r7653 = load i64, ptr %t7651
  %r7654 = call i64 @rt_wadd(i64 %r7652, i64 %r7653, i64 7)
  store i64 %r7654, ptr %t7655
  %r7656 = load i64, ptr %t7655
  store i64 1, ptr %t7657
  %r7658 = load i64, ptr %t7657
  %r7659 = call i64 @rt_poke(i64 %r7656,i64 %r7658)
  store i64 %r7659, ptr %t7660
  %r7661 = call i64 @rt_unlock()
  store i64 %r7661, ptr %t7662
  %r7663 = load i64, ptr %t7646
  store i64 %r7663, ptr %t7664
  %r7665 = load i64, ptr %t7664
  %r7666 = call i64 @rt_task_join(i64 %r7665)
  store i64 %r7666, ptr %t7667
  store i64 0, ptr %t7668
  %r7669 = load i64, ptr %t7668
  ret i64 %r7669
}
define i64 @rt_task_cancelled() {
entry:
  %t7670 = alloca i64
  %t7673 = alloca i64
  %t7675 = alloca i64
  %t7677 = alloca i64
  %t7678 = alloca i64
  %t7683 = alloca i64
  %t7690 = alloca i64
  %t7686 = alloca i64
  %t7694 = alloca i64
  %t7696 = alloca i64
  %t7697 = alloca i64
  %t7701 = alloca i64
  %t7704 = alloca i64
  %t7706 = alloca i64
  %t7708 = alloca i64
  %t7710 = alloca i64
  %t7711 = alloca i64
  %t7716 = alloca i64
  %t7723 = alloca i64
  %t7719 = alloca i64
  %t7726 = alloca i64
  store i64 14, ptr %t7670
  %r7671 = load i64, ptr %t7670
  %r7672 = call i64 @rt_st(i64 %r7671)
  store i64 %r7672, ptr %t7673
  %r7674 = load i64, ptr %t7673
  store i64 %r7674, ptr %t7675
  %r7676 = load i64, ptr %t7675
  store i64 %r7676, ptr %t7677
  store i64 0, ptr %t7678
  %r7679 = load i64, ptr %t7677
  %r7680 = load i64, ptr %t7678
  %r7681 = icmp eq i64 %r7679, %r7680
  %r7682 = zext i1 %r7681 to i64
  store i64 %r7682, ptr %t7683
  %r7684 = load i64, ptr %t7683
  %r7685 = icmp ne i64 %r7684, 0
  store i64 zeroinitializer, ptr %t7686
  br i1 %r7685, label %L7687, label %L7689
L7687:
  store i64 0, ptr %t7690
  %r7691 = load i64, ptr %t7690
  ret i64 %r7691
L7692:
  store i64 0, ptr %t7686
  br label %L7689
L7689:
  %r7693 = call i64 @rt_lock()
  store i64 %r7693, ptr %t7694
  %r7695 = load i64, ptr %t7675
  store i64 %r7695, ptr %t7696
  store i64 24, ptr %t7697
  %r7698 = load i64, ptr %t7696
  %r7699 = load i64, ptr %t7697
  %r7700 = call i64 @rt_wadd(i64 %r7698, i64 %r7699, i64 7)
  store i64 %r7700, ptr %t7701
  %r7702 = load i64, ptr %t7701
  %r7703 = call i64 @rt_peek(i64 %r7702)
  store i64 %r7703, ptr %t7704
  %r7705 = load i64, ptr %t7704
  store i64 %r7705, ptr %t7706
  %r7707 = call i64 @rt_unlock()
  store i64 %r7707, ptr %t7708
  %r7709 = load i64, ptr %t7706
  store i64 %r7709, ptr %t7710
  store i64 0, ptr %t7711
  %r7712 = load i64, ptr %t7710
  %r7713 = load i64, ptr %t7711
  %r7714 = icmp ne i64 %r7712, %r7713
  %r7715 = zext i1 %r7714 to i64
  store i64 %r7715, ptr %t7716
  %r7717 = load i64, ptr %t7716
  %r7718 = icmp ne i64 %r7717, 0
  store i64 zeroinitializer, ptr %t7719
  br i1 %r7718, label %L7720, label %L7722
L7720:
  store i64 1, ptr %t7723
  %r7724 = load i64, ptr %t7723
  ret i64 %r7724
L7725:
  store i64 0, ptr %t7719
  br label %L7722
L7722:
  store i64 0, ptr %t7726
  %r7727 = load i64, ptr %t7726
  ret i64 %r7727
}
define i64 @rt_task_enter(i64 %a151) {
entry:
  %t7728 = alloca i64
  %t7729 = alloca i64
  %t7732 = alloca i64
  %t7735 = alloca i64
  %t7736 = alloca i64
  store i64 %a151, ptr %t7728
  store i64 14, ptr %t7729
  %r7730 = load i64, ptr %t7729
  %r7731 = load i64, ptr %t7728
  store i64 %r7731, ptr %t7732
  %r7733 = load i64, ptr %t7732
  %r7734 = call i64 @rt_set_st(i64 %r7730,i64 %r7733)
  store i64 %r7734, ptr %t7735
  store i64 0, ptr %t7736
  %r7737 = load i64, ptr %t7736
  ret i64 %r7737
}
define i64 @rt_task_cells(i64 %a152) {
entry:
  %t7738 = alloca i64
  %t7740 = alloca i64
  %t7741 = alloca i64
  %t7745 = alloca i64
  %t7748 = alloca i64
  store i64 %a152, ptr %t7738
  %r7739 = load i64, ptr %t7738
  store i64 %r7739, ptr %t7740
  store i64 8, ptr %t7741
  %r7742 = load i64, ptr %t7740
  %r7743 = load i64, ptr %t7741
  %r7744 = call i64 @rt_wadd(i64 %r7742, i64 %r7743, i64 7)
  store i64 %r7744, ptr %t7745
  %r7746 = load i64, ptr %t7745
  %r7747 = call i64 @rt_peek(i64 %r7746)
  store i64 %r7747, ptr %t7748
  %r7749 = load i64, ptr %t7748
  ret i64 %r7749
}
define i64 @rt_task_leave(i64 %a153,i64 %a154) {
entry:
  %t7750 = alloca i64
  %t7751 = alloca i64
  %t7753 = alloca i64
  %t7754 = alloca i64
  %t7758 = alloca i64
  %t7761 = alloca i64
  %t7764 = alloca i64
  %t7765 = alloca i64
  %t7768 = alloca i64
  %t7769 = alloca i64
  %t7774 = alloca i64
  %t7776 = alloca i64
  %t7781 = alloca i64
  %t7784 = alloca i64
  %t7785 = alloca i64
  %t7790 = alloca i64
  %t7792 = alloca i64
  %t7797 = alloca i64
  %t7800 = alloca i64
  %t7801 = alloca i64
  %t7806 = alloca i64
  %t7809 = alloca i64
  %t7814 = alloca i64
  %t7817 = alloca i64
  %t7818 = alloca i64
  %t7823 = alloca i64
  %t7833 = alloca i64
  %t7834 = alloca i64
  %t7837 = alloca i64
  %t7840 = alloca i64
  %t7842 = alloca i64
  %t7843 = alloca i64
  %t7846 = alloca i64
  %t7849 = alloca i64
  %t7851 = alloca i64
  %t7852 = alloca i64
  %t7855 = alloca i64
  %t7858 = alloca i64
  %t7859 = alloca i64
  %t7862 = alloca i64
  %t7828 = alloca i64
  %t7863 = alloca i64
  %t7866 = alloca i64
  %t7867 = alloca i64
  %t7872 = alloca i64
  %t7879 = alloca i64
  %t7882 = alloca i64
  %t7875 = alloca i64
  %t7885 = alloca i64
  %t7888 = alloca i64
  %t7889 = alloca i64
  %t7894 = alloca i64
  %t7901 = alloca i64
  %t7904 = alloca i64
  %t7897 = alloca i64
  %t7907 = alloca i64
  %t7909 = alloca i64
  %t7912 = alloca i64
  %t7913 = alloca i64
  %t7915 = alloca i64
  %t7918 = alloca i64
  %t7919 = alloca i64
  store i64 %a153, ptr %t7750
  store i64 %a154, ptr %t7751
  %r7752 = load i64, ptr %t7750
  store i64 %r7752, ptr %t7753
  store i64 16, ptr %t7754
  %r7755 = load i64, ptr %t7753
  %r7756 = load i64, ptr %t7754
  %r7757 = call i64 @rt_wadd(i64 %r7755, i64 %r7756, i64 7)
  store i64 %r7757, ptr %t7758
  %r7759 = load i64, ptr %t7758
  %r7760 = load i64, ptr %t7751
  store i64 %r7760, ptr %t7761
  %r7762 = load i64, ptr %t7761
  %r7763 = call i64 @rt_poke(i64 %r7759,i64 %r7762)
  store i64 %r7763, ptr %t7764
  store i64 3, ptr %t7765
  %r7766 = load i64, ptr %t7765
  %r7767 = call i64 @rt_shared(i64 %r7766)
  store i64 %r7767, ptr %t7768
  store i64 0, ptr %t7769
  %r7770 = load i64, ptr %t7768
  %r7771 = load i64, ptr %t7769
  %r7772 = icmp ne i64 %r7770, %r7771
  %r7773 = zext i1 %r7772 to i64
  store i64 %r7773, ptr %t7774
  %r7775 = load i64, ptr %t7774
  store i64 %r7775, ptr %t7776
  %r7777 = load i64, ptr %t7776
  %r7778 = icmp ne i64 %r7777, 0
  br i1 %r7778, label %L7779, label %L7780
L7779:
  store i64 4, ptr %t7781
  %r7782 = load i64, ptr %t7781
  %r7783 = call i64 @rt_st(i64 %r7782)
  store i64 %r7783, ptr %t7784
  store i64 0, ptr %t7785
  %r7786 = load i64, ptr %t7784
  %r7787 = load i64, ptr %t7785
  %r7788 = icmp ne i64 %r7786, %r7787
  %r7789 = zext i1 %r7788 to i64
  store i64 %r7789, ptr %t7790
  %r7791 = load i64, ptr %t7790
  store i64 %r7791, ptr %t7792
  %r7793 = load i64, ptr %t7792
  %r7794 = icmp ne i64 %r7793, 0
  br i1 %r7794, label %L7796, label %L7795
L7795:
  store i64 9, ptr %t7797
  %r7798 = load i64, ptr %t7797
  %r7799 = call i64 @rt_st(i64 %r7798)
  store i64 %r7799, ptr %t7800
  store i64 0, ptr %t7801
  %r7802 = load i64, ptr %t7800
  %r7803 = load i64, ptr %t7801
  %r7804 = icmp ne i64 %r7802, %r7803
  %r7805 = zext i1 %r7804 to i64
  store i64 %r7805, ptr %t7806
  %r7807 = load i64, ptr %t7806
  store i64 %r7807, ptr %t7792
  br label %L7796
L7796:
  %r7808 = load i64, ptr %t7792
  store i64 %r7808, ptr %t7809
  %r7810 = load i64, ptr %t7809
  %r7811 = icmp ne i64 %r7810, 0
  br i1 %r7811, label %L7813, label %L7812
L7812:
  store i64 10, ptr %t7814
  %r7815 = load i64, ptr %t7814
  %r7816 = call i64 @rt_st(i64 %r7815)
  store i64 %r7816, ptr %t7817
  store i64 0, ptr %t7818
  %r7819 = load i64, ptr %t7817
  %r7820 = load i64, ptr %t7818
  %r7821 = icmp ne i64 %r7819, %r7820
  %r7822 = zext i1 %r7821 to i64
  store i64 %r7822, ptr %t7823
  %r7824 = load i64, ptr %t7823
  store i64 %r7824, ptr %t7809
  br label %L7813
L7813:
  %r7825 = load i64, ptr %t7809
  store i64 %r7825, ptr %t7776
  br label %L7780
L7780:
  %r7826 = load i64, ptr %t7776
  %r7827 = icmp ne i64 %r7826, 0
  store i64 zeroinitializer, ptr %t7828
  br i1 %r7827, label %L7829, label %L7831
L7829:
  %r7832 = call i64 @rt_m_task_leak()
  store i64 %r7832, ptr %t7833
  store i64 4, ptr %t7834
  %r7835 = load i64, ptr %t7834
  %r7836 = call i64 @rt_st(i64 %r7835)
  store i64 %r7836, ptr %t7837
  %r7838 = load i64, ptr %t7837
  %r7839 = call i64 @rt_err_int(i64 %r7838)
  store i64 %r7839, ptr %t7840
  %r7841 = call i64 @rt_m_stats_b()
  store i64 %r7841, ptr %t7842
  store i64 9, ptr %t7843
  %r7844 = load i64, ptr %t7843
  %r7845 = call i64 @rt_st(i64 %r7844)
  store i64 %r7845, ptr %t7846
  %r7847 = load i64, ptr %t7846
  %r7848 = call i64 @rt_err_int(i64 %r7847)
  store i64 %r7848, ptr %t7849
  %r7850 = call i64 @rt_m_stats_c()
  store i64 %r7850, ptr %t7851
  store i64 10, ptr %t7852
  %r7853 = load i64, ptr %t7852
  %r7854 = call i64 @rt_st(i64 %r7853)
  store i64 %r7854, ptr %t7855
  %r7856 = load i64, ptr %t7855
  %r7857 = call i64 @rt_err_int(i64 %r7856)
  store i64 %r7857, ptr %t7858
  store i64 10, ptr %t7859
  %r7860 = load i64, ptr %t7859
  %r7861 = call i64 @rt_err(i64 %r7860)
  store i64 %r7861, ptr %t7862
  store i64 0, ptr %t7828
  br label %L7831
L7831:
  store i64 0, ptr %t7863
  %r7864 = load i64, ptr %t7863
  %r7865 = call i64 @rt_st(i64 %r7864)
  store i64 %r7865, ptr %t7866
  store i64 0, ptr %t7867
  %r7868 = load i64, ptr %t7866
  %r7869 = load i64, ptr %t7867
  %r7870 = icmp ne i64 %r7868, %r7869
  %r7871 = zext i1 %r7870 to i64
  store i64 %r7871, ptr %t7872
  %r7873 = load i64, ptr %t7872
  %r7874 = icmp ne i64 %r7873, 0
  store i64 zeroinitializer, ptr %t7875
  br i1 %r7874, label %L7876, label %L7878
L7876:
  store i64 0, ptr %t7879
  %r7880 = load i64, ptr %t7879
  %r7881 = call i64 @rt_st(i64 %r7880)
  store i64 %r7881, ptr %t7882
  %r7883 = load i64, ptr %t7882
  %r7884 = load i64, ptr %t7882
  call void @free(i64 %r7884)
  store i64 0, ptr %t7875
  br label %L7878
L7878:
  store i64 5, ptr %t7885
  %r7886 = load i64, ptr %t7885
  %r7887 = call i64 @rt_st(i64 %r7886)
  store i64 %r7887, ptr %t7888
  store i64 0, ptr %t7889
  %r7890 = load i64, ptr %t7888
  %r7891 = load i64, ptr %t7889
  %r7892 = icmp ne i64 %r7890, %r7891
  %r7893 = zext i1 %r7892 to i64
  store i64 %r7893, ptr %t7894
  %r7895 = load i64, ptr %t7894
  %r7896 = icmp ne i64 %r7895, 0
  store i64 zeroinitializer, ptr %t7897
  br i1 %r7896, label %L7898, label %L7900
L7898:
  store i64 5, ptr %t7901
  %r7902 = load i64, ptr %t7901
  %r7903 = call i64 @rt_st(i64 %r7902)
  store i64 %r7903, ptr %t7904
  %r7905 = load i64, ptr %t7904
  %r7906 = load i64, ptr %t7904
  call void @free(i64 %r7906)
  store i64 0, ptr %t7897
  br label %L7900
L7900:
  store i64 0, ptr %t7907
  %r7908 = load i64, ptr %t7907
  store i64 0, ptr %t7909
  %r7910 = load i64, ptr %t7909
  %r7911 = call i64 @rt_set_st(i64 %r7908,i64 %r7910)
  store i64 %r7911, ptr %t7912
  store i64 5, ptr %t7913
  %r7914 = load i64, ptr %t7913
  store i64 0, ptr %t7915
  %r7916 = load i64, ptr %t7915
  %r7917 = call i64 @rt_set_st(i64 %r7914,i64 %r7916)
  store i64 %r7917, ptr %t7918
  store i64 0, ptr %t7919
  %r7920 = load i64, ptr %t7919
  ret i64 %r7920
}
define i64 @rt_task_emit(i64 %a155,i64 %a156) {
entry:
  %t7921 = alloca i64
  %t7922 = alloca i64
  %t7924 = alloca i64
  %t7925 = alloca i64
  %t7929 = alloca i64
  %t7931 = alloca i64
  %t7933 = alloca i64
  %t7934 = alloca i64
  %t7939 = alloca i64
  %t7947 = alloca i64
  %t7949 = alloca i64
  %t7951 = alloca i64
  %t7942 = alloca i64
  %t7955 = alloca i64
  %t7958 = alloca i64
  %t7961 = alloca i64
  %t7963 = alloca i64
  %t7964 = alloca i64
  %t7968 = alloca i64
  %t7971 = alloca i64
  %t7974 = alloca i64
  %t7976 = alloca i64
  %t7977 = alloca i64
  %t7981 = alloca i64
  %t7983 = alloca i64
  %t7986 = alloca i64
  %t7988 = alloca i64
  %t7989 = alloca i64
  %t7992 = alloca i64
  %t7993 = alloca i64
  %t7998 = alloca i64
  %t8005 = alloca i64
  %t8008 = alloca i64
  %t8011 = alloca i64
  %t8012 = alloca i64
  %t8015 = alloca i64
  %t8016 = alloca i64
  %t8020 = alloca i64
  %t8023 = alloca i64
  %t8026 = alloca i64
  %t8001 = alloca i64
  %t8027 = alloca i64
  %t8030 = alloca i64
  %t8033 = alloca i64
  %t8035 = alloca i64
  %t8036 = alloca i64
  store i64 %a155, ptr %t7921
  store i64 %a156, ptr %t7922
  %r7923 = call i64 @rt_task_ready()
  store i64 %r7923, ptr %t7924
  store i64 24, ptr %t7925
  %r7926 = load i64, ptr %t7925
  %r7927 = load i64, ptr %t7925
  %r7928 = call i64 @malloc(i64 %r7927)
  store i64 %r7928, ptr %t7929
  %r7930 = load i64, ptr %t7929
  store i64 %r7930, ptr %t7931
  %r7932 = load i64, ptr %t7931
  store i64 %r7932, ptr %t7933
  store i64 0, ptr %t7934
  %r7935 = load i64, ptr %t7933
  %r7936 = load i64, ptr %t7934
  %r7937 = icmp eq i64 %r7935, %r7936
  %r7938 = zext i1 %r7937 to i64
  store i64 %r7938, ptr %t7939
  %r7940 = load i64, ptr %t7939
  %r7941 = icmp ne i64 %r7940, 0
  store i64 zeroinitializer, ptr %t7942
  br i1 %r7941, label %L7943, label %L7945
L7943:
  %r7946 = call i64 @rt_m_prefix()
  store i64 %r7946, ptr %t7947
  %r7948 = call i64 @rt_m_sig_alloc()
  store i64 %r7948, ptr %t7949
  %r7950 = call i64 @rt_task_fail()
  store i64 %r7950, ptr %t7951
  %r7952 = load i64, ptr %t7951
  ret i64 %r7952
L7953:
  store i64 0, ptr %t7942
  br label %L7945
L7945:
  %r7954 = load i64, ptr %t7931
  store i64 %r7954, ptr %t7955
  %r7956 = load i64, ptr %t7955
  %r7957 = load i64, ptr %t7921
  store i64 %r7957, ptr %t7958
  %r7959 = load i64, ptr %t7958
  %r7960 = call i64 @rt_poke(i64 %r7956,i64 %r7959)
  store i64 %r7960, ptr %t7961
  %r7962 = load i64, ptr %t7931
  store i64 %r7962, ptr %t7963
  store i64 8, ptr %t7964
  %r7965 = load i64, ptr %t7963
  %r7966 = load i64, ptr %t7964
  %r7967 = call i64 @rt_wadd(i64 %r7965, i64 %r7966, i64 7)
  store i64 %r7967, ptr %t7968
  %r7969 = load i64, ptr %t7968
  %r7970 = load i64, ptr %t7922
  store i64 %r7970, ptr %t7971
  %r7972 = load i64, ptr %t7971
  %r7973 = call i64 @rt_poke(i64 %r7969,i64 %r7972)
  store i64 %r7973, ptr %t7974
  %r7975 = load i64, ptr %t7931
  store i64 %r7975, ptr %t7976
  store i64 16, ptr %t7977
  %r7978 = load i64, ptr %t7976
  %r7979 = load i64, ptr %t7977
  %r7980 = call i64 @rt_wadd(i64 %r7978, i64 %r7979, i64 7)
  store i64 %r7980, ptr %t7981
  %r7982 = load i64, ptr %t7981
  store i64 0, ptr %t7983
  %r7984 = load i64, ptr %t7983
  %r7985 = call i64 @rt_poke(i64 %r7982,i64 %r7984)
  store i64 %r7985, ptr %t7986
  %r7987 = call i64 @rt_lock()
  store i64 %r7987, ptr %t7988
  store i64 1, ptr %t7989
  %r7990 = load i64, ptr %t7989
  %r7991 = call i64 @rt_shared(i64 %r7990)
  store i64 %r7991, ptr %t7992
  store i64 0, ptr %t7993
  %r7994 = load i64, ptr %t7992
  %r7995 = load i64, ptr %t7993
  %r7996 = icmp eq i64 %r7994, %r7995
  %r7997 = zext i1 %r7996 to i64
  store i64 %r7997, ptr %t7998
  %r7999 = load i64, ptr %t7998
  %r8000 = icmp ne i64 %r7999, 0
  store i64 zeroinitializer, ptr %t8001
  br i1 %r8000, label %L8002, label %L8003
L8002:
  store i64 0, ptr %t8005
  %r8006 = load i64, ptr %t8005
  %r8007 = load i64, ptr %t7931
  store i64 %r8007, ptr %t8008
  %r8009 = load i64, ptr %t8008
  %r8010 = call i64 @rt_set_shared(i64 %r8006,i64 %r8009)
  store i64 %r8010, ptr %t8011
  store i64 0, ptr %t8001
  br label %L8004
L8003:
  store i64 1, ptr %t8012
  %r8013 = load i64, ptr %t8012
  %r8014 = call i64 @rt_shared(i64 %r8013)
  store i64 %r8014, ptr %t8015
  store i64 16, ptr %t8016
  %r8017 = load i64, ptr %t8015
  %r8018 = load i64, ptr %t8016
  %r8019 = call i64 @rt_wadd(i64 %r8017, i64 %r8018, i64 7)
  store i64 %r8019, ptr %t8020
  %r8021 = load i64, ptr %t8020
  %r8022 = load i64, ptr %t7931
  store i64 %r8022, ptr %t8023
  %r8024 = load i64, ptr %t8023
  %r8025 = call i64 @rt_poke(i64 %r8021,i64 %r8024)
  store i64 %r8025, ptr %t8026
  store i64 0, ptr %t8001
  br label %L8004
L8004:
  store i64 1, ptr %t8027
  %r8028 = load i64, ptr %t8027
  %r8029 = load i64, ptr %t7931
  store i64 %r8029, ptr %t8030
  %r8031 = load i64, ptr %t8030
  %r8032 = call i64 @rt_set_shared(i64 %r8028,i64 %r8031)
  store i64 %r8032, ptr %t8033
  call void @tr_wake()
  %r8034 = call i64 @rt_unlock()
  store i64 %r8034, ptr %t8035
  store i64 0, ptr %t8036
  %r8037 = load i64, ptr %t8036
  ret i64 %r8037
}
define i64 @rt_task_listen(i64 %a157) {
entry:
  %t8038 = alloca i64
  %t8040 = alloca i64
  %t8042 = alloca i64
  %t8045 = alloca i64
  %t8047 = alloca i64
  %t8048 = alloca i64
  %t8051 = alloca i64
  %t8053 = alloca i64
  %t8058 = alloca i64
  %t8059 = alloca i64
  %t8064 = alloca i64
  %t8068 = alloca i64
  %t8071 = alloca i64
  %t8073 = alloca i64
  %t8078 = alloca i64
  %t8086 = alloca i64
  %t8087 = alloca i64
  %t8092 = alloca i64
  %t8099 = alloca i64
  %t8102 = alloca i64
  %t8103 = alloca i64
  %t8107 = alloca i64
  %t8110 = alloca i64
  %t8113 = alloca i64
  %t8115 = alloca i64
  %t8116 = alloca i64
  %t8120 = alloca i64
  %t8123 = alloca i64
  %t8124 = alloca i64
  %t8128 = alloca i64
  %t8131 = alloca i64
  %t8134 = alloca i64
  %t8095 = alloca i64
  %t8135 = alloca i64
  %t8138 = alloca i64
  %t8140 = alloca i64
  %t8145 = alloca i64
  %t8152 = alloca i64
  %t8155 = alloca i64
  %t8158 = alloca i64
  %t8148 = alloca i64
  %t8160 = alloca i64
  %t8161 = alloca i64
  %t8165 = alloca i64
  %t8168 = alloca i64
  %t8170 = alloca i64
  %t8172 = alloca i64
  %t8176 = alloca i64
  %t8178 = alloca i64
  %t8081 = alloca i64
  %t8182 = alloca i64
  %t8185 = alloca i64
  %t8186 = alloca i64
  %t8190 = alloca i64
  %t8193 = alloca i64
  %t8196 = alloca i64
  %t8198 = alloca i64
  %t8200 = alloca i64
  %t8201 = alloca i64
  %t8206 = alloca i64
  %t8214 = alloca i64
  %t8216 = alloca i64
  %t8218 = alloca i64
  %t8220 = alloca i64
  %t8209 = alloca i64
  store i64 %a157, ptr %t8038
  %r8039 = call i64 @rt_task_ready()
  store i64 %r8039, ptr %t8040
  %r8041 = call i64 @rt_lock()
  store i64 %r8041, ptr %t8042
  br label %L8043
L8043:
  store i64 0, ptr %t8045
  %r8046 = load i64, ptr %t8045
  store i64 %r8046, ptr %t8047
  store i64 0, ptr %t8048
  %r8049 = load i64, ptr %t8048
  %r8050 = call i64 @rt_shared(i64 %r8049)
  store i64 %r8050, ptr %t8051
  %r8052 = load i64, ptr %t8051
  store i64 %r8052, ptr %t8053
  br label %L8054
L8054:
  %r8057 = load i64, ptr %t8053
  store i64 %r8057, ptr %t8058
  store i64 0, ptr %t8059
  %r8060 = load i64, ptr %t8058
  %r8061 = load i64, ptr %t8059
  %r8062 = icmp ne i64 %r8060, %r8061
  %r8063 = zext i1 %r8062 to i64
  store i64 %r8063, ptr %t8064
  %r8065 = load i64, ptr %t8064
  %r8066 = icmp ne i64 %r8065, 0
  br i1 %r8066, label %L8055, label %L8056
L8055:
  %r8067 = load i64, ptr %t8053
  store i64 %r8067, ptr %t8068
  %r8069 = load i64, ptr %t8068
  %r8070 = call i64 @rt_peek(i64 %r8069)
  store i64 %r8070, ptr %t8071
  %r8072 = load i64, ptr %t8038
  store i64 %r8072, ptr %t8073
  %r8074 = load i64, ptr %t8071
  %r8075 = load i64, ptr %t8073
  %r8076 = icmp eq i64 %r8074, %r8075
  %r8077 = zext i1 %r8076 to i64
  store i64 %r8077, ptr %t8078
  %r8079 = load i64, ptr %t8078
  %r8080 = icmp ne i64 %r8079, 0
  store i64 zeroinitializer, ptr %t8081
  br i1 %r8080, label %L8082, label %L8084
L8082:
  %r8085 = load i64, ptr %t8047
  store i64 %r8085, ptr %t8086
  store i64 0, ptr %t8087
  %r8088 = load i64, ptr %t8086
  %r8089 = load i64, ptr %t8087
  %r8090 = icmp eq i64 %r8088, %r8089
  %r8091 = zext i1 %r8090 to i64
  store i64 %r8091, ptr %t8092
  %r8093 = load i64, ptr %t8092
  %r8094 = icmp ne i64 %r8093, 0
  store i64 zeroinitializer, ptr %t8095
  br i1 %r8094, label %L8096, label %L8097
L8096:
  store i64 0, ptr %t8099
  %r8100 = load i64, ptr %t8099
  %r8101 = load i64, ptr %t8053
  store i64 %r8101, ptr %t8102
  store i64 16, ptr %t8103
  %r8104 = load i64, ptr %t8102
  %r8105 = load i64, ptr %t8103
  %r8106 = call i64 @rt_wadd(i64 %r8104, i64 %r8105, i64 7)
  store i64 %r8106, ptr %t8107
  %r8108 = load i64, ptr %t8107
  %r8109 = call i64 @rt_peek(i64 %r8108)
  store i64 %r8109, ptr %t8110
  %r8111 = load i64, ptr %t8110
  %r8112 = call i64 @rt_set_shared(i64 %r8100,i64 %r8111)
  store i64 %r8112, ptr %t8113
  store i64 0, ptr %t8095
  br label %L8098
L8097:
  %r8114 = load i64, ptr %t8047
  store i64 %r8114, ptr %t8115
  store i64 16, ptr %t8116
  %r8117 = load i64, ptr %t8115
  %r8118 = load i64, ptr %t8116
  %r8119 = call i64 @rt_wadd(i64 %r8117, i64 %r8118, i64 7)
  store i64 %r8119, ptr %t8120
  %r8121 = load i64, ptr %t8120
  %r8122 = load i64, ptr %t8053
  store i64 %r8122, ptr %t8123
  store i64 16, ptr %t8124
  %r8125 = load i64, ptr %t8123
  %r8126 = load i64, ptr %t8124
  %r8127 = call i64 @rt_wadd(i64 %r8125, i64 %r8126, i64 7)
  store i64 %r8127, ptr %t8128
  %r8129 = load i64, ptr %t8128
  %r8130 = call i64 @rt_peek(i64 %r8129)
  store i64 %r8130, ptr %t8131
  %r8132 = load i64, ptr %t8131
  %r8133 = call i64 @rt_poke(i64 %r8121,i64 %r8132)
  store i64 %r8133, ptr %t8134
  store i64 0, ptr %t8095
  br label %L8098
L8098:
  store i64 1, ptr %t8135
  %r8136 = load i64, ptr %t8135
  %r8137 = call i64 @rt_shared(i64 %r8136)
  store i64 %r8137, ptr %t8138
  %r8139 = load i64, ptr %t8053
  store i64 %r8139, ptr %t8140
  %r8141 = load i64, ptr %t8138
  %r8142 = load i64, ptr %t8140
  %r8143 = icmp eq i64 %r8141, %r8142
  %r8144 = zext i1 %r8143 to i64
  store i64 %r8144, ptr %t8145
  %r8146 = load i64, ptr %t8145
  %r8147 = icmp ne i64 %r8146, 0
  store i64 zeroinitializer, ptr %t8148
  br i1 %r8147, label %L8149, label %L8151
L8149:
  store i64 1, ptr %t8152
  %r8153 = load i64, ptr %t8152
  %r8154 = load i64, ptr %t8047
  store i64 %r8154, ptr %t8155
  %r8156 = load i64, ptr %t8155
  %r8157 = call i64 @rt_set_shared(i64 %r8153,i64 %r8156)
  store i64 %r8157, ptr %t8158
  store i64 0, ptr %t8148
  br label %L8151
L8151:
  %r8159 = load i64, ptr %t8053
  store i64 %r8159, ptr %t8160
  store i64 8, ptr %t8161
  %r8162 = load i64, ptr %t8160
  %r8163 = load i64, ptr %t8161
  %r8164 = call i64 @rt_wadd(i64 %r8162, i64 %r8163, i64 7)
  store i64 %r8164, ptr %t8165
  %r8166 = load i64, ptr %t8165
  %r8167 = call i64 @rt_peek(i64 %r8166)
  store i64 %r8167, ptr %t8168
  %r8169 = load i64, ptr %t8168
  store i64 %r8169, ptr %t8170
  %r8171 = load i64, ptr %t8053
  store i64 %r8171, ptr %t8172
  %r8173 = load i64, ptr %t8172
  %r8174 = load i64, ptr %t8172
  call void @free(i64 %r8174)
  %r8175 = call i64 @rt_unlock()
  store i64 %r8175, ptr %t8176
  %r8177 = load i64, ptr %t8170
  store i64 %r8177, ptr %t8178
  %r8179 = load i64, ptr %t8178
  ret i64 %r8179
L8180:
  store i64 0, ptr %t8081
  br label %L8084
L8084:
  %r8181 = load i64, ptr %t8053
  store i64 %r8181, ptr %t8182
  %r8183 = load i64, ptr %t8182
  store i64 %r8183, ptr %t8047
  %r8184 = load i64, ptr %t8053
  store i64 %r8184, ptr %t8185
  store i64 16, ptr %t8186
  %r8187 = load i64, ptr %t8185
  %r8188 = load i64, ptr %t8186
  %r8189 = call i64 @rt_wadd(i64 %r8187, i64 %r8188, i64 7)
  store i64 %r8189, ptr %t8190
  %r8191 = load i64, ptr %t8190
  %r8192 = call i64 @rt_peek(i64 %r8191)
  store i64 %r8192, ptr %t8193
  %r8194 = load i64, ptr %t8193
  store i64 %r8194, ptr %t8053
  br label %L8054
L8056:
  %r8195 = call i64 @tr_wait()
  store i64 %r8195, ptr %t8196
  %r8197 = load i64, ptr %t8196
  store i64 %r8197, ptr %t8198
  %r8199 = load i64, ptr %t8198
  store i64 %r8199, ptr %t8200
  store i64 0, ptr %t8201
  %r8202 = load i64, ptr %t8200
  %r8203 = load i64, ptr %t8201
  %r8204 = icmp eq i64 %r8202, %r8203
  %r8205 = zext i1 %r8204 to i64
  store i64 %r8205, ptr %t8206
  %r8207 = load i64, ptr %t8206
  %r8208 = icmp ne i64 %r8207, 0
  store i64 zeroinitializer, ptr %t8209
  br i1 %r8208, label %L8210, label %L8212
L8210:
  %r8213 = call i64 @rt_unlock()
  store i64 %r8213, ptr %t8214
  %r8215 = call i64 @rt_m_prefix()
  store i64 %r8215, ptr %t8216
  %r8217 = call i64 @rt_m_sig_wait()
  store i64 %r8217, ptr %t8218
  %r8219 = call i64 @rt_task_fail()
  store i64 %r8219, ptr %t8220
  %r8221 = load i64, ptr %t8220
  ret i64 %r8221
L8222:
  store i64 0, ptr %t8209
  br label %L8212
L8212:
  br label %L8043
L8044:
  ret i64 0
}
@train_zero = private constant [1 x i64] zeroinitializer

