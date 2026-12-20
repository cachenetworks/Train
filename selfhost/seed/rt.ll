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
  store i64 114, ptr %t1166
  %r1167 = load i64, ptr %t1166
  %r1168 = call i64 @rt_err(i64 %r1167)
  store i64 %r1168, ptr %t1169
  store i64 97, ptr %t1170
  %r1171 = load i64, ptr %t1170
  %r1172 = call i64 @rt_err(i64 %r1171)
  store i64 %r1172, ptr %t1173
  store i64 110, ptr %t1174
  %r1175 = load i64, ptr %t1174
  %r1176 = call i64 @rt_err(i64 %r1175)
  store i64 %r1176, ptr %t1177
  store i64 103, ptr %t1178
  %r1179 = load i64, ptr %t1178
  %r1180 = call i64 @rt_err(i64 %r1179)
  store i64 %r1180, ptr %t1181
  store i64 101, ptr %t1182
  %r1183 = load i64, ptr %t1182
  %r1184 = call i64 @rt_err(i64 %r1183)
  store i64 %r1184, ptr %t1185
  ret i64 0
}
define i64 @rt_m_utf8() {
entry:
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
  store i64 105, ptr %t1186
  %r1187 = load i64, ptr %t1186
  %r1188 = call i64 @rt_err(i64 %r1187)
  store i64 %r1188, ptr %t1189
  store i64 110, ptr %t1190
  %r1191 = load i64, ptr %t1190
  %r1192 = call i64 @rt_err(i64 %r1191)
  store i64 %r1192, ptr %t1193
  store i64 118, ptr %t1194
  %r1195 = load i64, ptr %t1194
  %r1196 = call i64 @rt_err(i64 %r1195)
  store i64 %r1196, ptr %t1197
  store i64 97, ptr %t1198
  %r1199 = load i64, ptr %t1198
  %r1200 = call i64 @rt_err(i64 %r1199)
  store i64 %r1200, ptr %t1201
  store i64 108, ptr %t1202
  %r1203 = load i64, ptr %t1202
  %r1204 = call i64 @rt_err(i64 %r1203)
  store i64 %r1204, ptr %t1205
  store i64 105, ptr %t1206
  %r1207 = load i64, ptr %t1206
  %r1208 = call i64 @rt_err(i64 %r1207)
  store i64 %r1208, ptr %t1209
  store i64 100, ptr %t1210
  %r1211 = load i64, ptr %t1210
  %r1212 = call i64 @rt_err(i64 %r1211)
  store i64 %r1212, ptr %t1213
  store i64 32, ptr %t1214
  %r1215 = load i64, ptr %t1214
  %r1216 = call i64 @rt_err(i64 %r1215)
  store i64 %r1216, ptr %t1217
  store i64 85, ptr %t1218
  %r1219 = load i64, ptr %t1218
  %r1220 = call i64 @rt_err(i64 %r1219)
  store i64 %r1220, ptr %t1221
  store i64 84, ptr %t1222
  %r1223 = load i64, ptr %t1222
  %r1224 = call i64 @rt_err(i64 %r1223)
  store i64 %r1224, ptr %t1225
  store i64 70, ptr %t1226
  %r1227 = load i64, ptr %t1226
  %r1228 = call i64 @rt_err(i64 %r1227)
  store i64 %r1228, ptr %t1229
  store i64 45, ptr %t1230
  %r1231 = load i64, ptr %t1230
  %r1232 = call i64 @rt_err(i64 %r1231)
  store i64 %r1232, ptr %t1233
  store i64 56, ptr %t1234
  %r1235 = load i64, ptr %t1234
  %r1236 = call i64 @rt_err(i64 %r1235)
  store i64 %r1236, ptr %t1237
  store i64 32, ptr %t1238
  %r1239 = load i64, ptr %t1238
  %r1240 = call i64 @rt_err(i64 %r1239)
  store i64 %r1240, ptr %t1241
  store i64 98, ptr %t1242
  %r1243 = load i64, ptr %t1242
  %r1244 = call i64 @rt_err(i64 %r1243)
  store i64 %r1244, ptr %t1245
  store i64 111, ptr %t1246
  %r1247 = load i64, ptr %t1246
  %r1248 = call i64 @rt_err(i64 %r1247)
  store i64 %r1248, ptr %t1249
  store i64 117, ptr %t1250
  %r1251 = load i64, ptr %t1250
  %r1252 = call i64 @rt_err(i64 %r1251)
  store i64 %r1252, ptr %t1253
  store i64 110, ptr %t1254
  %r1255 = load i64, ptr %t1254
  %r1256 = call i64 @rt_err(i64 %r1255)
  store i64 %r1256, ptr %t1257
  store i64 100, ptr %t1258
  %r1259 = load i64, ptr %t1258
  %r1260 = call i64 @rt_err(i64 %r1259)
  store i64 %r1260, ptr %t1261
  store i64 97, ptr %t1262
  %r1263 = load i64, ptr %t1262
  %r1264 = call i64 @rt_err(i64 %r1263)
  store i64 %r1264, ptr %t1265
  store i64 114, ptr %t1266
  %r1267 = load i64, ptr %t1266
  %r1268 = call i64 @rt_err(i64 %r1267)
  store i64 %r1268, ptr %t1269
  store i64 121, ptr %t1270
  %r1271 = load i64, ptr %t1270
  %r1272 = call i64 @rt_err(i64 %r1271)
  store i64 %r1272, ptr %t1273
  ret i64 0
}
define i64 @rt_m_prefix() {
entry:
  %t1274 = alloca i64
  %t1277 = alloca i64
  %t1278 = alloca i64
  %t1283 = alloca i64
  %t1290 = alloca i64
  %t1292 = alloca i64
  %t1295 = alloca i64
  %t1286 = alloca i64
  %t1297 = alloca i64
  store i64 15, ptr %t1274
  %r1275 = load i64, ptr %t1274
  %r1276 = call i64 @rt_st(i64 %r1275)
  store i64 %r1276, ptr %t1277
  store i64 0, ptr %t1278
  %r1279 = load i64, ptr %t1277
  %r1280 = load i64, ptr %t1278
  %r1281 = icmp eq i64 %r1279, %r1280
  %r1282 = zext i1 %r1281 to i64
  store i64 %r1282, ptr %t1283
  %r1284 = load i64, ptr %t1283
  %r1285 = icmp ne i64 %r1284, 0
  store i64 zeroinitializer, ptr %t1286
  br i1 %r1285, label %L1287, label %L1289
L1287:
  store i64 15, ptr %t1290
  %r1291 = load i64, ptr %t1290
  store i64 1, ptr %t1292
  %r1293 = load i64, ptr %t1292
  %r1294 = call i64 @rt_set_st(i64 %r1291,i64 %r1293)
  store i64 %r1294, ptr %t1295
  call void @tr_panic_enter()
  store i64 0, ptr %t1286
  br label %L1289
L1289:
  %r1296 = call i64 @rt_m_prefix_text()
  store i64 %r1296, ptr %t1297
  ret i64 0
}
define i64 @rt_m_prefix_text() {
entry:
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
  store i64 116, ptr %t1298
  %r1299 = load i64, ptr %t1298
  %r1300 = call i64 @rt_err(i64 %r1299)
  store i64 %r1300, ptr %t1301
  store i64 114, ptr %t1302
  %r1303 = load i64, ptr %t1302
  %r1304 = call i64 @rt_err(i64 %r1303)
  store i64 %r1304, ptr %t1305
  store i64 97, ptr %t1306
  %r1307 = load i64, ptr %t1306
  %r1308 = call i64 @rt_err(i64 %r1307)
  store i64 %r1308, ptr %t1309
  store i64 105, ptr %t1310
  %r1311 = load i64, ptr %t1310
  %r1312 = call i64 @rt_err(i64 %r1311)
  store i64 %r1312, ptr %t1313
  store i64 110, ptr %t1314
  %r1315 = load i64, ptr %t1314
  %r1316 = call i64 @rt_err(i64 %r1315)
  store i64 %r1316, ptr %t1317
  store i64 58, ptr %t1318
  %r1319 = load i64, ptr %t1318
  %r1320 = call i64 @rt_err(i64 %r1319)
  store i64 %r1320, ptr %t1321
  store i64 32, ptr %t1322
  %r1323 = load i64, ptr %t1322
  %r1324 = call i64 @rt_err(i64 %r1323)
  store i64 %r1324, ptr %t1325
  store i64 112, ptr %t1326
  %r1327 = load i64, ptr %t1326
  %r1328 = call i64 @rt_err(i64 %r1327)
  store i64 %r1328, ptr %t1329
  store i64 97, ptr %t1330
  %r1331 = load i64, ptr %t1330
  %r1332 = call i64 @rt_err(i64 %r1331)
  store i64 %r1332, ptr %t1333
  store i64 110, ptr %t1334
  %r1335 = load i64, ptr %t1334
  %r1336 = call i64 @rt_err(i64 %r1335)
  store i64 %r1336, ptr %t1337
  store i64 105, ptr %t1338
  %r1339 = load i64, ptr %t1338
  %r1340 = call i64 @rt_err(i64 %r1339)
  store i64 %r1340, ptr %t1341
  store i64 99, ptr %t1342
  %r1343 = load i64, ptr %t1342
  %r1344 = call i64 @rt_err(i64 %r1343)
  store i64 %r1344, ptr %t1345
  store i64 58, ptr %t1346
  %r1347 = load i64, ptr %t1346
  %r1348 = call i64 @rt_err(i64 %r1347)
  store i64 %r1348, ptr %t1349
  store i64 32, ptr %t1350
  %r1351 = load i64, ptr %t1350
  %r1352 = call i64 @rt_err(i64 %r1351)
  store i64 %r1352, ptr %t1353
  ret i64 0
}
define i64 @rt_m_stats_a() {
entry:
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
  store i64 116, ptr %t1354
  %r1355 = load i64, ptr %t1354
  %r1356 = call i64 @rt_err(i64 %r1355)
  store i64 %r1356, ptr %t1357
  store i64 114, ptr %t1358
  %r1359 = load i64, ptr %t1358
  %r1360 = call i64 @rt_err(i64 %r1359)
  store i64 %r1360, ptr %t1361
  store i64 97, ptr %t1362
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
  store i64 45, ptr %t1374
  %r1375 = load i64, ptr %t1374
  %r1376 = call i64 @rt_err(i64 %r1375)
  store i64 %r1376, ptr %t1377
  store i64 115, ptr %t1378
  %r1379 = load i64, ptr %t1378
  %r1380 = call i64 @rt_err(i64 %r1379)
  store i64 %r1380, ptr %t1381
  store i64 116, ptr %t1382
  %r1383 = load i64, ptr %t1382
  %r1384 = call i64 @rt_err(i64 %r1383)
  store i64 %r1384, ptr %t1385
  store i64 97, ptr %t1386
  %r1387 = load i64, ptr %t1386
  %r1388 = call i64 @rt_err(i64 %r1387)
  store i64 %r1388, ptr %t1389
  store i64 116, ptr %t1390
  %r1391 = load i64, ptr %t1390
  %r1392 = call i64 @rt_err(i64 %r1391)
  store i64 %r1392, ptr %t1393
  store i64 115, ptr %t1394
  %r1395 = load i64, ptr %t1394
  %r1396 = call i64 @rt_err(i64 %r1395)
  store i64 %r1396, ptr %t1397
  store i64 58, ptr %t1398
  %r1399 = load i64, ptr %t1398
  %r1400 = call i64 @rt_err(i64 %r1399)
  store i64 %r1400, ptr %t1401
  store i64 32, ptr %t1402
  %r1403 = load i64, ptr %t1402
  %r1404 = call i64 @rt_err(i64 %r1403)
  store i64 %r1404, ptr %t1405
  store i64 108, ptr %t1406
  %r1407 = load i64, ptr %t1406
  %r1408 = call i64 @rt_err(i64 %r1407)
  store i64 %r1408, ptr %t1409
  store i64 105, ptr %t1410
  %r1411 = load i64, ptr %t1410
  %r1412 = call i64 @rt_err(i64 %r1411)
  store i64 %r1412, ptr %t1413
  store i64 118, ptr %t1414
  %r1415 = load i64, ptr %t1414
  %r1416 = call i64 @rt_err(i64 %r1415)
  store i64 %r1416, ptr %t1417
  store i64 101, ptr %t1418
  %r1419 = load i64, ptr %t1418
  %r1420 = call i64 @rt_err(i64 %r1419)
  store i64 %r1420, ptr %t1421
  store i64 32, ptr %t1422
  %r1423 = load i64, ptr %t1422
  %r1424 = call i64 @rt_err(i64 %r1423)
  store i64 %r1424, ptr %t1425
  store i64 115, ptr %t1426
  %r1427 = load i64, ptr %t1426
  %r1428 = call i64 @rt_err(i64 %r1427)
  store i64 %r1428, ptr %t1429
  store i64 116, ptr %t1430
  %r1431 = load i64, ptr %t1430
  %r1432 = call i64 @rt_err(i64 %r1431)
  store i64 %r1432, ptr %t1433
  store i64 114, ptr %t1434
  %r1435 = load i64, ptr %t1434
  %r1436 = call i64 @rt_err(i64 %r1435)
  store i64 %r1436, ptr %t1437
  store i64 105, ptr %t1438
  %r1439 = load i64, ptr %t1438
  %r1440 = call i64 @rt_err(i64 %r1439)
  store i64 %r1440, ptr %t1441
  store i64 110, ptr %t1442
  %r1443 = load i64, ptr %t1442
  %r1444 = call i64 @rt_err(i64 %r1443)
  store i64 %r1444, ptr %t1445
  store i64 103, ptr %t1446
  %r1447 = load i64, ptr %t1446
  %r1448 = call i64 @rt_err(i64 %r1447)
  store i64 %r1448, ptr %t1449
  store i64 115, ptr %t1450
  %r1451 = load i64, ptr %t1450
  %r1452 = call i64 @rt_err(i64 %r1451)
  store i64 %r1452, ptr %t1453
  store i64 61, ptr %t1454
  %r1455 = load i64, ptr %t1454
  %r1456 = call i64 @rt_err(i64 %r1455)
  store i64 %r1456, ptr %t1457
  ret i64 0
}
define i64 @rt_m_stats_b() {
entry:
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
  store i64 32, ptr %t1458
  %r1459 = load i64, ptr %t1458
  %r1460 = call i64 @rt_err(i64 %r1459)
  store i64 %r1460, ptr %t1461
  store i64 118, ptr %t1462
  %r1463 = load i64, ptr %t1462
  %r1464 = call i64 @rt_err(i64 %r1463)
  store i64 %r1464, ptr %t1465
  store i64 101, ptr %t1466
  %r1467 = load i64, ptr %t1466
  %r1468 = call i64 @rt_err(i64 %r1467)
  store i64 %r1468, ptr %t1469
  store i64 99, ptr %t1470
  %r1471 = load i64, ptr %t1470
  %r1472 = call i64 @rt_err(i64 %r1471)
  store i64 %r1472, ptr %t1473
  store i64 115, ptr %t1474
  %r1475 = load i64, ptr %t1474
  %r1476 = call i64 @rt_err(i64 %r1475)
  store i64 %r1476, ptr %t1477
  store i64 61, ptr %t1478
  %r1479 = load i64, ptr %t1478
  %r1480 = call i64 @rt_err(i64 %r1479)
  store i64 %r1480, ptr %t1481
  ret i64 0
}
define i64 @rt_m_stats_c() {
entry:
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
  %t1502 = alloca i64
  %t1505 = alloca i64
  %t1506 = alloca i64
  %t1509 = alloca i64
  store i64 32, ptr %t1482
  %r1483 = load i64, ptr %t1482
  %r1484 = call i64 @rt_err(i64 %r1483)
  store i64 %r1484, ptr %t1485
  store i64 98, ptr %t1486
  %r1487 = load i64, ptr %t1486
  %r1488 = call i64 @rt_err(i64 %r1487)
  store i64 %r1488, ptr %t1489
  store i64 111, ptr %t1490
  %r1491 = load i64, ptr %t1490
  %r1492 = call i64 @rt_err(i64 %r1491)
  store i64 %r1492, ptr %t1493
  store i64 120, ptr %t1494
  %r1495 = load i64, ptr %t1494
  %r1496 = call i64 @rt_err(i64 %r1495)
  store i64 %r1496, ptr %t1497
  store i64 101, ptr %t1498
  %r1499 = load i64, ptr %t1498
  %r1500 = call i64 @rt_err(i64 %r1499)
  store i64 %r1500, ptr %t1501
  store i64 115, ptr %t1502
  %r1503 = load i64, ptr %t1502
  %r1504 = call i64 @rt_err(i64 %r1503)
  store i64 %r1504, ptr %t1505
  store i64 61, ptr %t1506
  %r1507 = load i64, ptr %t1506
  %r1508 = call i64 @rt_err(i64 %r1507)
  store i64 %r1508, ptr %t1509
  ret i64 0
}
define i64 @rt_m_stats_d() {
entry:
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
  store i64 32, ptr %t1510
  %r1511 = load i64, ptr %t1510
  %r1512 = call i64 @rt_err(i64 %r1511)
  store i64 %r1512, ptr %t1513
  store i64 104, ptr %t1514
  %r1515 = load i64, ptr %t1514
  %r1516 = call i64 @rt_err(i64 %r1515)
  store i64 %r1516, ptr %t1517
  store i64 105, ptr %t1518
  %r1519 = load i64, ptr %t1518
  %r1520 = call i64 @rt_err(i64 %r1519)
  store i64 %r1520, ptr %t1521
  store i64 103, ptr %t1522
  %r1523 = load i64, ptr %t1522
  %r1524 = call i64 @rt_err(i64 %r1523)
  store i64 %r1524, ptr %t1525
  store i64 104, ptr %t1526
  %r1527 = load i64, ptr %t1526
  %r1528 = call i64 @rt_err(i64 %r1527)
  store i64 %r1528, ptr %t1529
  store i64 32, ptr %t1530
  %r1531 = load i64, ptr %t1530
  %r1532 = call i64 @rt_err(i64 %r1531)
  store i64 %r1532, ptr %t1533
  store i64 115, ptr %t1534
  %r1535 = load i64, ptr %t1534
  %r1536 = call i64 @rt_err(i64 %r1535)
  store i64 %r1536, ptr %t1537
  store i64 116, ptr %t1538
  %r1539 = load i64, ptr %t1538
  %r1540 = call i64 @rt_err(i64 %r1539)
  store i64 %r1540, ptr %t1541
  store i64 114, ptr %t1542
  %r1543 = load i64, ptr %t1542
  %r1544 = call i64 @rt_err(i64 %r1543)
  store i64 %r1544, ptr %t1545
  store i64 105, ptr %t1546
  %r1547 = load i64, ptr %t1546
  %r1548 = call i64 @rt_err(i64 %r1547)
  store i64 %r1548, ptr %t1549
  store i64 110, ptr %t1550
  %r1551 = load i64, ptr %t1550
  %r1552 = call i64 @rt_err(i64 %r1551)
  store i64 %r1552, ptr %t1553
  store i64 103, ptr %t1554
  %r1555 = load i64, ptr %t1554
  %r1556 = call i64 @rt_err(i64 %r1555)
  store i64 %r1556, ptr %t1557
  store i64 115, ptr %t1558
  %r1559 = load i64, ptr %t1558
  %r1560 = call i64 @rt_err(i64 %r1559)
  store i64 %r1560, ptr %t1561
  store i64 61, ptr %t1562
  %r1563 = load i64, ptr %t1562
  %r1564 = call i64 @rt_err(i64 %r1563)
  store i64 %r1564, ptr %t1565
  ret i64 0
}
define i64 @rt_err_cstr(i64 %a52) {
entry:
  %t1566 = alloca i64
  %t1568 = alloca i64
  %t1570 = alloca i64
  %t1574 = alloca i64
  %t1577 = alloca i64
  %t1579 = alloca i64
  %t1581 = alloca i64
  %t1582 = alloca i64
  %t1587 = alloca i64
  %t1590 = alloca i64
  %t1596 = alloca i64
  %t1599 = alloca i64
  %t1600 = alloca i64
  %t1604 = alloca i64
  store i64 %a52, ptr %t1566
  %r1567 = load i64, ptr %t1566
  store i64 %r1567, ptr %t1568
  %r1569 = load i64, ptr %t1568
  store i64 %r1569, ptr %t1570
  br label %L1571
L1571:
  %r1573 = load i64, ptr %t1570
  store i64 %r1573, ptr %t1574
  %r1575 = load i64, ptr %t1574
  %r1576 = call i64 @rt_peek8(i64 %r1575)
  store i64 %r1576, ptr %t1577
  %r1578 = load i64, ptr %t1577
  store i64 %r1578, ptr %t1579
  %r1580 = load i64, ptr %t1579
  store i64 %r1580, ptr %t1581
  store i64 0, ptr %t1582
  %r1583 = load i64, ptr %t1581
  %r1584 = load i64, ptr %t1582
  %r1585 = icmp eq i64 %r1583, %r1584
  %r1586 = zext i1 %r1585 to i64
  store i64 %r1586, ptr %t1587
  %r1588 = load i64, ptr %t1587
  %r1589 = icmp ne i64 %r1588, 0
  store i64 zeroinitializer, ptr %t1590
  br i1 %r1589, label %L1591, label %L1593
L1591:
  br label %L1572
L1594:
  store i64 0, ptr %t1590
  br label %L1593
L1593:
  %r1595 = load i64, ptr %t1579
  store i64 %r1595, ptr %t1596
  %r1597 = load i64, ptr %t1596
  %r1598 = call i64 @rt_err(i64 %r1597)
  store i64 %r1598, ptr %t1599
  store i64 1, ptr %t1600
  %r1601 = load i64, ptr %t1570
  %r1602 = load i64, ptr %t1600
  %r1603 = call i64 @rt_wadd(i64 %r1601, i64 %r1602, i64 7)
  store i64 %r1603, ptr %t1604
  %r1605 = load i64, ptr %t1604
  store i64 %r1605, ptr %t1570
  br label %L1571
L1572:
  ret i64 0
}
define i64 @rt_err_int(i64 %a53) {
entry:
  %t1606 = alloca i64
  %t1608 = alloca i64
  %t1609 = alloca i64
  %t1614 = alloca i64
  %t1621 = alloca i64
  %t1624 = alloca i64
  %t1626 = alloca i64
  %t1627 = alloca i64
  %t1632 = alloca i64
  %t1640 = alloca i64
  %t1641 = alloca i64
  %t1645 = alloca i64
  %t1648 = alloca i64
  %t1635 = alloca i64
  %t1649 = alloca i64
  %t1651 = alloca i64
  %t1652 = alloca i64
  %t1656 = alloca i64
  %t1660 = alloca i64
  %t1663 = alloca i64
  %t1617 = alloca i64
  %t1666 = alloca i64
  %t1667 = alloca i64
  %t1672 = alloca i64
  %t1680 = alloca i64
  %t1681 = alloca i64
  %t1685 = alloca i64
  %t1688 = alloca i64
  %t1675 = alloca i64
  %t1689 = alloca i64
  %t1691 = alloca i64
  %t1692 = alloca i64
  %t1696 = alloca i64
  %t1700 = alloca i64
  %t1703 = alloca i64
  store i64 %a53, ptr %t1606
  %r1607 = load i64, ptr %t1606
  store i64 %r1607, ptr %t1608
  store i64 0, ptr %t1609
  %r1610 = load i64, ptr %t1608
  %r1611 = load i64, ptr %t1609
  %r1612 = icmp slt i64 %r1610, %r1611
  %r1613 = zext i1 %r1612 to i64
  store i64 %r1613, ptr %t1614
  %r1615 = load i64, ptr %t1614
  %r1616 = icmp ne i64 %r1615, 0
  store i64 zeroinitializer, ptr %t1617
  br i1 %r1616, label %L1618, label %L1620
L1618:
  store i64 45, ptr %t1621
  %r1622 = load i64, ptr %t1621
  %r1623 = call i64 @rt_err(i64 %r1622)
  store i64 %r1623, ptr %t1624
  %r1625 = load i64, ptr %t1606
  store i64 %r1625, ptr %t1626
  store i64 -10, ptr %t1627
  %r1628 = load i64, ptr %t1626
  %r1629 = load i64, ptr %t1627
  %r1630 = icmp sle i64 %r1628, %r1629
  %r1631 = zext i1 %r1630 to i64
  store i64 %r1631, ptr %t1632
  %r1633 = load i64, ptr %t1632
  %r1634 = icmp ne i64 %r1633, 0
  store i64 zeroinitializer, ptr %t1635
  br i1 %r1634, label %L1636, label %L1638
L1636:
  %r1639 = load i64, ptr %t1606
  store i64 %r1639, ptr %t1640
  store i64 10, ptr %t1641
  %r1642 = load i64, ptr %t1640
  %r1643 = load i64, ptr %t1641
  %r1644 = call i64 @rt_wquotient(i64 %r1642, i64 %r1643, i64 7)
  store i64 %r1644, ptr %t1645
  %r1646 = load i64, ptr %t1645
  %r1647 = call i64 @rt_err_digits_neg(i64 %r1646)
  store i64 %r1647, ptr %t1648
  store i64 0, ptr %t1635
  br label %L1638
L1638:
  store i64 48, ptr %t1649
  %r1650 = load i64, ptr %t1606
  store i64 %r1650, ptr %t1651
  store i64 10, ptr %t1652
  %r1653 = load i64, ptr %t1651
  %r1654 = load i64, ptr %t1652
  %r1655 = call i64 @rt_wremainder(i64 %r1653, i64 %r1654, i64 7)
  store i64 %r1655, ptr %t1656
  %r1657 = load i64, ptr %t1649
  %r1658 = load i64, ptr %t1656
  %r1659 = call i64 @rt_wsub(i64 %r1657, i64 %r1658, i64 7)
  store i64 %r1659, ptr %t1660
  %r1661 = load i64, ptr %t1660
  %r1662 = call i64 @rt_err(i64 %r1661)
  store i64 %r1662, ptr %t1663
  ret i64 0
L1664:
  store i64 0, ptr %t1617
  br label %L1620
L1620:
  %r1665 = load i64, ptr %t1606
  store i64 %r1665, ptr %t1666
  store i64 10, ptr %t1667
  %r1668 = load i64, ptr %t1666
  %r1669 = load i64, ptr %t1667
  %r1670 = icmp sge i64 %r1668, %r1669
  %r1671 = zext i1 %r1670 to i64
  store i64 %r1671, ptr %t1672
  %r1673 = load i64, ptr %t1672
  %r1674 = icmp ne i64 %r1673, 0
  store i64 zeroinitializer, ptr %t1675
  br i1 %r1674, label %L1676, label %L1678
L1676:
  %r1679 = load i64, ptr %t1606
  store i64 %r1679, ptr %t1680
  store i64 10, ptr %t1681
  %r1682 = load i64, ptr %t1680
  %r1683 = load i64, ptr %t1681
  %r1684 = call i64 @rt_wquotient(i64 %r1682, i64 %r1683, i64 7)
  store i64 %r1684, ptr %t1685
  %r1686 = load i64, ptr %t1685
  %r1687 = call i64 @rt_err_int(i64 %r1686)
  store i64 %r1687, ptr %t1688
  store i64 0, ptr %t1675
  br label %L1678
L1678:
  store i64 48, ptr %t1689
  %r1690 = load i64, ptr %t1606
  store i64 %r1690, ptr %t1691
  store i64 10, ptr %t1692
  %r1693 = load i64, ptr %t1691
  %r1694 = load i64, ptr %t1692
  %r1695 = call i64 @rt_wremainder(i64 %r1693, i64 %r1694, i64 7)
  store i64 %r1695, ptr %t1696
  %r1697 = load i64, ptr %t1689
  %r1698 = load i64, ptr %t1696
  %r1699 = call i64 @rt_wadd(i64 %r1697, i64 %r1698, i64 7)
  store i64 %r1699, ptr %t1700
  %r1701 = load i64, ptr %t1700
  %r1702 = call i64 @rt_err(i64 %r1701)
  store i64 %r1702, ptr %t1703
  ret i64 0
}
define i64 @rt_err_digits_neg(i64 %a54) {
entry:
  %t1704 = alloca i64
  %t1706 = alloca i64
  %t1707 = alloca i64
  %t1712 = alloca i64
  %t1720 = alloca i64
  %t1721 = alloca i64
  %t1725 = alloca i64
  %t1728 = alloca i64
  %t1715 = alloca i64
  %t1729 = alloca i64
  %t1731 = alloca i64
  %t1732 = alloca i64
  %t1736 = alloca i64
  %t1740 = alloca i64
  %t1743 = alloca i64
  store i64 %a54, ptr %t1704
  %r1705 = load i64, ptr %t1704
  store i64 %r1705, ptr %t1706
  store i64 -10, ptr %t1707
  %r1708 = load i64, ptr %t1706
  %r1709 = load i64, ptr %t1707
  %r1710 = icmp sle i64 %r1708, %r1709
  %r1711 = zext i1 %r1710 to i64
  store i64 %r1711, ptr %t1712
  %r1713 = load i64, ptr %t1712
  %r1714 = icmp ne i64 %r1713, 0
  store i64 zeroinitializer, ptr %t1715
  br i1 %r1714, label %L1716, label %L1718
L1716:
  %r1719 = load i64, ptr %t1704
  store i64 %r1719, ptr %t1720
  store i64 10, ptr %t1721
  %r1722 = load i64, ptr %t1720
  %r1723 = load i64, ptr %t1721
  %r1724 = call i64 @rt_wquotient(i64 %r1722, i64 %r1723, i64 7)
  store i64 %r1724, ptr %t1725
  %r1726 = load i64, ptr %t1725
  %r1727 = call i64 @rt_err_digits_neg(i64 %r1726)
  store i64 %r1727, ptr %t1728
  store i64 0, ptr %t1715
  br label %L1718
L1718:
  store i64 48, ptr %t1729
  %r1730 = load i64, ptr %t1704
  store i64 %r1730, ptr %t1731
  store i64 10, ptr %t1732
  %r1733 = load i64, ptr %t1731
  %r1734 = load i64, ptr %t1732
  %r1735 = call i64 @rt_wremainder(i64 %r1733, i64 %r1734, i64 7)
  store i64 %r1735, ptr %t1736
  %r1737 = load i64, ptr %t1729
  %r1738 = load i64, ptr %t1736
  %r1739 = call i64 @rt_wsub(i64 %r1737, i64 %r1738, i64 7)
  store i64 %r1739, ptr %t1740
  %r1741 = load i64, ptr %t1740
  %r1742 = call i64 @rt_err(i64 %r1741)
  store i64 %r1742, ptr %t1743
  ret i64 0
}
define i64 @rt_die() {
entry:
  %t1744 = alloca i64
  %t1747 = alloca i64
  %t1748 = alloca i64
  %t1751 = alloca i64
  %t1752 = alloca i64
  store i64 10, ptr %t1744
  %r1745 = load i64, ptr %t1744
  %r1746 = call i64 @rt_err(i64 %r1745)
  store i64 %r1746, ptr %t1747
  store i64 101, ptr %t1748
  %r1749 = load i64, ptr %t1748
  %r1750 = call i64 @rt_quit(i64 %r1749)
  store i64 %r1750, ptr %t1751
  store i64 0, ptr %t1752
  %r1753 = load i64, ptr %t1752
  ret i64 %r1753
}
define i64 @rt_panic_train(i64 %a55) {
entry:
  %t1754 = alloca i64
  %t1756 = alloca i64
  %t1758 = alloca i64
  %t1761 = alloca i64
  %t1763 = alloca i64
  store i64 %a55, ptr %t1754
  %r1755 = call i64 @rt_m_prefix()
  store i64 %r1755, ptr %t1756
  %r1757 = load i64, ptr %t1754
  store i64 %r1757, ptr %t1758
  %r1759 = load i64, ptr %t1758
  %r1760 = call i64 @rt_err_cstr(i64 %r1759)
  store i64 %r1760, ptr %t1761
  %r1762 = call i64 @rt_die()
  store i64 %r1762, ptr %t1763
  %r1764 = load i64, ptr %t1763
  ret i64 %r1764
}
define i64 @rt_demand(i64 %a56,i64 %a57) {
entry:
  %t1765 = alloca i64
  %t1766 = alloca i64
  %t1768 = alloca i64
  %t1769 = alloca i64
  %t1774 = alloca i64
  %t1781 = alloca i64
  %t1777 = alloca i64
  %t1785 = alloca i64
  %t1788 = alloca i64
  store i64 %a56, ptr %t1765
  store i64 %a57, ptr %t1766
  %r1767 = load i64, ptr %t1765
  store i64 %r1767, ptr %t1768
  store i64 0, ptr %t1769
  %r1770 = load i64, ptr %t1768
  %r1771 = load i64, ptr %t1769
  %r1772 = icmp ne i64 %r1770, %r1771
  %r1773 = zext i1 %r1772 to i64
  store i64 %r1773, ptr %t1774
  %r1775 = load i64, ptr %t1774
  %r1776 = icmp ne i64 %r1775, 0
  store i64 zeroinitializer, ptr %t1777
  br i1 %r1776, label %L1778, label %L1780
L1778:
  store i64 0, ptr %t1781
  %r1782 = load i64, ptr %t1781
  ret i64 %r1782
L1783:
  store i64 0, ptr %t1777
  br label %L1780
L1780:
  %r1784 = load i64, ptr %t1766
  store i64 %r1784, ptr %t1785
  %r1786 = load i64, ptr %t1785
  %r1787 = call i64 @rt_panic_train(i64 %r1786)
  store i64 %r1787, ptr %t1788
  %r1789 = load i64, ptr %t1788
  ret i64 %r1789
}
define i64 @rt_sv_fail() {
entry:
  %t1791 = alloca i64
  %t1793 = alloca i64
  %t1795 = alloca i64
  %r1790 = call i64 @rt_m_prefix()
  store i64 %r1790, ptr %t1791
  %r1792 = call i64 @rt_m_alloc()
  store i64 %r1792, ptr %t1793
  %r1794 = call i64 @rt_die()
  store i64 %r1794, ptr %t1795
  %r1796 = load i64, ptr %t1795
  ret i64 %r1796
}
define i64 @rt_max_word() {
entry:
  %t1797 = alloca i64
  store i64 9223372036854775807, ptr %t1797
  %r1798 = load i64, ptr %t1797
  ret i64 %r1798
}
define i64 @rt_grown_cap(i64 %a58,i64 %a59,i64 %a60) {
entry:
  %t1799 = alloca i64
  %t1800 = alloca i64
  %t1801 = alloca i64
  %t1803 = alloca i64
  %t1805 = alloca i64
  %t1807 = alloca i64
  %t1809 = alloca i64
  %t1814 = alloca i64
  %t1822 = alloca i64
  %t1817 = alloca i64
  %t1828 = alloca i64
  %t1830 = alloca i64
  %t1835 = alloca i64
  %t1839 = alloca i64
  %t1841 = alloca i64
  %t1842 = alloca i64
  %t1846 = alloca i64
  %t1851 = alloca i64
  %t1859 = alloca i64
  %t1854 = alloca i64
  %t1860 = alloca i64
  %t1864 = alloca i64
  %t1867 = alloca i64
  store i64 %a58, ptr %t1799
  store i64 %a59, ptr %t1800
  store i64 %a60, ptr %t1801
  %r1802 = load i64, ptr %t1799
  store i64 %r1802, ptr %t1803
  %r1804 = load i64, ptr %t1803
  store i64 %r1804, ptr %t1805
  %r1806 = load i64, ptr %t1805
  store i64 %r1806, ptr %t1807
  %r1808 = load i64, ptr %t1801
  store i64 %r1808, ptr %t1809
  %r1810 = load i64, ptr %t1807
  %r1811 = load i64, ptr %t1809
  %r1812 = icmp slt i64 %r1810, %r1811
  %r1813 = zext i1 %r1812 to i64
  store i64 %r1813, ptr %t1814
  %r1815 = load i64, ptr %t1814
  %r1816 = icmp ne i64 %r1815, 0
  store i64 zeroinitializer, ptr %t1817
  br i1 %r1816, label %L1818, label %L1820
L1818:
  %r1821 = load i64, ptr %t1801
  store i64 %r1821, ptr %t1822
  %r1823 = load i64, ptr %t1822
  store i64 %r1823, ptr %t1805
  store i64 0, ptr %t1817
  br label %L1820
L1820:
  br label %L1824
L1824:
  %r1827 = load i64, ptr %t1805
  store i64 %r1827, ptr %t1828
  %r1829 = load i64, ptr %t1800
  store i64 %r1829, ptr %t1830
  %r1831 = load i64, ptr %t1828
  %r1832 = load i64, ptr %t1830
  %r1833 = icmp slt i64 %r1831, %r1832
  %r1834 = zext i1 %r1833 to i64
  store i64 %r1834, ptr %t1835
  %r1836 = load i64, ptr %t1835
  %r1837 = icmp ne i64 %r1836, 0
  br i1 %r1837, label %L1825, label %L1826
L1825:
  %r1838 = load i64, ptr %t1805
  store i64 %r1838, ptr %t1839
  %r1840 = call i64 @rt_max_word()
  store i64 %r1840, ptr %t1841
  store i64 2, ptr %t1842
  %r1843 = load i64, ptr %t1841
  %r1844 = load i64, ptr %t1842
  %r1845 = call i64 @rt_wquotient(i64 %r1843, i64 %r1844, i64 7)
  store i64 %r1845, ptr %t1846
  %r1847 = load i64, ptr %t1839
  %r1848 = load i64, ptr %t1846
  %r1849 = icmp sgt i64 %r1847, %r1848
  %r1850 = zext i1 %r1849 to i64
  store i64 %r1850, ptr %t1851
  %r1852 = load i64, ptr %t1851
  %r1853 = icmp ne i64 %r1852, 0
  store i64 zeroinitializer, ptr %t1854
  br i1 %r1853, label %L1855, label %L1857
L1855:
  %r1858 = call i64 @rt_sv_fail()
  store i64 %r1858, ptr %t1859
  store i64 0, ptr %t1854
  br label %L1857
L1857:
  store i64 2, ptr %t1860
  %r1861 = load i64, ptr %t1805
  %r1862 = load i64, ptr %t1860
  %r1863 = call i64 @rt_wmul(i64 %r1861, i64 %r1862, i64 7)
  store i64 %r1863, ptr %t1864
  %r1865 = load i64, ptr %t1864
  store i64 %r1865, ptr %t1805
  br label %L1824
L1826:
  %r1866 = load i64, ptr %t1805
  store i64 %r1866, ptr %t1867
  %r1868 = load i64, ptr %t1867
  ret i64 %r1868
}
define i64 @rt_resize(i64 %a61,i64 %a62) {
entry:
  %t1869 = alloca i64
  %t1870 = alloca i64
  %t1872 = alloca i64
  %t1875 = alloca i64
  %t1880 = alloca i64
  %t1882 = alloca i64
  %t1884 = alloca i64
  %t1885 = alloca i64
  %t1890 = alloca i64
  %t1898 = alloca i64
  %t1893 = alloca i64
  %t1900 = alloca i64
  store i64 %a61, ptr %t1869
  store i64 %a62, ptr %t1870
  %r1871 = load i64, ptr %t1869
  store i64 %r1871, ptr %t1872
  %r1873 = load i64, ptr %t1872
  %r1874 = load i64, ptr %t1870
  store i64 %r1874, ptr %t1875
  %r1876 = load i64, ptr %t1875
  %r1877 = load i64, ptr %t1872
  %r1878 = load i64, ptr %t1875
  %r1879 = call i64 @realloc(i64 %r1877, i64 %r1878)
  store i64 %r1879, ptr %t1880
  %r1881 = load i64, ptr %t1880
  store i64 %r1881, ptr %t1882
  %r1883 = load i64, ptr %t1882
  store i64 %r1883, ptr %t1884
  store i64 0, ptr %t1885
  %r1886 = load i64, ptr %t1884
  %r1887 = load i64, ptr %t1885
  %r1888 = icmp eq i64 %r1886, %r1887
  %r1889 = zext i1 %r1888 to i64
  store i64 %r1889, ptr %t1890
  %r1891 = load i64, ptr %t1890
  %r1892 = icmp ne i64 %r1891, 0
  store i64 zeroinitializer, ptr %t1893
  br i1 %r1892, label %L1894, label %L1896
L1894:
  %r1897 = call i64 @rt_sv_fail()
  store i64 %r1897, ptr %t1898
  store i64 0, ptr %t1893
  br label %L1896
L1896:
  %r1899 = load i64, ptr %t1882
  store i64 %r1899, ptr %t1900
  %r1901 = load i64, ptr %t1900
  ret i64 %r1901
}
define i64 @rt_s_slot(i64 %a63) {
entry:
  %t1902 = alloca i64
  %t1903 = alloca i64
  %t1906 = alloca i64
  %t1908 = alloca i64
  %t1909 = alloca i64
  %t1913 = alloca i64
  %t1917 = alloca i64
  store i64 %a63, ptr %t1902
  store i64 0, ptr %t1903
  %r1904 = load i64, ptr %t1903
  %r1905 = call i64 @rt_st(i64 %r1904)
  store i64 %r1905, ptr %t1906
  %r1907 = load i64, ptr %t1902
  store i64 %r1907, ptr %t1908
  store i64 24, ptr %t1909
  %r1910 = load i64, ptr %t1908
  %r1911 = load i64, ptr %t1909
  %r1912 = call i64 @rt_wmul(i64 %r1910, i64 %r1911, i64 7)
  store i64 %r1912, ptr %t1913
  %r1914 = load i64, ptr %t1906
  %r1915 = load i64, ptr %t1913
  %r1916 = call i64 @rt_wadd(i64 %r1914, i64 %r1915, i64 7)
  store i64 %r1916, ptr %t1917
  %r1918 = load i64, ptr %t1917
  ret i64 %r1918
}
define i64 @rt_sv_handle() {
entry:
  %t1919 = alloca i64
  %t1921 = alloca i64
  %t1924 = alloca i64
  %t1925 = alloca i64
  %t1929 = alloca i64
  %t1932 = alloca i64
  %t1933 = alloca i64
  %t1936 = alloca i64
  %t1937 = alloca i64
  %t1941 = alloca i64
  %t1943 = alloca i64
  %t1945 = alloca i64
  %t1946 = alloca i64
  %t1951 = alloca i64
  %t1959 = alloca i64
  %t1962 = alloca i64
  %t1964 = alloca i64
  %t1965 = alloca i64
  %t1968 = alloca i64
  %t1971 = alloca i64
  %t1972 = alloca i64
  %t1976 = alloca i64
  %t1979 = alloca i64
  %t1981 = alloca i64
  %t1983 = alloca i64
  %t1986 = alloca i64
  %t1988 = alloca i64
  %t1989 = alloca i64
  %t1993 = alloca i64
  %t1995 = alloca i64
  %t1998 = alloca i64
  %t2000 = alloca i64
  %t2001 = alloca i64
  %t2005 = alloca i64
  %t2007 = alloca i64
  %t2010 = alloca i64
  %t2012 = alloca i64
  %t1954 = alloca i64
  %t2015 = alloca i64
  %t2018 = alloca i64
  %t2019 = alloca i64
  %t2022 = alloca i64
  %t2027 = alloca i64
  %t2034 = alloca i64
  %t2037 = alloca i64
  %t2038 = alloca i64
  %t2042 = alloca i64
  %t2044 = alloca i64
  %t2045 = alloca i64
  %t2048 = alloca i64
  %t2049 = alloca i64
  %t2054 = alloca i64
  %t2061 = alloca i64
  %t2057 = alloca i64
  %t2064 = alloca i64
  %t2066 = alloca i64
  %t2067 = alloca i64
  %t2071 = alloca i64
  %t2076 = alloca i64
  %t2084 = alloca i64
  %t2079 = alloca i64
  %t2085 = alloca i64
  %t2087 = alloca i64
  %t2090 = alloca i64
  %t2093 = alloca i64
  %t2094 = alloca i64
  %t2098 = alloca i64
  %t2101 = alloca i64
  %t2104 = alloca i64
  %t2105 = alloca i64
  %t2108 = alloca i64
  %t2111 = alloca i64
  %t2030 = alloca i64
  %t2112 = alloca i64
  %t2115 = alloca i64
  %t2117 = alloca i64
  %t2119 = alloca i64
  %t2122 = alloca i64
  %t2124 = alloca i64
  %t2126 = alloca i64
  %t2128 = alloca i64
  %t2131 = alloca i64
  %t2133 = alloca i64
  %t2134 = alloca i64
  %t2138 = alloca i64
  %t2140 = alloca i64
  %t2143 = alloca i64
  %t2145 = alloca i64
  %t2146 = alloca i64
  %t2150 = alloca i64
  %t2152 = alloca i64
  %t2155 = alloca i64
  %t2156 = alloca i64
  %t2159 = alloca i64
  %t2160 = alloca i64
  %t2164 = alloca i64
  %t2167 = alloca i64
  %t2169 = alloca i64
  store i64 4, ptr %t1919
  %r1920 = load i64, ptr %t1919
  store i64 4, ptr %t1921
  %r1922 = load i64, ptr %t1921
  %r1923 = call i64 @rt_st(i64 %r1922)
  store i64 %r1923, ptr %t1924
  store i64 1, ptr %t1925
  %r1926 = load i64, ptr %t1924
  %r1927 = load i64, ptr %t1925
  %r1928 = call i64 @rt_wadd(i64 %r1926, i64 %r1927, i64 7)
  store i64 %r1928, ptr %t1929
  %r1930 = load i64, ptr %t1929
  %r1931 = call i64 @rt_set_st(i64 %r1920,i64 %r1930)
  store i64 %r1931, ptr %t1932
  store i64 3, ptr %t1933
  %r1934 = load i64, ptr %t1933
  %r1935 = call i64 @rt_st(i64 %r1934)
  store i64 %r1935, ptr %t1936
  store i64 1, ptr %t1937
  %r1938 = load i64, ptr %t1936
  %r1939 = load i64, ptr %t1937
  %r1940 = call i64 @rt_wsub(i64 %r1938, i64 %r1939, i64 7)
  store i64 %r1940, ptr %t1941
  %r1942 = load i64, ptr %t1941
  store i64 %r1942, ptr %t1943
  %r1944 = load i64, ptr %t1943
  store i64 %r1944, ptr %t1945
  store i64 0, ptr %t1946
  %r1947 = load i64, ptr %t1945
  %r1948 = load i64, ptr %t1946
  %r1949 = icmp sge i64 %r1947, %r1948
  %r1950 = zext i1 %r1949 to i64
  store i64 %r1950, ptr %t1951
  %r1952 = load i64, ptr %t1951
  %r1953 = icmp ne i64 %r1952, 0
  store i64 zeroinitializer, ptr %t1954
  br i1 %r1953, label %L1955, label %L1957
L1955:
  %r1958 = load i64, ptr %t1943
  store i64 %r1958, ptr %t1959
  %r1960 = load i64, ptr %t1959
  %r1961 = call i64 @rt_s_slot(i64 %r1960)
  store i64 %r1961, ptr %t1962
  %r1963 = load i64, ptr %t1962
  store i64 %r1963, ptr %t1964
  store i64 3, ptr %t1965
  %r1966 = load i64, ptr %t1965
  %r1967 = load i64, ptr %t1964
  store i64 %r1967, ptr %t1968
  %r1969 = load i64, ptr %t1968
  %r1970 = call i64 @rt_peek(i64 %r1969)
  store i64 %r1970, ptr %t1971
  store i64 1, ptr %t1972
  %r1973 = load i64, ptr %t1971
  %r1974 = load i64, ptr %t1972
  %r1975 = call i64 @rt_wadd(i64 %r1973, i64 %r1974, i64 7)
  store i64 %r1975, ptr %t1976
  %r1977 = load i64, ptr %t1976
  %r1978 = call i64 @rt_set_st(i64 %r1966,i64 %r1977)
  store i64 %r1978, ptr %t1979
  %r1980 = load i64, ptr %t1964
  store i64 %r1980, ptr %t1981
  %r1982 = load i64, ptr %t1981
  store i64 0, ptr %t1983
  %r1984 = load i64, ptr %t1983
  %r1985 = call i64 @rt_poke(i64 %r1982,i64 %r1984)
  store i64 %r1985, ptr %t1986
  %r1987 = load i64, ptr %t1964
  store i64 %r1987, ptr %t1988
  store i64 8, ptr %t1989
  %r1990 = load i64, ptr %t1988
  %r1991 = load i64, ptr %t1989
  %r1992 = call i64 @rt_wadd(i64 %r1990, i64 %r1991, i64 7)
  store i64 %r1992, ptr %t1993
  %r1994 = load i64, ptr %t1993
  store i64 0, ptr %t1995
  %r1996 = load i64, ptr %t1995
  %r1997 = call i64 @rt_poke(i64 %r1994,i64 %r1996)
  store i64 %r1997, ptr %t1998
  %r1999 = load i64, ptr %t1964
  store i64 %r1999, ptr %t2000
  store i64 16, ptr %t2001
  %r2002 = load i64, ptr %t2000
  %r2003 = load i64, ptr %t2001
  %r2004 = call i64 @rt_wadd(i64 %r2002, i64 %r2003, i64 7)
  store i64 %r2004, ptr %t2005
  %r2006 = load i64, ptr %t2005
  store i64 0, ptr %t2007
  %r2008 = load i64, ptr %t2007
  %r2009 = call i64 @rt_poke(i64 %r2006,i64 %r2008)
  store i64 %r2009, ptr %t2010
  %r2011 = load i64, ptr %t1943
  store i64 %r2011, ptr %t2012
  %r2013 = load i64, ptr %t2012
  ret i64 %r2013
L2014:
  store i64 0, ptr %t1954
  br label %L1957
L1957:
  store i64 1, ptr %t2015
  %r2016 = load i64, ptr %t2015
  %r2017 = call i64 @rt_st(i64 %r2016)
  store i64 %r2017, ptr %t2018
  store i64 2, ptr %t2019
  %r2020 = load i64, ptr %t2019
  %r2021 = call i64 @rt_st(i64 %r2020)
  store i64 %r2021, ptr %t2022
  %r2023 = load i64, ptr %t2018
  %r2024 = load i64, ptr %t2022
  %r2025 = icmp eq i64 %r2023, %r2024
  %r2026 = zext i1 %r2025 to i64
  store i64 %r2026, ptr %t2027
  %r2028 = load i64, ptr %t2027
  %r2029 = icmp ne i64 %r2028, 0
  store i64 zeroinitializer, ptr %t2030
  br i1 %r2029, label %L2031, label %L2033
L2031:
  store i64 2, ptr %t2034
  %r2035 = load i64, ptr %t2034
  %r2036 = call i64 @rt_st(i64 %r2035)
  store i64 %r2036, ptr %t2037
  store i64 2, ptr %t2038
  %r2039 = load i64, ptr %t2037
  %r2040 = load i64, ptr %t2038
  %r2041 = call i64 @rt_wmul(i64 %r2039, i64 %r2040, i64 7)
  store i64 %r2041, ptr %t2042
  %r2043 = load i64, ptr %t2042
  store i64 %r2043, ptr %t2044
  store i64 2, ptr %t2045
  %r2046 = load i64, ptr %t2045
  %r2047 = call i64 @rt_st(i64 %r2046)
  store i64 %r2047, ptr %t2048
  store i64 16, ptr %t2049
  %r2050 = load i64, ptr %t2048
  %r2051 = load i64, ptr %t2049
  %r2052 = icmp slt i64 %r2050, %r2051
  %r2053 = zext i1 %r2052 to i64
  store i64 %r2053, ptr %t2054
  %r2055 = load i64, ptr %t2054
  %r2056 = icmp ne i64 %r2055, 0
  store i64 zeroinitializer, ptr %t2057
  br i1 %r2056, label %L2058, label %L2060
L2058:
  store i64 16, ptr %t2061
  %r2062 = load i64, ptr %t2061
  store i64 %r2062, ptr %t2044
  store i64 0, ptr %t2057
  br label %L2060
L2060:
  %r2063 = load i64, ptr %t2044
  store i64 %r2063, ptr %t2064
  %r2065 = call i64 @rt_max_word()
  store i64 %r2065, ptr %t2066
  store i64 24, ptr %t2067
  %r2068 = load i64, ptr %t2066
  %r2069 = load i64, ptr %t2067
  %r2070 = call i64 @rt_wquotient(i64 %r2068, i64 %r2069, i64 7)
  store i64 %r2070, ptr %t2071
  %r2072 = load i64, ptr %t2064
  %r2073 = load i64, ptr %t2071
  %r2074 = icmp sgt i64 %r2072, %r2073
  %r2075 = zext i1 %r2074 to i64
  store i64 %r2075, ptr %t2076
  %r2077 = load i64, ptr %t2076
  %r2078 = icmp ne i64 %r2077, 0
  store i64 zeroinitializer, ptr %t2079
  br i1 %r2078, label %L2080, label %L2082
L2080:
  %r2083 = call i64 @rt_sv_fail()
  store i64 %r2083, ptr %t2084
  store i64 0, ptr %t2079
  br label %L2082
L2082:
  store i64 0, ptr %t2085
  %r2086 = load i64, ptr %t2085
  store i64 0, ptr %t2087
  %r2088 = load i64, ptr %t2087
  %r2089 = call i64 @rt_st(i64 %r2088)
  store i64 %r2089, ptr %t2090
  %r2091 = load i64, ptr %t2090
  %r2092 = load i64, ptr %t2044
  store i64 %r2092, ptr %t2093
  store i64 24, ptr %t2094
  %r2095 = load i64, ptr %t2093
  %r2096 = load i64, ptr %t2094
  %r2097 = call i64 @rt_wmul(i64 %r2095, i64 %r2096, i64 7)
  store i64 %r2097, ptr %t2098
  %r2099 = load i64, ptr %t2098
  %r2100 = call i64 @rt_resize(i64 %r2091,i64 %r2099)
  store i64 %r2100, ptr %t2101
  %r2102 = load i64, ptr %t2101
  %r2103 = call i64 @rt_set_st(i64 %r2086,i64 %r2102)
  store i64 %r2103, ptr %t2104
  store i64 2, ptr %t2105
  %r2106 = load i64, ptr %t2105
  %r2107 = load i64, ptr %t2044
  store i64 %r2107, ptr %t2108
  %r2109 = load i64, ptr %t2108
  %r2110 = call i64 @rt_set_st(i64 %r2106,i64 %r2109)
  store i64 %r2110, ptr %t2111
  store i64 0, ptr %t2030
  br label %L2033
L2033:
  store i64 1, ptr %t2112
  %r2113 = load i64, ptr %t2112
  %r2114 = call i64 @rt_st(i64 %r2113)
  store i64 %r2114, ptr %t2115
  %r2116 = load i64, ptr %t2115
  store i64 %r2116, ptr %t2117
  %r2118 = load i64, ptr %t2117
  store i64 %r2118, ptr %t2119
  %r2120 = load i64, ptr %t2119
  %r2121 = call i64 @rt_s_slot(i64 %r2120)
  store i64 %r2121, ptr %t2122
  %r2123 = load i64, ptr %t2122
  store i64 %r2123, ptr %t2124
  %r2125 = load i64, ptr %t2124
  store i64 %r2125, ptr %t2126
  %r2127 = load i64, ptr %t2126
  store i64 0, ptr %t2128
  %r2129 = load i64, ptr %t2128
  %r2130 = call i64 @rt_poke(i64 %r2127,i64 %r2129)
  store i64 %r2130, ptr %t2131
  %r2132 = load i64, ptr %t2124
  store i64 %r2132, ptr %t2133
  store i64 8, ptr %t2134
  %r2135 = load i64, ptr %t2133
  %r2136 = load i64, ptr %t2134
  %r2137 = call i64 @rt_wadd(i64 %r2135, i64 %r2136, i64 7)
  store i64 %r2137, ptr %t2138
  %r2139 = load i64, ptr %t2138
  store i64 0, ptr %t2140
  %r2141 = load i64, ptr %t2140
  %r2142 = call i64 @rt_poke(i64 %r2139,i64 %r2141)
  store i64 %r2142, ptr %t2143
  %r2144 = load i64, ptr %t2124
  store i64 %r2144, ptr %t2145
  store i64 16, ptr %t2146
  %r2147 = load i64, ptr %t2145
  %r2148 = load i64, ptr %t2146
  %r2149 = call i64 @rt_wadd(i64 %r2147, i64 %r2148, i64 7)
  store i64 %r2149, ptr %t2150
  %r2151 = load i64, ptr %t2150
  store i64 0, ptr %t2152
  %r2153 = load i64, ptr %t2152
  %r2154 = call i64 @rt_poke(i64 %r2151,i64 %r2153)
  store i64 %r2154, ptr %t2155
  store i64 1, ptr %t2156
  %r2157 = load i64, ptr %t2156
  %r2158 = load i64, ptr %t2117
  store i64 %r2158, ptr %t2159
  store i64 1, ptr %t2160
  %r2161 = load i64, ptr %t2159
  %r2162 = load i64, ptr %t2160
  %r2163 = call i64 @rt_wadd(i64 %r2161, i64 %r2162, i64 7)
  store i64 %r2163, ptr %t2164
  %r2165 = load i64, ptr %t2164
  %r2166 = call i64 @rt_set_st(i64 %r2157,i64 %r2165)
  store i64 %r2166, ptr %t2167
  %r2168 = load i64, ptr %t2117
  store i64 %r2168, ptr %t2169
  %r2170 = load i64, ptr %t2169
  ret i64 %r2170
}
define i64 @rt_sv_obj(i64 %a64) {
entry:
  %t2171 = alloca i64
  %t2173 = alloca i64
  %t2174 = alloca i64
  %t2179 = alloca i64
  %t2181 = alloca i64
  %t2187 = alloca i64
  %t2188 = alloca i64
  %t2191 = alloca i64
  %t2196 = alloca i64
  %t2205 = alloca i64
  %t2207 = alloca i64
  %t2209 = alloca i64
  %t2200 = alloca i64
  %t2211 = alloca i64
  %t2214 = alloca i64
  %t2216 = alloca i64
  %t2218 = alloca i64
  %t2219 = alloca i64
  %t2223 = alloca i64
  %t2226 = alloca i64
  %t2227 = alloca i64
  %t2232 = alloca i64
  %t2240 = alloca i64
  %t2242 = alloca i64
  %t2244 = alloca i64
  %t2235 = alloca i64
  %t2246 = alloca i64
  store i64 %a64, ptr %t2171
  %r2172 = load i64, ptr %t2171
  store i64 %r2172, ptr %t2173
  store i64 0, ptr %t2174
  %r2175 = load i64, ptr %t2173
  %r2176 = load i64, ptr %t2174
  %r2177 = icmp slt i64 %r2175, %r2176
  %r2178 = zext i1 %r2177 to i64
  store i64 %r2178, ptr %t2179
  %r2180 = load i64, ptr %t2179
  store i64 %r2180, ptr %t2181
  %r2182 = load i64, ptr %t2181
  %r2183 = icmp ne i64 %r2182, 0
  br i1 %r2183, label %L2185, label %L2184
L2184:
  %r2186 = load i64, ptr %t2171
  store i64 %r2186, ptr %t2187
  store i64 1, ptr %t2188
  %r2189 = load i64, ptr %t2188
  %r2190 = call i64 @rt_st(i64 %r2189)
  store i64 %r2190, ptr %t2191
  %r2192 = load i64, ptr %t2187
  %r2193 = load i64, ptr %t2191
  %r2194 = icmp sge i64 %r2192, %r2193
  %r2195 = zext i1 %r2194 to i64
  store i64 %r2195, ptr %t2196
  %r2197 = load i64, ptr %t2196
  store i64 %r2197, ptr %t2181
  br label %L2185
L2185:
  %r2198 = load i64, ptr %t2181
  %r2199 = icmp ne i64 %r2198, 0
  store i64 zeroinitializer, ptr %t2200
  br i1 %r2199, label %L2201, label %L2203
L2201:
  %r2204 = call i64 @rt_m_prefix()
  store i64 %r2204, ptr %t2205
  %r2206 = call i64 @rt_m_str_range()
  store i64 %r2206, ptr %t2207
  %r2208 = call i64 @rt_die()
  store i64 %r2208, ptr %t2209
  store i64 0, ptr %t2200
  br label %L2203
L2203:
  %r2210 = load i64, ptr %t2171
  store i64 %r2210, ptr %t2211
  %r2212 = load i64, ptr %t2211
  %r2213 = call i64 @rt_s_slot(i64 %r2212)
  store i64 %r2213, ptr %t2214
  %r2215 = load i64, ptr %t2214
  store i64 %r2215, ptr %t2216
  %r2217 = load i64, ptr %t2216
  store i64 %r2217, ptr %t2218
  store i64 8, ptr %t2219
  %r2220 = load i64, ptr %t2218
  %r2221 = load i64, ptr %t2219
  %r2222 = call i64 @rt_wadd(i64 %r2220, i64 %r2221, i64 7)
  store i64 %r2222, ptr %t2223
  %r2224 = load i64, ptr %t2223
  %r2225 = call i64 @rt_peek(i64 %r2224)
  store i64 %r2225, ptr %t2226
  store i64 -1, ptr %t2227
  %r2228 = load i64, ptr %t2226
  %r2229 = load i64, ptr %t2227
  %r2230 = icmp eq i64 %r2228, %r2229
  %r2231 = zext i1 %r2230 to i64
  store i64 %r2231, ptr %t2232
  %r2233 = load i64, ptr %t2232
  %r2234 = icmp ne i64 %r2233, 0
  store i64 zeroinitializer, ptr %t2235
  br i1 %r2234, label %L2236, label %L2238
L2236:
  %r2239 = call i64 @rt_m_prefix()
  store i64 %r2239, ptr %t2240
  %r2241 = call i64 @rt_m_str_freed()
  store i64 %r2241, ptr %t2242
  %r2243 = call i64 @rt_die()
  store i64 %r2243, ptr %t2244
  store i64 0, ptr %t2235
  br label %L2238
L2238:
  %r2245 = load i64, ptr %t2216
  store i64 %r2245, ptr %t2246
  %r2247 = load i64, ptr %t2246
  ret i64 %r2247
}
define i64 @rt_s_reserve(i64 %a65,i64 %a66) {
entry:
  %t2248 = alloca i64
  %t2249 = alloca i64
  %t2251 = alloca i64
  %t2253 = alloca i64
  %t2254 = alloca i64
  %t2258 = alloca i64
  %t2261 = alloca i64
  %t2266 = alloca i64
  %t2274 = alloca i64
  %t2275 = alloca i64
  %t2279 = alloca i64
  %t2282 = alloca i64
  %t2285 = alloca i64
  %t2287 = alloca i64
  %t2290 = alloca i64
  %t2292 = alloca i64
  %t2294 = alloca i64
  %t2295 = alloca i64
  %t2299 = alloca i64
  %t2302 = alloca i64
  %t2303 = alloca i64
  %t2307 = alloca i64
  %t2310 = alloca i64
  %t2313 = alloca i64
  %t2316 = alloca i64
  %t2319 = alloca i64
  %t2321 = alloca i64
  %t2322 = alloca i64
  %t2326 = alloca i64
  %t2329 = alloca i64
  %t2332 = alloca i64
  %t2269 = alloca i64
  store i64 %a65, ptr %t2248
  store i64 %a66, ptr %t2249
  %r2250 = load i64, ptr %t2249
  store i64 %r2250, ptr %t2251
  %r2252 = load i64, ptr %t2248
  store i64 %r2252, ptr %t2253
  store i64 8, ptr %t2254
  %r2255 = load i64, ptr %t2253
  %r2256 = load i64, ptr %t2254
  %r2257 = call i64 @rt_wadd(i64 %r2255, i64 %r2256, i64 7)
  store i64 %r2257, ptr %t2258
  %r2259 = load i64, ptr %t2258
  %r2260 = call i64 @rt_peek(i64 %r2259)
  store i64 %r2260, ptr %t2261
  %r2262 = load i64, ptr %t2251
  %r2263 = load i64, ptr %t2261
  %r2264 = icmp sgt i64 %r2262, %r2263
  %r2265 = zext i1 %r2264 to i64
  store i64 %r2265, ptr %t2266
  %r2267 = load i64, ptr %t2266
  %r2268 = icmp ne i64 %r2267, 0
  store i64 zeroinitializer, ptr %t2269
  br i1 %r2268, label %L2270, label %L2272
L2270:
  %r2273 = load i64, ptr %t2248
  store i64 %r2273, ptr %t2274
  store i64 8, ptr %t2275
  %r2276 = load i64, ptr %t2274
  %r2277 = load i64, ptr %t2275
  %r2278 = call i64 @rt_wadd(i64 %r2276, i64 %r2277, i64 7)
  store i64 %r2278, ptr %t2279
  %r2280 = load i64, ptr %t2279
  %r2281 = call i64 @rt_peek(i64 %r2280)
  store i64 %r2281, ptr %t2282
  %r2283 = load i64, ptr %t2282
  %r2284 = load i64, ptr %t2249
  store i64 %r2284, ptr %t2285
  %r2286 = load i64, ptr %t2285
  store i64 16, ptr %t2287
  %r2288 = load i64, ptr %t2287
  %r2289 = call i64 @rt_grown_cap(i64 %r2283,i64 %r2286,i64 %r2288)
  store i64 %r2289, ptr %t2290
  %r2291 = load i64, ptr %t2290
  store i64 %r2291, ptr %t2292
  %r2293 = load i64, ptr %t2248
  store i64 %r2293, ptr %t2294
  store i64 16, ptr %t2295
  %r2296 = load i64, ptr %t2294
  %r2297 = load i64, ptr %t2295
  %r2298 = call i64 @rt_wadd(i64 %r2296, i64 %r2297, i64 7)
  store i64 %r2298, ptr %t2299
  %r2300 = load i64, ptr %t2299
  %r2301 = load i64, ptr %t2248
  store i64 %r2301, ptr %t2302
  store i64 16, ptr %t2303
  %r2304 = load i64, ptr %t2302
  %r2305 = load i64, ptr %t2303
  %r2306 = call i64 @rt_wadd(i64 %r2304, i64 %r2305, i64 7)
  store i64 %r2306, ptr %t2307
  %r2308 = load i64, ptr %t2307
  %r2309 = call i64 @rt_peek(i64 %r2308)
  store i64 %r2309, ptr %t2310
  %r2311 = load i64, ptr %t2310
  %r2312 = load i64, ptr %t2292
  store i64 %r2312, ptr %t2313
  %r2314 = load i64, ptr %t2313
  %r2315 = call i64 @rt_resize(i64 %r2311,i64 %r2314)
  store i64 %r2315, ptr %t2316
  %r2317 = load i64, ptr %t2316
  %r2318 = call i64 @rt_poke(i64 %r2300,i64 %r2317)
  store i64 %r2318, ptr %t2319
  %r2320 = load i64, ptr %t2248
  store i64 %r2320, ptr %t2321
  store i64 8, ptr %t2322
  %r2323 = load i64, ptr %t2321
  %r2324 = load i64, ptr %t2322
  %r2325 = call i64 @rt_wadd(i64 %r2323, i64 %r2324, i64 7)
  store i64 %r2325, ptr %t2326
  %r2327 = load i64, ptr %t2326
  %r2328 = load i64, ptr %t2292
  store i64 %r2328, ptr %t2329
  %r2330 = load i64, ptr %t2329
  %r2331 = call i64 @rt_poke(i64 %r2327,i64 %r2330)
  store i64 %r2331, ptr %t2332
  store i64 0, ptr %t2269
  br label %L2272
L2272:
  %r2333 = load i64, ptr %t2269
  ret i64 %r2333
}
define i64 @rt_str_free(i64 %a67) {
entry:
  %t2334 = alloca i64
  %t2336 = alloca i64
  %t2337 = alloca i64
  %t2342 = alloca i64
  %t2349 = alloca i64
  %t2345 = alloca i64
  %t2353 = alloca i64
  %t2356 = alloca i64
  %t2358 = alloca i64
  %t2360 = alloca i64
  %t2361 = alloca i64
  %t2365 = alloca i64
  %t2368 = alloca i64
  %t2372 = alloca i64
  %t2373 = alloca i64
  %t2377 = alloca i64
  %t2379 = alloca i64
  %t2382 = alloca i64
  %t2384 = alloca i64
  %t2385 = alloca i64
  %t2389 = alloca i64
  %t2391 = alloca i64
  %t2394 = alloca i64
  %t2396 = alloca i64
  %t2398 = alloca i64
  %t2401 = alloca i64
  %t2402 = alloca i64
  %t2406 = alloca i64
  %t2409 = alloca i64
  %t2410 = alloca i64
  %t2413 = alloca i64
  %t2414 = alloca i64
  %t2418 = alloca i64
  %t2421 = alloca i64
  %t2422 = alloca i64
  %t2424 = alloca i64
  %t2427 = alloca i64
  %t2428 = alloca i64
  %t2432 = alloca i64
  %t2435 = alloca i64
  %t2436 = alloca i64
  store i64 %a67, ptr %t2334
  %r2335 = load i64, ptr %t2334
  store i64 %r2335, ptr %t2336
  store i64 -1, ptr %t2337
  %r2338 = load i64, ptr %t2336
  %r2339 = load i64, ptr %t2337
  %r2340 = icmp eq i64 %r2338, %r2339
  %r2341 = zext i1 %r2340 to i64
  store i64 %r2341, ptr %t2342
  %r2343 = load i64, ptr %t2342
  %r2344 = icmp ne i64 %r2343, 0
  store i64 zeroinitializer, ptr %t2345
  br i1 %r2344, label %L2346, label %L2348
L2346:
  store i64 0, ptr %t2349
  %r2350 = load i64, ptr %t2349
  ret i64 %r2350
L2351:
  store i64 0, ptr %t2345
  br label %L2348
L2348:
  %r2352 = load i64, ptr %t2334
  store i64 %r2352, ptr %t2353
  %r2354 = load i64, ptr %t2353
  %r2355 = call i64 @rt_sv_obj(i64 %r2354)
  store i64 %r2355, ptr %t2356
  %r2357 = load i64, ptr %t2356
  store i64 %r2357, ptr %t2358
  %r2359 = load i64, ptr %t2358
  store i64 %r2359, ptr %t2360
  store i64 16, ptr %t2361
  %r2362 = load i64, ptr %t2360
  %r2363 = load i64, ptr %t2361
  %r2364 = call i64 @rt_wadd(i64 %r2362, i64 %r2363, i64 7)
  store i64 %r2364, ptr %t2365
  %r2366 = load i64, ptr %t2365
  %r2367 = call i64 @rt_peek(i64 %r2366)
  store i64 %r2367, ptr %t2368
  %r2369 = load i64, ptr %t2368
  %r2370 = load i64, ptr %t2368
  call void @free(i64 %r2370)
  %r2371 = load i64, ptr %t2358
  store i64 %r2371, ptr %t2372
  store i64 16, ptr %t2373
  %r2374 = load i64, ptr %t2372
  %r2375 = load i64, ptr %t2373
  %r2376 = call i64 @rt_wadd(i64 %r2374, i64 %r2375, i64 7)
  store i64 %r2376, ptr %t2377
  %r2378 = load i64, ptr %t2377
  store i64 0, ptr %t2379
  %r2380 = load i64, ptr %t2379
  %r2381 = call i64 @rt_poke(i64 %r2378,i64 %r2380)
  store i64 %r2381, ptr %t2382
  %r2383 = load i64, ptr %t2358
  store i64 %r2383, ptr %t2384
  store i64 8, ptr %t2385
  %r2386 = load i64, ptr %t2384
  %r2387 = load i64, ptr %t2385
  %r2388 = call i64 @rt_wadd(i64 %r2386, i64 %r2387, i64 7)
  store i64 %r2388, ptr %t2389
  %r2390 = load i64, ptr %t2389
  store i64 -1, ptr %t2391
  %r2392 = load i64, ptr %t2391
  %r2393 = call i64 @rt_poke(i64 %r2390,i64 %r2392)
  store i64 %r2393, ptr %t2394
  %r2395 = load i64, ptr %t2358
  store i64 %r2395, ptr %t2396
  %r2397 = load i64, ptr %t2396
  store i64 3, ptr %t2398
  %r2399 = load i64, ptr %t2398
  %r2400 = call i64 @rt_st(i64 %r2399)
  store i64 %r2400, ptr %t2401
  store i64 1, ptr %t2402
  %r2403 = load i64, ptr %t2401
  %r2404 = load i64, ptr %t2402
  %r2405 = call i64 @rt_wsub(i64 %r2403, i64 %r2404, i64 7)
  store i64 %r2405, ptr %t2406
  %r2407 = load i64, ptr %t2406
  %r2408 = call i64 @rt_poke(i64 %r2397,i64 %r2407)
  store i64 %r2408, ptr %t2409
  store i64 3, ptr %t2410
  %r2411 = load i64, ptr %t2410
  %r2412 = load i64, ptr %t2334
  store i64 %r2412, ptr %t2413
  store i64 1, ptr %t2414
  %r2415 = load i64, ptr %t2413
  %r2416 = load i64, ptr %t2414
  %r2417 = call i64 @rt_wadd(i64 %r2415, i64 %r2416, i64 7)
  store i64 %r2417, ptr %t2418
  %r2419 = load i64, ptr %t2418
  %r2420 = call i64 @rt_set_st(i64 %r2411,i64 %r2419)
  store i64 %r2420, ptr %t2421
  store i64 4, ptr %t2422
  %r2423 = load i64, ptr %t2422
  store i64 4, ptr %t2424
  %r2425 = load i64, ptr %t2424
  %r2426 = call i64 @rt_st(i64 %r2425)
  store i64 %r2426, ptr %t2427
  store i64 1, ptr %t2428
  %r2429 = load i64, ptr %t2427
  %r2430 = load i64, ptr %t2428
  %r2431 = call i64 @rt_wsub(i64 %r2429, i64 %r2430, i64 7)
  store i64 %r2431, ptr %t2432
  %r2433 = load i64, ptr %t2432
  %r2434 = call i64 @rt_set_st(i64 %r2423,i64 %r2433)
  store i64 %r2434, ptr %t2435
  store i64 0, ptr %t2436
  %r2437 = load i64, ptr %t2436
  ret i64 %r2437
}
define i64 @rt_str_new() {
entry:
  %t2439 = alloca i64
  %r2438 = call i64 @rt_sv_handle()
  store i64 %r2438, ptr %t2439
  %r2440 = load i64, ptr %t2439
  ret i64 %r2440
}
define i64 @rt_str_copy(i64 %a68) {
entry:
  %t2441 = alloca i64
  %t2443 = alloca i64
  %t2446 = alloca i64
  %t2449 = alloca i64
  %t2451 = alloca i64
  %t2453 = alloca i64
  %t2455 = alloca i64
  %t2457 = alloca i64
  %t2458 = alloca i64
  %t2463 = alloca i64
  %t2471 = alloca i64
  %t2474 = alloca i64
  %t2476 = alloca i64
  %t2478 = alloca i64
  %t2481 = alloca i64
  %t2484 = alloca i64
  %t2486 = alloca i64
  %t2487 = alloca i64
  %t2491 = alloca i64
  %t2494 = alloca i64
  %t2497 = alloca i64
  %t2500 = alloca i64
  %t2501 = alloca i64
  %t2505 = alloca i64
  %t2508 = alloca i64
  %t2511 = alloca i64
  %t2517 = alloca i64
  %t2519 = alloca i64
  %t2522 = alloca i64
  %t2525 = alloca i64
  %t2466 = alloca i64
  %t2527 = alloca i64
  store i64 %a68, ptr %t2441
  %r2442 = load i64, ptr %t2441
  store i64 %r2442, ptr %t2443
  %r2444 = load i64, ptr %t2443
  %r2445 = call i64 @rt_sv_obj(i64 %r2444)
  store i64 %r2445, ptr %t2446
  %r2447 = load i64, ptr %t2446
  %r2448 = call i64 @rt_peek(i64 %r2447)
  store i64 %r2448, ptr %t2449
  %r2450 = load i64, ptr %t2449
  store i64 %r2450, ptr %t2451
  %r2452 = call i64 @rt_sv_handle()
  store i64 %r2452, ptr %t2453
  %r2454 = load i64, ptr %t2453
  store i64 %r2454, ptr %t2455
  %r2456 = load i64, ptr %t2451
  store i64 %r2456, ptr %t2457
  store i64 0, ptr %t2458
  %r2459 = load i64, ptr %t2457
  %r2460 = load i64, ptr %t2458
  %r2461 = icmp sgt i64 %r2459, %r2460
  %r2462 = zext i1 %r2461 to i64
  store i64 %r2462, ptr %t2463
  %r2464 = load i64, ptr %t2463
  %r2465 = icmp ne i64 %r2464, 0
  store i64 zeroinitializer, ptr %t2466
  br i1 %r2465, label %L2467, label %L2469
L2467:
  %r2470 = load i64, ptr %t2455
  store i64 %r2470, ptr %t2471
  %r2472 = load i64, ptr %t2471
  %r2473 = call i64 @rt_sv_obj(i64 %r2472)
  store i64 %r2473, ptr %t2474
  %r2475 = load i64, ptr %t2474
  store i64 %r2475, ptr %t2476
  %r2477 = load i64, ptr %t2476
  store i64 %r2477, ptr %t2478
  %r2479 = load i64, ptr %t2478
  %r2480 = load i64, ptr %t2451
  store i64 %r2480, ptr %t2481
  %r2482 = load i64, ptr %t2481
  %r2483 = call i64 @rt_s_reserve(i64 %r2479,i64 %r2482)
  store i64 %r2483, ptr %t2484
  %r2485 = load i64, ptr %t2476
  store i64 %r2485, ptr %t2486
  store i64 16, ptr %t2487
  %r2488 = load i64, ptr %t2486
  %r2489 = load i64, ptr %t2487
  %r2490 = call i64 @rt_wadd(i64 %r2488, i64 %r2489, i64 7)
  store i64 %r2490, ptr %t2491
  %r2492 = load i64, ptr %t2491
  %r2493 = call i64 @rt_peek(i64 %r2492)
  store i64 %r2493, ptr %t2494
  %r2495 = load i64, ptr %t2494
  %r2496 = load i64, ptr %t2441
  store i64 %r2496, ptr %t2497
  %r2498 = load i64, ptr %t2497
  %r2499 = call i64 @rt_sv_obj(i64 %r2498)
  store i64 %r2499, ptr %t2500
  store i64 16, ptr %t2501
  %r2502 = load i64, ptr %t2500
  %r2503 = load i64, ptr %t2501
  %r2504 = call i64 @rt_wadd(i64 %r2502, i64 %r2503, i64 7)
  store i64 %r2504, ptr %t2505
  %r2506 = load i64, ptr %t2505
  %r2507 = call i64 @rt_peek(i64 %r2506)
  store i64 %r2507, ptr %t2508
  %r2509 = load i64, ptr %t2508
  %r2510 = load i64, ptr %t2451
  store i64 %r2510, ptr %t2511
  %r2512 = load i64, ptr %t2511
  %r2513 = load i64, ptr %t2494
  %r2514 = load i64, ptr %t2508
  %r2515 = load i64, ptr %t2511
  %r2516 = call i64 @memcpy(i64 %r2513, i64 %r2514, i64 %r2515)
  store i64 %r2516, ptr %t2517
  %r2518 = load i64, ptr %t2476
  store i64 %r2518, ptr %t2519
  %r2520 = load i64, ptr %t2519
  %r2521 = load i64, ptr %t2451
  store i64 %r2521, ptr %t2522
  %r2523 = load i64, ptr %t2522
  %r2524 = call i64 @rt_poke(i64 %r2520,i64 %r2523)
  store i64 %r2524, ptr %t2525
  store i64 0, ptr %t2466
  br label %L2469
L2469:
  %r2526 = load i64, ptr %t2455
  store i64 %r2526, ptr %t2527
  %r2528 = load i64, ptr %t2527
  ret i64 %r2528
}
define i64 @rt_str_push_byte(i64 %a69,i64 %a70) {
entry:
  %t2529 = alloca i64
  %t2530 = alloca i64
  %t2532 = alloca i64
  %t2535 = alloca i64
  %t2537 = alloca i64
  %t2539 = alloca i64
  %t2542 = alloca i64
  %t2544 = alloca i64
  %t2546 = alloca i64
  %t2549 = alloca i64
  %t2550 = alloca i64
  %t2554 = alloca i64
  %t2557 = alloca i64
  %t2559 = alloca i64
  %t2560 = alloca i64
  %t2564 = alloca i64
  %t2567 = alloca i64
  %t2569 = alloca i64
  %t2573 = alloca i64
  %t2576 = alloca i64
  %t2579 = alloca i64
  %t2581 = alloca i64
  %t2584 = alloca i64
  %t2585 = alloca i64
  %t2589 = alloca i64
  %t2592 = alloca i64
  %t2593 = alloca i64
  store i64 %a69, ptr %t2529
  store i64 %a70, ptr %t2530
  %r2531 = load i64, ptr %t2529
  store i64 %r2531, ptr %t2532
  %r2533 = load i64, ptr %t2532
  %r2534 = call i64 @rt_sv_obj(i64 %r2533)
  store i64 %r2534, ptr %t2535
  %r2536 = load i64, ptr %t2535
  store i64 %r2536, ptr %t2537
  %r2538 = load i64, ptr %t2537
  store i64 %r2538, ptr %t2539
  %r2540 = load i64, ptr %t2539
  %r2541 = call i64 @rt_peek(i64 %r2540)
  store i64 %r2541, ptr %t2542
  %r2543 = load i64, ptr %t2542
  store i64 %r2543, ptr %t2544
  %r2545 = load i64, ptr %t2537
  store i64 %r2545, ptr %t2546
  %r2547 = load i64, ptr %t2546
  %r2548 = load i64, ptr %t2544
  store i64 %r2548, ptr %t2549
  store i64 1, ptr %t2550
  %r2551 = load i64, ptr %t2549
  %r2552 = load i64, ptr %t2550
  %r2553 = call i64 @rt_wadd(i64 %r2551, i64 %r2552, i64 7)
  store i64 %r2553, ptr %t2554
  %r2555 = load i64, ptr %t2554
  %r2556 = call i64 @rt_s_reserve(i64 %r2547,i64 %r2555)
  store i64 %r2556, ptr %t2557
  %r2558 = load i64, ptr %t2537
  store i64 %r2558, ptr %t2559
  store i64 16, ptr %t2560
  %r2561 = load i64, ptr %t2559
  %r2562 = load i64, ptr %t2560
  %r2563 = call i64 @rt_wadd(i64 %r2561, i64 %r2562, i64 7)
  store i64 %r2563, ptr %t2564
  %r2565 = load i64, ptr %t2564
  %r2566 = call i64 @rt_peek(i64 %r2565)
  store i64 %r2566, ptr %t2567
  %r2568 = load i64, ptr %t2544
  store i64 %r2568, ptr %t2569
  %r2570 = load i64, ptr %t2567
  %r2571 = load i64, ptr %t2569
  %r2572 = call i64 @rt_wadd(i64 %r2570, i64 %r2571, i64 7)
  store i64 %r2572, ptr %t2573
  %r2574 = load i64, ptr %t2573
  %r2575 = load i64, ptr %t2530
  store i64 %r2575, ptr %t2576
  %r2577 = load i64, ptr %t2576
  %r2578 = call i64 @rt_poke8(i64 %r2574,i64 %r2577)
  store i64 %r2578, ptr %t2579
  %r2580 = load i64, ptr %t2537
  store i64 %r2580, ptr %t2581
  %r2582 = load i64, ptr %t2581
  %r2583 = load i64, ptr %t2544
  store i64 %r2583, ptr %t2584
  store i64 1, ptr %t2585
  %r2586 = load i64, ptr %t2584
  %r2587 = load i64, ptr %t2585
  %r2588 = call i64 @rt_wadd(i64 %r2586, i64 %r2587, i64 7)
  store i64 %r2588, ptr %t2589
  %r2590 = load i64, ptr %t2589
  %r2591 = call i64 @rt_poke(i64 %r2582,i64 %r2590)
  store i64 %r2591, ptr %t2592
  store i64 0, ptr %t2593
  %r2594 = load i64, ptr %t2593
  ret i64 %r2594
}
define i64 @rt_str_push_char(i64 %a71,i64 %a72) {
entry:
  %t2595 = alloca i64
  %t2596 = alloca i64
  %t2598 = alloca i64
  %t2599 = alloca i64
  %t2604 = alloca i64
  %t2612 = alloca i64
  %t2615 = alloca i64
  %t2618 = alloca i64
  %t2620 = alloca i64
  %t2621 = alloca i64
  %t2626 = alloca i64
  %t2634 = alloca i64
  %t2636 = alloca i64
  %t2638 = alloca i64
  %t2639 = alloca i64
  %t2643 = alloca i64
  %t2647 = alloca i64
  %t2650 = alloca i64
  %t2652 = alloca i64
  %t2654 = alloca i64
  %t2656 = alloca i64
  %t2657 = alloca i64
  %t2661 = alloca i64
  %t2665 = alloca i64
  %t2668 = alloca i64
  %t2670 = alloca i64
  %t2671 = alloca i64
  %t2676 = alloca i64
  %t2684 = alloca i64
  %t2686 = alloca i64
  %t2688 = alloca i64
  %t2689 = alloca i64
  %t2693 = alloca i64
  %t2697 = alloca i64
  %t2700 = alloca i64
  %t2702 = alloca i64
  %t2704 = alloca i64
  %t2706 = alloca i64
  %t2707 = alloca i64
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
  %t2738 = alloca i64
  %t2741 = alloca i64
  %t2743 = alloca i64
  %t2745 = alloca i64
  %t2747 = alloca i64
  %t2748 = alloca i64
  %t2752 = alloca i64
  %t2756 = alloca i64
  %t2759 = alloca i64
  %t2761 = alloca i64
  %t2763 = alloca i64
  %t2765 = alloca i64
  %t2766 = alloca i64
  %t2770 = alloca i64
  %t2771 = alloca i64
  %t2775 = alloca i64
  %t2779 = alloca i64
  %t2782 = alloca i64
  %t2784 = alloca i64
  %t2786 = alloca i64
  %t2788 = alloca i64
  %t2789 = alloca i64
  %t2793 = alloca i64
  %t2794 = alloca i64
  %t2798 = alloca i64
  %t2802 = alloca i64
  %t2805 = alloca i64
  %t2807 = alloca i64
  %t2809 = alloca i64
  %t2811 = alloca i64
  %t2812 = alloca i64
  %t2816 = alloca i64
  %t2820 = alloca i64
  %t2823 = alloca i64
  %t2679 = alloca i64
  %t2629 = alloca i64
  %t2607 = alloca i64
  %t2826 = alloca i64
  store i64 %a71, ptr %t2595
  store i64 %a72, ptr %t2596
  %r2597 = load i64, ptr %t2596
  store i64 %r2597, ptr %t2598
  store i64 128, ptr %t2599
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
  %r2611 = load i64, ptr %t2595
  store i64 %r2611, ptr %t2612
  %r2613 = load i64, ptr %t2612
  %r2614 = load i64, ptr %t2596
  store i64 %r2614, ptr %t2615
  %r2616 = load i64, ptr %t2615
  %r2617 = call i64 @rt_str_push_byte(i64 %r2613,i64 %r2616)
  store i64 %r2617, ptr %t2618
  store i64 0, ptr %t2607
  br label %L2610
L2609:
  %r2619 = load i64, ptr %t2596
  store i64 %r2619, ptr %t2620
  store i64 2048, ptr %t2621
  %r2622 = load i64, ptr %t2620
  %r2623 = load i64, ptr %t2621
  %r2624 = icmp slt i64 %r2622, %r2623
  %r2625 = zext i1 %r2624 to i64
  store i64 %r2625, ptr %t2626
  %r2627 = load i64, ptr %t2626
  %r2628 = icmp ne i64 %r2627, 0
  store i64 zeroinitializer, ptr %t2629
  br i1 %r2628, label %L2630, label %L2631
L2630:
  %r2633 = load i64, ptr %t2595
  store i64 %r2633, ptr %t2634
  %r2635 = load i64, ptr %t2634
  store i64 192, ptr %t2636
  %r2637 = load i64, ptr %t2596
  store i64 %r2637, ptr %t2638
  store i64 64, ptr %t2639
  %r2640 = load i64, ptr %t2638
  %r2641 = load i64, ptr %t2639
  %r2642 = call i64 @rt_wquotient(i64 %r2640, i64 %r2641, i64 7)
  store i64 %r2642, ptr %t2643
  %r2644 = load i64, ptr %t2636
  %r2645 = load i64, ptr %t2643
  %r2646 = call i64 @rt_wadd(i64 %r2644, i64 %r2645, i64 7)
  store i64 %r2646, ptr %t2647
  %r2648 = load i64, ptr %t2647
  %r2649 = call i64 @rt_str_push_byte(i64 %r2635,i64 %r2648)
  store i64 %r2649, ptr %t2650
  %r2651 = load i64, ptr %t2595
  store i64 %r2651, ptr %t2652
  %r2653 = load i64, ptr %t2652
  store i64 128, ptr %t2654
  %r2655 = load i64, ptr %t2596
  store i64 %r2655, ptr %t2656
  store i64 64, ptr %t2657
  %r2658 = load i64, ptr %t2656
  %r2659 = load i64, ptr %t2657
  %r2660 = call i64 @rt_wremainder(i64 %r2658, i64 %r2659, i64 7)
  store i64 %r2660, ptr %t2661
  %r2662 = load i64, ptr %t2654
  %r2663 = load i64, ptr %t2661
  %r2664 = call i64 @rt_wadd(i64 %r2662, i64 %r2663, i64 7)
  store i64 %r2664, ptr %t2665
  %r2666 = load i64, ptr %t2665
  %r2667 = call i64 @rt_str_push_byte(i64 %r2653,i64 %r2666)
  store i64 %r2667, ptr %t2668
  store i64 0, ptr %t2629
  br label %L2632
L2631:
  %r2669 = load i64, ptr %t2596
  store i64 %r2669, ptr %t2670
  store i64 65536, ptr %t2671
  %r2672 = load i64, ptr %t2670
  %r2673 = load i64, ptr %t2671
  %r2674 = icmp slt i64 %r2672, %r2673
  %r2675 = zext i1 %r2674 to i64
  store i64 %r2675, ptr %t2676
  %r2677 = load i64, ptr %t2676
  %r2678 = icmp ne i64 %r2677, 0
  store i64 zeroinitializer, ptr %t2679
  br i1 %r2678, label %L2680, label %L2681
L2680:
  %r2683 = load i64, ptr %t2595
  store i64 %r2683, ptr %t2684
  %r2685 = load i64, ptr %t2684
  store i64 224, ptr %t2686
  %r2687 = load i64, ptr %t2596
  store i64 %r2687, ptr %t2688
  store i64 4096, ptr %t2689
  %r2690 = load i64, ptr %t2688
  %r2691 = load i64, ptr %t2689
  %r2692 = call i64 @rt_wquotient(i64 %r2690, i64 %r2691, i64 7)
  store i64 %r2692, ptr %t2693
  %r2694 = load i64, ptr %t2686
  %r2695 = load i64, ptr %t2693
  %r2696 = call i64 @rt_wadd(i64 %r2694, i64 %r2695, i64 7)
  store i64 %r2696, ptr %t2697
  %r2698 = load i64, ptr %t2697
  %r2699 = call i64 @rt_str_push_byte(i64 %r2685,i64 %r2698)
  store i64 %r2699, ptr %t2700
  %r2701 = load i64, ptr %t2595
  store i64 %r2701, ptr %t2702
  %r2703 = load i64, ptr %t2702
  store i64 128, ptr %t2704
  %r2705 = load i64, ptr %t2596
  store i64 %r2705, ptr %t2706
  store i64 64, ptr %t2707
  %r2708 = load i64, ptr %t2706
  %r2709 = load i64, ptr %t2707
  %r2710 = call i64 @rt_wquotient(i64 %r2708, i64 %r2709, i64 7)
  store i64 %r2710, ptr %t2711
  store i64 64, ptr %t2712
  %r2713 = load i64, ptr %t2711
  %r2714 = load i64, ptr %t2712
  %r2715 = call i64 @rt_wremainder(i64 %r2713, i64 %r2714, i64 7)
  store i64 %r2715, ptr %t2716
  %r2717 = load i64, ptr %t2704
  %r2718 = load i64, ptr %t2716
  %r2719 = call i64 @rt_wadd(i64 %r2717, i64 %r2718, i64 7)
  store i64 %r2719, ptr %t2720
  %r2721 = load i64, ptr %t2720
  %r2722 = call i64 @rt_str_push_byte(i64 %r2703,i64 %r2721)
  store i64 %r2722, ptr %t2723
  %r2724 = load i64, ptr %t2595
  store i64 %r2724, ptr %t2725
  %r2726 = load i64, ptr %t2725
  store i64 128, ptr %t2727
  %r2728 = load i64, ptr %t2596
  store i64 %r2728, ptr %t2729
  store i64 64, ptr %t2730
  %r2731 = load i64, ptr %t2729
  %r2732 = load i64, ptr %t2730
  %r2733 = call i64 @rt_wremainder(i64 %r2731, i64 %r2732, i64 7)
  store i64 %r2733, ptr %t2734
  %r2735 = load i64, ptr %t2727
  %r2736 = load i64, ptr %t2734
  %r2737 = call i64 @rt_wadd(i64 %r2735, i64 %r2736, i64 7)
  store i64 %r2737, ptr %t2738
  %r2739 = load i64, ptr %t2738
  %r2740 = call i64 @rt_str_push_byte(i64 %r2726,i64 %r2739)
  store i64 %r2740, ptr %t2741
  store i64 0, ptr %t2679
  br label %L2682
L2681:
  %r2742 = load i64, ptr %t2595
  store i64 %r2742, ptr %t2743
  %r2744 = load i64, ptr %t2743
  store i64 240, ptr %t2745
  %r2746 = load i64, ptr %t2596
  store i64 %r2746, ptr %t2747
  store i64 262144, ptr %t2748
  %r2749 = load i64, ptr %t2747
  %r2750 = load i64, ptr %t2748
  %r2751 = call i64 @rt_wquotient(i64 %r2749, i64 %r2750, i64 7)
  store i64 %r2751, ptr %t2752
  %r2753 = load i64, ptr %t2745
  %r2754 = load i64, ptr %t2752
  %r2755 = call i64 @rt_wadd(i64 %r2753, i64 %r2754, i64 7)
  store i64 %r2755, ptr %t2756
  %r2757 = load i64, ptr %t2756
  %r2758 = call i64 @rt_str_push_byte(i64 %r2744,i64 %r2757)
  store i64 %r2758, ptr %t2759
  %r2760 = load i64, ptr %t2595
  store i64 %r2760, ptr %t2761
  %r2762 = load i64, ptr %t2761
  store i64 128, ptr %t2763
  %r2764 = load i64, ptr %t2596
  store i64 %r2764, ptr %t2765
  store i64 4096, ptr %t2766
  %r2767 = load i64, ptr %t2765
  %r2768 = load i64, ptr %t2766
  %r2769 = call i64 @rt_wquotient(i64 %r2767, i64 %r2768, i64 7)
  store i64 %r2769, ptr %t2770
  store i64 64, ptr %t2771
  %r2772 = load i64, ptr %t2770
  %r2773 = load i64, ptr %t2771
  %r2774 = call i64 @rt_wremainder(i64 %r2772, i64 %r2773, i64 7)
  store i64 %r2774, ptr %t2775
  %r2776 = load i64, ptr %t2763
  %r2777 = load i64, ptr %t2775
  %r2778 = call i64 @rt_wadd(i64 %r2776, i64 %r2777, i64 7)
  store i64 %r2778, ptr %t2779
  %r2780 = load i64, ptr %t2779
  %r2781 = call i64 @rt_str_push_byte(i64 %r2762,i64 %r2780)
  store i64 %r2781, ptr %t2782
  %r2783 = load i64, ptr %t2595
  store i64 %r2783, ptr %t2784
  %r2785 = load i64, ptr %t2784
  store i64 128, ptr %t2786
  %r2787 = load i64, ptr %t2596
  store i64 %r2787, ptr %t2788
  store i64 64, ptr %t2789
  %r2790 = load i64, ptr %t2788
  %r2791 = load i64, ptr %t2789
  %r2792 = call i64 @rt_wquotient(i64 %r2790, i64 %r2791, i64 7)
  store i64 %r2792, ptr %t2793
  store i64 64, ptr %t2794
  %r2795 = load i64, ptr %t2793
  %r2796 = load i64, ptr %t2794
  %r2797 = call i64 @rt_wremainder(i64 %r2795, i64 %r2796, i64 7)
  store i64 %r2797, ptr %t2798
  %r2799 = load i64, ptr %t2786
  %r2800 = load i64, ptr %t2798
  %r2801 = call i64 @rt_wadd(i64 %r2799, i64 %r2800, i64 7)
  store i64 %r2801, ptr %t2802
  %r2803 = load i64, ptr %t2802
  %r2804 = call i64 @rt_str_push_byte(i64 %r2785,i64 %r2803)
  store i64 %r2804, ptr %t2805
  %r2806 = load i64, ptr %t2595
  store i64 %r2806, ptr %t2807
  %r2808 = load i64, ptr %t2807
  store i64 128, ptr %t2809
  %r2810 = load i64, ptr %t2596
  store i64 %r2810, ptr %t2811
  store i64 64, ptr %t2812
  %r2813 = load i64, ptr %t2811
  %r2814 = load i64, ptr %t2812
  %r2815 = call i64 @rt_wremainder(i64 %r2813, i64 %r2814, i64 7)
  store i64 %r2815, ptr %t2816
  %r2817 = load i64, ptr %t2809
  %r2818 = load i64, ptr %t2816
  %r2819 = call i64 @rt_wadd(i64 %r2817, i64 %r2818, i64 7)
  store i64 %r2819, ptr %t2820
  %r2821 = load i64, ptr %t2820
  %r2822 = call i64 @rt_str_push_byte(i64 %r2808,i64 %r2821)
  store i64 %r2822, ptr %t2823
  store i64 0, ptr %t2679
  br label %L2682
L2682:
  %r2824 = load i64, ptr %t2679
  store i64 %r2824, ptr %t2629
  br label %L2632
L2632:
  %r2825 = load i64, ptr %t2629
  store i64 %r2825, ptr %t2607
  br label %L2610
L2610:
  store i64 0, ptr %t2826
  %r2827 = load i64, ptr %t2826
  ret i64 %r2827
}
define i64 @rt_str_len(i64 %a73) {
entry:
  %t2828 = alloca i64
  %t2830 = alloca i64
  %t2833 = alloca i64
  %t2836 = alloca i64
  store i64 %a73, ptr %t2828
  %r2829 = load i64, ptr %t2828
  store i64 %r2829, ptr %t2830
  %r2831 = load i64, ptr %t2830
  %r2832 = call i64 @rt_sv_obj(i64 %r2831)
  store i64 %r2832, ptr %t2833
  %r2834 = load i64, ptr %t2833
  %r2835 = call i64 @rt_peek(i64 %r2834)
  store i64 %r2835, ptr %t2836
  %r2837 = load i64, ptr %t2836
  ret i64 %r2837
}
define i64 @rt_str_cstr(i64 %a74) {
entry:
  %t2838 = alloca i64
  %t2840 = alloca i64
  %t2843 = alloca i64
  %t2845 = alloca i64
  %t2847 = alloca i64
  %t2850 = alloca i64
  %t2853 = alloca i64
  %t2854 = alloca i64
  %t2858 = alloca i64
  %t2861 = alloca i64
  %t2863 = alloca i64
  %t2864 = alloca i64
  %t2868 = alloca i64
  %t2871 = alloca i64
  %t2873 = alloca i64
  %t2876 = alloca i64
  %t2880 = alloca i64
  %t2882 = alloca i64
  %t2885 = alloca i64
  %t2887 = alloca i64
  %t2888 = alloca i64
  %t2892 = alloca i64
  %t2895 = alloca i64
  store i64 %a74, ptr %t2838
  %r2839 = load i64, ptr %t2838
  store i64 %r2839, ptr %t2840
  %r2841 = load i64, ptr %t2840
  %r2842 = call i64 @rt_sv_obj(i64 %r2841)
  store i64 %r2842, ptr %t2843
  %r2844 = load i64, ptr %t2843
  store i64 %r2844, ptr %t2845
  %r2846 = load i64, ptr %t2845
  store i64 %r2846, ptr %t2847
  %r2848 = load i64, ptr %t2847
  %r2849 = load i64, ptr %t2845
  store i64 %r2849, ptr %t2850
  %r2851 = load i64, ptr %t2850
  %r2852 = call i64 @rt_peek(i64 %r2851)
  store i64 %r2852, ptr %t2853
  store i64 1, ptr %t2854
  %r2855 = load i64, ptr %t2853
  %r2856 = load i64, ptr %t2854
  %r2857 = call i64 @rt_wadd(i64 %r2855, i64 %r2856, i64 7)
  store i64 %r2857, ptr %t2858
  %r2859 = load i64, ptr %t2858
  %r2860 = call i64 @rt_s_reserve(i64 %r2848,i64 %r2859)
  store i64 %r2860, ptr %t2861
  %r2862 = load i64, ptr %t2845
  store i64 %r2862, ptr %t2863
  store i64 16, ptr %t2864
  %r2865 = load i64, ptr %t2863
  %r2866 = load i64, ptr %t2864
  %r2867 = call i64 @rt_wadd(i64 %r2865, i64 %r2866, i64 7)
  store i64 %r2867, ptr %t2868
  %r2869 = load i64, ptr %t2868
  %r2870 = call i64 @rt_peek(i64 %r2869)
  store i64 %r2870, ptr %t2871
  %r2872 = load i64, ptr %t2845
  store i64 %r2872, ptr %t2873
  %r2874 = load i64, ptr %t2873
  %r2875 = call i64 @rt_peek(i64 %r2874)
  store i64 %r2875, ptr %t2876
  %r2877 = load i64, ptr %t2871
  %r2878 = load i64, ptr %t2876
  %r2879 = call i64 @rt_wadd(i64 %r2877, i64 %r2878, i64 7)
  store i64 %r2879, ptr %t2880
  %r2881 = load i64, ptr %t2880
  store i64 0, ptr %t2882
  %r2883 = load i64, ptr %t2882
  %r2884 = call i64 @rt_poke8(i64 %r2881,i64 %r2883)
  store i64 %r2884, ptr %t2885
  %r2886 = load i64, ptr %t2845
  store i64 %r2886, ptr %t2887
  store i64 16, ptr %t2888
  %r2889 = load i64, ptr %t2887
  %r2890 = load i64, ptr %t2888
  %r2891 = call i64 @rt_wadd(i64 %r2889, i64 %r2890, i64 7)
  store i64 %r2891, ptr %t2892
  %r2893 = load i64, ptr %t2892
  %r2894 = call i64 @rt_peek(i64 %r2893)
  store i64 %r2894, ptr %t2895
  %r2896 = load i64, ptr %t2895
  ret i64 %r2896
}
define i64 @rt_s_append(i64 %a75,i64 %a76,i64 %a77) {
entry:
  %t2897 = alloca i64
  %t2898 = alloca i64
  %t2899 = alloca i64
  %t2901 = alloca i64
  %t2904 = alloca i64
  %t2906 = alloca i64
  %t2908 = alloca i64
  %t2911 = alloca i64
  %t2913 = alloca i64
  %t2915 = alloca i64
  %t2916 = alloca i64
  %t2921 = alloca i64
  %t2929 = alloca i64
  %t2932 = alloca i64
  %t2934 = alloca i64
  %t2938 = alloca i64
  %t2941 = alloca i64
  %t2943 = alloca i64
  %t2944 = alloca i64
  %t2948 = alloca i64
  %t2951 = alloca i64
  %t2953 = alloca i64
  %t2957 = alloca i64
  %t2960 = alloca i64
  %t2963 = alloca i64
  %t2969 = alloca i64
  %t2924 = alloca i64
  %t2971 = alloca i64
  %t2974 = alloca i64
  %t2976 = alloca i64
  %t2980 = alloca i64
  %t2983 = alloca i64
  store i64 %a75, ptr %t2897
  store i64 %a76, ptr %t2898
  store i64 %a77, ptr %t2899
  %r2900 = load i64, ptr %t2897
  store i64 %r2900, ptr %t2901
  %r2902 = load i64, ptr %t2901
  %r2903 = call i64 @rt_sv_obj(i64 %r2902)
  store i64 %r2903, ptr %t2904
  %r2905 = load i64, ptr %t2904
  store i64 %r2905, ptr %t2906
  %r2907 = load i64, ptr %t2906
  store i64 %r2907, ptr %t2908
  %r2909 = load i64, ptr %t2908
  %r2910 = call i64 @rt_peek(i64 %r2909)
  store i64 %r2910, ptr %t2911
  %r2912 = load i64, ptr %t2911
  store i64 %r2912, ptr %t2913
  %r2914 = load i64, ptr %t2899
  store i64 %r2914, ptr %t2915
  store i64 0, ptr %t2916
  %r2917 = load i64, ptr %t2915
  %r2918 = load i64, ptr %t2916
  %r2919 = icmp sgt i64 %r2917, %r2918
  %r2920 = zext i1 %r2919 to i64
  store i64 %r2920, ptr %t2921
  %r2922 = load i64, ptr %t2921
  %r2923 = icmp ne i64 %r2922, 0
  store i64 zeroinitializer, ptr %t2924
  br i1 %r2923, label %L2925, label %L2927
L2925:
  %r2928 = load i64, ptr %t2906
  store i64 %r2928, ptr %t2929
  %r2930 = load i64, ptr %t2929
  %r2931 = load i64, ptr %t2913
  store i64 %r2931, ptr %t2932
  %r2933 = load i64, ptr %t2899
  store i64 %r2933, ptr %t2934
  %r2935 = load i64, ptr %t2932
  %r2936 = load i64, ptr %t2934
  %r2937 = call i64 @rt_wadd(i64 %r2935, i64 %r2936, i64 7)
  store i64 %r2937, ptr %t2938
  %r2939 = load i64, ptr %t2938
  %r2940 = call i64 @rt_s_reserve(i64 %r2930,i64 %r2939)
  store i64 %r2940, ptr %t2941
  %r2942 = load i64, ptr %t2906
  store i64 %r2942, ptr %t2943
  store i64 16, ptr %t2944
  %r2945 = load i64, ptr %t2943
  %r2946 = load i64, ptr %t2944
  %r2947 = call i64 @rt_wadd(i64 %r2945, i64 %r2946, i64 7)
  store i64 %r2947, ptr %t2948
  %r2949 = load i64, ptr %t2948
  %r2950 = call i64 @rt_peek(i64 %r2949)
  store i64 %r2950, ptr %t2951
  %r2952 = load i64, ptr %t2913
  store i64 %r2952, ptr %t2953
  %r2954 = load i64, ptr %t2951
  %r2955 = load i64, ptr %t2953
  %r2956 = call i64 @rt_wadd(i64 %r2954, i64 %r2955, i64 7)
  store i64 %r2956, ptr %t2957
  %r2958 = load i64, ptr %t2957
  %r2959 = load i64, ptr %t2898
  store i64 %r2959, ptr %t2960
  %r2961 = load i64, ptr %t2960
  %r2962 = load i64, ptr %t2899
  store i64 %r2962, ptr %t2963
  %r2964 = load i64, ptr %t2963
  %r2965 = load i64, ptr %t2957
  %r2966 = load i64, ptr %t2960
  %r2967 = load i64, ptr %t2963
  %r2968 = call i64 @memcpy(i64 %r2965, i64 %r2966, i64 %r2967)
  store i64 %r2968, ptr %t2969
  store i64 0, ptr %t2924
  br label %L2927
L2927:
  %r2970 = load i64, ptr %t2906
  store i64 %r2970, ptr %t2971
  %r2972 = load i64, ptr %t2971
  %r2973 = load i64, ptr %t2913
  store i64 %r2973, ptr %t2974
  %r2975 = load i64, ptr %t2899
  store i64 %r2975, ptr %t2976
  %r2977 = load i64, ptr %t2974
  %r2978 = load i64, ptr %t2976
  %r2979 = call i64 @rt_wadd(i64 %r2977, i64 %r2978, i64 7)
  store i64 %r2979, ptr %t2980
  %r2981 = load i64, ptr %t2980
  %r2982 = call i64 @rt_poke(i64 %r2972,i64 %r2981)
  store i64 %r2982, ptr %t2983
  ret i64 0
}
define i64 @rt_str_push_handle(i64 %a78,i64 %a79) {
entry:
  %t2984 = alloca i64
  %t2985 = alloca i64
  %t2987 = alloca i64
  %t2990 = alloca i64
  %t2993 = alloca i64
  %t2995 = alloca i64
  %t2997 = alloca i64
  %t3000 = alloca i64
  %t3002 = alloca i64
  %t3004 = alloca i64
  %t3007 = alloca i64
  %t3009 = alloca i64
  %t3011 = alloca i64
  %t3012 = alloca i64
  %t3017 = alloca i64
  %t3025 = alloca i64
  %t3028 = alloca i64
  %t3030 = alloca i64
  %t3034 = alloca i64
  %t3037 = alloca i64
  %t3039 = alloca i64
  %t3040 = alloca i64
  %t3044 = alloca i64
  %t3047 = alloca i64
  %t3049 = alloca i64
  %t3053 = alloca i64
  %t3056 = alloca i64
  %t3059 = alloca i64
  %t3060 = alloca i64
  %t3064 = alloca i64
  %t3067 = alloca i64
  %t3070 = alloca i64
  %t3076 = alloca i64
  %t3020 = alloca i64
  %t3078 = alloca i64
  %t3081 = alloca i64
  %t3083 = alloca i64
  %t3087 = alloca i64
  %t3090 = alloca i64
  %t3091 = alloca i64
  store i64 %a78, ptr %t2984
  store i64 %a79, ptr %t2985
  %r2986 = load i64, ptr %t2985
  store i64 %r2986, ptr %t2987
  %r2988 = load i64, ptr %t2987
  %r2989 = call i64 @rt_sv_obj(i64 %r2988)
  store i64 %r2989, ptr %t2990
  %r2991 = load i64, ptr %t2990
  %r2992 = call i64 @rt_peek(i64 %r2991)
  store i64 %r2992, ptr %t2993
  %r2994 = load i64, ptr %t2993
  store i64 %r2994, ptr %t2995
  %r2996 = load i64, ptr %t2984
  store i64 %r2996, ptr %t2997
  %r2998 = load i64, ptr %t2997
  %r2999 = call i64 @rt_sv_obj(i64 %r2998)
  store i64 %r2999, ptr %t3000
  %r3001 = load i64, ptr %t3000
  store i64 %r3001, ptr %t3002
  %r3003 = load i64, ptr %t3002
  store i64 %r3003, ptr %t3004
  %r3005 = load i64, ptr %t3004
  %r3006 = call i64 @rt_peek(i64 %r3005)
  store i64 %r3006, ptr %t3007
  %r3008 = load i64, ptr %t3007
  store i64 %r3008, ptr %t3009
  %r3010 = load i64, ptr %t2995
  store i64 %r3010, ptr %t3011
  store i64 0, ptr %t3012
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
  %r3024 = load i64, ptr %t3002
  store i64 %r3024, ptr %t3025
  %r3026 = load i64, ptr %t3025
  %r3027 = load i64, ptr %t3009
  store i64 %r3027, ptr %t3028
  %r3029 = load i64, ptr %t2995
  store i64 %r3029, ptr %t3030
  %r3031 = load i64, ptr %t3028
  %r3032 = load i64, ptr %t3030
  %r3033 = call i64 @rt_wadd(i64 %r3031, i64 %r3032, i64 7)
  store i64 %r3033, ptr %t3034
  %r3035 = load i64, ptr %t3034
  %r3036 = call i64 @rt_s_reserve(i64 %r3026,i64 %r3035)
  store i64 %r3036, ptr %t3037
  %r3038 = load i64, ptr %t3002
  store i64 %r3038, ptr %t3039
  store i64 16, ptr %t3040
  %r3041 = load i64, ptr %t3039
  %r3042 = load i64, ptr %t3040
  %r3043 = call i64 @rt_wadd(i64 %r3041, i64 %r3042, i64 7)
  store i64 %r3043, ptr %t3044
  %r3045 = load i64, ptr %t3044
  %r3046 = call i64 @rt_peek(i64 %r3045)
  store i64 %r3046, ptr %t3047
  %r3048 = load i64, ptr %t3009
  store i64 %r3048, ptr %t3049
  %r3050 = load i64, ptr %t3047
  %r3051 = load i64, ptr %t3049
  %r3052 = call i64 @rt_wadd(i64 %r3050, i64 %r3051, i64 7)
  store i64 %r3052, ptr %t3053
  %r3054 = load i64, ptr %t3053
  %r3055 = load i64, ptr %t2985
  store i64 %r3055, ptr %t3056
  %r3057 = load i64, ptr %t3056
  %r3058 = call i64 @rt_sv_obj(i64 %r3057)
  store i64 %r3058, ptr %t3059
  store i64 16, ptr %t3060
  %r3061 = load i64, ptr %t3059
  %r3062 = load i64, ptr %t3060
  %r3063 = call i64 @rt_wadd(i64 %r3061, i64 %r3062, i64 7)
  store i64 %r3063, ptr %t3064
  %r3065 = load i64, ptr %t3064
  %r3066 = call i64 @rt_peek(i64 %r3065)
  store i64 %r3066, ptr %t3067
  %r3068 = load i64, ptr %t3067
  %r3069 = load i64, ptr %t2995
  store i64 %r3069, ptr %t3070
  %r3071 = load i64, ptr %t3070
  %r3072 = load i64, ptr %t3053
  %r3073 = load i64, ptr %t3067
  %r3074 = load i64, ptr %t3070
  %r3075 = call i64 @memcpy(i64 %r3072, i64 %r3073, i64 %r3074)
  store i64 %r3075, ptr %t3076
  store i64 0, ptr %t3020
  br label %L3023
L3023:
  %r3077 = load i64, ptr %t3002
  store i64 %r3077, ptr %t3078
  %r3079 = load i64, ptr %t3078
  %r3080 = load i64, ptr %t3009
  store i64 %r3080, ptr %t3081
  %r3082 = load i64, ptr %t2995
  store i64 %r3082, ptr %t3083
  %r3084 = load i64, ptr %t3081
  %r3085 = load i64, ptr %t3083
  %r3086 = call i64 @rt_wadd(i64 %r3084, i64 %r3085, i64 7)
  store i64 %r3086, ptr %t3087
  %r3088 = load i64, ptr %t3087
  %r3089 = call i64 @rt_poke(i64 %r3079,i64 %r3088)
  store i64 %r3089, ptr %t3090
  store i64 0, ptr %t3091
  %r3092 = load i64, ptr %t3091
  ret i64 %r3092
}
define i64 @rt_str_push_cstr(i64 %a80,i64 %a81) {
entry:
  %t3093 = alloca i64
  %t3094 = alloca i64
  %t3095 = alloca i64
  %t3097 = alloca i64
  %t3102 = alloca i64
  %t3104 = alloca i64
  %t3108 = alloca i64
  %t3111 = alloca i64
  %t3112 = alloca i64
  %t3117 = alloca i64
  %t3120 = alloca i64
  %t3124 = alloca i64
  %t3127 = alloca i64
  %t3130 = alloca i64
  %t3133 = alloca i64
  %t3136 = alloca i64
  %t3137 = alloca i64
  store i64 %a80, ptr %t3093
  store i64 %a81, ptr %t3094
  store i64 0, ptr %t3095
  %r3096 = load i64, ptr %t3095
  store i64 %r3096, ptr %t3097
  br label %L3098
L3098:
  %r3101 = load i64, ptr %t3094
  store i64 %r3101, ptr %t3102
  %r3103 = load i64, ptr %t3097
  store i64 %r3103, ptr %t3104
  %r3105 = load i64, ptr %t3102
  %r3106 = load i64, ptr %t3104
  %r3107 = call i64 @rt_wadd(i64 %r3105, i64 %r3106, i64 7)
  store i64 %r3107, ptr %t3108
  %r3109 = load i64, ptr %t3108
  %r3110 = call i64 @rt_peek8(i64 %r3109)
  store i64 %r3110, ptr %t3111
  store i64 0, ptr %t3112
  %r3113 = load i64, ptr %t3111
  %r3114 = load i64, ptr %t3112
  %r3115 = icmp ne i64 %r3113, %r3114
  %r3116 = zext i1 %r3115 to i64
  store i64 %r3116, ptr %t3117
  %r3118 = load i64, ptr %t3117
  %r3119 = icmp ne i64 %r3118, 0
  br i1 %r3119, label %L3099, label %L3100
L3099:
  store i64 1, ptr %t3120
  %r3121 = load i64, ptr %t3097
  %r3122 = load i64, ptr %t3120
  %r3123 = call i64 @rt_wadd(i64 %r3121, i64 %r3122, i64 7)
  store i64 %r3123, ptr %t3124
  %r3125 = load i64, ptr %t3124
  store i64 %r3125, ptr %t3097
  br label %L3098
L3100:
  %r3126 = load i64, ptr %t3093
  store i64 %r3126, ptr %t3127
  %r3128 = load i64, ptr %t3127
  %r3129 = load i64, ptr %t3094
  store i64 %r3129, ptr %t3130
  %r3131 = load i64, ptr %t3130
  %r3132 = load i64, ptr %t3097
  store i64 %r3132, ptr %t3133
  %r3134 = load i64, ptr %t3133
  %r3135 = call i64 @rt_s_append(i64 %r3128,i64 %r3131,i64 %r3134)
  store i64 %r3135, ptr %t3136
  store i64 0, ptr %t3137
  %r3138 = load i64, ptr %t3137
  ret i64 %r3138
}
define i64 @rt_push_digits(i64 %a82,i64 %a83) {
entry:
  %t3139 = alloca i64
  %t3140 = alloca i64
  %t3142 = alloca i64
  %t3143 = alloca i64
  %t3148 = alloca i64
  %t3156 = alloca i64
  %t3159 = alloca i64
  %t3160 = alloca i64
  %t3164 = alloca i64
  %t3167 = alloca i64
  %t3151 = alloca i64
  %t3169 = alloca i64
  %t3171 = alloca i64
  %t3173 = alloca i64
  %t3174 = alloca i64
  %t3178 = alloca i64
  %t3182 = alloca i64
  %t3185 = alloca i64
  store i64 %a82, ptr %t3139
  store i64 %a83, ptr %t3140
  %r3141 = load i64, ptr %t3140
  store i64 %r3141, ptr %t3142
  store i64 10, ptr %t3143
  %r3144 = load i64, ptr %t3142
  %r3145 = load i64, ptr %t3143
  %r3146 = icmp sge i64 %r3144, %r3145
  %r3147 = zext i1 %r3146 to i64
  store i64 %r3147, ptr %t3148
  %r3149 = load i64, ptr %t3148
  %r3150 = icmp ne i64 %r3149, 0
  store i64 zeroinitializer, ptr %t3151
  br i1 %r3150, label %L3152, label %L3154
L3152:
  %r3155 = load i64, ptr %t3139
  store i64 %r3155, ptr %t3156
  %r3157 = load i64, ptr %t3156
  %r3158 = load i64, ptr %t3140
  store i64 %r3158, ptr %t3159
  store i64 10, ptr %t3160
  %r3161 = load i64, ptr %t3159
  %r3162 = load i64, ptr %t3160
  %r3163 = call i64 @rt_wquotient(i64 %r3161, i64 %r3162, i64 7)
  store i64 %r3163, ptr %t3164
  %r3165 = load i64, ptr %t3164
  %r3166 = call i64 @rt_push_digits(i64 %r3157,i64 %r3165)
  store i64 %r3166, ptr %t3167
  store i64 0, ptr %t3151
  br label %L3154
L3154:
  %r3168 = load i64, ptr %t3139
  store i64 %r3168, ptr %t3169
  %r3170 = load i64, ptr %t3169
  store i64 48, ptr %t3171
  %r3172 = load i64, ptr %t3140
  store i64 %r3172, ptr %t3173
  store i64 10, ptr %t3174
  %r3175 = load i64, ptr %t3173
  %r3176 = load i64, ptr %t3174
  %r3177 = call i64 @rt_wremainder(i64 %r3175, i64 %r3176, i64 7)
  store i64 %r3177, ptr %t3178
  %r3179 = load i64, ptr %t3171
  %r3180 = load i64, ptr %t3178
  %r3181 = call i64 @rt_wadd(i64 %r3179, i64 %r3180, i64 7)
  store i64 %r3181, ptr %t3182
  %r3183 = load i64, ptr %t3182
  %r3184 = call i64 @rt_str_push_byte(i64 %r3170,i64 %r3183)
  store i64 %r3184, ptr %t3185
  ret i64 0
}
define i64 @rt_push_digits_neg(i64 %a84,i64 %a85) {
entry:
  %t3186 = alloca i64
  %t3187 = alloca i64
  %t3189 = alloca i64
  %t3190 = alloca i64
  %t3195 = alloca i64
  %t3203 = alloca i64
  %t3206 = alloca i64
  %t3207 = alloca i64
  %t3211 = alloca i64
  %t3214 = alloca i64
  %t3198 = alloca i64
  %t3216 = alloca i64
  %t3218 = alloca i64
  %t3220 = alloca i64
  %t3221 = alloca i64
  %t3225 = alloca i64
  %t3229 = alloca i64
  %t3232 = alloca i64
  store i64 %a84, ptr %t3186
  store i64 %a85, ptr %t3187
  %r3188 = load i64, ptr %t3187
  store i64 %r3188, ptr %t3189
  store i64 -10, ptr %t3190
  %r3191 = load i64, ptr %t3189
  %r3192 = load i64, ptr %t3190
  %r3193 = icmp sle i64 %r3191, %r3192
  %r3194 = zext i1 %r3193 to i64
  store i64 %r3194, ptr %t3195
  %r3196 = load i64, ptr %t3195
  %r3197 = icmp ne i64 %r3196, 0
  store i64 zeroinitializer, ptr %t3198
  br i1 %r3197, label %L3199, label %L3201
L3199:
  %r3202 = load i64, ptr %t3186
  store i64 %r3202, ptr %t3203
  %r3204 = load i64, ptr %t3203
  %r3205 = load i64, ptr %t3187
  store i64 %r3205, ptr %t3206
  store i64 10, ptr %t3207
  %r3208 = load i64, ptr %t3206
  %r3209 = load i64, ptr %t3207
  %r3210 = call i64 @rt_wquotient(i64 %r3208, i64 %r3209, i64 7)
  store i64 %r3210, ptr %t3211
  %r3212 = load i64, ptr %t3211
  %r3213 = call i64 @rt_push_digits_neg(i64 %r3204,i64 %r3212)
  store i64 %r3213, ptr %t3214
  store i64 0, ptr %t3198
  br label %L3201
L3201:
  %r3215 = load i64, ptr %t3186
  store i64 %r3215, ptr %t3216
  %r3217 = load i64, ptr %t3216
  store i64 48, ptr %t3218
  %r3219 = load i64, ptr %t3187
  store i64 %r3219, ptr %t3220
  store i64 10, ptr %t3221
  %r3222 = load i64, ptr %t3220
  %r3223 = load i64, ptr %t3221
  %r3224 = call i64 @rt_wremainder(i64 %r3222, i64 %r3223, i64 7)
  store i64 %r3224, ptr %t3225
  %r3226 = load i64, ptr %t3218
  %r3227 = load i64, ptr %t3225
  %r3228 = call i64 @rt_wsub(i64 %r3226, i64 %r3227, i64 7)
  store i64 %r3228, ptr %t3229
  %r3230 = load i64, ptr %t3229
  %r3231 = call i64 @rt_str_push_byte(i64 %r3217,i64 %r3230)
  store i64 %r3231, ptr %t3232
  ret i64 0
}
define i64 @rt_push_digits_unsigned(i64 %a86,i64 %a87) {
entry:
  %t3233 = alloca i64
  %t3234 = alloca i64
  %t3236 = alloca i64
  %t3237 = alloca i64
  %t3242 = alloca i64
  %t3250 = alloca i64
  %t3253 = alloca i64
  %t3256 = alloca i64
  %t3245 = alloca i64
  %t3259 = alloca i64
  %t3263 = alloca i64
  %t3265 = alloca i64
  %t3267 = alloca i64
  %t3271 = alloca i64
  %t3273 = alloca i64
  %t3275 = alloca i64
  %t3278 = alloca i64
  %t3281 = alloca i64
  %t3283 = alloca i64
  %t3285 = alloca i64
  %t3287 = alloca i64
  %t3291 = alloca i64
  %t3294 = alloca i64
  store i64 %a86, ptr %t3233
  store i64 %a87, ptr %t3234
  %r3235 = load i64, ptr %t3234
  store i64 %r3235, ptr %t3236
  store i64 0, ptr %t3237
  %r3238 = load i64, ptr %t3236
  %r3239 = load i64, ptr %t3237
  %r3240 = icmp sge i64 %r3238, %r3239
  %r3241 = zext i1 %r3240 to i64
  store i64 %r3241, ptr %t3242
  %r3243 = load i64, ptr %t3242
  %r3244 = icmp ne i64 %r3243, 0
  store i64 zeroinitializer, ptr %t3245
  br i1 %r3244, label %L3246, label %L3248
L3246:
  %r3249 = load i64, ptr %t3233
  store i64 %r3249, ptr %t3250
  %r3251 = load i64, ptr %t3250
  %r3252 = load i64, ptr %t3234
  store i64 %r3252, ptr %t3253
  %r3254 = load i64, ptr %t3253
  %r3255 = call i64 @rt_push_digits(i64 %r3251,i64 %r3254)
  store i64 %r3255, ptr %t3256
  ret i64 0
L3257:
  store i64 0, ptr %t3245
  br label %L3248
L3248:
  %r3258 = load i64, ptr %t3234
  store i64 %r3258, ptr %t3259
  %r3260 = load i64, ptr %t3259
  %r3261 = load i64, ptr %t3259
  %r3262 = call i64 @tr_udiv10(i64 %r3261)
  store i64 %r3262, ptr %t3263
  %r3264 = load i64, ptr %t3263
  store i64 %r3264, ptr %t3265
  %r3266 = load i64, ptr %t3234
  store i64 %r3266, ptr %t3267
  %r3268 = load i64, ptr %t3267
  %r3269 = load i64, ptr %t3267
  %r3270 = call i64 @tr_urem10(i64 %r3269)
  store i64 %r3270, ptr %t3271
  %r3272 = load i64, ptr %t3271
  store i64 %r3272, ptr %t3273
  %r3274 = load i64, ptr %t3233
  store i64 %r3274, ptr %t3275
  %r3276 = load i64, ptr %t3275
  %r3277 = load i64, ptr %t3265
  store i64 %r3277, ptr %t3278
  %r3279 = load i64, ptr %t3278
  %r3280 = call i64 @rt_push_digits(i64 %r3276,i64 %r3279)
  store i64 %r3280, ptr %t3281
  %r3282 = load i64, ptr %t3233
  store i64 %r3282, ptr %t3283
  %r3284 = load i64, ptr %t3283
  store i64 48, ptr %t3285
  %r3286 = load i64, ptr %t3273
  store i64 %r3286, ptr %t3287
  %r3288 = load i64, ptr %t3285
  %r3289 = load i64, ptr %t3287
  %r3290 = call i64 @rt_wadd(i64 %r3288, i64 %r3289, i64 7)
  store i64 %r3290, ptr %t3291
  %r3292 = load i64, ptr %t3291
  %r3293 = call i64 @rt_str_push_byte(i64 %r3284,i64 %r3292)
  store i64 %r3293, ptr %t3294
  ret i64 0
}
define i64 @rt_push_float(i64 %a88,i64 %a89,i64 %a90) {
entry:
  %t3295 = alloca i64
  %t3296 = alloca i64
  %t3297 = alloca i64
  %t3299 = alloca i64
  %t3301 = alloca i64
  %t3303 = alloca i64
  %t3304 = alloca i64
  %t3309 = alloca i64
  %t3317 = alloca i64
  %t3321 = alloca i64
  %t3312 = alloca i64
  %t3324 = alloca i64
  %t3328 = alloca i64
  %t3330 = alloca i64
  %t3332 = alloca i64
  %t3333 = alloca i64
  %t3338 = alloca i64
  %t3346 = alloca i64
  %t3348 = alloca i64
  %t3351 = alloca i64
  %t3353 = alloca i64
  %t3355 = alloca i64
  %t3358 = alloca i64
  %t3360 = alloca i64
  %t3362 = alloca i64
  %t3365 = alloca i64
  %t3341 = alloca i64
  %t3368 = alloca i64
  %t3369 = alloca i64
  %t3374 = alloca i64
  %t3382 = alloca i64
  %t3384 = alloca i64
  %t3387 = alloca i64
  %t3377 = alloca i64
  %t3389 = alloca i64
  %t3390 = alloca i64
  %t3395 = alloca i64
  %t3403 = alloca i64
  %t3405 = alloca i64
  %t3408 = alloca i64
  %t3410 = alloca i64
  %t3412 = alloca i64
  %t3415 = alloca i64
  %t3417 = alloca i64
  %t3419 = alloca i64
  %t3422 = alloca i64
  %t3398 = alloca i64
  %t3424 = alloca i64
  %t3426 = alloca i64
  %t3429 = alloca i64
  %t3431 = alloca i64
  %t3432 = alloca i64
  %t3434 = alloca i64
  %t3435 = alloca i64
  %t3437 = alloca i64
  %t3442 = alloca i64
  %t3446 = alloca i64
  %t3448 = alloca i64
  %t3451 = alloca i64
  %t3454 = alloca i64
  %t3461 = alloca i64
  %t3463 = alloca i64
  %t3467 = alloca i64
  %t3469 = alloca i64
  %t3471 = alloca i64
  %t3474 = alloca i64
  %t3477 = alloca i64
  %t3483 = alloca i64
  %t3485 = alloca i64
  %t3487 = alloca i64
  %t3488 = alloca i64
  %t3493 = alloca i64
  %t3495 = alloca i64
  %t3501 = alloca i64
  %t3502 = alloca i64
  %t3507 = alloca i64
  %t3515 = alloca i64
  %t3517 = alloca i64
  %t3521 = alloca i64
  %t3511 = alloca i64
  %t3524 = alloca i64
  %t3527 = alloca i64
  %t3530 = alloca i64
  %t3532 = alloca i64
  store i64 %a88, ptr %t3295
  store i64 %a89, ptr %t3296
  store i64 %a90, ptr %t3297
  %r3298 = load i64, ptr %t3296
  store i64 %r3298, ptr %t3299
  %r3300 = load i64, ptr %t3299
  store i64 %r3300, ptr %t3301
  %r3302 = load i64, ptr %t3297
  store i64 %r3302, ptr %t3303
  store i64 0, ptr %t3304
  %r3305 = load i64, ptr %t3303
  %r3306 = load i64, ptr %t3304
  %r3307 = icmp ne i64 %r3305, %r3306
  %r3308 = zext i1 %r3307 to i64
  store i64 %r3308, ptr %t3309
  %r3310 = load i64, ptr %t3309
  %r3311 = icmp ne i64 %r3310, 0
  store i64 zeroinitializer, ptr %t3312
  br i1 %r3311, label %L3313, label %L3315
L3313:
  %r3316 = load i64, ptr %t3296
  store i64 %r3316, ptr %t3317
  %r3318 = load i64, ptr %t3317
  %r3319 = load i64, ptr %t3317
  %r3320 = call i64 @tr_fwiden(i64 %r3319)
  store i64 %r3320, ptr %t3321
  %r3322 = load i64, ptr %t3321
  store i64 %r3322, ptr %t3301
  store i64 0, ptr %t3312
  br label %L3315
L3315:
  %r3323 = load i64, ptr %t3301
  store i64 %r3323, ptr %t3324
  %r3325 = load i64, ptr %t3324
  %r3326 = load i64, ptr %t3324
  %r3327 = call i64 @tr_fclass(i64 %r3326)
  store i64 %r3327, ptr %t3328
  %r3329 = load i64, ptr %t3328
  store i64 %r3329, ptr %t3330
  %r3331 = load i64, ptr %t3330
  store i64 %r3331, ptr %t3332
  store i64 1, ptr %t3333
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
  %r3345 = load i64, ptr %t3295
  store i64 %r3345, ptr %t3346
  %r3347 = load i64, ptr %t3346
  store i64 78, ptr %t3348
  %r3349 = load i64, ptr %t3348
  %r3350 = call i64 @rt_str_push_byte(i64 %r3347,i64 %r3349)
  store i64 %r3350, ptr %t3351
  %r3352 = load i64, ptr %t3295
  store i64 %r3352, ptr %t3353
  %r3354 = load i64, ptr %t3353
  store i64 97, ptr %t3355
  %r3356 = load i64, ptr %t3355
  %r3357 = call i64 @rt_str_push_byte(i64 %r3354,i64 %r3356)
  store i64 %r3357, ptr %t3358
  %r3359 = load i64, ptr %t3295
  store i64 %r3359, ptr %t3360
  %r3361 = load i64, ptr %t3360
  store i64 78, ptr %t3362
  %r3363 = load i64, ptr %t3362
  %r3364 = call i64 @rt_str_push_byte(i64 %r3361,i64 %r3363)
  store i64 %r3364, ptr %t3365
  ret i64 0
L3366:
  store i64 0, ptr %t3341
  br label %L3344
L3344:
  %r3367 = load i64, ptr %t3330
  store i64 %r3367, ptr %t3368
  store i64 3, ptr %t3369
  %r3370 = load i64, ptr %t3368
  %r3371 = load i64, ptr %t3369
  %r3372 = icmp eq i64 %r3370, %r3371
  %r3373 = zext i1 %r3372 to i64
  store i64 %r3373, ptr %t3374
  %r3375 = load i64, ptr %t3374
  %r3376 = icmp ne i64 %r3375, 0
  store i64 zeroinitializer, ptr %t3377
  br i1 %r3376, label %L3378, label %L3380
L3378:
  %r3381 = load i64, ptr %t3295
  store i64 %r3381, ptr %t3382
  %r3383 = load i64, ptr %t3382
  store i64 45, ptr %t3384
  %r3385 = load i64, ptr %t3384
  %r3386 = call i64 @rt_str_push_byte(i64 %r3383,i64 %r3385)
  store i64 %r3386, ptr %t3387
  store i64 0, ptr %t3377
  br label %L3380
L3380:
  %r3388 = load i64, ptr %t3330
  store i64 %r3388, ptr %t3389
  store i64 2, ptr %t3390
  %r3391 = load i64, ptr %t3389
  %r3392 = load i64, ptr %t3390
  %r3393 = icmp sge i64 %r3391, %r3392
  %r3394 = zext i1 %r3393 to i64
  store i64 %r3394, ptr %t3395
  %r3396 = load i64, ptr %t3395
  %r3397 = icmp ne i64 %r3396, 0
  store i64 zeroinitializer, ptr %t3398
  br i1 %r3397, label %L3399, label %L3401
L3399:
  %r3402 = load i64, ptr %t3295
  store i64 %r3402, ptr %t3403
  %r3404 = load i64, ptr %t3403
  store i64 105, ptr %t3405
  %r3406 = load i64, ptr %t3405
  %r3407 = call i64 @rt_str_push_byte(i64 %r3404,i64 %r3406)
  store i64 %r3407, ptr %t3408
  %r3409 = load i64, ptr %t3295
  store i64 %r3409, ptr %t3410
  %r3411 = load i64, ptr %t3410
  store i64 110, ptr %t3412
  %r3413 = load i64, ptr %t3412
  %r3414 = call i64 @rt_str_push_byte(i64 %r3411,i64 %r3413)
  store i64 %r3414, ptr %t3415
  %r3416 = load i64, ptr %t3295
  store i64 %r3416, ptr %t3417
  %r3418 = load i64, ptr %t3417
  store i64 102, ptr %t3419
  %r3420 = load i64, ptr %t3419
  %r3421 = call i64 @rt_str_push_byte(i64 %r3418,i64 %r3420)
  store i64 %r3421, ptr %t3422
  ret i64 0
L3423:
  store i64 0, ptr %t3398
  br label %L3401
L3401:
  store i64 0, ptr %t3424
  %r3425 = load i64, ptr %t3424
  store i64 48, ptr %t3426
  %r3427 = load i64, ptr %t3426
  %r3428 = call i64 @rt_resize(i64 %r3425,i64 %r3427)
  store i64 %r3428, ptr %t3429
  %r3430 = load i64, ptr %t3429
  store i64 %r3430, ptr %t3431
  store i64 1, ptr %t3432
  %r3433 = load i64, ptr %t3432
  store i64 %r3433, ptr %t3434
  store i64 1, ptr %t3435
  %r3436 = load i64, ptr %t3435
  store i64 %r3436, ptr %t3437
  br label %L3438
L3438:
  %r3441 = load i64, ptr %t3437
  store i64 %r3441, ptr %t3442
  %r3443 = load i64, ptr %t3442
  %r3444 = icmp ne i64 %r3443, 0
  br i1 %r3444, label %L3439, label %L3440
L3439:
  %r3445 = load i64, ptr %t3431
  store i64 %r3445, ptr %t3446
  %r3447 = load i64, ptr %t3446
  store i64 48, ptr %t3448
  %r3449 = load i64, ptr %t3448
  %r3450 = load i64, ptr %t3434
  store i64 %r3450, ptr %t3451
  %r3452 = load i64, ptr %t3451
  %r3453 = load i64, ptr %t3301
  store i64 %r3453, ptr %t3454
  %r3455 = load i64, ptr %t3454
  %r3456 = load i64, ptr %t3446
  %r3457 = load i64, ptr %t3448
  %r3458 = load i64, ptr %t3451
  %r3459 = load i64, ptr %t3454
  %r3460 = call i64 @tr_fmt_g(i64 %r3456, i64 %r3457, i64 %r3458, i64 %r3459)
  store i64 %r3460, ptr %t3461
  %r3462 = load i64, ptr %t3431
  store i64 %r3462, ptr %t3463
  %r3464 = load i64, ptr %t3463
  %r3465 = load i64, ptr %t3463
  %r3466 = call i64 @tr_strtod(i64 %r3465)
  store i64 %r3466, ptr %t3467
  %r3468 = load i64, ptr %t3467
  store i64 %r3468, ptr %t3469
  %r3470 = load i64, ptr %t3469
  store i64 %r3470, ptr %t3471
  %r3472 = load i64, ptr %t3471
  %r3473 = load i64, ptr %t3301
  store i64 %r3473, ptr %t3474
  %r3475 = load i64, ptr %t3474
  %r3476 = load i64, ptr %t3297
  store i64 %r3476, ptr %t3477
  %r3478 = load i64, ptr %t3477
  %r3479 = load i64, ptr %t3471
  %r3480 = load i64, ptr %t3474
  %r3481 = load i64, ptr %t3477
  %r3482 = call i64 @tr_fsame(i64 %r3479, i64 %r3480, i64 %r3481)
  store i64 %r3482, ptr %t3483
  %r3484 = load i64, ptr %t3483
  store i64 %r3484, ptr %t3485
  %r3486 = load i64, ptr %t3485
  store i64 %r3486, ptr %t3487
  store i64 0, ptr %t3488
  %r3489 = load i64, ptr %t3487
  %r3490 = load i64, ptr %t3488
  %r3491 = icmp ne i64 %r3489, %r3490
  %r3492 = zext i1 %r3491 to i64
  store i64 %r3492, ptr %t3493
  %r3494 = load i64, ptr %t3493
  store i64 %r3494, ptr %t3495
  %r3496 = load i64, ptr %t3495
  %r3497 = icmp ne i64 %r3496, 0
  br i1 %r3497, label %L3499, label %L3498
L3498:
  %r3500 = load i64, ptr %t3434
  store i64 %r3500, ptr %t3501
  store i64 17, ptr %t3502
  %r3503 = load i64, ptr %t3501
  %r3504 = load i64, ptr %t3502
  %r3505 = icmp sge i64 %r3503, %r3504
  %r3506 = zext i1 %r3505 to i64
  store i64 %r3506, ptr %t3507
  %r3508 = load i64, ptr %t3507
  store i64 %r3508, ptr %t3495
  br label %L3499
L3499:
  %r3509 = load i64, ptr %t3495
  %r3510 = icmp ne i64 %r3509, 0
  store i64 zeroinitializer, ptr %t3511
  br i1 %r3510, label %L3512, label %L3513
L3512:
  store i64 0, ptr %t3515
  %r3516 = load i64, ptr %t3515
  store i64 %r3516, ptr %t3437
  store i64 0, ptr %t3511
  br label %L3514
L3513:
  store i64 1, ptr %t3517
  %r3518 = load i64, ptr %t3434
  %r3519 = load i64, ptr %t3517
  %r3520 = call i64 @rt_wadd(i64 %r3518, i64 %r3519, i64 7)
  store i64 %r3520, ptr %t3521
  %r3522 = load i64, ptr %t3521
  store i64 %r3522, ptr %t3434
  store i64 0, ptr %t3511
  br label %L3514
L3514:
  br label %L3438
L3440:
  %r3523 = load i64, ptr %t3295
  store i64 %r3523, ptr %t3524
  %r3525 = load i64, ptr %t3524
  %r3526 = load i64, ptr %t3431
  store i64 %r3526, ptr %t3527
  %r3528 = load i64, ptr %t3527
  %r3529 = call i64 @rt_str_push_cstr(i64 %r3525,i64 %r3528)
  store i64 %r3529, ptr %t3530
  %r3531 = load i64, ptr %t3431
  store i64 %r3531, ptr %t3532
  %r3533 = load i64, ptr %t3532
  %r3534 = load i64, ptr %t3532
  call void @free(i64 %r3534)
  ret i64 0
}
define i64 @rt_str_push_value(i64 %a91,i64 %a92,i64 %a93) {
entry:
  %t3535 = alloca i64
  %t3536 = alloca i64
  %t3537 = alloca i64
  %t3539 = alloca i64
  %t3540 = alloca i64
  %t3545 = alloca i64
  %t3553 = alloca i64
  %t3556 = alloca i64
  %t3559 = alloca i64
  %t3548 = alloca i64
  %t3563 = alloca i64
  %t3564 = alloca i64
  %t3569 = alloca i64
  %t3577 = alloca i64
  %t3580 = alloca i64
  %t3583 = alloca i64
  %t3572 = alloca i64
  %t3587 = alloca i64
  %t3588 = alloca i64
  %t3593 = alloca i64
  %t3601 = alloca i64
  %t3602 = alloca i64
  %t3607 = alloca i64
  %t3615 = alloca i64
  %t3617 = alloca i64
  %t3620 = alloca i64
  %t3622 = alloca i64
  %t3624 = alloca i64
  %t3627 = alloca i64
  %t3629 = alloca i64
  %t3631 = alloca i64
  %t3634 = alloca i64
  %t3636 = alloca i64
  %t3638 = alloca i64
  %t3641 = alloca i64
  %t3643 = alloca i64
  %t3645 = alloca i64
  %t3648 = alloca i64
  %t3650 = alloca i64
  %t3652 = alloca i64
  %t3655 = alloca i64
  %t3657 = alloca i64
  %t3659 = alloca i64
  %t3662 = alloca i64
  %t3664 = alloca i64
  %t3666 = alloca i64
  %t3669 = alloca i64
  %t3671 = alloca i64
  %t3673 = alloca i64
  %t3676 = alloca i64
  %t3610 = alloca i64
  %t3677 = alloca i64
  %t3596 = alloca i64
  %t3681 = alloca i64
  %t3682 = alloca i64
  %t3687 = alloca i64
  %t3695 = alloca i64
  %t3698 = alloca i64
  %t3701 = alloca i64
  %t3702 = alloca i64
  %t3690 = alloca i64
  %t3706 = alloca i64
  %t3707 = alloca i64
  %t3712 = alloca i64
  %t3720 = alloca i64
  %t3723 = alloca i64
  %t3725 = alloca i64
  %t3728 = alloca i64
  %t3729 = alloca i64
  %t3715 = alloca i64
  %t3733 = alloca i64
  %t3734 = alloca i64
  %t3739 = alloca i64
  %t3747 = alloca i64
  %t3750 = alloca i64
  %t3752 = alloca i64
  %t3755 = alloca i64
  %t3756 = alloca i64
  %t3742 = alloca i64
  %t3760 = alloca i64
  %t3761 = alloca i64
  %t3766 = alloca i64
  %t3774 = alloca i64
  %t3776 = alloca i64
  %t3779 = alloca i64
  %t3781 = alloca i64
  %t3784 = alloca i64
  %t3787 = alloca i64
  %t3788 = alloca i64
  %t3769 = alloca i64
  %t3792 = alloca i64
  %t3795 = alloca i64
  %t3798 = alloca i64
  %t3799 = alloca i64
  store i64 %a91, ptr %t3535
  store i64 %a92, ptr %t3536
  store i64 %a93, ptr %t3537
  %r3538 = load i64, ptr %t3536
  store i64 %r3538, ptr %t3539
  store i64 3, ptr %t3540
  %r3541 = load i64, ptr %t3539
  %r3542 = load i64, ptr %t3540
  %r3543 = icmp eq i64 %r3541, %r3542
  %r3544 = zext i1 %r3543 to i64
  store i64 %r3544, ptr %t3545
  %r3546 = load i64, ptr %t3545
  %r3547 = icmp ne i64 %r3546, 0
  store i64 zeroinitializer, ptr %t3548
  br i1 %r3547, label %L3549, label %L3551
L3549:
  %r3552 = load i64, ptr %t3535
  store i64 %r3552, ptr %t3553
  %r3554 = load i64, ptr %t3553
  %r3555 = load i64, ptr %t3537
  store i64 %r3555, ptr %t3556
  %r3557 = load i64, ptr %t3556
  %r3558 = call i64 @rt_str_push_handle(i64 %r3554,i64 %r3557)
  store i64 %r3558, ptr %t3559
  %r3560 = load i64, ptr %t3559
  ret i64 %r3560
L3561:
  store i64 0, ptr %t3548
  br label %L3551
L3551:
  %r3562 = load i64, ptr %t3536
  store i64 %r3562, ptr %t3563
  store i64 2, ptr %t3564
  %r3565 = load i64, ptr %t3563
  %r3566 = load i64, ptr %t3564
  %r3567 = icmp eq i64 %r3565, %r3566
  %r3568 = zext i1 %r3567 to i64
  store i64 %r3568, ptr %t3569
  %r3570 = load i64, ptr %t3569
  %r3571 = icmp ne i64 %r3570, 0
  store i64 zeroinitializer, ptr %t3572
  br i1 %r3571, label %L3573, label %L3575
L3573:
  %r3576 = load i64, ptr %t3535
  store i64 %r3576, ptr %t3577
  %r3578 = load i64, ptr %t3577
  %r3579 = load i64, ptr %t3537
  store i64 %r3579, ptr %t3580
  %r3581 = load i64, ptr %t3580
  %r3582 = call i64 @rt_str_push_char(i64 %r3578,i64 %r3581)
  store i64 %r3582, ptr %t3583
  %r3584 = load i64, ptr %t3583
  ret i64 %r3584
L3585:
  store i64 0, ptr %t3572
  br label %L3575
L3575:
  %r3586 = load i64, ptr %t3536
  store i64 %r3586, ptr %t3587
  store i64 1, ptr %t3588
  %r3589 = load i64, ptr %t3587
  %r3590 = load i64, ptr %t3588
  %r3591 = icmp eq i64 %r3589, %r3590
  %r3592 = zext i1 %r3591 to i64
  store i64 %r3592, ptr %t3593
  %r3594 = load i64, ptr %t3593
  %r3595 = icmp ne i64 %r3594, 0
  store i64 zeroinitializer, ptr %t3596
  br i1 %r3595, label %L3597, label %L3599
L3597:
  %r3600 = load i64, ptr %t3537
  store i64 %r3600, ptr %t3601
  store i64 0, ptr %t3602
  %r3603 = load i64, ptr %t3601
  %r3604 = load i64, ptr %t3602
  %r3605 = icmp ne i64 %r3603, %r3604
  %r3606 = zext i1 %r3605 to i64
  store i64 %r3606, ptr %t3607
  %r3608 = load i64, ptr %t3607
  %r3609 = icmp ne i64 %r3608, 0
  store i64 zeroinitializer, ptr %t3610
  br i1 %r3609, label %L3611, label %L3612
L3611:
  %r3614 = load i64, ptr %t3535
  store i64 %r3614, ptr %t3615
  %r3616 = load i64, ptr %t3615
  store i64 116, ptr %t3617
  %r3618 = load i64, ptr %t3617
  %r3619 = call i64 @rt_str_push_byte(i64 %r3616,i64 %r3618)
  store i64 %r3619, ptr %t3620
  %r3621 = load i64, ptr %t3535
  store i64 %r3621, ptr %t3622
  %r3623 = load i64, ptr %t3622
  store i64 114, ptr %t3624
  %r3625 = load i64, ptr %t3624
  %r3626 = call i64 @rt_str_push_byte(i64 %r3623,i64 %r3625)
  store i64 %r3626, ptr %t3627
  %r3628 = load i64, ptr %t3535
  store i64 %r3628, ptr %t3629
  %r3630 = load i64, ptr %t3629
  store i64 117, ptr %t3631
  %r3632 = load i64, ptr %t3631
  %r3633 = call i64 @rt_str_push_byte(i64 %r3630,i64 %r3632)
  store i64 %r3633, ptr %t3634
  %r3635 = load i64, ptr %t3535
  store i64 %r3635, ptr %t3636
  %r3637 = load i64, ptr %t3636
  store i64 101, ptr %t3638
  %r3639 = load i64, ptr %t3638
  %r3640 = call i64 @rt_str_push_byte(i64 %r3637,i64 %r3639)
  store i64 %r3640, ptr %t3641
  store i64 0, ptr %t3610
  br label %L3613
L3612:
  %r3642 = load i64, ptr %t3535
  store i64 %r3642, ptr %t3643
  %r3644 = load i64, ptr %t3643
  store i64 102, ptr %t3645
  %r3646 = load i64, ptr %t3645
  %r3647 = call i64 @rt_str_push_byte(i64 %r3644,i64 %r3646)
  store i64 %r3647, ptr %t3648
  %r3649 = load i64, ptr %t3535
  store i64 %r3649, ptr %t3650
  %r3651 = load i64, ptr %t3650
  store i64 97, ptr %t3652
  %r3653 = load i64, ptr %t3652
  %r3654 = call i64 @rt_str_push_byte(i64 %r3651,i64 %r3653)
  store i64 %r3654, ptr %t3655
  %r3656 = load i64, ptr %t3535
  store i64 %r3656, ptr %t3657
  %r3658 = load i64, ptr %t3657
  store i64 108, ptr %t3659
  %r3660 = load i64, ptr %t3659
  %r3661 = call i64 @rt_str_push_byte(i64 %r3658,i64 %r3660)
  store i64 %r3661, ptr %t3662
  %r3663 = load i64, ptr %t3535
  store i64 %r3663, ptr %t3664
  %r3665 = load i64, ptr %t3664
  store i64 115, ptr %t3666
  %r3667 = load i64, ptr %t3666
  %r3668 = call i64 @rt_str_push_byte(i64 %r3665,i64 %r3667)
  store i64 %r3668, ptr %t3669
  %r3670 = load i64, ptr %t3535
  store i64 %r3670, ptr %t3671
  %r3672 = load i64, ptr %t3671
  store i64 101, ptr %t3673
  %r3674 = load i64, ptr %t3673
  %r3675 = call i64 @rt_str_push_byte(i64 %r3672,i64 %r3674)
  store i64 %r3675, ptr %t3676
  store i64 0, ptr %t3610
  br label %L3613
L3613:
  store i64 0, ptr %t3677
  %r3678 = load i64, ptr %t3677
  ret i64 %r3678
L3679:
  store i64 0, ptr %t3596
  br label %L3599
L3599:
  %r3680 = load i64, ptr %t3536
  store i64 %r3680, ptr %t3681
  store i64 111, ptr %t3682
  %r3683 = load i64, ptr %t3681
  %r3684 = load i64, ptr %t3682
  %r3685 = icmp eq i64 %r3683, %r3684
  %r3686 = zext i1 %r3685 to i64
  store i64 %r3686, ptr %t3687
  %r3688 = load i64, ptr %t3687
  %r3689 = icmp ne i64 %r3688, 0
  store i64 zeroinitializer, ptr %t3690
  br i1 %r3689, label %L3691, label %L3693
L3691:
  %r3694 = load i64, ptr %t3535
  store i64 %r3694, ptr %t3695
  %r3696 = load i64, ptr %t3695
  %r3697 = load i64, ptr %t3537
  store i64 %r3697, ptr %t3698
  %r3699 = load i64, ptr %t3698
  %r3700 = call i64 @rt_push_digits_unsigned(i64 %r3696,i64 %r3699)
  store i64 %r3700, ptr %t3701
  store i64 0, ptr %t3702
  %r3703 = load i64, ptr %t3702
  ret i64 %r3703
L3704:
  store i64 0, ptr %t3690
  br label %L3693
L3693:
  %r3705 = load i64, ptr %t3536
  store i64 %r3705, ptr %t3706
  store i64 112, ptr %t3707
  %r3708 = load i64, ptr %t3706
  %r3709 = load i64, ptr %t3707
  %r3710 = icmp eq i64 %r3708, %r3709
  %r3711 = zext i1 %r3710 to i64
  store i64 %r3711, ptr %t3712
  %r3713 = load i64, ptr %t3712
  %r3714 = icmp ne i64 %r3713, 0
  store i64 zeroinitializer, ptr %t3715
  br i1 %r3714, label %L3716, label %L3718
L3716:
  %r3719 = load i64, ptr %t3535
  store i64 %r3719, ptr %t3720
  %r3721 = load i64, ptr %t3720
  %r3722 = load i64, ptr %t3537
  store i64 %r3722, ptr %t3723
  %r3724 = load i64, ptr %t3723
  store i64 1, ptr %t3725
  %r3726 = load i64, ptr %t3725
  %r3727 = call i64 @rt_push_float(i64 %r3721,i64 %r3724,i64 %r3726)
  store i64 %r3727, ptr %t3728
  store i64 0, ptr %t3729
  %r3730 = load i64, ptr %t3729
  ret i64 %r3730
L3731:
  store i64 0, ptr %t3715
  br label %L3718
L3718:
  %r3732 = load i64, ptr %t3536
  store i64 %r3732, ptr %t3733
  store i64 113, ptr %t3734
  %r3735 = load i64, ptr %t3733
  %r3736 = load i64, ptr %t3734
  %r3737 = icmp eq i64 %r3735, %r3736
  %r3738 = zext i1 %r3737 to i64
  store i64 %r3738, ptr %t3739
  %r3740 = load i64, ptr %t3739
  %r3741 = icmp ne i64 %r3740, 0
  store i64 zeroinitializer, ptr %t3742
  br i1 %r3741, label %L3743, label %L3745
L3743:
  %r3746 = load i64, ptr %t3535
  store i64 %r3746, ptr %t3747
  %r3748 = load i64, ptr %t3747
  %r3749 = load i64, ptr %t3537
  store i64 %r3749, ptr %t3750
  %r3751 = load i64, ptr %t3750
  store i64 0, ptr %t3752
  %r3753 = load i64, ptr %t3752
  %r3754 = call i64 @rt_push_float(i64 %r3748,i64 %r3751,i64 %r3753)
  store i64 %r3754, ptr %t3755
  store i64 0, ptr %t3756
  %r3757 = load i64, ptr %t3756
  ret i64 %r3757
L3758:
  store i64 0, ptr %t3742
  br label %L3745
L3745:
  %r3759 = load i64, ptr %t3537
  store i64 %r3759, ptr %t3760
  store i64 0, ptr %t3761
  %r3762 = load i64, ptr %t3760
  %r3763 = load i64, ptr %t3761
  %r3764 = icmp slt i64 %r3762, %r3763
  %r3765 = zext i1 %r3764 to i64
  store i64 %r3765, ptr %t3766
  %r3767 = load i64, ptr %t3766
  %r3768 = icmp ne i64 %r3767, 0
  store i64 zeroinitializer, ptr %t3769
  br i1 %r3768, label %L3770, label %L3772
L3770:
  %r3773 = load i64, ptr %t3535
  store i64 %r3773, ptr %t3774
  %r3775 = load i64, ptr %t3774
  store i64 45, ptr %t3776
  %r3777 = load i64, ptr %t3776
  %r3778 = call i64 @rt_str_push_byte(i64 %r3775,i64 %r3777)
  store i64 %r3778, ptr %t3779
  %r3780 = load i64, ptr %t3535
  store i64 %r3780, ptr %t3781
  %r3782 = load i64, ptr %t3781
  %r3783 = load i64, ptr %t3537
  store i64 %r3783, ptr %t3784
  %r3785 = load i64, ptr %t3784
  %r3786 = call i64 @rt_push_digits_neg(i64 %r3782,i64 %r3785)
  store i64 %r3786, ptr %t3787
  store i64 0, ptr %t3788
  %r3789 = load i64, ptr %t3788
  ret i64 %r3789
L3790:
  store i64 0, ptr %t3769
  br label %L3772
L3772:
  %r3791 = load i64, ptr %t3535
  store i64 %r3791, ptr %t3792
  %r3793 = load i64, ptr %t3792
  %r3794 = load i64, ptr %t3537
  store i64 %r3794, ptr %t3795
  %r3796 = load i64, ptr %t3795
  %r3797 = call i64 @rt_push_digits(i64 %r3793,i64 %r3796)
  store i64 %r3797, ptr %t3798
  store i64 0, ptr %t3799
  %r3800 = load i64, ptr %t3799
  ret i64 %r3800
}
define i64 @rt_str_equal(i64 %a94,i64 %a95) {
entry:
  %t3801 = alloca i64
  %t3802 = alloca i64
  %t3804 = alloca i64
  %t3807 = alloca i64
  %t3809 = alloca i64
  %t3811 = alloca i64
  %t3814 = alloca i64
  %t3816 = alloca i64
  %t3818 = alloca i64
  %t3821 = alloca i64
  %t3823 = alloca i64
  %t3825 = alloca i64
  %t3827 = alloca i64
  %t3830 = alloca i64
  %t3835 = alloca i64
  %t3842 = alloca i64
  %t3838 = alloca i64
  %t3846 = alloca i64
  %t3847 = alloca i64
  %t3852 = alloca i64
  %t3859 = alloca i64
  %t3855 = alloca i64
  %t3863 = alloca i64
  %t3864 = alloca i64
  %t3868 = alloca i64
  %t3871 = alloca i64
  %t3874 = alloca i64
  %t3875 = alloca i64
  %t3879 = alloca i64
  %t3882 = alloca i64
  %t3885 = alloca i64
  %t3892 = alloca i64
  %t3894 = alloca i64
  %t3896 = alloca i64
  %t3897 = alloca i64
  %t3902 = alloca i64
  %t3909 = alloca i64
  %t3905 = alloca i64
  %t3912 = alloca i64
  store i64 %a94, ptr %t3801
  store i64 %a95, ptr %t3802
  %r3803 = load i64, ptr %t3801
  store i64 %r3803, ptr %t3804
  %r3805 = load i64, ptr %t3804
  %r3806 = call i64 @rt_sv_obj(i64 %r3805)
  store i64 %r3806, ptr %t3807
  %r3808 = load i64, ptr %t3807
  store i64 %r3808, ptr %t3809
  %r3810 = load i64, ptr %t3802
  store i64 %r3810, ptr %t3811
  %r3812 = load i64, ptr %t3811
  %r3813 = call i64 @rt_sv_obj(i64 %r3812)
  store i64 %r3813, ptr %t3814
  %r3815 = load i64, ptr %t3814
  store i64 %r3815, ptr %t3816
  %r3817 = load i64, ptr %t3809
  store i64 %r3817, ptr %t3818
  %r3819 = load i64, ptr %t3818
  %r3820 = call i64 @rt_peek(i64 %r3819)
  store i64 %r3820, ptr %t3821
  %r3822 = load i64, ptr %t3821
  store i64 %r3822, ptr %t3823
  %r3824 = load i64, ptr %t3823
  store i64 %r3824, ptr %t3825
  %r3826 = load i64, ptr %t3816
  store i64 %r3826, ptr %t3827
  %r3828 = load i64, ptr %t3827
  %r3829 = call i64 @rt_peek(i64 %r3828)
  store i64 %r3829, ptr %t3830
  %r3831 = load i64, ptr %t3825
  %r3832 = load i64, ptr %t3830
  %r3833 = icmp ne i64 %r3831, %r3832
  %r3834 = zext i1 %r3833 to i64
  store i64 %r3834, ptr %t3835
  %r3836 = load i64, ptr %t3835
  %r3837 = icmp ne i64 %r3836, 0
  store i64 zeroinitializer, ptr %t3838
  br i1 %r3837, label %L3839, label %L3841
L3839:
  store i64 0, ptr %t3842
  %r3843 = load i64, ptr %t3842
  ret i64 %r3843
L3844:
  store i64 0, ptr %t3838
  br label %L3841
L3841:
  %r3845 = load i64, ptr %t3823
  store i64 %r3845, ptr %t3846
  store i64 0, ptr %t3847
  %r3848 = load i64, ptr %t3846
  %r3849 = load i64, ptr %t3847
  %r3850 = icmp eq i64 %r3848, %r3849
  %r3851 = zext i1 %r3850 to i64
  store i64 %r3851, ptr %t3852
  %r3853 = load i64, ptr %t3852
  %r3854 = icmp ne i64 %r3853, 0
  store i64 zeroinitializer, ptr %t3855
  br i1 %r3854, label %L3856, label %L3858
L3856:
  store i64 1, ptr %t3859
  %r3860 = load i64, ptr %t3859
  ret i64 %r3860
L3861:
  store i64 0, ptr %t3855
  br label %L3858
L3858:
  %r3862 = load i64, ptr %t3809
  store i64 %r3862, ptr %t3863
  store i64 16, ptr %t3864
  %r3865 = load i64, ptr %t3863
  %r3866 = load i64, ptr %t3864
  %r3867 = call i64 @rt_wadd(i64 %r3865, i64 %r3866, i64 7)
  store i64 %r3867, ptr %t3868
  %r3869 = load i64, ptr %t3868
  %r3870 = call i64 @rt_peek(i64 %r3869)
  store i64 %r3870, ptr %t3871
  %r3872 = load i64, ptr %t3871
  %r3873 = load i64, ptr %t3816
  store i64 %r3873, ptr %t3874
  store i64 16, ptr %t3875
  %r3876 = load i64, ptr %t3874
  %r3877 = load i64, ptr %t3875
  %r3878 = call i64 @rt_wadd(i64 %r3876, i64 %r3877, i64 7)
  store i64 %r3878, ptr %t3879
  %r3880 = load i64, ptr %t3879
  %r3881 = call i64 @rt_peek(i64 %r3880)
  store i64 %r3881, ptr %t3882
  %r3883 = load i64, ptr %t3882
  %r3884 = load i64, ptr %t3823
  store i64 %r3884, ptr %t3885
  %r3886 = load i64, ptr %t3885
  %r3887 = load i64, ptr %t3871
  %r3888 = load i64, ptr %t3882
  %r3889 = load i64, ptr %t3885
  %r3890 = call i32 @memcmp(i64 %r3887, i64 %r3888, i64 %r3889)
  %r3891 = sext i32 %r3890 to i64
  store i64 %r3891, ptr %t3892
  %r3893 = load i64, ptr %t3892
  store i64 %r3893, ptr %t3894
  %r3895 = load i64, ptr %t3894
  store i64 %r3895, ptr %t3896
  store i64 0, ptr %t3897
  %r3898 = load i64, ptr %t3896
  %r3899 = load i64, ptr %t3897
  %r3900 = icmp eq i64 %r3898, %r3899
  %r3901 = zext i1 %r3900 to i64
  store i64 %r3901, ptr %t3902
  %r3903 = load i64, ptr %t3902
  %r3904 = icmp ne i64 %r3903, 0
  store i64 zeroinitializer, ptr %t3905
  br i1 %r3904, label %L3906, label %L3908
L3906:
  store i64 1, ptr %t3909
  %r3910 = load i64, ptr %t3909
  ret i64 %r3910
L3911:
  store i64 0, ptr %t3905
  br label %L3908
L3908:
  store i64 0, ptr %t3912
  %r3913 = load i64, ptr %t3912
  ret i64 %r3913
}
define i64 @rt_str_say(i64 %a96) {
entry:
  %t3914 = alloca i64
  %t3916 = alloca i64
  %t3919 = alloca i64
  %t3921 = alloca i64
  %t3923 = alloca i64
  %t3926 = alloca i64
  %t3928 = alloca i64
  %t3930 = alloca i64
  %t3931 = alloca i64
  %t3935 = alloca i64
  %t3938 = alloca i64
  %t3940 = alloca i64
  %t3941 = alloca i64
  %t3943 = alloca i64
  %t3948 = alloca i64
  %t3950 = alloca i64
  %t3955 = alloca i64
  %t3959 = alloca i64
  %t3961 = alloca i64
  %t3965 = alloca i64
  %t3968 = alloca i64
  %t3971 = alloca i64
  %t3972 = alloca i64
  %t3976 = alloca i64
  %t3978 = alloca i64
  %t3981 = alloca i64
  %t3982 = alloca i64
  store i64 %a96, ptr %t3914
  %r3915 = load i64, ptr %t3914
  store i64 %r3915, ptr %t3916
  %r3917 = load i64, ptr %t3916
  %r3918 = call i64 @rt_sv_obj(i64 %r3917)
  store i64 %r3918, ptr %t3919
  %r3920 = load i64, ptr %t3919
  store i64 %r3920, ptr %t3921
  %r3922 = load i64, ptr %t3921
  store i64 %r3922, ptr %t3923
  %r3924 = load i64, ptr %t3923
  %r3925 = call i64 @rt_peek(i64 %r3924)
  store i64 %r3925, ptr %t3926
  %r3927 = load i64, ptr %t3926
  store i64 %r3927, ptr %t3928
  %r3929 = load i64, ptr %t3921
  store i64 %r3929, ptr %t3930
  store i64 16, ptr %t3931
  %r3932 = load i64, ptr %t3930
  %r3933 = load i64, ptr %t3931
  %r3934 = call i64 @rt_wadd(i64 %r3932, i64 %r3933, i64 7)
  store i64 %r3934, ptr %t3935
  %r3936 = load i64, ptr %t3935
  %r3937 = call i64 @rt_peek(i64 %r3936)
  store i64 %r3937, ptr %t3938
  %r3939 = load i64, ptr %t3938
  store i64 %r3939, ptr %t3940
  store i64 0, ptr %t3941
  %r3942 = load i64, ptr %t3941
  store i64 %r3942, ptr %t3943
  br label %L3944
L3944:
  %r3947 = load i64, ptr %t3943
  store i64 %r3947, ptr %t3948
  %r3949 = load i64, ptr %t3928
  store i64 %r3949, ptr %t3950
  %r3951 = load i64, ptr %t3948
  %r3952 = load i64, ptr %t3950
  %r3953 = icmp slt i64 %r3951, %r3952
  %r3954 = zext i1 %r3953 to i64
  store i64 %r3954, ptr %t3955
  %r3956 = load i64, ptr %t3955
  %r3957 = icmp ne i64 %r3956, 0
  br i1 %r3957, label %L3945, label %L3946
L3945:
  %r3958 = load i64, ptr %t3940
  store i64 %r3958, ptr %t3959
  %r3960 = load i64, ptr %t3943
  store i64 %r3960, ptr %t3961
  %r3962 = load i64, ptr %t3959
  %r3963 = load i64, ptr %t3961
  %r3964 = call i64 @rt_wadd(i64 %r3962, i64 %r3963, i64 7)
  store i64 %r3964, ptr %t3965
  %r3966 = load i64, ptr %t3965
  %r3967 = call i64 @rt_peek8(i64 %r3966)
  store i64 %r3967, ptr %t3968
  %r3969 = load i64, ptr %t3968
  %r3970 = call i64 @rt_out(i64 %r3969)
  store i64 %r3970, ptr %t3971
  store i64 1, ptr %t3972
  %r3973 = load i64, ptr %t3943
  %r3974 = load i64, ptr %t3972
  %r3975 = call i64 @rt_wadd(i64 %r3973, i64 %r3974, i64 7)
  store i64 %r3975, ptr %t3976
  %r3977 = load i64, ptr %t3976
  store i64 %r3977, ptr %t3943
  br label %L3944
L3946:
  store i64 10, ptr %t3978
  %r3979 = load i64, ptr %t3978
  %r3980 = call i64 @rt_out(i64 %r3979)
  store i64 %r3980, ptr %t3981
  store i64 0, ptr %t3982
  %r3983 = load i64, ptr %t3982
  ret i64 %r3983
}
define i64 @rt_display(i64 %a97,i64 %a98) {
entry:
  %t3984 = alloca i64
  %t3985 = alloca i64
  %t3987 = alloca i64
  %t3989 = alloca i64
  %t3991 = alloca i64
  %t3994 = alloca i64
  %t3997 = alloca i64
  %t4000 = alloca i64
  %t4002 = alloca i64
  %t4005 = alloca i64
  %t4007 = alloca i64
  %t4010 = alloca i64
  %t4011 = alloca i64
  store i64 %a97, ptr %t3984
  store i64 %a98, ptr %t3985
  %r3986 = call i64 @rt_str_new()
  store i64 %r3986, ptr %t3987
  %r3988 = load i64, ptr %t3987
  store i64 %r3988, ptr %t3989
  %r3990 = load i64, ptr %t3989
  store i64 %r3990, ptr %t3991
  %r3992 = load i64, ptr %t3991
  %r3993 = load i64, ptr %t3985
  store i64 %r3993, ptr %t3994
  %r3995 = load i64, ptr %t3994
  %r3996 = load i64, ptr %t3984
  store i64 %r3996, ptr %t3997
  %r3998 = load i64, ptr %t3997
  %r3999 = call i64 @rt_str_push_value(i64 %r3992,i64 %r3995,i64 %r3998)
  store i64 %r3999, ptr %t4000
  %r4001 = load i64, ptr %t3989
  store i64 %r4001, ptr %t4002
  %r4003 = load i64, ptr %t4002
  %r4004 = call i64 @rt_str_say(i64 %r4003)
  store i64 %r4004, ptr %t4005
  %r4006 = load i64, ptr %t3989
  store i64 %r4006, ptr %t4007
  %r4008 = load i64, ptr %t4007
  %r4009 = call i64 @rt_str_free(i64 %r4008)
  store i64 %r4009, ptr %t4010
  store i64 0, ptr %t4011
  %r4012 = load i64, ptr %t4011
  ret i64 %r4012
}
define i64 @rt_v_slot(i64 %a99) {
entry:
  %t4013 = alloca i64
  %t4014 = alloca i64
  %t4017 = alloca i64
  %t4019 = alloca i64
  %t4020 = alloca i64
  %t4024 = alloca i64
  %t4028 = alloca i64
  store i64 %a99, ptr %t4013
  store i64 5, ptr %t4014
  %r4015 = load i64, ptr %t4014
  %r4016 = call i64 @rt_st(i64 %r4015)
  store i64 %r4016, ptr %t4017
  %r4018 = load i64, ptr %t4013
  store i64 %r4018, ptr %t4019
  store i64 32, ptr %t4020
  %r4021 = load i64, ptr %t4019
  %r4022 = load i64, ptr %t4020
  %r4023 = call i64 @rt_wmul(i64 %r4021, i64 %r4022, i64 7)
  store i64 %r4023, ptr %t4024
  %r4025 = load i64, ptr %t4017
  %r4026 = load i64, ptr %t4024
  %r4027 = call i64 @rt_wadd(i64 %r4025, i64 %r4026, i64 7)
  store i64 %r4027, ptr %t4028
  %r4029 = load i64, ptr %t4028
  ret i64 %r4029
}
define i64 @rt_vec_new() {
entry:
  %t4030 = alloca i64
  %t4032 = alloca i64
  %t4035 = alloca i64
  %t4036 = alloca i64
  %t4040 = alloca i64
  %t4043 = alloca i64
  %t4044 = alloca i64
  %t4047 = alloca i64
  %t4048 = alloca i64
  %t4052 = alloca i64
  %t4054 = alloca i64
  %t4056 = alloca i64
  %t4057 = alloca i64
  %t4062 = alloca i64
  %t4070 = alloca i64
  %t4073 = alloca i64
  %t4075 = alloca i64
  %t4076 = alloca i64
  %t4079 = alloca i64
  %t4082 = alloca i64
  %t4083 = alloca i64
  %t4087 = alloca i64
  %t4090 = alloca i64
  %t4092 = alloca i64
  %t4094 = alloca i64
  %t4097 = alloca i64
  %t4099 = alloca i64
  %t4100 = alloca i64
  %t4104 = alloca i64
  %t4106 = alloca i64
  %t4109 = alloca i64
  %t4111 = alloca i64
  %t4112 = alloca i64
  %t4116 = alloca i64
  %t4118 = alloca i64
  %t4121 = alloca i64
  %t4123 = alloca i64
  %t4124 = alloca i64
  %t4128 = alloca i64
  %t4130 = alloca i64
  %t4133 = alloca i64
  %t4135 = alloca i64
  %t4065 = alloca i64
  %t4138 = alloca i64
  %t4141 = alloca i64
  %t4142 = alloca i64
  %t4145 = alloca i64
  %t4150 = alloca i64
  %t4157 = alloca i64
  %t4160 = alloca i64
  %t4161 = alloca i64
  %t4165 = alloca i64
  %t4167 = alloca i64
  %t4168 = alloca i64
  %t4171 = alloca i64
  %t4172 = alloca i64
  %t4177 = alloca i64
  %t4184 = alloca i64
  %t4180 = alloca i64
  %t4187 = alloca i64
  %t4189 = alloca i64
  %t4190 = alloca i64
  %t4194 = alloca i64
  %t4199 = alloca i64
  %t4207 = alloca i64
  %t4202 = alloca i64
  %t4208 = alloca i64
  %t4210 = alloca i64
  %t4213 = alloca i64
  %t4216 = alloca i64
  %t4217 = alloca i64
  %t4221 = alloca i64
  %t4224 = alloca i64
  %t4227 = alloca i64
  %t4228 = alloca i64
  %t4231 = alloca i64
  %t4234 = alloca i64
  %t4153 = alloca i64
  %t4235 = alloca i64
  %t4238 = alloca i64
  %t4240 = alloca i64
  %t4242 = alloca i64
  %t4245 = alloca i64
  %t4247 = alloca i64
  %t4249 = alloca i64
  %t4251 = alloca i64
  %t4254 = alloca i64
  %t4256 = alloca i64
  %t4257 = alloca i64
  %t4261 = alloca i64
  %t4263 = alloca i64
  %t4266 = alloca i64
  %t4268 = alloca i64
  %t4269 = alloca i64
  %t4273 = alloca i64
  %t4275 = alloca i64
  %t4278 = alloca i64
  %t4280 = alloca i64
  %t4281 = alloca i64
  %t4285 = alloca i64
  %t4287 = alloca i64
  %t4290 = alloca i64
  %t4291 = alloca i64
  %t4294 = alloca i64
  %t4295 = alloca i64
  %t4299 = alloca i64
  %t4302 = alloca i64
  %t4304 = alloca i64
  store i64 9, ptr %t4030
  %r4031 = load i64, ptr %t4030
  store i64 9, ptr %t4032
  %r4033 = load i64, ptr %t4032
  %r4034 = call i64 @rt_st(i64 %r4033)
  store i64 %r4034, ptr %t4035
  store i64 1, ptr %t4036
  %r4037 = load i64, ptr %t4035
  %r4038 = load i64, ptr %t4036
  %r4039 = call i64 @rt_wadd(i64 %r4037, i64 %r4038, i64 7)
  store i64 %r4039, ptr %t4040
  %r4041 = load i64, ptr %t4040
  %r4042 = call i64 @rt_set_st(i64 %r4031,i64 %r4041)
  store i64 %r4042, ptr %t4043
  store i64 8, ptr %t4044
  %r4045 = load i64, ptr %t4044
  %r4046 = call i64 @rt_st(i64 %r4045)
  store i64 %r4046, ptr %t4047
  store i64 1, ptr %t4048
  %r4049 = load i64, ptr %t4047
  %r4050 = load i64, ptr %t4048
  %r4051 = call i64 @rt_wsub(i64 %r4049, i64 %r4050, i64 7)
  store i64 %r4051, ptr %t4052
  %r4053 = load i64, ptr %t4052
  store i64 %r4053, ptr %t4054
  %r4055 = load i64, ptr %t4054
  store i64 %r4055, ptr %t4056
  store i64 0, ptr %t4057
  %r4058 = load i64, ptr %t4056
  %r4059 = load i64, ptr %t4057
  %r4060 = icmp sge i64 %r4058, %r4059
  %r4061 = zext i1 %r4060 to i64
  store i64 %r4061, ptr %t4062
  %r4063 = load i64, ptr %t4062
  %r4064 = icmp ne i64 %r4063, 0
  store i64 zeroinitializer, ptr %t4065
  br i1 %r4064, label %L4066, label %L4068
L4066:
  %r4069 = load i64, ptr %t4054
  store i64 %r4069, ptr %t4070
  %r4071 = load i64, ptr %t4070
  %r4072 = call i64 @rt_v_slot(i64 %r4071)
  store i64 %r4072, ptr %t4073
  %r4074 = load i64, ptr %t4073
  store i64 %r4074, ptr %t4075
  store i64 8, ptr %t4076
  %r4077 = load i64, ptr %t4076
  %r4078 = load i64, ptr %t4075
  store i64 %r4078, ptr %t4079
  %r4080 = load i64, ptr %t4079
  %r4081 = call i64 @rt_peek(i64 %r4080)
  store i64 %r4081, ptr %t4082
  store i64 1, ptr %t4083
  %r4084 = load i64, ptr %t4082
  %r4085 = load i64, ptr %t4083
  %r4086 = call i64 @rt_wadd(i64 %r4084, i64 %r4085, i64 7)
  store i64 %r4086, ptr %t4087
  %r4088 = load i64, ptr %t4087
  %r4089 = call i64 @rt_set_st(i64 %r4077,i64 %r4088)
  store i64 %r4089, ptr %t4090
  %r4091 = load i64, ptr %t4075
  store i64 %r4091, ptr %t4092
  %r4093 = load i64, ptr %t4092
  store i64 0, ptr %t4094
  %r4095 = load i64, ptr %t4094
  %r4096 = call i64 @rt_poke(i64 %r4093,i64 %r4095)
  store i64 %r4096, ptr %t4097
  %r4098 = load i64, ptr %t4075
  store i64 %r4098, ptr %t4099
  store i64 8, ptr %t4100
  %r4101 = load i64, ptr %t4099
  %r4102 = load i64, ptr %t4100
  %r4103 = call i64 @rt_wadd(i64 %r4101, i64 %r4102, i64 7)
  store i64 %r4103, ptr %t4104
  %r4105 = load i64, ptr %t4104
  store i64 0, ptr %t4106
  %r4107 = load i64, ptr %t4106
  %r4108 = call i64 @rt_poke(i64 %r4105,i64 %r4107)
  store i64 %r4108, ptr %t4109
  %r4110 = load i64, ptr %t4075
  store i64 %r4110, ptr %t4111
  store i64 16, ptr %t4112
  %r4113 = load i64, ptr %t4111
  %r4114 = load i64, ptr %t4112
  %r4115 = call i64 @rt_wadd(i64 %r4113, i64 %r4114, i64 7)
  store i64 %r4115, ptr %t4116
  %r4117 = load i64, ptr %t4116
  store i64 0, ptr %t4118
  %r4119 = load i64, ptr %t4118
  %r4120 = call i64 @rt_poke(i64 %r4117,i64 %r4119)
  store i64 %r4120, ptr %t4121
  %r4122 = load i64, ptr %t4075
  store i64 %r4122, ptr %t4123
  store i64 24, ptr %t4124
  %r4125 = load i64, ptr %t4123
  %r4126 = load i64, ptr %t4124
  %r4127 = call i64 @rt_wadd(i64 %r4125, i64 %r4126, i64 7)
  store i64 %r4127, ptr %t4128
  %r4129 = load i64, ptr %t4128
  store i64 0, ptr %t4130
  %r4131 = load i64, ptr %t4130
  %r4132 = call i64 @rt_poke(i64 %r4129,i64 %r4131)
  store i64 %r4132, ptr %t4133
  %r4134 = load i64, ptr %t4054
  store i64 %r4134, ptr %t4135
  %r4136 = load i64, ptr %t4135
  ret i64 %r4136
L4137:
  store i64 0, ptr %t4065
  br label %L4068
L4068:
  store i64 6, ptr %t4138
  %r4139 = load i64, ptr %t4138
  %r4140 = call i64 @rt_st(i64 %r4139)
  store i64 %r4140, ptr %t4141
  store i64 7, ptr %t4142
  %r4143 = load i64, ptr %t4142
  %r4144 = call i64 @rt_st(i64 %r4143)
  store i64 %r4144, ptr %t4145
  %r4146 = load i64, ptr %t4141
  %r4147 = load i64, ptr %t4145
  %r4148 = icmp eq i64 %r4146, %r4147
  %r4149 = zext i1 %r4148 to i64
  store i64 %r4149, ptr %t4150
  %r4151 = load i64, ptr %t4150
  %r4152 = icmp ne i64 %r4151, 0
  store i64 zeroinitializer, ptr %t4153
  br i1 %r4152, label %L4154, label %L4156
L4154:
  store i64 7, ptr %t4157
  %r4158 = load i64, ptr %t4157
  %r4159 = call i64 @rt_st(i64 %r4158)
  store i64 %r4159, ptr %t4160
  store i64 2, ptr %t4161
  %r4162 = load i64, ptr %t4160
  %r4163 = load i64, ptr %t4161
  %r4164 = call i64 @rt_wmul(i64 %r4162, i64 %r4163, i64 7)
  store i64 %r4164, ptr %t4165
  %r4166 = load i64, ptr %t4165
  store i64 %r4166, ptr %t4167
  store i64 7, ptr %t4168
  %r4169 = load i64, ptr %t4168
  %r4170 = call i64 @rt_st(i64 %r4169)
  store i64 %r4170, ptr %t4171
  store i64 16, ptr %t4172
  %r4173 = load i64, ptr %t4171
  %r4174 = load i64, ptr %t4172
  %r4175 = icmp slt i64 %r4173, %r4174
  %r4176 = zext i1 %r4175 to i64
  store i64 %r4176, ptr %t4177
  %r4178 = load i64, ptr %t4177
  %r4179 = icmp ne i64 %r4178, 0
  store i64 zeroinitializer, ptr %t4180
  br i1 %r4179, label %L4181, label %L4183
L4181:
  store i64 16, ptr %t4184
  %r4185 = load i64, ptr %t4184
  store i64 %r4185, ptr %t4167
  store i64 0, ptr %t4180
  br label %L4183
L4183:
  %r4186 = load i64, ptr %t4167
  store i64 %r4186, ptr %t4187
  %r4188 = call i64 @rt_max_word()
  store i64 %r4188, ptr %t4189
  store i64 32, ptr %t4190
  %r4191 = load i64, ptr %t4189
  %r4192 = load i64, ptr %t4190
  %r4193 = call i64 @rt_wquotient(i64 %r4191, i64 %r4192, i64 7)
  store i64 %r4193, ptr %t4194
  %r4195 = load i64, ptr %t4187
  %r4196 = load i64, ptr %t4194
  %r4197 = icmp sgt i64 %r4195, %r4196
  %r4198 = zext i1 %r4197 to i64
  store i64 %r4198, ptr %t4199
  %r4200 = load i64, ptr %t4199
  %r4201 = icmp ne i64 %r4200, 0
  store i64 zeroinitializer, ptr %t4202
  br i1 %r4201, label %L4203, label %L4205
L4203:
  %r4206 = call i64 @rt_sv_fail()
  store i64 %r4206, ptr %t4207
  store i64 0, ptr %t4202
  br label %L4205
L4205:
  store i64 5, ptr %t4208
  %r4209 = load i64, ptr %t4208
  store i64 5, ptr %t4210
  %r4211 = load i64, ptr %t4210
  %r4212 = call i64 @rt_st(i64 %r4211)
  store i64 %r4212, ptr %t4213
  %r4214 = load i64, ptr %t4213
  %r4215 = load i64, ptr %t4167
  store i64 %r4215, ptr %t4216
  store i64 32, ptr %t4217
  %r4218 = load i64, ptr %t4216
  %r4219 = load i64, ptr %t4217
  %r4220 = call i64 @rt_wmul(i64 %r4218, i64 %r4219, i64 7)
  store i64 %r4220, ptr %t4221
  %r4222 = load i64, ptr %t4221
  %r4223 = call i64 @rt_resize(i64 %r4214,i64 %r4222)
  store i64 %r4223, ptr %t4224
  %r4225 = load i64, ptr %t4224
  %r4226 = call i64 @rt_set_st(i64 %r4209,i64 %r4225)
  store i64 %r4226, ptr %t4227
  store i64 7, ptr %t4228
  %r4229 = load i64, ptr %t4228
  %r4230 = load i64, ptr %t4167
  store i64 %r4230, ptr %t4231
  %r4232 = load i64, ptr %t4231
  %r4233 = call i64 @rt_set_st(i64 %r4229,i64 %r4232)
  store i64 %r4233, ptr %t4234
  store i64 0, ptr %t4153
  br label %L4156
L4156:
  store i64 6, ptr %t4235
  %r4236 = load i64, ptr %t4235
  %r4237 = call i64 @rt_st(i64 %r4236)
  store i64 %r4237, ptr %t4238
  %r4239 = load i64, ptr %t4238
  store i64 %r4239, ptr %t4240
  %r4241 = load i64, ptr %t4240
  store i64 %r4241, ptr %t4242
  %r4243 = load i64, ptr %t4242
  %r4244 = call i64 @rt_v_slot(i64 %r4243)
  store i64 %r4244, ptr %t4245
  %r4246 = load i64, ptr %t4245
  store i64 %r4246, ptr %t4247
  %r4248 = load i64, ptr %t4247
  store i64 %r4248, ptr %t4249
  %r4250 = load i64, ptr %t4249
  store i64 0, ptr %t4251
  %r4252 = load i64, ptr %t4251
  %r4253 = call i64 @rt_poke(i64 %r4250,i64 %r4252)
  store i64 %r4253, ptr %t4254
  %r4255 = load i64, ptr %t4247
  store i64 %r4255, ptr %t4256
  store i64 8, ptr %t4257
  %r4258 = load i64, ptr %t4256
  %r4259 = load i64, ptr %t4257
  %r4260 = call i64 @rt_wadd(i64 %r4258, i64 %r4259, i64 7)
  store i64 %r4260, ptr %t4261
  %r4262 = load i64, ptr %t4261
  store i64 0, ptr %t4263
  %r4264 = load i64, ptr %t4263
  %r4265 = call i64 @rt_poke(i64 %r4262,i64 %r4264)
  store i64 %r4265, ptr %t4266
  %r4267 = load i64, ptr %t4247
  store i64 %r4267, ptr %t4268
  store i64 16, ptr %t4269
  %r4270 = load i64, ptr %t4268
  %r4271 = load i64, ptr %t4269
  %r4272 = call i64 @rt_wadd(i64 %r4270, i64 %r4271, i64 7)
  store i64 %r4272, ptr %t4273
  %r4274 = load i64, ptr %t4273
  store i64 0, ptr %t4275
  %r4276 = load i64, ptr %t4275
  %r4277 = call i64 @rt_poke(i64 %r4274,i64 %r4276)
  store i64 %r4277, ptr %t4278
  %r4279 = load i64, ptr %t4247
  store i64 %r4279, ptr %t4280
  store i64 24, ptr %t4281
  %r4282 = load i64, ptr %t4280
  %r4283 = load i64, ptr %t4281
  %r4284 = call i64 @rt_wadd(i64 %r4282, i64 %r4283, i64 7)
  store i64 %r4284, ptr %t4285
  %r4286 = load i64, ptr %t4285
  store i64 0, ptr %t4287
  %r4288 = load i64, ptr %t4287
  %r4289 = call i64 @rt_poke(i64 %r4286,i64 %r4288)
  store i64 %r4289, ptr %t4290
  store i64 6, ptr %t4291
  %r4292 = load i64, ptr %t4291
  %r4293 = load i64, ptr %t4240
  store i64 %r4293, ptr %t4294
  store i64 1, ptr %t4295
  %r4296 = load i64, ptr %t4294
  %r4297 = load i64, ptr %t4295
  %r4298 = call i64 @rt_wadd(i64 %r4296, i64 %r4297, i64 7)
  store i64 %r4298, ptr %t4299
  %r4300 = load i64, ptr %t4299
  %r4301 = call i64 @rt_set_st(i64 %r4292,i64 %r4300)
  store i64 %r4301, ptr %t4302
  %r4303 = load i64, ptr %t4240
  store i64 %r4303, ptr %t4304
  %r4305 = load i64, ptr %t4304
  ret i64 %r4305
}
define i64 @rt_vec_obj(i64 %a100) {
entry:
  %t4306 = alloca i64
  %t4308 = alloca i64
  %t4309 = alloca i64
  %t4314 = alloca i64
  %t4316 = alloca i64
  %t4322 = alloca i64
  %t4323 = alloca i64
  %t4326 = alloca i64
  %t4331 = alloca i64
  %t4340 = alloca i64
  %t4342 = alloca i64
  %t4344 = alloca i64
  %t4335 = alloca i64
  %t4346 = alloca i64
  %t4349 = alloca i64
  %t4351 = alloca i64
  %t4353 = alloca i64
  %t4354 = alloca i64
  %t4358 = alloca i64
  %t4361 = alloca i64
  %t4362 = alloca i64
  %t4367 = alloca i64
  %t4375 = alloca i64
  %t4377 = alloca i64
  %t4379 = alloca i64
  %t4370 = alloca i64
  %t4381 = alloca i64
  store i64 %a100, ptr %t4306
  %r4307 = load i64, ptr %t4306
  store i64 %r4307, ptr %t4308
  store i64 0, ptr %t4309
  %r4310 = load i64, ptr %t4308
  %r4311 = load i64, ptr %t4309
  %r4312 = icmp slt i64 %r4310, %r4311
  %r4313 = zext i1 %r4312 to i64
  store i64 %r4313, ptr %t4314
  %r4315 = load i64, ptr %t4314
  store i64 %r4315, ptr %t4316
  %r4317 = load i64, ptr %t4316
  %r4318 = icmp ne i64 %r4317, 0
  br i1 %r4318, label %L4320, label %L4319
L4319:
  %r4321 = load i64, ptr %t4306
  store i64 %r4321, ptr %t4322
  store i64 6, ptr %t4323
  %r4324 = load i64, ptr %t4323
  %r4325 = call i64 @rt_st(i64 %r4324)
  store i64 %r4325, ptr %t4326
  %r4327 = load i64, ptr %t4322
  %r4328 = load i64, ptr %t4326
  %r4329 = icmp sge i64 %r4327, %r4328
  %r4330 = zext i1 %r4329 to i64
  store i64 %r4330, ptr %t4331
  %r4332 = load i64, ptr %t4331
  store i64 %r4332, ptr %t4316
  br label %L4320
L4320:
  %r4333 = load i64, ptr %t4316
  %r4334 = icmp ne i64 %r4333, 0
  store i64 zeroinitializer, ptr %t4335
  br i1 %r4334, label %L4336, label %L4338
L4336:
  %r4339 = call i64 @rt_m_prefix()
  store i64 %r4339, ptr %t4340
  %r4341 = call i64 @rt_m_vec_range()
  store i64 %r4341, ptr %t4342
  %r4343 = call i64 @rt_die()
  store i64 %r4343, ptr %t4344
  store i64 0, ptr %t4335
  br label %L4338
L4338:
  %r4345 = load i64, ptr %t4306
  store i64 %r4345, ptr %t4346
  %r4347 = load i64, ptr %t4346
  %r4348 = call i64 @rt_v_slot(i64 %r4347)
  store i64 %r4348, ptr %t4349
  %r4350 = load i64, ptr %t4349
  store i64 %r4350, ptr %t4351
  %r4352 = load i64, ptr %t4351
  store i64 %r4352, ptr %t4353
  store i64 8, ptr %t4354
  %r4355 = load i64, ptr %t4353
  %r4356 = load i64, ptr %t4354
  %r4357 = call i64 @rt_wadd(i64 %r4355, i64 %r4356, i64 7)
  store i64 %r4357, ptr %t4358
  %r4359 = load i64, ptr %t4358
  %r4360 = call i64 @rt_peek(i64 %r4359)
  store i64 %r4360, ptr %t4361
  store i64 -1, ptr %t4362
  %r4363 = load i64, ptr %t4361
  %r4364 = load i64, ptr %t4362
  %r4365 = icmp eq i64 %r4363, %r4364
  %r4366 = zext i1 %r4365 to i64
  store i64 %r4366, ptr %t4367
  %r4368 = load i64, ptr %t4367
  %r4369 = icmp ne i64 %r4368, 0
  store i64 zeroinitializer, ptr %t4370
  br i1 %r4369, label %L4371, label %L4373
L4371:
  %r4374 = call i64 @rt_m_prefix()
  store i64 %r4374, ptr %t4375
  %r4376 = call i64 @rt_m_vec_freed()
  store i64 %r4376, ptr %t4377
  %r4378 = call i64 @rt_die()
  store i64 %r4378, ptr %t4379
  store i64 0, ptr %t4370
  br label %L4373
L4373:
  %r4380 = load i64, ptr %t4351
  store i64 %r4380, ptr %t4381
  %r4382 = load i64, ptr %t4381
  ret i64 %r4382
}
define i64 @rt_vec_drop_elem(i64 %a101,i64 %a102) {
entry:
  %t4383 = alloca i64
  %t4384 = alloca i64
  %t4386 = alloca i64
  %t4387 = alloca i64
  %t4392 = alloca i64
  %t4400 = alloca i64
  %t4403 = alloca i64
  %t4405 = alloca i64
  %t4406 = alloca i64
  %t4411 = alloca i64
  %t4419 = alloca i64
  %t4422 = alloca i64
  %t4424 = alloca i64
  %t4425 = alloca i64
  %t4430 = alloca i64
  %t4437 = alloca i64
  %t4440 = alloca i64
  %t4441 = alloca i64
  %t4446 = alloca i64
  %t4454 = alloca i64
  %t4456 = alloca i64
  %t4458 = alloca i64
  %t4449 = alloca i64
  %t4459 = alloca i64
  %t4462 = alloca i64
  %t4465 = alloca i64
  %t4468 = alloca i64
  %t4433 = alloca i64
  %t4414 = alloca i64
  %t4395 = alloca i64
  store i64 %a101, ptr %t4383
  store i64 %a102, ptr %t4384
  %r4385 = load i64, ptr %t4383
  store i64 %r4385, ptr %t4386
  store i64 3, ptr %t4387
  %r4388 = load i64, ptr %t4386
  %r4389 = load i64, ptr %t4387
  %r4390 = icmp eq i64 %r4388, %r4389
  %r4391 = zext i1 %r4390 to i64
  store i64 %r4391, ptr %t4392
  %r4393 = load i64, ptr %t4392
  %r4394 = icmp ne i64 %r4393, 0
  store i64 zeroinitializer, ptr %t4395
  br i1 %r4394, label %L4396, label %L4397
L4396:
  %r4399 = load i64, ptr %t4384
  store i64 %r4399, ptr %t4400
  %r4401 = load i64, ptr %t4400
  %r4402 = call i64 @rt_str_free(i64 %r4401)
  store i64 %r4402, ptr %t4403
  store i64 0, ptr %t4395
  br label %L4398
L4397:
  %r4404 = load i64, ptr %t4383
  store i64 %r4404, ptr %t4405
  store i64 1000000, ptr %t4406
  %r4407 = load i64, ptr %t4405
  %r4408 = load i64, ptr %t4406
  %r4409 = icmp sge i64 %r4407, %r4408
  %r4410 = zext i1 %r4409 to i64
  store i64 %r4410, ptr %t4411
  %r4412 = load i64, ptr %t4411
  %r4413 = icmp ne i64 %r4412, 0
  store i64 zeroinitializer, ptr %t4414
  br i1 %r4413, label %L4415, label %L4416
L4415:
  %r4418 = load i64, ptr %t4384
  store i64 %r4418, ptr %t4419
  %r4420 = load i64, ptr %t4419
  %r4421 = call i64 @rt_vec_free(i64 %r4420)
  store i64 %r4421, ptr %t4422
  store i64 0, ptr %t4414
  br label %L4417
L4416:
  %r4423 = load i64, ptr %t4383
  store i64 %r4423, ptr %t4424
  store i64 1000, ptr %t4425
  %r4426 = load i64, ptr %t4424
  %r4427 = load i64, ptr %t4425
  %r4428 = icmp sge i64 %r4426, %r4427
  %r4429 = zext i1 %r4428 to i64
  store i64 %r4429, ptr %t4430
  %r4431 = load i64, ptr %t4430
  %r4432 = icmp ne i64 %r4431, 0
  store i64 zeroinitializer, ptr %t4433
  br i1 %r4432, label %L4434, label %L4436
L4434:
  store i64 12, ptr %t4437
  %r4438 = load i64, ptr %t4437
  %r4439 = call i64 @rt_st(i64 %r4438)
  store i64 %r4439, ptr %t4440
  store i64 0, ptr %t4441
  %r4442 = load i64, ptr %t4440
  %r4443 = load i64, ptr %t4441
  %r4444 = icmp eq i64 %r4442, %r4443
  %r4445 = zext i1 %r4444 to i64
  store i64 %r4445, ptr %t4446
  %r4447 = load i64, ptr %t4446
  %r4448 = icmp ne i64 %r4447, 0
  store i64 zeroinitializer, ptr %t4449
  br i1 %r4448, label %L4450, label %L4452
L4450:
  %r4453 = call i64 @rt_m_prefix()
  store i64 %r4453, ptr %t4454
  %r4455 = call i64 @rt_m_drop_hook()
  store i64 %r4455, ptr %t4456
  %r4457 = call i64 @rt_die()
  store i64 %r4457, ptr %t4458
  store i64 0, ptr %t4449
  br label %L4452
L4452:
  store i64 12, ptr %t4459
  %r4460 = load i64, ptr %t4459
  %r4461 = call i64 @rt_st(i64 %r4460)
  store i64 %r4461, ptr %t4462
  %r4463 = load i64, ptr %t4462
  %r4464 = load i64, ptr %t4383
  store i64 %r4464, ptr %t4465
  %r4466 = load i64, ptr %t4465
  %r4467 = load i64, ptr %t4384
  store i64 %r4467, ptr %t4468
  %r4469 = load i64, ptr %t4468
  %r4470 = load i64, ptr %t4462
  %r4471 = load i64, ptr %t4465
  %r4472 = load i64, ptr %t4468
  call void @tr_call2v(i64 %r4470, i64 %r4471, i64 %r4472)
  store i64 0, ptr %t4433
  br label %L4436
L4436:
  %r4473 = load i64, ptr %t4433
  store i64 %r4473, ptr %t4414
  br label %L4417
L4417:
  %r4474 = load i64, ptr %t4414
  store i64 %r4474, ptr %t4395
  br label %L4398
L4398:
  %r4475 = load i64, ptr %t4395
  ret i64 %r4475
}
define i64 @rt_vec_copy_elem(i64 %a103,i64 %a104) {
entry:
  %t4476 = alloca i64
  %t4477 = alloca i64
  %t4479 = alloca i64
  %t4480 = alloca i64
  %t4485 = alloca i64
  %t4493 = alloca i64
  %t4496 = alloca i64
  %t4488 = alloca i64
  %t4500 = alloca i64
  %t4501 = alloca i64
  %t4506 = alloca i64
  %t4514 = alloca i64
  %t4517 = alloca i64
  %t4509 = alloca i64
  %t4521 = alloca i64
  %t4522 = alloca i64
  %t4527 = alloca i64
  %t4534 = alloca i64
  %t4537 = alloca i64
  %t4538 = alloca i64
  %t4543 = alloca i64
  %t4551 = alloca i64
  %t4553 = alloca i64
  %t4555 = alloca i64
  %t4546 = alloca i64
  %t4556 = alloca i64
  %t4559 = alloca i64
  %t4562 = alloca i64
  %t4565 = alloca i64
  %t4571 = alloca i64
  %t4530 = alloca i64
  %t4575 = alloca i64
  store i64 %a103, ptr %t4476
  store i64 %a104, ptr %t4477
  %r4478 = load i64, ptr %t4476
  store i64 %r4478, ptr %t4479
  store i64 3, ptr %t4480
  %r4481 = load i64, ptr %t4479
  %r4482 = load i64, ptr %t4480
  %r4483 = icmp eq i64 %r4481, %r4482
  %r4484 = zext i1 %r4483 to i64
  store i64 %r4484, ptr %t4485
  %r4486 = load i64, ptr %t4485
  %r4487 = icmp ne i64 %r4486, 0
  store i64 zeroinitializer, ptr %t4488
  br i1 %r4487, label %L4489, label %L4491
L4489:
  %r4492 = load i64, ptr %t4477
  store i64 %r4492, ptr %t4493
  %r4494 = load i64, ptr %t4493
  %r4495 = call i64 @rt_str_copy(i64 %r4494)
  store i64 %r4495, ptr %t4496
  %r4497 = load i64, ptr %t4496
  ret i64 %r4497
L4498:
  store i64 0, ptr %t4488
  br label %L4491
L4491:
  %r4499 = load i64, ptr %t4476
  store i64 %r4499, ptr %t4500
  store i64 1000000, ptr %t4501
  %r4502 = load i64, ptr %t4500
  %r4503 = load i64, ptr %t4501
  %r4504 = icmp sge i64 %r4502, %r4503
  %r4505 = zext i1 %r4504 to i64
  store i64 %r4505, ptr %t4506
  %r4507 = load i64, ptr %t4506
  %r4508 = icmp ne i64 %r4507, 0
  store i64 zeroinitializer, ptr %t4509
  br i1 %r4508, label %L4510, label %L4512
L4510:
  %r4513 = load i64, ptr %t4477
  store i64 %r4513, ptr %t4514
  %r4515 = load i64, ptr %t4514
  %r4516 = call i64 @rt_vec_copy(i64 %r4515)
  store i64 %r4516, ptr %t4517
  %r4518 = load i64, ptr %t4517
  ret i64 %r4518
L4519:
  store i64 0, ptr %t4509
  br label %L4512
L4512:
  %r4520 = load i64, ptr %t4476
  store i64 %r4520, ptr %t4521
  store i64 1000, ptr %t4522
  %r4523 = load i64, ptr %t4521
  %r4524 = load i64, ptr %t4522
  %r4525 = icmp sge i64 %r4523, %r4524
  %r4526 = zext i1 %r4525 to i64
  store i64 %r4526, ptr %t4527
  %r4528 = load i64, ptr %t4527
  %r4529 = icmp ne i64 %r4528, 0
  store i64 zeroinitializer, ptr %t4530
  br i1 %r4529, label %L4531, label %L4533
L4531:
  store i64 11, ptr %t4534
  %r4535 = load i64, ptr %t4534
  %r4536 = call i64 @rt_st(i64 %r4535)
  store i64 %r4536, ptr %t4537
  store i64 0, ptr %t4538
  %r4539 = load i64, ptr %t4537
  %r4540 = load i64, ptr %t4538
  %r4541 = icmp eq i64 %r4539, %r4540
  %r4542 = zext i1 %r4541 to i64
  store i64 %r4542, ptr %t4543
  %r4544 = load i64, ptr %t4543
  %r4545 = icmp ne i64 %r4544, 0
  store i64 zeroinitializer, ptr %t4546
  br i1 %r4545, label %L4547, label %L4549
L4547:
  %r4550 = call i64 @rt_m_prefix()
  store i64 %r4550, ptr %t4551
  %r4552 = call i64 @rt_m_copy_hook()
  store i64 %r4552, ptr %t4553
  %r4554 = call i64 @rt_die()
  store i64 %r4554, ptr %t4555
  store i64 0, ptr %t4546
  br label %L4549
L4549:
  store i64 11, ptr %t4556
  %r4557 = load i64, ptr %t4556
  %r4558 = call i64 @rt_st(i64 %r4557)
  store i64 %r4558, ptr %t4559
  %r4560 = load i64, ptr %t4559
  %r4561 = load i64, ptr %t4476
  store i64 %r4561, ptr %t4562
  %r4563 = load i64, ptr %t4562
  %r4564 = load i64, ptr %t4477
  store i64 %r4564, ptr %t4565
  %r4566 = load i64, ptr %t4565
  %r4567 = load i64, ptr %t4559
  %r4568 = load i64, ptr %t4562
  %r4569 = load i64, ptr %t4565
  %r4570 = call i64 @tr_call2(i64 %r4567, i64 %r4568, i64 %r4569)
  store i64 %r4570, ptr %t4571
  %r4572 = load i64, ptr %t4571
  ret i64 %r4572
L4573:
  store i64 0, ptr %t4530
  br label %L4533
L4533:
  %r4574 = load i64, ptr %t4477
  store i64 %r4574, ptr %t4575
  %r4576 = load i64, ptr %t4575
  ret i64 %r4576
}
define i64 @rt_vec_free(i64 %a105) {
entry:
  %t4577 = alloca i64
  %t4579 = alloca i64
  %t4580 = alloca i64
  %t4585 = alloca i64
  %t4592 = alloca i64
  %t4588 = alloca i64
  %t4596 = alloca i64
  %t4599 = alloca i64
  %t4601 = alloca i64
  %t4603 = alloca i64
  %t4606 = alloca i64
  %t4608 = alloca i64
  %t4610 = alloca i64
  %t4611 = alloca i64
  %t4615 = alloca i64
  %t4618 = alloca i64
  %t4620 = alloca i64
  %t4621 = alloca i64
  %t4623 = alloca i64
  %t4628 = alloca i64
  %t4630 = alloca i64
  %t4635 = alloca i64
  %t4639 = alloca i64
  %t4642 = alloca i64
  %t4645 = alloca i64
  %t4646 = alloca i64
  %t4650 = alloca i64
  %t4653 = alloca i64
  %t4655 = alloca i64
  %t4656 = alloca i64
  %t4660 = alloca i64
  %t4664 = alloca i64
  %t4667 = alloca i64
  %t4670 = alloca i64
  %t4671 = alloca i64
  %t4675 = alloca i64
  %t4678 = alloca i64
  %t4681 = alloca i64
  %t4683 = alloca i64
  %t4685 = alloca i64
  %t4686 = alloca i64
  %t4690 = alloca i64
  %t4693 = alloca i64
  %t4697 = alloca i64
  %t4698 = alloca i64
  %t4702 = alloca i64
  %t4704 = alloca i64
  %t4707 = alloca i64
  %t4709 = alloca i64
  %t4710 = alloca i64
  %t4714 = alloca i64
  %t4716 = alloca i64
  %t4719 = alloca i64
  %t4721 = alloca i64
  %t4723 = alloca i64
  %t4726 = alloca i64
  %t4727 = alloca i64
  %t4731 = alloca i64
  %t4734 = alloca i64
  %t4735 = alloca i64
  %t4738 = alloca i64
  %t4739 = alloca i64
  %t4743 = alloca i64
  %t4746 = alloca i64
  %t4747 = alloca i64
  %t4749 = alloca i64
  %t4752 = alloca i64
  %t4753 = alloca i64
  %t4757 = alloca i64
  %t4760 = alloca i64
  %t4761 = alloca i64
  store i64 %a105, ptr %t4577
  %r4578 = load i64, ptr %t4577
  store i64 %r4578, ptr %t4579
  store i64 -1, ptr %t4580
  %r4581 = load i64, ptr %t4579
  %r4582 = load i64, ptr %t4580
  %r4583 = icmp eq i64 %r4581, %r4582
  %r4584 = zext i1 %r4583 to i64
  store i64 %r4584, ptr %t4585
  %r4586 = load i64, ptr %t4585
  %r4587 = icmp ne i64 %r4586, 0
  store i64 zeroinitializer, ptr %t4588
  br i1 %r4587, label %L4589, label %L4591
L4589:
  store i64 0, ptr %t4592
  %r4593 = load i64, ptr %t4592
  ret i64 %r4593
L4594:
  store i64 0, ptr %t4588
  br label %L4591
L4591:
  %r4595 = load i64, ptr %t4577
  store i64 %r4595, ptr %t4596
  %r4597 = load i64, ptr %t4596
  %r4598 = call i64 @rt_vec_obj(i64 %r4597)
  store i64 %r4598, ptr %t4599
  %r4600 = load i64, ptr %t4599
  store i64 %r4600, ptr %t4601
  %r4602 = load i64, ptr %t4601
  store i64 %r4602, ptr %t4603
  %r4604 = load i64, ptr %t4603
  %r4605 = call i64 @rt_peek(i64 %r4604)
  store i64 %r4605, ptr %t4606
  %r4607 = load i64, ptr %t4606
  store i64 %r4607, ptr %t4608
  %r4609 = load i64, ptr %t4601
  store i64 %r4609, ptr %t4610
  store i64 24, ptr %t4611
  %r4612 = load i64, ptr %t4610
  %r4613 = load i64, ptr %t4611
  %r4614 = call i64 @rt_wadd(i64 %r4612, i64 %r4613, i64 7)
  store i64 %r4614, ptr %t4615
  %r4616 = load i64, ptr %t4615
  %r4617 = call i64 @rt_peek(i64 %r4616)
  store i64 %r4617, ptr %t4618
  %r4619 = load i64, ptr %t4618
  store i64 %r4619, ptr %t4620
  store i64 0, ptr %t4621
  %r4622 = load i64, ptr %t4621
  store i64 %r4622, ptr %t4623
  br label %L4624
L4624:
  %r4627 = load i64, ptr %t4623
  store i64 %r4627, ptr %t4628
  %r4629 = load i64, ptr %t4608
  store i64 %r4629, ptr %t4630
  %r4631 = load i64, ptr %t4628
  %r4632 = load i64, ptr %t4630
  %r4633 = icmp slt i64 %r4631, %r4632
  %r4634 = zext i1 %r4633 to i64
  store i64 %r4634, ptr %t4635
  %r4636 = load i64, ptr %t4635
  %r4637 = icmp ne i64 %r4636, 0
  br i1 %r4637, label %L4625, label %L4626
L4625:
  %r4638 = load i64, ptr %t4620
  store i64 %r4638, ptr %t4639
  %r4640 = load i64, ptr %t4639
  %r4641 = load i64, ptr %t4577
  store i64 %r4641, ptr %t4642
  %r4643 = load i64, ptr %t4642
  %r4644 = call i64 @rt_v_slot(i64 %r4643)
  store i64 %r4644, ptr %t4645
  store i64 16, ptr %t4646
  %r4647 = load i64, ptr %t4645
  %r4648 = load i64, ptr %t4646
  %r4649 = call i64 @rt_wadd(i64 %r4647, i64 %r4648, i64 7)
  store i64 %r4649, ptr %t4650
  %r4651 = load i64, ptr %t4650
  %r4652 = call i64 @rt_peek(i64 %r4651)
  store i64 %r4652, ptr %t4653
  %r4654 = load i64, ptr %t4623
  store i64 %r4654, ptr %t4655
  store i64 8, ptr %t4656
  %r4657 = load i64, ptr %t4655
  %r4658 = load i64, ptr %t4656
  %r4659 = call i64 @rt_wmul(i64 %r4657, i64 %r4658, i64 7)
  store i64 %r4659, ptr %t4660
  %r4661 = load i64, ptr %t4653
  %r4662 = load i64, ptr %t4660
  %r4663 = call i64 @rt_wadd(i64 %r4661, i64 %r4662, i64 7)
  store i64 %r4663, ptr %t4664
  %r4665 = load i64, ptr %t4664
  %r4666 = call i64 @rt_peek(i64 %r4665)
  store i64 %r4666, ptr %t4667
  %r4668 = load i64, ptr %t4667
  %r4669 = call i64 @rt_vec_drop_elem(i64 %r4640,i64 %r4668)
  store i64 %r4669, ptr %t4670
  store i64 1, ptr %t4671
  %r4672 = load i64, ptr %t4623
  %r4673 = load i64, ptr %t4671
  %r4674 = call i64 @rt_wadd(i64 %r4672, i64 %r4673, i64 7)
  store i64 %r4674, ptr %t4675
  %r4676 = load i64, ptr %t4675
  store i64 %r4676, ptr %t4623
  br label %L4624
L4626:
  %r4677 = load i64, ptr %t4577
  store i64 %r4677, ptr %t4678
  %r4679 = load i64, ptr %t4678
  %r4680 = call i64 @rt_v_slot(i64 %r4679)
  store i64 %r4680, ptr %t4681
  %r4682 = load i64, ptr %t4681
  store i64 %r4682, ptr %t4683
  %r4684 = load i64, ptr %t4683
  store i64 %r4684, ptr %t4685
  store i64 16, ptr %t4686
  %r4687 = load i64, ptr %t4685
  %r4688 = load i64, ptr %t4686
  %r4689 = call i64 @rt_wadd(i64 %r4687, i64 %r4688, i64 7)
  store i64 %r4689, ptr %t4690
  %r4691 = load i64, ptr %t4690
  %r4692 = call i64 @rt_peek(i64 %r4691)
  store i64 %r4692, ptr %t4693
  %r4694 = load i64, ptr %t4693
  %r4695 = load i64, ptr %t4693
  call void @free(i64 %r4695)
  %r4696 = load i64, ptr %t4683
  store i64 %r4696, ptr %t4697
  store i64 16, ptr %t4698
  %r4699 = load i64, ptr %t4697
  %r4700 = load i64, ptr %t4698
  %r4701 = call i64 @rt_wadd(i64 %r4699, i64 %r4700, i64 7)
  store i64 %r4701, ptr %t4702
  %r4703 = load i64, ptr %t4702
  store i64 0, ptr %t4704
  %r4705 = load i64, ptr %t4704
  %r4706 = call i64 @rt_poke(i64 %r4703,i64 %r4705)
  store i64 %r4706, ptr %t4707
  %r4708 = load i64, ptr %t4683
  store i64 %r4708, ptr %t4709
  store i64 8, ptr %t4710
  %r4711 = load i64, ptr %t4709
  %r4712 = load i64, ptr %t4710
  %r4713 = call i64 @rt_wadd(i64 %r4711, i64 %r4712, i64 7)
  store i64 %r4713, ptr %t4714
  %r4715 = load i64, ptr %t4714
  store i64 -1, ptr %t4716
  %r4717 = load i64, ptr %t4716
  %r4718 = call i64 @rt_poke(i64 %r4715,i64 %r4717)
  store i64 %r4718, ptr %t4719
  %r4720 = load i64, ptr %t4683
  store i64 %r4720, ptr %t4721
  %r4722 = load i64, ptr %t4721
  store i64 8, ptr %t4723
  %r4724 = load i64, ptr %t4723
  %r4725 = call i64 @rt_st(i64 %r4724)
  store i64 %r4725, ptr %t4726
  store i64 1, ptr %t4727
  %r4728 = load i64, ptr %t4726
  %r4729 = load i64, ptr %t4727
  %r4730 = call i64 @rt_wsub(i64 %r4728, i64 %r4729, i64 7)
  store i64 %r4730, ptr %t4731
  %r4732 = load i64, ptr %t4731
  %r4733 = call i64 @rt_poke(i64 %r4722,i64 %r4732)
  store i64 %r4733, ptr %t4734
  store i64 8, ptr %t4735
  %r4736 = load i64, ptr %t4735
  %r4737 = load i64, ptr %t4577
  store i64 %r4737, ptr %t4738
  store i64 1, ptr %t4739
  %r4740 = load i64, ptr %t4738
  %r4741 = load i64, ptr %t4739
  %r4742 = call i64 @rt_wadd(i64 %r4740, i64 %r4741, i64 7)
  store i64 %r4742, ptr %t4743
  %r4744 = load i64, ptr %t4743
  %r4745 = call i64 @rt_set_st(i64 %r4736,i64 %r4744)
  store i64 %r4745, ptr %t4746
  store i64 9, ptr %t4747
  %r4748 = load i64, ptr %t4747
  store i64 9, ptr %t4749
  %r4750 = load i64, ptr %t4749
  %r4751 = call i64 @rt_st(i64 %r4750)
  store i64 %r4751, ptr %t4752
  store i64 1, ptr %t4753
  %r4754 = load i64, ptr %t4752
  %r4755 = load i64, ptr %t4753
  %r4756 = call i64 @rt_wsub(i64 %r4754, i64 %r4755, i64 7)
  store i64 %r4756, ptr %t4757
  %r4758 = load i64, ptr %t4757
  %r4759 = call i64 @rt_set_st(i64 %r4748,i64 %r4758)
  store i64 %r4759, ptr %t4760
  store i64 0, ptr %t4761
  %r4762 = load i64, ptr %t4761
  ret i64 %r4762
}
define i64 @rt_vec_len(i64 %a106) {
entry:
  %t4763 = alloca i64
  %t4765 = alloca i64
  %t4768 = alloca i64
  %t4771 = alloca i64
  store i64 %a106, ptr %t4763
  %r4764 = load i64, ptr %t4763
  store i64 %r4764, ptr %t4765
  %r4766 = load i64, ptr %t4765
  %r4767 = call i64 @rt_vec_obj(i64 %r4766)
  store i64 %r4767, ptr %t4768
  %r4769 = load i64, ptr %t4768
  %r4770 = call i64 @rt_peek(i64 %r4769)
  store i64 %r4770, ptr %t4771
  %r4772 = load i64, ptr %t4771
  ret i64 %r4772
}
define i64 @rt_vec_push(i64 %a107,i64 %a108) {
entry:
  %t4773 = alloca i64
  %t4774 = alloca i64
  %t4776 = alloca i64
  %t4779 = alloca i64
  %t4781 = alloca i64
  %t4783 = alloca i64
  %t4786 = alloca i64
  %t4788 = alloca i64
  %t4790 = alloca i64
  %t4791 = alloca i64
  %t4795 = alloca i64
  %t4797 = alloca i64
  %t4798 = alloca i64
  %t4802 = alloca i64
  %t4805 = alloca i64
  %t4810 = alloca i64
  %t4818 = alloca i64
  %t4819 = alloca i64
  %t4823 = alloca i64
  %t4826 = alloca i64
  %t4829 = alloca i64
  %t4830 = alloca i64
  %t4834 = alloca i64
  %t4836 = alloca i64
  %t4839 = alloca i64
  %t4841 = alloca i64
  %t4843 = alloca i64
  %t4845 = alloca i64
  %t4846 = alloca i64
  %t4850 = alloca i64
  %t4855 = alloca i64
  %t4863 = alloca i64
  %t4858 = alloca i64
  %t4865 = alloca i64
  %t4866 = alloca i64
  %t4870 = alloca i64
  %t4873 = alloca i64
  %t4874 = alloca i64
  %t4878 = alloca i64
  %t4881 = alloca i64
  %t4884 = alloca i64
  %t4885 = alloca i64
  %t4889 = alloca i64
  %t4892 = alloca i64
  %t4895 = alloca i64
  %t4897 = alloca i64
  %t4898 = alloca i64
  %t4902 = alloca i64
  %t4905 = alloca i64
  %t4908 = alloca i64
  %t4813 = alloca i64
  %t4910 = alloca i64
  %t4911 = alloca i64
  %t4915 = alloca i64
  %t4918 = alloca i64
  %t4920 = alloca i64
  %t4921 = alloca i64
  %t4925 = alloca i64
  %t4929 = alloca i64
  %t4932 = alloca i64
  %t4935 = alloca i64
  %t4937 = alloca i64
  %t4940 = alloca i64
  %t4941 = alloca i64
  %t4945 = alloca i64
  %t4948 = alloca i64
  %t4949 = alloca i64
  store i64 %a107, ptr %t4773
  store i64 %a108, ptr %t4774
  %r4775 = load i64, ptr %t4773
  store i64 %r4775, ptr %t4776
  %r4777 = load i64, ptr %t4776
  %r4778 = call i64 @rt_vec_obj(i64 %r4777)
  store i64 %r4778, ptr %t4779
  %r4780 = load i64, ptr %t4779
  store i64 %r4780, ptr %t4781
  %r4782 = load i64, ptr %t4781
  store i64 %r4782, ptr %t4783
  %r4784 = load i64, ptr %t4783
  %r4785 = call i64 @rt_peek(i64 %r4784)
  store i64 %r4785, ptr %t4786
  %r4787 = load i64, ptr %t4786
  store i64 %r4787, ptr %t4788
  %r4789 = load i64, ptr %t4788
  store i64 %r4789, ptr %t4790
  store i64 1, ptr %t4791
  %r4792 = load i64, ptr %t4790
  %r4793 = load i64, ptr %t4791
  %r4794 = call i64 @rt_wadd(i64 %r4792, i64 %r4793, i64 7)
  store i64 %r4794, ptr %t4795
  %r4796 = load i64, ptr %t4781
  store i64 %r4796, ptr %t4797
  store i64 8, ptr %t4798
  %r4799 = load i64, ptr %t4797
  %r4800 = load i64, ptr %t4798
  %r4801 = call i64 @rt_wadd(i64 %r4799, i64 %r4800, i64 7)
  store i64 %r4801, ptr %t4802
  %r4803 = load i64, ptr %t4802
  %r4804 = call i64 @rt_peek(i64 %r4803)
  store i64 %r4804, ptr %t4805
  %r4806 = load i64, ptr %t4795
  %r4807 = load i64, ptr %t4805
  %r4808 = icmp sgt i64 %r4806, %r4807
  %r4809 = zext i1 %r4808 to i64
  store i64 %r4809, ptr %t4810
  %r4811 = load i64, ptr %t4810
  %r4812 = icmp ne i64 %r4811, 0
  store i64 zeroinitializer, ptr %t4813
  br i1 %r4812, label %L4814, label %L4816
L4814:
  %r4817 = load i64, ptr %t4781
  store i64 %r4817, ptr %t4818
  store i64 8, ptr %t4819
  %r4820 = load i64, ptr %t4818
  %r4821 = load i64, ptr %t4819
  %r4822 = call i64 @rt_wadd(i64 %r4820, i64 %r4821, i64 7)
  store i64 %r4822, ptr %t4823
  %r4824 = load i64, ptr %t4823
  %r4825 = call i64 @rt_peek(i64 %r4824)
  store i64 %r4825, ptr %t4826
  %r4827 = load i64, ptr %t4826
  %r4828 = load i64, ptr %t4788
  store i64 %r4828, ptr %t4829
  store i64 1, ptr %t4830
  %r4831 = load i64, ptr %t4829
  %r4832 = load i64, ptr %t4830
  %r4833 = call i64 @rt_wadd(i64 %r4831, i64 %r4832, i64 7)
  store i64 %r4833, ptr %t4834
  %r4835 = load i64, ptr %t4834
  store i64 8, ptr %t4836
  %r4837 = load i64, ptr %t4836
  %r4838 = call i64 @rt_grown_cap(i64 %r4827,i64 %r4835,i64 %r4837)
  store i64 %r4838, ptr %t4839
  %r4840 = load i64, ptr %t4839
  store i64 %r4840, ptr %t4841
  %r4842 = load i64, ptr %t4841
  store i64 %r4842, ptr %t4843
  %r4844 = call i64 @rt_max_word()
  store i64 %r4844, ptr %t4845
  store i64 8, ptr %t4846
  %r4847 = load i64, ptr %t4845
  %r4848 = load i64, ptr %t4846
  %r4849 = call i64 @rt_wquotient(i64 %r4847, i64 %r4848, i64 7)
  store i64 %r4849, ptr %t4850
  %r4851 = load i64, ptr %t4843
  %r4852 = load i64, ptr %t4850
  %r4853 = icmp sgt i64 %r4851, %r4852
  %r4854 = zext i1 %r4853 to i64
  store i64 %r4854, ptr %t4855
  %r4856 = load i64, ptr %t4855
  %r4857 = icmp ne i64 %r4856, 0
  store i64 zeroinitializer, ptr %t4858
  br i1 %r4857, label %L4859, label %L4861
L4859:
  %r4862 = call i64 @rt_sv_fail()
  store i64 %r4862, ptr %t4863
  store i64 0, ptr %t4858
  br label %L4861
L4861:
  %r4864 = load i64, ptr %t4781
  store i64 %r4864, ptr %t4865
  store i64 16, ptr %t4866
  %r4867 = load i64, ptr %t4865
  %r4868 = load i64, ptr %t4866
  %r4869 = call i64 @rt_wadd(i64 %r4867, i64 %r4868, i64 7)
  store i64 %r4869, ptr %t4870
  %r4871 = load i64, ptr %t4870
  %r4872 = load i64, ptr %t4781
  store i64 %r4872, ptr %t4873
  store i64 16, ptr %t4874
  %r4875 = load i64, ptr %t4873
  %r4876 = load i64, ptr %t4874
  %r4877 = call i64 @rt_wadd(i64 %r4875, i64 %r4876, i64 7)
  store i64 %r4877, ptr %t4878
  %r4879 = load i64, ptr %t4878
  %r4880 = call i64 @rt_peek(i64 %r4879)
  store i64 %r4880, ptr %t4881
  %r4882 = load i64, ptr %t4881
  %r4883 = load i64, ptr %t4841
  store i64 %r4883, ptr %t4884
  store i64 8, ptr %t4885
  %r4886 = load i64, ptr %t4884
  %r4887 = load i64, ptr %t4885
  %r4888 = call i64 @rt_wmul(i64 %r4886, i64 %r4887, i64 7)
  store i64 %r4888, ptr %t4889
  %r4890 = load i64, ptr %t4889
  %r4891 = call i64 @rt_resize(i64 %r4882,i64 %r4890)
  store i64 %r4891, ptr %t4892
  %r4893 = load i64, ptr %t4892
  %r4894 = call i64 @rt_poke(i64 %r4871,i64 %r4893)
  store i64 %r4894, ptr %t4895
  %r4896 = load i64, ptr %t4781
  store i64 %r4896, ptr %t4897
  store i64 8, ptr %t4898
  %r4899 = load i64, ptr %t4897
  %r4900 = load i64, ptr %t4898
  %r4901 = call i64 @rt_wadd(i64 %r4899, i64 %r4900, i64 7)
  store i64 %r4901, ptr %t4902
  %r4903 = load i64, ptr %t4902
  %r4904 = load i64, ptr %t4841
  store i64 %r4904, ptr %t4905
  %r4906 = load i64, ptr %t4905
  %r4907 = call i64 @rt_poke(i64 %r4903,i64 %r4906)
  store i64 %r4907, ptr %t4908
  store i64 0, ptr %t4813
  br label %L4816
L4816:
  %r4909 = load i64, ptr %t4781
  store i64 %r4909, ptr %t4910
  store i64 16, ptr %t4911
  %r4912 = load i64, ptr %t4910
  %r4913 = load i64, ptr %t4911
  %r4914 = call i64 @rt_wadd(i64 %r4912, i64 %r4913, i64 7)
  store i64 %r4914, ptr %t4915
  %r4916 = load i64, ptr %t4915
  %r4917 = call i64 @rt_peek(i64 %r4916)
  store i64 %r4917, ptr %t4918
  %r4919 = load i64, ptr %t4788
  store i64 %r4919, ptr %t4920
  store i64 8, ptr %t4921
  %r4922 = load i64, ptr %t4920
  %r4923 = load i64, ptr %t4921
  %r4924 = call i64 @rt_wmul(i64 %r4922, i64 %r4923, i64 7)
  store i64 %r4924, ptr %t4925
  %r4926 = load i64, ptr %t4918
  %r4927 = load i64, ptr %t4925
  %r4928 = call i64 @rt_wadd(i64 %r4926, i64 %r4927, i64 7)
  store i64 %r4928, ptr %t4929
  %r4930 = load i64, ptr %t4929
  %r4931 = load i64, ptr %t4774
  store i64 %r4931, ptr %t4932
  %r4933 = load i64, ptr %t4932
  %r4934 = call i64 @rt_poke(i64 %r4930,i64 %r4933)
  store i64 %r4934, ptr %t4935
  %r4936 = load i64, ptr %t4781
  store i64 %r4936, ptr %t4937
  %r4938 = load i64, ptr %t4937
  %r4939 = load i64, ptr %t4788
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
define i64 @rt_oob(i64 %a109) {
entry:
  %t4951 = alloca i64
  %t4953 = alloca i64
  %t4955 = alloca i64
  %t4957 = alloca i64
  %t4960 = alloca i64
  %t4962 = alloca i64
  store i64 %a109, ptr %t4951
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
define i64 @rt_vec_get(i64 %a110,i64 %a111) {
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
  %t5016 = alloca i64
  %t5020 = alloca i64
  %t5023 = alloca i64
  %t5025 = alloca i64
  %t5026 = alloca i64
  %t5030 = alloca i64
  %t5034 = alloca i64
  %t5037 = alloca i64
  store i64 %a110, ptr %t4964
  store i64 %a111, ptr %t4965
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
  store i64 16, ptr %t5016
  %r5017 = load i64, ptr %t5015
  %r5018 = load i64, ptr %t5016
  %r5019 = call i64 @rt_wadd(i64 %r5017, i64 %r5018, i64 7)
  store i64 %r5019, ptr %t5020
  %r5021 = load i64, ptr %t5020
  %r5022 = call i64 @rt_peek(i64 %r5021)
  store i64 %r5022, ptr %t5023
  %r5024 = load i64, ptr %t4965
  store i64 %r5024, ptr %t5025
  store i64 8, ptr %t5026
  %r5027 = load i64, ptr %t5025
  %r5028 = load i64, ptr %t5026
  %r5029 = call i64 @rt_wmul(i64 %r5027, i64 %r5028, i64 7)
  store i64 %r5029, ptr %t5030
  %r5031 = load i64, ptr %t5023
  %r5032 = load i64, ptr %t5030
  %r5033 = call i64 @rt_wadd(i64 %r5031, i64 %r5032, i64 7)
  store i64 %r5033, ptr %t5034
  %r5035 = load i64, ptr %t5034
  %r5036 = call i64 @rt_peek(i64 %r5035)
  store i64 %r5036, ptr %t5037
  %r5038 = load i64, ptr %t5037
  ret i64 %r5038
}
define i64 @rt_vec_set(i64 %a112,i64 %a113,i64 %a114) {
entry:
  %t5039 = alloca i64
  %t5040 = alloca i64
  %t5041 = alloca i64
  %t5043 = alloca i64
  %t5046 = alloca i64
  %t5048 = alloca i64
  %t5050 = alloca i64
  %t5051 = alloca i64
  %t5056 = alloca i64
  %t5058 = alloca i64
  %t5064 = alloca i64
  %t5066 = alloca i64
  %t5069 = alloca i64
  %t5074 = alloca i64
  %t5083 = alloca i64
  %t5086 = alloca i64
  %t5089 = alloca i64
  %t5078 = alloca i64
  %t5091 = alloca i64
  %t5092 = alloca i64
  %t5096 = alloca i64
  %t5099 = alloca i64
  %t5101 = alloca i64
  %t5102 = alloca i64
  %t5106 = alloca i64
  %t5110 = alloca i64
  %t5113 = alloca i64
  %t5116 = alloca i64
  %t5117 = alloca i64
  store i64 %a112, ptr %t5039
  store i64 %a113, ptr %t5040
  store i64 %a114, ptr %t5041
  %r5042 = load i64, ptr %t5039
  store i64 %r5042, ptr %t5043
  %r5044 = load i64, ptr %t5043
  %r5045 = call i64 @rt_vec_obj(i64 %r5044)
  store i64 %r5045, ptr %t5046
  %r5047 = load i64, ptr %t5046
  store i64 %r5047, ptr %t5048
  %r5049 = load i64, ptr %t5040
  store i64 %r5049, ptr %t5050
  store i64 0, ptr %t5051
  %r5052 = load i64, ptr %t5050
  %r5053 = load i64, ptr %t5051
  %r5054 = icmp slt i64 %r5052, %r5053
  %r5055 = zext i1 %r5054 to i64
  store i64 %r5055, ptr %t5056
  %r5057 = load i64, ptr %t5056
  store i64 %r5057, ptr %t5058
  %r5059 = load i64, ptr %t5058
  %r5060 = icmp ne i64 %r5059, 0
  br i1 %r5060, label %L5062, label %L5061
L5061:
  %r5063 = load i64, ptr %t5040
  store i64 %r5063, ptr %t5064
  %r5065 = load i64, ptr %t5048
  store i64 %r5065, ptr %t5066
  %r5067 = load i64, ptr %t5066
  %r5068 = call i64 @rt_peek(i64 %r5067)
  store i64 %r5068, ptr %t5069
  %r5070 = load i64, ptr %t5064
  %r5071 = load i64, ptr %t5069
  %r5072 = icmp sge i64 %r5070, %r5071
  %r5073 = zext i1 %r5072 to i64
  store i64 %r5073, ptr %t5074
  %r5075 = load i64, ptr %t5074
  store i64 %r5075, ptr %t5058
  br label %L5062
L5062:
  %r5076 = load i64, ptr %t5058
  %r5077 = icmp ne i64 %r5076, 0
  store i64 zeroinitializer, ptr %t5078
  br i1 %r5077, label %L5079, label %L5081
L5079:
  %r5082 = load i64, ptr %t5048
  store i64 %r5082, ptr %t5083
  %r5084 = load i64, ptr %t5083
  %r5085 = call i64 @rt_peek(i64 %r5084)
  store i64 %r5085, ptr %t5086
  %r5087 = load i64, ptr %t5086
  %r5088 = call i64 @rt_oob(i64 %r5087)
  store i64 %r5088, ptr %t5089
  store i64 0, ptr %t5078
  br label %L5081
L5081:
  %r5090 = load i64, ptr %t5048
  store i64 %r5090, ptr %t5091
  store i64 16, ptr %t5092
  %r5093 = load i64, ptr %t5091
  %r5094 = load i64, ptr %t5092
  %r5095 = call i64 @rt_wadd(i64 %r5093, i64 %r5094, i64 7)
  store i64 %r5095, ptr %t5096
  %r5097 = load i64, ptr %t5096
  %r5098 = call i64 @rt_peek(i64 %r5097)
  store i64 %r5098, ptr %t5099
  %r5100 = load i64, ptr %t5040
  store i64 %r5100, ptr %t5101
  store i64 8, ptr %t5102
  %r5103 = load i64, ptr %t5101
  %r5104 = load i64, ptr %t5102
  %r5105 = call i64 @rt_wmul(i64 %r5103, i64 %r5104, i64 7)
  store i64 %r5105, ptr %t5106
  %r5107 = load i64, ptr %t5099
  %r5108 = load i64, ptr %t5106
  %r5109 = call i64 @rt_wadd(i64 %r5107, i64 %r5108, i64 7)
  store i64 %r5109, ptr %t5110
  %r5111 = load i64, ptr %t5110
  %r5112 = load i64, ptr %t5041
  store i64 %r5112, ptr %t5113
  %r5114 = load i64, ptr %t5113
  %r5115 = call i64 @rt_poke(i64 %r5111,i64 %r5114)
  store i64 %r5115, ptr %t5116
  store i64 0, ptr %t5117
  %r5118 = load i64, ptr %t5117
  ret i64 %r5118
}
define i64 @rt_vec_pushk(i64 %a115,i64 %a116,i64 %a117) {
entry:
  %t5119 = alloca i64
  %t5120 = alloca i64
  %t5121 = alloca i64
  %t5123 = alloca i64
  %t5126 = alloca i64
  %t5127 = alloca i64
  %t5131 = alloca i64
  %t5134 = alloca i64
  %t5137 = alloca i64
  %t5139 = alloca i64
  %t5142 = alloca i64
  %t5145 = alloca i64
  store i64 %a115, ptr %t5119
  store i64 %a116, ptr %t5120
  store i64 %a117, ptr %t5121
  %r5122 = load i64, ptr %t5119
  store i64 %r5122, ptr %t5123
  %r5124 = load i64, ptr %t5123
  %r5125 = call i64 @rt_vec_obj(i64 %r5124)
  store i64 %r5125, ptr %t5126
  store i64 24, ptr %t5127
  %r5128 = load i64, ptr %t5126
  %r5129 = load i64, ptr %t5127
  %r5130 = call i64 @rt_wadd(i64 %r5128, i64 %r5129, i64 7)
  store i64 %r5130, ptr %t5131
  %r5132 = load i64, ptr %t5131
  %r5133 = load i64, ptr %t5121
  store i64 %r5133, ptr %t5134
  %r5135 = load i64, ptr %t5134
  %r5136 = call i64 @rt_poke(i64 %r5132,i64 %r5135)
  store i64 %r5136, ptr %t5137
  %r5138 = load i64, ptr %t5119
  store i64 %r5138, ptr %t5139
  %r5140 = load i64, ptr %t5139
  %r5141 = load i64, ptr %t5120
  store i64 %r5141, ptr %t5142
  %r5143 = load i64, ptr %t5142
  %r5144 = call i64 @rt_vec_push(i64 %r5140,i64 %r5143)
  store i64 %r5144, ptr %t5145
  %r5146 = load i64, ptr %t5145
  ret i64 %r5146
}
define i64 @rt_vec_set_own(i64 %a118,i64 %a119,i64 %a120,i64 %a121) {
entry:
  %t5147 = alloca i64
  %t5148 = alloca i64
  %t5149 = alloca i64
  %t5150 = alloca i64
  %t5152 = alloca i64
  %t5155 = alloca i64
  %t5157 = alloca i64
  %t5159 = alloca i64
  %t5160 = alloca i64
  %t5165 = alloca i64
  %t5167 = alloca i64
  %t5173 = alloca i64
  %t5175 = alloca i64
  %t5178 = alloca i64
  %t5183 = alloca i64
  %t5192 = alloca i64
  %t5195 = alloca i64
  %t5198 = alloca i64
  %t5187 = alloca i64
  %t5200 = alloca i64
  %t5201 = alloca i64
  %t5205 = alloca i64
  %t5208 = alloca i64
  %t5211 = alloca i64
  %t5213 = alloca i64
  %t5214 = alloca i64
  %t5218 = alloca i64
  %t5221 = alloca i64
  %t5223 = alloca i64
  %t5224 = alloca i64
  %t5228 = alloca i64
  %t5232 = alloca i64
  %t5234 = alloca i64
  %t5236 = alloca i64
  %t5239 = alloca i64
  %t5241 = alloca i64
  %t5243 = alloca i64
  %t5246 = alloca i64
  %t5249 = alloca i64
  %t5251 = alloca i64
  %t5254 = alloca i64
  %t5257 = alloca i64
  %t5258 = alloca i64
  store i64 %a118, ptr %t5147
  store i64 %a119, ptr %t5148
  store i64 %a120, ptr %t5149
  store i64 %a121, ptr %t5150
  %r5151 = load i64, ptr %t5147
  store i64 %r5151, ptr %t5152
  %r5153 = load i64, ptr %t5152
  %r5154 = call i64 @rt_vec_obj(i64 %r5153)
  store i64 %r5154, ptr %t5155
  %r5156 = load i64, ptr %t5155
  store i64 %r5156, ptr %t5157
  %r5158 = load i64, ptr %t5148
  store i64 %r5158, ptr %t5159
  store i64 0, ptr %t5160
  %r5161 = load i64, ptr %t5159
  %r5162 = load i64, ptr %t5160
  %r5163 = icmp slt i64 %r5161, %r5162
  %r5164 = zext i1 %r5163 to i64
  store i64 %r5164, ptr %t5165
  %r5166 = load i64, ptr %t5165
  store i64 %r5166, ptr %t5167
  %r5168 = load i64, ptr %t5167
  %r5169 = icmp ne i64 %r5168, 0
  br i1 %r5169, label %L5171, label %L5170
L5170:
  %r5172 = load i64, ptr %t5148
  store i64 %r5172, ptr %t5173
  %r5174 = load i64, ptr %t5157
  store i64 %r5174, ptr %t5175
  %r5176 = load i64, ptr %t5175
  %r5177 = call i64 @rt_peek(i64 %r5176)
  store i64 %r5177, ptr %t5178
  %r5179 = load i64, ptr %t5173
  %r5180 = load i64, ptr %t5178
  %r5181 = icmp sge i64 %r5179, %r5180
  %r5182 = zext i1 %r5181 to i64
  store i64 %r5182, ptr %t5183
  %r5184 = load i64, ptr %t5183
  store i64 %r5184, ptr %t5167
  br label %L5171
L5171:
  %r5185 = load i64, ptr %t5167
  %r5186 = icmp ne i64 %r5185, 0
  store i64 zeroinitializer, ptr %t5187
  br i1 %r5186, label %L5188, label %L5190
L5188:
  %r5191 = load i64, ptr %t5157
  store i64 %r5191, ptr %t5192
  %r5193 = load i64, ptr %t5192
  %r5194 = call i64 @rt_peek(i64 %r5193)
  store i64 %r5194, ptr %t5195
  %r5196 = load i64, ptr %t5195
  %r5197 = call i64 @rt_oob(i64 %r5196)
  store i64 %r5197, ptr %t5198
  store i64 0, ptr %t5187
  br label %L5190
L5190:
  %r5199 = load i64, ptr %t5157
  store i64 %r5199, ptr %t5200
  store i64 24, ptr %t5201
  %r5202 = load i64, ptr %t5200
  %r5203 = load i64, ptr %t5201
  %r5204 = call i64 @rt_wadd(i64 %r5202, i64 %r5203, i64 7)
  store i64 %r5204, ptr %t5205
  %r5206 = load i64, ptr %t5205
  %r5207 = load i64, ptr %t5150
  store i64 %r5207, ptr %t5208
  %r5209 = load i64, ptr %t5208
  %r5210 = call i64 @rt_poke(i64 %r5206,i64 %r5209)
  store i64 %r5210, ptr %t5211
  %r5212 = load i64, ptr %t5157
  store i64 %r5212, ptr %t5213
  store i64 16, ptr %t5214
  %r5215 = load i64, ptr %t5213
  %r5216 = load i64, ptr %t5214
  %r5217 = call i64 @rt_wadd(i64 %r5215, i64 %r5216, i64 7)
  store i64 %r5217, ptr %t5218
  %r5219 = load i64, ptr %t5218
  %r5220 = call i64 @rt_peek(i64 %r5219)
  store i64 %r5220, ptr %t5221
  %r5222 = load i64, ptr %t5148
  store i64 %r5222, ptr %t5223
  store i64 8, ptr %t5224
  %r5225 = load i64, ptr %t5223
  %r5226 = load i64, ptr %t5224
  %r5227 = call i64 @rt_wmul(i64 %r5225, i64 %r5226, i64 7)
  store i64 %r5227, ptr %t5228
  %r5229 = load i64, ptr %t5221
  %r5230 = load i64, ptr %t5228
  %r5231 = call i64 @rt_wadd(i64 %r5229, i64 %r5230, i64 7)
  store i64 %r5231, ptr %t5232
  %r5233 = load i64, ptr %t5232
  store i64 %r5233, ptr %t5234
  %r5235 = load i64, ptr %t5234
  store i64 %r5235, ptr %t5236
  %r5237 = load i64, ptr %t5236
  %r5238 = call i64 @rt_peek(i64 %r5237)
  store i64 %r5238, ptr %t5239
  %r5240 = load i64, ptr %t5239
  store i64 %r5240, ptr %t5241
  %r5242 = load i64, ptr %t5234
  store i64 %r5242, ptr %t5243
  %r5244 = load i64, ptr %t5243
  %r5245 = load i64, ptr %t5149
  store i64 %r5245, ptr %t5246
  %r5247 = load i64, ptr %t5246
  %r5248 = call i64 @rt_poke(i64 %r5244,i64 %r5247)
  store i64 %r5248, ptr %t5249
  %r5250 = load i64, ptr %t5150
  store i64 %r5250, ptr %t5251
  %r5252 = load i64, ptr %t5251
  %r5253 = load i64, ptr %t5241
  store i64 %r5253, ptr %t5254
  %r5255 = load i64, ptr %t5254
  %r5256 = call i64 @rt_vec_drop_elem(i64 %r5252,i64 %r5255)
  store i64 %r5256, ptr %t5257
  store i64 0, ptr %t5258
  %r5259 = load i64, ptr %t5258
  ret i64 %r5259
}
define i64 @rt_vec_repeat(i64 %a122,i64 %a123,i64 %a124,i64 %a125) {
entry:
  %t5260 = alloca i64
  %t5261 = alloca i64
  %t5262 = alloca i64
  %t5263 = alloca i64
  %t5265 = alloca i64
  %t5266 = alloca i64
  %t5271 = alloca i64
  %t5279 = alloca i64
  %t5282 = alloca i64
  %t5285 = alloca i64
  %t5286 = alloca i64
  %t5274 = alloca i64
  %t5290 = alloca i64
  %t5293 = alloca i64
  %t5296 = alloca i64
  %t5299 = alloca i64
  %t5300 = alloca i64
  %t5302 = alloca i64
  %t5307 = alloca i64
  %t5309 = alloca i64
  %t5314 = alloca i64
  %t5318 = alloca i64
  %t5321 = alloca i64
  %t5324 = alloca i64
  %t5327 = alloca i64
  %t5330 = alloca i64
  %t5331 = alloca i64
  %t5335 = alloca i64
  %t5337 = alloca i64
  store i64 %a122, ptr %t5260
  store i64 %a123, ptr %t5261
  store i64 %a124, ptr %t5262
  store i64 %a125, ptr %t5263
  %r5264 = load i64, ptr %t5263
  store i64 %r5264, ptr %t5265
  store i64 0, ptr %t5266
  %r5267 = load i64, ptr %t5265
  %r5268 = load i64, ptr %t5266
  %r5269 = icmp sle i64 %r5267, %r5268
  %r5270 = zext i1 %r5269 to i64
  store i64 %r5270, ptr %t5271
  %r5272 = load i64, ptr %t5271
  %r5273 = icmp ne i64 %r5272, 0
  store i64 zeroinitializer, ptr %t5274
  br i1 %r5273, label %L5275, label %L5277
L5275:
  %r5278 = load i64, ptr %t5262
  store i64 %r5278, ptr %t5279
  %r5280 = load i64, ptr %t5279
  %r5281 = load i64, ptr %t5261
  store i64 %r5281, ptr %t5282
  %r5283 = load i64, ptr %t5282
  %r5284 = call i64 @rt_vec_drop_elem(i64 %r5280,i64 %r5283)
  store i64 %r5284, ptr %t5285
  store i64 0, ptr %t5286
  %r5287 = load i64, ptr %t5286
  ret i64 %r5287
L5288:
  store i64 0, ptr %t5274
  br label %L5277
L5277:
  %r5289 = load i64, ptr %t5260
  store i64 %r5289, ptr %t5290
  %r5291 = load i64, ptr %t5290
  %r5292 = load i64, ptr %t5261
  store i64 %r5292, ptr %t5293
  %r5294 = load i64, ptr %t5293
  %r5295 = load i64, ptr %t5262
  store i64 %r5295, ptr %t5296
  %r5297 = load i64, ptr %t5296
  %r5298 = call i64 @rt_vec_pushk(i64 %r5291,i64 %r5294,i64 %r5297)
  store i64 %r5298, ptr %t5299
  store i64 1, ptr %t5300
  %r5301 = load i64, ptr %t5300
  store i64 %r5301, ptr %t5302
  br label %L5303
L5303:
  %r5306 = load i64, ptr %t5302
  store i64 %r5306, ptr %t5307
  %r5308 = load i64, ptr %t5263
  store i64 %r5308, ptr %t5309
  %r5310 = load i64, ptr %t5307
  %r5311 = load i64, ptr %t5309
  %r5312 = icmp slt i64 %r5310, %r5311
  %r5313 = zext i1 %r5312 to i64
  store i64 %r5313, ptr %t5314
  %r5315 = load i64, ptr %t5314
  %r5316 = icmp ne i64 %r5315, 0
  br i1 %r5316, label %L5304, label %L5305
L5304:
  %r5317 = load i64, ptr %t5260
  store i64 %r5317, ptr %t5318
  %r5319 = load i64, ptr %t5318
  %r5320 = load i64, ptr %t5262
  store i64 %r5320, ptr %t5321
  %r5322 = load i64, ptr %t5321
  %r5323 = load i64, ptr %t5261
  store i64 %r5323, ptr %t5324
  %r5325 = load i64, ptr %t5324
  %r5326 = call i64 @rt_vec_copy_elem(i64 %r5322,i64 %r5325)
  store i64 %r5326, ptr %t5327
  %r5328 = load i64, ptr %t5327
  %r5329 = call i64 @rt_vec_push(i64 %r5319,i64 %r5328)
  store i64 %r5329, ptr %t5330
  store i64 1, ptr %t5331
  %r5332 = load i64, ptr %t5302
  %r5333 = load i64, ptr %t5331
  %r5334 = call i64 @rt_wadd(i64 %r5332, i64 %r5333, i64 7)
  store i64 %r5334, ptr %t5335
  %r5336 = load i64, ptr %t5335
  store i64 %r5336, ptr %t5302
  br label %L5303
L5305:
  store i64 0, ptr %t5337
  %r5338 = load i64, ptr %t5337
  ret i64 %r5338
}
define i64 @rt_vec_equal(i64 %a126,i64 %a127) {
entry:
  %t5339 = alloca i64
  %t5340 = alloca i64
  %t5342 = alloca i64
  %t5345 = alloca i64
  %t5347 = alloca i64
  %t5349 = alloca i64
  %t5352 = alloca i64
  %t5354 = alloca i64
  %t5356 = alloca i64
  %t5359 = alloca i64
  %t5361 = alloca i64
  %t5363 = alloca i64
  %t5365 = alloca i64
  %t5368 = alloca i64
  %t5373 = alloca i64
  %t5380 = alloca i64
  %t5376 = alloca i64
  %t5384 = alloca i64
  %t5385 = alloca i64
  %t5389 = alloca i64
  %t5392 = alloca i64
  %t5394 = alloca i64
  %t5395 = alloca i64
  %t5397 = alloca i64
  %t5402 = alloca i64
  %t5404 = alloca i64
  %t5409 = alloca i64
  %t5413 = alloca i64
  %t5416 = alloca i64
  %t5417 = alloca i64
  %t5421 = alloca i64
  %t5424 = alloca i64
  %t5426 = alloca i64
  %t5427 = alloca i64
  %t5431 = alloca i64
  %t5435 = alloca i64
  %t5438 = alloca i64
  %t5440 = alloca i64
  %t5442 = alloca i64
  %t5445 = alloca i64
  %t5446 = alloca i64
  %t5450 = alloca i64
  %t5453 = alloca i64
  %t5455 = alloca i64
  %t5456 = alloca i64
  %t5460 = alloca i64
  %t5464 = alloca i64
  %t5467 = alloca i64
  %t5469 = alloca i64
  %t5471 = alloca i64
  %t5472 = alloca i64
  %t5477 = alloca i64
  %t5485 = alloca i64
  %t5488 = alloca i64
  %t5491 = alloca i64
  %t5492 = alloca i64
  %t5497 = alloca i64
  %t5504 = alloca i64
  %t5500 = alloca i64
  %t5509 = alloca i64
  %t5511 = alloca i64
  %t5516 = alloca i64
  %t5523 = alloca i64
  %t5519 = alloca i64
  %t5480 = alloca i64
  %t5527 = alloca i64
  %t5531 = alloca i64
  %t5533 = alloca i64
  store i64 %a126, ptr %t5339
  store i64 %a127, ptr %t5340
  %r5341 = load i64, ptr %t5339
  store i64 %r5341, ptr %t5342
  %r5343 = load i64, ptr %t5342
  %r5344 = call i64 @rt_vec_obj(i64 %r5343)
  store i64 %r5344, ptr %t5345
  %r5346 = load i64, ptr %t5345
  store i64 %r5346, ptr %t5347
  %r5348 = load i64, ptr %t5340
  store i64 %r5348, ptr %t5349
  %r5350 = load i64, ptr %t5349
  %r5351 = call i64 @rt_vec_obj(i64 %r5350)
  store i64 %r5351, ptr %t5352
  %r5353 = load i64, ptr %t5352
  store i64 %r5353, ptr %t5354
  %r5355 = load i64, ptr %t5347
  store i64 %r5355, ptr %t5356
  %r5357 = load i64, ptr %t5356
  %r5358 = call i64 @rt_peek(i64 %r5357)
  store i64 %r5358, ptr %t5359
  %r5360 = load i64, ptr %t5359
  store i64 %r5360, ptr %t5361
  %r5362 = load i64, ptr %t5361
  store i64 %r5362, ptr %t5363
  %r5364 = load i64, ptr %t5354
  store i64 %r5364, ptr %t5365
  %r5366 = load i64, ptr %t5365
  %r5367 = call i64 @rt_peek(i64 %r5366)
  store i64 %r5367, ptr %t5368
  %r5369 = load i64, ptr %t5363
  %r5370 = load i64, ptr %t5368
  %r5371 = icmp ne i64 %r5369, %r5370
  %r5372 = zext i1 %r5371 to i64
  store i64 %r5372, ptr %t5373
  %r5374 = load i64, ptr %t5373
  %r5375 = icmp ne i64 %r5374, 0
  store i64 zeroinitializer, ptr %t5376
  br i1 %r5375, label %L5377, label %L5379
L5377:
  store i64 0, ptr %t5380
  %r5381 = load i64, ptr %t5380
  ret i64 %r5381
L5382:
  store i64 0, ptr %t5376
  br label %L5379
L5379:
  %r5383 = load i64, ptr %t5347
  store i64 %r5383, ptr %t5384
  store i64 24, ptr %t5385
  %r5386 = load i64, ptr %t5384
  %r5387 = load i64, ptr %t5385
  %r5388 = call i64 @rt_wadd(i64 %r5386, i64 %r5387, i64 7)
  store i64 %r5388, ptr %t5389
  %r5390 = load i64, ptr %t5389
  %r5391 = call i64 @rt_peek(i64 %r5390)
  store i64 %r5391, ptr %t5392
  %r5393 = load i64, ptr %t5392
  store i64 %r5393, ptr %t5394
  store i64 0, ptr %t5395
  %r5396 = load i64, ptr %t5395
  store i64 %r5396, ptr %t5397
  br label %L5398
L5398:
  %r5401 = load i64, ptr %t5397
  store i64 %r5401, ptr %t5402
  %r5403 = load i64, ptr %t5361
  store i64 %r5403, ptr %t5404
  %r5405 = load i64, ptr %t5402
  %r5406 = load i64, ptr %t5404
  %r5407 = icmp slt i64 %r5405, %r5406
  %r5408 = zext i1 %r5407 to i64
  store i64 %r5408, ptr %t5409
  %r5410 = load i64, ptr %t5409
  %r5411 = icmp ne i64 %r5410, 0
  br i1 %r5411, label %L5399, label %L5400
L5399:
  %r5412 = load i64, ptr %t5339
  store i64 %r5412, ptr %t5413
  %r5414 = load i64, ptr %t5413
  %r5415 = call i64 @rt_v_slot(i64 %r5414)
  store i64 %r5415, ptr %t5416
  store i64 16, ptr %t5417
  %r5418 = load i64, ptr %t5416
  %r5419 = load i64, ptr %t5417
  %r5420 = call i64 @rt_wadd(i64 %r5418, i64 %r5419, i64 7)
  store i64 %r5420, ptr %t5421
  %r5422 = load i64, ptr %t5421
  %r5423 = call i64 @rt_peek(i64 %r5422)
  store i64 %r5423, ptr %t5424
  %r5425 = load i64, ptr %t5397
  store i64 %r5425, ptr %t5426
  store i64 8, ptr %t5427
  %r5428 = load i64, ptr %t5426
  %r5429 = load i64, ptr %t5427
  %r5430 = call i64 @rt_wmul(i64 %r5428, i64 %r5429, i64 7)
  store i64 %r5430, ptr %t5431
  %r5432 = load i64, ptr %t5424
  %r5433 = load i64, ptr %t5431
  %r5434 = call i64 @rt_wadd(i64 %r5432, i64 %r5433, i64 7)
  store i64 %r5434, ptr %t5435
  %r5436 = load i64, ptr %t5435
  %r5437 = call i64 @rt_peek(i64 %r5436)
  store i64 %r5437, ptr %t5438
  %r5439 = load i64, ptr %t5438
  store i64 %r5439, ptr %t5440
  %r5441 = load i64, ptr %t5340
  store i64 %r5441, ptr %t5442
  %r5443 = load i64, ptr %t5442
  %r5444 = call i64 @rt_v_slot(i64 %r5443)
  store i64 %r5444, ptr %t5445
  store i64 16, ptr %t5446
  %r5447 = load i64, ptr %t5445
  %r5448 = load i64, ptr %t5446
  %r5449 = call i64 @rt_wadd(i64 %r5447, i64 %r5448, i64 7)
  store i64 %r5449, ptr %t5450
  %r5451 = load i64, ptr %t5450
  %r5452 = call i64 @rt_peek(i64 %r5451)
  store i64 %r5452, ptr %t5453
  %r5454 = load i64, ptr %t5397
  store i64 %r5454, ptr %t5455
  store i64 8, ptr %t5456
  %r5457 = load i64, ptr %t5455
  %r5458 = load i64, ptr %t5456
  %r5459 = call i64 @rt_wmul(i64 %r5457, i64 %r5458, i64 7)
  store i64 %r5459, ptr %t5460
  %r5461 = load i64, ptr %t5453
  %r5462 = load i64, ptr %t5460
  %r5463 = call i64 @rt_wadd(i64 %r5461, i64 %r5462, i64 7)
  store i64 %r5463, ptr %t5464
  %r5465 = load i64, ptr %t5464
  %r5466 = call i64 @rt_peek(i64 %r5465)
  store i64 %r5466, ptr %t5467
  %r5468 = load i64, ptr %t5467
  store i64 %r5468, ptr %t5469
  %r5470 = load i64, ptr %t5394
  store i64 %r5470, ptr %t5471
  store i64 1000000, ptr %t5472
  %r5473 = load i64, ptr %t5471
  %r5474 = load i64, ptr %t5472
  %r5475 = icmp sge i64 %r5473, %r5474
  %r5476 = zext i1 %r5475 to i64
  store i64 %r5476, ptr %t5477
  %r5478 = load i64, ptr %t5477
  %r5479 = icmp ne i64 %r5478, 0
  store i64 zeroinitializer, ptr %t5480
  br i1 %r5479, label %L5481, label %L5482
L5481:
  %r5484 = load i64, ptr %t5440
  store i64 %r5484, ptr %t5485
  %r5486 = load i64, ptr %t5485
  %r5487 = load i64, ptr %t5469
  store i64 %r5487, ptr %t5488
  %r5489 = load i64, ptr %t5488
  %r5490 = call i64 @rt_vec_equal(i64 %r5486,i64 %r5489)
  store i64 %r5490, ptr %t5491
  store i64 0, ptr %t5492
  %r5493 = load i64, ptr %t5491
  %r5494 = load i64, ptr %t5492
  %r5495 = icmp eq i64 %r5493, %r5494
  %r5496 = zext i1 %r5495 to i64
  store i64 %r5496, ptr %t5497
  %r5498 = load i64, ptr %t5497
  %r5499 = icmp ne i64 %r5498, 0
  store i64 zeroinitializer, ptr %t5500
  br i1 %r5499, label %L5501, label %L5503
L5501:
  store i64 0, ptr %t5504
  %r5505 = load i64, ptr %t5504
  ret i64 %r5505
L5506:
  store i64 0, ptr %t5500
  br label %L5503
L5503:
  %r5507 = load i64, ptr %t5500
  store i64 %r5507, ptr %t5480
  br label %L5483
L5482:
  %r5508 = load i64, ptr %t5440
  store i64 %r5508, ptr %t5509
  %r5510 = load i64, ptr %t5469
  store i64 %r5510, ptr %t5511
  %r5512 = load i64, ptr %t5509
  %r5513 = load i64, ptr %t5511
  %r5514 = icmp ne i64 %r5512, %r5513
  %r5515 = zext i1 %r5514 to i64
  store i64 %r5515, ptr %t5516
  %r5517 = load i64, ptr %t5516
  %r5518 = icmp ne i64 %r5517, 0
  store i64 zeroinitializer, ptr %t5519
  br i1 %r5518, label %L5520, label %L5522
L5520:
  store i64 0, ptr %t5523
  %r5524 = load i64, ptr %t5523
  ret i64 %r5524
L5525:
  store i64 0, ptr %t5519
  br label %L5522
L5522:
  %r5526 = load i64, ptr %t5519
  store i64 %r5526, ptr %t5480
  br label %L5483
L5483:
  store i64 1, ptr %t5527
  %r5528 = load i64, ptr %t5397
  %r5529 = load i64, ptr %t5527
  %r5530 = call i64 @rt_wadd(i64 %r5528, i64 %r5529, i64 7)
  store i64 %r5530, ptr %t5531
  %r5532 = load i64, ptr %t5531
  store i64 %r5532, ptr %t5397
  br label %L5398
L5400:
  store i64 1, ptr %t5533
  %r5534 = load i64, ptr %t5533
  ret i64 %r5534
}
define i64 @rt_vec_pop(i64 %a128) {
entry:
  %t5535 = alloca i64
  %t5537 = alloca i64
  %t5540 = alloca i64
  %t5542 = alloca i64
  %t5544 = alloca i64
  %t5547 = alloca i64
  %t5549 = alloca i64
  %t5551 = alloca i64
  %t5552 = alloca i64
  %t5557 = alloca i64
  %t5565 = alloca i64
  %t5567 = alloca i64
  %t5569 = alloca i64
  %t5560 = alloca i64
  %t5571 = alloca i64
  %t5574 = alloca i64
  %t5575 = alloca i64
  %t5579 = alloca i64
  %t5582 = alloca i64
  %t5584 = alloca i64
  %t5585 = alloca i64
  %t5589 = alloca i64
  %t5592 = alloca i64
  %t5594 = alloca i64
  %t5595 = alloca i64
  %t5599 = alloca i64
  %t5600 = alloca i64
  %t5604 = alloca i64
  %t5608 = alloca i64
  %t5611 = alloca i64
  store i64 %a128, ptr %t5535
  %r5536 = load i64, ptr %t5535
  store i64 %r5536, ptr %t5537
  %r5538 = load i64, ptr %t5537
  %r5539 = call i64 @rt_vec_obj(i64 %r5538)
  store i64 %r5539, ptr %t5540
  %r5541 = load i64, ptr %t5540
  store i64 %r5541, ptr %t5542
  %r5543 = load i64, ptr %t5542
  store i64 %r5543, ptr %t5544
  %r5545 = load i64, ptr %t5544
  %r5546 = call i64 @rt_peek(i64 %r5545)
  store i64 %r5546, ptr %t5547
  %r5548 = load i64, ptr %t5547
  store i64 %r5548, ptr %t5549
  %r5550 = load i64, ptr %t5549
  store i64 %r5550, ptr %t5551
  store i64 0, ptr %t5552
  %r5553 = load i64, ptr %t5551
  %r5554 = load i64, ptr %t5552
  %r5555 = icmp sle i64 %r5553, %r5554
  %r5556 = zext i1 %r5555 to i64
  store i64 %r5556, ptr %t5557
  %r5558 = load i64, ptr %t5557
  %r5559 = icmp ne i64 %r5558, 0
  store i64 zeroinitializer, ptr %t5560
  br i1 %r5559, label %L5561, label %L5563
L5561:
  %r5564 = call i64 @rt_m_prefix()
  store i64 %r5564, ptr %t5565
  %r5566 = call i64 @rt_m_pop()
  store i64 %r5566, ptr %t5567
  %r5568 = call i64 @rt_die()
  store i64 %r5568, ptr %t5569
  store i64 0, ptr %t5560
  br label %L5563
L5563:
  %r5570 = load i64, ptr %t5542
  store i64 %r5570, ptr %t5571
  %r5572 = load i64, ptr %t5571
  %r5573 = load i64, ptr %t5549
  store i64 %r5573, ptr %t5574
  store i64 1, ptr %t5575
  %r5576 = load i64, ptr %t5574
  %r5577 = load i64, ptr %t5575
  %r5578 = call i64 @rt_wsub(i64 %r5576, i64 %r5577, i64 7)
  store i64 %r5578, ptr %t5579
  %r5580 = load i64, ptr %t5579
  %r5581 = call i64 @rt_poke(i64 %r5572,i64 %r5580)
  store i64 %r5581, ptr %t5582
  %r5583 = load i64, ptr %t5542
  store i64 %r5583, ptr %t5584
  store i64 16, ptr %t5585
  %r5586 = load i64, ptr %t5584
  %r5587 = load i64, ptr %t5585
  %r5588 = call i64 @rt_wadd(i64 %r5586, i64 %r5587, i64 7)
  store i64 %r5588, ptr %t5589
  %r5590 = load i64, ptr %t5589
  %r5591 = call i64 @rt_peek(i64 %r5590)
  store i64 %r5591, ptr %t5592
  %r5593 = load i64, ptr %t5549
  store i64 %r5593, ptr %t5594
  store i64 1, ptr %t5595
  %r5596 = load i64, ptr %t5594
  %r5597 = load i64, ptr %t5595
  %r5598 = call i64 @rt_wsub(i64 %r5596, i64 %r5597, i64 7)
  store i64 %r5598, ptr %t5599
  store i64 8, ptr %t5600
  %r5601 = load i64, ptr %t5599
  %r5602 = load i64, ptr %t5600
  %r5603 = call i64 @rt_wmul(i64 %r5601, i64 %r5602, i64 7)
  store i64 %r5603, ptr %t5604
  %r5605 = load i64, ptr %t5592
  %r5606 = load i64, ptr %t5604
  %r5607 = call i64 @rt_wadd(i64 %r5605, i64 %r5606, i64 7)
  store i64 %r5607, ptr %t5608
  %r5609 = load i64, ptr %t5608
  %r5610 = call i64 @rt_peek(i64 %r5609)
  store i64 %r5610, ptr %t5611
  %r5612 = load i64, ptr %t5611
  ret i64 %r5612
}
define i64 @rt_continuation(i64 %a129) {
entry:
  %t5613 = alloca i64
  %t5615 = alloca i64
  %t5616 = alloca i64
  %t5621 = alloca i64
  %t5623 = alloca i64
  %t5629 = alloca i64
  %t5630 = alloca i64
  %t5635 = alloca i64
  store i64 %a129, ptr %t5613
  %r5614 = load i64, ptr %t5613
  store i64 %r5614, ptr %t5615
  store i64 128, ptr %t5616
  %r5617 = load i64, ptr %t5615
  %r5618 = load i64, ptr %t5616
  %r5619 = icmp sge i64 %r5617, %r5618
  %r5620 = zext i1 %r5619 to i64
  store i64 %r5620, ptr %t5621
  %r5622 = load i64, ptr %t5621
  store i64 %r5622, ptr %t5623
  %r5624 = load i64, ptr %t5623
  %r5625 = icmp ne i64 %r5624, 0
  br i1 %r5625, label %L5626, label %L5627
L5626:
  %r5628 = load i64, ptr %t5613
  store i64 %r5628, ptr %t5629
  store i64 192, ptr %t5630
  %r5631 = load i64, ptr %t5629
  %r5632 = load i64, ptr %t5630
  %r5633 = icmp slt i64 %r5631, %r5632
  %r5634 = zext i1 %r5633 to i64
  store i64 %r5634, ptr %t5635
  %r5636 = load i64, ptr %t5635
  store i64 %r5636, ptr %t5623
  br label %L5627
L5627:
  %r5637 = load i64, ptr %t5623
  ret i64 %r5637
}
define i64 @rt_str_slice(i64 %a130,i64 %a131,i64 %a132) {
entry:
  %t5638 = alloca i64
  %t5639 = alloca i64
  %t5640 = alloca i64
  %t5642 = alloca i64
  %t5645 = alloca i64
  %t5648 = alloca i64
  %t5650 = alloca i64
  %t5652 = alloca i64
  %t5653 = alloca i64
  %t5658 = alloca i64
  %t5660 = alloca i64
  %t5666 = alloca i64
  %t5668 = alloca i64
  %t5673 = alloca i64
  %t5676 = alloca i64
  %t5682 = alloca i64
  %t5684 = alloca i64
  %t5689 = alloca i64
  %t5698 = alloca i64
  %t5700 = alloca i64
  %t5702 = alloca i64
  %t5693 = alloca i64
  %t5704 = alloca i64
  %t5707 = alloca i64
  %t5708 = alloca i64
  %t5712 = alloca i64
  %t5715 = alloca i64
  %t5717 = alloca i64
  %t5718 = alloca i64
  %t5720 = alloca i64
  %t5722 = alloca i64
  %t5724 = alloca i64
  %t5729 = alloca i64
  %t5737 = alloca i64
  %t5739 = alloca i64
  %t5743 = alloca i64
  %t5746 = alloca i64
  %t5749 = alloca i64
  %t5756 = alloca i64
  %t5752 = alloca i64
  %t5732 = alloca i64
  %t5760 = alloca i64
  %t5762 = alloca i64
  %t5767 = alloca i64
  %t5775 = alloca i64
  %t5777 = alloca i64
  %t5781 = alloca i64
  %t5784 = alloca i64
  %t5787 = alloca i64
  %t5794 = alloca i64
  %t5790 = alloca i64
  %t5770 = alloca i64
  %t5798 = alloca i64
  %t5806 = alloca i64
  %t5808 = alloca i64
  %t5810 = alloca i64
  %t5801 = alloca i64
  %t5812 = alloca i64
  %t5814 = alloca i64
  %t5816 = alloca i64
  %t5818 = alloca i64
  %t5823 = alloca i64
  %t5831 = alloca i64
  %t5834 = alloca i64
  %t5836 = alloca i64
  %t5838 = alloca i64
  %t5841 = alloca i64
  %t5843 = alloca i64
  %t5847 = alloca i64
  %t5850 = alloca i64
  %t5852 = alloca i64
  %t5853 = alloca i64
  %t5857 = alloca i64
  %t5860 = alloca i64
  %t5863 = alloca i64
  %t5866 = alloca i64
  %t5867 = alloca i64
  %t5871 = alloca i64
  %t5874 = alloca i64
  %t5876 = alloca i64
  %t5880 = alloca i64
  %t5883 = alloca i64
  %t5885 = alloca i64
  %t5889 = alloca i64
  %t5895 = alloca i64
  %t5897 = alloca i64
  %t5900 = alloca i64
  %t5902 = alloca i64
  %t5906 = alloca i64
  %t5909 = alloca i64
  %t5826 = alloca i64
  %t5911 = alloca i64
  store i64 %a130, ptr %t5638
  store i64 %a131, ptr %t5639
  store i64 %a132, ptr %t5640
  %r5641 = load i64, ptr %t5638
  store i64 %r5641, ptr %t5642
  %r5643 = load i64, ptr %t5642
  %r5644 = call i64 @rt_sv_obj(i64 %r5643)
  store i64 %r5644, ptr %t5645
  %r5646 = load i64, ptr %t5645
  %r5647 = call i64 @rt_peek(i64 %r5646)
  store i64 %r5647, ptr %t5648
  %r5649 = load i64, ptr %t5648
  store i64 %r5649, ptr %t5650
  %r5651 = load i64, ptr %t5639
  store i64 %r5651, ptr %t5652
  store i64 0, ptr %t5653
  %r5654 = load i64, ptr %t5652
  %r5655 = load i64, ptr %t5653
  %r5656 = icmp slt i64 %r5654, %r5655
  %r5657 = zext i1 %r5656 to i64
  store i64 %r5657, ptr %t5658
  %r5659 = load i64, ptr %t5658
  store i64 %r5659, ptr %t5660
  %r5661 = load i64, ptr %t5660
  %r5662 = icmp ne i64 %r5661, 0
  br i1 %r5662, label %L5664, label %L5663
L5663:
  %r5665 = load i64, ptr %t5640
  store i64 %r5665, ptr %t5666
  %r5667 = load i64, ptr %t5639
  store i64 %r5667, ptr %t5668
  %r5669 = load i64, ptr %t5666
  %r5670 = load i64, ptr %t5668
  %r5671 = icmp slt i64 %r5669, %r5670
  %r5672 = zext i1 %r5671 to i64
  store i64 %r5672, ptr %t5673
  %r5674 = load i64, ptr %t5673
  store i64 %r5674, ptr %t5660
  br label %L5664
L5664:
  %r5675 = load i64, ptr %t5660
  store i64 %r5675, ptr %t5676
  %r5677 = load i64, ptr %t5676
  %r5678 = icmp ne i64 %r5677, 0
  br i1 %r5678, label %L5680, label %L5679
L5679:
  %r5681 = load i64, ptr %t5640
  store i64 %r5681, ptr %t5682
  %r5683 = load i64, ptr %t5650
  store i64 %r5683, ptr %t5684
  %r5685 = load i64, ptr %t5682
  %r5686 = load i64, ptr %t5684
  %r5687 = icmp sgt i64 %r5685, %r5686
  %r5688 = zext i1 %r5687 to i64
  store i64 %r5688, ptr %t5689
  %r5690 = load i64, ptr %t5689
  store i64 %r5690, ptr %t5676
  br label %L5680
L5680:
  %r5691 = load i64, ptr %t5676
  %r5692 = icmp ne i64 %r5691, 0
  store i64 zeroinitializer, ptr %t5693
  br i1 %r5692, label %L5694, label %L5696
L5694:
  %r5697 = call i64 @rt_m_prefix()
  store i64 %r5697, ptr %t5698
  %r5699 = call i64 @rt_m_slice()
  store i64 %r5699, ptr %t5700
  %r5701 = call i64 @rt_die()
  store i64 %r5701, ptr %t5702
  store i64 0, ptr %t5693
  br label %L5696
L5696:
  %r5703 = load i64, ptr %t5638
  store i64 %r5703, ptr %t5704
  %r5705 = load i64, ptr %t5704
  %r5706 = call i64 @rt_sv_obj(i64 %r5705)
  store i64 %r5706, ptr %t5707
  store i64 16, ptr %t5708
  %r5709 = load i64, ptr %t5707
  %r5710 = load i64, ptr %t5708
  %r5711 = call i64 @rt_wadd(i64 %r5709, i64 %r5710, i64 7)
  store i64 %r5711, ptr %t5712
  %r5713 = load i64, ptr %t5712
  %r5714 = call i64 @rt_peek(i64 %r5713)
  store i64 %r5714, ptr %t5715
  %r5716 = load i64, ptr %t5715
  store i64 %r5716, ptr %t5717
  store i64 0, ptr %t5718
  %r5719 = load i64, ptr %t5718
  store i64 %r5719, ptr %t5720
  %r5721 = load i64, ptr %t5639
  store i64 %r5721, ptr %t5722
  %r5723 = load i64, ptr %t5650
  store i64 %r5723, ptr %t5724
  %r5725 = load i64, ptr %t5722
  %r5726 = load i64, ptr %t5724
  %r5727 = icmp slt i64 %r5725, %r5726
  %r5728 = zext i1 %r5727 to i64
  store i64 %r5728, ptr %t5729
  %r5730 = load i64, ptr %t5729
  %r5731 = icmp ne i64 %r5730, 0
  store i64 zeroinitializer, ptr %t5732
  br i1 %r5731, label %L5733, label %L5735
L5733:
  %r5736 = load i64, ptr %t5717
  store i64 %r5736, ptr %t5737
  %r5738 = load i64, ptr %t5639
  store i64 %r5738, ptr %t5739
  %r5740 = load i64, ptr %t5737
  %r5741 = load i64, ptr %t5739
  %r5742 = call i64 @rt_wadd(i64 %r5740, i64 %r5741, i64 7)
  store i64 %r5742, ptr %t5743
  %r5744 = load i64, ptr %t5743
  %r5745 = call i64 @rt_peek8(i64 %r5744)
  store i64 %r5745, ptr %t5746
  %r5747 = load i64, ptr %t5746
  %r5748 = call i64 @rt_continuation(i64 %r5747)
  store i64 %r5748, ptr %t5749
  %r5750 = load i64, ptr %t5749
  %r5751 = icmp ne i64 %r5750, 0
  store i64 zeroinitializer, ptr %t5752
  br i1 %r5751, label %L5753, label %L5755
L5753:
  store i64 1, ptr %t5756
  %r5757 = load i64, ptr %t5756
  store i64 %r5757, ptr %t5720
  store i64 0, ptr %t5752
  br label %L5755
L5755:
  %r5758 = load i64, ptr %t5752
  store i64 %r5758, ptr %t5732
  br label %L5735
L5735:
  %r5759 = load i64, ptr %t5640
  store i64 %r5759, ptr %t5760
  %r5761 = load i64, ptr %t5650
  store i64 %r5761, ptr %t5762
  %r5763 = load i64, ptr %t5760
  %r5764 = load i64, ptr %t5762
  %r5765 = icmp slt i64 %r5763, %r5764
  %r5766 = zext i1 %r5765 to i64
  store i64 %r5766, ptr %t5767
  %r5768 = load i64, ptr %t5767
  %r5769 = icmp ne i64 %r5768, 0
  store i64 zeroinitializer, ptr %t5770
  br i1 %r5769, label %L5771, label %L5773
L5771:
  %r5774 = load i64, ptr %t5717
  store i64 %r5774, ptr %t5775
  %r5776 = load i64, ptr %t5640
  store i64 %r5776, ptr %t5777
  %r5778 = load i64, ptr %t5775
  %r5779 = load i64, ptr %t5777
  %r5780 = call i64 @rt_wadd(i64 %r5778, i64 %r5779, i64 7)
  store i64 %r5780, ptr %t5781
  %r5782 = load i64, ptr %t5781
  %r5783 = call i64 @rt_peek8(i64 %r5782)
  store i64 %r5783, ptr %t5784
  %r5785 = load i64, ptr %t5784
  %r5786 = call i64 @rt_continuation(i64 %r5785)
  store i64 %r5786, ptr %t5787
  %r5788 = load i64, ptr %t5787
  %r5789 = icmp ne i64 %r5788, 0
  store i64 zeroinitializer, ptr %t5790
  br i1 %r5789, label %L5791, label %L5793
L5791:
  store i64 1, ptr %t5794
  %r5795 = load i64, ptr %t5794
  store i64 %r5795, ptr %t5720
  store i64 0, ptr %t5790
  br label %L5793
L5793:
  %r5796 = load i64, ptr %t5790
  store i64 %r5796, ptr %t5770
  br label %L5773
L5773:
  %r5797 = load i64, ptr %t5720
  store i64 %r5797, ptr %t5798
  %r5799 = load i64, ptr %t5798
  %r5800 = icmp ne i64 %r5799, 0
  store i64 zeroinitializer, ptr %t5801
  br i1 %r5800, label %L5802, label %L5804
L5802:
  %r5805 = call i64 @rt_m_prefix()
  store i64 %r5805, ptr %t5806
  %r5807 = call i64 @rt_m_utf8()
  store i64 %r5807, ptr %t5808
  %r5809 = call i64 @rt_die()
  store i64 %r5809, ptr %t5810
  store i64 0, ptr %t5801
  br label %L5804
L5804:
  %r5811 = call i64 @rt_str_new()
  store i64 %r5811, ptr %t5812
  %r5813 = load i64, ptr %t5812
  store i64 %r5813, ptr %t5814
  %r5815 = load i64, ptr %t5640
  store i64 %r5815, ptr %t5816
  %r5817 = load i64, ptr %t5639
  store i64 %r5817, ptr %t5818
  %r5819 = load i64, ptr %t5816
  %r5820 = load i64, ptr %t5818
  %r5821 = icmp sgt i64 %r5819, %r5820
  %r5822 = zext i1 %r5821 to i64
  store i64 %r5822, ptr %t5823
  %r5824 = load i64, ptr %t5823
  %r5825 = icmp ne i64 %r5824, 0
  store i64 zeroinitializer, ptr %t5826
  br i1 %r5825, label %L5827, label %L5829
L5827:
  %r5830 = load i64, ptr %t5814
  store i64 %r5830, ptr %t5831
  %r5832 = load i64, ptr %t5831
  %r5833 = call i64 @rt_sv_obj(i64 %r5832)
  store i64 %r5833, ptr %t5834
  %r5835 = load i64, ptr %t5834
  store i64 %r5835, ptr %t5836
  %r5837 = load i64, ptr %t5836
  store i64 %r5837, ptr %t5838
  %r5839 = load i64, ptr %t5838
  %r5840 = load i64, ptr %t5640
  store i64 %r5840, ptr %t5841
  %r5842 = load i64, ptr %t5639
  store i64 %r5842, ptr %t5843
  %r5844 = load i64, ptr %t5841
  %r5845 = load i64, ptr %t5843
  %r5846 = call i64 @rt_wsub(i64 %r5844, i64 %r5845, i64 7)
  store i64 %r5846, ptr %t5847
  %r5848 = load i64, ptr %t5847
  %r5849 = call i64 @rt_s_reserve(i64 %r5839,i64 %r5848)
  store i64 %r5849, ptr %t5850
  %r5851 = load i64, ptr %t5836
  store i64 %r5851, ptr %t5852
  store i64 16, ptr %t5853
  %r5854 = load i64, ptr %t5852
  %r5855 = load i64, ptr %t5853
  %r5856 = call i64 @rt_wadd(i64 %r5854, i64 %r5855, i64 7)
  store i64 %r5856, ptr %t5857
  %r5858 = load i64, ptr %t5857
  %r5859 = call i64 @rt_peek(i64 %r5858)
  store i64 %r5859, ptr %t5860
  %r5861 = load i64, ptr %t5860
  %r5862 = load i64, ptr %t5638
  store i64 %r5862, ptr %t5863
  %r5864 = load i64, ptr %t5863
  %r5865 = call i64 @rt_sv_obj(i64 %r5864)
  store i64 %r5865, ptr %t5866
  store i64 16, ptr %t5867
  %r5868 = load i64, ptr %t5866
  %r5869 = load i64, ptr %t5867
  %r5870 = call i64 @rt_wadd(i64 %r5868, i64 %r5869, i64 7)
  store i64 %r5870, ptr %t5871
  %r5872 = load i64, ptr %t5871
  %r5873 = call i64 @rt_peek(i64 %r5872)
  store i64 %r5873, ptr %t5874
  %r5875 = load i64, ptr %t5639
  store i64 %r5875, ptr %t5876
  %r5877 = load i64, ptr %t5874
  %r5878 = load i64, ptr %t5876
  %r5879 = call i64 @rt_wadd(i64 %r5877, i64 %r5878, i64 7)
  store i64 %r5879, ptr %t5880
  %r5881 = load i64, ptr %t5880
  %r5882 = load i64, ptr %t5640
  store i64 %r5882, ptr %t5883
  %r5884 = load i64, ptr %t5639
  store i64 %r5884, ptr %t5885
  %r5886 = load i64, ptr %t5883
  %r5887 = load i64, ptr %t5885
  %r5888 = call i64 @rt_wsub(i64 %r5886, i64 %r5887, i64 7)
  store i64 %r5888, ptr %t5889
  %r5890 = load i64, ptr %t5889
  %r5891 = load i64, ptr %t5860
  %r5892 = load i64, ptr %t5880
  %r5893 = load i64, ptr %t5889
  %r5894 = call i64 @memcpy(i64 %r5891, i64 %r5892, i64 %r5893)
  store i64 %r5894, ptr %t5895
  %r5896 = load i64, ptr %t5836
  store i64 %r5896, ptr %t5897
  %r5898 = load i64, ptr %t5897
  %r5899 = load i64, ptr %t5640
  store i64 %r5899, ptr %t5900
  %r5901 = load i64, ptr %t5639
  store i64 %r5901, ptr %t5902
  %r5903 = load i64, ptr %t5900
  %r5904 = load i64, ptr %t5902
  %r5905 = call i64 @rt_wsub(i64 %r5903, i64 %r5904, i64 7)
  store i64 %r5905, ptr %t5906
  %r5907 = load i64, ptr %t5906
  %r5908 = call i64 @rt_poke(i64 %r5898,i64 %r5907)
  store i64 %r5908, ptr %t5909
  store i64 0, ptr %t5826
  br label %L5829
L5829:
  %r5910 = load i64, ptr %t5814
  store i64 %r5910, ptr %t5911
  %r5912 = load i64, ptr %t5911
  ret i64 %r5912
}
define i64 @rt_vec_slice(i64 %a133,i64 %a134,i64 %a135) {
entry:
  %t5913 = alloca i64
  %t5914 = alloca i64
  %t5915 = alloca i64
  %t5917 = alloca i64
  %t5920 = alloca i64
  %t5923 = alloca i64
  %t5925 = alloca i64
  %t5927 = alloca i64
  %t5928 = alloca i64
  %t5933 = alloca i64
  %t5935 = alloca i64
  %t5941 = alloca i64
  %t5943 = alloca i64
  %t5948 = alloca i64
  %t5951 = alloca i64
  %t5957 = alloca i64
  %t5959 = alloca i64
  %t5964 = alloca i64
  %t5973 = alloca i64
  %t5975 = alloca i64
  %t5977 = alloca i64
  %t5968 = alloca i64
  %t5979 = alloca i64
  %t5982 = alloca i64
  %t5983 = alloca i64
  %t5987 = alloca i64
  %t5990 = alloca i64
  %t5992 = alloca i64
  %t5994 = alloca i64
  %t5996 = alloca i64
  %t5998 = alloca i64
  %t6001 = alloca i64
  %t6002 = alloca i64
  %t6006 = alloca i64
  %t6009 = alloca i64
  %t6012 = alloca i64
  %t6014 = alloca i64
  %t6016 = alloca i64
  %t6021 = alloca i64
  %t6029 = alloca i64
  %t6031 = alloca i64
  %t6035 = alloca i64
  %t6037 = alloca i64
  %t6038 = alloca i64
  %t6042 = alloca i64
  %t6047 = alloca i64
  %t6055 = alloca i64
  %t6050 = alloca i64
  %t6057 = alloca i64
  %t6059 = alloca i64
  %t6063 = alloca i64
  %t6064 = alloca i64
  %t6068 = alloca i64
  %t6072 = alloca i64
  %t6074 = alloca i64
  %t6076 = alloca i64
  %t6077 = alloca i64
  %t6082 = alloca i64
  %t6090 = alloca i64
  %t6085 = alloca i64
  %t6092 = alloca i64
  %t6095 = alloca i64
  %t6096 = alloca i64
  %t6100 = alloca i64
  %t6103 = alloca i64
  %t6106 = alloca i64
  %t6108 = alloca i64
  %t6111 = alloca i64
  %t6112 = alloca i64
  %t6116 = alloca i64
  %t6119 = alloca i64
  %t6121 = alloca i64
  %t6125 = alloca i64
  %t6128 = alloca i64
  %t6130 = alloca i64
  %t6132 = alloca i64
  %t6137 = alloca i64
  %t6139 = alloca i64
  %t6144 = alloca i64
  %t6148 = alloca i64
  %t6151 = alloca i64
  %t6154 = alloca i64
  %t6155 = alloca i64
  %t6159 = alloca i64
  %t6162 = alloca i64
  %t6164 = alloca i64
  %t6165 = alloca i64
  %t6169 = alloca i64
  %t6173 = alloca i64
  %t6176 = alloca i64
  %t6179 = alloca i64
  %t6181 = alloca i64
  %t6183 = alloca i64
  %t6185 = alloca i64
  %t6187 = alloca i64
  %t6191 = alloca i64
  %t6192 = alloca i64
  %t6196 = alloca i64
  %t6200 = alloca i64
  %t6203 = alloca i64
  %t6206 = alloca i64
  %t6208 = alloca i64
  %t6211 = alloca i64
  %t6214 = alloca i64
  %t6216 = alloca i64
  %t6220 = alloca i64
  %t6221 = alloca i64
  %t6225 = alloca i64
  %t6228 = alloca i64
  %t6229 = alloca i64
  %t6233 = alloca i64
  %t6024 = alloca i64
  %t6236 = alloca i64
  store i64 %a133, ptr %t5913
  store i64 %a134, ptr %t5914
  store i64 %a135, ptr %t5915
  %r5916 = load i64, ptr %t5913
  store i64 %r5916, ptr %t5917
  %r5918 = load i64, ptr %t5917
  %r5919 = call i64 @rt_vec_obj(i64 %r5918)
  store i64 %r5919, ptr %t5920
  %r5921 = load i64, ptr %t5920
  %r5922 = call i64 @rt_peek(i64 %r5921)
  store i64 %r5922, ptr %t5923
  %r5924 = load i64, ptr %t5923
  store i64 %r5924, ptr %t5925
  %r5926 = load i64, ptr %t5914
  store i64 %r5926, ptr %t5927
  store i64 0, ptr %t5928
  %r5929 = load i64, ptr %t5927
  %r5930 = load i64, ptr %t5928
  %r5931 = icmp slt i64 %r5929, %r5930
  %r5932 = zext i1 %r5931 to i64
  store i64 %r5932, ptr %t5933
  %r5934 = load i64, ptr %t5933
  store i64 %r5934, ptr %t5935
  %r5936 = load i64, ptr %t5935
  %r5937 = icmp ne i64 %r5936, 0
  br i1 %r5937, label %L5939, label %L5938
L5938:
  %r5940 = load i64, ptr %t5915
  store i64 %r5940, ptr %t5941
  %r5942 = load i64, ptr %t5914
  store i64 %r5942, ptr %t5943
  %r5944 = load i64, ptr %t5941
  %r5945 = load i64, ptr %t5943
  %r5946 = icmp slt i64 %r5944, %r5945
  %r5947 = zext i1 %r5946 to i64
  store i64 %r5947, ptr %t5948
  %r5949 = load i64, ptr %t5948
  store i64 %r5949, ptr %t5935
  br label %L5939
L5939:
  %r5950 = load i64, ptr %t5935
  store i64 %r5950, ptr %t5951
  %r5952 = load i64, ptr %t5951
  %r5953 = icmp ne i64 %r5952, 0
  br i1 %r5953, label %L5955, label %L5954
L5954:
  %r5956 = load i64, ptr %t5915
  store i64 %r5956, ptr %t5957
  %r5958 = load i64, ptr %t5925
  store i64 %r5958, ptr %t5959
  %r5960 = load i64, ptr %t5957
  %r5961 = load i64, ptr %t5959
  %r5962 = icmp sgt i64 %r5960, %r5961
  %r5963 = zext i1 %r5962 to i64
  store i64 %r5963, ptr %t5964
  %r5965 = load i64, ptr %t5964
  store i64 %r5965, ptr %t5951
  br label %L5955
L5955:
  %r5966 = load i64, ptr %t5951
  %r5967 = icmp ne i64 %r5966, 0
  store i64 zeroinitializer, ptr %t5968
  br i1 %r5967, label %L5969, label %L5971
L5969:
  %r5972 = call i64 @rt_m_prefix()
  store i64 %r5972, ptr %t5973
  %r5974 = call i64 @rt_m_slice()
  store i64 %r5974, ptr %t5975
  %r5976 = call i64 @rt_die()
  store i64 %r5976, ptr %t5977
  store i64 0, ptr %t5968
  br label %L5971
L5971:
  %r5978 = load i64, ptr %t5913
  store i64 %r5978, ptr %t5979
  %r5980 = load i64, ptr %t5979
  %r5981 = call i64 @rt_v_slot(i64 %r5980)
  store i64 %r5981, ptr %t5982
  store i64 24, ptr %t5983
  %r5984 = load i64, ptr %t5982
  %r5985 = load i64, ptr %t5983
  %r5986 = call i64 @rt_wadd(i64 %r5984, i64 %r5985, i64 7)
  store i64 %r5986, ptr %t5987
  %r5988 = load i64, ptr %t5987
  %r5989 = call i64 @rt_peek(i64 %r5988)
  store i64 %r5989, ptr %t5990
  %r5991 = load i64, ptr %t5990
  store i64 %r5991, ptr %t5992
  %r5993 = call i64 @rt_vec_new()
  store i64 %r5993, ptr %t5994
  %r5995 = load i64, ptr %t5994
  store i64 %r5995, ptr %t5996
  %r5997 = load i64, ptr %t5996
  store i64 %r5997, ptr %t5998
  %r5999 = load i64, ptr %t5998
  %r6000 = call i64 @rt_v_slot(i64 %r5999)
  store i64 %r6000, ptr %t6001
  store i64 24, ptr %t6002
  %r6003 = load i64, ptr %t6001
  %r6004 = load i64, ptr %t6002
  %r6005 = call i64 @rt_wadd(i64 %r6003, i64 %r6004, i64 7)
  store i64 %r6005, ptr %t6006
  %r6007 = load i64, ptr %t6006
  %r6008 = load i64, ptr %t5992
  store i64 %r6008, ptr %t6009
  %r6010 = load i64, ptr %t6009
  %r6011 = call i64 @rt_poke(i64 %r6007,i64 %r6010)
  store i64 %r6011, ptr %t6012
  %r6013 = load i64, ptr %t5915
  store i64 %r6013, ptr %t6014
  %r6015 = load i64, ptr %t5914
  store i64 %r6015, ptr %t6016
  %r6017 = load i64, ptr %t6014
  %r6018 = load i64, ptr %t6016
  %r6019 = icmp sgt i64 %r6017, %r6018
  %r6020 = zext i1 %r6019 to i64
  store i64 %r6020, ptr %t6021
  %r6022 = load i64, ptr %t6021
  %r6023 = icmp ne i64 %r6022, 0
  store i64 zeroinitializer, ptr %t6024
  br i1 %r6023, label %L6025, label %L6027
L6025:
  %r6028 = load i64, ptr %t5915
  store i64 %r6028, ptr %t6029
  %r6030 = load i64, ptr %t5914
  store i64 %r6030, ptr %t6031
  %r6032 = load i64, ptr %t6029
  %r6033 = load i64, ptr %t6031
  %r6034 = call i64 @rt_wsub(i64 %r6032, i64 %r6033, i64 7)
  store i64 %r6034, ptr %t6035
  %r6036 = call i64 @rt_max_word()
  store i64 %r6036, ptr %t6037
  store i64 8, ptr %t6038
  %r6039 = load i64, ptr %t6037
  %r6040 = load i64, ptr %t6038
  %r6041 = call i64 @rt_wquotient(i64 %r6039, i64 %r6040, i64 7)
  store i64 %r6041, ptr %t6042
  %r6043 = load i64, ptr %t6035
  %r6044 = load i64, ptr %t6042
  %r6045 = icmp sgt i64 %r6043, %r6044
  %r6046 = zext i1 %r6045 to i64
  store i64 %r6046, ptr %t6047
  %r6048 = load i64, ptr %t6047
  %r6049 = icmp ne i64 %r6048, 0
  store i64 zeroinitializer, ptr %t6050
  br i1 %r6049, label %L6051, label %L6053
L6051:
  %r6054 = call i64 @rt_sv_fail()
  store i64 %r6054, ptr %t6055
  store i64 0, ptr %t6050
  br label %L6053
L6053:
  %r6056 = load i64, ptr %t5915
  store i64 %r6056, ptr %t6057
  %r6058 = load i64, ptr %t5914
  store i64 %r6058, ptr %t6059
  %r6060 = load i64, ptr %t6057
  %r6061 = load i64, ptr %t6059
  %r6062 = call i64 @rt_wsub(i64 %r6060, i64 %r6061, i64 7)
  store i64 %r6062, ptr %t6063
  store i64 8, ptr %t6064
  %r6065 = load i64, ptr %t6063
  %r6066 = load i64, ptr %t6064
  %r6067 = call i64 @rt_wmul(i64 %r6065, i64 %r6066, i64 7)
  store i64 %r6067, ptr %t6068
  %r6069 = load i64, ptr %t6068
  %r6070 = load i64, ptr %t6068
  %r6071 = call i64 @malloc(i64 %r6070)
  store i64 %r6071, ptr %t6072
  %r6073 = load i64, ptr %t6072
  store i64 %r6073, ptr %t6074
  %r6075 = load i64, ptr %t6074
  store i64 %r6075, ptr %t6076
  store i64 0, ptr %t6077
  %r6078 = load i64, ptr %t6076
  %r6079 = load i64, ptr %t6077
  %r6080 = icmp eq i64 %r6078, %r6079
  %r6081 = zext i1 %r6080 to i64
  store i64 %r6081, ptr %t6082
  %r6083 = load i64, ptr %t6082
  %r6084 = icmp ne i64 %r6083, 0
  store i64 zeroinitializer, ptr %t6085
  br i1 %r6084, label %L6086, label %L6088
L6086:
  %r6089 = call i64 @rt_sv_fail()
  store i64 %r6089, ptr %t6090
  store i64 0, ptr %t6085
  br label %L6088
L6088:
  %r6091 = load i64, ptr %t5996
  store i64 %r6091, ptr %t6092
  %r6093 = load i64, ptr %t6092
  %r6094 = call i64 @rt_v_slot(i64 %r6093)
  store i64 %r6094, ptr %t6095
  store i64 16, ptr %t6096
  %r6097 = load i64, ptr %t6095
  %r6098 = load i64, ptr %t6096
  %r6099 = call i64 @rt_wadd(i64 %r6097, i64 %r6098, i64 7)
  store i64 %r6099, ptr %t6100
  %r6101 = load i64, ptr %t6100
  %r6102 = load i64, ptr %t6074
  store i64 %r6102, ptr %t6103
  %r6104 = load i64, ptr %t6103
  %r6105 = call i64 @rt_poke(i64 %r6101,i64 %r6104)
  store i64 %r6105, ptr %t6106
  %r6107 = load i64, ptr %t5996
  store i64 %r6107, ptr %t6108
  %r6109 = load i64, ptr %t6108
  %r6110 = call i64 @rt_v_slot(i64 %r6109)
  store i64 %r6110, ptr %t6111
  store i64 8, ptr %t6112
  %r6113 = load i64, ptr %t6111
  %r6114 = load i64, ptr %t6112
  %r6115 = call i64 @rt_wadd(i64 %r6113, i64 %r6114, i64 7)
  store i64 %r6115, ptr %t6116
  %r6117 = load i64, ptr %t6116
  %r6118 = load i64, ptr %t5915
  store i64 %r6118, ptr %t6119
  %r6120 = load i64, ptr %t5914
  store i64 %r6120, ptr %t6121
  %r6122 = load i64, ptr %t6119
  %r6123 = load i64, ptr %t6121
  %r6124 = call i64 @rt_wsub(i64 %r6122, i64 %r6123, i64 7)
  store i64 %r6124, ptr %t6125
  %r6126 = load i64, ptr %t6125
  %r6127 = call i64 @rt_poke(i64 %r6117,i64 %r6126)
  store i64 %r6127, ptr %t6128
  %r6129 = load i64, ptr %t5914
  store i64 %r6129, ptr %t6130
  %r6131 = load i64, ptr %t6130
  store i64 %r6131, ptr %t6132
  br label %L6133
L6133:
  %r6136 = load i64, ptr %t6132
  store i64 %r6136, ptr %t6137
  %r6138 = load i64, ptr %t5915
  store i64 %r6138, ptr %t6139
  %r6140 = load i64, ptr %t6137
  %r6141 = load i64, ptr %t6139
  %r6142 = icmp slt i64 %r6140, %r6141
  %r6143 = zext i1 %r6142 to i64
  store i64 %r6143, ptr %t6144
  %r6145 = load i64, ptr %t6144
  %r6146 = icmp ne i64 %r6145, 0
  br i1 %r6146, label %L6134, label %L6135
L6134:
  %r6147 = load i64, ptr %t5992
  store i64 %r6147, ptr %t6148
  %r6149 = load i64, ptr %t6148
  %r6150 = load i64, ptr %t5913
  store i64 %r6150, ptr %t6151
  %r6152 = load i64, ptr %t6151
  %r6153 = call i64 @rt_v_slot(i64 %r6152)
  store i64 %r6153, ptr %t6154
  store i64 16, ptr %t6155
  %r6156 = load i64, ptr %t6154
  %r6157 = load i64, ptr %t6155
  %r6158 = call i64 @rt_wadd(i64 %r6156, i64 %r6157, i64 7)
  store i64 %r6158, ptr %t6159
  %r6160 = load i64, ptr %t6159
  %r6161 = call i64 @rt_peek(i64 %r6160)
  store i64 %r6161, ptr %t6162
  %r6163 = load i64, ptr %t6132
  store i64 %r6163, ptr %t6164
  store i64 8, ptr %t6165
  %r6166 = load i64, ptr %t6164
  %r6167 = load i64, ptr %t6165
  %r6168 = call i64 @rt_wmul(i64 %r6166, i64 %r6167, i64 7)
  store i64 %r6168, ptr %t6169
  %r6170 = load i64, ptr %t6162
  %r6171 = load i64, ptr %t6169
  %r6172 = call i64 @rt_wadd(i64 %r6170, i64 %r6171, i64 7)
  store i64 %r6172, ptr %t6173
  %r6174 = load i64, ptr %t6173
  %r6175 = call i64 @rt_peek(i64 %r6174)
  store i64 %r6175, ptr %t6176
  %r6177 = load i64, ptr %t6176
  %r6178 = call i64 @rt_vec_copy_elem(i64 %r6149,i64 %r6177)
  store i64 %r6178, ptr %t6179
  %r6180 = load i64, ptr %t6179
  store i64 %r6180, ptr %t6181
  %r6182 = load i64, ptr %t6074
  store i64 %r6182, ptr %t6183
  %r6184 = load i64, ptr %t6132
  store i64 %r6184, ptr %t6185
  %r6186 = load i64, ptr %t5914
  store i64 %r6186, ptr %t6187
  %r6188 = load i64, ptr %t6185
  %r6189 = load i64, ptr %t6187
  %r6190 = call i64 @rt_wsub(i64 %r6188, i64 %r6189, i64 7)
  store i64 %r6190, ptr %t6191
  store i64 8, ptr %t6192
  %r6193 = load i64, ptr %t6191
  %r6194 = load i64, ptr %t6192
  %r6195 = call i64 @rt_wmul(i64 %r6193, i64 %r6194, i64 7)
  store i64 %r6195, ptr %t6196
  %r6197 = load i64, ptr %t6183
  %r6198 = load i64, ptr %t6196
  %r6199 = call i64 @rt_wadd(i64 %r6197, i64 %r6198, i64 7)
  store i64 %r6199, ptr %t6200
  %r6201 = load i64, ptr %t6200
  %r6202 = load i64, ptr %t6181
  store i64 %r6202, ptr %t6203
  %r6204 = load i64, ptr %t6203
  %r6205 = call i64 @rt_poke(i64 %r6201,i64 %r6204)
  store i64 %r6205, ptr %t6206
  %r6207 = load i64, ptr %t5996
  store i64 %r6207, ptr %t6208
  %r6209 = load i64, ptr %t6208
  %r6210 = call i64 @rt_v_slot(i64 %r6209)
  store i64 %r6210, ptr %t6211
  %r6212 = load i64, ptr %t6211
  %r6213 = load i64, ptr %t6132
  store i64 %r6213, ptr %t6214
  %r6215 = load i64, ptr %t5914
  store i64 %r6215, ptr %t6216
  %r6217 = load i64, ptr %t6214
  %r6218 = load i64, ptr %t6216
  %r6219 = call i64 @rt_wsub(i64 %r6217, i64 %r6218, i64 7)
  store i64 %r6219, ptr %t6220
  store i64 1, ptr %t6221
  %r6222 = load i64, ptr %t6220
  %r6223 = load i64, ptr %t6221
  %r6224 = call i64 @rt_wadd(i64 %r6222, i64 %r6223, i64 7)
  store i64 %r6224, ptr %t6225
  %r6226 = load i64, ptr %t6225
  %r6227 = call i64 @rt_poke(i64 %r6212,i64 %r6226)
  store i64 %r6227, ptr %t6228
  store i64 1, ptr %t6229
  %r6230 = load i64, ptr %t6132
  %r6231 = load i64, ptr %t6229
  %r6232 = call i64 @rt_wadd(i64 %r6230, i64 %r6231, i64 7)
  store i64 %r6232, ptr %t6233
  %r6234 = load i64, ptr %t6233
  store i64 %r6234, ptr %t6132
  br label %L6133
L6135:
  store i64 0, ptr %t6024
  br label %L6027
L6027:
  %r6235 = load i64, ptr %t5996
  store i64 %r6235, ptr %t6236
  %r6237 = load i64, ptr %t6236
  ret i64 %r6237
}
define i64 @rt_vec_copy(i64 %a136) {
entry:
  %t6238 = alloca i64
  %t6240 = alloca i64
  %t6242 = alloca i64
  %t6245 = alloca i64
  %t6248 = alloca i64
  %t6251 = alloca i64
  %t6254 = alloca i64
  store i64 %a136, ptr %t6238
  %r6239 = load i64, ptr %t6238
  store i64 %r6239, ptr %t6240
  %r6241 = load i64, ptr %t6240
  store i64 0, ptr %t6242
  %r6243 = load i64, ptr %t6242
  %r6244 = load i64, ptr %t6238
  store i64 %r6244, ptr %t6245
  %r6246 = load i64, ptr %t6245
  %r6247 = call i64 @rt_vec_obj(i64 %r6246)
  store i64 %r6247, ptr %t6248
  %r6249 = load i64, ptr %t6248
  %r6250 = call i64 @rt_peek(i64 %r6249)
  store i64 %r6250, ptr %t6251
  %r6252 = load i64, ptr %t6251
  %r6253 = call i64 @rt_vec_slice(i64 %r6241,i64 %r6243,i64 %r6252)
  store i64 %r6253, ptr %t6254
  %r6255 = load i64, ptr %t6254
  ret i64 %r6255
}
define i64 @rt_box_mem(i64 %a137,i64 %a138) {
entry:
  %t6256 = alloca i64
  %t6257 = alloca i64
  %t6259 = alloca i64
  %t6263 = alloca i64
  %t6265 = alloca i64
  %t6267 = alloca i64
  %t6268 = alloca i64
  %t6273 = alloca i64
  %t6281 = alloca i64
  %t6276 = alloca i64
  %t6282 = alloca i64
  %t6284 = alloca i64
  %t6287 = alloca i64
  %t6288 = alloca i64
  %t6292 = alloca i64
  %t6295 = alloca i64
  %t6297 = alloca i64
  %t6300 = alloca i64
  %t6303 = alloca i64
  %t6309 = alloca i64
  %t6311 = alloca i64
  store i64 %a137, ptr %t6256
  store i64 %a138, ptr %t6257
  %r6258 = load i64, ptr %t6257
  store i64 %r6258, ptr %t6259
  %r6260 = load i64, ptr %t6259
  %r6261 = load i64, ptr %t6259
  %r6262 = call i64 @malloc(i64 %r6261)
  store i64 %r6262, ptr %t6263
  %r6264 = load i64, ptr %t6263
  store i64 %r6264, ptr %t6265
  %r6266 = load i64, ptr %t6265
  store i64 %r6266, ptr %t6267
  store i64 0, ptr %t6268
  %r6269 = load i64, ptr %t6267
  %r6270 = load i64, ptr %t6268
  %r6271 = icmp eq i64 %r6269, %r6270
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
  store i64 10, ptr %t6282
  %r6283 = load i64, ptr %t6282
  store i64 10, ptr %t6284
  %r6285 = load i64, ptr %t6284
  %r6286 = call i64 @rt_st(i64 %r6285)
  store i64 %r6286, ptr %t6287
  store i64 1, ptr %t6288
  %r6289 = load i64, ptr %t6287
  %r6290 = load i64, ptr %t6288
  %r6291 = call i64 @rt_wadd(i64 %r6289, i64 %r6290, i64 7)
  store i64 %r6291, ptr %t6292
  %r6293 = load i64, ptr %t6292
  %r6294 = call i64 @rt_set_st(i64 %r6283,i64 %r6293)
  store i64 %r6294, ptr %t6295
  %r6296 = load i64, ptr %t6265
  store i64 %r6296, ptr %t6297
  %r6298 = load i64, ptr %t6297
  %r6299 = load i64, ptr %t6256
  store i64 %r6299, ptr %t6300
  %r6301 = load i64, ptr %t6300
  %r6302 = load i64, ptr %t6257
  store i64 %r6302, ptr %t6303
  %r6304 = load i64, ptr %t6303
  %r6305 = load i64, ptr %t6297
  %r6306 = load i64, ptr %t6300
  %r6307 = load i64, ptr %t6303
  %r6308 = call i64 @memcpy(i64 %r6305, i64 %r6306, i64 %r6307)
  store i64 %r6308, ptr %t6309
  %r6310 = load i64, ptr %t6265
  store i64 %r6310, ptr %t6311
  %r6312 = load i64, ptr %t6311
  ret i64 %r6312
}
define i64 @rt_box_free(i64 %a139) {
entry:
  %t6313 = alloca i64
  %t6315 = alloca i64
  %t6318 = alloca i64
  %t6320 = alloca i64
  %t6323 = alloca i64
  %t6324 = alloca i64
  %t6328 = alloca i64
  %t6331 = alloca i64
  %t6332 = alloca i64
  store i64 %a139, ptr %t6313
  %r6314 = load i64, ptr %t6313
  store i64 %r6314, ptr %t6315
  %r6316 = load i64, ptr %t6315
  %r6317 = load i64, ptr %t6315
  call void @free(i64 %r6317)
  store i64 10, ptr %t6318
  %r6319 = load i64, ptr %t6318
  store i64 10, ptr %t6320
  %r6321 = load i64, ptr %t6320
  %r6322 = call i64 @rt_st(i64 %r6321)
  store i64 %r6322, ptr %t6323
  store i64 1, ptr %t6324
  %r6325 = load i64, ptr %t6323
  %r6326 = load i64, ptr %t6324
  %r6327 = call i64 @rt_wsub(i64 %r6325, i64 %r6326, i64 7)
  store i64 %r6327, ptr %t6328
  %r6329 = load i64, ptr %t6328
  %r6330 = call i64 @rt_set_st(i64 %r6319,i64 %r6329)
  store i64 %r6330, ptr %t6331
  store i64 0, ptr %t6332
  %r6333 = load i64, ptr %t6332
  ret i64 %r6333
}
define i64 @rt_set_hooks(i64 %a140,i64 %a141) {
entry:
  %t6334 = alloca i64
  %t6335 = alloca i64
  %t6336 = alloca i64
  %t6339 = alloca i64
  %t6342 = alloca i64
  %t6343 = alloca i64
  %t6346 = alloca i64
  %t6349 = alloca i64
  store i64 %a140, ptr %t6334
  store i64 %a141, ptr %t6335
  store i64 11, ptr %t6336
  %r6337 = load i64, ptr %t6336
  %r6338 = load i64, ptr %t6334
  store i64 %r6338, ptr %t6339
  %r6340 = load i64, ptr %t6339
  %r6341 = call i64 @rt_set_st(i64 %r6337,i64 %r6340)
  store i64 %r6341, ptr %t6342
  store i64 12, ptr %t6343
  %r6344 = load i64, ptr %t6343
  %r6345 = load i64, ptr %t6335
  store i64 %r6345, ptr %t6346
  %r6347 = load i64, ptr %t6346
  %r6348 = call i64 @rt_set_st(i64 %r6344,i64 %r6347)
  store i64 %r6348, ptr %t6349
  ret i64 0
}
define i64 @rt_runtime_init() {
entry:
  %t6351 = alloca i64
  %t6353 = alloca i64
  %t6355 = alloca i64
  %t6356 = alloca i64
  %t6361 = alloca i64
  %t6368 = alloca i64
  %t6370 = alloca i64
  %t6373 = alloca i64
  %t6374 = alloca i64
  %t6376 = alloca i64
  %t6379 = alloca i64
  %t6364 = alloca i64
  %r6350 = call i64 @tr_stats_wanted()
  store i64 %r6350, ptr %t6351
  %r6352 = load i64, ptr %t6351
  store i64 %r6352, ptr %t6353
  %r6354 = load i64, ptr %t6353
  store i64 %r6354, ptr %t6355
  store i64 0, ptr %t6356
  %r6357 = load i64, ptr %t6355
  %r6358 = load i64, ptr %t6356
  %r6359 = icmp ne i64 %r6357, %r6358
  %r6360 = zext i1 %r6359 to i64
  store i64 %r6360, ptr %t6361
  %r6362 = load i64, ptr %t6361
  %r6363 = icmp ne i64 %r6362, 0
  store i64 zeroinitializer, ptr %t6364
  br i1 %r6363, label %L6365, label %L6367
L6365:
  store i64 13, ptr %t6368
  %r6369 = load i64, ptr %t6368
  store i64 1, ptr %t6370
  %r6371 = load i64, ptr %t6370
  %r6372 = call i64 @rt_set_st(i64 %r6369,i64 %r6371)
  store i64 %r6372, ptr %t6373
  store i64 3, ptr %t6374
  %r6375 = load i64, ptr %t6374
  store i64 1, ptr %t6376
  %r6377 = load i64, ptr %t6376
  %r6378 = call i64 @rt_set_shared(i64 %r6375,i64 %r6377)
  store i64 %r6378, ptr %t6379
  call void @tr_at_exit()
  store i64 0, ptr %t6364
  br label %L6367
L6367:
  %r6380 = load i64, ptr %t6364
  ret i64 %r6380
}
define i64 @rt_set_stats(i64 %a142) {
entry:
  %t6381 = alloca i64
  %t6382 = alloca i64
  %t6385 = alloca i64
  %t6388 = alloca i64
  store i64 %a142, ptr %t6381
  store i64 13, ptr %t6382
  %r6383 = load i64, ptr %t6382
  %r6384 = load i64, ptr %t6381
  store i64 %r6384, ptr %t6385
  %r6386 = load i64, ptr %t6385
  %r6387 = call i64 @rt_set_st(i64 %r6383,i64 %r6386)
  store i64 %r6387, ptr %t6388
  ret i64 0
}
define i64 @rt_runtime_finish() {
entry:
  %t6389 = alloca i64
  %t6392 = alloca i64
  %t6393 = alloca i64
  %t6398 = alloca i64
  %t6401 = alloca i64
  %t6407 = alloca i64
  %t6408 = alloca i64
  %t6411 = alloca i64
  %t6414 = alloca i64
  %t6416 = alloca i64
  %t6417 = alloca i64
  %t6420 = alloca i64
  %t6423 = alloca i64
  %t6425 = alloca i64
  %t6426 = alloca i64
  %t6429 = alloca i64
  %t6432 = alloca i64
  %t6434 = alloca i64
  %t6435 = alloca i64
  %t6438 = alloca i64
  %t6441 = alloca i64
  %t6443 = alloca i64
  %t6444 = alloca i64
  %t6447 = alloca i64
  %t6450 = alloca i64
  %t6451 = alloca i64
  %t6454 = alloca i64
  store i64 13, ptr %t6389
  %r6390 = load i64, ptr %t6389
  %r6391 = call i64 @rt_st(i64 %r6390)
  store i64 %r6391, ptr %t6392
  store i64 0, ptr %t6393
  %r6394 = load i64, ptr %t6392
  %r6395 = load i64, ptr %t6393
  %r6396 = icmp eq i64 %r6394, %r6395
  %r6397 = zext i1 %r6396 to i64
  store i64 %r6397, ptr %t6398
  %r6399 = load i64, ptr %t6398
  %r6400 = icmp ne i64 %r6399, 0
  store i64 zeroinitializer, ptr %t6401
  br i1 %r6400, label %L6402, label %L6404
L6402:
  ret i64 0
L6405:
  store i64 0, ptr %t6401
  br label %L6404
L6404:
  %r6406 = call i64 @rt_m_stats_a()
  store i64 %r6406, ptr %t6407
  store i64 4, ptr %t6408
  %r6409 = load i64, ptr %t6408
  %r6410 = call i64 @rt_st(i64 %r6409)
  store i64 %r6410, ptr %t6411
  %r6412 = load i64, ptr %t6411
  %r6413 = call i64 @rt_err_int(i64 %r6412)
  store i64 %r6413, ptr %t6414
  %r6415 = call i64 @rt_m_stats_b()
  store i64 %r6415, ptr %t6416
  store i64 9, ptr %t6417
  %r6418 = load i64, ptr %t6417
  %r6419 = call i64 @rt_st(i64 %r6418)
  store i64 %r6419, ptr %t6420
  %r6421 = load i64, ptr %t6420
  %r6422 = call i64 @rt_err_int(i64 %r6421)
  store i64 %r6422, ptr %t6423
  %r6424 = call i64 @rt_m_stats_c()
  store i64 %r6424, ptr %t6425
  store i64 10, ptr %t6426
  %r6427 = load i64, ptr %t6426
  %r6428 = call i64 @rt_st(i64 %r6427)
  store i64 %r6428, ptr %t6429
  %r6430 = load i64, ptr %t6429
  %r6431 = call i64 @rt_err_int(i64 %r6430)
  store i64 %r6431, ptr %t6432
  %r6433 = call i64 @rt_m_stats_d()
  store i64 %r6433, ptr %t6434
  store i64 1, ptr %t6435
  %r6436 = load i64, ptr %t6435
  %r6437 = call i64 @rt_st(i64 %r6436)
  store i64 %r6437, ptr %t6438
  %r6439 = load i64, ptr %t6438
  %r6440 = call i64 @rt_err_int(i64 %r6439)
  store i64 %r6440, ptr %t6441
  %r6442 = call i64 @rt_m_stats_b()
  store i64 %r6442, ptr %t6443
  store i64 6, ptr %t6444
  %r6445 = load i64, ptr %t6444
  %r6446 = call i64 @rt_st(i64 %r6445)
  store i64 %r6446, ptr %t6447
  %r6448 = load i64, ptr %t6447
  %r6449 = call i64 @rt_err_int(i64 %r6448)
  store i64 %r6449, ptr %t6450
  store i64 10, ptr %t6451
  %r6452 = load i64, ptr %t6451
  %r6453 = call i64 @rt_err(i64 %r6452)
  store i64 %r6453, ptr %t6454
  ret i64 0
}
define i64 @rt_m_task_args() {
entry:
  %t6455 = alloca i64
  %t6458 = alloca i64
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
  store i64 105, ptr %t6455
  %r6456 = load i64, ptr %t6455
  %r6457 = call i64 @rt_err(i64 %r6456)
  store i64 %r6457, ptr %t6458
  store i64 110, ptr %t6459
  %r6460 = load i64, ptr %t6459
  %r6461 = call i64 @rt_err(i64 %r6460)
  store i64 %r6461, ptr %t6462
  store i64 118, ptr %t6463
  %r6464 = load i64, ptr %t6463
  %r6465 = call i64 @rt_err(i64 %r6464)
  store i64 %r6465, ptr %t6466
  store i64 97, ptr %t6467
  %r6468 = load i64, ptr %t6467
  %r6469 = call i64 @rt_err(i64 %r6468)
  store i64 %r6469, ptr %t6470
  store i64 108, ptr %t6471
  %r6472 = load i64, ptr %t6471
  %r6473 = call i64 @rt_err(i64 %r6472)
  store i64 %r6473, ptr %t6474
  store i64 105, ptr %t6475
  %r6476 = load i64, ptr %t6475
  %r6477 = call i64 @rt_err(i64 %r6476)
  store i64 %r6477, ptr %t6478
  store i64 100, ptr %t6479
  %r6480 = load i64, ptr %t6479
  %r6481 = call i64 @rt_err(i64 %r6480)
  store i64 %r6481, ptr %t6482
  store i64 32, ptr %t6483
  %r6484 = load i64, ptr %t6483
  %r6485 = call i64 @rt_err(i64 %r6484)
  store i64 %r6485, ptr %t6486
  store i64 116, ptr %t6487
  %r6488 = load i64, ptr %t6487
  %r6489 = call i64 @rt_err(i64 %r6488)
  store i64 %r6489, ptr %t6490
  store i64 97, ptr %t6491
  %r6492 = load i64, ptr %t6491
  %r6493 = call i64 @rt_err(i64 %r6492)
  store i64 %r6493, ptr %t6494
  store i64 115, ptr %t6495
  %r6496 = load i64, ptr %t6495
  %r6497 = call i64 @rt_err(i64 %r6496)
  store i64 %r6497, ptr %t6498
  store i64 107, ptr %t6499
  %r6500 = load i64, ptr %t6499
  %r6501 = call i64 @rt_err(i64 %r6500)
  store i64 %r6501, ptr %t6502
  store i64 32, ptr %t6503
  %r6504 = load i64, ptr %t6503
  %r6505 = call i64 @rt_err(i64 %r6504)
  store i64 %r6505, ptr %t6506
  store i64 97, ptr %t6507
  %r6508 = load i64, ptr %t6507
  %r6509 = call i64 @rt_err(i64 %r6508)
  store i64 %r6509, ptr %t6510
  store i64 114, ptr %t6511
  %r6512 = load i64, ptr %t6511
  %r6513 = call i64 @rt_err(i64 %r6512)
  store i64 %r6513, ptr %t6514
  store i64 103, ptr %t6515
  %r6516 = load i64, ptr %t6515
  %r6517 = call i64 @rt_err(i64 %r6516)
  store i64 %r6517, ptr %t6518
  store i64 117, ptr %t6519
  %r6520 = load i64, ptr %t6519
  %r6521 = call i64 @rt_err(i64 %r6520)
  store i64 %r6521, ptr %t6522
  store i64 109, ptr %t6523
  %r6524 = load i64, ptr %t6523
  %r6525 = call i64 @rt_err(i64 %r6524)
  store i64 %r6525, ptr %t6526
  store i64 101, ptr %t6527
  %r6528 = load i64, ptr %t6527
  %r6529 = call i64 @rt_err(i64 %r6528)
  store i64 %r6529, ptr %t6530
  store i64 110, ptr %t6531
  %r6532 = load i64, ptr %t6531
  %r6533 = call i64 @rt_err(i64 %r6532)
  store i64 %r6533, ptr %t6534
  store i64 116, ptr %t6535
  %r6536 = load i64, ptr %t6535
  %r6537 = call i64 @rt_err(i64 %r6536)
  store i64 %r6537, ptr %t6538
  store i64 32, ptr %t6539
  %r6540 = load i64, ptr %t6539
  %r6541 = call i64 @rt_err(i64 %r6540)
  store i64 %r6541, ptr %t6542
  store i64 97, ptr %t6543
  %r6544 = load i64, ptr %t6543
  %r6545 = call i64 @rt_err(i64 %r6544)
  store i64 %r6545, ptr %t6546
  store i64 114, ptr %t6547
  %r6548 = load i64, ptr %t6547
  %r6549 = call i64 @rt_err(i64 %r6548)
  store i64 %r6549, ptr %t6550
  store i64 114, ptr %t6551
  %r6552 = load i64, ptr %t6551
  %r6553 = call i64 @rt_err(i64 %r6552)
  store i64 %r6553, ptr %t6554
  store i64 97, ptr %t6555
  %r6556 = load i64, ptr %t6555
  %r6557 = call i64 @rt_err(i64 %r6556)
  store i64 %r6557, ptr %t6558
  store i64 121, ptr %t6559
  %r6560 = load i64, ptr %t6559
  %r6561 = call i64 @rt_err(i64 %r6560)
  store i64 %r6561, ptr %t6562
  ret i64 0
}
define i64 @rt_m_task_alloc() {
entry:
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
  store i64 116, ptr %t6563
  %r6564 = load i64, ptr %t6563
  %r6565 = call i64 @rt_err(i64 %r6564)
  store i64 %r6565, ptr %t6566
  store i64 97, ptr %t6567
  %r6568 = load i64, ptr %t6567
  %r6569 = call i64 @rt_err(i64 %r6568)
  store i64 %r6569, ptr %t6570
  store i64 115, ptr %t6571
  %r6572 = load i64, ptr %t6571
  %r6573 = call i64 @rt_err(i64 %r6572)
  store i64 %r6573, ptr %t6574
  store i64 107, ptr %t6575
  %r6576 = load i64, ptr %t6575
  %r6577 = call i64 @rt_err(i64 %r6576)
  store i64 %r6577, ptr %t6578
  store i64 32, ptr %t6579
  %r6580 = load i64, ptr %t6579
  %r6581 = call i64 @rt_err(i64 %r6580)
  store i64 %r6581, ptr %t6582
  store i64 97, ptr %t6583
  %r6584 = load i64, ptr %t6583
  %r6585 = call i64 @rt_err(i64 %r6584)
  store i64 %r6585, ptr %t6586
  store i64 108, ptr %t6587
  %r6588 = load i64, ptr %t6587
  %r6589 = call i64 @rt_err(i64 %r6588)
  store i64 %r6589, ptr %t6590
  store i64 108, ptr %t6591
  %r6592 = load i64, ptr %t6591
  %r6593 = call i64 @rt_err(i64 %r6592)
  store i64 %r6593, ptr %t6594
  store i64 111, ptr %t6595
  %r6596 = load i64, ptr %t6595
  %r6597 = call i64 @rt_err(i64 %r6596)
  store i64 %r6597, ptr %t6598
  store i64 99, ptr %t6599
  %r6600 = load i64, ptr %t6599
  %r6601 = call i64 @rt_err(i64 %r6600)
  store i64 %r6601, ptr %t6602
  store i64 97, ptr %t6603
  %r6604 = load i64, ptr %t6603
  %r6605 = call i64 @rt_err(i64 %r6604)
  store i64 %r6605, ptr %t6606
  store i64 116, ptr %t6607
  %r6608 = load i64, ptr %t6607
  %r6609 = call i64 @rt_err(i64 %r6608)
  store i64 %r6609, ptr %t6610
  store i64 105, ptr %t6611
  %r6612 = load i64, ptr %t6611
  %r6613 = call i64 @rt_err(i64 %r6612)
  store i64 %r6613, ptr %t6614
  store i64 111, ptr %t6615
  %r6616 = load i64, ptr %t6615
  %r6617 = call i64 @rt_err(i64 %r6616)
  store i64 %r6617, ptr %t6618
  store i64 110, ptr %t6619
  %r6620 = load i64, ptr %t6619
  %r6621 = call i64 @rt_err(i64 %r6620)
  store i64 %r6621, ptr %t6622
  store i64 32, ptr %t6623
  %r6624 = load i64, ptr %t6623
  %r6625 = call i64 @rt_err(i64 %r6624)
  store i64 %r6625, ptr %t6626
  store i64 102, ptr %t6627
  %r6628 = load i64, ptr %t6627
  %r6629 = call i64 @rt_err(i64 %r6628)
  store i64 %r6629, ptr %t6630
  store i64 97, ptr %t6631
  %r6632 = load i64, ptr %t6631
  %r6633 = call i64 @rt_err(i64 %r6632)
  store i64 %r6633, ptr %t6634
  store i64 105, ptr %t6635
  %r6636 = load i64, ptr %t6635
  %r6637 = call i64 @rt_err(i64 %r6636)
  store i64 %r6637, ptr %t6638
  store i64 108, ptr %t6639
  %r6640 = load i64, ptr %t6639
  %r6641 = call i64 @rt_err(i64 %r6640)
  store i64 %r6641, ptr %t6642
  store i64 101, ptr %t6643
  %r6644 = load i64, ptr %t6643
  %r6645 = call i64 @rt_err(i64 %r6644)
  store i64 %r6645, ptr %t6646
  store i64 100, ptr %t6647
  %r6648 = load i64, ptr %t6647
  %r6649 = call i64 @rt_err(i64 %r6648)
  store i64 %r6649, ptr %t6650
  ret i64 0
}
define i64 @rt_m_task_input() {
entry:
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
  store i64 116, ptr %t6651
  %r6652 = load i64, ptr %t6651
  %r6653 = call i64 @rt_err(i64 %r6652)
  store i64 %r6653, ptr %t6654
  store i64 97, ptr %t6655
  %r6656 = load i64, ptr %t6655
  %r6657 = call i64 @rt_err(i64 %r6656)
  store i64 %r6657, ptr %t6658
  store i64 115, ptr %t6659
  %r6660 = load i64, ptr %t6659
  %r6661 = call i64 @rt_err(i64 %r6660)
  store i64 %r6661, ptr %t6662
  store i64 107, ptr %t6663
  %r6664 = load i64, ptr %t6663
  %r6665 = call i64 @rt_err(i64 %r6664)
  store i64 %r6665, ptr %t6666
  store i64 32, ptr %t6667
  %r6668 = load i64, ptr %t6667
  %r6669 = call i64 @rt_err(i64 %r6668)
  store i64 %r6669, ptr %t6670
  store i64 97, ptr %t6671
  %r6672 = load i64, ptr %t6671
  %r6673 = call i64 @rt_err(i64 %r6672)
  store i64 %r6673, ptr %t6674
  store i64 114, ptr %t6675
  %r6676 = load i64, ptr %t6675
  %r6677 = call i64 @rt_err(i64 %r6676)
  store i64 %r6677, ptr %t6678
  store i64 103, ptr %t6679
  %r6680 = load i64, ptr %t6679
  %r6681 = call i64 @rt_err(i64 %r6680)
  store i64 %r6681, ptr %t6682
  store i64 117, ptr %t6683
  %r6684 = load i64, ptr %t6683
  %r6685 = call i64 @rt_err(i64 %r6684)
  store i64 %r6685, ptr %t6686
  store i64 109, ptr %t6687
  %r6688 = load i64, ptr %t6687
  %r6689 = call i64 @rt_err(i64 %r6688)
  store i64 %r6689, ptr %t6690
  store i64 101, ptr %t6691
  %r6692 = load i64, ptr %t6691
  %r6693 = call i64 @rt_err(i64 %r6692)
  store i64 %r6693, ptr %t6694
  store i64 110, ptr %t6695
  %r6696 = load i64, ptr %t6695
  %r6697 = call i64 @rt_err(i64 %r6696)
  store i64 %r6697, ptr %t6698
  store i64 116, ptr %t6699
  %r6700 = load i64, ptr %t6699
  %r6701 = call i64 @rt_err(i64 %r6700)
  store i64 %r6701, ptr %t6702
  store i64 32, ptr %t6703
  %r6704 = load i64, ptr %t6703
  %r6705 = call i64 @rt_err(i64 %r6704)
  store i64 %r6705, ptr %t6706
  store i64 97, ptr %t6707
  %r6708 = load i64, ptr %t6707
  %r6709 = call i64 @rt_err(i64 %r6708)
  store i64 %r6709, ptr %t6710
  store i64 108, ptr %t6711
  %r6712 = load i64, ptr %t6711
  %r6713 = call i64 @rt_err(i64 %r6712)
  store i64 %r6713, ptr %t6714
  store i64 108, ptr %t6715
  %r6716 = load i64, ptr %t6715
  %r6717 = call i64 @rt_err(i64 %r6716)
  store i64 %r6717, ptr %t6718
  store i64 111, ptr %t6719
  %r6720 = load i64, ptr %t6719
  %r6721 = call i64 @rt_err(i64 %r6720)
  store i64 %r6721, ptr %t6722
  store i64 99, ptr %t6723
  %r6724 = load i64, ptr %t6723
  %r6725 = call i64 @rt_err(i64 %r6724)
  store i64 %r6725, ptr %t6726
  store i64 97, ptr %t6727
  %r6728 = load i64, ptr %t6727
  %r6729 = call i64 @rt_err(i64 %r6728)
  store i64 %r6729, ptr %t6730
  store i64 116, ptr %t6731
  %r6732 = load i64, ptr %t6731
  %r6733 = call i64 @rt_err(i64 %r6732)
  store i64 %r6733, ptr %t6734
  store i64 105, ptr %t6735
  %r6736 = load i64, ptr %t6735
  %r6737 = call i64 @rt_err(i64 %r6736)
  store i64 %r6737, ptr %t6738
  store i64 111, ptr %t6739
  %r6740 = load i64, ptr %t6739
  %r6741 = call i64 @rt_err(i64 %r6740)
  store i64 %r6741, ptr %t6742
  store i64 110, ptr %t6743
  %r6744 = load i64, ptr %t6743
  %r6745 = call i64 @rt_err(i64 %r6744)
  store i64 %r6745, ptr %t6746
  store i64 32, ptr %t6747
  %r6748 = load i64, ptr %t6747
  %r6749 = call i64 @rt_err(i64 %r6748)
  store i64 %r6749, ptr %t6750
  store i64 102, ptr %t6751
  %r6752 = load i64, ptr %t6751
  %r6753 = call i64 @rt_err(i64 %r6752)
  store i64 %r6753, ptr %t6754
  store i64 97, ptr %t6755
  %r6756 = load i64, ptr %t6755
  %r6757 = call i64 @rt_err(i64 %r6756)
  store i64 %r6757, ptr %t6758
  store i64 105, ptr %t6759
  %r6760 = load i64, ptr %t6759
  %r6761 = call i64 @rt_err(i64 %r6760)
  store i64 %r6761, ptr %t6762
  store i64 108, ptr %t6763
  %r6764 = load i64, ptr %t6763
  %r6765 = call i64 @rt_err(i64 %r6764)
  store i64 %r6765, ptr %t6766
  store i64 101, ptr %t6767
  %r6768 = load i64, ptr %t6767
  %r6769 = call i64 @rt_err(i64 %r6768)
  store i64 %r6769, ptr %t6770
  store i64 100, ptr %t6771
  %r6772 = load i64, ptr %t6771
  %r6773 = call i64 @rt_err(i64 %r6772)
  store i64 %r6773, ptr %t6774
  ret i64 0
}
define i64 @rt_m_task_start() {
entry:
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
  store i64 119, ptr %t6775
  %r6776 = load i64, ptr %t6775
  %r6777 = call i64 @rt_err(i64 %r6776)
  store i64 %r6777, ptr %t6778
  store i64 111, ptr %t6779
  %r6780 = load i64, ptr %t6779
  %r6781 = call i64 @rt_err(i64 %r6780)
  store i64 %r6781, ptr %t6782
  store i64 114, ptr %t6783
  %r6784 = load i64, ptr %t6783
  %r6785 = call i64 @rt_err(i64 %r6784)
  store i64 %r6785, ptr %t6786
  store i64 107, ptr %t6787
  %r6788 = load i64, ptr %t6787
  %r6789 = call i64 @rt_err(i64 %r6788)
  store i64 %r6789, ptr %t6790
  store i64 101, ptr %t6791
  %r6792 = load i64, ptr %t6791
  %r6793 = call i64 @rt_err(i64 %r6792)
  store i64 %r6793, ptr %t6794
  store i64 114, ptr %t6795
  %r6796 = load i64, ptr %t6795
  %r6797 = call i64 @rt_err(i64 %r6796)
  store i64 %r6797, ptr %t6798
  store i64 32, ptr %t6799
  %r6800 = load i64, ptr %t6799
  %r6801 = call i64 @rt_err(i64 %r6800)
  store i64 %r6801, ptr %t6802
  store i64 99, ptr %t6803
  %r6804 = load i64, ptr %t6803
  %r6805 = call i64 @rt_err(i64 %r6804)
  store i64 %r6805, ptr %t6806
  store i64 114, ptr %t6807
  %r6808 = load i64, ptr %t6807
  %r6809 = call i64 @rt_err(i64 %r6808)
  store i64 %r6809, ptr %t6810
  store i64 101, ptr %t6811
  %r6812 = load i64, ptr %t6811
  %r6813 = call i64 @rt_err(i64 %r6812)
  store i64 %r6813, ptr %t6814
  store i64 97, ptr %t6815
  %r6816 = load i64, ptr %t6815
  %r6817 = call i64 @rt_err(i64 %r6816)
  store i64 %r6817, ptr %t6818
  store i64 116, ptr %t6819
  %r6820 = load i64, ptr %t6819
  %r6821 = call i64 @rt_err(i64 %r6820)
  store i64 %r6821, ptr %t6822
  store i64 105, ptr %t6823
  %r6824 = load i64, ptr %t6823
  %r6825 = call i64 @rt_err(i64 %r6824)
  store i64 %r6825, ptr %t6826
  store i64 111, ptr %t6827
  %r6828 = load i64, ptr %t6827
  %r6829 = call i64 @rt_err(i64 %r6828)
  store i64 %r6829, ptr %t6830
  store i64 110, ptr %t6831
  %r6832 = load i64, ptr %t6831
  %r6833 = call i64 @rt_err(i64 %r6832)
  store i64 %r6833, ptr %t6834
  store i64 32, ptr %t6835
  %r6836 = load i64, ptr %t6835
  %r6837 = call i64 @rt_err(i64 %r6836)
  store i64 %r6837, ptr %t6838
  store i64 102, ptr %t6839
  %r6840 = load i64, ptr %t6839
  %r6841 = call i64 @rt_err(i64 %r6840)
  store i64 %r6841, ptr %t6842
  store i64 97, ptr %t6843
  %r6844 = load i64, ptr %t6843
  %r6845 = call i64 @rt_err(i64 %r6844)
  store i64 %r6845, ptr %t6846
  store i64 105, ptr %t6847
  %r6848 = load i64, ptr %t6847
  %r6849 = call i64 @rt_err(i64 %r6848)
  store i64 %r6849, ptr %t6850
  store i64 108, ptr %t6851
  %r6852 = load i64, ptr %t6851
  %r6853 = call i64 @rt_err(i64 %r6852)
  store i64 %r6853, ptr %t6854
  store i64 101, ptr %t6855
  %r6856 = load i64, ptr %t6855
  %r6857 = call i64 @rt_err(i64 %r6856)
  store i64 %r6857, ptr %t6858
  store i64 100, ptr %t6859
  %r6860 = load i64, ptr %t6859
  %r6861 = call i64 @rt_err(i64 %r6860)
  store i64 %r6861, ptr %t6862
  ret i64 0
}
define i64 @rt_m_task_join() {
entry:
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
  store i64 106, ptr %t6863
  %r6864 = load i64, ptr %t6863
  %r6865 = call i64 @rt_err(i64 %r6864)
  store i64 %r6865, ptr %t6866
  store i64 111, ptr %t6867
  %r6868 = load i64, ptr %t6867
  %r6869 = call i64 @rt_err(i64 %r6868)
  store i64 %r6869, ptr %t6870
  store i64 105, ptr %t6871
  %r6872 = load i64, ptr %t6871
  %r6873 = call i64 @rt_err(i64 %r6872)
  store i64 %r6873, ptr %t6874
  store i64 110, ptr %t6875
  %r6876 = load i64, ptr %t6875
  %r6877 = call i64 @rt_err(i64 %r6876)
  store i64 %r6877, ptr %t6878
  store i64 32, ptr %t6879
  %r6880 = load i64, ptr %t6879
  %r6881 = call i64 @rt_err(i64 %r6880)
  store i64 %r6881, ptr %t6882
  store i64 102, ptr %t6883
  %r6884 = load i64, ptr %t6883
  %r6885 = call i64 @rt_err(i64 %r6884)
  store i64 %r6885, ptr %t6886
  store i64 97, ptr %t6887
  %r6888 = load i64, ptr %t6887
  %r6889 = call i64 @rt_err(i64 %r6888)
  store i64 %r6889, ptr %t6890
  store i64 105, ptr %t6891
  %r6892 = load i64, ptr %t6891
  %r6893 = call i64 @rt_err(i64 %r6892)
  store i64 %r6893, ptr %t6894
  store i64 108, ptr %t6895
  %r6896 = load i64, ptr %t6895
  %r6897 = call i64 @rt_err(i64 %r6896)
  store i64 %r6897, ptr %t6898
  store i64 101, ptr %t6899
  %r6900 = load i64, ptr %t6899
  %r6901 = call i64 @rt_err(i64 %r6900)
  store i64 %r6901, ptr %t6902
  store i64 100, ptr %t6903
  %r6904 = load i64, ptr %t6903
  %r6905 = call i64 @rt_err(i64 %r6904)
  store i64 %r6905, ptr %t6906
  ret i64 0
}
define i64 @rt_m_sig_alloc() {
entry:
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
  store i64 115, ptr %t6907
  %r6908 = load i64, ptr %t6907
  %r6909 = call i64 @rt_err(i64 %r6908)
  store i64 %r6909, ptr %t6910
  store i64 105, ptr %t6911
  %r6912 = load i64, ptr %t6911
  %r6913 = call i64 @rt_err(i64 %r6912)
  store i64 %r6913, ptr %t6914
  store i64 103, ptr %t6915
  %r6916 = load i64, ptr %t6915
  %r6917 = call i64 @rt_err(i64 %r6916)
  store i64 %r6917, ptr %t6918
  store i64 110, ptr %t6919
  %r6920 = load i64, ptr %t6919
  %r6921 = call i64 @rt_err(i64 %r6920)
  store i64 %r6921, ptr %t6922
  store i64 97, ptr %t6923
  %r6924 = load i64, ptr %t6923
  %r6925 = call i64 @rt_err(i64 %r6924)
  store i64 %r6925, ptr %t6926
  store i64 108, ptr %t6927
  %r6928 = load i64, ptr %t6927
  %r6929 = call i64 @rt_err(i64 %r6928)
  store i64 %r6929, ptr %t6930
  store i64 32, ptr %t6931
  %r6932 = load i64, ptr %t6931
  %r6933 = call i64 @rt_err(i64 %r6932)
  store i64 %r6933, ptr %t6934
  store i64 97, ptr %t6935
  %r6936 = load i64, ptr %t6935
  %r6937 = call i64 @rt_err(i64 %r6936)
  store i64 %r6937, ptr %t6938
  store i64 108, ptr %t6939
  %r6940 = load i64, ptr %t6939
  %r6941 = call i64 @rt_err(i64 %r6940)
  store i64 %r6941, ptr %t6942
  store i64 108, ptr %t6943
  %r6944 = load i64, ptr %t6943
  %r6945 = call i64 @rt_err(i64 %r6944)
  store i64 %r6945, ptr %t6946
  store i64 111, ptr %t6947
  %r6948 = load i64, ptr %t6947
  %r6949 = call i64 @rt_err(i64 %r6948)
  store i64 %r6949, ptr %t6950
  store i64 99, ptr %t6951
  %r6952 = load i64, ptr %t6951
  %r6953 = call i64 @rt_err(i64 %r6952)
  store i64 %r6953, ptr %t6954
  store i64 97, ptr %t6955
  %r6956 = load i64, ptr %t6955
  %r6957 = call i64 @rt_err(i64 %r6956)
  store i64 %r6957, ptr %t6958
  store i64 116, ptr %t6959
  %r6960 = load i64, ptr %t6959
  %r6961 = call i64 @rt_err(i64 %r6960)
  store i64 %r6961, ptr %t6962
  store i64 105, ptr %t6963
  %r6964 = load i64, ptr %t6963
  %r6965 = call i64 @rt_err(i64 %r6964)
  store i64 %r6965, ptr %t6966
  store i64 111, ptr %t6967
  %r6968 = load i64, ptr %t6967
  %r6969 = call i64 @rt_err(i64 %r6968)
  store i64 %r6969, ptr %t6970
  store i64 110, ptr %t6971
  %r6972 = load i64, ptr %t6971
  %r6973 = call i64 @rt_err(i64 %r6972)
  store i64 %r6973, ptr %t6974
  store i64 32, ptr %t6975
  %r6976 = load i64, ptr %t6975
  %r6977 = call i64 @rt_err(i64 %r6976)
  store i64 %r6977, ptr %t6978
  store i64 102, ptr %t6979
  %r6980 = load i64, ptr %t6979
  %r6981 = call i64 @rt_err(i64 %r6980)
  store i64 %r6981, ptr %t6982
  store i64 97, ptr %t6983
  %r6984 = load i64, ptr %t6983
  %r6985 = call i64 @rt_err(i64 %r6984)
  store i64 %r6985, ptr %t6986
  store i64 105, ptr %t6987
  %r6988 = load i64, ptr %t6987
  %r6989 = call i64 @rt_err(i64 %r6988)
  store i64 %r6989, ptr %t6990
  store i64 108, ptr %t6991
  %r6992 = load i64, ptr %t6991
  %r6993 = call i64 @rt_err(i64 %r6992)
  store i64 %r6993, ptr %t6994
  store i64 101, ptr %t6995
  %r6996 = load i64, ptr %t6995
  %r6997 = call i64 @rt_err(i64 %r6996)
  store i64 %r6997, ptr %t6998
  store i64 100, ptr %t6999
  %r7000 = load i64, ptr %t6999
  %r7001 = call i64 @rt_err(i64 %r7000)
  store i64 %r7001, ptr %t7002
  ret i64 0
}
define i64 @rt_m_sig_wait() {
entry:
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
  %t7059 = alloca i64
  %t7062 = alloca i64
  %t7063 = alloca i64
  %t7066 = alloca i64
  %t7067 = alloca i64
  %t7070 = alloca i64
  %t7071 = alloca i64
  %t7074 = alloca i64
  store i64 115, ptr %t7003
  %r7004 = load i64, ptr %t7003
  %r7005 = call i64 @rt_err(i64 %r7004)
  store i64 %r7005, ptr %t7006
  store i64 105, ptr %t7007
  %r7008 = load i64, ptr %t7007
  %r7009 = call i64 @rt_err(i64 %r7008)
  store i64 %r7009, ptr %t7010
  store i64 103, ptr %t7011
  %r7012 = load i64, ptr %t7011
  %r7013 = call i64 @rt_err(i64 %r7012)
  store i64 %r7013, ptr %t7014
  store i64 110, ptr %t7015
  %r7016 = load i64, ptr %t7015
  %r7017 = call i64 @rt_err(i64 %r7016)
  store i64 %r7017, ptr %t7018
  store i64 97, ptr %t7019
  %r7020 = load i64, ptr %t7019
  %r7021 = call i64 @rt_err(i64 %r7020)
  store i64 %r7021, ptr %t7022
  store i64 108, ptr %t7023
  %r7024 = load i64, ptr %t7023
  %r7025 = call i64 @rt_err(i64 %r7024)
  store i64 %r7025, ptr %t7026
  store i64 32, ptr %t7027
  %r7028 = load i64, ptr %t7027
  %r7029 = call i64 @rt_err(i64 %r7028)
  store i64 %r7029, ptr %t7030
  store i64 119, ptr %t7031
  %r7032 = load i64, ptr %t7031
  %r7033 = call i64 @rt_err(i64 %r7032)
  store i64 %r7033, ptr %t7034
  store i64 97, ptr %t7035
  %r7036 = load i64, ptr %t7035
  %r7037 = call i64 @rt_err(i64 %r7036)
  store i64 %r7037, ptr %t7038
  store i64 105, ptr %t7039
  %r7040 = load i64, ptr %t7039
  %r7041 = call i64 @rt_err(i64 %r7040)
  store i64 %r7041, ptr %t7042
  store i64 116, ptr %t7043
  %r7044 = load i64, ptr %t7043
  %r7045 = call i64 @rt_err(i64 %r7044)
  store i64 %r7045, ptr %t7046
  store i64 32, ptr %t7047
  %r7048 = load i64, ptr %t7047
  %r7049 = call i64 @rt_err(i64 %r7048)
  store i64 %r7049, ptr %t7050
  store i64 102, ptr %t7051
  %r7052 = load i64, ptr %t7051
  %r7053 = call i64 @rt_err(i64 %r7052)
  store i64 %r7053, ptr %t7054
  store i64 97, ptr %t7055
  %r7056 = load i64, ptr %t7055
  %r7057 = call i64 @rt_err(i64 %r7056)
  store i64 %r7057, ptr %t7058
  store i64 105, ptr %t7059
  %r7060 = load i64, ptr %t7059
  %r7061 = call i64 @rt_err(i64 %r7060)
  store i64 %r7061, ptr %t7062
  store i64 108, ptr %t7063
  %r7064 = load i64, ptr %t7063
  %r7065 = call i64 @rt_err(i64 %r7064)
  store i64 %r7065, ptr %t7066
  store i64 101, ptr %t7067
  %r7068 = load i64, ptr %t7067
  %r7069 = call i64 @rt_err(i64 %r7068)
  store i64 %r7069, ptr %t7070
  store i64 100, ptr %t7071
  %r7072 = load i64, ptr %t7071
  %r7073 = call i64 @rt_err(i64 %r7072)
  store i64 %r7073, ptr %t7074
  ret i64 0
}
define i64 @rt_m_task_leak() {
entry:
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
  store i64 116, ptr %t7075
  %r7076 = load i64, ptr %t7075
  %r7077 = call i64 @rt_err(i64 %r7076)
  store i64 %r7077, ptr %t7078
  store i64 114, ptr %t7079
  %r7080 = load i64, ptr %t7079
  %r7081 = call i64 @rt_err(i64 %r7080)
  store i64 %r7081, ptr %t7082
  store i64 97, ptr %t7083
  %r7084 = load i64, ptr %t7083
  %r7085 = call i64 @rt_err(i64 %r7084)
  store i64 %r7085, ptr %t7086
  store i64 105, ptr %t7087
  %r7088 = load i64, ptr %t7087
  %r7089 = call i64 @rt_err(i64 %r7088)
  store i64 %r7089, ptr %t7090
  store i64 110, ptr %t7091
  %r7092 = load i64, ptr %t7091
  %r7093 = call i64 @rt_err(i64 %r7092)
  store i64 %r7093, ptr %t7094
  store i64 45, ptr %t7095
  %r7096 = load i64, ptr %t7095
  %r7097 = call i64 @rt_err(i64 %r7096)
  store i64 %r7097, ptr %t7098
  store i64 115, ptr %t7099
  %r7100 = load i64, ptr %t7099
  %r7101 = call i64 @rt_err(i64 %r7100)
  store i64 %r7101, ptr %t7102
  store i64 116, ptr %t7103
  %r7104 = load i64, ptr %t7103
  %r7105 = call i64 @rt_err(i64 %r7104)
  store i64 %r7105, ptr %t7106
  store i64 97, ptr %t7107
  %r7108 = load i64, ptr %t7107
  %r7109 = call i64 @rt_err(i64 %r7108)
  store i64 %r7109, ptr %t7110
  store i64 116, ptr %t7111
  %r7112 = load i64, ptr %t7111
  %r7113 = call i64 @rt_err(i64 %r7112)
  store i64 %r7113, ptr %t7114
  store i64 115, ptr %t7115
  %r7116 = load i64, ptr %t7115
  %r7117 = call i64 @rt_err(i64 %r7116)
  store i64 %r7117, ptr %t7118
  store i64 58, ptr %t7119
  %r7120 = load i64, ptr %t7119
  %r7121 = call i64 @rt_err(i64 %r7120)
  store i64 %r7121, ptr %t7122
  store i64 32, ptr %t7123
  %r7124 = load i64, ptr %t7123
  %r7125 = call i64 @rt_err(i64 %r7124)
  store i64 %r7125, ptr %t7126
  store i64 116, ptr %t7127
  %r7128 = load i64, ptr %t7127
  %r7129 = call i64 @rt_err(i64 %r7128)
  store i64 %r7129, ptr %t7130
  store i64 97, ptr %t7131
  %r7132 = load i64, ptr %t7131
  %r7133 = call i64 @rt_err(i64 %r7132)
  store i64 %r7133, ptr %t7134
  store i64 115, ptr %t7135
  %r7136 = load i64, ptr %t7135
  %r7137 = call i64 @rt_err(i64 %r7136)
  store i64 %r7137, ptr %t7138
  store i64 107, ptr %t7139
  %r7140 = load i64, ptr %t7139
  %r7141 = call i64 @rt_err(i64 %r7140)
  store i64 %r7141, ptr %t7142
  store i64 32, ptr %t7143
  %r7144 = load i64, ptr %t7143
  %r7145 = call i64 @rt_err(i64 %r7144)
  store i64 %r7145, ptr %t7146
  store i64 108, ptr %t7147
  %r7148 = load i64, ptr %t7147
  %r7149 = call i64 @rt_err(i64 %r7148)
  store i64 %r7149, ptr %t7150
  store i64 101, ptr %t7151
  %r7152 = load i64, ptr %t7151
  %r7153 = call i64 @rt_err(i64 %r7152)
  store i64 %r7153, ptr %t7154
  store i64 97, ptr %t7155
  %r7156 = load i64, ptr %t7155
  %r7157 = call i64 @rt_err(i64 %r7156)
  store i64 %r7157, ptr %t7158
  store i64 107, ptr %t7159
  %r7160 = load i64, ptr %t7159
  %r7161 = call i64 @rt_err(i64 %r7160)
  store i64 %r7161, ptr %t7162
  store i64 32, ptr %t7163
  %r7164 = load i64, ptr %t7163
  %r7165 = call i64 @rt_err(i64 %r7164)
  store i64 %r7165, ptr %t7166
  store i64 115, ptr %t7167
  %r7168 = load i64, ptr %t7167
  %r7169 = call i64 @rt_err(i64 %r7168)
  store i64 %r7169, ptr %t7170
  store i64 116, ptr %t7171
  %r7172 = load i64, ptr %t7171
  %r7173 = call i64 @rt_err(i64 %r7172)
  store i64 %r7173, ptr %t7174
  store i64 114, ptr %t7175
  %r7176 = load i64, ptr %t7175
  %r7177 = call i64 @rt_err(i64 %r7176)
  store i64 %r7177, ptr %t7178
  store i64 105, ptr %t7179
  %r7180 = load i64, ptr %t7179
  %r7181 = call i64 @rt_err(i64 %r7180)
  store i64 %r7181, ptr %t7182
  store i64 110, ptr %t7183
  %r7184 = load i64, ptr %t7183
  %r7185 = call i64 @rt_err(i64 %r7184)
  store i64 %r7185, ptr %t7186
  store i64 103, ptr %t7187
  %r7188 = load i64, ptr %t7187
  %r7189 = call i64 @rt_err(i64 %r7188)
  store i64 %r7189, ptr %t7190
  store i64 115, ptr %t7191
  %r7192 = load i64, ptr %t7191
  %r7193 = call i64 @rt_err(i64 %r7192)
  store i64 %r7193, ptr %t7194
  store i64 61, ptr %t7195
  %r7196 = load i64, ptr %t7195
  %r7197 = call i64 @rt_err(i64 %r7196)
  store i64 %r7197, ptr %t7198
  ret i64 0
}
define i64 @rt_task_fail() {
entry:
  %t7200 = alloca i64
  %r7199 = call i64 @rt_die()
  store i64 %r7199, ptr %t7200
  %r7201 = load i64, ptr %t7200
  ret i64 %r7201
}
define i64 @rt_shared(i64 %a143) {
entry:
  %t7202 = alloca i64
  %t7204 = alloca i64
  %t7206 = alloca i64
  %t7208 = alloca i64
  %t7210 = alloca i64
  %t7211 = alloca i64
  %t7215 = alloca i64
  %t7219 = alloca i64
  %t7222 = alloca i64
  store i64 %a143, ptr %t7202
  %r7203 = call i64 @tr_shared()
  store i64 %r7203, ptr %t7204
  %r7205 = load i64, ptr %t7204
  store i64 %r7205, ptr %t7206
  %r7207 = load i64, ptr %t7206
  store i64 %r7207, ptr %t7208
  %r7209 = load i64, ptr %t7202
  store i64 %r7209, ptr %t7210
  store i64 8, ptr %t7211
  %r7212 = load i64, ptr %t7210
  %r7213 = load i64, ptr %t7211
  %r7214 = call i64 @rt_wmul(i64 %r7212, i64 %r7213, i64 7)
  store i64 %r7214, ptr %t7215
  %r7216 = load i64, ptr %t7208
  %r7217 = load i64, ptr %t7215
  %r7218 = call i64 @rt_wadd(i64 %r7216, i64 %r7217, i64 7)
  store i64 %r7218, ptr %t7219
  %r7220 = load i64, ptr %t7219
  %r7221 = call i64 @rt_peek(i64 %r7220)
  store i64 %r7221, ptr %t7222
  %r7223 = load i64, ptr %t7222
  ret i64 %r7223
}
define i64 @rt_set_shared(i64 %a144,i64 %a145) {
entry:
  %t7224 = alloca i64
  %t7225 = alloca i64
  %t7227 = alloca i64
  %t7229 = alloca i64
  %t7231 = alloca i64
  %t7233 = alloca i64
  %t7234 = alloca i64
  %t7238 = alloca i64
  %t7242 = alloca i64
  %t7245 = alloca i64
  %t7248 = alloca i64
  store i64 %a144, ptr %t7224
  store i64 %a145, ptr %t7225
  %r7226 = call i64 @tr_shared()
  store i64 %r7226, ptr %t7227
  %r7228 = load i64, ptr %t7227
  store i64 %r7228, ptr %t7229
  %r7230 = load i64, ptr %t7229
  store i64 %r7230, ptr %t7231
  %r7232 = load i64, ptr %t7224
  store i64 %r7232, ptr %t7233
  store i64 8, ptr %t7234
  %r7235 = load i64, ptr %t7233
  %r7236 = load i64, ptr %t7234
  %r7237 = call i64 @rt_wmul(i64 %r7235, i64 %r7236, i64 7)
  store i64 %r7237, ptr %t7238
  %r7239 = load i64, ptr %t7231
  %r7240 = load i64, ptr %t7238
  %r7241 = call i64 @rt_wadd(i64 %r7239, i64 %r7240, i64 7)
  store i64 %r7241, ptr %t7242
  %r7243 = load i64, ptr %t7242
  %r7244 = load i64, ptr %t7225
  store i64 %r7244, ptr %t7245
  %r7246 = load i64, ptr %t7245
  %r7247 = call i64 @rt_poke(i64 %r7243,i64 %r7246)
  store i64 %r7247, ptr %t7248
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
  %t7249 = alloca i64
  %t7252 = alloca i64
  %t7253 = alloca i64
  %t7258 = alloca i64
  %t7265 = alloca i64
  %t7267 = alloca i64
  %t7270 = alloca i64
  %t7261 = alloca i64
  store i64 2, ptr %t7249
  %r7250 = load i64, ptr %t7249
  %r7251 = call i64 @rt_shared(i64 %r7250)
  store i64 %r7251, ptr %t7252
  store i64 0, ptr %t7253
  %r7254 = load i64, ptr %t7252
  %r7255 = load i64, ptr %t7253
  %r7256 = icmp eq i64 %r7254, %r7255
  %r7257 = zext i1 %r7256 to i64
  store i64 %r7257, ptr %t7258
  %r7259 = load i64, ptr %t7258
  %r7260 = icmp ne i64 %r7259, 0
  store i64 zeroinitializer, ptr %t7261
  br i1 %r7260, label %L7262, label %L7264
L7262:
  call void @tr_sync_init()
  store i64 2, ptr %t7265
  %r7266 = load i64, ptr %t7265
  store i64 1, ptr %t7267
  %r7268 = load i64, ptr %t7267
  %r7269 = call i64 @rt_set_shared(i64 %r7266,i64 %r7268)
  store i64 %r7269, ptr %t7270
  store i64 0, ptr %t7261
  br label %L7264
L7264:
  %r7271 = load i64, ptr %t7261
  ret i64 %r7271
}
define i64 @rt_task_spawn(i64 %a146,i64 %a147,i64 %a148) {
entry:
  %t7272 = alloca i64
  %t7273 = alloca i64
  %t7274 = alloca i64
  %t7276 = alloca i64
  %t7277 = alloca i64
  %t7282 = alloca i64
  %t7284 = alloca i64
  %t7290 = alloca i64
  %t7291 = alloca i64
  %t7296 = alloca i64
  %t7299 = alloca i64
  %t7305 = alloca i64
  %t7306 = alloca i64
  %t7311 = alloca i64
  %t7313 = alloca i64
  %t7319 = alloca i64
  %t7320 = alloca i64
  %t7325 = alloca i64
  %t7335 = alloca i64
  %t7337 = alloca i64
  %t7339 = alloca i64
  %t7330 = alloca i64
  %t7343 = alloca i64
  %t7344 = alloca i64
  %t7348 = alloca i64
  %t7350 = alloca i64
  %t7352 = alloca i64
  %t7353 = alloca i64
  %t7358 = alloca i64
  %t7366 = alloca i64
  %t7368 = alloca i64
  %t7370 = alloca i64
  %t7361 = alloca i64
  %t7374 = alloca i64
  %t7376 = alloca i64
  %t7379 = alloca i64
  %t7381 = alloca i64
  %t7382 = alloca i64
  %t7386 = alloca i64
  %t7388 = alloca i64
  %t7391 = alloca i64
  %t7393 = alloca i64
  %t7394 = alloca i64
  %t7398 = alloca i64
  %t7400 = alloca i64
  %t7403 = alloca i64
  %t7405 = alloca i64
  %t7406 = alloca i64
  %t7410 = alloca i64
  %t7412 = alloca i64
  %t7415 = alloca i64
  %t7417 = alloca i64
  %t7418 = alloca i64
  %t7422 = alloca i64
  %t7425 = alloca i64
  %t7428 = alloca i64
  %t7430 = alloca i64
  %t7431 = alloca i64
  %t7436 = alloca i64
  %t7444 = alloca i64
  %t7445 = alloca i64
  %t7449 = alloca i64
  %t7453 = alloca i64
  %t7455 = alloca i64
  %t7457 = alloca i64
  %t7458 = alloca i64
  %t7463 = alloca i64
  %t7471 = alloca i64
  %t7473 = alloca i64
  %t7475 = alloca i64
  %t7466 = alloca i64
  %t7479 = alloca i64
  %t7482 = alloca i64
  %t7485 = alloca i64
  %t7486 = alloca i64
  %t7490 = alloca i64
  %t7496 = alloca i64
  %t7498 = alloca i64
  %t7499 = alloca i64
  %t7503 = alloca i64
  %t7506 = alloca i64
  %t7509 = alloca i64
  %t7439 = alloca i64
  %t7511 = alloca i64
  %t7514 = alloca i64
  %t7519 = alloca i64
  %t7521 = alloca i64
  %t7523 = alloca i64
  %t7524 = alloca i64
  %t7529 = alloca i64
  %t7537 = alloca i64
  %t7539 = alloca i64
  %t7541 = alloca i64
  %t7532 = alloca i64
  %t7545 = alloca i64
  %t7548 = alloca i64
  %t7551 = alloca i64
  %t7553 = alloca i64
  store i64 %a146, ptr %t7272
  store i64 %a147, ptr %t7273
  store i64 %a148, ptr %t7274
  %r7275 = load i64, ptr %t7274
  store i64 %r7275, ptr %t7276
  store i64 0, ptr %t7277
  %r7278 = load i64, ptr %t7276
  %r7279 = load i64, ptr %t7277
  %r7280 = icmp slt i64 %r7278, %r7279
  %r7281 = zext i1 %r7280 to i64
  store i64 %r7281, ptr %t7282
  %r7283 = load i64, ptr %t7282
  store i64 %r7283, ptr %t7284
  %r7285 = load i64, ptr %t7284
  %r7286 = icmp ne i64 %r7285, 0
  br i1 %r7286, label %L7288, label %L7287
L7287:
  %r7289 = load i64, ptr %t7274
  store i64 %r7289, ptr %t7290
  store i64 64, ptr %t7291
  %r7292 = load i64, ptr %t7290
  %r7293 = load i64, ptr %t7291
  %r7294 = icmp sgt i64 %r7292, %r7293
  %r7295 = zext i1 %r7294 to i64
  store i64 %r7295, ptr %t7296
  %r7297 = load i64, ptr %t7296
  store i64 %r7297, ptr %t7284
  br label %L7288
L7288:
  %r7298 = load i64, ptr %t7284
  store i64 %r7298, ptr %t7299
  %r7300 = load i64, ptr %t7299
  %r7301 = icmp ne i64 %r7300, 0
  br i1 %r7301, label %L7303, label %L7302
L7302:
  %r7304 = load i64, ptr %t7274
  store i64 %r7304, ptr %t7305
  store i64 0, ptr %t7306
  %r7307 = load i64, ptr %t7305
  %r7308 = load i64, ptr %t7306
  %r7309 = icmp sgt i64 %r7307, %r7308
  %r7310 = zext i1 %r7309 to i64
  store i64 %r7310, ptr %t7311
  %r7312 = load i64, ptr %t7311
  store i64 %r7312, ptr %t7313
  %r7314 = load i64, ptr %t7313
  %r7315 = icmp ne i64 %r7314, 0
  br i1 %r7315, label %L7316, label %L7317
L7316:
  %r7318 = load i64, ptr %t7273
  store i64 %r7318, ptr %t7319
  store i64 0, ptr %t7320
  %r7321 = load i64, ptr %t7319
  %r7322 = load i64, ptr %t7320
  %r7323 = icmp eq i64 %r7321, %r7322
  %r7324 = zext i1 %r7323 to i64
  store i64 %r7324, ptr %t7325
  %r7326 = load i64, ptr %t7325
  store i64 %r7326, ptr %t7313
  br label %L7317
L7317:
  %r7327 = load i64, ptr %t7313
  store i64 %r7327, ptr %t7299
  br label %L7303
L7303:
  %r7328 = load i64, ptr %t7299
  %r7329 = icmp ne i64 %r7328, 0
  store i64 zeroinitializer, ptr %t7330
  br i1 %r7329, label %L7331, label %L7333
L7331:
  %r7334 = call i64 @rt_m_prefix()
  store i64 %r7334, ptr %t7335
  %r7336 = call i64 @rt_m_task_args()
  store i64 %r7336, ptr %t7337
  %r7338 = call i64 @rt_task_fail()
  store i64 %r7338, ptr %t7339
  %r7340 = load i64, ptr %t7339
  ret i64 %r7340
L7341:
  store i64 0, ptr %t7330
  br label %L7333
L7333:
  %r7342 = call i64 @rt_task_ready()
  store i64 %r7342, ptr %t7343
  store i64 40, ptr %t7344
  %r7345 = load i64, ptr %t7344
  %r7346 = load i64, ptr %t7344
  %r7347 = call i64 @malloc(i64 %r7346)
  store i64 %r7347, ptr %t7348
  %r7349 = load i64, ptr %t7348
  store i64 %r7349, ptr %t7350
  %r7351 = load i64, ptr %t7350
  store i64 %r7351, ptr %t7352
  store i64 0, ptr %t7353
  %r7354 = load i64, ptr %t7352
  %r7355 = load i64, ptr %t7353
  %r7356 = icmp eq i64 %r7354, %r7355
  %r7357 = zext i1 %r7356 to i64
  store i64 %r7357, ptr %t7358
  %r7359 = load i64, ptr %t7358
  %r7360 = icmp ne i64 %r7359, 0
  store i64 zeroinitializer, ptr %t7361
  br i1 %r7360, label %L7362, label %L7364
L7362:
  %r7365 = call i64 @rt_m_prefix()
  store i64 %r7365, ptr %t7366
  %r7367 = call i64 @rt_m_task_alloc()
  store i64 %r7367, ptr %t7368
  %r7369 = call i64 @rt_task_fail()
  store i64 %r7369, ptr %t7370
  %r7371 = load i64, ptr %t7370
  ret i64 %r7371
L7372:
  store i64 0, ptr %t7361
  br label %L7364
L7364:
  %r7373 = load i64, ptr %t7350
  store i64 %r7373, ptr %t7374
  %r7375 = load i64, ptr %t7374
  store i64 0, ptr %t7376
  %r7377 = load i64, ptr %t7376
  %r7378 = call i64 @rt_poke(i64 %r7375,i64 %r7377)
  store i64 %r7378, ptr %t7379
  %r7380 = load i64, ptr %t7350
  store i64 %r7380, ptr %t7381
  store i64 8, ptr %t7382
  %r7383 = load i64, ptr %t7381
  %r7384 = load i64, ptr %t7382
  %r7385 = call i64 @rt_wadd(i64 %r7383, i64 %r7384, i64 7)
  store i64 %r7385, ptr %t7386
  %r7387 = load i64, ptr %t7386
  store i64 0, ptr %t7388
  %r7389 = load i64, ptr %t7388
  %r7390 = call i64 @rt_poke(i64 %r7387,i64 %r7389)
  store i64 %r7390, ptr %t7391
  %r7392 = load i64, ptr %t7350
  store i64 %r7392, ptr %t7393
  store i64 16, ptr %t7394
  %r7395 = load i64, ptr %t7393
  %r7396 = load i64, ptr %t7394
  %r7397 = call i64 @rt_wadd(i64 %r7395, i64 %r7396, i64 7)
  store i64 %r7397, ptr %t7398
  %r7399 = load i64, ptr %t7398
  store i64 0, ptr %t7400
  %r7401 = load i64, ptr %t7400
  %r7402 = call i64 @rt_poke(i64 %r7399,i64 %r7401)
  store i64 %r7402, ptr %t7403
  %r7404 = load i64, ptr %t7350
  store i64 %r7404, ptr %t7405
  store i64 24, ptr %t7406
  %r7407 = load i64, ptr %t7405
  %r7408 = load i64, ptr %t7406
  %r7409 = call i64 @rt_wadd(i64 %r7407, i64 %r7408, i64 7)
  store i64 %r7409, ptr %t7410
  %r7411 = load i64, ptr %t7410
  store i64 0, ptr %t7412
  %r7413 = load i64, ptr %t7412
  %r7414 = call i64 @rt_poke(i64 %r7411,i64 %r7413)
  store i64 %r7414, ptr %t7415
  %r7416 = load i64, ptr %t7350
  store i64 %r7416, ptr %t7417
  store i64 32, ptr %t7418
  %r7419 = load i64, ptr %t7417
  %r7420 = load i64, ptr %t7418
  %r7421 = call i64 @rt_wadd(i64 %r7419, i64 %r7420, i64 7)
  store i64 %r7421, ptr %t7422
  %r7423 = load i64, ptr %t7422
  %r7424 = load i64, ptr %t7274
  store i64 %r7424, ptr %t7425
  %r7426 = load i64, ptr %t7425
  %r7427 = call i64 @rt_poke(i64 %r7423,i64 %r7426)
  store i64 %r7427, ptr %t7428
  %r7429 = load i64, ptr %t7274
  store i64 %r7429, ptr %t7430
  store i64 0, ptr %t7431
  %r7432 = load i64, ptr %t7430
  %r7433 = load i64, ptr %t7431
  %r7434 = icmp sgt i64 %r7432, %r7433
  %r7435 = zext i1 %r7434 to i64
  store i64 %r7435, ptr %t7436
  %r7437 = load i64, ptr %t7436
  %r7438 = icmp ne i64 %r7437, 0
  store i64 zeroinitializer, ptr %t7439
  br i1 %r7438, label %L7440, label %L7442
L7440:
  %r7443 = load i64, ptr %t7274
  store i64 %r7443, ptr %t7444
  store i64 8, ptr %t7445
  %r7446 = load i64, ptr %t7444
  %r7447 = load i64, ptr %t7445
  %r7448 = call i64 @rt_wmul(i64 %r7446, i64 %r7447, i64 7)
  store i64 %r7448, ptr %t7449
  %r7450 = load i64, ptr %t7449
  %r7451 = load i64, ptr %t7449
  %r7452 = call i64 @malloc(i64 %r7451)
  store i64 %r7452, ptr %t7453
  %r7454 = load i64, ptr %t7453
  store i64 %r7454, ptr %t7455
  %r7456 = load i64, ptr %t7455
  store i64 %r7456, ptr %t7457
  store i64 0, ptr %t7458
  %r7459 = load i64, ptr %t7457
  %r7460 = load i64, ptr %t7458
  %r7461 = icmp eq i64 %r7459, %r7460
  %r7462 = zext i1 %r7461 to i64
  store i64 %r7462, ptr %t7463
  %r7464 = load i64, ptr %t7463
  %r7465 = icmp ne i64 %r7464, 0
  store i64 zeroinitializer, ptr %t7466
  br i1 %r7465, label %L7467, label %L7469
L7467:
  %r7470 = call i64 @rt_m_prefix()
  store i64 %r7470, ptr %t7471
  %r7472 = call i64 @rt_m_task_input()
  store i64 %r7472, ptr %t7473
  %r7474 = call i64 @rt_task_fail()
  store i64 %r7474, ptr %t7475
  %r7476 = load i64, ptr %t7475
  ret i64 %r7476
L7477:
  store i64 0, ptr %t7466
  br label %L7469
L7469:
  %r7478 = load i64, ptr %t7455
  store i64 %r7478, ptr %t7479
  %r7480 = load i64, ptr %t7479
  %r7481 = load i64, ptr %t7273
  store i64 %r7481, ptr %t7482
  %r7483 = load i64, ptr %t7482
  %r7484 = load i64, ptr %t7274
  store i64 %r7484, ptr %t7485
  store i64 8, ptr %t7486
  %r7487 = load i64, ptr %t7485
  %r7488 = load i64, ptr %t7486
  %r7489 = call i64 @rt_wmul(i64 %r7487, i64 %r7488, i64 7)
  store i64 %r7489, ptr %t7490
  %r7491 = load i64, ptr %t7490
  %r7492 = load i64, ptr %t7479
  %r7493 = load i64, ptr %t7482
  %r7494 = load i64, ptr %t7490
  %r7495 = call i64 @memcpy(i64 %r7492, i64 %r7493, i64 %r7494)
  store i64 %r7495, ptr %t7496
  %r7497 = load i64, ptr %t7350
  store i64 %r7497, ptr %t7498
  store i64 8, ptr %t7499
  %r7500 = load i64, ptr %t7498
  %r7501 = load i64, ptr %t7499
  %r7502 = call i64 @rt_wadd(i64 %r7500, i64 %r7501, i64 7)
  store i64 %r7502, ptr %t7503
  %r7504 = load i64, ptr %t7503
  %r7505 = load i64, ptr %t7455
  store i64 %r7505, ptr %t7506
  %r7507 = load i64, ptr %t7506
  %r7508 = call i64 @rt_poke(i64 %r7504,i64 %r7507)
  store i64 %r7508, ptr %t7509
  store i64 0, ptr %t7439
  br label %L7442
L7442:
  %r7510 = load i64, ptr %t7272
  store i64 %r7510, ptr %t7511
  %r7512 = load i64, ptr %t7511
  %r7513 = load i64, ptr %t7350
  store i64 %r7513, ptr %t7514
  %r7515 = load i64, ptr %t7514
  %r7516 = load i64, ptr %t7511
  %r7517 = load i64, ptr %t7514
  %r7518 = call i64 @tr_thread_start(i64 %r7516, i64 %r7517)
  store i64 %r7518, ptr %t7519
  %r7520 = load i64, ptr %t7519
  store i64 %r7520, ptr %t7521
  %r7522 = load i64, ptr %t7521
  store i64 %r7522, ptr %t7523
  store i64 0, ptr %t7524
  %r7525 = load i64, ptr %t7523
  %r7526 = load i64, ptr %t7524
  %r7527 = icmp eq i64 %r7525, %r7526
  %r7528 = zext i1 %r7527 to i64
  store i64 %r7528, ptr %t7529
  %r7530 = load i64, ptr %t7529
  %r7531 = icmp ne i64 %r7530, 0
  store i64 zeroinitializer, ptr %t7532
  br i1 %r7531, label %L7533, label %L7535
L7533:
  %r7536 = call i64 @rt_m_prefix()
  store i64 %r7536, ptr %t7537
  %r7538 = call i64 @rt_m_task_start()
  store i64 %r7538, ptr %t7539
  %r7540 = call i64 @rt_task_fail()
  store i64 %r7540, ptr %t7541
  %r7542 = load i64, ptr %t7541
  ret i64 %r7542
L7543:
  store i64 0, ptr %t7532
  br label %L7535
L7535:
  %r7544 = load i64, ptr %t7350
  store i64 %r7544, ptr %t7545
  %r7546 = load i64, ptr %t7545
  %r7547 = load i64, ptr %t7521
  store i64 %r7547, ptr %t7548
  %r7549 = load i64, ptr %t7548
  %r7550 = call i64 @rt_poke(i64 %r7546,i64 %r7549)
  store i64 %r7550, ptr %t7551
  %r7552 = load i64, ptr %t7350
  store i64 %r7552, ptr %t7553
  %r7554 = load i64, ptr %t7553
  ret i64 %r7554
}
define i64 @rt_task_join(i64 %a149) {
entry:
  %t7555 = alloca i64
  %t7557 = alloca i64
  %t7560 = alloca i64
  %t7564 = alloca i64
  %t7566 = alloca i64
  %t7568 = alloca i64
  %t7569 = alloca i64
  %t7574 = alloca i64
  %t7582 = alloca i64
  %t7584 = alloca i64
  %t7586 = alloca i64
  %t7577 = alloca i64
  %t7590 = alloca i64
  %t7591 = alloca i64
  %t7595 = alloca i64
  %t7598 = alloca i64
  %t7600 = alloca i64
  %t7602 = alloca i64
  %t7603 = alloca i64
  %t7607 = alloca i64
  %t7610 = alloca i64
  %t7611 = alloca i64
  %t7616 = alloca i64
  %t7624 = alloca i64
  %t7625 = alloca i64
  %t7629 = alloca i64
  %t7632 = alloca i64
  %t7619 = alloca i64
  %t7636 = alloca i64
  %t7640 = alloca i64
  store i64 %a149, ptr %t7555
  %r7556 = load i64, ptr %t7555
  store i64 %r7556, ptr %t7557
  %r7558 = load i64, ptr %t7557
  %r7559 = call i64 @rt_peek(i64 %r7558)
  store i64 %r7559, ptr %t7560
  %r7561 = load i64, ptr %t7560
  %r7562 = load i64, ptr %t7560
  %r7563 = call i64 @tr_thread_join(i64 %r7562)
  store i64 %r7563, ptr %t7564
  %r7565 = load i64, ptr %t7564
  store i64 %r7565, ptr %t7566
  %r7567 = load i64, ptr %t7566
  store i64 %r7567, ptr %t7568
  store i64 0, ptr %t7569
  %r7570 = load i64, ptr %t7568
  %r7571 = load i64, ptr %t7569
  %r7572 = icmp eq i64 %r7570, %r7571
  %r7573 = zext i1 %r7572 to i64
  store i64 %r7573, ptr %t7574
  %r7575 = load i64, ptr %t7574
  %r7576 = icmp ne i64 %r7575, 0
  store i64 zeroinitializer, ptr %t7577
  br i1 %r7576, label %L7578, label %L7580
L7578:
  %r7581 = call i64 @rt_m_prefix()
  store i64 %r7581, ptr %t7582
  %r7583 = call i64 @rt_m_task_join()
  store i64 %r7583, ptr %t7584
  %r7585 = call i64 @rt_task_fail()
  store i64 %r7585, ptr %t7586
  %r7587 = load i64, ptr %t7586
  ret i64 %r7587
L7588:
  store i64 0, ptr %t7577
  br label %L7580
L7580:
  %r7589 = load i64, ptr %t7555
  store i64 %r7589, ptr %t7590
  store i64 16, ptr %t7591
  %r7592 = load i64, ptr %t7590
  %r7593 = load i64, ptr %t7591
  %r7594 = call i64 @rt_wadd(i64 %r7592, i64 %r7593, i64 7)
  store i64 %r7594, ptr %t7595
  %r7596 = load i64, ptr %t7595
  %r7597 = call i64 @rt_peek(i64 %r7596)
  store i64 %r7597, ptr %t7598
  %r7599 = load i64, ptr %t7598
  store i64 %r7599, ptr %t7600
  %r7601 = load i64, ptr %t7555
  store i64 %r7601, ptr %t7602
  store i64 8, ptr %t7603
  %r7604 = load i64, ptr %t7602
  %r7605 = load i64, ptr %t7603
  %r7606 = call i64 @rt_wadd(i64 %r7604, i64 %r7605, i64 7)
  store i64 %r7606, ptr %t7607
  %r7608 = load i64, ptr %t7607
  %r7609 = call i64 @rt_peek(i64 %r7608)
  store i64 %r7609, ptr %t7610
  store i64 0, ptr %t7611
  %r7612 = load i64, ptr %t7610
  %r7613 = load i64, ptr %t7611
  %r7614 = icmp ne i64 %r7612, %r7613
  %r7615 = zext i1 %r7614 to i64
  store i64 %r7615, ptr %t7616
  %r7617 = load i64, ptr %t7616
  %r7618 = icmp ne i64 %r7617, 0
  store i64 zeroinitializer, ptr %t7619
  br i1 %r7618, label %L7620, label %L7622
L7620:
  %r7623 = load i64, ptr %t7555
  store i64 %r7623, ptr %t7624
  store i64 8, ptr %t7625
  %r7626 = load i64, ptr %t7624
  %r7627 = load i64, ptr %t7625
  %r7628 = call i64 @rt_wadd(i64 %r7626, i64 %r7627, i64 7)
  store i64 %r7628, ptr %t7629
  %r7630 = load i64, ptr %t7629
  %r7631 = call i64 @rt_peek(i64 %r7630)
  store i64 %r7631, ptr %t7632
  %r7633 = load i64, ptr %t7632
  %r7634 = load i64, ptr %t7632
  call void @free(i64 %r7634)
  store i64 0, ptr %t7619
  br label %L7622
L7622:
  %r7635 = load i64, ptr %t7555
  store i64 %r7635, ptr %t7636
  %r7637 = load i64, ptr %t7636
  %r7638 = load i64, ptr %t7636
  call void @free(i64 %r7638)
  %r7639 = load i64, ptr %t7600
  store i64 %r7639, ptr %t7640
  %r7641 = load i64, ptr %t7640
  ret i64 %r7641
}
define i64 @rt_task_cancel(i64 %a150) {
entry:
  %t7642 = alloca i64
  %t7644 = alloca i64
  %t7646 = alloca i64
  %t7647 = alloca i64
  %t7651 = alloca i64
  %t7653 = alloca i64
  %t7656 = alloca i64
  %t7658 = alloca i64
  %t7660 = alloca i64
  %t7663 = alloca i64
  %t7664 = alloca i64
  store i64 %a150, ptr %t7642
  %r7643 = call i64 @rt_lock()
  store i64 %r7643, ptr %t7644
  %r7645 = load i64, ptr %t7642
  store i64 %r7645, ptr %t7646
  store i64 24, ptr %t7647
  %r7648 = load i64, ptr %t7646
  %r7649 = load i64, ptr %t7647
  %r7650 = call i64 @rt_wadd(i64 %r7648, i64 %r7649, i64 7)
  store i64 %r7650, ptr %t7651
  %r7652 = load i64, ptr %t7651
  store i64 1, ptr %t7653
  %r7654 = load i64, ptr %t7653
  %r7655 = call i64 @rt_poke(i64 %r7652,i64 %r7654)
  store i64 %r7655, ptr %t7656
  %r7657 = call i64 @rt_unlock()
  store i64 %r7657, ptr %t7658
  %r7659 = load i64, ptr %t7642
  store i64 %r7659, ptr %t7660
  %r7661 = load i64, ptr %t7660
  %r7662 = call i64 @rt_task_join(i64 %r7661)
  store i64 %r7662, ptr %t7663
  store i64 0, ptr %t7664
  %r7665 = load i64, ptr %t7664
  ret i64 %r7665
}
define i64 @rt_task_cancelled() {
entry:
  %t7666 = alloca i64
  %t7669 = alloca i64
  %t7671 = alloca i64
  %t7673 = alloca i64
  %t7674 = alloca i64
  %t7679 = alloca i64
  %t7686 = alloca i64
  %t7682 = alloca i64
  %t7690 = alloca i64
  %t7692 = alloca i64
  %t7693 = alloca i64
  %t7697 = alloca i64
  %t7700 = alloca i64
  %t7702 = alloca i64
  %t7704 = alloca i64
  %t7706 = alloca i64
  %t7707 = alloca i64
  %t7712 = alloca i64
  %t7719 = alloca i64
  %t7715 = alloca i64
  %t7722 = alloca i64
  store i64 14, ptr %t7666
  %r7667 = load i64, ptr %t7666
  %r7668 = call i64 @rt_st(i64 %r7667)
  store i64 %r7668, ptr %t7669
  %r7670 = load i64, ptr %t7669
  store i64 %r7670, ptr %t7671
  %r7672 = load i64, ptr %t7671
  store i64 %r7672, ptr %t7673
  store i64 0, ptr %t7674
  %r7675 = load i64, ptr %t7673
  %r7676 = load i64, ptr %t7674
  %r7677 = icmp eq i64 %r7675, %r7676
  %r7678 = zext i1 %r7677 to i64
  store i64 %r7678, ptr %t7679
  %r7680 = load i64, ptr %t7679
  %r7681 = icmp ne i64 %r7680, 0
  store i64 zeroinitializer, ptr %t7682
  br i1 %r7681, label %L7683, label %L7685
L7683:
  store i64 0, ptr %t7686
  %r7687 = load i64, ptr %t7686
  ret i64 %r7687
L7688:
  store i64 0, ptr %t7682
  br label %L7685
L7685:
  %r7689 = call i64 @rt_lock()
  store i64 %r7689, ptr %t7690
  %r7691 = load i64, ptr %t7671
  store i64 %r7691, ptr %t7692
  store i64 24, ptr %t7693
  %r7694 = load i64, ptr %t7692
  %r7695 = load i64, ptr %t7693
  %r7696 = call i64 @rt_wadd(i64 %r7694, i64 %r7695, i64 7)
  store i64 %r7696, ptr %t7697
  %r7698 = load i64, ptr %t7697
  %r7699 = call i64 @rt_peek(i64 %r7698)
  store i64 %r7699, ptr %t7700
  %r7701 = load i64, ptr %t7700
  store i64 %r7701, ptr %t7702
  %r7703 = call i64 @rt_unlock()
  store i64 %r7703, ptr %t7704
  %r7705 = load i64, ptr %t7702
  store i64 %r7705, ptr %t7706
  store i64 0, ptr %t7707
  %r7708 = load i64, ptr %t7706
  %r7709 = load i64, ptr %t7707
  %r7710 = icmp ne i64 %r7708, %r7709
  %r7711 = zext i1 %r7710 to i64
  store i64 %r7711, ptr %t7712
  %r7713 = load i64, ptr %t7712
  %r7714 = icmp ne i64 %r7713, 0
  store i64 zeroinitializer, ptr %t7715
  br i1 %r7714, label %L7716, label %L7718
L7716:
  store i64 1, ptr %t7719
  %r7720 = load i64, ptr %t7719
  ret i64 %r7720
L7721:
  store i64 0, ptr %t7715
  br label %L7718
L7718:
  store i64 0, ptr %t7722
  %r7723 = load i64, ptr %t7722
  ret i64 %r7723
}
define i64 @rt_task_enter(i64 %a151) {
entry:
  %t7724 = alloca i64
  %t7725 = alloca i64
  %t7728 = alloca i64
  %t7731 = alloca i64
  %t7732 = alloca i64
  store i64 %a151, ptr %t7724
  store i64 14, ptr %t7725
  %r7726 = load i64, ptr %t7725
  %r7727 = load i64, ptr %t7724
  store i64 %r7727, ptr %t7728
  %r7729 = load i64, ptr %t7728
  %r7730 = call i64 @rt_set_st(i64 %r7726,i64 %r7729)
  store i64 %r7730, ptr %t7731
  store i64 0, ptr %t7732
  %r7733 = load i64, ptr %t7732
  ret i64 %r7733
}
define i64 @rt_task_cells(i64 %a152) {
entry:
  %t7734 = alloca i64
  %t7736 = alloca i64
  %t7737 = alloca i64
  %t7741 = alloca i64
  %t7744 = alloca i64
  store i64 %a152, ptr %t7734
  %r7735 = load i64, ptr %t7734
  store i64 %r7735, ptr %t7736
  store i64 8, ptr %t7737
  %r7738 = load i64, ptr %t7736
  %r7739 = load i64, ptr %t7737
  %r7740 = call i64 @rt_wadd(i64 %r7738, i64 %r7739, i64 7)
  store i64 %r7740, ptr %t7741
  %r7742 = load i64, ptr %t7741
  %r7743 = call i64 @rt_peek(i64 %r7742)
  store i64 %r7743, ptr %t7744
  %r7745 = load i64, ptr %t7744
  ret i64 %r7745
}
define i64 @rt_task_leave(i64 %a153,i64 %a154) {
entry:
  %t7746 = alloca i64
  %t7747 = alloca i64
  %t7749 = alloca i64
  %t7750 = alloca i64
  %t7754 = alloca i64
  %t7757 = alloca i64
  %t7760 = alloca i64
  %t7761 = alloca i64
  %t7764 = alloca i64
  %t7765 = alloca i64
  %t7770 = alloca i64
  %t7772 = alloca i64
  %t7777 = alloca i64
  %t7780 = alloca i64
  %t7781 = alloca i64
  %t7786 = alloca i64
  %t7788 = alloca i64
  %t7793 = alloca i64
  %t7796 = alloca i64
  %t7797 = alloca i64
  %t7802 = alloca i64
  %t7805 = alloca i64
  %t7810 = alloca i64
  %t7813 = alloca i64
  %t7814 = alloca i64
  %t7819 = alloca i64
  %t7829 = alloca i64
  %t7830 = alloca i64
  %t7833 = alloca i64
  %t7836 = alloca i64
  %t7838 = alloca i64
  %t7839 = alloca i64
  %t7842 = alloca i64
  %t7845 = alloca i64
  %t7847 = alloca i64
  %t7848 = alloca i64
  %t7851 = alloca i64
  %t7854 = alloca i64
  %t7855 = alloca i64
  %t7858 = alloca i64
  %t7824 = alloca i64
  %t7859 = alloca i64
  %t7862 = alloca i64
  %t7863 = alloca i64
  %t7868 = alloca i64
  %t7875 = alloca i64
  %t7878 = alloca i64
  %t7871 = alloca i64
  %t7881 = alloca i64
  %t7884 = alloca i64
  %t7885 = alloca i64
  %t7890 = alloca i64
  %t7897 = alloca i64
  %t7900 = alloca i64
  %t7893 = alloca i64
  %t7903 = alloca i64
  %t7905 = alloca i64
  %t7908 = alloca i64
  %t7909 = alloca i64
  %t7911 = alloca i64
  %t7914 = alloca i64
  %t7915 = alloca i64
  store i64 %a153, ptr %t7746
  store i64 %a154, ptr %t7747
  %r7748 = load i64, ptr %t7746
  store i64 %r7748, ptr %t7749
  store i64 16, ptr %t7750
  %r7751 = load i64, ptr %t7749
  %r7752 = load i64, ptr %t7750
  %r7753 = call i64 @rt_wadd(i64 %r7751, i64 %r7752, i64 7)
  store i64 %r7753, ptr %t7754
  %r7755 = load i64, ptr %t7754
  %r7756 = load i64, ptr %t7747
  store i64 %r7756, ptr %t7757
  %r7758 = load i64, ptr %t7757
  %r7759 = call i64 @rt_poke(i64 %r7755,i64 %r7758)
  store i64 %r7759, ptr %t7760
  store i64 3, ptr %t7761
  %r7762 = load i64, ptr %t7761
  %r7763 = call i64 @rt_shared(i64 %r7762)
  store i64 %r7763, ptr %t7764
  store i64 0, ptr %t7765
  %r7766 = load i64, ptr %t7764
  %r7767 = load i64, ptr %t7765
  %r7768 = icmp ne i64 %r7766, %r7767
  %r7769 = zext i1 %r7768 to i64
  store i64 %r7769, ptr %t7770
  %r7771 = load i64, ptr %t7770
  store i64 %r7771, ptr %t7772
  %r7773 = load i64, ptr %t7772
  %r7774 = icmp ne i64 %r7773, 0
  br i1 %r7774, label %L7775, label %L7776
L7775:
  store i64 4, ptr %t7777
  %r7778 = load i64, ptr %t7777
  %r7779 = call i64 @rt_st(i64 %r7778)
  store i64 %r7779, ptr %t7780
  store i64 0, ptr %t7781
  %r7782 = load i64, ptr %t7780
  %r7783 = load i64, ptr %t7781
  %r7784 = icmp ne i64 %r7782, %r7783
  %r7785 = zext i1 %r7784 to i64
  store i64 %r7785, ptr %t7786
  %r7787 = load i64, ptr %t7786
  store i64 %r7787, ptr %t7788
  %r7789 = load i64, ptr %t7788
  %r7790 = icmp ne i64 %r7789, 0
  br i1 %r7790, label %L7792, label %L7791
L7791:
  store i64 9, ptr %t7793
  %r7794 = load i64, ptr %t7793
  %r7795 = call i64 @rt_st(i64 %r7794)
  store i64 %r7795, ptr %t7796
  store i64 0, ptr %t7797
  %r7798 = load i64, ptr %t7796
  %r7799 = load i64, ptr %t7797
  %r7800 = icmp ne i64 %r7798, %r7799
  %r7801 = zext i1 %r7800 to i64
  store i64 %r7801, ptr %t7802
  %r7803 = load i64, ptr %t7802
  store i64 %r7803, ptr %t7788
  br label %L7792
L7792:
  %r7804 = load i64, ptr %t7788
  store i64 %r7804, ptr %t7805
  %r7806 = load i64, ptr %t7805
  %r7807 = icmp ne i64 %r7806, 0
  br i1 %r7807, label %L7809, label %L7808
L7808:
  store i64 10, ptr %t7810
  %r7811 = load i64, ptr %t7810
  %r7812 = call i64 @rt_st(i64 %r7811)
  store i64 %r7812, ptr %t7813
  store i64 0, ptr %t7814
  %r7815 = load i64, ptr %t7813
  %r7816 = load i64, ptr %t7814
  %r7817 = icmp ne i64 %r7815, %r7816
  %r7818 = zext i1 %r7817 to i64
  store i64 %r7818, ptr %t7819
  %r7820 = load i64, ptr %t7819
  store i64 %r7820, ptr %t7805
  br label %L7809
L7809:
  %r7821 = load i64, ptr %t7805
  store i64 %r7821, ptr %t7772
  br label %L7776
L7776:
  %r7822 = load i64, ptr %t7772
  %r7823 = icmp ne i64 %r7822, 0
  store i64 zeroinitializer, ptr %t7824
  br i1 %r7823, label %L7825, label %L7827
L7825:
  %r7828 = call i64 @rt_m_task_leak()
  store i64 %r7828, ptr %t7829
  store i64 4, ptr %t7830
  %r7831 = load i64, ptr %t7830
  %r7832 = call i64 @rt_st(i64 %r7831)
  store i64 %r7832, ptr %t7833
  %r7834 = load i64, ptr %t7833
  %r7835 = call i64 @rt_err_int(i64 %r7834)
  store i64 %r7835, ptr %t7836
  %r7837 = call i64 @rt_m_stats_b()
  store i64 %r7837, ptr %t7838
  store i64 9, ptr %t7839
  %r7840 = load i64, ptr %t7839
  %r7841 = call i64 @rt_st(i64 %r7840)
  store i64 %r7841, ptr %t7842
  %r7843 = load i64, ptr %t7842
  %r7844 = call i64 @rt_err_int(i64 %r7843)
  store i64 %r7844, ptr %t7845
  %r7846 = call i64 @rt_m_stats_c()
  store i64 %r7846, ptr %t7847
  store i64 10, ptr %t7848
  %r7849 = load i64, ptr %t7848
  %r7850 = call i64 @rt_st(i64 %r7849)
  store i64 %r7850, ptr %t7851
  %r7852 = load i64, ptr %t7851
  %r7853 = call i64 @rt_err_int(i64 %r7852)
  store i64 %r7853, ptr %t7854
  store i64 10, ptr %t7855
  %r7856 = load i64, ptr %t7855
  %r7857 = call i64 @rt_err(i64 %r7856)
  store i64 %r7857, ptr %t7858
  store i64 0, ptr %t7824
  br label %L7827
L7827:
  store i64 0, ptr %t7859
  %r7860 = load i64, ptr %t7859
  %r7861 = call i64 @rt_st(i64 %r7860)
  store i64 %r7861, ptr %t7862
  store i64 0, ptr %t7863
  %r7864 = load i64, ptr %t7862
  %r7865 = load i64, ptr %t7863
  %r7866 = icmp ne i64 %r7864, %r7865
  %r7867 = zext i1 %r7866 to i64
  store i64 %r7867, ptr %t7868
  %r7869 = load i64, ptr %t7868
  %r7870 = icmp ne i64 %r7869, 0
  store i64 zeroinitializer, ptr %t7871
  br i1 %r7870, label %L7872, label %L7874
L7872:
  store i64 0, ptr %t7875
  %r7876 = load i64, ptr %t7875
  %r7877 = call i64 @rt_st(i64 %r7876)
  store i64 %r7877, ptr %t7878
  %r7879 = load i64, ptr %t7878
  %r7880 = load i64, ptr %t7878
  call void @free(i64 %r7880)
  store i64 0, ptr %t7871
  br label %L7874
L7874:
  store i64 5, ptr %t7881
  %r7882 = load i64, ptr %t7881
  %r7883 = call i64 @rt_st(i64 %r7882)
  store i64 %r7883, ptr %t7884
  store i64 0, ptr %t7885
  %r7886 = load i64, ptr %t7884
  %r7887 = load i64, ptr %t7885
  %r7888 = icmp ne i64 %r7886, %r7887
  %r7889 = zext i1 %r7888 to i64
  store i64 %r7889, ptr %t7890
  %r7891 = load i64, ptr %t7890
  %r7892 = icmp ne i64 %r7891, 0
  store i64 zeroinitializer, ptr %t7893
  br i1 %r7892, label %L7894, label %L7896
L7894:
  store i64 5, ptr %t7897
  %r7898 = load i64, ptr %t7897
  %r7899 = call i64 @rt_st(i64 %r7898)
  store i64 %r7899, ptr %t7900
  %r7901 = load i64, ptr %t7900
  %r7902 = load i64, ptr %t7900
  call void @free(i64 %r7902)
  store i64 0, ptr %t7893
  br label %L7896
L7896:
  store i64 0, ptr %t7903
  %r7904 = load i64, ptr %t7903
  store i64 0, ptr %t7905
  %r7906 = load i64, ptr %t7905
  %r7907 = call i64 @rt_set_st(i64 %r7904,i64 %r7906)
  store i64 %r7907, ptr %t7908
  store i64 5, ptr %t7909
  %r7910 = load i64, ptr %t7909
  store i64 0, ptr %t7911
  %r7912 = load i64, ptr %t7911
  %r7913 = call i64 @rt_set_st(i64 %r7910,i64 %r7912)
  store i64 %r7913, ptr %t7914
  store i64 0, ptr %t7915
  %r7916 = load i64, ptr %t7915
  ret i64 %r7916
}
define i64 @rt_task_emit(i64 %a155,i64 %a156) {
entry:
  %t7917 = alloca i64
  %t7918 = alloca i64
  %t7920 = alloca i64
  %t7921 = alloca i64
  %t7925 = alloca i64
  %t7927 = alloca i64
  %t7929 = alloca i64
  %t7930 = alloca i64
  %t7935 = alloca i64
  %t7943 = alloca i64
  %t7945 = alloca i64
  %t7947 = alloca i64
  %t7938 = alloca i64
  %t7951 = alloca i64
  %t7954 = alloca i64
  %t7957 = alloca i64
  %t7959 = alloca i64
  %t7960 = alloca i64
  %t7964 = alloca i64
  %t7967 = alloca i64
  %t7970 = alloca i64
  %t7972 = alloca i64
  %t7973 = alloca i64
  %t7977 = alloca i64
  %t7979 = alloca i64
  %t7982 = alloca i64
  %t7984 = alloca i64
  %t7985 = alloca i64
  %t7988 = alloca i64
  %t7989 = alloca i64
  %t7994 = alloca i64
  %t8001 = alloca i64
  %t8004 = alloca i64
  %t8007 = alloca i64
  %t8008 = alloca i64
  %t8011 = alloca i64
  %t8012 = alloca i64
  %t8016 = alloca i64
  %t8019 = alloca i64
  %t8022 = alloca i64
  %t7997 = alloca i64
  %t8023 = alloca i64
  %t8026 = alloca i64
  %t8029 = alloca i64
  %t8031 = alloca i64
  %t8032 = alloca i64
  store i64 %a155, ptr %t7917
  store i64 %a156, ptr %t7918
  %r7919 = call i64 @rt_task_ready()
  store i64 %r7919, ptr %t7920
  store i64 24, ptr %t7921
  %r7922 = load i64, ptr %t7921
  %r7923 = load i64, ptr %t7921
  %r7924 = call i64 @malloc(i64 %r7923)
  store i64 %r7924, ptr %t7925
  %r7926 = load i64, ptr %t7925
  store i64 %r7926, ptr %t7927
  %r7928 = load i64, ptr %t7927
  store i64 %r7928, ptr %t7929
  store i64 0, ptr %t7930
  %r7931 = load i64, ptr %t7929
  %r7932 = load i64, ptr %t7930
  %r7933 = icmp eq i64 %r7931, %r7932
  %r7934 = zext i1 %r7933 to i64
  store i64 %r7934, ptr %t7935
  %r7936 = load i64, ptr %t7935
  %r7937 = icmp ne i64 %r7936, 0
  store i64 zeroinitializer, ptr %t7938
  br i1 %r7937, label %L7939, label %L7941
L7939:
  %r7942 = call i64 @rt_m_prefix()
  store i64 %r7942, ptr %t7943
  %r7944 = call i64 @rt_m_sig_alloc()
  store i64 %r7944, ptr %t7945
  %r7946 = call i64 @rt_task_fail()
  store i64 %r7946, ptr %t7947
  %r7948 = load i64, ptr %t7947
  ret i64 %r7948
L7949:
  store i64 0, ptr %t7938
  br label %L7941
L7941:
  %r7950 = load i64, ptr %t7927
  store i64 %r7950, ptr %t7951
  %r7952 = load i64, ptr %t7951
  %r7953 = load i64, ptr %t7917
  store i64 %r7953, ptr %t7954
  %r7955 = load i64, ptr %t7954
  %r7956 = call i64 @rt_poke(i64 %r7952,i64 %r7955)
  store i64 %r7956, ptr %t7957
  %r7958 = load i64, ptr %t7927
  store i64 %r7958, ptr %t7959
  store i64 8, ptr %t7960
  %r7961 = load i64, ptr %t7959
  %r7962 = load i64, ptr %t7960
  %r7963 = call i64 @rt_wadd(i64 %r7961, i64 %r7962, i64 7)
  store i64 %r7963, ptr %t7964
  %r7965 = load i64, ptr %t7964
  %r7966 = load i64, ptr %t7918
  store i64 %r7966, ptr %t7967
  %r7968 = load i64, ptr %t7967
  %r7969 = call i64 @rt_poke(i64 %r7965,i64 %r7968)
  store i64 %r7969, ptr %t7970
  %r7971 = load i64, ptr %t7927
  store i64 %r7971, ptr %t7972
  store i64 16, ptr %t7973
  %r7974 = load i64, ptr %t7972
  %r7975 = load i64, ptr %t7973
  %r7976 = call i64 @rt_wadd(i64 %r7974, i64 %r7975, i64 7)
  store i64 %r7976, ptr %t7977
  %r7978 = load i64, ptr %t7977
  store i64 0, ptr %t7979
  %r7980 = load i64, ptr %t7979
  %r7981 = call i64 @rt_poke(i64 %r7978,i64 %r7980)
  store i64 %r7981, ptr %t7982
  %r7983 = call i64 @rt_lock()
  store i64 %r7983, ptr %t7984
  store i64 1, ptr %t7985
  %r7986 = load i64, ptr %t7985
  %r7987 = call i64 @rt_shared(i64 %r7986)
  store i64 %r7987, ptr %t7988
  store i64 0, ptr %t7989
  %r7990 = load i64, ptr %t7988
  %r7991 = load i64, ptr %t7989
  %r7992 = icmp eq i64 %r7990, %r7991
  %r7993 = zext i1 %r7992 to i64
  store i64 %r7993, ptr %t7994
  %r7995 = load i64, ptr %t7994
  %r7996 = icmp ne i64 %r7995, 0
  store i64 zeroinitializer, ptr %t7997
  br i1 %r7996, label %L7998, label %L7999
L7998:
  store i64 0, ptr %t8001
  %r8002 = load i64, ptr %t8001
  %r8003 = load i64, ptr %t7927
  store i64 %r8003, ptr %t8004
  %r8005 = load i64, ptr %t8004
  %r8006 = call i64 @rt_set_shared(i64 %r8002,i64 %r8005)
  store i64 %r8006, ptr %t8007
  store i64 0, ptr %t7997
  br label %L8000
L7999:
  store i64 1, ptr %t8008
  %r8009 = load i64, ptr %t8008
  %r8010 = call i64 @rt_shared(i64 %r8009)
  store i64 %r8010, ptr %t8011
  store i64 16, ptr %t8012
  %r8013 = load i64, ptr %t8011
  %r8014 = load i64, ptr %t8012
  %r8015 = call i64 @rt_wadd(i64 %r8013, i64 %r8014, i64 7)
  store i64 %r8015, ptr %t8016
  %r8017 = load i64, ptr %t8016
  %r8018 = load i64, ptr %t7927
  store i64 %r8018, ptr %t8019
  %r8020 = load i64, ptr %t8019
  %r8021 = call i64 @rt_poke(i64 %r8017,i64 %r8020)
  store i64 %r8021, ptr %t8022
  store i64 0, ptr %t7997
  br label %L8000
L8000:
  store i64 1, ptr %t8023
  %r8024 = load i64, ptr %t8023
  %r8025 = load i64, ptr %t7927
  store i64 %r8025, ptr %t8026
  %r8027 = load i64, ptr %t8026
  %r8028 = call i64 @rt_set_shared(i64 %r8024,i64 %r8027)
  store i64 %r8028, ptr %t8029
  call void @tr_wake()
  %r8030 = call i64 @rt_unlock()
  store i64 %r8030, ptr %t8031
  store i64 0, ptr %t8032
  %r8033 = load i64, ptr %t8032
  ret i64 %r8033
}
define i64 @rt_task_listen(i64 %a157) {
entry:
  %t8034 = alloca i64
  %t8036 = alloca i64
  %t8038 = alloca i64
  %t8041 = alloca i64
  %t8043 = alloca i64
  %t8044 = alloca i64
  %t8047 = alloca i64
  %t8049 = alloca i64
  %t8054 = alloca i64
  %t8055 = alloca i64
  %t8060 = alloca i64
  %t8064 = alloca i64
  %t8067 = alloca i64
  %t8069 = alloca i64
  %t8074 = alloca i64
  %t8082 = alloca i64
  %t8083 = alloca i64
  %t8088 = alloca i64
  %t8095 = alloca i64
  %t8098 = alloca i64
  %t8099 = alloca i64
  %t8103 = alloca i64
  %t8106 = alloca i64
  %t8109 = alloca i64
  %t8111 = alloca i64
  %t8112 = alloca i64
  %t8116 = alloca i64
  %t8119 = alloca i64
  %t8120 = alloca i64
  %t8124 = alloca i64
  %t8127 = alloca i64
  %t8130 = alloca i64
  %t8091 = alloca i64
  %t8131 = alloca i64
  %t8134 = alloca i64
  %t8136 = alloca i64
  %t8141 = alloca i64
  %t8148 = alloca i64
  %t8151 = alloca i64
  %t8154 = alloca i64
  %t8144 = alloca i64
  %t8156 = alloca i64
  %t8157 = alloca i64
  %t8161 = alloca i64
  %t8164 = alloca i64
  %t8166 = alloca i64
  %t8168 = alloca i64
  %t8172 = alloca i64
  %t8174 = alloca i64
  %t8077 = alloca i64
  %t8178 = alloca i64
  %t8181 = alloca i64
  %t8182 = alloca i64
  %t8186 = alloca i64
  %t8189 = alloca i64
  %t8192 = alloca i64
  %t8194 = alloca i64
  %t8196 = alloca i64
  %t8197 = alloca i64
  %t8202 = alloca i64
  %t8210 = alloca i64
  %t8212 = alloca i64
  %t8214 = alloca i64
  %t8216 = alloca i64
  %t8205 = alloca i64
  store i64 %a157, ptr %t8034
  %r8035 = call i64 @rt_task_ready()
  store i64 %r8035, ptr %t8036
  %r8037 = call i64 @rt_lock()
  store i64 %r8037, ptr %t8038
  br label %L8039
L8039:
  store i64 0, ptr %t8041
  %r8042 = load i64, ptr %t8041
  store i64 %r8042, ptr %t8043
  store i64 0, ptr %t8044
  %r8045 = load i64, ptr %t8044
  %r8046 = call i64 @rt_shared(i64 %r8045)
  store i64 %r8046, ptr %t8047
  %r8048 = load i64, ptr %t8047
  store i64 %r8048, ptr %t8049
  br label %L8050
L8050:
  %r8053 = load i64, ptr %t8049
  store i64 %r8053, ptr %t8054
  store i64 0, ptr %t8055
  %r8056 = load i64, ptr %t8054
  %r8057 = load i64, ptr %t8055
  %r8058 = icmp ne i64 %r8056, %r8057
  %r8059 = zext i1 %r8058 to i64
  store i64 %r8059, ptr %t8060
  %r8061 = load i64, ptr %t8060
  %r8062 = icmp ne i64 %r8061, 0
  br i1 %r8062, label %L8051, label %L8052
L8051:
  %r8063 = load i64, ptr %t8049
  store i64 %r8063, ptr %t8064
  %r8065 = load i64, ptr %t8064
  %r8066 = call i64 @rt_peek(i64 %r8065)
  store i64 %r8066, ptr %t8067
  %r8068 = load i64, ptr %t8034
  store i64 %r8068, ptr %t8069
  %r8070 = load i64, ptr %t8067
  %r8071 = load i64, ptr %t8069
  %r8072 = icmp eq i64 %r8070, %r8071
  %r8073 = zext i1 %r8072 to i64
  store i64 %r8073, ptr %t8074
  %r8075 = load i64, ptr %t8074
  %r8076 = icmp ne i64 %r8075, 0
  store i64 zeroinitializer, ptr %t8077
  br i1 %r8076, label %L8078, label %L8080
L8078:
  %r8081 = load i64, ptr %t8043
  store i64 %r8081, ptr %t8082
  store i64 0, ptr %t8083
  %r8084 = load i64, ptr %t8082
  %r8085 = load i64, ptr %t8083
  %r8086 = icmp eq i64 %r8084, %r8085
  %r8087 = zext i1 %r8086 to i64
  store i64 %r8087, ptr %t8088
  %r8089 = load i64, ptr %t8088
  %r8090 = icmp ne i64 %r8089, 0
  store i64 zeroinitializer, ptr %t8091
  br i1 %r8090, label %L8092, label %L8093
L8092:
  store i64 0, ptr %t8095
  %r8096 = load i64, ptr %t8095
  %r8097 = load i64, ptr %t8049
  store i64 %r8097, ptr %t8098
  store i64 16, ptr %t8099
  %r8100 = load i64, ptr %t8098
  %r8101 = load i64, ptr %t8099
  %r8102 = call i64 @rt_wadd(i64 %r8100, i64 %r8101, i64 7)
  store i64 %r8102, ptr %t8103
  %r8104 = load i64, ptr %t8103
  %r8105 = call i64 @rt_peek(i64 %r8104)
  store i64 %r8105, ptr %t8106
  %r8107 = load i64, ptr %t8106
  %r8108 = call i64 @rt_set_shared(i64 %r8096,i64 %r8107)
  store i64 %r8108, ptr %t8109
  store i64 0, ptr %t8091
  br label %L8094
L8093:
  %r8110 = load i64, ptr %t8043
  store i64 %r8110, ptr %t8111
  store i64 16, ptr %t8112
  %r8113 = load i64, ptr %t8111
  %r8114 = load i64, ptr %t8112
  %r8115 = call i64 @rt_wadd(i64 %r8113, i64 %r8114, i64 7)
  store i64 %r8115, ptr %t8116
  %r8117 = load i64, ptr %t8116
  %r8118 = load i64, ptr %t8049
  store i64 %r8118, ptr %t8119
  store i64 16, ptr %t8120
  %r8121 = load i64, ptr %t8119
  %r8122 = load i64, ptr %t8120
  %r8123 = call i64 @rt_wadd(i64 %r8121, i64 %r8122, i64 7)
  store i64 %r8123, ptr %t8124
  %r8125 = load i64, ptr %t8124
  %r8126 = call i64 @rt_peek(i64 %r8125)
  store i64 %r8126, ptr %t8127
  %r8128 = load i64, ptr %t8127
  %r8129 = call i64 @rt_poke(i64 %r8117,i64 %r8128)
  store i64 %r8129, ptr %t8130
  store i64 0, ptr %t8091
  br label %L8094
L8094:
  store i64 1, ptr %t8131
  %r8132 = load i64, ptr %t8131
  %r8133 = call i64 @rt_shared(i64 %r8132)
  store i64 %r8133, ptr %t8134
  %r8135 = load i64, ptr %t8049
  store i64 %r8135, ptr %t8136
  %r8137 = load i64, ptr %t8134
  %r8138 = load i64, ptr %t8136
  %r8139 = icmp eq i64 %r8137, %r8138
  %r8140 = zext i1 %r8139 to i64
  store i64 %r8140, ptr %t8141
  %r8142 = load i64, ptr %t8141
  %r8143 = icmp ne i64 %r8142, 0
  store i64 zeroinitializer, ptr %t8144
  br i1 %r8143, label %L8145, label %L8147
L8145:
  store i64 1, ptr %t8148
  %r8149 = load i64, ptr %t8148
  %r8150 = load i64, ptr %t8043
  store i64 %r8150, ptr %t8151
  %r8152 = load i64, ptr %t8151
  %r8153 = call i64 @rt_set_shared(i64 %r8149,i64 %r8152)
  store i64 %r8153, ptr %t8154
  store i64 0, ptr %t8144
  br label %L8147
L8147:
  %r8155 = load i64, ptr %t8049
  store i64 %r8155, ptr %t8156
  store i64 8, ptr %t8157
  %r8158 = load i64, ptr %t8156
  %r8159 = load i64, ptr %t8157
  %r8160 = call i64 @rt_wadd(i64 %r8158, i64 %r8159, i64 7)
  store i64 %r8160, ptr %t8161
  %r8162 = load i64, ptr %t8161
  %r8163 = call i64 @rt_peek(i64 %r8162)
  store i64 %r8163, ptr %t8164
  %r8165 = load i64, ptr %t8164
  store i64 %r8165, ptr %t8166
  %r8167 = load i64, ptr %t8049
  store i64 %r8167, ptr %t8168
  %r8169 = load i64, ptr %t8168
  %r8170 = load i64, ptr %t8168
  call void @free(i64 %r8170)
  %r8171 = call i64 @rt_unlock()
  store i64 %r8171, ptr %t8172
  %r8173 = load i64, ptr %t8166
  store i64 %r8173, ptr %t8174
  %r8175 = load i64, ptr %t8174
  ret i64 %r8175
L8176:
  store i64 0, ptr %t8077
  br label %L8080
L8080:
  %r8177 = load i64, ptr %t8049
  store i64 %r8177, ptr %t8178
  %r8179 = load i64, ptr %t8178
  store i64 %r8179, ptr %t8043
  %r8180 = load i64, ptr %t8049
  store i64 %r8180, ptr %t8181
  store i64 16, ptr %t8182
  %r8183 = load i64, ptr %t8181
  %r8184 = load i64, ptr %t8182
  %r8185 = call i64 @rt_wadd(i64 %r8183, i64 %r8184, i64 7)
  store i64 %r8185, ptr %t8186
  %r8187 = load i64, ptr %t8186
  %r8188 = call i64 @rt_peek(i64 %r8187)
  store i64 %r8188, ptr %t8189
  %r8190 = load i64, ptr %t8189
  store i64 %r8190, ptr %t8049
  br label %L8050
L8052:
  %r8191 = call i64 @tr_wait()
  store i64 %r8191, ptr %t8192
  %r8193 = load i64, ptr %t8192
  store i64 %r8193, ptr %t8194
  %r8195 = load i64, ptr %t8194
  store i64 %r8195, ptr %t8196
  store i64 0, ptr %t8197
  %r8198 = load i64, ptr %t8196
  %r8199 = load i64, ptr %t8197
  %r8200 = icmp eq i64 %r8198, %r8199
  %r8201 = zext i1 %r8200 to i64
  store i64 %r8201, ptr %t8202
  %r8203 = load i64, ptr %t8202
  %r8204 = icmp ne i64 %r8203, 0
  store i64 zeroinitializer, ptr %t8205
  br i1 %r8204, label %L8206, label %L8208
L8206:
  %r8209 = call i64 @rt_unlock()
  store i64 %r8209, ptr %t8210
  %r8211 = call i64 @rt_m_prefix()
  store i64 %r8211, ptr %t8212
  %r8213 = call i64 @rt_m_sig_wait()
  store i64 %r8213, ptr %t8214
  %r8215 = call i64 @rt_task_fail()
  store i64 %r8215, ptr %t8216
  %r8217 = load i64, ptr %t8216
  ret i64 %r8217
L8218:
  store i64 0, ptr %t8205
  br label %L8208
L8208:
  br label %L8039
L8040:
  ret i64 0
}
@train_zero = private constant [1 x i64] zeroinitializer

