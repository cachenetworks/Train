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
declare i64 @malloc(i64)
declare i64 @realloc(i64, i64)
declare void @free(i64)
declare i64 @memcpy(i64, i64, i64)
declare i32 @memcmp(i64, i64, i64)
declare i32 @putchar(i32)
declare void @exit(i32)
define i64 @rt_peek8(i64 %a37) {
entry:
  %t97 = alloca i64
  %t99 = alloca i64
  %t103 = alloca i64
  store i64 %a37, ptr %t97
  %r98 = load i64, ptr %t97
  store i64 %r98, ptr %t99
  %r100 = load i64, ptr %t99
  %r101 = load i64, ptr %t99
  %r102 = call i64 @tr_peek8(i64 %r101)
  store i64 %r102, ptr %t103
  %r104 = load i64, ptr %t103
  ret i64 %r104
}
define i64 @rt_poke8(i64 %a38,i64 %a39) {
entry:
  %t105 = alloca i64
  %t106 = alloca i64
  %t108 = alloca i64
  %t111 = alloca i64
  store i64 %a38, ptr %t105
  store i64 %a39, ptr %t106
  %r107 = load i64, ptr %t105
  store i64 %r107, ptr %t108
  %r109 = load i64, ptr %t108
  %r110 = load i64, ptr %t106
  store i64 %r110, ptr %t111
  %r112 = load i64, ptr %t111
  %r113 = load i64, ptr %t108
  %r114 = load i64, ptr %t111
  call void @tr_poke8(i64 %r113, i64 %r114)
  ret i64 0
}
define i64 @rt_peek(i64 %a40) {
entry:
  %t115 = alloca i64
  %t117 = alloca i64
  %t121 = alloca i64
  store i64 %a40, ptr %t115
  %r116 = load i64, ptr %t115
  store i64 %r116, ptr %t117
  %r118 = load i64, ptr %t117
  %r119 = load i64, ptr %t117
  %r120 = call i64 @tr_peek64(i64 %r119)
  store i64 %r120, ptr %t121
  %r122 = load i64, ptr %t121
  ret i64 %r122
}
define i64 @rt_poke(i64 %a41,i64 %a42) {
entry:
  %t123 = alloca i64
  %t124 = alloca i64
  %t126 = alloca i64
  %t129 = alloca i64
  store i64 %a41, ptr %t123
  store i64 %a42, ptr %t124
  %r125 = load i64, ptr %t123
  store i64 %r125, ptr %t126
  %r127 = load i64, ptr %t126
  %r128 = load i64, ptr %t124
  store i64 %r128, ptr %t129
  %r130 = load i64, ptr %t129
  %r131 = load i64, ptr %t126
  %r132 = load i64, ptr %t129
  call void @tr_poke64(i64 %r131, i64 %r132)
  ret i64 0
}
define i64 @rt_err(i64 %a43) {
entry:
  %t133 = alloca i64
  %t135 = alloca i64
  store i64 %a43, ptr %t133
  %r134 = load i64, ptr %t133
  store i64 %r134, ptr %t135
  %r136 = load i64, ptr %t135
  %r137 = load i64, ptr %t135
  call void @tr_err(i64 %r137)
  ret i64 0
}
define i64 @rt_quit(i64 %a44) {
entry:
  %t138 = alloca i64
  %t140 = alloca i64
  store i64 %a44, ptr %t138
  %r139 = load i64, ptr %t138
  store i64 %r139, ptr %t140
  %r141 = load i64, ptr %t140
  %r142 = load i64, ptr %t140
  %r143 = trunc i64 %r142 to i32
  call void @exit(i32 %r143)
  ret i64 0
}
define i64 @rt_out(i64 %a45) {
entry:
  %t144 = alloca i64
  %t146 = alloca i64
  %t149 = alloca i64
  %t155 = alloca i64
  %t157 = alloca i64
  %t159 = alloca i64
  %t160 = alloca i64
  %t165 = alloca i64
  %t172 = alloca i64
  %t175 = alloca i64
  %t168 = alloca i64
  store i64 %a45, ptr %t144
  %r145 = load i64, ptr %t144
  store i64 %r145, ptr %t146
  %r147 = load i64, ptr %t146
  %r148 = call i64 @rt_wconvert(i64 %r147, i64 7, i64 6)
  store i64 %r148, ptr %t149
  %r150 = load i64, ptr %t149
  %r151 = load i64, ptr %t149
  %r152 = trunc i64 %r151 to i32
  %r153 = call i32 @putchar(i32 %r152)
  %r154 = sext i32 %r153 to i64
  store i64 %r154, ptr %t155
  %r156 = load i64, ptr %t155
  store i64 %r156, ptr %t157
  %r158 = load i64, ptr %t157
  store i64 %r158, ptr %t159
  store i64 0, ptr %t160
  %r161 = load i64, ptr %t159
  %r162 = load i64, ptr %t160
  %r163 = icmp slt i64 %r161, %r162
  %r164 = zext i1 %r163 to i64
  store i64 %r164, ptr %t165
  %r166 = load i64, ptr %t165
  %r167 = icmp ne i64 %r166, 0
  store i64 zeroinitializer, ptr %t168
  br i1 %r167, label %L169, label %L171
L169:
  store i64 102, ptr %t172
  %r173 = load i64, ptr %t172
  %r174 = call i64 @rt_quit(i64 %r173)
  store i64 %r174, ptr %t175
  store i64 0, ptr %t168
  br label %L171
L171:
  %r176 = load i64, ptr %t168
  ret i64 %r176
}
define i64 @rt_st(i64 %a46) {
entry:
  %t177 = alloca i64
  %t179 = alloca i64
  %t181 = alloca i64
  %t183 = alloca i64
  %t185 = alloca i64
  %t186 = alloca i64
  %t190 = alloca i64
  %t194 = alloca i64
  %t197 = alloca i64
  store i64 %a46, ptr %t177
  %r178 = call i64 @tr_state()
  store i64 %r178, ptr %t179
  %r180 = load i64, ptr %t179
  store i64 %r180, ptr %t181
  %r182 = load i64, ptr %t181
  store i64 %r182, ptr %t183
  %r184 = load i64, ptr %t177
  store i64 %r184, ptr %t185
  store i64 8, ptr %t186
  %r187 = load i64, ptr %t185
  %r188 = load i64, ptr %t186
  %r189 = call i64 @rt_wmul(i64 %r187, i64 %r188, i64 7)
  store i64 %r189, ptr %t190
  %r191 = load i64, ptr %t183
  %r192 = load i64, ptr %t190
  %r193 = call i64 @rt_wadd(i64 %r191, i64 %r192, i64 7)
  store i64 %r193, ptr %t194
  %r195 = load i64, ptr %t194
  %r196 = call i64 @rt_peek(i64 %r195)
  store i64 %r196, ptr %t197
  %r198 = load i64, ptr %t197
  ret i64 %r198
}
define i64 @rt_set_st(i64 %a47,i64 %a48) {
entry:
  %t199 = alloca i64
  %t200 = alloca i64
  %t202 = alloca i64
  %t204 = alloca i64
  %t206 = alloca i64
  %t208 = alloca i64
  %t209 = alloca i64
  %t213 = alloca i64
  %t217 = alloca i64
  %t220 = alloca i64
  %t223 = alloca i64
  store i64 %a47, ptr %t199
  store i64 %a48, ptr %t200
  %r201 = call i64 @tr_state()
  store i64 %r201, ptr %t202
  %r203 = load i64, ptr %t202
  store i64 %r203, ptr %t204
  %r205 = load i64, ptr %t204
  store i64 %r205, ptr %t206
  %r207 = load i64, ptr %t199
  store i64 %r207, ptr %t208
  store i64 8, ptr %t209
  %r210 = load i64, ptr %t208
  %r211 = load i64, ptr %t209
  %r212 = call i64 @rt_wmul(i64 %r210, i64 %r211, i64 7)
  store i64 %r212, ptr %t213
  %r214 = load i64, ptr %t206
  %r215 = load i64, ptr %t213
  %r216 = call i64 @rt_wadd(i64 %r214, i64 %r215, i64 7)
  store i64 %r216, ptr %t217
  %r218 = load i64, ptr %t217
  %r219 = load i64, ptr %t200
  store i64 %r219, ptr %t220
  %r221 = load i64, ptr %t220
  %r222 = call i64 @rt_poke(i64 %r218,i64 %r221)
  store i64 %r222, ptr %t223
  ret i64 0
}
define i64 @rt_m_alloc() {
entry:
  %t224 = alloca i64
  %t227 = alloca i64
  %t228 = alloca i64
  %t231 = alloca i64
  %t232 = alloca i64
  %t235 = alloca i64
  %t236 = alloca i64
  %t239 = alloca i64
  %t240 = alloca i64
  %t243 = alloca i64
  %t244 = alloca i64
  %t247 = alloca i64
  %t248 = alloca i64
  %t251 = alloca i64
  %t252 = alloca i64
  %t255 = alloca i64
  %t256 = alloca i64
  %t259 = alloca i64
  %t260 = alloca i64
  %t263 = alloca i64
  %t264 = alloca i64
  %t267 = alloca i64
  %t268 = alloca i64
  %t271 = alloca i64
  %t272 = alloca i64
  %t275 = alloca i64
  %t276 = alloca i64
  %t279 = alloca i64
  %t280 = alloca i64
  %t283 = alloca i64
  %t284 = alloca i64
  %t287 = alloca i64
  %t288 = alloca i64
  %t291 = alloca i64
  store i64 97, ptr %t224
  %r225 = load i64, ptr %t224
  %r226 = call i64 @rt_err(i64 %r225)
  store i64 %r226, ptr %t227
  store i64 108, ptr %t228
  %r229 = load i64, ptr %t228
  %r230 = call i64 @rt_err(i64 %r229)
  store i64 %r230, ptr %t231
  store i64 108, ptr %t232
  %r233 = load i64, ptr %t232
  %r234 = call i64 @rt_err(i64 %r233)
  store i64 %r234, ptr %t235
  store i64 111, ptr %t236
  %r237 = load i64, ptr %t236
  %r238 = call i64 @rt_err(i64 %r237)
  store i64 %r238, ptr %t239
  store i64 99, ptr %t240
  %r241 = load i64, ptr %t240
  %r242 = call i64 @rt_err(i64 %r241)
  store i64 %r242, ptr %t243
  store i64 97, ptr %t244
  %r245 = load i64, ptr %t244
  %r246 = call i64 @rt_err(i64 %r245)
  store i64 %r246, ptr %t247
  store i64 116, ptr %t248
  %r249 = load i64, ptr %t248
  %r250 = call i64 @rt_err(i64 %r249)
  store i64 %r250, ptr %t251
  store i64 105, ptr %t252
  %r253 = load i64, ptr %t252
  %r254 = call i64 @rt_err(i64 %r253)
  store i64 %r254, ptr %t255
  store i64 111, ptr %t256
  %r257 = load i64, ptr %t256
  %r258 = call i64 @rt_err(i64 %r257)
  store i64 %r258, ptr %t259
  store i64 110, ptr %t260
  %r261 = load i64, ptr %t260
  %r262 = call i64 @rt_err(i64 %r261)
  store i64 %r262, ptr %t263
  store i64 32, ptr %t264
  %r265 = load i64, ptr %t264
  %r266 = call i64 @rt_err(i64 %r265)
  store i64 %r266, ptr %t267
  store i64 102, ptr %t268
  %r269 = load i64, ptr %t268
  %r270 = call i64 @rt_err(i64 %r269)
  store i64 %r270, ptr %t271
  store i64 97, ptr %t272
  %r273 = load i64, ptr %t272
  %r274 = call i64 @rt_err(i64 %r273)
  store i64 %r274, ptr %t275
  store i64 105, ptr %t276
  %r277 = load i64, ptr %t276
  %r278 = call i64 @rt_err(i64 %r277)
  store i64 %r278, ptr %t279
  store i64 108, ptr %t280
  %r281 = load i64, ptr %t280
  %r282 = call i64 @rt_err(i64 %r281)
  store i64 %r282, ptr %t283
  store i64 101, ptr %t284
  %r285 = load i64, ptr %t284
  %r286 = call i64 @rt_err(i64 %r285)
  store i64 %r286, ptr %t287
  store i64 100, ptr %t288
  %r289 = load i64, ptr %t288
  %r290 = call i64 @rt_err(i64 %r289)
  store i64 %r290, ptr %t291
  ret i64 0
}
define i64 @rt_m_str_range() {
entry:
  %t292 = alloca i64
  %t295 = alloca i64
  %t296 = alloca i64
  %t299 = alloca i64
  %t300 = alloca i64
  %t303 = alloca i64
  %t304 = alloca i64
  %t307 = alloca i64
  %t308 = alloca i64
  %t311 = alloca i64
  %t312 = alloca i64
  %t315 = alloca i64
  %t316 = alloca i64
  %t319 = alloca i64
  %t320 = alloca i64
  %t323 = alloca i64
  %t324 = alloca i64
  %t327 = alloca i64
  %t328 = alloca i64
  %t331 = alloca i64
  %t332 = alloca i64
  %t335 = alloca i64
  %t336 = alloca i64
  %t339 = alloca i64
  %t340 = alloca i64
  %t343 = alloca i64
  %t344 = alloca i64
  %t347 = alloca i64
  %t348 = alloca i64
  %t351 = alloca i64
  %t352 = alloca i64
  %t355 = alloca i64
  %t356 = alloca i64
  %t359 = alloca i64
  %t360 = alloca i64
  %t363 = alloca i64
  %t364 = alloca i64
  %t367 = alloca i64
  %t368 = alloca i64
  %t371 = alloca i64
  %t372 = alloca i64
  %t375 = alloca i64
  %t376 = alloca i64
  %t379 = alloca i64
  %t380 = alloca i64
  %t383 = alloca i64
  %t384 = alloca i64
  %t387 = alloca i64
  %t388 = alloca i64
  %t391 = alloca i64
  %t392 = alloca i64
  %t395 = alloca i64
  store i64 115, ptr %t292
  %r293 = load i64, ptr %t292
  %r294 = call i64 @rt_err(i64 %r293)
  store i64 %r294, ptr %t295
  store i64 116, ptr %t296
  %r297 = load i64, ptr %t296
  %r298 = call i64 @rt_err(i64 %r297)
  store i64 %r298, ptr %t299
  store i64 114, ptr %t300
  %r301 = load i64, ptr %t300
  %r302 = call i64 @rt_err(i64 %r301)
  store i64 %r302, ptr %t303
  store i64 105, ptr %t304
  %r305 = load i64, ptr %t304
  %r306 = call i64 @rt_err(i64 %r305)
  store i64 %r306, ptr %t307
  store i64 110, ptr %t308
  %r309 = load i64, ptr %t308
  %r310 = call i64 @rt_err(i64 %r309)
  store i64 %r310, ptr %t311
  store i64 103, ptr %t312
  %r313 = load i64, ptr %t312
  %r314 = call i64 @rt_err(i64 %r313)
  store i64 %r314, ptr %t315
  store i64 32, ptr %t316
  %r317 = load i64, ptr %t316
  %r318 = call i64 @rt_err(i64 %r317)
  store i64 %r318, ptr %t319
  store i64 104, ptr %t320
  %r321 = load i64, ptr %t320
  %r322 = call i64 @rt_err(i64 %r321)
  store i64 %r322, ptr %t323
  store i64 97, ptr %t324
  %r325 = load i64, ptr %t324
  %r326 = call i64 @rt_err(i64 %r325)
  store i64 %r326, ptr %t327
  store i64 110, ptr %t328
  %r329 = load i64, ptr %t328
  %r330 = call i64 @rt_err(i64 %r329)
  store i64 %r330, ptr %t331
  store i64 100, ptr %t332
  %r333 = load i64, ptr %t332
  %r334 = call i64 @rt_err(i64 %r333)
  store i64 %r334, ptr %t335
  store i64 108, ptr %t336
  %r337 = load i64, ptr %t336
  %r338 = call i64 @rt_err(i64 %r337)
  store i64 %r338, ptr %t339
  store i64 101, ptr %t340
  %r341 = load i64, ptr %t340
  %r342 = call i64 @rt_err(i64 %r341)
  store i64 %r342, ptr %t343
  store i64 32, ptr %t344
  %r345 = load i64, ptr %t344
  %r346 = call i64 @rt_err(i64 %r345)
  store i64 %r346, ptr %t347
  store i64 111, ptr %t348
  %r349 = load i64, ptr %t348
  %r350 = call i64 @rt_err(i64 %r349)
  store i64 %r350, ptr %t351
  store i64 117, ptr %t352
  %r353 = load i64, ptr %t352
  %r354 = call i64 @rt_err(i64 %r353)
  store i64 %r354, ptr %t355
  store i64 116, ptr %t356
  %r357 = load i64, ptr %t356
  %r358 = call i64 @rt_err(i64 %r357)
  store i64 %r358, ptr %t359
  store i64 32, ptr %t360
  %r361 = load i64, ptr %t360
  %r362 = call i64 @rt_err(i64 %r361)
  store i64 %r362, ptr %t363
  store i64 111, ptr %t364
  %r365 = load i64, ptr %t364
  %r366 = call i64 @rt_err(i64 %r365)
  store i64 %r366, ptr %t367
  store i64 102, ptr %t368
  %r369 = load i64, ptr %t368
  %r370 = call i64 @rt_err(i64 %r369)
  store i64 %r370, ptr %t371
  store i64 32, ptr %t372
  %r373 = load i64, ptr %t372
  %r374 = call i64 @rt_err(i64 %r373)
  store i64 %r374, ptr %t375
  store i64 114, ptr %t376
  %r377 = load i64, ptr %t376
  %r378 = call i64 @rt_err(i64 %r377)
  store i64 %r378, ptr %t379
  store i64 97, ptr %t380
  %r381 = load i64, ptr %t380
  %r382 = call i64 @rt_err(i64 %r381)
  store i64 %r382, ptr %t383
  store i64 110, ptr %t384
  %r385 = load i64, ptr %t384
  %r386 = call i64 @rt_err(i64 %r385)
  store i64 %r386, ptr %t387
  store i64 103, ptr %t388
  %r389 = load i64, ptr %t388
  %r390 = call i64 @rt_err(i64 %r389)
  store i64 %r390, ptr %t391
  store i64 101, ptr %t392
  %r393 = load i64, ptr %t392
  %r394 = call i64 @rt_err(i64 %r393)
  store i64 %r394, ptr %t395
  ret i64 0
}
define i64 @rt_m_str_freed() {
entry:
  %t396 = alloca i64
  %t399 = alloca i64
  %t400 = alloca i64
  %t403 = alloca i64
  %t404 = alloca i64
  %t407 = alloca i64
  %t408 = alloca i64
  %t411 = alloca i64
  %t412 = alloca i64
  %t415 = alloca i64
  %t416 = alloca i64
  %t419 = alloca i64
  %t420 = alloca i64
  %t423 = alloca i64
  %t424 = alloca i64
  %t427 = alloca i64
  %t428 = alloca i64
  %t431 = alloca i64
  %t432 = alloca i64
  %t435 = alloca i64
  %t436 = alloca i64
  %t439 = alloca i64
  %t440 = alloca i64
  %t443 = alloca i64
  %t444 = alloca i64
  %t447 = alloca i64
  %t448 = alloca i64
  %t451 = alloca i64
  %t452 = alloca i64
  %t455 = alloca i64
  %t456 = alloca i64
  %t459 = alloca i64
  %t460 = alloca i64
  %t463 = alloca i64
  %t464 = alloca i64
  %t467 = alloca i64
  %t468 = alloca i64
  %t471 = alloca i64
  %t472 = alloca i64
  %t475 = alloca i64
  %t476 = alloca i64
  %t479 = alloca i64
  store i64 117, ptr %t396
  %r397 = load i64, ptr %t396
  %r398 = call i64 @rt_err(i64 %r397)
  store i64 %r398, ptr %t399
  store i64 115, ptr %t400
  %r401 = load i64, ptr %t400
  %r402 = call i64 @rt_err(i64 %r401)
  store i64 %r402, ptr %t403
  store i64 101, ptr %t404
  %r405 = load i64, ptr %t404
  %r406 = call i64 @rt_err(i64 %r405)
  store i64 %r406, ptr %t407
  store i64 32, ptr %t408
  %r409 = load i64, ptr %t408
  %r410 = call i64 @rt_err(i64 %r409)
  store i64 %r410, ptr %t411
  store i64 111, ptr %t412
  %r413 = load i64, ptr %t412
  %r414 = call i64 @rt_err(i64 %r413)
  store i64 %r414, ptr %t415
  store i64 102, ptr %t416
  %r417 = load i64, ptr %t416
  %r418 = call i64 @rt_err(i64 %r417)
  store i64 %r418, ptr %t419
  store i64 32, ptr %t420
  %r421 = load i64, ptr %t420
  %r422 = call i64 @rt_err(i64 %r421)
  store i64 %r422, ptr %t423
  store i64 97, ptr %t424
  %r425 = load i64, ptr %t424
  %r426 = call i64 @rt_err(i64 %r425)
  store i64 %r426, ptr %t427
  store i64 32, ptr %t428
  %r429 = load i64, ptr %t428
  %r430 = call i64 @rt_err(i64 %r429)
  store i64 %r430, ptr %t431
  store i64 102, ptr %t432
  %r433 = load i64, ptr %t432
  %r434 = call i64 @rt_err(i64 %r433)
  store i64 %r434, ptr %t435
  store i64 114, ptr %t436
  %r437 = load i64, ptr %t436
  %r438 = call i64 @rt_err(i64 %r437)
  store i64 %r438, ptr %t439
  store i64 101, ptr %t440
  %r441 = load i64, ptr %t440
  %r442 = call i64 @rt_err(i64 %r441)
  store i64 %r442, ptr %t443
  store i64 101, ptr %t444
  %r445 = load i64, ptr %t444
  %r446 = call i64 @rt_err(i64 %r445)
  store i64 %r446, ptr %t447
  store i64 100, ptr %t448
  %r449 = load i64, ptr %t448
  %r450 = call i64 @rt_err(i64 %r449)
  store i64 %r450, ptr %t451
  store i64 32, ptr %t452
  %r453 = load i64, ptr %t452
  %r454 = call i64 @rt_err(i64 %r453)
  store i64 %r454, ptr %t455
  store i64 83, ptr %t456
  %r457 = load i64, ptr %t456
  %r458 = call i64 @rt_err(i64 %r457)
  store i64 %r458, ptr %t459
  store i64 116, ptr %t460
  %r461 = load i64, ptr %t460
  %r462 = call i64 @rt_err(i64 %r461)
  store i64 %r462, ptr %t463
  store i64 114, ptr %t464
  %r465 = load i64, ptr %t464
  %r466 = call i64 @rt_err(i64 %r465)
  store i64 %r466, ptr %t467
  store i64 105, ptr %t468
  %r469 = load i64, ptr %t468
  %r470 = call i64 @rt_err(i64 %r469)
  store i64 %r470, ptr %t471
  store i64 110, ptr %t472
  %r473 = load i64, ptr %t472
  %r474 = call i64 @rt_err(i64 %r473)
  store i64 %r474, ptr %t475
  store i64 103, ptr %t476
  %r477 = load i64, ptr %t476
  %r478 = call i64 @rt_err(i64 %r477)
  store i64 %r478, ptr %t479
  ret i64 0
}
define i64 @rt_m_vec_range() {
entry:
  %t480 = alloca i64
  %t483 = alloca i64
  %t484 = alloca i64
  %t487 = alloca i64
  %t488 = alloca i64
  %t491 = alloca i64
  %t492 = alloca i64
  %t495 = alloca i64
  %t496 = alloca i64
  %t499 = alloca i64
  %t500 = alloca i64
  %t503 = alloca i64
  %t504 = alloca i64
  %t507 = alloca i64
  %t508 = alloca i64
  %t511 = alloca i64
  %t512 = alloca i64
  %t515 = alloca i64
  %t516 = alloca i64
  %t519 = alloca i64
  %t520 = alloca i64
  %t523 = alloca i64
  %t524 = alloca i64
  %t527 = alloca i64
  %t528 = alloca i64
  %t531 = alloca i64
  %t532 = alloca i64
  %t535 = alloca i64
  %t536 = alloca i64
  %t539 = alloca i64
  %t540 = alloca i64
  %t543 = alloca i64
  %t544 = alloca i64
  %t547 = alloca i64
  %t548 = alloca i64
  %t551 = alloca i64
  %t552 = alloca i64
  %t555 = alloca i64
  %t556 = alloca i64
  %t559 = alloca i64
  %t560 = alloca i64
  %t563 = alloca i64
  %t564 = alloca i64
  %t567 = alloca i64
  %t568 = alloca i64
  %t571 = alloca i64
  store i64 118, ptr %t480
  %r481 = load i64, ptr %t480
  %r482 = call i64 @rt_err(i64 %r481)
  store i64 %r482, ptr %t483
  store i64 101, ptr %t484
  %r485 = load i64, ptr %t484
  %r486 = call i64 @rt_err(i64 %r485)
  store i64 %r486, ptr %t487
  store i64 99, ptr %t488
  %r489 = load i64, ptr %t488
  %r490 = call i64 @rt_err(i64 %r489)
  store i64 %r490, ptr %t491
  store i64 32, ptr %t492
  %r493 = load i64, ptr %t492
  %r494 = call i64 @rt_err(i64 %r493)
  store i64 %r494, ptr %t495
  store i64 104, ptr %t496
  %r497 = load i64, ptr %t496
  %r498 = call i64 @rt_err(i64 %r497)
  store i64 %r498, ptr %t499
  store i64 97, ptr %t500
  %r501 = load i64, ptr %t500
  %r502 = call i64 @rt_err(i64 %r501)
  store i64 %r502, ptr %t503
  store i64 110, ptr %t504
  %r505 = load i64, ptr %t504
  %r506 = call i64 @rt_err(i64 %r505)
  store i64 %r506, ptr %t507
  store i64 100, ptr %t508
  %r509 = load i64, ptr %t508
  %r510 = call i64 @rt_err(i64 %r509)
  store i64 %r510, ptr %t511
  store i64 108, ptr %t512
  %r513 = load i64, ptr %t512
  %r514 = call i64 @rt_err(i64 %r513)
  store i64 %r514, ptr %t515
  store i64 101, ptr %t516
  %r517 = load i64, ptr %t516
  %r518 = call i64 @rt_err(i64 %r517)
  store i64 %r518, ptr %t519
  store i64 32, ptr %t520
  %r521 = load i64, ptr %t520
  %r522 = call i64 @rt_err(i64 %r521)
  store i64 %r522, ptr %t523
  store i64 111, ptr %t524
  %r525 = load i64, ptr %t524
  %r526 = call i64 @rt_err(i64 %r525)
  store i64 %r526, ptr %t527
  store i64 117, ptr %t528
  %r529 = load i64, ptr %t528
  %r530 = call i64 @rt_err(i64 %r529)
  store i64 %r530, ptr %t531
  store i64 116, ptr %t532
  %r533 = load i64, ptr %t532
  %r534 = call i64 @rt_err(i64 %r533)
  store i64 %r534, ptr %t535
  store i64 32, ptr %t536
  %r537 = load i64, ptr %t536
  %r538 = call i64 @rt_err(i64 %r537)
  store i64 %r538, ptr %t539
  store i64 111, ptr %t540
  %r541 = load i64, ptr %t540
  %r542 = call i64 @rt_err(i64 %r541)
  store i64 %r542, ptr %t543
  store i64 102, ptr %t544
  %r545 = load i64, ptr %t544
  %r546 = call i64 @rt_err(i64 %r545)
  store i64 %r546, ptr %t547
  store i64 32, ptr %t548
  %r549 = load i64, ptr %t548
  %r550 = call i64 @rt_err(i64 %r549)
  store i64 %r550, ptr %t551
  store i64 114, ptr %t552
  %r553 = load i64, ptr %t552
  %r554 = call i64 @rt_err(i64 %r553)
  store i64 %r554, ptr %t555
  store i64 97, ptr %t556
  %r557 = load i64, ptr %t556
  %r558 = call i64 @rt_err(i64 %r557)
  store i64 %r558, ptr %t559
  store i64 110, ptr %t560
  %r561 = load i64, ptr %t560
  %r562 = call i64 @rt_err(i64 %r561)
  store i64 %r562, ptr %t563
  store i64 103, ptr %t564
  %r565 = load i64, ptr %t564
  %r566 = call i64 @rt_err(i64 %r565)
  store i64 %r566, ptr %t567
  store i64 101, ptr %t568
  %r569 = load i64, ptr %t568
  %r570 = call i64 @rt_err(i64 %r569)
  store i64 %r570, ptr %t571
  ret i64 0
}
define i64 @rt_m_vec_freed() {
entry:
  %t572 = alloca i64
  %t575 = alloca i64
  %t576 = alloca i64
  %t579 = alloca i64
  %t580 = alloca i64
  %t583 = alloca i64
  %t584 = alloca i64
  %t587 = alloca i64
  %t588 = alloca i64
  %t591 = alloca i64
  %t592 = alloca i64
  %t595 = alloca i64
  %t596 = alloca i64
  %t599 = alloca i64
  %t600 = alloca i64
  %t603 = alloca i64
  %t604 = alloca i64
  %t607 = alloca i64
  %t608 = alloca i64
  %t611 = alloca i64
  %t612 = alloca i64
  %t615 = alloca i64
  %t616 = alloca i64
  %t619 = alloca i64
  %t620 = alloca i64
  %t623 = alloca i64
  %t624 = alloca i64
  %t627 = alloca i64
  %t628 = alloca i64
  %t631 = alloca i64
  %t632 = alloca i64
  %t635 = alloca i64
  %t636 = alloca i64
  %t639 = alloca i64
  %t640 = alloca i64
  %t643 = alloca i64
  store i64 117, ptr %t572
  %r573 = load i64, ptr %t572
  %r574 = call i64 @rt_err(i64 %r573)
  store i64 %r574, ptr %t575
  store i64 115, ptr %t576
  %r577 = load i64, ptr %t576
  %r578 = call i64 @rt_err(i64 %r577)
  store i64 %r578, ptr %t579
  store i64 101, ptr %t580
  %r581 = load i64, ptr %t580
  %r582 = call i64 @rt_err(i64 %r581)
  store i64 %r582, ptr %t583
  store i64 32, ptr %t584
  %r585 = load i64, ptr %t584
  %r586 = call i64 @rt_err(i64 %r585)
  store i64 %r586, ptr %t587
  store i64 111, ptr %t588
  %r589 = load i64, ptr %t588
  %r590 = call i64 @rt_err(i64 %r589)
  store i64 %r590, ptr %t591
  store i64 102, ptr %t592
  %r593 = load i64, ptr %t592
  %r594 = call i64 @rt_err(i64 %r593)
  store i64 %r594, ptr %t595
  store i64 32, ptr %t596
  %r597 = load i64, ptr %t596
  %r598 = call i64 @rt_err(i64 %r597)
  store i64 %r598, ptr %t599
  store i64 97, ptr %t600
  %r601 = load i64, ptr %t600
  %r602 = call i64 @rt_err(i64 %r601)
  store i64 %r602, ptr %t603
  store i64 32, ptr %t604
  %r605 = load i64, ptr %t604
  %r606 = call i64 @rt_err(i64 %r605)
  store i64 %r606, ptr %t607
  store i64 102, ptr %t608
  %r609 = load i64, ptr %t608
  %r610 = call i64 @rt_err(i64 %r609)
  store i64 %r610, ptr %t611
  store i64 114, ptr %t612
  %r613 = load i64, ptr %t612
  %r614 = call i64 @rt_err(i64 %r613)
  store i64 %r614, ptr %t615
  store i64 101, ptr %t616
  %r617 = load i64, ptr %t616
  %r618 = call i64 @rt_err(i64 %r617)
  store i64 %r618, ptr %t619
  store i64 101, ptr %t620
  %r621 = load i64, ptr %t620
  %r622 = call i64 @rt_err(i64 %r621)
  store i64 %r622, ptr %t623
  store i64 100, ptr %t624
  %r625 = load i64, ptr %t624
  %r626 = call i64 @rt_err(i64 %r625)
  store i64 %r626, ptr %t627
  store i64 32, ptr %t628
  %r629 = load i64, ptr %t628
  %r630 = call i64 @rt_err(i64 %r629)
  store i64 %r630, ptr %t631
  store i64 86, ptr %t632
  %r633 = load i64, ptr %t632
  %r634 = call i64 @rt_err(i64 %r633)
  store i64 %r634, ptr %t635
  store i64 101, ptr %t636
  %r637 = load i64, ptr %t636
  %r638 = call i64 @rt_err(i64 %r637)
  store i64 %r638, ptr %t639
  store i64 99, ptr %t640
  %r641 = load i64, ptr %t640
  %r642 = call i64 @rt_err(i64 %r641)
  store i64 %r642, ptr %t643
  ret i64 0
}
define i64 @rt_m_drop_hook() {
entry:
  %t644 = alloca i64
  %t647 = alloca i64
  %t648 = alloca i64
  %t651 = alloca i64
  %t652 = alloca i64
  %t655 = alloca i64
  %t656 = alloca i64
  %t659 = alloca i64
  %t660 = alloca i64
  %t663 = alloca i64
  %t664 = alloca i64
  %t667 = alloca i64
  %t668 = alloca i64
  %t671 = alloca i64
  %t672 = alloca i64
  %t675 = alloca i64
  %t676 = alloca i64
  %t679 = alloca i64
  %t680 = alloca i64
  %t683 = alloca i64
  %t684 = alloca i64
  %t687 = alloca i64
  %t688 = alloca i64
  %t691 = alloca i64
  %t692 = alloca i64
  %t695 = alloca i64
  %t696 = alloca i64
  %t699 = alloca i64
  %t700 = alloca i64
  %t703 = alloca i64
  %t704 = alloca i64
  %t707 = alloca i64
  %t708 = alloca i64
  %t711 = alloca i64
  store i64 109, ptr %t644
  %r645 = load i64, ptr %t644
  %r646 = call i64 @rt_err(i64 %r645)
  store i64 %r646, ptr %t647
  store i64 105, ptr %t648
  %r649 = load i64, ptr %t648
  %r650 = call i64 @rt_err(i64 %r649)
  store i64 %r650, ptr %t651
  store i64 115, ptr %t652
  %r653 = load i64, ptr %t652
  %r654 = call i64 @rt_err(i64 %r653)
  store i64 %r654, ptr %t655
  store i64 115, ptr %t656
  %r657 = load i64, ptr %t656
  %r658 = call i64 @rt_err(i64 %r657)
  store i64 %r658, ptr %t659
  store i64 105, ptr %t660
  %r661 = load i64, ptr %t660
  %r662 = call i64 @rt_err(i64 %r661)
  store i64 %r662, ptr %t663
  store i64 110, ptr %t664
  %r665 = load i64, ptr %t664
  %r666 = call i64 @rt_err(i64 %r665)
  store i64 %r666, ptr %t667
  store i64 103, ptr %t668
  %r669 = load i64, ptr %t668
  %r670 = call i64 @rt_err(i64 %r669)
  store i64 %r670, ptr %t671
  store i64 32, ptr %t672
  %r673 = load i64, ptr %t672
  %r674 = call i64 @rt_err(i64 %r673)
  store i64 %r674, ptr %t675
  store i64 100, ptr %t676
  %r677 = load i64, ptr %t676
  %r678 = call i64 @rt_err(i64 %r677)
  store i64 %r678, ptr %t679
  store i64 114, ptr %t680
  %r681 = load i64, ptr %t680
  %r682 = call i64 @rt_err(i64 %r681)
  store i64 %r682, ptr %t683
  store i64 111, ptr %t684
  %r685 = load i64, ptr %t684
  %r686 = call i64 @rt_err(i64 %r685)
  store i64 %r686, ptr %t687
  store i64 112, ptr %t688
  %r689 = load i64, ptr %t688
  %r690 = call i64 @rt_err(i64 %r689)
  store i64 %r690, ptr %t691
  store i64 32, ptr %t692
  %r693 = load i64, ptr %t692
  %r694 = call i64 @rt_err(i64 %r693)
  store i64 %r694, ptr %t695
  store i64 104, ptr %t696
  %r697 = load i64, ptr %t696
  %r698 = call i64 @rt_err(i64 %r697)
  store i64 %r698, ptr %t699
  store i64 111, ptr %t700
  %r701 = load i64, ptr %t700
  %r702 = call i64 @rt_err(i64 %r701)
  store i64 %r702, ptr %t703
  store i64 111, ptr %t704
  %r705 = load i64, ptr %t704
  %r706 = call i64 @rt_err(i64 %r705)
  store i64 %r706, ptr %t707
  store i64 107, ptr %t708
  %r709 = load i64, ptr %t708
  %r710 = call i64 @rt_err(i64 %r709)
  store i64 %r710, ptr %t711
  ret i64 0
}
define i64 @rt_m_copy_hook() {
entry:
  %t712 = alloca i64
  %t715 = alloca i64
  %t716 = alloca i64
  %t719 = alloca i64
  %t720 = alloca i64
  %t723 = alloca i64
  %t724 = alloca i64
  %t727 = alloca i64
  %t728 = alloca i64
  %t731 = alloca i64
  %t732 = alloca i64
  %t735 = alloca i64
  %t736 = alloca i64
  %t739 = alloca i64
  %t740 = alloca i64
  %t743 = alloca i64
  %t744 = alloca i64
  %t747 = alloca i64
  %t748 = alloca i64
  %t751 = alloca i64
  %t752 = alloca i64
  %t755 = alloca i64
  %t756 = alloca i64
  %t759 = alloca i64
  %t760 = alloca i64
  %t763 = alloca i64
  %t764 = alloca i64
  %t767 = alloca i64
  %t768 = alloca i64
  %t771 = alloca i64
  %t772 = alloca i64
  %t775 = alloca i64
  %t776 = alloca i64
  %t779 = alloca i64
  store i64 109, ptr %t712
  %r713 = load i64, ptr %t712
  %r714 = call i64 @rt_err(i64 %r713)
  store i64 %r714, ptr %t715
  store i64 105, ptr %t716
  %r717 = load i64, ptr %t716
  %r718 = call i64 @rt_err(i64 %r717)
  store i64 %r718, ptr %t719
  store i64 115, ptr %t720
  %r721 = load i64, ptr %t720
  %r722 = call i64 @rt_err(i64 %r721)
  store i64 %r722, ptr %t723
  store i64 115, ptr %t724
  %r725 = load i64, ptr %t724
  %r726 = call i64 @rt_err(i64 %r725)
  store i64 %r726, ptr %t727
  store i64 105, ptr %t728
  %r729 = load i64, ptr %t728
  %r730 = call i64 @rt_err(i64 %r729)
  store i64 %r730, ptr %t731
  store i64 110, ptr %t732
  %r733 = load i64, ptr %t732
  %r734 = call i64 @rt_err(i64 %r733)
  store i64 %r734, ptr %t735
  store i64 103, ptr %t736
  %r737 = load i64, ptr %t736
  %r738 = call i64 @rt_err(i64 %r737)
  store i64 %r738, ptr %t739
  store i64 32, ptr %t740
  %r741 = load i64, ptr %t740
  %r742 = call i64 @rt_err(i64 %r741)
  store i64 %r742, ptr %t743
  store i64 99, ptr %t744
  %r745 = load i64, ptr %t744
  %r746 = call i64 @rt_err(i64 %r745)
  store i64 %r746, ptr %t747
  store i64 111, ptr %t748
  %r749 = load i64, ptr %t748
  %r750 = call i64 @rt_err(i64 %r749)
  store i64 %r750, ptr %t751
  store i64 112, ptr %t752
  %r753 = load i64, ptr %t752
  %r754 = call i64 @rt_err(i64 %r753)
  store i64 %r754, ptr %t755
  store i64 121, ptr %t756
  %r757 = load i64, ptr %t756
  %r758 = call i64 @rt_err(i64 %r757)
  store i64 %r758, ptr %t759
  store i64 32, ptr %t760
  %r761 = load i64, ptr %t760
  %r762 = call i64 @rt_err(i64 %r761)
  store i64 %r762, ptr %t763
  store i64 104, ptr %t764
  %r765 = load i64, ptr %t764
  %r766 = call i64 @rt_err(i64 %r765)
  store i64 %r766, ptr %t767
  store i64 111, ptr %t768
  %r769 = load i64, ptr %t768
  %r770 = call i64 @rt_err(i64 %r769)
  store i64 %r770, ptr %t771
  store i64 111, ptr %t772
  %r773 = load i64, ptr %t772
  %r774 = call i64 @rt_err(i64 %r773)
  store i64 %r774, ptr %t775
  store i64 107, ptr %t776
  %r777 = load i64, ptr %t776
  %r778 = call i64 @rt_err(i64 %r777)
  store i64 %r778, ptr %t779
  ret i64 0
}
define i64 @rt_m_oob() {
entry:
  %t780 = alloca i64
  %t783 = alloca i64
  %t784 = alloca i64
  %t787 = alloca i64
  %t788 = alloca i64
  %t791 = alloca i64
  %t792 = alloca i64
  %t795 = alloca i64
  %t796 = alloca i64
  %t799 = alloca i64
  %t800 = alloca i64
  %t803 = alloca i64
  %t804 = alloca i64
  %t807 = alloca i64
  %t808 = alloca i64
  %t811 = alloca i64
  %t812 = alloca i64
  %t815 = alloca i64
  %t816 = alloca i64
  %t819 = alloca i64
  %t820 = alloca i64
  %t823 = alloca i64
  %t824 = alloca i64
  %t827 = alloca i64
  %t828 = alloca i64
  %t831 = alloca i64
  %t832 = alloca i64
  %t835 = alloca i64
  %t836 = alloca i64
  %t839 = alloca i64
  %t840 = alloca i64
  %t843 = alloca i64
  %t844 = alloca i64
  %t847 = alloca i64
  %t848 = alloca i64
  %t851 = alloca i64
  %t852 = alloca i64
  %t855 = alloca i64
  %t856 = alloca i64
  %t859 = alloca i64
  %t860 = alloca i64
  %t863 = alloca i64
  %t864 = alloca i64
  %t867 = alloca i64
  %t868 = alloca i64
  %t871 = alloca i64
  %t872 = alloca i64
  %t875 = alloca i64
  %t876 = alloca i64
  %t879 = alloca i64
  %t880 = alloca i64
  %t883 = alloca i64
  %t884 = alloca i64
  %t887 = alloca i64
  %t888 = alloca i64
  %t891 = alloca i64
  %t892 = alloca i64
  %t895 = alloca i64
  %t896 = alloca i64
  %t899 = alloca i64
  %t900 = alloca i64
  %t903 = alloca i64
  %t904 = alloca i64
  %t907 = alloca i64
  %t908 = alloca i64
  %t911 = alloca i64
  %t912 = alloca i64
  %t915 = alloca i64
  %t916 = alloca i64
  %t919 = alloca i64
  store i64 105, ptr %t780
  %r781 = load i64, ptr %t780
  %r782 = call i64 @rt_err(i64 %r781)
  store i64 %r782, ptr %t783
  store i64 110, ptr %t784
  %r785 = load i64, ptr %t784
  %r786 = call i64 @rt_err(i64 %r785)
  store i64 %r786, ptr %t787
  store i64 100, ptr %t788
  %r789 = load i64, ptr %t788
  %r790 = call i64 @rt_err(i64 %r789)
  store i64 %r790, ptr %t791
  store i64 101, ptr %t792
  %r793 = load i64, ptr %t792
  %r794 = call i64 @rt_err(i64 %r793)
  store i64 %r794, ptr %t795
  store i64 120, ptr %t796
  %r797 = load i64, ptr %t796
  %r798 = call i64 @rt_err(i64 %r797)
  store i64 %r798, ptr %t799
  store i64 32, ptr %t800
  %r801 = load i64, ptr %t800
  %r802 = call i64 @rt_err(i64 %r801)
  store i64 %r802, ptr %t803
  store i64 111, ptr %t804
  %r805 = load i64, ptr %t804
  %r806 = call i64 @rt_err(i64 %r805)
  store i64 %r806, ptr %t807
  store i64 117, ptr %t808
  %r809 = load i64, ptr %t808
  %r810 = call i64 @rt_err(i64 %r809)
  store i64 %r810, ptr %t811
  store i64 116, ptr %t812
  %r813 = load i64, ptr %t812
  %r814 = call i64 @rt_err(i64 %r813)
  store i64 %r814, ptr %t815
  store i64 32, ptr %t816
  %r817 = load i64, ptr %t816
  %r818 = call i64 @rt_err(i64 %r817)
  store i64 %r818, ptr %t819
  store i64 111, ptr %t820
  %r821 = load i64, ptr %t820
  %r822 = call i64 @rt_err(i64 %r821)
  store i64 %r822, ptr %t823
  store i64 102, ptr %t824
  %r825 = load i64, ptr %t824
  %r826 = call i64 @rt_err(i64 %r825)
  store i64 %r826, ptr %t827
  store i64 32, ptr %t828
  %r829 = load i64, ptr %t828
  %r830 = call i64 @rt_err(i64 %r829)
  store i64 %r830, ptr %t831
  store i64 98, ptr %t832
  %r833 = load i64, ptr %t832
  %r834 = call i64 @rt_err(i64 %r833)
  store i64 %r834, ptr %t835
  store i64 111, ptr %t836
  %r837 = load i64, ptr %t836
  %r838 = call i64 @rt_err(i64 %r837)
  store i64 %r838, ptr %t839
  store i64 117, ptr %t840
  %r841 = load i64, ptr %t840
  %r842 = call i64 @rt_err(i64 %r841)
  store i64 %r842, ptr %t843
  store i64 110, ptr %t844
  %r845 = load i64, ptr %t844
  %r846 = call i64 @rt_err(i64 %r845)
  store i64 %r846, ptr %t847
  store i64 100, ptr %t848
  %r849 = load i64, ptr %t848
  %r850 = call i64 @rt_err(i64 %r849)
  store i64 %r850, ptr %t851
  store i64 115, ptr %t852
  %r853 = load i64, ptr %t852
  %r854 = call i64 @rt_err(i64 %r853)
  store i64 %r854, ptr %t855
  store i64 58, ptr %t856
  %r857 = load i64, ptr %t856
  %r858 = call i64 @rt_err(i64 %r857)
  store i64 %r858, ptr %t859
  store i64 32, ptr %t860
  %r861 = load i64, ptr %t860
  %r862 = call i64 @rt_err(i64 %r861)
  store i64 %r862, ptr %t863
  store i64 116, ptr %t864
  %r865 = load i64, ptr %t864
  %r866 = call i64 @rt_err(i64 %r865)
  store i64 %r866, ptr %t867
  store i64 104, ptr %t868
  %r869 = load i64, ptr %t868
  %r870 = call i64 @rt_err(i64 %r869)
  store i64 %r870, ptr %t871
  store i64 101, ptr %t872
  %r873 = load i64, ptr %t872
  %r874 = call i64 @rt_err(i64 %r873)
  store i64 %r874, ptr %t875
  store i64 32, ptr %t876
  %r877 = load i64, ptr %t876
  %r878 = call i64 @rt_err(i64 %r877)
  store i64 %r878, ptr %t879
  store i64 108, ptr %t880
  %r881 = load i64, ptr %t880
  %r882 = call i64 @rt_err(i64 %r881)
  store i64 %r882, ptr %t883
  store i64 101, ptr %t884
  %r885 = load i64, ptr %t884
  %r886 = call i64 @rt_err(i64 %r885)
  store i64 %r886, ptr %t887
  store i64 110, ptr %t888
  %r889 = load i64, ptr %t888
  %r890 = call i64 @rt_err(i64 %r889)
  store i64 %r890, ptr %t891
  store i64 103, ptr %t892
  %r893 = load i64, ptr %t892
  %r894 = call i64 @rt_err(i64 %r893)
  store i64 %r894, ptr %t895
  store i64 116, ptr %t896
  %r897 = load i64, ptr %t896
  %r898 = call i64 @rt_err(i64 %r897)
  store i64 %r898, ptr %t899
  store i64 104, ptr %t900
  %r901 = load i64, ptr %t900
  %r902 = call i64 @rt_err(i64 %r901)
  store i64 %r902, ptr %t903
  store i64 32, ptr %t904
  %r905 = load i64, ptr %t904
  %r906 = call i64 @rt_err(i64 %r905)
  store i64 %r906, ptr %t907
  store i64 105, ptr %t908
  %r909 = load i64, ptr %t908
  %r910 = call i64 @rt_err(i64 %r909)
  store i64 %r910, ptr %t911
  store i64 115, ptr %t912
  %r913 = load i64, ptr %t912
  %r914 = call i64 @rt_err(i64 %r913)
  store i64 %r914, ptr %t915
  store i64 32, ptr %t916
  %r917 = load i64, ptr %t916
  %r918 = call i64 @rt_err(i64 %r917)
  store i64 %r918, ptr %t919
  ret i64 0
}
define i64 @rt_m_vec_index() {
entry:
  %t920 = alloca i64
  %t923 = alloca i64
  %t924 = alloca i64
  %t927 = alloca i64
  %t928 = alloca i64
  %t931 = alloca i64
  %t932 = alloca i64
  %t935 = alloca i64
  %t936 = alloca i64
  %t939 = alloca i64
  %t940 = alloca i64
  %t943 = alloca i64
  %t944 = alloca i64
  %t947 = alloca i64
  %t948 = alloca i64
  %t951 = alloca i64
  %t952 = alloca i64
  %t955 = alloca i64
  %t956 = alloca i64
  %t959 = alloca i64
  %t960 = alloca i64
  %t963 = alloca i64
  %t964 = alloca i64
  %t967 = alloca i64
  %t968 = alloca i64
  %t971 = alloca i64
  %t972 = alloca i64
  %t975 = alloca i64
  %t976 = alloca i64
  %t979 = alloca i64
  %t980 = alloca i64
  %t983 = alloca i64
  %t984 = alloca i64
  %t987 = alloca i64
  %t988 = alloca i64
  %t991 = alloca i64
  %t992 = alloca i64
  %t995 = alloca i64
  %t996 = alloca i64
  %t999 = alloca i64
  %t1000 = alloca i64
  %t1003 = alloca i64
  %t1004 = alloca i64
  %t1007 = alloca i64
  store i64 118, ptr %t920
  %r921 = load i64, ptr %t920
  %r922 = call i64 @rt_err(i64 %r921)
  store i64 %r922, ptr %t923
  store i64 101, ptr %t924
  %r925 = load i64, ptr %t924
  %r926 = call i64 @rt_err(i64 %r925)
  store i64 %r926, ptr %t927
  store i64 99, ptr %t928
  %r929 = load i64, ptr %t928
  %r930 = call i64 @rt_err(i64 %r929)
  store i64 %r930, ptr %t931
  store i64 32, ptr %t932
  %r933 = load i64, ptr %t932
  %r934 = call i64 @rt_err(i64 %r933)
  store i64 %r934, ptr %t935
  store i64 105, ptr %t936
  %r937 = load i64, ptr %t936
  %r938 = call i64 @rt_err(i64 %r937)
  store i64 %r938, ptr %t939
  store i64 110, ptr %t940
  %r941 = load i64, ptr %t940
  %r942 = call i64 @rt_err(i64 %r941)
  store i64 %r942, ptr %t943
  store i64 100, ptr %t944
  %r945 = load i64, ptr %t944
  %r946 = call i64 @rt_err(i64 %r945)
  store i64 %r946, ptr %t947
  store i64 101, ptr %t948
  %r949 = load i64, ptr %t948
  %r950 = call i64 @rt_err(i64 %r949)
  store i64 %r950, ptr %t951
  store i64 120, ptr %t952
  %r953 = load i64, ptr %t952
  %r954 = call i64 @rt_err(i64 %r953)
  store i64 %r954, ptr %t955
  store i64 32, ptr %t956
  %r957 = load i64, ptr %t956
  %r958 = call i64 @rt_err(i64 %r957)
  store i64 %r958, ptr %t959
  store i64 111, ptr %t960
  %r961 = load i64, ptr %t960
  %r962 = call i64 @rt_err(i64 %r961)
  store i64 %r962, ptr %t963
  store i64 117, ptr %t964
  %r965 = load i64, ptr %t964
  %r966 = call i64 @rt_err(i64 %r965)
  store i64 %r966, ptr %t967
  store i64 116, ptr %t968
  %r969 = load i64, ptr %t968
  %r970 = call i64 @rt_err(i64 %r969)
  store i64 %r970, ptr %t971
  store i64 32, ptr %t972
  %r973 = load i64, ptr %t972
  %r974 = call i64 @rt_err(i64 %r973)
  store i64 %r974, ptr %t975
  store i64 111, ptr %t976
  %r977 = load i64, ptr %t976
  %r978 = call i64 @rt_err(i64 %r977)
  store i64 %r978, ptr %t979
  store i64 102, ptr %t980
  %r981 = load i64, ptr %t980
  %r982 = call i64 @rt_err(i64 %r981)
  store i64 %r982, ptr %t983
  store i64 32, ptr %t984
  %r985 = load i64, ptr %t984
  %r986 = call i64 @rt_err(i64 %r985)
  store i64 %r986, ptr %t987
  store i64 114, ptr %t988
  %r989 = load i64, ptr %t988
  %r990 = call i64 @rt_err(i64 %r989)
  store i64 %r990, ptr %t991
  store i64 97, ptr %t992
  %r993 = load i64, ptr %t992
  %r994 = call i64 @rt_err(i64 %r993)
  store i64 %r994, ptr %t995
  store i64 110, ptr %t996
  %r997 = load i64, ptr %t996
  %r998 = call i64 @rt_err(i64 %r997)
  store i64 %r998, ptr %t999
  store i64 103, ptr %t1000
  %r1001 = load i64, ptr %t1000
  %r1002 = call i64 @rt_err(i64 %r1001)
  store i64 %r1002, ptr %t1003
  store i64 101, ptr %t1004
  %r1005 = load i64, ptr %t1004
  %r1006 = call i64 @rt_err(i64 %r1005)
  store i64 %r1006, ptr %t1007
  ret i64 0
}
define i64 @rt_m_pop() {
entry:
  %t1008 = alloca i64
  %t1011 = alloca i64
  %t1012 = alloca i64
  %t1015 = alloca i64
  %t1016 = alloca i64
  %t1019 = alloca i64
  %t1020 = alloca i64
  %t1023 = alloca i64
  %t1024 = alloca i64
  %t1027 = alloca i64
  %t1028 = alloca i64
  %t1031 = alloca i64
  %t1032 = alloca i64
  %t1035 = alloca i64
  %t1036 = alloca i64
  %t1039 = alloca i64
  %t1040 = alloca i64
  %t1043 = alloca i64
  %t1044 = alloca i64
  %t1047 = alloca i64
  %t1048 = alloca i64
  %t1051 = alloca i64
  %t1052 = alloca i64
  %t1055 = alloca i64
  %t1056 = alloca i64
  %t1059 = alloca i64
  %t1060 = alloca i64
  %t1063 = alloca i64
  %t1064 = alloca i64
  %t1067 = alloca i64
  %t1068 = alloca i64
  %t1071 = alloca i64
  %t1072 = alloca i64
  %t1075 = alloca i64
  %t1076 = alloca i64
  %t1079 = alloca i64
  %t1080 = alloca i64
  %t1083 = alloca i64
  %t1084 = alloca i64
  %t1087 = alloca i64
  %t1088 = alloca i64
  %t1091 = alloca i64
  store i64 112, ptr %t1008
  %r1009 = load i64, ptr %t1008
  %r1010 = call i64 @rt_err(i64 %r1009)
  store i64 %r1010, ptr %t1011
  store i64 111, ptr %t1012
  %r1013 = load i64, ptr %t1012
  %r1014 = call i64 @rt_err(i64 %r1013)
  store i64 %r1014, ptr %t1015
  store i64 112, ptr %t1016
  %r1017 = load i64, ptr %t1016
  %r1018 = call i64 @rt_err(i64 %r1017)
  store i64 %r1018, ptr %t1019
  store i64 32, ptr %t1020
  %r1021 = load i64, ptr %t1020
  %r1022 = call i64 @rt_err(i64 %r1021)
  store i64 %r1022, ptr %t1023
  store i64 102, ptr %t1024
  %r1025 = load i64, ptr %t1024
  %r1026 = call i64 @rt_err(i64 %r1025)
  store i64 %r1026, ptr %t1027
  store i64 114, ptr %t1028
  %r1029 = load i64, ptr %t1028
  %r1030 = call i64 @rt_err(i64 %r1029)
  store i64 %r1030, ptr %t1031
  store i64 111, ptr %t1032
  %r1033 = load i64, ptr %t1032
  %r1034 = call i64 @rt_err(i64 %r1033)
  store i64 %r1034, ptr %t1035
  store i64 109, ptr %t1036
  %r1037 = load i64, ptr %t1036
  %r1038 = call i64 @rt_err(i64 %r1037)
  store i64 %r1038, ptr %t1039
  store i64 32, ptr %t1040
  %r1041 = load i64, ptr %t1040
  %r1042 = call i64 @rt_err(i64 %r1041)
  store i64 %r1042, ptr %t1043
  store i64 101, ptr %t1044
  %r1045 = load i64, ptr %t1044
  %r1046 = call i64 @rt_err(i64 %r1045)
  store i64 %r1046, ptr %t1047
  store i64 109, ptr %t1048
  %r1049 = load i64, ptr %t1048
  %r1050 = call i64 @rt_err(i64 %r1049)
  store i64 %r1050, ptr %t1051
  store i64 112, ptr %t1052
  %r1053 = load i64, ptr %t1052
  %r1054 = call i64 @rt_err(i64 %r1053)
  store i64 %r1054, ptr %t1055
  store i64 116, ptr %t1056
  %r1057 = load i64, ptr %t1056
  %r1058 = call i64 @rt_err(i64 %r1057)
  store i64 %r1058, ptr %t1059
  store i64 121, ptr %t1060
  %r1061 = load i64, ptr %t1060
  %r1062 = call i64 @rt_err(i64 %r1061)
  store i64 %r1062, ptr %t1063
  store i64 32, ptr %t1064
  %r1065 = load i64, ptr %t1064
  %r1066 = call i64 @rt_err(i64 %r1065)
  store i64 %r1066, ptr %t1067
  store i64 118, ptr %t1068
  %r1069 = load i64, ptr %t1068
  %r1070 = call i64 @rt_err(i64 %r1069)
  store i64 %r1070, ptr %t1071
  store i64 101, ptr %t1072
  %r1073 = load i64, ptr %t1072
  %r1074 = call i64 @rt_err(i64 %r1073)
  store i64 %r1074, ptr %t1075
  store i64 99, ptr %t1076
  %r1077 = load i64, ptr %t1076
  %r1078 = call i64 @rt_err(i64 %r1077)
  store i64 %r1078, ptr %t1079
  store i64 116, ptr %t1080
  %r1081 = load i64, ptr %t1080
  %r1082 = call i64 @rt_err(i64 %r1081)
  store i64 %r1082, ptr %t1083
  store i64 111, ptr %t1084
  %r1085 = load i64, ptr %t1084
  %r1086 = call i64 @rt_err(i64 %r1085)
  store i64 %r1086, ptr %t1087
  store i64 114, ptr %t1088
  %r1089 = load i64, ptr %t1088
  %r1090 = call i64 @rt_err(i64 %r1089)
  store i64 %r1090, ptr %t1091
  ret i64 0
}
define i64 @rt_m_slice() {
entry:
  %t1092 = alloca i64
  %t1095 = alloca i64
  %t1096 = alloca i64
  %t1099 = alloca i64
  %t1100 = alloca i64
  %t1103 = alloca i64
  %t1104 = alloca i64
  %t1107 = alloca i64
  %t1108 = alloca i64
  %t1111 = alloca i64
  %t1112 = alloca i64
  %t1115 = alloca i64
  %t1116 = alloca i64
  %t1119 = alloca i64
  %t1120 = alloca i64
  %t1123 = alloca i64
  %t1124 = alloca i64
  %t1127 = alloca i64
  %t1128 = alloca i64
  %t1131 = alloca i64
  %t1132 = alloca i64
  %t1135 = alloca i64
  %t1136 = alloca i64
  %t1139 = alloca i64
  %t1140 = alloca i64
  %t1143 = alloca i64
  %t1144 = alloca i64
  %t1147 = alloca i64
  %t1148 = alloca i64
  %t1151 = alloca i64
  %t1152 = alloca i64
  %t1155 = alloca i64
  %t1156 = alloca i64
  %t1159 = alloca i64
  %t1160 = alloca i64
  %t1163 = alloca i64
  store i64 115, ptr %t1092
  %r1093 = load i64, ptr %t1092
  %r1094 = call i64 @rt_err(i64 %r1093)
  store i64 %r1094, ptr %t1095
  store i64 108, ptr %t1096
  %r1097 = load i64, ptr %t1096
  %r1098 = call i64 @rt_err(i64 %r1097)
  store i64 %r1098, ptr %t1099
  store i64 105, ptr %t1100
  %r1101 = load i64, ptr %t1100
  %r1102 = call i64 @rt_err(i64 %r1101)
  store i64 %r1102, ptr %t1103
  store i64 99, ptr %t1104
  %r1105 = load i64, ptr %t1104
  %r1106 = call i64 @rt_err(i64 %r1105)
  store i64 %r1106, ptr %t1107
  store i64 101, ptr %t1108
  %r1109 = load i64, ptr %t1108
  %r1110 = call i64 @rt_err(i64 %r1109)
  store i64 %r1110, ptr %t1111
  store i64 32, ptr %t1112
  %r1113 = load i64, ptr %t1112
  %r1114 = call i64 @rt_err(i64 %r1113)
  store i64 %r1114, ptr %t1115
  store i64 111, ptr %t1116
  %r1117 = load i64, ptr %t1116
  %r1118 = call i64 @rt_err(i64 %r1117)
  store i64 %r1118, ptr %t1119
  store i64 117, ptr %t1120
  %r1121 = load i64, ptr %t1120
  %r1122 = call i64 @rt_err(i64 %r1121)
  store i64 %r1122, ptr %t1123
  store i64 116, ptr %t1124
  %r1125 = load i64, ptr %t1124
  %r1126 = call i64 @rt_err(i64 %r1125)
  store i64 %r1126, ptr %t1127
  store i64 32, ptr %t1128
  %r1129 = load i64, ptr %t1128
  %r1130 = call i64 @rt_err(i64 %r1129)
  store i64 %r1130, ptr %t1131
  store i64 111, ptr %t1132
  %r1133 = load i64, ptr %t1132
  %r1134 = call i64 @rt_err(i64 %r1133)
  store i64 %r1134, ptr %t1135
  store i64 102, ptr %t1136
  %r1137 = load i64, ptr %t1136
  %r1138 = call i64 @rt_err(i64 %r1137)
  store i64 %r1138, ptr %t1139
  store i64 32, ptr %t1140
  %r1141 = load i64, ptr %t1140
  %r1142 = call i64 @rt_err(i64 %r1141)
  store i64 %r1142, ptr %t1143
  store i64 114, ptr %t1144
  %r1145 = load i64, ptr %t1144
  %r1146 = call i64 @rt_err(i64 %r1145)
  store i64 %r1146, ptr %t1147
  store i64 97, ptr %t1148
  %r1149 = load i64, ptr %t1148
  %r1150 = call i64 @rt_err(i64 %r1149)
  store i64 %r1150, ptr %t1151
  store i64 110, ptr %t1152
  %r1153 = load i64, ptr %t1152
  %r1154 = call i64 @rt_err(i64 %r1153)
  store i64 %r1154, ptr %t1155
  store i64 103, ptr %t1156
  %r1157 = load i64, ptr %t1156
  %r1158 = call i64 @rt_err(i64 %r1157)
  store i64 %r1158, ptr %t1159
  store i64 101, ptr %t1160
  %r1161 = load i64, ptr %t1160
  %r1162 = call i64 @rt_err(i64 %r1161)
  store i64 %r1162, ptr %t1163
  ret i64 0
}
define i64 @rt_m_utf8() {
entry:
  %t1164 = alloca i64
  %t1167 = alloca i64
  %t1168 = alloca i64
  %t1171 = alloca i64
  %t1172 = alloca i64
  %t1175 = alloca i64
  %t1176 = alloca i64
  %t1179 = alloca i64
  %t1180 = alloca i64
  %t1183 = alloca i64
  %t1184 = alloca i64
  %t1187 = alloca i64
  %t1188 = alloca i64
  %t1191 = alloca i64
  %t1192 = alloca i64
  %t1195 = alloca i64
  %t1196 = alloca i64
  %t1199 = alloca i64
  %t1200 = alloca i64
  %t1203 = alloca i64
  %t1204 = alloca i64
  %t1207 = alloca i64
  %t1208 = alloca i64
  %t1211 = alloca i64
  %t1212 = alloca i64
  %t1215 = alloca i64
  %t1216 = alloca i64
  %t1219 = alloca i64
  %t1220 = alloca i64
  %t1223 = alloca i64
  %t1224 = alloca i64
  %t1227 = alloca i64
  %t1228 = alloca i64
  %t1231 = alloca i64
  %t1232 = alloca i64
  %t1235 = alloca i64
  %t1236 = alloca i64
  %t1239 = alloca i64
  %t1240 = alloca i64
  %t1243 = alloca i64
  %t1244 = alloca i64
  %t1247 = alloca i64
  %t1248 = alloca i64
  %t1251 = alloca i64
  store i64 105, ptr %t1164
  %r1165 = load i64, ptr %t1164
  %r1166 = call i64 @rt_err(i64 %r1165)
  store i64 %r1166, ptr %t1167
  store i64 110, ptr %t1168
  %r1169 = load i64, ptr %t1168
  %r1170 = call i64 @rt_err(i64 %r1169)
  store i64 %r1170, ptr %t1171
  store i64 118, ptr %t1172
  %r1173 = load i64, ptr %t1172
  %r1174 = call i64 @rt_err(i64 %r1173)
  store i64 %r1174, ptr %t1175
  store i64 97, ptr %t1176
  %r1177 = load i64, ptr %t1176
  %r1178 = call i64 @rt_err(i64 %r1177)
  store i64 %r1178, ptr %t1179
  store i64 108, ptr %t1180
  %r1181 = load i64, ptr %t1180
  %r1182 = call i64 @rt_err(i64 %r1181)
  store i64 %r1182, ptr %t1183
  store i64 105, ptr %t1184
  %r1185 = load i64, ptr %t1184
  %r1186 = call i64 @rt_err(i64 %r1185)
  store i64 %r1186, ptr %t1187
  store i64 100, ptr %t1188
  %r1189 = load i64, ptr %t1188
  %r1190 = call i64 @rt_err(i64 %r1189)
  store i64 %r1190, ptr %t1191
  store i64 32, ptr %t1192
  %r1193 = load i64, ptr %t1192
  %r1194 = call i64 @rt_err(i64 %r1193)
  store i64 %r1194, ptr %t1195
  store i64 85, ptr %t1196
  %r1197 = load i64, ptr %t1196
  %r1198 = call i64 @rt_err(i64 %r1197)
  store i64 %r1198, ptr %t1199
  store i64 84, ptr %t1200
  %r1201 = load i64, ptr %t1200
  %r1202 = call i64 @rt_err(i64 %r1201)
  store i64 %r1202, ptr %t1203
  store i64 70, ptr %t1204
  %r1205 = load i64, ptr %t1204
  %r1206 = call i64 @rt_err(i64 %r1205)
  store i64 %r1206, ptr %t1207
  store i64 45, ptr %t1208
  %r1209 = load i64, ptr %t1208
  %r1210 = call i64 @rt_err(i64 %r1209)
  store i64 %r1210, ptr %t1211
  store i64 56, ptr %t1212
  %r1213 = load i64, ptr %t1212
  %r1214 = call i64 @rt_err(i64 %r1213)
  store i64 %r1214, ptr %t1215
  store i64 32, ptr %t1216
  %r1217 = load i64, ptr %t1216
  %r1218 = call i64 @rt_err(i64 %r1217)
  store i64 %r1218, ptr %t1219
  store i64 98, ptr %t1220
  %r1221 = load i64, ptr %t1220
  %r1222 = call i64 @rt_err(i64 %r1221)
  store i64 %r1222, ptr %t1223
  store i64 111, ptr %t1224
  %r1225 = load i64, ptr %t1224
  %r1226 = call i64 @rt_err(i64 %r1225)
  store i64 %r1226, ptr %t1227
  store i64 117, ptr %t1228
  %r1229 = load i64, ptr %t1228
  %r1230 = call i64 @rt_err(i64 %r1229)
  store i64 %r1230, ptr %t1231
  store i64 110, ptr %t1232
  %r1233 = load i64, ptr %t1232
  %r1234 = call i64 @rt_err(i64 %r1233)
  store i64 %r1234, ptr %t1235
  store i64 100, ptr %t1236
  %r1237 = load i64, ptr %t1236
  %r1238 = call i64 @rt_err(i64 %r1237)
  store i64 %r1238, ptr %t1239
  store i64 97, ptr %t1240
  %r1241 = load i64, ptr %t1240
  %r1242 = call i64 @rt_err(i64 %r1241)
  store i64 %r1242, ptr %t1243
  store i64 114, ptr %t1244
  %r1245 = load i64, ptr %t1244
  %r1246 = call i64 @rt_err(i64 %r1245)
  store i64 %r1246, ptr %t1247
  store i64 121, ptr %t1248
  %r1249 = load i64, ptr %t1248
  %r1250 = call i64 @rt_err(i64 %r1249)
  store i64 %r1250, ptr %t1251
  ret i64 0
}
define i64 @rt_m_prefix() {
entry:
  %t1252 = alloca i64
  %t1255 = alloca i64
  %t1256 = alloca i64
  %t1259 = alloca i64
  %t1260 = alloca i64
  %t1263 = alloca i64
  %t1264 = alloca i64
  %t1267 = alloca i64
  %t1268 = alloca i64
  %t1271 = alloca i64
  %t1272 = alloca i64
  %t1275 = alloca i64
  %t1276 = alloca i64
  %t1279 = alloca i64
  %t1280 = alloca i64
  %t1283 = alloca i64
  %t1284 = alloca i64
  %t1287 = alloca i64
  %t1288 = alloca i64
  %t1291 = alloca i64
  %t1292 = alloca i64
  %t1295 = alloca i64
  %t1296 = alloca i64
  %t1299 = alloca i64
  %t1300 = alloca i64
  %t1303 = alloca i64
  %t1304 = alloca i64
  %t1307 = alloca i64
  store i64 116, ptr %t1252
  %r1253 = load i64, ptr %t1252
  %r1254 = call i64 @rt_err(i64 %r1253)
  store i64 %r1254, ptr %t1255
  store i64 114, ptr %t1256
  %r1257 = load i64, ptr %t1256
  %r1258 = call i64 @rt_err(i64 %r1257)
  store i64 %r1258, ptr %t1259
  store i64 97, ptr %t1260
  %r1261 = load i64, ptr %t1260
  %r1262 = call i64 @rt_err(i64 %r1261)
  store i64 %r1262, ptr %t1263
  store i64 105, ptr %t1264
  %r1265 = load i64, ptr %t1264
  %r1266 = call i64 @rt_err(i64 %r1265)
  store i64 %r1266, ptr %t1267
  store i64 110, ptr %t1268
  %r1269 = load i64, ptr %t1268
  %r1270 = call i64 @rt_err(i64 %r1269)
  store i64 %r1270, ptr %t1271
  store i64 58, ptr %t1272
  %r1273 = load i64, ptr %t1272
  %r1274 = call i64 @rt_err(i64 %r1273)
  store i64 %r1274, ptr %t1275
  store i64 32, ptr %t1276
  %r1277 = load i64, ptr %t1276
  %r1278 = call i64 @rt_err(i64 %r1277)
  store i64 %r1278, ptr %t1279
  store i64 112, ptr %t1280
  %r1281 = load i64, ptr %t1280
  %r1282 = call i64 @rt_err(i64 %r1281)
  store i64 %r1282, ptr %t1283
  store i64 97, ptr %t1284
  %r1285 = load i64, ptr %t1284
  %r1286 = call i64 @rt_err(i64 %r1285)
  store i64 %r1286, ptr %t1287
  store i64 110, ptr %t1288
  %r1289 = load i64, ptr %t1288
  %r1290 = call i64 @rt_err(i64 %r1289)
  store i64 %r1290, ptr %t1291
  store i64 105, ptr %t1292
  %r1293 = load i64, ptr %t1292
  %r1294 = call i64 @rt_err(i64 %r1293)
  store i64 %r1294, ptr %t1295
  store i64 99, ptr %t1296
  %r1297 = load i64, ptr %t1296
  %r1298 = call i64 @rt_err(i64 %r1297)
  store i64 %r1298, ptr %t1299
  store i64 58, ptr %t1300
  %r1301 = load i64, ptr %t1300
  %r1302 = call i64 @rt_err(i64 %r1301)
  store i64 %r1302, ptr %t1303
  store i64 32, ptr %t1304
  %r1305 = load i64, ptr %t1304
  %r1306 = call i64 @rt_err(i64 %r1305)
  store i64 %r1306, ptr %t1307
  ret i64 0
}
define i64 @rt_m_stats_a() {
entry:
  %t1308 = alloca i64
  %t1311 = alloca i64
  %t1312 = alloca i64
  %t1315 = alloca i64
  %t1316 = alloca i64
  %t1319 = alloca i64
  %t1320 = alloca i64
  %t1323 = alloca i64
  %t1324 = alloca i64
  %t1327 = alloca i64
  %t1328 = alloca i64
  %t1331 = alloca i64
  %t1332 = alloca i64
  %t1335 = alloca i64
  %t1336 = alloca i64
  %t1339 = alloca i64
  %t1340 = alloca i64
  %t1343 = alloca i64
  %t1344 = alloca i64
  %t1347 = alloca i64
  %t1348 = alloca i64
  %t1351 = alloca i64
  %t1352 = alloca i64
  %t1355 = alloca i64
  %t1356 = alloca i64
  %t1359 = alloca i64
  %t1360 = alloca i64
  %t1363 = alloca i64
  %t1364 = alloca i64
  %t1367 = alloca i64
  %t1368 = alloca i64
  %t1371 = alloca i64
  %t1372 = alloca i64
  %t1375 = alloca i64
  %t1376 = alloca i64
  %t1379 = alloca i64
  %t1380 = alloca i64
  %t1383 = alloca i64
  %t1384 = alloca i64
  %t1387 = alloca i64
  %t1388 = alloca i64
  %t1391 = alloca i64
  %t1392 = alloca i64
  %t1395 = alloca i64
  %t1396 = alloca i64
  %t1399 = alloca i64
  %t1400 = alloca i64
  %t1403 = alloca i64
  %t1404 = alloca i64
  %t1407 = alloca i64
  %t1408 = alloca i64
  %t1411 = alloca i64
  store i64 116, ptr %t1308
  %r1309 = load i64, ptr %t1308
  %r1310 = call i64 @rt_err(i64 %r1309)
  store i64 %r1310, ptr %t1311
  store i64 114, ptr %t1312
  %r1313 = load i64, ptr %t1312
  %r1314 = call i64 @rt_err(i64 %r1313)
  store i64 %r1314, ptr %t1315
  store i64 97, ptr %t1316
  %r1317 = load i64, ptr %t1316
  %r1318 = call i64 @rt_err(i64 %r1317)
  store i64 %r1318, ptr %t1319
  store i64 105, ptr %t1320
  %r1321 = load i64, ptr %t1320
  %r1322 = call i64 @rt_err(i64 %r1321)
  store i64 %r1322, ptr %t1323
  store i64 110, ptr %t1324
  %r1325 = load i64, ptr %t1324
  %r1326 = call i64 @rt_err(i64 %r1325)
  store i64 %r1326, ptr %t1327
  store i64 45, ptr %t1328
  %r1329 = load i64, ptr %t1328
  %r1330 = call i64 @rt_err(i64 %r1329)
  store i64 %r1330, ptr %t1331
  store i64 115, ptr %t1332
  %r1333 = load i64, ptr %t1332
  %r1334 = call i64 @rt_err(i64 %r1333)
  store i64 %r1334, ptr %t1335
  store i64 116, ptr %t1336
  %r1337 = load i64, ptr %t1336
  %r1338 = call i64 @rt_err(i64 %r1337)
  store i64 %r1338, ptr %t1339
  store i64 97, ptr %t1340
  %r1341 = load i64, ptr %t1340
  %r1342 = call i64 @rt_err(i64 %r1341)
  store i64 %r1342, ptr %t1343
  store i64 116, ptr %t1344
  %r1345 = load i64, ptr %t1344
  %r1346 = call i64 @rt_err(i64 %r1345)
  store i64 %r1346, ptr %t1347
  store i64 115, ptr %t1348
  %r1349 = load i64, ptr %t1348
  %r1350 = call i64 @rt_err(i64 %r1349)
  store i64 %r1350, ptr %t1351
  store i64 58, ptr %t1352
  %r1353 = load i64, ptr %t1352
  %r1354 = call i64 @rt_err(i64 %r1353)
  store i64 %r1354, ptr %t1355
  store i64 32, ptr %t1356
  %r1357 = load i64, ptr %t1356
  %r1358 = call i64 @rt_err(i64 %r1357)
  store i64 %r1358, ptr %t1359
  store i64 108, ptr %t1360
  %r1361 = load i64, ptr %t1360
  %r1362 = call i64 @rt_err(i64 %r1361)
  store i64 %r1362, ptr %t1363
  store i64 105, ptr %t1364
  %r1365 = load i64, ptr %t1364
  %r1366 = call i64 @rt_err(i64 %r1365)
  store i64 %r1366, ptr %t1367
  store i64 118, ptr %t1368
  %r1369 = load i64, ptr %t1368
  %r1370 = call i64 @rt_err(i64 %r1369)
  store i64 %r1370, ptr %t1371
  store i64 101, ptr %t1372
  %r1373 = load i64, ptr %t1372
  %r1374 = call i64 @rt_err(i64 %r1373)
  store i64 %r1374, ptr %t1375
  store i64 32, ptr %t1376
  %r1377 = load i64, ptr %t1376
  %r1378 = call i64 @rt_err(i64 %r1377)
  store i64 %r1378, ptr %t1379
  store i64 115, ptr %t1380
  %r1381 = load i64, ptr %t1380
  %r1382 = call i64 @rt_err(i64 %r1381)
  store i64 %r1382, ptr %t1383
  store i64 116, ptr %t1384
  %r1385 = load i64, ptr %t1384
  %r1386 = call i64 @rt_err(i64 %r1385)
  store i64 %r1386, ptr %t1387
  store i64 114, ptr %t1388
  %r1389 = load i64, ptr %t1388
  %r1390 = call i64 @rt_err(i64 %r1389)
  store i64 %r1390, ptr %t1391
  store i64 105, ptr %t1392
  %r1393 = load i64, ptr %t1392
  %r1394 = call i64 @rt_err(i64 %r1393)
  store i64 %r1394, ptr %t1395
  store i64 110, ptr %t1396
  %r1397 = load i64, ptr %t1396
  %r1398 = call i64 @rt_err(i64 %r1397)
  store i64 %r1398, ptr %t1399
  store i64 103, ptr %t1400
  %r1401 = load i64, ptr %t1400
  %r1402 = call i64 @rt_err(i64 %r1401)
  store i64 %r1402, ptr %t1403
  store i64 115, ptr %t1404
  %r1405 = load i64, ptr %t1404
  %r1406 = call i64 @rt_err(i64 %r1405)
  store i64 %r1406, ptr %t1407
  store i64 61, ptr %t1408
  %r1409 = load i64, ptr %t1408
  %r1410 = call i64 @rt_err(i64 %r1409)
  store i64 %r1410, ptr %t1411
  ret i64 0
}
define i64 @rt_m_stats_b() {
entry:
  %t1412 = alloca i64
  %t1415 = alloca i64
  %t1416 = alloca i64
  %t1419 = alloca i64
  %t1420 = alloca i64
  %t1423 = alloca i64
  %t1424 = alloca i64
  %t1427 = alloca i64
  %t1428 = alloca i64
  %t1431 = alloca i64
  %t1432 = alloca i64
  %t1435 = alloca i64
  store i64 32, ptr %t1412
  %r1413 = load i64, ptr %t1412
  %r1414 = call i64 @rt_err(i64 %r1413)
  store i64 %r1414, ptr %t1415
  store i64 118, ptr %t1416
  %r1417 = load i64, ptr %t1416
  %r1418 = call i64 @rt_err(i64 %r1417)
  store i64 %r1418, ptr %t1419
  store i64 101, ptr %t1420
  %r1421 = load i64, ptr %t1420
  %r1422 = call i64 @rt_err(i64 %r1421)
  store i64 %r1422, ptr %t1423
  store i64 99, ptr %t1424
  %r1425 = load i64, ptr %t1424
  %r1426 = call i64 @rt_err(i64 %r1425)
  store i64 %r1426, ptr %t1427
  store i64 115, ptr %t1428
  %r1429 = load i64, ptr %t1428
  %r1430 = call i64 @rt_err(i64 %r1429)
  store i64 %r1430, ptr %t1431
  store i64 61, ptr %t1432
  %r1433 = load i64, ptr %t1432
  %r1434 = call i64 @rt_err(i64 %r1433)
  store i64 %r1434, ptr %t1435
  ret i64 0
}
define i64 @rt_m_stats_c() {
entry:
  %t1436 = alloca i64
  %t1439 = alloca i64
  %t1440 = alloca i64
  %t1443 = alloca i64
  %t1444 = alloca i64
  %t1447 = alloca i64
  %t1448 = alloca i64
  %t1451 = alloca i64
  %t1452 = alloca i64
  %t1455 = alloca i64
  %t1456 = alloca i64
  %t1459 = alloca i64
  %t1460 = alloca i64
  %t1463 = alloca i64
  store i64 32, ptr %t1436
  %r1437 = load i64, ptr %t1436
  %r1438 = call i64 @rt_err(i64 %r1437)
  store i64 %r1438, ptr %t1439
  store i64 98, ptr %t1440
  %r1441 = load i64, ptr %t1440
  %r1442 = call i64 @rt_err(i64 %r1441)
  store i64 %r1442, ptr %t1443
  store i64 111, ptr %t1444
  %r1445 = load i64, ptr %t1444
  %r1446 = call i64 @rt_err(i64 %r1445)
  store i64 %r1446, ptr %t1447
  store i64 120, ptr %t1448
  %r1449 = load i64, ptr %t1448
  %r1450 = call i64 @rt_err(i64 %r1449)
  store i64 %r1450, ptr %t1451
  store i64 101, ptr %t1452
  %r1453 = load i64, ptr %t1452
  %r1454 = call i64 @rt_err(i64 %r1453)
  store i64 %r1454, ptr %t1455
  store i64 115, ptr %t1456
  %r1457 = load i64, ptr %t1456
  %r1458 = call i64 @rt_err(i64 %r1457)
  store i64 %r1458, ptr %t1459
  store i64 61, ptr %t1460
  %r1461 = load i64, ptr %t1460
  %r1462 = call i64 @rt_err(i64 %r1461)
  store i64 %r1462, ptr %t1463
  ret i64 0
}
define i64 @rt_m_stats_d() {
entry:
  %t1464 = alloca i64
  %t1467 = alloca i64
  %t1468 = alloca i64
  %t1471 = alloca i64
  %t1472 = alloca i64
  %t1475 = alloca i64
  %t1476 = alloca i64
  %t1479 = alloca i64
  %t1480 = alloca i64
  %t1483 = alloca i64
  %t1484 = alloca i64
  %t1487 = alloca i64
  %t1488 = alloca i64
  %t1491 = alloca i64
  %t1492 = alloca i64
  %t1495 = alloca i64
  %t1496 = alloca i64
  %t1499 = alloca i64
  %t1500 = alloca i64
  %t1503 = alloca i64
  %t1504 = alloca i64
  %t1507 = alloca i64
  %t1508 = alloca i64
  %t1511 = alloca i64
  %t1512 = alloca i64
  %t1515 = alloca i64
  %t1516 = alloca i64
  %t1519 = alloca i64
  store i64 32, ptr %t1464
  %r1465 = load i64, ptr %t1464
  %r1466 = call i64 @rt_err(i64 %r1465)
  store i64 %r1466, ptr %t1467
  store i64 104, ptr %t1468
  %r1469 = load i64, ptr %t1468
  %r1470 = call i64 @rt_err(i64 %r1469)
  store i64 %r1470, ptr %t1471
  store i64 105, ptr %t1472
  %r1473 = load i64, ptr %t1472
  %r1474 = call i64 @rt_err(i64 %r1473)
  store i64 %r1474, ptr %t1475
  store i64 103, ptr %t1476
  %r1477 = load i64, ptr %t1476
  %r1478 = call i64 @rt_err(i64 %r1477)
  store i64 %r1478, ptr %t1479
  store i64 104, ptr %t1480
  %r1481 = load i64, ptr %t1480
  %r1482 = call i64 @rt_err(i64 %r1481)
  store i64 %r1482, ptr %t1483
  store i64 32, ptr %t1484
  %r1485 = load i64, ptr %t1484
  %r1486 = call i64 @rt_err(i64 %r1485)
  store i64 %r1486, ptr %t1487
  store i64 115, ptr %t1488
  %r1489 = load i64, ptr %t1488
  %r1490 = call i64 @rt_err(i64 %r1489)
  store i64 %r1490, ptr %t1491
  store i64 116, ptr %t1492
  %r1493 = load i64, ptr %t1492
  %r1494 = call i64 @rt_err(i64 %r1493)
  store i64 %r1494, ptr %t1495
  store i64 114, ptr %t1496
  %r1497 = load i64, ptr %t1496
  %r1498 = call i64 @rt_err(i64 %r1497)
  store i64 %r1498, ptr %t1499
  store i64 105, ptr %t1500
  %r1501 = load i64, ptr %t1500
  %r1502 = call i64 @rt_err(i64 %r1501)
  store i64 %r1502, ptr %t1503
  store i64 110, ptr %t1504
  %r1505 = load i64, ptr %t1504
  %r1506 = call i64 @rt_err(i64 %r1505)
  store i64 %r1506, ptr %t1507
  store i64 103, ptr %t1508
  %r1509 = load i64, ptr %t1508
  %r1510 = call i64 @rt_err(i64 %r1509)
  store i64 %r1510, ptr %t1511
  store i64 115, ptr %t1512
  %r1513 = load i64, ptr %t1512
  %r1514 = call i64 @rt_err(i64 %r1513)
  store i64 %r1514, ptr %t1515
  store i64 61, ptr %t1516
  %r1517 = load i64, ptr %t1516
  %r1518 = call i64 @rt_err(i64 %r1517)
  store i64 %r1518, ptr %t1519
  ret i64 0
}
define i64 @rt_err_cstr(i64 %a49) {
entry:
  %t1520 = alloca i64
  %t1522 = alloca i64
  %t1524 = alloca i64
  %t1528 = alloca i64
  %t1531 = alloca i64
  %t1533 = alloca i64
  %t1535 = alloca i64
  %t1536 = alloca i64
  %t1541 = alloca i64
  %t1544 = alloca i64
  %t1550 = alloca i64
  %t1553 = alloca i64
  %t1554 = alloca i64
  %t1558 = alloca i64
  store i64 %a49, ptr %t1520
  %r1521 = load i64, ptr %t1520
  store i64 %r1521, ptr %t1522
  %r1523 = load i64, ptr %t1522
  store i64 %r1523, ptr %t1524
  br label %L1525
L1525:
  %r1527 = load i64, ptr %t1524
  store i64 %r1527, ptr %t1528
  %r1529 = load i64, ptr %t1528
  %r1530 = call i64 @rt_peek8(i64 %r1529)
  store i64 %r1530, ptr %t1531
  %r1532 = load i64, ptr %t1531
  store i64 %r1532, ptr %t1533
  %r1534 = load i64, ptr %t1533
  store i64 %r1534, ptr %t1535
  store i64 0, ptr %t1536
  %r1537 = load i64, ptr %t1535
  %r1538 = load i64, ptr %t1536
  %r1539 = icmp eq i64 %r1537, %r1538
  %r1540 = zext i1 %r1539 to i64
  store i64 %r1540, ptr %t1541
  %r1542 = load i64, ptr %t1541
  %r1543 = icmp ne i64 %r1542, 0
  store i64 zeroinitializer, ptr %t1544
  br i1 %r1543, label %L1545, label %L1547
L1545:
  br label %L1526
L1548:
  store i64 0, ptr %t1544
  br label %L1547
L1547:
  %r1549 = load i64, ptr %t1533
  store i64 %r1549, ptr %t1550
  %r1551 = load i64, ptr %t1550
  %r1552 = call i64 @rt_err(i64 %r1551)
  store i64 %r1552, ptr %t1553
  store i64 1, ptr %t1554
  %r1555 = load i64, ptr %t1524
  %r1556 = load i64, ptr %t1554
  %r1557 = call i64 @rt_wadd(i64 %r1555, i64 %r1556, i64 7)
  store i64 %r1557, ptr %t1558
  %r1559 = load i64, ptr %t1558
  store i64 %r1559, ptr %t1524
  br label %L1525
L1526:
  ret i64 0
}
define i64 @rt_err_int(i64 %a50) {
entry:
  %t1560 = alloca i64
  %t1562 = alloca i64
  %t1563 = alloca i64
  %t1568 = alloca i64
  %t1575 = alloca i64
  %t1578 = alloca i64
  %t1580 = alloca i64
  %t1581 = alloca i64
  %t1586 = alloca i64
  %t1594 = alloca i64
  %t1595 = alloca i64
  %t1599 = alloca i64
  %t1602 = alloca i64
  %t1589 = alloca i64
  %t1603 = alloca i64
  %t1605 = alloca i64
  %t1606 = alloca i64
  %t1610 = alloca i64
  %t1614 = alloca i64
  %t1617 = alloca i64
  %t1571 = alloca i64
  %t1620 = alloca i64
  %t1621 = alloca i64
  %t1626 = alloca i64
  %t1634 = alloca i64
  %t1635 = alloca i64
  %t1639 = alloca i64
  %t1642 = alloca i64
  %t1629 = alloca i64
  %t1643 = alloca i64
  %t1645 = alloca i64
  %t1646 = alloca i64
  %t1650 = alloca i64
  %t1654 = alloca i64
  %t1657 = alloca i64
  store i64 %a50, ptr %t1560
  %r1561 = load i64, ptr %t1560
  store i64 %r1561, ptr %t1562
  store i64 0, ptr %t1563
  %r1564 = load i64, ptr %t1562
  %r1565 = load i64, ptr %t1563
  %r1566 = icmp slt i64 %r1564, %r1565
  %r1567 = zext i1 %r1566 to i64
  store i64 %r1567, ptr %t1568
  %r1569 = load i64, ptr %t1568
  %r1570 = icmp ne i64 %r1569, 0
  store i64 zeroinitializer, ptr %t1571
  br i1 %r1570, label %L1572, label %L1574
L1572:
  store i64 45, ptr %t1575
  %r1576 = load i64, ptr %t1575
  %r1577 = call i64 @rt_err(i64 %r1576)
  store i64 %r1577, ptr %t1578
  %r1579 = load i64, ptr %t1560
  store i64 %r1579, ptr %t1580
  store i64 -10, ptr %t1581
  %r1582 = load i64, ptr %t1580
  %r1583 = load i64, ptr %t1581
  %r1584 = icmp sle i64 %r1582, %r1583
  %r1585 = zext i1 %r1584 to i64
  store i64 %r1585, ptr %t1586
  %r1587 = load i64, ptr %t1586
  %r1588 = icmp ne i64 %r1587, 0
  store i64 zeroinitializer, ptr %t1589
  br i1 %r1588, label %L1590, label %L1592
L1590:
  %r1593 = load i64, ptr %t1560
  store i64 %r1593, ptr %t1594
  store i64 10, ptr %t1595
  %r1596 = load i64, ptr %t1594
  %r1597 = load i64, ptr %t1595
  %r1598 = call i64 @rt_wquotient(i64 %r1596, i64 %r1597, i64 7)
  store i64 %r1598, ptr %t1599
  %r1600 = load i64, ptr %t1599
  %r1601 = call i64 @rt_err_digits_neg(i64 %r1600)
  store i64 %r1601, ptr %t1602
  store i64 0, ptr %t1589
  br label %L1592
L1592:
  store i64 48, ptr %t1603
  %r1604 = load i64, ptr %t1560
  store i64 %r1604, ptr %t1605
  store i64 10, ptr %t1606
  %r1607 = load i64, ptr %t1605
  %r1608 = load i64, ptr %t1606
  %r1609 = call i64 @rt_wremainder(i64 %r1607, i64 %r1608, i64 7)
  store i64 %r1609, ptr %t1610
  %r1611 = load i64, ptr %t1603
  %r1612 = load i64, ptr %t1610
  %r1613 = call i64 @rt_wsub(i64 %r1611, i64 %r1612, i64 7)
  store i64 %r1613, ptr %t1614
  %r1615 = load i64, ptr %t1614
  %r1616 = call i64 @rt_err(i64 %r1615)
  store i64 %r1616, ptr %t1617
  ret i64 0
L1618:
  store i64 0, ptr %t1571
  br label %L1574
L1574:
  %r1619 = load i64, ptr %t1560
  store i64 %r1619, ptr %t1620
  store i64 10, ptr %t1621
  %r1622 = load i64, ptr %t1620
  %r1623 = load i64, ptr %t1621
  %r1624 = icmp sge i64 %r1622, %r1623
  %r1625 = zext i1 %r1624 to i64
  store i64 %r1625, ptr %t1626
  %r1627 = load i64, ptr %t1626
  %r1628 = icmp ne i64 %r1627, 0
  store i64 zeroinitializer, ptr %t1629
  br i1 %r1628, label %L1630, label %L1632
L1630:
  %r1633 = load i64, ptr %t1560
  store i64 %r1633, ptr %t1634
  store i64 10, ptr %t1635
  %r1636 = load i64, ptr %t1634
  %r1637 = load i64, ptr %t1635
  %r1638 = call i64 @rt_wquotient(i64 %r1636, i64 %r1637, i64 7)
  store i64 %r1638, ptr %t1639
  %r1640 = load i64, ptr %t1639
  %r1641 = call i64 @rt_err_int(i64 %r1640)
  store i64 %r1641, ptr %t1642
  store i64 0, ptr %t1629
  br label %L1632
L1632:
  store i64 48, ptr %t1643
  %r1644 = load i64, ptr %t1560
  store i64 %r1644, ptr %t1645
  store i64 10, ptr %t1646
  %r1647 = load i64, ptr %t1645
  %r1648 = load i64, ptr %t1646
  %r1649 = call i64 @rt_wremainder(i64 %r1647, i64 %r1648, i64 7)
  store i64 %r1649, ptr %t1650
  %r1651 = load i64, ptr %t1643
  %r1652 = load i64, ptr %t1650
  %r1653 = call i64 @rt_wadd(i64 %r1651, i64 %r1652, i64 7)
  store i64 %r1653, ptr %t1654
  %r1655 = load i64, ptr %t1654
  %r1656 = call i64 @rt_err(i64 %r1655)
  store i64 %r1656, ptr %t1657
  ret i64 0
}
define i64 @rt_err_digits_neg(i64 %a51) {
entry:
  %t1658 = alloca i64
  %t1660 = alloca i64
  %t1661 = alloca i64
  %t1666 = alloca i64
  %t1674 = alloca i64
  %t1675 = alloca i64
  %t1679 = alloca i64
  %t1682 = alloca i64
  %t1669 = alloca i64
  %t1683 = alloca i64
  %t1685 = alloca i64
  %t1686 = alloca i64
  %t1690 = alloca i64
  %t1694 = alloca i64
  %t1697 = alloca i64
  store i64 %a51, ptr %t1658
  %r1659 = load i64, ptr %t1658
  store i64 %r1659, ptr %t1660
  store i64 -10, ptr %t1661
  %r1662 = load i64, ptr %t1660
  %r1663 = load i64, ptr %t1661
  %r1664 = icmp sle i64 %r1662, %r1663
  %r1665 = zext i1 %r1664 to i64
  store i64 %r1665, ptr %t1666
  %r1667 = load i64, ptr %t1666
  %r1668 = icmp ne i64 %r1667, 0
  store i64 zeroinitializer, ptr %t1669
  br i1 %r1668, label %L1670, label %L1672
L1670:
  %r1673 = load i64, ptr %t1658
  store i64 %r1673, ptr %t1674
  store i64 10, ptr %t1675
  %r1676 = load i64, ptr %t1674
  %r1677 = load i64, ptr %t1675
  %r1678 = call i64 @rt_wquotient(i64 %r1676, i64 %r1677, i64 7)
  store i64 %r1678, ptr %t1679
  %r1680 = load i64, ptr %t1679
  %r1681 = call i64 @rt_err_digits_neg(i64 %r1680)
  store i64 %r1681, ptr %t1682
  store i64 0, ptr %t1669
  br label %L1672
L1672:
  store i64 48, ptr %t1683
  %r1684 = load i64, ptr %t1658
  store i64 %r1684, ptr %t1685
  store i64 10, ptr %t1686
  %r1687 = load i64, ptr %t1685
  %r1688 = load i64, ptr %t1686
  %r1689 = call i64 @rt_wremainder(i64 %r1687, i64 %r1688, i64 7)
  store i64 %r1689, ptr %t1690
  %r1691 = load i64, ptr %t1683
  %r1692 = load i64, ptr %t1690
  %r1693 = call i64 @rt_wsub(i64 %r1691, i64 %r1692, i64 7)
  store i64 %r1693, ptr %t1694
  %r1695 = load i64, ptr %t1694
  %r1696 = call i64 @rt_err(i64 %r1695)
  store i64 %r1696, ptr %t1697
  ret i64 0
}
define i64 @rt_die() {
entry:
  %t1698 = alloca i64
  %t1701 = alloca i64
  %t1702 = alloca i64
  %t1705 = alloca i64
  %t1706 = alloca i64
  store i64 10, ptr %t1698
  %r1699 = load i64, ptr %t1698
  %r1700 = call i64 @rt_err(i64 %r1699)
  store i64 %r1700, ptr %t1701
  store i64 101, ptr %t1702
  %r1703 = load i64, ptr %t1702
  %r1704 = call i64 @rt_quit(i64 %r1703)
  store i64 %r1704, ptr %t1705
  store i64 0, ptr %t1706
  %r1707 = load i64, ptr %t1706
  ret i64 %r1707
}
define i64 @rt_panic_train(i64 %a52) {
entry:
  %t1708 = alloca i64
  %t1710 = alloca i64
  %t1712 = alloca i64
  %t1715 = alloca i64
  %t1717 = alloca i64
  store i64 %a52, ptr %t1708
  %r1709 = call i64 @rt_m_prefix()
  store i64 %r1709, ptr %t1710
  %r1711 = load i64, ptr %t1708
  store i64 %r1711, ptr %t1712
  %r1713 = load i64, ptr %t1712
  %r1714 = call i64 @rt_err_cstr(i64 %r1713)
  store i64 %r1714, ptr %t1715
  %r1716 = call i64 @rt_die()
  store i64 %r1716, ptr %t1717
  %r1718 = load i64, ptr %t1717
  ret i64 %r1718
}
define i64 @rt_demand(i64 %a53,i64 %a54) {
entry:
  %t1719 = alloca i64
  %t1720 = alloca i64
  %t1722 = alloca i64
  %t1723 = alloca i64
  %t1728 = alloca i64
  %t1735 = alloca i64
  %t1731 = alloca i64
  %t1739 = alloca i64
  %t1742 = alloca i64
  store i64 %a53, ptr %t1719
  store i64 %a54, ptr %t1720
  %r1721 = load i64, ptr %t1719
  store i64 %r1721, ptr %t1722
  store i64 0, ptr %t1723
  %r1724 = load i64, ptr %t1722
  %r1725 = load i64, ptr %t1723
  %r1726 = icmp ne i64 %r1724, %r1725
  %r1727 = zext i1 %r1726 to i64
  store i64 %r1727, ptr %t1728
  %r1729 = load i64, ptr %t1728
  %r1730 = icmp ne i64 %r1729, 0
  store i64 zeroinitializer, ptr %t1731
  br i1 %r1730, label %L1732, label %L1734
L1732:
  store i64 0, ptr %t1735
  %r1736 = load i64, ptr %t1735
  ret i64 %r1736
L1737:
  store i64 0, ptr %t1731
  br label %L1734
L1734:
  %r1738 = load i64, ptr %t1720
  store i64 %r1738, ptr %t1739
  %r1740 = load i64, ptr %t1739
  %r1741 = call i64 @rt_panic_train(i64 %r1740)
  store i64 %r1741, ptr %t1742
  %r1743 = load i64, ptr %t1742
  ret i64 %r1743
}
define i64 @rt_sv_fail() {
entry:
  %t1745 = alloca i64
  %t1747 = alloca i64
  %t1749 = alloca i64
  %r1744 = call i64 @rt_m_prefix()
  store i64 %r1744, ptr %t1745
  %r1746 = call i64 @rt_m_alloc()
  store i64 %r1746, ptr %t1747
  %r1748 = call i64 @rt_die()
  store i64 %r1748, ptr %t1749
  %r1750 = load i64, ptr %t1749
  ret i64 %r1750
}
define i64 @rt_max_word() {
entry:
  %t1751 = alloca i64
  store i64 9223372036854775807, ptr %t1751
  %r1752 = load i64, ptr %t1751
  ret i64 %r1752
}
define i64 @rt_grown_cap(i64 %a55,i64 %a56,i64 %a57) {
entry:
  %t1753 = alloca i64
  %t1754 = alloca i64
  %t1755 = alloca i64
  %t1757 = alloca i64
  %t1759 = alloca i64
  %t1761 = alloca i64
  %t1763 = alloca i64
  %t1768 = alloca i64
  %t1776 = alloca i64
  %t1771 = alloca i64
  %t1782 = alloca i64
  %t1784 = alloca i64
  %t1789 = alloca i64
  %t1793 = alloca i64
  %t1795 = alloca i64
  %t1796 = alloca i64
  %t1800 = alloca i64
  %t1805 = alloca i64
  %t1813 = alloca i64
  %t1808 = alloca i64
  %t1814 = alloca i64
  %t1818 = alloca i64
  %t1821 = alloca i64
  store i64 %a55, ptr %t1753
  store i64 %a56, ptr %t1754
  store i64 %a57, ptr %t1755
  %r1756 = load i64, ptr %t1753
  store i64 %r1756, ptr %t1757
  %r1758 = load i64, ptr %t1757
  store i64 %r1758, ptr %t1759
  %r1760 = load i64, ptr %t1759
  store i64 %r1760, ptr %t1761
  %r1762 = load i64, ptr %t1755
  store i64 %r1762, ptr %t1763
  %r1764 = load i64, ptr %t1761
  %r1765 = load i64, ptr %t1763
  %r1766 = icmp slt i64 %r1764, %r1765
  %r1767 = zext i1 %r1766 to i64
  store i64 %r1767, ptr %t1768
  %r1769 = load i64, ptr %t1768
  %r1770 = icmp ne i64 %r1769, 0
  store i64 zeroinitializer, ptr %t1771
  br i1 %r1770, label %L1772, label %L1774
L1772:
  %r1775 = load i64, ptr %t1755
  store i64 %r1775, ptr %t1776
  %r1777 = load i64, ptr %t1776
  store i64 %r1777, ptr %t1759
  store i64 0, ptr %t1771
  br label %L1774
L1774:
  br label %L1778
L1778:
  %r1781 = load i64, ptr %t1759
  store i64 %r1781, ptr %t1782
  %r1783 = load i64, ptr %t1754
  store i64 %r1783, ptr %t1784
  %r1785 = load i64, ptr %t1782
  %r1786 = load i64, ptr %t1784
  %r1787 = icmp slt i64 %r1785, %r1786
  %r1788 = zext i1 %r1787 to i64
  store i64 %r1788, ptr %t1789
  %r1790 = load i64, ptr %t1789
  %r1791 = icmp ne i64 %r1790, 0
  br i1 %r1791, label %L1779, label %L1780
L1779:
  %r1792 = load i64, ptr %t1759
  store i64 %r1792, ptr %t1793
  %r1794 = call i64 @rt_max_word()
  store i64 %r1794, ptr %t1795
  store i64 2, ptr %t1796
  %r1797 = load i64, ptr %t1795
  %r1798 = load i64, ptr %t1796
  %r1799 = call i64 @rt_wquotient(i64 %r1797, i64 %r1798, i64 7)
  store i64 %r1799, ptr %t1800
  %r1801 = load i64, ptr %t1793
  %r1802 = load i64, ptr %t1800
  %r1803 = icmp sgt i64 %r1801, %r1802
  %r1804 = zext i1 %r1803 to i64
  store i64 %r1804, ptr %t1805
  %r1806 = load i64, ptr %t1805
  %r1807 = icmp ne i64 %r1806, 0
  store i64 zeroinitializer, ptr %t1808
  br i1 %r1807, label %L1809, label %L1811
L1809:
  %r1812 = call i64 @rt_sv_fail()
  store i64 %r1812, ptr %t1813
  store i64 0, ptr %t1808
  br label %L1811
L1811:
  store i64 2, ptr %t1814
  %r1815 = load i64, ptr %t1759
  %r1816 = load i64, ptr %t1814
  %r1817 = call i64 @rt_wmul(i64 %r1815, i64 %r1816, i64 7)
  store i64 %r1817, ptr %t1818
  %r1819 = load i64, ptr %t1818
  store i64 %r1819, ptr %t1759
  br label %L1778
L1780:
  %r1820 = load i64, ptr %t1759
  store i64 %r1820, ptr %t1821
  %r1822 = load i64, ptr %t1821
  ret i64 %r1822
}
define i64 @rt_resize(i64 %a58,i64 %a59) {
entry:
  %t1823 = alloca i64
  %t1824 = alloca i64
  %t1826 = alloca i64
  %t1829 = alloca i64
  %t1834 = alloca i64
  %t1836 = alloca i64
  %t1838 = alloca i64
  %t1839 = alloca i64
  %t1844 = alloca i64
  %t1852 = alloca i64
  %t1847 = alloca i64
  %t1854 = alloca i64
  store i64 %a58, ptr %t1823
  store i64 %a59, ptr %t1824
  %r1825 = load i64, ptr %t1823
  store i64 %r1825, ptr %t1826
  %r1827 = load i64, ptr %t1826
  %r1828 = load i64, ptr %t1824
  store i64 %r1828, ptr %t1829
  %r1830 = load i64, ptr %t1829
  %r1831 = load i64, ptr %t1826
  %r1832 = load i64, ptr %t1829
  %r1833 = call i64 @realloc(i64 %r1831, i64 %r1832)
  store i64 %r1833, ptr %t1834
  %r1835 = load i64, ptr %t1834
  store i64 %r1835, ptr %t1836
  %r1837 = load i64, ptr %t1836
  store i64 %r1837, ptr %t1838
  store i64 0, ptr %t1839
  %r1840 = load i64, ptr %t1838
  %r1841 = load i64, ptr %t1839
  %r1842 = icmp eq i64 %r1840, %r1841
  %r1843 = zext i1 %r1842 to i64
  store i64 %r1843, ptr %t1844
  %r1845 = load i64, ptr %t1844
  %r1846 = icmp ne i64 %r1845, 0
  store i64 zeroinitializer, ptr %t1847
  br i1 %r1846, label %L1848, label %L1850
L1848:
  %r1851 = call i64 @rt_sv_fail()
  store i64 %r1851, ptr %t1852
  store i64 0, ptr %t1847
  br label %L1850
L1850:
  %r1853 = load i64, ptr %t1836
  store i64 %r1853, ptr %t1854
  %r1855 = load i64, ptr %t1854
  ret i64 %r1855
}
define i64 @rt_s_slot(i64 %a60) {
entry:
  %t1856 = alloca i64
  %t1857 = alloca i64
  %t1860 = alloca i64
  %t1862 = alloca i64
  %t1863 = alloca i64
  %t1867 = alloca i64
  %t1871 = alloca i64
  store i64 %a60, ptr %t1856
  store i64 0, ptr %t1857
  %r1858 = load i64, ptr %t1857
  %r1859 = call i64 @rt_st(i64 %r1858)
  store i64 %r1859, ptr %t1860
  %r1861 = load i64, ptr %t1856
  store i64 %r1861, ptr %t1862
  store i64 24, ptr %t1863
  %r1864 = load i64, ptr %t1862
  %r1865 = load i64, ptr %t1863
  %r1866 = call i64 @rt_wmul(i64 %r1864, i64 %r1865, i64 7)
  store i64 %r1866, ptr %t1867
  %r1868 = load i64, ptr %t1860
  %r1869 = load i64, ptr %t1867
  %r1870 = call i64 @rt_wadd(i64 %r1868, i64 %r1869, i64 7)
  store i64 %r1870, ptr %t1871
  %r1872 = load i64, ptr %t1871
  ret i64 %r1872
}
define i64 @rt_sv_handle() {
entry:
  %t1873 = alloca i64
  %t1875 = alloca i64
  %t1878 = alloca i64
  %t1879 = alloca i64
  %t1883 = alloca i64
  %t1886 = alloca i64
  %t1887 = alloca i64
  %t1890 = alloca i64
  %t1891 = alloca i64
  %t1895 = alloca i64
  %t1897 = alloca i64
  %t1899 = alloca i64
  %t1900 = alloca i64
  %t1905 = alloca i64
  %t1913 = alloca i64
  %t1916 = alloca i64
  %t1918 = alloca i64
  %t1919 = alloca i64
  %t1922 = alloca i64
  %t1925 = alloca i64
  %t1926 = alloca i64
  %t1930 = alloca i64
  %t1933 = alloca i64
  %t1935 = alloca i64
  %t1937 = alloca i64
  %t1940 = alloca i64
  %t1942 = alloca i64
  %t1943 = alloca i64
  %t1947 = alloca i64
  %t1949 = alloca i64
  %t1952 = alloca i64
  %t1954 = alloca i64
  %t1955 = alloca i64
  %t1959 = alloca i64
  %t1961 = alloca i64
  %t1964 = alloca i64
  %t1966 = alloca i64
  %t1908 = alloca i64
  %t1969 = alloca i64
  %t1972 = alloca i64
  %t1973 = alloca i64
  %t1976 = alloca i64
  %t1981 = alloca i64
  %t1988 = alloca i64
  %t1991 = alloca i64
  %t1992 = alloca i64
  %t1996 = alloca i64
  %t1998 = alloca i64
  %t1999 = alloca i64
  %t2002 = alloca i64
  %t2003 = alloca i64
  %t2008 = alloca i64
  %t2015 = alloca i64
  %t2011 = alloca i64
  %t2018 = alloca i64
  %t2020 = alloca i64
  %t2021 = alloca i64
  %t2025 = alloca i64
  %t2030 = alloca i64
  %t2038 = alloca i64
  %t2033 = alloca i64
  %t2039 = alloca i64
  %t2041 = alloca i64
  %t2044 = alloca i64
  %t2047 = alloca i64
  %t2048 = alloca i64
  %t2052 = alloca i64
  %t2055 = alloca i64
  %t2058 = alloca i64
  %t2059 = alloca i64
  %t2062 = alloca i64
  %t2065 = alloca i64
  %t1984 = alloca i64
  %t2066 = alloca i64
  %t2069 = alloca i64
  %t2071 = alloca i64
  %t2073 = alloca i64
  %t2076 = alloca i64
  %t2078 = alloca i64
  %t2080 = alloca i64
  %t2082 = alloca i64
  %t2085 = alloca i64
  %t2087 = alloca i64
  %t2088 = alloca i64
  %t2092 = alloca i64
  %t2094 = alloca i64
  %t2097 = alloca i64
  %t2099 = alloca i64
  %t2100 = alloca i64
  %t2104 = alloca i64
  %t2106 = alloca i64
  %t2109 = alloca i64
  %t2110 = alloca i64
  %t2113 = alloca i64
  %t2114 = alloca i64
  %t2118 = alloca i64
  %t2121 = alloca i64
  %t2123 = alloca i64
  store i64 4, ptr %t1873
  %r1874 = load i64, ptr %t1873
  store i64 4, ptr %t1875
  %r1876 = load i64, ptr %t1875
  %r1877 = call i64 @rt_st(i64 %r1876)
  store i64 %r1877, ptr %t1878
  store i64 1, ptr %t1879
  %r1880 = load i64, ptr %t1878
  %r1881 = load i64, ptr %t1879
  %r1882 = call i64 @rt_wadd(i64 %r1880, i64 %r1881, i64 7)
  store i64 %r1882, ptr %t1883
  %r1884 = load i64, ptr %t1883
  %r1885 = call i64 @rt_set_st(i64 %r1874,i64 %r1884)
  store i64 %r1885, ptr %t1886
  store i64 3, ptr %t1887
  %r1888 = load i64, ptr %t1887
  %r1889 = call i64 @rt_st(i64 %r1888)
  store i64 %r1889, ptr %t1890
  store i64 1, ptr %t1891
  %r1892 = load i64, ptr %t1890
  %r1893 = load i64, ptr %t1891
  %r1894 = call i64 @rt_wsub(i64 %r1892, i64 %r1893, i64 7)
  store i64 %r1894, ptr %t1895
  %r1896 = load i64, ptr %t1895
  store i64 %r1896, ptr %t1897
  %r1898 = load i64, ptr %t1897
  store i64 %r1898, ptr %t1899
  store i64 0, ptr %t1900
  %r1901 = load i64, ptr %t1899
  %r1902 = load i64, ptr %t1900
  %r1903 = icmp sge i64 %r1901, %r1902
  %r1904 = zext i1 %r1903 to i64
  store i64 %r1904, ptr %t1905
  %r1906 = load i64, ptr %t1905
  %r1907 = icmp ne i64 %r1906, 0
  store i64 zeroinitializer, ptr %t1908
  br i1 %r1907, label %L1909, label %L1911
L1909:
  %r1912 = load i64, ptr %t1897
  store i64 %r1912, ptr %t1913
  %r1914 = load i64, ptr %t1913
  %r1915 = call i64 @rt_s_slot(i64 %r1914)
  store i64 %r1915, ptr %t1916
  %r1917 = load i64, ptr %t1916
  store i64 %r1917, ptr %t1918
  store i64 3, ptr %t1919
  %r1920 = load i64, ptr %t1919
  %r1921 = load i64, ptr %t1918
  store i64 %r1921, ptr %t1922
  %r1923 = load i64, ptr %t1922
  %r1924 = call i64 @rt_peek(i64 %r1923)
  store i64 %r1924, ptr %t1925
  store i64 1, ptr %t1926
  %r1927 = load i64, ptr %t1925
  %r1928 = load i64, ptr %t1926
  %r1929 = call i64 @rt_wadd(i64 %r1927, i64 %r1928, i64 7)
  store i64 %r1929, ptr %t1930
  %r1931 = load i64, ptr %t1930
  %r1932 = call i64 @rt_set_st(i64 %r1920,i64 %r1931)
  store i64 %r1932, ptr %t1933
  %r1934 = load i64, ptr %t1918
  store i64 %r1934, ptr %t1935
  %r1936 = load i64, ptr %t1935
  store i64 0, ptr %t1937
  %r1938 = load i64, ptr %t1937
  %r1939 = call i64 @rt_poke(i64 %r1936,i64 %r1938)
  store i64 %r1939, ptr %t1940
  %r1941 = load i64, ptr %t1918
  store i64 %r1941, ptr %t1942
  store i64 8, ptr %t1943
  %r1944 = load i64, ptr %t1942
  %r1945 = load i64, ptr %t1943
  %r1946 = call i64 @rt_wadd(i64 %r1944, i64 %r1945, i64 7)
  store i64 %r1946, ptr %t1947
  %r1948 = load i64, ptr %t1947
  store i64 0, ptr %t1949
  %r1950 = load i64, ptr %t1949
  %r1951 = call i64 @rt_poke(i64 %r1948,i64 %r1950)
  store i64 %r1951, ptr %t1952
  %r1953 = load i64, ptr %t1918
  store i64 %r1953, ptr %t1954
  store i64 16, ptr %t1955
  %r1956 = load i64, ptr %t1954
  %r1957 = load i64, ptr %t1955
  %r1958 = call i64 @rt_wadd(i64 %r1956, i64 %r1957, i64 7)
  store i64 %r1958, ptr %t1959
  %r1960 = load i64, ptr %t1959
  store i64 0, ptr %t1961
  %r1962 = load i64, ptr %t1961
  %r1963 = call i64 @rt_poke(i64 %r1960,i64 %r1962)
  store i64 %r1963, ptr %t1964
  %r1965 = load i64, ptr %t1897
  store i64 %r1965, ptr %t1966
  %r1967 = load i64, ptr %t1966
  ret i64 %r1967
L1968:
  store i64 0, ptr %t1908
  br label %L1911
L1911:
  store i64 1, ptr %t1969
  %r1970 = load i64, ptr %t1969
  %r1971 = call i64 @rt_st(i64 %r1970)
  store i64 %r1971, ptr %t1972
  store i64 2, ptr %t1973
  %r1974 = load i64, ptr %t1973
  %r1975 = call i64 @rt_st(i64 %r1974)
  store i64 %r1975, ptr %t1976
  %r1977 = load i64, ptr %t1972
  %r1978 = load i64, ptr %t1976
  %r1979 = icmp eq i64 %r1977, %r1978
  %r1980 = zext i1 %r1979 to i64
  store i64 %r1980, ptr %t1981
  %r1982 = load i64, ptr %t1981
  %r1983 = icmp ne i64 %r1982, 0
  store i64 zeroinitializer, ptr %t1984
  br i1 %r1983, label %L1985, label %L1987
L1985:
  store i64 2, ptr %t1988
  %r1989 = load i64, ptr %t1988
  %r1990 = call i64 @rt_st(i64 %r1989)
  store i64 %r1990, ptr %t1991
  store i64 2, ptr %t1992
  %r1993 = load i64, ptr %t1991
  %r1994 = load i64, ptr %t1992
  %r1995 = call i64 @rt_wmul(i64 %r1993, i64 %r1994, i64 7)
  store i64 %r1995, ptr %t1996
  %r1997 = load i64, ptr %t1996
  store i64 %r1997, ptr %t1998
  store i64 2, ptr %t1999
  %r2000 = load i64, ptr %t1999
  %r2001 = call i64 @rt_st(i64 %r2000)
  store i64 %r2001, ptr %t2002
  store i64 16, ptr %t2003
  %r2004 = load i64, ptr %t2002
  %r2005 = load i64, ptr %t2003
  %r2006 = icmp slt i64 %r2004, %r2005
  %r2007 = zext i1 %r2006 to i64
  store i64 %r2007, ptr %t2008
  %r2009 = load i64, ptr %t2008
  %r2010 = icmp ne i64 %r2009, 0
  store i64 zeroinitializer, ptr %t2011
  br i1 %r2010, label %L2012, label %L2014
L2012:
  store i64 16, ptr %t2015
  %r2016 = load i64, ptr %t2015
  store i64 %r2016, ptr %t1998
  store i64 0, ptr %t2011
  br label %L2014
L2014:
  %r2017 = load i64, ptr %t1998
  store i64 %r2017, ptr %t2018
  %r2019 = call i64 @rt_max_word()
  store i64 %r2019, ptr %t2020
  store i64 24, ptr %t2021
  %r2022 = load i64, ptr %t2020
  %r2023 = load i64, ptr %t2021
  %r2024 = call i64 @rt_wquotient(i64 %r2022, i64 %r2023, i64 7)
  store i64 %r2024, ptr %t2025
  %r2026 = load i64, ptr %t2018
  %r2027 = load i64, ptr %t2025
  %r2028 = icmp sgt i64 %r2026, %r2027
  %r2029 = zext i1 %r2028 to i64
  store i64 %r2029, ptr %t2030
  %r2031 = load i64, ptr %t2030
  %r2032 = icmp ne i64 %r2031, 0
  store i64 zeroinitializer, ptr %t2033
  br i1 %r2032, label %L2034, label %L2036
L2034:
  %r2037 = call i64 @rt_sv_fail()
  store i64 %r2037, ptr %t2038
  store i64 0, ptr %t2033
  br label %L2036
L2036:
  store i64 0, ptr %t2039
  %r2040 = load i64, ptr %t2039
  store i64 0, ptr %t2041
  %r2042 = load i64, ptr %t2041
  %r2043 = call i64 @rt_st(i64 %r2042)
  store i64 %r2043, ptr %t2044
  %r2045 = load i64, ptr %t2044
  %r2046 = load i64, ptr %t1998
  store i64 %r2046, ptr %t2047
  store i64 24, ptr %t2048
  %r2049 = load i64, ptr %t2047
  %r2050 = load i64, ptr %t2048
  %r2051 = call i64 @rt_wmul(i64 %r2049, i64 %r2050, i64 7)
  store i64 %r2051, ptr %t2052
  %r2053 = load i64, ptr %t2052
  %r2054 = call i64 @rt_resize(i64 %r2045,i64 %r2053)
  store i64 %r2054, ptr %t2055
  %r2056 = load i64, ptr %t2055
  %r2057 = call i64 @rt_set_st(i64 %r2040,i64 %r2056)
  store i64 %r2057, ptr %t2058
  store i64 2, ptr %t2059
  %r2060 = load i64, ptr %t2059
  %r2061 = load i64, ptr %t1998
  store i64 %r2061, ptr %t2062
  %r2063 = load i64, ptr %t2062
  %r2064 = call i64 @rt_set_st(i64 %r2060,i64 %r2063)
  store i64 %r2064, ptr %t2065
  store i64 0, ptr %t1984
  br label %L1987
L1987:
  store i64 1, ptr %t2066
  %r2067 = load i64, ptr %t2066
  %r2068 = call i64 @rt_st(i64 %r2067)
  store i64 %r2068, ptr %t2069
  %r2070 = load i64, ptr %t2069
  store i64 %r2070, ptr %t2071
  %r2072 = load i64, ptr %t2071
  store i64 %r2072, ptr %t2073
  %r2074 = load i64, ptr %t2073
  %r2075 = call i64 @rt_s_slot(i64 %r2074)
  store i64 %r2075, ptr %t2076
  %r2077 = load i64, ptr %t2076
  store i64 %r2077, ptr %t2078
  %r2079 = load i64, ptr %t2078
  store i64 %r2079, ptr %t2080
  %r2081 = load i64, ptr %t2080
  store i64 0, ptr %t2082
  %r2083 = load i64, ptr %t2082
  %r2084 = call i64 @rt_poke(i64 %r2081,i64 %r2083)
  store i64 %r2084, ptr %t2085
  %r2086 = load i64, ptr %t2078
  store i64 %r2086, ptr %t2087
  store i64 8, ptr %t2088
  %r2089 = load i64, ptr %t2087
  %r2090 = load i64, ptr %t2088
  %r2091 = call i64 @rt_wadd(i64 %r2089, i64 %r2090, i64 7)
  store i64 %r2091, ptr %t2092
  %r2093 = load i64, ptr %t2092
  store i64 0, ptr %t2094
  %r2095 = load i64, ptr %t2094
  %r2096 = call i64 @rt_poke(i64 %r2093,i64 %r2095)
  store i64 %r2096, ptr %t2097
  %r2098 = load i64, ptr %t2078
  store i64 %r2098, ptr %t2099
  store i64 16, ptr %t2100
  %r2101 = load i64, ptr %t2099
  %r2102 = load i64, ptr %t2100
  %r2103 = call i64 @rt_wadd(i64 %r2101, i64 %r2102, i64 7)
  store i64 %r2103, ptr %t2104
  %r2105 = load i64, ptr %t2104
  store i64 0, ptr %t2106
  %r2107 = load i64, ptr %t2106
  %r2108 = call i64 @rt_poke(i64 %r2105,i64 %r2107)
  store i64 %r2108, ptr %t2109
  store i64 1, ptr %t2110
  %r2111 = load i64, ptr %t2110
  %r2112 = load i64, ptr %t2071
  store i64 %r2112, ptr %t2113
  store i64 1, ptr %t2114
  %r2115 = load i64, ptr %t2113
  %r2116 = load i64, ptr %t2114
  %r2117 = call i64 @rt_wadd(i64 %r2115, i64 %r2116, i64 7)
  store i64 %r2117, ptr %t2118
  %r2119 = load i64, ptr %t2118
  %r2120 = call i64 @rt_set_st(i64 %r2111,i64 %r2119)
  store i64 %r2120, ptr %t2121
  %r2122 = load i64, ptr %t2071
  store i64 %r2122, ptr %t2123
  %r2124 = load i64, ptr %t2123
  ret i64 %r2124
}
define i64 @rt_sv_obj(i64 %a61) {
entry:
  %t2125 = alloca i64
  %t2127 = alloca i64
  %t2128 = alloca i64
  %t2133 = alloca i64
  %t2135 = alloca i64
  %t2141 = alloca i64
  %t2142 = alloca i64
  %t2145 = alloca i64
  %t2150 = alloca i64
  %t2159 = alloca i64
  %t2161 = alloca i64
  %t2163 = alloca i64
  %t2154 = alloca i64
  %t2165 = alloca i64
  %t2168 = alloca i64
  %t2170 = alloca i64
  %t2172 = alloca i64
  %t2173 = alloca i64
  %t2177 = alloca i64
  %t2180 = alloca i64
  %t2181 = alloca i64
  %t2186 = alloca i64
  %t2194 = alloca i64
  %t2196 = alloca i64
  %t2198 = alloca i64
  %t2189 = alloca i64
  %t2200 = alloca i64
  store i64 %a61, ptr %t2125
  %r2126 = load i64, ptr %t2125
  store i64 %r2126, ptr %t2127
  store i64 0, ptr %t2128
  %r2129 = load i64, ptr %t2127
  %r2130 = load i64, ptr %t2128
  %r2131 = icmp slt i64 %r2129, %r2130
  %r2132 = zext i1 %r2131 to i64
  store i64 %r2132, ptr %t2133
  %r2134 = load i64, ptr %t2133
  store i64 %r2134, ptr %t2135
  %r2136 = load i64, ptr %t2135
  %r2137 = icmp ne i64 %r2136, 0
  br i1 %r2137, label %L2139, label %L2138
L2138:
  %r2140 = load i64, ptr %t2125
  store i64 %r2140, ptr %t2141
  store i64 1, ptr %t2142
  %r2143 = load i64, ptr %t2142
  %r2144 = call i64 @rt_st(i64 %r2143)
  store i64 %r2144, ptr %t2145
  %r2146 = load i64, ptr %t2141
  %r2147 = load i64, ptr %t2145
  %r2148 = icmp sge i64 %r2146, %r2147
  %r2149 = zext i1 %r2148 to i64
  store i64 %r2149, ptr %t2150
  %r2151 = load i64, ptr %t2150
  store i64 %r2151, ptr %t2135
  br label %L2139
L2139:
  %r2152 = load i64, ptr %t2135
  %r2153 = icmp ne i64 %r2152, 0
  store i64 zeroinitializer, ptr %t2154
  br i1 %r2153, label %L2155, label %L2157
L2155:
  %r2158 = call i64 @rt_m_prefix()
  store i64 %r2158, ptr %t2159
  %r2160 = call i64 @rt_m_str_range()
  store i64 %r2160, ptr %t2161
  %r2162 = call i64 @rt_die()
  store i64 %r2162, ptr %t2163
  store i64 0, ptr %t2154
  br label %L2157
L2157:
  %r2164 = load i64, ptr %t2125
  store i64 %r2164, ptr %t2165
  %r2166 = load i64, ptr %t2165
  %r2167 = call i64 @rt_s_slot(i64 %r2166)
  store i64 %r2167, ptr %t2168
  %r2169 = load i64, ptr %t2168
  store i64 %r2169, ptr %t2170
  %r2171 = load i64, ptr %t2170
  store i64 %r2171, ptr %t2172
  store i64 8, ptr %t2173
  %r2174 = load i64, ptr %t2172
  %r2175 = load i64, ptr %t2173
  %r2176 = call i64 @rt_wadd(i64 %r2174, i64 %r2175, i64 7)
  store i64 %r2176, ptr %t2177
  %r2178 = load i64, ptr %t2177
  %r2179 = call i64 @rt_peek(i64 %r2178)
  store i64 %r2179, ptr %t2180
  store i64 -1, ptr %t2181
  %r2182 = load i64, ptr %t2180
  %r2183 = load i64, ptr %t2181
  %r2184 = icmp eq i64 %r2182, %r2183
  %r2185 = zext i1 %r2184 to i64
  store i64 %r2185, ptr %t2186
  %r2187 = load i64, ptr %t2186
  %r2188 = icmp ne i64 %r2187, 0
  store i64 zeroinitializer, ptr %t2189
  br i1 %r2188, label %L2190, label %L2192
L2190:
  %r2193 = call i64 @rt_m_prefix()
  store i64 %r2193, ptr %t2194
  %r2195 = call i64 @rt_m_str_freed()
  store i64 %r2195, ptr %t2196
  %r2197 = call i64 @rt_die()
  store i64 %r2197, ptr %t2198
  store i64 0, ptr %t2189
  br label %L2192
L2192:
  %r2199 = load i64, ptr %t2170
  store i64 %r2199, ptr %t2200
  %r2201 = load i64, ptr %t2200
  ret i64 %r2201
}
define i64 @rt_s_reserve(i64 %a62,i64 %a63) {
entry:
  %t2202 = alloca i64
  %t2203 = alloca i64
  %t2205 = alloca i64
  %t2207 = alloca i64
  %t2208 = alloca i64
  %t2212 = alloca i64
  %t2215 = alloca i64
  %t2220 = alloca i64
  %t2228 = alloca i64
  %t2229 = alloca i64
  %t2233 = alloca i64
  %t2236 = alloca i64
  %t2239 = alloca i64
  %t2241 = alloca i64
  %t2244 = alloca i64
  %t2246 = alloca i64
  %t2248 = alloca i64
  %t2249 = alloca i64
  %t2253 = alloca i64
  %t2256 = alloca i64
  %t2257 = alloca i64
  %t2261 = alloca i64
  %t2264 = alloca i64
  %t2267 = alloca i64
  %t2270 = alloca i64
  %t2273 = alloca i64
  %t2275 = alloca i64
  %t2276 = alloca i64
  %t2280 = alloca i64
  %t2283 = alloca i64
  %t2286 = alloca i64
  %t2223 = alloca i64
  store i64 %a62, ptr %t2202
  store i64 %a63, ptr %t2203
  %r2204 = load i64, ptr %t2203
  store i64 %r2204, ptr %t2205
  %r2206 = load i64, ptr %t2202
  store i64 %r2206, ptr %t2207
  store i64 8, ptr %t2208
  %r2209 = load i64, ptr %t2207
  %r2210 = load i64, ptr %t2208
  %r2211 = call i64 @rt_wadd(i64 %r2209, i64 %r2210, i64 7)
  store i64 %r2211, ptr %t2212
  %r2213 = load i64, ptr %t2212
  %r2214 = call i64 @rt_peek(i64 %r2213)
  store i64 %r2214, ptr %t2215
  %r2216 = load i64, ptr %t2205
  %r2217 = load i64, ptr %t2215
  %r2218 = icmp sgt i64 %r2216, %r2217
  %r2219 = zext i1 %r2218 to i64
  store i64 %r2219, ptr %t2220
  %r2221 = load i64, ptr %t2220
  %r2222 = icmp ne i64 %r2221, 0
  store i64 zeroinitializer, ptr %t2223
  br i1 %r2222, label %L2224, label %L2226
L2224:
  %r2227 = load i64, ptr %t2202
  store i64 %r2227, ptr %t2228
  store i64 8, ptr %t2229
  %r2230 = load i64, ptr %t2228
  %r2231 = load i64, ptr %t2229
  %r2232 = call i64 @rt_wadd(i64 %r2230, i64 %r2231, i64 7)
  store i64 %r2232, ptr %t2233
  %r2234 = load i64, ptr %t2233
  %r2235 = call i64 @rt_peek(i64 %r2234)
  store i64 %r2235, ptr %t2236
  %r2237 = load i64, ptr %t2236
  %r2238 = load i64, ptr %t2203
  store i64 %r2238, ptr %t2239
  %r2240 = load i64, ptr %t2239
  store i64 16, ptr %t2241
  %r2242 = load i64, ptr %t2241
  %r2243 = call i64 @rt_grown_cap(i64 %r2237,i64 %r2240,i64 %r2242)
  store i64 %r2243, ptr %t2244
  %r2245 = load i64, ptr %t2244
  store i64 %r2245, ptr %t2246
  %r2247 = load i64, ptr %t2202
  store i64 %r2247, ptr %t2248
  store i64 16, ptr %t2249
  %r2250 = load i64, ptr %t2248
  %r2251 = load i64, ptr %t2249
  %r2252 = call i64 @rt_wadd(i64 %r2250, i64 %r2251, i64 7)
  store i64 %r2252, ptr %t2253
  %r2254 = load i64, ptr %t2253
  %r2255 = load i64, ptr %t2202
  store i64 %r2255, ptr %t2256
  store i64 16, ptr %t2257
  %r2258 = load i64, ptr %t2256
  %r2259 = load i64, ptr %t2257
  %r2260 = call i64 @rt_wadd(i64 %r2258, i64 %r2259, i64 7)
  store i64 %r2260, ptr %t2261
  %r2262 = load i64, ptr %t2261
  %r2263 = call i64 @rt_peek(i64 %r2262)
  store i64 %r2263, ptr %t2264
  %r2265 = load i64, ptr %t2264
  %r2266 = load i64, ptr %t2246
  store i64 %r2266, ptr %t2267
  %r2268 = load i64, ptr %t2267
  %r2269 = call i64 @rt_resize(i64 %r2265,i64 %r2268)
  store i64 %r2269, ptr %t2270
  %r2271 = load i64, ptr %t2270
  %r2272 = call i64 @rt_poke(i64 %r2254,i64 %r2271)
  store i64 %r2272, ptr %t2273
  %r2274 = load i64, ptr %t2202
  store i64 %r2274, ptr %t2275
  store i64 8, ptr %t2276
  %r2277 = load i64, ptr %t2275
  %r2278 = load i64, ptr %t2276
  %r2279 = call i64 @rt_wadd(i64 %r2277, i64 %r2278, i64 7)
  store i64 %r2279, ptr %t2280
  %r2281 = load i64, ptr %t2280
  %r2282 = load i64, ptr %t2246
  store i64 %r2282, ptr %t2283
  %r2284 = load i64, ptr %t2283
  %r2285 = call i64 @rt_poke(i64 %r2281,i64 %r2284)
  store i64 %r2285, ptr %t2286
  store i64 0, ptr %t2223
  br label %L2226
L2226:
  %r2287 = load i64, ptr %t2223
  ret i64 %r2287
}
define i64 @rt_str_free(i64 %a64) {
entry:
  %t2288 = alloca i64
  %t2290 = alloca i64
  %t2291 = alloca i64
  %t2296 = alloca i64
  %t2303 = alloca i64
  %t2299 = alloca i64
  %t2307 = alloca i64
  %t2310 = alloca i64
  %t2312 = alloca i64
  %t2314 = alloca i64
  %t2315 = alloca i64
  %t2319 = alloca i64
  %t2322 = alloca i64
  %t2326 = alloca i64
  %t2327 = alloca i64
  %t2331 = alloca i64
  %t2333 = alloca i64
  %t2336 = alloca i64
  %t2338 = alloca i64
  %t2339 = alloca i64
  %t2343 = alloca i64
  %t2345 = alloca i64
  %t2348 = alloca i64
  %t2350 = alloca i64
  %t2352 = alloca i64
  %t2355 = alloca i64
  %t2356 = alloca i64
  %t2360 = alloca i64
  %t2363 = alloca i64
  %t2364 = alloca i64
  %t2367 = alloca i64
  %t2368 = alloca i64
  %t2372 = alloca i64
  %t2375 = alloca i64
  %t2376 = alloca i64
  %t2378 = alloca i64
  %t2381 = alloca i64
  %t2382 = alloca i64
  %t2386 = alloca i64
  %t2389 = alloca i64
  %t2390 = alloca i64
  store i64 %a64, ptr %t2288
  %r2289 = load i64, ptr %t2288
  store i64 %r2289, ptr %t2290
  store i64 -1, ptr %t2291
  %r2292 = load i64, ptr %t2290
  %r2293 = load i64, ptr %t2291
  %r2294 = icmp eq i64 %r2292, %r2293
  %r2295 = zext i1 %r2294 to i64
  store i64 %r2295, ptr %t2296
  %r2297 = load i64, ptr %t2296
  %r2298 = icmp ne i64 %r2297, 0
  store i64 zeroinitializer, ptr %t2299
  br i1 %r2298, label %L2300, label %L2302
L2300:
  store i64 0, ptr %t2303
  %r2304 = load i64, ptr %t2303
  ret i64 %r2304
L2305:
  store i64 0, ptr %t2299
  br label %L2302
L2302:
  %r2306 = load i64, ptr %t2288
  store i64 %r2306, ptr %t2307
  %r2308 = load i64, ptr %t2307
  %r2309 = call i64 @rt_sv_obj(i64 %r2308)
  store i64 %r2309, ptr %t2310
  %r2311 = load i64, ptr %t2310
  store i64 %r2311, ptr %t2312
  %r2313 = load i64, ptr %t2312
  store i64 %r2313, ptr %t2314
  store i64 16, ptr %t2315
  %r2316 = load i64, ptr %t2314
  %r2317 = load i64, ptr %t2315
  %r2318 = call i64 @rt_wadd(i64 %r2316, i64 %r2317, i64 7)
  store i64 %r2318, ptr %t2319
  %r2320 = load i64, ptr %t2319
  %r2321 = call i64 @rt_peek(i64 %r2320)
  store i64 %r2321, ptr %t2322
  %r2323 = load i64, ptr %t2322
  %r2324 = load i64, ptr %t2322
  call void @free(i64 %r2324)
  %r2325 = load i64, ptr %t2312
  store i64 %r2325, ptr %t2326
  store i64 16, ptr %t2327
  %r2328 = load i64, ptr %t2326
  %r2329 = load i64, ptr %t2327
  %r2330 = call i64 @rt_wadd(i64 %r2328, i64 %r2329, i64 7)
  store i64 %r2330, ptr %t2331
  %r2332 = load i64, ptr %t2331
  store i64 0, ptr %t2333
  %r2334 = load i64, ptr %t2333
  %r2335 = call i64 @rt_poke(i64 %r2332,i64 %r2334)
  store i64 %r2335, ptr %t2336
  %r2337 = load i64, ptr %t2312
  store i64 %r2337, ptr %t2338
  store i64 8, ptr %t2339
  %r2340 = load i64, ptr %t2338
  %r2341 = load i64, ptr %t2339
  %r2342 = call i64 @rt_wadd(i64 %r2340, i64 %r2341, i64 7)
  store i64 %r2342, ptr %t2343
  %r2344 = load i64, ptr %t2343
  store i64 -1, ptr %t2345
  %r2346 = load i64, ptr %t2345
  %r2347 = call i64 @rt_poke(i64 %r2344,i64 %r2346)
  store i64 %r2347, ptr %t2348
  %r2349 = load i64, ptr %t2312
  store i64 %r2349, ptr %t2350
  %r2351 = load i64, ptr %t2350
  store i64 3, ptr %t2352
  %r2353 = load i64, ptr %t2352
  %r2354 = call i64 @rt_st(i64 %r2353)
  store i64 %r2354, ptr %t2355
  store i64 1, ptr %t2356
  %r2357 = load i64, ptr %t2355
  %r2358 = load i64, ptr %t2356
  %r2359 = call i64 @rt_wsub(i64 %r2357, i64 %r2358, i64 7)
  store i64 %r2359, ptr %t2360
  %r2361 = load i64, ptr %t2360
  %r2362 = call i64 @rt_poke(i64 %r2351,i64 %r2361)
  store i64 %r2362, ptr %t2363
  store i64 3, ptr %t2364
  %r2365 = load i64, ptr %t2364
  %r2366 = load i64, ptr %t2288
  store i64 %r2366, ptr %t2367
  store i64 1, ptr %t2368
  %r2369 = load i64, ptr %t2367
  %r2370 = load i64, ptr %t2368
  %r2371 = call i64 @rt_wadd(i64 %r2369, i64 %r2370, i64 7)
  store i64 %r2371, ptr %t2372
  %r2373 = load i64, ptr %t2372
  %r2374 = call i64 @rt_set_st(i64 %r2365,i64 %r2373)
  store i64 %r2374, ptr %t2375
  store i64 4, ptr %t2376
  %r2377 = load i64, ptr %t2376
  store i64 4, ptr %t2378
  %r2379 = load i64, ptr %t2378
  %r2380 = call i64 @rt_st(i64 %r2379)
  store i64 %r2380, ptr %t2381
  store i64 1, ptr %t2382
  %r2383 = load i64, ptr %t2381
  %r2384 = load i64, ptr %t2382
  %r2385 = call i64 @rt_wsub(i64 %r2383, i64 %r2384, i64 7)
  store i64 %r2385, ptr %t2386
  %r2387 = load i64, ptr %t2386
  %r2388 = call i64 @rt_set_st(i64 %r2377,i64 %r2387)
  store i64 %r2388, ptr %t2389
  store i64 0, ptr %t2390
  %r2391 = load i64, ptr %t2390
  ret i64 %r2391
}
define i64 @rt_str_new() {
entry:
  %t2393 = alloca i64
  %r2392 = call i64 @rt_sv_handle()
  store i64 %r2392, ptr %t2393
  %r2394 = load i64, ptr %t2393
  ret i64 %r2394
}
define i64 @rt_str_copy(i64 %a65) {
entry:
  %t2395 = alloca i64
  %t2397 = alloca i64
  %t2400 = alloca i64
  %t2403 = alloca i64
  %t2405 = alloca i64
  %t2407 = alloca i64
  %t2409 = alloca i64
  %t2411 = alloca i64
  %t2412 = alloca i64
  %t2417 = alloca i64
  %t2425 = alloca i64
  %t2428 = alloca i64
  %t2430 = alloca i64
  %t2432 = alloca i64
  %t2435 = alloca i64
  %t2438 = alloca i64
  %t2440 = alloca i64
  %t2441 = alloca i64
  %t2445 = alloca i64
  %t2448 = alloca i64
  %t2451 = alloca i64
  %t2454 = alloca i64
  %t2455 = alloca i64
  %t2459 = alloca i64
  %t2462 = alloca i64
  %t2465 = alloca i64
  %t2471 = alloca i64
  %t2473 = alloca i64
  %t2476 = alloca i64
  %t2479 = alloca i64
  %t2420 = alloca i64
  %t2481 = alloca i64
  store i64 %a65, ptr %t2395
  %r2396 = load i64, ptr %t2395
  store i64 %r2396, ptr %t2397
  %r2398 = load i64, ptr %t2397
  %r2399 = call i64 @rt_sv_obj(i64 %r2398)
  store i64 %r2399, ptr %t2400
  %r2401 = load i64, ptr %t2400
  %r2402 = call i64 @rt_peek(i64 %r2401)
  store i64 %r2402, ptr %t2403
  %r2404 = load i64, ptr %t2403
  store i64 %r2404, ptr %t2405
  %r2406 = call i64 @rt_sv_handle()
  store i64 %r2406, ptr %t2407
  %r2408 = load i64, ptr %t2407
  store i64 %r2408, ptr %t2409
  %r2410 = load i64, ptr %t2405
  store i64 %r2410, ptr %t2411
  store i64 0, ptr %t2412
  %r2413 = load i64, ptr %t2411
  %r2414 = load i64, ptr %t2412
  %r2415 = icmp sgt i64 %r2413, %r2414
  %r2416 = zext i1 %r2415 to i64
  store i64 %r2416, ptr %t2417
  %r2418 = load i64, ptr %t2417
  %r2419 = icmp ne i64 %r2418, 0
  store i64 zeroinitializer, ptr %t2420
  br i1 %r2419, label %L2421, label %L2423
L2421:
  %r2424 = load i64, ptr %t2409
  store i64 %r2424, ptr %t2425
  %r2426 = load i64, ptr %t2425
  %r2427 = call i64 @rt_sv_obj(i64 %r2426)
  store i64 %r2427, ptr %t2428
  %r2429 = load i64, ptr %t2428
  store i64 %r2429, ptr %t2430
  %r2431 = load i64, ptr %t2430
  store i64 %r2431, ptr %t2432
  %r2433 = load i64, ptr %t2432
  %r2434 = load i64, ptr %t2405
  store i64 %r2434, ptr %t2435
  %r2436 = load i64, ptr %t2435
  %r2437 = call i64 @rt_s_reserve(i64 %r2433,i64 %r2436)
  store i64 %r2437, ptr %t2438
  %r2439 = load i64, ptr %t2430
  store i64 %r2439, ptr %t2440
  store i64 16, ptr %t2441
  %r2442 = load i64, ptr %t2440
  %r2443 = load i64, ptr %t2441
  %r2444 = call i64 @rt_wadd(i64 %r2442, i64 %r2443, i64 7)
  store i64 %r2444, ptr %t2445
  %r2446 = load i64, ptr %t2445
  %r2447 = call i64 @rt_peek(i64 %r2446)
  store i64 %r2447, ptr %t2448
  %r2449 = load i64, ptr %t2448
  %r2450 = load i64, ptr %t2395
  store i64 %r2450, ptr %t2451
  %r2452 = load i64, ptr %t2451
  %r2453 = call i64 @rt_sv_obj(i64 %r2452)
  store i64 %r2453, ptr %t2454
  store i64 16, ptr %t2455
  %r2456 = load i64, ptr %t2454
  %r2457 = load i64, ptr %t2455
  %r2458 = call i64 @rt_wadd(i64 %r2456, i64 %r2457, i64 7)
  store i64 %r2458, ptr %t2459
  %r2460 = load i64, ptr %t2459
  %r2461 = call i64 @rt_peek(i64 %r2460)
  store i64 %r2461, ptr %t2462
  %r2463 = load i64, ptr %t2462
  %r2464 = load i64, ptr %t2405
  store i64 %r2464, ptr %t2465
  %r2466 = load i64, ptr %t2465
  %r2467 = load i64, ptr %t2448
  %r2468 = load i64, ptr %t2462
  %r2469 = load i64, ptr %t2465
  %r2470 = call i64 @memcpy(i64 %r2467, i64 %r2468, i64 %r2469)
  store i64 %r2470, ptr %t2471
  %r2472 = load i64, ptr %t2430
  store i64 %r2472, ptr %t2473
  %r2474 = load i64, ptr %t2473
  %r2475 = load i64, ptr %t2405
  store i64 %r2475, ptr %t2476
  %r2477 = load i64, ptr %t2476
  %r2478 = call i64 @rt_poke(i64 %r2474,i64 %r2477)
  store i64 %r2478, ptr %t2479
  store i64 0, ptr %t2420
  br label %L2423
L2423:
  %r2480 = load i64, ptr %t2409
  store i64 %r2480, ptr %t2481
  %r2482 = load i64, ptr %t2481
  ret i64 %r2482
}
define i64 @rt_str_push_byte(i64 %a66,i64 %a67) {
entry:
  %t2483 = alloca i64
  %t2484 = alloca i64
  %t2486 = alloca i64
  %t2489 = alloca i64
  %t2491 = alloca i64
  %t2493 = alloca i64
  %t2496 = alloca i64
  %t2498 = alloca i64
  %t2500 = alloca i64
  %t2503 = alloca i64
  %t2504 = alloca i64
  %t2508 = alloca i64
  %t2511 = alloca i64
  %t2513 = alloca i64
  %t2514 = alloca i64
  %t2518 = alloca i64
  %t2521 = alloca i64
  %t2523 = alloca i64
  %t2527 = alloca i64
  %t2530 = alloca i64
  %t2533 = alloca i64
  %t2535 = alloca i64
  %t2538 = alloca i64
  %t2539 = alloca i64
  %t2543 = alloca i64
  %t2546 = alloca i64
  %t2547 = alloca i64
  store i64 %a66, ptr %t2483
  store i64 %a67, ptr %t2484
  %r2485 = load i64, ptr %t2483
  store i64 %r2485, ptr %t2486
  %r2487 = load i64, ptr %t2486
  %r2488 = call i64 @rt_sv_obj(i64 %r2487)
  store i64 %r2488, ptr %t2489
  %r2490 = load i64, ptr %t2489
  store i64 %r2490, ptr %t2491
  %r2492 = load i64, ptr %t2491
  store i64 %r2492, ptr %t2493
  %r2494 = load i64, ptr %t2493
  %r2495 = call i64 @rt_peek(i64 %r2494)
  store i64 %r2495, ptr %t2496
  %r2497 = load i64, ptr %t2496
  store i64 %r2497, ptr %t2498
  %r2499 = load i64, ptr %t2491
  store i64 %r2499, ptr %t2500
  %r2501 = load i64, ptr %t2500
  %r2502 = load i64, ptr %t2498
  store i64 %r2502, ptr %t2503
  store i64 1, ptr %t2504
  %r2505 = load i64, ptr %t2503
  %r2506 = load i64, ptr %t2504
  %r2507 = call i64 @rt_wadd(i64 %r2505, i64 %r2506, i64 7)
  store i64 %r2507, ptr %t2508
  %r2509 = load i64, ptr %t2508
  %r2510 = call i64 @rt_s_reserve(i64 %r2501,i64 %r2509)
  store i64 %r2510, ptr %t2511
  %r2512 = load i64, ptr %t2491
  store i64 %r2512, ptr %t2513
  store i64 16, ptr %t2514
  %r2515 = load i64, ptr %t2513
  %r2516 = load i64, ptr %t2514
  %r2517 = call i64 @rt_wadd(i64 %r2515, i64 %r2516, i64 7)
  store i64 %r2517, ptr %t2518
  %r2519 = load i64, ptr %t2518
  %r2520 = call i64 @rt_peek(i64 %r2519)
  store i64 %r2520, ptr %t2521
  %r2522 = load i64, ptr %t2498
  store i64 %r2522, ptr %t2523
  %r2524 = load i64, ptr %t2521
  %r2525 = load i64, ptr %t2523
  %r2526 = call i64 @rt_wadd(i64 %r2524, i64 %r2525, i64 7)
  store i64 %r2526, ptr %t2527
  %r2528 = load i64, ptr %t2527
  %r2529 = load i64, ptr %t2484
  store i64 %r2529, ptr %t2530
  %r2531 = load i64, ptr %t2530
  %r2532 = call i64 @rt_poke8(i64 %r2528,i64 %r2531)
  store i64 %r2532, ptr %t2533
  %r2534 = load i64, ptr %t2491
  store i64 %r2534, ptr %t2535
  %r2536 = load i64, ptr %t2535
  %r2537 = load i64, ptr %t2498
  store i64 %r2537, ptr %t2538
  store i64 1, ptr %t2539
  %r2540 = load i64, ptr %t2538
  %r2541 = load i64, ptr %t2539
  %r2542 = call i64 @rt_wadd(i64 %r2540, i64 %r2541, i64 7)
  store i64 %r2542, ptr %t2543
  %r2544 = load i64, ptr %t2543
  %r2545 = call i64 @rt_poke(i64 %r2536,i64 %r2544)
  store i64 %r2545, ptr %t2546
  store i64 0, ptr %t2547
  %r2548 = load i64, ptr %t2547
  ret i64 %r2548
}
define i64 @rt_str_push_char(i64 %a68,i64 %a69) {
entry:
  %t2549 = alloca i64
  %t2550 = alloca i64
  %t2552 = alloca i64
  %t2553 = alloca i64
  %t2558 = alloca i64
  %t2566 = alloca i64
  %t2569 = alloca i64
  %t2572 = alloca i64
  %t2574 = alloca i64
  %t2575 = alloca i64
  %t2580 = alloca i64
  %t2588 = alloca i64
  %t2590 = alloca i64
  %t2592 = alloca i64
  %t2593 = alloca i64
  %t2597 = alloca i64
  %t2601 = alloca i64
  %t2604 = alloca i64
  %t2606 = alloca i64
  %t2608 = alloca i64
  %t2610 = alloca i64
  %t2611 = alloca i64
  %t2615 = alloca i64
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
  %t2666 = alloca i64
  %t2670 = alloca i64
  %t2674 = alloca i64
  %t2677 = alloca i64
  %t2679 = alloca i64
  %t2681 = alloca i64
  %t2683 = alloca i64
  %t2684 = alloca i64
  %t2688 = alloca i64
  %t2692 = alloca i64
  %t2695 = alloca i64
  %t2697 = alloca i64
  %t2699 = alloca i64
  %t2701 = alloca i64
  %t2702 = alloca i64
  %t2706 = alloca i64
  %t2710 = alloca i64
  %t2713 = alloca i64
  %t2715 = alloca i64
  %t2717 = alloca i64
  %t2719 = alloca i64
  %t2720 = alloca i64
  %t2724 = alloca i64
  %t2725 = alloca i64
  %t2729 = alloca i64
  %t2733 = alloca i64
  %t2736 = alloca i64
  %t2738 = alloca i64
  %t2740 = alloca i64
  %t2742 = alloca i64
  %t2743 = alloca i64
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
  %t2774 = alloca i64
  %t2777 = alloca i64
  %t2633 = alloca i64
  %t2583 = alloca i64
  %t2561 = alloca i64
  %t2780 = alloca i64
  store i64 %a68, ptr %t2549
  store i64 %a69, ptr %t2550
  %r2551 = load i64, ptr %t2550
  store i64 %r2551, ptr %t2552
  store i64 128, ptr %t2553
  %r2554 = load i64, ptr %t2552
  %r2555 = load i64, ptr %t2553
  %r2556 = icmp slt i64 %r2554, %r2555
  %r2557 = zext i1 %r2556 to i64
  store i64 %r2557, ptr %t2558
  %r2559 = load i64, ptr %t2558
  %r2560 = icmp ne i64 %r2559, 0
  store i64 zeroinitializer, ptr %t2561
  br i1 %r2560, label %L2562, label %L2563
L2562:
  %r2565 = load i64, ptr %t2549
  store i64 %r2565, ptr %t2566
  %r2567 = load i64, ptr %t2566
  %r2568 = load i64, ptr %t2550
  store i64 %r2568, ptr %t2569
  %r2570 = load i64, ptr %t2569
  %r2571 = call i64 @rt_str_push_byte(i64 %r2567,i64 %r2570)
  store i64 %r2571, ptr %t2572
  store i64 0, ptr %t2561
  br label %L2564
L2563:
  %r2573 = load i64, ptr %t2550
  store i64 %r2573, ptr %t2574
  store i64 2048, ptr %t2575
  %r2576 = load i64, ptr %t2574
  %r2577 = load i64, ptr %t2575
  %r2578 = icmp slt i64 %r2576, %r2577
  %r2579 = zext i1 %r2578 to i64
  store i64 %r2579, ptr %t2580
  %r2581 = load i64, ptr %t2580
  %r2582 = icmp ne i64 %r2581, 0
  store i64 zeroinitializer, ptr %t2583
  br i1 %r2582, label %L2584, label %L2585
L2584:
  %r2587 = load i64, ptr %t2549
  store i64 %r2587, ptr %t2588
  %r2589 = load i64, ptr %t2588
  store i64 192, ptr %t2590
  %r2591 = load i64, ptr %t2550
  store i64 %r2591, ptr %t2592
  store i64 64, ptr %t2593
  %r2594 = load i64, ptr %t2592
  %r2595 = load i64, ptr %t2593
  %r2596 = call i64 @rt_wquotient(i64 %r2594, i64 %r2595, i64 7)
  store i64 %r2596, ptr %t2597
  %r2598 = load i64, ptr %t2590
  %r2599 = load i64, ptr %t2597
  %r2600 = call i64 @rt_wadd(i64 %r2598, i64 %r2599, i64 7)
  store i64 %r2600, ptr %t2601
  %r2602 = load i64, ptr %t2601
  %r2603 = call i64 @rt_str_push_byte(i64 %r2589,i64 %r2602)
  store i64 %r2603, ptr %t2604
  %r2605 = load i64, ptr %t2549
  store i64 %r2605, ptr %t2606
  %r2607 = load i64, ptr %t2606
  store i64 128, ptr %t2608
  %r2609 = load i64, ptr %t2550
  store i64 %r2609, ptr %t2610
  store i64 64, ptr %t2611
  %r2612 = load i64, ptr %t2610
  %r2613 = load i64, ptr %t2611
  %r2614 = call i64 @rt_wremainder(i64 %r2612, i64 %r2613, i64 7)
  store i64 %r2614, ptr %t2615
  %r2616 = load i64, ptr %t2608
  %r2617 = load i64, ptr %t2615
  %r2618 = call i64 @rt_wadd(i64 %r2616, i64 %r2617, i64 7)
  store i64 %r2618, ptr %t2619
  %r2620 = load i64, ptr %t2619
  %r2621 = call i64 @rt_str_push_byte(i64 %r2607,i64 %r2620)
  store i64 %r2621, ptr %t2622
  store i64 0, ptr %t2583
  br label %L2586
L2585:
  %r2623 = load i64, ptr %t2550
  store i64 %r2623, ptr %t2624
  store i64 65536, ptr %t2625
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
  %r2637 = load i64, ptr %t2549
  store i64 %r2637, ptr %t2638
  %r2639 = load i64, ptr %t2638
  store i64 224, ptr %t2640
  %r2641 = load i64, ptr %t2550
  store i64 %r2641, ptr %t2642
  store i64 4096, ptr %t2643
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
  %r2655 = load i64, ptr %t2549
  store i64 %r2655, ptr %t2656
  %r2657 = load i64, ptr %t2656
  store i64 128, ptr %t2658
  %r2659 = load i64, ptr %t2550
  store i64 %r2659, ptr %t2660
  store i64 64, ptr %t2661
  %r2662 = load i64, ptr %t2660
  %r2663 = load i64, ptr %t2661
  %r2664 = call i64 @rt_wquotient(i64 %r2662, i64 %r2663, i64 7)
  store i64 %r2664, ptr %t2665
  store i64 64, ptr %t2666
  %r2667 = load i64, ptr %t2665
  %r2668 = load i64, ptr %t2666
  %r2669 = call i64 @rt_wremainder(i64 %r2667, i64 %r2668, i64 7)
  store i64 %r2669, ptr %t2670
  %r2671 = load i64, ptr %t2658
  %r2672 = load i64, ptr %t2670
  %r2673 = call i64 @rt_wadd(i64 %r2671, i64 %r2672, i64 7)
  store i64 %r2673, ptr %t2674
  %r2675 = load i64, ptr %t2674
  %r2676 = call i64 @rt_str_push_byte(i64 %r2657,i64 %r2675)
  store i64 %r2676, ptr %t2677
  %r2678 = load i64, ptr %t2549
  store i64 %r2678, ptr %t2679
  %r2680 = load i64, ptr %t2679
  store i64 128, ptr %t2681
  %r2682 = load i64, ptr %t2550
  store i64 %r2682, ptr %t2683
  store i64 64, ptr %t2684
  %r2685 = load i64, ptr %t2683
  %r2686 = load i64, ptr %t2684
  %r2687 = call i64 @rt_wremainder(i64 %r2685, i64 %r2686, i64 7)
  store i64 %r2687, ptr %t2688
  %r2689 = load i64, ptr %t2681
  %r2690 = load i64, ptr %t2688
  %r2691 = call i64 @rt_wadd(i64 %r2689, i64 %r2690, i64 7)
  store i64 %r2691, ptr %t2692
  %r2693 = load i64, ptr %t2692
  %r2694 = call i64 @rt_str_push_byte(i64 %r2680,i64 %r2693)
  store i64 %r2694, ptr %t2695
  store i64 0, ptr %t2633
  br label %L2636
L2635:
  %r2696 = load i64, ptr %t2549
  store i64 %r2696, ptr %t2697
  %r2698 = load i64, ptr %t2697
  store i64 240, ptr %t2699
  %r2700 = load i64, ptr %t2550
  store i64 %r2700, ptr %t2701
  store i64 262144, ptr %t2702
  %r2703 = load i64, ptr %t2701
  %r2704 = load i64, ptr %t2702
  %r2705 = call i64 @rt_wquotient(i64 %r2703, i64 %r2704, i64 7)
  store i64 %r2705, ptr %t2706
  %r2707 = load i64, ptr %t2699
  %r2708 = load i64, ptr %t2706
  %r2709 = call i64 @rt_wadd(i64 %r2707, i64 %r2708, i64 7)
  store i64 %r2709, ptr %t2710
  %r2711 = load i64, ptr %t2710
  %r2712 = call i64 @rt_str_push_byte(i64 %r2698,i64 %r2711)
  store i64 %r2712, ptr %t2713
  %r2714 = load i64, ptr %t2549
  store i64 %r2714, ptr %t2715
  %r2716 = load i64, ptr %t2715
  store i64 128, ptr %t2717
  %r2718 = load i64, ptr %t2550
  store i64 %r2718, ptr %t2719
  store i64 4096, ptr %t2720
  %r2721 = load i64, ptr %t2719
  %r2722 = load i64, ptr %t2720
  %r2723 = call i64 @rt_wquotient(i64 %r2721, i64 %r2722, i64 7)
  store i64 %r2723, ptr %t2724
  store i64 64, ptr %t2725
  %r2726 = load i64, ptr %t2724
  %r2727 = load i64, ptr %t2725
  %r2728 = call i64 @rt_wremainder(i64 %r2726, i64 %r2727, i64 7)
  store i64 %r2728, ptr %t2729
  %r2730 = load i64, ptr %t2717
  %r2731 = load i64, ptr %t2729
  %r2732 = call i64 @rt_wadd(i64 %r2730, i64 %r2731, i64 7)
  store i64 %r2732, ptr %t2733
  %r2734 = load i64, ptr %t2733
  %r2735 = call i64 @rt_str_push_byte(i64 %r2716,i64 %r2734)
  store i64 %r2735, ptr %t2736
  %r2737 = load i64, ptr %t2549
  store i64 %r2737, ptr %t2738
  %r2739 = load i64, ptr %t2738
  store i64 128, ptr %t2740
  %r2741 = load i64, ptr %t2550
  store i64 %r2741, ptr %t2742
  store i64 64, ptr %t2743
  %r2744 = load i64, ptr %t2742
  %r2745 = load i64, ptr %t2743
  %r2746 = call i64 @rt_wquotient(i64 %r2744, i64 %r2745, i64 7)
  store i64 %r2746, ptr %t2747
  store i64 64, ptr %t2748
  %r2749 = load i64, ptr %t2747
  %r2750 = load i64, ptr %t2748
  %r2751 = call i64 @rt_wremainder(i64 %r2749, i64 %r2750, i64 7)
  store i64 %r2751, ptr %t2752
  %r2753 = load i64, ptr %t2740
  %r2754 = load i64, ptr %t2752
  %r2755 = call i64 @rt_wadd(i64 %r2753, i64 %r2754, i64 7)
  store i64 %r2755, ptr %t2756
  %r2757 = load i64, ptr %t2756
  %r2758 = call i64 @rt_str_push_byte(i64 %r2739,i64 %r2757)
  store i64 %r2758, ptr %t2759
  %r2760 = load i64, ptr %t2549
  store i64 %r2760, ptr %t2761
  %r2762 = load i64, ptr %t2761
  store i64 128, ptr %t2763
  %r2764 = load i64, ptr %t2550
  store i64 %r2764, ptr %t2765
  store i64 64, ptr %t2766
  %r2767 = load i64, ptr %t2765
  %r2768 = load i64, ptr %t2766
  %r2769 = call i64 @rt_wremainder(i64 %r2767, i64 %r2768, i64 7)
  store i64 %r2769, ptr %t2770
  %r2771 = load i64, ptr %t2763
  %r2772 = load i64, ptr %t2770
  %r2773 = call i64 @rt_wadd(i64 %r2771, i64 %r2772, i64 7)
  store i64 %r2773, ptr %t2774
  %r2775 = load i64, ptr %t2774
  %r2776 = call i64 @rt_str_push_byte(i64 %r2762,i64 %r2775)
  store i64 %r2776, ptr %t2777
  store i64 0, ptr %t2633
  br label %L2636
L2636:
  %r2778 = load i64, ptr %t2633
  store i64 %r2778, ptr %t2583
  br label %L2586
L2586:
  %r2779 = load i64, ptr %t2583
  store i64 %r2779, ptr %t2561
  br label %L2564
L2564:
  store i64 0, ptr %t2780
  %r2781 = load i64, ptr %t2780
  ret i64 %r2781
}
define i64 @rt_str_len(i64 %a70) {
entry:
  %t2782 = alloca i64
  %t2784 = alloca i64
  %t2787 = alloca i64
  %t2790 = alloca i64
  store i64 %a70, ptr %t2782
  %r2783 = load i64, ptr %t2782
  store i64 %r2783, ptr %t2784
  %r2785 = load i64, ptr %t2784
  %r2786 = call i64 @rt_sv_obj(i64 %r2785)
  store i64 %r2786, ptr %t2787
  %r2788 = load i64, ptr %t2787
  %r2789 = call i64 @rt_peek(i64 %r2788)
  store i64 %r2789, ptr %t2790
  %r2791 = load i64, ptr %t2790
  ret i64 %r2791
}
define i64 @rt_s_append(i64 %a71,i64 %a72,i64 %a73) {
entry:
  %t2792 = alloca i64
  %t2793 = alloca i64
  %t2794 = alloca i64
  %t2796 = alloca i64
  %t2799 = alloca i64
  %t2801 = alloca i64
  %t2803 = alloca i64
  %t2806 = alloca i64
  %t2808 = alloca i64
  %t2810 = alloca i64
  %t2811 = alloca i64
  %t2816 = alloca i64
  %t2824 = alloca i64
  %t2827 = alloca i64
  %t2829 = alloca i64
  %t2833 = alloca i64
  %t2836 = alloca i64
  %t2838 = alloca i64
  %t2839 = alloca i64
  %t2843 = alloca i64
  %t2846 = alloca i64
  %t2848 = alloca i64
  %t2852 = alloca i64
  %t2855 = alloca i64
  %t2858 = alloca i64
  %t2864 = alloca i64
  %t2819 = alloca i64
  %t2866 = alloca i64
  %t2869 = alloca i64
  %t2871 = alloca i64
  %t2875 = alloca i64
  %t2878 = alloca i64
  store i64 %a71, ptr %t2792
  store i64 %a72, ptr %t2793
  store i64 %a73, ptr %t2794
  %r2795 = load i64, ptr %t2792
  store i64 %r2795, ptr %t2796
  %r2797 = load i64, ptr %t2796
  %r2798 = call i64 @rt_sv_obj(i64 %r2797)
  store i64 %r2798, ptr %t2799
  %r2800 = load i64, ptr %t2799
  store i64 %r2800, ptr %t2801
  %r2802 = load i64, ptr %t2801
  store i64 %r2802, ptr %t2803
  %r2804 = load i64, ptr %t2803
  %r2805 = call i64 @rt_peek(i64 %r2804)
  store i64 %r2805, ptr %t2806
  %r2807 = load i64, ptr %t2806
  store i64 %r2807, ptr %t2808
  %r2809 = load i64, ptr %t2794
  store i64 %r2809, ptr %t2810
  store i64 0, ptr %t2811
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
  %r2823 = load i64, ptr %t2801
  store i64 %r2823, ptr %t2824
  %r2825 = load i64, ptr %t2824
  %r2826 = load i64, ptr %t2808
  store i64 %r2826, ptr %t2827
  %r2828 = load i64, ptr %t2794
  store i64 %r2828, ptr %t2829
  %r2830 = load i64, ptr %t2827
  %r2831 = load i64, ptr %t2829
  %r2832 = call i64 @rt_wadd(i64 %r2830, i64 %r2831, i64 7)
  store i64 %r2832, ptr %t2833
  %r2834 = load i64, ptr %t2833
  %r2835 = call i64 @rt_s_reserve(i64 %r2825,i64 %r2834)
  store i64 %r2835, ptr %t2836
  %r2837 = load i64, ptr %t2801
  store i64 %r2837, ptr %t2838
  store i64 16, ptr %t2839
  %r2840 = load i64, ptr %t2838
  %r2841 = load i64, ptr %t2839
  %r2842 = call i64 @rt_wadd(i64 %r2840, i64 %r2841, i64 7)
  store i64 %r2842, ptr %t2843
  %r2844 = load i64, ptr %t2843
  %r2845 = call i64 @rt_peek(i64 %r2844)
  store i64 %r2845, ptr %t2846
  %r2847 = load i64, ptr %t2808
  store i64 %r2847, ptr %t2848
  %r2849 = load i64, ptr %t2846
  %r2850 = load i64, ptr %t2848
  %r2851 = call i64 @rt_wadd(i64 %r2849, i64 %r2850, i64 7)
  store i64 %r2851, ptr %t2852
  %r2853 = load i64, ptr %t2852
  %r2854 = load i64, ptr %t2793
  store i64 %r2854, ptr %t2855
  %r2856 = load i64, ptr %t2855
  %r2857 = load i64, ptr %t2794
  store i64 %r2857, ptr %t2858
  %r2859 = load i64, ptr %t2858
  %r2860 = load i64, ptr %t2852
  %r2861 = load i64, ptr %t2855
  %r2862 = load i64, ptr %t2858
  %r2863 = call i64 @memcpy(i64 %r2860, i64 %r2861, i64 %r2862)
  store i64 %r2863, ptr %t2864
  store i64 0, ptr %t2819
  br label %L2822
L2822:
  %r2865 = load i64, ptr %t2801
  store i64 %r2865, ptr %t2866
  %r2867 = load i64, ptr %t2866
  %r2868 = load i64, ptr %t2808
  store i64 %r2868, ptr %t2869
  %r2870 = load i64, ptr %t2794
  store i64 %r2870, ptr %t2871
  %r2872 = load i64, ptr %t2869
  %r2873 = load i64, ptr %t2871
  %r2874 = call i64 @rt_wadd(i64 %r2872, i64 %r2873, i64 7)
  store i64 %r2874, ptr %t2875
  %r2876 = load i64, ptr %t2875
  %r2877 = call i64 @rt_poke(i64 %r2867,i64 %r2876)
  store i64 %r2877, ptr %t2878
  ret i64 0
}
define i64 @rt_str_push_handle(i64 %a74,i64 %a75) {
entry:
  %t2879 = alloca i64
  %t2880 = alloca i64
  %t2882 = alloca i64
  %t2885 = alloca i64
  %t2888 = alloca i64
  %t2890 = alloca i64
  %t2892 = alloca i64
  %t2895 = alloca i64
  %t2897 = alloca i64
  %t2899 = alloca i64
  %t2902 = alloca i64
  %t2904 = alloca i64
  %t2906 = alloca i64
  %t2907 = alloca i64
  %t2912 = alloca i64
  %t2920 = alloca i64
  %t2923 = alloca i64
  %t2925 = alloca i64
  %t2929 = alloca i64
  %t2932 = alloca i64
  %t2934 = alloca i64
  %t2935 = alloca i64
  %t2939 = alloca i64
  %t2942 = alloca i64
  %t2944 = alloca i64
  %t2948 = alloca i64
  %t2951 = alloca i64
  %t2954 = alloca i64
  %t2955 = alloca i64
  %t2959 = alloca i64
  %t2962 = alloca i64
  %t2965 = alloca i64
  %t2971 = alloca i64
  %t2915 = alloca i64
  %t2973 = alloca i64
  %t2976 = alloca i64
  %t2978 = alloca i64
  %t2982 = alloca i64
  %t2985 = alloca i64
  %t2986 = alloca i64
  store i64 %a74, ptr %t2879
  store i64 %a75, ptr %t2880
  %r2881 = load i64, ptr %t2880
  store i64 %r2881, ptr %t2882
  %r2883 = load i64, ptr %t2882
  %r2884 = call i64 @rt_sv_obj(i64 %r2883)
  store i64 %r2884, ptr %t2885
  %r2886 = load i64, ptr %t2885
  %r2887 = call i64 @rt_peek(i64 %r2886)
  store i64 %r2887, ptr %t2888
  %r2889 = load i64, ptr %t2888
  store i64 %r2889, ptr %t2890
  %r2891 = load i64, ptr %t2879
  store i64 %r2891, ptr %t2892
  %r2893 = load i64, ptr %t2892
  %r2894 = call i64 @rt_sv_obj(i64 %r2893)
  store i64 %r2894, ptr %t2895
  %r2896 = load i64, ptr %t2895
  store i64 %r2896, ptr %t2897
  %r2898 = load i64, ptr %t2897
  store i64 %r2898, ptr %t2899
  %r2900 = load i64, ptr %t2899
  %r2901 = call i64 @rt_peek(i64 %r2900)
  store i64 %r2901, ptr %t2902
  %r2903 = load i64, ptr %t2902
  store i64 %r2903, ptr %t2904
  %r2905 = load i64, ptr %t2890
  store i64 %r2905, ptr %t2906
  store i64 0, ptr %t2907
  %r2908 = load i64, ptr %t2906
  %r2909 = load i64, ptr %t2907
  %r2910 = icmp sgt i64 %r2908, %r2909
  %r2911 = zext i1 %r2910 to i64
  store i64 %r2911, ptr %t2912
  %r2913 = load i64, ptr %t2912
  %r2914 = icmp ne i64 %r2913, 0
  store i64 zeroinitializer, ptr %t2915
  br i1 %r2914, label %L2916, label %L2918
L2916:
  %r2919 = load i64, ptr %t2897
  store i64 %r2919, ptr %t2920
  %r2921 = load i64, ptr %t2920
  %r2922 = load i64, ptr %t2904
  store i64 %r2922, ptr %t2923
  %r2924 = load i64, ptr %t2890
  store i64 %r2924, ptr %t2925
  %r2926 = load i64, ptr %t2923
  %r2927 = load i64, ptr %t2925
  %r2928 = call i64 @rt_wadd(i64 %r2926, i64 %r2927, i64 7)
  store i64 %r2928, ptr %t2929
  %r2930 = load i64, ptr %t2929
  %r2931 = call i64 @rt_s_reserve(i64 %r2921,i64 %r2930)
  store i64 %r2931, ptr %t2932
  %r2933 = load i64, ptr %t2897
  store i64 %r2933, ptr %t2934
  store i64 16, ptr %t2935
  %r2936 = load i64, ptr %t2934
  %r2937 = load i64, ptr %t2935
  %r2938 = call i64 @rt_wadd(i64 %r2936, i64 %r2937, i64 7)
  store i64 %r2938, ptr %t2939
  %r2940 = load i64, ptr %t2939
  %r2941 = call i64 @rt_peek(i64 %r2940)
  store i64 %r2941, ptr %t2942
  %r2943 = load i64, ptr %t2904
  store i64 %r2943, ptr %t2944
  %r2945 = load i64, ptr %t2942
  %r2946 = load i64, ptr %t2944
  %r2947 = call i64 @rt_wadd(i64 %r2945, i64 %r2946, i64 7)
  store i64 %r2947, ptr %t2948
  %r2949 = load i64, ptr %t2948
  %r2950 = load i64, ptr %t2880
  store i64 %r2950, ptr %t2951
  %r2952 = load i64, ptr %t2951
  %r2953 = call i64 @rt_sv_obj(i64 %r2952)
  store i64 %r2953, ptr %t2954
  store i64 16, ptr %t2955
  %r2956 = load i64, ptr %t2954
  %r2957 = load i64, ptr %t2955
  %r2958 = call i64 @rt_wadd(i64 %r2956, i64 %r2957, i64 7)
  store i64 %r2958, ptr %t2959
  %r2960 = load i64, ptr %t2959
  %r2961 = call i64 @rt_peek(i64 %r2960)
  store i64 %r2961, ptr %t2962
  %r2963 = load i64, ptr %t2962
  %r2964 = load i64, ptr %t2890
  store i64 %r2964, ptr %t2965
  %r2966 = load i64, ptr %t2965
  %r2967 = load i64, ptr %t2948
  %r2968 = load i64, ptr %t2962
  %r2969 = load i64, ptr %t2965
  %r2970 = call i64 @memcpy(i64 %r2967, i64 %r2968, i64 %r2969)
  store i64 %r2970, ptr %t2971
  store i64 0, ptr %t2915
  br label %L2918
L2918:
  %r2972 = load i64, ptr %t2897
  store i64 %r2972, ptr %t2973
  %r2974 = load i64, ptr %t2973
  %r2975 = load i64, ptr %t2904
  store i64 %r2975, ptr %t2976
  %r2977 = load i64, ptr %t2890
  store i64 %r2977, ptr %t2978
  %r2979 = load i64, ptr %t2976
  %r2980 = load i64, ptr %t2978
  %r2981 = call i64 @rt_wadd(i64 %r2979, i64 %r2980, i64 7)
  store i64 %r2981, ptr %t2982
  %r2983 = load i64, ptr %t2982
  %r2984 = call i64 @rt_poke(i64 %r2974,i64 %r2983)
  store i64 %r2984, ptr %t2985
  store i64 0, ptr %t2986
  %r2987 = load i64, ptr %t2986
  ret i64 %r2987
}
define i64 @rt_str_push_cstr(i64 %a76,i64 %a77) {
entry:
  %t2988 = alloca i64
  %t2989 = alloca i64
  %t2990 = alloca i64
  %t2992 = alloca i64
  %t2997 = alloca i64
  %t2999 = alloca i64
  %t3003 = alloca i64
  %t3006 = alloca i64
  %t3007 = alloca i64
  %t3012 = alloca i64
  %t3015 = alloca i64
  %t3019 = alloca i64
  %t3022 = alloca i64
  %t3025 = alloca i64
  %t3028 = alloca i64
  %t3031 = alloca i64
  %t3032 = alloca i64
  store i64 %a76, ptr %t2988
  store i64 %a77, ptr %t2989
  store i64 0, ptr %t2990
  %r2991 = load i64, ptr %t2990
  store i64 %r2991, ptr %t2992
  br label %L2993
L2993:
  %r2996 = load i64, ptr %t2989
  store i64 %r2996, ptr %t2997
  %r2998 = load i64, ptr %t2992
  store i64 %r2998, ptr %t2999
  %r3000 = load i64, ptr %t2997
  %r3001 = load i64, ptr %t2999
  %r3002 = call i64 @rt_wadd(i64 %r3000, i64 %r3001, i64 7)
  store i64 %r3002, ptr %t3003
  %r3004 = load i64, ptr %t3003
  %r3005 = call i64 @rt_peek8(i64 %r3004)
  store i64 %r3005, ptr %t3006
  store i64 0, ptr %t3007
  %r3008 = load i64, ptr %t3006
  %r3009 = load i64, ptr %t3007
  %r3010 = icmp ne i64 %r3008, %r3009
  %r3011 = zext i1 %r3010 to i64
  store i64 %r3011, ptr %t3012
  %r3013 = load i64, ptr %t3012
  %r3014 = icmp ne i64 %r3013, 0
  br i1 %r3014, label %L2994, label %L2995
L2994:
  store i64 1, ptr %t3015
  %r3016 = load i64, ptr %t2992
  %r3017 = load i64, ptr %t3015
  %r3018 = call i64 @rt_wadd(i64 %r3016, i64 %r3017, i64 7)
  store i64 %r3018, ptr %t3019
  %r3020 = load i64, ptr %t3019
  store i64 %r3020, ptr %t2992
  br label %L2993
L2995:
  %r3021 = load i64, ptr %t2988
  store i64 %r3021, ptr %t3022
  %r3023 = load i64, ptr %t3022
  %r3024 = load i64, ptr %t2989
  store i64 %r3024, ptr %t3025
  %r3026 = load i64, ptr %t3025
  %r3027 = load i64, ptr %t2992
  store i64 %r3027, ptr %t3028
  %r3029 = load i64, ptr %t3028
  %r3030 = call i64 @rt_s_append(i64 %r3023,i64 %r3026,i64 %r3029)
  store i64 %r3030, ptr %t3031
  store i64 0, ptr %t3032
  %r3033 = load i64, ptr %t3032
  ret i64 %r3033
}
define i64 @rt_push_digits(i64 %a78,i64 %a79) {
entry:
  %t3034 = alloca i64
  %t3035 = alloca i64
  %t3037 = alloca i64
  %t3038 = alloca i64
  %t3043 = alloca i64
  %t3051 = alloca i64
  %t3054 = alloca i64
  %t3055 = alloca i64
  %t3059 = alloca i64
  %t3062 = alloca i64
  %t3046 = alloca i64
  %t3064 = alloca i64
  %t3066 = alloca i64
  %t3068 = alloca i64
  %t3069 = alloca i64
  %t3073 = alloca i64
  %t3077 = alloca i64
  %t3080 = alloca i64
  store i64 %a78, ptr %t3034
  store i64 %a79, ptr %t3035
  %r3036 = load i64, ptr %t3035
  store i64 %r3036, ptr %t3037
  store i64 10, ptr %t3038
  %r3039 = load i64, ptr %t3037
  %r3040 = load i64, ptr %t3038
  %r3041 = icmp sge i64 %r3039, %r3040
  %r3042 = zext i1 %r3041 to i64
  store i64 %r3042, ptr %t3043
  %r3044 = load i64, ptr %t3043
  %r3045 = icmp ne i64 %r3044, 0
  store i64 zeroinitializer, ptr %t3046
  br i1 %r3045, label %L3047, label %L3049
L3047:
  %r3050 = load i64, ptr %t3034
  store i64 %r3050, ptr %t3051
  %r3052 = load i64, ptr %t3051
  %r3053 = load i64, ptr %t3035
  store i64 %r3053, ptr %t3054
  store i64 10, ptr %t3055
  %r3056 = load i64, ptr %t3054
  %r3057 = load i64, ptr %t3055
  %r3058 = call i64 @rt_wquotient(i64 %r3056, i64 %r3057, i64 7)
  store i64 %r3058, ptr %t3059
  %r3060 = load i64, ptr %t3059
  %r3061 = call i64 @rt_push_digits(i64 %r3052,i64 %r3060)
  store i64 %r3061, ptr %t3062
  store i64 0, ptr %t3046
  br label %L3049
L3049:
  %r3063 = load i64, ptr %t3034
  store i64 %r3063, ptr %t3064
  %r3065 = load i64, ptr %t3064
  store i64 48, ptr %t3066
  %r3067 = load i64, ptr %t3035
  store i64 %r3067, ptr %t3068
  store i64 10, ptr %t3069
  %r3070 = load i64, ptr %t3068
  %r3071 = load i64, ptr %t3069
  %r3072 = call i64 @rt_wremainder(i64 %r3070, i64 %r3071, i64 7)
  store i64 %r3072, ptr %t3073
  %r3074 = load i64, ptr %t3066
  %r3075 = load i64, ptr %t3073
  %r3076 = call i64 @rt_wadd(i64 %r3074, i64 %r3075, i64 7)
  store i64 %r3076, ptr %t3077
  %r3078 = load i64, ptr %t3077
  %r3079 = call i64 @rt_str_push_byte(i64 %r3065,i64 %r3078)
  store i64 %r3079, ptr %t3080
  ret i64 0
}
define i64 @rt_push_digits_neg(i64 %a80,i64 %a81) {
entry:
  %t3081 = alloca i64
  %t3082 = alloca i64
  %t3084 = alloca i64
  %t3085 = alloca i64
  %t3090 = alloca i64
  %t3098 = alloca i64
  %t3101 = alloca i64
  %t3102 = alloca i64
  %t3106 = alloca i64
  %t3109 = alloca i64
  %t3093 = alloca i64
  %t3111 = alloca i64
  %t3113 = alloca i64
  %t3115 = alloca i64
  %t3116 = alloca i64
  %t3120 = alloca i64
  %t3124 = alloca i64
  %t3127 = alloca i64
  store i64 %a80, ptr %t3081
  store i64 %a81, ptr %t3082
  %r3083 = load i64, ptr %t3082
  store i64 %r3083, ptr %t3084
  store i64 -10, ptr %t3085
  %r3086 = load i64, ptr %t3084
  %r3087 = load i64, ptr %t3085
  %r3088 = icmp sle i64 %r3086, %r3087
  %r3089 = zext i1 %r3088 to i64
  store i64 %r3089, ptr %t3090
  %r3091 = load i64, ptr %t3090
  %r3092 = icmp ne i64 %r3091, 0
  store i64 zeroinitializer, ptr %t3093
  br i1 %r3092, label %L3094, label %L3096
L3094:
  %r3097 = load i64, ptr %t3081
  store i64 %r3097, ptr %t3098
  %r3099 = load i64, ptr %t3098
  %r3100 = load i64, ptr %t3082
  store i64 %r3100, ptr %t3101
  store i64 10, ptr %t3102
  %r3103 = load i64, ptr %t3101
  %r3104 = load i64, ptr %t3102
  %r3105 = call i64 @rt_wquotient(i64 %r3103, i64 %r3104, i64 7)
  store i64 %r3105, ptr %t3106
  %r3107 = load i64, ptr %t3106
  %r3108 = call i64 @rt_push_digits_neg(i64 %r3099,i64 %r3107)
  store i64 %r3108, ptr %t3109
  store i64 0, ptr %t3093
  br label %L3096
L3096:
  %r3110 = load i64, ptr %t3081
  store i64 %r3110, ptr %t3111
  %r3112 = load i64, ptr %t3111
  store i64 48, ptr %t3113
  %r3114 = load i64, ptr %t3082
  store i64 %r3114, ptr %t3115
  store i64 10, ptr %t3116
  %r3117 = load i64, ptr %t3115
  %r3118 = load i64, ptr %t3116
  %r3119 = call i64 @rt_wremainder(i64 %r3117, i64 %r3118, i64 7)
  store i64 %r3119, ptr %t3120
  %r3121 = load i64, ptr %t3113
  %r3122 = load i64, ptr %t3120
  %r3123 = call i64 @rt_wsub(i64 %r3121, i64 %r3122, i64 7)
  store i64 %r3123, ptr %t3124
  %r3125 = load i64, ptr %t3124
  %r3126 = call i64 @rt_str_push_byte(i64 %r3112,i64 %r3125)
  store i64 %r3126, ptr %t3127
  ret i64 0
}
define i64 @rt_push_digits_unsigned(i64 %a82,i64 %a83) {
entry:
  %t3128 = alloca i64
  %t3129 = alloca i64
  %t3131 = alloca i64
  %t3132 = alloca i64
  %t3137 = alloca i64
  %t3145 = alloca i64
  %t3148 = alloca i64
  %t3151 = alloca i64
  %t3140 = alloca i64
  %t3154 = alloca i64
  %t3158 = alloca i64
  %t3160 = alloca i64
  %t3162 = alloca i64
  %t3166 = alloca i64
  %t3168 = alloca i64
  %t3170 = alloca i64
  %t3173 = alloca i64
  %t3176 = alloca i64
  %t3178 = alloca i64
  %t3180 = alloca i64
  %t3182 = alloca i64
  %t3186 = alloca i64
  %t3189 = alloca i64
  store i64 %a82, ptr %t3128
  store i64 %a83, ptr %t3129
  %r3130 = load i64, ptr %t3129
  store i64 %r3130, ptr %t3131
  store i64 0, ptr %t3132
  %r3133 = load i64, ptr %t3131
  %r3134 = load i64, ptr %t3132
  %r3135 = icmp sge i64 %r3133, %r3134
  %r3136 = zext i1 %r3135 to i64
  store i64 %r3136, ptr %t3137
  %r3138 = load i64, ptr %t3137
  %r3139 = icmp ne i64 %r3138, 0
  store i64 zeroinitializer, ptr %t3140
  br i1 %r3139, label %L3141, label %L3143
L3141:
  %r3144 = load i64, ptr %t3128
  store i64 %r3144, ptr %t3145
  %r3146 = load i64, ptr %t3145
  %r3147 = load i64, ptr %t3129
  store i64 %r3147, ptr %t3148
  %r3149 = load i64, ptr %t3148
  %r3150 = call i64 @rt_push_digits(i64 %r3146,i64 %r3149)
  store i64 %r3150, ptr %t3151
  ret i64 0
L3152:
  store i64 0, ptr %t3140
  br label %L3143
L3143:
  %r3153 = load i64, ptr %t3129
  store i64 %r3153, ptr %t3154
  %r3155 = load i64, ptr %t3154
  %r3156 = load i64, ptr %t3154
  %r3157 = call i64 @tr_udiv10(i64 %r3156)
  store i64 %r3157, ptr %t3158
  %r3159 = load i64, ptr %t3158
  store i64 %r3159, ptr %t3160
  %r3161 = load i64, ptr %t3129
  store i64 %r3161, ptr %t3162
  %r3163 = load i64, ptr %t3162
  %r3164 = load i64, ptr %t3162
  %r3165 = call i64 @tr_urem10(i64 %r3164)
  store i64 %r3165, ptr %t3166
  %r3167 = load i64, ptr %t3166
  store i64 %r3167, ptr %t3168
  %r3169 = load i64, ptr %t3128
  store i64 %r3169, ptr %t3170
  %r3171 = load i64, ptr %t3170
  %r3172 = load i64, ptr %t3160
  store i64 %r3172, ptr %t3173
  %r3174 = load i64, ptr %t3173
  %r3175 = call i64 @rt_push_digits(i64 %r3171,i64 %r3174)
  store i64 %r3175, ptr %t3176
  %r3177 = load i64, ptr %t3128
  store i64 %r3177, ptr %t3178
  %r3179 = load i64, ptr %t3178
  store i64 48, ptr %t3180
  %r3181 = load i64, ptr %t3168
  store i64 %r3181, ptr %t3182
  %r3183 = load i64, ptr %t3180
  %r3184 = load i64, ptr %t3182
  %r3185 = call i64 @rt_wadd(i64 %r3183, i64 %r3184, i64 7)
  store i64 %r3185, ptr %t3186
  %r3187 = load i64, ptr %t3186
  %r3188 = call i64 @rt_str_push_byte(i64 %r3179,i64 %r3187)
  store i64 %r3188, ptr %t3189
  ret i64 0
}
define i64 @rt_push_float(i64 %a84,i64 %a85,i64 %a86) {
entry:
  %t3190 = alloca i64
  %t3191 = alloca i64
  %t3192 = alloca i64
  %t3194 = alloca i64
  %t3196 = alloca i64
  %t3198 = alloca i64
  %t3199 = alloca i64
  %t3204 = alloca i64
  %t3212 = alloca i64
  %t3216 = alloca i64
  %t3207 = alloca i64
  %t3219 = alloca i64
  %t3223 = alloca i64
  %t3225 = alloca i64
  %t3227 = alloca i64
  %t3228 = alloca i64
  %t3233 = alloca i64
  %t3241 = alloca i64
  %t3243 = alloca i64
  %t3246 = alloca i64
  %t3248 = alloca i64
  %t3250 = alloca i64
  %t3253 = alloca i64
  %t3255 = alloca i64
  %t3257 = alloca i64
  %t3260 = alloca i64
  %t3236 = alloca i64
  %t3263 = alloca i64
  %t3264 = alloca i64
  %t3269 = alloca i64
  %t3277 = alloca i64
  %t3279 = alloca i64
  %t3282 = alloca i64
  %t3272 = alloca i64
  %t3284 = alloca i64
  %t3285 = alloca i64
  %t3290 = alloca i64
  %t3298 = alloca i64
  %t3300 = alloca i64
  %t3303 = alloca i64
  %t3305 = alloca i64
  %t3307 = alloca i64
  %t3310 = alloca i64
  %t3312 = alloca i64
  %t3314 = alloca i64
  %t3317 = alloca i64
  %t3293 = alloca i64
  %t3319 = alloca i64
  %t3321 = alloca i64
  %t3324 = alloca i64
  %t3326 = alloca i64
  %t3327 = alloca i64
  %t3329 = alloca i64
  %t3330 = alloca i64
  %t3332 = alloca i64
  %t3337 = alloca i64
  %t3341 = alloca i64
  %t3343 = alloca i64
  %t3346 = alloca i64
  %t3349 = alloca i64
  %t3356 = alloca i64
  %t3358 = alloca i64
  %t3362 = alloca i64
  %t3364 = alloca i64
  %t3366 = alloca i64
  %t3369 = alloca i64
  %t3372 = alloca i64
  %t3378 = alloca i64
  %t3380 = alloca i64
  %t3382 = alloca i64
  %t3383 = alloca i64
  %t3388 = alloca i64
  %t3390 = alloca i64
  %t3396 = alloca i64
  %t3397 = alloca i64
  %t3402 = alloca i64
  %t3410 = alloca i64
  %t3412 = alloca i64
  %t3416 = alloca i64
  %t3406 = alloca i64
  %t3419 = alloca i64
  %t3422 = alloca i64
  %t3425 = alloca i64
  %t3427 = alloca i64
  store i64 %a84, ptr %t3190
  store i64 %a85, ptr %t3191
  store i64 %a86, ptr %t3192
  %r3193 = load i64, ptr %t3191
  store i64 %r3193, ptr %t3194
  %r3195 = load i64, ptr %t3194
  store i64 %r3195, ptr %t3196
  %r3197 = load i64, ptr %t3192
  store i64 %r3197, ptr %t3198
  store i64 0, ptr %t3199
  %r3200 = load i64, ptr %t3198
  %r3201 = load i64, ptr %t3199
  %r3202 = icmp ne i64 %r3200, %r3201
  %r3203 = zext i1 %r3202 to i64
  store i64 %r3203, ptr %t3204
  %r3205 = load i64, ptr %t3204
  %r3206 = icmp ne i64 %r3205, 0
  store i64 zeroinitializer, ptr %t3207
  br i1 %r3206, label %L3208, label %L3210
L3208:
  %r3211 = load i64, ptr %t3191
  store i64 %r3211, ptr %t3212
  %r3213 = load i64, ptr %t3212
  %r3214 = load i64, ptr %t3212
  %r3215 = call i64 @tr_fwiden(i64 %r3214)
  store i64 %r3215, ptr %t3216
  %r3217 = load i64, ptr %t3216
  store i64 %r3217, ptr %t3196
  store i64 0, ptr %t3207
  br label %L3210
L3210:
  %r3218 = load i64, ptr %t3196
  store i64 %r3218, ptr %t3219
  %r3220 = load i64, ptr %t3219
  %r3221 = load i64, ptr %t3219
  %r3222 = call i64 @tr_fclass(i64 %r3221)
  store i64 %r3222, ptr %t3223
  %r3224 = load i64, ptr %t3223
  store i64 %r3224, ptr %t3225
  %r3226 = load i64, ptr %t3225
  store i64 %r3226, ptr %t3227
  store i64 1, ptr %t3228
  %r3229 = load i64, ptr %t3227
  %r3230 = load i64, ptr %t3228
  %r3231 = icmp eq i64 %r3229, %r3230
  %r3232 = zext i1 %r3231 to i64
  store i64 %r3232, ptr %t3233
  %r3234 = load i64, ptr %t3233
  %r3235 = icmp ne i64 %r3234, 0
  store i64 zeroinitializer, ptr %t3236
  br i1 %r3235, label %L3237, label %L3239
L3237:
  %r3240 = load i64, ptr %t3190
  store i64 %r3240, ptr %t3241
  %r3242 = load i64, ptr %t3241
  store i64 78, ptr %t3243
  %r3244 = load i64, ptr %t3243
  %r3245 = call i64 @rt_str_push_byte(i64 %r3242,i64 %r3244)
  store i64 %r3245, ptr %t3246
  %r3247 = load i64, ptr %t3190
  store i64 %r3247, ptr %t3248
  %r3249 = load i64, ptr %t3248
  store i64 97, ptr %t3250
  %r3251 = load i64, ptr %t3250
  %r3252 = call i64 @rt_str_push_byte(i64 %r3249,i64 %r3251)
  store i64 %r3252, ptr %t3253
  %r3254 = load i64, ptr %t3190
  store i64 %r3254, ptr %t3255
  %r3256 = load i64, ptr %t3255
  store i64 78, ptr %t3257
  %r3258 = load i64, ptr %t3257
  %r3259 = call i64 @rt_str_push_byte(i64 %r3256,i64 %r3258)
  store i64 %r3259, ptr %t3260
  ret i64 0
L3261:
  store i64 0, ptr %t3236
  br label %L3239
L3239:
  %r3262 = load i64, ptr %t3225
  store i64 %r3262, ptr %t3263
  store i64 3, ptr %t3264
  %r3265 = load i64, ptr %t3263
  %r3266 = load i64, ptr %t3264
  %r3267 = icmp eq i64 %r3265, %r3266
  %r3268 = zext i1 %r3267 to i64
  store i64 %r3268, ptr %t3269
  %r3270 = load i64, ptr %t3269
  %r3271 = icmp ne i64 %r3270, 0
  store i64 zeroinitializer, ptr %t3272
  br i1 %r3271, label %L3273, label %L3275
L3273:
  %r3276 = load i64, ptr %t3190
  store i64 %r3276, ptr %t3277
  %r3278 = load i64, ptr %t3277
  store i64 45, ptr %t3279
  %r3280 = load i64, ptr %t3279
  %r3281 = call i64 @rt_str_push_byte(i64 %r3278,i64 %r3280)
  store i64 %r3281, ptr %t3282
  store i64 0, ptr %t3272
  br label %L3275
L3275:
  %r3283 = load i64, ptr %t3225
  store i64 %r3283, ptr %t3284
  store i64 2, ptr %t3285
  %r3286 = load i64, ptr %t3284
  %r3287 = load i64, ptr %t3285
  %r3288 = icmp sge i64 %r3286, %r3287
  %r3289 = zext i1 %r3288 to i64
  store i64 %r3289, ptr %t3290
  %r3291 = load i64, ptr %t3290
  %r3292 = icmp ne i64 %r3291, 0
  store i64 zeroinitializer, ptr %t3293
  br i1 %r3292, label %L3294, label %L3296
L3294:
  %r3297 = load i64, ptr %t3190
  store i64 %r3297, ptr %t3298
  %r3299 = load i64, ptr %t3298
  store i64 105, ptr %t3300
  %r3301 = load i64, ptr %t3300
  %r3302 = call i64 @rt_str_push_byte(i64 %r3299,i64 %r3301)
  store i64 %r3302, ptr %t3303
  %r3304 = load i64, ptr %t3190
  store i64 %r3304, ptr %t3305
  %r3306 = load i64, ptr %t3305
  store i64 110, ptr %t3307
  %r3308 = load i64, ptr %t3307
  %r3309 = call i64 @rt_str_push_byte(i64 %r3306,i64 %r3308)
  store i64 %r3309, ptr %t3310
  %r3311 = load i64, ptr %t3190
  store i64 %r3311, ptr %t3312
  %r3313 = load i64, ptr %t3312
  store i64 102, ptr %t3314
  %r3315 = load i64, ptr %t3314
  %r3316 = call i64 @rt_str_push_byte(i64 %r3313,i64 %r3315)
  store i64 %r3316, ptr %t3317
  ret i64 0
L3318:
  store i64 0, ptr %t3293
  br label %L3296
L3296:
  store i64 0, ptr %t3319
  %r3320 = load i64, ptr %t3319
  store i64 48, ptr %t3321
  %r3322 = load i64, ptr %t3321
  %r3323 = call i64 @rt_resize(i64 %r3320,i64 %r3322)
  store i64 %r3323, ptr %t3324
  %r3325 = load i64, ptr %t3324
  store i64 %r3325, ptr %t3326
  store i64 1, ptr %t3327
  %r3328 = load i64, ptr %t3327
  store i64 %r3328, ptr %t3329
  store i64 1, ptr %t3330
  %r3331 = load i64, ptr %t3330
  store i64 %r3331, ptr %t3332
  br label %L3333
L3333:
  %r3336 = load i64, ptr %t3332
  store i64 %r3336, ptr %t3337
  %r3338 = load i64, ptr %t3337
  %r3339 = icmp ne i64 %r3338, 0
  br i1 %r3339, label %L3334, label %L3335
L3334:
  %r3340 = load i64, ptr %t3326
  store i64 %r3340, ptr %t3341
  %r3342 = load i64, ptr %t3341
  store i64 48, ptr %t3343
  %r3344 = load i64, ptr %t3343
  %r3345 = load i64, ptr %t3329
  store i64 %r3345, ptr %t3346
  %r3347 = load i64, ptr %t3346
  %r3348 = load i64, ptr %t3196
  store i64 %r3348, ptr %t3349
  %r3350 = load i64, ptr %t3349
  %r3351 = load i64, ptr %t3341
  %r3352 = load i64, ptr %t3343
  %r3353 = load i64, ptr %t3346
  %r3354 = load i64, ptr %t3349
  %r3355 = call i64 @tr_fmt_g(i64 %r3351, i64 %r3352, i64 %r3353, i64 %r3354)
  store i64 %r3355, ptr %t3356
  %r3357 = load i64, ptr %t3326
  store i64 %r3357, ptr %t3358
  %r3359 = load i64, ptr %t3358
  %r3360 = load i64, ptr %t3358
  %r3361 = call i64 @tr_strtod(i64 %r3360)
  store i64 %r3361, ptr %t3362
  %r3363 = load i64, ptr %t3362
  store i64 %r3363, ptr %t3364
  %r3365 = load i64, ptr %t3364
  store i64 %r3365, ptr %t3366
  %r3367 = load i64, ptr %t3366
  %r3368 = load i64, ptr %t3196
  store i64 %r3368, ptr %t3369
  %r3370 = load i64, ptr %t3369
  %r3371 = load i64, ptr %t3192
  store i64 %r3371, ptr %t3372
  %r3373 = load i64, ptr %t3372
  %r3374 = load i64, ptr %t3366
  %r3375 = load i64, ptr %t3369
  %r3376 = load i64, ptr %t3372
  %r3377 = call i64 @tr_fsame(i64 %r3374, i64 %r3375, i64 %r3376)
  store i64 %r3377, ptr %t3378
  %r3379 = load i64, ptr %t3378
  store i64 %r3379, ptr %t3380
  %r3381 = load i64, ptr %t3380
  store i64 %r3381, ptr %t3382
  store i64 0, ptr %t3383
  %r3384 = load i64, ptr %t3382
  %r3385 = load i64, ptr %t3383
  %r3386 = icmp ne i64 %r3384, %r3385
  %r3387 = zext i1 %r3386 to i64
  store i64 %r3387, ptr %t3388
  %r3389 = load i64, ptr %t3388
  store i64 %r3389, ptr %t3390
  %r3391 = load i64, ptr %t3390
  %r3392 = icmp ne i64 %r3391, 0
  br i1 %r3392, label %L3394, label %L3393
L3393:
  %r3395 = load i64, ptr %t3329
  store i64 %r3395, ptr %t3396
  store i64 17, ptr %t3397
  %r3398 = load i64, ptr %t3396
  %r3399 = load i64, ptr %t3397
  %r3400 = icmp sge i64 %r3398, %r3399
  %r3401 = zext i1 %r3400 to i64
  store i64 %r3401, ptr %t3402
  %r3403 = load i64, ptr %t3402
  store i64 %r3403, ptr %t3390
  br label %L3394
L3394:
  %r3404 = load i64, ptr %t3390
  %r3405 = icmp ne i64 %r3404, 0
  store i64 zeroinitializer, ptr %t3406
  br i1 %r3405, label %L3407, label %L3408
L3407:
  store i64 0, ptr %t3410
  %r3411 = load i64, ptr %t3410
  store i64 %r3411, ptr %t3332
  store i64 0, ptr %t3406
  br label %L3409
L3408:
  store i64 1, ptr %t3412
  %r3413 = load i64, ptr %t3329
  %r3414 = load i64, ptr %t3412
  %r3415 = call i64 @rt_wadd(i64 %r3413, i64 %r3414, i64 7)
  store i64 %r3415, ptr %t3416
  %r3417 = load i64, ptr %t3416
  store i64 %r3417, ptr %t3329
  store i64 0, ptr %t3406
  br label %L3409
L3409:
  br label %L3333
L3335:
  %r3418 = load i64, ptr %t3190
  store i64 %r3418, ptr %t3419
  %r3420 = load i64, ptr %t3419
  %r3421 = load i64, ptr %t3326
  store i64 %r3421, ptr %t3422
  %r3423 = load i64, ptr %t3422
  %r3424 = call i64 @rt_str_push_cstr(i64 %r3420,i64 %r3423)
  store i64 %r3424, ptr %t3425
  %r3426 = load i64, ptr %t3326
  store i64 %r3426, ptr %t3427
  %r3428 = load i64, ptr %t3427
  %r3429 = load i64, ptr %t3427
  call void @free(i64 %r3429)
  ret i64 0
}
define i64 @rt_str_push_value(i64 %a87,i64 %a88,i64 %a89) {
entry:
  %t3430 = alloca i64
  %t3431 = alloca i64
  %t3432 = alloca i64
  %t3434 = alloca i64
  %t3435 = alloca i64
  %t3440 = alloca i64
  %t3448 = alloca i64
  %t3451 = alloca i64
  %t3454 = alloca i64
  %t3443 = alloca i64
  %t3458 = alloca i64
  %t3459 = alloca i64
  %t3464 = alloca i64
  %t3472 = alloca i64
  %t3475 = alloca i64
  %t3478 = alloca i64
  %t3467 = alloca i64
  %t3482 = alloca i64
  %t3483 = alloca i64
  %t3488 = alloca i64
  %t3496 = alloca i64
  %t3497 = alloca i64
  %t3502 = alloca i64
  %t3510 = alloca i64
  %t3512 = alloca i64
  %t3515 = alloca i64
  %t3517 = alloca i64
  %t3519 = alloca i64
  %t3522 = alloca i64
  %t3524 = alloca i64
  %t3526 = alloca i64
  %t3529 = alloca i64
  %t3531 = alloca i64
  %t3533 = alloca i64
  %t3536 = alloca i64
  %t3538 = alloca i64
  %t3540 = alloca i64
  %t3543 = alloca i64
  %t3545 = alloca i64
  %t3547 = alloca i64
  %t3550 = alloca i64
  %t3552 = alloca i64
  %t3554 = alloca i64
  %t3557 = alloca i64
  %t3559 = alloca i64
  %t3561 = alloca i64
  %t3564 = alloca i64
  %t3566 = alloca i64
  %t3568 = alloca i64
  %t3571 = alloca i64
  %t3505 = alloca i64
  %t3572 = alloca i64
  %t3491 = alloca i64
  %t3576 = alloca i64
  %t3577 = alloca i64
  %t3582 = alloca i64
  %t3590 = alloca i64
  %t3593 = alloca i64
  %t3596 = alloca i64
  %t3597 = alloca i64
  %t3585 = alloca i64
  %t3601 = alloca i64
  %t3602 = alloca i64
  %t3607 = alloca i64
  %t3615 = alloca i64
  %t3618 = alloca i64
  %t3620 = alloca i64
  %t3623 = alloca i64
  %t3624 = alloca i64
  %t3610 = alloca i64
  %t3628 = alloca i64
  %t3629 = alloca i64
  %t3634 = alloca i64
  %t3642 = alloca i64
  %t3645 = alloca i64
  %t3647 = alloca i64
  %t3650 = alloca i64
  %t3651 = alloca i64
  %t3637 = alloca i64
  %t3655 = alloca i64
  %t3656 = alloca i64
  %t3661 = alloca i64
  %t3669 = alloca i64
  %t3671 = alloca i64
  %t3674 = alloca i64
  %t3676 = alloca i64
  %t3679 = alloca i64
  %t3682 = alloca i64
  %t3683 = alloca i64
  %t3664 = alloca i64
  %t3687 = alloca i64
  %t3690 = alloca i64
  %t3693 = alloca i64
  %t3694 = alloca i64
  store i64 %a87, ptr %t3430
  store i64 %a88, ptr %t3431
  store i64 %a89, ptr %t3432
  %r3433 = load i64, ptr %t3431
  store i64 %r3433, ptr %t3434
  store i64 3, ptr %t3435
  %r3436 = load i64, ptr %t3434
  %r3437 = load i64, ptr %t3435
  %r3438 = icmp eq i64 %r3436, %r3437
  %r3439 = zext i1 %r3438 to i64
  store i64 %r3439, ptr %t3440
  %r3441 = load i64, ptr %t3440
  %r3442 = icmp ne i64 %r3441, 0
  store i64 zeroinitializer, ptr %t3443
  br i1 %r3442, label %L3444, label %L3446
L3444:
  %r3447 = load i64, ptr %t3430
  store i64 %r3447, ptr %t3448
  %r3449 = load i64, ptr %t3448
  %r3450 = load i64, ptr %t3432
  store i64 %r3450, ptr %t3451
  %r3452 = load i64, ptr %t3451
  %r3453 = call i64 @rt_str_push_handle(i64 %r3449,i64 %r3452)
  store i64 %r3453, ptr %t3454
  %r3455 = load i64, ptr %t3454
  ret i64 %r3455
L3456:
  store i64 0, ptr %t3443
  br label %L3446
L3446:
  %r3457 = load i64, ptr %t3431
  store i64 %r3457, ptr %t3458
  store i64 2, ptr %t3459
  %r3460 = load i64, ptr %t3458
  %r3461 = load i64, ptr %t3459
  %r3462 = icmp eq i64 %r3460, %r3461
  %r3463 = zext i1 %r3462 to i64
  store i64 %r3463, ptr %t3464
  %r3465 = load i64, ptr %t3464
  %r3466 = icmp ne i64 %r3465, 0
  store i64 zeroinitializer, ptr %t3467
  br i1 %r3466, label %L3468, label %L3470
L3468:
  %r3471 = load i64, ptr %t3430
  store i64 %r3471, ptr %t3472
  %r3473 = load i64, ptr %t3472
  %r3474 = load i64, ptr %t3432
  store i64 %r3474, ptr %t3475
  %r3476 = load i64, ptr %t3475
  %r3477 = call i64 @rt_str_push_char(i64 %r3473,i64 %r3476)
  store i64 %r3477, ptr %t3478
  %r3479 = load i64, ptr %t3478
  ret i64 %r3479
L3480:
  store i64 0, ptr %t3467
  br label %L3470
L3470:
  %r3481 = load i64, ptr %t3431
  store i64 %r3481, ptr %t3482
  store i64 1, ptr %t3483
  %r3484 = load i64, ptr %t3482
  %r3485 = load i64, ptr %t3483
  %r3486 = icmp eq i64 %r3484, %r3485
  %r3487 = zext i1 %r3486 to i64
  store i64 %r3487, ptr %t3488
  %r3489 = load i64, ptr %t3488
  %r3490 = icmp ne i64 %r3489, 0
  store i64 zeroinitializer, ptr %t3491
  br i1 %r3490, label %L3492, label %L3494
L3492:
  %r3495 = load i64, ptr %t3432
  store i64 %r3495, ptr %t3496
  store i64 0, ptr %t3497
  %r3498 = load i64, ptr %t3496
  %r3499 = load i64, ptr %t3497
  %r3500 = icmp ne i64 %r3498, %r3499
  %r3501 = zext i1 %r3500 to i64
  store i64 %r3501, ptr %t3502
  %r3503 = load i64, ptr %t3502
  %r3504 = icmp ne i64 %r3503, 0
  store i64 zeroinitializer, ptr %t3505
  br i1 %r3504, label %L3506, label %L3507
L3506:
  %r3509 = load i64, ptr %t3430
  store i64 %r3509, ptr %t3510
  %r3511 = load i64, ptr %t3510
  store i64 116, ptr %t3512
  %r3513 = load i64, ptr %t3512
  %r3514 = call i64 @rt_str_push_byte(i64 %r3511,i64 %r3513)
  store i64 %r3514, ptr %t3515
  %r3516 = load i64, ptr %t3430
  store i64 %r3516, ptr %t3517
  %r3518 = load i64, ptr %t3517
  store i64 114, ptr %t3519
  %r3520 = load i64, ptr %t3519
  %r3521 = call i64 @rt_str_push_byte(i64 %r3518,i64 %r3520)
  store i64 %r3521, ptr %t3522
  %r3523 = load i64, ptr %t3430
  store i64 %r3523, ptr %t3524
  %r3525 = load i64, ptr %t3524
  store i64 117, ptr %t3526
  %r3527 = load i64, ptr %t3526
  %r3528 = call i64 @rt_str_push_byte(i64 %r3525,i64 %r3527)
  store i64 %r3528, ptr %t3529
  %r3530 = load i64, ptr %t3430
  store i64 %r3530, ptr %t3531
  %r3532 = load i64, ptr %t3531
  store i64 101, ptr %t3533
  %r3534 = load i64, ptr %t3533
  %r3535 = call i64 @rt_str_push_byte(i64 %r3532,i64 %r3534)
  store i64 %r3535, ptr %t3536
  store i64 0, ptr %t3505
  br label %L3508
L3507:
  %r3537 = load i64, ptr %t3430
  store i64 %r3537, ptr %t3538
  %r3539 = load i64, ptr %t3538
  store i64 102, ptr %t3540
  %r3541 = load i64, ptr %t3540
  %r3542 = call i64 @rt_str_push_byte(i64 %r3539,i64 %r3541)
  store i64 %r3542, ptr %t3543
  %r3544 = load i64, ptr %t3430
  store i64 %r3544, ptr %t3545
  %r3546 = load i64, ptr %t3545
  store i64 97, ptr %t3547
  %r3548 = load i64, ptr %t3547
  %r3549 = call i64 @rt_str_push_byte(i64 %r3546,i64 %r3548)
  store i64 %r3549, ptr %t3550
  %r3551 = load i64, ptr %t3430
  store i64 %r3551, ptr %t3552
  %r3553 = load i64, ptr %t3552
  store i64 108, ptr %t3554
  %r3555 = load i64, ptr %t3554
  %r3556 = call i64 @rt_str_push_byte(i64 %r3553,i64 %r3555)
  store i64 %r3556, ptr %t3557
  %r3558 = load i64, ptr %t3430
  store i64 %r3558, ptr %t3559
  %r3560 = load i64, ptr %t3559
  store i64 115, ptr %t3561
  %r3562 = load i64, ptr %t3561
  %r3563 = call i64 @rt_str_push_byte(i64 %r3560,i64 %r3562)
  store i64 %r3563, ptr %t3564
  %r3565 = load i64, ptr %t3430
  store i64 %r3565, ptr %t3566
  %r3567 = load i64, ptr %t3566
  store i64 101, ptr %t3568
  %r3569 = load i64, ptr %t3568
  %r3570 = call i64 @rt_str_push_byte(i64 %r3567,i64 %r3569)
  store i64 %r3570, ptr %t3571
  store i64 0, ptr %t3505
  br label %L3508
L3508:
  store i64 0, ptr %t3572
  %r3573 = load i64, ptr %t3572
  ret i64 %r3573
L3574:
  store i64 0, ptr %t3491
  br label %L3494
L3494:
  %r3575 = load i64, ptr %t3431
  store i64 %r3575, ptr %t3576
  store i64 111, ptr %t3577
  %r3578 = load i64, ptr %t3576
  %r3579 = load i64, ptr %t3577
  %r3580 = icmp eq i64 %r3578, %r3579
  %r3581 = zext i1 %r3580 to i64
  store i64 %r3581, ptr %t3582
  %r3583 = load i64, ptr %t3582
  %r3584 = icmp ne i64 %r3583, 0
  store i64 zeroinitializer, ptr %t3585
  br i1 %r3584, label %L3586, label %L3588
L3586:
  %r3589 = load i64, ptr %t3430
  store i64 %r3589, ptr %t3590
  %r3591 = load i64, ptr %t3590
  %r3592 = load i64, ptr %t3432
  store i64 %r3592, ptr %t3593
  %r3594 = load i64, ptr %t3593
  %r3595 = call i64 @rt_push_digits_unsigned(i64 %r3591,i64 %r3594)
  store i64 %r3595, ptr %t3596
  store i64 0, ptr %t3597
  %r3598 = load i64, ptr %t3597
  ret i64 %r3598
L3599:
  store i64 0, ptr %t3585
  br label %L3588
L3588:
  %r3600 = load i64, ptr %t3431
  store i64 %r3600, ptr %t3601
  store i64 112, ptr %t3602
  %r3603 = load i64, ptr %t3601
  %r3604 = load i64, ptr %t3602
  %r3605 = icmp eq i64 %r3603, %r3604
  %r3606 = zext i1 %r3605 to i64
  store i64 %r3606, ptr %t3607
  %r3608 = load i64, ptr %t3607
  %r3609 = icmp ne i64 %r3608, 0
  store i64 zeroinitializer, ptr %t3610
  br i1 %r3609, label %L3611, label %L3613
L3611:
  %r3614 = load i64, ptr %t3430
  store i64 %r3614, ptr %t3615
  %r3616 = load i64, ptr %t3615
  %r3617 = load i64, ptr %t3432
  store i64 %r3617, ptr %t3618
  %r3619 = load i64, ptr %t3618
  store i64 1, ptr %t3620
  %r3621 = load i64, ptr %t3620
  %r3622 = call i64 @rt_push_float(i64 %r3616,i64 %r3619,i64 %r3621)
  store i64 %r3622, ptr %t3623
  store i64 0, ptr %t3624
  %r3625 = load i64, ptr %t3624
  ret i64 %r3625
L3626:
  store i64 0, ptr %t3610
  br label %L3613
L3613:
  %r3627 = load i64, ptr %t3431
  store i64 %r3627, ptr %t3628
  store i64 113, ptr %t3629
  %r3630 = load i64, ptr %t3628
  %r3631 = load i64, ptr %t3629
  %r3632 = icmp eq i64 %r3630, %r3631
  %r3633 = zext i1 %r3632 to i64
  store i64 %r3633, ptr %t3634
  %r3635 = load i64, ptr %t3634
  %r3636 = icmp ne i64 %r3635, 0
  store i64 zeroinitializer, ptr %t3637
  br i1 %r3636, label %L3638, label %L3640
L3638:
  %r3641 = load i64, ptr %t3430
  store i64 %r3641, ptr %t3642
  %r3643 = load i64, ptr %t3642
  %r3644 = load i64, ptr %t3432
  store i64 %r3644, ptr %t3645
  %r3646 = load i64, ptr %t3645
  store i64 0, ptr %t3647
  %r3648 = load i64, ptr %t3647
  %r3649 = call i64 @rt_push_float(i64 %r3643,i64 %r3646,i64 %r3648)
  store i64 %r3649, ptr %t3650
  store i64 0, ptr %t3651
  %r3652 = load i64, ptr %t3651
  ret i64 %r3652
L3653:
  store i64 0, ptr %t3637
  br label %L3640
L3640:
  %r3654 = load i64, ptr %t3432
  store i64 %r3654, ptr %t3655
  store i64 0, ptr %t3656
  %r3657 = load i64, ptr %t3655
  %r3658 = load i64, ptr %t3656
  %r3659 = icmp slt i64 %r3657, %r3658
  %r3660 = zext i1 %r3659 to i64
  store i64 %r3660, ptr %t3661
  %r3662 = load i64, ptr %t3661
  %r3663 = icmp ne i64 %r3662, 0
  store i64 zeroinitializer, ptr %t3664
  br i1 %r3663, label %L3665, label %L3667
L3665:
  %r3668 = load i64, ptr %t3430
  store i64 %r3668, ptr %t3669
  %r3670 = load i64, ptr %t3669
  store i64 45, ptr %t3671
  %r3672 = load i64, ptr %t3671
  %r3673 = call i64 @rt_str_push_byte(i64 %r3670,i64 %r3672)
  store i64 %r3673, ptr %t3674
  %r3675 = load i64, ptr %t3430
  store i64 %r3675, ptr %t3676
  %r3677 = load i64, ptr %t3676
  %r3678 = load i64, ptr %t3432
  store i64 %r3678, ptr %t3679
  %r3680 = load i64, ptr %t3679
  %r3681 = call i64 @rt_push_digits_neg(i64 %r3677,i64 %r3680)
  store i64 %r3681, ptr %t3682
  store i64 0, ptr %t3683
  %r3684 = load i64, ptr %t3683
  ret i64 %r3684
L3685:
  store i64 0, ptr %t3664
  br label %L3667
L3667:
  %r3686 = load i64, ptr %t3430
  store i64 %r3686, ptr %t3687
  %r3688 = load i64, ptr %t3687
  %r3689 = load i64, ptr %t3432
  store i64 %r3689, ptr %t3690
  %r3691 = load i64, ptr %t3690
  %r3692 = call i64 @rt_push_digits(i64 %r3688,i64 %r3691)
  store i64 %r3692, ptr %t3693
  store i64 0, ptr %t3694
  %r3695 = load i64, ptr %t3694
  ret i64 %r3695
}
define i64 @rt_str_equal(i64 %a90,i64 %a91) {
entry:
  %t3696 = alloca i64
  %t3697 = alloca i64
  %t3699 = alloca i64
  %t3702 = alloca i64
  %t3704 = alloca i64
  %t3706 = alloca i64
  %t3709 = alloca i64
  %t3711 = alloca i64
  %t3713 = alloca i64
  %t3716 = alloca i64
  %t3718 = alloca i64
  %t3720 = alloca i64
  %t3722 = alloca i64
  %t3725 = alloca i64
  %t3730 = alloca i64
  %t3737 = alloca i64
  %t3733 = alloca i64
  %t3741 = alloca i64
  %t3742 = alloca i64
  %t3747 = alloca i64
  %t3754 = alloca i64
  %t3750 = alloca i64
  %t3758 = alloca i64
  %t3759 = alloca i64
  %t3763 = alloca i64
  %t3766 = alloca i64
  %t3769 = alloca i64
  %t3770 = alloca i64
  %t3774 = alloca i64
  %t3777 = alloca i64
  %t3780 = alloca i64
  %t3787 = alloca i64
  %t3789 = alloca i64
  %t3791 = alloca i64
  %t3792 = alloca i64
  %t3797 = alloca i64
  %t3804 = alloca i64
  %t3800 = alloca i64
  %t3807 = alloca i64
  store i64 %a90, ptr %t3696
  store i64 %a91, ptr %t3697
  %r3698 = load i64, ptr %t3696
  store i64 %r3698, ptr %t3699
  %r3700 = load i64, ptr %t3699
  %r3701 = call i64 @rt_sv_obj(i64 %r3700)
  store i64 %r3701, ptr %t3702
  %r3703 = load i64, ptr %t3702
  store i64 %r3703, ptr %t3704
  %r3705 = load i64, ptr %t3697
  store i64 %r3705, ptr %t3706
  %r3707 = load i64, ptr %t3706
  %r3708 = call i64 @rt_sv_obj(i64 %r3707)
  store i64 %r3708, ptr %t3709
  %r3710 = load i64, ptr %t3709
  store i64 %r3710, ptr %t3711
  %r3712 = load i64, ptr %t3704
  store i64 %r3712, ptr %t3713
  %r3714 = load i64, ptr %t3713
  %r3715 = call i64 @rt_peek(i64 %r3714)
  store i64 %r3715, ptr %t3716
  %r3717 = load i64, ptr %t3716
  store i64 %r3717, ptr %t3718
  %r3719 = load i64, ptr %t3718
  store i64 %r3719, ptr %t3720
  %r3721 = load i64, ptr %t3711
  store i64 %r3721, ptr %t3722
  %r3723 = load i64, ptr %t3722
  %r3724 = call i64 @rt_peek(i64 %r3723)
  store i64 %r3724, ptr %t3725
  %r3726 = load i64, ptr %t3720
  %r3727 = load i64, ptr %t3725
  %r3728 = icmp ne i64 %r3726, %r3727
  %r3729 = zext i1 %r3728 to i64
  store i64 %r3729, ptr %t3730
  %r3731 = load i64, ptr %t3730
  %r3732 = icmp ne i64 %r3731, 0
  store i64 zeroinitializer, ptr %t3733
  br i1 %r3732, label %L3734, label %L3736
L3734:
  store i64 0, ptr %t3737
  %r3738 = load i64, ptr %t3737
  ret i64 %r3738
L3739:
  store i64 0, ptr %t3733
  br label %L3736
L3736:
  %r3740 = load i64, ptr %t3718
  store i64 %r3740, ptr %t3741
  store i64 0, ptr %t3742
  %r3743 = load i64, ptr %t3741
  %r3744 = load i64, ptr %t3742
  %r3745 = icmp eq i64 %r3743, %r3744
  %r3746 = zext i1 %r3745 to i64
  store i64 %r3746, ptr %t3747
  %r3748 = load i64, ptr %t3747
  %r3749 = icmp ne i64 %r3748, 0
  store i64 zeroinitializer, ptr %t3750
  br i1 %r3749, label %L3751, label %L3753
L3751:
  store i64 1, ptr %t3754
  %r3755 = load i64, ptr %t3754
  ret i64 %r3755
L3756:
  store i64 0, ptr %t3750
  br label %L3753
L3753:
  %r3757 = load i64, ptr %t3704
  store i64 %r3757, ptr %t3758
  store i64 16, ptr %t3759
  %r3760 = load i64, ptr %t3758
  %r3761 = load i64, ptr %t3759
  %r3762 = call i64 @rt_wadd(i64 %r3760, i64 %r3761, i64 7)
  store i64 %r3762, ptr %t3763
  %r3764 = load i64, ptr %t3763
  %r3765 = call i64 @rt_peek(i64 %r3764)
  store i64 %r3765, ptr %t3766
  %r3767 = load i64, ptr %t3766
  %r3768 = load i64, ptr %t3711
  store i64 %r3768, ptr %t3769
  store i64 16, ptr %t3770
  %r3771 = load i64, ptr %t3769
  %r3772 = load i64, ptr %t3770
  %r3773 = call i64 @rt_wadd(i64 %r3771, i64 %r3772, i64 7)
  store i64 %r3773, ptr %t3774
  %r3775 = load i64, ptr %t3774
  %r3776 = call i64 @rt_peek(i64 %r3775)
  store i64 %r3776, ptr %t3777
  %r3778 = load i64, ptr %t3777
  %r3779 = load i64, ptr %t3718
  store i64 %r3779, ptr %t3780
  %r3781 = load i64, ptr %t3780
  %r3782 = load i64, ptr %t3766
  %r3783 = load i64, ptr %t3777
  %r3784 = load i64, ptr %t3780
  %r3785 = call i32 @memcmp(i64 %r3782, i64 %r3783, i64 %r3784)
  %r3786 = sext i32 %r3785 to i64
  store i64 %r3786, ptr %t3787
  %r3788 = load i64, ptr %t3787
  store i64 %r3788, ptr %t3789
  %r3790 = load i64, ptr %t3789
  store i64 %r3790, ptr %t3791
  store i64 0, ptr %t3792
  %r3793 = load i64, ptr %t3791
  %r3794 = load i64, ptr %t3792
  %r3795 = icmp eq i64 %r3793, %r3794
  %r3796 = zext i1 %r3795 to i64
  store i64 %r3796, ptr %t3797
  %r3798 = load i64, ptr %t3797
  %r3799 = icmp ne i64 %r3798, 0
  store i64 zeroinitializer, ptr %t3800
  br i1 %r3799, label %L3801, label %L3803
L3801:
  store i64 1, ptr %t3804
  %r3805 = load i64, ptr %t3804
  ret i64 %r3805
L3806:
  store i64 0, ptr %t3800
  br label %L3803
L3803:
  store i64 0, ptr %t3807
  %r3808 = load i64, ptr %t3807
  ret i64 %r3808
}
define i64 @rt_str_say(i64 %a92) {
entry:
  %t3809 = alloca i64
  %t3811 = alloca i64
  %t3814 = alloca i64
  %t3816 = alloca i64
  %t3818 = alloca i64
  %t3821 = alloca i64
  %t3823 = alloca i64
  %t3825 = alloca i64
  %t3826 = alloca i64
  %t3830 = alloca i64
  %t3833 = alloca i64
  %t3835 = alloca i64
  %t3836 = alloca i64
  %t3838 = alloca i64
  %t3843 = alloca i64
  %t3845 = alloca i64
  %t3850 = alloca i64
  %t3854 = alloca i64
  %t3856 = alloca i64
  %t3860 = alloca i64
  %t3863 = alloca i64
  %t3866 = alloca i64
  %t3867 = alloca i64
  %t3871 = alloca i64
  %t3873 = alloca i64
  %t3876 = alloca i64
  %t3877 = alloca i64
  store i64 %a92, ptr %t3809
  %r3810 = load i64, ptr %t3809
  store i64 %r3810, ptr %t3811
  %r3812 = load i64, ptr %t3811
  %r3813 = call i64 @rt_sv_obj(i64 %r3812)
  store i64 %r3813, ptr %t3814
  %r3815 = load i64, ptr %t3814
  store i64 %r3815, ptr %t3816
  %r3817 = load i64, ptr %t3816
  store i64 %r3817, ptr %t3818
  %r3819 = load i64, ptr %t3818
  %r3820 = call i64 @rt_peek(i64 %r3819)
  store i64 %r3820, ptr %t3821
  %r3822 = load i64, ptr %t3821
  store i64 %r3822, ptr %t3823
  %r3824 = load i64, ptr %t3816
  store i64 %r3824, ptr %t3825
  store i64 16, ptr %t3826
  %r3827 = load i64, ptr %t3825
  %r3828 = load i64, ptr %t3826
  %r3829 = call i64 @rt_wadd(i64 %r3827, i64 %r3828, i64 7)
  store i64 %r3829, ptr %t3830
  %r3831 = load i64, ptr %t3830
  %r3832 = call i64 @rt_peek(i64 %r3831)
  store i64 %r3832, ptr %t3833
  %r3834 = load i64, ptr %t3833
  store i64 %r3834, ptr %t3835
  store i64 0, ptr %t3836
  %r3837 = load i64, ptr %t3836
  store i64 %r3837, ptr %t3838
  br label %L3839
L3839:
  %r3842 = load i64, ptr %t3838
  store i64 %r3842, ptr %t3843
  %r3844 = load i64, ptr %t3823
  store i64 %r3844, ptr %t3845
  %r3846 = load i64, ptr %t3843
  %r3847 = load i64, ptr %t3845
  %r3848 = icmp slt i64 %r3846, %r3847
  %r3849 = zext i1 %r3848 to i64
  store i64 %r3849, ptr %t3850
  %r3851 = load i64, ptr %t3850
  %r3852 = icmp ne i64 %r3851, 0
  br i1 %r3852, label %L3840, label %L3841
L3840:
  %r3853 = load i64, ptr %t3835
  store i64 %r3853, ptr %t3854
  %r3855 = load i64, ptr %t3838
  store i64 %r3855, ptr %t3856
  %r3857 = load i64, ptr %t3854
  %r3858 = load i64, ptr %t3856
  %r3859 = call i64 @rt_wadd(i64 %r3857, i64 %r3858, i64 7)
  store i64 %r3859, ptr %t3860
  %r3861 = load i64, ptr %t3860
  %r3862 = call i64 @rt_peek8(i64 %r3861)
  store i64 %r3862, ptr %t3863
  %r3864 = load i64, ptr %t3863
  %r3865 = call i64 @rt_out(i64 %r3864)
  store i64 %r3865, ptr %t3866
  store i64 1, ptr %t3867
  %r3868 = load i64, ptr %t3838
  %r3869 = load i64, ptr %t3867
  %r3870 = call i64 @rt_wadd(i64 %r3868, i64 %r3869, i64 7)
  store i64 %r3870, ptr %t3871
  %r3872 = load i64, ptr %t3871
  store i64 %r3872, ptr %t3838
  br label %L3839
L3841:
  store i64 10, ptr %t3873
  %r3874 = load i64, ptr %t3873
  %r3875 = call i64 @rt_out(i64 %r3874)
  store i64 %r3875, ptr %t3876
  store i64 0, ptr %t3877
  %r3878 = load i64, ptr %t3877
  ret i64 %r3878
}
define i64 @rt_display(i64 %a93,i64 %a94) {
entry:
  %t3879 = alloca i64
  %t3880 = alloca i64
  %t3882 = alloca i64
  %t3884 = alloca i64
  %t3886 = alloca i64
  %t3889 = alloca i64
  %t3892 = alloca i64
  %t3895 = alloca i64
  %t3897 = alloca i64
  %t3900 = alloca i64
  %t3902 = alloca i64
  %t3905 = alloca i64
  %t3906 = alloca i64
  store i64 %a93, ptr %t3879
  store i64 %a94, ptr %t3880
  %r3881 = call i64 @rt_str_new()
  store i64 %r3881, ptr %t3882
  %r3883 = load i64, ptr %t3882
  store i64 %r3883, ptr %t3884
  %r3885 = load i64, ptr %t3884
  store i64 %r3885, ptr %t3886
  %r3887 = load i64, ptr %t3886
  %r3888 = load i64, ptr %t3880
  store i64 %r3888, ptr %t3889
  %r3890 = load i64, ptr %t3889
  %r3891 = load i64, ptr %t3879
  store i64 %r3891, ptr %t3892
  %r3893 = load i64, ptr %t3892
  %r3894 = call i64 @rt_str_push_value(i64 %r3887,i64 %r3890,i64 %r3893)
  store i64 %r3894, ptr %t3895
  %r3896 = load i64, ptr %t3884
  store i64 %r3896, ptr %t3897
  %r3898 = load i64, ptr %t3897
  %r3899 = call i64 @rt_str_say(i64 %r3898)
  store i64 %r3899, ptr %t3900
  %r3901 = load i64, ptr %t3884
  store i64 %r3901, ptr %t3902
  %r3903 = load i64, ptr %t3902
  %r3904 = call i64 @rt_str_free(i64 %r3903)
  store i64 %r3904, ptr %t3905
  store i64 0, ptr %t3906
  %r3907 = load i64, ptr %t3906
  ret i64 %r3907
}
define i64 @rt_v_slot(i64 %a95) {
entry:
  %t3908 = alloca i64
  %t3909 = alloca i64
  %t3912 = alloca i64
  %t3914 = alloca i64
  %t3915 = alloca i64
  %t3919 = alloca i64
  %t3923 = alloca i64
  store i64 %a95, ptr %t3908
  store i64 5, ptr %t3909
  %r3910 = load i64, ptr %t3909
  %r3911 = call i64 @rt_st(i64 %r3910)
  store i64 %r3911, ptr %t3912
  %r3913 = load i64, ptr %t3908
  store i64 %r3913, ptr %t3914
  store i64 32, ptr %t3915
  %r3916 = load i64, ptr %t3914
  %r3917 = load i64, ptr %t3915
  %r3918 = call i64 @rt_wmul(i64 %r3916, i64 %r3917, i64 7)
  store i64 %r3918, ptr %t3919
  %r3920 = load i64, ptr %t3912
  %r3921 = load i64, ptr %t3919
  %r3922 = call i64 @rt_wadd(i64 %r3920, i64 %r3921, i64 7)
  store i64 %r3922, ptr %t3923
  %r3924 = load i64, ptr %t3923
  ret i64 %r3924
}
define i64 @rt_vec_new() {
entry:
  %t3925 = alloca i64
  %t3927 = alloca i64
  %t3930 = alloca i64
  %t3931 = alloca i64
  %t3935 = alloca i64
  %t3938 = alloca i64
  %t3939 = alloca i64
  %t3942 = alloca i64
  %t3943 = alloca i64
  %t3947 = alloca i64
  %t3949 = alloca i64
  %t3951 = alloca i64
  %t3952 = alloca i64
  %t3957 = alloca i64
  %t3965 = alloca i64
  %t3968 = alloca i64
  %t3970 = alloca i64
  %t3971 = alloca i64
  %t3974 = alloca i64
  %t3977 = alloca i64
  %t3978 = alloca i64
  %t3982 = alloca i64
  %t3985 = alloca i64
  %t3987 = alloca i64
  %t3989 = alloca i64
  %t3992 = alloca i64
  %t3994 = alloca i64
  %t3995 = alloca i64
  %t3999 = alloca i64
  %t4001 = alloca i64
  %t4004 = alloca i64
  %t4006 = alloca i64
  %t4007 = alloca i64
  %t4011 = alloca i64
  %t4013 = alloca i64
  %t4016 = alloca i64
  %t4018 = alloca i64
  %t4019 = alloca i64
  %t4023 = alloca i64
  %t4025 = alloca i64
  %t4028 = alloca i64
  %t4030 = alloca i64
  %t3960 = alloca i64
  %t4033 = alloca i64
  %t4036 = alloca i64
  %t4037 = alloca i64
  %t4040 = alloca i64
  %t4045 = alloca i64
  %t4052 = alloca i64
  %t4055 = alloca i64
  %t4056 = alloca i64
  %t4060 = alloca i64
  %t4062 = alloca i64
  %t4063 = alloca i64
  %t4066 = alloca i64
  %t4067 = alloca i64
  %t4072 = alloca i64
  %t4079 = alloca i64
  %t4075 = alloca i64
  %t4082 = alloca i64
  %t4084 = alloca i64
  %t4085 = alloca i64
  %t4089 = alloca i64
  %t4094 = alloca i64
  %t4102 = alloca i64
  %t4097 = alloca i64
  %t4103 = alloca i64
  %t4105 = alloca i64
  %t4108 = alloca i64
  %t4111 = alloca i64
  %t4112 = alloca i64
  %t4116 = alloca i64
  %t4119 = alloca i64
  %t4122 = alloca i64
  %t4123 = alloca i64
  %t4126 = alloca i64
  %t4129 = alloca i64
  %t4048 = alloca i64
  %t4130 = alloca i64
  %t4133 = alloca i64
  %t4135 = alloca i64
  %t4137 = alloca i64
  %t4140 = alloca i64
  %t4142 = alloca i64
  %t4144 = alloca i64
  %t4146 = alloca i64
  %t4149 = alloca i64
  %t4151 = alloca i64
  %t4152 = alloca i64
  %t4156 = alloca i64
  %t4158 = alloca i64
  %t4161 = alloca i64
  %t4163 = alloca i64
  %t4164 = alloca i64
  %t4168 = alloca i64
  %t4170 = alloca i64
  %t4173 = alloca i64
  %t4175 = alloca i64
  %t4176 = alloca i64
  %t4180 = alloca i64
  %t4182 = alloca i64
  %t4185 = alloca i64
  %t4186 = alloca i64
  %t4189 = alloca i64
  %t4190 = alloca i64
  %t4194 = alloca i64
  %t4197 = alloca i64
  %t4199 = alloca i64
  store i64 9, ptr %t3925
  %r3926 = load i64, ptr %t3925
  store i64 9, ptr %t3927
  %r3928 = load i64, ptr %t3927
  %r3929 = call i64 @rt_st(i64 %r3928)
  store i64 %r3929, ptr %t3930
  store i64 1, ptr %t3931
  %r3932 = load i64, ptr %t3930
  %r3933 = load i64, ptr %t3931
  %r3934 = call i64 @rt_wadd(i64 %r3932, i64 %r3933, i64 7)
  store i64 %r3934, ptr %t3935
  %r3936 = load i64, ptr %t3935
  %r3937 = call i64 @rt_set_st(i64 %r3926,i64 %r3936)
  store i64 %r3937, ptr %t3938
  store i64 8, ptr %t3939
  %r3940 = load i64, ptr %t3939
  %r3941 = call i64 @rt_st(i64 %r3940)
  store i64 %r3941, ptr %t3942
  store i64 1, ptr %t3943
  %r3944 = load i64, ptr %t3942
  %r3945 = load i64, ptr %t3943
  %r3946 = call i64 @rt_wsub(i64 %r3944, i64 %r3945, i64 7)
  store i64 %r3946, ptr %t3947
  %r3948 = load i64, ptr %t3947
  store i64 %r3948, ptr %t3949
  %r3950 = load i64, ptr %t3949
  store i64 %r3950, ptr %t3951
  store i64 0, ptr %t3952
  %r3953 = load i64, ptr %t3951
  %r3954 = load i64, ptr %t3952
  %r3955 = icmp sge i64 %r3953, %r3954
  %r3956 = zext i1 %r3955 to i64
  store i64 %r3956, ptr %t3957
  %r3958 = load i64, ptr %t3957
  %r3959 = icmp ne i64 %r3958, 0
  store i64 zeroinitializer, ptr %t3960
  br i1 %r3959, label %L3961, label %L3963
L3961:
  %r3964 = load i64, ptr %t3949
  store i64 %r3964, ptr %t3965
  %r3966 = load i64, ptr %t3965
  %r3967 = call i64 @rt_v_slot(i64 %r3966)
  store i64 %r3967, ptr %t3968
  %r3969 = load i64, ptr %t3968
  store i64 %r3969, ptr %t3970
  store i64 8, ptr %t3971
  %r3972 = load i64, ptr %t3971
  %r3973 = load i64, ptr %t3970
  store i64 %r3973, ptr %t3974
  %r3975 = load i64, ptr %t3974
  %r3976 = call i64 @rt_peek(i64 %r3975)
  store i64 %r3976, ptr %t3977
  store i64 1, ptr %t3978
  %r3979 = load i64, ptr %t3977
  %r3980 = load i64, ptr %t3978
  %r3981 = call i64 @rt_wadd(i64 %r3979, i64 %r3980, i64 7)
  store i64 %r3981, ptr %t3982
  %r3983 = load i64, ptr %t3982
  %r3984 = call i64 @rt_set_st(i64 %r3972,i64 %r3983)
  store i64 %r3984, ptr %t3985
  %r3986 = load i64, ptr %t3970
  store i64 %r3986, ptr %t3987
  %r3988 = load i64, ptr %t3987
  store i64 0, ptr %t3989
  %r3990 = load i64, ptr %t3989
  %r3991 = call i64 @rt_poke(i64 %r3988,i64 %r3990)
  store i64 %r3991, ptr %t3992
  %r3993 = load i64, ptr %t3970
  store i64 %r3993, ptr %t3994
  store i64 8, ptr %t3995
  %r3996 = load i64, ptr %t3994
  %r3997 = load i64, ptr %t3995
  %r3998 = call i64 @rt_wadd(i64 %r3996, i64 %r3997, i64 7)
  store i64 %r3998, ptr %t3999
  %r4000 = load i64, ptr %t3999
  store i64 0, ptr %t4001
  %r4002 = load i64, ptr %t4001
  %r4003 = call i64 @rt_poke(i64 %r4000,i64 %r4002)
  store i64 %r4003, ptr %t4004
  %r4005 = load i64, ptr %t3970
  store i64 %r4005, ptr %t4006
  store i64 16, ptr %t4007
  %r4008 = load i64, ptr %t4006
  %r4009 = load i64, ptr %t4007
  %r4010 = call i64 @rt_wadd(i64 %r4008, i64 %r4009, i64 7)
  store i64 %r4010, ptr %t4011
  %r4012 = load i64, ptr %t4011
  store i64 0, ptr %t4013
  %r4014 = load i64, ptr %t4013
  %r4015 = call i64 @rt_poke(i64 %r4012,i64 %r4014)
  store i64 %r4015, ptr %t4016
  %r4017 = load i64, ptr %t3970
  store i64 %r4017, ptr %t4018
  store i64 24, ptr %t4019
  %r4020 = load i64, ptr %t4018
  %r4021 = load i64, ptr %t4019
  %r4022 = call i64 @rt_wadd(i64 %r4020, i64 %r4021, i64 7)
  store i64 %r4022, ptr %t4023
  %r4024 = load i64, ptr %t4023
  store i64 0, ptr %t4025
  %r4026 = load i64, ptr %t4025
  %r4027 = call i64 @rt_poke(i64 %r4024,i64 %r4026)
  store i64 %r4027, ptr %t4028
  %r4029 = load i64, ptr %t3949
  store i64 %r4029, ptr %t4030
  %r4031 = load i64, ptr %t4030
  ret i64 %r4031
L4032:
  store i64 0, ptr %t3960
  br label %L3963
L3963:
  store i64 6, ptr %t4033
  %r4034 = load i64, ptr %t4033
  %r4035 = call i64 @rt_st(i64 %r4034)
  store i64 %r4035, ptr %t4036
  store i64 7, ptr %t4037
  %r4038 = load i64, ptr %t4037
  %r4039 = call i64 @rt_st(i64 %r4038)
  store i64 %r4039, ptr %t4040
  %r4041 = load i64, ptr %t4036
  %r4042 = load i64, ptr %t4040
  %r4043 = icmp eq i64 %r4041, %r4042
  %r4044 = zext i1 %r4043 to i64
  store i64 %r4044, ptr %t4045
  %r4046 = load i64, ptr %t4045
  %r4047 = icmp ne i64 %r4046, 0
  store i64 zeroinitializer, ptr %t4048
  br i1 %r4047, label %L4049, label %L4051
L4049:
  store i64 7, ptr %t4052
  %r4053 = load i64, ptr %t4052
  %r4054 = call i64 @rt_st(i64 %r4053)
  store i64 %r4054, ptr %t4055
  store i64 2, ptr %t4056
  %r4057 = load i64, ptr %t4055
  %r4058 = load i64, ptr %t4056
  %r4059 = call i64 @rt_wmul(i64 %r4057, i64 %r4058, i64 7)
  store i64 %r4059, ptr %t4060
  %r4061 = load i64, ptr %t4060
  store i64 %r4061, ptr %t4062
  store i64 7, ptr %t4063
  %r4064 = load i64, ptr %t4063
  %r4065 = call i64 @rt_st(i64 %r4064)
  store i64 %r4065, ptr %t4066
  store i64 16, ptr %t4067
  %r4068 = load i64, ptr %t4066
  %r4069 = load i64, ptr %t4067
  %r4070 = icmp slt i64 %r4068, %r4069
  %r4071 = zext i1 %r4070 to i64
  store i64 %r4071, ptr %t4072
  %r4073 = load i64, ptr %t4072
  %r4074 = icmp ne i64 %r4073, 0
  store i64 zeroinitializer, ptr %t4075
  br i1 %r4074, label %L4076, label %L4078
L4076:
  store i64 16, ptr %t4079
  %r4080 = load i64, ptr %t4079
  store i64 %r4080, ptr %t4062
  store i64 0, ptr %t4075
  br label %L4078
L4078:
  %r4081 = load i64, ptr %t4062
  store i64 %r4081, ptr %t4082
  %r4083 = call i64 @rt_max_word()
  store i64 %r4083, ptr %t4084
  store i64 32, ptr %t4085
  %r4086 = load i64, ptr %t4084
  %r4087 = load i64, ptr %t4085
  %r4088 = call i64 @rt_wquotient(i64 %r4086, i64 %r4087, i64 7)
  store i64 %r4088, ptr %t4089
  %r4090 = load i64, ptr %t4082
  %r4091 = load i64, ptr %t4089
  %r4092 = icmp sgt i64 %r4090, %r4091
  %r4093 = zext i1 %r4092 to i64
  store i64 %r4093, ptr %t4094
  %r4095 = load i64, ptr %t4094
  %r4096 = icmp ne i64 %r4095, 0
  store i64 zeroinitializer, ptr %t4097
  br i1 %r4096, label %L4098, label %L4100
L4098:
  %r4101 = call i64 @rt_sv_fail()
  store i64 %r4101, ptr %t4102
  store i64 0, ptr %t4097
  br label %L4100
L4100:
  store i64 5, ptr %t4103
  %r4104 = load i64, ptr %t4103
  store i64 5, ptr %t4105
  %r4106 = load i64, ptr %t4105
  %r4107 = call i64 @rt_st(i64 %r4106)
  store i64 %r4107, ptr %t4108
  %r4109 = load i64, ptr %t4108
  %r4110 = load i64, ptr %t4062
  store i64 %r4110, ptr %t4111
  store i64 32, ptr %t4112
  %r4113 = load i64, ptr %t4111
  %r4114 = load i64, ptr %t4112
  %r4115 = call i64 @rt_wmul(i64 %r4113, i64 %r4114, i64 7)
  store i64 %r4115, ptr %t4116
  %r4117 = load i64, ptr %t4116
  %r4118 = call i64 @rt_resize(i64 %r4109,i64 %r4117)
  store i64 %r4118, ptr %t4119
  %r4120 = load i64, ptr %t4119
  %r4121 = call i64 @rt_set_st(i64 %r4104,i64 %r4120)
  store i64 %r4121, ptr %t4122
  store i64 7, ptr %t4123
  %r4124 = load i64, ptr %t4123
  %r4125 = load i64, ptr %t4062
  store i64 %r4125, ptr %t4126
  %r4127 = load i64, ptr %t4126
  %r4128 = call i64 @rt_set_st(i64 %r4124,i64 %r4127)
  store i64 %r4128, ptr %t4129
  store i64 0, ptr %t4048
  br label %L4051
L4051:
  store i64 6, ptr %t4130
  %r4131 = load i64, ptr %t4130
  %r4132 = call i64 @rt_st(i64 %r4131)
  store i64 %r4132, ptr %t4133
  %r4134 = load i64, ptr %t4133
  store i64 %r4134, ptr %t4135
  %r4136 = load i64, ptr %t4135
  store i64 %r4136, ptr %t4137
  %r4138 = load i64, ptr %t4137
  %r4139 = call i64 @rt_v_slot(i64 %r4138)
  store i64 %r4139, ptr %t4140
  %r4141 = load i64, ptr %t4140
  store i64 %r4141, ptr %t4142
  %r4143 = load i64, ptr %t4142
  store i64 %r4143, ptr %t4144
  %r4145 = load i64, ptr %t4144
  store i64 0, ptr %t4146
  %r4147 = load i64, ptr %t4146
  %r4148 = call i64 @rt_poke(i64 %r4145,i64 %r4147)
  store i64 %r4148, ptr %t4149
  %r4150 = load i64, ptr %t4142
  store i64 %r4150, ptr %t4151
  store i64 8, ptr %t4152
  %r4153 = load i64, ptr %t4151
  %r4154 = load i64, ptr %t4152
  %r4155 = call i64 @rt_wadd(i64 %r4153, i64 %r4154, i64 7)
  store i64 %r4155, ptr %t4156
  %r4157 = load i64, ptr %t4156
  store i64 0, ptr %t4158
  %r4159 = load i64, ptr %t4158
  %r4160 = call i64 @rt_poke(i64 %r4157,i64 %r4159)
  store i64 %r4160, ptr %t4161
  %r4162 = load i64, ptr %t4142
  store i64 %r4162, ptr %t4163
  store i64 16, ptr %t4164
  %r4165 = load i64, ptr %t4163
  %r4166 = load i64, ptr %t4164
  %r4167 = call i64 @rt_wadd(i64 %r4165, i64 %r4166, i64 7)
  store i64 %r4167, ptr %t4168
  %r4169 = load i64, ptr %t4168
  store i64 0, ptr %t4170
  %r4171 = load i64, ptr %t4170
  %r4172 = call i64 @rt_poke(i64 %r4169,i64 %r4171)
  store i64 %r4172, ptr %t4173
  %r4174 = load i64, ptr %t4142
  store i64 %r4174, ptr %t4175
  store i64 24, ptr %t4176
  %r4177 = load i64, ptr %t4175
  %r4178 = load i64, ptr %t4176
  %r4179 = call i64 @rt_wadd(i64 %r4177, i64 %r4178, i64 7)
  store i64 %r4179, ptr %t4180
  %r4181 = load i64, ptr %t4180
  store i64 0, ptr %t4182
  %r4183 = load i64, ptr %t4182
  %r4184 = call i64 @rt_poke(i64 %r4181,i64 %r4183)
  store i64 %r4184, ptr %t4185
  store i64 6, ptr %t4186
  %r4187 = load i64, ptr %t4186
  %r4188 = load i64, ptr %t4135
  store i64 %r4188, ptr %t4189
  store i64 1, ptr %t4190
  %r4191 = load i64, ptr %t4189
  %r4192 = load i64, ptr %t4190
  %r4193 = call i64 @rt_wadd(i64 %r4191, i64 %r4192, i64 7)
  store i64 %r4193, ptr %t4194
  %r4195 = load i64, ptr %t4194
  %r4196 = call i64 @rt_set_st(i64 %r4187,i64 %r4195)
  store i64 %r4196, ptr %t4197
  %r4198 = load i64, ptr %t4135
  store i64 %r4198, ptr %t4199
  %r4200 = load i64, ptr %t4199
  ret i64 %r4200
}
define i64 @rt_vec_obj(i64 %a96) {
entry:
  %t4201 = alloca i64
  %t4203 = alloca i64
  %t4204 = alloca i64
  %t4209 = alloca i64
  %t4211 = alloca i64
  %t4217 = alloca i64
  %t4218 = alloca i64
  %t4221 = alloca i64
  %t4226 = alloca i64
  %t4235 = alloca i64
  %t4237 = alloca i64
  %t4239 = alloca i64
  %t4230 = alloca i64
  %t4241 = alloca i64
  %t4244 = alloca i64
  %t4246 = alloca i64
  %t4248 = alloca i64
  %t4249 = alloca i64
  %t4253 = alloca i64
  %t4256 = alloca i64
  %t4257 = alloca i64
  %t4262 = alloca i64
  %t4270 = alloca i64
  %t4272 = alloca i64
  %t4274 = alloca i64
  %t4265 = alloca i64
  %t4276 = alloca i64
  store i64 %a96, ptr %t4201
  %r4202 = load i64, ptr %t4201
  store i64 %r4202, ptr %t4203
  store i64 0, ptr %t4204
  %r4205 = load i64, ptr %t4203
  %r4206 = load i64, ptr %t4204
  %r4207 = icmp slt i64 %r4205, %r4206
  %r4208 = zext i1 %r4207 to i64
  store i64 %r4208, ptr %t4209
  %r4210 = load i64, ptr %t4209
  store i64 %r4210, ptr %t4211
  %r4212 = load i64, ptr %t4211
  %r4213 = icmp ne i64 %r4212, 0
  br i1 %r4213, label %L4215, label %L4214
L4214:
  %r4216 = load i64, ptr %t4201
  store i64 %r4216, ptr %t4217
  store i64 6, ptr %t4218
  %r4219 = load i64, ptr %t4218
  %r4220 = call i64 @rt_st(i64 %r4219)
  store i64 %r4220, ptr %t4221
  %r4222 = load i64, ptr %t4217
  %r4223 = load i64, ptr %t4221
  %r4224 = icmp sge i64 %r4222, %r4223
  %r4225 = zext i1 %r4224 to i64
  store i64 %r4225, ptr %t4226
  %r4227 = load i64, ptr %t4226
  store i64 %r4227, ptr %t4211
  br label %L4215
L4215:
  %r4228 = load i64, ptr %t4211
  %r4229 = icmp ne i64 %r4228, 0
  store i64 zeroinitializer, ptr %t4230
  br i1 %r4229, label %L4231, label %L4233
L4231:
  %r4234 = call i64 @rt_m_prefix()
  store i64 %r4234, ptr %t4235
  %r4236 = call i64 @rt_m_vec_range()
  store i64 %r4236, ptr %t4237
  %r4238 = call i64 @rt_die()
  store i64 %r4238, ptr %t4239
  store i64 0, ptr %t4230
  br label %L4233
L4233:
  %r4240 = load i64, ptr %t4201
  store i64 %r4240, ptr %t4241
  %r4242 = load i64, ptr %t4241
  %r4243 = call i64 @rt_v_slot(i64 %r4242)
  store i64 %r4243, ptr %t4244
  %r4245 = load i64, ptr %t4244
  store i64 %r4245, ptr %t4246
  %r4247 = load i64, ptr %t4246
  store i64 %r4247, ptr %t4248
  store i64 8, ptr %t4249
  %r4250 = load i64, ptr %t4248
  %r4251 = load i64, ptr %t4249
  %r4252 = call i64 @rt_wadd(i64 %r4250, i64 %r4251, i64 7)
  store i64 %r4252, ptr %t4253
  %r4254 = load i64, ptr %t4253
  %r4255 = call i64 @rt_peek(i64 %r4254)
  store i64 %r4255, ptr %t4256
  store i64 -1, ptr %t4257
  %r4258 = load i64, ptr %t4256
  %r4259 = load i64, ptr %t4257
  %r4260 = icmp eq i64 %r4258, %r4259
  %r4261 = zext i1 %r4260 to i64
  store i64 %r4261, ptr %t4262
  %r4263 = load i64, ptr %t4262
  %r4264 = icmp ne i64 %r4263, 0
  store i64 zeroinitializer, ptr %t4265
  br i1 %r4264, label %L4266, label %L4268
L4266:
  %r4269 = call i64 @rt_m_prefix()
  store i64 %r4269, ptr %t4270
  %r4271 = call i64 @rt_m_vec_freed()
  store i64 %r4271, ptr %t4272
  %r4273 = call i64 @rt_die()
  store i64 %r4273, ptr %t4274
  store i64 0, ptr %t4265
  br label %L4268
L4268:
  %r4275 = load i64, ptr %t4246
  store i64 %r4275, ptr %t4276
  %r4277 = load i64, ptr %t4276
  ret i64 %r4277
}
define i64 @rt_vec_drop_elem(i64 %a97,i64 %a98) {
entry:
  %t4278 = alloca i64
  %t4279 = alloca i64
  %t4281 = alloca i64
  %t4282 = alloca i64
  %t4287 = alloca i64
  %t4295 = alloca i64
  %t4298 = alloca i64
  %t4300 = alloca i64
  %t4301 = alloca i64
  %t4306 = alloca i64
  %t4314 = alloca i64
  %t4317 = alloca i64
  %t4319 = alloca i64
  %t4320 = alloca i64
  %t4325 = alloca i64
  %t4332 = alloca i64
  %t4335 = alloca i64
  %t4336 = alloca i64
  %t4341 = alloca i64
  %t4349 = alloca i64
  %t4351 = alloca i64
  %t4353 = alloca i64
  %t4344 = alloca i64
  %t4354 = alloca i64
  %t4357 = alloca i64
  %t4360 = alloca i64
  %t4363 = alloca i64
  %t4328 = alloca i64
  %t4309 = alloca i64
  %t4290 = alloca i64
  store i64 %a97, ptr %t4278
  store i64 %a98, ptr %t4279
  %r4280 = load i64, ptr %t4278
  store i64 %r4280, ptr %t4281
  store i64 3, ptr %t4282
  %r4283 = load i64, ptr %t4281
  %r4284 = load i64, ptr %t4282
  %r4285 = icmp eq i64 %r4283, %r4284
  %r4286 = zext i1 %r4285 to i64
  store i64 %r4286, ptr %t4287
  %r4288 = load i64, ptr %t4287
  %r4289 = icmp ne i64 %r4288, 0
  store i64 zeroinitializer, ptr %t4290
  br i1 %r4289, label %L4291, label %L4292
L4291:
  %r4294 = load i64, ptr %t4279
  store i64 %r4294, ptr %t4295
  %r4296 = load i64, ptr %t4295
  %r4297 = call i64 @rt_str_free(i64 %r4296)
  store i64 %r4297, ptr %t4298
  store i64 0, ptr %t4290
  br label %L4293
L4292:
  %r4299 = load i64, ptr %t4278
  store i64 %r4299, ptr %t4300
  store i64 1000000, ptr %t4301
  %r4302 = load i64, ptr %t4300
  %r4303 = load i64, ptr %t4301
  %r4304 = icmp sge i64 %r4302, %r4303
  %r4305 = zext i1 %r4304 to i64
  store i64 %r4305, ptr %t4306
  %r4307 = load i64, ptr %t4306
  %r4308 = icmp ne i64 %r4307, 0
  store i64 zeroinitializer, ptr %t4309
  br i1 %r4308, label %L4310, label %L4311
L4310:
  %r4313 = load i64, ptr %t4279
  store i64 %r4313, ptr %t4314
  %r4315 = load i64, ptr %t4314
  %r4316 = call i64 @rt_vec_free(i64 %r4315)
  store i64 %r4316, ptr %t4317
  store i64 0, ptr %t4309
  br label %L4312
L4311:
  %r4318 = load i64, ptr %t4278
  store i64 %r4318, ptr %t4319
  store i64 1000, ptr %t4320
  %r4321 = load i64, ptr %t4319
  %r4322 = load i64, ptr %t4320
  %r4323 = icmp sge i64 %r4321, %r4322
  %r4324 = zext i1 %r4323 to i64
  store i64 %r4324, ptr %t4325
  %r4326 = load i64, ptr %t4325
  %r4327 = icmp ne i64 %r4326, 0
  store i64 zeroinitializer, ptr %t4328
  br i1 %r4327, label %L4329, label %L4331
L4329:
  store i64 12, ptr %t4332
  %r4333 = load i64, ptr %t4332
  %r4334 = call i64 @rt_st(i64 %r4333)
  store i64 %r4334, ptr %t4335
  store i64 0, ptr %t4336
  %r4337 = load i64, ptr %t4335
  %r4338 = load i64, ptr %t4336
  %r4339 = icmp eq i64 %r4337, %r4338
  %r4340 = zext i1 %r4339 to i64
  store i64 %r4340, ptr %t4341
  %r4342 = load i64, ptr %t4341
  %r4343 = icmp ne i64 %r4342, 0
  store i64 zeroinitializer, ptr %t4344
  br i1 %r4343, label %L4345, label %L4347
L4345:
  %r4348 = call i64 @rt_m_prefix()
  store i64 %r4348, ptr %t4349
  %r4350 = call i64 @rt_m_drop_hook()
  store i64 %r4350, ptr %t4351
  %r4352 = call i64 @rt_die()
  store i64 %r4352, ptr %t4353
  store i64 0, ptr %t4344
  br label %L4347
L4347:
  store i64 12, ptr %t4354
  %r4355 = load i64, ptr %t4354
  %r4356 = call i64 @rt_st(i64 %r4355)
  store i64 %r4356, ptr %t4357
  %r4358 = load i64, ptr %t4357
  %r4359 = load i64, ptr %t4278
  store i64 %r4359, ptr %t4360
  %r4361 = load i64, ptr %t4360
  %r4362 = load i64, ptr %t4279
  store i64 %r4362, ptr %t4363
  %r4364 = load i64, ptr %t4363
  %r4365 = load i64, ptr %t4357
  %r4366 = load i64, ptr %t4360
  %r4367 = load i64, ptr %t4363
  call void @tr_call2v(i64 %r4365, i64 %r4366, i64 %r4367)
  store i64 0, ptr %t4328
  br label %L4331
L4331:
  %r4368 = load i64, ptr %t4328
  store i64 %r4368, ptr %t4309
  br label %L4312
L4312:
  %r4369 = load i64, ptr %t4309
  store i64 %r4369, ptr %t4290
  br label %L4293
L4293:
  %r4370 = load i64, ptr %t4290
  ret i64 %r4370
}
define i64 @rt_vec_copy_elem(i64 %a99,i64 %a100) {
entry:
  %t4371 = alloca i64
  %t4372 = alloca i64
  %t4374 = alloca i64
  %t4375 = alloca i64
  %t4380 = alloca i64
  %t4388 = alloca i64
  %t4391 = alloca i64
  %t4383 = alloca i64
  %t4395 = alloca i64
  %t4396 = alloca i64
  %t4401 = alloca i64
  %t4409 = alloca i64
  %t4412 = alloca i64
  %t4404 = alloca i64
  %t4416 = alloca i64
  %t4417 = alloca i64
  %t4422 = alloca i64
  %t4429 = alloca i64
  %t4432 = alloca i64
  %t4433 = alloca i64
  %t4438 = alloca i64
  %t4446 = alloca i64
  %t4448 = alloca i64
  %t4450 = alloca i64
  %t4441 = alloca i64
  %t4451 = alloca i64
  %t4454 = alloca i64
  %t4457 = alloca i64
  %t4460 = alloca i64
  %t4466 = alloca i64
  %t4425 = alloca i64
  %t4470 = alloca i64
  store i64 %a99, ptr %t4371
  store i64 %a100, ptr %t4372
  %r4373 = load i64, ptr %t4371
  store i64 %r4373, ptr %t4374
  store i64 3, ptr %t4375
  %r4376 = load i64, ptr %t4374
  %r4377 = load i64, ptr %t4375
  %r4378 = icmp eq i64 %r4376, %r4377
  %r4379 = zext i1 %r4378 to i64
  store i64 %r4379, ptr %t4380
  %r4381 = load i64, ptr %t4380
  %r4382 = icmp ne i64 %r4381, 0
  store i64 zeroinitializer, ptr %t4383
  br i1 %r4382, label %L4384, label %L4386
L4384:
  %r4387 = load i64, ptr %t4372
  store i64 %r4387, ptr %t4388
  %r4389 = load i64, ptr %t4388
  %r4390 = call i64 @rt_str_copy(i64 %r4389)
  store i64 %r4390, ptr %t4391
  %r4392 = load i64, ptr %t4391
  ret i64 %r4392
L4393:
  store i64 0, ptr %t4383
  br label %L4386
L4386:
  %r4394 = load i64, ptr %t4371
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
  br i1 %r4403, label %L4405, label %L4407
L4405:
  %r4408 = load i64, ptr %t4372
  store i64 %r4408, ptr %t4409
  %r4410 = load i64, ptr %t4409
  %r4411 = call i64 @rt_vec_copy(i64 %r4410)
  store i64 %r4411, ptr %t4412
  %r4413 = load i64, ptr %t4412
  ret i64 %r4413
L4414:
  store i64 0, ptr %t4404
  br label %L4407
L4407:
  %r4415 = load i64, ptr %t4371
  store i64 %r4415, ptr %t4416
  store i64 1000, ptr %t4417
  %r4418 = load i64, ptr %t4416
  %r4419 = load i64, ptr %t4417
  %r4420 = icmp sge i64 %r4418, %r4419
  %r4421 = zext i1 %r4420 to i64
  store i64 %r4421, ptr %t4422
  %r4423 = load i64, ptr %t4422
  %r4424 = icmp ne i64 %r4423, 0
  store i64 zeroinitializer, ptr %t4425
  br i1 %r4424, label %L4426, label %L4428
L4426:
  store i64 11, ptr %t4429
  %r4430 = load i64, ptr %t4429
  %r4431 = call i64 @rt_st(i64 %r4430)
  store i64 %r4431, ptr %t4432
  store i64 0, ptr %t4433
  %r4434 = load i64, ptr %t4432
  %r4435 = load i64, ptr %t4433
  %r4436 = icmp eq i64 %r4434, %r4435
  %r4437 = zext i1 %r4436 to i64
  store i64 %r4437, ptr %t4438
  %r4439 = load i64, ptr %t4438
  %r4440 = icmp ne i64 %r4439, 0
  store i64 zeroinitializer, ptr %t4441
  br i1 %r4440, label %L4442, label %L4444
L4442:
  %r4445 = call i64 @rt_m_prefix()
  store i64 %r4445, ptr %t4446
  %r4447 = call i64 @rt_m_copy_hook()
  store i64 %r4447, ptr %t4448
  %r4449 = call i64 @rt_die()
  store i64 %r4449, ptr %t4450
  store i64 0, ptr %t4441
  br label %L4444
L4444:
  store i64 11, ptr %t4451
  %r4452 = load i64, ptr %t4451
  %r4453 = call i64 @rt_st(i64 %r4452)
  store i64 %r4453, ptr %t4454
  %r4455 = load i64, ptr %t4454
  %r4456 = load i64, ptr %t4371
  store i64 %r4456, ptr %t4457
  %r4458 = load i64, ptr %t4457
  %r4459 = load i64, ptr %t4372
  store i64 %r4459, ptr %t4460
  %r4461 = load i64, ptr %t4460
  %r4462 = load i64, ptr %t4454
  %r4463 = load i64, ptr %t4457
  %r4464 = load i64, ptr %t4460
  %r4465 = call i64 @tr_call2(i64 %r4462, i64 %r4463, i64 %r4464)
  store i64 %r4465, ptr %t4466
  %r4467 = load i64, ptr %t4466
  ret i64 %r4467
L4468:
  store i64 0, ptr %t4425
  br label %L4428
L4428:
  %r4469 = load i64, ptr %t4372
  store i64 %r4469, ptr %t4470
  %r4471 = load i64, ptr %t4470
  ret i64 %r4471
}
define i64 @rt_vec_free(i64 %a101) {
entry:
  %t4472 = alloca i64
  %t4474 = alloca i64
  %t4475 = alloca i64
  %t4480 = alloca i64
  %t4487 = alloca i64
  %t4483 = alloca i64
  %t4491 = alloca i64
  %t4494 = alloca i64
  %t4496 = alloca i64
  %t4498 = alloca i64
  %t4501 = alloca i64
  %t4503 = alloca i64
  %t4505 = alloca i64
  %t4506 = alloca i64
  %t4510 = alloca i64
  %t4513 = alloca i64
  %t4515 = alloca i64
  %t4516 = alloca i64
  %t4518 = alloca i64
  %t4523 = alloca i64
  %t4525 = alloca i64
  %t4530 = alloca i64
  %t4534 = alloca i64
  %t4537 = alloca i64
  %t4540 = alloca i64
  %t4541 = alloca i64
  %t4545 = alloca i64
  %t4548 = alloca i64
  %t4550 = alloca i64
  %t4551 = alloca i64
  %t4555 = alloca i64
  %t4559 = alloca i64
  %t4562 = alloca i64
  %t4565 = alloca i64
  %t4566 = alloca i64
  %t4570 = alloca i64
  %t4573 = alloca i64
  %t4576 = alloca i64
  %t4578 = alloca i64
  %t4580 = alloca i64
  %t4581 = alloca i64
  %t4585 = alloca i64
  %t4588 = alloca i64
  %t4592 = alloca i64
  %t4593 = alloca i64
  %t4597 = alloca i64
  %t4599 = alloca i64
  %t4602 = alloca i64
  %t4604 = alloca i64
  %t4605 = alloca i64
  %t4609 = alloca i64
  %t4611 = alloca i64
  %t4614 = alloca i64
  %t4616 = alloca i64
  %t4618 = alloca i64
  %t4621 = alloca i64
  %t4622 = alloca i64
  %t4626 = alloca i64
  %t4629 = alloca i64
  %t4630 = alloca i64
  %t4633 = alloca i64
  %t4634 = alloca i64
  %t4638 = alloca i64
  %t4641 = alloca i64
  %t4642 = alloca i64
  %t4644 = alloca i64
  %t4647 = alloca i64
  %t4648 = alloca i64
  %t4652 = alloca i64
  %t4655 = alloca i64
  %t4656 = alloca i64
  store i64 %a101, ptr %t4472
  %r4473 = load i64, ptr %t4472
  store i64 %r4473, ptr %t4474
  store i64 -1, ptr %t4475
  %r4476 = load i64, ptr %t4474
  %r4477 = load i64, ptr %t4475
  %r4478 = icmp eq i64 %r4476, %r4477
  %r4479 = zext i1 %r4478 to i64
  store i64 %r4479, ptr %t4480
  %r4481 = load i64, ptr %t4480
  %r4482 = icmp ne i64 %r4481, 0
  store i64 zeroinitializer, ptr %t4483
  br i1 %r4482, label %L4484, label %L4486
L4484:
  store i64 0, ptr %t4487
  %r4488 = load i64, ptr %t4487
  ret i64 %r4488
L4489:
  store i64 0, ptr %t4483
  br label %L4486
L4486:
  %r4490 = load i64, ptr %t4472
  store i64 %r4490, ptr %t4491
  %r4492 = load i64, ptr %t4491
  %r4493 = call i64 @rt_vec_obj(i64 %r4492)
  store i64 %r4493, ptr %t4494
  %r4495 = load i64, ptr %t4494
  store i64 %r4495, ptr %t4496
  %r4497 = load i64, ptr %t4496
  store i64 %r4497, ptr %t4498
  %r4499 = load i64, ptr %t4498
  %r4500 = call i64 @rt_peek(i64 %r4499)
  store i64 %r4500, ptr %t4501
  %r4502 = load i64, ptr %t4501
  store i64 %r4502, ptr %t4503
  %r4504 = load i64, ptr %t4496
  store i64 %r4504, ptr %t4505
  store i64 24, ptr %t4506
  %r4507 = load i64, ptr %t4505
  %r4508 = load i64, ptr %t4506
  %r4509 = call i64 @rt_wadd(i64 %r4507, i64 %r4508, i64 7)
  store i64 %r4509, ptr %t4510
  %r4511 = load i64, ptr %t4510
  %r4512 = call i64 @rt_peek(i64 %r4511)
  store i64 %r4512, ptr %t4513
  %r4514 = load i64, ptr %t4513
  store i64 %r4514, ptr %t4515
  store i64 0, ptr %t4516
  %r4517 = load i64, ptr %t4516
  store i64 %r4517, ptr %t4518
  br label %L4519
L4519:
  %r4522 = load i64, ptr %t4518
  store i64 %r4522, ptr %t4523
  %r4524 = load i64, ptr %t4503
  store i64 %r4524, ptr %t4525
  %r4526 = load i64, ptr %t4523
  %r4527 = load i64, ptr %t4525
  %r4528 = icmp slt i64 %r4526, %r4527
  %r4529 = zext i1 %r4528 to i64
  store i64 %r4529, ptr %t4530
  %r4531 = load i64, ptr %t4530
  %r4532 = icmp ne i64 %r4531, 0
  br i1 %r4532, label %L4520, label %L4521
L4520:
  %r4533 = load i64, ptr %t4515
  store i64 %r4533, ptr %t4534
  %r4535 = load i64, ptr %t4534
  %r4536 = load i64, ptr %t4472
  store i64 %r4536, ptr %t4537
  %r4538 = load i64, ptr %t4537
  %r4539 = call i64 @rt_v_slot(i64 %r4538)
  store i64 %r4539, ptr %t4540
  store i64 16, ptr %t4541
  %r4542 = load i64, ptr %t4540
  %r4543 = load i64, ptr %t4541
  %r4544 = call i64 @rt_wadd(i64 %r4542, i64 %r4543, i64 7)
  store i64 %r4544, ptr %t4545
  %r4546 = load i64, ptr %t4545
  %r4547 = call i64 @rt_peek(i64 %r4546)
  store i64 %r4547, ptr %t4548
  %r4549 = load i64, ptr %t4518
  store i64 %r4549, ptr %t4550
  store i64 8, ptr %t4551
  %r4552 = load i64, ptr %t4550
  %r4553 = load i64, ptr %t4551
  %r4554 = call i64 @rt_wmul(i64 %r4552, i64 %r4553, i64 7)
  store i64 %r4554, ptr %t4555
  %r4556 = load i64, ptr %t4548
  %r4557 = load i64, ptr %t4555
  %r4558 = call i64 @rt_wadd(i64 %r4556, i64 %r4557, i64 7)
  store i64 %r4558, ptr %t4559
  %r4560 = load i64, ptr %t4559
  %r4561 = call i64 @rt_peek(i64 %r4560)
  store i64 %r4561, ptr %t4562
  %r4563 = load i64, ptr %t4562
  %r4564 = call i64 @rt_vec_drop_elem(i64 %r4535,i64 %r4563)
  store i64 %r4564, ptr %t4565
  store i64 1, ptr %t4566
  %r4567 = load i64, ptr %t4518
  %r4568 = load i64, ptr %t4566
  %r4569 = call i64 @rt_wadd(i64 %r4567, i64 %r4568, i64 7)
  store i64 %r4569, ptr %t4570
  %r4571 = load i64, ptr %t4570
  store i64 %r4571, ptr %t4518
  br label %L4519
L4521:
  %r4572 = load i64, ptr %t4472
  store i64 %r4572, ptr %t4573
  %r4574 = load i64, ptr %t4573
  %r4575 = call i64 @rt_v_slot(i64 %r4574)
  store i64 %r4575, ptr %t4576
  %r4577 = load i64, ptr %t4576
  store i64 %r4577, ptr %t4578
  %r4579 = load i64, ptr %t4578
  store i64 %r4579, ptr %t4580
  store i64 16, ptr %t4581
  %r4582 = load i64, ptr %t4580
  %r4583 = load i64, ptr %t4581
  %r4584 = call i64 @rt_wadd(i64 %r4582, i64 %r4583, i64 7)
  store i64 %r4584, ptr %t4585
  %r4586 = load i64, ptr %t4585
  %r4587 = call i64 @rt_peek(i64 %r4586)
  store i64 %r4587, ptr %t4588
  %r4589 = load i64, ptr %t4588
  %r4590 = load i64, ptr %t4588
  call void @free(i64 %r4590)
  %r4591 = load i64, ptr %t4578
  store i64 %r4591, ptr %t4592
  store i64 16, ptr %t4593
  %r4594 = load i64, ptr %t4592
  %r4595 = load i64, ptr %t4593
  %r4596 = call i64 @rt_wadd(i64 %r4594, i64 %r4595, i64 7)
  store i64 %r4596, ptr %t4597
  %r4598 = load i64, ptr %t4597
  store i64 0, ptr %t4599
  %r4600 = load i64, ptr %t4599
  %r4601 = call i64 @rt_poke(i64 %r4598,i64 %r4600)
  store i64 %r4601, ptr %t4602
  %r4603 = load i64, ptr %t4578
  store i64 %r4603, ptr %t4604
  store i64 8, ptr %t4605
  %r4606 = load i64, ptr %t4604
  %r4607 = load i64, ptr %t4605
  %r4608 = call i64 @rt_wadd(i64 %r4606, i64 %r4607, i64 7)
  store i64 %r4608, ptr %t4609
  %r4610 = load i64, ptr %t4609
  store i64 -1, ptr %t4611
  %r4612 = load i64, ptr %t4611
  %r4613 = call i64 @rt_poke(i64 %r4610,i64 %r4612)
  store i64 %r4613, ptr %t4614
  %r4615 = load i64, ptr %t4578
  store i64 %r4615, ptr %t4616
  %r4617 = load i64, ptr %t4616
  store i64 8, ptr %t4618
  %r4619 = load i64, ptr %t4618
  %r4620 = call i64 @rt_st(i64 %r4619)
  store i64 %r4620, ptr %t4621
  store i64 1, ptr %t4622
  %r4623 = load i64, ptr %t4621
  %r4624 = load i64, ptr %t4622
  %r4625 = call i64 @rt_wsub(i64 %r4623, i64 %r4624, i64 7)
  store i64 %r4625, ptr %t4626
  %r4627 = load i64, ptr %t4626
  %r4628 = call i64 @rt_poke(i64 %r4617,i64 %r4627)
  store i64 %r4628, ptr %t4629
  store i64 8, ptr %t4630
  %r4631 = load i64, ptr %t4630
  %r4632 = load i64, ptr %t4472
  store i64 %r4632, ptr %t4633
  store i64 1, ptr %t4634
  %r4635 = load i64, ptr %t4633
  %r4636 = load i64, ptr %t4634
  %r4637 = call i64 @rt_wadd(i64 %r4635, i64 %r4636, i64 7)
  store i64 %r4637, ptr %t4638
  %r4639 = load i64, ptr %t4638
  %r4640 = call i64 @rt_set_st(i64 %r4631,i64 %r4639)
  store i64 %r4640, ptr %t4641
  store i64 9, ptr %t4642
  %r4643 = load i64, ptr %t4642
  store i64 9, ptr %t4644
  %r4645 = load i64, ptr %t4644
  %r4646 = call i64 @rt_st(i64 %r4645)
  store i64 %r4646, ptr %t4647
  store i64 1, ptr %t4648
  %r4649 = load i64, ptr %t4647
  %r4650 = load i64, ptr %t4648
  %r4651 = call i64 @rt_wsub(i64 %r4649, i64 %r4650, i64 7)
  store i64 %r4651, ptr %t4652
  %r4653 = load i64, ptr %t4652
  %r4654 = call i64 @rt_set_st(i64 %r4643,i64 %r4653)
  store i64 %r4654, ptr %t4655
  store i64 0, ptr %t4656
  %r4657 = load i64, ptr %t4656
  ret i64 %r4657
}
define i64 @rt_vec_len(i64 %a102) {
entry:
  %t4658 = alloca i64
  %t4660 = alloca i64
  %t4663 = alloca i64
  %t4666 = alloca i64
  store i64 %a102, ptr %t4658
  %r4659 = load i64, ptr %t4658
  store i64 %r4659, ptr %t4660
  %r4661 = load i64, ptr %t4660
  %r4662 = call i64 @rt_vec_obj(i64 %r4661)
  store i64 %r4662, ptr %t4663
  %r4664 = load i64, ptr %t4663
  %r4665 = call i64 @rt_peek(i64 %r4664)
  store i64 %r4665, ptr %t4666
  %r4667 = load i64, ptr %t4666
  ret i64 %r4667
}
define i64 @rt_vec_push(i64 %a103,i64 %a104) {
entry:
  %t4668 = alloca i64
  %t4669 = alloca i64
  %t4671 = alloca i64
  %t4674 = alloca i64
  %t4676 = alloca i64
  %t4678 = alloca i64
  %t4681 = alloca i64
  %t4683 = alloca i64
  %t4685 = alloca i64
  %t4686 = alloca i64
  %t4690 = alloca i64
  %t4692 = alloca i64
  %t4693 = alloca i64
  %t4697 = alloca i64
  %t4700 = alloca i64
  %t4705 = alloca i64
  %t4713 = alloca i64
  %t4714 = alloca i64
  %t4718 = alloca i64
  %t4721 = alloca i64
  %t4724 = alloca i64
  %t4725 = alloca i64
  %t4729 = alloca i64
  %t4731 = alloca i64
  %t4734 = alloca i64
  %t4736 = alloca i64
  %t4738 = alloca i64
  %t4740 = alloca i64
  %t4741 = alloca i64
  %t4745 = alloca i64
  %t4750 = alloca i64
  %t4758 = alloca i64
  %t4753 = alloca i64
  %t4760 = alloca i64
  %t4761 = alloca i64
  %t4765 = alloca i64
  %t4768 = alloca i64
  %t4769 = alloca i64
  %t4773 = alloca i64
  %t4776 = alloca i64
  %t4779 = alloca i64
  %t4780 = alloca i64
  %t4784 = alloca i64
  %t4787 = alloca i64
  %t4790 = alloca i64
  %t4792 = alloca i64
  %t4793 = alloca i64
  %t4797 = alloca i64
  %t4800 = alloca i64
  %t4803 = alloca i64
  %t4708 = alloca i64
  %t4805 = alloca i64
  %t4806 = alloca i64
  %t4810 = alloca i64
  %t4813 = alloca i64
  %t4815 = alloca i64
  %t4816 = alloca i64
  %t4820 = alloca i64
  %t4824 = alloca i64
  %t4827 = alloca i64
  %t4830 = alloca i64
  %t4832 = alloca i64
  %t4835 = alloca i64
  %t4836 = alloca i64
  %t4840 = alloca i64
  %t4843 = alloca i64
  %t4844 = alloca i64
  store i64 %a103, ptr %t4668
  store i64 %a104, ptr %t4669
  %r4670 = load i64, ptr %t4668
  store i64 %r4670, ptr %t4671
  %r4672 = load i64, ptr %t4671
  %r4673 = call i64 @rt_vec_obj(i64 %r4672)
  store i64 %r4673, ptr %t4674
  %r4675 = load i64, ptr %t4674
  store i64 %r4675, ptr %t4676
  %r4677 = load i64, ptr %t4676
  store i64 %r4677, ptr %t4678
  %r4679 = load i64, ptr %t4678
  %r4680 = call i64 @rt_peek(i64 %r4679)
  store i64 %r4680, ptr %t4681
  %r4682 = load i64, ptr %t4681
  store i64 %r4682, ptr %t4683
  %r4684 = load i64, ptr %t4683
  store i64 %r4684, ptr %t4685
  store i64 1, ptr %t4686
  %r4687 = load i64, ptr %t4685
  %r4688 = load i64, ptr %t4686
  %r4689 = call i64 @rt_wadd(i64 %r4687, i64 %r4688, i64 7)
  store i64 %r4689, ptr %t4690
  %r4691 = load i64, ptr %t4676
  store i64 %r4691, ptr %t4692
  store i64 8, ptr %t4693
  %r4694 = load i64, ptr %t4692
  %r4695 = load i64, ptr %t4693
  %r4696 = call i64 @rt_wadd(i64 %r4694, i64 %r4695, i64 7)
  store i64 %r4696, ptr %t4697
  %r4698 = load i64, ptr %t4697
  %r4699 = call i64 @rt_peek(i64 %r4698)
  store i64 %r4699, ptr %t4700
  %r4701 = load i64, ptr %t4690
  %r4702 = load i64, ptr %t4700
  %r4703 = icmp sgt i64 %r4701, %r4702
  %r4704 = zext i1 %r4703 to i64
  store i64 %r4704, ptr %t4705
  %r4706 = load i64, ptr %t4705
  %r4707 = icmp ne i64 %r4706, 0
  store i64 zeroinitializer, ptr %t4708
  br i1 %r4707, label %L4709, label %L4711
L4709:
  %r4712 = load i64, ptr %t4676
  store i64 %r4712, ptr %t4713
  store i64 8, ptr %t4714
  %r4715 = load i64, ptr %t4713
  %r4716 = load i64, ptr %t4714
  %r4717 = call i64 @rt_wadd(i64 %r4715, i64 %r4716, i64 7)
  store i64 %r4717, ptr %t4718
  %r4719 = load i64, ptr %t4718
  %r4720 = call i64 @rt_peek(i64 %r4719)
  store i64 %r4720, ptr %t4721
  %r4722 = load i64, ptr %t4721
  %r4723 = load i64, ptr %t4683
  store i64 %r4723, ptr %t4724
  store i64 1, ptr %t4725
  %r4726 = load i64, ptr %t4724
  %r4727 = load i64, ptr %t4725
  %r4728 = call i64 @rt_wadd(i64 %r4726, i64 %r4727, i64 7)
  store i64 %r4728, ptr %t4729
  %r4730 = load i64, ptr %t4729
  store i64 8, ptr %t4731
  %r4732 = load i64, ptr %t4731
  %r4733 = call i64 @rt_grown_cap(i64 %r4722,i64 %r4730,i64 %r4732)
  store i64 %r4733, ptr %t4734
  %r4735 = load i64, ptr %t4734
  store i64 %r4735, ptr %t4736
  %r4737 = load i64, ptr %t4736
  store i64 %r4737, ptr %t4738
  %r4739 = call i64 @rt_max_word()
  store i64 %r4739, ptr %t4740
  store i64 8, ptr %t4741
  %r4742 = load i64, ptr %t4740
  %r4743 = load i64, ptr %t4741
  %r4744 = call i64 @rt_wquotient(i64 %r4742, i64 %r4743, i64 7)
  store i64 %r4744, ptr %t4745
  %r4746 = load i64, ptr %t4738
  %r4747 = load i64, ptr %t4745
  %r4748 = icmp sgt i64 %r4746, %r4747
  %r4749 = zext i1 %r4748 to i64
  store i64 %r4749, ptr %t4750
  %r4751 = load i64, ptr %t4750
  %r4752 = icmp ne i64 %r4751, 0
  store i64 zeroinitializer, ptr %t4753
  br i1 %r4752, label %L4754, label %L4756
L4754:
  %r4757 = call i64 @rt_sv_fail()
  store i64 %r4757, ptr %t4758
  store i64 0, ptr %t4753
  br label %L4756
L4756:
  %r4759 = load i64, ptr %t4676
  store i64 %r4759, ptr %t4760
  store i64 16, ptr %t4761
  %r4762 = load i64, ptr %t4760
  %r4763 = load i64, ptr %t4761
  %r4764 = call i64 @rt_wadd(i64 %r4762, i64 %r4763, i64 7)
  store i64 %r4764, ptr %t4765
  %r4766 = load i64, ptr %t4765
  %r4767 = load i64, ptr %t4676
  store i64 %r4767, ptr %t4768
  store i64 16, ptr %t4769
  %r4770 = load i64, ptr %t4768
  %r4771 = load i64, ptr %t4769
  %r4772 = call i64 @rt_wadd(i64 %r4770, i64 %r4771, i64 7)
  store i64 %r4772, ptr %t4773
  %r4774 = load i64, ptr %t4773
  %r4775 = call i64 @rt_peek(i64 %r4774)
  store i64 %r4775, ptr %t4776
  %r4777 = load i64, ptr %t4776
  %r4778 = load i64, ptr %t4736
  store i64 %r4778, ptr %t4779
  store i64 8, ptr %t4780
  %r4781 = load i64, ptr %t4779
  %r4782 = load i64, ptr %t4780
  %r4783 = call i64 @rt_wmul(i64 %r4781, i64 %r4782, i64 7)
  store i64 %r4783, ptr %t4784
  %r4785 = load i64, ptr %t4784
  %r4786 = call i64 @rt_resize(i64 %r4777,i64 %r4785)
  store i64 %r4786, ptr %t4787
  %r4788 = load i64, ptr %t4787
  %r4789 = call i64 @rt_poke(i64 %r4766,i64 %r4788)
  store i64 %r4789, ptr %t4790
  %r4791 = load i64, ptr %t4676
  store i64 %r4791, ptr %t4792
  store i64 8, ptr %t4793
  %r4794 = load i64, ptr %t4792
  %r4795 = load i64, ptr %t4793
  %r4796 = call i64 @rt_wadd(i64 %r4794, i64 %r4795, i64 7)
  store i64 %r4796, ptr %t4797
  %r4798 = load i64, ptr %t4797
  %r4799 = load i64, ptr %t4736
  store i64 %r4799, ptr %t4800
  %r4801 = load i64, ptr %t4800
  %r4802 = call i64 @rt_poke(i64 %r4798,i64 %r4801)
  store i64 %r4802, ptr %t4803
  store i64 0, ptr %t4708
  br label %L4711
L4711:
  %r4804 = load i64, ptr %t4676
  store i64 %r4804, ptr %t4805
  store i64 16, ptr %t4806
  %r4807 = load i64, ptr %t4805
  %r4808 = load i64, ptr %t4806
  %r4809 = call i64 @rt_wadd(i64 %r4807, i64 %r4808, i64 7)
  store i64 %r4809, ptr %t4810
  %r4811 = load i64, ptr %t4810
  %r4812 = call i64 @rt_peek(i64 %r4811)
  store i64 %r4812, ptr %t4813
  %r4814 = load i64, ptr %t4683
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
  %r4826 = load i64, ptr %t4669
  store i64 %r4826, ptr %t4827
  %r4828 = load i64, ptr %t4827
  %r4829 = call i64 @rt_poke(i64 %r4825,i64 %r4828)
  store i64 %r4829, ptr %t4830
  %r4831 = load i64, ptr %t4676
  store i64 %r4831, ptr %t4832
  %r4833 = load i64, ptr %t4832
  %r4834 = load i64, ptr %t4683
  store i64 %r4834, ptr %t4835
  store i64 1, ptr %t4836
  %r4837 = load i64, ptr %t4835
  %r4838 = load i64, ptr %t4836
  %r4839 = call i64 @rt_wadd(i64 %r4837, i64 %r4838, i64 7)
  store i64 %r4839, ptr %t4840
  %r4841 = load i64, ptr %t4840
  %r4842 = call i64 @rt_poke(i64 %r4833,i64 %r4841)
  store i64 %r4842, ptr %t4843
  store i64 0, ptr %t4844
  %r4845 = load i64, ptr %t4844
  ret i64 %r4845
}
define i64 @rt_oob(i64 %a105) {
entry:
  %t4846 = alloca i64
  %t4848 = alloca i64
  %t4850 = alloca i64
  %t4852 = alloca i64
  %t4855 = alloca i64
  %t4857 = alloca i64
  store i64 %a105, ptr %t4846
  %r4847 = call i64 @rt_m_prefix()
  store i64 %r4847, ptr %t4848
  %r4849 = call i64 @rt_m_oob()
  store i64 %r4849, ptr %t4850
  %r4851 = load i64, ptr %t4846
  store i64 %r4851, ptr %t4852
  %r4853 = load i64, ptr %t4852
  %r4854 = call i64 @rt_err_int(i64 %r4853)
  store i64 %r4854, ptr %t4855
  %r4856 = call i64 @rt_die()
  store i64 %r4856, ptr %t4857
  %r4858 = load i64, ptr %t4857
  ret i64 %r4858
}
define i64 @rt_vec_get(i64 %a106,i64 %a107) {
entry:
  %t4859 = alloca i64
  %t4860 = alloca i64
  %t4862 = alloca i64
  %t4865 = alloca i64
  %t4867 = alloca i64
  %t4869 = alloca i64
  %t4870 = alloca i64
  %t4875 = alloca i64
  %t4877 = alloca i64
  %t4883 = alloca i64
  %t4885 = alloca i64
  %t4888 = alloca i64
  %t4893 = alloca i64
  %t4902 = alloca i64
  %t4905 = alloca i64
  %t4908 = alloca i64
  %t4897 = alloca i64
  %t4910 = alloca i64
  %t4911 = alloca i64
  %t4915 = alloca i64
  %t4918 = alloca i64
  %t4920 = alloca i64
  %t4921 = alloca i64
  %t4925 = alloca i64
  %t4929 = alloca i64
  %t4932 = alloca i64
  store i64 %a106, ptr %t4859
  store i64 %a107, ptr %t4860
  %r4861 = load i64, ptr %t4859
  store i64 %r4861, ptr %t4862
  %r4863 = load i64, ptr %t4862
  %r4864 = call i64 @rt_vec_obj(i64 %r4863)
  store i64 %r4864, ptr %t4865
  %r4866 = load i64, ptr %t4865
  store i64 %r4866, ptr %t4867
  %r4868 = load i64, ptr %t4860
  store i64 %r4868, ptr %t4869
  store i64 0, ptr %t4870
  %r4871 = load i64, ptr %t4869
  %r4872 = load i64, ptr %t4870
  %r4873 = icmp slt i64 %r4871, %r4872
  %r4874 = zext i1 %r4873 to i64
  store i64 %r4874, ptr %t4875
  %r4876 = load i64, ptr %t4875
  store i64 %r4876, ptr %t4877
  %r4878 = load i64, ptr %t4877
  %r4879 = icmp ne i64 %r4878, 0
  br i1 %r4879, label %L4881, label %L4880
L4880:
  %r4882 = load i64, ptr %t4860
  store i64 %r4882, ptr %t4883
  %r4884 = load i64, ptr %t4867
  store i64 %r4884, ptr %t4885
  %r4886 = load i64, ptr %t4885
  %r4887 = call i64 @rt_peek(i64 %r4886)
  store i64 %r4887, ptr %t4888
  %r4889 = load i64, ptr %t4883
  %r4890 = load i64, ptr %t4888
  %r4891 = icmp sge i64 %r4889, %r4890
  %r4892 = zext i1 %r4891 to i64
  store i64 %r4892, ptr %t4893
  %r4894 = load i64, ptr %t4893
  store i64 %r4894, ptr %t4877
  br label %L4881
L4881:
  %r4895 = load i64, ptr %t4877
  %r4896 = icmp ne i64 %r4895, 0
  store i64 zeroinitializer, ptr %t4897
  br i1 %r4896, label %L4898, label %L4900
L4898:
  %r4901 = load i64, ptr %t4867
  store i64 %r4901, ptr %t4902
  %r4903 = load i64, ptr %t4902
  %r4904 = call i64 @rt_peek(i64 %r4903)
  store i64 %r4904, ptr %t4905
  %r4906 = load i64, ptr %t4905
  %r4907 = call i64 @rt_oob(i64 %r4906)
  store i64 %r4907, ptr %t4908
  store i64 0, ptr %t4897
  br label %L4900
L4900:
  %r4909 = load i64, ptr %t4867
  store i64 %r4909, ptr %t4910
  store i64 16, ptr %t4911
  %r4912 = load i64, ptr %t4910
  %r4913 = load i64, ptr %t4911
  %r4914 = call i64 @rt_wadd(i64 %r4912, i64 %r4913, i64 7)
  store i64 %r4914, ptr %t4915
  %r4916 = load i64, ptr %t4915
  %r4917 = call i64 @rt_peek(i64 %r4916)
  store i64 %r4917, ptr %t4918
  %r4919 = load i64, ptr %t4860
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
  %r4931 = call i64 @rt_peek(i64 %r4930)
  store i64 %r4931, ptr %t4932
  %r4933 = load i64, ptr %t4932
  ret i64 %r4933
}
define i64 @rt_vec_set(i64 %a108,i64 %a109,i64 %a110) {
entry:
  %t4934 = alloca i64
  %t4935 = alloca i64
  %t4936 = alloca i64
  %t4938 = alloca i64
  %t4941 = alloca i64
  %t4943 = alloca i64
  %t4945 = alloca i64
  %t4946 = alloca i64
  %t4951 = alloca i64
  %t4953 = alloca i64
  %t4959 = alloca i64
  %t4961 = alloca i64
  %t4964 = alloca i64
  %t4969 = alloca i64
  %t4978 = alloca i64
  %t4981 = alloca i64
  %t4984 = alloca i64
  %t4973 = alloca i64
  %t4986 = alloca i64
  %t4987 = alloca i64
  %t4991 = alloca i64
  %t4994 = alloca i64
  %t4996 = alloca i64
  %t4997 = alloca i64
  %t5001 = alloca i64
  %t5005 = alloca i64
  %t5008 = alloca i64
  %t5011 = alloca i64
  %t5012 = alloca i64
  store i64 %a108, ptr %t4934
  store i64 %a109, ptr %t4935
  store i64 %a110, ptr %t4936
  %r4937 = load i64, ptr %t4934
  store i64 %r4937, ptr %t4938
  %r4939 = load i64, ptr %t4938
  %r4940 = call i64 @rt_vec_obj(i64 %r4939)
  store i64 %r4940, ptr %t4941
  %r4942 = load i64, ptr %t4941
  store i64 %r4942, ptr %t4943
  %r4944 = load i64, ptr %t4935
  store i64 %r4944, ptr %t4945
  store i64 0, ptr %t4946
  %r4947 = load i64, ptr %t4945
  %r4948 = load i64, ptr %t4946
  %r4949 = icmp slt i64 %r4947, %r4948
  %r4950 = zext i1 %r4949 to i64
  store i64 %r4950, ptr %t4951
  %r4952 = load i64, ptr %t4951
  store i64 %r4952, ptr %t4953
  %r4954 = load i64, ptr %t4953
  %r4955 = icmp ne i64 %r4954, 0
  br i1 %r4955, label %L4957, label %L4956
L4956:
  %r4958 = load i64, ptr %t4935
  store i64 %r4958, ptr %t4959
  %r4960 = load i64, ptr %t4943
  store i64 %r4960, ptr %t4961
  %r4962 = load i64, ptr %t4961
  %r4963 = call i64 @rt_peek(i64 %r4962)
  store i64 %r4963, ptr %t4964
  %r4965 = load i64, ptr %t4959
  %r4966 = load i64, ptr %t4964
  %r4967 = icmp sge i64 %r4965, %r4966
  %r4968 = zext i1 %r4967 to i64
  store i64 %r4968, ptr %t4969
  %r4970 = load i64, ptr %t4969
  store i64 %r4970, ptr %t4953
  br label %L4957
L4957:
  %r4971 = load i64, ptr %t4953
  %r4972 = icmp ne i64 %r4971, 0
  store i64 zeroinitializer, ptr %t4973
  br i1 %r4972, label %L4974, label %L4976
L4974:
  %r4977 = load i64, ptr %t4943
  store i64 %r4977, ptr %t4978
  %r4979 = load i64, ptr %t4978
  %r4980 = call i64 @rt_peek(i64 %r4979)
  store i64 %r4980, ptr %t4981
  %r4982 = load i64, ptr %t4981
  %r4983 = call i64 @rt_oob(i64 %r4982)
  store i64 %r4983, ptr %t4984
  store i64 0, ptr %t4973
  br label %L4976
L4976:
  %r4985 = load i64, ptr %t4943
  store i64 %r4985, ptr %t4986
  store i64 16, ptr %t4987
  %r4988 = load i64, ptr %t4986
  %r4989 = load i64, ptr %t4987
  %r4990 = call i64 @rt_wadd(i64 %r4988, i64 %r4989, i64 7)
  store i64 %r4990, ptr %t4991
  %r4992 = load i64, ptr %t4991
  %r4993 = call i64 @rt_peek(i64 %r4992)
  store i64 %r4993, ptr %t4994
  %r4995 = load i64, ptr %t4935
  store i64 %r4995, ptr %t4996
  store i64 8, ptr %t4997
  %r4998 = load i64, ptr %t4996
  %r4999 = load i64, ptr %t4997
  %r5000 = call i64 @rt_wmul(i64 %r4998, i64 %r4999, i64 7)
  store i64 %r5000, ptr %t5001
  %r5002 = load i64, ptr %t4994
  %r5003 = load i64, ptr %t5001
  %r5004 = call i64 @rt_wadd(i64 %r5002, i64 %r5003, i64 7)
  store i64 %r5004, ptr %t5005
  %r5006 = load i64, ptr %t5005
  %r5007 = load i64, ptr %t4936
  store i64 %r5007, ptr %t5008
  %r5009 = load i64, ptr %t5008
  %r5010 = call i64 @rt_poke(i64 %r5006,i64 %r5009)
  store i64 %r5010, ptr %t5011
  store i64 0, ptr %t5012
  %r5013 = load i64, ptr %t5012
  ret i64 %r5013
}
define i64 @rt_vec_pushk(i64 %a111,i64 %a112,i64 %a113) {
entry:
  %t5014 = alloca i64
  %t5015 = alloca i64
  %t5016 = alloca i64
  %t5018 = alloca i64
  %t5021 = alloca i64
  %t5022 = alloca i64
  %t5026 = alloca i64
  %t5029 = alloca i64
  %t5032 = alloca i64
  %t5034 = alloca i64
  %t5037 = alloca i64
  %t5040 = alloca i64
  store i64 %a111, ptr %t5014
  store i64 %a112, ptr %t5015
  store i64 %a113, ptr %t5016
  %r5017 = load i64, ptr %t5014
  store i64 %r5017, ptr %t5018
  %r5019 = load i64, ptr %t5018
  %r5020 = call i64 @rt_vec_obj(i64 %r5019)
  store i64 %r5020, ptr %t5021
  store i64 24, ptr %t5022
  %r5023 = load i64, ptr %t5021
  %r5024 = load i64, ptr %t5022
  %r5025 = call i64 @rt_wadd(i64 %r5023, i64 %r5024, i64 7)
  store i64 %r5025, ptr %t5026
  %r5027 = load i64, ptr %t5026
  %r5028 = load i64, ptr %t5016
  store i64 %r5028, ptr %t5029
  %r5030 = load i64, ptr %t5029
  %r5031 = call i64 @rt_poke(i64 %r5027,i64 %r5030)
  store i64 %r5031, ptr %t5032
  %r5033 = load i64, ptr %t5014
  store i64 %r5033, ptr %t5034
  %r5035 = load i64, ptr %t5034
  %r5036 = load i64, ptr %t5015
  store i64 %r5036, ptr %t5037
  %r5038 = load i64, ptr %t5037
  %r5039 = call i64 @rt_vec_push(i64 %r5035,i64 %r5038)
  store i64 %r5039, ptr %t5040
  %r5041 = load i64, ptr %t5040
  ret i64 %r5041
}
define i64 @rt_vec_set_own(i64 %a114,i64 %a115,i64 %a116,i64 %a117) {
entry:
  %t5042 = alloca i64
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
  %t5089 = alloca i64
  %t5091 = alloca i64
  %t5082 = alloca i64
  %t5093 = alloca i64
  %t5094 = alloca i64
  %t5098 = alloca i64
  %t5101 = alloca i64
  %t5104 = alloca i64
  %t5106 = alloca i64
  %t5107 = alloca i64
  %t5111 = alloca i64
  %t5114 = alloca i64
  %t5116 = alloca i64
  %t5117 = alloca i64
  %t5121 = alloca i64
  %t5125 = alloca i64
  %t5127 = alloca i64
  %t5129 = alloca i64
  %t5132 = alloca i64
  %t5134 = alloca i64
  %t5136 = alloca i64
  %t5139 = alloca i64
  %t5142 = alloca i64
  %t5144 = alloca i64
  %t5147 = alloca i64
  %t5150 = alloca i64
  %t5151 = alloca i64
  store i64 %a114, ptr %t5042
  store i64 %a115, ptr %t5043
  store i64 %a116, ptr %t5044
  store i64 %a117, ptr %t5045
  %r5046 = load i64, ptr %t5042
  store i64 %r5046, ptr %t5047
  %r5048 = load i64, ptr %t5047
  %r5049 = call i64 @rt_vec_obj(i64 %r5048)
  store i64 %r5049, ptr %t5050
  %r5051 = load i64, ptr %t5050
  store i64 %r5051, ptr %t5052
  %r5053 = load i64, ptr %t5043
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
  %r5067 = load i64, ptr %t5043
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
  %r5086 = call i64 @rt_m_prefix()
  store i64 %r5086, ptr %t5087
  %r5088 = call i64 @rt_m_vec_index()
  store i64 %r5088, ptr %t5089
  %r5090 = call i64 @rt_die()
  store i64 %r5090, ptr %t5091
  store i64 0, ptr %t5082
  br label %L5085
L5085:
  %r5092 = load i64, ptr %t5052
  store i64 %r5092, ptr %t5093
  store i64 24, ptr %t5094
  %r5095 = load i64, ptr %t5093
  %r5096 = load i64, ptr %t5094
  %r5097 = call i64 @rt_wadd(i64 %r5095, i64 %r5096, i64 7)
  store i64 %r5097, ptr %t5098
  %r5099 = load i64, ptr %t5098
  %r5100 = load i64, ptr %t5045
  store i64 %r5100, ptr %t5101
  %r5102 = load i64, ptr %t5101
  %r5103 = call i64 @rt_poke(i64 %r5099,i64 %r5102)
  store i64 %r5103, ptr %t5104
  %r5105 = load i64, ptr %t5052
  store i64 %r5105, ptr %t5106
  store i64 16, ptr %t5107
  %r5108 = load i64, ptr %t5106
  %r5109 = load i64, ptr %t5107
  %r5110 = call i64 @rt_wadd(i64 %r5108, i64 %r5109, i64 7)
  store i64 %r5110, ptr %t5111
  %r5112 = load i64, ptr %t5111
  %r5113 = call i64 @rt_peek(i64 %r5112)
  store i64 %r5113, ptr %t5114
  %r5115 = load i64, ptr %t5043
  store i64 %r5115, ptr %t5116
  store i64 8, ptr %t5117
  %r5118 = load i64, ptr %t5116
  %r5119 = load i64, ptr %t5117
  %r5120 = call i64 @rt_wmul(i64 %r5118, i64 %r5119, i64 7)
  store i64 %r5120, ptr %t5121
  %r5122 = load i64, ptr %t5114
  %r5123 = load i64, ptr %t5121
  %r5124 = call i64 @rt_wadd(i64 %r5122, i64 %r5123, i64 7)
  store i64 %r5124, ptr %t5125
  %r5126 = load i64, ptr %t5125
  store i64 %r5126, ptr %t5127
  %r5128 = load i64, ptr %t5127
  store i64 %r5128, ptr %t5129
  %r5130 = load i64, ptr %t5129
  %r5131 = call i64 @rt_peek(i64 %r5130)
  store i64 %r5131, ptr %t5132
  %r5133 = load i64, ptr %t5132
  store i64 %r5133, ptr %t5134
  %r5135 = load i64, ptr %t5127
  store i64 %r5135, ptr %t5136
  %r5137 = load i64, ptr %t5136
  %r5138 = load i64, ptr %t5044
  store i64 %r5138, ptr %t5139
  %r5140 = load i64, ptr %t5139
  %r5141 = call i64 @rt_poke(i64 %r5137,i64 %r5140)
  store i64 %r5141, ptr %t5142
  %r5143 = load i64, ptr %t5045
  store i64 %r5143, ptr %t5144
  %r5145 = load i64, ptr %t5144
  %r5146 = load i64, ptr %t5134
  store i64 %r5146, ptr %t5147
  %r5148 = load i64, ptr %t5147
  %r5149 = call i64 @rt_vec_drop_elem(i64 %r5145,i64 %r5148)
  store i64 %r5149, ptr %t5150
  store i64 0, ptr %t5151
  %r5152 = load i64, ptr %t5151
  ret i64 %r5152
}
define i64 @rt_vec_pop(i64 %a118) {
entry:
  %t5153 = alloca i64
  %t5155 = alloca i64
  %t5158 = alloca i64
  %t5160 = alloca i64
  %t5162 = alloca i64
  %t5165 = alloca i64
  %t5167 = alloca i64
  %t5169 = alloca i64
  %t5170 = alloca i64
  %t5175 = alloca i64
  %t5183 = alloca i64
  %t5185 = alloca i64
  %t5187 = alloca i64
  %t5178 = alloca i64
  %t5189 = alloca i64
  %t5192 = alloca i64
  %t5193 = alloca i64
  %t5197 = alloca i64
  %t5200 = alloca i64
  %t5202 = alloca i64
  %t5203 = alloca i64
  %t5207 = alloca i64
  %t5210 = alloca i64
  %t5212 = alloca i64
  %t5213 = alloca i64
  %t5217 = alloca i64
  %t5218 = alloca i64
  %t5222 = alloca i64
  %t5226 = alloca i64
  %t5229 = alloca i64
  store i64 %a118, ptr %t5153
  %r5154 = load i64, ptr %t5153
  store i64 %r5154, ptr %t5155
  %r5156 = load i64, ptr %t5155
  %r5157 = call i64 @rt_vec_obj(i64 %r5156)
  store i64 %r5157, ptr %t5158
  %r5159 = load i64, ptr %t5158
  store i64 %r5159, ptr %t5160
  %r5161 = load i64, ptr %t5160
  store i64 %r5161, ptr %t5162
  %r5163 = load i64, ptr %t5162
  %r5164 = call i64 @rt_peek(i64 %r5163)
  store i64 %r5164, ptr %t5165
  %r5166 = load i64, ptr %t5165
  store i64 %r5166, ptr %t5167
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
  %r5182 = call i64 @rt_m_prefix()
  store i64 %r5182, ptr %t5183
  %r5184 = call i64 @rt_m_pop()
  store i64 %r5184, ptr %t5185
  %r5186 = call i64 @rt_die()
  store i64 %r5186, ptr %t5187
  store i64 0, ptr %t5178
  br label %L5181
L5181:
  %r5188 = load i64, ptr %t5160
  store i64 %r5188, ptr %t5189
  %r5190 = load i64, ptr %t5189
  %r5191 = load i64, ptr %t5167
  store i64 %r5191, ptr %t5192
  store i64 1, ptr %t5193
  %r5194 = load i64, ptr %t5192
  %r5195 = load i64, ptr %t5193
  %r5196 = call i64 @rt_wsub(i64 %r5194, i64 %r5195, i64 7)
  store i64 %r5196, ptr %t5197
  %r5198 = load i64, ptr %t5197
  %r5199 = call i64 @rt_poke(i64 %r5190,i64 %r5198)
  store i64 %r5199, ptr %t5200
  %r5201 = load i64, ptr %t5160
  store i64 %r5201, ptr %t5202
  store i64 16, ptr %t5203
  %r5204 = load i64, ptr %t5202
  %r5205 = load i64, ptr %t5203
  %r5206 = call i64 @rt_wadd(i64 %r5204, i64 %r5205, i64 7)
  store i64 %r5206, ptr %t5207
  %r5208 = load i64, ptr %t5207
  %r5209 = call i64 @rt_peek(i64 %r5208)
  store i64 %r5209, ptr %t5210
  %r5211 = load i64, ptr %t5167
  store i64 %r5211, ptr %t5212
  store i64 1, ptr %t5213
  %r5214 = load i64, ptr %t5212
  %r5215 = load i64, ptr %t5213
  %r5216 = call i64 @rt_wsub(i64 %r5214, i64 %r5215, i64 7)
  store i64 %r5216, ptr %t5217
  store i64 8, ptr %t5218
  %r5219 = load i64, ptr %t5217
  %r5220 = load i64, ptr %t5218
  %r5221 = call i64 @rt_wmul(i64 %r5219, i64 %r5220, i64 7)
  store i64 %r5221, ptr %t5222
  %r5223 = load i64, ptr %t5210
  %r5224 = load i64, ptr %t5222
  %r5225 = call i64 @rt_wadd(i64 %r5223, i64 %r5224, i64 7)
  store i64 %r5225, ptr %t5226
  %r5227 = load i64, ptr %t5226
  %r5228 = call i64 @rt_peek(i64 %r5227)
  store i64 %r5228, ptr %t5229
  %r5230 = load i64, ptr %t5229
  ret i64 %r5230
}
define i64 @rt_continuation(i64 %a119) {
entry:
  %t5231 = alloca i64
  %t5233 = alloca i64
  %t5234 = alloca i64
  %t5239 = alloca i64
  %t5241 = alloca i64
  %t5247 = alloca i64
  %t5248 = alloca i64
  %t5253 = alloca i64
  store i64 %a119, ptr %t5231
  %r5232 = load i64, ptr %t5231
  store i64 %r5232, ptr %t5233
  store i64 128, ptr %t5234
  %r5235 = load i64, ptr %t5233
  %r5236 = load i64, ptr %t5234
  %r5237 = icmp sge i64 %r5235, %r5236
  %r5238 = zext i1 %r5237 to i64
  store i64 %r5238, ptr %t5239
  %r5240 = load i64, ptr %t5239
  store i64 %r5240, ptr %t5241
  %r5242 = load i64, ptr %t5241
  %r5243 = icmp ne i64 %r5242, 0
  br i1 %r5243, label %L5244, label %L5245
L5244:
  %r5246 = load i64, ptr %t5231
  store i64 %r5246, ptr %t5247
  store i64 192, ptr %t5248
  %r5249 = load i64, ptr %t5247
  %r5250 = load i64, ptr %t5248
  %r5251 = icmp slt i64 %r5249, %r5250
  %r5252 = zext i1 %r5251 to i64
  store i64 %r5252, ptr %t5253
  %r5254 = load i64, ptr %t5253
  store i64 %r5254, ptr %t5241
  br label %L5245
L5245:
  %r5255 = load i64, ptr %t5241
  ret i64 %r5255
}
define i64 @rt_str_slice(i64 %a120,i64 %a121,i64 %a122) {
entry:
  %t5256 = alloca i64
  %t5257 = alloca i64
  %t5258 = alloca i64
  %t5260 = alloca i64
  %t5263 = alloca i64
  %t5266 = alloca i64
  %t5268 = alloca i64
  %t5270 = alloca i64
  %t5271 = alloca i64
  %t5276 = alloca i64
  %t5278 = alloca i64
  %t5284 = alloca i64
  %t5286 = alloca i64
  %t5291 = alloca i64
  %t5294 = alloca i64
  %t5300 = alloca i64
  %t5302 = alloca i64
  %t5307 = alloca i64
  %t5316 = alloca i64
  %t5318 = alloca i64
  %t5320 = alloca i64
  %t5311 = alloca i64
  %t5322 = alloca i64
  %t5325 = alloca i64
  %t5326 = alloca i64
  %t5330 = alloca i64
  %t5333 = alloca i64
  %t5335 = alloca i64
  %t5336 = alloca i64
  %t5338 = alloca i64
  %t5340 = alloca i64
  %t5342 = alloca i64
  %t5347 = alloca i64
  %t5355 = alloca i64
  %t5357 = alloca i64
  %t5361 = alloca i64
  %t5364 = alloca i64
  %t5367 = alloca i64
  %t5374 = alloca i64
  %t5370 = alloca i64
  %t5350 = alloca i64
  %t5378 = alloca i64
  %t5380 = alloca i64
  %t5385 = alloca i64
  %t5393 = alloca i64
  %t5395 = alloca i64
  %t5399 = alloca i64
  %t5402 = alloca i64
  %t5405 = alloca i64
  %t5412 = alloca i64
  %t5408 = alloca i64
  %t5388 = alloca i64
  %t5416 = alloca i64
  %t5424 = alloca i64
  %t5426 = alloca i64
  %t5428 = alloca i64
  %t5419 = alloca i64
  %t5430 = alloca i64
  %t5432 = alloca i64
  %t5434 = alloca i64
  %t5436 = alloca i64
  %t5441 = alloca i64
  %t5449 = alloca i64
  %t5452 = alloca i64
  %t5454 = alloca i64
  %t5456 = alloca i64
  %t5459 = alloca i64
  %t5461 = alloca i64
  %t5465 = alloca i64
  %t5468 = alloca i64
  %t5470 = alloca i64
  %t5471 = alloca i64
  %t5475 = alloca i64
  %t5478 = alloca i64
  %t5481 = alloca i64
  %t5484 = alloca i64
  %t5485 = alloca i64
  %t5489 = alloca i64
  %t5492 = alloca i64
  %t5494 = alloca i64
  %t5498 = alloca i64
  %t5501 = alloca i64
  %t5503 = alloca i64
  %t5507 = alloca i64
  %t5513 = alloca i64
  %t5515 = alloca i64
  %t5518 = alloca i64
  %t5520 = alloca i64
  %t5524 = alloca i64
  %t5527 = alloca i64
  %t5444 = alloca i64
  %t5529 = alloca i64
  store i64 %a120, ptr %t5256
  store i64 %a121, ptr %t5257
  store i64 %a122, ptr %t5258
  %r5259 = load i64, ptr %t5256
  store i64 %r5259, ptr %t5260
  %r5261 = load i64, ptr %t5260
  %r5262 = call i64 @rt_sv_obj(i64 %r5261)
  store i64 %r5262, ptr %t5263
  %r5264 = load i64, ptr %t5263
  %r5265 = call i64 @rt_peek(i64 %r5264)
  store i64 %r5265, ptr %t5266
  %r5267 = load i64, ptr %t5266
  store i64 %r5267, ptr %t5268
  %r5269 = load i64, ptr %t5257
  store i64 %r5269, ptr %t5270
  store i64 0, ptr %t5271
  %r5272 = load i64, ptr %t5270
  %r5273 = load i64, ptr %t5271
  %r5274 = icmp slt i64 %r5272, %r5273
  %r5275 = zext i1 %r5274 to i64
  store i64 %r5275, ptr %t5276
  %r5277 = load i64, ptr %t5276
  store i64 %r5277, ptr %t5278
  %r5279 = load i64, ptr %t5278
  %r5280 = icmp ne i64 %r5279, 0
  br i1 %r5280, label %L5282, label %L5281
L5281:
  %r5283 = load i64, ptr %t5258
  store i64 %r5283, ptr %t5284
  %r5285 = load i64, ptr %t5257
  store i64 %r5285, ptr %t5286
  %r5287 = load i64, ptr %t5284
  %r5288 = load i64, ptr %t5286
  %r5289 = icmp slt i64 %r5287, %r5288
  %r5290 = zext i1 %r5289 to i64
  store i64 %r5290, ptr %t5291
  %r5292 = load i64, ptr %t5291
  store i64 %r5292, ptr %t5278
  br label %L5282
L5282:
  %r5293 = load i64, ptr %t5278
  store i64 %r5293, ptr %t5294
  %r5295 = load i64, ptr %t5294
  %r5296 = icmp ne i64 %r5295, 0
  br i1 %r5296, label %L5298, label %L5297
L5297:
  %r5299 = load i64, ptr %t5258
  store i64 %r5299, ptr %t5300
  %r5301 = load i64, ptr %t5268
  store i64 %r5301, ptr %t5302
  %r5303 = load i64, ptr %t5300
  %r5304 = load i64, ptr %t5302
  %r5305 = icmp sgt i64 %r5303, %r5304
  %r5306 = zext i1 %r5305 to i64
  store i64 %r5306, ptr %t5307
  %r5308 = load i64, ptr %t5307
  store i64 %r5308, ptr %t5294
  br label %L5298
L5298:
  %r5309 = load i64, ptr %t5294
  %r5310 = icmp ne i64 %r5309, 0
  store i64 zeroinitializer, ptr %t5311
  br i1 %r5310, label %L5312, label %L5314
L5312:
  %r5315 = call i64 @rt_m_prefix()
  store i64 %r5315, ptr %t5316
  %r5317 = call i64 @rt_m_slice()
  store i64 %r5317, ptr %t5318
  %r5319 = call i64 @rt_die()
  store i64 %r5319, ptr %t5320
  store i64 0, ptr %t5311
  br label %L5314
L5314:
  %r5321 = load i64, ptr %t5256
  store i64 %r5321, ptr %t5322
  %r5323 = load i64, ptr %t5322
  %r5324 = call i64 @rt_sv_obj(i64 %r5323)
  store i64 %r5324, ptr %t5325
  store i64 16, ptr %t5326
  %r5327 = load i64, ptr %t5325
  %r5328 = load i64, ptr %t5326
  %r5329 = call i64 @rt_wadd(i64 %r5327, i64 %r5328, i64 7)
  store i64 %r5329, ptr %t5330
  %r5331 = load i64, ptr %t5330
  %r5332 = call i64 @rt_peek(i64 %r5331)
  store i64 %r5332, ptr %t5333
  %r5334 = load i64, ptr %t5333
  store i64 %r5334, ptr %t5335
  store i64 0, ptr %t5336
  %r5337 = load i64, ptr %t5336
  store i64 %r5337, ptr %t5338
  %r5339 = load i64, ptr %t5257
  store i64 %r5339, ptr %t5340
  %r5341 = load i64, ptr %t5268
  store i64 %r5341, ptr %t5342
  %r5343 = load i64, ptr %t5340
  %r5344 = load i64, ptr %t5342
  %r5345 = icmp slt i64 %r5343, %r5344
  %r5346 = zext i1 %r5345 to i64
  store i64 %r5346, ptr %t5347
  %r5348 = load i64, ptr %t5347
  %r5349 = icmp ne i64 %r5348, 0
  store i64 zeroinitializer, ptr %t5350
  br i1 %r5349, label %L5351, label %L5353
L5351:
  %r5354 = load i64, ptr %t5335
  store i64 %r5354, ptr %t5355
  %r5356 = load i64, ptr %t5257
  store i64 %r5356, ptr %t5357
  %r5358 = load i64, ptr %t5355
  %r5359 = load i64, ptr %t5357
  %r5360 = call i64 @rt_wadd(i64 %r5358, i64 %r5359, i64 7)
  store i64 %r5360, ptr %t5361
  %r5362 = load i64, ptr %t5361
  %r5363 = call i64 @rt_peek8(i64 %r5362)
  store i64 %r5363, ptr %t5364
  %r5365 = load i64, ptr %t5364
  %r5366 = call i64 @rt_continuation(i64 %r5365)
  store i64 %r5366, ptr %t5367
  %r5368 = load i64, ptr %t5367
  %r5369 = icmp ne i64 %r5368, 0
  store i64 zeroinitializer, ptr %t5370
  br i1 %r5369, label %L5371, label %L5373
L5371:
  store i64 1, ptr %t5374
  %r5375 = load i64, ptr %t5374
  store i64 %r5375, ptr %t5338
  store i64 0, ptr %t5370
  br label %L5373
L5373:
  %r5376 = load i64, ptr %t5370
  store i64 %r5376, ptr %t5350
  br label %L5353
L5353:
  %r5377 = load i64, ptr %t5258
  store i64 %r5377, ptr %t5378
  %r5379 = load i64, ptr %t5268
  store i64 %r5379, ptr %t5380
  %r5381 = load i64, ptr %t5378
  %r5382 = load i64, ptr %t5380
  %r5383 = icmp slt i64 %r5381, %r5382
  %r5384 = zext i1 %r5383 to i64
  store i64 %r5384, ptr %t5385
  %r5386 = load i64, ptr %t5385
  %r5387 = icmp ne i64 %r5386, 0
  store i64 zeroinitializer, ptr %t5388
  br i1 %r5387, label %L5389, label %L5391
L5389:
  %r5392 = load i64, ptr %t5335
  store i64 %r5392, ptr %t5393
  %r5394 = load i64, ptr %t5258
  store i64 %r5394, ptr %t5395
  %r5396 = load i64, ptr %t5393
  %r5397 = load i64, ptr %t5395
  %r5398 = call i64 @rt_wadd(i64 %r5396, i64 %r5397, i64 7)
  store i64 %r5398, ptr %t5399
  %r5400 = load i64, ptr %t5399
  %r5401 = call i64 @rt_peek8(i64 %r5400)
  store i64 %r5401, ptr %t5402
  %r5403 = load i64, ptr %t5402
  %r5404 = call i64 @rt_continuation(i64 %r5403)
  store i64 %r5404, ptr %t5405
  %r5406 = load i64, ptr %t5405
  %r5407 = icmp ne i64 %r5406, 0
  store i64 zeroinitializer, ptr %t5408
  br i1 %r5407, label %L5409, label %L5411
L5409:
  store i64 1, ptr %t5412
  %r5413 = load i64, ptr %t5412
  store i64 %r5413, ptr %t5338
  store i64 0, ptr %t5408
  br label %L5411
L5411:
  %r5414 = load i64, ptr %t5408
  store i64 %r5414, ptr %t5388
  br label %L5391
L5391:
  %r5415 = load i64, ptr %t5338
  store i64 %r5415, ptr %t5416
  %r5417 = load i64, ptr %t5416
  %r5418 = icmp ne i64 %r5417, 0
  store i64 zeroinitializer, ptr %t5419
  br i1 %r5418, label %L5420, label %L5422
L5420:
  %r5423 = call i64 @rt_m_prefix()
  store i64 %r5423, ptr %t5424
  %r5425 = call i64 @rt_m_utf8()
  store i64 %r5425, ptr %t5426
  %r5427 = call i64 @rt_die()
  store i64 %r5427, ptr %t5428
  store i64 0, ptr %t5419
  br label %L5422
L5422:
  %r5429 = call i64 @rt_str_new()
  store i64 %r5429, ptr %t5430
  %r5431 = load i64, ptr %t5430
  store i64 %r5431, ptr %t5432
  %r5433 = load i64, ptr %t5258
  store i64 %r5433, ptr %t5434
  %r5435 = load i64, ptr %t5257
  store i64 %r5435, ptr %t5436
  %r5437 = load i64, ptr %t5434
  %r5438 = load i64, ptr %t5436
  %r5439 = icmp sgt i64 %r5437, %r5438
  %r5440 = zext i1 %r5439 to i64
  store i64 %r5440, ptr %t5441
  %r5442 = load i64, ptr %t5441
  %r5443 = icmp ne i64 %r5442, 0
  store i64 zeroinitializer, ptr %t5444
  br i1 %r5443, label %L5445, label %L5447
L5445:
  %r5448 = load i64, ptr %t5432
  store i64 %r5448, ptr %t5449
  %r5450 = load i64, ptr %t5449
  %r5451 = call i64 @rt_sv_obj(i64 %r5450)
  store i64 %r5451, ptr %t5452
  %r5453 = load i64, ptr %t5452
  store i64 %r5453, ptr %t5454
  %r5455 = load i64, ptr %t5454
  store i64 %r5455, ptr %t5456
  %r5457 = load i64, ptr %t5456
  %r5458 = load i64, ptr %t5258
  store i64 %r5458, ptr %t5459
  %r5460 = load i64, ptr %t5257
  store i64 %r5460, ptr %t5461
  %r5462 = load i64, ptr %t5459
  %r5463 = load i64, ptr %t5461
  %r5464 = call i64 @rt_wsub(i64 %r5462, i64 %r5463, i64 7)
  store i64 %r5464, ptr %t5465
  %r5466 = load i64, ptr %t5465
  %r5467 = call i64 @rt_s_reserve(i64 %r5457,i64 %r5466)
  store i64 %r5467, ptr %t5468
  %r5469 = load i64, ptr %t5454
  store i64 %r5469, ptr %t5470
  store i64 16, ptr %t5471
  %r5472 = load i64, ptr %t5470
  %r5473 = load i64, ptr %t5471
  %r5474 = call i64 @rt_wadd(i64 %r5472, i64 %r5473, i64 7)
  store i64 %r5474, ptr %t5475
  %r5476 = load i64, ptr %t5475
  %r5477 = call i64 @rt_peek(i64 %r5476)
  store i64 %r5477, ptr %t5478
  %r5479 = load i64, ptr %t5478
  %r5480 = load i64, ptr %t5256
  store i64 %r5480, ptr %t5481
  %r5482 = load i64, ptr %t5481
  %r5483 = call i64 @rt_sv_obj(i64 %r5482)
  store i64 %r5483, ptr %t5484
  store i64 16, ptr %t5485
  %r5486 = load i64, ptr %t5484
  %r5487 = load i64, ptr %t5485
  %r5488 = call i64 @rt_wadd(i64 %r5486, i64 %r5487, i64 7)
  store i64 %r5488, ptr %t5489
  %r5490 = load i64, ptr %t5489
  %r5491 = call i64 @rt_peek(i64 %r5490)
  store i64 %r5491, ptr %t5492
  %r5493 = load i64, ptr %t5257
  store i64 %r5493, ptr %t5494
  %r5495 = load i64, ptr %t5492
  %r5496 = load i64, ptr %t5494
  %r5497 = call i64 @rt_wadd(i64 %r5495, i64 %r5496, i64 7)
  store i64 %r5497, ptr %t5498
  %r5499 = load i64, ptr %t5498
  %r5500 = load i64, ptr %t5258
  store i64 %r5500, ptr %t5501
  %r5502 = load i64, ptr %t5257
  store i64 %r5502, ptr %t5503
  %r5504 = load i64, ptr %t5501
  %r5505 = load i64, ptr %t5503
  %r5506 = call i64 @rt_wsub(i64 %r5504, i64 %r5505, i64 7)
  store i64 %r5506, ptr %t5507
  %r5508 = load i64, ptr %t5507
  %r5509 = load i64, ptr %t5478
  %r5510 = load i64, ptr %t5498
  %r5511 = load i64, ptr %t5507
  %r5512 = call i64 @memcpy(i64 %r5509, i64 %r5510, i64 %r5511)
  store i64 %r5512, ptr %t5513
  %r5514 = load i64, ptr %t5454
  store i64 %r5514, ptr %t5515
  %r5516 = load i64, ptr %t5515
  %r5517 = load i64, ptr %t5258
  store i64 %r5517, ptr %t5518
  %r5519 = load i64, ptr %t5257
  store i64 %r5519, ptr %t5520
  %r5521 = load i64, ptr %t5518
  %r5522 = load i64, ptr %t5520
  %r5523 = call i64 @rt_wsub(i64 %r5521, i64 %r5522, i64 7)
  store i64 %r5523, ptr %t5524
  %r5525 = load i64, ptr %t5524
  %r5526 = call i64 @rt_poke(i64 %r5516,i64 %r5525)
  store i64 %r5526, ptr %t5527
  store i64 0, ptr %t5444
  br label %L5447
L5447:
  %r5528 = load i64, ptr %t5432
  store i64 %r5528, ptr %t5529
  %r5530 = load i64, ptr %t5529
  ret i64 %r5530
}
define i64 @rt_vec_slice(i64 %a123,i64 %a124,i64 %a125) {
entry:
  %t5531 = alloca i64
  %t5532 = alloca i64
  %t5533 = alloca i64
  %t5535 = alloca i64
  %t5538 = alloca i64
  %t5541 = alloca i64
  %t5543 = alloca i64
  %t5545 = alloca i64
  %t5546 = alloca i64
  %t5551 = alloca i64
  %t5553 = alloca i64
  %t5559 = alloca i64
  %t5561 = alloca i64
  %t5566 = alloca i64
  %t5569 = alloca i64
  %t5575 = alloca i64
  %t5577 = alloca i64
  %t5582 = alloca i64
  %t5591 = alloca i64
  %t5593 = alloca i64
  %t5595 = alloca i64
  %t5586 = alloca i64
  %t5597 = alloca i64
  %t5600 = alloca i64
  %t5601 = alloca i64
  %t5605 = alloca i64
  %t5608 = alloca i64
  %t5610 = alloca i64
  %t5612 = alloca i64
  %t5614 = alloca i64
  %t5616 = alloca i64
  %t5619 = alloca i64
  %t5620 = alloca i64
  %t5624 = alloca i64
  %t5627 = alloca i64
  %t5630 = alloca i64
  %t5632 = alloca i64
  %t5634 = alloca i64
  %t5639 = alloca i64
  %t5647 = alloca i64
  %t5649 = alloca i64
  %t5653 = alloca i64
  %t5655 = alloca i64
  %t5656 = alloca i64
  %t5660 = alloca i64
  %t5665 = alloca i64
  %t5673 = alloca i64
  %t5668 = alloca i64
  %t5675 = alloca i64
  %t5677 = alloca i64
  %t5681 = alloca i64
  %t5682 = alloca i64
  %t5686 = alloca i64
  %t5690 = alloca i64
  %t5692 = alloca i64
  %t5694 = alloca i64
  %t5695 = alloca i64
  %t5700 = alloca i64
  %t5708 = alloca i64
  %t5703 = alloca i64
  %t5710 = alloca i64
  %t5713 = alloca i64
  %t5714 = alloca i64
  %t5718 = alloca i64
  %t5721 = alloca i64
  %t5724 = alloca i64
  %t5726 = alloca i64
  %t5729 = alloca i64
  %t5730 = alloca i64
  %t5734 = alloca i64
  %t5737 = alloca i64
  %t5739 = alloca i64
  %t5743 = alloca i64
  %t5746 = alloca i64
  %t5748 = alloca i64
  %t5750 = alloca i64
  %t5755 = alloca i64
  %t5757 = alloca i64
  %t5762 = alloca i64
  %t5766 = alloca i64
  %t5769 = alloca i64
  %t5772 = alloca i64
  %t5773 = alloca i64
  %t5777 = alloca i64
  %t5780 = alloca i64
  %t5782 = alloca i64
  %t5783 = alloca i64
  %t5787 = alloca i64
  %t5791 = alloca i64
  %t5794 = alloca i64
  %t5797 = alloca i64
  %t5799 = alloca i64
  %t5801 = alloca i64
  %t5803 = alloca i64
  %t5805 = alloca i64
  %t5809 = alloca i64
  %t5810 = alloca i64
  %t5814 = alloca i64
  %t5818 = alloca i64
  %t5821 = alloca i64
  %t5824 = alloca i64
  %t5826 = alloca i64
  %t5829 = alloca i64
  %t5832 = alloca i64
  %t5834 = alloca i64
  %t5838 = alloca i64
  %t5839 = alloca i64
  %t5843 = alloca i64
  %t5846 = alloca i64
  %t5847 = alloca i64
  %t5851 = alloca i64
  %t5642 = alloca i64
  %t5854 = alloca i64
  store i64 %a123, ptr %t5531
  store i64 %a124, ptr %t5532
  store i64 %a125, ptr %t5533
  %r5534 = load i64, ptr %t5531
  store i64 %r5534, ptr %t5535
  %r5536 = load i64, ptr %t5535
  %r5537 = call i64 @rt_vec_obj(i64 %r5536)
  store i64 %r5537, ptr %t5538
  %r5539 = load i64, ptr %t5538
  %r5540 = call i64 @rt_peek(i64 %r5539)
  store i64 %r5540, ptr %t5541
  %r5542 = load i64, ptr %t5541
  store i64 %r5542, ptr %t5543
  %r5544 = load i64, ptr %t5532
  store i64 %r5544, ptr %t5545
  store i64 0, ptr %t5546
  %r5547 = load i64, ptr %t5545
  %r5548 = load i64, ptr %t5546
  %r5549 = icmp slt i64 %r5547, %r5548
  %r5550 = zext i1 %r5549 to i64
  store i64 %r5550, ptr %t5551
  %r5552 = load i64, ptr %t5551
  store i64 %r5552, ptr %t5553
  %r5554 = load i64, ptr %t5553
  %r5555 = icmp ne i64 %r5554, 0
  br i1 %r5555, label %L5557, label %L5556
L5556:
  %r5558 = load i64, ptr %t5533
  store i64 %r5558, ptr %t5559
  %r5560 = load i64, ptr %t5532
  store i64 %r5560, ptr %t5561
  %r5562 = load i64, ptr %t5559
  %r5563 = load i64, ptr %t5561
  %r5564 = icmp slt i64 %r5562, %r5563
  %r5565 = zext i1 %r5564 to i64
  store i64 %r5565, ptr %t5566
  %r5567 = load i64, ptr %t5566
  store i64 %r5567, ptr %t5553
  br label %L5557
L5557:
  %r5568 = load i64, ptr %t5553
  store i64 %r5568, ptr %t5569
  %r5570 = load i64, ptr %t5569
  %r5571 = icmp ne i64 %r5570, 0
  br i1 %r5571, label %L5573, label %L5572
L5572:
  %r5574 = load i64, ptr %t5533
  store i64 %r5574, ptr %t5575
  %r5576 = load i64, ptr %t5543
  store i64 %r5576, ptr %t5577
  %r5578 = load i64, ptr %t5575
  %r5579 = load i64, ptr %t5577
  %r5580 = icmp sgt i64 %r5578, %r5579
  %r5581 = zext i1 %r5580 to i64
  store i64 %r5581, ptr %t5582
  %r5583 = load i64, ptr %t5582
  store i64 %r5583, ptr %t5569
  br label %L5573
L5573:
  %r5584 = load i64, ptr %t5569
  %r5585 = icmp ne i64 %r5584, 0
  store i64 zeroinitializer, ptr %t5586
  br i1 %r5585, label %L5587, label %L5589
L5587:
  %r5590 = call i64 @rt_m_prefix()
  store i64 %r5590, ptr %t5591
  %r5592 = call i64 @rt_m_slice()
  store i64 %r5592, ptr %t5593
  %r5594 = call i64 @rt_die()
  store i64 %r5594, ptr %t5595
  store i64 0, ptr %t5586
  br label %L5589
L5589:
  %r5596 = load i64, ptr %t5531
  store i64 %r5596, ptr %t5597
  %r5598 = load i64, ptr %t5597
  %r5599 = call i64 @rt_v_slot(i64 %r5598)
  store i64 %r5599, ptr %t5600
  store i64 24, ptr %t5601
  %r5602 = load i64, ptr %t5600
  %r5603 = load i64, ptr %t5601
  %r5604 = call i64 @rt_wadd(i64 %r5602, i64 %r5603, i64 7)
  store i64 %r5604, ptr %t5605
  %r5606 = load i64, ptr %t5605
  %r5607 = call i64 @rt_peek(i64 %r5606)
  store i64 %r5607, ptr %t5608
  %r5609 = load i64, ptr %t5608
  store i64 %r5609, ptr %t5610
  %r5611 = call i64 @rt_vec_new()
  store i64 %r5611, ptr %t5612
  %r5613 = load i64, ptr %t5612
  store i64 %r5613, ptr %t5614
  %r5615 = load i64, ptr %t5614
  store i64 %r5615, ptr %t5616
  %r5617 = load i64, ptr %t5616
  %r5618 = call i64 @rt_v_slot(i64 %r5617)
  store i64 %r5618, ptr %t5619
  store i64 24, ptr %t5620
  %r5621 = load i64, ptr %t5619
  %r5622 = load i64, ptr %t5620
  %r5623 = call i64 @rt_wadd(i64 %r5621, i64 %r5622, i64 7)
  store i64 %r5623, ptr %t5624
  %r5625 = load i64, ptr %t5624
  %r5626 = load i64, ptr %t5610
  store i64 %r5626, ptr %t5627
  %r5628 = load i64, ptr %t5627
  %r5629 = call i64 @rt_poke(i64 %r5625,i64 %r5628)
  store i64 %r5629, ptr %t5630
  %r5631 = load i64, ptr %t5533
  store i64 %r5631, ptr %t5632
  %r5633 = load i64, ptr %t5532
  store i64 %r5633, ptr %t5634
  %r5635 = load i64, ptr %t5632
  %r5636 = load i64, ptr %t5634
  %r5637 = icmp sgt i64 %r5635, %r5636
  %r5638 = zext i1 %r5637 to i64
  store i64 %r5638, ptr %t5639
  %r5640 = load i64, ptr %t5639
  %r5641 = icmp ne i64 %r5640, 0
  store i64 zeroinitializer, ptr %t5642
  br i1 %r5641, label %L5643, label %L5645
L5643:
  %r5646 = load i64, ptr %t5533
  store i64 %r5646, ptr %t5647
  %r5648 = load i64, ptr %t5532
  store i64 %r5648, ptr %t5649
  %r5650 = load i64, ptr %t5647
  %r5651 = load i64, ptr %t5649
  %r5652 = call i64 @rt_wsub(i64 %r5650, i64 %r5651, i64 7)
  store i64 %r5652, ptr %t5653
  %r5654 = call i64 @rt_max_word()
  store i64 %r5654, ptr %t5655
  store i64 8, ptr %t5656
  %r5657 = load i64, ptr %t5655
  %r5658 = load i64, ptr %t5656
  %r5659 = call i64 @rt_wquotient(i64 %r5657, i64 %r5658, i64 7)
  store i64 %r5659, ptr %t5660
  %r5661 = load i64, ptr %t5653
  %r5662 = load i64, ptr %t5660
  %r5663 = icmp sgt i64 %r5661, %r5662
  %r5664 = zext i1 %r5663 to i64
  store i64 %r5664, ptr %t5665
  %r5666 = load i64, ptr %t5665
  %r5667 = icmp ne i64 %r5666, 0
  store i64 zeroinitializer, ptr %t5668
  br i1 %r5667, label %L5669, label %L5671
L5669:
  %r5672 = call i64 @rt_sv_fail()
  store i64 %r5672, ptr %t5673
  store i64 0, ptr %t5668
  br label %L5671
L5671:
  %r5674 = load i64, ptr %t5533
  store i64 %r5674, ptr %t5675
  %r5676 = load i64, ptr %t5532
  store i64 %r5676, ptr %t5677
  %r5678 = load i64, ptr %t5675
  %r5679 = load i64, ptr %t5677
  %r5680 = call i64 @rt_wsub(i64 %r5678, i64 %r5679, i64 7)
  store i64 %r5680, ptr %t5681
  store i64 8, ptr %t5682
  %r5683 = load i64, ptr %t5681
  %r5684 = load i64, ptr %t5682
  %r5685 = call i64 @rt_wmul(i64 %r5683, i64 %r5684, i64 7)
  store i64 %r5685, ptr %t5686
  %r5687 = load i64, ptr %t5686
  %r5688 = load i64, ptr %t5686
  %r5689 = call i64 @malloc(i64 %r5688)
  store i64 %r5689, ptr %t5690
  %r5691 = load i64, ptr %t5690
  store i64 %r5691, ptr %t5692
  %r5693 = load i64, ptr %t5692
  store i64 %r5693, ptr %t5694
  store i64 0, ptr %t5695
  %r5696 = load i64, ptr %t5694
  %r5697 = load i64, ptr %t5695
  %r5698 = icmp eq i64 %r5696, %r5697
  %r5699 = zext i1 %r5698 to i64
  store i64 %r5699, ptr %t5700
  %r5701 = load i64, ptr %t5700
  %r5702 = icmp ne i64 %r5701, 0
  store i64 zeroinitializer, ptr %t5703
  br i1 %r5702, label %L5704, label %L5706
L5704:
  %r5707 = call i64 @rt_sv_fail()
  store i64 %r5707, ptr %t5708
  store i64 0, ptr %t5703
  br label %L5706
L5706:
  %r5709 = load i64, ptr %t5614
  store i64 %r5709, ptr %t5710
  %r5711 = load i64, ptr %t5710
  %r5712 = call i64 @rt_v_slot(i64 %r5711)
  store i64 %r5712, ptr %t5713
  store i64 16, ptr %t5714
  %r5715 = load i64, ptr %t5713
  %r5716 = load i64, ptr %t5714
  %r5717 = call i64 @rt_wadd(i64 %r5715, i64 %r5716, i64 7)
  store i64 %r5717, ptr %t5718
  %r5719 = load i64, ptr %t5718
  %r5720 = load i64, ptr %t5692
  store i64 %r5720, ptr %t5721
  %r5722 = load i64, ptr %t5721
  %r5723 = call i64 @rt_poke(i64 %r5719,i64 %r5722)
  store i64 %r5723, ptr %t5724
  %r5725 = load i64, ptr %t5614
  store i64 %r5725, ptr %t5726
  %r5727 = load i64, ptr %t5726
  %r5728 = call i64 @rt_v_slot(i64 %r5727)
  store i64 %r5728, ptr %t5729
  store i64 8, ptr %t5730
  %r5731 = load i64, ptr %t5729
  %r5732 = load i64, ptr %t5730
  %r5733 = call i64 @rt_wadd(i64 %r5731, i64 %r5732, i64 7)
  store i64 %r5733, ptr %t5734
  %r5735 = load i64, ptr %t5734
  %r5736 = load i64, ptr %t5533
  store i64 %r5736, ptr %t5737
  %r5738 = load i64, ptr %t5532
  store i64 %r5738, ptr %t5739
  %r5740 = load i64, ptr %t5737
  %r5741 = load i64, ptr %t5739
  %r5742 = call i64 @rt_wsub(i64 %r5740, i64 %r5741, i64 7)
  store i64 %r5742, ptr %t5743
  %r5744 = load i64, ptr %t5743
  %r5745 = call i64 @rt_poke(i64 %r5735,i64 %r5744)
  store i64 %r5745, ptr %t5746
  %r5747 = load i64, ptr %t5532
  store i64 %r5747, ptr %t5748
  %r5749 = load i64, ptr %t5748
  store i64 %r5749, ptr %t5750
  br label %L5751
L5751:
  %r5754 = load i64, ptr %t5750
  store i64 %r5754, ptr %t5755
  %r5756 = load i64, ptr %t5533
  store i64 %r5756, ptr %t5757
  %r5758 = load i64, ptr %t5755
  %r5759 = load i64, ptr %t5757
  %r5760 = icmp slt i64 %r5758, %r5759
  %r5761 = zext i1 %r5760 to i64
  store i64 %r5761, ptr %t5762
  %r5763 = load i64, ptr %t5762
  %r5764 = icmp ne i64 %r5763, 0
  br i1 %r5764, label %L5752, label %L5753
L5752:
  %r5765 = load i64, ptr %t5610
  store i64 %r5765, ptr %t5766
  %r5767 = load i64, ptr %t5766
  %r5768 = load i64, ptr %t5531
  store i64 %r5768, ptr %t5769
  %r5770 = load i64, ptr %t5769
  %r5771 = call i64 @rt_v_slot(i64 %r5770)
  store i64 %r5771, ptr %t5772
  store i64 16, ptr %t5773
  %r5774 = load i64, ptr %t5772
  %r5775 = load i64, ptr %t5773
  %r5776 = call i64 @rt_wadd(i64 %r5774, i64 %r5775, i64 7)
  store i64 %r5776, ptr %t5777
  %r5778 = load i64, ptr %t5777
  %r5779 = call i64 @rt_peek(i64 %r5778)
  store i64 %r5779, ptr %t5780
  %r5781 = load i64, ptr %t5750
  store i64 %r5781, ptr %t5782
  store i64 8, ptr %t5783
  %r5784 = load i64, ptr %t5782
  %r5785 = load i64, ptr %t5783
  %r5786 = call i64 @rt_wmul(i64 %r5784, i64 %r5785, i64 7)
  store i64 %r5786, ptr %t5787
  %r5788 = load i64, ptr %t5780
  %r5789 = load i64, ptr %t5787
  %r5790 = call i64 @rt_wadd(i64 %r5788, i64 %r5789, i64 7)
  store i64 %r5790, ptr %t5791
  %r5792 = load i64, ptr %t5791
  %r5793 = call i64 @rt_peek(i64 %r5792)
  store i64 %r5793, ptr %t5794
  %r5795 = load i64, ptr %t5794
  %r5796 = call i64 @rt_vec_copy_elem(i64 %r5767,i64 %r5795)
  store i64 %r5796, ptr %t5797
  %r5798 = load i64, ptr %t5797
  store i64 %r5798, ptr %t5799
  %r5800 = load i64, ptr %t5692
  store i64 %r5800, ptr %t5801
  %r5802 = load i64, ptr %t5750
  store i64 %r5802, ptr %t5803
  %r5804 = load i64, ptr %t5532
  store i64 %r5804, ptr %t5805
  %r5806 = load i64, ptr %t5803
  %r5807 = load i64, ptr %t5805
  %r5808 = call i64 @rt_wsub(i64 %r5806, i64 %r5807, i64 7)
  store i64 %r5808, ptr %t5809
  store i64 8, ptr %t5810
  %r5811 = load i64, ptr %t5809
  %r5812 = load i64, ptr %t5810
  %r5813 = call i64 @rt_wmul(i64 %r5811, i64 %r5812, i64 7)
  store i64 %r5813, ptr %t5814
  %r5815 = load i64, ptr %t5801
  %r5816 = load i64, ptr %t5814
  %r5817 = call i64 @rt_wadd(i64 %r5815, i64 %r5816, i64 7)
  store i64 %r5817, ptr %t5818
  %r5819 = load i64, ptr %t5818
  %r5820 = load i64, ptr %t5799
  store i64 %r5820, ptr %t5821
  %r5822 = load i64, ptr %t5821
  %r5823 = call i64 @rt_poke(i64 %r5819,i64 %r5822)
  store i64 %r5823, ptr %t5824
  %r5825 = load i64, ptr %t5614
  store i64 %r5825, ptr %t5826
  %r5827 = load i64, ptr %t5826
  %r5828 = call i64 @rt_v_slot(i64 %r5827)
  store i64 %r5828, ptr %t5829
  %r5830 = load i64, ptr %t5829
  %r5831 = load i64, ptr %t5750
  store i64 %r5831, ptr %t5832
  %r5833 = load i64, ptr %t5532
  store i64 %r5833, ptr %t5834
  %r5835 = load i64, ptr %t5832
  %r5836 = load i64, ptr %t5834
  %r5837 = call i64 @rt_wsub(i64 %r5835, i64 %r5836, i64 7)
  store i64 %r5837, ptr %t5838
  store i64 1, ptr %t5839
  %r5840 = load i64, ptr %t5838
  %r5841 = load i64, ptr %t5839
  %r5842 = call i64 @rt_wadd(i64 %r5840, i64 %r5841, i64 7)
  store i64 %r5842, ptr %t5843
  %r5844 = load i64, ptr %t5843
  %r5845 = call i64 @rt_poke(i64 %r5830,i64 %r5844)
  store i64 %r5845, ptr %t5846
  store i64 1, ptr %t5847
  %r5848 = load i64, ptr %t5750
  %r5849 = load i64, ptr %t5847
  %r5850 = call i64 @rt_wadd(i64 %r5848, i64 %r5849, i64 7)
  store i64 %r5850, ptr %t5851
  %r5852 = load i64, ptr %t5851
  store i64 %r5852, ptr %t5750
  br label %L5751
L5753:
  store i64 0, ptr %t5642
  br label %L5645
L5645:
  %r5853 = load i64, ptr %t5614
  store i64 %r5853, ptr %t5854
  %r5855 = load i64, ptr %t5854
  ret i64 %r5855
}
define i64 @rt_vec_copy(i64 %a126) {
entry:
  %t5856 = alloca i64
  %t5858 = alloca i64
  %t5860 = alloca i64
  %t5863 = alloca i64
  %t5866 = alloca i64
  %t5869 = alloca i64
  %t5872 = alloca i64
  store i64 %a126, ptr %t5856
  %r5857 = load i64, ptr %t5856
  store i64 %r5857, ptr %t5858
  %r5859 = load i64, ptr %t5858
  store i64 0, ptr %t5860
  %r5861 = load i64, ptr %t5860
  %r5862 = load i64, ptr %t5856
  store i64 %r5862, ptr %t5863
  %r5864 = load i64, ptr %t5863
  %r5865 = call i64 @rt_vec_obj(i64 %r5864)
  store i64 %r5865, ptr %t5866
  %r5867 = load i64, ptr %t5866
  %r5868 = call i64 @rt_peek(i64 %r5867)
  store i64 %r5868, ptr %t5869
  %r5870 = load i64, ptr %t5869
  %r5871 = call i64 @rt_vec_slice(i64 %r5859,i64 %r5861,i64 %r5870)
  store i64 %r5871, ptr %t5872
  %r5873 = load i64, ptr %t5872
  ret i64 %r5873
}
define i64 @rt_box_mem(i64 %a127,i64 %a128) {
entry:
  %t5874 = alloca i64
  %t5875 = alloca i64
  %t5877 = alloca i64
  %t5881 = alloca i64
  %t5883 = alloca i64
  %t5885 = alloca i64
  %t5886 = alloca i64
  %t5891 = alloca i64
  %t5899 = alloca i64
  %t5894 = alloca i64
  %t5900 = alloca i64
  %t5902 = alloca i64
  %t5905 = alloca i64
  %t5906 = alloca i64
  %t5910 = alloca i64
  %t5913 = alloca i64
  %t5915 = alloca i64
  %t5918 = alloca i64
  %t5921 = alloca i64
  %t5927 = alloca i64
  %t5929 = alloca i64
  store i64 %a127, ptr %t5874
  store i64 %a128, ptr %t5875
  %r5876 = load i64, ptr %t5875
  store i64 %r5876, ptr %t5877
  %r5878 = load i64, ptr %t5877
  %r5879 = load i64, ptr %t5877
  %r5880 = call i64 @malloc(i64 %r5879)
  store i64 %r5880, ptr %t5881
  %r5882 = load i64, ptr %t5881
  store i64 %r5882, ptr %t5883
  %r5884 = load i64, ptr %t5883
  store i64 %r5884, ptr %t5885
  store i64 0, ptr %t5886
  %r5887 = load i64, ptr %t5885
  %r5888 = load i64, ptr %t5886
  %r5889 = icmp eq i64 %r5887, %r5888
  %r5890 = zext i1 %r5889 to i64
  store i64 %r5890, ptr %t5891
  %r5892 = load i64, ptr %t5891
  %r5893 = icmp ne i64 %r5892, 0
  store i64 zeroinitializer, ptr %t5894
  br i1 %r5893, label %L5895, label %L5897
L5895:
  %r5898 = call i64 @rt_sv_fail()
  store i64 %r5898, ptr %t5899
  store i64 0, ptr %t5894
  br label %L5897
L5897:
  store i64 10, ptr %t5900
  %r5901 = load i64, ptr %t5900
  store i64 10, ptr %t5902
  %r5903 = load i64, ptr %t5902
  %r5904 = call i64 @rt_st(i64 %r5903)
  store i64 %r5904, ptr %t5905
  store i64 1, ptr %t5906
  %r5907 = load i64, ptr %t5905
  %r5908 = load i64, ptr %t5906
  %r5909 = call i64 @rt_wadd(i64 %r5907, i64 %r5908, i64 7)
  store i64 %r5909, ptr %t5910
  %r5911 = load i64, ptr %t5910
  %r5912 = call i64 @rt_set_st(i64 %r5901,i64 %r5911)
  store i64 %r5912, ptr %t5913
  %r5914 = load i64, ptr %t5883
  store i64 %r5914, ptr %t5915
  %r5916 = load i64, ptr %t5915
  %r5917 = load i64, ptr %t5874
  store i64 %r5917, ptr %t5918
  %r5919 = load i64, ptr %t5918
  %r5920 = load i64, ptr %t5875
  store i64 %r5920, ptr %t5921
  %r5922 = load i64, ptr %t5921
  %r5923 = load i64, ptr %t5915
  %r5924 = load i64, ptr %t5918
  %r5925 = load i64, ptr %t5921
  %r5926 = call i64 @memcpy(i64 %r5923, i64 %r5924, i64 %r5925)
  store i64 %r5926, ptr %t5927
  %r5928 = load i64, ptr %t5883
  store i64 %r5928, ptr %t5929
  %r5930 = load i64, ptr %t5929
  ret i64 %r5930
}
define i64 @rt_box_free(i64 %a129) {
entry:
  %t5931 = alloca i64
  %t5933 = alloca i64
  %t5936 = alloca i64
  %t5938 = alloca i64
  %t5941 = alloca i64
  %t5942 = alloca i64
  %t5946 = alloca i64
  %t5949 = alloca i64
  %t5950 = alloca i64
  store i64 %a129, ptr %t5931
  %r5932 = load i64, ptr %t5931
  store i64 %r5932, ptr %t5933
  %r5934 = load i64, ptr %t5933
  %r5935 = load i64, ptr %t5933
  call void @free(i64 %r5935)
  store i64 10, ptr %t5936
  %r5937 = load i64, ptr %t5936
  store i64 10, ptr %t5938
  %r5939 = load i64, ptr %t5938
  %r5940 = call i64 @rt_st(i64 %r5939)
  store i64 %r5940, ptr %t5941
  store i64 1, ptr %t5942
  %r5943 = load i64, ptr %t5941
  %r5944 = load i64, ptr %t5942
  %r5945 = call i64 @rt_wsub(i64 %r5943, i64 %r5944, i64 7)
  store i64 %r5945, ptr %t5946
  %r5947 = load i64, ptr %t5946
  %r5948 = call i64 @rt_set_st(i64 %r5937,i64 %r5947)
  store i64 %r5948, ptr %t5949
  store i64 0, ptr %t5950
  %r5951 = load i64, ptr %t5950
  ret i64 %r5951
}
define i64 @rt_set_hooks(i64 %a130,i64 %a131) {
entry:
  %t5952 = alloca i64
  %t5953 = alloca i64
  %t5954 = alloca i64
  %t5957 = alloca i64
  %t5960 = alloca i64
  %t5961 = alloca i64
  %t5964 = alloca i64
  %t5967 = alloca i64
  store i64 %a130, ptr %t5952
  store i64 %a131, ptr %t5953
  store i64 11, ptr %t5954
  %r5955 = load i64, ptr %t5954
  %r5956 = load i64, ptr %t5952
  store i64 %r5956, ptr %t5957
  %r5958 = load i64, ptr %t5957
  %r5959 = call i64 @rt_set_st(i64 %r5955,i64 %r5958)
  store i64 %r5959, ptr %t5960
  store i64 12, ptr %t5961
  %r5962 = load i64, ptr %t5961
  %r5963 = load i64, ptr %t5953
  store i64 %r5963, ptr %t5964
  %r5965 = load i64, ptr %t5964
  %r5966 = call i64 @rt_set_st(i64 %r5962,i64 %r5965)
  store i64 %r5966, ptr %t5967
  ret i64 0
}
define i64 @rt_runtime_init() {
entry:
  %t5969 = alloca i64
  %t5971 = alloca i64
  %t5973 = alloca i64
  %t5974 = alloca i64
  %t5979 = alloca i64
  %t5986 = alloca i64
  %t5988 = alloca i64
  %t5991 = alloca i64
  %t5982 = alloca i64
  %r5968 = call i64 @tr_stats_wanted()
  store i64 %r5968, ptr %t5969
  %r5970 = load i64, ptr %t5969
  store i64 %r5970, ptr %t5971
  %r5972 = load i64, ptr %t5971
  store i64 %r5972, ptr %t5973
  store i64 0, ptr %t5974
  %r5975 = load i64, ptr %t5973
  %r5976 = load i64, ptr %t5974
  %r5977 = icmp ne i64 %r5975, %r5976
  %r5978 = zext i1 %r5977 to i64
  store i64 %r5978, ptr %t5979
  %r5980 = load i64, ptr %t5979
  %r5981 = icmp ne i64 %r5980, 0
  store i64 zeroinitializer, ptr %t5982
  br i1 %r5981, label %L5983, label %L5985
L5983:
  store i64 13, ptr %t5986
  %r5987 = load i64, ptr %t5986
  store i64 1, ptr %t5988
  %r5989 = load i64, ptr %t5988
  %r5990 = call i64 @rt_set_st(i64 %r5987,i64 %r5989)
  store i64 %r5990, ptr %t5991
  call void @tr_at_exit()
  store i64 0, ptr %t5982
  br label %L5985
L5985:
  %r5992 = load i64, ptr %t5982
  ret i64 %r5992
}
define i64 @rt_set_stats(i64 %a132) {
entry:
  %t5993 = alloca i64
  %t5994 = alloca i64
  %t5997 = alloca i64
  %t6000 = alloca i64
  store i64 %a132, ptr %t5993
  store i64 13, ptr %t5994
  %r5995 = load i64, ptr %t5994
  %r5996 = load i64, ptr %t5993
  store i64 %r5996, ptr %t5997
  %r5998 = load i64, ptr %t5997
  %r5999 = call i64 @rt_set_st(i64 %r5995,i64 %r5998)
  store i64 %r5999, ptr %t6000
  ret i64 0
}
define i64 @rt_runtime_finish() {
entry:
  %t6001 = alloca i64
  %t6004 = alloca i64
  %t6005 = alloca i64
  %t6010 = alloca i64
  %t6013 = alloca i64
  %t6019 = alloca i64
  %t6020 = alloca i64
  %t6023 = alloca i64
  %t6026 = alloca i64
  %t6028 = alloca i64
  %t6029 = alloca i64
  %t6032 = alloca i64
  %t6035 = alloca i64
  %t6037 = alloca i64
  %t6038 = alloca i64
  %t6041 = alloca i64
  %t6044 = alloca i64
  %t6046 = alloca i64
  %t6047 = alloca i64
  %t6050 = alloca i64
  %t6053 = alloca i64
  %t6055 = alloca i64
  %t6056 = alloca i64
  %t6059 = alloca i64
  %t6062 = alloca i64
  %t6063 = alloca i64
  %t6066 = alloca i64
  store i64 13, ptr %t6001
  %r6002 = load i64, ptr %t6001
  %r6003 = call i64 @rt_st(i64 %r6002)
  store i64 %r6003, ptr %t6004
  store i64 0, ptr %t6005
  %r6006 = load i64, ptr %t6004
  %r6007 = load i64, ptr %t6005
  %r6008 = icmp eq i64 %r6006, %r6007
  %r6009 = zext i1 %r6008 to i64
  store i64 %r6009, ptr %t6010
  %r6011 = load i64, ptr %t6010
  %r6012 = icmp ne i64 %r6011, 0
  store i64 zeroinitializer, ptr %t6013
  br i1 %r6012, label %L6014, label %L6016
L6014:
  ret i64 0
L6017:
  store i64 0, ptr %t6013
  br label %L6016
L6016:
  %r6018 = call i64 @rt_m_stats_a()
  store i64 %r6018, ptr %t6019
  store i64 4, ptr %t6020
  %r6021 = load i64, ptr %t6020
  %r6022 = call i64 @rt_st(i64 %r6021)
  store i64 %r6022, ptr %t6023
  %r6024 = load i64, ptr %t6023
  %r6025 = call i64 @rt_err_int(i64 %r6024)
  store i64 %r6025, ptr %t6026
  %r6027 = call i64 @rt_m_stats_b()
  store i64 %r6027, ptr %t6028
  store i64 9, ptr %t6029
  %r6030 = load i64, ptr %t6029
  %r6031 = call i64 @rt_st(i64 %r6030)
  store i64 %r6031, ptr %t6032
  %r6033 = load i64, ptr %t6032
  %r6034 = call i64 @rt_err_int(i64 %r6033)
  store i64 %r6034, ptr %t6035
  %r6036 = call i64 @rt_m_stats_c()
  store i64 %r6036, ptr %t6037
  store i64 10, ptr %t6038
  %r6039 = load i64, ptr %t6038
  %r6040 = call i64 @rt_st(i64 %r6039)
  store i64 %r6040, ptr %t6041
  %r6042 = load i64, ptr %t6041
  %r6043 = call i64 @rt_err_int(i64 %r6042)
  store i64 %r6043, ptr %t6044
  %r6045 = call i64 @rt_m_stats_d()
  store i64 %r6045, ptr %t6046
  store i64 1, ptr %t6047
  %r6048 = load i64, ptr %t6047
  %r6049 = call i64 @rt_st(i64 %r6048)
  store i64 %r6049, ptr %t6050
  %r6051 = load i64, ptr %t6050
  %r6052 = call i64 @rt_err_int(i64 %r6051)
  store i64 %r6052, ptr %t6053
  %r6054 = call i64 @rt_m_stats_b()
  store i64 %r6054, ptr %t6055
  store i64 6, ptr %t6056
  %r6057 = load i64, ptr %t6056
  %r6058 = call i64 @rt_st(i64 %r6057)
  store i64 %r6058, ptr %t6059
  %r6060 = load i64, ptr %t6059
  %r6061 = call i64 @rt_err_int(i64 %r6060)
  store i64 %r6061, ptr %t6062
  store i64 10, ptr %t6063
  %r6064 = load i64, ptr %t6063
  %r6065 = call i64 @rt_err(i64 %r6064)
  store i64 %r6065, ptr %t6066
  ret i64 0
}
@train_zero = private constant [1 x i64] zeroinitializer

