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
declare i64 @tr_vec_slot(i64)
declare i64 @tr_vec_place(i64, i64)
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
define i64 @rt_peek8(i64 %a52) {
entry:
  %t145 = alloca i64
  %t147 = alloca i64
  %t151 = alloca i64
  store i64 %a52, ptr %t145
  %r146 = load i64, ptr %t145
  store i64 %r146, ptr %t147
  %r148 = load i64, ptr %t147
  %r149 = load i64, ptr %t147
  %r150 = call i64 @tr_peek8(i64 %r149)
  store i64 %r150, ptr %t151
  %r152 = load i64, ptr %t151
  ret i64 %r152
}
define i64 @rt_poke8(i64 %a53,i64 %a54) {
entry:
  %t153 = alloca i64
  %t154 = alloca i64
  %t156 = alloca i64
  %t159 = alloca i64
  store i64 %a53, ptr %t153
  store i64 %a54, ptr %t154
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
define i64 @rt_peek(i64 %a55) {
entry:
  %t163 = alloca i64
  %t165 = alloca i64
  %t169 = alloca i64
  store i64 %a55, ptr %t163
  %r164 = load i64, ptr %t163
  store i64 %r164, ptr %t165
  %r166 = load i64, ptr %t165
  %r167 = load i64, ptr %t165
  %r168 = call i64 @tr_peek64(i64 %r167)
  store i64 %r168, ptr %t169
  %r170 = load i64, ptr %t169
  ret i64 %r170
}
define i64 @rt_poke(i64 %a56,i64 %a57) {
entry:
  %t171 = alloca i64
  %t172 = alloca i64
  %t174 = alloca i64
  %t177 = alloca i64
  store i64 %a56, ptr %t171
  store i64 %a57, ptr %t172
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
define i64 @rt_at(i64 %a58,i64 %a59) {
entry:
  %t181 = alloca i64
  %t182 = alloca i64
  %t184 = alloca i64
  %t187 = alloca i64
  %t189 = alloca i64
  %t195 = alloca i64
  store i64 %a58, ptr %t181
  store i64 %a59, ptr %t182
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
define i64 @rt_slot(i64 %a60,i64 %a61,i64 %a62) {
entry:
  %t197 = alloca i64
  %t198 = alloca i64
  %t199 = alloca i64
  %t201 = alloca i64
  %t204 = alloca i64
  %t207 = alloca i64
  %t213 = alloca i64
  store i64 %a60, ptr %t197
  store i64 %a61, ptr %t198
  store i64 %a62, ptr %t199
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
define i64 @rt_err(i64 %a63) {
entry:
  %t215 = alloca i64
  %t217 = alloca i64
  store i64 %a63, ptr %t215
  %r216 = load i64, ptr %t215
  store i64 %r216, ptr %t217
  %r218 = load i64, ptr %t217
  %r219 = load i64, ptr %t217
  call void @tr_err(i64 %r219)
  ret i64 0
}
define i64 @rt_quit(i64 %a64) {
entry:
  %t220 = alloca i64
  %t222 = alloca i64
  store i64 %a64, ptr %t220
  %r221 = load i64, ptr %t220
  store i64 %r221, ptr %t222
  %r223 = load i64, ptr %t222
  %r224 = load i64, ptr %t222
  %r225 = trunc i64 %r224 to i32
  call void @exit(i32 %r225)
  ret i64 0
}
define i64 @rt_st(i64 %a65) {
entry:
  %t226 = alloca i64
  %t228 = alloca i64
  %t230 = alloca i64
  %t232 = alloca i64
  %t235 = alloca i64
  %t238 = alloca i64
  %t241 = alloca i64
  store i64 %a65, ptr %t226
  %r227 = call i64 @tr_state()
  store i64 %r227, ptr %t228
  %r229 = load i64, ptr %t228
  store i64 %r229, ptr %t230
  %r231 = load i64, ptr %t230
  store i64 %r231, ptr %t232
  %r233 = load i64, ptr %t232
  %r234 = load i64, ptr %t226
  store i64 %r234, ptr %t235
  %r236 = load i64, ptr %t235
  %r237 = call i64 @rt_at(i64 %r233,i64 %r236)
  store i64 %r237, ptr %t238
  %r239 = load i64, ptr %t238
  %r240 = call i64 @rt_peek(i64 %r239)
  store i64 %r240, ptr %t241
  %r242 = load i64, ptr %t241
  ret i64 %r242
}
define i64 @rt_set_st(i64 %a66,i64 %a67) {
entry:
  %t243 = alloca i64
  %t244 = alloca i64
  %t246 = alloca i64
  %t248 = alloca i64
  %t250 = alloca i64
  %t253 = alloca i64
  %t256 = alloca i64
  %t259 = alloca i64
  %t262 = alloca i64
  store i64 %a66, ptr %t243
  store i64 %a67, ptr %t244
  %r245 = call i64 @tr_state()
  store i64 %r245, ptr %t246
  %r247 = load i64, ptr %t246
  store i64 %r247, ptr %t248
  %r249 = load i64, ptr %t248
  store i64 %r249, ptr %t250
  %r251 = load i64, ptr %t250
  %r252 = load i64, ptr %t243
  store i64 %r252, ptr %t253
  %r254 = load i64, ptr %t253
  %r255 = call i64 @rt_at(i64 %r251,i64 %r254)
  store i64 %r255, ptr %t256
  %r257 = load i64, ptr %t256
  %r258 = load i64, ptr %t244
  store i64 %r258, ptr %t259
  %r260 = load i64, ptr %t259
  %r261 = call i64 @rt_poke(i64 %r257,i64 %r260)
  store i64 %r261, ptr %t262
  ret i64 0
}
define i64 @rt_m_alloc() {
entry:
  %t263 = alloca i64
  %t266 = alloca i64
  %t267 = alloca i64
  %t270 = alloca i64
  %t271 = alloca i64
  %t274 = alloca i64
  %t275 = alloca i64
  %t278 = alloca i64
  %t279 = alloca i64
  %t282 = alloca i64
  %t283 = alloca i64
  %t286 = alloca i64
  %t287 = alloca i64
  %t290 = alloca i64
  %t291 = alloca i64
  %t294 = alloca i64
  %t295 = alloca i64
  %t298 = alloca i64
  %t299 = alloca i64
  %t302 = alloca i64
  %t303 = alloca i64
  %t306 = alloca i64
  %t307 = alloca i64
  %t310 = alloca i64
  %t311 = alloca i64
  %t314 = alloca i64
  %t315 = alloca i64
  %t318 = alloca i64
  %t319 = alloca i64
  %t322 = alloca i64
  %t323 = alloca i64
  %t326 = alloca i64
  %t327 = alloca i64
  %t330 = alloca i64
  store i64 97, ptr %t263
  %r264 = load i64, ptr %t263
  %r265 = call i64 @rt_err(i64 %r264)
  store i64 %r265, ptr %t266
  store i64 108, ptr %t267
  %r268 = load i64, ptr %t267
  %r269 = call i64 @rt_err(i64 %r268)
  store i64 %r269, ptr %t270
  store i64 108, ptr %t271
  %r272 = load i64, ptr %t271
  %r273 = call i64 @rt_err(i64 %r272)
  store i64 %r273, ptr %t274
  store i64 111, ptr %t275
  %r276 = load i64, ptr %t275
  %r277 = call i64 @rt_err(i64 %r276)
  store i64 %r277, ptr %t278
  store i64 99, ptr %t279
  %r280 = load i64, ptr %t279
  %r281 = call i64 @rt_err(i64 %r280)
  store i64 %r281, ptr %t282
  store i64 97, ptr %t283
  %r284 = load i64, ptr %t283
  %r285 = call i64 @rt_err(i64 %r284)
  store i64 %r285, ptr %t286
  store i64 116, ptr %t287
  %r288 = load i64, ptr %t287
  %r289 = call i64 @rt_err(i64 %r288)
  store i64 %r289, ptr %t290
  store i64 105, ptr %t291
  %r292 = load i64, ptr %t291
  %r293 = call i64 @rt_err(i64 %r292)
  store i64 %r293, ptr %t294
  store i64 111, ptr %t295
  %r296 = load i64, ptr %t295
  %r297 = call i64 @rt_err(i64 %r296)
  store i64 %r297, ptr %t298
  store i64 110, ptr %t299
  %r300 = load i64, ptr %t299
  %r301 = call i64 @rt_err(i64 %r300)
  store i64 %r301, ptr %t302
  store i64 32, ptr %t303
  %r304 = load i64, ptr %t303
  %r305 = call i64 @rt_err(i64 %r304)
  store i64 %r305, ptr %t306
  store i64 102, ptr %t307
  %r308 = load i64, ptr %t307
  %r309 = call i64 @rt_err(i64 %r308)
  store i64 %r309, ptr %t310
  store i64 97, ptr %t311
  %r312 = load i64, ptr %t311
  %r313 = call i64 @rt_err(i64 %r312)
  store i64 %r313, ptr %t314
  store i64 105, ptr %t315
  %r316 = load i64, ptr %t315
  %r317 = call i64 @rt_err(i64 %r316)
  store i64 %r317, ptr %t318
  store i64 108, ptr %t319
  %r320 = load i64, ptr %t319
  %r321 = call i64 @rt_err(i64 %r320)
  store i64 %r321, ptr %t322
  store i64 101, ptr %t323
  %r324 = load i64, ptr %t323
  %r325 = call i64 @rt_err(i64 %r324)
  store i64 %r325, ptr %t326
  store i64 100, ptr %t327
  %r328 = load i64, ptr %t327
  %r329 = call i64 @rt_err(i64 %r328)
  store i64 %r329, ptr %t330
  ret i64 0
}
define i64 @rt_m_str_range() {
entry:
  %t331 = alloca i64
  %t334 = alloca i64
  %t335 = alloca i64
  %t338 = alloca i64
  %t339 = alloca i64
  %t342 = alloca i64
  %t343 = alloca i64
  %t346 = alloca i64
  %t347 = alloca i64
  %t350 = alloca i64
  %t351 = alloca i64
  %t354 = alloca i64
  %t355 = alloca i64
  %t358 = alloca i64
  %t359 = alloca i64
  %t362 = alloca i64
  %t363 = alloca i64
  %t366 = alloca i64
  %t367 = alloca i64
  %t370 = alloca i64
  %t371 = alloca i64
  %t374 = alloca i64
  %t375 = alloca i64
  %t378 = alloca i64
  %t379 = alloca i64
  %t382 = alloca i64
  %t383 = alloca i64
  %t386 = alloca i64
  %t387 = alloca i64
  %t390 = alloca i64
  %t391 = alloca i64
  %t394 = alloca i64
  %t395 = alloca i64
  %t398 = alloca i64
  %t399 = alloca i64
  %t402 = alloca i64
  %t403 = alloca i64
  %t406 = alloca i64
  %t407 = alloca i64
  %t410 = alloca i64
  %t411 = alloca i64
  %t414 = alloca i64
  %t415 = alloca i64
  %t418 = alloca i64
  %t419 = alloca i64
  %t422 = alloca i64
  %t423 = alloca i64
  %t426 = alloca i64
  %t427 = alloca i64
  %t430 = alloca i64
  %t431 = alloca i64
  %t434 = alloca i64
  store i64 115, ptr %t331
  %r332 = load i64, ptr %t331
  %r333 = call i64 @rt_err(i64 %r332)
  store i64 %r333, ptr %t334
  store i64 116, ptr %t335
  %r336 = load i64, ptr %t335
  %r337 = call i64 @rt_err(i64 %r336)
  store i64 %r337, ptr %t338
  store i64 114, ptr %t339
  %r340 = load i64, ptr %t339
  %r341 = call i64 @rt_err(i64 %r340)
  store i64 %r341, ptr %t342
  store i64 105, ptr %t343
  %r344 = load i64, ptr %t343
  %r345 = call i64 @rt_err(i64 %r344)
  store i64 %r345, ptr %t346
  store i64 110, ptr %t347
  %r348 = load i64, ptr %t347
  %r349 = call i64 @rt_err(i64 %r348)
  store i64 %r349, ptr %t350
  store i64 103, ptr %t351
  %r352 = load i64, ptr %t351
  %r353 = call i64 @rt_err(i64 %r352)
  store i64 %r353, ptr %t354
  store i64 32, ptr %t355
  %r356 = load i64, ptr %t355
  %r357 = call i64 @rt_err(i64 %r356)
  store i64 %r357, ptr %t358
  store i64 104, ptr %t359
  %r360 = load i64, ptr %t359
  %r361 = call i64 @rt_err(i64 %r360)
  store i64 %r361, ptr %t362
  store i64 97, ptr %t363
  %r364 = load i64, ptr %t363
  %r365 = call i64 @rt_err(i64 %r364)
  store i64 %r365, ptr %t366
  store i64 110, ptr %t367
  %r368 = load i64, ptr %t367
  %r369 = call i64 @rt_err(i64 %r368)
  store i64 %r369, ptr %t370
  store i64 100, ptr %t371
  %r372 = load i64, ptr %t371
  %r373 = call i64 @rt_err(i64 %r372)
  store i64 %r373, ptr %t374
  store i64 108, ptr %t375
  %r376 = load i64, ptr %t375
  %r377 = call i64 @rt_err(i64 %r376)
  store i64 %r377, ptr %t378
  store i64 101, ptr %t379
  %r380 = load i64, ptr %t379
  %r381 = call i64 @rt_err(i64 %r380)
  store i64 %r381, ptr %t382
  store i64 32, ptr %t383
  %r384 = load i64, ptr %t383
  %r385 = call i64 @rt_err(i64 %r384)
  store i64 %r385, ptr %t386
  store i64 111, ptr %t387
  %r388 = load i64, ptr %t387
  %r389 = call i64 @rt_err(i64 %r388)
  store i64 %r389, ptr %t390
  store i64 117, ptr %t391
  %r392 = load i64, ptr %t391
  %r393 = call i64 @rt_err(i64 %r392)
  store i64 %r393, ptr %t394
  store i64 116, ptr %t395
  %r396 = load i64, ptr %t395
  %r397 = call i64 @rt_err(i64 %r396)
  store i64 %r397, ptr %t398
  store i64 32, ptr %t399
  %r400 = load i64, ptr %t399
  %r401 = call i64 @rt_err(i64 %r400)
  store i64 %r401, ptr %t402
  store i64 111, ptr %t403
  %r404 = load i64, ptr %t403
  %r405 = call i64 @rt_err(i64 %r404)
  store i64 %r405, ptr %t406
  store i64 102, ptr %t407
  %r408 = load i64, ptr %t407
  %r409 = call i64 @rt_err(i64 %r408)
  store i64 %r409, ptr %t410
  store i64 32, ptr %t411
  %r412 = load i64, ptr %t411
  %r413 = call i64 @rt_err(i64 %r412)
  store i64 %r413, ptr %t414
  store i64 114, ptr %t415
  %r416 = load i64, ptr %t415
  %r417 = call i64 @rt_err(i64 %r416)
  store i64 %r417, ptr %t418
  store i64 97, ptr %t419
  %r420 = load i64, ptr %t419
  %r421 = call i64 @rt_err(i64 %r420)
  store i64 %r421, ptr %t422
  store i64 110, ptr %t423
  %r424 = load i64, ptr %t423
  %r425 = call i64 @rt_err(i64 %r424)
  store i64 %r425, ptr %t426
  store i64 103, ptr %t427
  %r428 = load i64, ptr %t427
  %r429 = call i64 @rt_err(i64 %r428)
  store i64 %r429, ptr %t430
  store i64 101, ptr %t431
  %r432 = load i64, ptr %t431
  %r433 = call i64 @rt_err(i64 %r432)
  store i64 %r433, ptr %t434
  ret i64 0
}
define i64 @rt_m_str_freed() {
entry:
  %t435 = alloca i64
  %t438 = alloca i64
  %t439 = alloca i64
  %t442 = alloca i64
  %t443 = alloca i64
  %t446 = alloca i64
  %t447 = alloca i64
  %t450 = alloca i64
  %t451 = alloca i64
  %t454 = alloca i64
  %t455 = alloca i64
  %t458 = alloca i64
  %t459 = alloca i64
  %t462 = alloca i64
  %t463 = alloca i64
  %t466 = alloca i64
  %t467 = alloca i64
  %t470 = alloca i64
  %t471 = alloca i64
  %t474 = alloca i64
  %t475 = alloca i64
  %t478 = alloca i64
  %t479 = alloca i64
  %t482 = alloca i64
  %t483 = alloca i64
  %t486 = alloca i64
  %t487 = alloca i64
  %t490 = alloca i64
  %t491 = alloca i64
  %t494 = alloca i64
  %t495 = alloca i64
  %t498 = alloca i64
  %t499 = alloca i64
  %t502 = alloca i64
  %t503 = alloca i64
  %t506 = alloca i64
  %t507 = alloca i64
  %t510 = alloca i64
  %t511 = alloca i64
  %t514 = alloca i64
  %t515 = alloca i64
  %t518 = alloca i64
  store i64 117, ptr %t435
  %r436 = load i64, ptr %t435
  %r437 = call i64 @rt_err(i64 %r436)
  store i64 %r437, ptr %t438
  store i64 115, ptr %t439
  %r440 = load i64, ptr %t439
  %r441 = call i64 @rt_err(i64 %r440)
  store i64 %r441, ptr %t442
  store i64 101, ptr %t443
  %r444 = load i64, ptr %t443
  %r445 = call i64 @rt_err(i64 %r444)
  store i64 %r445, ptr %t446
  store i64 32, ptr %t447
  %r448 = load i64, ptr %t447
  %r449 = call i64 @rt_err(i64 %r448)
  store i64 %r449, ptr %t450
  store i64 111, ptr %t451
  %r452 = load i64, ptr %t451
  %r453 = call i64 @rt_err(i64 %r452)
  store i64 %r453, ptr %t454
  store i64 102, ptr %t455
  %r456 = load i64, ptr %t455
  %r457 = call i64 @rt_err(i64 %r456)
  store i64 %r457, ptr %t458
  store i64 32, ptr %t459
  %r460 = load i64, ptr %t459
  %r461 = call i64 @rt_err(i64 %r460)
  store i64 %r461, ptr %t462
  store i64 97, ptr %t463
  %r464 = load i64, ptr %t463
  %r465 = call i64 @rt_err(i64 %r464)
  store i64 %r465, ptr %t466
  store i64 32, ptr %t467
  %r468 = load i64, ptr %t467
  %r469 = call i64 @rt_err(i64 %r468)
  store i64 %r469, ptr %t470
  store i64 102, ptr %t471
  %r472 = load i64, ptr %t471
  %r473 = call i64 @rt_err(i64 %r472)
  store i64 %r473, ptr %t474
  store i64 114, ptr %t475
  %r476 = load i64, ptr %t475
  %r477 = call i64 @rt_err(i64 %r476)
  store i64 %r477, ptr %t478
  store i64 101, ptr %t479
  %r480 = load i64, ptr %t479
  %r481 = call i64 @rt_err(i64 %r480)
  store i64 %r481, ptr %t482
  store i64 101, ptr %t483
  %r484 = load i64, ptr %t483
  %r485 = call i64 @rt_err(i64 %r484)
  store i64 %r485, ptr %t486
  store i64 100, ptr %t487
  %r488 = load i64, ptr %t487
  %r489 = call i64 @rt_err(i64 %r488)
  store i64 %r489, ptr %t490
  store i64 32, ptr %t491
  %r492 = load i64, ptr %t491
  %r493 = call i64 @rt_err(i64 %r492)
  store i64 %r493, ptr %t494
  store i64 83, ptr %t495
  %r496 = load i64, ptr %t495
  %r497 = call i64 @rt_err(i64 %r496)
  store i64 %r497, ptr %t498
  store i64 116, ptr %t499
  %r500 = load i64, ptr %t499
  %r501 = call i64 @rt_err(i64 %r500)
  store i64 %r501, ptr %t502
  store i64 114, ptr %t503
  %r504 = load i64, ptr %t503
  %r505 = call i64 @rt_err(i64 %r504)
  store i64 %r505, ptr %t506
  store i64 105, ptr %t507
  %r508 = load i64, ptr %t507
  %r509 = call i64 @rt_err(i64 %r508)
  store i64 %r509, ptr %t510
  store i64 110, ptr %t511
  %r512 = load i64, ptr %t511
  %r513 = call i64 @rt_err(i64 %r512)
  store i64 %r513, ptr %t514
  store i64 103, ptr %t515
  %r516 = load i64, ptr %t515
  %r517 = call i64 @rt_err(i64 %r516)
  store i64 %r517, ptr %t518
  ret i64 0
}
define i64 @rt_m_vec_range() {
entry:
  %t519 = alloca i64
  %t522 = alloca i64
  %t523 = alloca i64
  %t526 = alloca i64
  %t527 = alloca i64
  %t530 = alloca i64
  %t531 = alloca i64
  %t534 = alloca i64
  %t535 = alloca i64
  %t538 = alloca i64
  %t539 = alloca i64
  %t542 = alloca i64
  %t543 = alloca i64
  %t546 = alloca i64
  %t547 = alloca i64
  %t550 = alloca i64
  %t551 = alloca i64
  %t554 = alloca i64
  %t555 = alloca i64
  %t558 = alloca i64
  %t559 = alloca i64
  %t562 = alloca i64
  %t563 = alloca i64
  %t566 = alloca i64
  %t567 = alloca i64
  %t570 = alloca i64
  %t571 = alloca i64
  %t574 = alloca i64
  %t575 = alloca i64
  %t578 = alloca i64
  %t579 = alloca i64
  %t582 = alloca i64
  %t583 = alloca i64
  %t586 = alloca i64
  %t587 = alloca i64
  %t590 = alloca i64
  %t591 = alloca i64
  %t594 = alloca i64
  %t595 = alloca i64
  %t598 = alloca i64
  %t599 = alloca i64
  %t602 = alloca i64
  %t603 = alloca i64
  %t606 = alloca i64
  %t607 = alloca i64
  %t610 = alloca i64
  store i64 118, ptr %t519
  %r520 = load i64, ptr %t519
  %r521 = call i64 @rt_err(i64 %r520)
  store i64 %r521, ptr %t522
  store i64 101, ptr %t523
  %r524 = load i64, ptr %t523
  %r525 = call i64 @rt_err(i64 %r524)
  store i64 %r525, ptr %t526
  store i64 99, ptr %t527
  %r528 = load i64, ptr %t527
  %r529 = call i64 @rt_err(i64 %r528)
  store i64 %r529, ptr %t530
  store i64 32, ptr %t531
  %r532 = load i64, ptr %t531
  %r533 = call i64 @rt_err(i64 %r532)
  store i64 %r533, ptr %t534
  store i64 104, ptr %t535
  %r536 = load i64, ptr %t535
  %r537 = call i64 @rt_err(i64 %r536)
  store i64 %r537, ptr %t538
  store i64 97, ptr %t539
  %r540 = load i64, ptr %t539
  %r541 = call i64 @rt_err(i64 %r540)
  store i64 %r541, ptr %t542
  store i64 110, ptr %t543
  %r544 = load i64, ptr %t543
  %r545 = call i64 @rt_err(i64 %r544)
  store i64 %r545, ptr %t546
  store i64 100, ptr %t547
  %r548 = load i64, ptr %t547
  %r549 = call i64 @rt_err(i64 %r548)
  store i64 %r549, ptr %t550
  store i64 108, ptr %t551
  %r552 = load i64, ptr %t551
  %r553 = call i64 @rt_err(i64 %r552)
  store i64 %r553, ptr %t554
  store i64 101, ptr %t555
  %r556 = load i64, ptr %t555
  %r557 = call i64 @rt_err(i64 %r556)
  store i64 %r557, ptr %t558
  store i64 32, ptr %t559
  %r560 = load i64, ptr %t559
  %r561 = call i64 @rt_err(i64 %r560)
  store i64 %r561, ptr %t562
  store i64 111, ptr %t563
  %r564 = load i64, ptr %t563
  %r565 = call i64 @rt_err(i64 %r564)
  store i64 %r565, ptr %t566
  store i64 117, ptr %t567
  %r568 = load i64, ptr %t567
  %r569 = call i64 @rt_err(i64 %r568)
  store i64 %r569, ptr %t570
  store i64 116, ptr %t571
  %r572 = load i64, ptr %t571
  %r573 = call i64 @rt_err(i64 %r572)
  store i64 %r573, ptr %t574
  store i64 32, ptr %t575
  %r576 = load i64, ptr %t575
  %r577 = call i64 @rt_err(i64 %r576)
  store i64 %r577, ptr %t578
  store i64 111, ptr %t579
  %r580 = load i64, ptr %t579
  %r581 = call i64 @rt_err(i64 %r580)
  store i64 %r581, ptr %t582
  store i64 102, ptr %t583
  %r584 = load i64, ptr %t583
  %r585 = call i64 @rt_err(i64 %r584)
  store i64 %r585, ptr %t586
  store i64 32, ptr %t587
  %r588 = load i64, ptr %t587
  %r589 = call i64 @rt_err(i64 %r588)
  store i64 %r589, ptr %t590
  store i64 114, ptr %t591
  %r592 = load i64, ptr %t591
  %r593 = call i64 @rt_err(i64 %r592)
  store i64 %r593, ptr %t594
  store i64 97, ptr %t595
  %r596 = load i64, ptr %t595
  %r597 = call i64 @rt_err(i64 %r596)
  store i64 %r597, ptr %t598
  store i64 110, ptr %t599
  %r600 = load i64, ptr %t599
  %r601 = call i64 @rt_err(i64 %r600)
  store i64 %r601, ptr %t602
  store i64 103, ptr %t603
  %r604 = load i64, ptr %t603
  %r605 = call i64 @rt_err(i64 %r604)
  store i64 %r605, ptr %t606
  store i64 101, ptr %t607
  %r608 = load i64, ptr %t607
  %r609 = call i64 @rt_err(i64 %r608)
  store i64 %r609, ptr %t610
  ret i64 0
}
define i64 @rt_m_vec_freed() {
entry:
  %t611 = alloca i64
  %t614 = alloca i64
  %t615 = alloca i64
  %t618 = alloca i64
  %t619 = alloca i64
  %t622 = alloca i64
  %t623 = alloca i64
  %t626 = alloca i64
  %t627 = alloca i64
  %t630 = alloca i64
  %t631 = alloca i64
  %t634 = alloca i64
  %t635 = alloca i64
  %t638 = alloca i64
  %t639 = alloca i64
  %t642 = alloca i64
  %t643 = alloca i64
  %t646 = alloca i64
  %t647 = alloca i64
  %t650 = alloca i64
  %t651 = alloca i64
  %t654 = alloca i64
  %t655 = alloca i64
  %t658 = alloca i64
  %t659 = alloca i64
  %t662 = alloca i64
  %t663 = alloca i64
  %t666 = alloca i64
  %t667 = alloca i64
  %t670 = alloca i64
  %t671 = alloca i64
  %t674 = alloca i64
  %t675 = alloca i64
  %t678 = alloca i64
  %t679 = alloca i64
  %t682 = alloca i64
  store i64 117, ptr %t611
  %r612 = load i64, ptr %t611
  %r613 = call i64 @rt_err(i64 %r612)
  store i64 %r613, ptr %t614
  store i64 115, ptr %t615
  %r616 = load i64, ptr %t615
  %r617 = call i64 @rt_err(i64 %r616)
  store i64 %r617, ptr %t618
  store i64 101, ptr %t619
  %r620 = load i64, ptr %t619
  %r621 = call i64 @rt_err(i64 %r620)
  store i64 %r621, ptr %t622
  store i64 32, ptr %t623
  %r624 = load i64, ptr %t623
  %r625 = call i64 @rt_err(i64 %r624)
  store i64 %r625, ptr %t626
  store i64 111, ptr %t627
  %r628 = load i64, ptr %t627
  %r629 = call i64 @rt_err(i64 %r628)
  store i64 %r629, ptr %t630
  store i64 102, ptr %t631
  %r632 = load i64, ptr %t631
  %r633 = call i64 @rt_err(i64 %r632)
  store i64 %r633, ptr %t634
  store i64 32, ptr %t635
  %r636 = load i64, ptr %t635
  %r637 = call i64 @rt_err(i64 %r636)
  store i64 %r637, ptr %t638
  store i64 97, ptr %t639
  %r640 = load i64, ptr %t639
  %r641 = call i64 @rt_err(i64 %r640)
  store i64 %r641, ptr %t642
  store i64 32, ptr %t643
  %r644 = load i64, ptr %t643
  %r645 = call i64 @rt_err(i64 %r644)
  store i64 %r645, ptr %t646
  store i64 102, ptr %t647
  %r648 = load i64, ptr %t647
  %r649 = call i64 @rt_err(i64 %r648)
  store i64 %r649, ptr %t650
  store i64 114, ptr %t651
  %r652 = load i64, ptr %t651
  %r653 = call i64 @rt_err(i64 %r652)
  store i64 %r653, ptr %t654
  store i64 101, ptr %t655
  %r656 = load i64, ptr %t655
  %r657 = call i64 @rt_err(i64 %r656)
  store i64 %r657, ptr %t658
  store i64 101, ptr %t659
  %r660 = load i64, ptr %t659
  %r661 = call i64 @rt_err(i64 %r660)
  store i64 %r661, ptr %t662
  store i64 100, ptr %t663
  %r664 = load i64, ptr %t663
  %r665 = call i64 @rt_err(i64 %r664)
  store i64 %r665, ptr %t666
  store i64 32, ptr %t667
  %r668 = load i64, ptr %t667
  %r669 = call i64 @rt_err(i64 %r668)
  store i64 %r669, ptr %t670
  store i64 86, ptr %t671
  %r672 = load i64, ptr %t671
  %r673 = call i64 @rt_err(i64 %r672)
  store i64 %r673, ptr %t674
  store i64 101, ptr %t675
  %r676 = load i64, ptr %t675
  %r677 = call i64 @rt_err(i64 %r676)
  store i64 %r677, ptr %t678
  store i64 99, ptr %t679
  %r680 = load i64, ptr %t679
  %r681 = call i64 @rt_err(i64 %r680)
  store i64 %r681, ptr %t682
  ret i64 0
}
define i64 @rt_m_drop_hook() {
entry:
  %t683 = alloca i64
  %t686 = alloca i64
  %t687 = alloca i64
  %t690 = alloca i64
  %t691 = alloca i64
  %t694 = alloca i64
  %t695 = alloca i64
  %t698 = alloca i64
  %t699 = alloca i64
  %t702 = alloca i64
  %t703 = alloca i64
  %t706 = alloca i64
  %t707 = alloca i64
  %t710 = alloca i64
  %t711 = alloca i64
  %t714 = alloca i64
  %t715 = alloca i64
  %t718 = alloca i64
  %t719 = alloca i64
  %t722 = alloca i64
  %t723 = alloca i64
  %t726 = alloca i64
  %t727 = alloca i64
  %t730 = alloca i64
  %t731 = alloca i64
  %t734 = alloca i64
  %t735 = alloca i64
  %t738 = alloca i64
  %t739 = alloca i64
  %t742 = alloca i64
  %t743 = alloca i64
  %t746 = alloca i64
  %t747 = alloca i64
  %t750 = alloca i64
  store i64 109, ptr %t683
  %r684 = load i64, ptr %t683
  %r685 = call i64 @rt_err(i64 %r684)
  store i64 %r685, ptr %t686
  store i64 105, ptr %t687
  %r688 = load i64, ptr %t687
  %r689 = call i64 @rt_err(i64 %r688)
  store i64 %r689, ptr %t690
  store i64 115, ptr %t691
  %r692 = load i64, ptr %t691
  %r693 = call i64 @rt_err(i64 %r692)
  store i64 %r693, ptr %t694
  store i64 115, ptr %t695
  %r696 = load i64, ptr %t695
  %r697 = call i64 @rt_err(i64 %r696)
  store i64 %r697, ptr %t698
  store i64 105, ptr %t699
  %r700 = load i64, ptr %t699
  %r701 = call i64 @rt_err(i64 %r700)
  store i64 %r701, ptr %t702
  store i64 110, ptr %t703
  %r704 = load i64, ptr %t703
  %r705 = call i64 @rt_err(i64 %r704)
  store i64 %r705, ptr %t706
  store i64 103, ptr %t707
  %r708 = load i64, ptr %t707
  %r709 = call i64 @rt_err(i64 %r708)
  store i64 %r709, ptr %t710
  store i64 32, ptr %t711
  %r712 = load i64, ptr %t711
  %r713 = call i64 @rt_err(i64 %r712)
  store i64 %r713, ptr %t714
  store i64 100, ptr %t715
  %r716 = load i64, ptr %t715
  %r717 = call i64 @rt_err(i64 %r716)
  store i64 %r717, ptr %t718
  store i64 114, ptr %t719
  %r720 = load i64, ptr %t719
  %r721 = call i64 @rt_err(i64 %r720)
  store i64 %r721, ptr %t722
  store i64 111, ptr %t723
  %r724 = load i64, ptr %t723
  %r725 = call i64 @rt_err(i64 %r724)
  store i64 %r725, ptr %t726
  store i64 112, ptr %t727
  %r728 = load i64, ptr %t727
  %r729 = call i64 @rt_err(i64 %r728)
  store i64 %r729, ptr %t730
  store i64 32, ptr %t731
  %r732 = load i64, ptr %t731
  %r733 = call i64 @rt_err(i64 %r732)
  store i64 %r733, ptr %t734
  store i64 104, ptr %t735
  %r736 = load i64, ptr %t735
  %r737 = call i64 @rt_err(i64 %r736)
  store i64 %r737, ptr %t738
  store i64 111, ptr %t739
  %r740 = load i64, ptr %t739
  %r741 = call i64 @rt_err(i64 %r740)
  store i64 %r741, ptr %t742
  store i64 111, ptr %t743
  %r744 = load i64, ptr %t743
  %r745 = call i64 @rt_err(i64 %r744)
  store i64 %r745, ptr %t746
  store i64 107, ptr %t747
  %r748 = load i64, ptr %t747
  %r749 = call i64 @rt_err(i64 %r748)
  store i64 %r749, ptr %t750
  ret i64 0
}
define i64 @rt_m_copy_hook() {
entry:
  %t751 = alloca i64
  %t754 = alloca i64
  %t755 = alloca i64
  %t758 = alloca i64
  %t759 = alloca i64
  %t762 = alloca i64
  %t763 = alloca i64
  %t766 = alloca i64
  %t767 = alloca i64
  %t770 = alloca i64
  %t771 = alloca i64
  %t774 = alloca i64
  %t775 = alloca i64
  %t778 = alloca i64
  %t779 = alloca i64
  %t782 = alloca i64
  %t783 = alloca i64
  %t786 = alloca i64
  %t787 = alloca i64
  %t790 = alloca i64
  %t791 = alloca i64
  %t794 = alloca i64
  %t795 = alloca i64
  %t798 = alloca i64
  %t799 = alloca i64
  %t802 = alloca i64
  %t803 = alloca i64
  %t806 = alloca i64
  %t807 = alloca i64
  %t810 = alloca i64
  %t811 = alloca i64
  %t814 = alloca i64
  %t815 = alloca i64
  %t818 = alloca i64
  store i64 109, ptr %t751
  %r752 = load i64, ptr %t751
  %r753 = call i64 @rt_err(i64 %r752)
  store i64 %r753, ptr %t754
  store i64 105, ptr %t755
  %r756 = load i64, ptr %t755
  %r757 = call i64 @rt_err(i64 %r756)
  store i64 %r757, ptr %t758
  store i64 115, ptr %t759
  %r760 = load i64, ptr %t759
  %r761 = call i64 @rt_err(i64 %r760)
  store i64 %r761, ptr %t762
  store i64 115, ptr %t763
  %r764 = load i64, ptr %t763
  %r765 = call i64 @rt_err(i64 %r764)
  store i64 %r765, ptr %t766
  store i64 105, ptr %t767
  %r768 = load i64, ptr %t767
  %r769 = call i64 @rt_err(i64 %r768)
  store i64 %r769, ptr %t770
  store i64 110, ptr %t771
  %r772 = load i64, ptr %t771
  %r773 = call i64 @rt_err(i64 %r772)
  store i64 %r773, ptr %t774
  store i64 103, ptr %t775
  %r776 = load i64, ptr %t775
  %r777 = call i64 @rt_err(i64 %r776)
  store i64 %r777, ptr %t778
  store i64 32, ptr %t779
  %r780 = load i64, ptr %t779
  %r781 = call i64 @rt_err(i64 %r780)
  store i64 %r781, ptr %t782
  store i64 99, ptr %t783
  %r784 = load i64, ptr %t783
  %r785 = call i64 @rt_err(i64 %r784)
  store i64 %r785, ptr %t786
  store i64 111, ptr %t787
  %r788 = load i64, ptr %t787
  %r789 = call i64 @rt_err(i64 %r788)
  store i64 %r789, ptr %t790
  store i64 112, ptr %t791
  %r792 = load i64, ptr %t791
  %r793 = call i64 @rt_err(i64 %r792)
  store i64 %r793, ptr %t794
  store i64 121, ptr %t795
  %r796 = load i64, ptr %t795
  %r797 = call i64 @rt_err(i64 %r796)
  store i64 %r797, ptr %t798
  store i64 32, ptr %t799
  %r800 = load i64, ptr %t799
  %r801 = call i64 @rt_err(i64 %r800)
  store i64 %r801, ptr %t802
  store i64 104, ptr %t803
  %r804 = load i64, ptr %t803
  %r805 = call i64 @rt_err(i64 %r804)
  store i64 %r805, ptr %t806
  store i64 111, ptr %t807
  %r808 = load i64, ptr %t807
  %r809 = call i64 @rt_err(i64 %r808)
  store i64 %r809, ptr %t810
  store i64 111, ptr %t811
  %r812 = load i64, ptr %t811
  %r813 = call i64 @rt_err(i64 %r812)
  store i64 %r813, ptr %t814
  store i64 107, ptr %t815
  %r816 = load i64, ptr %t815
  %r817 = call i64 @rt_err(i64 %r816)
  store i64 %r817, ptr %t818
  ret i64 0
}
define i64 @rt_m_oob() {
entry:
  %t819 = alloca i64
  %t822 = alloca i64
  %t823 = alloca i64
  %t826 = alloca i64
  %t827 = alloca i64
  %t830 = alloca i64
  %t831 = alloca i64
  %t834 = alloca i64
  %t835 = alloca i64
  %t838 = alloca i64
  %t839 = alloca i64
  %t842 = alloca i64
  %t843 = alloca i64
  %t846 = alloca i64
  %t847 = alloca i64
  %t850 = alloca i64
  %t851 = alloca i64
  %t854 = alloca i64
  %t855 = alloca i64
  %t858 = alloca i64
  %t859 = alloca i64
  %t862 = alloca i64
  %t863 = alloca i64
  %t866 = alloca i64
  %t867 = alloca i64
  %t870 = alloca i64
  %t871 = alloca i64
  %t874 = alloca i64
  %t875 = alloca i64
  %t878 = alloca i64
  %t879 = alloca i64
  %t882 = alloca i64
  %t883 = alloca i64
  %t886 = alloca i64
  %t887 = alloca i64
  %t890 = alloca i64
  %t891 = alloca i64
  %t894 = alloca i64
  %t895 = alloca i64
  %t898 = alloca i64
  %t899 = alloca i64
  %t902 = alloca i64
  %t903 = alloca i64
  %t906 = alloca i64
  %t907 = alloca i64
  %t910 = alloca i64
  %t911 = alloca i64
  %t914 = alloca i64
  %t915 = alloca i64
  %t918 = alloca i64
  %t919 = alloca i64
  %t922 = alloca i64
  %t923 = alloca i64
  %t926 = alloca i64
  %t927 = alloca i64
  %t930 = alloca i64
  %t931 = alloca i64
  %t934 = alloca i64
  %t935 = alloca i64
  %t938 = alloca i64
  %t939 = alloca i64
  %t942 = alloca i64
  %t943 = alloca i64
  %t946 = alloca i64
  %t947 = alloca i64
  %t950 = alloca i64
  %t951 = alloca i64
  %t954 = alloca i64
  %t955 = alloca i64
  %t958 = alloca i64
  store i64 105, ptr %t819
  %r820 = load i64, ptr %t819
  %r821 = call i64 @rt_err(i64 %r820)
  store i64 %r821, ptr %t822
  store i64 110, ptr %t823
  %r824 = load i64, ptr %t823
  %r825 = call i64 @rt_err(i64 %r824)
  store i64 %r825, ptr %t826
  store i64 100, ptr %t827
  %r828 = load i64, ptr %t827
  %r829 = call i64 @rt_err(i64 %r828)
  store i64 %r829, ptr %t830
  store i64 101, ptr %t831
  %r832 = load i64, ptr %t831
  %r833 = call i64 @rt_err(i64 %r832)
  store i64 %r833, ptr %t834
  store i64 120, ptr %t835
  %r836 = load i64, ptr %t835
  %r837 = call i64 @rt_err(i64 %r836)
  store i64 %r837, ptr %t838
  store i64 32, ptr %t839
  %r840 = load i64, ptr %t839
  %r841 = call i64 @rt_err(i64 %r840)
  store i64 %r841, ptr %t842
  store i64 111, ptr %t843
  %r844 = load i64, ptr %t843
  %r845 = call i64 @rt_err(i64 %r844)
  store i64 %r845, ptr %t846
  store i64 117, ptr %t847
  %r848 = load i64, ptr %t847
  %r849 = call i64 @rt_err(i64 %r848)
  store i64 %r849, ptr %t850
  store i64 116, ptr %t851
  %r852 = load i64, ptr %t851
  %r853 = call i64 @rt_err(i64 %r852)
  store i64 %r853, ptr %t854
  store i64 32, ptr %t855
  %r856 = load i64, ptr %t855
  %r857 = call i64 @rt_err(i64 %r856)
  store i64 %r857, ptr %t858
  store i64 111, ptr %t859
  %r860 = load i64, ptr %t859
  %r861 = call i64 @rt_err(i64 %r860)
  store i64 %r861, ptr %t862
  store i64 102, ptr %t863
  %r864 = load i64, ptr %t863
  %r865 = call i64 @rt_err(i64 %r864)
  store i64 %r865, ptr %t866
  store i64 32, ptr %t867
  %r868 = load i64, ptr %t867
  %r869 = call i64 @rt_err(i64 %r868)
  store i64 %r869, ptr %t870
  store i64 98, ptr %t871
  %r872 = load i64, ptr %t871
  %r873 = call i64 @rt_err(i64 %r872)
  store i64 %r873, ptr %t874
  store i64 111, ptr %t875
  %r876 = load i64, ptr %t875
  %r877 = call i64 @rt_err(i64 %r876)
  store i64 %r877, ptr %t878
  store i64 117, ptr %t879
  %r880 = load i64, ptr %t879
  %r881 = call i64 @rt_err(i64 %r880)
  store i64 %r881, ptr %t882
  store i64 110, ptr %t883
  %r884 = load i64, ptr %t883
  %r885 = call i64 @rt_err(i64 %r884)
  store i64 %r885, ptr %t886
  store i64 100, ptr %t887
  %r888 = load i64, ptr %t887
  %r889 = call i64 @rt_err(i64 %r888)
  store i64 %r889, ptr %t890
  store i64 115, ptr %t891
  %r892 = load i64, ptr %t891
  %r893 = call i64 @rt_err(i64 %r892)
  store i64 %r893, ptr %t894
  store i64 58, ptr %t895
  %r896 = load i64, ptr %t895
  %r897 = call i64 @rt_err(i64 %r896)
  store i64 %r897, ptr %t898
  store i64 32, ptr %t899
  %r900 = load i64, ptr %t899
  %r901 = call i64 @rt_err(i64 %r900)
  store i64 %r901, ptr %t902
  store i64 116, ptr %t903
  %r904 = load i64, ptr %t903
  %r905 = call i64 @rt_err(i64 %r904)
  store i64 %r905, ptr %t906
  store i64 104, ptr %t907
  %r908 = load i64, ptr %t907
  %r909 = call i64 @rt_err(i64 %r908)
  store i64 %r909, ptr %t910
  store i64 101, ptr %t911
  %r912 = load i64, ptr %t911
  %r913 = call i64 @rt_err(i64 %r912)
  store i64 %r913, ptr %t914
  store i64 32, ptr %t915
  %r916 = load i64, ptr %t915
  %r917 = call i64 @rt_err(i64 %r916)
  store i64 %r917, ptr %t918
  store i64 108, ptr %t919
  %r920 = load i64, ptr %t919
  %r921 = call i64 @rt_err(i64 %r920)
  store i64 %r921, ptr %t922
  store i64 101, ptr %t923
  %r924 = load i64, ptr %t923
  %r925 = call i64 @rt_err(i64 %r924)
  store i64 %r925, ptr %t926
  store i64 110, ptr %t927
  %r928 = load i64, ptr %t927
  %r929 = call i64 @rt_err(i64 %r928)
  store i64 %r929, ptr %t930
  store i64 103, ptr %t931
  %r932 = load i64, ptr %t931
  %r933 = call i64 @rt_err(i64 %r932)
  store i64 %r933, ptr %t934
  store i64 116, ptr %t935
  %r936 = load i64, ptr %t935
  %r937 = call i64 @rt_err(i64 %r936)
  store i64 %r937, ptr %t938
  store i64 104, ptr %t939
  %r940 = load i64, ptr %t939
  %r941 = call i64 @rt_err(i64 %r940)
  store i64 %r941, ptr %t942
  store i64 32, ptr %t943
  %r944 = load i64, ptr %t943
  %r945 = call i64 @rt_err(i64 %r944)
  store i64 %r945, ptr %t946
  store i64 105, ptr %t947
  %r948 = load i64, ptr %t947
  %r949 = call i64 @rt_err(i64 %r948)
  store i64 %r949, ptr %t950
  store i64 115, ptr %t951
  %r952 = load i64, ptr %t951
  %r953 = call i64 @rt_err(i64 %r952)
  store i64 %r953, ptr %t954
  store i64 32, ptr %t955
  %r956 = load i64, ptr %t955
  %r957 = call i64 @rt_err(i64 %r956)
  store i64 %r957, ptr %t958
  ret i64 0
}
define i64 @rt_m_vec_index() {
entry:
  %t959 = alloca i64
  %t962 = alloca i64
  %t963 = alloca i64
  %t966 = alloca i64
  %t967 = alloca i64
  %t970 = alloca i64
  %t971 = alloca i64
  %t974 = alloca i64
  %t975 = alloca i64
  %t978 = alloca i64
  %t979 = alloca i64
  %t982 = alloca i64
  %t983 = alloca i64
  %t986 = alloca i64
  %t987 = alloca i64
  %t990 = alloca i64
  %t991 = alloca i64
  %t994 = alloca i64
  %t995 = alloca i64
  %t998 = alloca i64
  %t999 = alloca i64
  %t1002 = alloca i64
  %t1003 = alloca i64
  %t1006 = alloca i64
  %t1007 = alloca i64
  %t1010 = alloca i64
  %t1011 = alloca i64
  %t1014 = alloca i64
  %t1015 = alloca i64
  %t1018 = alloca i64
  %t1019 = alloca i64
  %t1022 = alloca i64
  %t1023 = alloca i64
  %t1026 = alloca i64
  %t1027 = alloca i64
  %t1030 = alloca i64
  %t1031 = alloca i64
  %t1034 = alloca i64
  %t1035 = alloca i64
  %t1038 = alloca i64
  %t1039 = alloca i64
  %t1042 = alloca i64
  %t1043 = alloca i64
  %t1046 = alloca i64
  store i64 118, ptr %t959
  %r960 = load i64, ptr %t959
  %r961 = call i64 @rt_err(i64 %r960)
  store i64 %r961, ptr %t962
  store i64 101, ptr %t963
  %r964 = load i64, ptr %t963
  %r965 = call i64 @rt_err(i64 %r964)
  store i64 %r965, ptr %t966
  store i64 99, ptr %t967
  %r968 = load i64, ptr %t967
  %r969 = call i64 @rt_err(i64 %r968)
  store i64 %r969, ptr %t970
  store i64 32, ptr %t971
  %r972 = load i64, ptr %t971
  %r973 = call i64 @rt_err(i64 %r972)
  store i64 %r973, ptr %t974
  store i64 105, ptr %t975
  %r976 = load i64, ptr %t975
  %r977 = call i64 @rt_err(i64 %r976)
  store i64 %r977, ptr %t978
  store i64 110, ptr %t979
  %r980 = load i64, ptr %t979
  %r981 = call i64 @rt_err(i64 %r980)
  store i64 %r981, ptr %t982
  store i64 100, ptr %t983
  %r984 = load i64, ptr %t983
  %r985 = call i64 @rt_err(i64 %r984)
  store i64 %r985, ptr %t986
  store i64 101, ptr %t987
  %r988 = load i64, ptr %t987
  %r989 = call i64 @rt_err(i64 %r988)
  store i64 %r989, ptr %t990
  store i64 120, ptr %t991
  %r992 = load i64, ptr %t991
  %r993 = call i64 @rt_err(i64 %r992)
  store i64 %r993, ptr %t994
  store i64 32, ptr %t995
  %r996 = load i64, ptr %t995
  %r997 = call i64 @rt_err(i64 %r996)
  store i64 %r997, ptr %t998
  store i64 111, ptr %t999
  %r1000 = load i64, ptr %t999
  %r1001 = call i64 @rt_err(i64 %r1000)
  store i64 %r1001, ptr %t1002
  store i64 117, ptr %t1003
  %r1004 = load i64, ptr %t1003
  %r1005 = call i64 @rt_err(i64 %r1004)
  store i64 %r1005, ptr %t1006
  store i64 116, ptr %t1007
  %r1008 = load i64, ptr %t1007
  %r1009 = call i64 @rt_err(i64 %r1008)
  store i64 %r1009, ptr %t1010
  store i64 32, ptr %t1011
  %r1012 = load i64, ptr %t1011
  %r1013 = call i64 @rt_err(i64 %r1012)
  store i64 %r1013, ptr %t1014
  store i64 111, ptr %t1015
  %r1016 = load i64, ptr %t1015
  %r1017 = call i64 @rt_err(i64 %r1016)
  store i64 %r1017, ptr %t1018
  store i64 102, ptr %t1019
  %r1020 = load i64, ptr %t1019
  %r1021 = call i64 @rt_err(i64 %r1020)
  store i64 %r1021, ptr %t1022
  store i64 32, ptr %t1023
  %r1024 = load i64, ptr %t1023
  %r1025 = call i64 @rt_err(i64 %r1024)
  store i64 %r1025, ptr %t1026
  store i64 114, ptr %t1027
  %r1028 = load i64, ptr %t1027
  %r1029 = call i64 @rt_err(i64 %r1028)
  store i64 %r1029, ptr %t1030
  store i64 97, ptr %t1031
  %r1032 = load i64, ptr %t1031
  %r1033 = call i64 @rt_err(i64 %r1032)
  store i64 %r1033, ptr %t1034
  store i64 110, ptr %t1035
  %r1036 = load i64, ptr %t1035
  %r1037 = call i64 @rt_err(i64 %r1036)
  store i64 %r1037, ptr %t1038
  store i64 103, ptr %t1039
  %r1040 = load i64, ptr %t1039
  %r1041 = call i64 @rt_err(i64 %r1040)
  store i64 %r1041, ptr %t1042
  store i64 101, ptr %t1043
  %r1044 = load i64, ptr %t1043
  %r1045 = call i64 @rt_err(i64 %r1044)
  store i64 %r1045, ptr %t1046
  ret i64 0
}
define i64 @rt_m_pop() {
entry:
  %t1047 = alloca i64
  %t1050 = alloca i64
  %t1051 = alloca i64
  %t1054 = alloca i64
  %t1055 = alloca i64
  %t1058 = alloca i64
  %t1059 = alloca i64
  %t1062 = alloca i64
  %t1063 = alloca i64
  %t1066 = alloca i64
  %t1067 = alloca i64
  %t1070 = alloca i64
  %t1071 = alloca i64
  %t1074 = alloca i64
  %t1075 = alloca i64
  %t1078 = alloca i64
  %t1079 = alloca i64
  %t1082 = alloca i64
  %t1083 = alloca i64
  %t1086 = alloca i64
  %t1087 = alloca i64
  %t1090 = alloca i64
  %t1091 = alloca i64
  %t1094 = alloca i64
  %t1095 = alloca i64
  %t1098 = alloca i64
  %t1099 = alloca i64
  %t1102 = alloca i64
  %t1103 = alloca i64
  %t1106 = alloca i64
  %t1107 = alloca i64
  %t1110 = alloca i64
  %t1111 = alloca i64
  %t1114 = alloca i64
  %t1115 = alloca i64
  %t1118 = alloca i64
  %t1119 = alloca i64
  %t1122 = alloca i64
  %t1123 = alloca i64
  %t1126 = alloca i64
  %t1127 = alloca i64
  %t1130 = alloca i64
  store i64 112, ptr %t1047
  %r1048 = load i64, ptr %t1047
  %r1049 = call i64 @rt_err(i64 %r1048)
  store i64 %r1049, ptr %t1050
  store i64 111, ptr %t1051
  %r1052 = load i64, ptr %t1051
  %r1053 = call i64 @rt_err(i64 %r1052)
  store i64 %r1053, ptr %t1054
  store i64 112, ptr %t1055
  %r1056 = load i64, ptr %t1055
  %r1057 = call i64 @rt_err(i64 %r1056)
  store i64 %r1057, ptr %t1058
  store i64 32, ptr %t1059
  %r1060 = load i64, ptr %t1059
  %r1061 = call i64 @rt_err(i64 %r1060)
  store i64 %r1061, ptr %t1062
  store i64 102, ptr %t1063
  %r1064 = load i64, ptr %t1063
  %r1065 = call i64 @rt_err(i64 %r1064)
  store i64 %r1065, ptr %t1066
  store i64 114, ptr %t1067
  %r1068 = load i64, ptr %t1067
  %r1069 = call i64 @rt_err(i64 %r1068)
  store i64 %r1069, ptr %t1070
  store i64 111, ptr %t1071
  %r1072 = load i64, ptr %t1071
  %r1073 = call i64 @rt_err(i64 %r1072)
  store i64 %r1073, ptr %t1074
  store i64 109, ptr %t1075
  %r1076 = load i64, ptr %t1075
  %r1077 = call i64 @rt_err(i64 %r1076)
  store i64 %r1077, ptr %t1078
  store i64 32, ptr %t1079
  %r1080 = load i64, ptr %t1079
  %r1081 = call i64 @rt_err(i64 %r1080)
  store i64 %r1081, ptr %t1082
  store i64 101, ptr %t1083
  %r1084 = load i64, ptr %t1083
  %r1085 = call i64 @rt_err(i64 %r1084)
  store i64 %r1085, ptr %t1086
  store i64 109, ptr %t1087
  %r1088 = load i64, ptr %t1087
  %r1089 = call i64 @rt_err(i64 %r1088)
  store i64 %r1089, ptr %t1090
  store i64 112, ptr %t1091
  %r1092 = load i64, ptr %t1091
  %r1093 = call i64 @rt_err(i64 %r1092)
  store i64 %r1093, ptr %t1094
  store i64 116, ptr %t1095
  %r1096 = load i64, ptr %t1095
  %r1097 = call i64 @rt_err(i64 %r1096)
  store i64 %r1097, ptr %t1098
  store i64 121, ptr %t1099
  %r1100 = load i64, ptr %t1099
  %r1101 = call i64 @rt_err(i64 %r1100)
  store i64 %r1101, ptr %t1102
  store i64 32, ptr %t1103
  %r1104 = load i64, ptr %t1103
  %r1105 = call i64 @rt_err(i64 %r1104)
  store i64 %r1105, ptr %t1106
  store i64 118, ptr %t1107
  %r1108 = load i64, ptr %t1107
  %r1109 = call i64 @rt_err(i64 %r1108)
  store i64 %r1109, ptr %t1110
  store i64 101, ptr %t1111
  %r1112 = load i64, ptr %t1111
  %r1113 = call i64 @rt_err(i64 %r1112)
  store i64 %r1113, ptr %t1114
  store i64 99, ptr %t1115
  %r1116 = load i64, ptr %t1115
  %r1117 = call i64 @rt_err(i64 %r1116)
  store i64 %r1117, ptr %t1118
  store i64 116, ptr %t1119
  %r1120 = load i64, ptr %t1119
  %r1121 = call i64 @rt_err(i64 %r1120)
  store i64 %r1121, ptr %t1122
  store i64 111, ptr %t1123
  %r1124 = load i64, ptr %t1123
  %r1125 = call i64 @rt_err(i64 %r1124)
  store i64 %r1125, ptr %t1126
  store i64 114, ptr %t1127
  %r1128 = load i64, ptr %t1127
  %r1129 = call i64 @rt_err(i64 %r1128)
  store i64 %r1129, ptr %t1130
  ret i64 0
}
define i64 @rt_m_slice() {
entry:
  %t1131 = alloca i64
  %t1134 = alloca i64
  %t1135 = alloca i64
  %t1138 = alloca i64
  %t1139 = alloca i64
  %t1142 = alloca i64
  %t1143 = alloca i64
  %t1146 = alloca i64
  %t1147 = alloca i64
  %t1150 = alloca i64
  %t1151 = alloca i64
  %t1154 = alloca i64
  %t1155 = alloca i64
  %t1158 = alloca i64
  %t1159 = alloca i64
  %t1162 = alloca i64
  %t1163 = alloca i64
  %t1166 = alloca i64
  %t1167 = alloca i64
  %t1170 = alloca i64
  %t1171 = alloca i64
  %t1174 = alloca i64
  %t1175 = alloca i64
  %t1178 = alloca i64
  %t1179 = alloca i64
  %t1182 = alloca i64
  %t1183 = alloca i64
  %t1186 = alloca i64
  %t1187 = alloca i64
  %t1190 = alloca i64
  %t1191 = alloca i64
  %t1194 = alloca i64
  %t1195 = alloca i64
  %t1198 = alloca i64
  %t1199 = alloca i64
  %t1202 = alloca i64
  %t1203 = alloca i64
  %t1206 = alloca i64
  store i64 115, ptr %t1131
  %r1132 = load i64, ptr %t1131
  %r1133 = call i64 @rt_err(i64 %r1132)
  store i64 %r1133, ptr %t1134
  store i64 108, ptr %t1135
  %r1136 = load i64, ptr %t1135
  %r1137 = call i64 @rt_err(i64 %r1136)
  store i64 %r1137, ptr %t1138
  store i64 105, ptr %t1139
  %r1140 = load i64, ptr %t1139
  %r1141 = call i64 @rt_err(i64 %r1140)
  store i64 %r1141, ptr %t1142
  store i64 99, ptr %t1143
  %r1144 = load i64, ptr %t1143
  %r1145 = call i64 @rt_err(i64 %r1144)
  store i64 %r1145, ptr %t1146
  store i64 101, ptr %t1147
  %r1148 = load i64, ptr %t1147
  %r1149 = call i64 @rt_err(i64 %r1148)
  store i64 %r1149, ptr %t1150
  store i64 32, ptr %t1151
  %r1152 = load i64, ptr %t1151
  %r1153 = call i64 @rt_err(i64 %r1152)
  store i64 %r1153, ptr %t1154
  store i64 111, ptr %t1155
  %r1156 = load i64, ptr %t1155
  %r1157 = call i64 @rt_err(i64 %r1156)
  store i64 %r1157, ptr %t1158
  store i64 117, ptr %t1159
  %r1160 = load i64, ptr %t1159
  %r1161 = call i64 @rt_err(i64 %r1160)
  store i64 %r1161, ptr %t1162
  store i64 116, ptr %t1163
  %r1164 = load i64, ptr %t1163
  %r1165 = call i64 @rt_err(i64 %r1164)
  store i64 %r1165, ptr %t1166
  store i64 32, ptr %t1167
  %r1168 = load i64, ptr %t1167
  %r1169 = call i64 @rt_err(i64 %r1168)
  store i64 %r1169, ptr %t1170
  store i64 111, ptr %t1171
  %r1172 = load i64, ptr %t1171
  %r1173 = call i64 @rt_err(i64 %r1172)
  store i64 %r1173, ptr %t1174
  store i64 102, ptr %t1175
  %r1176 = load i64, ptr %t1175
  %r1177 = call i64 @rt_err(i64 %r1176)
  store i64 %r1177, ptr %t1178
  store i64 32, ptr %t1179
  %r1180 = load i64, ptr %t1179
  %r1181 = call i64 @rt_err(i64 %r1180)
  store i64 %r1181, ptr %t1182
  store i64 98, ptr %t1183
  %r1184 = load i64, ptr %t1183
  %r1185 = call i64 @rt_err(i64 %r1184)
  store i64 %r1185, ptr %t1186
  store i64 111, ptr %t1187
  %r1188 = load i64, ptr %t1187
  %r1189 = call i64 @rt_err(i64 %r1188)
  store i64 %r1189, ptr %t1190
  store i64 117, ptr %t1191
  %r1192 = load i64, ptr %t1191
  %r1193 = call i64 @rt_err(i64 %r1192)
  store i64 %r1193, ptr %t1194
  store i64 110, ptr %t1195
  %r1196 = load i64, ptr %t1195
  %r1197 = call i64 @rt_err(i64 %r1196)
  store i64 %r1197, ptr %t1198
  store i64 100, ptr %t1199
  %r1200 = load i64, ptr %t1199
  %r1201 = call i64 @rt_err(i64 %r1200)
  store i64 %r1201, ptr %t1202
  store i64 115, ptr %t1203
  %r1204 = load i64, ptr %t1203
  %r1205 = call i64 @rt_err(i64 %r1204)
  store i64 %r1205, ptr %t1206
  ret i64 0
}
define i64 @rt_m_prefix() {
entry:
  %t1207 = alloca i64
  %t1210 = alloca i64
  %t1211 = alloca i64
  %t1216 = alloca i64
  %t1223 = alloca i64
  %t1225 = alloca i64
  %t1228 = alloca i64
  %t1219 = alloca i64
  %t1230 = alloca i64
  store i64 15, ptr %t1207
  %r1208 = load i64, ptr %t1207
  %r1209 = call i64 @rt_st(i64 %r1208)
  store i64 %r1209, ptr %t1210
  store i64 0, ptr %t1211
  %r1212 = load i64, ptr %t1210
  %r1213 = load i64, ptr %t1211
  %r1214 = icmp eq i64 %r1212, %r1213
  %r1215 = zext i1 %r1214 to i64
  store i64 %r1215, ptr %t1216
  %r1217 = load i64, ptr %t1216
  %r1218 = icmp ne i64 %r1217, 0
  store i64 zeroinitializer, ptr %t1219
  br i1 %r1218, label %L1220, label %L1222
L1220:
  store i64 15, ptr %t1223
  %r1224 = load i64, ptr %t1223
  store i64 1, ptr %t1225
  %r1226 = load i64, ptr %t1225
  %r1227 = call i64 @rt_set_st(i64 %r1224,i64 %r1226)
  store i64 %r1227, ptr %t1228
  call void @tr_panic_enter()
  store i64 0, ptr %t1219
  br label %L1222
L1222:
  %r1229 = call i64 @rt_m_prefix_text()
  store i64 %r1229, ptr %t1230
  ret i64 0
}
define i64 @rt_m_prefix_text() {
entry:
  %t1231 = alloca i64
  %t1234 = alloca i64
  %t1235 = alloca i64
  %t1238 = alloca i64
  %t1239 = alloca i64
  %t1242 = alloca i64
  %t1243 = alloca i64
  %t1246 = alloca i64
  %t1247 = alloca i64
  %t1250 = alloca i64
  %t1251 = alloca i64
  %t1254 = alloca i64
  %t1255 = alloca i64
  %t1258 = alloca i64
  %t1259 = alloca i64
  %t1262 = alloca i64
  %t1263 = alloca i64
  %t1266 = alloca i64
  %t1267 = alloca i64
  %t1270 = alloca i64
  %t1271 = alloca i64
  %t1274 = alloca i64
  %t1275 = alloca i64
  %t1278 = alloca i64
  %t1279 = alloca i64
  %t1282 = alloca i64
  %t1283 = alloca i64
  %t1286 = alloca i64
  store i64 116, ptr %t1231
  %r1232 = load i64, ptr %t1231
  %r1233 = call i64 @rt_err(i64 %r1232)
  store i64 %r1233, ptr %t1234
  store i64 114, ptr %t1235
  %r1236 = load i64, ptr %t1235
  %r1237 = call i64 @rt_err(i64 %r1236)
  store i64 %r1237, ptr %t1238
  store i64 97, ptr %t1239
  %r1240 = load i64, ptr %t1239
  %r1241 = call i64 @rt_err(i64 %r1240)
  store i64 %r1241, ptr %t1242
  store i64 105, ptr %t1243
  %r1244 = load i64, ptr %t1243
  %r1245 = call i64 @rt_err(i64 %r1244)
  store i64 %r1245, ptr %t1246
  store i64 110, ptr %t1247
  %r1248 = load i64, ptr %t1247
  %r1249 = call i64 @rt_err(i64 %r1248)
  store i64 %r1249, ptr %t1250
  store i64 58, ptr %t1251
  %r1252 = load i64, ptr %t1251
  %r1253 = call i64 @rt_err(i64 %r1252)
  store i64 %r1253, ptr %t1254
  store i64 32, ptr %t1255
  %r1256 = load i64, ptr %t1255
  %r1257 = call i64 @rt_err(i64 %r1256)
  store i64 %r1257, ptr %t1258
  store i64 112, ptr %t1259
  %r1260 = load i64, ptr %t1259
  %r1261 = call i64 @rt_err(i64 %r1260)
  store i64 %r1261, ptr %t1262
  store i64 97, ptr %t1263
  %r1264 = load i64, ptr %t1263
  %r1265 = call i64 @rt_err(i64 %r1264)
  store i64 %r1265, ptr %t1266
  store i64 110, ptr %t1267
  %r1268 = load i64, ptr %t1267
  %r1269 = call i64 @rt_err(i64 %r1268)
  store i64 %r1269, ptr %t1270
  store i64 105, ptr %t1271
  %r1272 = load i64, ptr %t1271
  %r1273 = call i64 @rt_err(i64 %r1272)
  store i64 %r1273, ptr %t1274
  store i64 99, ptr %t1275
  %r1276 = load i64, ptr %t1275
  %r1277 = call i64 @rt_err(i64 %r1276)
  store i64 %r1277, ptr %t1278
  store i64 58, ptr %t1279
  %r1280 = load i64, ptr %t1279
  %r1281 = call i64 @rt_err(i64 %r1280)
  store i64 %r1281, ptr %t1282
  store i64 32, ptr %t1283
  %r1284 = load i64, ptr %t1283
  %r1285 = call i64 @rt_err(i64 %r1284)
  store i64 %r1285, ptr %t1286
  ret i64 0
}
define i64 @rt_m_stats_a() {
entry:
  %t1287 = alloca i64
  %t1290 = alloca i64
  %t1291 = alloca i64
  %t1294 = alloca i64
  %t1295 = alloca i64
  %t1298 = alloca i64
  %t1299 = alloca i64
  %t1302 = alloca i64
  %t1303 = alloca i64
  %t1306 = alloca i64
  %t1307 = alloca i64
  %t1310 = alloca i64
  %t1311 = alloca i64
  %t1314 = alloca i64
  %t1315 = alloca i64
  %t1318 = alloca i64
  %t1319 = alloca i64
  %t1322 = alloca i64
  %t1323 = alloca i64
  %t1326 = alloca i64
  %t1327 = alloca i64
  %t1330 = alloca i64
  %t1331 = alloca i64
  %t1334 = alloca i64
  %t1335 = alloca i64
  %t1338 = alloca i64
  %t1339 = alloca i64
  %t1342 = alloca i64
  %t1343 = alloca i64
  %t1346 = alloca i64
  %t1347 = alloca i64
  %t1350 = alloca i64
  %t1351 = alloca i64
  %t1354 = alloca i64
  %t1355 = alloca i64
  %t1358 = alloca i64
  %t1359 = alloca i64
  %t1362 = alloca i64
  %t1363 = alloca i64
  %t1366 = alloca i64
  %t1367 = alloca i64
  %t1370 = alloca i64
  %t1371 = alloca i64
  %t1374 = alloca i64
  %t1375 = alloca i64
  %t1378 = alloca i64
  %t1379 = alloca i64
  %t1382 = alloca i64
  %t1383 = alloca i64
  %t1386 = alloca i64
  %t1387 = alloca i64
  %t1390 = alloca i64
  store i64 116, ptr %t1287
  %r1288 = load i64, ptr %t1287
  %r1289 = call i64 @rt_err(i64 %r1288)
  store i64 %r1289, ptr %t1290
  store i64 114, ptr %t1291
  %r1292 = load i64, ptr %t1291
  %r1293 = call i64 @rt_err(i64 %r1292)
  store i64 %r1293, ptr %t1294
  store i64 97, ptr %t1295
  %r1296 = load i64, ptr %t1295
  %r1297 = call i64 @rt_err(i64 %r1296)
  store i64 %r1297, ptr %t1298
  store i64 105, ptr %t1299
  %r1300 = load i64, ptr %t1299
  %r1301 = call i64 @rt_err(i64 %r1300)
  store i64 %r1301, ptr %t1302
  store i64 110, ptr %t1303
  %r1304 = load i64, ptr %t1303
  %r1305 = call i64 @rt_err(i64 %r1304)
  store i64 %r1305, ptr %t1306
  store i64 45, ptr %t1307
  %r1308 = load i64, ptr %t1307
  %r1309 = call i64 @rt_err(i64 %r1308)
  store i64 %r1309, ptr %t1310
  store i64 115, ptr %t1311
  %r1312 = load i64, ptr %t1311
  %r1313 = call i64 @rt_err(i64 %r1312)
  store i64 %r1313, ptr %t1314
  store i64 116, ptr %t1315
  %r1316 = load i64, ptr %t1315
  %r1317 = call i64 @rt_err(i64 %r1316)
  store i64 %r1317, ptr %t1318
  store i64 97, ptr %t1319
  %r1320 = load i64, ptr %t1319
  %r1321 = call i64 @rt_err(i64 %r1320)
  store i64 %r1321, ptr %t1322
  store i64 116, ptr %t1323
  %r1324 = load i64, ptr %t1323
  %r1325 = call i64 @rt_err(i64 %r1324)
  store i64 %r1325, ptr %t1326
  store i64 115, ptr %t1327
  %r1328 = load i64, ptr %t1327
  %r1329 = call i64 @rt_err(i64 %r1328)
  store i64 %r1329, ptr %t1330
  store i64 58, ptr %t1331
  %r1332 = load i64, ptr %t1331
  %r1333 = call i64 @rt_err(i64 %r1332)
  store i64 %r1333, ptr %t1334
  store i64 32, ptr %t1335
  %r1336 = load i64, ptr %t1335
  %r1337 = call i64 @rt_err(i64 %r1336)
  store i64 %r1337, ptr %t1338
  store i64 108, ptr %t1339
  %r1340 = load i64, ptr %t1339
  %r1341 = call i64 @rt_err(i64 %r1340)
  store i64 %r1341, ptr %t1342
  store i64 105, ptr %t1343
  %r1344 = load i64, ptr %t1343
  %r1345 = call i64 @rt_err(i64 %r1344)
  store i64 %r1345, ptr %t1346
  store i64 118, ptr %t1347
  %r1348 = load i64, ptr %t1347
  %r1349 = call i64 @rt_err(i64 %r1348)
  store i64 %r1349, ptr %t1350
  store i64 101, ptr %t1351
  %r1352 = load i64, ptr %t1351
  %r1353 = call i64 @rt_err(i64 %r1352)
  store i64 %r1353, ptr %t1354
  store i64 32, ptr %t1355
  %r1356 = load i64, ptr %t1355
  %r1357 = call i64 @rt_err(i64 %r1356)
  store i64 %r1357, ptr %t1358
  store i64 115, ptr %t1359
  %r1360 = load i64, ptr %t1359
  %r1361 = call i64 @rt_err(i64 %r1360)
  store i64 %r1361, ptr %t1362
  store i64 116, ptr %t1363
  %r1364 = load i64, ptr %t1363
  %r1365 = call i64 @rt_err(i64 %r1364)
  store i64 %r1365, ptr %t1366
  store i64 114, ptr %t1367
  %r1368 = load i64, ptr %t1367
  %r1369 = call i64 @rt_err(i64 %r1368)
  store i64 %r1369, ptr %t1370
  store i64 105, ptr %t1371
  %r1372 = load i64, ptr %t1371
  %r1373 = call i64 @rt_err(i64 %r1372)
  store i64 %r1373, ptr %t1374
  store i64 110, ptr %t1375
  %r1376 = load i64, ptr %t1375
  %r1377 = call i64 @rt_err(i64 %r1376)
  store i64 %r1377, ptr %t1378
  store i64 103, ptr %t1379
  %r1380 = load i64, ptr %t1379
  %r1381 = call i64 @rt_err(i64 %r1380)
  store i64 %r1381, ptr %t1382
  store i64 115, ptr %t1383
  %r1384 = load i64, ptr %t1383
  %r1385 = call i64 @rt_err(i64 %r1384)
  store i64 %r1385, ptr %t1386
  store i64 61, ptr %t1387
  %r1388 = load i64, ptr %t1387
  %r1389 = call i64 @rt_err(i64 %r1388)
  store i64 %r1389, ptr %t1390
  ret i64 0
}
define i64 @rt_m_stats_b() {
entry:
  %t1391 = alloca i64
  %t1394 = alloca i64
  %t1395 = alloca i64
  %t1398 = alloca i64
  %t1399 = alloca i64
  %t1402 = alloca i64
  %t1403 = alloca i64
  %t1406 = alloca i64
  %t1407 = alloca i64
  %t1410 = alloca i64
  %t1411 = alloca i64
  %t1414 = alloca i64
  store i64 32, ptr %t1391
  %r1392 = load i64, ptr %t1391
  %r1393 = call i64 @rt_err(i64 %r1392)
  store i64 %r1393, ptr %t1394
  store i64 118, ptr %t1395
  %r1396 = load i64, ptr %t1395
  %r1397 = call i64 @rt_err(i64 %r1396)
  store i64 %r1397, ptr %t1398
  store i64 101, ptr %t1399
  %r1400 = load i64, ptr %t1399
  %r1401 = call i64 @rt_err(i64 %r1400)
  store i64 %r1401, ptr %t1402
  store i64 99, ptr %t1403
  %r1404 = load i64, ptr %t1403
  %r1405 = call i64 @rt_err(i64 %r1404)
  store i64 %r1405, ptr %t1406
  store i64 115, ptr %t1407
  %r1408 = load i64, ptr %t1407
  %r1409 = call i64 @rt_err(i64 %r1408)
  store i64 %r1409, ptr %t1410
  store i64 61, ptr %t1411
  %r1412 = load i64, ptr %t1411
  %r1413 = call i64 @rt_err(i64 %r1412)
  store i64 %r1413, ptr %t1414
  ret i64 0
}
define i64 @rt_m_stats_c() {
entry:
  %t1415 = alloca i64
  %t1418 = alloca i64
  %t1419 = alloca i64
  %t1422 = alloca i64
  %t1423 = alloca i64
  %t1426 = alloca i64
  %t1427 = alloca i64
  %t1430 = alloca i64
  %t1431 = alloca i64
  %t1434 = alloca i64
  %t1435 = alloca i64
  %t1438 = alloca i64
  %t1439 = alloca i64
  %t1442 = alloca i64
  store i64 32, ptr %t1415
  %r1416 = load i64, ptr %t1415
  %r1417 = call i64 @rt_err(i64 %r1416)
  store i64 %r1417, ptr %t1418
  store i64 98, ptr %t1419
  %r1420 = load i64, ptr %t1419
  %r1421 = call i64 @rt_err(i64 %r1420)
  store i64 %r1421, ptr %t1422
  store i64 111, ptr %t1423
  %r1424 = load i64, ptr %t1423
  %r1425 = call i64 @rt_err(i64 %r1424)
  store i64 %r1425, ptr %t1426
  store i64 120, ptr %t1427
  %r1428 = load i64, ptr %t1427
  %r1429 = call i64 @rt_err(i64 %r1428)
  store i64 %r1429, ptr %t1430
  store i64 101, ptr %t1431
  %r1432 = load i64, ptr %t1431
  %r1433 = call i64 @rt_err(i64 %r1432)
  store i64 %r1433, ptr %t1434
  store i64 115, ptr %t1435
  %r1436 = load i64, ptr %t1435
  %r1437 = call i64 @rt_err(i64 %r1436)
  store i64 %r1437, ptr %t1438
  store i64 61, ptr %t1439
  %r1440 = load i64, ptr %t1439
  %r1441 = call i64 @rt_err(i64 %r1440)
  store i64 %r1441, ptr %t1442
  ret i64 0
}
define i64 @rt_m_stats_d() {
entry:
  %t1443 = alloca i64
  %t1446 = alloca i64
  %t1447 = alloca i64
  %t1450 = alloca i64
  %t1451 = alloca i64
  %t1454 = alloca i64
  %t1455 = alloca i64
  %t1458 = alloca i64
  %t1459 = alloca i64
  %t1462 = alloca i64
  %t1463 = alloca i64
  %t1466 = alloca i64
  %t1467 = alloca i64
  %t1470 = alloca i64
  %t1471 = alloca i64
  %t1474 = alloca i64
  %t1475 = alloca i64
  %t1478 = alloca i64
  %t1479 = alloca i64
  %t1482 = alloca i64
  %t1483 = alloca i64
  %t1486 = alloca i64
  %t1487 = alloca i64
  %t1490 = alloca i64
  %t1491 = alloca i64
  %t1494 = alloca i64
  %t1495 = alloca i64
  %t1498 = alloca i64
  store i64 32, ptr %t1443
  %r1444 = load i64, ptr %t1443
  %r1445 = call i64 @rt_err(i64 %r1444)
  store i64 %r1445, ptr %t1446
  store i64 104, ptr %t1447
  %r1448 = load i64, ptr %t1447
  %r1449 = call i64 @rt_err(i64 %r1448)
  store i64 %r1449, ptr %t1450
  store i64 105, ptr %t1451
  %r1452 = load i64, ptr %t1451
  %r1453 = call i64 @rt_err(i64 %r1452)
  store i64 %r1453, ptr %t1454
  store i64 103, ptr %t1455
  %r1456 = load i64, ptr %t1455
  %r1457 = call i64 @rt_err(i64 %r1456)
  store i64 %r1457, ptr %t1458
  store i64 104, ptr %t1459
  %r1460 = load i64, ptr %t1459
  %r1461 = call i64 @rt_err(i64 %r1460)
  store i64 %r1461, ptr %t1462
  store i64 32, ptr %t1463
  %r1464 = load i64, ptr %t1463
  %r1465 = call i64 @rt_err(i64 %r1464)
  store i64 %r1465, ptr %t1466
  store i64 115, ptr %t1467
  %r1468 = load i64, ptr %t1467
  %r1469 = call i64 @rt_err(i64 %r1468)
  store i64 %r1469, ptr %t1470
  store i64 116, ptr %t1471
  %r1472 = load i64, ptr %t1471
  %r1473 = call i64 @rt_err(i64 %r1472)
  store i64 %r1473, ptr %t1474
  store i64 114, ptr %t1475
  %r1476 = load i64, ptr %t1475
  %r1477 = call i64 @rt_err(i64 %r1476)
  store i64 %r1477, ptr %t1478
  store i64 105, ptr %t1479
  %r1480 = load i64, ptr %t1479
  %r1481 = call i64 @rt_err(i64 %r1480)
  store i64 %r1481, ptr %t1482
  store i64 110, ptr %t1483
  %r1484 = load i64, ptr %t1483
  %r1485 = call i64 @rt_err(i64 %r1484)
  store i64 %r1485, ptr %t1486
  store i64 103, ptr %t1487
  %r1488 = load i64, ptr %t1487
  %r1489 = call i64 @rt_err(i64 %r1488)
  store i64 %r1489, ptr %t1490
  store i64 115, ptr %t1491
  %r1492 = load i64, ptr %t1491
  %r1493 = call i64 @rt_err(i64 %r1492)
  store i64 %r1493, ptr %t1494
  store i64 61, ptr %t1495
  %r1496 = load i64, ptr %t1495
  %r1497 = call i64 @rt_err(i64 %r1496)
  store i64 %r1497, ptr %t1498
  ret i64 0
}
define i64 @rt_err_cstr(i64 %a68) {
entry:
  %t1499 = alloca i64
  %t1501 = alloca i64
  %t1503 = alloca i64
  %t1507 = alloca i64
  %t1510 = alloca i64
  %t1512 = alloca i64
  %t1514 = alloca i64
  %t1515 = alloca i64
  %t1520 = alloca i64
  %t1523 = alloca i64
  %t1529 = alloca i64
  %t1532 = alloca i64
  %t1533 = alloca i64
  %t1537 = alloca i64
  store i64 %a68, ptr %t1499
  %r1500 = load i64, ptr %t1499
  store i64 %r1500, ptr %t1501
  %r1502 = load i64, ptr %t1501
  store i64 %r1502, ptr %t1503
  br label %L1504
L1504:
  %r1506 = load i64, ptr %t1503
  store i64 %r1506, ptr %t1507
  %r1508 = load i64, ptr %t1507
  %r1509 = call i64 @rt_peek8(i64 %r1508)
  store i64 %r1509, ptr %t1510
  %r1511 = load i64, ptr %t1510
  store i64 %r1511, ptr %t1512
  %r1513 = load i64, ptr %t1512
  store i64 %r1513, ptr %t1514
  store i64 0, ptr %t1515
  %r1516 = load i64, ptr %t1514
  %r1517 = load i64, ptr %t1515
  %r1518 = icmp eq i64 %r1516, %r1517
  %r1519 = zext i1 %r1518 to i64
  store i64 %r1519, ptr %t1520
  %r1521 = load i64, ptr %t1520
  %r1522 = icmp ne i64 %r1521, 0
  store i64 zeroinitializer, ptr %t1523
  br i1 %r1522, label %L1524, label %L1526
L1524:
  br label %L1505
L1527:
  store i64 0, ptr %t1523
  br label %L1526
L1526:
  %r1528 = load i64, ptr %t1512
  store i64 %r1528, ptr %t1529
  %r1530 = load i64, ptr %t1529
  %r1531 = call i64 @rt_err(i64 %r1530)
  store i64 %r1531, ptr %t1532
  store i64 1, ptr %t1533
  %r1534 = load i64, ptr %t1503
  %r1535 = load i64, ptr %t1533
  %r1536 = call i64 @rt_wadd(i64 %r1534, i64 %r1535, i64 7)
  store i64 %r1536, ptr %t1537
  %r1538 = load i64, ptr %t1537
  store i64 %r1538, ptr %t1503
  br label %L1504
L1505:
  ret i64 0
}
define i64 @rt_err_int(i64 %a69) {
entry:
  %t1539 = alloca i64
  %t1541 = alloca i64
  %t1542 = alloca i64
  %t1547 = alloca i64
  %t1554 = alloca i64
  %t1557 = alloca i64
  %t1559 = alloca i64
  %t1560 = alloca i64
  %t1565 = alloca i64
  %t1573 = alloca i64
  %t1574 = alloca i64
  %t1578 = alloca i64
  %t1581 = alloca i64
  %t1568 = alloca i64
  %t1582 = alloca i64
  %t1584 = alloca i64
  %t1585 = alloca i64
  %t1589 = alloca i64
  %t1593 = alloca i64
  %t1596 = alloca i64
  %t1550 = alloca i64
  %t1599 = alloca i64
  %t1600 = alloca i64
  %t1605 = alloca i64
  %t1613 = alloca i64
  %t1614 = alloca i64
  %t1618 = alloca i64
  %t1621 = alloca i64
  %t1608 = alloca i64
  %t1622 = alloca i64
  %t1624 = alloca i64
  %t1625 = alloca i64
  %t1629 = alloca i64
  %t1633 = alloca i64
  %t1636 = alloca i64
  store i64 %a69, ptr %t1539
  %r1540 = load i64, ptr %t1539
  store i64 %r1540, ptr %t1541
  store i64 0, ptr %t1542
  %r1543 = load i64, ptr %t1541
  %r1544 = load i64, ptr %t1542
  %r1545 = icmp slt i64 %r1543, %r1544
  %r1546 = zext i1 %r1545 to i64
  store i64 %r1546, ptr %t1547
  %r1548 = load i64, ptr %t1547
  %r1549 = icmp ne i64 %r1548, 0
  store i64 zeroinitializer, ptr %t1550
  br i1 %r1549, label %L1551, label %L1553
L1551:
  store i64 45, ptr %t1554
  %r1555 = load i64, ptr %t1554
  %r1556 = call i64 @rt_err(i64 %r1555)
  store i64 %r1556, ptr %t1557
  %r1558 = load i64, ptr %t1539
  store i64 %r1558, ptr %t1559
  store i64 -10, ptr %t1560
  %r1561 = load i64, ptr %t1559
  %r1562 = load i64, ptr %t1560
  %r1563 = icmp sle i64 %r1561, %r1562
  %r1564 = zext i1 %r1563 to i64
  store i64 %r1564, ptr %t1565
  %r1566 = load i64, ptr %t1565
  %r1567 = icmp ne i64 %r1566, 0
  store i64 zeroinitializer, ptr %t1568
  br i1 %r1567, label %L1569, label %L1571
L1569:
  %r1572 = load i64, ptr %t1539
  store i64 %r1572, ptr %t1573
  store i64 10, ptr %t1574
  %r1575 = load i64, ptr %t1573
  %r1576 = load i64, ptr %t1574
  %r1577 = call i64 @rt_wquotient(i64 %r1575, i64 %r1576, i64 7)
  store i64 %r1577, ptr %t1578
  %r1579 = load i64, ptr %t1578
  %r1580 = call i64 @rt_err_digits_neg(i64 %r1579)
  store i64 %r1580, ptr %t1581
  store i64 0, ptr %t1568
  br label %L1571
L1571:
  store i64 48, ptr %t1582
  %r1583 = load i64, ptr %t1539
  store i64 %r1583, ptr %t1584
  store i64 10, ptr %t1585
  %r1586 = load i64, ptr %t1584
  %r1587 = load i64, ptr %t1585
  %r1588 = call i64 @rt_wremainder(i64 %r1586, i64 %r1587, i64 7)
  store i64 %r1588, ptr %t1589
  %r1590 = load i64, ptr %t1582
  %r1591 = load i64, ptr %t1589
  %r1592 = call i64 @rt_wsub(i64 %r1590, i64 %r1591, i64 7)
  store i64 %r1592, ptr %t1593
  %r1594 = load i64, ptr %t1593
  %r1595 = call i64 @rt_err(i64 %r1594)
  store i64 %r1595, ptr %t1596
  ret i64 0
L1597:
  store i64 0, ptr %t1550
  br label %L1553
L1553:
  %r1598 = load i64, ptr %t1539
  store i64 %r1598, ptr %t1599
  store i64 10, ptr %t1600
  %r1601 = load i64, ptr %t1599
  %r1602 = load i64, ptr %t1600
  %r1603 = icmp sge i64 %r1601, %r1602
  %r1604 = zext i1 %r1603 to i64
  store i64 %r1604, ptr %t1605
  %r1606 = load i64, ptr %t1605
  %r1607 = icmp ne i64 %r1606, 0
  store i64 zeroinitializer, ptr %t1608
  br i1 %r1607, label %L1609, label %L1611
L1609:
  %r1612 = load i64, ptr %t1539
  store i64 %r1612, ptr %t1613
  store i64 10, ptr %t1614
  %r1615 = load i64, ptr %t1613
  %r1616 = load i64, ptr %t1614
  %r1617 = call i64 @rt_wquotient(i64 %r1615, i64 %r1616, i64 7)
  store i64 %r1617, ptr %t1618
  %r1619 = load i64, ptr %t1618
  %r1620 = call i64 @rt_err_int(i64 %r1619)
  store i64 %r1620, ptr %t1621
  store i64 0, ptr %t1608
  br label %L1611
L1611:
  store i64 48, ptr %t1622
  %r1623 = load i64, ptr %t1539
  store i64 %r1623, ptr %t1624
  store i64 10, ptr %t1625
  %r1626 = load i64, ptr %t1624
  %r1627 = load i64, ptr %t1625
  %r1628 = call i64 @rt_wremainder(i64 %r1626, i64 %r1627, i64 7)
  store i64 %r1628, ptr %t1629
  %r1630 = load i64, ptr %t1622
  %r1631 = load i64, ptr %t1629
  %r1632 = call i64 @rt_wadd(i64 %r1630, i64 %r1631, i64 7)
  store i64 %r1632, ptr %t1633
  %r1634 = load i64, ptr %t1633
  %r1635 = call i64 @rt_err(i64 %r1634)
  store i64 %r1635, ptr %t1636
  ret i64 0
}
define i64 @rt_err_digits_neg(i64 %a70) {
entry:
  %t1637 = alloca i64
  %t1639 = alloca i64
  %t1640 = alloca i64
  %t1645 = alloca i64
  %t1653 = alloca i64
  %t1654 = alloca i64
  %t1658 = alloca i64
  %t1661 = alloca i64
  %t1648 = alloca i64
  %t1662 = alloca i64
  %t1664 = alloca i64
  %t1665 = alloca i64
  %t1669 = alloca i64
  %t1673 = alloca i64
  %t1676 = alloca i64
  store i64 %a70, ptr %t1637
  %r1638 = load i64, ptr %t1637
  store i64 %r1638, ptr %t1639
  store i64 -10, ptr %t1640
  %r1641 = load i64, ptr %t1639
  %r1642 = load i64, ptr %t1640
  %r1643 = icmp sle i64 %r1641, %r1642
  %r1644 = zext i1 %r1643 to i64
  store i64 %r1644, ptr %t1645
  %r1646 = load i64, ptr %t1645
  %r1647 = icmp ne i64 %r1646, 0
  store i64 zeroinitializer, ptr %t1648
  br i1 %r1647, label %L1649, label %L1651
L1649:
  %r1652 = load i64, ptr %t1637
  store i64 %r1652, ptr %t1653
  store i64 10, ptr %t1654
  %r1655 = load i64, ptr %t1653
  %r1656 = load i64, ptr %t1654
  %r1657 = call i64 @rt_wquotient(i64 %r1655, i64 %r1656, i64 7)
  store i64 %r1657, ptr %t1658
  %r1659 = load i64, ptr %t1658
  %r1660 = call i64 @rt_err_digits_neg(i64 %r1659)
  store i64 %r1660, ptr %t1661
  store i64 0, ptr %t1648
  br label %L1651
L1651:
  store i64 48, ptr %t1662
  %r1663 = load i64, ptr %t1637
  store i64 %r1663, ptr %t1664
  store i64 10, ptr %t1665
  %r1666 = load i64, ptr %t1664
  %r1667 = load i64, ptr %t1665
  %r1668 = call i64 @rt_wremainder(i64 %r1666, i64 %r1667, i64 7)
  store i64 %r1668, ptr %t1669
  %r1670 = load i64, ptr %t1662
  %r1671 = load i64, ptr %t1669
  %r1672 = call i64 @rt_wsub(i64 %r1670, i64 %r1671, i64 7)
  store i64 %r1672, ptr %t1673
  %r1674 = load i64, ptr %t1673
  %r1675 = call i64 @rt_err(i64 %r1674)
  store i64 %r1675, ptr %t1676
  ret i64 0
}
define i64 @rt_die() {
entry:
  %t1677 = alloca i64
  %t1680 = alloca i64
  %t1681 = alloca i64
  %t1684 = alloca i64
  %t1685 = alloca i64
  store i64 10, ptr %t1677
  %r1678 = load i64, ptr %t1677
  %r1679 = call i64 @rt_err(i64 %r1678)
  store i64 %r1679, ptr %t1680
  store i64 101, ptr %t1681
  %r1682 = load i64, ptr %t1681
  %r1683 = call i64 @rt_quit(i64 %r1682)
  store i64 %r1683, ptr %t1684
  store i64 0, ptr %t1685
  %r1686 = load i64, ptr %t1685
  ret i64 %r1686
}
define i64 @rt_panic_train(i64 %a71) {
entry:
  %t1687 = alloca i64
  %t1689 = alloca i64
  %t1691 = alloca i64
  %t1694 = alloca i64
  %t1696 = alloca i64
  store i64 %a71, ptr %t1687
  %r1688 = call i64 @rt_m_prefix()
  store i64 %r1688, ptr %t1689
  %r1690 = load i64, ptr %t1687
  store i64 %r1690, ptr %t1691
  %r1692 = load i64, ptr %t1691
  %r1693 = call i64 @rt_err_cstr(i64 %r1692)
  store i64 %r1693, ptr %t1694
  %r1695 = call i64 @rt_die()
  store i64 %r1695, ptr %t1696
  %r1697 = load i64, ptr %t1696
  ret i64 %r1697
}
define i64 @rt_demand(i64 %a72,i64 %a73) {
entry:
  %t1698 = alloca i64
  %t1699 = alloca i64
  %t1701 = alloca i64
  %t1702 = alloca i64
  %t1707 = alloca i64
  %t1714 = alloca i64
  %t1710 = alloca i64
  %t1718 = alloca i64
  %t1721 = alloca i64
  store i64 %a72, ptr %t1698
  store i64 %a73, ptr %t1699
  %r1700 = load i64, ptr %t1698
  store i64 %r1700, ptr %t1701
  store i64 0, ptr %t1702
  %r1703 = load i64, ptr %t1701
  %r1704 = load i64, ptr %t1702
  %r1705 = icmp ne i64 %r1703, %r1704
  %r1706 = zext i1 %r1705 to i64
  store i64 %r1706, ptr %t1707
  %r1708 = load i64, ptr %t1707
  %r1709 = icmp ne i64 %r1708, 0
  store i64 zeroinitializer, ptr %t1710
  br i1 %r1709, label %L1711, label %L1713
L1711:
  store i64 0, ptr %t1714
  %r1715 = load i64, ptr %t1714
  ret i64 %r1715
L1716:
  store i64 0, ptr %t1710
  br label %L1713
L1713:
  %r1717 = load i64, ptr %t1699
  store i64 %r1717, ptr %t1718
  %r1719 = load i64, ptr %t1718
  %r1720 = call i64 @rt_panic_train(i64 %r1719)
  store i64 %r1720, ptr %t1721
  %r1722 = load i64, ptr %t1721
  ret i64 %r1722
}
define i64 @rt_sv_fail() {
entry:
  %t1724 = alloca i64
  %t1726 = alloca i64
  %t1728 = alloca i64
  %r1723 = call i64 @rt_m_prefix()
  store i64 %r1723, ptr %t1724
  %r1725 = call i64 @rt_m_alloc()
  store i64 %r1725, ptr %t1726
  %r1727 = call i64 @rt_die()
  store i64 %r1727, ptr %t1728
  %r1729 = load i64, ptr %t1728
  ret i64 %r1729
}
define i64 @rt_max_word() {
entry:
  %t1730 = alloca i64
  store i64 9223372036854775807, ptr %t1730
  %r1731 = load i64, ptr %t1730
  ret i64 %r1731
}
define i64 @rt_grown_cap(i64 %a74,i64 %a75,i64 %a76) {
entry:
  %t1732 = alloca i64
  %t1733 = alloca i64
  %t1734 = alloca i64
  %t1736 = alloca i64
  %t1738 = alloca i64
  %t1740 = alloca i64
  %t1742 = alloca i64
  %t1747 = alloca i64
  %t1755 = alloca i64
  %t1750 = alloca i64
  %t1761 = alloca i64
  %t1763 = alloca i64
  %t1768 = alloca i64
  %t1772 = alloca i64
  %t1774 = alloca i64
  %t1775 = alloca i64
  %t1779 = alloca i64
  %t1784 = alloca i64
  %t1792 = alloca i64
  %t1787 = alloca i64
  %t1793 = alloca i64
  %t1797 = alloca i64
  %t1800 = alloca i64
  store i64 %a74, ptr %t1732
  store i64 %a75, ptr %t1733
  store i64 %a76, ptr %t1734
  %r1735 = load i64, ptr %t1732
  store i64 %r1735, ptr %t1736
  %r1737 = load i64, ptr %t1736
  store i64 %r1737, ptr %t1738
  %r1739 = load i64, ptr %t1738
  store i64 %r1739, ptr %t1740
  %r1741 = load i64, ptr %t1734
  store i64 %r1741, ptr %t1742
  %r1743 = load i64, ptr %t1740
  %r1744 = load i64, ptr %t1742
  %r1745 = icmp slt i64 %r1743, %r1744
  %r1746 = zext i1 %r1745 to i64
  store i64 %r1746, ptr %t1747
  %r1748 = load i64, ptr %t1747
  %r1749 = icmp ne i64 %r1748, 0
  store i64 zeroinitializer, ptr %t1750
  br i1 %r1749, label %L1751, label %L1753
L1751:
  %r1754 = load i64, ptr %t1734
  store i64 %r1754, ptr %t1755
  %r1756 = load i64, ptr %t1755
  store i64 %r1756, ptr %t1738
  store i64 0, ptr %t1750
  br label %L1753
L1753:
  br label %L1757
L1757:
  %r1760 = load i64, ptr %t1738
  store i64 %r1760, ptr %t1761
  %r1762 = load i64, ptr %t1733
  store i64 %r1762, ptr %t1763
  %r1764 = load i64, ptr %t1761
  %r1765 = load i64, ptr %t1763
  %r1766 = icmp slt i64 %r1764, %r1765
  %r1767 = zext i1 %r1766 to i64
  store i64 %r1767, ptr %t1768
  %r1769 = load i64, ptr %t1768
  %r1770 = icmp ne i64 %r1769, 0
  br i1 %r1770, label %L1758, label %L1759
L1758:
  %r1771 = load i64, ptr %t1738
  store i64 %r1771, ptr %t1772
  %r1773 = call i64 @rt_max_word()
  store i64 %r1773, ptr %t1774
  store i64 2, ptr %t1775
  %r1776 = load i64, ptr %t1774
  %r1777 = load i64, ptr %t1775
  %r1778 = call i64 @rt_wquotient(i64 %r1776, i64 %r1777, i64 7)
  store i64 %r1778, ptr %t1779
  %r1780 = load i64, ptr %t1772
  %r1781 = load i64, ptr %t1779
  %r1782 = icmp sgt i64 %r1780, %r1781
  %r1783 = zext i1 %r1782 to i64
  store i64 %r1783, ptr %t1784
  %r1785 = load i64, ptr %t1784
  %r1786 = icmp ne i64 %r1785, 0
  store i64 zeroinitializer, ptr %t1787
  br i1 %r1786, label %L1788, label %L1790
L1788:
  %r1791 = call i64 @rt_sv_fail()
  store i64 %r1791, ptr %t1792
  store i64 0, ptr %t1787
  br label %L1790
L1790:
  store i64 2, ptr %t1793
  %r1794 = load i64, ptr %t1738
  %r1795 = load i64, ptr %t1793
  %r1796 = call i64 @rt_wmul(i64 %r1794, i64 %r1795, i64 7)
  store i64 %r1796, ptr %t1797
  %r1798 = load i64, ptr %t1797
  store i64 %r1798, ptr %t1738
  br label %L1757
L1759:
  %r1799 = load i64, ptr %t1738
  store i64 %r1799, ptr %t1800
  %r1801 = load i64, ptr %t1800
  ret i64 %r1801
}
define i64 @rt_resize(i64 %a77,i64 %a78) {
entry:
  %t1802 = alloca i64
  %t1803 = alloca i64
  %t1805 = alloca i64
  %t1808 = alloca i64
  %t1813 = alloca i64
  %t1815 = alloca i64
  %t1817 = alloca i64
  %t1818 = alloca i64
  %t1823 = alloca i64
  %t1831 = alloca i64
  %t1826 = alloca i64
  %t1833 = alloca i64
  store i64 %a77, ptr %t1802
  store i64 %a78, ptr %t1803
  %r1804 = load i64, ptr %t1802
  store i64 %r1804, ptr %t1805
  %r1806 = load i64, ptr %t1805
  %r1807 = load i64, ptr %t1803
  store i64 %r1807, ptr %t1808
  %r1809 = load i64, ptr %t1808
  %r1810 = load i64, ptr %t1805
  %r1811 = load i64, ptr %t1808
  %r1812 = call i64 @realloc(i64 %r1810, i64 %r1811)
  store i64 %r1812, ptr %t1813
  %r1814 = load i64, ptr %t1813
  store i64 %r1814, ptr %t1815
  %r1816 = load i64, ptr %t1815
  store i64 %r1816, ptr %t1817
  store i64 0, ptr %t1818
  %r1819 = load i64, ptr %t1817
  %r1820 = load i64, ptr %t1818
  %r1821 = icmp eq i64 %r1819, %r1820
  %r1822 = zext i1 %r1821 to i64
  store i64 %r1822, ptr %t1823
  %r1824 = load i64, ptr %t1823
  %r1825 = icmp ne i64 %r1824, 0
  store i64 zeroinitializer, ptr %t1826
  br i1 %r1825, label %L1827, label %L1829
L1827:
  %r1830 = call i64 @rt_sv_fail()
  store i64 %r1830, ptr %t1831
  store i64 0, ptr %t1826
  br label %L1829
L1829:
  %r1832 = load i64, ptr %t1815
  store i64 %r1832, ptr %t1833
  %r1834 = load i64, ptr %t1833
  ret i64 %r1834
}
define i64 @rt_s_slot(i64 %a79) {
entry:
  %t1835 = alloca i64
  %t1836 = alloca i64
  %t1839 = alloca i64
  %t1842 = alloca i64
  %t1844 = alloca i64
  %t1847 = alloca i64
  store i64 %a79, ptr %t1835
  store i64 0, ptr %t1836
  %r1837 = load i64, ptr %t1836
  %r1838 = call i64 @rt_st(i64 %r1837)
  store i64 %r1838, ptr %t1839
  %r1840 = load i64, ptr %t1839
  %r1841 = load i64, ptr %t1835
  store i64 %r1841, ptr %t1842
  %r1843 = load i64, ptr %t1842
  store i64 24, ptr %t1844
  %r1845 = load i64, ptr %t1844
  %r1846 = call i64 @rt_slot(i64 %r1840,i64 %r1843,i64 %r1845)
  store i64 %r1846, ptr %t1847
  %r1848 = load i64, ptr %t1847
  ret i64 %r1848
}
define i64 @rt_sv_handle() {
entry:
  %t1849 = alloca i64
  %t1851 = alloca i64
  %t1854 = alloca i64
  %t1855 = alloca i64
  %t1859 = alloca i64
  %t1862 = alloca i64
  %t1863 = alloca i64
  %t1866 = alloca i64
  %t1867 = alloca i64
  %t1871 = alloca i64
  %t1873 = alloca i64
  %t1875 = alloca i64
  %t1876 = alloca i64
  %t1881 = alloca i64
  %t1889 = alloca i64
  %t1892 = alloca i64
  %t1894 = alloca i64
  %t1895 = alloca i64
  %t1898 = alloca i64
  %t1901 = alloca i64
  %t1902 = alloca i64
  %t1906 = alloca i64
  %t1909 = alloca i64
  %t1911 = alloca i64
  %t1913 = alloca i64
  %t1916 = alloca i64
  %t1918 = alloca i64
  %t1920 = alloca i64
  %t1923 = alloca i64
  %t1925 = alloca i64
  %t1928 = alloca i64
  %t1930 = alloca i64
  %t1932 = alloca i64
  %t1935 = alloca i64
  %t1937 = alloca i64
  %t1940 = alloca i64
  %t1942 = alloca i64
  %t1884 = alloca i64
  %t1945 = alloca i64
  %t1948 = alloca i64
  %t1949 = alloca i64
  %t1952 = alloca i64
  %t1957 = alloca i64
  %t1964 = alloca i64
  %t1967 = alloca i64
  %t1968 = alloca i64
  %t1972 = alloca i64
  %t1974 = alloca i64
  %t1975 = alloca i64
  %t1978 = alloca i64
  %t1979 = alloca i64
  %t1984 = alloca i64
  %t1991 = alloca i64
  %t1987 = alloca i64
  %t1994 = alloca i64
  %t1996 = alloca i64
  %t1997 = alloca i64
  %t2001 = alloca i64
  %t2006 = alloca i64
  %t2014 = alloca i64
  %t2009 = alloca i64
  %t2015 = alloca i64
  %t2017 = alloca i64
  %t2020 = alloca i64
  %t2023 = alloca i64
  %t2024 = alloca i64
  %t2028 = alloca i64
  %t2031 = alloca i64
  %t2034 = alloca i64
  %t2035 = alloca i64
  %t2038 = alloca i64
  %t2041 = alloca i64
  %t1960 = alloca i64
  %t2042 = alloca i64
  %t2045 = alloca i64
  %t2047 = alloca i64
  %t2049 = alloca i64
  %t2052 = alloca i64
  %t2054 = alloca i64
  %t2056 = alloca i64
  %t2058 = alloca i64
  %t2061 = alloca i64
  %t2063 = alloca i64
  %t2065 = alloca i64
  %t2068 = alloca i64
  %t2070 = alloca i64
  %t2073 = alloca i64
  %t2075 = alloca i64
  %t2077 = alloca i64
  %t2080 = alloca i64
  %t2082 = alloca i64
  %t2085 = alloca i64
  %t2086 = alloca i64
  %t2089 = alloca i64
  %t2090 = alloca i64
  %t2094 = alloca i64
  %t2097 = alloca i64
  %t2099 = alloca i64
  store i64 4, ptr %t1849
  %r1850 = load i64, ptr %t1849
  store i64 4, ptr %t1851
  %r1852 = load i64, ptr %t1851
  %r1853 = call i64 @rt_st(i64 %r1852)
  store i64 %r1853, ptr %t1854
  store i64 1, ptr %t1855
  %r1856 = load i64, ptr %t1854
  %r1857 = load i64, ptr %t1855
  %r1858 = call i64 @rt_wadd(i64 %r1856, i64 %r1857, i64 7)
  store i64 %r1858, ptr %t1859
  %r1860 = load i64, ptr %t1859
  %r1861 = call i64 @rt_set_st(i64 %r1850,i64 %r1860)
  store i64 %r1861, ptr %t1862
  store i64 3, ptr %t1863
  %r1864 = load i64, ptr %t1863
  %r1865 = call i64 @rt_st(i64 %r1864)
  store i64 %r1865, ptr %t1866
  store i64 1, ptr %t1867
  %r1868 = load i64, ptr %t1866
  %r1869 = load i64, ptr %t1867
  %r1870 = call i64 @rt_wsub(i64 %r1868, i64 %r1869, i64 7)
  store i64 %r1870, ptr %t1871
  %r1872 = load i64, ptr %t1871
  store i64 %r1872, ptr %t1873
  %r1874 = load i64, ptr %t1873
  store i64 %r1874, ptr %t1875
  store i64 0, ptr %t1876
  %r1877 = load i64, ptr %t1875
  %r1878 = load i64, ptr %t1876
  %r1879 = icmp sge i64 %r1877, %r1878
  %r1880 = zext i1 %r1879 to i64
  store i64 %r1880, ptr %t1881
  %r1882 = load i64, ptr %t1881
  %r1883 = icmp ne i64 %r1882, 0
  store i64 zeroinitializer, ptr %t1884
  br i1 %r1883, label %L1885, label %L1887
L1885:
  %r1888 = load i64, ptr %t1873
  store i64 %r1888, ptr %t1889
  %r1890 = load i64, ptr %t1889
  %r1891 = call i64 @rt_s_slot(i64 %r1890)
  store i64 %r1891, ptr %t1892
  %r1893 = load i64, ptr %t1892
  store i64 %r1893, ptr %t1894
  store i64 3, ptr %t1895
  %r1896 = load i64, ptr %t1895
  %r1897 = load i64, ptr %t1894
  store i64 %r1897, ptr %t1898
  %r1899 = load i64, ptr %t1898
  %r1900 = call i64 @rt_peek(i64 %r1899)
  store i64 %r1900, ptr %t1901
  store i64 1, ptr %t1902
  %r1903 = load i64, ptr %t1901
  %r1904 = load i64, ptr %t1902
  %r1905 = call i64 @rt_wadd(i64 %r1903, i64 %r1904, i64 7)
  store i64 %r1905, ptr %t1906
  %r1907 = load i64, ptr %t1906
  %r1908 = call i64 @rt_set_st(i64 %r1896,i64 %r1907)
  store i64 %r1908, ptr %t1909
  %r1910 = load i64, ptr %t1894
  store i64 %r1910, ptr %t1911
  %r1912 = load i64, ptr %t1911
  store i64 0, ptr %t1913
  %r1914 = load i64, ptr %t1913
  %r1915 = call i64 @rt_poke(i64 %r1912,i64 %r1914)
  store i64 %r1915, ptr %t1916
  %r1917 = load i64, ptr %t1894
  store i64 %r1917, ptr %t1918
  %r1919 = load i64, ptr %t1918
  store i64 1, ptr %t1920
  %r1921 = load i64, ptr %t1920
  %r1922 = call i64 @rt_at(i64 %r1919,i64 %r1921)
  store i64 %r1922, ptr %t1923
  %r1924 = load i64, ptr %t1923
  store i64 0, ptr %t1925
  %r1926 = load i64, ptr %t1925
  %r1927 = call i64 @rt_poke(i64 %r1924,i64 %r1926)
  store i64 %r1927, ptr %t1928
  %r1929 = load i64, ptr %t1894
  store i64 %r1929, ptr %t1930
  %r1931 = load i64, ptr %t1930
  store i64 2, ptr %t1932
  %r1933 = load i64, ptr %t1932
  %r1934 = call i64 @rt_at(i64 %r1931,i64 %r1933)
  store i64 %r1934, ptr %t1935
  %r1936 = load i64, ptr %t1935
  store i64 0, ptr %t1937
  %r1938 = load i64, ptr %t1937
  %r1939 = call i64 @rt_poke(i64 %r1936,i64 %r1938)
  store i64 %r1939, ptr %t1940
  %r1941 = load i64, ptr %t1873
  store i64 %r1941, ptr %t1942
  %r1943 = load i64, ptr %t1942
  ret i64 %r1943
L1944:
  store i64 0, ptr %t1884
  br label %L1887
L1887:
  store i64 1, ptr %t1945
  %r1946 = load i64, ptr %t1945
  %r1947 = call i64 @rt_st(i64 %r1946)
  store i64 %r1947, ptr %t1948
  store i64 2, ptr %t1949
  %r1950 = load i64, ptr %t1949
  %r1951 = call i64 @rt_st(i64 %r1950)
  store i64 %r1951, ptr %t1952
  %r1953 = load i64, ptr %t1948
  %r1954 = load i64, ptr %t1952
  %r1955 = icmp eq i64 %r1953, %r1954
  %r1956 = zext i1 %r1955 to i64
  store i64 %r1956, ptr %t1957
  %r1958 = load i64, ptr %t1957
  %r1959 = icmp ne i64 %r1958, 0
  store i64 zeroinitializer, ptr %t1960
  br i1 %r1959, label %L1961, label %L1963
L1961:
  store i64 2, ptr %t1964
  %r1965 = load i64, ptr %t1964
  %r1966 = call i64 @rt_st(i64 %r1965)
  store i64 %r1966, ptr %t1967
  store i64 2, ptr %t1968
  %r1969 = load i64, ptr %t1967
  %r1970 = load i64, ptr %t1968
  %r1971 = call i64 @rt_wmul(i64 %r1969, i64 %r1970, i64 7)
  store i64 %r1971, ptr %t1972
  %r1973 = load i64, ptr %t1972
  store i64 %r1973, ptr %t1974
  store i64 2, ptr %t1975
  %r1976 = load i64, ptr %t1975
  %r1977 = call i64 @rt_st(i64 %r1976)
  store i64 %r1977, ptr %t1978
  store i64 16, ptr %t1979
  %r1980 = load i64, ptr %t1978
  %r1981 = load i64, ptr %t1979
  %r1982 = icmp slt i64 %r1980, %r1981
  %r1983 = zext i1 %r1982 to i64
  store i64 %r1983, ptr %t1984
  %r1985 = load i64, ptr %t1984
  %r1986 = icmp ne i64 %r1985, 0
  store i64 zeroinitializer, ptr %t1987
  br i1 %r1986, label %L1988, label %L1990
L1988:
  store i64 16, ptr %t1991
  %r1992 = load i64, ptr %t1991
  store i64 %r1992, ptr %t1974
  store i64 0, ptr %t1987
  br label %L1990
L1990:
  %r1993 = load i64, ptr %t1974
  store i64 %r1993, ptr %t1994
  %r1995 = call i64 @rt_max_word()
  store i64 %r1995, ptr %t1996
  store i64 24, ptr %t1997
  %r1998 = load i64, ptr %t1996
  %r1999 = load i64, ptr %t1997
  %r2000 = call i64 @rt_wquotient(i64 %r1998, i64 %r1999, i64 7)
  store i64 %r2000, ptr %t2001
  %r2002 = load i64, ptr %t1994
  %r2003 = load i64, ptr %t2001
  %r2004 = icmp sgt i64 %r2002, %r2003
  %r2005 = zext i1 %r2004 to i64
  store i64 %r2005, ptr %t2006
  %r2007 = load i64, ptr %t2006
  %r2008 = icmp ne i64 %r2007, 0
  store i64 zeroinitializer, ptr %t2009
  br i1 %r2008, label %L2010, label %L2012
L2010:
  %r2013 = call i64 @rt_sv_fail()
  store i64 %r2013, ptr %t2014
  store i64 0, ptr %t2009
  br label %L2012
L2012:
  store i64 0, ptr %t2015
  %r2016 = load i64, ptr %t2015
  store i64 0, ptr %t2017
  %r2018 = load i64, ptr %t2017
  %r2019 = call i64 @rt_st(i64 %r2018)
  store i64 %r2019, ptr %t2020
  %r2021 = load i64, ptr %t2020
  %r2022 = load i64, ptr %t1974
  store i64 %r2022, ptr %t2023
  store i64 24, ptr %t2024
  %r2025 = load i64, ptr %t2023
  %r2026 = load i64, ptr %t2024
  %r2027 = call i64 @rt_wmul(i64 %r2025, i64 %r2026, i64 7)
  store i64 %r2027, ptr %t2028
  %r2029 = load i64, ptr %t2028
  %r2030 = call i64 @rt_resize(i64 %r2021,i64 %r2029)
  store i64 %r2030, ptr %t2031
  %r2032 = load i64, ptr %t2031
  %r2033 = call i64 @rt_set_st(i64 %r2016,i64 %r2032)
  store i64 %r2033, ptr %t2034
  store i64 2, ptr %t2035
  %r2036 = load i64, ptr %t2035
  %r2037 = load i64, ptr %t1974
  store i64 %r2037, ptr %t2038
  %r2039 = load i64, ptr %t2038
  %r2040 = call i64 @rt_set_st(i64 %r2036,i64 %r2039)
  store i64 %r2040, ptr %t2041
  store i64 0, ptr %t1960
  br label %L1963
L1963:
  store i64 1, ptr %t2042
  %r2043 = load i64, ptr %t2042
  %r2044 = call i64 @rt_st(i64 %r2043)
  store i64 %r2044, ptr %t2045
  %r2046 = load i64, ptr %t2045
  store i64 %r2046, ptr %t2047
  %r2048 = load i64, ptr %t2047
  store i64 %r2048, ptr %t2049
  %r2050 = load i64, ptr %t2049
  %r2051 = call i64 @rt_s_slot(i64 %r2050)
  store i64 %r2051, ptr %t2052
  %r2053 = load i64, ptr %t2052
  store i64 %r2053, ptr %t2054
  %r2055 = load i64, ptr %t2054
  store i64 %r2055, ptr %t2056
  %r2057 = load i64, ptr %t2056
  store i64 0, ptr %t2058
  %r2059 = load i64, ptr %t2058
  %r2060 = call i64 @rt_poke(i64 %r2057,i64 %r2059)
  store i64 %r2060, ptr %t2061
  %r2062 = load i64, ptr %t2054
  store i64 %r2062, ptr %t2063
  %r2064 = load i64, ptr %t2063
  store i64 1, ptr %t2065
  %r2066 = load i64, ptr %t2065
  %r2067 = call i64 @rt_at(i64 %r2064,i64 %r2066)
  store i64 %r2067, ptr %t2068
  %r2069 = load i64, ptr %t2068
  store i64 0, ptr %t2070
  %r2071 = load i64, ptr %t2070
  %r2072 = call i64 @rt_poke(i64 %r2069,i64 %r2071)
  store i64 %r2072, ptr %t2073
  %r2074 = load i64, ptr %t2054
  store i64 %r2074, ptr %t2075
  %r2076 = load i64, ptr %t2075
  store i64 2, ptr %t2077
  %r2078 = load i64, ptr %t2077
  %r2079 = call i64 @rt_at(i64 %r2076,i64 %r2078)
  store i64 %r2079, ptr %t2080
  %r2081 = load i64, ptr %t2080
  store i64 0, ptr %t2082
  %r2083 = load i64, ptr %t2082
  %r2084 = call i64 @rt_poke(i64 %r2081,i64 %r2083)
  store i64 %r2084, ptr %t2085
  store i64 1, ptr %t2086
  %r2087 = load i64, ptr %t2086
  %r2088 = load i64, ptr %t2047
  store i64 %r2088, ptr %t2089
  store i64 1, ptr %t2090
  %r2091 = load i64, ptr %t2089
  %r2092 = load i64, ptr %t2090
  %r2093 = call i64 @rt_wadd(i64 %r2091, i64 %r2092, i64 7)
  store i64 %r2093, ptr %t2094
  %r2095 = load i64, ptr %t2094
  %r2096 = call i64 @rt_set_st(i64 %r2087,i64 %r2095)
  store i64 %r2096, ptr %t2097
  %r2098 = load i64, ptr %t2047
  store i64 %r2098, ptr %t2099
  %r2100 = load i64, ptr %t2099
  ret i64 %r2100
}
define i64 @rt_str_range() {
entry:
  %t2102 = alloca i64
  %t2104 = alloca i64
  %t2106 = alloca i64
  %r2101 = call i64 @rt_m_prefix()
  store i64 %r2101, ptr %t2102
  %r2103 = call i64 @rt_m_str_range()
  store i64 %r2103, ptr %t2104
  %r2105 = call i64 @rt_die()
  store i64 %r2105, ptr %t2106
  ret i64 0
}
define i64 @rt_str_freed() {
entry:
  %t2108 = alloca i64
  %t2110 = alloca i64
  %t2112 = alloca i64
  %r2107 = call i64 @rt_m_prefix()
  store i64 %r2107, ptr %t2108
  %r2109 = call i64 @rt_m_str_freed()
  store i64 %r2109, ptr %t2110
  %r2111 = call i64 @rt_die()
  store i64 %r2111, ptr %t2112
  ret i64 0
}
define i64 @rt_sv_obj(i64 %a80) {
entry:
  %t2113 = alloca i64
  %t2115 = alloca i64
  %t2116 = alloca i64
  %t2121 = alloca i64
  %t2123 = alloca i64
  %t2129 = alloca i64
  %t2130 = alloca i64
  %t2133 = alloca i64
  %t2138 = alloca i64
  %t2147 = alloca i64
  %t2142 = alloca i64
  %t2149 = alloca i64
  %t2152 = alloca i64
  %t2154 = alloca i64
  %t2156 = alloca i64
  %t2158 = alloca i64
  %t2161 = alloca i64
  %t2164 = alloca i64
  %t2165 = alloca i64
  %t2170 = alloca i64
  %t2178 = alloca i64
  %t2173 = alloca i64
  %t2180 = alloca i64
  store i64 %a80, ptr %t2113
  %r2114 = load i64, ptr %t2113
  store i64 %r2114, ptr %t2115
  store i64 0, ptr %t2116
  %r2117 = load i64, ptr %t2115
  %r2118 = load i64, ptr %t2116
  %r2119 = icmp slt i64 %r2117, %r2118
  %r2120 = zext i1 %r2119 to i64
  store i64 %r2120, ptr %t2121
  %r2122 = load i64, ptr %t2121
  store i64 %r2122, ptr %t2123
  %r2124 = load i64, ptr %t2123
  %r2125 = icmp ne i64 %r2124, 0
  br i1 %r2125, label %L2127, label %L2126
L2126:
  %r2128 = load i64, ptr %t2113
  store i64 %r2128, ptr %t2129
  store i64 1, ptr %t2130
  %r2131 = load i64, ptr %t2130
  %r2132 = call i64 @rt_st(i64 %r2131)
  store i64 %r2132, ptr %t2133
  %r2134 = load i64, ptr %t2129
  %r2135 = load i64, ptr %t2133
  %r2136 = icmp sge i64 %r2134, %r2135
  %r2137 = zext i1 %r2136 to i64
  store i64 %r2137, ptr %t2138
  %r2139 = load i64, ptr %t2138
  store i64 %r2139, ptr %t2123
  br label %L2127
L2127:
  %r2140 = load i64, ptr %t2123
  %r2141 = icmp ne i64 %r2140, 0
  store i64 zeroinitializer, ptr %t2142
  br i1 %r2141, label %L2143, label %L2145
L2143:
  %r2146 = call i64 @rt_str_range()
  store i64 %r2146, ptr %t2147
  store i64 0, ptr %t2142
  br label %L2145
L2145:
  %r2148 = load i64, ptr %t2113
  store i64 %r2148, ptr %t2149
  %r2150 = load i64, ptr %t2149
  %r2151 = call i64 @rt_s_slot(i64 %r2150)
  store i64 %r2151, ptr %t2152
  %r2153 = load i64, ptr %t2152
  store i64 %r2153, ptr %t2154
  %r2155 = load i64, ptr %t2154
  store i64 %r2155, ptr %t2156
  %r2157 = load i64, ptr %t2156
  store i64 1, ptr %t2158
  %r2159 = load i64, ptr %t2158
  %r2160 = call i64 @rt_at(i64 %r2157,i64 %r2159)
  store i64 %r2160, ptr %t2161
  %r2162 = load i64, ptr %t2161
  %r2163 = call i64 @rt_peek(i64 %r2162)
  store i64 %r2163, ptr %t2164
  store i64 -1, ptr %t2165
  %r2166 = load i64, ptr %t2164
  %r2167 = load i64, ptr %t2165
  %r2168 = icmp eq i64 %r2166, %r2167
  %r2169 = zext i1 %r2168 to i64
  store i64 %r2169, ptr %t2170
  %r2171 = load i64, ptr %t2170
  %r2172 = icmp ne i64 %r2171, 0
  store i64 zeroinitializer, ptr %t2173
  br i1 %r2172, label %L2174, label %L2176
L2174:
  %r2177 = call i64 @rt_str_freed()
  store i64 %r2177, ptr %t2178
  store i64 0, ptr %t2173
  br label %L2176
L2176:
  %r2179 = load i64, ptr %t2154
  store i64 %r2179, ptr %t2180
  %r2181 = load i64, ptr %t2180
  ret i64 %r2181
}
define i64 @rt_s_reserve(i64 %a81,i64 %a82) {
entry:
  %t2182 = alloca i64
  %t2183 = alloca i64
  %t2185 = alloca i64
  %t2187 = alloca i64
  %t2189 = alloca i64
  %t2192 = alloca i64
  %t2195 = alloca i64
  %t2200 = alloca i64
  %t2208 = alloca i64
  %t2210 = alloca i64
  %t2213 = alloca i64
  %t2216 = alloca i64
  %t2219 = alloca i64
  %t2221 = alloca i64
  %t2224 = alloca i64
  %t2226 = alloca i64
  %t2228 = alloca i64
  %t2230 = alloca i64
  %t2233 = alloca i64
  %t2236 = alloca i64
  %t2238 = alloca i64
  %t2241 = alloca i64
  %t2244 = alloca i64
  %t2247 = alloca i64
  %t2250 = alloca i64
  %t2253 = alloca i64
  %t2255 = alloca i64
  %t2257 = alloca i64
  %t2260 = alloca i64
  %t2263 = alloca i64
  %t2266 = alloca i64
  %t2203 = alloca i64
  store i64 %a81, ptr %t2182
  store i64 %a82, ptr %t2183
  %r2184 = load i64, ptr %t2183
  store i64 %r2184, ptr %t2185
  %r2186 = load i64, ptr %t2182
  store i64 %r2186, ptr %t2187
  %r2188 = load i64, ptr %t2187
  store i64 1, ptr %t2189
  %r2190 = load i64, ptr %t2189
  %r2191 = call i64 @rt_at(i64 %r2188,i64 %r2190)
  store i64 %r2191, ptr %t2192
  %r2193 = load i64, ptr %t2192
  %r2194 = call i64 @rt_peek(i64 %r2193)
  store i64 %r2194, ptr %t2195
  %r2196 = load i64, ptr %t2185
  %r2197 = load i64, ptr %t2195
  %r2198 = icmp sgt i64 %r2196, %r2197
  %r2199 = zext i1 %r2198 to i64
  store i64 %r2199, ptr %t2200
  %r2201 = load i64, ptr %t2200
  %r2202 = icmp ne i64 %r2201, 0
  store i64 zeroinitializer, ptr %t2203
  br i1 %r2202, label %L2204, label %L2206
L2204:
  %r2207 = load i64, ptr %t2182
  store i64 %r2207, ptr %t2208
  %r2209 = load i64, ptr %t2208
  store i64 1, ptr %t2210
  %r2211 = load i64, ptr %t2210
  %r2212 = call i64 @rt_at(i64 %r2209,i64 %r2211)
  store i64 %r2212, ptr %t2213
  %r2214 = load i64, ptr %t2213
  %r2215 = call i64 @rt_peek(i64 %r2214)
  store i64 %r2215, ptr %t2216
  %r2217 = load i64, ptr %t2216
  %r2218 = load i64, ptr %t2183
  store i64 %r2218, ptr %t2219
  %r2220 = load i64, ptr %t2219
  store i64 16, ptr %t2221
  %r2222 = load i64, ptr %t2221
  %r2223 = call i64 @rt_grown_cap(i64 %r2217,i64 %r2220,i64 %r2222)
  store i64 %r2223, ptr %t2224
  %r2225 = load i64, ptr %t2224
  store i64 %r2225, ptr %t2226
  %r2227 = load i64, ptr %t2182
  store i64 %r2227, ptr %t2228
  %r2229 = load i64, ptr %t2228
  store i64 2, ptr %t2230
  %r2231 = load i64, ptr %t2230
  %r2232 = call i64 @rt_at(i64 %r2229,i64 %r2231)
  store i64 %r2232, ptr %t2233
  %r2234 = load i64, ptr %t2233
  %r2235 = load i64, ptr %t2182
  store i64 %r2235, ptr %t2236
  %r2237 = load i64, ptr %t2236
  store i64 2, ptr %t2238
  %r2239 = load i64, ptr %t2238
  %r2240 = call i64 @rt_at(i64 %r2237,i64 %r2239)
  store i64 %r2240, ptr %t2241
  %r2242 = load i64, ptr %t2241
  %r2243 = call i64 @rt_peek(i64 %r2242)
  store i64 %r2243, ptr %t2244
  %r2245 = load i64, ptr %t2244
  %r2246 = load i64, ptr %t2226
  store i64 %r2246, ptr %t2247
  %r2248 = load i64, ptr %t2247
  %r2249 = call i64 @rt_resize(i64 %r2245,i64 %r2248)
  store i64 %r2249, ptr %t2250
  %r2251 = load i64, ptr %t2250
  %r2252 = call i64 @rt_poke(i64 %r2234,i64 %r2251)
  store i64 %r2252, ptr %t2253
  %r2254 = load i64, ptr %t2182
  store i64 %r2254, ptr %t2255
  %r2256 = load i64, ptr %t2255
  store i64 1, ptr %t2257
  %r2258 = load i64, ptr %t2257
  %r2259 = call i64 @rt_at(i64 %r2256,i64 %r2258)
  store i64 %r2259, ptr %t2260
  %r2261 = load i64, ptr %t2260
  %r2262 = load i64, ptr %t2226
  store i64 %r2262, ptr %t2263
  %r2264 = load i64, ptr %t2263
  %r2265 = call i64 @rt_poke(i64 %r2261,i64 %r2264)
  store i64 %r2265, ptr %t2266
  store i64 0, ptr %t2203
  br label %L2206
L2206:
  %r2267 = load i64, ptr %t2203
  ret i64 %r2267
}
define i64 @rt_str_free(i64 %a83) {
entry:
  %t2268 = alloca i64
  %t2270 = alloca i64
  %t2271 = alloca i64
  %t2276 = alloca i64
  %t2283 = alloca i64
  %t2279 = alloca i64
  %t2287 = alloca i64
  %t2290 = alloca i64
  %t2292 = alloca i64
  %t2294 = alloca i64
  %t2296 = alloca i64
  %t2299 = alloca i64
  %t2302 = alloca i64
  %t2306 = alloca i64
  %t2308 = alloca i64
  %t2311 = alloca i64
  %t2313 = alloca i64
  %t2316 = alloca i64
  %t2318 = alloca i64
  %t2320 = alloca i64
  %t2323 = alloca i64
  %t2325 = alloca i64
  %t2328 = alloca i64
  %t2330 = alloca i64
  %t2332 = alloca i64
  %t2335 = alloca i64
  %t2336 = alloca i64
  %t2340 = alloca i64
  %t2343 = alloca i64
  %t2344 = alloca i64
  %t2347 = alloca i64
  %t2348 = alloca i64
  %t2352 = alloca i64
  %t2355 = alloca i64
  %t2356 = alloca i64
  %t2358 = alloca i64
  %t2361 = alloca i64
  %t2362 = alloca i64
  %t2366 = alloca i64
  %t2369 = alloca i64
  %t2370 = alloca i64
  store i64 %a83, ptr %t2268
  %r2269 = load i64, ptr %t2268
  store i64 %r2269, ptr %t2270
  store i64 -1, ptr %t2271
  %r2272 = load i64, ptr %t2270
  %r2273 = load i64, ptr %t2271
  %r2274 = icmp eq i64 %r2272, %r2273
  %r2275 = zext i1 %r2274 to i64
  store i64 %r2275, ptr %t2276
  %r2277 = load i64, ptr %t2276
  %r2278 = icmp ne i64 %r2277, 0
  store i64 zeroinitializer, ptr %t2279
  br i1 %r2278, label %L2280, label %L2282
L2280:
  store i64 0, ptr %t2283
  %r2284 = load i64, ptr %t2283
  ret i64 %r2284
L2285:
  store i64 0, ptr %t2279
  br label %L2282
L2282:
  %r2286 = load i64, ptr %t2268
  store i64 %r2286, ptr %t2287
  %r2288 = load i64, ptr %t2287
  %r2289 = call i64 @rt_sv_obj(i64 %r2288)
  store i64 %r2289, ptr %t2290
  %r2291 = load i64, ptr %t2290
  store i64 %r2291, ptr %t2292
  %r2293 = load i64, ptr %t2292
  store i64 %r2293, ptr %t2294
  %r2295 = load i64, ptr %t2294
  store i64 2, ptr %t2296
  %r2297 = load i64, ptr %t2296
  %r2298 = call i64 @rt_at(i64 %r2295,i64 %r2297)
  store i64 %r2298, ptr %t2299
  %r2300 = load i64, ptr %t2299
  %r2301 = call i64 @rt_peek(i64 %r2300)
  store i64 %r2301, ptr %t2302
  %r2303 = load i64, ptr %t2302
  %r2304 = load i64, ptr %t2302
  call void @free(i64 %r2304)
  %r2305 = load i64, ptr %t2292
  store i64 %r2305, ptr %t2306
  %r2307 = load i64, ptr %t2306
  store i64 2, ptr %t2308
  %r2309 = load i64, ptr %t2308
  %r2310 = call i64 @rt_at(i64 %r2307,i64 %r2309)
  store i64 %r2310, ptr %t2311
  %r2312 = load i64, ptr %t2311
  store i64 0, ptr %t2313
  %r2314 = load i64, ptr %t2313
  %r2315 = call i64 @rt_poke(i64 %r2312,i64 %r2314)
  store i64 %r2315, ptr %t2316
  %r2317 = load i64, ptr %t2292
  store i64 %r2317, ptr %t2318
  %r2319 = load i64, ptr %t2318
  store i64 1, ptr %t2320
  %r2321 = load i64, ptr %t2320
  %r2322 = call i64 @rt_at(i64 %r2319,i64 %r2321)
  store i64 %r2322, ptr %t2323
  %r2324 = load i64, ptr %t2323
  store i64 -1, ptr %t2325
  %r2326 = load i64, ptr %t2325
  %r2327 = call i64 @rt_poke(i64 %r2324,i64 %r2326)
  store i64 %r2327, ptr %t2328
  %r2329 = load i64, ptr %t2292
  store i64 %r2329, ptr %t2330
  %r2331 = load i64, ptr %t2330
  store i64 3, ptr %t2332
  %r2333 = load i64, ptr %t2332
  %r2334 = call i64 @rt_st(i64 %r2333)
  store i64 %r2334, ptr %t2335
  store i64 1, ptr %t2336
  %r2337 = load i64, ptr %t2335
  %r2338 = load i64, ptr %t2336
  %r2339 = call i64 @rt_wsub(i64 %r2337, i64 %r2338, i64 7)
  store i64 %r2339, ptr %t2340
  %r2341 = load i64, ptr %t2340
  %r2342 = call i64 @rt_poke(i64 %r2331,i64 %r2341)
  store i64 %r2342, ptr %t2343
  store i64 3, ptr %t2344
  %r2345 = load i64, ptr %t2344
  %r2346 = load i64, ptr %t2268
  store i64 %r2346, ptr %t2347
  store i64 1, ptr %t2348
  %r2349 = load i64, ptr %t2347
  %r2350 = load i64, ptr %t2348
  %r2351 = call i64 @rt_wadd(i64 %r2349, i64 %r2350, i64 7)
  store i64 %r2351, ptr %t2352
  %r2353 = load i64, ptr %t2352
  %r2354 = call i64 @rt_set_st(i64 %r2345,i64 %r2353)
  store i64 %r2354, ptr %t2355
  store i64 4, ptr %t2356
  %r2357 = load i64, ptr %t2356
  store i64 4, ptr %t2358
  %r2359 = load i64, ptr %t2358
  %r2360 = call i64 @rt_st(i64 %r2359)
  store i64 %r2360, ptr %t2361
  store i64 1, ptr %t2362
  %r2363 = load i64, ptr %t2361
  %r2364 = load i64, ptr %t2362
  %r2365 = call i64 @rt_wsub(i64 %r2363, i64 %r2364, i64 7)
  store i64 %r2365, ptr %t2366
  %r2367 = load i64, ptr %t2366
  %r2368 = call i64 @rt_set_st(i64 %r2357,i64 %r2367)
  store i64 %r2368, ptr %t2369
  store i64 0, ptr %t2370
  %r2371 = load i64, ptr %t2370
  ret i64 %r2371
}
define i64 @rt_str_new() {
entry:
  %t2373 = alloca i64
  %r2372 = call i64 @rt_sv_handle()
  store i64 %r2372, ptr %t2373
  %r2374 = load i64, ptr %t2373
  ret i64 %r2374
}
define i64 @rt_str_copy(i64 %a84) {
entry:
  %t2375 = alloca i64
  %t2377 = alloca i64
  %t2380 = alloca i64
  %t2383 = alloca i64
  %t2385 = alloca i64
  %t2387 = alloca i64
  %t2389 = alloca i64
  %t2391 = alloca i64
  %t2392 = alloca i64
  %t2397 = alloca i64
  %t2405 = alloca i64
  %t2408 = alloca i64
  %t2410 = alloca i64
  %t2412 = alloca i64
  %t2415 = alloca i64
  %t2418 = alloca i64
  %t2420 = alloca i64
  %t2422 = alloca i64
  %t2425 = alloca i64
  %t2428 = alloca i64
  %t2431 = alloca i64
  %t2434 = alloca i64
  %t2436 = alloca i64
  %t2439 = alloca i64
  %t2442 = alloca i64
  %t2445 = alloca i64
  %t2451 = alloca i64
  %t2453 = alloca i64
  %t2456 = alloca i64
  %t2459 = alloca i64
  %t2400 = alloca i64
  %t2461 = alloca i64
  store i64 %a84, ptr %t2375
  %r2376 = load i64, ptr %t2375
  store i64 %r2376, ptr %t2377
  %r2378 = load i64, ptr %t2377
  %r2379 = call i64 @rt_sv_obj(i64 %r2378)
  store i64 %r2379, ptr %t2380
  %r2381 = load i64, ptr %t2380
  %r2382 = call i64 @rt_peek(i64 %r2381)
  store i64 %r2382, ptr %t2383
  %r2384 = load i64, ptr %t2383
  store i64 %r2384, ptr %t2385
  %r2386 = call i64 @rt_sv_handle()
  store i64 %r2386, ptr %t2387
  %r2388 = load i64, ptr %t2387
  store i64 %r2388, ptr %t2389
  %r2390 = load i64, ptr %t2385
  store i64 %r2390, ptr %t2391
  store i64 0, ptr %t2392
  %r2393 = load i64, ptr %t2391
  %r2394 = load i64, ptr %t2392
  %r2395 = icmp sgt i64 %r2393, %r2394
  %r2396 = zext i1 %r2395 to i64
  store i64 %r2396, ptr %t2397
  %r2398 = load i64, ptr %t2397
  %r2399 = icmp ne i64 %r2398, 0
  store i64 zeroinitializer, ptr %t2400
  br i1 %r2399, label %L2401, label %L2403
L2401:
  %r2404 = load i64, ptr %t2389
  store i64 %r2404, ptr %t2405
  %r2406 = load i64, ptr %t2405
  %r2407 = call i64 @rt_sv_obj(i64 %r2406)
  store i64 %r2407, ptr %t2408
  %r2409 = load i64, ptr %t2408
  store i64 %r2409, ptr %t2410
  %r2411 = load i64, ptr %t2410
  store i64 %r2411, ptr %t2412
  %r2413 = load i64, ptr %t2412
  %r2414 = load i64, ptr %t2385
  store i64 %r2414, ptr %t2415
  %r2416 = load i64, ptr %t2415
  %r2417 = call i64 @rt_s_reserve(i64 %r2413,i64 %r2416)
  store i64 %r2417, ptr %t2418
  %r2419 = load i64, ptr %t2410
  store i64 %r2419, ptr %t2420
  %r2421 = load i64, ptr %t2420
  store i64 2, ptr %t2422
  %r2423 = load i64, ptr %t2422
  %r2424 = call i64 @rt_at(i64 %r2421,i64 %r2423)
  store i64 %r2424, ptr %t2425
  %r2426 = load i64, ptr %t2425
  %r2427 = call i64 @rt_peek(i64 %r2426)
  store i64 %r2427, ptr %t2428
  %r2429 = load i64, ptr %t2428
  %r2430 = load i64, ptr %t2375
  store i64 %r2430, ptr %t2431
  %r2432 = load i64, ptr %t2431
  %r2433 = call i64 @rt_sv_obj(i64 %r2432)
  store i64 %r2433, ptr %t2434
  %r2435 = load i64, ptr %t2434
  store i64 2, ptr %t2436
  %r2437 = load i64, ptr %t2436
  %r2438 = call i64 @rt_at(i64 %r2435,i64 %r2437)
  store i64 %r2438, ptr %t2439
  %r2440 = load i64, ptr %t2439
  %r2441 = call i64 @rt_peek(i64 %r2440)
  store i64 %r2441, ptr %t2442
  %r2443 = load i64, ptr %t2442
  %r2444 = load i64, ptr %t2385
  store i64 %r2444, ptr %t2445
  %r2446 = load i64, ptr %t2445
  %r2447 = load i64, ptr %t2428
  %r2448 = load i64, ptr %t2442
  %r2449 = load i64, ptr %t2445
  %r2450 = call i64 @memcpy(i64 %r2447, i64 %r2448, i64 %r2449)
  store i64 %r2450, ptr %t2451
  %r2452 = load i64, ptr %t2410
  store i64 %r2452, ptr %t2453
  %r2454 = load i64, ptr %t2453
  %r2455 = load i64, ptr %t2385
  store i64 %r2455, ptr %t2456
  %r2457 = load i64, ptr %t2456
  %r2458 = call i64 @rt_poke(i64 %r2454,i64 %r2457)
  store i64 %r2458, ptr %t2459
  store i64 0, ptr %t2400
  br label %L2403
L2403:
  %r2460 = load i64, ptr %t2389
  store i64 %r2460, ptr %t2461
  %r2462 = load i64, ptr %t2461
  ret i64 %r2462
}
define i64 @rt_str_push_byte(i64 %a85,i64 %a86) {
entry:
  %t2463 = alloca i64
  %t2464 = alloca i64
  %t2466 = alloca i64
  %t2469 = alloca i64
  %t2471 = alloca i64
  %t2473 = alloca i64
  %t2476 = alloca i64
  %t2478 = alloca i64
  %t2480 = alloca i64
  %t2483 = alloca i64
  %t2484 = alloca i64
  %t2488 = alloca i64
  %t2491 = alloca i64
  %t2493 = alloca i64
  %t2495 = alloca i64
  %t2498 = alloca i64
  %t2501 = alloca i64
  %t2503 = alloca i64
  %t2507 = alloca i64
  %t2510 = alloca i64
  %t2513 = alloca i64
  %t2515 = alloca i64
  %t2518 = alloca i64
  %t2519 = alloca i64
  %t2523 = alloca i64
  %t2526 = alloca i64
  %t2527 = alloca i64
  store i64 %a85, ptr %t2463
  store i64 %a86, ptr %t2464
  %r2465 = load i64, ptr %t2463
  store i64 %r2465, ptr %t2466
  %r2467 = load i64, ptr %t2466
  %r2468 = call i64 @rt_sv_obj(i64 %r2467)
  store i64 %r2468, ptr %t2469
  %r2470 = load i64, ptr %t2469
  store i64 %r2470, ptr %t2471
  %r2472 = load i64, ptr %t2471
  store i64 %r2472, ptr %t2473
  %r2474 = load i64, ptr %t2473
  %r2475 = call i64 @rt_peek(i64 %r2474)
  store i64 %r2475, ptr %t2476
  %r2477 = load i64, ptr %t2476
  store i64 %r2477, ptr %t2478
  %r2479 = load i64, ptr %t2471
  store i64 %r2479, ptr %t2480
  %r2481 = load i64, ptr %t2480
  %r2482 = load i64, ptr %t2478
  store i64 %r2482, ptr %t2483
  store i64 1, ptr %t2484
  %r2485 = load i64, ptr %t2483
  %r2486 = load i64, ptr %t2484
  %r2487 = call i64 @rt_wadd(i64 %r2485, i64 %r2486, i64 7)
  store i64 %r2487, ptr %t2488
  %r2489 = load i64, ptr %t2488
  %r2490 = call i64 @rt_s_reserve(i64 %r2481,i64 %r2489)
  store i64 %r2490, ptr %t2491
  %r2492 = load i64, ptr %t2471
  store i64 %r2492, ptr %t2493
  %r2494 = load i64, ptr %t2493
  store i64 2, ptr %t2495
  %r2496 = load i64, ptr %t2495
  %r2497 = call i64 @rt_at(i64 %r2494,i64 %r2496)
  store i64 %r2497, ptr %t2498
  %r2499 = load i64, ptr %t2498
  %r2500 = call i64 @rt_peek(i64 %r2499)
  store i64 %r2500, ptr %t2501
  %r2502 = load i64, ptr %t2478
  store i64 %r2502, ptr %t2503
  %r2504 = load i64, ptr %t2501
  %r2505 = load i64, ptr %t2503
  %r2506 = call i64 @rt_wadd(i64 %r2504, i64 %r2505, i64 7)
  store i64 %r2506, ptr %t2507
  %r2508 = load i64, ptr %t2507
  %r2509 = load i64, ptr %t2464
  store i64 %r2509, ptr %t2510
  %r2511 = load i64, ptr %t2510
  %r2512 = call i64 @rt_poke8(i64 %r2508,i64 %r2511)
  store i64 %r2512, ptr %t2513
  %r2514 = load i64, ptr %t2471
  store i64 %r2514, ptr %t2515
  %r2516 = load i64, ptr %t2515
  %r2517 = load i64, ptr %t2478
  store i64 %r2517, ptr %t2518
  store i64 1, ptr %t2519
  %r2520 = load i64, ptr %t2518
  %r2521 = load i64, ptr %t2519
  %r2522 = call i64 @rt_wadd(i64 %r2520, i64 %r2521, i64 7)
  store i64 %r2522, ptr %t2523
  %r2524 = load i64, ptr %t2523
  %r2525 = call i64 @rt_poke(i64 %r2516,i64 %r2524)
  store i64 %r2525, ptr %t2526
  store i64 0, ptr %t2527
  %r2528 = load i64, ptr %t2527
  ret i64 %r2528
}
define i64 @rt_str_push_char(i64 %a87,i64 %a88) {
entry:
  %t2529 = alloca i64
  %t2530 = alloca i64
  %t2532 = alloca i64
  %t2533 = alloca i64
  %t2538 = alloca i64
  %t2546 = alloca i64
  %t2549 = alloca i64
  %t2552 = alloca i64
  %t2541 = alloca i64
  %t2556 = alloca i64
  %t2559 = alloca i64
  %t2561 = alloca i64
  %t2563 = alloca i64
  %t2566 = alloca i64
  %t2568 = alloca i64
  %t2570 = alloca i64
  %t2571 = alloca i64
  %t2576 = alloca i64
  %t2583 = alloca i64
  %t2586 = alloca i64
  %t2587 = alloca i64
  %t2592 = alloca i64
  %t2599 = alloca i64
  %t2601 = alloca i64
  %t2595 = alloca i64
  %t2579 = alloca i64
  %t2605 = alloca i64
  %t2607 = alloca i64
  %t2610 = alloca i64
  %t2612 = alloca i64
  %t2616 = alloca i64
  %t2619 = alloca i64
  %t2621 = alloca i64
  %t2623 = alloca i64
  %t2626 = alloca i64
  %t2629 = alloca i64
  %t2631 = alloca i64
  %t2635 = alloca i64
  %t2637 = alloca i64
  %t2639 = alloca i64
  %t2640 = alloca i64
  %t2645 = alloca i64
  %t2653 = alloca i64
  %t2655 = alloca i64
  %t2657 = alloca i64
  %t2658 = alloca i64
  %t2662 = alloca i64
  %t2666 = alloca i64
  %t2669 = alloca i64
  %t2671 = alloca i64
  %t2672 = alloca i64
  %t2677 = alloca i64
  %t2685 = alloca i64
  %t2687 = alloca i64
  %t2689 = alloca i64
  %t2690 = alloca i64
  %t2694 = alloca i64
  %t2698 = alloca i64
  %t2701 = alloca i64
  %t2703 = alloca i64
  %t2704 = alloca i64
  %t2708 = alloca i64
  %t2710 = alloca i64
  %t2712 = alloca i64
  %t2713 = alloca i64
  %t2717 = alloca i64
  %t2718 = alloca i64
  %t2722 = alloca i64
  %t2726 = alloca i64
  %t2729 = alloca i64
  %t2731 = alloca i64
  %t2733 = alloca i64
  %t2735 = alloca i64
  %t2736 = alloca i64
  %t2740 = alloca i64
  %t2744 = alloca i64
  %t2747 = alloca i64
  %t2749 = alloca i64
  %t2750 = alloca i64
  %t2754 = alloca i64
  %t2756 = alloca i64
  %t2758 = alloca i64
  %t2759 = alloca i64
  %t2763 = alloca i64
  %t2764 = alloca i64
  %t2768 = alloca i64
  %t2772 = alloca i64
  %t2775 = alloca i64
  %t2777 = alloca i64
  %t2778 = alloca i64
  %t2782 = alloca i64
  %t2784 = alloca i64
  %t2786 = alloca i64
  %t2787 = alloca i64
  %t2791 = alloca i64
  %t2792 = alloca i64
  %t2796 = alloca i64
  %t2800 = alloca i64
  %t2803 = alloca i64
  %t2680 = alloca i64
  %t2648 = alloca i64
  %t2806 = alloca i64
  %t2808 = alloca i64
  %t2812 = alloca i64
  %t2813 = alloca i64
  %t2817 = alloca i64
  %t2819 = alloca i64
  %t2821 = alloca i64
  %t2822 = alloca i64
  %t2826 = alloca i64
  %t2830 = alloca i64
  %t2833 = alloca i64
  %t2835 = alloca i64
  %t2838 = alloca i64
  %t2840 = alloca i64
  %t2844 = alloca i64
  %t2847 = alloca i64
  %t2848 = alloca i64
  store i64 %a87, ptr %t2529
  store i64 %a88, ptr %t2530
  %r2531 = load i64, ptr %t2530
  store i64 %r2531, ptr %t2532
  store i64 128, ptr %t2533
  %r2534 = load i64, ptr %t2532
  %r2535 = load i64, ptr %t2533
  %r2536 = icmp slt i64 %r2534, %r2535
  %r2537 = zext i1 %r2536 to i64
  store i64 %r2537, ptr %t2538
  %r2539 = load i64, ptr %t2538
  %r2540 = icmp ne i64 %r2539, 0
  store i64 zeroinitializer, ptr %t2541
  br i1 %r2540, label %L2542, label %L2544
L2542:
  %r2545 = load i64, ptr %t2529
  store i64 %r2545, ptr %t2546
  %r2547 = load i64, ptr %t2546
  %r2548 = load i64, ptr %t2530
  store i64 %r2548, ptr %t2549
  %r2550 = load i64, ptr %t2549
  %r2551 = call i64 @rt_str_push_byte(i64 %r2547,i64 %r2550)
  store i64 %r2551, ptr %t2552
  %r2553 = load i64, ptr %t2552
  ret i64 %r2553
L2554:
  store i64 0, ptr %t2541
  br label %L2544
L2544:
  %r2555 = load i64, ptr %t2529
  store i64 %r2555, ptr %t2556
  %r2557 = load i64, ptr %t2556
  %r2558 = call i64 @rt_sv_obj(i64 %r2557)
  store i64 %r2558, ptr %t2559
  %r2560 = load i64, ptr %t2559
  store i64 %r2560, ptr %t2561
  %r2562 = load i64, ptr %t2561
  store i64 %r2562, ptr %t2563
  %r2564 = load i64, ptr %t2563
  %r2565 = call i64 @rt_peek(i64 %r2564)
  store i64 %r2565, ptr %t2566
  %r2567 = load i64, ptr %t2566
  store i64 %r2567, ptr %t2568
  %r2569 = load i64, ptr %t2530
  store i64 %r2569, ptr %t2570
  store i64 2048, ptr %t2571
  %r2572 = load i64, ptr %t2570
  %r2573 = load i64, ptr %t2571
  %r2574 = icmp slt i64 %r2572, %r2573
  %r2575 = zext i1 %r2574 to i64
  store i64 %r2575, ptr %t2576
  %r2577 = load i64, ptr %t2576
  %r2578 = icmp ne i64 %r2577, 0
  store i64 zeroinitializer, ptr %t2579
  br i1 %r2578, label %L2580, label %L2581
L2580:
  store i64 2, ptr %t2583
  %r2584 = load i64, ptr %t2583
  store i64 %r2584, ptr %t2579
  br label %L2582
L2581:
  %r2585 = load i64, ptr %t2530
  store i64 %r2585, ptr %t2586
  store i64 65536, ptr %t2587
  %r2588 = load i64, ptr %t2586
  %r2589 = load i64, ptr %t2587
  %r2590 = icmp slt i64 %r2588, %r2589
  %r2591 = zext i1 %r2590 to i64
  store i64 %r2591, ptr %t2592
  %r2593 = load i64, ptr %t2592
  %r2594 = icmp ne i64 %r2593, 0
  store i64 zeroinitializer, ptr %t2595
  br i1 %r2594, label %L2596, label %L2597
L2596:
  store i64 3, ptr %t2599
  %r2600 = load i64, ptr %t2599
  store i64 %r2600, ptr %t2595
  br label %L2598
L2597:
  store i64 4, ptr %t2601
  %r2602 = load i64, ptr %t2601
  store i64 %r2602, ptr %t2595
  br label %L2598
L2598:
  %r2603 = load i64, ptr %t2595
  store i64 %r2603, ptr %t2579
  br label %L2582
L2582:
  %r2604 = load i64, ptr %t2579
  store i64 %r2604, ptr %t2605
  %r2606 = load i64, ptr %t2561
  store i64 %r2606, ptr %t2607
  %r2608 = load i64, ptr %t2607
  %r2609 = load i64, ptr %t2568
  store i64 %r2609, ptr %t2610
  %r2611 = load i64, ptr %t2605
  store i64 %r2611, ptr %t2612
  %r2613 = load i64, ptr %t2610
  %r2614 = load i64, ptr %t2612
  %r2615 = call i64 @rt_wadd(i64 %r2613, i64 %r2614, i64 7)
  store i64 %r2615, ptr %t2616
  %r2617 = load i64, ptr %t2616
  %r2618 = call i64 @rt_s_reserve(i64 %r2608,i64 %r2617)
  store i64 %r2618, ptr %t2619
  %r2620 = load i64, ptr %t2561
  store i64 %r2620, ptr %t2621
  %r2622 = load i64, ptr %t2621
  store i64 2, ptr %t2623
  %r2624 = load i64, ptr %t2623
  %r2625 = call i64 @rt_at(i64 %r2622,i64 %r2624)
  store i64 %r2625, ptr %t2626
  %r2627 = load i64, ptr %t2626
  %r2628 = call i64 @rt_peek(i64 %r2627)
  store i64 %r2628, ptr %t2629
  %r2630 = load i64, ptr %t2568
  store i64 %r2630, ptr %t2631
  %r2632 = load i64, ptr %t2629
  %r2633 = load i64, ptr %t2631
  %r2634 = call i64 @rt_wadd(i64 %r2632, i64 %r2633, i64 7)
  store i64 %r2634, ptr %t2635
  %r2636 = load i64, ptr %t2635
  store i64 %r2636, ptr %t2637
  %r2638 = load i64, ptr %t2605
  store i64 %r2638, ptr %t2639
  store i64 2, ptr %t2640
  %r2641 = load i64, ptr %t2639
  %r2642 = load i64, ptr %t2640
  %r2643 = icmp eq i64 %r2641, %r2642
  %r2644 = zext i1 %r2643 to i64
  store i64 %r2644, ptr %t2645
  %r2646 = load i64, ptr %t2645
  %r2647 = icmp ne i64 %r2646, 0
  store i64 zeroinitializer, ptr %t2648
  br i1 %r2647, label %L2649, label %L2650
L2649:
  %r2652 = load i64, ptr %t2637
  store i64 %r2652, ptr %t2653
  %r2654 = load i64, ptr %t2653
  store i64 192, ptr %t2655
  %r2656 = load i64, ptr %t2530
  store i64 %r2656, ptr %t2657
  store i64 64, ptr %t2658
  %r2659 = load i64, ptr %t2657
  %r2660 = load i64, ptr %t2658
  %r2661 = call i64 @rt_wquotient(i64 %r2659, i64 %r2660, i64 7)
  store i64 %r2661, ptr %t2662
  %r2663 = load i64, ptr %t2655
  %r2664 = load i64, ptr %t2662
  %r2665 = call i64 @rt_wadd(i64 %r2663, i64 %r2664, i64 7)
  store i64 %r2665, ptr %t2666
  %r2667 = load i64, ptr %t2666
  %r2668 = call i64 @rt_poke8(i64 %r2654,i64 %r2667)
  store i64 %r2668, ptr %t2669
  store i64 0, ptr %t2648
  br label %L2651
L2650:
  %r2670 = load i64, ptr %t2605
  store i64 %r2670, ptr %t2671
  store i64 3, ptr %t2672
  %r2673 = load i64, ptr %t2671
  %r2674 = load i64, ptr %t2672
  %r2675 = icmp eq i64 %r2673, %r2674
  %r2676 = zext i1 %r2675 to i64
  store i64 %r2676, ptr %t2677
  %r2678 = load i64, ptr %t2677
  %r2679 = icmp ne i64 %r2678, 0
  store i64 zeroinitializer, ptr %t2680
  br i1 %r2679, label %L2681, label %L2682
L2681:
  %r2684 = load i64, ptr %t2637
  store i64 %r2684, ptr %t2685
  %r2686 = load i64, ptr %t2685
  store i64 224, ptr %t2687
  %r2688 = load i64, ptr %t2530
  store i64 %r2688, ptr %t2689
  store i64 4096, ptr %t2690
  %r2691 = load i64, ptr %t2689
  %r2692 = load i64, ptr %t2690
  %r2693 = call i64 @rt_wquotient(i64 %r2691, i64 %r2692, i64 7)
  store i64 %r2693, ptr %t2694
  %r2695 = load i64, ptr %t2687
  %r2696 = load i64, ptr %t2694
  %r2697 = call i64 @rt_wadd(i64 %r2695, i64 %r2696, i64 7)
  store i64 %r2697, ptr %t2698
  %r2699 = load i64, ptr %t2698
  %r2700 = call i64 @rt_poke8(i64 %r2686,i64 %r2699)
  store i64 %r2700, ptr %t2701
  %r2702 = load i64, ptr %t2637
  store i64 %r2702, ptr %t2703
  store i64 1, ptr %t2704
  %r2705 = load i64, ptr %t2703
  %r2706 = load i64, ptr %t2704
  %r2707 = call i64 @rt_wadd(i64 %r2705, i64 %r2706, i64 7)
  store i64 %r2707, ptr %t2708
  %r2709 = load i64, ptr %t2708
  store i64 128, ptr %t2710
  %r2711 = load i64, ptr %t2530
  store i64 %r2711, ptr %t2712
  store i64 64, ptr %t2713
  %r2714 = load i64, ptr %t2712
  %r2715 = load i64, ptr %t2713
  %r2716 = call i64 @rt_wquotient(i64 %r2714, i64 %r2715, i64 7)
  store i64 %r2716, ptr %t2717
  store i64 64, ptr %t2718
  %r2719 = load i64, ptr %t2717
  %r2720 = load i64, ptr %t2718
  %r2721 = call i64 @rt_wremainder(i64 %r2719, i64 %r2720, i64 7)
  store i64 %r2721, ptr %t2722
  %r2723 = load i64, ptr %t2710
  %r2724 = load i64, ptr %t2722
  %r2725 = call i64 @rt_wadd(i64 %r2723, i64 %r2724, i64 7)
  store i64 %r2725, ptr %t2726
  %r2727 = load i64, ptr %t2726
  %r2728 = call i64 @rt_poke8(i64 %r2709,i64 %r2727)
  store i64 %r2728, ptr %t2729
  store i64 0, ptr %t2680
  br label %L2683
L2682:
  %r2730 = load i64, ptr %t2637
  store i64 %r2730, ptr %t2731
  %r2732 = load i64, ptr %t2731
  store i64 240, ptr %t2733
  %r2734 = load i64, ptr %t2530
  store i64 %r2734, ptr %t2735
  store i64 262144, ptr %t2736
  %r2737 = load i64, ptr %t2735
  %r2738 = load i64, ptr %t2736
  %r2739 = call i64 @rt_wquotient(i64 %r2737, i64 %r2738, i64 7)
  store i64 %r2739, ptr %t2740
  %r2741 = load i64, ptr %t2733
  %r2742 = load i64, ptr %t2740
  %r2743 = call i64 @rt_wadd(i64 %r2741, i64 %r2742, i64 7)
  store i64 %r2743, ptr %t2744
  %r2745 = load i64, ptr %t2744
  %r2746 = call i64 @rt_poke8(i64 %r2732,i64 %r2745)
  store i64 %r2746, ptr %t2747
  %r2748 = load i64, ptr %t2637
  store i64 %r2748, ptr %t2749
  store i64 1, ptr %t2750
  %r2751 = load i64, ptr %t2749
  %r2752 = load i64, ptr %t2750
  %r2753 = call i64 @rt_wadd(i64 %r2751, i64 %r2752, i64 7)
  store i64 %r2753, ptr %t2754
  %r2755 = load i64, ptr %t2754
  store i64 128, ptr %t2756
  %r2757 = load i64, ptr %t2530
  store i64 %r2757, ptr %t2758
  store i64 4096, ptr %t2759
  %r2760 = load i64, ptr %t2758
  %r2761 = load i64, ptr %t2759
  %r2762 = call i64 @rt_wquotient(i64 %r2760, i64 %r2761, i64 7)
  store i64 %r2762, ptr %t2763
  store i64 64, ptr %t2764
  %r2765 = load i64, ptr %t2763
  %r2766 = load i64, ptr %t2764
  %r2767 = call i64 @rt_wremainder(i64 %r2765, i64 %r2766, i64 7)
  store i64 %r2767, ptr %t2768
  %r2769 = load i64, ptr %t2756
  %r2770 = load i64, ptr %t2768
  %r2771 = call i64 @rt_wadd(i64 %r2769, i64 %r2770, i64 7)
  store i64 %r2771, ptr %t2772
  %r2773 = load i64, ptr %t2772
  %r2774 = call i64 @rt_poke8(i64 %r2755,i64 %r2773)
  store i64 %r2774, ptr %t2775
  %r2776 = load i64, ptr %t2637
  store i64 %r2776, ptr %t2777
  store i64 2, ptr %t2778
  %r2779 = load i64, ptr %t2777
  %r2780 = load i64, ptr %t2778
  %r2781 = call i64 @rt_wadd(i64 %r2779, i64 %r2780, i64 7)
  store i64 %r2781, ptr %t2782
  %r2783 = load i64, ptr %t2782
  store i64 128, ptr %t2784
  %r2785 = load i64, ptr %t2530
  store i64 %r2785, ptr %t2786
  store i64 64, ptr %t2787
  %r2788 = load i64, ptr %t2786
  %r2789 = load i64, ptr %t2787
  %r2790 = call i64 @rt_wquotient(i64 %r2788, i64 %r2789, i64 7)
  store i64 %r2790, ptr %t2791
  store i64 64, ptr %t2792
  %r2793 = load i64, ptr %t2791
  %r2794 = load i64, ptr %t2792
  %r2795 = call i64 @rt_wremainder(i64 %r2793, i64 %r2794, i64 7)
  store i64 %r2795, ptr %t2796
  %r2797 = load i64, ptr %t2784
  %r2798 = load i64, ptr %t2796
  %r2799 = call i64 @rt_wadd(i64 %r2797, i64 %r2798, i64 7)
  store i64 %r2799, ptr %t2800
  %r2801 = load i64, ptr %t2800
  %r2802 = call i64 @rt_poke8(i64 %r2783,i64 %r2801)
  store i64 %r2802, ptr %t2803
  store i64 0, ptr %t2680
  br label %L2683
L2683:
  %r2804 = load i64, ptr %t2680
  store i64 %r2804, ptr %t2648
  br label %L2651
L2651:
  %r2805 = load i64, ptr %t2637
  store i64 %r2805, ptr %t2806
  %r2807 = load i64, ptr %t2605
  store i64 %r2807, ptr %t2808
  %r2809 = load i64, ptr %t2806
  %r2810 = load i64, ptr %t2808
  %r2811 = call i64 @rt_wadd(i64 %r2809, i64 %r2810, i64 7)
  store i64 %r2811, ptr %t2812
  store i64 1, ptr %t2813
  %r2814 = load i64, ptr %t2812
  %r2815 = load i64, ptr %t2813
  %r2816 = call i64 @rt_wsub(i64 %r2814, i64 %r2815, i64 7)
  store i64 %r2816, ptr %t2817
  %r2818 = load i64, ptr %t2817
  store i64 128, ptr %t2819
  %r2820 = load i64, ptr %t2530
  store i64 %r2820, ptr %t2821
  store i64 64, ptr %t2822
  %r2823 = load i64, ptr %t2821
  %r2824 = load i64, ptr %t2822
  %r2825 = call i64 @rt_wremainder(i64 %r2823, i64 %r2824, i64 7)
  store i64 %r2825, ptr %t2826
  %r2827 = load i64, ptr %t2819
  %r2828 = load i64, ptr %t2826
  %r2829 = call i64 @rt_wadd(i64 %r2827, i64 %r2828, i64 7)
  store i64 %r2829, ptr %t2830
  %r2831 = load i64, ptr %t2830
  %r2832 = call i64 @rt_poke8(i64 %r2818,i64 %r2831)
  store i64 %r2832, ptr %t2833
  %r2834 = load i64, ptr %t2561
  store i64 %r2834, ptr %t2835
  %r2836 = load i64, ptr %t2835
  %r2837 = load i64, ptr %t2568
  store i64 %r2837, ptr %t2838
  %r2839 = load i64, ptr %t2605
  store i64 %r2839, ptr %t2840
  %r2841 = load i64, ptr %t2838
  %r2842 = load i64, ptr %t2840
  %r2843 = call i64 @rt_wadd(i64 %r2841, i64 %r2842, i64 7)
  store i64 %r2843, ptr %t2844
  %r2845 = load i64, ptr %t2844
  %r2846 = call i64 @rt_poke(i64 %r2836,i64 %r2845)
  store i64 %r2846, ptr %t2847
  store i64 0, ptr %t2848
  %r2849 = load i64, ptr %t2848
  ret i64 %r2849
}
define i64 @rt_str_len(i64 %a89) {
entry:
  %t2850 = alloca i64
  %t2852 = alloca i64
  %t2855 = alloca i64
  %t2858 = alloca i64
  store i64 %a89, ptr %t2850
  %r2851 = load i64, ptr %t2850
  store i64 %r2851, ptr %t2852
  %r2853 = load i64, ptr %t2852
  %r2854 = call i64 @rt_sv_obj(i64 %r2853)
  store i64 %r2854, ptr %t2855
  %r2856 = load i64, ptr %t2855
  %r2857 = call i64 @rt_peek(i64 %r2856)
  store i64 %r2857, ptr %t2858
  %r2859 = load i64, ptr %t2858
  ret i64 %r2859
}
define i64 @rt_str_cstr(i64 %a90) {
entry:
  %t2860 = alloca i64
  %t2862 = alloca i64
  %t2865 = alloca i64
  %t2867 = alloca i64
  %t2869 = alloca i64
  %t2872 = alloca i64
  %t2875 = alloca i64
  %t2876 = alloca i64
  %t2880 = alloca i64
  %t2883 = alloca i64
  %t2885 = alloca i64
  %t2887 = alloca i64
  %t2890 = alloca i64
  %t2893 = alloca i64
  %t2895 = alloca i64
  %t2898 = alloca i64
  %t2902 = alloca i64
  %t2904 = alloca i64
  %t2907 = alloca i64
  %t2909 = alloca i64
  %t2911 = alloca i64
  %t2914 = alloca i64
  %t2917 = alloca i64
  store i64 %a90, ptr %t2860
  %r2861 = load i64, ptr %t2860
  store i64 %r2861, ptr %t2862
  %r2863 = load i64, ptr %t2862
  %r2864 = call i64 @rt_sv_obj(i64 %r2863)
  store i64 %r2864, ptr %t2865
  %r2866 = load i64, ptr %t2865
  store i64 %r2866, ptr %t2867
  %r2868 = load i64, ptr %t2867
  store i64 %r2868, ptr %t2869
  %r2870 = load i64, ptr %t2869
  %r2871 = load i64, ptr %t2867
  store i64 %r2871, ptr %t2872
  %r2873 = load i64, ptr %t2872
  %r2874 = call i64 @rt_peek(i64 %r2873)
  store i64 %r2874, ptr %t2875
  store i64 1, ptr %t2876
  %r2877 = load i64, ptr %t2875
  %r2878 = load i64, ptr %t2876
  %r2879 = call i64 @rt_wadd(i64 %r2877, i64 %r2878, i64 7)
  store i64 %r2879, ptr %t2880
  %r2881 = load i64, ptr %t2880
  %r2882 = call i64 @rt_s_reserve(i64 %r2870,i64 %r2881)
  store i64 %r2882, ptr %t2883
  %r2884 = load i64, ptr %t2867
  store i64 %r2884, ptr %t2885
  %r2886 = load i64, ptr %t2885
  store i64 2, ptr %t2887
  %r2888 = load i64, ptr %t2887
  %r2889 = call i64 @rt_at(i64 %r2886,i64 %r2888)
  store i64 %r2889, ptr %t2890
  %r2891 = load i64, ptr %t2890
  %r2892 = call i64 @rt_peek(i64 %r2891)
  store i64 %r2892, ptr %t2893
  %r2894 = load i64, ptr %t2867
  store i64 %r2894, ptr %t2895
  %r2896 = load i64, ptr %t2895
  %r2897 = call i64 @rt_peek(i64 %r2896)
  store i64 %r2897, ptr %t2898
  %r2899 = load i64, ptr %t2893
  %r2900 = load i64, ptr %t2898
  %r2901 = call i64 @rt_wadd(i64 %r2899, i64 %r2900, i64 7)
  store i64 %r2901, ptr %t2902
  %r2903 = load i64, ptr %t2902
  store i64 0, ptr %t2904
  %r2905 = load i64, ptr %t2904
  %r2906 = call i64 @rt_poke8(i64 %r2903,i64 %r2905)
  store i64 %r2906, ptr %t2907
  %r2908 = load i64, ptr %t2867
  store i64 %r2908, ptr %t2909
  %r2910 = load i64, ptr %t2909
  store i64 2, ptr %t2911
  %r2912 = load i64, ptr %t2911
  %r2913 = call i64 @rt_at(i64 %r2910,i64 %r2912)
  store i64 %r2913, ptr %t2914
  %r2915 = load i64, ptr %t2914
  %r2916 = call i64 @rt_peek(i64 %r2915)
  store i64 %r2916, ptr %t2917
  %r2918 = load i64, ptr %t2917
  ret i64 %r2918
}
define i64 @rt_s_append(i64 %a91,i64 %a92,i64 %a93) {
entry:
  %t2919 = alloca i64
  %t2920 = alloca i64
  %t2921 = alloca i64
  %t2923 = alloca i64
  %t2926 = alloca i64
  %t2928 = alloca i64
  %t2930 = alloca i64
  %t2933 = alloca i64
  %t2935 = alloca i64
  %t2937 = alloca i64
  %t2938 = alloca i64
  %t2943 = alloca i64
  %t2951 = alloca i64
  %t2954 = alloca i64
  %t2956 = alloca i64
  %t2960 = alloca i64
  %t2963 = alloca i64
  %t2965 = alloca i64
  %t2967 = alloca i64
  %t2970 = alloca i64
  %t2973 = alloca i64
  %t2975 = alloca i64
  %t2979 = alloca i64
  %t2982 = alloca i64
  %t2985 = alloca i64
  %t2991 = alloca i64
  %t2946 = alloca i64
  %t2993 = alloca i64
  %t2996 = alloca i64
  %t2998 = alloca i64
  %t3002 = alloca i64
  %t3005 = alloca i64
  store i64 %a91, ptr %t2919
  store i64 %a92, ptr %t2920
  store i64 %a93, ptr %t2921
  %r2922 = load i64, ptr %t2919
  store i64 %r2922, ptr %t2923
  %r2924 = load i64, ptr %t2923
  %r2925 = call i64 @rt_sv_obj(i64 %r2924)
  store i64 %r2925, ptr %t2926
  %r2927 = load i64, ptr %t2926
  store i64 %r2927, ptr %t2928
  %r2929 = load i64, ptr %t2928
  store i64 %r2929, ptr %t2930
  %r2931 = load i64, ptr %t2930
  %r2932 = call i64 @rt_peek(i64 %r2931)
  store i64 %r2932, ptr %t2933
  %r2934 = load i64, ptr %t2933
  store i64 %r2934, ptr %t2935
  %r2936 = load i64, ptr %t2921
  store i64 %r2936, ptr %t2937
  store i64 0, ptr %t2938
  %r2939 = load i64, ptr %t2937
  %r2940 = load i64, ptr %t2938
  %r2941 = icmp sgt i64 %r2939, %r2940
  %r2942 = zext i1 %r2941 to i64
  store i64 %r2942, ptr %t2943
  %r2944 = load i64, ptr %t2943
  %r2945 = icmp ne i64 %r2944, 0
  store i64 zeroinitializer, ptr %t2946
  br i1 %r2945, label %L2947, label %L2949
L2947:
  %r2950 = load i64, ptr %t2928
  store i64 %r2950, ptr %t2951
  %r2952 = load i64, ptr %t2951
  %r2953 = load i64, ptr %t2935
  store i64 %r2953, ptr %t2954
  %r2955 = load i64, ptr %t2921
  store i64 %r2955, ptr %t2956
  %r2957 = load i64, ptr %t2954
  %r2958 = load i64, ptr %t2956
  %r2959 = call i64 @rt_wadd(i64 %r2957, i64 %r2958, i64 7)
  store i64 %r2959, ptr %t2960
  %r2961 = load i64, ptr %t2960
  %r2962 = call i64 @rt_s_reserve(i64 %r2952,i64 %r2961)
  store i64 %r2962, ptr %t2963
  %r2964 = load i64, ptr %t2928
  store i64 %r2964, ptr %t2965
  %r2966 = load i64, ptr %t2965
  store i64 2, ptr %t2967
  %r2968 = load i64, ptr %t2967
  %r2969 = call i64 @rt_at(i64 %r2966,i64 %r2968)
  store i64 %r2969, ptr %t2970
  %r2971 = load i64, ptr %t2970
  %r2972 = call i64 @rt_peek(i64 %r2971)
  store i64 %r2972, ptr %t2973
  %r2974 = load i64, ptr %t2935
  store i64 %r2974, ptr %t2975
  %r2976 = load i64, ptr %t2973
  %r2977 = load i64, ptr %t2975
  %r2978 = call i64 @rt_wadd(i64 %r2976, i64 %r2977, i64 7)
  store i64 %r2978, ptr %t2979
  %r2980 = load i64, ptr %t2979
  %r2981 = load i64, ptr %t2920
  store i64 %r2981, ptr %t2982
  %r2983 = load i64, ptr %t2982
  %r2984 = load i64, ptr %t2921
  store i64 %r2984, ptr %t2985
  %r2986 = load i64, ptr %t2985
  %r2987 = load i64, ptr %t2979
  %r2988 = load i64, ptr %t2982
  %r2989 = load i64, ptr %t2985
  %r2990 = call i64 @memcpy(i64 %r2987, i64 %r2988, i64 %r2989)
  store i64 %r2990, ptr %t2991
  store i64 0, ptr %t2946
  br label %L2949
L2949:
  %r2992 = load i64, ptr %t2928
  store i64 %r2992, ptr %t2993
  %r2994 = load i64, ptr %t2993
  %r2995 = load i64, ptr %t2935
  store i64 %r2995, ptr %t2996
  %r2997 = load i64, ptr %t2921
  store i64 %r2997, ptr %t2998
  %r2999 = load i64, ptr %t2996
  %r3000 = load i64, ptr %t2998
  %r3001 = call i64 @rt_wadd(i64 %r2999, i64 %r3000, i64 7)
  store i64 %r3001, ptr %t3002
  %r3003 = load i64, ptr %t3002
  %r3004 = call i64 @rt_poke(i64 %r2994,i64 %r3003)
  store i64 %r3004, ptr %t3005
  ret i64 0
}
define i64 @rt_str_push_bytes(i64 %a94,i64 %a95,i64 %a96) {
entry:
  %t3006 = alloca i64
  %t3007 = alloca i64
  %t3008 = alloca i64
  %t3010 = alloca i64
  %t3011 = alloca i64
  %t3016 = alloca i64
  %t3024 = alloca i64
  %t3019 = alloca i64
  %t3026 = alloca i64
  %t3029 = alloca i64
  %t3032 = alloca i64
  %t3035 = alloca i64
  %t3036 = alloca i64
  store i64 %a94, ptr %t3006
  store i64 %a95, ptr %t3007
  store i64 %a96, ptr %t3008
  %r3009 = load i64, ptr %t3008
  store i64 %r3009, ptr %t3010
  store i64 0, ptr %t3011
  %r3012 = load i64, ptr %t3010
  %r3013 = load i64, ptr %t3011
  %r3014 = icmp slt i64 %r3012, %r3013
  %r3015 = zext i1 %r3014 to i64
  store i64 %r3015, ptr %t3016
  %r3017 = load i64, ptr %t3016
  %r3018 = icmp ne i64 %r3017, 0
  store i64 zeroinitializer, ptr %t3019
  br i1 %r3018, label %L3020, label %L3022
L3020:
  %r3023 = call i64 @rt_sv_fail()
  store i64 %r3023, ptr %t3024
  store i64 0, ptr %t3019
  br label %L3022
L3022:
  %r3025 = load i64, ptr %t3006
  store i64 %r3025, ptr %t3026
  %r3027 = load i64, ptr %t3026
  %r3028 = load i64, ptr %t3007
  store i64 %r3028, ptr %t3029
  %r3030 = load i64, ptr %t3029
  %r3031 = load i64, ptr %t3008
  store i64 %r3031, ptr %t3032
  %r3033 = load i64, ptr %t3032
  %r3034 = call i64 @rt_s_append(i64 %r3027,i64 %r3030,i64 %r3033)
  store i64 %r3034, ptr %t3035
  store i64 0, ptr %t3036
  %r3037 = load i64, ptr %t3036
  ret i64 %r3037
}
define i64 @rt_str_push_handle(i64 %a97,i64 %a98) {
entry:
  %t3038 = alloca i64
  %t3039 = alloca i64
  %t3041 = alloca i64
  %t3044 = alloca i64
  %t3047 = alloca i64
  %t3049 = alloca i64
  %t3051 = alloca i64
  %t3054 = alloca i64
  %t3056 = alloca i64
  %t3058 = alloca i64
  %t3061 = alloca i64
  %t3063 = alloca i64
  %t3065 = alloca i64
  %t3066 = alloca i64
  %t3071 = alloca i64
  %t3079 = alloca i64
  %t3082 = alloca i64
  %t3084 = alloca i64
  %t3088 = alloca i64
  %t3091 = alloca i64
  %t3093 = alloca i64
  %t3095 = alloca i64
  %t3098 = alloca i64
  %t3101 = alloca i64
  %t3103 = alloca i64
  %t3107 = alloca i64
  %t3110 = alloca i64
  %t3113 = alloca i64
  %t3115 = alloca i64
  %t3118 = alloca i64
  %t3121 = alloca i64
  %t3124 = alloca i64
  %t3130 = alloca i64
  %t3074 = alloca i64
  %t3132 = alloca i64
  %t3135 = alloca i64
  %t3137 = alloca i64
  %t3141 = alloca i64
  %t3144 = alloca i64
  %t3145 = alloca i64
  store i64 %a97, ptr %t3038
  store i64 %a98, ptr %t3039
  %r3040 = load i64, ptr %t3039
  store i64 %r3040, ptr %t3041
  %r3042 = load i64, ptr %t3041
  %r3043 = call i64 @rt_sv_obj(i64 %r3042)
  store i64 %r3043, ptr %t3044
  %r3045 = load i64, ptr %t3044
  %r3046 = call i64 @rt_peek(i64 %r3045)
  store i64 %r3046, ptr %t3047
  %r3048 = load i64, ptr %t3047
  store i64 %r3048, ptr %t3049
  %r3050 = load i64, ptr %t3038
  store i64 %r3050, ptr %t3051
  %r3052 = load i64, ptr %t3051
  %r3053 = call i64 @rt_sv_obj(i64 %r3052)
  store i64 %r3053, ptr %t3054
  %r3055 = load i64, ptr %t3054
  store i64 %r3055, ptr %t3056
  %r3057 = load i64, ptr %t3056
  store i64 %r3057, ptr %t3058
  %r3059 = load i64, ptr %t3058
  %r3060 = call i64 @rt_peek(i64 %r3059)
  store i64 %r3060, ptr %t3061
  %r3062 = load i64, ptr %t3061
  store i64 %r3062, ptr %t3063
  %r3064 = load i64, ptr %t3049
  store i64 %r3064, ptr %t3065
  store i64 0, ptr %t3066
  %r3067 = load i64, ptr %t3065
  %r3068 = load i64, ptr %t3066
  %r3069 = icmp sgt i64 %r3067, %r3068
  %r3070 = zext i1 %r3069 to i64
  store i64 %r3070, ptr %t3071
  %r3072 = load i64, ptr %t3071
  %r3073 = icmp ne i64 %r3072, 0
  store i64 zeroinitializer, ptr %t3074
  br i1 %r3073, label %L3075, label %L3077
L3075:
  %r3078 = load i64, ptr %t3056
  store i64 %r3078, ptr %t3079
  %r3080 = load i64, ptr %t3079
  %r3081 = load i64, ptr %t3063
  store i64 %r3081, ptr %t3082
  %r3083 = load i64, ptr %t3049
  store i64 %r3083, ptr %t3084
  %r3085 = load i64, ptr %t3082
  %r3086 = load i64, ptr %t3084
  %r3087 = call i64 @rt_wadd(i64 %r3085, i64 %r3086, i64 7)
  store i64 %r3087, ptr %t3088
  %r3089 = load i64, ptr %t3088
  %r3090 = call i64 @rt_s_reserve(i64 %r3080,i64 %r3089)
  store i64 %r3090, ptr %t3091
  %r3092 = load i64, ptr %t3056
  store i64 %r3092, ptr %t3093
  %r3094 = load i64, ptr %t3093
  store i64 2, ptr %t3095
  %r3096 = load i64, ptr %t3095
  %r3097 = call i64 @rt_at(i64 %r3094,i64 %r3096)
  store i64 %r3097, ptr %t3098
  %r3099 = load i64, ptr %t3098
  %r3100 = call i64 @rt_peek(i64 %r3099)
  store i64 %r3100, ptr %t3101
  %r3102 = load i64, ptr %t3063
  store i64 %r3102, ptr %t3103
  %r3104 = load i64, ptr %t3101
  %r3105 = load i64, ptr %t3103
  %r3106 = call i64 @rt_wadd(i64 %r3104, i64 %r3105, i64 7)
  store i64 %r3106, ptr %t3107
  %r3108 = load i64, ptr %t3107
  %r3109 = load i64, ptr %t3039
  store i64 %r3109, ptr %t3110
  %r3111 = load i64, ptr %t3110
  %r3112 = call i64 @rt_sv_obj(i64 %r3111)
  store i64 %r3112, ptr %t3113
  %r3114 = load i64, ptr %t3113
  store i64 2, ptr %t3115
  %r3116 = load i64, ptr %t3115
  %r3117 = call i64 @rt_at(i64 %r3114,i64 %r3116)
  store i64 %r3117, ptr %t3118
  %r3119 = load i64, ptr %t3118
  %r3120 = call i64 @rt_peek(i64 %r3119)
  store i64 %r3120, ptr %t3121
  %r3122 = load i64, ptr %t3121
  %r3123 = load i64, ptr %t3049
  store i64 %r3123, ptr %t3124
  %r3125 = load i64, ptr %t3124
  %r3126 = load i64, ptr %t3107
  %r3127 = load i64, ptr %t3121
  %r3128 = load i64, ptr %t3124
  %r3129 = call i64 @memcpy(i64 %r3126, i64 %r3127, i64 %r3128)
  store i64 %r3129, ptr %t3130
  store i64 0, ptr %t3074
  br label %L3077
L3077:
  %r3131 = load i64, ptr %t3056
  store i64 %r3131, ptr %t3132
  %r3133 = load i64, ptr %t3132
  %r3134 = load i64, ptr %t3063
  store i64 %r3134, ptr %t3135
  %r3136 = load i64, ptr %t3049
  store i64 %r3136, ptr %t3137
  %r3138 = load i64, ptr %t3135
  %r3139 = load i64, ptr %t3137
  %r3140 = call i64 @rt_wadd(i64 %r3138, i64 %r3139, i64 7)
  store i64 %r3140, ptr %t3141
  %r3142 = load i64, ptr %t3141
  %r3143 = call i64 @rt_poke(i64 %r3133,i64 %r3142)
  store i64 %r3143, ptr %t3144
  store i64 0, ptr %t3145
  %r3146 = load i64, ptr %t3145
  ret i64 %r3146
}
define i64 @rt_str_push_cstr(i64 %a99,i64 %a100) {
entry:
  %t3147 = alloca i64
  %t3148 = alloca i64
  %t3149 = alloca i64
  %t3151 = alloca i64
  %t3156 = alloca i64
  %t3158 = alloca i64
  %t3162 = alloca i64
  %t3165 = alloca i64
  %t3166 = alloca i64
  %t3171 = alloca i64
  %t3174 = alloca i64
  %t3178 = alloca i64
  %t3181 = alloca i64
  %t3184 = alloca i64
  %t3187 = alloca i64
  %t3190 = alloca i64
  %t3191 = alloca i64
  store i64 %a99, ptr %t3147
  store i64 %a100, ptr %t3148
  store i64 0, ptr %t3149
  %r3150 = load i64, ptr %t3149
  store i64 %r3150, ptr %t3151
  br label %L3152
L3152:
  %r3155 = load i64, ptr %t3148
  store i64 %r3155, ptr %t3156
  %r3157 = load i64, ptr %t3151
  store i64 %r3157, ptr %t3158
  %r3159 = load i64, ptr %t3156
  %r3160 = load i64, ptr %t3158
  %r3161 = call i64 @rt_wadd(i64 %r3159, i64 %r3160, i64 7)
  store i64 %r3161, ptr %t3162
  %r3163 = load i64, ptr %t3162
  %r3164 = call i64 @rt_peek8(i64 %r3163)
  store i64 %r3164, ptr %t3165
  store i64 0, ptr %t3166
  %r3167 = load i64, ptr %t3165
  %r3168 = load i64, ptr %t3166
  %r3169 = icmp ne i64 %r3167, %r3168
  %r3170 = zext i1 %r3169 to i64
  store i64 %r3170, ptr %t3171
  %r3172 = load i64, ptr %t3171
  %r3173 = icmp ne i64 %r3172, 0
  br i1 %r3173, label %L3153, label %L3154
L3153:
  store i64 1, ptr %t3174
  %r3175 = load i64, ptr %t3151
  %r3176 = load i64, ptr %t3174
  %r3177 = call i64 @rt_wadd(i64 %r3175, i64 %r3176, i64 7)
  store i64 %r3177, ptr %t3178
  %r3179 = load i64, ptr %t3178
  store i64 %r3179, ptr %t3151
  br label %L3152
L3154:
  %r3180 = load i64, ptr %t3147
  store i64 %r3180, ptr %t3181
  %r3182 = load i64, ptr %t3181
  %r3183 = load i64, ptr %t3148
  store i64 %r3183, ptr %t3184
  %r3185 = load i64, ptr %t3184
  %r3186 = load i64, ptr %t3151
  store i64 %r3186, ptr %t3187
  %r3188 = load i64, ptr %t3187
  %r3189 = call i64 @rt_s_append(i64 %r3182,i64 %r3185,i64 %r3188)
  store i64 %r3189, ptr %t3190
  store i64 0, ptr %t3191
  %r3192 = load i64, ptr %t3191
  ret i64 %r3192
}
define i64 @rt_decimal_digits(i64 %a101) {
entry:
  %t3193 = alloca i64
  %t3195 = alloca i64
  %t3196 = alloca i64
  %t3201 = alloca i64
  %t3209 = alloca i64
  %t3210 = alloca i64
  %t3215 = alloca i64
  %t3223 = alloca i64
  %t3224 = alloca i64
  %t3229 = alloca i64
  %t3236 = alloca i64
  %t3232 = alloca i64
  %t3240 = alloca i64
  %t3241 = alloca i64
  %t3246 = alloca i64
  %t3253 = alloca i64
  %t3249 = alloca i64
  %t3257 = alloca i64
  %t3258 = alloca i64
  %t3263 = alloca i64
  %t3270 = alloca i64
  %t3266 = alloca i64
  %t3274 = alloca i64
  %t3275 = alloca i64
  %t3280 = alloca i64
  %t3287 = alloca i64
  %t3283 = alloca i64
  %t3290 = alloca i64
  %t3218 = alloca i64
  %t3294 = alloca i64
  %t3295 = alloca i64
  %t3300 = alloca i64
  %t3307 = alloca i64
  %t3303 = alloca i64
  %t3311 = alloca i64
  %t3312 = alloca i64
  %t3317 = alloca i64
  %t3324 = alloca i64
  %t3320 = alloca i64
  %t3328 = alloca i64
  %t3329 = alloca i64
  %t3334 = alloca i64
  %t3341 = alloca i64
  %t3337 = alloca i64
  %t3345 = alloca i64
  %t3346 = alloca i64
  %t3351 = alloca i64
  %t3358 = alloca i64
  %t3354 = alloca i64
  %t3361 = alloca i64
  %t3204 = alloca i64
  %t3365 = alloca i64
  %t3366 = alloca i64
  %t3371 = alloca i64
  %t3379 = alloca i64
  %t3380 = alloca i64
  %t3385 = alloca i64
  %t3392 = alloca i64
  %t3388 = alloca i64
  %t3396 = alloca i64
  %t3397 = alloca i64
  %t3402 = alloca i64
  %t3409 = alloca i64
  %t3405 = alloca i64
  %t3413 = alloca i64
  %t3414 = alloca i64
  %t3419 = alloca i64
  %t3426 = alloca i64
  %t3422 = alloca i64
  %t3430 = alloca i64
  %t3431 = alloca i64
  %t3436 = alloca i64
  %t3443 = alloca i64
  %t3439 = alloca i64
  %t3446 = alloca i64
  %t3374 = alloca i64
  %t3450 = alloca i64
  %t3451 = alloca i64
  %t3456 = alloca i64
  %t3463 = alloca i64
  %t3459 = alloca i64
  %t3467 = alloca i64
  %t3468 = alloca i64
  %t3473 = alloca i64
  %t3480 = alloca i64
  %t3476 = alloca i64
  %t3484 = alloca i64
  %t3485 = alloca i64
  %t3490 = alloca i64
  %t3497 = alloca i64
  %t3493 = alloca i64
  %t3500 = alloca i64
  store i64 %a101, ptr %t3193
  %r3194 = load i64, ptr %t3193
  store i64 %r3194, ptr %t3195
  store i64 -10000000000, ptr %t3196
  %r3197 = load i64, ptr %t3195
  %r3198 = load i64, ptr %t3196
  %r3199 = icmp sgt i64 %r3197, %r3198
  %r3200 = zext i1 %r3199 to i64
  store i64 %r3200, ptr %t3201
  %r3202 = load i64, ptr %t3201
  %r3203 = icmp ne i64 %r3202, 0
  store i64 zeroinitializer, ptr %t3204
  br i1 %r3203, label %L3205, label %L3207
L3205:
  %r3208 = load i64, ptr %t3193
  store i64 %r3208, ptr %t3209
  store i64 -100000, ptr %t3210
  %r3211 = load i64, ptr %t3209
  %r3212 = load i64, ptr %t3210
  %r3213 = icmp sgt i64 %r3211, %r3212
  %r3214 = zext i1 %r3213 to i64
  store i64 %r3214, ptr %t3215
  %r3216 = load i64, ptr %t3215
  %r3217 = icmp ne i64 %r3216, 0
  store i64 zeroinitializer, ptr %t3218
  br i1 %r3217, label %L3219, label %L3221
L3219:
  %r3222 = load i64, ptr %t3193
  store i64 %r3222, ptr %t3223
  store i64 -10, ptr %t3224
  %r3225 = load i64, ptr %t3223
  %r3226 = load i64, ptr %t3224
  %r3227 = icmp sgt i64 %r3225, %r3226
  %r3228 = zext i1 %r3227 to i64
  store i64 %r3228, ptr %t3229
  %r3230 = load i64, ptr %t3229
  %r3231 = icmp ne i64 %r3230, 0
  store i64 zeroinitializer, ptr %t3232
  br i1 %r3231, label %L3233, label %L3235
L3233:
  store i64 1, ptr %t3236
  %r3237 = load i64, ptr %t3236
  ret i64 %r3237
L3238:
  store i64 0, ptr %t3232
  br label %L3235
L3235:
  %r3239 = load i64, ptr %t3193
  store i64 %r3239, ptr %t3240
  store i64 -100, ptr %t3241
  %r3242 = load i64, ptr %t3240
  %r3243 = load i64, ptr %t3241
  %r3244 = icmp sgt i64 %r3242, %r3243
  %r3245 = zext i1 %r3244 to i64
  store i64 %r3245, ptr %t3246
  %r3247 = load i64, ptr %t3246
  %r3248 = icmp ne i64 %r3247, 0
  store i64 zeroinitializer, ptr %t3249
  br i1 %r3248, label %L3250, label %L3252
L3250:
  store i64 2, ptr %t3253
  %r3254 = load i64, ptr %t3253
  ret i64 %r3254
L3255:
  store i64 0, ptr %t3249
  br label %L3252
L3252:
  %r3256 = load i64, ptr %t3193
  store i64 %r3256, ptr %t3257
  store i64 -1000, ptr %t3258
  %r3259 = load i64, ptr %t3257
  %r3260 = load i64, ptr %t3258
  %r3261 = icmp sgt i64 %r3259, %r3260
  %r3262 = zext i1 %r3261 to i64
  store i64 %r3262, ptr %t3263
  %r3264 = load i64, ptr %t3263
  %r3265 = icmp ne i64 %r3264, 0
  store i64 zeroinitializer, ptr %t3266
  br i1 %r3265, label %L3267, label %L3269
L3267:
  store i64 3, ptr %t3270
  %r3271 = load i64, ptr %t3270
  ret i64 %r3271
L3272:
  store i64 0, ptr %t3266
  br label %L3269
L3269:
  %r3273 = load i64, ptr %t3193
  store i64 %r3273, ptr %t3274
  store i64 -10000, ptr %t3275
  %r3276 = load i64, ptr %t3274
  %r3277 = load i64, ptr %t3275
  %r3278 = icmp sgt i64 %r3276, %r3277
  %r3279 = zext i1 %r3278 to i64
  store i64 %r3279, ptr %t3280
  %r3281 = load i64, ptr %t3280
  %r3282 = icmp ne i64 %r3281, 0
  store i64 zeroinitializer, ptr %t3283
  br i1 %r3282, label %L3284, label %L3286
L3284:
  store i64 4, ptr %t3287
  %r3288 = load i64, ptr %t3287
  ret i64 %r3288
L3289:
  store i64 0, ptr %t3283
  br label %L3286
L3286:
  store i64 5, ptr %t3290
  %r3291 = load i64, ptr %t3290
  ret i64 %r3291
L3292:
  store i64 0, ptr %t3218
  br label %L3221
L3221:
  %r3293 = load i64, ptr %t3193
  store i64 %r3293, ptr %t3294
  store i64 -1000000, ptr %t3295
  %r3296 = load i64, ptr %t3294
  %r3297 = load i64, ptr %t3295
  %r3298 = icmp sgt i64 %r3296, %r3297
  %r3299 = zext i1 %r3298 to i64
  store i64 %r3299, ptr %t3300
  %r3301 = load i64, ptr %t3300
  %r3302 = icmp ne i64 %r3301, 0
  store i64 zeroinitializer, ptr %t3303
  br i1 %r3302, label %L3304, label %L3306
L3304:
  store i64 6, ptr %t3307
  %r3308 = load i64, ptr %t3307
  ret i64 %r3308
L3309:
  store i64 0, ptr %t3303
  br label %L3306
L3306:
  %r3310 = load i64, ptr %t3193
  store i64 %r3310, ptr %t3311
  store i64 -10000000, ptr %t3312
  %r3313 = load i64, ptr %t3311
  %r3314 = load i64, ptr %t3312
  %r3315 = icmp sgt i64 %r3313, %r3314
  %r3316 = zext i1 %r3315 to i64
  store i64 %r3316, ptr %t3317
  %r3318 = load i64, ptr %t3317
  %r3319 = icmp ne i64 %r3318, 0
  store i64 zeroinitializer, ptr %t3320
  br i1 %r3319, label %L3321, label %L3323
L3321:
  store i64 7, ptr %t3324
  %r3325 = load i64, ptr %t3324
  ret i64 %r3325
L3326:
  store i64 0, ptr %t3320
  br label %L3323
L3323:
  %r3327 = load i64, ptr %t3193
  store i64 %r3327, ptr %t3328
  store i64 -100000000, ptr %t3329
  %r3330 = load i64, ptr %t3328
  %r3331 = load i64, ptr %t3329
  %r3332 = icmp sgt i64 %r3330, %r3331
  %r3333 = zext i1 %r3332 to i64
  store i64 %r3333, ptr %t3334
  %r3335 = load i64, ptr %t3334
  %r3336 = icmp ne i64 %r3335, 0
  store i64 zeroinitializer, ptr %t3337
  br i1 %r3336, label %L3338, label %L3340
L3338:
  store i64 8, ptr %t3341
  %r3342 = load i64, ptr %t3341
  ret i64 %r3342
L3343:
  store i64 0, ptr %t3337
  br label %L3340
L3340:
  %r3344 = load i64, ptr %t3193
  store i64 %r3344, ptr %t3345
  store i64 -1000000000, ptr %t3346
  %r3347 = load i64, ptr %t3345
  %r3348 = load i64, ptr %t3346
  %r3349 = icmp sgt i64 %r3347, %r3348
  %r3350 = zext i1 %r3349 to i64
  store i64 %r3350, ptr %t3351
  %r3352 = load i64, ptr %t3351
  %r3353 = icmp ne i64 %r3352, 0
  store i64 zeroinitializer, ptr %t3354
  br i1 %r3353, label %L3355, label %L3357
L3355:
  store i64 9, ptr %t3358
  %r3359 = load i64, ptr %t3358
  ret i64 %r3359
L3360:
  store i64 0, ptr %t3354
  br label %L3357
L3357:
  store i64 10, ptr %t3361
  %r3362 = load i64, ptr %t3361
  ret i64 %r3362
L3363:
  store i64 0, ptr %t3204
  br label %L3207
L3207:
  %r3364 = load i64, ptr %t3193
  store i64 %r3364, ptr %t3365
  store i64 -1000000000000000, ptr %t3366
  %r3367 = load i64, ptr %t3365
  %r3368 = load i64, ptr %t3366
  %r3369 = icmp sgt i64 %r3367, %r3368
  %r3370 = zext i1 %r3369 to i64
  store i64 %r3370, ptr %t3371
  %r3372 = load i64, ptr %t3371
  %r3373 = icmp ne i64 %r3372, 0
  store i64 zeroinitializer, ptr %t3374
  br i1 %r3373, label %L3375, label %L3377
L3375:
  %r3378 = load i64, ptr %t3193
  store i64 %r3378, ptr %t3379
  store i64 -100000000000, ptr %t3380
  %r3381 = load i64, ptr %t3379
  %r3382 = load i64, ptr %t3380
  %r3383 = icmp sgt i64 %r3381, %r3382
  %r3384 = zext i1 %r3383 to i64
  store i64 %r3384, ptr %t3385
  %r3386 = load i64, ptr %t3385
  %r3387 = icmp ne i64 %r3386, 0
  store i64 zeroinitializer, ptr %t3388
  br i1 %r3387, label %L3389, label %L3391
L3389:
  store i64 11, ptr %t3392
  %r3393 = load i64, ptr %t3392
  ret i64 %r3393
L3394:
  store i64 0, ptr %t3388
  br label %L3391
L3391:
  %r3395 = load i64, ptr %t3193
  store i64 %r3395, ptr %t3396
  store i64 -1000000000000, ptr %t3397
  %r3398 = load i64, ptr %t3396
  %r3399 = load i64, ptr %t3397
  %r3400 = icmp sgt i64 %r3398, %r3399
  %r3401 = zext i1 %r3400 to i64
  store i64 %r3401, ptr %t3402
  %r3403 = load i64, ptr %t3402
  %r3404 = icmp ne i64 %r3403, 0
  store i64 zeroinitializer, ptr %t3405
  br i1 %r3404, label %L3406, label %L3408
L3406:
  store i64 12, ptr %t3409
  %r3410 = load i64, ptr %t3409
  ret i64 %r3410
L3411:
  store i64 0, ptr %t3405
  br label %L3408
L3408:
  %r3412 = load i64, ptr %t3193
  store i64 %r3412, ptr %t3413
  store i64 -10000000000000, ptr %t3414
  %r3415 = load i64, ptr %t3413
  %r3416 = load i64, ptr %t3414
  %r3417 = icmp sgt i64 %r3415, %r3416
  %r3418 = zext i1 %r3417 to i64
  store i64 %r3418, ptr %t3419
  %r3420 = load i64, ptr %t3419
  %r3421 = icmp ne i64 %r3420, 0
  store i64 zeroinitializer, ptr %t3422
  br i1 %r3421, label %L3423, label %L3425
L3423:
  store i64 13, ptr %t3426
  %r3427 = load i64, ptr %t3426
  ret i64 %r3427
L3428:
  store i64 0, ptr %t3422
  br label %L3425
L3425:
  %r3429 = load i64, ptr %t3193
  store i64 %r3429, ptr %t3430
  store i64 -100000000000000, ptr %t3431
  %r3432 = load i64, ptr %t3430
  %r3433 = load i64, ptr %t3431
  %r3434 = icmp sgt i64 %r3432, %r3433
  %r3435 = zext i1 %r3434 to i64
  store i64 %r3435, ptr %t3436
  %r3437 = load i64, ptr %t3436
  %r3438 = icmp ne i64 %r3437, 0
  store i64 zeroinitializer, ptr %t3439
  br i1 %r3438, label %L3440, label %L3442
L3440:
  store i64 14, ptr %t3443
  %r3444 = load i64, ptr %t3443
  ret i64 %r3444
L3445:
  store i64 0, ptr %t3439
  br label %L3442
L3442:
  store i64 15, ptr %t3446
  %r3447 = load i64, ptr %t3446
  ret i64 %r3447
L3448:
  store i64 0, ptr %t3374
  br label %L3377
L3377:
  %r3449 = load i64, ptr %t3193
  store i64 %r3449, ptr %t3450
  store i64 -10000000000000000, ptr %t3451
  %r3452 = load i64, ptr %t3450
  %r3453 = load i64, ptr %t3451
  %r3454 = icmp sgt i64 %r3452, %r3453
  %r3455 = zext i1 %r3454 to i64
  store i64 %r3455, ptr %t3456
  %r3457 = load i64, ptr %t3456
  %r3458 = icmp ne i64 %r3457, 0
  store i64 zeroinitializer, ptr %t3459
  br i1 %r3458, label %L3460, label %L3462
L3460:
  store i64 16, ptr %t3463
  %r3464 = load i64, ptr %t3463
  ret i64 %r3464
L3465:
  store i64 0, ptr %t3459
  br label %L3462
L3462:
  %r3466 = load i64, ptr %t3193
  store i64 %r3466, ptr %t3467
  store i64 -100000000000000000, ptr %t3468
  %r3469 = load i64, ptr %t3467
  %r3470 = load i64, ptr %t3468
  %r3471 = icmp sgt i64 %r3469, %r3470
  %r3472 = zext i1 %r3471 to i64
  store i64 %r3472, ptr %t3473
  %r3474 = load i64, ptr %t3473
  %r3475 = icmp ne i64 %r3474, 0
  store i64 zeroinitializer, ptr %t3476
  br i1 %r3475, label %L3477, label %L3479
L3477:
  store i64 17, ptr %t3480
  %r3481 = load i64, ptr %t3480
  ret i64 %r3481
L3482:
  store i64 0, ptr %t3476
  br label %L3479
L3479:
  %r3483 = load i64, ptr %t3193
  store i64 %r3483, ptr %t3484
  store i64 -1000000000000000000, ptr %t3485
  %r3486 = load i64, ptr %t3484
  %r3487 = load i64, ptr %t3485
  %r3488 = icmp sgt i64 %r3486, %r3487
  %r3489 = zext i1 %r3488 to i64
  store i64 %r3489, ptr %t3490
  %r3491 = load i64, ptr %t3490
  %r3492 = icmp ne i64 %r3491, 0
  store i64 zeroinitializer, ptr %t3493
  br i1 %r3492, label %L3494, label %L3496
L3494:
  store i64 18, ptr %t3497
  %r3498 = load i64, ptr %t3497
  ret i64 %r3498
L3499:
  store i64 0, ptr %t3493
  br label %L3496
L3496:
  store i64 19, ptr %t3500
  %r3501 = load i64, ptr %t3500
  ret i64 %r3501
}
define i64 @rt_push_decimal(i64 %a102,i64 %a103,i64 %a104) {
entry:
  %t3502 = alloca i64
  %t3503 = alloca i64
  %t3504 = alloca i64
  %t3506 = alloca i64
  %t3507 = alloca i64
  %t3512 = alloca i64
  %t3514 = alloca i64
  %t3520 = alloca i64
  %t3523 = alloca i64
  %t3526 = alloca i64
  %t3528 = alloca i64
  %t3530 = alloca i64
  %t3531 = alloca i64
  %t3533 = alloca i64
  %t3535 = alloca i64
  %t3537 = alloca i64
  %t3543 = alloca i64
  %t3544 = alloca i64
  %t3549 = alloca i64
  %t3558 = alloca i64
  %t3562 = alloca i64
  %t3565 = alloca i64
  %t3569 = alloca i64
  %t3553 = alloca i64
  %t3572 = alloca i64
  %t3573 = alloca i64
  %t3578 = alloca i64
  %t3585 = alloca i64
  %t3587 = alloca i64
  %t3591 = alloca i64
  %t3581 = alloca i64
  %t3594 = alloca i64
  %t3597 = alloca i64
  %t3599 = alloca i64
  %t3601 = alloca i64
  %t3602 = alloca i64
  %t3607 = alloca i64
  %t3614 = alloca i64
  %t3618 = alloca i64
  %t3610 = alloca i64
  %t3621 = alloca i64
  %t3628 = alloca i64
  %t3632 = alloca i64
  %t3624 = alloca i64
  %t3635 = alloca i64
  %t3638 = alloca i64
  %t3640 = alloca i64
  %t3642 = alloca i64
  %t3645 = alloca i64
  %t3647 = alloca i64
  %t3649 = alloca i64
  %t3651 = alloca i64
  %t3655 = alloca i64
  %t3657 = alloca i64
  %t3659 = alloca i64
  %t3662 = alloca i64
  %t3665 = alloca i64
  %t3667 = alloca i64
  %t3669 = alloca i64
  %t3672 = alloca i64
  %t3675 = alloca i64
  %t3677 = alloca i64
  %t3679 = alloca i64
  %t3681 = alloca i64
  %t3683 = alloca i64
  %t3684 = alloca i64
  %t3689 = alloca i64
  %t3696 = alloca i64
  %t3700 = alloca i64
  %t3703 = alloca i64
  %t3705 = alloca i64
  %t3709 = alloca i64
  %t3711 = alloca i64
  %t3713 = alloca i64
  %t3717 = alloca i64
  %t3720 = alloca i64
  %t3692 = alloca i64
  %t3723 = alloca i64
  %t3727 = alloca i64
  %t3730 = alloca i64
  %t3732 = alloca i64
  %t3736 = alloca i64
  %t3738 = alloca i64
  %t3740 = alloca i64
  %t3741 = alloca i64
  %t3745 = alloca i64
  %t3749 = alloca i64
  %t3752 = alloca i64
  %t3753 = alloca i64
  %t3757 = alloca i64
  %t3760 = alloca i64
  %t3761 = alloca i64
  %t3766 = alloca i64
  %t3769 = alloca i64
  %t3775 = alloca i64
  %t3783 = alloca i64
  %t3785 = alloca i64
  %t3789 = alloca i64
  %t3791 = alloca i64
  %t3794 = alloca i64
  %t3778 = alloca i64
  %t3796 = alloca i64
  %t3799 = alloca i64
  %t3802 = alloca i64
  store i64 %a102, ptr %t3502
  store i64 %a103, ptr %t3503
  store i64 %a104, ptr %t3504
  %r3505 = load i64, ptr %t3503
  store i64 %r3505, ptr %t3506
  store i64 0, ptr %t3507
  %r3508 = load i64, ptr %t3506
  %r3509 = load i64, ptr %t3507
  %r3510 = icmp slt i64 %r3508, %r3509
  %r3511 = zext i1 %r3510 to i64
  store i64 %r3511, ptr %t3512
  %r3513 = load i64, ptr %t3512
  store i64 %r3513, ptr %t3514
  %r3515 = load i64, ptr %t3514
  %r3516 = icmp ne i64 %r3515, 0
  br i1 %r3516, label %L3517, label %L3518
L3517:
  %r3519 = load i64, ptr %t3504
  store i64 %r3519, ptr %t3520
  %r3521 = load i64, ptr %t3520
  %r3522 = xor i64 %r3521, 1
  store i64 %r3522, ptr %t3523
  %r3524 = load i64, ptr %t3523
  store i64 %r3524, ptr %t3514
  br label %L3518
L3518:
  %r3525 = load i64, ptr %t3514
  store i64 %r3525, ptr %t3526
  %r3527 = load i64, ptr %t3503
  store i64 %r3527, ptr %t3528
  %r3529 = load i64, ptr %t3528
  store i64 %r3529, ptr %t3530
  store i64 -1, ptr %t3531
  %r3532 = load i64, ptr %t3531
  store i64 %r3532, ptr %t3533
  %r3534 = load i64, ptr %t3504
  store i64 %r3534, ptr %t3535
  %r3536 = load i64, ptr %t3535
  store i64 %r3536, ptr %t3537
  %r3538 = load i64, ptr %t3537
  %r3539 = icmp ne i64 %r3538, 0
  br i1 %r3539, label %L3540, label %L3541
L3540:
  %r3542 = load i64, ptr %t3503
  store i64 %r3542, ptr %t3543
  store i64 0, ptr %t3544
  %r3545 = load i64, ptr %t3543
  %r3546 = load i64, ptr %t3544
  %r3547 = icmp slt i64 %r3545, %r3546
  %r3548 = zext i1 %r3547 to i64
  store i64 %r3548, ptr %t3549
  %r3550 = load i64, ptr %t3549
  store i64 %r3550, ptr %t3537
  br label %L3541
L3541:
  %r3551 = load i64, ptr %t3537
  %r3552 = icmp ne i64 %r3551, 0
  store i64 zeroinitializer, ptr %t3553
  br i1 %r3552, label %L3554, label %L3556
L3554:
  %r3557 = load i64, ptr %t3503
  store i64 %r3557, ptr %t3558
  %r3559 = load i64, ptr %t3558
  %r3560 = load i64, ptr %t3558
  %r3561 = call i64 @tr_udiv10(i64 %r3560)
  store i64 %r3561, ptr %t3562
  %r3563 = load i64, ptr %t3562
  store i64 %r3563, ptr %t3530
  %r3564 = load i64, ptr %t3503
  store i64 %r3564, ptr %t3565
  %r3566 = load i64, ptr %t3565
  %r3567 = load i64, ptr %t3565
  %r3568 = call i64 @tr_urem10(i64 %r3567)
  store i64 %r3568, ptr %t3569
  %r3570 = load i64, ptr %t3569
  store i64 %r3570, ptr %t3533
  store i64 0, ptr %t3553
  br label %L3556
L3556:
  %r3571 = load i64, ptr %t3530
  store i64 %r3571, ptr %t3572
  store i64 0, ptr %t3573
  %r3574 = load i64, ptr %t3572
  %r3575 = load i64, ptr %t3573
  %r3576 = icmp sgt i64 %r3574, %r3575
  %r3577 = zext i1 %r3576 to i64
  store i64 %r3577, ptr %t3578
  %r3579 = load i64, ptr %t3578
  %r3580 = icmp ne i64 %r3579, 0
  store i64 zeroinitializer, ptr %t3581
  br i1 %r3580, label %L3582, label %L3584
L3582:
  store i64 0, ptr %t3585
  %r3586 = load i64, ptr %t3530
  store i64 %r3586, ptr %t3587
  %r3588 = load i64, ptr %t3585
  %r3589 = load i64, ptr %t3587
  %r3590 = call i64 @rt_wsub(i64 %r3588, i64 %r3589, i64 7)
  store i64 %r3590, ptr %t3591
  %r3592 = load i64, ptr %t3591
  store i64 %r3592, ptr %t3530
  store i64 0, ptr %t3581
  br label %L3584
L3584:
  %r3593 = load i64, ptr %t3530
  store i64 %r3593, ptr %t3594
  %r3595 = load i64, ptr %t3594
  %r3596 = call i64 @rt_decimal_digits(i64 %r3595)
  store i64 %r3596, ptr %t3597
  %r3598 = load i64, ptr %t3597
  store i64 %r3598, ptr %t3599
  %r3600 = load i64, ptr %t3533
  store i64 %r3600, ptr %t3601
  store i64 0, ptr %t3602
  %r3603 = load i64, ptr %t3601
  %r3604 = load i64, ptr %t3602
  %r3605 = icmp sge i64 %r3603, %r3604
  %r3606 = zext i1 %r3605 to i64
  store i64 %r3606, ptr %t3607
  %r3608 = load i64, ptr %t3607
  %r3609 = icmp ne i64 %r3608, 0
  store i64 zeroinitializer, ptr %t3610
  br i1 %r3609, label %L3611, label %L3613
L3611:
  store i64 1, ptr %t3614
  %r3615 = load i64, ptr %t3599
  %r3616 = load i64, ptr %t3614
  %r3617 = call i64 @rt_wadd(i64 %r3615, i64 %r3616, i64 7)
  store i64 %r3617, ptr %t3618
  %r3619 = load i64, ptr %t3618
  store i64 %r3619, ptr %t3599
  store i64 0, ptr %t3610
  br label %L3613
L3613:
  %r3620 = load i64, ptr %t3526
  store i64 %r3620, ptr %t3621
  %r3622 = load i64, ptr %t3621
  %r3623 = icmp ne i64 %r3622, 0
  store i64 zeroinitializer, ptr %t3624
  br i1 %r3623, label %L3625, label %L3627
L3625:
  store i64 1, ptr %t3628
  %r3629 = load i64, ptr %t3599
  %r3630 = load i64, ptr %t3628
  %r3631 = call i64 @rt_wadd(i64 %r3629, i64 %r3630, i64 7)
  store i64 %r3631, ptr %t3632
  %r3633 = load i64, ptr %t3632
  store i64 %r3633, ptr %t3599
  store i64 0, ptr %t3624
  br label %L3627
L3627:
  %r3634 = load i64, ptr %t3502
  store i64 %r3634, ptr %t3635
  %r3636 = load i64, ptr %t3635
  %r3637 = call i64 @rt_sv_obj(i64 %r3636)
  store i64 %r3637, ptr %t3638
  %r3639 = load i64, ptr %t3638
  store i64 %r3639, ptr %t3640
  %r3641 = load i64, ptr %t3640
  store i64 %r3641, ptr %t3642
  %r3643 = load i64, ptr %t3642
  %r3644 = call i64 @rt_peek(i64 %r3643)
  store i64 %r3644, ptr %t3645
  %r3646 = load i64, ptr %t3645
  store i64 %r3646, ptr %t3647
  %r3648 = load i64, ptr %t3647
  store i64 %r3648, ptr %t3649
  %r3650 = load i64, ptr %t3599
  store i64 %r3650, ptr %t3651
  %r3652 = load i64, ptr %t3649
  %r3653 = load i64, ptr %t3651
  %r3654 = call i64 @rt_wadd(i64 %r3652, i64 %r3653, i64 7)
  store i64 %r3654, ptr %t3655
  %r3656 = load i64, ptr %t3655
  store i64 %r3656, ptr %t3657
  %r3658 = load i64, ptr %t3640
  store i64 %r3658, ptr %t3659
  %r3660 = load i64, ptr %t3659
  %r3661 = load i64, ptr %t3657
  store i64 %r3661, ptr %t3662
  %r3663 = load i64, ptr %t3662
  %r3664 = call i64 @rt_s_reserve(i64 %r3660,i64 %r3663)
  store i64 %r3664, ptr %t3665
  %r3666 = load i64, ptr %t3640
  store i64 %r3666, ptr %t3667
  %r3668 = load i64, ptr %t3667
  store i64 2, ptr %t3669
  %r3670 = load i64, ptr %t3669
  %r3671 = call i64 @rt_at(i64 %r3668,i64 %r3670)
  store i64 %r3671, ptr %t3672
  %r3673 = load i64, ptr %t3672
  %r3674 = call i64 @rt_peek(i64 %r3673)
  store i64 %r3674, ptr %t3675
  %r3676 = load i64, ptr %t3675
  store i64 %r3676, ptr %t3677
  %r3678 = load i64, ptr %t3657
  store i64 %r3678, ptr %t3679
  %r3680 = load i64, ptr %t3679
  store i64 %r3680, ptr %t3681
  %r3682 = load i64, ptr %t3533
  store i64 %r3682, ptr %t3683
  store i64 0, ptr %t3684
  %r3685 = load i64, ptr %t3683
  %r3686 = load i64, ptr %t3684
  %r3687 = icmp sge i64 %r3685, %r3686
  %r3688 = zext i1 %r3687 to i64
  store i64 %r3688, ptr %t3689
  %r3690 = load i64, ptr %t3689
  %r3691 = icmp ne i64 %r3690, 0
  store i64 zeroinitializer, ptr %t3692
  br i1 %r3691, label %L3693, label %L3695
L3693:
  store i64 1, ptr %t3696
  %r3697 = load i64, ptr %t3681
  %r3698 = load i64, ptr %t3696
  %r3699 = call i64 @rt_wsub(i64 %r3697, i64 %r3698, i64 7)
  store i64 %r3699, ptr %t3700
  %r3701 = load i64, ptr %t3700
  store i64 %r3701, ptr %t3681
  %r3702 = load i64, ptr %t3677
  store i64 %r3702, ptr %t3703
  %r3704 = load i64, ptr %t3681
  store i64 %r3704, ptr %t3705
  %r3706 = load i64, ptr %t3703
  %r3707 = load i64, ptr %t3705
  %r3708 = call i64 @rt_wadd(i64 %r3706, i64 %r3707, i64 7)
  store i64 %r3708, ptr %t3709
  %r3710 = load i64, ptr %t3709
  store i64 48, ptr %t3711
  %r3712 = load i64, ptr %t3533
  store i64 %r3712, ptr %t3713
  %r3714 = load i64, ptr %t3711
  %r3715 = load i64, ptr %t3713
  %r3716 = call i64 @rt_wadd(i64 %r3714, i64 %r3715, i64 7)
  store i64 %r3716, ptr %t3717
  %r3718 = load i64, ptr %t3717
  %r3719 = call i64 @rt_poke8(i64 %r3710,i64 %r3718)
  store i64 %r3719, ptr %t3720
  store i64 0, ptr %t3692
  br label %L3695
L3695:
  br label %L3721
L3721:
  store i64 1, ptr %t3723
  %r3724 = load i64, ptr %t3681
  %r3725 = load i64, ptr %t3723
  %r3726 = call i64 @rt_wsub(i64 %r3724, i64 %r3725, i64 7)
  store i64 %r3726, ptr %t3727
  %r3728 = load i64, ptr %t3727
  store i64 %r3728, ptr %t3681
  %r3729 = load i64, ptr %t3677
  store i64 %r3729, ptr %t3730
  %r3731 = load i64, ptr %t3681
  store i64 %r3731, ptr %t3732
  %r3733 = load i64, ptr %t3730
  %r3734 = load i64, ptr %t3732
  %r3735 = call i64 @rt_wadd(i64 %r3733, i64 %r3734, i64 7)
  store i64 %r3735, ptr %t3736
  %r3737 = load i64, ptr %t3736
  store i64 48, ptr %t3738
  %r3739 = load i64, ptr %t3530
  store i64 %r3739, ptr %t3740
  store i64 10, ptr %t3741
  %r3742 = load i64, ptr %t3740
  %r3743 = load i64, ptr %t3741
  %r3744 = call i64 @rt_wremainder(i64 %r3742, i64 %r3743, i64 7)
  store i64 %r3744, ptr %t3745
  %r3746 = load i64, ptr %t3738
  %r3747 = load i64, ptr %t3745
  %r3748 = call i64 @rt_wsub(i64 %r3746, i64 %r3747, i64 7)
  store i64 %r3748, ptr %t3749
  %r3750 = load i64, ptr %t3749
  %r3751 = call i64 @rt_poke8(i64 %r3737,i64 %r3750)
  store i64 %r3751, ptr %t3752
  store i64 10, ptr %t3753
  %r3754 = load i64, ptr %t3530
  %r3755 = load i64, ptr %t3753
  %r3756 = call i64 @rt_wquotient(i64 %r3754, i64 %r3755, i64 7)
  store i64 %r3756, ptr %t3757
  %r3758 = load i64, ptr %t3757
  store i64 %r3758, ptr %t3530
  %r3759 = load i64, ptr %t3530
  store i64 %r3759, ptr %t3760
  store i64 0, ptr %t3761
  %r3762 = load i64, ptr %t3760
  %r3763 = load i64, ptr %t3761
  %r3764 = icmp eq i64 %r3762, %r3763
  %r3765 = zext i1 %r3764 to i64
  store i64 %r3765, ptr %t3766
  %r3767 = load i64, ptr %t3766
  %r3768 = icmp ne i64 %r3767, 0
  store i64 zeroinitializer, ptr %t3769
  br i1 %r3768, label %L3770, label %L3772
L3770:
  br label %L3722
L3773:
  store i64 0, ptr %t3769
  br label %L3772
L3772:
  br label %L3721
L3722:
  %r3774 = load i64, ptr %t3526
  store i64 %r3774, ptr %t3775
  %r3776 = load i64, ptr %t3775
  %r3777 = icmp ne i64 %r3776, 0
  store i64 zeroinitializer, ptr %t3778
  br i1 %r3777, label %L3779, label %L3781
L3779:
  %r3782 = load i64, ptr %t3677
  store i64 %r3782, ptr %t3783
  %r3784 = load i64, ptr %t3647
  store i64 %r3784, ptr %t3785
  %r3786 = load i64, ptr %t3783
  %r3787 = load i64, ptr %t3785
  %r3788 = call i64 @rt_wadd(i64 %r3786, i64 %r3787, i64 7)
  store i64 %r3788, ptr %t3789
  %r3790 = load i64, ptr %t3789
  store i64 45, ptr %t3791
  %r3792 = load i64, ptr %t3791
  %r3793 = call i64 @rt_poke8(i64 %r3790,i64 %r3792)
  store i64 %r3793, ptr %t3794
  store i64 0, ptr %t3778
  br label %L3781
L3781:
  %r3795 = load i64, ptr %t3640
  store i64 %r3795, ptr %t3796
  %r3797 = load i64, ptr %t3796
  %r3798 = load i64, ptr %t3657
  store i64 %r3798, ptr %t3799
  %r3800 = load i64, ptr %t3799
  %r3801 = call i64 @rt_poke(i64 %r3797,i64 %r3800)
  store i64 %r3801, ptr %t3802
  ret i64 0
}
define i64 @rt_push_float(i64 %a105,i64 %a106,i64 %a107) {
entry:
  %t3803 = alloca i64
  %t3804 = alloca i64
  %t3805 = alloca i64
  %t3807 = alloca i64
  %t3809 = alloca i64
  %t3811 = alloca i64
  %t3812 = alloca i64
  %t3817 = alloca i64
  %t3825 = alloca i64
  %t3829 = alloca i64
  %t3820 = alloca i64
  %t3832 = alloca i64
  %t3836 = alloca i64
  %t3838 = alloca i64
  %t3840 = alloca i64
  %t3841 = alloca i64
  %t3846 = alloca i64
  %t3854 = alloca i64
  %t3856 = alloca i64
  %t3859 = alloca i64
  %t3861 = alloca i64
  %t3863 = alloca i64
  %t3866 = alloca i64
  %t3868 = alloca i64
  %t3870 = alloca i64
  %t3873 = alloca i64
  %t3849 = alloca i64
  %t3876 = alloca i64
  %t3877 = alloca i64
  %t3882 = alloca i64
  %t3890 = alloca i64
  %t3892 = alloca i64
  %t3895 = alloca i64
  %t3885 = alloca i64
  %t3897 = alloca i64
  %t3898 = alloca i64
  %t3903 = alloca i64
  %t3911 = alloca i64
  %t3913 = alloca i64
  %t3916 = alloca i64
  %t3918 = alloca i64
  %t3920 = alloca i64
  %t3923 = alloca i64
  %t3925 = alloca i64
  %t3927 = alloca i64
  %t3930 = alloca i64
  %t3906 = alloca i64
  %t3932 = alloca i64
  %t3934 = alloca i64
  %t3937 = alloca i64
  %t3939 = alloca i64
  %t3940 = alloca i64
  %t3942 = alloca i64
  %t3943 = alloca i64
  %t3945 = alloca i64
  %t3950 = alloca i64
  %t3954 = alloca i64
  %t3956 = alloca i64
  %t3959 = alloca i64
  %t3962 = alloca i64
  %t3969 = alloca i64
  %t3971 = alloca i64
  %t3975 = alloca i64
  %t3977 = alloca i64
  %t3979 = alloca i64
  %t3982 = alloca i64
  %t3985 = alloca i64
  %t3991 = alloca i64
  %t3993 = alloca i64
  %t3995 = alloca i64
  %t3996 = alloca i64
  %t4001 = alloca i64
  %t4003 = alloca i64
  %t4009 = alloca i64
  %t4010 = alloca i64
  %t4015 = alloca i64
  %t4023 = alloca i64
  %t4025 = alloca i64
  %t4029 = alloca i64
  %t4019 = alloca i64
  %t4032 = alloca i64
  %t4035 = alloca i64
  %t4038 = alloca i64
  %t4040 = alloca i64
  store i64 %a105, ptr %t3803
  store i64 %a106, ptr %t3804
  store i64 %a107, ptr %t3805
  %r3806 = load i64, ptr %t3804
  store i64 %r3806, ptr %t3807
  %r3808 = load i64, ptr %t3807
  store i64 %r3808, ptr %t3809
  %r3810 = load i64, ptr %t3805
  store i64 %r3810, ptr %t3811
  store i64 0, ptr %t3812
  %r3813 = load i64, ptr %t3811
  %r3814 = load i64, ptr %t3812
  %r3815 = icmp ne i64 %r3813, %r3814
  %r3816 = zext i1 %r3815 to i64
  store i64 %r3816, ptr %t3817
  %r3818 = load i64, ptr %t3817
  %r3819 = icmp ne i64 %r3818, 0
  store i64 zeroinitializer, ptr %t3820
  br i1 %r3819, label %L3821, label %L3823
L3821:
  %r3824 = load i64, ptr %t3804
  store i64 %r3824, ptr %t3825
  %r3826 = load i64, ptr %t3825
  %r3827 = load i64, ptr %t3825
  %r3828 = call i64 @tr_fwiden(i64 %r3827)
  store i64 %r3828, ptr %t3829
  %r3830 = load i64, ptr %t3829
  store i64 %r3830, ptr %t3809
  store i64 0, ptr %t3820
  br label %L3823
L3823:
  %r3831 = load i64, ptr %t3809
  store i64 %r3831, ptr %t3832
  %r3833 = load i64, ptr %t3832
  %r3834 = load i64, ptr %t3832
  %r3835 = call i64 @tr_fclass(i64 %r3834)
  store i64 %r3835, ptr %t3836
  %r3837 = load i64, ptr %t3836
  store i64 %r3837, ptr %t3838
  %r3839 = load i64, ptr %t3838
  store i64 %r3839, ptr %t3840
  store i64 1, ptr %t3841
  %r3842 = load i64, ptr %t3840
  %r3843 = load i64, ptr %t3841
  %r3844 = icmp eq i64 %r3842, %r3843
  %r3845 = zext i1 %r3844 to i64
  store i64 %r3845, ptr %t3846
  %r3847 = load i64, ptr %t3846
  %r3848 = icmp ne i64 %r3847, 0
  store i64 zeroinitializer, ptr %t3849
  br i1 %r3848, label %L3850, label %L3852
L3850:
  %r3853 = load i64, ptr %t3803
  store i64 %r3853, ptr %t3854
  %r3855 = load i64, ptr %t3854
  store i64 78, ptr %t3856
  %r3857 = load i64, ptr %t3856
  %r3858 = call i64 @rt_str_push_byte(i64 %r3855,i64 %r3857)
  store i64 %r3858, ptr %t3859
  %r3860 = load i64, ptr %t3803
  store i64 %r3860, ptr %t3861
  %r3862 = load i64, ptr %t3861
  store i64 97, ptr %t3863
  %r3864 = load i64, ptr %t3863
  %r3865 = call i64 @rt_str_push_byte(i64 %r3862,i64 %r3864)
  store i64 %r3865, ptr %t3866
  %r3867 = load i64, ptr %t3803
  store i64 %r3867, ptr %t3868
  %r3869 = load i64, ptr %t3868
  store i64 78, ptr %t3870
  %r3871 = load i64, ptr %t3870
  %r3872 = call i64 @rt_str_push_byte(i64 %r3869,i64 %r3871)
  store i64 %r3872, ptr %t3873
  ret i64 0
L3874:
  store i64 0, ptr %t3849
  br label %L3852
L3852:
  %r3875 = load i64, ptr %t3838
  store i64 %r3875, ptr %t3876
  store i64 3, ptr %t3877
  %r3878 = load i64, ptr %t3876
  %r3879 = load i64, ptr %t3877
  %r3880 = icmp eq i64 %r3878, %r3879
  %r3881 = zext i1 %r3880 to i64
  store i64 %r3881, ptr %t3882
  %r3883 = load i64, ptr %t3882
  %r3884 = icmp ne i64 %r3883, 0
  store i64 zeroinitializer, ptr %t3885
  br i1 %r3884, label %L3886, label %L3888
L3886:
  %r3889 = load i64, ptr %t3803
  store i64 %r3889, ptr %t3890
  %r3891 = load i64, ptr %t3890
  store i64 45, ptr %t3892
  %r3893 = load i64, ptr %t3892
  %r3894 = call i64 @rt_str_push_byte(i64 %r3891,i64 %r3893)
  store i64 %r3894, ptr %t3895
  store i64 0, ptr %t3885
  br label %L3888
L3888:
  %r3896 = load i64, ptr %t3838
  store i64 %r3896, ptr %t3897
  store i64 2, ptr %t3898
  %r3899 = load i64, ptr %t3897
  %r3900 = load i64, ptr %t3898
  %r3901 = icmp sge i64 %r3899, %r3900
  %r3902 = zext i1 %r3901 to i64
  store i64 %r3902, ptr %t3903
  %r3904 = load i64, ptr %t3903
  %r3905 = icmp ne i64 %r3904, 0
  store i64 zeroinitializer, ptr %t3906
  br i1 %r3905, label %L3907, label %L3909
L3907:
  %r3910 = load i64, ptr %t3803
  store i64 %r3910, ptr %t3911
  %r3912 = load i64, ptr %t3911
  store i64 105, ptr %t3913
  %r3914 = load i64, ptr %t3913
  %r3915 = call i64 @rt_str_push_byte(i64 %r3912,i64 %r3914)
  store i64 %r3915, ptr %t3916
  %r3917 = load i64, ptr %t3803
  store i64 %r3917, ptr %t3918
  %r3919 = load i64, ptr %t3918
  store i64 110, ptr %t3920
  %r3921 = load i64, ptr %t3920
  %r3922 = call i64 @rt_str_push_byte(i64 %r3919,i64 %r3921)
  store i64 %r3922, ptr %t3923
  %r3924 = load i64, ptr %t3803
  store i64 %r3924, ptr %t3925
  %r3926 = load i64, ptr %t3925
  store i64 102, ptr %t3927
  %r3928 = load i64, ptr %t3927
  %r3929 = call i64 @rt_str_push_byte(i64 %r3926,i64 %r3928)
  store i64 %r3929, ptr %t3930
  ret i64 0
L3931:
  store i64 0, ptr %t3906
  br label %L3909
L3909:
  store i64 0, ptr %t3932
  %r3933 = load i64, ptr %t3932
  store i64 48, ptr %t3934
  %r3935 = load i64, ptr %t3934
  %r3936 = call i64 @rt_resize(i64 %r3933,i64 %r3935)
  store i64 %r3936, ptr %t3937
  %r3938 = load i64, ptr %t3937
  store i64 %r3938, ptr %t3939
  store i64 1, ptr %t3940
  %r3941 = load i64, ptr %t3940
  store i64 %r3941, ptr %t3942
  store i64 1, ptr %t3943
  %r3944 = load i64, ptr %t3943
  store i64 %r3944, ptr %t3945
  br label %L3946
L3946:
  %r3949 = load i64, ptr %t3945
  store i64 %r3949, ptr %t3950
  %r3951 = load i64, ptr %t3950
  %r3952 = icmp ne i64 %r3951, 0
  br i1 %r3952, label %L3947, label %L3948
L3947:
  %r3953 = load i64, ptr %t3939
  store i64 %r3953, ptr %t3954
  %r3955 = load i64, ptr %t3954
  store i64 48, ptr %t3956
  %r3957 = load i64, ptr %t3956
  %r3958 = load i64, ptr %t3942
  store i64 %r3958, ptr %t3959
  %r3960 = load i64, ptr %t3959
  %r3961 = load i64, ptr %t3809
  store i64 %r3961, ptr %t3962
  %r3963 = load i64, ptr %t3962
  %r3964 = load i64, ptr %t3954
  %r3965 = load i64, ptr %t3956
  %r3966 = load i64, ptr %t3959
  %r3967 = load i64, ptr %t3962
  %r3968 = call i64 @tr_fmt_g(i64 %r3964, i64 %r3965, i64 %r3966, i64 %r3967)
  store i64 %r3968, ptr %t3969
  %r3970 = load i64, ptr %t3939
  store i64 %r3970, ptr %t3971
  %r3972 = load i64, ptr %t3971
  %r3973 = load i64, ptr %t3971
  %r3974 = call i64 @tr_strtod(i64 %r3973)
  store i64 %r3974, ptr %t3975
  %r3976 = load i64, ptr %t3975
  store i64 %r3976, ptr %t3977
  %r3978 = load i64, ptr %t3977
  store i64 %r3978, ptr %t3979
  %r3980 = load i64, ptr %t3979
  %r3981 = load i64, ptr %t3809
  store i64 %r3981, ptr %t3982
  %r3983 = load i64, ptr %t3982
  %r3984 = load i64, ptr %t3805
  store i64 %r3984, ptr %t3985
  %r3986 = load i64, ptr %t3985
  %r3987 = load i64, ptr %t3979
  %r3988 = load i64, ptr %t3982
  %r3989 = load i64, ptr %t3985
  %r3990 = call i64 @tr_fsame(i64 %r3987, i64 %r3988, i64 %r3989)
  store i64 %r3990, ptr %t3991
  %r3992 = load i64, ptr %t3991
  store i64 %r3992, ptr %t3993
  %r3994 = load i64, ptr %t3993
  store i64 %r3994, ptr %t3995
  store i64 0, ptr %t3996
  %r3997 = load i64, ptr %t3995
  %r3998 = load i64, ptr %t3996
  %r3999 = icmp ne i64 %r3997, %r3998
  %r4000 = zext i1 %r3999 to i64
  store i64 %r4000, ptr %t4001
  %r4002 = load i64, ptr %t4001
  store i64 %r4002, ptr %t4003
  %r4004 = load i64, ptr %t4003
  %r4005 = icmp ne i64 %r4004, 0
  br i1 %r4005, label %L4007, label %L4006
L4006:
  %r4008 = load i64, ptr %t3942
  store i64 %r4008, ptr %t4009
  store i64 17, ptr %t4010
  %r4011 = load i64, ptr %t4009
  %r4012 = load i64, ptr %t4010
  %r4013 = icmp sge i64 %r4011, %r4012
  %r4014 = zext i1 %r4013 to i64
  store i64 %r4014, ptr %t4015
  %r4016 = load i64, ptr %t4015
  store i64 %r4016, ptr %t4003
  br label %L4007
L4007:
  %r4017 = load i64, ptr %t4003
  %r4018 = icmp ne i64 %r4017, 0
  store i64 zeroinitializer, ptr %t4019
  br i1 %r4018, label %L4020, label %L4021
L4020:
  store i64 0, ptr %t4023
  %r4024 = load i64, ptr %t4023
  store i64 %r4024, ptr %t3945
  store i64 0, ptr %t4019
  br label %L4022
L4021:
  store i64 1, ptr %t4025
  %r4026 = load i64, ptr %t3942
  %r4027 = load i64, ptr %t4025
  %r4028 = call i64 @rt_wadd(i64 %r4026, i64 %r4027, i64 7)
  store i64 %r4028, ptr %t4029
  %r4030 = load i64, ptr %t4029
  store i64 %r4030, ptr %t3942
  store i64 0, ptr %t4019
  br label %L4022
L4022:
  br label %L3946
L3948:
  %r4031 = load i64, ptr %t3803
  store i64 %r4031, ptr %t4032
  %r4033 = load i64, ptr %t4032
  %r4034 = load i64, ptr %t3939
  store i64 %r4034, ptr %t4035
  %r4036 = load i64, ptr %t4035
  %r4037 = call i64 @rt_str_push_cstr(i64 %r4033,i64 %r4036)
  store i64 %r4037, ptr %t4038
  %r4039 = load i64, ptr %t3939
  store i64 %r4039, ptr %t4040
  %r4041 = load i64, ptr %t4040
  %r4042 = load i64, ptr %t4040
  call void @free(i64 %r4042)
  ret i64 0
}
define i64 @rt_str_push_value(i64 %a108,i64 %a109,i64 %a110) {
entry:
  %t4043 = alloca i64
  %t4044 = alloca i64
  %t4045 = alloca i64
  %t4047 = alloca i64
  %t4048 = alloca i64
  %t4053 = alloca i64
  %t4061 = alloca i64
  %t4064 = alloca i64
  %t4067 = alloca i64
  %t4056 = alloca i64
  %t4071 = alloca i64
  %t4072 = alloca i64
  %t4077 = alloca i64
  %t4085 = alloca i64
  %t4088 = alloca i64
  %t4091 = alloca i64
  %t4080 = alloca i64
  %t4095 = alloca i64
  %t4096 = alloca i64
  %t4101 = alloca i64
  %t4109 = alloca i64
  %t4110 = alloca i64
  %t4115 = alloca i64
  %t4123 = alloca i64
  %t4125 = alloca i64
  %t4128 = alloca i64
  %t4130 = alloca i64
  %t4132 = alloca i64
  %t4135 = alloca i64
  %t4137 = alloca i64
  %t4139 = alloca i64
  %t4142 = alloca i64
  %t4144 = alloca i64
  %t4146 = alloca i64
  %t4149 = alloca i64
  %t4151 = alloca i64
  %t4153 = alloca i64
  %t4156 = alloca i64
  %t4158 = alloca i64
  %t4160 = alloca i64
  %t4163 = alloca i64
  %t4165 = alloca i64
  %t4167 = alloca i64
  %t4170 = alloca i64
  %t4172 = alloca i64
  %t4174 = alloca i64
  %t4177 = alloca i64
  %t4179 = alloca i64
  %t4181 = alloca i64
  %t4184 = alloca i64
  %t4118 = alloca i64
  %t4185 = alloca i64
  %t4104 = alloca i64
  %t4189 = alloca i64
  %t4190 = alloca i64
  %t4195 = alloca i64
  %t4203 = alloca i64
  %t4206 = alloca i64
  %t4208 = alloca i64
  %t4211 = alloca i64
  %t4212 = alloca i64
  %t4198 = alloca i64
  %t4216 = alloca i64
  %t4217 = alloca i64
  %t4222 = alloca i64
  %t4230 = alloca i64
  %t4233 = alloca i64
  %t4235 = alloca i64
  %t4238 = alloca i64
  %t4239 = alloca i64
  %t4225 = alloca i64
  %t4243 = alloca i64
  %t4244 = alloca i64
  %t4249 = alloca i64
  %t4257 = alloca i64
  %t4260 = alloca i64
  %t4262 = alloca i64
  %t4265 = alloca i64
  %t4266 = alloca i64
  %t4252 = alloca i64
  %t4270 = alloca i64
  %t4273 = alloca i64
  %t4275 = alloca i64
  %t4278 = alloca i64
  %t4279 = alloca i64
  store i64 %a108, ptr %t4043
  store i64 %a109, ptr %t4044
  store i64 %a110, ptr %t4045
  %r4046 = load i64, ptr %t4044
  store i64 %r4046, ptr %t4047
  store i64 3, ptr %t4048
  %r4049 = load i64, ptr %t4047
  %r4050 = load i64, ptr %t4048
  %r4051 = icmp eq i64 %r4049, %r4050
  %r4052 = zext i1 %r4051 to i64
  store i64 %r4052, ptr %t4053
  %r4054 = load i64, ptr %t4053
  %r4055 = icmp ne i64 %r4054, 0
  store i64 zeroinitializer, ptr %t4056
  br i1 %r4055, label %L4057, label %L4059
L4057:
  %r4060 = load i64, ptr %t4043
  store i64 %r4060, ptr %t4061
  %r4062 = load i64, ptr %t4061
  %r4063 = load i64, ptr %t4045
  store i64 %r4063, ptr %t4064
  %r4065 = load i64, ptr %t4064
  %r4066 = call i64 @rt_str_push_handle(i64 %r4062,i64 %r4065)
  store i64 %r4066, ptr %t4067
  %r4068 = load i64, ptr %t4067
  ret i64 %r4068
L4069:
  store i64 0, ptr %t4056
  br label %L4059
L4059:
  %r4070 = load i64, ptr %t4044
  store i64 %r4070, ptr %t4071
  store i64 2, ptr %t4072
  %r4073 = load i64, ptr %t4071
  %r4074 = load i64, ptr %t4072
  %r4075 = icmp eq i64 %r4073, %r4074
  %r4076 = zext i1 %r4075 to i64
  store i64 %r4076, ptr %t4077
  %r4078 = load i64, ptr %t4077
  %r4079 = icmp ne i64 %r4078, 0
  store i64 zeroinitializer, ptr %t4080
  br i1 %r4079, label %L4081, label %L4083
L4081:
  %r4084 = load i64, ptr %t4043
  store i64 %r4084, ptr %t4085
  %r4086 = load i64, ptr %t4085
  %r4087 = load i64, ptr %t4045
  store i64 %r4087, ptr %t4088
  %r4089 = load i64, ptr %t4088
  %r4090 = call i64 @rt_str_push_char(i64 %r4086,i64 %r4089)
  store i64 %r4090, ptr %t4091
  %r4092 = load i64, ptr %t4091
  ret i64 %r4092
L4093:
  store i64 0, ptr %t4080
  br label %L4083
L4083:
  %r4094 = load i64, ptr %t4044
  store i64 %r4094, ptr %t4095
  store i64 1, ptr %t4096
  %r4097 = load i64, ptr %t4095
  %r4098 = load i64, ptr %t4096
  %r4099 = icmp eq i64 %r4097, %r4098
  %r4100 = zext i1 %r4099 to i64
  store i64 %r4100, ptr %t4101
  %r4102 = load i64, ptr %t4101
  %r4103 = icmp ne i64 %r4102, 0
  store i64 zeroinitializer, ptr %t4104
  br i1 %r4103, label %L4105, label %L4107
L4105:
  %r4108 = load i64, ptr %t4045
  store i64 %r4108, ptr %t4109
  store i64 0, ptr %t4110
  %r4111 = load i64, ptr %t4109
  %r4112 = load i64, ptr %t4110
  %r4113 = icmp ne i64 %r4111, %r4112
  %r4114 = zext i1 %r4113 to i64
  store i64 %r4114, ptr %t4115
  %r4116 = load i64, ptr %t4115
  %r4117 = icmp ne i64 %r4116, 0
  store i64 zeroinitializer, ptr %t4118
  br i1 %r4117, label %L4119, label %L4120
L4119:
  %r4122 = load i64, ptr %t4043
  store i64 %r4122, ptr %t4123
  %r4124 = load i64, ptr %t4123
  store i64 116, ptr %t4125
  %r4126 = load i64, ptr %t4125
  %r4127 = call i64 @rt_str_push_byte(i64 %r4124,i64 %r4126)
  store i64 %r4127, ptr %t4128
  %r4129 = load i64, ptr %t4043
  store i64 %r4129, ptr %t4130
  %r4131 = load i64, ptr %t4130
  store i64 114, ptr %t4132
  %r4133 = load i64, ptr %t4132
  %r4134 = call i64 @rt_str_push_byte(i64 %r4131,i64 %r4133)
  store i64 %r4134, ptr %t4135
  %r4136 = load i64, ptr %t4043
  store i64 %r4136, ptr %t4137
  %r4138 = load i64, ptr %t4137
  store i64 117, ptr %t4139
  %r4140 = load i64, ptr %t4139
  %r4141 = call i64 @rt_str_push_byte(i64 %r4138,i64 %r4140)
  store i64 %r4141, ptr %t4142
  %r4143 = load i64, ptr %t4043
  store i64 %r4143, ptr %t4144
  %r4145 = load i64, ptr %t4144
  store i64 101, ptr %t4146
  %r4147 = load i64, ptr %t4146
  %r4148 = call i64 @rt_str_push_byte(i64 %r4145,i64 %r4147)
  store i64 %r4148, ptr %t4149
  store i64 0, ptr %t4118
  br label %L4121
L4120:
  %r4150 = load i64, ptr %t4043
  store i64 %r4150, ptr %t4151
  %r4152 = load i64, ptr %t4151
  store i64 102, ptr %t4153
  %r4154 = load i64, ptr %t4153
  %r4155 = call i64 @rt_str_push_byte(i64 %r4152,i64 %r4154)
  store i64 %r4155, ptr %t4156
  %r4157 = load i64, ptr %t4043
  store i64 %r4157, ptr %t4158
  %r4159 = load i64, ptr %t4158
  store i64 97, ptr %t4160
  %r4161 = load i64, ptr %t4160
  %r4162 = call i64 @rt_str_push_byte(i64 %r4159,i64 %r4161)
  store i64 %r4162, ptr %t4163
  %r4164 = load i64, ptr %t4043
  store i64 %r4164, ptr %t4165
  %r4166 = load i64, ptr %t4165
  store i64 108, ptr %t4167
  %r4168 = load i64, ptr %t4167
  %r4169 = call i64 @rt_str_push_byte(i64 %r4166,i64 %r4168)
  store i64 %r4169, ptr %t4170
  %r4171 = load i64, ptr %t4043
  store i64 %r4171, ptr %t4172
  %r4173 = load i64, ptr %t4172
  store i64 115, ptr %t4174
  %r4175 = load i64, ptr %t4174
  %r4176 = call i64 @rt_str_push_byte(i64 %r4173,i64 %r4175)
  store i64 %r4176, ptr %t4177
  %r4178 = load i64, ptr %t4043
  store i64 %r4178, ptr %t4179
  %r4180 = load i64, ptr %t4179
  store i64 101, ptr %t4181
  %r4182 = load i64, ptr %t4181
  %r4183 = call i64 @rt_str_push_byte(i64 %r4180,i64 %r4182)
  store i64 %r4183, ptr %t4184
  store i64 0, ptr %t4118
  br label %L4121
L4121:
  store i64 0, ptr %t4185
  %r4186 = load i64, ptr %t4185
  ret i64 %r4186
L4187:
  store i64 0, ptr %t4104
  br label %L4107
L4107:
  %r4188 = load i64, ptr %t4044
  store i64 %r4188, ptr %t4189
  store i64 111, ptr %t4190
  %r4191 = load i64, ptr %t4189
  %r4192 = load i64, ptr %t4190
  %r4193 = icmp eq i64 %r4191, %r4192
  %r4194 = zext i1 %r4193 to i64
  store i64 %r4194, ptr %t4195
  %r4196 = load i64, ptr %t4195
  %r4197 = icmp ne i64 %r4196, 0
  store i64 zeroinitializer, ptr %t4198
  br i1 %r4197, label %L4199, label %L4201
L4199:
  %r4202 = load i64, ptr %t4043
  store i64 %r4202, ptr %t4203
  %r4204 = load i64, ptr %t4203
  %r4205 = load i64, ptr %t4045
  store i64 %r4205, ptr %t4206
  %r4207 = load i64, ptr %t4206
  store i64 1, ptr %t4208
  %r4209 = load i64, ptr %t4208
  %r4210 = call i64 @rt_push_decimal(i64 %r4204,i64 %r4207,i64 %r4209)
  store i64 %r4210, ptr %t4211
  store i64 0, ptr %t4212
  %r4213 = load i64, ptr %t4212
  ret i64 %r4213
L4214:
  store i64 0, ptr %t4198
  br label %L4201
L4201:
  %r4215 = load i64, ptr %t4044
  store i64 %r4215, ptr %t4216
  store i64 112, ptr %t4217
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
  %r4229 = load i64, ptr %t4043
  store i64 %r4229, ptr %t4230
  %r4231 = load i64, ptr %t4230
  %r4232 = load i64, ptr %t4045
  store i64 %r4232, ptr %t4233
  %r4234 = load i64, ptr %t4233
  store i64 1, ptr %t4235
  %r4236 = load i64, ptr %t4235
  %r4237 = call i64 @rt_push_float(i64 %r4231,i64 %r4234,i64 %r4236)
  store i64 %r4237, ptr %t4238
  store i64 0, ptr %t4239
  %r4240 = load i64, ptr %t4239
  ret i64 %r4240
L4241:
  store i64 0, ptr %t4225
  br label %L4228
L4228:
  %r4242 = load i64, ptr %t4044
  store i64 %r4242, ptr %t4243
  store i64 113, ptr %t4244
  %r4245 = load i64, ptr %t4243
  %r4246 = load i64, ptr %t4244
  %r4247 = icmp eq i64 %r4245, %r4246
  %r4248 = zext i1 %r4247 to i64
  store i64 %r4248, ptr %t4249
  %r4250 = load i64, ptr %t4249
  %r4251 = icmp ne i64 %r4250, 0
  store i64 zeroinitializer, ptr %t4252
  br i1 %r4251, label %L4253, label %L4255
L4253:
  %r4256 = load i64, ptr %t4043
  store i64 %r4256, ptr %t4257
  %r4258 = load i64, ptr %t4257
  %r4259 = load i64, ptr %t4045
  store i64 %r4259, ptr %t4260
  %r4261 = load i64, ptr %t4260
  store i64 0, ptr %t4262
  %r4263 = load i64, ptr %t4262
  %r4264 = call i64 @rt_push_float(i64 %r4258,i64 %r4261,i64 %r4263)
  store i64 %r4264, ptr %t4265
  store i64 0, ptr %t4266
  %r4267 = load i64, ptr %t4266
  ret i64 %r4267
L4268:
  store i64 0, ptr %t4252
  br label %L4255
L4255:
  %r4269 = load i64, ptr %t4043
  store i64 %r4269, ptr %t4270
  %r4271 = load i64, ptr %t4270
  %r4272 = load i64, ptr %t4045
  store i64 %r4272, ptr %t4273
  %r4274 = load i64, ptr %t4273
  store i64 0, ptr %t4275
  %r4276 = load i64, ptr %t4275
  %r4277 = call i64 @rt_push_decimal(i64 %r4271,i64 %r4274,i64 %r4276)
  store i64 %r4277, ptr %t4278
  store i64 0, ptr %t4279
  %r4280 = load i64, ptr %t4279
  ret i64 %r4280
}
define i64 @rt_str_equal(i64 %a111,i64 %a112) {
entry:
  %t4281 = alloca i64
  %t4282 = alloca i64
  %t4284 = alloca i64
  %t4287 = alloca i64
  %t4289 = alloca i64
  %t4291 = alloca i64
  %t4294 = alloca i64
  %t4296 = alloca i64
  %t4298 = alloca i64
  %t4301 = alloca i64
  %t4303 = alloca i64
  %t4305 = alloca i64
  %t4307 = alloca i64
  %t4310 = alloca i64
  %t4315 = alloca i64
  %t4322 = alloca i64
  %t4318 = alloca i64
  %t4326 = alloca i64
  %t4327 = alloca i64
  %t4332 = alloca i64
  %t4339 = alloca i64
  %t4335 = alloca i64
  %t4343 = alloca i64
  %t4344 = alloca i64
  %t4348 = alloca i64
  %t4351 = alloca i64
  %t4354 = alloca i64
  %t4355 = alloca i64
  %t4359 = alloca i64
  %t4362 = alloca i64
  %t4365 = alloca i64
  %t4372 = alloca i64
  %t4374 = alloca i64
  %t4376 = alloca i64
  %t4377 = alloca i64
  %t4382 = alloca i64
  %t4389 = alloca i64
  %t4385 = alloca i64
  %t4392 = alloca i64
  store i64 %a111, ptr %t4281
  store i64 %a112, ptr %t4282
  %r4283 = load i64, ptr %t4281
  store i64 %r4283, ptr %t4284
  %r4285 = load i64, ptr %t4284
  %r4286 = call i64 @rt_sv_obj(i64 %r4285)
  store i64 %r4286, ptr %t4287
  %r4288 = load i64, ptr %t4287
  store i64 %r4288, ptr %t4289
  %r4290 = load i64, ptr %t4282
  store i64 %r4290, ptr %t4291
  %r4292 = load i64, ptr %t4291
  %r4293 = call i64 @rt_sv_obj(i64 %r4292)
  store i64 %r4293, ptr %t4294
  %r4295 = load i64, ptr %t4294
  store i64 %r4295, ptr %t4296
  %r4297 = load i64, ptr %t4289
  store i64 %r4297, ptr %t4298
  %r4299 = load i64, ptr %t4298
  %r4300 = call i64 @rt_peek(i64 %r4299)
  store i64 %r4300, ptr %t4301
  %r4302 = load i64, ptr %t4301
  store i64 %r4302, ptr %t4303
  %r4304 = load i64, ptr %t4303
  store i64 %r4304, ptr %t4305
  %r4306 = load i64, ptr %t4296
  store i64 %r4306, ptr %t4307
  %r4308 = load i64, ptr %t4307
  %r4309 = call i64 @rt_peek(i64 %r4308)
  store i64 %r4309, ptr %t4310
  %r4311 = load i64, ptr %t4305
  %r4312 = load i64, ptr %t4310
  %r4313 = icmp ne i64 %r4311, %r4312
  %r4314 = zext i1 %r4313 to i64
  store i64 %r4314, ptr %t4315
  %r4316 = load i64, ptr %t4315
  %r4317 = icmp ne i64 %r4316, 0
  store i64 zeroinitializer, ptr %t4318
  br i1 %r4317, label %L4319, label %L4321
L4319:
  store i64 0, ptr %t4322
  %r4323 = load i64, ptr %t4322
  ret i64 %r4323
L4324:
  store i64 0, ptr %t4318
  br label %L4321
L4321:
  %r4325 = load i64, ptr %t4303
  store i64 %r4325, ptr %t4326
  store i64 0, ptr %t4327
  %r4328 = load i64, ptr %t4326
  %r4329 = load i64, ptr %t4327
  %r4330 = icmp eq i64 %r4328, %r4329
  %r4331 = zext i1 %r4330 to i64
  store i64 %r4331, ptr %t4332
  %r4333 = load i64, ptr %t4332
  %r4334 = icmp ne i64 %r4333, 0
  store i64 zeroinitializer, ptr %t4335
  br i1 %r4334, label %L4336, label %L4338
L4336:
  store i64 1, ptr %t4339
  %r4340 = load i64, ptr %t4339
  ret i64 %r4340
L4341:
  store i64 0, ptr %t4335
  br label %L4338
L4338:
  %r4342 = load i64, ptr %t4289
  store i64 %r4342, ptr %t4343
  store i64 16, ptr %t4344
  %r4345 = load i64, ptr %t4343
  %r4346 = load i64, ptr %t4344
  %r4347 = call i64 @rt_wadd(i64 %r4345, i64 %r4346, i64 7)
  store i64 %r4347, ptr %t4348
  %r4349 = load i64, ptr %t4348
  %r4350 = call i64 @rt_peek(i64 %r4349)
  store i64 %r4350, ptr %t4351
  %r4352 = load i64, ptr %t4351
  %r4353 = load i64, ptr %t4296
  store i64 %r4353, ptr %t4354
  store i64 16, ptr %t4355
  %r4356 = load i64, ptr %t4354
  %r4357 = load i64, ptr %t4355
  %r4358 = call i64 @rt_wadd(i64 %r4356, i64 %r4357, i64 7)
  store i64 %r4358, ptr %t4359
  %r4360 = load i64, ptr %t4359
  %r4361 = call i64 @rt_peek(i64 %r4360)
  store i64 %r4361, ptr %t4362
  %r4363 = load i64, ptr %t4362
  %r4364 = load i64, ptr %t4303
  store i64 %r4364, ptr %t4365
  %r4366 = load i64, ptr %t4365
  %r4367 = load i64, ptr %t4351
  %r4368 = load i64, ptr %t4362
  %r4369 = load i64, ptr %t4365
  %r4370 = call i32 @memcmp(i64 %r4367, i64 %r4368, i64 %r4369)
  %r4371 = sext i32 %r4370 to i64
  store i64 %r4371, ptr %t4372
  %r4373 = load i64, ptr %t4372
  store i64 %r4373, ptr %t4374
  %r4375 = load i64, ptr %t4374
  store i64 %r4375, ptr %t4376
  store i64 0, ptr %t4377
  %r4378 = load i64, ptr %t4376
  %r4379 = load i64, ptr %t4377
  %r4380 = icmp eq i64 %r4378, %r4379
  %r4381 = zext i1 %r4380 to i64
  store i64 %r4381, ptr %t4382
  %r4383 = load i64, ptr %t4382
  %r4384 = icmp ne i64 %r4383, 0
  store i64 zeroinitializer, ptr %t4385
  br i1 %r4384, label %L4386, label %L4388
L4386:
  store i64 1, ptr %t4389
  %r4390 = load i64, ptr %t4389
  ret i64 %r4390
L4391:
  store i64 0, ptr %t4385
  br label %L4388
L4388:
  store i64 0, ptr %t4392
  %r4393 = load i64, ptr %t4392
  ret i64 %r4393
}
define i64 @rt_str_say(i64 %a113) {
entry:
  %t4394 = alloca i64
  %t4396 = alloca i64
  %t4399 = alloca i64
  %t4401 = alloca i64
  %t4403 = alloca i64
  %t4405 = alloca i64
  %t4408 = alloca i64
  %t4411 = alloca i64
  %t4414 = alloca i64
  %t4417 = alloca i64
  %t4423 = alloca i64
  %t4425 = alloca i64
  %t4427 = alloca i64
  %t4428 = alloca i64
  %t4433 = alloca i64
  %t4440 = alloca i64
  %t4443 = alloca i64
  %t4436 = alloca i64
  %t4444 = alloca i64
  store i64 %a113, ptr %t4394
  %r4395 = load i64, ptr %t4394
  store i64 %r4395, ptr %t4396
  %r4397 = load i64, ptr %t4396
  %r4398 = call i64 @rt_sv_obj(i64 %r4397)
  store i64 %r4398, ptr %t4399
  %r4400 = load i64, ptr %t4399
  store i64 %r4400, ptr %t4401
  %r4402 = load i64, ptr %t4401
  store i64 %r4402, ptr %t4403
  %r4404 = load i64, ptr %t4403
  store i64 2, ptr %t4405
  %r4406 = load i64, ptr %t4405
  %r4407 = call i64 @rt_at(i64 %r4404,i64 %r4406)
  store i64 %r4407, ptr %t4408
  %r4409 = load i64, ptr %t4408
  %r4410 = call i64 @rt_peek(i64 %r4409)
  store i64 %r4410, ptr %t4411
  %r4412 = load i64, ptr %t4411
  %r4413 = load i64, ptr %t4401
  store i64 %r4413, ptr %t4414
  %r4415 = load i64, ptr %t4414
  %r4416 = call i64 @rt_peek(i64 %r4415)
  store i64 %r4416, ptr %t4417
  %r4418 = load i64, ptr %t4417
  %r4419 = load i64, ptr %t4411
  %r4420 = load i64, ptr %t4417
  %r4421 = call i32 @tr_say(i64 %r4419, i64 %r4420)
  %r4422 = sext i32 %r4421 to i64
  store i64 %r4422, ptr %t4423
  %r4424 = load i64, ptr %t4423
  store i64 %r4424, ptr %t4425
  %r4426 = load i64, ptr %t4425
  store i64 %r4426, ptr %t4427
  store i64 0, ptr %t4428
  %r4429 = load i64, ptr %t4427
  %r4430 = load i64, ptr %t4428
  %r4431 = icmp ne i64 %r4429, %r4430
  %r4432 = zext i1 %r4431 to i64
  store i64 %r4432, ptr %t4433
  %r4434 = load i64, ptr %t4433
  %r4435 = icmp ne i64 %r4434, 0
  store i64 zeroinitializer, ptr %t4436
  br i1 %r4435, label %L4437, label %L4439
L4437:
  store i64 102, ptr %t4440
  %r4441 = load i64, ptr %t4440
  %r4442 = call i64 @rt_quit(i64 %r4441)
  store i64 %r4442, ptr %t4443
  store i64 0, ptr %t4436
  br label %L4439
L4439:
  store i64 0, ptr %t4444
  %r4445 = load i64, ptr %t4444
  ret i64 %r4445
}
define i64 @rt_display(i64 %a114,i64 %a115) {
entry:
  %t4446 = alloca i64
  %t4447 = alloca i64
  %t4449 = alloca i64
  %t4451 = alloca i64
  %t4453 = alloca i64
  %t4456 = alloca i64
  %t4459 = alloca i64
  %t4462 = alloca i64
  %t4464 = alloca i64
  %t4467 = alloca i64
  %t4469 = alloca i64
  %t4472 = alloca i64
  %t4473 = alloca i64
  store i64 %a114, ptr %t4446
  store i64 %a115, ptr %t4447
  %r4448 = call i64 @rt_str_new()
  store i64 %r4448, ptr %t4449
  %r4450 = load i64, ptr %t4449
  store i64 %r4450, ptr %t4451
  %r4452 = load i64, ptr %t4451
  store i64 %r4452, ptr %t4453
  %r4454 = load i64, ptr %t4453
  %r4455 = load i64, ptr %t4447
  store i64 %r4455, ptr %t4456
  %r4457 = load i64, ptr %t4456
  %r4458 = load i64, ptr %t4446
  store i64 %r4458, ptr %t4459
  %r4460 = load i64, ptr %t4459
  %r4461 = call i64 @rt_str_push_value(i64 %r4454,i64 %r4457,i64 %r4460)
  store i64 %r4461, ptr %t4462
  %r4463 = load i64, ptr %t4451
  store i64 %r4463, ptr %t4464
  %r4465 = load i64, ptr %t4464
  %r4466 = call i64 @rt_str_say(i64 %r4465)
  store i64 %r4466, ptr %t4467
  %r4468 = load i64, ptr %t4451
  store i64 %r4468, ptr %t4469
  %r4470 = load i64, ptr %t4469
  %r4471 = call i64 @rt_str_free(i64 %r4470)
  store i64 %r4471, ptr %t4472
  store i64 0, ptr %t4473
  %r4474 = load i64, ptr %t4473
  ret i64 %r4474
}
define i64 @rt_v_slot(i64 %a116) {
entry:
  %t4475 = alloca i64
  %t4476 = alloca i64
  %t4479 = alloca i64
  %t4482 = alloca i64
  %t4484 = alloca i64
  %t4487 = alloca i64
  store i64 %a116, ptr %t4475
  store i64 5, ptr %t4476
  %r4477 = load i64, ptr %t4476
  %r4478 = call i64 @rt_st(i64 %r4477)
  store i64 %r4478, ptr %t4479
  %r4480 = load i64, ptr %t4479
  %r4481 = load i64, ptr %t4475
  store i64 %r4481, ptr %t4482
  %r4483 = load i64, ptr %t4482
  store i64 32, ptr %t4484
  %r4485 = load i64, ptr %t4484
  %r4486 = call i64 @rt_slot(i64 %r4480,i64 %r4483,i64 %r4485)
  store i64 %r4486, ptr %t4487
  %r4488 = load i64, ptr %t4487
  ret i64 %r4488
}
define i64 @rt_vec_new() {
entry:
  %t4489 = alloca i64
  %t4491 = alloca i64
  %t4494 = alloca i64
  %t4495 = alloca i64
  %t4499 = alloca i64
  %t4502 = alloca i64
  %t4503 = alloca i64
  %t4506 = alloca i64
  %t4507 = alloca i64
  %t4511 = alloca i64
  %t4513 = alloca i64
  %t4515 = alloca i64
  %t4516 = alloca i64
  %t4521 = alloca i64
  %t4529 = alloca i64
  %t4532 = alloca i64
  %t4534 = alloca i64
  %t4535 = alloca i64
  %t4538 = alloca i64
  %t4541 = alloca i64
  %t4542 = alloca i64
  %t4546 = alloca i64
  %t4549 = alloca i64
  %t4551 = alloca i64
  %t4553 = alloca i64
  %t4556 = alloca i64
  %t4558 = alloca i64
  %t4560 = alloca i64
  %t4563 = alloca i64
  %t4565 = alloca i64
  %t4568 = alloca i64
  %t4570 = alloca i64
  %t4572 = alloca i64
  %t4575 = alloca i64
  %t4577 = alloca i64
  %t4580 = alloca i64
  %t4582 = alloca i64
  %t4584 = alloca i64
  %t4587 = alloca i64
  %t4589 = alloca i64
  %t4592 = alloca i64
  %t4594 = alloca i64
  %t4524 = alloca i64
  %t4597 = alloca i64
  %t4600 = alloca i64
  %t4601 = alloca i64
  %t4604 = alloca i64
  %t4609 = alloca i64
  %t4616 = alloca i64
  %t4619 = alloca i64
  %t4620 = alloca i64
  %t4624 = alloca i64
  %t4626 = alloca i64
  %t4627 = alloca i64
  %t4630 = alloca i64
  %t4631 = alloca i64
  %t4636 = alloca i64
  %t4643 = alloca i64
  %t4639 = alloca i64
  %t4646 = alloca i64
  %t4648 = alloca i64
  %t4649 = alloca i64
  %t4653 = alloca i64
  %t4658 = alloca i64
  %t4666 = alloca i64
  %t4661 = alloca i64
  %t4667 = alloca i64
  %t4669 = alloca i64
  %t4672 = alloca i64
  %t4675 = alloca i64
  %t4676 = alloca i64
  %t4680 = alloca i64
  %t4683 = alloca i64
  %t4686 = alloca i64
  %t4687 = alloca i64
  %t4690 = alloca i64
  %t4693 = alloca i64
  %t4612 = alloca i64
  %t4694 = alloca i64
  %t4697 = alloca i64
  %t4699 = alloca i64
  %t4701 = alloca i64
  %t4704 = alloca i64
  %t4706 = alloca i64
  %t4708 = alloca i64
  %t4710 = alloca i64
  %t4713 = alloca i64
  %t4715 = alloca i64
  %t4717 = alloca i64
  %t4720 = alloca i64
  %t4722 = alloca i64
  %t4725 = alloca i64
  %t4727 = alloca i64
  %t4729 = alloca i64
  %t4732 = alloca i64
  %t4734 = alloca i64
  %t4737 = alloca i64
  %t4739 = alloca i64
  %t4741 = alloca i64
  %t4744 = alloca i64
  %t4746 = alloca i64
  %t4749 = alloca i64
  %t4750 = alloca i64
  %t4753 = alloca i64
  %t4754 = alloca i64
  %t4758 = alloca i64
  %t4761 = alloca i64
  %t4763 = alloca i64
  store i64 9, ptr %t4489
  %r4490 = load i64, ptr %t4489
  store i64 9, ptr %t4491
  %r4492 = load i64, ptr %t4491
  %r4493 = call i64 @rt_st(i64 %r4492)
  store i64 %r4493, ptr %t4494
  store i64 1, ptr %t4495
  %r4496 = load i64, ptr %t4494
  %r4497 = load i64, ptr %t4495
  %r4498 = call i64 @rt_wadd(i64 %r4496, i64 %r4497, i64 7)
  store i64 %r4498, ptr %t4499
  %r4500 = load i64, ptr %t4499
  %r4501 = call i64 @rt_set_st(i64 %r4490,i64 %r4500)
  store i64 %r4501, ptr %t4502
  store i64 8, ptr %t4503
  %r4504 = load i64, ptr %t4503
  %r4505 = call i64 @rt_st(i64 %r4504)
  store i64 %r4505, ptr %t4506
  store i64 1, ptr %t4507
  %r4508 = load i64, ptr %t4506
  %r4509 = load i64, ptr %t4507
  %r4510 = call i64 @rt_wsub(i64 %r4508, i64 %r4509, i64 7)
  store i64 %r4510, ptr %t4511
  %r4512 = load i64, ptr %t4511
  store i64 %r4512, ptr %t4513
  %r4514 = load i64, ptr %t4513
  store i64 %r4514, ptr %t4515
  store i64 0, ptr %t4516
  %r4517 = load i64, ptr %t4515
  %r4518 = load i64, ptr %t4516
  %r4519 = icmp sge i64 %r4517, %r4518
  %r4520 = zext i1 %r4519 to i64
  store i64 %r4520, ptr %t4521
  %r4522 = load i64, ptr %t4521
  %r4523 = icmp ne i64 %r4522, 0
  store i64 zeroinitializer, ptr %t4524
  br i1 %r4523, label %L4525, label %L4527
L4525:
  %r4528 = load i64, ptr %t4513
  store i64 %r4528, ptr %t4529
  %r4530 = load i64, ptr %t4529
  %r4531 = call i64 @rt_v_slot(i64 %r4530)
  store i64 %r4531, ptr %t4532
  %r4533 = load i64, ptr %t4532
  store i64 %r4533, ptr %t4534
  store i64 8, ptr %t4535
  %r4536 = load i64, ptr %t4535
  %r4537 = load i64, ptr %t4534
  store i64 %r4537, ptr %t4538
  %r4539 = load i64, ptr %t4538
  %r4540 = call i64 @rt_peek(i64 %r4539)
  store i64 %r4540, ptr %t4541
  store i64 1, ptr %t4542
  %r4543 = load i64, ptr %t4541
  %r4544 = load i64, ptr %t4542
  %r4545 = call i64 @rt_wadd(i64 %r4543, i64 %r4544, i64 7)
  store i64 %r4545, ptr %t4546
  %r4547 = load i64, ptr %t4546
  %r4548 = call i64 @rt_set_st(i64 %r4536,i64 %r4547)
  store i64 %r4548, ptr %t4549
  %r4550 = load i64, ptr %t4534
  store i64 %r4550, ptr %t4551
  %r4552 = load i64, ptr %t4551
  store i64 0, ptr %t4553
  %r4554 = load i64, ptr %t4553
  %r4555 = call i64 @rt_poke(i64 %r4552,i64 %r4554)
  store i64 %r4555, ptr %t4556
  %r4557 = load i64, ptr %t4534
  store i64 %r4557, ptr %t4558
  %r4559 = load i64, ptr %t4558
  store i64 1, ptr %t4560
  %r4561 = load i64, ptr %t4560
  %r4562 = call i64 @rt_at(i64 %r4559,i64 %r4561)
  store i64 %r4562, ptr %t4563
  %r4564 = load i64, ptr %t4563
  store i64 0, ptr %t4565
  %r4566 = load i64, ptr %t4565
  %r4567 = call i64 @rt_poke(i64 %r4564,i64 %r4566)
  store i64 %r4567, ptr %t4568
  %r4569 = load i64, ptr %t4534
  store i64 %r4569, ptr %t4570
  %r4571 = load i64, ptr %t4570
  store i64 2, ptr %t4572
  %r4573 = load i64, ptr %t4572
  %r4574 = call i64 @rt_at(i64 %r4571,i64 %r4573)
  store i64 %r4574, ptr %t4575
  %r4576 = load i64, ptr %t4575
  store i64 0, ptr %t4577
  %r4578 = load i64, ptr %t4577
  %r4579 = call i64 @rt_poke(i64 %r4576,i64 %r4578)
  store i64 %r4579, ptr %t4580
  %r4581 = load i64, ptr %t4534
  store i64 %r4581, ptr %t4582
  %r4583 = load i64, ptr %t4582
  store i64 3, ptr %t4584
  %r4585 = load i64, ptr %t4584
  %r4586 = call i64 @rt_at(i64 %r4583,i64 %r4585)
  store i64 %r4586, ptr %t4587
  %r4588 = load i64, ptr %t4587
  store i64 0, ptr %t4589
  %r4590 = load i64, ptr %t4589
  %r4591 = call i64 @rt_poke(i64 %r4588,i64 %r4590)
  store i64 %r4591, ptr %t4592
  %r4593 = load i64, ptr %t4513
  store i64 %r4593, ptr %t4594
  %r4595 = load i64, ptr %t4594
  ret i64 %r4595
L4596:
  store i64 0, ptr %t4524
  br label %L4527
L4527:
  store i64 6, ptr %t4597
  %r4598 = load i64, ptr %t4597
  %r4599 = call i64 @rt_st(i64 %r4598)
  store i64 %r4599, ptr %t4600
  store i64 7, ptr %t4601
  %r4602 = load i64, ptr %t4601
  %r4603 = call i64 @rt_st(i64 %r4602)
  store i64 %r4603, ptr %t4604
  %r4605 = load i64, ptr %t4600
  %r4606 = load i64, ptr %t4604
  %r4607 = icmp eq i64 %r4605, %r4606
  %r4608 = zext i1 %r4607 to i64
  store i64 %r4608, ptr %t4609
  %r4610 = load i64, ptr %t4609
  %r4611 = icmp ne i64 %r4610, 0
  store i64 zeroinitializer, ptr %t4612
  br i1 %r4611, label %L4613, label %L4615
L4613:
  store i64 7, ptr %t4616
  %r4617 = load i64, ptr %t4616
  %r4618 = call i64 @rt_st(i64 %r4617)
  store i64 %r4618, ptr %t4619
  store i64 2, ptr %t4620
  %r4621 = load i64, ptr %t4619
  %r4622 = load i64, ptr %t4620
  %r4623 = call i64 @rt_wmul(i64 %r4621, i64 %r4622, i64 7)
  store i64 %r4623, ptr %t4624
  %r4625 = load i64, ptr %t4624
  store i64 %r4625, ptr %t4626
  store i64 7, ptr %t4627
  %r4628 = load i64, ptr %t4627
  %r4629 = call i64 @rt_st(i64 %r4628)
  store i64 %r4629, ptr %t4630
  store i64 16, ptr %t4631
  %r4632 = load i64, ptr %t4630
  %r4633 = load i64, ptr %t4631
  %r4634 = icmp slt i64 %r4632, %r4633
  %r4635 = zext i1 %r4634 to i64
  store i64 %r4635, ptr %t4636
  %r4637 = load i64, ptr %t4636
  %r4638 = icmp ne i64 %r4637, 0
  store i64 zeroinitializer, ptr %t4639
  br i1 %r4638, label %L4640, label %L4642
L4640:
  store i64 16, ptr %t4643
  %r4644 = load i64, ptr %t4643
  store i64 %r4644, ptr %t4626
  store i64 0, ptr %t4639
  br label %L4642
L4642:
  %r4645 = load i64, ptr %t4626
  store i64 %r4645, ptr %t4646
  %r4647 = call i64 @rt_max_word()
  store i64 %r4647, ptr %t4648
  store i64 32, ptr %t4649
  %r4650 = load i64, ptr %t4648
  %r4651 = load i64, ptr %t4649
  %r4652 = call i64 @rt_wquotient(i64 %r4650, i64 %r4651, i64 7)
  store i64 %r4652, ptr %t4653
  %r4654 = load i64, ptr %t4646
  %r4655 = load i64, ptr %t4653
  %r4656 = icmp sgt i64 %r4654, %r4655
  %r4657 = zext i1 %r4656 to i64
  store i64 %r4657, ptr %t4658
  %r4659 = load i64, ptr %t4658
  %r4660 = icmp ne i64 %r4659, 0
  store i64 zeroinitializer, ptr %t4661
  br i1 %r4660, label %L4662, label %L4664
L4662:
  %r4665 = call i64 @rt_sv_fail()
  store i64 %r4665, ptr %t4666
  store i64 0, ptr %t4661
  br label %L4664
L4664:
  store i64 5, ptr %t4667
  %r4668 = load i64, ptr %t4667
  store i64 5, ptr %t4669
  %r4670 = load i64, ptr %t4669
  %r4671 = call i64 @rt_st(i64 %r4670)
  store i64 %r4671, ptr %t4672
  %r4673 = load i64, ptr %t4672
  %r4674 = load i64, ptr %t4626
  store i64 %r4674, ptr %t4675
  store i64 32, ptr %t4676
  %r4677 = load i64, ptr %t4675
  %r4678 = load i64, ptr %t4676
  %r4679 = call i64 @rt_wmul(i64 %r4677, i64 %r4678, i64 7)
  store i64 %r4679, ptr %t4680
  %r4681 = load i64, ptr %t4680
  %r4682 = call i64 @rt_resize(i64 %r4673,i64 %r4681)
  store i64 %r4682, ptr %t4683
  %r4684 = load i64, ptr %t4683
  %r4685 = call i64 @rt_set_st(i64 %r4668,i64 %r4684)
  store i64 %r4685, ptr %t4686
  store i64 7, ptr %t4687
  %r4688 = load i64, ptr %t4687
  %r4689 = load i64, ptr %t4626
  store i64 %r4689, ptr %t4690
  %r4691 = load i64, ptr %t4690
  %r4692 = call i64 @rt_set_st(i64 %r4688,i64 %r4691)
  store i64 %r4692, ptr %t4693
  store i64 0, ptr %t4612
  br label %L4615
L4615:
  store i64 6, ptr %t4694
  %r4695 = load i64, ptr %t4694
  %r4696 = call i64 @rt_st(i64 %r4695)
  store i64 %r4696, ptr %t4697
  %r4698 = load i64, ptr %t4697
  store i64 %r4698, ptr %t4699
  %r4700 = load i64, ptr %t4699
  store i64 %r4700, ptr %t4701
  %r4702 = load i64, ptr %t4701
  %r4703 = call i64 @rt_v_slot(i64 %r4702)
  store i64 %r4703, ptr %t4704
  %r4705 = load i64, ptr %t4704
  store i64 %r4705, ptr %t4706
  %r4707 = load i64, ptr %t4706
  store i64 %r4707, ptr %t4708
  %r4709 = load i64, ptr %t4708
  store i64 0, ptr %t4710
  %r4711 = load i64, ptr %t4710
  %r4712 = call i64 @rt_poke(i64 %r4709,i64 %r4711)
  store i64 %r4712, ptr %t4713
  %r4714 = load i64, ptr %t4706
  store i64 %r4714, ptr %t4715
  %r4716 = load i64, ptr %t4715
  store i64 1, ptr %t4717
  %r4718 = load i64, ptr %t4717
  %r4719 = call i64 @rt_at(i64 %r4716,i64 %r4718)
  store i64 %r4719, ptr %t4720
  %r4721 = load i64, ptr %t4720
  store i64 0, ptr %t4722
  %r4723 = load i64, ptr %t4722
  %r4724 = call i64 @rt_poke(i64 %r4721,i64 %r4723)
  store i64 %r4724, ptr %t4725
  %r4726 = load i64, ptr %t4706
  store i64 %r4726, ptr %t4727
  %r4728 = load i64, ptr %t4727
  store i64 2, ptr %t4729
  %r4730 = load i64, ptr %t4729
  %r4731 = call i64 @rt_at(i64 %r4728,i64 %r4730)
  store i64 %r4731, ptr %t4732
  %r4733 = load i64, ptr %t4732
  store i64 0, ptr %t4734
  %r4735 = load i64, ptr %t4734
  %r4736 = call i64 @rt_poke(i64 %r4733,i64 %r4735)
  store i64 %r4736, ptr %t4737
  %r4738 = load i64, ptr %t4706
  store i64 %r4738, ptr %t4739
  %r4740 = load i64, ptr %t4739
  store i64 3, ptr %t4741
  %r4742 = load i64, ptr %t4741
  %r4743 = call i64 @rt_at(i64 %r4740,i64 %r4742)
  store i64 %r4743, ptr %t4744
  %r4745 = load i64, ptr %t4744
  store i64 0, ptr %t4746
  %r4747 = load i64, ptr %t4746
  %r4748 = call i64 @rt_poke(i64 %r4745,i64 %r4747)
  store i64 %r4748, ptr %t4749
  store i64 6, ptr %t4750
  %r4751 = load i64, ptr %t4750
  %r4752 = load i64, ptr %t4699
  store i64 %r4752, ptr %t4753
  store i64 1, ptr %t4754
  %r4755 = load i64, ptr %t4753
  %r4756 = load i64, ptr %t4754
  %r4757 = call i64 @rt_wadd(i64 %r4755, i64 %r4756, i64 7)
  store i64 %r4757, ptr %t4758
  %r4759 = load i64, ptr %t4758
  %r4760 = call i64 @rt_set_st(i64 %r4751,i64 %r4759)
  store i64 %r4760, ptr %t4761
  %r4762 = load i64, ptr %t4699
  store i64 %r4762, ptr %t4763
  %r4764 = load i64, ptr %t4763
  ret i64 %r4764
}
define i64 @rt_vec_range() {
entry:
  %t4766 = alloca i64
  %t4768 = alloca i64
  %t4770 = alloca i64
  %r4765 = call i64 @rt_m_prefix()
  store i64 %r4765, ptr %t4766
  %r4767 = call i64 @rt_m_vec_range()
  store i64 %r4767, ptr %t4768
  %r4769 = call i64 @rt_die()
  store i64 %r4769, ptr %t4770
  ret i64 0
}
define i64 @rt_vec_freed() {
entry:
  %t4772 = alloca i64
  %t4774 = alloca i64
  %t4776 = alloca i64
  %r4771 = call i64 @rt_m_prefix()
  store i64 %r4771, ptr %t4772
  %r4773 = call i64 @rt_m_vec_freed()
  store i64 %r4773, ptr %t4774
  %r4775 = call i64 @rt_die()
  store i64 %r4775, ptr %t4776
  ret i64 0
}
define i64 @rt_vec_obj(i64 %a117) {
entry:
  %t4777 = alloca i64
  %t4779 = alloca i64
  %t4783 = alloca i64
  store i64 %a117, ptr %t4777
  %r4778 = load i64, ptr %t4777
  store i64 %r4778, ptr %t4779
  %r4780 = load i64, ptr %t4779
  %r4781 = load i64, ptr %t4779
  %r4782 = call i64 @tr_vec_slot(i64 %r4781)
  store i64 %r4782, ptr %t4783
  %r4784 = load i64, ptr %t4783
  ret i64 %r4784
}
define i64 @rt_plain(i64 %a118) {
entry:
  %t4785 = alloca i64
  %t4787 = alloca i64
  %t4788 = alloca i64
  %t4793 = alloca i64
  %t4795 = alloca i64
  %t4801 = alloca i64
  %t4802 = alloca i64
  %t4807 = alloca i64
  store i64 %a118, ptr %t4785
  %r4786 = load i64, ptr %t4785
  store i64 %r4786, ptr %t4787
  store i64 3, ptr %t4788
  %r4789 = load i64, ptr %t4787
  %r4790 = load i64, ptr %t4788
  %r4791 = icmp ne i64 %r4789, %r4790
  %r4792 = zext i1 %r4791 to i64
  store i64 %r4792, ptr %t4793
  %r4794 = load i64, ptr %t4793
  store i64 %r4794, ptr %t4795
  %r4796 = load i64, ptr %t4795
  %r4797 = icmp ne i64 %r4796, 0
  br i1 %r4797, label %L4798, label %L4799
L4798:
  %r4800 = load i64, ptr %t4785
  store i64 %r4800, ptr %t4801
  store i64 1000, ptr %t4802
  %r4803 = load i64, ptr %t4801
  %r4804 = load i64, ptr %t4802
  %r4805 = icmp slt i64 %r4803, %r4804
  %r4806 = zext i1 %r4805 to i64
  store i64 %r4806, ptr %t4807
  %r4808 = load i64, ptr %t4807
  store i64 %r4808, ptr %t4795
  br label %L4799
L4799:
  %r4809 = load i64, ptr %t4795
  ret i64 %r4809
}
define i64 @rt_vec_drop_elem(i64 %a119,i64 %a120) {
entry:
  %t4810 = alloca i64
  %t4811 = alloca i64
  %t4813 = alloca i64
  %t4814 = alloca i64
  %t4819 = alloca i64
  %t4827 = alloca i64
  %t4830 = alloca i64
  %t4832 = alloca i64
  %t4833 = alloca i64
  %t4838 = alloca i64
  %t4846 = alloca i64
  %t4849 = alloca i64
  %t4851 = alloca i64
  %t4852 = alloca i64
  %t4857 = alloca i64
  %t4864 = alloca i64
  %t4867 = alloca i64
  %t4868 = alloca i64
  %t4873 = alloca i64
  %t4881 = alloca i64
  %t4883 = alloca i64
  %t4885 = alloca i64
  %t4876 = alloca i64
  %t4886 = alloca i64
  %t4889 = alloca i64
  %t4892 = alloca i64
  %t4895 = alloca i64
  %t4860 = alloca i64
  %t4841 = alloca i64
  %t4822 = alloca i64
  store i64 %a119, ptr %t4810
  store i64 %a120, ptr %t4811
  %r4812 = load i64, ptr %t4810
  store i64 %r4812, ptr %t4813
  store i64 3, ptr %t4814
  %r4815 = load i64, ptr %t4813
  %r4816 = load i64, ptr %t4814
  %r4817 = icmp eq i64 %r4815, %r4816
  %r4818 = zext i1 %r4817 to i64
  store i64 %r4818, ptr %t4819
  %r4820 = load i64, ptr %t4819
  %r4821 = icmp ne i64 %r4820, 0
  store i64 zeroinitializer, ptr %t4822
  br i1 %r4821, label %L4823, label %L4824
L4823:
  %r4826 = load i64, ptr %t4811
  store i64 %r4826, ptr %t4827
  %r4828 = load i64, ptr %t4827
  %r4829 = call i64 @rt_str_free(i64 %r4828)
  store i64 %r4829, ptr %t4830
  store i64 0, ptr %t4822
  br label %L4825
L4824:
  %r4831 = load i64, ptr %t4810
  store i64 %r4831, ptr %t4832
  store i64 1000000, ptr %t4833
  %r4834 = load i64, ptr %t4832
  %r4835 = load i64, ptr %t4833
  %r4836 = icmp sge i64 %r4834, %r4835
  %r4837 = zext i1 %r4836 to i64
  store i64 %r4837, ptr %t4838
  %r4839 = load i64, ptr %t4838
  %r4840 = icmp ne i64 %r4839, 0
  store i64 zeroinitializer, ptr %t4841
  br i1 %r4840, label %L4842, label %L4843
L4842:
  %r4845 = load i64, ptr %t4811
  store i64 %r4845, ptr %t4846
  %r4847 = load i64, ptr %t4846
  %r4848 = call i64 @rt_vec_free(i64 %r4847)
  store i64 %r4848, ptr %t4849
  store i64 0, ptr %t4841
  br label %L4844
L4843:
  %r4850 = load i64, ptr %t4810
  store i64 %r4850, ptr %t4851
  store i64 1000, ptr %t4852
  %r4853 = load i64, ptr %t4851
  %r4854 = load i64, ptr %t4852
  %r4855 = icmp sge i64 %r4853, %r4854
  %r4856 = zext i1 %r4855 to i64
  store i64 %r4856, ptr %t4857
  %r4858 = load i64, ptr %t4857
  %r4859 = icmp ne i64 %r4858, 0
  store i64 zeroinitializer, ptr %t4860
  br i1 %r4859, label %L4861, label %L4863
L4861:
  store i64 12, ptr %t4864
  %r4865 = load i64, ptr %t4864
  %r4866 = call i64 @rt_st(i64 %r4865)
  store i64 %r4866, ptr %t4867
  store i64 0, ptr %t4868
  %r4869 = load i64, ptr %t4867
  %r4870 = load i64, ptr %t4868
  %r4871 = icmp eq i64 %r4869, %r4870
  %r4872 = zext i1 %r4871 to i64
  store i64 %r4872, ptr %t4873
  %r4874 = load i64, ptr %t4873
  %r4875 = icmp ne i64 %r4874, 0
  store i64 zeroinitializer, ptr %t4876
  br i1 %r4875, label %L4877, label %L4879
L4877:
  %r4880 = call i64 @rt_m_prefix()
  store i64 %r4880, ptr %t4881
  %r4882 = call i64 @rt_m_drop_hook()
  store i64 %r4882, ptr %t4883
  %r4884 = call i64 @rt_die()
  store i64 %r4884, ptr %t4885
  store i64 0, ptr %t4876
  br label %L4879
L4879:
  store i64 12, ptr %t4886
  %r4887 = load i64, ptr %t4886
  %r4888 = call i64 @rt_st(i64 %r4887)
  store i64 %r4888, ptr %t4889
  %r4890 = load i64, ptr %t4889
  %r4891 = load i64, ptr %t4810
  store i64 %r4891, ptr %t4892
  %r4893 = load i64, ptr %t4892
  %r4894 = load i64, ptr %t4811
  store i64 %r4894, ptr %t4895
  %r4896 = load i64, ptr %t4895
  %r4897 = load i64, ptr %t4889
  %r4898 = load i64, ptr %t4892
  %r4899 = load i64, ptr %t4895
  call void @tr_call2v(i64 %r4897, i64 %r4898, i64 %r4899)
  store i64 0, ptr %t4860
  br label %L4863
L4863:
  %r4900 = load i64, ptr %t4860
  store i64 %r4900, ptr %t4841
  br label %L4844
L4844:
  %r4901 = load i64, ptr %t4841
  store i64 %r4901, ptr %t4822
  br label %L4825
L4825:
  %r4902 = load i64, ptr %t4822
  ret i64 %r4902
}
define i64 @rt_vec_copy_elem(i64 %a121,i64 %a122) {
entry:
  %t4903 = alloca i64
  %t4904 = alloca i64
  %t4906 = alloca i64
  %t4907 = alloca i64
  %t4912 = alloca i64
  %t4920 = alloca i64
  %t4923 = alloca i64
  %t4915 = alloca i64
  %t4927 = alloca i64
  %t4928 = alloca i64
  %t4933 = alloca i64
  %t4941 = alloca i64
  %t4944 = alloca i64
  %t4936 = alloca i64
  %t4948 = alloca i64
  %t4949 = alloca i64
  %t4954 = alloca i64
  %t4961 = alloca i64
  %t4964 = alloca i64
  %t4965 = alloca i64
  %t4970 = alloca i64
  %t4978 = alloca i64
  %t4980 = alloca i64
  %t4982 = alloca i64
  %t4973 = alloca i64
  %t4983 = alloca i64
  %t4986 = alloca i64
  %t4989 = alloca i64
  %t4992 = alloca i64
  %t4998 = alloca i64
  %t4957 = alloca i64
  %t5002 = alloca i64
  store i64 %a121, ptr %t4903
  store i64 %a122, ptr %t4904
  %r4905 = load i64, ptr %t4903
  store i64 %r4905, ptr %t4906
  store i64 3, ptr %t4907
  %r4908 = load i64, ptr %t4906
  %r4909 = load i64, ptr %t4907
  %r4910 = icmp eq i64 %r4908, %r4909
  %r4911 = zext i1 %r4910 to i64
  store i64 %r4911, ptr %t4912
  %r4913 = load i64, ptr %t4912
  %r4914 = icmp ne i64 %r4913, 0
  store i64 zeroinitializer, ptr %t4915
  br i1 %r4914, label %L4916, label %L4918
L4916:
  %r4919 = load i64, ptr %t4904
  store i64 %r4919, ptr %t4920
  %r4921 = load i64, ptr %t4920
  %r4922 = call i64 @rt_str_copy(i64 %r4921)
  store i64 %r4922, ptr %t4923
  %r4924 = load i64, ptr %t4923
  ret i64 %r4924
L4925:
  store i64 0, ptr %t4915
  br label %L4918
L4918:
  %r4926 = load i64, ptr %t4903
  store i64 %r4926, ptr %t4927
  store i64 1000000, ptr %t4928
  %r4929 = load i64, ptr %t4927
  %r4930 = load i64, ptr %t4928
  %r4931 = icmp sge i64 %r4929, %r4930
  %r4932 = zext i1 %r4931 to i64
  store i64 %r4932, ptr %t4933
  %r4934 = load i64, ptr %t4933
  %r4935 = icmp ne i64 %r4934, 0
  store i64 zeroinitializer, ptr %t4936
  br i1 %r4935, label %L4937, label %L4939
L4937:
  %r4940 = load i64, ptr %t4904
  store i64 %r4940, ptr %t4941
  %r4942 = load i64, ptr %t4941
  %r4943 = call i64 @rt_vec_copy(i64 %r4942)
  store i64 %r4943, ptr %t4944
  %r4945 = load i64, ptr %t4944
  ret i64 %r4945
L4946:
  store i64 0, ptr %t4936
  br label %L4939
L4939:
  %r4947 = load i64, ptr %t4903
  store i64 %r4947, ptr %t4948
  store i64 1000, ptr %t4949
  %r4950 = load i64, ptr %t4948
  %r4951 = load i64, ptr %t4949
  %r4952 = icmp sge i64 %r4950, %r4951
  %r4953 = zext i1 %r4952 to i64
  store i64 %r4953, ptr %t4954
  %r4955 = load i64, ptr %t4954
  %r4956 = icmp ne i64 %r4955, 0
  store i64 zeroinitializer, ptr %t4957
  br i1 %r4956, label %L4958, label %L4960
L4958:
  store i64 11, ptr %t4961
  %r4962 = load i64, ptr %t4961
  %r4963 = call i64 @rt_st(i64 %r4962)
  store i64 %r4963, ptr %t4964
  store i64 0, ptr %t4965
  %r4966 = load i64, ptr %t4964
  %r4967 = load i64, ptr %t4965
  %r4968 = icmp eq i64 %r4966, %r4967
  %r4969 = zext i1 %r4968 to i64
  store i64 %r4969, ptr %t4970
  %r4971 = load i64, ptr %t4970
  %r4972 = icmp ne i64 %r4971, 0
  store i64 zeroinitializer, ptr %t4973
  br i1 %r4972, label %L4974, label %L4976
L4974:
  %r4977 = call i64 @rt_m_prefix()
  store i64 %r4977, ptr %t4978
  %r4979 = call i64 @rt_m_copy_hook()
  store i64 %r4979, ptr %t4980
  %r4981 = call i64 @rt_die()
  store i64 %r4981, ptr %t4982
  store i64 0, ptr %t4973
  br label %L4976
L4976:
  store i64 11, ptr %t4983
  %r4984 = load i64, ptr %t4983
  %r4985 = call i64 @rt_st(i64 %r4984)
  store i64 %r4985, ptr %t4986
  %r4987 = load i64, ptr %t4986
  %r4988 = load i64, ptr %t4903
  store i64 %r4988, ptr %t4989
  %r4990 = load i64, ptr %t4989
  %r4991 = load i64, ptr %t4904
  store i64 %r4991, ptr %t4992
  %r4993 = load i64, ptr %t4992
  %r4994 = load i64, ptr %t4986
  %r4995 = load i64, ptr %t4989
  %r4996 = load i64, ptr %t4992
  %r4997 = call i64 @tr_call2(i64 %r4994, i64 %r4995, i64 %r4996)
  store i64 %r4997, ptr %t4998
  %r4999 = load i64, ptr %t4998
  ret i64 %r4999
L5000:
  store i64 0, ptr %t4957
  br label %L4960
L4960:
  %r5001 = load i64, ptr %t4904
  store i64 %r5001, ptr %t5002
  %r5003 = load i64, ptr %t5002
  ret i64 %r5003
}
define i64 @rt_vec_free(i64 %a123) {
entry:
  %t5004 = alloca i64
  %t5006 = alloca i64
  %t5007 = alloca i64
  %t5012 = alloca i64
  %t5019 = alloca i64
  %t5015 = alloca i64
  %t5023 = alloca i64
  %t5026 = alloca i64
  %t5028 = alloca i64
  %t5030 = alloca i64
  %t5033 = alloca i64
  %t5035 = alloca i64
  %t5037 = alloca i64
  %t5039 = alloca i64
  %t5042 = alloca i64
  %t5045 = alloca i64
  %t5047 = alloca i64
  %t5048 = alloca i64
  %t5050 = alloca i64
  %t5052 = alloca i64
  %t5055 = alloca i64
  %t5063 = alloca i64
  %t5058 = alloca i64
  %t5069 = alloca i64
  %t5071 = alloca i64
  %t5076 = alloca i64
  %t5080 = alloca i64
  %t5083 = alloca i64
  %t5086 = alloca i64
  %t5088 = alloca i64
  %t5091 = alloca i64
  %t5094 = alloca i64
  %t5097 = alloca i64
  %t5100 = alloca i64
  %t5103 = alloca i64
  %t5106 = alloca i64
  %t5107 = alloca i64
  %t5111 = alloca i64
  %t5114 = alloca i64
  %t5117 = alloca i64
  %t5119 = alloca i64
  %t5121 = alloca i64
  %t5123 = alloca i64
  %t5126 = alloca i64
  %t5129 = alloca i64
  %t5133 = alloca i64
  %t5135 = alloca i64
  %t5138 = alloca i64
  %t5140 = alloca i64
  %t5143 = alloca i64
  %t5145 = alloca i64
  %t5147 = alloca i64
  %t5150 = alloca i64
  %t5152 = alloca i64
  %t5155 = alloca i64
  %t5157 = alloca i64
  %t5159 = alloca i64
  %t5162 = alloca i64
  %t5163 = alloca i64
  %t5167 = alloca i64
  %t5170 = alloca i64
  %t5171 = alloca i64
  %t5174 = alloca i64
  %t5175 = alloca i64
  %t5179 = alloca i64
  %t5182 = alloca i64
  %t5183 = alloca i64
  %t5185 = alloca i64
  %t5188 = alloca i64
  %t5189 = alloca i64
  %t5193 = alloca i64
  %t5196 = alloca i64
  %t5197 = alloca i64
  store i64 %a123, ptr %t5004
  %r5005 = load i64, ptr %t5004
  store i64 %r5005, ptr %t5006
  store i64 -1, ptr %t5007
  %r5008 = load i64, ptr %t5006
  %r5009 = load i64, ptr %t5007
  %r5010 = icmp eq i64 %r5008, %r5009
  %r5011 = zext i1 %r5010 to i64
  store i64 %r5011, ptr %t5012
  %r5013 = load i64, ptr %t5012
  %r5014 = icmp ne i64 %r5013, 0
  store i64 zeroinitializer, ptr %t5015
  br i1 %r5014, label %L5016, label %L5018
L5016:
  store i64 0, ptr %t5019
  %r5020 = load i64, ptr %t5019
  ret i64 %r5020
L5021:
  store i64 0, ptr %t5015
  br label %L5018
L5018:
  %r5022 = load i64, ptr %t5004
  store i64 %r5022, ptr %t5023
  %r5024 = load i64, ptr %t5023
  %r5025 = call i64 @rt_vec_obj(i64 %r5024)
  store i64 %r5025, ptr %t5026
  %r5027 = load i64, ptr %t5026
  store i64 %r5027, ptr %t5028
  %r5029 = load i64, ptr %t5028
  store i64 %r5029, ptr %t5030
  %r5031 = load i64, ptr %t5030
  %r5032 = call i64 @rt_peek(i64 %r5031)
  store i64 %r5032, ptr %t5033
  %r5034 = load i64, ptr %t5033
  store i64 %r5034, ptr %t5035
  %r5036 = load i64, ptr %t5028
  store i64 %r5036, ptr %t5037
  %r5038 = load i64, ptr %t5037
  store i64 3, ptr %t5039
  %r5040 = load i64, ptr %t5039
  %r5041 = call i64 @rt_at(i64 %r5038,i64 %r5040)
  store i64 %r5041, ptr %t5042
  %r5043 = load i64, ptr %t5042
  %r5044 = call i64 @rt_peek(i64 %r5043)
  store i64 %r5044, ptr %t5045
  %r5046 = load i64, ptr %t5045
  store i64 %r5046, ptr %t5047
  store i64 0, ptr %t5048
  %r5049 = load i64, ptr %t5048
  store i64 %r5049, ptr %t5050
  %r5051 = load i64, ptr %t5047
  store i64 %r5051, ptr %t5052
  %r5053 = load i64, ptr %t5052
  %r5054 = call i64 @rt_plain(i64 %r5053)
  store i64 %r5054, ptr %t5055
  %r5056 = load i64, ptr %t5055
  %r5057 = icmp ne i64 %r5056, 0
  store i64 zeroinitializer, ptr %t5058
  br i1 %r5057, label %L5059, label %L5061
L5059:
  %r5062 = load i64, ptr %t5035
  store i64 %r5062, ptr %t5063
  %r5064 = load i64, ptr %t5063
  store i64 %r5064, ptr %t5050
  store i64 0, ptr %t5058
  br label %L5061
L5061:
  br label %L5065
L5065:
  %r5068 = load i64, ptr %t5050
  store i64 %r5068, ptr %t5069
  %r5070 = load i64, ptr %t5035
  store i64 %r5070, ptr %t5071
  %r5072 = load i64, ptr %t5069
  %r5073 = load i64, ptr %t5071
  %r5074 = icmp slt i64 %r5072, %r5073
  %r5075 = zext i1 %r5074 to i64
  store i64 %r5075, ptr %t5076
  %r5077 = load i64, ptr %t5076
  %r5078 = icmp ne i64 %r5077, 0
  br i1 %r5078, label %L5066, label %L5067
L5066:
  %r5079 = load i64, ptr %t5047
  store i64 %r5079, ptr %t5080
  %r5081 = load i64, ptr %t5080
  %r5082 = load i64, ptr %t5004
  store i64 %r5082, ptr %t5083
  %r5084 = load i64, ptr %t5083
  %r5085 = call i64 @rt_v_slot(i64 %r5084)
  store i64 %r5085, ptr %t5086
  %r5087 = load i64, ptr %t5086
  store i64 2, ptr %t5088
  %r5089 = load i64, ptr %t5088
  %r5090 = call i64 @rt_at(i64 %r5087,i64 %r5089)
  store i64 %r5090, ptr %t5091
  %r5092 = load i64, ptr %t5091
  %r5093 = call i64 @rt_peek(i64 %r5092)
  store i64 %r5093, ptr %t5094
  %r5095 = load i64, ptr %t5094
  %r5096 = load i64, ptr %t5050
  store i64 %r5096, ptr %t5097
  %r5098 = load i64, ptr %t5097
  %r5099 = call i64 @rt_at(i64 %r5095,i64 %r5098)
  store i64 %r5099, ptr %t5100
  %r5101 = load i64, ptr %t5100
  %r5102 = call i64 @rt_peek(i64 %r5101)
  store i64 %r5102, ptr %t5103
  %r5104 = load i64, ptr %t5103
  %r5105 = call i64 @rt_vec_drop_elem(i64 %r5081,i64 %r5104)
  store i64 %r5105, ptr %t5106
  store i64 1, ptr %t5107
  %r5108 = load i64, ptr %t5050
  %r5109 = load i64, ptr %t5107
  %r5110 = call i64 @rt_wadd(i64 %r5108, i64 %r5109, i64 7)
  store i64 %r5110, ptr %t5111
  %r5112 = load i64, ptr %t5111
  store i64 %r5112, ptr %t5050
  br label %L5065
L5067:
  %r5113 = load i64, ptr %t5004
  store i64 %r5113, ptr %t5114
  %r5115 = load i64, ptr %t5114
  %r5116 = call i64 @rt_v_slot(i64 %r5115)
  store i64 %r5116, ptr %t5117
  %r5118 = load i64, ptr %t5117
  store i64 %r5118, ptr %t5119
  %r5120 = load i64, ptr %t5119
  store i64 %r5120, ptr %t5121
  %r5122 = load i64, ptr %t5121
  store i64 2, ptr %t5123
  %r5124 = load i64, ptr %t5123
  %r5125 = call i64 @rt_at(i64 %r5122,i64 %r5124)
  store i64 %r5125, ptr %t5126
  %r5127 = load i64, ptr %t5126
  %r5128 = call i64 @rt_peek(i64 %r5127)
  store i64 %r5128, ptr %t5129
  %r5130 = load i64, ptr %t5129
  %r5131 = load i64, ptr %t5129
  call void @free(i64 %r5131)
  %r5132 = load i64, ptr %t5119
  store i64 %r5132, ptr %t5133
  %r5134 = load i64, ptr %t5133
  store i64 2, ptr %t5135
  %r5136 = load i64, ptr %t5135
  %r5137 = call i64 @rt_at(i64 %r5134,i64 %r5136)
  store i64 %r5137, ptr %t5138
  %r5139 = load i64, ptr %t5138
  store i64 0, ptr %t5140
  %r5141 = load i64, ptr %t5140
  %r5142 = call i64 @rt_poke(i64 %r5139,i64 %r5141)
  store i64 %r5142, ptr %t5143
  %r5144 = load i64, ptr %t5119
  store i64 %r5144, ptr %t5145
  %r5146 = load i64, ptr %t5145
  store i64 1, ptr %t5147
  %r5148 = load i64, ptr %t5147
  %r5149 = call i64 @rt_at(i64 %r5146,i64 %r5148)
  store i64 %r5149, ptr %t5150
  %r5151 = load i64, ptr %t5150
  store i64 -1, ptr %t5152
  %r5153 = load i64, ptr %t5152
  %r5154 = call i64 @rt_poke(i64 %r5151,i64 %r5153)
  store i64 %r5154, ptr %t5155
  %r5156 = load i64, ptr %t5119
  store i64 %r5156, ptr %t5157
  %r5158 = load i64, ptr %t5157
  store i64 8, ptr %t5159
  %r5160 = load i64, ptr %t5159
  %r5161 = call i64 @rt_st(i64 %r5160)
  store i64 %r5161, ptr %t5162
  store i64 1, ptr %t5163
  %r5164 = load i64, ptr %t5162
  %r5165 = load i64, ptr %t5163
  %r5166 = call i64 @rt_wsub(i64 %r5164, i64 %r5165, i64 7)
  store i64 %r5166, ptr %t5167
  %r5168 = load i64, ptr %t5167
  %r5169 = call i64 @rt_poke(i64 %r5158,i64 %r5168)
  store i64 %r5169, ptr %t5170
  store i64 8, ptr %t5171
  %r5172 = load i64, ptr %t5171
  %r5173 = load i64, ptr %t5004
  store i64 %r5173, ptr %t5174
  store i64 1, ptr %t5175
  %r5176 = load i64, ptr %t5174
  %r5177 = load i64, ptr %t5175
  %r5178 = call i64 @rt_wadd(i64 %r5176, i64 %r5177, i64 7)
  store i64 %r5178, ptr %t5179
  %r5180 = load i64, ptr %t5179
  %r5181 = call i64 @rt_set_st(i64 %r5172,i64 %r5180)
  store i64 %r5181, ptr %t5182
  store i64 9, ptr %t5183
  %r5184 = load i64, ptr %t5183
  store i64 9, ptr %t5185
  %r5186 = load i64, ptr %t5185
  %r5187 = call i64 @rt_st(i64 %r5186)
  store i64 %r5187, ptr %t5188
  store i64 1, ptr %t5189
  %r5190 = load i64, ptr %t5188
  %r5191 = load i64, ptr %t5189
  %r5192 = call i64 @rt_wsub(i64 %r5190, i64 %r5191, i64 7)
  store i64 %r5192, ptr %t5193
  %r5194 = load i64, ptr %t5193
  %r5195 = call i64 @rt_set_st(i64 %r5184,i64 %r5194)
  store i64 %r5195, ptr %t5196
  store i64 0, ptr %t5197
  %r5198 = load i64, ptr %t5197
  ret i64 %r5198
}
define i64 @rt_vec_len(i64 %a124) {
entry:
  %t5199 = alloca i64
  %t5201 = alloca i64
  %t5204 = alloca i64
  %t5207 = alloca i64
  store i64 %a124, ptr %t5199
  %r5200 = load i64, ptr %t5199
  store i64 %r5200, ptr %t5201
  %r5202 = load i64, ptr %t5201
  %r5203 = call i64 @rt_vec_obj(i64 %r5202)
  store i64 %r5203, ptr %t5204
  %r5205 = load i64, ptr %t5204
  %r5206 = call i64 @rt_peek(i64 %r5205)
  store i64 %r5206, ptr %t5207
  %r5208 = load i64, ptr %t5207
  ret i64 %r5208
}
define i64 @rt_vec_room(i64 %a125,i64 %a126) {
entry:
  %t5209 = alloca i64
  %t5210 = alloca i64
  %t5212 = alloca i64
  %t5214 = alloca i64
  %t5216 = alloca i64
  %t5219 = alloca i64
  %t5222 = alloca i64
  %t5227 = alloca i64
  %t5235 = alloca i64
  %t5237 = alloca i64
  %t5240 = alloca i64
  %t5243 = alloca i64
  %t5246 = alloca i64
  %t5248 = alloca i64
  %t5251 = alloca i64
  %t5253 = alloca i64
  %t5255 = alloca i64
  %t5257 = alloca i64
  %t5258 = alloca i64
  %t5262 = alloca i64
  %t5267 = alloca i64
  %t5275 = alloca i64
  %t5270 = alloca i64
  %t5277 = alloca i64
  %t5279 = alloca i64
  %t5282 = alloca i64
  %t5285 = alloca i64
  %t5287 = alloca i64
  %t5290 = alloca i64
  %t5293 = alloca i64
  %t5296 = alloca i64
  %t5297 = alloca i64
  %t5301 = alloca i64
  %t5304 = alloca i64
  %t5307 = alloca i64
  %t5309 = alloca i64
  %t5311 = alloca i64
  %t5314 = alloca i64
  %t5317 = alloca i64
  %t5320 = alloca i64
  %t5230 = alloca i64
  store i64 %a125, ptr %t5209
  store i64 %a126, ptr %t5210
  %r5211 = load i64, ptr %t5210
  store i64 %r5211, ptr %t5212
  %r5213 = load i64, ptr %t5209
  store i64 %r5213, ptr %t5214
  %r5215 = load i64, ptr %t5214
  store i64 1, ptr %t5216
  %r5217 = load i64, ptr %t5216
  %r5218 = call i64 @rt_at(i64 %r5215,i64 %r5217)
  store i64 %r5218, ptr %t5219
  %r5220 = load i64, ptr %t5219
  %r5221 = call i64 @rt_peek(i64 %r5220)
  store i64 %r5221, ptr %t5222
  %r5223 = load i64, ptr %t5212
  %r5224 = load i64, ptr %t5222
  %r5225 = icmp sgt i64 %r5223, %r5224
  %r5226 = zext i1 %r5225 to i64
  store i64 %r5226, ptr %t5227
  %r5228 = load i64, ptr %t5227
  %r5229 = icmp ne i64 %r5228, 0
  store i64 zeroinitializer, ptr %t5230
  br i1 %r5229, label %L5231, label %L5233
L5231:
  %r5234 = load i64, ptr %t5209
  store i64 %r5234, ptr %t5235
  %r5236 = load i64, ptr %t5235
  store i64 1, ptr %t5237
  %r5238 = load i64, ptr %t5237
  %r5239 = call i64 @rt_at(i64 %r5236,i64 %r5238)
  store i64 %r5239, ptr %t5240
  %r5241 = load i64, ptr %t5240
  %r5242 = call i64 @rt_peek(i64 %r5241)
  store i64 %r5242, ptr %t5243
  %r5244 = load i64, ptr %t5243
  %r5245 = load i64, ptr %t5210
  store i64 %r5245, ptr %t5246
  %r5247 = load i64, ptr %t5246
  store i64 8, ptr %t5248
  %r5249 = load i64, ptr %t5248
  %r5250 = call i64 @rt_grown_cap(i64 %r5244,i64 %r5247,i64 %r5249)
  store i64 %r5250, ptr %t5251
  %r5252 = load i64, ptr %t5251
  store i64 %r5252, ptr %t5253
  %r5254 = load i64, ptr %t5253
  store i64 %r5254, ptr %t5255
  %r5256 = call i64 @rt_max_word()
  store i64 %r5256, ptr %t5257
  store i64 8, ptr %t5258
  %r5259 = load i64, ptr %t5257
  %r5260 = load i64, ptr %t5258
  %r5261 = call i64 @rt_wquotient(i64 %r5259, i64 %r5260, i64 7)
  store i64 %r5261, ptr %t5262
  %r5263 = load i64, ptr %t5255
  %r5264 = load i64, ptr %t5262
  %r5265 = icmp sgt i64 %r5263, %r5264
  %r5266 = zext i1 %r5265 to i64
  store i64 %r5266, ptr %t5267
  %r5268 = load i64, ptr %t5267
  %r5269 = icmp ne i64 %r5268, 0
  store i64 zeroinitializer, ptr %t5270
  br i1 %r5269, label %L5271, label %L5273
L5271:
  %r5274 = call i64 @rt_sv_fail()
  store i64 %r5274, ptr %t5275
  store i64 0, ptr %t5270
  br label %L5273
L5273:
  %r5276 = load i64, ptr %t5209
  store i64 %r5276, ptr %t5277
  %r5278 = load i64, ptr %t5277
  store i64 2, ptr %t5279
  %r5280 = load i64, ptr %t5279
  %r5281 = call i64 @rt_at(i64 %r5278,i64 %r5280)
  store i64 %r5281, ptr %t5282
  %r5283 = load i64, ptr %t5282
  %r5284 = load i64, ptr %t5209
  store i64 %r5284, ptr %t5285
  %r5286 = load i64, ptr %t5285
  store i64 2, ptr %t5287
  %r5288 = load i64, ptr %t5287
  %r5289 = call i64 @rt_at(i64 %r5286,i64 %r5288)
  store i64 %r5289, ptr %t5290
  %r5291 = load i64, ptr %t5290
  %r5292 = call i64 @rt_peek(i64 %r5291)
  store i64 %r5292, ptr %t5293
  %r5294 = load i64, ptr %t5293
  %r5295 = load i64, ptr %t5253
  store i64 %r5295, ptr %t5296
  store i64 8, ptr %t5297
  %r5298 = load i64, ptr %t5296
  %r5299 = load i64, ptr %t5297
  %r5300 = call i64 @rt_wmul(i64 %r5298, i64 %r5299, i64 7)
  store i64 %r5300, ptr %t5301
  %r5302 = load i64, ptr %t5301
  %r5303 = call i64 @rt_resize(i64 %r5294,i64 %r5302)
  store i64 %r5303, ptr %t5304
  %r5305 = load i64, ptr %t5304
  %r5306 = call i64 @rt_poke(i64 %r5283,i64 %r5305)
  store i64 %r5306, ptr %t5307
  %r5308 = load i64, ptr %t5209
  store i64 %r5308, ptr %t5309
  %r5310 = load i64, ptr %t5309
  store i64 1, ptr %t5311
  %r5312 = load i64, ptr %t5311
  %r5313 = call i64 @rt_at(i64 %r5310,i64 %r5312)
  store i64 %r5313, ptr %t5314
  %r5315 = load i64, ptr %t5314
  %r5316 = load i64, ptr %t5253
  store i64 %r5316, ptr %t5317
  %r5318 = load i64, ptr %t5317
  %r5319 = call i64 @rt_poke(i64 %r5315,i64 %r5318)
  store i64 %r5319, ptr %t5320
  store i64 0, ptr %t5230
  br label %L5233
L5233:
  %r5321 = load i64, ptr %t5230
  ret i64 %r5321
}
define i64 @rt_vec_push(i64 %a127,i64 %a128) {
entry:
  %t5322 = alloca i64
  %t5323 = alloca i64
  %t5325 = alloca i64
  %t5328 = alloca i64
  %t5330 = alloca i64
  %t5332 = alloca i64
  %t5335 = alloca i64
  %t5337 = alloca i64
  %t5339 = alloca i64
  %t5342 = alloca i64
  %t5343 = alloca i64
  %t5347 = alloca i64
  %t5350 = alloca i64
  %t5352 = alloca i64
  %t5354 = alloca i64
  %t5357 = alloca i64
  %t5360 = alloca i64
  %t5363 = alloca i64
  %t5366 = alloca i64
  %t5369 = alloca i64
  %t5372 = alloca i64
  %t5374 = alloca i64
  %t5377 = alloca i64
  %t5378 = alloca i64
  %t5382 = alloca i64
  %t5385 = alloca i64
  %t5386 = alloca i64
  store i64 %a127, ptr %t5322
  store i64 %a128, ptr %t5323
  %r5324 = load i64, ptr %t5322
  store i64 %r5324, ptr %t5325
  %r5326 = load i64, ptr %t5325
  %r5327 = call i64 @rt_vec_obj(i64 %r5326)
  store i64 %r5327, ptr %t5328
  %r5329 = load i64, ptr %t5328
  store i64 %r5329, ptr %t5330
  %r5331 = load i64, ptr %t5330
  store i64 %r5331, ptr %t5332
  %r5333 = load i64, ptr %t5332
  %r5334 = call i64 @rt_peek(i64 %r5333)
  store i64 %r5334, ptr %t5335
  %r5336 = load i64, ptr %t5335
  store i64 %r5336, ptr %t5337
  %r5338 = load i64, ptr %t5330
  store i64 %r5338, ptr %t5339
  %r5340 = load i64, ptr %t5339
  %r5341 = load i64, ptr %t5337
  store i64 %r5341, ptr %t5342
  store i64 1, ptr %t5343
  %r5344 = load i64, ptr %t5342
  %r5345 = load i64, ptr %t5343
  %r5346 = call i64 @rt_wadd(i64 %r5344, i64 %r5345, i64 7)
  store i64 %r5346, ptr %t5347
  %r5348 = load i64, ptr %t5347
  %r5349 = call i64 @rt_vec_room(i64 %r5340,i64 %r5348)
  store i64 %r5349, ptr %t5350
  %r5351 = load i64, ptr %t5330
  store i64 %r5351, ptr %t5352
  %r5353 = load i64, ptr %t5352
  store i64 2, ptr %t5354
  %r5355 = load i64, ptr %t5354
  %r5356 = call i64 @rt_at(i64 %r5353,i64 %r5355)
  store i64 %r5356, ptr %t5357
  %r5358 = load i64, ptr %t5357
  %r5359 = call i64 @rt_peek(i64 %r5358)
  store i64 %r5359, ptr %t5360
  %r5361 = load i64, ptr %t5360
  %r5362 = load i64, ptr %t5337
  store i64 %r5362, ptr %t5363
  %r5364 = load i64, ptr %t5363
  %r5365 = call i64 @rt_at(i64 %r5361,i64 %r5364)
  store i64 %r5365, ptr %t5366
  %r5367 = load i64, ptr %t5366
  %r5368 = load i64, ptr %t5323
  store i64 %r5368, ptr %t5369
  %r5370 = load i64, ptr %t5369
  %r5371 = call i64 @rt_poke(i64 %r5367,i64 %r5370)
  store i64 %r5371, ptr %t5372
  %r5373 = load i64, ptr %t5330
  store i64 %r5373, ptr %t5374
  %r5375 = load i64, ptr %t5374
  %r5376 = load i64, ptr %t5337
  store i64 %r5376, ptr %t5377
  store i64 1, ptr %t5378
  %r5379 = load i64, ptr %t5377
  %r5380 = load i64, ptr %t5378
  %r5381 = call i64 @rt_wadd(i64 %r5379, i64 %r5380, i64 7)
  store i64 %r5381, ptr %t5382
  %r5383 = load i64, ptr %t5382
  %r5384 = call i64 @rt_poke(i64 %r5375,i64 %r5383)
  store i64 %r5384, ptr %t5385
  store i64 0, ptr %t5386
  %r5387 = load i64, ptr %t5386
  ret i64 %r5387
}
define i64 @rt_oob(i64 %a129) {
entry:
  %t5388 = alloca i64
  %t5390 = alloca i64
  %t5392 = alloca i64
  %t5394 = alloca i64
  %t5397 = alloca i64
  %t5399 = alloca i64
  store i64 %a129, ptr %t5388
  %r5389 = call i64 @rt_m_prefix()
  store i64 %r5389, ptr %t5390
  %r5391 = call i64 @rt_m_oob()
  store i64 %r5391, ptr %t5392
  %r5393 = load i64, ptr %t5388
  store i64 %r5393, ptr %t5394
  %r5395 = load i64, ptr %t5394
  %r5396 = call i64 @rt_err_int(i64 %r5395)
  store i64 %r5396, ptr %t5397
  %r5398 = call i64 @rt_die()
  store i64 %r5398, ptr %t5399
  %r5400 = load i64, ptr %t5399
  ret i64 %r5400
}
define i64 @rt_vec_get(i64 %a130,i64 %a131) {
entry:
  %t5401 = alloca i64
  %t5402 = alloca i64
  %t5404 = alloca i64
  %t5407 = alloca i64
  %t5409 = alloca i64
  %t5411 = alloca i64
  %t5414 = alloca i64
  %t5419 = alloca i64
  %t5422 = alloca i64
  store i64 %a130, ptr %t5401
  store i64 %a131, ptr %t5402
  %r5403 = load i64, ptr %t5401
  store i64 %r5403, ptr %t5404
  %r5405 = load i64, ptr %t5404
  %r5406 = call i64 @rt_vec_obj(i64 %r5405)
  store i64 %r5406, ptr %t5407
  %r5408 = load i64, ptr %t5407
  store i64 %r5408, ptr %t5409
  %r5410 = load i64, ptr %t5409
  store i64 %r5410, ptr %t5411
  %r5412 = load i64, ptr %t5411
  %r5413 = load i64, ptr %t5402
  store i64 %r5413, ptr %t5414
  %r5415 = load i64, ptr %t5414
  %r5416 = load i64, ptr %t5411
  %r5417 = load i64, ptr %t5414
  %r5418 = call i64 @tr_vec_place(i64 %r5416, i64 %r5417)
  store i64 %r5418, ptr %t5419
  %r5420 = load i64, ptr %t5419
  %r5421 = call i64 @rt_peek(i64 %r5420)
  store i64 %r5421, ptr %t5422
  %r5423 = load i64, ptr %t5422
  ret i64 %r5423
}
define i64 @rt_vec_set(i64 %a132,i64 %a133,i64 %a134) {
entry:
  %t5424 = alloca i64
  %t5425 = alloca i64
  %t5426 = alloca i64
  %t5428 = alloca i64
  %t5431 = alloca i64
  %t5433 = alloca i64
  %t5435 = alloca i64
  %t5438 = alloca i64
  %t5443 = alloca i64
  %t5446 = alloca i64
  %t5449 = alloca i64
  %t5450 = alloca i64
  store i64 %a132, ptr %t5424
  store i64 %a133, ptr %t5425
  store i64 %a134, ptr %t5426
  %r5427 = load i64, ptr %t5424
  store i64 %r5427, ptr %t5428
  %r5429 = load i64, ptr %t5428
  %r5430 = call i64 @rt_vec_obj(i64 %r5429)
  store i64 %r5430, ptr %t5431
  %r5432 = load i64, ptr %t5431
  store i64 %r5432, ptr %t5433
  %r5434 = load i64, ptr %t5433
  store i64 %r5434, ptr %t5435
  %r5436 = load i64, ptr %t5435
  %r5437 = load i64, ptr %t5425
  store i64 %r5437, ptr %t5438
  %r5439 = load i64, ptr %t5438
  %r5440 = load i64, ptr %t5435
  %r5441 = load i64, ptr %t5438
  %r5442 = call i64 @tr_vec_place(i64 %r5440, i64 %r5441)
  store i64 %r5442, ptr %t5443
  %r5444 = load i64, ptr %t5443
  %r5445 = load i64, ptr %t5426
  store i64 %r5445, ptr %t5446
  %r5447 = load i64, ptr %t5446
  %r5448 = call i64 @rt_poke(i64 %r5444,i64 %r5447)
  store i64 %r5448, ptr %t5449
  store i64 0, ptr %t5450
  %r5451 = load i64, ptr %t5450
  ret i64 %r5451
}
define i64 @rt_vec_pushk(i64 %a135,i64 %a136,i64 %a137) {
entry:
  %t5452 = alloca i64
  %t5453 = alloca i64
  %t5454 = alloca i64
  %t5456 = alloca i64
  %t5459 = alloca i64
  %t5461 = alloca i64
  %t5464 = alloca i64
  %t5467 = alloca i64
  %t5470 = alloca i64
  %t5472 = alloca i64
  %t5475 = alloca i64
  %t5478 = alloca i64
  store i64 %a135, ptr %t5452
  store i64 %a136, ptr %t5453
  store i64 %a137, ptr %t5454
  %r5455 = load i64, ptr %t5452
  store i64 %r5455, ptr %t5456
  %r5457 = load i64, ptr %t5456
  %r5458 = call i64 @rt_vec_obj(i64 %r5457)
  store i64 %r5458, ptr %t5459
  %r5460 = load i64, ptr %t5459
  store i64 3, ptr %t5461
  %r5462 = load i64, ptr %t5461
  %r5463 = call i64 @rt_at(i64 %r5460,i64 %r5462)
  store i64 %r5463, ptr %t5464
  %r5465 = load i64, ptr %t5464
  %r5466 = load i64, ptr %t5454
  store i64 %r5466, ptr %t5467
  %r5468 = load i64, ptr %t5467
  %r5469 = call i64 @rt_poke(i64 %r5465,i64 %r5468)
  store i64 %r5469, ptr %t5470
  %r5471 = load i64, ptr %t5452
  store i64 %r5471, ptr %t5472
  %r5473 = load i64, ptr %t5472
  %r5474 = load i64, ptr %t5453
  store i64 %r5474, ptr %t5475
  %r5476 = load i64, ptr %t5475
  %r5477 = call i64 @rt_vec_push(i64 %r5473,i64 %r5476)
  store i64 %r5477, ptr %t5478
  %r5479 = load i64, ptr %t5478
  ret i64 %r5479
}
define i64 @rt_vec_set_own(i64 %a138,i64 %a139,i64 %a140,i64 %a141) {
entry:
  %t5480 = alloca i64
  %t5481 = alloca i64
  %t5482 = alloca i64
  %t5483 = alloca i64
  %t5485 = alloca i64
  %t5488 = alloca i64
  %t5490 = alloca i64
  %t5492 = alloca i64
  %t5495 = alloca i64
  %t5500 = alloca i64
  %t5502 = alloca i64
  %t5504 = alloca i64
  %t5506 = alloca i64
  %t5509 = alloca i64
  %t5512 = alloca i64
  %t5515 = alloca i64
  %t5517 = alloca i64
  %t5520 = alloca i64
  %t5528 = alloca i64
  %t5531 = alloca i64
  %t5534 = alloca i64
  %t5536 = alloca i64
  %t5539 = alloca i64
  %t5542 = alloca i64
  %t5545 = alloca i64
  %t5523 = alloca i64
  %t5546 = alloca i64
  store i64 %a138, ptr %t5480
  store i64 %a139, ptr %t5481
  store i64 %a140, ptr %t5482
  store i64 %a141, ptr %t5483
  %r5484 = load i64, ptr %t5480
  store i64 %r5484, ptr %t5485
  %r5486 = load i64, ptr %t5485
  %r5487 = call i64 @rt_vec_obj(i64 %r5486)
  store i64 %r5487, ptr %t5488
  %r5489 = load i64, ptr %t5488
  store i64 %r5489, ptr %t5490
  %r5491 = load i64, ptr %t5490
  store i64 %r5491, ptr %t5492
  %r5493 = load i64, ptr %t5492
  %r5494 = load i64, ptr %t5481
  store i64 %r5494, ptr %t5495
  %r5496 = load i64, ptr %t5495
  %r5497 = load i64, ptr %t5492
  %r5498 = load i64, ptr %t5495
  %r5499 = call i64 @tr_vec_place(i64 %r5497, i64 %r5498)
  store i64 %r5499, ptr %t5500
  %r5501 = load i64, ptr %t5500
  store i64 %r5501, ptr %t5502
  %r5503 = load i64, ptr %t5490
  store i64 %r5503, ptr %t5504
  %r5505 = load i64, ptr %t5504
  store i64 3, ptr %t5506
  %r5507 = load i64, ptr %t5506
  %r5508 = call i64 @rt_at(i64 %r5505,i64 %r5507)
  store i64 %r5508, ptr %t5509
  %r5510 = load i64, ptr %t5509
  %r5511 = load i64, ptr %t5483
  store i64 %r5511, ptr %t5512
  %r5513 = load i64, ptr %t5512
  %r5514 = call i64 @rt_poke(i64 %r5510,i64 %r5513)
  store i64 %r5514, ptr %t5515
  %r5516 = load i64, ptr %t5483
  store i64 %r5516, ptr %t5517
  %r5518 = load i64, ptr %t5517
  %r5519 = call i64 @rt_plain(i64 %r5518)
  store i64 %r5519, ptr %t5520
  %r5521 = load i64, ptr %t5520
  %r5522 = icmp ne i64 %r5521, 0
  store i64 zeroinitializer, ptr %t5523
  br i1 %r5522, label %L5524, label %L5525
L5524:
  %r5527 = load i64, ptr %t5502
  store i64 %r5527, ptr %t5528
  %r5529 = load i64, ptr %t5528
  %r5530 = load i64, ptr %t5482
  store i64 %r5530, ptr %t5531
  %r5532 = load i64, ptr %t5531
  %r5533 = call i64 @rt_poke(i64 %r5529,i64 %r5532)
  store i64 %r5533, ptr %t5534
  store i64 0, ptr %t5523
  br label %L5526
L5525:
  %r5535 = load i64, ptr %t5502
  store i64 %r5535, ptr %t5536
  %r5537 = load i64, ptr %t5536
  %r5538 = load i64, ptr %t5482
  store i64 %r5538, ptr %t5539
  %r5540 = load i64, ptr %t5539
  %r5541 = load i64, ptr %t5483
  store i64 %r5541, ptr %t5542
  %r5543 = load i64, ptr %t5542
  %r5544 = call i64 @rt_vec_replace(i64 %r5537,i64 %r5540,i64 %r5543)
  store i64 %r5544, ptr %t5545
  store i64 0, ptr %t5523
  br label %L5526
L5526:
  store i64 0, ptr %t5546
  %r5547 = load i64, ptr %t5546
  ret i64 %r5547
}
define i64 @rt_vec_replace(i64 %a142,i64 %a143,i64 %a144) {
entry:
  %t5548 = alloca i64
  %t5549 = alloca i64
  %t5550 = alloca i64
  %t5552 = alloca i64
  %t5555 = alloca i64
  %t5557 = alloca i64
  %t5559 = alloca i64
  %t5562 = alloca i64
  %t5565 = alloca i64
  %t5567 = alloca i64
  %t5570 = alloca i64
  %t5573 = alloca i64
  store i64 %a142, ptr %t5548
  store i64 %a143, ptr %t5549
  store i64 %a144, ptr %t5550
  %r5551 = load i64, ptr %t5548
  store i64 %r5551, ptr %t5552
  %r5553 = load i64, ptr %t5552
  %r5554 = call i64 @rt_peek(i64 %r5553)
  store i64 %r5554, ptr %t5555
  %r5556 = load i64, ptr %t5555
  store i64 %r5556, ptr %t5557
  %r5558 = load i64, ptr %t5548
  store i64 %r5558, ptr %t5559
  %r5560 = load i64, ptr %t5559
  %r5561 = load i64, ptr %t5549
  store i64 %r5561, ptr %t5562
  %r5563 = load i64, ptr %t5562
  %r5564 = call i64 @rt_poke(i64 %r5560,i64 %r5563)
  store i64 %r5564, ptr %t5565
  %r5566 = load i64, ptr %t5550
  store i64 %r5566, ptr %t5567
  %r5568 = load i64, ptr %t5567
  %r5569 = load i64, ptr %t5557
  store i64 %r5569, ptr %t5570
  %r5571 = load i64, ptr %t5570
  %r5572 = call i64 @rt_vec_drop_elem(i64 %r5568,i64 %r5571)
  store i64 %r5572, ptr %t5573
  ret i64 0
}
define i64 @rt_vec_repeat(i64 %a145,i64 %a146,i64 %a147,i64 %a148) {
entry:
  %t5574 = alloca i64
  %t5575 = alloca i64
  %t5576 = alloca i64
  %t5577 = alloca i64
  %t5579 = alloca i64
  %t5580 = alloca i64
  %t5585 = alloca i64
  %t5593 = alloca i64
  %t5596 = alloca i64
  %t5599 = alloca i64
  %t5600 = alloca i64
  %t5588 = alloca i64
  %t5604 = alloca i64
  %t5607 = alloca i64
  %t5615 = alloca i64
  %t5618 = alloca i64
  %t5620 = alloca i64
  %t5622 = alloca i64
  %t5625 = alloca i64
  %t5627 = alloca i64
  %t5629 = alloca i64
  %t5631 = alloca i64
  %t5632 = alloca i64
  %t5636 = alloca i64
  %t5638 = alloca i64
  %t5642 = alloca i64
  %t5647 = alloca i64
  %t5655 = alloca i64
  %t5650 = alloca i64
  %t5657 = alloca i64
  %t5659 = alloca i64
  %t5663 = alloca i64
  %t5665 = alloca i64
  %t5667 = alloca i64
  %t5670 = alloca i64
  %t5673 = alloca i64
  %t5675 = alloca i64
  %t5677 = alloca i64
  %t5680 = alloca i64
  %t5683 = alloca i64
  %t5686 = alloca i64
  %t5688 = alloca i64
  %t5690 = alloca i64
  %t5693 = alloca i64
  %t5696 = alloca i64
  %t5699 = alloca i64
  %t5702 = alloca i64
  %t5704 = alloca i64
  %t5706 = alloca i64
  %t5709 = alloca i64
  %t5712 = alloca i64
  %t5713 = alloca i64
  %t5715 = alloca i64
  %t5720 = alloca i64
  %t5722 = alloca i64
  %t5727 = alloca i64
  %t5731 = alloca i64
  %t5733 = alloca i64
  %t5735 = alloca i64
  %t5737 = alloca i64
  %t5739 = alloca i64
  %t5743 = alloca i64
  %t5748 = alloca i64
  %t5756 = alloca i64
  %t5758 = alloca i64
  %t5762 = alloca i64
  %t5751 = alloca i64
  %t5765 = alloca i64
  %t5768 = alloca i64
  %t5771 = alloca i64
  %t5774 = alloca i64
  %t5777 = alloca i64
  %t5778 = alloca i64
  %t5782 = alloca i64
  %t5788 = alloca i64
  %t5790 = alloca i64
  %t5794 = alloca i64
  %t5797 = alloca i64
  %t5800 = alloca i64
  %t5803 = alloca i64
  %t5804 = alloca i64
  %t5610 = alloca i64
  %t5808 = alloca i64
  %t5811 = alloca i64
  %t5814 = alloca i64
  %t5817 = alloca i64
  %t5818 = alloca i64
  %t5820 = alloca i64
  %t5825 = alloca i64
  %t5827 = alloca i64
  %t5832 = alloca i64
  %t5836 = alloca i64
  %t5839 = alloca i64
  %t5842 = alloca i64
  %t5845 = alloca i64
  %t5848 = alloca i64
  %t5849 = alloca i64
  %t5853 = alloca i64
  %t5855 = alloca i64
  store i64 %a145, ptr %t5574
  store i64 %a146, ptr %t5575
  store i64 %a147, ptr %t5576
  store i64 %a148, ptr %t5577
  %r5578 = load i64, ptr %t5577
  store i64 %r5578, ptr %t5579
  store i64 0, ptr %t5580
  %r5581 = load i64, ptr %t5579
  %r5582 = load i64, ptr %t5580
  %r5583 = icmp sle i64 %r5581, %r5582
  %r5584 = zext i1 %r5583 to i64
  store i64 %r5584, ptr %t5585
  %r5586 = load i64, ptr %t5585
  %r5587 = icmp ne i64 %r5586, 0
  store i64 zeroinitializer, ptr %t5588
  br i1 %r5587, label %L5589, label %L5591
L5589:
  %r5592 = load i64, ptr %t5576
  store i64 %r5592, ptr %t5593
  %r5594 = load i64, ptr %t5593
  %r5595 = load i64, ptr %t5575
  store i64 %r5595, ptr %t5596
  %r5597 = load i64, ptr %t5596
  %r5598 = call i64 @rt_vec_drop_elem(i64 %r5594,i64 %r5597)
  store i64 %r5598, ptr %t5599
  store i64 0, ptr %t5600
  %r5601 = load i64, ptr %t5600
  ret i64 %r5601
L5602:
  store i64 0, ptr %t5588
  br label %L5591
L5591:
  %r5603 = load i64, ptr %t5576
  store i64 %r5603, ptr %t5604
  %r5605 = load i64, ptr %t5604
  %r5606 = call i64 @rt_plain(i64 %r5605)
  store i64 %r5606, ptr %t5607
  %r5608 = load i64, ptr %t5607
  %r5609 = icmp ne i64 %r5608, 0
  store i64 zeroinitializer, ptr %t5610
  br i1 %r5609, label %L5611, label %L5613
L5611:
  %r5614 = load i64, ptr %t5574
  store i64 %r5614, ptr %t5615
  %r5616 = load i64, ptr %t5615
  %r5617 = call i64 @rt_vec_obj(i64 %r5616)
  store i64 %r5617, ptr %t5618
  %r5619 = load i64, ptr %t5618
  store i64 %r5619, ptr %t5620
  %r5621 = load i64, ptr %t5620
  store i64 %r5621, ptr %t5622
  %r5623 = load i64, ptr %t5622
  %r5624 = call i64 @rt_peek(i64 %r5623)
  store i64 %r5624, ptr %t5625
  %r5626 = load i64, ptr %t5625
  store i64 %r5626, ptr %t5627
  %r5628 = load i64, ptr %t5577
  store i64 %r5628, ptr %t5629
  %r5630 = call i64 @rt_max_word()
  store i64 %r5630, ptr %t5631
  store i64 8, ptr %t5632
  %r5633 = load i64, ptr %t5631
  %r5634 = load i64, ptr %t5632
  %r5635 = call i64 @rt_wquotient(i64 %r5633, i64 %r5634, i64 7)
  store i64 %r5635, ptr %t5636
  %r5637 = load i64, ptr %t5627
  store i64 %r5637, ptr %t5638
  %r5639 = load i64, ptr %t5636
  %r5640 = load i64, ptr %t5638
  %r5641 = call i64 @rt_wsub(i64 %r5639, i64 %r5640, i64 7)
  store i64 %r5641, ptr %t5642
  %r5643 = load i64, ptr %t5629
  %r5644 = load i64, ptr %t5642
  %r5645 = icmp sgt i64 %r5643, %r5644
  %r5646 = zext i1 %r5645 to i64
  store i64 %r5646, ptr %t5647
  %r5648 = load i64, ptr %t5647
  %r5649 = icmp ne i64 %r5648, 0
  store i64 zeroinitializer, ptr %t5650
  br i1 %r5649, label %L5651, label %L5653
L5651:
  %r5654 = call i64 @rt_sv_fail()
  store i64 %r5654, ptr %t5655
  store i64 0, ptr %t5650
  br label %L5653
L5653:
  %r5656 = load i64, ptr %t5627
  store i64 %r5656, ptr %t5657
  %r5658 = load i64, ptr %t5577
  store i64 %r5658, ptr %t5659
  %r5660 = load i64, ptr %t5657
  %r5661 = load i64, ptr %t5659
  %r5662 = call i64 @rt_wadd(i64 %r5660, i64 %r5661, i64 7)
  store i64 %r5662, ptr %t5663
  %r5664 = load i64, ptr %t5663
  store i64 %r5664, ptr %t5665
  %r5666 = load i64, ptr %t5620
  store i64 %r5666, ptr %t5667
  %r5668 = load i64, ptr %t5667
  %r5669 = load i64, ptr %t5665
  store i64 %r5669, ptr %t5670
  %r5671 = load i64, ptr %t5670
  %r5672 = call i64 @rt_vec_room(i64 %r5668,i64 %r5671)
  store i64 %r5672, ptr %t5673
  %r5674 = load i64, ptr %t5620
  store i64 %r5674, ptr %t5675
  %r5676 = load i64, ptr %t5675
  store i64 3, ptr %t5677
  %r5678 = load i64, ptr %t5677
  %r5679 = call i64 @rt_at(i64 %r5676,i64 %r5678)
  store i64 %r5679, ptr %t5680
  %r5681 = load i64, ptr %t5680
  %r5682 = load i64, ptr %t5576
  store i64 %r5682, ptr %t5683
  %r5684 = load i64, ptr %t5683
  %r5685 = call i64 @rt_poke(i64 %r5681,i64 %r5684)
  store i64 %r5685, ptr %t5686
  %r5687 = load i64, ptr %t5620
  store i64 %r5687, ptr %t5688
  %r5689 = load i64, ptr %t5688
  store i64 2, ptr %t5690
  %r5691 = load i64, ptr %t5690
  %r5692 = call i64 @rt_at(i64 %r5689,i64 %r5691)
  store i64 %r5692, ptr %t5693
  %r5694 = load i64, ptr %t5693
  %r5695 = call i64 @rt_peek(i64 %r5694)
  store i64 %r5695, ptr %t5696
  %r5697 = load i64, ptr %t5696
  %r5698 = load i64, ptr %t5627
  store i64 %r5698, ptr %t5699
  %r5700 = load i64, ptr %t5699
  %r5701 = call i64 @rt_at(i64 %r5697,i64 %r5700)
  store i64 %r5701, ptr %t5702
  %r5703 = load i64, ptr %t5702
  store i64 %r5703, ptr %t5704
  %r5705 = load i64, ptr %t5704
  store i64 %r5705, ptr %t5706
  %r5707 = load i64, ptr %t5706
  %r5708 = load i64, ptr %t5575
  store i64 %r5708, ptr %t5709
  %r5710 = load i64, ptr %t5709
  %r5711 = call i64 @rt_poke(i64 %r5707,i64 %r5710)
  store i64 %r5711, ptr %t5712
  store i64 1, ptr %t5713
  %r5714 = load i64, ptr %t5713
  store i64 %r5714, ptr %t5715
  br label %L5716
L5716:
  %r5719 = load i64, ptr %t5715
  store i64 %r5719, ptr %t5720
  %r5721 = load i64, ptr %t5577
  store i64 %r5721, ptr %t5722
  %r5723 = load i64, ptr %t5720
  %r5724 = load i64, ptr %t5722
  %r5725 = icmp slt i64 %r5723, %r5724
  %r5726 = zext i1 %r5725 to i64
  store i64 %r5726, ptr %t5727
  %r5728 = load i64, ptr %t5727
  %r5729 = icmp ne i64 %r5728, 0
  br i1 %r5729, label %L5717, label %L5718
L5717:
  %r5730 = load i64, ptr %t5715
  store i64 %r5730, ptr %t5731
  %r5732 = load i64, ptr %t5731
  store i64 %r5732, ptr %t5733
  %r5734 = load i64, ptr %t5733
  store i64 %r5734, ptr %t5735
  %r5736 = load i64, ptr %t5577
  store i64 %r5736, ptr %t5737
  %r5738 = load i64, ptr %t5715
  store i64 %r5738, ptr %t5739
  %r5740 = load i64, ptr %t5737
  %r5741 = load i64, ptr %t5739
  %r5742 = call i64 @rt_wsub(i64 %r5740, i64 %r5741, i64 7)
  store i64 %r5742, ptr %t5743
  %r5744 = load i64, ptr %t5735
  %r5745 = load i64, ptr %t5743
  %r5746 = icmp sgt i64 %r5744, %r5745
  %r5747 = zext i1 %r5746 to i64
  store i64 %r5747, ptr %t5748
  %r5749 = load i64, ptr %t5748
  %r5750 = icmp ne i64 %r5749, 0
  store i64 zeroinitializer, ptr %t5751
  br i1 %r5750, label %L5752, label %L5754
L5752:
  %r5755 = load i64, ptr %t5577
  store i64 %r5755, ptr %t5756
  %r5757 = load i64, ptr %t5715
  store i64 %r5757, ptr %t5758
  %r5759 = load i64, ptr %t5756
  %r5760 = load i64, ptr %t5758
  %r5761 = call i64 @rt_wsub(i64 %r5759, i64 %r5760, i64 7)
  store i64 %r5761, ptr %t5762
  %r5763 = load i64, ptr %t5762
  store i64 %r5763, ptr %t5733
  store i64 0, ptr %t5751
  br label %L5754
L5754:
  %r5764 = load i64, ptr %t5704
  store i64 %r5764, ptr %t5765
  %r5766 = load i64, ptr %t5765
  %r5767 = load i64, ptr %t5715
  store i64 %r5767, ptr %t5768
  %r5769 = load i64, ptr %t5768
  %r5770 = call i64 @rt_at(i64 %r5766,i64 %r5769)
  store i64 %r5770, ptr %t5771
  %r5772 = load i64, ptr %t5771
  %r5773 = load i64, ptr %t5704
  store i64 %r5773, ptr %t5774
  %r5775 = load i64, ptr %t5774
  %r5776 = load i64, ptr %t5733
  store i64 %r5776, ptr %t5777
  store i64 8, ptr %t5778
  %r5779 = load i64, ptr %t5777
  %r5780 = load i64, ptr %t5778
  %r5781 = call i64 @rt_wmul(i64 %r5779, i64 %r5780, i64 7)
  store i64 %r5781, ptr %t5782
  %r5783 = load i64, ptr %t5782
  %r5784 = load i64, ptr %t5771
  %r5785 = load i64, ptr %t5774
  %r5786 = load i64, ptr %t5782
  %r5787 = call i64 @memcpy(i64 %r5784, i64 %r5785, i64 %r5786)
  store i64 %r5787, ptr %t5788
  %r5789 = load i64, ptr %t5733
  store i64 %r5789, ptr %t5790
  %r5791 = load i64, ptr %t5715
  %r5792 = load i64, ptr %t5790
  %r5793 = call i64 @rt_wadd(i64 %r5791, i64 %r5792, i64 7)
  store i64 %r5793, ptr %t5794
  %r5795 = load i64, ptr %t5794
  store i64 %r5795, ptr %t5715
  br label %L5716
L5718:
  %r5796 = load i64, ptr %t5620
  store i64 %r5796, ptr %t5797
  %r5798 = load i64, ptr %t5797
  %r5799 = load i64, ptr %t5665
  store i64 %r5799, ptr %t5800
  %r5801 = load i64, ptr %t5800
  %r5802 = call i64 @rt_poke(i64 %r5798,i64 %r5801)
  store i64 %r5802, ptr %t5803
  store i64 0, ptr %t5804
  %r5805 = load i64, ptr %t5804
  ret i64 %r5805
L5806:
  store i64 0, ptr %t5610
  br label %L5613
L5613:
  %r5807 = load i64, ptr %t5574
  store i64 %r5807, ptr %t5808
  %r5809 = load i64, ptr %t5808
  %r5810 = load i64, ptr %t5575
  store i64 %r5810, ptr %t5811
  %r5812 = load i64, ptr %t5811
  %r5813 = load i64, ptr %t5576
  store i64 %r5813, ptr %t5814
  %r5815 = load i64, ptr %t5814
  %r5816 = call i64 @rt_vec_pushk(i64 %r5809,i64 %r5812,i64 %r5815)
  store i64 %r5816, ptr %t5817
  store i64 1, ptr %t5818
  %r5819 = load i64, ptr %t5818
  store i64 %r5819, ptr %t5820
  br label %L5821
L5821:
  %r5824 = load i64, ptr %t5820
  store i64 %r5824, ptr %t5825
  %r5826 = load i64, ptr %t5577
  store i64 %r5826, ptr %t5827
  %r5828 = load i64, ptr %t5825
  %r5829 = load i64, ptr %t5827
  %r5830 = icmp slt i64 %r5828, %r5829
  %r5831 = zext i1 %r5830 to i64
  store i64 %r5831, ptr %t5832
  %r5833 = load i64, ptr %t5832
  %r5834 = icmp ne i64 %r5833, 0
  br i1 %r5834, label %L5822, label %L5823
L5822:
  %r5835 = load i64, ptr %t5574
  store i64 %r5835, ptr %t5836
  %r5837 = load i64, ptr %t5836
  %r5838 = load i64, ptr %t5576
  store i64 %r5838, ptr %t5839
  %r5840 = load i64, ptr %t5839
  %r5841 = load i64, ptr %t5575
  store i64 %r5841, ptr %t5842
  %r5843 = load i64, ptr %t5842
  %r5844 = call i64 @rt_vec_copy_elem(i64 %r5840,i64 %r5843)
  store i64 %r5844, ptr %t5845
  %r5846 = load i64, ptr %t5845
  %r5847 = call i64 @rt_vec_push(i64 %r5837,i64 %r5846)
  store i64 %r5847, ptr %t5848
  store i64 1, ptr %t5849
  %r5850 = load i64, ptr %t5820
  %r5851 = load i64, ptr %t5849
  %r5852 = call i64 @rt_wadd(i64 %r5850, i64 %r5851, i64 7)
  store i64 %r5852, ptr %t5853
  %r5854 = load i64, ptr %t5853
  store i64 %r5854, ptr %t5820
  br label %L5821
L5823:
  store i64 0, ptr %t5855
  %r5856 = load i64, ptr %t5855
  ret i64 %r5856
}
define i64 @rt_vec_equal(i64 %a149,i64 %a150) {
entry:
  %t5857 = alloca i64
  %t5858 = alloca i64
  %t5860 = alloca i64
  %t5863 = alloca i64
  %t5865 = alloca i64
  %t5867 = alloca i64
  %t5870 = alloca i64
  %t5872 = alloca i64
  %t5874 = alloca i64
  %t5877 = alloca i64
  %t5879 = alloca i64
  %t5881 = alloca i64
  %t5883 = alloca i64
  %t5886 = alloca i64
  %t5891 = alloca i64
  %t5898 = alloca i64
  %t5894 = alloca i64
  %t5902 = alloca i64
  %t5903 = alloca i64
  %t5908 = alloca i64
  %t5915 = alloca i64
  %t5911 = alloca i64
  %t5919 = alloca i64
  %t5921 = alloca i64
  %t5924 = alloca i64
  %t5927 = alloca i64
  %t5929 = alloca i64
  %t5931 = alloca i64
  %t5933 = alloca i64
  %t5936 = alloca i64
  %t5939 = alloca i64
  %t5941 = alloca i64
  %t5943 = alloca i64
  %t5945 = alloca i64
  %t5948 = alloca i64
  %t5951 = alloca i64
  %t5953 = alloca i64
  %t5955 = alloca i64
  %t5958 = alloca i64
  %t5966 = alloca i64
  %t5969 = alloca i64
  %t5972 = alloca i64
  %t5973 = alloca i64
  %t5977 = alloca i64
  %t5984 = alloca i64
  %t5985 = alloca i64
  %t5990 = alloca i64
  %t5997 = alloca i64
  %t5993 = alloca i64
  %t6000 = alloca i64
  %t5961 = alloca i64
  %t6003 = alloca i64
  %t6005 = alloca i64
  %t6010 = alloca i64
  %t6012 = alloca i64
  %t6017 = alloca i64
  %t6021 = alloca i64
  %t6024 = alloca i64
  %t6027 = alloca i64
  %t6030 = alloca i64
  %t6032 = alloca i64
  %t6034 = alloca i64
  %t6037 = alloca i64
  %t6040 = alloca i64
  %t6043 = alloca i64
  %t6045 = alloca i64
  %t6047 = alloca i64
  %t6048 = alloca i64
  %t6053 = alloca i64
  %t6061 = alloca i64
  %t6064 = alloca i64
  %t6067 = alloca i64
  %t6068 = alloca i64
  %t6073 = alloca i64
  %t6080 = alloca i64
  %t6076 = alloca i64
  %t6085 = alloca i64
  %t6087 = alloca i64
  %t6092 = alloca i64
  %t6099 = alloca i64
  %t6095 = alloca i64
  %t6056 = alloca i64
  %t6103 = alloca i64
  %t6107 = alloca i64
  %t6109 = alloca i64
  store i64 %a149, ptr %t5857
  store i64 %a150, ptr %t5858
  %r5859 = load i64, ptr %t5857
  store i64 %r5859, ptr %t5860
  %r5861 = load i64, ptr %t5860
  %r5862 = call i64 @rt_vec_obj(i64 %r5861)
  store i64 %r5862, ptr %t5863
  %r5864 = load i64, ptr %t5863
  store i64 %r5864, ptr %t5865
  %r5866 = load i64, ptr %t5858
  store i64 %r5866, ptr %t5867
  %r5868 = load i64, ptr %t5867
  %r5869 = call i64 @rt_vec_obj(i64 %r5868)
  store i64 %r5869, ptr %t5870
  %r5871 = load i64, ptr %t5870
  store i64 %r5871, ptr %t5872
  %r5873 = load i64, ptr %t5865
  store i64 %r5873, ptr %t5874
  %r5875 = load i64, ptr %t5874
  %r5876 = call i64 @rt_peek(i64 %r5875)
  store i64 %r5876, ptr %t5877
  %r5878 = load i64, ptr %t5877
  store i64 %r5878, ptr %t5879
  %r5880 = load i64, ptr %t5879
  store i64 %r5880, ptr %t5881
  %r5882 = load i64, ptr %t5872
  store i64 %r5882, ptr %t5883
  %r5884 = load i64, ptr %t5883
  %r5885 = call i64 @rt_peek(i64 %r5884)
  store i64 %r5885, ptr %t5886
  %r5887 = load i64, ptr %t5881
  %r5888 = load i64, ptr %t5886
  %r5889 = icmp ne i64 %r5887, %r5888
  %r5890 = zext i1 %r5889 to i64
  store i64 %r5890, ptr %t5891
  %r5892 = load i64, ptr %t5891
  %r5893 = icmp ne i64 %r5892, 0
  store i64 zeroinitializer, ptr %t5894
  br i1 %r5893, label %L5895, label %L5897
L5895:
  store i64 0, ptr %t5898
  %r5899 = load i64, ptr %t5898
  ret i64 %r5899
L5900:
  store i64 0, ptr %t5894
  br label %L5897
L5897:
  %r5901 = load i64, ptr %t5879
  store i64 %r5901, ptr %t5902
  store i64 0, ptr %t5903
  %r5904 = load i64, ptr %t5902
  %r5905 = load i64, ptr %t5903
  %r5906 = icmp eq i64 %r5904, %r5905
  %r5907 = zext i1 %r5906 to i64
  store i64 %r5907, ptr %t5908
  %r5909 = load i64, ptr %t5908
  %r5910 = icmp ne i64 %r5909, 0
  store i64 zeroinitializer, ptr %t5911
  br i1 %r5910, label %L5912, label %L5914
L5912:
  store i64 1, ptr %t5915
  %r5916 = load i64, ptr %t5915
  ret i64 %r5916
L5917:
  store i64 0, ptr %t5911
  br label %L5914
L5914:
  %r5918 = load i64, ptr %t5865
  store i64 %r5918, ptr %t5919
  %r5920 = load i64, ptr %t5919
  store i64 3, ptr %t5921
  %r5922 = load i64, ptr %t5921
  %r5923 = call i64 @rt_at(i64 %r5920,i64 %r5922)
  store i64 %r5923, ptr %t5924
  %r5925 = load i64, ptr %t5924
  %r5926 = call i64 @rt_peek(i64 %r5925)
  store i64 %r5926, ptr %t5927
  %r5928 = load i64, ptr %t5927
  store i64 %r5928, ptr %t5929
  %r5930 = load i64, ptr %t5865
  store i64 %r5930, ptr %t5931
  %r5932 = load i64, ptr %t5931
  store i64 2, ptr %t5933
  %r5934 = load i64, ptr %t5933
  %r5935 = call i64 @rt_at(i64 %r5932,i64 %r5934)
  store i64 %r5935, ptr %t5936
  %r5937 = load i64, ptr %t5936
  %r5938 = call i64 @rt_peek(i64 %r5937)
  store i64 %r5938, ptr %t5939
  %r5940 = load i64, ptr %t5939
  store i64 %r5940, ptr %t5941
  %r5942 = load i64, ptr %t5872
  store i64 %r5942, ptr %t5943
  %r5944 = load i64, ptr %t5943
  store i64 2, ptr %t5945
  %r5946 = load i64, ptr %t5945
  %r5947 = call i64 @rt_at(i64 %r5944,i64 %r5946)
  store i64 %r5947, ptr %t5948
  %r5949 = load i64, ptr %t5948
  %r5950 = call i64 @rt_peek(i64 %r5949)
  store i64 %r5950, ptr %t5951
  %r5952 = load i64, ptr %t5951
  store i64 %r5952, ptr %t5953
  %r5954 = load i64, ptr %t5929
  store i64 %r5954, ptr %t5955
  %r5956 = load i64, ptr %t5955
  %r5957 = call i64 @rt_plain(i64 %r5956)
  store i64 %r5957, ptr %t5958
  %r5959 = load i64, ptr %t5958
  %r5960 = icmp ne i64 %r5959, 0
  store i64 zeroinitializer, ptr %t5961
  br i1 %r5960, label %L5962, label %L5964
L5962:
  %r5965 = load i64, ptr %t5941
  store i64 %r5965, ptr %t5966
  %r5967 = load i64, ptr %t5966
  %r5968 = load i64, ptr %t5953
  store i64 %r5968, ptr %t5969
  %r5970 = load i64, ptr %t5969
  %r5971 = load i64, ptr %t5879
  store i64 %r5971, ptr %t5972
  store i64 8, ptr %t5973
  %r5974 = load i64, ptr %t5972
  %r5975 = load i64, ptr %t5973
  %r5976 = call i64 @rt_wmul(i64 %r5974, i64 %r5975, i64 7)
  store i64 %r5976, ptr %t5977
  %r5978 = load i64, ptr %t5977
  %r5979 = load i64, ptr %t5966
  %r5980 = load i64, ptr %t5969
  %r5981 = load i64, ptr %t5977
  %r5982 = call i32 @memcmp(i64 %r5979, i64 %r5980, i64 %r5981)
  %r5983 = sext i32 %r5982 to i64
  store i64 %r5983, ptr %t5984
  store i64 0, ptr %t5985
  %r5986 = load i64, ptr %t5984
  %r5987 = load i64, ptr %t5985
  %r5988 = icmp eq i64 %r5986, %r5987
  %r5989 = zext i1 %r5988 to i64
  store i64 %r5989, ptr %t5990
  %r5991 = load i64, ptr %t5990
  %r5992 = icmp ne i64 %r5991, 0
  store i64 zeroinitializer, ptr %t5993
  br i1 %r5992, label %L5994, label %L5996
L5994:
  store i64 1, ptr %t5997
  %r5998 = load i64, ptr %t5997
  ret i64 %r5998
L5999:
  store i64 0, ptr %t5993
  br label %L5996
L5996:
  store i64 0, ptr %t6000
  %r6001 = load i64, ptr %t6000
  ret i64 %r6001
L6002:
  store i64 0, ptr %t5961
  br label %L5964
L5964:
  store i64 0, ptr %t6003
  %r6004 = load i64, ptr %t6003
  store i64 %r6004, ptr %t6005
  br label %L6006
L6006:
  %r6009 = load i64, ptr %t6005
  store i64 %r6009, ptr %t6010
  %r6011 = load i64, ptr %t5879
  store i64 %r6011, ptr %t6012
  %r6013 = load i64, ptr %t6010
  %r6014 = load i64, ptr %t6012
  %r6015 = icmp slt i64 %r6013, %r6014
  %r6016 = zext i1 %r6015 to i64
  store i64 %r6016, ptr %t6017
  %r6018 = load i64, ptr %t6017
  %r6019 = icmp ne i64 %r6018, 0
  br i1 %r6019, label %L6007, label %L6008
L6007:
  %r6020 = load i64, ptr %t5941
  store i64 %r6020, ptr %t6021
  %r6022 = load i64, ptr %t6021
  %r6023 = load i64, ptr %t6005
  store i64 %r6023, ptr %t6024
  %r6025 = load i64, ptr %t6024
  %r6026 = call i64 @rt_at(i64 %r6022,i64 %r6025)
  store i64 %r6026, ptr %t6027
  %r6028 = load i64, ptr %t6027
  %r6029 = call i64 @rt_peek(i64 %r6028)
  store i64 %r6029, ptr %t6030
  %r6031 = load i64, ptr %t6030
  store i64 %r6031, ptr %t6032
  %r6033 = load i64, ptr %t5953
  store i64 %r6033, ptr %t6034
  %r6035 = load i64, ptr %t6034
  %r6036 = load i64, ptr %t6005
  store i64 %r6036, ptr %t6037
  %r6038 = load i64, ptr %t6037
  %r6039 = call i64 @rt_at(i64 %r6035,i64 %r6038)
  store i64 %r6039, ptr %t6040
  %r6041 = load i64, ptr %t6040
  %r6042 = call i64 @rt_peek(i64 %r6041)
  store i64 %r6042, ptr %t6043
  %r6044 = load i64, ptr %t6043
  store i64 %r6044, ptr %t6045
  %r6046 = load i64, ptr %t5929
  store i64 %r6046, ptr %t6047
  store i64 1000000, ptr %t6048
  %r6049 = load i64, ptr %t6047
  %r6050 = load i64, ptr %t6048
  %r6051 = icmp sge i64 %r6049, %r6050
  %r6052 = zext i1 %r6051 to i64
  store i64 %r6052, ptr %t6053
  %r6054 = load i64, ptr %t6053
  %r6055 = icmp ne i64 %r6054, 0
  store i64 zeroinitializer, ptr %t6056
  br i1 %r6055, label %L6057, label %L6058
L6057:
  %r6060 = load i64, ptr %t6032
  store i64 %r6060, ptr %t6061
  %r6062 = load i64, ptr %t6061
  %r6063 = load i64, ptr %t6045
  store i64 %r6063, ptr %t6064
  %r6065 = load i64, ptr %t6064
  %r6066 = call i64 @rt_vec_equal(i64 %r6062,i64 %r6065)
  store i64 %r6066, ptr %t6067
  store i64 0, ptr %t6068
  %r6069 = load i64, ptr %t6067
  %r6070 = load i64, ptr %t6068
  %r6071 = icmp eq i64 %r6069, %r6070
  %r6072 = zext i1 %r6071 to i64
  store i64 %r6072, ptr %t6073
  %r6074 = load i64, ptr %t6073
  %r6075 = icmp ne i64 %r6074, 0
  store i64 zeroinitializer, ptr %t6076
  br i1 %r6075, label %L6077, label %L6079
L6077:
  store i64 0, ptr %t6080
  %r6081 = load i64, ptr %t6080
  ret i64 %r6081
L6082:
  store i64 0, ptr %t6076
  br label %L6079
L6079:
  %r6083 = load i64, ptr %t6076
  store i64 %r6083, ptr %t6056
  br label %L6059
L6058:
  %r6084 = load i64, ptr %t6032
  store i64 %r6084, ptr %t6085
  %r6086 = load i64, ptr %t6045
  store i64 %r6086, ptr %t6087
  %r6088 = load i64, ptr %t6085
  %r6089 = load i64, ptr %t6087
  %r6090 = icmp ne i64 %r6088, %r6089
  %r6091 = zext i1 %r6090 to i64
  store i64 %r6091, ptr %t6092
  %r6093 = load i64, ptr %t6092
  %r6094 = icmp ne i64 %r6093, 0
  store i64 zeroinitializer, ptr %t6095
  br i1 %r6094, label %L6096, label %L6098
L6096:
  store i64 0, ptr %t6099
  %r6100 = load i64, ptr %t6099
  ret i64 %r6100
L6101:
  store i64 0, ptr %t6095
  br label %L6098
L6098:
  %r6102 = load i64, ptr %t6095
  store i64 %r6102, ptr %t6056
  br label %L6059
L6059:
  store i64 1, ptr %t6103
  %r6104 = load i64, ptr %t6005
  %r6105 = load i64, ptr %t6103
  %r6106 = call i64 @rt_wadd(i64 %r6104, i64 %r6105, i64 7)
  store i64 %r6106, ptr %t6107
  %r6108 = load i64, ptr %t6107
  store i64 %r6108, ptr %t6005
  br label %L6006
L6008:
  store i64 1, ptr %t6109
  %r6110 = load i64, ptr %t6109
  ret i64 %r6110
}
define i64 @rt_vec_pop(i64 %a151) {
entry:
  %t6111 = alloca i64
  %t6113 = alloca i64
  %t6116 = alloca i64
  %t6118 = alloca i64
  %t6120 = alloca i64
  %t6123 = alloca i64
  %t6125 = alloca i64
  %t6127 = alloca i64
  %t6128 = alloca i64
  %t6133 = alloca i64
  %t6141 = alloca i64
  %t6143 = alloca i64
  %t6145 = alloca i64
  %t6136 = alloca i64
  %t6147 = alloca i64
  %t6150 = alloca i64
  %t6151 = alloca i64
  %t6155 = alloca i64
  %t6158 = alloca i64
  %t6160 = alloca i64
  %t6162 = alloca i64
  %t6165 = alloca i64
  %t6168 = alloca i64
  %t6171 = alloca i64
  %t6172 = alloca i64
  %t6176 = alloca i64
  %t6179 = alloca i64
  %t6182 = alloca i64
  store i64 %a151, ptr %t6111
  %r6112 = load i64, ptr %t6111
  store i64 %r6112, ptr %t6113
  %r6114 = load i64, ptr %t6113
  %r6115 = call i64 @rt_vec_obj(i64 %r6114)
  store i64 %r6115, ptr %t6116
  %r6117 = load i64, ptr %t6116
  store i64 %r6117, ptr %t6118
  %r6119 = load i64, ptr %t6118
  store i64 %r6119, ptr %t6120
  %r6121 = load i64, ptr %t6120
  %r6122 = call i64 @rt_peek(i64 %r6121)
  store i64 %r6122, ptr %t6123
  %r6124 = load i64, ptr %t6123
  store i64 %r6124, ptr %t6125
  %r6126 = load i64, ptr %t6125
  store i64 %r6126, ptr %t6127
  store i64 0, ptr %t6128
  %r6129 = load i64, ptr %t6127
  %r6130 = load i64, ptr %t6128
  %r6131 = icmp sle i64 %r6129, %r6130
  %r6132 = zext i1 %r6131 to i64
  store i64 %r6132, ptr %t6133
  %r6134 = load i64, ptr %t6133
  %r6135 = icmp ne i64 %r6134, 0
  store i64 zeroinitializer, ptr %t6136
  br i1 %r6135, label %L6137, label %L6139
L6137:
  %r6140 = call i64 @rt_m_prefix()
  store i64 %r6140, ptr %t6141
  %r6142 = call i64 @rt_m_pop()
  store i64 %r6142, ptr %t6143
  %r6144 = call i64 @rt_die()
  store i64 %r6144, ptr %t6145
  store i64 0, ptr %t6136
  br label %L6139
L6139:
  %r6146 = load i64, ptr %t6118
  store i64 %r6146, ptr %t6147
  %r6148 = load i64, ptr %t6147
  %r6149 = load i64, ptr %t6125
  store i64 %r6149, ptr %t6150
  store i64 1, ptr %t6151
  %r6152 = load i64, ptr %t6150
  %r6153 = load i64, ptr %t6151
  %r6154 = call i64 @rt_wsub(i64 %r6152, i64 %r6153, i64 7)
  store i64 %r6154, ptr %t6155
  %r6156 = load i64, ptr %t6155
  %r6157 = call i64 @rt_poke(i64 %r6148,i64 %r6156)
  store i64 %r6157, ptr %t6158
  %r6159 = load i64, ptr %t6118
  store i64 %r6159, ptr %t6160
  %r6161 = load i64, ptr %t6160
  store i64 2, ptr %t6162
  %r6163 = load i64, ptr %t6162
  %r6164 = call i64 @rt_at(i64 %r6161,i64 %r6163)
  store i64 %r6164, ptr %t6165
  %r6166 = load i64, ptr %t6165
  %r6167 = call i64 @rt_peek(i64 %r6166)
  store i64 %r6167, ptr %t6168
  %r6169 = load i64, ptr %t6168
  %r6170 = load i64, ptr %t6125
  store i64 %r6170, ptr %t6171
  store i64 1, ptr %t6172
  %r6173 = load i64, ptr %t6171
  %r6174 = load i64, ptr %t6172
  %r6175 = call i64 @rt_wsub(i64 %r6173, i64 %r6174, i64 7)
  store i64 %r6175, ptr %t6176
  %r6177 = load i64, ptr %t6176
  %r6178 = call i64 @rt_at(i64 %r6169,i64 %r6177)
  store i64 %r6178, ptr %t6179
  %r6180 = load i64, ptr %t6179
  %r6181 = call i64 @rt_peek(i64 %r6180)
  store i64 %r6181, ptr %t6182
  %r6183 = load i64, ptr %t6182
  ret i64 %r6183
}
define i64 @rt_vec_slice(i64 %a152,i64 %a153,i64 %a154) {
entry:
  %t6184 = alloca i64
  %t6185 = alloca i64
  %t6186 = alloca i64
  %t6188 = alloca i64
  %t6191 = alloca i64
  %t6194 = alloca i64
  %t6196 = alloca i64
  %t6198 = alloca i64
  %t6199 = alloca i64
  %t6204 = alloca i64
  %t6206 = alloca i64
  %t6212 = alloca i64
  %t6214 = alloca i64
  %t6219 = alloca i64
  %t6222 = alloca i64
  %t6228 = alloca i64
  %t6230 = alloca i64
  %t6235 = alloca i64
  %t6244 = alloca i64
  %t6246 = alloca i64
  %t6248 = alloca i64
  %t6239 = alloca i64
  %t6250 = alloca i64
  %t6253 = alloca i64
  %t6255 = alloca i64
  %t6258 = alloca i64
  %t6261 = alloca i64
  %t6263 = alloca i64
  %t6265 = alloca i64
  %t6267 = alloca i64
  %t6269 = alloca i64
  %t6272 = alloca i64
  %t6274 = alloca i64
  %t6277 = alloca i64
  %t6280 = alloca i64
  %t6283 = alloca i64
  %t6285 = alloca i64
  %t6287 = alloca i64
  %t6292 = alloca i64
  %t6300 = alloca i64
  %t6302 = alloca i64
  %t6306 = alloca i64
  %t6308 = alloca i64
  %t6309 = alloca i64
  %t6313 = alloca i64
  %t6318 = alloca i64
  %t6326 = alloca i64
  %t6321 = alloca i64
  %t6328 = alloca i64
  %t6330 = alloca i64
  %t6334 = alloca i64
  %t6335 = alloca i64
  %t6339 = alloca i64
  %t6343 = alloca i64
  %t6345 = alloca i64
  %t6347 = alloca i64
  %t6348 = alloca i64
  %t6353 = alloca i64
  %t6361 = alloca i64
  %t6356 = alloca i64
  %t6363 = alloca i64
  %t6366 = alloca i64
  %t6368 = alloca i64
  %t6371 = alloca i64
  %t6374 = alloca i64
  %t6377 = alloca i64
  %t6379 = alloca i64
  %t6382 = alloca i64
  %t6384 = alloca i64
  %t6387 = alloca i64
  %t6390 = alloca i64
  %t6392 = alloca i64
  %t6396 = alloca i64
  %t6399 = alloca i64
  %t6401 = alloca i64
  %t6403 = alloca i64
  %t6405 = alloca i64
  %t6408 = alloca i64
  %t6416 = alloca i64
  %t6419 = alloca i64
  %t6422 = alloca i64
  %t6424 = alloca i64
  %t6427 = alloca i64
  %t6430 = alloca i64
  %t6433 = alloca i64
  %t6436 = alloca i64
  %t6439 = alloca i64
  %t6441 = alloca i64
  %t6445 = alloca i64
  %t6446 = alloca i64
  %t6450 = alloca i64
  %t6456 = alloca i64
  %t6458 = alloca i64
  %t6461 = alloca i64
  %t6464 = alloca i64
  %t6466 = alloca i64
  %t6470 = alloca i64
  %t6473 = alloca i64
  %t6475 = alloca i64
  %t6411 = alloca i64
  %t6481 = alloca i64
  %t6483 = alloca i64
  %t6488 = alloca i64
  %t6492 = alloca i64
  %t6495 = alloca i64
  %t6498 = alloca i64
  %t6500 = alloca i64
  %t6503 = alloca i64
  %t6506 = alloca i64
  %t6509 = alloca i64
  %t6512 = alloca i64
  %t6515 = alloca i64
  %t6518 = alloca i64
  %t6520 = alloca i64
  %t6522 = alloca i64
  %t6525 = alloca i64
  %t6527 = alloca i64
  %t6531 = alloca i64
  %t6534 = alloca i64
  %t6537 = alloca i64
  %t6540 = alloca i64
  %t6542 = alloca i64
  %t6545 = alloca i64
  %t6548 = alloca i64
  %t6550 = alloca i64
  %t6554 = alloca i64
  %t6555 = alloca i64
  %t6559 = alloca i64
  %t6562 = alloca i64
  %t6563 = alloca i64
  %t6567 = alloca i64
  %t6295 = alloca i64
  %t6570 = alloca i64
  store i64 %a152, ptr %t6184
  store i64 %a153, ptr %t6185
  store i64 %a154, ptr %t6186
  %r6187 = load i64, ptr %t6184
  store i64 %r6187, ptr %t6188
  %r6189 = load i64, ptr %t6188
  %r6190 = call i64 @rt_vec_obj(i64 %r6189)
  store i64 %r6190, ptr %t6191
  %r6192 = load i64, ptr %t6191
  %r6193 = call i64 @rt_peek(i64 %r6192)
  store i64 %r6193, ptr %t6194
  %r6195 = load i64, ptr %t6194
  store i64 %r6195, ptr %t6196
  %r6197 = load i64, ptr %t6185
  store i64 %r6197, ptr %t6198
  store i64 0, ptr %t6199
  %r6200 = load i64, ptr %t6198
  %r6201 = load i64, ptr %t6199
  %r6202 = icmp slt i64 %r6200, %r6201
  %r6203 = zext i1 %r6202 to i64
  store i64 %r6203, ptr %t6204
  %r6205 = load i64, ptr %t6204
  store i64 %r6205, ptr %t6206
  %r6207 = load i64, ptr %t6206
  %r6208 = icmp ne i64 %r6207, 0
  br i1 %r6208, label %L6210, label %L6209
L6209:
  %r6211 = load i64, ptr %t6186
  store i64 %r6211, ptr %t6212
  %r6213 = load i64, ptr %t6185
  store i64 %r6213, ptr %t6214
  %r6215 = load i64, ptr %t6212
  %r6216 = load i64, ptr %t6214
  %r6217 = icmp slt i64 %r6215, %r6216
  %r6218 = zext i1 %r6217 to i64
  store i64 %r6218, ptr %t6219
  %r6220 = load i64, ptr %t6219
  store i64 %r6220, ptr %t6206
  br label %L6210
L6210:
  %r6221 = load i64, ptr %t6206
  store i64 %r6221, ptr %t6222
  %r6223 = load i64, ptr %t6222
  %r6224 = icmp ne i64 %r6223, 0
  br i1 %r6224, label %L6226, label %L6225
L6225:
  %r6227 = load i64, ptr %t6186
  store i64 %r6227, ptr %t6228
  %r6229 = load i64, ptr %t6196
  store i64 %r6229, ptr %t6230
  %r6231 = load i64, ptr %t6228
  %r6232 = load i64, ptr %t6230
  %r6233 = icmp sgt i64 %r6231, %r6232
  %r6234 = zext i1 %r6233 to i64
  store i64 %r6234, ptr %t6235
  %r6236 = load i64, ptr %t6235
  store i64 %r6236, ptr %t6222
  br label %L6226
L6226:
  %r6237 = load i64, ptr %t6222
  %r6238 = icmp ne i64 %r6237, 0
  store i64 zeroinitializer, ptr %t6239
  br i1 %r6238, label %L6240, label %L6242
L6240:
  %r6243 = call i64 @rt_m_prefix()
  store i64 %r6243, ptr %t6244
  %r6245 = call i64 @rt_m_slice()
  store i64 %r6245, ptr %t6246
  %r6247 = call i64 @rt_die()
  store i64 %r6247, ptr %t6248
  store i64 0, ptr %t6239
  br label %L6242
L6242:
  %r6249 = load i64, ptr %t6184
  store i64 %r6249, ptr %t6250
  %r6251 = load i64, ptr %t6250
  %r6252 = call i64 @rt_v_slot(i64 %r6251)
  store i64 %r6252, ptr %t6253
  %r6254 = load i64, ptr %t6253
  store i64 3, ptr %t6255
  %r6256 = load i64, ptr %t6255
  %r6257 = call i64 @rt_at(i64 %r6254,i64 %r6256)
  store i64 %r6257, ptr %t6258
  %r6259 = load i64, ptr %t6258
  %r6260 = call i64 @rt_peek(i64 %r6259)
  store i64 %r6260, ptr %t6261
  %r6262 = load i64, ptr %t6261
  store i64 %r6262, ptr %t6263
  %r6264 = call i64 @rt_vec_new()
  store i64 %r6264, ptr %t6265
  %r6266 = load i64, ptr %t6265
  store i64 %r6266, ptr %t6267
  %r6268 = load i64, ptr %t6267
  store i64 %r6268, ptr %t6269
  %r6270 = load i64, ptr %t6269
  %r6271 = call i64 @rt_v_slot(i64 %r6270)
  store i64 %r6271, ptr %t6272
  %r6273 = load i64, ptr %t6272
  store i64 3, ptr %t6274
  %r6275 = load i64, ptr %t6274
  %r6276 = call i64 @rt_at(i64 %r6273,i64 %r6275)
  store i64 %r6276, ptr %t6277
  %r6278 = load i64, ptr %t6277
  %r6279 = load i64, ptr %t6263
  store i64 %r6279, ptr %t6280
  %r6281 = load i64, ptr %t6280
  %r6282 = call i64 @rt_poke(i64 %r6278,i64 %r6281)
  store i64 %r6282, ptr %t6283
  %r6284 = load i64, ptr %t6186
  store i64 %r6284, ptr %t6285
  %r6286 = load i64, ptr %t6185
  store i64 %r6286, ptr %t6287
  %r6288 = load i64, ptr %t6285
  %r6289 = load i64, ptr %t6287
  %r6290 = icmp sgt i64 %r6288, %r6289
  %r6291 = zext i1 %r6290 to i64
  store i64 %r6291, ptr %t6292
  %r6293 = load i64, ptr %t6292
  %r6294 = icmp ne i64 %r6293, 0
  store i64 zeroinitializer, ptr %t6295
  br i1 %r6294, label %L6296, label %L6298
L6296:
  %r6299 = load i64, ptr %t6186
  store i64 %r6299, ptr %t6300
  %r6301 = load i64, ptr %t6185
  store i64 %r6301, ptr %t6302
  %r6303 = load i64, ptr %t6300
  %r6304 = load i64, ptr %t6302
  %r6305 = call i64 @rt_wsub(i64 %r6303, i64 %r6304, i64 7)
  store i64 %r6305, ptr %t6306
  %r6307 = call i64 @rt_max_word()
  store i64 %r6307, ptr %t6308
  store i64 8, ptr %t6309
  %r6310 = load i64, ptr %t6308
  %r6311 = load i64, ptr %t6309
  %r6312 = call i64 @rt_wquotient(i64 %r6310, i64 %r6311, i64 7)
  store i64 %r6312, ptr %t6313
  %r6314 = load i64, ptr %t6306
  %r6315 = load i64, ptr %t6313
  %r6316 = icmp sgt i64 %r6314, %r6315
  %r6317 = zext i1 %r6316 to i64
  store i64 %r6317, ptr %t6318
  %r6319 = load i64, ptr %t6318
  %r6320 = icmp ne i64 %r6319, 0
  store i64 zeroinitializer, ptr %t6321
  br i1 %r6320, label %L6322, label %L6324
L6322:
  %r6325 = call i64 @rt_sv_fail()
  store i64 %r6325, ptr %t6326
  store i64 0, ptr %t6321
  br label %L6324
L6324:
  %r6327 = load i64, ptr %t6186
  store i64 %r6327, ptr %t6328
  %r6329 = load i64, ptr %t6185
  store i64 %r6329, ptr %t6330
  %r6331 = load i64, ptr %t6328
  %r6332 = load i64, ptr %t6330
  %r6333 = call i64 @rt_wsub(i64 %r6331, i64 %r6332, i64 7)
  store i64 %r6333, ptr %t6334
  store i64 8, ptr %t6335
  %r6336 = load i64, ptr %t6334
  %r6337 = load i64, ptr %t6335
  %r6338 = call i64 @rt_wmul(i64 %r6336, i64 %r6337, i64 7)
  store i64 %r6338, ptr %t6339
  %r6340 = load i64, ptr %t6339
  %r6341 = load i64, ptr %t6339
  %r6342 = call i64 @malloc(i64 %r6341)
  store i64 %r6342, ptr %t6343
  %r6344 = load i64, ptr %t6343
  store i64 %r6344, ptr %t6345
  %r6346 = load i64, ptr %t6345
  store i64 %r6346, ptr %t6347
  store i64 0, ptr %t6348
  %r6349 = load i64, ptr %t6347
  %r6350 = load i64, ptr %t6348
  %r6351 = icmp eq i64 %r6349, %r6350
  %r6352 = zext i1 %r6351 to i64
  store i64 %r6352, ptr %t6353
  %r6354 = load i64, ptr %t6353
  %r6355 = icmp ne i64 %r6354, 0
  store i64 zeroinitializer, ptr %t6356
  br i1 %r6355, label %L6357, label %L6359
L6357:
  %r6360 = call i64 @rt_sv_fail()
  store i64 %r6360, ptr %t6361
  store i64 0, ptr %t6356
  br label %L6359
L6359:
  %r6362 = load i64, ptr %t6267
  store i64 %r6362, ptr %t6363
  %r6364 = load i64, ptr %t6363
  %r6365 = call i64 @rt_v_slot(i64 %r6364)
  store i64 %r6365, ptr %t6366
  %r6367 = load i64, ptr %t6366
  store i64 2, ptr %t6368
  %r6369 = load i64, ptr %t6368
  %r6370 = call i64 @rt_at(i64 %r6367,i64 %r6369)
  store i64 %r6370, ptr %t6371
  %r6372 = load i64, ptr %t6371
  %r6373 = load i64, ptr %t6345
  store i64 %r6373, ptr %t6374
  %r6375 = load i64, ptr %t6374
  %r6376 = call i64 @rt_poke(i64 %r6372,i64 %r6375)
  store i64 %r6376, ptr %t6377
  %r6378 = load i64, ptr %t6267
  store i64 %r6378, ptr %t6379
  %r6380 = load i64, ptr %t6379
  %r6381 = call i64 @rt_v_slot(i64 %r6380)
  store i64 %r6381, ptr %t6382
  %r6383 = load i64, ptr %t6382
  store i64 1, ptr %t6384
  %r6385 = load i64, ptr %t6384
  %r6386 = call i64 @rt_at(i64 %r6383,i64 %r6385)
  store i64 %r6386, ptr %t6387
  %r6388 = load i64, ptr %t6387
  %r6389 = load i64, ptr %t6186
  store i64 %r6389, ptr %t6390
  %r6391 = load i64, ptr %t6185
  store i64 %r6391, ptr %t6392
  %r6393 = load i64, ptr %t6390
  %r6394 = load i64, ptr %t6392
  %r6395 = call i64 @rt_wsub(i64 %r6393, i64 %r6394, i64 7)
  store i64 %r6395, ptr %t6396
  %r6397 = load i64, ptr %t6396
  %r6398 = call i64 @rt_poke(i64 %r6388,i64 %r6397)
  store i64 %r6398, ptr %t6399
  %r6400 = load i64, ptr %t6185
  store i64 %r6400, ptr %t6401
  %r6402 = load i64, ptr %t6401
  store i64 %r6402, ptr %t6403
  %r6404 = load i64, ptr %t6263
  store i64 %r6404, ptr %t6405
  %r6406 = load i64, ptr %t6405
  %r6407 = call i64 @rt_plain(i64 %r6406)
  store i64 %r6407, ptr %t6408
  %r6409 = load i64, ptr %t6408
  %r6410 = icmp ne i64 %r6409, 0
  store i64 zeroinitializer, ptr %t6411
  br i1 %r6410, label %L6412, label %L6414
L6412:
  %r6415 = load i64, ptr %t6345
  store i64 %r6415, ptr %t6416
  %r6417 = load i64, ptr %t6416
  %r6418 = load i64, ptr %t6184
  store i64 %r6418, ptr %t6419
  %r6420 = load i64, ptr %t6419
  %r6421 = call i64 @rt_v_slot(i64 %r6420)
  store i64 %r6421, ptr %t6422
  %r6423 = load i64, ptr %t6422
  store i64 2, ptr %t6424
  %r6425 = load i64, ptr %t6424
  %r6426 = call i64 @rt_at(i64 %r6423,i64 %r6425)
  store i64 %r6426, ptr %t6427
  %r6428 = load i64, ptr %t6427
  %r6429 = call i64 @rt_peek(i64 %r6428)
  store i64 %r6429, ptr %t6430
  %r6431 = load i64, ptr %t6430
  %r6432 = load i64, ptr %t6185
  store i64 %r6432, ptr %t6433
  %r6434 = load i64, ptr %t6433
  %r6435 = call i64 @rt_at(i64 %r6431,i64 %r6434)
  store i64 %r6435, ptr %t6436
  %r6437 = load i64, ptr %t6436
  %r6438 = load i64, ptr %t6186
  store i64 %r6438, ptr %t6439
  %r6440 = load i64, ptr %t6185
  store i64 %r6440, ptr %t6441
  %r6442 = load i64, ptr %t6439
  %r6443 = load i64, ptr %t6441
  %r6444 = call i64 @rt_wsub(i64 %r6442, i64 %r6443, i64 7)
  store i64 %r6444, ptr %t6445
  store i64 8, ptr %t6446
  %r6447 = load i64, ptr %t6445
  %r6448 = load i64, ptr %t6446
  %r6449 = call i64 @rt_wmul(i64 %r6447, i64 %r6448, i64 7)
  store i64 %r6449, ptr %t6450
  %r6451 = load i64, ptr %t6450
  %r6452 = load i64, ptr %t6416
  %r6453 = load i64, ptr %t6436
  %r6454 = load i64, ptr %t6450
  %r6455 = call i64 @memcpy(i64 %r6452, i64 %r6453, i64 %r6454)
  store i64 %r6455, ptr %t6456
  %r6457 = load i64, ptr %t6267
  store i64 %r6457, ptr %t6458
  %r6459 = load i64, ptr %t6458
  %r6460 = call i64 @rt_v_slot(i64 %r6459)
  store i64 %r6460, ptr %t6461
  %r6462 = load i64, ptr %t6461
  %r6463 = load i64, ptr %t6186
  store i64 %r6463, ptr %t6464
  %r6465 = load i64, ptr %t6185
  store i64 %r6465, ptr %t6466
  %r6467 = load i64, ptr %t6464
  %r6468 = load i64, ptr %t6466
  %r6469 = call i64 @rt_wsub(i64 %r6467, i64 %r6468, i64 7)
  store i64 %r6469, ptr %t6470
  %r6471 = load i64, ptr %t6470
  %r6472 = call i64 @rt_poke(i64 %r6462,i64 %r6471)
  store i64 %r6472, ptr %t6473
  %r6474 = load i64, ptr %t6186
  store i64 %r6474, ptr %t6475
  %r6476 = load i64, ptr %t6475
  store i64 %r6476, ptr %t6403
  store i64 0, ptr %t6411
  br label %L6414
L6414:
  br label %L6477
L6477:
  %r6480 = load i64, ptr %t6403
  store i64 %r6480, ptr %t6481
  %r6482 = load i64, ptr %t6186
  store i64 %r6482, ptr %t6483
  %r6484 = load i64, ptr %t6481
  %r6485 = load i64, ptr %t6483
  %r6486 = icmp slt i64 %r6484, %r6485
  %r6487 = zext i1 %r6486 to i64
  store i64 %r6487, ptr %t6488
  %r6489 = load i64, ptr %t6488
  %r6490 = icmp ne i64 %r6489, 0
  br i1 %r6490, label %L6478, label %L6479
L6478:
  %r6491 = load i64, ptr %t6263
  store i64 %r6491, ptr %t6492
  %r6493 = load i64, ptr %t6492
  %r6494 = load i64, ptr %t6184
  store i64 %r6494, ptr %t6495
  %r6496 = load i64, ptr %t6495
  %r6497 = call i64 @rt_v_slot(i64 %r6496)
  store i64 %r6497, ptr %t6498
  %r6499 = load i64, ptr %t6498
  store i64 2, ptr %t6500
  %r6501 = load i64, ptr %t6500
  %r6502 = call i64 @rt_at(i64 %r6499,i64 %r6501)
  store i64 %r6502, ptr %t6503
  %r6504 = load i64, ptr %t6503
  %r6505 = call i64 @rt_peek(i64 %r6504)
  store i64 %r6505, ptr %t6506
  %r6507 = load i64, ptr %t6506
  %r6508 = load i64, ptr %t6403
  store i64 %r6508, ptr %t6509
  %r6510 = load i64, ptr %t6509
  %r6511 = call i64 @rt_at(i64 %r6507,i64 %r6510)
  store i64 %r6511, ptr %t6512
  %r6513 = load i64, ptr %t6512
  %r6514 = call i64 @rt_peek(i64 %r6513)
  store i64 %r6514, ptr %t6515
  %r6516 = load i64, ptr %t6515
  %r6517 = call i64 @rt_vec_copy_elem(i64 %r6493,i64 %r6516)
  store i64 %r6517, ptr %t6518
  %r6519 = load i64, ptr %t6518
  store i64 %r6519, ptr %t6520
  %r6521 = load i64, ptr %t6345
  store i64 %r6521, ptr %t6522
  %r6523 = load i64, ptr %t6522
  %r6524 = load i64, ptr %t6403
  store i64 %r6524, ptr %t6525
  %r6526 = load i64, ptr %t6185
  store i64 %r6526, ptr %t6527
  %r6528 = load i64, ptr %t6525
  %r6529 = load i64, ptr %t6527
  %r6530 = call i64 @rt_wsub(i64 %r6528, i64 %r6529, i64 7)
  store i64 %r6530, ptr %t6531
  %r6532 = load i64, ptr %t6531
  %r6533 = call i64 @rt_at(i64 %r6523,i64 %r6532)
  store i64 %r6533, ptr %t6534
  %r6535 = load i64, ptr %t6534
  %r6536 = load i64, ptr %t6520
  store i64 %r6536, ptr %t6537
  %r6538 = load i64, ptr %t6537
  %r6539 = call i64 @rt_poke(i64 %r6535,i64 %r6538)
  store i64 %r6539, ptr %t6540
  %r6541 = load i64, ptr %t6267
  store i64 %r6541, ptr %t6542
  %r6543 = load i64, ptr %t6542
  %r6544 = call i64 @rt_v_slot(i64 %r6543)
  store i64 %r6544, ptr %t6545
  %r6546 = load i64, ptr %t6545
  %r6547 = load i64, ptr %t6403
  store i64 %r6547, ptr %t6548
  %r6549 = load i64, ptr %t6185
  store i64 %r6549, ptr %t6550
  %r6551 = load i64, ptr %t6548
  %r6552 = load i64, ptr %t6550
  %r6553 = call i64 @rt_wsub(i64 %r6551, i64 %r6552, i64 7)
  store i64 %r6553, ptr %t6554
  store i64 1, ptr %t6555
  %r6556 = load i64, ptr %t6554
  %r6557 = load i64, ptr %t6555
  %r6558 = call i64 @rt_wadd(i64 %r6556, i64 %r6557, i64 7)
  store i64 %r6558, ptr %t6559
  %r6560 = load i64, ptr %t6559
  %r6561 = call i64 @rt_poke(i64 %r6546,i64 %r6560)
  store i64 %r6561, ptr %t6562
  store i64 1, ptr %t6563
  %r6564 = load i64, ptr %t6403
  %r6565 = load i64, ptr %t6563
  %r6566 = call i64 @rt_wadd(i64 %r6564, i64 %r6565, i64 7)
  store i64 %r6566, ptr %t6567
  %r6568 = load i64, ptr %t6567
  store i64 %r6568, ptr %t6403
  br label %L6477
L6479:
  store i64 0, ptr %t6295
  br label %L6298
L6298:
  %r6569 = load i64, ptr %t6267
  store i64 %r6569, ptr %t6570
  %r6571 = load i64, ptr %t6570
  ret i64 %r6571
}
define i64 @rt_vec_copy(i64 %a155) {
entry:
  %t6572 = alloca i64
  %t6574 = alloca i64
  %t6576 = alloca i64
  %t6579 = alloca i64
  %t6582 = alloca i64
  %t6585 = alloca i64
  %t6588 = alloca i64
  store i64 %a155, ptr %t6572
  %r6573 = load i64, ptr %t6572
  store i64 %r6573, ptr %t6574
  %r6575 = load i64, ptr %t6574
  store i64 0, ptr %t6576
  %r6577 = load i64, ptr %t6576
  %r6578 = load i64, ptr %t6572
  store i64 %r6578, ptr %t6579
  %r6580 = load i64, ptr %t6579
  %r6581 = call i64 @rt_vec_obj(i64 %r6580)
  store i64 %r6581, ptr %t6582
  %r6583 = load i64, ptr %t6582
  %r6584 = call i64 @rt_peek(i64 %r6583)
  store i64 %r6584, ptr %t6585
  %r6586 = load i64, ptr %t6585
  %r6587 = call i64 @rt_vec_slice(i64 %r6575,i64 %r6577,i64 %r6586)
  store i64 %r6587, ptr %t6588
  %r6589 = load i64, ptr %t6588
  ret i64 %r6589
}
define i64 @rt_box_mem(i64 %a156,i64 %a157) {
entry:
  %t6590 = alloca i64
  %t6591 = alloca i64
  %t6593 = alloca i64
  %t6597 = alloca i64
  %t6599 = alloca i64
  %t6601 = alloca i64
  %t6602 = alloca i64
  %t6607 = alloca i64
  %t6615 = alloca i64
  %t6610 = alloca i64
  %t6616 = alloca i64
  %t6618 = alloca i64
  %t6621 = alloca i64
  %t6622 = alloca i64
  %t6626 = alloca i64
  %t6629 = alloca i64
  %t6631 = alloca i64
  %t6634 = alloca i64
  %t6637 = alloca i64
  %t6643 = alloca i64
  %t6645 = alloca i64
  store i64 %a156, ptr %t6590
  store i64 %a157, ptr %t6591
  %r6592 = load i64, ptr %t6591
  store i64 %r6592, ptr %t6593
  %r6594 = load i64, ptr %t6593
  %r6595 = load i64, ptr %t6593
  %r6596 = call i64 @malloc(i64 %r6595)
  store i64 %r6596, ptr %t6597
  %r6598 = load i64, ptr %t6597
  store i64 %r6598, ptr %t6599
  %r6600 = load i64, ptr %t6599
  store i64 %r6600, ptr %t6601
  store i64 0, ptr %t6602
  %r6603 = load i64, ptr %t6601
  %r6604 = load i64, ptr %t6602
  %r6605 = icmp eq i64 %r6603, %r6604
  %r6606 = zext i1 %r6605 to i64
  store i64 %r6606, ptr %t6607
  %r6608 = load i64, ptr %t6607
  %r6609 = icmp ne i64 %r6608, 0
  store i64 zeroinitializer, ptr %t6610
  br i1 %r6609, label %L6611, label %L6613
L6611:
  %r6614 = call i64 @rt_sv_fail()
  store i64 %r6614, ptr %t6615
  store i64 0, ptr %t6610
  br label %L6613
L6613:
  store i64 10, ptr %t6616
  %r6617 = load i64, ptr %t6616
  store i64 10, ptr %t6618
  %r6619 = load i64, ptr %t6618
  %r6620 = call i64 @rt_st(i64 %r6619)
  store i64 %r6620, ptr %t6621
  store i64 1, ptr %t6622
  %r6623 = load i64, ptr %t6621
  %r6624 = load i64, ptr %t6622
  %r6625 = call i64 @rt_wadd(i64 %r6623, i64 %r6624, i64 7)
  store i64 %r6625, ptr %t6626
  %r6627 = load i64, ptr %t6626
  %r6628 = call i64 @rt_set_st(i64 %r6617,i64 %r6627)
  store i64 %r6628, ptr %t6629
  %r6630 = load i64, ptr %t6599
  store i64 %r6630, ptr %t6631
  %r6632 = load i64, ptr %t6631
  %r6633 = load i64, ptr %t6590
  store i64 %r6633, ptr %t6634
  %r6635 = load i64, ptr %t6634
  %r6636 = load i64, ptr %t6591
  store i64 %r6636, ptr %t6637
  %r6638 = load i64, ptr %t6637
  %r6639 = load i64, ptr %t6631
  %r6640 = load i64, ptr %t6634
  %r6641 = load i64, ptr %t6637
  %r6642 = call i64 @memcpy(i64 %r6639, i64 %r6640, i64 %r6641)
  store i64 %r6642, ptr %t6643
  %r6644 = load i64, ptr %t6599
  store i64 %r6644, ptr %t6645
  %r6646 = load i64, ptr %t6645
  ret i64 %r6646
}
define i64 @rt_box_free(i64 %a158) {
entry:
  %t6647 = alloca i64
  %t6649 = alloca i64
  %t6652 = alloca i64
  %t6654 = alloca i64
  %t6657 = alloca i64
  %t6658 = alloca i64
  %t6662 = alloca i64
  %t6665 = alloca i64
  %t6666 = alloca i64
  store i64 %a158, ptr %t6647
  %r6648 = load i64, ptr %t6647
  store i64 %r6648, ptr %t6649
  %r6650 = load i64, ptr %t6649
  %r6651 = load i64, ptr %t6649
  call void @free(i64 %r6651)
  store i64 10, ptr %t6652
  %r6653 = load i64, ptr %t6652
  store i64 10, ptr %t6654
  %r6655 = load i64, ptr %t6654
  %r6656 = call i64 @rt_st(i64 %r6655)
  store i64 %r6656, ptr %t6657
  store i64 1, ptr %t6658
  %r6659 = load i64, ptr %t6657
  %r6660 = load i64, ptr %t6658
  %r6661 = call i64 @rt_wsub(i64 %r6659, i64 %r6660, i64 7)
  store i64 %r6661, ptr %t6662
  %r6663 = load i64, ptr %t6662
  %r6664 = call i64 @rt_set_st(i64 %r6653,i64 %r6663)
  store i64 %r6664, ptr %t6665
  store i64 0, ptr %t6666
  %r6667 = load i64, ptr %t6666
  ret i64 %r6667
}
define i64 @rt_raw_alloc(i64 %a159) {
entry:
  %t6668 = alloca i64
  %t6670 = alloca i64
  %t6672 = alloca i64
  %t6674 = alloca i64
  %t6675 = alloca i64
  %t6680 = alloca i64
  %t6687 = alloca i64
  %t6683 = alloca i64
  %t6690 = alloca i64
  %t6691 = alloca i64
  %t6696 = alloca i64
  %t6704 = alloca i64
  %t6699 = alloca i64
  %t6705 = alloca i64
  %t6708 = alloca i64
  %t6713 = alloca i64
  %t6715 = alloca i64
  %t6717 = alloca i64
  %t6718 = alloca i64
  %t6723 = alloca i64
  %t6731 = alloca i64
  %t6726 = alloca i64
  %t6732 = alloca i64
  %t6734 = alloca i64
  %t6737 = alloca i64
  %t6738 = alloca i64
  %t6742 = alloca i64
  %t6745 = alloca i64
  %t6747 = alloca i64
  store i64 %a159, ptr %t6668
  %r6669 = load i64, ptr %t6668
  store i64 %r6669, ptr %t6670
  %r6671 = load i64, ptr %t6670
  store i64 %r6671, ptr %t6672
  %r6673 = load i64, ptr %t6672
  store i64 %r6673, ptr %t6674
  store i64 0, ptr %t6675
  %r6676 = load i64, ptr %t6674
  %r6677 = load i64, ptr %t6675
  %r6678 = icmp eq i64 %r6676, %r6677
  %r6679 = zext i1 %r6678 to i64
  store i64 %r6679, ptr %t6680
  %r6681 = load i64, ptr %t6680
  %r6682 = icmp ne i64 %r6681, 0
  store i64 zeroinitializer, ptr %t6683
  br i1 %r6682, label %L6684, label %L6686
L6684:
  store i64 1, ptr %t6687
  %r6688 = load i64, ptr %t6687
  store i64 %r6688, ptr %t6672
  store i64 0, ptr %t6683
  br label %L6686
L6686:
  %r6689 = load i64, ptr %t6672
  store i64 %r6689, ptr %t6690
  store i64 0, ptr %t6691
  %r6692 = load i64, ptr %t6690
  %r6693 = load i64, ptr %t6691
  %r6694 = icmp slt i64 %r6692, %r6693
  %r6695 = zext i1 %r6694 to i64
  store i64 %r6695, ptr %t6696
  %r6697 = load i64, ptr %t6696
  %r6698 = icmp ne i64 %r6697, 0
  store i64 zeroinitializer, ptr %t6699
  br i1 %r6698, label %L6700, label %L6702
L6700:
  %r6703 = call i64 @rt_sv_fail()
  store i64 %r6703, ptr %t6704
  store i64 0, ptr %t6699
  br label %L6702
L6702:
  store i64 1, ptr %t6705
  %r6706 = load i64, ptr %t6705
  %r6707 = load i64, ptr %t6672
  store i64 %r6707, ptr %t6708
  %r6709 = load i64, ptr %t6708
  %r6710 = load i64, ptr %t6705
  %r6711 = load i64, ptr %t6708
  %r6712 = call i64 @calloc(i64 %r6710, i64 %r6711)
  store i64 %r6712, ptr %t6713
  %r6714 = load i64, ptr %t6713
  store i64 %r6714, ptr %t6715
  %r6716 = load i64, ptr %t6715
  store i64 %r6716, ptr %t6717
  store i64 0, ptr %t6718
  %r6719 = load i64, ptr %t6717
  %r6720 = load i64, ptr %t6718
  %r6721 = icmp eq i64 %r6719, %r6720
  %r6722 = zext i1 %r6721 to i64
  store i64 %r6722, ptr %t6723
  %r6724 = load i64, ptr %t6723
  %r6725 = icmp ne i64 %r6724, 0
  store i64 zeroinitializer, ptr %t6726
  br i1 %r6725, label %L6727, label %L6729
L6727:
  %r6730 = call i64 @rt_sv_fail()
  store i64 %r6730, ptr %t6731
  store i64 0, ptr %t6726
  br label %L6729
L6729:
  store i64 10, ptr %t6732
  %r6733 = load i64, ptr %t6732
  store i64 10, ptr %t6734
  %r6735 = load i64, ptr %t6734
  %r6736 = call i64 @rt_st(i64 %r6735)
  store i64 %r6736, ptr %t6737
  store i64 1, ptr %t6738
  %r6739 = load i64, ptr %t6737
  %r6740 = load i64, ptr %t6738
  %r6741 = call i64 @rt_wadd(i64 %r6739, i64 %r6740, i64 7)
  store i64 %r6741, ptr %t6742
  %r6743 = load i64, ptr %t6742
  %r6744 = call i64 @rt_set_st(i64 %r6733,i64 %r6743)
  store i64 %r6744, ptr %t6745
  %r6746 = load i64, ptr %t6715
  store i64 %r6746, ptr %t6747
  %r6748 = load i64, ptr %t6747
  ret i64 %r6748
}
define i64 @rt_raw_free(i64 %a160) {
entry:
  %t6749 = alloca i64
  %t6751 = alloca i64
  %t6754 = alloca i64
  %t6756 = alloca i64
  %t6759 = alloca i64
  %t6760 = alloca i64
  %t6764 = alloca i64
  %t6767 = alloca i64
  %t6768 = alloca i64
  store i64 %a160, ptr %t6749
  %r6750 = load i64, ptr %t6749
  store i64 %r6750, ptr %t6751
  %r6752 = load i64, ptr %t6751
  %r6753 = load i64, ptr %t6751
  call void @free(i64 %r6753)
  store i64 10, ptr %t6754
  %r6755 = load i64, ptr %t6754
  store i64 10, ptr %t6756
  %r6757 = load i64, ptr %t6756
  %r6758 = call i64 @rt_st(i64 %r6757)
  store i64 %r6758, ptr %t6759
  store i64 1, ptr %t6760
  %r6761 = load i64, ptr %t6759
  %r6762 = load i64, ptr %t6760
  %r6763 = call i64 @rt_wsub(i64 %r6761, i64 %r6762, i64 7)
  store i64 %r6763, ptr %t6764
  %r6765 = load i64, ptr %t6764
  %r6766 = call i64 @rt_set_st(i64 %r6755,i64 %r6765)
  store i64 %r6766, ptr %t6767
  store i64 0, ptr %t6768
  %r6769 = load i64, ptr %t6768
  ret i64 %r6769
}
define i64 @rt_raw_read8(i64 %a161) {
entry:
  %t6770 = alloca i64
  %t6772 = alloca i64
  %t6775 = alloca i64
  store i64 %a161, ptr %t6770
  %r6771 = load i64, ptr %t6770
  store i64 %r6771, ptr %t6772
  %r6773 = load i64, ptr %t6772
  %r6774 = call i64 @rt_peek8(i64 %r6773)
  store i64 %r6774, ptr %t6775
  %r6776 = load i64, ptr %t6775
  ret i64 %r6776
}
define i64 @rt_raw_write8(i64 %a162,i64 %a163) {
entry:
  %t6777 = alloca i64
  %t6778 = alloca i64
  %t6780 = alloca i64
  %t6783 = alloca i64
  %t6786 = alloca i64
  %t6787 = alloca i64
  store i64 %a162, ptr %t6777
  store i64 %a163, ptr %t6778
  %r6779 = load i64, ptr %t6777
  store i64 %r6779, ptr %t6780
  %r6781 = load i64, ptr %t6780
  %r6782 = load i64, ptr %t6778
  store i64 %r6782, ptr %t6783
  %r6784 = load i64, ptr %t6783
  %r6785 = call i64 @rt_poke8(i64 %r6781,i64 %r6784)
  store i64 %r6785, ptr %t6786
  store i64 0, ptr %t6787
  %r6788 = load i64, ptr %t6787
  ret i64 %r6788
}
define i64 @rt_raw_read64(i64 %a164) {
entry:
  %t6789 = alloca i64
  %t6791 = alloca i64
  %t6794 = alloca i64
  store i64 %a164, ptr %t6789
  %r6790 = load i64, ptr %t6789
  store i64 %r6790, ptr %t6791
  %r6792 = load i64, ptr %t6791
  %r6793 = call i64 @rt_peek(i64 %r6792)
  store i64 %r6793, ptr %t6794
  %r6795 = load i64, ptr %t6794
  ret i64 %r6795
}
define i64 @rt_raw_write64(i64 %a165,i64 %a166) {
entry:
  %t6796 = alloca i64
  %t6797 = alloca i64
  %t6799 = alloca i64
  %t6802 = alloca i64
  %t6805 = alloca i64
  %t6806 = alloca i64
  store i64 %a165, ptr %t6796
  store i64 %a166, ptr %t6797
  %r6798 = load i64, ptr %t6796
  store i64 %r6798, ptr %t6799
  %r6800 = load i64, ptr %t6799
  %r6801 = load i64, ptr %t6797
  store i64 %r6801, ptr %t6802
  %r6803 = load i64, ptr %t6802
  %r6804 = call i64 @rt_poke(i64 %r6800,i64 %r6803)
  store i64 %r6804, ptr %t6805
  store i64 0, ptr %t6806
  %r6807 = load i64, ptr %t6806
  ret i64 %r6807
}
define i64 @rt_raw_copy(i64 %a167,i64 %a168,i64 %a169) {
entry:
  %t6808 = alloca i64
  %t6809 = alloca i64
  %t6810 = alloca i64
  %t6812 = alloca i64
  %t6815 = alloca i64
  %t6818 = alloca i64
  %t6824 = alloca i64
  %t6825 = alloca i64
  store i64 %a167, ptr %t6808
  store i64 %a168, ptr %t6809
  store i64 %a169, ptr %t6810
  %r6811 = load i64, ptr %t6808
  store i64 %r6811, ptr %t6812
  %r6813 = load i64, ptr %t6812
  %r6814 = load i64, ptr %t6809
  store i64 %r6814, ptr %t6815
  %r6816 = load i64, ptr %t6815
  %r6817 = load i64, ptr %t6810
  store i64 %r6817, ptr %t6818
  %r6819 = load i64, ptr %t6818
  %r6820 = load i64, ptr %t6812
  %r6821 = load i64, ptr %t6815
  %r6822 = load i64, ptr %t6818
  %r6823 = call i64 @memmove(i64 %r6820, i64 %r6821, i64 %r6822)
  store i64 %r6823, ptr %t6824
  store i64 0, ptr %t6825
  %r6826 = load i64, ptr %t6825
  ret i64 %r6826
}
define i64 @rt_raw_string_addr(i64 %a170) {
entry:
  %t6827 = alloca i64
  %t6829 = alloca i64
  %t6832 = alloca i64
  %t6834 = alloca i64
  %t6837 = alloca i64
  %t6840 = alloca i64
  store i64 %a170, ptr %t6827
  %r6828 = load i64, ptr %t6827
  store i64 %r6828, ptr %t6829
  %r6830 = load i64, ptr %t6829
  %r6831 = call i64 @rt_sv_obj(i64 %r6830)
  store i64 %r6831, ptr %t6832
  %r6833 = load i64, ptr %t6832
  store i64 2, ptr %t6834
  %r6835 = load i64, ptr %t6834
  %r6836 = call i64 @rt_at(i64 %r6833,i64 %r6835)
  store i64 %r6836, ptr %t6837
  %r6838 = load i64, ptr %t6837
  %r6839 = call i64 @rt_peek(i64 %r6838)
  store i64 %r6839, ptr %t6840
  %r6841 = load i64, ptr %t6840
  ret i64 %r6841
}
define i64 @rt_raw_string_from(i64 %a171,i64 %a172) {
entry:
  %t6842 = alloca i64
  %t6843 = alloca i64
  %t6845 = alloca i64
  %t6846 = alloca i64
  %t6851 = alloca i64
  %t6859 = alloca i64
  %t6854 = alloca i64
  %t6861 = alloca i64
  %t6863 = alloca i64
  %t6865 = alloca i64
  %t6866 = alloca i64
  %t6871 = alloca i64
  %t6879 = alloca i64
  %t6882 = alloca i64
  %t6884 = alloca i64
  %t6886 = alloca i64
  %t6889 = alloca i64
  %t6892 = alloca i64
  %t6894 = alloca i64
  %t6896 = alloca i64
  %t6899 = alloca i64
  %t6902 = alloca i64
  %t6905 = alloca i64
  %t6908 = alloca i64
  %t6914 = alloca i64
  %t6916 = alloca i64
  %t6919 = alloca i64
  %t6922 = alloca i64
  %t6874 = alloca i64
  %t6924 = alloca i64
  store i64 %a171, ptr %t6842
  store i64 %a172, ptr %t6843
  %r6844 = load i64, ptr %t6843
  store i64 %r6844, ptr %t6845
  store i64 0, ptr %t6846
  %r6847 = load i64, ptr %t6845
  %r6848 = load i64, ptr %t6846
  %r6849 = icmp slt i64 %r6847, %r6848
  %r6850 = zext i1 %r6849 to i64
  store i64 %r6850, ptr %t6851
  %r6852 = load i64, ptr %t6851
  %r6853 = icmp ne i64 %r6852, 0
  store i64 zeroinitializer, ptr %t6854
  br i1 %r6853, label %L6855, label %L6857
L6855:
  %r6858 = call i64 @rt_sv_fail()
  store i64 %r6858, ptr %t6859
  store i64 0, ptr %t6854
  br label %L6857
L6857:
  %r6860 = call i64 @rt_str_new()
  store i64 %r6860, ptr %t6861
  %r6862 = load i64, ptr %t6861
  store i64 %r6862, ptr %t6863
  %r6864 = load i64, ptr %t6843
  store i64 %r6864, ptr %t6865
  store i64 0, ptr %t6866
  %r6867 = load i64, ptr %t6865
  %r6868 = load i64, ptr %t6866
  %r6869 = icmp ne i64 %r6867, %r6868
  %r6870 = zext i1 %r6869 to i64
  store i64 %r6870, ptr %t6871
  %r6872 = load i64, ptr %t6871
  %r6873 = icmp ne i64 %r6872, 0
  store i64 zeroinitializer, ptr %t6874
  br i1 %r6873, label %L6875, label %L6877
L6875:
  %r6878 = load i64, ptr %t6863
  store i64 %r6878, ptr %t6879
  %r6880 = load i64, ptr %t6879
  %r6881 = call i64 @rt_sv_obj(i64 %r6880)
  store i64 %r6881, ptr %t6882
  %r6883 = load i64, ptr %t6882
  store i64 %r6883, ptr %t6884
  %r6885 = load i64, ptr %t6884
  store i64 %r6885, ptr %t6886
  %r6887 = load i64, ptr %t6886
  %r6888 = load i64, ptr %t6843
  store i64 %r6888, ptr %t6889
  %r6890 = load i64, ptr %t6889
  %r6891 = call i64 @rt_s_reserve(i64 %r6887,i64 %r6890)
  store i64 %r6891, ptr %t6892
  %r6893 = load i64, ptr %t6884
  store i64 %r6893, ptr %t6894
  %r6895 = load i64, ptr %t6894
  store i64 2, ptr %t6896
  %r6897 = load i64, ptr %t6896
  %r6898 = call i64 @rt_at(i64 %r6895,i64 %r6897)
  store i64 %r6898, ptr %t6899
  %r6900 = load i64, ptr %t6899
  %r6901 = call i64 @rt_peek(i64 %r6900)
  store i64 %r6901, ptr %t6902
  %r6903 = load i64, ptr %t6902
  %r6904 = load i64, ptr %t6842
  store i64 %r6904, ptr %t6905
  %r6906 = load i64, ptr %t6905
  %r6907 = load i64, ptr %t6843
  store i64 %r6907, ptr %t6908
  %r6909 = load i64, ptr %t6908
  %r6910 = load i64, ptr %t6902
  %r6911 = load i64, ptr %t6905
  %r6912 = load i64, ptr %t6908
  %r6913 = call i64 @memcpy(i64 %r6910, i64 %r6911, i64 %r6912)
  store i64 %r6913, ptr %t6914
  %r6915 = load i64, ptr %t6884
  store i64 %r6915, ptr %t6916
  %r6917 = load i64, ptr %t6916
  %r6918 = load i64, ptr %t6843
  store i64 %r6918, ptr %t6919
  %r6920 = load i64, ptr %t6919
  %r6921 = call i64 @rt_poke(i64 %r6917,i64 %r6920)
  store i64 %r6921, ptr %t6922
  store i64 0, ptr %t6874
  br label %L6877
L6877:
  %r6923 = load i64, ptr %t6863
  store i64 %r6923, ptr %t6924
  %r6925 = load i64, ptr %t6924
  ret i64 %r6925
}
define i64 @rt_fn_copy(i64 %a173) {
entry:
  %t6926 = alloca i64
  %t6928 = alloca i64
  %t6929 = alloca i64
  %t6934 = alloca i64
  %t6936 = alloca i64
  %t6942 = alloca i64
  %t6943 = alloca i64
  %t6948 = alloca i64
  %t6957 = alloca i64
  %t6952 = alloca i64
  %t6961 = alloca i64
  %t6962 = alloca i64
  %t6966 = alloca i64
  %t6969 = alloca i64
  %t6970 = alloca i64
  %t6974 = alloca i64
  %t6977 = alloca i64
  %t6978 = alloca i64
  %t6982 = alloca i64
  %t6985 = alloca i64
  %t6987 = alloca i64
  store i64 %a173, ptr %t6926
  %r6927 = load i64, ptr %t6926
  store i64 %r6927, ptr %t6928
  store i64 0, ptr %t6929
  %r6930 = load i64, ptr %t6928
  %r6931 = load i64, ptr %t6929
  %r6932 = icmp eq i64 %r6930, %r6931
  %r6933 = zext i1 %r6932 to i64
  store i64 %r6933, ptr %t6934
  %r6935 = load i64, ptr %t6934
  store i64 %r6935, ptr %t6936
  %r6937 = load i64, ptr %t6936
  %r6938 = icmp ne i64 %r6937, 0
  br i1 %r6938, label %L6940, label %L6939
L6939:
  %r6941 = load i64, ptr %t6926
  store i64 %r6941, ptr %t6942
  store i64 -1, ptr %t6943
  %r6944 = load i64, ptr %t6942
  %r6945 = load i64, ptr %t6943
  %r6946 = icmp eq i64 %r6944, %r6945
  %r6947 = zext i1 %r6946 to i64
  store i64 %r6947, ptr %t6948
  %r6949 = load i64, ptr %t6948
  store i64 %r6949, ptr %t6936
  br label %L6940
L6940:
  %r6950 = load i64, ptr %t6936
  %r6951 = icmp ne i64 %r6950, 0
  store i64 zeroinitializer, ptr %t6952
  br i1 %r6951, label %L6953, label %L6955
L6953:
  %r6956 = load i64, ptr %t6926
  store i64 %r6956, ptr %t6957
  %r6958 = load i64, ptr %t6957
  ret i64 %r6958
L6959:
  store i64 0, ptr %t6952
  br label %L6955
L6955:
  %r6960 = load i64, ptr %t6926
  store i64 %r6960, ptr %t6961
  store i64 8, ptr %t6962
  %r6963 = load i64, ptr %t6961
  %r6964 = load i64, ptr %t6962
  %r6965 = call i64 @rt_wadd(i64 %r6963, i64 %r6964, i64 7)
  store i64 %r6965, ptr %t6966
  %r6967 = load i64, ptr %t6966
  %r6968 = load i64, ptr %t6926
  store i64 %r6968, ptr %t6969
  store i64 8, ptr %t6970
  %r6971 = load i64, ptr %t6969
  %r6972 = load i64, ptr %t6970
  %r6973 = call i64 @rt_wadd(i64 %r6971, i64 %r6972, i64 7)
  store i64 %r6973, ptr %t6974
  %r6975 = load i64, ptr %t6974
  %r6976 = call i64 @rt_peek(i64 %r6975)
  store i64 %r6976, ptr %t6977
  store i64 1, ptr %t6978
  %r6979 = load i64, ptr %t6977
  %r6980 = load i64, ptr %t6978
  %r6981 = call i64 @rt_wadd(i64 %r6979, i64 %r6980, i64 7)
  store i64 %r6981, ptr %t6982
  %r6983 = load i64, ptr %t6982
  %r6984 = call i64 @rt_poke(i64 %r6967,i64 %r6983)
  store i64 %r6984, ptr %t6985
  %r6986 = load i64, ptr %t6926
  store i64 %r6986, ptr %t6987
  %r6988 = load i64, ptr %t6987
  ret i64 %r6988
}
define i64 @rt_fn_free(i64 %a174) {
entry:
  %t6989 = alloca i64
  %t6991 = alloca i64
  %t6992 = alloca i64
  %t6997 = alloca i64
  %t6999 = alloca i64
  %t7005 = alloca i64
  %t7006 = alloca i64
  %t7011 = alloca i64
  %t7019 = alloca i64
  %t7015 = alloca i64
  %t7023 = alloca i64
  %t7024 = alloca i64
  %t7028 = alloca i64
  %t7031 = alloca i64
  %t7032 = alloca i64
  %t7036 = alloca i64
  %t7038 = alloca i64
  %t7040 = alloca i64
  %t7041 = alloca i64
  %t7046 = alloca i64
  %t7054 = alloca i64
  %t7055 = alloca i64
  %t7059 = alloca i64
  %t7062 = alloca i64
  %t7065 = alloca i64
  %t7066 = alloca i64
  %t7049 = alloca i64
  %t7070 = alloca i64
  %t7071 = alloca i64
  %t7075 = alloca i64
  %t7078 = alloca i64
  %t7080 = alloca i64
  %t7082 = alloca i64
  %t7083 = alloca i64
  %t7088 = alloca i64
  %t7096 = alloca i64
  %t7099 = alloca i64
  %t7101 = alloca i64
  %t7091 = alloca i64
  %t7107 = alloca i64
  %t7110 = alloca i64
  store i64 %a174, ptr %t6989
  %r6990 = load i64, ptr %t6989
  store i64 %r6990, ptr %t6991
  store i64 0, ptr %t6992
  %r6993 = load i64, ptr %t6991
  %r6994 = load i64, ptr %t6992
  %r6995 = icmp eq i64 %r6993, %r6994
  %r6996 = zext i1 %r6995 to i64
  store i64 %r6996, ptr %t6997
  %r6998 = load i64, ptr %t6997
  store i64 %r6998, ptr %t6999
  %r7000 = load i64, ptr %t6999
  %r7001 = icmp ne i64 %r7000, 0
  br i1 %r7001, label %L7003, label %L7002
L7002:
  %r7004 = load i64, ptr %t6989
  store i64 %r7004, ptr %t7005
  store i64 -1, ptr %t7006
  %r7007 = load i64, ptr %t7005
  %r7008 = load i64, ptr %t7006
  %r7009 = icmp eq i64 %r7007, %r7008
  %r7010 = zext i1 %r7009 to i64
  store i64 %r7010, ptr %t7011
  %r7012 = load i64, ptr %t7011
  store i64 %r7012, ptr %t6999
  br label %L7003
L7003:
  %r7013 = load i64, ptr %t6999
  %r7014 = icmp ne i64 %r7013, 0
  store i64 zeroinitializer, ptr %t7015
  br i1 %r7014, label %L7016, label %L7018
L7016:
  store i64 0, ptr %t7019
  %r7020 = load i64, ptr %t7019
  ret i64 %r7020
L7021:
  store i64 0, ptr %t7015
  br label %L7018
L7018:
  %r7022 = load i64, ptr %t6989
  store i64 %r7022, ptr %t7023
  store i64 8, ptr %t7024
  %r7025 = load i64, ptr %t7023
  %r7026 = load i64, ptr %t7024
  %r7027 = call i64 @rt_wadd(i64 %r7025, i64 %r7026, i64 7)
  store i64 %r7027, ptr %t7028
  %r7029 = load i64, ptr %t7028
  %r7030 = call i64 @rt_peek(i64 %r7029)
  store i64 %r7030, ptr %t7031
  store i64 1, ptr %t7032
  %r7033 = load i64, ptr %t7031
  %r7034 = load i64, ptr %t7032
  %r7035 = call i64 @rt_wsub(i64 %r7033, i64 %r7034, i64 7)
  store i64 %r7035, ptr %t7036
  %r7037 = load i64, ptr %t7036
  store i64 %r7037, ptr %t7038
  %r7039 = load i64, ptr %t7038
  store i64 %r7039, ptr %t7040
  store i64 0, ptr %t7041
  %r7042 = load i64, ptr %t7040
  %r7043 = load i64, ptr %t7041
  %r7044 = icmp sgt i64 %r7042, %r7043
  %r7045 = zext i1 %r7044 to i64
  store i64 %r7045, ptr %t7046
  %r7047 = load i64, ptr %t7046
  %r7048 = icmp ne i64 %r7047, 0
  store i64 zeroinitializer, ptr %t7049
  br i1 %r7048, label %L7050, label %L7052
L7050:
  %r7053 = load i64, ptr %t6989
  store i64 %r7053, ptr %t7054
  store i64 8, ptr %t7055
  %r7056 = load i64, ptr %t7054
  %r7057 = load i64, ptr %t7055
  %r7058 = call i64 @rt_wadd(i64 %r7056, i64 %r7057, i64 7)
  store i64 %r7058, ptr %t7059
  %r7060 = load i64, ptr %t7059
  %r7061 = load i64, ptr %t7038
  store i64 %r7061, ptr %t7062
  %r7063 = load i64, ptr %t7062
  %r7064 = call i64 @rt_poke(i64 %r7060,i64 %r7063)
  store i64 %r7064, ptr %t7065
  store i64 0, ptr %t7066
  %r7067 = load i64, ptr %t7066
  ret i64 %r7067
L7068:
  store i64 0, ptr %t7049
  br label %L7052
L7052:
  %r7069 = load i64, ptr %t6989
  store i64 %r7069, ptr %t7070
  store i64 16, ptr %t7071
  %r7072 = load i64, ptr %t7070
  %r7073 = load i64, ptr %t7071
  %r7074 = call i64 @rt_wadd(i64 %r7072, i64 %r7073, i64 7)
  store i64 %r7074, ptr %t7075
  %r7076 = load i64, ptr %t7075
  %r7077 = call i64 @rt_peek(i64 %r7076)
  store i64 %r7077, ptr %t7078
  %r7079 = load i64, ptr %t7078
  store i64 %r7079, ptr %t7080
  %r7081 = load i64, ptr %t7080
  store i64 %r7081, ptr %t7082
  store i64 0, ptr %t7083
  %r7084 = load i64, ptr %t7082
  %r7085 = load i64, ptr %t7083
  %r7086 = icmp ne i64 %r7084, %r7085
  %r7087 = zext i1 %r7086 to i64
  store i64 %r7087, ptr %t7088
  %r7089 = load i64, ptr %t7088
  %r7090 = icmp ne i64 %r7089, 0
  store i64 zeroinitializer, ptr %t7091
  br i1 %r7090, label %L7092, label %L7094
L7092:
  %r7095 = load i64, ptr %t7080
  store i64 %r7095, ptr %t7096
  %r7097 = load i64, ptr %t7096
  %r7098 = load i64, ptr %t6989
  store i64 %r7098, ptr %t7099
  %r7100 = load i64, ptr %t7099
  store i64 0, ptr %t7101
  %r7102 = load i64, ptr %t7101
  %r7103 = load i64, ptr %t7096
  %r7104 = load i64, ptr %t7099
  %r7105 = load i64, ptr %t7101
  call void @tr_call2v(i64 %r7103, i64 %r7104, i64 %r7105)
  store i64 0, ptr %t7091
  br label %L7094
L7094:
  %r7106 = load i64, ptr %t6989
  store i64 %r7106, ptr %t7107
  %r7108 = load i64, ptr %t7107
  %r7109 = call i64 @rt_box_free(i64 %r7108)
  store i64 %r7109, ptr %t7110
  %r7111 = load i64, ptr %t7110
  ret i64 %r7111
}
define i64 @rt_set_hooks(i64 %a175,i64 %a176) {
entry:
  %t7112 = alloca i64
  %t7113 = alloca i64
  %t7114 = alloca i64
  %t7117 = alloca i64
  %t7120 = alloca i64
  %t7121 = alloca i64
  %t7124 = alloca i64
  %t7127 = alloca i64
  store i64 %a175, ptr %t7112
  store i64 %a176, ptr %t7113
  store i64 11, ptr %t7114
  %r7115 = load i64, ptr %t7114
  %r7116 = load i64, ptr %t7112
  store i64 %r7116, ptr %t7117
  %r7118 = load i64, ptr %t7117
  %r7119 = call i64 @rt_set_st(i64 %r7115,i64 %r7118)
  store i64 %r7119, ptr %t7120
  store i64 12, ptr %t7121
  %r7122 = load i64, ptr %t7121
  %r7123 = load i64, ptr %t7113
  store i64 %r7123, ptr %t7124
  %r7125 = load i64, ptr %t7124
  %r7126 = call i64 @rt_set_st(i64 %r7122,i64 %r7125)
  store i64 %r7126, ptr %t7127
  ret i64 0
}
define i64 @rt_export_enter(i64 %a177,i64 %a178) {
entry:
  %t7128 = alloca i64
  %t7129 = alloca i64
  %t7130 = alloca i64
  %t7133 = alloca i64
  %t7134 = alloca i64
  %t7139 = alloca i64
  %t7146 = alloca i64
  %t7142 = alloca i64
  %t7150 = alloca i64
  %t7153 = alloca i64
  %t7156 = alloca i64
  %t7157 = alloca i64
  store i64 %a177, ptr %t7128
  store i64 %a178, ptr %t7129
  store i64 11, ptr %t7130
  %r7131 = load i64, ptr %t7130
  %r7132 = call i64 @rt_st(i64 %r7131)
  store i64 %r7132, ptr %t7133
  store i64 0, ptr %t7134
  %r7135 = load i64, ptr %t7133
  %r7136 = load i64, ptr %t7134
  %r7137 = icmp ne i64 %r7135, %r7136
  %r7138 = zext i1 %r7137 to i64
  store i64 %r7138, ptr %t7139
  %r7140 = load i64, ptr %t7139
  %r7141 = icmp ne i64 %r7140, 0
  store i64 zeroinitializer, ptr %t7142
  br i1 %r7141, label %L7143, label %L7145
L7143:
  store i64 0, ptr %t7146
  %r7147 = load i64, ptr %t7146
  ret i64 %r7147
L7148:
  store i64 0, ptr %t7142
  br label %L7145
L7145:
  %r7149 = load i64, ptr %t7128
  store i64 %r7149, ptr %t7150
  %r7151 = load i64, ptr %t7150
  %r7152 = load i64, ptr %t7129
  store i64 %r7152, ptr %t7153
  %r7154 = load i64, ptr %t7153
  %r7155 = call i64 @rt_set_hooks(i64 %r7151,i64 %r7154)
  store i64 %r7155, ptr %t7156
  store i64 1, ptr %t7157
  %r7158 = load i64, ptr %t7157
  ret i64 %r7158
}
define i64 @rt_export_leave(i64 %a179) {
entry:
  %t7159 = alloca i64
  %t7161 = alloca i64
  %t7162 = alloca i64
  %t7167 = alloca i64
  %t7170 = alloca i64
  %t7175 = alloca i64
  %t7178 = alloca i64
  %t7179 = alloca i64
  %t7184 = alloca i64
  %t7186 = alloca i64
  %t7191 = alloca i64
  %t7194 = alloca i64
  %t7195 = alloca i64
  %t7200 = alloca i64
  %t7203 = alloca i64
  %t7208 = alloca i64
  %t7211 = alloca i64
  %t7212 = alloca i64
  %t7217 = alloca i64
  %t7226 = alloca i64
  %t7228 = alloca i64
  %t7230 = alloca i64
  %t7231 = alloca i64
  %t7236 = alloca i64
  %t7244 = alloca i64
  %t7239 = alloca i64
  %t7221 = alloca i64
  %t7247 = alloca i64
  %t7248 = alloca i64
  %t7250 = alloca i64
  %t7255 = alloca i64
  %t7256 = alloca i64
  %t7261 = alloca i64
  %t7265 = alloca i64
  %t7267 = alloca i64
  %t7270 = alloca i64
  %t7271 = alloca i64
  %t7275 = alloca i64
  store i64 %a179, ptr %t7159
  %r7160 = load i64, ptr %t7159
  store i64 %r7160, ptr %t7161
  store i64 0, ptr %t7162
  %r7163 = load i64, ptr %t7161
  %r7164 = load i64, ptr %t7162
  %r7165 = icmp eq i64 %r7163, %r7164
  %r7166 = zext i1 %r7165 to i64
  store i64 %r7166, ptr %t7167
  %r7168 = load i64, ptr %t7167
  %r7169 = icmp ne i64 %r7168, 0
  store i64 zeroinitializer, ptr %t7170
  br i1 %r7169, label %L7171, label %L7173
L7171:
  ret i64 0
L7174:
  store i64 0, ptr %t7170
  br label %L7173
L7173:
  store i64 4, ptr %t7175
  %r7176 = load i64, ptr %t7175
  %r7177 = call i64 @rt_st(i64 %r7176)
  store i64 %r7177, ptr %t7178
  store i64 0, ptr %t7179
  %r7180 = load i64, ptr %t7178
  %r7181 = load i64, ptr %t7179
  %r7182 = icmp ne i64 %r7180, %r7181
  %r7183 = zext i1 %r7182 to i64
  store i64 %r7183, ptr %t7184
  %r7185 = load i64, ptr %t7184
  store i64 %r7185, ptr %t7186
  %r7187 = load i64, ptr %t7186
  %r7188 = icmp ne i64 %r7187, 0
  br i1 %r7188, label %L7190, label %L7189
L7189:
  store i64 9, ptr %t7191
  %r7192 = load i64, ptr %t7191
  %r7193 = call i64 @rt_st(i64 %r7192)
  store i64 %r7193, ptr %t7194
  store i64 0, ptr %t7195
  %r7196 = load i64, ptr %t7194
  %r7197 = load i64, ptr %t7195
  %r7198 = icmp ne i64 %r7196, %r7197
  %r7199 = zext i1 %r7198 to i64
  store i64 %r7199, ptr %t7200
  %r7201 = load i64, ptr %t7200
  store i64 %r7201, ptr %t7186
  br label %L7190
L7190:
  %r7202 = load i64, ptr %t7186
  store i64 %r7202, ptr %t7203
  %r7204 = load i64, ptr %t7203
  %r7205 = icmp ne i64 %r7204, 0
  br i1 %r7205, label %L7207, label %L7206
L7206:
  store i64 10, ptr %t7208
  %r7209 = load i64, ptr %t7208
  %r7210 = call i64 @rt_st(i64 %r7209)
  store i64 %r7210, ptr %t7211
  store i64 0, ptr %t7212
  %r7213 = load i64, ptr %t7211
  %r7214 = load i64, ptr %t7212
  %r7215 = icmp ne i64 %r7213, %r7214
  %r7216 = zext i1 %r7215 to i64
  store i64 %r7216, ptr %t7217
  %r7218 = load i64, ptr %t7217
  store i64 %r7218, ptr %t7203
  br label %L7207
L7207:
  %r7219 = load i64, ptr %t7203
  %r7220 = icmp ne i64 %r7219, 0
  store i64 zeroinitializer, ptr %t7221
  br i1 %r7220, label %L7222, label %L7224
L7222:
  %r7225 = call i64 @tr_stats_wanted()
  store i64 %r7225, ptr %t7226
  %r7227 = load i64, ptr %t7226
  store i64 %r7227, ptr %t7228
  %r7229 = load i64, ptr %t7228
  store i64 %r7229, ptr %t7230
  store i64 0, ptr %t7231
  %r7232 = load i64, ptr %t7230
  %r7233 = load i64, ptr %t7231
  %r7234 = icmp ne i64 %r7232, %r7233
  %r7235 = zext i1 %r7234 to i64
  store i64 %r7235, ptr %t7236
  %r7237 = load i64, ptr %t7236
  %r7238 = icmp ne i64 %r7237, 0
  store i64 zeroinitializer, ptr %t7239
  br i1 %r7238, label %L7240, label %L7242
L7240:
  %r7243 = call i64 @rt_report_leak()
  store i64 %r7243, ptr %t7244
  store i64 0, ptr %t7239
  br label %L7242
L7242:
  %r7245 = load i64, ptr %t7239
  store i64 %r7245, ptr %t7221
  br label %L7224
L7224:
  %r7246 = call i64 @rt_free_tables()
  store i64 %r7246, ptr %t7247
  store i64 0, ptr %t7248
  %r7249 = load i64, ptr %t7248
  store i64 %r7249, ptr %t7250
  br label %L7251
L7251:
  %r7254 = load i64, ptr %t7250
  store i64 %r7254, ptr %t7255
  store i64 16, ptr %t7256
  %r7257 = load i64, ptr %t7255
  %r7258 = load i64, ptr %t7256
  %r7259 = icmp slt i64 %r7257, %r7258
  %r7260 = zext i1 %r7259 to i64
  store i64 %r7260, ptr %t7261
  %r7262 = load i64, ptr %t7261
  %r7263 = icmp ne i64 %r7262, 0
  br i1 %r7263, label %L7252, label %L7253
L7252:
  %r7264 = load i64, ptr %t7250
  store i64 %r7264, ptr %t7265
  %r7266 = load i64, ptr %t7265
  store i64 0, ptr %t7267
  %r7268 = load i64, ptr %t7267
  %r7269 = call i64 @rt_set_st(i64 %r7266,i64 %r7268)
  store i64 %r7269, ptr %t7270
  store i64 1, ptr %t7271
  %r7272 = load i64, ptr %t7250
  %r7273 = load i64, ptr %t7271
  %r7274 = call i64 @rt_wadd(i64 %r7272, i64 %r7273, i64 7)
  store i64 %r7274, ptr %t7275
  %r7276 = load i64, ptr %t7275
  store i64 %r7276, ptr %t7250
  br label %L7251
L7253:
  ret i64 0
}
define i64 @rt_runtime_init() {
entry:
  %t7278 = alloca i64
  %t7280 = alloca i64
  %t7282 = alloca i64
  %t7283 = alloca i64
  %t7288 = alloca i64
  %t7295 = alloca i64
  %t7297 = alloca i64
  %t7300 = alloca i64
  %t7301 = alloca i64
  %t7303 = alloca i64
  %t7306 = alloca i64
  %t7291 = alloca i64
  %r7277 = call i64 @tr_stats_wanted()
  store i64 %r7277, ptr %t7278
  %r7279 = load i64, ptr %t7278
  store i64 %r7279, ptr %t7280
  %r7281 = load i64, ptr %t7280
  store i64 %r7281, ptr %t7282
  store i64 0, ptr %t7283
  %r7284 = load i64, ptr %t7282
  %r7285 = load i64, ptr %t7283
  %r7286 = icmp ne i64 %r7284, %r7285
  %r7287 = zext i1 %r7286 to i64
  store i64 %r7287, ptr %t7288
  %r7289 = load i64, ptr %t7288
  %r7290 = icmp ne i64 %r7289, 0
  store i64 zeroinitializer, ptr %t7291
  br i1 %r7290, label %L7292, label %L7294
L7292:
  store i64 13, ptr %t7295
  %r7296 = load i64, ptr %t7295
  store i64 1, ptr %t7297
  %r7298 = load i64, ptr %t7297
  %r7299 = call i64 @rt_set_st(i64 %r7296,i64 %r7298)
  store i64 %r7299, ptr %t7300
  store i64 3, ptr %t7301
  %r7302 = load i64, ptr %t7301
  store i64 1, ptr %t7303
  %r7304 = load i64, ptr %t7303
  %r7305 = call i64 @rt_set_shared(i64 %r7302,i64 %r7304)
  store i64 %r7305, ptr %t7306
  call void @tr_at_exit()
  store i64 0, ptr %t7291
  br label %L7294
L7294:
  %r7307 = load i64, ptr %t7291
  ret i64 %r7307
}
define i64 @rt_set_stats(i64 %a180) {
entry:
  %t7308 = alloca i64
  %t7309 = alloca i64
  %t7312 = alloca i64
  %t7315 = alloca i64
  store i64 %a180, ptr %t7308
  store i64 13, ptr %t7309
  %r7310 = load i64, ptr %t7309
  %r7311 = load i64, ptr %t7308
  store i64 %r7311, ptr %t7312
  %r7313 = load i64, ptr %t7312
  %r7314 = call i64 @rt_set_st(i64 %r7310,i64 %r7313)
  store i64 %r7314, ptr %t7315
  ret i64 0
}
define i64 @rt_runtime_finish() {
entry:
  %t7316 = alloca i64
  %t7319 = alloca i64
  %t7320 = alloca i64
  %t7325 = alloca i64
  %t7328 = alloca i64
  %t7334 = alloca i64
  %t7335 = alloca i64
  %t7338 = alloca i64
  %t7341 = alloca i64
  %t7343 = alloca i64
  %t7344 = alloca i64
  %t7347 = alloca i64
  %t7350 = alloca i64
  %t7352 = alloca i64
  %t7353 = alloca i64
  %t7356 = alloca i64
  %t7359 = alloca i64
  %t7361 = alloca i64
  %t7362 = alloca i64
  %t7365 = alloca i64
  %t7368 = alloca i64
  %t7370 = alloca i64
  %t7371 = alloca i64
  %t7374 = alloca i64
  %t7377 = alloca i64
  %t7378 = alloca i64
  %t7381 = alloca i64
  store i64 13, ptr %t7316
  %r7317 = load i64, ptr %t7316
  %r7318 = call i64 @rt_st(i64 %r7317)
  store i64 %r7318, ptr %t7319
  store i64 0, ptr %t7320
  %r7321 = load i64, ptr %t7319
  %r7322 = load i64, ptr %t7320
  %r7323 = icmp eq i64 %r7321, %r7322
  %r7324 = zext i1 %r7323 to i64
  store i64 %r7324, ptr %t7325
  %r7326 = load i64, ptr %t7325
  %r7327 = icmp ne i64 %r7326, 0
  store i64 zeroinitializer, ptr %t7328
  br i1 %r7327, label %L7329, label %L7331
L7329:
  ret i64 0
L7332:
  store i64 0, ptr %t7328
  br label %L7331
L7331:
  %r7333 = call i64 @rt_m_stats_a()
  store i64 %r7333, ptr %t7334
  store i64 4, ptr %t7335
  %r7336 = load i64, ptr %t7335
  %r7337 = call i64 @rt_st(i64 %r7336)
  store i64 %r7337, ptr %t7338
  %r7339 = load i64, ptr %t7338
  %r7340 = call i64 @rt_err_int(i64 %r7339)
  store i64 %r7340, ptr %t7341
  %r7342 = call i64 @rt_m_stats_b()
  store i64 %r7342, ptr %t7343
  store i64 9, ptr %t7344
  %r7345 = load i64, ptr %t7344
  %r7346 = call i64 @rt_st(i64 %r7345)
  store i64 %r7346, ptr %t7347
  %r7348 = load i64, ptr %t7347
  %r7349 = call i64 @rt_err_int(i64 %r7348)
  store i64 %r7349, ptr %t7350
  %r7351 = call i64 @rt_m_stats_c()
  store i64 %r7351, ptr %t7352
  store i64 10, ptr %t7353
  %r7354 = load i64, ptr %t7353
  %r7355 = call i64 @rt_st(i64 %r7354)
  store i64 %r7355, ptr %t7356
  %r7357 = load i64, ptr %t7356
  %r7358 = call i64 @rt_err_int(i64 %r7357)
  store i64 %r7358, ptr %t7359
  %r7360 = call i64 @rt_m_stats_d()
  store i64 %r7360, ptr %t7361
  store i64 1, ptr %t7362
  %r7363 = load i64, ptr %t7362
  %r7364 = call i64 @rt_st(i64 %r7363)
  store i64 %r7364, ptr %t7365
  %r7366 = load i64, ptr %t7365
  %r7367 = call i64 @rt_err_int(i64 %r7366)
  store i64 %r7367, ptr %t7368
  %r7369 = call i64 @rt_m_stats_b()
  store i64 %r7369, ptr %t7370
  store i64 6, ptr %t7371
  %r7372 = load i64, ptr %t7371
  %r7373 = call i64 @rt_st(i64 %r7372)
  store i64 %r7373, ptr %t7374
  %r7375 = load i64, ptr %t7374
  %r7376 = call i64 @rt_err_int(i64 %r7375)
  store i64 %r7376, ptr %t7377
  store i64 10, ptr %t7378
  %r7379 = load i64, ptr %t7378
  %r7380 = call i64 @rt_err(i64 %r7379)
  store i64 %r7380, ptr %t7381
  ret i64 0
}
define i64 @rt_m_task_args() {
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
  store i64 105, ptr %t7382
  %r7383 = load i64, ptr %t7382
  %r7384 = call i64 @rt_err(i64 %r7383)
  store i64 %r7384, ptr %t7385
  store i64 110, ptr %t7386
  %r7387 = load i64, ptr %t7386
  %r7388 = call i64 @rt_err(i64 %r7387)
  store i64 %r7388, ptr %t7389
  store i64 118, ptr %t7390
  %r7391 = load i64, ptr %t7390
  %r7392 = call i64 @rt_err(i64 %r7391)
  store i64 %r7392, ptr %t7393
  store i64 97, ptr %t7394
  %r7395 = load i64, ptr %t7394
  %r7396 = call i64 @rt_err(i64 %r7395)
  store i64 %r7396, ptr %t7397
  store i64 108, ptr %t7398
  %r7399 = load i64, ptr %t7398
  %r7400 = call i64 @rt_err(i64 %r7399)
  store i64 %r7400, ptr %t7401
  store i64 105, ptr %t7402
  %r7403 = load i64, ptr %t7402
  %r7404 = call i64 @rt_err(i64 %r7403)
  store i64 %r7404, ptr %t7405
  store i64 100, ptr %t7406
  %r7407 = load i64, ptr %t7406
  %r7408 = call i64 @rt_err(i64 %r7407)
  store i64 %r7408, ptr %t7409
  store i64 32, ptr %t7410
  %r7411 = load i64, ptr %t7410
  %r7412 = call i64 @rt_err(i64 %r7411)
  store i64 %r7412, ptr %t7413
  store i64 116, ptr %t7414
  %r7415 = load i64, ptr %t7414
  %r7416 = call i64 @rt_err(i64 %r7415)
  store i64 %r7416, ptr %t7417
  store i64 97, ptr %t7418
  %r7419 = load i64, ptr %t7418
  %r7420 = call i64 @rt_err(i64 %r7419)
  store i64 %r7420, ptr %t7421
  store i64 115, ptr %t7422
  %r7423 = load i64, ptr %t7422
  %r7424 = call i64 @rt_err(i64 %r7423)
  store i64 %r7424, ptr %t7425
  store i64 107, ptr %t7426
  %r7427 = load i64, ptr %t7426
  %r7428 = call i64 @rt_err(i64 %r7427)
  store i64 %r7428, ptr %t7429
  store i64 32, ptr %t7430
  %r7431 = load i64, ptr %t7430
  %r7432 = call i64 @rt_err(i64 %r7431)
  store i64 %r7432, ptr %t7433
  store i64 97, ptr %t7434
  %r7435 = load i64, ptr %t7434
  %r7436 = call i64 @rt_err(i64 %r7435)
  store i64 %r7436, ptr %t7437
  store i64 114, ptr %t7438
  %r7439 = load i64, ptr %t7438
  %r7440 = call i64 @rt_err(i64 %r7439)
  store i64 %r7440, ptr %t7441
  store i64 103, ptr %t7442
  %r7443 = load i64, ptr %t7442
  %r7444 = call i64 @rt_err(i64 %r7443)
  store i64 %r7444, ptr %t7445
  store i64 117, ptr %t7446
  %r7447 = load i64, ptr %t7446
  %r7448 = call i64 @rt_err(i64 %r7447)
  store i64 %r7448, ptr %t7449
  store i64 109, ptr %t7450
  %r7451 = load i64, ptr %t7450
  %r7452 = call i64 @rt_err(i64 %r7451)
  store i64 %r7452, ptr %t7453
  store i64 101, ptr %t7454
  %r7455 = load i64, ptr %t7454
  %r7456 = call i64 @rt_err(i64 %r7455)
  store i64 %r7456, ptr %t7457
  store i64 110, ptr %t7458
  %r7459 = load i64, ptr %t7458
  %r7460 = call i64 @rt_err(i64 %r7459)
  store i64 %r7460, ptr %t7461
  store i64 116, ptr %t7462
  %r7463 = load i64, ptr %t7462
  %r7464 = call i64 @rt_err(i64 %r7463)
  store i64 %r7464, ptr %t7465
  store i64 32, ptr %t7466
  %r7467 = load i64, ptr %t7466
  %r7468 = call i64 @rt_err(i64 %r7467)
  store i64 %r7468, ptr %t7469
  store i64 97, ptr %t7470
  %r7471 = load i64, ptr %t7470
  %r7472 = call i64 @rt_err(i64 %r7471)
  store i64 %r7472, ptr %t7473
  store i64 114, ptr %t7474
  %r7475 = load i64, ptr %t7474
  %r7476 = call i64 @rt_err(i64 %r7475)
  store i64 %r7476, ptr %t7477
  store i64 114, ptr %t7478
  %r7479 = load i64, ptr %t7478
  %r7480 = call i64 @rt_err(i64 %r7479)
  store i64 %r7480, ptr %t7481
  store i64 97, ptr %t7482
  %r7483 = load i64, ptr %t7482
  %r7484 = call i64 @rt_err(i64 %r7483)
  store i64 %r7484, ptr %t7485
  store i64 121, ptr %t7486
  %r7487 = load i64, ptr %t7486
  %r7488 = call i64 @rt_err(i64 %r7487)
  store i64 %r7488, ptr %t7489
  ret i64 0
}
define i64 @rt_m_task_alloc() {
entry:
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
  store i64 116, ptr %t7490
  %r7491 = load i64, ptr %t7490
  %r7492 = call i64 @rt_err(i64 %r7491)
  store i64 %r7492, ptr %t7493
  store i64 97, ptr %t7494
  %r7495 = load i64, ptr %t7494
  %r7496 = call i64 @rt_err(i64 %r7495)
  store i64 %r7496, ptr %t7497
  store i64 115, ptr %t7498
  %r7499 = load i64, ptr %t7498
  %r7500 = call i64 @rt_err(i64 %r7499)
  store i64 %r7500, ptr %t7501
  store i64 107, ptr %t7502
  %r7503 = load i64, ptr %t7502
  %r7504 = call i64 @rt_err(i64 %r7503)
  store i64 %r7504, ptr %t7505
  store i64 32, ptr %t7506
  %r7507 = load i64, ptr %t7506
  %r7508 = call i64 @rt_err(i64 %r7507)
  store i64 %r7508, ptr %t7509
  store i64 97, ptr %t7510
  %r7511 = load i64, ptr %t7510
  %r7512 = call i64 @rt_err(i64 %r7511)
  store i64 %r7512, ptr %t7513
  store i64 108, ptr %t7514
  %r7515 = load i64, ptr %t7514
  %r7516 = call i64 @rt_err(i64 %r7515)
  store i64 %r7516, ptr %t7517
  store i64 108, ptr %t7518
  %r7519 = load i64, ptr %t7518
  %r7520 = call i64 @rt_err(i64 %r7519)
  store i64 %r7520, ptr %t7521
  store i64 111, ptr %t7522
  %r7523 = load i64, ptr %t7522
  %r7524 = call i64 @rt_err(i64 %r7523)
  store i64 %r7524, ptr %t7525
  store i64 99, ptr %t7526
  %r7527 = load i64, ptr %t7526
  %r7528 = call i64 @rt_err(i64 %r7527)
  store i64 %r7528, ptr %t7529
  store i64 97, ptr %t7530
  %r7531 = load i64, ptr %t7530
  %r7532 = call i64 @rt_err(i64 %r7531)
  store i64 %r7532, ptr %t7533
  store i64 116, ptr %t7534
  %r7535 = load i64, ptr %t7534
  %r7536 = call i64 @rt_err(i64 %r7535)
  store i64 %r7536, ptr %t7537
  store i64 105, ptr %t7538
  %r7539 = load i64, ptr %t7538
  %r7540 = call i64 @rt_err(i64 %r7539)
  store i64 %r7540, ptr %t7541
  store i64 111, ptr %t7542
  %r7543 = load i64, ptr %t7542
  %r7544 = call i64 @rt_err(i64 %r7543)
  store i64 %r7544, ptr %t7545
  store i64 110, ptr %t7546
  %r7547 = load i64, ptr %t7546
  %r7548 = call i64 @rt_err(i64 %r7547)
  store i64 %r7548, ptr %t7549
  store i64 32, ptr %t7550
  %r7551 = load i64, ptr %t7550
  %r7552 = call i64 @rt_err(i64 %r7551)
  store i64 %r7552, ptr %t7553
  store i64 102, ptr %t7554
  %r7555 = load i64, ptr %t7554
  %r7556 = call i64 @rt_err(i64 %r7555)
  store i64 %r7556, ptr %t7557
  store i64 97, ptr %t7558
  %r7559 = load i64, ptr %t7558
  %r7560 = call i64 @rt_err(i64 %r7559)
  store i64 %r7560, ptr %t7561
  store i64 105, ptr %t7562
  %r7563 = load i64, ptr %t7562
  %r7564 = call i64 @rt_err(i64 %r7563)
  store i64 %r7564, ptr %t7565
  store i64 108, ptr %t7566
  %r7567 = load i64, ptr %t7566
  %r7568 = call i64 @rt_err(i64 %r7567)
  store i64 %r7568, ptr %t7569
  store i64 101, ptr %t7570
  %r7571 = load i64, ptr %t7570
  %r7572 = call i64 @rt_err(i64 %r7571)
  store i64 %r7572, ptr %t7573
  store i64 100, ptr %t7574
  %r7575 = load i64, ptr %t7574
  %r7576 = call i64 @rt_err(i64 %r7575)
  store i64 %r7576, ptr %t7577
  ret i64 0
}
define i64 @rt_m_task_input() {
entry:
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
  store i64 116, ptr %t7578
  %r7579 = load i64, ptr %t7578
  %r7580 = call i64 @rt_err(i64 %r7579)
  store i64 %r7580, ptr %t7581
  store i64 97, ptr %t7582
  %r7583 = load i64, ptr %t7582
  %r7584 = call i64 @rt_err(i64 %r7583)
  store i64 %r7584, ptr %t7585
  store i64 115, ptr %t7586
  %r7587 = load i64, ptr %t7586
  %r7588 = call i64 @rt_err(i64 %r7587)
  store i64 %r7588, ptr %t7589
  store i64 107, ptr %t7590
  %r7591 = load i64, ptr %t7590
  %r7592 = call i64 @rt_err(i64 %r7591)
  store i64 %r7592, ptr %t7593
  store i64 32, ptr %t7594
  %r7595 = load i64, ptr %t7594
  %r7596 = call i64 @rt_err(i64 %r7595)
  store i64 %r7596, ptr %t7597
  store i64 97, ptr %t7598
  %r7599 = load i64, ptr %t7598
  %r7600 = call i64 @rt_err(i64 %r7599)
  store i64 %r7600, ptr %t7601
  store i64 114, ptr %t7602
  %r7603 = load i64, ptr %t7602
  %r7604 = call i64 @rt_err(i64 %r7603)
  store i64 %r7604, ptr %t7605
  store i64 103, ptr %t7606
  %r7607 = load i64, ptr %t7606
  %r7608 = call i64 @rt_err(i64 %r7607)
  store i64 %r7608, ptr %t7609
  store i64 117, ptr %t7610
  %r7611 = load i64, ptr %t7610
  %r7612 = call i64 @rt_err(i64 %r7611)
  store i64 %r7612, ptr %t7613
  store i64 109, ptr %t7614
  %r7615 = load i64, ptr %t7614
  %r7616 = call i64 @rt_err(i64 %r7615)
  store i64 %r7616, ptr %t7617
  store i64 101, ptr %t7618
  %r7619 = load i64, ptr %t7618
  %r7620 = call i64 @rt_err(i64 %r7619)
  store i64 %r7620, ptr %t7621
  store i64 110, ptr %t7622
  %r7623 = load i64, ptr %t7622
  %r7624 = call i64 @rt_err(i64 %r7623)
  store i64 %r7624, ptr %t7625
  store i64 116, ptr %t7626
  %r7627 = load i64, ptr %t7626
  %r7628 = call i64 @rt_err(i64 %r7627)
  store i64 %r7628, ptr %t7629
  store i64 32, ptr %t7630
  %r7631 = load i64, ptr %t7630
  %r7632 = call i64 @rt_err(i64 %r7631)
  store i64 %r7632, ptr %t7633
  store i64 97, ptr %t7634
  %r7635 = load i64, ptr %t7634
  %r7636 = call i64 @rt_err(i64 %r7635)
  store i64 %r7636, ptr %t7637
  store i64 108, ptr %t7638
  %r7639 = load i64, ptr %t7638
  %r7640 = call i64 @rt_err(i64 %r7639)
  store i64 %r7640, ptr %t7641
  store i64 108, ptr %t7642
  %r7643 = load i64, ptr %t7642
  %r7644 = call i64 @rt_err(i64 %r7643)
  store i64 %r7644, ptr %t7645
  store i64 111, ptr %t7646
  %r7647 = load i64, ptr %t7646
  %r7648 = call i64 @rt_err(i64 %r7647)
  store i64 %r7648, ptr %t7649
  store i64 99, ptr %t7650
  %r7651 = load i64, ptr %t7650
  %r7652 = call i64 @rt_err(i64 %r7651)
  store i64 %r7652, ptr %t7653
  store i64 97, ptr %t7654
  %r7655 = load i64, ptr %t7654
  %r7656 = call i64 @rt_err(i64 %r7655)
  store i64 %r7656, ptr %t7657
  store i64 116, ptr %t7658
  %r7659 = load i64, ptr %t7658
  %r7660 = call i64 @rt_err(i64 %r7659)
  store i64 %r7660, ptr %t7661
  store i64 105, ptr %t7662
  %r7663 = load i64, ptr %t7662
  %r7664 = call i64 @rt_err(i64 %r7663)
  store i64 %r7664, ptr %t7665
  store i64 111, ptr %t7666
  %r7667 = load i64, ptr %t7666
  %r7668 = call i64 @rt_err(i64 %r7667)
  store i64 %r7668, ptr %t7669
  store i64 110, ptr %t7670
  %r7671 = load i64, ptr %t7670
  %r7672 = call i64 @rt_err(i64 %r7671)
  store i64 %r7672, ptr %t7673
  store i64 32, ptr %t7674
  %r7675 = load i64, ptr %t7674
  %r7676 = call i64 @rt_err(i64 %r7675)
  store i64 %r7676, ptr %t7677
  store i64 102, ptr %t7678
  %r7679 = load i64, ptr %t7678
  %r7680 = call i64 @rt_err(i64 %r7679)
  store i64 %r7680, ptr %t7681
  store i64 97, ptr %t7682
  %r7683 = load i64, ptr %t7682
  %r7684 = call i64 @rt_err(i64 %r7683)
  store i64 %r7684, ptr %t7685
  store i64 105, ptr %t7686
  %r7687 = load i64, ptr %t7686
  %r7688 = call i64 @rt_err(i64 %r7687)
  store i64 %r7688, ptr %t7689
  store i64 108, ptr %t7690
  %r7691 = load i64, ptr %t7690
  %r7692 = call i64 @rt_err(i64 %r7691)
  store i64 %r7692, ptr %t7693
  store i64 101, ptr %t7694
  %r7695 = load i64, ptr %t7694
  %r7696 = call i64 @rt_err(i64 %r7695)
  store i64 %r7696, ptr %t7697
  store i64 100, ptr %t7698
  %r7699 = load i64, ptr %t7698
  %r7700 = call i64 @rt_err(i64 %r7699)
  store i64 %r7700, ptr %t7701
  ret i64 0
}
define i64 @rt_m_task_start() {
entry:
  %t7702 = alloca i64
  %t7705 = alloca i64
  %t7706 = alloca i64
  %t7709 = alloca i64
  %t7710 = alloca i64
  %t7713 = alloca i64
  %t7714 = alloca i64
  %t7717 = alloca i64
  %t7718 = alloca i64
  %t7721 = alloca i64
  %t7722 = alloca i64
  %t7725 = alloca i64
  %t7726 = alloca i64
  %t7729 = alloca i64
  %t7730 = alloca i64
  %t7733 = alloca i64
  %t7734 = alloca i64
  %t7737 = alloca i64
  %t7738 = alloca i64
  %t7741 = alloca i64
  %t7742 = alloca i64
  %t7745 = alloca i64
  %t7746 = alloca i64
  %t7749 = alloca i64
  %t7750 = alloca i64
  %t7753 = alloca i64
  %t7754 = alloca i64
  %t7757 = alloca i64
  %t7758 = alloca i64
  %t7761 = alloca i64
  %t7762 = alloca i64
  %t7765 = alloca i64
  %t7766 = alloca i64
  %t7769 = alloca i64
  %t7770 = alloca i64
  %t7773 = alloca i64
  %t7774 = alloca i64
  %t7777 = alloca i64
  %t7778 = alloca i64
  %t7781 = alloca i64
  %t7782 = alloca i64
  %t7785 = alloca i64
  %t7786 = alloca i64
  %t7789 = alloca i64
  store i64 119, ptr %t7702
  %r7703 = load i64, ptr %t7702
  %r7704 = call i64 @rt_err(i64 %r7703)
  store i64 %r7704, ptr %t7705
  store i64 111, ptr %t7706
  %r7707 = load i64, ptr %t7706
  %r7708 = call i64 @rt_err(i64 %r7707)
  store i64 %r7708, ptr %t7709
  store i64 114, ptr %t7710
  %r7711 = load i64, ptr %t7710
  %r7712 = call i64 @rt_err(i64 %r7711)
  store i64 %r7712, ptr %t7713
  store i64 107, ptr %t7714
  %r7715 = load i64, ptr %t7714
  %r7716 = call i64 @rt_err(i64 %r7715)
  store i64 %r7716, ptr %t7717
  store i64 101, ptr %t7718
  %r7719 = load i64, ptr %t7718
  %r7720 = call i64 @rt_err(i64 %r7719)
  store i64 %r7720, ptr %t7721
  store i64 114, ptr %t7722
  %r7723 = load i64, ptr %t7722
  %r7724 = call i64 @rt_err(i64 %r7723)
  store i64 %r7724, ptr %t7725
  store i64 32, ptr %t7726
  %r7727 = load i64, ptr %t7726
  %r7728 = call i64 @rt_err(i64 %r7727)
  store i64 %r7728, ptr %t7729
  store i64 99, ptr %t7730
  %r7731 = load i64, ptr %t7730
  %r7732 = call i64 @rt_err(i64 %r7731)
  store i64 %r7732, ptr %t7733
  store i64 114, ptr %t7734
  %r7735 = load i64, ptr %t7734
  %r7736 = call i64 @rt_err(i64 %r7735)
  store i64 %r7736, ptr %t7737
  store i64 101, ptr %t7738
  %r7739 = load i64, ptr %t7738
  %r7740 = call i64 @rt_err(i64 %r7739)
  store i64 %r7740, ptr %t7741
  store i64 97, ptr %t7742
  %r7743 = load i64, ptr %t7742
  %r7744 = call i64 @rt_err(i64 %r7743)
  store i64 %r7744, ptr %t7745
  store i64 116, ptr %t7746
  %r7747 = load i64, ptr %t7746
  %r7748 = call i64 @rt_err(i64 %r7747)
  store i64 %r7748, ptr %t7749
  store i64 105, ptr %t7750
  %r7751 = load i64, ptr %t7750
  %r7752 = call i64 @rt_err(i64 %r7751)
  store i64 %r7752, ptr %t7753
  store i64 111, ptr %t7754
  %r7755 = load i64, ptr %t7754
  %r7756 = call i64 @rt_err(i64 %r7755)
  store i64 %r7756, ptr %t7757
  store i64 110, ptr %t7758
  %r7759 = load i64, ptr %t7758
  %r7760 = call i64 @rt_err(i64 %r7759)
  store i64 %r7760, ptr %t7761
  store i64 32, ptr %t7762
  %r7763 = load i64, ptr %t7762
  %r7764 = call i64 @rt_err(i64 %r7763)
  store i64 %r7764, ptr %t7765
  store i64 102, ptr %t7766
  %r7767 = load i64, ptr %t7766
  %r7768 = call i64 @rt_err(i64 %r7767)
  store i64 %r7768, ptr %t7769
  store i64 97, ptr %t7770
  %r7771 = load i64, ptr %t7770
  %r7772 = call i64 @rt_err(i64 %r7771)
  store i64 %r7772, ptr %t7773
  store i64 105, ptr %t7774
  %r7775 = load i64, ptr %t7774
  %r7776 = call i64 @rt_err(i64 %r7775)
  store i64 %r7776, ptr %t7777
  store i64 108, ptr %t7778
  %r7779 = load i64, ptr %t7778
  %r7780 = call i64 @rt_err(i64 %r7779)
  store i64 %r7780, ptr %t7781
  store i64 101, ptr %t7782
  %r7783 = load i64, ptr %t7782
  %r7784 = call i64 @rt_err(i64 %r7783)
  store i64 %r7784, ptr %t7785
  store i64 100, ptr %t7786
  %r7787 = load i64, ptr %t7786
  %r7788 = call i64 @rt_err(i64 %r7787)
  store i64 %r7788, ptr %t7789
  ret i64 0
}
define i64 @rt_m_task_join() {
entry:
  %t7790 = alloca i64
  %t7793 = alloca i64
  %t7794 = alloca i64
  %t7797 = alloca i64
  %t7798 = alloca i64
  %t7801 = alloca i64
  %t7802 = alloca i64
  %t7805 = alloca i64
  %t7806 = alloca i64
  %t7809 = alloca i64
  %t7810 = alloca i64
  %t7813 = alloca i64
  %t7814 = alloca i64
  %t7817 = alloca i64
  %t7818 = alloca i64
  %t7821 = alloca i64
  %t7822 = alloca i64
  %t7825 = alloca i64
  %t7826 = alloca i64
  %t7829 = alloca i64
  %t7830 = alloca i64
  %t7833 = alloca i64
  store i64 106, ptr %t7790
  %r7791 = load i64, ptr %t7790
  %r7792 = call i64 @rt_err(i64 %r7791)
  store i64 %r7792, ptr %t7793
  store i64 111, ptr %t7794
  %r7795 = load i64, ptr %t7794
  %r7796 = call i64 @rt_err(i64 %r7795)
  store i64 %r7796, ptr %t7797
  store i64 105, ptr %t7798
  %r7799 = load i64, ptr %t7798
  %r7800 = call i64 @rt_err(i64 %r7799)
  store i64 %r7800, ptr %t7801
  store i64 110, ptr %t7802
  %r7803 = load i64, ptr %t7802
  %r7804 = call i64 @rt_err(i64 %r7803)
  store i64 %r7804, ptr %t7805
  store i64 32, ptr %t7806
  %r7807 = load i64, ptr %t7806
  %r7808 = call i64 @rt_err(i64 %r7807)
  store i64 %r7808, ptr %t7809
  store i64 102, ptr %t7810
  %r7811 = load i64, ptr %t7810
  %r7812 = call i64 @rt_err(i64 %r7811)
  store i64 %r7812, ptr %t7813
  store i64 97, ptr %t7814
  %r7815 = load i64, ptr %t7814
  %r7816 = call i64 @rt_err(i64 %r7815)
  store i64 %r7816, ptr %t7817
  store i64 105, ptr %t7818
  %r7819 = load i64, ptr %t7818
  %r7820 = call i64 @rt_err(i64 %r7819)
  store i64 %r7820, ptr %t7821
  store i64 108, ptr %t7822
  %r7823 = load i64, ptr %t7822
  %r7824 = call i64 @rt_err(i64 %r7823)
  store i64 %r7824, ptr %t7825
  store i64 101, ptr %t7826
  %r7827 = load i64, ptr %t7826
  %r7828 = call i64 @rt_err(i64 %r7827)
  store i64 %r7828, ptr %t7829
  store i64 100, ptr %t7830
  %r7831 = load i64, ptr %t7830
  %r7832 = call i64 @rt_err(i64 %r7831)
  store i64 %r7832, ptr %t7833
  ret i64 0
}
define i64 @rt_m_sig_alloc() {
entry:
  %t7834 = alloca i64
  %t7837 = alloca i64
  %t7838 = alloca i64
  %t7841 = alloca i64
  %t7842 = alloca i64
  %t7845 = alloca i64
  %t7846 = alloca i64
  %t7849 = alloca i64
  %t7850 = alloca i64
  %t7853 = alloca i64
  %t7854 = alloca i64
  %t7857 = alloca i64
  %t7858 = alloca i64
  %t7861 = alloca i64
  %t7862 = alloca i64
  %t7865 = alloca i64
  %t7866 = alloca i64
  %t7869 = alloca i64
  %t7870 = alloca i64
  %t7873 = alloca i64
  %t7874 = alloca i64
  %t7877 = alloca i64
  %t7878 = alloca i64
  %t7881 = alloca i64
  %t7882 = alloca i64
  %t7885 = alloca i64
  %t7886 = alloca i64
  %t7889 = alloca i64
  %t7890 = alloca i64
  %t7893 = alloca i64
  %t7894 = alloca i64
  %t7897 = alloca i64
  %t7898 = alloca i64
  %t7901 = alloca i64
  %t7902 = alloca i64
  %t7905 = alloca i64
  %t7906 = alloca i64
  %t7909 = alloca i64
  %t7910 = alloca i64
  %t7913 = alloca i64
  %t7914 = alloca i64
  %t7917 = alloca i64
  %t7918 = alloca i64
  %t7921 = alloca i64
  %t7922 = alloca i64
  %t7925 = alloca i64
  %t7926 = alloca i64
  %t7929 = alloca i64
  store i64 115, ptr %t7834
  %r7835 = load i64, ptr %t7834
  %r7836 = call i64 @rt_err(i64 %r7835)
  store i64 %r7836, ptr %t7837
  store i64 105, ptr %t7838
  %r7839 = load i64, ptr %t7838
  %r7840 = call i64 @rt_err(i64 %r7839)
  store i64 %r7840, ptr %t7841
  store i64 103, ptr %t7842
  %r7843 = load i64, ptr %t7842
  %r7844 = call i64 @rt_err(i64 %r7843)
  store i64 %r7844, ptr %t7845
  store i64 110, ptr %t7846
  %r7847 = load i64, ptr %t7846
  %r7848 = call i64 @rt_err(i64 %r7847)
  store i64 %r7848, ptr %t7849
  store i64 97, ptr %t7850
  %r7851 = load i64, ptr %t7850
  %r7852 = call i64 @rt_err(i64 %r7851)
  store i64 %r7852, ptr %t7853
  store i64 108, ptr %t7854
  %r7855 = load i64, ptr %t7854
  %r7856 = call i64 @rt_err(i64 %r7855)
  store i64 %r7856, ptr %t7857
  store i64 32, ptr %t7858
  %r7859 = load i64, ptr %t7858
  %r7860 = call i64 @rt_err(i64 %r7859)
  store i64 %r7860, ptr %t7861
  store i64 97, ptr %t7862
  %r7863 = load i64, ptr %t7862
  %r7864 = call i64 @rt_err(i64 %r7863)
  store i64 %r7864, ptr %t7865
  store i64 108, ptr %t7866
  %r7867 = load i64, ptr %t7866
  %r7868 = call i64 @rt_err(i64 %r7867)
  store i64 %r7868, ptr %t7869
  store i64 108, ptr %t7870
  %r7871 = load i64, ptr %t7870
  %r7872 = call i64 @rt_err(i64 %r7871)
  store i64 %r7872, ptr %t7873
  store i64 111, ptr %t7874
  %r7875 = load i64, ptr %t7874
  %r7876 = call i64 @rt_err(i64 %r7875)
  store i64 %r7876, ptr %t7877
  store i64 99, ptr %t7878
  %r7879 = load i64, ptr %t7878
  %r7880 = call i64 @rt_err(i64 %r7879)
  store i64 %r7880, ptr %t7881
  store i64 97, ptr %t7882
  %r7883 = load i64, ptr %t7882
  %r7884 = call i64 @rt_err(i64 %r7883)
  store i64 %r7884, ptr %t7885
  store i64 116, ptr %t7886
  %r7887 = load i64, ptr %t7886
  %r7888 = call i64 @rt_err(i64 %r7887)
  store i64 %r7888, ptr %t7889
  store i64 105, ptr %t7890
  %r7891 = load i64, ptr %t7890
  %r7892 = call i64 @rt_err(i64 %r7891)
  store i64 %r7892, ptr %t7893
  store i64 111, ptr %t7894
  %r7895 = load i64, ptr %t7894
  %r7896 = call i64 @rt_err(i64 %r7895)
  store i64 %r7896, ptr %t7897
  store i64 110, ptr %t7898
  %r7899 = load i64, ptr %t7898
  %r7900 = call i64 @rt_err(i64 %r7899)
  store i64 %r7900, ptr %t7901
  store i64 32, ptr %t7902
  %r7903 = load i64, ptr %t7902
  %r7904 = call i64 @rt_err(i64 %r7903)
  store i64 %r7904, ptr %t7905
  store i64 102, ptr %t7906
  %r7907 = load i64, ptr %t7906
  %r7908 = call i64 @rt_err(i64 %r7907)
  store i64 %r7908, ptr %t7909
  store i64 97, ptr %t7910
  %r7911 = load i64, ptr %t7910
  %r7912 = call i64 @rt_err(i64 %r7911)
  store i64 %r7912, ptr %t7913
  store i64 105, ptr %t7914
  %r7915 = load i64, ptr %t7914
  %r7916 = call i64 @rt_err(i64 %r7915)
  store i64 %r7916, ptr %t7917
  store i64 108, ptr %t7918
  %r7919 = load i64, ptr %t7918
  %r7920 = call i64 @rt_err(i64 %r7919)
  store i64 %r7920, ptr %t7921
  store i64 101, ptr %t7922
  %r7923 = load i64, ptr %t7922
  %r7924 = call i64 @rt_err(i64 %r7923)
  store i64 %r7924, ptr %t7925
  store i64 100, ptr %t7926
  %r7927 = load i64, ptr %t7926
  %r7928 = call i64 @rt_err(i64 %r7927)
  store i64 %r7928, ptr %t7929
  ret i64 0
}
define i64 @rt_m_sig_wait() {
entry:
  %t7930 = alloca i64
  %t7933 = alloca i64
  %t7934 = alloca i64
  %t7937 = alloca i64
  %t7938 = alloca i64
  %t7941 = alloca i64
  %t7942 = alloca i64
  %t7945 = alloca i64
  %t7946 = alloca i64
  %t7949 = alloca i64
  %t7950 = alloca i64
  %t7953 = alloca i64
  %t7954 = alloca i64
  %t7957 = alloca i64
  %t7958 = alloca i64
  %t7961 = alloca i64
  %t7962 = alloca i64
  %t7965 = alloca i64
  %t7966 = alloca i64
  %t7969 = alloca i64
  %t7970 = alloca i64
  %t7973 = alloca i64
  %t7974 = alloca i64
  %t7977 = alloca i64
  %t7978 = alloca i64
  %t7981 = alloca i64
  %t7982 = alloca i64
  %t7985 = alloca i64
  %t7986 = alloca i64
  %t7989 = alloca i64
  %t7990 = alloca i64
  %t7993 = alloca i64
  %t7994 = alloca i64
  %t7997 = alloca i64
  %t7998 = alloca i64
  %t8001 = alloca i64
  store i64 115, ptr %t7930
  %r7931 = load i64, ptr %t7930
  %r7932 = call i64 @rt_err(i64 %r7931)
  store i64 %r7932, ptr %t7933
  store i64 105, ptr %t7934
  %r7935 = load i64, ptr %t7934
  %r7936 = call i64 @rt_err(i64 %r7935)
  store i64 %r7936, ptr %t7937
  store i64 103, ptr %t7938
  %r7939 = load i64, ptr %t7938
  %r7940 = call i64 @rt_err(i64 %r7939)
  store i64 %r7940, ptr %t7941
  store i64 110, ptr %t7942
  %r7943 = load i64, ptr %t7942
  %r7944 = call i64 @rt_err(i64 %r7943)
  store i64 %r7944, ptr %t7945
  store i64 97, ptr %t7946
  %r7947 = load i64, ptr %t7946
  %r7948 = call i64 @rt_err(i64 %r7947)
  store i64 %r7948, ptr %t7949
  store i64 108, ptr %t7950
  %r7951 = load i64, ptr %t7950
  %r7952 = call i64 @rt_err(i64 %r7951)
  store i64 %r7952, ptr %t7953
  store i64 32, ptr %t7954
  %r7955 = load i64, ptr %t7954
  %r7956 = call i64 @rt_err(i64 %r7955)
  store i64 %r7956, ptr %t7957
  store i64 119, ptr %t7958
  %r7959 = load i64, ptr %t7958
  %r7960 = call i64 @rt_err(i64 %r7959)
  store i64 %r7960, ptr %t7961
  store i64 97, ptr %t7962
  %r7963 = load i64, ptr %t7962
  %r7964 = call i64 @rt_err(i64 %r7963)
  store i64 %r7964, ptr %t7965
  store i64 105, ptr %t7966
  %r7967 = load i64, ptr %t7966
  %r7968 = call i64 @rt_err(i64 %r7967)
  store i64 %r7968, ptr %t7969
  store i64 116, ptr %t7970
  %r7971 = load i64, ptr %t7970
  %r7972 = call i64 @rt_err(i64 %r7971)
  store i64 %r7972, ptr %t7973
  store i64 32, ptr %t7974
  %r7975 = load i64, ptr %t7974
  %r7976 = call i64 @rt_err(i64 %r7975)
  store i64 %r7976, ptr %t7977
  store i64 102, ptr %t7978
  %r7979 = load i64, ptr %t7978
  %r7980 = call i64 @rt_err(i64 %r7979)
  store i64 %r7980, ptr %t7981
  store i64 97, ptr %t7982
  %r7983 = load i64, ptr %t7982
  %r7984 = call i64 @rt_err(i64 %r7983)
  store i64 %r7984, ptr %t7985
  store i64 105, ptr %t7986
  %r7987 = load i64, ptr %t7986
  %r7988 = call i64 @rt_err(i64 %r7987)
  store i64 %r7988, ptr %t7989
  store i64 108, ptr %t7990
  %r7991 = load i64, ptr %t7990
  %r7992 = call i64 @rt_err(i64 %r7991)
  store i64 %r7992, ptr %t7993
  store i64 101, ptr %t7994
  %r7995 = load i64, ptr %t7994
  %r7996 = call i64 @rt_err(i64 %r7995)
  store i64 %r7996, ptr %t7997
  store i64 100, ptr %t7998
  %r7999 = load i64, ptr %t7998
  %r8000 = call i64 @rt_err(i64 %r7999)
  store i64 %r8000, ptr %t8001
  ret i64 0
}
define i64 @rt_m_task_leak() {
entry:
  %t8002 = alloca i64
  %t8005 = alloca i64
  %t8006 = alloca i64
  %t8009 = alloca i64
  %t8010 = alloca i64
  %t8013 = alloca i64
  %t8014 = alloca i64
  %t8017 = alloca i64
  %t8018 = alloca i64
  %t8021 = alloca i64
  %t8022 = alloca i64
  %t8025 = alloca i64
  %t8026 = alloca i64
  %t8029 = alloca i64
  %t8030 = alloca i64
  %t8033 = alloca i64
  %t8034 = alloca i64
  %t8037 = alloca i64
  %t8038 = alloca i64
  %t8041 = alloca i64
  %t8042 = alloca i64
  %t8045 = alloca i64
  %t8046 = alloca i64
  %t8049 = alloca i64
  %t8050 = alloca i64
  %t8053 = alloca i64
  %t8054 = alloca i64
  %t8057 = alloca i64
  %t8058 = alloca i64
  %t8061 = alloca i64
  %t8062 = alloca i64
  %t8065 = alloca i64
  %t8066 = alloca i64
  %t8069 = alloca i64
  %t8070 = alloca i64
  %t8073 = alloca i64
  %t8074 = alloca i64
  %t8077 = alloca i64
  %t8078 = alloca i64
  %t8081 = alloca i64
  %t8082 = alloca i64
  %t8085 = alloca i64
  %t8086 = alloca i64
  %t8089 = alloca i64
  %t8090 = alloca i64
  %t8093 = alloca i64
  %t8094 = alloca i64
  %t8097 = alloca i64
  %t8098 = alloca i64
  %t8101 = alloca i64
  %t8102 = alloca i64
  %t8105 = alloca i64
  %t8106 = alloca i64
  %t8109 = alloca i64
  %t8110 = alloca i64
  %t8113 = alloca i64
  %t8114 = alloca i64
  %t8117 = alloca i64
  %t8118 = alloca i64
  %t8121 = alloca i64
  %t8122 = alloca i64
  %t8125 = alloca i64
  store i64 116, ptr %t8002
  %r8003 = load i64, ptr %t8002
  %r8004 = call i64 @rt_err(i64 %r8003)
  store i64 %r8004, ptr %t8005
  store i64 114, ptr %t8006
  %r8007 = load i64, ptr %t8006
  %r8008 = call i64 @rt_err(i64 %r8007)
  store i64 %r8008, ptr %t8009
  store i64 97, ptr %t8010
  %r8011 = load i64, ptr %t8010
  %r8012 = call i64 @rt_err(i64 %r8011)
  store i64 %r8012, ptr %t8013
  store i64 105, ptr %t8014
  %r8015 = load i64, ptr %t8014
  %r8016 = call i64 @rt_err(i64 %r8015)
  store i64 %r8016, ptr %t8017
  store i64 110, ptr %t8018
  %r8019 = load i64, ptr %t8018
  %r8020 = call i64 @rt_err(i64 %r8019)
  store i64 %r8020, ptr %t8021
  store i64 45, ptr %t8022
  %r8023 = load i64, ptr %t8022
  %r8024 = call i64 @rt_err(i64 %r8023)
  store i64 %r8024, ptr %t8025
  store i64 115, ptr %t8026
  %r8027 = load i64, ptr %t8026
  %r8028 = call i64 @rt_err(i64 %r8027)
  store i64 %r8028, ptr %t8029
  store i64 116, ptr %t8030
  %r8031 = load i64, ptr %t8030
  %r8032 = call i64 @rt_err(i64 %r8031)
  store i64 %r8032, ptr %t8033
  store i64 97, ptr %t8034
  %r8035 = load i64, ptr %t8034
  %r8036 = call i64 @rt_err(i64 %r8035)
  store i64 %r8036, ptr %t8037
  store i64 116, ptr %t8038
  %r8039 = load i64, ptr %t8038
  %r8040 = call i64 @rt_err(i64 %r8039)
  store i64 %r8040, ptr %t8041
  store i64 115, ptr %t8042
  %r8043 = load i64, ptr %t8042
  %r8044 = call i64 @rt_err(i64 %r8043)
  store i64 %r8044, ptr %t8045
  store i64 58, ptr %t8046
  %r8047 = load i64, ptr %t8046
  %r8048 = call i64 @rt_err(i64 %r8047)
  store i64 %r8048, ptr %t8049
  store i64 32, ptr %t8050
  %r8051 = load i64, ptr %t8050
  %r8052 = call i64 @rt_err(i64 %r8051)
  store i64 %r8052, ptr %t8053
  store i64 116, ptr %t8054
  %r8055 = load i64, ptr %t8054
  %r8056 = call i64 @rt_err(i64 %r8055)
  store i64 %r8056, ptr %t8057
  store i64 97, ptr %t8058
  %r8059 = load i64, ptr %t8058
  %r8060 = call i64 @rt_err(i64 %r8059)
  store i64 %r8060, ptr %t8061
  store i64 115, ptr %t8062
  %r8063 = load i64, ptr %t8062
  %r8064 = call i64 @rt_err(i64 %r8063)
  store i64 %r8064, ptr %t8065
  store i64 107, ptr %t8066
  %r8067 = load i64, ptr %t8066
  %r8068 = call i64 @rt_err(i64 %r8067)
  store i64 %r8068, ptr %t8069
  store i64 32, ptr %t8070
  %r8071 = load i64, ptr %t8070
  %r8072 = call i64 @rt_err(i64 %r8071)
  store i64 %r8072, ptr %t8073
  store i64 108, ptr %t8074
  %r8075 = load i64, ptr %t8074
  %r8076 = call i64 @rt_err(i64 %r8075)
  store i64 %r8076, ptr %t8077
  store i64 101, ptr %t8078
  %r8079 = load i64, ptr %t8078
  %r8080 = call i64 @rt_err(i64 %r8079)
  store i64 %r8080, ptr %t8081
  store i64 97, ptr %t8082
  %r8083 = load i64, ptr %t8082
  %r8084 = call i64 @rt_err(i64 %r8083)
  store i64 %r8084, ptr %t8085
  store i64 107, ptr %t8086
  %r8087 = load i64, ptr %t8086
  %r8088 = call i64 @rt_err(i64 %r8087)
  store i64 %r8088, ptr %t8089
  store i64 32, ptr %t8090
  %r8091 = load i64, ptr %t8090
  %r8092 = call i64 @rt_err(i64 %r8091)
  store i64 %r8092, ptr %t8093
  store i64 115, ptr %t8094
  %r8095 = load i64, ptr %t8094
  %r8096 = call i64 @rt_err(i64 %r8095)
  store i64 %r8096, ptr %t8097
  store i64 116, ptr %t8098
  %r8099 = load i64, ptr %t8098
  %r8100 = call i64 @rt_err(i64 %r8099)
  store i64 %r8100, ptr %t8101
  store i64 114, ptr %t8102
  %r8103 = load i64, ptr %t8102
  %r8104 = call i64 @rt_err(i64 %r8103)
  store i64 %r8104, ptr %t8105
  store i64 105, ptr %t8106
  %r8107 = load i64, ptr %t8106
  %r8108 = call i64 @rt_err(i64 %r8107)
  store i64 %r8108, ptr %t8109
  store i64 110, ptr %t8110
  %r8111 = load i64, ptr %t8110
  %r8112 = call i64 @rt_err(i64 %r8111)
  store i64 %r8112, ptr %t8113
  store i64 103, ptr %t8114
  %r8115 = load i64, ptr %t8114
  %r8116 = call i64 @rt_err(i64 %r8115)
  store i64 %r8116, ptr %t8117
  store i64 115, ptr %t8118
  %r8119 = load i64, ptr %t8118
  %r8120 = call i64 @rt_err(i64 %r8119)
  store i64 %r8120, ptr %t8121
  store i64 61, ptr %t8122
  %r8123 = load i64, ptr %t8122
  %r8124 = call i64 @rt_err(i64 %r8123)
  store i64 %r8124, ptr %t8125
  ret i64 0
}
define i64 @rt_task_fail() {
entry:
  %t8127 = alloca i64
  %r8126 = call i64 @rt_die()
  store i64 %r8126, ptr %t8127
  %r8128 = load i64, ptr %t8127
  ret i64 %r8128
}
define i64 @rt_shared(i64 %a181) {
entry:
  %t8129 = alloca i64
  %t8131 = alloca i64
  %t8133 = alloca i64
  %t8135 = alloca i64
  %t8138 = alloca i64
  %t8141 = alloca i64
  %t8144 = alloca i64
  store i64 %a181, ptr %t8129
  %r8130 = call i64 @tr_shared()
  store i64 %r8130, ptr %t8131
  %r8132 = load i64, ptr %t8131
  store i64 %r8132, ptr %t8133
  %r8134 = load i64, ptr %t8133
  store i64 %r8134, ptr %t8135
  %r8136 = load i64, ptr %t8135
  %r8137 = load i64, ptr %t8129
  store i64 %r8137, ptr %t8138
  %r8139 = load i64, ptr %t8138
  %r8140 = call i64 @rt_at(i64 %r8136,i64 %r8139)
  store i64 %r8140, ptr %t8141
  %r8142 = load i64, ptr %t8141
  %r8143 = call i64 @rt_peek(i64 %r8142)
  store i64 %r8143, ptr %t8144
  %r8145 = load i64, ptr %t8144
  ret i64 %r8145
}
define i64 @rt_set_shared(i64 %a182,i64 %a183) {
entry:
  %t8146 = alloca i64
  %t8147 = alloca i64
  %t8149 = alloca i64
  %t8151 = alloca i64
  %t8153 = alloca i64
  %t8156 = alloca i64
  %t8159 = alloca i64
  %t8162 = alloca i64
  %t8165 = alloca i64
  store i64 %a182, ptr %t8146
  store i64 %a183, ptr %t8147
  %r8148 = call i64 @tr_shared()
  store i64 %r8148, ptr %t8149
  %r8150 = load i64, ptr %t8149
  store i64 %r8150, ptr %t8151
  %r8152 = load i64, ptr %t8151
  store i64 %r8152, ptr %t8153
  %r8154 = load i64, ptr %t8153
  %r8155 = load i64, ptr %t8146
  store i64 %r8155, ptr %t8156
  %r8157 = load i64, ptr %t8156
  %r8158 = call i64 @rt_at(i64 %r8154,i64 %r8157)
  store i64 %r8158, ptr %t8159
  %r8160 = load i64, ptr %t8159
  %r8161 = load i64, ptr %t8147
  store i64 %r8161, ptr %t8162
  %r8163 = load i64, ptr %t8162
  %r8164 = call i64 @rt_poke(i64 %r8160,i64 %r8163)
  store i64 %r8164, ptr %t8165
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
  %t8166 = alloca i64
  %t8169 = alloca i64
  %t8170 = alloca i64
  %t8175 = alloca i64
  %t8182 = alloca i64
  %t8184 = alloca i64
  %t8187 = alloca i64
  %t8178 = alloca i64
  store i64 2, ptr %t8166
  %r8167 = load i64, ptr %t8166
  %r8168 = call i64 @rt_shared(i64 %r8167)
  store i64 %r8168, ptr %t8169
  store i64 0, ptr %t8170
  %r8171 = load i64, ptr %t8169
  %r8172 = load i64, ptr %t8170
  %r8173 = icmp eq i64 %r8171, %r8172
  %r8174 = zext i1 %r8173 to i64
  store i64 %r8174, ptr %t8175
  %r8176 = load i64, ptr %t8175
  %r8177 = icmp ne i64 %r8176, 0
  store i64 zeroinitializer, ptr %t8178
  br i1 %r8177, label %L8179, label %L8181
L8179:
  call void @tr_sync_init()
  store i64 2, ptr %t8182
  %r8183 = load i64, ptr %t8182
  store i64 1, ptr %t8184
  %r8185 = load i64, ptr %t8184
  %r8186 = call i64 @rt_set_shared(i64 %r8183,i64 %r8185)
  store i64 %r8186, ptr %t8187
  store i64 0, ptr %t8178
  br label %L8181
L8181:
  %r8188 = load i64, ptr %t8178
  ret i64 %r8188
}
define i64 @rt_task_spawn(i64 %a184,i64 %a185,i64 %a186) {
entry:
  %t8189 = alloca i64
  %t8190 = alloca i64
  %t8191 = alloca i64
  %t8193 = alloca i64
  %t8194 = alloca i64
  %t8199 = alloca i64
  %t8201 = alloca i64
  %t8207 = alloca i64
  %t8208 = alloca i64
  %t8213 = alloca i64
  %t8216 = alloca i64
  %t8222 = alloca i64
  %t8223 = alloca i64
  %t8228 = alloca i64
  %t8230 = alloca i64
  %t8236 = alloca i64
  %t8237 = alloca i64
  %t8242 = alloca i64
  %t8252 = alloca i64
  %t8254 = alloca i64
  %t8256 = alloca i64
  %t8247 = alloca i64
  %t8260 = alloca i64
  %t8261 = alloca i64
  %t8265 = alloca i64
  %t8267 = alloca i64
  %t8269 = alloca i64
  %t8270 = alloca i64
  %t8275 = alloca i64
  %t8283 = alloca i64
  %t8285 = alloca i64
  %t8287 = alloca i64
  %t8278 = alloca i64
  %t8291 = alloca i64
  %t8293 = alloca i64
  %t8296 = alloca i64
  %t8298 = alloca i64
  %t8299 = alloca i64
  %t8303 = alloca i64
  %t8305 = alloca i64
  %t8308 = alloca i64
  %t8310 = alloca i64
  %t8311 = alloca i64
  %t8315 = alloca i64
  %t8317 = alloca i64
  %t8320 = alloca i64
  %t8322 = alloca i64
  %t8323 = alloca i64
  %t8327 = alloca i64
  %t8329 = alloca i64
  %t8332 = alloca i64
  %t8334 = alloca i64
  %t8335 = alloca i64
  %t8339 = alloca i64
  %t8342 = alloca i64
  %t8345 = alloca i64
  %t8347 = alloca i64
  %t8348 = alloca i64
  %t8353 = alloca i64
  %t8361 = alloca i64
  %t8362 = alloca i64
  %t8366 = alloca i64
  %t8370 = alloca i64
  %t8372 = alloca i64
  %t8374 = alloca i64
  %t8375 = alloca i64
  %t8380 = alloca i64
  %t8388 = alloca i64
  %t8390 = alloca i64
  %t8392 = alloca i64
  %t8383 = alloca i64
  %t8396 = alloca i64
  %t8399 = alloca i64
  %t8402 = alloca i64
  %t8403 = alloca i64
  %t8407 = alloca i64
  %t8413 = alloca i64
  %t8415 = alloca i64
  %t8416 = alloca i64
  %t8420 = alloca i64
  %t8423 = alloca i64
  %t8426 = alloca i64
  %t8356 = alloca i64
  %t8428 = alloca i64
  %t8431 = alloca i64
  %t8436 = alloca i64
  %t8438 = alloca i64
  %t8440 = alloca i64
  %t8441 = alloca i64
  %t8446 = alloca i64
  %t8454 = alloca i64
  %t8456 = alloca i64
  %t8458 = alloca i64
  %t8449 = alloca i64
  %t8462 = alloca i64
  %t8465 = alloca i64
  %t8468 = alloca i64
  %t8470 = alloca i64
  store i64 %a184, ptr %t8189
  store i64 %a185, ptr %t8190
  store i64 %a186, ptr %t8191
  %r8192 = load i64, ptr %t8191
  store i64 %r8192, ptr %t8193
  store i64 0, ptr %t8194
  %r8195 = load i64, ptr %t8193
  %r8196 = load i64, ptr %t8194
  %r8197 = icmp slt i64 %r8195, %r8196
  %r8198 = zext i1 %r8197 to i64
  store i64 %r8198, ptr %t8199
  %r8200 = load i64, ptr %t8199
  store i64 %r8200, ptr %t8201
  %r8202 = load i64, ptr %t8201
  %r8203 = icmp ne i64 %r8202, 0
  br i1 %r8203, label %L8205, label %L8204
L8204:
  %r8206 = load i64, ptr %t8191
  store i64 %r8206, ptr %t8207
  store i64 64, ptr %t8208
  %r8209 = load i64, ptr %t8207
  %r8210 = load i64, ptr %t8208
  %r8211 = icmp sgt i64 %r8209, %r8210
  %r8212 = zext i1 %r8211 to i64
  store i64 %r8212, ptr %t8213
  %r8214 = load i64, ptr %t8213
  store i64 %r8214, ptr %t8201
  br label %L8205
L8205:
  %r8215 = load i64, ptr %t8201
  store i64 %r8215, ptr %t8216
  %r8217 = load i64, ptr %t8216
  %r8218 = icmp ne i64 %r8217, 0
  br i1 %r8218, label %L8220, label %L8219
L8219:
  %r8221 = load i64, ptr %t8191
  store i64 %r8221, ptr %t8222
  store i64 0, ptr %t8223
  %r8224 = load i64, ptr %t8222
  %r8225 = load i64, ptr %t8223
  %r8226 = icmp sgt i64 %r8224, %r8225
  %r8227 = zext i1 %r8226 to i64
  store i64 %r8227, ptr %t8228
  %r8229 = load i64, ptr %t8228
  store i64 %r8229, ptr %t8230
  %r8231 = load i64, ptr %t8230
  %r8232 = icmp ne i64 %r8231, 0
  br i1 %r8232, label %L8233, label %L8234
L8233:
  %r8235 = load i64, ptr %t8190
  store i64 %r8235, ptr %t8236
  store i64 0, ptr %t8237
  %r8238 = load i64, ptr %t8236
  %r8239 = load i64, ptr %t8237
  %r8240 = icmp eq i64 %r8238, %r8239
  %r8241 = zext i1 %r8240 to i64
  store i64 %r8241, ptr %t8242
  %r8243 = load i64, ptr %t8242
  store i64 %r8243, ptr %t8230
  br label %L8234
L8234:
  %r8244 = load i64, ptr %t8230
  store i64 %r8244, ptr %t8216
  br label %L8220
L8220:
  %r8245 = load i64, ptr %t8216
  %r8246 = icmp ne i64 %r8245, 0
  store i64 zeroinitializer, ptr %t8247
  br i1 %r8246, label %L8248, label %L8250
L8248:
  %r8251 = call i64 @rt_m_prefix()
  store i64 %r8251, ptr %t8252
  %r8253 = call i64 @rt_m_task_args()
  store i64 %r8253, ptr %t8254
  %r8255 = call i64 @rt_task_fail()
  store i64 %r8255, ptr %t8256
  %r8257 = load i64, ptr %t8256
  ret i64 %r8257
L8258:
  store i64 0, ptr %t8247
  br label %L8250
L8250:
  %r8259 = call i64 @rt_task_ready()
  store i64 %r8259, ptr %t8260
  store i64 40, ptr %t8261
  %r8262 = load i64, ptr %t8261
  %r8263 = load i64, ptr %t8261
  %r8264 = call i64 @malloc(i64 %r8263)
  store i64 %r8264, ptr %t8265
  %r8266 = load i64, ptr %t8265
  store i64 %r8266, ptr %t8267
  %r8268 = load i64, ptr %t8267
  store i64 %r8268, ptr %t8269
  store i64 0, ptr %t8270
  %r8271 = load i64, ptr %t8269
  %r8272 = load i64, ptr %t8270
  %r8273 = icmp eq i64 %r8271, %r8272
  %r8274 = zext i1 %r8273 to i64
  store i64 %r8274, ptr %t8275
  %r8276 = load i64, ptr %t8275
  %r8277 = icmp ne i64 %r8276, 0
  store i64 zeroinitializer, ptr %t8278
  br i1 %r8277, label %L8279, label %L8281
L8279:
  %r8282 = call i64 @rt_m_prefix()
  store i64 %r8282, ptr %t8283
  %r8284 = call i64 @rt_m_task_alloc()
  store i64 %r8284, ptr %t8285
  %r8286 = call i64 @rt_task_fail()
  store i64 %r8286, ptr %t8287
  %r8288 = load i64, ptr %t8287
  ret i64 %r8288
L8289:
  store i64 0, ptr %t8278
  br label %L8281
L8281:
  %r8290 = load i64, ptr %t8267
  store i64 %r8290, ptr %t8291
  %r8292 = load i64, ptr %t8291
  store i64 0, ptr %t8293
  %r8294 = load i64, ptr %t8293
  %r8295 = call i64 @rt_poke(i64 %r8292,i64 %r8294)
  store i64 %r8295, ptr %t8296
  %r8297 = load i64, ptr %t8267
  store i64 %r8297, ptr %t8298
  store i64 8, ptr %t8299
  %r8300 = load i64, ptr %t8298
  %r8301 = load i64, ptr %t8299
  %r8302 = call i64 @rt_wadd(i64 %r8300, i64 %r8301, i64 7)
  store i64 %r8302, ptr %t8303
  %r8304 = load i64, ptr %t8303
  store i64 0, ptr %t8305
  %r8306 = load i64, ptr %t8305
  %r8307 = call i64 @rt_poke(i64 %r8304,i64 %r8306)
  store i64 %r8307, ptr %t8308
  %r8309 = load i64, ptr %t8267
  store i64 %r8309, ptr %t8310
  store i64 16, ptr %t8311
  %r8312 = load i64, ptr %t8310
  %r8313 = load i64, ptr %t8311
  %r8314 = call i64 @rt_wadd(i64 %r8312, i64 %r8313, i64 7)
  store i64 %r8314, ptr %t8315
  %r8316 = load i64, ptr %t8315
  store i64 0, ptr %t8317
  %r8318 = load i64, ptr %t8317
  %r8319 = call i64 @rt_poke(i64 %r8316,i64 %r8318)
  store i64 %r8319, ptr %t8320
  %r8321 = load i64, ptr %t8267
  store i64 %r8321, ptr %t8322
  store i64 24, ptr %t8323
  %r8324 = load i64, ptr %t8322
  %r8325 = load i64, ptr %t8323
  %r8326 = call i64 @rt_wadd(i64 %r8324, i64 %r8325, i64 7)
  store i64 %r8326, ptr %t8327
  %r8328 = load i64, ptr %t8327
  store i64 0, ptr %t8329
  %r8330 = load i64, ptr %t8329
  %r8331 = call i64 @rt_poke(i64 %r8328,i64 %r8330)
  store i64 %r8331, ptr %t8332
  %r8333 = load i64, ptr %t8267
  store i64 %r8333, ptr %t8334
  store i64 32, ptr %t8335
  %r8336 = load i64, ptr %t8334
  %r8337 = load i64, ptr %t8335
  %r8338 = call i64 @rt_wadd(i64 %r8336, i64 %r8337, i64 7)
  store i64 %r8338, ptr %t8339
  %r8340 = load i64, ptr %t8339
  %r8341 = load i64, ptr %t8191
  store i64 %r8341, ptr %t8342
  %r8343 = load i64, ptr %t8342
  %r8344 = call i64 @rt_poke(i64 %r8340,i64 %r8343)
  store i64 %r8344, ptr %t8345
  %r8346 = load i64, ptr %t8191
  store i64 %r8346, ptr %t8347
  store i64 0, ptr %t8348
  %r8349 = load i64, ptr %t8347
  %r8350 = load i64, ptr %t8348
  %r8351 = icmp sgt i64 %r8349, %r8350
  %r8352 = zext i1 %r8351 to i64
  store i64 %r8352, ptr %t8353
  %r8354 = load i64, ptr %t8353
  %r8355 = icmp ne i64 %r8354, 0
  store i64 zeroinitializer, ptr %t8356
  br i1 %r8355, label %L8357, label %L8359
L8357:
  %r8360 = load i64, ptr %t8191
  store i64 %r8360, ptr %t8361
  store i64 8, ptr %t8362
  %r8363 = load i64, ptr %t8361
  %r8364 = load i64, ptr %t8362
  %r8365 = call i64 @rt_wmul(i64 %r8363, i64 %r8364, i64 7)
  store i64 %r8365, ptr %t8366
  %r8367 = load i64, ptr %t8366
  %r8368 = load i64, ptr %t8366
  %r8369 = call i64 @malloc(i64 %r8368)
  store i64 %r8369, ptr %t8370
  %r8371 = load i64, ptr %t8370
  store i64 %r8371, ptr %t8372
  %r8373 = load i64, ptr %t8372
  store i64 %r8373, ptr %t8374
  store i64 0, ptr %t8375
  %r8376 = load i64, ptr %t8374
  %r8377 = load i64, ptr %t8375
  %r8378 = icmp eq i64 %r8376, %r8377
  %r8379 = zext i1 %r8378 to i64
  store i64 %r8379, ptr %t8380
  %r8381 = load i64, ptr %t8380
  %r8382 = icmp ne i64 %r8381, 0
  store i64 zeroinitializer, ptr %t8383
  br i1 %r8382, label %L8384, label %L8386
L8384:
  %r8387 = call i64 @rt_m_prefix()
  store i64 %r8387, ptr %t8388
  %r8389 = call i64 @rt_m_task_input()
  store i64 %r8389, ptr %t8390
  %r8391 = call i64 @rt_task_fail()
  store i64 %r8391, ptr %t8392
  %r8393 = load i64, ptr %t8392
  ret i64 %r8393
L8394:
  store i64 0, ptr %t8383
  br label %L8386
L8386:
  %r8395 = load i64, ptr %t8372
  store i64 %r8395, ptr %t8396
  %r8397 = load i64, ptr %t8396
  %r8398 = load i64, ptr %t8190
  store i64 %r8398, ptr %t8399
  %r8400 = load i64, ptr %t8399
  %r8401 = load i64, ptr %t8191
  store i64 %r8401, ptr %t8402
  store i64 8, ptr %t8403
  %r8404 = load i64, ptr %t8402
  %r8405 = load i64, ptr %t8403
  %r8406 = call i64 @rt_wmul(i64 %r8404, i64 %r8405, i64 7)
  store i64 %r8406, ptr %t8407
  %r8408 = load i64, ptr %t8407
  %r8409 = load i64, ptr %t8396
  %r8410 = load i64, ptr %t8399
  %r8411 = load i64, ptr %t8407
  %r8412 = call i64 @memcpy(i64 %r8409, i64 %r8410, i64 %r8411)
  store i64 %r8412, ptr %t8413
  %r8414 = load i64, ptr %t8267
  store i64 %r8414, ptr %t8415
  store i64 8, ptr %t8416
  %r8417 = load i64, ptr %t8415
  %r8418 = load i64, ptr %t8416
  %r8419 = call i64 @rt_wadd(i64 %r8417, i64 %r8418, i64 7)
  store i64 %r8419, ptr %t8420
  %r8421 = load i64, ptr %t8420
  %r8422 = load i64, ptr %t8372
  store i64 %r8422, ptr %t8423
  %r8424 = load i64, ptr %t8423
  %r8425 = call i64 @rt_poke(i64 %r8421,i64 %r8424)
  store i64 %r8425, ptr %t8426
  store i64 0, ptr %t8356
  br label %L8359
L8359:
  %r8427 = load i64, ptr %t8189
  store i64 %r8427, ptr %t8428
  %r8429 = load i64, ptr %t8428
  %r8430 = load i64, ptr %t8267
  store i64 %r8430, ptr %t8431
  %r8432 = load i64, ptr %t8431
  %r8433 = load i64, ptr %t8428
  %r8434 = load i64, ptr %t8431
  %r8435 = call i64 @tr_thread_start(i64 %r8433, i64 %r8434)
  store i64 %r8435, ptr %t8436
  %r8437 = load i64, ptr %t8436
  store i64 %r8437, ptr %t8438
  %r8439 = load i64, ptr %t8438
  store i64 %r8439, ptr %t8440
  store i64 0, ptr %t8441
  %r8442 = load i64, ptr %t8440
  %r8443 = load i64, ptr %t8441
  %r8444 = icmp eq i64 %r8442, %r8443
  %r8445 = zext i1 %r8444 to i64
  store i64 %r8445, ptr %t8446
  %r8447 = load i64, ptr %t8446
  %r8448 = icmp ne i64 %r8447, 0
  store i64 zeroinitializer, ptr %t8449
  br i1 %r8448, label %L8450, label %L8452
L8450:
  %r8453 = call i64 @rt_m_prefix()
  store i64 %r8453, ptr %t8454
  %r8455 = call i64 @rt_m_task_start()
  store i64 %r8455, ptr %t8456
  %r8457 = call i64 @rt_task_fail()
  store i64 %r8457, ptr %t8458
  %r8459 = load i64, ptr %t8458
  ret i64 %r8459
L8460:
  store i64 0, ptr %t8449
  br label %L8452
L8452:
  %r8461 = load i64, ptr %t8267
  store i64 %r8461, ptr %t8462
  %r8463 = load i64, ptr %t8462
  %r8464 = load i64, ptr %t8438
  store i64 %r8464, ptr %t8465
  %r8466 = load i64, ptr %t8465
  %r8467 = call i64 @rt_poke(i64 %r8463,i64 %r8466)
  store i64 %r8467, ptr %t8468
  %r8469 = load i64, ptr %t8267
  store i64 %r8469, ptr %t8470
  %r8471 = load i64, ptr %t8470
  ret i64 %r8471
}
define i64 @rt_task_join(i64 %a187) {
entry:
  %t8472 = alloca i64
  %t8474 = alloca i64
  %t8477 = alloca i64
  %t8481 = alloca i64
  %t8483 = alloca i64
  %t8485 = alloca i64
  %t8486 = alloca i64
  %t8491 = alloca i64
  %t8499 = alloca i64
  %t8501 = alloca i64
  %t8503 = alloca i64
  %t8494 = alloca i64
  %t8507 = alloca i64
  %t8508 = alloca i64
  %t8512 = alloca i64
  %t8515 = alloca i64
  %t8517 = alloca i64
  %t8519 = alloca i64
  %t8520 = alloca i64
  %t8524 = alloca i64
  %t8527 = alloca i64
  %t8528 = alloca i64
  %t8533 = alloca i64
  %t8541 = alloca i64
  %t8542 = alloca i64
  %t8546 = alloca i64
  %t8549 = alloca i64
  %t8536 = alloca i64
  %t8553 = alloca i64
  %t8557 = alloca i64
  store i64 %a187, ptr %t8472
  %r8473 = load i64, ptr %t8472
  store i64 %r8473, ptr %t8474
  %r8475 = load i64, ptr %t8474
  %r8476 = call i64 @rt_peek(i64 %r8475)
  store i64 %r8476, ptr %t8477
  %r8478 = load i64, ptr %t8477
  %r8479 = load i64, ptr %t8477
  %r8480 = call i64 @tr_thread_join(i64 %r8479)
  store i64 %r8480, ptr %t8481
  %r8482 = load i64, ptr %t8481
  store i64 %r8482, ptr %t8483
  %r8484 = load i64, ptr %t8483
  store i64 %r8484, ptr %t8485
  store i64 0, ptr %t8486
  %r8487 = load i64, ptr %t8485
  %r8488 = load i64, ptr %t8486
  %r8489 = icmp eq i64 %r8487, %r8488
  %r8490 = zext i1 %r8489 to i64
  store i64 %r8490, ptr %t8491
  %r8492 = load i64, ptr %t8491
  %r8493 = icmp ne i64 %r8492, 0
  store i64 zeroinitializer, ptr %t8494
  br i1 %r8493, label %L8495, label %L8497
L8495:
  %r8498 = call i64 @rt_m_prefix()
  store i64 %r8498, ptr %t8499
  %r8500 = call i64 @rt_m_task_join()
  store i64 %r8500, ptr %t8501
  %r8502 = call i64 @rt_task_fail()
  store i64 %r8502, ptr %t8503
  %r8504 = load i64, ptr %t8503
  ret i64 %r8504
L8505:
  store i64 0, ptr %t8494
  br label %L8497
L8497:
  %r8506 = load i64, ptr %t8472
  store i64 %r8506, ptr %t8507
  store i64 16, ptr %t8508
  %r8509 = load i64, ptr %t8507
  %r8510 = load i64, ptr %t8508
  %r8511 = call i64 @rt_wadd(i64 %r8509, i64 %r8510, i64 7)
  store i64 %r8511, ptr %t8512
  %r8513 = load i64, ptr %t8512
  %r8514 = call i64 @rt_peek(i64 %r8513)
  store i64 %r8514, ptr %t8515
  %r8516 = load i64, ptr %t8515
  store i64 %r8516, ptr %t8517
  %r8518 = load i64, ptr %t8472
  store i64 %r8518, ptr %t8519
  store i64 8, ptr %t8520
  %r8521 = load i64, ptr %t8519
  %r8522 = load i64, ptr %t8520
  %r8523 = call i64 @rt_wadd(i64 %r8521, i64 %r8522, i64 7)
  store i64 %r8523, ptr %t8524
  %r8525 = load i64, ptr %t8524
  %r8526 = call i64 @rt_peek(i64 %r8525)
  store i64 %r8526, ptr %t8527
  store i64 0, ptr %t8528
  %r8529 = load i64, ptr %t8527
  %r8530 = load i64, ptr %t8528
  %r8531 = icmp ne i64 %r8529, %r8530
  %r8532 = zext i1 %r8531 to i64
  store i64 %r8532, ptr %t8533
  %r8534 = load i64, ptr %t8533
  %r8535 = icmp ne i64 %r8534, 0
  store i64 zeroinitializer, ptr %t8536
  br i1 %r8535, label %L8537, label %L8539
L8537:
  %r8540 = load i64, ptr %t8472
  store i64 %r8540, ptr %t8541
  store i64 8, ptr %t8542
  %r8543 = load i64, ptr %t8541
  %r8544 = load i64, ptr %t8542
  %r8545 = call i64 @rt_wadd(i64 %r8543, i64 %r8544, i64 7)
  store i64 %r8545, ptr %t8546
  %r8547 = load i64, ptr %t8546
  %r8548 = call i64 @rt_peek(i64 %r8547)
  store i64 %r8548, ptr %t8549
  %r8550 = load i64, ptr %t8549
  %r8551 = load i64, ptr %t8549
  call void @free(i64 %r8551)
  store i64 0, ptr %t8536
  br label %L8539
L8539:
  %r8552 = load i64, ptr %t8472
  store i64 %r8552, ptr %t8553
  %r8554 = load i64, ptr %t8553
  %r8555 = load i64, ptr %t8553
  call void @free(i64 %r8555)
  %r8556 = load i64, ptr %t8517
  store i64 %r8556, ptr %t8557
  %r8558 = load i64, ptr %t8557
  ret i64 %r8558
}
define i64 @rt_task_cancel(i64 %a188) {
entry:
  %t8559 = alloca i64
  %t8561 = alloca i64
  %t8563 = alloca i64
  %t8564 = alloca i64
  %t8568 = alloca i64
  %t8570 = alloca i64
  %t8573 = alloca i64
  %t8575 = alloca i64
  %t8577 = alloca i64
  %t8580 = alloca i64
  %t8581 = alloca i64
  store i64 %a188, ptr %t8559
  %r8560 = call i64 @rt_lock()
  store i64 %r8560, ptr %t8561
  %r8562 = load i64, ptr %t8559
  store i64 %r8562, ptr %t8563
  store i64 24, ptr %t8564
  %r8565 = load i64, ptr %t8563
  %r8566 = load i64, ptr %t8564
  %r8567 = call i64 @rt_wadd(i64 %r8565, i64 %r8566, i64 7)
  store i64 %r8567, ptr %t8568
  %r8569 = load i64, ptr %t8568
  store i64 1, ptr %t8570
  %r8571 = load i64, ptr %t8570
  %r8572 = call i64 @rt_poke(i64 %r8569,i64 %r8571)
  store i64 %r8572, ptr %t8573
  %r8574 = call i64 @rt_unlock()
  store i64 %r8574, ptr %t8575
  %r8576 = load i64, ptr %t8559
  store i64 %r8576, ptr %t8577
  %r8578 = load i64, ptr %t8577
  %r8579 = call i64 @rt_task_join(i64 %r8578)
  store i64 %r8579, ptr %t8580
  store i64 0, ptr %t8581
  %r8582 = load i64, ptr %t8581
  ret i64 %r8582
}
define i64 @rt_task_cancelled() {
entry:
  %t8583 = alloca i64
  %t8586 = alloca i64
  %t8588 = alloca i64
  %t8590 = alloca i64
  %t8591 = alloca i64
  %t8596 = alloca i64
  %t8603 = alloca i64
  %t8599 = alloca i64
  %t8607 = alloca i64
  %t8609 = alloca i64
  %t8610 = alloca i64
  %t8614 = alloca i64
  %t8617 = alloca i64
  %t8619 = alloca i64
  %t8621 = alloca i64
  %t8623 = alloca i64
  %t8624 = alloca i64
  %t8629 = alloca i64
  %t8636 = alloca i64
  %t8632 = alloca i64
  %t8639 = alloca i64
  store i64 14, ptr %t8583
  %r8584 = load i64, ptr %t8583
  %r8585 = call i64 @rt_st(i64 %r8584)
  store i64 %r8585, ptr %t8586
  %r8587 = load i64, ptr %t8586
  store i64 %r8587, ptr %t8588
  %r8589 = load i64, ptr %t8588
  store i64 %r8589, ptr %t8590
  store i64 0, ptr %t8591
  %r8592 = load i64, ptr %t8590
  %r8593 = load i64, ptr %t8591
  %r8594 = icmp eq i64 %r8592, %r8593
  %r8595 = zext i1 %r8594 to i64
  store i64 %r8595, ptr %t8596
  %r8597 = load i64, ptr %t8596
  %r8598 = icmp ne i64 %r8597, 0
  store i64 zeroinitializer, ptr %t8599
  br i1 %r8598, label %L8600, label %L8602
L8600:
  store i64 0, ptr %t8603
  %r8604 = load i64, ptr %t8603
  ret i64 %r8604
L8605:
  store i64 0, ptr %t8599
  br label %L8602
L8602:
  %r8606 = call i64 @rt_lock()
  store i64 %r8606, ptr %t8607
  %r8608 = load i64, ptr %t8588
  store i64 %r8608, ptr %t8609
  store i64 24, ptr %t8610
  %r8611 = load i64, ptr %t8609
  %r8612 = load i64, ptr %t8610
  %r8613 = call i64 @rt_wadd(i64 %r8611, i64 %r8612, i64 7)
  store i64 %r8613, ptr %t8614
  %r8615 = load i64, ptr %t8614
  %r8616 = call i64 @rt_peek(i64 %r8615)
  store i64 %r8616, ptr %t8617
  %r8618 = load i64, ptr %t8617
  store i64 %r8618, ptr %t8619
  %r8620 = call i64 @rt_unlock()
  store i64 %r8620, ptr %t8621
  %r8622 = load i64, ptr %t8619
  store i64 %r8622, ptr %t8623
  store i64 0, ptr %t8624
  %r8625 = load i64, ptr %t8623
  %r8626 = load i64, ptr %t8624
  %r8627 = icmp ne i64 %r8625, %r8626
  %r8628 = zext i1 %r8627 to i64
  store i64 %r8628, ptr %t8629
  %r8630 = load i64, ptr %t8629
  %r8631 = icmp ne i64 %r8630, 0
  store i64 zeroinitializer, ptr %t8632
  br i1 %r8631, label %L8633, label %L8635
L8633:
  store i64 1, ptr %t8636
  %r8637 = load i64, ptr %t8636
  ret i64 %r8637
L8638:
  store i64 0, ptr %t8632
  br label %L8635
L8635:
  store i64 0, ptr %t8639
  %r8640 = load i64, ptr %t8639
  ret i64 %r8640
}
define i64 @rt_task_enter(i64 %a189) {
entry:
  %t8641 = alloca i64
  %t8642 = alloca i64
  %t8645 = alloca i64
  %t8648 = alloca i64
  %t8649 = alloca i64
  store i64 %a189, ptr %t8641
  store i64 14, ptr %t8642
  %r8643 = load i64, ptr %t8642
  %r8644 = load i64, ptr %t8641
  store i64 %r8644, ptr %t8645
  %r8646 = load i64, ptr %t8645
  %r8647 = call i64 @rt_set_st(i64 %r8643,i64 %r8646)
  store i64 %r8647, ptr %t8648
  store i64 0, ptr %t8649
  %r8650 = load i64, ptr %t8649
  ret i64 %r8650
}
define i64 @rt_task_cells(i64 %a190) {
entry:
  %t8651 = alloca i64
  %t8653 = alloca i64
  %t8654 = alloca i64
  %t8658 = alloca i64
  %t8661 = alloca i64
  store i64 %a190, ptr %t8651
  %r8652 = load i64, ptr %t8651
  store i64 %r8652, ptr %t8653
  store i64 8, ptr %t8654
  %r8655 = load i64, ptr %t8653
  %r8656 = load i64, ptr %t8654
  %r8657 = call i64 @rt_wadd(i64 %r8655, i64 %r8656, i64 7)
  store i64 %r8657, ptr %t8658
  %r8659 = load i64, ptr %t8658
  %r8660 = call i64 @rt_peek(i64 %r8659)
  store i64 %r8660, ptr %t8661
  %r8662 = load i64, ptr %t8661
  ret i64 %r8662
}
define i64 @rt_task_leave(i64 %a191,i64 %a192) {
entry:
  %t8663 = alloca i64
  %t8664 = alloca i64
  %t8666 = alloca i64
  %t8667 = alloca i64
  %t8671 = alloca i64
  %t8674 = alloca i64
  %t8677 = alloca i64
  %t8678 = alloca i64
  %t8681 = alloca i64
  %t8682 = alloca i64
  %t8687 = alloca i64
  %t8689 = alloca i64
  %t8694 = alloca i64
  %t8697 = alloca i64
  %t8698 = alloca i64
  %t8703 = alloca i64
  %t8705 = alloca i64
  %t8710 = alloca i64
  %t8713 = alloca i64
  %t8714 = alloca i64
  %t8719 = alloca i64
  %t8722 = alloca i64
  %t8727 = alloca i64
  %t8730 = alloca i64
  %t8731 = alloca i64
  %t8736 = alloca i64
  %t8746 = alloca i64
  %t8741 = alloca i64
  %t8748 = alloca i64
  %t8749 = alloca i64
  store i64 %a191, ptr %t8663
  store i64 %a192, ptr %t8664
  %r8665 = load i64, ptr %t8663
  store i64 %r8665, ptr %t8666
  store i64 16, ptr %t8667
  %r8668 = load i64, ptr %t8666
  %r8669 = load i64, ptr %t8667
  %r8670 = call i64 @rt_wadd(i64 %r8668, i64 %r8669, i64 7)
  store i64 %r8670, ptr %t8671
  %r8672 = load i64, ptr %t8671
  %r8673 = load i64, ptr %t8664
  store i64 %r8673, ptr %t8674
  %r8675 = load i64, ptr %t8674
  %r8676 = call i64 @rt_poke(i64 %r8672,i64 %r8675)
  store i64 %r8676, ptr %t8677
  store i64 3, ptr %t8678
  %r8679 = load i64, ptr %t8678
  %r8680 = call i64 @rt_shared(i64 %r8679)
  store i64 %r8680, ptr %t8681
  store i64 0, ptr %t8682
  %r8683 = load i64, ptr %t8681
  %r8684 = load i64, ptr %t8682
  %r8685 = icmp ne i64 %r8683, %r8684
  %r8686 = zext i1 %r8685 to i64
  store i64 %r8686, ptr %t8687
  %r8688 = load i64, ptr %t8687
  store i64 %r8688, ptr %t8689
  %r8690 = load i64, ptr %t8689
  %r8691 = icmp ne i64 %r8690, 0
  br i1 %r8691, label %L8692, label %L8693
L8692:
  store i64 4, ptr %t8694
  %r8695 = load i64, ptr %t8694
  %r8696 = call i64 @rt_st(i64 %r8695)
  store i64 %r8696, ptr %t8697
  store i64 0, ptr %t8698
  %r8699 = load i64, ptr %t8697
  %r8700 = load i64, ptr %t8698
  %r8701 = icmp ne i64 %r8699, %r8700
  %r8702 = zext i1 %r8701 to i64
  store i64 %r8702, ptr %t8703
  %r8704 = load i64, ptr %t8703
  store i64 %r8704, ptr %t8705
  %r8706 = load i64, ptr %t8705
  %r8707 = icmp ne i64 %r8706, 0
  br i1 %r8707, label %L8709, label %L8708
L8708:
  store i64 9, ptr %t8710
  %r8711 = load i64, ptr %t8710
  %r8712 = call i64 @rt_st(i64 %r8711)
  store i64 %r8712, ptr %t8713
  store i64 0, ptr %t8714
  %r8715 = load i64, ptr %t8713
  %r8716 = load i64, ptr %t8714
  %r8717 = icmp ne i64 %r8715, %r8716
  %r8718 = zext i1 %r8717 to i64
  store i64 %r8718, ptr %t8719
  %r8720 = load i64, ptr %t8719
  store i64 %r8720, ptr %t8705
  br label %L8709
L8709:
  %r8721 = load i64, ptr %t8705
  store i64 %r8721, ptr %t8722
  %r8723 = load i64, ptr %t8722
  %r8724 = icmp ne i64 %r8723, 0
  br i1 %r8724, label %L8726, label %L8725
L8725:
  store i64 10, ptr %t8727
  %r8728 = load i64, ptr %t8727
  %r8729 = call i64 @rt_st(i64 %r8728)
  store i64 %r8729, ptr %t8730
  store i64 0, ptr %t8731
  %r8732 = load i64, ptr %t8730
  %r8733 = load i64, ptr %t8731
  %r8734 = icmp ne i64 %r8732, %r8733
  %r8735 = zext i1 %r8734 to i64
  store i64 %r8735, ptr %t8736
  %r8737 = load i64, ptr %t8736
  store i64 %r8737, ptr %t8722
  br label %L8726
L8726:
  %r8738 = load i64, ptr %t8722
  store i64 %r8738, ptr %t8689
  br label %L8693
L8693:
  %r8739 = load i64, ptr %t8689
  %r8740 = icmp ne i64 %r8739, 0
  store i64 zeroinitializer, ptr %t8741
  br i1 %r8740, label %L8742, label %L8744
L8742:
  %r8745 = call i64 @rt_report_leak()
  store i64 %r8745, ptr %t8746
  store i64 0, ptr %t8741
  br label %L8744
L8744:
  %r8747 = call i64 @rt_free_tables()
  store i64 %r8747, ptr %t8748
  store i64 0, ptr %t8749
  %r8750 = load i64, ptr %t8749
  ret i64 %r8750
}
define i64 @rt_report_leak() {
entry:
  %t8752 = alloca i64
  %t8753 = alloca i64
  %t8756 = alloca i64
  %t8759 = alloca i64
  %t8761 = alloca i64
  %t8762 = alloca i64
  %t8765 = alloca i64
  %t8768 = alloca i64
  %t8770 = alloca i64
  %t8771 = alloca i64
  %t8774 = alloca i64
  %t8777 = alloca i64
  %t8778 = alloca i64
  %t8781 = alloca i64
  %r8751 = call i64 @rt_m_task_leak()
  store i64 %r8751, ptr %t8752
  store i64 4, ptr %t8753
  %r8754 = load i64, ptr %t8753
  %r8755 = call i64 @rt_st(i64 %r8754)
  store i64 %r8755, ptr %t8756
  %r8757 = load i64, ptr %t8756
  %r8758 = call i64 @rt_err_int(i64 %r8757)
  store i64 %r8758, ptr %t8759
  %r8760 = call i64 @rt_m_stats_b()
  store i64 %r8760, ptr %t8761
  store i64 9, ptr %t8762
  %r8763 = load i64, ptr %t8762
  %r8764 = call i64 @rt_st(i64 %r8763)
  store i64 %r8764, ptr %t8765
  %r8766 = load i64, ptr %t8765
  %r8767 = call i64 @rt_err_int(i64 %r8766)
  store i64 %r8767, ptr %t8768
  %r8769 = call i64 @rt_m_stats_c()
  store i64 %r8769, ptr %t8770
  store i64 10, ptr %t8771
  %r8772 = load i64, ptr %t8771
  %r8773 = call i64 @rt_st(i64 %r8772)
  store i64 %r8773, ptr %t8774
  %r8775 = load i64, ptr %t8774
  %r8776 = call i64 @rt_err_int(i64 %r8775)
  store i64 %r8776, ptr %t8777
  store i64 10, ptr %t8778
  %r8779 = load i64, ptr %t8778
  %r8780 = call i64 @rt_err(i64 %r8779)
  store i64 %r8780, ptr %t8781
  ret i64 0
}
define i64 @rt_free_tables() {
entry:
  %t8782 = alloca i64
  %t8785 = alloca i64
  %t8786 = alloca i64
  %t8791 = alloca i64
  %t8798 = alloca i64
  %t8801 = alloca i64
  %t8794 = alloca i64
  %t8804 = alloca i64
  %t8807 = alloca i64
  %t8808 = alloca i64
  %t8813 = alloca i64
  %t8820 = alloca i64
  %t8823 = alloca i64
  %t8816 = alloca i64
  %t8826 = alloca i64
  %t8828 = alloca i64
  %t8831 = alloca i64
  %t8832 = alloca i64
  %t8834 = alloca i64
  %t8837 = alloca i64
  store i64 0, ptr %t8782
  %r8783 = load i64, ptr %t8782
  %r8784 = call i64 @rt_st(i64 %r8783)
  store i64 %r8784, ptr %t8785
  store i64 0, ptr %t8786
  %r8787 = load i64, ptr %t8785
  %r8788 = load i64, ptr %t8786
  %r8789 = icmp ne i64 %r8787, %r8788
  %r8790 = zext i1 %r8789 to i64
  store i64 %r8790, ptr %t8791
  %r8792 = load i64, ptr %t8791
  %r8793 = icmp ne i64 %r8792, 0
  store i64 zeroinitializer, ptr %t8794
  br i1 %r8793, label %L8795, label %L8797
L8795:
  store i64 0, ptr %t8798
  %r8799 = load i64, ptr %t8798
  %r8800 = call i64 @rt_st(i64 %r8799)
  store i64 %r8800, ptr %t8801
  %r8802 = load i64, ptr %t8801
  %r8803 = load i64, ptr %t8801
  call void @free(i64 %r8803)
  store i64 0, ptr %t8794
  br label %L8797
L8797:
  store i64 5, ptr %t8804
  %r8805 = load i64, ptr %t8804
  %r8806 = call i64 @rt_st(i64 %r8805)
  store i64 %r8806, ptr %t8807
  store i64 0, ptr %t8808
  %r8809 = load i64, ptr %t8807
  %r8810 = load i64, ptr %t8808
  %r8811 = icmp ne i64 %r8809, %r8810
  %r8812 = zext i1 %r8811 to i64
  store i64 %r8812, ptr %t8813
  %r8814 = load i64, ptr %t8813
  %r8815 = icmp ne i64 %r8814, 0
  store i64 zeroinitializer, ptr %t8816
  br i1 %r8815, label %L8817, label %L8819
L8817:
  store i64 5, ptr %t8820
  %r8821 = load i64, ptr %t8820
  %r8822 = call i64 @rt_st(i64 %r8821)
  store i64 %r8822, ptr %t8823
  %r8824 = load i64, ptr %t8823
  %r8825 = load i64, ptr %t8823
  call void @free(i64 %r8825)
  store i64 0, ptr %t8816
  br label %L8819
L8819:
  store i64 0, ptr %t8826
  %r8827 = load i64, ptr %t8826
  store i64 0, ptr %t8828
  %r8829 = load i64, ptr %t8828
  %r8830 = call i64 @rt_set_st(i64 %r8827,i64 %r8829)
  store i64 %r8830, ptr %t8831
  store i64 5, ptr %t8832
  %r8833 = load i64, ptr %t8832
  store i64 0, ptr %t8834
  %r8835 = load i64, ptr %t8834
  %r8836 = call i64 @rt_set_st(i64 %r8833,i64 %r8835)
  store i64 %r8836, ptr %t8837
  ret i64 0
}
define i64 @rt_task_emit(i64 %a193,i64 %a194) {
entry:
  %t8838 = alloca i64
  %t8839 = alloca i64
  %t8841 = alloca i64
  %t8842 = alloca i64
  %t8846 = alloca i64
  %t8848 = alloca i64
  %t8850 = alloca i64
  %t8851 = alloca i64
  %t8856 = alloca i64
  %t8864 = alloca i64
  %t8866 = alloca i64
  %t8868 = alloca i64
  %t8859 = alloca i64
  %t8872 = alloca i64
  %t8875 = alloca i64
  %t8878 = alloca i64
  %t8880 = alloca i64
  %t8881 = alloca i64
  %t8885 = alloca i64
  %t8888 = alloca i64
  %t8891 = alloca i64
  %t8893 = alloca i64
  %t8894 = alloca i64
  %t8898 = alloca i64
  %t8900 = alloca i64
  %t8903 = alloca i64
  %t8905 = alloca i64
  %t8906 = alloca i64
  %t8909 = alloca i64
  %t8910 = alloca i64
  %t8915 = alloca i64
  %t8922 = alloca i64
  %t8925 = alloca i64
  %t8928 = alloca i64
  %t8929 = alloca i64
  %t8932 = alloca i64
  %t8933 = alloca i64
  %t8937 = alloca i64
  %t8940 = alloca i64
  %t8943 = alloca i64
  %t8918 = alloca i64
  %t8944 = alloca i64
  %t8947 = alloca i64
  %t8950 = alloca i64
  %t8952 = alloca i64
  %t8953 = alloca i64
  store i64 %a193, ptr %t8838
  store i64 %a194, ptr %t8839
  %r8840 = call i64 @rt_task_ready()
  store i64 %r8840, ptr %t8841
  store i64 24, ptr %t8842
  %r8843 = load i64, ptr %t8842
  %r8844 = load i64, ptr %t8842
  %r8845 = call i64 @malloc(i64 %r8844)
  store i64 %r8845, ptr %t8846
  %r8847 = load i64, ptr %t8846
  store i64 %r8847, ptr %t8848
  %r8849 = load i64, ptr %t8848
  store i64 %r8849, ptr %t8850
  store i64 0, ptr %t8851
  %r8852 = load i64, ptr %t8850
  %r8853 = load i64, ptr %t8851
  %r8854 = icmp eq i64 %r8852, %r8853
  %r8855 = zext i1 %r8854 to i64
  store i64 %r8855, ptr %t8856
  %r8857 = load i64, ptr %t8856
  %r8858 = icmp ne i64 %r8857, 0
  store i64 zeroinitializer, ptr %t8859
  br i1 %r8858, label %L8860, label %L8862
L8860:
  %r8863 = call i64 @rt_m_prefix()
  store i64 %r8863, ptr %t8864
  %r8865 = call i64 @rt_m_sig_alloc()
  store i64 %r8865, ptr %t8866
  %r8867 = call i64 @rt_task_fail()
  store i64 %r8867, ptr %t8868
  %r8869 = load i64, ptr %t8868
  ret i64 %r8869
L8870:
  store i64 0, ptr %t8859
  br label %L8862
L8862:
  %r8871 = load i64, ptr %t8848
  store i64 %r8871, ptr %t8872
  %r8873 = load i64, ptr %t8872
  %r8874 = load i64, ptr %t8838
  store i64 %r8874, ptr %t8875
  %r8876 = load i64, ptr %t8875
  %r8877 = call i64 @rt_poke(i64 %r8873,i64 %r8876)
  store i64 %r8877, ptr %t8878
  %r8879 = load i64, ptr %t8848
  store i64 %r8879, ptr %t8880
  store i64 8, ptr %t8881
  %r8882 = load i64, ptr %t8880
  %r8883 = load i64, ptr %t8881
  %r8884 = call i64 @rt_wadd(i64 %r8882, i64 %r8883, i64 7)
  store i64 %r8884, ptr %t8885
  %r8886 = load i64, ptr %t8885
  %r8887 = load i64, ptr %t8839
  store i64 %r8887, ptr %t8888
  %r8889 = load i64, ptr %t8888
  %r8890 = call i64 @rt_poke(i64 %r8886,i64 %r8889)
  store i64 %r8890, ptr %t8891
  %r8892 = load i64, ptr %t8848
  store i64 %r8892, ptr %t8893
  store i64 16, ptr %t8894
  %r8895 = load i64, ptr %t8893
  %r8896 = load i64, ptr %t8894
  %r8897 = call i64 @rt_wadd(i64 %r8895, i64 %r8896, i64 7)
  store i64 %r8897, ptr %t8898
  %r8899 = load i64, ptr %t8898
  store i64 0, ptr %t8900
  %r8901 = load i64, ptr %t8900
  %r8902 = call i64 @rt_poke(i64 %r8899,i64 %r8901)
  store i64 %r8902, ptr %t8903
  %r8904 = call i64 @rt_lock()
  store i64 %r8904, ptr %t8905
  store i64 1, ptr %t8906
  %r8907 = load i64, ptr %t8906
  %r8908 = call i64 @rt_shared(i64 %r8907)
  store i64 %r8908, ptr %t8909
  store i64 0, ptr %t8910
  %r8911 = load i64, ptr %t8909
  %r8912 = load i64, ptr %t8910
  %r8913 = icmp eq i64 %r8911, %r8912
  %r8914 = zext i1 %r8913 to i64
  store i64 %r8914, ptr %t8915
  %r8916 = load i64, ptr %t8915
  %r8917 = icmp ne i64 %r8916, 0
  store i64 zeroinitializer, ptr %t8918
  br i1 %r8917, label %L8919, label %L8920
L8919:
  store i64 0, ptr %t8922
  %r8923 = load i64, ptr %t8922
  %r8924 = load i64, ptr %t8848
  store i64 %r8924, ptr %t8925
  %r8926 = load i64, ptr %t8925
  %r8927 = call i64 @rt_set_shared(i64 %r8923,i64 %r8926)
  store i64 %r8927, ptr %t8928
  store i64 0, ptr %t8918
  br label %L8921
L8920:
  store i64 1, ptr %t8929
  %r8930 = load i64, ptr %t8929
  %r8931 = call i64 @rt_shared(i64 %r8930)
  store i64 %r8931, ptr %t8932
  store i64 16, ptr %t8933
  %r8934 = load i64, ptr %t8932
  %r8935 = load i64, ptr %t8933
  %r8936 = call i64 @rt_wadd(i64 %r8934, i64 %r8935, i64 7)
  store i64 %r8936, ptr %t8937
  %r8938 = load i64, ptr %t8937
  %r8939 = load i64, ptr %t8848
  store i64 %r8939, ptr %t8940
  %r8941 = load i64, ptr %t8940
  %r8942 = call i64 @rt_poke(i64 %r8938,i64 %r8941)
  store i64 %r8942, ptr %t8943
  store i64 0, ptr %t8918
  br label %L8921
L8921:
  store i64 1, ptr %t8944
  %r8945 = load i64, ptr %t8944
  %r8946 = load i64, ptr %t8848
  store i64 %r8946, ptr %t8947
  %r8948 = load i64, ptr %t8947
  %r8949 = call i64 @rt_set_shared(i64 %r8945,i64 %r8948)
  store i64 %r8949, ptr %t8950
  call void @tr_wake()
  %r8951 = call i64 @rt_unlock()
  store i64 %r8951, ptr %t8952
  store i64 0, ptr %t8953
  %r8954 = load i64, ptr %t8953
  ret i64 %r8954
}
define i64 @rt_task_listen(i64 %a195) {
entry:
  %t8955 = alloca i64
  %t8957 = alloca i64
  %t8959 = alloca i64
  %t8962 = alloca i64
  %t8964 = alloca i64
  %t8965 = alloca i64
  %t8968 = alloca i64
  %t8970 = alloca i64
  %t8975 = alloca i64
  %t8976 = alloca i64
  %t8981 = alloca i64
  %t8985 = alloca i64
  %t8988 = alloca i64
  %t8990 = alloca i64
  %t8995 = alloca i64
  %t9003 = alloca i64
  %t9004 = alloca i64
  %t9009 = alloca i64
  %t9016 = alloca i64
  %t9019 = alloca i64
  %t9020 = alloca i64
  %t9024 = alloca i64
  %t9027 = alloca i64
  %t9030 = alloca i64
  %t9032 = alloca i64
  %t9033 = alloca i64
  %t9037 = alloca i64
  %t9040 = alloca i64
  %t9041 = alloca i64
  %t9045 = alloca i64
  %t9048 = alloca i64
  %t9051 = alloca i64
  %t9012 = alloca i64
  %t9052 = alloca i64
  %t9055 = alloca i64
  %t9057 = alloca i64
  %t9062 = alloca i64
  %t9069 = alloca i64
  %t9072 = alloca i64
  %t9075 = alloca i64
  %t9065 = alloca i64
  %t9077 = alloca i64
  %t9078 = alloca i64
  %t9082 = alloca i64
  %t9085 = alloca i64
  %t9087 = alloca i64
  %t9089 = alloca i64
  %t9093 = alloca i64
  %t9095 = alloca i64
  %t8998 = alloca i64
  %t9099 = alloca i64
  %t9102 = alloca i64
  %t9103 = alloca i64
  %t9107 = alloca i64
  %t9110 = alloca i64
  %t9113 = alloca i64
  %t9115 = alloca i64
  %t9117 = alloca i64
  %t9118 = alloca i64
  %t9123 = alloca i64
  %t9131 = alloca i64
  %t9133 = alloca i64
  %t9135 = alloca i64
  %t9137 = alloca i64
  %t9126 = alloca i64
  store i64 %a195, ptr %t8955
  %r8956 = call i64 @rt_task_ready()
  store i64 %r8956, ptr %t8957
  %r8958 = call i64 @rt_lock()
  store i64 %r8958, ptr %t8959
  br label %L8960
L8960:
  store i64 0, ptr %t8962
  %r8963 = load i64, ptr %t8962
  store i64 %r8963, ptr %t8964
  store i64 0, ptr %t8965
  %r8966 = load i64, ptr %t8965
  %r8967 = call i64 @rt_shared(i64 %r8966)
  store i64 %r8967, ptr %t8968
  %r8969 = load i64, ptr %t8968
  store i64 %r8969, ptr %t8970
  br label %L8971
L8971:
  %r8974 = load i64, ptr %t8970
  store i64 %r8974, ptr %t8975
  store i64 0, ptr %t8976
  %r8977 = load i64, ptr %t8975
  %r8978 = load i64, ptr %t8976
  %r8979 = icmp ne i64 %r8977, %r8978
  %r8980 = zext i1 %r8979 to i64
  store i64 %r8980, ptr %t8981
  %r8982 = load i64, ptr %t8981
  %r8983 = icmp ne i64 %r8982, 0
  br i1 %r8983, label %L8972, label %L8973
L8972:
  %r8984 = load i64, ptr %t8970
  store i64 %r8984, ptr %t8985
  %r8986 = load i64, ptr %t8985
  %r8987 = call i64 @rt_peek(i64 %r8986)
  store i64 %r8987, ptr %t8988
  %r8989 = load i64, ptr %t8955
  store i64 %r8989, ptr %t8990
  %r8991 = load i64, ptr %t8988
  %r8992 = load i64, ptr %t8990
  %r8993 = icmp eq i64 %r8991, %r8992
  %r8994 = zext i1 %r8993 to i64
  store i64 %r8994, ptr %t8995
  %r8996 = load i64, ptr %t8995
  %r8997 = icmp ne i64 %r8996, 0
  store i64 zeroinitializer, ptr %t8998
  br i1 %r8997, label %L8999, label %L9001
L8999:
  %r9002 = load i64, ptr %t8964
  store i64 %r9002, ptr %t9003
  store i64 0, ptr %t9004
  %r9005 = load i64, ptr %t9003
  %r9006 = load i64, ptr %t9004
  %r9007 = icmp eq i64 %r9005, %r9006
  %r9008 = zext i1 %r9007 to i64
  store i64 %r9008, ptr %t9009
  %r9010 = load i64, ptr %t9009
  %r9011 = icmp ne i64 %r9010, 0
  store i64 zeroinitializer, ptr %t9012
  br i1 %r9011, label %L9013, label %L9014
L9013:
  store i64 0, ptr %t9016
  %r9017 = load i64, ptr %t9016
  %r9018 = load i64, ptr %t8970
  store i64 %r9018, ptr %t9019
  store i64 16, ptr %t9020
  %r9021 = load i64, ptr %t9019
  %r9022 = load i64, ptr %t9020
  %r9023 = call i64 @rt_wadd(i64 %r9021, i64 %r9022, i64 7)
  store i64 %r9023, ptr %t9024
  %r9025 = load i64, ptr %t9024
  %r9026 = call i64 @rt_peek(i64 %r9025)
  store i64 %r9026, ptr %t9027
  %r9028 = load i64, ptr %t9027
  %r9029 = call i64 @rt_set_shared(i64 %r9017,i64 %r9028)
  store i64 %r9029, ptr %t9030
  store i64 0, ptr %t9012
  br label %L9015
L9014:
  %r9031 = load i64, ptr %t8964
  store i64 %r9031, ptr %t9032
  store i64 16, ptr %t9033
  %r9034 = load i64, ptr %t9032
  %r9035 = load i64, ptr %t9033
  %r9036 = call i64 @rt_wadd(i64 %r9034, i64 %r9035, i64 7)
  store i64 %r9036, ptr %t9037
  %r9038 = load i64, ptr %t9037
  %r9039 = load i64, ptr %t8970
  store i64 %r9039, ptr %t9040
  store i64 16, ptr %t9041
  %r9042 = load i64, ptr %t9040
  %r9043 = load i64, ptr %t9041
  %r9044 = call i64 @rt_wadd(i64 %r9042, i64 %r9043, i64 7)
  store i64 %r9044, ptr %t9045
  %r9046 = load i64, ptr %t9045
  %r9047 = call i64 @rt_peek(i64 %r9046)
  store i64 %r9047, ptr %t9048
  %r9049 = load i64, ptr %t9048
  %r9050 = call i64 @rt_poke(i64 %r9038,i64 %r9049)
  store i64 %r9050, ptr %t9051
  store i64 0, ptr %t9012
  br label %L9015
L9015:
  store i64 1, ptr %t9052
  %r9053 = load i64, ptr %t9052
  %r9054 = call i64 @rt_shared(i64 %r9053)
  store i64 %r9054, ptr %t9055
  %r9056 = load i64, ptr %t8970
  store i64 %r9056, ptr %t9057
  %r9058 = load i64, ptr %t9055
  %r9059 = load i64, ptr %t9057
  %r9060 = icmp eq i64 %r9058, %r9059
  %r9061 = zext i1 %r9060 to i64
  store i64 %r9061, ptr %t9062
  %r9063 = load i64, ptr %t9062
  %r9064 = icmp ne i64 %r9063, 0
  store i64 zeroinitializer, ptr %t9065
  br i1 %r9064, label %L9066, label %L9068
L9066:
  store i64 1, ptr %t9069
  %r9070 = load i64, ptr %t9069
  %r9071 = load i64, ptr %t8964
  store i64 %r9071, ptr %t9072
  %r9073 = load i64, ptr %t9072
  %r9074 = call i64 @rt_set_shared(i64 %r9070,i64 %r9073)
  store i64 %r9074, ptr %t9075
  store i64 0, ptr %t9065
  br label %L9068
L9068:
  %r9076 = load i64, ptr %t8970
  store i64 %r9076, ptr %t9077
  store i64 8, ptr %t9078
  %r9079 = load i64, ptr %t9077
  %r9080 = load i64, ptr %t9078
  %r9081 = call i64 @rt_wadd(i64 %r9079, i64 %r9080, i64 7)
  store i64 %r9081, ptr %t9082
  %r9083 = load i64, ptr %t9082
  %r9084 = call i64 @rt_peek(i64 %r9083)
  store i64 %r9084, ptr %t9085
  %r9086 = load i64, ptr %t9085
  store i64 %r9086, ptr %t9087
  %r9088 = load i64, ptr %t8970
  store i64 %r9088, ptr %t9089
  %r9090 = load i64, ptr %t9089
  %r9091 = load i64, ptr %t9089
  call void @free(i64 %r9091)
  %r9092 = call i64 @rt_unlock()
  store i64 %r9092, ptr %t9093
  %r9094 = load i64, ptr %t9087
  store i64 %r9094, ptr %t9095
  %r9096 = load i64, ptr %t9095
  ret i64 %r9096
L9097:
  store i64 0, ptr %t8998
  br label %L9001
L9001:
  %r9098 = load i64, ptr %t8970
  store i64 %r9098, ptr %t9099
  %r9100 = load i64, ptr %t9099
  store i64 %r9100, ptr %t8964
  %r9101 = load i64, ptr %t8970
  store i64 %r9101, ptr %t9102
  store i64 16, ptr %t9103
  %r9104 = load i64, ptr %t9102
  %r9105 = load i64, ptr %t9103
  %r9106 = call i64 @rt_wadd(i64 %r9104, i64 %r9105, i64 7)
  store i64 %r9106, ptr %t9107
  %r9108 = load i64, ptr %t9107
  %r9109 = call i64 @rt_peek(i64 %r9108)
  store i64 %r9109, ptr %t9110
  %r9111 = load i64, ptr %t9110
  store i64 %r9111, ptr %t8970
  br label %L8971
L8973:
  %r9112 = call i64 @tr_wait()
  store i64 %r9112, ptr %t9113
  %r9114 = load i64, ptr %t9113
  store i64 %r9114, ptr %t9115
  %r9116 = load i64, ptr %t9115
  store i64 %r9116, ptr %t9117
  store i64 0, ptr %t9118
  %r9119 = load i64, ptr %t9117
  %r9120 = load i64, ptr %t9118
  %r9121 = icmp eq i64 %r9119, %r9120
  %r9122 = zext i1 %r9121 to i64
  store i64 %r9122, ptr %t9123
  %r9124 = load i64, ptr %t9123
  %r9125 = icmp ne i64 %r9124, 0
  store i64 zeroinitializer, ptr %t9126
  br i1 %r9125, label %L9127, label %L9129
L9127:
  %r9130 = call i64 @rt_unlock()
  store i64 %r9130, ptr %t9131
  %r9132 = call i64 @rt_m_prefix()
  store i64 %r9132, ptr %t9133
  %r9134 = call i64 @rt_m_sig_wait()
  store i64 %r9134, ptr %t9135
  %r9136 = call i64 @rt_task_fail()
  store i64 %r9136, ptr %t9137
  %r9138 = load i64, ptr %t9137
  ret i64 %r9138
L9139:
  store i64 0, ptr %t9126
  br label %L9129
L9129:
  br label %L8960
L8961:
  ret i64 0
}
@train_zero = private constant [1 x i64] zeroinitializer

