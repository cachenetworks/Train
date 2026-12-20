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
define i64 @rt_peek8(i64 %a30) {
entry:
  %t109 = alloca i64
  %t111 = alloca i64
  %t115 = alloca i64
  store i64 %a30, ptr %t109
  %r110 = load i64, ptr %t109
  store i64 %r110, ptr %t111
  %r112 = load i64, ptr %t111
  %r113 = load i64, ptr %t111
  %r114 = call i64 @tr_peek8(i64 %r113)
  store i64 %r114, ptr %t115
  %r116 = load i64, ptr %t115
  ret i64 %r116
}
define i64 @rt_poke8(i64 %a31,i64 %a32) {
entry:
  %t117 = alloca i64
  %t118 = alloca i64
  %t120 = alloca i64
  %t123 = alloca i64
  store i64 %a31, ptr %t117
  store i64 %a32, ptr %t118
  %r119 = load i64, ptr %t117
  store i64 %r119, ptr %t120
  %r121 = load i64, ptr %t120
  %r122 = load i64, ptr %t118
  store i64 %r122, ptr %t123
  %r124 = load i64, ptr %t123
  %r125 = load i64, ptr %t120
  %r126 = load i64, ptr %t123
  call void @tr_poke8(i64 %r125, i64 %r126)
  ret i64 0
}
define i64 @rt_peek(i64 %a33) {
entry:
  %t127 = alloca i64
  %t129 = alloca i64
  %t133 = alloca i64
  store i64 %a33, ptr %t127
  %r128 = load i64, ptr %t127
  store i64 %r128, ptr %t129
  %r130 = load i64, ptr %t129
  %r131 = load i64, ptr %t129
  %r132 = call i64 @tr_peek64(i64 %r131)
  store i64 %r132, ptr %t133
  %r134 = load i64, ptr %t133
  ret i64 %r134
}
define i64 @rt_poke(i64 %a34,i64 %a35) {
entry:
  %t135 = alloca i64
  %t136 = alloca i64
  %t138 = alloca i64
  %t141 = alloca i64
  store i64 %a34, ptr %t135
  store i64 %a35, ptr %t136
  %r137 = load i64, ptr %t135
  store i64 %r137, ptr %t138
  %r139 = load i64, ptr %t138
  %r140 = load i64, ptr %t136
  store i64 %r140, ptr %t141
  %r142 = load i64, ptr %t141
  %r143 = load i64, ptr %t138
  %r144 = load i64, ptr %t141
  call void @tr_poke64(i64 %r143, i64 %r144)
  ret i64 0
}
define i64 @rt_err(i64 %a36) {
entry:
  %t145 = alloca i64
  %t147 = alloca i64
  store i64 %a36, ptr %t145
  %r146 = load i64, ptr %t145
  store i64 %r146, ptr %t147
  %r148 = load i64, ptr %t147
  %r149 = load i64, ptr %t147
  call void @tr_err(i64 %r149)
  ret i64 0
}
define i64 @rt_quit(i64 %a37) {
entry:
  %t150 = alloca i64
  %t152 = alloca i64
  store i64 %a37, ptr %t150
  %r151 = load i64, ptr %t150
  store i64 %r151, ptr %t152
  %r153 = load i64, ptr %t152
  %r154 = load i64, ptr %t152
  %r155 = trunc i64 %r154 to i32
  call void @exit(i32 %r155)
  ret i64 0
}
define i64 @rt_out(i64 %a38) {
entry:
  %t156 = alloca i64
  %t158 = alloca i64
  %t161 = alloca i64
  %t167 = alloca i64
  %t169 = alloca i64
  %t171 = alloca i64
  %t172 = alloca i64
  %t177 = alloca i64
  %t184 = alloca i64
  %t187 = alloca i64
  %t180 = alloca i64
  store i64 %a38, ptr %t156
  %r157 = load i64, ptr %t156
  store i64 %r157, ptr %t158
  %r159 = load i64, ptr %t158
  %r160 = call i64 @rt_wconvert(i64 %r159, i64 7, i64 6)
  store i64 %r160, ptr %t161
  %r162 = load i64, ptr %t161
  %r163 = load i64, ptr %t161
  %r164 = trunc i64 %r163 to i32
  %r165 = call i32 @putchar(i32 %r164)
  %r166 = sext i32 %r165 to i64
  store i64 %r166, ptr %t167
  %r168 = load i64, ptr %t167
  store i64 %r168, ptr %t169
  %r170 = load i64, ptr %t169
  store i64 %r170, ptr %t171
  store i64 0, ptr %t172
  %r173 = load i64, ptr %t171
  %r174 = load i64, ptr %t172
  %r175 = icmp slt i64 %r173, %r174
  %r176 = zext i1 %r175 to i64
  store i64 %r176, ptr %t177
  %r178 = load i64, ptr %t177
  %r179 = icmp ne i64 %r178, 0
  store i64 zeroinitializer, ptr %t180
  br i1 %r179, label %L181, label %L183
L181:
  store i64 102, ptr %t184
  %r185 = load i64, ptr %t184
  %r186 = call i64 @rt_quit(i64 %r185)
  store i64 %r186, ptr %t187
  store i64 0, ptr %t180
  br label %L183
L183:
  %r188 = load i64, ptr %t180
  ret i64 %r188
}
define i64 @rt_st(i64 %a39) {
entry:
  %t189 = alloca i64
  %t191 = alloca i64
  %t193 = alloca i64
  %t195 = alloca i64
  %t197 = alloca i64
  %t198 = alloca i64
  %t202 = alloca i64
  %t206 = alloca i64
  %t209 = alloca i64
  store i64 %a39, ptr %t189
  %r190 = call i64 @tr_state()
  store i64 %r190, ptr %t191
  %r192 = load i64, ptr %t191
  store i64 %r192, ptr %t193
  %r194 = load i64, ptr %t193
  store i64 %r194, ptr %t195
  %r196 = load i64, ptr %t189
  store i64 %r196, ptr %t197
  store i64 8, ptr %t198
  %r199 = load i64, ptr %t197
  %r200 = load i64, ptr %t198
  %r201 = call i64 @rt_wmul(i64 %r199, i64 %r200, i64 7)
  store i64 %r201, ptr %t202
  %r203 = load i64, ptr %t195
  %r204 = load i64, ptr %t202
  %r205 = call i64 @rt_wadd(i64 %r203, i64 %r204, i64 7)
  store i64 %r205, ptr %t206
  %r207 = load i64, ptr %t206
  %r208 = call i64 @rt_peek(i64 %r207)
  store i64 %r208, ptr %t209
  %r210 = load i64, ptr %t209
  ret i64 %r210
}
define i64 @rt_set_st(i64 %a40,i64 %a41) {
entry:
  %t211 = alloca i64
  %t212 = alloca i64
  %t214 = alloca i64
  %t216 = alloca i64
  %t218 = alloca i64
  %t220 = alloca i64
  %t221 = alloca i64
  %t225 = alloca i64
  %t229 = alloca i64
  %t232 = alloca i64
  %t235 = alloca i64
  store i64 %a40, ptr %t211
  store i64 %a41, ptr %t212
  %r213 = call i64 @tr_state()
  store i64 %r213, ptr %t214
  %r215 = load i64, ptr %t214
  store i64 %r215, ptr %t216
  %r217 = load i64, ptr %t216
  store i64 %r217, ptr %t218
  %r219 = load i64, ptr %t211
  store i64 %r219, ptr %t220
  store i64 8, ptr %t221
  %r222 = load i64, ptr %t220
  %r223 = load i64, ptr %t221
  %r224 = call i64 @rt_wmul(i64 %r222, i64 %r223, i64 7)
  store i64 %r224, ptr %t225
  %r226 = load i64, ptr %t218
  %r227 = load i64, ptr %t225
  %r228 = call i64 @rt_wadd(i64 %r226, i64 %r227, i64 7)
  store i64 %r228, ptr %t229
  %r230 = load i64, ptr %t229
  %r231 = load i64, ptr %t212
  store i64 %r231, ptr %t232
  %r233 = load i64, ptr %t232
  %r234 = call i64 @rt_poke(i64 %r230,i64 %r233)
  store i64 %r234, ptr %t235
  ret i64 0
}
define i64 @rt_m_alloc() {
entry:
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
  %t292 = alloca i64
  %t295 = alloca i64
  %t296 = alloca i64
  %t299 = alloca i64
  %t300 = alloca i64
  %t303 = alloca i64
  store i64 97, ptr %t236
  %r237 = load i64, ptr %t236
  %r238 = call i64 @rt_err(i64 %r237)
  store i64 %r238, ptr %t239
  store i64 108, ptr %t240
  %r241 = load i64, ptr %t240
  %r242 = call i64 @rt_err(i64 %r241)
  store i64 %r242, ptr %t243
  store i64 108, ptr %t244
  %r245 = load i64, ptr %t244
  %r246 = call i64 @rt_err(i64 %r245)
  store i64 %r246, ptr %t247
  store i64 111, ptr %t248
  %r249 = load i64, ptr %t248
  %r250 = call i64 @rt_err(i64 %r249)
  store i64 %r250, ptr %t251
  store i64 99, ptr %t252
  %r253 = load i64, ptr %t252
  %r254 = call i64 @rt_err(i64 %r253)
  store i64 %r254, ptr %t255
  store i64 97, ptr %t256
  %r257 = load i64, ptr %t256
  %r258 = call i64 @rt_err(i64 %r257)
  store i64 %r258, ptr %t259
  store i64 116, ptr %t260
  %r261 = load i64, ptr %t260
  %r262 = call i64 @rt_err(i64 %r261)
  store i64 %r262, ptr %t263
  store i64 105, ptr %t264
  %r265 = load i64, ptr %t264
  %r266 = call i64 @rt_err(i64 %r265)
  store i64 %r266, ptr %t267
  store i64 111, ptr %t268
  %r269 = load i64, ptr %t268
  %r270 = call i64 @rt_err(i64 %r269)
  store i64 %r270, ptr %t271
  store i64 110, ptr %t272
  %r273 = load i64, ptr %t272
  %r274 = call i64 @rt_err(i64 %r273)
  store i64 %r274, ptr %t275
  store i64 32, ptr %t276
  %r277 = load i64, ptr %t276
  %r278 = call i64 @rt_err(i64 %r277)
  store i64 %r278, ptr %t279
  store i64 102, ptr %t280
  %r281 = load i64, ptr %t280
  %r282 = call i64 @rt_err(i64 %r281)
  store i64 %r282, ptr %t283
  store i64 97, ptr %t284
  %r285 = load i64, ptr %t284
  %r286 = call i64 @rt_err(i64 %r285)
  store i64 %r286, ptr %t287
  store i64 105, ptr %t288
  %r289 = load i64, ptr %t288
  %r290 = call i64 @rt_err(i64 %r289)
  store i64 %r290, ptr %t291
  store i64 108, ptr %t292
  %r293 = load i64, ptr %t292
  %r294 = call i64 @rt_err(i64 %r293)
  store i64 %r294, ptr %t295
  store i64 101, ptr %t296
  %r297 = load i64, ptr %t296
  %r298 = call i64 @rt_err(i64 %r297)
  store i64 %r298, ptr %t299
  store i64 100, ptr %t300
  %r301 = load i64, ptr %t300
  %r302 = call i64 @rt_err(i64 %r301)
  store i64 %r302, ptr %t303
  ret i64 0
}
define i64 @rt_m_str_range() {
entry:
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
  %t396 = alloca i64
  %t399 = alloca i64
  %t400 = alloca i64
  %t403 = alloca i64
  %t404 = alloca i64
  %t407 = alloca i64
  store i64 115, ptr %t304
  %r305 = load i64, ptr %t304
  %r306 = call i64 @rt_err(i64 %r305)
  store i64 %r306, ptr %t307
  store i64 116, ptr %t308
  %r309 = load i64, ptr %t308
  %r310 = call i64 @rt_err(i64 %r309)
  store i64 %r310, ptr %t311
  store i64 114, ptr %t312
  %r313 = load i64, ptr %t312
  %r314 = call i64 @rt_err(i64 %r313)
  store i64 %r314, ptr %t315
  store i64 105, ptr %t316
  %r317 = load i64, ptr %t316
  %r318 = call i64 @rt_err(i64 %r317)
  store i64 %r318, ptr %t319
  store i64 110, ptr %t320
  %r321 = load i64, ptr %t320
  %r322 = call i64 @rt_err(i64 %r321)
  store i64 %r322, ptr %t323
  store i64 103, ptr %t324
  %r325 = load i64, ptr %t324
  %r326 = call i64 @rt_err(i64 %r325)
  store i64 %r326, ptr %t327
  store i64 32, ptr %t328
  %r329 = load i64, ptr %t328
  %r330 = call i64 @rt_err(i64 %r329)
  store i64 %r330, ptr %t331
  store i64 104, ptr %t332
  %r333 = load i64, ptr %t332
  %r334 = call i64 @rt_err(i64 %r333)
  store i64 %r334, ptr %t335
  store i64 97, ptr %t336
  %r337 = load i64, ptr %t336
  %r338 = call i64 @rt_err(i64 %r337)
  store i64 %r338, ptr %t339
  store i64 110, ptr %t340
  %r341 = load i64, ptr %t340
  %r342 = call i64 @rt_err(i64 %r341)
  store i64 %r342, ptr %t343
  store i64 100, ptr %t344
  %r345 = load i64, ptr %t344
  %r346 = call i64 @rt_err(i64 %r345)
  store i64 %r346, ptr %t347
  store i64 108, ptr %t348
  %r349 = load i64, ptr %t348
  %r350 = call i64 @rt_err(i64 %r349)
  store i64 %r350, ptr %t351
  store i64 101, ptr %t352
  %r353 = load i64, ptr %t352
  %r354 = call i64 @rt_err(i64 %r353)
  store i64 %r354, ptr %t355
  store i64 32, ptr %t356
  %r357 = load i64, ptr %t356
  %r358 = call i64 @rt_err(i64 %r357)
  store i64 %r358, ptr %t359
  store i64 111, ptr %t360
  %r361 = load i64, ptr %t360
  %r362 = call i64 @rt_err(i64 %r361)
  store i64 %r362, ptr %t363
  store i64 117, ptr %t364
  %r365 = load i64, ptr %t364
  %r366 = call i64 @rt_err(i64 %r365)
  store i64 %r366, ptr %t367
  store i64 116, ptr %t368
  %r369 = load i64, ptr %t368
  %r370 = call i64 @rt_err(i64 %r369)
  store i64 %r370, ptr %t371
  store i64 32, ptr %t372
  %r373 = load i64, ptr %t372
  %r374 = call i64 @rt_err(i64 %r373)
  store i64 %r374, ptr %t375
  store i64 111, ptr %t376
  %r377 = load i64, ptr %t376
  %r378 = call i64 @rt_err(i64 %r377)
  store i64 %r378, ptr %t379
  store i64 102, ptr %t380
  %r381 = load i64, ptr %t380
  %r382 = call i64 @rt_err(i64 %r381)
  store i64 %r382, ptr %t383
  store i64 32, ptr %t384
  %r385 = load i64, ptr %t384
  %r386 = call i64 @rt_err(i64 %r385)
  store i64 %r386, ptr %t387
  store i64 114, ptr %t388
  %r389 = load i64, ptr %t388
  %r390 = call i64 @rt_err(i64 %r389)
  store i64 %r390, ptr %t391
  store i64 97, ptr %t392
  %r393 = load i64, ptr %t392
  %r394 = call i64 @rt_err(i64 %r393)
  store i64 %r394, ptr %t395
  store i64 110, ptr %t396
  %r397 = load i64, ptr %t396
  %r398 = call i64 @rt_err(i64 %r397)
  store i64 %r398, ptr %t399
  store i64 103, ptr %t400
  %r401 = load i64, ptr %t400
  %r402 = call i64 @rt_err(i64 %r401)
  store i64 %r402, ptr %t403
  store i64 101, ptr %t404
  %r405 = load i64, ptr %t404
  %r406 = call i64 @rt_err(i64 %r405)
  store i64 %r406, ptr %t407
  ret i64 0
}
define i64 @rt_m_str_freed() {
entry:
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
  %t480 = alloca i64
  %t483 = alloca i64
  %t484 = alloca i64
  %t487 = alloca i64
  %t488 = alloca i64
  %t491 = alloca i64
  store i64 117, ptr %t408
  %r409 = load i64, ptr %t408
  %r410 = call i64 @rt_err(i64 %r409)
  store i64 %r410, ptr %t411
  store i64 115, ptr %t412
  %r413 = load i64, ptr %t412
  %r414 = call i64 @rt_err(i64 %r413)
  store i64 %r414, ptr %t415
  store i64 101, ptr %t416
  %r417 = load i64, ptr %t416
  %r418 = call i64 @rt_err(i64 %r417)
  store i64 %r418, ptr %t419
  store i64 32, ptr %t420
  %r421 = load i64, ptr %t420
  %r422 = call i64 @rt_err(i64 %r421)
  store i64 %r422, ptr %t423
  store i64 111, ptr %t424
  %r425 = load i64, ptr %t424
  %r426 = call i64 @rt_err(i64 %r425)
  store i64 %r426, ptr %t427
  store i64 102, ptr %t428
  %r429 = load i64, ptr %t428
  %r430 = call i64 @rt_err(i64 %r429)
  store i64 %r430, ptr %t431
  store i64 32, ptr %t432
  %r433 = load i64, ptr %t432
  %r434 = call i64 @rt_err(i64 %r433)
  store i64 %r434, ptr %t435
  store i64 97, ptr %t436
  %r437 = load i64, ptr %t436
  %r438 = call i64 @rt_err(i64 %r437)
  store i64 %r438, ptr %t439
  store i64 32, ptr %t440
  %r441 = load i64, ptr %t440
  %r442 = call i64 @rt_err(i64 %r441)
  store i64 %r442, ptr %t443
  store i64 102, ptr %t444
  %r445 = load i64, ptr %t444
  %r446 = call i64 @rt_err(i64 %r445)
  store i64 %r446, ptr %t447
  store i64 114, ptr %t448
  %r449 = load i64, ptr %t448
  %r450 = call i64 @rt_err(i64 %r449)
  store i64 %r450, ptr %t451
  store i64 101, ptr %t452
  %r453 = load i64, ptr %t452
  %r454 = call i64 @rt_err(i64 %r453)
  store i64 %r454, ptr %t455
  store i64 101, ptr %t456
  %r457 = load i64, ptr %t456
  %r458 = call i64 @rt_err(i64 %r457)
  store i64 %r458, ptr %t459
  store i64 100, ptr %t460
  %r461 = load i64, ptr %t460
  %r462 = call i64 @rt_err(i64 %r461)
  store i64 %r462, ptr %t463
  store i64 32, ptr %t464
  %r465 = load i64, ptr %t464
  %r466 = call i64 @rt_err(i64 %r465)
  store i64 %r466, ptr %t467
  store i64 83, ptr %t468
  %r469 = load i64, ptr %t468
  %r470 = call i64 @rt_err(i64 %r469)
  store i64 %r470, ptr %t471
  store i64 116, ptr %t472
  %r473 = load i64, ptr %t472
  %r474 = call i64 @rt_err(i64 %r473)
  store i64 %r474, ptr %t475
  store i64 114, ptr %t476
  %r477 = load i64, ptr %t476
  %r478 = call i64 @rt_err(i64 %r477)
  store i64 %r478, ptr %t479
  store i64 105, ptr %t480
  %r481 = load i64, ptr %t480
  %r482 = call i64 @rt_err(i64 %r481)
  store i64 %r482, ptr %t483
  store i64 110, ptr %t484
  %r485 = load i64, ptr %t484
  %r486 = call i64 @rt_err(i64 %r485)
  store i64 %r486, ptr %t487
  store i64 103, ptr %t488
  %r489 = load i64, ptr %t488
  %r490 = call i64 @rt_err(i64 %r489)
  store i64 %r490, ptr %t491
  ret i64 0
}
define i64 @rt_m_vec_range() {
entry:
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
  %t572 = alloca i64
  %t575 = alloca i64
  %t576 = alloca i64
  %t579 = alloca i64
  %t580 = alloca i64
  %t583 = alloca i64
  store i64 118, ptr %t492
  %r493 = load i64, ptr %t492
  %r494 = call i64 @rt_err(i64 %r493)
  store i64 %r494, ptr %t495
  store i64 101, ptr %t496
  %r497 = load i64, ptr %t496
  %r498 = call i64 @rt_err(i64 %r497)
  store i64 %r498, ptr %t499
  store i64 99, ptr %t500
  %r501 = load i64, ptr %t500
  %r502 = call i64 @rt_err(i64 %r501)
  store i64 %r502, ptr %t503
  store i64 32, ptr %t504
  %r505 = load i64, ptr %t504
  %r506 = call i64 @rt_err(i64 %r505)
  store i64 %r506, ptr %t507
  store i64 104, ptr %t508
  %r509 = load i64, ptr %t508
  %r510 = call i64 @rt_err(i64 %r509)
  store i64 %r510, ptr %t511
  store i64 97, ptr %t512
  %r513 = load i64, ptr %t512
  %r514 = call i64 @rt_err(i64 %r513)
  store i64 %r514, ptr %t515
  store i64 110, ptr %t516
  %r517 = load i64, ptr %t516
  %r518 = call i64 @rt_err(i64 %r517)
  store i64 %r518, ptr %t519
  store i64 100, ptr %t520
  %r521 = load i64, ptr %t520
  %r522 = call i64 @rt_err(i64 %r521)
  store i64 %r522, ptr %t523
  store i64 108, ptr %t524
  %r525 = load i64, ptr %t524
  %r526 = call i64 @rt_err(i64 %r525)
  store i64 %r526, ptr %t527
  store i64 101, ptr %t528
  %r529 = load i64, ptr %t528
  %r530 = call i64 @rt_err(i64 %r529)
  store i64 %r530, ptr %t531
  store i64 32, ptr %t532
  %r533 = load i64, ptr %t532
  %r534 = call i64 @rt_err(i64 %r533)
  store i64 %r534, ptr %t535
  store i64 111, ptr %t536
  %r537 = load i64, ptr %t536
  %r538 = call i64 @rt_err(i64 %r537)
  store i64 %r538, ptr %t539
  store i64 117, ptr %t540
  %r541 = load i64, ptr %t540
  %r542 = call i64 @rt_err(i64 %r541)
  store i64 %r542, ptr %t543
  store i64 116, ptr %t544
  %r545 = load i64, ptr %t544
  %r546 = call i64 @rt_err(i64 %r545)
  store i64 %r546, ptr %t547
  store i64 32, ptr %t548
  %r549 = load i64, ptr %t548
  %r550 = call i64 @rt_err(i64 %r549)
  store i64 %r550, ptr %t551
  store i64 111, ptr %t552
  %r553 = load i64, ptr %t552
  %r554 = call i64 @rt_err(i64 %r553)
  store i64 %r554, ptr %t555
  store i64 102, ptr %t556
  %r557 = load i64, ptr %t556
  %r558 = call i64 @rt_err(i64 %r557)
  store i64 %r558, ptr %t559
  store i64 32, ptr %t560
  %r561 = load i64, ptr %t560
  %r562 = call i64 @rt_err(i64 %r561)
  store i64 %r562, ptr %t563
  store i64 114, ptr %t564
  %r565 = load i64, ptr %t564
  %r566 = call i64 @rt_err(i64 %r565)
  store i64 %r566, ptr %t567
  store i64 97, ptr %t568
  %r569 = load i64, ptr %t568
  %r570 = call i64 @rt_err(i64 %r569)
  store i64 %r570, ptr %t571
  store i64 110, ptr %t572
  %r573 = load i64, ptr %t572
  %r574 = call i64 @rt_err(i64 %r573)
  store i64 %r574, ptr %t575
  store i64 103, ptr %t576
  %r577 = load i64, ptr %t576
  %r578 = call i64 @rt_err(i64 %r577)
  store i64 %r578, ptr %t579
  store i64 101, ptr %t580
  %r581 = load i64, ptr %t580
  %r582 = call i64 @rt_err(i64 %r581)
  store i64 %r582, ptr %t583
  ret i64 0
}
define i64 @rt_m_vec_freed() {
entry:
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
  %t644 = alloca i64
  %t647 = alloca i64
  %t648 = alloca i64
  %t651 = alloca i64
  %t652 = alloca i64
  %t655 = alloca i64
  store i64 117, ptr %t584
  %r585 = load i64, ptr %t584
  %r586 = call i64 @rt_err(i64 %r585)
  store i64 %r586, ptr %t587
  store i64 115, ptr %t588
  %r589 = load i64, ptr %t588
  %r590 = call i64 @rt_err(i64 %r589)
  store i64 %r590, ptr %t591
  store i64 101, ptr %t592
  %r593 = load i64, ptr %t592
  %r594 = call i64 @rt_err(i64 %r593)
  store i64 %r594, ptr %t595
  store i64 32, ptr %t596
  %r597 = load i64, ptr %t596
  %r598 = call i64 @rt_err(i64 %r597)
  store i64 %r598, ptr %t599
  store i64 111, ptr %t600
  %r601 = load i64, ptr %t600
  %r602 = call i64 @rt_err(i64 %r601)
  store i64 %r602, ptr %t603
  store i64 102, ptr %t604
  %r605 = load i64, ptr %t604
  %r606 = call i64 @rt_err(i64 %r605)
  store i64 %r606, ptr %t607
  store i64 32, ptr %t608
  %r609 = load i64, ptr %t608
  %r610 = call i64 @rt_err(i64 %r609)
  store i64 %r610, ptr %t611
  store i64 97, ptr %t612
  %r613 = load i64, ptr %t612
  %r614 = call i64 @rt_err(i64 %r613)
  store i64 %r614, ptr %t615
  store i64 32, ptr %t616
  %r617 = load i64, ptr %t616
  %r618 = call i64 @rt_err(i64 %r617)
  store i64 %r618, ptr %t619
  store i64 102, ptr %t620
  %r621 = load i64, ptr %t620
  %r622 = call i64 @rt_err(i64 %r621)
  store i64 %r622, ptr %t623
  store i64 114, ptr %t624
  %r625 = load i64, ptr %t624
  %r626 = call i64 @rt_err(i64 %r625)
  store i64 %r626, ptr %t627
  store i64 101, ptr %t628
  %r629 = load i64, ptr %t628
  %r630 = call i64 @rt_err(i64 %r629)
  store i64 %r630, ptr %t631
  store i64 101, ptr %t632
  %r633 = load i64, ptr %t632
  %r634 = call i64 @rt_err(i64 %r633)
  store i64 %r634, ptr %t635
  store i64 100, ptr %t636
  %r637 = load i64, ptr %t636
  %r638 = call i64 @rt_err(i64 %r637)
  store i64 %r638, ptr %t639
  store i64 32, ptr %t640
  %r641 = load i64, ptr %t640
  %r642 = call i64 @rt_err(i64 %r641)
  store i64 %r642, ptr %t643
  store i64 86, ptr %t644
  %r645 = load i64, ptr %t644
  %r646 = call i64 @rt_err(i64 %r645)
  store i64 %r646, ptr %t647
  store i64 101, ptr %t648
  %r649 = load i64, ptr %t648
  %r650 = call i64 @rt_err(i64 %r649)
  store i64 %r650, ptr %t651
  store i64 99, ptr %t652
  %r653 = load i64, ptr %t652
  %r654 = call i64 @rt_err(i64 %r653)
  store i64 %r654, ptr %t655
  ret i64 0
}
define i64 @rt_m_drop_hook() {
entry:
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
  %t712 = alloca i64
  %t715 = alloca i64
  %t716 = alloca i64
  %t719 = alloca i64
  %t720 = alloca i64
  %t723 = alloca i64
  store i64 109, ptr %t656
  %r657 = load i64, ptr %t656
  %r658 = call i64 @rt_err(i64 %r657)
  store i64 %r658, ptr %t659
  store i64 105, ptr %t660
  %r661 = load i64, ptr %t660
  %r662 = call i64 @rt_err(i64 %r661)
  store i64 %r662, ptr %t663
  store i64 115, ptr %t664
  %r665 = load i64, ptr %t664
  %r666 = call i64 @rt_err(i64 %r665)
  store i64 %r666, ptr %t667
  store i64 115, ptr %t668
  %r669 = load i64, ptr %t668
  %r670 = call i64 @rt_err(i64 %r669)
  store i64 %r670, ptr %t671
  store i64 105, ptr %t672
  %r673 = load i64, ptr %t672
  %r674 = call i64 @rt_err(i64 %r673)
  store i64 %r674, ptr %t675
  store i64 110, ptr %t676
  %r677 = load i64, ptr %t676
  %r678 = call i64 @rt_err(i64 %r677)
  store i64 %r678, ptr %t679
  store i64 103, ptr %t680
  %r681 = load i64, ptr %t680
  %r682 = call i64 @rt_err(i64 %r681)
  store i64 %r682, ptr %t683
  store i64 32, ptr %t684
  %r685 = load i64, ptr %t684
  %r686 = call i64 @rt_err(i64 %r685)
  store i64 %r686, ptr %t687
  store i64 100, ptr %t688
  %r689 = load i64, ptr %t688
  %r690 = call i64 @rt_err(i64 %r689)
  store i64 %r690, ptr %t691
  store i64 114, ptr %t692
  %r693 = load i64, ptr %t692
  %r694 = call i64 @rt_err(i64 %r693)
  store i64 %r694, ptr %t695
  store i64 111, ptr %t696
  %r697 = load i64, ptr %t696
  %r698 = call i64 @rt_err(i64 %r697)
  store i64 %r698, ptr %t699
  store i64 112, ptr %t700
  %r701 = load i64, ptr %t700
  %r702 = call i64 @rt_err(i64 %r701)
  store i64 %r702, ptr %t703
  store i64 32, ptr %t704
  %r705 = load i64, ptr %t704
  %r706 = call i64 @rt_err(i64 %r705)
  store i64 %r706, ptr %t707
  store i64 104, ptr %t708
  %r709 = load i64, ptr %t708
  %r710 = call i64 @rt_err(i64 %r709)
  store i64 %r710, ptr %t711
  store i64 111, ptr %t712
  %r713 = load i64, ptr %t712
  %r714 = call i64 @rt_err(i64 %r713)
  store i64 %r714, ptr %t715
  store i64 111, ptr %t716
  %r717 = load i64, ptr %t716
  %r718 = call i64 @rt_err(i64 %r717)
  store i64 %r718, ptr %t719
  store i64 107, ptr %t720
  %r721 = load i64, ptr %t720
  %r722 = call i64 @rt_err(i64 %r721)
  store i64 %r722, ptr %t723
  ret i64 0
}
define i64 @rt_m_copy_hook() {
entry:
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
  %t780 = alloca i64
  %t783 = alloca i64
  %t784 = alloca i64
  %t787 = alloca i64
  %t788 = alloca i64
  %t791 = alloca i64
  store i64 109, ptr %t724
  %r725 = load i64, ptr %t724
  %r726 = call i64 @rt_err(i64 %r725)
  store i64 %r726, ptr %t727
  store i64 105, ptr %t728
  %r729 = load i64, ptr %t728
  %r730 = call i64 @rt_err(i64 %r729)
  store i64 %r730, ptr %t731
  store i64 115, ptr %t732
  %r733 = load i64, ptr %t732
  %r734 = call i64 @rt_err(i64 %r733)
  store i64 %r734, ptr %t735
  store i64 115, ptr %t736
  %r737 = load i64, ptr %t736
  %r738 = call i64 @rt_err(i64 %r737)
  store i64 %r738, ptr %t739
  store i64 105, ptr %t740
  %r741 = load i64, ptr %t740
  %r742 = call i64 @rt_err(i64 %r741)
  store i64 %r742, ptr %t743
  store i64 110, ptr %t744
  %r745 = load i64, ptr %t744
  %r746 = call i64 @rt_err(i64 %r745)
  store i64 %r746, ptr %t747
  store i64 103, ptr %t748
  %r749 = load i64, ptr %t748
  %r750 = call i64 @rt_err(i64 %r749)
  store i64 %r750, ptr %t751
  store i64 32, ptr %t752
  %r753 = load i64, ptr %t752
  %r754 = call i64 @rt_err(i64 %r753)
  store i64 %r754, ptr %t755
  store i64 99, ptr %t756
  %r757 = load i64, ptr %t756
  %r758 = call i64 @rt_err(i64 %r757)
  store i64 %r758, ptr %t759
  store i64 111, ptr %t760
  %r761 = load i64, ptr %t760
  %r762 = call i64 @rt_err(i64 %r761)
  store i64 %r762, ptr %t763
  store i64 112, ptr %t764
  %r765 = load i64, ptr %t764
  %r766 = call i64 @rt_err(i64 %r765)
  store i64 %r766, ptr %t767
  store i64 121, ptr %t768
  %r769 = load i64, ptr %t768
  %r770 = call i64 @rt_err(i64 %r769)
  store i64 %r770, ptr %t771
  store i64 32, ptr %t772
  %r773 = load i64, ptr %t772
  %r774 = call i64 @rt_err(i64 %r773)
  store i64 %r774, ptr %t775
  store i64 104, ptr %t776
  %r777 = load i64, ptr %t776
  %r778 = call i64 @rt_err(i64 %r777)
  store i64 %r778, ptr %t779
  store i64 111, ptr %t780
  %r781 = load i64, ptr %t780
  %r782 = call i64 @rt_err(i64 %r781)
  store i64 %r782, ptr %t783
  store i64 111, ptr %t784
  %r785 = load i64, ptr %t784
  %r786 = call i64 @rt_err(i64 %r785)
  store i64 %r786, ptr %t787
  store i64 107, ptr %t788
  %r789 = load i64, ptr %t788
  %r790 = call i64 @rt_err(i64 %r789)
  store i64 %r790, ptr %t791
  ret i64 0
}
define i64 @rt_m_oob() {
entry:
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
  %t920 = alloca i64
  %t923 = alloca i64
  %t924 = alloca i64
  %t927 = alloca i64
  %t928 = alloca i64
  %t931 = alloca i64
  store i64 105, ptr %t792
  %r793 = load i64, ptr %t792
  %r794 = call i64 @rt_err(i64 %r793)
  store i64 %r794, ptr %t795
  store i64 110, ptr %t796
  %r797 = load i64, ptr %t796
  %r798 = call i64 @rt_err(i64 %r797)
  store i64 %r798, ptr %t799
  store i64 100, ptr %t800
  %r801 = load i64, ptr %t800
  %r802 = call i64 @rt_err(i64 %r801)
  store i64 %r802, ptr %t803
  store i64 101, ptr %t804
  %r805 = load i64, ptr %t804
  %r806 = call i64 @rt_err(i64 %r805)
  store i64 %r806, ptr %t807
  store i64 120, ptr %t808
  %r809 = load i64, ptr %t808
  %r810 = call i64 @rt_err(i64 %r809)
  store i64 %r810, ptr %t811
  store i64 32, ptr %t812
  %r813 = load i64, ptr %t812
  %r814 = call i64 @rt_err(i64 %r813)
  store i64 %r814, ptr %t815
  store i64 111, ptr %t816
  %r817 = load i64, ptr %t816
  %r818 = call i64 @rt_err(i64 %r817)
  store i64 %r818, ptr %t819
  store i64 117, ptr %t820
  %r821 = load i64, ptr %t820
  %r822 = call i64 @rt_err(i64 %r821)
  store i64 %r822, ptr %t823
  store i64 116, ptr %t824
  %r825 = load i64, ptr %t824
  %r826 = call i64 @rt_err(i64 %r825)
  store i64 %r826, ptr %t827
  store i64 32, ptr %t828
  %r829 = load i64, ptr %t828
  %r830 = call i64 @rt_err(i64 %r829)
  store i64 %r830, ptr %t831
  store i64 111, ptr %t832
  %r833 = load i64, ptr %t832
  %r834 = call i64 @rt_err(i64 %r833)
  store i64 %r834, ptr %t835
  store i64 102, ptr %t836
  %r837 = load i64, ptr %t836
  %r838 = call i64 @rt_err(i64 %r837)
  store i64 %r838, ptr %t839
  store i64 32, ptr %t840
  %r841 = load i64, ptr %t840
  %r842 = call i64 @rt_err(i64 %r841)
  store i64 %r842, ptr %t843
  store i64 98, ptr %t844
  %r845 = load i64, ptr %t844
  %r846 = call i64 @rt_err(i64 %r845)
  store i64 %r846, ptr %t847
  store i64 111, ptr %t848
  %r849 = load i64, ptr %t848
  %r850 = call i64 @rt_err(i64 %r849)
  store i64 %r850, ptr %t851
  store i64 117, ptr %t852
  %r853 = load i64, ptr %t852
  %r854 = call i64 @rt_err(i64 %r853)
  store i64 %r854, ptr %t855
  store i64 110, ptr %t856
  %r857 = load i64, ptr %t856
  %r858 = call i64 @rt_err(i64 %r857)
  store i64 %r858, ptr %t859
  store i64 100, ptr %t860
  %r861 = load i64, ptr %t860
  %r862 = call i64 @rt_err(i64 %r861)
  store i64 %r862, ptr %t863
  store i64 115, ptr %t864
  %r865 = load i64, ptr %t864
  %r866 = call i64 @rt_err(i64 %r865)
  store i64 %r866, ptr %t867
  store i64 58, ptr %t868
  %r869 = load i64, ptr %t868
  %r870 = call i64 @rt_err(i64 %r869)
  store i64 %r870, ptr %t871
  store i64 32, ptr %t872
  %r873 = load i64, ptr %t872
  %r874 = call i64 @rt_err(i64 %r873)
  store i64 %r874, ptr %t875
  store i64 116, ptr %t876
  %r877 = load i64, ptr %t876
  %r878 = call i64 @rt_err(i64 %r877)
  store i64 %r878, ptr %t879
  store i64 104, ptr %t880
  %r881 = load i64, ptr %t880
  %r882 = call i64 @rt_err(i64 %r881)
  store i64 %r882, ptr %t883
  store i64 101, ptr %t884
  %r885 = load i64, ptr %t884
  %r886 = call i64 @rt_err(i64 %r885)
  store i64 %r886, ptr %t887
  store i64 32, ptr %t888
  %r889 = load i64, ptr %t888
  %r890 = call i64 @rt_err(i64 %r889)
  store i64 %r890, ptr %t891
  store i64 108, ptr %t892
  %r893 = load i64, ptr %t892
  %r894 = call i64 @rt_err(i64 %r893)
  store i64 %r894, ptr %t895
  store i64 101, ptr %t896
  %r897 = load i64, ptr %t896
  %r898 = call i64 @rt_err(i64 %r897)
  store i64 %r898, ptr %t899
  store i64 110, ptr %t900
  %r901 = load i64, ptr %t900
  %r902 = call i64 @rt_err(i64 %r901)
  store i64 %r902, ptr %t903
  store i64 103, ptr %t904
  %r905 = load i64, ptr %t904
  %r906 = call i64 @rt_err(i64 %r905)
  store i64 %r906, ptr %t907
  store i64 116, ptr %t908
  %r909 = load i64, ptr %t908
  %r910 = call i64 @rt_err(i64 %r909)
  store i64 %r910, ptr %t911
  store i64 104, ptr %t912
  %r913 = load i64, ptr %t912
  %r914 = call i64 @rt_err(i64 %r913)
  store i64 %r914, ptr %t915
  store i64 32, ptr %t916
  %r917 = load i64, ptr %t916
  %r918 = call i64 @rt_err(i64 %r917)
  store i64 %r918, ptr %t919
  store i64 105, ptr %t920
  %r921 = load i64, ptr %t920
  %r922 = call i64 @rt_err(i64 %r921)
  store i64 %r922, ptr %t923
  store i64 115, ptr %t924
  %r925 = load i64, ptr %t924
  %r926 = call i64 @rt_err(i64 %r925)
  store i64 %r926, ptr %t927
  store i64 32, ptr %t928
  %r929 = load i64, ptr %t928
  %r930 = call i64 @rt_err(i64 %r929)
  store i64 %r930, ptr %t931
  ret i64 0
}
define i64 @rt_m_vec_index() {
entry:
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
  %t1008 = alloca i64
  %t1011 = alloca i64
  %t1012 = alloca i64
  %t1015 = alloca i64
  %t1016 = alloca i64
  %t1019 = alloca i64
  store i64 118, ptr %t932
  %r933 = load i64, ptr %t932
  %r934 = call i64 @rt_err(i64 %r933)
  store i64 %r934, ptr %t935
  store i64 101, ptr %t936
  %r937 = load i64, ptr %t936
  %r938 = call i64 @rt_err(i64 %r937)
  store i64 %r938, ptr %t939
  store i64 99, ptr %t940
  %r941 = load i64, ptr %t940
  %r942 = call i64 @rt_err(i64 %r941)
  store i64 %r942, ptr %t943
  store i64 32, ptr %t944
  %r945 = load i64, ptr %t944
  %r946 = call i64 @rt_err(i64 %r945)
  store i64 %r946, ptr %t947
  store i64 105, ptr %t948
  %r949 = load i64, ptr %t948
  %r950 = call i64 @rt_err(i64 %r949)
  store i64 %r950, ptr %t951
  store i64 110, ptr %t952
  %r953 = load i64, ptr %t952
  %r954 = call i64 @rt_err(i64 %r953)
  store i64 %r954, ptr %t955
  store i64 100, ptr %t956
  %r957 = load i64, ptr %t956
  %r958 = call i64 @rt_err(i64 %r957)
  store i64 %r958, ptr %t959
  store i64 101, ptr %t960
  %r961 = load i64, ptr %t960
  %r962 = call i64 @rt_err(i64 %r961)
  store i64 %r962, ptr %t963
  store i64 120, ptr %t964
  %r965 = load i64, ptr %t964
  %r966 = call i64 @rt_err(i64 %r965)
  store i64 %r966, ptr %t967
  store i64 32, ptr %t968
  %r969 = load i64, ptr %t968
  %r970 = call i64 @rt_err(i64 %r969)
  store i64 %r970, ptr %t971
  store i64 111, ptr %t972
  %r973 = load i64, ptr %t972
  %r974 = call i64 @rt_err(i64 %r973)
  store i64 %r974, ptr %t975
  store i64 117, ptr %t976
  %r977 = load i64, ptr %t976
  %r978 = call i64 @rt_err(i64 %r977)
  store i64 %r978, ptr %t979
  store i64 116, ptr %t980
  %r981 = load i64, ptr %t980
  %r982 = call i64 @rt_err(i64 %r981)
  store i64 %r982, ptr %t983
  store i64 32, ptr %t984
  %r985 = load i64, ptr %t984
  %r986 = call i64 @rt_err(i64 %r985)
  store i64 %r986, ptr %t987
  store i64 111, ptr %t988
  %r989 = load i64, ptr %t988
  %r990 = call i64 @rt_err(i64 %r989)
  store i64 %r990, ptr %t991
  store i64 102, ptr %t992
  %r993 = load i64, ptr %t992
  %r994 = call i64 @rt_err(i64 %r993)
  store i64 %r994, ptr %t995
  store i64 32, ptr %t996
  %r997 = load i64, ptr %t996
  %r998 = call i64 @rt_err(i64 %r997)
  store i64 %r998, ptr %t999
  store i64 114, ptr %t1000
  %r1001 = load i64, ptr %t1000
  %r1002 = call i64 @rt_err(i64 %r1001)
  store i64 %r1002, ptr %t1003
  store i64 97, ptr %t1004
  %r1005 = load i64, ptr %t1004
  %r1006 = call i64 @rt_err(i64 %r1005)
  store i64 %r1006, ptr %t1007
  store i64 110, ptr %t1008
  %r1009 = load i64, ptr %t1008
  %r1010 = call i64 @rt_err(i64 %r1009)
  store i64 %r1010, ptr %t1011
  store i64 103, ptr %t1012
  %r1013 = load i64, ptr %t1012
  %r1014 = call i64 @rt_err(i64 %r1013)
  store i64 %r1014, ptr %t1015
  store i64 101, ptr %t1016
  %r1017 = load i64, ptr %t1016
  %r1018 = call i64 @rt_err(i64 %r1017)
  store i64 %r1018, ptr %t1019
  ret i64 0
}
define i64 @rt_m_pop() {
entry:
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
  %t1092 = alloca i64
  %t1095 = alloca i64
  %t1096 = alloca i64
  %t1099 = alloca i64
  %t1100 = alloca i64
  %t1103 = alloca i64
  store i64 112, ptr %t1020
  %r1021 = load i64, ptr %t1020
  %r1022 = call i64 @rt_err(i64 %r1021)
  store i64 %r1022, ptr %t1023
  store i64 111, ptr %t1024
  %r1025 = load i64, ptr %t1024
  %r1026 = call i64 @rt_err(i64 %r1025)
  store i64 %r1026, ptr %t1027
  store i64 112, ptr %t1028
  %r1029 = load i64, ptr %t1028
  %r1030 = call i64 @rt_err(i64 %r1029)
  store i64 %r1030, ptr %t1031
  store i64 32, ptr %t1032
  %r1033 = load i64, ptr %t1032
  %r1034 = call i64 @rt_err(i64 %r1033)
  store i64 %r1034, ptr %t1035
  store i64 102, ptr %t1036
  %r1037 = load i64, ptr %t1036
  %r1038 = call i64 @rt_err(i64 %r1037)
  store i64 %r1038, ptr %t1039
  store i64 114, ptr %t1040
  %r1041 = load i64, ptr %t1040
  %r1042 = call i64 @rt_err(i64 %r1041)
  store i64 %r1042, ptr %t1043
  store i64 111, ptr %t1044
  %r1045 = load i64, ptr %t1044
  %r1046 = call i64 @rt_err(i64 %r1045)
  store i64 %r1046, ptr %t1047
  store i64 109, ptr %t1048
  %r1049 = load i64, ptr %t1048
  %r1050 = call i64 @rt_err(i64 %r1049)
  store i64 %r1050, ptr %t1051
  store i64 32, ptr %t1052
  %r1053 = load i64, ptr %t1052
  %r1054 = call i64 @rt_err(i64 %r1053)
  store i64 %r1054, ptr %t1055
  store i64 101, ptr %t1056
  %r1057 = load i64, ptr %t1056
  %r1058 = call i64 @rt_err(i64 %r1057)
  store i64 %r1058, ptr %t1059
  store i64 109, ptr %t1060
  %r1061 = load i64, ptr %t1060
  %r1062 = call i64 @rt_err(i64 %r1061)
  store i64 %r1062, ptr %t1063
  store i64 112, ptr %t1064
  %r1065 = load i64, ptr %t1064
  %r1066 = call i64 @rt_err(i64 %r1065)
  store i64 %r1066, ptr %t1067
  store i64 116, ptr %t1068
  %r1069 = load i64, ptr %t1068
  %r1070 = call i64 @rt_err(i64 %r1069)
  store i64 %r1070, ptr %t1071
  store i64 121, ptr %t1072
  %r1073 = load i64, ptr %t1072
  %r1074 = call i64 @rt_err(i64 %r1073)
  store i64 %r1074, ptr %t1075
  store i64 32, ptr %t1076
  %r1077 = load i64, ptr %t1076
  %r1078 = call i64 @rt_err(i64 %r1077)
  store i64 %r1078, ptr %t1079
  store i64 118, ptr %t1080
  %r1081 = load i64, ptr %t1080
  %r1082 = call i64 @rt_err(i64 %r1081)
  store i64 %r1082, ptr %t1083
  store i64 101, ptr %t1084
  %r1085 = load i64, ptr %t1084
  %r1086 = call i64 @rt_err(i64 %r1085)
  store i64 %r1086, ptr %t1087
  store i64 99, ptr %t1088
  %r1089 = load i64, ptr %t1088
  %r1090 = call i64 @rt_err(i64 %r1089)
  store i64 %r1090, ptr %t1091
  store i64 116, ptr %t1092
  %r1093 = load i64, ptr %t1092
  %r1094 = call i64 @rt_err(i64 %r1093)
  store i64 %r1094, ptr %t1095
  store i64 111, ptr %t1096
  %r1097 = load i64, ptr %t1096
  %r1098 = call i64 @rt_err(i64 %r1097)
  store i64 %r1098, ptr %t1099
  store i64 114, ptr %t1100
  %r1101 = load i64, ptr %t1100
  %r1102 = call i64 @rt_err(i64 %r1101)
  store i64 %r1102, ptr %t1103
  ret i64 0
}
define i64 @rt_m_slice() {
entry:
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
  %t1164 = alloca i64
  %t1167 = alloca i64
  %t1168 = alloca i64
  %t1171 = alloca i64
  %t1172 = alloca i64
  %t1175 = alloca i64
  store i64 115, ptr %t1104
  %r1105 = load i64, ptr %t1104
  %r1106 = call i64 @rt_err(i64 %r1105)
  store i64 %r1106, ptr %t1107
  store i64 108, ptr %t1108
  %r1109 = load i64, ptr %t1108
  %r1110 = call i64 @rt_err(i64 %r1109)
  store i64 %r1110, ptr %t1111
  store i64 105, ptr %t1112
  %r1113 = load i64, ptr %t1112
  %r1114 = call i64 @rt_err(i64 %r1113)
  store i64 %r1114, ptr %t1115
  store i64 99, ptr %t1116
  %r1117 = load i64, ptr %t1116
  %r1118 = call i64 @rt_err(i64 %r1117)
  store i64 %r1118, ptr %t1119
  store i64 101, ptr %t1120
  %r1121 = load i64, ptr %t1120
  %r1122 = call i64 @rt_err(i64 %r1121)
  store i64 %r1122, ptr %t1123
  store i64 32, ptr %t1124
  %r1125 = load i64, ptr %t1124
  %r1126 = call i64 @rt_err(i64 %r1125)
  store i64 %r1126, ptr %t1127
  store i64 111, ptr %t1128
  %r1129 = load i64, ptr %t1128
  %r1130 = call i64 @rt_err(i64 %r1129)
  store i64 %r1130, ptr %t1131
  store i64 117, ptr %t1132
  %r1133 = load i64, ptr %t1132
  %r1134 = call i64 @rt_err(i64 %r1133)
  store i64 %r1134, ptr %t1135
  store i64 116, ptr %t1136
  %r1137 = load i64, ptr %t1136
  %r1138 = call i64 @rt_err(i64 %r1137)
  store i64 %r1138, ptr %t1139
  store i64 32, ptr %t1140
  %r1141 = load i64, ptr %t1140
  %r1142 = call i64 @rt_err(i64 %r1141)
  store i64 %r1142, ptr %t1143
  store i64 111, ptr %t1144
  %r1145 = load i64, ptr %t1144
  %r1146 = call i64 @rt_err(i64 %r1145)
  store i64 %r1146, ptr %t1147
  store i64 102, ptr %t1148
  %r1149 = load i64, ptr %t1148
  %r1150 = call i64 @rt_err(i64 %r1149)
  store i64 %r1150, ptr %t1151
  store i64 32, ptr %t1152
  %r1153 = load i64, ptr %t1152
  %r1154 = call i64 @rt_err(i64 %r1153)
  store i64 %r1154, ptr %t1155
  store i64 114, ptr %t1156
  %r1157 = load i64, ptr %t1156
  %r1158 = call i64 @rt_err(i64 %r1157)
  store i64 %r1158, ptr %t1159
  store i64 97, ptr %t1160
  %r1161 = load i64, ptr %t1160
  %r1162 = call i64 @rt_err(i64 %r1161)
  store i64 %r1162, ptr %t1163
  store i64 110, ptr %t1164
  %r1165 = load i64, ptr %t1164
  %r1166 = call i64 @rt_err(i64 %r1165)
  store i64 %r1166, ptr %t1167
  store i64 103, ptr %t1168
  %r1169 = load i64, ptr %t1168
  %r1170 = call i64 @rt_err(i64 %r1169)
  store i64 %r1170, ptr %t1171
  store i64 101, ptr %t1172
  %r1173 = load i64, ptr %t1172
  %r1174 = call i64 @rt_err(i64 %r1173)
  store i64 %r1174, ptr %t1175
  ret i64 0
}
define i64 @rt_m_utf8() {
entry:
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
  %t1252 = alloca i64
  %t1255 = alloca i64
  %t1256 = alloca i64
  %t1259 = alloca i64
  %t1260 = alloca i64
  %t1263 = alloca i64
  store i64 105, ptr %t1176
  %r1177 = load i64, ptr %t1176
  %r1178 = call i64 @rt_err(i64 %r1177)
  store i64 %r1178, ptr %t1179
  store i64 110, ptr %t1180
  %r1181 = load i64, ptr %t1180
  %r1182 = call i64 @rt_err(i64 %r1181)
  store i64 %r1182, ptr %t1183
  store i64 118, ptr %t1184
  %r1185 = load i64, ptr %t1184
  %r1186 = call i64 @rt_err(i64 %r1185)
  store i64 %r1186, ptr %t1187
  store i64 97, ptr %t1188
  %r1189 = load i64, ptr %t1188
  %r1190 = call i64 @rt_err(i64 %r1189)
  store i64 %r1190, ptr %t1191
  store i64 108, ptr %t1192
  %r1193 = load i64, ptr %t1192
  %r1194 = call i64 @rt_err(i64 %r1193)
  store i64 %r1194, ptr %t1195
  store i64 105, ptr %t1196
  %r1197 = load i64, ptr %t1196
  %r1198 = call i64 @rt_err(i64 %r1197)
  store i64 %r1198, ptr %t1199
  store i64 100, ptr %t1200
  %r1201 = load i64, ptr %t1200
  %r1202 = call i64 @rt_err(i64 %r1201)
  store i64 %r1202, ptr %t1203
  store i64 32, ptr %t1204
  %r1205 = load i64, ptr %t1204
  %r1206 = call i64 @rt_err(i64 %r1205)
  store i64 %r1206, ptr %t1207
  store i64 85, ptr %t1208
  %r1209 = load i64, ptr %t1208
  %r1210 = call i64 @rt_err(i64 %r1209)
  store i64 %r1210, ptr %t1211
  store i64 84, ptr %t1212
  %r1213 = load i64, ptr %t1212
  %r1214 = call i64 @rt_err(i64 %r1213)
  store i64 %r1214, ptr %t1215
  store i64 70, ptr %t1216
  %r1217 = load i64, ptr %t1216
  %r1218 = call i64 @rt_err(i64 %r1217)
  store i64 %r1218, ptr %t1219
  store i64 45, ptr %t1220
  %r1221 = load i64, ptr %t1220
  %r1222 = call i64 @rt_err(i64 %r1221)
  store i64 %r1222, ptr %t1223
  store i64 56, ptr %t1224
  %r1225 = load i64, ptr %t1224
  %r1226 = call i64 @rt_err(i64 %r1225)
  store i64 %r1226, ptr %t1227
  store i64 32, ptr %t1228
  %r1229 = load i64, ptr %t1228
  %r1230 = call i64 @rt_err(i64 %r1229)
  store i64 %r1230, ptr %t1231
  store i64 98, ptr %t1232
  %r1233 = load i64, ptr %t1232
  %r1234 = call i64 @rt_err(i64 %r1233)
  store i64 %r1234, ptr %t1235
  store i64 111, ptr %t1236
  %r1237 = load i64, ptr %t1236
  %r1238 = call i64 @rt_err(i64 %r1237)
  store i64 %r1238, ptr %t1239
  store i64 117, ptr %t1240
  %r1241 = load i64, ptr %t1240
  %r1242 = call i64 @rt_err(i64 %r1241)
  store i64 %r1242, ptr %t1243
  store i64 110, ptr %t1244
  %r1245 = load i64, ptr %t1244
  %r1246 = call i64 @rt_err(i64 %r1245)
  store i64 %r1246, ptr %t1247
  store i64 100, ptr %t1248
  %r1249 = load i64, ptr %t1248
  %r1250 = call i64 @rt_err(i64 %r1249)
  store i64 %r1250, ptr %t1251
  store i64 97, ptr %t1252
  %r1253 = load i64, ptr %t1252
  %r1254 = call i64 @rt_err(i64 %r1253)
  store i64 %r1254, ptr %t1255
  store i64 114, ptr %t1256
  %r1257 = load i64, ptr %t1256
  %r1258 = call i64 @rt_err(i64 %r1257)
  store i64 %r1258, ptr %t1259
  store i64 121, ptr %t1260
  %r1261 = load i64, ptr %t1260
  %r1262 = call i64 @rt_err(i64 %r1261)
  store i64 %r1262, ptr %t1263
  ret i64 0
}
define i64 @rt_m_prefix() {
entry:
  %t1264 = alloca i64
  %t1267 = alloca i64
  %t1268 = alloca i64
  %t1273 = alloca i64
  %t1280 = alloca i64
  %t1282 = alloca i64
  %t1285 = alloca i64
  %t1276 = alloca i64
  %t1287 = alloca i64
  store i64 15, ptr %t1264
  %r1265 = load i64, ptr %t1264
  %r1266 = call i64 @rt_st(i64 %r1265)
  store i64 %r1266, ptr %t1267
  store i64 0, ptr %t1268
  %r1269 = load i64, ptr %t1267
  %r1270 = load i64, ptr %t1268
  %r1271 = icmp eq i64 %r1269, %r1270
  %r1272 = zext i1 %r1271 to i64
  store i64 %r1272, ptr %t1273
  %r1274 = load i64, ptr %t1273
  %r1275 = icmp ne i64 %r1274, 0
  store i64 zeroinitializer, ptr %t1276
  br i1 %r1275, label %L1277, label %L1279
L1277:
  store i64 15, ptr %t1280
  %r1281 = load i64, ptr %t1280
  store i64 1, ptr %t1282
  %r1283 = load i64, ptr %t1282
  %r1284 = call i64 @rt_set_st(i64 %r1281,i64 %r1283)
  store i64 %r1284, ptr %t1285
  call void @tr_panic_enter()
  store i64 0, ptr %t1276
  br label %L1279
L1279:
  %r1286 = call i64 @rt_m_prefix_text()
  store i64 %r1286, ptr %t1287
  ret i64 0
}
define i64 @rt_m_prefix_text() {
entry:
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
  store i64 116, ptr %t1288
  %r1289 = load i64, ptr %t1288
  %r1290 = call i64 @rt_err(i64 %r1289)
  store i64 %r1290, ptr %t1291
  store i64 114, ptr %t1292
  %r1293 = load i64, ptr %t1292
  %r1294 = call i64 @rt_err(i64 %r1293)
  store i64 %r1294, ptr %t1295
  store i64 97, ptr %t1296
  %r1297 = load i64, ptr %t1296
  %r1298 = call i64 @rt_err(i64 %r1297)
  store i64 %r1298, ptr %t1299
  store i64 105, ptr %t1300
  %r1301 = load i64, ptr %t1300
  %r1302 = call i64 @rt_err(i64 %r1301)
  store i64 %r1302, ptr %t1303
  store i64 110, ptr %t1304
  %r1305 = load i64, ptr %t1304
  %r1306 = call i64 @rt_err(i64 %r1305)
  store i64 %r1306, ptr %t1307
  store i64 58, ptr %t1308
  %r1309 = load i64, ptr %t1308
  %r1310 = call i64 @rt_err(i64 %r1309)
  store i64 %r1310, ptr %t1311
  store i64 32, ptr %t1312
  %r1313 = load i64, ptr %t1312
  %r1314 = call i64 @rt_err(i64 %r1313)
  store i64 %r1314, ptr %t1315
  store i64 112, ptr %t1316
  %r1317 = load i64, ptr %t1316
  %r1318 = call i64 @rt_err(i64 %r1317)
  store i64 %r1318, ptr %t1319
  store i64 97, ptr %t1320
  %r1321 = load i64, ptr %t1320
  %r1322 = call i64 @rt_err(i64 %r1321)
  store i64 %r1322, ptr %t1323
  store i64 110, ptr %t1324
  %r1325 = load i64, ptr %t1324
  %r1326 = call i64 @rt_err(i64 %r1325)
  store i64 %r1326, ptr %t1327
  store i64 105, ptr %t1328
  %r1329 = load i64, ptr %t1328
  %r1330 = call i64 @rt_err(i64 %r1329)
  store i64 %r1330, ptr %t1331
  store i64 99, ptr %t1332
  %r1333 = load i64, ptr %t1332
  %r1334 = call i64 @rt_err(i64 %r1333)
  store i64 %r1334, ptr %t1335
  store i64 58, ptr %t1336
  %r1337 = load i64, ptr %t1336
  %r1338 = call i64 @rt_err(i64 %r1337)
  store i64 %r1338, ptr %t1339
  store i64 32, ptr %t1340
  %r1341 = load i64, ptr %t1340
  %r1342 = call i64 @rt_err(i64 %r1341)
  store i64 %r1342, ptr %t1343
  ret i64 0
}
define i64 @rt_m_stats_a() {
entry:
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
  %t1436 = alloca i64
  %t1439 = alloca i64
  %t1440 = alloca i64
  %t1443 = alloca i64
  %t1444 = alloca i64
  %t1447 = alloca i64
  store i64 116, ptr %t1344
  %r1345 = load i64, ptr %t1344
  %r1346 = call i64 @rt_err(i64 %r1345)
  store i64 %r1346, ptr %t1347
  store i64 114, ptr %t1348
  %r1349 = load i64, ptr %t1348
  %r1350 = call i64 @rt_err(i64 %r1349)
  store i64 %r1350, ptr %t1351
  store i64 97, ptr %t1352
  %r1353 = load i64, ptr %t1352
  %r1354 = call i64 @rt_err(i64 %r1353)
  store i64 %r1354, ptr %t1355
  store i64 105, ptr %t1356
  %r1357 = load i64, ptr %t1356
  %r1358 = call i64 @rt_err(i64 %r1357)
  store i64 %r1358, ptr %t1359
  store i64 110, ptr %t1360
  %r1361 = load i64, ptr %t1360
  %r1362 = call i64 @rt_err(i64 %r1361)
  store i64 %r1362, ptr %t1363
  store i64 45, ptr %t1364
  %r1365 = load i64, ptr %t1364
  %r1366 = call i64 @rt_err(i64 %r1365)
  store i64 %r1366, ptr %t1367
  store i64 115, ptr %t1368
  %r1369 = load i64, ptr %t1368
  %r1370 = call i64 @rt_err(i64 %r1369)
  store i64 %r1370, ptr %t1371
  store i64 116, ptr %t1372
  %r1373 = load i64, ptr %t1372
  %r1374 = call i64 @rt_err(i64 %r1373)
  store i64 %r1374, ptr %t1375
  store i64 97, ptr %t1376
  %r1377 = load i64, ptr %t1376
  %r1378 = call i64 @rt_err(i64 %r1377)
  store i64 %r1378, ptr %t1379
  store i64 116, ptr %t1380
  %r1381 = load i64, ptr %t1380
  %r1382 = call i64 @rt_err(i64 %r1381)
  store i64 %r1382, ptr %t1383
  store i64 115, ptr %t1384
  %r1385 = load i64, ptr %t1384
  %r1386 = call i64 @rt_err(i64 %r1385)
  store i64 %r1386, ptr %t1387
  store i64 58, ptr %t1388
  %r1389 = load i64, ptr %t1388
  %r1390 = call i64 @rt_err(i64 %r1389)
  store i64 %r1390, ptr %t1391
  store i64 32, ptr %t1392
  %r1393 = load i64, ptr %t1392
  %r1394 = call i64 @rt_err(i64 %r1393)
  store i64 %r1394, ptr %t1395
  store i64 108, ptr %t1396
  %r1397 = load i64, ptr %t1396
  %r1398 = call i64 @rt_err(i64 %r1397)
  store i64 %r1398, ptr %t1399
  store i64 105, ptr %t1400
  %r1401 = load i64, ptr %t1400
  %r1402 = call i64 @rt_err(i64 %r1401)
  store i64 %r1402, ptr %t1403
  store i64 118, ptr %t1404
  %r1405 = load i64, ptr %t1404
  %r1406 = call i64 @rt_err(i64 %r1405)
  store i64 %r1406, ptr %t1407
  store i64 101, ptr %t1408
  %r1409 = load i64, ptr %t1408
  %r1410 = call i64 @rt_err(i64 %r1409)
  store i64 %r1410, ptr %t1411
  store i64 32, ptr %t1412
  %r1413 = load i64, ptr %t1412
  %r1414 = call i64 @rt_err(i64 %r1413)
  store i64 %r1414, ptr %t1415
  store i64 115, ptr %t1416
  %r1417 = load i64, ptr %t1416
  %r1418 = call i64 @rt_err(i64 %r1417)
  store i64 %r1418, ptr %t1419
  store i64 116, ptr %t1420
  %r1421 = load i64, ptr %t1420
  %r1422 = call i64 @rt_err(i64 %r1421)
  store i64 %r1422, ptr %t1423
  store i64 114, ptr %t1424
  %r1425 = load i64, ptr %t1424
  %r1426 = call i64 @rt_err(i64 %r1425)
  store i64 %r1426, ptr %t1427
  store i64 105, ptr %t1428
  %r1429 = load i64, ptr %t1428
  %r1430 = call i64 @rt_err(i64 %r1429)
  store i64 %r1430, ptr %t1431
  store i64 110, ptr %t1432
  %r1433 = load i64, ptr %t1432
  %r1434 = call i64 @rt_err(i64 %r1433)
  store i64 %r1434, ptr %t1435
  store i64 103, ptr %t1436
  %r1437 = load i64, ptr %t1436
  %r1438 = call i64 @rt_err(i64 %r1437)
  store i64 %r1438, ptr %t1439
  store i64 115, ptr %t1440
  %r1441 = load i64, ptr %t1440
  %r1442 = call i64 @rt_err(i64 %r1441)
  store i64 %r1442, ptr %t1443
  store i64 61, ptr %t1444
  %r1445 = load i64, ptr %t1444
  %r1446 = call i64 @rt_err(i64 %r1445)
  store i64 %r1446, ptr %t1447
  ret i64 0
}
define i64 @rt_m_stats_b() {
entry:
  %t1448 = alloca i64
  %t1451 = alloca i64
  %t1452 = alloca i64
  %t1455 = alloca i64
  %t1456 = alloca i64
  %t1459 = alloca i64
  %t1460 = alloca i64
  %t1463 = alloca i64
  %t1464 = alloca i64
  %t1467 = alloca i64
  %t1468 = alloca i64
  %t1471 = alloca i64
  store i64 32, ptr %t1448
  %r1449 = load i64, ptr %t1448
  %r1450 = call i64 @rt_err(i64 %r1449)
  store i64 %r1450, ptr %t1451
  store i64 118, ptr %t1452
  %r1453 = load i64, ptr %t1452
  %r1454 = call i64 @rt_err(i64 %r1453)
  store i64 %r1454, ptr %t1455
  store i64 101, ptr %t1456
  %r1457 = load i64, ptr %t1456
  %r1458 = call i64 @rt_err(i64 %r1457)
  store i64 %r1458, ptr %t1459
  store i64 99, ptr %t1460
  %r1461 = load i64, ptr %t1460
  %r1462 = call i64 @rt_err(i64 %r1461)
  store i64 %r1462, ptr %t1463
  store i64 115, ptr %t1464
  %r1465 = load i64, ptr %t1464
  %r1466 = call i64 @rt_err(i64 %r1465)
  store i64 %r1466, ptr %t1467
  store i64 61, ptr %t1468
  %r1469 = load i64, ptr %t1468
  %r1470 = call i64 @rt_err(i64 %r1469)
  store i64 %r1470, ptr %t1471
  ret i64 0
}
define i64 @rt_m_stats_c() {
entry:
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
  store i64 32, ptr %t1472
  %r1473 = load i64, ptr %t1472
  %r1474 = call i64 @rt_err(i64 %r1473)
  store i64 %r1474, ptr %t1475
  store i64 98, ptr %t1476
  %r1477 = load i64, ptr %t1476
  %r1478 = call i64 @rt_err(i64 %r1477)
  store i64 %r1478, ptr %t1479
  store i64 111, ptr %t1480
  %r1481 = load i64, ptr %t1480
  %r1482 = call i64 @rt_err(i64 %r1481)
  store i64 %r1482, ptr %t1483
  store i64 120, ptr %t1484
  %r1485 = load i64, ptr %t1484
  %r1486 = call i64 @rt_err(i64 %r1485)
  store i64 %r1486, ptr %t1487
  store i64 101, ptr %t1488
  %r1489 = load i64, ptr %t1488
  %r1490 = call i64 @rt_err(i64 %r1489)
  store i64 %r1490, ptr %t1491
  store i64 115, ptr %t1492
  %r1493 = load i64, ptr %t1492
  %r1494 = call i64 @rt_err(i64 %r1493)
  store i64 %r1494, ptr %t1495
  store i64 61, ptr %t1496
  %r1497 = load i64, ptr %t1496
  %r1498 = call i64 @rt_err(i64 %r1497)
  store i64 %r1498, ptr %t1499
  ret i64 0
}
define i64 @rt_m_stats_d() {
entry:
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
  %t1520 = alloca i64
  %t1523 = alloca i64
  %t1524 = alloca i64
  %t1527 = alloca i64
  %t1528 = alloca i64
  %t1531 = alloca i64
  %t1532 = alloca i64
  %t1535 = alloca i64
  %t1536 = alloca i64
  %t1539 = alloca i64
  %t1540 = alloca i64
  %t1543 = alloca i64
  %t1544 = alloca i64
  %t1547 = alloca i64
  %t1548 = alloca i64
  %t1551 = alloca i64
  %t1552 = alloca i64
  %t1555 = alloca i64
  store i64 32, ptr %t1500
  %r1501 = load i64, ptr %t1500
  %r1502 = call i64 @rt_err(i64 %r1501)
  store i64 %r1502, ptr %t1503
  store i64 104, ptr %t1504
  %r1505 = load i64, ptr %t1504
  %r1506 = call i64 @rt_err(i64 %r1505)
  store i64 %r1506, ptr %t1507
  store i64 105, ptr %t1508
  %r1509 = load i64, ptr %t1508
  %r1510 = call i64 @rt_err(i64 %r1509)
  store i64 %r1510, ptr %t1511
  store i64 103, ptr %t1512
  %r1513 = load i64, ptr %t1512
  %r1514 = call i64 @rt_err(i64 %r1513)
  store i64 %r1514, ptr %t1515
  store i64 104, ptr %t1516
  %r1517 = load i64, ptr %t1516
  %r1518 = call i64 @rt_err(i64 %r1517)
  store i64 %r1518, ptr %t1519
  store i64 32, ptr %t1520
  %r1521 = load i64, ptr %t1520
  %r1522 = call i64 @rt_err(i64 %r1521)
  store i64 %r1522, ptr %t1523
  store i64 115, ptr %t1524
  %r1525 = load i64, ptr %t1524
  %r1526 = call i64 @rt_err(i64 %r1525)
  store i64 %r1526, ptr %t1527
  store i64 116, ptr %t1528
  %r1529 = load i64, ptr %t1528
  %r1530 = call i64 @rt_err(i64 %r1529)
  store i64 %r1530, ptr %t1531
  store i64 114, ptr %t1532
  %r1533 = load i64, ptr %t1532
  %r1534 = call i64 @rt_err(i64 %r1533)
  store i64 %r1534, ptr %t1535
  store i64 105, ptr %t1536
  %r1537 = load i64, ptr %t1536
  %r1538 = call i64 @rt_err(i64 %r1537)
  store i64 %r1538, ptr %t1539
  store i64 110, ptr %t1540
  %r1541 = load i64, ptr %t1540
  %r1542 = call i64 @rt_err(i64 %r1541)
  store i64 %r1542, ptr %t1543
  store i64 103, ptr %t1544
  %r1545 = load i64, ptr %t1544
  %r1546 = call i64 @rt_err(i64 %r1545)
  store i64 %r1546, ptr %t1547
  store i64 115, ptr %t1548
  %r1549 = load i64, ptr %t1548
  %r1550 = call i64 @rt_err(i64 %r1549)
  store i64 %r1550, ptr %t1551
  store i64 61, ptr %t1552
  %r1553 = load i64, ptr %t1552
  %r1554 = call i64 @rt_err(i64 %r1553)
  store i64 %r1554, ptr %t1555
  ret i64 0
}
define i64 @rt_err_cstr(i64 %a42) {
entry:
  %t1556 = alloca i64
  %t1558 = alloca i64
  %t1560 = alloca i64
  %t1564 = alloca i64
  %t1567 = alloca i64
  %t1569 = alloca i64
  %t1571 = alloca i64
  %t1572 = alloca i64
  %t1577 = alloca i64
  %t1580 = alloca i64
  %t1586 = alloca i64
  %t1589 = alloca i64
  %t1590 = alloca i64
  %t1594 = alloca i64
  store i64 %a42, ptr %t1556
  %r1557 = load i64, ptr %t1556
  store i64 %r1557, ptr %t1558
  %r1559 = load i64, ptr %t1558
  store i64 %r1559, ptr %t1560
  br label %L1561
L1561:
  %r1563 = load i64, ptr %t1560
  store i64 %r1563, ptr %t1564
  %r1565 = load i64, ptr %t1564
  %r1566 = call i64 @rt_peek8(i64 %r1565)
  store i64 %r1566, ptr %t1567
  %r1568 = load i64, ptr %t1567
  store i64 %r1568, ptr %t1569
  %r1570 = load i64, ptr %t1569
  store i64 %r1570, ptr %t1571
  store i64 0, ptr %t1572
  %r1573 = load i64, ptr %t1571
  %r1574 = load i64, ptr %t1572
  %r1575 = icmp eq i64 %r1573, %r1574
  %r1576 = zext i1 %r1575 to i64
  store i64 %r1576, ptr %t1577
  %r1578 = load i64, ptr %t1577
  %r1579 = icmp ne i64 %r1578, 0
  store i64 zeroinitializer, ptr %t1580
  br i1 %r1579, label %L1581, label %L1583
L1581:
  br label %L1562
L1584:
  store i64 0, ptr %t1580
  br label %L1583
L1583:
  %r1585 = load i64, ptr %t1569
  store i64 %r1585, ptr %t1586
  %r1587 = load i64, ptr %t1586
  %r1588 = call i64 @rt_err(i64 %r1587)
  store i64 %r1588, ptr %t1589
  store i64 1, ptr %t1590
  %r1591 = load i64, ptr %t1560
  %r1592 = load i64, ptr %t1590
  %r1593 = call i64 @rt_wadd(i64 %r1591, i64 %r1592, i64 7)
  store i64 %r1593, ptr %t1594
  %r1595 = load i64, ptr %t1594
  store i64 %r1595, ptr %t1560
  br label %L1561
L1562:
  ret i64 0
}
define i64 @rt_err_int(i64 %a43) {
entry:
  %t1596 = alloca i64
  %t1598 = alloca i64
  %t1599 = alloca i64
  %t1604 = alloca i64
  %t1611 = alloca i64
  %t1614 = alloca i64
  %t1616 = alloca i64
  %t1617 = alloca i64
  %t1622 = alloca i64
  %t1630 = alloca i64
  %t1631 = alloca i64
  %t1635 = alloca i64
  %t1638 = alloca i64
  %t1625 = alloca i64
  %t1639 = alloca i64
  %t1641 = alloca i64
  %t1642 = alloca i64
  %t1646 = alloca i64
  %t1650 = alloca i64
  %t1653 = alloca i64
  %t1607 = alloca i64
  %t1656 = alloca i64
  %t1657 = alloca i64
  %t1662 = alloca i64
  %t1670 = alloca i64
  %t1671 = alloca i64
  %t1675 = alloca i64
  %t1678 = alloca i64
  %t1665 = alloca i64
  %t1679 = alloca i64
  %t1681 = alloca i64
  %t1682 = alloca i64
  %t1686 = alloca i64
  %t1690 = alloca i64
  %t1693 = alloca i64
  store i64 %a43, ptr %t1596
  %r1597 = load i64, ptr %t1596
  store i64 %r1597, ptr %t1598
  store i64 0, ptr %t1599
  %r1600 = load i64, ptr %t1598
  %r1601 = load i64, ptr %t1599
  %r1602 = icmp slt i64 %r1600, %r1601
  %r1603 = zext i1 %r1602 to i64
  store i64 %r1603, ptr %t1604
  %r1605 = load i64, ptr %t1604
  %r1606 = icmp ne i64 %r1605, 0
  store i64 zeroinitializer, ptr %t1607
  br i1 %r1606, label %L1608, label %L1610
L1608:
  store i64 45, ptr %t1611
  %r1612 = load i64, ptr %t1611
  %r1613 = call i64 @rt_err(i64 %r1612)
  store i64 %r1613, ptr %t1614
  %r1615 = load i64, ptr %t1596
  store i64 %r1615, ptr %t1616
  store i64 -10, ptr %t1617
  %r1618 = load i64, ptr %t1616
  %r1619 = load i64, ptr %t1617
  %r1620 = icmp sle i64 %r1618, %r1619
  %r1621 = zext i1 %r1620 to i64
  store i64 %r1621, ptr %t1622
  %r1623 = load i64, ptr %t1622
  %r1624 = icmp ne i64 %r1623, 0
  store i64 zeroinitializer, ptr %t1625
  br i1 %r1624, label %L1626, label %L1628
L1626:
  %r1629 = load i64, ptr %t1596
  store i64 %r1629, ptr %t1630
  store i64 10, ptr %t1631
  %r1632 = load i64, ptr %t1630
  %r1633 = load i64, ptr %t1631
  %r1634 = call i64 @rt_wquotient(i64 %r1632, i64 %r1633, i64 7)
  store i64 %r1634, ptr %t1635
  %r1636 = load i64, ptr %t1635
  %r1637 = call i64 @rt_err_digits_neg(i64 %r1636)
  store i64 %r1637, ptr %t1638
  store i64 0, ptr %t1625
  br label %L1628
L1628:
  store i64 48, ptr %t1639
  %r1640 = load i64, ptr %t1596
  store i64 %r1640, ptr %t1641
  store i64 10, ptr %t1642
  %r1643 = load i64, ptr %t1641
  %r1644 = load i64, ptr %t1642
  %r1645 = call i64 @rt_wremainder(i64 %r1643, i64 %r1644, i64 7)
  store i64 %r1645, ptr %t1646
  %r1647 = load i64, ptr %t1639
  %r1648 = load i64, ptr %t1646
  %r1649 = call i64 @rt_wsub(i64 %r1647, i64 %r1648, i64 7)
  store i64 %r1649, ptr %t1650
  %r1651 = load i64, ptr %t1650
  %r1652 = call i64 @rt_err(i64 %r1651)
  store i64 %r1652, ptr %t1653
  ret i64 0
L1654:
  store i64 0, ptr %t1607
  br label %L1610
L1610:
  %r1655 = load i64, ptr %t1596
  store i64 %r1655, ptr %t1656
  store i64 10, ptr %t1657
  %r1658 = load i64, ptr %t1656
  %r1659 = load i64, ptr %t1657
  %r1660 = icmp sge i64 %r1658, %r1659
  %r1661 = zext i1 %r1660 to i64
  store i64 %r1661, ptr %t1662
  %r1663 = load i64, ptr %t1662
  %r1664 = icmp ne i64 %r1663, 0
  store i64 zeroinitializer, ptr %t1665
  br i1 %r1664, label %L1666, label %L1668
L1666:
  %r1669 = load i64, ptr %t1596
  store i64 %r1669, ptr %t1670
  store i64 10, ptr %t1671
  %r1672 = load i64, ptr %t1670
  %r1673 = load i64, ptr %t1671
  %r1674 = call i64 @rt_wquotient(i64 %r1672, i64 %r1673, i64 7)
  store i64 %r1674, ptr %t1675
  %r1676 = load i64, ptr %t1675
  %r1677 = call i64 @rt_err_int(i64 %r1676)
  store i64 %r1677, ptr %t1678
  store i64 0, ptr %t1665
  br label %L1668
L1668:
  store i64 48, ptr %t1679
  %r1680 = load i64, ptr %t1596
  store i64 %r1680, ptr %t1681
  store i64 10, ptr %t1682
  %r1683 = load i64, ptr %t1681
  %r1684 = load i64, ptr %t1682
  %r1685 = call i64 @rt_wremainder(i64 %r1683, i64 %r1684, i64 7)
  store i64 %r1685, ptr %t1686
  %r1687 = load i64, ptr %t1679
  %r1688 = load i64, ptr %t1686
  %r1689 = call i64 @rt_wadd(i64 %r1687, i64 %r1688, i64 7)
  store i64 %r1689, ptr %t1690
  %r1691 = load i64, ptr %t1690
  %r1692 = call i64 @rt_err(i64 %r1691)
  store i64 %r1692, ptr %t1693
  ret i64 0
}
define i64 @rt_err_digits_neg(i64 %a44) {
entry:
  %t1694 = alloca i64
  %t1696 = alloca i64
  %t1697 = alloca i64
  %t1702 = alloca i64
  %t1710 = alloca i64
  %t1711 = alloca i64
  %t1715 = alloca i64
  %t1718 = alloca i64
  %t1705 = alloca i64
  %t1719 = alloca i64
  %t1721 = alloca i64
  %t1722 = alloca i64
  %t1726 = alloca i64
  %t1730 = alloca i64
  %t1733 = alloca i64
  store i64 %a44, ptr %t1694
  %r1695 = load i64, ptr %t1694
  store i64 %r1695, ptr %t1696
  store i64 -10, ptr %t1697
  %r1698 = load i64, ptr %t1696
  %r1699 = load i64, ptr %t1697
  %r1700 = icmp sle i64 %r1698, %r1699
  %r1701 = zext i1 %r1700 to i64
  store i64 %r1701, ptr %t1702
  %r1703 = load i64, ptr %t1702
  %r1704 = icmp ne i64 %r1703, 0
  store i64 zeroinitializer, ptr %t1705
  br i1 %r1704, label %L1706, label %L1708
L1706:
  %r1709 = load i64, ptr %t1694
  store i64 %r1709, ptr %t1710
  store i64 10, ptr %t1711
  %r1712 = load i64, ptr %t1710
  %r1713 = load i64, ptr %t1711
  %r1714 = call i64 @rt_wquotient(i64 %r1712, i64 %r1713, i64 7)
  store i64 %r1714, ptr %t1715
  %r1716 = load i64, ptr %t1715
  %r1717 = call i64 @rt_err_digits_neg(i64 %r1716)
  store i64 %r1717, ptr %t1718
  store i64 0, ptr %t1705
  br label %L1708
L1708:
  store i64 48, ptr %t1719
  %r1720 = load i64, ptr %t1694
  store i64 %r1720, ptr %t1721
  store i64 10, ptr %t1722
  %r1723 = load i64, ptr %t1721
  %r1724 = load i64, ptr %t1722
  %r1725 = call i64 @rt_wremainder(i64 %r1723, i64 %r1724, i64 7)
  store i64 %r1725, ptr %t1726
  %r1727 = load i64, ptr %t1719
  %r1728 = load i64, ptr %t1726
  %r1729 = call i64 @rt_wsub(i64 %r1727, i64 %r1728, i64 7)
  store i64 %r1729, ptr %t1730
  %r1731 = load i64, ptr %t1730
  %r1732 = call i64 @rt_err(i64 %r1731)
  store i64 %r1732, ptr %t1733
  ret i64 0
}
define i64 @rt_die() {
entry:
  %t1734 = alloca i64
  %t1737 = alloca i64
  %t1738 = alloca i64
  %t1741 = alloca i64
  %t1742 = alloca i64
  store i64 10, ptr %t1734
  %r1735 = load i64, ptr %t1734
  %r1736 = call i64 @rt_err(i64 %r1735)
  store i64 %r1736, ptr %t1737
  store i64 101, ptr %t1738
  %r1739 = load i64, ptr %t1738
  %r1740 = call i64 @rt_quit(i64 %r1739)
  store i64 %r1740, ptr %t1741
  store i64 0, ptr %t1742
  %r1743 = load i64, ptr %t1742
  ret i64 %r1743
}
define i64 @rt_panic_train(i64 %a45) {
entry:
  %t1744 = alloca i64
  %t1746 = alloca i64
  %t1748 = alloca i64
  %t1751 = alloca i64
  %t1753 = alloca i64
  store i64 %a45, ptr %t1744
  %r1745 = call i64 @rt_m_prefix()
  store i64 %r1745, ptr %t1746
  %r1747 = load i64, ptr %t1744
  store i64 %r1747, ptr %t1748
  %r1749 = load i64, ptr %t1748
  %r1750 = call i64 @rt_err_cstr(i64 %r1749)
  store i64 %r1750, ptr %t1751
  %r1752 = call i64 @rt_die()
  store i64 %r1752, ptr %t1753
  %r1754 = load i64, ptr %t1753
  ret i64 %r1754
}
define i64 @rt_demand(i64 %a46,i64 %a47) {
entry:
  %t1755 = alloca i64
  %t1756 = alloca i64
  %t1758 = alloca i64
  %t1759 = alloca i64
  %t1764 = alloca i64
  %t1771 = alloca i64
  %t1767 = alloca i64
  %t1775 = alloca i64
  %t1778 = alloca i64
  store i64 %a46, ptr %t1755
  store i64 %a47, ptr %t1756
  %r1757 = load i64, ptr %t1755
  store i64 %r1757, ptr %t1758
  store i64 0, ptr %t1759
  %r1760 = load i64, ptr %t1758
  %r1761 = load i64, ptr %t1759
  %r1762 = icmp ne i64 %r1760, %r1761
  %r1763 = zext i1 %r1762 to i64
  store i64 %r1763, ptr %t1764
  %r1765 = load i64, ptr %t1764
  %r1766 = icmp ne i64 %r1765, 0
  store i64 zeroinitializer, ptr %t1767
  br i1 %r1766, label %L1768, label %L1770
L1768:
  store i64 0, ptr %t1771
  %r1772 = load i64, ptr %t1771
  ret i64 %r1772
L1773:
  store i64 0, ptr %t1767
  br label %L1770
L1770:
  %r1774 = load i64, ptr %t1756
  store i64 %r1774, ptr %t1775
  %r1776 = load i64, ptr %t1775
  %r1777 = call i64 @rt_panic_train(i64 %r1776)
  store i64 %r1777, ptr %t1778
  %r1779 = load i64, ptr %t1778
  ret i64 %r1779
}
define i64 @rt_sv_fail() {
entry:
  %t1781 = alloca i64
  %t1783 = alloca i64
  %t1785 = alloca i64
  %r1780 = call i64 @rt_m_prefix()
  store i64 %r1780, ptr %t1781
  %r1782 = call i64 @rt_m_alloc()
  store i64 %r1782, ptr %t1783
  %r1784 = call i64 @rt_die()
  store i64 %r1784, ptr %t1785
  %r1786 = load i64, ptr %t1785
  ret i64 %r1786
}
define i64 @rt_max_word() {
entry:
  %t1787 = alloca i64
  store i64 9223372036854775807, ptr %t1787
  %r1788 = load i64, ptr %t1787
  ret i64 %r1788
}
define i64 @rt_grown_cap(i64 %a48,i64 %a49,i64 %a50) {
entry:
  %t1789 = alloca i64
  %t1790 = alloca i64
  %t1791 = alloca i64
  %t1793 = alloca i64
  %t1795 = alloca i64
  %t1797 = alloca i64
  %t1799 = alloca i64
  %t1804 = alloca i64
  %t1812 = alloca i64
  %t1807 = alloca i64
  %t1818 = alloca i64
  %t1820 = alloca i64
  %t1825 = alloca i64
  %t1829 = alloca i64
  %t1831 = alloca i64
  %t1832 = alloca i64
  %t1836 = alloca i64
  %t1841 = alloca i64
  %t1849 = alloca i64
  %t1844 = alloca i64
  %t1850 = alloca i64
  %t1854 = alloca i64
  %t1857 = alloca i64
  store i64 %a48, ptr %t1789
  store i64 %a49, ptr %t1790
  store i64 %a50, ptr %t1791
  %r1792 = load i64, ptr %t1789
  store i64 %r1792, ptr %t1793
  %r1794 = load i64, ptr %t1793
  store i64 %r1794, ptr %t1795
  %r1796 = load i64, ptr %t1795
  store i64 %r1796, ptr %t1797
  %r1798 = load i64, ptr %t1791
  store i64 %r1798, ptr %t1799
  %r1800 = load i64, ptr %t1797
  %r1801 = load i64, ptr %t1799
  %r1802 = icmp slt i64 %r1800, %r1801
  %r1803 = zext i1 %r1802 to i64
  store i64 %r1803, ptr %t1804
  %r1805 = load i64, ptr %t1804
  %r1806 = icmp ne i64 %r1805, 0
  store i64 zeroinitializer, ptr %t1807
  br i1 %r1806, label %L1808, label %L1810
L1808:
  %r1811 = load i64, ptr %t1791
  store i64 %r1811, ptr %t1812
  %r1813 = load i64, ptr %t1812
  store i64 %r1813, ptr %t1795
  store i64 0, ptr %t1807
  br label %L1810
L1810:
  br label %L1814
L1814:
  %r1817 = load i64, ptr %t1795
  store i64 %r1817, ptr %t1818
  %r1819 = load i64, ptr %t1790
  store i64 %r1819, ptr %t1820
  %r1821 = load i64, ptr %t1818
  %r1822 = load i64, ptr %t1820
  %r1823 = icmp slt i64 %r1821, %r1822
  %r1824 = zext i1 %r1823 to i64
  store i64 %r1824, ptr %t1825
  %r1826 = load i64, ptr %t1825
  %r1827 = icmp ne i64 %r1826, 0
  br i1 %r1827, label %L1815, label %L1816
L1815:
  %r1828 = load i64, ptr %t1795
  store i64 %r1828, ptr %t1829
  %r1830 = call i64 @rt_max_word()
  store i64 %r1830, ptr %t1831
  store i64 2, ptr %t1832
  %r1833 = load i64, ptr %t1831
  %r1834 = load i64, ptr %t1832
  %r1835 = call i64 @rt_wquotient(i64 %r1833, i64 %r1834, i64 7)
  store i64 %r1835, ptr %t1836
  %r1837 = load i64, ptr %t1829
  %r1838 = load i64, ptr %t1836
  %r1839 = icmp sgt i64 %r1837, %r1838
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
  store i64 2, ptr %t1850
  %r1851 = load i64, ptr %t1795
  %r1852 = load i64, ptr %t1850
  %r1853 = call i64 @rt_wmul(i64 %r1851, i64 %r1852, i64 7)
  store i64 %r1853, ptr %t1854
  %r1855 = load i64, ptr %t1854
  store i64 %r1855, ptr %t1795
  br label %L1814
L1816:
  %r1856 = load i64, ptr %t1795
  store i64 %r1856, ptr %t1857
  %r1858 = load i64, ptr %t1857
  ret i64 %r1858
}
define i64 @rt_resize(i64 %a51,i64 %a52) {
entry:
  %t1859 = alloca i64
  %t1860 = alloca i64
  %t1862 = alloca i64
  %t1865 = alloca i64
  %t1870 = alloca i64
  %t1872 = alloca i64
  %t1874 = alloca i64
  %t1875 = alloca i64
  %t1880 = alloca i64
  %t1888 = alloca i64
  %t1883 = alloca i64
  %t1890 = alloca i64
  store i64 %a51, ptr %t1859
  store i64 %a52, ptr %t1860
  %r1861 = load i64, ptr %t1859
  store i64 %r1861, ptr %t1862
  %r1863 = load i64, ptr %t1862
  %r1864 = load i64, ptr %t1860
  store i64 %r1864, ptr %t1865
  %r1866 = load i64, ptr %t1865
  %r1867 = load i64, ptr %t1862
  %r1868 = load i64, ptr %t1865
  %r1869 = call i64 @realloc(i64 %r1867, i64 %r1868)
  store i64 %r1869, ptr %t1870
  %r1871 = load i64, ptr %t1870
  store i64 %r1871, ptr %t1872
  %r1873 = load i64, ptr %t1872
  store i64 %r1873, ptr %t1874
  store i64 0, ptr %t1875
  %r1876 = load i64, ptr %t1874
  %r1877 = load i64, ptr %t1875
  %r1878 = icmp eq i64 %r1876, %r1877
  %r1879 = zext i1 %r1878 to i64
  store i64 %r1879, ptr %t1880
  %r1881 = load i64, ptr %t1880
  %r1882 = icmp ne i64 %r1881, 0
  store i64 zeroinitializer, ptr %t1883
  br i1 %r1882, label %L1884, label %L1886
L1884:
  %r1887 = call i64 @rt_sv_fail()
  store i64 %r1887, ptr %t1888
  store i64 0, ptr %t1883
  br label %L1886
L1886:
  %r1889 = load i64, ptr %t1872
  store i64 %r1889, ptr %t1890
  %r1891 = load i64, ptr %t1890
  ret i64 %r1891
}
define i64 @rt_s_slot(i64 %a53) {
entry:
  %t1892 = alloca i64
  %t1893 = alloca i64
  %t1896 = alloca i64
  %t1898 = alloca i64
  %t1899 = alloca i64
  %t1903 = alloca i64
  %t1907 = alloca i64
  store i64 %a53, ptr %t1892
  store i64 0, ptr %t1893
  %r1894 = load i64, ptr %t1893
  %r1895 = call i64 @rt_st(i64 %r1894)
  store i64 %r1895, ptr %t1896
  %r1897 = load i64, ptr %t1892
  store i64 %r1897, ptr %t1898
  store i64 24, ptr %t1899
  %r1900 = load i64, ptr %t1898
  %r1901 = load i64, ptr %t1899
  %r1902 = call i64 @rt_wmul(i64 %r1900, i64 %r1901, i64 7)
  store i64 %r1902, ptr %t1903
  %r1904 = load i64, ptr %t1896
  %r1905 = load i64, ptr %t1903
  %r1906 = call i64 @rt_wadd(i64 %r1904, i64 %r1905, i64 7)
  store i64 %r1906, ptr %t1907
  %r1908 = load i64, ptr %t1907
  ret i64 %r1908
}
define i64 @rt_sv_handle() {
entry:
  %t1909 = alloca i64
  %t1911 = alloca i64
  %t1914 = alloca i64
  %t1915 = alloca i64
  %t1919 = alloca i64
  %t1922 = alloca i64
  %t1923 = alloca i64
  %t1926 = alloca i64
  %t1927 = alloca i64
  %t1931 = alloca i64
  %t1933 = alloca i64
  %t1935 = alloca i64
  %t1936 = alloca i64
  %t1941 = alloca i64
  %t1949 = alloca i64
  %t1952 = alloca i64
  %t1954 = alloca i64
  %t1955 = alloca i64
  %t1958 = alloca i64
  %t1961 = alloca i64
  %t1962 = alloca i64
  %t1966 = alloca i64
  %t1969 = alloca i64
  %t1971 = alloca i64
  %t1973 = alloca i64
  %t1976 = alloca i64
  %t1978 = alloca i64
  %t1979 = alloca i64
  %t1983 = alloca i64
  %t1985 = alloca i64
  %t1988 = alloca i64
  %t1990 = alloca i64
  %t1991 = alloca i64
  %t1995 = alloca i64
  %t1997 = alloca i64
  %t2000 = alloca i64
  %t2002 = alloca i64
  %t1944 = alloca i64
  %t2005 = alloca i64
  %t2008 = alloca i64
  %t2009 = alloca i64
  %t2012 = alloca i64
  %t2017 = alloca i64
  %t2024 = alloca i64
  %t2027 = alloca i64
  %t2028 = alloca i64
  %t2032 = alloca i64
  %t2034 = alloca i64
  %t2035 = alloca i64
  %t2038 = alloca i64
  %t2039 = alloca i64
  %t2044 = alloca i64
  %t2051 = alloca i64
  %t2047 = alloca i64
  %t2054 = alloca i64
  %t2056 = alloca i64
  %t2057 = alloca i64
  %t2061 = alloca i64
  %t2066 = alloca i64
  %t2074 = alloca i64
  %t2069 = alloca i64
  %t2075 = alloca i64
  %t2077 = alloca i64
  %t2080 = alloca i64
  %t2083 = alloca i64
  %t2084 = alloca i64
  %t2088 = alloca i64
  %t2091 = alloca i64
  %t2094 = alloca i64
  %t2095 = alloca i64
  %t2098 = alloca i64
  %t2101 = alloca i64
  %t2020 = alloca i64
  %t2102 = alloca i64
  %t2105 = alloca i64
  %t2107 = alloca i64
  %t2109 = alloca i64
  %t2112 = alloca i64
  %t2114 = alloca i64
  %t2116 = alloca i64
  %t2118 = alloca i64
  %t2121 = alloca i64
  %t2123 = alloca i64
  %t2124 = alloca i64
  %t2128 = alloca i64
  %t2130 = alloca i64
  %t2133 = alloca i64
  %t2135 = alloca i64
  %t2136 = alloca i64
  %t2140 = alloca i64
  %t2142 = alloca i64
  %t2145 = alloca i64
  %t2146 = alloca i64
  %t2149 = alloca i64
  %t2150 = alloca i64
  %t2154 = alloca i64
  %t2157 = alloca i64
  %t2159 = alloca i64
  store i64 4, ptr %t1909
  %r1910 = load i64, ptr %t1909
  store i64 4, ptr %t1911
  %r1912 = load i64, ptr %t1911
  %r1913 = call i64 @rt_st(i64 %r1912)
  store i64 %r1913, ptr %t1914
  store i64 1, ptr %t1915
  %r1916 = load i64, ptr %t1914
  %r1917 = load i64, ptr %t1915
  %r1918 = call i64 @rt_wadd(i64 %r1916, i64 %r1917, i64 7)
  store i64 %r1918, ptr %t1919
  %r1920 = load i64, ptr %t1919
  %r1921 = call i64 @rt_set_st(i64 %r1910,i64 %r1920)
  store i64 %r1921, ptr %t1922
  store i64 3, ptr %t1923
  %r1924 = load i64, ptr %t1923
  %r1925 = call i64 @rt_st(i64 %r1924)
  store i64 %r1925, ptr %t1926
  store i64 1, ptr %t1927
  %r1928 = load i64, ptr %t1926
  %r1929 = load i64, ptr %t1927
  %r1930 = call i64 @rt_wsub(i64 %r1928, i64 %r1929, i64 7)
  store i64 %r1930, ptr %t1931
  %r1932 = load i64, ptr %t1931
  store i64 %r1932, ptr %t1933
  %r1934 = load i64, ptr %t1933
  store i64 %r1934, ptr %t1935
  store i64 0, ptr %t1936
  %r1937 = load i64, ptr %t1935
  %r1938 = load i64, ptr %t1936
  %r1939 = icmp sge i64 %r1937, %r1938
  %r1940 = zext i1 %r1939 to i64
  store i64 %r1940, ptr %t1941
  %r1942 = load i64, ptr %t1941
  %r1943 = icmp ne i64 %r1942, 0
  store i64 zeroinitializer, ptr %t1944
  br i1 %r1943, label %L1945, label %L1947
L1945:
  %r1948 = load i64, ptr %t1933
  store i64 %r1948, ptr %t1949
  %r1950 = load i64, ptr %t1949
  %r1951 = call i64 @rt_s_slot(i64 %r1950)
  store i64 %r1951, ptr %t1952
  %r1953 = load i64, ptr %t1952
  store i64 %r1953, ptr %t1954
  store i64 3, ptr %t1955
  %r1956 = load i64, ptr %t1955
  %r1957 = load i64, ptr %t1954
  store i64 %r1957, ptr %t1958
  %r1959 = load i64, ptr %t1958
  %r1960 = call i64 @rt_peek(i64 %r1959)
  store i64 %r1960, ptr %t1961
  store i64 1, ptr %t1962
  %r1963 = load i64, ptr %t1961
  %r1964 = load i64, ptr %t1962
  %r1965 = call i64 @rt_wadd(i64 %r1963, i64 %r1964, i64 7)
  store i64 %r1965, ptr %t1966
  %r1967 = load i64, ptr %t1966
  %r1968 = call i64 @rt_set_st(i64 %r1956,i64 %r1967)
  store i64 %r1968, ptr %t1969
  %r1970 = load i64, ptr %t1954
  store i64 %r1970, ptr %t1971
  %r1972 = load i64, ptr %t1971
  store i64 0, ptr %t1973
  %r1974 = load i64, ptr %t1973
  %r1975 = call i64 @rt_poke(i64 %r1972,i64 %r1974)
  store i64 %r1975, ptr %t1976
  %r1977 = load i64, ptr %t1954
  store i64 %r1977, ptr %t1978
  store i64 8, ptr %t1979
  %r1980 = load i64, ptr %t1978
  %r1981 = load i64, ptr %t1979
  %r1982 = call i64 @rt_wadd(i64 %r1980, i64 %r1981, i64 7)
  store i64 %r1982, ptr %t1983
  %r1984 = load i64, ptr %t1983
  store i64 0, ptr %t1985
  %r1986 = load i64, ptr %t1985
  %r1987 = call i64 @rt_poke(i64 %r1984,i64 %r1986)
  store i64 %r1987, ptr %t1988
  %r1989 = load i64, ptr %t1954
  store i64 %r1989, ptr %t1990
  store i64 16, ptr %t1991
  %r1992 = load i64, ptr %t1990
  %r1993 = load i64, ptr %t1991
  %r1994 = call i64 @rt_wadd(i64 %r1992, i64 %r1993, i64 7)
  store i64 %r1994, ptr %t1995
  %r1996 = load i64, ptr %t1995
  store i64 0, ptr %t1997
  %r1998 = load i64, ptr %t1997
  %r1999 = call i64 @rt_poke(i64 %r1996,i64 %r1998)
  store i64 %r1999, ptr %t2000
  %r2001 = load i64, ptr %t1933
  store i64 %r2001, ptr %t2002
  %r2003 = load i64, ptr %t2002
  ret i64 %r2003
L2004:
  store i64 0, ptr %t1944
  br label %L1947
L1947:
  store i64 1, ptr %t2005
  %r2006 = load i64, ptr %t2005
  %r2007 = call i64 @rt_st(i64 %r2006)
  store i64 %r2007, ptr %t2008
  store i64 2, ptr %t2009
  %r2010 = load i64, ptr %t2009
  %r2011 = call i64 @rt_st(i64 %r2010)
  store i64 %r2011, ptr %t2012
  %r2013 = load i64, ptr %t2008
  %r2014 = load i64, ptr %t2012
  %r2015 = icmp eq i64 %r2013, %r2014
  %r2016 = zext i1 %r2015 to i64
  store i64 %r2016, ptr %t2017
  %r2018 = load i64, ptr %t2017
  %r2019 = icmp ne i64 %r2018, 0
  store i64 zeroinitializer, ptr %t2020
  br i1 %r2019, label %L2021, label %L2023
L2021:
  store i64 2, ptr %t2024
  %r2025 = load i64, ptr %t2024
  %r2026 = call i64 @rt_st(i64 %r2025)
  store i64 %r2026, ptr %t2027
  store i64 2, ptr %t2028
  %r2029 = load i64, ptr %t2027
  %r2030 = load i64, ptr %t2028
  %r2031 = call i64 @rt_wmul(i64 %r2029, i64 %r2030, i64 7)
  store i64 %r2031, ptr %t2032
  %r2033 = load i64, ptr %t2032
  store i64 %r2033, ptr %t2034
  store i64 2, ptr %t2035
  %r2036 = load i64, ptr %t2035
  %r2037 = call i64 @rt_st(i64 %r2036)
  store i64 %r2037, ptr %t2038
  store i64 16, ptr %t2039
  %r2040 = load i64, ptr %t2038
  %r2041 = load i64, ptr %t2039
  %r2042 = icmp slt i64 %r2040, %r2041
  %r2043 = zext i1 %r2042 to i64
  store i64 %r2043, ptr %t2044
  %r2045 = load i64, ptr %t2044
  %r2046 = icmp ne i64 %r2045, 0
  store i64 zeroinitializer, ptr %t2047
  br i1 %r2046, label %L2048, label %L2050
L2048:
  store i64 16, ptr %t2051
  %r2052 = load i64, ptr %t2051
  store i64 %r2052, ptr %t2034
  store i64 0, ptr %t2047
  br label %L2050
L2050:
  %r2053 = load i64, ptr %t2034
  store i64 %r2053, ptr %t2054
  %r2055 = call i64 @rt_max_word()
  store i64 %r2055, ptr %t2056
  store i64 24, ptr %t2057
  %r2058 = load i64, ptr %t2056
  %r2059 = load i64, ptr %t2057
  %r2060 = call i64 @rt_wquotient(i64 %r2058, i64 %r2059, i64 7)
  store i64 %r2060, ptr %t2061
  %r2062 = load i64, ptr %t2054
  %r2063 = load i64, ptr %t2061
  %r2064 = icmp sgt i64 %r2062, %r2063
  %r2065 = zext i1 %r2064 to i64
  store i64 %r2065, ptr %t2066
  %r2067 = load i64, ptr %t2066
  %r2068 = icmp ne i64 %r2067, 0
  store i64 zeroinitializer, ptr %t2069
  br i1 %r2068, label %L2070, label %L2072
L2070:
  %r2073 = call i64 @rt_sv_fail()
  store i64 %r2073, ptr %t2074
  store i64 0, ptr %t2069
  br label %L2072
L2072:
  store i64 0, ptr %t2075
  %r2076 = load i64, ptr %t2075
  store i64 0, ptr %t2077
  %r2078 = load i64, ptr %t2077
  %r2079 = call i64 @rt_st(i64 %r2078)
  store i64 %r2079, ptr %t2080
  %r2081 = load i64, ptr %t2080
  %r2082 = load i64, ptr %t2034
  store i64 %r2082, ptr %t2083
  store i64 24, ptr %t2084
  %r2085 = load i64, ptr %t2083
  %r2086 = load i64, ptr %t2084
  %r2087 = call i64 @rt_wmul(i64 %r2085, i64 %r2086, i64 7)
  store i64 %r2087, ptr %t2088
  %r2089 = load i64, ptr %t2088
  %r2090 = call i64 @rt_resize(i64 %r2081,i64 %r2089)
  store i64 %r2090, ptr %t2091
  %r2092 = load i64, ptr %t2091
  %r2093 = call i64 @rt_set_st(i64 %r2076,i64 %r2092)
  store i64 %r2093, ptr %t2094
  store i64 2, ptr %t2095
  %r2096 = load i64, ptr %t2095
  %r2097 = load i64, ptr %t2034
  store i64 %r2097, ptr %t2098
  %r2099 = load i64, ptr %t2098
  %r2100 = call i64 @rt_set_st(i64 %r2096,i64 %r2099)
  store i64 %r2100, ptr %t2101
  store i64 0, ptr %t2020
  br label %L2023
L2023:
  store i64 1, ptr %t2102
  %r2103 = load i64, ptr %t2102
  %r2104 = call i64 @rt_st(i64 %r2103)
  store i64 %r2104, ptr %t2105
  %r2106 = load i64, ptr %t2105
  store i64 %r2106, ptr %t2107
  %r2108 = load i64, ptr %t2107
  store i64 %r2108, ptr %t2109
  %r2110 = load i64, ptr %t2109
  %r2111 = call i64 @rt_s_slot(i64 %r2110)
  store i64 %r2111, ptr %t2112
  %r2113 = load i64, ptr %t2112
  store i64 %r2113, ptr %t2114
  %r2115 = load i64, ptr %t2114
  store i64 %r2115, ptr %t2116
  %r2117 = load i64, ptr %t2116
  store i64 0, ptr %t2118
  %r2119 = load i64, ptr %t2118
  %r2120 = call i64 @rt_poke(i64 %r2117,i64 %r2119)
  store i64 %r2120, ptr %t2121
  %r2122 = load i64, ptr %t2114
  store i64 %r2122, ptr %t2123
  store i64 8, ptr %t2124
  %r2125 = load i64, ptr %t2123
  %r2126 = load i64, ptr %t2124
  %r2127 = call i64 @rt_wadd(i64 %r2125, i64 %r2126, i64 7)
  store i64 %r2127, ptr %t2128
  %r2129 = load i64, ptr %t2128
  store i64 0, ptr %t2130
  %r2131 = load i64, ptr %t2130
  %r2132 = call i64 @rt_poke(i64 %r2129,i64 %r2131)
  store i64 %r2132, ptr %t2133
  %r2134 = load i64, ptr %t2114
  store i64 %r2134, ptr %t2135
  store i64 16, ptr %t2136
  %r2137 = load i64, ptr %t2135
  %r2138 = load i64, ptr %t2136
  %r2139 = call i64 @rt_wadd(i64 %r2137, i64 %r2138, i64 7)
  store i64 %r2139, ptr %t2140
  %r2141 = load i64, ptr %t2140
  store i64 0, ptr %t2142
  %r2143 = load i64, ptr %t2142
  %r2144 = call i64 @rt_poke(i64 %r2141,i64 %r2143)
  store i64 %r2144, ptr %t2145
  store i64 1, ptr %t2146
  %r2147 = load i64, ptr %t2146
  %r2148 = load i64, ptr %t2107
  store i64 %r2148, ptr %t2149
  store i64 1, ptr %t2150
  %r2151 = load i64, ptr %t2149
  %r2152 = load i64, ptr %t2150
  %r2153 = call i64 @rt_wadd(i64 %r2151, i64 %r2152, i64 7)
  store i64 %r2153, ptr %t2154
  %r2155 = load i64, ptr %t2154
  %r2156 = call i64 @rt_set_st(i64 %r2147,i64 %r2155)
  store i64 %r2156, ptr %t2157
  %r2158 = load i64, ptr %t2107
  store i64 %r2158, ptr %t2159
  %r2160 = load i64, ptr %t2159
  ret i64 %r2160
}
define i64 @rt_sv_obj(i64 %a54) {
entry:
  %t2161 = alloca i64
  %t2163 = alloca i64
  %t2164 = alloca i64
  %t2169 = alloca i64
  %t2171 = alloca i64
  %t2177 = alloca i64
  %t2178 = alloca i64
  %t2181 = alloca i64
  %t2186 = alloca i64
  %t2195 = alloca i64
  %t2197 = alloca i64
  %t2199 = alloca i64
  %t2190 = alloca i64
  %t2201 = alloca i64
  %t2204 = alloca i64
  %t2206 = alloca i64
  %t2208 = alloca i64
  %t2209 = alloca i64
  %t2213 = alloca i64
  %t2216 = alloca i64
  %t2217 = alloca i64
  %t2222 = alloca i64
  %t2230 = alloca i64
  %t2232 = alloca i64
  %t2234 = alloca i64
  %t2225 = alloca i64
  %t2236 = alloca i64
  store i64 %a54, ptr %t2161
  %r2162 = load i64, ptr %t2161
  store i64 %r2162, ptr %t2163
  store i64 0, ptr %t2164
  %r2165 = load i64, ptr %t2163
  %r2166 = load i64, ptr %t2164
  %r2167 = icmp slt i64 %r2165, %r2166
  %r2168 = zext i1 %r2167 to i64
  store i64 %r2168, ptr %t2169
  %r2170 = load i64, ptr %t2169
  store i64 %r2170, ptr %t2171
  %r2172 = load i64, ptr %t2171
  %r2173 = icmp ne i64 %r2172, 0
  br i1 %r2173, label %L2175, label %L2174
L2174:
  %r2176 = load i64, ptr %t2161
  store i64 %r2176, ptr %t2177
  store i64 1, ptr %t2178
  %r2179 = load i64, ptr %t2178
  %r2180 = call i64 @rt_st(i64 %r2179)
  store i64 %r2180, ptr %t2181
  %r2182 = load i64, ptr %t2177
  %r2183 = load i64, ptr %t2181
  %r2184 = icmp sge i64 %r2182, %r2183
  %r2185 = zext i1 %r2184 to i64
  store i64 %r2185, ptr %t2186
  %r2187 = load i64, ptr %t2186
  store i64 %r2187, ptr %t2171
  br label %L2175
L2175:
  %r2188 = load i64, ptr %t2171
  %r2189 = icmp ne i64 %r2188, 0
  store i64 zeroinitializer, ptr %t2190
  br i1 %r2189, label %L2191, label %L2193
L2191:
  %r2194 = call i64 @rt_m_prefix()
  store i64 %r2194, ptr %t2195
  %r2196 = call i64 @rt_m_str_range()
  store i64 %r2196, ptr %t2197
  %r2198 = call i64 @rt_die()
  store i64 %r2198, ptr %t2199
  store i64 0, ptr %t2190
  br label %L2193
L2193:
  %r2200 = load i64, ptr %t2161
  store i64 %r2200, ptr %t2201
  %r2202 = load i64, ptr %t2201
  %r2203 = call i64 @rt_s_slot(i64 %r2202)
  store i64 %r2203, ptr %t2204
  %r2205 = load i64, ptr %t2204
  store i64 %r2205, ptr %t2206
  %r2207 = load i64, ptr %t2206
  store i64 %r2207, ptr %t2208
  store i64 8, ptr %t2209
  %r2210 = load i64, ptr %t2208
  %r2211 = load i64, ptr %t2209
  %r2212 = call i64 @rt_wadd(i64 %r2210, i64 %r2211, i64 7)
  store i64 %r2212, ptr %t2213
  %r2214 = load i64, ptr %t2213
  %r2215 = call i64 @rt_peek(i64 %r2214)
  store i64 %r2215, ptr %t2216
  store i64 -1, ptr %t2217
  %r2218 = load i64, ptr %t2216
  %r2219 = load i64, ptr %t2217
  %r2220 = icmp eq i64 %r2218, %r2219
  %r2221 = zext i1 %r2220 to i64
  store i64 %r2221, ptr %t2222
  %r2223 = load i64, ptr %t2222
  %r2224 = icmp ne i64 %r2223, 0
  store i64 zeroinitializer, ptr %t2225
  br i1 %r2224, label %L2226, label %L2228
L2226:
  %r2229 = call i64 @rt_m_prefix()
  store i64 %r2229, ptr %t2230
  %r2231 = call i64 @rt_m_str_freed()
  store i64 %r2231, ptr %t2232
  %r2233 = call i64 @rt_die()
  store i64 %r2233, ptr %t2234
  store i64 0, ptr %t2225
  br label %L2228
L2228:
  %r2235 = load i64, ptr %t2206
  store i64 %r2235, ptr %t2236
  %r2237 = load i64, ptr %t2236
  ret i64 %r2237
}
define i64 @rt_s_reserve(i64 %a55,i64 %a56) {
entry:
  %t2238 = alloca i64
  %t2239 = alloca i64
  %t2241 = alloca i64
  %t2243 = alloca i64
  %t2244 = alloca i64
  %t2248 = alloca i64
  %t2251 = alloca i64
  %t2256 = alloca i64
  %t2264 = alloca i64
  %t2265 = alloca i64
  %t2269 = alloca i64
  %t2272 = alloca i64
  %t2275 = alloca i64
  %t2277 = alloca i64
  %t2280 = alloca i64
  %t2282 = alloca i64
  %t2284 = alloca i64
  %t2285 = alloca i64
  %t2289 = alloca i64
  %t2292 = alloca i64
  %t2293 = alloca i64
  %t2297 = alloca i64
  %t2300 = alloca i64
  %t2303 = alloca i64
  %t2306 = alloca i64
  %t2309 = alloca i64
  %t2311 = alloca i64
  %t2312 = alloca i64
  %t2316 = alloca i64
  %t2319 = alloca i64
  %t2322 = alloca i64
  %t2259 = alloca i64
  store i64 %a55, ptr %t2238
  store i64 %a56, ptr %t2239
  %r2240 = load i64, ptr %t2239
  store i64 %r2240, ptr %t2241
  %r2242 = load i64, ptr %t2238
  store i64 %r2242, ptr %t2243
  store i64 8, ptr %t2244
  %r2245 = load i64, ptr %t2243
  %r2246 = load i64, ptr %t2244
  %r2247 = call i64 @rt_wadd(i64 %r2245, i64 %r2246, i64 7)
  store i64 %r2247, ptr %t2248
  %r2249 = load i64, ptr %t2248
  %r2250 = call i64 @rt_peek(i64 %r2249)
  store i64 %r2250, ptr %t2251
  %r2252 = load i64, ptr %t2241
  %r2253 = load i64, ptr %t2251
  %r2254 = icmp sgt i64 %r2252, %r2253
  %r2255 = zext i1 %r2254 to i64
  store i64 %r2255, ptr %t2256
  %r2257 = load i64, ptr %t2256
  %r2258 = icmp ne i64 %r2257, 0
  store i64 zeroinitializer, ptr %t2259
  br i1 %r2258, label %L2260, label %L2262
L2260:
  %r2263 = load i64, ptr %t2238
  store i64 %r2263, ptr %t2264
  store i64 8, ptr %t2265
  %r2266 = load i64, ptr %t2264
  %r2267 = load i64, ptr %t2265
  %r2268 = call i64 @rt_wadd(i64 %r2266, i64 %r2267, i64 7)
  store i64 %r2268, ptr %t2269
  %r2270 = load i64, ptr %t2269
  %r2271 = call i64 @rt_peek(i64 %r2270)
  store i64 %r2271, ptr %t2272
  %r2273 = load i64, ptr %t2272
  %r2274 = load i64, ptr %t2239
  store i64 %r2274, ptr %t2275
  %r2276 = load i64, ptr %t2275
  store i64 16, ptr %t2277
  %r2278 = load i64, ptr %t2277
  %r2279 = call i64 @rt_grown_cap(i64 %r2273,i64 %r2276,i64 %r2278)
  store i64 %r2279, ptr %t2280
  %r2281 = load i64, ptr %t2280
  store i64 %r2281, ptr %t2282
  %r2283 = load i64, ptr %t2238
  store i64 %r2283, ptr %t2284
  store i64 16, ptr %t2285
  %r2286 = load i64, ptr %t2284
  %r2287 = load i64, ptr %t2285
  %r2288 = call i64 @rt_wadd(i64 %r2286, i64 %r2287, i64 7)
  store i64 %r2288, ptr %t2289
  %r2290 = load i64, ptr %t2289
  %r2291 = load i64, ptr %t2238
  store i64 %r2291, ptr %t2292
  store i64 16, ptr %t2293
  %r2294 = load i64, ptr %t2292
  %r2295 = load i64, ptr %t2293
  %r2296 = call i64 @rt_wadd(i64 %r2294, i64 %r2295, i64 7)
  store i64 %r2296, ptr %t2297
  %r2298 = load i64, ptr %t2297
  %r2299 = call i64 @rt_peek(i64 %r2298)
  store i64 %r2299, ptr %t2300
  %r2301 = load i64, ptr %t2300
  %r2302 = load i64, ptr %t2282
  store i64 %r2302, ptr %t2303
  %r2304 = load i64, ptr %t2303
  %r2305 = call i64 @rt_resize(i64 %r2301,i64 %r2304)
  store i64 %r2305, ptr %t2306
  %r2307 = load i64, ptr %t2306
  %r2308 = call i64 @rt_poke(i64 %r2290,i64 %r2307)
  store i64 %r2308, ptr %t2309
  %r2310 = load i64, ptr %t2238
  store i64 %r2310, ptr %t2311
  store i64 8, ptr %t2312
  %r2313 = load i64, ptr %t2311
  %r2314 = load i64, ptr %t2312
  %r2315 = call i64 @rt_wadd(i64 %r2313, i64 %r2314, i64 7)
  store i64 %r2315, ptr %t2316
  %r2317 = load i64, ptr %t2316
  %r2318 = load i64, ptr %t2282
  store i64 %r2318, ptr %t2319
  %r2320 = load i64, ptr %t2319
  %r2321 = call i64 @rt_poke(i64 %r2317,i64 %r2320)
  store i64 %r2321, ptr %t2322
  store i64 0, ptr %t2259
  br label %L2262
L2262:
  %r2323 = load i64, ptr %t2259
  ret i64 %r2323
}
define i64 @rt_str_free(i64 %a57) {
entry:
  %t2324 = alloca i64
  %t2326 = alloca i64
  %t2327 = alloca i64
  %t2332 = alloca i64
  %t2339 = alloca i64
  %t2335 = alloca i64
  %t2343 = alloca i64
  %t2346 = alloca i64
  %t2348 = alloca i64
  %t2350 = alloca i64
  %t2351 = alloca i64
  %t2355 = alloca i64
  %t2358 = alloca i64
  %t2362 = alloca i64
  %t2363 = alloca i64
  %t2367 = alloca i64
  %t2369 = alloca i64
  %t2372 = alloca i64
  %t2374 = alloca i64
  %t2375 = alloca i64
  %t2379 = alloca i64
  %t2381 = alloca i64
  %t2384 = alloca i64
  %t2386 = alloca i64
  %t2388 = alloca i64
  %t2391 = alloca i64
  %t2392 = alloca i64
  %t2396 = alloca i64
  %t2399 = alloca i64
  %t2400 = alloca i64
  %t2403 = alloca i64
  %t2404 = alloca i64
  %t2408 = alloca i64
  %t2411 = alloca i64
  %t2412 = alloca i64
  %t2414 = alloca i64
  %t2417 = alloca i64
  %t2418 = alloca i64
  %t2422 = alloca i64
  %t2425 = alloca i64
  %t2426 = alloca i64
  store i64 %a57, ptr %t2324
  %r2325 = load i64, ptr %t2324
  store i64 %r2325, ptr %t2326
  store i64 -1, ptr %t2327
  %r2328 = load i64, ptr %t2326
  %r2329 = load i64, ptr %t2327
  %r2330 = icmp eq i64 %r2328, %r2329
  %r2331 = zext i1 %r2330 to i64
  store i64 %r2331, ptr %t2332
  %r2333 = load i64, ptr %t2332
  %r2334 = icmp ne i64 %r2333, 0
  store i64 zeroinitializer, ptr %t2335
  br i1 %r2334, label %L2336, label %L2338
L2336:
  store i64 0, ptr %t2339
  %r2340 = load i64, ptr %t2339
  ret i64 %r2340
L2341:
  store i64 0, ptr %t2335
  br label %L2338
L2338:
  %r2342 = load i64, ptr %t2324
  store i64 %r2342, ptr %t2343
  %r2344 = load i64, ptr %t2343
  %r2345 = call i64 @rt_sv_obj(i64 %r2344)
  store i64 %r2345, ptr %t2346
  %r2347 = load i64, ptr %t2346
  store i64 %r2347, ptr %t2348
  %r2349 = load i64, ptr %t2348
  store i64 %r2349, ptr %t2350
  store i64 16, ptr %t2351
  %r2352 = load i64, ptr %t2350
  %r2353 = load i64, ptr %t2351
  %r2354 = call i64 @rt_wadd(i64 %r2352, i64 %r2353, i64 7)
  store i64 %r2354, ptr %t2355
  %r2356 = load i64, ptr %t2355
  %r2357 = call i64 @rt_peek(i64 %r2356)
  store i64 %r2357, ptr %t2358
  %r2359 = load i64, ptr %t2358
  %r2360 = load i64, ptr %t2358
  call void @free(i64 %r2360)
  %r2361 = load i64, ptr %t2348
  store i64 %r2361, ptr %t2362
  store i64 16, ptr %t2363
  %r2364 = load i64, ptr %t2362
  %r2365 = load i64, ptr %t2363
  %r2366 = call i64 @rt_wadd(i64 %r2364, i64 %r2365, i64 7)
  store i64 %r2366, ptr %t2367
  %r2368 = load i64, ptr %t2367
  store i64 0, ptr %t2369
  %r2370 = load i64, ptr %t2369
  %r2371 = call i64 @rt_poke(i64 %r2368,i64 %r2370)
  store i64 %r2371, ptr %t2372
  %r2373 = load i64, ptr %t2348
  store i64 %r2373, ptr %t2374
  store i64 8, ptr %t2375
  %r2376 = load i64, ptr %t2374
  %r2377 = load i64, ptr %t2375
  %r2378 = call i64 @rt_wadd(i64 %r2376, i64 %r2377, i64 7)
  store i64 %r2378, ptr %t2379
  %r2380 = load i64, ptr %t2379
  store i64 -1, ptr %t2381
  %r2382 = load i64, ptr %t2381
  %r2383 = call i64 @rt_poke(i64 %r2380,i64 %r2382)
  store i64 %r2383, ptr %t2384
  %r2385 = load i64, ptr %t2348
  store i64 %r2385, ptr %t2386
  %r2387 = load i64, ptr %t2386
  store i64 3, ptr %t2388
  %r2389 = load i64, ptr %t2388
  %r2390 = call i64 @rt_st(i64 %r2389)
  store i64 %r2390, ptr %t2391
  store i64 1, ptr %t2392
  %r2393 = load i64, ptr %t2391
  %r2394 = load i64, ptr %t2392
  %r2395 = call i64 @rt_wsub(i64 %r2393, i64 %r2394, i64 7)
  store i64 %r2395, ptr %t2396
  %r2397 = load i64, ptr %t2396
  %r2398 = call i64 @rt_poke(i64 %r2387,i64 %r2397)
  store i64 %r2398, ptr %t2399
  store i64 3, ptr %t2400
  %r2401 = load i64, ptr %t2400
  %r2402 = load i64, ptr %t2324
  store i64 %r2402, ptr %t2403
  store i64 1, ptr %t2404
  %r2405 = load i64, ptr %t2403
  %r2406 = load i64, ptr %t2404
  %r2407 = call i64 @rt_wadd(i64 %r2405, i64 %r2406, i64 7)
  store i64 %r2407, ptr %t2408
  %r2409 = load i64, ptr %t2408
  %r2410 = call i64 @rt_set_st(i64 %r2401,i64 %r2409)
  store i64 %r2410, ptr %t2411
  store i64 4, ptr %t2412
  %r2413 = load i64, ptr %t2412
  store i64 4, ptr %t2414
  %r2415 = load i64, ptr %t2414
  %r2416 = call i64 @rt_st(i64 %r2415)
  store i64 %r2416, ptr %t2417
  store i64 1, ptr %t2418
  %r2419 = load i64, ptr %t2417
  %r2420 = load i64, ptr %t2418
  %r2421 = call i64 @rt_wsub(i64 %r2419, i64 %r2420, i64 7)
  store i64 %r2421, ptr %t2422
  %r2423 = load i64, ptr %t2422
  %r2424 = call i64 @rt_set_st(i64 %r2413,i64 %r2423)
  store i64 %r2424, ptr %t2425
  store i64 0, ptr %t2426
  %r2427 = load i64, ptr %t2426
  ret i64 %r2427
}
define i64 @rt_str_new() {
entry:
  %t2429 = alloca i64
  %r2428 = call i64 @rt_sv_handle()
  store i64 %r2428, ptr %t2429
  %r2430 = load i64, ptr %t2429
  ret i64 %r2430
}
define i64 @rt_str_copy(i64 %a58) {
entry:
  %t2431 = alloca i64
  %t2433 = alloca i64
  %t2436 = alloca i64
  %t2439 = alloca i64
  %t2441 = alloca i64
  %t2443 = alloca i64
  %t2445 = alloca i64
  %t2447 = alloca i64
  %t2448 = alloca i64
  %t2453 = alloca i64
  %t2461 = alloca i64
  %t2464 = alloca i64
  %t2466 = alloca i64
  %t2468 = alloca i64
  %t2471 = alloca i64
  %t2474 = alloca i64
  %t2476 = alloca i64
  %t2477 = alloca i64
  %t2481 = alloca i64
  %t2484 = alloca i64
  %t2487 = alloca i64
  %t2490 = alloca i64
  %t2491 = alloca i64
  %t2495 = alloca i64
  %t2498 = alloca i64
  %t2501 = alloca i64
  %t2507 = alloca i64
  %t2509 = alloca i64
  %t2512 = alloca i64
  %t2515 = alloca i64
  %t2456 = alloca i64
  %t2517 = alloca i64
  store i64 %a58, ptr %t2431
  %r2432 = load i64, ptr %t2431
  store i64 %r2432, ptr %t2433
  %r2434 = load i64, ptr %t2433
  %r2435 = call i64 @rt_sv_obj(i64 %r2434)
  store i64 %r2435, ptr %t2436
  %r2437 = load i64, ptr %t2436
  %r2438 = call i64 @rt_peek(i64 %r2437)
  store i64 %r2438, ptr %t2439
  %r2440 = load i64, ptr %t2439
  store i64 %r2440, ptr %t2441
  %r2442 = call i64 @rt_sv_handle()
  store i64 %r2442, ptr %t2443
  %r2444 = load i64, ptr %t2443
  store i64 %r2444, ptr %t2445
  %r2446 = load i64, ptr %t2441
  store i64 %r2446, ptr %t2447
  store i64 0, ptr %t2448
  %r2449 = load i64, ptr %t2447
  %r2450 = load i64, ptr %t2448
  %r2451 = icmp sgt i64 %r2449, %r2450
  %r2452 = zext i1 %r2451 to i64
  store i64 %r2452, ptr %t2453
  %r2454 = load i64, ptr %t2453
  %r2455 = icmp ne i64 %r2454, 0
  store i64 zeroinitializer, ptr %t2456
  br i1 %r2455, label %L2457, label %L2459
L2457:
  %r2460 = load i64, ptr %t2445
  store i64 %r2460, ptr %t2461
  %r2462 = load i64, ptr %t2461
  %r2463 = call i64 @rt_sv_obj(i64 %r2462)
  store i64 %r2463, ptr %t2464
  %r2465 = load i64, ptr %t2464
  store i64 %r2465, ptr %t2466
  %r2467 = load i64, ptr %t2466
  store i64 %r2467, ptr %t2468
  %r2469 = load i64, ptr %t2468
  %r2470 = load i64, ptr %t2441
  store i64 %r2470, ptr %t2471
  %r2472 = load i64, ptr %t2471
  %r2473 = call i64 @rt_s_reserve(i64 %r2469,i64 %r2472)
  store i64 %r2473, ptr %t2474
  %r2475 = load i64, ptr %t2466
  store i64 %r2475, ptr %t2476
  store i64 16, ptr %t2477
  %r2478 = load i64, ptr %t2476
  %r2479 = load i64, ptr %t2477
  %r2480 = call i64 @rt_wadd(i64 %r2478, i64 %r2479, i64 7)
  store i64 %r2480, ptr %t2481
  %r2482 = load i64, ptr %t2481
  %r2483 = call i64 @rt_peek(i64 %r2482)
  store i64 %r2483, ptr %t2484
  %r2485 = load i64, ptr %t2484
  %r2486 = load i64, ptr %t2431
  store i64 %r2486, ptr %t2487
  %r2488 = load i64, ptr %t2487
  %r2489 = call i64 @rt_sv_obj(i64 %r2488)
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
  %r2500 = load i64, ptr %t2441
  store i64 %r2500, ptr %t2501
  %r2502 = load i64, ptr %t2501
  %r2503 = load i64, ptr %t2484
  %r2504 = load i64, ptr %t2498
  %r2505 = load i64, ptr %t2501
  %r2506 = call i64 @memcpy(i64 %r2503, i64 %r2504, i64 %r2505)
  store i64 %r2506, ptr %t2507
  %r2508 = load i64, ptr %t2466
  store i64 %r2508, ptr %t2509
  %r2510 = load i64, ptr %t2509
  %r2511 = load i64, ptr %t2441
  store i64 %r2511, ptr %t2512
  %r2513 = load i64, ptr %t2512
  %r2514 = call i64 @rt_poke(i64 %r2510,i64 %r2513)
  store i64 %r2514, ptr %t2515
  store i64 0, ptr %t2456
  br label %L2459
L2459:
  %r2516 = load i64, ptr %t2445
  store i64 %r2516, ptr %t2517
  %r2518 = load i64, ptr %t2517
  ret i64 %r2518
}
define i64 @rt_str_push_byte(i64 %a59,i64 %a60) {
entry:
  %t2519 = alloca i64
  %t2520 = alloca i64
  %t2522 = alloca i64
  %t2525 = alloca i64
  %t2527 = alloca i64
  %t2529 = alloca i64
  %t2532 = alloca i64
  %t2534 = alloca i64
  %t2536 = alloca i64
  %t2539 = alloca i64
  %t2540 = alloca i64
  %t2544 = alloca i64
  %t2547 = alloca i64
  %t2549 = alloca i64
  %t2550 = alloca i64
  %t2554 = alloca i64
  %t2557 = alloca i64
  %t2559 = alloca i64
  %t2563 = alloca i64
  %t2566 = alloca i64
  %t2569 = alloca i64
  %t2571 = alloca i64
  %t2574 = alloca i64
  %t2575 = alloca i64
  %t2579 = alloca i64
  %t2582 = alloca i64
  %t2583 = alloca i64
  store i64 %a59, ptr %t2519
  store i64 %a60, ptr %t2520
  %r2521 = load i64, ptr %t2519
  store i64 %r2521, ptr %t2522
  %r2523 = load i64, ptr %t2522
  %r2524 = call i64 @rt_sv_obj(i64 %r2523)
  store i64 %r2524, ptr %t2525
  %r2526 = load i64, ptr %t2525
  store i64 %r2526, ptr %t2527
  %r2528 = load i64, ptr %t2527
  store i64 %r2528, ptr %t2529
  %r2530 = load i64, ptr %t2529
  %r2531 = call i64 @rt_peek(i64 %r2530)
  store i64 %r2531, ptr %t2532
  %r2533 = load i64, ptr %t2532
  store i64 %r2533, ptr %t2534
  %r2535 = load i64, ptr %t2527
  store i64 %r2535, ptr %t2536
  %r2537 = load i64, ptr %t2536
  %r2538 = load i64, ptr %t2534
  store i64 %r2538, ptr %t2539
  store i64 1, ptr %t2540
  %r2541 = load i64, ptr %t2539
  %r2542 = load i64, ptr %t2540
  %r2543 = call i64 @rt_wadd(i64 %r2541, i64 %r2542, i64 7)
  store i64 %r2543, ptr %t2544
  %r2545 = load i64, ptr %t2544
  %r2546 = call i64 @rt_s_reserve(i64 %r2537,i64 %r2545)
  store i64 %r2546, ptr %t2547
  %r2548 = load i64, ptr %t2527
  store i64 %r2548, ptr %t2549
  store i64 16, ptr %t2550
  %r2551 = load i64, ptr %t2549
  %r2552 = load i64, ptr %t2550
  %r2553 = call i64 @rt_wadd(i64 %r2551, i64 %r2552, i64 7)
  store i64 %r2553, ptr %t2554
  %r2555 = load i64, ptr %t2554
  %r2556 = call i64 @rt_peek(i64 %r2555)
  store i64 %r2556, ptr %t2557
  %r2558 = load i64, ptr %t2534
  store i64 %r2558, ptr %t2559
  %r2560 = load i64, ptr %t2557
  %r2561 = load i64, ptr %t2559
  %r2562 = call i64 @rt_wadd(i64 %r2560, i64 %r2561, i64 7)
  store i64 %r2562, ptr %t2563
  %r2564 = load i64, ptr %t2563
  %r2565 = load i64, ptr %t2520
  store i64 %r2565, ptr %t2566
  %r2567 = load i64, ptr %t2566
  %r2568 = call i64 @rt_poke8(i64 %r2564,i64 %r2567)
  store i64 %r2568, ptr %t2569
  %r2570 = load i64, ptr %t2527
  store i64 %r2570, ptr %t2571
  %r2572 = load i64, ptr %t2571
  %r2573 = load i64, ptr %t2534
  store i64 %r2573, ptr %t2574
  store i64 1, ptr %t2575
  %r2576 = load i64, ptr %t2574
  %r2577 = load i64, ptr %t2575
  %r2578 = call i64 @rt_wadd(i64 %r2576, i64 %r2577, i64 7)
  store i64 %r2578, ptr %t2579
  %r2580 = load i64, ptr %t2579
  %r2581 = call i64 @rt_poke(i64 %r2572,i64 %r2580)
  store i64 %r2581, ptr %t2582
  store i64 0, ptr %t2583
  %r2584 = load i64, ptr %t2583
  ret i64 %r2584
}
define i64 @rt_str_push_char(i64 %a61,i64 %a62) {
entry:
  %t2585 = alloca i64
  %t2586 = alloca i64
  %t2588 = alloca i64
  %t2589 = alloca i64
  %t2594 = alloca i64
  %t2602 = alloca i64
  %t2605 = alloca i64
  %t2608 = alloca i64
  %t2610 = alloca i64
  %t2611 = alloca i64
  %t2616 = alloca i64
  %t2624 = alloca i64
  %t2626 = alloca i64
  %t2628 = alloca i64
  %t2629 = alloca i64
  %t2633 = alloca i64
  %t2637 = alloca i64
  %t2640 = alloca i64
  %t2642 = alloca i64
  %t2644 = alloca i64
  %t2646 = alloca i64
  %t2647 = alloca i64
  %t2651 = alloca i64
  %t2655 = alloca i64
  %t2658 = alloca i64
  %t2660 = alloca i64
  %t2661 = alloca i64
  %t2666 = alloca i64
  %t2674 = alloca i64
  %t2676 = alloca i64
  %t2678 = alloca i64
  %t2679 = alloca i64
  %t2683 = alloca i64
  %t2687 = alloca i64
  %t2690 = alloca i64
  %t2692 = alloca i64
  %t2694 = alloca i64
  %t2696 = alloca i64
  %t2697 = alloca i64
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
  %t2728 = alloca i64
  %t2731 = alloca i64
  %t2733 = alloca i64
  %t2735 = alloca i64
  %t2737 = alloca i64
  %t2738 = alloca i64
  %t2742 = alloca i64
  %t2746 = alloca i64
  %t2749 = alloca i64
  %t2751 = alloca i64
  %t2753 = alloca i64
  %t2755 = alloca i64
  %t2756 = alloca i64
  %t2760 = alloca i64
  %t2761 = alloca i64
  %t2765 = alloca i64
  %t2769 = alloca i64
  %t2772 = alloca i64
  %t2774 = alloca i64
  %t2776 = alloca i64
  %t2778 = alloca i64
  %t2779 = alloca i64
  %t2783 = alloca i64
  %t2784 = alloca i64
  %t2788 = alloca i64
  %t2792 = alloca i64
  %t2795 = alloca i64
  %t2797 = alloca i64
  %t2799 = alloca i64
  %t2801 = alloca i64
  %t2802 = alloca i64
  %t2806 = alloca i64
  %t2810 = alloca i64
  %t2813 = alloca i64
  %t2669 = alloca i64
  %t2619 = alloca i64
  %t2597 = alloca i64
  %t2816 = alloca i64
  store i64 %a61, ptr %t2585
  store i64 %a62, ptr %t2586
  %r2587 = load i64, ptr %t2586
  store i64 %r2587, ptr %t2588
  store i64 128, ptr %t2589
  %r2590 = load i64, ptr %t2588
  %r2591 = load i64, ptr %t2589
  %r2592 = icmp slt i64 %r2590, %r2591
  %r2593 = zext i1 %r2592 to i64
  store i64 %r2593, ptr %t2594
  %r2595 = load i64, ptr %t2594
  %r2596 = icmp ne i64 %r2595, 0
  store i64 zeroinitializer, ptr %t2597
  br i1 %r2596, label %L2598, label %L2599
L2598:
  %r2601 = load i64, ptr %t2585
  store i64 %r2601, ptr %t2602
  %r2603 = load i64, ptr %t2602
  %r2604 = load i64, ptr %t2586
  store i64 %r2604, ptr %t2605
  %r2606 = load i64, ptr %t2605
  %r2607 = call i64 @rt_str_push_byte(i64 %r2603,i64 %r2606)
  store i64 %r2607, ptr %t2608
  store i64 0, ptr %t2597
  br label %L2600
L2599:
  %r2609 = load i64, ptr %t2586
  store i64 %r2609, ptr %t2610
  store i64 2048, ptr %t2611
  %r2612 = load i64, ptr %t2610
  %r2613 = load i64, ptr %t2611
  %r2614 = icmp slt i64 %r2612, %r2613
  %r2615 = zext i1 %r2614 to i64
  store i64 %r2615, ptr %t2616
  %r2617 = load i64, ptr %t2616
  %r2618 = icmp ne i64 %r2617, 0
  store i64 zeroinitializer, ptr %t2619
  br i1 %r2618, label %L2620, label %L2621
L2620:
  %r2623 = load i64, ptr %t2585
  store i64 %r2623, ptr %t2624
  %r2625 = load i64, ptr %t2624
  store i64 192, ptr %t2626
  %r2627 = load i64, ptr %t2586
  store i64 %r2627, ptr %t2628
  store i64 64, ptr %t2629
  %r2630 = load i64, ptr %t2628
  %r2631 = load i64, ptr %t2629
  %r2632 = call i64 @rt_wquotient(i64 %r2630, i64 %r2631, i64 7)
  store i64 %r2632, ptr %t2633
  %r2634 = load i64, ptr %t2626
  %r2635 = load i64, ptr %t2633
  %r2636 = call i64 @rt_wadd(i64 %r2634, i64 %r2635, i64 7)
  store i64 %r2636, ptr %t2637
  %r2638 = load i64, ptr %t2637
  %r2639 = call i64 @rt_str_push_byte(i64 %r2625,i64 %r2638)
  store i64 %r2639, ptr %t2640
  %r2641 = load i64, ptr %t2585
  store i64 %r2641, ptr %t2642
  %r2643 = load i64, ptr %t2642
  store i64 128, ptr %t2644
  %r2645 = load i64, ptr %t2586
  store i64 %r2645, ptr %t2646
  store i64 64, ptr %t2647
  %r2648 = load i64, ptr %t2646
  %r2649 = load i64, ptr %t2647
  %r2650 = call i64 @rt_wremainder(i64 %r2648, i64 %r2649, i64 7)
  store i64 %r2650, ptr %t2651
  %r2652 = load i64, ptr %t2644
  %r2653 = load i64, ptr %t2651
  %r2654 = call i64 @rt_wadd(i64 %r2652, i64 %r2653, i64 7)
  store i64 %r2654, ptr %t2655
  %r2656 = load i64, ptr %t2655
  %r2657 = call i64 @rt_str_push_byte(i64 %r2643,i64 %r2656)
  store i64 %r2657, ptr %t2658
  store i64 0, ptr %t2619
  br label %L2622
L2621:
  %r2659 = load i64, ptr %t2586
  store i64 %r2659, ptr %t2660
  store i64 65536, ptr %t2661
  %r2662 = load i64, ptr %t2660
  %r2663 = load i64, ptr %t2661
  %r2664 = icmp slt i64 %r2662, %r2663
  %r2665 = zext i1 %r2664 to i64
  store i64 %r2665, ptr %t2666
  %r2667 = load i64, ptr %t2666
  %r2668 = icmp ne i64 %r2667, 0
  store i64 zeroinitializer, ptr %t2669
  br i1 %r2668, label %L2670, label %L2671
L2670:
  %r2673 = load i64, ptr %t2585
  store i64 %r2673, ptr %t2674
  %r2675 = load i64, ptr %t2674
  store i64 224, ptr %t2676
  %r2677 = load i64, ptr %t2586
  store i64 %r2677, ptr %t2678
  store i64 4096, ptr %t2679
  %r2680 = load i64, ptr %t2678
  %r2681 = load i64, ptr %t2679
  %r2682 = call i64 @rt_wquotient(i64 %r2680, i64 %r2681, i64 7)
  store i64 %r2682, ptr %t2683
  %r2684 = load i64, ptr %t2676
  %r2685 = load i64, ptr %t2683
  %r2686 = call i64 @rt_wadd(i64 %r2684, i64 %r2685, i64 7)
  store i64 %r2686, ptr %t2687
  %r2688 = load i64, ptr %t2687
  %r2689 = call i64 @rt_str_push_byte(i64 %r2675,i64 %r2688)
  store i64 %r2689, ptr %t2690
  %r2691 = load i64, ptr %t2585
  store i64 %r2691, ptr %t2692
  %r2693 = load i64, ptr %t2692
  store i64 128, ptr %t2694
  %r2695 = load i64, ptr %t2586
  store i64 %r2695, ptr %t2696
  store i64 64, ptr %t2697
  %r2698 = load i64, ptr %t2696
  %r2699 = load i64, ptr %t2697
  %r2700 = call i64 @rt_wquotient(i64 %r2698, i64 %r2699, i64 7)
  store i64 %r2700, ptr %t2701
  store i64 64, ptr %t2702
  %r2703 = load i64, ptr %t2701
  %r2704 = load i64, ptr %t2702
  %r2705 = call i64 @rt_wremainder(i64 %r2703, i64 %r2704, i64 7)
  store i64 %r2705, ptr %t2706
  %r2707 = load i64, ptr %t2694
  %r2708 = load i64, ptr %t2706
  %r2709 = call i64 @rt_wadd(i64 %r2707, i64 %r2708, i64 7)
  store i64 %r2709, ptr %t2710
  %r2711 = load i64, ptr %t2710
  %r2712 = call i64 @rt_str_push_byte(i64 %r2693,i64 %r2711)
  store i64 %r2712, ptr %t2713
  %r2714 = load i64, ptr %t2585
  store i64 %r2714, ptr %t2715
  %r2716 = load i64, ptr %t2715
  store i64 128, ptr %t2717
  %r2718 = load i64, ptr %t2586
  store i64 %r2718, ptr %t2719
  store i64 64, ptr %t2720
  %r2721 = load i64, ptr %t2719
  %r2722 = load i64, ptr %t2720
  %r2723 = call i64 @rt_wremainder(i64 %r2721, i64 %r2722, i64 7)
  store i64 %r2723, ptr %t2724
  %r2725 = load i64, ptr %t2717
  %r2726 = load i64, ptr %t2724
  %r2727 = call i64 @rt_wadd(i64 %r2725, i64 %r2726, i64 7)
  store i64 %r2727, ptr %t2728
  %r2729 = load i64, ptr %t2728
  %r2730 = call i64 @rt_str_push_byte(i64 %r2716,i64 %r2729)
  store i64 %r2730, ptr %t2731
  store i64 0, ptr %t2669
  br label %L2672
L2671:
  %r2732 = load i64, ptr %t2585
  store i64 %r2732, ptr %t2733
  %r2734 = load i64, ptr %t2733
  store i64 240, ptr %t2735
  %r2736 = load i64, ptr %t2586
  store i64 %r2736, ptr %t2737
  store i64 262144, ptr %t2738
  %r2739 = load i64, ptr %t2737
  %r2740 = load i64, ptr %t2738
  %r2741 = call i64 @rt_wquotient(i64 %r2739, i64 %r2740, i64 7)
  store i64 %r2741, ptr %t2742
  %r2743 = load i64, ptr %t2735
  %r2744 = load i64, ptr %t2742
  %r2745 = call i64 @rt_wadd(i64 %r2743, i64 %r2744, i64 7)
  store i64 %r2745, ptr %t2746
  %r2747 = load i64, ptr %t2746
  %r2748 = call i64 @rt_str_push_byte(i64 %r2734,i64 %r2747)
  store i64 %r2748, ptr %t2749
  %r2750 = load i64, ptr %t2585
  store i64 %r2750, ptr %t2751
  %r2752 = load i64, ptr %t2751
  store i64 128, ptr %t2753
  %r2754 = load i64, ptr %t2586
  store i64 %r2754, ptr %t2755
  store i64 4096, ptr %t2756
  %r2757 = load i64, ptr %t2755
  %r2758 = load i64, ptr %t2756
  %r2759 = call i64 @rt_wquotient(i64 %r2757, i64 %r2758, i64 7)
  store i64 %r2759, ptr %t2760
  store i64 64, ptr %t2761
  %r2762 = load i64, ptr %t2760
  %r2763 = load i64, ptr %t2761
  %r2764 = call i64 @rt_wremainder(i64 %r2762, i64 %r2763, i64 7)
  store i64 %r2764, ptr %t2765
  %r2766 = load i64, ptr %t2753
  %r2767 = load i64, ptr %t2765
  %r2768 = call i64 @rt_wadd(i64 %r2766, i64 %r2767, i64 7)
  store i64 %r2768, ptr %t2769
  %r2770 = load i64, ptr %t2769
  %r2771 = call i64 @rt_str_push_byte(i64 %r2752,i64 %r2770)
  store i64 %r2771, ptr %t2772
  %r2773 = load i64, ptr %t2585
  store i64 %r2773, ptr %t2774
  %r2775 = load i64, ptr %t2774
  store i64 128, ptr %t2776
  %r2777 = load i64, ptr %t2586
  store i64 %r2777, ptr %t2778
  store i64 64, ptr %t2779
  %r2780 = load i64, ptr %t2778
  %r2781 = load i64, ptr %t2779
  %r2782 = call i64 @rt_wquotient(i64 %r2780, i64 %r2781, i64 7)
  store i64 %r2782, ptr %t2783
  store i64 64, ptr %t2784
  %r2785 = load i64, ptr %t2783
  %r2786 = load i64, ptr %t2784
  %r2787 = call i64 @rt_wremainder(i64 %r2785, i64 %r2786, i64 7)
  store i64 %r2787, ptr %t2788
  %r2789 = load i64, ptr %t2776
  %r2790 = load i64, ptr %t2788
  %r2791 = call i64 @rt_wadd(i64 %r2789, i64 %r2790, i64 7)
  store i64 %r2791, ptr %t2792
  %r2793 = load i64, ptr %t2792
  %r2794 = call i64 @rt_str_push_byte(i64 %r2775,i64 %r2793)
  store i64 %r2794, ptr %t2795
  %r2796 = load i64, ptr %t2585
  store i64 %r2796, ptr %t2797
  %r2798 = load i64, ptr %t2797
  store i64 128, ptr %t2799
  %r2800 = load i64, ptr %t2586
  store i64 %r2800, ptr %t2801
  store i64 64, ptr %t2802
  %r2803 = load i64, ptr %t2801
  %r2804 = load i64, ptr %t2802
  %r2805 = call i64 @rt_wremainder(i64 %r2803, i64 %r2804, i64 7)
  store i64 %r2805, ptr %t2806
  %r2807 = load i64, ptr %t2799
  %r2808 = load i64, ptr %t2806
  %r2809 = call i64 @rt_wadd(i64 %r2807, i64 %r2808, i64 7)
  store i64 %r2809, ptr %t2810
  %r2811 = load i64, ptr %t2810
  %r2812 = call i64 @rt_str_push_byte(i64 %r2798,i64 %r2811)
  store i64 %r2812, ptr %t2813
  store i64 0, ptr %t2669
  br label %L2672
L2672:
  %r2814 = load i64, ptr %t2669
  store i64 %r2814, ptr %t2619
  br label %L2622
L2622:
  %r2815 = load i64, ptr %t2619
  store i64 %r2815, ptr %t2597
  br label %L2600
L2600:
  store i64 0, ptr %t2816
  %r2817 = load i64, ptr %t2816
  ret i64 %r2817
}
define i64 @rt_str_len(i64 %a63) {
entry:
  %t2818 = alloca i64
  %t2820 = alloca i64
  %t2823 = alloca i64
  %t2826 = alloca i64
  store i64 %a63, ptr %t2818
  %r2819 = load i64, ptr %t2818
  store i64 %r2819, ptr %t2820
  %r2821 = load i64, ptr %t2820
  %r2822 = call i64 @rt_sv_obj(i64 %r2821)
  store i64 %r2822, ptr %t2823
  %r2824 = load i64, ptr %t2823
  %r2825 = call i64 @rt_peek(i64 %r2824)
  store i64 %r2825, ptr %t2826
  %r2827 = load i64, ptr %t2826
  ret i64 %r2827
}
define i64 @rt_s_append(i64 %a64,i64 %a65,i64 %a66) {
entry:
  %t2828 = alloca i64
  %t2829 = alloca i64
  %t2830 = alloca i64
  %t2832 = alloca i64
  %t2835 = alloca i64
  %t2837 = alloca i64
  %t2839 = alloca i64
  %t2842 = alloca i64
  %t2844 = alloca i64
  %t2846 = alloca i64
  %t2847 = alloca i64
  %t2852 = alloca i64
  %t2860 = alloca i64
  %t2863 = alloca i64
  %t2865 = alloca i64
  %t2869 = alloca i64
  %t2872 = alloca i64
  %t2874 = alloca i64
  %t2875 = alloca i64
  %t2879 = alloca i64
  %t2882 = alloca i64
  %t2884 = alloca i64
  %t2888 = alloca i64
  %t2891 = alloca i64
  %t2894 = alloca i64
  %t2900 = alloca i64
  %t2855 = alloca i64
  %t2902 = alloca i64
  %t2905 = alloca i64
  %t2907 = alloca i64
  %t2911 = alloca i64
  %t2914 = alloca i64
  store i64 %a64, ptr %t2828
  store i64 %a65, ptr %t2829
  store i64 %a66, ptr %t2830
  %r2831 = load i64, ptr %t2828
  store i64 %r2831, ptr %t2832
  %r2833 = load i64, ptr %t2832
  %r2834 = call i64 @rt_sv_obj(i64 %r2833)
  store i64 %r2834, ptr %t2835
  %r2836 = load i64, ptr %t2835
  store i64 %r2836, ptr %t2837
  %r2838 = load i64, ptr %t2837
  store i64 %r2838, ptr %t2839
  %r2840 = load i64, ptr %t2839
  %r2841 = call i64 @rt_peek(i64 %r2840)
  store i64 %r2841, ptr %t2842
  %r2843 = load i64, ptr %t2842
  store i64 %r2843, ptr %t2844
  %r2845 = load i64, ptr %t2830
  store i64 %r2845, ptr %t2846
  store i64 0, ptr %t2847
  %r2848 = load i64, ptr %t2846
  %r2849 = load i64, ptr %t2847
  %r2850 = icmp sgt i64 %r2848, %r2849
  %r2851 = zext i1 %r2850 to i64
  store i64 %r2851, ptr %t2852
  %r2853 = load i64, ptr %t2852
  %r2854 = icmp ne i64 %r2853, 0
  store i64 zeroinitializer, ptr %t2855
  br i1 %r2854, label %L2856, label %L2858
L2856:
  %r2859 = load i64, ptr %t2837
  store i64 %r2859, ptr %t2860
  %r2861 = load i64, ptr %t2860
  %r2862 = load i64, ptr %t2844
  store i64 %r2862, ptr %t2863
  %r2864 = load i64, ptr %t2830
  store i64 %r2864, ptr %t2865
  %r2866 = load i64, ptr %t2863
  %r2867 = load i64, ptr %t2865
  %r2868 = call i64 @rt_wadd(i64 %r2866, i64 %r2867, i64 7)
  store i64 %r2868, ptr %t2869
  %r2870 = load i64, ptr %t2869
  %r2871 = call i64 @rt_s_reserve(i64 %r2861,i64 %r2870)
  store i64 %r2871, ptr %t2872
  %r2873 = load i64, ptr %t2837
  store i64 %r2873, ptr %t2874
  store i64 16, ptr %t2875
  %r2876 = load i64, ptr %t2874
  %r2877 = load i64, ptr %t2875
  %r2878 = call i64 @rt_wadd(i64 %r2876, i64 %r2877, i64 7)
  store i64 %r2878, ptr %t2879
  %r2880 = load i64, ptr %t2879
  %r2881 = call i64 @rt_peek(i64 %r2880)
  store i64 %r2881, ptr %t2882
  %r2883 = load i64, ptr %t2844
  store i64 %r2883, ptr %t2884
  %r2885 = load i64, ptr %t2882
  %r2886 = load i64, ptr %t2884
  %r2887 = call i64 @rt_wadd(i64 %r2885, i64 %r2886, i64 7)
  store i64 %r2887, ptr %t2888
  %r2889 = load i64, ptr %t2888
  %r2890 = load i64, ptr %t2829
  store i64 %r2890, ptr %t2891
  %r2892 = load i64, ptr %t2891
  %r2893 = load i64, ptr %t2830
  store i64 %r2893, ptr %t2894
  %r2895 = load i64, ptr %t2894
  %r2896 = load i64, ptr %t2888
  %r2897 = load i64, ptr %t2891
  %r2898 = load i64, ptr %t2894
  %r2899 = call i64 @memcpy(i64 %r2896, i64 %r2897, i64 %r2898)
  store i64 %r2899, ptr %t2900
  store i64 0, ptr %t2855
  br label %L2858
L2858:
  %r2901 = load i64, ptr %t2837
  store i64 %r2901, ptr %t2902
  %r2903 = load i64, ptr %t2902
  %r2904 = load i64, ptr %t2844
  store i64 %r2904, ptr %t2905
  %r2906 = load i64, ptr %t2830
  store i64 %r2906, ptr %t2907
  %r2908 = load i64, ptr %t2905
  %r2909 = load i64, ptr %t2907
  %r2910 = call i64 @rt_wadd(i64 %r2908, i64 %r2909, i64 7)
  store i64 %r2910, ptr %t2911
  %r2912 = load i64, ptr %t2911
  %r2913 = call i64 @rt_poke(i64 %r2903,i64 %r2912)
  store i64 %r2913, ptr %t2914
  ret i64 0
}
define i64 @rt_str_push_handle(i64 %a67,i64 %a68) {
entry:
  %t2915 = alloca i64
  %t2916 = alloca i64
  %t2918 = alloca i64
  %t2921 = alloca i64
  %t2924 = alloca i64
  %t2926 = alloca i64
  %t2928 = alloca i64
  %t2931 = alloca i64
  %t2933 = alloca i64
  %t2935 = alloca i64
  %t2938 = alloca i64
  %t2940 = alloca i64
  %t2942 = alloca i64
  %t2943 = alloca i64
  %t2948 = alloca i64
  %t2956 = alloca i64
  %t2959 = alloca i64
  %t2961 = alloca i64
  %t2965 = alloca i64
  %t2968 = alloca i64
  %t2970 = alloca i64
  %t2971 = alloca i64
  %t2975 = alloca i64
  %t2978 = alloca i64
  %t2980 = alloca i64
  %t2984 = alloca i64
  %t2987 = alloca i64
  %t2990 = alloca i64
  %t2991 = alloca i64
  %t2995 = alloca i64
  %t2998 = alloca i64
  %t3001 = alloca i64
  %t3007 = alloca i64
  %t2951 = alloca i64
  %t3009 = alloca i64
  %t3012 = alloca i64
  %t3014 = alloca i64
  %t3018 = alloca i64
  %t3021 = alloca i64
  %t3022 = alloca i64
  store i64 %a67, ptr %t2915
  store i64 %a68, ptr %t2916
  %r2917 = load i64, ptr %t2916
  store i64 %r2917, ptr %t2918
  %r2919 = load i64, ptr %t2918
  %r2920 = call i64 @rt_sv_obj(i64 %r2919)
  store i64 %r2920, ptr %t2921
  %r2922 = load i64, ptr %t2921
  %r2923 = call i64 @rt_peek(i64 %r2922)
  store i64 %r2923, ptr %t2924
  %r2925 = load i64, ptr %t2924
  store i64 %r2925, ptr %t2926
  %r2927 = load i64, ptr %t2915
  store i64 %r2927, ptr %t2928
  %r2929 = load i64, ptr %t2928
  %r2930 = call i64 @rt_sv_obj(i64 %r2929)
  store i64 %r2930, ptr %t2931
  %r2932 = load i64, ptr %t2931
  store i64 %r2932, ptr %t2933
  %r2934 = load i64, ptr %t2933
  store i64 %r2934, ptr %t2935
  %r2936 = load i64, ptr %t2935
  %r2937 = call i64 @rt_peek(i64 %r2936)
  store i64 %r2937, ptr %t2938
  %r2939 = load i64, ptr %t2938
  store i64 %r2939, ptr %t2940
  %r2941 = load i64, ptr %t2926
  store i64 %r2941, ptr %t2942
  store i64 0, ptr %t2943
  %r2944 = load i64, ptr %t2942
  %r2945 = load i64, ptr %t2943
  %r2946 = icmp sgt i64 %r2944, %r2945
  %r2947 = zext i1 %r2946 to i64
  store i64 %r2947, ptr %t2948
  %r2949 = load i64, ptr %t2948
  %r2950 = icmp ne i64 %r2949, 0
  store i64 zeroinitializer, ptr %t2951
  br i1 %r2950, label %L2952, label %L2954
L2952:
  %r2955 = load i64, ptr %t2933
  store i64 %r2955, ptr %t2956
  %r2957 = load i64, ptr %t2956
  %r2958 = load i64, ptr %t2940
  store i64 %r2958, ptr %t2959
  %r2960 = load i64, ptr %t2926
  store i64 %r2960, ptr %t2961
  %r2962 = load i64, ptr %t2959
  %r2963 = load i64, ptr %t2961
  %r2964 = call i64 @rt_wadd(i64 %r2962, i64 %r2963, i64 7)
  store i64 %r2964, ptr %t2965
  %r2966 = load i64, ptr %t2965
  %r2967 = call i64 @rt_s_reserve(i64 %r2957,i64 %r2966)
  store i64 %r2967, ptr %t2968
  %r2969 = load i64, ptr %t2933
  store i64 %r2969, ptr %t2970
  store i64 16, ptr %t2971
  %r2972 = load i64, ptr %t2970
  %r2973 = load i64, ptr %t2971
  %r2974 = call i64 @rt_wadd(i64 %r2972, i64 %r2973, i64 7)
  store i64 %r2974, ptr %t2975
  %r2976 = load i64, ptr %t2975
  %r2977 = call i64 @rt_peek(i64 %r2976)
  store i64 %r2977, ptr %t2978
  %r2979 = load i64, ptr %t2940
  store i64 %r2979, ptr %t2980
  %r2981 = load i64, ptr %t2978
  %r2982 = load i64, ptr %t2980
  %r2983 = call i64 @rt_wadd(i64 %r2981, i64 %r2982, i64 7)
  store i64 %r2983, ptr %t2984
  %r2985 = load i64, ptr %t2984
  %r2986 = load i64, ptr %t2916
  store i64 %r2986, ptr %t2987
  %r2988 = load i64, ptr %t2987
  %r2989 = call i64 @rt_sv_obj(i64 %r2988)
  store i64 %r2989, ptr %t2990
  store i64 16, ptr %t2991
  %r2992 = load i64, ptr %t2990
  %r2993 = load i64, ptr %t2991
  %r2994 = call i64 @rt_wadd(i64 %r2992, i64 %r2993, i64 7)
  store i64 %r2994, ptr %t2995
  %r2996 = load i64, ptr %t2995
  %r2997 = call i64 @rt_peek(i64 %r2996)
  store i64 %r2997, ptr %t2998
  %r2999 = load i64, ptr %t2998
  %r3000 = load i64, ptr %t2926
  store i64 %r3000, ptr %t3001
  %r3002 = load i64, ptr %t3001
  %r3003 = load i64, ptr %t2984
  %r3004 = load i64, ptr %t2998
  %r3005 = load i64, ptr %t3001
  %r3006 = call i64 @memcpy(i64 %r3003, i64 %r3004, i64 %r3005)
  store i64 %r3006, ptr %t3007
  store i64 0, ptr %t2951
  br label %L2954
L2954:
  %r3008 = load i64, ptr %t2933
  store i64 %r3008, ptr %t3009
  %r3010 = load i64, ptr %t3009
  %r3011 = load i64, ptr %t2940
  store i64 %r3011, ptr %t3012
  %r3013 = load i64, ptr %t2926
  store i64 %r3013, ptr %t3014
  %r3015 = load i64, ptr %t3012
  %r3016 = load i64, ptr %t3014
  %r3017 = call i64 @rt_wadd(i64 %r3015, i64 %r3016, i64 7)
  store i64 %r3017, ptr %t3018
  %r3019 = load i64, ptr %t3018
  %r3020 = call i64 @rt_poke(i64 %r3010,i64 %r3019)
  store i64 %r3020, ptr %t3021
  store i64 0, ptr %t3022
  %r3023 = load i64, ptr %t3022
  ret i64 %r3023
}
define i64 @rt_str_push_cstr(i64 %a69,i64 %a70) {
entry:
  %t3024 = alloca i64
  %t3025 = alloca i64
  %t3026 = alloca i64
  %t3028 = alloca i64
  %t3033 = alloca i64
  %t3035 = alloca i64
  %t3039 = alloca i64
  %t3042 = alloca i64
  %t3043 = alloca i64
  %t3048 = alloca i64
  %t3051 = alloca i64
  %t3055 = alloca i64
  %t3058 = alloca i64
  %t3061 = alloca i64
  %t3064 = alloca i64
  %t3067 = alloca i64
  %t3068 = alloca i64
  store i64 %a69, ptr %t3024
  store i64 %a70, ptr %t3025
  store i64 0, ptr %t3026
  %r3027 = load i64, ptr %t3026
  store i64 %r3027, ptr %t3028
  br label %L3029
L3029:
  %r3032 = load i64, ptr %t3025
  store i64 %r3032, ptr %t3033
  %r3034 = load i64, ptr %t3028
  store i64 %r3034, ptr %t3035
  %r3036 = load i64, ptr %t3033
  %r3037 = load i64, ptr %t3035
  %r3038 = call i64 @rt_wadd(i64 %r3036, i64 %r3037, i64 7)
  store i64 %r3038, ptr %t3039
  %r3040 = load i64, ptr %t3039
  %r3041 = call i64 @rt_peek8(i64 %r3040)
  store i64 %r3041, ptr %t3042
  store i64 0, ptr %t3043
  %r3044 = load i64, ptr %t3042
  %r3045 = load i64, ptr %t3043
  %r3046 = icmp ne i64 %r3044, %r3045
  %r3047 = zext i1 %r3046 to i64
  store i64 %r3047, ptr %t3048
  %r3049 = load i64, ptr %t3048
  %r3050 = icmp ne i64 %r3049, 0
  br i1 %r3050, label %L3030, label %L3031
L3030:
  store i64 1, ptr %t3051
  %r3052 = load i64, ptr %t3028
  %r3053 = load i64, ptr %t3051
  %r3054 = call i64 @rt_wadd(i64 %r3052, i64 %r3053, i64 7)
  store i64 %r3054, ptr %t3055
  %r3056 = load i64, ptr %t3055
  store i64 %r3056, ptr %t3028
  br label %L3029
L3031:
  %r3057 = load i64, ptr %t3024
  store i64 %r3057, ptr %t3058
  %r3059 = load i64, ptr %t3058
  %r3060 = load i64, ptr %t3025
  store i64 %r3060, ptr %t3061
  %r3062 = load i64, ptr %t3061
  %r3063 = load i64, ptr %t3028
  store i64 %r3063, ptr %t3064
  %r3065 = load i64, ptr %t3064
  %r3066 = call i64 @rt_s_append(i64 %r3059,i64 %r3062,i64 %r3065)
  store i64 %r3066, ptr %t3067
  store i64 0, ptr %t3068
  %r3069 = load i64, ptr %t3068
  ret i64 %r3069
}
define i64 @rt_push_digits(i64 %a71,i64 %a72) {
entry:
  %t3070 = alloca i64
  %t3071 = alloca i64
  %t3073 = alloca i64
  %t3074 = alloca i64
  %t3079 = alloca i64
  %t3087 = alloca i64
  %t3090 = alloca i64
  %t3091 = alloca i64
  %t3095 = alloca i64
  %t3098 = alloca i64
  %t3082 = alloca i64
  %t3100 = alloca i64
  %t3102 = alloca i64
  %t3104 = alloca i64
  %t3105 = alloca i64
  %t3109 = alloca i64
  %t3113 = alloca i64
  %t3116 = alloca i64
  store i64 %a71, ptr %t3070
  store i64 %a72, ptr %t3071
  %r3072 = load i64, ptr %t3071
  store i64 %r3072, ptr %t3073
  store i64 10, ptr %t3074
  %r3075 = load i64, ptr %t3073
  %r3076 = load i64, ptr %t3074
  %r3077 = icmp sge i64 %r3075, %r3076
  %r3078 = zext i1 %r3077 to i64
  store i64 %r3078, ptr %t3079
  %r3080 = load i64, ptr %t3079
  %r3081 = icmp ne i64 %r3080, 0
  store i64 zeroinitializer, ptr %t3082
  br i1 %r3081, label %L3083, label %L3085
L3083:
  %r3086 = load i64, ptr %t3070
  store i64 %r3086, ptr %t3087
  %r3088 = load i64, ptr %t3087
  %r3089 = load i64, ptr %t3071
  store i64 %r3089, ptr %t3090
  store i64 10, ptr %t3091
  %r3092 = load i64, ptr %t3090
  %r3093 = load i64, ptr %t3091
  %r3094 = call i64 @rt_wquotient(i64 %r3092, i64 %r3093, i64 7)
  store i64 %r3094, ptr %t3095
  %r3096 = load i64, ptr %t3095
  %r3097 = call i64 @rt_push_digits(i64 %r3088,i64 %r3096)
  store i64 %r3097, ptr %t3098
  store i64 0, ptr %t3082
  br label %L3085
L3085:
  %r3099 = load i64, ptr %t3070
  store i64 %r3099, ptr %t3100
  %r3101 = load i64, ptr %t3100
  store i64 48, ptr %t3102
  %r3103 = load i64, ptr %t3071
  store i64 %r3103, ptr %t3104
  store i64 10, ptr %t3105
  %r3106 = load i64, ptr %t3104
  %r3107 = load i64, ptr %t3105
  %r3108 = call i64 @rt_wremainder(i64 %r3106, i64 %r3107, i64 7)
  store i64 %r3108, ptr %t3109
  %r3110 = load i64, ptr %t3102
  %r3111 = load i64, ptr %t3109
  %r3112 = call i64 @rt_wadd(i64 %r3110, i64 %r3111, i64 7)
  store i64 %r3112, ptr %t3113
  %r3114 = load i64, ptr %t3113
  %r3115 = call i64 @rt_str_push_byte(i64 %r3101,i64 %r3114)
  store i64 %r3115, ptr %t3116
  ret i64 0
}
define i64 @rt_push_digits_neg(i64 %a73,i64 %a74) {
entry:
  %t3117 = alloca i64
  %t3118 = alloca i64
  %t3120 = alloca i64
  %t3121 = alloca i64
  %t3126 = alloca i64
  %t3134 = alloca i64
  %t3137 = alloca i64
  %t3138 = alloca i64
  %t3142 = alloca i64
  %t3145 = alloca i64
  %t3129 = alloca i64
  %t3147 = alloca i64
  %t3149 = alloca i64
  %t3151 = alloca i64
  %t3152 = alloca i64
  %t3156 = alloca i64
  %t3160 = alloca i64
  %t3163 = alloca i64
  store i64 %a73, ptr %t3117
  store i64 %a74, ptr %t3118
  %r3119 = load i64, ptr %t3118
  store i64 %r3119, ptr %t3120
  store i64 -10, ptr %t3121
  %r3122 = load i64, ptr %t3120
  %r3123 = load i64, ptr %t3121
  %r3124 = icmp sle i64 %r3122, %r3123
  %r3125 = zext i1 %r3124 to i64
  store i64 %r3125, ptr %t3126
  %r3127 = load i64, ptr %t3126
  %r3128 = icmp ne i64 %r3127, 0
  store i64 zeroinitializer, ptr %t3129
  br i1 %r3128, label %L3130, label %L3132
L3130:
  %r3133 = load i64, ptr %t3117
  store i64 %r3133, ptr %t3134
  %r3135 = load i64, ptr %t3134
  %r3136 = load i64, ptr %t3118
  store i64 %r3136, ptr %t3137
  store i64 10, ptr %t3138
  %r3139 = load i64, ptr %t3137
  %r3140 = load i64, ptr %t3138
  %r3141 = call i64 @rt_wquotient(i64 %r3139, i64 %r3140, i64 7)
  store i64 %r3141, ptr %t3142
  %r3143 = load i64, ptr %t3142
  %r3144 = call i64 @rt_push_digits_neg(i64 %r3135,i64 %r3143)
  store i64 %r3144, ptr %t3145
  store i64 0, ptr %t3129
  br label %L3132
L3132:
  %r3146 = load i64, ptr %t3117
  store i64 %r3146, ptr %t3147
  %r3148 = load i64, ptr %t3147
  store i64 48, ptr %t3149
  %r3150 = load i64, ptr %t3118
  store i64 %r3150, ptr %t3151
  store i64 10, ptr %t3152
  %r3153 = load i64, ptr %t3151
  %r3154 = load i64, ptr %t3152
  %r3155 = call i64 @rt_wremainder(i64 %r3153, i64 %r3154, i64 7)
  store i64 %r3155, ptr %t3156
  %r3157 = load i64, ptr %t3149
  %r3158 = load i64, ptr %t3156
  %r3159 = call i64 @rt_wsub(i64 %r3157, i64 %r3158, i64 7)
  store i64 %r3159, ptr %t3160
  %r3161 = load i64, ptr %t3160
  %r3162 = call i64 @rt_str_push_byte(i64 %r3148,i64 %r3161)
  store i64 %r3162, ptr %t3163
  ret i64 0
}
define i64 @rt_push_digits_unsigned(i64 %a75,i64 %a76) {
entry:
  %t3164 = alloca i64
  %t3165 = alloca i64
  %t3167 = alloca i64
  %t3168 = alloca i64
  %t3173 = alloca i64
  %t3181 = alloca i64
  %t3184 = alloca i64
  %t3187 = alloca i64
  %t3176 = alloca i64
  %t3190 = alloca i64
  %t3194 = alloca i64
  %t3196 = alloca i64
  %t3198 = alloca i64
  %t3202 = alloca i64
  %t3204 = alloca i64
  %t3206 = alloca i64
  %t3209 = alloca i64
  %t3212 = alloca i64
  %t3214 = alloca i64
  %t3216 = alloca i64
  %t3218 = alloca i64
  %t3222 = alloca i64
  %t3225 = alloca i64
  store i64 %a75, ptr %t3164
  store i64 %a76, ptr %t3165
  %r3166 = load i64, ptr %t3165
  store i64 %r3166, ptr %t3167
  store i64 0, ptr %t3168
  %r3169 = load i64, ptr %t3167
  %r3170 = load i64, ptr %t3168
  %r3171 = icmp sge i64 %r3169, %r3170
  %r3172 = zext i1 %r3171 to i64
  store i64 %r3172, ptr %t3173
  %r3174 = load i64, ptr %t3173
  %r3175 = icmp ne i64 %r3174, 0
  store i64 zeroinitializer, ptr %t3176
  br i1 %r3175, label %L3177, label %L3179
L3177:
  %r3180 = load i64, ptr %t3164
  store i64 %r3180, ptr %t3181
  %r3182 = load i64, ptr %t3181
  %r3183 = load i64, ptr %t3165
  store i64 %r3183, ptr %t3184
  %r3185 = load i64, ptr %t3184
  %r3186 = call i64 @rt_push_digits(i64 %r3182,i64 %r3185)
  store i64 %r3186, ptr %t3187
  ret i64 0
L3188:
  store i64 0, ptr %t3176
  br label %L3179
L3179:
  %r3189 = load i64, ptr %t3165
  store i64 %r3189, ptr %t3190
  %r3191 = load i64, ptr %t3190
  %r3192 = load i64, ptr %t3190
  %r3193 = call i64 @tr_udiv10(i64 %r3192)
  store i64 %r3193, ptr %t3194
  %r3195 = load i64, ptr %t3194
  store i64 %r3195, ptr %t3196
  %r3197 = load i64, ptr %t3165
  store i64 %r3197, ptr %t3198
  %r3199 = load i64, ptr %t3198
  %r3200 = load i64, ptr %t3198
  %r3201 = call i64 @tr_urem10(i64 %r3200)
  store i64 %r3201, ptr %t3202
  %r3203 = load i64, ptr %t3202
  store i64 %r3203, ptr %t3204
  %r3205 = load i64, ptr %t3164
  store i64 %r3205, ptr %t3206
  %r3207 = load i64, ptr %t3206
  %r3208 = load i64, ptr %t3196
  store i64 %r3208, ptr %t3209
  %r3210 = load i64, ptr %t3209
  %r3211 = call i64 @rt_push_digits(i64 %r3207,i64 %r3210)
  store i64 %r3211, ptr %t3212
  %r3213 = load i64, ptr %t3164
  store i64 %r3213, ptr %t3214
  %r3215 = load i64, ptr %t3214
  store i64 48, ptr %t3216
  %r3217 = load i64, ptr %t3204
  store i64 %r3217, ptr %t3218
  %r3219 = load i64, ptr %t3216
  %r3220 = load i64, ptr %t3218
  %r3221 = call i64 @rt_wadd(i64 %r3219, i64 %r3220, i64 7)
  store i64 %r3221, ptr %t3222
  %r3223 = load i64, ptr %t3222
  %r3224 = call i64 @rt_str_push_byte(i64 %r3215,i64 %r3223)
  store i64 %r3224, ptr %t3225
  ret i64 0
}
define i64 @rt_str_push_value(i64 %a77,i64 %a78,i64 %a79) {
entry:
  %t3226 = alloca i64
  %t3227 = alloca i64
  %t3228 = alloca i64
  %t3230 = alloca i64
  %t3231 = alloca i64
  %t3236 = alloca i64
  %t3244 = alloca i64
  %t3247 = alloca i64
  %t3250 = alloca i64
  %t3239 = alloca i64
  %t3254 = alloca i64
  %t3255 = alloca i64
  %t3260 = alloca i64
  %t3268 = alloca i64
  %t3271 = alloca i64
  %t3274 = alloca i64
  %t3263 = alloca i64
  %t3278 = alloca i64
  %t3279 = alloca i64
  %t3284 = alloca i64
  %t3292 = alloca i64
  %t3293 = alloca i64
  %t3298 = alloca i64
  %t3306 = alloca i64
  %t3308 = alloca i64
  %t3311 = alloca i64
  %t3313 = alloca i64
  %t3315 = alloca i64
  %t3318 = alloca i64
  %t3320 = alloca i64
  %t3322 = alloca i64
  %t3325 = alloca i64
  %t3327 = alloca i64
  %t3329 = alloca i64
  %t3332 = alloca i64
  %t3334 = alloca i64
  %t3336 = alloca i64
  %t3339 = alloca i64
  %t3341 = alloca i64
  %t3343 = alloca i64
  %t3346 = alloca i64
  %t3348 = alloca i64
  %t3350 = alloca i64
  %t3353 = alloca i64
  %t3355 = alloca i64
  %t3357 = alloca i64
  %t3360 = alloca i64
  %t3362 = alloca i64
  %t3364 = alloca i64
  %t3367 = alloca i64
  %t3301 = alloca i64
  %t3368 = alloca i64
  %t3287 = alloca i64
  %t3372 = alloca i64
  %t3373 = alloca i64
  %t3378 = alloca i64
  %t3386 = alloca i64
  %t3389 = alloca i64
  %t3392 = alloca i64
  %t3393 = alloca i64
  %t3381 = alloca i64
  %t3397 = alloca i64
  %t3398 = alloca i64
  %t3403 = alloca i64
  %t3411 = alloca i64
  %t3413 = alloca i64
  %t3416 = alloca i64
  %t3418 = alloca i64
  %t3421 = alloca i64
  %t3424 = alloca i64
  %t3425 = alloca i64
  %t3406 = alloca i64
  %t3429 = alloca i64
  %t3432 = alloca i64
  %t3435 = alloca i64
  %t3436 = alloca i64
  store i64 %a77, ptr %t3226
  store i64 %a78, ptr %t3227
  store i64 %a79, ptr %t3228
  %r3229 = load i64, ptr %t3227
  store i64 %r3229, ptr %t3230
  store i64 3, ptr %t3231
  %r3232 = load i64, ptr %t3230
  %r3233 = load i64, ptr %t3231
  %r3234 = icmp eq i64 %r3232, %r3233
  %r3235 = zext i1 %r3234 to i64
  store i64 %r3235, ptr %t3236
  %r3237 = load i64, ptr %t3236
  %r3238 = icmp ne i64 %r3237, 0
  store i64 zeroinitializer, ptr %t3239
  br i1 %r3238, label %L3240, label %L3242
L3240:
  %r3243 = load i64, ptr %t3226
  store i64 %r3243, ptr %t3244
  %r3245 = load i64, ptr %t3244
  %r3246 = load i64, ptr %t3228
  store i64 %r3246, ptr %t3247
  %r3248 = load i64, ptr %t3247
  %r3249 = call i64 @rt_str_push_handle(i64 %r3245,i64 %r3248)
  store i64 %r3249, ptr %t3250
  %r3251 = load i64, ptr %t3250
  ret i64 %r3251
L3252:
  store i64 0, ptr %t3239
  br label %L3242
L3242:
  %r3253 = load i64, ptr %t3227
  store i64 %r3253, ptr %t3254
  store i64 2, ptr %t3255
  %r3256 = load i64, ptr %t3254
  %r3257 = load i64, ptr %t3255
  %r3258 = icmp eq i64 %r3256, %r3257
  %r3259 = zext i1 %r3258 to i64
  store i64 %r3259, ptr %t3260
  %r3261 = load i64, ptr %t3260
  %r3262 = icmp ne i64 %r3261, 0
  store i64 zeroinitializer, ptr %t3263
  br i1 %r3262, label %L3264, label %L3266
L3264:
  %r3267 = load i64, ptr %t3226
  store i64 %r3267, ptr %t3268
  %r3269 = load i64, ptr %t3268
  %r3270 = load i64, ptr %t3228
  store i64 %r3270, ptr %t3271
  %r3272 = load i64, ptr %t3271
  %r3273 = call i64 @rt_str_push_char(i64 %r3269,i64 %r3272)
  store i64 %r3273, ptr %t3274
  %r3275 = load i64, ptr %t3274
  ret i64 %r3275
L3276:
  store i64 0, ptr %t3263
  br label %L3266
L3266:
  %r3277 = load i64, ptr %t3227
  store i64 %r3277, ptr %t3278
  store i64 1, ptr %t3279
  %r3280 = load i64, ptr %t3278
  %r3281 = load i64, ptr %t3279
  %r3282 = icmp eq i64 %r3280, %r3281
  %r3283 = zext i1 %r3282 to i64
  store i64 %r3283, ptr %t3284
  %r3285 = load i64, ptr %t3284
  %r3286 = icmp ne i64 %r3285, 0
  store i64 zeroinitializer, ptr %t3287
  br i1 %r3286, label %L3288, label %L3290
L3288:
  %r3291 = load i64, ptr %t3228
  store i64 %r3291, ptr %t3292
  store i64 0, ptr %t3293
  %r3294 = load i64, ptr %t3292
  %r3295 = load i64, ptr %t3293
  %r3296 = icmp ne i64 %r3294, %r3295
  %r3297 = zext i1 %r3296 to i64
  store i64 %r3297, ptr %t3298
  %r3299 = load i64, ptr %t3298
  %r3300 = icmp ne i64 %r3299, 0
  store i64 zeroinitializer, ptr %t3301
  br i1 %r3300, label %L3302, label %L3303
L3302:
  %r3305 = load i64, ptr %t3226
  store i64 %r3305, ptr %t3306
  %r3307 = load i64, ptr %t3306
  store i64 116, ptr %t3308
  %r3309 = load i64, ptr %t3308
  %r3310 = call i64 @rt_str_push_byte(i64 %r3307,i64 %r3309)
  store i64 %r3310, ptr %t3311
  %r3312 = load i64, ptr %t3226
  store i64 %r3312, ptr %t3313
  %r3314 = load i64, ptr %t3313
  store i64 114, ptr %t3315
  %r3316 = load i64, ptr %t3315
  %r3317 = call i64 @rt_str_push_byte(i64 %r3314,i64 %r3316)
  store i64 %r3317, ptr %t3318
  %r3319 = load i64, ptr %t3226
  store i64 %r3319, ptr %t3320
  %r3321 = load i64, ptr %t3320
  store i64 117, ptr %t3322
  %r3323 = load i64, ptr %t3322
  %r3324 = call i64 @rt_str_push_byte(i64 %r3321,i64 %r3323)
  store i64 %r3324, ptr %t3325
  %r3326 = load i64, ptr %t3226
  store i64 %r3326, ptr %t3327
  %r3328 = load i64, ptr %t3327
  store i64 101, ptr %t3329
  %r3330 = load i64, ptr %t3329
  %r3331 = call i64 @rt_str_push_byte(i64 %r3328,i64 %r3330)
  store i64 %r3331, ptr %t3332
  store i64 0, ptr %t3301
  br label %L3304
L3303:
  %r3333 = load i64, ptr %t3226
  store i64 %r3333, ptr %t3334
  %r3335 = load i64, ptr %t3334
  store i64 102, ptr %t3336
  %r3337 = load i64, ptr %t3336
  %r3338 = call i64 @rt_str_push_byte(i64 %r3335,i64 %r3337)
  store i64 %r3338, ptr %t3339
  %r3340 = load i64, ptr %t3226
  store i64 %r3340, ptr %t3341
  %r3342 = load i64, ptr %t3341
  store i64 97, ptr %t3343
  %r3344 = load i64, ptr %t3343
  %r3345 = call i64 @rt_str_push_byte(i64 %r3342,i64 %r3344)
  store i64 %r3345, ptr %t3346
  %r3347 = load i64, ptr %t3226
  store i64 %r3347, ptr %t3348
  %r3349 = load i64, ptr %t3348
  store i64 108, ptr %t3350
  %r3351 = load i64, ptr %t3350
  %r3352 = call i64 @rt_str_push_byte(i64 %r3349,i64 %r3351)
  store i64 %r3352, ptr %t3353
  %r3354 = load i64, ptr %t3226
  store i64 %r3354, ptr %t3355
  %r3356 = load i64, ptr %t3355
  store i64 115, ptr %t3357
  %r3358 = load i64, ptr %t3357
  %r3359 = call i64 @rt_str_push_byte(i64 %r3356,i64 %r3358)
  store i64 %r3359, ptr %t3360
  %r3361 = load i64, ptr %t3226
  store i64 %r3361, ptr %t3362
  %r3363 = load i64, ptr %t3362
  store i64 101, ptr %t3364
  %r3365 = load i64, ptr %t3364
  %r3366 = call i64 @rt_str_push_byte(i64 %r3363,i64 %r3365)
  store i64 %r3366, ptr %t3367
  store i64 0, ptr %t3301
  br label %L3304
L3304:
  store i64 0, ptr %t3368
  %r3369 = load i64, ptr %t3368
  ret i64 %r3369
L3370:
  store i64 0, ptr %t3287
  br label %L3290
L3290:
  %r3371 = load i64, ptr %t3227
  store i64 %r3371, ptr %t3372
  store i64 111, ptr %t3373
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
  %r3385 = load i64, ptr %t3226
  store i64 %r3385, ptr %t3386
  %r3387 = load i64, ptr %t3386
  %r3388 = load i64, ptr %t3228
  store i64 %r3388, ptr %t3389
  %r3390 = load i64, ptr %t3389
  %r3391 = call i64 @rt_push_digits_unsigned(i64 %r3387,i64 %r3390)
  store i64 %r3391, ptr %t3392
  store i64 0, ptr %t3393
  %r3394 = load i64, ptr %t3393
  ret i64 %r3394
L3395:
  store i64 0, ptr %t3381
  br label %L3384
L3384:
  %r3396 = load i64, ptr %t3228
  store i64 %r3396, ptr %t3397
  store i64 0, ptr %t3398
  %r3399 = load i64, ptr %t3397
  %r3400 = load i64, ptr %t3398
  %r3401 = icmp slt i64 %r3399, %r3400
  %r3402 = zext i1 %r3401 to i64
  store i64 %r3402, ptr %t3403
  %r3404 = load i64, ptr %t3403
  %r3405 = icmp ne i64 %r3404, 0
  store i64 zeroinitializer, ptr %t3406
  br i1 %r3405, label %L3407, label %L3409
L3407:
  %r3410 = load i64, ptr %t3226
  store i64 %r3410, ptr %t3411
  %r3412 = load i64, ptr %t3411
  store i64 45, ptr %t3413
  %r3414 = load i64, ptr %t3413
  %r3415 = call i64 @rt_str_push_byte(i64 %r3412,i64 %r3414)
  store i64 %r3415, ptr %t3416
  %r3417 = load i64, ptr %t3226
  store i64 %r3417, ptr %t3418
  %r3419 = load i64, ptr %t3418
  %r3420 = load i64, ptr %t3228
  store i64 %r3420, ptr %t3421
  %r3422 = load i64, ptr %t3421
  %r3423 = call i64 @rt_push_digits_neg(i64 %r3419,i64 %r3422)
  store i64 %r3423, ptr %t3424
  store i64 0, ptr %t3425
  %r3426 = load i64, ptr %t3425
  ret i64 %r3426
L3427:
  store i64 0, ptr %t3406
  br label %L3409
L3409:
  %r3428 = load i64, ptr %t3226
  store i64 %r3428, ptr %t3429
  %r3430 = load i64, ptr %t3429
  %r3431 = load i64, ptr %t3228
  store i64 %r3431, ptr %t3432
  %r3433 = load i64, ptr %t3432
  %r3434 = call i64 @rt_push_digits(i64 %r3430,i64 %r3433)
  store i64 %r3434, ptr %t3435
  store i64 0, ptr %t3436
  %r3437 = load i64, ptr %t3436
  ret i64 %r3437
}
define i64 @rt_str_equal(i64 %a80,i64 %a81) {
entry:
  %t3438 = alloca i64
  %t3439 = alloca i64
  %t3441 = alloca i64
  %t3444 = alloca i64
  %t3446 = alloca i64
  %t3448 = alloca i64
  %t3451 = alloca i64
  %t3453 = alloca i64
  %t3455 = alloca i64
  %t3458 = alloca i64
  %t3460 = alloca i64
  %t3462 = alloca i64
  %t3464 = alloca i64
  %t3467 = alloca i64
  %t3472 = alloca i64
  %t3479 = alloca i64
  %t3475 = alloca i64
  %t3483 = alloca i64
  %t3484 = alloca i64
  %t3489 = alloca i64
  %t3496 = alloca i64
  %t3492 = alloca i64
  %t3500 = alloca i64
  %t3501 = alloca i64
  %t3505 = alloca i64
  %t3508 = alloca i64
  %t3511 = alloca i64
  %t3512 = alloca i64
  %t3516 = alloca i64
  %t3519 = alloca i64
  %t3522 = alloca i64
  %t3529 = alloca i64
  %t3531 = alloca i64
  %t3533 = alloca i64
  %t3534 = alloca i64
  %t3539 = alloca i64
  %t3546 = alloca i64
  %t3542 = alloca i64
  %t3549 = alloca i64
  store i64 %a80, ptr %t3438
  store i64 %a81, ptr %t3439
  %r3440 = load i64, ptr %t3438
  store i64 %r3440, ptr %t3441
  %r3442 = load i64, ptr %t3441
  %r3443 = call i64 @rt_sv_obj(i64 %r3442)
  store i64 %r3443, ptr %t3444
  %r3445 = load i64, ptr %t3444
  store i64 %r3445, ptr %t3446
  %r3447 = load i64, ptr %t3439
  store i64 %r3447, ptr %t3448
  %r3449 = load i64, ptr %t3448
  %r3450 = call i64 @rt_sv_obj(i64 %r3449)
  store i64 %r3450, ptr %t3451
  %r3452 = load i64, ptr %t3451
  store i64 %r3452, ptr %t3453
  %r3454 = load i64, ptr %t3446
  store i64 %r3454, ptr %t3455
  %r3456 = load i64, ptr %t3455
  %r3457 = call i64 @rt_peek(i64 %r3456)
  store i64 %r3457, ptr %t3458
  %r3459 = load i64, ptr %t3458
  store i64 %r3459, ptr %t3460
  %r3461 = load i64, ptr %t3460
  store i64 %r3461, ptr %t3462
  %r3463 = load i64, ptr %t3453
  store i64 %r3463, ptr %t3464
  %r3465 = load i64, ptr %t3464
  %r3466 = call i64 @rt_peek(i64 %r3465)
  store i64 %r3466, ptr %t3467
  %r3468 = load i64, ptr %t3462
  %r3469 = load i64, ptr %t3467
  %r3470 = icmp ne i64 %r3468, %r3469
  %r3471 = zext i1 %r3470 to i64
  store i64 %r3471, ptr %t3472
  %r3473 = load i64, ptr %t3472
  %r3474 = icmp ne i64 %r3473, 0
  store i64 zeroinitializer, ptr %t3475
  br i1 %r3474, label %L3476, label %L3478
L3476:
  store i64 0, ptr %t3479
  %r3480 = load i64, ptr %t3479
  ret i64 %r3480
L3481:
  store i64 0, ptr %t3475
  br label %L3478
L3478:
  %r3482 = load i64, ptr %t3460
  store i64 %r3482, ptr %t3483
  store i64 0, ptr %t3484
  %r3485 = load i64, ptr %t3483
  %r3486 = load i64, ptr %t3484
  %r3487 = icmp eq i64 %r3485, %r3486
  %r3488 = zext i1 %r3487 to i64
  store i64 %r3488, ptr %t3489
  %r3490 = load i64, ptr %t3489
  %r3491 = icmp ne i64 %r3490, 0
  store i64 zeroinitializer, ptr %t3492
  br i1 %r3491, label %L3493, label %L3495
L3493:
  store i64 1, ptr %t3496
  %r3497 = load i64, ptr %t3496
  ret i64 %r3497
L3498:
  store i64 0, ptr %t3492
  br label %L3495
L3495:
  %r3499 = load i64, ptr %t3446
  store i64 %r3499, ptr %t3500
  store i64 16, ptr %t3501
  %r3502 = load i64, ptr %t3500
  %r3503 = load i64, ptr %t3501
  %r3504 = call i64 @rt_wadd(i64 %r3502, i64 %r3503, i64 7)
  store i64 %r3504, ptr %t3505
  %r3506 = load i64, ptr %t3505
  %r3507 = call i64 @rt_peek(i64 %r3506)
  store i64 %r3507, ptr %t3508
  %r3509 = load i64, ptr %t3508
  %r3510 = load i64, ptr %t3453
  store i64 %r3510, ptr %t3511
  store i64 16, ptr %t3512
  %r3513 = load i64, ptr %t3511
  %r3514 = load i64, ptr %t3512
  %r3515 = call i64 @rt_wadd(i64 %r3513, i64 %r3514, i64 7)
  store i64 %r3515, ptr %t3516
  %r3517 = load i64, ptr %t3516
  %r3518 = call i64 @rt_peek(i64 %r3517)
  store i64 %r3518, ptr %t3519
  %r3520 = load i64, ptr %t3519
  %r3521 = load i64, ptr %t3460
  store i64 %r3521, ptr %t3522
  %r3523 = load i64, ptr %t3522
  %r3524 = load i64, ptr %t3508
  %r3525 = load i64, ptr %t3519
  %r3526 = load i64, ptr %t3522
  %r3527 = call i32 @memcmp(i64 %r3524, i64 %r3525, i64 %r3526)
  %r3528 = sext i32 %r3527 to i64
  store i64 %r3528, ptr %t3529
  %r3530 = load i64, ptr %t3529
  store i64 %r3530, ptr %t3531
  %r3532 = load i64, ptr %t3531
  store i64 %r3532, ptr %t3533
  store i64 0, ptr %t3534
  %r3535 = load i64, ptr %t3533
  %r3536 = load i64, ptr %t3534
  %r3537 = icmp eq i64 %r3535, %r3536
  %r3538 = zext i1 %r3537 to i64
  store i64 %r3538, ptr %t3539
  %r3540 = load i64, ptr %t3539
  %r3541 = icmp ne i64 %r3540, 0
  store i64 zeroinitializer, ptr %t3542
  br i1 %r3541, label %L3543, label %L3545
L3543:
  store i64 1, ptr %t3546
  %r3547 = load i64, ptr %t3546
  ret i64 %r3547
L3548:
  store i64 0, ptr %t3542
  br label %L3545
L3545:
  store i64 0, ptr %t3549
  %r3550 = load i64, ptr %t3549
  ret i64 %r3550
}
define i64 @rt_str_say(i64 %a82) {
entry:
  %t3551 = alloca i64
  %t3553 = alloca i64
  %t3556 = alloca i64
  %t3558 = alloca i64
  %t3560 = alloca i64
  %t3563 = alloca i64
  %t3565 = alloca i64
  %t3567 = alloca i64
  %t3568 = alloca i64
  %t3572 = alloca i64
  %t3575 = alloca i64
  %t3577 = alloca i64
  %t3578 = alloca i64
  %t3580 = alloca i64
  %t3585 = alloca i64
  %t3587 = alloca i64
  %t3592 = alloca i64
  %t3596 = alloca i64
  %t3598 = alloca i64
  %t3602 = alloca i64
  %t3605 = alloca i64
  %t3608 = alloca i64
  %t3609 = alloca i64
  %t3613 = alloca i64
  %t3615 = alloca i64
  %t3618 = alloca i64
  %t3619 = alloca i64
  store i64 %a82, ptr %t3551
  %r3552 = load i64, ptr %t3551
  store i64 %r3552, ptr %t3553
  %r3554 = load i64, ptr %t3553
  %r3555 = call i64 @rt_sv_obj(i64 %r3554)
  store i64 %r3555, ptr %t3556
  %r3557 = load i64, ptr %t3556
  store i64 %r3557, ptr %t3558
  %r3559 = load i64, ptr %t3558
  store i64 %r3559, ptr %t3560
  %r3561 = load i64, ptr %t3560
  %r3562 = call i64 @rt_peek(i64 %r3561)
  store i64 %r3562, ptr %t3563
  %r3564 = load i64, ptr %t3563
  store i64 %r3564, ptr %t3565
  %r3566 = load i64, ptr %t3558
  store i64 %r3566, ptr %t3567
  store i64 16, ptr %t3568
  %r3569 = load i64, ptr %t3567
  %r3570 = load i64, ptr %t3568
  %r3571 = call i64 @rt_wadd(i64 %r3569, i64 %r3570, i64 7)
  store i64 %r3571, ptr %t3572
  %r3573 = load i64, ptr %t3572
  %r3574 = call i64 @rt_peek(i64 %r3573)
  store i64 %r3574, ptr %t3575
  %r3576 = load i64, ptr %t3575
  store i64 %r3576, ptr %t3577
  store i64 0, ptr %t3578
  %r3579 = load i64, ptr %t3578
  store i64 %r3579, ptr %t3580
  br label %L3581
L3581:
  %r3584 = load i64, ptr %t3580
  store i64 %r3584, ptr %t3585
  %r3586 = load i64, ptr %t3565
  store i64 %r3586, ptr %t3587
  %r3588 = load i64, ptr %t3585
  %r3589 = load i64, ptr %t3587
  %r3590 = icmp slt i64 %r3588, %r3589
  %r3591 = zext i1 %r3590 to i64
  store i64 %r3591, ptr %t3592
  %r3593 = load i64, ptr %t3592
  %r3594 = icmp ne i64 %r3593, 0
  br i1 %r3594, label %L3582, label %L3583
L3582:
  %r3595 = load i64, ptr %t3577
  store i64 %r3595, ptr %t3596
  %r3597 = load i64, ptr %t3580
  store i64 %r3597, ptr %t3598
  %r3599 = load i64, ptr %t3596
  %r3600 = load i64, ptr %t3598
  %r3601 = call i64 @rt_wadd(i64 %r3599, i64 %r3600, i64 7)
  store i64 %r3601, ptr %t3602
  %r3603 = load i64, ptr %t3602
  %r3604 = call i64 @rt_peek8(i64 %r3603)
  store i64 %r3604, ptr %t3605
  %r3606 = load i64, ptr %t3605
  %r3607 = call i64 @rt_out(i64 %r3606)
  store i64 %r3607, ptr %t3608
  store i64 1, ptr %t3609
  %r3610 = load i64, ptr %t3580
  %r3611 = load i64, ptr %t3609
  %r3612 = call i64 @rt_wadd(i64 %r3610, i64 %r3611, i64 7)
  store i64 %r3612, ptr %t3613
  %r3614 = load i64, ptr %t3613
  store i64 %r3614, ptr %t3580
  br label %L3581
L3583:
  store i64 10, ptr %t3615
  %r3616 = load i64, ptr %t3615
  %r3617 = call i64 @rt_out(i64 %r3616)
  store i64 %r3617, ptr %t3618
  store i64 0, ptr %t3619
  %r3620 = load i64, ptr %t3619
  ret i64 %r3620
}
define i64 @rt_display(i64 %a83,i64 %a84) {
entry:
  %t3621 = alloca i64
  %t3622 = alloca i64
  %t3624 = alloca i64
  %t3626 = alloca i64
  %t3628 = alloca i64
  %t3631 = alloca i64
  %t3634 = alloca i64
  %t3637 = alloca i64
  %t3639 = alloca i64
  %t3642 = alloca i64
  %t3644 = alloca i64
  %t3647 = alloca i64
  %t3648 = alloca i64
  store i64 %a83, ptr %t3621
  store i64 %a84, ptr %t3622
  %r3623 = call i64 @rt_str_new()
  store i64 %r3623, ptr %t3624
  %r3625 = load i64, ptr %t3624
  store i64 %r3625, ptr %t3626
  %r3627 = load i64, ptr %t3626
  store i64 %r3627, ptr %t3628
  %r3629 = load i64, ptr %t3628
  %r3630 = load i64, ptr %t3622
  store i64 %r3630, ptr %t3631
  %r3632 = load i64, ptr %t3631
  %r3633 = load i64, ptr %t3621
  store i64 %r3633, ptr %t3634
  %r3635 = load i64, ptr %t3634
  %r3636 = call i64 @rt_str_push_value(i64 %r3629,i64 %r3632,i64 %r3635)
  store i64 %r3636, ptr %t3637
  %r3638 = load i64, ptr %t3626
  store i64 %r3638, ptr %t3639
  %r3640 = load i64, ptr %t3639
  %r3641 = call i64 @rt_str_say(i64 %r3640)
  store i64 %r3641, ptr %t3642
  %r3643 = load i64, ptr %t3626
  store i64 %r3643, ptr %t3644
  %r3645 = load i64, ptr %t3644
  %r3646 = call i64 @rt_str_free(i64 %r3645)
  store i64 %r3646, ptr %t3647
  store i64 0, ptr %t3648
  %r3649 = load i64, ptr %t3648
  ret i64 %r3649
}
define i64 @rt_v_slot(i64 %a85) {
entry:
  %t3650 = alloca i64
  %t3651 = alloca i64
  %t3654 = alloca i64
  %t3656 = alloca i64
  %t3657 = alloca i64
  %t3661 = alloca i64
  %t3665 = alloca i64
  store i64 %a85, ptr %t3650
  store i64 5, ptr %t3651
  %r3652 = load i64, ptr %t3651
  %r3653 = call i64 @rt_st(i64 %r3652)
  store i64 %r3653, ptr %t3654
  %r3655 = load i64, ptr %t3650
  store i64 %r3655, ptr %t3656
  store i64 32, ptr %t3657
  %r3658 = load i64, ptr %t3656
  %r3659 = load i64, ptr %t3657
  %r3660 = call i64 @rt_wmul(i64 %r3658, i64 %r3659, i64 7)
  store i64 %r3660, ptr %t3661
  %r3662 = load i64, ptr %t3654
  %r3663 = load i64, ptr %t3661
  %r3664 = call i64 @rt_wadd(i64 %r3662, i64 %r3663, i64 7)
  store i64 %r3664, ptr %t3665
  %r3666 = load i64, ptr %t3665
  ret i64 %r3666
}
define i64 @rt_vec_new() {
entry:
  %t3667 = alloca i64
  %t3669 = alloca i64
  %t3672 = alloca i64
  %t3673 = alloca i64
  %t3677 = alloca i64
  %t3680 = alloca i64
  %t3681 = alloca i64
  %t3684 = alloca i64
  %t3685 = alloca i64
  %t3689 = alloca i64
  %t3691 = alloca i64
  %t3693 = alloca i64
  %t3694 = alloca i64
  %t3699 = alloca i64
  %t3707 = alloca i64
  %t3710 = alloca i64
  %t3712 = alloca i64
  %t3713 = alloca i64
  %t3716 = alloca i64
  %t3719 = alloca i64
  %t3720 = alloca i64
  %t3724 = alloca i64
  %t3727 = alloca i64
  %t3729 = alloca i64
  %t3731 = alloca i64
  %t3734 = alloca i64
  %t3736 = alloca i64
  %t3737 = alloca i64
  %t3741 = alloca i64
  %t3743 = alloca i64
  %t3746 = alloca i64
  %t3748 = alloca i64
  %t3749 = alloca i64
  %t3753 = alloca i64
  %t3755 = alloca i64
  %t3758 = alloca i64
  %t3760 = alloca i64
  %t3761 = alloca i64
  %t3765 = alloca i64
  %t3767 = alloca i64
  %t3770 = alloca i64
  %t3772 = alloca i64
  %t3702 = alloca i64
  %t3775 = alloca i64
  %t3778 = alloca i64
  %t3779 = alloca i64
  %t3782 = alloca i64
  %t3787 = alloca i64
  %t3794 = alloca i64
  %t3797 = alloca i64
  %t3798 = alloca i64
  %t3802 = alloca i64
  %t3804 = alloca i64
  %t3805 = alloca i64
  %t3808 = alloca i64
  %t3809 = alloca i64
  %t3814 = alloca i64
  %t3821 = alloca i64
  %t3817 = alloca i64
  %t3824 = alloca i64
  %t3826 = alloca i64
  %t3827 = alloca i64
  %t3831 = alloca i64
  %t3836 = alloca i64
  %t3844 = alloca i64
  %t3839 = alloca i64
  %t3845 = alloca i64
  %t3847 = alloca i64
  %t3850 = alloca i64
  %t3853 = alloca i64
  %t3854 = alloca i64
  %t3858 = alloca i64
  %t3861 = alloca i64
  %t3864 = alloca i64
  %t3865 = alloca i64
  %t3868 = alloca i64
  %t3871 = alloca i64
  %t3790 = alloca i64
  %t3872 = alloca i64
  %t3875 = alloca i64
  %t3877 = alloca i64
  %t3879 = alloca i64
  %t3882 = alloca i64
  %t3884 = alloca i64
  %t3886 = alloca i64
  %t3888 = alloca i64
  %t3891 = alloca i64
  %t3893 = alloca i64
  %t3894 = alloca i64
  %t3898 = alloca i64
  %t3900 = alloca i64
  %t3903 = alloca i64
  %t3905 = alloca i64
  %t3906 = alloca i64
  %t3910 = alloca i64
  %t3912 = alloca i64
  %t3915 = alloca i64
  %t3917 = alloca i64
  %t3918 = alloca i64
  %t3922 = alloca i64
  %t3924 = alloca i64
  %t3927 = alloca i64
  %t3928 = alloca i64
  %t3931 = alloca i64
  %t3932 = alloca i64
  %t3936 = alloca i64
  %t3939 = alloca i64
  %t3941 = alloca i64
  store i64 9, ptr %t3667
  %r3668 = load i64, ptr %t3667
  store i64 9, ptr %t3669
  %r3670 = load i64, ptr %t3669
  %r3671 = call i64 @rt_st(i64 %r3670)
  store i64 %r3671, ptr %t3672
  store i64 1, ptr %t3673
  %r3674 = load i64, ptr %t3672
  %r3675 = load i64, ptr %t3673
  %r3676 = call i64 @rt_wadd(i64 %r3674, i64 %r3675, i64 7)
  store i64 %r3676, ptr %t3677
  %r3678 = load i64, ptr %t3677
  %r3679 = call i64 @rt_set_st(i64 %r3668,i64 %r3678)
  store i64 %r3679, ptr %t3680
  store i64 8, ptr %t3681
  %r3682 = load i64, ptr %t3681
  %r3683 = call i64 @rt_st(i64 %r3682)
  store i64 %r3683, ptr %t3684
  store i64 1, ptr %t3685
  %r3686 = load i64, ptr %t3684
  %r3687 = load i64, ptr %t3685
  %r3688 = call i64 @rt_wsub(i64 %r3686, i64 %r3687, i64 7)
  store i64 %r3688, ptr %t3689
  %r3690 = load i64, ptr %t3689
  store i64 %r3690, ptr %t3691
  %r3692 = load i64, ptr %t3691
  store i64 %r3692, ptr %t3693
  store i64 0, ptr %t3694
  %r3695 = load i64, ptr %t3693
  %r3696 = load i64, ptr %t3694
  %r3697 = icmp sge i64 %r3695, %r3696
  %r3698 = zext i1 %r3697 to i64
  store i64 %r3698, ptr %t3699
  %r3700 = load i64, ptr %t3699
  %r3701 = icmp ne i64 %r3700, 0
  store i64 zeroinitializer, ptr %t3702
  br i1 %r3701, label %L3703, label %L3705
L3703:
  %r3706 = load i64, ptr %t3691
  store i64 %r3706, ptr %t3707
  %r3708 = load i64, ptr %t3707
  %r3709 = call i64 @rt_v_slot(i64 %r3708)
  store i64 %r3709, ptr %t3710
  %r3711 = load i64, ptr %t3710
  store i64 %r3711, ptr %t3712
  store i64 8, ptr %t3713
  %r3714 = load i64, ptr %t3713
  %r3715 = load i64, ptr %t3712
  store i64 %r3715, ptr %t3716
  %r3717 = load i64, ptr %t3716
  %r3718 = call i64 @rt_peek(i64 %r3717)
  store i64 %r3718, ptr %t3719
  store i64 1, ptr %t3720
  %r3721 = load i64, ptr %t3719
  %r3722 = load i64, ptr %t3720
  %r3723 = call i64 @rt_wadd(i64 %r3721, i64 %r3722, i64 7)
  store i64 %r3723, ptr %t3724
  %r3725 = load i64, ptr %t3724
  %r3726 = call i64 @rt_set_st(i64 %r3714,i64 %r3725)
  store i64 %r3726, ptr %t3727
  %r3728 = load i64, ptr %t3712
  store i64 %r3728, ptr %t3729
  %r3730 = load i64, ptr %t3729
  store i64 0, ptr %t3731
  %r3732 = load i64, ptr %t3731
  %r3733 = call i64 @rt_poke(i64 %r3730,i64 %r3732)
  store i64 %r3733, ptr %t3734
  %r3735 = load i64, ptr %t3712
  store i64 %r3735, ptr %t3736
  store i64 8, ptr %t3737
  %r3738 = load i64, ptr %t3736
  %r3739 = load i64, ptr %t3737
  %r3740 = call i64 @rt_wadd(i64 %r3738, i64 %r3739, i64 7)
  store i64 %r3740, ptr %t3741
  %r3742 = load i64, ptr %t3741
  store i64 0, ptr %t3743
  %r3744 = load i64, ptr %t3743
  %r3745 = call i64 @rt_poke(i64 %r3742,i64 %r3744)
  store i64 %r3745, ptr %t3746
  %r3747 = load i64, ptr %t3712
  store i64 %r3747, ptr %t3748
  store i64 16, ptr %t3749
  %r3750 = load i64, ptr %t3748
  %r3751 = load i64, ptr %t3749
  %r3752 = call i64 @rt_wadd(i64 %r3750, i64 %r3751, i64 7)
  store i64 %r3752, ptr %t3753
  %r3754 = load i64, ptr %t3753
  store i64 0, ptr %t3755
  %r3756 = load i64, ptr %t3755
  %r3757 = call i64 @rt_poke(i64 %r3754,i64 %r3756)
  store i64 %r3757, ptr %t3758
  %r3759 = load i64, ptr %t3712
  store i64 %r3759, ptr %t3760
  store i64 24, ptr %t3761
  %r3762 = load i64, ptr %t3760
  %r3763 = load i64, ptr %t3761
  %r3764 = call i64 @rt_wadd(i64 %r3762, i64 %r3763, i64 7)
  store i64 %r3764, ptr %t3765
  %r3766 = load i64, ptr %t3765
  store i64 0, ptr %t3767
  %r3768 = load i64, ptr %t3767
  %r3769 = call i64 @rt_poke(i64 %r3766,i64 %r3768)
  store i64 %r3769, ptr %t3770
  %r3771 = load i64, ptr %t3691
  store i64 %r3771, ptr %t3772
  %r3773 = load i64, ptr %t3772
  ret i64 %r3773
L3774:
  store i64 0, ptr %t3702
  br label %L3705
L3705:
  store i64 6, ptr %t3775
  %r3776 = load i64, ptr %t3775
  %r3777 = call i64 @rt_st(i64 %r3776)
  store i64 %r3777, ptr %t3778
  store i64 7, ptr %t3779
  %r3780 = load i64, ptr %t3779
  %r3781 = call i64 @rt_st(i64 %r3780)
  store i64 %r3781, ptr %t3782
  %r3783 = load i64, ptr %t3778
  %r3784 = load i64, ptr %t3782
  %r3785 = icmp eq i64 %r3783, %r3784
  %r3786 = zext i1 %r3785 to i64
  store i64 %r3786, ptr %t3787
  %r3788 = load i64, ptr %t3787
  %r3789 = icmp ne i64 %r3788, 0
  store i64 zeroinitializer, ptr %t3790
  br i1 %r3789, label %L3791, label %L3793
L3791:
  store i64 7, ptr %t3794
  %r3795 = load i64, ptr %t3794
  %r3796 = call i64 @rt_st(i64 %r3795)
  store i64 %r3796, ptr %t3797
  store i64 2, ptr %t3798
  %r3799 = load i64, ptr %t3797
  %r3800 = load i64, ptr %t3798
  %r3801 = call i64 @rt_wmul(i64 %r3799, i64 %r3800, i64 7)
  store i64 %r3801, ptr %t3802
  %r3803 = load i64, ptr %t3802
  store i64 %r3803, ptr %t3804
  store i64 7, ptr %t3805
  %r3806 = load i64, ptr %t3805
  %r3807 = call i64 @rt_st(i64 %r3806)
  store i64 %r3807, ptr %t3808
  store i64 16, ptr %t3809
  %r3810 = load i64, ptr %t3808
  %r3811 = load i64, ptr %t3809
  %r3812 = icmp slt i64 %r3810, %r3811
  %r3813 = zext i1 %r3812 to i64
  store i64 %r3813, ptr %t3814
  %r3815 = load i64, ptr %t3814
  %r3816 = icmp ne i64 %r3815, 0
  store i64 zeroinitializer, ptr %t3817
  br i1 %r3816, label %L3818, label %L3820
L3818:
  store i64 16, ptr %t3821
  %r3822 = load i64, ptr %t3821
  store i64 %r3822, ptr %t3804
  store i64 0, ptr %t3817
  br label %L3820
L3820:
  %r3823 = load i64, ptr %t3804
  store i64 %r3823, ptr %t3824
  %r3825 = call i64 @rt_max_word()
  store i64 %r3825, ptr %t3826
  store i64 32, ptr %t3827
  %r3828 = load i64, ptr %t3826
  %r3829 = load i64, ptr %t3827
  %r3830 = call i64 @rt_wquotient(i64 %r3828, i64 %r3829, i64 7)
  store i64 %r3830, ptr %t3831
  %r3832 = load i64, ptr %t3824
  %r3833 = load i64, ptr %t3831
  %r3834 = icmp sgt i64 %r3832, %r3833
  %r3835 = zext i1 %r3834 to i64
  store i64 %r3835, ptr %t3836
  %r3837 = load i64, ptr %t3836
  %r3838 = icmp ne i64 %r3837, 0
  store i64 zeroinitializer, ptr %t3839
  br i1 %r3838, label %L3840, label %L3842
L3840:
  %r3843 = call i64 @rt_sv_fail()
  store i64 %r3843, ptr %t3844
  store i64 0, ptr %t3839
  br label %L3842
L3842:
  store i64 5, ptr %t3845
  %r3846 = load i64, ptr %t3845
  store i64 5, ptr %t3847
  %r3848 = load i64, ptr %t3847
  %r3849 = call i64 @rt_st(i64 %r3848)
  store i64 %r3849, ptr %t3850
  %r3851 = load i64, ptr %t3850
  %r3852 = load i64, ptr %t3804
  store i64 %r3852, ptr %t3853
  store i64 32, ptr %t3854
  %r3855 = load i64, ptr %t3853
  %r3856 = load i64, ptr %t3854
  %r3857 = call i64 @rt_wmul(i64 %r3855, i64 %r3856, i64 7)
  store i64 %r3857, ptr %t3858
  %r3859 = load i64, ptr %t3858
  %r3860 = call i64 @rt_resize(i64 %r3851,i64 %r3859)
  store i64 %r3860, ptr %t3861
  %r3862 = load i64, ptr %t3861
  %r3863 = call i64 @rt_set_st(i64 %r3846,i64 %r3862)
  store i64 %r3863, ptr %t3864
  store i64 7, ptr %t3865
  %r3866 = load i64, ptr %t3865
  %r3867 = load i64, ptr %t3804
  store i64 %r3867, ptr %t3868
  %r3869 = load i64, ptr %t3868
  %r3870 = call i64 @rt_set_st(i64 %r3866,i64 %r3869)
  store i64 %r3870, ptr %t3871
  store i64 0, ptr %t3790
  br label %L3793
L3793:
  store i64 6, ptr %t3872
  %r3873 = load i64, ptr %t3872
  %r3874 = call i64 @rt_st(i64 %r3873)
  store i64 %r3874, ptr %t3875
  %r3876 = load i64, ptr %t3875
  store i64 %r3876, ptr %t3877
  %r3878 = load i64, ptr %t3877
  store i64 %r3878, ptr %t3879
  %r3880 = load i64, ptr %t3879
  %r3881 = call i64 @rt_v_slot(i64 %r3880)
  store i64 %r3881, ptr %t3882
  %r3883 = load i64, ptr %t3882
  store i64 %r3883, ptr %t3884
  %r3885 = load i64, ptr %t3884
  store i64 %r3885, ptr %t3886
  %r3887 = load i64, ptr %t3886
  store i64 0, ptr %t3888
  %r3889 = load i64, ptr %t3888
  %r3890 = call i64 @rt_poke(i64 %r3887,i64 %r3889)
  store i64 %r3890, ptr %t3891
  %r3892 = load i64, ptr %t3884
  store i64 %r3892, ptr %t3893
  store i64 8, ptr %t3894
  %r3895 = load i64, ptr %t3893
  %r3896 = load i64, ptr %t3894
  %r3897 = call i64 @rt_wadd(i64 %r3895, i64 %r3896, i64 7)
  store i64 %r3897, ptr %t3898
  %r3899 = load i64, ptr %t3898
  store i64 0, ptr %t3900
  %r3901 = load i64, ptr %t3900
  %r3902 = call i64 @rt_poke(i64 %r3899,i64 %r3901)
  store i64 %r3902, ptr %t3903
  %r3904 = load i64, ptr %t3884
  store i64 %r3904, ptr %t3905
  store i64 16, ptr %t3906
  %r3907 = load i64, ptr %t3905
  %r3908 = load i64, ptr %t3906
  %r3909 = call i64 @rt_wadd(i64 %r3907, i64 %r3908, i64 7)
  store i64 %r3909, ptr %t3910
  %r3911 = load i64, ptr %t3910
  store i64 0, ptr %t3912
  %r3913 = load i64, ptr %t3912
  %r3914 = call i64 @rt_poke(i64 %r3911,i64 %r3913)
  store i64 %r3914, ptr %t3915
  %r3916 = load i64, ptr %t3884
  store i64 %r3916, ptr %t3917
  store i64 24, ptr %t3918
  %r3919 = load i64, ptr %t3917
  %r3920 = load i64, ptr %t3918
  %r3921 = call i64 @rt_wadd(i64 %r3919, i64 %r3920, i64 7)
  store i64 %r3921, ptr %t3922
  %r3923 = load i64, ptr %t3922
  store i64 0, ptr %t3924
  %r3925 = load i64, ptr %t3924
  %r3926 = call i64 @rt_poke(i64 %r3923,i64 %r3925)
  store i64 %r3926, ptr %t3927
  store i64 6, ptr %t3928
  %r3929 = load i64, ptr %t3928
  %r3930 = load i64, ptr %t3877
  store i64 %r3930, ptr %t3931
  store i64 1, ptr %t3932
  %r3933 = load i64, ptr %t3931
  %r3934 = load i64, ptr %t3932
  %r3935 = call i64 @rt_wadd(i64 %r3933, i64 %r3934, i64 7)
  store i64 %r3935, ptr %t3936
  %r3937 = load i64, ptr %t3936
  %r3938 = call i64 @rt_set_st(i64 %r3929,i64 %r3937)
  store i64 %r3938, ptr %t3939
  %r3940 = load i64, ptr %t3877
  store i64 %r3940, ptr %t3941
  %r3942 = load i64, ptr %t3941
  ret i64 %r3942
}
define i64 @rt_vec_obj(i64 %a86) {
entry:
  %t3943 = alloca i64
  %t3945 = alloca i64
  %t3946 = alloca i64
  %t3951 = alloca i64
  %t3953 = alloca i64
  %t3959 = alloca i64
  %t3960 = alloca i64
  %t3963 = alloca i64
  %t3968 = alloca i64
  %t3977 = alloca i64
  %t3979 = alloca i64
  %t3981 = alloca i64
  %t3972 = alloca i64
  %t3983 = alloca i64
  %t3986 = alloca i64
  %t3988 = alloca i64
  %t3990 = alloca i64
  %t3991 = alloca i64
  %t3995 = alloca i64
  %t3998 = alloca i64
  %t3999 = alloca i64
  %t4004 = alloca i64
  %t4012 = alloca i64
  %t4014 = alloca i64
  %t4016 = alloca i64
  %t4007 = alloca i64
  %t4018 = alloca i64
  store i64 %a86, ptr %t3943
  %r3944 = load i64, ptr %t3943
  store i64 %r3944, ptr %t3945
  store i64 0, ptr %t3946
  %r3947 = load i64, ptr %t3945
  %r3948 = load i64, ptr %t3946
  %r3949 = icmp slt i64 %r3947, %r3948
  %r3950 = zext i1 %r3949 to i64
  store i64 %r3950, ptr %t3951
  %r3952 = load i64, ptr %t3951
  store i64 %r3952, ptr %t3953
  %r3954 = load i64, ptr %t3953
  %r3955 = icmp ne i64 %r3954, 0
  br i1 %r3955, label %L3957, label %L3956
L3956:
  %r3958 = load i64, ptr %t3943
  store i64 %r3958, ptr %t3959
  store i64 6, ptr %t3960
  %r3961 = load i64, ptr %t3960
  %r3962 = call i64 @rt_st(i64 %r3961)
  store i64 %r3962, ptr %t3963
  %r3964 = load i64, ptr %t3959
  %r3965 = load i64, ptr %t3963
  %r3966 = icmp sge i64 %r3964, %r3965
  %r3967 = zext i1 %r3966 to i64
  store i64 %r3967, ptr %t3968
  %r3969 = load i64, ptr %t3968
  store i64 %r3969, ptr %t3953
  br label %L3957
L3957:
  %r3970 = load i64, ptr %t3953
  %r3971 = icmp ne i64 %r3970, 0
  store i64 zeroinitializer, ptr %t3972
  br i1 %r3971, label %L3973, label %L3975
L3973:
  %r3976 = call i64 @rt_m_prefix()
  store i64 %r3976, ptr %t3977
  %r3978 = call i64 @rt_m_vec_range()
  store i64 %r3978, ptr %t3979
  %r3980 = call i64 @rt_die()
  store i64 %r3980, ptr %t3981
  store i64 0, ptr %t3972
  br label %L3975
L3975:
  %r3982 = load i64, ptr %t3943
  store i64 %r3982, ptr %t3983
  %r3984 = load i64, ptr %t3983
  %r3985 = call i64 @rt_v_slot(i64 %r3984)
  store i64 %r3985, ptr %t3986
  %r3987 = load i64, ptr %t3986
  store i64 %r3987, ptr %t3988
  %r3989 = load i64, ptr %t3988
  store i64 %r3989, ptr %t3990
  store i64 8, ptr %t3991
  %r3992 = load i64, ptr %t3990
  %r3993 = load i64, ptr %t3991
  %r3994 = call i64 @rt_wadd(i64 %r3992, i64 %r3993, i64 7)
  store i64 %r3994, ptr %t3995
  %r3996 = load i64, ptr %t3995
  %r3997 = call i64 @rt_peek(i64 %r3996)
  store i64 %r3997, ptr %t3998
  store i64 -1, ptr %t3999
  %r4000 = load i64, ptr %t3998
  %r4001 = load i64, ptr %t3999
  %r4002 = icmp eq i64 %r4000, %r4001
  %r4003 = zext i1 %r4002 to i64
  store i64 %r4003, ptr %t4004
  %r4005 = load i64, ptr %t4004
  %r4006 = icmp ne i64 %r4005, 0
  store i64 zeroinitializer, ptr %t4007
  br i1 %r4006, label %L4008, label %L4010
L4008:
  %r4011 = call i64 @rt_m_prefix()
  store i64 %r4011, ptr %t4012
  %r4013 = call i64 @rt_m_vec_freed()
  store i64 %r4013, ptr %t4014
  %r4015 = call i64 @rt_die()
  store i64 %r4015, ptr %t4016
  store i64 0, ptr %t4007
  br label %L4010
L4010:
  %r4017 = load i64, ptr %t3988
  store i64 %r4017, ptr %t4018
  %r4019 = load i64, ptr %t4018
  ret i64 %r4019
}
define i64 @rt_vec_drop_elem(i64 %a87,i64 %a88) {
entry:
  %t4020 = alloca i64
  %t4021 = alloca i64
  %t4023 = alloca i64
  %t4024 = alloca i64
  %t4029 = alloca i64
  %t4037 = alloca i64
  %t4040 = alloca i64
  %t4042 = alloca i64
  %t4043 = alloca i64
  %t4048 = alloca i64
  %t4056 = alloca i64
  %t4059 = alloca i64
  %t4061 = alloca i64
  %t4062 = alloca i64
  %t4067 = alloca i64
  %t4074 = alloca i64
  %t4077 = alloca i64
  %t4078 = alloca i64
  %t4083 = alloca i64
  %t4091 = alloca i64
  %t4093 = alloca i64
  %t4095 = alloca i64
  %t4086 = alloca i64
  %t4096 = alloca i64
  %t4099 = alloca i64
  %t4102 = alloca i64
  %t4105 = alloca i64
  %t4070 = alloca i64
  %t4051 = alloca i64
  %t4032 = alloca i64
  store i64 %a87, ptr %t4020
  store i64 %a88, ptr %t4021
  %r4022 = load i64, ptr %t4020
  store i64 %r4022, ptr %t4023
  store i64 3, ptr %t4024
  %r4025 = load i64, ptr %t4023
  %r4026 = load i64, ptr %t4024
  %r4027 = icmp eq i64 %r4025, %r4026
  %r4028 = zext i1 %r4027 to i64
  store i64 %r4028, ptr %t4029
  %r4030 = load i64, ptr %t4029
  %r4031 = icmp ne i64 %r4030, 0
  store i64 zeroinitializer, ptr %t4032
  br i1 %r4031, label %L4033, label %L4034
L4033:
  %r4036 = load i64, ptr %t4021
  store i64 %r4036, ptr %t4037
  %r4038 = load i64, ptr %t4037
  %r4039 = call i64 @rt_str_free(i64 %r4038)
  store i64 %r4039, ptr %t4040
  store i64 0, ptr %t4032
  br label %L4035
L4034:
  %r4041 = load i64, ptr %t4020
  store i64 %r4041, ptr %t4042
  store i64 1000000, ptr %t4043
  %r4044 = load i64, ptr %t4042
  %r4045 = load i64, ptr %t4043
  %r4046 = icmp sge i64 %r4044, %r4045
  %r4047 = zext i1 %r4046 to i64
  store i64 %r4047, ptr %t4048
  %r4049 = load i64, ptr %t4048
  %r4050 = icmp ne i64 %r4049, 0
  store i64 zeroinitializer, ptr %t4051
  br i1 %r4050, label %L4052, label %L4053
L4052:
  %r4055 = load i64, ptr %t4021
  store i64 %r4055, ptr %t4056
  %r4057 = load i64, ptr %t4056
  %r4058 = call i64 @rt_vec_free(i64 %r4057)
  store i64 %r4058, ptr %t4059
  store i64 0, ptr %t4051
  br label %L4054
L4053:
  %r4060 = load i64, ptr %t4020
  store i64 %r4060, ptr %t4061
  store i64 1000, ptr %t4062
  %r4063 = load i64, ptr %t4061
  %r4064 = load i64, ptr %t4062
  %r4065 = icmp sge i64 %r4063, %r4064
  %r4066 = zext i1 %r4065 to i64
  store i64 %r4066, ptr %t4067
  %r4068 = load i64, ptr %t4067
  %r4069 = icmp ne i64 %r4068, 0
  store i64 zeroinitializer, ptr %t4070
  br i1 %r4069, label %L4071, label %L4073
L4071:
  store i64 12, ptr %t4074
  %r4075 = load i64, ptr %t4074
  %r4076 = call i64 @rt_st(i64 %r4075)
  store i64 %r4076, ptr %t4077
  store i64 0, ptr %t4078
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
  %r4090 = call i64 @rt_m_prefix()
  store i64 %r4090, ptr %t4091
  %r4092 = call i64 @rt_m_drop_hook()
  store i64 %r4092, ptr %t4093
  %r4094 = call i64 @rt_die()
  store i64 %r4094, ptr %t4095
  store i64 0, ptr %t4086
  br label %L4089
L4089:
  store i64 12, ptr %t4096
  %r4097 = load i64, ptr %t4096
  %r4098 = call i64 @rt_st(i64 %r4097)
  store i64 %r4098, ptr %t4099
  %r4100 = load i64, ptr %t4099
  %r4101 = load i64, ptr %t4020
  store i64 %r4101, ptr %t4102
  %r4103 = load i64, ptr %t4102
  %r4104 = load i64, ptr %t4021
  store i64 %r4104, ptr %t4105
  %r4106 = load i64, ptr %t4105
  %r4107 = load i64, ptr %t4099
  %r4108 = load i64, ptr %t4102
  %r4109 = load i64, ptr %t4105
  call void @tr_call2v(i64 %r4107, i64 %r4108, i64 %r4109)
  store i64 0, ptr %t4070
  br label %L4073
L4073:
  %r4110 = load i64, ptr %t4070
  store i64 %r4110, ptr %t4051
  br label %L4054
L4054:
  %r4111 = load i64, ptr %t4051
  store i64 %r4111, ptr %t4032
  br label %L4035
L4035:
  %r4112 = load i64, ptr %t4032
  ret i64 %r4112
}
define i64 @rt_vec_copy_elem(i64 %a89,i64 %a90) {
entry:
  %t4113 = alloca i64
  %t4114 = alloca i64
  %t4116 = alloca i64
  %t4117 = alloca i64
  %t4122 = alloca i64
  %t4130 = alloca i64
  %t4133 = alloca i64
  %t4125 = alloca i64
  %t4137 = alloca i64
  %t4138 = alloca i64
  %t4143 = alloca i64
  %t4151 = alloca i64
  %t4154 = alloca i64
  %t4146 = alloca i64
  %t4158 = alloca i64
  %t4159 = alloca i64
  %t4164 = alloca i64
  %t4171 = alloca i64
  %t4174 = alloca i64
  %t4175 = alloca i64
  %t4180 = alloca i64
  %t4188 = alloca i64
  %t4190 = alloca i64
  %t4192 = alloca i64
  %t4183 = alloca i64
  %t4193 = alloca i64
  %t4196 = alloca i64
  %t4199 = alloca i64
  %t4202 = alloca i64
  %t4208 = alloca i64
  %t4167 = alloca i64
  %t4212 = alloca i64
  store i64 %a89, ptr %t4113
  store i64 %a90, ptr %t4114
  %r4115 = load i64, ptr %t4113
  store i64 %r4115, ptr %t4116
  store i64 3, ptr %t4117
  %r4118 = load i64, ptr %t4116
  %r4119 = load i64, ptr %t4117
  %r4120 = icmp eq i64 %r4118, %r4119
  %r4121 = zext i1 %r4120 to i64
  store i64 %r4121, ptr %t4122
  %r4123 = load i64, ptr %t4122
  %r4124 = icmp ne i64 %r4123, 0
  store i64 zeroinitializer, ptr %t4125
  br i1 %r4124, label %L4126, label %L4128
L4126:
  %r4129 = load i64, ptr %t4114
  store i64 %r4129, ptr %t4130
  %r4131 = load i64, ptr %t4130
  %r4132 = call i64 @rt_str_copy(i64 %r4131)
  store i64 %r4132, ptr %t4133
  %r4134 = load i64, ptr %t4133
  ret i64 %r4134
L4135:
  store i64 0, ptr %t4125
  br label %L4128
L4128:
  %r4136 = load i64, ptr %t4113
  store i64 %r4136, ptr %t4137
  store i64 1000000, ptr %t4138
  %r4139 = load i64, ptr %t4137
  %r4140 = load i64, ptr %t4138
  %r4141 = icmp sge i64 %r4139, %r4140
  %r4142 = zext i1 %r4141 to i64
  store i64 %r4142, ptr %t4143
  %r4144 = load i64, ptr %t4143
  %r4145 = icmp ne i64 %r4144, 0
  store i64 zeroinitializer, ptr %t4146
  br i1 %r4145, label %L4147, label %L4149
L4147:
  %r4150 = load i64, ptr %t4114
  store i64 %r4150, ptr %t4151
  %r4152 = load i64, ptr %t4151
  %r4153 = call i64 @rt_vec_copy(i64 %r4152)
  store i64 %r4153, ptr %t4154
  %r4155 = load i64, ptr %t4154
  ret i64 %r4155
L4156:
  store i64 0, ptr %t4146
  br label %L4149
L4149:
  %r4157 = load i64, ptr %t4113
  store i64 %r4157, ptr %t4158
  store i64 1000, ptr %t4159
  %r4160 = load i64, ptr %t4158
  %r4161 = load i64, ptr %t4159
  %r4162 = icmp sge i64 %r4160, %r4161
  %r4163 = zext i1 %r4162 to i64
  store i64 %r4163, ptr %t4164
  %r4165 = load i64, ptr %t4164
  %r4166 = icmp ne i64 %r4165, 0
  store i64 zeroinitializer, ptr %t4167
  br i1 %r4166, label %L4168, label %L4170
L4168:
  store i64 11, ptr %t4171
  %r4172 = load i64, ptr %t4171
  %r4173 = call i64 @rt_st(i64 %r4172)
  store i64 %r4173, ptr %t4174
  store i64 0, ptr %t4175
  %r4176 = load i64, ptr %t4174
  %r4177 = load i64, ptr %t4175
  %r4178 = icmp eq i64 %r4176, %r4177
  %r4179 = zext i1 %r4178 to i64
  store i64 %r4179, ptr %t4180
  %r4181 = load i64, ptr %t4180
  %r4182 = icmp ne i64 %r4181, 0
  store i64 zeroinitializer, ptr %t4183
  br i1 %r4182, label %L4184, label %L4186
L4184:
  %r4187 = call i64 @rt_m_prefix()
  store i64 %r4187, ptr %t4188
  %r4189 = call i64 @rt_m_copy_hook()
  store i64 %r4189, ptr %t4190
  %r4191 = call i64 @rt_die()
  store i64 %r4191, ptr %t4192
  store i64 0, ptr %t4183
  br label %L4186
L4186:
  store i64 11, ptr %t4193
  %r4194 = load i64, ptr %t4193
  %r4195 = call i64 @rt_st(i64 %r4194)
  store i64 %r4195, ptr %t4196
  %r4197 = load i64, ptr %t4196
  %r4198 = load i64, ptr %t4113
  store i64 %r4198, ptr %t4199
  %r4200 = load i64, ptr %t4199
  %r4201 = load i64, ptr %t4114
  store i64 %r4201, ptr %t4202
  %r4203 = load i64, ptr %t4202
  %r4204 = load i64, ptr %t4196
  %r4205 = load i64, ptr %t4199
  %r4206 = load i64, ptr %t4202
  %r4207 = call i64 @tr_call2(i64 %r4204, i64 %r4205, i64 %r4206)
  store i64 %r4207, ptr %t4208
  %r4209 = load i64, ptr %t4208
  ret i64 %r4209
L4210:
  store i64 0, ptr %t4167
  br label %L4170
L4170:
  %r4211 = load i64, ptr %t4114
  store i64 %r4211, ptr %t4212
  %r4213 = load i64, ptr %t4212
  ret i64 %r4213
}
define i64 @rt_vec_free(i64 %a91) {
entry:
  %t4214 = alloca i64
  %t4216 = alloca i64
  %t4217 = alloca i64
  %t4222 = alloca i64
  %t4229 = alloca i64
  %t4225 = alloca i64
  %t4233 = alloca i64
  %t4236 = alloca i64
  %t4238 = alloca i64
  %t4240 = alloca i64
  %t4243 = alloca i64
  %t4245 = alloca i64
  %t4247 = alloca i64
  %t4248 = alloca i64
  %t4252 = alloca i64
  %t4255 = alloca i64
  %t4257 = alloca i64
  %t4258 = alloca i64
  %t4260 = alloca i64
  %t4265 = alloca i64
  %t4267 = alloca i64
  %t4272 = alloca i64
  %t4276 = alloca i64
  %t4279 = alloca i64
  %t4282 = alloca i64
  %t4283 = alloca i64
  %t4287 = alloca i64
  %t4290 = alloca i64
  %t4292 = alloca i64
  %t4293 = alloca i64
  %t4297 = alloca i64
  %t4301 = alloca i64
  %t4304 = alloca i64
  %t4307 = alloca i64
  %t4308 = alloca i64
  %t4312 = alloca i64
  %t4315 = alloca i64
  %t4318 = alloca i64
  %t4320 = alloca i64
  %t4322 = alloca i64
  %t4323 = alloca i64
  %t4327 = alloca i64
  %t4330 = alloca i64
  %t4334 = alloca i64
  %t4335 = alloca i64
  %t4339 = alloca i64
  %t4341 = alloca i64
  %t4344 = alloca i64
  %t4346 = alloca i64
  %t4347 = alloca i64
  %t4351 = alloca i64
  %t4353 = alloca i64
  %t4356 = alloca i64
  %t4358 = alloca i64
  %t4360 = alloca i64
  %t4363 = alloca i64
  %t4364 = alloca i64
  %t4368 = alloca i64
  %t4371 = alloca i64
  %t4372 = alloca i64
  %t4375 = alloca i64
  %t4376 = alloca i64
  %t4380 = alloca i64
  %t4383 = alloca i64
  %t4384 = alloca i64
  %t4386 = alloca i64
  %t4389 = alloca i64
  %t4390 = alloca i64
  %t4394 = alloca i64
  %t4397 = alloca i64
  %t4398 = alloca i64
  store i64 %a91, ptr %t4214
  %r4215 = load i64, ptr %t4214
  store i64 %r4215, ptr %t4216
  store i64 -1, ptr %t4217
  %r4218 = load i64, ptr %t4216
  %r4219 = load i64, ptr %t4217
  %r4220 = icmp eq i64 %r4218, %r4219
  %r4221 = zext i1 %r4220 to i64
  store i64 %r4221, ptr %t4222
  %r4223 = load i64, ptr %t4222
  %r4224 = icmp ne i64 %r4223, 0
  store i64 zeroinitializer, ptr %t4225
  br i1 %r4224, label %L4226, label %L4228
L4226:
  store i64 0, ptr %t4229
  %r4230 = load i64, ptr %t4229
  ret i64 %r4230
L4231:
  store i64 0, ptr %t4225
  br label %L4228
L4228:
  %r4232 = load i64, ptr %t4214
  store i64 %r4232, ptr %t4233
  %r4234 = load i64, ptr %t4233
  %r4235 = call i64 @rt_vec_obj(i64 %r4234)
  store i64 %r4235, ptr %t4236
  %r4237 = load i64, ptr %t4236
  store i64 %r4237, ptr %t4238
  %r4239 = load i64, ptr %t4238
  store i64 %r4239, ptr %t4240
  %r4241 = load i64, ptr %t4240
  %r4242 = call i64 @rt_peek(i64 %r4241)
  store i64 %r4242, ptr %t4243
  %r4244 = load i64, ptr %t4243
  store i64 %r4244, ptr %t4245
  %r4246 = load i64, ptr %t4238
  store i64 %r4246, ptr %t4247
  store i64 24, ptr %t4248
  %r4249 = load i64, ptr %t4247
  %r4250 = load i64, ptr %t4248
  %r4251 = call i64 @rt_wadd(i64 %r4249, i64 %r4250, i64 7)
  store i64 %r4251, ptr %t4252
  %r4253 = load i64, ptr %t4252
  %r4254 = call i64 @rt_peek(i64 %r4253)
  store i64 %r4254, ptr %t4255
  %r4256 = load i64, ptr %t4255
  store i64 %r4256, ptr %t4257
  store i64 0, ptr %t4258
  %r4259 = load i64, ptr %t4258
  store i64 %r4259, ptr %t4260
  br label %L4261
L4261:
  %r4264 = load i64, ptr %t4260
  store i64 %r4264, ptr %t4265
  %r4266 = load i64, ptr %t4245
  store i64 %r4266, ptr %t4267
  %r4268 = load i64, ptr %t4265
  %r4269 = load i64, ptr %t4267
  %r4270 = icmp slt i64 %r4268, %r4269
  %r4271 = zext i1 %r4270 to i64
  store i64 %r4271, ptr %t4272
  %r4273 = load i64, ptr %t4272
  %r4274 = icmp ne i64 %r4273, 0
  br i1 %r4274, label %L4262, label %L4263
L4262:
  %r4275 = load i64, ptr %t4257
  store i64 %r4275, ptr %t4276
  %r4277 = load i64, ptr %t4276
  %r4278 = load i64, ptr %t4214
  store i64 %r4278, ptr %t4279
  %r4280 = load i64, ptr %t4279
  %r4281 = call i64 @rt_v_slot(i64 %r4280)
  store i64 %r4281, ptr %t4282
  store i64 16, ptr %t4283
  %r4284 = load i64, ptr %t4282
  %r4285 = load i64, ptr %t4283
  %r4286 = call i64 @rt_wadd(i64 %r4284, i64 %r4285, i64 7)
  store i64 %r4286, ptr %t4287
  %r4288 = load i64, ptr %t4287
  %r4289 = call i64 @rt_peek(i64 %r4288)
  store i64 %r4289, ptr %t4290
  %r4291 = load i64, ptr %t4260
  store i64 %r4291, ptr %t4292
  store i64 8, ptr %t4293
  %r4294 = load i64, ptr %t4292
  %r4295 = load i64, ptr %t4293
  %r4296 = call i64 @rt_wmul(i64 %r4294, i64 %r4295, i64 7)
  store i64 %r4296, ptr %t4297
  %r4298 = load i64, ptr %t4290
  %r4299 = load i64, ptr %t4297
  %r4300 = call i64 @rt_wadd(i64 %r4298, i64 %r4299, i64 7)
  store i64 %r4300, ptr %t4301
  %r4302 = load i64, ptr %t4301
  %r4303 = call i64 @rt_peek(i64 %r4302)
  store i64 %r4303, ptr %t4304
  %r4305 = load i64, ptr %t4304
  %r4306 = call i64 @rt_vec_drop_elem(i64 %r4277,i64 %r4305)
  store i64 %r4306, ptr %t4307
  store i64 1, ptr %t4308
  %r4309 = load i64, ptr %t4260
  %r4310 = load i64, ptr %t4308
  %r4311 = call i64 @rt_wadd(i64 %r4309, i64 %r4310, i64 7)
  store i64 %r4311, ptr %t4312
  %r4313 = load i64, ptr %t4312
  store i64 %r4313, ptr %t4260
  br label %L4261
L4263:
  %r4314 = load i64, ptr %t4214
  store i64 %r4314, ptr %t4315
  %r4316 = load i64, ptr %t4315
  %r4317 = call i64 @rt_v_slot(i64 %r4316)
  store i64 %r4317, ptr %t4318
  %r4319 = load i64, ptr %t4318
  store i64 %r4319, ptr %t4320
  %r4321 = load i64, ptr %t4320
  store i64 %r4321, ptr %t4322
  store i64 16, ptr %t4323
  %r4324 = load i64, ptr %t4322
  %r4325 = load i64, ptr %t4323
  %r4326 = call i64 @rt_wadd(i64 %r4324, i64 %r4325, i64 7)
  store i64 %r4326, ptr %t4327
  %r4328 = load i64, ptr %t4327
  %r4329 = call i64 @rt_peek(i64 %r4328)
  store i64 %r4329, ptr %t4330
  %r4331 = load i64, ptr %t4330
  %r4332 = load i64, ptr %t4330
  call void @free(i64 %r4332)
  %r4333 = load i64, ptr %t4320
  store i64 %r4333, ptr %t4334
  store i64 16, ptr %t4335
  %r4336 = load i64, ptr %t4334
  %r4337 = load i64, ptr %t4335
  %r4338 = call i64 @rt_wadd(i64 %r4336, i64 %r4337, i64 7)
  store i64 %r4338, ptr %t4339
  %r4340 = load i64, ptr %t4339
  store i64 0, ptr %t4341
  %r4342 = load i64, ptr %t4341
  %r4343 = call i64 @rt_poke(i64 %r4340,i64 %r4342)
  store i64 %r4343, ptr %t4344
  %r4345 = load i64, ptr %t4320
  store i64 %r4345, ptr %t4346
  store i64 8, ptr %t4347
  %r4348 = load i64, ptr %t4346
  %r4349 = load i64, ptr %t4347
  %r4350 = call i64 @rt_wadd(i64 %r4348, i64 %r4349, i64 7)
  store i64 %r4350, ptr %t4351
  %r4352 = load i64, ptr %t4351
  store i64 -1, ptr %t4353
  %r4354 = load i64, ptr %t4353
  %r4355 = call i64 @rt_poke(i64 %r4352,i64 %r4354)
  store i64 %r4355, ptr %t4356
  %r4357 = load i64, ptr %t4320
  store i64 %r4357, ptr %t4358
  %r4359 = load i64, ptr %t4358
  store i64 8, ptr %t4360
  %r4361 = load i64, ptr %t4360
  %r4362 = call i64 @rt_st(i64 %r4361)
  store i64 %r4362, ptr %t4363
  store i64 1, ptr %t4364
  %r4365 = load i64, ptr %t4363
  %r4366 = load i64, ptr %t4364
  %r4367 = call i64 @rt_wsub(i64 %r4365, i64 %r4366, i64 7)
  store i64 %r4367, ptr %t4368
  %r4369 = load i64, ptr %t4368
  %r4370 = call i64 @rt_poke(i64 %r4359,i64 %r4369)
  store i64 %r4370, ptr %t4371
  store i64 8, ptr %t4372
  %r4373 = load i64, ptr %t4372
  %r4374 = load i64, ptr %t4214
  store i64 %r4374, ptr %t4375
  store i64 1, ptr %t4376
  %r4377 = load i64, ptr %t4375
  %r4378 = load i64, ptr %t4376
  %r4379 = call i64 @rt_wadd(i64 %r4377, i64 %r4378, i64 7)
  store i64 %r4379, ptr %t4380
  %r4381 = load i64, ptr %t4380
  %r4382 = call i64 @rt_set_st(i64 %r4373,i64 %r4381)
  store i64 %r4382, ptr %t4383
  store i64 9, ptr %t4384
  %r4385 = load i64, ptr %t4384
  store i64 9, ptr %t4386
  %r4387 = load i64, ptr %t4386
  %r4388 = call i64 @rt_st(i64 %r4387)
  store i64 %r4388, ptr %t4389
  store i64 1, ptr %t4390
  %r4391 = load i64, ptr %t4389
  %r4392 = load i64, ptr %t4390
  %r4393 = call i64 @rt_wsub(i64 %r4391, i64 %r4392, i64 7)
  store i64 %r4393, ptr %t4394
  %r4395 = load i64, ptr %t4394
  %r4396 = call i64 @rt_set_st(i64 %r4385,i64 %r4395)
  store i64 %r4396, ptr %t4397
  store i64 0, ptr %t4398
  %r4399 = load i64, ptr %t4398
  ret i64 %r4399
}
define i64 @rt_vec_len(i64 %a92) {
entry:
  %t4400 = alloca i64
  %t4402 = alloca i64
  %t4405 = alloca i64
  %t4408 = alloca i64
  store i64 %a92, ptr %t4400
  %r4401 = load i64, ptr %t4400
  store i64 %r4401, ptr %t4402
  %r4403 = load i64, ptr %t4402
  %r4404 = call i64 @rt_vec_obj(i64 %r4403)
  store i64 %r4404, ptr %t4405
  %r4406 = load i64, ptr %t4405
  %r4407 = call i64 @rt_peek(i64 %r4406)
  store i64 %r4407, ptr %t4408
  %r4409 = load i64, ptr %t4408
  ret i64 %r4409
}
define i64 @rt_vec_push(i64 %a93,i64 %a94) {
entry:
  %t4410 = alloca i64
  %t4411 = alloca i64
  %t4413 = alloca i64
  %t4416 = alloca i64
  %t4418 = alloca i64
  %t4420 = alloca i64
  %t4423 = alloca i64
  %t4425 = alloca i64
  %t4427 = alloca i64
  %t4428 = alloca i64
  %t4432 = alloca i64
  %t4434 = alloca i64
  %t4435 = alloca i64
  %t4439 = alloca i64
  %t4442 = alloca i64
  %t4447 = alloca i64
  %t4455 = alloca i64
  %t4456 = alloca i64
  %t4460 = alloca i64
  %t4463 = alloca i64
  %t4466 = alloca i64
  %t4467 = alloca i64
  %t4471 = alloca i64
  %t4473 = alloca i64
  %t4476 = alloca i64
  %t4478 = alloca i64
  %t4480 = alloca i64
  %t4482 = alloca i64
  %t4483 = alloca i64
  %t4487 = alloca i64
  %t4492 = alloca i64
  %t4500 = alloca i64
  %t4495 = alloca i64
  %t4502 = alloca i64
  %t4503 = alloca i64
  %t4507 = alloca i64
  %t4510 = alloca i64
  %t4511 = alloca i64
  %t4515 = alloca i64
  %t4518 = alloca i64
  %t4521 = alloca i64
  %t4522 = alloca i64
  %t4526 = alloca i64
  %t4529 = alloca i64
  %t4532 = alloca i64
  %t4534 = alloca i64
  %t4535 = alloca i64
  %t4539 = alloca i64
  %t4542 = alloca i64
  %t4545 = alloca i64
  %t4450 = alloca i64
  %t4547 = alloca i64
  %t4548 = alloca i64
  %t4552 = alloca i64
  %t4555 = alloca i64
  %t4557 = alloca i64
  %t4558 = alloca i64
  %t4562 = alloca i64
  %t4566 = alloca i64
  %t4569 = alloca i64
  %t4572 = alloca i64
  %t4574 = alloca i64
  %t4577 = alloca i64
  %t4578 = alloca i64
  %t4582 = alloca i64
  %t4585 = alloca i64
  %t4586 = alloca i64
  store i64 %a93, ptr %t4410
  store i64 %a94, ptr %t4411
  %r4412 = load i64, ptr %t4410
  store i64 %r4412, ptr %t4413
  %r4414 = load i64, ptr %t4413
  %r4415 = call i64 @rt_vec_obj(i64 %r4414)
  store i64 %r4415, ptr %t4416
  %r4417 = load i64, ptr %t4416
  store i64 %r4417, ptr %t4418
  %r4419 = load i64, ptr %t4418
  store i64 %r4419, ptr %t4420
  %r4421 = load i64, ptr %t4420
  %r4422 = call i64 @rt_peek(i64 %r4421)
  store i64 %r4422, ptr %t4423
  %r4424 = load i64, ptr %t4423
  store i64 %r4424, ptr %t4425
  %r4426 = load i64, ptr %t4425
  store i64 %r4426, ptr %t4427
  store i64 1, ptr %t4428
  %r4429 = load i64, ptr %t4427
  %r4430 = load i64, ptr %t4428
  %r4431 = call i64 @rt_wadd(i64 %r4429, i64 %r4430, i64 7)
  store i64 %r4431, ptr %t4432
  %r4433 = load i64, ptr %t4418
  store i64 %r4433, ptr %t4434
  store i64 8, ptr %t4435
  %r4436 = load i64, ptr %t4434
  %r4437 = load i64, ptr %t4435
  %r4438 = call i64 @rt_wadd(i64 %r4436, i64 %r4437, i64 7)
  store i64 %r4438, ptr %t4439
  %r4440 = load i64, ptr %t4439
  %r4441 = call i64 @rt_peek(i64 %r4440)
  store i64 %r4441, ptr %t4442
  %r4443 = load i64, ptr %t4432
  %r4444 = load i64, ptr %t4442
  %r4445 = icmp sgt i64 %r4443, %r4444
  %r4446 = zext i1 %r4445 to i64
  store i64 %r4446, ptr %t4447
  %r4448 = load i64, ptr %t4447
  %r4449 = icmp ne i64 %r4448, 0
  store i64 zeroinitializer, ptr %t4450
  br i1 %r4449, label %L4451, label %L4453
L4451:
  %r4454 = load i64, ptr %t4418
  store i64 %r4454, ptr %t4455
  store i64 8, ptr %t4456
  %r4457 = load i64, ptr %t4455
  %r4458 = load i64, ptr %t4456
  %r4459 = call i64 @rt_wadd(i64 %r4457, i64 %r4458, i64 7)
  store i64 %r4459, ptr %t4460
  %r4461 = load i64, ptr %t4460
  %r4462 = call i64 @rt_peek(i64 %r4461)
  store i64 %r4462, ptr %t4463
  %r4464 = load i64, ptr %t4463
  %r4465 = load i64, ptr %t4425
  store i64 %r4465, ptr %t4466
  store i64 1, ptr %t4467
  %r4468 = load i64, ptr %t4466
  %r4469 = load i64, ptr %t4467
  %r4470 = call i64 @rt_wadd(i64 %r4468, i64 %r4469, i64 7)
  store i64 %r4470, ptr %t4471
  %r4472 = load i64, ptr %t4471
  store i64 8, ptr %t4473
  %r4474 = load i64, ptr %t4473
  %r4475 = call i64 @rt_grown_cap(i64 %r4464,i64 %r4472,i64 %r4474)
  store i64 %r4475, ptr %t4476
  %r4477 = load i64, ptr %t4476
  store i64 %r4477, ptr %t4478
  %r4479 = load i64, ptr %t4478
  store i64 %r4479, ptr %t4480
  %r4481 = call i64 @rt_max_word()
  store i64 %r4481, ptr %t4482
  store i64 8, ptr %t4483
  %r4484 = load i64, ptr %t4482
  %r4485 = load i64, ptr %t4483
  %r4486 = call i64 @rt_wquotient(i64 %r4484, i64 %r4485, i64 7)
  store i64 %r4486, ptr %t4487
  %r4488 = load i64, ptr %t4480
  %r4489 = load i64, ptr %t4487
  %r4490 = icmp sgt i64 %r4488, %r4489
  %r4491 = zext i1 %r4490 to i64
  store i64 %r4491, ptr %t4492
  %r4493 = load i64, ptr %t4492
  %r4494 = icmp ne i64 %r4493, 0
  store i64 zeroinitializer, ptr %t4495
  br i1 %r4494, label %L4496, label %L4498
L4496:
  %r4499 = call i64 @rt_sv_fail()
  store i64 %r4499, ptr %t4500
  store i64 0, ptr %t4495
  br label %L4498
L4498:
  %r4501 = load i64, ptr %t4418
  store i64 %r4501, ptr %t4502
  store i64 16, ptr %t4503
  %r4504 = load i64, ptr %t4502
  %r4505 = load i64, ptr %t4503
  %r4506 = call i64 @rt_wadd(i64 %r4504, i64 %r4505, i64 7)
  store i64 %r4506, ptr %t4507
  %r4508 = load i64, ptr %t4507
  %r4509 = load i64, ptr %t4418
  store i64 %r4509, ptr %t4510
  store i64 16, ptr %t4511
  %r4512 = load i64, ptr %t4510
  %r4513 = load i64, ptr %t4511
  %r4514 = call i64 @rt_wadd(i64 %r4512, i64 %r4513, i64 7)
  store i64 %r4514, ptr %t4515
  %r4516 = load i64, ptr %t4515
  %r4517 = call i64 @rt_peek(i64 %r4516)
  store i64 %r4517, ptr %t4518
  %r4519 = load i64, ptr %t4518
  %r4520 = load i64, ptr %t4478
  store i64 %r4520, ptr %t4521
  store i64 8, ptr %t4522
  %r4523 = load i64, ptr %t4521
  %r4524 = load i64, ptr %t4522
  %r4525 = call i64 @rt_wmul(i64 %r4523, i64 %r4524, i64 7)
  store i64 %r4525, ptr %t4526
  %r4527 = load i64, ptr %t4526
  %r4528 = call i64 @rt_resize(i64 %r4519,i64 %r4527)
  store i64 %r4528, ptr %t4529
  %r4530 = load i64, ptr %t4529
  %r4531 = call i64 @rt_poke(i64 %r4508,i64 %r4530)
  store i64 %r4531, ptr %t4532
  %r4533 = load i64, ptr %t4418
  store i64 %r4533, ptr %t4534
  store i64 8, ptr %t4535
  %r4536 = load i64, ptr %t4534
  %r4537 = load i64, ptr %t4535
  %r4538 = call i64 @rt_wadd(i64 %r4536, i64 %r4537, i64 7)
  store i64 %r4538, ptr %t4539
  %r4540 = load i64, ptr %t4539
  %r4541 = load i64, ptr %t4478
  store i64 %r4541, ptr %t4542
  %r4543 = load i64, ptr %t4542
  %r4544 = call i64 @rt_poke(i64 %r4540,i64 %r4543)
  store i64 %r4544, ptr %t4545
  store i64 0, ptr %t4450
  br label %L4453
L4453:
  %r4546 = load i64, ptr %t4418
  store i64 %r4546, ptr %t4547
  store i64 16, ptr %t4548
  %r4549 = load i64, ptr %t4547
  %r4550 = load i64, ptr %t4548
  %r4551 = call i64 @rt_wadd(i64 %r4549, i64 %r4550, i64 7)
  store i64 %r4551, ptr %t4552
  %r4553 = load i64, ptr %t4552
  %r4554 = call i64 @rt_peek(i64 %r4553)
  store i64 %r4554, ptr %t4555
  %r4556 = load i64, ptr %t4425
  store i64 %r4556, ptr %t4557
  store i64 8, ptr %t4558
  %r4559 = load i64, ptr %t4557
  %r4560 = load i64, ptr %t4558
  %r4561 = call i64 @rt_wmul(i64 %r4559, i64 %r4560, i64 7)
  store i64 %r4561, ptr %t4562
  %r4563 = load i64, ptr %t4555
  %r4564 = load i64, ptr %t4562
  %r4565 = call i64 @rt_wadd(i64 %r4563, i64 %r4564, i64 7)
  store i64 %r4565, ptr %t4566
  %r4567 = load i64, ptr %t4566
  %r4568 = load i64, ptr %t4411
  store i64 %r4568, ptr %t4569
  %r4570 = load i64, ptr %t4569
  %r4571 = call i64 @rt_poke(i64 %r4567,i64 %r4570)
  store i64 %r4571, ptr %t4572
  %r4573 = load i64, ptr %t4418
  store i64 %r4573, ptr %t4574
  %r4575 = load i64, ptr %t4574
  %r4576 = load i64, ptr %t4425
  store i64 %r4576, ptr %t4577
  store i64 1, ptr %t4578
  %r4579 = load i64, ptr %t4577
  %r4580 = load i64, ptr %t4578
  %r4581 = call i64 @rt_wadd(i64 %r4579, i64 %r4580, i64 7)
  store i64 %r4581, ptr %t4582
  %r4583 = load i64, ptr %t4582
  %r4584 = call i64 @rt_poke(i64 %r4575,i64 %r4583)
  store i64 %r4584, ptr %t4585
  store i64 0, ptr %t4586
  %r4587 = load i64, ptr %t4586
  ret i64 %r4587
}
define i64 @rt_oob(i64 %a95) {
entry:
  %t4588 = alloca i64
  %t4590 = alloca i64
  %t4592 = alloca i64
  %t4594 = alloca i64
  %t4597 = alloca i64
  %t4599 = alloca i64
  store i64 %a95, ptr %t4588
  %r4589 = call i64 @rt_m_prefix()
  store i64 %r4589, ptr %t4590
  %r4591 = call i64 @rt_m_oob()
  store i64 %r4591, ptr %t4592
  %r4593 = load i64, ptr %t4588
  store i64 %r4593, ptr %t4594
  %r4595 = load i64, ptr %t4594
  %r4596 = call i64 @rt_err_int(i64 %r4595)
  store i64 %r4596, ptr %t4597
  %r4598 = call i64 @rt_die()
  store i64 %r4598, ptr %t4599
  %r4600 = load i64, ptr %t4599
  ret i64 %r4600
}
define i64 @rt_vec_get(i64 %a96,i64 %a97) {
entry:
  %t4601 = alloca i64
  %t4602 = alloca i64
  %t4604 = alloca i64
  %t4607 = alloca i64
  %t4609 = alloca i64
  %t4611 = alloca i64
  %t4612 = alloca i64
  %t4617 = alloca i64
  %t4619 = alloca i64
  %t4625 = alloca i64
  %t4627 = alloca i64
  %t4630 = alloca i64
  %t4635 = alloca i64
  %t4644 = alloca i64
  %t4647 = alloca i64
  %t4650 = alloca i64
  %t4639 = alloca i64
  %t4652 = alloca i64
  %t4653 = alloca i64
  %t4657 = alloca i64
  %t4660 = alloca i64
  %t4662 = alloca i64
  %t4663 = alloca i64
  %t4667 = alloca i64
  %t4671 = alloca i64
  %t4674 = alloca i64
  store i64 %a96, ptr %t4601
  store i64 %a97, ptr %t4602
  %r4603 = load i64, ptr %t4601
  store i64 %r4603, ptr %t4604
  %r4605 = load i64, ptr %t4604
  %r4606 = call i64 @rt_vec_obj(i64 %r4605)
  store i64 %r4606, ptr %t4607
  %r4608 = load i64, ptr %t4607
  store i64 %r4608, ptr %t4609
  %r4610 = load i64, ptr %t4602
  store i64 %r4610, ptr %t4611
  store i64 0, ptr %t4612
  %r4613 = load i64, ptr %t4611
  %r4614 = load i64, ptr %t4612
  %r4615 = icmp slt i64 %r4613, %r4614
  %r4616 = zext i1 %r4615 to i64
  store i64 %r4616, ptr %t4617
  %r4618 = load i64, ptr %t4617
  store i64 %r4618, ptr %t4619
  %r4620 = load i64, ptr %t4619
  %r4621 = icmp ne i64 %r4620, 0
  br i1 %r4621, label %L4623, label %L4622
L4622:
  %r4624 = load i64, ptr %t4602
  store i64 %r4624, ptr %t4625
  %r4626 = load i64, ptr %t4609
  store i64 %r4626, ptr %t4627
  %r4628 = load i64, ptr %t4627
  %r4629 = call i64 @rt_peek(i64 %r4628)
  store i64 %r4629, ptr %t4630
  %r4631 = load i64, ptr %t4625
  %r4632 = load i64, ptr %t4630
  %r4633 = icmp sge i64 %r4631, %r4632
  %r4634 = zext i1 %r4633 to i64
  store i64 %r4634, ptr %t4635
  %r4636 = load i64, ptr %t4635
  store i64 %r4636, ptr %t4619
  br label %L4623
L4623:
  %r4637 = load i64, ptr %t4619
  %r4638 = icmp ne i64 %r4637, 0
  store i64 zeroinitializer, ptr %t4639
  br i1 %r4638, label %L4640, label %L4642
L4640:
  %r4643 = load i64, ptr %t4609
  store i64 %r4643, ptr %t4644
  %r4645 = load i64, ptr %t4644
  %r4646 = call i64 @rt_peek(i64 %r4645)
  store i64 %r4646, ptr %t4647
  %r4648 = load i64, ptr %t4647
  %r4649 = call i64 @rt_oob(i64 %r4648)
  store i64 %r4649, ptr %t4650
  store i64 0, ptr %t4639
  br label %L4642
L4642:
  %r4651 = load i64, ptr %t4609
  store i64 %r4651, ptr %t4652
  store i64 16, ptr %t4653
  %r4654 = load i64, ptr %t4652
  %r4655 = load i64, ptr %t4653
  %r4656 = call i64 @rt_wadd(i64 %r4654, i64 %r4655, i64 7)
  store i64 %r4656, ptr %t4657
  %r4658 = load i64, ptr %t4657
  %r4659 = call i64 @rt_peek(i64 %r4658)
  store i64 %r4659, ptr %t4660
  %r4661 = load i64, ptr %t4602
  store i64 %r4661, ptr %t4662
  store i64 8, ptr %t4663
  %r4664 = load i64, ptr %t4662
  %r4665 = load i64, ptr %t4663
  %r4666 = call i64 @rt_wmul(i64 %r4664, i64 %r4665, i64 7)
  store i64 %r4666, ptr %t4667
  %r4668 = load i64, ptr %t4660
  %r4669 = load i64, ptr %t4667
  %r4670 = call i64 @rt_wadd(i64 %r4668, i64 %r4669, i64 7)
  store i64 %r4670, ptr %t4671
  %r4672 = load i64, ptr %t4671
  %r4673 = call i64 @rt_peek(i64 %r4672)
  store i64 %r4673, ptr %t4674
  %r4675 = load i64, ptr %t4674
  ret i64 %r4675
}
define i64 @rt_vec_set(i64 %a98,i64 %a99,i64 %a100) {
entry:
  %t4676 = alloca i64
  %t4677 = alloca i64
  %t4678 = alloca i64
  %t4680 = alloca i64
  %t4683 = alloca i64
  %t4685 = alloca i64
  %t4687 = alloca i64
  %t4688 = alloca i64
  %t4693 = alloca i64
  %t4695 = alloca i64
  %t4701 = alloca i64
  %t4703 = alloca i64
  %t4706 = alloca i64
  %t4711 = alloca i64
  %t4720 = alloca i64
  %t4723 = alloca i64
  %t4726 = alloca i64
  %t4715 = alloca i64
  %t4728 = alloca i64
  %t4729 = alloca i64
  %t4733 = alloca i64
  %t4736 = alloca i64
  %t4738 = alloca i64
  %t4739 = alloca i64
  %t4743 = alloca i64
  %t4747 = alloca i64
  %t4750 = alloca i64
  %t4753 = alloca i64
  %t4754 = alloca i64
  store i64 %a98, ptr %t4676
  store i64 %a99, ptr %t4677
  store i64 %a100, ptr %t4678
  %r4679 = load i64, ptr %t4676
  store i64 %r4679, ptr %t4680
  %r4681 = load i64, ptr %t4680
  %r4682 = call i64 @rt_vec_obj(i64 %r4681)
  store i64 %r4682, ptr %t4683
  %r4684 = load i64, ptr %t4683
  store i64 %r4684, ptr %t4685
  %r4686 = load i64, ptr %t4677
  store i64 %r4686, ptr %t4687
  store i64 0, ptr %t4688
  %r4689 = load i64, ptr %t4687
  %r4690 = load i64, ptr %t4688
  %r4691 = icmp slt i64 %r4689, %r4690
  %r4692 = zext i1 %r4691 to i64
  store i64 %r4692, ptr %t4693
  %r4694 = load i64, ptr %t4693
  store i64 %r4694, ptr %t4695
  %r4696 = load i64, ptr %t4695
  %r4697 = icmp ne i64 %r4696, 0
  br i1 %r4697, label %L4699, label %L4698
L4698:
  %r4700 = load i64, ptr %t4677
  store i64 %r4700, ptr %t4701
  %r4702 = load i64, ptr %t4685
  store i64 %r4702, ptr %t4703
  %r4704 = load i64, ptr %t4703
  %r4705 = call i64 @rt_peek(i64 %r4704)
  store i64 %r4705, ptr %t4706
  %r4707 = load i64, ptr %t4701
  %r4708 = load i64, ptr %t4706
  %r4709 = icmp sge i64 %r4707, %r4708
  %r4710 = zext i1 %r4709 to i64
  store i64 %r4710, ptr %t4711
  %r4712 = load i64, ptr %t4711
  store i64 %r4712, ptr %t4695
  br label %L4699
L4699:
  %r4713 = load i64, ptr %t4695
  %r4714 = icmp ne i64 %r4713, 0
  store i64 zeroinitializer, ptr %t4715
  br i1 %r4714, label %L4716, label %L4718
L4716:
  %r4719 = load i64, ptr %t4685
  store i64 %r4719, ptr %t4720
  %r4721 = load i64, ptr %t4720
  %r4722 = call i64 @rt_peek(i64 %r4721)
  store i64 %r4722, ptr %t4723
  %r4724 = load i64, ptr %t4723
  %r4725 = call i64 @rt_oob(i64 %r4724)
  store i64 %r4725, ptr %t4726
  store i64 0, ptr %t4715
  br label %L4718
L4718:
  %r4727 = load i64, ptr %t4685
  store i64 %r4727, ptr %t4728
  store i64 16, ptr %t4729
  %r4730 = load i64, ptr %t4728
  %r4731 = load i64, ptr %t4729
  %r4732 = call i64 @rt_wadd(i64 %r4730, i64 %r4731, i64 7)
  store i64 %r4732, ptr %t4733
  %r4734 = load i64, ptr %t4733
  %r4735 = call i64 @rt_peek(i64 %r4734)
  store i64 %r4735, ptr %t4736
  %r4737 = load i64, ptr %t4677
  store i64 %r4737, ptr %t4738
  store i64 8, ptr %t4739
  %r4740 = load i64, ptr %t4738
  %r4741 = load i64, ptr %t4739
  %r4742 = call i64 @rt_wmul(i64 %r4740, i64 %r4741, i64 7)
  store i64 %r4742, ptr %t4743
  %r4744 = load i64, ptr %t4736
  %r4745 = load i64, ptr %t4743
  %r4746 = call i64 @rt_wadd(i64 %r4744, i64 %r4745, i64 7)
  store i64 %r4746, ptr %t4747
  %r4748 = load i64, ptr %t4747
  %r4749 = load i64, ptr %t4678
  store i64 %r4749, ptr %t4750
  %r4751 = load i64, ptr %t4750
  %r4752 = call i64 @rt_poke(i64 %r4748,i64 %r4751)
  store i64 %r4752, ptr %t4753
  store i64 0, ptr %t4754
  %r4755 = load i64, ptr %t4754
  ret i64 %r4755
}
define i64 @rt_vec_pushk(i64 %a101,i64 %a102,i64 %a103) {
entry:
  %t4756 = alloca i64
  %t4757 = alloca i64
  %t4758 = alloca i64
  %t4760 = alloca i64
  %t4763 = alloca i64
  %t4764 = alloca i64
  %t4768 = alloca i64
  %t4771 = alloca i64
  %t4774 = alloca i64
  %t4776 = alloca i64
  %t4779 = alloca i64
  %t4782 = alloca i64
  store i64 %a101, ptr %t4756
  store i64 %a102, ptr %t4757
  store i64 %a103, ptr %t4758
  %r4759 = load i64, ptr %t4756
  store i64 %r4759, ptr %t4760
  %r4761 = load i64, ptr %t4760
  %r4762 = call i64 @rt_vec_obj(i64 %r4761)
  store i64 %r4762, ptr %t4763
  store i64 24, ptr %t4764
  %r4765 = load i64, ptr %t4763
  %r4766 = load i64, ptr %t4764
  %r4767 = call i64 @rt_wadd(i64 %r4765, i64 %r4766, i64 7)
  store i64 %r4767, ptr %t4768
  %r4769 = load i64, ptr %t4768
  %r4770 = load i64, ptr %t4758
  store i64 %r4770, ptr %t4771
  %r4772 = load i64, ptr %t4771
  %r4773 = call i64 @rt_poke(i64 %r4769,i64 %r4772)
  store i64 %r4773, ptr %t4774
  %r4775 = load i64, ptr %t4756
  store i64 %r4775, ptr %t4776
  %r4777 = load i64, ptr %t4776
  %r4778 = load i64, ptr %t4757
  store i64 %r4778, ptr %t4779
  %r4780 = load i64, ptr %t4779
  %r4781 = call i64 @rt_vec_push(i64 %r4777,i64 %r4780)
  store i64 %r4781, ptr %t4782
  %r4783 = load i64, ptr %t4782
  ret i64 %r4783
}
define i64 @rt_vec_set_own(i64 %a104,i64 %a105,i64 %a106,i64 %a107) {
entry:
  %t4784 = alloca i64
  %t4785 = alloca i64
  %t4786 = alloca i64
  %t4787 = alloca i64
  %t4789 = alloca i64
  %t4792 = alloca i64
  %t4794 = alloca i64
  %t4796 = alloca i64
  %t4797 = alloca i64
  %t4802 = alloca i64
  %t4804 = alloca i64
  %t4810 = alloca i64
  %t4812 = alloca i64
  %t4815 = alloca i64
  %t4820 = alloca i64
  %t4829 = alloca i64
  %t4831 = alloca i64
  %t4833 = alloca i64
  %t4824 = alloca i64
  %t4835 = alloca i64
  %t4836 = alloca i64
  %t4840 = alloca i64
  %t4843 = alloca i64
  %t4846 = alloca i64
  %t4848 = alloca i64
  %t4849 = alloca i64
  %t4853 = alloca i64
  %t4856 = alloca i64
  %t4858 = alloca i64
  %t4859 = alloca i64
  %t4863 = alloca i64
  %t4867 = alloca i64
  %t4869 = alloca i64
  %t4871 = alloca i64
  %t4874 = alloca i64
  %t4876 = alloca i64
  %t4878 = alloca i64
  %t4881 = alloca i64
  %t4884 = alloca i64
  %t4886 = alloca i64
  %t4889 = alloca i64
  %t4892 = alloca i64
  %t4893 = alloca i64
  store i64 %a104, ptr %t4784
  store i64 %a105, ptr %t4785
  store i64 %a106, ptr %t4786
  store i64 %a107, ptr %t4787
  %r4788 = load i64, ptr %t4784
  store i64 %r4788, ptr %t4789
  %r4790 = load i64, ptr %t4789
  %r4791 = call i64 @rt_vec_obj(i64 %r4790)
  store i64 %r4791, ptr %t4792
  %r4793 = load i64, ptr %t4792
  store i64 %r4793, ptr %t4794
  %r4795 = load i64, ptr %t4785
  store i64 %r4795, ptr %t4796
  store i64 0, ptr %t4797
  %r4798 = load i64, ptr %t4796
  %r4799 = load i64, ptr %t4797
  %r4800 = icmp slt i64 %r4798, %r4799
  %r4801 = zext i1 %r4800 to i64
  store i64 %r4801, ptr %t4802
  %r4803 = load i64, ptr %t4802
  store i64 %r4803, ptr %t4804
  %r4805 = load i64, ptr %t4804
  %r4806 = icmp ne i64 %r4805, 0
  br i1 %r4806, label %L4808, label %L4807
L4807:
  %r4809 = load i64, ptr %t4785
  store i64 %r4809, ptr %t4810
  %r4811 = load i64, ptr %t4794
  store i64 %r4811, ptr %t4812
  %r4813 = load i64, ptr %t4812
  %r4814 = call i64 @rt_peek(i64 %r4813)
  store i64 %r4814, ptr %t4815
  %r4816 = load i64, ptr %t4810
  %r4817 = load i64, ptr %t4815
  %r4818 = icmp sge i64 %r4816, %r4817
  %r4819 = zext i1 %r4818 to i64
  store i64 %r4819, ptr %t4820
  %r4821 = load i64, ptr %t4820
  store i64 %r4821, ptr %t4804
  br label %L4808
L4808:
  %r4822 = load i64, ptr %t4804
  %r4823 = icmp ne i64 %r4822, 0
  store i64 zeroinitializer, ptr %t4824
  br i1 %r4823, label %L4825, label %L4827
L4825:
  %r4828 = call i64 @rt_m_prefix()
  store i64 %r4828, ptr %t4829
  %r4830 = call i64 @rt_m_vec_index()
  store i64 %r4830, ptr %t4831
  %r4832 = call i64 @rt_die()
  store i64 %r4832, ptr %t4833
  store i64 0, ptr %t4824
  br label %L4827
L4827:
  %r4834 = load i64, ptr %t4794
  store i64 %r4834, ptr %t4835
  store i64 24, ptr %t4836
  %r4837 = load i64, ptr %t4835
  %r4838 = load i64, ptr %t4836
  %r4839 = call i64 @rt_wadd(i64 %r4837, i64 %r4838, i64 7)
  store i64 %r4839, ptr %t4840
  %r4841 = load i64, ptr %t4840
  %r4842 = load i64, ptr %t4787
  store i64 %r4842, ptr %t4843
  %r4844 = load i64, ptr %t4843
  %r4845 = call i64 @rt_poke(i64 %r4841,i64 %r4844)
  store i64 %r4845, ptr %t4846
  %r4847 = load i64, ptr %t4794
  store i64 %r4847, ptr %t4848
  store i64 16, ptr %t4849
  %r4850 = load i64, ptr %t4848
  %r4851 = load i64, ptr %t4849
  %r4852 = call i64 @rt_wadd(i64 %r4850, i64 %r4851, i64 7)
  store i64 %r4852, ptr %t4853
  %r4854 = load i64, ptr %t4853
  %r4855 = call i64 @rt_peek(i64 %r4854)
  store i64 %r4855, ptr %t4856
  %r4857 = load i64, ptr %t4785
  store i64 %r4857, ptr %t4858
  store i64 8, ptr %t4859
  %r4860 = load i64, ptr %t4858
  %r4861 = load i64, ptr %t4859
  %r4862 = call i64 @rt_wmul(i64 %r4860, i64 %r4861, i64 7)
  store i64 %r4862, ptr %t4863
  %r4864 = load i64, ptr %t4856
  %r4865 = load i64, ptr %t4863
  %r4866 = call i64 @rt_wadd(i64 %r4864, i64 %r4865, i64 7)
  store i64 %r4866, ptr %t4867
  %r4868 = load i64, ptr %t4867
  store i64 %r4868, ptr %t4869
  %r4870 = load i64, ptr %t4869
  store i64 %r4870, ptr %t4871
  %r4872 = load i64, ptr %t4871
  %r4873 = call i64 @rt_peek(i64 %r4872)
  store i64 %r4873, ptr %t4874
  %r4875 = load i64, ptr %t4874
  store i64 %r4875, ptr %t4876
  %r4877 = load i64, ptr %t4869
  store i64 %r4877, ptr %t4878
  %r4879 = load i64, ptr %t4878
  %r4880 = load i64, ptr %t4786
  store i64 %r4880, ptr %t4881
  %r4882 = load i64, ptr %t4881
  %r4883 = call i64 @rt_poke(i64 %r4879,i64 %r4882)
  store i64 %r4883, ptr %t4884
  %r4885 = load i64, ptr %t4787
  store i64 %r4885, ptr %t4886
  %r4887 = load i64, ptr %t4886
  %r4888 = load i64, ptr %t4876
  store i64 %r4888, ptr %t4889
  %r4890 = load i64, ptr %t4889
  %r4891 = call i64 @rt_vec_drop_elem(i64 %r4887,i64 %r4890)
  store i64 %r4891, ptr %t4892
  store i64 0, ptr %t4893
  %r4894 = load i64, ptr %t4893
  ret i64 %r4894
}
define i64 @rt_vec_pop(i64 %a108) {
entry:
  %t4895 = alloca i64
  %t4897 = alloca i64
  %t4900 = alloca i64
  %t4902 = alloca i64
  %t4904 = alloca i64
  %t4907 = alloca i64
  %t4909 = alloca i64
  %t4911 = alloca i64
  %t4912 = alloca i64
  %t4917 = alloca i64
  %t4925 = alloca i64
  %t4927 = alloca i64
  %t4929 = alloca i64
  %t4920 = alloca i64
  %t4931 = alloca i64
  %t4934 = alloca i64
  %t4935 = alloca i64
  %t4939 = alloca i64
  %t4942 = alloca i64
  %t4944 = alloca i64
  %t4945 = alloca i64
  %t4949 = alloca i64
  %t4952 = alloca i64
  %t4954 = alloca i64
  %t4955 = alloca i64
  %t4959 = alloca i64
  %t4960 = alloca i64
  %t4964 = alloca i64
  %t4968 = alloca i64
  %t4971 = alloca i64
  store i64 %a108, ptr %t4895
  %r4896 = load i64, ptr %t4895
  store i64 %r4896, ptr %t4897
  %r4898 = load i64, ptr %t4897
  %r4899 = call i64 @rt_vec_obj(i64 %r4898)
  store i64 %r4899, ptr %t4900
  %r4901 = load i64, ptr %t4900
  store i64 %r4901, ptr %t4902
  %r4903 = load i64, ptr %t4902
  store i64 %r4903, ptr %t4904
  %r4905 = load i64, ptr %t4904
  %r4906 = call i64 @rt_peek(i64 %r4905)
  store i64 %r4906, ptr %t4907
  %r4908 = load i64, ptr %t4907
  store i64 %r4908, ptr %t4909
  %r4910 = load i64, ptr %t4909
  store i64 %r4910, ptr %t4911
  store i64 0, ptr %t4912
  %r4913 = load i64, ptr %t4911
  %r4914 = load i64, ptr %t4912
  %r4915 = icmp sle i64 %r4913, %r4914
  %r4916 = zext i1 %r4915 to i64
  store i64 %r4916, ptr %t4917
  %r4918 = load i64, ptr %t4917
  %r4919 = icmp ne i64 %r4918, 0
  store i64 zeroinitializer, ptr %t4920
  br i1 %r4919, label %L4921, label %L4923
L4921:
  %r4924 = call i64 @rt_m_prefix()
  store i64 %r4924, ptr %t4925
  %r4926 = call i64 @rt_m_pop()
  store i64 %r4926, ptr %t4927
  %r4928 = call i64 @rt_die()
  store i64 %r4928, ptr %t4929
  store i64 0, ptr %t4920
  br label %L4923
L4923:
  %r4930 = load i64, ptr %t4902
  store i64 %r4930, ptr %t4931
  %r4932 = load i64, ptr %t4931
  %r4933 = load i64, ptr %t4909
  store i64 %r4933, ptr %t4934
  store i64 1, ptr %t4935
  %r4936 = load i64, ptr %t4934
  %r4937 = load i64, ptr %t4935
  %r4938 = call i64 @rt_wsub(i64 %r4936, i64 %r4937, i64 7)
  store i64 %r4938, ptr %t4939
  %r4940 = load i64, ptr %t4939
  %r4941 = call i64 @rt_poke(i64 %r4932,i64 %r4940)
  store i64 %r4941, ptr %t4942
  %r4943 = load i64, ptr %t4902
  store i64 %r4943, ptr %t4944
  store i64 16, ptr %t4945
  %r4946 = load i64, ptr %t4944
  %r4947 = load i64, ptr %t4945
  %r4948 = call i64 @rt_wadd(i64 %r4946, i64 %r4947, i64 7)
  store i64 %r4948, ptr %t4949
  %r4950 = load i64, ptr %t4949
  %r4951 = call i64 @rt_peek(i64 %r4950)
  store i64 %r4951, ptr %t4952
  %r4953 = load i64, ptr %t4909
  store i64 %r4953, ptr %t4954
  store i64 1, ptr %t4955
  %r4956 = load i64, ptr %t4954
  %r4957 = load i64, ptr %t4955
  %r4958 = call i64 @rt_wsub(i64 %r4956, i64 %r4957, i64 7)
  store i64 %r4958, ptr %t4959
  store i64 8, ptr %t4960
  %r4961 = load i64, ptr %t4959
  %r4962 = load i64, ptr %t4960
  %r4963 = call i64 @rt_wmul(i64 %r4961, i64 %r4962, i64 7)
  store i64 %r4963, ptr %t4964
  %r4965 = load i64, ptr %t4952
  %r4966 = load i64, ptr %t4964
  %r4967 = call i64 @rt_wadd(i64 %r4965, i64 %r4966, i64 7)
  store i64 %r4967, ptr %t4968
  %r4969 = load i64, ptr %t4968
  %r4970 = call i64 @rt_peek(i64 %r4969)
  store i64 %r4970, ptr %t4971
  %r4972 = load i64, ptr %t4971
  ret i64 %r4972
}
define i64 @rt_continuation(i64 %a109) {
entry:
  %t4973 = alloca i64
  %t4975 = alloca i64
  %t4976 = alloca i64
  %t4981 = alloca i64
  %t4983 = alloca i64
  %t4989 = alloca i64
  %t4990 = alloca i64
  %t4995 = alloca i64
  store i64 %a109, ptr %t4973
  %r4974 = load i64, ptr %t4973
  store i64 %r4974, ptr %t4975
  store i64 128, ptr %t4976
  %r4977 = load i64, ptr %t4975
  %r4978 = load i64, ptr %t4976
  %r4979 = icmp sge i64 %r4977, %r4978
  %r4980 = zext i1 %r4979 to i64
  store i64 %r4980, ptr %t4981
  %r4982 = load i64, ptr %t4981
  store i64 %r4982, ptr %t4983
  %r4984 = load i64, ptr %t4983
  %r4985 = icmp ne i64 %r4984, 0
  br i1 %r4985, label %L4986, label %L4987
L4986:
  %r4988 = load i64, ptr %t4973
  store i64 %r4988, ptr %t4989
  store i64 192, ptr %t4990
  %r4991 = load i64, ptr %t4989
  %r4992 = load i64, ptr %t4990
  %r4993 = icmp slt i64 %r4991, %r4992
  %r4994 = zext i1 %r4993 to i64
  store i64 %r4994, ptr %t4995
  %r4996 = load i64, ptr %t4995
  store i64 %r4996, ptr %t4983
  br label %L4987
L4987:
  %r4997 = load i64, ptr %t4983
  ret i64 %r4997
}
define i64 @rt_str_slice(i64 %a110,i64 %a111,i64 %a112) {
entry:
  %t4998 = alloca i64
  %t4999 = alloca i64
  %t5000 = alloca i64
  %t5002 = alloca i64
  %t5005 = alloca i64
  %t5008 = alloca i64
  %t5010 = alloca i64
  %t5012 = alloca i64
  %t5013 = alloca i64
  %t5018 = alloca i64
  %t5020 = alloca i64
  %t5026 = alloca i64
  %t5028 = alloca i64
  %t5033 = alloca i64
  %t5036 = alloca i64
  %t5042 = alloca i64
  %t5044 = alloca i64
  %t5049 = alloca i64
  %t5058 = alloca i64
  %t5060 = alloca i64
  %t5062 = alloca i64
  %t5053 = alloca i64
  %t5064 = alloca i64
  %t5067 = alloca i64
  %t5068 = alloca i64
  %t5072 = alloca i64
  %t5075 = alloca i64
  %t5077 = alloca i64
  %t5078 = alloca i64
  %t5080 = alloca i64
  %t5082 = alloca i64
  %t5084 = alloca i64
  %t5089 = alloca i64
  %t5097 = alloca i64
  %t5099 = alloca i64
  %t5103 = alloca i64
  %t5106 = alloca i64
  %t5109 = alloca i64
  %t5116 = alloca i64
  %t5112 = alloca i64
  %t5092 = alloca i64
  %t5120 = alloca i64
  %t5122 = alloca i64
  %t5127 = alloca i64
  %t5135 = alloca i64
  %t5137 = alloca i64
  %t5141 = alloca i64
  %t5144 = alloca i64
  %t5147 = alloca i64
  %t5154 = alloca i64
  %t5150 = alloca i64
  %t5130 = alloca i64
  %t5158 = alloca i64
  %t5166 = alloca i64
  %t5168 = alloca i64
  %t5170 = alloca i64
  %t5161 = alloca i64
  %t5172 = alloca i64
  %t5174 = alloca i64
  %t5176 = alloca i64
  %t5178 = alloca i64
  %t5183 = alloca i64
  %t5191 = alloca i64
  %t5194 = alloca i64
  %t5196 = alloca i64
  %t5198 = alloca i64
  %t5201 = alloca i64
  %t5203 = alloca i64
  %t5207 = alloca i64
  %t5210 = alloca i64
  %t5212 = alloca i64
  %t5213 = alloca i64
  %t5217 = alloca i64
  %t5220 = alloca i64
  %t5223 = alloca i64
  %t5226 = alloca i64
  %t5227 = alloca i64
  %t5231 = alloca i64
  %t5234 = alloca i64
  %t5236 = alloca i64
  %t5240 = alloca i64
  %t5243 = alloca i64
  %t5245 = alloca i64
  %t5249 = alloca i64
  %t5255 = alloca i64
  %t5257 = alloca i64
  %t5260 = alloca i64
  %t5262 = alloca i64
  %t5266 = alloca i64
  %t5269 = alloca i64
  %t5186 = alloca i64
  %t5271 = alloca i64
  store i64 %a110, ptr %t4998
  store i64 %a111, ptr %t4999
  store i64 %a112, ptr %t5000
  %r5001 = load i64, ptr %t4998
  store i64 %r5001, ptr %t5002
  %r5003 = load i64, ptr %t5002
  %r5004 = call i64 @rt_sv_obj(i64 %r5003)
  store i64 %r5004, ptr %t5005
  %r5006 = load i64, ptr %t5005
  %r5007 = call i64 @rt_peek(i64 %r5006)
  store i64 %r5007, ptr %t5008
  %r5009 = load i64, ptr %t5008
  store i64 %r5009, ptr %t5010
  %r5011 = load i64, ptr %t4999
  store i64 %r5011, ptr %t5012
  store i64 0, ptr %t5013
  %r5014 = load i64, ptr %t5012
  %r5015 = load i64, ptr %t5013
  %r5016 = icmp slt i64 %r5014, %r5015
  %r5017 = zext i1 %r5016 to i64
  store i64 %r5017, ptr %t5018
  %r5019 = load i64, ptr %t5018
  store i64 %r5019, ptr %t5020
  %r5021 = load i64, ptr %t5020
  %r5022 = icmp ne i64 %r5021, 0
  br i1 %r5022, label %L5024, label %L5023
L5023:
  %r5025 = load i64, ptr %t5000
  store i64 %r5025, ptr %t5026
  %r5027 = load i64, ptr %t4999
  store i64 %r5027, ptr %t5028
  %r5029 = load i64, ptr %t5026
  %r5030 = load i64, ptr %t5028
  %r5031 = icmp slt i64 %r5029, %r5030
  %r5032 = zext i1 %r5031 to i64
  store i64 %r5032, ptr %t5033
  %r5034 = load i64, ptr %t5033
  store i64 %r5034, ptr %t5020
  br label %L5024
L5024:
  %r5035 = load i64, ptr %t5020
  store i64 %r5035, ptr %t5036
  %r5037 = load i64, ptr %t5036
  %r5038 = icmp ne i64 %r5037, 0
  br i1 %r5038, label %L5040, label %L5039
L5039:
  %r5041 = load i64, ptr %t5000
  store i64 %r5041, ptr %t5042
  %r5043 = load i64, ptr %t5010
  store i64 %r5043, ptr %t5044
  %r5045 = load i64, ptr %t5042
  %r5046 = load i64, ptr %t5044
  %r5047 = icmp sgt i64 %r5045, %r5046
  %r5048 = zext i1 %r5047 to i64
  store i64 %r5048, ptr %t5049
  %r5050 = load i64, ptr %t5049
  store i64 %r5050, ptr %t5036
  br label %L5040
L5040:
  %r5051 = load i64, ptr %t5036
  %r5052 = icmp ne i64 %r5051, 0
  store i64 zeroinitializer, ptr %t5053
  br i1 %r5052, label %L5054, label %L5056
L5054:
  %r5057 = call i64 @rt_m_prefix()
  store i64 %r5057, ptr %t5058
  %r5059 = call i64 @rt_m_slice()
  store i64 %r5059, ptr %t5060
  %r5061 = call i64 @rt_die()
  store i64 %r5061, ptr %t5062
  store i64 0, ptr %t5053
  br label %L5056
L5056:
  %r5063 = load i64, ptr %t4998
  store i64 %r5063, ptr %t5064
  %r5065 = load i64, ptr %t5064
  %r5066 = call i64 @rt_sv_obj(i64 %r5065)
  store i64 %r5066, ptr %t5067
  store i64 16, ptr %t5068
  %r5069 = load i64, ptr %t5067
  %r5070 = load i64, ptr %t5068
  %r5071 = call i64 @rt_wadd(i64 %r5069, i64 %r5070, i64 7)
  store i64 %r5071, ptr %t5072
  %r5073 = load i64, ptr %t5072
  %r5074 = call i64 @rt_peek(i64 %r5073)
  store i64 %r5074, ptr %t5075
  %r5076 = load i64, ptr %t5075
  store i64 %r5076, ptr %t5077
  store i64 0, ptr %t5078
  %r5079 = load i64, ptr %t5078
  store i64 %r5079, ptr %t5080
  %r5081 = load i64, ptr %t4999
  store i64 %r5081, ptr %t5082
  %r5083 = load i64, ptr %t5010
  store i64 %r5083, ptr %t5084
  %r5085 = load i64, ptr %t5082
  %r5086 = load i64, ptr %t5084
  %r5087 = icmp slt i64 %r5085, %r5086
  %r5088 = zext i1 %r5087 to i64
  store i64 %r5088, ptr %t5089
  %r5090 = load i64, ptr %t5089
  %r5091 = icmp ne i64 %r5090, 0
  store i64 zeroinitializer, ptr %t5092
  br i1 %r5091, label %L5093, label %L5095
L5093:
  %r5096 = load i64, ptr %t5077
  store i64 %r5096, ptr %t5097
  %r5098 = load i64, ptr %t4999
  store i64 %r5098, ptr %t5099
  %r5100 = load i64, ptr %t5097
  %r5101 = load i64, ptr %t5099
  %r5102 = call i64 @rt_wadd(i64 %r5100, i64 %r5101, i64 7)
  store i64 %r5102, ptr %t5103
  %r5104 = load i64, ptr %t5103
  %r5105 = call i64 @rt_peek8(i64 %r5104)
  store i64 %r5105, ptr %t5106
  %r5107 = load i64, ptr %t5106
  %r5108 = call i64 @rt_continuation(i64 %r5107)
  store i64 %r5108, ptr %t5109
  %r5110 = load i64, ptr %t5109
  %r5111 = icmp ne i64 %r5110, 0
  store i64 zeroinitializer, ptr %t5112
  br i1 %r5111, label %L5113, label %L5115
L5113:
  store i64 1, ptr %t5116
  %r5117 = load i64, ptr %t5116
  store i64 %r5117, ptr %t5080
  store i64 0, ptr %t5112
  br label %L5115
L5115:
  %r5118 = load i64, ptr %t5112
  store i64 %r5118, ptr %t5092
  br label %L5095
L5095:
  %r5119 = load i64, ptr %t5000
  store i64 %r5119, ptr %t5120
  %r5121 = load i64, ptr %t5010
  store i64 %r5121, ptr %t5122
  %r5123 = load i64, ptr %t5120
  %r5124 = load i64, ptr %t5122
  %r5125 = icmp slt i64 %r5123, %r5124
  %r5126 = zext i1 %r5125 to i64
  store i64 %r5126, ptr %t5127
  %r5128 = load i64, ptr %t5127
  %r5129 = icmp ne i64 %r5128, 0
  store i64 zeroinitializer, ptr %t5130
  br i1 %r5129, label %L5131, label %L5133
L5131:
  %r5134 = load i64, ptr %t5077
  store i64 %r5134, ptr %t5135
  %r5136 = load i64, ptr %t5000
  store i64 %r5136, ptr %t5137
  %r5138 = load i64, ptr %t5135
  %r5139 = load i64, ptr %t5137
  %r5140 = call i64 @rt_wadd(i64 %r5138, i64 %r5139, i64 7)
  store i64 %r5140, ptr %t5141
  %r5142 = load i64, ptr %t5141
  %r5143 = call i64 @rt_peek8(i64 %r5142)
  store i64 %r5143, ptr %t5144
  %r5145 = load i64, ptr %t5144
  %r5146 = call i64 @rt_continuation(i64 %r5145)
  store i64 %r5146, ptr %t5147
  %r5148 = load i64, ptr %t5147
  %r5149 = icmp ne i64 %r5148, 0
  store i64 zeroinitializer, ptr %t5150
  br i1 %r5149, label %L5151, label %L5153
L5151:
  store i64 1, ptr %t5154
  %r5155 = load i64, ptr %t5154
  store i64 %r5155, ptr %t5080
  store i64 0, ptr %t5150
  br label %L5153
L5153:
  %r5156 = load i64, ptr %t5150
  store i64 %r5156, ptr %t5130
  br label %L5133
L5133:
  %r5157 = load i64, ptr %t5080
  store i64 %r5157, ptr %t5158
  %r5159 = load i64, ptr %t5158
  %r5160 = icmp ne i64 %r5159, 0
  store i64 zeroinitializer, ptr %t5161
  br i1 %r5160, label %L5162, label %L5164
L5162:
  %r5165 = call i64 @rt_m_prefix()
  store i64 %r5165, ptr %t5166
  %r5167 = call i64 @rt_m_utf8()
  store i64 %r5167, ptr %t5168
  %r5169 = call i64 @rt_die()
  store i64 %r5169, ptr %t5170
  store i64 0, ptr %t5161
  br label %L5164
L5164:
  %r5171 = call i64 @rt_str_new()
  store i64 %r5171, ptr %t5172
  %r5173 = load i64, ptr %t5172
  store i64 %r5173, ptr %t5174
  %r5175 = load i64, ptr %t5000
  store i64 %r5175, ptr %t5176
  %r5177 = load i64, ptr %t4999
  store i64 %r5177, ptr %t5178
  %r5179 = load i64, ptr %t5176
  %r5180 = load i64, ptr %t5178
  %r5181 = icmp sgt i64 %r5179, %r5180
  %r5182 = zext i1 %r5181 to i64
  store i64 %r5182, ptr %t5183
  %r5184 = load i64, ptr %t5183
  %r5185 = icmp ne i64 %r5184, 0
  store i64 zeroinitializer, ptr %t5186
  br i1 %r5185, label %L5187, label %L5189
L5187:
  %r5190 = load i64, ptr %t5174
  store i64 %r5190, ptr %t5191
  %r5192 = load i64, ptr %t5191
  %r5193 = call i64 @rt_sv_obj(i64 %r5192)
  store i64 %r5193, ptr %t5194
  %r5195 = load i64, ptr %t5194
  store i64 %r5195, ptr %t5196
  %r5197 = load i64, ptr %t5196
  store i64 %r5197, ptr %t5198
  %r5199 = load i64, ptr %t5198
  %r5200 = load i64, ptr %t5000
  store i64 %r5200, ptr %t5201
  %r5202 = load i64, ptr %t4999
  store i64 %r5202, ptr %t5203
  %r5204 = load i64, ptr %t5201
  %r5205 = load i64, ptr %t5203
  %r5206 = call i64 @rt_wsub(i64 %r5204, i64 %r5205, i64 7)
  store i64 %r5206, ptr %t5207
  %r5208 = load i64, ptr %t5207
  %r5209 = call i64 @rt_s_reserve(i64 %r5199,i64 %r5208)
  store i64 %r5209, ptr %t5210
  %r5211 = load i64, ptr %t5196
  store i64 %r5211, ptr %t5212
  store i64 16, ptr %t5213
  %r5214 = load i64, ptr %t5212
  %r5215 = load i64, ptr %t5213
  %r5216 = call i64 @rt_wadd(i64 %r5214, i64 %r5215, i64 7)
  store i64 %r5216, ptr %t5217
  %r5218 = load i64, ptr %t5217
  %r5219 = call i64 @rt_peek(i64 %r5218)
  store i64 %r5219, ptr %t5220
  %r5221 = load i64, ptr %t5220
  %r5222 = load i64, ptr %t4998
  store i64 %r5222, ptr %t5223
  %r5224 = load i64, ptr %t5223
  %r5225 = call i64 @rt_sv_obj(i64 %r5224)
  store i64 %r5225, ptr %t5226
  store i64 16, ptr %t5227
  %r5228 = load i64, ptr %t5226
  %r5229 = load i64, ptr %t5227
  %r5230 = call i64 @rt_wadd(i64 %r5228, i64 %r5229, i64 7)
  store i64 %r5230, ptr %t5231
  %r5232 = load i64, ptr %t5231
  %r5233 = call i64 @rt_peek(i64 %r5232)
  store i64 %r5233, ptr %t5234
  %r5235 = load i64, ptr %t4999
  store i64 %r5235, ptr %t5236
  %r5237 = load i64, ptr %t5234
  %r5238 = load i64, ptr %t5236
  %r5239 = call i64 @rt_wadd(i64 %r5237, i64 %r5238, i64 7)
  store i64 %r5239, ptr %t5240
  %r5241 = load i64, ptr %t5240
  %r5242 = load i64, ptr %t5000
  store i64 %r5242, ptr %t5243
  %r5244 = load i64, ptr %t4999
  store i64 %r5244, ptr %t5245
  %r5246 = load i64, ptr %t5243
  %r5247 = load i64, ptr %t5245
  %r5248 = call i64 @rt_wsub(i64 %r5246, i64 %r5247, i64 7)
  store i64 %r5248, ptr %t5249
  %r5250 = load i64, ptr %t5249
  %r5251 = load i64, ptr %t5220
  %r5252 = load i64, ptr %t5240
  %r5253 = load i64, ptr %t5249
  %r5254 = call i64 @memcpy(i64 %r5251, i64 %r5252, i64 %r5253)
  store i64 %r5254, ptr %t5255
  %r5256 = load i64, ptr %t5196
  store i64 %r5256, ptr %t5257
  %r5258 = load i64, ptr %t5257
  %r5259 = load i64, ptr %t5000
  store i64 %r5259, ptr %t5260
  %r5261 = load i64, ptr %t4999
  store i64 %r5261, ptr %t5262
  %r5263 = load i64, ptr %t5260
  %r5264 = load i64, ptr %t5262
  %r5265 = call i64 @rt_wsub(i64 %r5263, i64 %r5264, i64 7)
  store i64 %r5265, ptr %t5266
  %r5267 = load i64, ptr %t5266
  %r5268 = call i64 @rt_poke(i64 %r5258,i64 %r5267)
  store i64 %r5268, ptr %t5269
  store i64 0, ptr %t5186
  br label %L5189
L5189:
  %r5270 = load i64, ptr %t5174
  store i64 %r5270, ptr %t5271
  %r5272 = load i64, ptr %t5271
  ret i64 %r5272
}
define i64 @rt_vec_slice(i64 %a113,i64 %a114,i64 %a115) {
entry:
  %t5273 = alloca i64
  %t5274 = alloca i64
  %t5275 = alloca i64
  %t5277 = alloca i64
  %t5280 = alloca i64
  %t5283 = alloca i64
  %t5285 = alloca i64
  %t5287 = alloca i64
  %t5288 = alloca i64
  %t5293 = alloca i64
  %t5295 = alloca i64
  %t5301 = alloca i64
  %t5303 = alloca i64
  %t5308 = alloca i64
  %t5311 = alloca i64
  %t5317 = alloca i64
  %t5319 = alloca i64
  %t5324 = alloca i64
  %t5333 = alloca i64
  %t5335 = alloca i64
  %t5337 = alloca i64
  %t5328 = alloca i64
  %t5339 = alloca i64
  %t5342 = alloca i64
  %t5343 = alloca i64
  %t5347 = alloca i64
  %t5350 = alloca i64
  %t5352 = alloca i64
  %t5354 = alloca i64
  %t5356 = alloca i64
  %t5358 = alloca i64
  %t5361 = alloca i64
  %t5362 = alloca i64
  %t5366 = alloca i64
  %t5369 = alloca i64
  %t5372 = alloca i64
  %t5374 = alloca i64
  %t5376 = alloca i64
  %t5381 = alloca i64
  %t5389 = alloca i64
  %t5391 = alloca i64
  %t5395 = alloca i64
  %t5397 = alloca i64
  %t5398 = alloca i64
  %t5402 = alloca i64
  %t5407 = alloca i64
  %t5415 = alloca i64
  %t5410 = alloca i64
  %t5417 = alloca i64
  %t5419 = alloca i64
  %t5423 = alloca i64
  %t5424 = alloca i64
  %t5428 = alloca i64
  %t5432 = alloca i64
  %t5434 = alloca i64
  %t5436 = alloca i64
  %t5437 = alloca i64
  %t5442 = alloca i64
  %t5450 = alloca i64
  %t5445 = alloca i64
  %t5452 = alloca i64
  %t5455 = alloca i64
  %t5456 = alloca i64
  %t5460 = alloca i64
  %t5463 = alloca i64
  %t5466 = alloca i64
  %t5468 = alloca i64
  %t5471 = alloca i64
  %t5472 = alloca i64
  %t5476 = alloca i64
  %t5479 = alloca i64
  %t5481 = alloca i64
  %t5485 = alloca i64
  %t5488 = alloca i64
  %t5490 = alloca i64
  %t5492 = alloca i64
  %t5497 = alloca i64
  %t5499 = alloca i64
  %t5504 = alloca i64
  %t5508 = alloca i64
  %t5511 = alloca i64
  %t5514 = alloca i64
  %t5515 = alloca i64
  %t5519 = alloca i64
  %t5522 = alloca i64
  %t5524 = alloca i64
  %t5525 = alloca i64
  %t5529 = alloca i64
  %t5533 = alloca i64
  %t5536 = alloca i64
  %t5539 = alloca i64
  %t5541 = alloca i64
  %t5543 = alloca i64
  %t5545 = alloca i64
  %t5547 = alloca i64
  %t5551 = alloca i64
  %t5552 = alloca i64
  %t5556 = alloca i64
  %t5560 = alloca i64
  %t5563 = alloca i64
  %t5566 = alloca i64
  %t5568 = alloca i64
  %t5571 = alloca i64
  %t5574 = alloca i64
  %t5576 = alloca i64
  %t5580 = alloca i64
  %t5581 = alloca i64
  %t5585 = alloca i64
  %t5588 = alloca i64
  %t5589 = alloca i64
  %t5593 = alloca i64
  %t5384 = alloca i64
  %t5596 = alloca i64
  store i64 %a113, ptr %t5273
  store i64 %a114, ptr %t5274
  store i64 %a115, ptr %t5275
  %r5276 = load i64, ptr %t5273
  store i64 %r5276, ptr %t5277
  %r5278 = load i64, ptr %t5277
  %r5279 = call i64 @rt_vec_obj(i64 %r5278)
  store i64 %r5279, ptr %t5280
  %r5281 = load i64, ptr %t5280
  %r5282 = call i64 @rt_peek(i64 %r5281)
  store i64 %r5282, ptr %t5283
  %r5284 = load i64, ptr %t5283
  store i64 %r5284, ptr %t5285
  %r5286 = load i64, ptr %t5274
  store i64 %r5286, ptr %t5287
  store i64 0, ptr %t5288
  %r5289 = load i64, ptr %t5287
  %r5290 = load i64, ptr %t5288
  %r5291 = icmp slt i64 %r5289, %r5290
  %r5292 = zext i1 %r5291 to i64
  store i64 %r5292, ptr %t5293
  %r5294 = load i64, ptr %t5293
  store i64 %r5294, ptr %t5295
  %r5296 = load i64, ptr %t5295
  %r5297 = icmp ne i64 %r5296, 0
  br i1 %r5297, label %L5299, label %L5298
L5298:
  %r5300 = load i64, ptr %t5275
  store i64 %r5300, ptr %t5301
  %r5302 = load i64, ptr %t5274
  store i64 %r5302, ptr %t5303
  %r5304 = load i64, ptr %t5301
  %r5305 = load i64, ptr %t5303
  %r5306 = icmp slt i64 %r5304, %r5305
  %r5307 = zext i1 %r5306 to i64
  store i64 %r5307, ptr %t5308
  %r5309 = load i64, ptr %t5308
  store i64 %r5309, ptr %t5295
  br label %L5299
L5299:
  %r5310 = load i64, ptr %t5295
  store i64 %r5310, ptr %t5311
  %r5312 = load i64, ptr %t5311
  %r5313 = icmp ne i64 %r5312, 0
  br i1 %r5313, label %L5315, label %L5314
L5314:
  %r5316 = load i64, ptr %t5275
  store i64 %r5316, ptr %t5317
  %r5318 = load i64, ptr %t5285
  store i64 %r5318, ptr %t5319
  %r5320 = load i64, ptr %t5317
  %r5321 = load i64, ptr %t5319
  %r5322 = icmp sgt i64 %r5320, %r5321
  %r5323 = zext i1 %r5322 to i64
  store i64 %r5323, ptr %t5324
  %r5325 = load i64, ptr %t5324
  store i64 %r5325, ptr %t5311
  br label %L5315
L5315:
  %r5326 = load i64, ptr %t5311
  %r5327 = icmp ne i64 %r5326, 0
  store i64 zeroinitializer, ptr %t5328
  br i1 %r5327, label %L5329, label %L5331
L5329:
  %r5332 = call i64 @rt_m_prefix()
  store i64 %r5332, ptr %t5333
  %r5334 = call i64 @rt_m_slice()
  store i64 %r5334, ptr %t5335
  %r5336 = call i64 @rt_die()
  store i64 %r5336, ptr %t5337
  store i64 0, ptr %t5328
  br label %L5331
L5331:
  %r5338 = load i64, ptr %t5273
  store i64 %r5338, ptr %t5339
  %r5340 = load i64, ptr %t5339
  %r5341 = call i64 @rt_v_slot(i64 %r5340)
  store i64 %r5341, ptr %t5342
  store i64 24, ptr %t5343
  %r5344 = load i64, ptr %t5342
  %r5345 = load i64, ptr %t5343
  %r5346 = call i64 @rt_wadd(i64 %r5344, i64 %r5345, i64 7)
  store i64 %r5346, ptr %t5347
  %r5348 = load i64, ptr %t5347
  %r5349 = call i64 @rt_peek(i64 %r5348)
  store i64 %r5349, ptr %t5350
  %r5351 = load i64, ptr %t5350
  store i64 %r5351, ptr %t5352
  %r5353 = call i64 @rt_vec_new()
  store i64 %r5353, ptr %t5354
  %r5355 = load i64, ptr %t5354
  store i64 %r5355, ptr %t5356
  %r5357 = load i64, ptr %t5356
  store i64 %r5357, ptr %t5358
  %r5359 = load i64, ptr %t5358
  %r5360 = call i64 @rt_v_slot(i64 %r5359)
  store i64 %r5360, ptr %t5361
  store i64 24, ptr %t5362
  %r5363 = load i64, ptr %t5361
  %r5364 = load i64, ptr %t5362
  %r5365 = call i64 @rt_wadd(i64 %r5363, i64 %r5364, i64 7)
  store i64 %r5365, ptr %t5366
  %r5367 = load i64, ptr %t5366
  %r5368 = load i64, ptr %t5352
  store i64 %r5368, ptr %t5369
  %r5370 = load i64, ptr %t5369
  %r5371 = call i64 @rt_poke(i64 %r5367,i64 %r5370)
  store i64 %r5371, ptr %t5372
  %r5373 = load i64, ptr %t5275
  store i64 %r5373, ptr %t5374
  %r5375 = load i64, ptr %t5274
  store i64 %r5375, ptr %t5376
  %r5377 = load i64, ptr %t5374
  %r5378 = load i64, ptr %t5376
  %r5379 = icmp sgt i64 %r5377, %r5378
  %r5380 = zext i1 %r5379 to i64
  store i64 %r5380, ptr %t5381
  %r5382 = load i64, ptr %t5381
  %r5383 = icmp ne i64 %r5382, 0
  store i64 zeroinitializer, ptr %t5384
  br i1 %r5383, label %L5385, label %L5387
L5385:
  %r5388 = load i64, ptr %t5275
  store i64 %r5388, ptr %t5389
  %r5390 = load i64, ptr %t5274
  store i64 %r5390, ptr %t5391
  %r5392 = load i64, ptr %t5389
  %r5393 = load i64, ptr %t5391
  %r5394 = call i64 @rt_wsub(i64 %r5392, i64 %r5393, i64 7)
  store i64 %r5394, ptr %t5395
  %r5396 = call i64 @rt_max_word()
  store i64 %r5396, ptr %t5397
  store i64 8, ptr %t5398
  %r5399 = load i64, ptr %t5397
  %r5400 = load i64, ptr %t5398
  %r5401 = call i64 @rt_wquotient(i64 %r5399, i64 %r5400, i64 7)
  store i64 %r5401, ptr %t5402
  %r5403 = load i64, ptr %t5395
  %r5404 = load i64, ptr %t5402
  %r5405 = icmp sgt i64 %r5403, %r5404
  %r5406 = zext i1 %r5405 to i64
  store i64 %r5406, ptr %t5407
  %r5408 = load i64, ptr %t5407
  %r5409 = icmp ne i64 %r5408, 0
  store i64 zeroinitializer, ptr %t5410
  br i1 %r5409, label %L5411, label %L5413
L5411:
  %r5414 = call i64 @rt_sv_fail()
  store i64 %r5414, ptr %t5415
  store i64 0, ptr %t5410
  br label %L5413
L5413:
  %r5416 = load i64, ptr %t5275
  store i64 %r5416, ptr %t5417
  %r5418 = load i64, ptr %t5274
  store i64 %r5418, ptr %t5419
  %r5420 = load i64, ptr %t5417
  %r5421 = load i64, ptr %t5419
  %r5422 = call i64 @rt_wsub(i64 %r5420, i64 %r5421, i64 7)
  store i64 %r5422, ptr %t5423
  store i64 8, ptr %t5424
  %r5425 = load i64, ptr %t5423
  %r5426 = load i64, ptr %t5424
  %r5427 = call i64 @rt_wmul(i64 %r5425, i64 %r5426, i64 7)
  store i64 %r5427, ptr %t5428
  %r5429 = load i64, ptr %t5428
  %r5430 = load i64, ptr %t5428
  %r5431 = call i64 @malloc(i64 %r5430)
  store i64 %r5431, ptr %t5432
  %r5433 = load i64, ptr %t5432
  store i64 %r5433, ptr %t5434
  %r5435 = load i64, ptr %t5434
  store i64 %r5435, ptr %t5436
  store i64 0, ptr %t5437
  %r5438 = load i64, ptr %t5436
  %r5439 = load i64, ptr %t5437
  %r5440 = icmp eq i64 %r5438, %r5439
  %r5441 = zext i1 %r5440 to i64
  store i64 %r5441, ptr %t5442
  %r5443 = load i64, ptr %t5442
  %r5444 = icmp ne i64 %r5443, 0
  store i64 zeroinitializer, ptr %t5445
  br i1 %r5444, label %L5446, label %L5448
L5446:
  %r5449 = call i64 @rt_sv_fail()
  store i64 %r5449, ptr %t5450
  store i64 0, ptr %t5445
  br label %L5448
L5448:
  %r5451 = load i64, ptr %t5356
  store i64 %r5451, ptr %t5452
  %r5453 = load i64, ptr %t5452
  %r5454 = call i64 @rt_v_slot(i64 %r5453)
  store i64 %r5454, ptr %t5455
  store i64 16, ptr %t5456
  %r5457 = load i64, ptr %t5455
  %r5458 = load i64, ptr %t5456
  %r5459 = call i64 @rt_wadd(i64 %r5457, i64 %r5458, i64 7)
  store i64 %r5459, ptr %t5460
  %r5461 = load i64, ptr %t5460
  %r5462 = load i64, ptr %t5434
  store i64 %r5462, ptr %t5463
  %r5464 = load i64, ptr %t5463
  %r5465 = call i64 @rt_poke(i64 %r5461,i64 %r5464)
  store i64 %r5465, ptr %t5466
  %r5467 = load i64, ptr %t5356
  store i64 %r5467, ptr %t5468
  %r5469 = load i64, ptr %t5468
  %r5470 = call i64 @rt_v_slot(i64 %r5469)
  store i64 %r5470, ptr %t5471
  store i64 8, ptr %t5472
  %r5473 = load i64, ptr %t5471
  %r5474 = load i64, ptr %t5472
  %r5475 = call i64 @rt_wadd(i64 %r5473, i64 %r5474, i64 7)
  store i64 %r5475, ptr %t5476
  %r5477 = load i64, ptr %t5476
  %r5478 = load i64, ptr %t5275
  store i64 %r5478, ptr %t5479
  %r5480 = load i64, ptr %t5274
  store i64 %r5480, ptr %t5481
  %r5482 = load i64, ptr %t5479
  %r5483 = load i64, ptr %t5481
  %r5484 = call i64 @rt_wsub(i64 %r5482, i64 %r5483, i64 7)
  store i64 %r5484, ptr %t5485
  %r5486 = load i64, ptr %t5485
  %r5487 = call i64 @rt_poke(i64 %r5477,i64 %r5486)
  store i64 %r5487, ptr %t5488
  %r5489 = load i64, ptr %t5274
  store i64 %r5489, ptr %t5490
  %r5491 = load i64, ptr %t5490
  store i64 %r5491, ptr %t5492
  br label %L5493
L5493:
  %r5496 = load i64, ptr %t5492
  store i64 %r5496, ptr %t5497
  %r5498 = load i64, ptr %t5275
  store i64 %r5498, ptr %t5499
  %r5500 = load i64, ptr %t5497
  %r5501 = load i64, ptr %t5499
  %r5502 = icmp slt i64 %r5500, %r5501
  %r5503 = zext i1 %r5502 to i64
  store i64 %r5503, ptr %t5504
  %r5505 = load i64, ptr %t5504
  %r5506 = icmp ne i64 %r5505, 0
  br i1 %r5506, label %L5494, label %L5495
L5494:
  %r5507 = load i64, ptr %t5352
  store i64 %r5507, ptr %t5508
  %r5509 = load i64, ptr %t5508
  %r5510 = load i64, ptr %t5273
  store i64 %r5510, ptr %t5511
  %r5512 = load i64, ptr %t5511
  %r5513 = call i64 @rt_v_slot(i64 %r5512)
  store i64 %r5513, ptr %t5514
  store i64 16, ptr %t5515
  %r5516 = load i64, ptr %t5514
  %r5517 = load i64, ptr %t5515
  %r5518 = call i64 @rt_wadd(i64 %r5516, i64 %r5517, i64 7)
  store i64 %r5518, ptr %t5519
  %r5520 = load i64, ptr %t5519
  %r5521 = call i64 @rt_peek(i64 %r5520)
  store i64 %r5521, ptr %t5522
  %r5523 = load i64, ptr %t5492
  store i64 %r5523, ptr %t5524
  store i64 8, ptr %t5525
  %r5526 = load i64, ptr %t5524
  %r5527 = load i64, ptr %t5525
  %r5528 = call i64 @rt_wmul(i64 %r5526, i64 %r5527, i64 7)
  store i64 %r5528, ptr %t5529
  %r5530 = load i64, ptr %t5522
  %r5531 = load i64, ptr %t5529
  %r5532 = call i64 @rt_wadd(i64 %r5530, i64 %r5531, i64 7)
  store i64 %r5532, ptr %t5533
  %r5534 = load i64, ptr %t5533
  %r5535 = call i64 @rt_peek(i64 %r5534)
  store i64 %r5535, ptr %t5536
  %r5537 = load i64, ptr %t5536
  %r5538 = call i64 @rt_vec_copy_elem(i64 %r5509,i64 %r5537)
  store i64 %r5538, ptr %t5539
  %r5540 = load i64, ptr %t5539
  store i64 %r5540, ptr %t5541
  %r5542 = load i64, ptr %t5434
  store i64 %r5542, ptr %t5543
  %r5544 = load i64, ptr %t5492
  store i64 %r5544, ptr %t5545
  %r5546 = load i64, ptr %t5274
  store i64 %r5546, ptr %t5547
  %r5548 = load i64, ptr %t5545
  %r5549 = load i64, ptr %t5547
  %r5550 = call i64 @rt_wsub(i64 %r5548, i64 %r5549, i64 7)
  store i64 %r5550, ptr %t5551
  store i64 8, ptr %t5552
  %r5553 = load i64, ptr %t5551
  %r5554 = load i64, ptr %t5552
  %r5555 = call i64 @rt_wmul(i64 %r5553, i64 %r5554, i64 7)
  store i64 %r5555, ptr %t5556
  %r5557 = load i64, ptr %t5543
  %r5558 = load i64, ptr %t5556
  %r5559 = call i64 @rt_wadd(i64 %r5557, i64 %r5558, i64 7)
  store i64 %r5559, ptr %t5560
  %r5561 = load i64, ptr %t5560
  %r5562 = load i64, ptr %t5541
  store i64 %r5562, ptr %t5563
  %r5564 = load i64, ptr %t5563
  %r5565 = call i64 @rt_poke(i64 %r5561,i64 %r5564)
  store i64 %r5565, ptr %t5566
  %r5567 = load i64, ptr %t5356
  store i64 %r5567, ptr %t5568
  %r5569 = load i64, ptr %t5568
  %r5570 = call i64 @rt_v_slot(i64 %r5569)
  store i64 %r5570, ptr %t5571
  %r5572 = load i64, ptr %t5571
  %r5573 = load i64, ptr %t5492
  store i64 %r5573, ptr %t5574
  %r5575 = load i64, ptr %t5274
  store i64 %r5575, ptr %t5576
  %r5577 = load i64, ptr %t5574
  %r5578 = load i64, ptr %t5576
  %r5579 = call i64 @rt_wsub(i64 %r5577, i64 %r5578, i64 7)
  store i64 %r5579, ptr %t5580
  store i64 1, ptr %t5581
  %r5582 = load i64, ptr %t5580
  %r5583 = load i64, ptr %t5581
  %r5584 = call i64 @rt_wadd(i64 %r5582, i64 %r5583, i64 7)
  store i64 %r5584, ptr %t5585
  %r5586 = load i64, ptr %t5585
  %r5587 = call i64 @rt_poke(i64 %r5572,i64 %r5586)
  store i64 %r5587, ptr %t5588
  store i64 1, ptr %t5589
  %r5590 = load i64, ptr %t5492
  %r5591 = load i64, ptr %t5589
  %r5592 = call i64 @rt_wadd(i64 %r5590, i64 %r5591, i64 7)
  store i64 %r5592, ptr %t5593
  %r5594 = load i64, ptr %t5593
  store i64 %r5594, ptr %t5492
  br label %L5493
L5495:
  store i64 0, ptr %t5384
  br label %L5387
L5387:
  %r5595 = load i64, ptr %t5356
  store i64 %r5595, ptr %t5596
  %r5597 = load i64, ptr %t5596
  ret i64 %r5597
}
define i64 @rt_vec_copy(i64 %a116) {
entry:
  %t5598 = alloca i64
  %t5600 = alloca i64
  %t5602 = alloca i64
  %t5605 = alloca i64
  %t5608 = alloca i64
  %t5611 = alloca i64
  %t5614 = alloca i64
  store i64 %a116, ptr %t5598
  %r5599 = load i64, ptr %t5598
  store i64 %r5599, ptr %t5600
  %r5601 = load i64, ptr %t5600
  store i64 0, ptr %t5602
  %r5603 = load i64, ptr %t5602
  %r5604 = load i64, ptr %t5598
  store i64 %r5604, ptr %t5605
  %r5606 = load i64, ptr %t5605
  %r5607 = call i64 @rt_vec_obj(i64 %r5606)
  store i64 %r5607, ptr %t5608
  %r5609 = load i64, ptr %t5608
  %r5610 = call i64 @rt_peek(i64 %r5609)
  store i64 %r5610, ptr %t5611
  %r5612 = load i64, ptr %t5611
  %r5613 = call i64 @rt_vec_slice(i64 %r5601,i64 %r5603,i64 %r5612)
  store i64 %r5613, ptr %t5614
  %r5615 = load i64, ptr %t5614
  ret i64 %r5615
}
define i64 @rt_box_mem(i64 %a117,i64 %a118) {
entry:
  %t5616 = alloca i64
  %t5617 = alloca i64
  %t5619 = alloca i64
  %t5623 = alloca i64
  %t5625 = alloca i64
  %t5627 = alloca i64
  %t5628 = alloca i64
  %t5633 = alloca i64
  %t5641 = alloca i64
  %t5636 = alloca i64
  %t5642 = alloca i64
  %t5644 = alloca i64
  %t5647 = alloca i64
  %t5648 = alloca i64
  %t5652 = alloca i64
  %t5655 = alloca i64
  %t5657 = alloca i64
  %t5660 = alloca i64
  %t5663 = alloca i64
  %t5669 = alloca i64
  %t5671 = alloca i64
  store i64 %a117, ptr %t5616
  store i64 %a118, ptr %t5617
  %r5618 = load i64, ptr %t5617
  store i64 %r5618, ptr %t5619
  %r5620 = load i64, ptr %t5619
  %r5621 = load i64, ptr %t5619
  %r5622 = call i64 @malloc(i64 %r5621)
  store i64 %r5622, ptr %t5623
  %r5624 = load i64, ptr %t5623
  store i64 %r5624, ptr %t5625
  %r5626 = load i64, ptr %t5625
  store i64 %r5626, ptr %t5627
  store i64 0, ptr %t5628
  %r5629 = load i64, ptr %t5627
  %r5630 = load i64, ptr %t5628
  %r5631 = icmp eq i64 %r5629, %r5630
  %r5632 = zext i1 %r5631 to i64
  store i64 %r5632, ptr %t5633
  %r5634 = load i64, ptr %t5633
  %r5635 = icmp ne i64 %r5634, 0
  store i64 zeroinitializer, ptr %t5636
  br i1 %r5635, label %L5637, label %L5639
L5637:
  %r5640 = call i64 @rt_sv_fail()
  store i64 %r5640, ptr %t5641
  store i64 0, ptr %t5636
  br label %L5639
L5639:
  store i64 10, ptr %t5642
  %r5643 = load i64, ptr %t5642
  store i64 10, ptr %t5644
  %r5645 = load i64, ptr %t5644
  %r5646 = call i64 @rt_st(i64 %r5645)
  store i64 %r5646, ptr %t5647
  store i64 1, ptr %t5648
  %r5649 = load i64, ptr %t5647
  %r5650 = load i64, ptr %t5648
  %r5651 = call i64 @rt_wadd(i64 %r5649, i64 %r5650, i64 7)
  store i64 %r5651, ptr %t5652
  %r5653 = load i64, ptr %t5652
  %r5654 = call i64 @rt_set_st(i64 %r5643,i64 %r5653)
  store i64 %r5654, ptr %t5655
  %r5656 = load i64, ptr %t5625
  store i64 %r5656, ptr %t5657
  %r5658 = load i64, ptr %t5657
  %r5659 = load i64, ptr %t5616
  store i64 %r5659, ptr %t5660
  %r5661 = load i64, ptr %t5660
  %r5662 = load i64, ptr %t5617
  store i64 %r5662, ptr %t5663
  %r5664 = load i64, ptr %t5663
  %r5665 = load i64, ptr %t5657
  %r5666 = load i64, ptr %t5660
  %r5667 = load i64, ptr %t5663
  %r5668 = call i64 @memcpy(i64 %r5665, i64 %r5666, i64 %r5667)
  store i64 %r5668, ptr %t5669
  %r5670 = load i64, ptr %t5625
  store i64 %r5670, ptr %t5671
  %r5672 = load i64, ptr %t5671
  ret i64 %r5672
}
define i64 @rt_box_free(i64 %a119) {
entry:
  %t5673 = alloca i64
  %t5675 = alloca i64
  %t5678 = alloca i64
  %t5680 = alloca i64
  %t5683 = alloca i64
  %t5684 = alloca i64
  %t5688 = alloca i64
  %t5691 = alloca i64
  %t5692 = alloca i64
  store i64 %a119, ptr %t5673
  %r5674 = load i64, ptr %t5673
  store i64 %r5674, ptr %t5675
  %r5676 = load i64, ptr %t5675
  %r5677 = load i64, ptr %t5675
  call void @free(i64 %r5677)
  store i64 10, ptr %t5678
  %r5679 = load i64, ptr %t5678
  store i64 10, ptr %t5680
  %r5681 = load i64, ptr %t5680
  %r5682 = call i64 @rt_st(i64 %r5681)
  store i64 %r5682, ptr %t5683
  store i64 1, ptr %t5684
  %r5685 = load i64, ptr %t5683
  %r5686 = load i64, ptr %t5684
  %r5687 = call i64 @rt_wsub(i64 %r5685, i64 %r5686, i64 7)
  store i64 %r5687, ptr %t5688
  %r5689 = load i64, ptr %t5688
  %r5690 = call i64 @rt_set_st(i64 %r5679,i64 %r5689)
  store i64 %r5690, ptr %t5691
  store i64 0, ptr %t5692
  %r5693 = load i64, ptr %t5692
  ret i64 %r5693
}
define i64 @rt_set_hooks(i64 %a120,i64 %a121) {
entry:
  %t5694 = alloca i64
  %t5695 = alloca i64
  %t5696 = alloca i64
  %t5699 = alloca i64
  %t5702 = alloca i64
  %t5703 = alloca i64
  %t5706 = alloca i64
  %t5709 = alloca i64
  store i64 %a120, ptr %t5694
  store i64 %a121, ptr %t5695
  store i64 11, ptr %t5696
  %r5697 = load i64, ptr %t5696
  %r5698 = load i64, ptr %t5694
  store i64 %r5698, ptr %t5699
  %r5700 = load i64, ptr %t5699
  %r5701 = call i64 @rt_set_st(i64 %r5697,i64 %r5700)
  store i64 %r5701, ptr %t5702
  store i64 12, ptr %t5703
  %r5704 = load i64, ptr %t5703
  %r5705 = load i64, ptr %t5695
  store i64 %r5705, ptr %t5706
  %r5707 = load i64, ptr %t5706
  %r5708 = call i64 @rt_set_st(i64 %r5704,i64 %r5707)
  store i64 %r5708, ptr %t5709
  ret i64 0
}
define i64 @rt_runtime_init() {
entry:
  %t5711 = alloca i64
  %t5713 = alloca i64
  %t5715 = alloca i64
  %t5716 = alloca i64
  %t5721 = alloca i64
  %t5728 = alloca i64
  %t5730 = alloca i64
  %t5733 = alloca i64
  %t5734 = alloca i64
  %t5736 = alloca i64
  %t5739 = alloca i64
  %t5724 = alloca i64
  %r5710 = call i64 @tr_stats_wanted()
  store i64 %r5710, ptr %t5711
  %r5712 = load i64, ptr %t5711
  store i64 %r5712, ptr %t5713
  %r5714 = load i64, ptr %t5713
  store i64 %r5714, ptr %t5715
  store i64 0, ptr %t5716
  %r5717 = load i64, ptr %t5715
  %r5718 = load i64, ptr %t5716
  %r5719 = icmp ne i64 %r5717, %r5718
  %r5720 = zext i1 %r5719 to i64
  store i64 %r5720, ptr %t5721
  %r5722 = load i64, ptr %t5721
  %r5723 = icmp ne i64 %r5722, 0
  store i64 zeroinitializer, ptr %t5724
  br i1 %r5723, label %L5725, label %L5727
L5725:
  store i64 13, ptr %t5728
  %r5729 = load i64, ptr %t5728
  store i64 1, ptr %t5730
  %r5731 = load i64, ptr %t5730
  %r5732 = call i64 @rt_set_st(i64 %r5729,i64 %r5731)
  store i64 %r5732, ptr %t5733
  store i64 3, ptr %t5734
  %r5735 = load i64, ptr %t5734
  store i64 1, ptr %t5736
  %r5737 = load i64, ptr %t5736
  %r5738 = call i64 @rt_set_shared(i64 %r5735,i64 %r5737)
  store i64 %r5738, ptr %t5739
  call void @tr_at_exit()
  store i64 0, ptr %t5724
  br label %L5727
L5727:
  %r5740 = load i64, ptr %t5724
  ret i64 %r5740
}
define i64 @rt_set_stats(i64 %a122) {
entry:
  %t5741 = alloca i64
  %t5742 = alloca i64
  %t5745 = alloca i64
  %t5748 = alloca i64
  store i64 %a122, ptr %t5741
  store i64 13, ptr %t5742
  %r5743 = load i64, ptr %t5742
  %r5744 = load i64, ptr %t5741
  store i64 %r5744, ptr %t5745
  %r5746 = load i64, ptr %t5745
  %r5747 = call i64 @rt_set_st(i64 %r5743,i64 %r5746)
  store i64 %r5747, ptr %t5748
  ret i64 0
}
define i64 @rt_runtime_finish() {
entry:
  %t5749 = alloca i64
  %t5752 = alloca i64
  %t5753 = alloca i64
  %t5758 = alloca i64
  %t5761 = alloca i64
  %t5767 = alloca i64
  %t5768 = alloca i64
  %t5771 = alloca i64
  %t5774 = alloca i64
  %t5776 = alloca i64
  %t5777 = alloca i64
  %t5780 = alloca i64
  %t5783 = alloca i64
  %t5785 = alloca i64
  %t5786 = alloca i64
  %t5789 = alloca i64
  %t5792 = alloca i64
  %t5794 = alloca i64
  %t5795 = alloca i64
  %t5798 = alloca i64
  %t5801 = alloca i64
  %t5803 = alloca i64
  %t5804 = alloca i64
  %t5807 = alloca i64
  %t5810 = alloca i64
  %t5811 = alloca i64
  %t5814 = alloca i64
  store i64 13, ptr %t5749
  %r5750 = load i64, ptr %t5749
  %r5751 = call i64 @rt_st(i64 %r5750)
  store i64 %r5751, ptr %t5752
  store i64 0, ptr %t5753
  %r5754 = load i64, ptr %t5752
  %r5755 = load i64, ptr %t5753
  %r5756 = icmp eq i64 %r5754, %r5755
  %r5757 = zext i1 %r5756 to i64
  store i64 %r5757, ptr %t5758
  %r5759 = load i64, ptr %t5758
  %r5760 = icmp ne i64 %r5759, 0
  store i64 zeroinitializer, ptr %t5761
  br i1 %r5760, label %L5762, label %L5764
L5762:
  ret i64 0
L5765:
  store i64 0, ptr %t5761
  br label %L5764
L5764:
  %r5766 = call i64 @rt_m_stats_a()
  store i64 %r5766, ptr %t5767
  store i64 4, ptr %t5768
  %r5769 = load i64, ptr %t5768
  %r5770 = call i64 @rt_st(i64 %r5769)
  store i64 %r5770, ptr %t5771
  %r5772 = load i64, ptr %t5771
  %r5773 = call i64 @rt_err_int(i64 %r5772)
  store i64 %r5773, ptr %t5774
  %r5775 = call i64 @rt_m_stats_b()
  store i64 %r5775, ptr %t5776
  store i64 9, ptr %t5777
  %r5778 = load i64, ptr %t5777
  %r5779 = call i64 @rt_st(i64 %r5778)
  store i64 %r5779, ptr %t5780
  %r5781 = load i64, ptr %t5780
  %r5782 = call i64 @rt_err_int(i64 %r5781)
  store i64 %r5782, ptr %t5783
  %r5784 = call i64 @rt_m_stats_c()
  store i64 %r5784, ptr %t5785
  store i64 10, ptr %t5786
  %r5787 = load i64, ptr %t5786
  %r5788 = call i64 @rt_st(i64 %r5787)
  store i64 %r5788, ptr %t5789
  %r5790 = load i64, ptr %t5789
  %r5791 = call i64 @rt_err_int(i64 %r5790)
  store i64 %r5791, ptr %t5792
  %r5793 = call i64 @rt_m_stats_d()
  store i64 %r5793, ptr %t5794
  store i64 1, ptr %t5795
  %r5796 = load i64, ptr %t5795
  %r5797 = call i64 @rt_st(i64 %r5796)
  store i64 %r5797, ptr %t5798
  %r5799 = load i64, ptr %t5798
  %r5800 = call i64 @rt_err_int(i64 %r5799)
  store i64 %r5800, ptr %t5801
  %r5802 = call i64 @rt_m_stats_b()
  store i64 %r5802, ptr %t5803
  store i64 6, ptr %t5804
  %r5805 = load i64, ptr %t5804
  %r5806 = call i64 @rt_st(i64 %r5805)
  store i64 %r5806, ptr %t5807
  %r5808 = load i64, ptr %t5807
  %r5809 = call i64 @rt_err_int(i64 %r5808)
  store i64 %r5809, ptr %t5810
  store i64 10, ptr %t5811
  %r5812 = load i64, ptr %t5811
  %r5813 = call i64 @rt_err(i64 %r5812)
  store i64 %r5813, ptr %t5814
  ret i64 0
}
define i64 @rt_m_task_args() {
entry:
  %t5815 = alloca i64
  %t5818 = alloca i64
  %t5819 = alloca i64
  %t5822 = alloca i64
  %t5823 = alloca i64
  %t5826 = alloca i64
  %t5827 = alloca i64
  %t5830 = alloca i64
  %t5831 = alloca i64
  %t5834 = alloca i64
  %t5835 = alloca i64
  %t5838 = alloca i64
  %t5839 = alloca i64
  %t5842 = alloca i64
  %t5843 = alloca i64
  %t5846 = alloca i64
  %t5847 = alloca i64
  %t5850 = alloca i64
  %t5851 = alloca i64
  %t5854 = alloca i64
  %t5855 = alloca i64
  %t5858 = alloca i64
  %t5859 = alloca i64
  %t5862 = alloca i64
  %t5863 = alloca i64
  %t5866 = alloca i64
  %t5867 = alloca i64
  %t5870 = alloca i64
  %t5871 = alloca i64
  %t5874 = alloca i64
  %t5875 = alloca i64
  %t5878 = alloca i64
  %t5879 = alloca i64
  %t5882 = alloca i64
  %t5883 = alloca i64
  %t5886 = alloca i64
  %t5887 = alloca i64
  %t5890 = alloca i64
  %t5891 = alloca i64
  %t5894 = alloca i64
  %t5895 = alloca i64
  %t5898 = alloca i64
  %t5899 = alloca i64
  %t5902 = alloca i64
  %t5903 = alloca i64
  %t5906 = alloca i64
  %t5907 = alloca i64
  %t5910 = alloca i64
  %t5911 = alloca i64
  %t5914 = alloca i64
  %t5915 = alloca i64
  %t5918 = alloca i64
  %t5919 = alloca i64
  %t5922 = alloca i64
  store i64 105, ptr %t5815
  %r5816 = load i64, ptr %t5815
  %r5817 = call i64 @rt_err(i64 %r5816)
  store i64 %r5817, ptr %t5818
  store i64 110, ptr %t5819
  %r5820 = load i64, ptr %t5819
  %r5821 = call i64 @rt_err(i64 %r5820)
  store i64 %r5821, ptr %t5822
  store i64 118, ptr %t5823
  %r5824 = load i64, ptr %t5823
  %r5825 = call i64 @rt_err(i64 %r5824)
  store i64 %r5825, ptr %t5826
  store i64 97, ptr %t5827
  %r5828 = load i64, ptr %t5827
  %r5829 = call i64 @rt_err(i64 %r5828)
  store i64 %r5829, ptr %t5830
  store i64 108, ptr %t5831
  %r5832 = load i64, ptr %t5831
  %r5833 = call i64 @rt_err(i64 %r5832)
  store i64 %r5833, ptr %t5834
  store i64 105, ptr %t5835
  %r5836 = load i64, ptr %t5835
  %r5837 = call i64 @rt_err(i64 %r5836)
  store i64 %r5837, ptr %t5838
  store i64 100, ptr %t5839
  %r5840 = load i64, ptr %t5839
  %r5841 = call i64 @rt_err(i64 %r5840)
  store i64 %r5841, ptr %t5842
  store i64 32, ptr %t5843
  %r5844 = load i64, ptr %t5843
  %r5845 = call i64 @rt_err(i64 %r5844)
  store i64 %r5845, ptr %t5846
  store i64 116, ptr %t5847
  %r5848 = load i64, ptr %t5847
  %r5849 = call i64 @rt_err(i64 %r5848)
  store i64 %r5849, ptr %t5850
  store i64 97, ptr %t5851
  %r5852 = load i64, ptr %t5851
  %r5853 = call i64 @rt_err(i64 %r5852)
  store i64 %r5853, ptr %t5854
  store i64 115, ptr %t5855
  %r5856 = load i64, ptr %t5855
  %r5857 = call i64 @rt_err(i64 %r5856)
  store i64 %r5857, ptr %t5858
  store i64 107, ptr %t5859
  %r5860 = load i64, ptr %t5859
  %r5861 = call i64 @rt_err(i64 %r5860)
  store i64 %r5861, ptr %t5862
  store i64 32, ptr %t5863
  %r5864 = load i64, ptr %t5863
  %r5865 = call i64 @rt_err(i64 %r5864)
  store i64 %r5865, ptr %t5866
  store i64 97, ptr %t5867
  %r5868 = load i64, ptr %t5867
  %r5869 = call i64 @rt_err(i64 %r5868)
  store i64 %r5869, ptr %t5870
  store i64 114, ptr %t5871
  %r5872 = load i64, ptr %t5871
  %r5873 = call i64 @rt_err(i64 %r5872)
  store i64 %r5873, ptr %t5874
  store i64 103, ptr %t5875
  %r5876 = load i64, ptr %t5875
  %r5877 = call i64 @rt_err(i64 %r5876)
  store i64 %r5877, ptr %t5878
  store i64 117, ptr %t5879
  %r5880 = load i64, ptr %t5879
  %r5881 = call i64 @rt_err(i64 %r5880)
  store i64 %r5881, ptr %t5882
  store i64 109, ptr %t5883
  %r5884 = load i64, ptr %t5883
  %r5885 = call i64 @rt_err(i64 %r5884)
  store i64 %r5885, ptr %t5886
  store i64 101, ptr %t5887
  %r5888 = load i64, ptr %t5887
  %r5889 = call i64 @rt_err(i64 %r5888)
  store i64 %r5889, ptr %t5890
  store i64 110, ptr %t5891
  %r5892 = load i64, ptr %t5891
  %r5893 = call i64 @rt_err(i64 %r5892)
  store i64 %r5893, ptr %t5894
  store i64 116, ptr %t5895
  %r5896 = load i64, ptr %t5895
  %r5897 = call i64 @rt_err(i64 %r5896)
  store i64 %r5897, ptr %t5898
  store i64 32, ptr %t5899
  %r5900 = load i64, ptr %t5899
  %r5901 = call i64 @rt_err(i64 %r5900)
  store i64 %r5901, ptr %t5902
  store i64 97, ptr %t5903
  %r5904 = load i64, ptr %t5903
  %r5905 = call i64 @rt_err(i64 %r5904)
  store i64 %r5905, ptr %t5906
  store i64 114, ptr %t5907
  %r5908 = load i64, ptr %t5907
  %r5909 = call i64 @rt_err(i64 %r5908)
  store i64 %r5909, ptr %t5910
  store i64 114, ptr %t5911
  %r5912 = load i64, ptr %t5911
  %r5913 = call i64 @rt_err(i64 %r5912)
  store i64 %r5913, ptr %t5914
  store i64 97, ptr %t5915
  %r5916 = load i64, ptr %t5915
  %r5917 = call i64 @rt_err(i64 %r5916)
  store i64 %r5917, ptr %t5918
  store i64 121, ptr %t5919
  %r5920 = load i64, ptr %t5919
  %r5921 = call i64 @rt_err(i64 %r5920)
  store i64 %r5921, ptr %t5922
  ret i64 0
}
define i64 @rt_m_task_alloc() {
entry:
  %t5923 = alloca i64
  %t5926 = alloca i64
  %t5927 = alloca i64
  %t5930 = alloca i64
  %t5931 = alloca i64
  %t5934 = alloca i64
  %t5935 = alloca i64
  %t5938 = alloca i64
  %t5939 = alloca i64
  %t5942 = alloca i64
  %t5943 = alloca i64
  %t5946 = alloca i64
  %t5947 = alloca i64
  %t5950 = alloca i64
  %t5951 = alloca i64
  %t5954 = alloca i64
  %t5955 = alloca i64
  %t5958 = alloca i64
  %t5959 = alloca i64
  %t5962 = alloca i64
  %t5963 = alloca i64
  %t5966 = alloca i64
  %t5967 = alloca i64
  %t5970 = alloca i64
  %t5971 = alloca i64
  %t5974 = alloca i64
  %t5975 = alloca i64
  %t5978 = alloca i64
  %t5979 = alloca i64
  %t5982 = alloca i64
  %t5983 = alloca i64
  %t5986 = alloca i64
  %t5987 = alloca i64
  %t5990 = alloca i64
  %t5991 = alloca i64
  %t5994 = alloca i64
  %t5995 = alloca i64
  %t5998 = alloca i64
  %t5999 = alloca i64
  %t6002 = alloca i64
  %t6003 = alloca i64
  %t6006 = alloca i64
  %t6007 = alloca i64
  %t6010 = alloca i64
  store i64 116, ptr %t5923
  %r5924 = load i64, ptr %t5923
  %r5925 = call i64 @rt_err(i64 %r5924)
  store i64 %r5925, ptr %t5926
  store i64 97, ptr %t5927
  %r5928 = load i64, ptr %t5927
  %r5929 = call i64 @rt_err(i64 %r5928)
  store i64 %r5929, ptr %t5930
  store i64 115, ptr %t5931
  %r5932 = load i64, ptr %t5931
  %r5933 = call i64 @rt_err(i64 %r5932)
  store i64 %r5933, ptr %t5934
  store i64 107, ptr %t5935
  %r5936 = load i64, ptr %t5935
  %r5937 = call i64 @rt_err(i64 %r5936)
  store i64 %r5937, ptr %t5938
  store i64 32, ptr %t5939
  %r5940 = load i64, ptr %t5939
  %r5941 = call i64 @rt_err(i64 %r5940)
  store i64 %r5941, ptr %t5942
  store i64 97, ptr %t5943
  %r5944 = load i64, ptr %t5943
  %r5945 = call i64 @rt_err(i64 %r5944)
  store i64 %r5945, ptr %t5946
  store i64 108, ptr %t5947
  %r5948 = load i64, ptr %t5947
  %r5949 = call i64 @rt_err(i64 %r5948)
  store i64 %r5949, ptr %t5950
  store i64 108, ptr %t5951
  %r5952 = load i64, ptr %t5951
  %r5953 = call i64 @rt_err(i64 %r5952)
  store i64 %r5953, ptr %t5954
  store i64 111, ptr %t5955
  %r5956 = load i64, ptr %t5955
  %r5957 = call i64 @rt_err(i64 %r5956)
  store i64 %r5957, ptr %t5958
  store i64 99, ptr %t5959
  %r5960 = load i64, ptr %t5959
  %r5961 = call i64 @rt_err(i64 %r5960)
  store i64 %r5961, ptr %t5962
  store i64 97, ptr %t5963
  %r5964 = load i64, ptr %t5963
  %r5965 = call i64 @rt_err(i64 %r5964)
  store i64 %r5965, ptr %t5966
  store i64 116, ptr %t5967
  %r5968 = load i64, ptr %t5967
  %r5969 = call i64 @rt_err(i64 %r5968)
  store i64 %r5969, ptr %t5970
  store i64 105, ptr %t5971
  %r5972 = load i64, ptr %t5971
  %r5973 = call i64 @rt_err(i64 %r5972)
  store i64 %r5973, ptr %t5974
  store i64 111, ptr %t5975
  %r5976 = load i64, ptr %t5975
  %r5977 = call i64 @rt_err(i64 %r5976)
  store i64 %r5977, ptr %t5978
  store i64 110, ptr %t5979
  %r5980 = load i64, ptr %t5979
  %r5981 = call i64 @rt_err(i64 %r5980)
  store i64 %r5981, ptr %t5982
  store i64 32, ptr %t5983
  %r5984 = load i64, ptr %t5983
  %r5985 = call i64 @rt_err(i64 %r5984)
  store i64 %r5985, ptr %t5986
  store i64 102, ptr %t5987
  %r5988 = load i64, ptr %t5987
  %r5989 = call i64 @rt_err(i64 %r5988)
  store i64 %r5989, ptr %t5990
  store i64 97, ptr %t5991
  %r5992 = load i64, ptr %t5991
  %r5993 = call i64 @rt_err(i64 %r5992)
  store i64 %r5993, ptr %t5994
  store i64 105, ptr %t5995
  %r5996 = load i64, ptr %t5995
  %r5997 = call i64 @rt_err(i64 %r5996)
  store i64 %r5997, ptr %t5998
  store i64 108, ptr %t5999
  %r6000 = load i64, ptr %t5999
  %r6001 = call i64 @rt_err(i64 %r6000)
  store i64 %r6001, ptr %t6002
  store i64 101, ptr %t6003
  %r6004 = load i64, ptr %t6003
  %r6005 = call i64 @rt_err(i64 %r6004)
  store i64 %r6005, ptr %t6006
  store i64 100, ptr %t6007
  %r6008 = load i64, ptr %t6007
  %r6009 = call i64 @rt_err(i64 %r6008)
  store i64 %r6009, ptr %t6010
  ret i64 0
}
define i64 @rt_m_task_input() {
entry:
  %t6011 = alloca i64
  %t6014 = alloca i64
  %t6015 = alloca i64
  %t6018 = alloca i64
  %t6019 = alloca i64
  %t6022 = alloca i64
  %t6023 = alloca i64
  %t6026 = alloca i64
  %t6027 = alloca i64
  %t6030 = alloca i64
  %t6031 = alloca i64
  %t6034 = alloca i64
  %t6035 = alloca i64
  %t6038 = alloca i64
  %t6039 = alloca i64
  %t6042 = alloca i64
  %t6043 = alloca i64
  %t6046 = alloca i64
  %t6047 = alloca i64
  %t6050 = alloca i64
  %t6051 = alloca i64
  %t6054 = alloca i64
  %t6055 = alloca i64
  %t6058 = alloca i64
  %t6059 = alloca i64
  %t6062 = alloca i64
  %t6063 = alloca i64
  %t6066 = alloca i64
  %t6067 = alloca i64
  %t6070 = alloca i64
  %t6071 = alloca i64
  %t6074 = alloca i64
  %t6075 = alloca i64
  %t6078 = alloca i64
  %t6079 = alloca i64
  %t6082 = alloca i64
  %t6083 = alloca i64
  %t6086 = alloca i64
  %t6087 = alloca i64
  %t6090 = alloca i64
  %t6091 = alloca i64
  %t6094 = alloca i64
  %t6095 = alloca i64
  %t6098 = alloca i64
  %t6099 = alloca i64
  %t6102 = alloca i64
  %t6103 = alloca i64
  %t6106 = alloca i64
  %t6107 = alloca i64
  %t6110 = alloca i64
  %t6111 = alloca i64
  %t6114 = alloca i64
  %t6115 = alloca i64
  %t6118 = alloca i64
  %t6119 = alloca i64
  %t6122 = alloca i64
  %t6123 = alloca i64
  %t6126 = alloca i64
  %t6127 = alloca i64
  %t6130 = alloca i64
  %t6131 = alloca i64
  %t6134 = alloca i64
  store i64 116, ptr %t6011
  %r6012 = load i64, ptr %t6011
  %r6013 = call i64 @rt_err(i64 %r6012)
  store i64 %r6013, ptr %t6014
  store i64 97, ptr %t6015
  %r6016 = load i64, ptr %t6015
  %r6017 = call i64 @rt_err(i64 %r6016)
  store i64 %r6017, ptr %t6018
  store i64 115, ptr %t6019
  %r6020 = load i64, ptr %t6019
  %r6021 = call i64 @rt_err(i64 %r6020)
  store i64 %r6021, ptr %t6022
  store i64 107, ptr %t6023
  %r6024 = load i64, ptr %t6023
  %r6025 = call i64 @rt_err(i64 %r6024)
  store i64 %r6025, ptr %t6026
  store i64 32, ptr %t6027
  %r6028 = load i64, ptr %t6027
  %r6029 = call i64 @rt_err(i64 %r6028)
  store i64 %r6029, ptr %t6030
  store i64 97, ptr %t6031
  %r6032 = load i64, ptr %t6031
  %r6033 = call i64 @rt_err(i64 %r6032)
  store i64 %r6033, ptr %t6034
  store i64 114, ptr %t6035
  %r6036 = load i64, ptr %t6035
  %r6037 = call i64 @rt_err(i64 %r6036)
  store i64 %r6037, ptr %t6038
  store i64 103, ptr %t6039
  %r6040 = load i64, ptr %t6039
  %r6041 = call i64 @rt_err(i64 %r6040)
  store i64 %r6041, ptr %t6042
  store i64 117, ptr %t6043
  %r6044 = load i64, ptr %t6043
  %r6045 = call i64 @rt_err(i64 %r6044)
  store i64 %r6045, ptr %t6046
  store i64 109, ptr %t6047
  %r6048 = load i64, ptr %t6047
  %r6049 = call i64 @rt_err(i64 %r6048)
  store i64 %r6049, ptr %t6050
  store i64 101, ptr %t6051
  %r6052 = load i64, ptr %t6051
  %r6053 = call i64 @rt_err(i64 %r6052)
  store i64 %r6053, ptr %t6054
  store i64 110, ptr %t6055
  %r6056 = load i64, ptr %t6055
  %r6057 = call i64 @rt_err(i64 %r6056)
  store i64 %r6057, ptr %t6058
  store i64 116, ptr %t6059
  %r6060 = load i64, ptr %t6059
  %r6061 = call i64 @rt_err(i64 %r6060)
  store i64 %r6061, ptr %t6062
  store i64 32, ptr %t6063
  %r6064 = load i64, ptr %t6063
  %r6065 = call i64 @rt_err(i64 %r6064)
  store i64 %r6065, ptr %t6066
  store i64 97, ptr %t6067
  %r6068 = load i64, ptr %t6067
  %r6069 = call i64 @rt_err(i64 %r6068)
  store i64 %r6069, ptr %t6070
  store i64 108, ptr %t6071
  %r6072 = load i64, ptr %t6071
  %r6073 = call i64 @rt_err(i64 %r6072)
  store i64 %r6073, ptr %t6074
  store i64 108, ptr %t6075
  %r6076 = load i64, ptr %t6075
  %r6077 = call i64 @rt_err(i64 %r6076)
  store i64 %r6077, ptr %t6078
  store i64 111, ptr %t6079
  %r6080 = load i64, ptr %t6079
  %r6081 = call i64 @rt_err(i64 %r6080)
  store i64 %r6081, ptr %t6082
  store i64 99, ptr %t6083
  %r6084 = load i64, ptr %t6083
  %r6085 = call i64 @rt_err(i64 %r6084)
  store i64 %r6085, ptr %t6086
  store i64 97, ptr %t6087
  %r6088 = load i64, ptr %t6087
  %r6089 = call i64 @rt_err(i64 %r6088)
  store i64 %r6089, ptr %t6090
  store i64 116, ptr %t6091
  %r6092 = load i64, ptr %t6091
  %r6093 = call i64 @rt_err(i64 %r6092)
  store i64 %r6093, ptr %t6094
  store i64 105, ptr %t6095
  %r6096 = load i64, ptr %t6095
  %r6097 = call i64 @rt_err(i64 %r6096)
  store i64 %r6097, ptr %t6098
  store i64 111, ptr %t6099
  %r6100 = load i64, ptr %t6099
  %r6101 = call i64 @rt_err(i64 %r6100)
  store i64 %r6101, ptr %t6102
  store i64 110, ptr %t6103
  %r6104 = load i64, ptr %t6103
  %r6105 = call i64 @rt_err(i64 %r6104)
  store i64 %r6105, ptr %t6106
  store i64 32, ptr %t6107
  %r6108 = load i64, ptr %t6107
  %r6109 = call i64 @rt_err(i64 %r6108)
  store i64 %r6109, ptr %t6110
  store i64 102, ptr %t6111
  %r6112 = load i64, ptr %t6111
  %r6113 = call i64 @rt_err(i64 %r6112)
  store i64 %r6113, ptr %t6114
  store i64 97, ptr %t6115
  %r6116 = load i64, ptr %t6115
  %r6117 = call i64 @rt_err(i64 %r6116)
  store i64 %r6117, ptr %t6118
  store i64 105, ptr %t6119
  %r6120 = load i64, ptr %t6119
  %r6121 = call i64 @rt_err(i64 %r6120)
  store i64 %r6121, ptr %t6122
  store i64 108, ptr %t6123
  %r6124 = load i64, ptr %t6123
  %r6125 = call i64 @rt_err(i64 %r6124)
  store i64 %r6125, ptr %t6126
  store i64 101, ptr %t6127
  %r6128 = load i64, ptr %t6127
  %r6129 = call i64 @rt_err(i64 %r6128)
  store i64 %r6129, ptr %t6130
  store i64 100, ptr %t6131
  %r6132 = load i64, ptr %t6131
  %r6133 = call i64 @rt_err(i64 %r6132)
  store i64 %r6133, ptr %t6134
  ret i64 0
}
define i64 @rt_m_task_start() {
entry:
  %t6135 = alloca i64
  %t6138 = alloca i64
  %t6139 = alloca i64
  %t6142 = alloca i64
  %t6143 = alloca i64
  %t6146 = alloca i64
  %t6147 = alloca i64
  %t6150 = alloca i64
  %t6151 = alloca i64
  %t6154 = alloca i64
  %t6155 = alloca i64
  %t6158 = alloca i64
  %t6159 = alloca i64
  %t6162 = alloca i64
  %t6163 = alloca i64
  %t6166 = alloca i64
  %t6167 = alloca i64
  %t6170 = alloca i64
  %t6171 = alloca i64
  %t6174 = alloca i64
  %t6175 = alloca i64
  %t6178 = alloca i64
  %t6179 = alloca i64
  %t6182 = alloca i64
  %t6183 = alloca i64
  %t6186 = alloca i64
  %t6187 = alloca i64
  %t6190 = alloca i64
  %t6191 = alloca i64
  %t6194 = alloca i64
  %t6195 = alloca i64
  %t6198 = alloca i64
  %t6199 = alloca i64
  %t6202 = alloca i64
  %t6203 = alloca i64
  %t6206 = alloca i64
  %t6207 = alloca i64
  %t6210 = alloca i64
  %t6211 = alloca i64
  %t6214 = alloca i64
  %t6215 = alloca i64
  %t6218 = alloca i64
  %t6219 = alloca i64
  %t6222 = alloca i64
  store i64 119, ptr %t6135
  %r6136 = load i64, ptr %t6135
  %r6137 = call i64 @rt_err(i64 %r6136)
  store i64 %r6137, ptr %t6138
  store i64 111, ptr %t6139
  %r6140 = load i64, ptr %t6139
  %r6141 = call i64 @rt_err(i64 %r6140)
  store i64 %r6141, ptr %t6142
  store i64 114, ptr %t6143
  %r6144 = load i64, ptr %t6143
  %r6145 = call i64 @rt_err(i64 %r6144)
  store i64 %r6145, ptr %t6146
  store i64 107, ptr %t6147
  %r6148 = load i64, ptr %t6147
  %r6149 = call i64 @rt_err(i64 %r6148)
  store i64 %r6149, ptr %t6150
  store i64 101, ptr %t6151
  %r6152 = load i64, ptr %t6151
  %r6153 = call i64 @rt_err(i64 %r6152)
  store i64 %r6153, ptr %t6154
  store i64 114, ptr %t6155
  %r6156 = load i64, ptr %t6155
  %r6157 = call i64 @rt_err(i64 %r6156)
  store i64 %r6157, ptr %t6158
  store i64 32, ptr %t6159
  %r6160 = load i64, ptr %t6159
  %r6161 = call i64 @rt_err(i64 %r6160)
  store i64 %r6161, ptr %t6162
  store i64 99, ptr %t6163
  %r6164 = load i64, ptr %t6163
  %r6165 = call i64 @rt_err(i64 %r6164)
  store i64 %r6165, ptr %t6166
  store i64 114, ptr %t6167
  %r6168 = load i64, ptr %t6167
  %r6169 = call i64 @rt_err(i64 %r6168)
  store i64 %r6169, ptr %t6170
  store i64 101, ptr %t6171
  %r6172 = load i64, ptr %t6171
  %r6173 = call i64 @rt_err(i64 %r6172)
  store i64 %r6173, ptr %t6174
  store i64 97, ptr %t6175
  %r6176 = load i64, ptr %t6175
  %r6177 = call i64 @rt_err(i64 %r6176)
  store i64 %r6177, ptr %t6178
  store i64 116, ptr %t6179
  %r6180 = load i64, ptr %t6179
  %r6181 = call i64 @rt_err(i64 %r6180)
  store i64 %r6181, ptr %t6182
  store i64 105, ptr %t6183
  %r6184 = load i64, ptr %t6183
  %r6185 = call i64 @rt_err(i64 %r6184)
  store i64 %r6185, ptr %t6186
  store i64 111, ptr %t6187
  %r6188 = load i64, ptr %t6187
  %r6189 = call i64 @rt_err(i64 %r6188)
  store i64 %r6189, ptr %t6190
  store i64 110, ptr %t6191
  %r6192 = load i64, ptr %t6191
  %r6193 = call i64 @rt_err(i64 %r6192)
  store i64 %r6193, ptr %t6194
  store i64 32, ptr %t6195
  %r6196 = load i64, ptr %t6195
  %r6197 = call i64 @rt_err(i64 %r6196)
  store i64 %r6197, ptr %t6198
  store i64 102, ptr %t6199
  %r6200 = load i64, ptr %t6199
  %r6201 = call i64 @rt_err(i64 %r6200)
  store i64 %r6201, ptr %t6202
  store i64 97, ptr %t6203
  %r6204 = load i64, ptr %t6203
  %r6205 = call i64 @rt_err(i64 %r6204)
  store i64 %r6205, ptr %t6206
  store i64 105, ptr %t6207
  %r6208 = load i64, ptr %t6207
  %r6209 = call i64 @rt_err(i64 %r6208)
  store i64 %r6209, ptr %t6210
  store i64 108, ptr %t6211
  %r6212 = load i64, ptr %t6211
  %r6213 = call i64 @rt_err(i64 %r6212)
  store i64 %r6213, ptr %t6214
  store i64 101, ptr %t6215
  %r6216 = load i64, ptr %t6215
  %r6217 = call i64 @rt_err(i64 %r6216)
  store i64 %r6217, ptr %t6218
  store i64 100, ptr %t6219
  %r6220 = load i64, ptr %t6219
  %r6221 = call i64 @rt_err(i64 %r6220)
  store i64 %r6221, ptr %t6222
  ret i64 0
}
define i64 @rt_m_task_join() {
entry:
  %t6223 = alloca i64
  %t6226 = alloca i64
  %t6227 = alloca i64
  %t6230 = alloca i64
  %t6231 = alloca i64
  %t6234 = alloca i64
  %t6235 = alloca i64
  %t6238 = alloca i64
  %t6239 = alloca i64
  %t6242 = alloca i64
  %t6243 = alloca i64
  %t6246 = alloca i64
  %t6247 = alloca i64
  %t6250 = alloca i64
  %t6251 = alloca i64
  %t6254 = alloca i64
  %t6255 = alloca i64
  %t6258 = alloca i64
  %t6259 = alloca i64
  %t6262 = alloca i64
  %t6263 = alloca i64
  %t6266 = alloca i64
  store i64 106, ptr %t6223
  %r6224 = load i64, ptr %t6223
  %r6225 = call i64 @rt_err(i64 %r6224)
  store i64 %r6225, ptr %t6226
  store i64 111, ptr %t6227
  %r6228 = load i64, ptr %t6227
  %r6229 = call i64 @rt_err(i64 %r6228)
  store i64 %r6229, ptr %t6230
  store i64 105, ptr %t6231
  %r6232 = load i64, ptr %t6231
  %r6233 = call i64 @rt_err(i64 %r6232)
  store i64 %r6233, ptr %t6234
  store i64 110, ptr %t6235
  %r6236 = load i64, ptr %t6235
  %r6237 = call i64 @rt_err(i64 %r6236)
  store i64 %r6237, ptr %t6238
  store i64 32, ptr %t6239
  %r6240 = load i64, ptr %t6239
  %r6241 = call i64 @rt_err(i64 %r6240)
  store i64 %r6241, ptr %t6242
  store i64 102, ptr %t6243
  %r6244 = load i64, ptr %t6243
  %r6245 = call i64 @rt_err(i64 %r6244)
  store i64 %r6245, ptr %t6246
  store i64 97, ptr %t6247
  %r6248 = load i64, ptr %t6247
  %r6249 = call i64 @rt_err(i64 %r6248)
  store i64 %r6249, ptr %t6250
  store i64 105, ptr %t6251
  %r6252 = load i64, ptr %t6251
  %r6253 = call i64 @rt_err(i64 %r6252)
  store i64 %r6253, ptr %t6254
  store i64 108, ptr %t6255
  %r6256 = load i64, ptr %t6255
  %r6257 = call i64 @rt_err(i64 %r6256)
  store i64 %r6257, ptr %t6258
  store i64 101, ptr %t6259
  %r6260 = load i64, ptr %t6259
  %r6261 = call i64 @rt_err(i64 %r6260)
  store i64 %r6261, ptr %t6262
  store i64 100, ptr %t6263
  %r6264 = load i64, ptr %t6263
  %r6265 = call i64 @rt_err(i64 %r6264)
  store i64 %r6265, ptr %t6266
  ret i64 0
}
define i64 @rt_m_sig_alloc() {
entry:
  %t6267 = alloca i64
  %t6270 = alloca i64
  %t6271 = alloca i64
  %t6274 = alloca i64
  %t6275 = alloca i64
  %t6278 = alloca i64
  %t6279 = alloca i64
  %t6282 = alloca i64
  %t6283 = alloca i64
  %t6286 = alloca i64
  %t6287 = alloca i64
  %t6290 = alloca i64
  %t6291 = alloca i64
  %t6294 = alloca i64
  %t6295 = alloca i64
  %t6298 = alloca i64
  %t6299 = alloca i64
  %t6302 = alloca i64
  %t6303 = alloca i64
  %t6306 = alloca i64
  %t6307 = alloca i64
  %t6310 = alloca i64
  %t6311 = alloca i64
  %t6314 = alloca i64
  %t6315 = alloca i64
  %t6318 = alloca i64
  %t6319 = alloca i64
  %t6322 = alloca i64
  %t6323 = alloca i64
  %t6326 = alloca i64
  %t6327 = alloca i64
  %t6330 = alloca i64
  %t6331 = alloca i64
  %t6334 = alloca i64
  %t6335 = alloca i64
  %t6338 = alloca i64
  %t6339 = alloca i64
  %t6342 = alloca i64
  %t6343 = alloca i64
  %t6346 = alloca i64
  %t6347 = alloca i64
  %t6350 = alloca i64
  %t6351 = alloca i64
  %t6354 = alloca i64
  %t6355 = alloca i64
  %t6358 = alloca i64
  %t6359 = alloca i64
  %t6362 = alloca i64
  store i64 115, ptr %t6267
  %r6268 = load i64, ptr %t6267
  %r6269 = call i64 @rt_err(i64 %r6268)
  store i64 %r6269, ptr %t6270
  store i64 105, ptr %t6271
  %r6272 = load i64, ptr %t6271
  %r6273 = call i64 @rt_err(i64 %r6272)
  store i64 %r6273, ptr %t6274
  store i64 103, ptr %t6275
  %r6276 = load i64, ptr %t6275
  %r6277 = call i64 @rt_err(i64 %r6276)
  store i64 %r6277, ptr %t6278
  store i64 110, ptr %t6279
  %r6280 = load i64, ptr %t6279
  %r6281 = call i64 @rt_err(i64 %r6280)
  store i64 %r6281, ptr %t6282
  store i64 97, ptr %t6283
  %r6284 = load i64, ptr %t6283
  %r6285 = call i64 @rt_err(i64 %r6284)
  store i64 %r6285, ptr %t6286
  store i64 108, ptr %t6287
  %r6288 = load i64, ptr %t6287
  %r6289 = call i64 @rt_err(i64 %r6288)
  store i64 %r6289, ptr %t6290
  store i64 32, ptr %t6291
  %r6292 = load i64, ptr %t6291
  %r6293 = call i64 @rt_err(i64 %r6292)
  store i64 %r6293, ptr %t6294
  store i64 97, ptr %t6295
  %r6296 = load i64, ptr %t6295
  %r6297 = call i64 @rt_err(i64 %r6296)
  store i64 %r6297, ptr %t6298
  store i64 108, ptr %t6299
  %r6300 = load i64, ptr %t6299
  %r6301 = call i64 @rt_err(i64 %r6300)
  store i64 %r6301, ptr %t6302
  store i64 108, ptr %t6303
  %r6304 = load i64, ptr %t6303
  %r6305 = call i64 @rt_err(i64 %r6304)
  store i64 %r6305, ptr %t6306
  store i64 111, ptr %t6307
  %r6308 = load i64, ptr %t6307
  %r6309 = call i64 @rt_err(i64 %r6308)
  store i64 %r6309, ptr %t6310
  store i64 99, ptr %t6311
  %r6312 = load i64, ptr %t6311
  %r6313 = call i64 @rt_err(i64 %r6312)
  store i64 %r6313, ptr %t6314
  store i64 97, ptr %t6315
  %r6316 = load i64, ptr %t6315
  %r6317 = call i64 @rt_err(i64 %r6316)
  store i64 %r6317, ptr %t6318
  store i64 116, ptr %t6319
  %r6320 = load i64, ptr %t6319
  %r6321 = call i64 @rt_err(i64 %r6320)
  store i64 %r6321, ptr %t6322
  store i64 105, ptr %t6323
  %r6324 = load i64, ptr %t6323
  %r6325 = call i64 @rt_err(i64 %r6324)
  store i64 %r6325, ptr %t6326
  store i64 111, ptr %t6327
  %r6328 = load i64, ptr %t6327
  %r6329 = call i64 @rt_err(i64 %r6328)
  store i64 %r6329, ptr %t6330
  store i64 110, ptr %t6331
  %r6332 = load i64, ptr %t6331
  %r6333 = call i64 @rt_err(i64 %r6332)
  store i64 %r6333, ptr %t6334
  store i64 32, ptr %t6335
  %r6336 = load i64, ptr %t6335
  %r6337 = call i64 @rt_err(i64 %r6336)
  store i64 %r6337, ptr %t6338
  store i64 102, ptr %t6339
  %r6340 = load i64, ptr %t6339
  %r6341 = call i64 @rt_err(i64 %r6340)
  store i64 %r6341, ptr %t6342
  store i64 97, ptr %t6343
  %r6344 = load i64, ptr %t6343
  %r6345 = call i64 @rt_err(i64 %r6344)
  store i64 %r6345, ptr %t6346
  store i64 105, ptr %t6347
  %r6348 = load i64, ptr %t6347
  %r6349 = call i64 @rt_err(i64 %r6348)
  store i64 %r6349, ptr %t6350
  store i64 108, ptr %t6351
  %r6352 = load i64, ptr %t6351
  %r6353 = call i64 @rt_err(i64 %r6352)
  store i64 %r6353, ptr %t6354
  store i64 101, ptr %t6355
  %r6356 = load i64, ptr %t6355
  %r6357 = call i64 @rt_err(i64 %r6356)
  store i64 %r6357, ptr %t6358
  store i64 100, ptr %t6359
  %r6360 = load i64, ptr %t6359
  %r6361 = call i64 @rt_err(i64 %r6360)
  store i64 %r6361, ptr %t6362
  ret i64 0
}
define i64 @rt_m_sig_wait() {
entry:
  %t6363 = alloca i64
  %t6366 = alloca i64
  %t6367 = alloca i64
  %t6370 = alloca i64
  %t6371 = alloca i64
  %t6374 = alloca i64
  %t6375 = alloca i64
  %t6378 = alloca i64
  %t6379 = alloca i64
  %t6382 = alloca i64
  %t6383 = alloca i64
  %t6386 = alloca i64
  %t6387 = alloca i64
  %t6390 = alloca i64
  %t6391 = alloca i64
  %t6394 = alloca i64
  %t6395 = alloca i64
  %t6398 = alloca i64
  %t6399 = alloca i64
  %t6402 = alloca i64
  %t6403 = alloca i64
  %t6406 = alloca i64
  %t6407 = alloca i64
  %t6410 = alloca i64
  %t6411 = alloca i64
  %t6414 = alloca i64
  %t6415 = alloca i64
  %t6418 = alloca i64
  %t6419 = alloca i64
  %t6422 = alloca i64
  %t6423 = alloca i64
  %t6426 = alloca i64
  %t6427 = alloca i64
  %t6430 = alloca i64
  %t6431 = alloca i64
  %t6434 = alloca i64
  store i64 115, ptr %t6363
  %r6364 = load i64, ptr %t6363
  %r6365 = call i64 @rt_err(i64 %r6364)
  store i64 %r6365, ptr %t6366
  store i64 105, ptr %t6367
  %r6368 = load i64, ptr %t6367
  %r6369 = call i64 @rt_err(i64 %r6368)
  store i64 %r6369, ptr %t6370
  store i64 103, ptr %t6371
  %r6372 = load i64, ptr %t6371
  %r6373 = call i64 @rt_err(i64 %r6372)
  store i64 %r6373, ptr %t6374
  store i64 110, ptr %t6375
  %r6376 = load i64, ptr %t6375
  %r6377 = call i64 @rt_err(i64 %r6376)
  store i64 %r6377, ptr %t6378
  store i64 97, ptr %t6379
  %r6380 = load i64, ptr %t6379
  %r6381 = call i64 @rt_err(i64 %r6380)
  store i64 %r6381, ptr %t6382
  store i64 108, ptr %t6383
  %r6384 = load i64, ptr %t6383
  %r6385 = call i64 @rt_err(i64 %r6384)
  store i64 %r6385, ptr %t6386
  store i64 32, ptr %t6387
  %r6388 = load i64, ptr %t6387
  %r6389 = call i64 @rt_err(i64 %r6388)
  store i64 %r6389, ptr %t6390
  store i64 119, ptr %t6391
  %r6392 = load i64, ptr %t6391
  %r6393 = call i64 @rt_err(i64 %r6392)
  store i64 %r6393, ptr %t6394
  store i64 97, ptr %t6395
  %r6396 = load i64, ptr %t6395
  %r6397 = call i64 @rt_err(i64 %r6396)
  store i64 %r6397, ptr %t6398
  store i64 105, ptr %t6399
  %r6400 = load i64, ptr %t6399
  %r6401 = call i64 @rt_err(i64 %r6400)
  store i64 %r6401, ptr %t6402
  store i64 116, ptr %t6403
  %r6404 = load i64, ptr %t6403
  %r6405 = call i64 @rt_err(i64 %r6404)
  store i64 %r6405, ptr %t6406
  store i64 32, ptr %t6407
  %r6408 = load i64, ptr %t6407
  %r6409 = call i64 @rt_err(i64 %r6408)
  store i64 %r6409, ptr %t6410
  store i64 102, ptr %t6411
  %r6412 = load i64, ptr %t6411
  %r6413 = call i64 @rt_err(i64 %r6412)
  store i64 %r6413, ptr %t6414
  store i64 97, ptr %t6415
  %r6416 = load i64, ptr %t6415
  %r6417 = call i64 @rt_err(i64 %r6416)
  store i64 %r6417, ptr %t6418
  store i64 105, ptr %t6419
  %r6420 = load i64, ptr %t6419
  %r6421 = call i64 @rt_err(i64 %r6420)
  store i64 %r6421, ptr %t6422
  store i64 108, ptr %t6423
  %r6424 = load i64, ptr %t6423
  %r6425 = call i64 @rt_err(i64 %r6424)
  store i64 %r6425, ptr %t6426
  store i64 101, ptr %t6427
  %r6428 = load i64, ptr %t6427
  %r6429 = call i64 @rt_err(i64 %r6428)
  store i64 %r6429, ptr %t6430
  store i64 100, ptr %t6431
  %r6432 = load i64, ptr %t6431
  %r6433 = call i64 @rt_err(i64 %r6432)
  store i64 %r6433, ptr %t6434
  ret i64 0
}
define i64 @rt_m_task_leak() {
entry:
  %t6435 = alloca i64
  %t6438 = alloca i64
  %t6439 = alloca i64
  %t6442 = alloca i64
  %t6443 = alloca i64
  %t6446 = alloca i64
  %t6447 = alloca i64
  %t6450 = alloca i64
  %t6451 = alloca i64
  %t6454 = alloca i64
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
  store i64 116, ptr %t6435
  %r6436 = load i64, ptr %t6435
  %r6437 = call i64 @rt_err(i64 %r6436)
  store i64 %r6437, ptr %t6438
  store i64 114, ptr %t6439
  %r6440 = load i64, ptr %t6439
  %r6441 = call i64 @rt_err(i64 %r6440)
  store i64 %r6441, ptr %t6442
  store i64 97, ptr %t6443
  %r6444 = load i64, ptr %t6443
  %r6445 = call i64 @rt_err(i64 %r6444)
  store i64 %r6445, ptr %t6446
  store i64 105, ptr %t6447
  %r6448 = load i64, ptr %t6447
  %r6449 = call i64 @rt_err(i64 %r6448)
  store i64 %r6449, ptr %t6450
  store i64 110, ptr %t6451
  %r6452 = load i64, ptr %t6451
  %r6453 = call i64 @rt_err(i64 %r6452)
  store i64 %r6453, ptr %t6454
  store i64 45, ptr %t6455
  %r6456 = load i64, ptr %t6455
  %r6457 = call i64 @rt_err(i64 %r6456)
  store i64 %r6457, ptr %t6458
  store i64 115, ptr %t6459
  %r6460 = load i64, ptr %t6459
  %r6461 = call i64 @rt_err(i64 %r6460)
  store i64 %r6461, ptr %t6462
  store i64 116, ptr %t6463
  %r6464 = load i64, ptr %t6463
  %r6465 = call i64 @rt_err(i64 %r6464)
  store i64 %r6465, ptr %t6466
  store i64 97, ptr %t6467
  %r6468 = load i64, ptr %t6467
  %r6469 = call i64 @rt_err(i64 %r6468)
  store i64 %r6469, ptr %t6470
  store i64 116, ptr %t6471
  %r6472 = load i64, ptr %t6471
  %r6473 = call i64 @rt_err(i64 %r6472)
  store i64 %r6473, ptr %t6474
  store i64 115, ptr %t6475
  %r6476 = load i64, ptr %t6475
  %r6477 = call i64 @rt_err(i64 %r6476)
  store i64 %r6477, ptr %t6478
  store i64 58, ptr %t6479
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
  store i64 108, ptr %t6507
  %r6508 = load i64, ptr %t6507
  %r6509 = call i64 @rt_err(i64 %r6508)
  store i64 %r6509, ptr %t6510
  store i64 101, ptr %t6511
  %r6512 = load i64, ptr %t6511
  %r6513 = call i64 @rt_err(i64 %r6512)
  store i64 %r6513, ptr %t6514
  store i64 97, ptr %t6515
  %r6516 = load i64, ptr %t6515
  %r6517 = call i64 @rt_err(i64 %r6516)
  store i64 %r6517, ptr %t6518
  store i64 107, ptr %t6519
  %r6520 = load i64, ptr %t6519
  %r6521 = call i64 @rt_err(i64 %r6520)
  store i64 %r6521, ptr %t6522
  store i64 32, ptr %t6523
  %r6524 = load i64, ptr %t6523
  %r6525 = call i64 @rt_err(i64 %r6524)
  store i64 %r6525, ptr %t6526
  store i64 115, ptr %t6527
  %r6528 = load i64, ptr %t6527
  %r6529 = call i64 @rt_err(i64 %r6528)
  store i64 %r6529, ptr %t6530
  store i64 116, ptr %t6531
  %r6532 = load i64, ptr %t6531
  %r6533 = call i64 @rt_err(i64 %r6532)
  store i64 %r6533, ptr %t6534
  store i64 114, ptr %t6535
  %r6536 = load i64, ptr %t6535
  %r6537 = call i64 @rt_err(i64 %r6536)
  store i64 %r6537, ptr %t6538
  store i64 105, ptr %t6539
  %r6540 = load i64, ptr %t6539
  %r6541 = call i64 @rt_err(i64 %r6540)
  store i64 %r6541, ptr %t6542
  store i64 110, ptr %t6543
  %r6544 = load i64, ptr %t6543
  %r6545 = call i64 @rt_err(i64 %r6544)
  store i64 %r6545, ptr %t6546
  store i64 103, ptr %t6547
  %r6548 = load i64, ptr %t6547
  %r6549 = call i64 @rt_err(i64 %r6548)
  store i64 %r6549, ptr %t6550
  store i64 115, ptr %t6551
  %r6552 = load i64, ptr %t6551
  %r6553 = call i64 @rt_err(i64 %r6552)
  store i64 %r6553, ptr %t6554
  store i64 61, ptr %t6555
  %r6556 = load i64, ptr %t6555
  %r6557 = call i64 @rt_err(i64 %r6556)
  store i64 %r6557, ptr %t6558
  ret i64 0
}
define i64 @rt_task_fail() {
entry:
  %t6560 = alloca i64
  %r6559 = call i64 @rt_die()
  store i64 %r6559, ptr %t6560
  %r6561 = load i64, ptr %t6560
  ret i64 %r6561
}
define i64 @rt_shared(i64 %a123) {
entry:
  %t6562 = alloca i64
  %t6564 = alloca i64
  %t6566 = alloca i64
  %t6568 = alloca i64
  %t6570 = alloca i64
  %t6571 = alloca i64
  %t6575 = alloca i64
  %t6579 = alloca i64
  %t6582 = alloca i64
  store i64 %a123, ptr %t6562
  %r6563 = call i64 @tr_shared()
  store i64 %r6563, ptr %t6564
  %r6565 = load i64, ptr %t6564
  store i64 %r6565, ptr %t6566
  %r6567 = load i64, ptr %t6566
  store i64 %r6567, ptr %t6568
  %r6569 = load i64, ptr %t6562
  store i64 %r6569, ptr %t6570
  store i64 8, ptr %t6571
  %r6572 = load i64, ptr %t6570
  %r6573 = load i64, ptr %t6571
  %r6574 = call i64 @rt_wmul(i64 %r6572, i64 %r6573, i64 7)
  store i64 %r6574, ptr %t6575
  %r6576 = load i64, ptr %t6568
  %r6577 = load i64, ptr %t6575
  %r6578 = call i64 @rt_wadd(i64 %r6576, i64 %r6577, i64 7)
  store i64 %r6578, ptr %t6579
  %r6580 = load i64, ptr %t6579
  %r6581 = call i64 @rt_peek(i64 %r6580)
  store i64 %r6581, ptr %t6582
  %r6583 = load i64, ptr %t6582
  ret i64 %r6583
}
define i64 @rt_set_shared(i64 %a124,i64 %a125) {
entry:
  %t6584 = alloca i64
  %t6585 = alloca i64
  %t6587 = alloca i64
  %t6589 = alloca i64
  %t6591 = alloca i64
  %t6593 = alloca i64
  %t6594 = alloca i64
  %t6598 = alloca i64
  %t6602 = alloca i64
  %t6605 = alloca i64
  %t6608 = alloca i64
  store i64 %a124, ptr %t6584
  store i64 %a125, ptr %t6585
  %r6586 = call i64 @tr_shared()
  store i64 %r6586, ptr %t6587
  %r6588 = load i64, ptr %t6587
  store i64 %r6588, ptr %t6589
  %r6590 = load i64, ptr %t6589
  store i64 %r6590, ptr %t6591
  %r6592 = load i64, ptr %t6584
  store i64 %r6592, ptr %t6593
  store i64 8, ptr %t6594
  %r6595 = load i64, ptr %t6593
  %r6596 = load i64, ptr %t6594
  %r6597 = call i64 @rt_wmul(i64 %r6595, i64 %r6596, i64 7)
  store i64 %r6597, ptr %t6598
  %r6599 = load i64, ptr %t6591
  %r6600 = load i64, ptr %t6598
  %r6601 = call i64 @rt_wadd(i64 %r6599, i64 %r6600, i64 7)
  store i64 %r6601, ptr %t6602
  %r6603 = load i64, ptr %t6602
  %r6604 = load i64, ptr %t6585
  store i64 %r6604, ptr %t6605
  %r6606 = load i64, ptr %t6605
  %r6607 = call i64 @rt_poke(i64 %r6603,i64 %r6606)
  store i64 %r6607, ptr %t6608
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
  %t6609 = alloca i64
  %t6612 = alloca i64
  %t6613 = alloca i64
  %t6618 = alloca i64
  %t6625 = alloca i64
  %t6627 = alloca i64
  %t6630 = alloca i64
  %t6621 = alloca i64
  store i64 2, ptr %t6609
  %r6610 = load i64, ptr %t6609
  %r6611 = call i64 @rt_shared(i64 %r6610)
  store i64 %r6611, ptr %t6612
  store i64 0, ptr %t6613
  %r6614 = load i64, ptr %t6612
  %r6615 = load i64, ptr %t6613
  %r6616 = icmp eq i64 %r6614, %r6615
  %r6617 = zext i1 %r6616 to i64
  store i64 %r6617, ptr %t6618
  %r6619 = load i64, ptr %t6618
  %r6620 = icmp ne i64 %r6619, 0
  store i64 zeroinitializer, ptr %t6621
  br i1 %r6620, label %L6622, label %L6624
L6622:
  call void @tr_sync_init()
  store i64 2, ptr %t6625
  %r6626 = load i64, ptr %t6625
  store i64 1, ptr %t6627
  %r6628 = load i64, ptr %t6627
  %r6629 = call i64 @rt_set_shared(i64 %r6626,i64 %r6628)
  store i64 %r6629, ptr %t6630
  store i64 0, ptr %t6621
  br label %L6624
L6624:
  %r6631 = load i64, ptr %t6621
  ret i64 %r6631
}
define i64 @rt_task_spawn(i64 %a126,i64 %a127,i64 %a128) {
entry:
  %t6632 = alloca i64
  %t6633 = alloca i64
  %t6634 = alloca i64
  %t6636 = alloca i64
  %t6637 = alloca i64
  %t6642 = alloca i64
  %t6644 = alloca i64
  %t6650 = alloca i64
  %t6651 = alloca i64
  %t6656 = alloca i64
  %t6659 = alloca i64
  %t6665 = alloca i64
  %t6666 = alloca i64
  %t6671 = alloca i64
  %t6673 = alloca i64
  %t6679 = alloca i64
  %t6680 = alloca i64
  %t6685 = alloca i64
  %t6695 = alloca i64
  %t6697 = alloca i64
  %t6699 = alloca i64
  %t6690 = alloca i64
  %t6703 = alloca i64
  %t6704 = alloca i64
  %t6708 = alloca i64
  %t6710 = alloca i64
  %t6712 = alloca i64
  %t6713 = alloca i64
  %t6718 = alloca i64
  %t6726 = alloca i64
  %t6728 = alloca i64
  %t6730 = alloca i64
  %t6721 = alloca i64
  %t6734 = alloca i64
  %t6736 = alloca i64
  %t6739 = alloca i64
  %t6741 = alloca i64
  %t6742 = alloca i64
  %t6746 = alloca i64
  %t6748 = alloca i64
  %t6751 = alloca i64
  %t6753 = alloca i64
  %t6754 = alloca i64
  %t6758 = alloca i64
  %t6760 = alloca i64
  %t6763 = alloca i64
  %t6765 = alloca i64
  %t6766 = alloca i64
  %t6770 = alloca i64
  %t6772 = alloca i64
  %t6775 = alloca i64
  %t6777 = alloca i64
  %t6778 = alloca i64
  %t6782 = alloca i64
  %t6785 = alloca i64
  %t6788 = alloca i64
  %t6790 = alloca i64
  %t6791 = alloca i64
  %t6796 = alloca i64
  %t6804 = alloca i64
  %t6805 = alloca i64
  %t6809 = alloca i64
  %t6813 = alloca i64
  %t6815 = alloca i64
  %t6817 = alloca i64
  %t6818 = alloca i64
  %t6823 = alloca i64
  %t6831 = alloca i64
  %t6833 = alloca i64
  %t6835 = alloca i64
  %t6826 = alloca i64
  %t6839 = alloca i64
  %t6842 = alloca i64
  %t6845 = alloca i64
  %t6846 = alloca i64
  %t6850 = alloca i64
  %t6856 = alloca i64
  %t6858 = alloca i64
  %t6859 = alloca i64
  %t6863 = alloca i64
  %t6866 = alloca i64
  %t6869 = alloca i64
  %t6799 = alloca i64
  %t6871 = alloca i64
  %t6874 = alloca i64
  %t6879 = alloca i64
  %t6881 = alloca i64
  %t6883 = alloca i64
  %t6884 = alloca i64
  %t6889 = alloca i64
  %t6897 = alloca i64
  %t6899 = alloca i64
  %t6901 = alloca i64
  %t6892 = alloca i64
  %t6905 = alloca i64
  %t6908 = alloca i64
  %t6911 = alloca i64
  %t6913 = alloca i64
  store i64 %a126, ptr %t6632
  store i64 %a127, ptr %t6633
  store i64 %a128, ptr %t6634
  %r6635 = load i64, ptr %t6634
  store i64 %r6635, ptr %t6636
  store i64 0, ptr %t6637
  %r6638 = load i64, ptr %t6636
  %r6639 = load i64, ptr %t6637
  %r6640 = icmp slt i64 %r6638, %r6639
  %r6641 = zext i1 %r6640 to i64
  store i64 %r6641, ptr %t6642
  %r6643 = load i64, ptr %t6642
  store i64 %r6643, ptr %t6644
  %r6645 = load i64, ptr %t6644
  %r6646 = icmp ne i64 %r6645, 0
  br i1 %r6646, label %L6648, label %L6647
L6647:
  %r6649 = load i64, ptr %t6634
  store i64 %r6649, ptr %t6650
  store i64 64, ptr %t6651
  %r6652 = load i64, ptr %t6650
  %r6653 = load i64, ptr %t6651
  %r6654 = icmp sgt i64 %r6652, %r6653
  %r6655 = zext i1 %r6654 to i64
  store i64 %r6655, ptr %t6656
  %r6657 = load i64, ptr %t6656
  store i64 %r6657, ptr %t6644
  br label %L6648
L6648:
  %r6658 = load i64, ptr %t6644
  store i64 %r6658, ptr %t6659
  %r6660 = load i64, ptr %t6659
  %r6661 = icmp ne i64 %r6660, 0
  br i1 %r6661, label %L6663, label %L6662
L6662:
  %r6664 = load i64, ptr %t6634
  store i64 %r6664, ptr %t6665
  store i64 0, ptr %t6666
  %r6667 = load i64, ptr %t6665
  %r6668 = load i64, ptr %t6666
  %r6669 = icmp sgt i64 %r6667, %r6668
  %r6670 = zext i1 %r6669 to i64
  store i64 %r6670, ptr %t6671
  %r6672 = load i64, ptr %t6671
  store i64 %r6672, ptr %t6673
  %r6674 = load i64, ptr %t6673
  %r6675 = icmp ne i64 %r6674, 0
  br i1 %r6675, label %L6676, label %L6677
L6676:
  %r6678 = load i64, ptr %t6633
  store i64 %r6678, ptr %t6679
  store i64 0, ptr %t6680
  %r6681 = load i64, ptr %t6679
  %r6682 = load i64, ptr %t6680
  %r6683 = icmp eq i64 %r6681, %r6682
  %r6684 = zext i1 %r6683 to i64
  store i64 %r6684, ptr %t6685
  %r6686 = load i64, ptr %t6685
  store i64 %r6686, ptr %t6673
  br label %L6677
L6677:
  %r6687 = load i64, ptr %t6673
  store i64 %r6687, ptr %t6659
  br label %L6663
L6663:
  %r6688 = load i64, ptr %t6659
  %r6689 = icmp ne i64 %r6688, 0
  store i64 zeroinitializer, ptr %t6690
  br i1 %r6689, label %L6691, label %L6693
L6691:
  %r6694 = call i64 @rt_m_prefix()
  store i64 %r6694, ptr %t6695
  %r6696 = call i64 @rt_m_task_args()
  store i64 %r6696, ptr %t6697
  %r6698 = call i64 @rt_task_fail()
  store i64 %r6698, ptr %t6699
  %r6700 = load i64, ptr %t6699
  ret i64 %r6700
L6701:
  store i64 0, ptr %t6690
  br label %L6693
L6693:
  %r6702 = call i64 @rt_task_ready()
  store i64 %r6702, ptr %t6703
  store i64 40, ptr %t6704
  %r6705 = load i64, ptr %t6704
  %r6706 = load i64, ptr %t6704
  %r6707 = call i64 @malloc(i64 %r6706)
  store i64 %r6707, ptr %t6708
  %r6709 = load i64, ptr %t6708
  store i64 %r6709, ptr %t6710
  %r6711 = load i64, ptr %t6710
  store i64 %r6711, ptr %t6712
  store i64 0, ptr %t6713
  %r6714 = load i64, ptr %t6712
  %r6715 = load i64, ptr %t6713
  %r6716 = icmp eq i64 %r6714, %r6715
  %r6717 = zext i1 %r6716 to i64
  store i64 %r6717, ptr %t6718
  %r6719 = load i64, ptr %t6718
  %r6720 = icmp ne i64 %r6719, 0
  store i64 zeroinitializer, ptr %t6721
  br i1 %r6720, label %L6722, label %L6724
L6722:
  %r6725 = call i64 @rt_m_prefix()
  store i64 %r6725, ptr %t6726
  %r6727 = call i64 @rt_m_task_alloc()
  store i64 %r6727, ptr %t6728
  %r6729 = call i64 @rt_task_fail()
  store i64 %r6729, ptr %t6730
  %r6731 = load i64, ptr %t6730
  ret i64 %r6731
L6732:
  store i64 0, ptr %t6721
  br label %L6724
L6724:
  %r6733 = load i64, ptr %t6710
  store i64 %r6733, ptr %t6734
  %r6735 = load i64, ptr %t6734
  store i64 0, ptr %t6736
  %r6737 = load i64, ptr %t6736
  %r6738 = call i64 @rt_poke(i64 %r6735,i64 %r6737)
  store i64 %r6738, ptr %t6739
  %r6740 = load i64, ptr %t6710
  store i64 %r6740, ptr %t6741
  store i64 8, ptr %t6742
  %r6743 = load i64, ptr %t6741
  %r6744 = load i64, ptr %t6742
  %r6745 = call i64 @rt_wadd(i64 %r6743, i64 %r6744, i64 7)
  store i64 %r6745, ptr %t6746
  %r6747 = load i64, ptr %t6746
  store i64 0, ptr %t6748
  %r6749 = load i64, ptr %t6748
  %r6750 = call i64 @rt_poke(i64 %r6747,i64 %r6749)
  store i64 %r6750, ptr %t6751
  %r6752 = load i64, ptr %t6710
  store i64 %r6752, ptr %t6753
  store i64 16, ptr %t6754
  %r6755 = load i64, ptr %t6753
  %r6756 = load i64, ptr %t6754
  %r6757 = call i64 @rt_wadd(i64 %r6755, i64 %r6756, i64 7)
  store i64 %r6757, ptr %t6758
  %r6759 = load i64, ptr %t6758
  store i64 0, ptr %t6760
  %r6761 = load i64, ptr %t6760
  %r6762 = call i64 @rt_poke(i64 %r6759,i64 %r6761)
  store i64 %r6762, ptr %t6763
  %r6764 = load i64, ptr %t6710
  store i64 %r6764, ptr %t6765
  store i64 24, ptr %t6766
  %r6767 = load i64, ptr %t6765
  %r6768 = load i64, ptr %t6766
  %r6769 = call i64 @rt_wadd(i64 %r6767, i64 %r6768, i64 7)
  store i64 %r6769, ptr %t6770
  %r6771 = load i64, ptr %t6770
  store i64 0, ptr %t6772
  %r6773 = load i64, ptr %t6772
  %r6774 = call i64 @rt_poke(i64 %r6771,i64 %r6773)
  store i64 %r6774, ptr %t6775
  %r6776 = load i64, ptr %t6710
  store i64 %r6776, ptr %t6777
  store i64 32, ptr %t6778
  %r6779 = load i64, ptr %t6777
  %r6780 = load i64, ptr %t6778
  %r6781 = call i64 @rt_wadd(i64 %r6779, i64 %r6780, i64 7)
  store i64 %r6781, ptr %t6782
  %r6783 = load i64, ptr %t6782
  %r6784 = load i64, ptr %t6634
  store i64 %r6784, ptr %t6785
  %r6786 = load i64, ptr %t6785
  %r6787 = call i64 @rt_poke(i64 %r6783,i64 %r6786)
  store i64 %r6787, ptr %t6788
  %r6789 = load i64, ptr %t6634
  store i64 %r6789, ptr %t6790
  store i64 0, ptr %t6791
  %r6792 = load i64, ptr %t6790
  %r6793 = load i64, ptr %t6791
  %r6794 = icmp sgt i64 %r6792, %r6793
  %r6795 = zext i1 %r6794 to i64
  store i64 %r6795, ptr %t6796
  %r6797 = load i64, ptr %t6796
  %r6798 = icmp ne i64 %r6797, 0
  store i64 zeroinitializer, ptr %t6799
  br i1 %r6798, label %L6800, label %L6802
L6800:
  %r6803 = load i64, ptr %t6634
  store i64 %r6803, ptr %t6804
  store i64 8, ptr %t6805
  %r6806 = load i64, ptr %t6804
  %r6807 = load i64, ptr %t6805
  %r6808 = call i64 @rt_wmul(i64 %r6806, i64 %r6807, i64 7)
  store i64 %r6808, ptr %t6809
  %r6810 = load i64, ptr %t6809
  %r6811 = load i64, ptr %t6809
  %r6812 = call i64 @malloc(i64 %r6811)
  store i64 %r6812, ptr %t6813
  %r6814 = load i64, ptr %t6813
  store i64 %r6814, ptr %t6815
  %r6816 = load i64, ptr %t6815
  store i64 %r6816, ptr %t6817
  store i64 0, ptr %t6818
  %r6819 = load i64, ptr %t6817
  %r6820 = load i64, ptr %t6818
  %r6821 = icmp eq i64 %r6819, %r6820
  %r6822 = zext i1 %r6821 to i64
  store i64 %r6822, ptr %t6823
  %r6824 = load i64, ptr %t6823
  %r6825 = icmp ne i64 %r6824, 0
  store i64 zeroinitializer, ptr %t6826
  br i1 %r6825, label %L6827, label %L6829
L6827:
  %r6830 = call i64 @rt_m_prefix()
  store i64 %r6830, ptr %t6831
  %r6832 = call i64 @rt_m_task_input()
  store i64 %r6832, ptr %t6833
  %r6834 = call i64 @rt_task_fail()
  store i64 %r6834, ptr %t6835
  %r6836 = load i64, ptr %t6835
  ret i64 %r6836
L6837:
  store i64 0, ptr %t6826
  br label %L6829
L6829:
  %r6838 = load i64, ptr %t6815
  store i64 %r6838, ptr %t6839
  %r6840 = load i64, ptr %t6839
  %r6841 = load i64, ptr %t6633
  store i64 %r6841, ptr %t6842
  %r6843 = load i64, ptr %t6842
  %r6844 = load i64, ptr %t6634
  store i64 %r6844, ptr %t6845
  store i64 8, ptr %t6846
  %r6847 = load i64, ptr %t6845
  %r6848 = load i64, ptr %t6846
  %r6849 = call i64 @rt_wmul(i64 %r6847, i64 %r6848, i64 7)
  store i64 %r6849, ptr %t6850
  %r6851 = load i64, ptr %t6850
  %r6852 = load i64, ptr %t6839
  %r6853 = load i64, ptr %t6842
  %r6854 = load i64, ptr %t6850
  %r6855 = call i64 @memcpy(i64 %r6852, i64 %r6853, i64 %r6854)
  store i64 %r6855, ptr %t6856
  %r6857 = load i64, ptr %t6710
  store i64 %r6857, ptr %t6858
  store i64 8, ptr %t6859
  %r6860 = load i64, ptr %t6858
  %r6861 = load i64, ptr %t6859
  %r6862 = call i64 @rt_wadd(i64 %r6860, i64 %r6861, i64 7)
  store i64 %r6862, ptr %t6863
  %r6864 = load i64, ptr %t6863
  %r6865 = load i64, ptr %t6815
  store i64 %r6865, ptr %t6866
  %r6867 = load i64, ptr %t6866
  %r6868 = call i64 @rt_poke(i64 %r6864,i64 %r6867)
  store i64 %r6868, ptr %t6869
  store i64 0, ptr %t6799
  br label %L6802
L6802:
  %r6870 = load i64, ptr %t6632
  store i64 %r6870, ptr %t6871
  %r6872 = load i64, ptr %t6871
  %r6873 = load i64, ptr %t6710
  store i64 %r6873, ptr %t6874
  %r6875 = load i64, ptr %t6874
  %r6876 = load i64, ptr %t6871
  %r6877 = load i64, ptr %t6874
  %r6878 = call i64 @tr_thread_start(i64 %r6876, i64 %r6877)
  store i64 %r6878, ptr %t6879
  %r6880 = load i64, ptr %t6879
  store i64 %r6880, ptr %t6881
  %r6882 = load i64, ptr %t6881
  store i64 %r6882, ptr %t6883
  store i64 0, ptr %t6884
  %r6885 = load i64, ptr %t6883
  %r6886 = load i64, ptr %t6884
  %r6887 = icmp eq i64 %r6885, %r6886
  %r6888 = zext i1 %r6887 to i64
  store i64 %r6888, ptr %t6889
  %r6890 = load i64, ptr %t6889
  %r6891 = icmp ne i64 %r6890, 0
  store i64 zeroinitializer, ptr %t6892
  br i1 %r6891, label %L6893, label %L6895
L6893:
  %r6896 = call i64 @rt_m_prefix()
  store i64 %r6896, ptr %t6897
  %r6898 = call i64 @rt_m_task_start()
  store i64 %r6898, ptr %t6899
  %r6900 = call i64 @rt_task_fail()
  store i64 %r6900, ptr %t6901
  %r6902 = load i64, ptr %t6901
  ret i64 %r6902
L6903:
  store i64 0, ptr %t6892
  br label %L6895
L6895:
  %r6904 = load i64, ptr %t6710
  store i64 %r6904, ptr %t6905
  %r6906 = load i64, ptr %t6905
  %r6907 = load i64, ptr %t6881
  store i64 %r6907, ptr %t6908
  %r6909 = load i64, ptr %t6908
  %r6910 = call i64 @rt_poke(i64 %r6906,i64 %r6909)
  store i64 %r6910, ptr %t6911
  %r6912 = load i64, ptr %t6710
  store i64 %r6912, ptr %t6913
  %r6914 = load i64, ptr %t6913
  ret i64 %r6914
}
define i64 @rt_task_join(i64 %a129) {
entry:
  %t6915 = alloca i64
  %t6917 = alloca i64
  %t6920 = alloca i64
  %t6924 = alloca i64
  %t6926 = alloca i64
  %t6928 = alloca i64
  %t6929 = alloca i64
  %t6934 = alloca i64
  %t6942 = alloca i64
  %t6944 = alloca i64
  %t6946 = alloca i64
  %t6937 = alloca i64
  %t6950 = alloca i64
  %t6951 = alloca i64
  %t6955 = alloca i64
  %t6958 = alloca i64
  %t6960 = alloca i64
  %t6962 = alloca i64
  %t6963 = alloca i64
  %t6967 = alloca i64
  %t6970 = alloca i64
  %t6971 = alloca i64
  %t6976 = alloca i64
  %t6984 = alloca i64
  %t6985 = alloca i64
  %t6989 = alloca i64
  %t6992 = alloca i64
  %t6979 = alloca i64
  %t6996 = alloca i64
  %t7000 = alloca i64
  store i64 %a129, ptr %t6915
  %r6916 = load i64, ptr %t6915
  store i64 %r6916, ptr %t6917
  %r6918 = load i64, ptr %t6917
  %r6919 = call i64 @rt_peek(i64 %r6918)
  store i64 %r6919, ptr %t6920
  %r6921 = load i64, ptr %t6920
  %r6922 = load i64, ptr %t6920
  %r6923 = call i64 @tr_thread_join(i64 %r6922)
  store i64 %r6923, ptr %t6924
  %r6925 = load i64, ptr %t6924
  store i64 %r6925, ptr %t6926
  %r6927 = load i64, ptr %t6926
  store i64 %r6927, ptr %t6928
  store i64 0, ptr %t6929
  %r6930 = load i64, ptr %t6928
  %r6931 = load i64, ptr %t6929
  %r6932 = icmp eq i64 %r6930, %r6931
  %r6933 = zext i1 %r6932 to i64
  store i64 %r6933, ptr %t6934
  %r6935 = load i64, ptr %t6934
  %r6936 = icmp ne i64 %r6935, 0
  store i64 zeroinitializer, ptr %t6937
  br i1 %r6936, label %L6938, label %L6940
L6938:
  %r6941 = call i64 @rt_m_prefix()
  store i64 %r6941, ptr %t6942
  %r6943 = call i64 @rt_m_task_join()
  store i64 %r6943, ptr %t6944
  %r6945 = call i64 @rt_task_fail()
  store i64 %r6945, ptr %t6946
  %r6947 = load i64, ptr %t6946
  ret i64 %r6947
L6948:
  store i64 0, ptr %t6937
  br label %L6940
L6940:
  %r6949 = load i64, ptr %t6915
  store i64 %r6949, ptr %t6950
  store i64 16, ptr %t6951
  %r6952 = load i64, ptr %t6950
  %r6953 = load i64, ptr %t6951
  %r6954 = call i64 @rt_wadd(i64 %r6952, i64 %r6953, i64 7)
  store i64 %r6954, ptr %t6955
  %r6956 = load i64, ptr %t6955
  %r6957 = call i64 @rt_peek(i64 %r6956)
  store i64 %r6957, ptr %t6958
  %r6959 = load i64, ptr %t6958
  store i64 %r6959, ptr %t6960
  %r6961 = load i64, ptr %t6915
  store i64 %r6961, ptr %t6962
  store i64 8, ptr %t6963
  %r6964 = load i64, ptr %t6962
  %r6965 = load i64, ptr %t6963
  %r6966 = call i64 @rt_wadd(i64 %r6964, i64 %r6965, i64 7)
  store i64 %r6966, ptr %t6967
  %r6968 = load i64, ptr %t6967
  %r6969 = call i64 @rt_peek(i64 %r6968)
  store i64 %r6969, ptr %t6970
  store i64 0, ptr %t6971
  %r6972 = load i64, ptr %t6970
  %r6973 = load i64, ptr %t6971
  %r6974 = icmp ne i64 %r6972, %r6973
  %r6975 = zext i1 %r6974 to i64
  store i64 %r6975, ptr %t6976
  %r6977 = load i64, ptr %t6976
  %r6978 = icmp ne i64 %r6977, 0
  store i64 zeroinitializer, ptr %t6979
  br i1 %r6978, label %L6980, label %L6982
L6980:
  %r6983 = load i64, ptr %t6915
  store i64 %r6983, ptr %t6984
  store i64 8, ptr %t6985
  %r6986 = load i64, ptr %t6984
  %r6987 = load i64, ptr %t6985
  %r6988 = call i64 @rt_wadd(i64 %r6986, i64 %r6987, i64 7)
  store i64 %r6988, ptr %t6989
  %r6990 = load i64, ptr %t6989
  %r6991 = call i64 @rt_peek(i64 %r6990)
  store i64 %r6991, ptr %t6992
  %r6993 = load i64, ptr %t6992
  %r6994 = load i64, ptr %t6992
  call void @free(i64 %r6994)
  store i64 0, ptr %t6979
  br label %L6982
L6982:
  %r6995 = load i64, ptr %t6915
  store i64 %r6995, ptr %t6996
  %r6997 = load i64, ptr %t6996
  %r6998 = load i64, ptr %t6996
  call void @free(i64 %r6998)
  %r6999 = load i64, ptr %t6960
  store i64 %r6999, ptr %t7000
  %r7001 = load i64, ptr %t7000
  ret i64 %r7001
}
define i64 @rt_task_cancel(i64 %a130) {
entry:
  %t7002 = alloca i64
  %t7004 = alloca i64
  %t7006 = alloca i64
  %t7007 = alloca i64
  %t7011 = alloca i64
  %t7013 = alloca i64
  %t7016 = alloca i64
  %t7018 = alloca i64
  %t7020 = alloca i64
  %t7023 = alloca i64
  %t7024 = alloca i64
  store i64 %a130, ptr %t7002
  %r7003 = call i64 @rt_lock()
  store i64 %r7003, ptr %t7004
  %r7005 = load i64, ptr %t7002
  store i64 %r7005, ptr %t7006
  store i64 24, ptr %t7007
  %r7008 = load i64, ptr %t7006
  %r7009 = load i64, ptr %t7007
  %r7010 = call i64 @rt_wadd(i64 %r7008, i64 %r7009, i64 7)
  store i64 %r7010, ptr %t7011
  %r7012 = load i64, ptr %t7011
  store i64 1, ptr %t7013
  %r7014 = load i64, ptr %t7013
  %r7015 = call i64 @rt_poke(i64 %r7012,i64 %r7014)
  store i64 %r7015, ptr %t7016
  %r7017 = call i64 @rt_unlock()
  store i64 %r7017, ptr %t7018
  %r7019 = load i64, ptr %t7002
  store i64 %r7019, ptr %t7020
  %r7021 = load i64, ptr %t7020
  %r7022 = call i64 @rt_task_join(i64 %r7021)
  store i64 %r7022, ptr %t7023
  store i64 0, ptr %t7024
  %r7025 = load i64, ptr %t7024
  ret i64 %r7025
}
define i64 @rt_task_cancelled() {
entry:
  %t7026 = alloca i64
  %t7029 = alloca i64
  %t7031 = alloca i64
  %t7033 = alloca i64
  %t7034 = alloca i64
  %t7039 = alloca i64
  %t7046 = alloca i64
  %t7042 = alloca i64
  %t7050 = alloca i64
  %t7052 = alloca i64
  %t7053 = alloca i64
  %t7057 = alloca i64
  %t7060 = alloca i64
  %t7062 = alloca i64
  %t7064 = alloca i64
  %t7066 = alloca i64
  %t7067 = alloca i64
  %t7072 = alloca i64
  %t7079 = alloca i64
  %t7075 = alloca i64
  %t7082 = alloca i64
  store i64 14, ptr %t7026
  %r7027 = load i64, ptr %t7026
  %r7028 = call i64 @rt_st(i64 %r7027)
  store i64 %r7028, ptr %t7029
  %r7030 = load i64, ptr %t7029
  store i64 %r7030, ptr %t7031
  %r7032 = load i64, ptr %t7031
  store i64 %r7032, ptr %t7033
  store i64 0, ptr %t7034
  %r7035 = load i64, ptr %t7033
  %r7036 = load i64, ptr %t7034
  %r7037 = icmp eq i64 %r7035, %r7036
  %r7038 = zext i1 %r7037 to i64
  store i64 %r7038, ptr %t7039
  %r7040 = load i64, ptr %t7039
  %r7041 = icmp ne i64 %r7040, 0
  store i64 zeroinitializer, ptr %t7042
  br i1 %r7041, label %L7043, label %L7045
L7043:
  store i64 0, ptr %t7046
  %r7047 = load i64, ptr %t7046
  ret i64 %r7047
L7048:
  store i64 0, ptr %t7042
  br label %L7045
L7045:
  %r7049 = call i64 @rt_lock()
  store i64 %r7049, ptr %t7050
  %r7051 = load i64, ptr %t7031
  store i64 %r7051, ptr %t7052
  store i64 24, ptr %t7053
  %r7054 = load i64, ptr %t7052
  %r7055 = load i64, ptr %t7053
  %r7056 = call i64 @rt_wadd(i64 %r7054, i64 %r7055, i64 7)
  store i64 %r7056, ptr %t7057
  %r7058 = load i64, ptr %t7057
  %r7059 = call i64 @rt_peek(i64 %r7058)
  store i64 %r7059, ptr %t7060
  %r7061 = load i64, ptr %t7060
  store i64 %r7061, ptr %t7062
  %r7063 = call i64 @rt_unlock()
  store i64 %r7063, ptr %t7064
  %r7065 = load i64, ptr %t7062
  store i64 %r7065, ptr %t7066
  store i64 0, ptr %t7067
  %r7068 = load i64, ptr %t7066
  %r7069 = load i64, ptr %t7067
  %r7070 = icmp ne i64 %r7068, %r7069
  %r7071 = zext i1 %r7070 to i64
  store i64 %r7071, ptr %t7072
  %r7073 = load i64, ptr %t7072
  %r7074 = icmp ne i64 %r7073, 0
  store i64 zeroinitializer, ptr %t7075
  br i1 %r7074, label %L7076, label %L7078
L7076:
  store i64 1, ptr %t7079
  %r7080 = load i64, ptr %t7079
  ret i64 %r7080
L7081:
  store i64 0, ptr %t7075
  br label %L7078
L7078:
  store i64 0, ptr %t7082
  %r7083 = load i64, ptr %t7082
  ret i64 %r7083
}
define i64 @rt_task_enter(i64 %a131) {
entry:
  %t7084 = alloca i64
  %t7085 = alloca i64
  %t7088 = alloca i64
  %t7091 = alloca i64
  %t7092 = alloca i64
  store i64 %a131, ptr %t7084
  store i64 14, ptr %t7085
  %r7086 = load i64, ptr %t7085
  %r7087 = load i64, ptr %t7084
  store i64 %r7087, ptr %t7088
  %r7089 = load i64, ptr %t7088
  %r7090 = call i64 @rt_set_st(i64 %r7086,i64 %r7089)
  store i64 %r7090, ptr %t7091
  store i64 0, ptr %t7092
  %r7093 = load i64, ptr %t7092
  ret i64 %r7093
}
define i64 @rt_task_cells(i64 %a132) {
entry:
  %t7094 = alloca i64
  %t7096 = alloca i64
  %t7097 = alloca i64
  %t7101 = alloca i64
  %t7104 = alloca i64
  store i64 %a132, ptr %t7094
  %r7095 = load i64, ptr %t7094
  store i64 %r7095, ptr %t7096
  store i64 8, ptr %t7097
  %r7098 = load i64, ptr %t7096
  %r7099 = load i64, ptr %t7097
  %r7100 = call i64 @rt_wadd(i64 %r7098, i64 %r7099, i64 7)
  store i64 %r7100, ptr %t7101
  %r7102 = load i64, ptr %t7101
  %r7103 = call i64 @rt_peek(i64 %r7102)
  store i64 %r7103, ptr %t7104
  %r7105 = load i64, ptr %t7104
  ret i64 %r7105
}
define i64 @rt_task_leave(i64 %a133,i64 %a134) {
entry:
  %t7106 = alloca i64
  %t7107 = alloca i64
  %t7109 = alloca i64
  %t7110 = alloca i64
  %t7114 = alloca i64
  %t7117 = alloca i64
  %t7120 = alloca i64
  %t7121 = alloca i64
  %t7124 = alloca i64
  %t7125 = alloca i64
  %t7130 = alloca i64
  %t7132 = alloca i64
  %t7137 = alloca i64
  %t7140 = alloca i64
  %t7141 = alloca i64
  %t7146 = alloca i64
  %t7148 = alloca i64
  %t7153 = alloca i64
  %t7156 = alloca i64
  %t7157 = alloca i64
  %t7162 = alloca i64
  %t7165 = alloca i64
  %t7170 = alloca i64
  %t7173 = alloca i64
  %t7174 = alloca i64
  %t7179 = alloca i64
  %t7189 = alloca i64
  %t7190 = alloca i64
  %t7193 = alloca i64
  %t7196 = alloca i64
  %t7198 = alloca i64
  %t7199 = alloca i64
  %t7202 = alloca i64
  %t7205 = alloca i64
  %t7207 = alloca i64
  %t7208 = alloca i64
  %t7211 = alloca i64
  %t7214 = alloca i64
  %t7215 = alloca i64
  %t7218 = alloca i64
  %t7184 = alloca i64
  %t7219 = alloca i64
  %t7222 = alloca i64
  %t7223 = alloca i64
  %t7228 = alloca i64
  %t7235 = alloca i64
  %t7238 = alloca i64
  %t7231 = alloca i64
  %t7241 = alloca i64
  %t7244 = alloca i64
  %t7245 = alloca i64
  %t7250 = alloca i64
  %t7257 = alloca i64
  %t7260 = alloca i64
  %t7253 = alloca i64
  %t7263 = alloca i64
  %t7265 = alloca i64
  %t7268 = alloca i64
  %t7269 = alloca i64
  %t7271 = alloca i64
  %t7274 = alloca i64
  %t7275 = alloca i64
  store i64 %a133, ptr %t7106
  store i64 %a134, ptr %t7107
  %r7108 = load i64, ptr %t7106
  store i64 %r7108, ptr %t7109
  store i64 16, ptr %t7110
  %r7111 = load i64, ptr %t7109
  %r7112 = load i64, ptr %t7110
  %r7113 = call i64 @rt_wadd(i64 %r7111, i64 %r7112, i64 7)
  store i64 %r7113, ptr %t7114
  %r7115 = load i64, ptr %t7114
  %r7116 = load i64, ptr %t7107
  store i64 %r7116, ptr %t7117
  %r7118 = load i64, ptr %t7117
  %r7119 = call i64 @rt_poke(i64 %r7115,i64 %r7118)
  store i64 %r7119, ptr %t7120
  store i64 3, ptr %t7121
  %r7122 = load i64, ptr %t7121
  %r7123 = call i64 @rt_shared(i64 %r7122)
  store i64 %r7123, ptr %t7124
  store i64 0, ptr %t7125
  %r7126 = load i64, ptr %t7124
  %r7127 = load i64, ptr %t7125
  %r7128 = icmp ne i64 %r7126, %r7127
  %r7129 = zext i1 %r7128 to i64
  store i64 %r7129, ptr %t7130
  %r7131 = load i64, ptr %t7130
  store i64 %r7131, ptr %t7132
  %r7133 = load i64, ptr %t7132
  %r7134 = icmp ne i64 %r7133, 0
  br i1 %r7134, label %L7135, label %L7136
L7135:
  store i64 4, ptr %t7137
  %r7138 = load i64, ptr %t7137
  %r7139 = call i64 @rt_st(i64 %r7138)
  store i64 %r7139, ptr %t7140
  store i64 0, ptr %t7141
  %r7142 = load i64, ptr %t7140
  %r7143 = load i64, ptr %t7141
  %r7144 = icmp ne i64 %r7142, %r7143
  %r7145 = zext i1 %r7144 to i64
  store i64 %r7145, ptr %t7146
  %r7147 = load i64, ptr %t7146
  store i64 %r7147, ptr %t7148
  %r7149 = load i64, ptr %t7148
  %r7150 = icmp ne i64 %r7149, 0
  br i1 %r7150, label %L7152, label %L7151
L7151:
  store i64 9, ptr %t7153
  %r7154 = load i64, ptr %t7153
  %r7155 = call i64 @rt_st(i64 %r7154)
  store i64 %r7155, ptr %t7156
  store i64 0, ptr %t7157
  %r7158 = load i64, ptr %t7156
  %r7159 = load i64, ptr %t7157
  %r7160 = icmp ne i64 %r7158, %r7159
  %r7161 = zext i1 %r7160 to i64
  store i64 %r7161, ptr %t7162
  %r7163 = load i64, ptr %t7162
  store i64 %r7163, ptr %t7148
  br label %L7152
L7152:
  %r7164 = load i64, ptr %t7148
  store i64 %r7164, ptr %t7165
  %r7166 = load i64, ptr %t7165
  %r7167 = icmp ne i64 %r7166, 0
  br i1 %r7167, label %L7169, label %L7168
L7168:
  store i64 10, ptr %t7170
  %r7171 = load i64, ptr %t7170
  %r7172 = call i64 @rt_st(i64 %r7171)
  store i64 %r7172, ptr %t7173
  store i64 0, ptr %t7174
  %r7175 = load i64, ptr %t7173
  %r7176 = load i64, ptr %t7174
  %r7177 = icmp ne i64 %r7175, %r7176
  %r7178 = zext i1 %r7177 to i64
  store i64 %r7178, ptr %t7179
  %r7180 = load i64, ptr %t7179
  store i64 %r7180, ptr %t7165
  br label %L7169
L7169:
  %r7181 = load i64, ptr %t7165
  store i64 %r7181, ptr %t7132
  br label %L7136
L7136:
  %r7182 = load i64, ptr %t7132
  %r7183 = icmp ne i64 %r7182, 0
  store i64 zeroinitializer, ptr %t7184
  br i1 %r7183, label %L7185, label %L7187
L7185:
  %r7188 = call i64 @rt_m_task_leak()
  store i64 %r7188, ptr %t7189
  store i64 4, ptr %t7190
  %r7191 = load i64, ptr %t7190
  %r7192 = call i64 @rt_st(i64 %r7191)
  store i64 %r7192, ptr %t7193
  %r7194 = load i64, ptr %t7193
  %r7195 = call i64 @rt_err_int(i64 %r7194)
  store i64 %r7195, ptr %t7196
  %r7197 = call i64 @rt_m_stats_b()
  store i64 %r7197, ptr %t7198
  store i64 9, ptr %t7199
  %r7200 = load i64, ptr %t7199
  %r7201 = call i64 @rt_st(i64 %r7200)
  store i64 %r7201, ptr %t7202
  %r7203 = load i64, ptr %t7202
  %r7204 = call i64 @rt_err_int(i64 %r7203)
  store i64 %r7204, ptr %t7205
  %r7206 = call i64 @rt_m_stats_c()
  store i64 %r7206, ptr %t7207
  store i64 10, ptr %t7208
  %r7209 = load i64, ptr %t7208
  %r7210 = call i64 @rt_st(i64 %r7209)
  store i64 %r7210, ptr %t7211
  %r7212 = load i64, ptr %t7211
  %r7213 = call i64 @rt_err_int(i64 %r7212)
  store i64 %r7213, ptr %t7214
  store i64 10, ptr %t7215
  %r7216 = load i64, ptr %t7215
  %r7217 = call i64 @rt_err(i64 %r7216)
  store i64 %r7217, ptr %t7218
  store i64 0, ptr %t7184
  br label %L7187
L7187:
  store i64 0, ptr %t7219
  %r7220 = load i64, ptr %t7219
  %r7221 = call i64 @rt_st(i64 %r7220)
  store i64 %r7221, ptr %t7222
  store i64 0, ptr %t7223
  %r7224 = load i64, ptr %t7222
  %r7225 = load i64, ptr %t7223
  %r7226 = icmp ne i64 %r7224, %r7225
  %r7227 = zext i1 %r7226 to i64
  store i64 %r7227, ptr %t7228
  %r7229 = load i64, ptr %t7228
  %r7230 = icmp ne i64 %r7229, 0
  store i64 zeroinitializer, ptr %t7231
  br i1 %r7230, label %L7232, label %L7234
L7232:
  store i64 0, ptr %t7235
  %r7236 = load i64, ptr %t7235
  %r7237 = call i64 @rt_st(i64 %r7236)
  store i64 %r7237, ptr %t7238
  %r7239 = load i64, ptr %t7238
  %r7240 = load i64, ptr %t7238
  call void @free(i64 %r7240)
  store i64 0, ptr %t7231
  br label %L7234
L7234:
  store i64 5, ptr %t7241
  %r7242 = load i64, ptr %t7241
  %r7243 = call i64 @rt_st(i64 %r7242)
  store i64 %r7243, ptr %t7244
  store i64 0, ptr %t7245
  %r7246 = load i64, ptr %t7244
  %r7247 = load i64, ptr %t7245
  %r7248 = icmp ne i64 %r7246, %r7247
  %r7249 = zext i1 %r7248 to i64
  store i64 %r7249, ptr %t7250
  %r7251 = load i64, ptr %t7250
  %r7252 = icmp ne i64 %r7251, 0
  store i64 zeroinitializer, ptr %t7253
  br i1 %r7252, label %L7254, label %L7256
L7254:
  store i64 5, ptr %t7257
  %r7258 = load i64, ptr %t7257
  %r7259 = call i64 @rt_st(i64 %r7258)
  store i64 %r7259, ptr %t7260
  %r7261 = load i64, ptr %t7260
  %r7262 = load i64, ptr %t7260
  call void @free(i64 %r7262)
  store i64 0, ptr %t7253
  br label %L7256
L7256:
  store i64 0, ptr %t7263
  %r7264 = load i64, ptr %t7263
  store i64 0, ptr %t7265
  %r7266 = load i64, ptr %t7265
  %r7267 = call i64 @rt_set_st(i64 %r7264,i64 %r7266)
  store i64 %r7267, ptr %t7268
  store i64 5, ptr %t7269
  %r7270 = load i64, ptr %t7269
  store i64 0, ptr %t7271
  %r7272 = load i64, ptr %t7271
  %r7273 = call i64 @rt_set_st(i64 %r7270,i64 %r7272)
  store i64 %r7273, ptr %t7274
  store i64 0, ptr %t7275
  %r7276 = load i64, ptr %t7275
  ret i64 %r7276
}
define i64 @rt_task_emit(i64 %a135,i64 %a136) {
entry:
  %t7277 = alloca i64
  %t7278 = alloca i64
  %t7280 = alloca i64
  %t7281 = alloca i64
  %t7285 = alloca i64
  %t7287 = alloca i64
  %t7289 = alloca i64
  %t7290 = alloca i64
  %t7295 = alloca i64
  %t7303 = alloca i64
  %t7305 = alloca i64
  %t7307 = alloca i64
  %t7298 = alloca i64
  %t7311 = alloca i64
  %t7314 = alloca i64
  %t7317 = alloca i64
  %t7319 = alloca i64
  %t7320 = alloca i64
  %t7324 = alloca i64
  %t7327 = alloca i64
  %t7330 = alloca i64
  %t7332 = alloca i64
  %t7333 = alloca i64
  %t7337 = alloca i64
  %t7339 = alloca i64
  %t7342 = alloca i64
  %t7344 = alloca i64
  %t7345 = alloca i64
  %t7348 = alloca i64
  %t7349 = alloca i64
  %t7354 = alloca i64
  %t7361 = alloca i64
  %t7364 = alloca i64
  %t7367 = alloca i64
  %t7368 = alloca i64
  %t7371 = alloca i64
  %t7372 = alloca i64
  %t7376 = alloca i64
  %t7379 = alloca i64
  %t7382 = alloca i64
  %t7357 = alloca i64
  %t7383 = alloca i64
  %t7386 = alloca i64
  %t7389 = alloca i64
  %t7391 = alloca i64
  %t7392 = alloca i64
  store i64 %a135, ptr %t7277
  store i64 %a136, ptr %t7278
  %r7279 = call i64 @rt_task_ready()
  store i64 %r7279, ptr %t7280
  store i64 24, ptr %t7281
  %r7282 = load i64, ptr %t7281
  %r7283 = load i64, ptr %t7281
  %r7284 = call i64 @malloc(i64 %r7283)
  store i64 %r7284, ptr %t7285
  %r7286 = load i64, ptr %t7285
  store i64 %r7286, ptr %t7287
  %r7288 = load i64, ptr %t7287
  store i64 %r7288, ptr %t7289
  store i64 0, ptr %t7290
  %r7291 = load i64, ptr %t7289
  %r7292 = load i64, ptr %t7290
  %r7293 = icmp eq i64 %r7291, %r7292
  %r7294 = zext i1 %r7293 to i64
  store i64 %r7294, ptr %t7295
  %r7296 = load i64, ptr %t7295
  %r7297 = icmp ne i64 %r7296, 0
  store i64 zeroinitializer, ptr %t7298
  br i1 %r7297, label %L7299, label %L7301
L7299:
  %r7302 = call i64 @rt_m_prefix()
  store i64 %r7302, ptr %t7303
  %r7304 = call i64 @rt_m_sig_alloc()
  store i64 %r7304, ptr %t7305
  %r7306 = call i64 @rt_task_fail()
  store i64 %r7306, ptr %t7307
  %r7308 = load i64, ptr %t7307
  ret i64 %r7308
L7309:
  store i64 0, ptr %t7298
  br label %L7301
L7301:
  %r7310 = load i64, ptr %t7287
  store i64 %r7310, ptr %t7311
  %r7312 = load i64, ptr %t7311
  %r7313 = load i64, ptr %t7277
  store i64 %r7313, ptr %t7314
  %r7315 = load i64, ptr %t7314
  %r7316 = call i64 @rt_poke(i64 %r7312,i64 %r7315)
  store i64 %r7316, ptr %t7317
  %r7318 = load i64, ptr %t7287
  store i64 %r7318, ptr %t7319
  store i64 8, ptr %t7320
  %r7321 = load i64, ptr %t7319
  %r7322 = load i64, ptr %t7320
  %r7323 = call i64 @rt_wadd(i64 %r7321, i64 %r7322, i64 7)
  store i64 %r7323, ptr %t7324
  %r7325 = load i64, ptr %t7324
  %r7326 = load i64, ptr %t7278
  store i64 %r7326, ptr %t7327
  %r7328 = load i64, ptr %t7327
  %r7329 = call i64 @rt_poke(i64 %r7325,i64 %r7328)
  store i64 %r7329, ptr %t7330
  %r7331 = load i64, ptr %t7287
  store i64 %r7331, ptr %t7332
  store i64 16, ptr %t7333
  %r7334 = load i64, ptr %t7332
  %r7335 = load i64, ptr %t7333
  %r7336 = call i64 @rt_wadd(i64 %r7334, i64 %r7335, i64 7)
  store i64 %r7336, ptr %t7337
  %r7338 = load i64, ptr %t7337
  store i64 0, ptr %t7339
  %r7340 = load i64, ptr %t7339
  %r7341 = call i64 @rt_poke(i64 %r7338,i64 %r7340)
  store i64 %r7341, ptr %t7342
  %r7343 = call i64 @rt_lock()
  store i64 %r7343, ptr %t7344
  store i64 1, ptr %t7345
  %r7346 = load i64, ptr %t7345
  %r7347 = call i64 @rt_shared(i64 %r7346)
  store i64 %r7347, ptr %t7348
  store i64 0, ptr %t7349
  %r7350 = load i64, ptr %t7348
  %r7351 = load i64, ptr %t7349
  %r7352 = icmp eq i64 %r7350, %r7351
  %r7353 = zext i1 %r7352 to i64
  store i64 %r7353, ptr %t7354
  %r7355 = load i64, ptr %t7354
  %r7356 = icmp ne i64 %r7355, 0
  store i64 zeroinitializer, ptr %t7357
  br i1 %r7356, label %L7358, label %L7359
L7358:
  store i64 0, ptr %t7361
  %r7362 = load i64, ptr %t7361
  %r7363 = load i64, ptr %t7287
  store i64 %r7363, ptr %t7364
  %r7365 = load i64, ptr %t7364
  %r7366 = call i64 @rt_set_shared(i64 %r7362,i64 %r7365)
  store i64 %r7366, ptr %t7367
  store i64 0, ptr %t7357
  br label %L7360
L7359:
  store i64 1, ptr %t7368
  %r7369 = load i64, ptr %t7368
  %r7370 = call i64 @rt_shared(i64 %r7369)
  store i64 %r7370, ptr %t7371
  store i64 16, ptr %t7372
  %r7373 = load i64, ptr %t7371
  %r7374 = load i64, ptr %t7372
  %r7375 = call i64 @rt_wadd(i64 %r7373, i64 %r7374, i64 7)
  store i64 %r7375, ptr %t7376
  %r7377 = load i64, ptr %t7376
  %r7378 = load i64, ptr %t7287
  store i64 %r7378, ptr %t7379
  %r7380 = load i64, ptr %t7379
  %r7381 = call i64 @rt_poke(i64 %r7377,i64 %r7380)
  store i64 %r7381, ptr %t7382
  store i64 0, ptr %t7357
  br label %L7360
L7360:
  store i64 1, ptr %t7383
  %r7384 = load i64, ptr %t7383
  %r7385 = load i64, ptr %t7287
  store i64 %r7385, ptr %t7386
  %r7387 = load i64, ptr %t7386
  %r7388 = call i64 @rt_set_shared(i64 %r7384,i64 %r7387)
  store i64 %r7388, ptr %t7389
  call void @tr_wake()
  %r7390 = call i64 @rt_unlock()
  store i64 %r7390, ptr %t7391
  store i64 0, ptr %t7392
  %r7393 = load i64, ptr %t7392
  ret i64 %r7393
}
define i64 @rt_task_listen(i64 %a137) {
entry:
  %t7394 = alloca i64
  %t7396 = alloca i64
  %t7398 = alloca i64
  %t7401 = alloca i64
  %t7403 = alloca i64
  %t7404 = alloca i64
  %t7407 = alloca i64
  %t7409 = alloca i64
  %t7414 = alloca i64
  %t7415 = alloca i64
  %t7420 = alloca i64
  %t7424 = alloca i64
  %t7427 = alloca i64
  %t7429 = alloca i64
  %t7434 = alloca i64
  %t7442 = alloca i64
  %t7443 = alloca i64
  %t7448 = alloca i64
  %t7455 = alloca i64
  %t7458 = alloca i64
  %t7459 = alloca i64
  %t7463 = alloca i64
  %t7466 = alloca i64
  %t7469 = alloca i64
  %t7471 = alloca i64
  %t7472 = alloca i64
  %t7476 = alloca i64
  %t7479 = alloca i64
  %t7480 = alloca i64
  %t7484 = alloca i64
  %t7487 = alloca i64
  %t7490 = alloca i64
  %t7451 = alloca i64
  %t7491 = alloca i64
  %t7494 = alloca i64
  %t7496 = alloca i64
  %t7501 = alloca i64
  %t7508 = alloca i64
  %t7511 = alloca i64
  %t7514 = alloca i64
  %t7504 = alloca i64
  %t7516 = alloca i64
  %t7517 = alloca i64
  %t7521 = alloca i64
  %t7524 = alloca i64
  %t7526 = alloca i64
  %t7528 = alloca i64
  %t7532 = alloca i64
  %t7534 = alloca i64
  %t7437 = alloca i64
  %t7538 = alloca i64
  %t7541 = alloca i64
  %t7542 = alloca i64
  %t7546 = alloca i64
  %t7549 = alloca i64
  %t7552 = alloca i64
  %t7554 = alloca i64
  %t7556 = alloca i64
  %t7557 = alloca i64
  %t7562 = alloca i64
  %t7570 = alloca i64
  %t7572 = alloca i64
  %t7574 = alloca i64
  %t7576 = alloca i64
  %t7565 = alloca i64
  store i64 %a137, ptr %t7394
  %r7395 = call i64 @rt_task_ready()
  store i64 %r7395, ptr %t7396
  %r7397 = call i64 @rt_lock()
  store i64 %r7397, ptr %t7398
  br label %L7399
L7399:
  store i64 0, ptr %t7401
  %r7402 = load i64, ptr %t7401
  store i64 %r7402, ptr %t7403
  store i64 0, ptr %t7404
  %r7405 = load i64, ptr %t7404
  %r7406 = call i64 @rt_shared(i64 %r7405)
  store i64 %r7406, ptr %t7407
  %r7408 = load i64, ptr %t7407
  store i64 %r7408, ptr %t7409
  br label %L7410
L7410:
  %r7413 = load i64, ptr %t7409
  store i64 %r7413, ptr %t7414
  store i64 0, ptr %t7415
  %r7416 = load i64, ptr %t7414
  %r7417 = load i64, ptr %t7415
  %r7418 = icmp ne i64 %r7416, %r7417
  %r7419 = zext i1 %r7418 to i64
  store i64 %r7419, ptr %t7420
  %r7421 = load i64, ptr %t7420
  %r7422 = icmp ne i64 %r7421, 0
  br i1 %r7422, label %L7411, label %L7412
L7411:
  %r7423 = load i64, ptr %t7409
  store i64 %r7423, ptr %t7424
  %r7425 = load i64, ptr %t7424
  %r7426 = call i64 @rt_peek(i64 %r7425)
  store i64 %r7426, ptr %t7427
  %r7428 = load i64, ptr %t7394
  store i64 %r7428, ptr %t7429
  %r7430 = load i64, ptr %t7427
  %r7431 = load i64, ptr %t7429
  %r7432 = icmp eq i64 %r7430, %r7431
  %r7433 = zext i1 %r7432 to i64
  store i64 %r7433, ptr %t7434
  %r7435 = load i64, ptr %t7434
  %r7436 = icmp ne i64 %r7435, 0
  store i64 zeroinitializer, ptr %t7437
  br i1 %r7436, label %L7438, label %L7440
L7438:
  %r7441 = load i64, ptr %t7403
  store i64 %r7441, ptr %t7442
  store i64 0, ptr %t7443
  %r7444 = load i64, ptr %t7442
  %r7445 = load i64, ptr %t7443
  %r7446 = icmp eq i64 %r7444, %r7445
  %r7447 = zext i1 %r7446 to i64
  store i64 %r7447, ptr %t7448
  %r7449 = load i64, ptr %t7448
  %r7450 = icmp ne i64 %r7449, 0
  store i64 zeroinitializer, ptr %t7451
  br i1 %r7450, label %L7452, label %L7453
L7452:
  store i64 0, ptr %t7455
  %r7456 = load i64, ptr %t7455
  %r7457 = load i64, ptr %t7409
  store i64 %r7457, ptr %t7458
  store i64 16, ptr %t7459
  %r7460 = load i64, ptr %t7458
  %r7461 = load i64, ptr %t7459
  %r7462 = call i64 @rt_wadd(i64 %r7460, i64 %r7461, i64 7)
  store i64 %r7462, ptr %t7463
  %r7464 = load i64, ptr %t7463
  %r7465 = call i64 @rt_peek(i64 %r7464)
  store i64 %r7465, ptr %t7466
  %r7467 = load i64, ptr %t7466
  %r7468 = call i64 @rt_set_shared(i64 %r7456,i64 %r7467)
  store i64 %r7468, ptr %t7469
  store i64 0, ptr %t7451
  br label %L7454
L7453:
  %r7470 = load i64, ptr %t7403
  store i64 %r7470, ptr %t7471
  store i64 16, ptr %t7472
  %r7473 = load i64, ptr %t7471
  %r7474 = load i64, ptr %t7472
  %r7475 = call i64 @rt_wadd(i64 %r7473, i64 %r7474, i64 7)
  store i64 %r7475, ptr %t7476
  %r7477 = load i64, ptr %t7476
  %r7478 = load i64, ptr %t7409
  store i64 %r7478, ptr %t7479
  store i64 16, ptr %t7480
  %r7481 = load i64, ptr %t7479
  %r7482 = load i64, ptr %t7480
  %r7483 = call i64 @rt_wadd(i64 %r7481, i64 %r7482, i64 7)
  store i64 %r7483, ptr %t7484
  %r7485 = load i64, ptr %t7484
  %r7486 = call i64 @rt_peek(i64 %r7485)
  store i64 %r7486, ptr %t7487
  %r7488 = load i64, ptr %t7487
  %r7489 = call i64 @rt_poke(i64 %r7477,i64 %r7488)
  store i64 %r7489, ptr %t7490
  store i64 0, ptr %t7451
  br label %L7454
L7454:
  store i64 1, ptr %t7491
  %r7492 = load i64, ptr %t7491
  %r7493 = call i64 @rt_shared(i64 %r7492)
  store i64 %r7493, ptr %t7494
  %r7495 = load i64, ptr %t7409
  store i64 %r7495, ptr %t7496
  %r7497 = load i64, ptr %t7494
  %r7498 = load i64, ptr %t7496
  %r7499 = icmp eq i64 %r7497, %r7498
  %r7500 = zext i1 %r7499 to i64
  store i64 %r7500, ptr %t7501
  %r7502 = load i64, ptr %t7501
  %r7503 = icmp ne i64 %r7502, 0
  store i64 zeroinitializer, ptr %t7504
  br i1 %r7503, label %L7505, label %L7507
L7505:
  store i64 1, ptr %t7508
  %r7509 = load i64, ptr %t7508
  %r7510 = load i64, ptr %t7403
  store i64 %r7510, ptr %t7511
  %r7512 = load i64, ptr %t7511
  %r7513 = call i64 @rt_set_shared(i64 %r7509,i64 %r7512)
  store i64 %r7513, ptr %t7514
  store i64 0, ptr %t7504
  br label %L7507
L7507:
  %r7515 = load i64, ptr %t7409
  store i64 %r7515, ptr %t7516
  store i64 8, ptr %t7517
  %r7518 = load i64, ptr %t7516
  %r7519 = load i64, ptr %t7517
  %r7520 = call i64 @rt_wadd(i64 %r7518, i64 %r7519, i64 7)
  store i64 %r7520, ptr %t7521
  %r7522 = load i64, ptr %t7521
  %r7523 = call i64 @rt_peek(i64 %r7522)
  store i64 %r7523, ptr %t7524
  %r7525 = load i64, ptr %t7524
  store i64 %r7525, ptr %t7526
  %r7527 = load i64, ptr %t7409
  store i64 %r7527, ptr %t7528
  %r7529 = load i64, ptr %t7528
  %r7530 = load i64, ptr %t7528
  call void @free(i64 %r7530)
  %r7531 = call i64 @rt_unlock()
  store i64 %r7531, ptr %t7532
  %r7533 = load i64, ptr %t7526
  store i64 %r7533, ptr %t7534
  %r7535 = load i64, ptr %t7534
  ret i64 %r7535
L7536:
  store i64 0, ptr %t7437
  br label %L7440
L7440:
  %r7537 = load i64, ptr %t7409
  store i64 %r7537, ptr %t7538
  %r7539 = load i64, ptr %t7538
  store i64 %r7539, ptr %t7403
  %r7540 = load i64, ptr %t7409
  store i64 %r7540, ptr %t7541
  store i64 16, ptr %t7542
  %r7543 = load i64, ptr %t7541
  %r7544 = load i64, ptr %t7542
  %r7545 = call i64 @rt_wadd(i64 %r7543, i64 %r7544, i64 7)
  store i64 %r7545, ptr %t7546
  %r7547 = load i64, ptr %t7546
  %r7548 = call i64 @rt_peek(i64 %r7547)
  store i64 %r7548, ptr %t7549
  %r7550 = load i64, ptr %t7549
  store i64 %r7550, ptr %t7409
  br label %L7410
L7412:
  %r7551 = call i64 @tr_wait()
  store i64 %r7551, ptr %t7552
  %r7553 = load i64, ptr %t7552
  store i64 %r7553, ptr %t7554
  %r7555 = load i64, ptr %t7554
  store i64 %r7555, ptr %t7556
  store i64 0, ptr %t7557
  %r7558 = load i64, ptr %t7556
  %r7559 = load i64, ptr %t7557
  %r7560 = icmp eq i64 %r7558, %r7559
  %r7561 = zext i1 %r7560 to i64
  store i64 %r7561, ptr %t7562
  %r7563 = load i64, ptr %t7562
  %r7564 = icmp ne i64 %r7563, 0
  store i64 zeroinitializer, ptr %t7565
  br i1 %r7564, label %L7566, label %L7568
L7566:
  %r7569 = call i64 @rt_unlock()
  store i64 %r7569, ptr %t7570
  %r7571 = call i64 @rt_m_prefix()
  store i64 %r7571, ptr %t7572
  %r7573 = call i64 @rt_m_sig_wait()
  store i64 %r7573, ptr %t7574
  %r7575 = call i64 @rt_task_fail()
  store i64 %r7575, ptr %t7576
  %r7577 = load i64, ptr %t7576
  ret i64 %r7577
L7578:
  store i64 0, ptr %t7565
  br label %L7568
L7568:
  br label %L7399
L7400:
  ret i64 0
}
@train_zero = private constant [1 x i64] zeroinitializer

