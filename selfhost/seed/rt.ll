declare i64 @rt_wadd(i64, i64, i64)
declare i64 @rt_wsub(i64, i64, i64)
declare i64 @rt_wmul(i64, i64, i64)
declare i64 @rt_wquotient(i64, i64, i64)
declare i64 @rt_wremainder(i64, i64, i64)
declare i64 @rt_wless(i64, i64, i64)
declare i64 @rt_wless_eq(i64, i64, i64)
declare i64 @rt_wconvert(i64, i64, i64)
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
declare i64 @malloc(i64)
declare i64 @realloc(i64, i64)
declare void @free(i64)
declare i64 @memcpy(i64, i64, i64)
declare i32 @memcmp(i64, i64, i64)
declare i32 @putchar(i32)
declare void @exit(i32)
define i64 @rt_peek8(i64 %a27) {
entry:
  %t103 = alloca i64
  %t105 = alloca i64
  %t109 = alloca i64
  store i64 %a27, ptr %t103
  %r104 = load i64, ptr %t103
  store i64 %r104, ptr %t105
  %r106 = load i64, ptr %t105
  %r107 = load i64, ptr %t105
  %r108 = call i64 @tr_peek8(i64 %r107)
  store i64 %r108, ptr %t109
  %r110 = load i64, ptr %t109
  ret i64 %r110
}
define i64 @rt_poke8(i64 %a28,i64 %a29) {
entry:
  %t111 = alloca i64
  %t112 = alloca i64
  %t114 = alloca i64
  %t117 = alloca i64
  store i64 %a28, ptr %t111
  store i64 %a29, ptr %t112
  %r113 = load i64, ptr %t111
  store i64 %r113, ptr %t114
  %r115 = load i64, ptr %t114
  %r116 = load i64, ptr %t112
  store i64 %r116, ptr %t117
  %r118 = load i64, ptr %t117
  %r119 = load i64, ptr %t114
  %r120 = load i64, ptr %t117
  call void @tr_poke8(i64 %r119, i64 %r120)
  ret i64 0
}
define i64 @rt_peek(i64 %a30) {
entry:
  %t121 = alloca i64
  %t123 = alloca i64
  %t127 = alloca i64
  store i64 %a30, ptr %t121
  %r122 = load i64, ptr %t121
  store i64 %r122, ptr %t123
  %r124 = load i64, ptr %t123
  %r125 = load i64, ptr %t123
  %r126 = call i64 @tr_peek64(i64 %r125)
  store i64 %r126, ptr %t127
  %r128 = load i64, ptr %t127
  ret i64 %r128
}
define i64 @rt_poke(i64 %a31,i64 %a32) {
entry:
  %t129 = alloca i64
  %t130 = alloca i64
  %t132 = alloca i64
  %t135 = alloca i64
  store i64 %a31, ptr %t129
  store i64 %a32, ptr %t130
  %r131 = load i64, ptr %t129
  store i64 %r131, ptr %t132
  %r133 = load i64, ptr %t132
  %r134 = load i64, ptr %t130
  store i64 %r134, ptr %t135
  %r136 = load i64, ptr %t135
  %r137 = load i64, ptr %t132
  %r138 = load i64, ptr %t135
  call void @tr_poke64(i64 %r137, i64 %r138)
  ret i64 0
}
define i64 @rt_err(i64 %a33) {
entry:
  %t139 = alloca i64
  %t141 = alloca i64
  store i64 %a33, ptr %t139
  %r140 = load i64, ptr %t139
  store i64 %r140, ptr %t141
  %r142 = load i64, ptr %t141
  %r143 = load i64, ptr %t141
  call void @tr_err(i64 %r143)
  ret i64 0
}
define i64 @rt_quit(i64 %a34) {
entry:
  %t144 = alloca i64
  %t146 = alloca i64
  store i64 %a34, ptr %t144
  %r145 = load i64, ptr %t144
  store i64 %r145, ptr %t146
  %r147 = load i64, ptr %t146
  %r148 = load i64, ptr %t146
  %r149 = trunc i64 %r148 to i32
  call void @exit(i32 %r149)
  ret i64 0
}
define i64 @rt_out(i64 %a35) {
entry:
  %t150 = alloca i64
  %t152 = alloca i64
  %t155 = alloca i64
  %t161 = alloca i64
  %t163 = alloca i64
  %t165 = alloca i64
  %t166 = alloca i64
  %t171 = alloca i64
  %t178 = alloca i64
  %t181 = alloca i64
  %t174 = alloca i64
  store i64 %a35, ptr %t150
  %r151 = load i64, ptr %t150
  store i64 %r151, ptr %t152
  %r153 = load i64, ptr %t152
  %r154 = call i64 @rt_wconvert(i64 %r153, i64 7, i64 6)
  store i64 %r154, ptr %t155
  %r156 = load i64, ptr %t155
  %r157 = load i64, ptr %t155
  %r158 = trunc i64 %r157 to i32
  %r159 = call i32 @putchar(i32 %r158)
  %r160 = sext i32 %r159 to i64
  store i64 %r160, ptr %t161
  %r162 = load i64, ptr %t161
  store i64 %r162, ptr %t163
  %r164 = load i64, ptr %t163
  store i64 %r164, ptr %t165
  store i64 0, ptr %t166
  %r167 = load i64, ptr %t165
  %r168 = load i64, ptr %t166
  %r169 = icmp slt i64 %r167, %r168
  %r170 = zext i1 %r169 to i64
  store i64 %r170, ptr %t171
  %r172 = load i64, ptr %t171
  %r173 = icmp ne i64 %r172, 0
  store i64 zeroinitializer, ptr %t174
  br i1 %r173, label %L175, label %L177
L175:
  store i64 102, ptr %t178
  %r179 = load i64, ptr %t178
  %r180 = call i64 @rt_quit(i64 %r179)
  store i64 %r180, ptr %t181
  store i64 0, ptr %t174
  br label %L177
L177:
  %r182 = load i64, ptr %t174
  ret i64 %r182
}
define i64 @rt_st(i64 %a36) {
entry:
  %t183 = alloca i64
  %t185 = alloca i64
  %t187 = alloca i64
  %t189 = alloca i64
  %t191 = alloca i64
  %t192 = alloca i64
  %t196 = alloca i64
  %t200 = alloca i64
  %t203 = alloca i64
  store i64 %a36, ptr %t183
  %r184 = call i64 @tr_state()
  store i64 %r184, ptr %t185
  %r186 = load i64, ptr %t185
  store i64 %r186, ptr %t187
  %r188 = load i64, ptr %t187
  store i64 %r188, ptr %t189
  %r190 = load i64, ptr %t183
  store i64 %r190, ptr %t191
  store i64 8, ptr %t192
  %r193 = load i64, ptr %t191
  %r194 = load i64, ptr %t192
  %r195 = call i64 @rt_wmul(i64 %r193, i64 %r194, i64 7)
  store i64 %r195, ptr %t196
  %r197 = load i64, ptr %t189
  %r198 = load i64, ptr %t196
  %r199 = call i64 @rt_wadd(i64 %r197, i64 %r198, i64 7)
  store i64 %r199, ptr %t200
  %r201 = load i64, ptr %t200
  %r202 = call i64 @rt_peek(i64 %r201)
  store i64 %r202, ptr %t203
  %r204 = load i64, ptr %t203
  ret i64 %r204
}
define i64 @rt_set_st(i64 %a37,i64 %a38) {
entry:
  %t205 = alloca i64
  %t206 = alloca i64
  %t208 = alloca i64
  %t210 = alloca i64
  %t212 = alloca i64
  %t214 = alloca i64
  %t215 = alloca i64
  %t219 = alloca i64
  %t223 = alloca i64
  %t226 = alloca i64
  %t229 = alloca i64
  store i64 %a37, ptr %t205
  store i64 %a38, ptr %t206
  %r207 = call i64 @tr_state()
  store i64 %r207, ptr %t208
  %r209 = load i64, ptr %t208
  store i64 %r209, ptr %t210
  %r211 = load i64, ptr %t210
  store i64 %r211, ptr %t212
  %r213 = load i64, ptr %t205
  store i64 %r213, ptr %t214
  store i64 8, ptr %t215
  %r216 = load i64, ptr %t214
  %r217 = load i64, ptr %t215
  %r218 = call i64 @rt_wmul(i64 %r216, i64 %r217, i64 7)
  store i64 %r218, ptr %t219
  %r220 = load i64, ptr %t212
  %r221 = load i64, ptr %t219
  %r222 = call i64 @rt_wadd(i64 %r220, i64 %r221, i64 7)
  store i64 %r222, ptr %t223
  %r224 = load i64, ptr %t223
  %r225 = load i64, ptr %t206
  store i64 %r225, ptr %t226
  %r227 = load i64, ptr %t226
  %r228 = call i64 @rt_poke(i64 %r224,i64 %r227)
  store i64 %r228, ptr %t229
  ret i64 0
}
define i64 @rt_m_alloc() {
entry:
  %t230 = alloca i64
  %t233 = alloca i64
  %t234 = alloca i64
  %t237 = alloca i64
  %t238 = alloca i64
  %t241 = alloca i64
  %t242 = alloca i64
  %t245 = alloca i64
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
  store i64 97, ptr %t230
  %r231 = load i64, ptr %t230
  %r232 = call i64 @rt_err(i64 %r231)
  store i64 %r232, ptr %t233
  store i64 108, ptr %t234
  %r235 = load i64, ptr %t234
  %r236 = call i64 @rt_err(i64 %r235)
  store i64 %r236, ptr %t237
  store i64 108, ptr %t238
  %r239 = load i64, ptr %t238
  %r240 = call i64 @rt_err(i64 %r239)
  store i64 %r240, ptr %t241
  store i64 111, ptr %t242
  %r243 = load i64, ptr %t242
  %r244 = call i64 @rt_err(i64 %r243)
  store i64 %r244, ptr %t245
  store i64 99, ptr %t246
  %r247 = load i64, ptr %t246
  %r248 = call i64 @rt_err(i64 %r247)
  store i64 %r248, ptr %t249
  store i64 97, ptr %t250
  %r251 = load i64, ptr %t250
  %r252 = call i64 @rt_err(i64 %r251)
  store i64 %r252, ptr %t253
  store i64 116, ptr %t254
  %r255 = load i64, ptr %t254
  %r256 = call i64 @rt_err(i64 %r255)
  store i64 %r256, ptr %t257
  store i64 105, ptr %t258
  %r259 = load i64, ptr %t258
  %r260 = call i64 @rt_err(i64 %r259)
  store i64 %r260, ptr %t261
  store i64 111, ptr %t262
  %r263 = load i64, ptr %t262
  %r264 = call i64 @rt_err(i64 %r263)
  store i64 %r264, ptr %t265
  store i64 110, ptr %t266
  %r267 = load i64, ptr %t266
  %r268 = call i64 @rt_err(i64 %r267)
  store i64 %r268, ptr %t269
  store i64 32, ptr %t270
  %r271 = load i64, ptr %t270
  %r272 = call i64 @rt_err(i64 %r271)
  store i64 %r272, ptr %t273
  store i64 102, ptr %t274
  %r275 = load i64, ptr %t274
  %r276 = call i64 @rt_err(i64 %r275)
  store i64 %r276, ptr %t277
  store i64 97, ptr %t278
  %r279 = load i64, ptr %t278
  %r280 = call i64 @rt_err(i64 %r279)
  store i64 %r280, ptr %t281
  store i64 105, ptr %t282
  %r283 = load i64, ptr %t282
  %r284 = call i64 @rt_err(i64 %r283)
  store i64 %r284, ptr %t285
  store i64 108, ptr %t286
  %r287 = load i64, ptr %t286
  %r288 = call i64 @rt_err(i64 %r287)
  store i64 %r288, ptr %t289
  store i64 101, ptr %t290
  %r291 = load i64, ptr %t290
  %r292 = call i64 @rt_err(i64 %r291)
  store i64 %r292, ptr %t293
  store i64 100, ptr %t294
  %r295 = load i64, ptr %t294
  %r296 = call i64 @rt_err(i64 %r295)
  store i64 %r296, ptr %t297
  ret i64 0
}
define i64 @rt_m_str_range() {
entry:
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
  store i64 115, ptr %t298
  %r299 = load i64, ptr %t298
  %r300 = call i64 @rt_err(i64 %r299)
  store i64 %r300, ptr %t301
  store i64 116, ptr %t302
  %r303 = load i64, ptr %t302
  %r304 = call i64 @rt_err(i64 %r303)
  store i64 %r304, ptr %t305
  store i64 114, ptr %t306
  %r307 = load i64, ptr %t306
  %r308 = call i64 @rt_err(i64 %r307)
  store i64 %r308, ptr %t309
  store i64 105, ptr %t310
  %r311 = load i64, ptr %t310
  %r312 = call i64 @rt_err(i64 %r311)
  store i64 %r312, ptr %t313
  store i64 110, ptr %t314
  %r315 = load i64, ptr %t314
  %r316 = call i64 @rt_err(i64 %r315)
  store i64 %r316, ptr %t317
  store i64 103, ptr %t318
  %r319 = load i64, ptr %t318
  %r320 = call i64 @rt_err(i64 %r319)
  store i64 %r320, ptr %t321
  store i64 32, ptr %t322
  %r323 = load i64, ptr %t322
  %r324 = call i64 @rt_err(i64 %r323)
  store i64 %r324, ptr %t325
  store i64 104, ptr %t326
  %r327 = load i64, ptr %t326
  %r328 = call i64 @rt_err(i64 %r327)
  store i64 %r328, ptr %t329
  store i64 97, ptr %t330
  %r331 = load i64, ptr %t330
  %r332 = call i64 @rt_err(i64 %r331)
  store i64 %r332, ptr %t333
  store i64 110, ptr %t334
  %r335 = load i64, ptr %t334
  %r336 = call i64 @rt_err(i64 %r335)
  store i64 %r336, ptr %t337
  store i64 100, ptr %t338
  %r339 = load i64, ptr %t338
  %r340 = call i64 @rt_err(i64 %r339)
  store i64 %r340, ptr %t341
  store i64 108, ptr %t342
  %r343 = load i64, ptr %t342
  %r344 = call i64 @rt_err(i64 %r343)
  store i64 %r344, ptr %t345
  store i64 101, ptr %t346
  %r347 = load i64, ptr %t346
  %r348 = call i64 @rt_err(i64 %r347)
  store i64 %r348, ptr %t349
  store i64 32, ptr %t350
  %r351 = load i64, ptr %t350
  %r352 = call i64 @rt_err(i64 %r351)
  store i64 %r352, ptr %t353
  store i64 111, ptr %t354
  %r355 = load i64, ptr %t354
  %r356 = call i64 @rt_err(i64 %r355)
  store i64 %r356, ptr %t357
  store i64 117, ptr %t358
  %r359 = load i64, ptr %t358
  %r360 = call i64 @rt_err(i64 %r359)
  store i64 %r360, ptr %t361
  store i64 116, ptr %t362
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
  store i64 102, ptr %t374
  %r375 = load i64, ptr %t374
  %r376 = call i64 @rt_err(i64 %r375)
  store i64 %r376, ptr %t377
  store i64 32, ptr %t378
  %r379 = load i64, ptr %t378
  %r380 = call i64 @rt_err(i64 %r379)
  store i64 %r380, ptr %t381
  store i64 114, ptr %t382
  %r383 = load i64, ptr %t382
  %r384 = call i64 @rt_err(i64 %r383)
  store i64 %r384, ptr %t385
  store i64 97, ptr %t386
  %r387 = load i64, ptr %t386
  %r388 = call i64 @rt_err(i64 %r387)
  store i64 %r388, ptr %t389
  store i64 110, ptr %t390
  %r391 = load i64, ptr %t390
  %r392 = call i64 @rt_err(i64 %r391)
  store i64 %r392, ptr %t393
  store i64 103, ptr %t394
  %r395 = load i64, ptr %t394
  %r396 = call i64 @rt_err(i64 %r395)
  store i64 %r396, ptr %t397
  store i64 101, ptr %t398
  %r399 = load i64, ptr %t398
  %r400 = call i64 @rt_err(i64 %r399)
  store i64 %r400, ptr %t401
  ret i64 0
}
define i64 @rt_m_str_freed() {
entry:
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
  store i64 117, ptr %t402
  %r403 = load i64, ptr %t402
  %r404 = call i64 @rt_err(i64 %r403)
  store i64 %r404, ptr %t405
  store i64 115, ptr %t406
  %r407 = load i64, ptr %t406
  %r408 = call i64 @rt_err(i64 %r407)
  store i64 %r408, ptr %t409
  store i64 101, ptr %t410
  %r411 = load i64, ptr %t410
  %r412 = call i64 @rt_err(i64 %r411)
  store i64 %r412, ptr %t413
  store i64 32, ptr %t414
  %r415 = load i64, ptr %t414
  %r416 = call i64 @rt_err(i64 %r415)
  store i64 %r416, ptr %t417
  store i64 111, ptr %t418
  %r419 = load i64, ptr %t418
  %r420 = call i64 @rt_err(i64 %r419)
  store i64 %r420, ptr %t421
  store i64 102, ptr %t422
  %r423 = load i64, ptr %t422
  %r424 = call i64 @rt_err(i64 %r423)
  store i64 %r424, ptr %t425
  store i64 32, ptr %t426
  %r427 = load i64, ptr %t426
  %r428 = call i64 @rt_err(i64 %r427)
  store i64 %r428, ptr %t429
  store i64 97, ptr %t430
  %r431 = load i64, ptr %t430
  %r432 = call i64 @rt_err(i64 %r431)
  store i64 %r432, ptr %t433
  store i64 32, ptr %t434
  %r435 = load i64, ptr %t434
  %r436 = call i64 @rt_err(i64 %r435)
  store i64 %r436, ptr %t437
  store i64 102, ptr %t438
  %r439 = load i64, ptr %t438
  %r440 = call i64 @rt_err(i64 %r439)
  store i64 %r440, ptr %t441
  store i64 114, ptr %t442
  %r443 = load i64, ptr %t442
  %r444 = call i64 @rt_err(i64 %r443)
  store i64 %r444, ptr %t445
  store i64 101, ptr %t446
  %r447 = load i64, ptr %t446
  %r448 = call i64 @rt_err(i64 %r447)
  store i64 %r448, ptr %t449
  store i64 101, ptr %t450
  %r451 = load i64, ptr %t450
  %r452 = call i64 @rt_err(i64 %r451)
  store i64 %r452, ptr %t453
  store i64 100, ptr %t454
  %r455 = load i64, ptr %t454
  %r456 = call i64 @rt_err(i64 %r455)
  store i64 %r456, ptr %t457
  store i64 32, ptr %t458
  %r459 = load i64, ptr %t458
  %r460 = call i64 @rt_err(i64 %r459)
  store i64 %r460, ptr %t461
  store i64 83, ptr %t462
  %r463 = load i64, ptr %t462
  %r464 = call i64 @rt_err(i64 %r463)
  store i64 %r464, ptr %t465
  store i64 116, ptr %t466
  %r467 = load i64, ptr %t466
  %r468 = call i64 @rt_err(i64 %r467)
  store i64 %r468, ptr %t469
  store i64 114, ptr %t470
  %r471 = load i64, ptr %t470
  %r472 = call i64 @rt_err(i64 %r471)
  store i64 %r472, ptr %t473
  store i64 105, ptr %t474
  %r475 = load i64, ptr %t474
  %r476 = call i64 @rt_err(i64 %r475)
  store i64 %r476, ptr %t477
  store i64 110, ptr %t478
  %r479 = load i64, ptr %t478
  %r480 = call i64 @rt_err(i64 %r479)
  store i64 %r480, ptr %t481
  store i64 103, ptr %t482
  %r483 = load i64, ptr %t482
  %r484 = call i64 @rt_err(i64 %r483)
  store i64 %r484, ptr %t485
  ret i64 0
}
define i64 @rt_m_vec_range() {
entry:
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
  store i64 118, ptr %t486
  %r487 = load i64, ptr %t486
  %r488 = call i64 @rt_err(i64 %r487)
  store i64 %r488, ptr %t489
  store i64 101, ptr %t490
  %r491 = load i64, ptr %t490
  %r492 = call i64 @rt_err(i64 %r491)
  store i64 %r492, ptr %t493
  store i64 99, ptr %t494
  %r495 = load i64, ptr %t494
  %r496 = call i64 @rt_err(i64 %r495)
  store i64 %r496, ptr %t497
  store i64 32, ptr %t498
  %r499 = load i64, ptr %t498
  %r500 = call i64 @rt_err(i64 %r499)
  store i64 %r500, ptr %t501
  store i64 104, ptr %t502
  %r503 = load i64, ptr %t502
  %r504 = call i64 @rt_err(i64 %r503)
  store i64 %r504, ptr %t505
  store i64 97, ptr %t506
  %r507 = load i64, ptr %t506
  %r508 = call i64 @rt_err(i64 %r507)
  store i64 %r508, ptr %t509
  store i64 110, ptr %t510
  %r511 = load i64, ptr %t510
  %r512 = call i64 @rt_err(i64 %r511)
  store i64 %r512, ptr %t513
  store i64 100, ptr %t514
  %r515 = load i64, ptr %t514
  %r516 = call i64 @rt_err(i64 %r515)
  store i64 %r516, ptr %t517
  store i64 108, ptr %t518
  %r519 = load i64, ptr %t518
  %r520 = call i64 @rt_err(i64 %r519)
  store i64 %r520, ptr %t521
  store i64 101, ptr %t522
  %r523 = load i64, ptr %t522
  %r524 = call i64 @rt_err(i64 %r523)
  store i64 %r524, ptr %t525
  store i64 32, ptr %t526
  %r527 = load i64, ptr %t526
  %r528 = call i64 @rt_err(i64 %r527)
  store i64 %r528, ptr %t529
  store i64 111, ptr %t530
  %r531 = load i64, ptr %t530
  %r532 = call i64 @rt_err(i64 %r531)
  store i64 %r532, ptr %t533
  store i64 117, ptr %t534
  %r535 = load i64, ptr %t534
  %r536 = call i64 @rt_err(i64 %r535)
  store i64 %r536, ptr %t537
  store i64 116, ptr %t538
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
  store i64 102, ptr %t550
  %r551 = load i64, ptr %t550
  %r552 = call i64 @rt_err(i64 %r551)
  store i64 %r552, ptr %t553
  store i64 32, ptr %t554
  %r555 = load i64, ptr %t554
  %r556 = call i64 @rt_err(i64 %r555)
  store i64 %r556, ptr %t557
  store i64 114, ptr %t558
  %r559 = load i64, ptr %t558
  %r560 = call i64 @rt_err(i64 %r559)
  store i64 %r560, ptr %t561
  store i64 97, ptr %t562
  %r563 = load i64, ptr %t562
  %r564 = call i64 @rt_err(i64 %r563)
  store i64 %r564, ptr %t565
  store i64 110, ptr %t566
  %r567 = load i64, ptr %t566
  %r568 = call i64 @rt_err(i64 %r567)
  store i64 %r568, ptr %t569
  store i64 103, ptr %t570
  %r571 = load i64, ptr %t570
  %r572 = call i64 @rt_err(i64 %r571)
  store i64 %r572, ptr %t573
  store i64 101, ptr %t574
  %r575 = load i64, ptr %t574
  %r576 = call i64 @rt_err(i64 %r575)
  store i64 %r576, ptr %t577
  ret i64 0
}
define i64 @rt_m_vec_freed() {
entry:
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
  store i64 117, ptr %t578
  %r579 = load i64, ptr %t578
  %r580 = call i64 @rt_err(i64 %r579)
  store i64 %r580, ptr %t581
  store i64 115, ptr %t582
  %r583 = load i64, ptr %t582
  %r584 = call i64 @rt_err(i64 %r583)
  store i64 %r584, ptr %t585
  store i64 101, ptr %t586
  %r587 = load i64, ptr %t586
  %r588 = call i64 @rt_err(i64 %r587)
  store i64 %r588, ptr %t589
  store i64 32, ptr %t590
  %r591 = load i64, ptr %t590
  %r592 = call i64 @rt_err(i64 %r591)
  store i64 %r592, ptr %t593
  store i64 111, ptr %t594
  %r595 = load i64, ptr %t594
  %r596 = call i64 @rt_err(i64 %r595)
  store i64 %r596, ptr %t597
  store i64 102, ptr %t598
  %r599 = load i64, ptr %t598
  %r600 = call i64 @rt_err(i64 %r599)
  store i64 %r600, ptr %t601
  store i64 32, ptr %t602
  %r603 = load i64, ptr %t602
  %r604 = call i64 @rt_err(i64 %r603)
  store i64 %r604, ptr %t605
  store i64 97, ptr %t606
  %r607 = load i64, ptr %t606
  %r608 = call i64 @rt_err(i64 %r607)
  store i64 %r608, ptr %t609
  store i64 32, ptr %t610
  %r611 = load i64, ptr %t610
  %r612 = call i64 @rt_err(i64 %r611)
  store i64 %r612, ptr %t613
  store i64 102, ptr %t614
  %r615 = load i64, ptr %t614
  %r616 = call i64 @rt_err(i64 %r615)
  store i64 %r616, ptr %t617
  store i64 114, ptr %t618
  %r619 = load i64, ptr %t618
  %r620 = call i64 @rt_err(i64 %r619)
  store i64 %r620, ptr %t621
  store i64 101, ptr %t622
  %r623 = load i64, ptr %t622
  %r624 = call i64 @rt_err(i64 %r623)
  store i64 %r624, ptr %t625
  store i64 101, ptr %t626
  %r627 = load i64, ptr %t626
  %r628 = call i64 @rt_err(i64 %r627)
  store i64 %r628, ptr %t629
  store i64 100, ptr %t630
  %r631 = load i64, ptr %t630
  %r632 = call i64 @rt_err(i64 %r631)
  store i64 %r632, ptr %t633
  store i64 32, ptr %t634
  %r635 = load i64, ptr %t634
  %r636 = call i64 @rt_err(i64 %r635)
  store i64 %r636, ptr %t637
  store i64 86, ptr %t638
  %r639 = load i64, ptr %t638
  %r640 = call i64 @rt_err(i64 %r639)
  store i64 %r640, ptr %t641
  store i64 101, ptr %t642
  %r643 = load i64, ptr %t642
  %r644 = call i64 @rt_err(i64 %r643)
  store i64 %r644, ptr %t645
  store i64 99, ptr %t646
  %r647 = load i64, ptr %t646
  %r648 = call i64 @rt_err(i64 %r647)
  store i64 %r648, ptr %t649
  ret i64 0
}
define i64 @rt_m_drop_hook() {
entry:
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
  store i64 109, ptr %t650
  %r651 = load i64, ptr %t650
  %r652 = call i64 @rt_err(i64 %r651)
  store i64 %r652, ptr %t653
  store i64 105, ptr %t654
  %r655 = load i64, ptr %t654
  %r656 = call i64 @rt_err(i64 %r655)
  store i64 %r656, ptr %t657
  store i64 115, ptr %t658
  %r659 = load i64, ptr %t658
  %r660 = call i64 @rt_err(i64 %r659)
  store i64 %r660, ptr %t661
  store i64 115, ptr %t662
  %r663 = load i64, ptr %t662
  %r664 = call i64 @rt_err(i64 %r663)
  store i64 %r664, ptr %t665
  store i64 105, ptr %t666
  %r667 = load i64, ptr %t666
  %r668 = call i64 @rt_err(i64 %r667)
  store i64 %r668, ptr %t669
  store i64 110, ptr %t670
  %r671 = load i64, ptr %t670
  %r672 = call i64 @rt_err(i64 %r671)
  store i64 %r672, ptr %t673
  store i64 103, ptr %t674
  %r675 = load i64, ptr %t674
  %r676 = call i64 @rt_err(i64 %r675)
  store i64 %r676, ptr %t677
  store i64 32, ptr %t678
  %r679 = load i64, ptr %t678
  %r680 = call i64 @rt_err(i64 %r679)
  store i64 %r680, ptr %t681
  store i64 100, ptr %t682
  %r683 = load i64, ptr %t682
  %r684 = call i64 @rt_err(i64 %r683)
  store i64 %r684, ptr %t685
  store i64 114, ptr %t686
  %r687 = load i64, ptr %t686
  %r688 = call i64 @rt_err(i64 %r687)
  store i64 %r688, ptr %t689
  store i64 111, ptr %t690
  %r691 = load i64, ptr %t690
  %r692 = call i64 @rt_err(i64 %r691)
  store i64 %r692, ptr %t693
  store i64 112, ptr %t694
  %r695 = load i64, ptr %t694
  %r696 = call i64 @rt_err(i64 %r695)
  store i64 %r696, ptr %t697
  store i64 32, ptr %t698
  %r699 = load i64, ptr %t698
  %r700 = call i64 @rt_err(i64 %r699)
  store i64 %r700, ptr %t701
  store i64 104, ptr %t702
  %r703 = load i64, ptr %t702
  %r704 = call i64 @rt_err(i64 %r703)
  store i64 %r704, ptr %t705
  store i64 111, ptr %t706
  %r707 = load i64, ptr %t706
  %r708 = call i64 @rt_err(i64 %r707)
  store i64 %r708, ptr %t709
  store i64 111, ptr %t710
  %r711 = load i64, ptr %t710
  %r712 = call i64 @rt_err(i64 %r711)
  store i64 %r712, ptr %t713
  store i64 107, ptr %t714
  %r715 = load i64, ptr %t714
  %r716 = call i64 @rt_err(i64 %r715)
  store i64 %r716, ptr %t717
  ret i64 0
}
define i64 @rt_m_copy_hook() {
entry:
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
  store i64 109, ptr %t718
  %r719 = load i64, ptr %t718
  %r720 = call i64 @rt_err(i64 %r719)
  store i64 %r720, ptr %t721
  store i64 105, ptr %t722
  %r723 = load i64, ptr %t722
  %r724 = call i64 @rt_err(i64 %r723)
  store i64 %r724, ptr %t725
  store i64 115, ptr %t726
  %r727 = load i64, ptr %t726
  %r728 = call i64 @rt_err(i64 %r727)
  store i64 %r728, ptr %t729
  store i64 115, ptr %t730
  %r731 = load i64, ptr %t730
  %r732 = call i64 @rt_err(i64 %r731)
  store i64 %r732, ptr %t733
  store i64 105, ptr %t734
  %r735 = load i64, ptr %t734
  %r736 = call i64 @rt_err(i64 %r735)
  store i64 %r736, ptr %t737
  store i64 110, ptr %t738
  %r739 = load i64, ptr %t738
  %r740 = call i64 @rt_err(i64 %r739)
  store i64 %r740, ptr %t741
  store i64 103, ptr %t742
  %r743 = load i64, ptr %t742
  %r744 = call i64 @rt_err(i64 %r743)
  store i64 %r744, ptr %t745
  store i64 32, ptr %t746
  %r747 = load i64, ptr %t746
  %r748 = call i64 @rt_err(i64 %r747)
  store i64 %r748, ptr %t749
  store i64 99, ptr %t750
  %r751 = load i64, ptr %t750
  %r752 = call i64 @rt_err(i64 %r751)
  store i64 %r752, ptr %t753
  store i64 111, ptr %t754
  %r755 = load i64, ptr %t754
  %r756 = call i64 @rt_err(i64 %r755)
  store i64 %r756, ptr %t757
  store i64 112, ptr %t758
  %r759 = load i64, ptr %t758
  %r760 = call i64 @rt_err(i64 %r759)
  store i64 %r760, ptr %t761
  store i64 121, ptr %t762
  %r763 = load i64, ptr %t762
  %r764 = call i64 @rt_err(i64 %r763)
  store i64 %r764, ptr %t765
  store i64 32, ptr %t766
  %r767 = load i64, ptr %t766
  %r768 = call i64 @rt_err(i64 %r767)
  store i64 %r768, ptr %t769
  store i64 104, ptr %t770
  %r771 = load i64, ptr %t770
  %r772 = call i64 @rt_err(i64 %r771)
  store i64 %r772, ptr %t773
  store i64 111, ptr %t774
  %r775 = load i64, ptr %t774
  %r776 = call i64 @rt_err(i64 %r775)
  store i64 %r776, ptr %t777
  store i64 111, ptr %t778
  %r779 = load i64, ptr %t778
  %r780 = call i64 @rt_err(i64 %r779)
  store i64 %r780, ptr %t781
  store i64 107, ptr %t782
  %r783 = load i64, ptr %t782
  %r784 = call i64 @rt_err(i64 %r783)
  store i64 %r784, ptr %t785
  ret i64 0
}
define i64 @rt_m_oob() {
entry:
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
  store i64 105, ptr %t786
  %r787 = load i64, ptr %t786
  %r788 = call i64 @rt_err(i64 %r787)
  store i64 %r788, ptr %t789
  store i64 110, ptr %t790
  %r791 = load i64, ptr %t790
  %r792 = call i64 @rt_err(i64 %r791)
  store i64 %r792, ptr %t793
  store i64 100, ptr %t794
  %r795 = load i64, ptr %t794
  %r796 = call i64 @rt_err(i64 %r795)
  store i64 %r796, ptr %t797
  store i64 101, ptr %t798
  %r799 = load i64, ptr %t798
  %r800 = call i64 @rt_err(i64 %r799)
  store i64 %r800, ptr %t801
  store i64 120, ptr %t802
  %r803 = load i64, ptr %t802
  %r804 = call i64 @rt_err(i64 %r803)
  store i64 %r804, ptr %t805
  store i64 32, ptr %t806
  %r807 = load i64, ptr %t806
  %r808 = call i64 @rt_err(i64 %r807)
  store i64 %r808, ptr %t809
  store i64 111, ptr %t810
  %r811 = load i64, ptr %t810
  %r812 = call i64 @rt_err(i64 %r811)
  store i64 %r812, ptr %t813
  store i64 117, ptr %t814
  %r815 = load i64, ptr %t814
  %r816 = call i64 @rt_err(i64 %r815)
  store i64 %r816, ptr %t817
  store i64 116, ptr %t818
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
  store i64 102, ptr %t830
  %r831 = load i64, ptr %t830
  %r832 = call i64 @rt_err(i64 %r831)
  store i64 %r832, ptr %t833
  store i64 32, ptr %t834
  %r835 = load i64, ptr %t834
  %r836 = call i64 @rt_err(i64 %r835)
  store i64 %r836, ptr %t837
  store i64 98, ptr %t838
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
  store i64 110, ptr %t850
  %r851 = load i64, ptr %t850
  %r852 = call i64 @rt_err(i64 %r851)
  store i64 %r852, ptr %t853
  store i64 100, ptr %t854
  %r855 = load i64, ptr %t854
  %r856 = call i64 @rt_err(i64 %r855)
  store i64 %r856, ptr %t857
  store i64 115, ptr %t858
  %r859 = load i64, ptr %t858
  %r860 = call i64 @rt_err(i64 %r859)
  store i64 %r860, ptr %t861
  store i64 58, ptr %t862
  %r863 = load i64, ptr %t862
  %r864 = call i64 @rt_err(i64 %r863)
  store i64 %r864, ptr %t865
  store i64 32, ptr %t866
  %r867 = load i64, ptr %t866
  %r868 = call i64 @rt_err(i64 %r867)
  store i64 %r868, ptr %t869
  store i64 116, ptr %t870
  %r871 = load i64, ptr %t870
  %r872 = call i64 @rt_err(i64 %r871)
  store i64 %r872, ptr %t873
  store i64 104, ptr %t874
  %r875 = load i64, ptr %t874
  %r876 = call i64 @rt_err(i64 %r875)
  store i64 %r876, ptr %t877
  store i64 101, ptr %t878
  %r879 = load i64, ptr %t878
  %r880 = call i64 @rt_err(i64 %r879)
  store i64 %r880, ptr %t881
  store i64 32, ptr %t882
  %r883 = load i64, ptr %t882
  %r884 = call i64 @rt_err(i64 %r883)
  store i64 %r884, ptr %t885
  store i64 108, ptr %t886
  %r887 = load i64, ptr %t886
  %r888 = call i64 @rt_err(i64 %r887)
  store i64 %r888, ptr %t889
  store i64 101, ptr %t890
  %r891 = load i64, ptr %t890
  %r892 = call i64 @rt_err(i64 %r891)
  store i64 %r892, ptr %t893
  store i64 110, ptr %t894
  %r895 = load i64, ptr %t894
  %r896 = call i64 @rt_err(i64 %r895)
  store i64 %r896, ptr %t897
  store i64 103, ptr %t898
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
  store i64 32, ptr %t910
  %r911 = load i64, ptr %t910
  %r912 = call i64 @rt_err(i64 %r911)
  store i64 %r912, ptr %t913
  store i64 105, ptr %t914
  %r915 = load i64, ptr %t914
  %r916 = call i64 @rt_err(i64 %r915)
  store i64 %r916, ptr %t917
  store i64 115, ptr %t918
  %r919 = load i64, ptr %t918
  %r920 = call i64 @rt_err(i64 %r919)
  store i64 %r920, ptr %t921
  store i64 32, ptr %t922
  %r923 = load i64, ptr %t922
  %r924 = call i64 @rt_err(i64 %r923)
  store i64 %r924, ptr %t925
  ret i64 0
}
define i64 @rt_m_vec_index() {
entry:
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
  %t1006 = alloca i64
  %t1009 = alloca i64
  %t1010 = alloca i64
  %t1013 = alloca i64
  store i64 118, ptr %t926
  %r927 = load i64, ptr %t926
  %r928 = call i64 @rt_err(i64 %r927)
  store i64 %r928, ptr %t929
  store i64 101, ptr %t930
  %r931 = load i64, ptr %t930
  %r932 = call i64 @rt_err(i64 %r931)
  store i64 %r932, ptr %t933
  store i64 99, ptr %t934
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
  store i64 110, ptr %t946
  %r947 = load i64, ptr %t946
  %r948 = call i64 @rt_err(i64 %r947)
  store i64 %r948, ptr %t949
  store i64 100, ptr %t950
  %r951 = load i64, ptr %t950
  %r952 = call i64 @rt_err(i64 %r951)
  store i64 %r952, ptr %t953
  store i64 101, ptr %t954
  %r955 = load i64, ptr %t954
  %r956 = call i64 @rt_err(i64 %r955)
  store i64 %r956, ptr %t957
  store i64 120, ptr %t958
  %r959 = load i64, ptr %t958
  %r960 = call i64 @rt_err(i64 %r959)
  store i64 %r960, ptr %t961
  store i64 32, ptr %t962
  %r963 = load i64, ptr %t962
  %r964 = call i64 @rt_err(i64 %r963)
  store i64 %r964, ptr %t965
  store i64 111, ptr %t966
  %r967 = load i64, ptr %t966
  %r968 = call i64 @rt_err(i64 %r967)
  store i64 %r968, ptr %t969
  store i64 117, ptr %t970
  %r971 = load i64, ptr %t970
  %r972 = call i64 @rt_err(i64 %r971)
  store i64 %r972, ptr %t973
  store i64 116, ptr %t974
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
  store i64 102, ptr %t986
  %r987 = load i64, ptr %t986
  %r988 = call i64 @rt_err(i64 %r987)
  store i64 %r988, ptr %t989
  store i64 32, ptr %t990
  %r991 = load i64, ptr %t990
  %r992 = call i64 @rt_err(i64 %r991)
  store i64 %r992, ptr %t993
  store i64 114, ptr %t994
  %r995 = load i64, ptr %t994
  %r996 = call i64 @rt_err(i64 %r995)
  store i64 %r996, ptr %t997
  store i64 97, ptr %t998
  %r999 = load i64, ptr %t998
  %r1000 = call i64 @rt_err(i64 %r999)
  store i64 %r1000, ptr %t1001
  store i64 110, ptr %t1002
  %r1003 = load i64, ptr %t1002
  %r1004 = call i64 @rt_err(i64 %r1003)
  store i64 %r1004, ptr %t1005
  store i64 103, ptr %t1006
  %r1007 = load i64, ptr %t1006
  %r1008 = call i64 @rt_err(i64 %r1007)
  store i64 %r1008, ptr %t1009
  store i64 101, ptr %t1010
  %r1011 = load i64, ptr %t1010
  %r1012 = call i64 @rt_err(i64 %r1011)
  store i64 %r1012, ptr %t1013
  ret i64 0
}
define i64 @rt_m_pop() {
entry:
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
  store i64 112, ptr %t1014
  %r1015 = load i64, ptr %t1014
  %r1016 = call i64 @rt_err(i64 %r1015)
  store i64 %r1016, ptr %t1017
  store i64 111, ptr %t1018
  %r1019 = load i64, ptr %t1018
  %r1020 = call i64 @rt_err(i64 %r1019)
  store i64 %r1020, ptr %t1021
  store i64 112, ptr %t1022
  %r1023 = load i64, ptr %t1022
  %r1024 = call i64 @rt_err(i64 %r1023)
  store i64 %r1024, ptr %t1025
  store i64 32, ptr %t1026
  %r1027 = load i64, ptr %t1026
  %r1028 = call i64 @rt_err(i64 %r1027)
  store i64 %r1028, ptr %t1029
  store i64 102, ptr %t1030
  %r1031 = load i64, ptr %t1030
  %r1032 = call i64 @rt_err(i64 %r1031)
  store i64 %r1032, ptr %t1033
  store i64 114, ptr %t1034
  %r1035 = load i64, ptr %t1034
  %r1036 = call i64 @rt_err(i64 %r1035)
  store i64 %r1036, ptr %t1037
  store i64 111, ptr %t1038
  %r1039 = load i64, ptr %t1038
  %r1040 = call i64 @rt_err(i64 %r1039)
  store i64 %r1040, ptr %t1041
  store i64 109, ptr %t1042
  %r1043 = load i64, ptr %t1042
  %r1044 = call i64 @rt_err(i64 %r1043)
  store i64 %r1044, ptr %t1045
  store i64 32, ptr %t1046
  %r1047 = load i64, ptr %t1046
  %r1048 = call i64 @rt_err(i64 %r1047)
  store i64 %r1048, ptr %t1049
  store i64 101, ptr %t1050
  %r1051 = load i64, ptr %t1050
  %r1052 = call i64 @rt_err(i64 %r1051)
  store i64 %r1052, ptr %t1053
  store i64 109, ptr %t1054
  %r1055 = load i64, ptr %t1054
  %r1056 = call i64 @rt_err(i64 %r1055)
  store i64 %r1056, ptr %t1057
  store i64 112, ptr %t1058
  %r1059 = load i64, ptr %t1058
  %r1060 = call i64 @rt_err(i64 %r1059)
  store i64 %r1060, ptr %t1061
  store i64 116, ptr %t1062
  %r1063 = load i64, ptr %t1062
  %r1064 = call i64 @rt_err(i64 %r1063)
  store i64 %r1064, ptr %t1065
  store i64 121, ptr %t1066
  %r1067 = load i64, ptr %t1066
  %r1068 = call i64 @rt_err(i64 %r1067)
  store i64 %r1068, ptr %t1069
  store i64 32, ptr %t1070
  %r1071 = load i64, ptr %t1070
  %r1072 = call i64 @rt_err(i64 %r1071)
  store i64 %r1072, ptr %t1073
  store i64 118, ptr %t1074
  %r1075 = load i64, ptr %t1074
  %r1076 = call i64 @rt_err(i64 %r1075)
  store i64 %r1076, ptr %t1077
  store i64 101, ptr %t1078
  %r1079 = load i64, ptr %t1078
  %r1080 = call i64 @rt_err(i64 %r1079)
  store i64 %r1080, ptr %t1081
  store i64 99, ptr %t1082
  %r1083 = load i64, ptr %t1082
  %r1084 = call i64 @rt_err(i64 %r1083)
  store i64 %r1084, ptr %t1085
  store i64 116, ptr %t1086
  %r1087 = load i64, ptr %t1086
  %r1088 = call i64 @rt_err(i64 %r1087)
  store i64 %r1088, ptr %t1089
  store i64 111, ptr %t1090
  %r1091 = load i64, ptr %t1090
  %r1092 = call i64 @rt_err(i64 %r1091)
  store i64 %r1092, ptr %t1093
  store i64 114, ptr %t1094
  %r1095 = load i64, ptr %t1094
  %r1096 = call i64 @rt_err(i64 %r1095)
  store i64 %r1096, ptr %t1097
  ret i64 0
}
define i64 @rt_m_slice() {
entry:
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
  store i64 115, ptr %t1098
  %r1099 = load i64, ptr %t1098
  %r1100 = call i64 @rt_err(i64 %r1099)
  store i64 %r1100, ptr %t1101
  store i64 108, ptr %t1102
  %r1103 = load i64, ptr %t1102
  %r1104 = call i64 @rt_err(i64 %r1103)
  store i64 %r1104, ptr %t1105
  store i64 105, ptr %t1106
  %r1107 = load i64, ptr %t1106
  %r1108 = call i64 @rt_err(i64 %r1107)
  store i64 %r1108, ptr %t1109
  store i64 99, ptr %t1110
  %r1111 = load i64, ptr %t1110
  %r1112 = call i64 @rt_err(i64 %r1111)
  store i64 %r1112, ptr %t1113
  store i64 101, ptr %t1114
  %r1115 = load i64, ptr %t1114
  %r1116 = call i64 @rt_err(i64 %r1115)
  store i64 %r1116, ptr %t1117
  store i64 32, ptr %t1118
  %r1119 = load i64, ptr %t1118
  %r1120 = call i64 @rt_err(i64 %r1119)
  store i64 %r1120, ptr %t1121
  store i64 111, ptr %t1122
  %r1123 = load i64, ptr %t1122
  %r1124 = call i64 @rt_err(i64 %r1123)
  store i64 %r1124, ptr %t1125
  store i64 117, ptr %t1126
  %r1127 = load i64, ptr %t1126
  %r1128 = call i64 @rt_err(i64 %r1127)
  store i64 %r1128, ptr %t1129
  store i64 116, ptr %t1130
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
  store i64 102, ptr %t1142
  %r1143 = load i64, ptr %t1142
  %r1144 = call i64 @rt_err(i64 %r1143)
  store i64 %r1144, ptr %t1145
  store i64 32, ptr %t1146
  %r1147 = load i64, ptr %t1146
  %r1148 = call i64 @rt_err(i64 %r1147)
  store i64 %r1148, ptr %t1149
  store i64 114, ptr %t1150
  %r1151 = load i64, ptr %t1150
  %r1152 = call i64 @rt_err(i64 %r1151)
  store i64 %r1152, ptr %t1153
  store i64 97, ptr %t1154
  %r1155 = load i64, ptr %t1154
  %r1156 = call i64 @rt_err(i64 %r1155)
  store i64 %r1156, ptr %t1157
  store i64 110, ptr %t1158
  %r1159 = load i64, ptr %t1158
  %r1160 = call i64 @rt_err(i64 %r1159)
  store i64 %r1160, ptr %t1161
  store i64 103, ptr %t1162
  %r1163 = load i64, ptr %t1162
  %r1164 = call i64 @rt_err(i64 %r1163)
  store i64 %r1164, ptr %t1165
  store i64 101, ptr %t1166
  %r1167 = load i64, ptr %t1166
  %r1168 = call i64 @rt_err(i64 %r1167)
  store i64 %r1168, ptr %t1169
  ret i64 0
}
define i64 @rt_m_negate() {
entry:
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
  store i64 97, ptr %t1170
  %r1171 = load i64, ptr %t1170
  %r1172 = call i64 @rt_err(i64 %r1171)
  store i64 %r1172, ptr %t1173
  store i64 116, ptr %t1174
  %r1175 = load i64, ptr %t1174
  %r1176 = call i64 @rt_err(i64 %r1175)
  store i64 %r1176, ptr %t1177
  store i64 116, ptr %t1178
  %r1179 = load i64, ptr %t1178
  %r1180 = call i64 @rt_err(i64 %r1179)
  store i64 %r1180, ptr %t1181
  store i64 101, ptr %t1182
  %r1183 = load i64, ptr %t1182
  %r1184 = call i64 @rt_err(i64 %r1183)
  store i64 %r1184, ptr %t1185
  store i64 109, ptr %t1186
  %r1187 = load i64, ptr %t1186
  %r1188 = call i64 @rt_err(i64 %r1187)
  store i64 %r1188, ptr %t1189
  store i64 112, ptr %t1190
  %r1191 = load i64, ptr %t1190
  %r1192 = call i64 @rt_err(i64 %r1191)
  store i64 %r1192, ptr %t1193
  store i64 116, ptr %t1194
  %r1195 = load i64, ptr %t1194
  %r1196 = call i64 @rt_err(i64 %r1195)
  store i64 %r1196, ptr %t1197
  store i64 32, ptr %t1198
  %r1199 = load i64, ptr %t1198
  %r1200 = call i64 @rt_err(i64 %r1199)
  store i64 %r1200, ptr %t1201
  store i64 116, ptr %t1202
  %r1203 = load i64, ptr %t1202
  %r1204 = call i64 @rt_err(i64 %r1203)
  store i64 %r1204, ptr %t1205
  store i64 111, ptr %t1206
  %r1207 = load i64, ptr %t1206
  %r1208 = call i64 @rt_err(i64 %r1207)
  store i64 %r1208, ptr %t1209
  store i64 32, ptr %t1210
  %r1211 = load i64, ptr %t1210
  %r1212 = call i64 @rt_err(i64 %r1211)
  store i64 %r1212, ptr %t1213
  store i64 110, ptr %t1214
  %r1215 = load i64, ptr %t1214
  %r1216 = call i64 @rt_err(i64 %r1215)
  store i64 %r1216, ptr %t1217
  store i64 101, ptr %t1218
  %r1219 = load i64, ptr %t1218
  %r1220 = call i64 @rt_err(i64 %r1219)
  store i64 %r1220, ptr %t1221
  store i64 103, ptr %t1222
  %r1223 = load i64, ptr %t1222
  %r1224 = call i64 @rt_err(i64 %r1223)
  store i64 %r1224, ptr %t1225
  store i64 97, ptr %t1226
  %r1227 = load i64, ptr %t1226
  %r1228 = call i64 @rt_err(i64 %r1227)
  store i64 %r1228, ptr %t1229
  store i64 116, ptr %t1230
  %r1231 = load i64, ptr %t1230
  %r1232 = call i64 @rt_err(i64 %r1231)
  store i64 %r1232, ptr %t1233
  store i64 101, ptr %t1234
  %r1235 = load i64, ptr %t1234
  %r1236 = call i64 @rt_err(i64 %r1235)
  store i64 %r1236, ptr %t1237
  store i64 32, ptr %t1238
  %r1239 = load i64, ptr %t1238
  %r1240 = call i64 @rt_err(i64 %r1239)
  store i64 %r1240, ptr %t1241
  store i64 119, ptr %t1242
  %r1243 = load i64, ptr %t1242
  %r1244 = call i64 @rt_err(i64 %r1243)
  store i64 %r1244, ptr %t1245
  store i64 105, ptr %t1246
  %r1247 = load i64, ptr %t1246
  %r1248 = call i64 @rt_err(i64 %r1247)
  store i64 %r1248, ptr %t1249
  store i64 116, ptr %t1250
  %r1251 = load i64, ptr %t1250
  %r1252 = call i64 @rt_err(i64 %r1251)
  store i64 %r1252, ptr %t1253
  store i64 104, ptr %t1254
  %r1255 = load i64, ptr %t1254
  %r1256 = call i64 @rt_err(i64 %r1255)
  store i64 %r1256, ptr %t1257
  store i64 32, ptr %t1258
  %r1259 = load i64, ptr %t1258
  %r1260 = call i64 @rt_err(i64 %r1259)
  store i64 %r1260, ptr %t1261
  store i64 111, ptr %t1262
  %r1263 = load i64, ptr %t1262
  %r1264 = call i64 @rt_err(i64 %r1263)
  store i64 %r1264, ptr %t1265
  store i64 118, ptr %t1266
  %r1267 = load i64, ptr %t1266
  %r1268 = call i64 @rt_err(i64 %r1267)
  store i64 %r1268, ptr %t1269
  store i64 101, ptr %t1270
  %r1271 = load i64, ptr %t1270
  %r1272 = call i64 @rt_err(i64 %r1271)
  store i64 %r1272, ptr %t1273
  store i64 114, ptr %t1274
  %r1275 = load i64, ptr %t1274
  %r1276 = call i64 @rt_err(i64 %r1275)
  store i64 %r1276, ptr %t1277
  store i64 102, ptr %t1278
  %r1279 = load i64, ptr %t1278
  %r1280 = call i64 @rt_err(i64 %r1279)
  store i64 %r1280, ptr %t1281
  store i64 108, ptr %t1282
  %r1283 = load i64, ptr %t1282
  %r1284 = call i64 @rt_err(i64 %r1283)
  store i64 %r1284, ptr %t1285
  store i64 111, ptr %t1286
  %r1287 = load i64, ptr %t1286
  %r1288 = call i64 @rt_err(i64 %r1287)
  store i64 %r1288, ptr %t1289
  store i64 119, ptr %t1290
  %r1291 = load i64, ptr %t1290
  %r1292 = call i64 @rt_err(i64 %r1291)
  store i64 %r1292, ptr %t1293
  ret i64 0
}
define i64 @rt_m_utf8() {
entry:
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
  store i64 105, ptr %t1294
  %r1295 = load i64, ptr %t1294
  %r1296 = call i64 @rt_err(i64 %r1295)
  store i64 %r1296, ptr %t1297
  store i64 110, ptr %t1298
  %r1299 = load i64, ptr %t1298
  %r1300 = call i64 @rt_err(i64 %r1299)
  store i64 %r1300, ptr %t1301
  store i64 118, ptr %t1302
  %r1303 = load i64, ptr %t1302
  %r1304 = call i64 @rt_err(i64 %r1303)
  store i64 %r1304, ptr %t1305
  store i64 97, ptr %t1306
  %r1307 = load i64, ptr %t1306
  %r1308 = call i64 @rt_err(i64 %r1307)
  store i64 %r1308, ptr %t1309
  store i64 108, ptr %t1310
  %r1311 = load i64, ptr %t1310
  %r1312 = call i64 @rt_err(i64 %r1311)
  store i64 %r1312, ptr %t1313
  store i64 105, ptr %t1314
  %r1315 = load i64, ptr %t1314
  %r1316 = call i64 @rt_err(i64 %r1315)
  store i64 %r1316, ptr %t1317
  store i64 100, ptr %t1318
  %r1319 = load i64, ptr %t1318
  %r1320 = call i64 @rt_err(i64 %r1319)
  store i64 %r1320, ptr %t1321
  store i64 32, ptr %t1322
  %r1323 = load i64, ptr %t1322
  %r1324 = call i64 @rt_err(i64 %r1323)
  store i64 %r1324, ptr %t1325
  store i64 85, ptr %t1326
  %r1327 = load i64, ptr %t1326
  %r1328 = call i64 @rt_err(i64 %r1327)
  store i64 %r1328, ptr %t1329
  store i64 84, ptr %t1330
  %r1331 = load i64, ptr %t1330
  %r1332 = call i64 @rt_err(i64 %r1331)
  store i64 %r1332, ptr %t1333
  store i64 70, ptr %t1334
  %r1335 = load i64, ptr %t1334
  %r1336 = call i64 @rt_err(i64 %r1335)
  store i64 %r1336, ptr %t1337
  store i64 45, ptr %t1338
  %r1339 = load i64, ptr %t1338
  %r1340 = call i64 @rt_err(i64 %r1339)
  store i64 %r1340, ptr %t1341
  store i64 56, ptr %t1342
  %r1343 = load i64, ptr %t1342
  %r1344 = call i64 @rt_err(i64 %r1343)
  store i64 %r1344, ptr %t1345
  store i64 32, ptr %t1346
  %r1347 = load i64, ptr %t1346
  %r1348 = call i64 @rt_err(i64 %r1347)
  store i64 %r1348, ptr %t1349
  store i64 98, ptr %t1350
  %r1351 = load i64, ptr %t1350
  %r1352 = call i64 @rt_err(i64 %r1351)
  store i64 %r1352, ptr %t1353
  store i64 111, ptr %t1354
  %r1355 = load i64, ptr %t1354
  %r1356 = call i64 @rt_err(i64 %r1355)
  store i64 %r1356, ptr %t1357
  store i64 117, ptr %t1358
  %r1359 = load i64, ptr %t1358
  %r1360 = call i64 @rt_err(i64 %r1359)
  store i64 %r1360, ptr %t1361
  store i64 110, ptr %t1362
  %r1363 = load i64, ptr %t1362
  %r1364 = call i64 @rt_err(i64 %r1363)
  store i64 %r1364, ptr %t1365
  store i64 100, ptr %t1366
  %r1367 = load i64, ptr %t1366
  %r1368 = call i64 @rt_err(i64 %r1367)
  store i64 %r1368, ptr %t1369
  store i64 97, ptr %t1370
  %r1371 = load i64, ptr %t1370
  %r1372 = call i64 @rt_err(i64 %r1371)
  store i64 %r1372, ptr %t1373
  store i64 114, ptr %t1374
  %r1375 = load i64, ptr %t1374
  %r1376 = call i64 @rt_err(i64 %r1375)
  store i64 %r1376, ptr %t1377
  store i64 121, ptr %t1378
  %r1379 = load i64, ptr %t1378
  %r1380 = call i64 @rt_err(i64 %r1379)
  store i64 %r1380, ptr %t1381
  ret i64 0
}
define i64 @rt_m_prefix() {
entry:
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
  store i64 116, ptr %t1382
  %r1383 = load i64, ptr %t1382
  %r1384 = call i64 @rt_err(i64 %r1383)
  store i64 %r1384, ptr %t1385
  store i64 114, ptr %t1386
  %r1387 = load i64, ptr %t1386
  %r1388 = call i64 @rt_err(i64 %r1387)
  store i64 %r1388, ptr %t1389
  store i64 97, ptr %t1390
  %r1391 = load i64, ptr %t1390
  %r1392 = call i64 @rt_err(i64 %r1391)
  store i64 %r1392, ptr %t1393
  store i64 105, ptr %t1394
  %r1395 = load i64, ptr %t1394
  %r1396 = call i64 @rt_err(i64 %r1395)
  store i64 %r1396, ptr %t1397
  store i64 110, ptr %t1398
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
  store i64 112, ptr %t1410
  %r1411 = load i64, ptr %t1410
  %r1412 = call i64 @rt_err(i64 %r1411)
  store i64 %r1412, ptr %t1413
  store i64 97, ptr %t1414
  %r1415 = load i64, ptr %t1414
  %r1416 = call i64 @rt_err(i64 %r1415)
  store i64 %r1416, ptr %t1417
  store i64 110, ptr %t1418
  %r1419 = load i64, ptr %t1418
  %r1420 = call i64 @rt_err(i64 %r1419)
  store i64 %r1420, ptr %t1421
  store i64 105, ptr %t1422
  %r1423 = load i64, ptr %t1422
  %r1424 = call i64 @rt_err(i64 %r1423)
  store i64 %r1424, ptr %t1425
  store i64 99, ptr %t1426
  %r1427 = load i64, ptr %t1426
  %r1428 = call i64 @rt_err(i64 %r1427)
  store i64 %r1428, ptr %t1429
  store i64 58, ptr %t1430
  %r1431 = load i64, ptr %t1430
  %r1432 = call i64 @rt_err(i64 %r1431)
  store i64 %r1432, ptr %t1433
  store i64 32, ptr %t1434
  %r1435 = load i64, ptr %t1434
  %r1436 = call i64 @rt_err(i64 %r1435)
  store i64 %r1436, ptr %t1437
  ret i64 0
}
define i64 @rt_m_stats_a() {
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
  store i64 116, ptr %t1438
  %r1439 = load i64, ptr %t1438
  %r1440 = call i64 @rt_err(i64 %r1439)
  store i64 %r1440, ptr %t1441
  store i64 114, ptr %t1442
  %r1443 = load i64, ptr %t1442
  %r1444 = call i64 @rt_err(i64 %r1443)
  store i64 %r1444, ptr %t1445
  store i64 97, ptr %t1446
  %r1447 = load i64, ptr %t1446
  %r1448 = call i64 @rt_err(i64 %r1447)
  store i64 %r1448, ptr %t1449
  store i64 105, ptr %t1450
  %r1451 = load i64, ptr %t1450
  %r1452 = call i64 @rt_err(i64 %r1451)
  store i64 %r1452, ptr %t1453
  store i64 110, ptr %t1454
  %r1455 = load i64, ptr %t1454
  %r1456 = call i64 @rt_err(i64 %r1455)
  store i64 %r1456, ptr %t1457
  store i64 45, ptr %t1458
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
  store i64 97, ptr %t1470
  %r1471 = load i64, ptr %t1470
  %r1472 = call i64 @rt_err(i64 %r1471)
  store i64 %r1472, ptr %t1473
  store i64 116, ptr %t1474
  %r1475 = load i64, ptr %t1474
  %r1476 = call i64 @rt_err(i64 %r1475)
  store i64 %r1476, ptr %t1477
  store i64 115, ptr %t1478
  %r1479 = load i64, ptr %t1478
  %r1480 = call i64 @rt_err(i64 %r1479)
  store i64 %r1480, ptr %t1481
  store i64 58, ptr %t1482
  %r1483 = load i64, ptr %t1482
  %r1484 = call i64 @rt_err(i64 %r1483)
  store i64 %r1484, ptr %t1485
  store i64 32, ptr %t1486
  %r1487 = load i64, ptr %t1486
  %r1488 = call i64 @rt_err(i64 %r1487)
  store i64 %r1488, ptr %t1489
  store i64 108, ptr %t1490
  %r1491 = load i64, ptr %t1490
  %r1492 = call i64 @rt_err(i64 %r1491)
  store i64 %r1492, ptr %t1493
  store i64 105, ptr %t1494
  %r1495 = load i64, ptr %t1494
  %r1496 = call i64 @rt_err(i64 %r1495)
  store i64 %r1496, ptr %t1497
  store i64 118, ptr %t1498
  %r1499 = load i64, ptr %t1498
  %r1500 = call i64 @rt_err(i64 %r1499)
  store i64 %r1500, ptr %t1501
  store i64 101, ptr %t1502
  %r1503 = load i64, ptr %t1502
  %r1504 = call i64 @rt_err(i64 %r1503)
  store i64 %r1504, ptr %t1505
  store i64 32, ptr %t1506
  %r1507 = load i64, ptr %t1506
  %r1508 = call i64 @rt_err(i64 %r1507)
  store i64 %r1508, ptr %t1509
  store i64 115, ptr %t1510
  %r1511 = load i64, ptr %t1510
  %r1512 = call i64 @rt_err(i64 %r1511)
  store i64 %r1512, ptr %t1513
  store i64 116, ptr %t1514
  %r1515 = load i64, ptr %t1514
  %r1516 = call i64 @rt_err(i64 %r1515)
  store i64 %r1516, ptr %t1517
  store i64 114, ptr %t1518
  %r1519 = load i64, ptr %t1518
  %r1520 = call i64 @rt_err(i64 %r1519)
  store i64 %r1520, ptr %t1521
  store i64 105, ptr %t1522
  %r1523 = load i64, ptr %t1522
  %r1524 = call i64 @rt_err(i64 %r1523)
  store i64 %r1524, ptr %t1525
  store i64 110, ptr %t1526
  %r1527 = load i64, ptr %t1526
  %r1528 = call i64 @rt_err(i64 %r1527)
  store i64 %r1528, ptr %t1529
  store i64 103, ptr %t1530
  %r1531 = load i64, ptr %t1530
  %r1532 = call i64 @rt_err(i64 %r1531)
  store i64 %r1532, ptr %t1533
  store i64 115, ptr %t1534
  %r1535 = load i64, ptr %t1534
  %r1536 = call i64 @rt_err(i64 %r1535)
  store i64 %r1536, ptr %t1537
  store i64 61, ptr %t1538
  %r1539 = load i64, ptr %t1538
  %r1540 = call i64 @rt_err(i64 %r1539)
  store i64 %r1540, ptr %t1541
  ret i64 0
}
define i64 @rt_m_stats_b() {
entry:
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
  store i64 32, ptr %t1542
  %r1543 = load i64, ptr %t1542
  %r1544 = call i64 @rt_err(i64 %r1543)
  store i64 %r1544, ptr %t1545
  store i64 118, ptr %t1546
  %r1547 = load i64, ptr %t1546
  %r1548 = call i64 @rt_err(i64 %r1547)
  store i64 %r1548, ptr %t1549
  store i64 101, ptr %t1550
  %r1551 = load i64, ptr %t1550
  %r1552 = call i64 @rt_err(i64 %r1551)
  store i64 %r1552, ptr %t1553
  store i64 99, ptr %t1554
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
define i64 @rt_m_stats_c() {
entry:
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
  %t1586 = alloca i64
  %t1589 = alloca i64
  %t1590 = alloca i64
  %t1593 = alloca i64
  store i64 32, ptr %t1566
  %r1567 = load i64, ptr %t1566
  %r1568 = call i64 @rt_err(i64 %r1567)
  store i64 %r1568, ptr %t1569
  store i64 98, ptr %t1570
  %r1571 = load i64, ptr %t1570
  %r1572 = call i64 @rt_err(i64 %r1571)
  store i64 %r1572, ptr %t1573
  store i64 111, ptr %t1574
  %r1575 = load i64, ptr %t1574
  %r1576 = call i64 @rt_err(i64 %r1575)
  store i64 %r1576, ptr %t1577
  store i64 120, ptr %t1578
  %r1579 = load i64, ptr %t1578
  %r1580 = call i64 @rt_err(i64 %r1579)
  store i64 %r1580, ptr %t1581
  store i64 101, ptr %t1582
  %r1583 = load i64, ptr %t1582
  %r1584 = call i64 @rt_err(i64 %r1583)
  store i64 %r1584, ptr %t1585
  store i64 115, ptr %t1586
  %r1587 = load i64, ptr %t1586
  %r1588 = call i64 @rt_err(i64 %r1587)
  store i64 %r1588, ptr %t1589
  store i64 61, ptr %t1590
  %r1591 = load i64, ptr %t1590
  %r1592 = call i64 @rt_err(i64 %r1591)
  store i64 %r1592, ptr %t1593
  ret i64 0
}
define i64 @rt_m_stats_d() {
entry:
  %t1594 = alloca i64
  %t1597 = alloca i64
  %t1598 = alloca i64
  %t1601 = alloca i64
  %t1602 = alloca i64
  %t1605 = alloca i64
  %t1606 = alloca i64
  %t1609 = alloca i64
  %t1610 = alloca i64
  %t1613 = alloca i64
  %t1614 = alloca i64
  %t1617 = alloca i64
  %t1618 = alloca i64
  %t1621 = alloca i64
  %t1622 = alloca i64
  %t1625 = alloca i64
  %t1626 = alloca i64
  %t1629 = alloca i64
  %t1630 = alloca i64
  %t1633 = alloca i64
  %t1634 = alloca i64
  %t1637 = alloca i64
  %t1638 = alloca i64
  %t1641 = alloca i64
  %t1642 = alloca i64
  %t1645 = alloca i64
  %t1646 = alloca i64
  %t1649 = alloca i64
  store i64 32, ptr %t1594
  %r1595 = load i64, ptr %t1594
  %r1596 = call i64 @rt_err(i64 %r1595)
  store i64 %r1596, ptr %t1597
  store i64 104, ptr %t1598
  %r1599 = load i64, ptr %t1598
  %r1600 = call i64 @rt_err(i64 %r1599)
  store i64 %r1600, ptr %t1601
  store i64 105, ptr %t1602
  %r1603 = load i64, ptr %t1602
  %r1604 = call i64 @rt_err(i64 %r1603)
  store i64 %r1604, ptr %t1605
  store i64 103, ptr %t1606
  %r1607 = load i64, ptr %t1606
  %r1608 = call i64 @rt_err(i64 %r1607)
  store i64 %r1608, ptr %t1609
  store i64 104, ptr %t1610
  %r1611 = load i64, ptr %t1610
  %r1612 = call i64 @rt_err(i64 %r1611)
  store i64 %r1612, ptr %t1613
  store i64 32, ptr %t1614
  %r1615 = load i64, ptr %t1614
  %r1616 = call i64 @rt_err(i64 %r1615)
  store i64 %r1616, ptr %t1617
  store i64 115, ptr %t1618
  %r1619 = load i64, ptr %t1618
  %r1620 = call i64 @rt_err(i64 %r1619)
  store i64 %r1620, ptr %t1621
  store i64 116, ptr %t1622
  %r1623 = load i64, ptr %t1622
  %r1624 = call i64 @rt_err(i64 %r1623)
  store i64 %r1624, ptr %t1625
  store i64 114, ptr %t1626
  %r1627 = load i64, ptr %t1626
  %r1628 = call i64 @rt_err(i64 %r1627)
  store i64 %r1628, ptr %t1629
  store i64 105, ptr %t1630
  %r1631 = load i64, ptr %t1630
  %r1632 = call i64 @rt_err(i64 %r1631)
  store i64 %r1632, ptr %t1633
  store i64 110, ptr %t1634
  %r1635 = load i64, ptr %t1634
  %r1636 = call i64 @rt_err(i64 %r1635)
  store i64 %r1636, ptr %t1637
  store i64 103, ptr %t1638
  %r1639 = load i64, ptr %t1638
  %r1640 = call i64 @rt_err(i64 %r1639)
  store i64 %r1640, ptr %t1641
  store i64 115, ptr %t1642
  %r1643 = load i64, ptr %t1642
  %r1644 = call i64 @rt_err(i64 %r1643)
  store i64 %r1644, ptr %t1645
  store i64 61, ptr %t1646
  %r1647 = load i64, ptr %t1646
  %r1648 = call i64 @rt_err(i64 %r1647)
  store i64 %r1648, ptr %t1649
  ret i64 0
}
define i64 @rt_err_cstr(i64 %a39) {
entry:
  %t1650 = alloca i64
  %t1652 = alloca i64
  %t1654 = alloca i64
  %t1658 = alloca i64
  %t1661 = alloca i64
  %t1663 = alloca i64
  %t1665 = alloca i64
  %t1666 = alloca i64
  %t1671 = alloca i64
  %t1674 = alloca i64
  %t1680 = alloca i64
  %t1683 = alloca i64
  %t1684 = alloca i64
  %t1688 = alloca i64
  store i64 %a39, ptr %t1650
  %r1651 = load i64, ptr %t1650
  store i64 %r1651, ptr %t1652
  %r1653 = load i64, ptr %t1652
  store i64 %r1653, ptr %t1654
  br label %L1655
L1655:
  %r1657 = load i64, ptr %t1654
  store i64 %r1657, ptr %t1658
  %r1659 = load i64, ptr %t1658
  %r1660 = call i64 @rt_peek8(i64 %r1659)
  store i64 %r1660, ptr %t1661
  %r1662 = load i64, ptr %t1661
  store i64 %r1662, ptr %t1663
  %r1664 = load i64, ptr %t1663
  store i64 %r1664, ptr %t1665
  store i64 0, ptr %t1666
  %r1667 = load i64, ptr %t1665
  %r1668 = load i64, ptr %t1666
  %r1669 = icmp eq i64 %r1667, %r1668
  %r1670 = zext i1 %r1669 to i64
  store i64 %r1670, ptr %t1671
  %r1672 = load i64, ptr %t1671
  %r1673 = icmp ne i64 %r1672, 0
  store i64 zeroinitializer, ptr %t1674
  br i1 %r1673, label %L1675, label %L1677
L1675:
  br label %L1656
L1678:
  store i64 0, ptr %t1674
  br label %L1677
L1677:
  %r1679 = load i64, ptr %t1663
  store i64 %r1679, ptr %t1680
  %r1681 = load i64, ptr %t1680
  %r1682 = call i64 @rt_err(i64 %r1681)
  store i64 %r1682, ptr %t1683
  store i64 1, ptr %t1684
  %r1685 = load i64, ptr %t1654
  %r1686 = load i64, ptr %t1684
  %r1687 = call i64 @rt_wadd(i64 %r1685, i64 %r1686, i64 7)
  store i64 %r1687, ptr %t1688
  %r1689 = load i64, ptr %t1688
  store i64 %r1689, ptr %t1654
  br label %L1655
L1656:
  ret i64 0
}
define i64 @rt_err_int(i64 %a40) {
entry:
  %t1690 = alloca i64
  %t1692 = alloca i64
  %t1693 = alloca i64
  %t1698 = alloca i64
  %t1705 = alloca i64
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
  %t1701 = alloca i64
  %t1750 = alloca i64
  %t1751 = alloca i64
  %t1756 = alloca i64
  %t1764 = alloca i64
  %t1765 = alloca i64
  %t1769 = alloca i64
  %t1772 = alloca i64
  %t1759 = alloca i64
  %t1773 = alloca i64
  %t1775 = alloca i64
  %t1776 = alloca i64
  %t1780 = alloca i64
  %t1784 = alloca i64
  %t1787 = alloca i64
  store i64 %a40, ptr %t1690
  %r1691 = load i64, ptr %t1690
  store i64 %r1691, ptr %t1692
  store i64 0, ptr %t1693
  %r1694 = load i64, ptr %t1692
  %r1695 = load i64, ptr %t1693
  %r1696 = icmp slt i64 %r1694, %r1695
  %r1697 = zext i1 %r1696 to i64
  store i64 %r1697, ptr %t1698
  %r1699 = load i64, ptr %t1698
  %r1700 = icmp ne i64 %r1699, 0
  store i64 zeroinitializer, ptr %t1701
  br i1 %r1700, label %L1702, label %L1704
L1702:
  store i64 45, ptr %t1705
  %r1706 = load i64, ptr %t1705
  %r1707 = call i64 @rt_err(i64 %r1706)
  store i64 %r1707, ptr %t1708
  %r1709 = load i64, ptr %t1690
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
  %r1723 = load i64, ptr %t1690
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
  %r1734 = load i64, ptr %t1690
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
L1748:
  store i64 0, ptr %t1701
  br label %L1704
L1704:
  %r1749 = load i64, ptr %t1690
  store i64 %r1749, ptr %t1750
  store i64 10, ptr %t1751
  %r1752 = load i64, ptr %t1750
  %r1753 = load i64, ptr %t1751
  %r1754 = icmp sge i64 %r1752, %r1753
  %r1755 = zext i1 %r1754 to i64
  store i64 %r1755, ptr %t1756
  %r1757 = load i64, ptr %t1756
  %r1758 = icmp ne i64 %r1757, 0
  store i64 zeroinitializer, ptr %t1759
  br i1 %r1758, label %L1760, label %L1762
L1760:
  %r1763 = load i64, ptr %t1690
  store i64 %r1763, ptr %t1764
  store i64 10, ptr %t1765
  %r1766 = load i64, ptr %t1764
  %r1767 = load i64, ptr %t1765
  %r1768 = call i64 @rt_wquotient(i64 %r1766, i64 %r1767, i64 7)
  store i64 %r1768, ptr %t1769
  %r1770 = load i64, ptr %t1769
  %r1771 = call i64 @rt_err_int(i64 %r1770)
  store i64 %r1771, ptr %t1772
  store i64 0, ptr %t1759
  br label %L1762
L1762:
  store i64 48, ptr %t1773
  %r1774 = load i64, ptr %t1690
  store i64 %r1774, ptr %t1775
  store i64 10, ptr %t1776
  %r1777 = load i64, ptr %t1775
  %r1778 = load i64, ptr %t1776
  %r1779 = call i64 @rt_wremainder(i64 %r1777, i64 %r1778, i64 7)
  store i64 %r1779, ptr %t1780
  %r1781 = load i64, ptr %t1773
  %r1782 = load i64, ptr %t1780
  %r1783 = call i64 @rt_wadd(i64 %r1781, i64 %r1782, i64 7)
  store i64 %r1783, ptr %t1784
  %r1785 = load i64, ptr %t1784
  %r1786 = call i64 @rt_err(i64 %r1785)
  store i64 %r1786, ptr %t1787
  ret i64 0
}
define i64 @rt_err_digits_neg(i64 %a41) {
entry:
  %t1788 = alloca i64
  %t1790 = alloca i64
  %t1791 = alloca i64
  %t1796 = alloca i64
  %t1804 = alloca i64
  %t1805 = alloca i64
  %t1809 = alloca i64
  %t1812 = alloca i64
  %t1799 = alloca i64
  %t1813 = alloca i64
  %t1815 = alloca i64
  %t1816 = alloca i64
  %t1820 = alloca i64
  %t1824 = alloca i64
  %t1827 = alloca i64
  store i64 %a41, ptr %t1788
  %r1789 = load i64, ptr %t1788
  store i64 %r1789, ptr %t1790
  store i64 -10, ptr %t1791
  %r1792 = load i64, ptr %t1790
  %r1793 = load i64, ptr %t1791
  %r1794 = icmp sle i64 %r1792, %r1793
  %r1795 = zext i1 %r1794 to i64
  store i64 %r1795, ptr %t1796
  %r1797 = load i64, ptr %t1796
  %r1798 = icmp ne i64 %r1797, 0
  store i64 zeroinitializer, ptr %t1799
  br i1 %r1798, label %L1800, label %L1802
L1800:
  %r1803 = load i64, ptr %t1788
  store i64 %r1803, ptr %t1804
  store i64 10, ptr %t1805
  %r1806 = load i64, ptr %t1804
  %r1807 = load i64, ptr %t1805
  %r1808 = call i64 @rt_wquotient(i64 %r1806, i64 %r1807, i64 7)
  store i64 %r1808, ptr %t1809
  %r1810 = load i64, ptr %t1809
  %r1811 = call i64 @rt_err_digits_neg(i64 %r1810)
  store i64 %r1811, ptr %t1812
  store i64 0, ptr %t1799
  br label %L1802
L1802:
  store i64 48, ptr %t1813
  %r1814 = load i64, ptr %t1788
  store i64 %r1814, ptr %t1815
  store i64 10, ptr %t1816
  %r1817 = load i64, ptr %t1815
  %r1818 = load i64, ptr %t1816
  %r1819 = call i64 @rt_wremainder(i64 %r1817, i64 %r1818, i64 7)
  store i64 %r1819, ptr %t1820
  %r1821 = load i64, ptr %t1813
  %r1822 = load i64, ptr %t1820
  %r1823 = call i64 @rt_wsub(i64 %r1821, i64 %r1822, i64 7)
  store i64 %r1823, ptr %t1824
  %r1825 = load i64, ptr %t1824
  %r1826 = call i64 @rt_err(i64 %r1825)
  store i64 %r1826, ptr %t1827
  ret i64 0
}
define i64 @rt_die() {
entry:
  %t1828 = alloca i64
  %t1831 = alloca i64
  %t1832 = alloca i64
  %t1835 = alloca i64
  %t1836 = alloca i64
  store i64 10, ptr %t1828
  %r1829 = load i64, ptr %t1828
  %r1830 = call i64 @rt_err(i64 %r1829)
  store i64 %r1830, ptr %t1831
  store i64 101, ptr %t1832
  %r1833 = load i64, ptr %t1832
  %r1834 = call i64 @rt_quit(i64 %r1833)
  store i64 %r1834, ptr %t1835
  store i64 0, ptr %t1836
  %r1837 = load i64, ptr %t1836
  ret i64 %r1837
}
define i64 @rt_panic_train(i64 %a42) {
entry:
  %t1838 = alloca i64
  %t1840 = alloca i64
  %t1842 = alloca i64
  %t1845 = alloca i64
  %t1847 = alloca i64
  store i64 %a42, ptr %t1838
  %r1839 = call i64 @rt_m_prefix()
  store i64 %r1839, ptr %t1840
  %r1841 = load i64, ptr %t1838
  store i64 %r1841, ptr %t1842
  %r1843 = load i64, ptr %t1842
  %r1844 = call i64 @rt_err_cstr(i64 %r1843)
  store i64 %r1844, ptr %t1845
  %r1846 = call i64 @rt_die()
  store i64 %r1846, ptr %t1847
  %r1848 = load i64, ptr %t1847
  ret i64 %r1848
}
define i64 @rt_demand(i64 %a43,i64 %a44) {
entry:
  %t1849 = alloca i64
  %t1850 = alloca i64
  %t1852 = alloca i64
  %t1853 = alloca i64
  %t1858 = alloca i64
  %t1865 = alloca i64
  %t1861 = alloca i64
  %t1869 = alloca i64
  %t1872 = alloca i64
  store i64 %a43, ptr %t1849
  store i64 %a44, ptr %t1850
  %r1851 = load i64, ptr %t1849
  store i64 %r1851, ptr %t1852
  store i64 0, ptr %t1853
  %r1854 = load i64, ptr %t1852
  %r1855 = load i64, ptr %t1853
  %r1856 = icmp ne i64 %r1854, %r1855
  %r1857 = zext i1 %r1856 to i64
  store i64 %r1857, ptr %t1858
  %r1859 = load i64, ptr %t1858
  %r1860 = icmp ne i64 %r1859, 0
  store i64 zeroinitializer, ptr %t1861
  br i1 %r1860, label %L1862, label %L1864
L1862:
  store i64 0, ptr %t1865
  %r1866 = load i64, ptr %t1865
  ret i64 %r1866
L1867:
  store i64 0, ptr %t1861
  br label %L1864
L1864:
  %r1868 = load i64, ptr %t1850
  store i64 %r1868, ptr %t1869
  %r1870 = load i64, ptr %t1869
  %r1871 = call i64 @rt_panic_train(i64 %r1870)
  store i64 %r1871, ptr %t1872
  %r1873 = load i64, ptr %t1872
  ret i64 %r1873
}
define i64 @rt_sv_fail() {
entry:
  %t1875 = alloca i64
  %t1877 = alloca i64
  %t1879 = alloca i64
  %r1874 = call i64 @rt_m_prefix()
  store i64 %r1874, ptr %t1875
  %r1876 = call i64 @rt_m_alloc()
  store i64 %r1876, ptr %t1877
  %r1878 = call i64 @rt_die()
  store i64 %r1878, ptr %t1879
  %r1880 = load i64, ptr %t1879
  ret i64 %r1880
}
define i64 @rt_max_word() {
entry:
  %t1881 = alloca i64
  store i64 9223372036854775807, ptr %t1881
  %r1882 = load i64, ptr %t1881
  ret i64 %r1882
}
define i64 @rt_grown_cap(i64 %a45,i64 %a46,i64 %a47) {
entry:
  %t1883 = alloca i64
  %t1884 = alloca i64
  %t1885 = alloca i64
  %t1887 = alloca i64
  %t1889 = alloca i64
  %t1891 = alloca i64
  %t1893 = alloca i64
  %t1898 = alloca i64
  %t1906 = alloca i64
  %t1901 = alloca i64
  %t1912 = alloca i64
  %t1914 = alloca i64
  %t1919 = alloca i64
  %t1923 = alloca i64
  %t1925 = alloca i64
  %t1926 = alloca i64
  %t1930 = alloca i64
  %t1935 = alloca i64
  %t1943 = alloca i64
  %t1938 = alloca i64
  %t1944 = alloca i64
  %t1948 = alloca i64
  %t1951 = alloca i64
  store i64 %a45, ptr %t1883
  store i64 %a46, ptr %t1884
  store i64 %a47, ptr %t1885
  %r1886 = load i64, ptr %t1883
  store i64 %r1886, ptr %t1887
  %r1888 = load i64, ptr %t1887
  store i64 %r1888, ptr %t1889
  %r1890 = load i64, ptr %t1889
  store i64 %r1890, ptr %t1891
  %r1892 = load i64, ptr %t1885
  store i64 %r1892, ptr %t1893
  %r1894 = load i64, ptr %t1891
  %r1895 = load i64, ptr %t1893
  %r1896 = icmp slt i64 %r1894, %r1895
  %r1897 = zext i1 %r1896 to i64
  store i64 %r1897, ptr %t1898
  %r1899 = load i64, ptr %t1898
  %r1900 = icmp ne i64 %r1899, 0
  store i64 zeroinitializer, ptr %t1901
  br i1 %r1900, label %L1902, label %L1904
L1902:
  %r1905 = load i64, ptr %t1885
  store i64 %r1905, ptr %t1906
  %r1907 = load i64, ptr %t1906
  store i64 %r1907, ptr %t1889
  store i64 0, ptr %t1901
  br label %L1904
L1904:
  br label %L1908
L1908:
  %r1911 = load i64, ptr %t1889
  store i64 %r1911, ptr %t1912
  %r1913 = load i64, ptr %t1884
  store i64 %r1913, ptr %t1914
  %r1915 = load i64, ptr %t1912
  %r1916 = load i64, ptr %t1914
  %r1917 = icmp slt i64 %r1915, %r1916
  %r1918 = zext i1 %r1917 to i64
  store i64 %r1918, ptr %t1919
  %r1920 = load i64, ptr %t1919
  %r1921 = icmp ne i64 %r1920, 0
  br i1 %r1921, label %L1909, label %L1910
L1909:
  %r1922 = load i64, ptr %t1889
  store i64 %r1922, ptr %t1923
  %r1924 = call i64 @rt_max_word()
  store i64 %r1924, ptr %t1925
  store i64 2, ptr %t1926
  %r1927 = load i64, ptr %t1925
  %r1928 = load i64, ptr %t1926
  %r1929 = call i64 @rt_wquotient(i64 %r1927, i64 %r1928, i64 7)
  store i64 %r1929, ptr %t1930
  %r1931 = load i64, ptr %t1923
  %r1932 = load i64, ptr %t1930
  %r1933 = icmp sgt i64 %r1931, %r1932
  %r1934 = zext i1 %r1933 to i64
  store i64 %r1934, ptr %t1935
  %r1936 = load i64, ptr %t1935
  %r1937 = icmp ne i64 %r1936, 0
  store i64 zeroinitializer, ptr %t1938
  br i1 %r1937, label %L1939, label %L1941
L1939:
  %r1942 = call i64 @rt_sv_fail()
  store i64 %r1942, ptr %t1943
  store i64 0, ptr %t1938
  br label %L1941
L1941:
  store i64 2, ptr %t1944
  %r1945 = load i64, ptr %t1889
  %r1946 = load i64, ptr %t1944
  %r1947 = call i64 @rt_wmul(i64 %r1945, i64 %r1946, i64 7)
  store i64 %r1947, ptr %t1948
  %r1949 = load i64, ptr %t1948
  store i64 %r1949, ptr %t1889
  br label %L1908
L1910:
  %r1950 = load i64, ptr %t1889
  store i64 %r1950, ptr %t1951
  %r1952 = load i64, ptr %t1951
  ret i64 %r1952
}
define i64 @rt_resize(i64 %a48,i64 %a49) {
entry:
  %t1953 = alloca i64
  %t1954 = alloca i64
  %t1956 = alloca i64
  %t1959 = alloca i64
  %t1964 = alloca i64
  %t1966 = alloca i64
  %t1968 = alloca i64
  %t1969 = alloca i64
  %t1974 = alloca i64
  %t1982 = alloca i64
  %t1977 = alloca i64
  %t1984 = alloca i64
  store i64 %a48, ptr %t1953
  store i64 %a49, ptr %t1954
  %r1955 = load i64, ptr %t1953
  store i64 %r1955, ptr %t1956
  %r1957 = load i64, ptr %t1956
  %r1958 = load i64, ptr %t1954
  store i64 %r1958, ptr %t1959
  %r1960 = load i64, ptr %t1959
  %r1961 = load i64, ptr %t1956
  %r1962 = load i64, ptr %t1959
  %r1963 = call i64 @realloc(i64 %r1961, i64 %r1962)
  store i64 %r1963, ptr %t1964
  %r1965 = load i64, ptr %t1964
  store i64 %r1965, ptr %t1966
  %r1967 = load i64, ptr %t1966
  store i64 %r1967, ptr %t1968
  store i64 0, ptr %t1969
  %r1970 = load i64, ptr %t1968
  %r1971 = load i64, ptr %t1969
  %r1972 = icmp eq i64 %r1970, %r1971
  %r1973 = zext i1 %r1972 to i64
  store i64 %r1973, ptr %t1974
  %r1975 = load i64, ptr %t1974
  %r1976 = icmp ne i64 %r1975, 0
  store i64 zeroinitializer, ptr %t1977
  br i1 %r1976, label %L1978, label %L1980
L1978:
  %r1981 = call i64 @rt_sv_fail()
  store i64 %r1981, ptr %t1982
  store i64 0, ptr %t1977
  br label %L1980
L1980:
  %r1983 = load i64, ptr %t1966
  store i64 %r1983, ptr %t1984
  %r1985 = load i64, ptr %t1984
  ret i64 %r1985
}
define i64 @rt_s_slot(i64 %a50) {
entry:
  %t1986 = alloca i64
  %t1987 = alloca i64
  %t1990 = alloca i64
  %t1992 = alloca i64
  %t1993 = alloca i64
  %t1997 = alloca i64
  %t2001 = alloca i64
  store i64 %a50, ptr %t1986
  store i64 0, ptr %t1987
  %r1988 = load i64, ptr %t1987
  %r1989 = call i64 @rt_st(i64 %r1988)
  store i64 %r1989, ptr %t1990
  %r1991 = load i64, ptr %t1986
  store i64 %r1991, ptr %t1992
  store i64 24, ptr %t1993
  %r1994 = load i64, ptr %t1992
  %r1995 = load i64, ptr %t1993
  %r1996 = call i64 @rt_wmul(i64 %r1994, i64 %r1995, i64 7)
  store i64 %r1996, ptr %t1997
  %r1998 = load i64, ptr %t1990
  %r1999 = load i64, ptr %t1997
  %r2000 = call i64 @rt_wadd(i64 %r1998, i64 %r1999, i64 7)
  store i64 %r2000, ptr %t2001
  %r2002 = load i64, ptr %t2001
  ret i64 %r2002
}
define i64 @rt_sv_handle() {
entry:
  %t2003 = alloca i64
  %t2005 = alloca i64
  %t2008 = alloca i64
  %t2009 = alloca i64
  %t2013 = alloca i64
  %t2016 = alloca i64
  %t2017 = alloca i64
  %t2020 = alloca i64
  %t2021 = alloca i64
  %t2025 = alloca i64
  %t2027 = alloca i64
  %t2029 = alloca i64
  %t2030 = alloca i64
  %t2035 = alloca i64
  %t2043 = alloca i64
  %t2046 = alloca i64
  %t2048 = alloca i64
  %t2049 = alloca i64
  %t2052 = alloca i64
  %t2055 = alloca i64
  %t2056 = alloca i64
  %t2060 = alloca i64
  %t2063 = alloca i64
  %t2065 = alloca i64
  %t2067 = alloca i64
  %t2070 = alloca i64
  %t2072 = alloca i64
  %t2073 = alloca i64
  %t2077 = alloca i64
  %t2079 = alloca i64
  %t2082 = alloca i64
  %t2084 = alloca i64
  %t2085 = alloca i64
  %t2089 = alloca i64
  %t2091 = alloca i64
  %t2094 = alloca i64
  %t2096 = alloca i64
  %t2038 = alloca i64
  %t2099 = alloca i64
  %t2102 = alloca i64
  %t2103 = alloca i64
  %t2106 = alloca i64
  %t2111 = alloca i64
  %t2118 = alloca i64
  %t2121 = alloca i64
  %t2122 = alloca i64
  %t2126 = alloca i64
  %t2128 = alloca i64
  %t2129 = alloca i64
  %t2132 = alloca i64
  %t2133 = alloca i64
  %t2138 = alloca i64
  %t2145 = alloca i64
  %t2141 = alloca i64
  %t2148 = alloca i64
  %t2150 = alloca i64
  %t2151 = alloca i64
  %t2155 = alloca i64
  %t2160 = alloca i64
  %t2168 = alloca i64
  %t2163 = alloca i64
  %t2169 = alloca i64
  %t2171 = alloca i64
  %t2174 = alloca i64
  %t2177 = alloca i64
  %t2178 = alloca i64
  %t2182 = alloca i64
  %t2185 = alloca i64
  %t2188 = alloca i64
  %t2189 = alloca i64
  %t2192 = alloca i64
  %t2195 = alloca i64
  %t2114 = alloca i64
  %t2196 = alloca i64
  %t2199 = alloca i64
  %t2201 = alloca i64
  %t2203 = alloca i64
  %t2206 = alloca i64
  %t2208 = alloca i64
  %t2210 = alloca i64
  %t2212 = alloca i64
  %t2215 = alloca i64
  %t2217 = alloca i64
  %t2218 = alloca i64
  %t2222 = alloca i64
  %t2224 = alloca i64
  %t2227 = alloca i64
  %t2229 = alloca i64
  %t2230 = alloca i64
  %t2234 = alloca i64
  %t2236 = alloca i64
  %t2239 = alloca i64
  %t2240 = alloca i64
  %t2243 = alloca i64
  %t2244 = alloca i64
  %t2248 = alloca i64
  %t2251 = alloca i64
  %t2253 = alloca i64
  store i64 4, ptr %t2003
  %r2004 = load i64, ptr %t2003
  store i64 4, ptr %t2005
  %r2006 = load i64, ptr %t2005
  %r2007 = call i64 @rt_st(i64 %r2006)
  store i64 %r2007, ptr %t2008
  store i64 1, ptr %t2009
  %r2010 = load i64, ptr %t2008
  %r2011 = load i64, ptr %t2009
  %r2012 = call i64 @rt_wadd(i64 %r2010, i64 %r2011, i64 7)
  store i64 %r2012, ptr %t2013
  %r2014 = load i64, ptr %t2013
  %r2015 = call i64 @rt_set_st(i64 %r2004,i64 %r2014)
  store i64 %r2015, ptr %t2016
  store i64 3, ptr %t2017
  %r2018 = load i64, ptr %t2017
  %r2019 = call i64 @rt_st(i64 %r2018)
  store i64 %r2019, ptr %t2020
  store i64 1, ptr %t2021
  %r2022 = load i64, ptr %t2020
  %r2023 = load i64, ptr %t2021
  %r2024 = call i64 @rt_wsub(i64 %r2022, i64 %r2023, i64 7)
  store i64 %r2024, ptr %t2025
  %r2026 = load i64, ptr %t2025
  store i64 %r2026, ptr %t2027
  %r2028 = load i64, ptr %t2027
  store i64 %r2028, ptr %t2029
  store i64 0, ptr %t2030
  %r2031 = load i64, ptr %t2029
  %r2032 = load i64, ptr %t2030
  %r2033 = icmp sge i64 %r2031, %r2032
  %r2034 = zext i1 %r2033 to i64
  store i64 %r2034, ptr %t2035
  %r2036 = load i64, ptr %t2035
  %r2037 = icmp ne i64 %r2036, 0
  store i64 zeroinitializer, ptr %t2038
  br i1 %r2037, label %L2039, label %L2041
L2039:
  %r2042 = load i64, ptr %t2027
  store i64 %r2042, ptr %t2043
  %r2044 = load i64, ptr %t2043
  %r2045 = call i64 @rt_s_slot(i64 %r2044)
  store i64 %r2045, ptr %t2046
  %r2047 = load i64, ptr %t2046
  store i64 %r2047, ptr %t2048
  store i64 3, ptr %t2049
  %r2050 = load i64, ptr %t2049
  %r2051 = load i64, ptr %t2048
  store i64 %r2051, ptr %t2052
  %r2053 = load i64, ptr %t2052
  %r2054 = call i64 @rt_peek(i64 %r2053)
  store i64 %r2054, ptr %t2055
  store i64 1, ptr %t2056
  %r2057 = load i64, ptr %t2055
  %r2058 = load i64, ptr %t2056
  %r2059 = call i64 @rt_wadd(i64 %r2057, i64 %r2058, i64 7)
  store i64 %r2059, ptr %t2060
  %r2061 = load i64, ptr %t2060
  %r2062 = call i64 @rt_set_st(i64 %r2050,i64 %r2061)
  store i64 %r2062, ptr %t2063
  %r2064 = load i64, ptr %t2048
  store i64 %r2064, ptr %t2065
  %r2066 = load i64, ptr %t2065
  store i64 0, ptr %t2067
  %r2068 = load i64, ptr %t2067
  %r2069 = call i64 @rt_poke(i64 %r2066,i64 %r2068)
  store i64 %r2069, ptr %t2070
  %r2071 = load i64, ptr %t2048
  store i64 %r2071, ptr %t2072
  store i64 8, ptr %t2073
  %r2074 = load i64, ptr %t2072
  %r2075 = load i64, ptr %t2073
  %r2076 = call i64 @rt_wadd(i64 %r2074, i64 %r2075, i64 7)
  store i64 %r2076, ptr %t2077
  %r2078 = load i64, ptr %t2077
  store i64 0, ptr %t2079
  %r2080 = load i64, ptr %t2079
  %r2081 = call i64 @rt_poke(i64 %r2078,i64 %r2080)
  store i64 %r2081, ptr %t2082
  %r2083 = load i64, ptr %t2048
  store i64 %r2083, ptr %t2084
  store i64 16, ptr %t2085
  %r2086 = load i64, ptr %t2084
  %r2087 = load i64, ptr %t2085
  %r2088 = call i64 @rt_wadd(i64 %r2086, i64 %r2087, i64 7)
  store i64 %r2088, ptr %t2089
  %r2090 = load i64, ptr %t2089
  store i64 0, ptr %t2091
  %r2092 = load i64, ptr %t2091
  %r2093 = call i64 @rt_poke(i64 %r2090,i64 %r2092)
  store i64 %r2093, ptr %t2094
  %r2095 = load i64, ptr %t2027
  store i64 %r2095, ptr %t2096
  %r2097 = load i64, ptr %t2096
  ret i64 %r2097
L2098:
  store i64 0, ptr %t2038
  br label %L2041
L2041:
  store i64 1, ptr %t2099
  %r2100 = load i64, ptr %t2099
  %r2101 = call i64 @rt_st(i64 %r2100)
  store i64 %r2101, ptr %t2102
  store i64 2, ptr %t2103
  %r2104 = load i64, ptr %t2103
  %r2105 = call i64 @rt_st(i64 %r2104)
  store i64 %r2105, ptr %t2106
  %r2107 = load i64, ptr %t2102
  %r2108 = load i64, ptr %t2106
  %r2109 = icmp eq i64 %r2107, %r2108
  %r2110 = zext i1 %r2109 to i64
  store i64 %r2110, ptr %t2111
  %r2112 = load i64, ptr %t2111
  %r2113 = icmp ne i64 %r2112, 0
  store i64 zeroinitializer, ptr %t2114
  br i1 %r2113, label %L2115, label %L2117
L2115:
  store i64 2, ptr %t2118
  %r2119 = load i64, ptr %t2118
  %r2120 = call i64 @rt_st(i64 %r2119)
  store i64 %r2120, ptr %t2121
  store i64 2, ptr %t2122
  %r2123 = load i64, ptr %t2121
  %r2124 = load i64, ptr %t2122
  %r2125 = call i64 @rt_wmul(i64 %r2123, i64 %r2124, i64 7)
  store i64 %r2125, ptr %t2126
  %r2127 = load i64, ptr %t2126
  store i64 %r2127, ptr %t2128
  store i64 2, ptr %t2129
  %r2130 = load i64, ptr %t2129
  %r2131 = call i64 @rt_st(i64 %r2130)
  store i64 %r2131, ptr %t2132
  store i64 16, ptr %t2133
  %r2134 = load i64, ptr %t2132
  %r2135 = load i64, ptr %t2133
  %r2136 = icmp slt i64 %r2134, %r2135
  %r2137 = zext i1 %r2136 to i64
  store i64 %r2137, ptr %t2138
  %r2139 = load i64, ptr %t2138
  %r2140 = icmp ne i64 %r2139, 0
  store i64 zeroinitializer, ptr %t2141
  br i1 %r2140, label %L2142, label %L2144
L2142:
  store i64 16, ptr %t2145
  %r2146 = load i64, ptr %t2145
  store i64 %r2146, ptr %t2128
  store i64 0, ptr %t2141
  br label %L2144
L2144:
  %r2147 = load i64, ptr %t2128
  store i64 %r2147, ptr %t2148
  %r2149 = call i64 @rt_max_word()
  store i64 %r2149, ptr %t2150
  store i64 24, ptr %t2151
  %r2152 = load i64, ptr %t2150
  %r2153 = load i64, ptr %t2151
  %r2154 = call i64 @rt_wquotient(i64 %r2152, i64 %r2153, i64 7)
  store i64 %r2154, ptr %t2155
  %r2156 = load i64, ptr %t2148
  %r2157 = load i64, ptr %t2155
  %r2158 = icmp sgt i64 %r2156, %r2157
  %r2159 = zext i1 %r2158 to i64
  store i64 %r2159, ptr %t2160
  %r2161 = load i64, ptr %t2160
  %r2162 = icmp ne i64 %r2161, 0
  store i64 zeroinitializer, ptr %t2163
  br i1 %r2162, label %L2164, label %L2166
L2164:
  %r2167 = call i64 @rt_sv_fail()
  store i64 %r2167, ptr %t2168
  store i64 0, ptr %t2163
  br label %L2166
L2166:
  store i64 0, ptr %t2169
  %r2170 = load i64, ptr %t2169
  store i64 0, ptr %t2171
  %r2172 = load i64, ptr %t2171
  %r2173 = call i64 @rt_st(i64 %r2172)
  store i64 %r2173, ptr %t2174
  %r2175 = load i64, ptr %t2174
  %r2176 = load i64, ptr %t2128
  store i64 %r2176, ptr %t2177
  store i64 24, ptr %t2178
  %r2179 = load i64, ptr %t2177
  %r2180 = load i64, ptr %t2178
  %r2181 = call i64 @rt_wmul(i64 %r2179, i64 %r2180, i64 7)
  store i64 %r2181, ptr %t2182
  %r2183 = load i64, ptr %t2182
  %r2184 = call i64 @rt_resize(i64 %r2175,i64 %r2183)
  store i64 %r2184, ptr %t2185
  %r2186 = load i64, ptr %t2185
  %r2187 = call i64 @rt_set_st(i64 %r2170,i64 %r2186)
  store i64 %r2187, ptr %t2188
  store i64 2, ptr %t2189
  %r2190 = load i64, ptr %t2189
  %r2191 = load i64, ptr %t2128
  store i64 %r2191, ptr %t2192
  %r2193 = load i64, ptr %t2192
  %r2194 = call i64 @rt_set_st(i64 %r2190,i64 %r2193)
  store i64 %r2194, ptr %t2195
  store i64 0, ptr %t2114
  br label %L2117
L2117:
  store i64 1, ptr %t2196
  %r2197 = load i64, ptr %t2196
  %r2198 = call i64 @rt_st(i64 %r2197)
  store i64 %r2198, ptr %t2199
  %r2200 = load i64, ptr %t2199
  store i64 %r2200, ptr %t2201
  %r2202 = load i64, ptr %t2201
  store i64 %r2202, ptr %t2203
  %r2204 = load i64, ptr %t2203
  %r2205 = call i64 @rt_s_slot(i64 %r2204)
  store i64 %r2205, ptr %t2206
  %r2207 = load i64, ptr %t2206
  store i64 %r2207, ptr %t2208
  %r2209 = load i64, ptr %t2208
  store i64 %r2209, ptr %t2210
  %r2211 = load i64, ptr %t2210
  store i64 0, ptr %t2212
  %r2213 = load i64, ptr %t2212
  %r2214 = call i64 @rt_poke(i64 %r2211,i64 %r2213)
  store i64 %r2214, ptr %t2215
  %r2216 = load i64, ptr %t2208
  store i64 %r2216, ptr %t2217
  store i64 8, ptr %t2218
  %r2219 = load i64, ptr %t2217
  %r2220 = load i64, ptr %t2218
  %r2221 = call i64 @rt_wadd(i64 %r2219, i64 %r2220, i64 7)
  store i64 %r2221, ptr %t2222
  %r2223 = load i64, ptr %t2222
  store i64 0, ptr %t2224
  %r2225 = load i64, ptr %t2224
  %r2226 = call i64 @rt_poke(i64 %r2223,i64 %r2225)
  store i64 %r2226, ptr %t2227
  %r2228 = load i64, ptr %t2208
  store i64 %r2228, ptr %t2229
  store i64 16, ptr %t2230
  %r2231 = load i64, ptr %t2229
  %r2232 = load i64, ptr %t2230
  %r2233 = call i64 @rt_wadd(i64 %r2231, i64 %r2232, i64 7)
  store i64 %r2233, ptr %t2234
  %r2235 = load i64, ptr %t2234
  store i64 0, ptr %t2236
  %r2237 = load i64, ptr %t2236
  %r2238 = call i64 @rt_poke(i64 %r2235,i64 %r2237)
  store i64 %r2238, ptr %t2239
  store i64 1, ptr %t2240
  %r2241 = load i64, ptr %t2240
  %r2242 = load i64, ptr %t2201
  store i64 %r2242, ptr %t2243
  store i64 1, ptr %t2244
  %r2245 = load i64, ptr %t2243
  %r2246 = load i64, ptr %t2244
  %r2247 = call i64 @rt_wadd(i64 %r2245, i64 %r2246, i64 7)
  store i64 %r2247, ptr %t2248
  %r2249 = load i64, ptr %t2248
  %r2250 = call i64 @rt_set_st(i64 %r2241,i64 %r2249)
  store i64 %r2250, ptr %t2251
  %r2252 = load i64, ptr %t2201
  store i64 %r2252, ptr %t2253
  %r2254 = load i64, ptr %t2253
  ret i64 %r2254
}
define i64 @rt_sv_obj(i64 %a51) {
entry:
  %t2255 = alloca i64
  %t2257 = alloca i64
  %t2258 = alloca i64
  %t2263 = alloca i64
  %t2265 = alloca i64
  %t2271 = alloca i64
  %t2272 = alloca i64
  %t2275 = alloca i64
  %t2280 = alloca i64
  %t2289 = alloca i64
  %t2291 = alloca i64
  %t2293 = alloca i64
  %t2284 = alloca i64
  %t2295 = alloca i64
  %t2298 = alloca i64
  %t2300 = alloca i64
  %t2302 = alloca i64
  %t2303 = alloca i64
  %t2307 = alloca i64
  %t2310 = alloca i64
  %t2311 = alloca i64
  %t2316 = alloca i64
  %t2324 = alloca i64
  %t2326 = alloca i64
  %t2328 = alloca i64
  %t2319 = alloca i64
  %t2330 = alloca i64
  store i64 %a51, ptr %t2255
  %r2256 = load i64, ptr %t2255
  store i64 %r2256, ptr %t2257
  store i64 0, ptr %t2258
  %r2259 = load i64, ptr %t2257
  %r2260 = load i64, ptr %t2258
  %r2261 = icmp slt i64 %r2259, %r2260
  %r2262 = zext i1 %r2261 to i64
  store i64 %r2262, ptr %t2263
  %r2264 = load i64, ptr %t2263
  store i64 %r2264, ptr %t2265
  %r2266 = load i64, ptr %t2265
  %r2267 = icmp ne i64 %r2266, 0
  br i1 %r2267, label %L2269, label %L2268
L2268:
  %r2270 = load i64, ptr %t2255
  store i64 %r2270, ptr %t2271
  store i64 1, ptr %t2272
  %r2273 = load i64, ptr %t2272
  %r2274 = call i64 @rt_st(i64 %r2273)
  store i64 %r2274, ptr %t2275
  %r2276 = load i64, ptr %t2271
  %r2277 = load i64, ptr %t2275
  %r2278 = icmp sge i64 %r2276, %r2277
  %r2279 = zext i1 %r2278 to i64
  store i64 %r2279, ptr %t2280
  %r2281 = load i64, ptr %t2280
  store i64 %r2281, ptr %t2265
  br label %L2269
L2269:
  %r2282 = load i64, ptr %t2265
  %r2283 = icmp ne i64 %r2282, 0
  store i64 zeroinitializer, ptr %t2284
  br i1 %r2283, label %L2285, label %L2287
L2285:
  %r2288 = call i64 @rt_m_prefix()
  store i64 %r2288, ptr %t2289
  %r2290 = call i64 @rt_m_str_range()
  store i64 %r2290, ptr %t2291
  %r2292 = call i64 @rt_die()
  store i64 %r2292, ptr %t2293
  store i64 0, ptr %t2284
  br label %L2287
L2287:
  %r2294 = load i64, ptr %t2255
  store i64 %r2294, ptr %t2295
  %r2296 = load i64, ptr %t2295
  %r2297 = call i64 @rt_s_slot(i64 %r2296)
  store i64 %r2297, ptr %t2298
  %r2299 = load i64, ptr %t2298
  store i64 %r2299, ptr %t2300
  %r2301 = load i64, ptr %t2300
  store i64 %r2301, ptr %t2302
  store i64 8, ptr %t2303
  %r2304 = load i64, ptr %t2302
  %r2305 = load i64, ptr %t2303
  %r2306 = call i64 @rt_wadd(i64 %r2304, i64 %r2305, i64 7)
  store i64 %r2306, ptr %t2307
  %r2308 = load i64, ptr %t2307
  %r2309 = call i64 @rt_peek(i64 %r2308)
  store i64 %r2309, ptr %t2310
  store i64 -1, ptr %t2311
  %r2312 = load i64, ptr %t2310
  %r2313 = load i64, ptr %t2311
  %r2314 = icmp eq i64 %r2312, %r2313
  %r2315 = zext i1 %r2314 to i64
  store i64 %r2315, ptr %t2316
  %r2317 = load i64, ptr %t2316
  %r2318 = icmp ne i64 %r2317, 0
  store i64 zeroinitializer, ptr %t2319
  br i1 %r2318, label %L2320, label %L2322
L2320:
  %r2323 = call i64 @rt_m_prefix()
  store i64 %r2323, ptr %t2324
  %r2325 = call i64 @rt_m_str_freed()
  store i64 %r2325, ptr %t2326
  %r2327 = call i64 @rt_die()
  store i64 %r2327, ptr %t2328
  store i64 0, ptr %t2319
  br label %L2322
L2322:
  %r2329 = load i64, ptr %t2300
  store i64 %r2329, ptr %t2330
  %r2331 = load i64, ptr %t2330
  ret i64 %r2331
}
define i64 @rt_s_reserve(i64 %a52,i64 %a53) {
entry:
  %t2332 = alloca i64
  %t2333 = alloca i64
  %t2335 = alloca i64
  %t2337 = alloca i64
  %t2338 = alloca i64
  %t2342 = alloca i64
  %t2345 = alloca i64
  %t2350 = alloca i64
  %t2358 = alloca i64
  %t2359 = alloca i64
  %t2363 = alloca i64
  %t2366 = alloca i64
  %t2369 = alloca i64
  %t2371 = alloca i64
  %t2374 = alloca i64
  %t2376 = alloca i64
  %t2378 = alloca i64
  %t2379 = alloca i64
  %t2383 = alloca i64
  %t2386 = alloca i64
  %t2387 = alloca i64
  %t2391 = alloca i64
  %t2394 = alloca i64
  %t2397 = alloca i64
  %t2400 = alloca i64
  %t2403 = alloca i64
  %t2405 = alloca i64
  %t2406 = alloca i64
  %t2410 = alloca i64
  %t2413 = alloca i64
  %t2416 = alloca i64
  %t2353 = alloca i64
  store i64 %a52, ptr %t2332
  store i64 %a53, ptr %t2333
  %r2334 = load i64, ptr %t2333
  store i64 %r2334, ptr %t2335
  %r2336 = load i64, ptr %t2332
  store i64 %r2336, ptr %t2337
  store i64 8, ptr %t2338
  %r2339 = load i64, ptr %t2337
  %r2340 = load i64, ptr %t2338
  %r2341 = call i64 @rt_wadd(i64 %r2339, i64 %r2340, i64 7)
  store i64 %r2341, ptr %t2342
  %r2343 = load i64, ptr %t2342
  %r2344 = call i64 @rt_peek(i64 %r2343)
  store i64 %r2344, ptr %t2345
  %r2346 = load i64, ptr %t2335
  %r2347 = load i64, ptr %t2345
  %r2348 = icmp sgt i64 %r2346, %r2347
  %r2349 = zext i1 %r2348 to i64
  store i64 %r2349, ptr %t2350
  %r2351 = load i64, ptr %t2350
  %r2352 = icmp ne i64 %r2351, 0
  store i64 zeroinitializer, ptr %t2353
  br i1 %r2352, label %L2354, label %L2356
L2354:
  %r2357 = load i64, ptr %t2332
  store i64 %r2357, ptr %t2358
  store i64 8, ptr %t2359
  %r2360 = load i64, ptr %t2358
  %r2361 = load i64, ptr %t2359
  %r2362 = call i64 @rt_wadd(i64 %r2360, i64 %r2361, i64 7)
  store i64 %r2362, ptr %t2363
  %r2364 = load i64, ptr %t2363
  %r2365 = call i64 @rt_peek(i64 %r2364)
  store i64 %r2365, ptr %t2366
  %r2367 = load i64, ptr %t2366
  %r2368 = load i64, ptr %t2333
  store i64 %r2368, ptr %t2369
  %r2370 = load i64, ptr %t2369
  store i64 16, ptr %t2371
  %r2372 = load i64, ptr %t2371
  %r2373 = call i64 @rt_grown_cap(i64 %r2367,i64 %r2370,i64 %r2372)
  store i64 %r2373, ptr %t2374
  %r2375 = load i64, ptr %t2374
  store i64 %r2375, ptr %t2376
  %r2377 = load i64, ptr %t2332
  store i64 %r2377, ptr %t2378
  store i64 16, ptr %t2379
  %r2380 = load i64, ptr %t2378
  %r2381 = load i64, ptr %t2379
  %r2382 = call i64 @rt_wadd(i64 %r2380, i64 %r2381, i64 7)
  store i64 %r2382, ptr %t2383
  %r2384 = load i64, ptr %t2383
  %r2385 = load i64, ptr %t2332
  store i64 %r2385, ptr %t2386
  store i64 16, ptr %t2387
  %r2388 = load i64, ptr %t2386
  %r2389 = load i64, ptr %t2387
  %r2390 = call i64 @rt_wadd(i64 %r2388, i64 %r2389, i64 7)
  store i64 %r2390, ptr %t2391
  %r2392 = load i64, ptr %t2391
  %r2393 = call i64 @rt_peek(i64 %r2392)
  store i64 %r2393, ptr %t2394
  %r2395 = load i64, ptr %t2394
  %r2396 = load i64, ptr %t2376
  store i64 %r2396, ptr %t2397
  %r2398 = load i64, ptr %t2397
  %r2399 = call i64 @rt_resize(i64 %r2395,i64 %r2398)
  store i64 %r2399, ptr %t2400
  %r2401 = load i64, ptr %t2400
  %r2402 = call i64 @rt_poke(i64 %r2384,i64 %r2401)
  store i64 %r2402, ptr %t2403
  %r2404 = load i64, ptr %t2332
  store i64 %r2404, ptr %t2405
  store i64 8, ptr %t2406
  %r2407 = load i64, ptr %t2405
  %r2408 = load i64, ptr %t2406
  %r2409 = call i64 @rt_wadd(i64 %r2407, i64 %r2408, i64 7)
  store i64 %r2409, ptr %t2410
  %r2411 = load i64, ptr %t2410
  %r2412 = load i64, ptr %t2376
  store i64 %r2412, ptr %t2413
  %r2414 = load i64, ptr %t2413
  %r2415 = call i64 @rt_poke(i64 %r2411,i64 %r2414)
  store i64 %r2415, ptr %t2416
  store i64 0, ptr %t2353
  br label %L2356
L2356:
  %r2417 = load i64, ptr %t2353
  ret i64 %r2417
}
define i64 @rt_str_free(i64 %a54) {
entry:
  %t2418 = alloca i64
  %t2420 = alloca i64
  %t2421 = alloca i64
  %t2426 = alloca i64
  %t2433 = alloca i64
  %t2429 = alloca i64
  %t2437 = alloca i64
  %t2440 = alloca i64
  %t2442 = alloca i64
  %t2444 = alloca i64
  %t2445 = alloca i64
  %t2449 = alloca i64
  %t2452 = alloca i64
  %t2456 = alloca i64
  %t2457 = alloca i64
  %t2461 = alloca i64
  %t2463 = alloca i64
  %t2466 = alloca i64
  %t2468 = alloca i64
  %t2469 = alloca i64
  %t2473 = alloca i64
  %t2475 = alloca i64
  %t2478 = alloca i64
  %t2480 = alloca i64
  %t2482 = alloca i64
  %t2485 = alloca i64
  %t2486 = alloca i64
  %t2490 = alloca i64
  %t2493 = alloca i64
  %t2494 = alloca i64
  %t2497 = alloca i64
  %t2498 = alloca i64
  %t2502 = alloca i64
  %t2505 = alloca i64
  %t2506 = alloca i64
  %t2508 = alloca i64
  %t2511 = alloca i64
  %t2512 = alloca i64
  %t2516 = alloca i64
  %t2519 = alloca i64
  %t2520 = alloca i64
  store i64 %a54, ptr %t2418
  %r2419 = load i64, ptr %t2418
  store i64 %r2419, ptr %t2420
  store i64 -1, ptr %t2421
  %r2422 = load i64, ptr %t2420
  %r2423 = load i64, ptr %t2421
  %r2424 = icmp eq i64 %r2422, %r2423
  %r2425 = zext i1 %r2424 to i64
  store i64 %r2425, ptr %t2426
  %r2427 = load i64, ptr %t2426
  %r2428 = icmp ne i64 %r2427, 0
  store i64 zeroinitializer, ptr %t2429
  br i1 %r2428, label %L2430, label %L2432
L2430:
  store i64 0, ptr %t2433
  %r2434 = load i64, ptr %t2433
  ret i64 %r2434
L2435:
  store i64 0, ptr %t2429
  br label %L2432
L2432:
  %r2436 = load i64, ptr %t2418
  store i64 %r2436, ptr %t2437
  %r2438 = load i64, ptr %t2437
  %r2439 = call i64 @rt_sv_obj(i64 %r2438)
  store i64 %r2439, ptr %t2440
  %r2441 = load i64, ptr %t2440
  store i64 %r2441, ptr %t2442
  %r2443 = load i64, ptr %t2442
  store i64 %r2443, ptr %t2444
  store i64 16, ptr %t2445
  %r2446 = load i64, ptr %t2444
  %r2447 = load i64, ptr %t2445
  %r2448 = call i64 @rt_wadd(i64 %r2446, i64 %r2447, i64 7)
  store i64 %r2448, ptr %t2449
  %r2450 = load i64, ptr %t2449
  %r2451 = call i64 @rt_peek(i64 %r2450)
  store i64 %r2451, ptr %t2452
  %r2453 = load i64, ptr %t2452
  %r2454 = load i64, ptr %t2452
  call void @free(i64 %r2454)
  %r2455 = load i64, ptr %t2442
  store i64 %r2455, ptr %t2456
  store i64 16, ptr %t2457
  %r2458 = load i64, ptr %t2456
  %r2459 = load i64, ptr %t2457
  %r2460 = call i64 @rt_wadd(i64 %r2458, i64 %r2459, i64 7)
  store i64 %r2460, ptr %t2461
  %r2462 = load i64, ptr %t2461
  store i64 0, ptr %t2463
  %r2464 = load i64, ptr %t2463
  %r2465 = call i64 @rt_poke(i64 %r2462,i64 %r2464)
  store i64 %r2465, ptr %t2466
  %r2467 = load i64, ptr %t2442
  store i64 %r2467, ptr %t2468
  store i64 8, ptr %t2469
  %r2470 = load i64, ptr %t2468
  %r2471 = load i64, ptr %t2469
  %r2472 = call i64 @rt_wadd(i64 %r2470, i64 %r2471, i64 7)
  store i64 %r2472, ptr %t2473
  %r2474 = load i64, ptr %t2473
  store i64 -1, ptr %t2475
  %r2476 = load i64, ptr %t2475
  %r2477 = call i64 @rt_poke(i64 %r2474,i64 %r2476)
  store i64 %r2477, ptr %t2478
  %r2479 = load i64, ptr %t2442
  store i64 %r2479, ptr %t2480
  %r2481 = load i64, ptr %t2480
  store i64 3, ptr %t2482
  %r2483 = load i64, ptr %t2482
  %r2484 = call i64 @rt_st(i64 %r2483)
  store i64 %r2484, ptr %t2485
  store i64 1, ptr %t2486
  %r2487 = load i64, ptr %t2485
  %r2488 = load i64, ptr %t2486
  %r2489 = call i64 @rt_wsub(i64 %r2487, i64 %r2488, i64 7)
  store i64 %r2489, ptr %t2490
  %r2491 = load i64, ptr %t2490
  %r2492 = call i64 @rt_poke(i64 %r2481,i64 %r2491)
  store i64 %r2492, ptr %t2493
  store i64 3, ptr %t2494
  %r2495 = load i64, ptr %t2494
  %r2496 = load i64, ptr %t2418
  store i64 %r2496, ptr %t2497
  store i64 1, ptr %t2498
  %r2499 = load i64, ptr %t2497
  %r2500 = load i64, ptr %t2498
  %r2501 = call i64 @rt_wadd(i64 %r2499, i64 %r2500, i64 7)
  store i64 %r2501, ptr %t2502
  %r2503 = load i64, ptr %t2502
  %r2504 = call i64 @rt_set_st(i64 %r2495,i64 %r2503)
  store i64 %r2504, ptr %t2505
  store i64 4, ptr %t2506
  %r2507 = load i64, ptr %t2506
  store i64 4, ptr %t2508
  %r2509 = load i64, ptr %t2508
  %r2510 = call i64 @rt_st(i64 %r2509)
  store i64 %r2510, ptr %t2511
  store i64 1, ptr %t2512
  %r2513 = load i64, ptr %t2511
  %r2514 = load i64, ptr %t2512
  %r2515 = call i64 @rt_wsub(i64 %r2513, i64 %r2514, i64 7)
  store i64 %r2515, ptr %t2516
  %r2517 = load i64, ptr %t2516
  %r2518 = call i64 @rt_set_st(i64 %r2507,i64 %r2517)
  store i64 %r2518, ptr %t2519
  store i64 0, ptr %t2520
  %r2521 = load i64, ptr %t2520
  ret i64 %r2521
}
define i64 @rt_str_new() {
entry:
  %t2523 = alloca i64
  %r2522 = call i64 @rt_sv_handle()
  store i64 %r2522, ptr %t2523
  %r2524 = load i64, ptr %t2523
  ret i64 %r2524
}
define i64 @rt_str_copy(i64 %a55) {
entry:
  %t2525 = alloca i64
  %t2527 = alloca i64
  %t2530 = alloca i64
  %t2533 = alloca i64
  %t2535 = alloca i64
  %t2537 = alloca i64
  %t2539 = alloca i64
  %t2541 = alloca i64
  %t2542 = alloca i64
  %t2547 = alloca i64
  %t2555 = alloca i64
  %t2558 = alloca i64
  %t2560 = alloca i64
  %t2562 = alloca i64
  %t2565 = alloca i64
  %t2568 = alloca i64
  %t2570 = alloca i64
  %t2571 = alloca i64
  %t2575 = alloca i64
  %t2578 = alloca i64
  %t2581 = alloca i64
  %t2584 = alloca i64
  %t2585 = alloca i64
  %t2589 = alloca i64
  %t2592 = alloca i64
  %t2595 = alloca i64
  %t2601 = alloca i64
  %t2603 = alloca i64
  %t2606 = alloca i64
  %t2609 = alloca i64
  %t2550 = alloca i64
  %t2611 = alloca i64
  store i64 %a55, ptr %t2525
  %r2526 = load i64, ptr %t2525
  store i64 %r2526, ptr %t2527
  %r2528 = load i64, ptr %t2527
  %r2529 = call i64 @rt_sv_obj(i64 %r2528)
  store i64 %r2529, ptr %t2530
  %r2531 = load i64, ptr %t2530
  %r2532 = call i64 @rt_peek(i64 %r2531)
  store i64 %r2532, ptr %t2533
  %r2534 = load i64, ptr %t2533
  store i64 %r2534, ptr %t2535
  %r2536 = call i64 @rt_sv_handle()
  store i64 %r2536, ptr %t2537
  %r2538 = load i64, ptr %t2537
  store i64 %r2538, ptr %t2539
  %r2540 = load i64, ptr %t2535
  store i64 %r2540, ptr %t2541
  store i64 0, ptr %t2542
  %r2543 = load i64, ptr %t2541
  %r2544 = load i64, ptr %t2542
  %r2545 = icmp sgt i64 %r2543, %r2544
  %r2546 = zext i1 %r2545 to i64
  store i64 %r2546, ptr %t2547
  %r2548 = load i64, ptr %t2547
  %r2549 = icmp ne i64 %r2548, 0
  store i64 zeroinitializer, ptr %t2550
  br i1 %r2549, label %L2551, label %L2553
L2551:
  %r2554 = load i64, ptr %t2539
  store i64 %r2554, ptr %t2555
  %r2556 = load i64, ptr %t2555
  %r2557 = call i64 @rt_sv_obj(i64 %r2556)
  store i64 %r2557, ptr %t2558
  %r2559 = load i64, ptr %t2558
  store i64 %r2559, ptr %t2560
  %r2561 = load i64, ptr %t2560
  store i64 %r2561, ptr %t2562
  %r2563 = load i64, ptr %t2562
  %r2564 = load i64, ptr %t2535
  store i64 %r2564, ptr %t2565
  %r2566 = load i64, ptr %t2565
  %r2567 = call i64 @rt_s_reserve(i64 %r2563,i64 %r2566)
  store i64 %r2567, ptr %t2568
  %r2569 = load i64, ptr %t2560
  store i64 %r2569, ptr %t2570
  store i64 16, ptr %t2571
  %r2572 = load i64, ptr %t2570
  %r2573 = load i64, ptr %t2571
  %r2574 = call i64 @rt_wadd(i64 %r2572, i64 %r2573, i64 7)
  store i64 %r2574, ptr %t2575
  %r2576 = load i64, ptr %t2575
  %r2577 = call i64 @rt_peek(i64 %r2576)
  store i64 %r2577, ptr %t2578
  %r2579 = load i64, ptr %t2578
  %r2580 = load i64, ptr %t2525
  store i64 %r2580, ptr %t2581
  %r2582 = load i64, ptr %t2581
  %r2583 = call i64 @rt_sv_obj(i64 %r2582)
  store i64 %r2583, ptr %t2584
  store i64 16, ptr %t2585
  %r2586 = load i64, ptr %t2584
  %r2587 = load i64, ptr %t2585
  %r2588 = call i64 @rt_wadd(i64 %r2586, i64 %r2587, i64 7)
  store i64 %r2588, ptr %t2589
  %r2590 = load i64, ptr %t2589
  %r2591 = call i64 @rt_peek(i64 %r2590)
  store i64 %r2591, ptr %t2592
  %r2593 = load i64, ptr %t2592
  %r2594 = load i64, ptr %t2535
  store i64 %r2594, ptr %t2595
  %r2596 = load i64, ptr %t2595
  %r2597 = load i64, ptr %t2578
  %r2598 = load i64, ptr %t2592
  %r2599 = load i64, ptr %t2595
  %r2600 = call i64 @memcpy(i64 %r2597, i64 %r2598, i64 %r2599)
  store i64 %r2600, ptr %t2601
  %r2602 = load i64, ptr %t2560
  store i64 %r2602, ptr %t2603
  %r2604 = load i64, ptr %t2603
  %r2605 = load i64, ptr %t2535
  store i64 %r2605, ptr %t2606
  %r2607 = load i64, ptr %t2606
  %r2608 = call i64 @rt_poke(i64 %r2604,i64 %r2607)
  store i64 %r2608, ptr %t2609
  store i64 0, ptr %t2550
  br label %L2553
L2553:
  %r2610 = load i64, ptr %t2539
  store i64 %r2610, ptr %t2611
  %r2612 = load i64, ptr %t2611
  ret i64 %r2612
}
define i64 @rt_str_push_byte(i64 %a56,i64 %a57) {
entry:
  %t2613 = alloca i64
  %t2614 = alloca i64
  %t2616 = alloca i64
  %t2619 = alloca i64
  %t2621 = alloca i64
  %t2623 = alloca i64
  %t2626 = alloca i64
  %t2628 = alloca i64
  %t2630 = alloca i64
  %t2633 = alloca i64
  %t2634 = alloca i64
  %t2638 = alloca i64
  %t2641 = alloca i64
  %t2643 = alloca i64
  %t2644 = alloca i64
  %t2648 = alloca i64
  %t2651 = alloca i64
  %t2653 = alloca i64
  %t2657 = alloca i64
  %t2660 = alloca i64
  %t2663 = alloca i64
  %t2665 = alloca i64
  %t2668 = alloca i64
  %t2669 = alloca i64
  %t2673 = alloca i64
  %t2676 = alloca i64
  %t2677 = alloca i64
  store i64 %a56, ptr %t2613
  store i64 %a57, ptr %t2614
  %r2615 = load i64, ptr %t2613
  store i64 %r2615, ptr %t2616
  %r2617 = load i64, ptr %t2616
  %r2618 = call i64 @rt_sv_obj(i64 %r2617)
  store i64 %r2618, ptr %t2619
  %r2620 = load i64, ptr %t2619
  store i64 %r2620, ptr %t2621
  %r2622 = load i64, ptr %t2621
  store i64 %r2622, ptr %t2623
  %r2624 = load i64, ptr %t2623
  %r2625 = call i64 @rt_peek(i64 %r2624)
  store i64 %r2625, ptr %t2626
  %r2627 = load i64, ptr %t2626
  store i64 %r2627, ptr %t2628
  %r2629 = load i64, ptr %t2621
  store i64 %r2629, ptr %t2630
  %r2631 = load i64, ptr %t2630
  %r2632 = load i64, ptr %t2628
  store i64 %r2632, ptr %t2633
  store i64 1, ptr %t2634
  %r2635 = load i64, ptr %t2633
  %r2636 = load i64, ptr %t2634
  %r2637 = call i64 @rt_wadd(i64 %r2635, i64 %r2636, i64 7)
  store i64 %r2637, ptr %t2638
  %r2639 = load i64, ptr %t2638
  %r2640 = call i64 @rt_s_reserve(i64 %r2631,i64 %r2639)
  store i64 %r2640, ptr %t2641
  %r2642 = load i64, ptr %t2621
  store i64 %r2642, ptr %t2643
  store i64 16, ptr %t2644
  %r2645 = load i64, ptr %t2643
  %r2646 = load i64, ptr %t2644
  %r2647 = call i64 @rt_wadd(i64 %r2645, i64 %r2646, i64 7)
  store i64 %r2647, ptr %t2648
  %r2649 = load i64, ptr %t2648
  %r2650 = call i64 @rt_peek(i64 %r2649)
  store i64 %r2650, ptr %t2651
  %r2652 = load i64, ptr %t2628
  store i64 %r2652, ptr %t2653
  %r2654 = load i64, ptr %t2651
  %r2655 = load i64, ptr %t2653
  %r2656 = call i64 @rt_wadd(i64 %r2654, i64 %r2655, i64 7)
  store i64 %r2656, ptr %t2657
  %r2658 = load i64, ptr %t2657
  %r2659 = load i64, ptr %t2614
  store i64 %r2659, ptr %t2660
  %r2661 = load i64, ptr %t2660
  %r2662 = call i64 @rt_poke8(i64 %r2658,i64 %r2661)
  store i64 %r2662, ptr %t2663
  %r2664 = load i64, ptr %t2621
  store i64 %r2664, ptr %t2665
  %r2666 = load i64, ptr %t2665
  %r2667 = load i64, ptr %t2628
  store i64 %r2667, ptr %t2668
  store i64 1, ptr %t2669
  %r2670 = load i64, ptr %t2668
  %r2671 = load i64, ptr %t2669
  %r2672 = call i64 @rt_wadd(i64 %r2670, i64 %r2671, i64 7)
  store i64 %r2672, ptr %t2673
  %r2674 = load i64, ptr %t2673
  %r2675 = call i64 @rt_poke(i64 %r2666,i64 %r2674)
  store i64 %r2675, ptr %t2676
  store i64 0, ptr %t2677
  %r2678 = load i64, ptr %t2677
  ret i64 %r2678
}
define i64 @rt_str_push_char(i64 %a58,i64 %a59) {
entry:
  %t2679 = alloca i64
  %t2680 = alloca i64
  %t2682 = alloca i64
  %t2683 = alloca i64
  %t2688 = alloca i64
  %t2696 = alloca i64
  %t2699 = alloca i64
  %t2702 = alloca i64
  %t2704 = alloca i64
  %t2705 = alloca i64
  %t2710 = alloca i64
  %t2718 = alloca i64
  %t2720 = alloca i64
  %t2722 = alloca i64
  %t2723 = alloca i64
  %t2727 = alloca i64
  %t2731 = alloca i64
  %t2734 = alloca i64
  %t2736 = alloca i64
  %t2738 = alloca i64
  %t2740 = alloca i64
  %t2741 = alloca i64
  %t2745 = alloca i64
  %t2749 = alloca i64
  %t2752 = alloca i64
  %t2754 = alloca i64
  %t2755 = alloca i64
  %t2760 = alloca i64
  %t2768 = alloca i64
  %t2770 = alloca i64
  %t2772 = alloca i64
  %t2773 = alloca i64
  %t2777 = alloca i64
  %t2781 = alloca i64
  %t2784 = alloca i64
  %t2786 = alloca i64
  %t2788 = alloca i64
  %t2790 = alloca i64
  %t2791 = alloca i64
  %t2795 = alloca i64
  %t2796 = alloca i64
  %t2800 = alloca i64
  %t2804 = alloca i64
  %t2807 = alloca i64
  %t2809 = alloca i64
  %t2811 = alloca i64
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
  %t2845 = alloca i64
  %t2847 = alloca i64
  %t2849 = alloca i64
  %t2850 = alloca i64
  %t2854 = alloca i64
  %t2855 = alloca i64
  %t2859 = alloca i64
  %t2863 = alloca i64
  %t2866 = alloca i64
  %t2868 = alloca i64
  %t2870 = alloca i64
  %t2872 = alloca i64
  %t2873 = alloca i64
  %t2877 = alloca i64
  %t2878 = alloca i64
  %t2882 = alloca i64
  %t2886 = alloca i64
  %t2889 = alloca i64
  %t2891 = alloca i64
  %t2893 = alloca i64
  %t2895 = alloca i64
  %t2896 = alloca i64
  %t2900 = alloca i64
  %t2904 = alloca i64
  %t2907 = alloca i64
  %t2763 = alloca i64
  %t2713 = alloca i64
  %t2691 = alloca i64
  %t2910 = alloca i64
  store i64 %a58, ptr %t2679
  store i64 %a59, ptr %t2680
  %r2681 = load i64, ptr %t2680
  store i64 %r2681, ptr %t2682
  store i64 128, ptr %t2683
  %r2684 = load i64, ptr %t2682
  %r2685 = load i64, ptr %t2683
  %r2686 = icmp slt i64 %r2684, %r2685
  %r2687 = zext i1 %r2686 to i64
  store i64 %r2687, ptr %t2688
  %r2689 = load i64, ptr %t2688
  %r2690 = icmp ne i64 %r2689, 0
  store i64 zeroinitializer, ptr %t2691
  br i1 %r2690, label %L2692, label %L2693
L2692:
  %r2695 = load i64, ptr %t2679
  store i64 %r2695, ptr %t2696
  %r2697 = load i64, ptr %t2696
  %r2698 = load i64, ptr %t2680
  store i64 %r2698, ptr %t2699
  %r2700 = load i64, ptr %t2699
  %r2701 = call i64 @rt_str_push_byte(i64 %r2697,i64 %r2700)
  store i64 %r2701, ptr %t2702
  store i64 0, ptr %t2691
  br label %L2694
L2693:
  %r2703 = load i64, ptr %t2680
  store i64 %r2703, ptr %t2704
  store i64 2048, ptr %t2705
  %r2706 = load i64, ptr %t2704
  %r2707 = load i64, ptr %t2705
  %r2708 = icmp slt i64 %r2706, %r2707
  %r2709 = zext i1 %r2708 to i64
  store i64 %r2709, ptr %t2710
  %r2711 = load i64, ptr %t2710
  %r2712 = icmp ne i64 %r2711, 0
  store i64 zeroinitializer, ptr %t2713
  br i1 %r2712, label %L2714, label %L2715
L2714:
  %r2717 = load i64, ptr %t2679
  store i64 %r2717, ptr %t2718
  %r2719 = load i64, ptr %t2718
  store i64 192, ptr %t2720
  %r2721 = load i64, ptr %t2680
  store i64 %r2721, ptr %t2722
  store i64 64, ptr %t2723
  %r2724 = load i64, ptr %t2722
  %r2725 = load i64, ptr %t2723
  %r2726 = call i64 @rt_wquotient(i64 %r2724, i64 %r2725, i64 7)
  store i64 %r2726, ptr %t2727
  %r2728 = load i64, ptr %t2720
  %r2729 = load i64, ptr %t2727
  %r2730 = call i64 @rt_wadd(i64 %r2728, i64 %r2729, i64 7)
  store i64 %r2730, ptr %t2731
  %r2732 = load i64, ptr %t2731
  %r2733 = call i64 @rt_str_push_byte(i64 %r2719,i64 %r2732)
  store i64 %r2733, ptr %t2734
  %r2735 = load i64, ptr %t2679
  store i64 %r2735, ptr %t2736
  %r2737 = load i64, ptr %t2736
  store i64 128, ptr %t2738
  %r2739 = load i64, ptr %t2680
  store i64 %r2739, ptr %t2740
  store i64 64, ptr %t2741
  %r2742 = load i64, ptr %t2740
  %r2743 = load i64, ptr %t2741
  %r2744 = call i64 @rt_wremainder(i64 %r2742, i64 %r2743, i64 7)
  store i64 %r2744, ptr %t2745
  %r2746 = load i64, ptr %t2738
  %r2747 = load i64, ptr %t2745
  %r2748 = call i64 @rt_wadd(i64 %r2746, i64 %r2747, i64 7)
  store i64 %r2748, ptr %t2749
  %r2750 = load i64, ptr %t2749
  %r2751 = call i64 @rt_str_push_byte(i64 %r2737,i64 %r2750)
  store i64 %r2751, ptr %t2752
  store i64 0, ptr %t2713
  br label %L2716
L2715:
  %r2753 = load i64, ptr %t2680
  store i64 %r2753, ptr %t2754
  store i64 65536, ptr %t2755
  %r2756 = load i64, ptr %t2754
  %r2757 = load i64, ptr %t2755
  %r2758 = icmp slt i64 %r2756, %r2757
  %r2759 = zext i1 %r2758 to i64
  store i64 %r2759, ptr %t2760
  %r2761 = load i64, ptr %t2760
  %r2762 = icmp ne i64 %r2761, 0
  store i64 zeroinitializer, ptr %t2763
  br i1 %r2762, label %L2764, label %L2765
L2764:
  %r2767 = load i64, ptr %t2679
  store i64 %r2767, ptr %t2768
  %r2769 = load i64, ptr %t2768
  store i64 224, ptr %t2770
  %r2771 = load i64, ptr %t2680
  store i64 %r2771, ptr %t2772
  store i64 4096, ptr %t2773
  %r2774 = load i64, ptr %t2772
  %r2775 = load i64, ptr %t2773
  %r2776 = call i64 @rt_wquotient(i64 %r2774, i64 %r2775, i64 7)
  store i64 %r2776, ptr %t2777
  %r2778 = load i64, ptr %t2770
  %r2779 = load i64, ptr %t2777
  %r2780 = call i64 @rt_wadd(i64 %r2778, i64 %r2779, i64 7)
  store i64 %r2780, ptr %t2781
  %r2782 = load i64, ptr %t2781
  %r2783 = call i64 @rt_str_push_byte(i64 %r2769,i64 %r2782)
  store i64 %r2783, ptr %t2784
  %r2785 = load i64, ptr %t2679
  store i64 %r2785, ptr %t2786
  %r2787 = load i64, ptr %t2786
  store i64 128, ptr %t2788
  %r2789 = load i64, ptr %t2680
  store i64 %r2789, ptr %t2790
  store i64 64, ptr %t2791
  %r2792 = load i64, ptr %t2790
  %r2793 = load i64, ptr %t2791
  %r2794 = call i64 @rt_wquotient(i64 %r2792, i64 %r2793, i64 7)
  store i64 %r2794, ptr %t2795
  store i64 64, ptr %t2796
  %r2797 = load i64, ptr %t2795
  %r2798 = load i64, ptr %t2796
  %r2799 = call i64 @rt_wremainder(i64 %r2797, i64 %r2798, i64 7)
  store i64 %r2799, ptr %t2800
  %r2801 = load i64, ptr %t2788
  %r2802 = load i64, ptr %t2800
  %r2803 = call i64 @rt_wadd(i64 %r2801, i64 %r2802, i64 7)
  store i64 %r2803, ptr %t2804
  %r2805 = load i64, ptr %t2804
  %r2806 = call i64 @rt_str_push_byte(i64 %r2787,i64 %r2805)
  store i64 %r2806, ptr %t2807
  %r2808 = load i64, ptr %t2679
  store i64 %r2808, ptr %t2809
  %r2810 = load i64, ptr %t2809
  store i64 128, ptr %t2811
  %r2812 = load i64, ptr %t2680
  store i64 %r2812, ptr %t2813
  store i64 64, ptr %t2814
  %r2815 = load i64, ptr %t2813
  %r2816 = load i64, ptr %t2814
  %r2817 = call i64 @rt_wremainder(i64 %r2815, i64 %r2816, i64 7)
  store i64 %r2817, ptr %t2818
  %r2819 = load i64, ptr %t2811
  %r2820 = load i64, ptr %t2818
  %r2821 = call i64 @rt_wadd(i64 %r2819, i64 %r2820, i64 7)
  store i64 %r2821, ptr %t2822
  %r2823 = load i64, ptr %t2822
  %r2824 = call i64 @rt_str_push_byte(i64 %r2810,i64 %r2823)
  store i64 %r2824, ptr %t2825
  store i64 0, ptr %t2763
  br label %L2766
L2765:
  %r2826 = load i64, ptr %t2679
  store i64 %r2826, ptr %t2827
  %r2828 = load i64, ptr %t2827
  store i64 240, ptr %t2829
  %r2830 = load i64, ptr %t2680
  store i64 %r2830, ptr %t2831
  store i64 262144, ptr %t2832
  %r2833 = load i64, ptr %t2831
  %r2834 = load i64, ptr %t2832
  %r2835 = call i64 @rt_wquotient(i64 %r2833, i64 %r2834, i64 7)
  store i64 %r2835, ptr %t2836
  %r2837 = load i64, ptr %t2829
  %r2838 = load i64, ptr %t2836
  %r2839 = call i64 @rt_wadd(i64 %r2837, i64 %r2838, i64 7)
  store i64 %r2839, ptr %t2840
  %r2841 = load i64, ptr %t2840
  %r2842 = call i64 @rt_str_push_byte(i64 %r2828,i64 %r2841)
  store i64 %r2842, ptr %t2843
  %r2844 = load i64, ptr %t2679
  store i64 %r2844, ptr %t2845
  %r2846 = load i64, ptr %t2845
  store i64 128, ptr %t2847
  %r2848 = load i64, ptr %t2680
  store i64 %r2848, ptr %t2849
  store i64 4096, ptr %t2850
  %r2851 = load i64, ptr %t2849
  %r2852 = load i64, ptr %t2850
  %r2853 = call i64 @rt_wquotient(i64 %r2851, i64 %r2852, i64 7)
  store i64 %r2853, ptr %t2854
  store i64 64, ptr %t2855
  %r2856 = load i64, ptr %t2854
  %r2857 = load i64, ptr %t2855
  %r2858 = call i64 @rt_wremainder(i64 %r2856, i64 %r2857, i64 7)
  store i64 %r2858, ptr %t2859
  %r2860 = load i64, ptr %t2847
  %r2861 = load i64, ptr %t2859
  %r2862 = call i64 @rt_wadd(i64 %r2860, i64 %r2861, i64 7)
  store i64 %r2862, ptr %t2863
  %r2864 = load i64, ptr %t2863
  %r2865 = call i64 @rt_str_push_byte(i64 %r2846,i64 %r2864)
  store i64 %r2865, ptr %t2866
  %r2867 = load i64, ptr %t2679
  store i64 %r2867, ptr %t2868
  %r2869 = load i64, ptr %t2868
  store i64 128, ptr %t2870
  %r2871 = load i64, ptr %t2680
  store i64 %r2871, ptr %t2872
  store i64 64, ptr %t2873
  %r2874 = load i64, ptr %t2872
  %r2875 = load i64, ptr %t2873
  %r2876 = call i64 @rt_wquotient(i64 %r2874, i64 %r2875, i64 7)
  store i64 %r2876, ptr %t2877
  store i64 64, ptr %t2878
  %r2879 = load i64, ptr %t2877
  %r2880 = load i64, ptr %t2878
  %r2881 = call i64 @rt_wremainder(i64 %r2879, i64 %r2880, i64 7)
  store i64 %r2881, ptr %t2882
  %r2883 = load i64, ptr %t2870
  %r2884 = load i64, ptr %t2882
  %r2885 = call i64 @rt_wadd(i64 %r2883, i64 %r2884, i64 7)
  store i64 %r2885, ptr %t2886
  %r2887 = load i64, ptr %t2886
  %r2888 = call i64 @rt_str_push_byte(i64 %r2869,i64 %r2887)
  store i64 %r2888, ptr %t2889
  %r2890 = load i64, ptr %t2679
  store i64 %r2890, ptr %t2891
  %r2892 = load i64, ptr %t2891
  store i64 128, ptr %t2893
  %r2894 = load i64, ptr %t2680
  store i64 %r2894, ptr %t2895
  store i64 64, ptr %t2896
  %r2897 = load i64, ptr %t2895
  %r2898 = load i64, ptr %t2896
  %r2899 = call i64 @rt_wremainder(i64 %r2897, i64 %r2898, i64 7)
  store i64 %r2899, ptr %t2900
  %r2901 = load i64, ptr %t2893
  %r2902 = load i64, ptr %t2900
  %r2903 = call i64 @rt_wadd(i64 %r2901, i64 %r2902, i64 7)
  store i64 %r2903, ptr %t2904
  %r2905 = load i64, ptr %t2904
  %r2906 = call i64 @rt_str_push_byte(i64 %r2892,i64 %r2905)
  store i64 %r2906, ptr %t2907
  store i64 0, ptr %t2763
  br label %L2766
L2766:
  %r2908 = load i64, ptr %t2763
  store i64 %r2908, ptr %t2713
  br label %L2716
L2716:
  %r2909 = load i64, ptr %t2713
  store i64 %r2909, ptr %t2691
  br label %L2694
L2694:
  store i64 0, ptr %t2910
  %r2911 = load i64, ptr %t2910
  ret i64 %r2911
}
define i64 @rt_str_len(i64 %a60) {
entry:
  %t2912 = alloca i64
  %t2914 = alloca i64
  %t2917 = alloca i64
  %t2920 = alloca i64
  store i64 %a60, ptr %t2912
  %r2913 = load i64, ptr %t2912
  store i64 %r2913, ptr %t2914
  %r2915 = load i64, ptr %t2914
  %r2916 = call i64 @rt_sv_obj(i64 %r2915)
  store i64 %r2916, ptr %t2917
  %r2918 = load i64, ptr %t2917
  %r2919 = call i64 @rt_peek(i64 %r2918)
  store i64 %r2919, ptr %t2920
  %r2921 = load i64, ptr %t2920
  ret i64 %r2921
}
define i64 @rt_str_cstr(i64 %a61) {
entry:
  %t2922 = alloca i64
  %t2924 = alloca i64
  %t2927 = alloca i64
  %t2929 = alloca i64
  %t2931 = alloca i64
  %t2934 = alloca i64
  %t2937 = alloca i64
  %t2938 = alloca i64
  %t2942 = alloca i64
  %t2945 = alloca i64
  %t2947 = alloca i64
  %t2948 = alloca i64
  %t2952 = alloca i64
  %t2955 = alloca i64
  %t2957 = alloca i64
  %t2960 = alloca i64
  %t2964 = alloca i64
  %t2966 = alloca i64
  %t2969 = alloca i64
  %t2971 = alloca i64
  %t2972 = alloca i64
  %t2976 = alloca i64
  %t2979 = alloca i64
  store i64 %a61, ptr %t2922
  %r2923 = load i64, ptr %t2922
  store i64 %r2923, ptr %t2924
  %r2925 = load i64, ptr %t2924
  %r2926 = call i64 @rt_sv_obj(i64 %r2925)
  store i64 %r2926, ptr %t2927
  %r2928 = load i64, ptr %t2927
  store i64 %r2928, ptr %t2929
  %r2930 = load i64, ptr %t2929
  store i64 %r2930, ptr %t2931
  %r2932 = load i64, ptr %t2931
  %r2933 = load i64, ptr %t2929
  store i64 %r2933, ptr %t2934
  %r2935 = load i64, ptr %t2934
  %r2936 = call i64 @rt_peek(i64 %r2935)
  store i64 %r2936, ptr %t2937
  store i64 1, ptr %t2938
  %r2939 = load i64, ptr %t2937
  %r2940 = load i64, ptr %t2938
  %r2941 = call i64 @rt_wadd(i64 %r2939, i64 %r2940, i64 7)
  store i64 %r2941, ptr %t2942
  %r2943 = load i64, ptr %t2942
  %r2944 = call i64 @rt_s_reserve(i64 %r2932,i64 %r2943)
  store i64 %r2944, ptr %t2945
  %r2946 = load i64, ptr %t2929
  store i64 %r2946, ptr %t2947
  store i64 16, ptr %t2948
  %r2949 = load i64, ptr %t2947
  %r2950 = load i64, ptr %t2948
  %r2951 = call i64 @rt_wadd(i64 %r2949, i64 %r2950, i64 7)
  store i64 %r2951, ptr %t2952
  %r2953 = load i64, ptr %t2952
  %r2954 = call i64 @rt_peek(i64 %r2953)
  store i64 %r2954, ptr %t2955
  %r2956 = load i64, ptr %t2929
  store i64 %r2956, ptr %t2957
  %r2958 = load i64, ptr %t2957
  %r2959 = call i64 @rt_peek(i64 %r2958)
  store i64 %r2959, ptr %t2960
  %r2961 = load i64, ptr %t2955
  %r2962 = load i64, ptr %t2960
  %r2963 = call i64 @rt_wadd(i64 %r2961, i64 %r2962, i64 7)
  store i64 %r2963, ptr %t2964
  %r2965 = load i64, ptr %t2964
  store i64 0, ptr %t2966
  %r2967 = load i64, ptr %t2966
  %r2968 = call i64 @rt_poke8(i64 %r2965,i64 %r2967)
  store i64 %r2968, ptr %t2969
  %r2970 = load i64, ptr %t2929
  store i64 %r2970, ptr %t2971
  store i64 16, ptr %t2972
  %r2973 = load i64, ptr %t2971
  %r2974 = load i64, ptr %t2972
  %r2975 = call i64 @rt_wadd(i64 %r2973, i64 %r2974, i64 7)
  store i64 %r2975, ptr %t2976
  %r2977 = load i64, ptr %t2976
  %r2978 = call i64 @rt_peek(i64 %r2977)
  store i64 %r2978, ptr %t2979
  %r2980 = load i64, ptr %t2979
  ret i64 %r2980
}
define i64 @rt_s_append(i64 %a62,i64 %a63,i64 %a64) {
entry:
  %t2981 = alloca i64
  %t2982 = alloca i64
  %t2983 = alloca i64
  %t2985 = alloca i64
  %t2988 = alloca i64
  %t2990 = alloca i64
  %t2992 = alloca i64
  %t2995 = alloca i64
  %t2997 = alloca i64
  %t2999 = alloca i64
  %t3000 = alloca i64
  %t3005 = alloca i64
  %t3013 = alloca i64
  %t3016 = alloca i64
  %t3018 = alloca i64
  %t3022 = alloca i64
  %t3025 = alloca i64
  %t3027 = alloca i64
  %t3028 = alloca i64
  %t3032 = alloca i64
  %t3035 = alloca i64
  %t3037 = alloca i64
  %t3041 = alloca i64
  %t3044 = alloca i64
  %t3047 = alloca i64
  %t3053 = alloca i64
  %t3008 = alloca i64
  %t3055 = alloca i64
  %t3058 = alloca i64
  %t3060 = alloca i64
  %t3064 = alloca i64
  %t3067 = alloca i64
  store i64 %a62, ptr %t2981
  store i64 %a63, ptr %t2982
  store i64 %a64, ptr %t2983
  %r2984 = load i64, ptr %t2981
  store i64 %r2984, ptr %t2985
  %r2986 = load i64, ptr %t2985
  %r2987 = call i64 @rt_sv_obj(i64 %r2986)
  store i64 %r2987, ptr %t2988
  %r2989 = load i64, ptr %t2988
  store i64 %r2989, ptr %t2990
  %r2991 = load i64, ptr %t2990
  store i64 %r2991, ptr %t2992
  %r2993 = load i64, ptr %t2992
  %r2994 = call i64 @rt_peek(i64 %r2993)
  store i64 %r2994, ptr %t2995
  %r2996 = load i64, ptr %t2995
  store i64 %r2996, ptr %t2997
  %r2998 = load i64, ptr %t2983
  store i64 %r2998, ptr %t2999
  store i64 0, ptr %t3000
  %r3001 = load i64, ptr %t2999
  %r3002 = load i64, ptr %t3000
  %r3003 = icmp sgt i64 %r3001, %r3002
  %r3004 = zext i1 %r3003 to i64
  store i64 %r3004, ptr %t3005
  %r3006 = load i64, ptr %t3005
  %r3007 = icmp ne i64 %r3006, 0
  store i64 zeroinitializer, ptr %t3008
  br i1 %r3007, label %L3009, label %L3011
L3009:
  %r3012 = load i64, ptr %t2990
  store i64 %r3012, ptr %t3013
  %r3014 = load i64, ptr %t3013
  %r3015 = load i64, ptr %t2997
  store i64 %r3015, ptr %t3016
  %r3017 = load i64, ptr %t2983
  store i64 %r3017, ptr %t3018
  %r3019 = load i64, ptr %t3016
  %r3020 = load i64, ptr %t3018
  %r3021 = call i64 @rt_wadd(i64 %r3019, i64 %r3020, i64 7)
  store i64 %r3021, ptr %t3022
  %r3023 = load i64, ptr %t3022
  %r3024 = call i64 @rt_s_reserve(i64 %r3014,i64 %r3023)
  store i64 %r3024, ptr %t3025
  %r3026 = load i64, ptr %t2990
  store i64 %r3026, ptr %t3027
  store i64 16, ptr %t3028
  %r3029 = load i64, ptr %t3027
  %r3030 = load i64, ptr %t3028
  %r3031 = call i64 @rt_wadd(i64 %r3029, i64 %r3030, i64 7)
  store i64 %r3031, ptr %t3032
  %r3033 = load i64, ptr %t3032
  %r3034 = call i64 @rt_peek(i64 %r3033)
  store i64 %r3034, ptr %t3035
  %r3036 = load i64, ptr %t2997
  store i64 %r3036, ptr %t3037
  %r3038 = load i64, ptr %t3035
  %r3039 = load i64, ptr %t3037
  %r3040 = call i64 @rt_wadd(i64 %r3038, i64 %r3039, i64 7)
  store i64 %r3040, ptr %t3041
  %r3042 = load i64, ptr %t3041
  %r3043 = load i64, ptr %t2982
  store i64 %r3043, ptr %t3044
  %r3045 = load i64, ptr %t3044
  %r3046 = load i64, ptr %t2983
  store i64 %r3046, ptr %t3047
  %r3048 = load i64, ptr %t3047
  %r3049 = load i64, ptr %t3041
  %r3050 = load i64, ptr %t3044
  %r3051 = load i64, ptr %t3047
  %r3052 = call i64 @memcpy(i64 %r3049, i64 %r3050, i64 %r3051)
  store i64 %r3052, ptr %t3053
  store i64 0, ptr %t3008
  br label %L3011
L3011:
  %r3054 = load i64, ptr %t2990
  store i64 %r3054, ptr %t3055
  %r3056 = load i64, ptr %t3055
  %r3057 = load i64, ptr %t2997
  store i64 %r3057, ptr %t3058
  %r3059 = load i64, ptr %t2983
  store i64 %r3059, ptr %t3060
  %r3061 = load i64, ptr %t3058
  %r3062 = load i64, ptr %t3060
  %r3063 = call i64 @rt_wadd(i64 %r3061, i64 %r3062, i64 7)
  store i64 %r3063, ptr %t3064
  %r3065 = load i64, ptr %t3064
  %r3066 = call i64 @rt_poke(i64 %r3056,i64 %r3065)
  store i64 %r3066, ptr %t3067
  ret i64 0
}
define i64 @rt_str_push_handle(i64 %a65,i64 %a66) {
entry:
  %t3068 = alloca i64
  %t3069 = alloca i64
  %t3071 = alloca i64
  %t3074 = alloca i64
  %t3077 = alloca i64
  %t3079 = alloca i64
  %t3081 = alloca i64
  %t3084 = alloca i64
  %t3086 = alloca i64
  %t3088 = alloca i64
  %t3091 = alloca i64
  %t3093 = alloca i64
  %t3095 = alloca i64
  %t3096 = alloca i64
  %t3101 = alloca i64
  %t3109 = alloca i64
  %t3112 = alloca i64
  %t3114 = alloca i64
  %t3118 = alloca i64
  %t3121 = alloca i64
  %t3123 = alloca i64
  %t3124 = alloca i64
  %t3128 = alloca i64
  %t3131 = alloca i64
  %t3133 = alloca i64
  %t3137 = alloca i64
  %t3140 = alloca i64
  %t3143 = alloca i64
  %t3144 = alloca i64
  %t3148 = alloca i64
  %t3151 = alloca i64
  %t3154 = alloca i64
  %t3160 = alloca i64
  %t3104 = alloca i64
  %t3162 = alloca i64
  %t3165 = alloca i64
  %t3167 = alloca i64
  %t3171 = alloca i64
  %t3174 = alloca i64
  %t3175 = alloca i64
  store i64 %a65, ptr %t3068
  store i64 %a66, ptr %t3069
  %r3070 = load i64, ptr %t3069
  store i64 %r3070, ptr %t3071
  %r3072 = load i64, ptr %t3071
  %r3073 = call i64 @rt_sv_obj(i64 %r3072)
  store i64 %r3073, ptr %t3074
  %r3075 = load i64, ptr %t3074
  %r3076 = call i64 @rt_peek(i64 %r3075)
  store i64 %r3076, ptr %t3077
  %r3078 = load i64, ptr %t3077
  store i64 %r3078, ptr %t3079
  %r3080 = load i64, ptr %t3068
  store i64 %r3080, ptr %t3081
  %r3082 = load i64, ptr %t3081
  %r3083 = call i64 @rt_sv_obj(i64 %r3082)
  store i64 %r3083, ptr %t3084
  %r3085 = load i64, ptr %t3084
  store i64 %r3085, ptr %t3086
  %r3087 = load i64, ptr %t3086
  store i64 %r3087, ptr %t3088
  %r3089 = load i64, ptr %t3088
  %r3090 = call i64 @rt_peek(i64 %r3089)
  store i64 %r3090, ptr %t3091
  %r3092 = load i64, ptr %t3091
  store i64 %r3092, ptr %t3093
  %r3094 = load i64, ptr %t3079
  store i64 %r3094, ptr %t3095
  store i64 0, ptr %t3096
  %r3097 = load i64, ptr %t3095
  %r3098 = load i64, ptr %t3096
  %r3099 = icmp sgt i64 %r3097, %r3098
  %r3100 = zext i1 %r3099 to i64
  store i64 %r3100, ptr %t3101
  %r3102 = load i64, ptr %t3101
  %r3103 = icmp ne i64 %r3102, 0
  store i64 zeroinitializer, ptr %t3104
  br i1 %r3103, label %L3105, label %L3107
L3105:
  %r3108 = load i64, ptr %t3086
  store i64 %r3108, ptr %t3109
  %r3110 = load i64, ptr %t3109
  %r3111 = load i64, ptr %t3093
  store i64 %r3111, ptr %t3112
  %r3113 = load i64, ptr %t3079
  store i64 %r3113, ptr %t3114
  %r3115 = load i64, ptr %t3112
  %r3116 = load i64, ptr %t3114
  %r3117 = call i64 @rt_wadd(i64 %r3115, i64 %r3116, i64 7)
  store i64 %r3117, ptr %t3118
  %r3119 = load i64, ptr %t3118
  %r3120 = call i64 @rt_s_reserve(i64 %r3110,i64 %r3119)
  store i64 %r3120, ptr %t3121
  %r3122 = load i64, ptr %t3086
  store i64 %r3122, ptr %t3123
  store i64 16, ptr %t3124
  %r3125 = load i64, ptr %t3123
  %r3126 = load i64, ptr %t3124
  %r3127 = call i64 @rt_wadd(i64 %r3125, i64 %r3126, i64 7)
  store i64 %r3127, ptr %t3128
  %r3129 = load i64, ptr %t3128
  %r3130 = call i64 @rt_peek(i64 %r3129)
  store i64 %r3130, ptr %t3131
  %r3132 = load i64, ptr %t3093
  store i64 %r3132, ptr %t3133
  %r3134 = load i64, ptr %t3131
  %r3135 = load i64, ptr %t3133
  %r3136 = call i64 @rt_wadd(i64 %r3134, i64 %r3135, i64 7)
  store i64 %r3136, ptr %t3137
  %r3138 = load i64, ptr %t3137
  %r3139 = load i64, ptr %t3069
  store i64 %r3139, ptr %t3140
  %r3141 = load i64, ptr %t3140
  %r3142 = call i64 @rt_sv_obj(i64 %r3141)
  store i64 %r3142, ptr %t3143
  store i64 16, ptr %t3144
  %r3145 = load i64, ptr %t3143
  %r3146 = load i64, ptr %t3144
  %r3147 = call i64 @rt_wadd(i64 %r3145, i64 %r3146, i64 7)
  store i64 %r3147, ptr %t3148
  %r3149 = load i64, ptr %t3148
  %r3150 = call i64 @rt_peek(i64 %r3149)
  store i64 %r3150, ptr %t3151
  %r3152 = load i64, ptr %t3151
  %r3153 = load i64, ptr %t3079
  store i64 %r3153, ptr %t3154
  %r3155 = load i64, ptr %t3154
  %r3156 = load i64, ptr %t3137
  %r3157 = load i64, ptr %t3151
  %r3158 = load i64, ptr %t3154
  %r3159 = call i64 @memcpy(i64 %r3156, i64 %r3157, i64 %r3158)
  store i64 %r3159, ptr %t3160
  store i64 0, ptr %t3104
  br label %L3107
L3107:
  %r3161 = load i64, ptr %t3086
  store i64 %r3161, ptr %t3162
  %r3163 = load i64, ptr %t3162
  %r3164 = load i64, ptr %t3093
  store i64 %r3164, ptr %t3165
  %r3166 = load i64, ptr %t3079
  store i64 %r3166, ptr %t3167
  %r3168 = load i64, ptr %t3165
  %r3169 = load i64, ptr %t3167
  %r3170 = call i64 @rt_wadd(i64 %r3168, i64 %r3169, i64 7)
  store i64 %r3170, ptr %t3171
  %r3172 = load i64, ptr %t3171
  %r3173 = call i64 @rt_poke(i64 %r3163,i64 %r3172)
  store i64 %r3173, ptr %t3174
  store i64 0, ptr %t3175
  %r3176 = load i64, ptr %t3175
  ret i64 %r3176
}
define i64 @rt_str_push_cstr(i64 %a67,i64 %a68) {
entry:
  %t3177 = alloca i64
  %t3178 = alloca i64
  %t3179 = alloca i64
  %t3181 = alloca i64
  %t3186 = alloca i64
  %t3188 = alloca i64
  %t3192 = alloca i64
  %t3195 = alloca i64
  %t3196 = alloca i64
  %t3201 = alloca i64
  %t3204 = alloca i64
  %t3208 = alloca i64
  %t3211 = alloca i64
  %t3214 = alloca i64
  %t3217 = alloca i64
  %t3220 = alloca i64
  %t3221 = alloca i64
  store i64 %a67, ptr %t3177
  store i64 %a68, ptr %t3178
  store i64 0, ptr %t3179
  %r3180 = load i64, ptr %t3179
  store i64 %r3180, ptr %t3181
  br label %L3182
L3182:
  %r3185 = load i64, ptr %t3178
  store i64 %r3185, ptr %t3186
  %r3187 = load i64, ptr %t3181
  store i64 %r3187, ptr %t3188
  %r3189 = load i64, ptr %t3186
  %r3190 = load i64, ptr %t3188
  %r3191 = call i64 @rt_wadd(i64 %r3189, i64 %r3190, i64 7)
  store i64 %r3191, ptr %t3192
  %r3193 = load i64, ptr %t3192
  %r3194 = call i64 @rt_peek8(i64 %r3193)
  store i64 %r3194, ptr %t3195
  store i64 0, ptr %t3196
  %r3197 = load i64, ptr %t3195
  %r3198 = load i64, ptr %t3196
  %r3199 = icmp ne i64 %r3197, %r3198
  %r3200 = zext i1 %r3199 to i64
  store i64 %r3200, ptr %t3201
  %r3202 = load i64, ptr %t3201
  %r3203 = icmp ne i64 %r3202, 0
  br i1 %r3203, label %L3183, label %L3184
L3183:
  store i64 1, ptr %t3204
  %r3205 = load i64, ptr %t3181
  %r3206 = load i64, ptr %t3204
  %r3207 = call i64 @rt_wadd(i64 %r3205, i64 %r3206, i64 7)
  store i64 %r3207, ptr %t3208
  %r3209 = load i64, ptr %t3208
  store i64 %r3209, ptr %t3181
  br label %L3182
L3184:
  %r3210 = load i64, ptr %t3177
  store i64 %r3210, ptr %t3211
  %r3212 = load i64, ptr %t3211
  %r3213 = load i64, ptr %t3178
  store i64 %r3213, ptr %t3214
  %r3215 = load i64, ptr %t3214
  %r3216 = load i64, ptr %t3181
  store i64 %r3216, ptr %t3217
  %r3218 = load i64, ptr %t3217
  %r3219 = call i64 @rt_s_append(i64 %r3212,i64 %r3215,i64 %r3218)
  store i64 %r3219, ptr %t3220
  store i64 0, ptr %t3221
  %r3222 = load i64, ptr %t3221
  ret i64 %r3222
}
define i64 @rt_push_digits(i64 %a69,i64 %a70) {
entry:
  %t3223 = alloca i64
  %t3224 = alloca i64
  %t3226 = alloca i64
  %t3227 = alloca i64
  %t3232 = alloca i64
  %t3240 = alloca i64
  %t3243 = alloca i64
  %t3244 = alloca i64
  %t3248 = alloca i64
  %t3251 = alloca i64
  %t3235 = alloca i64
  %t3253 = alloca i64
  %t3255 = alloca i64
  %t3257 = alloca i64
  %t3258 = alloca i64
  %t3262 = alloca i64
  %t3266 = alloca i64
  %t3269 = alloca i64
  store i64 %a69, ptr %t3223
  store i64 %a70, ptr %t3224
  %r3225 = load i64, ptr %t3224
  store i64 %r3225, ptr %t3226
  store i64 10, ptr %t3227
  %r3228 = load i64, ptr %t3226
  %r3229 = load i64, ptr %t3227
  %r3230 = icmp sge i64 %r3228, %r3229
  %r3231 = zext i1 %r3230 to i64
  store i64 %r3231, ptr %t3232
  %r3233 = load i64, ptr %t3232
  %r3234 = icmp ne i64 %r3233, 0
  store i64 zeroinitializer, ptr %t3235
  br i1 %r3234, label %L3236, label %L3238
L3236:
  %r3239 = load i64, ptr %t3223
  store i64 %r3239, ptr %t3240
  %r3241 = load i64, ptr %t3240
  %r3242 = load i64, ptr %t3224
  store i64 %r3242, ptr %t3243
  store i64 10, ptr %t3244
  %r3245 = load i64, ptr %t3243
  %r3246 = load i64, ptr %t3244
  %r3247 = call i64 @rt_wquotient(i64 %r3245, i64 %r3246, i64 7)
  store i64 %r3247, ptr %t3248
  %r3249 = load i64, ptr %t3248
  %r3250 = call i64 @rt_push_digits(i64 %r3241,i64 %r3249)
  store i64 %r3250, ptr %t3251
  store i64 0, ptr %t3235
  br label %L3238
L3238:
  %r3252 = load i64, ptr %t3223
  store i64 %r3252, ptr %t3253
  %r3254 = load i64, ptr %t3253
  store i64 48, ptr %t3255
  %r3256 = load i64, ptr %t3224
  store i64 %r3256, ptr %t3257
  store i64 10, ptr %t3258
  %r3259 = load i64, ptr %t3257
  %r3260 = load i64, ptr %t3258
  %r3261 = call i64 @rt_wremainder(i64 %r3259, i64 %r3260, i64 7)
  store i64 %r3261, ptr %t3262
  %r3263 = load i64, ptr %t3255
  %r3264 = load i64, ptr %t3262
  %r3265 = call i64 @rt_wadd(i64 %r3263, i64 %r3264, i64 7)
  store i64 %r3265, ptr %t3266
  %r3267 = load i64, ptr %t3266
  %r3268 = call i64 @rt_str_push_byte(i64 %r3254,i64 %r3267)
  store i64 %r3268, ptr %t3269
  ret i64 0
}
define i64 @rt_push_digits_neg(i64 %a71,i64 %a72) {
entry:
  %t3270 = alloca i64
  %t3271 = alloca i64
  %t3273 = alloca i64
  %t3274 = alloca i64
  %t3279 = alloca i64
  %t3287 = alloca i64
  %t3290 = alloca i64
  %t3291 = alloca i64
  %t3295 = alloca i64
  %t3298 = alloca i64
  %t3282 = alloca i64
  %t3300 = alloca i64
  %t3302 = alloca i64
  %t3304 = alloca i64
  %t3305 = alloca i64
  %t3309 = alloca i64
  %t3313 = alloca i64
  %t3316 = alloca i64
  store i64 %a71, ptr %t3270
  store i64 %a72, ptr %t3271
  %r3272 = load i64, ptr %t3271
  store i64 %r3272, ptr %t3273
  store i64 -10, ptr %t3274
  %r3275 = load i64, ptr %t3273
  %r3276 = load i64, ptr %t3274
  %r3277 = icmp sle i64 %r3275, %r3276
  %r3278 = zext i1 %r3277 to i64
  store i64 %r3278, ptr %t3279
  %r3280 = load i64, ptr %t3279
  %r3281 = icmp ne i64 %r3280, 0
  store i64 zeroinitializer, ptr %t3282
  br i1 %r3281, label %L3283, label %L3285
L3283:
  %r3286 = load i64, ptr %t3270
  store i64 %r3286, ptr %t3287
  %r3288 = load i64, ptr %t3287
  %r3289 = load i64, ptr %t3271
  store i64 %r3289, ptr %t3290
  store i64 10, ptr %t3291
  %r3292 = load i64, ptr %t3290
  %r3293 = load i64, ptr %t3291
  %r3294 = call i64 @rt_wquotient(i64 %r3292, i64 %r3293, i64 7)
  store i64 %r3294, ptr %t3295
  %r3296 = load i64, ptr %t3295
  %r3297 = call i64 @rt_push_digits_neg(i64 %r3288,i64 %r3296)
  store i64 %r3297, ptr %t3298
  store i64 0, ptr %t3282
  br label %L3285
L3285:
  %r3299 = load i64, ptr %t3270
  store i64 %r3299, ptr %t3300
  %r3301 = load i64, ptr %t3300
  store i64 48, ptr %t3302
  %r3303 = load i64, ptr %t3271
  store i64 %r3303, ptr %t3304
  store i64 10, ptr %t3305
  %r3306 = load i64, ptr %t3304
  %r3307 = load i64, ptr %t3305
  %r3308 = call i64 @rt_wremainder(i64 %r3306, i64 %r3307, i64 7)
  store i64 %r3308, ptr %t3309
  %r3310 = load i64, ptr %t3302
  %r3311 = load i64, ptr %t3309
  %r3312 = call i64 @rt_wsub(i64 %r3310, i64 %r3311, i64 7)
  store i64 %r3312, ptr %t3313
  %r3314 = load i64, ptr %t3313
  %r3315 = call i64 @rt_str_push_byte(i64 %r3301,i64 %r3314)
  store i64 %r3315, ptr %t3316
  ret i64 0
}
define i64 @rt_push_digits_unsigned(i64 %a73,i64 %a74) {
entry:
  %t3317 = alloca i64
  %t3318 = alloca i64
  %t3320 = alloca i64
  %t3321 = alloca i64
  %t3326 = alloca i64
  %t3334 = alloca i64
  %t3337 = alloca i64
  %t3340 = alloca i64
  %t3329 = alloca i64
  %t3343 = alloca i64
  %t3347 = alloca i64
  %t3349 = alloca i64
  %t3351 = alloca i64
  %t3355 = alloca i64
  %t3357 = alloca i64
  %t3359 = alloca i64
  %t3362 = alloca i64
  %t3365 = alloca i64
  %t3367 = alloca i64
  %t3369 = alloca i64
  %t3371 = alloca i64
  %t3375 = alloca i64
  %t3378 = alloca i64
  store i64 %a73, ptr %t3317
  store i64 %a74, ptr %t3318
  %r3319 = load i64, ptr %t3318
  store i64 %r3319, ptr %t3320
  store i64 0, ptr %t3321
  %r3322 = load i64, ptr %t3320
  %r3323 = load i64, ptr %t3321
  %r3324 = icmp sge i64 %r3322, %r3323
  %r3325 = zext i1 %r3324 to i64
  store i64 %r3325, ptr %t3326
  %r3327 = load i64, ptr %t3326
  %r3328 = icmp ne i64 %r3327, 0
  store i64 zeroinitializer, ptr %t3329
  br i1 %r3328, label %L3330, label %L3332
L3330:
  %r3333 = load i64, ptr %t3317
  store i64 %r3333, ptr %t3334
  %r3335 = load i64, ptr %t3334
  %r3336 = load i64, ptr %t3318
  store i64 %r3336, ptr %t3337
  %r3338 = load i64, ptr %t3337
  %r3339 = call i64 @rt_push_digits(i64 %r3335,i64 %r3338)
  store i64 %r3339, ptr %t3340
  ret i64 0
L3341:
  store i64 0, ptr %t3329
  br label %L3332
L3332:
  %r3342 = load i64, ptr %t3318
  store i64 %r3342, ptr %t3343
  %r3344 = load i64, ptr %t3343
  %r3345 = load i64, ptr %t3343
  %r3346 = call i64 @tr_udiv10(i64 %r3345)
  store i64 %r3346, ptr %t3347
  %r3348 = load i64, ptr %t3347
  store i64 %r3348, ptr %t3349
  %r3350 = load i64, ptr %t3318
  store i64 %r3350, ptr %t3351
  %r3352 = load i64, ptr %t3351
  %r3353 = load i64, ptr %t3351
  %r3354 = call i64 @tr_urem10(i64 %r3353)
  store i64 %r3354, ptr %t3355
  %r3356 = load i64, ptr %t3355
  store i64 %r3356, ptr %t3357
  %r3358 = load i64, ptr %t3317
  store i64 %r3358, ptr %t3359
  %r3360 = load i64, ptr %t3359
  %r3361 = load i64, ptr %t3349
  store i64 %r3361, ptr %t3362
  %r3363 = load i64, ptr %t3362
  %r3364 = call i64 @rt_push_digits(i64 %r3360,i64 %r3363)
  store i64 %r3364, ptr %t3365
  %r3366 = load i64, ptr %t3317
  store i64 %r3366, ptr %t3367
  %r3368 = load i64, ptr %t3367
  store i64 48, ptr %t3369
  %r3370 = load i64, ptr %t3357
  store i64 %r3370, ptr %t3371
  %r3372 = load i64, ptr %t3369
  %r3373 = load i64, ptr %t3371
  %r3374 = call i64 @rt_wadd(i64 %r3372, i64 %r3373, i64 7)
  store i64 %r3374, ptr %t3375
  %r3376 = load i64, ptr %t3375
  %r3377 = call i64 @rt_str_push_byte(i64 %r3368,i64 %r3376)
  store i64 %r3377, ptr %t3378
  ret i64 0
}
define i64 @rt_str_push_value(i64 %a75,i64 %a76,i64 %a77) {
entry:
  %t3379 = alloca i64
  %t3380 = alloca i64
  %t3381 = alloca i64
  %t3383 = alloca i64
  %t3384 = alloca i64
  %t3389 = alloca i64
  %t3397 = alloca i64
  %t3400 = alloca i64
  %t3403 = alloca i64
  %t3392 = alloca i64
  %t3407 = alloca i64
  %t3408 = alloca i64
  %t3413 = alloca i64
  %t3421 = alloca i64
  %t3424 = alloca i64
  %t3427 = alloca i64
  %t3416 = alloca i64
  %t3431 = alloca i64
  %t3432 = alloca i64
  %t3437 = alloca i64
  %t3445 = alloca i64
  %t3446 = alloca i64
  %t3451 = alloca i64
  %t3459 = alloca i64
  %t3461 = alloca i64
  %t3464 = alloca i64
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
  %t3492 = alloca i64
  %t3494 = alloca i64
  %t3496 = alloca i64
  %t3499 = alloca i64
  %t3501 = alloca i64
  %t3503 = alloca i64
  %t3506 = alloca i64
  %t3508 = alloca i64
  %t3510 = alloca i64
  %t3513 = alloca i64
  %t3515 = alloca i64
  %t3517 = alloca i64
  %t3520 = alloca i64
  %t3454 = alloca i64
  %t3521 = alloca i64
  %t3440 = alloca i64
  %t3525 = alloca i64
  %t3526 = alloca i64
  %t3531 = alloca i64
  %t3539 = alloca i64
  %t3542 = alloca i64
  %t3545 = alloca i64
  %t3546 = alloca i64
  %t3534 = alloca i64
  %t3550 = alloca i64
  %t3551 = alloca i64
  %t3556 = alloca i64
  %t3564 = alloca i64
  %t3566 = alloca i64
  %t3569 = alloca i64
  %t3571 = alloca i64
  %t3574 = alloca i64
  %t3577 = alloca i64
  %t3578 = alloca i64
  %t3559 = alloca i64
  %t3582 = alloca i64
  %t3585 = alloca i64
  %t3588 = alloca i64
  %t3589 = alloca i64
  store i64 %a75, ptr %t3379
  store i64 %a76, ptr %t3380
  store i64 %a77, ptr %t3381
  %r3382 = load i64, ptr %t3380
  store i64 %r3382, ptr %t3383
  store i64 3, ptr %t3384
  %r3385 = load i64, ptr %t3383
  %r3386 = load i64, ptr %t3384
  %r3387 = icmp eq i64 %r3385, %r3386
  %r3388 = zext i1 %r3387 to i64
  store i64 %r3388, ptr %t3389
  %r3390 = load i64, ptr %t3389
  %r3391 = icmp ne i64 %r3390, 0
  store i64 zeroinitializer, ptr %t3392
  br i1 %r3391, label %L3393, label %L3395
L3393:
  %r3396 = load i64, ptr %t3379
  store i64 %r3396, ptr %t3397
  %r3398 = load i64, ptr %t3397
  %r3399 = load i64, ptr %t3381
  store i64 %r3399, ptr %t3400
  %r3401 = load i64, ptr %t3400
  %r3402 = call i64 @rt_str_push_handle(i64 %r3398,i64 %r3401)
  store i64 %r3402, ptr %t3403
  %r3404 = load i64, ptr %t3403
  ret i64 %r3404
L3405:
  store i64 0, ptr %t3392
  br label %L3395
L3395:
  %r3406 = load i64, ptr %t3380
  store i64 %r3406, ptr %t3407
  store i64 2, ptr %t3408
  %r3409 = load i64, ptr %t3407
  %r3410 = load i64, ptr %t3408
  %r3411 = icmp eq i64 %r3409, %r3410
  %r3412 = zext i1 %r3411 to i64
  store i64 %r3412, ptr %t3413
  %r3414 = load i64, ptr %t3413
  %r3415 = icmp ne i64 %r3414, 0
  store i64 zeroinitializer, ptr %t3416
  br i1 %r3415, label %L3417, label %L3419
L3417:
  %r3420 = load i64, ptr %t3379
  store i64 %r3420, ptr %t3421
  %r3422 = load i64, ptr %t3421
  %r3423 = load i64, ptr %t3381
  store i64 %r3423, ptr %t3424
  %r3425 = load i64, ptr %t3424
  %r3426 = call i64 @rt_str_push_char(i64 %r3422,i64 %r3425)
  store i64 %r3426, ptr %t3427
  %r3428 = load i64, ptr %t3427
  ret i64 %r3428
L3429:
  store i64 0, ptr %t3416
  br label %L3419
L3419:
  %r3430 = load i64, ptr %t3380
  store i64 %r3430, ptr %t3431
  store i64 1, ptr %t3432
  %r3433 = load i64, ptr %t3431
  %r3434 = load i64, ptr %t3432
  %r3435 = icmp eq i64 %r3433, %r3434
  %r3436 = zext i1 %r3435 to i64
  store i64 %r3436, ptr %t3437
  %r3438 = load i64, ptr %t3437
  %r3439 = icmp ne i64 %r3438, 0
  store i64 zeroinitializer, ptr %t3440
  br i1 %r3439, label %L3441, label %L3443
L3441:
  %r3444 = load i64, ptr %t3381
  store i64 %r3444, ptr %t3445
  store i64 0, ptr %t3446
  %r3447 = load i64, ptr %t3445
  %r3448 = load i64, ptr %t3446
  %r3449 = icmp ne i64 %r3447, %r3448
  %r3450 = zext i1 %r3449 to i64
  store i64 %r3450, ptr %t3451
  %r3452 = load i64, ptr %t3451
  %r3453 = icmp ne i64 %r3452, 0
  store i64 zeroinitializer, ptr %t3454
  br i1 %r3453, label %L3455, label %L3456
L3455:
  %r3458 = load i64, ptr %t3379
  store i64 %r3458, ptr %t3459
  %r3460 = load i64, ptr %t3459
  store i64 116, ptr %t3461
  %r3462 = load i64, ptr %t3461
  %r3463 = call i64 @rt_str_push_byte(i64 %r3460,i64 %r3462)
  store i64 %r3463, ptr %t3464
  %r3465 = load i64, ptr %t3379
  store i64 %r3465, ptr %t3466
  %r3467 = load i64, ptr %t3466
  store i64 114, ptr %t3468
  %r3469 = load i64, ptr %t3468
  %r3470 = call i64 @rt_str_push_byte(i64 %r3467,i64 %r3469)
  store i64 %r3470, ptr %t3471
  %r3472 = load i64, ptr %t3379
  store i64 %r3472, ptr %t3473
  %r3474 = load i64, ptr %t3473
  store i64 117, ptr %t3475
  %r3476 = load i64, ptr %t3475
  %r3477 = call i64 @rt_str_push_byte(i64 %r3474,i64 %r3476)
  store i64 %r3477, ptr %t3478
  %r3479 = load i64, ptr %t3379
  store i64 %r3479, ptr %t3480
  %r3481 = load i64, ptr %t3480
  store i64 101, ptr %t3482
  %r3483 = load i64, ptr %t3482
  %r3484 = call i64 @rt_str_push_byte(i64 %r3481,i64 %r3483)
  store i64 %r3484, ptr %t3485
  store i64 0, ptr %t3454
  br label %L3457
L3456:
  %r3486 = load i64, ptr %t3379
  store i64 %r3486, ptr %t3487
  %r3488 = load i64, ptr %t3487
  store i64 102, ptr %t3489
  %r3490 = load i64, ptr %t3489
  %r3491 = call i64 @rt_str_push_byte(i64 %r3488,i64 %r3490)
  store i64 %r3491, ptr %t3492
  %r3493 = load i64, ptr %t3379
  store i64 %r3493, ptr %t3494
  %r3495 = load i64, ptr %t3494
  store i64 97, ptr %t3496
  %r3497 = load i64, ptr %t3496
  %r3498 = call i64 @rt_str_push_byte(i64 %r3495,i64 %r3497)
  store i64 %r3498, ptr %t3499
  %r3500 = load i64, ptr %t3379
  store i64 %r3500, ptr %t3501
  %r3502 = load i64, ptr %t3501
  store i64 108, ptr %t3503
  %r3504 = load i64, ptr %t3503
  %r3505 = call i64 @rt_str_push_byte(i64 %r3502,i64 %r3504)
  store i64 %r3505, ptr %t3506
  %r3507 = load i64, ptr %t3379
  store i64 %r3507, ptr %t3508
  %r3509 = load i64, ptr %t3508
  store i64 115, ptr %t3510
  %r3511 = load i64, ptr %t3510
  %r3512 = call i64 @rt_str_push_byte(i64 %r3509,i64 %r3511)
  store i64 %r3512, ptr %t3513
  %r3514 = load i64, ptr %t3379
  store i64 %r3514, ptr %t3515
  %r3516 = load i64, ptr %t3515
  store i64 101, ptr %t3517
  %r3518 = load i64, ptr %t3517
  %r3519 = call i64 @rt_str_push_byte(i64 %r3516,i64 %r3518)
  store i64 %r3519, ptr %t3520
  store i64 0, ptr %t3454
  br label %L3457
L3457:
  store i64 0, ptr %t3521
  %r3522 = load i64, ptr %t3521
  ret i64 %r3522
L3523:
  store i64 0, ptr %t3440
  br label %L3443
L3443:
  %r3524 = load i64, ptr %t3380
  store i64 %r3524, ptr %t3525
  store i64 111, ptr %t3526
  %r3527 = load i64, ptr %t3525
  %r3528 = load i64, ptr %t3526
  %r3529 = icmp eq i64 %r3527, %r3528
  %r3530 = zext i1 %r3529 to i64
  store i64 %r3530, ptr %t3531
  %r3532 = load i64, ptr %t3531
  %r3533 = icmp ne i64 %r3532, 0
  store i64 zeroinitializer, ptr %t3534
  br i1 %r3533, label %L3535, label %L3537
L3535:
  %r3538 = load i64, ptr %t3379
  store i64 %r3538, ptr %t3539
  %r3540 = load i64, ptr %t3539
  %r3541 = load i64, ptr %t3381
  store i64 %r3541, ptr %t3542
  %r3543 = load i64, ptr %t3542
  %r3544 = call i64 @rt_push_digits_unsigned(i64 %r3540,i64 %r3543)
  store i64 %r3544, ptr %t3545
  store i64 0, ptr %t3546
  %r3547 = load i64, ptr %t3546
  ret i64 %r3547
L3548:
  store i64 0, ptr %t3534
  br label %L3537
L3537:
  %r3549 = load i64, ptr %t3381
  store i64 %r3549, ptr %t3550
  store i64 0, ptr %t3551
  %r3552 = load i64, ptr %t3550
  %r3553 = load i64, ptr %t3551
  %r3554 = icmp slt i64 %r3552, %r3553
  %r3555 = zext i1 %r3554 to i64
  store i64 %r3555, ptr %t3556
  %r3557 = load i64, ptr %t3556
  %r3558 = icmp ne i64 %r3557, 0
  store i64 zeroinitializer, ptr %t3559
  br i1 %r3558, label %L3560, label %L3562
L3560:
  %r3563 = load i64, ptr %t3379
  store i64 %r3563, ptr %t3564
  %r3565 = load i64, ptr %t3564
  store i64 45, ptr %t3566
  %r3567 = load i64, ptr %t3566
  %r3568 = call i64 @rt_str_push_byte(i64 %r3565,i64 %r3567)
  store i64 %r3568, ptr %t3569
  %r3570 = load i64, ptr %t3379
  store i64 %r3570, ptr %t3571
  %r3572 = load i64, ptr %t3571
  %r3573 = load i64, ptr %t3381
  store i64 %r3573, ptr %t3574
  %r3575 = load i64, ptr %t3574
  %r3576 = call i64 @rt_push_digits_neg(i64 %r3572,i64 %r3575)
  store i64 %r3576, ptr %t3577
  store i64 0, ptr %t3578
  %r3579 = load i64, ptr %t3578
  ret i64 %r3579
L3580:
  store i64 0, ptr %t3559
  br label %L3562
L3562:
  %r3581 = load i64, ptr %t3379
  store i64 %r3581, ptr %t3582
  %r3583 = load i64, ptr %t3582
  %r3584 = load i64, ptr %t3381
  store i64 %r3584, ptr %t3585
  %r3586 = load i64, ptr %t3585
  %r3587 = call i64 @rt_push_digits(i64 %r3583,i64 %r3586)
  store i64 %r3587, ptr %t3588
  store i64 0, ptr %t3589
  %r3590 = load i64, ptr %t3589
  ret i64 %r3590
}
define i64 @rt_str_equal(i64 %a78,i64 %a79) {
entry:
  %t3591 = alloca i64
  %t3592 = alloca i64
  %t3594 = alloca i64
  %t3597 = alloca i64
  %t3599 = alloca i64
  %t3601 = alloca i64
  %t3604 = alloca i64
  %t3606 = alloca i64
  %t3608 = alloca i64
  %t3611 = alloca i64
  %t3613 = alloca i64
  %t3615 = alloca i64
  %t3617 = alloca i64
  %t3620 = alloca i64
  %t3625 = alloca i64
  %t3632 = alloca i64
  %t3628 = alloca i64
  %t3636 = alloca i64
  %t3637 = alloca i64
  %t3642 = alloca i64
  %t3649 = alloca i64
  %t3645 = alloca i64
  %t3653 = alloca i64
  %t3654 = alloca i64
  %t3658 = alloca i64
  %t3661 = alloca i64
  %t3664 = alloca i64
  %t3665 = alloca i64
  %t3669 = alloca i64
  %t3672 = alloca i64
  %t3675 = alloca i64
  %t3682 = alloca i64
  %t3684 = alloca i64
  %t3686 = alloca i64
  %t3687 = alloca i64
  %t3692 = alloca i64
  %t3699 = alloca i64
  %t3695 = alloca i64
  %t3702 = alloca i64
  store i64 %a78, ptr %t3591
  store i64 %a79, ptr %t3592
  %r3593 = load i64, ptr %t3591
  store i64 %r3593, ptr %t3594
  %r3595 = load i64, ptr %t3594
  %r3596 = call i64 @rt_sv_obj(i64 %r3595)
  store i64 %r3596, ptr %t3597
  %r3598 = load i64, ptr %t3597
  store i64 %r3598, ptr %t3599
  %r3600 = load i64, ptr %t3592
  store i64 %r3600, ptr %t3601
  %r3602 = load i64, ptr %t3601
  %r3603 = call i64 @rt_sv_obj(i64 %r3602)
  store i64 %r3603, ptr %t3604
  %r3605 = load i64, ptr %t3604
  store i64 %r3605, ptr %t3606
  %r3607 = load i64, ptr %t3599
  store i64 %r3607, ptr %t3608
  %r3609 = load i64, ptr %t3608
  %r3610 = call i64 @rt_peek(i64 %r3609)
  store i64 %r3610, ptr %t3611
  %r3612 = load i64, ptr %t3611
  store i64 %r3612, ptr %t3613
  %r3614 = load i64, ptr %t3613
  store i64 %r3614, ptr %t3615
  %r3616 = load i64, ptr %t3606
  store i64 %r3616, ptr %t3617
  %r3618 = load i64, ptr %t3617
  %r3619 = call i64 @rt_peek(i64 %r3618)
  store i64 %r3619, ptr %t3620
  %r3621 = load i64, ptr %t3615
  %r3622 = load i64, ptr %t3620
  %r3623 = icmp ne i64 %r3621, %r3622
  %r3624 = zext i1 %r3623 to i64
  store i64 %r3624, ptr %t3625
  %r3626 = load i64, ptr %t3625
  %r3627 = icmp ne i64 %r3626, 0
  store i64 zeroinitializer, ptr %t3628
  br i1 %r3627, label %L3629, label %L3631
L3629:
  store i64 0, ptr %t3632
  %r3633 = load i64, ptr %t3632
  ret i64 %r3633
L3634:
  store i64 0, ptr %t3628
  br label %L3631
L3631:
  %r3635 = load i64, ptr %t3613
  store i64 %r3635, ptr %t3636
  store i64 0, ptr %t3637
  %r3638 = load i64, ptr %t3636
  %r3639 = load i64, ptr %t3637
  %r3640 = icmp eq i64 %r3638, %r3639
  %r3641 = zext i1 %r3640 to i64
  store i64 %r3641, ptr %t3642
  %r3643 = load i64, ptr %t3642
  %r3644 = icmp ne i64 %r3643, 0
  store i64 zeroinitializer, ptr %t3645
  br i1 %r3644, label %L3646, label %L3648
L3646:
  store i64 1, ptr %t3649
  %r3650 = load i64, ptr %t3649
  ret i64 %r3650
L3651:
  store i64 0, ptr %t3645
  br label %L3648
L3648:
  %r3652 = load i64, ptr %t3599
  store i64 %r3652, ptr %t3653
  store i64 16, ptr %t3654
  %r3655 = load i64, ptr %t3653
  %r3656 = load i64, ptr %t3654
  %r3657 = call i64 @rt_wadd(i64 %r3655, i64 %r3656, i64 7)
  store i64 %r3657, ptr %t3658
  %r3659 = load i64, ptr %t3658
  %r3660 = call i64 @rt_peek(i64 %r3659)
  store i64 %r3660, ptr %t3661
  %r3662 = load i64, ptr %t3661
  %r3663 = load i64, ptr %t3606
  store i64 %r3663, ptr %t3664
  store i64 16, ptr %t3665
  %r3666 = load i64, ptr %t3664
  %r3667 = load i64, ptr %t3665
  %r3668 = call i64 @rt_wadd(i64 %r3666, i64 %r3667, i64 7)
  store i64 %r3668, ptr %t3669
  %r3670 = load i64, ptr %t3669
  %r3671 = call i64 @rt_peek(i64 %r3670)
  store i64 %r3671, ptr %t3672
  %r3673 = load i64, ptr %t3672
  %r3674 = load i64, ptr %t3613
  store i64 %r3674, ptr %t3675
  %r3676 = load i64, ptr %t3675
  %r3677 = load i64, ptr %t3661
  %r3678 = load i64, ptr %t3672
  %r3679 = load i64, ptr %t3675
  %r3680 = call i32 @memcmp(i64 %r3677, i64 %r3678, i64 %r3679)
  %r3681 = sext i32 %r3680 to i64
  store i64 %r3681, ptr %t3682
  %r3683 = load i64, ptr %t3682
  store i64 %r3683, ptr %t3684
  %r3685 = load i64, ptr %t3684
  store i64 %r3685, ptr %t3686
  store i64 0, ptr %t3687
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
  store i64 1, ptr %t3699
  %r3700 = load i64, ptr %t3699
  ret i64 %r3700
L3701:
  store i64 0, ptr %t3695
  br label %L3698
L3698:
  store i64 0, ptr %t3702
  %r3703 = load i64, ptr %t3702
  ret i64 %r3703
}
define i64 @rt_str_say(i64 %a80) {
entry:
  %t3704 = alloca i64
  %t3706 = alloca i64
  %t3709 = alloca i64
  %t3711 = alloca i64
  %t3713 = alloca i64
  %t3716 = alloca i64
  %t3718 = alloca i64
  %t3720 = alloca i64
  %t3721 = alloca i64
  %t3725 = alloca i64
  %t3728 = alloca i64
  %t3730 = alloca i64
  %t3731 = alloca i64
  %t3733 = alloca i64
  %t3738 = alloca i64
  %t3740 = alloca i64
  %t3745 = alloca i64
  %t3749 = alloca i64
  %t3751 = alloca i64
  %t3755 = alloca i64
  %t3758 = alloca i64
  %t3761 = alloca i64
  %t3762 = alloca i64
  %t3766 = alloca i64
  %t3768 = alloca i64
  %t3771 = alloca i64
  %t3772 = alloca i64
  store i64 %a80, ptr %t3704
  %r3705 = load i64, ptr %t3704
  store i64 %r3705, ptr %t3706
  %r3707 = load i64, ptr %t3706
  %r3708 = call i64 @rt_sv_obj(i64 %r3707)
  store i64 %r3708, ptr %t3709
  %r3710 = load i64, ptr %t3709
  store i64 %r3710, ptr %t3711
  %r3712 = load i64, ptr %t3711
  store i64 %r3712, ptr %t3713
  %r3714 = load i64, ptr %t3713
  %r3715 = call i64 @rt_peek(i64 %r3714)
  store i64 %r3715, ptr %t3716
  %r3717 = load i64, ptr %t3716
  store i64 %r3717, ptr %t3718
  %r3719 = load i64, ptr %t3711
  store i64 %r3719, ptr %t3720
  store i64 16, ptr %t3721
  %r3722 = load i64, ptr %t3720
  %r3723 = load i64, ptr %t3721
  %r3724 = call i64 @rt_wadd(i64 %r3722, i64 %r3723, i64 7)
  store i64 %r3724, ptr %t3725
  %r3726 = load i64, ptr %t3725
  %r3727 = call i64 @rt_peek(i64 %r3726)
  store i64 %r3727, ptr %t3728
  %r3729 = load i64, ptr %t3728
  store i64 %r3729, ptr %t3730
  store i64 0, ptr %t3731
  %r3732 = load i64, ptr %t3731
  store i64 %r3732, ptr %t3733
  br label %L3734
L3734:
  %r3737 = load i64, ptr %t3733
  store i64 %r3737, ptr %t3738
  %r3739 = load i64, ptr %t3718
  store i64 %r3739, ptr %t3740
  %r3741 = load i64, ptr %t3738
  %r3742 = load i64, ptr %t3740
  %r3743 = icmp slt i64 %r3741, %r3742
  %r3744 = zext i1 %r3743 to i64
  store i64 %r3744, ptr %t3745
  %r3746 = load i64, ptr %t3745
  %r3747 = icmp ne i64 %r3746, 0
  br i1 %r3747, label %L3735, label %L3736
L3735:
  %r3748 = load i64, ptr %t3730
  store i64 %r3748, ptr %t3749
  %r3750 = load i64, ptr %t3733
  store i64 %r3750, ptr %t3751
  %r3752 = load i64, ptr %t3749
  %r3753 = load i64, ptr %t3751
  %r3754 = call i64 @rt_wadd(i64 %r3752, i64 %r3753, i64 7)
  store i64 %r3754, ptr %t3755
  %r3756 = load i64, ptr %t3755
  %r3757 = call i64 @rt_peek8(i64 %r3756)
  store i64 %r3757, ptr %t3758
  %r3759 = load i64, ptr %t3758
  %r3760 = call i64 @rt_out(i64 %r3759)
  store i64 %r3760, ptr %t3761
  store i64 1, ptr %t3762
  %r3763 = load i64, ptr %t3733
  %r3764 = load i64, ptr %t3762
  %r3765 = call i64 @rt_wadd(i64 %r3763, i64 %r3764, i64 7)
  store i64 %r3765, ptr %t3766
  %r3767 = load i64, ptr %t3766
  store i64 %r3767, ptr %t3733
  br label %L3734
L3736:
  store i64 10, ptr %t3768
  %r3769 = load i64, ptr %t3768
  %r3770 = call i64 @rt_out(i64 %r3769)
  store i64 %r3770, ptr %t3771
  store i64 0, ptr %t3772
  %r3773 = load i64, ptr %t3772
  ret i64 %r3773
}
define i64 @rt_display(i64 %a81,i64 %a82) {
entry:
  %t3774 = alloca i64
  %t3775 = alloca i64
  %t3777 = alloca i64
  %t3779 = alloca i64
  %t3781 = alloca i64
  %t3784 = alloca i64
  %t3787 = alloca i64
  %t3790 = alloca i64
  %t3792 = alloca i64
  %t3795 = alloca i64
  %t3797 = alloca i64
  %t3800 = alloca i64
  %t3801 = alloca i64
  store i64 %a81, ptr %t3774
  store i64 %a82, ptr %t3775
  %r3776 = call i64 @rt_str_new()
  store i64 %r3776, ptr %t3777
  %r3778 = load i64, ptr %t3777
  store i64 %r3778, ptr %t3779
  %r3780 = load i64, ptr %t3779
  store i64 %r3780, ptr %t3781
  %r3782 = load i64, ptr %t3781
  %r3783 = load i64, ptr %t3775
  store i64 %r3783, ptr %t3784
  %r3785 = load i64, ptr %t3784
  %r3786 = load i64, ptr %t3774
  store i64 %r3786, ptr %t3787
  %r3788 = load i64, ptr %t3787
  %r3789 = call i64 @rt_str_push_value(i64 %r3782,i64 %r3785,i64 %r3788)
  store i64 %r3789, ptr %t3790
  %r3791 = load i64, ptr %t3779
  store i64 %r3791, ptr %t3792
  %r3793 = load i64, ptr %t3792
  %r3794 = call i64 @rt_str_say(i64 %r3793)
  store i64 %r3794, ptr %t3795
  %r3796 = load i64, ptr %t3779
  store i64 %r3796, ptr %t3797
  %r3798 = load i64, ptr %t3797
  %r3799 = call i64 @rt_str_free(i64 %r3798)
  store i64 %r3799, ptr %t3800
  store i64 0, ptr %t3801
  %r3802 = load i64, ptr %t3801
  ret i64 %r3802
}
define i64 @rt_v_slot(i64 %a83) {
entry:
  %t3803 = alloca i64
  %t3804 = alloca i64
  %t3807 = alloca i64
  %t3809 = alloca i64
  %t3810 = alloca i64
  %t3814 = alloca i64
  %t3818 = alloca i64
  store i64 %a83, ptr %t3803
  store i64 5, ptr %t3804
  %r3805 = load i64, ptr %t3804
  %r3806 = call i64 @rt_st(i64 %r3805)
  store i64 %r3806, ptr %t3807
  %r3808 = load i64, ptr %t3803
  store i64 %r3808, ptr %t3809
  store i64 32, ptr %t3810
  %r3811 = load i64, ptr %t3809
  %r3812 = load i64, ptr %t3810
  %r3813 = call i64 @rt_wmul(i64 %r3811, i64 %r3812, i64 7)
  store i64 %r3813, ptr %t3814
  %r3815 = load i64, ptr %t3807
  %r3816 = load i64, ptr %t3814
  %r3817 = call i64 @rt_wadd(i64 %r3815, i64 %r3816, i64 7)
  store i64 %r3817, ptr %t3818
  %r3819 = load i64, ptr %t3818
  ret i64 %r3819
}
define i64 @rt_vec_new() {
entry:
  %t3820 = alloca i64
  %t3822 = alloca i64
  %t3825 = alloca i64
  %t3826 = alloca i64
  %t3830 = alloca i64
  %t3833 = alloca i64
  %t3834 = alloca i64
  %t3837 = alloca i64
  %t3838 = alloca i64
  %t3842 = alloca i64
  %t3844 = alloca i64
  %t3846 = alloca i64
  %t3847 = alloca i64
  %t3852 = alloca i64
  %t3860 = alloca i64
  %t3863 = alloca i64
  %t3865 = alloca i64
  %t3866 = alloca i64
  %t3869 = alloca i64
  %t3872 = alloca i64
  %t3873 = alloca i64
  %t3877 = alloca i64
  %t3880 = alloca i64
  %t3882 = alloca i64
  %t3884 = alloca i64
  %t3887 = alloca i64
  %t3889 = alloca i64
  %t3890 = alloca i64
  %t3894 = alloca i64
  %t3896 = alloca i64
  %t3899 = alloca i64
  %t3901 = alloca i64
  %t3902 = alloca i64
  %t3906 = alloca i64
  %t3908 = alloca i64
  %t3911 = alloca i64
  %t3913 = alloca i64
  %t3914 = alloca i64
  %t3918 = alloca i64
  %t3920 = alloca i64
  %t3923 = alloca i64
  %t3925 = alloca i64
  %t3855 = alloca i64
  %t3928 = alloca i64
  %t3931 = alloca i64
  %t3932 = alloca i64
  %t3935 = alloca i64
  %t3940 = alloca i64
  %t3947 = alloca i64
  %t3950 = alloca i64
  %t3951 = alloca i64
  %t3955 = alloca i64
  %t3957 = alloca i64
  %t3958 = alloca i64
  %t3961 = alloca i64
  %t3962 = alloca i64
  %t3967 = alloca i64
  %t3974 = alloca i64
  %t3970 = alloca i64
  %t3977 = alloca i64
  %t3979 = alloca i64
  %t3980 = alloca i64
  %t3984 = alloca i64
  %t3989 = alloca i64
  %t3997 = alloca i64
  %t3992 = alloca i64
  %t3998 = alloca i64
  %t4000 = alloca i64
  %t4003 = alloca i64
  %t4006 = alloca i64
  %t4007 = alloca i64
  %t4011 = alloca i64
  %t4014 = alloca i64
  %t4017 = alloca i64
  %t4018 = alloca i64
  %t4021 = alloca i64
  %t4024 = alloca i64
  %t3943 = alloca i64
  %t4025 = alloca i64
  %t4028 = alloca i64
  %t4030 = alloca i64
  %t4032 = alloca i64
  %t4035 = alloca i64
  %t4037 = alloca i64
  %t4039 = alloca i64
  %t4041 = alloca i64
  %t4044 = alloca i64
  %t4046 = alloca i64
  %t4047 = alloca i64
  %t4051 = alloca i64
  %t4053 = alloca i64
  %t4056 = alloca i64
  %t4058 = alloca i64
  %t4059 = alloca i64
  %t4063 = alloca i64
  %t4065 = alloca i64
  %t4068 = alloca i64
  %t4070 = alloca i64
  %t4071 = alloca i64
  %t4075 = alloca i64
  %t4077 = alloca i64
  %t4080 = alloca i64
  %t4081 = alloca i64
  %t4084 = alloca i64
  %t4085 = alloca i64
  %t4089 = alloca i64
  %t4092 = alloca i64
  %t4094 = alloca i64
  store i64 9, ptr %t3820
  %r3821 = load i64, ptr %t3820
  store i64 9, ptr %t3822
  %r3823 = load i64, ptr %t3822
  %r3824 = call i64 @rt_st(i64 %r3823)
  store i64 %r3824, ptr %t3825
  store i64 1, ptr %t3826
  %r3827 = load i64, ptr %t3825
  %r3828 = load i64, ptr %t3826
  %r3829 = call i64 @rt_wadd(i64 %r3827, i64 %r3828, i64 7)
  store i64 %r3829, ptr %t3830
  %r3831 = load i64, ptr %t3830
  %r3832 = call i64 @rt_set_st(i64 %r3821,i64 %r3831)
  store i64 %r3832, ptr %t3833
  store i64 8, ptr %t3834
  %r3835 = load i64, ptr %t3834
  %r3836 = call i64 @rt_st(i64 %r3835)
  store i64 %r3836, ptr %t3837
  store i64 1, ptr %t3838
  %r3839 = load i64, ptr %t3837
  %r3840 = load i64, ptr %t3838
  %r3841 = call i64 @rt_wsub(i64 %r3839, i64 %r3840, i64 7)
  store i64 %r3841, ptr %t3842
  %r3843 = load i64, ptr %t3842
  store i64 %r3843, ptr %t3844
  %r3845 = load i64, ptr %t3844
  store i64 %r3845, ptr %t3846
  store i64 0, ptr %t3847
  %r3848 = load i64, ptr %t3846
  %r3849 = load i64, ptr %t3847
  %r3850 = icmp sge i64 %r3848, %r3849
  %r3851 = zext i1 %r3850 to i64
  store i64 %r3851, ptr %t3852
  %r3853 = load i64, ptr %t3852
  %r3854 = icmp ne i64 %r3853, 0
  store i64 zeroinitializer, ptr %t3855
  br i1 %r3854, label %L3856, label %L3858
L3856:
  %r3859 = load i64, ptr %t3844
  store i64 %r3859, ptr %t3860
  %r3861 = load i64, ptr %t3860
  %r3862 = call i64 @rt_v_slot(i64 %r3861)
  store i64 %r3862, ptr %t3863
  %r3864 = load i64, ptr %t3863
  store i64 %r3864, ptr %t3865
  store i64 8, ptr %t3866
  %r3867 = load i64, ptr %t3866
  %r3868 = load i64, ptr %t3865
  store i64 %r3868, ptr %t3869
  %r3870 = load i64, ptr %t3869
  %r3871 = call i64 @rt_peek(i64 %r3870)
  store i64 %r3871, ptr %t3872
  store i64 1, ptr %t3873
  %r3874 = load i64, ptr %t3872
  %r3875 = load i64, ptr %t3873
  %r3876 = call i64 @rt_wadd(i64 %r3874, i64 %r3875, i64 7)
  store i64 %r3876, ptr %t3877
  %r3878 = load i64, ptr %t3877
  %r3879 = call i64 @rt_set_st(i64 %r3867,i64 %r3878)
  store i64 %r3879, ptr %t3880
  %r3881 = load i64, ptr %t3865
  store i64 %r3881, ptr %t3882
  %r3883 = load i64, ptr %t3882
  store i64 0, ptr %t3884
  %r3885 = load i64, ptr %t3884
  %r3886 = call i64 @rt_poke(i64 %r3883,i64 %r3885)
  store i64 %r3886, ptr %t3887
  %r3888 = load i64, ptr %t3865
  store i64 %r3888, ptr %t3889
  store i64 8, ptr %t3890
  %r3891 = load i64, ptr %t3889
  %r3892 = load i64, ptr %t3890
  %r3893 = call i64 @rt_wadd(i64 %r3891, i64 %r3892, i64 7)
  store i64 %r3893, ptr %t3894
  %r3895 = load i64, ptr %t3894
  store i64 0, ptr %t3896
  %r3897 = load i64, ptr %t3896
  %r3898 = call i64 @rt_poke(i64 %r3895,i64 %r3897)
  store i64 %r3898, ptr %t3899
  %r3900 = load i64, ptr %t3865
  store i64 %r3900, ptr %t3901
  store i64 16, ptr %t3902
  %r3903 = load i64, ptr %t3901
  %r3904 = load i64, ptr %t3902
  %r3905 = call i64 @rt_wadd(i64 %r3903, i64 %r3904, i64 7)
  store i64 %r3905, ptr %t3906
  %r3907 = load i64, ptr %t3906
  store i64 0, ptr %t3908
  %r3909 = load i64, ptr %t3908
  %r3910 = call i64 @rt_poke(i64 %r3907,i64 %r3909)
  store i64 %r3910, ptr %t3911
  %r3912 = load i64, ptr %t3865
  store i64 %r3912, ptr %t3913
  store i64 24, ptr %t3914
  %r3915 = load i64, ptr %t3913
  %r3916 = load i64, ptr %t3914
  %r3917 = call i64 @rt_wadd(i64 %r3915, i64 %r3916, i64 7)
  store i64 %r3917, ptr %t3918
  %r3919 = load i64, ptr %t3918
  store i64 0, ptr %t3920
  %r3921 = load i64, ptr %t3920
  %r3922 = call i64 @rt_poke(i64 %r3919,i64 %r3921)
  store i64 %r3922, ptr %t3923
  %r3924 = load i64, ptr %t3844
  store i64 %r3924, ptr %t3925
  %r3926 = load i64, ptr %t3925
  ret i64 %r3926
L3927:
  store i64 0, ptr %t3855
  br label %L3858
L3858:
  store i64 6, ptr %t3928
  %r3929 = load i64, ptr %t3928
  %r3930 = call i64 @rt_st(i64 %r3929)
  store i64 %r3930, ptr %t3931
  store i64 7, ptr %t3932
  %r3933 = load i64, ptr %t3932
  %r3934 = call i64 @rt_st(i64 %r3933)
  store i64 %r3934, ptr %t3935
  %r3936 = load i64, ptr %t3931
  %r3937 = load i64, ptr %t3935
  %r3938 = icmp eq i64 %r3936, %r3937
  %r3939 = zext i1 %r3938 to i64
  store i64 %r3939, ptr %t3940
  %r3941 = load i64, ptr %t3940
  %r3942 = icmp ne i64 %r3941, 0
  store i64 zeroinitializer, ptr %t3943
  br i1 %r3942, label %L3944, label %L3946
L3944:
  store i64 7, ptr %t3947
  %r3948 = load i64, ptr %t3947
  %r3949 = call i64 @rt_st(i64 %r3948)
  store i64 %r3949, ptr %t3950
  store i64 2, ptr %t3951
  %r3952 = load i64, ptr %t3950
  %r3953 = load i64, ptr %t3951
  %r3954 = call i64 @rt_wmul(i64 %r3952, i64 %r3953, i64 7)
  store i64 %r3954, ptr %t3955
  %r3956 = load i64, ptr %t3955
  store i64 %r3956, ptr %t3957
  store i64 7, ptr %t3958
  %r3959 = load i64, ptr %t3958
  %r3960 = call i64 @rt_st(i64 %r3959)
  store i64 %r3960, ptr %t3961
  store i64 16, ptr %t3962
  %r3963 = load i64, ptr %t3961
  %r3964 = load i64, ptr %t3962
  %r3965 = icmp slt i64 %r3963, %r3964
  %r3966 = zext i1 %r3965 to i64
  store i64 %r3966, ptr %t3967
  %r3968 = load i64, ptr %t3967
  %r3969 = icmp ne i64 %r3968, 0
  store i64 zeroinitializer, ptr %t3970
  br i1 %r3969, label %L3971, label %L3973
L3971:
  store i64 16, ptr %t3974
  %r3975 = load i64, ptr %t3974
  store i64 %r3975, ptr %t3957
  store i64 0, ptr %t3970
  br label %L3973
L3973:
  %r3976 = load i64, ptr %t3957
  store i64 %r3976, ptr %t3977
  %r3978 = call i64 @rt_max_word()
  store i64 %r3978, ptr %t3979
  store i64 32, ptr %t3980
  %r3981 = load i64, ptr %t3979
  %r3982 = load i64, ptr %t3980
  %r3983 = call i64 @rt_wquotient(i64 %r3981, i64 %r3982, i64 7)
  store i64 %r3983, ptr %t3984
  %r3985 = load i64, ptr %t3977
  %r3986 = load i64, ptr %t3984
  %r3987 = icmp sgt i64 %r3985, %r3986
  %r3988 = zext i1 %r3987 to i64
  store i64 %r3988, ptr %t3989
  %r3990 = load i64, ptr %t3989
  %r3991 = icmp ne i64 %r3990, 0
  store i64 zeroinitializer, ptr %t3992
  br i1 %r3991, label %L3993, label %L3995
L3993:
  %r3996 = call i64 @rt_sv_fail()
  store i64 %r3996, ptr %t3997
  store i64 0, ptr %t3992
  br label %L3995
L3995:
  store i64 5, ptr %t3998
  %r3999 = load i64, ptr %t3998
  store i64 5, ptr %t4000
  %r4001 = load i64, ptr %t4000
  %r4002 = call i64 @rt_st(i64 %r4001)
  store i64 %r4002, ptr %t4003
  %r4004 = load i64, ptr %t4003
  %r4005 = load i64, ptr %t3957
  store i64 %r4005, ptr %t4006
  store i64 32, ptr %t4007
  %r4008 = load i64, ptr %t4006
  %r4009 = load i64, ptr %t4007
  %r4010 = call i64 @rt_wmul(i64 %r4008, i64 %r4009, i64 7)
  store i64 %r4010, ptr %t4011
  %r4012 = load i64, ptr %t4011
  %r4013 = call i64 @rt_resize(i64 %r4004,i64 %r4012)
  store i64 %r4013, ptr %t4014
  %r4015 = load i64, ptr %t4014
  %r4016 = call i64 @rt_set_st(i64 %r3999,i64 %r4015)
  store i64 %r4016, ptr %t4017
  store i64 7, ptr %t4018
  %r4019 = load i64, ptr %t4018
  %r4020 = load i64, ptr %t3957
  store i64 %r4020, ptr %t4021
  %r4022 = load i64, ptr %t4021
  %r4023 = call i64 @rt_set_st(i64 %r4019,i64 %r4022)
  store i64 %r4023, ptr %t4024
  store i64 0, ptr %t3943
  br label %L3946
L3946:
  store i64 6, ptr %t4025
  %r4026 = load i64, ptr %t4025
  %r4027 = call i64 @rt_st(i64 %r4026)
  store i64 %r4027, ptr %t4028
  %r4029 = load i64, ptr %t4028
  store i64 %r4029, ptr %t4030
  %r4031 = load i64, ptr %t4030
  store i64 %r4031, ptr %t4032
  %r4033 = load i64, ptr %t4032
  %r4034 = call i64 @rt_v_slot(i64 %r4033)
  store i64 %r4034, ptr %t4035
  %r4036 = load i64, ptr %t4035
  store i64 %r4036, ptr %t4037
  %r4038 = load i64, ptr %t4037
  store i64 %r4038, ptr %t4039
  %r4040 = load i64, ptr %t4039
  store i64 0, ptr %t4041
  %r4042 = load i64, ptr %t4041
  %r4043 = call i64 @rt_poke(i64 %r4040,i64 %r4042)
  store i64 %r4043, ptr %t4044
  %r4045 = load i64, ptr %t4037
  store i64 %r4045, ptr %t4046
  store i64 8, ptr %t4047
  %r4048 = load i64, ptr %t4046
  %r4049 = load i64, ptr %t4047
  %r4050 = call i64 @rt_wadd(i64 %r4048, i64 %r4049, i64 7)
  store i64 %r4050, ptr %t4051
  %r4052 = load i64, ptr %t4051
  store i64 0, ptr %t4053
  %r4054 = load i64, ptr %t4053
  %r4055 = call i64 @rt_poke(i64 %r4052,i64 %r4054)
  store i64 %r4055, ptr %t4056
  %r4057 = load i64, ptr %t4037
  store i64 %r4057, ptr %t4058
  store i64 16, ptr %t4059
  %r4060 = load i64, ptr %t4058
  %r4061 = load i64, ptr %t4059
  %r4062 = call i64 @rt_wadd(i64 %r4060, i64 %r4061, i64 7)
  store i64 %r4062, ptr %t4063
  %r4064 = load i64, ptr %t4063
  store i64 0, ptr %t4065
  %r4066 = load i64, ptr %t4065
  %r4067 = call i64 @rt_poke(i64 %r4064,i64 %r4066)
  store i64 %r4067, ptr %t4068
  %r4069 = load i64, ptr %t4037
  store i64 %r4069, ptr %t4070
  store i64 24, ptr %t4071
  %r4072 = load i64, ptr %t4070
  %r4073 = load i64, ptr %t4071
  %r4074 = call i64 @rt_wadd(i64 %r4072, i64 %r4073, i64 7)
  store i64 %r4074, ptr %t4075
  %r4076 = load i64, ptr %t4075
  store i64 0, ptr %t4077
  %r4078 = load i64, ptr %t4077
  %r4079 = call i64 @rt_poke(i64 %r4076,i64 %r4078)
  store i64 %r4079, ptr %t4080
  store i64 6, ptr %t4081
  %r4082 = load i64, ptr %t4081
  %r4083 = load i64, ptr %t4030
  store i64 %r4083, ptr %t4084
  store i64 1, ptr %t4085
  %r4086 = load i64, ptr %t4084
  %r4087 = load i64, ptr %t4085
  %r4088 = call i64 @rt_wadd(i64 %r4086, i64 %r4087, i64 7)
  store i64 %r4088, ptr %t4089
  %r4090 = load i64, ptr %t4089
  %r4091 = call i64 @rt_set_st(i64 %r4082,i64 %r4090)
  store i64 %r4091, ptr %t4092
  %r4093 = load i64, ptr %t4030
  store i64 %r4093, ptr %t4094
  %r4095 = load i64, ptr %t4094
  ret i64 %r4095
}
define i64 @rt_vec_obj(i64 %a84) {
entry:
  %t4096 = alloca i64
  %t4098 = alloca i64
  %t4099 = alloca i64
  %t4104 = alloca i64
  %t4106 = alloca i64
  %t4112 = alloca i64
  %t4113 = alloca i64
  %t4116 = alloca i64
  %t4121 = alloca i64
  %t4130 = alloca i64
  %t4132 = alloca i64
  %t4134 = alloca i64
  %t4125 = alloca i64
  %t4136 = alloca i64
  %t4139 = alloca i64
  %t4141 = alloca i64
  %t4143 = alloca i64
  %t4144 = alloca i64
  %t4148 = alloca i64
  %t4151 = alloca i64
  %t4152 = alloca i64
  %t4157 = alloca i64
  %t4165 = alloca i64
  %t4167 = alloca i64
  %t4169 = alloca i64
  %t4160 = alloca i64
  %t4171 = alloca i64
  store i64 %a84, ptr %t4096
  %r4097 = load i64, ptr %t4096
  store i64 %r4097, ptr %t4098
  store i64 0, ptr %t4099
  %r4100 = load i64, ptr %t4098
  %r4101 = load i64, ptr %t4099
  %r4102 = icmp slt i64 %r4100, %r4101
  %r4103 = zext i1 %r4102 to i64
  store i64 %r4103, ptr %t4104
  %r4105 = load i64, ptr %t4104
  store i64 %r4105, ptr %t4106
  %r4107 = load i64, ptr %t4106
  %r4108 = icmp ne i64 %r4107, 0
  br i1 %r4108, label %L4110, label %L4109
L4109:
  %r4111 = load i64, ptr %t4096
  store i64 %r4111, ptr %t4112
  store i64 6, ptr %t4113
  %r4114 = load i64, ptr %t4113
  %r4115 = call i64 @rt_st(i64 %r4114)
  store i64 %r4115, ptr %t4116
  %r4117 = load i64, ptr %t4112
  %r4118 = load i64, ptr %t4116
  %r4119 = icmp sge i64 %r4117, %r4118
  %r4120 = zext i1 %r4119 to i64
  store i64 %r4120, ptr %t4121
  %r4122 = load i64, ptr %t4121
  store i64 %r4122, ptr %t4106
  br label %L4110
L4110:
  %r4123 = load i64, ptr %t4106
  %r4124 = icmp ne i64 %r4123, 0
  store i64 zeroinitializer, ptr %t4125
  br i1 %r4124, label %L4126, label %L4128
L4126:
  %r4129 = call i64 @rt_m_prefix()
  store i64 %r4129, ptr %t4130
  %r4131 = call i64 @rt_m_vec_range()
  store i64 %r4131, ptr %t4132
  %r4133 = call i64 @rt_die()
  store i64 %r4133, ptr %t4134
  store i64 0, ptr %t4125
  br label %L4128
L4128:
  %r4135 = load i64, ptr %t4096
  store i64 %r4135, ptr %t4136
  %r4137 = load i64, ptr %t4136
  %r4138 = call i64 @rt_v_slot(i64 %r4137)
  store i64 %r4138, ptr %t4139
  %r4140 = load i64, ptr %t4139
  store i64 %r4140, ptr %t4141
  %r4142 = load i64, ptr %t4141
  store i64 %r4142, ptr %t4143
  store i64 8, ptr %t4144
  %r4145 = load i64, ptr %t4143
  %r4146 = load i64, ptr %t4144
  %r4147 = call i64 @rt_wadd(i64 %r4145, i64 %r4146, i64 7)
  store i64 %r4147, ptr %t4148
  %r4149 = load i64, ptr %t4148
  %r4150 = call i64 @rt_peek(i64 %r4149)
  store i64 %r4150, ptr %t4151
  store i64 -1, ptr %t4152
  %r4153 = load i64, ptr %t4151
  %r4154 = load i64, ptr %t4152
  %r4155 = icmp eq i64 %r4153, %r4154
  %r4156 = zext i1 %r4155 to i64
  store i64 %r4156, ptr %t4157
  %r4158 = load i64, ptr %t4157
  %r4159 = icmp ne i64 %r4158, 0
  store i64 zeroinitializer, ptr %t4160
  br i1 %r4159, label %L4161, label %L4163
L4161:
  %r4164 = call i64 @rt_m_prefix()
  store i64 %r4164, ptr %t4165
  %r4166 = call i64 @rt_m_vec_freed()
  store i64 %r4166, ptr %t4167
  %r4168 = call i64 @rt_die()
  store i64 %r4168, ptr %t4169
  store i64 0, ptr %t4160
  br label %L4163
L4163:
  %r4170 = load i64, ptr %t4141
  store i64 %r4170, ptr %t4171
  %r4172 = load i64, ptr %t4171
  ret i64 %r4172
}
define i64 @rt_vec_drop_elem(i64 %a85,i64 %a86) {
entry:
  %t4173 = alloca i64
  %t4174 = alloca i64
  %t4176 = alloca i64
  %t4177 = alloca i64
  %t4182 = alloca i64
  %t4190 = alloca i64
  %t4193 = alloca i64
  %t4195 = alloca i64
  %t4196 = alloca i64
  %t4201 = alloca i64
  %t4209 = alloca i64
  %t4212 = alloca i64
  %t4214 = alloca i64
  %t4215 = alloca i64
  %t4220 = alloca i64
  %t4227 = alloca i64
  %t4230 = alloca i64
  %t4231 = alloca i64
  %t4236 = alloca i64
  %t4244 = alloca i64
  %t4246 = alloca i64
  %t4248 = alloca i64
  %t4239 = alloca i64
  %t4249 = alloca i64
  %t4252 = alloca i64
  %t4255 = alloca i64
  %t4258 = alloca i64
  %t4223 = alloca i64
  %t4204 = alloca i64
  %t4185 = alloca i64
  store i64 %a85, ptr %t4173
  store i64 %a86, ptr %t4174
  %r4175 = load i64, ptr %t4173
  store i64 %r4175, ptr %t4176
  store i64 3, ptr %t4177
  %r4178 = load i64, ptr %t4176
  %r4179 = load i64, ptr %t4177
  %r4180 = icmp eq i64 %r4178, %r4179
  %r4181 = zext i1 %r4180 to i64
  store i64 %r4181, ptr %t4182
  %r4183 = load i64, ptr %t4182
  %r4184 = icmp ne i64 %r4183, 0
  store i64 zeroinitializer, ptr %t4185
  br i1 %r4184, label %L4186, label %L4187
L4186:
  %r4189 = load i64, ptr %t4174
  store i64 %r4189, ptr %t4190
  %r4191 = load i64, ptr %t4190
  %r4192 = call i64 @rt_str_free(i64 %r4191)
  store i64 %r4192, ptr %t4193
  store i64 0, ptr %t4185
  br label %L4188
L4187:
  %r4194 = load i64, ptr %t4173
  store i64 %r4194, ptr %t4195
  store i64 1000000, ptr %t4196
  %r4197 = load i64, ptr %t4195
  %r4198 = load i64, ptr %t4196
  %r4199 = icmp sge i64 %r4197, %r4198
  %r4200 = zext i1 %r4199 to i64
  store i64 %r4200, ptr %t4201
  %r4202 = load i64, ptr %t4201
  %r4203 = icmp ne i64 %r4202, 0
  store i64 zeroinitializer, ptr %t4204
  br i1 %r4203, label %L4205, label %L4206
L4205:
  %r4208 = load i64, ptr %t4174
  store i64 %r4208, ptr %t4209
  %r4210 = load i64, ptr %t4209
  %r4211 = call i64 @rt_vec_free(i64 %r4210)
  store i64 %r4211, ptr %t4212
  store i64 0, ptr %t4204
  br label %L4207
L4206:
  %r4213 = load i64, ptr %t4173
  store i64 %r4213, ptr %t4214
  store i64 1000, ptr %t4215
  %r4216 = load i64, ptr %t4214
  %r4217 = load i64, ptr %t4215
  %r4218 = icmp sge i64 %r4216, %r4217
  %r4219 = zext i1 %r4218 to i64
  store i64 %r4219, ptr %t4220
  %r4221 = load i64, ptr %t4220
  %r4222 = icmp ne i64 %r4221, 0
  store i64 zeroinitializer, ptr %t4223
  br i1 %r4222, label %L4224, label %L4226
L4224:
  store i64 12, ptr %t4227
  %r4228 = load i64, ptr %t4227
  %r4229 = call i64 @rt_st(i64 %r4228)
  store i64 %r4229, ptr %t4230
  store i64 0, ptr %t4231
  %r4232 = load i64, ptr %t4230
  %r4233 = load i64, ptr %t4231
  %r4234 = icmp eq i64 %r4232, %r4233
  %r4235 = zext i1 %r4234 to i64
  store i64 %r4235, ptr %t4236
  %r4237 = load i64, ptr %t4236
  %r4238 = icmp ne i64 %r4237, 0
  store i64 zeroinitializer, ptr %t4239
  br i1 %r4238, label %L4240, label %L4242
L4240:
  %r4243 = call i64 @rt_m_prefix()
  store i64 %r4243, ptr %t4244
  %r4245 = call i64 @rt_m_drop_hook()
  store i64 %r4245, ptr %t4246
  %r4247 = call i64 @rt_die()
  store i64 %r4247, ptr %t4248
  store i64 0, ptr %t4239
  br label %L4242
L4242:
  store i64 12, ptr %t4249
  %r4250 = load i64, ptr %t4249
  %r4251 = call i64 @rt_st(i64 %r4250)
  store i64 %r4251, ptr %t4252
  %r4253 = load i64, ptr %t4252
  %r4254 = load i64, ptr %t4173
  store i64 %r4254, ptr %t4255
  %r4256 = load i64, ptr %t4255
  %r4257 = load i64, ptr %t4174
  store i64 %r4257, ptr %t4258
  %r4259 = load i64, ptr %t4258
  %r4260 = load i64, ptr %t4252
  %r4261 = load i64, ptr %t4255
  %r4262 = load i64, ptr %t4258
  call void @tr_call2v(i64 %r4260, i64 %r4261, i64 %r4262)
  store i64 0, ptr %t4223
  br label %L4226
L4226:
  %r4263 = load i64, ptr %t4223
  store i64 %r4263, ptr %t4204
  br label %L4207
L4207:
  %r4264 = load i64, ptr %t4204
  store i64 %r4264, ptr %t4185
  br label %L4188
L4188:
  %r4265 = load i64, ptr %t4185
  ret i64 %r4265
}
define i64 @rt_vec_copy_elem(i64 %a87,i64 %a88) {
entry:
  %t4266 = alloca i64
  %t4267 = alloca i64
  %t4269 = alloca i64
  %t4270 = alloca i64
  %t4275 = alloca i64
  %t4283 = alloca i64
  %t4286 = alloca i64
  %t4278 = alloca i64
  %t4290 = alloca i64
  %t4291 = alloca i64
  %t4296 = alloca i64
  %t4304 = alloca i64
  %t4307 = alloca i64
  %t4299 = alloca i64
  %t4311 = alloca i64
  %t4312 = alloca i64
  %t4317 = alloca i64
  %t4324 = alloca i64
  %t4327 = alloca i64
  %t4328 = alloca i64
  %t4333 = alloca i64
  %t4341 = alloca i64
  %t4343 = alloca i64
  %t4345 = alloca i64
  %t4336 = alloca i64
  %t4346 = alloca i64
  %t4349 = alloca i64
  %t4352 = alloca i64
  %t4355 = alloca i64
  %t4361 = alloca i64
  %t4320 = alloca i64
  %t4365 = alloca i64
  store i64 %a87, ptr %t4266
  store i64 %a88, ptr %t4267
  %r4268 = load i64, ptr %t4266
  store i64 %r4268, ptr %t4269
  store i64 3, ptr %t4270
  %r4271 = load i64, ptr %t4269
  %r4272 = load i64, ptr %t4270
  %r4273 = icmp eq i64 %r4271, %r4272
  %r4274 = zext i1 %r4273 to i64
  store i64 %r4274, ptr %t4275
  %r4276 = load i64, ptr %t4275
  %r4277 = icmp ne i64 %r4276, 0
  store i64 zeroinitializer, ptr %t4278
  br i1 %r4277, label %L4279, label %L4281
L4279:
  %r4282 = load i64, ptr %t4267
  store i64 %r4282, ptr %t4283
  %r4284 = load i64, ptr %t4283
  %r4285 = call i64 @rt_str_copy(i64 %r4284)
  store i64 %r4285, ptr %t4286
  %r4287 = load i64, ptr %t4286
  ret i64 %r4287
L4288:
  store i64 0, ptr %t4278
  br label %L4281
L4281:
  %r4289 = load i64, ptr %t4266
  store i64 %r4289, ptr %t4290
  store i64 1000000, ptr %t4291
  %r4292 = load i64, ptr %t4290
  %r4293 = load i64, ptr %t4291
  %r4294 = icmp sge i64 %r4292, %r4293
  %r4295 = zext i1 %r4294 to i64
  store i64 %r4295, ptr %t4296
  %r4297 = load i64, ptr %t4296
  %r4298 = icmp ne i64 %r4297, 0
  store i64 zeroinitializer, ptr %t4299
  br i1 %r4298, label %L4300, label %L4302
L4300:
  %r4303 = load i64, ptr %t4267
  store i64 %r4303, ptr %t4304
  %r4305 = load i64, ptr %t4304
  %r4306 = call i64 @rt_vec_copy(i64 %r4305)
  store i64 %r4306, ptr %t4307
  %r4308 = load i64, ptr %t4307
  ret i64 %r4308
L4309:
  store i64 0, ptr %t4299
  br label %L4302
L4302:
  %r4310 = load i64, ptr %t4266
  store i64 %r4310, ptr %t4311
  store i64 1000, ptr %t4312
  %r4313 = load i64, ptr %t4311
  %r4314 = load i64, ptr %t4312
  %r4315 = icmp sge i64 %r4313, %r4314
  %r4316 = zext i1 %r4315 to i64
  store i64 %r4316, ptr %t4317
  %r4318 = load i64, ptr %t4317
  %r4319 = icmp ne i64 %r4318, 0
  store i64 zeroinitializer, ptr %t4320
  br i1 %r4319, label %L4321, label %L4323
L4321:
  store i64 11, ptr %t4324
  %r4325 = load i64, ptr %t4324
  %r4326 = call i64 @rt_st(i64 %r4325)
  store i64 %r4326, ptr %t4327
  store i64 0, ptr %t4328
  %r4329 = load i64, ptr %t4327
  %r4330 = load i64, ptr %t4328
  %r4331 = icmp eq i64 %r4329, %r4330
  %r4332 = zext i1 %r4331 to i64
  store i64 %r4332, ptr %t4333
  %r4334 = load i64, ptr %t4333
  %r4335 = icmp ne i64 %r4334, 0
  store i64 zeroinitializer, ptr %t4336
  br i1 %r4335, label %L4337, label %L4339
L4337:
  %r4340 = call i64 @rt_m_prefix()
  store i64 %r4340, ptr %t4341
  %r4342 = call i64 @rt_m_copy_hook()
  store i64 %r4342, ptr %t4343
  %r4344 = call i64 @rt_die()
  store i64 %r4344, ptr %t4345
  store i64 0, ptr %t4336
  br label %L4339
L4339:
  store i64 11, ptr %t4346
  %r4347 = load i64, ptr %t4346
  %r4348 = call i64 @rt_st(i64 %r4347)
  store i64 %r4348, ptr %t4349
  %r4350 = load i64, ptr %t4349
  %r4351 = load i64, ptr %t4266
  store i64 %r4351, ptr %t4352
  %r4353 = load i64, ptr %t4352
  %r4354 = load i64, ptr %t4267
  store i64 %r4354, ptr %t4355
  %r4356 = load i64, ptr %t4355
  %r4357 = load i64, ptr %t4349
  %r4358 = load i64, ptr %t4352
  %r4359 = load i64, ptr %t4355
  %r4360 = call i64 @tr_call2(i64 %r4357, i64 %r4358, i64 %r4359)
  store i64 %r4360, ptr %t4361
  %r4362 = load i64, ptr %t4361
  ret i64 %r4362
L4363:
  store i64 0, ptr %t4320
  br label %L4323
L4323:
  %r4364 = load i64, ptr %t4267
  store i64 %r4364, ptr %t4365
  %r4366 = load i64, ptr %t4365
  ret i64 %r4366
}
define i64 @rt_vec_free(i64 %a89) {
entry:
  %t4367 = alloca i64
  %t4369 = alloca i64
  %t4370 = alloca i64
  %t4375 = alloca i64
  %t4382 = alloca i64
  %t4378 = alloca i64
  %t4386 = alloca i64
  %t4389 = alloca i64
  %t4391 = alloca i64
  %t4393 = alloca i64
  %t4396 = alloca i64
  %t4398 = alloca i64
  %t4400 = alloca i64
  %t4401 = alloca i64
  %t4405 = alloca i64
  %t4408 = alloca i64
  %t4410 = alloca i64
  %t4411 = alloca i64
  %t4413 = alloca i64
  %t4418 = alloca i64
  %t4420 = alloca i64
  %t4425 = alloca i64
  %t4429 = alloca i64
  %t4432 = alloca i64
  %t4435 = alloca i64
  %t4436 = alloca i64
  %t4440 = alloca i64
  %t4443 = alloca i64
  %t4445 = alloca i64
  %t4446 = alloca i64
  %t4450 = alloca i64
  %t4454 = alloca i64
  %t4457 = alloca i64
  %t4460 = alloca i64
  %t4461 = alloca i64
  %t4465 = alloca i64
  %t4468 = alloca i64
  %t4471 = alloca i64
  %t4473 = alloca i64
  %t4475 = alloca i64
  %t4476 = alloca i64
  %t4480 = alloca i64
  %t4483 = alloca i64
  %t4487 = alloca i64
  %t4488 = alloca i64
  %t4492 = alloca i64
  %t4494 = alloca i64
  %t4497 = alloca i64
  %t4499 = alloca i64
  %t4500 = alloca i64
  %t4504 = alloca i64
  %t4506 = alloca i64
  %t4509 = alloca i64
  %t4511 = alloca i64
  %t4513 = alloca i64
  %t4516 = alloca i64
  %t4517 = alloca i64
  %t4521 = alloca i64
  %t4524 = alloca i64
  %t4525 = alloca i64
  %t4528 = alloca i64
  %t4529 = alloca i64
  %t4533 = alloca i64
  %t4536 = alloca i64
  %t4537 = alloca i64
  %t4539 = alloca i64
  %t4542 = alloca i64
  %t4543 = alloca i64
  %t4547 = alloca i64
  %t4550 = alloca i64
  %t4551 = alloca i64
  store i64 %a89, ptr %t4367
  %r4368 = load i64, ptr %t4367
  store i64 %r4368, ptr %t4369
  store i64 -1, ptr %t4370
  %r4371 = load i64, ptr %t4369
  %r4372 = load i64, ptr %t4370
  %r4373 = icmp eq i64 %r4371, %r4372
  %r4374 = zext i1 %r4373 to i64
  store i64 %r4374, ptr %t4375
  %r4376 = load i64, ptr %t4375
  %r4377 = icmp ne i64 %r4376, 0
  store i64 zeroinitializer, ptr %t4378
  br i1 %r4377, label %L4379, label %L4381
L4379:
  store i64 0, ptr %t4382
  %r4383 = load i64, ptr %t4382
  ret i64 %r4383
L4384:
  store i64 0, ptr %t4378
  br label %L4381
L4381:
  %r4385 = load i64, ptr %t4367
  store i64 %r4385, ptr %t4386
  %r4387 = load i64, ptr %t4386
  %r4388 = call i64 @rt_vec_obj(i64 %r4387)
  store i64 %r4388, ptr %t4389
  %r4390 = load i64, ptr %t4389
  store i64 %r4390, ptr %t4391
  %r4392 = load i64, ptr %t4391
  store i64 %r4392, ptr %t4393
  %r4394 = load i64, ptr %t4393
  %r4395 = call i64 @rt_peek(i64 %r4394)
  store i64 %r4395, ptr %t4396
  %r4397 = load i64, ptr %t4396
  store i64 %r4397, ptr %t4398
  %r4399 = load i64, ptr %t4391
  store i64 %r4399, ptr %t4400
  store i64 24, ptr %t4401
  %r4402 = load i64, ptr %t4400
  %r4403 = load i64, ptr %t4401
  %r4404 = call i64 @rt_wadd(i64 %r4402, i64 %r4403, i64 7)
  store i64 %r4404, ptr %t4405
  %r4406 = load i64, ptr %t4405
  %r4407 = call i64 @rt_peek(i64 %r4406)
  store i64 %r4407, ptr %t4408
  %r4409 = load i64, ptr %t4408
  store i64 %r4409, ptr %t4410
  store i64 0, ptr %t4411
  %r4412 = load i64, ptr %t4411
  store i64 %r4412, ptr %t4413
  br label %L4414
L4414:
  %r4417 = load i64, ptr %t4413
  store i64 %r4417, ptr %t4418
  %r4419 = load i64, ptr %t4398
  store i64 %r4419, ptr %t4420
  %r4421 = load i64, ptr %t4418
  %r4422 = load i64, ptr %t4420
  %r4423 = icmp slt i64 %r4421, %r4422
  %r4424 = zext i1 %r4423 to i64
  store i64 %r4424, ptr %t4425
  %r4426 = load i64, ptr %t4425
  %r4427 = icmp ne i64 %r4426, 0
  br i1 %r4427, label %L4415, label %L4416
L4415:
  %r4428 = load i64, ptr %t4410
  store i64 %r4428, ptr %t4429
  %r4430 = load i64, ptr %t4429
  %r4431 = load i64, ptr %t4367
  store i64 %r4431, ptr %t4432
  %r4433 = load i64, ptr %t4432
  %r4434 = call i64 @rt_v_slot(i64 %r4433)
  store i64 %r4434, ptr %t4435
  store i64 16, ptr %t4436
  %r4437 = load i64, ptr %t4435
  %r4438 = load i64, ptr %t4436
  %r4439 = call i64 @rt_wadd(i64 %r4437, i64 %r4438, i64 7)
  store i64 %r4439, ptr %t4440
  %r4441 = load i64, ptr %t4440
  %r4442 = call i64 @rt_peek(i64 %r4441)
  store i64 %r4442, ptr %t4443
  %r4444 = load i64, ptr %t4413
  store i64 %r4444, ptr %t4445
  store i64 8, ptr %t4446
  %r4447 = load i64, ptr %t4445
  %r4448 = load i64, ptr %t4446
  %r4449 = call i64 @rt_wmul(i64 %r4447, i64 %r4448, i64 7)
  store i64 %r4449, ptr %t4450
  %r4451 = load i64, ptr %t4443
  %r4452 = load i64, ptr %t4450
  %r4453 = call i64 @rt_wadd(i64 %r4451, i64 %r4452, i64 7)
  store i64 %r4453, ptr %t4454
  %r4455 = load i64, ptr %t4454
  %r4456 = call i64 @rt_peek(i64 %r4455)
  store i64 %r4456, ptr %t4457
  %r4458 = load i64, ptr %t4457
  %r4459 = call i64 @rt_vec_drop_elem(i64 %r4430,i64 %r4458)
  store i64 %r4459, ptr %t4460
  store i64 1, ptr %t4461
  %r4462 = load i64, ptr %t4413
  %r4463 = load i64, ptr %t4461
  %r4464 = call i64 @rt_wadd(i64 %r4462, i64 %r4463, i64 7)
  store i64 %r4464, ptr %t4465
  %r4466 = load i64, ptr %t4465
  store i64 %r4466, ptr %t4413
  br label %L4414
L4416:
  %r4467 = load i64, ptr %t4367
  store i64 %r4467, ptr %t4468
  %r4469 = load i64, ptr %t4468
  %r4470 = call i64 @rt_v_slot(i64 %r4469)
  store i64 %r4470, ptr %t4471
  %r4472 = load i64, ptr %t4471
  store i64 %r4472, ptr %t4473
  %r4474 = load i64, ptr %t4473
  store i64 %r4474, ptr %t4475
  store i64 16, ptr %t4476
  %r4477 = load i64, ptr %t4475
  %r4478 = load i64, ptr %t4476
  %r4479 = call i64 @rt_wadd(i64 %r4477, i64 %r4478, i64 7)
  store i64 %r4479, ptr %t4480
  %r4481 = load i64, ptr %t4480
  %r4482 = call i64 @rt_peek(i64 %r4481)
  store i64 %r4482, ptr %t4483
  %r4484 = load i64, ptr %t4483
  %r4485 = load i64, ptr %t4483
  call void @free(i64 %r4485)
  %r4486 = load i64, ptr %t4473
  store i64 %r4486, ptr %t4487
  store i64 16, ptr %t4488
  %r4489 = load i64, ptr %t4487
  %r4490 = load i64, ptr %t4488
  %r4491 = call i64 @rt_wadd(i64 %r4489, i64 %r4490, i64 7)
  store i64 %r4491, ptr %t4492
  %r4493 = load i64, ptr %t4492
  store i64 0, ptr %t4494
  %r4495 = load i64, ptr %t4494
  %r4496 = call i64 @rt_poke(i64 %r4493,i64 %r4495)
  store i64 %r4496, ptr %t4497
  %r4498 = load i64, ptr %t4473
  store i64 %r4498, ptr %t4499
  store i64 8, ptr %t4500
  %r4501 = load i64, ptr %t4499
  %r4502 = load i64, ptr %t4500
  %r4503 = call i64 @rt_wadd(i64 %r4501, i64 %r4502, i64 7)
  store i64 %r4503, ptr %t4504
  %r4505 = load i64, ptr %t4504
  store i64 -1, ptr %t4506
  %r4507 = load i64, ptr %t4506
  %r4508 = call i64 @rt_poke(i64 %r4505,i64 %r4507)
  store i64 %r4508, ptr %t4509
  %r4510 = load i64, ptr %t4473
  store i64 %r4510, ptr %t4511
  %r4512 = load i64, ptr %t4511
  store i64 8, ptr %t4513
  %r4514 = load i64, ptr %t4513
  %r4515 = call i64 @rt_st(i64 %r4514)
  store i64 %r4515, ptr %t4516
  store i64 1, ptr %t4517
  %r4518 = load i64, ptr %t4516
  %r4519 = load i64, ptr %t4517
  %r4520 = call i64 @rt_wsub(i64 %r4518, i64 %r4519, i64 7)
  store i64 %r4520, ptr %t4521
  %r4522 = load i64, ptr %t4521
  %r4523 = call i64 @rt_poke(i64 %r4512,i64 %r4522)
  store i64 %r4523, ptr %t4524
  store i64 8, ptr %t4525
  %r4526 = load i64, ptr %t4525
  %r4527 = load i64, ptr %t4367
  store i64 %r4527, ptr %t4528
  store i64 1, ptr %t4529
  %r4530 = load i64, ptr %t4528
  %r4531 = load i64, ptr %t4529
  %r4532 = call i64 @rt_wadd(i64 %r4530, i64 %r4531, i64 7)
  store i64 %r4532, ptr %t4533
  %r4534 = load i64, ptr %t4533
  %r4535 = call i64 @rt_set_st(i64 %r4526,i64 %r4534)
  store i64 %r4535, ptr %t4536
  store i64 9, ptr %t4537
  %r4538 = load i64, ptr %t4537
  store i64 9, ptr %t4539
  %r4540 = load i64, ptr %t4539
  %r4541 = call i64 @rt_st(i64 %r4540)
  store i64 %r4541, ptr %t4542
  store i64 1, ptr %t4543
  %r4544 = load i64, ptr %t4542
  %r4545 = load i64, ptr %t4543
  %r4546 = call i64 @rt_wsub(i64 %r4544, i64 %r4545, i64 7)
  store i64 %r4546, ptr %t4547
  %r4548 = load i64, ptr %t4547
  %r4549 = call i64 @rt_set_st(i64 %r4538,i64 %r4548)
  store i64 %r4549, ptr %t4550
  store i64 0, ptr %t4551
  %r4552 = load i64, ptr %t4551
  ret i64 %r4552
}
define i64 @rt_vec_len(i64 %a90) {
entry:
  %t4553 = alloca i64
  %t4555 = alloca i64
  %t4558 = alloca i64
  %t4561 = alloca i64
  store i64 %a90, ptr %t4553
  %r4554 = load i64, ptr %t4553
  store i64 %r4554, ptr %t4555
  %r4556 = load i64, ptr %t4555
  %r4557 = call i64 @rt_vec_obj(i64 %r4556)
  store i64 %r4557, ptr %t4558
  %r4559 = load i64, ptr %t4558
  %r4560 = call i64 @rt_peek(i64 %r4559)
  store i64 %r4560, ptr %t4561
  %r4562 = load i64, ptr %t4561
  ret i64 %r4562
}
define i64 @rt_vec_push(i64 %a91,i64 %a92) {
entry:
  %t4563 = alloca i64
  %t4564 = alloca i64
  %t4566 = alloca i64
  %t4569 = alloca i64
  %t4571 = alloca i64
  %t4573 = alloca i64
  %t4576 = alloca i64
  %t4578 = alloca i64
  %t4580 = alloca i64
  %t4581 = alloca i64
  %t4585 = alloca i64
  %t4587 = alloca i64
  %t4588 = alloca i64
  %t4592 = alloca i64
  %t4595 = alloca i64
  %t4600 = alloca i64
  %t4608 = alloca i64
  %t4609 = alloca i64
  %t4613 = alloca i64
  %t4616 = alloca i64
  %t4619 = alloca i64
  %t4620 = alloca i64
  %t4624 = alloca i64
  %t4626 = alloca i64
  %t4629 = alloca i64
  %t4631 = alloca i64
  %t4633 = alloca i64
  %t4635 = alloca i64
  %t4636 = alloca i64
  %t4640 = alloca i64
  %t4645 = alloca i64
  %t4653 = alloca i64
  %t4648 = alloca i64
  %t4655 = alloca i64
  %t4656 = alloca i64
  %t4660 = alloca i64
  %t4663 = alloca i64
  %t4664 = alloca i64
  %t4668 = alloca i64
  %t4671 = alloca i64
  %t4674 = alloca i64
  %t4675 = alloca i64
  %t4679 = alloca i64
  %t4682 = alloca i64
  %t4685 = alloca i64
  %t4687 = alloca i64
  %t4688 = alloca i64
  %t4692 = alloca i64
  %t4695 = alloca i64
  %t4698 = alloca i64
  %t4603 = alloca i64
  %t4700 = alloca i64
  %t4701 = alloca i64
  %t4705 = alloca i64
  %t4708 = alloca i64
  %t4710 = alloca i64
  %t4711 = alloca i64
  %t4715 = alloca i64
  %t4719 = alloca i64
  %t4722 = alloca i64
  %t4725 = alloca i64
  %t4727 = alloca i64
  %t4730 = alloca i64
  %t4731 = alloca i64
  %t4735 = alloca i64
  %t4738 = alloca i64
  %t4739 = alloca i64
  store i64 %a91, ptr %t4563
  store i64 %a92, ptr %t4564
  %r4565 = load i64, ptr %t4563
  store i64 %r4565, ptr %t4566
  %r4567 = load i64, ptr %t4566
  %r4568 = call i64 @rt_vec_obj(i64 %r4567)
  store i64 %r4568, ptr %t4569
  %r4570 = load i64, ptr %t4569
  store i64 %r4570, ptr %t4571
  %r4572 = load i64, ptr %t4571
  store i64 %r4572, ptr %t4573
  %r4574 = load i64, ptr %t4573
  %r4575 = call i64 @rt_peek(i64 %r4574)
  store i64 %r4575, ptr %t4576
  %r4577 = load i64, ptr %t4576
  store i64 %r4577, ptr %t4578
  %r4579 = load i64, ptr %t4578
  store i64 %r4579, ptr %t4580
  store i64 1, ptr %t4581
  %r4582 = load i64, ptr %t4580
  %r4583 = load i64, ptr %t4581
  %r4584 = call i64 @rt_wadd(i64 %r4582, i64 %r4583, i64 7)
  store i64 %r4584, ptr %t4585
  %r4586 = load i64, ptr %t4571
  store i64 %r4586, ptr %t4587
  store i64 8, ptr %t4588
  %r4589 = load i64, ptr %t4587
  %r4590 = load i64, ptr %t4588
  %r4591 = call i64 @rt_wadd(i64 %r4589, i64 %r4590, i64 7)
  store i64 %r4591, ptr %t4592
  %r4593 = load i64, ptr %t4592
  %r4594 = call i64 @rt_peek(i64 %r4593)
  store i64 %r4594, ptr %t4595
  %r4596 = load i64, ptr %t4585
  %r4597 = load i64, ptr %t4595
  %r4598 = icmp sgt i64 %r4596, %r4597
  %r4599 = zext i1 %r4598 to i64
  store i64 %r4599, ptr %t4600
  %r4601 = load i64, ptr %t4600
  %r4602 = icmp ne i64 %r4601, 0
  store i64 zeroinitializer, ptr %t4603
  br i1 %r4602, label %L4604, label %L4606
L4604:
  %r4607 = load i64, ptr %t4571
  store i64 %r4607, ptr %t4608
  store i64 8, ptr %t4609
  %r4610 = load i64, ptr %t4608
  %r4611 = load i64, ptr %t4609
  %r4612 = call i64 @rt_wadd(i64 %r4610, i64 %r4611, i64 7)
  store i64 %r4612, ptr %t4613
  %r4614 = load i64, ptr %t4613
  %r4615 = call i64 @rt_peek(i64 %r4614)
  store i64 %r4615, ptr %t4616
  %r4617 = load i64, ptr %t4616
  %r4618 = load i64, ptr %t4578
  store i64 %r4618, ptr %t4619
  store i64 1, ptr %t4620
  %r4621 = load i64, ptr %t4619
  %r4622 = load i64, ptr %t4620
  %r4623 = call i64 @rt_wadd(i64 %r4621, i64 %r4622, i64 7)
  store i64 %r4623, ptr %t4624
  %r4625 = load i64, ptr %t4624
  store i64 8, ptr %t4626
  %r4627 = load i64, ptr %t4626
  %r4628 = call i64 @rt_grown_cap(i64 %r4617,i64 %r4625,i64 %r4627)
  store i64 %r4628, ptr %t4629
  %r4630 = load i64, ptr %t4629
  store i64 %r4630, ptr %t4631
  %r4632 = load i64, ptr %t4631
  store i64 %r4632, ptr %t4633
  %r4634 = call i64 @rt_max_word()
  store i64 %r4634, ptr %t4635
  store i64 8, ptr %t4636
  %r4637 = load i64, ptr %t4635
  %r4638 = load i64, ptr %t4636
  %r4639 = call i64 @rt_wquotient(i64 %r4637, i64 %r4638, i64 7)
  store i64 %r4639, ptr %t4640
  %r4641 = load i64, ptr %t4633
  %r4642 = load i64, ptr %t4640
  %r4643 = icmp sgt i64 %r4641, %r4642
  %r4644 = zext i1 %r4643 to i64
  store i64 %r4644, ptr %t4645
  %r4646 = load i64, ptr %t4645
  %r4647 = icmp ne i64 %r4646, 0
  store i64 zeroinitializer, ptr %t4648
  br i1 %r4647, label %L4649, label %L4651
L4649:
  %r4652 = call i64 @rt_sv_fail()
  store i64 %r4652, ptr %t4653
  store i64 0, ptr %t4648
  br label %L4651
L4651:
  %r4654 = load i64, ptr %t4571
  store i64 %r4654, ptr %t4655
  store i64 16, ptr %t4656
  %r4657 = load i64, ptr %t4655
  %r4658 = load i64, ptr %t4656
  %r4659 = call i64 @rt_wadd(i64 %r4657, i64 %r4658, i64 7)
  store i64 %r4659, ptr %t4660
  %r4661 = load i64, ptr %t4660
  %r4662 = load i64, ptr %t4571
  store i64 %r4662, ptr %t4663
  store i64 16, ptr %t4664
  %r4665 = load i64, ptr %t4663
  %r4666 = load i64, ptr %t4664
  %r4667 = call i64 @rt_wadd(i64 %r4665, i64 %r4666, i64 7)
  store i64 %r4667, ptr %t4668
  %r4669 = load i64, ptr %t4668
  %r4670 = call i64 @rt_peek(i64 %r4669)
  store i64 %r4670, ptr %t4671
  %r4672 = load i64, ptr %t4671
  %r4673 = load i64, ptr %t4631
  store i64 %r4673, ptr %t4674
  store i64 8, ptr %t4675
  %r4676 = load i64, ptr %t4674
  %r4677 = load i64, ptr %t4675
  %r4678 = call i64 @rt_wmul(i64 %r4676, i64 %r4677, i64 7)
  store i64 %r4678, ptr %t4679
  %r4680 = load i64, ptr %t4679
  %r4681 = call i64 @rt_resize(i64 %r4672,i64 %r4680)
  store i64 %r4681, ptr %t4682
  %r4683 = load i64, ptr %t4682
  %r4684 = call i64 @rt_poke(i64 %r4661,i64 %r4683)
  store i64 %r4684, ptr %t4685
  %r4686 = load i64, ptr %t4571
  store i64 %r4686, ptr %t4687
  store i64 8, ptr %t4688
  %r4689 = load i64, ptr %t4687
  %r4690 = load i64, ptr %t4688
  %r4691 = call i64 @rt_wadd(i64 %r4689, i64 %r4690, i64 7)
  store i64 %r4691, ptr %t4692
  %r4693 = load i64, ptr %t4692
  %r4694 = load i64, ptr %t4631
  store i64 %r4694, ptr %t4695
  %r4696 = load i64, ptr %t4695
  %r4697 = call i64 @rt_poke(i64 %r4693,i64 %r4696)
  store i64 %r4697, ptr %t4698
  store i64 0, ptr %t4603
  br label %L4606
L4606:
  %r4699 = load i64, ptr %t4571
  store i64 %r4699, ptr %t4700
  store i64 16, ptr %t4701
  %r4702 = load i64, ptr %t4700
  %r4703 = load i64, ptr %t4701
  %r4704 = call i64 @rt_wadd(i64 %r4702, i64 %r4703, i64 7)
  store i64 %r4704, ptr %t4705
  %r4706 = load i64, ptr %t4705
  %r4707 = call i64 @rt_peek(i64 %r4706)
  store i64 %r4707, ptr %t4708
  %r4709 = load i64, ptr %t4578
  store i64 %r4709, ptr %t4710
  store i64 8, ptr %t4711
  %r4712 = load i64, ptr %t4710
  %r4713 = load i64, ptr %t4711
  %r4714 = call i64 @rt_wmul(i64 %r4712, i64 %r4713, i64 7)
  store i64 %r4714, ptr %t4715
  %r4716 = load i64, ptr %t4708
  %r4717 = load i64, ptr %t4715
  %r4718 = call i64 @rt_wadd(i64 %r4716, i64 %r4717, i64 7)
  store i64 %r4718, ptr %t4719
  %r4720 = load i64, ptr %t4719
  %r4721 = load i64, ptr %t4564
  store i64 %r4721, ptr %t4722
  %r4723 = load i64, ptr %t4722
  %r4724 = call i64 @rt_poke(i64 %r4720,i64 %r4723)
  store i64 %r4724, ptr %t4725
  %r4726 = load i64, ptr %t4571
  store i64 %r4726, ptr %t4727
  %r4728 = load i64, ptr %t4727
  %r4729 = load i64, ptr %t4578
  store i64 %r4729, ptr %t4730
  store i64 1, ptr %t4731
  %r4732 = load i64, ptr %t4730
  %r4733 = load i64, ptr %t4731
  %r4734 = call i64 @rt_wadd(i64 %r4732, i64 %r4733, i64 7)
  store i64 %r4734, ptr %t4735
  %r4736 = load i64, ptr %t4735
  %r4737 = call i64 @rt_poke(i64 %r4728,i64 %r4736)
  store i64 %r4737, ptr %t4738
  store i64 0, ptr %t4739
  %r4740 = load i64, ptr %t4739
  ret i64 %r4740
}
define i64 @rt_oob(i64 %a93) {
entry:
  %t4741 = alloca i64
  %t4743 = alloca i64
  %t4745 = alloca i64
  %t4747 = alloca i64
  %t4750 = alloca i64
  %t4752 = alloca i64
  store i64 %a93, ptr %t4741
  %r4742 = call i64 @rt_m_prefix()
  store i64 %r4742, ptr %t4743
  %r4744 = call i64 @rt_m_oob()
  store i64 %r4744, ptr %t4745
  %r4746 = load i64, ptr %t4741
  store i64 %r4746, ptr %t4747
  %r4748 = load i64, ptr %t4747
  %r4749 = call i64 @rt_err_int(i64 %r4748)
  store i64 %r4749, ptr %t4750
  %r4751 = call i64 @rt_die()
  store i64 %r4751, ptr %t4752
  %r4753 = load i64, ptr %t4752
  ret i64 %r4753
}
define i64 @rt_vec_get(i64 %a94,i64 %a95) {
entry:
  %t4754 = alloca i64
  %t4755 = alloca i64
  %t4757 = alloca i64
  %t4760 = alloca i64
  %t4762 = alloca i64
  %t4764 = alloca i64
  %t4765 = alloca i64
  %t4770 = alloca i64
  %t4772 = alloca i64
  %t4778 = alloca i64
  %t4780 = alloca i64
  %t4783 = alloca i64
  %t4788 = alloca i64
  %t4797 = alloca i64
  %t4800 = alloca i64
  %t4803 = alloca i64
  %t4792 = alloca i64
  %t4805 = alloca i64
  %t4806 = alloca i64
  %t4810 = alloca i64
  %t4813 = alloca i64
  %t4815 = alloca i64
  %t4816 = alloca i64
  %t4820 = alloca i64
  %t4824 = alloca i64
  %t4827 = alloca i64
  store i64 %a94, ptr %t4754
  store i64 %a95, ptr %t4755
  %r4756 = load i64, ptr %t4754
  store i64 %r4756, ptr %t4757
  %r4758 = load i64, ptr %t4757
  %r4759 = call i64 @rt_vec_obj(i64 %r4758)
  store i64 %r4759, ptr %t4760
  %r4761 = load i64, ptr %t4760
  store i64 %r4761, ptr %t4762
  %r4763 = load i64, ptr %t4755
  store i64 %r4763, ptr %t4764
  store i64 0, ptr %t4765
  %r4766 = load i64, ptr %t4764
  %r4767 = load i64, ptr %t4765
  %r4768 = icmp slt i64 %r4766, %r4767
  %r4769 = zext i1 %r4768 to i64
  store i64 %r4769, ptr %t4770
  %r4771 = load i64, ptr %t4770
  store i64 %r4771, ptr %t4772
  %r4773 = load i64, ptr %t4772
  %r4774 = icmp ne i64 %r4773, 0
  br i1 %r4774, label %L4776, label %L4775
L4775:
  %r4777 = load i64, ptr %t4755
  store i64 %r4777, ptr %t4778
  %r4779 = load i64, ptr %t4762
  store i64 %r4779, ptr %t4780
  %r4781 = load i64, ptr %t4780
  %r4782 = call i64 @rt_peek(i64 %r4781)
  store i64 %r4782, ptr %t4783
  %r4784 = load i64, ptr %t4778
  %r4785 = load i64, ptr %t4783
  %r4786 = icmp sge i64 %r4784, %r4785
  %r4787 = zext i1 %r4786 to i64
  store i64 %r4787, ptr %t4788
  %r4789 = load i64, ptr %t4788
  store i64 %r4789, ptr %t4772
  br label %L4776
L4776:
  %r4790 = load i64, ptr %t4772
  %r4791 = icmp ne i64 %r4790, 0
  store i64 zeroinitializer, ptr %t4792
  br i1 %r4791, label %L4793, label %L4795
L4793:
  %r4796 = load i64, ptr %t4762
  store i64 %r4796, ptr %t4797
  %r4798 = load i64, ptr %t4797
  %r4799 = call i64 @rt_peek(i64 %r4798)
  store i64 %r4799, ptr %t4800
  %r4801 = load i64, ptr %t4800
  %r4802 = call i64 @rt_oob(i64 %r4801)
  store i64 %r4802, ptr %t4803
  store i64 0, ptr %t4792
  br label %L4795
L4795:
  %r4804 = load i64, ptr %t4762
  store i64 %r4804, ptr %t4805
  store i64 16, ptr %t4806
  %r4807 = load i64, ptr %t4805
  %r4808 = load i64, ptr %t4806
  %r4809 = call i64 @rt_wadd(i64 %r4807, i64 %r4808, i64 7)
  store i64 %r4809, ptr %t4810
  %r4811 = load i64, ptr %t4810
  %r4812 = call i64 @rt_peek(i64 %r4811)
  store i64 %r4812, ptr %t4813
  %r4814 = load i64, ptr %t4755
  store i64 %r4814, ptr %t4815
  store i64 8, ptr %t4816
  %r4817 = load i64, ptr %t4815
  %r4818 = load i64, ptr %t4816
  %r4819 = call i64 @rt_wmul(i64 %r4817, i64 %r4818, i64 7)
  store i64 %r4819, ptr %t4820
  %r4821 = load i64, ptr %t4813
  %r4822 = load i64, ptr %t4820
  %r4823 = call i64 @rt_wadd(i64 %r4821, i64 %r4822, i64 7)
  store i64 %r4823, ptr %t4824
  %r4825 = load i64, ptr %t4824
  %r4826 = call i64 @rt_peek(i64 %r4825)
  store i64 %r4826, ptr %t4827
  %r4828 = load i64, ptr %t4827
  ret i64 %r4828
}
define i64 @rt_vec_set(i64 %a96,i64 %a97,i64 %a98) {
entry:
  %t4829 = alloca i64
  %t4830 = alloca i64
  %t4831 = alloca i64
  %t4833 = alloca i64
  %t4836 = alloca i64
  %t4838 = alloca i64
  %t4840 = alloca i64
  %t4841 = alloca i64
  %t4846 = alloca i64
  %t4848 = alloca i64
  %t4854 = alloca i64
  %t4856 = alloca i64
  %t4859 = alloca i64
  %t4864 = alloca i64
  %t4873 = alloca i64
  %t4876 = alloca i64
  %t4879 = alloca i64
  %t4868 = alloca i64
  %t4881 = alloca i64
  %t4882 = alloca i64
  %t4886 = alloca i64
  %t4889 = alloca i64
  %t4891 = alloca i64
  %t4892 = alloca i64
  %t4896 = alloca i64
  %t4900 = alloca i64
  %t4903 = alloca i64
  %t4906 = alloca i64
  %t4907 = alloca i64
  store i64 %a96, ptr %t4829
  store i64 %a97, ptr %t4830
  store i64 %a98, ptr %t4831
  %r4832 = load i64, ptr %t4829
  store i64 %r4832, ptr %t4833
  %r4834 = load i64, ptr %t4833
  %r4835 = call i64 @rt_vec_obj(i64 %r4834)
  store i64 %r4835, ptr %t4836
  %r4837 = load i64, ptr %t4836
  store i64 %r4837, ptr %t4838
  %r4839 = load i64, ptr %t4830
  store i64 %r4839, ptr %t4840
  store i64 0, ptr %t4841
  %r4842 = load i64, ptr %t4840
  %r4843 = load i64, ptr %t4841
  %r4844 = icmp slt i64 %r4842, %r4843
  %r4845 = zext i1 %r4844 to i64
  store i64 %r4845, ptr %t4846
  %r4847 = load i64, ptr %t4846
  store i64 %r4847, ptr %t4848
  %r4849 = load i64, ptr %t4848
  %r4850 = icmp ne i64 %r4849, 0
  br i1 %r4850, label %L4852, label %L4851
L4851:
  %r4853 = load i64, ptr %t4830
  store i64 %r4853, ptr %t4854
  %r4855 = load i64, ptr %t4838
  store i64 %r4855, ptr %t4856
  %r4857 = load i64, ptr %t4856
  %r4858 = call i64 @rt_peek(i64 %r4857)
  store i64 %r4858, ptr %t4859
  %r4860 = load i64, ptr %t4854
  %r4861 = load i64, ptr %t4859
  %r4862 = icmp sge i64 %r4860, %r4861
  %r4863 = zext i1 %r4862 to i64
  store i64 %r4863, ptr %t4864
  %r4865 = load i64, ptr %t4864
  store i64 %r4865, ptr %t4848
  br label %L4852
L4852:
  %r4866 = load i64, ptr %t4848
  %r4867 = icmp ne i64 %r4866, 0
  store i64 zeroinitializer, ptr %t4868
  br i1 %r4867, label %L4869, label %L4871
L4869:
  %r4872 = load i64, ptr %t4838
  store i64 %r4872, ptr %t4873
  %r4874 = load i64, ptr %t4873
  %r4875 = call i64 @rt_peek(i64 %r4874)
  store i64 %r4875, ptr %t4876
  %r4877 = load i64, ptr %t4876
  %r4878 = call i64 @rt_oob(i64 %r4877)
  store i64 %r4878, ptr %t4879
  store i64 0, ptr %t4868
  br label %L4871
L4871:
  %r4880 = load i64, ptr %t4838
  store i64 %r4880, ptr %t4881
  store i64 16, ptr %t4882
  %r4883 = load i64, ptr %t4881
  %r4884 = load i64, ptr %t4882
  %r4885 = call i64 @rt_wadd(i64 %r4883, i64 %r4884, i64 7)
  store i64 %r4885, ptr %t4886
  %r4887 = load i64, ptr %t4886
  %r4888 = call i64 @rt_peek(i64 %r4887)
  store i64 %r4888, ptr %t4889
  %r4890 = load i64, ptr %t4830
  store i64 %r4890, ptr %t4891
  store i64 8, ptr %t4892
  %r4893 = load i64, ptr %t4891
  %r4894 = load i64, ptr %t4892
  %r4895 = call i64 @rt_wmul(i64 %r4893, i64 %r4894, i64 7)
  store i64 %r4895, ptr %t4896
  %r4897 = load i64, ptr %t4889
  %r4898 = load i64, ptr %t4896
  %r4899 = call i64 @rt_wadd(i64 %r4897, i64 %r4898, i64 7)
  store i64 %r4899, ptr %t4900
  %r4901 = load i64, ptr %t4900
  %r4902 = load i64, ptr %t4831
  store i64 %r4902, ptr %t4903
  %r4904 = load i64, ptr %t4903
  %r4905 = call i64 @rt_poke(i64 %r4901,i64 %r4904)
  store i64 %r4905, ptr %t4906
  store i64 0, ptr %t4907
  %r4908 = load i64, ptr %t4907
  ret i64 %r4908
}
define i64 @rt_vec_pushk(i64 %a99,i64 %a100,i64 %a101) {
entry:
  %t4909 = alloca i64
  %t4910 = alloca i64
  %t4911 = alloca i64
  %t4913 = alloca i64
  %t4916 = alloca i64
  %t4917 = alloca i64
  %t4921 = alloca i64
  %t4924 = alloca i64
  %t4927 = alloca i64
  %t4929 = alloca i64
  %t4932 = alloca i64
  %t4935 = alloca i64
  store i64 %a99, ptr %t4909
  store i64 %a100, ptr %t4910
  store i64 %a101, ptr %t4911
  %r4912 = load i64, ptr %t4909
  store i64 %r4912, ptr %t4913
  %r4914 = load i64, ptr %t4913
  %r4915 = call i64 @rt_vec_obj(i64 %r4914)
  store i64 %r4915, ptr %t4916
  store i64 24, ptr %t4917
  %r4918 = load i64, ptr %t4916
  %r4919 = load i64, ptr %t4917
  %r4920 = call i64 @rt_wadd(i64 %r4918, i64 %r4919, i64 7)
  store i64 %r4920, ptr %t4921
  %r4922 = load i64, ptr %t4921
  %r4923 = load i64, ptr %t4911
  store i64 %r4923, ptr %t4924
  %r4925 = load i64, ptr %t4924
  %r4926 = call i64 @rt_poke(i64 %r4922,i64 %r4925)
  store i64 %r4926, ptr %t4927
  %r4928 = load i64, ptr %t4909
  store i64 %r4928, ptr %t4929
  %r4930 = load i64, ptr %t4929
  %r4931 = load i64, ptr %t4910
  store i64 %r4931, ptr %t4932
  %r4933 = load i64, ptr %t4932
  %r4934 = call i64 @rt_vec_push(i64 %r4930,i64 %r4933)
  store i64 %r4934, ptr %t4935
  %r4936 = load i64, ptr %t4935
  ret i64 %r4936
}
define i64 @rt_vec_set_own(i64 %a102,i64 %a103,i64 %a104,i64 %a105) {
entry:
  %t4937 = alloca i64
  %t4938 = alloca i64
  %t4939 = alloca i64
  %t4940 = alloca i64
  %t4942 = alloca i64
  %t4945 = alloca i64
  %t4947 = alloca i64
  %t4949 = alloca i64
  %t4950 = alloca i64
  %t4955 = alloca i64
  %t4957 = alloca i64
  %t4963 = alloca i64
  %t4965 = alloca i64
  %t4968 = alloca i64
  %t4973 = alloca i64
  %t4982 = alloca i64
  %t4985 = alloca i64
  %t4988 = alloca i64
  %t4977 = alloca i64
  %t4990 = alloca i64
  %t4991 = alloca i64
  %t4995 = alloca i64
  %t4998 = alloca i64
  %t5001 = alloca i64
  %t5003 = alloca i64
  %t5004 = alloca i64
  %t5008 = alloca i64
  %t5011 = alloca i64
  %t5013 = alloca i64
  %t5014 = alloca i64
  %t5018 = alloca i64
  %t5022 = alloca i64
  %t5024 = alloca i64
  %t5026 = alloca i64
  %t5029 = alloca i64
  %t5031 = alloca i64
  %t5033 = alloca i64
  %t5036 = alloca i64
  %t5039 = alloca i64
  %t5041 = alloca i64
  %t5044 = alloca i64
  %t5047 = alloca i64
  %t5048 = alloca i64
  store i64 %a102, ptr %t4937
  store i64 %a103, ptr %t4938
  store i64 %a104, ptr %t4939
  store i64 %a105, ptr %t4940
  %r4941 = load i64, ptr %t4937
  store i64 %r4941, ptr %t4942
  %r4943 = load i64, ptr %t4942
  %r4944 = call i64 @rt_vec_obj(i64 %r4943)
  store i64 %r4944, ptr %t4945
  %r4946 = load i64, ptr %t4945
  store i64 %r4946, ptr %t4947
  %r4948 = load i64, ptr %t4938
  store i64 %r4948, ptr %t4949
  store i64 0, ptr %t4950
  %r4951 = load i64, ptr %t4949
  %r4952 = load i64, ptr %t4950
  %r4953 = icmp slt i64 %r4951, %r4952
  %r4954 = zext i1 %r4953 to i64
  store i64 %r4954, ptr %t4955
  %r4956 = load i64, ptr %t4955
  store i64 %r4956, ptr %t4957
  %r4958 = load i64, ptr %t4957
  %r4959 = icmp ne i64 %r4958, 0
  br i1 %r4959, label %L4961, label %L4960
L4960:
  %r4962 = load i64, ptr %t4938
  store i64 %r4962, ptr %t4963
  %r4964 = load i64, ptr %t4947
  store i64 %r4964, ptr %t4965
  %r4966 = load i64, ptr %t4965
  %r4967 = call i64 @rt_peek(i64 %r4966)
  store i64 %r4967, ptr %t4968
  %r4969 = load i64, ptr %t4963
  %r4970 = load i64, ptr %t4968
  %r4971 = icmp sge i64 %r4969, %r4970
  %r4972 = zext i1 %r4971 to i64
  store i64 %r4972, ptr %t4973
  %r4974 = load i64, ptr %t4973
  store i64 %r4974, ptr %t4957
  br label %L4961
L4961:
  %r4975 = load i64, ptr %t4957
  %r4976 = icmp ne i64 %r4975, 0
  store i64 zeroinitializer, ptr %t4977
  br i1 %r4976, label %L4978, label %L4980
L4978:
  %r4981 = load i64, ptr %t4947
  store i64 %r4981, ptr %t4982
  %r4983 = load i64, ptr %t4982
  %r4984 = call i64 @rt_peek(i64 %r4983)
  store i64 %r4984, ptr %t4985
  %r4986 = load i64, ptr %t4985
  %r4987 = call i64 @rt_oob(i64 %r4986)
  store i64 %r4987, ptr %t4988
  store i64 0, ptr %t4977
  br label %L4980
L4980:
  %r4989 = load i64, ptr %t4947
  store i64 %r4989, ptr %t4990
  store i64 24, ptr %t4991
  %r4992 = load i64, ptr %t4990
  %r4993 = load i64, ptr %t4991
  %r4994 = call i64 @rt_wadd(i64 %r4992, i64 %r4993, i64 7)
  store i64 %r4994, ptr %t4995
  %r4996 = load i64, ptr %t4995
  %r4997 = load i64, ptr %t4940
  store i64 %r4997, ptr %t4998
  %r4999 = load i64, ptr %t4998
  %r5000 = call i64 @rt_poke(i64 %r4996,i64 %r4999)
  store i64 %r5000, ptr %t5001
  %r5002 = load i64, ptr %t4947
  store i64 %r5002, ptr %t5003
  store i64 16, ptr %t5004
  %r5005 = load i64, ptr %t5003
  %r5006 = load i64, ptr %t5004
  %r5007 = call i64 @rt_wadd(i64 %r5005, i64 %r5006, i64 7)
  store i64 %r5007, ptr %t5008
  %r5009 = load i64, ptr %t5008
  %r5010 = call i64 @rt_peek(i64 %r5009)
  store i64 %r5010, ptr %t5011
  %r5012 = load i64, ptr %t4938
  store i64 %r5012, ptr %t5013
  store i64 8, ptr %t5014
  %r5015 = load i64, ptr %t5013
  %r5016 = load i64, ptr %t5014
  %r5017 = call i64 @rt_wmul(i64 %r5015, i64 %r5016, i64 7)
  store i64 %r5017, ptr %t5018
  %r5019 = load i64, ptr %t5011
  %r5020 = load i64, ptr %t5018
  %r5021 = call i64 @rt_wadd(i64 %r5019, i64 %r5020, i64 7)
  store i64 %r5021, ptr %t5022
  %r5023 = load i64, ptr %t5022
  store i64 %r5023, ptr %t5024
  %r5025 = load i64, ptr %t5024
  store i64 %r5025, ptr %t5026
  %r5027 = load i64, ptr %t5026
  %r5028 = call i64 @rt_peek(i64 %r5027)
  store i64 %r5028, ptr %t5029
  %r5030 = load i64, ptr %t5029
  store i64 %r5030, ptr %t5031
  %r5032 = load i64, ptr %t5024
  store i64 %r5032, ptr %t5033
  %r5034 = load i64, ptr %t5033
  %r5035 = load i64, ptr %t4939
  store i64 %r5035, ptr %t5036
  %r5037 = load i64, ptr %t5036
  %r5038 = call i64 @rt_poke(i64 %r5034,i64 %r5037)
  store i64 %r5038, ptr %t5039
  %r5040 = load i64, ptr %t4940
  store i64 %r5040, ptr %t5041
  %r5042 = load i64, ptr %t5041
  %r5043 = load i64, ptr %t5031
  store i64 %r5043, ptr %t5044
  %r5045 = load i64, ptr %t5044
  %r5046 = call i64 @rt_vec_drop_elem(i64 %r5042,i64 %r5045)
  store i64 %r5046, ptr %t5047
  store i64 0, ptr %t5048
  %r5049 = load i64, ptr %t5048
  ret i64 %r5049
}
define i64 @rt_vec_repeat(i64 %a106,i64 %a107,i64 %a108,i64 %a109) {
entry:
  %t5050 = alloca i64
  %t5051 = alloca i64
  %t5052 = alloca i64
  %t5053 = alloca i64
  %t5055 = alloca i64
  %t5056 = alloca i64
  %t5061 = alloca i64
  %t5069 = alloca i64
  %t5072 = alloca i64
  %t5075 = alloca i64
  %t5076 = alloca i64
  %t5064 = alloca i64
  %t5080 = alloca i64
  %t5083 = alloca i64
  %t5086 = alloca i64
  %t5089 = alloca i64
  %t5090 = alloca i64
  %t5092 = alloca i64
  %t5097 = alloca i64
  %t5099 = alloca i64
  %t5104 = alloca i64
  %t5108 = alloca i64
  %t5111 = alloca i64
  %t5114 = alloca i64
  %t5117 = alloca i64
  %t5120 = alloca i64
  %t5121 = alloca i64
  %t5125 = alloca i64
  %t5127 = alloca i64
  store i64 %a106, ptr %t5050
  store i64 %a107, ptr %t5051
  store i64 %a108, ptr %t5052
  store i64 %a109, ptr %t5053
  %r5054 = load i64, ptr %t5053
  store i64 %r5054, ptr %t5055
  store i64 0, ptr %t5056
  %r5057 = load i64, ptr %t5055
  %r5058 = load i64, ptr %t5056
  %r5059 = icmp sle i64 %r5057, %r5058
  %r5060 = zext i1 %r5059 to i64
  store i64 %r5060, ptr %t5061
  %r5062 = load i64, ptr %t5061
  %r5063 = icmp ne i64 %r5062, 0
  store i64 zeroinitializer, ptr %t5064
  br i1 %r5063, label %L5065, label %L5067
L5065:
  %r5068 = load i64, ptr %t5052
  store i64 %r5068, ptr %t5069
  %r5070 = load i64, ptr %t5069
  %r5071 = load i64, ptr %t5051
  store i64 %r5071, ptr %t5072
  %r5073 = load i64, ptr %t5072
  %r5074 = call i64 @rt_vec_drop_elem(i64 %r5070,i64 %r5073)
  store i64 %r5074, ptr %t5075
  store i64 0, ptr %t5076
  %r5077 = load i64, ptr %t5076
  ret i64 %r5077
L5078:
  store i64 0, ptr %t5064
  br label %L5067
L5067:
  %r5079 = load i64, ptr %t5050
  store i64 %r5079, ptr %t5080
  %r5081 = load i64, ptr %t5080
  %r5082 = load i64, ptr %t5051
  store i64 %r5082, ptr %t5083
  %r5084 = load i64, ptr %t5083
  %r5085 = load i64, ptr %t5052
  store i64 %r5085, ptr %t5086
  %r5087 = load i64, ptr %t5086
  %r5088 = call i64 @rt_vec_pushk(i64 %r5081,i64 %r5084,i64 %r5087)
  store i64 %r5088, ptr %t5089
  store i64 1, ptr %t5090
  %r5091 = load i64, ptr %t5090
  store i64 %r5091, ptr %t5092
  br label %L5093
L5093:
  %r5096 = load i64, ptr %t5092
  store i64 %r5096, ptr %t5097
  %r5098 = load i64, ptr %t5053
  store i64 %r5098, ptr %t5099
  %r5100 = load i64, ptr %t5097
  %r5101 = load i64, ptr %t5099
  %r5102 = icmp slt i64 %r5100, %r5101
  %r5103 = zext i1 %r5102 to i64
  store i64 %r5103, ptr %t5104
  %r5105 = load i64, ptr %t5104
  %r5106 = icmp ne i64 %r5105, 0
  br i1 %r5106, label %L5094, label %L5095
L5094:
  %r5107 = load i64, ptr %t5050
  store i64 %r5107, ptr %t5108
  %r5109 = load i64, ptr %t5108
  %r5110 = load i64, ptr %t5052
  store i64 %r5110, ptr %t5111
  %r5112 = load i64, ptr %t5111
  %r5113 = load i64, ptr %t5051
  store i64 %r5113, ptr %t5114
  %r5115 = load i64, ptr %t5114
  %r5116 = call i64 @rt_vec_copy_elem(i64 %r5112,i64 %r5115)
  store i64 %r5116, ptr %t5117
  %r5118 = load i64, ptr %t5117
  %r5119 = call i64 @rt_vec_push(i64 %r5109,i64 %r5118)
  store i64 %r5119, ptr %t5120
  store i64 1, ptr %t5121
  %r5122 = load i64, ptr %t5092
  %r5123 = load i64, ptr %t5121
  %r5124 = call i64 @rt_wadd(i64 %r5122, i64 %r5123, i64 7)
  store i64 %r5124, ptr %t5125
  %r5126 = load i64, ptr %t5125
  store i64 %r5126, ptr %t5092
  br label %L5093
L5095:
  store i64 0, ptr %t5127
  %r5128 = load i64, ptr %t5127
  ret i64 %r5128
}
define i64 @rt_vec_equal(i64 %a110,i64 %a111) {
entry:
  %t5129 = alloca i64
  %t5130 = alloca i64
  %t5132 = alloca i64
  %t5135 = alloca i64
  %t5137 = alloca i64
  %t5139 = alloca i64
  %t5142 = alloca i64
  %t5144 = alloca i64
  %t5146 = alloca i64
  %t5149 = alloca i64
  %t5151 = alloca i64
  %t5153 = alloca i64
  %t5155 = alloca i64
  %t5158 = alloca i64
  %t5163 = alloca i64
  %t5170 = alloca i64
  %t5166 = alloca i64
  %t5174 = alloca i64
  %t5175 = alloca i64
  %t5179 = alloca i64
  %t5182 = alloca i64
  %t5184 = alloca i64
  %t5185 = alloca i64
  %t5187 = alloca i64
  %t5192 = alloca i64
  %t5194 = alloca i64
  %t5199 = alloca i64
  %t5203 = alloca i64
  %t5206 = alloca i64
  %t5207 = alloca i64
  %t5211 = alloca i64
  %t5214 = alloca i64
  %t5216 = alloca i64
  %t5217 = alloca i64
  %t5221 = alloca i64
  %t5225 = alloca i64
  %t5228 = alloca i64
  %t5230 = alloca i64
  %t5232 = alloca i64
  %t5235 = alloca i64
  %t5236 = alloca i64
  %t5240 = alloca i64
  %t5243 = alloca i64
  %t5245 = alloca i64
  %t5246 = alloca i64
  %t5250 = alloca i64
  %t5254 = alloca i64
  %t5257 = alloca i64
  %t5259 = alloca i64
  %t5261 = alloca i64
  %t5262 = alloca i64
  %t5267 = alloca i64
  %t5275 = alloca i64
  %t5278 = alloca i64
  %t5281 = alloca i64
  %t5282 = alloca i64
  %t5287 = alloca i64
  %t5294 = alloca i64
  %t5290 = alloca i64
  %t5299 = alloca i64
  %t5301 = alloca i64
  %t5306 = alloca i64
  %t5313 = alloca i64
  %t5309 = alloca i64
  %t5270 = alloca i64
  %t5317 = alloca i64
  %t5321 = alloca i64
  %t5323 = alloca i64
  store i64 %a110, ptr %t5129
  store i64 %a111, ptr %t5130
  %r5131 = load i64, ptr %t5129
  store i64 %r5131, ptr %t5132
  %r5133 = load i64, ptr %t5132
  %r5134 = call i64 @rt_vec_obj(i64 %r5133)
  store i64 %r5134, ptr %t5135
  %r5136 = load i64, ptr %t5135
  store i64 %r5136, ptr %t5137
  %r5138 = load i64, ptr %t5130
  store i64 %r5138, ptr %t5139
  %r5140 = load i64, ptr %t5139
  %r5141 = call i64 @rt_vec_obj(i64 %r5140)
  store i64 %r5141, ptr %t5142
  %r5143 = load i64, ptr %t5142
  store i64 %r5143, ptr %t5144
  %r5145 = load i64, ptr %t5137
  store i64 %r5145, ptr %t5146
  %r5147 = load i64, ptr %t5146
  %r5148 = call i64 @rt_peek(i64 %r5147)
  store i64 %r5148, ptr %t5149
  %r5150 = load i64, ptr %t5149
  store i64 %r5150, ptr %t5151
  %r5152 = load i64, ptr %t5151
  store i64 %r5152, ptr %t5153
  %r5154 = load i64, ptr %t5144
  store i64 %r5154, ptr %t5155
  %r5156 = load i64, ptr %t5155
  %r5157 = call i64 @rt_peek(i64 %r5156)
  store i64 %r5157, ptr %t5158
  %r5159 = load i64, ptr %t5153
  %r5160 = load i64, ptr %t5158
  %r5161 = icmp ne i64 %r5159, %r5160
  %r5162 = zext i1 %r5161 to i64
  store i64 %r5162, ptr %t5163
  %r5164 = load i64, ptr %t5163
  %r5165 = icmp ne i64 %r5164, 0
  store i64 zeroinitializer, ptr %t5166
  br i1 %r5165, label %L5167, label %L5169
L5167:
  store i64 0, ptr %t5170
  %r5171 = load i64, ptr %t5170
  ret i64 %r5171
L5172:
  store i64 0, ptr %t5166
  br label %L5169
L5169:
  %r5173 = load i64, ptr %t5137
  store i64 %r5173, ptr %t5174
  store i64 24, ptr %t5175
  %r5176 = load i64, ptr %t5174
  %r5177 = load i64, ptr %t5175
  %r5178 = call i64 @rt_wadd(i64 %r5176, i64 %r5177, i64 7)
  store i64 %r5178, ptr %t5179
  %r5180 = load i64, ptr %t5179
  %r5181 = call i64 @rt_peek(i64 %r5180)
  store i64 %r5181, ptr %t5182
  %r5183 = load i64, ptr %t5182
  store i64 %r5183, ptr %t5184
  store i64 0, ptr %t5185
  %r5186 = load i64, ptr %t5185
  store i64 %r5186, ptr %t5187
  br label %L5188
L5188:
  %r5191 = load i64, ptr %t5187
  store i64 %r5191, ptr %t5192
  %r5193 = load i64, ptr %t5151
  store i64 %r5193, ptr %t5194
  %r5195 = load i64, ptr %t5192
  %r5196 = load i64, ptr %t5194
  %r5197 = icmp slt i64 %r5195, %r5196
  %r5198 = zext i1 %r5197 to i64
  store i64 %r5198, ptr %t5199
  %r5200 = load i64, ptr %t5199
  %r5201 = icmp ne i64 %r5200, 0
  br i1 %r5201, label %L5189, label %L5190
L5189:
  %r5202 = load i64, ptr %t5129
  store i64 %r5202, ptr %t5203
  %r5204 = load i64, ptr %t5203
  %r5205 = call i64 @rt_v_slot(i64 %r5204)
  store i64 %r5205, ptr %t5206
  store i64 16, ptr %t5207
  %r5208 = load i64, ptr %t5206
  %r5209 = load i64, ptr %t5207
  %r5210 = call i64 @rt_wadd(i64 %r5208, i64 %r5209, i64 7)
  store i64 %r5210, ptr %t5211
  %r5212 = load i64, ptr %t5211
  %r5213 = call i64 @rt_peek(i64 %r5212)
  store i64 %r5213, ptr %t5214
  %r5215 = load i64, ptr %t5187
  store i64 %r5215, ptr %t5216
  store i64 8, ptr %t5217
  %r5218 = load i64, ptr %t5216
  %r5219 = load i64, ptr %t5217
  %r5220 = call i64 @rt_wmul(i64 %r5218, i64 %r5219, i64 7)
  store i64 %r5220, ptr %t5221
  %r5222 = load i64, ptr %t5214
  %r5223 = load i64, ptr %t5221
  %r5224 = call i64 @rt_wadd(i64 %r5222, i64 %r5223, i64 7)
  store i64 %r5224, ptr %t5225
  %r5226 = load i64, ptr %t5225
  %r5227 = call i64 @rt_peek(i64 %r5226)
  store i64 %r5227, ptr %t5228
  %r5229 = load i64, ptr %t5228
  store i64 %r5229, ptr %t5230
  %r5231 = load i64, ptr %t5130
  store i64 %r5231, ptr %t5232
  %r5233 = load i64, ptr %t5232
  %r5234 = call i64 @rt_v_slot(i64 %r5233)
  store i64 %r5234, ptr %t5235
  store i64 16, ptr %t5236
  %r5237 = load i64, ptr %t5235
  %r5238 = load i64, ptr %t5236
  %r5239 = call i64 @rt_wadd(i64 %r5237, i64 %r5238, i64 7)
  store i64 %r5239, ptr %t5240
  %r5241 = load i64, ptr %t5240
  %r5242 = call i64 @rt_peek(i64 %r5241)
  store i64 %r5242, ptr %t5243
  %r5244 = load i64, ptr %t5187
  store i64 %r5244, ptr %t5245
  store i64 8, ptr %t5246
  %r5247 = load i64, ptr %t5245
  %r5248 = load i64, ptr %t5246
  %r5249 = call i64 @rt_wmul(i64 %r5247, i64 %r5248, i64 7)
  store i64 %r5249, ptr %t5250
  %r5251 = load i64, ptr %t5243
  %r5252 = load i64, ptr %t5250
  %r5253 = call i64 @rt_wadd(i64 %r5251, i64 %r5252, i64 7)
  store i64 %r5253, ptr %t5254
  %r5255 = load i64, ptr %t5254
  %r5256 = call i64 @rt_peek(i64 %r5255)
  store i64 %r5256, ptr %t5257
  %r5258 = load i64, ptr %t5257
  store i64 %r5258, ptr %t5259
  %r5260 = load i64, ptr %t5184
  store i64 %r5260, ptr %t5261
  store i64 1000000, ptr %t5262
  %r5263 = load i64, ptr %t5261
  %r5264 = load i64, ptr %t5262
  %r5265 = icmp sge i64 %r5263, %r5264
  %r5266 = zext i1 %r5265 to i64
  store i64 %r5266, ptr %t5267
  %r5268 = load i64, ptr %t5267
  %r5269 = icmp ne i64 %r5268, 0
  store i64 zeroinitializer, ptr %t5270
  br i1 %r5269, label %L5271, label %L5272
L5271:
  %r5274 = load i64, ptr %t5230
  store i64 %r5274, ptr %t5275
  %r5276 = load i64, ptr %t5275
  %r5277 = load i64, ptr %t5259
  store i64 %r5277, ptr %t5278
  %r5279 = load i64, ptr %t5278
  %r5280 = call i64 @rt_vec_equal(i64 %r5276,i64 %r5279)
  store i64 %r5280, ptr %t5281
  store i64 0, ptr %t5282
  %r5283 = load i64, ptr %t5281
  %r5284 = load i64, ptr %t5282
  %r5285 = icmp eq i64 %r5283, %r5284
  %r5286 = zext i1 %r5285 to i64
  store i64 %r5286, ptr %t5287
  %r5288 = load i64, ptr %t5287
  %r5289 = icmp ne i64 %r5288, 0
  store i64 zeroinitializer, ptr %t5290
  br i1 %r5289, label %L5291, label %L5293
L5291:
  store i64 0, ptr %t5294
  %r5295 = load i64, ptr %t5294
  ret i64 %r5295
L5296:
  store i64 0, ptr %t5290
  br label %L5293
L5293:
  %r5297 = load i64, ptr %t5290
  store i64 %r5297, ptr %t5270
  br label %L5273
L5272:
  %r5298 = load i64, ptr %t5230
  store i64 %r5298, ptr %t5299
  %r5300 = load i64, ptr %t5259
  store i64 %r5300, ptr %t5301
  %r5302 = load i64, ptr %t5299
  %r5303 = load i64, ptr %t5301
  %r5304 = icmp ne i64 %r5302, %r5303
  %r5305 = zext i1 %r5304 to i64
  store i64 %r5305, ptr %t5306
  %r5307 = load i64, ptr %t5306
  %r5308 = icmp ne i64 %r5307, 0
  store i64 zeroinitializer, ptr %t5309
  br i1 %r5308, label %L5310, label %L5312
L5310:
  store i64 0, ptr %t5313
  %r5314 = load i64, ptr %t5313
  ret i64 %r5314
L5315:
  store i64 0, ptr %t5309
  br label %L5312
L5312:
  %r5316 = load i64, ptr %t5309
  store i64 %r5316, ptr %t5270
  br label %L5273
L5273:
  store i64 1, ptr %t5317
  %r5318 = load i64, ptr %t5187
  %r5319 = load i64, ptr %t5317
  %r5320 = call i64 @rt_wadd(i64 %r5318, i64 %r5319, i64 7)
  store i64 %r5320, ptr %t5321
  %r5322 = load i64, ptr %t5321
  store i64 %r5322, ptr %t5187
  br label %L5188
L5190:
  store i64 1, ptr %t5323
  %r5324 = load i64, ptr %t5323
  ret i64 %r5324
}
define i64 @rt_wneg(i64 %a112,i64 %a113) {
entry:
  %t5325 = alloca i64
  %t5326 = alloca i64
  %t5327 = alloca i64
  %t5328 = alloca i64
  %t5332 = alloca i64
  %t5334 = alloca i64
  %t5336 = alloca i64
  %t5337 = alloca i64
  %t5342 = alloca i64
  %t5349 = alloca i64
  %t5345 = alloca i64
  %t5352 = alloca i64
  %t5353 = alloca i64
  %t5358 = alloca i64
  %t5365 = alloca i64
  %t5361 = alloca i64
  %t5368 = alloca i64
  %t5369 = alloca i64
  %t5374 = alloca i64
  %t5381 = alloca i64
  %t5377 = alloca i64
  %t5384 = alloca i64
  %t5386 = alloca i64
  %t5391 = alloca i64
  %t5399 = alloca i64
  %t5401 = alloca i64
  %t5403 = alloca i64
  %t5394 = alloca i64
  %t5404 = alloca i64
  %t5406 = alloca i64
  %t5410 = alloca i64
  store i64 %a112, ptr %t5325
  store i64 %a113, ptr %t5326
  store i64 -9223372036854775807, ptr %t5327
  store i64 1, ptr %t5328
  %r5329 = load i64, ptr %t5327
  %r5330 = load i64, ptr %t5328
  %r5331 = call i64 @rt_wsub(i64 %r5329, i64 %r5330, i64 7)
  store i64 %r5331, ptr %t5332
  %r5333 = load i64, ptr %t5332
  store i64 %r5333, ptr %t5334
  %r5335 = load i64, ptr %t5326
  store i64 %r5335, ptr %t5336
  store i64 4, ptr %t5337
  %r5338 = load i64, ptr %t5336
  %r5339 = load i64, ptr %t5337
  %r5340 = icmp eq i64 %r5338, %r5339
  %r5341 = zext i1 %r5340 to i64
  store i64 %r5341, ptr %t5342
  %r5343 = load i64, ptr %t5342
  %r5344 = icmp ne i64 %r5343, 0
  store i64 zeroinitializer, ptr %t5345
  br i1 %r5344, label %L5346, label %L5348
L5346:
  store i64 -128, ptr %t5349
  %r5350 = load i64, ptr %t5349
  store i64 %r5350, ptr %t5334
  store i64 0, ptr %t5345
  br label %L5348
L5348:
  %r5351 = load i64, ptr %t5326
  store i64 %r5351, ptr %t5352
  store i64 5, ptr %t5353
  %r5354 = load i64, ptr %t5352
  %r5355 = load i64, ptr %t5353
  %r5356 = icmp eq i64 %r5354, %r5355
  %r5357 = zext i1 %r5356 to i64
  store i64 %r5357, ptr %t5358
  %r5359 = load i64, ptr %t5358
  %r5360 = icmp ne i64 %r5359, 0
  store i64 zeroinitializer, ptr %t5361
  br i1 %r5360, label %L5362, label %L5364
L5362:
  store i64 -32768, ptr %t5365
  %r5366 = load i64, ptr %t5365
  store i64 %r5366, ptr %t5334
  store i64 0, ptr %t5361
  br label %L5364
L5364:
  %r5367 = load i64, ptr %t5326
  store i64 %r5367, ptr %t5368
  store i64 6, ptr %t5369
  %r5370 = load i64, ptr %t5368
  %r5371 = load i64, ptr %t5369
  %r5372 = icmp eq i64 %r5370, %r5371
  %r5373 = zext i1 %r5372 to i64
  store i64 %r5373, ptr %t5374
  %r5375 = load i64, ptr %t5374
  %r5376 = icmp ne i64 %r5375, 0
  store i64 zeroinitializer, ptr %t5377
  br i1 %r5376, label %L5378, label %L5380
L5378:
  store i64 -2147483648, ptr %t5381
  %r5382 = load i64, ptr %t5381
  store i64 %r5382, ptr %t5334
  store i64 0, ptr %t5377
  br label %L5380
L5380:
  %r5383 = load i64, ptr %t5325
  store i64 %r5383, ptr %t5384
  %r5385 = load i64, ptr %t5334
  store i64 %r5385, ptr %t5386
  %r5387 = load i64, ptr %t5384
  %r5388 = load i64, ptr %t5386
  %r5389 = icmp eq i64 %r5387, %r5388
  %r5390 = zext i1 %r5389 to i64
  store i64 %r5390, ptr %t5391
  %r5392 = load i64, ptr %t5391
  %r5393 = icmp ne i64 %r5392, 0
  store i64 zeroinitializer, ptr %t5394
  br i1 %r5393, label %L5395, label %L5397
L5395:
  %r5398 = call i64 @rt_m_prefix()
  store i64 %r5398, ptr %t5399
  %r5400 = call i64 @rt_m_negate()
  store i64 %r5400, ptr %t5401
  %r5402 = call i64 @rt_die()
  store i64 %r5402, ptr %t5403
  store i64 0, ptr %t5394
  br label %L5397
L5397:
  store i64 0, ptr %t5404
  %r5405 = load i64, ptr %t5325
  store i64 %r5405, ptr %t5406
  %r5407 = load i64, ptr %t5404
  %r5408 = load i64, ptr %t5406
  %r5409 = call i64 @rt_wsub(i64 %r5407, i64 %r5408, i64 7)
  store i64 %r5409, ptr %t5410
  %r5411 = load i64, ptr %t5410
  ret i64 %r5411
}
define i64 @rt_vec_pop(i64 %a114) {
entry:
  %t5412 = alloca i64
  %t5414 = alloca i64
  %t5417 = alloca i64
  %t5419 = alloca i64
  %t5421 = alloca i64
  %t5424 = alloca i64
  %t5426 = alloca i64
  %t5428 = alloca i64
  %t5429 = alloca i64
  %t5434 = alloca i64
  %t5442 = alloca i64
  %t5444 = alloca i64
  %t5446 = alloca i64
  %t5437 = alloca i64
  %t5448 = alloca i64
  %t5451 = alloca i64
  %t5452 = alloca i64
  %t5456 = alloca i64
  %t5459 = alloca i64
  %t5461 = alloca i64
  %t5462 = alloca i64
  %t5466 = alloca i64
  %t5469 = alloca i64
  %t5471 = alloca i64
  %t5472 = alloca i64
  %t5476 = alloca i64
  %t5477 = alloca i64
  %t5481 = alloca i64
  %t5485 = alloca i64
  %t5488 = alloca i64
  store i64 %a114, ptr %t5412
  %r5413 = load i64, ptr %t5412
  store i64 %r5413, ptr %t5414
  %r5415 = load i64, ptr %t5414
  %r5416 = call i64 @rt_vec_obj(i64 %r5415)
  store i64 %r5416, ptr %t5417
  %r5418 = load i64, ptr %t5417
  store i64 %r5418, ptr %t5419
  %r5420 = load i64, ptr %t5419
  store i64 %r5420, ptr %t5421
  %r5422 = load i64, ptr %t5421
  %r5423 = call i64 @rt_peek(i64 %r5422)
  store i64 %r5423, ptr %t5424
  %r5425 = load i64, ptr %t5424
  store i64 %r5425, ptr %t5426
  %r5427 = load i64, ptr %t5426
  store i64 %r5427, ptr %t5428
  store i64 0, ptr %t5429
  %r5430 = load i64, ptr %t5428
  %r5431 = load i64, ptr %t5429
  %r5432 = icmp sle i64 %r5430, %r5431
  %r5433 = zext i1 %r5432 to i64
  store i64 %r5433, ptr %t5434
  %r5435 = load i64, ptr %t5434
  %r5436 = icmp ne i64 %r5435, 0
  store i64 zeroinitializer, ptr %t5437
  br i1 %r5436, label %L5438, label %L5440
L5438:
  %r5441 = call i64 @rt_m_prefix()
  store i64 %r5441, ptr %t5442
  %r5443 = call i64 @rt_m_pop()
  store i64 %r5443, ptr %t5444
  %r5445 = call i64 @rt_die()
  store i64 %r5445, ptr %t5446
  store i64 0, ptr %t5437
  br label %L5440
L5440:
  %r5447 = load i64, ptr %t5419
  store i64 %r5447, ptr %t5448
  %r5449 = load i64, ptr %t5448
  %r5450 = load i64, ptr %t5426
  store i64 %r5450, ptr %t5451
  store i64 1, ptr %t5452
  %r5453 = load i64, ptr %t5451
  %r5454 = load i64, ptr %t5452
  %r5455 = call i64 @rt_wsub(i64 %r5453, i64 %r5454, i64 7)
  store i64 %r5455, ptr %t5456
  %r5457 = load i64, ptr %t5456
  %r5458 = call i64 @rt_poke(i64 %r5449,i64 %r5457)
  store i64 %r5458, ptr %t5459
  %r5460 = load i64, ptr %t5419
  store i64 %r5460, ptr %t5461
  store i64 16, ptr %t5462
  %r5463 = load i64, ptr %t5461
  %r5464 = load i64, ptr %t5462
  %r5465 = call i64 @rt_wadd(i64 %r5463, i64 %r5464, i64 7)
  store i64 %r5465, ptr %t5466
  %r5467 = load i64, ptr %t5466
  %r5468 = call i64 @rt_peek(i64 %r5467)
  store i64 %r5468, ptr %t5469
  %r5470 = load i64, ptr %t5426
  store i64 %r5470, ptr %t5471
  store i64 1, ptr %t5472
  %r5473 = load i64, ptr %t5471
  %r5474 = load i64, ptr %t5472
  %r5475 = call i64 @rt_wsub(i64 %r5473, i64 %r5474, i64 7)
  store i64 %r5475, ptr %t5476
  store i64 8, ptr %t5477
  %r5478 = load i64, ptr %t5476
  %r5479 = load i64, ptr %t5477
  %r5480 = call i64 @rt_wmul(i64 %r5478, i64 %r5479, i64 7)
  store i64 %r5480, ptr %t5481
  %r5482 = load i64, ptr %t5469
  %r5483 = load i64, ptr %t5481
  %r5484 = call i64 @rt_wadd(i64 %r5482, i64 %r5483, i64 7)
  store i64 %r5484, ptr %t5485
  %r5486 = load i64, ptr %t5485
  %r5487 = call i64 @rt_peek(i64 %r5486)
  store i64 %r5487, ptr %t5488
  %r5489 = load i64, ptr %t5488
  ret i64 %r5489
}
define i64 @rt_continuation(i64 %a115) {
entry:
  %t5490 = alloca i64
  %t5492 = alloca i64
  %t5493 = alloca i64
  %t5498 = alloca i64
  %t5500 = alloca i64
  %t5506 = alloca i64
  %t5507 = alloca i64
  %t5512 = alloca i64
  store i64 %a115, ptr %t5490
  %r5491 = load i64, ptr %t5490
  store i64 %r5491, ptr %t5492
  store i64 128, ptr %t5493
  %r5494 = load i64, ptr %t5492
  %r5495 = load i64, ptr %t5493
  %r5496 = icmp sge i64 %r5494, %r5495
  %r5497 = zext i1 %r5496 to i64
  store i64 %r5497, ptr %t5498
  %r5499 = load i64, ptr %t5498
  store i64 %r5499, ptr %t5500
  %r5501 = load i64, ptr %t5500
  %r5502 = icmp ne i64 %r5501, 0
  br i1 %r5502, label %L5503, label %L5504
L5503:
  %r5505 = load i64, ptr %t5490
  store i64 %r5505, ptr %t5506
  store i64 192, ptr %t5507
  %r5508 = load i64, ptr %t5506
  %r5509 = load i64, ptr %t5507
  %r5510 = icmp slt i64 %r5508, %r5509
  %r5511 = zext i1 %r5510 to i64
  store i64 %r5511, ptr %t5512
  %r5513 = load i64, ptr %t5512
  store i64 %r5513, ptr %t5500
  br label %L5504
L5504:
  %r5514 = load i64, ptr %t5500
  ret i64 %r5514
}
define i64 @rt_str_slice(i64 %a116,i64 %a117,i64 %a118) {
entry:
  %t5515 = alloca i64
  %t5516 = alloca i64
  %t5517 = alloca i64
  %t5519 = alloca i64
  %t5522 = alloca i64
  %t5525 = alloca i64
  %t5527 = alloca i64
  %t5529 = alloca i64
  %t5530 = alloca i64
  %t5535 = alloca i64
  %t5537 = alloca i64
  %t5543 = alloca i64
  %t5545 = alloca i64
  %t5550 = alloca i64
  %t5553 = alloca i64
  %t5559 = alloca i64
  %t5561 = alloca i64
  %t5566 = alloca i64
  %t5575 = alloca i64
  %t5577 = alloca i64
  %t5579 = alloca i64
  %t5570 = alloca i64
  %t5581 = alloca i64
  %t5584 = alloca i64
  %t5585 = alloca i64
  %t5589 = alloca i64
  %t5592 = alloca i64
  %t5594 = alloca i64
  %t5595 = alloca i64
  %t5597 = alloca i64
  %t5599 = alloca i64
  %t5601 = alloca i64
  %t5606 = alloca i64
  %t5614 = alloca i64
  %t5616 = alloca i64
  %t5620 = alloca i64
  %t5623 = alloca i64
  %t5626 = alloca i64
  %t5633 = alloca i64
  %t5629 = alloca i64
  %t5609 = alloca i64
  %t5637 = alloca i64
  %t5639 = alloca i64
  %t5644 = alloca i64
  %t5652 = alloca i64
  %t5654 = alloca i64
  %t5658 = alloca i64
  %t5661 = alloca i64
  %t5664 = alloca i64
  %t5671 = alloca i64
  %t5667 = alloca i64
  %t5647 = alloca i64
  %t5675 = alloca i64
  %t5683 = alloca i64
  %t5685 = alloca i64
  %t5687 = alloca i64
  %t5678 = alloca i64
  %t5689 = alloca i64
  %t5691 = alloca i64
  %t5693 = alloca i64
  %t5695 = alloca i64
  %t5700 = alloca i64
  %t5708 = alloca i64
  %t5711 = alloca i64
  %t5713 = alloca i64
  %t5715 = alloca i64
  %t5718 = alloca i64
  %t5720 = alloca i64
  %t5724 = alloca i64
  %t5727 = alloca i64
  %t5729 = alloca i64
  %t5730 = alloca i64
  %t5734 = alloca i64
  %t5737 = alloca i64
  %t5740 = alloca i64
  %t5743 = alloca i64
  %t5744 = alloca i64
  %t5748 = alloca i64
  %t5751 = alloca i64
  %t5753 = alloca i64
  %t5757 = alloca i64
  %t5760 = alloca i64
  %t5762 = alloca i64
  %t5766 = alloca i64
  %t5772 = alloca i64
  %t5774 = alloca i64
  %t5777 = alloca i64
  %t5779 = alloca i64
  %t5783 = alloca i64
  %t5786 = alloca i64
  %t5703 = alloca i64
  %t5788 = alloca i64
  store i64 %a116, ptr %t5515
  store i64 %a117, ptr %t5516
  store i64 %a118, ptr %t5517
  %r5518 = load i64, ptr %t5515
  store i64 %r5518, ptr %t5519
  %r5520 = load i64, ptr %t5519
  %r5521 = call i64 @rt_sv_obj(i64 %r5520)
  store i64 %r5521, ptr %t5522
  %r5523 = load i64, ptr %t5522
  %r5524 = call i64 @rt_peek(i64 %r5523)
  store i64 %r5524, ptr %t5525
  %r5526 = load i64, ptr %t5525
  store i64 %r5526, ptr %t5527
  %r5528 = load i64, ptr %t5516
  store i64 %r5528, ptr %t5529
  store i64 0, ptr %t5530
  %r5531 = load i64, ptr %t5529
  %r5532 = load i64, ptr %t5530
  %r5533 = icmp slt i64 %r5531, %r5532
  %r5534 = zext i1 %r5533 to i64
  store i64 %r5534, ptr %t5535
  %r5536 = load i64, ptr %t5535
  store i64 %r5536, ptr %t5537
  %r5538 = load i64, ptr %t5537
  %r5539 = icmp ne i64 %r5538, 0
  br i1 %r5539, label %L5541, label %L5540
L5540:
  %r5542 = load i64, ptr %t5517
  store i64 %r5542, ptr %t5543
  %r5544 = load i64, ptr %t5516
  store i64 %r5544, ptr %t5545
  %r5546 = load i64, ptr %t5543
  %r5547 = load i64, ptr %t5545
  %r5548 = icmp slt i64 %r5546, %r5547
  %r5549 = zext i1 %r5548 to i64
  store i64 %r5549, ptr %t5550
  %r5551 = load i64, ptr %t5550
  store i64 %r5551, ptr %t5537
  br label %L5541
L5541:
  %r5552 = load i64, ptr %t5537
  store i64 %r5552, ptr %t5553
  %r5554 = load i64, ptr %t5553
  %r5555 = icmp ne i64 %r5554, 0
  br i1 %r5555, label %L5557, label %L5556
L5556:
  %r5558 = load i64, ptr %t5517
  store i64 %r5558, ptr %t5559
  %r5560 = load i64, ptr %t5527
  store i64 %r5560, ptr %t5561
  %r5562 = load i64, ptr %t5559
  %r5563 = load i64, ptr %t5561
  %r5564 = icmp sgt i64 %r5562, %r5563
  %r5565 = zext i1 %r5564 to i64
  store i64 %r5565, ptr %t5566
  %r5567 = load i64, ptr %t5566
  store i64 %r5567, ptr %t5553
  br label %L5557
L5557:
  %r5568 = load i64, ptr %t5553
  %r5569 = icmp ne i64 %r5568, 0
  store i64 zeroinitializer, ptr %t5570
  br i1 %r5569, label %L5571, label %L5573
L5571:
  %r5574 = call i64 @rt_m_prefix()
  store i64 %r5574, ptr %t5575
  %r5576 = call i64 @rt_m_slice()
  store i64 %r5576, ptr %t5577
  %r5578 = call i64 @rt_die()
  store i64 %r5578, ptr %t5579
  store i64 0, ptr %t5570
  br label %L5573
L5573:
  %r5580 = load i64, ptr %t5515
  store i64 %r5580, ptr %t5581
  %r5582 = load i64, ptr %t5581
  %r5583 = call i64 @rt_sv_obj(i64 %r5582)
  store i64 %r5583, ptr %t5584
  store i64 16, ptr %t5585
  %r5586 = load i64, ptr %t5584
  %r5587 = load i64, ptr %t5585
  %r5588 = call i64 @rt_wadd(i64 %r5586, i64 %r5587, i64 7)
  store i64 %r5588, ptr %t5589
  %r5590 = load i64, ptr %t5589
  %r5591 = call i64 @rt_peek(i64 %r5590)
  store i64 %r5591, ptr %t5592
  %r5593 = load i64, ptr %t5592
  store i64 %r5593, ptr %t5594
  store i64 0, ptr %t5595
  %r5596 = load i64, ptr %t5595
  store i64 %r5596, ptr %t5597
  %r5598 = load i64, ptr %t5516
  store i64 %r5598, ptr %t5599
  %r5600 = load i64, ptr %t5527
  store i64 %r5600, ptr %t5601
  %r5602 = load i64, ptr %t5599
  %r5603 = load i64, ptr %t5601
  %r5604 = icmp slt i64 %r5602, %r5603
  %r5605 = zext i1 %r5604 to i64
  store i64 %r5605, ptr %t5606
  %r5607 = load i64, ptr %t5606
  %r5608 = icmp ne i64 %r5607, 0
  store i64 zeroinitializer, ptr %t5609
  br i1 %r5608, label %L5610, label %L5612
L5610:
  %r5613 = load i64, ptr %t5594
  store i64 %r5613, ptr %t5614
  %r5615 = load i64, ptr %t5516
  store i64 %r5615, ptr %t5616
  %r5617 = load i64, ptr %t5614
  %r5618 = load i64, ptr %t5616
  %r5619 = call i64 @rt_wadd(i64 %r5617, i64 %r5618, i64 7)
  store i64 %r5619, ptr %t5620
  %r5621 = load i64, ptr %t5620
  %r5622 = call i64 @rt_peek8(i64 %r5621)
  store i64 %r5622, ptr %t5623
  %r5624 = load i64, ptr %t5623
  %r5625 = call i64 @rt_continuation(i64 %r5624)
  store i64 %r5625, ptr %t5626
  %r5627 = load i64, ptr %t5626
  %r5628 = icmp ne i64 %r5627, 0
  store i64 zeroinitializer, ptr %t5629
  br i1 %r5628, label %L5630, label %L5632
L5630:
  store i64 1, ptr %t5633
  %r5634 = load i64, ptr %t5633
  store i64 %r5634, ptr %t5597
  store i64 0, ptr %t5629
  br label %L5632
L5632:
  %r5635 = load i64, ptr %t5629
  store i64 %r5635, ptr %t5609
  br label %L5612
L5612:
  %r5636 = load i64, ptr %t5517
  store i64 %r5636, ptr %t5637
  %r5638 = load i64, ptr %t5527
  store i64 %r5638, ptr %t5639
  %r5640 = load i64, ptr %t5637
  %r5641 = load i64, ptr %t5639
  %r5642 = icmp slt i64 %r5640, %r5641
  %r5643 = zext i1 %r5642 to i64
  store i64 %r5643, ptr %t5644
  %r5645 = load i64, ptr %t5644
  %r5646 = icmp ne i64 %r5645, 0
  store i64 zeroinitializer, ptr %t5647
  br i1 %r5646, label %L5648, label %L5650
L5648:
  %r5651 = load i64, ptr %t5594
  store i64 %r5651, ptr %t5652
  %r5653 = load i64, ptr %t5517
  store i64 %r5653, ptr %t5654
  %r5655 = load i64, ptr %t5652
  %r5656 = load i64, ptr %t5654
  %r5657 = call i64 @rt_wadd(i64 %r5655, i64 %r5656, i64 7)
  store i64 %r5657, ptr %t5658
  %r5659 = load i64, ptr %t5658
  %r5660 = call i64 @rt_peek8(i64 %r5659)
  store i64 %r5660, ptr %t5661
  %r5662 = load i64, ptr %t5661
  %r5663 = call i64 @rt_continuation(i64 %r5662)
  store i64 %r5663, ptr %t5664
  %r5665 = load i64, ptr %t5664
  %r5666 = icmp ne i64 %r5665, 0
  store i64 zeroinitializer, ptr %t5667
  br i1 %r5666, label %L5668, label %L5670
L5668:
  store i64 1, ptr %t5671
  %r5672 = load i64, ptr %t5671
  store i64 %r5672, ptr %t5597
  store i64 0, ptr %t5667
  br label %L5670
L5670:
  %r5673 = load i64, ptr %t5667
  store i64 %r5673, ptr %t5647
  br label %L5650
L5650:
  %r5674 = load i64, ptr %t5597
  store i64 %r5674, ptr %t5675
  %r5676 = load i64, ptr %t5675
  %r5677 = icmp ne i64 %r5676, 0
  store i64 zeroinitializer, ptr %t5678
  br i1 %r5677, label %L5679, label %L5681
L5679:
  %r5682 = call i64 @rt_m_prefix()
  store i64 %r5682, ptr %t5683
  %r5684 = call i64 @rt_m_utf8()
  store i64 %r5684, ptr %t5685
  %r5686 = call i64 @rt_die()
  store i64 %r5686, ptr %t5687
  store i64 0, ptr %t5678
  br label %L5681
L5681:
  %r5688 = call i64 @rt_str_new()
  store i64 %r5688, ptr %t5689
  %r5690 = load i64, ptr %t5689
  store i64 %r5690, ptr %t5691
  %r5692 = load i64, ptr %t5517
  store i64 %r5692, ptr %t5693
  %r5694 = load i64, ptr %t5516
  store i64 %r5694, ptr %t5695
  %r5696 = load i64, ptr %t5693
  %r5697 = load i64, ptr %t5695
  %r5698 = icmp sgt i64 %r5696, %r5697
  %r5699 = zext i1 %r5698 to i64
  store i64 %r5699, ptr %t5700
  %r5701 = load i64, ptr %t5700
  %r5702 = icmp ne i64 %r5701, 0
  store i64 zeroinitializer, ptr %t5703
  br i1 %r5702, label %L5704, label %L5706
L5704:
  %r5707 = load i64, ptr %t5691
  store i64 %r5707, ptr %t5708
  %r5709 = load i64, ptr %t5708
  %r5710 = call i64 @rt_sv_obj(i64 %r5709)
  store i64 %r5710, ptr %t5711
  %r5712 = load i64, ptr %t5711
  store i64 %r5712, ptr %t5713
  %r5714 = load i64, ptr %t5713
  store i64 %r5714, ptr %t5715
  %r5716 = load i64, ptr %t5715
  %r5717 = load i64, ptr %t5517
  store i64 %r5717, ptr %t5718
  %r5719 = load i64, ptr %t5516
  store i64 %r5719, ptr %t5720
  %r5721 = load i64, ptr %t5718
  %r5722 = load i64, ptr %t5720
  %r5723 = call i64 @rt_wsub(i64 %r5721, i64 %r5722, i64 7)
  store i64 %r5723, ptr %t5724
  %r5725 = load i64, ptr %t5724
  %r5726 = call i64 @rt_s_reserve(i64 %r5716,i64 %r5725)
  store i64 %r5726, ptr %t5727
  %r5728 = load i64, ptr %t5713
  store i64 %r5728, ptr %t5729
  store i64 16, ptr %t5730
  %r5731 = load i64, ptr %t5729
  %r5732 = load i64, ptr %t5730
  %r5733 = call i64 @rt_wadd(i64 %r5731, i64 %r5732, i64 7)
  store i64 %r5733, ptr %t5734
  %r5735 = load i64, ptr %t5734
  %r5736 = call i64 @rt_peek(i64 %r5735)
  store i64 %r5736, ptr %t5737
  %r5738 = load i64, ptr %t5737
  %r5739 = load i64, ptr %t5515
  store i64 %r5739, ptr %t5740
  %r5741 = load i64, ptr %t5740
  %r5742 = call i64 @rt_sv_obj(i64 %r5741)
  store i64 %r5742, ptr %t5743
  store i64 16, ptr %t5744
  %r5745 = load i64, ptr %t5743
  %r5746 = load i64, ptr %t5744
  %r5747 = call i64 @rt_wadd(i64 %r5745, i64 %r5746, i64 7)
  store i64 %r5747, ptr %t5748
  %r5749 = load i64, ptr %t5748
  %r5750 = call i64 @rt_peek(i64 %r5749)
  store i64 %r5750, ptr %t5751
  %r5752 = load i64, ptr %t5516
  store i64 %r5752, ptr %t5753
  %r5754 = load i64, ptr %t5751
  %r5755 = load i64, ptr %t5753
  %r5756 = call i64 @rt_wadd(i64 %r5754, i64 %r5755, i64 7)
  store i64 %r5756, ptr %t5757
  %r5758 = load i64, ptr %t5757
  %r5759 = load i64, ptr %t5517
  store i64 %r5759, ptr %t5760
  %r5761 = load i64, ptr %t5516
  store i64 %r5761, ptr %t5762
  %r5763 = load i64, ptr %t5760
  %r5764 = load i64, ptr %t5762
  %r5765 = call i64 @rt_wsub(i64 %r5763, i64 %r5764, i64 7)
  store i64 %r5765, ptr %t5766
  %r5767 = load i64, ptr %t5766
  %r5768 = load i64, ptr %t5737
  %r5769 = load i64, ptr %t5757
  %r5770 = load i64, ptr %t5766
  %r5771 = call i64 @memcpy(i64 %r5768, i64 %r5769, i64 %r5770)
  store i64 %r5771, ptr %t5772
  %r5773 = load i64, ptr %t5713
  store i64 %r5773, ptr %t5774
  %r5775 = load i64, ptr %t5774
  %r5776 = load i64, ptr %t5517
  store i64 %r5776, ptr %t5777
  %r5778 = load i64, ptr %t5516
  store i64 %r5778, ptr %t5779
  %r5780 = load i64, ptr %t5777
  %r5781 = load i64, ptr %t5779
  %r5782 = call i64 @rt_wsub(i64 %r5780, i64 %r5781, i64 7)
  store i64 %r5782, ptr %t5783
  %r5784 = load i64, ptr %t5783
  %r5785 = call i64 @rt_poke(i64 %r5775,i64 %r5784)
  store i64 %r5785, ptr %t5786
  store i64 0, ptr %t5703
  br label %L5706
L5706:
  %r5787 = load i64, ptr %t5691
  store i64 %r5787, ptr %t5788
  %r5789 = load i64, ptr %t5788
  ret i64 %r5789
}
define i64 @rt_vec_slice(i64 %a119,i64 %a120,i64 %a121) {
entry:
  %t5790 = alloca i64
  %t5791 = alloca i64
  %t5792 = alloca i64
  %t5794 = alloca i64
  %t5797 = alloca i64
  %t5800 = alloca i64
  %t5802 = alloca i64
  %t5804 = alloca i64
  %t5805 = alloca i64
  %t5810 = alloca i64
  %t5812 = alloca i64
  %t5818 = alloca i64
  %t5820 = alloca i64
  %t5825 = alloca i64
  %t5828 = alloca i64
  %t5834 = alloca i64
  %t5836 = alloca i64
  %t5841 = alloca i64
  %t5850 = alloca i64
  %t5852 = alloca i64
  %t5854 = alloca i64
  %t5845 = alloca i64
  %t5856 = alloca i64
  %t5859 = alloca i64
  %t5860 = alloca i64
  %t5864 = alloca i64
  %t5867 = alloca i64
  %t5869 = alloca i64
  %t5871 = alloca i64
  %t5873 = alloca i64
  %t5875 = alloca i64
  %t5878 = alloca i64
  %t5879 = alloca i64
  %t5883 = alloca i64
  %t5886 = alloca i64
  %t5889 = alloca i64
  %t5891 = alloca i64
  %t5893 = alloca i64
  %t5898 = alloca i64
  %t5906 = alloca i64
  %t5908 = alloca i64
  %t5912 = alloca i64
  %t5914 = alloca i64
  %t5915 = alloca i64
  %t5919 = alloca i64
  %t5924 = alloca i64
  %t5932 = alloca i64
  %t5927 = alloca i64
  %t5934 = alloca i64
  %t5936 = alloca i64
  %t5940 = alloca i64
  %t5941 = alloca i64
  %t5945 = alloca i64
  %t5949 = alloca i64
  %t5951 = alloca i64
  %t5953 = alloca i64
  %t5954 = alloca i64
  %t5959 = alloca i64
  %t5967 = alloca i64
  %t5962 = alloca i64
  %t5969 = alloca i64
  %t5972 = alloca i64
  %t5973 = alloca i64
  %t5977 = alloca i64
  %t5980 = alloca i64
  %t5983 = alloca i64
  %t5985 = alloca i64
  %t5988 = alloca i64
  %t5989 = alloca i64
  %t5993 = alloca i64
  %t5996 = alloca i64
  %t5998 = alloca i64
  %t6002 = alloca i64
  %t6005 = alloca i64
  %t6007 = alloca i64
  %t6009 = alloca i64
  %t6014 = alloca i64
  %t6016 = alloca i64
  %t6021 = alloca i64
  %t6025 = alloca i64
  %t6028 = alloca i64
  %t6031 = alloca i64
  %t6032 = alloca i64
  %t6036 = alloca i64
  %t6039 = alloca i64
  %t6041 = alloca i64
  %t6042 = alloca i64
  %t6046 = alloca i64
  %t6050 = alloca i64
  %t6053 = alloca i64
  %t6056 = alloca i64
  %t6058 = alloca i64
  %t6060 = alloca i64
  %t6062 = alloca i64
  %t6064 = alloca i64
  %t6068 = alloca i64
  %t6069 = alloca i64
  %t6073 = alloca i64
  %t6077 = alloca i64
  %t6080 = alloca i64
  %t6083 = alloca i64
  %t6085 = alloca i64
  %t6088 = alloca i64
  %t6091 = alloca i64
  %t6093 = alloca i64
  %t6097 = alloca i64
  %t6098 = alloca i64
  %t6102 = alloca i64
  %t6105 = alloca i64
  %t6106 = alloca i64
  %t6110 = alloca i64
  %t5901 = alloca i64
  %t6113 = alloca i64
  store i64 %a119, ptr %t5790
  store i64 %a120, ptr %t5791
  store i64 %a121, ptr %t5792
  %r5793 = load i64, ptr %t5790
  store i64 %r5793, ptr %t5794
  %r5795 = load i64, ptr %t5794
  %r5796 = call i64 @rt_vec_obj(i64 %r5795)
  store i64 %r5796, ptr %t5797
  %r5798 = load i64, ptr %t5797
  %r5799 = call i64 @rt_peek(i64 %r5798)
  store i64 %r5799, ptr %t5800
  %r5801 = load i64, ptr %t5800
  store i64 %r5801, ptr %t5802
  %r5803 = load i64, ptr %t5791
  store i64 %r5803, ptr %t5804
  store i64 0, ptr %t5805
  %r5806 = load i64, ptr %t5804
  %r5807 = load i64, ptr %t5805
  %r5808 = icmp slt i64 %r5806, %r5807
  %r5809 = zext i1 %r5808 to i64
  store i64 %r5809, ptr %t5810
  %r5811 = load i64, ptr %t5810
  store i64 %r5811, ptr %t5812
  %r5813 = load i64, ptr %t5812
  %r5814 = icmp ne i64 %r5813, 0
  br i1 %r5814, label %L5816, label %L5815
L5815:
  %r5817 = load i64, ptr %t5792
  store i64 %r5817, ptr %t5818
  %r5819 = load i64, ptr %t5791
  store i64 %r5819, ptr %t5820
  %r5821 = load i64, ptr %t5818
  %r5822 = load i64, ptr %t5820
  %r5823 = icmp slt i64 %r5821, %r5822
  %r5824 = zext i1 %r5823 to i64
  store i64 %r5824, ptr %t5825
  %r5826 = load i64, ptr %t5825
  store i64 %r5826, ptr %t5812
  br label %L5816
L5816:
  %r5827 = load i64, ptr %t5812
  store i64 %r5827, ptr %t5828
  %r5829 = load i64, ptr %t5828
  %r5830 = icmp ne i64 %r5829, 0
  br i1 %r5830, label %L5832, label %L5831
L5831:
  %r5833 = load i64, ptr %t5792
  store i64 %r5833, ptr %t5834
  %r5835 = load i64, ptr %t5802
  store i64 %r5835, ptr %t5836
  %r5837 = load i64, ptr %t5834
  %r5838 = load i64, ptr %t5836
  %r5839 = icmp sgt i64 %r5837, %r5838
  %r5840 = zext i1 %r5839 to i64
  store i64 %r5840, ptr %t5841
  %r5842 = load i64, ptr %t5841
  store i64 %r5842, ptr %t5828
  br label %L5832
L5832:
  %r5843 = load i64, ptr %t5828
  %r5844 = icmp ne i64 %r5843, 0
  store i64 zeroinitializer, ptr %t5845
  br i1 %r5844, label %L5846, label %L5848
L5846:
  %r5849 = call i64 @rt_m_prefix()
  store i64 %r5849, ptr %t5850
  %r5851 = call i64 @rt_m_slice()
  store i64 %r5851, ptr %t5852
  %r5853 = call i64 @rt_die()
  store i64 %r5853, ptr %t5854
  store i64 0, ptr %t5845
  br label %L5848
L5848:
  %r5855 = load i64, ptr %t5790
  store i64 %r5855, ptr %t5856
  %r5857 = load i64, ptr %t5856
  %r5858 = call i64 @rt_v_slot(i64 %r5857)
  store i64 %r5858, ptr %t5859
  store i64 24, ptr %t5860
  %r5861 = load i64, ptr %t5859
  %r5862 = load i64, ptr %t5860
  %r5863 = call i64 @rt_wadd(i64 %r5861, i64 %r5862, i64 7)
  store i64 %r5863, ptr %t5864
  %r5865 = load i64, ptr %t5864
  %r5866 = call i64 @rt_peek(i64 %r5865)
  store i64 %r5866, ptr %t5867
  %r5868 = load i64, ptr %t5867
  store i64 %r5868, ptr %t5869
  %r5870 = call i64 @rt_vec_new()
  store i64 %r5870, ptr %t5871
  %r5872 = load i64, ptr %t5871
  store i64 %r5872, ptr %t5873
  %r5874 = load i64, ptr %t5873
  store i64 %r5874, ptr %t5875
  %r5876 = load i64, ptr %t5875
  %r5877 = call i64 @rt_v_slot(i64 %r5876)
  store i64 %r5877, ptr %t5878
  store i64 24, ptr %t5879
  %r5880 = load i64, ptr %t5878
  %r5881 = load i64, ptr %t5879
  %r5882 = call i64 @rt_wadd(i64 %r5880, i64 %r5881, i64 7)
  store i64 %r5882, ptr %t5883
  %r5884 = load i64, ptr %t5883
  %r5885 = load i64, ptr %t5869
  store i64 %r5885, ptr %t5886
  %r5887 = load i64, ptr %t5886
  %r5888 = call i64 @rt_poke(i64 %r5884,i64 %r5887)
  store i64 %r5888, ptr %t5889
  %r5890 = load i64, ptr %t5792
  store i64 %r5890, ptr %t5891
  %r5892 = load i64, ptr %t5791
  store i64 %r5892, ptr %t5893
  %r5894 = load i64, ptr %t5891
  %r5895 = load i64, ptr %t5893
  %r5896 = icmp sgt i64 %r5894, %r5895
  %r5897 = zext i1 %r5896 to i64
  store i64 %r5897, ptr %t5898
  %r5899 = load i64, ptr %t5898
  %r5900 = icmp ne i64 %r5899, 0
  store i64 zeroinitializer, ptr %t5901
  br i1 %r5900, label %L5902, label %L5904
L5902:
  %r5905 = load i64, ptr %t5792
  store i64 %r5905, ptr %t5906
  %r5907 = load i64, ptr %t5791
  store i64 %r5907, ptr %t5908
  %r5909 = load i64, ptr %t5906
  %r5910 = load i64, ptr %t5908
  %r5911 = call i64 @rt_wsub(i64 %r5909, i64 %r5910, i64 7)
  store i64 %r5911, ptr %t5912
  %r5913 = call i64 @rt_max_word()
  store i64 %r5913, ptr %t5914
  store i64 8, ptr %t5915
  %r5916 = load i64, ptr %t5914
  %r5917 = load i64, ptr %t5915
  %r5918 = call i64 @rt_wquotient(i64 %r5916, i64 %r5917, i64 7)
  store i64 %r5918, ptr %t5919
  %r5920 = load i64, ptr %t5912
  %r5921 = load i64, ptr %t5919
  %r5922 = icmp sgt i64 %r5920, %r5921
  %r5923 = zext i1 %r5922 to i64
  store i64 %r5923, ptr %t5924
  %r5925 = load i64, ptr %t5924
  %r5926 = icmp ne i64 %r5925, 0
  store i64 zeroinitializer, ptr %t5927
  br i1 %r5926, label %L5928, label %L5930
L5928:
  %r5931 = call i64 @rt_sv_fail()
  store i64 %r5931, ptr %t5932
  store i64 0, ptr %t5927
  br label %L5930
L5930:
  %r5933 = load i64, ptr %t5792
  store i64 %r5933, ptr %t5934
  %r5935 = load i64, ptr %t5791
  store i64 %r5935, ptr %t5936
  %r5937 = load i64, ptr %t5934
  %r5938 = load i64, ptr %t5936
  %r5939 = call i64 @rt_wsub(i64 %r5937, i64 %r5938, i64 7)
  store i64 %r5939, ptr %t5940
  store i64 8, ptr %t5941
  %r5942 = load i64, ptr %t5940
  %r5943 = load i64, ptr %t5941
  %r5944 = call i64 @rt_wmul(i64 %r5942, i64 %r5943, i64 7)
  store i64 %r5944, ptr %t5945
  %r5946 = load i64, ptr %t5945
  %r5947 = load i64, ptr %t5945
  %r5948 = call i64 @malloc(i64 %r5947)
  store i64 %r5948, ptr %t5949
  %r5950 = load i64, ptr %t5949
  store i64 %r5950, ptr %t5951
  %r5952 = load i64, ptr %t5951
  store i64 %r5952, ptr %t5953
  store i64 0, ptr %t5954
  %r5955 = load i64, ptr %t5953
  %r5956 = load i64, ptr %t5954
  %r5957 = icmp eq i64 %r5955, %r5956
  %r5958 = zext i1 %r5957 to i64
  store i64 %r5958, ptr %t5959
  %r5960 = load i64, ptr %t5959
  %r5961 = icmp ne i64 %r5960, 0
  store i64 zeroinitializer, ptr %t5962
  br i1 %r5961, label %L5963, label %L5965
L5963:
  %r5966 = call i64 @rt_sv_fail()
  store i64 %r5966, ptr %t5967
  store i64 0, ptr %t5962
  br label %L5965
L5965:
  %r5968 = load i64, ptr %t5873
  store i64 %r5968, ptr %t5969
  %r5970 = load i64, ptr %t5969
  %r5971 = call i64 @rt_v_slot(i64 %r5970)
  store i64 %r5971, ptr %t5972
  store i64 16, ptr %t5973
  %r5974 = load i64, ptr %t5972
  %r5975 = load i64, ptr %t5973
  %r5976 = call i64 @rt_wadd(i64 %r5974, i64 %r5975, i64 7)
  store i64 %r5976, ptr %t5977
  %r5978 = load i64, ptr %t5977
  %r5979 = load i64, ptr %t5951
  store i64 %r5979, ptr %t5980
  %r5981 = load i64, ptr %t5980
  %r5982 = call i64 @rt_poke(i64 %r5978,i64 %r5981)
  store i64 %r5982, ptr %t5983
  %r5984 = load i64, ptr %t5873
  store i64 %r5984, ptr %t5985
  %r5986 = load i64, ptr %t5985
  %r5987 = call i64 @rt_v_slot(i64 %r5986)
  store i64 %r5987, ptr %t5988
  store i64 8, ptr %t5989
  %r5990 = load i64, ptr %t5988
  %r5991 = load i64, ptr %t5989
  %r5992 = call i64 @rt_wadd(i64 %r5990, i64 %r5991, i64 7)
  store i64 %r5992, ptr %t5993
  %r5994 = load i64, ptr %t5993
  %r5995 = load i64, ptr %t5792
  store i64 %r5995, ptr %t5996
  %r5997 = load i64, ptr %t5791
  store i64 %r5997, ptr %t5998
  %r5999 = load i64, ptr %t5996
  %r6000 = load i64, ptr %t5998
  %r6001 = call i64 @rt_wsub(i64 %r5999, i64 %r6000, i64 7)
  store i64 %r6001, ptr %t6002
  %r6003 = load i64, ptr %t6002
  %r6004 = call i64 @rt_poke(i64 %r5994,i64 %r6003)
  store i64 %r6004, ptr %t6005
  %r6006 = load i64, ptr %t5791
  store i64 %r6006, ptr %t6007
  %r6008 = load i64, ptr %t6007
  store i64 %r6008, ptr %t6009
  br label %L6010
L6010:
  %r6013 = load i64, ptr %t6009
  store i64 %r6013, ptr %t6014
  %r6015 = load i64, ptr %t5792
  store i64 %r6015, ptr %t6016
  %r6017 = load i64, ptr %t6014
  %r6018 = load i64, ptr %t6016
  %r6019 = icmp slt i64 %r6017, %r6018
  %r6020 = zext i1 %r6019 to i64
  store i64 %r6020, ptr %t6021
  %r6022 = load i64, ptr %t6021
  %r6023 = icmp ne i64 %r6022, 0
  br i1 %r6023, label %L6011, label %L6012
L6011:
  %r6024 = load i64, ptr %t5869
  store i64 %r6024, ptr %t6025
  %r6026 = load i64, ptr %t6025
  %r6027 = load i64, ptr %t5790
  store i64 %r6027, ptr %t6028
  %r6029 = load i64, ptr %t6028
  %r6030 = call i64 @rt_v_slot(i64 %r6029)
  store i64 %r6030, ptr %t6031
  store i64 16, ptr %t6032
  %r6033 = load i64, ptr %t6031
  %r6034 = load i64, ptr %t6032
  %r6035 = call i64 @rt_wadd(i64 %r6033, i64 %r6034, i64 7)
  store i64 %r6035, ptr %t6036
  %r6037 = load i64, ptr %t6036
  %r6038 = call i64 @rt_peek(i64 %r6037)
  store i64 %r6038, ptr %t6039
  %r6040 = load i64, ptr %t6009
  store i64 %r6040, ptr %t6041
  store i64 8, ptr %t6042
  %r6043 = load i64, ptr %t6041
  %r6044 = load i64, ptr %t6042
  %r6045 = call i64 @rt_wmul(i64 %r6043, i64 %r6044, i64 7)
  store i64 %r6045, ptr %t6046
  %r6047 = load i64, ptr %t6039
  %r6048 = load i64, ptr %t6046
  %r6049 = call i64 @rt_wadd(i64 %r6047, i64 %r6048, i64 7)
  store i64 %r6049, ptr %t6050
  %r6051 = load i64, ptr %t6050
  %r6052 = call i64 @rt_peek(i64 %r6051)
  store i64 %r6052, ptr %t6053
  %r6054 = load i64, ptr %t6053
  %r6055 = call i64 @rt_vec_copy_elem(i64 %r6026,i64 %r6054)
  store i64 %r6055, ptr %t6056
  %r6057 = load i64, ptr %t6056
  store i64 %r6057, ptr %t6058
  %r6059 = load i64, ptr %t5951
  store i64 %r6059, ptr %t6060
  %r6061 = load i64, ptr %t6009
  store i64 %r6061, ptr %t6062
  %r6063 = load i64, ptr %t5791
  store i64 %r6063, ptr %t6064
  %r6065 = load i64, ptr %t6062
  %r6066 = load i64, ptr %t6064
  %r6067 = call i64 @rt_wsub(i64 %r6065, i64 %r6066, i64 7)
  store i64 %r6067, ptr %t6068
  store i64 8, ptr %t6069
  %r6070 = load i64, ptr %t6068
  %r6071 = load i64, ptr %t6069
  %r6072 = call i64 @rt_wmul(i64 %r6070, i64 %r6071, i64 7)
  store i64 %r6072, ptr %t6073
  %r6074 = load i64, ptr %t6060
  %r6075 = load i64, ptr %t6073
  %r6076 = call i64 @rt_wadd(i64 %r6074, i64 %r6075, i64 7)
  store i64 %r6076, ptr %t6077
  %r6078 = load i64, ptr %t6077
  %r6079 = load i64, ptr %t6058
  store i64 %r6079, ptr %t6080
  %r6081 = load i64, ptr %t6080
  %r6082 = call i64 @rt_poke(i64 %r6078,i64 %r6081)
  store i64 %r6082, ptr %t6083
  %r6084 = load i64, ptr %t5873
  store i64 %r6084, ptr %t6085
  %r6086 = load i64, ptr %t6085
  %r6087 = call i64 @rt_v_slot(i64 %r6086)
  store i64 %r6087, ptr %t6088
  %r6089 = load i64, ptr %t6088
  %r6090 = load i64, ptr %t6009
  store i64 %r6090, ptr %t6091
  %r6092 = load i64, ptr %t5791
  store i64 %r6092, ptr %t6093
  %r6094 = load i64, ptr %t6091
  %r6095 = load i64, ptr %t6093
  %r6096 = call i64 @rt_wsub(i64 %r6094, i64 %r6095, i64 7)
  store i64 %r6096, ptr %t6097
  store i64 1, ptr %t6098
  %r6099 = load i64, ptr %t6097
  %r6100 = load i64, ptr %t6098
  %r6101 = call i64 @rt_wadd(i64 %r6099, i64 %r6100, i64 7)
  store i64 %r6101, ptr %t6102
  %r6103 = load i64, ptr %t6102
  %r6104 = call i64 @rt_poke(i64 %r6089,i64 %r6103)
  store i64 %r6104, ptr %t6105
  store i64 1, ptr %t6106
  %r6107 = load i64, ptr %t6009
  %r6108 = load i64, ptr %t6106
  %r6109 = call i64 @rt_wadd(i64 %r6107, i64 %r6108, i64 7)
  store i64 %r6109, ptr %t6110
  %r6111 = load i64, ptr %t6110
  store i64 %r6111, ptr %t6009
  br label %L6010
L6012:
  store i64 0, ptr %t5901
  br label %L5904
L5904:
  %r6112 = load i64, ptr %t5873
  store i64 %r6112, ptr %t6113
  %r6114 = load i64, ptr %t6113
  ret i64 %r6114
}
define i64 @rt_vec_copy(i64 %a122) {
entry:
  %t6115 = alloca i64
  %t6117 = alloca i64
  %t6119 = alloca i64
  %t6122 = alloca i64
  %t6125 = alloca i64
  %t6128 = alloca i64
  %t6131 = alloca i64
  store i64 %a122, ptr %t6115
  %r6116 = load i64, ptr %t6115
  store i64 %r6116, ptr %t6117
  %r6118 = load i64, ptr %t6117
  store i64 0, ptr %t6119
  %r6120 = load i64, ptr %t6119
  %r6121 = load i64, ptr %t6115
  store i64 %r6121, ptr %t6122
  %r6123 = load i64, ptr %t6122
  %r6124 = call i64 @rt_vec_obj(i64 %r6123)
  store i64 %r6124, ptr %t6125
  %r6126 = load i64, ptr %t6125
  %r6127 = call i64 @rt_peek(i64 %r6126)
  store i64 %r6127, ptr %t6128
  %r6129 = load i64, ptr %t6128
  %r6130 = call i64 @rt_vec_slice(i64 %r6118,i64 %r6120,i64 %r6129)
  store i64 %r6130, ptr %t6131
  %r6132 = load i64, ptr %t6131
  ret i64 %r6132
}
define i64 @rt_box_mem(i64 %a123,i64 %a124) {
entry:
  %t6133 = alloca i64
  %t6134 = alloca i64
  %t6136 = alloca i64
  %t6140 = alloca i64
  %t6142 = alloca i64
  %t6144 = alloca i64
  %t6145 = alloca i64
  %t6150 = alloca i64
  %t6158 = alloca i64
  %t6153 = alloca i64
  %t6159 = alloca i64
  %t6161 = alloca i64
  %t6164 = alloca i64
  %t6165 = alloca i64
  %t6169 = alloca i64
  %t6172 = alloca i64
  %t6174 = alloca i64
  %t6177 = alloca i64
  %t6180 = alloca i64
  %t6186 = alloca i64
  %t6188 = alloca i64
  store i64 %a123, ptr %t6133
  store i64 %a124, ptr %t6134
  %r6135 = load i64, ptr %t6134
  store i64 %r6135, ptr %t6136
  %r6137 = load i64, ptr %t6136
  %r6138 = load i64, ptr %t6136
  %r6139 = call i64 @malloc(i64 %r6138)
  store i64 %r6139, ptr %t6140
  %r6141 = load i64, ptr %t6140
  store i64 %r6141, ptr %t6142
  %r6143 = load i64, ptr %t6142
  store i64 %r6143, ptr %t6144
  store i64 0, ptr %t6145
  %r6146 = load i64, ptr %t6144
  %r6147 = load i64, ptr %t6145
  %r6148 = icmp eq i64 %r6146, %r6147
  %r6149 = zext i1 %r6148 to i64
  store i64 %r6149, ptr %t6150
  %r6151 = load i64, ptr %t6150
  %r6152 = icmp ne i64 %r6151, 0
  store i64 zeroinitializer, ptr %t6153
  br i1 %r6152, label %L6154, label %L6156
L6154:
  %r6157 = call i64 @rt_sv_fail()
  store i64 %r6157, ptr %t6158
  store i64 0, ptr %t6153
  br label %L6156
L6156:
  store i64 10, ptr %t6159
  %r6160 = load i64, ptr %t6159
  store i64 10, ptr %t6161
  %r6162 = load i64, ptr %t6161
  %r6163 = call i64 @rt_st(i64 %r6162)
  store i64 %r6163, ptr %t6164
  store i64 1, ptr %t6165
  %r6166 = load i64, ptr %t6164
  %r6167 = load i64, ptr %t6165
  %r6168 = call i64 @rt_wadd(i64 %r6166, i64 %r6167, i64 7)
  store i64 %r6168, ptr %t6169
  %r6170 = load i64, ptr %t6169
  %r6171 = call i64 @rt_set_st(i64 %r6160,i64 %r6170)
  store i64 %r6171, ptr %t6172
  %r6173 = load i64, ptr %t6142
  store i64 %r6173, ptr %t6174
  %r6175 = load i64, ptr %t6174
  %r6176 = load i64, ptr %t6133
  store i64 %r6176, ptr %t6177
  %r6178 = load i64, ptr %t6177
  %r6179 = load i64, ptr %t6134
  store i64 %r6179, ptr %t6180
  %r6181 = load i64, ptr %t6180
  %r6182 = load i64, ptr %t6174
  %r6183 = load i64, ptr %t6177
  %r6184 = load i64, ptr %t6180
  %r6185 = call i64 @memcpy(i64 %r6182, i64 %r6183, i64 %r6184)
  store i64 %r6185, ptr %t6186
  %r6187 = load i64, ptr %t6142
  store i64 %r6187, ptr %t6188
  %r6189 = load i64, ptr %t6188
  ret i64 %r6189
}
define i64 @rt_box_free(i64 %a125) {
entry:
  %t6190 = alloca i64
  %t6192 = alloca i64
  %t6195 = alloca i64
  %t6197 = alloca i64
  %t6200 = alloca i64
  %t6201 = alloca i64
  %t6205 = alloca i64
  %t6208 = alloca i64
  %t6209 = alloca i64
  store i64 %a125, ptr %t6190
  %r6191 = load i64, ptr %t6190
  store i64 %r6191, ptr %t6192
  %r6193 = load i64, ptr %t6192
  %r6194 = load i64, ptr %t6192
  call void @free(i64 %r6194)
  store i64 10, ptr %t6195
  %r6196 = load i64, ptr %t6195
  store i64 10, ptr %t6197
  %r6198 = load i64, ptr %t6197
  %r6199 = call i64 @rt_st(i64 %r6198)
  store i64 %r6199, ptr %t6200
  store i64 1, ptr %t6201
  %r6202 = load i64, ptr %t6200
  %r6203 = load i64, ptr %t6201
  %r6204 = call i64 @rt_wsub(i64 %r6202, i64 %r6203, i64 7)
  store i64 %r6204, ptr %t6205
  %r6206 = load i64, ptr %t6205
  %r6207 = call i64 @rt_set_st(i64 %r6196,i64 %r6206)
  store i64 %r6207, ptr %t6208
  store i64 0, ptr %t6209
  %r6210 = load i64, ptr %t6209
  ret i64 %r6210
}
define i64 @rt_set_hooks(i64 %a126,i64 %a127) {
entry:
  %t6211 = alloca i64
  %t6212 = alloca i64
  %t6213 = alloca i64
  %t6216 = alloca i64
  %t6219 = alloca i64
  %t6220 = alloca i64
  %t6223 = alloca i64
  %t6226 = alloca i64
  store i64 %a126, ptr %t6211
  store i64 %a127, ptr %t6212
  store i64 11, ptr %t6213
  %r6214 = load i64, ptr %t6213
  %r6215 = load i64, ptr %t6211
  store i64 %r6215, ptr %t6216
  %r6217 = load i64, ptr %t6216
  %r6218 = call i64 @rt_set_st(i64 %r6214,i64 %r6217)
  store i64 %r6218, ptr %t6219
  store i64 12, ptr %t6220
  %r6221 = load i64, ptr %t6220
  %r6222 = load i64, ptr %t6212
  store i64 %r6222, ptr %t6223
  %r6224 = load i64, ptr %t6223
  %r6225 = call i64 @rt_set_st(i64 %r6221,i64 %r6224)
  store i64 %r6225, ptr %t6226
  ret i64 0
}
define i64 @rt_runtime_init() {
entry:
  %t6228 = alloca i64
  %t6230 = alloca i64
  %t6232 = alloca i64
  %t6233 = alloca i64
  %t6238 = alloca i64
  %t6245 = alloca i64
  %t6247 = alloca i64
  %t6250 = alloca i64
  %t6241 = alloca i64
  %r6227 = call i64 @tr_stats_wanted()
  store i64 %r6227, ptr %t6228
  %r6229 = load i64, ptr %t6228
  store i64 %r6229, ptr %t6230
  %r6231 = load i64, ptr %t6230
  store i64 %r6231, ptr %t6232
  store i64 0, ptr %t6233
  %r6234 = load i64, ptr %t6232
  %r6235 = load i64, ptr %t6233
  %r6236 = icmp ne i64 %r6234, %r6235
  %r6237 = zext i1 %r6236 to i64
  store i64 %r6237, ptr %t6238
  %r6239 = load i64, ptr %t6238
  %r6240 = icmp ne i64 %r6239, 0
  store i64 zeroinitializer, ptr %t6241
  br i1 %r6240, label %L6242, label %L6244
L6242:
  store i64 13, ptr %t6245
  %r6246 = load i64, ptr %t6245
  store i64 1, ptr %t6247
  %r6248 = load i64, ptr %t6247
  %r6249 = call i64 @rt_set_st(i64 %r6246,i64 %r6248)
  store i64 %r6249, ptr %t6250
  call void @tr_at_exit()
  store i64 0, ptr %t6241
  br label %L6244
L6244:
  %r6251 = load i64, ptr %t6241
  ret i64 %r6251
}
define i64 @rt_set_stats(i64 %a128) {
entry:
  %t6252 = alloca i64
  %t6253 = alloca i64
  %t6256 = alloca i64
  %t6259 = alloca i64
  store i64 %a128, ptr %t6252
  store i64 13, ptr %t6253
  %r6254 = load i64, ptr %t6253
  %r6255 = load i64, ptr %t6252
  store i64 %r6255, ptr %t6256
  %r6257 = load i64, ptr %t6256
  %r6258 = call i64 @rt_set_st(i64 %r6254,i64 %r6257)
  store i64 %r6258, ptr %t6259
  ret i64 0
}
define i64 @rt_runtime_finish() {
entry:
  %t6260 = alloca i64
  %t6263 = alloca i64
  %t6264 = alloca i64
  %t6269 = alloca i64
  %t6272 = alloca i64
  %t6278 = alloca i64
  %t6279 = alloca i64
  %t6282 = alloca i64
  %t6285 = alloca i64
  %t6287 = alloca i64
  %t6288 = alloca i64
  %t6291 = alloca i64
  %t6294 = alloca i64
  %t6296 = alloca i64
  %t6297 = alloca i64
  %t6300 = alloca i64
  %t6303 = alloca i64
  %t6305 = alloca i64
  %t6306 = alloca i64
  %t6309 = alloca i64
  %t6312 = alloca i64
  %t6314 = alloca i64
  %t6315 = alloca i64
  %t6318 = alloca i64
  %t6321 = alloca i64
  %t6322 = alloca i64
  %t6325 = alloca i64
  store i64 13, ptr %t6260
  %r6261 = load i64, ptr %t6260
  %r6262 = call i64 @rt_st(i64 %r6261)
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
  ret i64 0
L6276:
  store i64 0, ptr %t6272
  br label %L6275
L6275:
  %r6277 = call i64 @rt_m_stats_a()
  store i64 %r6277, ptr %t6278
  store i64 4, ptr %t6279
  %r6280 = load i64, ptr %t6279
  %r6281 = call i64 @rt_st(i64 %r6280)
  store i64 %r6281, ptr %t6282
  %r6283 = load i64, ptr %t6282
  %r6284 = call i64 @rt_err_int(i64 %r6283)
  store i64 %r6284, ptr %t6285
  %r6286 = call i64 @rt_m_stats_b()
  store i64 %r6286, ptr %t6287
  store i64 9, ptr %t6288
  %r6289 = load i64, ptr %t6288
  %r6290 = call i64 @rt_st(i64 %r6289)
  store i64 %r6290, ptr %t6291
  %r6292 = load i64, ptr %t6291
  %r6293 = call i64 @rt_err_int(i64 %r6292)
  store i64 %r6293, ptr %t6294
  %r6295 = call i64 @rt_m_stats_c()
  store i64 %r6295, ptr %t6296
  store i64 10, ptr %t6297
  %r6298 = load i64, ptr %t6297
  %r6299 = call i64 @rt_st(i64 %r6298)
  store i64 %r6299, ptr %t6300
  %r6301 = load i64, ptr %t6300
  %r6302 = call i64 @rt_err_int(i64 %r6301)
  store i64 %r6302, ptr %t6303
  %r6304 = call i64 @rt_m_stats_d()
  store i64 %r6304, ptr %t6305
  store i64 1, ptr %t6306
  %r6307 = load i64, ptr %t6306
  %r6308 = call i64 @rt_st(i64 %r6307)
  store i64 %r6308, ptr %t6309
  %r6310 = load i64, ptr %t6309
  %r6311 = call i64 @rt_err_int(i64 %r6310)
  store i64 %r6311, ptr %t6312
  %r6313 = call i64 @rt_m_stats_b()
  store i64 %r6313, ptr %t6314
  store i64 6, ptr %t6315
  %r6316 = load i64, ptr %t6315
  %r6317 = call i64 @rt_st(i64 %r6316)
  store i64 %r6317, ptr %t6318
  %r6319 = load i64, ptr %t6318
  %r6320 = call i64 @rt_err_int(i64 %r6319)
  store i64 %r6320, ptr %t6321
  store i64 10, ptr %t6322
  %r6323 = load i64, ptr %t6322
  %r6324 = call i64 @rt_err(i64 %r6323)
  store i64 %r6324, ptr %t6325
  ret i64 0
}
@train_zero = private constant [1 x i64] zeroinitializer

