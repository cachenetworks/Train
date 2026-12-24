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
declare i32 @putchar(i32)
declare void @exit(i32)
define i64 @rt_peek8(i64 %a48) {
entry:
  %t145 = alloca i64
  %t147 = alloca i64
  %t151 = alloca i64
  store i64 %a48, ptr %t145
  %r146 = load i64, ptr %t145
  store i64 %r146, ptr %t147
  %r148 = load i64, ptr %t147
  %r149 = load i64, ptr %t147
  %r150 = call i64 @tr_peek8(i64 %r149)
  store i64 %r150, ptr %t151
  %r152 = load i64, ptr %t151
  ret i64 %r152
}
define i64 @rt_poke8(i64 %a49,i64 %a50) {
entry:
  %t153 = alloca i64
  %t154 = alloca i64
  %t156 = alloca i64
  %t159 = alloca i64
  store i64 %a49, ptr %t153
  store i64 %a50, ptr %t154
  %r155 = load i64, ptr %t153
  store i64 %r155, ptr %t156
  %r157 = load i64, ptr %t156
  %r158 = load i64, ptr %t154
  store i64 %r158, ptr %t159
  %r160 = load i64, ptr %t159
  %r161 = load i64, ptr %t156
  %r162 = load i64, ptr %t159
  call void @tr_poke8(i64 %r161, i64 %r162)
  ret i64 0
}
define i64 @rt_peek(i64 %a51) {
entry:
  %t163 = alloca i64
  %t165 = alloca i64
  %t169 = alloca i64
  store i64 %a51, ptr %t163
  %r164 = load i64, ptr %t163
  store i64 %r164, ptr %t165
  %r166 = load i64, ptr %t165
  %r167 = load i64, ptr %t165
  %r168 = call i64 @tr_peek64(i64 %r167)
  store i64 %r168, ptr %t169
  %r170 = load i64, ptr %t169
  ret i64 %r170
}
define i64 @rt_poke(i64 %a52,i64 %a53) {
entry:
  %t171 = alloca i64
  %t172 = alloca i64
  %t174 = alloca i64
  %t177 = alloca i64
  store i64 %a52, ptr %t171
  store i64 %a53, ptr %t172
  %r173 = load i64, ptr %t171
  store i64 %r173, ptr %t174
  %r175 = load i64, ptr %t174
  %r176 = load i64, ptr %t172
  store i64 %r176, ptr %t177
  %r178 = load i64, ptr %t177
  %r179 = load i64, ptr %t174
  %r180 = load i64, ptr %t177
  call void @tr_poke64(i64 %r179, i64 %r180)
  ret i64 0
}
define i64 @rt_at(i64 %a54,i64 %a55) {
entry:
  %t181 = alloca i64
  %t182 = alloca i64
  %t184 = alloca i64
  %t187 = alloca i64
  %t189 = alloca i64
  %t195 = alloca i64
  store i64 %a54, ptr %t181
  store i64 %a55, ptr %t182
  %r183 = load i64, ptr %t181
  store i64 %r183, ptr %t184
  %r185 = load i64, ptr %t184
  %r186 = load i64, ptr %t182
  store i64 %r186, ptr %t187
  %r188 = load i64, ptr %t187
  store i64 8, ptr %t189
  %r190 = load i64, ptr %t189
  %r191 = load i64, ptr %t184
  %r192 = load i64, ptr %t187
  %r193 = load i64, ptr %t189
  %r194 = call i64 @tr_at(i64 %r191, i64 %r192, i64 %r193)
  store i64 %r194, ptr %t195
  %r196 = load i64, ptr %t195
  ret i64 %r196
}
define i64 @rt_slot(i64 %a56,i64 %a57,i64 %a58) {
entry:
  %t197 = alloca i64
  %t198 = alloca i64
  %t199 = alloca i64
  %t201 = alloca i64
  %t204 = alloca i64
  %t207 = alloca i64
  %t213 = alloca i64
  store i64 %a56, ptr %t197
  store i64 %a57, ptr %t198
  store i64 %a58, ptr %t199
  %r200 = load i64, ptr %t197
  store i64 %r200, ptr %t201
  %r202 = load i64, ptr %t201
  %r203 = load i64, ptr %t198
  store i64 %r203, ptr %t204
  %r205 = load i64, ptr %t204
  %r206 = load i64, ptr %t199
  store i64 %r206, ptr %t207
  %r208 = load i64, ptr %t207
  %r209 = load i64, ptr %t201
  %r210 = load i64, ptr %t204
  %r211 = load i64, ptr %t207
  %r212 = call i64 @tr_at(i64 %r209, i64 %r210, i64 %r211)
  store i64 %r212, ptr %t213
  %r214 = load i64, ptr %t213
  ret i64 %r214
}
define i64 @rt_err(i64 %a59) {
entry:
  %t215 = alloca i64
  %t217 = alloca i64
  store i64 %a59, ptr %t215
  %r216 = load i64, ptr %t215
  store i64 %r216, ptr %t217
  %r218 = load i64, ptr %t217
  %r219 = load i64, ptr %t217
  call void @tr_err(i64 %r219)
  ret i64 0
}
define i64 @rt_quit(i64 %a60) {
entry:
  %t220 = alloca i64
  %t222 = alloca i64
  store i64 %a60, ptr %t220
  %r221 = load i64, ptr %t220
  store i64 %r221, ptr %t222
  %r223 = load i64, ptr %t222
  %r224 = load i64, ptr %t222
  %r225 = trunc i64 %r224 to i32
  call void @exit(i32 %r225)
  ret i64 0
}
define i64 @rt_out(i64 %a61) {
entry:
  %t226 = alloca i64
  %t228 = alloca i64
  %t231 = alloca i64
  %t237 = alloca i64
  %t239 = alloca i64
  %t241 = alloca i64
  %t242 = alloca i64
  %t247 = alloca i64
  %t254 = alloca i64
  %t257 = alloca i64
  %t250 = alloca i64
  store i64 %a61, ptr %t226
  %r227 = load i64, ptr %t226
  store i64 %r227, ptr %t228
  %r229 = load i64, ptr %t228
  %r230 = call i64 @rt_wconvert(i64 %r229, i64 7, i64 6)
  store i64 %r230, ptr %t231
  %r232 = load i64, ptr %t231
  %r233 = load i64, ptr %t231
  %r234 = trunc i64 %r233 to i32
  %r235 = call i32 @putchar(i32 %r234)
  %r236 = sext i32 %r235 to i64
  store i64 %r236, ptr %t237
  %r238 = load i64, ptr %t237
  store i64 %r238, ptr %t239
  %r240 = load i64, ptr %t239
  store i64 %r240, ptr %t241
  store i64 0, ptr %t242
  %r243 = load i64, ptr %t241
  %r244 = load i64, ptr %t242
  %r245 = icmp slt i64 %r243, %r244
  %r246 = zext i1 %r245 to i64
  store i64 %r246, ptr %t247
  %r248 = load i64, ptr %t247
  %r249 = icmp ne i64 %r248, 0
  store i64 zeroinitializer, ptr %t250
  br i1 %r249, label %L251, label %L253
L251:
  store i64 102, ptr %t254
  %r255 = load i64, ptr %t254
  %r256 = call i64 @rt_quit(i64 %r255)
  store i64 %r256, ptr %t257
  store i64 0, ptr %t250
  br label %L253
L253:
  %r258 = load i64, ptr %t250
  ret i64 %r258
}
define i64 @rt_st(i64 %a62) {
entry:
  %t259 = alloca i64
  %t261 = alloca i64
  %t263 = alloca i64
  %t265 = alloca i64
  %t268 = alloca i64
  %t271 = alloca i64
  %t274 = alloca i64
  store i64 %a62, ptr %t259
  %r260 = call i64 @tr_state()
  store i64 %r260, ptr %t261
  %r262 = load i64, ptr %t261
  store i64 %r262, ptr %t263
  %r264 = load i64, ptr %t263
  store i64 %r264, ptr %t265
  %r266 = load i64, ptr %t265
  %r267 = load i64, ptr %t259
  store i64 %r267, ptr %t268
  %r269 = load i64, ptr %t268
  %r270 = call i64 @rt_at(i64 %r266,i64 %r269)
  store i64 %r270, ptr %t271
  %r272 = load i64, ptr %t271
  %r273 = call i64 @rt_peek(i64 %r272)
  store i64 %r273, ptr %t274
  %r275 = load i64, ptr %t274
  ret i64 %r275
}
define i64 @rt_set_st(i64 %a63,i64 %a64) {
entry:
  %t276 = alloca i64
  %t277 = alloca i64
  %t279 = alloca i64
  %t281 = alloca i64
  %t283 = alloca i64
  %t286 = alloca i64
  %t289 = alloca i64
  %t292 = alloca i64
  %t295 = alloca i64
  store i64 %a63, ptr %t276
  store i64 %a64, ptr %t277
  %r278 = call i64 @tr_state()
  store i64 %r278, ptr %t279
  %r280 = load i64, ptr %t279
  store i64 %r280, ptr %t281
  %r282 = load i64, ptr %t281
  store i64 %r282, ptr %t283
  %r284 = load i64, ptr %t283
  %r285 = load i64, ptr %t276
  store i64 %r285, ptr %t286
  %r287 = load i64, ptr %t286
  %r288 = call i64 @rt_at(i64 %r284,i64 %r287)
  store i64 %r288, ptr %t289
  %r290 = load i64, ptr %t289
  %r291 = load i64, ptr %t277
  store i64 %r291, ptr %t292
  %r293 = load i64, ptr %t292
  %r294 = call i64 @rt_poke(i64 %r290,i64 %r293)
  store i64 %r294, ptr %t295
  ret i64 0
}
define i64 @rt_m_alloc() {
entry:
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
  store i64 97, ptr %t296
  %r297 = load i64, ptr %t296
  %r298 = call i64 @rt_err(i64 %r297)
  store i64 %r298, ptr %t299
  store i64 108, ptr %t300
  %r301 = load i64, ptr %t300
  %r302 = call i64 @rt_err(i64 %r301)
  store i64 %r302, ptr %t303
  store i64 108, ptr %t304
  %r305 = load i64, ptr %t304
  %r306 = call i64 @rt_err(i64 %r305)
  store i64 %r306, ptr %t307
  store i64 111, ptr %t308
  %r309 = load i64, ptr %t308
  %r310 = call i64 @rt_err(i64 %r309)
  store i64 %r310, ptr %t311
  store i64 99, ptr %t312
  %r313 = load i64, ptr %t312
  %r314 = call i64 @rt_err(i64 %r313)
  store i64 %r314, ptr %t315
  store i64 97, ptr %t316
  %r317 = load i64, ptr %t316
  %r318 = call i64 @rt_err(i64 %r317)
  store i64 %r318, ptr %t319
  store i64 116, ptr %t320
  %r321 = load i64, ptr %t320
  %r322 = call i64 @rt_err(i64 %r321)
  store i64 %r322, ptr %t323
  store i64 105, ptr %t324
  %r325 = load i64, ptr %t324
  %r326 = call i64 @rt_err(i64 %r325)
  store i64 %r326, ptr %t327
  store i64 111, ptr %t328
  %r329 = load i64, ptr %t328
  %r330 = call i64 @rt_err(i64 %r329)
  store i64 %r330, ptr %t331
  store i64 110, ptr %t332
  %r333 = load i64, ptr %t332
  %r334 = call i64 @rt_err(i64 %r333)
  store i64 %r334, ptr %t335
  store i64 32, ptr %t336
  %r337 = load i64, ptr %t336
  %r338 = call i64 @rt_err(i64 %r337)
  store i64 %r338, ptr %t339
  store i64 102, ptr %t340
  %r341 = load i64, ptr %t340
  %r342 = call i64 @rt_err(i64 %r341)
  store i64 %r342, ptr %t343
  store i64 97, ptr %t344
  %r345 = load i64, ptr %t344
  %r346 = call i64 @rt_err(i64 %r345)
  store i64 %r346, ptr %t347
  store i64 105, ptr %t348
  %r349 = load i64, ptr %t348
  %r350 = call i64 @rt_err(i64 %r349)
  store i64 %r350, ptr %t351
  store i64 108, ptr %t352
  %r353 = load i64, ptr %t352
  %r354 = call i64 @rt_err(i64 %r353)
  store i64 %r354, ptr %t355
  store i64 101, ptr %t356
  %r357 = load i64, ptr %t356
  %r358 = call i64 @rt_err(i64 %r357)
  store i64 %r358, ptr %t359
  store i64 100, ptr %t360
  %r361 = load i64, ptr %t360
  %r362 = call i64 @rt_err(i64 %r361)
  store i64 %r362, ptr %t363
  ret i64 0
}
define i64 @rt_m_str_range() {
entry:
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
  store i64 115, ptr %t364
  %r365 = load i64, ptr %t364
  %r366 = call i64 @rt_err(i64 %r365)
  store i64 %r366, ptr %t367
  store i64 116, ptr %t368
  %r369 = load i64, ptr %t368
  %r370 = call i64 @rt_err(i64 %r369)
  store i64 %r370, ptr %t371
  store i64 114, ptr %t372
  %r373 = load i64, ptr %t372
  %r374 = call i64 @rt_err(i64 %r373)
  store i64 %r374, ptr %t375
  store i64 105, ptr %t376
  %r377 = load i64, ptr %t376
  %r378 = call i64 @rt_err(i64 %r377)
  store i64 %r378, ptr %t379
  store i64 110, ptr %t380
  %r381 = load i64, ptr %t380
  %r382 = call i64 @rt_err(i64 %r381)
  store i64 %r382, ptr %t383
  store i64 103, ptr %t384
  %r385 = load i64, ptr %t384
  %r386 = call i64 @rt_err(i64 %r385)
  store i64 %r386, ptr %t387
  store i64 32, ptr %t388
  %r389 = load i64, ptr %t388
  %r390 = call i64 @rt_err(i64 %r389)
  store i64 %r390, ptr %t391
  store i64 104, ptr %t392
  %r393 = load i64, ptr %t392
  %r394 = call i64 @rt_err(i64 %r393)
  store i64 %r394, ptr %t395
  store i64 97, ptr %t396
  %r397 = load i64, ptr %t396
  %r398 = call i64 @rt_err(i64 %r397)
  store i64 %r398, ptr %t399
  store i64 110, ptr %t400
  %r401 = load i64, ptr %t400
  %r402 = call i64 @rt_err(i64 %r401)
  store i64 %r402, ptr %t403
  store i64 100, ptr %t404
  %r405 = load i64, ptr %t404
  %r406 = call i64 @rt_err(i64 %r405)
  store i64 %r406, ptr %t407
  store i64 108, ptr %t408
  %r409 = load i64, ptr %t408
  %r410 = call i64 @rt_err(i64 %r409)
  store i64 %r410, ptr %t411
  store i64 101, ptr %t412
  %r413 = load i64, ptr %t412
  %r414 = call i64 @rt_err(i64 %r413)
  store i64 %r414, ptr %t415
  store i64 32, ptr %t416
  %r417 = load i64, ptr %t416
  %r418 = call i64 @rt_err(i64 %r417)
  store i64 %r418, ptr %t419
  store i64 111, ptr %t420
  %r421 = load i64, ptr %t420
  %r422 = call i64 @rt_err(i64 %r421)
  store i64 %r422, ptr %t423
  store i64 117, ptr %t424
  %r425 = load i64, ptr %t424
  %r426 = call i64 @rt_err(i64 %r425)
  store i64 %r426, ptr %t427
  store i64 116, ptr %t428
  %r429 = load i64, ptr %t428
  %r430 = call i64 @rt_err(i64 %r429)
  store i64 %r430, ptr %t431
  store i64 32, ptr %t432
  %r433 = load i64, ptr %t432
  %r434 = call i64 @rt_err(i64 %r433)
  store i64 %r434, ptr %t435
  store i64 111, ptr %t436
  %r437 = load i64, ptr %t436
  %r438 = call i64 @rt_err(i64 %r437)
  store i64 %r438, ptr %t439
  store i64 102, ptr %t440
  %r441 = load i64, ptr %t440
  %r442 = call i64 @rt_err(i64 %r441)
  store i64 %r442, ptr %t443
  store i64 32, ptr %t444
  %r445 = load i64, ptr %t444
  %r446 = call i64 @rt_err(i64 %r445)
  store i64 %r446, ptr %t447
  store i64 114, ptr %t448
  %r449 = load i64, ptr %t448
  %r450 = call i64 @rt_err(i64 %r449)
  store i64 %r450, ptr %t451
  store i64 97, ptr %t452
  %r453 = load i64, ptr %t452
  %r454 = call i64 @rt_err(i64 %r453)
  store i64 %r454, ptr %t455
  store i64 110, ptr %t456
  %r457 = load i64, ptr %t456
  %r458 = call i64 @rt_err(i64 %r457)
  store i64 %r458, ptr %t459
  store i64 103, ptr %t460
  %r461 = load i64, ptr %t460
  %r462 = call i64 @rt_err(i64 %r461)
  store i64 %r462, ptr %t463
  store i64 101, ptr %t464
  %r465 = load i64, ptr %t464
  %r466 = call i64 @rt_err(i64 %r465)
  store i64 %r466, ptr %t467
  ret i64 0
}
define i64 @rt_m_str_freed() {
entry:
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
  store i64 117, ptr %t468
  %r469 = load i64, ptr %t468
  %r470 = call i64 @rt_err(i64 %r469)
  store i64 %r470, ptr %t471
  store i64 115, ptr %t472
  %r473 = load i64, ptr %t472
  %r474 = call i64 @rt_err(i64 %r473)
  store i64 %r474, ptr %t475
  store i64 101, ptr %t476
  %r477 = load i64, ptr %t476
  %r478 = call i64 @rt_err(i64 %r477)
  store i64 %r478, ptr %t479
  store i64 32, ptr %t480
  %r481 = load i64, ptr %t480
  %r482 = call i64 @rt_err(i64 %r481)
  store i64 %r482, ptr %t483
  store i64 111, ptr %t484
  %r485 = load i64, ptr %t484
  %r486 = call i64 @rt_err(i64 %r485)
  store i64 %r486, ptr %t487
  store i64 102, ptr %t488
  %r489 = load i64, ptr %t488
  %r490 = call i64 @rt_err(i64 %r489)
  store i64 %r490, ptr %t491
  store i64 32, ptr %t492
  %r493 = load i64, ptr %t492
  %r494 = call i64 @rt_err(i64 %r493)
  store i64 %r494, ptr %t495
  store i64 97, ptr %t496
  %r497 = load i64, ptr %t496
  %r498 = call i64 @rt_err(i64 %r497)
  store i64 %r498, ptr %t499
  store i64 32, ptr %t500
  %r501 = load i64, ptr %t500
  %r502 = call i64 @rt_err(i64 %r501)
  store i64 %r502, ptr %t503
  store i64 102, ptr %t504
  %r505 = load i64, ptr %t504
  %r506 = call i64 @rt_err(i64 %r505)
  store i64 %r506, ptr %t507
  store i64 114, ptr %t508
  %r509 = load i64, ptr %t508
  %r510 = call i64 @rt_err(i64 %r509)
  store i64 %r510, ptr %t511
  store i64 101, ptr %t512
  %r513 = load i64, ptr %t512
  %r514 = call i64 @rt_err(i64 %r513)
  store i64 %r514, ptr %t515
  store i64 101, ptr %t516
  %r517 = load i64, ptr %t516
  %r518 = call i64 @rt_err(i64 %r517)
  store i64 %r518, ptr %t519
  store i64 100, ptr %t520
  %r521 = load i64, ptr %t520
  %r522 = call i64 @rt_err(i64 %r521)
  store i64 %r522, ptr %t523
  store i64 32, ptr %t524
  %r525 = load i64, ptr %t524
  %r526 = call i64 @rt_err(i64 %r525)
  store i64 %r526, ptr %t527
  store i64 83, ptr %t528
  %r529 = load i64, ptr %t528
  %r530 = call i64 @rt_err(i64 %r529)
  store i64 %r530, ptr %t531
  store i64 116, ptr %t532
  %r533 = load i64, ptr %t532
  %r534 = call i64 @rt_err(i64 %r533)
  store i64 %r534, ptr %t535
  store i64 114, ptr %t536
  %r537 = load i64, ptr %t536
  %r538 = call i64 @rt_err(i64 %r537)
  store i64 %r538, ptr %t539
  store i64 105, ptr %t540
  %r541 = load i64, ptr %t540
  %r542 = call i64 @rt_err(i64 %r541)
  store i64 %r542, ptr %t543
  store i64 110, ptr %t544
  %r545 = load i64, ptr %t544
  %r546 = call i64 @rt_err(i64 %r545)
  store i64 %r546, ptr %t547
  store i64 103, ptr %t548
  %r549 = load i64, ptr %t548
  %r550 = call i64 @rt_err(i64 %r549)
  store i64 %r550, ptr %t551
  ret i64 0
}
define i64 @rt_m_vec_range() {
entry:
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
  store i64 118, ptr %t552
  %r553 = load i64, ptr %t552
  %r554 = call i64 @rt_err(i64 %r553)
  store i64 %r554, ptr %t555
  store i64 101, ptr %t556
  %r557 = load i64, ptr %t556
  %r558 = call i64 @rt_err(i64 %r557)
  store i64 %r558, ptr %t559
  store i64 99, ptr %t560
  %r561 = load i64, ptr %t560
  %r562 = call i64 @rt_err(i64 %r561)
  store i64 %r562, ptr %t563
  store i64 32, ptr %t564
  %r565 = load i64, ptr %t564
  %r566 = call i64 @rt_err(i64 %r565)
  store i64 %r566, ptr %t567
  store i64 104, ptr %t568
  %r569 = load i64, ptr %t568
  %r570 = call i64 @rt_err(i64 %r569)
  store i64 %r570, ptr %t571
  store i64 97, ptr %t572
  %r573 = load i64, ptr %t572
  %r574 = call i64 @rt_err(i64 %r573)
  store i64 %r574, ptr %t575
  store i64 110, ptr %t576
  %r577 = load i64, ptr %t576
  %r578 = call i64 @rt_err(i64 %r577)
  store i64 %r578, ptr %t579
  store i64 100, ptr %t580
  %r581 = load i64, ptr %t580
  %r582 = call i64 @rt_err(i64 %r581)
  store i64 %r582, ptr %t583
  store i64 108, ptr %t584
  %r585 = load i64, ptr %t584
  %r586 = call i64 @rt_err(i64 %r585)
  store i64 %r586, ptr %t587
  store i64 101, ptr %t588
  %r589 = load i64, ptr %t588
  %r590 = call i64 @rt_err(i64 %r589)
  store i64 %r590, ptr %t591
  store i64 32, ptr %t592
  %r593 = load i64, ptr %t592
  %r594 = call i64 @rt_err(i64 %r593)
  store i64 %r594, ptr %t595
  store i64 111, ptr %t596
  %r597 = load i64, ptr %t596
  %r598 = call i64 @rt_err(i64 %r597)
  store i64 %r598, ptr %t599
  store i64 117, ptr %t600
  %r601 = load i64, ptr %t600
  %r602 = call i64 @rt_err(i64 %r601)
  store i64 %r602, ptr %t603
  store i64 116, ptr %t604
  %r605 = load i64, ptr %t604
  %r606 = call i64 @rt_err(i64 %r605)
  store i64 %r606, ptr %t607
  store i64 32, ptr %t608
  %r609 = load i64, ptr %t608
  %r610 = call i64 @rt_err(i64 %r609)
  store i64 %r610, ptr %t611
  store i64 111, ptr %t612
  %r613 = load i64, ptr %t612
  %r614 = call i64 @rt_err(i64 %r613)
  store i64 %r614, ptr %t615
  store i64 102, ptr %t616
  %r617 = load i64, ptr %t616
  %r618 = call i64 @rt_err(i64 %r617)
  store i64 %r618, ptr %t619
  store i64 32, ptr %t620
  %r621 = load i64, ptr %t620
  %r622 = call i64 @rt_err(i64 %r621)
  store i64 %r622, ptr %t623
  store i64 114, ptr %t624
  %r625 = load i64, ptr %t624
  %r626 = call i64 @rt_err(i64 %r625)
  store i64 %r626, ptr %t627
  store i64 97, ptr %t628
  %r629 = load i64, ptr %t628
  %r630 = call i64 @rt_err(i64 %r629)
  store i64 %r630, ptr %t631
  store i64 110, ptr %t632
  %r633 = load i64, ptr %t632
  %r634 = call i64 @rt_err(i64 %r633)
  store i64 %r634, ptr %t635
  store i64 103, ptr %t636
  %r637 = load i64, ptr %t636
  %r638 = call i64 @rt_err(i64 %r637)
  store i64 %r638, ptr %t639
  store i64 101, ptr %t640
  %r641 = load i64, ptr %t640
  %r642 = call i64 @rt_err(i64 %r641)
  store i64 %r642, ptr %t643
  ret i64 0
}
define i64 @rt_m_vec_freed() {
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
  %t712 = alloca i64
  %t715 = alloca i64
  store i64 117, ptr %t644
  %r645 = load i64, ptr %t644
  %r646 = call i64 @rt_err(i64 %r645)
  store i64 %r646, ptr %t647
  store i64 115, ptr %t648
  %r649 = load i64, ptr %t648
  %r650 = call i64 @rt_err(i64 %r649)
  store i64 %r650, ptr %t651
  store i64 101, ptr %t652
  %r653 = load i64, ptr %t652
  %r654 = call i64 @rt_err(i64 %r653)
  store i64 %r654, ptr %t655
  store i64 32, ptr %t656
  %r657 = load i64, ptr %t656
  %r658 = call i64 @rt_err(i64 %r657)
  store i64 %r658, ptr %t659
  store i64 111, ptr %t660
  %r661 = load i64, ptr %t660
  %r662 = call i64 @rt_err(i64 %r661)
  store i64 %r662, ptr %t663
  store i64 102, ptr %t664
  %r665 = load i64, ptr %t664
  %r666 = call i64 @rt_err(i64 %r665)
  store i64 %r666, ptr %t667
  store i64 32, ptr %t668
  %r669 = load i64, ptr %t668
  %r670 = call i64 @rt_err(i64 %r669)
  store i64 %r670, ptr %t671
  store i64 97, ptr %t672
  %r673 = load i64, ptr %t672
  %r674 = call i64 @rt_err(i64 %r673)
  store i64 %r674, ptr %t675
  store i64 32, ptr %t676
  %r677 = load i64, ptr %t676
  %r678 = call i64 @rt_err(i64 %r677)
  store i64 %r678, ptr %t679
  store i64 102, ptr %t680
  %r681 = load i64, ptr %t680
  %r682 = call i64 @rt_err(i64 %r681)
  store i64 %r682, ptr %t683
  store i64 114, ptr %t684
  %r685 = load i64, ptr %t684
  %r686 = call i64 @rt_err(i64 %r685)
  store i64 %r686, ptr %t687
  store i64 101, ptr %t688
  %r689 = load i64, ptr %t688
  %r690 = call i64 @rt_err(i64 %r689)
  store i64 %r690, ptr %t691
  store i64 101, ptr %t692
  %r693 = load i64, ptr %t692
  %r694 = call i64 @rt_err(i64 %r693)
  store i64 %r694, ptr %t695
  store i64 100, ptr %t696
  %r697 = load i64, ptr %t696
  %r698 = call i64 @rt_err(i64 %r697)
  store i64 %r698, ptr %t699
  store i64 32, ptr %t700
  %r701 = load i64, ptr %t700
  %r702 = call i64 @rt_err(i64 %r701)
  store i64 %r702, ptr %t703
  store i64 86, ptr %t704
  %r705 = load i64, ptr %t704
  %r706 = call i64 @rt_err(i64 %r705)
  store i64 %r706, ptr %t707
  store i64 101, ptr %t708
  %r709 = load i64, ptr %t708
  %r710 = call i64 @rt_err(i64 %r709)
  store i64 %r710, ptr %t711
  store i64 99, ptr %t712
  %r713 = load i64, ptr %t712
  %r714 = call i64 @rt_err(i64 %r713)
  store i64 %r714, ptr %t715
  ret i64 0
}
define i64 @rt_m_drop_hook() {
entry:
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
  %t780 = alloca i64
  %t783 = alloca i64
  store i64 109, ptr %t716
  %r717 = load i64, ptr %t716
  %r718 = call i64 @rt_err(i64 %r717)
  store i64 %r718, ptr %t719
  store i64 105, ptr %t720
  %r721 = load i64, ptr %t720
  %r722 = call i64 @rt_err(i64 %r721)
  store i64 %r722, ptr %t723
  store i64 115, ptr %t724
  %r725 = load i64, ptr %t724
  %r726 = call i64 @rt_err(i64 %r725)
  store i64 %r726, ptr %t727
  store i64 115, ptr %t728
  %r729 = load i64, ptr %t728
  %r730 = call i64 @rt_err(i64 %r729)
  store i64 %r730, ptr %t731
  store i64 105, ptr %t732
  %r733 = load i64, ptr %t732
  %r734 = call i64 @rt_err(i64 %r733)
  store i64 %r734, ptr %t735
  store i64 110, ptr %t736
  %r737 = load i64, ptr %t736
  %r738 = call i64 @rt_err(i64 %r737)
  store i64 %r738, ptr %t739
  store i64 103, ptr %t740
  %r741 = load i64, ptr %t740
  %r742 = call i64 @rt_err(i64 %r741)
  store i64 %r742, ptr %t743
  store i64 32, ptr %t744
  %r745 = load i64, ptr %t744
  %r746 = call i64 @rt_err(i64 %r745)
  store i64 %r746, ptr %t747
  store i64 100, ptr %t748
  %r749 = load i64, ptr %t748
  %r750 = call i64 @rt_err(i64 %r749)
  store i64 %r750, ptr %t751
  store i64 114, ptr %t752
  %r753 = load i64, ptr %t752
  %r754 = call i64 @rt_err(i64 %r753)
  store i64 %r754, ptr %t755
  store i64 111, ptr %t756
  %r757 = load i64, ptr %t756
  %r758 = call i64 @rt_err(i64 %r757)
  store i64 %r758, ptr %t759
  store i64 112, ptr %t760
  %r761 = load i64, ptr %t760
  %r762 = call i64 @rt_err(i64 %r761)
  store i64 %r762, ptr %t763
  store i64 32, ptr %t764
  %r765 = load i64, ptr %t764
  %r766 = call i64 @rt_err(i64 %r765)
  store i64 %r766, ptr %t767
  store i64 104, ptr %t768
  %r769 = load i64, ptr %t768
  %r770 = call i64 @rt_err(i64 %r769)
  store i64 %r770, ptr %t771
  store i64 111, ptr %t772
  %r773 = load i64, ptr %t772
  %r774 = call i64 @rt_err(i64 %r773)
  store i64 %r774, ptr %t775
  store i64 111, ptr %t776
  %r777 = load i64, ptr %t776
  %r778 = call i64 @rt_err(i64 %r777)
  store i64 %r778, ptr %t779
  store i64 107, ptr %t780
  %r781 = load i64, ptr %t780
  %r782 = call i64 @rt_err(i64 %r781)
  store i64 %r782, ptr %t783
  ret i64 0
}
define i64 @rt_m_copy_hook() {
entry:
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
  store i64 109, ptr %t784
  %r785 = load i64, ptr %t784
  %r786 = call i64 @rt_err(i64 %r785)
  store i64 %r786, ptr %t787
  store i64 105, ptr %t788
  %r789 = load i64, ptr %t788
  %r790 = call i64 @rt_err(i64 %r789)
  store i64 %r790, ptr %t791
  store i64 115, ptr %t792
  %r793 = load i64, ptr %t792
  %r794 = call i64 @rt_err(i64 %r793)
  store i64 %r794, ptr %t795
  store i64 115, ptr %t796
  %r797 = load i64, ptr %t796
  %r798 = call i64 @rt_err(i64 %r797)
  store i64 %r798, ptr %t799
  store i64 105, ptr %t800
  %r801 = load i64, ptr %t800
  %r802 = call i64 @rt_err(i64 %r801)
  store i64 %r802, ptr %t803
  store i64 110, ptr %t804
  %r805 = load i64, ptr %t804
  %r806 = call i64 @rt_err(i64 %r805)
  store i64 %r806, ptr %t807
  store i64 103, ptr %t808
  %r809 = load i64, ptr %t808
  %r810 = call i64 @rt_err(i64 %r809)
  store i64 %r810, ptr %t811
  store i64 32, ptr %t812
  %r813 = load i64, ptr %t812
  %r814 = call i64 @rt_err(i64 %r813)
  store i64 %r814, ptr %t815
  store i64 99, ptr %t816
  %r817 = load i64, ptr %t816
  %r818 = call i64 @rt_err(i64 %r817)
  store i64 %r818, ptr %t819
  store i64 111, ptr %t820
  %r821 = load i64, ptr %t820
  %r822 = call i64 @rt_err(i64 %r821)
  store i64 %r822, ptr %t823
  store i64 112, ptr %t824
  %r825 = load i64, ptr %t824
  %r826 = call i64 @rt_err(i64 %r825)
  store i64 %r826, ptr %t827
  store i64 121, ptr %t828
  %r829 = load i64, ptr %t828
  %r830 = call i64 @rt_err(i64 %r829)
  store i64 %r830, ptr %t831
  store i64 32, ptr %t832
  %r833 = load i64, ptr %t832
  %r834 = call i64 @rt_err(i64 %r833)
  store i64 %r834, ptr %t835
  store i64 104, ptr %t836
  %r837 = load i64, ptr %t836
  %r838 = call i64 @rt_err(i64 %r837)
  store i64 %r838, ptr %t839
  store i64 111, ptr %t840
  %r841 = load i64, ptr %t840
  %r842 = call i64 @rt_err(i64 %r841)
  store i64 %r842, ptr %t843
  store i64 111, ptr %t844
  %r845 = load i64, ptr %t844
  %r846 = call i64 @rt_err(i64 %r845)
  store i64 %r846, ptr %t847
  store i64 107, ptr %t848
  %r849 = load i64, ptr %t848
  %r850 = call i64 @rt_err(i64 %r849)
  store i64 %r850, ptr %t851
  ret i64 0
}
define i64 @rt_m_oob() {
entry:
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
  store i64 105, ptr %t852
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
  store i64 101, ptr %t864
  %r865 = load i64, ptr %t864
  %r866 = call i64 @rt_err(i64 %r865)
  store i64 %r866, ptr %t867
  store i64 120, ptr %t868
  %r869 = load i64, ptr %t868
  %r870 = call i64 @rt_err(i64 %r869)
  store i64 %r870, ptr %t871
  store i64 32, ptr %t872
  %r873 = load i64, ptr %t872
  %r874 = call i64 @rt_err(i64 %r873)
  store i64 %r874, ptr %t875
  store i64 111, ptr %t876
  %r877 = load i64, ptr %t876
  %r878 = call i64 @rt_err(i64 %r877)
  store i64 %r878, ptr %t879
  store i64 117, ptr %t880
  %r881 = load i64, ptr %t880
  %r882 = call i64 @rt_err(i64 %r881)
  store i64 %r882, ptr %t883
  store i64 116, ptr %t884
  %r885 = load i64, ptr %t884
  %r886 = call i64 @rt_err(i64 %r885)
  store i64 %r886, ptr %t887
  store i64 32, ptr %t888
  %r889 = load i64, ptr %t888
  %r890 = call i64 @rt_err(i64 %r889)
  store i64 %r890, ptr %t891
  store i64 111, ptr %t892
  %r893 = load i64, ptr %t892
  %r894 = call i64 @rt_err(i64 %r893)
  store i64 %r894, ptr %t895
  store i64 102, ptr %t896
  %r897 = load i64, ptr %t896
  %r898 = call i64 @rt_err(i64 %r897)
  store i64 %r898, ptr %t899
  store i64 32, ptr %t900
  %r901 = load i64, ptr %t900
  %r902 = call i64 @rt_err(i64 %r901)
  store i64 %r902, ptr %t903
  store i64 98, ptr %t904
  %r905 = load i64, ptr %t904
  %r906 = call i64 @rt_err(i64 %r905)
  store i64 %r906, ptr %t907
  store i64 111, ptr %t908
  %r909 = load i64, ptr %t908
  %r910 = call i64 @rt_err(i64 %r909)
  store i64 %r910, ptr %t911
  store i64 117, ptr %t912
  %r913 = load i64, ptr %t912
  %r914 = call i64 @rt_err(i64 %r913)
  store i64 %r914, ptr %t915
  store i64 110, ptr %t916
  %r917 = load i64, ptr %t916
  %r918 = call i64 @rt_err(i64 %r917)
  store i64 %r918, ptr %t919
  store i64 100, ptr %t920
  %r921 = load i64, ptr %t920
  %r922 = call i64 @rt_err(i64 %r921)
  store i64 %r922, ptr %t923
  store i64 115, ptr %t924
  %r925 = load i64, ptr %t924
  %r926 = call i64 @rt_err(i64 %r925)
  store i64 %r926, ptr %t927
  store i64 58, ptr %t928
  %r929 = load i64, ptr %t928
  %r930 = call i64 @rt_err(i64 %r929)
  store i64 %r930, ptr %t931
  store i64 32, ptr %t932
  %r933 = load i64, ptr %t932
  %r934 = call i64 @rt_err(i64 %r933)
  store i64 %r934, ptr %t935
  store i64 116, ptr %t936
  %r937 = load i64, ptr %t936
  %r938 = call i64 @rt_err(i64 %r937)
  store i64 %r938, ptr %t939
  store i64 104, ptr %t940
  %r941 = load i64, ptr %t940
  %r942 = call i64 @rt_err(i64 %r941)
  store i64 %r942, ptr %t943
  store i64 101, ptr %t944
  %r945 = load i64, ptr %t944
  %r946 = call i64 @rt_err(i64 %r945)
  store i64 %r946, ptr %t947
  store i64 32, ptr %t948
  %r949 = load i64, ptr %t948
  %r950 = call i64 @rt_err(i64 %r949)
  store i64 %r950, ptr %t951
  store i64 108, ptr %t952
  %r953 = load i64, ptr %t952
  %r954 = call i64 @rt_err(i64 %r953)
  store i64 %r954, ptr %t955
  store i64 101, ptr %t956
  %r957 = load i64, ptr %t956
  %r958 = call i64 @rt_err(i64 %r957)
  store i64 %r958, ptr %t959
  store i64 110, ptr %t960
  %r961 = load i64, ptr %t960
  %r962 = call i64 @rt_err(i64 %r961)
  store i64 %r962, ptr %t963
  store i64 103, ptr %t964
  %r965 = load i64, ptr %t964
  %r966 = call i64 @rt_err(i64 %r965)
  store i64 %r966, ptr %t967
  store i64 116, ptr %t968
  %r969 = load i64, ptr %t968
  %r970 = call i64 @rt_err(i64 %r969)
  store i64 %r970, ptr %t971
  store i64 104, ptr %t972
  %r973 = load i64, ptr %t972
  %r974 = call i64 @rt_err(i64 %r973)
  store i64 %r974, ptr %t975
  store i64 32, ptr %t976
  %r977 = load i64, ptr %t976
  %r978 = call i64 @rt_err(i64 %r977)
  store i64 %r978, ptr %t979
  store i64 105, ptr %t980
  %r981 = load i64, ptr %t980
  %r982 = call i64 @rt_err(i64 %r981)
  store i64 %r982, ptr %t983
  store i64 115, ptr %t984
  %r985 = load i64, ptr %t984
  %r986 = call i64 @rt_err(i64 %r985)
  store i64 %r986, ptr %t987
  store i64 32, ptr %t988
  %r989 = load i64, ptr %t988
  %r990 = call i64 @rt_err(i64 %r989)
  store i64 %r990, ptr %t991
  ret i64 0
}
define i64 @rt_m_vec_index() {
entry:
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
  store i64 118, ptr %t992
  %r993 = load i64, ptr %t992
  %r994 = call i64 @rt_err(i64 %r993)
  store i64 %r994, ptr %t995
  store i64 101, ptr %t996
  %r997 = load i64, ptr %t996
  %r998 = call i64 @rt_err(i64 %r997)
  store i64 %r998, ptr %t999
  store i64 99, ptr %t1000
  %r1001 = load i64, ptr %t1000
  %r1002 = call i64 @rt_err(i64 %r1001)
  store i64 %r1002, ptr %t1003
  store i64 32, ptr %t1004
  %r1005 = load i64, ptr %t1004
  %r1006 = call i64 @rt_err(i64 %r1005)
  store i64 %r1006, ptr %t1007
  store i64 105, ptr %t1008
  %r1009 = load i64, ptr %t1008
  %r1010 = call i64 @rt_err(i64 %r1009)
  store i64 %r1010, ptr %t1011
  store i64 110, ptr %t1012
  %r1013 = load i64, ptr %t1012
  %r1014 = call i64 @rt_err(i64 %r1013)
  store i64 %r1014, ptr %t1015
  store i64 100, ptr %t1016
  %r1017 = load i64, ptr %t1016
  %r1018 = call i64 @rt_err(i64 %r1017)
  store i64 %r1018, ptr %t1019
  store i64 101, ptr %t1020
  %r1021 = load i64, ptr %t1020
  %r1022 = call i64 @rt_err(i64 %r1021)
  store i64 %r1022, ptr %t1023
  store i64 120, ptr %t1024
  %r1025 = load i64, ptr %t1024
  %r1026 = call i64 @rt_err(i64 %r1025)
  store i64 %r1026, ptr %t1027
  store i64 32, ptr %t1028
  %r1029 = load i64, ptr %t1028
  %r1030 = call i64 @rt_err(i64 %r1029)
  store i64 %r1030, ptr %t1031
  store i64 111, ptr %t1032
  %r1033 = load i64, ptr %t1032
  %r1034 = call i64 @rt_err(i64 %r1033)
  store i64 %r1034, ptr %t1035
  store i64 117, ptr %t1036
  %r1037 = load i64, ptr %t1036
  %r1038 = call i64 @rt_err(i64 %r1037)
  store i64 %r1038, ptr %t1039
  store i64 116, ptr %t1040
  %r1041 = load i64, ptr %t1040
  %r1042 = call i64 @rt_err(i64 %r1041)
  store i64 %r1042, ptr %t1043
  store i64 32, ptr %t1044
  %r1045 = load i64, ptr %t1044
  %r1046 = call i64 @rt_err(i64 %r1045)
  store i64 %r1046, ptr %t1047
  store i64 111, ptr %t1048
  %r1049 = load i64, ptr %t1048
  %r1050 = call i64 @rt_err(i64 %r1049)
  store i64 %r1050, ptr %t1051
  store i64 102, ptr %t1052
  %r1053 = load i64, ptr %t1052
  %r1054 = call i64 @rt_err(i64 %r1053)
  store i64 %r1054, ptr %t1055
  store i64 32, ptr %t1056
  %r1057 = load i64, ptr %t1056
  %r1058 = call i64 @rt_err(i64 %r1057)
  store i64 %r1058, ptr %t1059
  store i64 114, ptr %t1060
  %r1061 = load i64, ptr %t1060
  %r1062 = call i64 @rt_err(i64 %r1061)
  store i64 %r1062, ptr %t1063
  store i64 97, ptr %t1064
  %r1065 = load i64, ptr %t1064
  %r1066 = call i64 @rt_err(i64 %r1065)
  store i64 %r1066, ptr %t1067
  store i64 110, ptr %t1068
  %r1069 = load i64, ptr %t1068
  %r1070 = call i64 @rt_err(i64 %r1069)
  store i64 %r1070, ptr %t1071
  store i64 103, ptr %t1072
  %r1073 = load i64, ptr %t1072
  %r1074 = call i64 @rt_err(i64 %r1073)
  store i64 %r1074, ptr %t1075
  store i64 101, ptr %t1076
  %r1077 = load i64, ptr %t1076
  %r1078 = call i64 @rt_err(i64 %r1077)
  store i64 %r1078, ptr %t1079
  ret i64 0
}
define i64 @rt_m_pop() {
entry:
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
  store i64 112, ptr %t1080
  %r1081 = load i64, ptr %t1080
  %r1082 = call i64 @rt_err(i64 %r1081)
  store i64 %r1082, ptr %t1083
  store i64 111, ptr %t1084
  %r1085 = load i64, ptr %t1084
  %r1086 = call i64 @rt_err(i64 %r1085)
  store i64 %r1086, ptr %t1087
  store i64 112, ptr %t1088
  %r1089 = load i64, ptr %t1088
  %r1090 = call i64 @rt_err(i64 %r1089)
  store i64 %r1090, ptr %t1091
  store i64 32, ptr %t1092
  %r1093 = load i64, ptr %t1092
  %r1094 = call i64 @rt_err(i64 %r1093)
  store i64 %r1094, ptr %t1095
  store i64 102, ptr %t1096
  %r1097 = load i64, ptr %t1096
  %r1098 = call i64 @rt_err(i64 %r1097)
  store i64 %r1098, ptr %t1099
  store i64 114, ptr %t1100
  %r1101 = load i64, ptr %t1100
  %r1102 = call i64 @rt_err(i64 %r1101)
  store i64 %r1102, ptr %t1103
  store i64 111, ptr %t1104
  %r1105 = load i64, ptr %t1104
  %r1106 = call i64 @rt_err(i64 %r1105)
  store i64 %r1106, ptr %t1107
  store i64 109, ptr %t1108
  %r1109 = load i64, ptr %t1108
  %r1110 = call i64 @rt_err(i64 %r1109)
  store i64 %r1110, ptr %t1111
  store i64 32, ptr %t1112
  %r1113 = load i64, ptr %t1112
  %r1114 = call i64 @rt_err(i64 %r1113)
  store i64 %r1114, ptr %t1115
  store i64 101, ptr %t1116
  %r1117 = load i64, ptr %t1116
  %r1118 = call i64 @rt_err(i64 %r1117)
  store i64 %r1118, ptr %t1119
  store i64 109, ptr %t1120
  %r1121 = load i64, ptr %t1120
  %r1122 = call i64 @rt_err(i64 %r1121)
  store i64 %r1122, ptr %t1123
  store i64 112, ptr %t1124
  %r1125 = load i64, ptr %t1124
  %r1126 = call i64 @rt_err(i64 %r1125)
  store i64 %r1126, ptr %t1127
  store i64 116, ptr %t1128
  %r1129 = load i64, ptr %t1128
  %r1130 = call i64 @rt_err(i64 %r1129)
  store i64 %r1130, ptr %t1131
  store i64 121, ptr %t1132
  %r1133 = load i64, ptr %t1132
  %r1134 = call i64 @rt_err(i64 %r1133)
  store i64 %r1134, ptr %t1135
  store i64 32, ptr %t1136
  %r1137 = load i64, ptr %t1136
  %r1138 = call i64 @rt_err(i64 %r1137)
  store i64 %r1138, ptr %t1139
  store i64 118, ptr %t1140
  %r1141 = load i64, ptr %t1140
  %r1142 = call i64 @rt_err(i64 %r1141)
  store i64 %r1142, ptr %t1143
  store i64 101, ptr %t1144
  %r1145 = load i64, ptr %t1144
  %r1146 = call i64 @rt_err(i64 %r1145)
  store i64 %r1146, ptr %t1147
  store i64 99, ptr %t1148
  %r1149 = load i64, ptr %t1148
  %r1150 = call i64 @rt_err(i64 %r1149)
  store i64 %r1150, ptr %t1151
  store i64 116, ptr %t1152
  %r1153 = load i64, ptr %t1152
  %r1154 = call i64 @rt_err(i64 %r1153)
  store i64 %r1154, ptr %t1155
  store i64 111, ptr %t1156
  %r1157 = load i64, ptr %t1156
  %r1158 = call i64 @rt_err(i64 %r1157)
  store i64 %r1158, ptr %t1159
  store i64 114, ptr %t1160
  %r1161 = load i64, ptr %t1160
  %r1162 = call i64 @rt_err(i64 %r1161)
  store i64 %r1162, ptr %t1163
  ret i64 0
}
define i64 @rt_m_slice() {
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
  store i64 115, ptr %t1164
  %r1165 = load i64, ptr %t1164
  %r1166 = call i64 @rt_err(i64 %r1165)
  store i64 %r1166, ptr %t1167
  store i64 108, ptr %t1168
  %r1169 = load i64, ptr %t1168
  %r1170 = call i64 @rt_err(i64 %r1169)
  store i64 %r1170, ptr %t1171
  store i64 105, ptr %t1172
  %r1173 = load i64, ptr %t1172
  %r1174 = call i64 @rt_err(i64 %r1173)
  store i64 %r1174, ptr %t1175
  store i64 99, ptr %t1176
  %r1177 = load i64, ptr %t1176
  %r1178 = call i64 @rt_err(i64 %r1177)
  store i64 %r1178, ptr %t1179
  store i64 101, ptr %t1180
  %r1181 = load i64, ptr %t1180
  %r1182 = call i64 @rt_err(i64 %r1181)
  store i64 %r1182, ptr %t1183
  store i64 32, ptr %t1184
  %r1185 = load i64, ptr %t1184
  %r1186 = call i64 @rt_err(i64 %r1185)
  store i64 %r1186, ptr %t1187
  store i64 111, ptr %t1188
  %r1189 = load i64, ptr %t1188
  %r1190 = call i64 @rt_err(i64 %r1189)
  store i64 %r1190, ptr %t1191
  store i64 117, ptr %t1192
  %r1193 = load i64, ptr %t1192
  %r1194 = call i64 @rt_err(i64 %r1193)
  store i64 %r1194, ptr %t1195
  store i64 116, ptr %t1196
  %r1197 = load i64, ptr %t1196
  %r1198 = call i64 @rt_err(i64 %r1197)
  store i64 %r1198, ptr %t1199
  store i64 32, ptr %t1200
  %r1201 = load i64, ptr %t1200
  %r1202 = call i64 @rt_err(i64 %r1201)
  store i64 %r1202, ptr %t1203
  store i64 111, ptr %t1204
  %r1205 = load i64, ptr %t1204
  %r1206 = call i64 @rt_err(i64 %r1205)
  store i64 %r1206, ptr %t1207
  store i64 102, ptr %t1208
  %r1209 = load i64, ptr %t1208
  %r1210 = call i64 @rt_err(i64 %r1209)
  store i64 %r1210, ptr %t1211
  store i64 32, ptr %t1212
  %r1213 = load i64, ptr %t1212
  %r1214 = call i64 @rt_err(i64 %r1213)
  store i64 %r1214, ptr %t1215
  store i64 98, ptr %t1216
  %r1217 = load i64, ptr %t1216
  %r1218 = call i64 @rt_err(i64 %r1217)
  store i64 %r1218, ptr %t1219
  store i64 111, ptr %t1220
  %r1221 = load i64, ptr %t1220
  %r1222 = call i64 @rt_err(i64 %r1221)
  store i64 %r1222, ptr %t1223
  store i64 117, ptr %t1224
  %r1225 = load i64, ptr %t1224
  %r1226 = call i64 @rt_err(i64 %r1225)
  store i64 %r1226, ptr %t1227
  store i64 110, ptr %t1228
  %r1229 = load i64, ptr %t1228
  %r1230 = call i64 @rt_err(i64 %r1229)
  store i64 %r1230, ptr %t1231
  store i64 100, ptr %t1232
  %r1233 = load i64, ptr %t1232
  %r1234 = call i64 @rt_err(i64 %r1233)
  store i64 %r1234, ptr %t1235
  store i64 115, ptr %t1236
  %r1237 = load i64, ptr %t1236
  %r1238 = call i64 @rt_err(i64 %r1237)
  store i64 %r1238, ptr %t1239
  ret i64 0
}
define i64 @rt_m_prefix() {
entry:
  %t1240 = alloca i64
  %t1243 = alloca i64
  %t1244 = alloca i64
  %t1249 = alloca i64
  %t1256 = alloca i64
  %t1258 = alloca i64
  %t1261 = alloca i64
  %t1252 = alloca i64
  %t1263 = alloca i64
  store i64 15, ptr %t1240
  %r1241 = load i64, ptr %t1240
  %r1242 = call i64 @rt_st(i64 %r1241)
  store i64 %r1242, ptr %t1243
  store i64 0, ptr %t1244
  %r1245 = load i64, ptr %t1243
  %r1246 = load i64, ptr %t1244
  %r1247 = icmp eq i64 %r1245, %r1246
  %r1248 = zext i1 %r1247 to i64
  store i64 %r1248, ptr %t1249
  %r1250 = load i64, ptr %t1249
  %r1251 = icmp ne i64 %r1250, 0
  store i64 zeroinitializer, ptr %t1252
  br i1 %r1251, label %L1253, label %L1255
L1253:
  store i64 15, ptr %t1256
  %r1257 = load i64, ptr %t1256
  store i64 1, ptr %t1258
  %r1259 = load i64, ptr %t1258
  %r1260 = call i64 @rt_set_st(i64 %r1257,i64 %r1259)
  store i64 %r1260, ptr %t1261
  call void @tr_panic_enter()
  store i64 0, ptr %t1252
  br label %L1255
L1255:
  %r1262 = call i64 @rt_m_prefix_text()
  store i64 %r1262, ptr %t1263
  ret i64 0
}
define i64 @rt_m_prefix_text() {
entry:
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
  %t1308 = alloca i64
  %t1311 = alloca i64
  %t1312 = alloca i64
  %t1315 = alloca i64
  %t1316 = alloca i64
  %t1319 = alloca i64
  store i64 116, ptr %t1264
  %r1265 = load i64, ptr %t1264
  %r1266 = call i64 @rt_err(i64 %r1265)
  store i64 %r1266, ptr %t1267
  store i64 114, ptr %t1268
  %r1269 = load i64, ptr %t1268
  %r1270 = call i64 @rt_err(i64 %r1269)
  store i64 %r1270, ptr %t1271
  store i64 97, ptr %t1272
  %r1273 = load i64, ptr %t1272
  %r1274 = call i64 @rt_err(i64 %r1273)
  store i64 %r1274, ptr %t1275
  store i64 105, ptr %t1276
  %r1277 = load i64, ptr %t1276
  %r1278 = call i64 @rt_err(i64 %r1277)
  store i64 %r1278, ptr %t1279
  store i64 110, ptr %t1280
  %r1281 = load i64, ptr %t1280
  %r1282 = call i64 @rt_err(i64 %r1281)
  store i64 %r1282, ptr %t1283
  store i64 58, ptr %t1284
  %r1285 = load i64, ptr %t1284
  %r1286 = call i64 @rt_err(i64 %r1285)
  store i64 %r1286, ptr %t1287
  store i64 32, ptr %t1288
  %r1289 = load i64, ptr %t1288
  %r1290 = call i64 @rt_err(i64 %r1289)
  store i64 %r1290, ptr %t1291
  store i64 112, ptr %t1292
  %r1293 = load i64, ptr %t1292
  %r1294 = call i64 @rt_err(i64 %r1293)
  store i64 %r1294, ptr %t1295
  store i64 97, ptr %t1296
  %r1297 = load i64, ptr %t1296
  %r1298 = call i64 @rt_err(i64 %r1297)
  store i64 %r1298, ptr %t1299
  store i64 110, ptr %t1300
  %r1301 = load i64, ptr %t1300
  %r1302 = call i64 @rt_err(i64 %r1301)
  store i64 %r1302, ptr %t1303
  store i64 105, ptr %t1304
  %r1305 = load i64, ptr %t1304
  %r1306 = call i64 @rt_err(i64 %r1305)
  store i64 %r1306, ptr %t1307
  store i64 99, ptr %t1308
  %r1309 = load i64, ptr %t1308
  %r1310 = call i64 @rt_err(i64 %r1309)
  store i64 %r1310, ptr %t1311
  store i64 58, ptr %t1312
  %r1313 = load i64, ptr %t1312
  %r1314 = call i64 @rt_err(i64 %r1313)
  store i64 %r1314, ptr %t1315
  store i64 32, ptr %t1316
  %r1317 = load i64, ptr %t1316
  %r1318 = call i64 @rt_err(i64 %r1317)
  store i64 %r1318, ptr %t1319
  ret i64 0
}
define i64 @rt_m_stats_a() {
entry:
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
  %t1412 = alloca i64
  %t1415 = alloca i64
  %t1416 = alloca i64
  %t1419 = alloca i64
  %t1420 = alloca i64
  %t1423 = alloca i64
  store i64 116, ptr %t1320
  %r1321 = load i64, ptr %t1320
  %r1322 = call i64 @rt_err(i64 %r1321)
  store i64 %r1322, ptr %t1323
  store i64 114, ptr %t1324
  %r1325 = load i64, ptr %t1324
  %r1326 = call i64 @rt_err(i64 %r1325)
  store i64 %r1326, ptr %t1327
  store i64 97, ptr %t1328
  %r1329 = load i64, ptr %t1328
  %r1330 = call i64 @rt_err(i64 %r1329)
  store i64 %r1330, ptr %t1331
  store i64 105, ptr %t1332
  %r1333 = load i64, ptr %t1332
  %r1334 = call i64 @rt_err(i64 %r1333)
  store i64 %r1334, ptr %t1335
  store i64 110, ptr %t1336
  %r1337 = load i64, ptr %t1336
  %r1338 = call i64 @rt_err(i64 %r1337)
  store i64 %r1338, ptr %t1339
  store i64 45, ptr %t1340
  %r1341 = load i64, ptr %t1340
  %r1342 = call i64 @rt_err(i64 %r1341)
  store i64 %r1342, ptr %t1343
  store i64 115, ptr %t1344
  %r1345 = load i64, ptr %t1344
  %r1346 = call i64 @rt_err(i64 %r1345)
  store i64 %r1346, ptr %t1347
  store i64 116, ptr %t1348
  %r1349 = load i64, ptr %t1348
  %r1350 = call i64 @rt_err(i64 %r1349)
  store i64 %r1350, ptr %t1351
  store i64 97, ptr %t1352
  %r1353 = load i64, ptr %t1352
  %r1354 = call i64 @rt_err(i64 %r1353)
  store i64 %r1354, ptr %t1355
  store i64 116, ptr %t1356
  %r1357 = load i64, ptr %t1356
  %r1358 = call i64 @rt_err(i64 %r1357)
  store i64 %r1358, ptr %t1359
  store i64 115, ptr %t1360
  %r1361 = load i64, ptr %t1360
  %r1362 = call i64 @rt_err(i64 %r1361)
  store i64 %r1362, ptr %t1363
  store i64 58, ptr %t1364
  %r1365 = load i64, ptr %t1364
  %r1366 = call i64 @rt_err(i64 %r1365)
  store i64 %r1366, ptr %t1367
  store i64 32, ptr %t1368
  %r1369 = load i64, ptr %t1368
  %r1370 = call i64 @rt_err(i64 %r1369)
  store i64 %r1370, ptr %t1371
  store i64 108, ptr %t1372
  %r1373 = load i64, ptr %t1372
  %r1374 = call i64 @rt_err(i64 %r1373)
  store i64 %r1374, ptr %t1375
  store i64 105, ptr %t1376
  %r1377 = load i64, ptr %t1376
  %r1378 = call i64 @rt_err(i64 %r1377)
  store i64 %r1378, ptr %t1379
  store i64 118, ptr %t1380
  %r1381 = load i64, ptr %t1380
  %r1382 = call i64 @rt_err(i64 %r1381)
  store i64 %r1382, ptr %t1383
  store i64 101, ptr %t1384
  %r1385 = load i64, ptr %t1384
  %r1386 = call i64 @rt_err(i64 %r1385)
  store i64 %r1386, ptr %t1387
  store i64 32, ptr %t1388
  %r1389 = load i64, ptr %t1388
  %r1390 = call i64 @rt_err(i64 %r1389)
  store i64 %r1390, ptr %t1391
  store i64 115, ptr %t1392
  %r1393 = load i64, ptr %t1392
  %r1394 = call i64 @rt_err(i64 %r1393)
  store i64 %r1394, ptr %t1395
  store i64 116, ptr %t1396
  %r1397 = load i64, ptr %t1396
  %r1398 = call i64 @rt_err(i64 %r1397)
  store i64 %r1398, ptr %t1399
  store i64 114, ptr %t1400
  %r1401 = load i64, ptr %t1400
  %r1402 = call i64 @rt_err(i64 %r1401)
  store i64 %r1402, ptr %t1403
  store i64 105, ptr %t1404
  %r1405 = load i64, ptr %t1404
  %r1406 = call i64 @rt_err(i64 %r1405)
  store i64 %r1406, ptr %t1407
  store i64 110, ptr %t1408
  %r1409 = load i64, ptr %t1408
  %r1410 = call i64 @rt_err(i64 %r1409)
  store i64 %r1410, ptr %t1411
  store i64 103, ptr %t1412
  %r1413 = load i64, ptr %t1412
  %r1414 = call i64 @rt_err(i64 %r1413)
  store i64 %r1414, ptr %t1415
  store i64 115, ptr %t1416
  %r1417 = load i64, ptr %t1416
  %r1418 = call i64 @rt_err(i64 %r1417)
  store i64 %r1418, ptr %t1419
  store i64 61, ptr %t1420
  %r1421 = load i64, ptr %t1420
  %r1422 = call i64 @rt_err(i64 %r1421)
  store i64 %r1422, ptr %t1423
  ret i64 0
}
define i64 @rt_m_stats_b() {
entry:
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
  store i64 32, ptr %t1424
  %r1425 = load i64, ptr %t1424
  %r1426 = call i64 @rt_err(i64 %r1425)
  store i64 %r1426, ptr %t1427
  store i64 118, ptr %t1428
  %r1429 = load i64, ptr %t1428
  %r1430 = call i64 @rt_err(i64 %r1429)
  store i64 %r1430, ptr %t1431
  store i64 101, ptr %t1432
  %r1433 = load i64, ptr %t1432
  %r1434 = call i64 @rt_err(i64 %r1433)
  store i64 %r1434, ptr %t1435
  store i64 99, ptr %t1436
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
define i64 @rt_m_stats_c() {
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
  %t1472 = alloca i64
  %t1475 = alloca i64
  store i64 32, ptr %t1448
  %r1449 = load i64, ptr %t1448
  %r1450 = call i64 @rt_err(i64 %r1449)
  store i64 %r1450, ptr %t1451
  store i64 98, ptr %t1452
  %r1453 = load i64, ptr %t1452
  %r1454 = call i64 @rt_err(i64 %r1453)
  store i64 %r1454, ptr %t1455
  store i64 111, ptr %t1456
  %r1457 = load i64, ptr %t1456
  %r1458 = call i64 @rt_err(i64 %r1457)
  store i64 %r1458, ptr %t1459
  store i64 120, ptr %t1460
  %r1461 = load i64, ptr %t1460
  %r1462 = call i64 @rt_err(i64 %r1461)
  store i64 %r1462, ptr %t1463
  store i64 101, ptr %t1464
  %r1465 = load i64, ptr %t1464
  %r1466 = call i64 @rt_err(i64 %r1465)
  store i64 %r1466, ptr %t1467
  store i64 115, ptr %t1468
  %r1469 = load i64, ptr %t1468
  %r1470 = call i64 @rt_err(i64 %r1469)
  store i64 %r1470, ptr %t1471
  store i64 61, ptr %t1472
  %r1473 = load i64, ptr %t1472
  %r1474 = call i64 @rt_err(i64 %r1473)
  store i64 %r1474, ptr %t1475
  ret i64 0
}
define i64 @rt_m_stats_d() {
entry:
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
  %t1520 = alloca i64
  %t1523 = alloca i64
  %t1524 = alloca i64
  %t1527 = alloca i64
  %t1528 = alloca i64
  %t1531 = alloca i64
  store i64 32, ptr %t1476
  %r1477 = load i64, ptr %t1476
  %r1478 = call i64 @rt_err(i64 %r1477)
  store i64 %r1478, ptr %t1479
  store i64 104, ptr %t1480
  %r1481 = load i64, ptr %t1480
  %r1482 = call i64 @rt_err(i64 %r1481)
  store i64 %r1482, ptr %t1483
  store i64 105, ptr %t1484
  %r1485 = load i64, ptr %t1484
  %r1486 = call i64 @rt_err(i64 %r1485)
  store i64 %r1486, ptr %t1487
  store i64 103, ptr %t1488
  %r1489 = load i64, ptr %t1488
  %r1490 = call i64 @rt_err(i64 %r1489)
  store i64 %r1490, ptr %t1491
  store i64 104, ptr %t1492
  %r1493 = load i64, ptr %t1492
  %r1494 = call i64 @rt_err(i64 %r1493)
  store i64 %r1494, ptr %t1495
  store i64 32, ptr %t1496
  %r1497 = load i64, ptr %t1496
  %r1498 = call i64 @rt_err(i64 %r1497)
  store i64 %r1498, ptr %t1499
  store i64 115, ptr %t1500
  %r1501 = load i64, ptr %t1500
  %r1502 = call i64 @rt_err(i64 %r1501)
  store i64 %r1502, ptr %t1503
  store i64 116, ptr %t1504
  %r1505 = load i64, ptr %t1504
  %r1506 = call i64 @rt_err(i64 %r1505)
  store i64 %r1506, ptr %t1507
  store i64 114, ptr %t1508
  %r1509 = load i64, ptr %t1508
  %r1510 = call i64 @rt_err(i64 %r1509)
  store i64 %r1510, ptr %t1511
  store i64 105, ptr %t1512
  %r1513 = load i64, ptr %t1512
  %r1514 = call i64 @rt_err(i64 %r1513)
  store i64 %r1514, ptr %t1515
  store i64 110, ptr %t1516
  %r1517 = load i64, ptr %t1516
  %r1518 = call i64 @rt_err(i64 %r1517)
  store i64 %r1518, ptr %t1519
  store i64 103, ptr %t1520
  %r1521 = load i64, ptr %t1520
  %r1522 = call i64 @rt_err(i64 %r1521)
  store i64 %r1522, ptr %t1523
  store i64 115, ptr %t1524
  %r1525 = load i64, ptr %t1524
  %r1526 = call i64 @rt_err(i64 %r1525)
  store i64 %r1526, ptr %t1527
  store i64 61, ptr %t1528
  %r1529 = load i64, ptr %t1528
  %r1530 = call i64 @rt_err(i64 %r1529)
  store i64 %r1530, ptr %t1531
  ret i64 0
}
define i64 @rt_err_cstr(i64 %a65) {
entry:
  %t1532 = alloca i64
  %t1534 = alloca i64
  %t1536 = alloca i64
  %t1540 = alloca i64
  %t1543 = alloca i64
  %t1545 = alloca i64
  %t1547 = alloca i64
  %t1548 = alloca i64
  %t1553 = alloca i64
  %t1556 = alloca i64
  %t1562 = alloca i64
  %t1565 = alloca i64
  %t1566 = alloca i64
  %t1570 = alloca i64
  store i64 %a65, ptr %t1532
  %r1533 = load i64, ptr %t1532
  store i64 %r1533, ptr %t1534
  %r1535 = load i64, ptr %t1534
  store i64 %r1535, ptr %t1536
  br label %L1537
L1537:
  %r1539 = load i64, ptr %t1536
  store i64 %r1539, ptr %t1540
  %r1541 = load i64, ptr %t1540
  %r1542 = call i64 @rt_peek8(i64 %r1541)
  store i64 %r1542, ptr %t1543
  %r1544 = load i64, ptr %t1543
  store i64 %r1544, ptr %t1545
  %r1546 = load i64, ptr %t1545
  store i64 %r1546, ptr %t1547
  store i64 0, ptr %t1548
  %r1549 = load i64, ptr %t1547
  %r1550 = load i64, ptr %t1548
  %r1551 = icmp eq i64 %r1549, %r1550
  %r1552 = zext i1 %r1551 to i64
  store i64 %r1552, ptr %t1553
  %r1554 = load i64, ptr %t1553
  %r1555 = icmp ne i64 %r1554, 0
  store i64 zeroinitializer, ptr %t1556
  br i1 %r1555, label %L1557, label %L1559
L1557:
  br label %L1538
L1560:
  store i64 0, ptr %t1556
  br label %L1559
L1559:
  %r1561 = load i64, ptr %t1545
  store i64 %r1561, ptr %t1562
  %r1563 = load i64, ptr %t1562
  %r1564 = call i64 @rt_err(i64 %r1563)
  store i64 %r1564, ptr %t1565
  store i64 1, ptr %t1566
  %r1567 = load i64, ptr %t1536
  %r1568 = load i64, ptr %t1566
  %r1569 = call i64 @rt_wadd(i64 %r1567, i64 %r1568, i64 7)
  store i64 %r1569, ptr %t1570
  %r1571 = load i64, ptr %t1570
  store i64 %r1571, ptr %t1536
  br label %L1537
L1538:
  ret i64 0
}
define i64 @rt_err_int(i64 %a66) {
entry:
  %t1572 = alloca i64
  %t1574 = alloca i64
  %t1575 = alloca i64
  %t1580 = alloca i64
  %t1587 = alloca i64
  %t1590 = alloca i64
  %t1592 = alloca i64
  %t1593 = alloca i64
  %t1598 = alloca i64
  %t1606 = alloca i64
  %t1607 = alloca i64
  %t1611 = alloca i64
  %t1614 = alloca i64
  %t1601 = alloca i64
  %t1615 = alloca i64
  %t1617 = alloca i64
  %t1618 = alloca i64
  %t1622 = alloca i64
  %t1626 = alloca i64
  %t1629 = alloca i64
  %t1583 = alloca i64
  %t1632 = alloca i64
  %t1633 = alloca i64
  %t1638 = alloca i64
  %t1646 = alloca i64
  %t1647 = alloca i64
  %t1651 = alloca i64
  %t1654 = alloca i64
  %t1641 = alloca i64
  %t1655 = alloca i64
  %t1657 = alloca i64
  %t1658 = alloca i64
  %t1662 = alloca i64
  %t1666 = alloca i64
  %t1669 = alloca i64
  store i64 %a66, ptr %t1572
  %r1573 = load i64, ptr %t1572
  store i64 %r1573, ptr %t1574
  store i64 0, ptr %t1575
  %r1576 = load i64, ptr %t1574
  %r1577 = load i64, ptr %t1575
  %r1578 = icmp slt i64 %r1576, %r1577
  %r1579 = zext i1 %r1578 to i64
  store i64 %r1579, ptr %t1580
  %r1581 = load i64, ptr %t1580
  %r1582 = icmp ne i64 %r1581, 0
  store i64 zeroinitializer, ptr %t1583
  br i1 %r1582, label %L1584, label %L1586
L1584:
  store i64 45, ptr %t1587
  %r1588 = load i64, ptr %t1587
  %r1589 = call i64 @rt_err(i64 %r1588)
  store i64 %r1589, ptr %t1590
  %r1591 = load i64, ptr %t1572
  store i64 %r1591, ptr %t1592
  store i64 -10, ptr %t1593
  %r1594 = load i64, ptr %t1592
  %r1595 = load i64, ptr %t1593
  %r1596 = icmp sle i64 %r1594, %r1595
  %r1597 = zext i1 %r1596 to i64
  store i64 %r1597, ptr %t1598
  %r1599 = load i64, ptr %t1598
  %r1600 = icmp ne i64 %r1599, 0
  store i64 zeroinitializer, ptr %t1601
  br i1 %r1600, label %L1602, label %L1604
L1602:
  %r1605 = load i64, ptr %t1572
  store i64 %r1605, ptr %t1606
  store i64 10, ptr %t1607
  %r1608 = load i64, ptr %t1606
  %r1609 = load i64, ptr %t1607
  %r1610 = call i64 @rt_wquotient(i64 %r1608, i64 %r1609, i64 7)
  store i64 %r1610, ptr %t1611
  %r1612 = load i64, ptr %t1611
  %r1613 = call i64 @rt_err_digits_neg(i64 %r1612)
  store i64 %r1613, ptr %t1614
  store i64 0, ptr %t1601
  br label %L1604
L1604:
  store i64 48, ptr %t1615
  %r1616 = load i64, ptr %t1572
  store i64 %r1616, ptr %t1617
  store i64 10, ptr %t1618
  %r1619 = load i64, ptr %t1617
  %r1620 = load i64, ptr %t1618
  %r1621 = call i64 @rt_wremainder(i64 %r1619, i64 %r1620, i64 7)
  store i64 %r1621, ptr %t1622
  %r1623 = load i64, ptr %t1615
  %r1624 = load i64, ptr %t1622
  %r1625 = call i64 @rt_wsub(i64 %r1623, i64 %r1624, i64 7)
  store i64 %r1625, ptr %t1626
  %r1627 = load i64, ptr %t1626
  %r1628 = call i64 @rt_err(i64 %r1627)
  store i64 %r1628, ptr %t1629
  ret i64 0
L1630:
  store i64 0, ptr %t1583
  br label %L1586
L1586:
  %r1631 = load i64, ptr %t1572
  store i64 %r1631, ptr %t1632
  store i64 10, ptr %t1633
  %r1634 = load i64, ptr %t1632
  %r1635 = load i64, ptr %t1633
  %r1636 = icmp sge i64 %r1634, %r1635
  %r1637 = zext i1 %r1636 to i64
  store i64 %r1637, ptr %t1638
  %r1639 = load i64, ptr %t1638
  %r1640 = icmp ne i64 %r1639, 0
  store i64 zeroinitializer, ptr %t1641
  br i1 %r1640, label %L1642, label %L1644
L1642:
  %r1645 = load i64, ptr %t1572
  store i64 %r1645, ptr %t1646
  store i64 10, ptr %t1647
  %r1648 = load i64, ptr %t1646
  %r1649 = load i64, ptr %t1647
  %r1650 = call i64 @rt_wquotient(i64 %r1648, i64 %r1649, i64 7)
  store i64 %r1650, ptr %t1651
  %r1652 = load i64, ptr %t1651
  %r1653 = call i64 @rt_err_int(i64 %r1652)
  store i64 %r1653, ptr %t1654
  store i64 0, ptr %t1641
  br label %L1644
L1644:
  store i64 48, ptr %t1655
  %r1656 = load i64, ptr %t1572
  store i64 %r1656, ptr %t1657
  store i64 10, ptr %t1658
  %r1659 = load i64, ptr %t1657
  %r1660 = load i64, ptr %t1658
  %r1661 = call i64 @rt_wremainder(i64 %r1659, i64 %r1660, i64 7)
  store i64 %r1661, ptr %t1662
  %r1663 = load i64, ptr %t1655
  %r1664 = load i64, ptr %t1662
  %r1665 = call i64 @rt_wadd(i64 %r1663, i64 %r1664, i64 7)
  store i64 %r1665, ptr %t1666
  %r1667 = load i64, ptr %t1666
  %r1668 = call i64 @rt_err(i64 %r1667)
  store i64 %r1668, ptr %t1669
  ret i64 0
}
define i64 @rt_err_digits_neg(i64 %a67) {
entry:
  %t1670 = alloca i64
  %t1672 = alloca i64
  %t1673 = alloca i64
  %t1678 = alloca i64
  %t1686 = alloca i64
  %t1687 = alloca i64
  %t1691 = alloca i64
  %t1694 = alloca i64
  %t1681 = alloca i64
  %t1695 = alloca i64
  %t1697 = alloca i64
  %t1698 = alloca i64
  %t1702 = alloca i64
  %t1706 = alloca i64
  %t1709 = alloca i64
  store i64 %a67, ptr %t1670
  %r1671 = load i64, ptr %t1670
  store i64 %r1671, ptr %t1672
  store i64 -10, ptr %t1673
  %r1674 = load i64, ptr %t1672
  %r1675 = load i64, ptr %t1673
  %r1676 = icmp sle i64 %r1674, %r1675
  %r1677 = zext i1 %r1676 to i64
  store i64 %r1677, ptr %t1678
  %r1679 = load i64, ptr %t1678
  %r1680 = icmp ne i64 %r1679, 0
  store i64 zeroinitializer, ptr %t1681
  br i1 %r1680, label %L1682, label %L1684
L1682:
  %r1685 = load i64, ptr %t1670
  store i64 %r1685, ptr %t1686
  store i64 10, ptr %t1687
  %r1688 = load i64, ptr %t1686
  %r1689 = load i64, ptr %t1687
  %r1690 = call i64 @rt_wquotient(i64 %r1688, i64 %r1689, i64 7)
  store i64 %r1690, ptr %t1691
  %r1692 = load i64, ptr %t1691
  %r1693 = call i64 @rt_err_digits_neg(i64 %r1692)
  store i64 %r1693, ptr %t1694
  store i64 0, ptr %t1681
  br label %L1684
L1684:
  store i64 48, ptr %t1695
  %r1696 = load i64, ptr %t1670
  store i64 %r1696, ptr %t1697
  store i64 10, ptr %t1698
  %r1699 = load i64, ptr %t1697
  %r1700 = load i64, ptr %t1698
  %r1701 = call i64 @rt_wremainder(i64 %r1699, i64 %r1700, i64 7)
  store i64 %r1701, ptr %t1702
  %r1703 = load i64, ptr %t1695
  %r1704 = load i64, ptr %t1702
  %r1705 = call i64 @rt_wsub(i64 %r1703, i64 %r1704, i64 7)
  store i64 %r1705, ptr %t1706
  %r1707 = load i64, ptr %t1706
  %r1708 = call i64 @rt_err(i64 %r1707)
  store i64 %r1708, ptr %t1709
  ret i64 0
}
define i64 @rt_die() {
entry:
  %t1710 = alloca i64
  %t1713 = alloca i64
  %t1714 = alloca i64
  %t1717 = alloca i64
  %t1718 = alloca i64
  store i64 10, ptr %t1710
  %r1711 = load i64, ptr %t1710
  %r1712 = call i64 @rt_err(i64 %r1711)
  store i64 %r1712, ptr %t1713
  store i64 101, ptr %t1714
  %r1715 = load i64, ptr %t1714
  %r1716 = call i64 @rt_quit(i64 %r1715)
  store i64 %r1716, ptr %t1717
  store i64 0, ptr %t1718
  %r1719 = load i64, ptr %t1718
  ret i64 %r1719
}
define i64 @rt_panic_train(i64 %a68) {
entry:
  %t1720 = alloca i64
  %t1722 = alloca i64
  %t1724 = alloca i64
  %t1727 = alloca i64
  %t1729 = alloca i64
  store i64 %a68, ptr %t1720
  %r1721 = call i64 @rt_m_prefix()
  store i64 %r1721, ptr %t1722
  %r1723 = load i64, ptr %t1720
  store i64 %r1723, ptr %t1724
  %r1725 = load i64, ptr %t1724
  %r1726 = call i64 @rt_err_cstr(i64 %r1725)
  store i64 %r1726, ptr %t1727
  %r1728 = call i64 @rt_die()
  store i64 %r1728, ptr %t1729
  %r1730 = load i64, ptr %t1729
  ret i64 %r1730
}
define i64 @rt_demand(i64 %a69,i64 %a70) {
entry:
  %t1731 = alloca i64
  %t1732 = alloca i64
  %t1734 = alloca i64
  %t1735 = alloca i64
  %t1740 = alloca i64
  %t1747 = alloca i64
  %t1743 = alloca i64
  %t1751 = alloca i64
  %t1754 = alloca i64
  store i64 %a69, ptr %t1731
  store i64 %a70, ptr %t1732
  %r1733 = load i64, ptr %t1731
  store i64 %r1733, ptr %t1734
  store i64 0, ptr %t1735
  %r1736 = load i64, ptr %t1734
  %r1737 = load i64, ptr %t1735
  %r1738 = icmp ne i64 %r1736, %r1737
  %r1739 = zext i1 %r1738 to i64
  store i64 %r1739, ptr %t1740
  %r1741 = load i64, ptr %t1740
  %r1742 = icmp ne i64 %r1741, 0
  store i64 zeroinitializer, ptr %t1743
  br i1 %r1742, label %L1744, label %L1746
L1744:
  store i64 0, ptr %t1747
  %r1748 = load i64, ptr %t1747
  ret i64 %r1748
L1749:
  store i64 0, ptr %t1743
  br label %L1746
L1746:
  %r1750 = load i64, ptr %t1732
  store i64 %r1750, ptr %t1751
  %r1752 = load i64, ptr %t1751
  %r1753 = call i64 @rt_panic_train(i64 %r1752)
  store i64 %r1753, ptr %t1754
  %r1755 = load i64, ptr %t1754
  ret i64 %r1755
}
define i64 @rt_sv_fail() {
entry:
  %t1757 = alloca i64
  %t1759 = alloca i64
  %t1761 = alloca i64
  %r1756 = call i64 @rt_m_prefix()
  store i64 %r1756, ptr %t1757
  %r1758 = call i64 @rt_m_alloc()
  store i64 %r1758, ptr %t1759
  %r1760 = call i64 @rt_die()
  store i64 %r1760, ptr %t1761
  %r1762 = load i64, ptr %t1761
  ret i64 %r1762
}
define i64 @rt_max_word() {
entry:
  %t1763 = alloca i64
  store i64 9223372036854775807, ptr %t1763
  %r1764 = load i64, ptr %t1763
  ret i64 %r1764
}
define i64 @rt_grown_cap(i64 %a71,i64 %a72,i64 %a73) {
entry:
  %t1765 = alloca i64
  %t1766 = alloca i64
  %t1767 = alloca i64
  %t1769 = alloca i64
  %t1771 = alloca i64
  %t1773 = alloca i64
  %t1775 = alloca i64
  %t1780 = alloca i64
  %t1788 = alloca i64
  %t1783 = alloca i64
  %t1794 = alloca i64
  %t1796 = alloca i64
  %t1801 = alloca i64
  %t1805 = alloca i64
  %t1807 = alloca i64
  %t1808 = alloca i64
  %t1812 = alloca i64
  %t1817 = alloca i64
  %t1825 = alloca i64
  %t1820 = alloca i64
  %t1826 = alloca i64
  %t1830 = alloca i64
  %t1833 = alloca i64
  store i64 %a71, ptr %t1765
  store i64 %a72, ptr %t1766
  store i64 %a73, ptr %t1767
  %r1768 = load i64, ptr %t1765
  store i64 %r1768, ptr %t1769
  %r1770 = load i64, ptr %t1769
  store i64 %r1770, ptr %t1771
  %r1772 = load i64, ptr %t1771
  store i64 %r1772, ptr %t1773
  %r1774 = load i64, ptr %t1767
  store i64 %r1774, ptr %t1775
  %r1776 = load i64, ptr %t1773
  %r1777 = load i64, ptr %t1775
  %r1778 = icmp slt i64 %r1776, %r1777
  %r1779 = zext i1 %r1778 to i64
  store i64 %r1779, ptr %t1780
  %r1781 = load i64, ptr %t1780
  %r1782 = icmp ne i64 %r1781, 0
  store i64 zeroinitializer, ptr %t1783
  br i1 %r1782, label %L1784, label %L1786
L1784:
  %r1787 = load i64, ptr %t1767
  store i64 %r1787, ptr %t1788
  %r1789 = load i64, ptr %t1788
  store i64 %r1789, ptr %t1771
  store i64 0, ptr %t1783
  br label %L1786
L1786:
  br label %L1790
L1790:
  %r1793 = load i64, ptr %t1771
  store i64 %r1793, ptr %t1794
  %r1795 = load i64, ptr %t1766
  store i64 %r1795, ptr %t1796
  %r1797 = load i64, ptr %t1794
  %r1798 = load i64, ptr %t1796
  %r1799 = icmp slt i64 %r1797, %r1798
  %r1800 = zext i1 %r1799 to i64
  store i64 %r1800, ptr %t1801
  %r1802 = load i64, ptr %t1801
  %r1803 = icmp ne i64 %r1802, 0
  br i1 %r1803, label %L1791, label %L1792
L1791:
  %r1804 = load i64, ptr %t1771
  store i64 %r1804, ptr %t1805
  %r1806 = call i64 @rt_max_word()
  store i64 %r1806, ptr %t1807
  store i64 2, ptr %t1808
  %r1809 = load i64, ptr %t1807
  %r1810 = load i64, ptr %t1808
  %r1811 = call i64 @rt_wquotient(i64 %r1809, i64 %r1810, i64 7)
  store i64 %r1811, ptr %t1812
  %r1813 = load i64, ptr %t1805
  %r1814 = load i64, ptr %t1812
  %r1815 = icmp sgt i64 %r1813, %r1814
  %r1816 = zext i1 %r1815 to i64
  store i64 %r1816, ptr %t1817
  %r1818 = load i64, ptr %t1817
  %r1819 = icmp ne i64 %r1818, 0
  store i64 zeroinitializer, ptr %t1820
  br i1 %r1819, label %L1821, label %L1823
L1821:
  %r1824 = call i64 @rt_sv_fail()
  store i64 %r1824, ptr %t1825
  store i64 0, ptr %t1820
  br label %L1823
L1823:
  store i64 2, ptr %t1826
  %r1827 = load i64, ptr %t1771
  %r1828 = load i64, ptr %t1826
  %r1829 = call i64 @rt_wmul(i64 %r1827, i64 %r1828, i64 7)
  store i64 %r1829, ptr %t1830
  %r1831 = load i64, ptr %t1830
  store i64 %r1831, ptr %t1771
  br label %L1790
L1792:
  %r1832 = load i64, ptr %t1771
  store i64 %r1832, ptr %t1833
  %r1834 = load i64, ptr %t1833
  ret i64 %r1834
}
define i64 @rt_resize(i64 %a74,i64 %a75) {
entry:
  %t1835 = alloca i64
  %t1836 = alloca i64
  %t1838 = alloca i64
  %t1841 = alloca i64
  %t1846 = alloca i64
  %t1848 = alloca i64
  %t1850 = alloca i64
  %t1851 = alloca i64
  %t1856 = alloca i64
  %t1864 = alloca i64
  %t1859 = alloca i64
  %t1866 = alloca i64
  store i64 %a74, ptr %t1835
  store i64 %a75, ptr %t1836
  %r1837 = load i64, ptr %t1835
  store i64 %r1837, ptr %t1838
  %r1839 = load i64, ptr %t1838
  %r1840 = load i64, ptr %t1836
  store i64 %r1840, ptr %t1841
  %r1842 = load i64, ptr %t1841
  %r1843 = load i64, ptr %t1838
  %r1844 = load i64, ptr %t1841
  %r1845 = call i64 @realloc(i64 %r1843, i64 %r1844)
  store i64 %r1845, ptr %t1846
  %r1847 = load i64, ptr %t1846
  store i64 %r1847, ptr %t1848
  %r1849 = load i64, ptr %t1848
  store i64 %r1849, ptr %t1850
  store i64 0, ptr %t1851
  %r1852 = load i64, ptr %t1850
  %r1853 = load i64, ptr %t1851
  %r1854 = icmp eq i64 %r1852, %r1853
  %r1855 = zext i1 %r1854 to i64
  store i64 %r1855, ptr %t1856
  %r1857 = load i64, ptr %t1856
  %r1858 = icmp ne i64 %r1857, 0
  store i64 zeroinitializer, ptr %t1859
  br i1 %r1858, label %L1860, label %L1862
L1860:
  %r1863 = call i64 @rt_sv_fail()
  store i64 %r1863, ptr %t1864
  store i64 0, ptr %t1859
  br label %L1862
L1862:
  %r1865 = load i64, ptr %t1848
  store i64 %r1865, ptr %t1866
  %r1867 = load i64, ptr %t1866
  ret i64 %r1867
}
define i64 @rt_s_slot(i64 %a76) {
entry:
  %t1868 = alloca i64
  %t1869 = alloca i64
  %t1872 = alloca i64
  %t1875 = alloca i64
  %t1877 = alloca i64
  %t1880 = alloca i64
  store i64 %a76, ptr %t1868
  store i64 0, ptr %t1869
  %r1870 = load i64, ptr %t1869
  %r1871 = call i64 @rt_st(i64 %r1870)
  store i64 %r1871, ptr %t1872
  %r1873 = load i64, ptr %t1872
  %r1874 = load i64, ptr %t1868
  store i64 %r1874, ptr %t1875
  %r1876 = load i64, ptr %t1875
  store i64 24, ptr %t1877
  %r1878 = load i64, ptr %t1877
  %r1879 = call i64 @rt_slot(i64 %r1873,i64 %r1876,i64 %r1878)
  store i64 %r1879, ptr %t1880
  %r1881 = load i64, ptr %t1880
  ret i64 %r1881
}
define i64 @rt_sv_handle() {
entry:
  %t1882 = alloca i64
  %t1884 = alloca i64
  %t1887 = alloca i64
  %t1888 = alloca i64
  %t1892 = alloca i64
  %t1895 = alloca i64
  %t1896 = alloca i64
  %t1899 = alloca i64
  %t1900 = alloca i64
  %t1904 = alloca i64
  %t1906 = alloca i64
  %t1908 = alloca i64
  %t1909 = alloca i64
  %t1914 = alloca i64
  %t1922 = alloca i64
  %t1925 = alloca i64
  %t1927 = alloca i64
  %t1928 = alloca i64
  %t1931 = alloca i64
  %t1934 = alloca i64
  %t1935 = alloca i64
  %t1939 = alloca i64
  %t1942 = alloca i64
  %t1944 = alloca i64
  %t1946 = alloca i64
  %t1949 = alloca i64
  %t1951 = alloca i64
  %t1953 = alloca i64
  %t1956 = alloca i64
  %t1958 = alloca i64
  %t1961 = alloca i64
  %t1963 = alloca i64
  %t1965 = alloca i64
  %t1968 = alloca i64
  %t1970 = alloca i64
  %t1973 = alloca i64
  %t1975 = alloca i64
  %t1917 = alloca i64
  %t1978 = alloca i64
  %t1981 = alloca i64
  %t1982 = alloca i64
  %t1985 = alloca i64
  %t1990 = alloca i64
  %t1997 = alloca i64
  %t2000 = alloca i64
  %t2001 = alloca i64
  %t2005 = alloca i64
  %t2007 = alloca i64
  %t2008 = alloca i64
  %t2011 = alloca i64
  %t2012 = alloca i64
  %t2017 = alloca i64
  %t2024 = alloca i64
  %t2020 = alloca i64
  %t2027 = alloca i64
  %t2029 = alloca i64
  %t2030 = alloca i64
  %t2034 = alloca i64
  %t2039 = alloca i64
  %t2047 = alloca i64
  %t2042 = alloca i64
  %t2048 = alloca i64
  %t2050 = alloca i64
  %t2053 = alloca i64
  %t2056 = alloca i64
  %t2057 = alloca i64
  %t2061 = alloca i64
  %t2064 = alloca i64
  %t2067 = alloca i64
  %t2068 = alloca i64
  %t2071 = alloca i64
  %t2074 = alloca i64
  %t1993 = alloca i64
  %t2075 = alloca i64
  %t2078 = alloca i64
  %t2080 = alloca i64
  %t2082 = alloca i64
  %t2085 = alloca i64
  %t2087 = alloca i64
  %t2089 = alloca i64
  %t2091 = alloca i64
  %t2094 = alloca i64
  %t2096 = alloca i64
  %t2098 = alloca i64
  %t2101 = alloca i64
  %t2103 = alloca i64
  %t2106 = alloca i64
  %t2108 = alloca i64
  %t2110 = alloca i64
  %t2113 = alloca i64
  %t2115 = alloca i64
  %t2118 = alloca i64
  %t2119 = alloca i64
  %t2122 = alloca i64
  %t2123 = alloca i64
  %t2127 = alloca i64
  %t2130 = alloca i64
  %t2132 = alloca i64
  store i64 4, ptr %t1882
  %r1883 = load i64, ptr %t1882
  store i64 4, ptr %t1884
  %r1885 = load i64, ptr %t1884
  %r1886 = call i64 @rt_st(i64 %r1885)
  store i64 %r1886, ptr %t1887
  store i64 1, ptr %t1888
  %r1889 = load i64, ptr %t1887
  %r1890 = load i64, ptr %t1888
  %r1891 = call i64 @rt_wadd(i64 %r1889, i64 %r1890, i64 7)
  store i64 %r1891, ptr %t1892
  %r1893 = load i64, ptr %t1892
  %r1894 = call i64 @rt_set_st(i64 %r1883,i64 %r1893)
  store i64 %r1894, ptr %t1895
  store i64 3, ptr %t1896
  %r1897 = load i64, ptr %t1896
  %r1898 = call i64 @rt_st(i64 %r1897)
  store i64 %r1898, ptr %t1899
  store i64 1, ptr %t1900
  %r1901 = load i64, ptr %t1899
  %r1902 = load i64, ptr %t1900
  %r1903 = call i64 @rt_wsub(i64 %r1901, i64 %r1902, i64 7)
  store i64 %r1903, ptr %t1904
  %r1905 = load i64, ptr %t1904
  store i64 %r1905, ptr %t1906
  %r1907 = load i64, ptr %t1906
  store i64 %r1907, ptr %t1908
  store i64 0, ptr %t1909
  %r1910 = load i64, ptr %t1908
  %r1911 = load i64, ptr %t1909
  %r1912 = icmp sge i64 %r1910, %r1911
  %r1913 = zext i1 %r1912 to i64
  store i64 %r1913, ptr %t1914
  %r1915 = load i64, ptr %t1914
  %r1916 = icmp ne i64 %r1915, 0
  store i64 zeroinitializer, ptr %t1917
  br i1 %r1916, label %L1918, label %L1920
L1918:
  %r1921 = load i64, ptr %t1906
  store i64 %r1921, ptr %t1922
  %r1923 = load i64, ptr %t1922
  %r1924 = call i64 @rt_s_slot(i64 %r1923)
  store i64 %r1924, ptr %t1925
  %r1926 = load i64, ptr %t1925
  store i64 %r1926, ptr %t1927
  store i64 3, ptr %t1928
  %r1929 = load i64, ptr %t1928
  %r1930 = load i64, ptr %t1927
  store i64 %r1930, ptr %t1931
  %r1932 = load i64, ptr %t1931
  %r1933 = call i64 @rt_peek(i64 %r1932)
  store i64 %r1933, ptr %t1934
  store i64 1, ptr %t1935
  %r1936 = load i64, ptr %t1934
  %r1937 = load i64, ptr %t1935
  %r1938 = call i64 @rt_wadd(i64 %r1936, i64 %r1937, i64 7)
  store i64 %r1938, ptr %t1939
  %r1940 = load i64, ptr %t1939
  %r1941 = call i64 @rt_set_st(i64 %r1929,i64 %r1940)
  store i64 %r1941, ptr %t1942
  %r1943 = load i64, ptr %t1927
  store i64 %r1943, ptr %t1944
  %r1945 = load i64, ptr %t1944
  store i64 0, ptr %t1946
  %r1947 = load i64, ptr %t1946
  %r1948 = call i64 @rt_poke(i64 %r1945,i64 %r1947)
  store i64 %r1948, ptr %t1949
  %r1950 = load i64, ptr %t1927
  store i64 %r1950, ptr %t1951
  %r1952 = load i64, ptr %t1951
  store i64 1, ptr %t1953
  %r1954 = load i64, ptr %t1953
  %r1955 = call i64 @rt_at(i64 %r1952,i64 %r1954)
  store i64 %r1955, ptr %t1956
  %r1957 = load i64, ptr %t1956
  store i64 0, ptr %t1958
  %r1959 = load i64, ptr %t1958
  %r1960 = call i64 @rt_poke(i64 %r1957,i64 %r1959)
  store i64 %r1960, ptr %t1961
  %r1962 = load i64, ptr %t1927
  store i64 %r1962, ptr %t1963
  %r1964 = load i64, ptr %t1963
  store i64 2, ptr %t1965
  %r1966 = load i64, ptr %t1965
  %r1967 = call i64 @rt_at(i64 %r1964,i64 %r1966)
  store i64 %r1967, ptr %t1968
  %r1969 = load i64, ptr %t1968
  store i64 0, ptr %t1970
  %r1971 = load i64, ptr %t1970
  %r1972 = call i64 @rt_poke(i64 %r1969,i64 %r1971)
  store i64 %r1972, ptr %t1973
  %r1974 = load i64, ptr %t1906
  store i64 %r1974, ptr %t1975
  %r1976 = load i64, ptr %t1975
  ret i64 %r1976
L1977:
  store i64 0, ptr %t1917
  br label %L1920
L1920:
  store i64 1, ptr %t1978
  %r1979 = load i64, ptr %t1978
  %r1980 = call i64 @rt_st(i64 %r1979)
  store i64 %r1980, ptr %t1981
  store i64 2, ptr %t1982
  %r1983 = load i64, ptr %t1982
  %r1984 = call i64 @rt_st(i64 %r1983)
  store i64 %r1984, ptr %t1985
  %r1986 = load i64, ptr %t1981
  %r1987 = load i64, ptr %t1985
  %r1988 = icmp eq i64 %r1986, %r1987
  %r1989 = zext i1 %r1988 to i64
  store i64 %r1989, ptr %t1990
  %r1991 = load i64, ptr %t1990
  %r1992 = icmp ne i64 %r1991, 0
  store i64 zeroinitializer, ptr %t1993
  br i1 %r1992, label %L1994, label %L1996
L1994:
  store i64 2, ptr %t1997
  %r1998 = load i64, ptr %t1997
  %r1999 = call i64 @rt_st(i64 %r1998)
  store i64 %r1999, ptr %t2000
  store i64 2, ptr %t2001
  %r2002 = load i64, ptr %t2000
  %r2003 = load i64, ptr %t2001
  %r2004 = call i64 @rt_wmul(i64 %r2002, i64 %r2003, i64 7)
  store i64 %r2004, ptr %t2005
  %r2006 = load i64, ptr %t2005
  store i64 %r2006, ptr %t2007
  store i64 2, ptr %t2008
  %r2009 = load i64, ptr %t2008
  %r2010 = call i64 @rt_st(i64 %r2009)
  store i64 %r2010, ptr %t2011
  store i64 16, ptr %t2012
  %r2013 = load i64, ptr %t2011
  %r2014 = load i64, ptr %t2012
  %r2015 = icmp slt i64 %r2013, %r2014
  %r2016 = zext i1 %r2015 to i64
  store i64 %r2016, ptr %t2017
  %r2018 = load i64, ptr %t2017
  %r2019 = icmp ne i64 %r2018, 0
  store i64 zeroinitializer, ptr %t2020
  br i1 %r2019, label %L2021, label %L2023
L2021:
  store i64 16, ptr %t2024
  %r2025 = load i64, ptr %t2024
  store i64 %r2025, ptr %t2007
  store i64 0, ptr %t2020
  br label %L2023
L2023:
  %r2026 = load i64, ptr %t2007
  store i64 %r2026, ptr %t2027
  %r2028 = call i64 @rt_max_word()
  store i64 %r2028, ptr %t2029
  store i64 24, ptr %t2030
  %r2031 = load i64, ptr %t2029
  %r2032 = load i64, ptr %t2030
  %r2033 = call i64 @rt_wquotient(i64 %r2031, i64 %r2032, i64 7)
  store i64 %r2033, ptr %t2034
  %r2035 = load i64, ptr %t2027
  %r2036 = load i64, ptr %t2034
  %r2037 = icmp sgt i64 %r2035, %r2036
  %r2038 = zext i1 %r2037 to i64
  store i64 %r2038, ptr %t2039
  %r2040 = load i64, ptr %t2039
  %r2041 = icmp ne i64 %r2040, 0
  store i64 zeroinitializer, ptr %t2042
  br i1 %r2041, label %L2043, label %L2045
L2043:
  %r2046 = call i64 @rt_sv_fail()
  store i64 %r2046, ptr %t2047
  store i64 0, ptr %t2042
  br label %L2045
L2045:
  store i64 0, ptr %t2048
  %r2049 = load i64, ptr %t2048
  store i64 0, ptr %t2050
  %r2051 = load i64, ptr %t2050
  %r2052 = call i64 @rt_st(i64 %r2051)
  store i64 %r2052, ptr %t2053
  %r2054 = load i64, ptr %t2053
  %r2055 = load i64, ptr %t2007
  store i64 %r2055, ptr %t2056
  store i64 24, ptr %t2057
  %r2058 = load i64, ptr %t2056
  %r2059 = load i64, ptr %t2057
  %r2060 = call i64 @rt_wmul(i64 %r2058, i64 %r2059, i64 7)
  store i64 %r2060, ptr %t2061
  %r2062 = load i64, ptr %t2061
  %r2063 = call i64 @rt_resize(i64 %r2054,i64 %r2062)
  store i64 %r2063, ptr %t2064
  %r2065 = load i64, ptr %t2064
  %r2066 = call i64 @rt_set_st(i64 %r2049,i64 %r2065)
  store i64 %r2066, ptr %t2067
  store i64 2, ptr %t2068
  %r2069 = load i64, ptr %t2068
  %r2070 = load i64, ptr %t2007
  store i64 %r2070, ptr %t2071
  %r2072 = load i64, ptr %t2071
  %r2073 = call i64 @rt_set_st(i64 %r2069,i64 %r2072)
  store i64 %r2073, ptr %t2074
  store i64 0, ptr %t1993
  br label %L1996
L1996:
  store i64 1, ptr %t2075
  %r2076 = load i64, ptr %t2075
  %r2077 = call i64 @rt_st(i64 %r2076)
  store i64 %r2077, ptr %t2078
  %r2079 = load i64, ptr %t2078
  store i64 %r2079, ptr %t2080
  %r2081 = load i64, ptr %t2080
  store i64 %r2081, ptr %t2082
  %r2083 = load i64, ptr %t2082
  %r2084 = call i64 @rt_s_slot(i64 %r2083)
  store i64 %r2084, ptr %t2085
  %r2086 = load i64, ptr %t2085
  store i64 %r2086, ptr %t2087
  %r2088 = load i64, ptr %t2087
  store i64 %r2088, ptr %t2089
  %r2090 = load i64, ptr %t2089
  store i64 0, ptr %t2091
  %r2092 = load i64, ptr %t2091
  %r2093 = call i64 @rt_poke(i64 %r2090,i64 %r2092)
  store i64 %r2093, ptr %t2094
  %r2095 = load i64, ptr %t2087
  store i64 %r2095, ptr %t2096
  %r2097 = load i64, ptr %t2096
  store i64 1, ptr %t2098
  %r2099 = load i64, ptr %t2098
  %r2100 = call i64 @rt_at(i64 %r2097,i64 %r2099)
  store i64 %r2100, ptr %t2101
  %r2102 = load i64, ptr %t2101
  store i64 0, ptr %t2103
  %r2104 = load i64, ptr %t2103
  %r2105 = call i64 @rt_poke(i64 %r2102,i64 %r2104)
  store i64 %r2105, ptr %t2106
  %r2107 = load i64, ptr %t2087
  store i64 %r2107, ptr %t2108
  %r2109 = load i64, ptr %t2108
  store i64 2, ptr %t2110
  %r2111 = load i64, ptr %t2110
  %r2112 = call i64 @rt_at(i64 %r2109,i64 %r2111)
  store i64 %r2112, ptr %t2113
  %r2114 = load i64, ptr %t2113
  store i64 0, ptr %t2115
  %r2116 = load i64, ptr %t2115
  %r2117 = call i64 @rt_poke(i64 %r2114,i64 %r2116)
  store i64 %r2117, ptr %t2118
  store i64 1, ptr %t2119
  %r2120 = load i64, ptr %t2119
  %r2121 = load i64, ptr %t2080
  store i64 %r2121, ptr %t2122
  store i64 1, ptr %t2123
  %r2124 = load i64, ptr %t2122
  %r2125 = load i64, ptr %t2123
  %r2126 = call i64 @rt_wadd(i64 %r2124, i64 %r2125, i64 7)
  store i64 %r2126, ptr %t2127
  %r2128 = load i64, ptr %t2127
  %r2129 = call i64 @rt_set_st(i64 %r2120,i64 %r2128)
  store i64 %r2129, ptr %t2130
  %r2131 = load i64, ptr %t2080
  store i64 %r2131, ptr %t2132
  %r2133 = load i64, ptr %t2132
  ret i64 %r2133
}
define i64 @rt_str_range() {
entry:
  %t2135 = alloca i64
  %t2137 = alloca i64
  %t2139 = alloca i64
  %r2134 = call i64 @rt_m_prefix()
  store i64 %r2134, ptr %t2135
  %r2136 = call i64 @rt_m_str_range()
  store i64 %r2136, ptr %t2137
  %r2138 = call i64 @rt_die()
  store i64 %r2138, ptr %t2139
  ret i64 0
}
define i64 @rt_str_freed() {
entry:
  %t2141 = alloca i64
  %t2143 = alloca i64
  %t2145 = alloca i64
  %r2140 = call i64 @rt_m_prefix()
  store i64 %r2140, ptr %t2141
  %r2142 = call i64 @rt_m_str_freed()
  store i64 %r2142, ptr %t2143
  %r2144 = call i64 @rt_die()
  store i64 %r2144, ptr %t2145
  ret i64 0
}
define i64 @rt_sv_obj(i64 %a77) {
entry:
  %t2146 = alloca i64
  %t2148 = alloca i64
  %t2149 = alloca i64
  %t2154 = alloca i64
  %t2156 = alloca i64
  %t2162 = alloca i64
  %t2163 = alloca i64
  %t2166 = alloca i64
  %t2171 = alloca i64
  %t2180 = alloca i64
  %t2175 = alloca i64
  %t2182 = alloca i64
  %t2185 = alloca i64
  %t2187 = alloca i64
  %t2189 = alloca i64
  %t2191 = alloca i64
  %t2194 = alloca i64
  %t2197 = alloca i64
  %t2198 = alloca i64
  %t2203 = alloca i64
  %t2211 = alloca i64
  %t2206 = alloca i64
  %t2213 = alloca i64
  store i64 %a77, ptr %t2146
  %r2147 = load i64, ptr %t2146
  store i64 %r2147, ptr %t2148
  store i64 0, ptr %t2149
  %r2150 = load i64, ptr %t2148
  %r2151 = load i64, ptr %t2149
  %r2152 = icmp slt i64 %r2150, %r2151
  %r2153 = zext i1 %r2152 to i64
  store i64 %r2153, ptr %t2154
  %r2155 = load i64, ptr %t2154
  store i64 %r2155, ptr %t2156
  %r2157 = load i64, ptr %t2156
  %r2158 = icmp ne i64 %r2157, 0
  br i1 %r2158, label %L2160, label %L2159
L2159:
  %r2161 = load i64, ptr %t2146
  store i64 %r2161, ptr %t2162
  store i64 1, ptr %t2163
  %r2164 = load i64, ptr %t2163
  %r2165 = call i64 @rt_st(i64 %r2164)
  store i64 %r2165, ptr %t2166
  %r2167 = load i64, ptr %t2162
  %r2168 = load i64, ptr %t2166
  %r2169 = icmp sge i64 %r2167, %r2168
  %r2170 = zext i1 %r2169 to i64
  store i64 %r2170, ptr %t2171
  %r2172 = load i64, ptr %t2171
  store i64 %r2172, ptr %t2156
  br label %L2160
L2160:
  %r2173 = load i64, ptr %t2156
  %r2174 = icmp ne i64 %r2173, 0
  store i64 zeroinitializer, ptr %t2175
  br i1 %r2174, label %L2176, label %L2178
L2176:
  %r2179 = call i64 @rt_str_range()
  store i64 %r2179, ptr %t2180
  store i64 0, ptr %t2175
  br label %L2178
L2178:
  %r2181 = load i64, ptr %t2146
  store i64 %r2181, ptr %t2182
  %r2183 = load i64, ptr %t2182
  %r2184 = call i64 @rt_s_slot(i64 %r2183)
  store i64 %r2184, ptr %t2185
  %r2186 = load i64, ptr %t2185
  store i64 %r2186, ptr %t2187
  %r2188 = load i64, ptr %t2187
  store i64 %r2188, ptr %t2189
  %r2190 = load i64, ptr %t2189
  store i64 1, ptr %t2191
  %r2192 = load i64, ptr %t2191
  %r2193 = call i64 @rt_at(i64 %r2190,i64 %r2192)
  store i64 %r2193, ptr %t2194
  %r2195 = load i64, ptr %t2194
  %r2196 = call i64 @rt_peek(i64 %r2195)
  store i64 %r2196, ptr %t2197
  store i64 -1, ptr %t2198
  %r2199 = load i64, ptr %t2197
  %r2200 = load i64, ptr %t2198
  %r2201 = icmp eq i64 %r2199, %r2200
  %r2202 = zext i1 %r2201 to i64
  store i64 %r2202, ptr %t2203
  %r2204 = load i64, ptr %t2203
  %r2205 = icmp ne i64 %r2204, 0
  store i64 zeroinitializer, ptr %t2206
  br i1 %r2205, label %L2207, label %L2209
L2207:
  %r2210 = call i64 @rt_str_freed()
  store i64 %r2210, ptr %t2211
  store i64 0, ptr %t2206
  br label %L2209
L2209:
  %r2212 = load i64, ptr %t2187
  store i64 %r2212, ptr %t2213
  %r2214 = load i64, ptr %t2213
  ret i64 %r2214
}
define i64 @rt_s_reserve(i64 %a78,i64 %a79) {
entry:
  %t2215 = alloca i64
  %t2216 = alloca i64
  %t2218 = alloca i64
  %t2220 = alloca i64
  %t2222 = alloca i64
  %t2225 = alloca i64
  %t2228 = alloca i64
  %t2233 = alloca i64
  %t2241 = alloca i64
  %t2243 = alloca i64
  %t2246 = alloca i64
  %t2249 = alloca i64
  %t2252 = alloca i64
  %t2254 = alloca i64
  %t2257 = alloca i64
  %t2259 = alloca i64
  %t2261 = alloca i64
  %t2263 = alloca i64
  %t2266 = alloca i64
  %t2269 = alloca i64
  %t2271 = alloca i64
  %t2274 = alloca i64
  %t2277 = alloca i64
  %t2280 = alloca i64
  %t2283 = alloca i64
  %t2286 = alloca i64
  %t2288 = alloca i64
  %t2290 = alloca i64
  %t2293 = alloca i64
  %t2296 = alloca i64
  %t2299 = alloca i64
  %t2236 = alloca i64
  store i64 %a78, ptr %t2215
  store i64 %a79, ptr %t2216
  %r2217 = load i64, ptr %t2216
  store i64 %r2217, ptr %t2218
  %r2219 = load i64, ptr %t2215
  store i64 %r2219, ptr %t2220
  %r2221 = load i64, ptr %t2220
  store i64 1, ptr %t2222
  %r2223 = load i64, ptr %t2222
  %r2224 = call i64 @rt_at(i64 %r2221,i64 %r2223)
  store i64 %r2224, ptr %t2225
  %r2226 = load i64, ptr %t2225
  %r2227 = call i64 @rt_peek(i64 %r2226)
  store i64 %r2227, ptr %t2228
  %r2229 = load i64, ptr %t2218
  %r2230 = load i64, ptr %t2228
  %r2231 = icmp sgt i64 %r2229, %r2230
  %r2232 = zext i1 %r2231 to i64
  store i64 %r2232, ptr %t2233
  %r2234 = load i64, ptr %t2233
  %r2235 = icmp ne i64 %r2234, 0
  store i64 zeroinitializer, ptr %t2236
  br i1 %r2235, label %L2237, label %L2239
L2237:
  %r2240 = load i64, ptr %t2215
  store i64 %r2240, ptr %t2241
  %r2242 = load i64, ptr %t2241
  store i64 1, ptr %t2243
  %r2244 = load i64, ptr %t2243
  %r2245 = call i64 @rt_at(i64 %r2242,i64 %r2244)
  store i64 %r2245, ptr %t2246
  %r2247 = load i64, ptr %t2246
  %r2248 = call i64 @rt_peek(i64 %r2247)
  store i64 %r2248, ptr %t2249
  %r2250 = load i64, ptr %t2249
  %r2251 = load i64, ptr %t2216
  store i64 %r2251, ptr %t2252
  %r2253 = load i64, ptr %t2252
  store i64 16, ptr %t2254
  %r2255 = load i64, ptr %t2254
  %r2256 = call i64 @rt_grown_cap(i64 %r2250,i64 %r2253,i64 %r2255)
  store i64 %r2256, ptr %t2257
  %r2258 = load i64, ptr %t2257
  store i64 %r2258, ptr %t2259
  %r2260 = load i64, ptr %t2215
  store i64 %r2260, ptr %t2261
  %r2262 = load i64, ptr %t2261
  store i64 2, ptr %t2263
  %r2264 = load i64, ptr %t2263
  %r2265 = call i64 @rt_at(i64 %r2262,i64 %r2264)
  store i64 %r2265, ptr %t2266
  %r2267 = load i64, ptr %t2266
  %r2268 = load i64, ptr %t2215
  store i64 %r2268, ptr %t2269
  %r2270 = load i64, ptr %t2269
  store i64 2, ptr %t2271
  %r2272 = load i64, ptr %t2271
  %r2273 = call i64 @rt_at(i64 %r2270,i64 %r2272)
  store i64 %r2273, ptr %t2274
  %r2275 = load i64, ptr %t2274
  %r2276 = call i64 @rt_peek(i64 %r2275)
  store i64 %r2276, ptr %t2277
  %r2278 = load i64, ptr %t2277
  %r2279 = load i64, ptr %t2259
  store i64 %r2279, ptr %t2280
  %r2281 = load i64, ptr %t2280
  %r2282 = call i64 @rt_resize(i64 %r2278,i64 %r2281)
  store i64 %r2282, ptr %t2283
  %r2284 = load i64, ptr %t2283
  %r2285 = call i64 @rt_poke(i64 %r2267,i64 %r2284)
  store i64 %r2285, ptr %t2286
  %r2287 = load i64, ptr %t2215
  store i64 %r2287, ptr %t2288
  %r2289 = load i64, ptr %t2288
  store i64 1, ptr %t2290
  %r2291 = load i64, ptr %t2290
  %r2292 = call i64 @rt_at(i64 %r2289,i64 %r2291)
  store i64 %r2292, ptr %t2293
  %r2294 = load i64, ptr %t2293
  %r2295 = load i64, ptr %t2259
  store i64 %r2295, ptr %t2296
  %r2297 = load i64, ptr %t2296
  %r2298 = call i64 @rt_poke(i64 %r2294,i64 %r2297)
  store i64 %r2298, ptr %t2299
  store i64 0, ptr %t2236
  br label %L2239
L2239:
  %r2300 = load i64, ptr %t2236
  ret i64 %r2300
}
define i64 @rt_str_free(i64 %a80) {
entry:
  %t2301 = alloca i64
  %t2303 = alloca i64
  %t2304 = alloca i64
  %t2309 = alloca i64
  %t2316 = alloca i64
  %t2312 = alloca i64
  %t2320 = alloca i64
  %t2323 = alloca i64
  %t2325 = alloca i64
  %t2327 = alloca i64
  %t2329 = alloca i64
  %t2332 = alloca i64
  %t2335 = alloca i64
  %t2339 = alloca i64
  %t2341 = alloca i64
  %t2344 = alloca i64
  %t2346 = alloca i64
  %t2349 = alloca i64
  %t2351 = alloca i64
  %t2353 = alloca i64
  %t2356 = alloca i64
  %t2358 = alloca i64
  %t2361 = alloca i64
  %t2363 = alloca i64
  %t2365 = alloca i64
  %t2368 = alloca i64
  %t2369 = alloca i64
  %t2373 = alloca i64
  %t2376 = alloca i64
  %t2377 = alloca i64
  %t2380 = alloca i64
  %t2381 = alloca i64
  %t2385 = alloca i64
  %t2388 = alloca i64
  %t2389 = alloca i64
  %t2391 = alloca i64
  %t2394 = alloca i64
  %t2395 = alloca i64
  %t2399 = alloca i64
  %t2402 = alloca i64
  %t2403 = alloca i64
  store i64 %a80, ptr %t2301
  %r2302 = load i64, ptr %t2301
  store i64 %r2302, ptr %t2303
  store i64 -1, ptr %t2304
  %r2305 = load i64, ptr %t2303
  %r2306 = load i64, ptr %t2304
  %r2307 = icmp eq i64 %r2305, %r2306
  %r2308 = zext i1 %r2307 to i64
  store i64 %r2308, ptr %t2309
  %r2310 = load i64, ptr %t2309
  %r2311 = icmp ne i64 %r2310, 0
  store i64 zeroinitializer, ptr %t2312
  br i1 %r2311, label %L2313, label %L2315
L2313:
  store i64 0, ptr %t2316
  %r2317 = load i64, ptr %t2316
  ret i64 %r2317
L2318:
  store i64 0, ptr %t2312
  br label %L2315
L2315:
  %r2319 = load i64, ptr %t2301
  store i64 %r2319, ptr %t2320
  %r2321 = load i64, ptr %t2320
  %r2322 = call i64 @rt_sv_obj(i64 %r2321)
  store i64 %r2322, ptr %t2323
  %r2324 = load i64, ptr %t2323
  store i64 %r2324, ptr %t2325
  %r2326 = load i64, ptr %t2325
  store i64 %r2326, ptr %t2327
  %r2328 = load i64, ptr %t2327
  store i64 2, ptr %t2329
  %r2330 = load i64, ptr %t2329
  %r2331 = call i64 @rt_at(i64 %r2328,i64 %r2330)
  store i64 %r2331, ptr %t2332
  %r2333 = load i64, ptr %t2332
  %r2334 = call i64 @rt_peek(i64 %r2333)
  store i64 %r2334, ptr %t2335
  %r2336 = load i64, ptr %t2335
  %r2337 = load i64, ptr %t2335
  call void @free(i64 %r2337)
  %r2338 = load i64, ptr %t2325
  store i64 %r2338, ptr %t2339
  %r2340 = load i64, ptr %t2339
  store i64 2, ptr %t2341
  %r2342 = load i64, ptr %t2341
  %r2343 = call i64 @rt_at(i64 %r2340,i64 %r2342)
  store i64 %r2343, ptr %t2344
  %r2345 = load i64, ptr %t2344
  store i64 0, ptr %t2346
  %r2347 = load i64, ptr %t2346
  %r2348 = call i64 @rt_poke(i64 %r2345,i64 %r2347)
  store i64 %r2348, ptr %t2349
  %r2350 = load i64, ptr %t2325
  store i64 %r2350, ptr %t2351
  %r2352 = load i64, ptr %t2351
  store i64 1, ptr %t2353
  %r2354 = load i64, ptr %t2353
  %r2355 = call i64 @rt_at(i64 %r2352,i64 %r2354)
  store i64 %r2355, ptr %t2356
  %r2357 = load i64, ptr %t2356
  store i64 -1, ptr %t2358
  %r2359 = load i64, ptr %t2358
  %r2360 = call i64 @rt_poke(i64 %r2357,i64 %r2359)
  store i64 %r2360, ptr %t2361
  %r2362 = load i64, ptr %t2325
  store i64 %r2362, ptr %t2363
  %r2364 = load i64, ptr %t2363
  store i64 3, ptr %t2365
  %r2366 = load i64, ptr %t2365
  %r2367 = call i64 @rt_st(i64 %r2366)
  store i64 %r2367, ptr %t2368
  store i64 1, ptr %t2369
  %r2370 = load i64, ptr %t2368
  %r2371 = load i64, ptr %t2369
  %r2372 = call i64 @rt_wsub(i64 %r2370, i64 %r2371, i64 7)
  store i64 %r2372, ptr %t2373
  %r2374 = load i64, ptr %t2373
  %r2375 = call i64 @rt_poke(i64 %r2364,i64 %r2374)
  store i64 %r2375, ptr %t2376
  store i64 3, ptr %t2377
  %r2378 = load i64, ptr %t2377
  %r2379 = load i64, ptr %t2301
  store i64 %r2379, ptr %t2380
  store i64 1, ptr %t2381
  %r2382 = load i64, ptr %t2380
  %r2383 = load i64, ptr %t2381
  %r2384 = call i64 @rt_wadd(i64 %r2382, i64 %r2383, i64 7)
  store i64 %r2384, ptr %t2385
  %r2386 = load i64, ptr %t2385
  %r2387 = call i64 @rt_set_st(i64 %r2378,i64 %r2386)
  store i64 %r2387, ptr %t2388
  store i64 4, ptr %t2389
  %r2390 = load i64, ptr %t2389
  store i64 4, ptr %t2391
  %r2392 = load i64, ptr %t2391
  %r2393 = call i64 @rt_st(i64 %r2392)
  store i64 %r2393, ptr %t2394
  store i64 1, ptr %t2395
  %r2396 = load i64, ptr %t2394
  %r2397 = load i64, ptr %t2395
  %r2398 = call i64 @rt_wsub(i64 %r2396, i64 %r2397, i64 7)
  store i64 %r2398, ptr %t2399
  %r2400 = load i64, ptr %t2399
  %r2401 = call i64 @rt_set_st(i64 %r2390,i64 %r2400)
  store i64 %r2401, ptr %t2402
  store i64 0, ptr %t2403
  %r2404 = load i64, ptr %t2403
  ret i64 %r2404
}
define i64 @rt_str_new() {
entry:
  %t2406 = alloca i64
  %r2405 = call i64 @rt_sv_handle()
  store i64 %r2405, ptr %t2406
  %r2407 = load i64, ptr %t2406
  ret i64 %r2407
}
define i64 @rt_str_copy(i64 %a81) {
entry:
  %t2408 = alloca i64
  %t2410 = alloca i64
  %t2413 = alloca i64
  %t2416 = alloca i64
  %t2418 = alloca i64
  %t2420 = alloca i64
  %t2422 = alloca i64
  %t2424 = alloca i64
  %t2425 = alloca i64
  %t2430 = alloca i64
  %t2438 = alloca i64
  %t2441 = alloca i64
  %t2443 = alloca i64
  %t2445 = alloca i64
  %t2448 = alloca i64
  %t2451 = alloca i64
  %t2453 = alloca i64
  %t2455 = alloca i64
  %t2458 = alloca i64
  %t2461 = alloca i64
  %t2464 = alloca i64
  %t2467 = alloca i64
  %t2469 = alloca i64
  %t2472 = alloca i64
  %t2475 = alloca i64
  %t2478 = alloca i64
  %t2484 = alloca i64
  %t2486 = alloca i64
  %t2489 = alloca i64
  %t2492 = alloca i64
  %t2433 = alloca i64
  %t2494 = alloca i64
  store i64 %a81, ptr %t2408
  %r2409 = load i64, ptr %t2408
  store i64 %r2409, ptr %t2410
  %r2411 = load i64, ptr %t2410
  %r2412 = call i64 @rt_sv_obj(i64 %r2411)
  store i64 %r2412, ptr %t2413
  %r2414 = load i64, ptr %t2413
  %r2415 = call i64 @rt_peek(i64 %r2414)
  store i64 %r2415, ptr %t2416
  %r2417 = load i64, ptr %t2416
  store i64 %r2417, ptr %t2418
  %r2419 = call i64 @rt_sv_handle()
  store i64 %r2419, ptr %t2420
  %r2421 = load i64, ptr %t2420
  store i64 %r2421, ptr %t2422
  %r2423 = load i64, ptr %t2418
  store i64 %r2423, ptr %t2424
  store i64 0, ptr %t2425
  %r2426 = load i64, ptr %t2424
  %r2427 = load i64, ptr %t2425
  %r2428 = icmp sgt i64 %r2426, %r2427
  %r2429 = zext i1 %r2428 to i64
  store i64 %r2429, ptr %t2430
  %r2431 = load i64, ptr %t2430
  %r2432 = icmp ne i64 %r2431, 0
  store i64 zeroinitializer, ptr %t2433
  br i1 %r2432, label %L2434, label %L2436
L2434:
  %r2437 = load i64, ptr %t2422
  store i64 %r2437, ptr %t2438
  %r2439 = load i64, ptr %t2438
  %r2440 = call i64 @rt_sv_obj(i64 %r2439)
  store i64 %r2440, ptr %t2441
  %r2442 = load i64, ptr %t2441
  store i64 %r2442, ptr %t2443
  %r2444 = load i64, ptr %t2443
  store i64 %r2444, ptr %t2445
  %r2446 = load i64, ptr %t2445
  %r2447 = load i64, ptr %t2418
  store i64 %r2447, ptr %t2448
  %r2449 = load i64, ptr %t2448
  %r2450 = call i64 @rt_s_reserve(i64 %r2446,i64 %r2449)
  store i64 %r2450, ptr %t2451
  %r2452 = load i64, ptr %t2443
  store i64 %r2452, ptr %t2453
  %r2454 = load i64, ptr %t2453
  store i64 2, ptr %t2455
  %r2456 = load i64, ptr %t2455
  %r2457 = call i64 @rt_at(i64 %r2454,i64 %r2456)
  store i64 %r2457, ptr %t2458
  %r2459 = load i64, ptr %t2458
  %r2460 = call i64 @rt_peek(i64 %r2459)
  store i64 %r2460, ptr %t2461
  %r2462 = load i64, ptr %t2461
  %r2463 = load i64, ptr %t2408
  store i64 %r2463, ptr %t2464
  %r2465 = load i64, ptr %t2464
  %r2466 = call i64 @rt_sv_obj(i64 %r2465)
  store i64 %r2466, ptr %t2467
  %r2468 = load i64, ptr %t2467
  store i64 2, ptr %t2469
  %r2470 = load i64, ptr %t2469
  %r2471 = call i64 @rt_at(i64 %r2468,i64 %r2470)
  store i64 %r2471, ptr %t2472
  %r2473 = load i64, ptr %t2472
  %r2474 = call i64 @rt_peek(i64 %r2473)
  store i64 %r2474, ptr %t2475
  %r2476 = load i64, ptr %t2475
  %r2477 = load i64, ptr %t2418
  store i64 %r2477, ptr %t2478
  %r2479 = load i64, ptr %t2478
  %r2480 = load i64, ptr %t2461
  %r2481 = load i64, ptr %t2475
  %r2482 = load i64, ptr %t2478
  %r2483 = call i64 @memcpy(i64 %r2480, i64 %r2481, i64 %r2482)
  store i64 %r2483, ptr %t2484
  %r2485 = load i64, ptr %t2443
  store i64 %r2485, ptr %t2486
  %r2487 = load i64, ptr %t2486
  %r2488 = load i64, ptr %t2418
  store i64 %r2488, ptr %t2489
  %r2490 = load i64, ptr %t2489
  %r2491 = call i64 @rt_poke(i64 %r2487,i64 %r2490)
  store i64 %r2491, ptr %t2492
  store i64 0, ptr %t2433
  br label %L2436
L2436:
  %r2493 = load i64, ptr %t2422
  store i64 %r2493, ptr %t2494
  %r2495 = load i64, ptr %t2494
  ret i64 %r2495
}
define i64 @rt_str_push_byte(i64 %a82,i64 %a83) {
entry:
  %t2496 = alloca i64
  %t2497 = alloca i64
  %t2499 = alloca i64
  %t2502 = alloca i64
  %t2504 = alloca i64
  %t2506 = alloca i64
  %t2509 = alloca i64
  %t2511 = alloca i64
  %t2513 = alloca i64
  %t2516 = alloca i64
  %t2517 = alloca i64
  %t2521 = alloca i64
  %t2524 = alloca i64
  %t2526 = alloca i64
  %t2528 = alloca i64
  %t2531 = alloca i64
  %t2534 = alloca i64
  %t2536 = alloca i64
  %t2540 = alloca i64
  %t2543 = alloca i64
  %t2546 = alloca i64
  %t2548 = alloca i64
  %t2551 = alloca i64
  %t2552 = alloca i64
  %t2556 = alloca i64
  %t2559 = alloca i64
  %t2560 = alloca i64
  store i64 %a82, ptr %t2496
  store i64 %a83, ptr %t2497
  %r2498 = load i64, ptr %t2496
  store i64 %r2498, ptr %t2499
  %r2500 = load i64, ptr %t2499
  %r2501 = call i64 @rt_sv_obj(i64 %r2500)
  store i64 %r2501, ptr %t2502
  %r2503 = load i64, ptr %t2502
  store i64 %r2503, ptr %t2504
  %r2505 = load i64, ptr %t2504
  store i64 %r2505, ptr %t2506
  %r2507 = load i64, ptr %t2506
  %r2508 = call i64 @rt_peek(i64 %r2507)
  store i64 %r2508, ptr %t2509
  %r2510 = load i64, ptr %t2509
  store i64 %r2510, ptr %t2511
  %r2512 = load i64, ptr %t2504
  store i64 %r2512, ptr %t2513
  %r2514 = load i64, ptr %t2513
  %r2515 = load i64, ptr %t2511
  store i64 %r2515, ptr %t2516
  store i64 1, ptr %t2517
  %r2518 = load i64, ptr %t2516
  %r2519 = load i64, ptr %t2517
  %r2520 = call i64 @rt_wadd(i64 %r2518, i64 %r2519, i64 7)
  store i64 %r2520, ptr %t2521
  %r2522 = load i64, ptr %t2521
  %r2523 = call i64 @rt_s_reserve(i64 %r2514,i64 %r2522)
  store i64 %r2523, ptr %t2524
  %r2525 = load i64, ptr %t2504
  store i64 %r2525, ptr %t2526
  %r2527 = load i64, ptr %t2526
  store i64 2, ptr %t2528
  %r2529 = load i64, ptr %t2528
  %r2530 = call i64 @rt_at(i64 %r2527,i64 %r2529)
  store i64 %r2530, ptr %t2531
  %r2532 = load i64, ptr %t2531
  %r2533 = call i64 @rt_peek(i64 %r2532)
  store i64 %r2533, ptr %t2534
  %r2535 = load i64, ptr %t2511
  store i64 %r2535, ptr %t2536
  %r2537 = load i64, ptr %t2534
  %r2538 = load i64, ptr %t2536
  %r2539 = call i64 @rt_wadd(i64 %r2537, i64 %r2538, i64 7)
  store i64 %r2539, ptr %t2540
  %r2541 = load i64, ptr %t2540
  %r2542 = load i64, ptr %t2497
  store i64 %r2542, ptr %t2543
  %r2544 = load i64, ptr %t2543
  %r2545 = call i64 @rt_poke8(i64 %r2541,i64 %r2544)
  store i64 %r2545, ptr %t2546
  %r2547 = load i64, ptr %t2504
  store i64 %r2547, ptr %t2548
  %r2549 = load i64, ptr %t2548
  %r2550 = load i64, ptr %t2511
  store i64 %r2550, ptr %t2551
  store i64 1, ptr %t2552
  %r2553 = load i64, ptr %t2551
  %r2554 = load i64, ptr %t2552
  %r2555 = call i64 @rt_wadd(i64 %r2553, i64 %r2554, i64 7)
  store i64 %r2555, ptr %t2556
  %r2557 = load i64, ptr %t2556
  %r2558 = call i64 @rt_poke(i64 %r2549,i64 %r2557)
  store i64 %r2558, ptr %t2559
  store i64 0, ptr %t2560
  %r2561 = load i64, ptr %t2560
  ret i64 %r2561
}
define i64 @rt_str_push_char(i64 %a84,i64 %a85) {
entry:
  %t2562 = alloca i64
  %t2563 = alloca i64
  %t2565 = alloca i64
  %t2566 = alloca i64
  %t2571 = alloca i64
  %t2579 = alloca i64
  %t2582 = alloca i64
  %t2585 = alloca i64
  %t2587 = alloca i64
  %t2588 = alloca i64
  %t2593 = alloca i64
  %t2601 = alloca i64
  %t2603 = alloca i64
  %t2605 = alloca i64
  %t2606 = alloca i64
  %t2610 = alloca i64
  %t2614 = alloca i64
  %t2617 = alloca i64
  %t2619 = alloca i64
  %t2621 = alloca i64
  %t2623 = alloca i64
  %t2624 = alloca i64
  %t2628 = alloca i64
  %t2632 = alloca i64
  %t2635 = alloca i64
  %t2637 = alloca i64
  %t2638 = alloca i64
  %t2643 = alloca i64
  %t2651 = alloca i64
  %t2653 = alloca i64
  %t2655 = alloca i64
  %t2656 = alloca i64
  %t2660 = alloca i64
  %t2664 = alloca i64
  %t2667 = alloca i64
  %t2669 = alloca i64
  %t2671 = alloca i64
  %t2673 = alloca i64
  %t2674 = alloca i64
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
  %t2705 = alloca i64
  %t2708 = alloca i64
  %t2710 = alloca i64
  %t2712 = alloca i64
  %t2714 = alloca i64
  %t2715 = alloca i64
  %t2719 = alloca i64
  %t2723 = alloca i64
  %t2726 = alloca i64
  %t2728 = alloca i64
  %t2730 = alloca i64
  %t2732 = alloca i64
  %t2733 = alloca i64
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
  %t2787 = alloca i64
  %t2790 = alloca i64
  %t2646 = alloca i64
  %t2596 = alloca i64
  %t2574 = alloca i64
  %t2793 = alloca i64
  store i64 %a84, ptr %t2562
  store i64 %a85, ptr %t2563
  %r2564 = load i64, ptr %t2563
  store i64 %r2564, ptr %t2565
  store i64 128, ptr %t2566
  %r2567 = load i64, ptr %t2565
  %r2568 = load i64, ptr %t2566
  %r2569 = icmp slt i64 %r2567, %r2568
  %r2570 = zext i1 %r2569 to i64
  store i64 %r2570, ptr %t2571
  %r2572 = load i64, ptr %t2571
  %r2573 = icmp ne i64 %r2572, 0
  store i64 zeroinitializer, ptr %t2574
  br i1 %r2573, label %L2575, label %L2576
L2575:
  %r2578 = load i64, ptr %t2562
  store i64 %r2578, ptr %t2579
  %r2580 = load i64, ptr %t2579
  %r2581 = load i64, ptr %t2563
  store i64 %r2581, ptr %t2582
  %r2583 = load i64, ptr %t2582
  %r2584 = call i64 @rt_str_push_byte(i64 %r2580,i64 %r2583)
  store i64 %r2584, ptr %t2585
  store i64 0, ptr %t2574
  br label %L2577
L2576:
  %r2586 = load i64, ptr %t2563
  store i64 %r2586, ptr %t2587
  store i64 2048, ptr %t2588
  %r2589 = load i64, ptr %t2587
  %r2590 = load i64, ptr %t2588
  %r2591 = icmp slt i64 %r2589, %r2590
  %r2592 = zext i1 %r2591 to i64
  store i64 %r2592, ptr %t2593
  %r2594 = load i64, ptr %t2593
  %r2595 = icmp ne i64 %r2594, 0
  store i64 zeroinitializer, ptr %t2596
  br i1 %r2595, label %L2597, label %L2598
L2597:
  %r2600 = load i64, ptr %t2562
  store i64 %r2600, ptr %t2601
  %r2602 = load i64, ptr %t2601
  store i64 192, ptr %t2603
  %r2604 = load i64, ptr %t2563
  store i64 %r2604, ptr %t2605
  store i64 64, ptr %t2606
  %r2607 = load i64, ptr %t2605
  %r2608 = load i64, ptr %t2606
  %r2609 = call i64 @rt_wquotient(i64 %r2607, i64 %r2608, i64 7)
  store i64 %r2609, ptr %t2610
  %r2611 = load i64, ptr %t2603
  %r2612 = load i64, ptr %t2610
  %r2613 = call i64 @rt_wadd(i64 %r2611, i64 %r2612, i64 7)
  store i64 %r2613, ptr %t2614
  %r2615 = load i64, ptr %t2614
  %r2616 = call i64 @rt_str_push_byte(i64 %r2602,i64 %r2615)
  store i64 %r2616, ptr %t2617
  %r2618 = load i64, ptr %t2562
  store i64 %r2618, ptr %t2619
  %r2620 = load i64, ptr %t2619
  store i64 128, ptr %t2621
  %r2622 = load i64, ptr %t2563
  store i64 %r2622, ptr %t2623
  store i64 64, ptr %t2624
  %r2625 = load i64, ptr %t2623
  %r2626 = load i64, ptr %t2624
  %r2627 = call i64 @rt_wremainder(i64 %r2625, i64 %r2626, i64 7)
  store i64 %r2627, ptr %t2628
  %r2629 = load i64, ptr %t2621
  %r2630 = load i64, ptr %t2628
  %r2631 = call i64 @rt_wadd(i64 %r2629, i64 %r2630, i64 7)
  store i64 %r2631, ptr %t2632
  %r2633 = load i64, ptr %t2632
  %r2634 = call i64 @rt_str_push_byte(i64 %r2620,i64 %r2633)
  store i64 %r2634, ptr %t2635
  store i64 0, ptr %t2596
  br label %L2599
L2598:
  %r2636 = load i64, ptr %t2563
  store i64 %r2636, ptr %t2637
  store i64 65536, ptr %t2638
  %r2639 = load i64, ptr %t2637
  %r2640 = load i64, ptr %t2638
  %r2641 = icmp slt i64 %r2639, %r2640
  %r2642 = zext i1 %r2641 to i64
  store i64 %r2642, ptr %t2643
  %r2644 = load i64, ptr %t2643
  %r2645 = icmp ne i64 %r2644, 0
  store i64 zeroinitializer, ptr %t2646
  br i1 %r2645, label %L2647, label %L2648
L2647:
  %r2650 = load i64, ptr %t2562
  store i64 %r2650, ptr %t2651
  %r2652 = load i64, ptr %t2651
  store i64 224, ptr %t2653
  %r2654 = load i64, ptr %t2563
  store i64 %r2654, ptr %t2655
  store i64 4096, ptr %t2656
  %r2657 = load i64, ptr %t2655
  %r2658 = load i64, ptr %t2656
  %r2659 = call i64 @rt_wquotient(i64 %r2657, i64 %r2658, i64 7)
  store i64 %r2659, ptr %t2660
  %r2661 = load i64, ptr %t2653
  %r2662 = load i64, ptr %t2660
  %r2663 = call i64 @rt_wadd(i64 %r2661, i64 %r2662, i64 7)
  store i64 %r2663, ptr %t2664
  %r2665 = load i64, ptr %t2664
  %r2666 = call i64 @rt_str_push_byte(i64 %r2652,i64 %r2665)
  store i64 %r2666, ptr %t2667
  %r2668 = load i64, ptr %t2562
  store i64 %r2668, ptr %t2669
  %r2670 = load i64, ptr %t2669
  store i64 128, ptr %t2671
  %r2672 = load i64, ptr %t2563
  store i64 %r2672, ptr %t2673
  store i64 64, ptr %t2674
  %r2675 = load i64, ptr %t2673
  %r2676 = load i64, ptr %t2674
  %r2677 = call i64 @rt_wquotient(i64 %r2675, i64 %r2676, i64 7)
  store i64 %r2677, ptr %t2678
  store i64 64, ptr %t2679
  %r2680 = load i64, ptr %t2678
  %r2681 = load i64, ptr %t2679
  %r2682 = call i64 @rt_wremainder(i64 %r2680, i64 %r2681, i64 7)
  store i64 %r2682, ptr %t2683
  %r2684 = load i64, ptr %t2671
  %r2685 = load i64, ptr %t2683
  %r2686 = call i64 @rt_wadd(i64 %r2684, i64 %r2685, i64 7)
  store i64 %r2686, ptr %t2687
  %r2688 = load i64, ptr %t2687
  %r2689 = call i64 @rt_str_push_byte(i64 %r2670,i64 %r2688)
  store i64 %r2689, ptr %t2690
  %r2691 = load i64, ptr %t2562
  store i64 %r2691, ptr %t2692
  %r2693 = load i64, ptr %t2692
  store i64 128, ptr %t2694
  %r2695 = load i64, ptr %t2563
  store i64 %r2695, ptr %t2696
  store i64 64, ptr %t2697
  %r2698 = load i64, ptr %t2696
  %r2699 = load i64, ptr %t2697
  %r2700 = call i64 @rt_wremainder(i64 %r2698, i64 %r2699, i64 7)
  store i64 %r2700, ptr %t2701
  %r2702 = load i64, ptr %t2694
  %r2703 = load i64, ptr %t2701
  %r2704 = call i64 @rt_wadd(i64 %r2702, i64 %r2703, i64 7)
  store i64 %r2704, ptr %t2705
  %r2706 = load i64, ptr %t2705
  %r2707 = call i64 @rt_str_push_byte(i64 %r2693,i64 %r2706)
  store i64 %r2707, ptr %t2708
  store i64 0, ptr %t2646
  br label %L2649
L2648:
  %r2709 = load i64, ptr %t2562
  store i64 %r2709, ptr %t2710
  %r2711 = load i64, ptr %t2710
  store i64 240, ptr %t2712
  %r2713 = load i64, ptr %t2563
  store i64 %r2713, ptr %t2714
  store i64 262144, ptr %t2715
  %r2716 = load i64, ptr %t2714
  %r2717 = load i64, ptr %t2715
  %r2718 = call i64 @rt_wquotient(i64 %r2716, i64 %r2717, i64 7)
  store i64 %r2718, ptr %t2719
  %r2720 = load i64, ptr %t2712
  %r2721 = load i64, ptr %t2719
  %r2722 = call i64 @rt_wadd(i64 %r2720, i64 %r2721, i64 7)
  store i64 %r2722, ptr %t2723
  %r2724 = load i64, ptr %t2723
  %r2725 = call i64 @rt_str_push_byte(i64 %r2711,i64 %r2724)
  store i64 %r2725, ptr %t2726
  %r2727 = load i64, ptr %t2562
  store i64 %r2727, ptr %t2728
  %r2729 = load i64, ptr %t2728
  store i64 128, ptr %t2730
  %r2731 = load i64, ptr %t2563
  store i64 %r2731, ptr %t2732
  store i64 4096, ptr %t2733
  %r2734 = load i64, ptr %t2732
  %r2735 = load i64, ptr %t2733
  %r2736 = call i64 @rt_wquotient(i64 %r2734, i64 %r2735, i64 7)
  store i64 %r2736, ptr %t2737
  store i64 64, ptr %t2738
  %r2739 = load i64, ptr %t2737
  %r2740 = load i64, ptr %t2738
  %r2741 = call i64 @rt_wremainder(i64 %r2739, i64 %r2740, i64 7)
  store i64 %r2741, ptr %t2742
  %r2743 = load i64, ptr %t2730
  %r2744 = load i64, ptr %t2742
  %r2745 = call i64 @rt_wadd(i64 %r2743, i64 %r2744, i64 7)
  store i64 %r2745, ptr %t2746
  %r2747 = load i64, ptr %t2746
  %r2748 = call i64 @rt_str_push_byte(i64 %r2729,i64 %r2747)
  store i64 %r2748, ptr %t2749
  %r2750 = load i64, ptr %t2562
  store i64 %r2750, ptr %t2751
  %r2752 = load i64, ptr %t2751
  store i64 128, ptr %t2753
  %r2754 = load i64, ptr %t2563
  store i64 %r2754, ptr %t2755
  store i64 64, ptr %t2756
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
  %r2773 = load i64, ptr %t2562
  store i64 %r2773, ptr %t2774
  %r2775 = load i64, ptr %t2774
  store i64 128, ptr %t2776
  %r2777 = load i64, ptr %t2563
  store i64 %r2777, ptr %t2778
  store i64 64, ptr %t2779
  %r2780 = load i64, ptr %t2778
  %r2781 = load i64, ptr %t2779
  %r2782 = call i64 @rt_wremainder(i64 %r2780, i64 %r2781, i64 7)
  store i64 %r2782, ptr %t2783
  %r2784 = load i64, ptr %t2776
  %r2785 = load i64, ptr %t2783
  %r2786 = call i64 @rt_wadd(i64 %r2784, i64 %r2785, i64 7)
  store i64 %r2786, ptr %t2787
  %r2788 = load i64, ptr %t2787
  %r2789 = call i64 @rt_str_push_byte(i64 %r2775,i64 %r2788)
  store i64 %r2789, ptr %t2790
  store i64 0, ptr %t2646
  br label %L2649
L2649:
  %r2791 = load i64, ptr %t2646
  store i64 %r2791, ptr %t2596
  br label %L2599
L2599:
  %r2792 = load i64, ptr %t2596
  store i64 %r2792, ptr %t2574
  br label %L2577
L2577:
  store i64 0, ptr %t2793
  %r2794 = load i64, ptr %t2793
  ret i64 %r2794
}
define i64 @rt_str_len(i64 %a86) {
entry:
  %t2795 = alloca i64
  %t2797 = alloca i64
  %t2800 = alloca i64
  %t2803 = alloca i64
  store i64 %a86, ptr %t2795
  %r2796 = load i64, ptr %t2795
  store i64 %r2796, ptr %t2797
  %r2798 = load i64, ptr %t2797
  %r2799 = call i64 @rt_sv_obj(i64 %r2798)
  store i64 %r2799, ptr %t2800
  %r2801 = load i64, ptr %t2800
  %r2802 = call i64 @rt_peek(i64 %r2801)
  store i64 %r2802, ptr %t2803
  %r2804 = load i64, ptr %t2803
  ret i64 %r2804
}
define i64 @rt_str_cstr(i64 %a87) {
entry:
  %t2805 = alloca i64
  %t2807 = alloca i64
  %t2810 = alloca i64
  %t2812 = alloca i64
  %t2814 = alloca i64
  %t2817 = alloca i64
  %t2820 = alloca i64
  %t2821 = alloca i64
  %t2825 = alloca i64
  %t2828 = alloca i64
  %t2830 = alloca i64
  %t2832 = alloca i64
  %t2835 = alloca i64
  %t2838 = alloca i64
  %t2840 = alloca i64
  %t2843 = alloca i64
  %t2847 = alloca i64
  %t2849 = alloca i64
  %t2852 = alloca i64
  %t2854 = alloca i64
  %t2856 = alloca i64
  %t2859 = alloca i64
  %t2862 = alloca i64
  store i64 %a87, ptr %t2805
  %r2806 = load i64, ptr %t2805
  store i64 %r2806, ptr %t2807
  %r2808 = load i64, ptr %t2807
  %r2809 = call i64 @rt_sv_obj(i64 %r2808)
  store i64 %r2809, ptr %t2810
  %r2811 = load i64, ptr %t2810
  store i64 %r2811, ptr %t2812
  %r2813 = load i64, ptr %t2812
  store i64 %r2813, ptr %t2814
  %r2815 = load i64, ptr %t2814
  %r2816 = load i64, ptr %t2812
  store i64 %r2816, ptr %t2817
  %r2818 = load i64, ptr %t2817
  %r2819 = call i64 @rt_peek(i64 %r2818)
  store i64 %r2819, ptr %t2820
  store i64 1, ptr %t2821
  %r2822 = load i64, ptr %t2820
  %r2823 = load i64, ptr %t2821
  %r2824 = call i64 @rt_wadd(i64 %r2822, i64 %r2823, i64 7)
  store i64 %r2824, ptr %t2825
  %r2826 = load i64, ptr %t2825
  %r2827 = call i64 @rt_s_reserve(i64 %r2815,i64 %r2826)
  store i64 %r2827, ptr %t2828
  %r2829 = load i64, ptr %t2812
  store i64 %r2829, ptr %t2830
  %r2831 = load i64, ptr %t2830
  store i64 2, ptr %t2832
  %r2833 = load i64, ptr %t2832
  %r2834 = call i64 @rt_at(i64 %r2831,i64 %r2833)
  store i64 %r2834, ptr %t2835
  %r2836 = load i64, ptr %t2835
  %r2837 = call i64 @rt_peek(i64 %r2836)
  store i64 %r2837, ptr %t2838
  %r2839 = load i64, ptr %t2812
  store i64 %r2839, ptr %t2840
  %r2841 = load i64, ptr %t2840
  %r2842 = call i64 @rt_peek(i64 %r2841)
  store i64 %r2842, ptr %t2843
  %r2844 = load i64, ptr %t2838
  %r2845 = load i64, ptr %t2843
  %r2846 = call i64 @rt_wadd(i64 %r2844, i64 %r2845, i64 7)
  store i64 %r2846, ptr %t2847
  %r2848 = load i64, ptr %t2847
  store i64 0, ptr %t2849
  %r2850 = load i64, ptr %t2849
  %r2851 = call i64 @rt_poke8(i64 %r2848,i64 %r2850)
  store i64 %r2851, ptr %t2852
  %r2853 = load i64, ptr %t2812
  store i64 %r2853, ptr %t2854
  %r2855 = load i64, ptr %t2854
  store i64 2, ptr %t2856
  %r2857 = load i64, ptr %t2856
  %r2858 = call i64 @rt_at(i64 %r2855,i64 %r2857)
  store i64 %r2858, ptr %t2859
  %r2860 = load i64, ptr %t2859
  %r2861 = call i64 @rt_peek(i64 %r2860)
  store i64 %r2861, ptr %t2862
  %r2863 = load i64, ptr %t2862
  ret i64 %r2863
}
define i64 @rt_s_append(i64 %a88,i64 %a89,i64 %a90) {
entry:
  %t2864 = alloca i64
  %t2865 = alloca i64
  %t2866 = alloca i64
  %t2868 = alloca i64
  %t2871 = alloca i64
  %t2873 = alloca i64
  %t2875 = alloca i64
  %t2878 = alloca i64
  %t2880 = alloca i64
  %t2882 = alloca i64
  %t2883 = alloca i64
  %t2888 = alloca i64
  %t2896 = alloca i64
  %t2899 = alloca i64
  %t2901 = alloca i64
  %t2905 = alloca i64
  %t2908 = alloca i64
  %t2910 = alloca i64
  %t2912 = alloca i64
  %t2915 = alloca i64
  %t2918 = alloca i64
  %t2920 = alloca i64
  %t2924 = alloca i64
  %t2927 = alloca i64
  %t2930 = alloca i64
  %t2936 = alloca i64
  %t2891 = alloca i64
  %t2938 = alloca i64
  %t2941 = alloca i64
  %t2943 = alloca i64
  %t2947 = alloca i64
  %t2950 = alloca i64
  store i64 %a88, ptr %t2864
  store i64 %a89, ptr %t2865
  store i64 %a90, ptr %t2866
  %r2867 = load i64, ptr %t2864
  store i64 %r2867, ptr %t2868
  %r2869 = load i64, ptr %t2868
  %r2870 = call i64 @rt_sv_obj(i64 %r2869)
  store i64 %r2870, ptr %t2871
  %r2872 = load i64, ptr %t2871
  store i64 %r2872, ptr %t2873
  %r2874 = load i64, ptr %t2873
  store i64 %r2874, ptr %t2875
  %r2876 = load i64, ptr %t2875
  %r2877 = call i64 @rt_peek(i64 %r2876)
  store i64 %r2877, ptr %t2878
  %r2879 = load i64, ptr %t2878
  store i64 %r2879, ptr %t2880
  %r2881 = load i64, ptr %t2866
  store i64 %r2881, ptr %t2882
  store i64 0, ptr %t2883
  %r2884 = load i64, ptr %t2882
  %r2885 = load i64, ptr %t2883
  %r2886 = icmp sgt i64 %r2884, %r2885
  %r2887 = zext i1 %r2886 to i64
  store i64 %r2887, ptr %t2888
  %r2889 = load i64, ptr %t2888
  %r2890 = icmp ne i64 %r2889, 0
  store i64 zeroinitializer, ptr %t2891
  br i1 %r2890, label %L2892, label %L2894
L2892:
  %r2895 = load i64, ptr %t2873
  store i64 %r2895, ptr %t2896
  %r2897 = load i64, ptr %t2896
  %r2898 = load i64, ptr %t2880
  store i64 %r2898, ptr %t2899
  %r2900 = load i64, ptr %t2866
  store i64 %r2900, ptr %t2901
  %r2902 = load i64, ptr %t2899
  %r2903 = load i64, ptr %t2901
  %r2904 = call i64 @rt_wadd(i64 %r2902, i64 %r2903, i64 7)
  store i64 %r2904, ptr %t2905
  %r2906 = load i64, ptr %t2905
  %r2907 = call i64 @rt_s_reserve(i64 %r2897,i64 %r2906)
  store i64 %r2907, ptr %t2908
  %r2909 = load i64, ptr %t2873
  store i64 %r2909, ptr %t2910
  %r2911 = load i64, ptr %t2910
  store i64 2, ptr %t2912
  %r2913 = load i64, ptr %t2912
  %r2914 = call i64 @rt_at(i64 %r2911,i64 %r2913)
  store i64 %r2914, ptr %t2915
  %r2916 = load i64, ptr %t2915
  %r2917 = call i64 @rt_peek(i64 %r2916)
  store i64 %r2917, ptr %t2918
  %r2919 = load i64, ptr %t2880
  store i64 %r2919, ptr %t2920
  %r2921 = load i64, ptr %t2918
  %r2922 = load i64, ptr %t2920
  %r2923 = call i64 @rt_wadd(i64 %r2921, i64 %r2922, i64 7)
  store i64 %r2923, ptr %t2924
  %r2925 = load i64, ptr %t2924
  %r2926 = load i64, ptr %t2865
  store i64 %r2926, ptr %t2927
  %r2928 = load i64, ptr %t2927
  %r2929 = load i64, ptr %t2866
  store i64 %r2929, ptr %t2930
  %r2931 = load i64, ptr %t2930
  %r2932 = load i64, ptr %t2924
  %r2933 = load i64, ptr %t2927
  %r2934 = load i64, ptr %t2930
  %r2935 = call i64 @memcpy(i64 %r2932, i64 %r2933, i64 %r2934)
  store i64 %r2935, ptr %t2936
  store i64 0, ptr %t2891
  br label %L2894
L2894:
  %r2937 = load i64, ptr %t2873
  store i64 %r2937, ptr %t2938
  %r2939 = load i64, ptr %t2938
  %r2940 = load i64, ptr %t2880
  store i64 %r2940, ptr %t2941
  %r2942 = load i64, ptr %t2866
  store i64 %r2942, ptr %t2943
  %r2944 = load i64, ptr %t2941
  %r2945 = load i64, ptr %t2943
  %r2946 = call i64 @rt_wadd(i64 %r2944, i64 %r2945, i64 7)
  store i64 %r2946, ptr %t2947
  %r2948 = load i64, ptr %t2947
  %r2949 = call i64 @rt_poke(i64 %r2939,i64 %r2948)
  store i64 %r2949, ptr %t2950
  ret i64 0
}
define i64 @rt_str_push_handle(i64 %a91,i64 %a92) {
entry:
  %t2951 = alloca i64
  %t2952 = alloca i64
  %t2954 = alloca i64
  %t2957 = alloca i64
  %t2960 = alloca i64
  %t2962 = alloca i64
  %t2964 = alloca i64
  %t2967 = alloca i64
  %t2969 = alloca i64
  %t2971 = alloca i64
  %t2974 = alloca i64
  %t2976 = alloca i64
  %t2978 = alloca i64
  %t2979 = alloca i64
  %t2984 = alloca i64
  %t2992 = alloca i64
  %t2995 = alloca i64
  %t2997 = alloca i64
  %t3001 = alloca i64
  %t3004 = alloca i64
  %t3006 = alloca i64
  %t3008 = alloca i64
  %t3011 = alloca i64
  %t3014 = alloca i64
  %t3016 = alloca i64
  %t3020 = alloca i64
  %t3023 = alloca i64
  %t3026 = alloca i64
  %t3028 = alloca i64
  %t3031 = alloca i64
  %t3034 = alloca i64
  %t3037 = alloca i64
  %t3043 = alloca i64
  %t2987 = alloca i64
  %t3045 = alloca i64
  %t3048 = alloca i64
  %t3050 = alloca i64
  %t3054 = alloca i64
  %t3057 = alloca i64
  %t3058 = alloca i64
  store i64 %a91, ptr %t2951
  store i64 %a92, ptr %t2952
  %r2953 = load i64, ptr %t2952
  store i64 %r2953, ptr %t2954
  %r2955 = load i64, ptr %t2954
  %r2956 = call i64 @rt_sv_obj(i64 %r2955)
  store i64 %r2956, ptr %t2957
  %r2958 = load i64, ptr %t2957
  %r2959 = call i64 @rt_peek(i64 %r2958)
  store i64 %r2959, ptr %t2960
  %r2961 = load i64, ptr %t2960
  store i64 %r2961, ptr %t2962
  %r2963 = load i64, ptr %t2951
  store i64 %r2963, ptr %t2964
  %r2965 = load i64, ptr %t2964
  %r2966 = call i64 @rt_sv_obj(i64 %r2965)
  store i64 %r2966, ptr %t2967
  %r2968 = load i64, ptr %t2967
  store i64 %r2968, ptr %t2969
  %r2970 = load i64, ptr %t2969
  store i64 %r2970, ptr %t2971
  %r2972 = load i64, ptr %t2971
  %r2973 = call i64 @rt_peek(i64 %r2972)
  store i64 %r2973, ptr %t2974
  %r2975 = load i64, ptr %t2974
  store i64 %r2975, ptr %t2976
  %r2977 = load i64, ptr %t2962
  store i64 %r2977, ptr %t2978
  store i64 0, ptr %t2979
  %r2980 = load i64, ptr %t2978
  %r2981 = load i64, ptr %t2979
  %r2982 = icmp sgt i64 %r2980, %r2981
  %r2983 = zext i1 %r2982 to i64
  store i64 %r2983, ptr %t2984
  %r2985 = load i64, ptr %t2984
  %r2986 = icmp ne i64 %r2985, 0
  store i64 zeroinitializer, ptr %t2987
  br i1 %r2986, label %L2988, label %L2990
L2988:
  %r2991 = load i64, ptr %t2969
  store i64 %r2991, ptr %t2992
  %r2993 = load i64, ptr %t2992
  %r2994 = load i64, ptr %t2976
  store i64 %r2994, ptr %t2995
  %r2996 = load i64, ptr %t2962
  store i64 %r2996, ptr %t2997
  %r2998 = load i64, ptr %t2995
  %r2999 = load i64, ptr %t2997
  %r3000 = call i64 @rt_wadd(i64 %r2998, i64 %r2999, i64 7)
  store i64 %r3000, ptr %t3001
  %r3002 = load i64, ptr %t3001
  %r3003 = call i64 @rt_s_reserve(i64 %r2993,i64 %r3002)
  store i64 %r3003, ptr %t3004
  %r3005 = load i64, ptr %t2969
  store i64 %r3005, ptr %t3006
  %r3007 = load i64, ptr %t3006
  store i64 2, ptr %t3008
  %r3009 = load i64, ptr %t3008
  %r3010 = call i64 @rt_at(i64 %r3007,i64 %r3009)
  store i64 %r3010, ptr %t3011
  %r3012 = load i64, ptr %t3011
  %r3013 = call i64 @rt_peek(i64 %r3012)
  store i64 %r3013, ptr %t3014
  %r3015 = load i64, ptr %t2976
  store i64 %r3015, ptr %t3016
  %r3017 = load i64, ptr %t3014
  %r3018 = load i64, ptr %t3016
  %r3019 = call i64 @rt_wadd(i64 %r3017, i64 %r3018, i64 7)
  store i64 %r3019, ptr %t3020
  %r3021 = load i64, ptr %t3020
  %r3022 = load i64, ptr %t2952
  store i64 %r3022, ptr %t3023
  %r3024 = load i64, ptr %t3023
  %r3025 = call i64 @rt_sv_obj(i64 %r3024)
  store i64 %r3025, ptr %t3026
  %r3027 = load i64, ptr %t3026
  store i64 2, ptr %t3028
  %r3029 = load i64, ptr %t3028
  %r3030 = call i64 @rt_at(i64 %r3027,i64 %r3029)
  store i64 %r3030, ptr %t3031
  %r3032 = load i64, ptr %t3031
  %r3033 = call i64 @rt_peek(i64 %r3032)
  store i64 %r3033, ptr %t3034
  %r3035 = load i64, ptr %t3034
  %r3036 = load i64, ptr %t2962
  store i64 %r3036, ptr %t3037
  %r3038 = load i64, ptr %t3037
  %r3039 = load i64, ptr %t3020
  %r3040 = load i64, ptr %t3034
  %r3041 = load i64, ptr %t3037
  %r3042 = call i64 @memcpy(i64 %r3039, i64 %r3040, i64 %r3041)
  store i64 %r3042, ptr %t3043
  store i64 0, ptr %t2987
  br label %L2990
L2990:
  %r3044 = load i64, ptr %t2969
  store i64 %r3044, ptr %t3045
  %r3046 = load i64, ptr %t3045
  %r3047 = load i64, ptr %t2976
  store i64 %r3047, ptr %t3048
  %r3049 = load i64, ptr %t2962
  store i64 %r3049, ptr %t3050
  %r3051 = load i64, ptr %t3048
  %r3052 = load i64, ptr %t3050
  %r3053 = call i64 @rt_wadd(i64 %r3051, i64 %r3052, i64 7)
  store i64 %r3053, ptr %t3054
  %r3055 = load i64, ptr %t3054
  %r3056 = call i64 @rt_poke(i64 %r3046,i64 %r3055)
  store i64 %r3056, ptr %t3057
  store i64 0, ptr %t3058
  %r3059 = load i64, ptr %t3058
  ret i64 %r3059
}
define i64 @rt_str_push_cstr(i64 %a93,i64 %a94) {
entry:
  %t3060 = alloca i64
  %t3061 = alloca i64
  %t3062 = alloca i64
  %t3064 = alloca i64
  %t3069 = alloca i64
  %t3071 = alloca i64
  %t3075 = alloca i64
  %t3078 = alloca i64
  %t3079 = alloca i64
  %t3084 = alloca i64
  %t3087 = alloca i64
  %t3091 = alloca i64
  %t3094 = alloca i64
  %t3097 = alloca i64
  %t3100 = alloca i64
  %t3103 = alloca i64
  %t3104 = alloca i64
  store i64 %a93, ptr %t3060
  store i64 %a94, ptr %t3061
  store i64 0, ptr %t3062
  %r3063 = load i64, ptr %t3062
  store i64 %r3063, ptr %t3064
  br label %L3065
L3065:
  %r3068 = load i64, ptr %t3061
  store i64 %r3068, ptr %t3069
  %r3070 = load i64, ptr %t3064
  store i64 %r3070, ptr %t3071
  %r3072 = load i64, ptr %t3069
  %r3073 = load i64, ptr %t3071
  %r3074 = call i64 @rt_wadd(i64 %r3072, i64 %r3073, i64 7)
  store i64 %r3074, ptr %t3075
  %r3076 = load i64, ptr %t3075
  %r3077 = call i64 @rt_peek8(i64 %r3076)
  store i64 %r3077, ptr %t3078
  store i64 0, ptr %t3079
  %r3080 = load i64, ptr %t3078
  %r3081 = load i64, ptr %t3079
  %r3082 = icmp ne i64 %r3080, %r3081
  %r3083 = zext i1 %r3082 to i64
  store i64 %r3083, ptr %t3084
  %r3085 = load i64, ptr %t3084
  %r3086 = icmp ne i64 %r3085, 0
  br i1 %r3086, label %L3066, label %L3067
L3066:
  store i64 1, ptr %t3087
  %r3088 = load i64, ptr %t3064
  %r3089 = load i64, ptr %t3087
  %r3090 = call i64 @rt_wadd(i64 %r3088, i64 %r3089, i64 7)
  store i64 %r3090, ptr %t3091
  %r3092 = load i64, ptr %t3091
  store i64 %r3092, ptr %t3064
  br label %L3065
L3067:
  %r3093 = load i64, ptr %t3060
  store i64 %r3093, ptr %t3094
  %r3095 = load i64, ptr %t3094
  %r3096 = load i64, ptr %t3061
  store i64 %r3096, ptr %t3097
  %r3098 = load i64, ptr %t3097
  %r3099 = load i64, ptr %t3064
  store i64 %r3099, ptr %t3100
  %r3101 = load i64, ptr %t3100
  %r3102 = call i64 @rt_s_append(i64 %r3095,i64 %r3098,i64 %r3101)
  store i64 %r3102, ptr %t3103
  store i64 0, ptr %t3104
  %r3105 = load i64, ptr %t3104
  ret i64 %r3105
}
define i64 @rt_push_digits(i64 %a95,i64 %a96) {
entry:
  %t3106 = alloca i64
  %t3107 = alloca i64
  %t3109 = alloca i64
  %t3110 = alloca i64
  %t3115 = alloca i64
  %t3123 = alloca i64
  %t3126 = alloca i64
  %t3127 = alloca i64
  %t3131 = alloca i64
  %t3134 = alloca i64
  %t3118 = alloca i64
  %t3136 = alloca i64
  %t3138 = alloca i64
  %t3140 = alloca i64
  %t3141 = alloca i64
  %t3145 = alloca i64
  %t3149 = alloca i64
  %t3152 = alloca i64
  store i64 %a95, ptr %t3106
  store i64 %a96, ptr %t3107
  %r3108 = load i64, ptr %t3107
  store i64 %r3108, ptr %t3109
  store i64 10, ptr %t3110
  %r3111 = load i64, ptr %t3109
  %r3112 = load i64, ptr %t3110
  %r3113 = icmp sge i64 %r3111, %r3112
  %r3114 = zext i1 %r3113 to i64
  store i64 %r3114, ptr %t3115
  %r3116 = load i64, ptr %t3115
  %r3117 = icmp ne i64 %r3116, 0
  store i64 zeroinitializer, ptr %t3118
  br i1 %r3117, label %L3119, label %L3121
L3119:
  %r3122 = load i64, ptr %t3106
  store i64 %r3122, ptr %t3123
  %r3124 = load i64, ptr %t3123
  %r3125 = load i64, ptr %t3107
  store i64 %r3125, ptr %t3126
  store i64 10, ptr %t3127
  %r3128 = load i64, ptr %t3126
  %r3129 = load i64, ptr %t3127
  %r3130 = call i64 @rt_wquotient(i64 %r3128, i64 %r3129, i64 7)
  store i64 %r3130, ptr %t3131
  %r3132 = load i64, ptr %t3131
  %r3133 = call i64 @rt_push_digits(i64 %r3124,i64 %r3132)
  store i64 %r3133, ptr %t3134
  store i64 0, ptr %t3118
  br label %L3121
L3121:
  %r3135 = load i64, ptr %t3106
  store i64 %r3135, ptr %t3136
  %r3137 = load i64, ptr %t3136
  store i64 48, ptr %t3138
  %r3139 = load i64, ptr %t3107
  store i64 %r3139, ptr %t3140
  store i64 10, ptr %t3141
  %r3142 = load i64, ptr %t3140
  %r3143 = load i64, ptr %t3141
  %r3144 = call i64 @rt_wremainder(i64 %r3142, i64 %r3143, i64 7)
  store i64 %r3144, ptr %t3145
  %r3146 = load i64, ptr %t3138
  %r3147 = load i64, ptr %t3145
  %r3148 = call i64 @rt_wadd(i64 %r3146, i64 %r3147, i64 7)
  store i64 %r3148, ptr %t3149
  %r3150 = load i64, ptr %t3149
  %r3151 = call i64 @rt_str_push_byte(i64 %r3137,i64 %r3150)
  store i64 %r3151, ptr %t3152
  ret i64 0
}
define i64 @rt_push_digits_neg(i64 %a97,i64 %a98) {
entry:
  %t3153 = alloca i64
  %t3154 = alloca i64
  %t3156 = alloca i64
  %t3157 = alloca i64
  %t3162 = alloca i64
  %t3170 = alloca i64
  %t3173 = alloca i64
  %t3174 = alloca i64
  %t3178 = alloca i64
  %t3181 = alloca i64
  %t3165 = alloca i64
  %t3183 = alloca i64
  %t3185 = alloca i64
  %t3187 = alloca i64
  %t3188 = alloca i64
  %t3192 = alloca i64
  %t3196 = alloca i64
  %t3199 = alloca i64
  store i64 %a97, ptr %t3153
  store i64 %a98, ptr %t3154
  %r3155 = load i64, ptr %t3154
  store i64 %r3155, ptr %t3156
  store i64 -10, ptr %t3157
  %r3158 = load i64, ptr %t3156
  %r3159 = load i64, ptr %t3157
  %r3160 = icmp sle i64 %r3158, %r3159
  %r3161 = zext i1 %r3160 to i64
  store i64 %r3161, ptr %t3162
  %r3163 = load i64, ptr %t3162
  %r3164 = icmp ne i64 %r3163, 0
  store i64 zeroinitializer, ptr %t3165
  br i1 %r3164, label %L3166, label %L3168
L3166:
  %r3169 = load i64, ptr %t3153
  store i64 %r3169, ptr %t3170
  %r3171 = load i64, ptr %t3170
  %r3172 = load i64, ptr %t3154
  store i64 %r3172, ptr %t3173
  store i64 10, ptr %t3174
  %r3175 = load i64, ptr %t3173
  %r3176 = load i64, ptr %t3174
  %r3177 = call i64 @rt_wquotient(i64 %r3175, i64 %r3176, i64 7)
  store i64 %r3177, ptr %t3178
  %r3179 = load i64, ptr %t3178
  %r3180 = call i64 @rt_push_digits_neg(i64 %r3171,i64 %r3179)
  store i64 %r3180, ptr %t3181
  store i64 0, ptr %t3165
  br label %L3168
L3168:
  %r3182 = load i64, ptr %t3153
  store i64 %r3182, ptr %t3183
  %r3184 = load i64, ptr %t3183
  store i64 48, ptr %t3185
  %r3186 = load i64, ptr %t3154
  store i64 %r3186, ptr %t3187
  store i64 10, ptr %t3188
  %r3189 = load i64, ptr %t3187
  %r3190 = load i64, ptr %t3188
  %r3191 = call i64 @rt_wremainder(i64 %r3189, i64 %r3190, i64 7)
  store i64 %r3191, ptr %t3192
  %r3193 = load i64, ptr %t3185
  %r3194 = load i64, ptr %t3192
  %r3195 = call i64 @rt_wsub(i64 %r3193, i64 %r3194, i64 7)
  store i64 %r3195, ptr %t3196
  %r3197 = load i64, ptr %t3196
  %r3198 = call i64 @rt_str_push_byte(i64 %r3184,i64 %r3197)
  store i64 %r3198, ptr %t3199
  ret i64 0
}
define i64 @rt_push_digits_unsigned(i64 %a99,i64 %a100) {
entry:
  %t3200 = alloca i64
  %t3201 = alloca i64
  %t3203 = alloca i64
  %t3204 = alloca i64
  %t3209 = alloca i64
  %t3217 = alloca i64
  %t3220 = alloca i64
  %t3223 = alloca i64
  %t3212 = alloca i64
  %t3226 = alloca i64
  %t3230 = alloca i64
  %t3232 = alloca i64
  %t3234 = alloca i64
  %t3238 = alloca i64
  %t3240 = alloca i64
  %t3242 = alloca i64
  %t3245 = alloca i64
  %t3248 = alloca i64
  %t3250 = alloca i64
  %t3252 = alloca i64
  %t3254 = alloca i64
  %t3258 = alloca i64
  %t3261 = alloca i64
  store i64 %a99, ptr %t3200
  store i64 %a100, ptr %t3201
  %r3202 = load i64, ptr %t3201
  store i64 %r3202, ptr %t3203
  store i64 0, ptr %t3204
  %r3205 = load i64, ptr %t3203
  %r3206 = load i64, ptr %t3204
  %r3207 = icmp sge i64 %r3205, %r3206
  %r3208 = zext i1 %r3207 to i64
  store i64 %r3208, ptr %t3209
  %r3210 = load i64, ptr %t3209
  %r3211 = icmp ne i64 %r3210, 0
  store i64 zeroinitializer, ptr %t3212
  br i1 %r3211, label %L3213, label %L3215
L3213:
  %r3216 = load i64, ptr %t3200
  store i64 %r3216, ptr %t3217
  %r3218 = load i64, ptr %t3217
  %r3219 = load i64, ptr %t3201
  store i64 %r3219, ptr %t3220
  %r3221 = load i64, ptr %t3220
  %r3222 = call i64 @rt_push_digits(i64 %r3218,i64 %r3221)
  store i64 %r3222, ptr %t3223
  ret i64 0
L3224:
  store i64 0, ptr %t3212
  br label %L3215
L3215:
  %r3225 = load i64, ptr %t3201
  store i64 %r3225, ptr %t3226
  %r3227 = load i64, ptr %t3226
  %r3228 = load i64, ptr %t3226
  %r3229 = call i64 @tr_udiv10(i64 %r3228)
  store i64 %r3229, ptr %t3230
  %r3231 = load i64, ptr %t3230
  store i64 %r3231, ptr %t3232
  %r3233 = load i64, ptr %t3201
  store i64 %r3233, ptr %t3234
  %r3235 = load i64, ptr %t3234
  %r3236 = load i64, ptr %t3234
  %r3237 = call i64 @tr_urem10(i64 %r3236)
  store i64 %r3237, ptr %t3238
  %r3239 = load i64, ptr %t3238
  store i64 %r3239, ptr %t3240
  %r3241 = load i64, ptr %t3200
  store i64 %r3241, ptr %t3242
  %r3243 = load i64, ptr %t3242
  %r3244 = load i64, ptr %t3232
  store i64 %r3244, ptr %t3245
  %r3246 = load i64, ptr %t3245
  %r3247 = call i64 @rt_push_digits(i64 %r3243,i64 %r3246)
  store i64 %r3247, ptr %t3248
  %r3249 = load i64, ptr %t3200
  store i64 %r3249, ptr %t3250
  %r3251 = load i64, ptr %t3250
  store i64 48, ptr %t3252
  %r3253 = load i64, ptr %t3240
  store i64 %r3253, ptr %t3254
  %r3255 = load i64, ptr %t3252
  %r3256 = load i64, ptr %t3254
  %r3257 = call i64 @rt_wadd(i64 %r3255, i64 %r3256, i64 7)
  store i64 %r3257, ptr %t3258
  %r3259 = load i64, ptr %t3258
  %r3260 = call i64 @rt_str_push_byte(i64 %r3251,i64 %r3259)
  store i64 %r3260, ptr %t3261
  ret i64 0
}
define i64 @rt_push_float(i64 %a101,i64 %a102,i64 %a103) {
entry:
  %t3262 = alloca i64
  %t3263 = alloca i64
  %t3264 = alloca i64
  %t3266 = alloca i64
  %t3268 = alloca i64
  %t3270 = alloca i64
  %t3271 = alloca i64
  %t3276 = alloca i64
  %t3284 = alloca i64
  %t3288 = alloca i64
  %t3279 = alloca i64
  %t3291 = alloca i64
  %t3295 = alloca i64
  %t3297 = alloca i64
  %t3299 = alloca i64
  %t3300 = alloca i64
  %t3305 = alloca i64
  %t3313 = alloca i64
  %t3315 = alloca i64
  %t3318 = alloca i64
  %t3320 = alloca i64
  %t3322 = alloca i64
  %t3325 = alloca i64
  %t3327 = alloca i64
  %t3329 = alloca i64
  %t3332 = alloca i64
  %t3308 = alloca i64
  %t3335 = alloca i64
  %t3336 = alloca i64
  %t3341 = alloca i64
  %t3349 = alloca i64
  %t3351 = alloca i64
  %t3354 = alloca i64
  %t3344 = alloca i64
  %t3356 = alloca i64
  %t3357 = alloca i64
  %t3362 = alloca i64
  %t3370 = alloca i64
  %t3372 = alloca i64
  %t3375 = alloca i64
  %t3377 = alloca i64
  %t3379 = alloca i64
  %t3382 = alloca i64
  %t3384 = alloca i64
  %t3386 = alloca i64
  %t3389 = alloca i64
  %t3365 = alloca i64
  %t3391 = alloca i64
  %t3393 = alloca i64
  %t3396 = alloca i64
  %t3398 = alloca i64
  %t3399 = alloca i64
  %t3401 = alloca i64
  %t3402 = alloca i64
  %t3404 = alloca i64
  %t3409 = alloca i64
  %t3413 = alloca i64
  %t3415 = alloca i64
  %t3418 = alloca i64
  %t3421 = alloca i64
  %t3428 = alloca i64
  %t3430 = alloca i64
  %t3434 = alloca i64
  %t3436 = alloca i64
  %t3438 = alloca i64
  %t3441 = alloca i64
  %t3444 = alloca i64
  %t3450 = alloca i64
  %t3452 = alloca i64
  %t3454 = alloca i64
  %t3455 = alloca i64
  %t3460 = alloca i64
  %t3462 = alloca i64
  %t3468 = alloca i64
  %t3469 = alloca i64
  %t3474 = alloca i64
  %t3482 = alloca i64
  %t3484 = alloca i64
  %t3488 = alloca i64
  %t3478 = alloca i64
  %t3491 = alloca i64
  %t3494 = alloca i64
  %t3497 = alloca i64
  %t3499 = alloca i64
  store i64 %a101, ptr %t3262
  store i64 %a102, ptr %t3263
  store i64 %a103, ptr %t3264
  %r3265 = load i64, ptr %t3263
  store i64 %r3265, ptr %t3266
  %r3267 = load i64, ptr %t3266
  store i64 %r3267, ptr %t3268
  %r3269 = load i64, ptr %t3264
  store i64 %r3269, ptr %t3270
  store i64 0, ptr %t3271
  %r3272 = load i64, ptr %t3270
  %r3273 = load i64, ptr %t3271
  %r3274 = icmp ne i64 %r3272, %r3273
  %r3275 = zext i1 %r3274 to i64
  store i64 %r3275, ptr %t3276
  %r3277 = load i64, ptr %t3276
  %r3278 = icmp ne i64 %r3277, 0
  store i64 zeroinitializer, ptr %t3279
  br i1 %r3278, label %L3280, label %L3282
L3280:
  %r3283 = load i64, ptr %t3263
  store i64 %r3283, ptr %t3284
  %r3285 = load i64, ptr %t3284
  %r3286 = load i64, ptr %t3284
  %r3287 = call i64 @tr_fwiden(i64 %r3286)
  store i64 %r3287, ptr %t3288
  %r3289 = load i64, ptr %t3288
  store i64 %r3289, ptr %t3268
  store i64 0, ptr %t3279
  br label %L3282
L3282:
  %r3290 = load i64, ptr %t3268
  store i64 %r3290, ptr %t3291
  %r3292 = load i64, ptr %t3291
  %r3293 = load i64, ptr %t3291
  %r3294 = call i64 @tr_fclass(i64 %r3293)
  store i64 %r3294, ptr %t3295
  %r3296 = load i64, ptr %t3295
  store i64 %r3296, ptr %t3297
  %r3298 = load i64, ptr %t3297
  store i64 %r3298, ptr %t3299
  store i64 1, ptr %t3300
  %r3301 = load i64, ptr %t3299
  %r3302 = load i64, ptr %t3300
  %r3303 = icmp eq i64 %r3301, %r3302
  %r3304 = zext i1 %r3303 to i64
  store i64 %r3304, ptr %t3305
  %r3306 = load i64, ptr %t3305
  %r3307 = icmp ne i64 %r3306, 0
  store i64 zeroinitializer, ptr %t3308
  br i1 %r3307, label %L3309, label %L3311
L3309:
  %r3312 = load i64, ptr %t3262
  store i64 %r3312, ptr %t3313
  %r3314 = load i64, ptr %t3313
  store i64 78, ptr %t3315
  %r3316 = load i64, ptr %t3315
  %r3317 = call i64 @rt_str_push_byte(i64 %r3314,i64 %r3316)
  store i64 %r3317, ptr %t3318
  %r3319 = load i64, ptr %t3262
  store i64 %r3319, ptr %t3320
  %r3321 = load i64, ptr %t3320
  store i64 97, ptr %t3322
  %r3323 = load i64, ptr %t3322
  %r3324 = call i64 @rt_str_push_byte(i64 %r3321,i64 %r3323)
  store i64 %r3324, ptr %t3325
  %r3326 = load i64, ptr %t3262
  store i64 %r3326, ptr %t3327
  %r3328 = load i64, ptr %t3327
  store i64 78, ptr %t3329
  %r3330 = load i64, ptr %t3329
  %r3331 = call i64 @rt_str_push_byte(i64 %r3328,i64 %r3330)
  store i64 %r3331, ptr %t3332
  ret i64 0
L3333:
  store i64 0, ptr %t3308
  br label %L3311
L3311:
  %r3334 = load i64, ptr %t3297
  store i64 %r3334, ptr %t3335
  store i64 3, ptr %t3336
  %r3337 = load i64, ptr %t3335
  %r3338 = load i64, ptr %t3336
  %r3339 = icmp eq i64 %r3337, %r3338
  %r3340 = zext i1 %r3339 to i64
  store i64 %r3340, ptr %t3341
  %r3342 = load i64, ptr %t3341
  %r3343 = icmp ne i64 %r3342, 0
  store i64 zeroinitializer, ptr %t3344
  br i1 %r3343, label %L3345, label %L3347
L3345:
  %r3348 = load i64, ptr %t3262
  store i64 %r3348, ptr %t3349
  %r3350 = load i64, ptr %t3349
  store i64 45, ptr %t3351
  %r3352 = load i64, ptr %t3351
  %r3353 = call i64 @rt_str_push_byte(i64 %r3350,i64 %r3352)
  store i64 %r3353, ptr %t3354
  store i64 0, ptr %t3344
  br label %L3347
L3347:
  %r3355 = load i64, ptr %t3297
  store i64 %r3355, ptr %t3356
  store i64 2, ptr %t3357
  %r3358 = load i64, ptr %t3356
  %r3359 = load i64, ptr %t3357
  %r3360 = icmp sge i64 %r3358, %r3359
  %r3361 = zext i1 %r3360 to i64
  store i64 %r3361, ptr %t3362
  %r3363 = load i64, ptr %t3362
  %r3364 = icmp ne i64 %r3363, 0
  store i64 zeroinitializer, ptr %t3365
  br i1 %r3364, label %L3366, label %L3368
L3366:
  %r3369 = load i64, ptr %t3262
  store i64 %r3369, ptr %t3370
  %r3371 = load i64, ptr %t3370
  store i64 105, ptr %t3372
  %r3373 = load i64, ptr %t3372
  %r3374 = call i64 @rt_str_push_byte(i64 %r3371,i64 %r3373)
  store i64 %r3374, ptr %t3375
  %r3376 = load i64, ptr %t3262
  store i64 %r3376, ptr %t3377
  %r3378 = load i64, ptr %t3377
  store i64 110, ptr %t3379
  %r3380 = load i64, ptr %t3379
  %r3381 = call i64 @rt_str_push_byte(i64 %r3378,i64 %r3380)
  store i64 %r3381, ptr %t3382
  %r3383 = load i64, ptr %t3262
  store i64 %r3383, ptr %t3384
  %r3385 = load i64, ptr %t3384
  store i64 102, ptr %t3386
  %r3387 = load i64, ptr %t3386
  %r3388 = call i64 @rt_str_push_byte(i64 %r3385,i64 %r3387)
  store i64 %r3388, ptr %t3389
  ret i64 0
L3390:
  store i64 0, ptr %t3365
  br label %L3368
L3368:
  store i64 0, ptr %t3391
  %r3392 = load i64, ptr %t3391
  store i64 48, ptr %t3393
  %r3394 = load i64, ptr %t3393
  %r3395 = call i64 @rt_resize(i64 %r3392,i64 %r3394)
  store i64 %r3395, ptr %t3396
  %r3397 = load i64, ptr %t3396
  store i64 %r3397, ptr %t3398
  store i64 1, ptr %t3399
  %r3400 = load i64, ptr %t3399
  store i64 %r3400, ptr %t3401
  store i64 1, ptr %t3402
  %r3403 = load i64, ptr %t3402
  store i64 %r3403, ptr %t3404
  br label %L3405
L3405:
  %r3408 = load i64, ptr %t3404
  store i64 %r3408, ptr %t3409
  %r3410 = load i64, ptr %t3409
  %r3411 = icmp ne i64 %r3410, 0
  br i1 %r3411, label %L3406, label %L3407
L3406:
  %r3412 = load i64, ptr %t3398
  store i64 %r3412, ptr %t3413
  %r3414 = load i64, ptr %t3413
  store i64 48, ptr %t3415
  %r3416 = load i64, ptr %t3415
  %r3417 = load i64, ptr %t3401
  store i64 %r3417, ptr %t3418
  %r3419 = load i64, ptr %t3418
  %r3420 = load i64, ptr %t3268
  store i64 %r3420, ptr %t3421
  %r3422 = load i64, ptr %t3421
  %r3423 = load i64, ptr %t3413
  %r3424 = load i64, ptr %t3415
  %r3425 = load i64, ptr %t3418
  %r3426 = load i64, ptr %t3421
  %r3427 = call i64 @tr_fmt_g(i64 %r3423, i64 %r3424, i64 %r3425, i64 %r3426)
  store i64 %r3427, ptr %t3428
  %r3429 = load i64, ptr %t3398
  store i64 %r3429, ptr %t3430
  %r3431 = load i64, ptr %t3430
  %r3432 = load i64, ptr %t3430
  %r3433 = call i64 @tr_strtod(i64 %r3432)
  store i64 %r3433, ptr %t3434
  %r3435 = load i64, ptr %t3434
  store i64 %r3435, ptr %t3436
  %r3437 = load i64, ptr %t3436
  store i64 %r3437, ptr %t3438
  %r3439 = load i64, ptr %t3438
  %r3440 = load i64, ptr %t3268
  store i64 %r3440, ptr %t3441
  %r3442 = load i64, ptr %t3441
  %r3443 = load i64, ptr %t3264
  store i64 %r3443, ptr %t3444
  %r3445 = load i64, ptr %t3444
  %r3446 = load i64, ptr %t3438
  %r3447 = load i64, ptr %t3441
  %r3448 = load i64, ptr %t3444
  %r3449 = call i64 @tr_fsame(i64 %r3446, i64 %r3447, i64 %r3448)
  store i64 %r3449, ptr %t3450
  %r3451 = load i64, ptr %t3450
  store i64 %r3451, ptr %t3452
  %r3453 = load i64, ptr %t3452
  store i64 %r3453, ptr %t3454
  store i64 0, ptr %t3455
  %r3456 = load i64, ptr %t3454
  %r3457 = load i64, ptr %t3455
  %r3458 = icmp ne i64 %r3456, %r3457
  %r3459 = zext i1 %r3458 to i64
  store i64 %r3459, ptr %t3460
  %r3461 = load i64, ptr %t3460
  store i64 %r3461, ptr %t3462
  %r3463 = load i64, ptr %t3462
  %r3464 = icmp ne i64 %r3463, 0
  br i1 %r3464, label %L3466, label %L3465
L3465:
  %r3467 = load i64, ptr %t3401
  store i64 %r3467, ptr %t3468
  store i64 17, ptr %t3469
  %r3470 = load i64, ptr %t3468
  %r3471 = load i64, ptr %t3469
  %r3472 = icmp sge i64 %r3470, %r3471
  %r3473 = zext i1 %r3472 to i64
  store i64 %r3473, ptr %t3474
  %r3475 = load i64, ptr %t3474
  store i64 %r3475, ptr %t3462
  br label %L3466
L3466:
  %r3476 = load i64, ptr %t3462
  %r3477 = icmp ne i64 %r3476, 0
  store i64 zeroinitializer, ptr %t3478
  br i1 %r3477, label %L3479, label %L3480
L3479:
  store i64 0, ptr %t3482
  %r3483 = load i64, ptr %t3482
  store i64 %r3483, ptr %t3404
  store i64 0, ptr %t3478
  br label %L3481
L3480:
  store i64 1, ptr %t3484
  %r3485 = load i64, ptr %t3401
  %r3486 = load i64, ptr %t3484
  %r3487 = call i64 @rt_wadd(i64 %r3485, i64 %r3486, i64 7)
  store i64 %r3487, ptr %t3488
  %r3489 = load i64, ptr %t3488
  store i64 %r3489, ptr %t3401
  store i64 0, ptr %t3478
  br label %L3481
L3481:
  br label %L3405
L3407:
  %r3490 = load i64, ptr %t3262
  store i64 %r3490, ptr %t3491
  %r3492 = load i64, ptr %t3491
  %r3493 = load i64, ptr %t3398
  store i64 %r3493, ptr %t3494
  %r3495 = load i64, ptr %t3494
  %r3496 = call i64 @rt_str_push_cstr(i64 %r3492,i64 %r3495)
  store i64 %r3496, ptr %t3497
  %r3498 = load i64, ptr %t3398
  store i64 %r3498, ptr %t3499
  %r3500 = load i64, ptr %t3499
  %r3501 = load i64, ptr %t3499
  call void @free(i64 %r3501)
  ret i64 0
}
define i64 @rt_str_push_value(i64 %a104,i64 %a105,i64 %a106) {
entry:
  %t3502 = alloca i64
  %t3503 = alloca i64
  %t3504 = alloca i64
  %t3506 = alloca i64
  %t3507 = alloca i64
  %t3512 = alloca i64
  %t3520 = alloca i64
  %t3523 = alloca i64
  %t3526 = alloca i64
  %t3515 = alloca i64
  %t3530 = alloca i64
  %t3531 = alloca i64
  %t3536 = alloca i64
  %t3544 = alloca i64
  %t3547 = alloca i64
  %t3550 = alloca i64
  %t3539 = alloca i64
  %t3554 = alloca i64
  %t3555 = alloca i64
  %t3560 = alloca i64
  %t3568 = alloca i64
  %t3569 = alloca i64
  %t3574 = alloca i64
  %t3582 = alloca i64
  %t3584 = alloca i64
  %t3587 = alloca i64
  %t3589 = alloca i64
  %t3591 = alloca i64
  %t3594 = alloca i64
  %t3596 = alloca i64
  %t3598 = alloca i64
  %t3601 = alloca i64
  %t3603 = alloca i64
  %t3605 = alloca i64
  %t3608 = alloca i64
  %t3610 = alloca i64
  %t3612 = alloca i64
  %t3615 = alloca i64
  %t3617 = alloca i64
  %t3619 = alloca i64
  %t3622 = alloca i64
  %t3624 = alloca i64
  %t3626 = alloca i64
  %t3629 = alloca i64
  %t3631 = alloca i64
  %t3633 = alloca i64
  %t3636 = alloca i64
  %t3638 = alloca i64
  %t3640 = alloca i64
  %t3643 = alloca i64
  %t3577 = alloca i64
  %t3644 = alloca i64
  %t3563 = alloca i64
  %t3648 = alloca i64
  %t3649 = alloca i64
  %t3654 = alloca i64
  %t3662 = alloca i64
  %t3665 = alloca i64
  %t3668 = alloca i64
  %t3669 = alloca i64
  %t3657 = alloca i64
  %t3673 = alloca i64
  %t3674 = alloca i64
  %t3679 = alloca i64
  %t3687 = alloca i64
  %t3690 = alloca i64
  %t3692 = alloca i64
  %t3695 = alloca i64
  %t3696 = alloca i64
  %t3682 = alloca i64
  %t3700 = alloca i64
  %t3701 = alloca i64
  %t3706 = alloca i64
  %t3714 = alloca i64
  %t3717 = alloca i64
  %t3719 = alloca i64
  %t3722 = alloca i64
  %t3723 = alloca i64
  %t3709 = alloca i64
  %t3727 = alloca i64
  %t3728 = alloca i64
  %t3733 = alloca i64
  %t3741 = alloca i64
  %t3743 = alloca i64
  %t3746 = alloca i64
  %t3748 = alloca i64
  %t3751 = alloca i64
  %t3754 = alloca i64
  %t3755 = alloca i64
  %t3736 = alloca i64
  %t3759 = alloca i64
  %t3762 = alloca i64
  %t3765 = alloca i64
  %t3766 = alloca i64
  store i64 %a104, ptr %t3502
  store i64 %a105, ptr %t3503
  store i64 %a106, ptr %t3504
  %r3505 = load i64, ptr %t3503
  store i64 %r3505, ptr %t3506
  store i64 3, ptr %t3507
  %r3508 = load i64, ptr %t3506
  %r3509 = load i64, ptr %t3507
  %r3510 = icmp eq i64 %r3508, %r3509
  %r3511 = zext i1 %r3510 to i64
  store i64 %r3511, ptr %t3512
  %r3513 = load i64, ptr %t3512
  %r3514 = icmp ne i64 %r3513, 0
  store i64 zeroinitializer, ptr %t3515
  br i1 %r3514, label %L3516, label %L3518
L3516:
  %r3519 = load i64, ptr %t3502
  store i64 %r3519, ptr %t3520
  %r3521 = load i64, ptr %t3520
  %r3522 = load i64, ptr %t3504
  store i64 %r3522, ptr %t3523
  %r3524 = load i64, ptr %t3523
  %r3525 = call i64 @rt_str_push_handle(i64 %r3521,i64 %r3524)
  store i64 %r3525, ptr %t3526
  %r3527 = load i64, ptr %t3526
  ret i64 %r3527
L3528:
  store i64 0, ptr %t3515
  br label %L3518
L3518:
  %r3529 = load i64, ptr %t3503
  store i64 %r3529, ptr %t3530
  store i64 2, ptr %t3531
  %r3532 = load i64, ptr %t3530
  %r3533 = load i64, ptr %t3531
  %r3534 = icmp eq i64 %r3532, %r3533
  %r3535 = zext i1 %r3534 to i64
  store i64 %r3535, ptr %t3536
  %r3537 = load i64, ptr %t3536
  %r3538 = icmp ne i64 %r3537, 0
  store i64 zeroinitializer, ptr %t3539
  br i1 %r3538, label %L3540, label %L3542
L3540:
  %r3543 = load i64, ptr %t3502
  store i64 %r3543, ptr %t3544
  %r3545 = load i64, ptr %t3544
  %r3546 = load i64, ptr %t3504
  store i64 %r3546, ptr %t3547
  %r3548 = load i64, ptr %t3547
  %r3549 = call i64 @rt_str_push_char(i64 %r3545,i64 %r3548)
  store i64 %r3549, ptr %t3550
  %r3551 = load i64, ptr %t3550
  ret i64 %r3551
L3552:
  store i64 0, ptr %t3539
  br label %L3542
L3542:
  %r3553 = load i64, ptr %t3503
  store i64 %r3553, ptr %t3554
  store i64 1, ptr %t3555
  %r3556 = load i64, ptr %t3554
  %r3557 = load i64, ptr %t3555
  %r3558 = icmp eq i64 %r3556, %r3557
  %r3559 = zext i1 %r3558 to i64
  store i64 %r3559, ptr %t3560
  %r3561 = load i64, ptr %t3560
  %r3562 = icmp ne i64 %r3561, 0
  store i64 zeroinitializer, ptr %t3563
  br i1 %r3562, label %L3564, label %L3566
L3564:
  %r3567 = load i64, ptr %t3504
  store i64 %r3567, ptr %t3568
  store i64 0, ptr %t3569
  %r3570 = load i64, ptr %t3568
  %r3571 = load i64, ptr %t3569
  %r3572 = icmp ne i64 %r3570, %r3571
  %r3573 = zext i1 %r3572 to i64
  store i64 %r3573, ptr %t3574
  %r3575 = load i64, ptr %t3574
  %r3576 = icmp ne i64 %r3575, 0
  store i64 zeroinitializer, ptr %t3577
  br i1 %r3576, label %L3578, label %L3579
L3578:
  %r3581 = load i64, ptr %t3502
  store i64 %r3581, ptr %t3582
  %r3583 = load i64, ptr %t3582
  store i64 116, ptr %t3584
  %r3585 = load i64, ptr %t3584
  %r3586 = call i64 @rt_str_push_byte(i64 %r3583,i64 %r3585)
  store i64 %r3586, ptr %t3587
  %r3588 = load i64, ptr %t3502
  store i64 %r3588, ptr %t3589
  %r3590 = load i64, ptr %t3589
  store i64 114, ptr %t3591
  %r3592 = load i64, ptr %t3591
  %r3593 = call i64 @rt_str_push_byte(i64 %r3590,i64 %r3592)
  store i64 %r3593, ptr %t3594
  %r3595 = load i64, ptr %t3502
  store i64 %r3595, ptr %t3596
  %r3597 = load i64, ptr %t3596
  store i64 117, ptr %t3598
  %r3599 = load i64, ptr %t3598
  %r3600 = call i64 @rt_str_push_byte(i64 %r3597,i64 %r3599)
  store i64 %r3600, ptr %t3601
  %r3602 = load i64, ptr %t3502
  store i64 %r3602, ptr %t3603
  %r3604 = load i64, ptr %t3603
  store i64 101, ptr %t3605
  %r3606 = load i64, ptr %t3605
  %r3607 = call i64 @rt_str_push_byte(i64 %r3604,i64 %r3606)
  store i64 %r3607, ptr %t3608
  store i64 0, ptr %t3577
  br label %L3580
L3579:
  %r3609 = load i64, ptr %t3502
  store i64 %r3609, ptr %t3610
  %r3611 = load i64, ptr %t3610
  store i64 102, ptr %t3612
  %r3613 = load i64, ptr %t3612
  %r3614 = call i64 @rt_str_push_byte(i64 %r3611,i64 %r3613)
  store i64 %r3614, ptr %t3615
  %r3616 = load i64, ptr %t3502
  store i64 %r3616, ptr %t3617
  %r3618 = load i64, ptr %t3617
  store i64 97, ptr %t3619
  %r3620 = load i64, ptr %t3619
  %r3621 = call i64 @rt_str_push_byte(i64 %r3618,i64 %r3620)
  store i64 %r3621, ptr %t3622
  %r3623 = load i64, ptr %t3502
  store i64 %r3623, ptr %t3624
  %r3625 = load i64, ptr %t3624
  store i64 108, ptr %t3626
  %r3627 = load i64, ptr %t3626
  %r3628 = call i64 @rt_str_push_byte(i64 %r3625,i64 %r3627)
  store i64 %r3628, ptr %t3629
  %r3630 = load i64, ptr %t3502
  store i64 %r3630, ptr %t3631
  %r3632 = load i64, ptr %t3631
  store i64 115, ptr %t3633
  %r3634 = load i64, ptr %t3633
  %r3635 = call i64 @rt_str_push_byte(i64 %r3632,i64 %r3634)
  store i64 %r3635, ptr %t3636
  %r3637 = load i64, ptr %t3502
  store i64 %r3637, ptr %t3638
  %r3639 = load i64, ptr %t3638
  store i64 101, ptr %t3640
  %r3641 = load i64, ptr %t3640
  %r3642 = call i64 @rt_str_push_byte(i64 %r3639,i64 %r3641)
  store i64 %r3642, ptr %t3643
  store i64 0, ptr %t3577
  br label %L3580
L3580:
  store i64 0, ptr %t3644
  %r3645 = load i64, ptr %t3644
  ret i64 %r3645
L3646:
  store i64 0, ptr %t3563
  br label %L3566
L3566:
  %r3647 = load i64, ptr %t3503
  store i64 %r3647, ptr %t3648
  store i64 111, ptr %t3649
  %r3650 = load i64, ptr %t3648
  %r3651 = load i64, ptr %t3649
  %r3652 = icmp eq i64 %r3650, %r3651
  %r3653 = zext i1 %r3652 to i64
  store i64 %r3653, ptr %t3654
  %r3655 = load i64, ptr %t3654
  %r3656 = icmp ne i64 %r3655, 0
  store i64 zeroinitializer, ptr %t3657
  br i1 %r3656, label %L3658, label %L3660
L3658:
  %r3661 = load i64, ptr %t3502
  store i64 %r3661, ptr %t3662
  %r3663 = load i64, ptr %t3662
  %r3664 = load i64, ptr %t3504
  store i64 %r3664, ptr %t3665
  %r3666 = load i64, ptr %t3665
  %r3667 = call i64 @rt_push_digits_unsigned(i64 %r3663,i64 %r3666)
  store i64 %r3667, ptr %t3668
  store i64 0, ptr %t3669
  %r3670 = load i64, ptr %t3669
  ret i64 %r3670
L3671:
  store i64 0, ptr %t3657
  br label %L3660
L3660:
  %r3672 = load i64, ptr %t3503
  store i64 %r3672, ptr %t3673
  store i64 112, ptr %t3674
  %r3675 = load i64, ptr %t3673
  %r3676 = load i64, ptr %t3674
  %r3677 = icmp eq i64 %r3675, %r3676
  %r3678 = zext i1 %r3677 to i64
  store i64 %r3678, ptr %t3679
  %r3680 = load i64, ptr %t3679
  %r3681 = icmp ne i64 %r3680, 0
  store i64 zeroinitializer, ptr %t3682
  br i1 %r3681, label %L3683, label %L3685
L3683:
  %r3686 = load i64, ptr %t3502
  store i64 %r3686, ptr %t3687
  %r3688 = load i64, ptr %t3687
  %r3689 = load i64, ptr %t3504
  store i64 %r3689, ptr %t3690
  %r3691 = load i64, ptr %t3690
  store i64 1, ptr %t3692
  %r3693 = load i64, ptr %t3692
  %r3694 = call i64 @rt_push_float(i64 %r3688,i64 %r3691,i64 %r3693)
  store i64 %r3694, ptr %t3695
  store i64 0, ptr %t3696
  %r3697 = load i64, ptr %t3696
  ret i64 %r3697
L3698:
  store i64 0, ptr %t3682
  br label %L3685
L3685:
  %r3699 = load i64, ptr %t3503
  store i64 %r3699, ptr %t3700
  store i64 113, ptr %t3701
  %r3702 = load i64, ptr %t3700
  %r3703 = load i64, ptr %t3701
  %r3704 = icmp eq i64 %r3702, %r3703
  %r3705 = zext i1 %r3704 to i64
  store i64 %r3705, ptr %t3706
  %r3707 = load i64, ptr %t3706
  %r3708 = icmp ne i64 %r3707, 0
  store i64 zeroinitializer, ptr %t3709
  br i1 %r3708, label %L3710, label %L3712
L3710:
  %r3713 = load i64, ptr %t3502
  store i64 %r3713, ptr %t3714
  %r3715 = load i64, ptr %t3714
  %r3716 = load i64, ptr %t3504
  store i64 %r3716, ptr %t3717
  %r3718 = load i64, ptr %t3717
  store i64 0, ptr %t3719
  %r3720 = load i64, ptr %t3719
  %r3721 = call i64 @rt_push_float(i64 %r3715,i64 %r3718,i64 %r3720)
  store i64 %r3721, ptr %t3722
  store i64 0, ptr %t3723
  %r3724 = load i64, ptr %t3723
  ret i64 %r3724
L3725:
  store i64 0, ptr %t3709
  br label %L3712
L3712:
  %r3726 = load i64, ptr %t3504
  store i64 %r3726, ptr %t3727
  store i64 0, ptr %t3728
  %r3729 = load i64, ptr %t3727
  %r3730 = load i64, ptr %t3728
  %r3731 = icmp slt i64 %r3729, %r3730
  %r3732 = zext i1 %r3731 to i64
  store i64 %r3732, ptr %t3733
  %r3734 = load i64, ptr %t3733
  %r3735 = icmp ne i64 %r3734, 0
  store i64 zeroinitializer, ptr %t3736
  br i1 %r3735, label %L3737, label %L3739
L3737:
  %r3740 = load i64, ptr %t3502
  store i64 %r3740, ptr %t3741
  %r3742 = load i64, ptr %t3741
  store i64 45, ptr %t3743
  %r3744 = load i64, ptr %t3743
  %r3745 = call i64 @rt_str_push_byte(i64 %r3742,i64 %r3744)
  store i64 %r3745, ptr %t3746
  %r3747 = load i64, ptr %t3502
  store i64 %r3747, ptr %t3748
  %r3749 = load i64, ptr %t3748
  %r3750 = load i64, ptr %t3504
  store i64 %r3750, ptr %t3751
  %r3752 = load i64, ptr %t3751
  %r3753 = call i64 @rt_push_digits_neg(i64 %r3749,i64 %r3752)
  store i64 %r3753, ptr %t3754
  store i64 0, ptr %t3755
  %r3756 = load i64, ptr %t3755
  ret i64 %r3756
L3757:
  store i64 0, ptr %t3736
  br label %L3739
L3739:
  %r3758 = load i64, ptr %t3502
  store i64 %r3758, ptr %t3759
  %r3760 = load i64, ptr %t3759
  %r3761 = load i64, ptr %t3504
  store i64 %r3761, ptr %t3762
  %r3763 = load i64, ptr %t3762
  %r3764 = call i64 @rt_push_digits(i64 %r3760,i64 %r3763)
  store i64 %r3764, ptr %t3765
  store i64 0, ptr %t3766
  %r3767 = load i64, ptr %t3766
  ret i64 %r3767
}
define i64 @rt_str_equal(i64 %a107,i64 %a108) {
entry:
  %t3768 = alloca i64
  %t3769 = alloca i64
  %t3771 = alloca i64
  %t3774 = alloca i64
  %t3776 = alloca i64
  %t3778 = alloca i64
  %t3781 = alloca i64
  %t3783 = alloca i64
  %t3785 = alloca i64
  %t3788 = alloca i64
  %t3790 = alloca i64
  %t3792 = alloca i64
  %t3794 = alloca i64
  %t3797 = alloca i64
  %t3802 = alloca i64
  %t3809 = alloca i64
  %t3805 = alloca i64
  %t3813 = alloca i64
  %t3814 = alloca i64
  %t3819 = alloca i64
  %t3826 = alloca i64
  %t3822 = alloca i64
  %t3830 = alloca i64
  %t3831 = alloca i64
  %t3835 = alloca i64
  %t3838 = alloca i64
  %t3841 = alloca i64
  %t3842 = alloca i64
  %t3846 = alloca i64
  %t3849 = alloca i64
  %t3852 = alloca i64
  %t3859 = alloca i64
  %t3861 = alloca i64
  %t3863 = alloca i64
  %t3864 = alloca i64
  %t3869 = alloca i64
  %t3876 = alloca i64
  %t3872 = alloca i64
  %t3879 = alloca i64
  store i64 %a107, ptr %t3768
  store i64 %a108, ptr %t3769
  %r3770 = load i64, ptr %t3768
  store i64 %r3770, ptr %t3771
  %r3772 = load i64, ptr %t3771
  %r3773 = call i64 @rt_sv_obj(i64 %r3772)
  store i64 %r3773, ptr %t3774
  %r3775 = load i64, ptr %t3774
  store i64 %r3775, ptr %t3776
  %r3777 = load i64, ptr %t3769
  store i64 %r3777, ptr %t3778
  %r3779 = load i64, ptr %t3778
  %r3780 = call i64 @rt_sv_obj(i64 %r3779)
  store i64 %r3780, ptr %t3781
  %r3782 = load i64, ptr %t3781
  store i64 %r3782, ptr %t3783
  %r3784 = load i64, ptr %t3776
  store i64 %r3784, ptr %t3785
  %r3786 = load i64, ptr %t3785
  %r3787 = call i64 @rt_peek(i64 %r3786)
  store i64 %r3787, ptr %t3788
  %r3789 = load i64, ptr %t3788
  store i64 %r3789, ptr %t3790
  %r3791 = load i64, ptr %t3790
  store i64 %r3791, ptr %t3792
  %r3793 = load i64, ptr %t3783
  store i64 %r3793, ptr %t3794
  %r3795 = load i64, ptr %t3794
  %r3796 = call i64 @rt_peek(i64 %r3795)
  store i64 %r3796, ptr %t3797
  %r3798 = load i64, ptr %t3792
  %r3799 = load i64, ptr %t3797
  %r3800 = icmp ne i64 %r3798, %r3799
  %r3801 = zext i1 %r3800 to i64
  store i64 %r3801, ptr %t3802
  %r3803 = load i64, ptr %t3802
  %r3804 = icmp ne i64 %r3803, 0
  store i64 zeroinitializer, ptr %t3805
  br i1 %r3804, label %L3806, label %L3808
L3806:
  store i64 0, ptr %t3809
  %r3810 = load i64, ptr %t3809
  ret i64 %r3810
L3811:
  store i64 0, ptr %t3805
  br label %L3808
L3808:
  %r3812 = load i64, ptr %t3790
  store i64 %r3812, ptr %t3813
  store i64 0, ptr %t3814
  %r3815 = load i64, ptr %t3813
  %r3816 = load i64, ptr %t3814
  %r3817 = icmp eq i64 %r3815, %r3816
  %r3818 = zext i1 %r3817 to i64
  store i64 %r3818, ptr %t3819
  %r3820 = load i64, ptr %t3819
  %r3821 = icmp ne i64 %r3820, 0
  store i64 zeroinitializer, ptr %t3822
  br i1 %r3821, label %L3823, label %L3825
L3823:
  store i64 1, ptr %t3826
  %r3827 = load i64, ptr %t3826
  ret i64 %r3827
L3828:
  store i64 0, ptr %t3822
  br label %L3825
L3825:
  %r3829 = load i64, ptr %t3776
  store i64 %r3829, ptr %t3830
  store i64 16, ptr %t3831
  %r3832 = load i64, ptr %t3830
  %r3833 = load i64, ptr %t3831
  %r3834 = call i64 @rt_wadd(i64 %r3832, i64 %r3833, i64 7)
  store i64 %r3834, ptr %t3835
  %r3836 = load i64, ptr %t3835
  %r3837 = call i64 @rt_peek(i64 %r3836)
  store i64 %r3837, ptr %t3838
  %r3839 = load i64, ptr %t3838
  %r3840 = load i64, ptr %t3783
  store i64 %r3840, ptr %t3841
  store i64 16, ptr %t3842
  %r3843 = load i64, ptr %t3841
  %r3844 = load i64, ptr %t3842
  %r3845 = call i64 @rt_wadd(i64 %r3843, i64 %r3844, i64 7)
  store i64 %r3845, ptr %t3846
  %r3847 = load i64, ptr %t3846
  %r3848 = call i64 @rt_peek(i64 %r3847)
  store i64 %r3848, ptr %t3849
  %r3850 = load i64, ptr %t3849
  %r3851 = load i64, ptr %t3790
  store i64 %r3851, ptr %t3852
  %r3853 = load i64, ptr %t3852
  %r3854 = load i64, ptr %t3838
  %r3855 = load i64, ptr %t3849
  %r3856 = load i64, ptr %t3852
  %r3857 = call i32 @memcmp(i64 %r3854, i64 %r3855, i64 %r3856)
  %r3858 = sext i32 %r3857 to i64
  store i64 %r3858, ptr %t3859
  %r3860 = load i64, ptr %t3859
  store i64 %r3860, ptr %t3861
  %r3862 = load i64, ptr %t3861
  store i64 %r3862, ptr %t3863
  store i64 0, ptr %t3864
  %r3865 = load i64, ptr %t3863
  %r3866 = load i64, ptr %t3864
  %r3867 = icmp eq i64 %r3865, %r3866
  %r3868 = zext i1 %r3867 to i64
  store i64 %r3868, ptr %t3869
  %r3870 = load i64, ptr %t3869
  %r3871 = icmp ne i64 %r3870, 0
  store i64 zeroinitializer, ptr %t3872
  br i1 %r3871, label %L3873, label %L3875
L3873:
  store i64 1, ptr %t3876
  %r3877 = load i64, ptr %t3876
  ret i64 %r3877
L3878:
  store i64 0, ptr %t3872
  br label %L3875
L3875:
  store i64 0, ptr %t3879
  %r3880 = load i64, ptr %t3879
  ret i64 %r3880
}
define i64 @rt_str_say(i64 %a109) {
entry:
  %t3881 = alloca i64
  %t3883 = alloca i64
  %t3886 = alloca i64
  %t3888 = alloca i64
  %t3890 = alloca i64
  %t3893 = alloca i64
  %t3895 = alloca i64
  %t3897 = alloca i64
  %t3899 = alloca i64
  %t3902 = alloca i64
  %t3905 = alloca i64
  %t3907 = alloca i64
  %t3908 = alloca i64
  %t3910 = alloca i64
  %t3915 = alloca i64
  %t3917 = alloca i64
  %t3922 = alloca i64
  %t3926 = alloca i64
  %t3928 = alloca i64
  %t3932 = alloca i64
  %t3935 = alloca i64
  %t3938 = alloca i64
  %t3939 = alloca i64
  %t3943 = alloca i64
  %t3945 = alloca i64
  %t3948 = alloca i64
  %t3949 = alloca i64
  store i64 %a109, ptr %t3881
  %r3882 = load i64, ptr %t3881
  store i64 %r3882, ptr %t3883
  %r3884 = load i64, ptr %t3883
  %r3885 = call i64 @rt_sv_obj(i64 %r3884)
  store i64 %r3885, ptr %t3886
  %r3887 = load i64, ptr %t3886
  store i64 %r3887, ptr %t3888
  %r3889 = load i64, ptr %t3888
  store i64 %r3889, ptr %t3890
  %r3891 = load i64, ptr %t3890
  %r3892 = call i64 @rt_peek(i64 %r3891)
  store i64 %r3892, ptr %t3893
  %r3894 = load i64, ptr %t3893
  store i64 %r3894, ptr %t3895
  %r3896 = load i64, ptr %t3888
  store i64 %r3896, ptr %t3897
  %r3898 = load i64, ptr %t3897
  store i64 2, ptr %t3899
  %r3900 = load i64, ptr %t3899
  %r3901 = call i64 @rt_at(i64 %r3898,i64 %r3900)
  store i64 %r3901, ptr %t3902
  %r3903 = load i64, ptr %t3902
  %r3904 = call i64 @rt_peek(i64 %r3903)
  store i64 %r3904, ptr %t3905
  %r3906 = load i64, ptr %t3905
  store i64 %r3906, ptr %t3907
  store i64 0, ptr %t3908
  %r3909 = load i64, ptr %t3908
  store i64 %r3909, ptr %t3910
  br label %L3911
L3911:
  %r3914 = load i64, ptr %t3910
  store i64 %r3914, ptr %t3915
  %r3916 = load i64, ptr %t3895
  store i64 %r3916, ptr %t3917
  %r3918 = load i64, ptr %t3915
  %r3919 = load i64, ptr %t3917
  %r3920 = icmp slt i64 %r3918, %r3919
  %r3921 = zext i1 %r3920 to i64
  store i64 %r3921, ptr %t3922
  %r3923 = load i64, ptr %t3922
  %r3924 = icmp ne i64 %r3923, 0
  br i1 %r3924, label %L3912, label %L3913
L3912:
  %r3925 = load i64, ptr %t3907
  store i64 %r3925, ptr %t3926
  %r3927 = load i64, ptr %t3910
  store i64 %r3927, ptr %t3928
  %r3929 = load i64, ptr %t3926
  %r3930 = load i64, ptr %t3928
  %r3931 = call i64 @rt_wadd(i64 %r3929, i64 %r3930, i64 7)
  store i64 %r3931, ptr %t3932
  %r3933 = load i64, ptr %t3932
  %r3934 = call i64 @rt_peek8(i64 %r3933)
  store i64 %r3934, ptr %t3935
  %r3936 = load i64, ptr %t3935
  %r3937 = call i64 @rt_out(i64 %r3936)
  store i64 %r3937, ptr %t3938
  store i64 1, ptr %t3939
  %r3940 = load i64, ptr %t3910
  %r3941 = load i64, ptr %t3939
  %r3942 = call i64 @rt_wadd(i64 %r3940, i64 %r3941, i64 7)
  store i64 %r3942, ptr %t3943
  %r3944 = load i64, ptr %t3943
  store i64 %r3944, ptr %t3910
  br label %L3911
L3913:
  store i64 10, ptr %t3945
  %r3946 = load i64, ptr %t3945
  %r3947 = call i64 @rt_out(i64 %r3946)
  store i64 %r3947, ptr %t3948
  store i64 0, ptr %t3949
  %r3950 = load i64, ptr %t3949
  ret i64 %r3950
}
define i64 @rt_display(i64 %a110,i64 %a111) {
entry:
  %t3951 = alloca i64
  %t3952 = alloca i64
  %t3954 = alloca i64
  %t3956 = alloca i64
  %t3958 = alloca i64
  %t3961 = alloca i64
  %t3964 = alloca i64
  %t3967 = alloca i64
  %t3969 = alloca i64
  %t3972 = alloca i64
  %t3974 = alloca i64
  %t3977 = alloca i64
  %t3978 = alloca i64
  store i64 %a110, ptr %t3951
  store i64 %a111, ptr %t3952
  %r3953 = call i64 @rt_str_new()
  store i64 %r3953, ptr %t3954
  %r3955 = load i64, ptr %t3954
  store i64 %r3955, ptr %t3956
  %r3957 = load i64, ptr %t3956
  store i64 %r3957, ptr %t3958
  %r3959 = load i64, ptr %t3958
  %r3960 = load i64, ptr %t3952
  store i64 %r3960, ptr %t3961
  %r3962 = load i64, ptr %t3961
  %r3963 = load i64, ptr %t3951
  store i64 %r3963, ptr %t3964
  %r3965 = load i64, ptr %t3964
  %r3966 = call i64 @rt_str_push_value(i64 %r3959,i64 %r3962,i64 %r3965)
  store i64 %r3966, ptr %t3967
  %r3968 = load i64, ptr %t3956
  store i64 %r3968, ptr %t3969
  %r3970 = load i64, ptr %t3969
  %r3971 = call i64 @rt_str_say(i64 %r3970)
  store i64 %r3971, ptr %t3972
  %r3973 = load i64, ptr %t3956
  store i64 %r3973, ptr %t3974
  %r3975 = load i64, ptr %t3974
  %r3976 = call i64 @rt_str_free(i64 %r3975)
  store i64 %r3976, ptr %t3977
  store i64 0, ptr %t3978
  %r3979 = load i64, ptr %t3978
  ret i64 %r3979
}
define i64 @rt_v_slot(i64 %a112) {
entry:
  %t3980 = alloca i64
  %t3981 = alloca i64
  %t3984 = alloca i64
  %t3987 = alloca i64
  %t3989 = alloca i64
  %t3992 = alloca i64
  store i64 %a112, ptr %t3980
  store i64 5, ptr %t3981
  %r3982 = load i64, ptr %t3981
  %r3983 = call i64 @rt_st(i64 %r3982)
  store i64 %r3983, ptr %t3984
  %r3985 = load i64, ptr %t3984
  %r3986 = load i64, ptr %t3980
  store i64 %r3986, ptr %t3987
  %r3988 = load i64, ptr %t3987
  store i64 32, ptr %t3989
  %r3990 = load i64, ptr %t3989
  %r3991 = call i64 @rt_slot(i64 %r3985,i64 %r3988,i64 %r3990)
  store i64 %r3991, ptr %t3992
  %r3993 = load i64, ptr %t3992
  ret i64 %r3993
}
define i64 @rt_vec_new() {
entry:
  %t3994 = alloca i64
  %t3996 = alloca i64
  %t3999 = alloca i64
  %t4000 = alloca i64
  %t4004 = alloca i64
  %t4007 = alloca i64
  %t4008 = alloca i64
  %t4011 = alloca i64
  %t4012 = alloca i64
  %t4016 = alloca i64
  %t4018 = alloca i64
  %t4020 = alloca i64
  %t4021 = alloca i64
  %t4026 = alloca i64
  %t4034 = alloca i64
  %t4037 = alloca i64
  %t4039 = alloca i64
  %t4040 = alloca i64
  %t4043 = alloca i64
  %t4046 = alloca i64
  %t4047 = alloca i64
  %t4051 = alloca i64
  %t4054 = alloca i64
  %t4056 = alloca i64
  %t4058 = alloca i64
  %t4061 = alloca i64
  %t4063 = alloca i64
  %t4065 = alloca i64
  %t4068 = alloca i64
  %t4070 = alloca i64
  %t4073 = alloca i64
  %t4075 = alloca i64
  %t4077 = alloca i64
  %t4080 = alloca i64
  %t4082 = alloca i64
  %t4085 = alloca i64
  %t4087 = alloca i64
  %t4089 = alloca i64
  %t4092 = alloca i64
  %t4094 = alloca i64
  %t4097 = alloca i64
  %t4099 = alloca i64
  %t4029 = alloca i64
  %t4102 = alloca i64
  %t4105 = alloca i64
  %t4106 = alloca i64
  %t4109 = alloca i64
  %t4114 = alloca i64
  %t4121 = alloca i64
  %t4124 = alloca i64
  %t4125 = alloca i64
  %t4129 = alloca i64
  %t4131 = alloca i64
  %t4132 = alloca i64
  %t4135 = alloca i64
  %t4136 = alloca i64
  %t4141 = alloca i64
  %t4148 = alloca i64
  %t4144 = alloca i64
  %t4151 = alloca i64
  %t4153 = alloca i64
  %t4154 = alloca i64
  %t4158 = alloca i64
  %t4163 = alloca i64
  %t4171 = alloca i64
  %t4166 = alloca i64
  %t4172 = alloca i64
  %t4174 = alloca i64
  %t4177 = alloca i64
  %t4180 = alloca i64
  %t4181 = alloca i64
  %t4185 = alloca i64
  %t4188 = alloca i64
  %t4191 = alloca i64
  %t4192 = alloca i64
  %t4195 = alloca i64
  %t4198 = alloca i64
  %t4117 = alloca i64
  %t4199 = alloca i64
  %t4202 = alloca i64
  %t4204 = alloca i64
  %t4206 = alloca i64
  %t4209 = alloca i64
  %t4211 = alloca i64
  %t4213 = alloca i64
  %t4215 = alloca i64
  %t4218 = alloca i64
  %t4220 = alloca i64
  %t4222 = alloca i64
  %t4225 = alloca i64
  %t4227 = alloca i64
  %t4230 = alloca i64
  %t4232 = alloca i64
  %t4234 = alloca i64
  %t4237 = alloca i64
  %t4239 = alloca i64
  %t4242 = alloca i64
  %t4244 = alloca i64
  %t4246 = alloca i64
  %t4249 = alloca i64
  %t4251 = alloca i64
  %t4254 = alloca i64
  %t4255 = alloca i64
  %t4258 = alloca i64
  %t4259 = alloca i64
  %t4263 = alloca i64
  %t4266 = alloca i64
  %t4268 = alloca i64
  store i64 9, ptr %t3994
  %r3995 = load i64, ptr %t3994
  store i64 9, ptr %t3996
  %r3997 = load i64, ptr %t3996
  %r3998 = call i64 @rt_st(i64 %r3997)
  store i64 %r3998, ptr %t3999
  store i64 1, ptr %t4000
  %r4001 = load i64, ptr %t3999
  %r4002 = load i64, ptr %t4000
  %r4003 = call i64 @rt_wadd(i64 %r4001, i64 %r4002, i64 7)
  store i64 %r4003, ptr %t4004
  %r4005 = load i64, ptr %t4004
  %r4006 = call i64 @rt_set_st(i64 %r3995,i64 %r4005)
  store i64 %r4006, ptr %t4007
  store i64 8, ptr %t4008
  %r4009 = load i64, ptr %t4008
  %r4010 = call i64 @rt_st(i64 %r4009)
  store i64 %r4010, ptr %t4011
  store i64 1, ptr %t4012
  %r4013 = load i64, ptr %t4011
  %r4014 = load i64, ptr %t4012
  %r4015 = call i64 @rt_wsub(i64 %r4013, i64 %r4014, i64 7)
  store i64 %r4015, ptr %t4016
  %r4017 = load i64, ptr %t4016
  store i64 %r4017, ptr %t4018
  %r4019 = load i64, ptr %t4018
  store i64 %r4019, ptr %t4020
  store i64 0, ptr %t4021
  %r4022 = load i64, ptr %t4020
  %r4023 = load i64, ptr %t4021
  %r4024 = icmp sge i64 %r4022, %r4023
  %r4025 = zext i1 %r4024 to i64
  store i64 %r4025, ptr %t4026
  %r4027 = load i64, ptr %t4026
  %r4028 = icmp ne i64 %r4027, 0
  store i64 zeroinitializer, ptr %t4029
  br i1 %r4028, label %L4030, label %L4032
L4030:
  %r4033 = load i64, ptr %t4018
  store i64 %r4033, ptr %t4034
  %r4035 = load i64, ptr %t4034
  %r4036 = call i64 @rt_v_slot(i64 %r4035)
  store i64 %r4036, ptr %t4037
  %r4038 = load i64, ptr %t4037
  store i64 %r4038, ptr %t4039
  store i64 8, ptr %t4040
  %r4041 = load i64, ptr %t4040
  %r4042 = load i64, ptr %t4039
  store i64 %r4042, ptr %t4043
  %r4044 = load i64, ptr %t4043
  %r4045 = call i64 @rt_peek(i64 %r4044)
  store i64 %r4045, ptr %t4046
  store i64 1, ptr %t4047
  %r4048 = load i64, ptr %t4046
  %r4049 = load i64, ptr %t4047
  %r4050 = call i64 @rt_wadd(i64 %r4048, i64 %r4049, i64 7)
  store i64 %r4050, ptr %t4051
  %r4052 = load i64, ptr %t4051
  %r4053 = call i64 @rt_set_st(i64 %r4041,i64 %r4052)
  store i64 %r4053, ptr %t4054
  %r4055 = load i64, ptr %t4039
  store i64 %r4055, ptr %t4056
  %r4057 = load i64, ptr %t4056
  store i64 0, ptr %t4058
  %r4059 = load i64, ptr %t4058
  %r4060 = call i64 @rt_poke(i64 %r4057,i64 %r4059)
  store i64 %r4060, ptr %t4061
  %r4062 = load i64, ptr %t4039
  store i64 %r4062, ptr %t4063
  %r4064 = load i64, ptr %t4063
  store i64 1, ptr %t4065
  %r4066 = load i64, ptr %t4065
  %r4067 = call i64 @rt_at(i64 %r4064,i64 %r4066)
  store i64 %r4067, ptr %t4068
  %r4069 = load i64, ptr %t4068
  store i64 0, ptr %t4070
  %r4071 = load i64, ptr %t4070
  %r4072 = call i64 @rt_poke(i64 %r4069,i64 %r4071)
  store i64 %r4072, ptr %t4073
  %r4074 = load i64, ptr %t4039
  store i64 %r4074, ptr %t4075
  %r4076 = load i64, ptr %t4075
  store i64 2, ptr %t4077
  %r4078 = load i64, ptr %t4077
  %r4079 = call i64 @rt_at(i64 %r4076,i64 %r4078)
  store i64 %r4079, ptr %t4080
  %r4081 = load i64, ptr %t4080
  store i64 0, ptr %t4082
  %r4083 = load i64, ptr %t4082
  %r4084 = call i64 @rt_poke(i64 %r4081,i64 %r4083)
  store i64 %r4084, ptr %t4085
  %r4086 = load i64, ptr %t4039
  store i64 %r4086, ptr %t4087
  %r4088 = load i64, ptr %t4087
  store i64 3, ptr %t4089
  %r4090 = load i64, ptr %t4089
  %r4091 = call i64 @rt_at(i64 %r4088,i64 %r4090)
  store i64 %r4091, ptr %t4092
  %r4093 = load i64, ptr %t4092
  store i64 0, ptr %t4094
  %r4095 = load i64, ptr %t4094
  %r4096 = call i64 @rt_poke(i64 %r4093,i64 %r4095)
  store i64 %r4096, ptr %t4097
  %r4098 = load i64, ptr %t4018
  store i64 %r4098, ptr %t4099
  %r4100 = load i64, ptr %t4099
  ret i64 %r4100
L4101:
  store i64 0, ptr %t4029
  br label %L4032
L4032:
  store i64 6, ptr %t4102
  %r4103 = load i64, ptr %t4102
  %r4104 = call i64 @rt_st(i64 %r4103)
  store i64 %r4104, ptr %t4105
  store i64 7, ptr %t4106
  %r4107 = load i64, ptr %t4106
  %r4108 = call i64 @rt_st(i64 %r4107)
  store i64 %r4108, ptr %t4109
  %r4110 = load i64, ptr %t4105
  %r4111 = load i64, ptr %t4109
  %r4112 = icmp eq i64 %r4110, %r4111
  %r4113 = zext i1 %r4112 to i64
  store i64 %r4113, ptr %t4114
  %r4115 = load i64, ptr %t4114
  %r4116 = icmp ne i64 %r4115, 0
  store i64 zeroinitializer, ptr %t4117
  br i1 %r4116, label %L4118, label %L4120
L4118:
  store i64 7, ptr %t4121
  %r4122 = load i64, ptr %t4121
  %r4123 = call i64 @rt_st(i64 %r4122)
  store i64 %r4123, ptr %t4124
  store i64 2, ptr %t4125
  %r4126 = load i64, ptr %t4124
  %r4127 = load i64, ptr %t4125
  %r4128 = call i64 @rt_wmul(i64 %r4126, i64 %r4127, i64 7)
  store i64 %r4128, ptr %t4129
  %r4130 = load i64, ptr %t4129
  store i64 %r4130, ptr %t4131
  store i64 7, ptr %t4132
  %r4133 = load i64, ptr %t4132
  %r4134 = call i64 @rt_st(i64 %r4133)
  store i64 %r4134, ptr %t4135
  store i64 16, ptr %t4136
  %r4137 = load i64, ptr %t4135
  %r4138 = load i64, ptr %t4136
  %r4139 = icmp slt i64 %r4137, %r4138
  %r4140 = zext i1 %r4139 to i64
  store i64 %r4140, ptr %t4141
  %r4142 = load i64, ptr %t4141
  %r4143 = icmp ne i64 %r4142, 0
  store i64 zeroinitializer, ptr %t4144
  br i1 %r4143, label %L4145, label %L4147
L4145:
  store i64 16, ptr %t4148
  %r4149 = load i64, ptr %t4148
  store i64 %r4149, ptr %t4131
  store i64 0, ptr %t4144
  br label %L4147
L4147:
  %r4150 = load i64, ptr %t4131
  store i64 %r4150, ptr %t4151
  %r4152 = call i64 @rt_max_word()
  store i64 %r4152, ptr %t4153
  store i64 32, ptr %t4154
  %r4155 = load i64, ptr %t4153
  %r4156 = load i64, ptr %t4154
  %r4157 = call i64 @rt_wquotient(i64 %r4155, i64 %r4156, i64 7)
  store i64 %r4157, ptr %t4158
  %r4159 = load i64, ptr %t4151
  %r4160 = load i64, ptr %t4158
  %r4161 = icmp sgt i64 %r4159, %r4160
  %r4162 = zext i1 %r4161 to i64
  store i64 %r4162, ptr %t4163
  %r4164 = load i64, ptr %t4163
  %r4165 = icmp ne i64 %r4164, 0
  store i64 zeroinitializer, ptr %t4166
  br i1 %r4165, label %L4167, label %L4169
L4167:
  %r4170 = call i64 @rt_sv_fail()
  store i64 %r4170, ptr %t4171
  store i64 0, ptr %t4166
  br label %L4169
L4169:
  store i64 5, ptr %t4172
  %r4173 = load i64, ptr %t4172
  store i64 5, ptr %t4174
  %r4175 = load i64, ptr %t4174
  %r4176 = call i64 @rt_st(i64 %r4175)
  store i64 %r4176, ptr %t4177
  %r4178 = load i64, ptr %t4177
  %r4179 = load i64, ptr %t4131
  store i64 %r4179, ptr %t4180
  store i64 32, ptr %t4181
  %r4182 = load i64, ptr %t4180
  %r4183 = load i64, ptr %t4181
  %r4184 = call i64 @rt_wmul(i64 %r4182, i64 %r4183, i64 7)
  store i64 %r4184, ptr %t4185
  %r4186 = load i64, ptr %t4185
  %r4187 = call i64 @rt_resize(i64 %r4178,i64 %r4186)
  store i64 %r4187, ptr %t4188
  %r4189 = load i64, ptr %t4188
  %r4190 = call i64 @rt_set_st(i64 %r4173,i64 %r4189)
  store i64 %r4190, ptr %t4191
  store i64 7, ptr %t4192
  %r4193 = load i64, ptr %t4192
  %r4194 = load i64, ptr %t4131
  store i64 %r4194, ptr %t4195
  %r4196 = load i64, ptr %t4195
  %r4197 = call i64 @rt_set_st(i64 %r4193,i64 %r4196)
  store i64 %r4197, ptr %t4198
  store i64 0, ptr %t4117
  br label %L4120
L4120:
  store i64 6, ptr %t4199
  %r4200 = load i64, ptr %t4199
  %r4201 = call i64 @rt_st(i64 %r4200)
  store i64 %r4201, ptr %t4202
  %r4203 = load i64, ptr %t4202
  store i64 %r4203, ptr %t4204
  %r4205 = load i64, ptr %t4204
  store i64 %r4205, ptr %t4206
  %r4207 = load i64, ptr %t4206
  %r4208 = call i64 @rt_v_slot(i64 %r4207)
  store i64 %r4208, ptr %t4209
  %r4210 = load i64, ptr %t4209
  store i64 %r4210, ptr %t4211
  %r4212 = load i64, ptr %t4211
  store i64 %r4212, ptr %t4213
  %r4214 = load i64, ptr %t4213
  store i64 0, ptr %t4215
  %r4216 = load i64, ptr %t4215
  %r4217 = call i64 @rt_poke(i64 %r4214,i64 %r4216)
  store i64 %r4217, ptr %t4218
  %r4219 = load i64, ptr %t4211
  store i64 %r4219, ptr %t4220
  %r4221 = load i64, ptr %t4220
  store i64 1, ptr %t4222
  %r4223 = load i64, ptr %t4222
  %r4224 = call i64 @rt_at(i64 %r4221,i64 %r4223)
  store i64 %r4224, ptr %t4225
  %r4226 = load i64, ptr %t4225
  store i64 0, ptr %t4227
  %r4228 = load i64, ptr %t4227
  %r4229 = call i64 @rt_poke(i64 %r4226,i64 %r4228)
  store i64 %r4229, ptr %t4230
  %r4231 = load i64, ptr %t4211
  store i64 %r4231, ptr %t4232
  %r4233 = load i64, ptr %t4232
  store i64 2, ptr %t4234
  %r4235 = load i64, ptr %t4234
  %r4236 = call i64 @rt_at(i64 %r4233,i64 %r4235)
  store i64 %r4236, ptr %t4237
  %r4238 = load i64, ptr %t4237
  store i64 0, ptr %t4239
  %r4240 = load i64, ptr %t4239
  %r4241 = call i64 @rt_poke(i64 %r4238,i64 %r4240)
  store i64 %r4241, ptr %t4242
  %r4243 = load i64, ptr %t4211
  store i64 %r4243, ptr %t4244
  %r4245 = load i64, ptr %t4244
  store i64 3, ptr %t4246
  %r4247 = load i64, ptr %t4246
  %r4248 = call i64 @rt_at(i64 %r4245,i64 %r4247)
  store i64 %r4248, ptr %t4249
  %r4250 = load i64, ptr %t4249
  store i64 0, ptr %t4251
  %r4252 = load i64, ptr %t4251
  %r4253 = call i64 @rt_poke(i64 %r4250,i64 %r4252)
  store i64 %r4253, ptr %t4254
  store i64 6, ptr %t4255
  %r4256 = load i64, ptr %t4255
  %r4257 = load i64, ptr %t4204
  store i64 %r4257, ptr %t4258
  store i64 1, ptr %t4259
  %r4260 = load i64, ptr %t4258
  %r4261 = load i64, ptr %t4259
  %r4262 = call i64 @rt_wadd(i64 %r4260, i64 %r4261, i64 7)
  store i64 %r4262, ptr %t4263
  %r4264 = load i64, ptr %t4263
  %r4265 = call i64 @rt_set_st(i64 %r4256,i64 %r4264)
  store i64 %r4265, ptr %t4266
  %r4267 = load i64, ptr %t4204
  store i64 %r4267, ptr %t4268
  %r4269 = load i64, ptr %t4268
  ret i64 %r4269
}
define i64 @rt_vec_range() {
entry:
  %t4271 = alloca i64
  %t4273 = alloca i64
  %t4275 = alloca i64
  %r4270 = call i64 @rt_m_prefix()
  store i64 %r4270, ptr %t4271
  %r4272 = call i64 @rt_m_vec_range()
  store i64 %r4272, ptr %t4273
  %r4274 = call i64 @rt_die()
  store i64 %r4274, ptr %t4275
  ret i64 0
}
define i64 @rt_vec_freed() {
entry:
  %t4277 = alloca i64
  %t4279 = alloca i64
  %t4281 = alloca i64
  %r4276 = call i64 @rt_m_prefix()
  store i64 %r4276, ptr %t4277
  %r4278 = call i64 @rt_m_vec_freed()
  store i64 %r4278, ptr %t4279
  %r4280 = call i64 @rt_die()
  store i64 %r4280, ptr %t4281
  ret i64 0
}
define i64 @rt_vec_obj(i64 %a113) {
entry:
  %t4282 = alloca i64
  %t4284 = alloca i64
  %t4285 = alloca i64
  %t4290 = alloca i64
  %t4292 = alloca i64
  %t4298 = alloca i64
  %t4299 = alloca i64
  %t4302 = alloca i64
  %t4307 = alloca i64
  %t4316 = alloca i64
  %t4311 = alloca i64
  %t4318 = alloca i64
  %t4321 = alloca i64
  %t4323 = alloca i64
  %t4325 = alloca i64
  %t4327 = alloca i64
  %t4330 = alloca i64
  %t4333 = alloca i64
  %t4334 = alloca i64
  %t4339 = alloca i64
  %t4347 = alloca i64
  %t4342 = alloca i64
  %t4349 = alloca i64
  store i64 %a113, ptr %t4282
  %r4283 = load i64, ptr %t4282
  store i64 %r4283, ptr %t4284
  store i64 0, ptr %t4285
  %r4286 = load i64, ptr %t4284
  %r4287 = load i64, ptr %t4285
  %r4288 = icmp slt i64 %r4286, %r4287
  %r4289 = zext i1 %r4288 to i64
  store i64 %r4289, ptr %t4290
  %r4291 = load i64, ptr %t4290
  store i64 %r4291, ptr %t4292
  %r4293 = load i64, ptr %t4292
  %r4294 = icmp ne i64 %r4293, 0
  br i1 %r4294, label %L4296, label %L4295
L4295:
  %r4297 = load i64, ptr %t4282
  store i64 %r4297, ptr %t4298
  store i64 6, ptr %t4299
  %r4300 = load i64, ptr %t4299
  %r4301 = call i64 @rt_st(i64 %r4300)
  store i64 %r4301, ptr %t4302
  %r4303 = load i64, ptr %t4298
  %r4304 = load i64, ptr %t4302
  %r4305 = icmp sge i64 %r4303, %r4304
  %r4306 = zext i1 %r4305 to i64
  store i64 %r4306, ptr %t4307
  %r4308 = load i64, ptr %t4307
  store i64 %r4308, ptr %t4292
  br label %L4296
L4296:
  %r4309 = load i64, ptr %t4292
  %r4310 = icmp ne i64 %r4309, 0
  store i64 zeroinitializer, ptr %t4311
  br i1 %r4310, label %L4312, label %L4314
L4312:
  %r4315 = call i64 @rt_vec_range()
  store i64 %r4315, ptr %t4316
  store i64 0, ptr %t4311
  br label %L4314
L4314:
  %r4317 = load i64, ptr %t4282
  store i64 %r4317, ptr %t4318
  %r4319 = load i64, ptr %t4318
  %r4320 = call i64 @rt_v_slot(i64 %r4319)
  store i64 %r4320, ptr %t4321
  %r4322 = load i64, ptr %t4321
  store i64 %r4322, ptr %t4323
  %r4324 = load i64, ptr %t4323
  store i64 %r4324, ptr %t4325
  %r4326 = load i64, ptr %t4325
  store i64 1, ptr %t4327
  %r4328 = load i64, ptr %t4327
  %r4329 = call i64 @rt_at(i64 %r4326,i64 %r4328)
  store i64 %r4329, ptr %t4330
  %r4331 = load i64, ptr %t4330
  %r4332 = call i64 @rt_peek(i64 %r4331)
  store i64 %r4332, ptr %t4333
  store i64 -1, ptr %t4334
  %r4335 = load i64, ptr %t4333
  %r4336 = load i64, ptr %t4334
  %r4337 = icmp eq i64 %r4335, %r4336
  %r4338 = zext i1 %r4337 to i64
  store i64 %r4338, ptr %t4339
  %r4340 = load i64, ptr %t4339
  %r4341 = icmp ne i64 %r4340, 0
  store i64 zeroinitializer, ptr %t4342
  br i1 %r4341, label %L4343, label %L4345
L4343:
  %r4346 = call i64 @rt_vec_freed()
  store i64 %r4346, ptr %t4347
  store i64 0, ptr %t4342
  br label %L4345
L4345:
  %r4348 = load i64, ptr %t4323
  store i64 %r4348, ptr %t4349
  %r4350 = load i64, ptr %t4349
  ret i64 %r4350
}
define i64 @rt_plain(i64 %a114) {
entry:
  %t4351 = alloca i64
  %t4353 = alloca i64
  %t4354 = alloca i64
  %t4359 = alloca i64
  %t4361 = alloca i64
  %t4367 = alloca i64
  %t4368 = alloca i64
  %t4373 = alloca i64
  store i64 %a114, ptr %t4351
  %r4352 = load i64, ptr %t4351
  store i64 %r4352, ptr %t4353
  store i64 3, ptr %t4354
  %r4355 = load i64, ptr %t4353
  %r4356 = load i64, ptr %t4354
  %r4357 = icmp ne i64 %r4355, %r4356
  %r4358 = zext i1 %r4357 to i64
  store i64 %r4358, ptr %t4359
  %r4360 = load i64, ptr %t4359
  store i64 %r4360, ptr %t4361
  %r4362 = load i64, ptr %t4361
  %r4363 = icmp ne i64 %r4362, 0
  br i1 %r4363, label %L4364, label %L4365
L4364:
  %r4366 = load i64, ptr %t4351
  store i64 %r4366, ptr %t4367
  store i64 1000, ptr %t4368
  %r4369 = load i64, ptr %t4367
  %r4370 = load i64, ptr %t4368
  %r4371 = icmp slt i64 %r4369, %r4370
  %r4372 = zext i1 %r4371 to i64
  store i64 %r4372, ptr %t4373
  %r4374 = load i64, ptr %t4373
  store i64 %r4374, ptr %t4361
  br label %L4365
L4365:
  %r4375 = load i64, ptr %t4361
  ret i64 %r4375
}
define i64 @rt_vec_drop_elem(i64 %a115,i64 %a116) {
entry:
  %t4376 = alloca i64
  %t4377 = alloca i64
  %t4379 = alloca i64
  %t4380 = alloca i64
  %t4385 = alloca i64
  %t4393 = alloca i64
  %t4396 = alloca i64
  %t4398 = alloca i64
  %t4399 = alloca i64
  %t4404 = alloca i64
  %t4412 = alloca i64
  %t4415 = alloca i64
  %t4417 = alloca i64
  %t4418 = alloca i64
  %t4423 = alloca i64
  %t4430 = alloca i64
  %t4433 = alloca i64
  %t4434 = alloca i64
  %t4439 = alloca i64
  %t4447 = alloca i64
  %t4449 = alloca i64
  %t4451 = alloca i64
  %t4442 = alloca i64
  %t4452 = alloca i64
  %t4455 = alloca i64
  %t4458 = alloca i64
  %t4461 = alloca i64
  %t4426 = alloca i64
  %t4407 = alloca i64
  %t4388 = alloca i64
  store i64 %a115, ptr %t4376
  store i64 %a116, ptr %t4377
  %r4378 = load i64, ptr %t4376
  store i64 %r4378, ptr %t4379
  store i64 3, ptr %t4380
  %r4381 = load i64, ptr %t4379
  %r4382 = load i64, ptr %t4380
  %r4383 = icmp eq i64 %r4381, %r4382
  %r4384 = zext i1 %r4383 to i64
  store i64 %r4384, ptr %t4385
  %r4386 = load i64, ptr %t4385
  %r4387 = icmp ne i64 %r4386, 0
  store i64 zeroinitializer, ptr %t4388
  br i1 %r4387, label %L4389, label %L4390
L4389:
  %r4392 = load i64, ptr %t4377
  store i64 %r4392, ptr %t4393
  %r4394 = load i64, ptr %t4393
  %r4395 = call i64 @rt_str_free(i64 %r4394)
  store i64 %r4395, ptr %t4396
  store i64 0, ptr %t4388
  br label %L4391
L4390:
  %r4397 = load i64, ptr %t4376
  store i64 %r4397, ptr %t4398
  store i64 1000000, ptr %t4399
  %r4400 = load i64, ptr %t4398
  %r4401 = load i64, ptr %t4399
  %r4402 = icmp sge i64 %r4400, %r4401
  %r4403 = zext i1 %r4402 to i64
  store i64 %r4403, ptr %t4404
  %r4405 = load i64, ptr %t4404
  %r4406 = icmp ne i64 %r4405, 0
  store i64 zeroinitializer, ptr %t4407
  br i1 %r4406, label %L4408, label %L4409
L4408:
  %r4411 = load i64, ptr %t4377
  store i64 %r4411, ptr %t4412
  %r4413 = load i64, ptr %t4412
  %r4414 = call i64 @rt_vec_free(i64 %r4413)
  store i64 %r4414, ptr %t4415
  store i64 0, ptr %t4407
  br label %L4410
L4409:
  %r4416 = load i64, ptr %t4376
  store i64 %r4416, ptr %t4417
  store i64 1000, ptr %t4418
  %r4419 = load i64, ptr %t4417
  %r4420 = load i64, ptr %t4418
  %r4421 = icmp sge i64 %r4419, %r4420
  %r4422 = zext i1 %r4421 to i64
  store i64 %r4422, ptr %t4423
  %r4424 = load i64, ptr %t4423
  %r4425 = icmp ne i64 %r4424, 0
  store i64 zeroinitializer, ptr %t4426
  br i1 %r4425, label %L4427, label %L4429
L4427:
  store i64 12, ptr %t4430
  %r4431 = load i64, ptr %t4430
  %r4432 = call i64 @rt_st(i64 %r4431)
  store i64 %r4432, ptr %t4433
  store i64 0, ptr %t4434
  %r4435 = load i64, ptr %t4433
  %r4436 = load i64, ptr %t4434
  %r4437 = icmp eq i64 %r4435, %r4436
  %r4438 = zext i1 %r4437 to i64
  store i64 %r4438, ptr %t4439
  %r4440 = load i64, ptr %t4439
  %r4441 = icmp ne i64 %r4440, 0
  store i64 zeroinitializer, ptr %t4442
  br i1 %r4441, label %L4443, label %L4445
L4443:
  %r4446 = call i64 @rt_m_prefix()
  store i64 %r4446, ptr %t4447
  %r4448 = call i64 @rt_m_drop_hook()
  store i64 %r4448, ptr %t4449
  %r4450 = call i64 @rt_die()
  store i64 %r4450, ptr %t4451
  store i64 0, ptr %t4442
  br label %L4445
L4445:
  store i64 12, ptr %t4452
  %r4453 = load i64, ptr %t4452
  %r4454 = call i64 @rt_st(i64 %r4453)
  store i64 %r4454, ptr %t4455
  %r4456 = load i64, ptr %t4455
  %r4457 = load i64, ptr %t4376
  store i64 %r4457, ptr %t4458
  %r4459 = load i64, ptr %t4458
  %r4460 = load i64, ptr %t4377
  store i64 %r4460, ptr %t4461
  %r4462 = load i64, ptr %t4461
  %r4463 = load i64, ptr %t4455
  %r4464 = load i64, ptr %t4458
  %r4465 = load i64, ptr %t4461
  call void @tr_call2v(i64 %r4463, i64 %r4464, i64 %r4465)
  store i64 0, ptr %t4426
  br label %L4429
L4429:
  %r4466 = load i64, ptr %t4426
  store i64 %r4466, ptr %t4407
  br label %L4410
L4410:
  %r4467 = load i64, ptr %t4407
  store i64 %r4467, ptr %t4388
  br label %L4391
L4391:
  %r4468 = load i64, ptr %t4388
  ret i64 %r4468
}
define i64 @rt_vec_copy_elem(i64 %a117,i64 %a118) {
entry:
  %t4469 = alloca i64
  %t4470 = alloca i64
  %t4472 = alloca i64
  %t4473 = alloca i64
  %t4478 = alloca i64
  %t4486 = alloca i64
  %t4489 = alloca i64
  %t4481 = alloca i64
  %t4493 = alloca i64
  %t4494 = alloca i64
  %t4499 = alloca i64
  %t4507 = alloca i64
  %t4510 = alloca i64
  %t4502 = alloca i64
  %t4514 = alloca i64
  %t4515 = alloca i64
  %t4520 = alloca i64
  %t4527 = alloca i64
  %t4530 = alloca i64
  %t4531 = alloca i64
  %t4536 = alloca i64
  %t4544 = alloca i64
  %t4546 = alloca i64
  %t4548 = alloca i64
  %t4539 = alloca i64
  %t4549 = alloca i64
  %t4552 = alloca i64
  %t4555 = alloca i64
  %t4558 = alloca i64
  %t4564 = alloca i64
  %t4523 = alloca i64
  %t4568 = alloca i64
  store i64 %a117, ptr %t4469
  store i64 %a118, ptr %t4470
  %r4471 = load i64, ptr %t4469
  store i64 %r4471, ptr %t4472
  store i64 3, ptr %t4473
  %r4474 = load i64, ptr %t4472
  %r4475 = load i64, ptr %t4473
  %r4476 = icmp eq i64 %r4474, %r4475
  %r4477 = zext i1 %r4476 to i64
  store i64 %r4477, ptr %t4478
  %r4479 = load i64, ptr %t4478
  %r4480 = icmp ne i64 %r4479, 0
  store i64 zeroinitializer, ptr %t4481
  br i1 %r4480, label %L4482, label %L4484
L4482:
  %r4485 = load i64, ptr %t4470
  store i64 %r4485, ptr %t4486
  %r4487 = load i64, ptr %t4486
  %r4488 = call i64 @rt_str_copy(i64 %r4487)
  store i64 %r4488, ptr %t4489
  %r4490 = load i64, ptr %t4489
  ret i64 %r4490
L4491:
  store i64 0, ptr %t4481
  br label %L4484
L4484:
  %r4492 = load i64, ptr %t4469
  store i64 %r4492, ptr %t4493
  store i64 1000000, ptr %t4494
  %r4495 = load i64, ptr %t4493
  %r4496 = load i64, ptr %t4494
  %r4497 = icmp sge i64 %r4495, %r4496
  %r4498 = zext i1 %r4497 to i64
  store i64 %r4498, ptr %t4499
  %r4500 = load i64, ptr %t4499
  %r4501 = icmp ne i64 %r4500, 0
  store i64 zeroinitializer, ptr %t4502
  br i1 %r4501, label %L4503, label %L4505
L4503:
  %r4506 = load i64, ptr %t4470
  store i64 %r4506, ptr %t4507
  %r4508 = load i64, ptr %t4507
  %r4509 = call i64 @rt_vec_copy(i64 %r4508)
  store i64 %r4509, ptr %t4510
  %r4511 = load i64, ptr %t4510
  ret i64 %r4511
L4512:
  store i64 0, ptr %t4502
  br label %L4505
L4505:
  %r4513 = load i64, ptr %t4469
  store i64 %r4513, ptr %t4514
  store i64 1000, ptr %t4515
  %r4516 = load i64, ptr %t4514
  %r4517 = load i64, ptr %t4515
  %r4518 = icmp sge i64 %r4516, %r4517
  %r4519 = zext i1 %r4518 to i64
  store i64 %r4519, ptr %t4520
  %r4521 = load i64, ptr %t4520
  %r4522 = icmp ne i64 %r4521, 0
  store i64 zeroinitializer, ptr %t4523
  br i1 %r4522, label %L4524, label %L4526
L4524:
  store i64 11, ptr %t4527
  %r4528 = load i64, ptr %t4527
  %r4529 = call i64 @rt_st(i64 %r4528)
  store i64 %r4529, ptr %t4530
  store i64 0, ptr %t4531
  %r4532 = load i64, ptr %t4530
  %r4533 = load i64, ptr %t4531
  %r4534 = icmp eq i64 %r4532, %r4533
  %r4535 = zext i1 %r4534 to i64
  store i64 %r4535, ptr %t4536
  %r4537 = load i64, ptr %t4536
  %r4538 = icmp ne i64 %r4537, 0
  store i64 zeroinitializer, ptr %t4539
  br i1 %r4538, label %L4540, label %L4542
L4540:
  %r4543 = call i64 @rt_m_prefix()
  store i64 %r4543, ptr %t4544
  %r4545 = call i64 @rt_m_copy_hook()
  store i64 %r4545, ptr %t4546
  %r4547 = call i64 @rt_die()
  store i64 %r4547, ptr %t4548
  store i64 0, ptr %t4539
  br label %L4542
L4542:
  store i64 11, ptr %t4549
  %r4550 = load i64, ptr %t4549
  %r4551 = call i64 @rt_st(i64 %r4550)
  store i64 %r4551, ptr %t4552
  %r4553 = load i64, ptr %t4552
  %r4554 = load i64, ptr %t4469
  store i64 %r4554, ptr %t4555
  %r4556 = load i64, ptr %t4555
  %r4557 = load i64, ptr %t4470
  store i64 %r4557, ptr %t4558
  %r4559 = load i64, ptr %t4558
  %r4560 = load i64, ptr %t4552
  %r4561 = load i64, ptr %t4555
  %r4562 = load i64, ptr %t4558
  %r4563 = call i64 @tr_call2(i64 %r4560, i64 %r4561, i64 %r4562)
  store i64 %r4563, ptr %t4564
  %r4565 = load i64, ptr %t4564
  ret i64 %r4565
L4566:
  store i64 0, ptr %t4523
  br label %L4526
L4526:
  %r4567 = load i64, ptr %t4470
  store i64 %r4567, ptr %t4568
  %r4569 = load i64, ptr %t4568
  ret i64 %r4569
}
define i64 @rt_vec_free(i64 %a119) {
entry:
  %t4570 = alloca i64
  %t4572 = alloca i64
  %t4573 = alloca i64
  %t4578 = alloca i64
  %t4585 = alloca i64
  %t4581 = alloca i64
  %t4589 = alloca i64
  %t4592 = alloca i64
  %t4594 = alloca i64
  %t4596 = alloca i64
  %t4599 = alloca i64
  %t4601 = alloca i64
  %t4603 = alloca i64
  %t4605 = alloca i64
  %t4608 = alloca i64
  %t4611 = alloca i64
  %t4613 = alloca i64
  %t4614 = alloca i64
  %t4616 = alloca i64
  %t4618 = alloca i64
  %t4621 = alloca i64
  %t4629 = alloca i64
  %t4624 = alloca i64
  %t4635 = alloca i64
  %t4637 = alloca i64
  %t4642 = alloca i64
  %t4646 = alloca i64
  %t4649 = alloca i64
  %t4652 = alloca i64
  %t4654 = alloca i64
  %t4657 = alloca i64
  %t4660 = alloca i64
  %t4663 = alloca i64
  %t4666 = alloca i64
  %t4669 = alloca i64
  %t4672 = alloca i64
  %t4673 = alloca i64
  %t4677 = alloca i64
  %t4680 = alloca i64
  %t4683 = alloca i64
  %t4685 = alloca i64
  %t4687 = alloca i64
  %t4689 = alloca i64
  %t4692 = alloca i64
  %t4695 = alloca i64
  %t4699 = alloca i64
  %t4701 = alloca i64
  %t4704 = alloca i64
  %t4706 = alloca i64
  %t4709 = alloca i64
  %t4711 = alloca i64
  %t4713 = alloca i64
  %t4716 = alloca i64
  %t4718 = alloca i64
  %t4721 = alloca i64
  %t4723 = alloca i64
  %t4725 = alloca i64
  %t4728 = alloca i64
  %t4729 = alloca i64
  %t4733 = alloca i64
  %t4736 = alloca i64
  %t4737 = alloca i64
  %t4740 = alloca i64
  %t4741 = alloca i64
  %t4745 = alloca i64
  %t4748 = alloca i64
  %t4749 = alloca i64
  %t4751 = alloca i64
  %t4754 = alloca i64
  %t4755 = alloca i64
  %t4759 = alloca i64
  %t4762 = alloca i64
  %t4763 = alloca i64
  store i64 %a119, ptr %t4570
  %r4571 = load i64, ptr %t4570
  store i64 %r4571, ptr %t4572
  store i64 -1, ptr %t4573
  %r4574 = load i64, ptr %t4572
  %r4575 = load i64, ptr %t4573
  %r4576 = icmp eq i64 %r4574, %r4575
  %r4577 = zext i1 %r4576 to i64
  store i64 %r4577, ptr %t4578
  %r4579 = load i64, ptr %t4578
  %r4580 = icmp ne i64 %r4579, 0
  store i64 zeroinitializer, ptr %t4581
  br i1 %r4580, label %L4582, label %L4584
L4582:
  store i64 0, ptr %t4585
  %r4586 = load i64, ptr %t4585
  ret i64 %r4586
L4587:
  store i64 0, ptr %t4581
  br label %L4584
L4584:
  %r4588 = load i64, ptr %t4570
  store i64 %r4588, ptr %t4589
  %r4590 = load i64, ptr %t4589
  %r4591 = call i64 @rt_vec_obj(i64 %r4590)
  store i64 %r4591, ptr %t4592
  %r4593 = load i64, ptr %t4592
  store i64 %r4593, ptr %t4594
  %r4595 = load i64, ptr %t4594
  store i64 %r4595, ptr %t4596
  %r4597 = load i64, ptr %t4596
  %r4598 = call i64 @rt_peek(i64 %r4597)
  store i64 %r4598, ptr %t4599
  %r4600 = load i64, ptr %t4599
  store i64 %r4600, ptr %t4601
  %r4602 = load i64, ptr %t4594
  store i64 %r4602, ptr %t4603
  %r4604 = load i64, ptr %t4603
  store i64 3, ptr %t4605
  %r4606 = load i64, ptr %t4605
  %r4607 = call i64 @rt_at(i64 %r4604,i64 %r4606)
  store i64 %r4607, ptr %t4608
  %r4609 = load i64, ptr %t4608
  %r4610 = call i64 @rt_peek(i64 %r4609)
  store i64 %r4610, ptr %t4611
  %r4612 = load i64, ptr %t4611
  store i64 %r4612, ptr %t4613
  store i64 0, ptr %t4614
  %r4615 = load i64, ptr %t4614
  store i64 %r4615, ptr %t4616
  %r4617 = load i64, ptr %t4613
  store i64 %r4617, ptr %t4618
  %r4619 = load i64, ptr %t4618
  %r4620 = call i64 @rt_plain(i64 %r4619)
  store i64 %r4620, ptr %t4621
  %r4622 = load i64, ptr %t4621
  %r4623 = icmp ne i64 %r4622, 0
  store i64 zeroinitializer, ptr %t4624
  br i1 %r4623, label %L4625, label %L4627
L4625:
  %r4628 = load i64, ptr %t4601
  store i64 %r4628, ptr %t4629
  %r4630 = load i64, ptr %t4629
  store i64 %r4630, ptr %t4616
  store i64 0, ptr %t4624
  br label %L4627
L4627:
  br label %L4631
L4631:
  %r4634 = load i64, ptr %t4616
  store i64 %r4634, ptr %t4635
  %r4636 = load i64, ptr %t4601
  store i64 %r4636, ptr %t4637
  %r4638 = load i64, ptr %t4635
  %r4639 = load i64, ptr %t4637
  %r4640 = icmp slt i64 %r4638, %r4639
  %r4641 = zext i1 %r4640 to i64
  store i64 %r4641, ptr %t4642
  %r4643 = load i64, ptr %t4642
  %r4644 = icmp ne i64 %r4643, 0
  br i1 %r4644, label %L4632, label %L4633
L4632:
  %r4645 = load i64, ptr %t4613
  store i64 %r4645, ptr %t4646
  %r4647 = load i64, ptr %t4646
  %r4648 = load i64, ptr %t4570
  store i64 %r4648, ptr %t4649
  %r4650 = load i64, ptr %t4649
  %r4651 = call i64 @rt_v_slot(i64 %r4650)
  store i64 %r4651, ptr %t4652
  %r4653 = load i64, ptr %t4652
  store i64 2, ptr %t4654
  %r4655 = load i64, ptr %t4654
  %r4656 = call i64 @rt_at(i64 %r4653,i64 %r4655)
  store i64 %r4656, ptr %t4657
  %r4658 = load i64, ptr %t4657
  %r4659 = call i64 @rt_peek(i64 %r4658)
  store i64 %r4659, ptr %t4660
  %r4661 = load i64, ptr %t4660
  %r4662 = load i64, ptr %t4616
  store i64 %r4662, ptr %t4663
  %r4664 = load i64, ptr %t4663
  %r4665 = call i64 @rt_at(i64 %r4661,i64 %r4664)
  store i64 %r4665, ptr %t4666
  %r4667 = load i64, ptr %t4666
  %r4668 = call i64 @rt_peek(i64 %r4667)
  store i64 %r4668, ptr %t4669
  %r4670 = load i64, ptr %t4669
  %r4671 = call i64 @rt_vec_drop_elem(i64 %r4647,i64 %r4670)
  store i64 %r4671, ptr %t4672
  store i64 1, ptr %t4673
  %r4674 = load i64, ptr %t4616
  %r4675 = load i64, ptr %t4673
  %r4676 = call i64 @rt_wadd(i64 %r4674, i64 %r4675, i64 7)
  store i64 %r4676, ptr %t4677
  %r4678 = load i64, ptr %t4677
  store i64 %r4678, ptr %t4616
  br label %L4631
L4633:
  %r4679 = load i64, ptr %t4570
  store i64 %r4679, ptr %t4680
  %r4681 = load i64, ptr %t4680
  %r4682 = call i64 @rt_v_slot(i64 %r4681)
  store i64 %r4682, ptr %t4683
  %r4684 = load i64, ptr %t4683
  store i64 %r4684, ptr %t4685
  %r4686 = load i64, ptr %t4685
  store i64 %r4686, ptr %t4687
  %r4688 = load i64, ptr %t4687
  store i64 2, ptr %t4689
  %r4690 = load i64, ptr %t4689
  %r4691 = call i64 @rt_at(i64 %r4688,i64 %r4690)
  store i64 %r4691, ptr %t4692
  %r4693 = load i64, ptr %t4692
  %r4694 = call i64 @rt_peek(i64 %r4693)
  store i64 %r4694, ptr %t4695
  %r4696 = load i64, ptr %t4695
  %r4697 = load i64, ptr %t4695
  call void @free(i64 %r4697)
  %r4698 = load i64, ptr %t4685
  store i64 %r4698, ptr %t4699
  %r4700 = load i64, ptr %t4699
  store i64 2, ptr %t4701
  %r4702 = load i64, ptr %t4701
  %r4703 = call i64 @rt_at(i64 %r4700,i64 %r4702)
  store i64 %r4703, ptr %t4704
  %r4705 = load i64, ptr %t4704
  store i64 0, ptr %t4706
  %r4707 = load i64, ptr %t4706
  %r4708 = call i64 @rt_poke(i64 %r4705,i64 %r4707)
  store i64 %r4708, ptr %t4709
  %r4710 = load i64, ptr %t4685
  store i64 %r4710, ptr %t4711
  %r4712 = load i64, ptr %t4711
  store i64 1, ptr %t4713
  %r4714 = load i64, ptr %t4713
  %r4715 = call i64 @rt_at(i64 %r4712,i64 %r4714)
  store i64 %r4715, ptr %t4716
  %r4717 = load i64, ptr %t4716
  store i64 -1, ptr %t4718
  %r4719 = load i64, ptr %t4718
  %r4720 = call i64 @rt_poke(i64 %r4717,i64 %r4719)
  store i64 %r4720, ptr %t4721
  %r4722 = load i64, ptr %t4685
  store i64 %r4722, ptr %t4723
  %r4724 = load i64, ptr %t4723
  store i64 8, ptr %t4725
  %r4726 = load i64, ptr %t4725
  %r4727 = call i64 @rt_st(i64 %r4726)
  store i64 %r4727, ptr %t4728
  store i64 1, ptr %t4729
  %r4730 = load i64, ptr %t4728
  %r4731 = load i64, ptr %t4729
  %r4732 = call i64 @rt_wsub(i64 %r4730, i64 %r4731, i64 7)
  store i64 %r4732, ptr %t4733
  %r4734 = load i64, ptr %t4733
  %r4735 = call i64 @rt_poke(i64 %r4724,i64 %r4734)
  store i64 %r4735, ptr %t4736
  store i64 8, ptr %t4737
  %r4738 = load i64, ptr %t4737
  %r4739 = load i64, ptr %t4570
  store i64 %r4739, ptr %t4740
  store i64 1, ptr %t4741
  %r4742 = load i64, ptr %t4740
  %r4743 = load i64, ptr %t4741
  %r4744 = call i64 @rt_wadd(i64 %r4742, i64 %r4743, i64 7)
  store i64 %r4744, ptr %t4745
  %r4746 = load i64, ptr %t4745
  %r4747 = call i64 @rt_set_st(i64 %r4738,i64 %r4746)
  store i64 %r4747, ptr %t4748
  store i64 9, ptr %t4749
  %r4750 = load i64, ptr %t4749
  store i64 9, ptr %t4751
  %r4752 = load i64, ptr %t4751
  %r4753 = call i64 @rt_st(i64 %r4752)
  store i64 %r4753, ptr %t4754
  store i64 1, ptr %t4755
  %r4756 = load i64, ptr %t4754
  %r4757 = load i64, ptr %t4755
  %r4758 = call i64 @rt_wsub(i64 %r4756, i64 %r4757, i64 7)
  store i64 %r4758, ptr %t4759
  %r4760 = load i64, ptr %t4759
  %r4761 = call i64 @rt_set_st(i64 %r4750,i64 %r4760)
  store i64 %r4761, ptr %t4762
  store i64 0, ptr %t4763
  %r4764 = load i64, ptr %t4763
  ret i64 %r4764
}
define i64 @rt_vec_len(i64 %a120) {
entry:
  %t4765 = alloca i64
  %t4767 = alloca i64
  %t4770 = alloca i64
  %t4773 = alloca i64
  store i64 %a120, ptr %t4765
  %r4766 = load i64, ptr %t4765
  store i64 %r4766, ptr %t4767
  %r4768 = load i64, ptr %t4767
  %r4769 = call i64 @rt_vec_obj(i64 %r4768)
  store i64 %r4769, ptr %t4770
  %r4771 = load i64, ptr %t4770
  %r4772 = call i64 @rt_peek(i64 %r4771)
  store i64 %r4772, ptr %t4773
  %r4774 = load i64, ptr %t4773
  ret i64 %r4774
}
define i64 @rt_vec_room(i64 %a121,i64 %a122) {
entry:
  %t4775 = alloca i64
  %t4776 = alloca i64
  %t4778 = alloca i64
  %t4780 = alloca i64
  %t4782 = alloca i64
  %t4785 = alloca i64
  %t4788 = alloca i64
  %t4793 = alloca i64
  %t4801 = alloca i64
  %t4803 = alloca i64
  %t4806 = alloca i64
  %t4809 = alloca i64
  %t4812 = alloca i64
  %t4814 = alloca i64
  %t4817 = alloca i64
  %t4819 = alloca i64
  %t4821 = alloca i64
  %t4823 = alloca i64
  %t4824 = alloca i64
  %t4828 = alloca i64
  %t4833 = alloca i64
  %t4841 = alloca i64
  %t4836 = alloca i64
  %t4843 = alloca i64
  %t4845 = alloca i64
  %t4848 = alloca i64
  %t4851 = alloca i64
  %t4853 = alloca i64
  %t4856 = alloca i64
  %t4859 = alloca i64
  %t4862 = alloca i64
  %t4863 = alloca i64
  %t4867 = alloca i64
  %t4870 = alloca i64
  %t4873 = alloca i64
  %t4875 = alloca i64
  %t4877 = alloca i64
  %t4880 = alloca i64
  %t4883 = alloca i64
  %t4886 = alloca i64
  %t4796 = alloca i64
  store i64 %a121, ptr %t4775
  store i64 %a122, ptr %t4776
  %r4777 = load i64, ptr %t4776
  store i64 %r4777, ptr %t4778
  %r4779 = load i64, ptr %t4775
  store i64 %r4779, ptr %t4780
  %r4781 = load i64, ptr %t4780
  store i64 1, ptr %t4782
  %r4783 = load i64, ptr %t4782
  %r4784 = call i64 @rt_at(i64 %r4781,i64 %r4783)
  store i64 %r4784, ptr %t4785
  %r4786 = load i64, ptr %t4785
  %r4787 = call i64 @rt_peek(i64 %r4786)
  store i64 %r4787, ptr %t4788
  %r4789 = load i64, ptr %t4778
  %r4790 = load i64, ptr %t4788
  %r4791 = icmp sgt i64 %r4789, %r4790
  %r4792 = zext i1 %r4791 to i64
  store i64 %r4792, ptr %t4793
  %r4794 = load i64, ptr %t4793
  %r4795 = icmp ne i64 %r4794, 0
  store i64 zeroinitializer, ptr %t4796
  br i1 %r4795, label %L4797, label %L4799
L4797:
  %r4800 = load i64, ptr %t4775
  store i64 %r4800, ptr %t4801
  %r4802 = load i64, ptr %t4801
  store i64 1, ptr %t4803
  %r4804 = load i64, ptr %t4803
  %r4805 = call i64 @rt_at(i64 %r4802,i64 %r4804)
  store i64 %r4805, ptr %t4806
  %r4807 = load i64, ptr %t4806
  %r4808 = call i64 @rt_peek(i64 %r4807)
  store i64 %r4808, ptr %t4809
  %r4810 = load i64, ptr %t4809
  %r4811 = load i64, ptr %t4776
  store i64 %r4811, ptr %t4812
  %r4813 = load i64, ptr %t4812
  store i64 8, ptr %t4814
  %r4815 = load i64, ptr %t4814
  %r4816 = call i64 @rt_grown_cap(i64 %r4810,i64 %r4813,i64 %r4815)
  store i64 %r4816, ptr %t4817
  %r4818 = load i64, ptr %t4817
  store i64 %r4818, ptr %t4819
  %r4820 = load i64, ptr %t4819
  store i64 %r4820, ptr %t4821
  %r4822 = call i64 @rt_max_word()
  store i64 %r4822, ptr %t4823
  store i64 8, ptr %t4824
  %r4825 = load i64, ptr %t4823
  %r4826 = load i64, ptr %t4824
  %r4827 = call i64 @rt_wquotient(i64 %r4825, i64 %r4826, i64 7)
  store i64 %r4827, ptr %t4828
  %r4829 = load i64, ptr %t4821
  %r4830 = load i64, ptr %t4828
  %r4831 = icmp sgt i64 %r4829, %r4830
  %r4832 = zext i1 %r4831 to i64
  store i64 %r4832, ptr %t4833
  %r4834 = load i64, ptr %t4833
  %r4835 = icmp ne i64 %r4834, 0
  store i64 zeroinitializer, ptr %t4836
  br i1 %r4835, label %L4837, label %L4839
L4837:
  %r4840 = call i64 @rt_sv_fail()
  store i64 %r4840, ptr %t4841
  store i64 0, ptr %t4836
  br label %L4839
L4839:
  %r4842 = load i64, ptr %t4775
  store i64 %r4842, ptr %t4843
  %r4844 = load i64, ptr %t4843
  store i64 2, ptr %t4845
  %r4846 = load i64, ptr %t4845
  %r4847 = call i64 @rt_at(i64 %r4844,i64 %r4846)
  store i64 %r4847, ptr %t4848
  %r4849 = load i64, ptr %t4848
  %r4850 = load i64, ptr %t4775
  store i64 %r4850, ptr %t4851
  %r4852 = load i64, ptr %t4851
  store i64 2, ptr %t4853
  %r4854 = load i64, ptr %t4853
  %r4855 = call i64 @rt_at(i64 %r4852,i64 %r4854)
  store i64 %r4855, ptr %t4856
  %r4857 = load i64, ptr %t4856
  %r4858 = call i64 @rt_peek(i64 %r4857)
  store i64 %r4858, ptr %t4859
  %r4860 = load i64, ptr %t4859
  %r4861 = load i64, ptr %t4819
  store i64 %r4861, ptr %t4862
  store i64 8, ptr %t4863
  %r4864 = load i64, ptr %t4862
  %r4865 = load i64, ptr %t4863
  %r4866 = call i64 @rt_wmul(i64 %r4864, i64 %r4865, i64 7)
  store i64 %r4866, ptr %t4867
  %r4868 = load i64, ptr %t4867
  %r4869 = call i64 @rt_resize(i64 %r4860,i64 %r4868)
  store i64 %r4869, ptr %t4870
  %r4871 = load i64, ptr %t4870
  %r4872 = call i64 @rt_poke(i64 %r4849,i64 %r4871)
  store i64 %r4872, ptr %t4873
  %r4874 = load i64, ptr %t4775
  store i64 %r4874, ptr %t4875
  %r4876 = load i64, ptr %t4875
  store i64 1, ptr %t4877
  %r4878 = load i64, ptr %t4877
  %r4879 = call i64 @rt_at(i64 %r4876,i64 %r4878)
  store i64 %r4879, ptr %t4880
  %r4881 = load i64, ptr %t4880
  %r4882 = load i64, ptr %t4819
  store i64 %r4882, ptr %t4883
  %r4884 = load i64, ptr %t4883
  %r4885 = call i64 @rt_poke(i64 %r4881,i64 %r4884)
  store i64 %r4885, ptr %t4886
  store i64 0, ptr %t4796
  br label %L4799
L4799:
  %r4887 = load i64, ptr %t4796
  ret i64 %r4887
}
define i64 @rt_vec_push(i64 %a123,i64 %a124) {
entry:
  %t4888 = alloca i64
  %t4889 = alloca i64
  %t4891 = alloca i64
  %t4894 = alloca i64
  %t4896 = alloca i64
  %t4898 = alloca i64
  %t4901 = alloca i64
  %t4903 = alloca i64
  %t4905 = alloca i64
  %t4908 = alloca i64
  %t4909 = alloca i64
  %t4913 = alloca i64
  %t4916 = alloca i64
  %t4918 = alloca i64
  %t4920 = alloca i64
  %t4923 = alloca i64
  %t4926 = alloca i64
  %t4929 = alloca i64
  %t4932 = alloca i64
  %t4935 = alloca i64
  %t4938 = alloca i64
  %t4940 = alloca i64
  %t4943 = alloca i64
  %t4944 = alloca i64
  %t4948 = alloca i64
  %t4951 = alloca i64
  %t4952 = alloca i64
  store i64 %a123, ptr %t4888
  store i64 %a124, ptr %t4889
  %r4890 = load i64, ptr %t4888
  store i64 %r4890, ptr %t4891
  %r4892 = load i64, ptr %t4891
  %r4893 = call i64 @rt_vec_obj(i64 %r4892)
  store i64 %r4893, ptr %t4894
  %r4895 = load i64, ptr %t4894
  store i64 %r4895, ptr %t4896
  %r4897 = load i64, ptr %t4896
  store i64 %r4897, ptr %t4898
  %r4899 = load i64, ptr %t4898
  %r4900 = call i64 @rt_peek(i64 %r4899)
  store i64 %r4900, ptr %t4901
  %r4902 = load i64, ptr %t4901
  store i64 %r4902, ptr %t4903
  %r4904 = load i64, ptr %t4896
  store i64 %r4904, ptr %t4905
  %r4906 = load i64, ptr %t4905
  %r4907 = load i64, ptr %t4903
  store i64 %r4907, ptr %t4908
  store i64 1, ptr %t4909
  %r4910 = load i64, ptr %t4908
  %r4911 = load i64, ptr %t4909
  %r4912 = call i64 @rt_wadd(i64 %r4910, i64 %r4911, i64 7)
  store i64 %r4912, ptr %t4913
  %r4914 = load i64, ptr %t4913
  %r4915 = call i64 @rt_vec_room(i64 %r4906,i64 %r4914)
  store i64 %r4915, ptr %t4916
  %r4917 = load i64, ptr %t4896
  store i64 %r4917, ptr %t4918
  %r4919 = load i64, ptr %t4918
  store i64 2, ptr %t4920
  %r4921 = load i64, ptr %t4920
  %r4922 = call i64 @rt_at(i64 %r4919,i64 %r4921)
  store i64 %r4922, ptr %t4923
  %r4924 = load i64, ptr %t4923
  %r4925 = call i64 @rt_peek(i64 %r4924)
  store i64 %r4925, ptr %t4926
  %r4927 = load i64, ptr %t4926
  %r4928 = load i64, ptr %t4903
  store i64 %r4928, ptr %t4929
  %r4930 = load i64, ptr %t4929
  %r4931 = call i64 @rt_at(i64 %r4927,i64 %r4930)
  store i64 %r4931, ptr %t4932
  %r4933 = load i64, ptr %t4932
  %r4934 = load i64, ptr %t4889
  store i64 %r4934, ptr %t4935
  %r4936 = load i64, ptr %t4935
  %r4937 = call i64 @rt_poke(i64 %r4933,i64 %r4936)
  store i64 %r4937, ptr %t4938
  %r4939 = load i64, ptr %t4896
  store i64 %r4939, ptr %t4940
  %r4941 = load i64, ptr %t4940
  %r4942 = load i64, ptr %t4903
  store i64 %r4942, ptr %t4943
  store i64 1, ptr %t4944
  %r4945 = load i64, ptr %t4943
  %r4946 = load i64, ptr %t4944
  %r4947 = call i64 @rt_wadd(i64 %r4945, i64 %r4946, i64 7)
  store i64 %r4947, ptr %t4948
  %r4949 = load i64, ptr %t4948
  %r4950 = call i64 @rt_poke(i64 %r4941,i64 %r4949)
  store i64 %r4950, ptr %t4951
  store i64 0, ptr %t4952
  %r4953 = load i64, ptr %t4952
  ret i64 %r4953
}
define i64 @rt_oob(i64 %a125) {
entry:
  %t4954 = alloca i64
  %t4956 = alloca i64
  %t4958 = alloca i64
  %t4960 = alloca i64
  %t4963 = alloca i64
  %t4965 = alloca i64
  store i64 %a125, ptr %t4954
  %r4955 = call i64 @rt_m_prefix()
  store i64 %r4955, ptr %t4956
  %r4957 = call i64 @rt_m_oob()
  store i64 %r4957, ptr %t4958
  %r4959 = load i64, ptr %t4954
  store i64 %r4959, ptr %t4960
  %r4961 = load i64, ptr %t4960
  %r4962 = call i64 @rt_err_int(i64 %r4961)
  store i64 %r4962, ptr %t4963
  %r4964 = call i64 @rt_die()
  store i64 %r4964, ptr %t4965
  %r4966 = load i64, ptr %t4965
  ret i64 %r4966
}
define i64 @rt_vec_get(i64 %a126,i64 %a127) {
entry:
  %t4967 = alloca i64
  %t4968 = alloca i64
  %t4970 = alloca i64
  %t4973 = alloca i64
  %t4975 = alloca i64
  %t4977 = alloca i64
  %t4978 = alloca i64
  %t4983 = alloca i64
  %t4985 = alloca i64
  %t4991 = alloca i64
  %t4993 = alloca i64
  %t4996 = alloca i64
  %t5001 = alloca i64
  %t5010 = alloca i64
  %t5013 = alloca i64
  %t5016 = alloca i64
  %t5005 = alloca i64
  %t5018 = alloca i64
  %t5020 = alloca i64
  %t5023 = alloca i64
  %t5026 = alloca i64
  %t5029 = alloca i64
  %t5032 = alloca i64
  %t5035 = alloca i64
  store i64 %a126, ptr %t4967
  store i64 %a127, ptr %t4968
  %r4969 = load i64, ptr %t4967
  store i64 %r4969, ptr %t4970
  %r4971 = load i64, ptr %t4970
  %r4972 = call i64 @rt_vec_obj(i64 %r4971)
  store i64 %r4972, ptr %t4973
  %r4974 = load i64, ptr %t4973
  store i64 %r4974, ptr %t4975
  %r4976 = load i64, ptr %t4968
  store i64 %r4976, ptr %t4977
  store i64 0, ptr %t4978
  %r4979 = load i64, ptr %t4977
  %r4980 = load i64, ptr %t4978
  %r4981 = icmp slt i64 %r4979, %r4980
  %r4982 = zext i1 %r4981 to i64
  store i64 %r4982, ptr %t4983
  %r4984 = load i64, ptr %t4983
  store i64 %r4984, ptr %t4985
  %r4986 = load i64, ptr %t4985
  %r4987 = icmp ne i64 %r4986, 0
  br i1 %r4987, label %L4989, label %L4988
L4988:
  %r4990 = load i64, ptr %t4968
  store i64 %r4990, ptr %t4991
  %r4992 = load i64, ptr %t4975
  store i64 %r4992, ptr %t4993
  %r4994 = load i64, ptr %t4993
  %r4995 = call i64 @rt_peek(i64 %r4994)
  store i64 %r4995, ptr %t4996
  %r4997 = load i64, ptr %t4991
  %r4998 = load i64, ptr %t4996
  %r4999 = icmp sge i64 %r4997, %r4998
  %r5000 = zext i1 %r4999 to i64
  store i64 %r5000, ptr %t5001
  %r5002 = load i64, ptr %t5001
  store i64 %r5002, ptr %t4985
  br label %L4989
L4989:
  %r5003 = load i64, ptr %t4985
  %r5004 = icmp ne i64 %r5003, 0
  store i64 zeroinitializer, ptr %t5005
  br i1 %r5004, label %L5006, label %L5008
L5006:
  %r5009 = load i64, ptr %t4975
  store i64 %r5009, ptr %t5010
  %r5011 = load i64, ptr %t5010
  %r5012 = call i64 @rt_peek(i64 %r5011)
  store i64 %r5012, ptr %t5013
  %r5014 = load i64, ptr %t5013
  %r5015 = call i64 @rt_oob(i64 %r5014)
  store i64 %r5015, ptr %t5016
  store i64 0, ptr %t5005
  br label %L5008
L5008:
  %r5017 = load i64, ptr %t4975
  store i64 %r5017, ptr %t5018
  %r5019 = load i64, ptr %t5018
  store i64 2, ptr %t5020
  %r5021 = load i64, ptr %t5020
  %r5022 = call i64 @rt_at(i64 %r5019,i64 %r5021)
  store i64 %r5022, ptr %t5023
  %r5024 = load i64, ptr %t5023
  %r5025 = call i64 @rt_peek(i64 %r5024)
  store i64 %r5025, ptr %t5026
  %r5027 = load i64, ptr %t5026
  %r5028 = load i64, ptr %t4968
  store i64 %r5028, ptr %t5029
  %r5030 = load i64, ptr %t5029
  %r5031 = call i64 @rt_at(i64 %r5027,i64 %r5030)
  store i64 %r5031, ptr %t5032
  %r5033 = load i64, ptr %t5032
  %r5034 = call i64 @rt_peek(i64 %r5033)
  store i64 %r5034, ptr %t5035
  %r5036 = load i64, ptr %t5035
  ret i64 %r5036
}
define i64 @rt_vec_set(i64 %a128,i64 %a129,i64 %a130) {
entry:
  %t5037 = alloca i64
  %t5038 = alloca i64
  %t5039 = alloca i64
  %t5041 = alloca i64
  %t5044 = alloca i64
  %t5046 = alloca i64
  %t5048 = alloca i64
  %t5049 = alloca i64
  %t5054 = alloca i64
  %t5056 = alloca i64
  %t5062 = alloca i64
  %t5064 = alloca i64
  %t5067 = alloca i64
  %t5072 = alloca i64
  %t5081 = alloca i64
  %t5084 = alloca i64
  %t5087 = alloca i64
  %t5076 = alloca i64
  %t5089 = alloca i64
  %t5091 = alloca i64
  %t5094 = alloca i64
  %t5097 = alloca i64
  %t5100 = alloca i64
  %t5103 = alloca i64
  %t5106 = alloca i64
  %t5109 = alloca i64
  %t5110 = alloca i64
  store i64 %a128, ptr %t5037
  store i64 %a129, ptr %t5038
  store i64 %a130, ptr %t5039
  %r5040 = load i64, ptr %t5037
  store i64 %r5040, ptr %t5041
  %r5042 = load i64, ptr %t5041
  %r5043 = call i64 @rt_vec_obj(i64 %r5042)
  store i64 %r5043, ptr %t5044
  %r5045 = load i64, ptr %t5044
  store i64 %r5045, ptr %t5046
  %r5047 = load i64, ptr %t5038
  store i64 %r5047, ptr %t5048
  store i64 0, ptr %t5049
  %r5050 = load i64, ptr %t5048
  %r5051 = load i64, ptr %t5049
  %r5052 = icmp slt i64 %r5050, %r5051
  %r5053 = zext i1 %r5052 to i64
  store i64 %r5053, ptr %t5054
  %r5055 = load i64, ptr %t5054
  store i64 %r5055, ptr %t5056
  %r5057 = load i64, ptr %t5056
  %r5058 = icmp ne i64 %r5057, 0
  br i1 %r5058, label %L5060, label %L5059
L5059:
  %r5061 = load i64, ptr %t5038
  store i64 %r5061, ptr %t5062
  %r5063 = load i64, ptr %t5046
  store i64 %r5063, ptr %t5064
  %r5065 = load i64, ptr %t5064
  %r5066 = call i64 @rt_peek(i64 %r5065)
  store i64 %r5066, ptr %t5067
  %r5068 = load i64, ptr %t5062
  %r5069 = load i64, ptr %t5067
  %r5070 = icmp sge i64 %r5068, %r5069
  %r5071 = zext i1 %r5070 to i64
  store i64 %r5071, ptr %t5072
  %r5073 = load i64, ptr %t5072
  store i64 %r5073, ptr %t5056
  br label %L5060
L5060:
  %r5074 = load i64, ptr %t5056
  %r5075 = icmp ne i64 %r5074, 0
  store i64 zeroinitializer, ptr %t5076
  br i1 %r5075, label %L5077, label %L5079
L5077:
  %r5080 = load i64, ptr %t5046
  store i64 %r5080, ptr %t5081
  %r5082 = load i64, ptr %t5081
  %r5083 = call i64 @rt_peek(i64 %r5082)
  store i64 %r5083, ptr %t5084
  %r5085 = load i64, ptr %t5084
  %r5086 = call i64 @rt_oob(i64 %r5085)
  store i64 %r5086, ptr %t5087
  store i64 0, ptr %t5076
  br label %L5079
L5079:
  %r5088 = load i64, ptr %t5046
  store i64 %r5088, ptr %t5089
  %r5090 = load i64, ptr %t5089
  store i64 2, ptr %t5091
  %r5092 = load i64, ptr %t5091
  %r5093 = call i64 @rt_at(i64 %r5090,i64 %r5092)
  store i64 %r5093, ptr %t5094
  %r5095 = load i64, ptr %t5094
  %r5096 = call i64 @rt_peek(i64 %r5095)
  store i64 %r5096, ptr %t5097
  %r5098 = load i64, ptr %t5097
  %r5099 = load i64, ptr %t5038
  store i64 %r5099, ptr %t5100
  %r5101 = load i64, ptr %t5100
  %r5102 = call i64 @rt_at(i64 %r5098,i64 %r5101)
  store i64 %r5102, ptr %t5103
  %r5104 = load i64, ptr %t5103
  %r5105 = load i64, ptr %t5039
  store i64 %r5105, ptr %t5106
  %r5107 = load i64, ptr %t5106
  %r5108 = call i64 @rt_poke(i64 %r5104,i64 %r5107)
  store i64 %r5108, ptr %t5109
  store i64 0, ptr %t5110
  %r5111 = load i64, ptr %t5110
  ret i64 %r5111
}
define i64 @rt_vec_pushk(i64 %a131,i64 %a132,i64 %a133) {
entry:
  %t5112 = alloca i64
  %t5113 = alloca i64
  %t5114 = alloca i64
  %t5116 = alloca i64
  %t5119 = alloca i64
  %t5121 = alloca i64
  %t5124 = alloca i64
  %t5127 = alloca i64
  %t5130 = alloca i64
  %t5132 = alloca i64
  %t5135 = alloca i64
  %t5138 = alloca i64
  store i64 %a131, ptr %t5112
  store i64 %a132, ptr %t5113
  store i64 %a133, ptr %t5114
  %r5115 = load i64, ptr %t5112
  store i64 %r5115, ptr %t5116
  %r5117 = load i64, ptr %t5116
  %r5118 = call i64 @rt_vec_obj(i64 %r5117)
  store i64 %r5118, ptr %t5119
  %r5120 = load i64, ptr %t5119
  store i64 3, ptr %t5121
  %r5122 = load i64, ptr %t5121
  %r5123 = call i64 @rt_at(i64 %r5120,i64 %r5122)
  store i64 %r5123, ptr %t5124
  %r5125 = load i64, ptr %t5124
  %r5126 = load i64, ptr %t5114
  store i64 %r5126, ptr %t5127
  %r5128 = load i64, ptr %t5127
  %r5129 = call i64 @rt_poke(i64 %r5125,i64 %r5128)
  store i64 %r5129, ptr %t5130
  %r5131 = load i64, ptr %t5112
  store i64 %r5131, ptr %t5132
  %r5133 = load i64, ptr %t5132
  %r5134 = load i64, ptr %t5113
  store i64 %r5134, ptr %t5135
  %r5136 = load i64, ptr %t5135
  %r5137 = call i64 @rt_vec_push(i64 %r5133,i64 %r5136)
  store i64 %r5137, ptr %t5138
  %r5139 = load i64, ptr %t5138
  ret i64 %r5139
}
define i64 @rt_vec_set_own(i64 %a134,i64 %a135,i64 %a136,i64 %a137) {
entry:
  %t5140 = alloca i64
  %t5141 = alloca i64
  %t5142 = alloca i64
  %t5143 = alloca i64
  %t5145 = alloca i64
  %t5148 = alloca i64
  %t5150 = alloca i64
  %t5152 = alloca i64
  %t5153 = alloca i64
  %t5158 = alloca i64
  %t5160 = alloca i64
  %t5166 = alloca i64
  %t5168 = alloca i64
  %t5171 = alloca i64
  %t5176 = alloca i64
  %t5185 = alloca i64
  %t5188 = alloca i64
  %t5191 = alloca i64
  %t5180 = alloca i64
  %t5193 = alloca i64
  %t5195 = alloca i64
  %t5198 = alloca i64
  %t5201 = alloca i64
  %t5204 = alloca i64
  %t5206 = alloca i64
  %t5208 = alloca i64
  %t5211 = alloca i64
  %t5214 = alloca i64
  %t5217 = alloca i64
  %t5220 = alloca i64
  %t5222 = alloca i64
  %t5224 = alloca i64
  %t5227 = alloca i64
  %t5235 = alloca i64
  %t5238 = alloca i64
  %t5241 = alloca i64
  %t5243 = alloca i64
  %t5246 = alloca i64
  %t5249 = alloca i64
  %t5252 = alloca i64
  %t5230 = alloca i64
  %t5253 = alloca i64
  store i64 %a134, ptr %t5140
  store i64 %a135, ptr %t5141
  store i64 %a136, ptr %t5142
  store i64 %a137, ptr %t5143
  %r5144 = load i64, ptr %t5140
  store i64 %r5144, ptr %t5145
  %r5146 = load i64, ptr %t5145
  %r5147 = call i64 @rt_vec_obj(i64 %r5146)
  store i64 %r5147, ptr %t5148
  %r5149 = load i64, ptr %t5148
  store i64 %r5149, ptr %t5150
  %r5151 = load i64, ptr %t5141
  store i64 %r5151, ptr %t5152
  store i64 0, ptr %t5153
  %r5154 = load i64, ptr %t5152
  %r5155 = load i64, ptr %t5153
  %r5156 = icmp slt i64 %r5154, %r5155
  %r5157 = zext i1 %r5156 to i64
  store i64 %r5157, ptr %t5158
  %r5159 = load i64, ptr %t5158
  store i64 %r5159, ptr %t5160
  %r5161 = load i64, ptr %t5160
  %r5162 = icmp ne i64 %r5161, 0
  br i1 %r5162, label %L5164, label %L5163
L5163:
  %r5165 = load i64, ptr %t5141
  store i64 %r5165, ptr %t5166
  %r5167 = load i64, ptr %t5150
  store i64 %r5167, ptr %t5168
  %r5169 = load i64, ptr %t5168
  %r5170 = call i64 @rt_peek(i64 %r5169)
  store i64 %r5170, ptr %t5171
  %r5172 = load i64, ptr %t5166
  %r5173 = load i64, ptr %t5171
  %r5174 = icmp sge i64 %r5172, %r5173
  %r5175 = zext i1 %r5174 to i64
  store i64 %r5175, ptr %t5176
  %r5177 = load i64, ptr %t5176
  store i64 %r5177, ptr %t5160
  br label %L5164
L5164:
  %r5178 = load i64, ptr %t5160
  %r5179 = icmp ne i64 %r5178, 0
  store i64 zeroinitializer, ptr %t5180
  br i1 %r5179, label %L5181, label %L5183
L5181:
  %r5184 = load i64, ptr %t5150
  store i64 %r5184, ptr %t5185
  %r5186 = load i64, ptr %t5185
  %r5187 = call i64 @rt_peek(i64 %r5186)
  store i64 %r5187, ptr %t5188
  %r5189 = load i64, ptr %t5188
  %r5190 = call i64 @rt_oob(i64 %r5189)
  store i64 %r5190, ptr %t5191
  store i64 0, ptr %t5180
  br label %L5183
L5183:
  %r5192 = load i64, ptr %t5150
  store i64 %r5192, ptr %t5193
  %r5194 = load i64, ptr %t5193
  store i64 3, ptr %t5195
  %r5196 = load i64, ptr %t5195
  %r5197 = call i64 @rt_at(i64 %r5194,i64 %r5196)
  store i64 %r5197, ptr %t5198
  %r5199 = load i64, ptr %t5198
  %r5200 = load i64, ptr %t5143
  store i64 %r5200, ptr %t5201
  %r5202 = load i64, ptr %t5201
  %r5203 = call i64 @rt_poke(i64 %r5199,i64 %r5202)
  store i64 %r5203, ptr %t5204
  %r5205 = load i64, ptr %t5150
  store i64 %r5205, ptr %t5206
  %r5207 = load i64, ptr %t5206
  store i64 2, ptr %t5208
  %r5209 = load i64, ptr %t5208
  %r5210 = call i64 @rt_at(i64 %r5207,i64 %r5209)
  store i64 %r5210, ptr %t5211
  %r5212 = load i64, ptr %t5211
  %r5213 = call i64 @rt_peek(i64 %r5212)
  store i64 %r5213, ptr %t5214
  %r5215 = load i64, ptr %t5214
  %r5216 = load i64, ptr %t5141
  store i64 %r5216, ptr %t5217
  %r5218 = load i64, ptr %t5217
  %r5219 = call i64 @rt_at(i64 %r5215,i64 %r5218)
  store i64 %r5219, ptr %t5220
  %r5221 = load i64, ptr %t5220
  store i64 %r5221, ptr %t5222
  %r5223 = load i64, ptr %t5143
  store i64 %r5223, ptr %t5224
  %r5225 = load i64, ptr %t5224
  %r5226 = call i64 @rt_plain(i64 %r5225)
  store i64 %r5226, ptr %t5227
  %r5228 = load i64, ptr %t5227
  %r5229 = icmp ne i64 %r5228, 0
  store i64 zeroinitializer, ptr %t5230
  br i1 %r5229, label %L5231, label %L5232
L5231:
  %r5234 = load i64, ptr %t5222
  store i64 %r5234, ptr %t5235
  %r5236 = load i64, ptr %t5235
  %r5237 = load i64, ptr %t5142
  store i64 %r5237, ptr %t5238
  %r5239 = load i64, ptr %t5238
  %r5240 = call i64 @rt_poke(i64 %r5236,i64 %r5239)
  store i64 %r5240, ptr %t5241
  store i64 0, ptr %t5230
  br label %L5233
L5232:
  %r5242 = load i64, ptr %t5222
  store i64 %r5242, ptr %t5243
  %r5244 = load i64, ptr %t5243
  %r5245 = load i64, ptr %t5142
  store i64 %r5245, ptr %t5246
  %r5247 = load i64, ptr %t5246
  %r5248 = load i64, ptr %t5143
  store i64 %r5248, ptr %t5249
  %r5250 = load i64, ptr %t5249
  %r5251 = call i64 @rt_vec_replace(i64 %r5244,i64 %r5247,i64 %r5250)
  store i64 %r5251, ptr %t5252
  store i64 0, ptr %t5230
  br label %L5233
L5233:
  store i64 0, ptr %t5253
  %r5254 = load i64, ptr %t5253
  ret i64 %r5254
}
define i64 @rt_vec_replace(i64 %a138,i64 %a139,i64 %a140) {
entry:
  %t5255 = alloca i64
  %t5256 = alloca i64
  %t5257 = alloca i64
  %t5259 = alloca i64
  %t5262 = alloca i64
  %t5264 = alloca i64
  %t5266 = alloca i64
  %t5269 = alloca i64
  %t5272 = alloca i64
  %t5274 = alloca i64
  %t5277 = alloca i64
  %t5280 = alloca i64
  store i64 %a138, ptr %t5255
  store i64 %a139, ptr %t5256
  store i64 %a140, ptr %t5257
  %r5258 = load i64, ptr %t5255
  store i64 %r5258, ptr %t5259
  %r5260 = load i64, ptr %t5259
  %r5261 = call i64 @rt_peek(i64 %r5260)
  store i64 %r5261, ptr %t5262
  %r5263 = load i64, ptr %t5262
  store i64 %r5263, ptr %t5264
  %r5265 = load i64, ptr %t5255
  store i64 %r5265, ptr %t5266
  %r5267 = load i64, ptr %t5266
  %r5268 = load i64, ptr %t5256
  store i64 %r5268, ptr %t5269
  %r5270 = load i64, ptr %t5269
  %r5271 = call i64 @rt_poke(i64 %r5267,i64 %r5270)
  store i64 %r5271, ptr %t5272
  %r5273 = load i64, ptr %t5257
  store i64 %r5273, ptr %t5274
  %r5275 = load i64, ptr %t5274
  %r5276 = load i64, ptr %t5264
  store i64 %r5276, ptr %t5277
  %r5278 = load i64, ptr %t5277
  %r5279 = call i64 @rt_vec_drop_elem(i64 %r5275,i64 %r5278)
  store i64 %r5279, ptr %t5280
  ret i64 0
}
define i64 @rt_vec_repeat(i64 %a141,i64 %a142,i64 %a143,i64 %a144) {
entry:
  %t5281 = alloca i64
  %t5282 = alloca i64
  %t5283 = alloca i64
  %t5284 = alloca i64
  %t5286 = alloca i64
  %t5287 = alloca i64
  %t5292 = alloca i64
  %t5300 = alloca i64
  %t5303 = alloca i64
  %t5306 = alloca i64
  %t5307 = alloca i64
  %t5295 = alloca i64
  %t5311 = alloca i64
  %t5314 = alloca i64
  %t5317 = alloca i64
  %t5320 = alloca i64
  %t5322 = alloca i64
  %t5325 = alloca i64
  %t5327 = alloca i64
  %t5333 = alloca i64
  %t5334 = alloca i64
  %t5339 = alloca i64
  %t5348 = alloca i64
  %t5351 = alloca i64
  %t5353 = alloca i64
  %t5355 = alloca i64
  %t5358 = alloca i64
  %t5360 = alloca i64
  %t5362 = alloca i64
  %t5363 = alloca i64
  %t5367 = alloca i64
  %t5369 = alloca i64
  %t5370 = alloca i64
  %t5374 = alloca i64
  %t5376 = alloca i64
  %t5380 = alloca i64
  %t5385 = alloca i64
  %t5393 = alloca i64
  %t5388 = alloca i64
  %t5395 = alloca i64
  %t5397 = alloca i64
  %t5401 = alloca i64
  %t5402 = alloca i64
  %t5406 = alloca i64
  %t5408 = alloca i64
  %t5410 = alloca i64
  %t5413 = alloca i64
  %t5416 = alloca i64
  %t5418 = alloca i64
  %t5420 = alloca i64
  %t5423 = alloca i64
  %t5426 = alloca i64
  %t5428 = alloca i64
  %t5430 = alloca i64
  %t5432 = alloca i64
  %t5437 = alloca i64
  %t5439 = alloca i64
  %t5444 = alloca i64
  %t5448 = alloca i64
  %t5451 = alloca i64
  %t5454 = alloca i64
  %t5457 = alloca i64
  %t5460 = alloca i64
  %t5461 = alloca i64
  %t5465 = alloca i64
  %t5468 = alloca i64
  %t5471 = alloca i64
  %t5474 = alloca i64
  %t5475 = alloca i64
  %t5343 = alloca i64
  %t5478 = alloca i64
  %t5480 = alloca i64
  %t5485 = alloca i64
  %t5487 = alloca i64
  %t5492 = alloca i64
  %t5496 = alloca i64
  %t5499 = alloca i64
  %t5502 = alloca i64
  %t5505 = alloca i64
  %t5508 = alloca i64
  %t5509 = alloca i64
  %t5513 = alloca i64
  %t5515 = alloca i64
  store i64 %a141, ptr %t5281
  store i64 %a142, ptr %t5282
  store i64 %a143, ptr %t5283
  store i64 %a144, ptr %t5284
  %r5285 = load i64, ptr %t5284
  store i64 %r5285, ptr %t5286
  store i64 0, ptr %t5287
  %r5288 = load i64, ptr %t5286
  %r5289 = load i64, ptr %t5287
  %r5290 = icmp sle i64 %r5288, %r5289
  %r5291 = zext i1 %r5290 to i64
  store i64 %r5291, ptr %t5292
  %r5293 = load i64, ptr %t5292
  %r5294 = icmp ne i64 %r5293, 0
  store i64 zeroinitializer, ptr %t5295
  br i1 %r5294, label %L5296, label %L5298
L5296:
  %r5299 = load i64, ptr %t5283
  store i64 %r5299, ptr %t5300
  %r5301 = load i64, ptr %t5300
  %r5302 = load i64, ptr %t5282
  store i64 %r5302, ptr %t5303
  %r5304 = load i64, ptr %t5303
  %r5305 = call i64 @rt_vec_drop_elem(i64 %r5301,i64 %r5304)
  store i64 %r5305, ptr %t5306
  store i64 0, ptr %t5307
  %r5308 = load i64, ptr %t5307
  ret i64 %r5308
L5309:
  store i64 0, ptr %t5295
  br label %L5298
L5298:
  %r5310 = load i64, ptr %t5281
  store i64 %r5310, ptr %t5311
  %r5312 = load i64, ptr %t5311
  %r5313 = load i64, ptr %t5282
  store i64 %r5313, ptr %t5314
  %r5315 = load i64, ptr %t5314
  %r5316 = load i64, ptr %t5283
  store i64 %r5316, ptr %t5317
  %r5318 = load i64, ptr %t5317
  %r5319 = call i64 @rt_vec_pushk(i64 %r5312,i64 %r5315,i64 %r5318)
  store i64 %r5319, ptr %t5320
  %r5321 = load i64, ptr %t5283
  store i64 %r5321, ptr %t5322
  %r5323 = load i64, ptr %t5322
  %r5324 = call i64 @rt_plain(i64 %r5323)
  store i64 %r5324, ptr %t5325
  %r5326 = load i64, ptr %t5325
  store i64 %r5326, ptr %t5327
  %r5328 = load i64, ptr %t5327
  %r5329 = icmp ne i64 %r5328, 0
  br i1 %r5329, label %L5330, label %L5331
L5330:
  %r5332 = load i64, ptr %t5284
  store i64 %r5332, ptr %t5333
  store i64 1, ptr %t5334
  %r5335 = load i64, ptr %t5333
  %r5336 = load i64, ptr %t5334
  %r5337 = icmp sgt i64 %r5335, %r5336
  %r5338 = zext i1 %r5337 to i64
  store i64 %r5338, ptr %t5339
  %r5340 = load i64, ptr %t5339
  store i64 %r5340, ptr %t5327
  br label %L5331
L5331:
  %r5341 = load i64, ptr %t5327
  %r5342 = icmp ne i64 %r5341, 0
  store i64 zeroinitializer, ptr %t5343
  br i1 %r5342, label %L5344, label %L5346
L5344:
  %r5347 = load i64, ptr %t5281
  store i64 %r5347, ptr %t5348
  %r5349 = load i64, ptr %t5348
  %r5350 = call i64 @rt_vec_obj(i64 %r5349)
  store i64 %r5350, ptr %t5351
  %r5352 = load i64, ptr %t5351
  store i64 %r5352, ptr %t5353
  %r5354 = load i64, ptr %t5353
  store i64 %r5354, ptr %t5355
  %r5356 = load i64, ptr %t5355
  %r5357 = call i64 @rt_peek(i64 %r5356)
  store i64 %r5357, ptr %t5358
  %r5359 = load i64, ptr %t5358
  store i64 %r5359, ptr %t5360
  %r5361 = load i64, ptr %t5284
  store i64 %r5361, ptr %t5362
  store i64 1, ptr %t5363
  %r5364 = load i64, ptr %t5362
  %r5365 = load i64, ptr %t5363
  %r5366 = call i64 @rt_wsub(i64 %r5364, i64 %r5365, i64 7)
  store i64 %r5366, ptr %t5367
  %r5368 = call i64 @rt_max_word()
  store i64 %r5368, ptr %t5369
  store i64 8, ptr %t5370
  %r5371 = load i64, ptr %t5369
  %r5372 = load i64, ptr %t5370
  %r5373 = call i64 @rt_wquotient(i64 %r5371, i64 %r5372, i64 7)
  store i64 %r5373, ptr %t5374
  %r5375 = load i64, ptr %t5360
  store i64 %r5375, ptr %t5376
  %r5377 = load i64, ptr %t5374
  %r5378 = load i64, ptr %t5376
  %r5379 = call i64 @rt_wsub(i64 %r5377, i64 %r5378, i64 7)
  store i64 %r5379, ptr %t5380
  %r5381 = load i64, ptr %t5367
  %r5382 = load i64, ptr %t5380
  %r5383 = icmp sgt i64 %r5381, %r5382
  %r5384 = zext i1 %r5383 to i64
  store i64 %r5384, ptr %t5385
  %r5386 = load i64, ptr %t5385
  %r5387 = icmp ne i64 %r5386, 0
  store i64 zeroinitializer, ptr %t5388
  br i1 %r5387, label %L5389, label %L5391
L5389:
  %r5392 = call i64 @rt_sv_fail()
  store i64 %r5392, ptr %t5393
  store i64 0, ptr %t5388
  br label %L5391
L5391:
  %r5394 = load i64, ptr %t5360
  store i64 %r5394, ptr %t5395
  %r5396 = load i64, ptr %t5284
  store i64 %r5396, ptr %t5397
  %r5398 = load i64, ptr %t5395
  %r5399 = load i64, ptr %t5397
  %r5400 = call i64 @rt_wadd(i64 %r5398, i64 %r5399, i64 7)
  store i64 %r5400, ptr %t5401
  store i64 1, ptr %t5402
  %r5403 = load i64, ptr %t5401
  %r5404 = load i64, ptr %t5402
  %r5405 = call i64 @rt_wsub(i64 %r5403, i64 %r5404, i64 7)
  store i64 %r5405, ptr %t5406
  %r5407 = load i64, ptr %t5406
  store i64 %r5407, ptr %t5408
  %r5409 = load i64, ptr %t5353
  store i64 %r5409, ptr %t5410
  %r5411 = load i64, ptr %t5410
  %r5412 = load i64, ptr %t5408
  store i64 %r5412, ptr %t5413
  %r5414 = load i64, ptr %t5413
  %r5415 = call i64 @rt_vec_room(i64 %r5411,i64 %r5414)
  store i64 %r5415, ptr %t5416
  %r5417 = load i64, ptr %t5353
  store i64 %r5417, ptr %t5418
  %r5419 = load i64, ptr %t5418
  store i64 2, ptr %t5420
  %r5421 = load i64, ptr %t5420
  %r5422 = call i64 @rt_at(i64 %r5419,i64 %r5421)
  store i64 %r5422, ptr %t5423
  %r5424 = load i64, ptr %t5423
  %r5425 = call i64 @rt_peek(i64 %r5424)
  store i64 %r5425, ptr %t5426
  %r5427 = load i64, ptr %t5426
  store i64 %r5427, ptr %t5428
  %r5429 = load i64, ptr %t5360
  store i64 %r5429, ptr %t5430
  %r5431 = load i64, ptr %t5430
  store i64 %r5431, ptr %t5432
  br label %L5433
L5433:
  %r5436 = load i64, ptr %t5432
  store i64 %r5436, ptr %t5437
  %r5438 = load i64, ptr %t5408
  store i64 %r5438, ptr %t5439
  %r5440 = load i64, ptr %t5437
  %r5441 = load i64, ptr %t5439
  %r5442 = icmp slt i64 %r5440, %r5441
  %r5443 = zext i1 %r5442 to i64
  store i64 %r5443, ptr %t5444
  %r5445 = load i64, ptr %t5444
  %r5446 = icmp ne i64 %r5445, 0
  br i1 %r5446, label %L5434, label %L5435
L5434:
  %r5447 = load i64, ptr %t5428
  store i64 %r5447, ptr %t5448
  %r5449 = load i64, ptr %t5448
  %r5450 = load i64, ptr %t5432
  store i64 %r5450, ptr %t5451
  %r5452 = load i64, ptr %t5451
  %r5453 = call i64 @rt_at(i64 %r5449,i64 %r5452)
  store i64 %r5453, ptr %t5454
  %r5455 = load i64, ptr %t5454
  %r5456 = load i64, ptr %t5282
  store i64 %r5456, ptr %t5457
  %r5458 = load i64, ptr %t5457
  %r5459 = call i64 @rt_poke(i64 %r5455,i64 %r5458)
  store i64 %r5459, ptr %t5460
  store i64 1, ptr %t5461
  %r5462 = load i64, ptr %t5432
  %r5463 = load i64, ptr %t5461
  %r5464 = call i64 @rt_wadd(i64 %r5462, i64 %r5463, i64 7)
  store i64 %r5464, ptr %t5465
  %r5466 = load i64, ptr %t5465
  store i64 %r5466, ptr %t5432
  br label %L5433
L5435:
  %r5467 = load i64, ptr %t5353
  store i64 %r5467, ptr %t5468
  %r5469 = load i64, ptr %t5468
  %r5470 = load i64, ptr %t5408
  store i64 %r5470, ptr %t5471
  %r5472 = load i64, ptr %t5471
  %r5473 = call i64 @rt_poke(i64 %r5469,i64 %r5472)
  store i64 %r5473, ptr %t5474
  store i64 0, ptr %t5475
  %r5476 = load i64, ptr %t5475
  ret i64 %r5476
L5477:
  store i64 0, ptr %t5343
  br label %L5346
L5346:
  store i64 1, ptr %t5478
  %r5479 = load i64, ptr %t5478
  store i64 %r5479, ptr %t5480
  br label %L5481
L5481:
  %r5484 = load i64, ptr %t5480
  store i64 %r5484, ptr %t5485
  %r5486 = load i64, ptr %t5284
  store i64 %r5486, ptr %t5487
  %r5488 = load i64, ptr %t5485
  %r5489 = load i64, ptr %t5487
  %r5490 = icmp slt i64 %r5488, %r5489
  %r5491 = zext i1 %r5490 to i64
  store i64 %r5491, ptr %t5492
  %r5493 = load i64, ptr %t5492
  %r5494 = icmp ne i64 %r5493, 0
  br i1 %r5494, label %L5482, label %L5483
L5482:
  %r5495 = load i64, ptr %t5281
  store i64 %r5495, ptr %t5496
  %r5497 = load i64, ptr %t5496
  %r5498 = load i64, ptr %t5283
  store i64 %r5498, ptr %t5499
  %r5500 = load i64, ptr %t5499
  %r5501 = load i64, ptr %t5282
  store i64 %r5501, ptr %t5502
  %r5503 = load i64, ptr %t5502
  %r5504 = call i64 @rt_vec_copy_elem(i64 %r5500,i64 %r5503)
  store i64 %r5504, ptr %t5505
  %r5506 = load i64, ptr %t5505
  %r5507 = call i64 @rt_vec_push(i64 %r5497,i64 %r5506)
  store i64 %r5507, ptr %t5508
  store i64 1, ptr %t5509
  %r5510 = load i64, ptr %t5480
  %r5511 = load i64, ptr %t5509
  %r5512 = call i64 @rt_wadd(i64 %r5510, i64 %r5511, i64 7)
  store i64 %r5512, ptr %t5513
  %r5514 = load i64, ptr %t5513
  store i64 %r5514, ptr %t5480
  br label %L5481
L5483:
  store i64 0, ptr %t5515
  %r5516 = load i64, ptr %t5515
  ret i64 %r5516
}
define i64 @rt_vec_equal(i64 %a145,i64 %a146) {
entry:
  %t5517 = alloca i64
  %t5518 = alloca i64
  %t5520 = alloca i64
  %t5523 = alloca i64
  %t5525 = alloca i64
  %t5527 = alloca i64
  %t5530 = alloca i64
  %t5532 = alloca i64
  %t5534 = alloca i64
  %t5537 = alloca i64
  %t5539 = alloca i64
  %t5541 = alloca i64
  %t5543 = alloca i64
  %t5546 = alloca i64
  %t5551 = alloca i64
  %t5558 = alloca i64
  %t5554 = alloca i64
  %t5562 = alloca i64
  %t5564 = alloca i64
  %t5567 = alloca i64
  %t5570 = alloca i64
  %t5572 = alloca i64
  %t5573 = alloca i64
  %t5575 = alloca i64
  %t5580 = alloca i64
  %t5582 = alloca i64
  %t5587 = alloca i64
  %t5591 = alloca i64
  %t5594 = alloca i64
  %t5596 = alloca i64
  %t5599 = alloca i64
  %t5602 = alloca i64
  %t5605 = alloca i64
  %t5608 = alloca i64
  %t5611 = alloca i64
  %t5613 = alloca i64
  %t5615 = alloca i64
  %t5618 = alloca i64
  %t5620 = alloca i64
  %t5623 = alloca i64
  %t5626 = alloca i64
  %t5629 = alloca i64
  %t5632 = alloca i64
  %t5635 = alloca i64
  %t5637 = alloca i64
  %t5639 = alloca i64
  %t5640 = alloca i64
  %t5645 = alloca i64
  %t5653 = alloca i64
  %t5656 = alloca i64
  %t5659 = alloca i64
  %t5660 = alloca i64
  %t5665 = alloca i64
  %t5672 = alloca i64
  %t5668 = alloca i64
  %t5677 = alloca i64
  %t5679 = alloca i64
  %t5684 = alloca i64
  %t5691 = alloca i64
  %t5687 = alloca i64
  %t5648 = alloca i64
  %t5695 = alloca i64
  %t5699 = alloca i64
  %t5701 = alloca i64
  store i64 %a145, ptr %t5517
  store i64 %a146, ptr %t5518
  %r5519 = load i64, ptr %t5517
  store i64 %r5519, ptr %t5520
  %r5521 = load i64, ptr %t5520
  %r5522 = call i64 @rt_vec_obj(i64 %r5521)
  store i64 %r5522, ptr %t5523
  %r5524 = load i64, ptr %t5523
  store i64 %r5524, ptr %t5525
  %r5526 = load i64, ptr %t5518
  store i64 %r5526, ptr %t5527
  %r5528 = load i64, ptr %t5527
  %r5529 = call i64 @rt_vec_obj(i64 %r5528)
  store i64 %r5529, ptr %t5530
  %r5531 = load i64, ptr %t5530
  store i64 %r5531, ptr %t5532
  %r5533 = load i64, ptr %t5525
  store i64 %r5533, ptr %t5534
  %r5535 = load i64, ptr %t5534
  %r5536 = call i64 @rt_peek(i64 %r5535)
  store i64 %r5536, ptr %t5537
  %r5538 = load i64, ptr %t5537
  store i64 %r5538, ptr %t5539
  %r5540 = load i64, ptr %t5539
  store i64 %r5540, ptr %t5541
  %r5542 = load i64, ptr %t5532
  store i64 %r5542, ptr %t5543
  %r5544 = load i64, ptr %t5543
  %r5545 = call i64 @rt_peek(i64 %r5544)
  store i64 %r5545, ptr %t5546
  %r5547 = load i64, ptr %t5541
  %r5548 = load i64, ptr %t5546
  %r5549 = icmp ne i64 %r5547, %r5548
  %r5550 = zext i1 %r5549 to i64
  store i64 %r5550, ptr %t5551
  %r5552 = load i64, ptr %t5551
  %r5553 = icmp ne i64 %r5552, 0
  store i64 zeroinitializer, ptr %t5554
  br i1 %r5553, label %L5555, label %L5557
L5555:
  store i64 0, ptr %t5558
  %r5559 = load i64, ptr %t5558
  ret i64 %r5559
L5560:
  store i64 0, ptr %t5554
  br label %L5557
L5557:
  %r5561 = load i64, ptr %t5525
  store i64 %r5561, ptr %t5562
  %r5563 = load i64, ptr %t5562
  store i64 3, ptr %t5564
  %r5565 = load i64, ptr %t5564
  %r5566 = call i64 @rt_at(i64 %r5563,i64 %r5565)
  store i64 %r5566, ptr %t5567
  %r5568 = load i64, ptr %t5567
  %r5569 = call i64 @rt_peek(i64 %r5568)
  store i64 %r5569, ptr %t5570
  %r5571 = load i64, ptr %t5570
  store i64 %r5571, ptr %t5572
  store i64 0, ptr %t5573
  %r5574 = load i64, ptr %t5573
  store i64 %r5574, ptr %t5575
  br label %L5576
L5576:
  %r5579 = load i64, ptr %t5575
  store i64 %r5579, ptr %t5580
  %r5581 = load i64, ptr %t5539
  store i64 %r5581, ptr %t5582
  %r5583 = load i64, ptr %t5580
  %r5584 = load i64, ptr %t5582
  %r5585 = icmp slt i64 %r5583, %r5584
  %r5586 = zext i1 %r5585 to i64
  store i64 %r5586, ptr %t5587
  %r5588 = load i64, ptr %t5587
  %r5589 = icmp ne i64 %r5588, 0
  br i1 %r5589, label %L5577, label %L5578
L5577:
  %r5590 = load i64, ptr %t5517
  store i64 %r5590, ptr %t5591
  %r5592 = load i64, ptr %t5591
  %r5593 = call i64 @rt_v_slot(i64 %r5592)
  store i64 %r5593, ptr %t5594
  %r5595 = load i64, ptr %t5594
  store i64 2, ptr %t5596
  %r5597 = load i64, ptr %t5596
  %r5598 = call i64 @rt_at(i64 %r5595,i64 %r5597)
  store i64 %r5598, ptr %t5599
  %r5600 = load i64, ptr %t5599
  %r5601 = call i64 @rt_peek(i64 %r5600)
  store i64 %r5601, ptr %t5602
  %r5603 = load i64, ptr %t5602
  %r5604 = load i64, ptr %t5575
  store i64 %r5604, ptr %t5605
  %r5606 = load i64, ptr %t5605
  %r5607 = call i64 @rt_at(i64 %r5603,i64 %r5606)
  store i64 %r5607, ptr %t5608
  %r5609 = load i64, ptr %t5608
  %r5610 = call i64 @rt_peek(i64 %r5609)
  store i64 %r5610, ptr %t5611
  %r5612 = load i64, ptr %t5611
  store i64 %r5612, ptr %t5613
  %r5614 = load i64, ptr %t5518
  store i64 %r5614, ptr %t5615
  %r5616 = load i64, ptr %t5615
  %r5617 = call i64 @rt_v_slot(i64 %r5616)
  store i64 %r5617, ptr %t5618
  %r5619 = load i64, ptr %t5618
  store i64 2, ptr %t5620
  %r5621 = load i64, ptr %t5620
  %r5622 = call i64 @rt_at(i64 %r5619,i64 %r5621)
  store i64 %r5622, ptr %t5623
  %r5624 = load i64, ptr %t5623
  %r5625 = call i64 @rt_peek(i64 %r5624)
  store i64 %r5625, ptr %t5626
  %r5627 = load i64, ptr %t5626
  %r5628 = load i64, ptr %t5575
  store i64 %r5628, ptr %t5629
  %r5630 = load i64, ptr %t5629
  %r5631 = call i64 @rt_at(i64 %r5627,i64 %r5630)
  store i64 %r5631, ptr %t5632
  %r5633 = load i64, ptr %t5632
  %r5634 = call i64 @rt_peek(i64 %r5633)
  store i64 %r5634, ptr %t5635
  %r5636 = load i64, ptr %t5635
  store i64 %r5636, ptr %t5637
  %r5638 = load i64, ptr %t5572
  store i64 %r5638, ptr %t5639
  store i64 1000000, ptr %t5640
  %r5641 = load i64, ptr %t5639
  %r5642 = load i64, ptr %t5640
  %r5643 = icmp sge i64 %r5641, %r5642
  %r5644 = zext i1 %r5643 to i64
  store i64 %r5644, ptr %t5645
  %r5646 = load i64, ptr %t5645
  %r5647 = icmp ne i64 %r5646, 0
  store i64 zeroinitializer, ptr %t5648
  br i1 %r5647, label %L5649, label %L5650
L5649:
  %r5652 = load i64, ptr %t5613
  store i64 %r5652, ptr %t5653
  %r5654 = load i64, ptr %t5653
  %r5655 = load i64, ptr %t5637
  store i64 %r5655, ptr %t5656
  %r5657 = load i64, ptr %t5656
  %r5658 = call i64 @rt_vec_equal(i64 %r5654,i64 %r5657)
  store i64 %r5658, ptr %t5659
  store i64 0, ptr %t5660
  %r5661 = load i64, ptr %t5659
  %r5662 = load i64, ptr %t5660
  %r5663 = icmp eq i64 %r5661, %r5662
  %r5664 = zext i1 %r5663 to i64
  store i64 %r5664, ptr %t5665
  %r5666 = load i64, ptr %t5665
  %r5667 = icmp ne i64 %r5666, 0
  store i64 zeroinitializer, ptr %t5668
  br i1 %r5667, label %L5669, label %L5671
L5669:
  store i64 0, ptr %t5672
  %r5673 = load i64, ptr %t5672
  ret i64 %r5673
L5674:
  store i64 0, ptr %t5668
  br label %L5671
L5671:
  %r5675 = load i64, ptr %t5668
  store i64 %r5675, ptr %t5648
  br label %L5651
L5650:
  %r5676 = load i64, ptr %t5613
  store i64 %r5676, ptr %t5677
  %r5678 = load i64, ptr %t5637
  store i64 %r5678, ptr %t5679
  %r5680 = load i64, ptr %t5677
  %r5681 = load i64, ptr %t5679
  %r5682 = icmp ne i64 %r5680, %r5681
  %r5683 = zext i1 %r5682 to i64
  store i64 %r5683, ptr %t5684
  %r5685 = load i64, ptr %t5684
  %r5686 = icmp ne i64 %r5685, 0
  store i64 zeroinitializer, ptr %t5687
  br i1 %r5686, label %L5688, label %L5690
L5688:
  store i64 0, ptr %t5691
  %r5692 = load i64, ptr %t5691
  ret i64 %r5692
L5693:
  store i64 0, ptr %t5687
  br label %L5690
L5690:
  %r5694 = load i64, ptr %t5687
  store i64 %r5694, ptr %t5648
  br label %L5651
L5651:
  store i64 1, ptr %t5695
  %r5696 = load i64, ptr %t5575
  %r5697 = load i64, ptr %t5695
  %r5698 = call i64 @rt_wadd(i64 %r5696, i64 %r5697, i64 7)
  store i64 %r5698, ptr %t5699
  %r5700 = load i64, ptr %t5699
  store i64 %r5700, ptr %t5575
  br label %L5576
L5578:
  store i64 1, ptr %t5701
  %r5702 = load i64, ptr %t5701
  ret i64 %r5702
}
define i64 @rt_vec_pop(i64 %a147) {
entry:
  %t5703 = alloca i64
  %t5705 = alloca i64
  %t5708 = alloca i64
  %t5710 = alloca i64
  %t5712 = alloca i64
  %t5715 = alloca i64
  %t5717 = alloca i64
  %t5719 = alloca i64
  %t5720 = alloca i64
  %t5725 = alloca i64
  %t5733 = alloca i64
  %t5735 = alloca i64
  %t5737 = alloca i64
  %t5728 = alloca i64
  %t5739 = alloca i64
  %t5742 = alloca i64
  %t5743 = alloca i64
  %t5747 = alloca i64
  %t5750 = alloca i64
  %t5752 = alloca i64
  %t5754 = alloca i64
  %t5757 = alloca i64
  %t5760 = alloca i64
  %t5763 = alloca i64
  %t5764 = alloca i64
  %t5768 = alloca i64
  %t5771 = alloca i64
  %t5774 = alloca i64
  store i64 %a147, ptr %t5703
  %r5704 = load i64, ptr %t5703
  store i64 %r5704, ptr %t5705
  %r5706 = load i64, ptr %t5705
  %r5707 = call i64 @rt_vec_obj(i64 %r5706)
  store i64 %r5707, ptr %t5708
  %r5709 = load i64, ptr %t5708
  store i64 %r5709, ptr %t5710
  %r5711 = load i64, ptr %t5710
  store i64 %r5711, ptr %t5712
  %r5713 = load i64, ptr %t5712
  %r5714 = call i64 @rt_peek(i64 %r5713)
  store i64 %r5714, ptr %t5715
  %r5716 = load i64, ptr %t5715
  store i64 %r5716, ptr %t5717
  %r5718 = load i64, ptr %t5717
  store i64 %r5718, ptr %t5719
  store i64 0, ptr %t5720
  %r5721 = load i64, ptr %t5719
  %r5722 = load i64, ptr %t5720
  %r5723 = icmp sle i64 %r5721, %r5722
  %r5724 = zext i1 %r5723 to i64
  store i64 %r5724, ptr %t5725
  %r5726 = load i64, ptr %t5725
  %r5727 = icmp ne i64 %r5726, 0
  store i64 zeroinitializer, ptr %t5728
  br i1 %r5727, label %L5729, label %L5731
L5729:
  %r5732 = call i64 @rt_m_prefix()
  store i64 %r5732, ptr %t5733
  %r5734 = call i64 @rt_m_pop()
  store i64 %r5734, ptr %t5735
  %r5736 = call i64 @rt_die()
  store i64 %r5736, ptr %t5737
  store i64 0, ptr %t5728
  br label %L5731
L5731:
  %r5738 = load i64, ptr %t5710
  store i64 %r5738, ptr %t5739
  %r5740 = load i64, ptr %t5739
  %r5741 = load i64, ptr %t5717
  store i64 %r5741, ptr %t5742
  store i64 1, ptr %t5743
  %r5744 = load i64, ptr %t5742
  %r5745 = load i64, ptr %t5743
  %r5746 = call i64 @rt_wsub(i64 %r5744, i64 %r5745, i64 7)
  store i64 %r5746, ptr %t5747
  %r5748 = load i64, ptr %t5747
  %r5749 = call i64 @rt_poke(i64 %r5740,i64 %r5748)
  store i64 %r5749, ptr %t5750
  %r5751 = load i64, ptr %t5710
  store i64 %r5751, ptr %t5752
  %r5753 = load i64, ptr %t5752
  store i64 2, ptr %t5754
  %r5755 = load i64, ptr %t5754
  %r5756 = call i64 @rt_at(i64 %r5753,i64 %r5755)
  store i64 %r5756, ptr %t5757
  %r5758 = load i64, ptr %t5757
  %r5759 = call i64 @rt_peek(i64 %r5758)
  store i64 %r5759, ptr %t5760
  %r5761 = load i64, ptr %t5760
  %r5762 = load i64, ptr %t5717
  store i64 %r5762, ptr %t5763
  store i64 1, ptr %t5764
  %r5765 = load i64, ptr %t5763
  %r5766 = load i64, ptr %t5764
  %r5767 = call i64 @rt_wsub(i64 %r5765, i64 %r5766, i64 7)
  store i64 %r5767, ptr %t5768
  %r5769 = load i64, ptr %t5768
  %r5770 = call i64 @rt_at(i64 %r5761,i64 %r5769)
  store i64 %r5770, ptr %t5771
  %r5772 = load i64, ptr %t5771
  %r5773 = call i64 @rt_peek(i64 %r5772)
  store i64 %r5773, ptr %t5774
  %r5775 = load i64, ptr %t5774
  ret i64 %r5775
}
define i64 @rt_vec_slice(i64 %a148,i64 %a149,i64 %a150) {
entry:
  %t5776 = alloca i64
  %t5777 = alloca i64
  %t5778 = alloca i64
  %t5780 = alloca i64
  %t5783 = alloca i64
  %t5786 = alloca i64
  %t5788 = alloca i64
  %t5790 = alloca i64
  %t5791 = alloca i64
  %t5796 = alloca i64
  %t5798 = alloca i64
  %t5804 = alloca i64
  %t5806 = alloca i64
  %t5811 = alloca i64
  %t5814 = alloca i64
  %t5820 = alloca i64
  %t5822 = alloca i64
  %t5827 = alloca i64
  %t5836 = alloca i64
  %t5838 = alloca i64
  %t5840 = alloca i64
  %t5831 = alloca i64
  %t5842 = alloca i64
  %t5845 = alloca i64
  %t5847 = alloca i64
  %t5850 = alloca i64
  %t5853 = alloca i64
  %t5855 = alloca i64
  %t5857 = alloca i64
  %t5859 = alloca i64
  %t5861 = alloca i64
  %t5864 = alloca i64
  %t5866 = alloca i64
  %t5869 = alloca i64
  %t5872 = alloca i64
  %t5875 = alloca i64
  %t5877 = alloca i64
  %t5879 = alloca i64
  %t5884 = alloca i64
  %t5892 = alloca i64
  %t5894 = alloca i64
  %t5898 = alloca i64
  %t5900 = alloca i64
  %t5901 = alloca i64
  %t5905 = alloca i64
  %t5910 = alloca i64
  %t5918 = alloca i64
  %t5913 = alloca i64
  %t5920 = alloca i64
  %t5922 = alloca i64
  %t5926 = alloca i64
  %t5927 = alloca i64
  %t5931 = alloca i64
  %t5935 = alloca i64
  %t5937 = alloca i64
  %t5939 = alloca i64
  %t5940 = alloca i64
  %t5945 = alloca i64
  %t5953 = alloca i64
  %t5948 = alloca i64
  %t5955 = alloca i64
  %t5958 = alloca i64
  %t5960 = alloca i64
  %t5963 = alloca i64
  %t5966 = alloca i64
  %t5969 = alloca i64
  %t5971 = alloca i64
  %t5974 = alloca i64
  %t5976 = alloca i64
  %t5979 = alloca i64
  %t5982 = alloca i64
  %t5984 = alloca i64
  %t5988 = alloca i64
  %t5991 = alloca i64
  %t5993 = alloca i64
  %t5995 = alloca i64
  %t5997 = alloca i64
  %t6000 = alloca i64
  %t6008 = alloca i64
  %t6011 = alloca i64
  %t6014 = alloca i64
  %t6016 = alloca i64
  %t6019 = alloca i64
  %t6022 = alloca i64
  %t6025 = alloca i64
  %t6028 = alloca i64
  %t6031 = alloca i64
  %t6033 = alloca i64
  %t6037 = alloca i64
  %t6038 = alloca i64
  %t6042 = alloca i64
  %t6048 = alloca i64
  %t6050 = alloca i64
  %t6053 = alloca i64
  %t6056 = alloca i64
  %t6058 = alloca i64
  %t6062 = alloca i64
  %t6065 = alloca i64
  %t6067 = alloca i64
  %t6003 = alloca i64
  %t6073 = alloca i64
  %t6075 = alloca i64
  %t6080 = alloca i64
  %t6084 = alloca i64
  %t6087 = alloca i64
  %t6090 = alloca i64
  %t6092 = alloca i64
  %t6095 = alloca i64
  %t6098 = alloca i64
  %t6101 = alloca i64
  %t6104 = alloca i64
  %t6107 = alloca i64
  %t6110 = alloca i64
  %t6112 = alloca i64
  %t6114 = alloca i64
  %t6117 = alloca i64
  %t6119 = alloca i64
  %t6123 = alloca i64
  %t6126 = alloca i64
  %t6129 = alloca i64
  %t6132 = alloca i64
  %t6134 = alloca i64
  %t6137 = alloca i64
  %t6140 = alloca i64
  %t6142 = alloca i64
  %t6146 = alloca i64
  %t6147 = alloca i64
  %t6151 = alloca i64
  %t6154 = alloca i64
  %t6155 = alloca i64
  %t6159 = alloca i64
  %t5887 = alloca i64
  %t6162 = alloca i64
  store i64 %a148, ptr %t5776
  store i64 %a149, ptr %t5777
  store i64 %a150, ptr %t5778
  %r5779 = load i64, ptr %t5776
  store i64 %r5779, ptr %t5780
  %r5781 = load i64, ptr %t5780
  %r5782 = call i64 @rt_vec_obj(i64 %r5781)
  store i64 %r5782, ptr %t5783
  %r5784 = load i64, ptr %t5783
  %r5785 = call i64 @rt_peek(i64 %r5784)
  store i64 %r5785, ptr %t5786
  %r5787 = load i64, ptr %t5786
  store i64 %r5787, ptr %t5788
  %r5789 = load i64, ptr %t5777
  store i64 %r5789, ptr %t5790
  store i64 0, ptr %t5791
  %r5792 = load i64, ptr %t5790
  %r5793 = load i64, ptr %t5791
  %r5794 = icmp slt i64 %r5792, %r5793
  %r5795 = zext i1 %r5794 to i64
  store i64 %r5795, ptr %t5796
  %r5797 = load i64, ptr %t5796
  store i64 %r5797, ptr %t5798
  %r5799 = load i64, ptr %t5798
  %r5800 = icmp ne i64 %r5799, 0
  br i1 %r5800, label %L5802, label %L5801
L5801:
  %r5803 = load i64, ptr %t5778
  store i64 %r5803, ptr %t5804
  %r5805 = load i64, ptr %t5777
  store i64 %r5805, ptr %t5806
  %r5807 = load i64, ptr %t5804
  %r5808 = load i64, ptr %t5806
  %r5809 = icmp slt i64 %r5807, %r5808
  %r5810 = zext i1 %r5809 to i64
  store i64 %r5810, ptr %t5811
  %r5812 = load i64, ptr %t5811
  store i64 %r5812, ptr %t5798
  br label %L5802
L5802:
  %r5813 = load i64, ptr %t5798
  store i64 %r5813, ptr %t5814
  %r5815 = load i64, ptr %t5814
  %r5816 = icmp ne i64 %r5815, 0
  br i1 %r5816, label %L5818, label %L5817
L5817:
  %r5819 = load i64, ptr %t5778
  store i64 %r5819, ptr %t5820
  %r5821 = load i64, ptr %t5788
  store i64 %r5821, ptr %t5822
  %r5823 = load i64, ptr %t5820
  %r5824 = load i64, ptr %t5822
  %r5825 = icmp sgt i64 %r5823, %r5824
  %r5826 = zext i1 %r5825 to i64
  store i64 %r5826, ptr %t5827
  %r5828 = load i64, ptr %t5827
  store i64 %r5828, ptr %t5814
  br label %L5818
L5818:
  %r5829 = load i64, ptr %t5814
  %r5830 = icmp ne i64 %r5829, 0
  store i64 zeroinitializer, ptr %t5831
  br i1 %r5830, label %L5832, label %L5834
L5832:
  %r5835 = call i64 @rt_m_prefix()
  store i64 %r5835, ptr %t5836
  %r5837 = call i64 @rt_m_slice()
  store i64 %r5837, ptr %t5838
  %r5839 = call i64 @rt_die()
  store i64 %r5839, ptr %t5840
  store i64 0, ptr %t5831
  br label %L5834
L5834:
  %r5841 = load i64, ptr %t5776
  store i64 %r5841, ptr %t5842
  %r5843 = load i64, ptr %t5842
  %r5844 = call i64 @rt_v_slot(i64 %r5843)
  store i64 %r5844, ptr %t5845
  %r5846 = load i64, ptr %t5845
  store i64 3, ptr %t5847
  %r5848 = load i64, ptr %t5847
  %r5849 = call i64 @rt_at(i64 %r5846,i64 %r5848)
  store i64 %r5849, ptr %t5850
  %r5851 = load i64, ptr %t5850
  %r5852 = call i64 @rt_peek(i64 %r5851)
  store i64 %r5852, ptr %t5853
  %r5854 = load i64, ptr %t5853
  store i64 %r5854, ptr %t5855
  %r5856 = call i64 @rt_vec_new()
  store i64 %r5856, ptr %t5857
  %r5858 = load i64, ptr %t5857
  store i64 %r5858, ptr %t5859
  %r5860 = load i64, ptr %t5859
  store i64 %r5860, ptr %t5861
  %r5862 = load i64, ptr %t5861
  %r5863 = call i64 @rt_v_slot(i64 %r5862)
  store i64 %r5863, ptr %t5864
  %r5865 = load i64, ptr %t5864
  store i64 3, ptr %t5866
  %r5867 = load i64, ptr %t5866
  %r5868 = call i64 @rt_at(i64 %r5865,i64 %r5867)
  store i64 %r5868, ptr %t5869
  %r5870 = load i64, ptr %t5869
  %r5871 = load i64, ptr %t5855
  store i64 %r5871, ptr %t5872
  %r5873 = load i64, ptr %t5872
  %r5874 = call i64 @rt_poke(i64 %r5870,i64 %r5873)
  store i64 %r5874, ptr %t5875
  %r5876 = load i64, ptr %t5778
  store i64 %r5876, ptr %t5877
  %r5878 = load i64, ptr %t5777
  store i64 %r5878, ptr %t5879
  %r5880 = load i64, ptr %t5877
  %r5881 = load i64, ptr %t5879
  %r5882 = icmp sgt i64 %r5880, %r5881
  %r5883 = zext i1 %r5882 to i64
  store i64 %r5883, ptr %t5884
  %r5885 = load i64, ptr %t5884
  %r5886 = icmp ne i64 %r5885, 0
  store i64 zeroinitializer, ptr %t5887
  br i1 %r5886, label %L5888, label %L5890
L5888:
  %r5891 = load i64, ptr %t5778
  store i64 %r5891, ptr %t5892
  %r5893 = load i64, ptr %t5777
  store i64 %r5893, ptr %t5894
  %r5895 = load i64, ptr %t5892
  %r5896 = load i64, ptr %t5894
  %r5897 = call i64 @rt_wsub(i64 %r5895, i64 %r5896, i64 7)
  store i64 %r5897, ptr %t5898
  %r5899 = call i64 @rt_max_word()
  store i64 %r5899, ptr %t5900
  store i64 8, ptr %t5901
  %r5902 = load i64, ptr %t5900
  %r5903 = load i64, ptr %t5901
  %r5904 = call i64 @rt_wquotient(i64 %r5902, i64 %r5903, i64 7)
  store i64 %r5904, ptr %t5905
  %r5906 = load i64, ptr %t5898
  %r5907 = load i64, ptr %t5905
  %r5908 = icmp sgt i64 %r5906, %r5907
  %r5909 = zext i1 %r5908 to i64
  store i64 %r5909, ptr %t5910
  %r5911 = load i64, ptr %t5910
  %r5912 = icmp ne i64 %r5911, 0
  store i64 zeroinitializer, ptr %t5913
  br i1 %r5912, label %L5914, label %L5916
L5914:
  %r5917 = call i64 @rt_sv_fail()
  store i64 %r5917, ptr %t5918
  store i64 0, ptr %t5913
  br label %L5916
L5916:
  %r5919 = load i64, ptr %t5778
  store i64 %r5919, ptr %t5920
  %r5921 = load i64, ptr %t5777
  store i64 %r5921, ptr %t5922
  %r5923 = load i64, ptr %t5920
  %r5924 = load i64, ptr %t5922
  %r5925 = call i64 @rt_wsub(i64 %r5923, i64 %r5924, i64 7)
  store i64 %r5925, ptr %t5926
  store i64 8, ptr %t5927
  %r5928 = load i64, ptr %t5926
  %r5929 = load i64, ptr %t5927
  %r5930 = call i64 @rt_wmul(i64 %r5928, i64 %r5929, i64 7)
  store i64 %r5930, ptr %t5931
  %r5932 = load i64, ptr %t5931
  %r5933 = load i64, ptr %t5931
  %r5934 = call i64 @malloc(i64 %r5933)
  store i64 %r5934, ptr %t5935
  %r5936 = load i64, ptr %t5935
  store i64 %r5936, ptr %t5937
  %r5938 = load i64, ptr %t5937
  store i64 %r5938, ptr %t5939
  store i64 0, ptr %t5940
  %r5941 = load i64, ptr %t5939
  %r5942 = load i64, ptr %t5940
  %r5943 = icmp eq i64 %r5941, %r5942
  %r5944 = zext i1 %r5943 to i64
  store i64 %r5944, ptr %t5945
  %r5946 = load i64, ptr %t5945
  %r5947 = icmp ne i64 %r5946, 0
  store i64 zeroinitializer, ptr %t5948
  br i1 %r5947, label %L5949, label %L5951
L5949:
  %r5952 = call i64 @rt_sv_fail()
  store i64 %r5952, ptr %t5953
  store i64 0, ptr %t5948
  br label %L5951
L5951:
  %r5954 = load i64, ptr %t5859
  store i64 %r5954, ptr %t5955
  %r5956 = load i64, ptr %t5955
  %r5957 = call i64 @rt_v_slot(i64 %r5956)
  store i64 %r5957, ptr %t5958
  %r5959 = load i64, ptr %t5958
  store i64 2, ptr %t5960
  %r5961 = load i64, ptr %t5960
  %r5962 = call i64 @rt_at(i64 %r5959,i64 %r5961)
  store i64 %r5962, ptr %t5963
  %r5964 = load i64, ptr %t5963
  %r5965 = load i64, ptr %t5937
  store i64 %r5965, ptr %t5966
  %r5967 = load i64, ptr %t5966
  %r5968 = call i64 @rt_poke(i64 %r5964,i64 %r5967)
  store i64 %r5968, ptr %t5969
  %r5970 = load i64, ptr %t5859
  store i64 %r5970, ptr %t5971
  %r5972 = load i64, ptr %t5971
  %r5973 = call i64 @rt_v_slot(i64 %r5972)
  store i64 %r5973, ptr %t5974
  %r5975 = load i64, ptr %t5974
  store i64 1, ptr %t5976
  %r5977 = load i64, ptr %t5976
  %r5978 = call i64 @rt_at(i64 %r5975,i64 %r5977)
  store i64 %r5978, ptr %t5979
  %r5980 = load i64, ptr %t5979
  %r5981 = load i64, ptr %t5778
  store i64 %r5981, ptr %t5982
  %r5983 = load i64, ptr %t5777
  store i64 %r5983, ptr %t5984
  %r5985 = load i64, ptr %t5982
  %r5986 = load i64, ptr %t5984
  %r5987 = call i64 @rt_wsub(i64 %r5985, i64 %r5986, i64 7)
  store i64 %r5987, ptr %t5988
  %r5989 = load i64, ptr %t5988
  %r5990 = call i64 @rt_poke(i64 %r5980,i64 %r5989)
  store i64 %r5990, ptr %t5991
  %r5992 = load i64, ptr %t5777
  store i64 %r5992, ptr %t5993
  %r5994 = load i64, ptr %t5993
  store i64 %r5994, ptr %t5995
  %r5996 = load i64, ptr %t5855
  store i64 %r5996, ptr %t5997
  %r5998 = load i64, ptr %t5997
  %r5999 = call i64 @rt_plain(i64 %r5998)
  store i64 %r5999, ptr %t6000
  %r6001 = load i64, ptr %t6000
  %r6002 = icmp ne i64 %r6001, 0
  store i64 zeroinitializer, ptr %t6003
  br i1 %r6002, label %L6004, label %L6006
L6004:
  %r6007 = load i64, ptr %t5937
  store i64 %r6007, ptr %t6008
  %r6009 = load i64, ptr %t6008
  %r6010 = load i64, ptr %t5776
  store i64 %r6010, ptr %t6011
  %r6012 = load i64, ptr %t6011
  %r6013 = call i64 @rt_v_slot(i64 %r6012)
  store i64 %r6013, ptr %t6014
  %r6015 = load i64, ptr %t6014
  store i64 2, ptr %t6016
  %r6017 = load i64, ptr %t6016
  %r6018 = call i64 @rt_at(i64 %r6015,i64 %r6017)
  store i64 %r6018, ptr %t6019
  %r6020 = load i64, ptr %t6019
  %r6021 = call i64 @rt_peek(i64 %r6020)
  store i64 %r6021, ptr %t6022
  %r6023 = load i64, ptr %t6022
  %r6024 = load i64, ptr %t5777
  store i64 %r6024, ptr %t6025
  %r6026 = load i64, ptr %t6025
  %r6027 = call i64 @rt_at(i64 %r6023,i64 %r6026)
  store i64 %r6027, ptr %t6028
  %r6029 = load i64, ptr %t6028
  %r6030 = load i64, ptr %t5778
  store i64 %r6030, ptr %t6031
  %r6032 = load i64, ptr %t5777
  store i64 %r6032, ptr %t6033
  %r6034 = load i64, ptr %t6031
  %r6035 = load i64, ptr %t6033
  %r6036 = call i64 @rt_wsub(i64 %r6034, i64 %r6035, i64 7)
  store i64 %r6036, ptr %t6037
  store i64 8, ptr %t6038
  %r6039 = load i64, ptr %t6037
  %r6040 = load i64, ptr %t6038
  %r6041 = call i64 @rt_wmul(i64 %r6039, i64 %r6040, i64 7)
  store i64 %r6041, ptr %t6042
  %r6043 = load i64, ptr %t6042
  %r6044 = load i64, ptr %t6008
  %r6045 = load i64, ptr %t6028
  %r6046 = load i64, ptr %t6042
  %r6047 = call i64 @memcpy(i64 %r6044, i64 %r6045, i64 %r6046)
  store i64 %r6047, ptr %t6048
  %r6049 = load i64, ptr %t5859
  store i64 %r6049, ptr %t6050
  %r6051 = load i64, ptr %t6050
  %r6052 = call i64 @rt_v_slot(i64 %r6051)
  store i64 %r6052, ptr %t6053
  %r6054 = load i64, ptr %t6053
  %r6055 = load i64, ptr %t5778
  store i64 %r6055, ptr %t6056
  %r6057 = load i64, ptr %t5777
  store i64 %r6057, ptr %t6058
  %r6059 = load i64, ptr %t6056
  %r6060 = load i64, ptr %t6058
  %r6061 = call i64 @rt_wsub(i64 %r6059, i64 %r6060, i64 7)
  store i64 %r6061, ptr %t6062
  %r6063 = load i64, ptr %t6062
  %r6064 = call i64 @rt_poke(i64 %r6054,i64 %r6063)
  store i64 %r6064, ptr %t6065
  %r6066 = load i64, ptr %t5778
  store i64 %r6066, ptr %t6067
  %r6068 = load i64, ptr %t6067
  store i64 %r6068, ptr %t5995
  store i64 0, ptr %t6003
  br label %L6006
L6006:
  br label %L6069
L6069:
  %r6072 = load i64, ptr %t5995
  store i64 %r6072, ptr %t6073
  %r6074 = load i64, ptr %t5778
  store i64 %r6074, ptr %t6075
  %r6076 = load i64, ptr %t6073
  %r6077 = load i64, ptr %t6075
  %r6078 = icmp slt i64 %r6076, %r6077
  %r6079 = zext i1 %r6078 to i64
  store i64 %r6079, ptr %t6080
  %r6081 = load i64, ptr %t6080
  %r6082 = icmp ne i64 %r6081, 0
  br i1 %r6082, label %L6070, label %L6071
L6070:
  %r6083 = load i64, ptr %t5855
  store i64 %r6083, ptr %t6084
  %r6085 = load i64, ptr %t6084
  %r6086 = load i64, ptr %t5776
  store i64 %r6086, ptr %t6087
  %r6088 = load i64, ptr %t6087
  %r6089 = call i64 @rt_v_slot(i64 %r6088)
  store i64 %r6089, ptr %t6090
  %r6091 = load i64, ptr %t6090
  store i64 2, ptr %t6092
  %r6093 = load i64, ptr %t6092
  %r6094 = call i64 @rt_at(i64 %r6091,i64 %r6093)
  store i64 %r6094, ptr %t6095
  %r6096 = load i64, ptr %t6095
  %r6097 = call i64 @rt_peek(i64 %r6096)
  store i64 %r6097, ptr %t6098
  %r6099 = load i64, ptr %t6098
  %r6100 = load i64, ptr %t5995
  store i64 %r6100, ptr %t6101
  %r6102 = load i64, ptr %t6101
  %r6103 = call i64 @rt_at(i64 %r6099,i64 %r6102)
  store i64 %r6103, ptr %t6104
  %r6105 = load i64, ptr %t6104
  %r6106 = call i64 @rt_peek(i64 %r6105)
  store i64 %r6106, ptr %t6107
  %r6108 = load i64, ptr %t6107
  %r6109 = call i64 @rt_vec_copy_elem(i64 %r6085,i64 %r6108)
  store i64 %r6109, ptr %t6110
  %r6111 = load i64, ptr %t6110
  store i64 %r6111, ptr %t6112
  %r6113 = load i64, ptr %t5937
  store i64 %r6113, ptr %t6114
  %r6115 = load i64, ptr %t6114
  %r6116 = load i64, ptr %t5995
  store i64 %r6116, ptr %t6117
  %r6118 = load i64, ptr %t5777
  store i64 %r6118, ptr %t6119
  %r6120 = load i64, ptr %t6117
  %r6121 = load i64, ptr %t6119
  %r6122 = call i64 @rt_wsub(i64 %r6120, i64 %r6121, i64 7)
  store i64 %r6122, ptr %t6123
  %r6124 = load i64, ptr %t6123
  %r6125 = call i64 @rt_at(i64 %r6115,i64 %r6124)
  store i64 %r6125, ptr %t6126
  %r6127 = load i64, ptr %t6126
  %r6128 = load i64, ptr %t6112
  store i64 %r6128, ptr %t6129
  %r6130 = load i64, ptr %t6129
  %r6131 = call i64 @rt_poke(i64 %r6127,i64 %r6130)
  store i64 %r6131, ptr %t6132
  %r6133 = load i64, ptr %t5859
  store i64 %r6133, ptr %t6134
  %r6135 = load i64, ptr %t6134
  %r6136 = call i64 @rt_v_slot(i64 %r6135)
  store i64 %r6136, ptr %t6137
  %r6138 = load i64, ptr %t6137
  %r6139 = load i64, ptr %t5995
  store i64 %r6139, ptr %t6140
  %r6141 = load i64, ptr %t5777
  store i64 %r6141, ptr %t6142
  %r6143 = load i64, ptr %t6140
  %r6144 = load i64, ptr %t6142
  %r6145 = call i64 @rt_wsub(i64 %r6143, i64 %r6144, i64 7)
  store i64 %r6145, ptr %t6146
  store i64 1, ptr %t6147
  %r6148 = load i64, ptr %t6146
  %r6149 = load i64, ptr %t6147
  %r6150 = call i64 @rt_wadd(i64 %r6148, i64 %r6149, i64 7)
  store i64 %r6150, ptr %t6151
  %r6152 = load i64, ptr %t6151
  %r6153 = call i64 @rt_poke(i64 %r6138,i64 %r6152)
  store i64 %r6153, ptr %t6154
  store i64 1, ptr %t6155
  %r6156 = load i64, ptr %t5995
  %r6157 = load i64, ptr %t6155
  %r6158 = call i64 @rt_wadd(i64 %r6156, i64 %r6157, i64 7)
  store i64 %r6158, ptr %t6159
  %r6160 = load i64, ptr %t6159
  store i64 %r6160, ptr %t5995
  br label %L6069
L6071:
  store i64 0, ptr %t5887
  br label %L5890
L5890:
  %r6161 = load i64, ptr %t5859
  store i64 %r6161, ptr %t6162
  %r6163 = load i64, ptr %t6162
  ret i64 %r6163
}
define i64 @rt_vec_copy(i64 %a151) {
entry:
  %t6164 = alloca i64
  %t6166 = alloca i64
  %t6168 = alloca i64
  %t6171 = alloca i64
  %t6174 = alloca i64
  %t6177 = alloca i64
  %t6180 = alloca i64
  store i64 %a151, ptr %t6164
  %r6165 = load i64, ptr %t6164
  store i64 %r6165, ptr %t6166
  %r6167 = load i64, ptr %t6166
  store i64 0, ptr %t6168
  %r6169 = load i64, ptr %t6168
  %r6170 = load i64, ptr %t6164
  store i64 %r6170, ptr %t6171
  %r6172 = load i64, ptr %t6171
  %r6173 = call i64 @rt_vec_obj(i64 %r6172)
  store i64 %r6173, ptr %t6174
  %r6175 = load i64, ptr %t6174
  %r6176 = call i64 @rt_peek(i64 %r6175)
  store i64 %r6176, ptr %t6177
  %r6178 = load i64, ptr %t6177
  %r6179 = call i64 @rt_vec_slice(i64 %r6167,i64 %r6169,i64 %r6178)
  store i64 %r6179, ptr %t6180
  %r6181 = load i64, ptr %t6180
  ret i64 %r6181
}
define i64 @rt_box_mem(i64 %a152,i64 %a153) {
entry:
  %t6182 = alloca i64
  %t6183 = alloca i64
  %t6185 = alloca i64
  %t6189 = alloca i64
  %t6191 = alloca i64
  %t6193 = alloca i64
  %t6194 = alloca i64
  %t6199 = alloca i64
  %t6207 = alloca i64
  %t6202 = alloca i64
  %t6208 = alloca i64
  %t6210 = alloca i64
  %t6213 = alloca i64
  %t6214 = alloca i64
  %t6218 = alloca i64
  %t6221 = alloca i64
  %t6223 = alloca i64
  %t6226 = alloca i64
  %t6229 = alloca i64
  %t6235 = alloca i64
  %t6237 = alloca i64
  store i64 %a152, ptr %t6182
  store i64 %a153, ptr %t6183
  %r6184 = load i64, ptr %t6183
  store i64 %r6184, ptr %t6185
  %r6186 = load i64, ptr %t6185
  %r6187 = load i64, ptr %t6185
  %r6188 = call i64 @malloc(i64 %r6187)
  store i64 %r6188, ptr %t6189
  %r6190 = load i64, ptr %t6189
  store i64 %r6190, ptr %t6191
  %r6192 = load i64, ptr %t6191
  store i64 %r6192, ptr %t6193
  store i64 0, ptr %t6194
  %r6195 = load i64, ptr %t6193
  %r6196 = load i64, ptr %t6194
  %r6197 = icmp eq i64 %r6195, %r6196
  %r6198 = zext i1 %r6197 to i64
  store i64 %r6198, ptr %t6199
  %r6200 = load i64, ptr %t6199
  %r6201 = icmp ne i64 %r6200, 0
  store i64 zeroinitializer, ptr %t6202
  br i1 %r6201, label %L6203, label %L6205
L6203:
  %r6206 = call i64 @rt_sv_fail()
  store i64 %r6206, ptr %t6207
  store i64 0, ptr %t6202
  br label %L6205
L6205:
  store i64 10, ptr %t6208
  %r6209 = load i64, ptr %t6208
  store i64 10, ptr %t6210
  %r6211 = load i64, ptr %t6210
  %r6212 = call i64 @rt_st(i64 %r6211)
  store i64 %r6212, ptr %t6213
  store i64 1, ptr %t6214
  %r6215 = load i64, ptr %t6213
  %r6216 = load i64, ptr %t6214
  %r6217 = call i64 @rt_wadd(i64 %r6215, i64 %r6216, i64 7)
  store i64 %r6217, ptr %t6218
  %r6219 = load i64, ptr %t6218
  %r6220 = call i64 @rt_set_st(i64 %r6209,i64 %r6219)
  store i64 %r6220, ptr %t6221
  %r6222 = load i64, ptr %t6191
  store i64 %r6222, ptr %t6223
  %r6224 = load i64, ptr %t6223
  %r6225 = load i64, ptr %t6182
  store i64 %r6225, ptr %t6226
  %r6227 = load i64, ptr %t6226
  %r6228 = load i64, ptr %t6183
  store i64 %r6228, ptr %t6229
  %r6230 = load i64, ptr %t6229
  %r6231 = load i64, ptr %t6223
  %r6232 = load i64, ptr %t6226
  %r6233 = load i64, ptr %t6229
  %r6234 = call i64 @memcpy(i64 %r6231, i64 %r6232, i64 %r6233)
  store i64 %r6234, ptr %t6235
  %r6236 = load i64, ptr %t6191
  store i64 %r6236, ptr %t6237
  %r6238 = load i64, ptr %t6237
  ret i64 %r6238
}
define i64 @rt_box_free(i64 %a154) {
entry:
  %t6239 = alloca i64
  %t6241 = alloca i64
  %t6244 = alloca i64
  %t6246 = alloca i64
  %t6249 = alloca i64
  %t6250 = alloca i64
  %t6254 = alloca i64
  %t6257 = alloca i64
  %t6258 = alloca i64
  store i64 %a154, ptr %t6239
  %r6240 = load i64, ptr %t6239
  store i64 %r6240, ptr %t6241
  %r6242 = load i64, ptr %t6241
  %r6243 = load i64, ptr %t6241
  call void @free(i64 %r6243)
  store i64 10, ptr %t6244
  %r6245 = load i64, ptr %t6244
  store i64 10, ptr %t6246
  %r6247 = load i64, ptr %t6246
  %r6248 = call i64 @rt_st(i64 %r6247)
  store i64 %r6248, ptr %t6249
  store i64 1, ptr %t6250
  %r6251 = load i64, ptr %t6249
  %r6252 = load i64, ptr %t6250
  %r6253 = call i64 @rt_wsub(i64 %r6251, i64 %r6252, i64 7)
  store i64 %r6253, ptr %t6254
  %r6255 = load i64, ptr %t6254
  %r6256 = call i64 @rt_set_st(i64 %r6245,i64 %r6255)
  store i64 %r6256, ptr %t6257
  store i64 0, ptr %t6258
  %r6259 = load i64, ptr %t6258
  ret i64 %r6259
}
define i64 @rt_raw_alloc(i64 %a155) {
entry:
  %t6260 = alloca i64
  %t6262 = alloca i64
  %t6264 = alloca i64
  %t6266 = alloca i64
  %t6267 = alloca i64
  %t6272 = alloca i64
  %t6279 = alloca i64
  %t6275 = alloca i64
  %t6282 = alloca i64
  %t6283 = alloca i64
  %t6288 = alloca i64
  %t6296 = alloca i64
  %t6291 = alloca i64
  %t6297 = alloca i64
  %t6300 = alloca i64
  %t6305 = alloca i64
  %t6307 = alloca i64
  %t6309 = alloca i64
  %t6310 = alloca i64
  %t6315 = alloca i64
  %t6323 = alloca i64
  %t6318 = alloca i64
  %t6324 = alloca i64
  %t6326 = alloca i64
  %t6329 = alloca i64
  %t6330 = alloca i64
  %t6334 = alloca i64
  %t6337 = alloca i64
  %t6339 = alloca i64
  store i64 %a155, ptr %t6260
  %r6261 = load i64, ptr %t6260
  store i64 %r6261, ptr %t6262
  %r6263 = load i64, ptr %t6262
  store i64 %r6263, ptr %t6264
  %r6265 = load i64, ptr %t6264
  store i64 %r6265, ptr %t6266
  store i64 0, ptr %t6267
  %r6268 = load i64, ptr %t6266
  %r6269 = load i64, ptr %t6267
  %r6270 = icmp eq i64 %r6268, %r6269
  %r6271 = zext i1 %r6270 to i64
  store i64 %r6271, ptr %t6272
  %r6273 = load i64, ptr %t6272
  %r6274 = icmp ne i64 %r6273, 0
  store i64 zeroinitializer, ptr %t6275
  br i1 %r6274, label %L6276, label %L6278
L6276:
  store i64 1, ptr %t6279
  %r6280 = load i64, ptr %t6279
  store i64 %r6280, ptr %t6264
  store i64 0, ptr %t6275
  br label %L6278
L6278:
  %r6281 = load i64, ptr %t6264
  store i64 %r6281, ptr %t6282
  store i64 0, ptr %t6283
  %r6284 = load i64, ptr %t6282
  %r6285 = load i64, ptr %t6283
  %r6286 = icmp slt i64 %r6284, %r6285
  %r6287 = zext i1 %r6286 to i64
  store i64 %r6287, ptr %t6288
  %r6289 = load i64, ptr %t6288
  %r6290 = icmp ne i64 %r6289, 0
  store i64 zeroinitializer, ptr %t6291
  br i1 %r6290, label %L6292, label %L6294
L6292:
  %r6295 = call i64 @rt_sv_fail()
  store i64 %r6295, ptr %t6296
  store i64 0, ptr %t6291
  br label %L6294
L6294:
  store i64 1, ptr %t6297
  %r6298 = load i64, ptr %t6297
  %r6299 = load i64, ptr %t6264
  store i64 %r6299, ptr %t6300
  %r6301 = load i64, ptr %t6300
  %r6302 = load i64, ptr %t6297
  %r6303 = load i64, ptr %t6300
  %r6304 = call i64 @calloc(i64 %r6302, i64 %r6303)
  store i64 %r6304, ptr %t6305
  %r6306 = load i64, ptr %t6305
  store i64 %r6306, ptr %t6307
  %r6308 = load i64, ptr %t6307
  store i64 %r6308, ptr %t6309
  store i64 0, ptr %t6310
  %r6311 = load i64, ptr %t6309
  %r6312 = load i64, ptr %t6310
  %r6313 = icmp eq i64 %r6311, %r6312
  %r6314 = zext i1 %r6313 to i64
  store i64 %r6314, ptr %t6315
  %r6316 = load i64, ptr %t6315
  %r6317 = icmp ne i64 %r6316, 0
  store i64 zeroinitializer, ptr %t6318
  br i1 %r6317, label %L6319, label %L6321
L6319:
  %r6322 = call i64 @rt_sv_fail()
  store i64 %r6322, ptr %t6323
  store i64 0, ptr %t6318
  br label %L6321
L6321:
  store i64 10, ptr %t6324
  %r6325 = load i64, ptr %t6324
  store i64 10, ptr %t6326
  %r6327 = load i64, ptr %t6326
  %r6328 = call i64 @rt_st(i64 %r6327)
  store i64 %r6328, ptr %t6329
  store i64 1, ptr %t6330
  %r6331 = load i64, ptr %t6329
  %r6332 = load i64, ptr %t6330
  %r6333 = call i64 @rt_wadd(i64 %r6331, i64 %r6332, i64 7)
  store i64 %r6333, ptr %t6334
  %r6335 = load i64, ptr %t6334
  %r6336 = call i64 @rt_set_st(i64 %r6325,i64 %r6335)
  store i64 %r6336, ptr %t6337
  %r6338 = load i64, ptr %t6307
  store i64 %r6338, ptr %t6339
  %r6340 = load i64, ptr %t6339
  ret i64 %r6340
}
define i64 @rt_raw_free(i64 %a156) {
entry:
  %t6341 = alloca i64
  %t6343 = alloca i64
  %t6346 = alloca i64
  %t6348 = alloca i64
  %t6351 = alloca i64
  %t6352 = alloca i64
  %t6356 = alloca i64
  %t6359 = alloca i64
  %t6360 = alloca i64
  store i64 %a156, ptr %t6341
  %r6342 = load i64, ptr %t6341
  store i64 %r6342, ptr %t6343
  %r6344 = load i64, ptr %t6343
  %r6345 = load i64, ptr %t6343
  call void @free(i64 %r6345)
  store i64 10, ptr %t6346
  %r6347 = load i64, ptr %t6346
  store i64 10, ptr %t6348
  %r6349 = load i64, ptr %t6348
  %r6350 = call i64 @rt_st(i64 %r6349)
  store i64 %r6350, ptr %t6351
  store i64 1, ptr %t6352
  %r6353 = load i64, ptr %t6351
  %r6354 = load i64, ptr %t6352
  %r6355 = call i64 @rt_wsub(i64 %r6353, i64 %r6354, i64 7)
  store i64 %r6355, ptr %t6356
  %r6357 = load i64, ptr %t6356
  %r6358 = call i64 @rt_set_st(i64 %r6347,i64 %r6357)
  store i64 %r6358, ptr %t6359
  store i64 0, ptr %t6360
  %r6361 = load i64, ptr %t6360
  ret i64 %r6361
}
define i64 @rt_raw_read8(i64 %a157) {
entry:
  %t6362 = alloca i64
  %t6364 = alloca i64
  %t6367 = alloca i64
  store i64 %a157, ptr %t6362
  %r6363 = load i64, ptr %t6362
  store i64 %r6363, ptr %t6364
  %r6365 = load i64, ptr %t6364
  %r6366 = call i64 @rt_peek8(i64 %r6365)
  store i64 %r6366, ptr %t6367
  %r6368 = load i64, ptr %t6367
  ret i64 %r6368
}
define i64 @rt_raw_write8(i64 %a158,i64 %a159) {
entry:
  %t6369 = alloca i64
  %t6370 = alloca i64
  %t6372 = alloca i64
  %t6375 = alloca i64
  %t6378 = alloca i64
  %t6379 = alloca i64
  store i64 %a158, ptr %t6369
  store i64 %a159, ptr %t6370
  %r6371 = load i64, ptr %t6369
  store i64 %r6371, ptr %t6372
  %r6373 = load i64, ptr %t6372
  %r6374 = load i64, ptr %t6370
  store i64 %r6374, ptr %t6375
  %r6376 = load i64, ptr %t6375
  %r6377 = call i64 @rt_poke8(i64 %r6373,i64 %r6376)
  store i64 %r6377, ptr %t6378
  store i64 0, ptr %t6379
  %r6380 = load i64, ptr %t6379
  ret i64 %r6380
}
define i64 @rt_raw_read64(i64 %a160) {
entry:
  %t6381 = alloca i64
  %t6383 = alloca i64
  %t6386 = alloca i64
  store i64 %a160, ptr %t6381
  %r6382 = load i64, ptr %t6381
  store i64 %r6382, ptr %t6383
  %r6384 = load i64, ptr %t6383
  %r6385 = call i64 @rt_peek(i64 %r6384)
  store i64 %r6385, ptr %t6386
  %r6387 = load i64, ptr %t6386
  ret i64 %r6387
}
define i64 @rt_raw_write64(i64 %a161,i64 %a162) {
entry:
  %t6388 = alloca i64
  %t6389 = alloca i64
  %t6391 = alloca i64
  %t6394 = alloca i64
  %t6397 = alloca i64
  %t6398 = alloca i64
  store i64 %a161, ptr %t6388
  store i64 %a162, ptr %t6389
  %r6390 = load i64, ptr %t6388
  store i64 %r6390, ptr %t6391
  %r6392 = load i64, ptr %t6391
  %r6393 = load i64, ptr %t6389
  store i64 %r6393, ptr %t6394
  %r6395 = load i64, ptr %t6394
  %r6396 = call i64 @rt_poke(i64 %r6392,i64 %r6395)
  store i64 %r6396, ptr %t6397
  store i64 0, ptr %t6398
  %r6399 = load i64, ptr %t6398
  ret i64 %r6399
}
define i64 @rt_raw_copy(i64 %a163,i64 %a164,i64 %a165) {
entry:
  %t6400 = alloca i64
  %t6401 = alloca i64
  %t6402 = alloca i64
  %t6404 = alloca i64
  %t6407 = alloca i64
  %t6410 = alloca i64
  %t6416 = alloca i64
  %t6417 = alloca i64
  store i64 %a163, ptr %t6400
  store i64 %a164, ptr %t6401
  store i64 %a165, ptr %t6402
  %r6403 = load i64, ptr %t6400
  store i64 %r6403, ptr %t6404
  %r6405 = load i64, ptr %t6404
  %r6406 = load i64, ptr %t6401
  store i64 %r6406, ptr %t6407
  %r6408 = load i64, ptr %t6407
  %r6409 = load i64, ptr %t6402
  store i64 %r6409, ptr %t6410
  %r6411 = load i64, ptr %t6410
  %r6412 = load i64, ptr %t6404
  %r6413 = load i64, ptr %t6407
  %r6414 = load i64, ptr %t6410
  %r6415 = call i64 @memmove(i64 %r6412, i64 %r6413, i64 %r6414)
  store i64 %r6415, ptr %t6416
  store i64 0, ptr %t6417
  %r6418 = load i64, ptr %t6417
  ret i64 %r6418
}
define i64 @rt_raw_string_addr(i64 %a166) {
entry:
  %t6419 = alloca i64
  %t6421 = alloca i64
  %t6424 = alloca i64
  %t6426 = alloca i64
  %t6429 = alloca i64
  %t6432 = alloca i64
  store i64 %a166, ptr %t6419
  %r6420 = load i64, ptr %t6419
  store i64 %r6420, ptr %t6421
  %r6422 = load i64, ptr %t6421
  %r6423 = call i64 @rt_sv_obj(i64 %r6422)
  store i64 %r6423, ptr %t6424
  %r6425 = load i64, ptr %t6424
  store i64 2, ptr %t6426
  %r6427 = load i64, ptr %t6426
  %r6428 = call i64 @rt_at(i64 %r6425,i64 %r6427)
  store i64 %r6428, ptr %t6429
  %r6430 = load i64, ptr %t6429
  %r6431 = call i64 @rt_peek(i64 %r6430)
  store i64 %r6431, ptr %t6432
  %r6433 = load i64, ptr %t6432
  ret i64 %r6433
}
define i64 @rt_raw_string_from(i64 %a167,i64 %a168) {
entry:
  %t6434 = alloca i64
  %t6435 = alloca i64
  %t6437 = alloca i64
  %t6438 = alloca i64
  %t6443 = alloca i64
  %t6451 = alloca i64
  %t6446 = alloca i64
  %t6453 = alloca i64
  %t6455 = alloca i64
  %t6457 = alloca i64
  %t6458 = alloca i64
  %t6463 = alloca i64
  %t6471 = alloca i64
  %t6474 = alloca i64
  %t6476 = alloca i64
  %t6478 = alloca i64
  %t6481 = alloca i64
  %t6484 = alloca i64
  %t6486 = alloca i64
  %t6488 = alloca i64
  %t6491 = alloca i64
  %t6494 = alloca i64
  %t6497 = alloca i64
  %t6500 = alloca i64
  %t6506 = alloca i64
  %t6508 = alloca i64
  %t6511 = alloca i64
  %t6514 = alloca i64
  %t6466 = alloca i64
  %t6516 = alloca i64
  store i64 %a167, ptr %t6434
  store i64 %a168, ptr %t6435
  %r6436 = load i64, ptr %t6435
  store i64 %r6436, ptr %t6437
  store i64 0, ptr %t6438
  %r6439 = load i64, ptr %t6437
  %r6440 = load i64, ptr %t6438
  %r6441 = icmp slt i64 %r6439, %r6440
  %r6442 = zext i1 %r6441 to i64
  store i64 %r6442, ptr %t6443
  %r6444 = load i64, ptr %t6443
  %r6445 = icmp ne i64 %r6444, 0
  store i64 zeroinitializer, ptr %t6446
  br i1 %r6445, label %L6447, label %L6449
L6447:
  %r6450 = call i64 @rt_sv_fail()
  store i64 %r6450, ptr %t6451
  store i64 0, ptr %t6446
  br label %L6449
L6449:
  %r6452 = call i64 @rt_str_new()
  store i64 %r6452, ptr %t6453
  %r6454 = load i64, ptr %t6453
  store i64 %r6454, ptr %t6455
  %r6456 = load i64, ptr %t6435
  store i64 %r6456, ptr %t6457
  store i64 0, ptr %t6458
  %r6459 = load i64, ptr %t6457
  %r6460 = load i64, ptr %t6458
  %r6461 = icmp ne i64 %r6459, %r6460
  %r6462 = zext i1 %r6461 to i64
  store i64 %r6462, ptr %t6463
  %r6464 = load i64, ptr %t6463
  %r6465 = icmp ne i64 %r6464, 0
  store i64 zeroinitializer, ptr %t6466
  br i1 %r6465, label %L6467, label %L6469
L6467:
  %r6470 = load i64, ptr %t6455
  store i64 %r6470, ptr %t6471
  %r6472 = load i64, ptr %t6471
  %r6473 = call i64 @rt_sv_obj(i64 %r6472)
  store i64 %r6473, ptr %t6474
  %r6475 = load i64, ptr %t6474
  store i64 %r6475, ptr %t6476
  %r6477 = load i64, ptr %t6476
  store i64 %r6477, ptr %t6478
  %r6479 = load i64, ptr %t6478
  %r6480 = load i64, ptr %t6435
  store i64 %r6480, ptr %t6481
  %r6482 = load i64, ptr %t6481
  %r6483 = call i64 @rt_s_reserve(i64 %r6479,i64 %r6482)
  store i64 %r6483, ptr %t6484
  %r6485 = load i64, ptr %t6476
  store i64 %r6485, ptr %t6486
  %r6487 = load i64, ptr %t6486
  store i64 2, ptr %t6488
  %r6489 = load i64, ptr %t6488
  %r6490 = call i64 @rt_at(i64 %r6487,i64 %r6489)
  store i64 %r6490, ptr %t6491
  %r6492 = load i64, ptr %t6491
  %r6493 = call i64 @rt_peek(i64 %r6492)
  store i64 %r6493, ptr %t6494
  %r6495 = load i64, ptr %t6494
  %r6496 = load i64, ptr %t6434
  store i64 %r6496, ptr %t6497
  %r6498 = load i64, ptr %t6497
  %r6499 = load i64, ptr %t6435
  store i64 %r6499, ptr %t6500
  %r6501 = load i64, ptr %t6500
  %r6502 = load i64, ptr %t6494
  %r6503 = load i64, ptr %t6497
  %r6504 = load i64, ptr %t6500
  %r6505 = call i64 @memcpy(i64 %r6502, i64 %r6503, i64 %r6504)
  store i64 %r6505, ptr %t6506
  %r6507 = load i64, ptr %t6476
  store i64 %r6507, ptr %t6508
  %r6509 = load i64, ptr %t6508
  %r6510 = load i64, ptr %t6435
  store i64 %r6510, ptr %t6511
  %r6512 = load i64, ptr %t6511
  %r6513 = call i64 @rt_poke(i64 %r6509,i64 %r6512)
  store i64 %r6513, ptr %t6514
  store i64 0, ptr %t6466
  br label %L6469
L6469:
  %r6515 = load i64, ptr %t6455
  store i64 %r6515, ptr %t6516
  %r6517 = load i64, ptr %t6516
  ret i64 %r6517
}
define i64 @rt_fn_copy(i64 %a169) {
entry:
  %t6518 = alloca i64
  %t6520 = alloca i64
  %t6521 = alloca i64
  %t6526 = alloca i64
  %t6528 = alloca i64
  %t6534 = alloca i64
  %t6535 = alloca i64
  %t6540 = alloca i64
  %t6549 = alloca i64
  %t6544 = alloca i64
  %t6553 = alloca i64
  %t6554 = alloca i64
  %t6558 = alloca i64
  %t6561 = alloca i64
  %t6562 = alloca i64
  %t6566 = alloca i64
  %t6569 = alloca i64
  %t6570 = alloca i64
  %t6574 = alloca i64
  %t6577 = alloca i64
  %t6579 = alloca i64
  store i64 %a169, ptr %t6518
  %r6519 = load i64, ptr %t6518
  store i64 %r6519, ptr %t6520
  store i64 0, ptr %t6521
  %r6522 = load i64, ptr %t6520
  %r6523 = load i64, ptr %t6521
  %r6524 = icmp eq i64 %r6522, %r6523
  %r6525 = zext i1 %r6524 to i64
  store i64 %r6525, ptr %t6526
  %r6527 = load i64, ptr %t6526
  store i64 %r6527, ptr %t6528
  %r6529 = load i64, ptr %t6528
  %r6530 = icmp ne i64 %r6529, 0
  br i1 %r6530, label %L6532, label %L6531
L6531:
  %r6533 = load i64, ptr %t6518
  store i64 %r6533, ptr %t6534
  store i64 -1, ptr %t6535
  %r6536 = load i64, ptr %t6534
  %r6537 = load i64, ptr %t6535
  %r6538 = icmp eq i64 %r6536, %r6537
  %r6539 = zext i1 %r6538 to i64
  store i64 %r6539, ptr %t6540
  %r6541 = load i64, ptr %t6540
  store i64 %r6541, ptr %t6528
  br label %L6532
L6532:
  %r6542 = load i64, ptr %t6528
  %r6543 = icmp ne i64 %r6542, 0
  store i64 zeroinitializer, ptr %t6544
  br i1 %r6543, label %L6545, label %L6547
L6545:
  %r6548 = load i64, ptr %t6518
  store i64 %r6548, ptr %t6549
  %r6550 = load i64, ptr %t6549
  ret i64 %r6550
L6551:
  store i64 0, ptr %t6544
  br label %L6547
L6547:
  %r6552 = load i64, ptr %t6518
  store i64 %r6552, ptr %t6553
  store i64 8, ptr %t6554
  %r6555 = load i64, ptr %t6553
  %r6556 = load i64, ptr %t6554
  %r6557 = call i64 @rt_wadd(i64 %r6555, i64 %r6556, i64 7)
  store i64 %r6557, ptr %t6558
  %r6559 = load i64, ptr %t6558
  %r6560 = load i64, ptr %t6518
  store i64 %r6560, ptr %t6561
  store i64 8, ptr %t6562
  %r6563 = load i64, ptr %t6561
  %r6564 = load i64, ptr %t6562
  %r6565 = call i64 @rt_wadd(i64 %r6563, i64 %r6564, i64 7)
  store i64 %r6565, ptr %t6566
  %r6567 = load i64, ptr %t6566
  %r6568 = call i64 @rt_peek(i64 %r6567)
  store i64 %r6568, ptr %t6569
  store i64 1, ptr %t6570
  %r6571 = load i64, ptr %t6569
  %r6572 = load i64, ptr %t6570
  %r6573 = call i64 @rt_wadd(i64 %r6571, i64 %r6572, i64 7)
  store i64 %r6573, ptr %t6574
  %r6575 = load i64, ptr %t6574
  %r6576 = call i64 @rt_poke(i64 %r6559,i64 %r6575)
  store i64 %r6576, ptr %t6577
  %r6578 = load i64, ptr %t6518
  store i64 %r6578, ptr %t6579
  %r6580 = load i64, ptr %t6579
  ret i64 %r6580
}
define i64 @rt_fn_free(i64 %a170) {
entry:
  %t6581 = alloca i64
  %t6583 = alloca i64
  %t6584 = alloca i64
  %t6589 = alloca i64
  %t6591 = alloca i64
  %t6597 = alloca i64
  %t6598 = alloca i64
  %t6603 = alloca i64
  %t6611 = alloca i64
  %t6607 = alloca i64
  %t6615 = alloca i64
  %t6616 = alloca i64
  %t6620 = alloca i64
  %t6623 = alloca i64
  %t6624 = alloca i64
  %t6628 = alloca i64
  %t6630 = alloca i64
  %t6632 = alloca i64
  %t6633 = alloca i64
  %t6638 = alloca i64
  %t6646 = alloca i64
  %t6647 = alloca i64
  %t6651 = alloca i64
  %t6654 = alloca i64
  %t6657 = alloca i64
  %t6658 = alloca i64
  %t6641 = alloca i64
  %t6662 = alloca i64
  %t6663 = alloca i64
  %t6667 = alloca i64
  %t6670 = alloca i64
  %t6672 = alloca i64
  %t6674 = alloca i64
  %t6675 = alloca i64
  %t6680 = alloca i64
  %t6688 = alloca i64
  %t6691 = alloca i64
  %t6693 = alloca i64
  %t6683 = alloca i64
  %t6699 = alloca i64
  %t6702 = alloca i64
  store i64 %a170, ptr %t6581
  %r6582 = load i64, ptr %t6581
  store i64 %r6582, ptr %t6583
  store i64 0, ptr %t6584
  %r6585 = load i64, ptr %t6583
  %r6586 = load i64, ptr %t6584
  %r6587 = icmp eq i64 %r6585, %r6586
  %r6588 = zext i1 %r6587 to i64
  store i64 %r6588, ptr %t6589
  %r6590 = load i64, ptr %t6589
  store i64 %r6590, ptr %t6591
  %r6592 = load i64, ptr %t6591
  %r6593 = icmp ne i64 %r6592, 0
  br i1 %r6593, label %L6595, label %L6594
L6594:
  %r6596 = load i64, ptr %t6581
  store i64 %r6596, ptr %t6597
  store i64 -1, ptr %t6598
  %r6599 = load i64, ptr %t6597
  %r6600 = load i64, ptr %t6598
  %r6601 = icmp eq i64 %r6599, %r6600
  %r6602 = zext i1 %r6601 to i64
  store i64 %r6602, ptr %t6603
  %r6604 = load i64, ptr %t6603
  store i64 %r6604, ptr %t6591
  br label %L6595
L6595:
  %r6605 = load i64, ptr %t6591
  %r6606 = icmp ne i64 %r6605, 0
  store i64 zeroinitializer, ptr %t6607
  br i1 %r6606, label %L6608, label %L6610
L6608:
  store i64 0, ptr %t6611
  %r6612 = load i64, ptr %t6611
  ret i64 %r6612
L6613:
  store i64 0, ptr %t6607
  br label %L6610
L6610:
  %r6614 = load i64, ptr %t6581
  store i64 %r6614, ptr %t6615
  store i64 8, ptr %t6616
  %r6617 = load i64, ptr %t6615
  %r6618 = load i64, ptr %t6616
  %r6619 = call i64 @rt_wadd(i64 %r6617, i64 %r6618, i64 7)
  store i64 %r6619, ptr %t6620
  %r6621 = load i64, ptr %t6620
  %r6622 = call i64 @rt_peek(i64 %r6621)
  store i64 %r6622, ptr %t6623
  store i64 1, ptr %t6624
  %r6625 = load i64, ptr %t6623
  %r6626 = load i64, ptr %t6624
  %r6627 = call i64 @rt_wsub(i64 %r6625, i64 %r6626, i64 7)
  store i64 %r6627, ptr %t6628
  %r6629 = load i64, ptr %t6628
  store i64 %r6629, ptr %t6630
  %r6631 = load i64, ptr %t6630
  store i64 %r6631, ptr %t6632
  store i64 0, ptr %t6633
  %r6634 = load i64, ptr %t6632
  %r6635 = load i64, ptr %t6633
  %r6636 = icmp sgt i64 %r6634, %r6635
  %r6637 = zext i1 %r6636 to i64
  store i64 %r6637, ptr %t6638
  %r6639 = load i64, ptr %t6638
  %r6640 = icmp ne i64 %r6639, 0
  store i64 zeroinitializer, ptr %t6641
  br i1 %r6640, label %L6642, label %L6644
L6642:
  %r6645 = load i64, ptr %t6581
  store i64 %r6645, ptr %t6646
  store i64 8, ptr %t6647
  %r6648 = load i64, ptr %t6646
  %r6649 = load i64, ptr %t6647
  %r6650 = call i64 @rt_wadd(i64 %r6648, i64 %r6649, i64 7)
  store i64 %r6650, ptr %t6651
  %r6652 = load i64, ptr %t6651
  %r6653 = load i64, ptr %t6630
  store i64 %r6653, ptr %t6654
  %r6655 = load i64, ptr %t6654
  %r6656 = call i64 @rt_poke(i64 %r6652,i64 %r6655)
  store i64 %r6656, ptr %t6657
  store i64 0, ptr %t6658
  %r6659 = load i64, ptr %t6658
  ret i64 %r6659
L6660:
  store i64 0, ptr %t6641
  br label %L6644
L6644:
  %r6661 = load i64, ptr %t6581
  store i64 %r6661, ptr %t6662
  store i64 16, ptr %t6663
  %r6664 = load i64, ptr %t6662
  %r6665 = load i64, ptr %t6663
  %r6666 = call i64 @rt_wadd(i64 %r6664, i64 %r6665, i64 7)
  store i64 %r6666, ptr %t6667
  %r6668 = load i64, ptr %t6667
  %r6669 = call i64 @rt_peek(i64 %r6668)
  store i64 %r6669, ptr %t6670
  %r6671 = load i64, ptr %t6670
  store i64 %r6671, ptr %t6672
  %r6673 = load i64, ptr %t6672
  store i64 %r6673, ptr %t6674
  store i64 0, ptr %t6675
  %r6676 = load i64, ptr %t6674
  %r6677 = load i64, ptr %t6675
  %r6678 = icmp ne i64 %r6676, %r6677
  %r6679 = zext i1 %r6678 to i64
  store i64 %r6679, ptr %t6680
  %r6681 = load i64, ptr %t6680
  %r6682 = icmp ne i64 %r6681, 0
  store i64 zeroinitializer, ptr %t6683
  br i1 %r6682, label %L6684, label %L6686
L6684:
  %r6687 = load i64, ptr %t6672
  store i64 %r6687, ptr %t6688
  %r6689 = load i64, ptr %t6688
  %r6690 = load i64, ptr %t6581
  store i64 %r6690, ptr %t6691
  %r6692 = load i64, ptr %t6691
  store i64 0, ptr %t6693
  %r6694 = load i64, ptr %t6693
  %r6695 = load i64, ptr %t6688
  %r6696 = load i64, ptr %t6691
  %r6697 = load i64, ptr %t6693
  call void @tr_call2v(i64 %r6695, i64 %r6696, i64 %r6697)
  store i64 0, ptr %t6683
  br label %L6686
L6686:
  %r6698 = load i64, ptr %t6581
  store i64 %r6698, ptr %t6699
  %r6700 = load i64, ptr %t6699
  %r6701 = call i64 @rt_box_free(i64 %r6700)
  store i64 %r6701, ptr %t6702
  %r6703 = load i64, ptr %t6702
  ret i64 %r6703
}
define i64 @rt_set_hooks(i64 %a171,i64 %a172) {
entry:
  %t6704 = alloca i64
  %t6705 = alloca i64
  %t6706 = alloca i64
  %t6709 = alloca i64
  %t6712 = alloca i64
  %t6713 = alloca i64
  %t6716 = alloca i64
  %t6719 = alloca i64
  store i64 %a171, ptr %t6704
  store i64 %a172, ptr %t6705
  store i64 11, ptr %t6706
  %r6707 = load i64, ptr %t6706
  %r6708 = load i64, ptr %t6704
  store i64 %r6708, ptr %t6709
  %r6710 = load i64, ptr %t6709
  %r6711 = call i64 @rt_set_st(i64 %r6707,i64 %r6710)
  store i64 %r6711, ptr %t6712
  store i64 12, ptr %t6713
  %r6714 = load i64, ptr %t6713
  %r6715 = load i64, ptr %t6705
  store i64 %r6715, ptr %t6716
  %r6717 = load i64, ptr %t6716
  %r6718 = call i64 @rt_set_st(i64 %r6714,i64 %r6717)
  store i64 %r6718, ptr %t6719
  ret i64 0
}
define i64 @rt_export_enter(i64 %a173,i64 %a174) {
entry:
  %t6720 = alloca i64
  %t6721 = alloca i64
  %t6722 = alloca i64
  %t6725 = alloca i64
  %t6726 = alloca i64
  %t6731 = alloca i64
  %t6738 = alloca i64
  %t6734 = alloca i64
  %t6742 = alloca i64
  %t6745 = alloca i64
  %t6748 = alloca i64
  %t6749 = alloca i64
  store i64 %a173, ptr %t6720
  store i64 %a174, ptr %t6721
  store i64 11, ptr %t6722
  %r6723 = load i64, ptr %t6722
  %r6724 = call i64 @rt_st(i64 %r6723)
  store i64 %r6724, ptr %t6725
  store i64 0, ptr %t6726
  %r6727 = load i64, ptr %t6725
  %r6728 = load i64, ptr %t6726
  %r6729 = icmp ne i64 %r6727, %r6728
  %r6730 = zext i1 %r6729 to i64
  store i64 %r6730, ptr %t6731
  %r6732 = load i64, ptr %t6731
  %r6733 = icmp ne i64 %r6732, 0
  store i64 zeroinitializer, ptr %t6734
  br i1 %r6733, label %L6735, label %L6737
L6735:
  store i64 0, ptr %t6738
  %r6739 = load i64, ptr %t6738
  ret i64 %r6739
L6740:
  store i64 0, ptr %t6734
  br label %L6737
L6737:
  %r6741 = load i64, ptr %t6720
  store i64 %r6741, ptr %t6742
  %r6743 = load i64, ptr %t6742
  %r6744 = load i64, ptr %t6721
  store i64 %r6744, ptr %t6745
  %r6746 = load i64, ptr %t6745
  %r6747 = call i64 @rt_set_hooks(i64 %r6743,i64 %r6746)
  store i64 %r6747, ptr %t6748
  store i64 1, ptr %t6749
  %r6750 = load i64, ptr %t6749
  ret i64 %r6750
}
define i64 @rt_export_leave(i64 %a175) {
entry:
  %t6751 = alloca i64
  %t6753 = alloca i64
  %t6754 = alloca i64
  %t6759 = alloca i64
  %t6762 = alloca i64
  %t6767 = alloca i64
  %t6770 = alloca i64
  %t6771 = alloca i64
  %t6776 = alloca i64
  %t6778 = alloca i64
  %t6783 = alloca i64
  %t6786 = alloca i64
  %t6787 = alloca i64
  %t6792 = alloca i64
  %t6795 = alloca i64
  %t6800 = alloca i64
  %t6803 = alloca i64
  %t6804 = alloca i64
  %t6809 = alloca i64
  %t6818 = alloca i64
  %t6820 = alloca i64
  %t6822 = alloca i64
  %t6823 = alloca i64
  %t6828 = alloca i64
  %t6836 = alloca i64
  %t6831 = alloca i64
  %t6813 = alloca i64
  %t6839 = alloca i64
  %t6840 = alloca i64
  %t6842 = alloca i64
  %t6847 = alloca i64
  %t6848 = alloca i64
  %t6853 = alloca i64
  %t6857 = alloca i64
  %t6859 = alloca i64
  %t6862 = alloca i64
  %t6863 = alloca i64
  %t6867 = alloca i64
  store i64 %a175, ptr %t6751
  %r6752 = load i64, ptr %t6751
  store i64 %r6752, ptr %t6753
  store i64 0, ptr %t6754
  %r6755 = load i64, ptr %t6753
  %r6756 = load i64, ptr %t6754
  %r6757 = icmp eq i64 %r6755, %r6756
  %r6758 = zext i1 %r6757 to i64
  store i64 %r6758, ptr %t6759
  %r6760 = load i64, ptr %t6759
  %r6761 = icmp ne i64 %r6760, 0
  store i64 zeroinitializer, ptr %t6762
  br i1 %r6761, label %L6763, label %L6765
L6763:
  ret i64 0
L6766:
  store i64 0, ptr %t6762
  br label %L6765
L6765:
  store i64 4, ptr %t6767
  %r6768 = load i64, ptr %t6767
  %r6769 = call i64 @rt_st(i64 %r6768)
  store i64 %r6769, ptr %t6770
  store i64 0, ptr %t6771
  %r6772 = load i64, ptr %t6770
  %r6773 = load i64, ptr %t6771
  %r6774 = icmp ne i64 %r6772, %r6773
  %r6775 = zext i1 %r6774 to i64
  store i64 %r6775, ptr %t6776
  %r6777 = load i64, ptr %t6776
  store i64 %r6777, ptr %t6778
  %r6779 = load i64, ptr %t6778
  %r6780 = icmp ne i64 %r6779, 0
  br i1 %r6780, label %L6782, label %L6781
L6781:
  store i64 9, ptr %t6783
  %r6784 = load i64, ptr %t6783
  %r6785 = call i64 @rt_st(i64 %r6784)
  store i64 %r6785, ptr %t6786
  store i64 0, ptr %t6787
  %r6788 = load i64, ptr %t6786
  %r6789 = load i64, ptr %t6787
  %r6790 = icmp ne i64 %r6788, %r6789
  %r6791 = zext i1 %r6790 to i64
  store i64 %r6791, ptr %t6792
  %r6793 = load i64, ptr %t6792
  store i64 %r6793, ptr %t6778
  br label %L6782
L6782:
  %r6794 = load i64, ptr %t6778
  store i64 %r6794, ptr %t6795
  %r6796 = load i64, ptr %t6795
  %r6797 = icmp ne i64 %r6796, 0
  br i1 %r6797, label %L6799, label %L6798
L6798:
  store i64 10, ptr %t6800
  %r6801 = load i64, ptr %t6800
  %r6802 = call i64 @rt_st(i64 %r6801)
  store i64 %r6802, ptr %t6803
  store i64 0, ptr %t6804
  %r6805 = load i64, ptr %t6803
  %r6806 = load i64, ptr %t6804
  %r6807 = icmp ne i64 %r6805, %r6806
  %r6808 = zext i1 %r6807 to i64
  store i64 %r6808, ptr %t6809
  %r6810 = load i64, ptr %t6809
  store i64 %r6810, ptr %t6795
  br label %L6799
L6799:
  %r6811 = load i64, ptr %t6795
  %r6812 = icmp ne i64 %r6811, 0
  store i64 zeroinitializer, ptr %t6813
  br i1 %r6812, label %L6814, label %L6816
L6814:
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
  %r6835 = call i64 @rt_report_leak()
  store i64 %r6835, ptr %t6836
  store i64 0, ptr %t6831
  br label %L6834
L6834:
  %r6837 = load i64, ptr %t6831
  store i64 %r6837, ptr %t6813
  br label %L6816
L6816:
  %r6838 = call i64 @rt_free_tables()
  store i64 %r6838, ptr %t6839
  store i64 0, ptr %t6840
  %r6841 = load i64, ptr %t6840
  store i64 %r6841, ptr %t6842
  br label %L6843
L6843:
  %r6846 = load i64, ptr %t6842
  store i64 %r6846, ptr %t6847
  store i64 16, ptr %t6848
  %r6849 = load i64, ptr %t6847
  %r6850 = load i64, ptr %t6848
  %r6851 = icmp slt i64 %r6849, %r6850
  %r6852 = zext i1 %r6851 to i64
  store i64 %r6852, ptr %t6853
  %r6854 = load i64, ptr %t6853
  %r6855 = icmp ne i64 %r6854, 0
  br i1 %r6855, label %L6844, label %L6845
L6844:
  %r6856 = load i64, ptr %t6842
  store i64 %r6856, ptr %t6857
  %r6858 = load i64, ptr %t6857
  store i64 0, ptr %t6859
  %r6860 = load i64, ptr %t6859
  %r6861 = call i64 @rt_set_st(i64 %r6858,i64 %r6860)
  store i64 %r6861, ptr %t6862
  store i64 1, ptr %t6863
  %r6864 = load i64, ptr %t6842
  %r6865 = load i64, ptr %t6863
  %r6866 = call i64 @rt_wadd(i64 %r6864, i64 %r6865, i64 7)
  store i64 %r6866, ptr %t6867
  %r6868 = load i64, ptr %t6867
  store i64 %r6868, ptr %t6842
  br label %L6843
L6845:
  ret i64 0
}
define i64 @rt_runtime_init() {
entry:
  %t6870 = alloca i64
  %t6872 = alloca i64
  %t6874 = alloca i64
  %t6875 = alloca i64
  %t6880 = alloca i64
  %t6887 = alloca i64
  %t6889 = alloca i64
  %t6892 = alloca i64
  %t6893 = alloca i64
  %t6895 = alloca i64
  %t6898 = alloca i64
  %t6883 = alloca i64
  %r6869 = call i64 @tr_stats_wanted()
  store i64 %r6869, ptr %t6870
  %r6871 = load i64, ptr %t6870
  store i64 %r6871, ptr %t6872
  %r6873 = load i64, ptr %t6872
  store i64 %r6873, ptr %t6874
  store i64 0, ptr %t6875
  %r6876 = load i64, ptr %t6874
  %r6877 = load i64, ptr %t6875
  %r6878 = icmp ne i64 %r6876, %r6877
  %r6879 = zext i1 %r6878 to i64
  store i64 %r6879, ptr %t6880
  %r6881 = load i64, ptr %t6880
  %r6882 = icmp ne i64 %r6881, 0
  store i64 zeroinitializer, ptr %t6883
  br i1 %r6882, label %L6884, label %L6886
L6884:
  store i64 13, ptr %t6887
  %r6888 = load i64, ptr %t6887
  store i64 1, ptr %t6889
  %r6890 = load i64, ptr %t6889
  %r6891 = call i64 @rt_set_st(i64 %r6888,i64 %r6890)
  store i64 %r6891, ptr %t6892
  store i64 3, ptr %t6893
  %r6894 = load i64, ptr %t6893
  store i64 1, ptr %t6895
  %r6896 = load i64, ptr %t6895
  %r6897 = call i64 @rt_set_shared(i64 %r6894,i64 %r6896)
  store i64 %r6897, ptr %t6898
  call void @tr_at_exit()
  store i64 0, ptr %t6883
  br label %L6886
L6886:
  %r6899 = load i64, ptr %t6883
  ret i64 %r6899
}
define i64 @rt_set_stats(i64 %a176) {
entry:
  %t6900 = alloca i64
  %t6901 = alloca i64
  %t6904 = alloca i64
  %t6907 = alloca i64
  store i64 %a176, ptr %t6900
  store i64 13, ptr %t6901
  %r6902 = load i64, ptr %t6901
  %r6903 = load i64, ptr %t6900
  store i64 %r6903, ptr %t6904
  %r6905 = load i64, ptr %t6904
  %r6906 = call i64 @rt_set_st(i64 %r6902,i64 %r6905)
  store i64 %r6906, ptr %t6907
  ret i64 0
}
define i64 @rt_runtime_finish() {
entry:
  %t6908 = alloca i64
  %t6911 = alloca i64
  %t6912 = alloca i64
  %t6917 = alloca i64
  %t6920 = alloca i64
  %t6926 = alloca i64
  %t6927 = alloca i64
  %t6930 = alloca i64
  %t6933 = alloca i64
  %t6935 = alloca i64
  %t6936 = alloca i64
  %t6939 = alloca i64
  %t6942 = alloca i64
  %t6944 = alloca i64
  %t6945 = alloca i64
  %t6948 = alloca i64
  %t6951 = alloca i64
  %t6953 = alloca i64
  %t6954 = alloca i64
  %t6957 = alloca i64
  %t6960 = alloca i64
  %t6962 = alloca i64
  %t6963 = alloca i64
  %t6966 = alloca i64
  %t6969 = alloca i64
  %t6970 = alloca i64
  %t6973 = alloca i64
  store i64 13, ptr %t6908
  %r6909 = load i64, ptr %t6908
  %r6910 = call i64 @rt_st(i64 %r6909)
  store i64 %r6910, ptr %t6911
  store i64 0, ptr %t6912
  %r6913 = load i64, ptr %t6911
  %r6914 = load i64, ptr %t6912
  %r6915 = icmp eq i64 %r6913, %r6914
  %r6916 = zext i1 %r6915 to i64
  store i64 %r6916, ptr %t6917
  %r6918 = load i64, ptr %t6917
  %r6919 = icmp ne i64 %r6918, 0
  store i64 zeroinitializer, ptr %t6920
  br i1 %r6919, label %L6921, label %L6923
L6921:
  ret i64 0
L6924:
  store i64 0, ptr %t6920
  br label %L6923
L6923:
  %r6925 = call i64 @rt_m_stats_a()
  store i64 %r6925, ptr %t6926
  store i64 4, ptr %t6927
  %r6928 = load i64, ptr %t6927
  %r6929 = call i64 @rt_st(i64 %r6928)
  store i64 %r6929, ptr %t6930
  %r6931 = load i64, ptr %t6930
  %r6932 = call i64 @rt_err_int(i64 %r6931)
  store i64 %r6932, ptr %t6933
  %r6934 = call i64 @rt_m_stats_b()
  store i64 %r6934, ptr %t6935
  store i64 9, ptr %t6936
  %r6937 = load i64, ptr %t6936
  %r6938 = call i64 @rt_st(i64 %r6937)
  store i64 %r6938, ptr %t6939
  %r6940 = load i64, ptr %t6939
  %r6941 = call i64 @rt_err_int(i64 %r6940)
  store i64 %r6941, ptr %t6942
  %r6943 = call i64 @rt_m_stats_c()
  store i64 %r6943, ptr %t6944
  store i64 10, ptr %t6945
  %r6946 = load i64, ptr %t6945
  %r6947 = call i64 @rt_st(i64 %r6946)
  store i64 %r6947, ptr %t6948
  %r6949 = load i64, ptr %t6948
  %r6950 = call i64 @rt_err_int(i64 %r6949)
  store i64 %r6950, ptr %t6951
  %r6952 = call i64 @rt_m_stats_d()
  store i64 %r6952, ptr %t6953
  store i64 1, ptr %t6954
  %r6955 = load i64, ptr %t6954
  %r6956 = call i64 @rt_st(i64 %r6955)
  store i64 %r6956, ptr %t6957
  %r6958 = load i64, ptr %t6957
  %r6959 = call i64 @rt_err_int(i64 %r6958)
  store i64 %r6959, ptr %t6960
  %r6961 = call i64 @rt_m_stats_b()
  store i64 %r6961, ptr %t6962
  store i64 6, ptr %t6963
  %r6964 = load i64, ptr %t6963
  %r6965 = call i64 @rt_st(i64 %r6964)
  store i64 %r6965, ptr %t6966
  %r6967 = load i64, ptr %t6966
  %r6968 = call i64 @rt_err_int(i64 %r6967)
  store i64 %r6968, ptr %t6969
  store i64 10, ptr %t6970
  %r6971 = load i64, ptr %t6970
  %r6972 = call i64 @rt_err(i64 %r6971)
  store i64 %r6972, ptr %t6973
  ret i64 0
}
define i64 @rt_m_task_args() {
entry:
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
  store i64 105, ptr %t6974
  %r6975 = load i64, ptr %t6974
  %r6976 = call i64 @rt_err(i64 %r6975)
  store i64 %r6976, ptr %t6977
  store i64 110, ptr %t6978
  %r6979 = load i64, ptr %t6978
  %r6980 = call i64 @rt_err(i64 %r6979)
  store i64 %r6980, ptr %t6981
  store i64 118, ptr %t6982
  %r6983 = load i64, ptr %t6982
  %r6984 = call i64 @rt_err(i64 %r6983)
  store i64 %r6984, ptr %t6985
  store i64 97, ptr %t6986
  %r6987 = load i64, ptr %t6986
  %r6988 = call i64 @rt_err(i64 %r6987)
  store i64 %r6988, ptr %t6989
  store i64 108, ptr %t6990
  %r6991 = load i64, ptr %t6990
  %r6992 = call i64 @rt_err(i64 %r6991)
  store i64 %r6992, ptr %t6993
  store i64 105, ptr %t6994
  %r6995 = load i64, ptr %t6994
  %r6996 = call i64 @rt_err(i64 %r6995)
  store i64 %r6996, ptr %t6997
  store i64 100, ptr %t6998
  %r6999 = load i64, ptr %t6998
  %r7000 = call i64 @rt_err(i64 %r6999)
  store i64 %r7000, ptr %t7001
  store i64 32, ptr %t7002
  %r7003 = load i64, ptr %t7002
  %r7004 = call i64 @rt_err(i64 %r7003)
  store i64 %r7004, ptr %t7005
  store i64 116, ptr %t7006
  %r7007 = load i64, ptr %t7006
  %r7008 = call i64 @rt_err(i64 %r7007)
  store i64 %r7008, ptr %t7009
  store i64 97, ptr %t7010
  %r7011 = load i64, ptr %t7010
  %r7012 = call i64 @rt_err(i64 %r7011)
  store i64 %r7012, ptr %t7013
  store i64 115, ptr %t7014
  %r7015 = load i64, ptr %t7014
  %r7016 = call i64 @rt_err(i64 %r7015)
  store i64 %r7016, ptr %t7017
  store i64 107, ptr %t7018
  %r7019 = load i64, ptr %t7018
  %r7020 = call i64 @rt_err(i64 %r7019)
  store i64 %r7020, ptr %t7021
  store i64 32, ptr %t7022
  %r7023 = load i64, ptr %t7022
  %r7024 = call i64 @rt_err(i64 %r7023)
  store i64 %r7024, ptr %t7025
  store i64 97, ptr %t7026
  %r7027 = load i64, ptr %t7026
  %r7028 = call i64 @rt_err(i64 %r7027)
  store i64 %r7028, ptr %t7029
  store i64 114, ptr %t7030
  %r7031 = load i64, ptr %t7030
  %r7032 = call i64 @rt_err(i64 %r7031)
  store i64 %r7032, ptr %t7033
  store i64 103, ptr %t7034
  %r7035 = load i64, ptr %t7034
  %r7036 = call i64 @rt_err(i64 %r7035)
  store i64 %r7036, ptr %t7037
  store i64 117, ptr %t7038
  %r7039 = load i64, ptr %t7038
  %r7040 = call i64 @rt_err(i64 %r7039)
  store i64 %r7040, ptr %t7041
  store i64 109, ptr %t7042
  %r7043 = load i64, ptr %t7042
  %r7044 = call i64 @rt_err(i64 %r7043)
  store i64 %r7044, ptr %t7045
  store i64 101, ptr %t7046
  %r7047 = load i64, ptr %t7046
  %r7048 = call i64 @rt_err(i64 %r7047)
  store i64 %r7048, ptr %t7049
  store i64 110, ptr %t7050
  %r7051 = load i64, ptr %t7050
  %r7052 = call i64 @rt_err(i64 %r7051)
  store i64 %r7052, ptr %t7053
  store i64 116, ptr %t7054
  %r7055 = load i64, ptr %t7054
  %r7056 = call i64 @rt_err(i64 %r7055)
  store i64 %r7056, ptr %t7057
  store i64 32, ptr %t7058
  %r7059 = load i64, ptr %t7058
  %r7060 = call i64 @rt_err(i64 %r7059)
  store i64 %r7060, ptr %t7061
  store i64 97, ptr %t7062
  %r7063 = load i64, ptr %t7062
  %r7064 = call i64 @rt_err(i64 %r7063)
  store i64 %r7064, ptr %t7065
  store i64 114, ptr %t7066
  %r7067 = load i64, ptr %t7066
  %r7068 = call i64 @rt_err(i64 %r7067)
  store i64 %r7068, ptr %t7069
  store i64 114, ptr %t7070
  %r7071 = load i64, ptr %t7070
  %r7072 = call i64 @rt_err(i64 %r7071)
  store i64 %r7072, ptr %t7073
  store i64 97, ptr %t7074
  %r7075 = load i64, ptr %t7074
  %r7076 = call i64 @rt_err(i64 %r7075)
  store i64 %r7076, ptr %t7077
  store i64 121, ptr %t7078
  %r7079 = load i64, ptr %t7078
  %r7080 = call i64 @rt_err(i64 %r7079)
  store i64 %r7080, ptr %t7081
  ret i64 0
}
define i64 @rt_m_task_alloc() {
entry:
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
  store i64 116, ptr %t7082
  %r7083 = load i64, ptr %t7082
  %r7084 = call i64 @rt_err(i64 %r7083)
  store i64 %r7084, ptr %t7085
  store i64 97, ptr %t7086
  %r7087 = load i64, ptr %t7086
  %r7088 = call i64 @rt_err(i64 %r7087)
  store i64 %r7088, ptr %t7089
  store i64 115, ptr %t7090
  %r7091 = load i64, ptr %t7090
  %r7092 = call i64 @rt_err(i64 %r7091)
  store i64 %r7092, ptr %t7093
  store i64 107, ptr %t7094
  %r7095 = load i64, ptr %t7094
  %r7096 = call i64 @rt_err(i64 %r7095)
  store i64 %r7096, ptr %t7097
  store i64 32, ptr %t7098
  %r7099 = load i64, ptr %t7098
  %r7100 = call i64 @rt_err(i64 %r7099)
  store i64 %r7100, ptr %t7101
  store i64 97, ptr %t7102
  %r7103 = load i64, ptr %t7102
  %r7104 = call i64 @rt_err(i64 %r7103)
  store i64 %r7104, ptr %t7105
  store i64 108, ptr %t7106
  %r7107 = load i64, ptr %t7106
  %r7108 = call i64 @rt_err(i64 %r7107)
  store i64 %r7108, ptr %t7109
  store i64 108, ptr %t7110
  %r7111 = load i64, ptr %t7110
  %r7112 = call i64 @rt_err(i64 %r7111)
  store i64 %r7112, ptr %t7113
  store i64 111, ptr %t7114
  %r7115 = load i64, ptr %t7114
  %r7116 = call i64 @rt_err(i64 %r7115)
  store i64 %r7116, ptr %t7117
  store i64 99, ptr %t7118
  %r7119 = load i64, ptr %t7118
  %r7120 = call i64 @rt_err(i64 %r7119)
  store i64 %r7120, ptr %t7121
  store i64 97, ptr %t7122
  %r7123 = load i64, ptr %t7122
  %r7124 = call i64 @rt_err(i64 %r7123)
  store i64 %r7124, ptr %t7125
  store i64 116, ptr %t7126
  %r7127 = load i64, ptr %t7126
  %r7128 = call i64 @rt_err(i64 %r7127)
  store i64 %r7128, ptr %t7129
  store i64 105, ptr %t7130
  %r7131 = load i64, ptr %t7130
  %r7132 = call i64 @rt_err(i64 %r7131)
  store i64 %r7132, ptr %t7133
  store i64 111, ptr %t7134
  %r7135 = load i64, ptr %t7134
  %r7136 = call i64 @rt_err(i64 %r7135)
  store i64 %r7136, ptr %t7137
  store i64 110, ptr %t7138
  %r7139 = load i64, ptr %t7138
  %r7140 = call i64 @rt_err(i64 %r7139)
  store i64 %r7140, ptr %t7141
  store i64 32, ptr %t7142
  %r7143 = load i64, ptr %t7142
  %r7144 = call i64 @rt_err(i64 %r7143)
  store i64 %r7144, ptr %t7145
  store i64 102, ptr %t7146
  %r7147 = load i64, ptr %t7146
  %r7148 = call i64 @rt_err(i64 %r7147)
  store i64 %r7148, ptr %t7149
  store i64 97, ptr %t7150
  %r7151 = load i64, ptr %t7150
  %r7152 = call i64 @rt_err(i64 %r7151)
  store i64 %r7152, ptr %t7153
  store i64 105, ptr %t7154
  %r7155 = load i64, ptr %t7154
  %r7156 = call i64 @rt_err(i64 %r7155)
  store i64 %r7156, ptr %t7157
  store i64 108, ptr %t7158
  %r7159 = load i64, ptr %t7158
  %r7160 = call i64 @rt_err(i64 %r7159)
  store i64 %r7160, ptr %t7161
  store i64 101, ptr %t7162
  %r7163 = load i64, ptr %t7162
  %r7164 = call i64 @rt_err(i64 %r7163)
  store i64 %r7164, ptr %t7165
  store i64 100, ptr %t7166
  %r7167 = load i64, ptr %t7166
  %r7168 = call i64 @rt_err(i64 %r7167)
  store i64 %r7168, ptr %t7169
  ret i64 0
}
define i64 @rt_m_task_input() {
entry:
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
  store i64 116, ptr %t7170
  %r7171 = load i64, ptr %t7170
  %r7172 = call i64 @rt_err(i64 %r7171)
  store i64 %r7172, ptr %t7173
  store i64 97, ptr %t7174
  %r7175 = load i64, ptr %t7174
  %r7176 = call i64 @rt_err(i64 %r7175)
  store i64 %r7176, ptr %t7177
  store i64 115, ptr %t7178
  %r7179 = load i64, ptr %t7178
  %r7180 = call i64 @rt_err(i64 %r7179)
  store i64 %r7180, ptr %t7181
  store i64 107, ptr %t7182
  %r7183 = load i64, ptr %t7182
  %r7184 = call i64 @rt_err(i64 %r7183)
  store i64 %r7184, ptr %t7185
  store i64 32, ptr %t7186
  %r7187 = load i64, ptr %t7186
  %r7188 = call i64 @rt_err(i64 %r7187)
  store i64 %r7188, ptr %t7189
  store i64 97, ptr %t7190
  %r7191 = load i64, ptr %t7190
  %r7192 = call i64 @rt_err(i64 %r7191)
  store i64 %r7192, ptr %t7193
  store i64 114, ptr %t7194
  %r7195 = load i64, ptr %t7194
  %r7196 = call i64 @rt_err(i64 %r7195)
  store i64 %r7196, ptr %t7197
  store i64 103, ptr %t7198
  %r7199 = load i64, ptr %t7198
  %r7200 = call i64 @rt_err(i64 %r7199)
  store i64 %r7200, ptr %t7201
  store i64 117, ptr %t7202
  %r7203 = load i64, ptr %t7202
  %r7204 = call i64 @rt_err(i64 %r7203)
  store i64 %r7204, ptr %t7205
  store i64 109, ptr %t7206
  %r7207 = load i64, ptr %t7206
  %r7208 = call i64 @rt_err(i64 %r7207)
  store i64 %r7208, ptr %t7209
  store i64 101, ptr %t7210
  %r7211 = load i64, ptr %t7210
  %r7212 = call i64 @rt_err(i64 %r7211)
  store i64 %r7212, ptr %t7213
  store i64 110, ptr %t7214
  %r7215 = load i64, ptr %t7214
  %r7216 = call i64 @rt_err(i64 %r7215)
  store i64 %r7216, ptr %t7217
  store i64 116, ptr %t7218
  %r7219 = load i64, ptr %t7218
  %r7220 = call i64 @rt_err(i64 %r7219)
  store i64 %r7220, ptr %t7221
  store i64 32, ptr %t7222
  %r7223 = load i64, ptr %t7222
  %r7224 = call i64 @rt_err(i64 %r7223)
  store i64 %r7224, ptr %t7225
  store i64 97, ptr %t7226
  %r7227 = load i64, ptr %t7226
  %r7228 = call i64 @rt_err(i64 %r7227)
  store i64 %r7228, ptr %t7229
  store i64 108, ptr %t7230
  %r7231 = load i64, ptr %t7230
  %r7232 = call i64 @rt_err(i64 %r7231)
  store i64 %r7232, ptr %t7233
  store i64 108, ptr %t7234
  %r7235 = load i64, ptr %t7234
  %r7236 = call i64 @rt_err(i64 %r7235)
  store i64 %r7236, ptr %t7237
  store i64 111, ptr %t7238
  %r7239 = load i64, ptr %t7238
  %r7240 = call i64 @rt_err(i64 %r7239)
  store i64 %r7240, ptr %t7241
  store i64 99, ptr %t7242
  %r7243 = load i64, ptr %t7242
  %r7244 = call i64 @rt_err(i64 %r7243)
  store i64 %r7244, ptr %t7245
  store i64 97, ptr %t7246
  %r7247 = load i64, ptr %t7246
  %r7248 = call i64 @rt_err(i64 %r7247)
  store i64 %r7248, ptr %t7249
  store i64 116, ptr %t7250
  %r7251 = load i64, ptr %t7250
  %r7252 = call i64 @rt_err(i64 %r7251)
  store i64 %r7252, ptr %t7253
  store i64 105, ptr %t7254
  %r7255 = load i64, ptr %t7254
  %r7256 = call i64 @rt_err(i64 %r7255)
  store i64 %r7256, ptr %t7257
  store i64 111, ptr %t7258
  %r7259 = load i64, ptr %t7258
  %r7260 = call i64 @rt_err(i64 %r7259)
  store i64 %r7260, ptr %t7261
  store i64 110, ptr %t7262
  %r7263 = load i64, ptr %t7262
  %r7264 = call i64 @rt_err(i64 %r7263)
  store i64 %r7264, ptr %t7265
  store i64 32, ptr %t7266
  %r7267 = load i64, ptr %t7266
  %r7268 = call i64 @rt_err(i64 %r7267)
  store i64 %r7268, ptr %t7269
  store i64 102, ptr %t7270
  %r7271 = load i64, ptr %t7270
  %r7272 = call i64 @rt_err(i64 %r7271)
  store i64 %r7272, ptr %t7273
  store i64 97, ptr %t7274
  %r7275 = load i64, ptr %t7274
  %r7276 = call i64 @rt_err(i64 %r7275)
  store i64 %r7276, ptr %t7277
  store i64 105, ptr %t7278
  %r7279 = load i64, ptr %t7278
  %r7280 = call i64 @rt_err(i64 %r7279)
  store i64 %r7280, ptr %t7281
  store i64 108, ptr %t7282
  %r7283 = load i64, ptr %t7282
  %r7284 = call i64 @rt_err(i64 %r7283)
  store i64 %r7284, ptr %t7285
  store i64 101, ptr %t7286
  %r7287 = load i64, ptr %t7286
  %r7288 = call i64 @rt_err(i64 %r7287)
  store i64 %r7288, ptr %t7289
  store i64 100, ptr %t7290
  %r7291 = load i64, ptr %t7290
  %r7292 = call i64 @rt_err(i64 %r7291)
  store i64 %r7292, ptr %t7293
  ret i64 0
}
define i64 @rt_m_task_start() {
entry:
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
  %t7374 = alloca i64
  %t7377 = alloca i64
  %t7378 = alloca i64
  %t7381 = alloca i64
  store i64 119, ptr %t7294
  %r7295 = load i64, ptr %t7294
  %r7296 = call i64 @rt_err(i64 %r7295)
  store i64 %r7296, ptr %t7297
  store i64 111, ptr %t7298
  %r7299 = load i64, ptr %t7298
  %r7300 = call i64 @rt_err(i64 %r7299)
  store i64 %r7300, ptr %t7301
  store i64 114, ptr %t7302
  %r7303 = load i64, ptr %t7302
  %r7304 = call i64 @rt_err(i64 %r7303)
  store i64 %r7304, ptr %t7305
  store i64 107, ptr %t7306
  %r7307 = load i64, ptr %t7306
  %r7308 = call i64 @rt_err(i64 %r7307)
  store i64 %r7308, ptr %t7309
  store i64 101, ptr %t7310
  %r7311 = load i64, ptr %t7310
  %r7312 = call i64 @rt_err(i64 %r7311)
  store i64 %r7312, ptr %t7313
  store i64 114, ptr %t7314
  %r7315 = load i64, ptr %t7314
  %r7316 = call i64 @rt_err(i64 %r7315)
  store i64 %r7316, ptr %t7317
  store i64 32, ptr %t7318
  %r7319 = load i64, ptr %t7318
  %r7320 = call i64 @rt_err(i64 %r7319)
  store i64 %r7320, ptr %t7321
  store i64 99, ptr %t7322
  %r7323 = load i64, ptr %t7322
  %r7324 = call i64 @rt_err(i64 %r7323)
  store i64 %r7324, ptr %t7325
  store i64 114, ptr %t7326
  %r7327 = load i64, ptr %t7326
  %r7328 = call i64 @rt_err(i64 %r7327)
  store i64 %r7328, ptr %t7329
  store i64 101, ptr %t7330
  %r7331 = load i64, ptr %t7330
  %r7332 = call i64 @rt_err(i64 %r7331)
  store i64 %r7332, ptr %t7333
  store i64 97, ptr %t7334
  %r7335 = load i64, ptr %t7334
  %r7336 = call i64 @rt_err(i64 %r7335)
  store i64 %r7336, ptr %t7337
  store i64 116, ptr %t7338
  %r7339 = load i64, ptr %t7338
  %r7340 = call i64 @rt_err(i64 %r7339)
  store i64 %r7340, ptr %t7341
  store i64 105, ptr %t7342
  %r7343 = load i64, ptr %t7342
  %r7344 = call i64 @rt_err(i64 %r7343)
  store i64 %r7344, ptr %t7345
  store i64 111, ptr %t7346
  %r7347 = load i64, ptr %t7346
  %r7348 = call i64 @rt_err(i64 %r7347)
  store i64 %r7348, ptr %t7349
  store i64 110, ptr %t7350
  %r7351 = load i64, ptr %t7350
  %r7352 = call i64 @rt_err(i64 %r7351)
  store i64 %r7352, ptr %t7353
  store i64 32, ptr %t7354
  %r7355 = load i64, ptr %t7354
  %r7356 = call i64 @rt_err(i64 %r7355)
  store i64 %r7356, ptr %t7357
  store i64 102, ptr %t7358
  %r7359 = load i64, ptr %t7358
  %r7360 = call i64 @rt_err(i64 %r7359)
  store i64 %r7360, ptr %t7361
  store i64 97, ptr %t7362
  %r7363 = load i64, ptr %t7362
  %r7364 = call i64 @rt_err(i64 %r7363)
  store i64 %r7364, ptr %t7365
  store i64 105, ptr %t7366
  %r7367 = load i64, ptr %t7366
  %r7368 = call i64 @rt_err(i64 %r7367)
  store i64 %r7368, ptr %t7369
  store i64 108, ptr %t7370
  %r7371 = load i64, ptr %t7370
  %r7372 = call i64 @rt_err(i64 %r7371)
  store i64 %r7372, ptr %t7373
  store i64 101, ptr %t7374
  %r7375 = load i64, ptr %t7374
  %r7376 = call i64 @rt_err(i64 %r7375)
  store i64 %r7376, ptr %t7377
  store i64 100, ptr %t7378
  %r7379 = load i64, ptr %t7378
  %r7380 = call i64 @rt_err(i64 %r7379)
  store i64 %r7380, ptr %t7381
  ret i64 0
}
define i64 @rt_m_task_join() {
entry:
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
  store i64 106, ptr %t7382
  %r7383 = load i64, ptr %t7382
  %r7384 = call i64 @rt_err(i64 %r7383)
  store i64 %r7384, ptr %t7385
  store i64 111, ptr %t7386
  %r7387 = load i64, ptr %t7386
  %r7388 = call i64 @rt_err(i64 %r7387)
  store i64 %r7388, ptr %t7389
  store i64 105, ptr %t7390
  %r7391 = load i64, ptr %t7390
  %r7392 = call i64 @rt_err(i64 %r7391)
  store i64 %r7392, ptr %t7393
  store i64 110, ptr %t7394
  %r7395 = load i64, ptr %t7394
  %r7396 = call i64 @rt_err(i64 %r7395)
  store i64 %r7396, ptr %t7397
  store i64 32, ptr %t7398
  %r7399 = load i64, ptr %t7398
  %r7400 = call i64 @rt_err(i64 %r7399)
  store i64 %r7400, ptr %t7401
  store i64 102, ptr %t7402
  %r7403 = load i64, ptr %t7402
  %r7404 = call i64 @rt_err(i64 %r7403)
  store i64 %r7404, ptr %t7405
  store i64 97, ptr %t7406
  %r7407 = load i64, ptr %t7406
  %r7408 = call i64 @rt_err(i64 %r7407)
  store i64 %r7408, ptr %t7409
  store i64 105, ptr %t7410
  %r7411 = load i64, ptr %t7410
  %r7412 = call i64 @rt_err(i64 %r7411)
  store i64 %r7412, ptr %t7413
  store i64 108, ptr %t7414
  %r7415 = load i64, ptr %t7414
  %r7416 = call i64 @rt_err(i64 %r7415)
  store i64 %r7416, ptr %t7417
  store i64 101, ptr %t7418
  %r7419 = load i64, ptr %t7418
  %r7420 = call i64 @rt_err(i64 %r7419)
  store i64 %r7420, ptr %t7421
  store i64 100, ptr %t7422
  %r7423 = load i64, ptr %t7422
  %r7424 = call i64 @rt_err(i64 %r7423)
  store i64 %r7424, ptr %t7425
  ret i64 0
}
define i64 @rt_m_sig_alloc() {
entry:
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
  store i64 115, ptr %t7426
  %r7427 = load i64, ptr %t7426
  %r7428 = call i64 @rt_err(i64 %r7427)
  store i64 %r7428, ptr %t7429
  store i64 105, ptr %t7430
  %r7431 = load i64, ptr %t7430
  %r7432 = call i64 @rt_err(i64 %r7431)
  store i64 %r7432, ptr %t7433
  store i64 103, ptr %t7434
  %r7435 = load i64, ptr %t7434
  %r7436 = call i64 @rt_err(i64 %r7435)
  store i64 %r7436, ptr %t7437
  store i64 110, ptr %t7438
  %r7439 = load i64, ptr %t7438
  %r7440 = call i64 @rt_err(i64 %r7439)
  store i64 %r7440, ptr %t7441
  store i64 97, ptr %t7442
  %r7443 = load i64, ptr %t7442
  %r7444 = call i64 @rt_err(i64 %r7443)
  store i64 %r7444, ptr %t7445
  store i64 108, ptr %t7446
  %r7447 = load i64, ptr %t7446
  %r7448 = call i64 @rt_err(i64 %r7447)
  store i64 %r7448, ptr %t7449
  store i64 32, ptr %t7450
  %r7451 = load i64, ptr %t7450
  %r7452 = call i64 @rt_err(i64 %r7451)
  store i64 %r7452, ptr %t7453
  store i64 97, ptr %t7454
  %r7455 = load i64, ptr %t7454
  %r7456 = call i64 @rt_err(i64 %r7455)
  store i64 %r7456, ptr %t7457
  store i64 108, ptr %t7458
  %r7459 = load i64, ptr %t7458
  %r7460 = call i64 @rt_err(i64 %r7459)
  store i64 %r7460, ptr %t7461
  store i64 108, ptr %t7462
  %r7463 = load i64, ptr %t7462
  %r7464 = call i64 @rt_err(i64 %r7463)
  store i64 %r7464, ptr %t7465
  store i64 111, ptr %t7466
  %r7467 = load i64, ptr %t7466
  %r7468 = call i64 @rt_err(i64 %r7467)
  store i64 %r7468, ptr %t7469
  store i64 99, ptr %t7470
  %r7471 = load i64, ptr %t7470
  %r7472 = call i64 @rt_err(i64 %r7471)
  store i64 %r7472, ptr %t7473
  store i64 97, ptr %t7474
  %r7475 = load i64, ptr %t7474
  %r7476 = call i64 @rt_err(i64 %r7475)
  store i64 %r7476, ptr %t7477
  store i64 116, ptr %t7478
  %r7479 = load i64, ptr %t7478
  %r7480 = call i64 @rt_err(i64 %r7479)
  store i64 %r7480, ptr %t7481
  store i64 105, ptr %t7482
  %r7483 = load i64, ptr %t7482
  %r7484 = call i64 @rt_err(i64 %r7483)
  store i64 %r7484, ptr %t7485
  store i64 111, ptr %t7486
  %r7487 = load i64, ptr %t7486
  %r7488 = call i64 @rt_err(i64 %r7487)
  store i64 %r7488, ptr %t7489
  store i64 110, ptr %t7490
  %r7491 = load i64, ptr %t7490
  %r7492 = call i64 @rt_err(i64 %r7491)
  store i64 %r7492, ptr %t7493
  store i64 32, ptr %t7494
  %r7495 = load i64, ptr %t7494
  %r7496 = call i64 @rt_err(i64 %r7495)
  store i64 %r7496, ptr %t7497
  store i64 102, ptr %t7498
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
  store i64 108, ptr %t7510
  %r7511 = load i64, ptr %t7510
  %r7512 = call i64 @rt_err(i64 %r7511)
  store i64 %r7512, ptr %t7513
  store i64 101, ptr %t7514
  %r7515 = load i64, ptr %t7514
  %r7516 = call i64 @rt_err(i64 %r7515)
  store i64 %r7516, ptr %t7517
  store i64 100, ptr %t7518
  %r7519 = load i64, ptr %t7518
  %r7520 = call i64 @rt_err(i64 %r7519)
  store i64 %r7520, ptr %t7521
  ret i64 0
}
define i64 @rt_m_sig_wait() {
entry:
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
  store i64 115, ptr %t7522
  %r7523 = load i64, ptr %t7522
  %r7524 = call i64 @rt_err(i64 %r7523)
  store i64 %r7524, ptr %t7525
  store i64 105, ptr %t7526
  %r7527 = load i64, ptr %t7526
  %r7528 = call i64 @rt_err(i64 %r7527)
  store i64 %r7528, ptr %t7529
  store i64 103, ptr %t7530
  %r7531 = load i64, ptr %t7530
  %r7532 = call i64 @rt_err(i64 %r7531)
  store i64 %r7532, ptr %t7533
  store i64 110, ptr %t7534
  %r7535 = load i64, ptr %t7534
  %r7536 = call i64 @rt_err(i64 %r7535)
  store i64 %r7536, ptr %t7537
  store i64 97, ptr %t7538
  %r7539 = load i64, ptr %t7538
  %r7540 = call i64 @rt_err(i64 %r7539)
  store i64 %r7540, ptr %t7541
  store i64 108, ptr %t7542
  %r7543 = load i64, ptr %t7542
  %r7544 = call i64 @rt_err(i64 %r7543)
  store i64 %r7544, ptr %t7545
  store i64 32, ptr %t7546
  %r7547 = load i64, ptr %t7546
  %r7548 = call i64 @rt_err(i64 %r7547)
  store i64 %r7548, ptr %t7549
  store i64 119, ptr %t7550
  %r7551 = load i64, ptr %t7550
  %r7552 = call i64 @rt_err(i64 %r7551)
  store i64 %r7552, ptr %t7553
  store i64 97, ptr %t7554
  %r7555 = load i64, ptr %t7554
  %r7556 = call i64 @rt_err(i64 %r7555)
  store i64 %r7556, ptr %t7557
  store i64 105, ptr %t7558
  %r7559 = load i64, ptr %t7558
  %r7560 = call i64 @rt_err(i64 %r7559)
  store i64 %r7560, ptr %t7561
  store i64 116, ptr %t7562
  %r7563 = load i64, ptr %t7562
  %r7564 = call i64 @rt_err(i64 %r7563)
  store i64 %r7564, ptr %t7565
  store i64 32, ptr %t7566
  %r7567 = load i64, ptr %t7566
  %r7568 = call i64 @rt_err(i64 %r7567)
  store i64 %r7568, ptr %t7569
  store i64 102, ptr %t7570
  %r7571 = load i64, ptr %t7570
  %r7572 = call i64 @rt_err(i64 %r7571)
  store i64 %r7572, ptr %t7573
  store i64 97, ptr %t7574
  %r7575 = load i64, ptr %t7574
  %r7576 = call i64 @rt_err(i64 %r7575)
  store i64 %r7576, ptr %t7577
  store i64 105, ptr %t7578
  %r7579 = load i64, ptr %t7578
  %r7580 = call i64 @rt_err(i64 %r7579)
  store i64 %r7580, ptr %t7581
  store i64 108, ptr %t7582
  %r7583 = load i64, ptr %t7582
  %r7584 = call i64 @rt_err(i64 %r7583)
  store i64 %r7584, ptr %t7585
  store i64 101, ptr %t7586
  %r7587 = load i64, ptr %t7586
  %r7588 = call i64 @rt_err(i64 %r7587)
  store i64 %r7588, ptr %t7589
  store i64 100, ptr %t7590
  %r7591 = load i64, ptr %t7590
  %r7592 = call i64 @rt_err(i64 %r7591)
  store i64 %r7592, ptr %t7593
  ret i64 0
}
define i64 @rt_m_task_leak() {
entry:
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
  %t7666 = alloca i64
  %t7669 = alloca i64
  %t7670 = alloca i64
  %t7673 = alloca i64
  %t7674 = alloca i64
  %t7677 = alloca i64
  %t7678 = alloca i64
  %t7681 = alloca i64
  %t7682 = alloca i64
  %t7685 = alloca i64
  %t7686 = alloca i64
  %t7689 = alloca i64
  %t7690 = alloca i64
  %t7693 = alloca i64
  %t7694 = alloca i64
  %t7697 = alloca i64
  %t7698 = alloca i64
  %t7701 = alloca i64
  %t7702 = alloca i64
  %t7705 = alloca i64
  %t7706 = alloca i64
  %t7709 = alloca i64
  %t7710 = alloca i64
  %t7713 = alloca i64
  %t7714 = alloca i64
  %t7717 = alloca i64
  store i64 116, ptr %t7594
  %r7595 = load i64, ptr %t7594
  %r7596 = call i64 @rt_err(i64 %r7595)
  store i64 %r7596, ptr %t7597
  store i64 114, ptr %t7598
  %r7599 = load i64, ptr %t7598
  %r7600 = call i64 @rt_err(i64 %r7599)
  store i64 %r7600, ptr %t7601
  store i64 97, ptr %t7602
  %r7603 = load i64, ptr %t7602
  %r7604 = call i64 @rt_err(i64 %r7603)
  store i64 %r7604, ptr %t7605
  store i64 105, ptr %t7606
  %r7607 = load i64, ptr %t7606
  %r7608 = call i64 @rt_err(i64 %r7607)
  store i64 %r7608, ptr %t7609
  store i64 110, ptr %t7610
  %r7611 = load i64, ptr %t7610
  %r7612 = call i64 @rt_err(i64 %r7611)
  store i64 %r7612, ptr %t7613
  store i64 45, ptr %t7614
  %r7615 = load i64, ptr %t7614
  %r7616 = call i64 @rt_err(i64 %r7615)
  store i64 %r7616, ptr %t7617
  store i64 115, ptr %t7618
  %r7619 = load i64, ptr %t7618
  %r7620 = call i64 @rt_err(i64 %r7619)
  store i64 %r7620, ptr %t7621
  store i64 116, ptr %t7622
  %r7623 = load i64, ptr %t7622
  %r7624 = call i64 @rt_err(i64 %r7623)
  store i64 %r7624, ptr %t7625
  store i64 97, ptr %t7626
  %r7627 = load i64, ptr %t7626
  %r7628 = call i64 @rt_err(i64 %r7627)
  store i64 %r7628, ptr %t7629
  store i64 116, ptr %t7630
  %r7631 = load i64, ptr %t7630
  %r7632 = call i64 @rt_err(i64 %r7631)
  store i64 %r7632, ptr %t7633
  store i64 115, ptr %t7634
  %r7635 = load i64, ptr %t7634
  %r7636 = call i64 @rt_err(i64 %r7635)
  store i64 %r7636, ptr %t7637
  store i64 58, ptr %t7638
  %r7639 = load i64, ptr %t7638
  %r7640 = call i64 @rt_err(i64 %r7639)
  store i64 %r7640, ptr %t7641
  store i64 32, ptr %t7642
  %r7643 = load i64, ptr %t7642
  %r7644 = call i64 @rt_err(i64 %r7643)
  store i64 %r7644, ptr %t7645
  store i64 116, ptr %t7646
  %r7647 = load i64, ptr %t7646
  %r7648 = call i64 @rt_err(i64 %r7647)
  store i64 %r7648, ptr %t7649
  store i64 97, ptr %t7650
  %r7651 = load i64, ptr %t7650
  %r7652 = call i64 @rt_err(i64 %r7651)
  store i64 %r7652, ptr %t7653
  store i64 115, ptr %t7654
  %r7655 = load i64, ptr %t7654
  %r7656 = call i64 @rt_err(i64 %r7655)
  store i64 %r7656, ptr %t7657
  store i64 107, ptr %t7658
  %r7659 = load i64, ptr %t7658
  %r7660 = call i64 @rt_err(i64 %r7659)
  store i64 %r7660, ptr %t7661
  store i64 32, ptr %t7662
  %r7663 = load i64, ptr %t7662
  %r7664 = call i64 @rt_err(i64 %r7663)
  store i64 %r7664, ptr %t7665
  store i64 108, ptr %t7666
  %r7667 = load i64, ptr %t7666
  %r7668 = call i64 @rt_err(i64 %r7667)
  store i64 %r7668, ptr %t7669
  store i64 101, ptr %t7670
  %r7671 = load i64, ptr %t7670
  %r7672 = call i64 @rt_err(i64 %r7671)
  store i64 %r7672, ptr %t7673
  store i64 97, ptr %t7674
  %r7675 = load i64, ptr %t7674
  %r7676 = call i64 @rt_err(i64 %r7675)
  store i64 %r7676, ptr %t7677
  store i64 107, ptr %t7678
  %r7679 = load i64, ptr %t7678
  %r7680 = call i64 @rt_err(i64 %r7679)
  store i64 %r7680, ptr %t7681
  store i64 32, ptr %t7682
  %r7683 = load i64, ptr %t7682
  %r7684 = call i64 @rt_err(i64 %r7683)
  store i64 %r7684, ptr %t7685
  store i64 115, ptr %t7686
  %r7687 = load i64, ptr %t7686
  %r7688 = call i64 @rt_err(i64 %r7687)
  store i64 %r7688, ptr %t7689
  store i64 116, ptr %t7690
  %r7691 = load i64, ptr %t7690
  %r7692 = call i64 @rt_err(i64 %r7691)
  store i64 %r7692, ptr %t7693
  store i64 114, ptr %t7694
  %r7695 = load i64, ptr %t7694
  %r7696 = call i64 @rt_err(i64 %r7695)
  store i64 %r7696, ptr %t7697
  store i64 105, ptr %t7698
  %r7699 = load i64, ptr %t7698
  %r7700 = call i64 @rt_err(i64 %r7699)
  store i64 %r7700, ptr %t7701
  store i64 110, ptr %t7702
  %r7703 = load i64, ptr %t7702
  %r7704 = call i64 @rt_err(i64 %r7703)
  store i64 %r7704, ptr %t7705
  store i64 103, ptr %t7706
  %r7707 = load i64, ptr %t7706
  %r7708 = call i64 @rt_err(i64 %r7707)
  store i64 %r7708, ptr %t7709
  store i64 115, ptr %t7710
  %r7711 = load i64, ptr %t7710
  %r7712 = call i64 @rt_err(i64 %r7711)
  store i64 %r7712, ptr %t7713
  store i64 61, ptr %t7714
  %r7715 = load i64, ptr %t7714
  %r7716 = call i64 @rt_err(i64 %r7715)
  store i64 %r7716, ptr %t7717
  ret i64 0
}
define i64 @rt_task_fail() {
entry:
  %t7719 = alloca i64
  %r7718 = call i64 @rt_die()
  store i64 %r7718, ptr %t7719
  %r7720 = load i64, ptr %t7719
  ret i64 %r7720
}
define i64 @rt_shared(i64 %a177) {
entry:
  %t7721 = alloca i64
  %t7723 = alloca i64
  %t7725 = alloca i64
  %t7727 = alloca i64
  %t7730 = alloca i64
  %t7733 = alloca i64
  %t7736 = alloca i64
  store i64 %a177, ptr %t7721
  %r7722 = call i64 @tr_shared()
  store i64 %r7722, ptr %t7723
  %r7724 = load i64, ptr %t7723
  store i64 %r7724, ptr %t7725
  %r7726 = load i64, ptr %t7725
  store i64 %r7726, ptr %t7727
  %r7728 = load i64, ptr %t7727
  %r7729 = load i64, ptr %t7721
  store i64 %r7729, ptr %t7730
  %r7731 = load i64, ptr %t7730
  %r7732 = call i64 @rt_at(i64 %r7728,i64 %r7731)
  store i64 %r7732, ptr %t7733
  %r7734 = load i64, ptr %t7733
  %r7735 = call i64 @rt_peek(i64 %r7734)
  store i64 %r7735, ptr %t7736
  %r7737 = load i64, ptr %t7736
  ret i64 %r7737
}
define i64 @rt_set_shared(i64 %a178,i64 %a179) {
entry:
  %t7738 = alloca i64
  %t7739 = alloca i64
  %t7741 = alloca i64
  %t7743 = alloca i64
  %t7745 = alloca i64
  %t7748 = alloca i64
  %t7751 = alloca i64
  %t7754 = alloca i64
  %t7757 = alloca i64
  store i64 %a178, ptr %t7738
  store i64 %a179, ptr %t7739
  %r7740 = call i64 @tr_shared()
  store i64 %r7740, ptr %t7741
  %r7742 = load i64, ptr %t7741
  store i64 %r7742, ptr %t7743
  %r7744 = load i64, ptr %t7743
  store i64 %r7744, ptr %t7745
  %r7746 = load i64, ptr %t7745
  %r7747 = load i64, ptr %t7738
  store i64 %r7747, ptr %t7748
  %r7749 = load i64, ptr %t7748
  %r7750 = call i64 @rt_at(i64 %r7746,i64 %r7749)
  store i64 %r7750, ptr %t7751
  %r7752 = load i64, ptr %t7751
  %r7753 = load i64, ptr %t7739
  store i64 %r7753, ptr %t7754
  %r7755 = load i64, ptr %t7754
  %r7756 = call i64 @rt_poke(i64 %r7752,i64 %r7755)
  store i64 %r7756, ptr %t7757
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
  %t7758 = alloca i64
  %t7761 = alloca i64
  %t7762 = alloca i64
  %t7767 = alloca i64
  %t7774 = alloca i64
  %t7776 = alloca i64
  %t7779 = alloca i64
  %t7770 = alloca i64
  store i64 2, ptr %t7758
  %r7759 = load i64, ptr %t7758
  %r7760 = call i64 @rt_shared(i64 %r7759)
  store i64 %r7760, ptr %t7761
  store i64 0, ptr %t7762
  %r7763 = load i64, ptr %t7761
  %r7764 = load i64, ptr %t7762
  %r7765 = icmp eq i64 %r7763, %r7764
  %r7766 = zext i1 %r7765 to i64
  store i64 %r7766, ptr %t7767
  %r7768 = load i64, ptr %t7767
  %r7769 = icmp ne i64 %r7768, 0
  store i64 zeroinitializer, ptr %t7770
  br i1 %r7769, label %L7771, label %L7773
L7771:
  call void @tr_sync_init()
  store i64 2, ptr %t7774
  %r7775 = load i64, ptr %t7774
  store i64 1, ptr %t7776
  %r7777 = load i64, ptr %t7776
  %r7778 = call i64 @rt_set_shared(i64 %r7775,i64 %r7777)
  store i64 %r7778, ptr %t7779
  store i64 0, ptr %t7770
  br label %L7773
L7773:
  %r7780 = load i64, ptr %t7770
  ret i64 %r7780
}
define i64 @rt_task_spawn(i64 %a180,i64 %a181,i64 %a182) {
entry:
  %t7781 = alloca i64
  %t7782 = alloca i64
  %t7783 = alloca i64
  %t7785 = alloca i64
  %t7786 = alloca i64
  %t7791 = alloca i64
  %t7793 = alloca i64
  %t7799 = alloca i64
  %t7800 = alloca i64
  %t7805 = alloca i64
  %t7808 = alloca i64
  %t7814 = alloca i64
  %t7815 = alloca i64
  %t7820 = alloca i64
  %t7822 = alloca i64
  %t7828 = alloca i64
  %t7829 = alloca i64
  %t7834 = alloca i64
  %t7844 = alloca i64
  %t7846 = alloca i64
  %t7848 = alloca i64
  %t7839 = alloca i64
  %t7852 = alloca i64
  %t7853 = alloca i64
  %t7857 = alloca i64
  %t7859 = alloca i64
  %t7861 = alloca i64
  %t7862 = alloca i64
  %t7867 = alloca i64
  %t7875 = alloca i64
  %t7877 = alloca i64
  %t7879 = alloca i64
  %t7870 = alloca i64
  %t7883 = alloca i64
  %t7885 = alloca i64
  %t7888 = alloca i64
  %t7890 = alloca i64
  %t7891 = alloca i64
  %t7895 = alloca i64
  %t7897 = alloca i64
  %t7900 = alloca i64
  %t7902 = alloca i64
  %t7903 = alloca i64
  %t7907 = alloca i64
  %t7909 = alloca i64
  %t7912 = alloca i64
  %t7914 = alloca i64
  %t7915 = alloca i64
  %t7919 = alloca i64
  %t7921 = alloca i64
  %t7924 = alloca i64
  %t7926 = alloca i64
  %t7927 = alloca i64
  %t7931 = alloca i64
  %t7934 = alloca i64
  %t7937 = alloca i64
  %t7939 = alloca i64
  %t7940 = alloca i64
  %t7945 = alloca i64
  %t7953 = alloca i64
  %t7954 = alloca i64
  %t7958 = alloca i64
  %t7962 = alloca i64
  %t7964 = alloca i64
  %t7966 = alloca i64
  %t7967 = alloca i64
  %t7972 = alloca i64
  %t7980 = alloca i64
  %t7982 = alloca i64
  %t7984 = alloca i64
  %t7975 = alloca i64
  %t7988 = alloca i64
  %t7991 = alloca i64
  %t7994 = alloca i64
  %t7995 = alloca i64
  %t7999 = alloca i64
  %t8005 = alloca i64
  %t8007 = alloca i64
  %t8008 = alloca i64
  %t8012 = alloca i64
  %t8015 = alloca i64
  %t8018 = alloca i64
  %t7948 = alloca i64
  %t8020 = alloca i64
  %t8023 = alloca i64
  %t8028 = alloca i64
  %t8030 = alloca i64
  %t8032 = alloca i64
  %t8033 = alloca i64
  %t8038 = alloca i64
  %t8046 = alloca i64
  %t8048 = alloca i64
  %t8050 = alloca i64
  %t8041 = alloca i64
  %t8054 = alloca i64
  %t8057 = alloca i64
  %t8060 = alloca i64
  %t8062 = alloca i64
  store i64 %a180, ptr %t7781
  store i64 %a181, ptr %t7782
  store i64 %a182, ptr %t7783
  %r7784 = load i64, ptr %t7783
  store i64 %r7784, ptr %t7785
  store i64 0, ptr %t7786
  %r7787 = load i64, ptr %t7785
  %r7788 = load i64, ptr %t7786
  %r7789 = icmp slt i64 %r7787, %r7788
  %r7790 = zext i1 %r7789 to i64
  store i64 %r7790, ptr %t7791
  %r7792 = load i64, ptr %t7791
  store i64 %r7792, ptr %t7793
  %r7794 = load i64, ptr %t7793
  %r7795 = icmp ne i64 %r7794, 0
  br i1 %r7795, label %L7797, label %L7796
L7796:
  %r7798 = load i64, ptr %t7783
  store i64 %r7798, ptr %t7799
  store i64 64, ptr %t7800
  %r7801 = load i64, ptr %t7799
  %r7802 = load i64, ptr %t7800
  %r7803 = icmp sgt i64 %r7801, %r7802
  %r7804 = zext i1 %r7803 to i64
  store i64 %r7804, ptr %t7805
  %r7806 = load i64, ptr %t7805
  store i64 %r7806, ptr %t7793
  br label %L7797
L7797:
  %r7807 = load i64, ptr %t7793
  store i64 %r7807, ptr %t7808
  %r7809 = load i64, ptr %t7808
  %r7810 = icmp ne i64 %r7809, 0
  br i1 %r7810, label %L7812, label %L7811
L7811:
  %r7813 = load i64, ptr %t7783
  store i64 %r7813, ptr %t7814
  store i64 0, ptr %t7815
  %r7816 = load i64, ptr %t7814
  %r7817 = load i64, ptr %t7815
  %r7818 = icmp sgt i64 %r7816, %r7817
  %r7819 = zext i1 %r7818 to i64
  store i64 %r7819, ptr %t7820
  %r7821 = load i64, ptr %t7820
  store i64 %r7821, ptr %t7822
  %r7823 = load i64, ptr %t7822
  %r7824 = icmp ne i64 %r7823, 0
  br i1 %r7824, label %L7825, label %L7826
L7825:
  %r7827 = load i64, ptr %t7782
  store i64 %r7827, ptr %t7828
  store i64 0, ptr %t7829
  %r7830 = load i64, ptr %t7828
  %r7831 = load i64, ptr %t7829
  %r7832 = icmp eq i64 %r7830, %r7831
  %r7833 = zext i1 %r7832 to i64
  store i64 %r7833, ptr %t7834
  %r7835 = load i64, ptr %t7834
  store i64 %r7835, ptr %t7822
  br label %L7826
L7826:
  %r7836 = load i64, ptr %t7822
  store i64 %r7836, ptr %t7808
  br label %L7812
L7812:
  %r7837 = load i64, ptr %t7808
  %r7838 = icmp ne i64 %r7837, 0
  store i64 zeroinitializer, ptr %t7839
  br i1 %r7838, label %L7840, label %L7842
L7840:
  %r7843 = call i64 @rt_m_prefix()
  store i64 %r7843, ptr %t7844
  %r7845 = call i64 @rt_m_task_args()
  store i64 %r7845, ptr %t7846
  %r7847 = call i64 @rt_task_fail()
  store i64 %r7847, ptr %t7848
  %r7849 = load i64, ptr %t7848
  ret i64 %r7849
L7850:
  store i64 0, ptr %t7839
  br label %L7842
L7842:
  %r7851 = call i64 @rt_task_ready()
  store i64 %r7851, ptr %t7852
  store i64 40, ptr %t7853
  %r7854 = load i64, ptr %t7853
  %r7855 = load i64, ptr %t7853
  %r7856 = call i64 @malloc(i64 %r7855)
  store i64 %r7856, ptr %t7857
  %r7858 = load i64, ptr %t7857
  store i64 %r7858, ptr %t7859
  %r7860 = load i64, ptr %t7859
  store i64 %r7860, ptr %t7861
  store i64 0, ptr %t7862
  %r7863 = load i64, ptr %t7861
  %r7864 = load i64, ptr %t7862
  %r7865 = icmp eq i64 %r7863, %r7864
  %r7866 = zext i1 %r7865 to i64
  store i64 %r7866, ptr %t7867
  %r7868 = load i64, ptr %t7867
  %r7869 = icmp ne i64 %r7868, 0
  store i64 zeroinitializer, ptr %t7870
  br i1 %r7869, label %L7871, label %L7873
L7871:
  %r7874 = call i64 @rt_m_prefix()
  store i64 %r7874, ptr %t7875
  %r7876 = call i64 @rt_m_task_alloc()
  store i64 %r7876, ptr %t7877
  %r7878 = call i64 @rt_task_fail()
  store i64 %r7878, ptr %t7879
  %r7880 = load i64, ptr %t7879
  ret i64 %r7880
L7881:
  store i64 0, ptr %t7870
  br label %L7873
L7873:
  %r7882 = load i64, ptr %t7859
  store i64 %r7882, ptr %t7883
  %r7884 = load i64, ptr %t7883
  store i64 0, ptr %t7885
  %r7886 = load i64, ptr %t7885
  %r7887 = call i64 @rt_poke(i64 %r7884,i64 %r7886)
  store i64 %r7887, ptr %t7888
  %r7889 = load i64, ptr %t7859
  store i64 %r7889, ptr %t7890
  store i64 8, ptr %t7891
  %r7892 = load i64, ptr %t7890
  %r7893 = load i64, ptr %t7891
  %r7894 = call i64 @rt_wadd(i64 %r7892, i64 %r7893, i64 7)
  store i64 %r7894, ptr %t7895
  %r7896 = load i64, ptr %t7895
  store i64 0, ptr %t7897
  %r7898 = load i64, ptr %t7897
  %r7899 = call i64 @rt_poke(i64 %r7896,i64 %r7898)
  store i64 %r7899, ptr %t7900
  %r7901 = load i64, ptr %t7859
  store i64 %r7901, ptr %t7902
  store i64 16, ptr %t7903
  %r7904 = load i64, ptr %t7902
  %r7905 = load i64, ptr %t7903
  %r7906 = call i64 @rt_wadd(i64 %r7904, i64 %r7905, i64 7)
  store i64 %r7906, ptr %t7907
  %r7908 = load i64, ptr %t7907
  store i64 0, ptr %t7909
  %r7910 = load i64, ptr %t7909
  %r7911 = call i64 @rt_poke(i64 %r7908,i64 %r7910)
  store i64 %r7911, ptr %t7912
  %r7913 = load i64, ptr %t7859
  store i64 %r7913, ptr %t7914
  store i64 24, ptr %t7915
  %r7916 = load i64, ptr %t7914
  %r7917 = load i64, ptr %t7915
  %r7918 = call i64 @rt_wadd(i64 %r7916, i64 %r7917, i64 7)
  store i64 %r7918, ptr %t7919
  %r7920 = load i64, ptr %t7919
  store i64 0, ptr %t7921
  %r7922 = load i64, ptr %t7921
  %r7923 = call i64 @rt_poke(i64 %r7920,i64 %r7922)
  store i64 %r7923, ptr %t7924
  %r7925 = load i64, ptr %t7859
  store i64 %r7925, ptr %t7926
  store i64 32, ptr %t7927
  %r7928 = load i64, ptr %t7926
  %r7929 = load i64, ptr %t7927
  %r7930 = call i64 @rt_wadd(i64 %r7928, i64 %r7929, i64 7)
  store i64 %r7930, ptr %t7931
  %r7932 = load i64, ptr %t7931
  %r7933 = load i64, ptr %t7783
  store i64 %r7933, ptr %t7934
  %r7935 = load i64, ptr %t7934
  %r7936 = call i64 @rt_poke(i64 %r7932,i64 %r7935)
  store i64 %r7936, ptr %t7937
  %r7938 = load i64, ptr %t7783
  store i64 %r7938, ptr %t7939
  store i64 0, ptr %t7940
  %r7941 = load i64, ptr %t7939
  %r7942 = load i64, ptr %t7940
  %r7943 = icmp sgt i64 %r7941, %r7942
  %r7944 = zext i1 %r7943 to i64
  store i64 %r7944, ptr %t7945
  %r7946 = load i64, ptr %t7945
  %r7947 = icmp ne i64 %r7946, 0
  store i64 zeroinitializer, ptr %t7948
  br i1 %r7947, label %L7949, label %L7951
L7949:
  %r7952 = load i64, ptr %t7783
  store i64 %r7952, ptr %t7953
  store i64 8, ptr %t7954
  %r7955 = load i64, ptr %t7953
  %r7956 = load i64, ptr %t7954
  %r7957 = call i64 @rt_wmul(i64 %r7955, i64 %r7956, i64 7)
  store i64 %r7957, ptr %t7958
  %r7959 = load i64, ptr %t7958
  %r7960 = load i64, ptr %t7958
  %r7961 = call i64 @malloc(i64 %r7960)
  store i64 %r7961, ptr %t7962
  %r7963 = load i64, ptr %t7962
  store i64 %r7963, ptr %t7964
  %r7965 = load i64, ptr %t7964
  store i64 %r7965, ptr %t7966
  store i64 0, ptr %t7967
  %r7968 = load i64, ptr %t7966
  %r7969 = load i64, ptr %t7967
  %r7970 = icmp eq i64 %r7968, %r7969
  %r7971 = zext i1 %r7970 to i64
  store i64 %r7971, ptr %t7972
  %r7973 = load i64, ptr %t7972
  %r7974 = icmp ne i64 %r7973, 0
  store i64 zeroinitializer, ptr %t7975
  br i1 %r7974, label %L7976, label %L7978
L7976:
  %r7979 = call i64 @rt_m_prefix()
  store i64 %r7979, ptr %t7980
  %r7981 = call i64 @rt_m_task_input()
  store i64 %r7981, ptr %t7982
  %r7983 = call i64 @rt_task_fail()
  store i64 %r7983, ptr %t7984
  %r7985 = load i64, ptr %t7984
  ret i64 %r7985
L7986:
  store i64 0, ptr %t7975
  br label %L7978
L7978:
  %r7987 = load i64, ptr %t7964
  store i64 %r7987, ptr %t7988
  %r7989 = load i64, ptr %t7988
  %r7990 = load i64, ptr %t7782
  store i64 %r7990, ptr %t7991
  %r7992 = load i64, ptr %t7991
  %r7993 = load i64, ptr %t7783
  store i64 %r7993, ptr %t7994
  store i64 8, ptr %t7995
  %r7996 = load i64, ptr %t7994
  %r7997 = load i64, ptr %t7995
  %r7998 = call i64 @rt_wmul(i64 %r7996, i64 %r7997, i64 7)
  store i64 %r7998, ptr %t7999
  %r8000 = load i64, ptr %t7999
  %r8001 = load i64, ptr %t7988
  %r8002 = load i64, ptr %t7991
  %r8003 = load i64, ptr %t7999
  %r8004 = call i64 @memcpy(i64 %r8001, i64 %r8002, i64 %r8003)
  store i64 %r8004, ptr %t8005
  %r8006 = load i64, ptr %t7859
  store i64 %r8006, ptr %t8007
  store i64 8, ptr %t8008
  %r8009 = load i64, ptr %t8007
  %r8010 = load i64, ptr %t8008
  %r8011 = call i64 @rt_wadd(i64 %r8009, i64 %r8010, i64 7)
  store i64 %r8011, ptr %t8012
  %r8013 = load i64, ptr %t8012
  %r8014 = load i64, ptr %t7964
  store i64 %r8014, ptr %t8015
  %r8016 = load i64, ptr %t8015
  %r8017 = call i64 @rt_poke(i64 %r8013,i64 %r8016)
  store i64 %r8017, ptr %t8018
  store i64 0, ptr %t7948
  br label %L7951
L7951:
  %r8019 = load i64, ptr %t7781
  store i64 %r8019, ptr %t8020
  %r8021 = load i64, ptr %t8020
  %r8022 = load i64, ptr %t7859
  store i64 %r8022, ptr %t8023
  %r8024 = load i64, ptr %t8023
  %r8025 = load i64, ptr %t8020
  %r8026 = load i64, ptr %t8023
  %r8027 = call i64 @tr_thread_start(i64 %r8025, i64 %r8026)
  store i64 %r8027, ptr %t8028
  %r8029 = load i64, ptr %t8028
  store i64 %r8029, ptr %t8030
  %r8031 = load i64, ptr %t8030
  store i64 %r8031, ptr %t8032
  store i64 0, ptr %t8033
  %r8034 = load i64, ptr %t8032
  %r8035 = load i64, ptr %t8033
  %r8036 = icmp eq i64 %r8034, %r8035
  %r8037 = zext i1 %r8036 to i64
  store i64 %r8037, ptr %t8038
  %r8039 = load i64, ptr %t8038
  %r8040 = icmp ne i64 %r8039, 0
  store i64 zeroinitializer, ptr %t8041
  br i1 %r8040, label %L8042, label %L8044
L8042:
  %r8045 = call i64 @rt_m_prefix()
  store i64 %r8045, ptr %t8046
  %r8047 = call i64 @rt_m_task_start()
  store i64 %r8047, ptr %t8048
  %r8049 = call i64 @rt_task_fail()
  store i64 %r8049, ptr %t8050
  %r8051 = load i64, ptr %t8050
  ret i64 %r8051
L8052:
  store i64 0, ptr %t8041
  br label %L8044
L8044:
  %r8053 = load i64, ptr %t7859
  store i64 %r8053, ptr %t8054
  %r8055 = load i64, ptr %t8054
  %r8056 = load i64, ptr %t8030
  store i64 %r8056, ptr %t8057
  %r8058 = load i64, ptr %t8057
  %r8059 = call i64 @rt_poke(i64 %r8055,i64 %r8058)
  store i64 %r8059, ptr %t8060
  %r8061 = load i64, ptr %t7859
  store i64 %r8061, ptr %t8062
  %r8063 = load i64, ptr %t8062
  ret i64 %r8063
}
define i64 @rt_task_join(i64 %a183) {
entry:
  %t8064 = alloca i64
  %t8066 = alloca i64
  %t8069 = alloca i64
  %t8073 = alloca i64
  %t8075 = alloca i64
  %t8077 = alloca i64
  %t8078 = alloca i64
  %t8083 = alloca i64
  %t8091 = alloca i64
  %t8093 = alloca i64
  %t8095 = alloca i64
  %t8086 = alloca i64
  %t8099 = alloca i64
  %t8100 = alloca i64
  %t8104 = alloca i64
  %t8107 = alloca i64
  %t8109 = alloca i64
  %t8111 = alloca i64
  %t8112 = alloca i64
  %t8116 = alloca i64
  %t8119 = alloca i64
  %t8120 = alloca i64
  %t8125 = alloca i64
  %t8133 = alloca i64
  %t8134 = alloca i64
  %t8138 = alloca i64
  %t8141 = alloca i64
  %t8128 = alloca i64
  %t8145 = alloca i64
  %t8149 = alloca i64
  store i64 %a183, ptr %t8064
  %r8065 = load i64, ptr %t8064
  store i64 %r8065, ptr %t8066
  %r8067 = load i64, ptr %t8066
  %r8068 = call i64 @rt_peek(i64 %r8067)
  store i64 %r8068, ptr %t8069
  %r8070 = load i64, ptr %t8069
  %r8071 = load i64, ptr %t8069
  %r8072 = call i64 @tr_thread_join(i64 %r8071)
  store i64 %r8072, ptr %t8073
  %r8074 = load i64, ptr %t8073
  store i64 %r8074, ptr %t8075
  %r8076 = load i64, ptr %t8075
  store i64 %r8076, ptr %t8077
  store i64 0, ptr %t8078
  %r8079 = load i64, ptr %t8077
  %r8080 = load i64, ptr %t8078
  %r8081 = icmp eq i64 %r8079, %r8080
  %r8082 = zext i1 %r8081 to i64
  store i64 %r8082, ptr %t8083
  %r8084 = load i64, ptr %t8083
  %r8085 = icmp ne i64 %r8084, 0
  store i64 zeroinitializer, ptr %t8086
  br i1 %r8085, label %L8087, label %L8089
L8087:
  %r8090 = call i64 @rt_m_prefix()
  store i64 %r8090, ptr %t8091
  %r8092 = call i64 @rt_m_task_join()
  store i64 %r8092, ptr %t8093
  %r8094 = call i64 @rt_task_fail()
  store i64 %r8094, ptr %t8095
  %r8096 = load i64, ptr %t8095
  ret i64 %r8096
L8097:
  store i64 0, ptr %t8086
  br label %L8089
L8089:
  %r8098 = load i64, ptr %t8064
  store i64 %r8098, ptr %t8099
  store i64 16, ptr %t8100
  %r8101 = load i64, ptr %t8099
  %r8102 = load i64, ptr %t8100
  %r8103 = call i64 @rt_wadd(i64 %r8101, i64 %r8102, i64 7)
  store i64 %r8103, ptr %t8104
  %r8105 = load i64, ptr %t8104
  %r8106 = call i64 @rt_peek(i64 %r8105)
  store i64 %r8106, ptr %t8107
  %r8108 = load i64, ptr %t8107
  store i64 %r8108, ptr %t8109
  %r8110 = load i64, ptr %t8064
  store i64 %r8110, ptr %t8111
  store i64 8, ptr %t8112
  %r8113 = load i64, ptr %t8111
  %r8114 = load i64, ptr %t8112
  %r8115 = call i64 @rt_wadd(i64 %r8113, i64 %r8114, i64 7)
  store i64 %r8115, ptr %t8116
  %r8117 = load i64, ptr %t8116
  %r8118 = call i64 @rt_peek(i64 %r8117)
  store i64 %r8118, ptr %t8119
  store i64 0, ptr %t8120
  %r8121 = load i64, ptr %t8119
  %r8122 = load i64, ptr %t8120
  %r8123 = icmp ne i64 %r8121, %r8122
  %r8124 = zext i1 %r8123 to i64
  store i64 %r8124, ptr %t8125
  %r8126 = load i64, ptr %t8125
  %r8127 = icmp ne i64 %r8126, 0
  store i64 zeroinitializer, ptr %t8128
  br i1 %r8127, label %L8129, label %L8131
L8129:
  %r8132 = load i64, ptr %t8064
  store i64 %r8132, ptr %t8133
  store i64 8, ptr %t8134
  %r8135 = load i64, ptr %t8133
  %r8136 = load i64, ptr %t8134
  %r8137 = call i64 @rt_wadd(i64 %r8135, i64 %r8136, i64 7)
  store i64 %r8137, ptr %t8138
  %r8139 = load i64, ptr %t8138
  %r8140 = call i64 @rt_peek(i64 %r8139)
  store i64 %r8140, ptr %t8141
  %r8142 = load i64, ptr %t8141
  %r8143 = load i64, ptr %t8141
  call void @free(i64 %r8143)
  store i64 0, ptr %t8128
  br label %L8131
L8131:
  %r8144 = load i64, ptr %t8064
  store i64 %r8144, ptr %t8145
  %r8146 = load i64, ptr %t8145
  %r8147 = load i64, ptr %t8145
  call void @free(i64 %r8147)
  %r8148 = load i64, ptr %t8109
  store i64 %r8148, ptr %t8149
  %r8150 = load i64, ptr %t8149
  ret i64 %r8150
}
define i64 @rt_task_cancel(i64 %a184) {
entry:
  %t8151 = alloca i64
  %t8153 = alloca i64
  %t8155 = alloca i64
  %t8156 = alloca i64
  %t8160 = alloca i64
  %t8162 = alloca i64
  %t8165 = alloca i64
  %t8167 = alloca i64
  %t8169 = alloca i64
  %t8172 = alloca i64
  %t8173 = alloca i64
  store i64 %a184, ptr %t8151
  %r8152 = call i64 @rt_lock()
  store i64 %r8152, ptr %t8153
  %r8154 = load i64, ptr %t8151
  store i64 %r8154, ptr %t8155
  store i64 24, ptr %t8156
  %r8157 = load i64, ptr %t8155
  %r8158 = load i64, ptr %t8156
  %r8159 = call i64 @rt_wadd(i64 %r8157, i64 %r8158, i64 7)
  store i64 %r8159, ptr %t8160
  %r8161 = load i64, ptr %t8160
  store i64 1, ptr %t8162
  %r8163 = load i64, ptr %t8162
  %r8164 = call i64 @rt_poke(i64 %r8161,i64 %r8163)
  store i64 %r8164, ptr %t8165
  %r8166 = call i64 @rt_unlock()
  store i64 %r8166, ptr %t8167
  %r8168 = load i64, ptr %t8151
  store i64 %r8168, ptr %t8169
  %r8170 = load i64, ptr %t8169
  %r8171 = call i64 @rt_task_join(i64 %r8170)
  store i64 %r8171, ptr %t8172
  store i64 0, ptr %t8173
  %r8174 = load i64, ptr %t8173
  ret i64 %r8174
}
define i64 @rt_task_cancelled() {
entry:
  %t8175 = alloca i64
  %t8178 = alloca i64
  %t8180 = alloca i64
  %t8182 = alloca i64
  %t8183 = alloca i64
  %t8188 = alloca i64
  %t8195 = alloca i64
  %t8191 = alloca i64
  %t8199 = alloca i64
  %t8201 = alloca i64
  %t8202 = alloca i64
  %t8206 = alloca i64
  %t8209 = alloca i64
  %t8211 = alloca i64
  %t8213 = alloca i64
  %t8215 = alloca i64
  %t8216 = alloca i64
  %t8221 = alloca i64
  %t8228 = alloca i64
  %t8224 = alloca i64
  %t8231 = alloca i64
  store i64 14, ptr %t8175
  %r8176 = load i64, ptr %t8175
  %r8177 = call i64 @rt_st(i64 %r8176)
  store i64 %r8177, ptr %t8178
  %r8179 = load i64, ptr %t8178
  store i64 %r8179, ptr %t8180
  %r8181 = load i64, ptr %t8180
  store i64 %r8181, ptr %t8182
  store i64 0, ptr %t8183
  %r8184 = load i64, ptr %t8182
  %r8185 = load i64, ptr %t8183
  %r8186 = icmp eq i64 %r8184, %r8185
  %r8187 = zext i1 %r8186 to i64
  store i64 %r8187, ptr %t8188
  %r8189 = load i64, ptr %t8188
  %r8190 = icmp ne i64 %r8189, 0
  store i64 zeroinitializer, ptr %t8191
  br i1 %r8190, label %L8192, label %L8194
L8192:
  store i64 0, ptr %t8195
  %r8196 = load i64, ptr %t8195
  ret i64 %r8196
L8197:
  store i64 0, ptr %t8191
  br label %L8194
L8194:
  %r8198 = call i64 @rt_lock()
  store i64 %r8198, ptr %t8199
  %r8200 = load i64, ptr %t8180
  store i64 %r8200, ptr %t8201
  store i64 24, ptr %t8202
  %r8203 = load i64, ptr %t8201
  %r8204 = load i64, ptr %t8202
  %r8205 = call i64 @rt_wadd(i64 %r8203, i64 %r8204, i64 7)
  store i64 %r8205, ptr %t8206
  %r8207 = load i64, ptr %t8206
  %r8208 = call i64 @rt_peek(i64 %r8207)
  store i64 %r8208, ptr %t8209
  %r8210 = load i64, ptr %t8209
  store i64 %r8210, ptr %t8211
  %r8212 = call i64 @rt_unlock()
  store i64 %r8212, ptr %t8213
  %r8214 = load i64, ptr %t8211
  store i64 %r8214, ptr %t8215
  store i64 0, ptr %t8216
  %r8217 = load i64, ptr %t8215
  %r8218 = load i64, ptr %t8216
  %r8219 = icmp ne i64 %r8217, %r8218
  %r8220 = zext i1 %r8219 to i64
  store i64 %r8220, ptr %t8221
  %r8222 = load i64, ptr %t8221
  %r8223 = icmp ne i64 %r8222, 0
  store i64 zeroinitializer, ptr %t8224
  br i1 %r8223, label %L8225, label %L8227
L8225:
  store i64 1, ptr %t8228
  %r8229 = load i64, ptr %t8228
  ret i64 %r8229
L8230:
  store i64 0, ptr %t8224
  br label %L8227
L8227:
  store i64 0, ptr %t8231
  %r8232 = load i64, ptr %t8231
  ret i64 %r8232
}
define i64 @rt_task_enter(i64 %a185) {
entry:
  %t8233 = alloca i64
  %t8234 = alloca i64
  %t8237 = alloca i64
  %t8240 = alloca i64
  %t8241 = alloca i64
  store i64 %a185, ptr %t8233
  store i64 14, ptr %t8234
  %r8235 = load i64, ptr %t8234
  %r8236 = load i64, ptr %t8233
  store i64 %r8236, ptr %t8237
  %r8238 = load i64, ptr %t8237
  %r8239 = call i64 @rt_set_st(i64 %r8235,i64 %r8238)
  store i64 %r8239, ptr %t8240
  store i64 0, ptr %t8241
  %r8242 = load i64, ptr %t8241
  ret i64 %r8242
}
define i64 @rt_task_cells(i64 %a186) {
entry:
  %t8243 = alloca i64
  %t8245 = alloca i64
  %t8246 = alloca i64
  %t8250 = alloca i64
  %t8253 = alloca i64
  store i64 %a186, ptr %t8243
  %r8244 = load i64, ptr %t8243
  store i64 %r8244, ptr %t8245
  store i64 8, ptr %t8246
  %r8247 = load i64, ptr %t8245
  %r8248 = load i64, ptr %t8246
  %r8249 = call i64 @rt_wadd(i64 %r8247, i64 %r8248, i64 7)
  store i64 %r8249, ptr %t8250
  %r8251 = load i64, ptr %t8250
  %r8252 = call i64 @rt_peek(i64 %r8251)
  store i64 %r8252, ptr %t8253
  %r8254 = load i64, ptr %t8253
  ret i64 %r8254
}
define i64 @rt_task_leave(i64 %a187,i64 %a188) {
entry:
  %t8255 = alloca i64
  %t8256 = alloca i64
  %t8258 = alloca i64
  %t8259 = alloca i64
  %t8263 = alloca i64
  %t8266 = alloca i64
  %t8269 = alloca i64
  %t8270 = alloca i64
  %t8273 = alloca i64
  %t8274 = alloca i64
  %t8279 = alloca i64
  %t8281 = alloca i64
  %t8286 = alloca i64
  %t8289 = alloca i64
  %t8290 = alloca i64
  %t8295 = alloca i64
  %t8297 = alloca i64
  %t8302 = alloca i64
  %t8305 = alloca i64
  %t8306 = alloca i64
  %t8311 = alloca i64
  %t8314 = alloca i64
  %t8319 = alloca i64
  %t8322 = alloca i64
  %t8323 = alloca i64
  %t8328 = alloca i64
  %t8338 = alloca i64
  %t8333 = alloca i64
  %t8340 = alloca i64
  %t8341 = alloca i64
  store i64 %a187, ptr %t8255
  store i64 %a188, ptr %t8256
  %r8257 = load i64, ptr %t8255
  store i64 %r8257, ptr %t8258
  store i64 16, ptr %t8259
  %r8260 = load i64, ptr %t8258
  %r8261 = load i64, ptr %t8259
  %r8262 = call i64 @rt_wadd(i64 %r8260, i64 %r8261, i64 7)
  store i64 %r8262, ptr %t8263
  %r8264 = load i64, ptr %t8263
  %r8265 = load i64, ptr %t8256
  store i64 %r8265, ptr %t8266
  %r8267 = load i64, ptr %t8266
  %r8268 = call i64 @rt_poke(i64 %r8264,i64 %r8267)
  store i64 %r8268, ptr %t8269
  store i64 3, ptr %t8270
  %r8271 = load i64, ptr %t8270
  %r8272 = call i64 @rt_shared(i64 %r8271)
  store i64 %r8272, ptr %t8273
  store i64 0, ptr %t8274
  %r8275 = load i64, ptr %t8273
  %r8276 = load i64, ptr %t8274
  %r8277 = icmp ne i64 %r8275, %r8276
  %r8278 = zext i1 %r8277 to i64
  store i64 %r8278, ptr %t8279
  %r8280 = load i64, ptr %t8279
  store i64 %r8280, ptr %t8281
  %r8282 = load i64, ptr %t8281
  %r8283 = icmp ne i64 %r8282, 0
  br i1 %r8283, label %L8284, label %L8285
L8284:
  store i64 4, ptr %t8286
  %r8287 = load i64, ptr %t8286
  %r8288 = call i64 @rt_st(i64 %r8287)
  store i64 %r8288, ptr %t8289
  store i64 0, ptr %t8290
  %r8291 = load i64, ptr %t8289
  %r8292 = load i64, ptr %t8290
  %r8293 = icmp ne i64 %r8291, %r8292
  %r8294 = zext i1 %r8293 to i64
  store i64 %r8294, ptr %t8295
  %r8296 = load i64, ptr %t8295
  store i64 %r8296, ptr %t8297
  %r8298 = load i64, ptr %t8297
  %r8299 = icmp ne i64 %r8298, 0
  br i1 %r8299, label %L8301, label %L8300
L8300:
  store i64 9, ptr %t8302
  %r8303 = load i64, ptr %t8302
  %r8304 = call i64 @rt_st(i64 %r8303)
  store i64 %r8304, ptr %t8305
  store i64 0, ptr %t8306
  %r8307 = load i64, ptr %t8305
  %r8308 = load i64, ptr %t8306
  %r8309 = icmp ne i64 %r8307, %r8308
  %r8310 = zext i1 %r8309 to i64
  store i64 %r8310, ptr %t8311
  %r8312 = load i64, ptr %t8311
  store i64 %r8312, ptr %t8297
  br label %L8301
L8301:
  %r8313 = load i64, ptr %t8297
  store i64 %r8313, ptr %t8314
  %r8315 = load i64, ptr %t8314
  %r8316 = icmp ne i64 %r8315, 0
  br i1 %r8316, label %L8318, label %L8317
L8317:
  store i64 10, ptr %t8319
  %r8320 = load i64, ptr %t8319
  %r8321 = call i64 @rt_st(i64 %r8320)
  store i64 %r8321, ptr %t8322
  store i64 0, ptr %t8323
  %r8324 = load i64, ptr %t8322
  %r8325 = load i64, ptr %t8323
  %r8326 = icmp ne i64 %r8324, %r8325
  %r8327 = zext i1 %r8326 to i64
  store i64 %r8327, ptr %t8328
  %r8329 = load i64, ptr %t8328
  store i64 %r8329, ptr %t8314
  br label %L8318
L8318:
  %r8330 = load i64, ptr %t8314
  store i64 %r8330, ptr %t8281
  br label %L8285
L8285:
  %r8331 = load i64, ptr %t8281
  %r8332 = icmp ne i64 %r8331, 0
  store i64 zeroinitializer, ptr %t8333
  br i1 %r8332, label %L8334, label %L8336
L8334:
  %r8337 = call i64 @rt_report_leak()
  store i64 %r8337, ptr %t8338
  store i64 0, ptr %t8333
  br label %L8336
L8336:
  %r8339 = call i64 @rt_free_tables()
  store i64 %r8339, ptr %t8340
  store i64 0, ptr %t8341
  %r8342 = load i64, ptr %t8341
  ret i64 %r8342
}
define i64 @rt_report_leak() {
entry:
  %t8344 = alloca i64
  %t8345 = alloca i64
  %t8348 = alloca i64
  %t8351 = alloca i64
  %t8353 = alloca i64
  %t8354 = alloca i64
  %t8357 = alloca i64
  %t8360 = alloca i64
  %t8362 = alloca i64
  %t8363 = alloca i64
  %t8366 = alloca i64
  %t8369 = alloca i64
  %t8370 = alloca i64
  %t8373 = alloca i64
  %r8343 = call i64 @rt_m_task_leak()
  store i64 %r8343, ptr %t8344
  store i64 4, ptr %t8345
  %r8346 = load i64, ptr %t8345
  %r8347 = call i64 @rt_st(i64 %r8346)
  store i64 %r8347, ptr %t8348
  %r8349 = load i64, ptr %t8348
  %r8350 = call i64 @rt_err_int(i64 %r8349)
  store i64 %r8350, ptr %t8351
  %r8352 = call i64 @rt_m_stats_b()
  store i64 %r8352, ptr %t8353
  store i64 9, ptr %t8354
  %r8355 = load i64, ptr %t8354
  %r8356 = call i64 @rt_st(i64 %r8355)
  store i64 %r8356, ptr %t8357
  %r8358 = load i64, ptr %t8357
  %r8359 = call i64 @rt_err_int(i64 %r8358)
  store i64 %r8359, ptr %t8360
  %r8361 = call i64 @rt_m_stats_c()
  store i64 %r8361, ptr %t8362
  store i64 10, ptr %t8363
  %r8364 = load i64, ptr %t8363
  %r8365 = call i64 @rt_st(i64 %r8364)
  store i64 %r8365, ptr %t8366
  %r8367 = load i64, ptr %t8366
  %r8368 = call i64 @rt_err_int(i64 %r8367)
  store i64 %r8368, ptr %t8369
  store i64 10, ptr %t8370
  %r8371 = load i64, ptr %t8370
  %r8372 = call i64 @rt_err(i64 %r8371)
  store i64 %r8372, ptr %t8373
  ret i64 0
}
define i64 @rt_free_tables() {
entry:
  %t8374 = alloca i64
  %t8377 = alloca i64
  %t8378 = alloca i64
  %t8383 = alloca i64
  %t8390 = alloca i64
  %t8393 = alloca i64
  %t8386 = alloca i64
  %t8396 = alloca i64
  %t8399 = alloca i64
  %t8400 = alloca i64
  %t8405 = alloca i64
  %t8412 = alloca i64
  %t8415 = alloca i64
  %t8408 = alloca i64
  %t8418 = alloca i64
  %t8420 = alloca i64
  %t8423 = alloca i64
  %t8424 = alloca i64
  %t8426 = alloca i64
  %t8429 = alloca i64
  store i64 0, ptr %t8374
  %r8375 = load i64, ptr %t8374
  %r8376 = call i64 @rt_st(i64 %r8375)
  store i64 %r8376, ptr %t8377
  store i64 0, ptr %t8378
  %r8379 = load i64, ptr %t8377
  %r8380 = load i64, ptr %t8378
  %r8381 = icmp ne i64 %r8379, %r8380
  %r8382 = zext i1 %r8381 to i64
  store i64 %r8382, ptr %t8383
  %r8384 = load i64, ptr %t8383
  %r8385 = icmp ne i64 %r8384, 0
  store i64 zeroinitializer, ptr %t8386
  br i1 %r8385, label %L8387, label %L8389
L8387:
  store i64 0, ptr %t8390
  %r8391 = load i64, ptr %t8390
  %r8392 = call i64 @rt_st(i64 %r8391)
  store i64 %r8392, ptr %t8393
  %r8394 = load i64, ptr %t8393
  %r8395 = load i64, ptr %t8393
  call void @free(i64 %r8395)
  store i64 0, ptr %t8386
  br label %L8389
L8389:
  store i64 5, ptr %t8396
  %r8397 = load i64, ptr %t8396
  %r8398 = call i64 @rt_st(i64 %r8397)
  store i64 %r8398, ptr %t8399
  store i64 0, ptr %t8400
  %r8401 = load i64, ptr %t8399
  %r8402 = load i64, ptr %t8400
  %r8403 = icmp ne i64 %r8401, %r8402
  %r8404 = zext i1 %r8403 to i64
  store i64 %r8404, ptr %t8405
  %r8406 = load i64, ptr %t8405
  %r8407 = icmp ne i64 %r8406, 0
  store i64 zeroinitializer, ptr %t8408
  br i1 %r8407, label %L8409, label %L8411
L8409:
  store i64 5, ptr %t8412
  %r8413 = load i64, ptr %t8412
  %r8414 = call i64 @rt_st(i64 %r8413)
  store i64 %r8414, ptr %t8415
  %r8416 = load i64, ptr %t8415
  %r8417 = load i64, ptr %t8415
  call void @free(i64 %r8417)
  store i64 0, ptr %t8408
  br label %L8411
L8411:
  store i64 0, ptr %t8418
  %r8419 = load i64, ptr %t8418
  store i64 0, ptr %t8420
  %r8421 = load i64, ptr %t8420
  %r8422 = call i64 @rt_set_st(i64 %r8419,i64 %r8421)
  store i64 %r8422, ptr %t8423
  store i64 5, ptr %t8424
  %r8425 = load i64, ptr %t8424
  store i64 0, ptr %t8426
  %r8427 = load i64, ptr %t8426
  %r8428 = call i64 @rt_set_st(i64 %r8425,i64 %r8427)
  store i64 %r8428, ptr %t8429
  ret i64 0
}
define i64 @rt_task_emit(i64 %a189,i64 %a190) {
entry:
  %t8430 = alloca i64
  %t8431 = alloca i64
  %t8433 = alloca i64
  %t8434 = alloca i64
  %t8438 = alloca i64
  %t8440 = alloca i64
  %t8442 = alloca i64
  %t8443 = alloca i64
  %t8448 = alloca i64
  %t8456 = alloca i64
  %t8458 = alloca i64
  %t8460 = alloca i64
  %t8451 = alloca i64
  %t8464 = alloca i64
  %t8467 = alloca i64
  %t8470 = alloca i64
  %t8472 = alloca i64
  %t8473 = alloca i64
  %t8477 = alloca i64
  %t8480 = alloca i64
  %t8483 = alloca i64
  %t8485 = alloca i64
  %t8486 = alloca i64
  %t8490 = alloca i64
  %t8492 = alloca i64
  %t8495 = alloca i64
  %t8497 = alloca i64
  %t8498 = alloca i64
  %t8501 = alloca i64
  %t8502 = alloca i64
  %t8507 = alloca i64
  %t8514 = alloca i64
  %t8517 = alloca i64
  %t8520 = alloca i64
  %t8521 = alloca i64
  %t8524 = alloca i64
  %t8525 = alloca i64
  %t8529 = alloca i64
  %t8532 = alloca i64
  %t8535 = alloca i64
  %t8510 = alloca i64
  %t8536 = alloca i64
  %t8539 = alloca i64
  %t8542 = alloca i64
  %t8544 = alloca i64
  %t8545 = alloca i64
  store i64 %a189, ptr %t8430
  store i64 %a190, ptr %t8431
  %r8432 = call i64 @rt_task_ready()
  store i64 %r8432, ptr %t8433
  store i64 24, ptr %t8434
  %r8435 = load i64, ptr %t8434
  %r8436 = load i64, ptr %t8434
  %r8437 = call i64 @malloc(i64 %r8436)
  store i64 %r8437, ptr %t8438
  %r8439 = load i64, ptr %t8438
  store i64 %r8439, ptr %t8440
  %r8441 = load i64, ptr %t8440
  store i64 %r8441, ptr %t8442
  store i64 0, ptr %t8443
  %r8444 = load i64, ptr %t8442
  %r8445 = load i64, ptr %t8443
  %r8446 = icmp eq i64 %r8444, %r8445
  %r8447 = zext i1 %r8446 to i64
  store i64 %r8447, ptr %t8448
  %r8449 = load i64, ptr %t8448
  %r8450 = icmp ne i64 %r8449, 0
  store i64 zeroinitializer, ptr %t8451
  br i1 %r8450, label %L8452, label %L8454
L8452:
  %r8455 = call i64 @rt_m_prefix()
  store i64 %r8455, ptr %t8456
  %r8457 = call i64 @rt_m_sig_alloc()
  store i64 %r8457, ptr %t8458
  %r8459 = call i64 @rt_task_fail()
  store i64 %r8459, ptr %t8460
  %r8461 = load i64, ptr %t8460
  ret i64 %r8461
L8462:
  store i64 0, ptr %t8451
  br label %L8454
L8454:
  %r8463 = load i64, ptr %t8440
  store i64 %r8463, ptr %t8464
  %r8465 = load i64, ptr %t8464
  %r8466 = load i64, ptr %t8430
  store i64 %r8466, ptr %t8467
  %r8468 = load i64, ptr %t8467
  %r8469 = call i64 @rt_poke(i64 %r8465,i64 %r8468)
  store i64 %r8469, ptr %t8470
  %r8471 = load i64, ptr %t8440
  store i64 %r8471, ptr %t8472
  store i64 8, ptr %t8473
  %r8474 = load i64, ptr %t8472
  %r8475 = load i64, ptr %t8473
  %r8476 = call i64 @rt_wadd(i64 %r8474, i64 %r8475, i64 7)
  store i64 %r8476, ptr %t8477
  %r8478 = load i64, ptr %t8477
  %r8479 = load i64, ptr %t8431
  store i64 %r8479, ptr %t8480
  %r8481 = load i64, ptr %t8480
  %r8482 = call i64 @rt_poke(i64 %r8478,i64 %r8481)
  store i64 %r8482, ptr %t8483
  %r8484 = load i64, ptr %t8440
  store i64 %r8484, ptr %t8485
  store i64 16, ptr %t8486
  %r8487 = load i64, ptr %t8485
  %r8488 = load i64, ptr %t8486
  %r8489 = call i64 @rt_wadd(i64 %r8487, i64 %r8488, i64 7)
  store i64 %r8489, ptr %t8490
  %r8491 = load i64, ptr %t8490
  store i64 0, ptr %t8492
  %r8493 = load i64, ptr %t8492
  %r8494 = call i64 @rt_poke(i64 %r8491,i64 %r8493)
  store i64 %r8494, ptr %t8495
  %r8496 = call i64 @rt_lock()
  store i64 %r8496, ptr %t8497
  store i64 1, ptr %t8498
  %r8499 = load i64, ptr %t8498
  %r8500 = call i64 @rt_shared(i64 %r8499)
  store i64 %r8500, ptr %t8501
  store i64 0, ptr %t8502
  %r8503 = load i64, ptr %t8501
  %r8504 = load i64, ptr %t8502
  %r8505 = icmp eq i64 %r8503, %r8504
  %r8506 = zext i1 %r8505 to i64
  store i64 %r8506, ptr %t8507
  %r8508 = load i64, ptr %t8507
  %r8509 = icmp ne i64 %r8508, 0
  store i64 zeroinitializer, ptr %t8510
  br i1 %r8509, label %L8511, label %L8512
L8511:
  store i64 0, ptr %t8514
  %r8515 = load i64, ptr %t8514
  %r8516 = load i64, ptr %t8440
  store i64 %r8516, ptr %t8517
  %r8518 = load i64, ptr %t8517
  %r8519 = call i64 @rt_set_shared(i64 %r8515,i64 %r8518)
  store i64 %r8519, ptr %t8520
  store i64 0, ptr %t8510
  br label %L8513
L8512:
  store i64 1, ptr %t8521
  %r8522 = load i64, ptr %t8521
  %r8523 = call i64 @rt_shared(i64 %r8522)
  store i64 %r8523, ptr %t8524
  store i64 16, ptr %t8525
  %r8526 = load i64, ptr %t8524
  %r8527 = load i64, ptr %t8525
  %r8528 = call i64 @rt_wadd(i64 %r8526, i64 %r8527, i64 7)
  store i64 %r8528, ptr %t8529
  %r8530 = load i64, ptr %t8529
  %r8531 = load i64, ptr %t8440
  store i64 %r8531, ptr %t8532
  %r8533 = load i64, ptr %t8532
  %r8534 = call i64 @rt_poke(i64 %r8530,i64 %r8533)
  store i64 %r8534, ptr %t8535
  store i64 0, ptr %t8510
  br label %L8513
L8513:
  store i64 1, ptr %t8536
  %r8537 = load i64, ptr %t8536
  %r8538 = load i64, ptr %t8440
  store i64 %r8538, ptr %t8539
  %r8540 = load i64, ptr %t8539
  %r8541 = call i64 @rt_set_shared(i64 %r8537,i64 %r8540)
  store i64 %r8541, ptr %t8542
  call void @tr_wake()
  %r8543 = call i64 @rt_unlock()
  store i64 %r8543, ptr %t8544
  store i64 0, ptr %t8545
  %r8546 = load i64, ptr %t8545
  ret i64 %r8546
}
define i64 @rt_task_listen(i64 %a191) {
entry:
  %t8547 = alloca i64
  %t8549 = alloca i64
  %t8551 = alloca i64
  %t8554 = alloca i64
  %t8556 = alloca i64
  %t8557 = alloca i64
  %t8560 = alloca i64
  %t8562 = alloca i64
  %t8567 = alloca i64
  %t8568 = alloca i64
  %t8573 = alloca i64
  %t8577 = alloca i64
  %t8580 = alloca i64
  %t8582 = alloca i64
  %t8587 = alloca i64
  %t8595 = alloca i64
  %t8596 = alloca i64
  %t8601 = alloca i64
  %t8608 = alloca i64
  %t8611 = alloca i64
  %t8612 = alloca i64
  %t8616 = alloca i64
  %t8619 = alloca i64
  %t8622 = alloca i64
  %t8624 = alloca i64
  %t8625 = alloca i64
  %t8629 = alloca i64
  %t8632 = alloca i64
  %t8633 = alloca i64
  %t8637 = alloca i64
  %t8640 = alloca i64
  %t8643 = alloca i64
  %t8604 = alloca i64
  %t8644 = alloca i64
  %t8647 = alloca i64
  %t8649 = alloca i64
  %t8654 = alloca i64
  %t8661 = alloca i64
  %t8664 = alloca i64
  %t8667 = alloca i64
  %t8657 = alloca i64
  %t8669 = alloca i64
  %t8670 = alloca i64
  %t8674 = alloca i64
  %t8677 = alloca i64
  %t8679 = alloca i64
  %t8681 = alloca i64
  %t8685 = alloca i64
  %t8687 = alloca i64
  %t8590 = alloca i64
  %t8691 = alloca i64
  %t8694 = alloca i64
  %t8695 = alloca i64
  %t8699 = alloca i64
  %t8702 = alloca i64
  %t8705 = alloca i64
  %t8707 = alloca i64
  %t8709 = alloca i64
  %t8710 = alloca i64
  %t8715 = alloca i64
  %t8723 = alloca i64
  %t8725 = alloca i64
  %t8727 = alloca i64
  %t8729 = alloca i64
  %t8718 = alloca i64
  store i64 %a191, ptr %t8547
  %r8548 = call i64 @rt_task_ready()
  store i64 %r8548, ptr %t8549
  %r8550 = call i64 @rt_lock()
  store i64 %r8550, ptr %t8551
  br label %L8552
L8552:
  store i64 0, ptr %t8554
  %r8555 = load i64, ptr %t8554
  store i64 %r8555, ptr %t8556
  store i64 0, ptr %t8557
  %r8558 = load i64, ptr %t8557
  %r8559 = call i64 @rt_shared(i64 %r8558)
  store i64 %r8559, ptr %t8560
  %r8561 = load i64, ptr %t8560
  store i64 %r8561, ptr %t8562
  br label %L8563
L8563:
  %r8566 = load i64, ptr %t8562
  store i64 %r8566, ptr %t8567
  store i64 0, ptr %t8568
  %r8569 = load i64, ptr %t8567
  %r8570 = load i64, ptr %t8568
  %r8571 = icmp ne i64 %r8569, %r8570
  %r8572 = zext i1 %r8571 to i64
  store i64 %r8572, ptr %t8573
  %r8574 = load i64, ptr %t8573
  %r8575 = icmp ne i64 %r8574, 0
  br i1 %r8575, label %L8564, label %L8565
L8564:
  %r8576 = load i64, ptr %t8562
  store i64 %r8576, ptr %t8577
  %r8578 = load i64, ptr %t8577
  %r8579 = call i64 @rt_peek(i64 %r8578)
  store i64 %r8579, ptr %t8580
  %r8581 = load i64, ptr %t8547
  store i64 %r8581, ptr %t8582
  %r8583 = load i64, ptr %t8580
  %r8584 = load i64, ptr %t8582
  %r8585 = icmp eq i64 %r8583, %r8584
  %r8586 = zext i1 %r8585 to i64
  store i64 %r8586, ptr %t8587
  %r8588 = load i64, ptr %t8587
  %r8589 = icmp ne i64 %r8588, 0
  store i64 zeroinitializer, ptr %t8590
  br i1 %r8589, label %L8591, label %L8593
L8591:
  %r8594 = load i64, ptr %t8556
  store i64 %r8594, ptr %t8595
  store i64 0, ptr %t8596
  %r8597 = load i64, ptr %t8595
  %r8598 = load i64, ptr %t8596
  %r8599 = icmp eq i64 %r8597, %r8598
  %r8600 = zext i1 %r8599 to i64
  store i64 %r8600, ptr %t8601
  %r8602 = load i64, ptr %t8601
  %r8603 = icmp ne i64 %r8602, 0
  store i64 zeroinitializer, ptr %t8604
  br i1 %r8603, label %L8605, label %L8606
L8605:
  store i64 0, ptr %t8608
  %r8609 = load i64, ptr %t8608
  %r8610 = load i64, ptr %t8562
  store i64 %r8610, ptr %t8611
  store i64 16, ptr %t8612
  %r8613 = load i64, ptr %t8611
  %r8614 = load i64, ptr %t8612
  %r8615 = call i64 @rt_wadd(i64 %r8613, i64 %r8614, i64 7)
  store i64 %r8615, ptr %t8616
  %r8617 = load i64, ptr %t8616
  %r8618 = call i64 @rt_peek(i64 %r8617)
  store i64 %r8618, ptr %t8619
  %r8620 = load i64, ptr %t8619
  %r8621 = call i64 @rt_set_shared(i64 %r8609,i64 %r8620)
  store i64 %r8621, ptr %t8622
  store i64 0, ptr %t8604
  br label %L8607
L8606:
  %r8623 = load i64, ptr %t8556
  store i64 %r8623, ptr %t8624
  store i64 16, ptr %t8625
  %r8626 = load i64, ptr %t8624
  %r8627 = load i64, ptr %t8625
  %r8628 = call i64 @rt_wadd(i64 %r8626, i64 %r8627, i64 7)
  store i64 %r8628, ptr %t8629
  %r8630 = load i64, ptr %t8629
  %r8631 = load i64, ptr %t8562
  store i64 %r8631, ptr %t8632
  store i64 16, ptr %t8633
  %r8634 = load i64, ptr %t8632
  %r8635 = load i64, ptr %t8633
  %r8636 = call i64 @rt_wadd(i64 %r8634, i64 %r8635, i64 7)
  store i64 %r8636, ptr %t8637
  %r8638 = load i64, ptr %t8637
  %r8639 = call i64 @rt_peek(i64 %r8638)
  store i64 %r8639, ptr %t8640
  %r8641 = load i64, ptr %t8640
  %r8642 = call i64 @rt_poke(i64 %r8630,i64 %r8641)
  store i64 %r8642, ptr %t8643
  store i64 0, ptr %t8604
  br label %L8607
L8607:
  store i64 1, ptr %t8644
  %r8645 = load i64, ptr %t8644
  %r8646 = call i64 @rt_shared(i64 %r8645)
  store i64 %r8646, ptr %t8647
  %r8648 = load i64, ptr %t8562
  store i64 %r8648, ptr %t8649
  %r8650 = load i64, ptr %t8647
  %r8651 = load i64, ptr %t8649
  %r8652 = icmp eq i64 %r8650, %r8651
  %r8653 = zext i1 %r8652 to i64
  store i64 %r8653, ptr %t8654
  %r8655 = load i64, ptr %t8654
  %r8656 = icmp ne i64 %r8655, 0
  store i64 zeroinitializer, ptr %t8657
  br i1 %r8656, label %L8658, label %L8660
L8658:
  store i64 1, ptr %t8661
  %r8662 = load i64, ptr %t8661
  %r8663 = load i64, ptr %t8556
  store i64 %r8663, ptr %t8664
  %r8665 = load i64, ptr %t8664
  %r8666 = call i64 @rt_set_shared(i64 %r8662,i64 %r8665)
  store i64 %r8666, ptr %t8667
  store i64 0, ptr %t8657
  br label %L8660
L8660:
  %r8668 = load i64, ptr %t8562
  store i64 %r8668, ptr %t8669
  store i64 8, ptr %t8670
  %r8671 = load i64, ptr %t8669
  %r8672 = load i64, ptr %t8670
  %r8673 = call i64 @rt_wadd(i64 %r8671, i64 %r8672, i64 7)
  store i64 %r8673, ptr %t8674
  %r8675 = load i64, ptr %t8674
  %r8676 = call i64 @rt_peek(i64 %r8675)
  store i64 %r8676, ptr %t8677
  %r8678 = load i64, ptr %t8677
  store i64 %r8678, ptr %t8679
  %r8680 = load i64, ptr %t8562
  store i64 %r8680, ptr %t8681
  %r8682 = load i64, ptr %t8681
  %r8683 = load i64, ptr %t8681
  call void @free(i64 %r8683)
  %r8684 = call i64 @rt_unlock()
  store i64 %r8684, ptr %t8685
  %r8686 = load i64, ptr %t8679
  store i64 %r8686, ptr %t8687
  %r8688 = load i64, ptr %t8687
  ret i64 %r8688
L8689:
  store i64 0, ptr %t8590
  br label %L8593
L8593:
  %r8690 = load i64, ptr %t8562
  store i64 %r8690, ptr %t8691
  %r8692 = load i64, ptr %t8691
  store i64 %r8692, ptr %t8556
  %r8693 = load i64, ptr %t8562
  store i64 %r8693, ptr %t8694
  store i64 16, ptr %t8695
  %r8696 = load i64, ptr %t8694
  %r8697 = load i64, ptr %t8695
  %r8698 = call i64 @rt_wadd(i64 %r8696, i64 %r8697, i64 7)
  store i64 %r8698, ptr %t8699
  %r8700 = load i64, ptr %t8699
  %r8701 = call i64 @rt_peek(i64 %r8700)
  store i64 %r8701, ptr %t8702
  %r8703 = load i64, ptr %t8702
  store i64 %r8703, ptr %t8562
  br label %L8563
L8565:
  %r8704 = call i64 @tr_wait()
  store i64 %r8704, ptr %t8705
  %r8706 = load i64, ptr %t8705
  store i64 %r8706, ptr %t8707
  %r8708 = load i64, ptr %t8707
  store i64 %r8708, ptr %t8709
  store i64 0, ptr %t8710
  %r8711 = load i64, ptr %t8709
  %r8712 = load i64, ptr %t8710
  %r8713 = icmp eq i64 %r8711, %r8712
  %r8714 = zext i1 %r8713 to i64
  store i64 %r8714, ptr %t8715
  %r8716 = load i64, ptr %t8715
  %r8717 = icmp ne i64 %r8716, 0
  store i64 zeroinitializer, ptr %t8718
  br i1 %r8717, label %L8719, label %L8721
L8719:
  %r8722 = call i64 @rt_unlock()
  store i64 %r8722, ptr %t8723
  %r8724 = call i64 @rt_m_prefix()
  store i64 %r8724, ptr %t8725
  %r8726 = call i64 @rt_m_sig_wait()
  store i64 %r8726, ptr %t8727
  %r8728 = call i64 @rt_task_fail()
  store i64 %r8728, ptr %t8729
  %r8730 = load i64, ptr %t8729
  ret i64 %r8730
L8731:
  store i64 0, ptr %t8718
  br label %L8721
L8721:
  br label %L8552
L8553:
  ret i64 0
}
@train_zero = private constant [1 x i64] zeroinitializer

