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
  %t94 = alloca i64
  %t96 = alloca i64
  %t100 = alloca i64
  store i64 %a27, ptr %t94
  %r95 = load i64, ptr %t94
  store i64 %r95, ptr %t96
  %r97 = load i64, ptr %t96
  %r98 = load i64, ptr %t96
  %r99 = call i64 @tr_peek8(i64 %r98)
  store i64 %r99, ptr %t100
  %r101 = load i64, ptr %t100
  ret i64 %r101
}
define i64 @rt_poke8(i64 %a28,i64 %a29) {
entry:
  %t102 = alloca i64
  %t103 = alloca i64
  %t105 = alloca i64
  %t108 = alloca i64
  store i64 %a28, ptr %t102
  store i64 %a29, ptr %t103
  %r104 = load i64, ptr %t102
  store i64 %r104, ptr %t105
  %r106 = load i64, ptr %t105
  %r107 = load i64, ptr %t103
  store i64 %r107, ptr %t108
  %r109 = load i64, ptr %t108
  %r110 = load i64, ptr %t105
  %r111 = load i64, ptr %t108
  call void @tr_poke8(i64 %r110, i64 %r111)
  ret i64 0
}
define i64 @rt_peek(i64 %a30) {
entry:
  %t112 = alloca i64
  %t114 = alloca i64
  %t118 = alloca i64
  store i64 %a30, ptr %t112
  %r113 = load i64, ptr %t112
  store i64 %r113, ptr %t114
  %r115 = load i64, ptr %t114
  %r116 = load i64, ptr %t114
  %r117 = call i64 @tr_peek64(i64 %r116)
  store i64 %r117, ptr %t118
  %r119 = load i64, ptr %t118
  ret i64 %r119
}
define i64 @rt_poke(i64 %a31,i64 %a32) {
entry:
  %t120 = alloca i64
  %t121 = alloca i64
  %t123 = alloca i64
  %t126 = alloca i64
  store i64 %a31, ptr %t120
  store i64 %a32, ptr %t121
  %r122 = load i64, ptr %t120
  store i64 %r122, ptr %t123
  %r124 = load i64, ptr %t123
  %r125 = load i64, ptr %t121
  store i64 %r125, ptr %t126
  %r127 = load i64, ptr %t126
  %r128 = load i64, ptr %t123
  %r129 = load i64, ptr %t126
  call void @tr_poke64(i64 %r128, i64 %r129)
  ret i64 0
}
define i64 @rt_err(i64 %a33) {
entry:
  %t130 = alloca i64
  %t132 = alloca i64
  store i64 %a33, ptr %t130
  %r131 = load i64, ptr %t130
  store i64 %r131, ptr %t132
  %r133 = load i64, ptr %t132
  %r134 = load i64, ptr %t132
  call void @tr_err(i64 %r134)
  ret i64 0
}
define i64 @rt_quit(i64 %a34) {
entry:
  %t135 = alloca i64
  %t137 = alloca i64
  store i64 %a34, ptr %t135
  %r136 = load i64, ptr %t135
  store i64 %r136, ptr %t137
  %r138 = load i64, ptr %t137
  %r139 = load i64, ptr %t137
  %r140 = trunc i64 %r139 to i32
  call void @exit(i32 %r140)
  ret i64 0
}
define i64 @rt_out(i64 %a35) {
entry:
  %t141 = alloca i64
  %t143 = alloca i64
  %t146 = alloca i64
  %t152 = alloca i64
  %t154 = alloca i64
  %t156 = alloca i64
  %t157 = alloca i64
  %t162 = alloca i64
  %t169 = alloca i64
  %t172 = alloca i64
  %t165 = alloca i64
  store i64 %a35, ptr %t141
  %r142 = load i64, ptr %t141
  store i64 %r142, ptr %t143
  %r144 = load i64, ptr %t143
  %r145 = call i64 @rt_wconvert(i64 %r144, i64 7, i64 6)
  store i64 %r145, ptr %t146
  %r147 = load i64, ptr %t146
  %r148 = load i64, ptr %t146
  %r149 = trunc i64 %r148 to i32
  %r150 = call i32 @putchar(i32 %r149)
  %r151 = sext i32 %r150 to i64
  store i64 %r151, ptr %t152
  %r153 = load i64, ptr %t152
  store i64 %r153, ptr %t154
  %r155 = load i64, ptr %t154
  store i64 %r155, ptr %t156
  store i64 0, ptr %t157
  %r158 = load i64, ptr %t156
  %r159 = load i64, ptr %t157
  %r160 = icmp slt i64 %r158, %r159
  %r161 = zext i1 %r160 to i64
  store i64 %r161, ptr %t162
  %r163 = load i64, ptr %t162
  %r164 = icmp ne i64 %r163, 0
  store i64 zeroinitializer, ptr %t165
  br i1 %r164, label %L166, label %L168
L166:
  store i64 102, ptr %t169
  %r170 = load i64, ptr %t169
  %r171 = call i64 @rt_quit(i64 %r170)
  store i64 %r171, ptr %t172
  store i64 0, ptr %t165
  br label %L168
L168:
  %r173 = load i64, ptr %t165
  ret i64 %r173
}
define i64 @rt_st(i64 %a36) {
entry:
  %t174 = alloca i64
  %t176 = alloca i64
  %t178 = alloca i64
  %t180 = alloca i64
  %t182 = alloca i64
  %t183 = alloca i64
  %t187 = alloca i64
  %t191 = alloca i64
  %t194 = alloca i64
  store i64 %a36, ptr %t174
  %r175 = call i64 @tr_state()
  store i64 %r175, ptr %t176
  %r177 = load i64, ptr %t176
  store i64 %r177, ptr %t178
  %r179 = load i64, ptr %t178
  store i64 %r179, ptr %t180
  %r181 = load i64, ptr %t174
  store i64 %r181, ptr %t182
  store i64 8, ptr %t183
  %r184 = load i64, ptr %t182
  %r185 = load i64, ptr %t183
  %r186 = call i64 @rt_wmul(i64 %r184, i64 %r185, i64 7)
  store i64 %r186, ptr %t187
  %r188 = load i64, ptr %t180
  %r189 = load i64, ptr %t187
  %r190 = call i64 @rt_wadd(i64 %r188, i64 %r189, i64 7)
  store i64 %r190, ptr %t191
  %r192 = load i64, ptr %t191
  %r193 = call i64 @rt_peek(i64 %r192)
  store i64 %r193, ptr %t194
  %r195 = load i64, ptr %t194
  ret i64 %r195
}
define i64 @rt_set_st(i64 %a37,i64 %a38) {
entry:
  %t196 = alloca i64
  %t197 = alloca i64
  %t199 = alloca i64
  %t201 = alloca i64
  %t203 = alloca i64
  %t205 = alloca i64
  %t206 = alloca i64
  %t210 = alloca i64
  %t214 = alloca i64
  %t217 = alloca i64
  %t220 = alloca i64
  store i64 %a37, ptr %t196
  store i64 %a38, ptr %t197
  %r198 = call i64 @tr_state()
  store i64 %r198, ptr %t199
  %r200 = load i64, ptr %t199
  store i64 %r200, ptr %t201
  %r202 = load i64, ptr %t201
  store i64 %r202, ptr %t203
  %r204 = load i64, ptr %t196
  store i64 %r204, ptr %t205
  store i64 8, ptr %t206
  %r207 = load i64, ptr %t205
  %r208 = load i64, ptr %t206
  %r209 = call i64 @rt_wmul(i64 %r207, i64 %r208, i64 7)
  store i64 %r209, ptr %t210
  %r211 = load i64, ptr %t203
  %r212 = load i64, ptr %t210
  %r213 = call i64 @rt_wadd(i64 %r211, i64 %r212, i64 7)
  store i64 %r213, ptr %t214
  %r215 = load i64, ptr %t214
  %r216 = load i64, ptr %t197
  store i64 %r216, ptr %t217
  %r218 = load i64, ptr %t217
  %r219 = call i64 @rt_poke(i64 %r215,i64 %r218)
  store i64 %r219, ptr %t220
  ret i64 0
}
define i64 @rt_m_alloc() {
entry:
  %t221 = alloca i64
  %t224 = alloca i64
  %t225 = alloca i64
  %t228 = alloca i64
  %t229 = alloca i64
  %t232 = alloca i64
  %t233 = alloca i64
  %t236 = alloca i64
  %t237 = alloca i64
  %t240 = alloca i64
  %t241 = alloca i64
  %t244 = alloca i64
  %t245 = alloca i64
  %t248 = alloca i64
  %t249 = alloca i64
  %t252 = alloca i64
  %t253 = alloca i64
  %t256 = alloca i64
  %t257 = alloca i64
  %t260 = alloca i64
  %t261 = alloca i64
  %t264 = alloca i64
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
  store i64 97, ptr %t221
  %r222 = load i64, ptr %t221
  %r223 = call i64 @rt_err(i64 %r222)
  store i64 %r223, ptr %t224
  store i64 108, ptr %t225
  %r226 = load i64, ptr %t225
  %r227 = call i64 @rt_err(i64 %r226)
  store i64 %r227, ptr %t228
  store i64 108, ptr %t229
  %r230 = load i64, ptr %t229
  %r231 = call i64 @rt_err(i64 %r230)
  store i64 %r231, ptr %t232
  store i64 111, ptr %t233
  %r234 = load i64, ptr %t233
  %r235 = call i64 @rt_err(i64 %r234)
  store i64 %r235, ptr %t236
  store i64 99, ptr %t237
  %r238 = load i64, ptr %t237
  %r239 = call i64 @rt_err(i64 %r238)
  store i64 %r239, ptr %t240
  store i64 97, ptr %t241
  %r242 = load i64, ptr %t241
  %r243 = call i64 @rt_err(i64 %r242)
  store i64 %r243, ptr %t244
  store i64 116, ptr %t245
  %r246 = load i64, ptr %t245
  %r247 = call i64 @rt_err(i64 %r246)
  store i64 %r247, ptr %t248
  store i64 105, ptr %t249
  %r250 = load i64, ptr %t249
  %r251 = call i64 @rt_err(i64 %r250)
  store i64 %r251, ptr %t252
  store i64 111, ptr %t253
  %r254 = load i64, ptr %t253
  %r255 = call i64 @rt_err(i64 %r254)
  store i64 %r255, ptr %t256
  store i64 110, ptr %t257
  %r258 = load i64, ptr %t257
  %r259 = call i64 @rt_err(i64 %r258)
  store i64 %r259, ptr %t260
  store i64 32, ptr %t261
  %r262 = load i64, ptr %t261
  %r263 = call i64 @rt_err(i64 %r262)
  store i64 %r263, ptr %t264
  store i64 102, ptr %t265
  %r266 = load i64, ptr %t265
  %r267 = call i64 @rt_err(i64 %r266)
  store i64 %r267, ptr %t268
  store i64 97, ptr %t269
  %r270 = load i64, ptr %t269
  %r271 = call i64 @rt_err(i64 %r270)
  store i64 %r271, ptr %t272
  store i64 105, ptr %t273
  %r274 = load i64, ptr %t273
  %r275 = call i64 @rt_err(i64 %r274)
  store i64 %r275, ptr %t276
  store i64 108, ptr %t277
  %r278 = load i64, ptr %t277
  %r279 = call i64 @rt_err(i64 %r278)
  store i64 %r279, ptr %t280
  store i64 101, ptr %t281
  %r282 = load i64, ptr %t281
  %r283 = call i64 @rt_err(i64 %r282)
  store i64 %r283, ptr %t284
  store i64 100, ptr %t285
  %r286 = load i64, ptr %t285
  %r287 = call i64 @rt_err(i64 %r286)
  store i64 %r287, ptr %t288
  ret i64 0
}
define i64 @rt_m_str_range() {
entry:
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
  store i64 115, ptr %t289
  %r290 = load i64, ptr %t289
  %r291 = call i64 @rt_err(i64 %r290)
  store i64 %r291, ptr %t292
  store i64 116, ptr %t293
  %r294 = load i64, ptr %t293
  %r295 = call i64 @rt_err(i64 %r294)
  store i64 %r295, ptr %t296
  store i64 114, ptr %t297
  %r298 = load i64, ptr %t297
  %r299 = call i64 @rt_err(i64 %r298)
  store i64 %r299, ptr %t300
  store i64 105, ptr %t301
  %r302 = load i64, ptr %t301
  %r303 = call i64 @rt_err(i64 %r302)
  store i64 %r303, ptr %t304
  store i64 110, ptr %t305
  %r306 = load i64, ptr %t305
  %r307 = call i64 @rt_err(i64 %r306)
  store i64 %r307, ptr %t308
  store i64 103, ptr %t309
  %r310 = load i64, ptr %t309
  %r311 = call i64 @rt_err(i64 %r310)
  store i64 %r311, ptr %t312
  store i64 32, ptr %t313
  %r314 = load i64, ptr %t313
  %r315 = call i64 @rt_err(i64 %r314)
  store i64 %r315, ptr %t316
  store i64 104, ptr %t317
  %r318 = load i64, ptr %t317
  %r319 = call i64 @rt_err(i64 %r318)
  store i64 %r319, ptr %t320
  store i64 97, ptr %t321
  %r322 = load i64, ptr %t321
  %r323 = call i64 @rt_err(i64 %r322)
  store i64 %r323, ptr %t324
  store i64 110, ptr %t325
  %r326 = load i64, ptr %t325
  %r327 = call i64 @rt_err(i64 %r326)
  store i64 %r327, ptr %t328
  store i64 100, ptr %t329
  %r330 = load i64, ptr %t329
  %r331 = call i64 @rt_err(i64 %r330)
  store i64 %r331, ptr %t332
  store i64 108, ptr %t333
  %r334 = load i64, ptr %t333
  %r335 = call i64 @rt_err(i64 %r334)
  store i64 %r335, ptr %t336
  store i64 101, ptr %t337
  %r338 = load i64, ptr %t337
  %r339 = call i64 @rt_err(i64 %r338)
  store i64 %r339, ptr %t340
  store i64 32, ptr %t341
  %r342 = load i64, ptr %t341
  %r343 = call i64 @rt_err(i64 %r342)
  store i64 %r343, ptr %t344
  store i64 111, ptr %t345
  %r346 = load i64, ptr %t345
  %r347 = call i64 @rt_err(i64 %r346)
  store i64 %r347, ptr %t348
  store i64 117, ptr %t349
  %r350 = load i64, ptr %t349
  %r351 = call i64 @rt_err(i64 %r350)
  store i64 %r351, ptr %t352
  store i64 116, ptr %t353
  %r354 = load i64, ptr %t353
  %r355 = call i64 @rt_err(i64 %r354)
  store i64 %r355, ptr %t356
  store i64 32, ptr %t357
  %r358 = load i64, ptr %t357
  %r359 = call i64 @rt_err(i64 %r358)
  store i64 %r359, ptr %t360
  store i64 111, ptr %t361
  %r362 = load i64, ptr %t361
  %r363 = call i64 @rt_err(i64 %r362)
  store i64 %r363, ptr %t364
  store i64 102, ptr %t365
  %r366 = load i64, ptr %t365
  %r367 = call i64 @rt_err(i64 %r366)
  store i64 %r367, ptr %t368
  store i64 32, ptr %t369
  %r370 = load i64, ptr %t369
  %r371 = call i64 @rt_err(i64 %r370)
  store i64 %r371, ptr %t372
  store i64 114, ptr %t373
  %r374 = load i64, ptr %t373
  %r375 = call i64 @rt_err(i64 %r374)
  store i64 %r375, ptr %t376
  store i64 97, ptr %t377
  %r378 = load i64, ptr %t377
  %r379 = call i64 @rt_err(i64 %r378)
  store i64 %r379, ptr %t380
  store i64 110, ptr %t381
  %r382 = load i64, ptr %t381
  %r383 = call i64 @rt_err(i64 %r382)
  store i64 %r383, ptr %t384
  store i64 103, ptr %t385
  %r386 = load i64, ptr %t385
  %r387 = call i64 @rt_err(i64 %r386)
  store i64 %r387, ptr %t388
  store i64 101, ptr %t389
  %r390 = load i64, ptr %t389
  %r391 = call i64 @rt_err(i64 %r390)
  store i64 %r391, ptr %t392
  ret i64 0
}
define i64 @rt_m_str_freed() {
entry:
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
  %t465 = alloca i64
  %t468 = alloca i64
  %t469 = alloca i64
  %t472 = alloca i64
  %t473 = alloca i64
  %t476 = alloca i64
  store i64 117, ptr %t393
  %r394 = load i64, ptr %t393
  %r395 = call i64 @rt_err(i64 %r394)
  store i64 %r395, ptr %t396
  store i64 115, ptr %t397
  %r398 = load i64, ptr %t397
  %r399 = call i64 @rt_err(i64 %r398)
  store i64 %r399, ptr %t400
  store i64 101, ptr %t401
  %r402 = load i64, ptr %t401
  %r403 = call i64 @rt_err(i64 %r402)
  store i64 %r403, ptr %t404
  store i64 32, ptr %t405
  %r406 = load i64, ptr %t405
  %r407 = call i64 @rt_err(i64 %r406)
  store i64 %r407, ptr %t408
  store i64 111, ptr %t409
  %r410 = load i64, ptr %t409
  %r411 = call i64 @rt_err(i64 %r410)
  store i64 %r411, ptr %t412
  store i64 102, ptr %t413
  %r414 = load i64, ptr %t413
  %r415 = call i64 @rt_err(i64 %r414)
  store i64 %r415, ptr %t416
  store i64 32, ptr %t417
  %r418 = load i64, ptr %t417
  %r419 = call i64 @rt_err(i64 %r418)
  store i64 %r419, ptr %t420
  store i64 97, ptr %t421
  %r422 = load i64, ptr %t421
  %r423 = call i64 @rt_err(i64 %r422)
  store i64 %r423, ptr %t424
  store i64 32, ptr %t425
  %r426 = load i64, ptr %t425
  %r427 = call i64 @rt_err(i64 %r426)
  store i64 %r427, ptr %t428
  store i64 102, ptr %t429
  %r430 = load i64, ptr %t429
  %r431 = call i64 @rt_err(i64 %r430)
  store i64 %r431, ptr %t432
  store i64 114, ptr %t433
  %r434 = load i64, ptr %t433
  %r435 = call i64 @rt_err(i64 %r434)
  store i64 %r435, ptr %t436
  store i64 101, ptr %t437
  %r438 = load i64, ptr %t437
  %r439 = call i64 @rt_err(i64 %r438)
  store i64 %r439, ptr %t440
  store i64 101, ptr %t441
  %r442 = load i64, ptr %t441
  %r443 = call i64 @rt_err(i64 %r442)
  store i64 %r443, ptr %t444
  store i64 100, ptr %t445
  %r446 = load i64, ptr %t445
  %r447 = call i64 @rt_err(i64 %r446)
  store i64 %r447, ptr %t448
  store i64 32, ptr %t449
  %r450 = load i64, ptr %t449
  %r451 = call i64 @rt_err(i64 %r450)
  store i64 %r451, ptr %t452
  store i64 83, ptr %t453
  %r454 = load i64, ptr %t453
  %r455 = call i64 @rt_err(i64 %r454)
  store i64 %r455, ptr %t456
  store i64 116, ptr %t457
  %r458 = load i64, ptr %t457
  %r459 = call i64 @rt_err(i64 %r458)
  store i64 %r459, ptr %t460
  store i64 114, ptr %t461
  %r462 = load i64, ptr %t461
  %r463 = call i64 @rt_err(i64 %r462)
  store i64 %r463, ptr %t464
  store i64 105, ptr %t465
  %r466 = load i64, ptr %t465
  %r467 = call i64 @rt_err(i64 %r466)
  store i64 %r467, ptr %t468
  store i64 110, ptr %t469
  %r470 = load i64, ptr %t469
  %r471 = call i64 @rt_err(i64 %r470)
  store i64 %r471, ptr %t472
  store i64 103, ptr %t473
  %r474 = load i64, ptr %t473
  %r475 = call i64 @rt_err(i64 %r474)
  store i64 %r475, ptr %t476
  ret i64 0
}
define i64 @rt_m_vec_range() {
entry:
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
  %t557 = alloca i64
  %t560 = alloca i64
  %t561 = alloca i64
  %t564 = alloca i64
  %t565 = alloca i64
  %t568 = alloca i64
  store i64 118, ptr %t477
  %r478 = load i64, ptr %t477
  %r479 = call i64 @rt_err(i64 %r478)
  store i64 %r479, ptr %t480
  store i64 101, ptr %t481
  %r482 = load i64, ptr %t481
  %r483 = call i64 @rt_err(i64 %r482)
  store i64 %r483, ptr %t484
  store i64 99, ptr %t485
  %r486 = load i64, ptr %t485
  %r487 = call i64 @rt_err(i64 %r486)
  store i64 %r487, ptr %t488
  store i64 32, ptr %t489
  %r490 = load i64, ptr %t489
  %r491 = call i64 @rt_err(i64 %r490)
  store i64 %r491, ptr %t492
  store i64 104, ptr %t493
  %r494 = load i64, ptr %t493
  %r495 = call i64 @rt_err(i64 %r494)
  store i64 %r495, ptr %t496
  store i64 97, ptr %t497
  %r498 = load i64, ptr %t497
  %r499 = call i64 @rt_err(i64 %r498)
  store i64 %r499, ptr %t500
  store i64 110, ptr %t501
  %r502 = load i64, ptr %t501
  %r503 = call i64 @rt_err(i64 %r502)
  store i64 %r503, ptr %t504
  store i64 100, ptr %t505
  %r506 = load i64, ptr %t505
  %r507 = call i64 @rt_err(i64 %r506)
  store i64 %r507, ptr %t508
  store i64 108, ptr %t509
  %r510 = load i64, ptr %t509
  %r511 = call i64 @rt_err(i64 %r510)
  store i64 %r511, ptr %t512
  store i64 101, ptr %t513
  %r514 = load i64, ptr %t513
  %r515 = call i64 @rt_err(i64 %r514)
  store i64 %r515, ptr %t516
  store i64 32, ptr %t517
  %r518 = load i64, ptr %t517
  %r519 = call i64 @rt_err(i64 %r518)
  store i64 %r519, ptr %t520
  store i64 111, ptr %t521
  %r522 = load i64, ptr %t521
  %r523 = call i64 @rt_err(i64 %r522)
  store i64 %r523, ptr %t524
  store i64 117, ptr %t525
  %r526 = load i64, ptr %t525
  %r527 = call i64 @rt_err(i64 %r526)
  store i64 %r527, ptr %t528
  store i64 116, ptr %t529
  %r530 = load i64, ptr %t529
  %r531 = call i64 @rt_err(i64 %r530)
  store i64 %r531, ptr %t532
  store i64 32, ptr %t533
  %r534 = load i64, ptr %t533
  %r535 = call i64 @rt_err(i64 %r534)
  store i64 %r535, ptr %t536
  store i64 111, ptr %t537
  %r538 = load i64, ptr %t537
  %r539 = call i64 @rt_err(i64 %r538)
  store i64 %r539, ptr %t540
  store i64 102, ptr %t541
  %r542 = load i64, ptr %t541
  %r543 = call i64 @rt_err(i64 %r542)
  store i64 %r543, ptr %t544
  store i64 32, ptr %t545
  %r546 = load i64, ptr %t545
  %r547 = call i64 @rt_err(i64 %r546)
  store i64 %r547, ptr %t548
  store i64 114, ptr %t549
  %r550 = load i64, ptr %t549
  %r551 = call i64 @rt_err(i64 %r550)
  store i64 %r551, ptr %t552
  store i64 97, ptr %t553
  %r554 = load i64, ptr %t553
  %r555 = call i64 @rt_err(i64 %r554)
  store i64 %r555, ptr %t556
  store i64 110, ptr %t557
  %r558 = load i64, ptr %t557
  %r559 = call i64 @rt_err(i64 %r558)
  store i64 %r559, ptr %t560
  store i64 103, ptr %t561
  %r562 = load i64, ptr %t561
  %r563 = call i64 @rt_err(i64 %r562)
  store i64 %r563, ptr %t564
  store i64 101, ptr %t565
  %r566 = load i64, ptr %t565
  %r567 = call i64 @rt_err(i64 %r566)
  store i64 %r567, ptr %t568
  ret i64 0
}
define i64 @rt_m_vec_freed() {
entry:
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
  store i64 117, ptr %t569
  %r570 = load i64, ptr %t569
  %r571 = call i64 @rt_err(i64 %r570)
  store i64 %r571, ptr %t572
  store i64 115, ptr %t573
  %r574 = load i64, ptr %t573
  %r575 = call i64 @rt_err(i64 %r574)
  store i64 %r575, ptr %t576
  store i64 101, ptr %t577
  %r578 = load i64, ptr %t577
  %r579 = call i64 @rt_err(i64 %r578)
  store i64 %r579, ptr %t580
  store i64 32, ptr %t581
  %r582 = load i64, ptr %t581
  %r583 = call i64 @rt_err(i64 %r582)
  store i64 %r583, ptr %t584
  store i64 111, ptr %t585
  %r586 = load i64, ptr %t585
  %r587 = call i64 @rt_err(i64 %r586)
  store i64 %r587, ptr %t588
  store i64 102, ptr %t589
  %r590 = load i64, ptr %t589
  %r591 = call i64 @rt_err(i64 %r590)
  store i64 %r591, ptr %t592
  store i64 32, ptr %t593
  %r594 = load i64, ptr %t593
  %r595 = call i64 @rt_err(i64 %r594)
  store i64 %r595, ptr %t596
  store i64 97, ptr %t597
  %r598 = load i64, ptr %t597
  %r599 = call i64 @rt_err(i64 %r598)
  store i64 %r599, ptr %t600
  store i64 32, ptr %t601
  %r602 = load i64, ptr %t601
  %r603 = call i64 @rt_err(i64 %r602)
  store i64 %r603, ptr %t604
  store i64 102, ptr %t605
  %r606 = load i64, ptr %t605
  %r607 = call i64 @rt_err(i64 %r606)
  store i64 %r607, ptr %t608
  store i64 114, ptr %t609
  %r610 = load i64, ptr %t609
  %r611 = call i64 @rt_err(i64 %r610)
  store i64 %r611, ptr %t612
  store i64 101, ptr %t613
  %r614 = load i64, ptr %t613
  %r615 = call i64 @rt_err(i64 %r614)
  store i64 %r615, ptr %t616
  store i64 101, ptr %t617
  %r618 = load i64, ptr %t617
  %r619 = call i64 @rt_err(i64 %r618)
  store i64 %r619, ptr %t620
  store i64 100, ptr %t621
  %r622 = load i64, ptr %t621
  %r623 = call i64 @rt_err(i64 %r622)
  store i64 %r623, ptr %t624
  store i64 32, ptr %t625
  %r626 = load i64, ptr %t625
  %r627 = call i64 @rt_err(i64 %r626)
  store i64 %r627, ptr %t628
  store i64 86, ptr %t629
  %r630 = load i64, ptr %t629
  %r631 = call i64 @rt_err(i64 %r630)
  store i64 %r631, ptr %t632
  store i64 101, ptr %t633
  %r634 = load i64, ptr %t633
  %r635 = call i64 @rt_err(i64 %r634)
  store i64 %r635, ptr %t636
  store i64 99, ptr %t637
  %r638 = load i64, ptr %t637
  %r639 = call i64 @rt_err(i64 %r638)
  store i64 %r639, ptr %t640
  ret i64 0
}
define i64 @rt_m_drop_hook() {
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
  store i64 109, ptr %t641
  %r642 = load i64, ptr %t641
  %r643 = call i64 @rt_err(i64 %r642)
  store i64 %r643, ptr %t644
  store i64 105, ptr %t645
  %r646 = load i64, ptr %t645
  %r647 = call i64 @rt_err(i64 %r646)
  store i64 %r647, ptr %t648
  store i64 115, ptr %t649
  %r650 = load i64, ptr %t649
  %r651 = call i64 @rt_err(i64 %r650)
  store i64 %r651, ptr %t652
  store i64 115, ptr %t653
  %r654 = load i64, ptr %t653
  %r655 = call i64 @rt_err(i64 %r654)
  store i64 %r655, ptr %t656
  store i64 105, ptr %t657
  %r658 = load i64, ptr %t657
  %r659 = call i64 @rt_err(i64 %r658)
  store i64 %r659, ptr %t660
  store i64 110, ptr %t661
  %r662 = load i64, ptr %t661
  %r663 = call i64 @rt_err(i64 %r662)
  store i64 %r663, ptr %t664
  store i64 103, ptr %t665
  %r666 = load i64, ptr %t665
  %r667 = call i64 @rt_err(i64 %r666)
  store i64 %r667, ptr %t668
  store i64 32, ptr %t669
  %r670 = load i64, ptr %t669
  %r671 = call i64 @rt_err(i64 %r670)
  store i64 %r671, ptr %t672
  store i64 100, ptr %t673
  %r674 = load i64, ptr %t673
  %r675 = call i64 @rt_err(i64 %r674)
  store i64 %r675, ptr %t676
  store i64 114, ptr %t677
  %r678 = load i64, ptr %t677
  %r679 = call i64 @rt_err(i64 %r678)
  store i64 %r679, ptr %t680
  store i64 111, ptr %t681
  %r682 = load i64, ptr %t681
  %r683 = call i64 @rt_err(i64 %r682)
  store i64 %r683, ptr %t684
  store i64 112, ptr %t685
  %r686 = load i64, ptr %t685
  %r687 = call i64 @rt_err(i64 %r686)
  store i64 %r687, ptr %t688
  store i64 32, ptr %t689
  %r690 = load i64, ptr %t689
  %r691 = call i64 @rt_err(i64 %r690)
  store i64 %r691, ptr %t692
  store i64 104, ptr %t693
  %r694 = load i64, ptr %t693
  %r695 = call i64 @rt_err(i64 %r694)
  store i64 %r695, ptr %t696
  store i64 111, ptr %t697
  %r698 = load i64, ptr %t697
  %r699 = call i64 @rt_err(i64 %r698)
  store i64 %r699, ptr %t700
  store i64 111, ptr %t701
  %r702 = load i64, ptr %t701
  %r703 = call i64 @rt_err(i64 %r702)
  store i64 %r703, ptr %t704
  store i64 107, ptr %t705
  %r706 = load i64, ptr %t705
  %r707 = call i64 @rt_err(i64 %r706)
  store i64 %r707, ptr %t708
  ret i64 0
}
define i64 @rt_m_copy_hook() {
entry:
  %t709 = alloca i64
  %t712 = alloca i64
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
  store i64 109, ptr %t709
  %r710 = load i64, ptr %t709
  %r711 = call i64 @rt_err(i64 %r710)
  store i64 %r711, ptr %t712
  store i64 105, ptr %t713
  %r714 = load i64, ptr %t713
  %r715 = call i64 @rt_err(i64 %r714)
  store i64 %r715, ptr %t716
  store i64 115, ptr %t717
  %r718 = load i64, ptr %t717
  %r719 = call i64 @rt_err(i64 %r718)
  store i64 %r719, ptr %t720
  store i64 115, ptr %t721
  %r722 = load i64, ptr %t721
  %r723 = call i64 @rt_err(i64 %r722)
  store i64 %r723, ptr %t724
  store i64 105, ptr %t725
  %r726 = load i64, ptr %t725
  %r727 = call i64 @rt_err(i64 %r726)
  store i64 %r727, ptr %t728
  store i64 110, ptr %t729
  %r730 = load i64, ptr %t729
  %r731 = call i64 @rt_err(i64 %r730)
  store i64 %r731, ptr %t732
  store i64 103, ptr %t733
  %r734 = load i64, ptr %t733
  %r735 = call i64 @rt_err(i64 %r734)
  store i64 %r735, ptr %t736
  store i64 32, ptr %t737
  %r738 = load i64, ptr %t737
  %r739 = call i64 @rt_err(i64 %r738)
  store i64 %r739, ptr %t740
  store i64 99, ptr %t741
  %r742 = load i64, ptr %t741
  %r743 = call i64 @rt_err(i64 %r742)
  store i64 %r743, ptr %t744
  store i64 111, ptr %t745
  %r746 = load i64, ptr %t745
  %r747 = call i64 @rt_err(i64 %r746)
  store i64 %r747, ptr %t748
  store i64 112, ptr %t749
  %r750 = load i64, ptr %t749
  %r751 = call i64 @rt_err(i64 %r750)
  store i64 %r751, ptr %t752
  store i64 121, ptr %t753
  %r754 = load i64, ptr %t753
  %r755 = call i64 @rt_err(i64 %r754)
  store i64 %r755, ptr %t756
  store i64 32, ptr %t757
  %r758 = load i64, ptr %t757
  %r759 = call i64 @rt_err(i64 %r758)
  store i64 %r759, ptr %t760
  store i64 104, ptr %t761
  %r762 = load i64, ptr %t761
  %r763 = call i64 @rt_err(i64 %r762)
  store i64 %r763, ptr %t764
  store i64 111, ptr %t765
  %r766 = load i64, ptr %t765
  %r767 = call i64 @rt_err(i64 %r766)
  store i64 %r767, ptr %t768
  store i64 111, ptr %t769
  %r770 = load i64, ptr %t769
  %r771 = call i64 @rt_err(i64 %r770)
  store i64 %r771, ptr %t772
  store i64 107, ptr %t773
  %r774 = load i64, ptr %t773
  %r775 = call i64 @rt_err(i64 %r774)
  store i64 %r775, ptr %t776
  ret i64 0
}
define i64 @rt_m_oob() {
entry:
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
  store i64 105, ptr %t777
  %r778 = load i64, ptr %t777
  %r779 = call i64 @rt_err(i64 %r778)
  store i64 %r779, ptr %t780
  store i64 110, ptr %t781
  %r782 = load i64, ptr %t781
  %r783 = call i64 @rt_err(i64 %r782)
  store i64 %r783, ptr %t784
  store i64 100, ptr %t785
  %r786 = load i64, ptr %t785
  %r787 = call i64 @rt_err(i64 %r786)
  store i64 %r787, ptr %t788
  store i64 101, ptr %t789
  %r790 = load i64, ptr %t789
  %r791 = call i64 @rt_err(i64 %r790)
  store i64 %r791, ptr %t792
  store i64 120, ptr %t793
  %r794 = load i64, ptr %t793
  %r795 = call i64 @rt_err(i64 %r794)
  store i64 %r795, ptr %t796
  store i64 32, ptr %t797
  %r798 = load i64, ptr %t797
  %r799 = call i64 @rt_err(i64 %r798)
  store i64 %r799, ptr %t800
  store i64 111, ptr %t801
  %r802 = load i64, ptr %t801
  %r803 = call i64 @rt_err(i64 %r802)
  store i64 %r803, ptr %t804
  store i64 117, ptr %t805
  %r806 = load i64, ptr %t805
  %r807 = call i64 @rt_err(i64 %r806)
  store i64 %r807, ptr %t808
  store i64 116, ptr %t809
  %r810 = load i64, ptr %t809
  %r811 = call i64 @rt_err(i64 %r810)
  store i64 %r811, ptr %t812
  store i64 32, ptr %t813
  %r814 = load i64, ptr %t813
  %r815 = call i64 @rt_err(i64 %r814)
  store i64 %r815, ptr %t816
  store i64 111, ptr %t817
  %r818 = load i64, ptr %t817
  %r819 = call i64 @rt_err(i64 %r818)
  store i64 %r819, ptr %t820
  store i64 102, ptr %t821
  %r822 = load i64, ptr %t821
  %r823 = call i64 @rt_err(i64 %r822)
  store i64 %r823, ptr %t824
  store i64 32, ptr %t825
  %r826 = load i64, ptr %t825
  %r827 = call i64 @rt_err(i64 %r826)
  store i64 %r827, ptr %t828
  store i64 98, ptr %t829
  %r830 = load i64, ptr %t829
  %r831 = call i64 @rt_err(i64 %r830)
  store i64 %r831, ptr %t832
  store i64 111, ptr %t833
  %r834 = load i64, ptr %t833
  %r835 = call i64 @rt_err(i64 %r834)
  store i64 %r835, ptr %t836
  store i64 117, ptr %t837
  %r838 = load i64, ptr %t837
  %r839 = call i64 @rt_err(i64 %r838)
  store i64 %r839, ptr %t840
  store i64 110, ptr %t841
  %r842 = load i64, ptr %t841
  %r843 = call i64 @rt_err(i64 %r842)
  store i64 %r843, ptr %t844
  store i64 100, ptr %t845
  %r846 = load i64, ptr %t845
  %r847 = call i64 @rt_err(i64 %r846)
  store i64 %r847, ptr %t848
  store i64 115, ptr %t849
  %r850 = load i64, ptr %t849
  %r851 = call i64 @rt_err(i64 %r850)
  store i64 %r851, ptr %t852
  store i64 58, ptr %t853
  %r854 = load i64, ptr %t853
  %r855 = call i64 @rt_err(i64 %r854)
  store i64 %r855, ptr %t856
  store i64 32, ptr %t857
  %r858 = load i64, ptr %t857
  %r859 = call i64 @rt_err(i64 %r858)
  store i64 %r859, ptr %t860
  store i64 116, ptr %t861
  %r862 = load i64, ptr %t861
  %r863 = call i64 @rt_err(i64 %r862)
  store i64 %r863, ptr %t864
  store i64 104, ptr %t865
  %r866 = load i64, ptr %t865
  %r867 = call i64 @rt_err(i64 %r866)
  store i64 %r867, ptr %t868
  store i64 101, ptr %t869
  %r870 = load i64, ptr %t869
  %r871 = call i64 @rt_err(i64 %r870)
  store i64 %r871, ptr %t872
  store i64 32, ptr %t873
  %r874 = load i64, ptr %t873
  %r875 = call i64 @rt_err(i64 %r874)
  store i64 %r875, ptr %t876
  store i64 108, ptr %t877
  %r878 = load i64, ptr %t877
  %r879 = call i64 @rt_err(i64 %r878)
  store i64 %r879, ptr %t880
  store i64 101, ptr %t881
  %r882 = load i64, ptr %t881
  %r883 = call i64 @rt_err(i64 %r882)
  store i64 %r883, ptr %t884
  store i64 110, ptr %t885
  %r886 = load i64, ptr %t885
  %r887 = call i64 @rt_err(i64 %r886)
  store i64 %r887, ptr %t888
  store i64 103, ptr %t889
  %r890 = load i64, ptr %t889
  %r891 = call i64 @rt_err(i64 %r890)
  store i64 %r891, ptr %t892
  store i64 116, ptr %t893
  %r894 = load i64, ptr %t893
  %r895 = call i64 @rt_err(i64 %r894)
  store i64 %r895, ptr %t896
  store i64 104, ptr %t897
  %r898 = load i64, ptr %t897
  %r899 = call i64 @rt_err(i64 %r898)
  store i64 %r899, ptr %t900
  store i64 32, ptr %t901
  %r902 = load i64, ptr %t901
  %r903 = call i64 @rt_err(i64 %r902)
  store i64 %r903, ptr %t904
  store i64 105, ptr %t905
  %r906 = load i64, ptr %t905
  %r907 = call i64 @rt_err(i64 %r906)
  store i64 %r907, ptr %t908
  store i64 115, ptr %t909
  %r910 = load i64, ptr %t909
  %r911 = call i64 @rt_err(i64 %r910)
  store i64 %r911, ptr %t912
  store i64 32, ptr %t913
  %r914 = load i64, ptr %t913
  %r915 = call i64 @rt_err(i64 %r914)
  store i64 %r915, ptr %t916
  ret i64 0
}
define i64 @rt_m_vec_index() {
entry:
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
  %t989 = alloca i64
  %t992 = alloca i64
  %t993 = alloca i64
  %t996 = alloca i64
  %t997 = alloca i64
  %t1000 = alloca i64
  %t1001 = alloca i64
  %t1004 = alloca i64
  store i64 118, ptr %t917
  %r918 = load i64, ptr %t917
  %r919 = call i64 @rt_err(i64 %r918)
  store i64 %r919, ptr %t920
  store i64 101, ptr %t921
  %r922 = load i64, ptr %t921
  %r923 = call i64 @rt_err(i64 %r922)
  store i64 %r923, ptr %t924
  store i64 99, ptr %t925
  %r926 = load i64, ptr %t925
  %r927 = call i64 @rt_err(i64 %r926)
  store i64 %r927, ptr %t928
  store i64 32, ptr %t929
  %r930 = load i64, ptr %t929
  %r931 = call i64 @rt_err(i64 %r930)
  store i64 %r931, ptr %t932
  store i64 105, ptr %t933
  %r934 = load i64, ptr %t933
  %r935 = call i64 @rt_err(i64 %r934)
  store i64 %r935, ptr %t936
  store i64 110, ptr %t937
  %r938 = load i64, ptr %t937
  %r939 = call i64 @rt_err(i64 %r938)
  store i64 %r939, ptr %t940
  store i64 100, ptr %t941
  %r942 = load i64, ptr %t941
  %r943 = call i64 @rt_err(i64 %r942)
  store i64 %r943, ptr %t944
  store i64 101, ptr %t945
  %r946 = load i64, ptr %t945
  %r947 = call i64 @rt_err(i64 %r946)
  store i64 %r947, ptr %t948
  store i64 120, ptr %t949
  %r950 = load i64, ptr %t949
  %r951 = call i64 @rt_err(i64 %r950)
  store i64 %r951, ptr %t952
  store i64 32, ptr %t953
  %r954 = load i64, ptr %t953
  %r955 = call i64 @rt_err(i64 %r954)
  store i64 %r955, ptr %t956
  store i64 111, ptr %t957
  %r958 = load i64, ptr %t957
  %r959 = call i64 @rt_err(i64 %r958)
  store i64 %r959, ptr %t960
  store i64 117, ptr %t961
  %r962 = load i64, ptr %t961
  %r963 = call i64 @rt_err(i64 %r962)
  store i64 %r963, ptr %t964
  store i64 116, ptr %t965
  %r966 = load i64, ptr %t965
  %r967 = call i64 @rt_err(i64 %r966)
  store i64 %r967, ptr %t968
  store i64 32, ptr %t969
  %r970 = load i64, ptr %t969
  %r971 = call i64 @rt_err(i64 %r970)
  store i64 %r971, ptr %t972
  store i64 111, ptr %t973
  %r974 = load i64, ptr %t973
  %r975 = call i64 @rt_err(i64 %r974)
  store i64 %r975, ptr %t976
  store i64 102, ptr %t977
  %r978 = load i64, ptr %t977
  %r979 = call i64 @rt_err(i64 %r978)
  store i64 %r979, ptr %t980
  store i64 32, ptr %t981
  %r982 = load i64, ptr %t981
  %r983 = call i64 @rt_err(i64 %r982)
  store i64 %r983, ptr %t984
  store i64 114, ptr %t985
  %r986 = load i64, ptr %t985
  %r987 = call i64 @rt_err(i64 %r986)
  store i64 %r987, ptr %t988
  store i64 97, ptr %t989
  %r990 = load i64, ptr %t989
  %r991 = call i64 @rt_err(i64 %r990)
  store i64 %r991, ptr %t992
  store i64 110, ptr %t993
  %r994 = load i64, ptr %t993
  %r995 = call i64 @rt_err(i64 %r994)
  store i64 %r995, ptr %t996
  store i64 103, ptr %t997
  %r998 = load i64, ptr %t997
  %r999 = call i64 @rt_err(i64 %r998)
  store i64 %r999, ptr %t1000
  store i64 101, ptr %t1001
  %r1002 = load i64, ptr %t1001
  %r1003 = call i64 @rt_err(i64 %r1002)
  store i64 %r1003, ptr %t1004
  ret i64 0
}
define i64 @rt_m_pop() {
entry:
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
  %t1077 = alloca i64
  %t1080 = alloca i64
  %t1081 = alloca i64
  %t1084 = alloca i64
  %t1085 = alloca i64
  %t1088 = alloca i64
  store i64 112, ptr %t1005
  %r1006 = load i64, ptr %t1005
  %r1007 = call i64 @rt_err(i64 %r1006)
  store i64 %r1007, ptr %t1008
  store i64 111, ptr %t1009
  %r1010 = load i64, ptr %t1009
  %r1011 = call i64 @rt_err(i64 %r1010)
  store i64 %r1011, ptr %t1012
  store i64 112, ptr %t1013
  %r1014 = load i64, ptr %t1013
  %r1015 = call i64 @rt_err(i64 %r1014)
  store i64 %r1015, ptr %t1016
  store i64 32, ptr %t1017
  %r1018 = load i64, ptr %t1017
  %r1019 = call i64 @rt_err(i64 %r1018)
  store i64 %r1019, ptr %t1020
  store i64 102, ptr %t1021
  %r1022 = load i64, ptr %t1021
  %r1023 = call i64 @rt_err(i64 %r1022)
  store i64 %r1023, ptr %t1024
  store i64 114, ptr %t1025
  %r1026 = load i64, ptr %t1025
  %r1027 = call i64 @rt_err(i64 %r1026)
  store i64 %r1027, ptr %t1028
  store i64 111, ptr %t1029
  %r1030 = load i64, ptr %t1029
  %r1031 = call i64 @rt_err(i64 %r1030)
  store i64 %r1031, ptr %t1032
  store i64 109, ptr %t1033
  %r1034 = load i64, ptr %t1033
  %r1035 = call i64 @rt_err(i64 %r1034)
  store i64 %r1035, ptr %t1036
  store i64 32, ptr %t1037
  %r1038 = load i64, ptr %t1037
  %r1039 = call i64 @rt_err(i64 %r1038)
  store i64 %r1039, ptr %t1040
  store i64 101, ptr %t1041
  %r1042 = load i64, ptr %t1041
  %r1043 = call i64 @rt_err(i64 %r1042)
  store i64 %r1043, ptr %t1044
  store i64 109, ptr %t1045
  %r1046 = load i64, ptr %t1045
  %r1047 = call i64 @rt_err(i64 %r1046)
  store i64 %r1047, ptr %t1048
  store i64 112, ptr %t1049
  %r1050 = load i64, ptr %t1049
  %r1051 = call i64 @rt_err(i64 %r1050)
  store i64 %r1051, ptr %t1052
  store i64 116, ptr %t1053
  %r1054 = load i64, ptr %t1053
  %r1055 = call i64 @rt_err(i64 %r1054)
  store i64 %r1055, ptr %t1056
  store i64 121, ptr %t1057
  %r1058 = load i64, ptr %t1057
  %r1059 = call i64 @rt_err(i64 %r1058)
  store i64 %r1059, ptr %t1060
  store i64 32, ptr %t1061
  %r1062 = load i64, ptr %t1061
  %r1063 = call i64 @rt_err(i64 %r1062)
  store i64 %r1063, ptr %t1064
  store i64 118, ptr %t1065
  %r1066 = load i64, ptr %t1065
  %r1067 = call i64 @rt_err(i64 %r1066)
  store i64 %r1067, ptr %t1068
  store i64 101, ptr %t1069
  %r1070 = load i64, ptr %t1069
  %r1071 = call i64 @rt_err(i64 %r1070)
  store i64 %r1071, ptr %t1072
  store i64 99, ptr %t1073
  %r1074 = load i64, ptr %t1073
  %r1075 = call i64 @rt_err(i64 %r1074)
  store i64 %r1075, ptr %t1076
  store i64 116, ptr %t1077
  %r1078 = load i64, ptr %t1077
  %r1079 = call i64 @rt_err(i64 %r1078)
  store i64 %r1079, ptr %t1080
  store i64 111, ptr %t1081
  %r1082 = load i64, ptr %t1081
  %r1083 = call i64 @rt_err(i64 %r1082)
  store i64 %r1083, ptr %t1084
  store i64 114, ptr %t1085
  %r1086 = load i64, ptr %t1085
  %r1087 = call i64 @rt_err(i64 %r1086)
  store i64 %r1087, ptr %t1088
  ret i64 0
}
define i64 @rt_m_slice() {
entry:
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
  store i64 115, ptr %t1089
  %r1090 = load i64, ptr %t1089
  %r1091 = call i64 @rt_err(i64 %r1090)
  store i64 %r1091, ptr %t1092
  store i64 108, ptr %t1093
  %r1094 = load i64, ptr %t1093
  %r1095 = call i64 @rt_err(i64 %r1094)
  store i64 %r1095, ptr %t1096
  store i64 105, ptr %t1097
  %r1098 = load i64, ptr %t1097
  %r1099 = call i64 @rt_err(i64 %r1098)
  store i64 %r1099, ptr %t1100
  store i64 99, ptr %t1101
  %r1102 = load i64, ptr %t1101
  %r1103 = call i64 @rt_err(i64 %r1102)
  store i64 %r1103, ptr %t1104
  store i64 101, ptr %t1105
  %r1106 = load i64, ptr %t1105
  %r1107 = call i64 @rt_err(i64 %r1106)
  store i64 %r1107, ptr %t1108
  store i64 32, ptr %t1109
  %r1110 = load i64, ptr %t1109
  %r1111 = call i64 @rt_err(i64 %r1110)
  store i64 %r1111, ptr %t1112
  store i64 111, ptr %t1113
  %r1114 = load i64, ptr %t1113
  %r1115 = call i64 @rt_err(i64 %r1114)
  store i64 %r1115, ptr %t1116
  store i64 117, ptr %t1117
  %r1118 = load i64, ptr %t1117
  %r1119 = call i64 @rt_err(i64 %r1118)
  store i64 %r1119, ptr %t1120
  store i64 116, ptr %t1121
  %r1122 = load i64, ptr %t1121
  %r1123 = call i64 @rt_err(i64 %r1122)
  store i64 %r1123, ptr %t1124
  store i64 32, ptr %t1125
  %r1126 = load i64, ptr %t1125
  %r1127 = call i64 @rt_err(i64 %r1126)
  store i64 %r1127, ptr %t1128
  store i64 111, ptr %t1129
  %r1130 = load i64, ptr %t1129
  %r1131 = call i64 @rt_err(i64 %r1130)
  store i64 %r1131, ptr %t1132
  store i64 102, ptr %t1133
  %r1134 = load i64, ptr %t1133
  %r1135 = call i64 @rt_err(i64 %r1134)
  store i64 %r1135, ptr %t1136
  store i64 32, ptr %t1137
  %r1138 = load i64, ptr %t1137
  %r1139 = call i64 @rt_err(i64 %r1138)
  store i64 %r1139, ptr %t1140
  store i64 114, ptr %t1141
  %r1142 = load i64, ptr %t1141
  %r1143 = call i64 @rt_err(i64 %r1142)
  store i64 %r1143, ptr %t1144
  store i64 97, ptr %t1145
  %r1146 = load i64, ptr %t1145
  %r1147 = call i64 @rt_err(i64 %r1146)
  store i64 %r1147, ptr %t1148
  store i64 110, ptr %t1149
  %r1150 = load i64, ptr %t1149
  %r1151 = call i64 @rt_err(i64 %r1150)
  store i64 %r1151, ptr %t1152
  store i64 103, ptr %t1153
  %r1154 = load i64, ptr %t1153
  %r1155 = call i64 @rt_err(i64 %r1154)
  store i64 %r1155, ptr %t1156
  store i64 101, ptr %t1157
  %r1158 = load i64, ptr %t1157
  %r1159 = call i64 @rt_err(i64 %r1158)
  store i64 %r1159, ptr %t1160
  ret i64 0
}
define i64 @rt_m_utf8() {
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
  %t1237 = alloca i64
  %t1240 = alloca i64
  %t1241 = alloca i64
  %t1244 = alloca i64
  %t1245 = alloca i64
  %t1248 = alloca i64
  store i64 105, ptr %t1161
  %r1162 = load i64, ptr %t1161
  %r1163 = call i64 @rt_err(i64 %r1162)
  store i64 %r1163, ptr %t1164
  store i64 110, ptr %t1165
  %r1166 = load i64, ptr %t1165
  %r1167 = call i64 @rt_err(i64 %r1166)
  store i64 %r1167, ptr %t1168
  store i64 118, ptr %t1169
  %r1170 = load i64, ptr %t1169
  %r1171 = call i64 @rt_err(i64 %r1170)
  store i64 %r1171, ptr %t1172
  store i64 97, ptr %t1173
  %r1174 = load i64, ptr %t1173
  %r1175 = call i64 @rt_err(i64 %r1174)
  store i64 %r1175, ptr %t1176
  store i64 108, ptr %t1177
  %r1178 = load i64, ptr %t1177
  %r1179 = call i64 @rt_err(i64 %r1178)
  store i64 %r1179, ptr %t1180
  store i64 105, ptr %t1181
  %r1182 = load i64, ptr %t1181
  %r1183 = call i64 @rt_err(i64 %r1182)
  store i64 %r1183, ptr %t1184
  store i64 100, ptr %t1185
  %r1186 = load i64, ptr %t1185
  %r1187 = call i64 @rt_err(i64 %r1186)
  store i64 %r1187, ptr %t1188
  store i64 32, ptr %t1189
  %r1190 = load i64, ptr %t1189
  %r1191 = call i64 @rt_err(i64 %r1190)
  store i64 %r1191, ptr %t1192
  store i64 85, ptr %t1193
  %r1194 = load i64, ptr %t1193
  %r1195 = call i64 @rt_err(i64 %r1194)
  store i64 %r1195, ptr %t1196
  store i64 84, ptr %t1197
  %r1198 = load i64, ptr %t1197
  %r1199 = call i64 @rt_err(i64 %r1198)
  store i64 %r1199, ptr %t1200
  store i64 70, ptr %t1201
  %r1202 = load i64, ptr %t1201
  %r1203 = call i64 @rt_err(i64 %r1202)
  store i64 %r1203, ptr %t1204
  store i64 45, ptr %t1205
  %r1206 = load i64, ptr %t1205
  %r1207 = call i64 @rt_err(i64 %r1206)
  store i64 %r1207, ptr %t1208
  store i64 56, ptr %t1209
  %r1210 = load i64, ptr %t1209
  %r1211 = call i64 @rt_err(i64 %r1210)
  store i64 %r1211, ptr %t1212
  store i64 32, ptr %t1213
  %r1214 = load i64, ptr %t1213
  %r1215 = call i64 @rt_err(i64 %r1214)
  store i64 %r1215, ptr %t1216
  store i64 98, ptr %t1217
  %r1218 = load i64, ptr %t1217
  %r1219 = call i64 @rt_err(i64 %r1218)
  store i64 %r1219, ptr %t1220
  store i64 111, ptr %t1221
  %r1222 = load i64, ptr %t1221
  %r1223 = call i64 @rt_err(i64 %r1222)
  store i64 %r1223, ptr %t1224
  store i64 117, ptr %t1225
  %r1226 = load i64, ptr %t1225
  %r1227 = call i64 @rt_err(i64 %r1226)
  store i64 %r1227, ptr %t1228
  store i64 110, ptr %t1229
  %r1230 = load i64, ptr %t1229
  %r1231 = call i64 @rt_err(i64 %r1230)
  store i64 %r1231, ptr %t1232
  store i64 100, ptr %t1233
  %r1234 = load i64, ptr %t1233
  %r1235 = call i64 @rt_err(i64 %r1234)
  store i64 %r1235, ptr %t1236
  store i64 97, ptr %t1237
  %r1238 = load i64, ptr %t1237
  %r1239 = call i64 @rt_err(i64 %r1238)
  store i64 %r1239, ptr %t1240
  store i64 114, ptr %t1241
  %r1242 = load i64, ptr %t1241
  %r1243 = call i64 @rt_err(i64 %r1242)
  store i64 %r1243, ptr %t1244
  store i64 121, ptr %t1245
  %r1246 = load i64, ptr %t1245
  %r1247 = call i64 @rt_err(i64 %r1246)
  store i64 %r1247, ptr %t1248
  ret i64 0
}
define i64 @rt_m_prefix() {
entry:
  %t1249 = alloca i64
  %t1252 = alloca i64
  %t1253 = alloca i64
  %t1256 = alloca i64
  %t1257 = alloca i64
  %t1260 = alloca i64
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
  store i64 116, ptr %t1249
  %r1250 = load i64, ptr %t1249
  %r1251 = call i64 @rt_err(i64 %r1250)
  store i64 %r1251, ptr %t1252
  store i64 114, ptr %t1253
  %r1254 = load i64, ptr %t1253
  %r1255 = call i64 @rt_err(i64 %r1254)
  store i64 %r1255, ptr %t1256
  store i64 97, ptr %t1257
  %r1258 = load i64, ptr %t1257
  %r1259 = call i64 @rt_err(i64 %r1258)
  store i64 %r1259, ptr %t1260
  store i64 105, ptr %t1261
  %r1262 = load i64, ptr %t1261
  %r1263 = call i64 @rt_err(i64 %r1262)
  store i64 %r1263, ptr %t1264
  store i64 110, ptr %t1265
  %r1266 = load i64, ptr %t1265
  %r1267 = call i64 @rt_err(i64 %r1266)
  store i64 %r1267, ptr %t1268
  store i64 58, ptr %t1269
  %r1270 = load i64, ptr %t1269
  %r1271 = call i64 @rt_err(i64 %r1270)
  store i64 %r1271, ptr %t1272
  store i64 32, ptr %t1273
  %r1274 = load i64, ptr %t1273
  %r1275 = call i64 @rt_err(i64 %r1274)
  store i64 %r1275, ptr %t1276
  store i64 112, ptr %t1277
  %r1278 = load i64, ptr %t1277
  %r1279 = call i64 @rt_err(i64 %r1278)
  store i64 %r1279, ptr %t1280
  store i64 97, ptr %t1281
  %r1282 = load i64, ptr %t1281
  %r1283 = call i64 @rt_err(i64 %r1282)
  store i64 %r1283, ptr %t1284
  store i64 110, ptr %t1285
  %r1286 = load i64, ptr %t1285
  %r1287 = call i64 @rt_err(i64 %r1286)
  store i64 %r1287, ptr %t1288
  store i64 105, ptr %t1289
  %r1290 = load i64, ptr %t1289
  %r1291 = call i64 @rt_err(i64 %r1290)
  store i64 %r1291, ptr %t1292
  store i64 99, ptr %t1293
  %r1294 = load i64, ptr %t1293
  %r1295 = call i64 @rt_err(i64 %r1294)
  store i64 %r1295, ptr %t1296
  store i64 58, ptr %t1297
  %r1298 = load i64, ptr %t1297
  %r1299 = call i64 @rt_err(i64 %r1298)
  store i64 %r1299, ptr %t1300
  store i64 32, ptr %t1301
  %r1302 = load i64, ptr %t1301
  %r1303 = call i64 @rt_err(i64 %r1302)
  store i64 %r1303, ptr %t1304
  ret i64 0
}
define i64 @rt_m_stats_a() {
entry:
  %t1305 = alloca i64
  %t1308 = alloca i64
  %t1309 = alloca i64
  %t1312 = alloca i64
  %t1313 = alloca i64
  %t1316 = alloca i64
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
  store i64 116, ptr %t1305
  %r1306 = load i64, ptr %t1305
  %r1307 = call i64 @rt_err(i64 %r1306)
  store i64 %r1307, ptr %t1308
  store i64 114, ptr %t1309
  %r1310 = load i64, ptr %t1309
  %r1311 = call i64 @rt_err(i64 %r1310)
  store i64 %r1311, ptr %t1312
  store i64 97, ptr %t1313
  %r1314 = load i64, ptr %t1313
  %r1315 = call i64 @rt_err(i64 %r1314)
  store i64 %r1315, ptr %t1316
  store i64 105, ptr %t1317
  %r1318 = load i64, ptr %t1317
  %r1319 = call i64 @rt_err(i64 %r1318)
  store i64 %r1319, ptr %t1320
  store i64 110, ptr %t1321
  %r1322 = load i64, ptr %t1321
  %r1323 = call i64 @rt_err(i64 %r1322)
  store i64 %r1323, ptr %t1324
  store i64 45, ptr %t1325
  %r1326 = load i64, ptr %t1325
  %r1327 = call i64 @rt_err(i64 %r1326)
  store i64 %r1327, ptr %t1328
  store i64 115, ptr %t1329
  %r1330 = load i64, ptr %t1329
  %r1331 = call i64 @rt_err(i64 %r1330)
  store i64 %r1331, ptr %t1332
  store i64 116, ptr %t1333
  %r1334 = load i64, ptr %t1333
  %r1335 = call i64 @rt_err(i64 %r1334)
  store i64 %r1335, ptr %t1336
  store i64 97, ptr %t1337
  %r1338 = load i64, ptr %t1337
  %r1339 = call i64 @rt_err(i64 %r1338)
  store i64 %r1339, ptr %t1340
  store i64 116, ptr %t1341
  %r1342 = load i64, ptr %t1341
  %r1343 = call i64 @rt_err(i64 %r1342)
  store i64 %r1343, ptr %t1344
  store i64 115, ptr %t1345
  %r1346 = load i64, ptr %t1345
  %r1347 = call i64 @rt_err(i64 %r1346)
  store i64 %r1347, ptr %t1348
  store i64 58, ptr %t1349
  %r1350 = load i64, ptr %t1349
  %r1351 = call i64 @rt_err(i64 %r1350)
  store i64 %r1351, ptr %t1352
  store i64 32, ptr %t1353
  %r1354 = load i64, ptr %t1353
  %r1355 = call i64 @rt_err(i64 %r1354)
  store i64 %r1355, ptr %t1356
  store i64 108, ptr %t1357
  %r1358 = load i64, ptr %t1357
  %r1359 = call i64 @rt_err(i64 %r1358)
  store i64 %r1359, ptr %t1360
  store i64 105, ptr %t1361
  %r1362 = load i64, ptr %t1361
  %r1363 = call i64 @rt_err(i64 %r1362)
  store i64 %r1363, ptr %t1364
  store i64 118, ptr %t1365
  %r1366 = load i64, ptr %t1365
  %r1367 = call i64 @rt_err(i64 %r1366)
  store i64 %r1367, ptr %t1368
  store i64 101, ptr %t1369
  %r1370 = load i64, ptr %t1369
  %r1371 = call i64 @rt_err(i64 %r1370)
  store i64 %r1371, ptr %t1372
  store i64 32, ptr %t1373
  %r1374 = load i64, ptr %t1373
  %r1375 = call i64 @rt_err(i64 %r1374)
  store i64 %r1375, ptr %t1376
  store i64 115, ptr %t1377
  %r1378 = load i64, ptr %t1377
  %r1379 = call i64 @rt_err(i64 %r1378)
  store i64 %r1379, ptr %t1380
  store i64 116, ptr %t1381
  %r1382 = load i64, ptr %t1381
  %r1383 = call i64 @rt_err(i64 %r1382)
  store i64 %r1383, ptr %t1384
  store i64 114, ptr %t1385
  %r1386 = load i64, ptr %t1385
  %r1387 = call i64 @rt_err(i64 %r1386)
  store i64 %r1387, ptr %t1388
  store i64 105, ptr %t1389
  %r1390 = load i64, ptr %t1389
  %r1391 = call i64 @rt_err(i64 %r1390)
  store i64 %r1391, ptr %t1392
  store i64 110, ptr %t1393
  %r1394 = load i64, ptr %t1393
  %r1395 = call i64 @rt_err(i64 %r1394)
  store i64 %r1395, ptr %t1396
  store i64 103, ptr %t1397
  %r1398 = load i64, ptr %t1397
  %r1399 = call i64 @rt_err(i64 %r1398)
  store i64 %r1399, ptr %t1400
  store i64 115, ptr %t1401
  %r1402 = load i64, ptr %t1401
  %r1403 = call i64 @rt_err(i64 %r1402)
  store i64 %r1403, ptr %t1404
  store i64 61, ptr %t1405
  %r1406 = load i64, ptr %t1405
  %r1407 = call i64 @rt_err(i64 %r1406)
  store i64 %r1407, ptr %t1408
  ret i64 0
}
define i64 @rt_m_stats_b() {
entry:
  %t1409 = alloca i64
  %t1412 = alloca i64
  %t1413 = alloca i64
  %t1416 = alloca i64
  %t1417 = alloca i64
  %t1420 = alloca i64
  %t1421 = alloca i64
  %t1424 = alloca i64
  %t1425 = alloca i64
  %t1428 = alloca i64
  %t1429 = alloca i64
  %t1432 = alloca i64
  store i64 32, ptr %t1409
  %r1410 = load i64, ptr %t1409
  %r1411 = call i64 @rt_err(i64 %r1410)
  store i64 %r1411, ptr %t1412
  store i64 118, ptr %t1413
  %r1414 = load i64, ptr %t1413
  %r1415 = call i64 @rt_err(i64 %r1414)
  store i64 %r1415, ptr %t1416
  store i64 101, ptr %t1417
  %r1418 = load i64, ptr %t1417
  %r1419 = call i64 @rt_err(i64 %r1418)
  store i64 %r1419, ptr %t1420
  store i64 99, ptr %t1421
  %r1422 = load i64, ptr %t1421
  %r1423 = call i64 @rt_err(i64 %r1422)
  store i64 %r1423, ptr %t1424
  store i64 115, ptr %t1425
  %r1426 = load i64, ptr %t1425
  %r1427 = call i64 @rt_err(i64 %r1426)
  store i64 %r1427, ptr %t1428
  store i64 61, ptr %t1429
  %r1430 = load i64, ptr %t1429
  %r1431 = call i64 @rt_err(i64 %r1430)
  store i64 %r1431, ptr %t1432
  ret i64 0
}
define i64 @rt_m_stats_c() {
entry:
  %t1433 = alloca i64
  %t1436 = alloca i64
  %t1437 = alloca i64
  %t1440 = alloca i64
  %t1441 = alloca i64
  %t1444 = alloca i64
  %t1445 = alloca i64
  %t1448 = alloca i64
  %t1449 = alloca i64
  %t1452 = alloca i64
  %t1453 = alloca i64
  %t1456 = alloca i64
  %t1457 = alloca i64
  %t1460 = alloca i64
  store i64 32, ptr %t1433
  %r1434 = load i64, ptr %t1433
  %r1435 = call i64 @rt_err(i64 %r1434)
  store i64 %r1435, ptr %t1436
  store i64 98, ptr %t1437
  %r1438 = load i64, ptr %t1437
  %r1439 = call i64 @rt_err(i64 %r1438)
  store i64 %r1439, ptr %t1440
  store i64 111, ptr %t1441
  %r1442 = load i64, ptr %t1441
  %r1443 = call i64 @rt_err(i64 %r1442)
  store i64 %r1443, ptr %t1444
  store i64 120, ptr %t1445
  %r1446 = load i64, ptr %t1445
  %r1447 = call i64 @rt_err(i64 %r1446)
  store i64 %r1447, ptr %t1448
  store i64 101, ptr %t1449
  %r1450 = load i64, ptr %t1449
  %r1451 = call i64 @rt_err(i64 %r1450)
  store i64 %r1451, ptr %t1452
  store i64 115, ptr %t1453
  %r1454 = load i64, ptr %t1453
  %r1455 = call i64 @rt_err(i64 %r1454)
  store i64 %r1455, ptr %t1456
  store i64 61, ptr %t1457
  %r1458 = load i64, ptr %t1457
  %r1459 = call i64 @rt_err(i64 %r1458)
  store i64 %r1459, ptr %t1460
  ret i64 0
}
define i64 @rt_m_stats_d() {
entry:
  %t1461 = alloca i64
  %t1464 = alloca i64
  %t1465 = alloca i64
  %t1468 = alloca i64
  %t1469 = alloca i64
  %t1472 = alloca i64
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
  store i64 32, ptr %t1461
  %r1462 = load i64, ptr %t1461
  %r1463 = call i64 @rt_err(i64 %r1462)
  store i64 %r1463, ptr %t1464
  store i64 104, ptr %t1465
  %r1466 = load i64, ptr %t1465
  %r1467 = call i64 @rt_err(i64 %r1466)
  store i64 %r1467, ptr %t1468
  store i64 105, ptr %t1469
  %r1470 = load i64, ptr %t1469
  %r1471 = call i64 @rt_err(i64 %r1470)
  store i64 %r1471, ptr %t1472
  store i64 103, ptr %t1473
  %r1474 = load i64, ptr %t1473
  %r1475 = call i64 @rt_err(i64 %r1474)
  store i64 %r1475, ptr %t1476
  store i64 104, ptr %t1477
  %r1478 = load i64, ptr %t1477
  %r1479 = call i64 @rt_err(i64 %r1478)
  store i64 %r1479, ptr %t1480
  store i64 32, ptr %t1481
  %r1482 = load i64, ptr %t1481
  %r1483 = call i64 @rt_err(i64 %r1482)
  store i64 %r1483, ptr %t1484
  store i64 115, ptr %t1485
  %r1486 = load i64, ptr %t1485
  %r1487 = call i64 @rt_err(i64 %r1486)
  store i64 %r1487, ptr %t1488
  store i64 116, ptr %t1489
  %r1490 = load i64, ptr %t1489
  %r1491 = call i64 @rt_err(i64 %r1490)
  store i64 %r1491, ptr %t1492
  store i64 114, ptr %t1493
  %r1494 = load i64, ptr %t1493
  %r1495 = call i64 @rt_err(i64 %r1494)
  store i64 %r1495, ptr %t1496
  store i64 105, ptr %t1497
  %r1498 = load i64, ptr %t1497
  %r1499 = call i64 @rt_err(i64 %r1498)
  store i64 %r1499, ptr %t1500
  store i64 110, ptr %t1501
  %r1502 = load i64, ptr %t1501
  %r1503 = call i64 @rt_err(i64 %r1502)
  store i64 %r1503, ptr %t1504
  store i64 103, ptr %t1505
  %r1506 = load i64, ptr %t1505
  %r1507 = call i64 @rt_err(i64 %r1506)
  store i64 %r1507, ptr %t1508
  store i64 115, ptr %t1509
  %r1510 = load i64, ptr %t1509
  %r1511 = call i64 @rt_err(i64 %r1510)
  store i64 %r1511, ptr %t1512
  store i64 61, ptr %t1513
  %r1514 = load i64, ptr %t1513
  %r1515 = call i64 @rt_err(i64 %r1514)
  store i64 %r1515, ptr %t1516
  ret i64 0
}
define i64 @rt_err_cstr(i64 %a39) {
entry:
  %t1517 = alloca i64
  %t1519 = alloca i64
  %t1521 = alloca i64
  %t1525 = alloca i64
  %t1528 = alloca i64
  %t1530 = alloca i64
  %t1532 = alloca i64
  %t1533 = alloca i64
  %t1538 = alloca i64
  %t1541 = alloca i64
  %t1547 = alloca i64
  %t1550 = alloca i64
  %t1551 = alloca i64
  %t1555 = alloca i64
  store i64 %a39, ptr %t1517
  %r1518 = load i64, ptr %t1517
  store i64 %r1518, ptr %t1519
  %r1520 = load i64, ptr %t1519
  store i64 %r1520, ptr %t1521
  br label %L1522
L1522:
  %r1524 = load i64, ptr %t1521
  store i64 %r1524, ptr %t1525
  %r1526 = load i64, ptr %t1525
  %r1527 = call i64 @rt_peek8(i64 %r1526)
  store i64 %r1527, ptr %t1528
  %r1529 = load i64, ptr %t1528
  store i64 %r1529, ptr %t1530
  %r1531 = load i64, ptr %t1530
  store i64 %r1531, ptr %t1532
  store i64 0, ptr %t1533
  %r1534 = load i64, ptr %t1532
  %r1535 = load i64, ptr %t1533
  %r1536 = icmp eq i64 %r1534, %r1535
  %r1537 = zext i1 %r1536 to i64
  store i64 %r1537, ptr %t1538
  %r1539 = load i64, ptr %t1538
  %r1540 = icmp ne i64 %r1539, 0
  store i64 zeroinitializer, ptr %t1541
  br i1 %r1540, label %L1542, label %L1544
L1542:
  br label %L1523
L1545:
  store i64 0, ptr %t1541
  br label %L1544
L1544:
  %r1546 = load i64, ptr %t1530
  store i64 %r1546, ptr %t1547
  %r1548 = load i64, ptr %t1547
  %r1549 = call i64 @rt_err(i64 %r1548)
  store i64 %r1549, ptr %t1550
  store i64 1, ptr %t1551
  %r1552 = load i64, ptr %t1521
  %r1553 = load i64, ptr %t1551
  %r1554 = call i64 @rt_wadd(i64 %r1552, i64 %r1553, i64 7)
  store i64 %r1554, ptr %t1555
  %r1556 = load i64, ptr %t1555
  store i64 %r1556, ptr %t1521
  br label %L1522
L1523:
  ret i64 0
}
define i64 @rt_err_int(i64 %a40) {
entry:
  %t1557 = alloca i64
  %t1559 = alloca i64
  %t1560 = alloca i64
  %t1565 = alloca i64
  %t1572 = alloca i64
  %t1575 = alloca i64
  %t1577 = alloca i64
  %t1578 = alloca i64
  %t1583 = alloca i64
  %t1591 = alloca i64
  %t1592 = alloca i64
  %t1596 = alloca i64
  %t1599 = alloca i64
  %t1586 = alloca i64
  %t1600 = alloca i64
  %t1602 = alloca i64
  %t1603 = alloca i64
  %t1607 = alloca i64
  %t1611 = alloca i64
  %t1614 = alloca i64
  %t1568 = alloca i64
  %t1617 = alloca i64
  %t1618 = alloca i64
  %t1623 = alloca i64
  %t1631 = alloca i64
  %t1632 = alloca i64
  %t1636 = alloca i64
  %t1639 = alloca i64
  %t1626 = alloca i64
  %t1640 = alloca i64
  %t1642 = alloca i64
  %t1643 = alloca i64
  %t1647 = alloca i64
  %t1651 = alloca i64
  %t1654 = alloca i64
  store i64 %a40, ptr %t1557
  %r1558 = load i64, ptr %t1557
  store i64 %r1558, ptr %t1559
  store i64 0, ptr %t1560
  %r1561 = load i64, ptr %t1559
  %r1562 = load i64, ptr %t1560
  %r1563 = icmp slt i64 %r1561, %r1562
  %r1564 = zext i1 %r1563 to i64
  store i64 %r1564, ptr %t1565
  %r1566 = load i64, ptr %t1565
  %r1567 = icmp ne i64 %r1566, 0
  store i64 zeroinitializer, ptr %t1568
  br i1 %r1567, label %L1569, label %L1571
L1569:
  store i64 45, ptr %t1572
  %r1573 = load i64, ptr %t1572
  %r1574 = call i64 @rt_err(i64 %r1573)
  store i64 %r1574, ptr %t1575
  %r1576 = load i64, ptr %t1557
  store i64 %r1576, ptr %t1577
  store i64 -10, ptr %t1578
  %r1579 = load i64, ptr %t1577
  %r1580 = load i64, ptr %t1578
  %r1581 = icmp sle i64 %r1579, %r1580
  %r1582 = zext i1 %r1581 to i64
  store i64 %r1582, ptr %t1583
  %r1584 = load i64, ptr %t1583
  %r1585 = icmp ne i64 %r1584, 0
  store i64 zeroinitializer, ptr %t1586
  br i1 %r1585, label %L1587, label %L1589
L1587:
  %r1590 = load i64, ptr %t1557
  store i64 %r1590, ptr %t1591
  store i64 10, ptr %t1592
  %r1593 = load i64, ptr %t1591
  %r1594 = load i64, ptr %t1592
  %r1595 = call i64 @rt_wquotient(i64 %r1593, i64 %r1594, i64 7)
  store i64 %r1595, ptr %t1596
  %r1597 = load i64, ptr %t1596
  %r1598 = call i64 @rt_err_digits_neg(i64 %r1597)
  store i64 %r1598, ptr %t1599
  store i64 0, ptr %t1586
  br label %L1589
L1589:
  store i64 48, ptr %t1600
  %r1601 = load i64, ptr %t1557
  store i64 %r1601, ptr %t1602
  store i64 10, ptr %t1603
  %r1604 = load i64, ptr %t1602
  %r1605 = load i64, ptr %t1603
  %r1606 = call i64 @rt_wremainder(i64 %r1604, i64 %r1605, i64 7)
  store i64 %r1606, ptr %t1607
  %r1608 = load i64, ptr %t1600
  %r1609 = load i64, ptr %t1607
  %r1610 = call i64 @rt_wsub(i64 %r1608, i64 %r1609, i64 7)
  store i64 %r1610, ptr %t1611
  %r1612 = load i64, ptr %t1611
  %r1613 = call i64 @rt_err(i64 %r1612)
  store i64 %r1613, ptr %t1614
  ret i64 0
L1615:
  store i64 0, ptr %t1568
  br label %L1571
L1571:
  %r1616 = load i64, ptr %t1557
  store i64 %r1616, ptr %t1617
  store i64 10, ptr %t1618
  %r1619 = load i64, ptr %t1617
  %r1620 = load i64, ptr %t1618
  %r1621 = icmp sge i64 %r1619, %r1620
  %r1622 = zext i1 %r1621 to i64
  store i64 %r1622, ptr %t1623
  %r1624 = load i64, ptr %t1623
  %r1625 = icmp ne i64 %r1624, 0
  store i64 zeroinitializer, ptr %t1626
  br i1 %r1625, label %L1627, label %L1629
L1627:
  %r1630 = load i64, ptr %t1557
  store i64 %r1630, ptr %t1631
  store i64 10, ptr %t1632
  %r1633 = load i64, ptr %t1631
  %r1634 = load i64, ptr %t1632
  %r1635 = call i64 @rt_wquotient(i64 %r1633, i64 %r1634, i64 7)
  store i64 %r1635, ptr %t1636
  %r1637 = load i64, ptr %t1636
  %r1638 = call i64 @rt_err_int(i64 %r1637)
  store i64 %r1638, ptr %t1639
  store i64 0, ptr %t1626
  br label %L1629
L1629:
  store i64 48, ptr %t1640
  %r1641 = load i64, ptr %t1557
  store i64 %r1641, ptr %t1642
  store i64 10, ptr %t1643
  %r1644 = load i64, ptr %t1642
  %r1645 = load i64, ptr %t1643
  %r1646 = call i64 @rt_wremainder(i64 %r1644, i64 %r1645, i64 7)
  store i64 %r1646, ptr %t1647
  %r1648 = load i64, ptr %t1640
  %r1649 = load i64, ptr %t1647
  %r1650 = call i64 @rt_wadd(i64 %r1648, i64 %r1649, i64 7)
  store i64 %r1650, ptr %t1651
  %r1652 = load i64, ptr %t1651
  %r1653 = call i64 @rt_err(i64 %r1652)
  store i64 %r1653, ptr %t1654
  ret i64 0
}
define i64 @rt_err_digits_neg(i64 %a41) {
entry:
  %t1655 = alloca i64
  %t1657 = alloca i64
  %t1658 = alloca i64
  %t1663 = alloca i64
  %t1671 = alloca i64
  %t1672 = alloca i64
  %t1676 = alloca i64
  %t1679 = alloca i64
  %t1666 = alloca i64
  %t1680 = alloca i64
  %t1682 = alloca i64
  %t1683 = alloca i64
  %t1687 = alloca i64
  %t1691 = alloca i64
  %t1694 = alloca i64
  store i64 %a41, ptr %t1655
  %r1656 = load i64, ptr %t1655
  store i64 %r1656, ptr %t1657
  store i64 -10, ptr %t1658
  %r1659 = load i64, ptr %t1657
  %r1660 = load i64, ptr %t1658
  %r1661 = icmp sle i64 %r1659, %r1660
  %r1662 = zext i1 %r1661 to i64
  store i64 %r1662, ptr %t1663
  %r1664 = load i64, ptr %t1663
  %r1665 = icmp ne i64 %r1664, 0
  store i64 zeroinitializer, ptr %t1666
  br i1 %r1665, label %L1667, label %L1669
L1667:
  %r1670 = load i64, ptr %t1655
  store i64 %r1670, ptr %t1671
  store i64 10, ptr %t1672
  %r1673 = load i64, ptr %t1671
  %r1674 = load i64, ptr %t1672
  %r1675 = call i64 @rt_wquotient(i64 %r1673, i64 %r1674, i64 7)
  store i64 %r1675, ptr %t1676
  %r1677 = load i64, ptr %t1676
  %r1678 = call i64 @rt_err_digits_neg(i64 %r1677)
  store i64 %r1678, ptr %t1679
  store i64 0, ptr %t1666
  br label %L1669
L1669:
  store i64 48, ptr %t1680
  %r1681 = load i64, ptr %t1655
  store i64 %r1681, ptr %t1682
  store i64 10, ptr %t1683
  %r1684 = load i64, ptr %t1682
  %r1685 = load i64, ptr %t1683
  %r1686 = call i64 @rt_wremainder(i64 %r1684, i64 %r1685, i64 7)
  store i64 %r1686, ptr %t1687
  %r1688 = load i64, ptr %t1680
  %r1689 = load i64, ptr %t1687
  %r1690 = call i64 @rt_wsub(i64 %r1688, i64 %r1689, i64 7)
  store i64 %r1690, ptr %t1691
  %r1692 = load i64, ptr %t1691
  %r1693 = call i64 @rt_err(i64 %r1692)
  store i64 %r1693, ptr %t1694
  ret i64 0
}
define i64 @rt_die() {
entry:
  %t1695 = alloca i64
  %t1698 = alloca i64
  %t1699 = alloca i64
  %t1702 = alloca i64
  %t1703 = alloca i64
  store i64 10, ptr %t1695
  %r1696 = load i64, ptr %t1695
  %r1697 = call i64 @rt_err(i64 %r1696)
  store i64 %r1697, ptr %t1698
  store i64 101, ptr %t1699
  %r1700 = load i64, ptr %t1699
  %r1701 = call i64 @rt_quit(i64 %r1700)
  store i64 %r1701, ptr %t1702
  store i64 0, ptr %t1703
  %r1704 = load i64, ptr %t1703
  ret i64 %r1704
}
define i64 @rt_panic_train(i64 %a42) {
entry:
  %t1705 = alloca i64
  %t1707 = alloca i64
  %t1709 = alloca i64
  %t1712 = alloca i64
  %t1714 = alloca i64
  store i64 %a42, ptr %t1705
  %r1706 = call i64 @rt_m_prefix()
  store i64 %r1706, ptr %t1707
  %r1708 = load i64, ptr %t1705
  store i64 %r1708, ptr %t1709
  %r1710 = load i64, ptr %t1709
  %r1711 = call i64 @rt_err_cstr(i64 %r1710)
  store i64 %r1711, ptr %t1712
  %r1713 = call i64 @rt_die()
  store i64 %r1713, ptr %t1714
  %r1715 = load i64, ptr %t1714
  ret i64 %r1715
}
define i64 @rt_demand(i64 %a43,i64 %a44) {
entry:
  %t1716 = alloca i64
  %t1717 = alloca i64
  %t1719 = alloca i64
  %t1720 = alloca i64
  %t1725 = alloca i64
  %t1732 = alloca i64
  %t1728 = alloca i64
  %t1736 = alloca i64
  %t1739 = alloca i64
  store i64 %a43, ptr %t1716
  store i64 %a44, ptr %t1717
  %r1718 = load i64, ptr %t1716
  store i64 %r1718, ptr %t1719
  store i64 0, ptr %t1720
  %r1721 = load i64, ptr %t1719
  %r1722 = load i64, ptr %t1720
  %r1723 = icmp ne i64 %r1721, %r1722
  %r1724 = zext i1 %r1723 to i64
  store i64 %r1724, ptr %t1725
  %r1726 = load i64, ptr %t1725
  %r1727 = icmp ne i64 %r1726, 0
  store i64 zeroinitializer, ptr %t1728
  br i1 %r1727, label %L1729, label %L1731
L1729:
  store i64 0, ptr %t1732
  %r1733 = load i64, ptr %t1732
  ret i64 %r1733
L1734:
  store i64 0, ptr %t1728
  br label %L1731
L1731:
  %r1735 = load i64, ptr %t1717
  store i64 %r1735, ptr %t1736
  %r1737 = load i64, ptr %t1736
  %r1738 = call i64 @rt_panic_train(i64 %r1737)
  store i64 %r1738, ptr %t1739
  %r1740 = load i64, ptr %t1739
  ret i64 %r1740
}
define i64 @rt_sv_fail() {
entry:
  %t1742 = alloca i64
  %t1744 = alloca i64
  %t1746 = alloca i64
  %r1741 = call i64 @rt_m_prefix()
  store i64 %r1741, ptr %t1742
  %r1743 = call i64 @rt_m_alloc()
  store i64 %r1743, ptr %t1744
  %r1745 = call i64 @rt_die()
  store i64 %r1745, ptr %t1746
  %r1747 = load i64, ptr %t1746
  ret i64 %r1747
}
define i64 @rt_max_word() {
entry:
  %t1748 = alloca i64
  store i64 9223372036854775807, ptr %t1748
  %r1749 = load i64, ptr %t1748
  ret i64 %r1749
}
define i64 @rt_grown_cap(i64 %a45,i64 %a46,i64 %a47) {
entry:
  %t1750 = alloca i64
  %t1751 = alloca i64
  %t1752 = alloca i64
  %t1754 = alloca i64
  %t1756 = alloca i64
  %t1758 = alloca i64
  %t1760 = alloca i64
  %t1765 = alloca i64
  %t1773 = alloca i64
  %t1768 = alloca i64
  %t1779 = alloca i64
  %t1781 = alloca i64
  %t1786 = alloca i64
  %t1790 = alloca i64
  %t1792 = alloca i64
  %t1793 = alloca i64
  %t1797 = alloca i64
  %t1802 = alloca i64
  %t1810 = alloca i64
  %t1805 = alloca i64
  %t1811 = alloca i64
  %t1815 = alloca i64
  %t1818 = alloca i64
  store i64 %a45, ptr %t1750
  store i64 %a46, ptr %t1751
  store i64 %a47, ptr %t1752
  %r1753 = load i64, ptr %t1750
  store i64 %r1753, ptr %t1754
  %r1755 = load i64, ptr %t1754
  store i64 %r1755, ptr %t1756
  %r1757 = load i64, ptr %t1756
  store i64 %r1757, ptr %t1758
  %r1759 = load i64, ptr %t1752
  store i64 %r1759, ptr %t1760
  %r1761 = load i64, ptr %t1758
  %r1762 = load i64, ptr %t1760
  %r1763 = icmp slt i64 %r1761, %r1762
  %r1764 = zext i1 %r1763 to i64
  store i64 %r1764, ptr %t1765
  %r1766 = load i64, ptr %t1765
  %r1767 = icmp ne i64 %r1766, 0
  store i64 zeroinitializer, ptr %t1768
  br i1 %r1767, label %L1769, label %L1771
L1769:
  %r1772 = load i64, ptr %t1752
  store i64 %r1772, ptr %t1773
  %r1774 = load i64, ptr %t1773
  store i64 %r1774, ptr %t1756
  store i64 0, ptr %t1768
  br label %L1771
L1771:
  br label %L1775
L1775:
  %r1778 = load i64, ptr %t1756
  store i64 %r1778, ptr %t1779
  %r1780 = load i64, ptr %t1751
  store i64 %r1780, ptr %t1781
  %r1782 = load i64, ptr %t1779
  %r1783 = load i64, ptr %t1781
  %r1784 = icmp slt i64 %r1782, %r1783
  %r1785 = zext i1 %r1784 to i64
  store i64 %r1785, ptr %t1786
  %r1787 = load i64, ptr %t1786
  %r1788 = icmp ne i64 %r1787, 0
  br i1 %r1788, label %L1776, label %L1777
L1776:
  %r1789 = load i64, ptr %t1756
  store i64 %r1789, ptr %t1790
  %r1791 = call i64 @rt_max_word()
  store i64 %r1791, ptr %t1792
  store i64 2, ptr %t1793
  %r1794 = load i64, ptr %t1792
  %r1795 = load i64, ptr %t1793
  %r1796 = call i64 @rt_wquotient(i64 %r1794, i64 %r1795, i64 7)
  store i64 %r1796, ptr %t1797
  %r1798 = load i64, ptr %t1790
  %r1799 = load i64, ptr %t1797
  %r1800 = icmp sgt i64 %r1798, %r1799
  %r1801 = zext i1 %r1800 to i64
  store i64 %r1801, ptr %t1802
  %r1803 = load i64, ptr %t1802
  %r1804 = icmp ne i64 %r1803, 0
  store i64 zeroinitializer, ptr %t1805
  br i1 %r1804, label %L1806, label %L1808
L1806:
  %r1809 = call i64 @rt_sv_fail()
  store i64 %r1809, ptr %t1810
  store i64 0, ptr %t1805
  br label %L1808
L1808:
  store i64 2, ptr %t1811
  %r1812 = load i64, ptr %t1756
  %r1813 = load i64, ptr %t1811
  %r1814 = call i64 @rt_wmul(i64 %r1812, i64 %r1813, i64 7)
  store i64 %r1814, ptr %t1815
  %r1816 = load i64, ptr %t1815
  store i64 %r1816, ptr %t1756
  br label %L1775
L1777:
  %r1817 = load i64, ptr %t1756
  store i64 %r1817, ptr %t1818
  %r1819 = load i64, ptr %t1818
  ret i64 %r1819
}
define i64 @rt_resize(i64 %a48,i64 %a49) {
entry:
  %t1820 = alloca i64
  %t1821 = alloca i64
  %t1823 = alloca i64
  %t1826 = alloca i64
  %t1831 = alloca i64
  %t1833 = alloca i64
  %t1835 = alloca i64
  %t1836 = alloca i64
  %t1841 = alloca i64
  %t1849 = alloca i64
  %t1844 = alloca i64
  %t1851 = alloca i64
  store i64 %a48, ptr %t1820
  store i64 %a49, ptr %t1821
  %r1822 = load i64, ptr %t1820
  store i64 %r1822, ptr %t1823
  %r1824 = load i64, ptr %t1823
  %r1825 = load i64, ptr %t1821
  store i64 %r1825, ptr %t1826
  %r1827 = load i64, ptr %t1826
  %r1828 = load i64, ptr %t1823
  %r1829 = load i64, ptr %t1826
  %r1830 = call i64 @realloc(i64 %r1828, i64 %r1829)
  store i64 %r1830, ptr %t1831
  %r1832 = load i64, ptr %t1831
  store i64 %r1832, ptr %t1833
  %r1834 = load i64, ptr %t1833
  store i64 %r1834, ptr %t1835
  store i64 0, ptr %t1836
  %r1837 = load i64, ptr %t1835
  %r1838 = load i64, ptr %t1836
  %r1839 = icmp eq i64 %r1837, %r1838
  %r1840 = zext i1 %r1839 to i64
  store i64 %r1840, ptr %t1841
  %r1842 = load i64, ptr %t1841
  %r1843 = icmp ne i64 %r1842, 0
  store i64 zeroinitializer, ptr %t1844
  br i1 %r1843, label %L1845, label %L1847
L1845:
  %r1848 = call i64 @rt_sv_fail()
  store i64 %r1848, ptr %t1849
  store i64 0, ptr %t1844
  br label %L1847
L1847:
  %r1850 = load i64, ptr %t1833
  store i64 %r1850, ptr %t1851
  %r1852 = load i64, ptr %t1851
  ret i64 %r1852
}
define i64 @rt_s_slot(i64 %a50) {
entry:
  %t1853 = alloca i64
  %t1854 = alloca i64
  %t1857 = alloca i64
  %t1859 = alloca i64
  %t1860 = alloca i64
  %t1864 = alloca i64
  %t1868 = alloca i64
  store i64 %a50, ptr %t1853
  store i64 0, ptr %t1854
  %r1855 = load i64, ptr %t1854
  %r1856 = call i64 @rt_st(i64 %r1855)
  store i64 %r1856, ptr %t1857
  %r1858 = load i64, ptr %t1853
  store i64 %r1858, ptr %t1859
  store i64 24, ptr %t1860
  %r1861 = load i64, ptr %t1859
  %r1862 = load i64, ptr %t1860
  %r1863 = call i64 @rt_wmul(i64 %r1861, i64 %r1862, i64 7)
  store i64 %r1863, ptr %t1864
  %r1865 = load i64, ptr %t1857
  %r1866 = load i64, ptr %t1864
  %r1867 = call i64 @rt_wadd(i64 %r1865, i64 %r1866, i64 7)
  store i64 %r1867, ptr %t1868
  %r1869 = load i64, ptr %t1868
  ret i64 %r1869
}
define i64 @rt_sv_handle() {
entry:
  %t1870 = alloca i64
  %t1872 = alloca i64
  %t1875 = alloca i64
  %t1876 = alloca i64
  %t1880 = alloca i64
  %t1883 = alloca i64
  %t1884 = alloca i64
  %t1887 = alloca i64
  %t1888 = alloca i64
  %t1892 = alloca i64
  %t1894 = alloca i64
  %t1896 = alloca i64
  %t1897 = alloca i64
  %t1902 = alloca i64
  %t1910 = alloca i64
  %t1913 = alloca i64
  %t1915 = alloca i64
  %t1916 = alloca i64
  %t1919 = alloca i64
  %t1922 = alloca i64
  %t1923 = alloca i64
  %t1927 = alloca i64
  %t1930 = alloca i64
  %t1932 = alloca i64
  %t1934 = alloca i64
  %t1937 = alloca i64
  %t1939 = alloca i64
  %t1940 = alloca i64
  %t1944 = alloca i64
  %t1946 = alloca i64
  %t1949 = alloca i64
  %t1951 = alloca i64
  %t1952 = alloca i64
  %t1956 = alloca i64
  %t1958 = alloca i64
  %t1961 = alloca i64
  %t1963 = alloca i64
  %t1905 = alloca i64
  %t1966 = alloca i64
  %t1969 = alloca i64
  %t1970 = alloca i64
  %t1973 = alloca i64
  %t1978 = alloca i64
  %t1985 = alloca i64
  %t1988 = alloca i64
  %t1989 = alloca i64
  %t1993 = alloca i64
  %t1995 = alloca i64
  %t1996 = alloca i64
  %t1999 = alloca i64
  %t2000 = alloca i64
  %t2005 = alloca i64
  %t2012 = alloca i64
  %t2008 = alloca i64
  %t2015 = alloca i64
  %t2017 = alloca i64
  %t2018 = alloca i64
  %t2022 = alloca i64
  %t2027 = alloca i64
  %t2035 = alloca i64
  %t2030 = alloca i64
  %t2036 = alloca i64
  %t2038 = alloca i64
  %t2041 = alloca i64
  %t2044 = alloca i64
  %t2045 = alloca i64
  %t2049 = alloca i64
  %t2052 = alloca i64
  %t2055 = alloca i64
  %t2056 = alloca i64
  %t2059 = alloca i64
  %t2062 = alloca i64
  %t1981 = alloca i64
  %t2063 = alloca i64
  %t2066 = alloca i64
  %t2068 = alloca i64
  %t2070 = alloca i64
  %t2073 = alloca i64
  %t2075 = alloca i64
  %t2077 = alloca i64
  %t2079 = alloca i64
  %t2082 = alloca i64
  %t2084 = alloca i64
  %t2085 = alloca i64
  %t2089 = alloca i64
  %t2091 = alloca i64
  %t2094 = alloca i64
  %t2096 = alloca i64
  %t2097 = alloca i64
  %t2101 = alloca i64
  %t2103 = alloca i64
  %t2106 = alloca i64
  %t2107 = alloca i64
  %t2110 = alloca i64
  %t2111 = alloca i64
  %t2115 = alloca i64
  %t2118 = alloca i64
  %t2120 = alloca i64
  store i64 4, ptr %t1870
  %r1871 = load i64, ptr %t1870
  store i64 4, ptr %t1872
  %r1873 = load i64, ptr %t1872
  %r1874 = call i64 @rt_st(i64 %r1873)
  store i64 %r1874, ptr %t1875
  store i64 1, ptr %t1876
  %r1877 = load i64, ptr %t1875
  %r1878 = load i64, ptr %t1876
  %r1879 = call i64 @rt_wadd(i64 %r1877, i64 %r1878, i64 7)
  store i64 %r1879, ptr %t1880
  %r1881 = load i64, ptr %t1880
  %r1882 = call i64 @rt_set_st(i64 %r1871,i64 %r1881)
  store i64 %r1882, ptr %t1883
  store i64 3, ptr %t1884
  %r1885 = load i64, ptr %t1884
  %r1886 = call i64 @rt_st(i64 %r1885)
  store i64 %r1886, ptr %t1887
  store i64 1, ptr %t1888
  %r1889 = load i64, ptr %t1887
  %r1890 = load i64, ptr %t1888
  %r1891 = call i64 @rt_wsub(i64 %r1889, i64 %r1890, i64 7)
  store i64 %r1891, ptr %t1892
  %r1893 = load i64, ptr %t1892
  store i64 %r1893, ptr %t1894
  %r1895 = load i64, ptr %t1894
  store i64 %r1895, ptr %t1896
  store i64 0, ptr %t1897
  %r1898 = load i64, ptr %t1896
  %r1899 = load i64, ptr %t1897
  %r1900 = icmp sge i64 %r1898, %r1899
  %r1901 = zext i1 %r1900 to i64
  store i64 %r1901, ptr %t1902
  %r1903 = load i64, ptr %t1902
  %r1904 = icmp ne i64 %r1903, 0
  store i64 zeroinitializer, ptr %t1905
  br i1 %r1904, label %L1906, label %L1908
L1906:
  %r1909 = load i64, ptr %t1894
  store i64 %r1909, ptr %t1910
  %r1911 = load i64, ptr %t1910
  %r1912 = call i64 @rt_s_slot(i64 %r1911)
  store i64 %r1912, ptr %t1913
  %r1914 = load i64, ptr %t1913
  store i64 %r1914, ptr %t1915
  store i64 3, ptr %t1916
  %r1917 = load i64, ptr %t1916
  %r1918 = load i64, ptr %t1915
  store i64 %r1918, ptr %t1919
  %r1920 = load i64, ptr %t1919
  %r1921 = call i64 @rt_peek(i64 %r1920)
  store i64 %r1921, ptr %t1922
  store i64 1, ptr %t1923
  %r1924 = load i64, ptr %t1922
  %r1925 = load i64, ptr %t1923
  %r1926 = call i64 @rt_wadd(i64 %r1924, i64 %r1925, i64 7)
  store i64 %r1926, ptr %t1927
  %r1928 = load i64, ptr %t1927
  %r1929 = call i64 @rt_set_st(i64 %r1917,i64 %r1928)
  store i64 %r1929, ptr %t1930
  %r1931 = load i64, ptr %t1915
  store i64 %r1931, ptr %t1932
  %r1933 = load i64, ptr %t1932
  store i64 0, ptr %t1934
  %r1935 = load i64, ptr %t1934
  %r1936 = call i64 @rt_poke(i64 %r1933,i64 %r1935)
  store i64 %r1936, ptr %t1937
  %r1938 = load i64, ptr %t1915
  store i64 %r1938, ptr %t1939
  store i64 8, ptr %t1940
  %r1941 = load i64, ptr %t1939
  %r1942 = load i64, ptr %t1940
  %r1943 = call i64 @rt_wadd(i64 %r1941, i64 %r1942, i64 7)
  store i64 %r1943, ptr %t1944
  %r1945 = load i64, ptr %t1944
  store i64 0, ptr %t1946
  %r1947 = load i64, ptr %t1946
  %r1948 = call i64 @rt_poke(i64 %r1945,i64 %r1947)
  store i64 %r1948, ptr %t1949
  %r1950 = load i64, ptr %t1915
  store i64 %r1950, ptr %t1951
  store i64 16, ptr %t1952
  %r1953 = load i64, ptr %t1951
  %r1954 = load i64, ptr %t1952
  %r1955 = call i64 @rt_wadd(i64 %r1953, i64 %r1954, i64 7)
  store i64 %r1955, ptr %t1956
  %r1957 = load i64, ptr %t1956
  store i64 0, ptr %t1958
  %r1959 = load i64, ptr %t1958
  %r1960 = call i64 @rt_poke(i64 %r1957,i64 %r1959)
  store i64 %r1960, ptr %t1961
  %r1962 = load i64, ptr %t1894
  store i64 %r1962, ptr %t1963
  %r1964 = load i64, ptr %t1963
  ret i64 %r1964
L1965:
  store i64 0, ptr %t1905
  br label %L1908
L1908:
  store i64 1, ptr %t1966
  %r1967 = load i64, ptr %t1966
  %r1968 = call i64 @rt_st(i64 %r1967)
  store i64 %r1968, ptr %t1969
  store i64 2, ptr %t1970
  %r1971 = load i64, ptr %t1970
  %r1972 = call i64 @rt_st(i64 %r1971)
  store i64 %r1972, ptr %t1973
  %r1974 = load i64, ptr %t1969
  %r1975 = load i64, ptr %t1973
  %r1976 = icmp eq i64 %r1974, %r1975
  %r1977 = zext i1 %r1976 to i64
  store i64 %r1977, ptr %t1978
  %r1979 = load i64, ptr %t1978
  %r1980 = icmp ne i64 %r1979, 0
  store i64 zeroinitializer, ptr %t1981
  br i1 %r1980, label %L1982, label %L1984
L1982:
  store i64 2, ptr %t1985
  %r1986 = load i64, ptr %t1985
  %r1987 = call i64 @rt_st(i64 %r1986)
  store i64 %r1987, ptr %t1988
  store i64 2, ptr %t1989
  %r1990 = load i64, ptr %t1988
  %r1991 = load i64, ptr %t1989
  %r1992 = call i64 @rt_wmul(i64 %r1990, i64 %r1991, i64 7)
  store i64 %r1992, ptr %t1993
  %r1994 = load i64, ptr %t1993
  store i64 %r1994, ptr %t1995
  store i64 2, ptr %t1996
  %r1997 = load i64, ptr %t1996
  %r1998 = call i64 @rt_st(i64 %r1997)
  store i64 %r1998, ptr %t1999
  store i64 16, ptr %t2000
  %r2001 = load i64, ptr %t1999
  %r2002 = load i64, ptr %t2000
  %r2003 = icmp slt i64 %r2001, %r2002
  %r2004 = zext i1 %r2003 to i64
  store i64 %r2004, ptr %t2005
  %r2006 = load i64, ptr %t2005
  %r2007 = icmp ne i64 %r2006, 0
  store i64 zeroinitializer, ptr %t2008
  br i1 %r2007, label %L2009, label %L2011
L2009:
  store i64 16, ptr %t2012
  %r2013 = load i64, ptr %t2012
  store i64 %r2013, ptr %t1995
  store i64 0, ptr %t2008
  br label %L2011
L2011:
  %r2014 = load i64, ptr %t1995
  store i64 %r2014, ptr %t2015
  %r2016 = call i64 @rt_max_word()
  store i64 %r2016, ptr %t2017
  store i64 24, ptr %t2018
  %r2019 = load i64, ptr %t2017
  %r2020 = load i64, ptr %t2018
  %r2021 = call i64 @rt_wquotient(i64 %r2019, i64 %r2020, i64 7)
  store i64 %r2021, ptr %t2022
  %r2023 = load i64, ptr %t2015
  %r2024 = load i64, ptr %t2022
  %r2025 = icmp sgt i64 %r2023, %r2024
  %r2026 = zext i1 %r2025 to i64
  store i64 %r2026, ptr %t2027
  %r2028 = load i64, ptr %t2027
  %r2029 = icmp ne i64 %r2028, 0
  store i64 zeroinitializer, ptr %t2030
  br i1 %r2029, label %L2031, label %L2033
L2031:
  %r2034 = call i64 @rt_sv_fail()
  store i64 %r2034, ptr %t2035
  store i64 0, ptr %t2030
  br label %L2033
L2033:
  store i64 0, ptr %t2036
  %r2037 = load i64, ptr %t2036
  store i64 0, ptr %t2038
  %r2039 = load i64, ptr %t2038
  %r2040 = call i64 @rt_st(i64 %r2039)
  store i64 %r2040, ptr %t2041
  %r2042 = load i64, ptr %t2041
  %r2043 = load i64, ptr %t1995
  store i64 %r2043, ptr %t2044
  store i64 24, ptr %t2045
  %r2046 = load i64, ptr %t2044
  %r2047 = load i64, ptr %t2045
  %r2048 = call i64 @rt_wmul(i64 %r2046, i64 %r2047, i64 7)
  store i64 %r2048, ptr %t2049
  %r2050 = load i64, ptr %t2049
  %r2051 = call i64 @rt_resize(i64 %r2042,i64 %r2050)
  store i64 %r2051, ptr %t2052
  %r2053 = load i64, ptr %t2052
  %r2054 = call i64 @rt_set_st(i64 %r2037,i64 %r2053)
  store i64 %r2054, ptr %t2055
  store i64 2, ptr %t2056
  %r2057 = load i64, ptr %t2056
  %r2058 = load i64, ptr %t1995
  store i64 %r2058, ptr %t2059
  %r2060 = load i64, ptr %t2059
  %r2061 = call i64 @rt_set_st(i64 %r2057,i64 %r2060)
  store i64 %r2061, ptr %t2062
  store i64 0, ptr %t1981
  br label %L1984
L1984:
  store i64 1, ptr %t2063
  %r2064 = load i64, ptr %t2063
  %r2065 = call i64 @rt_st(i64 %r2064)
  store i64 %r2065, ptr %t2066
  %r2067 = load i64, ptr %t2066
  store i64 %r2067, ptr %t2068
  %r2069 = load i64, ptr %t2068
  store i64 %r2069, ptr %t2070
  %r2071 = load i64, ptr %t2070
  %r2072 = call i64 @rt_s_slot(i64 %r2071)
  store i64 %r2072, ptr %t2073
  %r2074 = load i64, ptr %t2073
  store i64 %r2074, ptr %t2075
  %r2076 = load i64, ptr %t2075
  store i64 %r2076, ptr %t2077
  %r2078 = load i64, ptr %t2077
  store i64 0, ptr %t2079
  %r2080 = load i64, ptr %t2079
  %r2081 = call i64 @rt_poke(i64 %r2078,i64 %r2080)
  store i64 %r2081, ptr %t2082
  %r2083 = load i64, ptr %t2075
  store i64 %r2083, ptr %t2084
  store i64 8, ptr %t2085
  %r2086 = load i64, ptr %t2084
  %r2087 = load i64, ptr %t2085
  %r2088 = call i64 @rt_wadd(i64 %r2086, i64 %r2087, i64 7)
  store i64 %r2088, ptr %t2089
  %r2090 = load i64, ptr %t2089
  store i64 0, ptr %t2091
  %r2092 = load i64, ptr %t2091
  %r2093 = call i64 @rt_poke(i64 %r2090,i64 %r2092)
  store i64 %r2093, ptr %t2094
  %r2095 = load i64, ptr %t2075
  store i64 %r2095, ptr %t2096
  store i64 16, ptr %t2097
  %r2098 = load i64, ptr %t2096
  %r2099 = load i64, ptr %t2097
  %r2100 = call i64 @rt_wadd(i64 %r2098, i64 %r2099, i64 7)
  store i64 %r2100, ptr %t2101
  %r2102 = load i64, ptr %t2101
  store i64 0, ptr %t2103
  %r2104 = load i64, ptr %t2103
  %r2105 = call i64 @rt_poke(i64 %r2102,i64 %r2104)
  store i64 %r2105, ptr %t2106
  store i64 1, ptr %t2107
  %r2108 = load i64, ptr %t2107
  %r2109 = load i64, ptr %t2068
  store i64 %r2109, ptr %t2110
  store i64 1, ptr %t2111
  %r2112 = load i64, ptr %t2110
  %r2113 = load i64, ptr %t2111
  %r2114 = call i64 @rt_wadd(i64 %r2112, i64 %r2113, i64 7)
  store i64 %r2114, ptr %t2115
  %r2116 = load i64, ptr %t2115
  %r2117 = call i64 @rt_set_st(i64 %r2108,i64 %r2116)
  store i64 %r2117, ptr %t2118
  %r2119 = load i64, ptr %t2068
  store i64 %r2119, ptr %t2120
  %r2121 = load i64, ptr %t2120
  ret i64 %r2121
}
define i64 @rt_sv_obj(i64 %a51) {
entry:
  %t2122 = alloca i64
  %t2124 = alloca i64
  %t2125 = alloca i64
  %t2130 = alloca i64
  %t2132 = alloca i64
  %t2138 = alloca i64
  %t2139 = alloca i64
  %t2142 = alloca i64
  %t2147 = alloca i64
  %t2156 = alloca i64
  %t2158 = alloca i64
  %t2160 = alloca i64
  %t2151 = alloca i64
  %t2162 = alloca i64
  %t2165 = alloca i64
  %t2167 = alloca i64
  %t2169 = alloca i64
  %t2170 = alloca i64
  %t2174 = alloca i64
  %t2177 = alloca i64
  %t2178 = alloca i64
  %t2183 = alloca i64
  %t2191 = alloca i64
  %t2193 = alloca i64
  %t2195 = alloca i64
  %t2186 = alloca i64
  %t2197 = alloca i64
  store i64 %a51, ptr %t2122
  %r2123 = load i64, ptr %t2122
  store i64 %r2123, ptr %t2124
  store i64 0, ptr %t2125
  %r2126 = load i64, ptr %t2124
  %r2127 = load i64, ptr %t2125
  %r2128 = icmp slt i64 %r2126, %r2127
  %r2129 = zext i1 %r2128 to i64
  store i64 %r2129, ptr %t2130
  %r2131 = load i64, ptr %t2130
  store i64 %r2131, ptr %t2132
  %r2133 = load i64, ptr %t2132
  %r2134 = icmp ne i64 %r2133, 0
  br i1 %r2134, label %L2136, label %L2135
L2135:
  %r2137 = load i64, ptr %t2122
  store i64 %r2137, ptr %t2138
  store i64 1, ptr %t2139
  %r2140 = load i64, ptr %t2139
  %r2141 = call i64 @rt_st(i64 %r2140)
  store i64 %r2141, ptr %t2142
  %r2143 = load i64, ptr %t2138
  %r2144 = load i64, ptr %t2142
  %r2145 = icmp sge i64 %r2143, %r2144
  %r2146 = zext i1 %r2145 to i64
  store i64 %r2146, ptr %t2147
  %r2148 = load i64, ptr %t2147
  store i64 %r2148, ptr %t2132
  br label %L2136
L2136:
  %r2149 = load i64, ptr %t2132
  %r2150 = icmp ne i64 %r2149, 0
  store i64 zeroinitializer, ptr %t2151
  br i1 %r2150, label %L2152, label %L2154
L2152:
  %r2155 = call i64 @rt_m_prefix()
  store i64 %r2155, ptr %t2156
  %r2157 = call i64 @rt_m_str_range()
  store i64 %r2157, ptr %t2158
  %r2159 = call i64 @rt_die()
  store i64 %r2159, ptr %t2160
  store i64 0, ptr %t2151
  br label %L2154
L2154:
  %r2161 = load i64, ptr %t2122
  store i64 %r2161, ptr %t2162
  %r2163 = load i64, ptr %t2162
  %r2164 = call i64 @rt_s_slot(i64 %r2163)
  store i64 %r2164, ptr %t2165
  %r2166 = load i64, ptr %t2165
  store i64 %r2166, ptr %t2167
  %r2168 = load i64, ptr %t2167
  store i64 %r2168, ptr %t2169
  store i64 8, ptr %t2170
  %r2171 = load i64, ptr %t2169
  %r2172 = load i64, ptr %t2170
  %r2173 = call i64 @rt_wadd(i64 %r2171, i64 %r2172, i64 7)
  store i64 %r2173, ptr %t2174
  %r2175 = load i64, ptr %t2174
  %r2176 = call i64 @rt_peek(i64 %r2175)
  store i64 %r2176, ptr %t2177
  store i64 -1, ptr %t2178
  %r2179 = load i64, ptr %t2177
  %r2180 = load i64, ptr %t2178
  %r2181 = icmp eq i64 %r2179, %r2180
  %r2182 = zext i1 %r2181 to i64
  store i64 %r2182, ptr %t2183
  %r2184 = load i64, ptr %t2183
  %r2185 = icmp ne i64 %r2184, 0
  store i64 zeroinitializer, ptr %t2186
  br i1 %r2185, label %L2187, label %L2189
L2187:
  %r2190 = call i64 @rt_m_prefix()
  store i64 %r2190, ptr %t2191
  %r2192 = call i64 @rt_m_str_freed()
  store i64 %r2192, ptr %t2193
  %r2194 = call i64 @rt_die()
  store i64 %r2194, ptr %t2195
  store i64 0, ptr %t2186
  br label %L2189
L2189:
  %r2196 = load i64, ptr %t2167
  store i64 %r2196, ptr %t2197
  %r2198 = load i64, ptr %t2197
  ret i64 %r2198
}
define i64 @rt_s_reserve(i64 %a52,i64 %a53) {
entry:
  %t2199 = alloca i64
  %t2200 = alloca i64
  %t2202 = alloca i64
  %t2204 = alloca i64
  %t2205 = alloca i64
  %t2209 = alloca i64
  %t2212 = alloca i64
  %t2217 = alloca i64
  %t2225 = alloca i64
  %t2226 = alloca i64
  %t2230 = alloca i64
  %t2233 = alloca i64
  %t2236 = alloca i64
  %t2238 = alloca i64
  %t2241 = alloca i64
  %t2243 = alloca i64
  %t2245 = alloca i64
  %t2246 = alloca i64
  %t2250 = alloca i64
  %t2253 = alloca i64
  %t2254 = alloca i64
  %t2258 = alloca i64
  %t2261 = alloca i64
  %t2264 = alloca i64
  %t2267 = alloca i64
  %t2270 = alloca i64
  %t2272 = alloca i64
  %t2273 = alloca i64
  %t2277 = alloca i64
  %t2280 = alloca i64
  %t2283 = alloca i64
  %t2220 = alloca i64
  store i64 %a52, ptr %t2199
  store i64 %a53, ptr %t2200
  %r2201 = load i64, ptr %t2200
  store i64 %r2201, ptr %t2202
  %r2203 = load i64, ptr %t2199
  store i64 %r2203, ptr %t2204
  store i64 8, ptr %t2205
  %r2206 = load i64, ptr %t2204
  %r2207 = load i64, ptr %t2205
  %r2208 = call i64 @rt_wadd(i64 %r2206, i64 %r2207, i64 7)
  store i64 %r2208, ptr %t2209
  %r2210 = load i64, ptr %t2209
  %r2211 = call i64 @rt_peek(i64 %r2210)
  store i64 %r2211, ptr %t2212
  %r2213 = load i64, ptr %t2202
  %r2214 = load i64, ptr %t2212
  %r2215 = icmp sgt i64 %r2213, %r2214
  %r2216 = zext i1 %r2215 to i64
  store i64 %r2216, ptr %t2217
  %r2218 = load i64, ptr %t2217
  %r2219 = icmp ne i64 %r2218, 0
  store i64 zeroinitializer, ptr %t2220
  br i1 %r2219, label %L2221, label %L2223
L2221:
  %r2224 = load i64, ptr %t2199
  store i64 %r2224, ptr %t2225
  store i64 8, ptr %t2226
  %r2227 = load i64, ptr %t2225
  %r2228 = load i64, ptr %t2226
  %r2229 = call i64 @rt_wadd(i64 %r2227, i64 %r2228, i64 7)
  store i64 %r2229, ptr %t2230
  %r2231 = load i64, ptr %t2230
  %r2232 = call i64 @rt_peek(i64 %r2231)
  store i64 %r2232, ptr %t2233
  %r2234 = load i64, ptr %t2233
  %r2235 = load i64, ptr %t2200
  store i64 %r2235, ptr %t2236
  %r2237 = load i64, ptr %t2236
  store i64 16, ptr %t2238
  %r2239 = load i64, ptr %t2238
  %r2240 = call i64 @rt_grown_cap(i64 %r2234,i64 %r2237,i64 %r2239)
  store i64 %r2240, ptr %t2241
  %r2242 = load i64, ptr %t2241
  store i64 %r2242, ptr %t2243
  %r2244 = load i64, ptr %t2199
  store i64 %r2244, ptr %t2245
  store i64 16, ptr %t2246
  %r2247 = load i64, ptr %t2245
  %r2248 = load i64, ptr %t2246
  %r2249 = call i64 @rt_wadd(i64 %r2247, i64 %r2248, i64 7)
  store i64 %r2249, ptr %t2250
  %r2251 = load i64, ptr %t2250
  %r2252 = load i64, ptr %t2199
  store i64 %r2252, ptr %t2253
  store i64 16, ptr %t2254
  %r2255 = load i64, ptr %t2253
  %r2256 = load i64, ptr %t2254
  %r2257 = call i64 @rt_wadd(i64 %r2255, i64 %r2256, i64 7)
  store i64 %r2257, ptr %t2258
  %r2259 = load i64, ptr %t2258
  %r2260 = call i64 @rt_peek(i64 %r2259)
  store i64 %r2260, ptr %t2261
  %r2262 = load i64, ptr %t2261
  %r2263 = load i64, ptr %t2243
  store i64 %r2263, ptr %t2264
  %r2265 = load i64, ptr %t2264
  %r2266 = call i64 @rt_resize(i64 %r2262,i64 %r2265)
  store i64 %r2266, ptr %t2267
  %r2268 = load i64, ptr %t2267
  %r2269 = call i64 @rt_poke(i64 %r2251,i64 %r2268)
  store i64 %r2269, ptr %t2270
  %r2271 = load i64, ptr %t2199
  store i64 %r2271, ptr %t2272
  store i64 8, ptr %t2273
  %r2274 = load i64, ptr %t2272
  %r2275 = load i64, ptr %t2273
  %r2276 = call i64 @rt_wadd(i64 %r2274, i64 %r2275, i64 7)
  store i64 %r2276, ptr %t2277
  %r2278 = load i64, ptr %t2277
  %r2279 = load i64, ptr %t2243
  store i64 %r2279, ptr %t2280
  %r2281 = load i64, ptr %t2280
  %r2282 = call i64 @rt_poke(i64 %r2278,i64 %r2281)
  store i64 %r2282, ptr %t2283
  store i64 0, ptr %t2220
  br label %L2223
L2223:
  %r2284 = load i64, ptr %t2220
  ret i64 %r2284
}
define i64 @rt_str_free(i64 %a54) {
entry:
  %t2285 = alloca i64
  %t2287 = alloca i64
  %t2288 = alloca i64
  %t2293 = alloca i64
  %t2300 = alloca i64
  %t2296 = alloca i64
  %t2304 = alloca i64
  %t2307 = alloca i64
  %t2309 = alloca i64
  %t2311 = alloca i64
  %t2312 = alloca i64
  %t2316 = alloca i64
  %t2319 = alloca i64
  %t2323 = alloca i64
  %t2324 = alloca i64
  %t2328 = alloca i64
  %t2330 = alloca i64
  %t2333 = alloca i64
  %t2335 = alloca i64
  %t2336 = alloca i64
  %t2340 = alloca i64
  %t2342 = alloca i64
  %t2345 = alloca i64
  %t2347 = alloca i64
  %t2349 = alloca i64
  %t2352 = alloca i64
  %t2353 = alloca i64
  %t2357 = alloca i64
  %t2360 = alloca i64
  %t2361 = alloca i64
  %t2364 = alloca i64
  %t2365 = alloca i64
  %t2369 = alloca i64
  %t2372 = alloca i64
  %t2373 = alloca i64
  %t2375 = alloca i64
  %t2378 = alloca i64
  %t2379 = alloca i64
  %t2383 = alloca i64
  %t2386 = alloca i64
  %t2387 = alloca i64
  store i64 %a54, ptr %t2285
  %r2286 = load i64, ptr %t2285
  store i64 %r2286, ptr %t2287
  store i64 -1, ptr %t2288
  %r2289 = load i64, ptr %t2287
  %r2290 = load i64, ptr %t2288
  %r2291 = icmp eq i64 %r2289, %r2290
  %r2292 = zext i1 %r2291 to i64
  store i64 %r2292, ptr %t2293
  %r2294 = load i64, ptr %t2293
  %r2295 = icmp ne i64 %r2294, 0
  store i64 zeroinitializer, ptr %t2296
  br i1 %r2295, label %L2297, label %L2299
L2297:
  store i64 0, ptr %t2300
  %r2301 = load i64, ptr %t2300
  ret i64 %r2301
L2302:
  store i64 0, ptr %t2296
  br label %L2299
L2299:
  %r2303 = load i64, ptr %t2285
  store i64 %r2303, ptr %t2304
  %r2305 = load i64, ptr %t2304
  %r2306 = call i64 @rt_sv_obj(i64 %r2305)
  store i64 %r2306, ptr %t2307
  %r2308 = load i64, ptr %t2307
  store i64 %r2308, ptr %t2309
  %r2310 = load i64, ptr %t2309
  store i64 %r2310, ptr %t2311
  store i64 16, ptr %t2312
  %r2313 = load i64, ptr %t2311
  %r2314 = load i64, ptr %t2312
  %r2315 = call i64 @rt_wadd(i64 %r2313, i64 %r2314, i64 7)
  store i64 %r2315, ptr %t2316
  %r2317 = load i64, ptr %t2316
  %r2318 = call i64 @rt_peek(i64 %r2317)
  store i64 %r2318, ptr %t2319
  %r2320 = load i64, ptr %t2319
  %r2321 = load i64, ptr %t2319
  call void @free(i64 %r2321)
  %r2322 = load i64, ptr %t2309
  store i64 %r2322, ptr %t2323
  store i64 16, ptr %t2324
  %r2325 = load i64, ptr %t2323
  %r2326 = load i64, ptr %t2324
  %r2327 = call i64 @rt_wadd(i64 %r2325, i64 %r2326, i64 7)
  store i64 %r2327, ptr %t2328
  %r2329 = load i64, ptr %t2328
  store i64 0, ptr %t2330
  %r2331 = load i64, ptr %t2330
  %r2332 = call i64 @rt_poke(i64 %r2329,i64 %r2331)
  store i64 %r2332, ptr %t2333
  %r2334 = load i64, ptr %t2309
  store i64 %r2334, ptr %t2335
  store i64 8, ptr %t2336
  %r2337 = load i64, ptr %t2335
  %r2338 = load i64, ptr %t2336
  %r2339 = call i64 @rt_wadd(i64 %r2337, i64 %r2338, i64 7)
  store i64 %r2339, ptr %t2340
  %r2341 = load i64, ptr %t2340
  store i64 -1, ptr %t2342
  %r2343 = load i64, ptr %t2342
  %r2344 = call i64 @rt_poke(i64 %r2341,i64 %r2343)
  store i64 %r2344, ptr %t2345
  %r2346 = load i64, ptr %t2309
  store i64 %r2346, ptr %t2347
  %r2348 = load i64, ptr %t2347
  store i64 3, ptr %t2349
  %r2350 = load i64, ptr %t2349
  %r2351 = call i64 @rt_st(i64 %r2350)
  store i64 %r2351, ptr %t2352
  store i64 1, ptr %t2353
  %r2354 = load i64, ptr %t2352
  %r2355 = load i64, ptr %t2353
  %r2356 = call i64 @rt_wsub(i64 %r2354, i64 %r2355, i64 7)
  store i64 %r2356, ptr %t2357
  %r2358 = load i64, ptr %t2357
  %r2359 = call i64 @rt_poke(i64 %r2348,i64 %r2358)
  store i64 %r2359, ptr %t2360
  store i64 3, ptr %t2361
  %r2362 = load i64, ptr %t2361
  %r2363 = load i64, ptr %t2285
  store i64 %r2363, ptr %t2364
  store i64 1, ptr %t2365
  %r2366 = load i64, ptr %t2364
  %r2367 = load i64, ptr %t2365
  %r2368 = call i64 @rt_wadd(i64 %r2366, i64 %r2367, i64 7)
  store i64 %r2368, ptr %t2369
  %r2370 = load i64, ptr %t2369
  %r2371 = call i64 @rt_set_st(i64 %r2362,i64 %r2370)
  store i64 %r2371, ptr %t2372
  store i64 4, ptr %t2373
  %r2374 = load i64, ptr %t2373
  store i64 4, ptr %t2375
  %r2376 = load i64, ptr %t2375
  %r2377 = call i64 @rt_st(i64 %r2376)
  store i64 %r2377, ptr %t2378
  store i64 1, ptr %t2379
  %r2380 = load i64, ptr %t2378
  %r2381 = load i64, ptr %t2379
  %r2382 = call i64 @rt_wsub(i64 %r2380, i64 %r2381, i64 7)
  store i64 %r2382, ptr %t2383
  %r2384 = load i64, ptr %t2383
  %r2385 = call i64 @rt_set_st(i64 %r2374,i64 %r2384)
  store i64 %r2385, ptr %t2386
  store i64 0, ptr %t2387
  %r2388 = load i64, ptr %t2387
  ret i64 %r2388
}
define i64 @rt_str_new() {
entry:
  %t2390 = alloca i64
  %r2389 = call i64 @rt_sv_handle()
  store i64 %r2389, ptr %t2390
  %r2391 = load i64, ptr %t2390
  ret i64 %r2391
}
define i64 @rt_str_copy(i64 %a55) {
entry:
  %t2392 = alloca i64
  %t2394 = alloca i64
  %t2397 = alloca i64
  %t2400 = alloca i64
  %t2402 = alloca i64
  %t2404 = alloca i64
  %t2406 = alloca i64
  %t2408 = alloca i64
  %t2409 = alloca i64
  %t2414 = alloca i64
  %t2422 = alloca i64
  %t2425 = alloca i64
  %t2427 = alloca i64
  %t2429 = alloca i64
  %t2432 = alloca i64
  %t2435 = alloca i64
  %t2437 = alloca i64
  %t2438 = alloca i64
  %t2442 = alloca i64
  %t2445 = alloca i64
  %t2448 = alloca i64
  %t2451 = alloca i64
  %t2452 = alloca i64
  %t2456 = alloca i64
  %t2459 = alloca i64
  %t2462 = alloca i64
  %t2468 = alloca i64
  %t2470 = alloca i64
  %t2473 = alloca i64
  %t2476 = alloca i64
  %t2417 = alloca i64
  %t2478 = alloca i64
  store i64 %a55, ptr %t2392
  %r2393 = load i64, ptr %t2392
  store i64 %r2393, ptr %t2394
  %r2395 = load i64, ptr %t2394
  %r2396 = call i64 @rt_sv_obj(i64 %r2395)
  store i64 %r2396, ptr %t2397
  %r2398 = load i64, ptr %t2397
  %r2399 = call i64 @rt_peek(i64 %r2398)
  store i64 %r2399, ptr %t2400
  %r2401 = load i64, ptr %t2400
  store i64 %r2401, ptr %t2402
  %r2403 = call i64 @rt_sv_handle()
  store i64 %r2403, ptr %t2404
  %r2405 = load i64, ptr %t2404
  store i64 %r2405, ptr %t2406
  %r2407 = load i64, ptr %t2402
  store i64 %r2407, ptr %t2408
  store i64 0, ptr %t2409
  %r2410 = load i64, ptr %t2408
  %r2411 = load i64, ptr %t2409
  %r2412 = icmp sgt i64 %r2410, %r2411
  %r2413 = zext i1 %r2412 to i64
  store i64 %r2413, ptr %t2414
  %r2415 = load i64, ptr %t2414
  %r2416 = icmp ne i64 %r2415, 0
  store i64 zeroinitializer, ptr %t2417
  br i1 %r2416, label %L2418, label %L2420
L2418:
  %r2421 = load i64, ptr %t2406
  store i64 %r2421, ptr %t2422
  %r2423 = load i64, ptr %t2422
  %r2424 = call i64 @rt_sv_obj(i64 %r2423)
  store i64 %r2424, ptr %t2425
  %r2426 = load i64, ptr %t2425
  store i64 %r2426, ptr %t2427
  %r2428 = load i64, ptr %t2427
  store i64 %r2428, ptr %t2429
  %r2430 = load i64, ptr %t2429
  %r2431 = load i64, ptr %t2402
  store i64 %r2431, ptr %t2432
  %r2433 = load i64, ptr %t2432
  %r2434 = call i64 @rt_s_reserve(i64 %r2430,i64 %r2433)
  store i64 %r2434, ptr %t2435
  %r2436 = load i64, ptr %t2427
  store i64 %r2436, ptr %t2437
  store i64 16, ptr %t2438
  %r2439 = load i64, ptr %t2437
  %r2440 = load i64, ptr %t2438
  %r2441 = call i64 @rt_wadd(i64 %r2439, i64 %r2440, i64 7)
  store i64 %r2441, ptr %t2442
  %r2443 = load i64, ptr %t2442
  %r2444 = call i64 @rt_peek(i64 %r2443)
  store i64 %r2444, ptr %t2445
  %r2446 = load i64, ptr %t2445
  %r2447 = load i64, ptr %t2392
  store i64 %r2447, ptr %t2448
  %r2449 = load i64, ptr %t2448
  %r2450 = call i64 @rt_sv_obj(i64 %r2449)
  store i64 %r2450, ptr %t2451
  store i64 16, ptr %t2452
  %r2453 = load i64, ptr %t2451
  %r2454 = load i64, ptr %t2452
  %r2455 = call i64 @rt_wadd(i64 %r2453, i64 %r2454, i64 7)
  store i64 %r2455, ptr %t2456
  %r2457 = load i64, ptr %t2456
  %r2458 = call i64 @rt_peek(i64 %r2457)
  store i64 %r2458, ptr %t2459
  %r2460 = load i64, ptr %t2459
  %r2461 = load i64, ptr %t2402
  store i64 %r2461, ptr %t2462
  %r2463 = load i64, ptr %t2462
  %r2464 = load i64, ptr %t2445
  %r2465 = load i64, ptr %t2459
  %r2466 = load i64, ptr %t2462
  %r2467 = call i64 @memcpy(i64 %r2464, i64 %r2465, i64 %r2466)
  store i64 %r2467, ptr %t2468
  %r2469 = load i64, ptr %t2427
  store i64 %r2469, ptr %t2470
  %r2471 = load i64, ptr %t2470
  %r2472 = load i64, ptr %t2402
  store i64 %r2472, ptr %t2473
  %r2474 = load i64, ptr %t2473
  %r2475 = call i64 @rt_poke(i64 %r2471,i64 %r2474)
  store i64 %r2475, ptr %t2476
  store i64 0, ptr %t2417
  br label %L2420
L2420:
  %r2477 = load i64, ptr %t2406
  store i64 %r2477, ptr %t2478
  %r2479 = load i64, ptr %t2478
  ret i64 %r2479
}
define i64 @rt_str_push_byte(i64 %a56,i64 %a57) {
entry:
  %t2480 = alloca i64
  %t2481 = alloca i64
  %t2483 = alloca i64
  %t2486 = alloca i64
  %t2488 = alloca i64
  %t2490 = alloca i64
  %t2493 = alloca i64
  %t2495 = alloca i64
  %t2497 = alloca i64
  %t2500 = alloca i64
  %t2501 = alloca i64
  %t2505 = alloca i64
  %t2508 = alloca i64
  %t2510 = alloca i64
  %t2511 = alloca i64
  %t2515 = alloca i64
  %t2518 = alloca i64
  %t2520 = alloca i64
  %t2524 = alloca i64
  %t2527 = alloca i64
  %t2530 = alloca i64
  %t2532 = alloca i64
  %t2535 = alloca i64
  %t2536 = alloca i64
  %t2540 = alloca i64
  %t2543 = alloca i64
  %t2544 = alloca i64
  store i64 %a56, ptr %t2480
  store i64 %a57, ptr %t2481
  %r2482 = load i64, ptr %t2480
  store i64 %r2482, ptr %t2483
  %r2484 = load i64, ptr %t2483
  %r2485 = call i64 @rt_sv_obj(i64 %r2484)
  store i64 %r2485, ptr %t2486
  %r2487 = load i64, ptr %t2486
  store i64 %r2487, ptr %t2488
  %r2489 = load i64, ptr %t2488
  store i64 %r2489, ptr %t2490
  %r2491 = load i64, ptr %t2490
  %r2492 = call i64 @rt_peek(i64 %r2491)
  store i64 %r2492, ptr %t2493
  %r2494 = load i64, ptr %t2493
  store i64 %r2494, ptr %t2495
  %r2496 = load i64, ptr %t2488
  store i64 %r2496, ptr %t2497
  %r2498 = load i64, ptr %t2497
  %r2499 = load i64, ptr %t2495
  store i64 %r2499, ptr %t2500
  store i64 1, ptr %t2501
  %r2502 = load i64, ptr %t2500
  %r2503 = load i64, ptr %t2501
  %r2504 = call i64 @rt_wadd(i64 %r2502, i64 %r2503, i64 7)
  store i64 %r2504, ptr %t2505
  %r2506 = load i64, ptr %t2505
  %r2507 = call i64 @rt_s_reserve(i64 %r2498,i64 %r2506)
  store i64 %r2507, ptr %t2508
  %r2509 = load i64, ptr %t2488
  store i64 %r2509, ptr %t2510
  store i64 16, ptr %t2511
  %r2512 = load i64, ptr %t2510
  %r2513 = load i64, ptr %t2511
  %r2514 = call i64 @rt_wadd(i64 %r2512, i64 %r2513, i64 7)
  store i64 %r2514, ptr %t2515
  %r2516 = load i64, ptr %t2515
  %r2517 = call i64 @rt_peek(i64 %r2516)
  store i64 %r2517, ptr %t2518
  %r2519 = load i64, ptr %t2495
  store i64 %r2519, ptr %t2520
  %r2521 = load i64, ptr %t2518
  %r2522 = load i64, ptr %t2520
  %r2523 = call i64 @rt_wadd(i64 %r2521, i64 %r2522, i64 7)
  store i64 %r2523, ptr %t2524
  %r2525 = load i64, ptr %t2524
  %r2526 = load i64, ptr %t2481
  store i64 %r2526, ptr %t2527
  %r2528 = load i64, ptr %t2527
  %r2529 = call i64 @rt_poke8(i64 %r2525,i64 %r2528)
  store i64 %r2529, ptr %t2530
  %r2531 = load i64, ptr %t2488
  store i64 %r2531, ptr %t2532
  %r2533 = load i64, ptr %t2532
  %r2534 = load i64, ptr %t2495
  store i64 %r2534, ptr %t2535
  store i64 1, ptr %t2536
  %r2537 = load i64, ptr %t2535
  %r2538 = load i64, ptr %t2536
  %r2539 = call i64 @rt_wadd(i64 %r2537, i64 %r2538, i64 7)
  store i64 %r2539, ptr %t2540
  %r2541 = load i64, ptr %t2540
  %r2542 = call i64 @rt_poke(i64 %r2533,i64 %r2541)
  store i64 %r2542, ptr %t2543
  store i64 0, ptr %t2544
  %r2545 = load i64, ptr %t2544
  ret i64 %r2545
}
define i64 @rt_str_push_char(i64 %a58,i64 %a59) {
entry:
  %t2546 = alloca i64
  %t2547 = alloca i64
  %t2549 = alloca i64
  %t2550 = alloca i64
  %t2555 = alloca i64
  %t2563 = alloca i64
  %t2566 = alloca i64
  %t2569 = alloca i64
  %t2571 = alloca i64
  %t2572 = alloca i64
  %t2577 = alloca i64
  %t2585 = alloca i64
  %t2587 = alloca i64
  %t2589 = alloca i64
  %t2590 = alloca i64
  %t2594 = alloca i64
  %t2598 = alloca i64
  %t2601 = alloca i64
  %t2603 = alloca i64
  %t2605 = alloca i64
  %t2607 = alloca i64
  %t2608 = alloca i64
  %t2612 = alloca i64
  %t2616 = alloca i64
  %t2619 = alloca i64
  %t2621 = alloca i64
  %t2622 = alloca i64
  %t2627 = alloca i64
  %t2635 = alloca i64
  %t2637 = alloca i64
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
  %t2745 = alloca i64
  %t2749 = alloca i64
  %t2753 = alloca i64
  %t2756 = alloca i64
  %t2758 = alloca i64
  %t2760 = alloca i64
  %t2762 = alloca i64
  %t2763 = alloca i64
  %t2767 = alloca i64
  %t2771 = alloca i64
  %t2774 = alloca i64
  %t2630 = alloca i64
  %t2580 = alloca i64
  %t2558 = alloca i64
  %t2777 = alloca i64
  store i64 %a58, ptr %t2546
  store i64 %a59, ptr %t2547
  %r2548 = load i64, ptr %t2547
  store i64 %r2548, ptr %t2549
  store i64 128, ptr %t2550
  %r2551 = load i64, ptr %t2549
  %r2552 = load i64, ptr %t2550
  %r2553 = icmp slt i64 %r2551, %r2552
  %r2554 = zext i1 %r2553 to i64
  store i64 %r2554, ptr %t2555
  %r2556 = load i64, ptr %t2555
  %r2557 = icmp ne i64 %r2556, 0
  store i64 zeroinitializer, ptr %t2558
  br i1 %r2557, label %L2559, label %L2560
L2559:
  %r2562 = load i64, ptr %t2546
  store i64 %r2562, ptr %t2563
  %r2564 = load i64, ptr %t2563
  %r2565 = load i64, ptr %t2547
  store i64 %r2565, ptr %t2566
  %r2567 = load i64, ptr %t2566
  %r2568 = call i64 @rt_str_push_byte(i64 %r2564,i64 %r2567)
  store i64 %r2568, ptr %t2569
  store i64 0, ptr %t2558
  br label %L2561
L2560:
  %r2570 = load i64, ptr %t2547
  store i64 %r2570, ptr %t2571
  store i64 2048, ptr %t2572
  %r2573 = load i64, ptr %t2571
  %r2574 = load i64, ptr %t2572
  %r2575 = icmp slt i64 %r2573, %r2574
  %r2576 = zext i1 %r2575 to i64
  store i64 %r2576, ptr %t2577
  %r2578 = load i64, ptr %t2577
  %r2579 = icmp ne i64 %r2578, 0
  store i64 zeroinitializer, ptr %t2580
  br i1 %r2579, label %L2581, label %L2582
L2581:
  %r2584 = load i64, ptr %t2546
  store i64 %r2584, ptr %t2585
  %r2586 = load i64, ptr %t2585
  store i64 192, ptr %t2587
  %r2588 = load i64, ptr %t2547
  store i64 %r2588, ptr %t2589
  store i64 64, ptr %t2590
  %r2591 = load i64, ptr %t2589
  %r2592 = load i64, ptr %t2590
  %r2593 = call i64 @rt_wquotient(i64 %r2591, i64 %r2592, i64 7)
  store i64 %r2593, ptr %t2594
  %r2595 = load i64, ptr %t2587
  %r2596 = load i64, ptr %t2594
  %r2597 = call i64 @rt_wadd(i64 %r2595, i64 %r2596, i64 7)
  store i64 %r2597, ptr %t2598
  %r2599 = load i64, ptr %t2598
  %r2600 = call i64 @rt_str_push_byte(i64 %r2586,i64 %r2599)
  store i64 %r2600, ptr %t2601
  %r2602 = load i64, ptr %t2546
  store i64 %r2602, ptr %t2603
  %r2604 = load i64, ptr %t2603
  store i64 128, ptr %t2605
  %r2606 = load i64, ptr %t2547
  store i64 %r2606, ptr %t2607
  store i64 64, ptr %t2608
  %r2609 = load i64, ptr %t2607
  %r2610 = load i64, ptr %t2608
  %r2611 = call i64 @rt_wremainder(i64 %r2609, i64 %r2610, i64 7)
  store i64 %r2611, ptr %t2612
  %r2613 = load i64, ptr %t2605
  %r2614 = load i64, ptr %t2612
  %r2615 = call i64 @rt_wadd(i64 %r2613, i64 %r2614, i64 7)
  store i64 %r2615, ptr %t2616
  %r2617 = load i64, ptr %t2616
  %r2618 = call i64 @rt_str_push_byte(i64 %r2604,i64 %r2617)
  store i64 %r2618, ptr %t2619
  store i64 0, ptr %t2580
  br label %L2583
L2582:
  %r2620 = load i64, ptr %t2547
  store i64 %r2620, ptr %t2621
  store i64 65536, ptr %t2622
  %r2623 = load i64, ptr %t2621
  %r2624 = load i64, ptr %t2622
  %r2625 = icmp slt i64 %r2623, %r2624
  %r2626 = zext i1 %r2625 to i64
  store i64 %r2626, ptr %t2627
  %r2628 = load i64, ptr %t2627
  %r2629 = icmp ne i64 %r2628, 0
  store i64 zeroinitializer, ptr %t2630
  br i1 %r2629, label %L2631, label %L2632
L2631:
  %r2634 = load i64, ptr %t2546
  store i64 %r2634, ptr %t2635
  %r2636 = load i64, ptr %t2635
  store i64 224, ptr %t2637
  %r2638 = load i64, ptr %t2547
  store i64 %r2638, ptr %t2639
  store i64 4096, ptr %t2640
  %r2641 = load i64, ptr %t2639
  %r2642 = load i64, ptr %t2640
  %r2643 = call i64 @rt_wquotient(i64 %r2641, i64 %r2642, i64 7)
  store i64 %r2643, ptr %t2644
  %r2645 = load i64, ptr %t2637
  %r2646 = load i64, ptr %t2644
  %r2647 = call i64 @rt_wadd(i64 %r2645, i64 %r2646, i64 7)
  store i64 %r2647, ptr %t2648
  %r2649 = load i64, ptr %t2648
  %r2650 = call i64 @rt_str_push_byte(i64 %r2636,i64 %r2649)
  store i64 %r2650, ptr %t2651
  %r2652 = load i64, ptr %t2546
  store i64 %r2652, ptr %t2653
  %r2654 = load i64, ptr %t2653
  store i64 128, ptr %t2655
  %r2656 = load i64, ptr %t2547
  store i64 %r2656, ptr %t2657
  store i64 64, ptr %t2658
  %r2659 = load i64, ptr %t2657
  %r2660 = load i64, ptr %t2658
  %r2661 = call i64 @rt_wquotient(i64 %r2659, i64 %r2660, i64 7)
  store i64 %r2661, ptr %t2662
  store i64 64, ptr %t2663
  %r2664 = load i64, ptr %t2662
  %r2665 = load i64, ptr %t2663
  %r2666 = call i64 @rt_wremainder(i64 %r2664, i64 %r2665, i64 7)
  store i64 %r2666, ptr %t2667
  %r2668 = load i64, ptr %t2655
  %r2669 = load i64, ptr %t2667
  %r2670 = call i64 @rt_wadd(i64 %r2668, i64 %r2669, i64 7)
  store i64 %r2670, ptr %t2671
  %r2672 = load i64, ptr %t2671
  %r2673 = call i64 @rt_str_push_byte(i64 %r2654,i64 %r2672)
  store i64 %r2673, ptr %t2674
  %r2675 = load i64, ptr %t2546
  store i64 %r2675, ptr %t2676
  %r2677 = load i64, ptr %t2676
  store i64 128, ptr %t2678
  %r2679 = load i64, ptr %t2547
  store i64 %r2679, ptr %t2680
  store i64 64, ptr %t2681
  %r2682 = load i64, ptr %t2680
  %r2683 = load i64, ptr %t2681
  %r2684 = call i64 @rt_wremainder(i64 %r2682, i64 %r2683, i64 7)
  store i64 %r2684, ptr %t2685
  %r2686 = load i64, ptr %t2678
  %r2687 = load i64, ptr %t2685
  %r2688 = call i64 @rt_wadd(i64 %r2686, i64 %r2687, i64 7)
  store i64 %r2688, ptr %t2689
  %r2690 = load i64, ptr %t2689
  %r2691 = call i64 @rt_str_push_byte(i64 %r2677,i64 %r2690)
  store i64 %r2691, ptr %t2692
  store i64 0, ptr %t2630
  br label %L2633
L2632:
  %r2693 = load i64, ptr %t2546
  store i64 %r2693, ptr %t2694
  %r2695 = load i64, ptr %t2694
  store i64 240, ptr %t2696
  %r2697 = load i64, ptr %t2547
  store i64 %r2697, ptr %t2698
  store i64 262144, ptr %t2699
  %r2700 = load i64, ptr %t2698
  %r2701 = load i64, ptr %t2699
  %r2702 = call i64 @rt_wquotient(i64 %r2700, i64 %r2701, i64 7)
  store i64 %r2702, ptr %t2703
  %r2704 = load i64, ptr %t2696
  %r2705 = load i64, ptr %t2703
  %r2706 = call i64 @rt_wadd(i64 %r2704, i64 %r2705, i64 7)
  store i64 %r2706, ptr %t2707
  %r2708 = load i64, ptr %t2707
  %r2709 = call i64 @rt_str_push_byte(i64 %r2695,i64 %r2708)
  store i64 %r2709, ptr %t2710
  %r2711 = load i64, ptr %t2546
  store i64 %r2711, ptr %t2712
  %r2713 = load i64, ptr %t2712
  store i64 128, ptr %t2714
  %r2715 = load i64, ptr %t2547
  store i64 %r2715, ptr %t2716
  store i64 4096, ptr %t2717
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
  %r2734 = load i64, ptr %t2546
  store i64 %r2734, ptr %t2735
  %r2736 = load i64, ptr %t2735
  store i64 128, ptr %t2737
  %r2738 = load i64, ptr %t2547
  store i64 %r2738, ptr %t2739
  store i64 64, ptr %t2740
  %r2741 = load i64, ptr %t2739
  %r2742 = load i64, ptr %t2740
  %r2743 = call i64 @rt_wquotient(i64 %r2741, i64 %r2742, i64 7)
  store i64 %r2743, ptr %t2744
  store i64 64, ptr %t2745
  %r2746 = load i64, ptr %t2744
  %r2747 = load i64, ptr %t2745
  %r2748 = call i64 @rt_wremainder(i64 %r2746, i64 %r2747, i64 7)
  store i64 %r2748, ptr %t2749
  %r2750 = load i64, ptr %t2737
  %r2751 = load i64, ptr %t2749
  %r2752 = call i64 @rt_wadd(i64 %r2750, i64 %r2751, i64 7)
  store i64 %r2752, ptr %t2753
  %r2754 = load i64, ptr %t2753
  %r2755 = call i64 @rt_str_push_byte(i64 %r2736,i64 %r2754)
  store i64 %r2755, ptr %t2756
  %r2757 = load i64, ptr %t2546
  store i64 %r2757, ptr %t2758
  %r2759 = load i64, ptr %t2758
  store i64 128, ptr %t2760
  %r2761 = load i64, ptr %t2547
  store i64 %r2761, ptr %t2762
  store i64 64, ptr %t2763
  %r2764 = load i64, ptr %t2762
  %r2765 = load i64, ptr %t2763
  %r2766 = call i64 @rt_wremainder(i64 %r2764, i64 %r2765, i64 7)
  store i64 %r2766, ptr %t2767
  %r2768 = load i64, ptr %t2760
  %r2769 = load i64, ptr %t2767
  %r2770 = call i64 @rt_wadd(i64 %r2768, i64 %r2769, i64 7)
  store i64 %r2770, ptr %t2771
  %r2772 = load i64, ptr %t2771
  %r2773 = call i64 @rt_str_push_byte(i64 %r2759,i64 %r2772)
  store i64 %r2773, ptr %t2774
  store i64 0, ptr %t2630
  br label %L2633
L2633:
  %r2775 = load i64, ptr %t2630
  store i64 %r2775, ptr %t2580
  br label %L2583
L2583:
  %r2776 = load i64, ptr %t2580
  store i64 %r2776, ptr %t2558
  br label %L2561
L2561:
  store i64 0, ptr %t2777
  %r2778 = load i64, ptr %t2777
  ret i64 %r2778
}
define i64 @rt_str_len(i64 %a60) {
entry:
  %t2779 = alloca i64
  %t2781 = alloca i64
  %t2784 = alloca i64
  %t2787 = alloca i64
  store i64 %a60, ptr %t2779
  %r2780 = load i64, ptr %t2779
  store i64 %r2780, ptr %t2781
  %r2782 = load i64, ptr %t2781
  %r2783 = call i64 @rt_sv_obj(i64 %r2782)
  store i64 %r2783, ptr %t2784
  %r2785 = load i64, ptr %t2784
  %r2786 = call i64 @rt_peek(i64 %r2785)
  store i64 %r2786, ptr %t2787
  %r2788 = load i64, ptr %t2787
  ret i64 %r2788
}
define i64 @rt_s_append(i64 %a61,i64 %a62,i64 %a63) {
entry:
  %t2789 = alloca i64
  %t2790 = alloca i64
  %t2791 = alloca i64
  %t2793 = alloca i64
  %t2796 = alloca i64
  %t2798 = alloca i64
  %t2800 = alloca i64
  %t2803 = alloca i64
  %t2805 = alloca i64
  %t2807 = alloca i64
  %t2808 = alloca i64
  %t2813 = alloca i64
  %t2821 = alloca i64
  %t2824 = alloca i64
  %t2826 = alloca i64
  %t2830 = alloca i64
  %t2833 = alloca i64
  %t2835 = alloca i64
  %t2836 = alloca i64
  %t2840 = alloca i64
  %t2843 = alloca i64
  %t2845 = alloca i64
  %t2849 = alloca i64
  %t2852 = alloca i64
  %t2855 = alloca i64
  %t2861 = alloca i64
  %t2816 = alloca i64
  %t2863 = alloca i64
  %t2866 = alloca i64
  %t2868 = alloca i64
  %t2872 = alloca i64
  %t2875 = alloca i64
  store i64 %a61, ptr %t2789
  store i64 %a62, ptr %t2790
  store i64 %a63, ptr %t2791
  %r2792 = load i64, ptr %t2789
  store i64 %r2792, ptr %t2793
  %r2794 = load i64, ptr %t2793
  %r2795 = call i64 @rt_sv_obj(i64 %r2794)
  store i64 %r2795, ptr %t2796
  %r2797 = load i64, ptr %t2796
  store i64 %r2797, ptr %t2798
  %r2799 = load i64, ptr %t2798
  store i64 %r2799, ptr %t2800
  %r2801 = load i64, ptr %t2800
  %r2802 = call i64 @rt_peek(i64 %r2801)
  store i64 %r2802, ptr %t2803
  %r2804 = load i64, ptr %t2803
  store i64 %r2804, ptr %t2805
  %r2806 = load i64, ptr %t2791
  store i64 %r2806, ptr %t2807
  store i64 0, ptr %t2808
  %r2809 = load i64, ptr %t2807
  %r2810 = load i64, ptr %t2808
  %r2811 = icmp sgt i64 %r2809, %r2810
  %r2812 = zext i1 %r2811 to i64
  store i64 %r2812, ptr %t2813
  %r2814 = load i64, ptr %t2813
  %r2815 = icmp ne i64 %r2814, 0
  store i64 zeroinitializer, ptr %t2816
  br i1 %r2815, label %L2817, label %L2819
L2817:
  %r2820 = load i64, ptr %t2798
  store i64 %r2820, ptr %t2821
  %r2822 = load i64, ptr %t2821
  %r2823 = load i64, ptr %t2805
  store i64 %r2823, ptr %t2824
  %r2825 = load i64, ptr %t2791
  store i64 %r2825, ptr %t2826
  %r2827 = load i64, ptr %t2824
  %r2828 = load i64, ptr %t2826
  %r2829 = call i64 @rt_wadd(i64 %r2827, i64 %r2828, i64 7)
  store i64 %r2829, ptr %t2830
  %r2831 = load i64, ptr %t2830
  %r2832 = call i64 @rt_s_reserve(i64 %r2822,i64 %r2831)
  store i64 %r2832, ptr %t2833
  %r2834 = load i64, ptr %t2798
  store i64 %r2834, ptr %t2835
  store i64 16, ptr %t2836
  %r2837 = load i64, ptr %t2835
  %r2838 = load i64, ptr %t2836
  %r2839 = call i64 @rt_wadd(i64 %r2837, i64 %r2838, i64 7)
  store i64 %r2839, ptr %t2840
  %r2841 = load i64, ptr %t2840
  %r2842 = call i64 @rt_peek(i64 %r2841)
  store i64 %r2842, ptr %t2843
  %r2844 = load i64, ptr %t2805
  store i64 %r2844, ptr %t2845
  %r2846 = load i64, ptr %t2843
  %r2847 = load i64, ptr %t2845
  %r2848 = call i64 @rt_wadd(i64 %r2846, i64 %r2847, i64 7)
  store i64 %r2848, ptr %t2849
  %r2850 = load i64, ptr %t2849
  %r2851 = load i64, ptr %t2790
  store i64 %r2851, ptr %t2852
  %r2853 = load i64, ptr %t2852
  %r2854 = load i64, ptr %t2791
  store i64 %r2854, ptr %t2855
  %r2856 = load i64, ptr %t2855
  %r2857 = load i64, ptr %t2849
  %r2858 = load i64, ptr %t2852
  %r2859 = load i64, ptr %t2855
  %r2860 = call i64 @memcpy(i64 %r2857, i64 %r2858, i64 %r2859)
  store i64 %r2860, ptr %t2861
  store i64 0, ptr %t2816
  br label %L2819
L2819:
  %r2862 = load i64, ptr %t2798
  store i64 %r2862, ptr %t2863
  %r2864 = load i64, ptr %t2863
  %r2865 = load i64, ptr %t2805
  store i64 %r2865, ptr %t2866
  %r2867 = load i64, ptr %t2791
  store i64 %r2867, ptr %t2868
  %r2869 = load i64, ptr %t2866
  %r2870 = load i64, ptr %t2868
  %r2871 = call i64 @rt_wadd(i64 %r2869, i64 %r2870, i64 7)
  store i64 %r2871, ptr %t2872
  %r2873 = load i64, ptr %t2872
  %r2874 = call i64 @rt_poke(i64 %r2864,i64 %r2873)
  store i64 %r2874, ptr %t2875
  ret i64 0
}
define i64 @rt_str_push_handle(i64 %a64,i64 %a65) {
entry:
  %t2876 = alloca i64
  %t2877 = alloca i64
  %t2879 = alloca i64
  %t2882 = alloca i64
  %t2885 = alloca i64
  %t2887 = alloca i64
  %t2889 = alloca i64
  %t2892 = alloca i64
  %t2894 = alloca i64
  %t2896 = alloca i64
  %t2899 = alloca i64
  %t2901 = alloca i64
  %t2903 = alloca i64
  %t2904 = alloca i64
  %t2909 = alloca i64
  %t2917 = alloca i64
  %t2920 = alloca i64
  %t2922 = alloca i64
  %t2926 = alloca i64
  %t2929 = alloca i64
  %t2931 = alloca i64
  %t2932 = alloca i64
  %t2936 = alloca i64
  %t2939 = alloca i64
  %t2941 = alloca i64
  %t2945 = alloca i64
  %t2948 = alloca i64
  %t2951 = alloca i64
  %t2952 = alloca i64
  %t2956 = alloca i64
  %t2959 = alloca i64
  %t2962 = alloca i64
  %t2968 = alloca i64
  %t2912 = alloca i64
  %t2970 = alloca i64
  %t2973 = alloca i64
  %t2975 = alloca i64
  %t2979 = alloca i64
  %t2982 = alloca i64
  %t2983 = alloca i64
  store i64 %a64, ptr %t2876
  store i64 %a65, ptr %t2877
  %r2878 = load i64, ptr %t2877
  store i64 %r2878, ptr %t2879
  %r2880 = load i64, ptr %t2879
  %r2881 = call i64 @rt_sv_obj(i64 %r2880)
  store i64 %r2881, ptr %t2882
  %r2883 = load i64, ptr %t2882
  %r2884 = call i64 @rt_peek(i64 %r2883)
  store i64 %r2884, ptr %t2885
  %r2886 = load i64, ptr %t2885
  store i64 %r2886, ptr %t2887
  %r2888 = load i64, ptr %t2876
  store i64 %r2888, ptr %t2889
  %r2890 = load i64, ptr %t2889
  %r2891 = call i64 @rt_sv_obj(i64 %r2890)
  store i64 %r2891, ptr %t2892
  %r2893 = load i64, ptr %t2892
  store i64 %r2893, ptr %t2894
  %r2895 = load i64, ptr %t2894
  store i64 %r2895, ptr %t2896
  %r2897 = load i64, ptr %t2896
  %r2898 = call i64 @rt_peek(i64 %r2897)
  store i64 %r2898, ptr %t2899
  %r2900 = load i64, ptr %t2899
  store i64 %r2900, ptr %t2901
  %r2902 = load i64, ptr %t2887
  store i64 %r2902, ptr %t2903
  store i64 0, ptr %t2904
  %r2905 = load i64, ptr %t2903
  %r2906 = load i64, ptr %t2904
  %r2907 = icmp sgt i64 %r2905, %r2906
  %r2908 = zext i1 %r2907 to i64
  store i64 %r2908, ptr %t2909
  %r2910 = load i64, ptr %t2909
  %r2911 = icmp ne i64 %r2910, 0
  store i64 zeroinitializer, ptr %t2912
  br i1 %r2911, label %L2913, label %L2915
L2913:
  %r2916 = load i64, ptr %t2894
  store i64 %r2916, ptr %t2917
  %r2918 = load i64, ptr %t2917
  %r2919 = load i64, ptr %t2901
  store i64 %r2919, ptr %t2920
  %r2921 = load i64, ptr %t2887
  store i64 %r2921, ptr %t2922
  %r2923 = load i64, ptr %t2920
  %r2924 = load i64, ptr %t2922
  %r2925 = call i64 @rt_wadd(i64 %r2923, i64 %r2924, i64 7)
  store i64 %r2925, ptr %t2926
  %r2927 = load i64, ptr %t2926
  %r2928 = call i64 @rt_s_reserve(i64 %r2918,i64 %r2927)
  store i64 %r2928, ptr %t2929
  %r2930 = load i64, ptr %t2894
  store i64 %r2930, ptr %t2931
  store i64 16, ptr %t2932
  %r2933 = load i64, ptr %t2931
  %r2934 = load i64, ptr %t2932
  %r2935 = call i64 @rt_wadd(i64 %r2933, i64 %r2934, i64 7)
  store i64 %r2935, ptr %t2936
  %r2937 = load i64, ptr %t2936
  %r2938 = call i64 @rt_peek(i64 %r2937)
  store i64 %r2938, ptr %t2939
  %r2940 = load i64, ptr %t2901
  store i64 %r2940, ptr %t2941
  %r2942 = load i64, ptr %t2939
  %r2943 = load i64, ptr %t2941
  %r2944 = call i64 @rt_wadd(i64 %r2942, i64 %r2943, i64 7)
  store i64 %r2944, ptr %t2945
  %r2946 = load i64, ptr %t2945
  %r2947 = load i64, ptr %t2877
  store i64 %r2947, ptr %t2948
  %r2949 = load i64, ptr %t2948
  %r2950 = call i64 @rt_sv_obj(i64 %r2949)
  store i64 %r2950, ptr %t2951
  store i64 16, ptr %t2952
  %r2953 = load i64, ptr %t2951
  %r2954 = load i64, ptr %t2952
  %r2955 = call i64 @rt_wadd(i64 %r2953, i64 %r2954, i64 7)
  store i64 %r2955, ptr %t2956
  %r2957 = load i64, ptr %t2956
  %r2958 = call i64 @rt_peek(i64 %r2957)
  store i64 %r2958, ptr %t2959
  %r2960 = load i64, ptr %t2959
  %r2961 = load i64, ptr %t2887
  store i64 %r2961, ptr %t2962
  %r2963 = load i64, ptr %t2962
  %r2964 = load i64, ptr %t2945
  %r2965 = load i64, ptr %t2959
  %r2966 = load i64, ptr %t2962
  %r2967 = call i64 @memcpy(i64 %r2964, i64 %r2965, i64 %r2966)
  store i64 %r2967, ptr %t2968
  store i64 0, ptr %t2912
  br label %L2915
L2915:
  %r2969 = load i64, ptr %t2894
  store i64 %r2969, ptr %t2970
  %r2971 = load i64, ptr %t2970
  %r2972 = load i64, ptr %t2901
  store i64 %r2972, ptr %t2973
  %r2974 = load i64, ptr %t2887
  store i64 %r2974, ptr %t2975
  %r2976 = load i64, ptr %t2973
  %r2977 = load i64, ptr %t2975
  %r2978 = call i64 @rt_wadd(i64 %r2976, i64 %r2977, i64 7)
  store i64 %r2978, ptr %t2979
  %r2980 = load i64, ptr %t2979
  %r2981 = call i64 @rt_poke(i64 %r2971,i64 %r2980)
  store i64 %r2981, ptr %t2982
  store i64 0, ptr %t2983
  %r2984 = load i64, ptr %t2983
  ret i64 %r2984
}
define i64 @rt_str_push_cstr(i64 %a66,i64 %a67) {
entry:
  %t2985 = alloca i64
  %t2986 = alloca i64
  %t2987 = alloca i64
  %t2989 = alloca i64
  %t2994 = alloca i64
  %t2996 = alloca i64
  %t3000 = alloca i64
  %t3003 = alloca i64
  %t3004 = alloca i64
  %t3009 = alloca i64
  %t3012 = alloca i64
  %t3016 = alloca i64
  %t3019 = alloca i64
  %t3022 = alloca i64
  %t3025 = alloca i64
  %t3028 = alloca i64
  %t3029 = alloca i64
  store i64 %a66, ptr %t2985
  store i64 %a67, ptr %t2986
  store i64 0, ptr %t2987
  %r2988 = load i64, ptr %t2987
  store i64 %r2988, ptr %t2989
  br label %L2990
L2990:
  %r2993 = load i64, ptr %t2986
  store i64 %r2993, ptr %t2994
  %r2995 = load i64, ptr %t2989
  store i64 %r2995, ptr %t2996
  %r2997 = load i64, ptr %t2994
  %r2998 = load i64, ptr %t2996
  %r2999 = call i64 @rt_wadd(i64 %r2997, i64 %r2998, i64 7)
  store i64 %r2999, ptr %t3000
  %r3001 = load i64, ptr %t3000
  %r3002 = call i64 @rt_peek8(i64 %r3001)
  store i64 %r3002, ptr %t3003
  store i64 0, ptr %t3004
  %r3005 = load i64, ptr %t3003
  %r3006 = load i64, ptr %t3004
  %r3007 = icmp ne i64 %r3005, %r3006
  %r3008 = zext i1 %r3007 to i64
  store i64 %r3008, ptr %t3009
  %r3010 = load i64, ptr %t3009
  %r3011 = icmp ne i64 %r3010, 0
  br i1 %r3011, label %L2991, label %L2992
L2991:
  store i64 1, ptr %t3012
  %r3013 = load i64, ptr %t2989
  %r3014 = load i64, ptr %t3012
  %r3015 = call i64 @rt_wadd(i64 %r3013, i64 %r3014, i64 7)
  store i64 %r3015, ptr %t3016
  %r3017 = load i64, ptr %t3016
  store i64 %r3017, ptr %t2989
  br label %L2990
L2992:
  %r3018 = load i64, ptr %t2985
  store i64 %r3018, ptr %t3019
  %r3020 = load i64, ptr %t3019
  %r3021 = load i64, ptr %t2986
  store i64 %r3021, ptr %t3022
  %r3023 = load i64, ptr %t3022
  %r3024 = load i64, ptr %t2989
  store i64 %r3024, ptr %t3025
  %r3026 = load i64, ptr %t3025
  %r3027 = call i64 @rt_s_append(i64 %r3020,i64 %r3023,i64 %r3026)
  store i64 %r3027, ptr %t3028
  store i64 0, ptr %t3029
  %r3030 = load i64, ptr %t3029
  ret i64 %r3030
}
define i64 @rt_push_digits(i64 %a68,i64 %a69) {
entry:
  %t3031 = alloca i64
  %t3032 = alloca i64
  %t3034 = alloca i64
  %t3035 = alloca i64
  %t3040 = alloca i64
  %t3048 = alloca i64
  %t3051 = alloca i64
  %t3052 = alloca i64
  %t3056 = alloca i64
  %t3059 = alloca i64
  %t3043 = alloca i64
  %t3061 = alloca i64
  %t3063 = alloca i64
  %t3065 = alloca i64
  %t3066 = alloca i64
  %t3070 = alloca i64
  %t3074 = alloca i64
  %t3077 = alloca i64
  store i64 %a68, ptr %t3031
  store i64 %a69, ptr %t3032
  %r3033 = load i64, ptr %t3032
  store i64 %r3033, ptr %t3034
  store i64 10, ptr %t3035
  %r3036 = load i64, ptr %t3034
  %r3037 = load i64, ptr %t3035
  %r3038 = icmp sge i64 %r3036, %r3037
  %r3039 = zext i1 %r3038 to i64
  store i64 %r3039, ptr %t3040
  %r3041 = load i64, ptr %t3040
  %r3042 = icmp ne i64 %r3041, 0
  store i64 zeroinitializer, ptr %t3043
  br i1 %r3042, label %L3044, label %L3046
L3044:
  %r3047 = load i64, ptr %t3031
  store i64 %r3047, ptr %t3048
  %r3049 = load i64, ptr %t3048
  %r3050 = load i64, ptr %t3032
  store i64 %r3050, ptr %t3051
  store i64 10, ptr %t3052
  %r3053 = load i64, ptr %t3051
  %r3054 = load i64, ptr %t3052
  %r3055 = call i64 @rt_wquotient(i64 %r3053, i64 %r3054, i64 7)
  store i64 %r3055, ptr %t3056
  %r3057 = load i64, ptr %t3056
  %r3058 = call i64 @rt_push_digits(i64 %r3049,i64 %r3057)
  store i64 %r3058, ptr %t3059
  store i64 0, ptr %t3043
  br label %L3046
L3046:
  %r3060 = load i64, ptr %t3031
  store i64 %r3060, ptr %t3061
  %r3062 = load i64, ptr %t3061
  store i64 48, ptr %t3063
  %r3064 = load i64, ptr %t3032
  store i64 %r3064, ptr %t3065
  store i64 10, ptr %t3066
  %r3067 = load i64, ptr %t3065
  %r3068 = load i64, ptr %t3066
  %r3069 = call i64 @rt_wremainder(i64 %r3067, i64 %r3068, i64 7)
  store i64 %r3069, ptr %t3070
  %r3071 = load i64, ptr %t3063
  %r3072 = load i64, ptr %t3070
  %r3073 = call i64 @rt_wadd(i64 %r3071, i64 %r3072, i64 7)
  store i64 %r3073, ptr %t3074
  %r3075 = load i64, ptr %t3074
  %r3076 = call i64 @rt_str_push_byte(i64 %r3062,i64 %r3075)
  store i64 %r3076, ptr %t3077
  ret i64 0
}
define i64 @rt_push_digits_neg(i64 %a70,i64 %a71) {
entry:
  %t3078 = alloca i64
  %t3079 = alloca i64
  %t3081 = alloca i64
  %t3082 = alloca i64
  %t3087 = alloca i64
  %t3095 = alloca i64
  %t3098 = alloca i64
  %t3099 = alloca i64
  %t3103 = alloca i64
  %t3106 = alloca i64
  %t3090 = alloca i64
  %t3108 = alloca i64
  %t3110 = alloca i64
  %t3112 = alloca i64
  %t3113 = alloca i64
  %t3117 = alloca i64
  %t3121 = alloca i64
  %t3124 = alloca i64
  store i64 %a70, ptr %t3078
  store i64 %a71, ptr %t3079
  %r3080 = load i64, ptr %t3079
  store i64 %r3080, ptr %t3081
  store i64 -10, ptr %t3082
  %r3083 = load i64, ptr %t3081
  %r3084 = load i64, ptr %t3082
  %r3085 = icmp sle i64 %r3083, %r3084
  %r3086 = zext i1 %r3085 to i64
  store i64 %r3086, ptr %t3087
  %r3088 = load i64, ptr %t3087
  %r3089 = icmp ne i64 %r3088, 0
  store i64 zeroinitializer, ptr %t3090
  br i1 %r3089, label %L3091, label %L3093
L3091:
  %r3094 = load i64, ptr %t3078
  store i64 %r3094, ptr %t3095
  %r3096 = load i64, ptr %t3095
  %r3097 = load i64, ptr %t3079
  store i64 %r3097, ptr %t3098
  store i64 10, ptr %t3099
  %r3100 = load i64, ptr %t3098
  %r3101 = load i64, ptr %t3099
  %r3102 = call i64 @rt_wquotient(i64 %r3100, i64 %r3101, i64 7)
  store i64 %r3102, ptr %t3103
  %r3104 = load i64, ptr %t3103
  %r3105 = call i64 @rt_push_digits_neg(i64 %r3096,i64 %r3104)
  store i64 %r3105, ptr %t3106
  store i64 0, ptr %t3090
  br label %L3093
L3093:
  %r3107 = load i64, ptr %t3078
  store i64 %r3107, ptr %t3108
  %r3109 = load i64, ptr %t3108
  store i64 48, ptr %t3110
  %r3111 = load i64, ptr %t3079
  store i64 %r3111, ptr %t3112
  store i64 10, ptr %t3113
  %r3114 = load i64, ptr %t3112
  %r3115 = load i64, ptr %t3113
  %r3116 = call i64 @rt_wremainder(i64 %r3114, i64 %r3115, i64 7)
  store i64 %r3116, ptr %t3117
  %r3118 = load i64, ptr %t3110
  %r3119 = load i64, ptr %t3117
  %r3120 = call i64 @rt_wsub(i64 %r3118, i64 %r3119, i64 7)
  store i64 %r3120, ptr %t3121
  %r3122 = load i64, ptr %t3121
  %r3123 = call i64 @rt_str_push_byte(i64 %r3109,i64 %r3122)
  store i64 %r3123, ptr %t3124
  ret i64 0
}
define i64 @rt_push_digits_unsigned(i64 %a72,i64 %a73) {
entry:
  %t3125 = alloca i64
  %t3126 = alloca i64
  %t3128 = alloca i64
  %t3129 = alloca i64
  %t3134 = alloca i64
  %t3142 = alloca i64
  %t3145 = alloca i64
  %t3148 = alloca i64
  %t3137 = alloca i64
  %t3151 = alloca i64
  %t3155 = alloca i64
  %t3157 = alloca i64
  %t3159 = alloca i64
  %t3163 = alloca i64
  %t3165 = alloca i64
  %t3167 = alloca i64
  %t3170 = alloca i64
  %t3173 = alloca i64
  %t3175 = alloca i64
  %t3177 = alloca i64
  %t3179 = alloca i64
  %t3183 = alloca i64
  %t3186 = alloca i64
  store i64 %a72, ptr %t3125
  store i64 %a73, ptr %t3126
  %r3127 = load i64, ptr %t3126
  store i64 %r3127, ptr %t3128
  store i64 0, ptr %t3129
  %r3130 = load i64, ptr %t3128
  %r3131 = load i64, ptr %t3129
  %r3132 = icmp sge i64 %r3130, %r3131
  %r3133 = zext i1 %r3132 to i64
  store i64 %r3133, ptr %t3134
  %r3135 = load i64, ptr %t3134
  %r3136 = icmp ne i64 %r3135, 0
  store i64 zeroinitializer, ptr %t3137
  br i1 %r3136, label %L3138, label %L3140
L3138:
  %r3141 = load i64, ptr %t3125
  store i64 %r3141, ptr %t3142
  %r3143 = load i64, ptr %t3142
  %r3144 = load i64, ptr %t3126
  store i64 %r3144, ptr %t3145
  %r3146 = load i64, ptr %t3145
  %r3147 = call i64 @rt_push_digits(i64 %r3143,i64 %r3146)
  store i64 %r3147, ptr %t3148
  ret i64 0
L3149:
  store i64 0, ptr %t3137
  br label %L3140
L3140:
  %r3150 = load i64, ptr %t3126
  store i64 %r3150, ptr %t3151
  %r3152 = load i64, ptr %t3151
  %r3153 = load i64, ptr %t3151
  %r3154 = call i64 @tr_udiv10(i64 %r3153)
  store i64 %r3154, ptr %t3155
  %r3156 = load i64, ptr %t3155
  store i64 %r3156, ptr %t3157
  %r3158 = load i64, ptr %t3126
  store i64 %r3158, ptr %t3159
  %r3160 = load i64, ptr %t3159
  %r3161 = load i64, ptr %t3159
  %r3162 = call i64 @tr_urem10(i64 %r3161)
  store i64 %r3162, ptr %t3163
  %r3164 = load i64, ptr %t3163
  store i64 %r3164, ptr %t3165
  %r3166 = load i64, ptr %t3125
  store i64 %r3166, ptr %t3167
  %r3168 = load i64, ptr %t3167
  %r3169 = load i64, ptr %t3157
  store i64 %r3169, ptr %t3170
  %r3171 = load i64, ptr %t3170
  %r3172 = call i64 @rt_push_digits(i64 %r3168,i64 %r3171)
  store i64 %r3172, ptr %t3173
  %r3174 = load i64, ptr %t3125
  store i64 %r3174, ptr %t3175
  %r3176 = load i64, ptr %t3175
  store i64 48, ptr %t3177
  %r3178 = load i64, ptr %t3165
  store i64 %r3178, ptr %t3179
  %r3180 = load i64, ptr %t3177
  %r3181 = load i64, ptr %t3179
  %r3182 = call i64 @rt_wadd(i64 %r3180, i64 %r3181, i64 7)
  store i64 %r3182, ptr %t3183
  %r3184 = load i64, ptr %t3183
  %r3185 = call i64 @rt_str_push_byte(i64 %r3176,i64 %r3184)
  store i64 %r3185, ptr %t3186
  ret i64 0
}
define i64 @rt_str_push_value(i64 %a74,i64 %a75,i64 %a76) {
entry:
  %t3187 = alloca i64
  %t3188 = alloca i64
  %t3189 = alloca i64
  %t3191 = alloca i64
  %t3192 = alloca i64
  %t3197 = alloca i64
  %t3205 = alloca i64
  %t3208 = alloca i64
  %t3211 = alloca i64
  %t3200 = alloca i64
  %t3215 = alloca i64
  %t3216 = alloca i64
  %t3221 = alloca i64
  %t3229 = alloca i64
  %t3232 = alloca i64
  %t3235 = alloca i64
  %t3224 = alloca i64
  %t3239 = alloca i64
  %t3240 = alloca i64
  %t3245 = alloca i64
  %t3253 = alloca i64
  %t3254 = alloca i64
  %t3259 = alloca i64
  %t3267 = alloca i64
  %t3269 = alloca i64
  %t3272 = alloca i64
  %t3274 = alloca i64
  %t3276 = alloca i64
  %t3279 = alloca i64
  %t3281 = alloca i64
  %t3283 = alloca i64
  %t3286 = alloca i64
  %t3288 = alloca i64
  %t3290 = alloca i64
  %t3293 = alloca i64
  %t3295 = alloca i64
  %t3297 = alloca i64
  %t3300 = alloca i64
  %t3302 = alloca i64
  %t3304 = alloca i64
  %t3307 = alloca i64
  %t3309 = alloca i64
  %t3311 = alloca i64
  %t3314 = alloca i64
  %t3316 = alloca i64
  %t3318 = alloca i64
  %t3321 = alloca i64
  %t3323 = alloca i64
  %t3325 = alloca i64
  %t3328 = alloca i64
  %t3262 = alloca i64
  %t3329 = alloca i64
  %t3248 = alloca i64
  %t3333 = alloca i64
  %t3334 = alloca i64
  %t3339 = alloca i64
  %t3347 = alloca i64
  %t3350 = alloca i64
  %t3353 = alloca i64
  %t3354 = alloca i64
  %t3342 = alloca i64
  %t3358 = alloca i64
  %t3359 = alloca i64
  %t3364 = alloca i64
  %t3372 = alloca i64
  %t3374 = alloca i64
  %t3377 = alloca i64
  %t3379 = alloca i64
  %t3382 = alloca i64
  %t3385 = alloca i64
  %t3386 = alloca i64
  %t3367 = alloca i64
  %t3390 = alloca i64
  %t3393 = alloca i64
  %t3396 = alloca i64
  %t3397 = alloca i64
  store i64 %a74, ptr %t3187
  store i64 %a75, ptr %t3188
  store i64 %a76, ptr %t3189
  %r3190 = load i64, ptr %t3188
  store i64 %r3190, ptr %t3191
  store i64 3, ptr %t3192
  %r3193 = load i64, ptr %t3191
  %r3194 = load i64, ptr %t3192
  %r3195 = icmp eq i64 %r3193, %r3194
  %r3196 = zext i1 %r3195 to i64
  store i64 %r3196, ptr %t3197
  %r3198 = load i64, ptr %t3197
  %r3199 = icmp ne i64 %r3198, 0
  store i64 zeroinitializer, ptr %t3200
  br i1 %r3199, label %L3201, label %L3203
L3201:
  %r3204 = load i64, ptr %t3187
  store i64 %r3204, ptr %t3205
  %r3206 = load i64, ptr %t3205
  %r3207 = load i64, ptr %t3189
  store i64 %r3207, ptr %t3208
  %r3209 = load i64, ptr %t3208
  %r3210 = call i64 @rt_str_push_handle(i64 %r3206,i64 %r3209)
  store i64 %r3210, ptr %t3211
  %r3212 = load i64, ptr %t3211
  ret i64 %r3212
L3213:
  store i64 0, ptr %t3200
  br label %L3203
L3203:
  %r3214 = load i64, ptr %t3188
  store i64 %r3214, ptr %t3215
  store i64 2, ptr %t3216
  %r3217 = load i64, ptr %t3215
  %r3218 = load i64, ptr %t3216
  %r3219 = icmp eq i64 %r3217, %r3218
  %r3220 = zext i1 %r3219 to i64
  store i64 %r3220, ptr %t3221
  %r3222 = load i64, ptr %t3221
  %r3223 = icmp ne i64 %r3222, 0
  store i64 zeroinitializer, ptr %t3224
  br i1 %r3223, label %L3225, label %L3227
L3225:
  %r3228 = load i64, ptr %t3187
  store i64 %r3228, ptr %t3229
  %r3230 = load i64, ptr %t3229
  %r3231 = load i64, ptr %t3189
  store i64 %r3231, ptr %t3232
  %r3233 = load i64, ptr %t3232
  %r3234 = call i64 @rt_str_push_char(i64 %r3230,i64 %r3233)
  store i64 %r3234, ptr %t3235
  %r3236 = load i64, ptr %t3235
  ret i64 %r3236
L3237:
  store i64 0, ptr %t3224
  br label %L3227
L3227:
  %r3238 = load i64, ptr %t3188
  store i64 %r3238, ptr %t3239
  store i64 1, ptr %t3240
  %r3241 = load i64, ptr %t3239
  %r3242 = load i64, ptr %t3240
  %r3243 = icmp eq i64 %r3241, %r3242
  %r3244 = zext i1 %r3243 to i64
  store i64 %r3244, ptr %t3245
  %r3246 = load i64, ptr %t3245
  %r3247 = icmp ne i64 %r3246, 0
  store i64 zeroinitializer, ptr %t3248
  br i1 %r3247, label %L3249, label %L3251
L3249:
  %r3252 = load i64, ptr %t3189
  store i64 %r3252, ptr %t3253
  store i64 0, ptr %t3254
  %r3255 = load i64, ptr %t3253
  %r3256 = load i64, ptr %t3254
  %r3257 = icmp ne i64 %r3255, %r3256
  %r3258 = zext i1 %r3257 to i64
  store i64 %r3258, ptr %t3259
  %r3260 = load i64, ptr %t3259
  %r3261 = icmp ne i64 %r3260, 0
  store i64 zeroinitializer, ptr %t3262
  br i1 %r3261, label %L3263, label %L3264
L3263:
  %r3266 = load i64, ptr %t3187
  store i64 %r3266, ptr %t3267
  %r3268 = load i64, ptr %t3267
  store i64 116, ptr %t3269
  %r3270 = load i64, ptr %t3269
  %r3271 = call i64 @rt_str_push_byte(i64 %r3268,i64 %r3270)
  store i64 %r3271, ptr %t3272
  %r3273 = load i64, ptr %t3187
  store i64 %r3273, ptr %t3274
  %r3275 = load i64, ptr %t3274
  store i64 114, ptr %t3276
  %r3277 = load i64, ptr %t3276
  %r3278 = call i64 @rt_str_push_byte(i64 %r3275,i64 %r3277)
  store i64 %r3278, ptr %t3279
  %r3280 = load i64, ptr %t3187
  store i64 %r3280, ptr %t3281
  %r3282 = load i64, ptr %t3281
  store i64 117, ptr %t3283
  %r3284 = load i64, ptr %t3283
  %r3285 = call i64 @rt_str_push_byte(i64 %r3282,i64 %r3284)
  store i64 %r3285, ptr %t3286
  %r3287 = load i64, ptr %t3187
  store i64 %r3287, ptr %t3288
  %r3289 = load i64, ptr %t3288
  store i64 101, ptr %t3290
  %r3291 = load i64, ptr %t3290
  %r3292 = call i64 @rt_str_push_byte(i64 %r3289,i64 %r3291)
  store i64 %r3292, ptr %t3293
  store i64 0, ptr %t3262
  br label %L3265
L3264:
  %r3294 = load i64, ptr %t3187
  store i64 %r3294, ptr %t3295
  %r3296 = load i64, ptr %t3295
  store i64 102, ptr %t3297
  %r3298 = load i64, ptr %t3297
  %r3299 = call i64 @rt_str_push_byte(i64 %r3296,i64 %r3298)
  store i64 %r3299, ptr %t3300
  %r3301 = load i64, ptr %t3187
  store i64 %r3301, ptr %t3302
  %r3303 = load i64, ptr %t3302
  store i64 97, ptr %t3304
  %r3305 = load i64, ptr %t3304
  %r3306 = call i64 @rt_str_push_byte(i64 %r3303,i64 %r3305)
  store i64 %r3306, ptr %t3307
  %r3308 = load i64, ptr %t3187
  store i64 %r3308, ptr %t3309
  %r3310 = load i64, ptr %t3309
  store i64 108, ptr %t3311
  %r3312 = load i64, ptr %t3311
  %r3313 = call i64 @rt_str_push_byte(i64 %r3310,i64 %r3312)
  store i64 %r3313, ptr %t3314
  %r3315 = load i64, ptr %t3187
  store i64 %r3315, ptr %t3316
  %r3317 = load i64, ptr %t3316
  store i64 115, ptr %t3318
  %r3319 = load i64, ptr %t3318
  %r3320 = call i64 @rt_str_push_byte(i64 %r3317,i64 %r3319)
  store i64 %r3320, ptr %t3321
  %r3322 = load i64, ptr %t3187
  store i64 %r3322, ptr %t3323
  %r3324 = load i64, ptr %t3323
  store i64 101, ptr %t3325
  %r3326 = load i64, ptr %t3325
  %r3327 = call i64 @rt_str_push_byte(i64 %r3324,i64 %r3326)
  store i64 %r3327, ptr %t3328
  store i64 0, ptr %t3262
  br label %L3265
L3265:
  store i64 0, ptr %t3329
  %r3330 = load i64, ptr %t3329
  ret i64 %r3330
L3331:
  store i64 0, ptr %t3248
  br label %L3251
L3251:
  %r3332 = load i64, ptr %t3188
  store i64 %r3332, ptr %t3333
  store i64 111, ptr %t3334
  %r3335 = load i64, ptr %t3333
  %r3336 = load i64, ptr %t3334
  %r3337 = icmp eq i64 %r3335, %r3336
  %r3338 = zext i1 %r3337 to i64
  store i64 %r3338, ptr %t3339
  %r3340 = load i64, ptr %t3339
  %r3341 = icmp ne i64 %r3340, 0
  store i64 zeroinitializer, ptr %t3342
  br i1 %r3341, label %L3343, label %L3345
L3343:
  %r3346 = load i64, ptr %t3187
  store i64 %r3346, ptr %t3347
  %r3348 = load i64, ptr %t3347
  %r3349 = load i64, ptr %t3189
  store i64 %r3349, ptr %t3350
  %r3351 = load i64, ptr %t3350
  %r3352 = call i64 @rt_push_digits_unsigned(i64 %r3348,i64 %r3351)
  store i64 %r3352, ptr %t3353
  store i64 0, ptr %t3354
  %r3355 = load i64, ptr %t3354
  ret i64 %r3355
L3356:
  store i64 0, ptr %t3342
  br label %L3345
L3345:
  %r3357 = load i64, ptr %t3189
  store i64 %r3357, ptr %t3358
  store i64 0, ptr %t3359
  %r3360 = load i64, ptr %t3358
  %r3361 = load i64, ptr %t3359
  %r3362 = icmp slt i64 %r3360, %r3361
  %r3363 = zext i1 %r3362 to i64
  store i64 %r3363, ptr %t3364
  %r3365 = load i64, ptr %t3364
  %r3366 = icmp ne i64 %r3365, 0
  store i64 zeroinitializer, ptr %t3367
  br i1 %r3366, label %L3368, label %L3370
L3368:
  %r3371 = load i64, ptr %t3187
  store i64 %r3371, ptr %t3372
  %r3373 = load i64, ptr %t3372
  store i64 45, ptr %t3374
  %r3375 = load i64, ptr %t3374
  %r3376 = call i64 @rt_str_push_byte(i64 %r3373,i64 %r3375)
  store i64 %r3376, ptr %t3377
  %r3378 = load i64, ptr %t3187
  store i64 %r3378, ptr %t3379
  %r3380 = load i64, ptr %t3379
  %r3381 = load i64, ptr %t3189
  store i64 %r3381, ptr %t3382
  %r3383 = load i64, ptr %t3382
  %r3384 = call i64 @rt_push_digits_neg(i64 %r3380,i64 %r3383)
  store i64 %r3384, ptr %t3385
  store i64 0, ptr %t3386
  %r3387 = load i64, ptr %t3386
  ret i64 %r3387
L3388:
  store i64 0, ptr %t3367
  br label %L3370
L3370:
  %r3389 = load i64, ptr %t3187
  store i64 %r3389, ptr %t3390
  %r3391 = load i64, ptr %t3390
  %r3392 = load i64, ptr %t3189
  store i64 %r3392, ptr %t3393
  %r3394 = load i64, ptr %t3393
  %r3395 = call i64 @rt_push_digits(i64 %r3391,i64 %r3394)
  store i64 %r3395, ptr %t3396
  store i64 0, ptr %t3397
  %r3398 = load i64, ptr %t3397
  ret i64 %r3398
}
define i64 @rt_str_equal(i64 %a77,i64 %a78) {
entry:
  %t3399 = alloca i64
  %t3400 = alloca i64
  %t3402 = alloca i64
  %t3405 = alloca i64
  %t3407 = alloca i64
  %t3409 = alloca i64
  %t3412 = alloca i64
  %t3414 = alloca i64
  %t3416 = alloca i64
  %t3419 = alloca i64
  %t3421 = alloca i64
  %t3423 = alloca i64
  %t3425 = alloca i64
  %t3428 = alloca i64
  %t3433 = alloca i64
  %t3440 = alloca i64
  %t3436 = alloca i64
  %t3444 = alloca i64
  %t3445 = alloca i64
  %t3450 = alloca i64
  %t3457 = alloca i64
  %t3453 = alloca i64
  %t3461 = alloca i64
  %t3462 = alloca i64
  %t3466 = alloca i64
  %t3469 = alloca i64
  %t3472 = alloca i64
  %t3473 = alloca i64
  %t3477 = alloca i64
  %t3480 = alloca i64
  %t3483 = alloca i64
  %t3490 = alloca i64
  %t3492 = alloca i64
  %t3494 = alloca i64
  %t3495 = alloca i64
  %t3500 = alloca i64
  %t3507 = alloca i64
  %t3503 = alloca i64
  %t3510 = alloca i64
  store i64 %a77, ptr %t3399
  store i64 %a78, ptr %t3400
  %r3401 = load i64, ptr %t3399
  store i64 %r3401, ptr %t3402
  %r3403 = load i64, ptr %t3402
  %r3404 = call i64 @rt_sv_obj(i64 %r3403)
  store i64 %r3404, ptr %t3405
  %r3406 = load i64, ptr %t3405
  store i64 %r3406, ptr %t3407
  %r3408 = load i64, ptr %t3400
  store i64 %r3408, ptr %t3409
  %r3410 = load i64, ptr %t3409
  %r3411 = call i64 @rt_sv_obj(i64 %r3410)
  store i64 %r3411, ptr %t3412
  %r3413 = load i64, ptr %t3412
  store i64 %r3413, ptr %t3414
  %r3415 = load i64, ptr %t3407
  store i64 %r3415, ptr %t3416
  %r3417 = load i64, ptr %t3416
  %r3418 = call i64 @rt_peek(i64 %r3417)
  store i64 %r3418, ptr %t3419
  %r3420 = load i64, ptr %t3419
  store i64 %r3420, ptr %t3421
  %r3422 = load i64, ptr %t3421
  store i64 %r3422, ptr %t3423
  %r3424 = load i64, ptr %t3414
  store i64 %r3424, ptr %t3425
  %r3426 = load i64, ptr %t3425
  %r3427 = call i64 @rt_peek(i64 %r3426)
  store i64 %r3427, ptr %t3428
  %r3429 = load i64, ptr %t3423
  %r3430 = load i64, ptr %t3428
  %r3431 = icmp ne i64 %r3429, %r3430
  %r3432 = zext i1 %r3431 to i64
  store i64 %r3432, ptr %t3433
  %r3434 = load i64, ptr %t3433
  %r3435 = icmp ne i64 %r3434, 0
  store i64 zeroinitializer, ptr %t3436
  br i1 %r3435, label %L3437, label %L3439
L3437:
  store i64 0, ptr %t3440
  %r3441 = load i64, ptr %t3440
  ret i64 %r3441
L3442:
  store i64 0, ptr %t3436
  br label %L3439
L3439:
  %r3443 = load i64, ptr %t3421
  store i64 %r3443, ptr %t3444
  store i64 0, ptr %t3445
  %r3446 = load i64, ptr %t3444
  %r3447 = load i64, ptr %t3445
  %r3448 = icmp eq i64 %r3446, %r3447
  %r3449 = zext i1 %r3448 to i64
  store i64 %r3449, ptr %t3450
  %r3451 = load i64, ptr %t3450
  %r3452 = icmp ne i64 %r3451, 0
  store i64 zeroinitializer, ptr %t3453
  br i1 %r3452, label %L3454, label %L3456
L3454:
  store i64 1, ptr %t3457
  %r3458 = load i64, ptr %t3457
  ret i64 %r3458
L3459:
  store i64 0, ptr %t3453
  br label %L3456
L3456:
  %r3460 = load i64, ptr %t3407
  store i64 %r3460, ptr %t3461
  store i64 16, ptr %t3462
  %r3463 = load i64, ptr %t3461
  %r3464 = load i64, ptr %t3462
  %r3465 = call i64 @rt_wadd(i64 %r3463, i64 %r3464, i64 7)
  store i64 %r3465, ptr %t3466
  %r3467 = load i64, ptr %t3466
  %r3468 = call i64 @rt_peek(i64 %r3467)
  store i64 %r3468, ptr %t3469
  %r3470 = load i64, ptr %t3469
  %r3471 = load i64, ptr %t3414
  store i64 %r3471, ptr %t3472
  store i64 16, ptr %t3473
  %r3474 = load i64, ptr %t3472
  %r3475 = load i64, ptr %t3473
  %r3476 = call i64 @rt_wadd(i64 %r3474, i64 %r3475, i64 7)
  store i64 %r3476, ptr %t3477
  %r3478 = load i64, ptr %t3477
  %r3479 = call i64 @rt_peek(i64 %r3478)
  store i64 %r3479, ptr %t3480
  %r3481 = load i64, ptr %t3480
  %r3482 = load i64, ptr %t3421
  store i64 %r3482, ptr %t3483
  %r3484 = load i64, ptr %t3483
  %r3485 = load i64, ptr %t3469
  %r3486 = load i64, ptr %t3480
  %r3487 = load i64, ptr %t3483
  %r3488 = call i32 @memcmp(i64 %r3485, i64 %r3486, i64 %r3487)
  %r3489 = sext i32 %r3488 to i64
  store i64 %r3489, ptr %t3490
  %r3491 = load i64, ptr %t3490
  store i64 %r3491, ptr %t3492
  %r3493 = load i64, ptr %t3492
  store i64 %r3493, ptr %t3494
  store i64 0, ptr %t3495
  %r3496 = load i64, ptr %t3494
  %r3497 = load i64, ptr %t3495
  %r3498 = icmp eq i64 %r3496, %r3497
  %r3499 = zext i1 %r3498 to i64
  store i64 %r3499, ptr %t3500
  %r3501 = load i64, ptr %t3500
  %r3502 = icmp ne i64 %r3501, 0
  store i64 zeroinitializer, ptr %t3503
  br i1 %r3502, label %L3504, label %L3506
L3504:
  store i64 1, ptr %t3507
  %r3508 = load i64, ptr %t3507
  ret i64 %r3508
L3509:
  store i64 0, ptr %t3503
  br label %L3506
L3506:
  store i64 0, ptr %t3510
  %r3511 = load i64, ptr %t3510
  ret i64 %r3511
}
define i64 @rt_str_say(i64 %a79) {
entry:
  %t3512 = alloca i64
  %t3514 = alloca i64
  %t3517 = alloca i64
  %t3519 = alloca i64
  %t3521 = alloca i64
  %t3524 = alloca i64
  %t3526 = alloca i64
  %t3528 = alloca i64
  %t3529 = alloca i64
  %t3533 = alloca i64
  %t3536 = alloca i64
  %t3538 = alloca i64
  %t3539 = alloca i64
  %t3541 = alloca i64
  %t3546 = alloca i64
  %t3548 = alloca i64
  %t3553 = alloca i64
  %t3557 = alloca i64
  %t3559 = alloca i64
  %t3563 = alloca i64
  %t3566 = alloca i64
  %t3569 = alloca i64
  %t3570 = alloca i64
  %t3574 = alloca i64
  %t3576 = alloca i64
  %t3579 = alloca i64
  %t3580 = alloca i64
  store i64 %a79, ptr %t3512
  %r3513 = load i64, ptr %t3512
  store i64 %r3513, ptr %t3514
  %r3515 = load i64, ptr %t3514
  %r3516 = call i64 @rt_sv_obj(i64 %r3515)
  store i64 %r3516, ptr %t3517
  %r3518 = load i64, ptr %t3517
  store i64 %r3518, ptr %t3519
  %r3520 = load i64, ptr %t3519
  store i64 %r3520, ptr %t3521
  %r3522 = load i64, ptr %t3521
  %r3523 = call i64 @rt_peek(i64 %r3522)
  store i64 %r3523, ptr %t3524
  %r3525 = load i64, ptr %t3524
  store i64 %r3525, ptr %t3526
  %r3527 = load i64, ptr %t3519
  store i64 %r3527, ptr %t3528
  store i64 16, ptr %t3529
  %r3530 = load i64, ptr %t3528
  %r3531 = load i64, ptr %t3529
  %r3532 = call i64 @rt_wadd(i64 %r3530, i64 %r3531, i64 7)
  store i64 %r3532, ptr %t3533
  %r3534 = load i64, ptr %t3533
  %r3535 = call i64 @rt_peek(i64 %r3534)
  store i64 %r3535, ptr %t3536
  %r3537 = load i64, ptr %t3536
  store i64 %r3537, ptr %t3538
  store i64 0, ptr %t3539
  %r3540 = load i64, ptr %t3539
  store i64 %r3540, ptr %t3541
  br label %L3542
L3542:
  %r3545 = load i64, ptr %t3541
  store i64 %r3545, ptr %t3546
  %r3547 = load i64, ptr %t3526
  store i64 %r3547, ptr %t3548
  %r3549 = load i64, ptr %t3546
  %r3550 = load i64, ptr %t3548
  %r3551 = icmp slt i64 %r3549, %r3550
  %r3552 = zext i1 %r3551 to i64
  store i64 %r3552, ptr %t3553
  %r3554 = load i64, ptr %t3553
  %r3555 = icmp ne i64 %r3554, 0
  br i1 %r3555, label %L3543, label %L3544
L3543:
  %r3556 = load i64, ptr %t3538
  store i64 %r3556, ptr %t3557
  %r3558 = load i64, ptr %t3541
  store i64 %r3558, ptr %t3559
  %r3560 = load i64, ptr %t3557
  %r3561 = load i64, ptr %t3559
  %r3562 = call i64 @rt_wadd(i64 %r3560, i64 %r3561, i64 7)
  store i64 %r3562, ptr %t3563
  %r3564 = load i64, ptr %t3563
  %r3565 = call i64 @rt_peek8(i64 %r3564)
  store i64 %r3565, ptr %t3566
  %r3567 = load i64, ptr %t3566
  %r3568 = call i64 @rt_out(i64 %r3567)
  store i64 %r3568, ptr %t3569
  store i64 1, ptr %t3570
  %r3571 = load i64, ptr %t3541
  %r3572 = load i64, ptr %t3570
  %r3573 = call i64 @rt_wadd(i64 %r3571, i64 %r3572, i64 7)
  store i64 %r3573, ptr %t3574
  %r3575 = load i64, ptr %t3574
  store i64 %r3575, ptr %t3541
  br label %L3542
L3544:
  store i64 10, ptr %t3576
  %r3577 = load i64, ptr %t3576
  %r3578 = call i64 @rt_out(i64 %r3577)
  store i64 %r3578, ptr %t3579
  store i64 0, ptr %t3580
  %r3581 = load i64, ptr %t3580
  ret i64 %r3581
}
define i64 @rt_display(i64 %a80,i64 %a81) {
entry:
  %t3582 = alloca i64
  %t3583 = alloca i64
  %t3585 = alloca i64
  %t3587 = alloca i64
  %t3589 = alloca i64
  %t3592 = alloca i64
  %t3595 = alloca i64
  %t3598 = alloca i64
  %t3600 = alloca i64
  %t3603 = alloca i64
  %t3605 = alloca i64
  %t3608 = alloca i64
  %t3609 = alloca i64
  store i64 %a80, ptr %t3582
  store i64 %a81, ptr %t3583
  %r3584 = call i64 @rt_str_new()
  store i64 %r3584, ptr %t3585
  %r3586 = load i64, ptr %t3585
  store i64 %r3586, ptr %t3587
  %r3588 = load i64, ptr %t3587
  store i64 %r3588, ptr %t3589
  %r3590 = load i64, ptr %t3589
  %r3591 = load i64, ptr %t3583
  store i64 %r3591, ptr %t3592
  %r3593 = load i64, ptr %t3592
  %r3594 = load i64, ptr %t3582
  store i64 %r3594, ptr %t3595
  %r3596 = load i64, ptr %t3595
  %r3597 = call i64 @rt_str_push_value(i64 %r3590,i64 %r3593,i64 %r3596)
  store i64 %r3597, ptr %t3598
  %r3599 = load i64, ptr %t3587
  store i64 %r3599, ptr %t3600
  %r3601 = load i64, ptr %t3600
  %r3602 = call i64 @rt_str_say(i64 %r3601)
  store i64 %r3602, ptr %t3603
  %r3604 = load i64, ptr %t3587
  store i64 %r3604, ptr %t3605
  %r3606 = load i64, ptr %t3605
  %r3607 = call i64 @rt_str_free(i64 %r3606)
  store i64 %r3607, ptr %t3608
  store i64 0, ptr %t3609
  %r3610 = load i64, ptr %t3609
  ret i64 %r3610
}
define i64 @rt_v_slot(i64 %a82) {
entry:
  %t3611 = alloca i64
  %t3612 = alloca i64
  %t3615 = alloca i64
  %t3617 = alloca i64
  %t3618 = alloca i64
  %t3622 = alloca i64
  %t3626 = alloca i64
  store i64 %a82, ptr %t3611
  store i64 5, ptr %t3612
  %r3613 = load i64, ptr %t3612
  %r3614 = call i64 @rt_st(i64 %r3613)
  store i64 %r3614, ptr %t3615
  %r3616 = load i64, ptr %t3611
  store i64 %r3616, ptr %t3617
  store i64 32, ptr %t3618
  %r3619 = load i64, ptr %t3617
  %r3620 = load i64, ptr %t3618
  %r3621 = call i64 @rt_wmul(i64 %r3619, i64 %r3620, i64 7)
  store i64 %r3621, ptr %t3622
  %r3623 = load i64, ptr %t3615
  %r3624 = load i64, ptr %t3622
  %r3625 = call i64 @rt_wadd(i64 %r3623, i64 %r3624, i64 7)
  store i64 %r3625, ptr %t3626
  %r3627 = load i64, ptr %t3626
  ret i64 %r3627
}
define i64 @rt_vec_new() {
entry:
  %t3628 = alloca i64
  %t3630 = alloca i64
  %t3633 = alloca i64
  %t3634 = alloca i64
  %t3638 = alloca i64
  %t3641 = alloca i64
  %t3642 = alloca i64
  %t3645 = alloca i64
  %t3646 = alloca i64
  %t3650 = alloca i64
  %t3652 = alloca i64
  %t3654 = alloca i64
  %t3655 = alloca i64
  %t3660 = alloca i64
  %t3668 = alloca i64
  %t3671 = alloca i64
  %t3673 = alloca i64
  %t3674 = alloca i64
  %t3677 = alloca i64
  %t3680 = alloca i64
  %t3681 = alloca i64
  %t3685 = alloca i64
  %t3688 = alloca i64
  %t3690 = alloca i64
  %t3692 = alloca i64
  %t3695 = alloca i64
  %t3697 = alloca i64
  %t3698 = alloca i64
  %t3702 = alloca i64
  %t3704 = alloca i64
  %t3707 = alloca i64
  %t3709 = alloca i64
  %t3710 = alloca i64
  %t3714 = alloca i64
  %t3716 = alloca i64
  %t3719 = alloca i64
  %t3721 = alloca i64
  %t3722 = alloca i64
  %t3726 = alloca i64
  %t3728 = alloca i64
  %t3731 = alloca i64
  %t3733 = alloca i64
  %t3663 = alloca i64
  %t3736 = alloca i64
  %t3739 = alloca i64
  %t3740 = alloca i64
  %t3743 = alloca i64
  %t3748 = alloca i64
  %t3755 = alloca i64
  %t3758 = alloca i64
  %t3759 = alloca i64
  %t3763 = alloca i64
  %t3765 = alloca i64
  %t3766 = alloca i64
  %t3769 = alloca i64
  %t3770 = alloca i64
  %t3775 = alloca i64
  %t3782 = alloca i64
  %t3778 = alloca i64
  %t3785 = alloca i64
  %t3787 = alloca i64
  %t3788 = alloca i64
  %t3792 = alloca i64
  %t3797 = alloca i64
  %t3805 = alloca i64
  %t3800 = alloca i64
  %t3806 = alloca i64
  %t3808 = alloca i64
  %t3811 = alloca i64
  %t3814 = alloca i64
  %t3815 = alloca i64
  %t3819 = alloca i64
  %t3822 = alloca i64
  %t3825 = alloca i64
  %t3826 = alloca i64
  %t3829 = alloca i64
  %t3832 = alloca i64
  %t3751 = alloca i64
  %t3833 = alloca i64
  %t3836 = alloca i64
  %t3838 = alloca i64
  %t3840 = alloca i64
  %t3843 = alloca i64
  %t3845 = alloca i64
  %t3847 = alloca i64
  %t3849 = alloca i64
  %t3852 = alloca i64
  %t3854 = alloca i64
  %t3855 = alloca i64
  %t3859 = alloca i64
  %t3861 = alloca i64
  %t3864 = alloca i64
  %t3866 = alloca i64
  %t3867 = alloca i64
  %t3871 = alloca i64
  %t3873 = alloca i64
  %t3876 = alloca i64
  %t3878 = alloca i64
  %t3879 = alloca i64
  %t3883 = alloca i64
  %t3885 = alloca i64
  %t3888 = alloca i64
  %t3889 = alloca i64
  %t3892 = alloca i64
  %t3893 = alloca i64
  %t3897 = alloca i64
  %t3900 = alloca i64
  %t3902 = alloca i64
  store i64 9, ptr %t3628
  %r3629 = load i64, ptr %t3628
  store i64 9, ptr %t3630
  %r3631 = load i64, ptr %t3630
  %r3632 = call i64 @rt_st(i64 %r3631)
  store i64 %r3632, ptr %t3633
  store i64 1, ptr %t3634
  %r3635 = load i64, ptr %t3633
  %r3636 = load i64, ptr %t3634
  %r3637 = call i64 @rt_wadd(i64 %r3635, i64 %r3636, i64 7)
  store i64 %r3637, ptr %t3638
  %r3639 = load i64, ptr %t3638
  %r3640 = call i64 @rt_set_st(i64 %r3629,i64 %r3639)
  store i64 %r3640, ptr %t3641
  store i64 8, ptr %t3642
  %r3643 = load i64, ptr %t3642
  %r3644 = call i64 @rt_st(i64 %r3643)
  store i64 %r3644, ptr %t3645
  store i64 1, ptr %t3646
  %r3647 = load i64, ptr %t3645
  %r3648 = load i64, ptr %t3646
  %r3649 = call i64 @rt_wsub(i64 %r3647, i64 %r3648, i64 7)
  store i64 %r3649, ptr %t3650
  %r3651 = load i64, ptr %t3650
  store i64 %r3651, ptr %t3652
  %r3653 = load i64, ptr %t3652
  store i64 %r3653, ptr %t3654
  store i64 0, ptr %t3655
  %r3656 = load i64, ptr %t3654
  %r3657 = load i64, ptr %t3655
  %r3658 = icmp sge i64 %r3656, %r3657
  %r3659 = zext i1 %r3658 to i64
  store i64 %r3659, ptr %t3660
  %r3661 = load i64, ptr %t3660
  %r3662 = icmp ne i64 %r3661, 0
  store i64 zeroinitializer, ptr %t3663
  br i1 %r3662, label %L3664, label %L3666
L3664:
  %r3667 = load i64, ptr %t3652
  store i64 %r3667, ptr %t3668
  %r3669 = load i64, ptr %t3668
  %r3670 = call i64 @rt_v_slot(i64 %r3669)
  store i64 %r3670, ptr %t3671
  %r3672 = load i64, ptr %t3671
  store i64 %r3672, ptr %t3673
  store i64 8, ptr %t3674
  %r3675 = load i64, ptr %t3674
  %r3676 = load i64, ptr %t3673
  store i64 %r3676, ptr %t3677
  %r3678 = load i64, ptr %t3677
  %r3679 = call i64 @rt_peek(i64 %r3678)
  store i64 %r3679, ptr %t3680
  store i64 1, ptr %t3681
  %r3682 = load i64, ptr %t3680
  %r3683 = load i64, ptr %t3681
  %r3684 = call i64 @rt_wadd(i64 %r3682, i64 %r3683, i64 7)
  store i64 %r3684, ptr %t3685
  %r3686 = load i64, ptr %t3685
  %r3687 = call i64 @rt_set_st(i64 %r3675,i64 %r3686)
  store i64 %r3687, ptr %t3688
  %r3689 = load i64, ptr %t3673
  store i64 %r3689, ptr %t3690
  %r3691 = load i64, ptr %t3690
  store i64 0, ptr %t3692
  %r3693 = load i64, ptr %t3692
  %r3694 = call i64 @rt_poke(i64 %r3691,i64 %r3693)
  store i64 %r3694, ptr %t3695
  %r3696 = load i64, ptr %t3673
  store i64 %r3696, ptr %t3697
  store i64 8, ptr %t3698
  %r3699 = load i64, ptr %t3697
  %r3700 = load i64, ptr %t3698
  %r3701 = call i64 @rt_wadd(i64 %r3699, i64 %r3700, i64 7)
  store i64 %r3701, ptr %t3702
  %r3703 = load i64, ptr %t3702
  store i64 0, ptr %t3704
  %r3705 = load i64, ptr %t3704
  %r3706 = call i64 @rt_poke(i64 %r3703,i64 %r3705)
  store i64 %r3706, ptr %t3707
  %r3708 = load i64, ptr %t3673
  store i64 %r3708, ptr %t3709
  store i64 16, ptr %t3710
  %r3711 = load i64, ptr %t3709
  %r3712 = load i64, ptr %t3710
  %r3713 = call i64 @rt_wadd(i64 %r3711, i64 %r3712, i64 7)
  store i64 %r3713, ptr %t3714
  %r3715 = load i64, ptr %t3714
  store i64 0, ptr %t3716
  %r3717 = load i64, ptr %t3716
  %r3718 = call i64 @rt_poke(i64 %r3715,i64 %r3717)
  store i64 %r3718, ptr %t3719
  %r3720 = load i64, ptr %t3673
  store i64 %r3720, ptr %t3721
  store i64 24, ptr %t3722
  %r3723 = load i64, ptr %t3721
  %r3724 = load i64, ptr %t3722
  %r3725 = call i64 @rt_wadd(i64 %r3723, i64 %r3724, i64 7)
  store i64 %r3725, ptr %t3726
  %r3727 = load i64, ptr %t3726
  store i64 0, ptr %t3728
  %r3729 = load i64, ptr %t3728
  %r3730 = call i64 @rt_poke(i64 %r3727,i64 %r3729)
  store i64 %r3730, ptr %t3731
  %r3732 = load i64, ptr %t3652
  store i64 %r3732, ptr %t3733
  %r3734 = load i64, ptr %t3733
  ret i64 %r3734
L3735:
  store i64 0, ptr %t3663
  br label %L3666
L3666:
  store i64 6, ptr %t3736
  %r3737 = load i64, ptr %t3736
  %r3738 = call i64 @rt_st(i64 %r3737)
  store i64 %r3738, ptr %t3739
  store i64 7, ptr %t3740
  %r3741 = load i64, ptr %t3740
  %r3742 = call i64 @rt_st(i64 %r3741)
  store i64 %r3742, ptr %t3743
  %r3744 = load i64, ptr %t3739
  %r3745 = load i64, ptr %t3743
  %r3746 = icmp eq i64 %r3744, %r3745
  %r3747 = zext i1 %r3746 to i64
  store i64 %r3747, ptr %t3748
  %r3749 = load i64, ptr %t3748
  %r3750 = icmp ne i64 %r3749, 0
  store i64 zeroinitializer, ptr %t3751
  br i1 %r3750, label %L3752, label %L3754
L3752:
  store i64 7, ptr %t3755
  %r3756 = load i64, ptr %t3755
  %r3757 = call i64 @rt_st(i64 %r3756)
  store i64 %r3757, ptr %t3758
  store i64 2, ptr %t3759
  %r3760 = load i64, ptr %t3758
  %r3761 = load i64, ptr %t3759
  %r3762 = call i64 @rt_wmul(i64 %r3760, i64 %r3761, i64 7)
  store i64 %r3762, ptr %t3763
  %r3764 = load i64, ptr %t3763
  store i64 %r3764, ptr %t3765
  store i64 7, ptr %t3766
  %r3767 = load i64, ptr %t3766
  %r3768 = call i64 @rt_st(i64 %r3767)
  store i64 %r3768, ptr %t3769
  store i64 16, ptr %t3770
  %r3771 = load i64, ptr %t3769
  %r3772 = load i64, ptr %t3770
  %r3773 = icmp slt i64 %r3771, %r3772
  %r3774 = zext i1 %r3773 to i64
  store i64 %r3774, ptr %t3775
  %r3776 = load i64, ptr %t3775
  %r3777 = icmp ne i64 %r3776, 0
  store i64 zeroinitializer, ptr %t3778
  br i1 %r3777, label %L3779, label %L3781
L3779:
  store i64 16, ptr %t3782
  %r3783 = load i64, ptr %t3782
  store i64 %r3783, ptr %t3765
  store i64 0, ptr %t3778
  br label %L3781
L3781:
  %r3784 = load i64, ptr %t3765
  store i64 %r3784, ptr %t3785
  %r3786 = call i64 @rt_max_word()
  store i64 %r3786, ptr %t3787
  store i64 32, ptr %t3788
  %r3789 = load i64, ptr %t3787
  %r3790 = load i64, ptr %t3788
  %r3791 = call i64 @rt_wquotient(i64 %r3789, i64 %r3790, i64 7)
  store i64 %r3791, ptr %t3792
  %r3793 = load i64, ptr %t3785
  %r3794 = load i64, ptr %t3792
  %r3795 = icmp sgt i64 %r3793, %r3794
  %r3796 = zext i1 %r3795 to i64
  store i64 %r3796, ptr %t3797
  %r3798 = load i64, ptr %t3797
  %r3799 = icmp ne i64 %r3798, 0
  store i64 zeroinitializer, ptr %t3800
  br i1 %r3799, label %L3801, label %L3803
L3801:
  %r3804 = call i64 @rt_sv_fail()
  store i64 %r3804, ptr %t3805
  store i64 0, ptr %t3800
  br label %L3803
L3803:
  store i64 5, ptr %t3806
  %r3807 = load i64, ptr %t3806
  store i64 5, ptr %t3808
  %r3809 = load i64, ptr %t3808
  %r3810 = call i64 @rt_st(i64 %r3809)
  store i64 %r3810, ptr %t3811
  %r3812 = load i64, ptr %t3811
  %r3813 = load i64, ptr %t3765
  store i64 %r3813, ptr %t3814
  store i64 32, ptr %t3815
  %r3816 = load i64, ptr %t3814
  %r3817 = load i64, ptr %t3815
  %r3818 = call i64 @rt_wmul(i64 %r3816, i64 %r3817, i64 7)
  store i64 %r3818, ptr %t3819
  %r3820 = load i64, ptr %t3819
  %r3821 = call i64 @rt_resize(i64 %r3812,i64 %r3820)
  store i64 %r3821, ptr %t3822
  %r3823 = load i64, ptr %t3822
  %r3824 = call i64 @rt_set_st(i64 %r3807,i64 %r3823)
  store i64 %r3824, ptr %t3825
  store i64 7, ptr %t3826
  %r3827 = load i64, ptr %t3826
  %r3828 = load i64, ptr %t3765
  store i64 %r3828, ptr %t3829
  %r3830 = load i64, ptr %t3829
  %r3831 = call i64 @rt_set_st(i64 %r3827,i64 %r3830)
  store i64 %r3831, ptr %t3832
  store i64 0, ptr %t3751
  br label %L3754
L3754:
  store i64 6, ptr %t3833
  %r3834 = load i64, ptr %t3833
  %r3835 = call i64 @rt_st(i64 %r3834)
  store i64 %r3835, ptr %t3836
  %r3837 = load i64, ptr %t3836
  store i64 %r3837, ptr %t3838
  %r3839 = load i64, ptr %t3838
  store i64 %r3839, ptr %t3840
  %r3841 = load i64, ptr %t3840
  %r3842 = call i64 @rt_v_slot(i64 %r3841)
  store i64 %r3842, ptr %t3843
  %r3844 = load i64, ptr %t3843
  store i64 %r3844, ptr %t3845
  %r3846 = load i64, ptr %t3845
  store i64 %r3846, ptr %t3847
  %r3848 = load i64, ptr %t3847
  store i64 0, ptr %t3849
  %r3850 = load i64, ptr %t3849
  %r3851 = call i64 @rt_poke(i64 %r3848,i64 %r3850)
  store i64 %r3851, ptr %t3852
  %r3853 = load i64, ptr %t3845
  store i64 %r3853, ptr %t3854
  store i64 8, ptr %t3855
  %r3856 = load i64, ptr %t3854
  %r3857 = load i64, ptr %t3855
  %r3858 = call i64 @rt_wadd(i64 %r3856, i64 %r3857, i64 7)
  store i64 %r3858, ptr %t3859
  %r3860 = load i64, ptr %t3859
  store i64 0, ptr %t3861
  %r3862 = load i64, ptr %t3861
  %r3863 = call i64 @rt_poke(i64 %r3860,i64 %r3862)
  store i64 %r3863, ptr %t3864
  %r3865 = load i64, ptr %t3845
  store i64 %r3865, ptr %t3866
  store i64 16, ptr %t3867
  %r3868 = load i64, ptr %t3866
  %r3869 = load i64, ptr %t3867
  %r3870 = call i64 @rt_wadd(i64 %r3868, i64 %r3869, i64 7)
  store i64 %r3870, ptr %t3871
  %r3872 = load i64, ptr %t3871
  store i64 0, ptr %t3873
  %r3874 = load i64, ptr %t3873
  %r3875 = call i64 @rt_poke(i64 %r3872,i64 %r3874)
  store i64 %r3875, ptr %t3876
  %r3877 = load i64, ptr %t3845
  store i64 %r3877, ptr %t3878
  store i64 24, ptr %t3879
  %r3880 = load i64, ptr %t3878
  %r3881 = load i64, ptr %t3879
  %r3882 = call i64 @rt_wadd(i64 %r3880, i64 %r3881, i64 7)
  store i64 %r3882, ptr %t3883
  %r3884 = load i64, ptr %t3883
  store i64 0, ptr %t3885
  %r3886 = load i64, ptr %t3885
  %r3887 = call i64 @rt_poke(i64 %r3884,i64 %r3886)
  store i64 %r3887, ptr %t3888
  store i64 6, ptr %t3889
  %r3890 = load i64, ptr %t3889
  %r3891 = load i64, ptr %t3838
  store i64 %r3891, ptr %t3892
  store i64 1, ptr %t3893
  %r3894 = load i64, ptr %t3892
  %r3895 = load i64, ptr %t3893
  %r3896 = call i64 @rt_wadd(i64 %r3894, i64 %r3895, i64 7)
  store i64 %r3896, ptr %t3897
  %r3898 = load i64, ptr %t3897
  %r3899 = call i64 @rt_set_st(i64 %r3890,i64 %r3898)
  store i64 %r3899, ptr %t3900
  %r3901 = load i64, ptr %t3838
  store i64 %r3901, ptr %t3902
  %r3903 = load i64, ptr %t3902
  ret i64 %r3903
}
define i64 @rt_vec_obj(i64 %a83) {
entry:
  %t3904 = alloca i64
  %t3906 = alloca i64
  %t3907 = alloca i64
  %t3912 = alloca i64
  %t3914 = alloca i64
  %t3920 = alloca i64
  %t3921 = alloca i64
  %t3924 = alloca i64
  %t3929 = alloca i64
  %t3938 = alloca i64
  %t3940 = alloca i64
  %t3942 = alloca i64
  %t3933 = alloca i64
  %t3944 = alloca i64
  %t3947 = alloca i64
  %t3949 = alloca i64
  %t3951 = alloca i64
  %t3952 = alloca i64
  %t3956 = alloca i64
  %t3959 = alloca i64
  %t3960 = alloca i64
  %t3965 = alloca i64
  %t3973 = alloca i64
  %t3975 = alloca i64
  %t3977 = alloca i64
  %t3968 = alloca i64
  %t3979 = alloca i64
  store i64 %a83, ptr %t3904
  %r3905 = load i64, ptr %t3904
  store i64 %r3905, ptr %t3906
  store i64 0, ptr %t3907
  %r3908 = load i64, ptr %t3906
  %r3909 = load i64, ptr %t3907
  %r3910 = icmp slt i64 %r3908, %r3909
  %r3911 = zext i1 %r3910 to i64
  store i64 %r3911, ptr %t3912
  %r3913 = load i64, ptr %t3912
  store i64 %r3913, ptr %t3914
  %r3915 = load i64, ptr %t3914
  %r3916 = icmp ne i64 %r3915, 0
  br i1 %r3916, label %L3918, label %L3917
L3917:
  %r3919 = load i64, ptr %t3904
  store i64 %r3919, ptr %t3920
  store i64 6, ptr %t3921
  %r3922 = load i64, ptr %t3921
  %r3923 = call i64 @rt_st(i64 %r3922)
  store i64 %r3923, ptr %t3924
  %r3925 = load i64, ptr %t3920
  %r3926 = load i64, ptr %t3924
  %r3927 = icmp sge i64 %r3925, %r3926
  %r3928 = zext i1 %r3927 to i64
  store i64 %r3928, ptr %t3929
  %r3930 = load i64, ptr %t3929
  store i64 %r3930, ptr %t3914
  br label %L3918
L3918:
  %r3931 = load i64, ptr %t3914
  %r3932 = icmp ne i64 %r3931, 0
  store i64 zeroinitializer, ptr %t3933
  br i1 %r3932, label %L3934, label %L3936
L3934:
  %r3937 = call i64 @rt_m_prefix()
  store i64 %r3937, ptr %t3938
  %r3939 = call i64 @rt_m_vec_range()
  store i64 %r3939, ptr %t3940
  %r3941 = call i64 @rt_die()
  store i64 %r3941, ptr %t3942
  store i64 0, ptr %t3933
  br label %L3936
L3936:
  %r3943 = load i64, ptr %t3904
  store i64 %r3943, ptr %t3944
  %r3945 = load i64, ptr %t3944
  %r3946 = call i64 @rt_v_slot(i64 %r3945)
  store i64 %r3946, ptr %t3947
  %r3948 = load i64, ptr %t3947
  store i64 %r3948, ptr %t3949
  %r3950 = load i64, ptr %t3949
  store i64 %r3950, ptr %t3951
  store i64 8, ptr %t3952
  %r3953 = load i64, ptr %t3951
  %r3954 = load i64, ptr %t3952
  %r3955 = call i64 @rt_wadd(i64 %r3953, i64 %r3954, i64 7)
  store i64 %r3955, ptr %t3956
  %r3957 = load i64, ptr %t3956
  %r3958 = call i64 @rt_peek(i64 %r3957)
  store i64 %r3958, ptr %t3959
  store i64 -1, ptr %t3960
  %r3961 = load i64, ptr %t3959
  %r3962 = load i64, ptr %t3960
  %r3963 = icmp eq i64 %r3961, %r3962
  %r3964 = zext i1 %r3963 to i64
  store i64 %r3964, ptr %t3965
  %r3966 = load i64, ptr %t3965
  %r3967 = icmp ne i64 %r3966, 0
  store i64 zeroinitializer, ptr %t3968
  br i1 %r3967, label %L3969, label %L3971
L3969:
  %r3972 = call i64 @rt_m_prefix()
  store i64 %r3972, ptr %t3973
  %r3974 = call i64 @rt_m_vec_freed()
  store i64 %r3974, ptr %t3975
  %r3976 = call i64 @rt_die()
  store i64 %r3976, ptr %t3977
  store i64 0, ptr %t3968
  br label %L3971
L3971:
  %r3978 = load i64, ptr %t3949
  store i64 %r3978, ptr %t3979
  %r3980 = load i64, ptr %t3979
  ret i64 %r3980
}
define i64 @rt_vec_drop_elem(i64 %a84,i64 %a85) {
entry:
  %t3981 = alloca i64
  %t3982 = alloca i64
  %t3984 = alloca i64
  %t3985 = alloca i64
  %t3990 = alloca i64
  %t3998 = alloca i64
  %t4001 = alloca i64
  %t4003 = alloca i64
  %t4004 = alloca i64
  %t4009 = alloca i64
  %t4017 = alloca i64
  %t4020 = alloca i64
  %t4022 = alloca i64
  %t4023 = alloca i64
  %t4028 = alloca i64
  %t4035 = alloca i64
  %t4038 = alloca i64
  %t4039 = alloca i64
  %t4044 = alloca i64
  %t4052 = alloca i64
  %t4054 = alloca i64
  %t4056 = alloca i64
  %t4047 = alloca i64
  %t4057 = alloca i64
  %t4060 = alloca i64
  %t4063 = alloca i64
  %t4066 = alloca i64
  %t4031 = alloca i64
  %t4012 = alloca i64
  %t3993 = alloca i64
  store i64 %a84, ptr %t3981
  store i64 %a85, ptr %t3982
  %r3983 = load i64, ptr %t3981
  store i64 %r3983, ptr %t3984
  store i64 3, ptr %t3985
  %r3986 = load i64, ptr %t3984
  %r3987 = load i64, ptr %t3985
  %r3988 = icmp eq i64 %r3986, %r3987
  %r3989 = zext i1 %r3988 to i64
  store i64 %r3989, ptr %t3990
  %r3991 = load i64, ptr %t3990
  %r3992 = icmp ne i64 %r3991, 0
  store i64 zeroinitializer, ptr %t3993
  br i1 %r3992, label %L3994, label %L3995
L3994:
  %r3997 = load i64, ptr %t3982
  store i64 %r3997, ptr %t3998
  %r3999 = load i64, ptr %t3998
  %r4000 = call i64 @rt_str_free(i64 %r3999)
  store i64 %r4000, ptr %t4001
  store i64 0, ptr %t3993
  br label %L3996
L3995:
  %r4002 = load i64, ptr %t3981
  store i64 %r4002, ptr %t4003
  store i64 1000000, ptr %t4004
  %r4005 = load i64, ptr %t4003
  %r4006 = load i64, ptr %t4004
  %r4007 = icmp sge i64 %r4005, %r4006
  %r4008 = zext i1 %r4007 to i64
  store i64 %r4008, ptr %t4009
  %r4010 = load i64, ptr %t4009
  %r4011 = icmp ne i64 %r4010, 0
  store i64 zeroinitializer, ptr %t4012
  br i1 %r4011, label %L4013, label %L4014
L4013:
  %r4016 = load i64, ptr %t3982
  store i64 %r4016, ptr %t4017
  %r4018 = load i64, ptr %t4017
  %r4019 = call i64 @rt_vec_free(i64 %r4018)
  store i64 %r4019, ptr %t4020
  store i64 0, ptr %t4012
  br label %L4015
L4014:
  %r4021 = load i64, ptr %t3981
  store i64 %r4021, ptr %t4022
  store i64 1000, ptr %t4023
  %r4024 = load i64, ptr %t4022
  %r4025 = load i64, ptr %t4023
  %r4026 = icmp sge i64 %r4024, %r4025
  %r4027 = zext i1 %r4026 to i64
  store i64 %r4027, ptr %t4028
  %r4029 = load i64, ptr %t4028
  %r4030 = icmp ne i64 %r4029, 0
  store i64 zeroinitializer, ptr %t4031
  br i1 %r4030, label %L4032, label %L4034
L4032:
  store i64 12, ptr %t4035
  %r4036 = load i64, ptr %t4035
  %r4037 = call i64 @rt_st(i64 %r4036)
  store i64 %r4037, ptr %t4038
  store i64 0, ptr %t4039
  %r4040 = load i64, ptr %t4038
  %r4041 = load i64, ptr %t4039
  %r4042 = icmp eq i64 %r4040, %r4041
  %r4043 = zext i1 %r4042 to i64
  store i64 %r4043, ptr %t4044
  %r4045 = load i64, ptr %t4044
  %r4046 = icmp ne i64 %r4045, 0
  store i64 zeroinitializer, ptr %t4047
  br i1 %r4046, label %L4048, label %L4050
L4048:
  %r4051 = call i64 @rt_m_prefix()
  store i64 %r4051, ptr %t4052
  %r4053 = call i64 @rt_m_drop_hook()
  store i64 %r4053, ptr %t4054
  %r4055 = call i64 @rt_die()
  store i64 %r4055, ptr %t4056
  store i64 0, ptr %t4047
  br label %L4050
L4050:
  store i64 12, ptr %t4057
  %r4058 = load i64, ptr %t4057
  %r4059 = call i64 @rt_st(i64 %r4058)
  store i64 %r4059, ptr %t4060
  %r4061 = load i64, ptr %t4060
  %r4062 = load i64, ptr %t3981
  store i64 %r4062, ptr %t4063
  %r4064 = load i64, ptr %t4063
  %r4065 = load i64, ptr %t3982
  store i64 %r4065, ptr %t4066
  %r4067 = load i64, ptr %t4066
  %r4068 = load i64, ptr %t4060
  %r4069 = load i64, ptr %t4063
  %r4070 = load i64, ptr %t4066
  call void @tr_call2v(i64 %r4068, i64 %r4069, i64 %r4070)
  store i64 0, ptr %t4031
  br label %L4034
L4034:
  %r4071 = load i64, ptr %t4031
  store i64 %r4071, ptr %t4012
  br label %L4015
L4015:
  %r4072 = load i64, ptr %t4012
  store i64 %r4072, ptr %t3993
  br label %L3996
L3996:
  %r4073 = load i64, ptr %t3993
  ret i64 %r4073
}
define i64 @rt_vec_copy_elem(i64 %a86,i64 %a87) {
entry:
  %t4074 = alloca i64
  %t4075 = alloca i64
  %t4077 = alloca i64
  %t4078 = alloca i64
  %t4083 = alloca i64
  %t4091 = alloca i64
  %t4094 = alloca i64
  %t4086 = alloca i64
  %t4098 = alloca i64
  %t4099 = alloca i64
  %t4104 = alloca i64
  %t4112 = alloca i64
  %t4115 = alloca i64
  %t4107 = alloca i64
  %t4119 = alloca i64
  %t4120 = alloca i64
  %t4125 = alloca i64
  %t4132 = alloca i64
  %t4135 = alloca i64
  %t4136 = alloca i64
  %t4141 = alloca i64
  %t4149 = alloca i64
  %t4151 = alloca i64
  %t4153 = alloca i64
  %t4144 = alloca i64
  %t4154 = alloca i64
  %t4157 = alloca i64
  %t4160 = alloca i64
  %t4163 = alloca i64
  %t4169 = alloca i64
  %t4128 = alloca i64
  %t4173 = alloca i64
  store i64 %a86, ptr %t4074
  store i64 %a87, ptr %t4075
  %r4076 = load i64, ptr %t4074
  store i64 %r4076, ptr %t4077
  store i64 3, ptr %t4078
  %r4079 = load i64, ptr %t4077
  %r4080 = load i64, ptr %t4078
  %r4081 = icmp eq i64 %r4079, %r4080
  %r4082 = zext i1 %r4081 to i64
  store i64 %r4082, ptr %t4083
  %r4084 = load i64, ptr %t4083
  %r4085 = icmp ne i64 %r4084, 0
  store i64 zeroinitializer, ptr %t4086
  br i1 %r4085, label %L4087, label %L4089
L4087:
  %r4090 = load i64, ptr %t4075
  store i64 %r4090, ptr %t4091
  %r4092 = load i64, ptr %t4091
  %r4093 = call i64 @rt_str_copy(i64 %r4092)
  store i64 %r4093, ptr %t4094
  %r4095 = load i64, ptr %t4094
  ret i64 %r4095
L4096:
  store i64 0, ptr %t4086
  br label %L4089
L4089:
  %r4097 = load i64, ptr %t4074
  store i64 %r4097, ptr %t4098
  store i64 1000000, ptr %t4099
  %r4100 = load i64, ptr %t4098
  %r4101 = load i64, ptr %t4099
  %r4102 = icmp sge i64 %r4100, %r4101
  %r4103 = zext i1 %r4102 to i64
  store i64 %r4103, ptr %t4104
  %r4105 = load i64, ptr %t4104
  %r4106 = icmp ne i64 %r4105, 0
  store i64 zeroinitializer, ptr %t4107
  br i1 %r4106, label %L4108, label %L4110
L4108:
  %r4111 = load i64, ptr %t4075
  store i64 %r4111, ptr %t4112
  %r4113 = load i64, ptr %t4112
  %r4114 = call i64 @rt_vec_copy(i64 %r4113)
  store i64 %r4114, ptr %t4115
  %r4116 = load i64, ptr %t4115
  ret i64 %r4116
L4117:
  store i64 0, ptr %t4107
  br label %L4110
L4110:
  %r4118 = load i64, ptr %t4074
  store i64 %r4118, ptr %t4119
  store i64 1000, ptr %t4120
  %r4121 = load i64, ptr %t4119
  %r4122 = load i64, ptr %t4120
  %r4123 = icmp sge i64 %r4121, %r4122
  %r4124 = zext i1 %r4123 to i64
  store i64 %r4124, ptr %t4125
  %r4126 = load i64, ptr %t4125
  %r4127 = icmp ne i64 %r4126, 0
  store i64 zeroinitializer, ptr %t4128
  br i1 %r4127, label %L4129, label %L4131
L4129:
  store i64 11, ptr %t4132
  %r4133 = load i64, ptr %t4132
  %r4134 = call i64 @rt_st(i64 %r4133)
  store i64 %r4134, ptr %t4135
  store i64 0, ptr %t4136
  %r4137 = load i64, ptr %t4135
  %r4138 = load i64, ptr %t4136
  %r4139 = icmp eq i64 %r4137, %r4138
  %r4140 = zext i1 %r4139 to i64
  store i64 %r4140, ptr %t4141
  %r4142 = load i64, ptr %t4141
  %r4143 = icmp ne i64 %r4142, 0
  store i64 zeroinitializer, ptr %t4144
  br i1 %r4143, label %L4145, label %L4147
L4145:
  %r4148 = call i64 @rt_m_prefix()
  store i64 %r4148, ptr %t4149
  %r4150 = call i64 @rt_m_copy_hook()
  store i64 %r4150, ptr %t4151
  %r4152 = call i64 @rt_die()
  store i64 %r4152, ptr %t4153
  store i64 0, ptr %t4144
  br label %L4147
L4147:
  store i64 11, ptr %t4154
  %r4155 = load i64, ptr %t4154
  %r4156 = call i64 @rt_st(i64 %r4155)
  store i64 %r4156, ptr %t4157
  %r4158 = load i64, ptr %t4157
  %r4159 = load i64, ptr %t4074
  store i64 %r4159, ptr %t4160
  %r4161 = load i64, ptr %t4160
  %r4162 = load i64, ptr %t4075
  store i64 %r4162, ptr %t4163
  %r4164 = load i64, ptr %t4163
  %r4165 = load i64, ptr %t4157
  %r4166 = load i64, ptr %t4160
  %r4167 = load i64, ptr %t4163
  %r4168 = call i64 @tr_call2(i64 %r4165, i64 %r4166, i64 %r4167)
  store i64 %r4168, ptr %t4169
  %r4170 = load i64, ptr %t4169
  ret i64 %r4170
L4171:
  store i64 0, ptr %t4128
  br label %L4131
L4131:
  %r4172 = load i64, ptr %t4075
  store i64 %r4172, ptr %t4173
  %r4174 = load i64, ptr %t4173
  ret i64 %r4174
}
define i64 @rt_vec_free(i64 %a88) {
entry:
  %t4175 = alloca i64
  %t4177 = alloca i64
  %t4178 = alloca i64
  %t4183 = alloca i64
  %t4190 = alloca i64
  %t4186 = alloca i64
  %t4194 = alloca i64
  %t4197 = alloca i64
  %t4199 = alloca i64
  %t4201 = alloca i64
  %t4204 = alloca i64
  %t4206 = alloca i64
  %t4208 = alloca i64
  %t4209 = alloca i64
  %t4213 = alloca i64
  %t4216 = alloca i64
  %t4218 = alloca i64
  %t4219 = alloca i64
  %t4221 = alloca i64
  %t4226 = alloca i64
  %t4228 = alloca i64
  %t4233 = alloca i64
  %t4237 = alloca i64
  %t4240 = alloca i64
  %t4243 = alloca i64
  %t4244 = alloca i64
  %t4248 = alloca i64
  %t4251 = alloca i64
  %t4253 = alloca i64
  %t4254 = alloca i64
  %t4258 = alloca i64
  %t4262 = alloca i64
  %t4265 = alloca i64
  %t4268 = alloca i64
  %t4269 = alloca i64
  %t4273 = alloca i64
  %t4276 = alloca i64
  %t4279 = alloca i64
  %t4281 = alloca i64
  %t4283 = alloca i64
  %t4284 = alloca i64
  %t4288 = alloca i64
  %t4291 = alloca i64
  %t4295 = alloca i64
  %t4296 = alloca i64
  %t4300 = alloca i64
  %t4302 = alloca i64
  %t4305 = alloca i64
  %t4307 = alloca i64
  %t4308 = alloca i64
  %t4312 = alloca i64
  %t4314 = alloca i64
  %t4317 = alloca i64
  %t4319 = alloca i64
  %t4321 = alloca i64
  %t4324 = alloca i64
  %t4325 = alloca i64
  %t4329 = alloca i64
  %t4332 = alloca i64
  %t4333 = alloca i64
  %t4336 = alloca i64
  %t4337 = alloca i64
  %t4341 = alloca i64
  %t4344 = alloca i64
  %t4345 = alloca i64
  %t4347 = alloca i64
  %t4350 = alloca i64
  %t4351 = alloca i64
  %t4355 = alloca i64
  %t4358 = alloca i64
  %t4359 = alloca i64
  store i64 %a88, ptr %t4175
  %r4176 = load i64, ptr %t4175
  store i64 %r4176, ptr %t4177
  store i64 -1, ptr %t4178
  %r4179 = load i64, ptr %t4177
  %r4180 = load i64, ptr %t4178
  %r4181 = icmp eq i64 %r4179, %r4180
  %r4182 = zext i1 %r4181 to i64
  store i64 %r4182, ptr %t4183
  %r4184 = load i64, ptr %t4183
  %r4185 = icmp ne i64 %r4184, 0
  store i64 zeroinitializer, ptr %t4186
  br i1 %r4185, label %L4187, label %L4189
L4187:
  store i64 0, ptr %t4190
  %r4191 = load i64, ptr %t4190
  ret i64 %r4191
L4192:
  store i64 0, ptr %t4186
  br label %L4189
L4189:
  %r4193 = load i64, ptr %t4175
  store i64 %r4193, ptr %t4194
  %r4195 = load i64, ptr %t4194
  %r4196 = call i64 @rt_vec_obj(i64 %r4195)
  store i64 %r4196, ptr %t4197
  %r4198 = load i64, ptr %t4197
  store i64 %r4198, ptr %t4199
  %r4200 = load i64, ptr %t4199
  store i64 %r4200, ptr %t4201
  %r4202 = load i64, ptr %t4201
  %r4203 = call i64 @rt_peek(i64 %r4202)
  store i64 %r4203, ptr %t4204
  %r4205 = load i64, ptr %t4204
  store i64 %r4205, ptr %t4206
  %r4207 = load i64, ptr %t4199
  store i64 %r4207, ptr %t4208
  store i64 24, ptr %t4209
  %r4210 = load i64, ptr %t4208
  %r4211 = load i64, ptr %t4209
  %r4212 = call i64 @rt_wadd(i64 %r4210, i64 %r4211, i64 7)
  store i64 %r4212, ptr %t4213
  %r4214 = load i64, ptr %t4213
  %r4215 = call i64 @rt_peek(i64 %r4214)
  store i64 %r4215, ptr %t4216
  %r4217 = load i64, ptr %t4216
  store i64 %r4217, ptr %t4218
  store i64 0, ptr %t4219
  %r4220 = load i64, ptr %t4219
  store i64 %r4220, ptr %t4221
  br label %L4222
L4222:
  %r4225 = load i64, ptr %t4221
  store i64 %r4225, ptr %t4226
  %r4227 = load i64, ptr %t4206
  store i64 %r4227, ptr %t4228
  %r4229 = load i64, ptr %t4226
  %r4230 = load i64, ptr %t4228
  %r4231 = icmp slt i64 %r4229, %r4230
  %r4232 = zext i1 %r4231 to i64
  store i64 %r4232, ptr %t4233
  %r4234 = load i64, ptr %t4233
  %r4235 = icmp ne i64 %r4234, 0
  br i1 %r4235, label %L4223, label %L4224
L4223:
  %r4236 = load i64, ptr %t4218
  store i64 %r4236, ptr %t4237
  %r4238 = load i64, ptr %t4237
  %r4239 = load i64, ptr %t4175
  store i64 %r4239, ptr %t4240
  %r4241 = load i64, ptr %t4240
  %r4242 = call i64 @rt_v_slot(i64 %r4241)
  store i64 %r4242, ptr %t4243
  store i64 16, ptr %t4244
  %r4245 = load i64, ptr %t4243
  %r4246 = load i64, ptr %t4244
  %r4247 = call i64 @rt_wadd(i64 %r4245, i64 %r4246, i64 7)
  store i64 %r4247, ptr %t4248
  %r4249 = load i64, ptr %t4248
  %r4250 = call i64 @rt_peek(i64 %r4249)
  store i64 %r4250, ptr %t4251
  %r4252 = load i64, ptr %t4221
  store i64 %r4252, ptr %t4253
  store i64 8, ptr %t4254
  %r4255 = load i64, ptr %t4253
  %r4256 = load i64, ptr %t4254
  %r4257 = call i64 @rt_wmul(i64 %r4255, i64 %r4256, i64 7)
  store i64 %r4257, ptr %t4258
  %r4259 = load i64, ptr %t4251
  %r4260 = load i64, ptr %t4258
  %r4261 = call i64 @rt_wadd(i64 %r4259, i64 %r4260, i64 7)
  store i64 %r4261, ptr %t4262
  %r4263 = load i64, ptr %t4262
  %r4264 = call i64 @rt_peek(i64 %r4263)
  store i64 %r4264, ptr %t4265
  %r4266 = load i64, ptr %t4265
  %r4267 = call i64 @rt_vec_drop_elem(i64 %r4238,i64 %r4266)
  store i64 %r4267, ptr %t4268
  store i64 1, ptr %t4269
  %r4270 = load i64, ptr %t4221
  %r4271 = load i64, ptr %t4269
  %r4272 = call i64 @rt_wadd(i64 %r4270, i64 %r4271, i64 7)
  store i64 %r4272, ptr %t4273
  %r4274 = load i64, ptr %t4273
  store i64 %r4274, ptr %t4221
  br label %L4222
L4224:
  %r4275 = load i64, ptr %t4175
  store i64 %r4275, ptr %t4276
  %r4277 = load i64, ptr %t4276
  %r4278 = call i64 @rt_v_slot(i64 %r4277)
  store i64 %r4278, ptr %t4279
  %r4280 = load i64, ptr %t4279
  store i64 %r4280, ptr %t4281
  %r4282 = load i64, ptr %t4281
  store i64 %r4282, ptr %t4283
  store i64 16, ptr %t4284
  %r4285 = load i64, ptr %t4283
  %r4286 = load i64, ptr %t4284
  %r4287 = call i64 @rt_wadd(i64 %r4285, i64 %r4286, i64 7)
  store i64 %r4287, ptr %t4288
  %r4289 = load i64, ptr %t4288
  %r4290 = call i64 @rt_peek(i64 %r4289)
  store i64 %r4290, ptr %t4291
  %r4292 = load i64, ptr %t4291
  %r4293 = load i64, ptr %t4291
  call void @free(i64 %r4293)
  %r4294 = load i64, ptr %t4281
  store i64 %r4294, ptr %t4295
  store i64 16, ptr %t4296
  %r4297 = load i64, ptr %t4295
  %r4298 = load i64, ptr %t4296
  %r4299 = call i64 @rt_wadd(i64 %r4297, i64 %r4298, i64 7)
  store i64 %r4299, ptr %t4300
  %r4301 = load i64, ptr %t4300
  store i64 0, ptr %t4302
  %r4303 = load i64, ptr %t4302
  %r4304 = call i64 @rt_poke(i64 %r4301,i64 %r4303)
  store i64 %r4304, ptr %t4305
  %r4306 = load i64, ptr %t4281
  store i64 %r4306, ptr %t4307
  store i64 8, ptr %t4308
  %r4309 = load i64, ptr %t4307
  %r4310 = load i64, ptr %t4308
  %r4311 = call i64 @rt_wadd(i64 %r4309, i64 %r4310, i64 7)
  store i64 %r4311, ptr %t4312
  %r4313 = load i64, ptr %t4312
  store i64 -1, ptr %t4314
  %r4315 = load i64, ptr %t4314
  %r4316 = call i64 @rt_poke(i64 %r4313,i64 %r4315)
  store i64 %r4316, ptr %t4317
  %r4318 = load i64, ptr %t4281
  store i64 %r4318, ptr %t4319
  %r4320 = load i64, ptr %t4319
  store i64 8, ptr %t4321
  %r4322 = load i64, ptr %t4321
  %r4323 = call i64 @rt_st(i64 %r4322)
  store i64 %r4323, ptr %t4324
  store i64 1, ptr %t4325
  %r4326 = load i64, ptr %t4324
  %r4327 = load i64, ptr %t4325
  %r4328 = call i64 @rt_wsub(i64 %r4326, i64 %r4327, i64 7)
  store i64 %r4328, ptr %t4329
  %r4330 = load i64, ptr %t4329
  %r4331 = call i64 @rt_poke(i64 %r4320,i64 %r4330)
  store i64 %r4331, ptr %t4332
  store i64 8, ptr %t4333
  %r4334 = load i64, ptr %t4333
  %r4335 = load i64, ptr %t4175
  store i64 %r4335, ptr %t4336
  store i64 1, ptr %t4337
  %r4338 = load i64, ptr %t4336
  %r4339 = load i64, ptr %t4337
  %r4340 = call i64 @rt_wadd(i64 %r4338, i64 %r4339, i64 7)
  store i64 %r4340, ptr %t4341
  %r4342 = load i64, ptr %t4341
  %r4343 = call i64 @rt_set_st(i64 %r4334,i64 %r4342)
  store i64 %r4343, ptr %t4344
  store i64 9, ptr %t4345
  %r4346 = load i64, ptr %t4345
  store i64 9, ptr %t4347
  %r4348 = load i64, ptr %t4347
  %r4349 = call i64 @rt_st(i64 %r4348)
  store i64 %r4349, ptr %t4350
  store i64 1, ptr %t4351
  %r4352 = load i64, ptr %t4350
  %r4353 = load i64, ptr %t4351
  %r4354 = call i64 @rt_wsub(i64 %r4352, i64 %r4353, i64 7)
  store i64 %r4354, ptr %t4355
  %r4356 = load i64, ptr %t4355
  %r4357 = call i64 @rt_set_st(i64 %r4346,i64 %r4356)
  store i64 %r4357, ptr %t4358
  store i64 0, ptr %t4359
  %r4360 = load i64, ptr %t4359
  ret i64 %r4360
}
define i64 @rt_vec_len(i64 %a89) {
entry:
  %t4361 = alloca i64
  %t4363 = alloca i64
  %t4366 = alloca i64
  %t4369 = alloca i64
  store i64 %a89, ptr %t4361
  %r4362 = load i64, ptr %t4361
  store i64 %r4362, ptr %t4363
  %r4364 = load i64, ptr %t4363
  %r4365 = call i64 @rt_vec_obj(i64 %r4364)
  store i64 %r4365, ptr %t4366
  %r4367 = load i64, ptr %t4366
  %r4368 = call i64 @rt_peek(i64 %r4367)
  store i64 %r4368, ptr %t4369
  %r4370 = load i64, ptr %t4369
  ret i64 %r4370
}
define i64 @rt_vec_push(i64 %a90,i64 %a91) {
entry:
  %t4371 = alloca i64
  %t4372 = alloca i64
  %t4374 = alloca i64
  %t4377 = alloca i64
  %t4379 = alloca i64
  %t4381 = alloca i64
  %t4384 = alloca i64
  %t4386 = alloca i64
  %t4388 = alloca i64
  %t4389 = alloca i64
  %t4393 = alloca i64
  %t4395 = alloca i64
  %t4396 = alloca i64
  %t4400 = alloca i64
  %t4403 = alloca i64
  %t4408 = alloca i64
  %t4416 = alloca i64
  %t4417 = alloca i64
  %t4421 = alloca i64
  %t4424 = alloca i64
  %t4427 = alloca i64
  %t4428 = alloca i64
  %t4432 = alloca i64
  %t4434 = alloca i64
  %t4437 = alloca i64
  %t4439 = alloca i64
  %t4441 = alloca i64
  %t4443 = alloca i64
  %t4444 = alloca i64
  %t4448 = alloca i64
  %t4453 = alloca i64
  %t4461 = alloca i64
  %t4456 = alloca i64
  %t4463 = alloca i64
  %t4464 = alloca i64
  %t4468 = alloca i64
  %t4471 = alloca i64
  %t4472 = alloca i64
  %t4476 = alloca i64
  %t4479 = alloca i64
  %t4482 = alloca i64
  %t4483 = alloca i64
  %t4487 = alloca i64
  %t4490 = alloca i64
  %t4493 = alloca i64
  %t4495 = alloca i64
  %t4496 = alloca i64
  %t4500 = alloca i64
  %t4503 = alloca i64
  %t4506 = alloca i64
  %t4411 = alloca i64
  %t4508 = alloca i64
  %t4509 = alloca i64
  %t4513 = alloca i64
  %t4516 = alloca i64
  %t4518 = alloca i64
  %t4519 = alloca i64
  %t4523 = alloca i64
  %t4527 = alloca i64
  %t4530 = alloca i64
  %t4533 = alloca i64
  %t4535 = alloca i64
  %t4538 = alloca i64
  %t4539 = alloca i64
  %t4543 = alloca i64
  %t4546 = alloca i64
  %t4547 = alloca i64
  store i64 %a90, ptr %t4371
  store i64 %a91, ptr %t4372
  %r4373 = load i64, ptr %t4371
  store i64 %r4373, ptr %t4374
  %r4375 = load i64, ptr %t4374
  %r4376 = call i64 @rt_vec_obj(i64 %r4375)
  store i64 %r4376, ptr %t4377
  %r4378 = load i64, ptr %t4377
  store i64 %r4378, ptr %t4379
  %r4380 = load i64, ptr %t4379
  store i64 %r4380, ptr %t4381
  %r4382 = load i64, ptr %t4381
  %r4383 = call i64 @rt_peek(i64 %r4382)
  store i64 %r4383, ptr %t4384
  %r4385 = load i64, ptr %t4384
  store i64 %r4385, ptr %t4386
  %r4387 = load i64, ptr %t4386
  store i64 %r4387, ptr %t4388
  store i64 1, ptr %t4389
  %r4390 = load i64, ptr %t4388
  %r4391 = load i64, ptr %t4389
  %r4392 = call i64 @rt_wadd(i64 %r4390, i64 %r4391, i64 7)
  store i64 %r4392, ptr %t4393
  %r4394 = load i64, ptr %t4379
  store i64 %r4394, ptr %t4395
  store i64 8, ptr %t4396
  %r4397 = load i64, ptr %t4395
  %r4398 = load i64, ptr %t4396
  %r4399 = call i64 @rt_wadd(i64 %r4397, i64 %r4398, i64 7)
  store i64 %r4399, ptr %t4400
  %r4401 = load i64, ptr %t4400
  %r4402 = call i64 @rt_peek(i64 %r4401)
  store i64 %r4402, ptr %t4403
  %r4404 = load i64, ptr %t4393
  %r4405 = load i64, ptr %t4403
  %r4406 = icmp sgt i64 %r4404, %r4405
  %r4407 = zext i1 %r4406 to i64
  store i64 %r4407, ptr %t4408
  %r4409 = load i64, ptr %t4408
  %r4410 = icmp ne i64 %r4409, 0
  store i64 zeroinitializer, ptr %t4411
  br i1 %r4410, label %L4412, label %L4414
L4412:
  %r4415 = load i64, ptr %t4379
  store i64 %r4415, ptr %t4416
  store i64 8, ptr %t4417
  %r4418 = load i64, ptr %t4416
  %r4419 = load i64, ptr %t4417
  %r4420 = call i64 @rt_wadd(i64 %r4418, i64 %r4419, i64 7)
  store i64 %r4420, ptr %t4421
  %r4422 = load i64, ptr %t4421
  %r4423 = call i64 @rt_peek(i64 %r4422)
  store i64 %r4423, ptr %t4424
  %r4425 = load i64, ptr %t4424
  %r4426 = load i64, ptr %t4386
  store i64 %r4426, ptr %t4427
  store i64 1, ptr %t4428
  %r4429 = load i64, ptr %t4427
  %r4430 = load i64, ptr %t4428
  %r4431 = call i64 @rt_wadd(i64 %r4429, i64 %r4430, i64 7)
  store i64 %r4431, ptr %t4432
  %r4433 = load i64, ptr %t4432
  store i64 8, ptr %t4434
  %r4435 = load i64, ptr %t4434
  %r4436 = call i64 @rt_grown_cap(i64 %r4425,i64 %r4433,i64 %r4435)
  store i64 %r4436, ptr %t4437
  %r4438 = load i64, ptr %t4437
  store i64 %r4438, ptr %t4439
  %r4440 = load i64, ptr %t4439
  store i64 %r4440, ptr %t4441
  %r4442 = call i64 @rt_max_word()
  store i64 %r4442, ptr %t4443
  store i64 8, ptr %t4444
  %r4445 = load i64, ptr %t4443
  %r4446 = load i64, ptr %t4444
  %r4447 = call i64 @rt_wquotient(i64 %r4445, i64 %r4446, i64 7)
  store i64 %r4447, ptr %t4448
  %r4449 = load i64, ptr %t4441
  %r4450 = load i64, ptr %t4448
  %r4451 = icmp sgt i64 %r4449, %r4450
  %r4452 = zext i1 %r4451 to i64
  store i64 %r4452, ptr %t4453
  %r4454 = load i64, ptr %t4453
  %r4455 = icmp ne i64 %r4454, 0
  store i64 zeroinitializer, ptr %t4456
  br i1 %r4455, label %L4457, label %L4459
L4457:
  %r4460 = call i64 @rt_sv_fail()
  store i64 %r4460, ptr %t4461
  store i64 0, ptr %t4456
  br label %L4459
L4459:
  %r4462 = load i64, ptr %t4379
  store i64 %r4462, ptr %t4463
  store i64 16, ptr %t4464
  %r4465 = load i64, ptr %t4463
  %r4466 = load i64, ptr %t4464
  %r4467 = call i64 @rt_wadd(i64 %r4465, i64 %r4466, i64 7)
  store i64 %r4467, ptr %t4468
  %r4469 = load i64, ptr %t4468
  %r4470 = load i64, ptr %t4379
  store i64 %r4470, ptr %t4471
  store i64 16, ptr %t4472
  %r4473 = load i64, ptr %t4471
  %r4474 = load i64, ptr %t4472
  %r4475 = call i64 @rt_wadd(i64 %r4473, i64 %r4474, i64 7)
  store i64 %r4475, ptr %t4476
  %r4477 = load i64, ptr %t4476
  %r4478 = call i64 @rt_peek(i64 %r4477)
  store i64 %r4478, ptr %t4479
  %r4480 = load i64, ptr %t4479
  %r4481 = load i64, ptr %t4439
  store i64 %r4481, ptr %t4482
  store i64 8, ptr %t4483
  %r4484 = load i64, ptr %t4482
  %r4485 = load i64, ptr %t4483
  %r4486 = call i64 @rt_wmul(i64 %r4484, i64 %r4485, i64 7)
  store i64 %r4486, ptr %t4487
  %r4488 = load i64, ptr %t4487
  %r4489 = call i64 @rt_resize(i64 %r4480,i64 %r4488)
  store i64 %r4489, ptr %t4490
  %r4491 = load i64, ptr %t4490
  %r4492 = call i64 @rt_poke(i64 %r4469,i64 %r4491)
  store i64 %r4492, ptr %t4493
  %r4494 = load i64, ptr %t4379
  store i64 %r4494, ptr %t4495
  store i64 8, ptr %t4496
  %r4497 = load i64, ptr %t4495
  %r4498 = load i64, ptr %t4496
  %r4499 = call i64 @rt_wadd(i64 %r4497, i64 %r4498, i64 7)
  store i64 %r4499, ptr %t4500
  %r4501 = load i64, ptr %t4500
  %r4502 = load i64, ptr %t4439
  store i64 %r4502, ptr %t4503
  %r4504 = load i64, ptr %t4503
  %r4505 = call i64 @rt_poke(i64 %r4501,i64 %r4504)
  store i64 %r4505, ptr %t4506
  store i64 0, ptr %t4411
  br label %L4414
L4414:
  %r4507 = load i64, ptr %t4379
  store i64 %r4507, ptr %t4508
  store i64 16, ptr %t4509
  %r4510 = load i64, ptr %t4508
  %r4511 = load i64, ptr %t4509
  %r4512 = call i64 @rt_wadd(i64 %r4510, i64 %r4511, i64 7)
  store i64 %r4512, ptr %t4513
  %r4514 = load i64, ptr %t4513
  %r4515 = call i64 @rt_peek(i64 %r4514)
  store i64 %r4515, ptr %t4516
  %r4517 = load i64, ptr %t4386
  store i64 %r4517, ptr %t4518
  store i64 8, ptr %t4519
  %r4520 = load i64, ptr %t4518
  %r4521 = load i64, ptr %t4519
  %r4522 = call i64 @rt_wmul(i64 %r4520, i64 %r4521, i64 7)
  store i64 %r4522, ptr %t4523
  %r4524 = load i64, ptr %t4516
  %r4525 = load i64, ptr %t4523
  %r4526 = call i64 @rt_wadd(i64 %r4524, i64 %r4525, i64 7)
  store i64 %r4526, ptr %t4527
  %r4528 = load i64, ptr %t4527
  %r4529 = load i64, ptr %t4372
  store i64 %r4529, ptr %t4530
  %r4531 = load i64, ptr %t4530
  %r4532 = call i64 @rt_poke(i64 %r4528,i64 %r4531)
  store i64 %r4532, ptr %t4533
  %r4534 = load i64, ptr %t4379
  store i64 %r4534, ptr %t4535
  %r4536 = load i64, ptr %t4535
  %r4537 = load i64, ptr %t4386
  store i64 %r4537, ptr %t4538
  store i64 1, ptr %t4539
  %r4540 = load i64, ptr %t4538
  %r4541 = load i64, ptr %t4539
  %r4542 = call i64 @rt_wadd(i64 %r4540, i64 %r4541, i64 7)
  store i64 %r4542, ptr %t4543
  %r4544 = load i64, ptr %t4543
  %r4545 = call i64 @rt_poke(i64 %r4536,i64 %r4544)
  store i64 %r4545, ptr %t4546
  store i64 0, ptr %t4547
  %r4548 = load i64, ptr %t4547
  ret i64 %r4548
}
define i64 @rt_oob(i64 %a92) {
entry:
  %t4549 = alloca i64
  %t4551 = alloca i64
  %t4553 = alloca i64
  %t4555 = alloca i64
  %t4558 = alloca i64
  %t4560 = alloca i64
  store i64 %a92, ptr %t4549
  %r4550 = call i64 @rt_m_prefix()
  store i64 %r4550, ptr %t4551
  %r4552 = call i64 @rt_m_oob()
  store i64 %r4552, ptr %t4553
  %r4554 = load i64, ptr %t4549
  store i64 %r4554, ptr %t4555
  %r4556 = load i64, ptr %t4555
  %r4557 = call i64 @rt_err_int(i64 %r4556)
  store i64 %r4557, ptr %t4558
  %r4559 = call i64 @rt_die()
  store i64 %r4559, ptr %t4560
  %r4561 = load i64, ptr %t4560
  ret i64 %r4561
}
define i64 @rt_vec_get(i64 %a93,i64 %a94) {
entry:
  %t4562 = alloca i64
  %t4563 = alloca i64
  %t4565 = alloca i64
  %t4568 = alloca i64
  %t4570 = alloca i64
  %t4572 = alloca i64
  %t4573 = alloca i64
  %t4578 = alloca i64
  %t4580 = alloca i64
  %t4586 = alloca i64
  %t4588 = alloca i64
  %t4591 = alloca i64
  %t4596 = alloca i64
  %t4605 = alloca i64
  %t4608 = alloca i64
  %t4611 = alloca i64
  %t4600 = alloca i64
  %t4613 = alloca i64
  %t4614 = alloca i64
  %t4618 = alloca i64
  %t4621 = alloca i64
  %t4623 = alloca i64
  %t4624 = alloca i64
  %t4628 = alloca i64
  %t4632 = alloca i64
  %t4635 = alloca i64
  store i64 %a93, ptr %t4562
  store i64 %a94, ptr %t4563
  %r4564 = load i64, ptr %t4562
  store i64 %r4564, ptr %t4565
  %r4566 = load i64, ptr %t4565
  %r4567 = call i64 @rt_vec_obj(i64 %r4566)
  store i64 %r4567, ptr %t4568
  %r4569 = load i64, ptr %t4568
  store i64 %r4569, ptr %t4570
  %r4571 = load i64, ptr %t4563
  store i64 %r4571, ptr %t4572
  store i64 0, ptr %t4573
  %r4574 = load i64, ptr %t4572
  %r4575 = load i64, ptr %t4573
  %r4576 = icmp slt i64 %r4574, %r4575
  %r4577 = zext i1 %r4576 to i64
  store i64 %r4577, ptr %t4578
  %r4579 = load i64, ptr %t4578
  store i64 %r4579, ptr %t4580
  %r4581 = load i64, ptr %t4580
  %r4582 = icmp ne i64 %r4581, 0
  br i1 %r4582, label %L4584, label %L4583
L4583:
  %r4585 = load i64, ptr %t4563
  store i64 %r4585, ptr %t4586
  %r4587 = load i64, ptr %t4570
  store i64 %r4587, ptr %t4588
  %r4589 = load i64, ptr %t4588
  %r4590 = call i64 @rt_peek(i64 %r4589)
  store i64 %r4590, ptr %t4591
  %r4592 = load i64, ptr %t4586
  %r4593 = load i64, ptr %t4591
  %r4594 = icmp sge i64 %r4592, %r4593
  %r4595 = zext i1 %r4594 to i64
  store i64 %r4595, ptr %t4596
  %r4597 = load i64, ptr %t4596
  store i64 %r4597, ptr %t4580
  br label %L4584
L4584:
  %r4598 = load i64, ptr %t4580
  %r4599 = icmp ne i64 %r4598, 0
  store i64 zeroinitializer, ptr %t4600
  br i1 %r4599, label %L4601, label %L4603
L4601:
  %r4604 = load i64, ptr %t4570
  store i64 %r4604, ptr %t4605
  %r4606 = load i64, ptr %t4605
  %r4607 = call i64 @rt_peek(i64 %r4606)
  store i64 %r4607, ptr %t4608
  %r4609 = load i64, ptr %t4608
  %r4610 = call i64 @rt_oob(i64 %r4609)
  store i64 %r4610, ptr %t4611
  store i64 0, ptr %t4600
  br label %L4603
L4603:
  %r4612 = load i64, ptr %t4570
  store i64 %r4612, ptr %t4613
  store i64 16, ptr %t4614
  %r4615 = load i64, ptr %t4613
  %r4616 = load i64, ptr %t4614
  %r4617 = call i64 @rt_wadd(i64 %r4615, i64 %r4616, i64 7)
  store i64 %r4617, ptr %t4618
  %r4619 = load i64, ptr %t4618
  %r4620 = call i64 @rt_peek(i64 %r4619)
  store i64 %r4620, ptr %t4621
  %r4622 = load i64, ptr %t4563
  store i64 %r4622, ptr %t4623
  store i64 8, ptr %t4624
  %r4625 = load i64, ptr %t4623
  %r4626 = load i64, ptr %t4624
  %r4627 = call i64 @rt_wmul(i64 %r4625, i64 %r4626, i64 7)
  store i64 %r4627, ptr %t4628
  %r4629 = load i64, ptr %t4621
  %r4630 = load i64, ptr %t4628
  %r4631 = call i64 @rt_wadd(i64 %r4629, i64 %r4630, i64 7)
  store i64 %r4631, ptr %t4632
  %r4633 = load i64, ptr %t4632
  %r4634 = call i64 @rt_peek(i64 %r4633)
  store i64 %r4634, ptr %t4635
  %r4636 = load i64, ptr %t4635
  ret i64 %r4636
}
define i64 @rt_vec_set(i64 %a95,i64 %a96,i64 %a97) {
entry:
  %t4637 = alloca i64
  %t4638 = alloca i64
  %t4639 = alloca i64
  %t4641 = alloca i64
  %t4644 = alloca i64
  %t4646 = alloca i64
  %t4648 = alloca i64
  %t4649 = alloca i64
  %t4654 = alloca i64
  %t4656 = alloca i64
  %t4662 = alloca i64
  %t4664 = alloca i64
  %t4667 = alloca i64
  %t4672 = alloca i64
  %t4681 = alloca i64
  %t4684 = alloca i64
  %t4687 = alloca i64
  %t4676 = alloca i64
  %t4689 = alloca i64
  %t4690 = alloca i64
  %t4694 = alloca i64
  %t4697 = alloca i64
  %t4699 = alloca i64
  %t4700 = alloca i64
  %t4704 = alloca i64
  %t4708 = alloca i64
  %t4711 = alloca i64
  %t4714 = alloca i64
  %t4715 = alloca i64
  store i64 %a95, ptr %t4637
  store i64 %a96, ptr %t4638
  store i64 %a97, ptr %t4639
  %r4640 = load i64, ptr %t4637
  store i64 %r4640, ptr %t4641
  %r4642 = load i64, ptr %t4641
  %r4643 = call i64 @rt_vec_obj(i64 %r4642)
  store i64 %r4643, ptr %t4644
  %r4645 = load i64, ptr %t4644
  store i64 %r4645, ptr %t4646
  %r4647 = load i64, ptr %t4638
  store i64 %r4647, ptr %t4648
  store i64 0, ptr %t4649
  %r4650 = load i64, ptr %t4648
  %r4651 = load i64, ptr %t4649
  %r4652 = icmp slt i64 %r4650, %r4651
  %r4653 = zext i1 %r4652 to i64
  store i64 %r4653, ptr %t4654
  %r4655 = load i64, ptr %t4654
  store i64 %r4655, ptr %t4656
  %r4657 = load i64, ptr %t4656
  %r4658 = icmp ne i64 %r4657, 0
  br i1 %r4658, label %L4660, label %L4659
L4659:
  %r4661 = load i64, ptr %t4638
  store i64 %r4661, ptr %t4662
  %r4663 = load i64, ptr %t4646
  store i64 %r4663, ptr %t4664
  %r4665 = load i64, ptr %t4664
  %r4666 = call i64 @rt_peek(i64 %r4665)
  store i64 %r4666, ptr %t4667
  %r4668 = load i64, ptr %t4662
  %r4669 = load i64, ptr %t4667
  %r4670 = icmp sge i64 %r4668, %r4669
  %r4671 = zext i1 %r4670 to i64
  store i64 %r4671, ptr %t4672
  %r4673 = load i64, ptr %t4672
  store i64 %r4673, ptr %t4656
  br label %L4660
L4660:
  %r4674 = load i64, ptr %t4656
  %r4675 = icmp ne i64 %r4674, 0
  store i64 zeroinitializer, ptr %t4676
  br i1 %r4675, label %L4677, label %L4679
L4677:
  %r4680 = load i64, ptr %t4646
  store i64 %r4680, ptr %t4681
  %r4682 = load i64, ptr %t4681
  %r4683 = call i64 @rt_peek(i64 %r4682)
  store i64 %r4683, ptr %t4684
  %r4685 = load i64, ptr %t4684
  %r4686 = call i64 @rt_oob(i64 %r4685)
  store i64 %r4686, ptr %t4687
  store i64 0, ptr %t4676
  br label %L4679
L4679:
  %r4688 = load i64, ptr %t4646
  store i64 %r4688, ptr %t4689
  store i64 16, ptr %t4690
  %r4691 = load i64, ptr %t4689
  %r4692 = load i64, ptr %t4690
  %r4693 = call i64 @rt_wadd(i64 %r4691, i64 %r4692, i64 7)
  store i64 %r4693, ptr %t4694
  %r4695 = load i64, ptr %t4694
  %r4696 = call i64 @rt_peek(i64 %r4695)
  store i64 %r4696, ptr %t4697
  %r4698 = load i64, ptr %t4638
  store i64 %r4698, ptr %t4699
  store i64 8, ptr %t4700
  %r4701 = load i64, ptr %t4699
  %r4702 = load i64, ptr %t4700
  %r4703 = call i64 @rt_wmul(i64 %r4701, i64 %r4702, i64 7)
  store i64 %r4703, ptr %t4704
  %r4705 = load i64, ptr %t4697
  %r4706 = load i64, ptr %t4704
  %r4707 = call i64 @rt_wadd(i64 %r4705, i64 %r4706, i64 7)
  store i64 %r4707, ptr %t4708
  %r4709 = load i64, ptr %t4708
  %r4710 = load i64, ptr %t4639
  store i64 %r4710, ptr %t4711
  %r4712 = load i64, ptr %t4711
  %r4713 = call i64 @rt_poke(i64 %r4709,i64 %r4712)
  store i64 %r4713, ptr %t4714
  store i64 0, ptr %t4715
  %r4716 = load i64, ptr %t4715
  ret i64 %r4716
}
define i64 @rt_vec_pushk(i64 %a98,i64 %a99,i64 %a100) {
entry:
  %t4717 = alloca i64
  %t4718 = alloca i64
  %t4719 = alloca i64
  %t4721 = alloca i64
  %t4724 = alloca i64
  %t4725 = alloca i64
  %t4729 = alloca i64
  %t4732 = alloca i64
  %t4735 = alloca i64
  %t4737 = alloca i64
  %t4740 = alloca i64
  %t4743 = alloca i64
  store i64 %a98, ptr %t4717
  store i64 %a99, ptr %t4718
  store i64 %a100, ptr %t4719
  %r4720 = load i64, ptr %t4717
  store i64 %r4720, ptr %t4721
  %r4722 = load i64, ptr %t4721
  %r4723 = call i64 @rt_vec_obj(i64 %r4722)
  store i64 %r4723, ptr %t4724
  store i64 24, ptr %t4725
  %r4726 = load i64, ptr %t4724
  %r4727 = load i64, ptr %t4725
  %r4728 = call i64 @rt_wadd(i64 %r4726, i64 %r4727, i64 7)
  store i64 %r4728, ptr %t4729
  %r4730 = load i64, ptr %t4729
  %r4731 = load i64, ptr %t4719
  store i64 %r4731, ptr %t4732
  %r4733 = load i64, ptr %t4732
  %r4734 = call i64 @rt_poke(i64 %r4730,i64 %r4733)
  store i64 %r4734, ptr %t4735
  %r4736 = load i64, ptr %t4717
  store i64 %r4736, ptr %t4737
  %r4738 = load i64, ptr %t4737
  %r4739 = load i64, ptr %t4718
  store i64 %r4739, ptr %t4740
  %r4741 = load i64, ptr %t4740
  %r4742 = call i64 @rt_vec_push(i64 %r4738,i64 %r4741)
  store i64 %r4742, ptr %t4743
  %r4744 = load i64, ptr %t4743
  ret i64 %r4744
}
define i64 @rt_vec_set_own(i64 %a101,i64 %a102,i64 %a103,i64 %a104) {
entry:
  %t4745 = alloca i64
  %t4746 = alloca i64
  %t4747 = alloca i64
  %t4748 = alloca i64
  %t4750 = alloca i64
  %t4753 = alloca i64
  %t4755 = alloca i64
  %t4757 = alloca i64
  %t4758 = alloca i64
  %t4763 = alloca i64
  %t4765 = alloca i64
  %t4771 = alloca i64
  %t4773 = alloca i64
  %t4776 = alloca i64
  %t4781 = alloca i64
  %t4790 = alloca i64
  %t4792 = alloca i64
  %t4794 = alloca i64
  %t4785 = alloca i64
  %t4796 = alloca i64
  %t4797 = alloca i64
  %t4801 = alloca i64
  %t4804 = alloca i64
  %t4807 = alloca i64
  %t4809 = alloca i64
  %t4810 = alloca i64
  %t4814 = alloca i64
  %t4817 = alloca i64
  %t4819 = alloca i64
  %t4820 = alloca i64
  %t4824 = alloca i64
  %t4828 = alloca i64
  %t4830 = alloca i64
  %t4832 = alloca i64
  %t4835 = alloca i64
  %t4837 = alloca i64
  %t4839 = alloca i64
  %t4842 = alloca i64
  %t4845 = alloca i64
  %t4847 = alloca i64
  %t4850 = alloca i64
  %t4853 = alloca i64
  %t4854 = alloca i64
  store i64 %a101, ptr %t4745
  store i64 %a102, ptr %t4746
  store i64 %a103, ptr %t4747
  store i64 %a104, ptr %t4748
  %r4749 = load i64, ptr %t4745
  store i64 %r4749, ptr %t4750
  %r4751 = load i64, ptr %t4750
  %r4752 = call i64 @rt_vec_obj(i64 %r4751)
  store i64 %r4752, ptr %t4753
  %r4754 = load i64, ptr %t4753
  store i64 %r4754, ptr %t4755
  %r4756 = load i64, ptr %t4746
  store i64 %r4756, ptr %t4757
  store i64 0, ptr %t4758
  %r4759 = load i64, ptr %t4757
  %r4760 = load i64, ptr %t4758
  %r4761 = icmp slt i64 %r4759, %r4760
  %r4762 = zext i1 %r4761 to i64
  store i64 %r4762, ptr %t4763
  %r4764 = load i64, ptr %t4763
  store i64 %r4764, ptr %t4765
  %r4766 = load i64, ptr %t4765
  %r4767 = icmp ne i64 %r4766, 0
  br i1 %r4767, label %L4769, label %L4768
L4768:
  %r4770 = load i64, ptr %t4746
  store i64 %r4770, ptr %t4771
  %r4772 = load i64, ptr %t4755
  store i64 %r4772, ptr %t4773
  %r4774 = load i64, ptr %t4773
  %r4775 = call i64 @rt_peek(i64 %r4774)
  store i64 %r4775, ptr %t4776
  %r4777 = load i64, ptr %t4771
  %r4778 = load i64, ptr %t4776
  %r4779 = icmp sge i64 %r4777, %r4778
  %r4780 = zext i1 %r4779 to i64
  store i64 %r4780, ptr %t4781
  %r4782 = load i64, ptr %t4781
  store i64 %r4782, ptr %t4765
  br label %L4769
L4769:
  %r4783 = load i64, ptr %t4765
  %r4784 = icmp ne i64 %r4783, 0
  store i64 zeroinitializer, ptr %t4785
  br i1 %r4784, label %L4786, label %L4788
L4786:
  %r4789 = call i64 @rt_m_prefix()
  store i64 %r4789, ptr %t4790
  %r4791 = call i64 @rt_m_vec_index()
  store i64 %r4791, ptr %t4792
  %r4793 = call i64 @rt_die()
  store i64 %r4793, ptr %t4794
  store i64 0, ptr %t4785
  br label %L4788
L4788:
  %r4795 = load i64, ptr %t4755
  store i64 %r4795, ptr %t4796
  store i64 24, ptr %t4797
  %r4798 = load i64, ptr %t4796
  %r4799 = load i64, ptr %t4797
  %r4800 = call i64 @rt_wadd(i64 %r4798, i64 %r4799, i64 7)
  store i64 %r4800, ptr %t4801
  %r4802 = load i64, ptr %t4801
  %r4803 = load i64, ptr %t4748
  store i64 %r4803, ptr %t4804
  %r4805 = load i64, ptr %t4804
  %r4806 = call i64 @rt_poke(i64 %r4802,i64 %r4805)
  store i64 %r4806, ptr %t4807
  %r4808 = load i64, ptr %t4755
  store i64 %r4808, ptr %t4809
  store i64 16, ptr %t4810
  %r4811 = load i64, ptr %t4809
  %r4812 = load i64, ptr %t4810
  %r4813 = call i64 @rt_wadd(i64 %r4811, i64 %r4812, i64 7)
  store i64 %r4813, ptr %t4814
  %r4815 = load i64, ptr %t4814
  %r4816 = call i64 @rt_peek(i64 %r4815)
  store i64 %r4816, ptr %t4817
  %r4818 = load i64, ptr %t4746
  store i64 %r4818, ptr %t4819
  store i64 8, ptr %t4820
  %r4821 = load i64, ptr %t4819
  %r4822 = load i64, ptr %t4820
  %r4823 = call i64 @rt_wmul(i64 %r4821, i64 %r4822, i64 7)
  store i64 %r4823, ptr %t4824
  %r4825 = load i64, ptr %t4817
  %r4826 = load i64, ptr %t4824
  %r4827 = call i64 @rt_wadd(i64 %r4825, i64 %r4826, i64 7)
  store i64 %r4827, ptr %t4828
  %r4829 = load i64, ptr %t4828
  store i64 %r4829, ptr %t4830
  %r4831 = load i64, ptr %t4830
  store i64 %r4831, ptr %t4832
  %r4833 = load i64, ptr %t4832
  %r4834 = call i64 @rt_peek(i64 %r4833)
  store i64 %r4834, ptr %t4835
  %r4836 = load i64, ptr %t4835
  store i64 %r4836, ptr %t4837
  %r4838 = load i64, ptr %t4830
  store i64 %r4838, ptr %t4839
  %r4840 = load i64, ptr %t4839
  %r4841 = load i64, ptr %t4747
  store i64 %r4841, ptr %t4842
  %r4843 = load i64, ptr %t4842
  %r4844 = call i64 @rt_poke(i64 %r4840,i64 %r4843)
  store i64 %r4844, ptr %t4845
  %r4846 = load i64, ptr %t4748
  store i64 %r4846, ptr %t4847
  %r4848 = load i64, ptr %t4847
  %r4849 = load i64, ptr %t4837
  store i64 %r4849, ptr %t4850
  %r4851 = load i64, ptr %t4850
  %r4852 = call i64 @rt_vec_drop_elem(i64 %r4848,i64 %r4851)
  store i64 %r4852, ptr %t4853
  store i64 0, ptr %t4854
  %r4855 = load i64, ptr %t4854
  ret i64 %r4855
}
define i64 @rt_vec_pop(i64 %a105) {
entry:
  %t4856 = alloca i64
  %t4858 = alloca i64
  %t4861 = alloca i64
  %t4863 = alloca i64
  %t4865 = alloca i64
  %t4868 = alloca i64
  %t4870 = alloca i64
  %t4872 = alloca i64
  %t4873 = alloca i64
  %t4878 = alloca i64
  %t4886 = alloca i64
  %t4888 = alloca i64
  %t4890 = alloca i64
  %t4881 = alloca i64
  %t4892 = alloca i64
  %t4895 = alloca i64
  %t4896 = alloca i64
  %t4900 = alloca i64
  %t4903 = alloca i64
  %t4905 = alloca i64
  %t4906 = alloca i64
  %t4910 = alloca i64
  %t4913 = alloca i64
  %t4915 = alloca i64
  %t4916 = alloca i64
  %t4920 = alloca i64
  %t4921 = alloca i64
  %t4925 = alloca i64
  %t4929 = alloca i64
  %t4932 = alloca i64
  store i64 %a105, ptr %t4856
  %r4857 = load i64, ptr %t4856
  store i64 %r4857, ptr %t4858
  %r4859 = load i64, ptr %t4858
  %r4860 = call i64 @rt_vec_obj(i64 %r4859)
  store i64 %r4860, ptr %t4861
  %r4862 = load i64, ptr %t4861
  store i64 %r4862, ptr %t4863
  %r4864 = load i64, ptr %t4863
  store i64 %r4864, ptr %t4865
  %r4866 = load i64, ptr %t4865
  %r4867 = call i64 @rt_peek(i64 %r4866)
  store i64 %r4867, ptr %t4868
  %r4869 = load i64, ptr %t4868
  store i64 %r4869, ptr %t4870
  %r4871 = load i64, ptr %t4870
  store i64 %r4871, ptr %t4872
  store i64 0, ptr %t4873
  %r4874 = load i64, ptr %t4872
  %r4875 = load i64, ptr %t4873
  %r4876 = icmp sle i64 %r4874, %r4875
  %r4877 = zext i1 %r4876 to i64
  store i64 %r4877, ptr %t4878
  %r4879 = load i64, ptr %t4878
  %r4880 = icmp ne i64 %r4879, 0
  store i64 zeroinitializer, ptr %t4881
  br i1 %r4880, label %L4882, label %L4884
L4882:
  %r4885 = call i64 @rt_m_prefix()
  store i64 %r4885, ptr %t4886
  %r4887 = call i64 @rt_m_pop()
  store i64 %r4887, ptr %t4888
  %r4889 = call i64 @rt_die()
  store i64 %r4889, ptr %t4890
  store i64 0, ptr %t4881
  br label %L4884
L4884:
  %r4891 = load i64, ptr %t4863
  store i64 %r4891, ptr %t4892
  %r4893 = load i64, ptr %t4892
  %r4894 = load i64, ptr %t4870
  store i64 %r4894, ptr %t4895
  store i64 1, ptr %t4896
  %r4897 = load i64, ptr %t4895
  %r4898 = load i64, ptr %t4896
  %r4899 = call i64 @rt_wsub(i64 %r4897, i64 %r4898, i64 7)
  store i64 %r4899, ptr %t4900
  %r4901 = load i64, ptr %t4900
  %r4902 = call i64 @rt_poke(i64 %r4893,i64 %r4901)
  store i64 %r4902, ptr %t4903
  %r4904 = load i64, ptr %t4863
  store i64 %r4904, ptr %t4905
  store i64 16, ptr %t4906
  %r4907 = load i64, ptr %t4905
  %r4908 = load i64, ptr %t4906
  %r4909 = call i64 @rt_wadd(i64 %r4907, i64 %r4908, i64 7)
  store i64 %r4909, ptr %t4910
  %r4911 = load i64, ptr %t4910
  %r4912 = call i64 @rt_peek(i64 %r4911)
  store i64 %r4912, ptr %t4913
  %r4914 = load i64, ptr %t4870
  store i64 %r4914, ptr %t4915
  store i64 1, ptr %t4916
  %r4917 = load i64, ptr %t4915
  %r4918 = load i64, ptr %t4916
  %r4919 = call i64 @rt_wsub(i64 %r4917, i64 %r4918, i64 7)
  store i64 %r4919, ptr %t4920
  store i64 8, ptr %t4921
  %r4922 = load i64, ptr %t4920
  %r4923 = load i64, ptr %t4921
  %r4924 = call i64 @rt_wmul(i64 %r4922, i64 %r4923, i64 7)
  store i64 %r4924, ptr %t4925
  %r4926 = load i64, ptr %t4913
  %r4927 = load i64, ptr %t4925
  %r4928 = call i64 @rt_wadd(i64 %r4926, i64 %r4927, i64 7)
  store i64 %r4928, ptr %t4929
  %r4930 = load i64, ptr %t4929
  %r4931 = call i64 @rt_peek(i64 %r4930)
  store i64 %r4931, ptr %t4932
  %r4933 = load i64, ptr %t4932
  ret i64 %r4933
}
define i64 @rt_continuation(i64 %a106) {
entry:
  %t4934 = alloca i64
  %t4936 = alloca i64
  %t4937 = alloca i64
  %t4942 = alloca i64
  %t4944 = alloca i64
  %t4950 = alloca i64
  %t4951 = alloca i64
  %t4956 = alloca i64
  store i64 %a106, ptr %t4934
  %r4935 = load i64, ptr %t4934
  store i64 %r4935, ptr %t4936
  store i64 128, ptr %t4937
  %r4938 = load i64, ptr %t4936
  %r4939 = load i64, ptr %t4937
  %r4940 = icmp sge i64 %r4938, %r4939
  %r4941 = zext i1 %r4940 to i64
  store i64 %r4941, ptr %t4942
  %r4943 = load i64, ptr %t4942
  store i64 %r4943, ptr %t4944
  %r4945 = load i64, ptr %t4944
  %r4946 = icmp ne i64 %r4945, 0
  br i1 %r4946, label %L4947, label %L4948
L4947:
  %r4949 = load i64, ptr %t4934
  store i64 %r4949, ptr %t4950
  store i64 192, ptr %t4951
  %r4952 = load i64, ptr %t4950
  %r4953 = load i64, ptr %t4951
  %r4954 = icmp slt i64 %r4952, %r4953
  %r4955 = zext i1 %r4954 to i64
  store i64 %r4955, ptr %t4956
  %r4957 = load i64, ptr %t4956
  store i64 %r4957, ptr %t4944
  br label %L4948
L4948:
  %r4958 = load i64, ptr %t4944
  ret i64 %r4958
}
define i64 @rt_str_slice(i64 %a107,i64 %a108,i64 %a109) {
entry:
  %t4959 = alloca i64
  %t4960 = alloca i64
  %t4961 = alloca i64
  %t4963 = alloca i64
  %t4966 = alloca i64
  %t4969 = alloca i64
  %t4971 = alloca i64
  %t4973 = alloca i64
  %t4974 = alloca i64
  %t4979 = alloca i64
  %t4981 = alloca i64
  %t4987 = alloca i64
  %t4989 = alloca i64
  %t4994 = alloca i64
  %t4997 = alloca i64
  %t5003 = alloca i64
  %t5005 = alloca i64
  %t5010 = alloca i64
  %t5019 = alloca i64
  %t5021 = alloca i64
  %t5023 = alloca i64
  %t5014 = alloca i64
  %t5025 = alloca i64
  %t5028 = alloca i64
  %t5029 = alloca i64
  %t5033 = alloca i64
  %t5036 = alloca i64
  %t5038 = alloca i64
  %t5039 = alloca i64
  %t5041 = alloca i64
  %t5043 = alloca i64
  %t5045 = alloca i64
  %t5050 = alloca i64
  %t5058 = alloca i64
  %t5060 = alloca i64
  %t5064 = alloca i64
  %t5067 = alloca i64
  %t5070 = alloca i64
  %t5077 = alloca i64
  %t5073 = alloca i64
  %t5053 = alloca i64
  %t5081 = alloca i64
  %t5083 = alloca i64
  %t5088 = alloca i64
  %t5096 = alloca i64
  %t5098 = alloca i64
  %t5102 = alloca i64
  %t5105 = alloca i64
  %t5108 = alloca i64
  %t5115 = alloca i64
  %t5111 = alloca i64
  %t5091 = alloca i64
  %t5119 = alloca i64
  %t5127 = alloca i64
  %t5129 = alloca i64
  %t5131 = alloca i64
  %t5122 = alloca i64
  %t5133 = alloca i64
  %t5135 = alloca i64
  %t5137 = alloca i64
  %t5139 = alloca i64
  %t5144 = alloca i64
  %t5152 = alloca i64
  %t5155 = alloca i64
  %t5157 = alloca i64
  %t5159 = alloca i64
  %t5162 = alloca i64
  %t5164 = alloca i64
  %t5168 = alloca i64
  %t5171 = alloca i64
  %t5173 = alloca i64
  %t5174 = alloca i64
  %t5178 = alloca i64
  %t5181 = alloca i64
  %t5184 = alloca i64
  %t5187 = alloca i64
  %t5188 = alloca i64
  %t5192 = alloca i64
  %t5195 = alloca i64
  %t5197 = alloca i64
  %t5201 = alloca i64
  %t5204 = alloca i64
  %t5206 = alloca i64
  %t5210 = alloca i64
  %t5216 = alloca i64
  %t5218 = alloca i64
  %t5221 = alloca i64
  %t5223 = alloca i64
  %t5227 = alloca i64
  %t5230 = alloca i64
  %t5147 = alloca i64
  %t5232 = alloca i64
  store i64 %a107, ptr %t4959
  store i64 %a108, ptr %t4960
  store i64 %a109, ptr %t4961
  %r4962 = load i64, ptr %t4959
  store i64 %r4962, ptr %t4963
  %r4964 = load i64, ptr %t4963
  %r4965 = call i64 @rt_sv_obj(i64 %r4964)
  store i64 %r4965, ptr %t4966
  %r4967 = load i64, ptr %t4966
  %r4968 = call i64 @rt_peek(i64 %r4967)
  store i64 %r4968, ptr %t4969
  %r4970 = load i64, ptr %t4969
  store i64 %r4970, ptr %t4971
  %r4972 = load i64, ptr %t4960
  store i64 %r4972, ptr %t4973
  store i64 0, ptr %t4974
  %r4975 = load i64, ptr %t4973
  %r4976 = load i64, ptr %t4974
  %r4977 = icmp slt i64 %r4975, %r4976
  %r4978 = zext i1 %r4977 to i64
  store i64 %r4978, ptr %t4979
  %r4980 = load i64, ptr %t4979
  store i64 %r4980, ptr %t4981
  %r4982 = load i64, ptr %t4981
  %r4983 = icmp ne i64 %r4982, 0
  br i1 %r4983, label %L4985, label %L4984
L4984:
  %r4986 = load i64, ptr %t4961
  store i64 %r4986, ptr %t4987
  %r4988 = load i64, ptr %t4960
  store i64 %r4988, ptr %t4989
  %r4990 = load i64, ptr %t4987
  %r4991 = load i64, ptr %t4989
  %r4992 = icmp slt i64 %r4990, %r4991
  %r4993 = zext i1 %r4992 to i64
  store i64 %r4993, ptr %t4994
  %r4995 = load i64, ptr %t4994
  store i64 %r4995, ptr %t4981
  br label %L4985
L4985:
  %r4996 = load i64, ptr %t4981
  store i64 %r4996, ptr %t4997
  %r4998 = load i64, ptr %t4997
  %r4999 = icmp ne i64 %r4998, 0
  br i1 %r4999, label %L5001, label %L5000
L5000:
  %r5002 = load i64, ptr %t4961
  store i64 %r5002, ptr %t5003
  %r5004 = load i64, ptr %t4971
  store i64 %r5004, ptr %t5005
  %r5006 = load i64, ptr %t5003
  %r5007 = load i64, ptr %t5005
  %r5008 = icmp sgt i64 %r5006, %r5007
  %r5009 = zext i1 %r5008 to i64
  store i64 %r5009, ptr %t5010
  %r5011 = load i64, ptr %t5010
  store i64 %r5011, ptr %t4997
  br label %L5001
L5001:
  %r5012 = load i64, ptr %t4997
  %r5013 = icmp ne i64 %r5012, 0
  store i64 zeroinitializer, ptr %t5014
  br i1 %r5013, label %L5015, label %L5017
L5015:
  %r5018 = call i64 @rt_m_prefix()
  store i64 %r5018, ptr %t5019
  %r5020 = call i64 @rt_m_slice()
  store i64 %r5020, ptr %t5021
  %r5022 = call i64 @rt_die()
  store i64 %r5022, ptr %t5023
  store i64 0, ptr %t5014
  br label %L5017
L5017:
  %r5024 = load i64, ptr %t4959
  store i64 %r5024, ptr %t5025
  %r5026 = load i64, ptr %t5025
  %r5027 = call i64 @rt_sv_obj(i64 %r5026)
  store i64 %r5027, ptr %t5028
  store i64 16, ptr %t5029
  %r5030 = load i64, ptr %t5028
  %r5031 = load i64, ptr %t5029
  %r5032 = call i64 @rt_wadd(i64 %r5030, i64 %r5031, i64 7)
  store i64 %r5032, ptr %t5033
  %r5034 = load i64, ptr %t5033
  %r5035 = call i64 @rt_peek(i64 %r5034)
  store i64 %r5035, ptr %t5036
  %r5037 = load i64, ptr %t5036
  store i64 %r5037, ptr %t5038
  store i64 0, ptr %t5039
  %r5040 = load i64, ptr %t5039
  store i64 %r5040, ptr %t5041
  %r5042 = load i64, ptr %t4960
  store i64 %r5042, ptr %t5043
  %r5044 = load i64, ptr %t4971
  store i64 %r5044, ptr %t5045
  %r5046 = load i64, ptr %t5043
  %r5047 = load i64, ptr %t5045
  %r5048 = icmp slt i64 %r5046, %r5047
  %r5049 = zext i1 %r5048 to i64
  store i64 %r5049, ptr %t5050
  %r5051 = load i64, ptr %t5050
  %r5052 = icmp ne i64 %r5051, 0
  store i64 zeroinitializer, ptr %t5053
  br i1 %r5052, label %L5054, label %L5056
L5054:
  %r5057 = load i64, ptr %t5038
  store i64 %r5057, ptr %t5058
  %r5059 = load i64, ptr %t4960
  store i64 %r5059, ptr %t5060
  %r5061 = load i64, ptr %t5058
  %r5062 = load i64, ptr %t5060
  %r5063 = call i64 @rt_wadd(i64 %r5061, i64 %r5062, i64 7)
  store i64 %r5063, ptr %t5064
  %r5065 = load i64, ptr %t5064
  %r5066 = call i64 @rt_peek8(i64 %r5065)
  store i64 %r5066, ptr %t5067
  %r5068 = load i64, ptr %t5067
  %r5069 = call i64 @rt_continuation(i64 %r5068)
  store i64 %r5069, ptr %t5070
  %r5071 = load i64, ptr %t5070
  %r5072 = icmp ne i64 %r5071, 0
  store i64 zeroinitializer, ptr %t5073
  br i1 %r5072, label %L5074, label %L5076
L5074:
  store i64 1, ptr %t5077
  %r5078 = load i64, ptr %t5077
  store i64 %r5078, ptr %t5041
  store i64 0, ptr %t5073
  br label %L5076
L5076:
  %r5079 = load i64, ptr %t5073
  store i64 %r5079, ptr %t5053
  br label %L5056
L5056:
  %r5080 = load i64, ptr %t4961
  store i64 %r5080, ptr %t5081
  %r5082 = load i64, ptr %t4971
  store i64 %r5082, ptr %t5083
  %r5084 = load i64, ptr %t5081
  %r5085 = load i64, ptr %t5083
  %r5086 = icmp slt i64 %r5084, %r5085
  %r5087 = zext i1 %r5086 to i64
  store i64 %r5087, ptr %t5088
  %r5089 = load i64, ptr %t5088
  %r5090 = icmp ne i64 %r5089, 0
  store i64 zeroinitializer, ptr %t5091
  br i1 %r5090, label %L5092, label %L5094
L5092:
  %r5095 = load i64, ptr %t5038
  store i64 %r5095, ptr %t5096
  %r5097 = load i64, ptr %t4961
  store i64 %r5097, ptr %t5098
  %r5099 = load i64, ptr %t5096
  %r5100 = load i64, ptr %t5098
  %r5101 = call i64 @rt_wadd(i64 %r5099, i64 %r5100, i64 7)
  store i64 %r5101, ptr %t5102
  %r5103 = load i64, ptr %t5102
  %r5104 = call i64 @rt_peek8(i64 %r5103)
  store i64 %r5104, ptr %t5105
  %r5106 = load i64, ptr %t5105
  %r5107 = call i64 @rt_continuation(i64 %r5106)
  store i64 %r5107, ptr %t5108
  %r5109 = load i64, ptr %t5108
  %r5110 = icmp ne i64 %r5109, 0
  store i64 zeroinitializer, ptr %t5111
  br i1 %r5110, label %L5112, label %L5114
L5112:
  store i64 1, ptr %t5115
  %r5116 = load i64, ptr %t5115
  store i64 %r5116, ptr %t5041
  store i64 0, ptr %t5111
  br label %L5114
L5114:
  %r5117 = load i64, ptr %t5111
  store i64 %r5117, ptr %t5091
  br label %L5094
L5094:
  %r5118 = load i64, ptr %t5041
  store i64 %r5118, ptr %t5119
  %r5120 = load i64, ptr %t5119
  %r5121 = icmp ne i64 %r5120, 0
  store i64 zeroinitializer, ptr %t5122
  br i1 %r5121, label %L5123, label %L5125
L5123:
  %r5126 = call i64 @rt_m_prefix()
  store i64 %r5126, ptr %t5127
  %r5128 = call i64 @rt_m_utf8()
  store i64 %r5128, ptr %t5129
  %r5130 = call i64 @rt_die()
  store i64 %r5130, ptr %t5131
  store i64 0, ptr %t5122
  br label %L5125
L5125:
  %r5132 = call i64 @rt_str_new()
  store i64 %r5132, ptr %t5133
  %r5134 = load i64, ptr %t5133
  store i64 %r5134, ptr %t5135
  %r5136 = load i64, ptr %t4961
  store i64 %r5136, ptr %t5137
  %r5138 = load i64, ptr %t4960
  store i64 %r5138, ptr %t5139
  %r5140 = load i64, ptr %t5137
  %r5141 = load i64, ptr %t5139
  %r5142 = icmp sgt i64 %r5140, %r5141
  %r5143 = zext i1 %r5142 to i64
  store i64 %r5143, ptr %t5144
  %r5145 = load i64, ptr %t5144
  %r5146 = icmp ne i64 %r5145, 0
  store i64 zeroinitializer, ptr %t5147
  br i1 %r5146, label %L5148, label %L5150
L5148:
  %r5151 = load i64, ptr %t5135
  store i64 %r5151, ptr %t5152
  %r5153 = load i64, ptr %t5152
  %r5154 = call i64 @rt_sv_obj(i64 %r5153)
  store i64 %r5154, ptr %t5155
  %r5156 = load i64, ptr %t5155
  store i64 %r5156, ptr %t5157
  %r5158 = load i64, ptr %t5157
  store i64 %r5158, ptr %t5159
  %r5160 = load i64, ptr %t5159
  %r5161 = load i64, ptr %t4961
  store i64 %r5161, ptr %t5162
  %r5163 = load i64, ptr %t4960
  store i64 %r5163, ptr %t5164
  %r5165 = load i64, ptr %t5162
  %r5166 = load i64, ptr %t5164
  %r5167 = call i64 @rt_wsub(i64 %r5165, i64 %r5166, i64 7)
  store i64 %r5167, ptr %t5168
  %r5169 = load i64, ptr %t5168
  %r5170 = call i64 @rt_s_reserve(i64 %r5160,i64 %r5169)
  store i64 %r5170, ptr %t5171
  %r5172 = load i64, ptr %t5157
  store i64 %r5172, ptr %t5173
  store i64 16, ptr %t5174
  %r5175 = load i64, ptr %t5173
  %r5176 = load i64, ptr %t5174
  %r5177 = call i64 @rt_wadd(i64 %r5175, i64 %r5176, i64 7)
  store i64 %r5177, ptr %t5178
  %r5179 = load i64, ptr %t5178
  %r5180 = call i64 @rt_peek(i64 %r5179)
  store i64 %r5180, ptr %t5181
  %r5182 = load i64, ptr %t5181
  %r5183 = load i64, ptr %t4959
  store i64 %r5183, ptr %t5184
  %r5185 = load i64, ptr %t5184
  %r5186 = call i64 @rt_sv_obj(i64 %r5185)
  store i64 %r5186, ptr %t5187
  store i64 16, ptr %t5188
  %r5189 = load i64, ptr %t5187
  %r5190 = load i64, ptr %t5188
  %r5191 = call i64 @rt_wadd(i64 %r5189, i64 %r5190, i64 7)
  store i64 %r5191, ptr %t5192
  %r5193 = load i64, ptr %t5192
  %r5194 = call i64 @rt_peek(i64 %r5193)
  store i64 %r5194, ptr %t5195
  %r5196 = load i64, ptr %t4960
  store i64 %r5196, ptr %t5197
  %r5198 = load i64, ptr %t5195
  %r5199 = load i64, ptr %t5197
  %r5200 = call i64 @rt_wadd(i64 %r5198, i64 %r5199, i64 7)
  store i64 %r5200, ptr %t5201
  %r5202 = load i64, ptr %t5201
  %r5203 = load i64, ptr %t4961
  store i64 %r5203, ptr %t5204
  %r5205 = load i64, ptr %t4960
  store i64 %r5205, ptr %t5206
  %r5207 = load i64, ptr %t5204
  %r5208 = load i64, ptr %t5206
  %r5209 = call i64 @rt_wsub(i64 %r5207, i64 %r5208, i64 7)
  store i64 %r5209, ptr %t5210
  %r5211 = load i64, ptr %t5210
  %r5212 = load i64, ptr %t5181
  %r5213 = load i64, ptr %t5201
  %r5214 = load i64, ptr %t5210
  %r5215 = call i64 @memcpy(i64 %r5212, i64 %r5213, i64 %r5214)
  store i64 %r5215, ptr %t5216
  %r5217 = load i64, ptr %t5157
  store i64 %r5217, ptr %t5218
  %r5219 = load i64, ptr %t5218
  %r5220 = load i64, ptr %t4961
  store i64 %r5220, ptr %t5221
  %r5222 = load i64, ptr %t4960
  store i64 %r5222, ptr %t5223
  %r5224 = load i64, ptr %t5221
  %r5225 = load i64, ptr %t5223
  %r5226 = call i64 @rt_wsub(i64 %r5224, i64 %r5225, i64 7)
  store i64 %r5226, ptr %t5227
  %r5228 = load i64, ptr %t5227
  %r5229 = call i64 @rt_poke(i64 %r5219,i64 %r5228)
  store i64 %r5229, ptr %t5230
  store i64 0, ptr %t5147
  br label %L5150
L5150:
  %r5231 = load i64, ptr %t5135
  store i64 %r5231, ptr %t5232
  %r5233 = load i64, ptr %t5232
  ret i64 %r5233
}
define i64 @rt_vec_slice(i64 %a110,i64 %a111,i64 %a112) {
entry:
  %t5234 = alloca i64
  %t5235 = alloca i64
  %t5236 = alloca i64
  %t5238 = alloca i64
  %t5241 = alloca i64
  %t5244 = alloca i64
  %t5246 = alloca i64
  %t5248 = alloca i64
  %t5249 = alloca i64
  %t5254 = alloca i64
  %t5256 = alloca i64
  %t5262 = alloca i64
  %t5264 = alloca i64
  %t5269 = alloca i64
  %t5272 = alloca i64
  %t5278 = alloca i64
  %t5280 = alloca i64
  %t5285 = alloca i64
  %t5294 = alloca i64
  %t5296 = alloca i64
  %t5298 = alloca i64
  %t5289 = alloca i64
  %t5300 = alloca i64
  %t5303 = alloca i64
  %t5304 = alloca i64
  %t5308 = alloca i64
  %t5311 = alloca i64
  %t5313 = alloca i64
  %t5315 = alloca i64
  %t5317 = alloca i64
  %t5319 = alloca i64
  %t5322 = alloca i64
  %t5323 = alloca i64
  %t5327 = alloca i64
  %t5330 = alloca i64
  %t5333 = alloca i64
  %t5335 = alloca i64
  %t5337 = alloca i64
  %t5342 = alloca i64
  %t5350 = alloca i64
  %t5352 = alloca i64
  %t5356 = alloca i64
  %t5358 = alloca i64
  %t5359 = alloca i64
  %t5363 = alloca i64
  %t5368 = alloca i64
  %t5376 = alloca i64
  %t5371 = alloca i64
  %t5378 = alloca i64
  %t5380 = alloca i64
  %t5384 = alloca i64
  %t5385 = alloca i64
  %t5389 = alloca i64
  %t5393 = alloca i64
  %t5395 = alloca i64
  %t5397 = alloca i64
  %t5398 = alloca i64
  %t5403 = alloca i64
  %t5411 = alloca i64
  %t5406 = alloca i64
  %t5413 = alloca i64
  %t5416 = alloca i64
  %t5417 = alloca i64
  %t5421 = alloca i64
  %t5424 = alloca i64
  %t5427 = alloca i64
  %t5429 = alloca i64
  %t5432 = alloca i64
  %t5433 = alloca i64
  %t5437 = alloca i64
  %t5440 = alloca i64
  %t5442 = alloca i64
  %t5446 = alloca i64
  %t5449 = alloca i64
  %t5451 = alloca i64
  %t5453 = alloca i64
  %t5458 = alloca i64
  %t5460 = alloca i64
  %t5465 = alloca i64
  %t5469 = alloca i64
  %t5472 = alloca i64
  %t5475 = alloca i64
  %t5476 = alloca i64
  %t5480 = alloca i64
  %t5483 = alloca i64
  %t5485 = alloca i64
  %t5486 = alloca i64
  %t5490 = alloca i64
  %t5494 = alloca i64
  %t5497 = alloca i64
  %t5500 = alloca i64
  %t5502 = alloca i64
  %t5504 = alloca i64
  %t5506 = alloca i64
  %t5508 = alloca i64
  %t5512 = alloca i64
  %t5513 = alloca i64
  %t5517 = alloca i64
  %t5521 = alloca i64
  %t5524 = alloca i64
  %t5527 = alloca i64
  %t5529 = alloca i64
  %t5532 = alloca i64
  %t5535 = alloca i64
  %t5537 = alloca i64
  %t5541 = alloca i64
  %t5542 = alloca i64
  %t5546 = alloca i64
  %t5549 = alloca i64
  %t5550 = alloca i64
  %t5554 = alloca i64
  %t5345 = alloca i64
  %t5557 = alloca i64
  store i64 %a110, ptr %t5234
  store i64 %a111, ptr %t5235
  store i64 %a112, ptr %t5236
  %r5237 = load i64, ptr %t5234
  store i64 %r5237, ptr %t5238
  %r5239 = load i64, ptr %t5238
  %r5240 = call i64 @rt_vec_obj(i64 %r5239)
  store i64 %r5240, ptr %t5241
  %r5242 = load i64, ptr %t5241
  %r5243 = call i64 @rt_peek(i64 %r5242)
  store i64 %r5243, ptr %t5244
  %r5245 = load i64, ptr %t5244
  store i64 %r5245, ptr %t5246
  %r5247 = load i64, ptr %t5235
  store i64 %r5247, ptr %t5248
  store i64 0, ptr %t5249
  %r5250 = load i64, ptr %t5248
  %r5251 = load i64, ptr %t5249
  %r5252 = icmp slt i64 %r5250, %r5251
  %r5253 = zext i1 %r5252 to i64
  store i64 %r5253, ptr %t5254
  %r5255 = load i64, ptr %t5254
  store i64 %r5255, ptr %t5256
  %r5257 = load i64, ptr %t5256
  %r5258 = icmp ne i64 %r5257, 0
  br i1 %r5258, label %L5260, label %L5259
L5259:
  %r5261 = load i64, ptr %t5236
  store i64 %r5261, ptr %t5262
  %r5263 = load i64, ptr %t5235
  store i64 %r5263, ptr %t5264
  %r5265 = load i64, ptr %t5262
  %r5266 = load i64, ptr %t5264
  %r5267 = icmp slt i64 %r5265, %r5266
  %r5268 = zext i1 %r5267 to i64
  store i64 %r5268, ptr %t5269
  %r5270 = load i64, ptr %t5269
  store i64 %r5270, ptr %t5256
  br label %L5260
L5260:
  %r5271 = load i64, ptr %t5256
  store i64 %r5271, ptr %t5272
  %r5273 = load i64, ptr %t5272
  %r5274 = icmp ne i64 %r5273, 0
  br i1 %r5274, label %L5276, label %L5275
L5275:
  %r5277 = load i64, ptr %t5236
  store i64 %r5277, ptr %t5278
  %r5279 = load i64, ptr %t5246
  store i64 %r5279, ptr %t5280
  %r5281 = load i64, ptr %t5278
  %r5282 = load i64, ptr %t5280
  %r5283 = icmp sgt i64 %r5281, %r5282
  %r5284 = zext i1 %r5283 to i64
  store i64 %r5284, ptr %t5285
  %r5286 = load i64, ptr %t5285
  store i64 %r5286, ptr %t5272
  br label %L5276
L5276:
  %r5287 = load i64, ptr %t5272
  %r5288 = icmp ne i64 %r5287, 0
  store i64 zeroinitializer, ptr %t5289
  br i1 %r5288, label %L5290, label %L5292
L5290:
  %r5293 = call i64 @rt_m_prefix()
  store i64 %r5293, ptr %t5294
  %r5295 = call i64 @rt_m_slice()
  store i64 %r5295, ptr %t5296
  %r5297 = call i64 @rt_die()
  store i64 %r5297, ptr %t5298
  store i64 0, ptr %t5289
  br label %L5292
L5292:
  %r5299 = load i64, ptr %t5234
  store i64 %r5299, ptr %t5300
  %r5301 = load i64, ptr %t5300
  %r5302 = call i64 @rt_v_slot(i64 %r5301)
  store i64 %r5302, ptr %t5303
  store i64 24, ptr %t5304
  %r5305 = load i64, ptr %t5303
  %r5306 = load i64, ptr %t5304
  %r5307 = call i64 @rt_wadd(i64 %r5305, i64 %r5306, i64 7)
  store i64 %r5307, ptr %t5308
  %r5309 = load i64, ptr %t5308
  %r5310 = call i64 @rt_peek(i64 %r5309)
  store i64 %r5310, ptr %t5311
  %r5312 = load i64, ptr %t5311
  store i64 %r5312, ptr %t5313
  %r5314 = call i64 @rt_vec_new()
  store i64 %r5314, ptr %t5315
  %r5316 = load i64, ptr %t5315
  store i64 %r5316, ptr %t5317
  %r5318 = load i64, ptr %t5317
  store i64 %r5318, ptr %t5319
  %r5320 = load i64, ptr %t5319
  %r5321 = call i64 @rt_v_slot(i64 %r5320)
  store i64 %r5321, ptr %t5322
  store i64 24, ptr %t5323
  %r5324 = load i64, ptr %t5322
  %r5325 = load i64, ptr %t5323
  %r5326 = call i64 @rt_wadd(i64 %r5324, i64 %r5325, i64 7)
  store i64 %r5326, ptr %t5327
  %r5328 = load i64, ptr %t5327
  %r5329 = load i64, ptr %t5313
  store i64 %r5329, ptr %t5330
  %r5331 = load i64, ptr %t5330
  %r5332 = call i64 @rt_poke(i64 %r5328,i64 %r5331)
  store i64 %r5332, ptr %t5333
  %r5334 = load i64, ptr %t5236
  store i64 %r5334, ptr %t5335
  %r5336 = load i64, ptr %t5235
  store i64 %r5336, ptr %t5337
  %r5338 = load i64, ptr %t5335
  %r5339 = load i64, ptr %t5337
  %r5340 = icmp sgt i64 %r5338, %r5339
  %r5341 = zext i1 %r5340 to i64
  store i64 %r5341, ptr %t5342
  %r5343 = load i64, ptr %t5342
  %r5344 = icmp ne i64 %r5343, 0
  store i64 zeroinitializer, ptr %t5345
  br i1 %r5344, label %L5346, label %L5348
L5346:
  %r5349 = load i64, ptr %t5236
  store i64 %r5349, ptr %t5350
  %r5351 = load i64, ptr %t5235
  store i64 %r5351, ptr %t5352
  %r5353 = load i64, ptr %t5350
  %r5354 = load i64, ptr %t5352
  %r5355 = call i64 @rt_wsub(i64 %r5353, i64 %r5354, i64 7)
  store i64 %r5355, ptr %t5356
  %r5357 = call i64 @rt_max_word()
  store i64 %r5357, ptr %t5358
  store i64 8, ptr %t5359
  %r5360 = load i64, ptr %t5358
  %r5361 = load i64, ptr %t5359
  %r5362 = call i64 @rt_wquotient(i64 %r5360, i64 %r5361, i64 7)
  store i64 %r5362, ptr %t5363
  %r5364 = load i64, ptr %t5356
  %r5365 = load i64, ptr %t5363
  %r5366 = icmp sgt i64 %r5364, %r5365
  %r5367 = zext i1 %r5366 to i64
  store i64 %r5367, ptr %t5368
  %r5369 = load i64, ptr %t5368
  %r5370 = icmp ne i64 %r5369, 0
  store i64 zeroinitializer, ptr %t5371
  br i1 %r5370, label %L5372, label %L5374
L5372:
  %r5375 = call i64 @rt_sv_fail()
  store i64 %r5375, ptr %t5376
  store i64 0, ptr %t5371
  br label %L5374
L5374:
  %r5377 = load i64, ptr %t5236
  store i64 %r5377, ptr %t5378
  %r5379 = load i64, ptr %t5235
  store i64 %r5379, ptr %t5380
  %r5381 = load i64, ptr %t5378
  %r5382 = load i64, ptr %t5380
  %r5383 = call i64 @rt_wsub(i64 %r5381, i64 %r5382, i64 7)
  store i64 %r5383, ptr %t5384
  store i64 8, ptr %t5385
  %r5386 = load i64, ptr %t5384
  %r5387 = load i64, ptr %t5385
  %r5388 = call i64 @rt_wmul(i64 %r5386, i64 %r5387, i64 7)
  store i64 %r5388, ptr %t5389
  %r5390 = load i64, ptr %t5389
  %r5391 = load i64, ptr %t5389
  %r5392 = call i64 @malloc(i64 %r5391)
  store i64 %r5392, ptr %t5393
  %r5394 = load i64, ptr %t5393
  store i64 %r5394, ptr %t5395
  %r5396 = load i64, ptr %t5395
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
  %r5410 = call i64 @rt_sv_fail()
  store i64 %r5410, ptr %t5411
  store i64 0, ptr %t5406
  br label %L5409
L5409:
  %r5412 = load i64, ptr %t5317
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
  %r5423 = load i64, ptr %t5395
  store i64 %r5423, ptr %t5424
  %r5425 = load i64, ptr %t5424
  %r5426 = call i64 @rt_poke(i64 %r5422,i64 %r5425)
  store i64 %r5426, ptr %t5427
  %r5428 = load i64, ptr %t5317
  store i64 %r5428, ptr %t5429
  %r5430 = load i64, ptr %t5429
  %r5431 = call i64 @rt_v_slot(i64 %r5430)
  store i64 %r5431, ptr %t5432
  store i64 8, ptr %t5433
  %r5434 = load i64, ptr %t5432
  %r5435 = load i64, ptr %t5433
  %r5436 = call i64 @rt_wadd(i64 %r5434, i64 %r5435, i64 7)
  store i64 %r5436, ptr %t5437
  %r5438 = load i64, ptr %t5437
  %r5439 = load i64, ptr %t5236
  store i64 %r5439, ptr %t5440
  %r5441 = load i64, ptr %t5235
  store i64 %r5441, ptr %t5442
  %r5443 = load i64, ptr %t5440
  %r5444 = load i64, ptr %t5442
  %r5445 = call i64 @rt_wsub(i64 %r5443, i64 %r5444, i64 7)
  store i64 %r5445, ptr %t5446
  %r5447 = load i64, ptr %t5446
  %r5448 = call i64 @rt_poke(i64 %r5438,i64 %r5447)
  store i64 %r5448, ptr %t5449
  %r5450 = load i64, ptr %t5235
  store i64 %r5450, ptr %t5451
  %r5452 = load i64, ptr %t5451
  store i64 %r5452, ptr %t5453
  br label %L5454
L5454:
  %r5457 = load i64, ptr %t5453
  store i64 %r5457, ptr %t5458
  %r5459 = load i64, ptr %t5236
  store i64 %r5459, ptr %t5460
  %r5461 = load i64, ptr %t5458
  %r5462 = load i64, ptr %t5460
  %r5463 = icmp slt i64 %r5461, %r5462
  %r5464 = zext i1 %r5463 to i64
  store i64 %r5464, ptr %t5465
  %r5466 = load i64, ptr %t5465
  %r5467 = icmp ne i64 %r5466, 0
  br i1 %r5467, label %L5455, label %L5456
L5455:
  %r5468 = load i64, ptr %t5313
  store i64 %r5468, ptr %t5469
  %r5470 = load i64, ptr %t5469
  %r5471 = load i64, ptr %t5234
  store i64 %r5471, ptr %t5472
  %r5473 = load i64, ptr %t5472
  %r5474 = call i64 @rt_v_slot(i64 %r5473)
  store i64 %r5474, ptr %t5475
  store i64 16, ptr %t5476
  %r5477 = load i64, ptr %t5475
  %r5478 = load i64, ptr %t5476
  %r5479 = call i64 @rt_wadd(i64 %r5477, i64 %r5478, i64 7)
  store i64 %r5479, ptr %t5480
  %r5481 = load i64, ptr %t5480
  %r5482 = call i64 @rt_peek(i64 %r5481)
  store i64 %r5482, ptr %t5483
  %r5484 = load i64, ptr %t5453
  store i64 %r5484, ptr %t5485
  store i64 8, ptr %t5486
  %r5487 = load i64, ptr %t5485
  %r5488 = load i64, ptr %t5486
  %r5489 = call i64 @rt_wmul(i64 %r5487, i64 %r5488, i64 7)
  store i64 %r5489, ptr %t5490
  %r5491 = load i64, ptr %t5483
  %r5492 = load i64, ptr %t5490
  %r5493 = call i64 @rt_wadd(i64 %r5491, i64 %r5492, i64 7)
  store i64 %r5493, ptr %t5494
  %r5495 = load i64, ptr %t5494
  %r5496 = call i64 @rt_peek(i64 %r5495)
  store i64 %r5496, ptr %t5497
  %r5498 = load i64, ptr %t5497
  %r5499 = call i64 @rt_vec_copy_elem(i64 %r5470,i64 %r5498)
  store i64 %r5499, ptr %t5500
  %r5501 = load i64, ptr %t5500
  store i64 %r5501, ptr %t5502
  %r5503 = load i64, ptr %t5395
  store i64 %r5503, ptr %t5504
  %r5505 = load i64, ptr %t5453
  store i64 %r5505, ptr %t5506
  %r5507 = load i64, ptr %t5235
  store i64 %r5507, ptr %t5508
  %r5509 = load i64, ptr %t5506
  %r5510 = load i64, ptr %t5508
  %r5511 = call i64 @rt_wsub(i64 %r5509, i64 %r5510, i64 7)
  store i64 %r5511, ptr %t5512
  store i64 8, ptr %t5513
  %r5514 = load i64, ptr %t5512
  %r5515 = load i64, ptr %t5513
  %r5516 = call i64 @rt_wmul(i64 %r5514, i64 %r5515, i64 7)
  store i64 %r5516, ptr %t5517
  %r5518 = load i64, ptr %t5504
  %r5519 = load i64, ptr %t5517
  %r5520 = call i64 @rt_wadd(i64 %r5518, i64 %r5519, i64 7)
  store i64 %r5520, ptr %t5521
  %r5522 = load i64, ptr %t5521
  %r5523 = load i64, ptr %t5502
  store i64 %r5523, ptr %t5524
  %r5525 = load i64, ptr %t5524
  %r5526 = call i64 @rt_poke(i64 %r5522,i64 %r5525)
  store i64 %r5526, ptr %t5527
  %r5528 = load i64, ptr %t5317
  store i64 %r5528, ptr %t5529
  %r5530 = load i64, ptr %t5529
  %r5531 = call i64 @rt_v_slot(i64 %r5530)
  store i64 %r5531, ptr %t5532
  %r5533 = load i64, ptr %t5532
  %r5534 = load i64, ptr %t5453
  store i64 %r5534, ptr %t5535
  %r5536 = load i64, ptr %t5235
  store i64 %r5536, ptr %t5537
  %r5538 = load i64, ptr %t5535
  %r5539 = load i64, ptr %t5537
  %r5540 = call i64 @rt_wsub(i64 %r5538, i64 %r5539, i64 7)
  store i64 %r5540, ptr %t5541
  store i64 1, ptr %t5542
  %r5543 = load i64, ptr %t5541
  %r5544 = load i64, ptr %t5542
  %r5545 = call i64 @rt_wadd(i64 %r5543, i64 %r5544, i64 7)
  store i64 %r5545, ptr %t5546
  %r5547 = load i64, ptr %t5546
  %r5548 = call i64 @rt_poke(i64 %r5533,i64 %r5547)
  store i64 %r5548, ptr %t5549
  store i64 1, ptr %t5550
  %r5551 = load i64, ptr %t5453
  %r5552 = load i64, ptr %t5550
  %r5553 = call i64 @rt_wadd(i64 %r5551, i64 %r5552, i64 7)
  store i64 %r5553, ptr %t5554
  %r5555 = load i64, ptr %t5554
  store i64 %r5555, ptr %t5453
  br label %L5454
L5456:
  store i64 0, ptr %t5345
  br label %L5348
L5348:
  %r5556 = load i64, ptr %t5317
  store i64 %r5556, ptr %t5557
  %r5558 = load i64, ptr %t5557
  ret i64 %r5558
}
define i64 @rt_vec_copy(i64 %a113) {
entry:
  %t5559 = alloca i64
  %t5561 = alloca i64
  %t5563 = alloca i64
  %t5566 = alloca i64
  %t5569 = alloca i64
  %t5572 = alloca i64
  %t5575 = alloca i64
  store i64 %a113, ptr %t5559
  %r5560 = load i64, ptr %t5559
  store i64 %r5560, ptr %t5561
  %r5562 = load i64, ptr %t5561
  store i64 0, ptr %t5563
  %r5564 = load i64, ptr %t5563
  %r5565 = load i64, ptr %t5559
  store i64 %r5565, ptr %t5566
  %r5567 = load i64, ptr %t5566
  %r5568 = call i64 @rt_vec_obj(i64 %r5567)
  store i64 %r5568, ptr %t5569
  %r5570 = load i64, ptr %t5569
  %r5571 = call i64 @rt_peek(i64 %r5570)
  store i64 %r5571, ptr %t5572
  %r5573 = load i64, ptr %t5572
  %r5574 = call i64 @rt_vec_slice(i64 %r5562,i64 %r5564,i64 %r5573)
  store i64 %r5574, ptr %t5575
  %r5576 = load i64, ptr %t5575
  ret i64 %r5576
}
define i64 @rt_box_mem(i64 %a114,i64 %a115) {
entry:
  %t5577 = alloca i64
  %t5578 = alloca i64
  %t5580 = alloca i64
  %t5584 = alloca i64
  %t5586 = alloca i64
  %t5588 = alloca i64
  %t5589 = alloca i64
  %t5594 = alloca i64
  %t5602 = alloca i64
  %t5597 = alloca i64
  %t5603 = alloca i64
  %t5605 = alloca i64
  %t5608 = alloca i64
  %t5609 = alloca i64
  %t5613 = alloca i64
  %t5616 = alloca i64
  %t5618 = alloca i64
  %t5621 = alloca i64
  %t5624 = alloca i64
  %t5630 = alloca i64
  %t5632 = alloca i64
  store i64 %a114, ptr %t5577
  store i64 %a115, ptr %t5578
  %r5579 = load i64, ptr %t5578
  store i64 %r5579, ptr %t5580
  %r5581 = load i64, ptr %t5580
  %r5582 = load i64, ptr %t5580
  %r5583 = call i64 @malloc(i64 %r5582)
  store i64 %r5583, ptr %t5584
  %r5585 = load i64, ptr %t5584
  store i64 %r5585, ptr %t5586
  %r5587 = load i64, ptr %t5586
  store i64 %r5587, ptr %t5588
  store i64 0, ptr %t5589
  %r5590 = load i64, ptr %t5588
  %r5591 = load i64, ptr %t5589
  %r5592 = icmp eq i64 %r5590, %r5591
  %r5593 = zext i1 %r5592 to i64
  store i64 %r5593, ptr %t5594
  %r5595 = load i64, ptr %t5594
  %r5596 = icmp ne i64 %r5595, 0
  store i64 zeroinitializer, ptr %t5597
  br i1 %r5596, label %L5598, label %L5600
L5598:
  %r5601 = call i64 @rt_sv_fail()
  store i64 %r5601, ptr %t5602
  store i64 0, ptr %t5597
  br label %L5600
L5600:
  store i64 10, ptr %t5603
  %r5604 = load i64, ptr %t5603
  store i64 10, ptr %t5605
  %r5606 = load i64, ptr %t5605
  %r5607 = call i64 @rt_st(i64 %r5606)
  store i64 %r5607, ptr %t5608
  store i64 1, ptr %t5609
  %r5610 = load i64, ptr %t5608
  %r5611 = load i64, ptr %t5609
  %r5612 = call i64 @rt_wadd(i64 %r5610, i64 %r5611, i64 7)
  store i64 %r5612, ptr %t5613
  %r5614 = load i64, ptr %t5613
  %r5615 = call i64 @rt_set_st(i64 %r5604,i64 %r5614)
  store i64 %r5615, ptr %t5616
  %r5617 = load i64, ptr %t5586
  store i64 %r5617, ptr %t5618
  %r5619 = load i64, ptr %t5618
  %r5620 = load i64, ptr %t5577
  store i64 %r5620, ptr %t5621
  %r5622 = load i64, ptr %t5621
  %r5623 = load i64, ptr %t5578
  store i64 %r5623, ptr %t5624
  %r5625 = load i64, ptr %t5624
  %r5626 = load i64, ptr %t5618
  %r5627 = load i64, ptr %t5621
  %r5628 = load i64, ptr %t5624
  %r5629 = call i64 @memcpy(i64 %r5626, i64 %r5627, i64 %r5628)
  store i64 %r5629, ptr %t5630
  %r5631 = load i64, ptr %t5586
  store i64 %r5631, ptr %t5632
  %r5633 = load i64, ptr %t5632
  ret i64 %r5633
}
define i64 @rt_box_free(i64 %a116) {
entry:
  %t5634 = alloca i64
  %t5636 = alloca i64
  %t5639 = alloca i64
  %t5641 = alloca i64
  %t5644 = alloca i64
  %t5645 = alloca i64
  %t5649 = alloca i64
  %t5652 = alloca i64
  %t5653 = alloca i64
  store i64 %a116, ptr %t5634
  %r5635 = load i64, ptr %t5634
  store i64 %r5635, ptr %t5636
  %r5637 = load i64, ptr %t5636
  %r5638 = load i64, ptr %t5636
  call void @free(i64 %r5638)
  store i64 10, ptr %t5639
  %r5640 = load i64, ptr %t5639
  store i64 10, ptr %t5641
  %r5642 = load i64, ptr %t5641
  %r5643 = call i64 @rt_st(i64 %r5642)
  store i64 %r5643, ptr %t5644
  store i64 1, ptr %t5645
  %r5646 = load i64, ptr %t5644
  %r5647 = load i64, ptr %t5645
  %r5648 = call i64 @rt_wsub(i64 %r5646, i64 %r5647, i64 7)
  store i64 %r5648, ptr %t5649
  %r5650 = load i64, ptr %t5649
  %r5651 = call i64 @rt_set_st(i64 %r5640,i64 %r5650)
  store i64 %r5651, ptr %t5652
  store i64 0, ptr %t5653
  %r5654 = load i64, ptr %t5653
  ret i64 %r5654
}
define i64 @rt_set_hooks(i64 %a117,i64 %a118) {
entry:
  %t5655 = alloca i64
  %t5656 = alloca i64
  %t5657 = alloca i64
  %t5660 = alloca i64
  %t5663 = alloca i64
  %t5664 = alloca i64
  %t5667 = alloca i64
  %t5670 = alloca i64
  store i64 %a117, ptr %t5655
  store i64 %a118, ptr %t5656
  store i64 11, ptr %t5657
  %r5658 = load i64, ptr %t5657
  %r5659 = load i64, ptr %t5655
  store i64 %r5659, ptr %t5660
  %r5661 = load i64, ptr %t5660
  %r5662 = call i64 @rt_set_st(i64 %r5658,i64 %r5661)
  store i64 %r5662, ptr %t5663
  store i64 12, ptr %t5664
  %r5665 = load i64, ptr %t5664
  %r5666 = load i64, ptr %t5656
  store i64 %r5666, ptr %t5667
  %r5668 = load i64, ptr %t5667
  %r5669 = call i64 @rt_set_st(i64 %r5665,i64 %r5668)
  store i64 %r5669, ptr %t5670
  ret i64 0
}
define i64 @rt_runtime_init() {
entry:
  %t5672 = alloca i64
  %t5674 = alloca i64
  %t5676 = alloca i64
  %t5677 = alloca i64
  %t5682 = alloca i64
  %t5689 = alloca i64
  %t5691 = alloca i64
  %t5694 = alloca i64
  %t5685 = alloca i64
  %r5671 = call i64 @tr_stats_wanted()
  store i64 %r5671, ptr %t5672
  %r5673 = load i64, ptr %t5672
  store i64 %r5673, ptr %t5674
  %r5675 = load i64, ptr %t5674
  store i64 %r5675, ptr %t5676
  store i64 0, ptr %t5677
  %r5678 = load i64, ptr %t5676
  %r5679 = load i64, ptr %t5677
  %r5680 = icmp ne i64 %r5678, %r5679
  %r5681 = zext i1 %r5680 to i64
  store i64 %r5681, ptr %t5682
  %r5683 = load i64, ptr %t5682
  %r5684 = icmp ne i64 %r5683, 0
  store i64 zeroinitializer, ptr %t5685
  br i1 %r5684, label %L5686, label %L5688
L5686:
  store i64 13, ptr %t5689
  %r5690 = load i64, ptr %t5689
  store i64 1, ptr %t5691
  %r5692 = load i64, ptr %t5691
  %r5693 = call i64 @rt_set_st(i64 %r5690,i64 %r5692)
  store i64 %r5693, ptr %t5694
  call void @tr_at_exit()
  store i64 0, ptr %t5685
  br label %L5688
L5688:
  %r5695 = load i64, ptr %t5685
  ret i64 %r5695
}
define i64 @rt_set_stats(i64 %a119) {
entry:
  %t5696 = alloca i64
  %t5697 = alloca i64
  %t5700 = alloca i64
  %t5703 = alloca i64
  store i64 %a119, ptr %t5696
  store i64 13, ptr %t5697
  %r5698 = load i64, ptr %t5697
  %r5699 = load i64, ptr %t5696
  store i64 %r5699, ptr %t5700
  %r5701 = load i64, ptr %t5700
  %r5702 = call i64 @rt_set_st(i64 %r5698,i64 %r5701)
  store i64 %r5702, ptr %t5703
  ret i64 0
}
define i64 @rt_runtime_finish() {
entry:
  %t5704 = alloca i64
  %t5707 = alloca i64
  %t5708 = alloca i64
  %t5713 = alloca i64
  %t5716 = alloca i64
  %t5722 = alloca i64
  %t5723 = alloca i64
  %t5726 = alloca i64
  %t5729 = alloca i64
  %t5731 = alloca i64
  %t5732 = alloca i64
  %t5735 = alloca i64
  %t5738 = alloca i64
  %t5740 = alloca i64
  %t5741 = alloca i64
  %t5744 = alloca i64
  %t5747 = alloca i64
  %t5749 = alloca i64
  %t5750 = alloca i64
  %t5753 = alloca i64
  %t5756 = alloca i64
  %t5758 = alloca i64
  %t5759 = alloca i64
  %t5762 = alloca i64
  %t5765 = alloca i64
  %t5766 = alloca i64
  %t5769 = alloca i64
  store i64 13, ptr %t5704
  %r5705 = load i64, ptr %t5704
  %r5706 = call i64 @rt_st(i64 %r5705)
  store i64 %r5706, ptr %t5707
  store i64 0, ptr %t5708
  %r5709 = load i64, ptr %t5707
  %r5710 = load i64, ptr %t5708
  %r5711 = icmp eq i64 %r5709, %r5710
  %r5712 = zext i1 %r5711 to i64
  store i64 %r5712, ptr %t5713
  %r5714 = load i64, ptr %t5713
  %r5715 = icmp ne i64 %r5714, 0
  store i64 zeroinitializer, ptr %t5716
  br i1 %r5715, label %L5717, label %L5719
L5717:
  ret i64 0
L5720:
  store i64 0, ptr %t5716
  br label %L5719
L5719:
  %r5721 = call i64 @rt_m_stats_a()
  store i64 %r5721, ptr %t5722
  store i64 4, ptr %t5723
  %r5724 = load i64, ptr %t5723
  %r5725 = call i64 @rt_st(i64 %r5724)
  store i64 %r5725, ptr %t5726
  %r5727 = load i64, ptr %t5726
  %r5728 = call i64 @rt_err_int(i64 %r5727)
  store i64 %r5728, ptr %t5729
  %r5730 = call i64 @rt_m_stats_b()
  store i64 %r5730, ptr %t5731
  store i64 9, ptr %t5732
  %r5733 = load i64, ptr %t5732
  %r5734 = call i64 @rt_st(i64 %r5733)
  store i64 %r5734, ptr %t5735
  %r5736 = load i64, ptr %t5735
  %r5737 = call i64 @rt_err_int(i64 %r5736)
  store i64 %r5737, ptr %t5738
  %r5739 = call i64 @rt_m_stats_c()
  store i64 %r5739, ptr %t5740
  store i64 10, ptr %t5741
  %r5742 = load i64, ptr %t5741
  %r5743 = call i64 @rt_st(i64 %r5742)
  store i64 %r5743, ptr %t5744
  %r5745 = load i64, ptr %t5744
  %r5746 = call i64 @rt_err_int(i64 %r5745)
  store i64 %r5746, ptr %t5747
  %r5748 = call i64 @rt_m_stats_d()
  store i64 %r5748, ptr %t5749
  store i64 1, ptr %t5750
  %r5751 = load i64, ptr %t5750
  %r5752 = call i64 @rt_st(i64 %r5751)
  store i64 %r5752, ptr %t5753
  %r5754 = load i64, ptr %t5753
  %r5755 = call i64 @rt_err_int(i64 %r5754)
  store i64 %r5755, ptr %t5756
  %r5757 = call i64 @rt_m_stats_b()
  store i64 %r5757, ptr %t5758
  store i64 6, ptr %t5759
  %r5760 = load i64, ptr %t5759
  %r5761 = call i64 @rt_st(i64 %r5760)
  store i64 %r5761, ptr %t5762
  %r5763 = load i64, ptr %t5762
  %r5764 = call i64 @rt_err_int(i64 %r5763)
  store i64 %r5764, ptr %t5765
  store i64 10, ptr %t5766
  %r5767 = load i64, ptr %t5766
  %r5768 = call i64 @rt_err(i64 %r5767)
  store i64 %r5768, ptr %t5769
  ret i64 0
}
@train_zero = private constant [1 x i64] zeroinitializer

