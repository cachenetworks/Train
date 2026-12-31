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
declare void @tr_panic_prefix()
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
  %t141 = alloca i64
  %t143 = alloca i64
  %t147 = alloca i64
  store i64 %a52, ptr %t141
  %r142 = load i64, ptr %t141
  store i64 %r142, ptr %t143
  %r144 = load i64, ptr %t143
  %r145 = load i64, ptr %t143
  %r146 = call i64 @tr_peek8(i64 %r145)
  store i64 %r146, ptr %t147
  %r148 = load i64, ptr %t147
  ret i64 %r148
}
define i64 @rt_poke8(i64 %a53,i64 %a54) {
entry:
  %t149 = alloca i64
  %t150 = alloca i64
  %t152 = alloca i64
  %t155 = alloca i64
  store i64 %a53, ptr %t149
  store i64 %a54, ptr %t150
  %r151 = load i64, ptr %t149
  store i64 %r151, ptr %t152
  %r153 = load i64, ptr %t152
  %r154 = load i64, ptr %t150
  store i64 %r154, ptr %t155
  %r156 = load i64, ptr %t155
  %r157 = load i64, ptr %t152
  %r158 = load i64, ptr %t155
  call void @tr_poke8(i64 %r157, i64 %r158)
  ret i64 0
}
define i64 @rt_peek(i64 %a55) {
entry:
  %t159 = alloca i64
  %t161 = alloca i64
  %t165 = alloca i64
  store i64 %a55, ptr %t159
  %r160 = load i64, ptr %t159
  store i64 %r160, ptr %t161
  %r162 = load i64, ptr %t161
  %r163 = load i64, ptr %t161
  %r164 = call i64 @tr_peek64(i64 %r163)
  store i64 %r164, ptr %t165
  %r166 = load i64, ptr %t165
  ret i64 %r166
}
define i64 @rt_poke(i64 %a56,i64 %a57) {
entry:
  %t167 = alloca i64
  %t168 = alloca i64
  %t170 = alloca i64
  %t173 = alloca i64
  store i64 %a56, ptr %t167
  store i64 %a57, ptr %t168
  %r169 = load i64, ptr %t167
  store i64 %r169, ptr %t170
  %r171 = load i64, ptr %t170
  %r172 = load i64, ptr %t168
  store i64 %r172, ptr %t173
  %r174 = load i64, ptr %t173
  %r175 = load i64, ptr %t170
  %r176 = load i64, ptr %t173
  call void @tr_poke64(i64 %r175, i64 %r176)
  ret i64 0
}
define i64 @rt_at(i64 %a58,i64 %a59) {
entry:
  %t177 = alloca i64
  %t178 = alloca i64
  %t180 = alloca i64
  %t183 = alloca i64
  %t185 = alloca i64
  %t191 = alloca i64
  store i64 %a58, ptr %t177
  store i64 %a59, ptr %t178
  %r179 = load i64, ptr %t177
  store i64 %r179, ptr %t180
  %r181 = load i64, ptr %t180
  %r182 = load i64, ptr %t178
  store i64 %r182, ptr %t183
  %r184 = load i64, ptr %t183
  store i64 8, ptr %t185
  %r186 = load i64, ptr %t185
  %r187 = load i64, ptr %t180
  %r188 = load i64, ptr %t183
  %r189 = load i64, ptr %t185
  %r190 = call i64 @tr_at(i64 %r187, i64 %r188, i64 %r189)
  store i64 %r190, ptr %t191
  %r192 = load i64, ptr %t191
  ret i64 %r192
}
define i64 @rt_slot(i64 %a60,i64 %a61,i64 %a62) {
entry:
  %t193 = alloca i64
  %t194 = alloca i64
  %t195 = alloca i64
  %t197 = alloca i64
  %t200 = alloca i64
  %t203 = alloca i64
  %t209 = alloca i64
  store i64 %a60, ptr %t193
  store i64 %a61, ptr %t194
  store i64 %a62, ptr %t195
  %r196 = load i64, ptr %t193
  store i64 %r196, ptr %t197
  %r198 = load i64, ptr %t197
  %r199 = load i64, ptr %t194
  store i64 %r199, ptr %t200
  %r201 = load i64, ptr %t200
  %r202 = load i64, ptr %t195
  store i64 %r202, ptr %t203
  %r204 = load i64, ptr %t203
  %r205 = load i64, ptr %t197
  %r206 = load i64, ptr %t200
  %r207 = load i64, ptr %t203
  %r208 = call i64 @tr_at(i64 %r205, i64 %r206, i64 %r207)
  store i64 %r208, ptr %t209
  %r210 = load i64, ptr %t209
  ret i64 %r210
}
define i64 @rt_err(i64 %a63) {
entry:
  %t211 = alloca i64
  %t213 = alloca i64
  store i64 %a63, ptr %t211
  %r212 = load i64, ptr %t211
  store i64 %r212, ptr %t213
  %r214 = load i64, ptr %t213
  %r215 = load i64, ptr %t213
  call void @tr_err(i64 %r215)
  ret i64 0
}
define i64 @rt_quit(i64 %a64) {
entry:
  %t216 = alloca i64
  %t218 = alloca i64
  store i64 %a64, ptr %t216
  %r217 = load i64, ptr %t216
  store i64 %r217, ptr %t218
  %r219 = load i64, ptr %t218
  %r220 = load i64, ptr %t218
  %r221 = trunc i64 %r220 to i32
  call void @exit(i32 %r221)
  ret i64 0
}
define i64 @rt_st(i64 %a65) {
entry:
  %t222 = alloca i64
  %t224 = alloca i64
  %t226 = alloca i64
  %t228 = alloca i64
  %t231 = alloca i64
  %t234 = alloca i64
  %t237 = alloca i64
  store i64 %a65, ptr %t222
  %r223 = call i64 @tr_state()
  store i64 %r223, ptr %t224
  %r225 = load i64, ptr %t224
  store i64 %r225, ptr %t226
  %r227 = load i64, ptr %t226
  store i64 %r227, ptr %t228
  %r229 = load i64, ptr %t228
  %r230 = load i64, ptr %t222
  store i64 %r230, ptr %t231
  %r232 = load i64, ptr %t231
  %r233 = call i64 @rt_at(i64 %r229,i64 %r232)
  store i64 %r233, ptr %t234
  %r235 = load i64, ptr %t234
  %r236 = call i64 @rt_peek(i64 %r235)
  store i64 %r236, ptr %t237
  %r238 = load i64, ptr %t237
  ret i64 %r238
}
define i64 @rt_set_st(i64 %a66,i64 %a67) {
entry:
  %t239 = alloca i64
  %t240 = alloca i64
  %t242 = alloca i64
  %t244 = alloca i64
  %t246 = alloca i64
  %t249 = alloca i64
  %t252 = alloca i64
  %t255 = alloca i64
  %t258 = alloca i64
  store i64 %a66, ptr %t239
  store i64 %a67, ptr %t240
  %r241 = call i64 @tr_state()
  store i64 %r241, ptr %t242
  %r243 = load i64, ptr %t242
  store i64 %r243, ptr %t244
  %r245 = load i64, ptr %t244
  store i64 %r245, ptr %t246
  %r247 = load i64, ptr %t246
  %r248 = load i64, ptr %t239
  store i64 %r248, ptr %t249
  %r250 = load i64, ptr %t249
  %r251 = call i64 @rt_at(i64 %r247,i64 %r250)
  store i64 %r251, ptr %t252
  %r253 = load i64, ptr %t252
  %r254 = load i64, ptr %t240
  store i64 %r254, ptr %t255
  %r256 = load i64, ptr %t255
  %r257 = call i64 @rt_poke(i64 %r253,i64 %r256)
  store i64 %r257, ptr %t258
  ret i64 0
}
define i64 @rt_m_alloc() {
entry:
  %t259 = alloca i64
  %t262 = alloca i64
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
  store i64 97, ptr %t259
  %r260 = load i64, ptr %t259
  %r261 = call i64 @rt_err(i64 %r260)
  store i64 %r261, ptr %t262
  store i64 108, ptr %t263
  %r264 = load i64, ptr %t263
  %r265 = call i64 @rt_err(i64 %r264)
  store i64 %r265, ptr %t266
  store i64 108, ptr %t267
  %r268 = load i64, ptr %t267
  %r269 = call i64 @rt_err(i64 %r268)
  store i64 %r269, ptr %t270
  store i64 111, ptr %t271
  %r272 = load i64, ptr %t271
  %r273 = call i64 @rt_err(i64 %r272)
  store i64 %r273, ptr %t274
  store i64 99, ptr %t275
  %r276 = load i64, ptr %t275
  %r277 = call i64 @rt_err(i64 %r276)
  store i64 %r277, ptr %t278
  store i64 97, ptr %t279
  %r280 = load i64, ptr %t279
  %r281 = call i64 @rt_err(i64 %r280)
  store i64 %r281, ptr %t282
  store i64 116, ptr %t283
  %r284 = load i64, ptr %t283
  %r285 = call i64 @rt_err(i64 %r284)
  store i64 %r285, ptr %t286
  store i64 105, ptr %t287
  %r288 = load i64, ptr %t287
  %r289 = call i64 @rt_err(i64 %r288)
  store i64 %r289, ptr %t290
  store i64 111, ptr %t291
  %r292 = load i64, ptr %t291
  %r293 = call i64 @rt_err(i64 %r292)
  store i64 %r293, ptr %t294
  store i64 110, ptr %t295
  %r296 = load i64, ptr %t295
  %r297 = call i64 @rt_err(i64 %r296)
  store i64 %r297, ptr %t298
  store i64 32, ptr %t299
  %r300 = load i64, ptr %t299
  %r301 = call i64 @rt_err(i64 %r300)
  store i64 %r301, ptr %t302
  store i64 102, ptr %t303
  %r304 = load i64, ptr %t303
  %r305 = call i64 @rt_err(i64 %r304)
  store i64 %r305, ptr %t306
  store i64 97, ptr %t307
  %r308 = load i64, ptr %t307
  %r309 = call i64 @rt_err(i64 %r308)
  store i64 %r309, ptr %t310
  store i64 105, ptr %t311
  %r312 = load i64, ptr %t311
  %r313 = call i64 @rt_err(i64 %r312)
  store i64 %r313, ptr %t314
  store i64 108, ptr %t315
  %r316 = load i64, ptr %t315
  %r317 = call i64 @rt_err(i64 %r316)
  store i64 %r317, ptr %t318
  store i64 101, ptr %t319
  %r320 = load i64, ptr %t319
  %r321 = call i64 @rt_err(i64 %r320)
  store i64 %r321, ptr %t322
  store i64 100, ptr %t323
  %r324 = load i64, ptr %t323
  %r325 = call i64 @rt_err(i64 %r324)
  store i64 %r325, ptr %t326
  ret i64 0
}
define i64 @rt_m_str_range() {
entry:
  %t327 = alloca i64
  %t330 = alloca i64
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
  store i64 115, ptr %t327
  %r328 = load i64, ptr %t327
  %r329 = call i64 @rt_err(i64 %r328)
  store i64 %r329, ptr %t330
  store i64 116, ptr %t331
  %r332 = load i64, ptr %t331
  %r333 = call i64 @rt_err(i64 %r332)
  store i64 %r333, ptr %t334
  store i64 114, ptr %t335
  %r336 = load i64, ptr %t335
  %r337 = call i64 @rt_err(i64 %r336)
  store i64 %r337, ptr %t338
  store i64 105, ptr %t339
  %r340 = load i64, ptr %t339
  %r341 = call i64 @rt_err(i64 %r340)
  store i64 %r341, ptr %t342
  store i64 110, ptr %t343
  %r344 = load i64, ptr %t343
  %r345 = call i64 @rt_err(i64 %r344)
  store i64 %r345, ptr %t346
  store i64 103, ptr %t347
  %r348 = load i64, ptr %t347
  %r349 = call i64 @rt_err(i64 %r348)
  store i64 %r349, ptr %t350
  store i64 32, ptr %t351
  %r352 = load i64, ptr %t351
  %r353 = call i64 @rt_err(i64 %r352)
  store i64 %r353, ptr %t354
  store i64 104, ptr %t355
  %r356 = load i64, ptr %t355
  %r357 = call i64 @rt_err(i64 %r356)
  store i64 %r357, ptr %t358
  store i64 97, ptr %t359
  %r360 = load i64, ptr %t359
  %r361 = call i64 @rt_err(i64 %r360)
  store i64 %r361, ptr %t362
  store i64 110, ptr %t363
  %r364 = load i64, ptr %t363
  %r365 = call i64 @rt_err(i64 %r364)
  store i64 %r365, ptr %t366
  store i64 100, ptr %t367
  %r368 = load i64, ptr %t367
  %r369 = call i64 @rt_err(i64 %r368)
  store i64 %r369, ptr %t370
  store i64 108, ptr %t371
  %r372 = load i64, ptr %t371
  %r373 = call i64 @rt_err(i64 %r372)
  store i64 %r373, ptr %t374
  store i64 101, ptr %t375
  %r376 = load i64, ptr %t375
  %r377 = call i64 @rt_err(i64 %r376)
  store i64 %r377, ptr %t378
  store i64 32, ptr %t379
  %r380 = load i64, ptr %t379
  %r381 = call i64 @rt_err(i64 %r380)
  store i64 %r381, ptr %t382
  store i64 111, ptr %t383
  %r384 = load i64, ptr %t383
  %r385 = call i64 @rt_err(i64 %r384)
  store i64 %r385, ptr %t386
  store i64 117, ptr %t387
  %r388 = load i64, ptr %t387
  %r389 = call i64 @rt_err(i64 %r388)
  store i64 %r389, ptr %t390
  store i64 116, ptr %t391
  %r392 = load i64, ptr %t391
  %r393 = call i64 @rt_err(i64 %r392)
  store i64 %r393, ptr %t394
  store i64 32, ptr %t395
  %r396 = load i64, ptr %t395
  %r397 = call i64 @rt_err(i64 %r396)
  store i64 %r397, ptr %t398
  store i64 111, ptr %t399
  %r400 = load i64, ptr %t399
  %r401 = call i64 @rt_err(i64 %r400)
  store i64 %r401, ptr %t402
  store i64 102, ptr %t403
  %r404 = load i64, ptr %t403
  %r405 = call i64 @rt_err(i64 %r404)
  store i64 %r405, ptr %t406
  store i64 32, ptr %t407
  %r408 = load i64, ptr %t407
  %r409 = call i64 @rt_err(i64 %r408)
  store i64 %r409, ptr %t410
  store i64 114, ptr %t411
  %r412 = load i64, ptr %t411
  %r413 = call i64 @rt_err(i64 %r412)
  store i64 %r413, ptr %t414
  store i64 97, ptr %t415
  %r416 = load i64, ptr %t415
  %r417 = call i64 @rt_err(i64 %r416)
  store i64 %r417, ptr %t418
  store i64 110, ptr %t419
  %r420 = load i64, ptr %t419
  %r421 = call i64 @rt_err(i64 %r420)
  store i64 %r421, ptr %t422
  store i64 103, ptr %t423
  %r424 = load i64, ptr %t423
  %r425 = call i64 @rt_err(i64 %r424)
  store i64 %r425, ptr %t426
  store i64 101, ptr %t427
  %r428 = load i64, ptr %t427
  %r429 = call i64 @rt_err(i64 %r428)
  store i64 %r429, ptr %t430
  ret i64 0
}
define i64 @rt_m_str_freed() {
entry:
  %t431 = alloca i64
  %t434 = alloca i64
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
  store i64 117, ptr %t431
  %r432 = load i64, ptr %t431
  %r433 = call i64 @rt_err(i64 %r432)
  store i64 %r433, ptr %t434
  store i64 115, ptr %t435
  %r436 = load i64, ptr %t435
  %r437 = call i64 @rt_err(i64 %r436)
  store i64 %r437, ptr %t438
  store i64 101, ptr %t439
  %r440 = load i64, ptr %t439
  %r441 = call i64 @rt_err(i64 %r440)
  store i64 %r441, ptr %t442
  store i64 32, ptr %t443
  %r444 = load i64, ptr %t443
  %r445 = call i64 @rt_err(i64 %r444)
  store i64 %r445, ptr %t446
  store i64 111, ptr %t447
  %r448 = load i64, ptr %t447
  %r449 = call i64 @rt_err(i64 %r448)
  store i64 %r449, ptr %t450
  store i64 102, ptr %t451
  %r452 = load i64, ptr %t451
  %r453 = call i64 @rt_err(i64 %r452)
  store i64 %r453, ptr %t454
  store i64 32, ptr %t455
  %r456 = load i64, ptr %t455
  %r457 = call i64 @rt_err(i64 %r456)
  store i64 %r457, ptr %t458
  store i64 97, ptr %t459
  %r460 = load i64, ptr %t459
  %r461 = call i64 @rt_err(i64 %r460)
  store i64 %r461, ptr %t462
  store i64 32, ptr %t463
  %r464 = load i64, ptr %t463
  %r465 = call i64 @rt_err(i64 %r464)
  store i64 %r465, ptr %t466
  store i64 102, ptr %t467
  %r468 = load i64, ptr %t467
  %r469 = call i64 @rt_err(i64 %r468)
  store i64 %r469, ptr %t470
  store i64 114, ptr %t471
  %r472 = load i64, ptr %t471
  %r473 = call i64 @rt_err(i64 %r472)
  store i64 %r473, ptr %t474
  store i64 101, ptr %t475
  %r476 = load i64, ptr %t475
  %r477 = call i64 @rt_err(i64 %r476)
  store i64 %r477, ptr %t478
  store i64 101, ptr %t479
  %r480 = load i64, ptr %t479
  %r481 = call i64 @rt_err(i64 %r480)
  store i64 %r481, ptr %t482
  store i64 100, ptr %t483
  %r484 = load i64, ptr %t483
  %r485 = call i64 @rt_err(i64 %r484)
  store i64 %r485, ptr %t486
  store i64 32, ptr %t487
  %r488 = load i64, ptr %t487
  %r489 = call i64 @rt_err(i64 %r488)
  store i64 %r489, ptr %t490
  store i64 83, ptr %t491
  %r492 = load i64, ptr %t491
  %r493 = call i64 @rt_err(i64 %r492)
  store i64 %r493, ptr %t494
  store i64 116, ptr %t495
  %r496 = load i64, ptr %t495
  %r497 = call i64 @rt_err(i64 %r496)
  store i64 %r497, ptr %t498
  store i64 114, ptr %t499
  %r500 = load i64, ptr %t499
  %r501 = call i64 @rt_err(i64 %r500)
  store i64 %r501, ptr %t502
  store i64 105, ptr %t503
  %r504 = load i64, ptr %t503
  %r505 = call i64 @rt_err(i64 %r504)
  store i64 %r505, ptr %t506
  store i64 110, ptr %t507
  %r508 = load i64, ptr %t507
  %r509 = call i64 @rt_err(i64 %r508)
  store i64 %r509, ptr %t510
  store i64 103, ptr %t511
  %r512 = load i64, ptr %t511
  %r513 = call i64 @rt_err(i64 %r512)
  store i64 %r513, ptr %t514
  ret i64 0
}
define i64 @rt_m_drop_hook() {
entry:
  %t515 = alloca i64
  %t518 = alloca i64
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
  store i64 109, ptr %t515
  %r516 = load i64, ptr %t515
  %r517 = call i64 @rt_err(i64 %r516)
  store i64 %r517, ptr %t518
  store i64 105, ptr %t519
  %r520 = load i64, ptr %t519
  %r521 = call i64 @rt_err(i64 %r520)
  store i64 %r521, ptr %t522
  store i64 115, ptr %t523
  %r524 = load i64, ptr %t523
  %r525 = call i64 @rt_err(i64 %r524)
  store i64 %r525, ptr %t526
  store i64 115, ptr %t527
  %r528 = load i64, ptr %t527
  %r529 = call i64 @rt_err(i64 %r528)
  store i64 %r529, ptr %t530
  store i64 105, ptr %t531
  %r532 = load i64, ptr %t531
  %r533 = call i64 @rt_err(i64 %r532)
  store i64 %r533, ptr %t534
  store i64 110, ptr %t535
  %r536 = load i64, ptr %t535
  %r537 = call i64 @rt_err(i64 %r536)
  store i64 %r537, ptr %t538
  store i64 103, ptr %t539
  %r540 = load i64, ptr %t539
  %r541 = call i64 @rt_err(i64 %r540)
  store i64 %r541, ptr %t542
  store i64 32, ptr %t543
  %r544 = load i64, ptr %t543
  %r545 = call i64 @rt_err(i64 %r544)
  store i64 %r545, ptr %t546
  store i64 100, ptr %t547
  %r548 = load i64, ptr %t547
  %r549 = call i64 @rt_err(i64 %r548)
  store i64 %r549, ptr %t550
  store i64 114, ptr %t551
  %r552 = load i64, ptr %t551
  %r553 = call i64 @rt_err(i64 %r552)
  store i64 %r553, ptr %t554
  store i64 111, ptr %t555
  %r556 = load i64, ptr %t555
  %r557 = call i64 @rt_err(i64 %r556)
  store i64 %r557, ptr %t558
  store i64 112, ptr %t559
  %r560 = load i64, ptr %t559
  %r561 = call i64 @rt_err(i64 %r560)
  store i64 %r561, ptr %t562
  store i64 32, ptr %t563
  %r564 = load i64, ptr %t563
  %r565 = call i64 @rt_err(i64 %r564)
  store i64 %r565, ptr %t566
  store i64 104, ptr %t567
  %r568 = load i64, ptr %t567
  %r569 = call i64 @rt_err(i64 %r568)
  store i64 %r569, ptr %t570
  store i64 111, ptr %t571
  %r572 = load i64, ptr %t571
  %r573 = call i64 @rt_err(i64 %r572)
  store i64 %r573, ptr %t574
  store i64 111, ptr %t575
  %r576 = load i64, ptr %t575
  %r577 = call i64 @rt_err(i64 %r576)
  store i64 %r577, ptr %t578
  store i64 107, ptr %t579
  %r580 = load i64, ptr %t579
  %r581 = call i64 @rt_err(i64 %r580)
  store i64 %r581, ptr %t582
  ret i64 0
}
define i64 @rt_m_copy_hook() {
entry:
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
  store i64 109, ptr %t583
  %r584 = load i64, ptr %t583
  %r585 = call i64 @rt_err(i64 %r584)
  store i64 %r585, ptr %t586
  store i64 105, ptr %t587
  %r588 = load i64, ptr %t587
  %r589 = call i64 @rt_err(i64 %r588)
  store i64 %r589, ptr %t590
  store i64 115, ptr %t591
  %r592 = load i64, ptr %t591
  %r593 = call i64 @rt_err(i64 %r592)
  store i64 %r593, ptr %t594
  store i64 115, ptr %t595
  %r596 = load i64, ptr %t595
  %r597 = call i64 @rt_err(i64 %r596)
  store i64 %r597, ptr %t598
  store i64 105, ptr %t599
  %r600 = load i64, ptr %t599
  %r601 = call i64 @rt_err(i64 %r600)
  store i64 %r601, ptr %t602
  store i64 110, ptr %t603
  %r604 = load i64, ptr %t603
  %r605 = call i64 @rt_err(i64 %r604)
  store i64 %r605, ptr %t606
  store i64 103, ptr %t607
  %r608 = load i64, ptr %t607
  %r609 = call i64 @rt_err(i64 %r608)
  store i64 %r609, ptr %t610
  store i64 32, ptr %t611
  %r612 = load i64, ptr %t611
  %r613 = call i64 @rt_err(i64 %r612)
  store i64 %r613, ptr %t614
  store i64 99, ptr %t615
  %r616 = load i64, ptr %t615
  %r617 = call i64 @rt_err(i64 %r616)
  store i64 %r617, ptr %t618
  store i64 111, ptr %t619
  %r620 = load i64, ptr %t619
  %r621 = call i64 @rt_err(i64 %r620)
  store i64 %r621, ptr %t622
  store i64 112, ptr %t623
  %r624 = load i64, ptr %t623
  %r625 = call i64 @rt_err(i64 %r624)
  store i64 %r625, ptr %t626
  store i64 121, ptr %t627
  %r628 = load i64, ptr %t627
  %r629 = call i64 @rt_err(i64 %r628)
  store i64 %r629, ptr %t630
  store i64 32, ptr %t631
  %r632 = load i64, ptr %t631
  %r633 = call i64 @rt_err(i64 %r632)
  store i64 %r633, ptr %t634
  store i64 104, ptr %t635
  %r636 = load i64, ptr %t635
  %r637 = call i64 @rt_err(i64 %r636)
  store i64 %r637, ptr %t638
  store i64 111, ptr %t639
  %r640 = load i64, ptr %t639
  %r641 = call i64 @rt_err(i64 %r640)
  store i64 %r641, ptr %t642
  store i64 111, ptr %t643
  %r644 = load i64, ptr %t643
  %r645 = call i64 @rt_err(i64 %r644)
  store i64 %r645, ptr %t646
  store i64 107, ptr %t647
  %r648 = load i64, ptr %t647
  %r649 = call i64 @rt_err(i64 %r648)
  store i64 %r649, ptr %t650
  ret i64 0
}
define i64 @rt_m_vec_index() {
entry:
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
  store i64 118, ptr %t651
  %r652 = load i64, ptr %t651
  %r653 = call i64 @rt_err(i64 %r652)
  store i64 %r653, ptr %t654
  store i64 101, ptr %t655
  %r656 = load i64, ptr %t655
  %r657 = call i64 @rt_err(i64 %r656)
  store i64 %r657, ptr %t658
  store i64 99, ptr %t659
  %r660 = load i64, ptr %t659
  %r661 = call i64 @rt_err(i64 %r660)
  store i64 %r661, ptr %t662
  store i64 32, ptr %t663
  %r664 = load i64, ptr %t663
  %r665 = call i64 @rt_err(i64 %r664)
  store i64 %r665, ptr %t666
  store i64 105, ptr %t667
  %r668 = load i64, ptr %t667
  %r669 = call i64 @rt_err(i64 %r668)
  store i64 %r669, ptr %t670
  store i64 110, ptr %t671
  %r672 = load i64, ptr %t671
  %r673 = call i64 @rt_err(i64 %r672)
  store i64 %r673, ptr %t674
  store i64 100, ptr %t675
  %r676 = load i64, ptr %t675
  %r677 = call i64 @rt_err(i64 %r676)
  store i64 %r677, ptr %t678
  store i64 101, ptr %t679
  %r680 = load i64, ptr %t679
  %r681 = call i64 @rt_err(i64 %r680)
  store i64 %r681, ptr %t682
  store i64 120, ptr %t683
  %r684 = load i64, ptr %t683
  %r685 = call i64 @rt_err(i64 %r684)
  store i64 %r685, ptr %t686
  store i64 32, ptr %t687
  %r688 = load i64, ptr %t687
  %r689 = call i64 @rt_err(i64 %r688)
  store i64 %r689, ptr %t690
  store i64 111, ptr %t691
  %r692 = load i64, ptr %t691
  %r693 = call i64 @rt_err(i64 %r692)
  store i64 %r693, ptr %t694
  store i64 117, ptr %t695
  %r696 = load i64, ptr %t695
  %r697 = call i64 @rt_err(i64 %r696)
  store i64 %r697, ptr %t698
  store i64 116, ptr %t699
  %r700 = load i64, ptr %t699
  %r701 = call i64 @rt_err(i64 %r700)
  store i64 %r701, ptr %t702
  store i64 32, ptr %t703
  %r704 = load i64, ptr %t703
  %r705 = call i64 @rt_err(i64 %r704)
  store i64 %r705, ptr %t706
  store i64 111, ptr %t707
  %r708 = load i64, ptr %t707
  %r709 = call i64 @rt_err(i64 %r708)
  store i64 %r709, ptr %t710
  store i64 102, ptr %t711
  %r712 = load i64, ptr %t711
  %r713 = call i64 @rt_err(i64 %r712)
  store i64 %r713, ptr %t714
  store i64 32, ptr %t715
  %r716 = load i64, ptr %t715
  %r717 = call i64 @rt_err(i64 %r716)
  store i64 %r717, ptr %t718
  store i64 114, ptr %t719
  %r720 = load i64, ptr %t719
  %r721 = call i64 @rt_err(i64 %r720)
  store i64 %r721, ptr %t722
  store i64 97, ptr %t723
  %r724 = load i64, ptr %t723
  %r725 = call i64 @rt_err(i64 %r724)
  store i64 %r725, ptr %t726
  store i64 110, ptr %t727
  %r728 = load i64, ptr %t727
  %r729 = call i64 @rt_err(i64 %r728)
  store i64 %r729, ptr %t730
  store i64 103, ptr %t731
  %r732 = load i64, ptr %t731
  %r733 = call i64 @rt_err(i64 %r732)
  store i64 %r733, ptr %t734
  store i64 101, ptr %t735
  %r736 = load i64, ptr %t735
  %r737 = call i64 @rt_err(i64 %r736)
  store i64 %r737, ptr %t738
  ret i64 0
}
define i64 @rt_m_pop() {
entry:
  %t739 = alloca i64
  %t742 = alloca i64
  %t743 = alloca i64
  %t746 = alloca i64
  %t747 = alloca i64
  %t750 = alloca i64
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
  %t819 = alloca i64
  %t822 = alloca i64
  store i64 112, ptr %t739
  %r740 = load i64, ptr %t739
  %r741 = call i64 @rt_err(i64 %r740)
  store i64 %r741, ptr %t742
  store i64 111, ptr %t743
  %r744 = load i64, ptr %t743
  %r745 = call i64 @rt_err(i64 %r744)
  store i64 %r745, ptr %t746
  store i64 112, ptr %t747
  %r748 = load i64, ptr %t747
  %r749 = call i64 @rt_err(i64 %r748)
  store i64 %r749, ptr %t750
  store i64 32, ptr %t751
  %r752 = load i64, ptr %t751
  %r753 = call i64 @rt_err(i64 %r752)
  store i64 %r753, ptr %t754
  store i64 102, ptr %t755
  %r756 = load i64, ptr %t755
  %r757 = call i64 @rt_err(i64 %r756)
  store i64 %r757, ptr %t758
  store i64 114, ptr %t759
  %r760 = load i64, ptr %t759
  %r761 = call i64 @rt_err(i64 %r760)
  store i64 %r761, ptr %t762
  store i64 111, ptr %t763
  %r764 = load i64, ptr %t763
  %r765 = call i64 @rt_err(i64 %r764)
  store i64 %r765, ptr %t766
  store i64 109, ptr %t767
  %r768 = load i64, ptr %t767
  %r769 = call i64 @rt_err(i64 %r768)
  store i64 %r769, ptr %t770
  store i64 32, ptr %t771
  %r772 = load i64, ptr %t771
  %r773 = call i64 @rt_err(i64 %r772)
  store i64 %r773, ptr %t774
  store i64 101, ptr %t775
  %r776 = load i64, ptr %t775
  %r777 = call i64 @rt_err(i64 %r776)
  store i64 %r777, ptr %t778
  store i64 109, ptr %t779
  %r780 = load i64, ptr %t779
  %r781 = call i64 @rt_err(i64 %r780)
  store i64 %r781, ptr %t782
  store i64 112, ptr %t783
  %r784 = load i64, ptr %t783
  %r785 = call i64 @rt_err(i64 %r784)
  store i64 %r785, ptr %t786
  store i64 116, ptr %t787
  %r788 = load i64, ptr %t787
  %r789 = call i64 @rt_err(i64 %r788)
  store i64 %r789, ptr %t790
  store i64 121, ptr %t791
  %r792 = load i64, ptr %t791
  %r793 = call i64 @rt_err(i64 %r792)
  store i64 %r793, ptr %t794
  store i64 32, ptr %t795
  %r796 = load i64, ptr %t795
  %r797 = call i64 @rt_err(i64 %r796)
  store i64 %r797, ptr %t798
  store i64 118, ptr %t799
  %r800 = load i64, ptr %t799
  %r801 = call i64 @rt_err(i64 %r800)
  store i64 %r801, ptr %t802
  store i64 101, ptr %t803
  %r804 = load i64, ptr %t803
  %r805 = call i64 @rt_err(i64 %r804)
  store i64 %r805, ptr %t806
  store i64 99, ptr %t807
  %r808 = load i64, ptr %t807
  %r809 = call i64 @rt_err(i64 %r808)
  store i64 %r809, ptr %t810
  store i64 116, ptr %t811
  %r812 = load i64, ptr %t811
  %r813 = call i64 @rt_err(i64 %r812)
  store i64 %r813, ptr %t814
  store i64 111, ptr %t815
  %r816 = load i64, ptr %t815
  %r817 = call i64 @rt_err(i64 %r816)
  store i64 %r817, ptr %t818
  store i64 114, ptr %t819
  %r820 = load i64, ptr %t819
  %r821 = call i64 @rt_err(i64 %r820)
  store i64 %r821, ptr %t822
  ret i64 0
}
define i64 @rt_m_slice() {
entry:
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
  store i64 115, ptr %t823
  %r824 = load i64, ptr %t823
  %r825 = call i64 @rt_err(i64 %r824)
  store i64 %r825, ptr %t826
  store i64 108, ptr %t827
  %r828 = load i64, ptr %t827
  %r829 = call i64 @rt_err(i64 %r828)
  store i64 %r829, ptr %t830
  store i64 105, ptr %t831
  %r832 = load i64, ptr %t831
  %r833 = call i64 @rt_err(i64 %r832)
  store i64 %r833, ptr %t834
  store i64 99, ptr %t835
  %r836 = load i64, ptr %t835
  %r837 = call i64 @rt_err(i64 %r836)
  store i64 %r837, ptr %t838
  store i64 101, ptr %t839
  %r840 = load i64, ptr %t839
  %r841 = call i64 @rt_err(i64 %r840)
  store i64 %r841, ptr %t842
  store i64 32, ptr %t843
  %r844 = load i64, ptr %t843
  %r845 = call i64 @rt_err(i64 %r844)
  store i64 %r845, ptr %t846
  store i64 111, ptr %t847
  %r848 = load i64, ptr %t847
  %r849 = call i64 @rt_err(i64 %r848)
  store i64 %r849, ptr %t850
  store i64 117, ptr %t851
  %r852 = load i64, ptr %t851
  %r853 = call i64 @rt_err(i64 %r852)
  store i64 %r853, ptr %t854
  store i64 116, ptr %t855
  %r856 = load i64, ptr %t855
  %r857 = call i64 @rt_err(i64 %r856)
  store i64 %r857, ptr %t858
  store i64 32, ptr %t859
  %r860 = load i64, ptr %t859
  %r861 = call i64 @rt_err(i64 %r860)
  store i64 %r861, ptr %t862
  store i64 111, ptr %t863
  %r864 = load i64, ptr %t863
  %r865 = call i64 @rt_err(i64 %r864)
  store i64 %r865, ptr %t866
  store i64 102, ptr %t867
  %r868 = load i64, ptr %t867
  %r869 = call i64 @rt_err(i64 %r868)
  store i64 %r869, ptr %t870
  store i64 32, ptr %t871
  %r872 = load i64, ptr %t871
  %r873 = call i64 @rt_err(i64 %r872)
  store i64 %r873, ptr %t874
  store i64 98, ptr %t875
  %r876 = load i64, ptr %t875
  %r877 = call i64 @rt_err(i64 %r876)
  store i64 %r877, ptr %t878
  store i64 111, ptr %t879
  %r880 = load i64, ptr %t879
  %r881 = call i64 @rt_err(i64 %r880)
  store i64 %r881, ptr %t882
  store i64 117, ptr %t883
  %r884 = load i64, ptr %t883
  %r885 = call i64 @rt_err(i64 %r884)
  store i64 %r885, ptr %t886
  store i64 110, ptr %t887
  %r888 = load i64, ptr %t887
  %r889 = call i64 @rt_err(i64 %r888)
  store i64 %r889, ptr %t890
  store i64 100, ptr %t891
  %r892 = load i64, ptr %t891
  %r893 = call i64 @rt_err(i64 %r892)
  store i64 %r893, ptr %t894
  store i64 115, ptr %t895
  %r896 = load i64, ptr %t895
  %r897 = call i64 @rt_err(i64 %r896)
  store i64 %r897, ptr %t898
  ret i64 0
}
define i64 @rt_m_prefix() {
entry:
  call void @tr_panic_prefix()
  ret i64 0
}
define i64 @rt_m_stats_a() {
entry:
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
  store i64 116, ptr %t899
  %r900 = load i64, ptr %t899
  %r901 = call i64 @rt_err(i64 %r900)
  store i64 %r901, ptr %t902
  store i64 114, ptr %t903
  %r904 = load i64, ptr %t903
  %r905 = call i64 @rt_err(i64 %r904)
  store i64 %r905, ptr %t906
  store i64 97, ptr %t907
  %r908 = load i64, ptr %t907
  %r909 = call i64 @rt_err(i64 %r908)
  store i64 %r909, ptr %t910
  store i64 105, ptr %t911
  %r912 = load i64, ptr %t911
  %r913 = call i64 @rt_err(i64 %r912)
  store i64 %r913, ptr %t914
  store i64 110, ptr %t915
  %r916 = load i64, ptr %t915
  %r917 = call i64 @rt_err(i64 %r916)
  store i64 %r917, ptr %t918
  store i64 45, ptr %t919
  %r920 = load i64, ptr %t919
  %r921 = call i64 @rt_err(i64 %r920)
  store i64 %r921, ptr %t922
  store i64 115, ptr %t923
  %r924 = load i64, ptr %t923
  %r925 = call i64 @rt_err(i64 %r924)
  store i64 %r925, ptr %t926
  store i64 116, ptr %t927
  %r928 = load i64, ptr %t927
  %r929 = call i64 @rt_err(i64 %r928)
  store i64 %r929, ptr %t930
  store i64 97, ptr %t931
  %r932 = load i64, ptr %t931
  %r933 = call i64 @rt_err(i64 %r932)
  store i64 %r933, ptr %t934
  store i64 116, ptr %t935
  %r936 = load i64, ptr %t935
  %r937 = call i64 @rt_err(i64 %r936)
  store i64 %r937, ptr %t938
  store i64 115, ptr %t939
  %r940 = load i64, ptr %t939
  %r941 = call i64 @rt_err(i64 %r940)
  store i64 %r941, ptr %t942
  store i64 58, ptr %t943
  %r944 = load i64, ptr %t943
  %r945 = call i64 @rt_err(i64 %r944)
  store i64 %r945, ptr %t946
  store i64 32, ptr %t947
  %r948 = load i64, ptr %t947
  %r949 = call i64 @rt_err(i64 %r948)
  store i64 %r949, ptr %t950
  store i64 108, ptr %t951
  %r952 = load i64, ptr %t951
  %r953 = call i64 @rt_err(i64 %r952)
  store i64 %r953, ptr %t954
  store i64 105, ptr %t955
  %r956 = load i64, ptr %t955
  %r957 = call i64 @rt_err(i64 %r956)
  store i64 %r957, ptr %t958
  store i64 118, ptr %t959
  %r960 = load i64, ptr %t959
  %r961 = call i64 @rt_err(i64 %r960)
  store i64 %r961, ptr %t962
  store i64 101, ptr %t963
  %r964 = load i64, ptr %t963
  %r965 = call i64 @rt_err(i64 %r964)
  store i64 %r965, ptr %t966
  store i64 32, ptr %t967
  %r968 = load i64, ptr %t967
  %r969 = call i64 @rt_err(i64 %r968)
  store i64 %r969, ptr %t970
  store i64 115, ptr %t971
  %r972 = load i64, ptr %t971
  %r973 = call i64 @rt_err(i64 %r972)
  store i64 %r973, ptr %t974
  store i64 116, ptr %t975
  %r976 = load i64, ptr %t975
  %r977 = call i64 @rt_err(i64 %r976)
  store i64 %r977, ptr %t978
  store i64 114, ptr %t979
  %r980 = load i64, ptr %t979
  %r981 = call i64 @rt_err(i64 %r980)
  store i64 %r981, ptr %t982
  store i64 105, ptr %t983
  %r984 = load i64, ptr %t983
  %r985 = call i64 @rt_err(i64 %r984)
  store i64 %r985, ptr %t986
  store i64 110, ptr %t987
  %r988 = load i64, ptr %t987
  %r989 = call i64 @rt_err(i64 %r988)
  store i64 %r989, ptr %t990
  store i64 103, ptr %t991
  %r992 = load i64, ptr %t991
  %r993 = call i64 @rt_err(i64 %r992)
  store i64 %r993, ptr %t994
  store i64 115, ptr %t995
  %r996 = load i64, ptr %t995
  %r997 = call i64 @rt_err(i64 %r996)
  store i64 %r997, ptr %t998
  store i64 61, ptr %t999
  %r1000 = load i64, ptr %t999
  %r1001 = call i64 @rt_err(i64 %r1000)
  store i64 %r1001, ptr %t1002
  ret i64 0
}
define i64 @rt_m_stats_b() {
entry:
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
  store i64 32, ptr %t1003
  %r1004 = load i64, ptr %t1003
  %r1005 = call i64 @rt_err(i64 %r1004)
  store i64 %r1005, ptr %t1006
  store i64 118, ptr %t1007
  %r1008 = load i64, ptr %t1007
  %r1009 = call i64 @rt_err(i64 %r1008)
  store i64 %r1009, ptr %t1010
  store i64 101, ptr %t1011
  %r1012 = load i64, ptr %t1011
  %r1013 = call i64 @rt_err(i64 %r1012)
  store i64 %r1013, ptr %t1014
  store i64 99, ptr %t1015
  %r1016 = load i64, ptr %t1015
  %r1017 = call i64 @rt_err(i64 %r1016)
  store i64 %r1017, ptr %t1018
  store i64 115, ptr %t1019
  %r1020 = load i64, ptr %t1019
  %r1021 = call i64 @rt_err(i64 %r1020)
  store i64 %r1021, ptr %t1022
  store i64 61, ptr %t1023
  %r1024 = load i64, ptr %t1023
  %r1025 = call i64 @rt_err(i64 %r1024)
  store i64 %r1025, ptr %t1026
  ret i64 0
}
define i64 @rt_m_stats_c() {
entry:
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
  %t1047 = alloca i64
  %t1050 = alloca i64
  %t1051 = alloca i64
  %t1054 = alloca i64
  store i64 32, ptr %t1027
  %r1028 = load i64, ptr %t1027
  %r1029 = call i64 @rt_err(i64 %r1028)
  store i64 %r1029, ptr %t1030
  store i64 98, ptr %t1031
  %r1032 = load i64, ptr %t1031
  %r1033 = call i64 @rt_err(i64 %r1032)
  store i64 %r1033, ptr %t1034
  store i64 111, ptr %t1035
  %r1036 = load i64, ptr %t1035
  %r1037 = call i64 @rt_err(i64 %r1036)
  store i64 %r1037, ptr %t1038
  store i64 120, ptr %t1039
  %r1040 = load i64, ptr %t1039
  %r1041 = call i64 @rt_err(i64 %r1040)
  store i64 %r1041, ptr %t1042
  store i64 101, ptr %t1043
  %r1044 = load i64, ptr %t1043
  %r1045 = call i64 @rt_err(i64 %r1044)
  store i64 %r1045, ptr %t1046
  store i64 115, ptr %t1047
  %r1048 = load i64, ptr %t1047
  %r1049 = call i64 @rt_err(i64 %r1048)
  store i64 %r1049, ptr %t1050
  store i64 61, ptr %t1051
  %r1052 = load i64, ptr %t1051
  %r1053 = call i64 @rt_err(i64 %r1052)
  store i64 %r1053, ptr %t1054
  ret i64 0
}
define i64 @rt_m_stats_d() {
entry:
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
  store i64 32, ptr %t1055
  %r1056 = load i64, ptr %t1055
  %r1057 = call i64 @rt_err(i64 %r1056)
  store i64 %r1057, ptr %t1058
  store i64 104, ptr %t1059
  %r1060 = load i64, ptr %t1059
  %r1061 = call i64 @rt_err(i64 %r1060)
  store i64 %r1061, ptr %t1062
  store i64 105, ptr %t1063
  %r1064 = load i64, ptr %t1063
  %r1065 = call i64 @rt_err(i64 %r1064)
  store i64 %r1065, ptr %t1066
  store i64 103, ptr %t1067
  %r1068 = load i64, ptr %t1067
  %r1069 = call i64 @rt_err(i64 %r1068)
  store i64 %r1069, ptr %t1070
  store i64 104, ptr %t1071
  %r1072 = load i64, ptr %t1071
  %r1073 = call i64 @rt_err(i64 %r1072)
  store i64 %r1073, ptr %t1074
  store i64 32, ptr %t1075
  %r1076 = load i64, ptr %t1075
  %r1077 = call i64 @rt_err(i64 %r1076)
  store i64 %r1077, ptr %t1078
  store i64 115, ptr %t1079
  %r1080 = load i64, ptr %t1079
  %r1081 = call i64 @rt_err(i64 %r1080)
  store i64 %r1081, ptr %t1082
  store i64 116, ptr %t1083
  %r1084 = load i64, ptr %t1083
  %r1085 = call i64 @rt_err(i64 %r1084)
  store i64 %r1085, ptr %t1086
  store i64 114, ptr %t1087
  %r1088 = load i64, ptr %t1087
  %r1089 = call i64 @rt_err(i64 %r1088)
  store i64 %r1089, ptr %t1090
  store i64 105, ptr %t1091
  %r1092 = load i64, ptr %t1091
  %r1093 = call i64 @rt_err(i64 %r1092)
  store i64 %r1093, ptr %t1094
  store i64 110, ptr %t1095
  %r1096 = load i64, ptr %t1095
  %r1097 = call i64 @rt_err(i64 %r1096)
  store i64 %r1097, ptr %t1098
  store i64 103, ptr %t1099
  %r1100 = load i64, ptr %t1099
  %r1101 = call i64 @rt_err(i64 %r1100)
  store i64 %r1101, ptr %t1102
  store i64 115, ptr %t1103
  %r1104 = load i64, ptr %t1103
  %r1105 = call i64 @rt_err(i64 %r1104)
  store i64 %r1105, ptr %t1106
  store i64 61, ptr %t1107
  %r1108 = load i64, ptr %t1107
  %r1109 = call i64 @rt_err(i64 %r1108)
  store i64 %r1109, ptr %t1110
  ret i64 0
}
define i64 @rt_err_cstr(i64 %a68) {
entry:
  %t1111 = alloca i64
  %t1113 = alloca i64
  %t1115 = alloca i64
  %t1119 = alloca i64
  %t1122 = alloca i64
  %t1124 = alloca i64
  %t1126 = alloca i64
  %t1127 = alloca i64
  %t1132 = alloca i64
  %t1135 = alloca i64
  %t1141 = alloca i64
  %t1144 = alloca i64
  %t1145 = alloca i64
  %t1149 = alloca i64
  store i64 %a68, ptr %t1111
  %r1112 = load i64, ptr %t1111
  store i64 %r1112, ptr %t1113
  %r1114 = load i64, ptr %t1113
  store i64 %r1114, ptr %t1115
  br label %L1116
L1116:
  %r1118 = load i64, ptr %t1115
  store i64 %r1118, ptr %t1119
  %r1120 = load i64, ptr %t1119
  %r1121 = call i64 @rt_peek8(i64 %r1120)
  store i64 %r1121, ptr %t1122
  %r1123 = load i64, ptr %t1122
  store i64 %r1123, ptr %t1124
  %r1125 = load i64, ptr %t1124
  store i64 %r1125, ptr %t1126
  store i64 0, ptr %t1127
  %r1128 = load i64, ptr %t1126
  %r1129 = load i64, ptr %t1127
  %r1130 = icmp eq i64 %r1128, %r1129
  %r1131 = zext i1 %r1130 to i64
  store i64 %r1131, ptr %t1132
  %r1133 = load i64, ptr %t1132
  %r1134 = icmp ne i64 %r1133, 0
  store i64 zeroinitializer, ptr %t1135
  br i1 %r1134, label %L1136, label %L1138
L1136:
  br label %L1117
L1139:
  store i64 0, ptr %t1135
  br label %L1138
L1138:
  %r1140 = load i64, ptr %t1124
  store i64 %r1140, ptr %t1141
  %r1142 = load i64, ptr %t1141
  %r1143 = call i64 @rt_err(i64 %r1142)
  store i64 %r1143, ptr %t1144
  store i64 1, ptr %t1145
  %r1146 = load i64, ptr %t1115
  %r1147 = load i64, ptr %t1145
  %r1148 = call i64 @rt_wadd(i64 %r1146, i64 %r1147, i64 7)
  store i64 %r1148, ptr %t1149
  %r1150 = load i64, ptr %t1149
  store i64 %r1150, ptr %t1115
  br label %L1116
L1117:
  ret i64 0
}
define i64 @rt_err_int(i64 %a69) {
entry:
  %t1151 = alloca i64
  %t1153 = alloca i64
  %t1154 = alloca i64
  %t1159 = alloca i64
  %t1166 = alloca i64
  %t1169 = alloca i64
  %t1171 = alloca i64
  %t1172 = alloca i64
  %t1177 = alloca i64
  %t1185 = alloca i64
  %t1186 = alloca i64
  %t1190 = alloca i64
  %t1193 = alloca i64
  %t1180 = alloca i64
  %t1194 = alloca i64
  %t1196 = alloca i64
  %t1197 = alloca i64
  %t1201 = alloca i64
  %t1205 = alloca i64
  %t1208 = alloca i64
  %t1162 = alloca i64
  %t1211 = alloca i64
  %t1212 = alloca i64
  %t1217 = alloca i64
  %t1225 = alloca i64
  %t1226 = alloca i64
  %t1230 = alloca i64
  %t1233 = alloca i64
  %t1220 = alloca i64
  %t1234 = alloca i64
  %t1236 = alloca i64
  %t1237 = alloca i64
  %t1241 = alloca i64
  %t1245 = alloca i64
  %t1248 = alloca i64
  store i64 %a69, ptr %t1151
  %r1152 = load i64, ptr %t1151
  store i64 %r1152, ptr %t1153
  store i64 0, ptr %t1154
  %r1155 = load i64, ptr %t1153
  %r1156 = load i64, ptr %t1154
  %r1157 = icmp slt i64 %r1155, %r1156
  %r1158 = zext i1 %r1157 to i64
  store i64 %r1158, ptr %t1159
  %r1160 = load i64, ptr %t1159
  %r1161 = icmp ne i64 %r1160, 0
  store i64 zeroinitializer, ptr %t1162
  br i1 %r1161, label %L1163, label %L1165
L1163:
  store i64 45, ptr %t1166
  %r1167 = load i64, ptr %t1166
  %r1168 = call i64 @rt_err(i64 %r1167)
  store i64 %r1168, ptr %t1169
  %r1170 = load i64, ptr %t1151
  store i64 %r1170, ptr %t1171
  store i64 -10, ptr %t1172
  %r1173 = load i64, ptr %t1171
  %r1174 = load i64, ptr %t1172
  %r1175 = icmp sle i64 %r1173, %r1174
  %r1176 = zext i1 %r1175 to i64
  store i64 %r1176, ptr %t1177
  %r1178 = load i64, ptr %t1177
  %r1179 = icmp ne i64 %r1178, 0
  store i64 zeroinitializer, ptr %t1180
  br i1 %r1179, label %L1181, label %L1183
L1181:
  %r1184 = load i64, ptr %t1151
  store i64 %r1184, ptr %t1185
  store i64 10, ptr %t1186
  %r1187 = load i64, ptr %t1185
  %r1188 = load i64, ptr %t1186
  %r1189 = call i64 @rt_wquotient(i64 %r1187, i64 %r1188, i64 7)
  store i64 %r1189, ptr %t1190
  %r1191 = load i64, ptr %t1190
  %r1192 = call i64 @rt_err_digits_neg(i64 %r1191)
  store i64 %r1192, ptr %t1193
  store i64 0, ptr %t1180
  br label %L1183
L1183:
  store i64 48, ptr %t1194
  %r1195 = load i64, ptr %t1151
  store i64 %r1195, ptr %t1196
  store i64 10, ptr %t1197
  %r1198 = load i64, ptr %t1196
  %r1199 = load i64, ptr %t1197
  %r1200 = call i64 @rt_wremainder(i64 %r1198, i64 %r1199, i64 7)
  store i64 %r1200, ptr %t1201
  %r1202 = load i64, ptr %t1194
  %r1203 = load i64, ptr %t1201
  %r1204 = call i64 @rt_wsub(i64 %r1202, i64 %r1203, i64 7)
  store i64 %r1204, ptr %t1205
  %r1206 = load i64, ptr %t1205
  %r1207 = call i64 @rt_err(i64 %r1206)
  store i64 %r1207, ptr %t1208
  ret i64 0
L1209:
  store i64 0, ptr %t1162
  br label %L1165
L1165:
  %r1210 = load i64, ptr %t1151
  store i64 %r1210, ptr %t1211
  store i64 10, ptr %t1212
  %r1213 = load i64, ptr %t1211
  %r1214 = load i64, ptr %t1212
  %r1215 = icmp sge i64 %r1213, %r1214
  %r1216 = zext i1 %r1215 to i64
  store i64 %r1216, ptr %t1217
  %r1218 = load i64, ptr %t1217
  %r1219 = icmp ne i64 %r1218, 0
  store i64 zeroinitializer, ptr %t1220
  br i1 %r1219, label %L1221, label %L1223
L1221:
  %r1224 = load i64, ptr %t1151
  store i64 %r1224, ptr %t1225
  store i64 10, ptr %t1226
  %r1227 = load i64, ptr %t1225
  %r1228 = load i64, ptr %t1226
  %r1229 = call i64 @rt_wquotient(i64 %r1227, i64 %r1228, i64 7)
  store i64 %r1229, ptr %t1230
  %r1231 = load i64, ptr %t1230
  %r1232 = call i64 @rt_err_int(i64 %r1231)
  store i64 %r1232, ptr %t1233
  store i64 0, ptr %t1220
  br label %L1223
L1223:
  store i64 48, ptr %t1234
  %r1235 = load i64, ptr %t1151
  store i64 %r1235, ptr %t1236
  store i64 10, ptr %t1237
  %r1238 = load i64, ptr %t1236
  %r1239 = load i64, ptr %t1237
  %r1240 = call i64 @rt_wremainder(i64 %r1238, i64 %r1239, i64 7)
  store i64 %r1240, ptr %t1241
  %r1242 = load i64, ptr %t1234
  %r1243 = load i64, ptr %t1241
  %r1244 = call i64 @rt_wadd(i64 %r1242, i64 %r1243, i64 7)
  store i64 %r1244, ptr %t1245
  %r1246 = load i64, ptr %t1245
  %r1247 = call i64 @rt_err(i64 %r1246)
  store i64 %r1247, ptr %t1248
  ret i64 0
}
define i64 @rt_err_digits_neg(i64 %a70) {
entry:
  %t1249 = alloca i64
  %t1251 = alloca i64
  %t1252 = alloca i64
  %t1257 = alloca i64
  %t1265 = alloca i64
  %t1266 = alloca i64
  %t1270 = alloca i64
  %t1273 = alloca i64
  %t1260 = alloca i64
  %t1274 = alloca i64
  %t1276 = alloca i64
  %t1277 = alloca i64
  %t1281 = alloca i64
  %t1285 = alloca i64
  %t1288 = alloca i64
  store i64 %a70, ptr %t1249
  %r1250 = load i64, ptr %t1249
  store i64 %r1250, ptr %t1251
  store i64 -10, ptr %t1252
  %r1253 = load i64, ptr %t1251
  %r1254 = load i64, ptr %t1252
  %r1255 = icmp sle i64 %r1253, %r1254
  %r1256 = zext i1 %r1255 to i64
  store i64 %r1256, ptr %t1257
  %r1258 = load i64, ptr %t1257
  %r1259 = icmp ne i64 %r1258, 0
  store i64 zeroinitializer, ptr %t1260
  br i1 %r1259, label %L1261, label %L1263
L1261:
  %r1264 = load i64, ptr %t1249
  store i64 %r1264, ptr %t1265
  store i64 10, ptr %t1266
  %r1267 = load i64, ptr %t1265
  %r1268 = load i64, ptr %t1266
  %r1269 = call i64 @rt_wquotient(i64 %r1267, i64 %r1268, i64 7)
  store i64 %r1269, ptr %t1270
  %r1271 = load i64, ptr %t1270
  %r1272 = call i64 @rt_err_digits_neg(i64 %r1271)
  store i64 %r1272, ptr %t1273
  store i64 0, ptr %t1260
  br label %L1263
L1263:
  store i64 48, ptr %t1274
  %r1275 = load i64, ptr %t1249
  store i64 %r1275, ptr %t1276
  store i64 10, ptr %t1277
  %r1278 = load i64, ptr %t1276
  %r1279 = load i64, ptr %t1277
  %r1280 = call i64 @rt_wremainder(i64 %r1278, i64 %r1279, i64 7)
  store i64 %r1280, ptr %t1281
  %r1282 = load i64, ptr %t1274
  %r1283 = load i64, ptr %t1281
  %r1284 = call i64 @rt_wsub(i64 %r1282, i64 %r1283, i64 7)
  store i64 %r1284, ptr %t1285
  %r1286 = load i64, ptr %t1285
  %r1287 = call i64 @rt_err(i64 %r1286)
  store i64 %r1287, ptr %t1288
  ret i64 0
}
define i64 @rt_die() {
entry:
  %t1289 = alloca i64
  %t1292 = alloca i64
  %t1293 = alloca i64
  %t1296 = alloca i64
  %t1297 = alloca i64
  store i64 10, ptr %t1289
  %r1290 = load i64, ptr %t1289
  %r1291 = call i64 @rt_err(i64 %r1290)
  store i64 %r1291, ptr %t1292
  store i64 101, ptr %t1293
  %r1294 = load i64, ptr %t1293
  %r1295 = call i64 @rt_quit(i64 %r1294)
  store i64 %r1295, ptr %t1296
  store i64 0, ptr %t1297
  %r1298 = load i64, ptr %t1297
  ret i64 %r1298
}
define i64 @rt_panic_train(i64 %a71) {
entry:
  %t1299 = alloca i64
  %t1301 = alloca i64
  %t1303 = alloca i64
  %t1306 = alloca i64
  %t1308 = alloca i64
  store i64 %a71, ptr %t1299
  %r1300 = call i64 @rt_m_prefix()
  store i64 %r1300, ptr %t1301
  %r1302 = load i64, ptr %t1299
  store i64 %r1302, ptr %t1303
  %r1304 = load i64, ptr %t1303
  %r1305 = call i64 @rt_err_cstr(i64 %r1304)
  store i64 %r1305, ptr %t1306
  %r1307 = call i64 @rt_die()
  store i64 %r1307, ptr %t1308
  %r1309 = load i64, ptr %t1308
  ret i64 %r1309
}
define i64 @rt_demand(i64 %a72,i64 %a73) {
entry:
  %t1310 = alloca i64
  %t1311 = alloca i64
  %t1313 = alloca i64
  %t1314 = alloca i64
  %t1319 = alloca i64
  %t1326 = alloca i64
  %t1322 = alloca i64
  %t1330 = alloca i64
  %t1333 = alloca i64
  store i64 %a72, ptr %t1310
  store i64 %a73, ptr %t1311
  %r1312 = load i64, ptr %t1310
  store i64 %r1312, ptr %t1313
  store i64 0, ptr %t1314
  %r1315 = load i64, ptr %t1313
  %r1316 = load i64, ptr %t1314
  %r1317 = icmp ne i64 %r1315, %r1316
  %r1318 = zext i1 %r1317 to i64
  store i64 %r1318, ptr %t1319
  %r1320 = load i64, ptr %t1319
  %r1321 = icmp ne i64 %r1320, 0
  store i64 zeroinitializer, ptr %t1322
  br i1 %r1321, label %L1323, label %L1325
L1323:
  store i64 0, ptr %t1326
  %r1327 = load i64, ptr %t1326
  ret i64 %r1327
L1328:
  store i64 0, ptr %t1322
  br label %L1325
L1325:
  %r1329 = load i64, ptr %t1311
  store i64 %r1329, ptr %t1330
  %r1331 = load i64, ptr %t1330
  %r1332 = call i64 @rt_panic_train(i64 %r1331)
  store i64 %r1332, ptr %t1333
  %r1334 = load i64, ptr %t1333
  ret i64 %r1334
}
define i64 @rt_sv_fail() {
entry:
  %t1336 = alloca i64
  %t1338 = alloca i64
  %t1340 = alloca i64
  %r1335 = call i64 @rt_m_prefix()
  store i64 %r1335, ptr %t1336
  %r1337 = call i64 @rt_m_alloc()
  store i64 %r1337, ptr %t1338
  %r1339 = call i64 @rt_die()
  store i64 %r1339, ptr %t1340
  %r1341 = load i64, ptr %t1340
  ret i64 %r1341
}
define i64 @rt_max_word() {
entry:
  %t1342 = alloca i64
  store i64 9223372036854775807, ptr %t1342
  %r1343 = load i64, ptr %t1342
  ret i64 %r1343
}
define i64 @rt_grown_cap(i64 %a74,i64 %a75,i64 %a76) {
entry:
  %t1344 = alloca i64
  %t1345 = alloca i64
  %t1346 = alloca i64
  %t1348 = alloca i64
  %t1350 = alloca i64
  %t1352 = alloca i64
  %t1354 = alloca i64
  %t1359 = alloca i64
  %t1367 = alloca i64
  %t1362 = alloca i64
  %t1373 = alloca i64
  %t1375 = alloca i64
  %t1380 = alloca i64
  %t1384 = alloca i64
  %t1386 = alloca i64
  %t1387 = alloca i64
  %t1391 = alloca i64
  %t1396 = alloca i64
  %t1404 = alloca i64
  %t1399 = alloca i64
  %t1405 = alloca i64
  %t1409 = alloca i64
  %t1412 = alloca i64
  store i64 %a74, ptr %t1344
  store i64 %a75, ptr %t1345
  store i64 %a76, ptr %t1346
  %r1347 = load i64, ptr %t1344
  store i64 %r1347, ptr %t1348
  %r1349 = load i64, ptr %t1348
  store i64 %r1349, ptr %t1350
  %r1351 = load i64, ptr %t1350
  store i64 %r1351, ptr %t1352
  %r1353 = load i64, ptr %t1346
  store i64 %r1353, ptr %t1354
  %r1355 = load i64, ptr %t1352
  %r1356 = load i64, ptr %t1354
  %r1357 = icmp slt i64 %r1355, %r1356
  %r1358 = zext i1 %r1357 to i64
  store i64 %r1358, ptr %t1359
  %r1360 = load i64, ptr %t1359
  %r1361 = icmp ne i64 %r1360, 0
  store i64 zeroinitializer, ptr %t1362
  br i1 %r1361, label %L1363, label %L1365
L1363:
  %r1366 = load i64, ptr %t1346
  store i64 %r1366, ptr %t1367
  %r1368 = load i64, ptr %t1367
  store i64 %r1368, ptr %t1350
  store i64 0, ptr %t1362
  br label %L1365
L1365:
  br label %L1369
L1369:
  %r1372 = load i64, ptr %t1350
  store i64 %r1372, ptr %t1373
  %r1374 = load i64, ptr %t1345
  store i64 %r1374, ptr %t1375
  %r1376 = load i64, ptr %t1373
  %r1377 = load i64, ptr %t1375
  %r1378 = icmp slt i64 %r1376, %r1377
  %r1379 = zext i1 %r1378 to i64
  store i64 %r1379, ptr %t1380
  %r1381 = load i64, ptr %t1380
  %r1382 = icmp ne i64 %r1381, 0
  br i1 %r1382, label %L1370, label %L1371
L1370:
  %r1383 = load i64, ptr %t1350
  store i64 %r1383, ptr %t1384
  %r1385 = call i64 @rt_max_word()
  store i64 %r1385, ptr %t1386
  store i64 2, ptr %t1387
  %r1388 = load i64, ptr %t1386
  %r1389 = load i64, ptr %t1387
  %r1390 = call i64 @rt_wquotient(i64 %r1388, i64 %r1389, i64 7)
  store i64 %r1390, ptr %t1391
  %r1392 = load i64, ptr %t1384
  %r1393 = load i64, ptr %t1391
  %r1394 = icmp sgt i64 %r1392, %r1393
  %r1395 = zext i1 %r1394 to i64
  store i64 %r1395, ptr %t1396
  %r1397 = load i64, ptr %t1396
  %r1398 = icmp ne i64 %r1397, 0
  store i64 zeroinitializer, ptr %t1399
  br i1 %r1398, label %L1400, label %L1402
L1400:
  %r1403 = call i64 @rt_sv_fail()
  store i64 %r1403, ptr %t1404
  store i64 0, ptr %t1399
  br label %L1402
L1402:
  store i64 2, ptr %t1405
  %r1406 = load i64, ptr %t1350
  %r1407 = load i64, ptr %t1405
  %r1408 = call i64 @rt_wmul(i64 %r1406, i64 %r1407, i64 7)
  store i64 %r1408, ptr %t1409
  %r1410 = load i64, ptr %t1409
  store i64 %r1410, ptr %t1350
  br label %L1369
L1371:
  %r1411 = load i64, ptr %t1350
  store i64 %r1411, ptr %t1412
  %r1413 = load i64, ptr %t1412
  ret i64 %r1413
}
define i64 @rt_resize(i64 %a77,i64 %a78) {
entry:
  %t1414 = alloca i64
  %t1415 = alloca i64
  %t1417 = alloca i64
  %t1420 = alloca i64
  %t1425 = alloca i64
  %t1427 = alloca i64
  %t1429 = alloca i64
  %t1430 = alloca i64
  %t1435 = alloca i64
  %t1443 = alloca i64
  %t1438 = alloca i64
  %t1445 = alloca i64
  store i64 %a77, ptr %t1414
  store i64 %a78, ptr %t1415
  %r1416 = load i64, ptr %t1414
  store i64 %r1416, ptr %t1417
  %r1418 = load i64, ptr %t1417
  %r1419 = load i64, ptr %t1415
  store i64 %r1419, ptr %t1420
  %r1421 = load i64, ptr %t1420
  %r1422 = load i64, ptr %t1417
  %r1423 = load i64, ptr %t1420
  %r1424 = call i64 @realloc(i64 %r1422, i64 %r1423)
  store i64 %r1424, ptr %t1425
  %r1426 = load i64, ptr %t1425
  store i64 %r1426, ptr %t1427
  %r1428 = load i64, ptr %t1427
  store i64 %r1428, ptr %t1429
  store i64 0, ptr %t1430
  %r1431 = load i64, ptr %t1429
  %r1432 = load i64, ptr %t1430
  %r1433 = icmp eq i64 %r1431, %r1432
  %r1434 = zext i1 %r1433 to i64
  store i64 %r1434, ptr %t1435
  %r1436 = load i64, ptr %t1435
  %r1437 = icmp ne i64 %r1436, 0
  store i64 zeroinitializer, ptr %t1438
  br i1 %r1437, label %L1439, label %L1441
L1439:
  %r1442 = call i64 @rt_sv_fail()
  store i64 %r1442, ptr %t1443
  store i64 0, ptr %t1438
  br label %L1441
L1441:
  %r1444 = load i64, ptr %t1427
  store i64 %r1444, ptr %t1445
  %r1446 = load i64, ptr %t1445
  ret i64 %r1446
}
define i64 @rt_s_slot(i64 %a79) {
entry:
  %t1447 = alloca i64
  %t1448 = alloca i64
  %t1451 = alloca i64
  %t1454 = alloca i64
  %t1456 = alloca i64
  %t1459 = alloca i64
  store i64 %a79, ptr %t1447
  store i64 0, ptr %t1448
  %r1449 = load i64, ptr %t1448
  %r1450 = call i64 @rt_st(i64 %r1449)
  store i64 %r1450, ptr %t1451
  %r1452 = load i64, ptr %t1451
  %r1453 = load i64, ptr %t1447
  store i64 %r1453, ptr %t1454
  %r1455 = load i64, ptr %t1454
  store i64 24, ptr %t1456
  %r1457 = load i64, ptr %t1456
  %r1458 = call i64 @rt_slot(i64 %r1452,i64 %r1455,i64 %r1457)
  store i64 %r1458, ptr %t1459
  %r1460 = load i64, ptr %t1459
  ret i64 %r1460
}
define i64 @rt_sv_handle() {
entry:
  %t1461 = alloca i64
  %t1463 = alloca i64
  %t1466 = alloca i64
  %t1467 = alloca i64
  %t1471 = alloca i64
  %t1474 = alloca i64
  %t1475 = alloca i64
  %t1478 = alloca i64
  %t1479 = alloca i64
  %t1483 = alloca i64
  %t1485 = alloca i64
  %t1487 = alloca i64
  %t1488 = alloca i64
  %t1493 = alloca i64
  %t1501 = alloca i64
  %t1504 = alloca i64
  %t1506 = alloca i64
  %t1507 = alloca i64
  %t1510 = alloca i64
  %t1513 = alloca i64
  %t1514 = alloca i64
  %t1518 = alloca i64
  %t1521 = alloca i64
  %t1523 = alloca i64
  %t1525 = alloca i64
  %t1528 = alloca i64
  %t1530 = alloca i64
  %t1532 = alloca i64
  %t1535 = alloca i64
  %t1537 = alloca i64
  %t1540 = alloca i64
  %t1542 = alloca i64
  %t1544 = alloca i64
  %t1547 = alloca i64
  %t1549 = alloca i64
  %t1552 = alloca i64
  %t1554 = alloca i64
  %t1496 = alloca i64
  %t1557 = alloca i64
  %t1560 = alloca i64
  %t1561 = alloca i64
  %t1564 = alloca i64
  %t1569 = alloca i64
  %t1576 = alloca i64
  %t1579 = alloca i64
  %t1580 = alloca i64
  %t1584 = alloca i64
  %t1586 = alloca i64
  %t1587 = alloca i64
  %t1590 = alloca i64
  %t1591 = alloca i64
  %t1596 = alloca i64
  %t1603 = alloca i64
  %t1599 = alloca i64
  %t1606 = alloca i64
  %t1608 = alloca i64
  %t1609 = alloca i64
  %t1613 = alloca i64
  %t1618 = alloca i64
  %t1626 = alloca i64
  %t1621 = alloca i64
  %t1627 = alloca i64
  %t1629 = alloca i64
  %t1632 = alloca i64
  %t1635 = alloca i64
  %t1636 = alloca i64
  %t1640 = alloca i64
  %t1643 = alloca i64
  %t1646 = alloca i64
  %t1647 = alloca i64
  %t1650 = alloca i64
  %t1653 = alloca i64
  %t1572 = alloca i64
  %t1654 = alloca i64
  %t1657 = alloca i64
  %t1659 = alloca i64
  %t1661 = alloca i64
  %t1664 = alloca i64
  %t1666 = alloca i64
  %t1668 = alloca i64
  %t1670 = alloca i64
  %t1673 = alloca i64
  %t1675 = alloca i64
  %t1677 = alloca i64
  %t1680 = alloca i64
  %t1682 = alloca i64
  %t1685 = alloca i64
  %t1687 = alloca i64
  %t1689 = alloca i64
  %t1692 = alloca i64
  %t1694 = alloca i64
  %t1697 = alloca i64
  %t1698 = alloca i64
  %t1701 = alloca i64
  %t1702 = alloca i64
  %t1706 = alloca i64
  %t1709 = alloca i64
  %t1711 = alloca i64
  store i64 4, ptr %t1461
  %r1462 = load i64, ptr %t1461
  store i64 4, ptr %t1463
  %r1464 = load i64, ptr %t1463
  %r1465 = call i64 @rt_st(i64 %r1464)
  store i64 %r1465, ptr %t1466
  store i64 1, ptr %t1467
  %r1468 = load i64, ptr %t1466
  %r1469 = load i64, ptr %t1467
  %r1470 = call i64 @rt_wadd(i64 %r1468, i64 %r1469, i64 7)
  store i64 %r1470, ptr %t1471
  %r1472 = load i64, ptr %t1471
  %r1473 = call i64 @rt_set_st(i64 %r1462,i64 %r1472)
  store i64 %r1473, ptr %t1474
  store i64 3, ptr %t1475
  %r1476 = load i64, ptr %t1475
  %r1477 = call i64 @rt_st(i64 %r1476)
  store i64 %r1477, ptr %t1478
  store i64 1, ptr %t1479
  %r1480 = load i64, ptr %t1478
  %r1481 = load i64, ptr %t1479
  %r1482 = call i64 @rt_wsub(i64 %r1480, i64 %r1481, i64 7)
  store i64 %r1482, ptr %t1483
  %r1484 = load i64, ptr %t1483
  store i64 %r1484, ptr %t1485
  %r1486 = load i64, ptr %t1485
  store i64 %r1486, ptr %t1487
  store i64 0, ptr %t1488
  %r1489 = load i64, ptr %t1487
  %r1490 = load i64, ptr %t1488
  %r1491 = icmp sge i64 %r1489, %r1490
  %r1492 = zext i1 %r1491 to i64
  store i64 %r1492, ptr %t1493
  %r1494 = load i64, ptr %t1493
  %r1495 = icmp ne i64 %r1494, 0
  store i64 zeroinitializer, ptr %t1496
  br i1 %r1495, label %L1497, label %L1499
L1497:
  %r1500 = load i64, ptr %t1485
  store i64 %r1500, ptr %t1501
  %r1502 = load i64, ptr %t1501
  %r1503 = call i64 @rt_s_slot(i64 %r1502)
  store i64 %r1503, ptr %t1504
  %r1505 = load i64, ptr %t1504
  store i64 %r1505, ptr %t1506
  store i64 3, ptr %t1507
  %r1508 = load i64, ptr %t1507
  %r1509 = load i64, ptr %t1506
  store i64 %r1509, ptr %t1510
  %r1511 = load i64, ptr %t1510
  %r1512 = call i64 @rt_peek(i64 %r1511)
  store i64 %r1512, ptr %t1513
  store i64 1, ptr %t1514
  %r1515 = load i64, ptr %t1513
  %r1516 = load i64, ptr %t1514
  %r1517 = call i64 @rt_wadd(i64 %r1515, i64 %r1516, i64 7)
  store i64 %r1517, ptr %t1518
  %r1519 = load i64, ptr %t1518
  %r1520 = call i64 @rt_set_st(i64 %r1508,i64 %r1519)
  store i64 %r1520, ptr %t1521
  %r1522 = load i64, ptr %t1506
  store i64 %r1522, ptr %t1523
  %r1524 = load i64, ptr %t1523
  store i64 0, ptr %t1525
  %r1526 = load i64, ptr %t1525
  %r1527 = call i64 @rt_poke(i64 %r1524,i64 %r1526)
  store i64 %r1527, ptr %t1528
  %r1529 = load i64, ptr %t1506
  store i64 %r1529, ptr %t1530
  %r1531 = load i64, ptr %t1530
  store i64 1, ptr %t1532
  %r1533 = load i64, ptr %t1532
  %r1534 = call i64 @rt_at(i64 %r1531,i64 %r1533)
  store i64 %r1534, ptr %t1535
  %r1536 = load i64, ptr %t1535
  store i64 0, ptr %t1537
  %r1538 = load i64, ptr %t1537
  %r1539 = call i64 @rt_poke(i64 %r1536,i64 %r1538)
  store i64 %r1539, ptr %t1540
  %r1541 = load i64, ptr %t1506
  store i64 %r1541, ptr %t1542
  %r1543 = load i64, ptr %t1542
  store i64 2, ptr %t1544
  %r1545 = load i64, ptr %t1544
  %r1546 = call i64 @rt_at(i64 %r1543,i64 %r1545)
  store i64 %r1546, ptr %t1547
  %r1548 = load i64, ptr %t1547
  store i64 0, ptr %t1549
  %r1550 = load i64, ptr %t1549
  %r1551 = call i64 @rt_poke(i64 %r1548,i64 %r1550)
  store i64 %r1551, ptr %t1552
  %r1553 = load i64, ptr %t1485
  store i64 %r1553, ptr %t1554
  %r1555 = load i64, ptr %t1554
  ret i64 %r1555
L1556:
  store i64 0, ptr %t1496
  br label %L1499
L1499:
  store i64 1, ptr %t1557
  %r1558 = load i64, ptr %t1557
  %r1559 = call i64 @rt_st(i64 %r1558)
  store i64 %r1559, ptr %t1560
  store i64 2, ptr %t1561
  %r1562 = load i64, ptr %t1561
  %r1563 = call i64 @rt_st(i64 %r1562)
  store i64 %r1563, ptr %t1564
  %r1565 = load i64, ptr %t1560
  %r1566 = load i64, ptr %t1564
  %r1567 = icmp eq i64 %r1565, %r1566
  %r1568 = zext i1 %r1567 to i64
  store i64 %r1568, ptr %t1569
  %r1570 = load i64, ptr %t1569
  %r1571 = icmp ne i64 %r1570, 0
  store i64 zeroinitializer, ptr %t1572
  br i1 %r1571, label %L1573, label %L1575
L1573:
  store i64 2, ptr %t1576
  %r1577 = load i64, ptr %t1576
  %r1578 = call i64 @rt_st(i64 %r1577)
  store i64 %r1578, ptr %t1579
  store i64 2, ptr %t1580
  %r1581 = load i64, ptr %t1579
  %r1582 = load i64, ptr %t1580
  %r1583 = call i64 @rt_wmul(i64 %r1581, i64 %r1582, i64 7)
  store i64 %r1583, ptr %t1584
  %r1585 = load i64, ptr %t1584
  store i64 %r1585, ptr %t1586
  store i64 2, ptr %t1587
  %r1588 = load i64, ptr %t1587
  %r1589 = call i64 @rt_st(i64 %r1588)
  store i64 %r1589, ptr %t1590
  store i64 16, ptr %t1591
  %r1592 = load i64, ptr %t1590
  %r1593 = load i64, ptr %t1591
  %r1594 = icmp slt i64 %r1592, %r1593
  %r1595 = zext i1 %r1594 to i64
  store i64 %r1595, ptr %t1596
  %r1597 = load i64, ptr %t1596
  %r1598 = icmp ne i64 %r1597, 0
  store i64 zeroinitializer, ptr %t1599
  br i1 %r1598, label %L1600, label %L1602
L1600:
  store i64 16, ptr %t1603
  %r1604 = load i64, ptr %t1603
  store i64 %r1604, ptr %t1586
  store i64 0, ptr %t1599
  br label %L1602
L1602:
  %r1605 = load i64, ptr %t1586
  store i64 %r1605, ptr %t1606
  %r1607 = call i64 @rt_max_word()
  store i64 %r1607, ptr %t1608
  store i64 24, ptr %t1609
  %r1610 = load i64, ptr %t1608
  %r1611 = load i64, ptr %t1609
  %r1612 = call i64 @rt_wquotient(i64 %r1610, i64 %r1611, i64 7)
  store i64 %r1612, ptr %t1613
  %r1614 = load i64, ptr %t1606
  %r1615 = load i64, ptr %t1613
  %r1616 = icmp sgt i64 %r1614, %r1615
  %r1617 = zext i1 %r1616 to i64
  store i64 %r1617, ptr %t1618
  %r1619 = load i64, ptr %t1618
  %r1620 = icmp ne i64 %r1619, 0
  store i64 zeroinitializer, ptr %t1621
  br i1 %r1620, label %L1622, label %L1624
L1622:
  %r1625 = call i64 @rt_sv_fail()
  store i64 %r1625, ptr %t1626
  store i64 0, ptr %t1621
  br label %L1624
L1624:
  store i64 0, ptr %t1627
  %r1628 = load i64, ptr %t1627
  store i64 0, ptr %t1629
  %r1630 = load i64, ptr %t1629
  %r1631 = call i64 @rt_st(i64 %r1630)
  store i64 %r1631, ptr %t1632
  %r1633 = load i64, ptr %t1632
  %r1634 = load i64, ptr %t1586
  store i64 %r1634, ptr %t1635
  store i64 24, ptr %t1636
  %r1637 = load i64, ptr %t1635
  %r1638 = load i64, ptr %t1636
  %r1639 = call i64 @rt_wmul(i64 %r1637, i64 %r1638, i64 7)
  store i64 %r1639, ptr %t1640
  %r1641 = load i64, ptr %t1640
  %r1642 = call i64 @rt_resize(i64 %r1633,i64 %r1641)
  store i64 %r1642, ptr %t1643
  %r1644 = load i64, ptr %t1643
  %r1645 = call i64 @rt_set_st(i64 %r1628,i64 %r1644)
  store i64 %r1645, ptr %t1646
  store i64 2, ptr %t1647
  %r1648 = load i64, ptr %t1647
  %r1649 = load i64, ptr %t1586
  store i64 %r1649, ptr %t1650
  %r1651 = load i64, ptr %t1650
  %r1652 = call i64 @rt_set_st(i64 %r1648,i64 %r1651)
  store i64 %r1652, ptr %t1653
  store i64 0, ptr %t1572
  br label %L1575
L1575:
  store i64 1, ptr %t1654
  %r1655 = load i64, ptr %t1654
  %r1656 = call i64 @rt_st(i64 %r1655)
  store i64 %r1656, ptr %t1657
  %r1658 = load i64, ptr %t1657
  store i64 %r1658, ptr %t1659
  %r1660 = load i64, ptr %t1659
  store i64 %r1660, ptr %t1661
  %r1662 = load i64, ptr %t1661
  %r1663 = call i64 @rt_s_slot(i64 %r1662)
  store i64 %r1663, ptr %t1664
  %r1665 = load i64, ptr %t1664
  store i64 %r1665, ptr %t1666
  %r1667 = load i64, ptr %t1666
  store i64 %r1667, ptr %t1668
  %r1669 = load i64, ptr %t1668
  store i64 0, ptr %t1670
  %r1671 = load i64, ptr %t1670
  %r1672 = call i64 @rt_poke(i64 %r1669,i64 %r1671)
  store i64 %r1672, ptr %t1673
  %r1674 = load i64, ptr %t1666
  store i64 %r1674, ptr %t1675
  %r1676 = load i64, ptr %t1675
  store i64 1, ptr %t1677
  %r1678 = load i64, ptr %t1677
  %r1679 = call i64 @rt_at(i64 %r1676,i64 %r1678)
  store i64 %r1679, ptr %t1680
  %r1681 = load i64, ptr %t1680
  store i64 0, ptr %t1682
  %r1683 = load i64, ptr %t1682
  %r1684 = call i64 @rt_poke(i64 %r1681,i64 %r1683)
  store i64 %r1684, ptr %t1685
  %r1686 = load i64, ptr %t1666
  store i64 %r1686, ptr %t1687
  %r1688 = load i64, ptr %t1687
  store i64 2, ptr %t1689
  %r1690 = load i64, ptr %t1689
  %r1691 = call i64 @rt_at(i64 %r1688,i64 %r1690)
  store i64 %r1691, ptr %t1692
  %r1693 = load i64, ptr %t1692
  store i64 0, ptr %t1694
  %r1695 = load i64, ptr %t1694
  %r1696 = call i64 @rt_poke(i64 %r1693,i64 %r1695)
  store i64 %r1696, ptr %t1697
  store i64 1, ptr %t1698
  %r1699 = load i64, ptr %t1698
  %r1700 = load i64, ptr %t1659
  store i64 %r1700, ptr %t1701
  store i64 1, ptr %t1702
  %r1703 = load i64, ptr %t1701
  %r1704 = load i64, ptr %t1702
  %r1705 = call i64 @rt_wadd(i64 %r1703, i64 %r1704, i64 7)
  store i64 %r1705, ptr %t1706
  %r1707 = load i64, ptr %t1706
  %r1708 = call i64 @rt_set_st(i64 %r1699,i64 %r1707)
  store i64 %r1708, ptr %t1709
  %r1710 = load i64, ptr %t1659
  store i64 %r1710, ptr %t1711
  %r1712 = load i64, ptr %t1711
  ret i64 %r1712
}
define i64 @rt_str_range() {
entry:
  %t1714 = alloca i64
  %t1716 = alloca i64
  %t1718 = alloca i64
  %r1713 = call i64 @rt_m_prefix()
  store i64 %r1713, ptr %t1714
  %r1715 = call i64 @rt_m_str_range()
  store i64 %r1715, ptr %t1716
  %r1717 = call i64 @rt_die()
  store i64 %r1717, ptr %t1718
  ret i64 0
}
define i64 @rt_str_freed() {
entry:
  %t1720 = alloca i64
  %t1722 = alloca i64
  %t1724 = alloca i64
  %r1719 = call i64 @rt_m_prefix()
  store i64 %r1719, ptr %t1720
  %r1721 = call i64 @rt_m_str_freed()
  store i64 %r1721, ptr %t1722
  %r1723 = call i64 @rt_die()
  store i64 %r1723, ptr %t1724
  ret i64 0
}
define i64 @rt_sv_obj(i64 %a80) {
entry:
  %t1725 = alloca i64
  %t1727 = alloca i64
  %t1728 = alloca i64
  %t1733 = alloca i64
  %t1735 = alloca i64
  %t1741 = alloca i64
  %t1742 = alloca i64
  %t1745 = alloca i64
  %t1750 = alloca i64
  %t1759 = alloca i64
  %t1754 = alloca i64
  %t1761 = alloca i64
  %t1764 = alloca i64
  %t1766 = alloca i64
  %t1768 = alloca i64
  %t1770 = alloca i64
  %t1773 = alloca i64
  %t1776 = alloca i64
  %t1777 = alloca i64
  %t1782 = alloca i64
  %t1790 = alloca i64
  %t1785 = alloca i64
  %t1792 = alloca i64
  store i64 %a80, ptr %t1725
  %r1726 = load i64, ptr %t1725
  store i64 %r1726, ptr %t1727
  store i64 0, ptr %t1728
  %r1729 = load i64, ptr %t1727
  %r1730 = load i64, ptr %t1728
  %r1731 = icmp slt i64 %r1729, %r1730
  %r1732 = zext i1 %r1731 to i64
  store i64 %r1732, ptr %t1733
  %r1734 = load i64, ptr %t1733
  store i64 %r1734, ptr %t1735
  %r1736 = load i64, ptr %t1735
  %r1737 = icmp ne i64 %r1736, 0
  br i1 %r1737, label %L1739, label %L1738
L1738:
  %r1740 = load i64, ptr %t1725
  store i64 %r1740, ptr %t1741
  store i64 1, ptr %t1742
  %r1743 = load i64, ptr %t1742
  %r1744 = call i64 @rt_st(i64 %r1743)
  store i64 %r1744, ptr %t1745
  %r1746 = load i64, ptr %t1741
  %r1747 = load i64, ptr %t1745
  %r1748 = icmp sge i64 %r1746, %r1747
  %r1749 = zext i1 %r1748 to i64
  store i64 %r1749, ptr %t1750
  %r1751 = load i64, ptr %t1750
  store i64 %r1751, ptr %t1735
  br label %L1739
L1739:
  %r1752 = load i64, ptr %t1735
  %r1753 = icmp ne i64 %r1752, 0
  store i64 zeroinitializer, ptr %t1754
  br i1 %r1753, label %L1755, label %L1757
L1755:
  %r1758 = call i64 @rt_str_range()
  store i64 %r1758, ptr %t1759
  store i64 0, ptr %t1754
  br label %L1757
L1757:
  %r1760 = load i64, ptr %t1725
  store i64 %r1760, ptr %t1761
  %r1762 = load i64, ptr %t1761
  %r1763 = call i64 @rt_s_slot(i64 %r1762)
  store i64 %r1763, ptr %t1764
  %r1765 = load i64, ptr %t1764
  store i64 %r1765, ptr %t1766
  %r1767 = load i64, ptr %t1766
  store i64 %r1767, ptr %t1768
  %r1769 = load i64, ptr %t1768
  store i64 1, ptr %t1770
  %r1771 = load i64, ptr %t1770
  %r1772 = call i64 @rt_at(i64 %r1769,i64 %r1771)
  store i64 %r1772, ptr %t1773
  %r1774 = load i64, ptr %t1773
  %r1775 = call i64 @rt_peek(i64 %r1774)
  store i64 %r1775, ptr %t1776
  store i64 -1, ptr %t1777
  %r1778 = load i64, ptr %t1776
  %r1779 = load i64, ptr %t1777
  %r1780 = icmp eq i64 %r1778, %r1779
  %r1781 = zext i1 %r1780 to i64
  store i64 %r1781, ptr %t1782
  %r1783 = load i64, ptr %t1782
  %r1784 = icmp ne i64 %r1783, 0
  store i64 zeroinitializer, ptr %t1785
  br i1 %r1784, label %L1786, label %L1788
L1786:
  %r1789 = call i64 @rt_str_freed()
  store i64 %r1789, ptr %t1790
  store i64 0, ptr %t1785
  br label %L1788
L1788:
  %r1791 = load i64, ptr %t1766
  store i64 %r1791, ptr %t1792
  %r1793 = load i64, ptr %t1792
  ret i64 %r1793
}
define i64 @rt_s_reserve(i64 %a81,i64 %a82) {
entry:
  %t1794 = alloca i64
  %t1795 = alloca i64
  %t1797 = alloca i64
  %t1799 = alloca i64
  %t1801 = alloca i64
  %t1804 = alloca i64
  %t1807 = alloca i64
  %t1812 = alloca i64
  %t1820 = alloca i64
  %t1822 = alloca i64
  %t1825 = alloca i64
  %t1828 = alloca i64
  %t1831 = alloca i64
  %t1833 = alloca i64
  %t1836 = alloca i64
  %t1838 = alloca i64
  %t1840 = alloca i64
  %t1842 = alloca i64
  %t1845 = alloca i64
  %t1848 = alloca i64
  %t1850 = alloca i64
  %t1853 = alloca i64
  %t1856 = alloca i64
  %t1859 = alloca i64
  %t1862 = alloca i64
  %t1865 = alloca i64
  %t1867 = alloca i64
  %t1869 = alloca i64
  %t1872 = alloca i64
  %t1875 = alloca i64
  %t1878 = alloca i64
  %t1815 = alloca i64
  store i64 %a81, ptr %t1794
  store i64 %a82, ptr %t1795
  %r1796 = load i64, ptr %t1795
  store i64 %r1796, ptr %t1797
  %r1798 = load i64, ptr %t1794
  store i64 %r1798, ptr %t1799
  %r1800 = load i64, ptr %t1799
  store i64 1, ptr %t1801
  %r1802 = load i64, ptr %t1801
  %r1803 = call i64 @rt_at(i64 %r1800,i64 %r1802)
  store i64 %r1803, ptr %t1804
  %r1805 = load i64, ptr %t1804
  %r1806 = call i64 @rt_peek(i64 %r1805)
  store i64 %r1806, ptr %t1807
  %r1808 = load i64, ptr %t1797
  %r1809 = load i64, ptr %t1807
  %r1810 = icmp sgt i64 %r1808, %r1809
  %r1811 = zext i1 %r1810 to i64
  store i64 %r1811, ptr %t1812
  %r1813 = load i64, ptr %t1812
  %r1814 = icmp ne i64 %r1813, 0
  store i64 zeroinitializer, ptr %t1815
  br i1 %r1814, label %L1816, label %L1818
L1816:
  %r1819 = load i64, ptr %t1794
  store i64 %r1819, ptr %t1820
  %r1821 = load i64, ptr %t1820
  store i64 1, ptr %t1822
  %r1823 = load i64, ptr %t1822
  %r1824 = call i64 @rt_at(i64 %r1821,i64 %r1823)
  store i64 %r1824, ptr %t1825
  %r1826 = load i64, ptr %t1825
  %r1827 = call i64 @rt_peek(i64 %r1826)
  store i64 %r1827, ptr %t1828
  %r1829 = load i64, ptr %t1828
  %r1830 = load i64, ptr %t1795
  store i64 %r1830, ptr %t1831
  %r1832 = load i64, ptr %t1831
  store i64 16, ptr %t1833
  %r1834 = load i64, ptr %t1833
  %r1835 = call i64 @rt_grown_cap(i64 %r1829,i64 %r1832,i64 %r1834)
  store i64 %r1835, ptr %t1836
  %r1837 = load i64, ptr %t1836
  store i64 %r1837, ptr %t1838
  %r1839 = load i64, ptr %t1794
  store i64 %r1839, ptr %t1840
  %r1841 = load i64, ptr %t1840
  store i64 2, ptr %t1842
  %r1843 = load i64, ptr %t1842
  %r1844 = call i64 @rt_at(i64 %r1841,i64 %r1843)
  store i64 %r1844, ptr %t1845
  %r1846 = load i64, ptr %t1845
  %r1847 = load i64, ptr %t1794
  store i64 %r1847, ptr %t1848
  %r1849 = load i64, ptr %t1848
  store i64 2, ptr %t1850
  %r1851 = load i64, ptr %t1850
  %r1852 = call i64 @rt_at(i64 %r1849,i64 %r1851)
  store i64 %r1852, ptr %t1853
  %r1854 = load i64, ptr %t1853
  %r1855 = call i64 @rt_peek(i64 %r1854)
  store i64 %r1855, ptr %t1856
  %r1857 = load i64, ptr %t1856
  %r1858 = load i64, ptr %t1838
  store i64 %r1858, ptr %t1859
  %r1860 = load i64, ptr %t1859
  %r1861 = call i64 @rt_resize(i64 %r1857,i64 %r1860)
  store i64 %r1861, ptr %t1862
  %r1863 = load i64, ptr %t1862
  %r1864 = call i64 @rt_poke(i64 %r1846,i64 %r1863)
  store i64 %r1864, ptr %t1865
  %r1866 = load i64, ptr %t1794
  store i64 %r1866, ptr %t1867
  %r1868 = load i64, ptr %t1867
  store i64 1, ptr %t1869
  %r1870 = load i64, ptr %t1869
  %r1871 = call i64 @rt_at(i64 %r1868,i64 %r1870)
  store i64 %r1871, ptr %t1872
  %r1873 = load i64, ptr %t1872
  %r1874 = load i64, ptr %t1838
  store i64 %r1874, ptr %t1875
  %r1876 = load i64, ptr %t1875
  %r1877 = call i64 @rt_poke(i64 %r1873,i64 %r1876)
  store i64 %r1877, ptr %t1878
  store i64 0, ptr %t1815
  br label %L1818
L1818:
  %r1879 = load i64, ptr %t1815
  ret i64 %r1879
}
define i64 @rt_str_free(i64 %a83) {
entry:
  %t1880 = alloca i64
  %t1882 = alloca i64
  %t1883 = alloca i64
  %t1888 = alloca i64
  %t1895 = alloca i64
  %t1891 = alloca i64
  %t1899 = alloca i64
  %t1902 = alloca i64
  %t1904 = alloca i64
  %t1906 = alloca i64
  %t1908 = alloca i64
  %t1911 = alloca i64
  %t1914 = alloca i64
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
  %t1944 = alloca i64
  %t1947 = alloca i64
  %t1948 = alloca i64
  %t1952 = alloca i64
  %t1955 = alloca i64
  %t1956 = alloca i64
  %t1959 = alloca i64
  %t1960 = alloca i64
  %t1964 = alloca i64
  %t1967 = alloca i64
  %t1968 = alloca i64
  %t1970 = alloca i64
  %t1973 = alloca i64
  %t1974 = alloca i64
  %t1978 = alloca i64
  %t1981 = alloca i64
  %t1982 = alloca i64
  store i64 %a83, ptr %t1880
  %r1881 = load i64, ptr %t1880
  store i64 %r1881, ptr %t1882
  store i64 -1, ptr %t1883
  %r1884 = load i64, ptr %t1882
  %r1885 = load i64, ptr %t1883
  %r1886 = icmp eq i64 %r1884, %r1885
  %r1887 = zext i1 %r1886 to i64
  store i64 %r1887, ptr %t1888
  %r1889 = load i64, ptr %t1888
  %r1890 = icmp ne i64 %r1889, 0
  store i64 zeroinitializer, ptr %t1891
  br i1 %r1890, label %L1892, label %L1894
L1892:
  store i64 0, ptr %t1895
  %r1896 = load i64, ptr %t1895
  ret i64 %r1896
L1897:
  store i64 0, ptr %t1891
  br label %L1894
L1894:
  %r1898 = load i64, ptr %t1880
  store i64 %r1898, ptr %t1899
  %r1900 = load i64, ptr %t1899
  %r1901 = call i64 @rt_sv_obj(i64 %r1900)
  store i64 %r1901, ptr %t1902
  %r1903 = load i64, ptr %t1902
  store i64 %r1903, ptr %t1904
  %r1905 = load i64, ptr %t1904
  store i64 %r1905, ptr %t1906
  %r1907 = load i64, ptr %t1906
  store i64 2, ptr %t1908
  %r1909 = load i64, ptr %t1908
  %r1910 = call i64 @rt_at(i64 %r1907,i64 %r1909)
  store i64 %r1910, ptr %t1911
  %r1912 = load i64, ptr %t1911
  %r1913 = call i64 @rt_peek(i64 %r1912)
  store i64 %r1913, ptr %t1914
  %r1915 = load i64, ptr %t1914
  %r1916 = load i64, ptr %t1914
  call void @free(i64 %r1916)
  %r1917 = load i64, ptr %t1904
  store i64 %r1917, ptr %t1918
  %r1919 = load i64, ptr %t1918
  store i64 2, ptr %t1920
  %r1921 = load i64, ptr %t1920
  %r1922 = call i64 @rt_at(i64 %r1919,i64 %r1921)
  store i64 %r1922, ptr %t1923
  %r1924 = load i64, ptr %t1923
  store i64 0, ptr %t1925
  %r1926 = load i64, ptr %t1925
  %r1927 = call i64 @rt_poke(i64 %r1924,i64 %r1926)
  store i64 %r1927, ptr %t1928
  %r1929 = load i64, ptr %t1904
  store i64 %r1929, ptr %t1930
  %r1931 = load i64, ptr %t1930
  store i64 1, ptr %t1932
  %r1933 = load i64, ptr %t1932
  %r1934 = call i64 @rt_at(i64 %r1931,i64 %r1933)
  store i64 %r1934, ptr %t1935
  %r1936 = load i64, ptr %t1935
  store i64 -1, ptr %t1937
  %r1938 = load i64, ptr %t1937
  %r1939 = call i64 @rt_poke(i64 %r1936,i64 %r1938)
  store i64 %r1939, ptr %t1940
  %r1941 = load i64, ptr %t1904
  store i64 %r1941, ptr %t1942
  %r1943 = load i64, ptr %t1942
  store i64 3, ptr %t1944
  %r1945 = load i64, ptr %t1944
  %r1946 = call i64 @rt_st(i64 %r1945)
  store i64 %r1946, ptr %t1947
  store i64 1, ptr %t1948
  %r1949 = load i64, ptr %t1947
  %r1950 = load i64, ptr %t1948
  %r1951 = call i64 @rt_wsub(i64 %r1949, i64 %r1950, i64 7)
  store i64 %r1951, ptr %t1952
  %r1953 = load i64, ptr %t1952
  %r1954 = call i64 @rt_poke(i64 %r1943,i64 %r1953)
  store i64 %r1954, ptr %t1955
  store i64 3, ptr %t1956
  %r1957 = load i64, ptr %t1956
  %r1958 = load i64, ptr %t1880
  store i64 %r1958, ptr %t1959
  store i64 1, ptr %t1960
  %r1961 = load i64, ptr %t1959
  %r1962 = load i64, ptr %t1960
  %r1963 = call i64 @rt_wadd(i64 %r1961, i64 %r1962, i64 7)
  store i64 %r1963, ptr %t1964
  %r1965 = load i64, ptr %t1964
  %r1966 = call i64 @rt_set_st(i64 %r1957,i64 %r1965)
  store i64 %r1966, ptr %t1967
  store i64 4, ptr %t1968
  %r1969 = load i64, ptr %t1968
  store i64 4, ptr %t1970
  %r1971 = load i64, ptr %t1970
  %r1972 = call i64 @rt_st(i64 %r1971)
  store i64 %r1972, ptr %t1973
  store i64 1, ptr %t1974
  %r1975 = load i64, ptr %t1973
  %r1976 = load i64, ptr %t1974
  %r1977 = call i64 @rt_wsub(i64 %r1975, i64 %r1976, i64 7)
  store i64 %r1977, ptr %t1978
  %r1979 = load i64, ptr %t1978
  %r1980 = call i64 @rt_set_st(i64 %r1969,i64 %r1979)
  store i64 %r1980, ptr %t1981
  store i64 0, ptr %t1982
  %r1983 = load i64, ptr %t1982
  ret i64 %r1983
}
define i64 @rt_str_new() {
entry:
  %t1985 = alloca i64
  %r1984 = call i64 @rt_sv_handle()
  store i64 %r1984, ptr %t1985
  %r1986 = load i64, ptr %t1985
  ret i64 %r1986
}
define i64 @rt_str_copy(i64 %a84) {
entry:
  %t1987 = alloca i64
  %t1989 = alloca i64
  %t1992 = alloca i64
  %t1995 = alloca i64
  %t1997 = alloca i64
  %t1999 = alloca i64
  %t2001 = alloca i64
  %t2003 = alloca i64
  %t2004 = alloca i64
  %t2009 = alloca i64
  %t2017 = alloca i64
  %t2020 = alloca i64
  %t2022 = alloca i64
  %t2024 = alloca i64
  %t2027 = alloca i64
  %t2030 = alloca i64
  %t2032 = alloca i64
  %t2034 = alloca i64
  %t2037 = alloca i64
  %t2040 = alloca i64
  %t2043 = alloca i64
  %t2046 = alloca i64
  %t2048 = alloca i64
  %t2051 = alloca i64
  %t2054 = alloca i64
  %t2057 = alloca i64
  %t2063 = alloca i64
  %t2065 = alloca i64
  %t2068 = alloca i64
  %t2071 = alloca i64
  %t2012 = alloca i64
  %t2073 = alloca i64
  store i64 %a84, ptr %t1987
  %r1988 = load i64, ptr %t1987
  store i64 %r1988, ptr %t1989
  %r1990 = load i64, ptr %t1989
  %r1991 = call i64 @rt_sv_obj(i64 %r1990)
  store i64 %r1991, ptr %t1992
  %r1993 = load i64, ptr %t1992
  %r1994 = call i64 @rt_peek(i64 %r1993)
  store i64 %r1994, ptr %t1995
  %r1996 = load i64, ptr %t1995
  store i64 %r1996, ptr %t1997
  %r1998 = call i64 @rt_sv_handle()
  store i64 %r1998, ptr %t1999
  %r2000 = load i64, ptr %t1999
  store i64 %r2000, ptr %t2001
  %r2002 = load i64, ptr %t1997
  store i64 %r2002, ptr %t2003
  store i64 0, ptr %t2004
  %r2005 = load i64, ptr %t2003
  %r2006 = load i64, ptr %t2004
  %r2007 = icmp sgt i64 %r2005, %r2006
  %r2008 = zext i1 %r2007 to i64
  store i64 %r2008, ptr %t2009
  %r2010 = load i64, ptr %t2009
  %r2011 = icmp ne i64 %r2010, 0
  store i64 zeroinitializer, ptr %t2012
  br i1 %r2011, label %L2013, label %L2015
L2013:
  %r2016 = load i64, ptr %t2001
  store i64 %r2016, ptr %t2017
  %r2018 = load i64, ptr %t2017
  %r2019 = call i64 @rt_sv_obj(i64 %r2018)
  store i64 %r2019, ptr %t2020
  %r2021 = load i64, ptr %t2020
  store i64 %r2021, ptr %t2022
  %r2023 = load i64, ptr %t2022
  store i64 %r2023, ptr %t2024
  %r2025 = load i64, ptr %t2024
  %r2026 = load i64, ptr %t1997
  store i64 %r2026, ptr %t2027
  %r2028 = load i64, ptr %t2027
  %r2029 = call i64 @rt_s_reserve(i64 %r2025,i64 %r2028)
  store i64 %r2029, ptr %t2030
  %r2031 = load i64, ptr %t2022
  store i64 %r2031, ptr %t2032
  %r2033 = load i64, ptr %t2032
  store i64 2, ptr %t2034
  %r2035 = load i64, ptr %t2034
  %r2036 = call i64 @rt_at(i64 %r2033,i64 %r2035)
  store i64 %r2036, ptr %t2037
  %r2038 = load i64, ptr %t2037
  %r2039 = call i64 @rt_peek(i64 %r2038)
  store i64 %r2039, ptr %t2040
  %r2041 = load i64, ptr %t2040
  %r2042 = load i64, ptr %t1987
  store i64 %r2042, ptr %t2043
  %r2044 = load i64, ptr %t2043
  %r2045 = call i64 @rt_sv_obj(i64 %r2044)
  store i64 %r2045, ptr %t2046
  %r2047 = load i64, ptr %t2046
  store i64 2, ptr %t2048
  %r2049 = load i64, ptr %t2048
  %r2050 = call i64 @rt_at(i64 %r2047,i64 %r2049)
  store i64 %r2050, ptr %t2051
  %r2052 = load i64, ptr %t2051
  %r2053 = call i64 @rt_peek(i64 %r2052)
  store i64 %r2053, ptr %t2054
  %r2055 = load i64, ptr %t2054
  %r2056 = load i64, ptr %t1997
  store i64 %r2056, ptr %t2057
  %r2058 = load i64, ptr %t2057
  %r2059 = load i64, ptr %t2040
  %r2060 = load i64, ptr %t2054
  %r2061 = load i64, ptr %t2057
  %r2062 = call i64 @memcpy(i64 %r2059, i64 %r2060, i64 %r2061)
  store i64 %r2062, ptr %t2063
  %r2064 = load i64, ptr %t2022
  store i64 %r2064, ptr %t2065
  %r2066 = load i64, ptr %t2065
  %r2067 = load i64, ptr %t1997
  store i64 %r2067, ptr %t2068
  %r2069 = load i64, ptr %t2068
  %r2070 = call i64 @rt_poke(i64 %r2066,i64 %r2069)
  store i64 %r2070, ptr %t2071
  store i64 0, ptr %t2012
  br label %L2015
L2015:
  %r2072 = load i64, ptr %t2001
  store i64 %r2072, ptr %t2073
  %r2074 = load i64, ptr %t2073
  ret i64 %r2074
}
define i64 @rt_str_push_byte(i64 %a85,i64 %a86) {
entry:
  %t2075 = alloca i64
  %t2076 = alloca i64
  %t2078 = alloca i64
  %t2081 = alloca i64
  %t2083 = alloca i64
  %t2085 = alloca i64
  %t2088 = alloca i64
  %t2090 = alloca i64
  %t2092 = alloca i64
  %t2095 = alloca i64
  %t2096 = alloca i64
  %t2100 = alloca i64
  %t2103 = alloca i64
  %t2105 = alloca i64
  %t2107 = alloca i64
  %t2110 = alloca i64
  %t2113 = alloca i64
  %t2115 = alloca i64
  %t2119 = alloca i64
  %t2122 = alloca i64
  %t2125 = alloca i64
  %t2127 = alloca i64
  %t2130 = alloca i64
  %t2131 = alloca i64
  %t2135 = alloca i64
  %t2138 = alloca i64
  %t2139 = alloca i64
  store i64 %a85, ptr %t2075
  store i64 %a86, ptr %t2076
  %r2077 = load i64, ptr %t2075
  store i64 %r2077, ptr %t2078
  %r2079 = load i64, ptr %t2078
  %r2080 = call i64 @rt_sv_obj(i64 %r2079)
  store i64 %r2080, ptr %t2081
  %r2082 = load i64, ptr %t2081
  store i64 %r2082, ptr %t2083
  %r2084 = load i64, ptr %t2083
  store i64 %r2084, ptr %t2085
  %r2086 = load i64, ptr %t2085
  %r2087 = call i64 @rt_peek(i64 %r2086)
  store i64 %r2087, ptr %t2088
  %r2089 = load i64, ptr %t2088
  store i64 %r2089, ptr %t2090
  %r2091 = load i64, ptr %t2083
  store i64 %r2091, ptr %t2092
  %r2093 = load i64, ptr %t2092
  %r2094 = load i64, ptr %t2090
  store i64 %r2094, ptr %t2095
  store i64 1, ptr %t2096
  %r2097 = load i64, ptr %t2095
  %r2098 = load i64, ptr %t2096
  %r2099 = call i64 @rt_wadd(i64 %r2097, i64 %r2098, i64 7)
  store i64 %r2099, ptr %t2100
  %r2101 = load i64, ptr %t2100
  %r2102 = call i64 @rt_s_reserve(i64 %r2093,i64 %r2101)
  store i64 %r2102, ptr %t2103
  %r2104 = load i64, ptr %t2083
  store i64 %r2104, ptr %t2105
  %r2106 = load i64, ptr %t2105
  store i64 2, ptr %t2107
  %r2108 = load i64, ptr %t2107
  %r2109 = call i64 @rt_at(i64 %r2106,i64 %r2108)
  store i64 %r2109, ptr %t2110
  %r2111 = load i64, ptr %t2110
  %r2112 = call i64 @rt_peek(i64 %r2111)
  store i64 %r2112, ptr %t2113
  %r2114 = load i64, ptr %t2090
  store i64 %r2114, ptr %t2115
  %r2116 = load i64, ptr %t2113
  %r2117 = load i64, ptr %t2115
  %r2118 = call i64 @rt_wadd(i64 %r2116, i64 %r2117, i64 7)
  store i64 %r2118, ptr %t2119
  %r2120 = load i64, ptr %t2119
  %r2121 = load i64, ptr %t2076
  store i64 %r2121, ptr %t2122
  %r2123 = load i64, ptr %t2122
  %r2124 = call i64 @rt_poke8(i64 %r2120,i64 %r2123)
  store i64 %r2124, ptr %t2125
  %r2126 = load i64, ptr %t2083
  store i64 %r2126, ptr %t2127
  %r2128 = load i64, ptr %t2127
  %r2129 = load i64, ptr %t2090
  store i64 %r2129, ptr %t2130
  store i64 1, ptr %t2131
  %r2132 = load i64, ptr %t2130
  %r2133 = load i64, ptr %t2131
  %r2134 = call i64 @rt_wadd(i64 %r2132, i64 %r2133, i64 7)
  store i64 %r2134, ptr %t2135
  %r2136 = load i64, ptr %t2135
  %r2137 = call i64 @rt_poke(i64 %r2128,i64 %r2136)
  store i64 %r2137, ptr %t2138
  store i64 0, ptr %t2139
  %r2140 = load i64, ptr %t2139
  ret i64 %r2140
}
define i64 @rt_str_push_char(i64 %a87,i64 %a88) {
entry:
  %t2141 = alloca i64
  %t2142 = alloca i64
  %t2144 = alloca i64
  %t2145 = alloca i64
  %t2150 = alloca i64
  %t2158 = alloca i64
  %t2161 = alloca i64
  %t2164 = alloca i64
  %t2153 = alloca i64
  %t2168 = alloca i64
  %t2171 = alloca i64
  %t2173 = alloca i64
  %t2175 = alloca i64
  %t2178 = alloca i64
  %t2180 = alloca i64
  %t2182 = alloca i64
  %t2183 = alloca i64
  %t2188 = alloca i64
  %t2195 = alloca i64
  %t2198 = alloca i64
  %t2199 = alloca i64
  %t2204 = alloca i64
  %t2211 = alloca i64
  %t2213 = alloca i64
  %t2207 = alloca i64
  %t2191 = alloca i64
  %t2217 = alloca i64
  %t2219 = alloca i64
  %t2222 = alloca i64
  %t2224 = alloca i64
  %t2228 = alloca i64
  %t2231 = alloca i64
  %t2233 = alloca i64
  %t2235 = alloca i64
  %t2238 = alloca i64
  %t2241 = alloca i64
  %t2243 = alloca i64
  %t2247 = alloca i64
  %t2249 = alloca i64
  %t2251 = alloca i64
  %t2252 = alloca i64
  %t2257 = alloca i64
  %t2265 = alloca i64
  %t2267 = alloca i64
  %t2269 = alloca i64
  %t2270 = alloca i64
  %t2274 = alloca i64
  %t2278 = alloca i64
  %t2281 = alloca i64
  %t2283 = alloca i64
  %t2284 = alloca i64
  %t2289 = alloca i64
  %t2297 = alloca i64
  %t2299 = alloca i64
  %t2301 = alloca i64
  %t2302 = alloca i64
  %t2306 = alloca i64
  %t2310 = alloca i64
  %t2313 = alloca i64
  %t2315 = alloca i64
  %t2316 = alloca i64
  %t2320 = alloca i64
  %t2322 = alloca i64
  %t2324 = alloca i64
  %t2325 = alloca i64
  %t2329 = alloca i64
  %t2330 = alloca i64
  %t2334 = alloca i64
  %t2338 = alloca i64
  %t2341 = alloca i64
  %t2343 = alloca i64
  %t2345 = alloca i64
  %t2347 = alloca i64
  %t2348 = alloca i64
  %t2352 = alloca i64
  %t2356 = alloca i64
  %t2359 = alloca i64
  %t2361 = alloca i64
  %t2362 = alloca i64
  %t2366 = alloca i64
  %t2368 = alloca i64
  %t2370 = alloca i64
  %t2371 = alloca i64
  %t2375 = alloca i64
  %t2376 = alloca i64
  %t2380 = alloca i64
  %t2384 = alloca i64
  %t2387 = alloca i64
  %t2389 = alloca i64
  %t2390 = alloca i64
  %t2394 = alloca i64
  %t2396 = alloca i64
  %t2398 = alloca i64
  %t2399 = alloca i64
  %t2403 = alloca i64
  %t2404 = alloca i64
  %t2408 = alloca i64
  %t2412 = alloca i64
  %t2415 = alloca i64
  %t2292 = alloca i64
  %t2260 = alloca i64
  %t2418 = alloca i64
  %t2420 = alloca i64
  %t2424 = alloca i64
  %t2425 = alloca i64
  %t2429 = alloca i64
  %t2431 = alloca i64
  %t2433 = alloca i64
  %t2434 = alloca i64
  %t2438 = alloca i64
  %t2442 = alloca i64
  %t2445 = alloca i64
  %t2447 = alloca i64
  %t2450 = alloca i64
  %t2452 = alloca i64
  %t2456 = alloca i64
  %t2459 = alloca i64
  %t2460 = alloca i64
  store i64 %a87, ptr %t2141
  store i64 %a88, ptr %t2142
  %r2143 = load i64, ptr %t2142
  store i64 %r2143, ptr %t2144
  store i64 128, ptr %t2145
  %r2146 = load i64, ptr %t2144
  %r2147 = load i64, ptr %t2145
  %r2148 = icmp slt i64 %r2146, %r2147
  %r2149 = zext i1 %r2148 to i64
  store i64 %r2149, ptr %t2150
  %r2151 = load i64, ptr %t2150
  %r2152 = icmp ne i64 %r2151, 0
  store i64 zeroinitializer, ptr %t2153
  br i1 %r2152, label %L2154, label %L2156
L2154:
  %r2157 = load i64, ptr %t2141
  store i64 %r2157, ptr %t2158
  %r2159 = load i64, ptr %t2158
  %r2160 = load i64, ptr %t2142
  store i64 %r2160, ptr %t2161
  %r2162 = load i64, ptr %t2161
  %r2163 = call i64 @rt_str_push_byte(i64 %r2159,i64 %r2162)
  store i64 %r2163, ptr %t2164
  %r2165 = load i64, ptr %t2164
  ret i64 %r2165
L2166:
  store i64 0, ptr %t2153
  br label %L2156
L2156:
  %r2167 = load i64, ptr %t2141
  store i64 %r2167, ptr %t2168
  %r2169 = load i64, ptr %t2168
  %r2170 = call i64 @rt_sv_obj(i64 %r2169)
  store i64 %r2170, ptr %t2171
  %r2172 = load i64, ptr %t2171
  store i64 %r2172, ptr %t2173
  %r2174 = load i64, ptr %t2173
  store i64 %r2174, ptr %t2175
  %r2176 = load i64, ptr %t2175
  %r2177 = call i64 @rt_peek(i64 %r2176)
  store i64 %r2177, ptr %t2178
  %r2179 = load i64, ptr %t2178
  store i64 %r2179, ptr %t2180
  %r2181 = load i64, ptr %t2142
  store i64 %r2181, ptr %t2182
  store i64 2048, ptr %t2183
  %r2184 = load i64, ptr %t2182
  %r2185 = load i64, ptr %t2183
  %r2186 = icmp slt i64 %r2184, %r2185
  %r2187 = zext i1 %r2186 to i64
  store i64 %r2187, ptr %t2188
  %r2189 = load i64, ptr %t2188
  %r2190 = icmp ne i64 %r2189, 0
  store i64 zeroinitializer, ptr %t2191
  br i1 %r2190, label %L2192, label %L2193
L2192:
  store i64 2, ptr %t2195
  %r2196 = load i64, ptr %t2195
  store i64 %r2196, ptr %t2191
  br label %L2194
L2193:
  %r2197 = load i64, ptr %t2142
  store i64 %r2197, ptr %t2198
  store i64 65536, ptr %t2199
  %r2200 = load i64, ptr %t2198
  %r2201 = load i64, ptr %t2199
  %r2202 = icmp slt i64 %r2200, %r2201
  %r2203 = zext i1 %r2202 to i64
  store i64 %r2203, ptr %t2204
  %r2205 = load i64, ptr %t2204
  %r2206 = icmp ne i64 %r2205, 0
  store i64 zeroinitializer, ptr %t2207
  br i1 %r2206, label %L2208, label %L2209
L2208:
  store i64 3, ptr %t2211
  %r2212 = load i64, ptr %t2211
  store i64 %r2212, ptr %t2207
  br label %L2210
L2209:
  store i64 4, ptr %t2213
  %r2214 = load i64, ptr %t2213
  store i64 %r2214, ptr %t2207
  br label %L2210
L2210:
  %r2215 = load i64, ptr %t2207
  store i64 %r2215, ptr %t2191
  br label %L2194
L2194:
  %r2216 = load i64, ptr %t2191
  store i64 %r2216, ptr %t2217
  %r2218 = load i64, ptr %t2173
  store i64 %r2218, ptr %t2219
  %r2220 = load i64, ptr %t2219
  %r2221 = load i64, ptr %t2180
  store i64 %r2221, ptr %t2222
  %r2223 = load i64, ptr %t2217
  store i64 %r2223, ptr %t2224
  %r2225 = load i64, ptr %t2222
  %r2226 = load i64, ptr %t2224
  %r2227 = call i64 @rt_wadd(i64 %r2225, i64 %r2226, i64 7)
  store i64 %r2227, ptr %t2228
  %r2229 = load i64, ptr %t2228
  %r2230 = call i64 @rt_s_reserve(i64 %r2220,i64 %r2229)
  store i64 %r2230, ptr %t2231
  %r2232 = load i64, ptr %t2173
  store i64 %r2232, ptr %t2233
  %r2234 = load i64, ptr %t2233
  store i64 2, ptr %t2235
  %r2236 = load i64, ptr %t2235
  %r2237 = call i64 @rt_at(i64 %r2234,i64 %r2236)
  store i64 %r2237, ptr %t2238
  %r2239 = load i64, ptr %t2238
  %r2240 = call i64 @rt_peek(i64 %r2239)
  store i64 %r2240, ptr %t2241
  %r2242 = load i64, ptr %t2180
  store i64 %r2242, ptr %t2243
  %r2244 = load i64, ptr %t2241
  %r2245 = load i64, ptr %t2243
  %r2246 = call i64 @rt_wadd(i64 %r2244, i64 %r2245, i64 7)
  store i64 %r2246, ptr %t2247
  %r2248 = load i64, ptr %t2247
  store i64 %r2248, ptr %t2249
  %r2250 = load i64, ptr %t2217
  store i64 %r2250, ptr %t2251
  store i64 2, ptr %t2252
  %r2253 = load i64, ptr %t2251
  %r2254 = load i64, ptr %t2252
  %r2255 = icmp eq i64 %r2253, %r2254
  %r2256 = zext i1 %r2255 to i64
  store i64 %r2256, ptr %t2257
  %r2258 = load i64, ptr %t2257
  %r2259 = icmp ne i64 %r2258, 0
  store i64 zeroinitializer, ptr %t2260
  br i1 %r2259, label %L2261, label %L2262
L2261:
  %r2264 = load i64, ptr %t2249
  store i64 %r2264, ptr %t2265
  %r2266 = load i64, ptr %t2265
  store i64 192, ptr %t2267
  %r2268 = load i64, ptr %t2142
  store i64 %r2268, ptr %t2269
  store i64 64, ptr %t2270
  %r2271 = load i64, ptr %t2269
  %r2272 = load i64, ptr %t2270
  %r2273 = call i64 @rt_wquotient(i64 %r2271, i64 %r2272, i64 7)
  store i64 %r2273, ptr %t2274
  %r2275 = load i64, ptr %t2267
  %r2276 = load i64, ptr %t2274
  %r2277 = call i64 @rt_wadd(i64 %r2275, i64 %r2276, i64 7)
  store i64 %r2277, ptr %t2278
  %r2279 = load i64, ptr %t2278
  %r2280 = call i64 @rt_poke8(i64 %r2266,i64 %r2279)
  store i64 %r2280, ptr %t2281
  store i64 0, ptr %t2260
  br label %L2263
L2262:
  %r2282 = load i64, ptr %t2217
  store i64 %r2282, ptr %t2283
  store i64 3, ptr %t2284
  %r2285 = load i64, ptr %t2283
  %r2286 = load i64, ptr %t2284
  %r2287 = icmp eq i64 %r2285, %r2286
  %r2288 = zext i1 %r2287 to i64
  store i64 %r2288, ptr %t2289
  %r2290 = load i64, ptr %t2289
  %r2291 = icmp ne i64 %r2290, 0
  store i64 zeroinitializer, ptr %t2292
  br i1 %r2291, label %L2293, label %L2294
L2293:
  %r2296 = load i64, ptr %t2249
  store i64 %r2296, ptr %t2297
  %r2298 = load i64, ptr %t2297
  store i64 224, ptr %t2299
  %r2300 = load i64, ptr %t2142
  store i64 %r2300, ptr %t2301
  store i64 4096, ptr %t2302
  %r2303 = load i64, ptr %t2301
  %r2304 = load i64, ptr %t2302
  %r2305 = call i64 @rt_wquotient(i64 %r2303, i64 %r2304, i64 7)
  store i64 %r2305, ptr %t2306
  %r2307 = load i64, ptr %t2299
  %r2308 = load i64, ptr %t2306
  %r2309 = call i64 @rt_wadd(i64 %r2307, i64 %r2308, i64 7)
  store i64 %r2309, ptr %t2310
  %r2311 = load i64, ptr %t2310
  %r2312 = call i64 @rt_poke8(i64 %r2298,i64 %r2311)
  store i64 %r2312, ptr %t2313
  %r2314 = load i64, ptr %t2249
  store i64 %r2314, ptr %t2315
  store i64 1, ptr %t2316
  %r2317 = load i64, ptr %t2315
  %r2318 = load i64, ptr %t2316
  %r2319 = call i64 @rt_wadd(i64 %r2317, i64 %r2318, i64 7)
  store i64 %r2319, ptr %t2320
  %r2321 = load i64, ptr %t2320
  store i64 128, ptr %t2322
  %r2323 = load i64, ptr %t2142
  store i64 %r2323, ptr %t2324
  store i64 64, ptr %t2325
  %r2326 = load i64, ptr %t2324
  %r2327 = load i64, ptr %t2325
  %r2328 = call i64 @rt_wquotient(i64 %r2326, i64 %r2327, i64 7)
  store i64 %r2328, ptr %t2329
  store i64 64, ptr %t2330
  %r2331 = load i64, ptr %t2329
  %r2332 = load i64, ptr %t2330
  %r2333 = call i64 @rt_wremainder(i64 %r2331, i64 %r2332, i64 7)
  store i64 %r2333, ptr %t2334
  %r2335 = load i64, ptr %t2322
  %r2336 = load i64, ptr %t2334
  %r2337 = call i64 @rt_wadd(i64 %r2335, i64 %r2336, i64 7)
  store i64 %r2337, ptr %t2338
  %r2339 = load i64, ptr %t2338
  %r2340 = call i64 @rt_poke8(i64 %r2321,i64 %r2339)
  store i64 %r2340, ptr %t2341
  store i64 0, ptr %t2292
  br label %L2295
L2294:
  %r2342 = load i64, ptr %t2249
  store i64 %r2342, ptr %t2343
  %r2344 = load i64, ptr %t2343
  store i64 240, ptr %t2345
  %r2346 = load i64, ptr %t2142
  store i64 %r2346, ptr %t2347
  store i64 262144, ptr %t2348
  %r2349 = load i64, ptr %t2347
  %r2350 = load i64, ptr %t2348
  %r2351 = call i64 @rt_wquotient(i64 %r2349, i64 %r2350, i64 7)
  store i64 %r2351, ptr %t2352
  %r2353 = load i64, ptr %t2345
  %r2354 = load i64, ptr %t2352
  %r2355 = call i64 @rt_wadd(i64 %r2353, i64 %r2354, i64 7)
  store i64 %r2355, ptr %t2356
  %r2357 = load i64, ptr %t2356
  %r2358 = call i64 @rt_poke8(i64 %r2344,i64 %r2357)
  store i64 %r2358, ptr %t2359
  %r2360 = load i64, ptr %t2249
  store i64 %r2360, ptr %t2361
  store i64 1, ptr %t2362
  %r2363 = load i64, ptr %t2361
  %r2364 = load i64, ptr %t2362
  %r2365 = call i64 @rt_wadd(i64 %r2363, i64 %r2364, i64 7)
  store i64 %r2365, ptr %t2366
  %r2367 = load i64, ptr %t2366
  store i64 128, ptr %t2368
  %r2369 = load i64, ptr %t2142
  store i64 %r2369, ptr %t2370
  store i64 4096, ptr %t2371
  %r2372 = load i64, ptr %t2370
  %r2373 = load i64, ptr %t2371
  %r2374 = call i64 @rt_wquotient(i64 %r2372, i64 %r2373, i64 7)
  store i64 %r2374, ptr %t2375
  store i64 64, ptr %t2376
  %r2377 = load i64, ptr %t2375
  %r2378 = load i64, ptr %t2376
  %r2379 = call i64 @rt_wremainder(i64 %r2377, i64 %r2378, i64 7)
  store i64 %r2379, ptr %t2380
  %r2381 = load i64, ptr %t2368
  %r2382 = load i64, ptr %t2380
  %r2383 = call i64 @rt_wadd(i64 %r2381, i64 %r2382, i64 7)
  store i64 %r2383, ptr %t2384
  %r2385 = load i64, ptr %t2384
  %r2386 = call i64 @rt_poke8(i64 %r2367,i64 %r2385)
  store i64 %r2386, ptr %t2387
  %r2388 = load i64, ptr %t2249
  store i64 %r2388, ptr %t2389
  store i64 2, ptr %t2390
  %r2391 = load i64, ptr %t2389
  %r2392 = load i64, ptr %t2390
  %r2393 = call i64 @rt_wadd(i64 %r2391, i64 %r2392, i64 7)
  store i64 %r2393, ptr %t2394
  %r2395 = load i64, ptr %t2394
  store i64 128, ptr %t2396
  %r2397 = load i64, ptr %t2142
  store i64 %r2397, ptr %t2398
  store i64 64, ptr %t2399
  %r2400 = load i64, ptr %t2398
  %r2401 = load i64, ptr %t2399
  %r2402 = call i64 @rt_wquotient(i64 %r2400, i64 %r2401, i64 7)
  store i64 %r2402, ptr %t2403
  store i64 64, ptr %t2404
  %r2405 = load i64, ptr %t2403
  %r2406 = load i64, ptr %t2404
  %r2407 = call i64 @rt_wremainder(i64 %r2405, i64 %r2406, i64 7)
  store i64 %r2407, ptr %t2408
  %r2409 = load i64, ptr %t2396
  %r2410 = load i64, ptr %t2408
  %r2411 = call i64 @rt_wadd(i64 %r2409, i64 %r2410, i64 7)
  store i64 %r2411, ptr %t2412
  %r2413 = load i64, ptr %t2412
  %r2414 = call i64 @rt_poke8(i64 %r2395,i64 %r2413)
  store i64 %r2414, ptr %t2415
  store i64 0, ptr %t2292
  br label %L2295
L2295:
  %r2416 = load i64, ptr %t2292
  store i64 %r2416, ptr %t2260
  br label %L2263
L2263:
  %r2417 = load i64, ptr %t2249
  store i64 %r2417, ptr %t2418
  %r2419 = load i64, ptr %t2217
  store i64 %r2419, ptr %t2420
  %r2421 = load i64, ptr %t2418
  %r2422 = load i64, ptr %t2420
  %r2423 = call i64 @rt_wadd(i64 %r2421, i64 %r2422, i64 7)
  store i64 %r2423, ptr %t2424
  store i64 1, ptr %t2425
  %r2426 = load i64, ptr %t2424
  %r2427 = load i64, ptr %t2425
  %r2428 = call i64 @rt_wsub(i64 %r2426, i64 %r2427, i64 7)
  store i64 %r2428, ptr %t2429
  %r2430 = load i64, ptr %t2429
  store i64 128, ptr %t2431
  %r2432 = load i64, ptr %t2142
  store i64 %r2432, ptr %t2433
  store i64 64, ptr %t2434
  %r2435 = load i64, ptr %t2433
  %r2436 = load i64, ptr %t2434
  %r2437 = call i64 @rt_wremainder(i64 %r2435, i64 %r2436, i64 7)
  store i64 %r2437, ptr %t2438
  %r2439 = load i64, ptr %t2431
  %r2440 = load i64, ptr %t2438
  %r2441 = call i64 @rt_wadd(i64 %r2439, i64 %r2440, i64 7)
  store i64 %r2441, ptr %t2442
  %r2443 = load i64, ptr %t2442
  %r2444 = call i64 @rt_poke8(i64 %r2430,i64 %r2443)
  store i64 %r2444, ptr %t2445
  %r2446 = load i64, ptr %t2173
  store i64 %r2446, ptr %t2447
  %r2448 = load i64, ptr %t2447
  %r2449 = load i64, ptr %t2180
  store i64 %r2449, ptr %t2450
  %r2451 = load i64, ptr %t2217
  store i64 %r2451, ptr %t2452
  %r2453 = load i64, ptr %t2450
  %r2454 = load i64, ptr %t2452
  %r2455 = call i64 @rt_wadd(i64 %r2453, i64 %r2454, i64 7)
  store i64 %r2455, ptr %t2456
  %r2457 = load i64, ptr %t2456
  %r2458 = call i64 @rt_poke(i64 %r2448,i64 %r2457)
  store i64 %r2458, ptr %t2459
  store i64 0, ptr %t2460
  %r2461 = load i64, ptr %t2460
  ret i64 %r2461
}
define i64 @rt_str_len(i64 %a89) {
entry:
  %t2462 = alloca i64
  %t2464 = alloca i64
  %t2467 = alloca i64
  %t2470 = alloca i64
  store i64 %a89, ptr %t2462
  %r2463 = load i64, ptr %t2462
  store i64 %r2463, ptr %t2464
  %r2465 = load i64, ptr %t2464
  %r2466 = call i64 @rt_sv_obj(i64 %r2465)
  store i64 %r2466, ptr %t2467
  %r2468 = load i64, ptr %t2467
  %r2469 = call i64 @rt_peek(i64 %r2468)
  store i64 %r2469, ptr %t2470
  %r2471 = load i64, ptr %t2470
  ret i64 %r2471
}
define i64 @rt_str_cstr(i64 %a90) {
entry:
  %t2472 = alloca i64
  %t2474 = alloca i64
  %t2477 = alloca i64
  %t2479 = alloca i64
  %t2481 = alloca i64
  %t2484 = alloca i64
  %t2487 = alloca i64
  %t2488 = alloca i64
  %t2492 = alloca i64
  %t2495 = alloca i64
  %t2497 = alloca i64
  %t2499 = alloca i64
  %t2502 = alloca i64
  %t2505 = alloca i64
  %t2507 = alloca i64
  %t2510 = alloca i64
  %t2514 = alloca i64
  %t2516 = alloca i64
  %t2519 = alloca i64
  %t2521 = alloca i64
  %t2523 = alloca i64
  %t2526 = alloca i64
  %t2529 = alloca i64
  store i64 %a90, ptr %t2472
  %r2473 = load i64, ptr %t2472
  store i64 %r2473, ptr %t2474
  %r2475 = load i64, ptr %t2474
  %r2476 = call i64 @rt_sv_obj(i64 %r2475)
  store i64 %r2476, ptr %t2477
  %r2478 = load i64, ptr %t2477
  store i64 %r2478, ptr %t2479
  %r2480 = load i64, ptr %t2479
  store i64 %r2480, ptr %t2481
  %r2482 = load i64, ptr %t2481
  %r2483 = load i64, ptr %t2479
  store i64 %r2483, ptr %t2484
  %r2485 = load i64, ptr %t2484
  %r2486 = call i64 @rt_peek(i64 %r2485)
  store i64 %r2486, ptr %t2487
  store i64 1, ptr %t2488
  %r2489 = load i64, ptr %t2487
  %r2490 = load i64, ptr %t2488
  %r2491 = call i64 @rt_wadd(i64 %r2489, i64 %r2490, i64 7)
  store i64 %r2491, ptr %t2492
  %r2493 = load i64, ptr %t2492
  %r2494 = call i64 @rt_s_reserve(i64 %r2482,i64 %r2493)
  store i64 %r2494, ptr %t2495
  %r2496 = load i64, ptr %t2479
  store i64 %r2496, ptr %t2497
  %r2498 = load i64, ptr %t2497
  store i64 2, ptr %t2499
  %r2500 = load i64, ptr %t2499
  %r2501 = call i64 @rt_at(i64 %r2498,i64 %r2500)
  store i64 %r2501, ptr %t2502
  %r2503 = load i64, ptr %t2502
  %r2504 = call i64 @rt_peek(i64 %r2503)
  store i64 %r2504, ptr %t2505
  %r2506 = load i64, ptr %t2479
  store i64 %r2506, ptr %t2507
  %r2508 = load i64, ptr %t2507
  %r2509 = call i64 @rt_peek(i64 %r2508)
  store i64 %r2509, ptr %t2510
  %r2511 = load i64, ptr %t2505
  %r2512 = load i64, ptr %t2510
  %r2513 = call i64 @rt_wadd(i64 %r2511, i64 %r2512, i64 7)
  store i64 %r2513, ptr %t2514
  %r2515 = load i64, ptr %t2514
  store i64 0, ptr %t2516
  %r2517 = load i64, ptr %t2516
  %r2518 = call i64 @rt_poke8(i64 %r2515,i64 %r2517)
  store i64 %r2518, ptr %t2519
  %r2520 = load i64, ptr %t2479
  store i64 %r2520, ptr %t2521
  %r2522 = load i64, ptr %t2521
  store i64 2, ptr %t2523
  %r2524 = load i64, ptr %t2523
  %r2525 = call i64 @rt_at(i64 %r2522,i64 %r2524)
  store i64 %r2525, ptr %t2526
  %r2527 = load i64, ptr %t2526
  %r2528 = call i64 @rt_peek(i64 %r2527)
  store i64 %r2528, ptr %t2529
  %r2530 = load i64, ptr %t2529
  ret i64 %r2530
}
define i64 @rt_s_append(i64 %a91,i64 %a92,i64 %a93) {
entry:
  %t2531 = alloca i64
  %t2532 = alloca i64
  %t2533 = alloca i64
  %t2535 = alloca i64
  %t2538 = alloca i64
  %t2540 = alloca i64
  %t2542 = alloca i64
  %t2545 = alloca i64
  %t2547 = alloca i64
  %t2549 = alloca i64
  %t2550 = alloca i64
  %t2555 = alloca i64
  %t2563 = alloca i64
  %t2566 = alloca i64
  %t2568 = alloca i64
  %t2572 = alloca i64
  %t2575 = alloca i64
  %t2577 = alloca i64
  %t2579 = alloca i64
  %t2582 = alloca i64
  %t2585 = alloca i64
  %t2587 = alloca i64
  %t2591 = alloca i64
  %t2594 = alloca i64
  %t2597 = alloca i64
  %t2603 = alloca i64
  %t2558 = alloca i64
  %t2605 = alloca i64
  %t2608 = alloca i64
  %t2610 = alloca i64
  %t2614 = alloca i64
  %t2617 = alloca i64
  store i64 %a91, ptr %t2531
  store i64 %a92, ptr %t2532
  store i64 %a93, ptr %t2533
  %r2534 = load i64, ptr %t2531
  store i64 %r2534, ptr %t2535
  %r2536 = load i64, ptr %t2535
  %r2537 = call i64 @rt_sv_obj(i64 %r2536)
  store i64 %r2537, ptr %t2538
  %r2539 = load i64, ptr %t2538
  store i64 %r2539, ptr %t2540
  %r2541 = load i64, ptr %t2540
  store i64 %r2541, ptr %t2542
  %r2543 = load i64, ptr %t2542
  %r2544 = call i64 @rt_peek(i64 %r2543)
  store i64 %r2544, ptr %t2545
  %r2546 = load i64, ptr %t2545
  store i64 %r2546, ptr %t2547
  %r2548 = load i64, ptr %t2533
  store i64 %r2548, ptr %t2549
  store i64 0, ptr %t2550
  %r2551 = load i64, ptr %t2549
  %r2552 = load i64, ptr %t2550
  %r2553 = icmp sgt i64 %r2551, %r2552
  %r2554 = zext i1 %r2553 to i64
  store i64 %r2554, ptr %t2555
  %r2556 = load i64, ptr %t2555
  %r2557 = icmp ne i64 %r2556, 0
  store i64 zeroinitializer, ptr %t2558
  br i1 %r2557, label %L2559, label %L2561
L2559:
  %r2562 = load i64, ptr %t2540
  store i64 %r2562, ptr %t2563
  %r2564 = load i64, ptr %t2563
  %r2565 = load i64, ptr %t2547
  store i64 %r2565, ptr %t2566
  %r2567 = load i64, ptr %t2533
  store i64 %r2567, ptr %t2568
  %r2569 = load i64, ptr %t2566
  %r2570 = load i64, ptr %t2568
  %r2571 = call i64 @rt_wadd(i64 %r2569, i64 %r2570, i64 7)
  store i64 %r2571, ptr %t2572
  %r2573 = load i64, ptr %t2572
  %r2574 = call i64 @rt_s_reserve(i64 %r2564,i64 %r2573)
  store i64 %r2574, ptr %t2575
  %r2576 = load i64, ptr %t2540
  store i64 %r2576, ptr %t2577
  %r2578 = load i64, ptr %t2577
  store i64 2, ptr %t2579
  %r2580 = load i64, ptr %t2579
  %r2581 = call i64 @rt_at(i64 %r2578,i64 %r2580)
  store i64 %r2581, ptr %t2582
  %r2583 = load i64, ptr %t2582
  %r2584 = call i64 @rt_peek(i64 %r2583)
  store i64 %r2584, ptr %t2585
  %r2586 = load i64, ptr %t2547
  store i64 %r2586, ptr %t2587
  %r2588 = load i64, ptr %t2585
  %r2589 = load i64, ptr %t2587
  %r2590 = call i64 @rt_wadd(i64 %r2588, i64 %r2589, i64 7)
  store i64 %r2590, ptr %t2591
  %r2592 = load i64, ptr %t2591
  %r2593 = load i64, ptr %t2532
  store i64 %r2593, ptr %t2594
  %r2595 = load i64, ptr %t2594
  %r2596 = load i64, ptr %t2533
  store i64 %r2596, ptr %t2597
  %r2598 = load i64, ptr %t2597
  %r2599 = load i64, ptr %t2591
  %r2600 = load i64, ptr %t2594
  %r2601 = load i64, ptr %t2597
  %r2602 = call i64 @memcpy(i64 %r2599, i64 %r2600, i64 %r2601)
  store i64 %r2602, ptr %t2603
  store i64 0, ptr %t2558
  br label %L2561
L2561:
  %r2604 = load i64, ptr %t2540
  store i64 %r2604, ptr %t2605
  %r2606 = load i64, ptr %t2605
  %r2607 = load i64, ptr %t2547
  store i64 %r2607, ptr %t2608
  %r2609 = load i64, ptr %t2533
  store i64 %r2609, ptr %t2610
  %r2611 = load i64, ptr %t2608
  %r2612 = load i64, ptr %t2610
  %r2613 = call i64 @rt_wadd(i64 %r2611, i64 %r2612, i64 7)
  store i64 %r2613, ptr %t2614
  %r2615 = load i64, ptr %t2614
  %r2616 = call i64 @rt_poke(i64 %r2606,i64 %r2615)
  store i64 %r2616, ptr %t2617
  ret i64 0
}
define i64 @rt_str_push_handle(i64 %a94,i64 %a95) {
entry:
  %t2618 = alloca i64
  %t2619 = alloca i64
  %t2621 = alloca i64
  %t2624 = alloca i64
  %t2627 = alloca i64
  %t2629 = alloca i64
  %t2631 = alloca i64
  %t2634 = alloca i64
  %t2636 = alloca i64
  %t2638 = alloca i64
  %t2641 = alloca i64
  %t2643 = alloca i64
  %t2645 = alloca i64
  %t2646 = alloca i64
  %t2651 = alloca i64
  %t2659 = alloca i64
  %t2662 = alloca i64
  %t2664 = alloca i64
  %t2668 = alloca i64
  %t2671 = alloca i64
  %t2673 = alloca i64
  %t2675 = alloca i64
  %t2678 = alloca i64
  %t2681 = alloca i64
  %t2683 = alloca i64
  %t2687 = alloca i64
  %t2690 = alloca i64
  %t2693 = alloca i64
  %t2695 = alloca i64
  %t2698 = alloca i64
  %t2701 = alloca i64
  %t2704 = alloca i64
  %t2710 = alloca i64
  %t2654 = alloca i64
  %t2712 = alloca i64
  %t2715 = alloca i64
  %t2717 = alloca i64
  %t2721 = alloca i64
  %t2724 = alloca i64
  %t2725 = alloca i64
  store i64 %a94, ptr %t2618
  store i64 %a95, ptr %t2619
  %r2620 = load i64, ptr %t2619
  store i64 %r2620, ptr %t2621
  %r2622 = load i64, ptr %t2621
  %r2623 = call i64 @rt_sv_obj(i64 %r2622)
  store i64 %r2623, ptr %t2624
  %r2625 = load i64, ptr %t2624
  %r2626 = call i64 @rt_peek(i64 %r2625)
  store i64 %r2626, ptr %t2627
  %r2628 = load i64, ptr %t2627
  store i64 %r2628, ptr %t2629
  %r2630 = load i64, ptr %t2618
  store i64 %r2630, ptr %t2631
  %r2632 = load i64, ptr %t2631
  %r2633 = call i64 @rt_sv_obj(i64 %r2632)
  store i64 %r2633, ptr %t2634
  %r2635 = load i64, ptr %t2634
  store i64 %r2635, ptr %t2636
  %r2637 = load i64, ptr %t2636
  store i64 %r2637, ptr %t2638
  %r2639 = load i64, ptr %t2638
  %r2640 = call i64 @rt_peek(i64 %r2639)
  store i64 %r2640, ptr %t2641
  %r2642 = load i64, ptr %t2641
  store i64 %r2642, ptr %t2643
  %r2644 = load i64, ptr %t2629
  store i64 %r2644, ptr %t2645
  store i64 0, ptr %t2646
  %r2647 = load i64, ptr %t2645
  %r2648 = load i64, ptr %t2646
  %r2649 = icmp sgt i64 %r2647, %r2648
  %r2650 = zext i1 %r2649 to i64
  store i64 %r2650, ptr %t2651
  %r2652 = load i64, ptr %t2651
  %r2653 = icmp ne i64 %r2652, 0
  store i64 zeroinitializer, ptr %t2654
  br i1 %r2653, label %L2655, label %L2657
L2655:
  %r2658 = load i64, ptr %t2636
  store i64 %r2658, ptr %t2659
  %r2660 = load i64, ptr %t2659
  %r2661 = load i64, ptr %t2643
  store i64 %r2661, ptr %t2662
  %r2663 = load i64, ptr %t2629
  store i64 %r2663, ptr %t2664
  %r2665 = load i64, ptr %t2662
  %r2666 = load i64, ptr %t2664
  %r2667 = call i64 @rt_wadd(i64 %r2665, i64 %r2666, i64 7)
  store i64 %r2667, ptr %t2668
  %r2669 = load i64, ptr %t2668
  %r2670 = call i64 @rt_s_reserve(i64 %r2660,i64 %r2669)
  store i64 %r2670, ptr %t2671
  %r2672 = load i64, ptr %t2636
  store i64 %r2672, ptr %t2673
  %r2674 = load i64, ptr %t2673
  store i64 2, ptr %t2675
  %r2676 = load i64, ptr %t2675
  %r2677 = call i64 @rt_at(i64 %r2674,i64 %r2676)
  store i64 %r2677, ptr %t2678
  %r2679 = load i64, ptr %t2678
  %r2680 = call i64 @rt_peek(i64 %r2679)
  store i64 %r2680, ptr %t2681
  %r2682 = load i64, ptr %t2643
  store i64 %r2682, ptr %t2683
  %r2684 = load i64, ptr %t2681
  %r2685 = load i64, ptr %t2683
  %r2686 = call i64 @rt_wadd(i64 %r2684, i64 %r2685, i64 7)
  store i64 %r2686, ptr %t2687
  %r2688 = load i64, ptr %t2687
  %r2689 = load i64, ptr %t2619
  store i64 %r2689, ptr %t2690
  %r2691 = load i64, ptr %t2690
  %r2692 = call i64 @rt_sv_obj(i64 %r2691)
  store i64 %r2692, ptr %t2693
  %r2694 = load i64, ptr %t2693
  store i64 2, ptr %t2695
  %r2696 = load i64, ptr %t2695
  %r2697 = call i64 @rt_at(i64 %r2694,i64 %r2696)
  store i64 %r2697, ptr %t2698
  %r2699 = load i64, ptr %t2698
  %r2700 = call i64 @rt_peek(i64 %r2699)
  store i64 %r2700, ptr %t2701
  %r2702 = load i64, ptr %t2701
  %r2703 = load i64, ptr %t2629
  store i64 %r2703, ptr %t2704
  %r2705 = load i64, ptr %t2704
  %r2706 = load i64, ptr %t2687
  %r2707 = load i64, ptr %t2701
  %r2708 = load i64, ptr %t2704
  %r2709 = call i64 @memcpy(i64 %r2706, i64 %r2707, i64 %r2708)
  store i64 %r2709, ptr %t2710
  store i64 0, ptr %t2654
  br label %L2657
L2657:
  %r2711 = load i64, ptr %t2636
  store i64 %r2711, ptr %t2712
  %r2713 = load i64, ptr %t2712
  %r2714 = load i64, ptr %t2643
  store i64 %r2714, ptr %t2715
  %r2716 = load i64, ptr %t2629
  store i64 %r2716, ptr %t2717
  %r2718 = load i64, ptr %t2715
  %r2719 = load i64, ptr %t2717
  %r2720 = call i64 @rt_wadd(i64 %r2718, i64 %r2719, i64 7)
  store i64 %r2720, ptr %t2721
  %r2722 = load i64, ptr %t2721
  %r2723 = call i64 @rt_poke(i64 %r2713,i64 %r2722)
  store i64 %r2723, ptr %t2724
  store i64 0, ptr %t2725
  %r2726 = load i64, ptr %t2725
  ret i64 %r2726
}
define i64 @rt_str_push_cstr(i64 %a96,i64 %a97) {
entry:
  %t2727 = alloca i64
  %t2728 = alloca i64
  %t2729 = alloca i64
  %t2731 = alloca i64
  %t2736 = alloca i64
  %t2738 = alloca i64
  %t2742 = alloca i64
  %t2745 = alloca i64
  %t2746 = alloca i64
  %t2751 = alloca i64
  %t2754 = alloca i64
  %t2758 = alloca i64
  %t2761 = alloca i64
  %t2764 = alloca i64
  %t2767 = alloca i64
  %t2770 = alloca i64
  %t2771 = alloca i64
  store i64 %a96, ptr %t2727
  store i64 %a97, ptr %t2728
  store i64 0, ptr %t2729
  %r2730 = load i64, ptr %t2729
  store i64 %r2730, ptr %t2731
  br label %L2732
L2732:
  %r2735 = load i64, ptr %t2728
  store i64 %r2735, ptr %t2736
  %r2737 = load i64, ptr %t2731
  store i64 %r2737, ptr %t2738
  %r2739 = load i64, ptr %t2736
  %r2740 = load i64, ptr %t2738
  %r2741 = call i64 @rt_wadd(i64 %r2739, i64 %r2740, i64 7)
  store i64 %r2741, ptr %t2742
  %r2743 = load i64, ptr %t2742
  %r2744 = call i64 @rt_peek8(i64 %r2743)
  store i64 %r2744, ptr %t2745
  store i64 0, ptr %t2746
  %r2747 = load i64, ptr %t2745
  %r2748 = load i64, ptr %t2746
  %r2749 = icmp ne i64 %r2747, %r2748
  %r2750 = zext i1 %r2749 to i64
  store i64 %r2750, ptr %t2751
  %r2752 = load i64, ptr %t2751
  %r2753 = icmp ne i64 %r2752, 0
  br i1 %r2753, label %L2733, label %L2734
L2733:
  store i64 1, ptr %t2754
  %r2755 = load i64, ptr %t2731
  %r2756 = load i64, ptr %t2754
  %r2757 = call i64 @rt_wadd(i64 %r2755, i64 %r2756, i64 7)
  store i64 %r2757, ptr %t2758
  %r2759 = load i64, ptr %t2758
  store i64 %r2759, ptr %t2731
  br label %L2732
L2734:
  %r2760 = load i64, ptr %t2727
  store i64 %r2760, ptr %t2761
  %r2762 = load i64, ptr %t2761
  %r2763 = load i64, ptr %t2728
  store i64 %r2763, ptr %t2764
  %r2765 = load i64, ptr %t2764
  %r2766 = load i64, ptr %t2731
  store i64 %r2766, ptr %t2767
  %r2768 = load i64, ptr %t2767
  %r2769 = call i64 @rt_s_append(i64 %r2762,i64 %r2765,i64 %r2768)
  store i64 %r2769, ptr %t2770
  store i64 0, ptr %t2771
  %r2772 = load i64, ptr %t2771
  ret i64 %r2772
}
define i64 @rt_decimal_digits(i64 %a98) {
entry:
  %t2773 = alloca i64
  %t2775 = alloca i64
  %t2776 = alloca i64
  %t2781 = alloca i64
  %t2789 = alloca i64
  %t2790 = alloca i64
  %t2795 = alloca i64
  %t2803 = alloca i64
  %t2804 = alloca i64
  %t2809 = alloca i64
  %t2816 = alloca i64
  %t2812 = alloca i64
  %t2820 = alloca i64
  %t2821 = alloca i64
  %t2826 = alloca i64
  %t2833 = alloca i64
  %t2829 = alloca i64
  %t2837 = alloca i64
  %t2838 = alloca i64
  %t2843 = alloca i64
  %t2850 = alloca i64
  %t2846 = alloca i64
  %t2854 = alloca i64
  %t2855 = alloca i64
  %t2860 = alloca i64
  %t2867 = alloca i64
  %t2863 = alloca i64
  %t2870 = alloca i64
  %t2798 = alloca i64
  %t2874 = alloca i64
  %t2875 = alloca i64
  %t2880 = alloca i64
  %t2887 = alloca i64
  %t2883 = alloca i64
  %t2891 = alloca i64
  %t2892 = alloca i64
  %t2897 = alloca i64
  %t2904 = alloca i64
  %t2900 = alloca i64
  %t2908 = alloca i64
  %t2909 = alloca i64
  %t2914 = alloca i64
  %t2921 = alloca i64
  %t2917 = alloca i64
  %t2925 = alloca i64
  %t2926 = alloca i64
  %t2931 = alloca i64
  %t2938 = alloca i64
  %t2934 = alloca i64
  %t2941 = alloca i64
  %t2784 = alloca i64
  %t2945 = alloca i64
  %t2946 = alloca i64
  %t2951 = alloca i64
  %t2959 = alloca i64
  %t2960 = alloca i64
  %t2965 = alloca i64
  %t2972 = alloca i64
  %t2968 = alloca i64
  %t2976 = alloca i64
  %t2977 = alloca i64
  %t2982 = alloca i64
  %t2989 = alloca i64
  %t2985 = alloca i64
  %t2993 = alloca i64
  %t2994 = alloca i64
  %t2999 = alloca i64
  %t3006 = alloca i64
  %t3002 = alloca i64
  %t3010 = alloca i64
  %t3011 = alloca i64
  %t3016 = alloca i64
  %t3023 = alloca i64
  %t3019 = alloca i64
  %t3026 = alloca i64
  %t2954 = alloca i64
  %t3030 = alloca i64
  %t3031 = alloca i64
  %t3036 = alloca i64
  %t3043 = alloca i64
  %t3039 = alloca i64
  %t3047 = alloca i64
  %t3048 = alloca i64
  %t3053 = alloca i64
  %t3060 = alloca i64
  %t3056 = alloca i64
  %t3064 = alloca i64
  %t3065 = alloca i64
  %t3070 = alloca i64
  %t3077 = alloca i64
  %t3073 = alloca i64
  %t3080 = alloca i64
  store i64 %a98, ptr %t2773
  %r2774 = load i64, ptr %t2773
  store i64 %r2774, ptr %t2775
  store i64 -10000000000, ptr %t2776
  %r2777 = load i64, ptr %t2775
  %r2778 = load i64, ptr %t2776
  %r2779 = icmp sgt i64 %r2777, %r2778
  %r2780 = zext i1 %r2779 to i64
  store i64 %r2780, ptr %t2781
  %r2782 = load i64, ptr %t2781
  %r2783 = icmp ne i64 %r2782, 0
  store i64 zeroinitializer, ptr %t2784
  br i1 %r2783, label %L2785, label %L2787
L2785:
  %r2788 = load i64, ptr %t2773
  store i64 %r2788, ptr %t2789
  store i64 -100000, ptr %t2790
  %r2791 = load i64, ptr %t2789
  %r2792 = load i64, ptr %t2790
  %r2793 = icmp sgt i64 %r2791, %r2792
  %r2794 = zext i1 %r2793 to i64
  store i64 %r2794, ptr %t2795
  %r2796 = load i64, ptr %t2795
  %r2797 = icmp ne i64 %r2796, 0
  store i64 zeroinitializer, ptr %t2798
  br i1 %r2797, label %L2799, label %L2801
L2799:
  %r2802 = load i64, ptr %t2773
  store i64 %r2802, ptr %t2803
  store i64 -10, ptr %t2804
  %r2805 = load i64, ptr %t2803
  %r2806 = load i64, ptr %t2804
  %r2807 = icmp sgt i64 %r2805, %r2806
  %r2808 = zext i1 %r2807 to i64
  store i64 %r2808, ptr %t2809
  %r2810 = load i64, ptr %t2809
  %r2811 = icmp ne i64 %r2810, 0
  store i64 zeroinitializer, ptr %t2812
  br i1 %r2811, label %L2813, label %L2815
L2813:
  store i64 1, ptr %t2816
  %r2817 = load i64, ptr %t2816
  ret i64 %r2817
L2818:
  store i64 0, ptr %t2812
  br label %L2815
L2815:
  %r2819 = load i64, ptr %t2773
  store i64 %r2819, ptr %t2820
  store i64 -100, ptr %t2821
  %r2822 = load i64, ptr %t2820
  %r2823 = load i64, ptr %t2821
  %r2824 = icmp sgt i64 %r2822, %r2823
  %r2825 = zext i1 %r2824 to i64
  store i64 %r2825, ptr %t2826
  %r2827 = load i64, ptr %t2826
  %r2828 = icmp ne i64 %r2827, 0
  store i64 zeroinitializer, ptr %t2829
  br i1 %r2828, label %L2830, label %L2832
L2830:
  store i64 2, ptr %t2833
  %r2834 = load i64, ptr %t2833
  ret i64 %r2834
L2835:
  store i64 0, ptr %t2829
  br label %L2832
L2832:
  %r2836 = load i64, ptr %t2773
  store i64 %r2836, ptr %t2837
  store i64 -1000, ptr %t2838
  %r2839 = load i64, ptr %t2837
  %r2840 = load i64, ptr %t2838
  %r2841 = icmp sgt i64 %r2839, %r2840
  %r2842 = zext i1 %r2841 to i64
  store i64 %r2842, ptr %t2843
  %r2844 = load i64, ptr %t2843
  %r2845 = icmp ne i64 %r2844, 0
  store i64 zeroinitializer, ptr %t2846
  br i1 %r2845, label %L2847, label %L2849
L2847:
  store i64 3, ptr %t2850
  %r2851 = load i64, ptr %t2850
  ret i64 %r2851
L2852:
  store i64 0, ptr %t2846
  br label %L2849
L2849:
  %r2853 = load i64, ptr %t2773
  store i64 %r2853, ptr %t2854
  store i64 -10000, ptr %t2855
  %r2856 = load i64, ptr %t2854
  %r2857 = load i64, ptr %t2855
  %r2858 = icmp sgt i64 %r2856, %r2857
  %r2859 = zext i1 %r2858 to i64
  store i64 %r2859, ptr %t2860
  %r2861 = load i64, ptr %t2860
  %r2862 = icmp ne i64 %r2861, 0
  store i64 zeroinitializer, ptr %t2863
  br i1 %r2862, label %L2864, label %L2866
L2864:
  store i64 4, ptr %t2867
  %r2868 = load i64, ptr %t2867
  ret i64 %r2868
L2869:
  store i64 0, ptr %t2863
  br label %L2866
L2866:
  store i64 5, ptr %t2870
  %r2871 = load i64, ptr %t2870
  ret i64 %r2871
L2872:
  store i64 0, ptr %t2798
  br label %L2801
L2801:
  %r2873 = load i64, ptr %t2773
  store i64 %r2873, ptr %t2874
  store i64 -1000000, ptr %t2875
  %r2876 = load i64, ptr %t2874
  %r2877 = load i64, ptr %t2875
  %r2878 = icmp sgt i64 %r2876, %r2877
  %r2879 = zext i1 %r2878 to i64
  store i64 %r2879, ptr %t2880
  %r2881 = load i64, ptr %t2880
  %r2882 = icmp ne i64 %r2881, 0
  store i64 zeroinitializer, ptr %t2883
  br i1 %r2882, label %L2884, label %L2886
L2884:
  store i64 6, ptr %t2887
  %r2888 = load i64, ptr %t2887
  ret i64 %r2888
L2889:
  store i64 0, ptr %t2883
  br label %L2886
L2886:
  %r2890 = load i64, ptr %t2773
  store i64 %r2890, ptr %t2891
  store i64 -10000000, ptr %t2892
  %r2893 = load i64, ptr %t2891
  %r2894 = load i64, ptr %t2892
  %r2895 = icmp sgt i64 %r2893, %r2894
  %r2896 = zext i1 %r2895 to i64
  store i64 %r2896, ptr %t2897
  %r2898 = load i64, ptr %t2897
  %r2899 = icmp ne i64 %r2898, 0
  store i64 zeroinitializer, ptr %t2900
  br i1 %r2899, label %L2901, label %L2903
L2901:
  store i64 7, ptr %t2904
  %r2905 = load i64, ptr %t2904
  ret i64 %r2905
L2906:
  store i64 0, ptr %t2900
  br label %L2903
L2903:
  %r2907 = load i64, ptr %t2773
  store i64 %r2907, ptr %t2908
  store i64 -100000000, ptr %t2909
  %r2910 = load i64, ptr %t2908
  %r2911 = load i64, ptr %t2909
  %r2912 = icmp sgt i64 %r2910, %r2911
  %r2913 = zext i1 %r2912 to i64
  store i64 %r2913, ptr %t2914
  %r2915 = load i64, ptr %t2914
  %r2916 = icmp ne i64 %r2915, 0
  store i64 zeroinitializer, ptr %t2917
  br i1 %r2916, label %L2918, label %L2920
L2918:
  store i64 8, ptr %t2921
  %r2922 = load i64, ptr %t2921
  ret i64 %r2922
L2923:
  store i64 0, ptr %t2917
  br label %L2920
L2920:
  %r2924 = load i64, ptr %t2773
  store i64 %r2924, ptr %t2925
  store i64 -1000000000, ptr %t2926
  %r2927 = load i64, ptr %t2925
  %r2928 = load i64, ptr %t2926
  %r2929 = icmp sgt i64 %r2927, %r2928
  %r2930 = zext i1 %r2929 to i64
  store i64 %r2930, ptr %t2931
  %r2932 = load i64, ptr %t2931
  %r2933 = icmp ne i64 %r2932, 0
  store i64 zeroinitializer, ptr %t2934
  br i1 %r2933, label %L2935, label %L2937
L2935:
  store i64 9, ptr %t2938
  %r2939 = load i64, ptr %t2938
  ret i64 %r2939
L2940:
  store i64 0, ptr %t2934
  br label %L2937
L2937:
  store i64 10, ptr %t2941
  %r2942 = load i64, ptr %t2941
  ret i64 %r2942
L2943:
  store i64 0, ptr %t2784
  br label %L2787
L2787:
  %r2944 = load i64, ptr %t2773
  store i64 %r2944, ptr %t2945
  store i64 -1000000000000000, ptr %t2946
  %r2947 = load i64, ptr %t2945
  %r2948 = load i64, ptr %t2946
  %r2949 = icmp sgt i64 %r2947, %r2948
  %r2950 = zext i1 %r2949 to i64
  store i64 %r2950, ptr %t2951
  %r2952 = load i64, ptr %t2951
  %r2953 = icmp ne i64 %r2952, 0
  store i64 zeroinitializer, ptr %t2954
  br i1 %r2953, label %L2955, label %L2957
L2955:
  %r2958 = load i64, ptr %t2773
  store i64 %r2958, ptr %t2959
  store i64 -100000000000, ptr %t2960
  %r2961 = load i64, ptr %t2959
  %r2962 = load i64, ptr %t2960
  %r2963 = icmp sgt i64 %r2961, %r2962
  %r2964 = zext i1 %r2963 to i64
  store i64 %r2964, ptr %t2965
  %r2966 = load i64, ptr %t2965
  %r2967 = icmp ne i64 %r2966, 0
  store i64 zeroinitializer, ptr %t2968
  br i1 %r2967, label %L2969, label %L2971
L2969:
  store i64 11, ptr %t2972
  %r2973 = load i64, ptr %t2972
  ret i64 %r2973
L2974:
  store i64 0, ptr %t2968
  br label %L2971
L2971:
  %r2975 = load i64, ptr %t2773
  store i64 %r2975, ptr %t2976
  store i64 -1000000000000, ptr %t2977
  %r2978 = load i64, ptr %t2976
  %r2979 = load i64, ptr %t2977
  %r2980 = icmp sgt i64 %r2978, %r2979
  %r2981 = zext i1 %r2980 to i64
  store i64 %r2981, ptr %t2982
  %r2983 = load i64, ptr %t2982
  %r2984 = icmp ne i64 %r2983, 0
  store i64 zeroinitializer, ptr %t2985
  br i1 %r2984, label %L2986, label %L2988
L2986:
  store i64 12, ptr %t2989
  %r2990 = load i64, ptr %t2989
  ret i64 %r2990
L2991:
  store i64 0, ptr %t2985
  br label %L2988
L2988:
  %r2992 = load i64, ptr %t2773
  store i64 %r2992, ptr %t2993
  store i64 -10000000000000, ptr %t2994
  %r2995 = load i64, ptr %t2993
  %r2996 = load i64, ptr %t2994
  %r2997 = icmp sgt i64 %r2995, %r2996
  %r2998 = zext i1 %r2997 to i64
  store i64 %r2998, ptr %t2999
  %r3000 = load i64, ptr %t2999
  %r3001 = icmp ne i64 %r3000, 0
  store i64 zeroinitializer, ptr %t3002
  br i1 %r3001, label %L3003, label %L3005
L3003:
  store i64 13, ptr %t3006
  %r3007 = load i64, ptr %t3006
  ret i64 %r3007
L3008:
  store i64 0, ptr %t3002
  br label %L3005
L3005:
  %r3009 = load i64, ptr %t2773
  store i64 %r3009, ptr %t3010
  store i64 -100000000000000, ptr %t3011
  %r3012 = load i64, ptr %t3010
  %r3013 = load i64, ptr %t3011
  %r3014 = icmp sgt i64 %r3012, %r3013
  %r3015 = zext i1 %r3014 to i64
  store i64 %r3015, ptr %t3016
  %r3017 = load i64, ptr %t3016
  %r3018 = icmp ne i64 %r3017, 0
  store i64 zeroinitializer, ptr %t3019
  br i1 %r3018, label %L3020, label %L3022
L3020:
  store i64 14, ptr %t3023
  %r3024 = load i64, ptr %t3023
  ret i64 %r3024
L3025:
  store i64 0, ptr %t3019
  br label %L3022
L3022:
  store i64 15, ptr %t3026
  %r3027 = load i64, ptr %t3026
  ret i64 %r3027
L3028:
  store i64 0, ptr %t2954
  br label %L2957
L2957:
  %r3029 = load i64, ptr %t2773
  store i64 %r3029, ptr %t3030
  store i64 -10000000000000000, ptr %t3031
  %r3032 = load i64, ptr %t3030
  %r3033 = load i64, ptr %t3031
  %r3034 = icmp sgt i64 %r3032, %r3033
  %r3035 = zext i1 %r3034 to i64
  store i64 %r3035, ptr %t3036
  %r3037 = load i64, ptr %t3036
  %r3038 = icmp ne i64 %r3037, 0
  store i64 zeroinitializer, ptr %t3039
  br i1 %r3038, label %L3040, label %L3042
L3040:
  store i64 16, ptr %t3043
  %r3044 = load i64, ptr %t3043
  ret i64 %r3044
L3045:
  store i64 0, ptr %t3039
  br label %L3042
L3042:
  %r3046 = load i64, ptr %t2773
  store i64 %r3046, ptr %t3047
  store i64 -100000000000000000, ptr %t3048
  %r3049 = load i64, ptr %t3047
  %r3050 = load i64, ptr %t3048
  %r3051 = icmp sgt i64 %r3049, %r3050
  %r3052 = zext i1 %r3051 to i64
  store i64 %r3052, ptr %t3053
  %r3054 = load i64, ptr %t3053
  %r3055 = icmp ne i64 %r3054, 0
  store i64 zeroinitializer, ptr %t3056
  br i1 %r3055, label %L3057, label %L3059
L3057:
  store i64 17, ptr %t3060
  %r3061 = load i64, ptr %t3060
  ret i64 %r3061
L3062:
  store i64 0, ptr %t3056
  br label %L3059
L3059:
  %r3063 = load i64, ptr %t2773
  store i64 %r3063, ptr %t3064
  store i64 -1000000000000000000, ptr %t3065
  %r3066 = load i64, ptr %t3064
  %r3067 = load i64, ptr %t3065
  %r3068 = icmp sgt i64 %r3066, %r3067
  %r3069 = zext i1 %r3068 to i64
  store i64 %r3069, ptr %t3070
  %r3071 = load i64, ptr %t3070
  %r3072 = icmp ne i64 %r3071, 0
  store i64 zeroinitializer, ptr %t3073
  br i1 %r3072, label %L3074, label %L3076
L3074:
  store i64 18, ptr %t3077
  %r3078 = load i64, ptr %t3077
  ret i64 %r3078
L3079:
  store i64 0, ptr %t3073
  br label %L3076
L3076:
  store i64 19, ptr %t3080
  %r3081 = load i64, ptr %t3080
  ret i64 %r3081
}
define i64 @rt_push_decimal(i64 %a99,i64 %a100,i64 %a101) {
entry:
  %t3082 = alloca i64
  %t3083 = alloca i64
  %t3084 = alloca i64
  %t3086 = alloca i64
  %t3087 = alloca i64
  %t3092 = alloca i64
  %t3094 = alloca i64
  %t3100 = alloca i64
  %t3103 = alloca i64
  %t3106 = alloca i64
  %t3108 = alloca i64
  %t3110 = alloca i64
  %t3111 = alloca i64
  %t3113 = alloca i64
  %t3115 = alloca i64
  %t3117 = alloca i64
  %t3123 = alloca i64
  %t3124 = alloca i64
  %t3129 = alloca i64
  %t3138 = alloca i64
  %t3142 = alloca i64
  %t3145 = alloca i64
  %t3149 = alloca i64
  %t3133 = alloca i64
  %t3152 = alloca i64
  %t3153 = alloca i64
  %t3158 = alloca i64
  %t3165 = alloca i64
  %t3167 = alloca i64
  %t3171 = alloca i64
  %t3161 = alloca i64
  %t3174 = alloca i64
  %t3177 = alloca i64
  %t3179 = alloca i64
  %t3181 = alloca i64
  %t3182 = alloca i64
  %t3187 = alloca i64
  %t3194 = alloca i64
  %t3198 = alloca i64
  %t3190 = alloca i64
  %t3201 = alloca i64
  %t3208 = alloca i64
  %t3212 = alloca i64
  %t3204 = alloca i64
  %t3215 = alloca i64
  %t3218 = alloca i64
  %t3220 = alloca i64
  %t3222 = alloca i64
  %t3225 = alloca i64
  %t3227 = alloca i64
  %t3229 = alloca i64
  %t3231 = alloca i64
  %t3235 = alloca i64
  %t3237 = alloca i64
  %t3239 = alloca i64
  %t3242 = alloca i64
  %t3245 = alloca i64
  %t3247 = alloca i64
  %t3249 = alloca i64
  %t3252 = alloca i64
  %t3255 = alloca i64
  %t3257 = alloca i64
  %t3259 = alloca i64
  %t3261 = alloca i64
  %t3263 = alloca i64
  %t3264 = alloca i64
  %t3269 = alloca i64
  %t3276 = alloca i64
  %t3280 = alloca i64
  %t3283 = alloca i64
  %t3285 = alloca i64
  %t3289 = alloca i64
  %t3291 = alloca i64
  %t3293 = alloca i64
  %t3297 = alloca i64
  %t3300 = alloca i64
  %t3272 = alloca i64
  %t3303 = alloca i64
  %t3307 = alloca i64
  %t3310 = alloca i64
  %t3312 = alloca i64
  %t3316 = alloca i64
  %t3318 = alloca i64
  %t3320 = alloca i64
  %t3321 = alloca i64
  %t3325 = alloca i64
  %t3329 = alloca i64
  %t3332 = alloca i64
  %t3333 = alloca i64
  %t3337 = alloca i64
  %t3340 = alloca i64
  %t3341 = alloca i64
  %t3346 = alloca i64
  %t3349 = alloca i64
  %t3355 = alloca i64
  %t3363 = alloca i64
  %t3365 = alloca i64
  %t3369 = alloca i64
  %t3371 = alloca i64
  %t3374 = alloca i64
  %t3358 = alloca i64
  %t3376 = alloca i64
  %t3379 = alloca i64
  %t3382 = alloca i64
  store i64 %a99, ptr %t3082
  store i64 %a100, ptr %t3083
  store i64 %a101, ptr %t3084
  %r3085 = load i64, ptr %t3083
  store i64 %r3085, ptr %t3086
  store i64 0, ptr %t3087
  %r3088 = load i64, ptr %t3086
  %r3089 = load i64, ptr %t3087
  %r3090 = icmp slt i64 %r3088, %r3089
  %r3091 = zext i1 %r3090 to i64
  store i64 %r3091, ptr %t3092
  %r3093 = load i64, ptr %t3092
  store i64 %r3093, ptr %t3094
  %r3095 = load i64, ptr %t3094
  %r3096 = icmp ne i64 %r3095, 0
  br i1 %r3096, label %L3097, label %L3098
L3097:
  %r3099 = load i64, ptr %t3084
  store i64 %r3099, ptr %t3100
  %r3101 = load i64, ptr %t3100
  %r3102 = xor i64 %r3101, 1
  store i64 %r3102, ptr %t3103
  %r3104 = load i64, ptr %t3103
  store i64 %r3104, ptr %t3094
  br label %L3098
L3098:
  %r3105 = load i64, ptr %t3094
  store i64 %r3105, ptr %t3106
  %r3107 = load i64, ptr %t3083
  store i64 %r3107, ptr %t3108
  %r3109 = load i64, ptr %t3108
  store i64 %r3109, ptr %t3110
  store i64 -1, ptr %t3111
  %r3112 = load i64, ptr %t3111
  store i64 %r3112, ptr %t3113
  %r3114 = load i64, ptr %t3084
  store i64 %r3114, ptr %t3115
  %r3116 = load i64, ptr %t3115
  store i64 %r3116, ptr %t3117
  %r3118 = load i64, ptr %t3117
  %r3119 = icmp ne i64 %r3118, 0
  br i1 %r3119, label %L3120, label %L3121
L3120:
  %r3122 = load i64, ptr %t3083
  store i64 %r3122, ptr %t3123
  store i64 0, ptr %t3124
  %r3125 = load i64, ptr %t3123
  %r3126 = load i64, ptr %t3124
  %r3127 = icmp slt i64 %r3125, %r3126
  %r3128 = zext i1 %r3127 to i64
  store i64 %r3128, ptr %t3129
  %r3130 = load i64, ptr %t3129
  store i64 %r3130, ptr %t3117
  br label %L3121
L3121:
  %r3131 = load i64, ptr %t3117
  %r3132 = icmp ne i64 %r3131, 0
  store i64 zeroinitializer, ptr %t3133
  br i1 %r3132, label %L3134, label %L3136
L3134:
  %r3137 = load i64, ptr %t3083
  store i64 %r3137, ptr %t3138
  %r3139 = load i64, ptr %t3138
  %r3140 = load i64, ptr %t3138
  %r3141 = call i64 @tr_udiv10(i64 %r3140)
  store i64 %r3141, ptr %t3142
  %r3143 = load i64, ptr %t3142
  store i64 %r3143, ptr %t3110
  %r3144 = load i64, ptr %t3083
  store i64 %r3144, ptr %t3145
  %r3146 = load i64, ptr %t3145
  %r3147 = load i64, ptr %t3145
  %r3148 = call i64 @tr_urem10(i64 %r3147)
  store i64 %r3148, ptr %t3149
  %r3150 = load i64, ptr %t3149
  store i64 %r3150, ptr %t3113
  store i64 0, ptr %t3133
  br label %L3136
L3136:
  %r3151 = load i64, ptr %t3110
  store i64 %r3151, ptr %t3152
  store i64 0, ptr %t3153
  %r3154 = load i64, ptr %t3152
  %r3155 = load i64, ptr %t3153
  %r3156 = icmp sgt i64 %r3154, %r3155
  %r3157 = zext i1 %r3156 to i64
  store i64 %r3157, ptr %t3158
  %r3159 = load i64, ptr %t3158
  %r3160 = icmp ne i64 %r3159, 0
  store i64 zeroinitializer, ptr %t3161
  br i1 %r3160, label %L3162, label %L3164
L3162:
  store i64 0, ptr %t3165
  %r3166 = load i64, ptr %t3110
  store i64 %r3166, ptr %t3167
  %r3168 = load i64, ptr %t3165
  %r3169 = load i64, ptr %t3167
  %r3170 = call i64 @rt_wsub(i64 %r3168, i64 %r3169, i64 7)
  store i64 %r3170, ptr %t3171
  %r3172 = load i64, ptr %t3171
  store i64 %r3172, ptr %t3110
  store i64 0, ptr %t3161
  br label %L3164
L3164:
  %r3173 = load i64, ptr %t3110
  store i64 %r3173, ptr %t3174
  %r3175 = load i64, ptr %t3174
  %r3176 = call i64 @rt_decimal_digits(i64 %r3175)
  store i64 %r3176, ptr %t3177
  %r3178 = load i64, ptr %t3177
  store i64 %r3178, ptr %t3179
  %r3180 = load i64, ptr %t3113
  store i64 %r3180, ptr %t3181
  store i64 0, ptr %t3182
  %r3183 = load i64, ptr %t3181
  %r3184 = load i64, ptr %t3182
  %r3185 = icmp sge i64 %r3183, %r3184
  %r3186 = zext i1 %r3185 to i64
  store i64 %r3186, ptr %t3187
  %r3188 = load i64, ptr %t3187
  %r3189 = icmp ne i64 %r3188, 0
  store i64 zeroinitializer, ptr %t3190
  br i1 %r3189, label %L3191, label %L3193
L3191:
  store i64 1, ptr %t3194
  %r3195 = load i64, ptr %t3179
  %r3196 = load i64, ptr %t3194
  %r3197 = call i64 @rt_wadd(i64 %r3195, i64 %r3196, i64 7)
  store i64 %r3197, ptr %t3198
  %r3199 = load i64, ptr %t3198
  store i64 %r3199, ptr %t3179
  store i64 0, ptr %t3190
  br label %L3193
L3193:
  %r3200 = load i64, ptr %t3106
  store i64 %r3200, ptr %t3201
  %r3202 = load i64, ptr %t3201
  %r3203 = icmp ne i64 %r3202, 0
  store i64 zeroinitializer, ptr %t3204
  br i1 %r3203, label %L3205, label %L3207
L3205:
  store i64 1, ptr %t3208
  %r3209 = load i64, ptr %t3179
  %r3210 = load i64, ptr %t3208
  %r3211 = call i64 @rt_wadd(i64 %r3209, i64 %r3210, i64 7)
  store i64 %r3211, ptr %t3212
  %r3213 = load i64, ptr %t3212
  store i64 %r3213, ptr %t3179
  store i64 0, ptr %t3204
  br label %L3207
L3207:
  %r3214 = load i64, ptr %t3082
  store i64 %r3214, ptr %t3215
  %r3216 = load i64, ptr %t3215
  %r3217 = call i64 @rt_sv_obj(i64 %r3216)
  store i64 %r3217, ptr %t3218
  %r3219 = load i64, ptr %t3218
  store i64 %r3219, ptr %t3220
  %r3221 = load i64, ptr %t3220
  store i64 %r3221, ptr %t3222
  %r3223 = load i64, ptr %t3222
  %r3224 = call i64 @rt_peek(i64 %r3223)
  store i64 %r3224, ptr %t3225
  %r3226 = load i64, ptr %t3225
  store i64 %r3226, ptr %t3227
  %r3228 = load i64, ptr %t3227
  store i64 %r3228, ptr %t3229
  %r3230 = load i64, ptr %t3179
  store i64 %r3230, ptr %t3231
  %r3232 = load i64, ptr %t3229
  %r3233 = load i64, ptr %t3231
  %r3234 = call i64 @rt_wadd(i64 %r3232, i64 %r3233, i64 7)
  store i64 %r3234, ptr %t3235
  %r3236 = load i64, ptr %t3235
  store i64 %r3236, ptr %t3237
  %r3238 = load i64, ptr %t3220
  store i64 %r3238, ptr %t3239
  %r3240 = load i64, ptr %t3239
  %r3241 = load i64, ptr %t3237
  store i64 %r3241, ptr %t3242
  %r3243 = load i64, ptr %t3242
  %r3244 = call i64 @rt_s_reserve(i64 %r3240,i64 %r3243)
  store i64 %r3244, ptr %t3245
  %r3246 = load i64, ptr %t3220
  store i64 %r3246, ptr %t3247
  %r3248 = load i64, ptr %t3247
  store i64 2, ptr %t3249
  %r3250 = load i64, ptr %t3249
  %r3251 = call i64 @rt_at(i64 %r3248,i64 %r3250)
  store i64 %r3251, ptr %t3252
  %r3253 = load i64, ptr %t3252
  %r3254 = call i64 @rt_peek(i64 %r3253)
  store i64 %r3254, ptr %t3255
  %r3256 = load i64, ptr %t3255
  store i64 %r3256, ptr %t3257
  %r3258 = load i64, ptr %t3237
  store i64 %r3258, ptr %t3259
  %r3260 = load i64, ptr %t3259
  store i64 %r3260, ptr %t3261
  %r3262 = load i64, ptr %t3113
  store i64 %r3262, ptr %t3263
  store i64 0, ptr %t3264
  %r3265 = load i64, ptr %t3263
  %r3266 = load i64, ptr %t3264
  %r3267 = icmp sge i64 %r3265, %r3266
  %r3268 = zext i1 %r3267 to i64
  store i64 %r3268, ptr %t3269
  %r3270 = load i64, ptr %t3269
  %r3271 = icmp ne i64 %r3270, 0
  store i64 zeroinitializer, ptr %t3272
  br i1 %r3271, label %L3273, label %L3275
L3273:
  store i64 1, ptr %t3276
  %r3277 = load i64, ptr %t3261
  %r3278 = load i64, ptr %t3276
  %r3279 = call i64 @rt_wsub(i64 %r3277, i64 %r3278, i64 7)
  store i64 %r3279, ptr %t3280
  %r3281 = load i64, ptr %t3280
  store i64 %r3281, ptr %t3261
  %r3282 = load i64, ptr %t3257
  store i64 %r3282, ptr %t3283
  %r3284 = load i64, ptr %t3261
  store i64 %r3284, ptr %t3285
  %r3286 = load i64, ptr %t3283
  %r3287 = load i64, ptr %t3285
  %r3288 = call i64 @rt_wadd(i64 %r3286, i64 %r3287, i64 7)
  store i64 %r3288, ptr %t3289
  %r3290 = load i64, ptr %t3289
  store i64 48, ptr %t3291
  %r3292 = load i64, ptr %t3113
  store i64 %r3292, ptr %t3293
  %r3294 = load i64, ptr %t3291
  %r3295 = load i64, ptr %t3293
  %r3296 = call i64 @rt_wadd(i64 %r3294, i64 %r3295, i64 7)
  store i64 %r3296, ptr %t3297
  %r3298 = load i64, ptr %t3297
  %r3299 = call i64 @rt_poke8(i64 %r3290,i64 %r3298)
  store i64 %r3299, ptr %t3300
  store i64 0, ptr %t3272
  br label %L3275
L3275:
  br label %L3301
L3301:
  store i64 1, ptr %t3303
  %r3304 = load i64, ptr %t3261
  %r3305 = load i64, ptr %t3303
  %r3306 = call i64 @rt_wsub(i64 %r3304, i64 %r3305, i64 7)
  store i64 %r3306, ptr %t3307
  %r3308 = load i64, ptr %t3307
  store i64 %r3308, ptr %t3261
  %r3309 = load i64, ptr %t3257
  store i64 %r3309, ptr %t3310
  %r3311 = load i64, ptr %t3261
  store i64 %r3311, ptr %t3312
  %r3313 = load i64, ptr %t3310
  %r3314 = load i64, ptr %t3312
  %r3315 = call i64 @rt_wadd(i64 %r3313, i64 %r3314, i64 7)
  store i64 %r3315, ptr %t3316
  %r3317 = load i64, ptr %t3316
  store i64 48, ptr %t3318
  %r3319 = load i64, ptr %t3110
  store i64 %r3319, ptr %t3320
  store i64 10, ptr %t3321
  %r3322 = load i64, ptr %t3320
  %r3323 = load i64, ptr %t3321
  %r3324 = call i64 @rt_wremainder(i64 %r3322, i64 %r3323, i64 7)
  store i64 %r3324, ptr %t3325
  %r3326 = load i64, ptr %t3318
  %r3327 = load i64, ptr %t3325
  %r3328 = call i64 @rt_wsub(i64 %r3326, i64 %r3327, i64 7)
  store i64 %r3328, ptr %t3329
  %r3330 = load i64, ptr %t3329
  %r3331 = call i64 @rt_poke8(i64 %r3317,i64 %r3330)
  store i64 %r3331, ptr %t3332
  store i64 10, ptr %t3333
  %r3334 = load i64, ptr %t3110
  %r3335 = load i64, ptr %t3333
  %r3336 = call i64 @rt_wquotient(i64 %r3334, i64 %r3335, i64 7)
  store i64 %r3336, ptr %t3337
  %r3338 = load i64, ptr %t3337
  store i64 %r3338, ptr %t3110
  %r3339 = load i64, ptr %t3110
  store i64 %r3339, ptr %t3340
  store i64 0, ptr %t3341
  %r3342 = load i64, ptr %t3340
  %r3343 = load i64, ptr %t3341
  %r3344 = icmp eq i64 %r3342, %r3343
  %r3345 = zext i1 %r3344 to i64
  store i64 %r3345, ptr %t3346
  %r3347 = load i64, ptr %t3346
  %r3348 = icmp ne i64 %r3347, 0
  store i64 zeroinitializer, ptr %t3349
  br i1 %r3348, label %L3350, label %L3352
L3350:
  br label %L3302
L3353:
  store i64 0, ptr %t3349
  br label %L3352
L3352:
  br label %L3301
L3302:
  %r3354 = load i64, ptr %t3106
  store i64 %r3354, ptr %t3355
  %r3356 = load i64, ptr %t3355
  %r3357 = icmp ne i64 %r3356, 0
  store i64 zeroinitializer, ptr %t3358
  br i1 %r3357, label %L3359, label %L3361
L3359:
  %r3362 = load i64, ptr %t3257
  store i64 %r3362, ptr %t3363
  %r3364 = load i64, ptr %t3227
  store i64 %r3364, ptr %t3365
  %r3366 = load i64, ptr %t3363
  %r3367 = load i64, ptr %t3365
  %r3368 = call i64 @rt_wadd(i64 %r3366, i64 %r3367, i64 7)
  store i64 %r3368, ptr %t3369
  %r3370 = load i64, ptr %t3369
  store i64 45, ptr %t3371
  %r3372 = load i64, ptr %t3371
  %r3373 = call i64 @rt_poke8(i64 %r3370,i64 %r3372)
  store i64 %r3373, ptr %t3374
  store i64 0, ptr %t3358
  br label %L3361
L3361:
  %r3375 = load i64, ptr %t3220
  store i64 %r3375, ptr %t3376
  %r3377 = load i64, ptr %t3376
  %r3378 = load i64, ptr %t3237
  store i64 %r3378, ptr %t3379
  %r3380 = load i64, ptr %t3379
  %r3381 = call i64 @rt_poke(i64 %r3377,i64 %r3380)
  store i64 %r3381, ptr %t3382
  ret i64 0
}
define i64 @rt_push_float(i64 %a102,i64 %a103,i64 %a104) {
entry:
  %t3383 = alloca i64
  %t3384 = alloca i64
  %t3385 = alloca i64
  %t3387 = alloca i64
  %t3389 = alloca i64
  %t3391 = alloca i64
  %t3392 = alloca i64
  %t3397 = alloca i64
  %t3405 = alloca i64
  %t3409 = alloca i64
  %t3400 = alloca i64
  %t3412 = alloca i64
  %t3416 = alloca i64
  %t3418 = alloca i64
  %t3420 = alloca i64
  %t3421 = alloca i64
  %t3426 = alloca i64
  %t3434 = alloca i64
  %t3436 = alloca i64
  %t3439 = alloca i64
  %t3441 = alloca i64
  %t3443 = alloca i64
  %t3446 = alloca i64
  %t3448 = alloca i64
  %t3450 = alloca i64
  %t3453 = alloca i64
  %t3429 = alloca i64
  %t3456 = alloca i64
  %t3457 = alloca i64
  %t3462 = alloca i64
  %t3470 = alloca i64
  %t3472 = alloca i64
  %t3475 = alloca i64
  %t3465 = alloca i64
  %t3477 = alloca i64
  %t3478 = alloca i64
  %t3483 = alloca i64
  %t3491 = alloca i64
  %t3493 = alloca i64
  %t3496 = alloca i64
  %t3498 = alloca i64
  %t3500 = alloca i64
  %t3503 = alloca i64
  %t3505 = alloca i64
  %t3507 = alloca i64
  %t3510 = alloca i64
  %t3486 = alloca i64
  %t3512 = alloca i64
  %t3514 = alloca i64
  %t3517 = alloca i64
  %t3519 = alloca i64
  %t3520 = alloca i64
  %t3522 = alloca i64
  %t3523 = alloca i64
  %t3525 = alloca i64
  %t3530 = alloca i64
  %t3534 = alloca i64
  %t3536 = alloca i64
  %t3539 = alloca i64
  %t3542 = alloca i64
  %t3549 = alloca i64
  %t3551 = alloca i64
  %t3555 = alloca i64
  %t3557 = alloca i64
  %t3559 = alloca i64
  %t3562 = alloca i64
  %t3565 = alloca i64
  %t3571 = alloca i64
  %t3573 = alloca i64
  %t3575 = alloca i64
  %t3576 = alloca i64
  %t3581 = alloca i64
  %t3583 = alloca i64
  %t3589 = alloca i64
  %t3590 = alloca i64
  %t3595 = alloca i64
  %t3603 = alloca i64
  %t3605 = alloca i64
  %t3609 = alloca i64
  %t3599 = alloca i64
  %t3612 = alloca i64
  %t3615 = alloca i64
  %t3618 = alloca i64
  %t3620 = alloca i64
  store i64 %a102, ptr %t3383
  store i64 %a103, ptr %t3384
  store i64 %a104, ptr %t3385
  %r3386 = load i64, ptr %t3384
  store i64 %r3386, ptr %t3387
  %r3388 = load i64, ptr %t3387
  store i64 %r3388, ptr %t3389
  %r3390 = load i64, ptr %t3385
  store i64 %r3390, ptr %t3391
  store i64 0, ptr %t3392
  %r3393 = load i64, ptr %t3391
  %r3394 = load i64, ptr %t3392
  %r3395 = icmp ne i64 %r3393, %r3394
  %r3396 = zext i1 %r3395 to i64
  store i64 %r3396, ptr %t3397
  %r3398 = load i64, ptr %t3397
  %r3399 = icmp ne i64 %r3398, 0
  store i64 zeroinitializer, ptr %t3400
  br i1 %r3399, label %L3401, label %L3403
L3401:
  %r3404 = load i64, ptr %t3384
  store i64 %r3404, ptr %t3405
  %r3406 = load i64, ptr %t3405
  %r3407 = load i64, ptr %t3405
  %r3408 = call i64 @tr_fwiden(i64 %r3407)
  store i64 %r3408, ptr %t3409
  %r3410 = load i64, ptr %t3409
  store i64 %r3410, ptr %t3389
  store i64 0, ptr %t3400
  br label %L3403
L3403:
  %r3411 = load i64, ptr %t3389
  store i64 %r3411, ptr %t3412
  %r3413 = load i64, ptr %t3412
  %r3414 = load i64, ptr %t3412
  %r3415 = call i64 @tr_fclass(i64 %r3414)
  store i64 %r3415, ptr %t3416
  %r3417 = load i64, ptr %t3416
  store i64 %r3417, ptr %t3418
  %r3419 = load i64, ptr %t3418
  store i64 %r3419, ptr %t3420
  store i64 1, ptr %t3421
  %r3422 = load i64, ptr %t3420
  %r3423 = load i64, ptr %t3421
  %r3424 = icmp eq i64 %r3422, %r3423
  %r3425 = zext i1 %r3424 to i64
  store i64 %r3425, ptr %t3426
  %r3427 = load i64, ptr %t3426
  %r3428 = icmp ne i64 %r3427, 0
  store i64 zeroinitializer, ptr %t3429
  br i1 %r3428, label %L3430, label %L3432
L3430:
  %r3433 = load i64, ptr %t3383
  store i64 %r3433, ptr %t3434
  %r3435 = load i64, ptr %t3434
  store i64 78, ptr %t3436
  %r3437 = load i64, ptr %t3436
  %r3438 = call i64 @rt_str_push_byte(i64 %r3435,i64 %r3437)
  store i64 %r3438, ptr %t3439
  %r3440 = load i64, ptr %t3383
  store i64 %r3440, ptr %t3441
  %r3442 = load i64, ptr %t3441
  store i64 97, ptr %t3443
  %r3444 = load i64, ptr %t3443
  %r3445 = call i64 @rt_str_push_byte(i64 %r3442,i64 %r3444)
  store i64 %r3445, ptr %t3446
  %r3447 = load i64, ptr %t3383
  store i64 %r3447, ptr %t3448
  %r3449 = load i64, ptr %t3448
  store i64 78, ptr %t3450
  %r3451 = load i64, ptr %t3450
  %r3452 = call i64 @rt_str_push_byte(i64 %r3449,i64 %r3451)
  store i64 %r3452, ptr %t3453
  ret i64 0
L3454:
  store i64 0, ptr %t3429
  br label %L3432
L3432:
  %r3455 = load i64, ptr %t3418
  store i64 %r3455, ptr %t3456
  store i64 3, ptr %t3457
  %r3458 = load i64, ptr %t3456
  %r3459 = load i64, ptr %t3457
  %r3460 = icmp eq i64 %r3458, %r3459
  %r3461 = zext i1 %r3460 to i64
  store i64 %r3461, ptr %t3462
  %r3463 = load i64, ptr %t3462
  %r3464 = icmp ne i64 %r3463, 0
  store i64 zeroinitializer, ptr %t3465
  br i1 %r3464, label %L3466, label %L3468
L3466:
  %r3469 = load i64, ptr %t3383
  store i64 %r3469, ptr %t3470
  %r3471 = load i64, ptr %t3470
  store i64 45, ptr %t3472
  %r3473 = load i64, ptr %t3472
  %r3474 = call i64 @rt_str_push_byte(i64 %r3471,i64 %r3473)
  store i64 %r3474, ptr %t3475
  store i64 0, ptr %t3465
  br label %L3468
L3468:
  %r3476 = load i64, ptr %t3418
  store i64 %r3476, ptr %t3477
  store i64 2, ptr %t3478
  %r3479 = load i64, ptr %t3477
  %r3480 = load i64, ptr %t3478
  %r3481 = icmp sge i64 %r3479, %r3480
  %r3482 = zext i1 %r3481 to i64
  store i64 %r3482, ptr %t3483
  %r3484 = load i64, ptr %t3483
  %r3485 = icmp ne i64 %r3484, 0
  store i64 zeroinitializer, ptr %t3486
  br i1 %r3485, label %L3487, label %L3489
L3487:
  %r3490 = load i64, ptr %t3383
  store i64 %r3490, ptr %t3491
  %r3492 = load i64, ptr %t3491
  store i64 105, ptr %t3493
  %r3494 = load i64, ptr %t3493
  %r3495 = call i64 @rt_str_push_byte(i64 %r3492,i64 %r3494)
  store i64 %r3495, ptr %t3496
  %r3497 = load i64, ptr %t3383
  store i64 %r3497, ptr %t3498
  %r3499 = load i64, ptr %t3498
  store i64 110, ptr %t3500
  %r3501 = load i64, ptr %t3500
  %r3502 = call i64 @rt_str_push_byte(i64 %r3499,i64 %r3501)
  store i64 %r3502, ptr %t3503
  %r3504 = load i64, ptr %t3383
  store i64 %r3504, ptr %t3505
  %r3506 = load i64, ptr %t3505
  store i64 102, ptr %t3507
  %r3508 = load i64, ptr %t3507
  %r3509 = call i64 @rt_str_push_byte(i64 %r3506,i64 %r3508)
  store i64 %r3509, ptr %t3510
  ret i64 0
L3511:
  store i64 0, ptr %t3486
  br label %L3489
L3489:
  store i64 0, ptr %t3512
  %r3513 = load i64, ptr %t3512
  store i64 48, ptr %t3514
  %r3515 = load i64, ptr %t3514
  %r3516 = call i64 @rt_resize(i64 %r3513,i64 %r3515)
  store i64 %r3516, ptr %t3517
  %r3518 = load i64, ptr %t3517
  store i64 %r3518, ptr %t3519
  store i64 1, ptr %t3520
  %r3521 = load i64, ptr %t3520
  store i64 %r3521, ptr %t3522
  store i64 1, ptr %t3523
  %r3524 = load i64, ptr %t3523
  store i64 %r3524, ptr %t3525
  br label %L3526
L3526:
  %r3529 = load i64, ptr %t3525
  store i64 %r3529, ptr %t3530
  %r3531 = load i64, ptr %t3530
  %r3532 = icmp ne i64 %r3531, 0
  br i1 %r3532, label %L3527, label %L3528
L3527:
  %r3533 = load i64, ptr %t3519
  store i64 %r3533, ptr %t3534
  %r3535 = load i64, ptr %t3534
  store i64 48, ptr %t3536
  %r3537 = load i64, ptr %t3536
  %r3538 = load i64, ptr %t3522
  store i64 %r3538, ptr %t3539
  %r3540 = load i64, ptr %t3539
  %r3541 = load i64, ptr %t3389
  store i64 %r3541, ptr %t3542
  %r3543 = load i64, ptr %t3542
  %r3544 = load i64, ptr %t3534
  %r3545 = load i64, ptr %t3536
  %r3546 = load i64, ptr %t3539
  %r3547 = load i64, ptr %t3542
  %r3548 = call i64 @tr_fmt_g(i64 %r3544, i64 %r3545, i64 %r3546, i64 %r3547)
  store i64 %r3548, ptr %t3549
  %r3550 = load i64, ptr %t3519
  store i64 %r3550, ptr %t3551
  %r3552 = load i64, ptr %t3551
  %r3553 = load i64, ptr %t3551
  %r3554 = call i64 @tr_strtod(i64 %r3553)
  store i64 %r3554, ptr %t3555
  %r3556 = load i64, ptr %t3555
  store i64 %r3556, ptr %t3557
  %r3558 = load i64, ptr %t3557
  store i64 %r3558, ptr %t3559
  %r3560 = load i64, ptr %t3559
  %r3561 = load i64, ptr %t3389
  store i64 %r3561, ptr %t3562
  %r3563 = load i64, ptr %t3562
  %r3564 = load i64, ptr %t3385
  store i64 %r3564, ptr %t3565
  %r3566 = load i64, ptr %t3565
  %r3567 = load i64, ptr %t3559
  %r3568 = load i64, ptr %t3562
  %r3569 = load i64, ptr %t3565
  %r3570 = call i64 @tr_fsame(i64 %r3567, i64 %r3568, i64 %r3569)
  store i64 %r3570, ptr %t3571
  %r3572 = load i64, ptr %t3571
  store i64 %r3572, ptr %t3573
  %r3574 = load i64, ptr %t3573
  store i64 %r3574, ptr %t3575
  store i64 0, ptr %t3576
  %r3577 = load i64, ptr %t3575
  %r3578 = load i64, ptr %t3576
  %r3579 = icmp ne i64 %r3577, %r3578
  %r3580 = zext i1 %r3579 to i64
  store i64 %r3580, ptr %t3581
  %r3582 = load i64, ptr %t3581
  store i64 %r3582, ptr %t3583
  %r3584 = load i64, ptr %t3583
  %r3585 = icmp ne i64 %r3584, 0
  br i1 %r3585, label %L3587, label %L3586
L3586:
  %r3588 = load i64, ptr %t3522
  store i64 %r3588, ptr %t3589
  store i64 17, ptr %t3590
  %r3591 = load i64, ptr %t3589
  %r3592 = load i64, ptr %t3590
  %r3593 = icmp sge i64 %r3591, %r3592
  %r3594 = zext i1 %r3593 to i64
  store i64 %r3594, ptr %t3595
  %r3596 = load i64, ptr %t3595
  store i64 %r3596, ptr %t3583
  br label %L3587
L3587:
  %r3597 = load i64, ptr %t3583
  %r3598 = icmp ne i64 %r3597, 0
  store i64 zeroinitializer, ptr %t3599
  br i1 %r3598, label %L3600, label %L3601
L3600:
  store i64 0, ptr %t3603
  %r3604 = load i64, ptr %t3603
  store i64 %r3604, ptr %t3525
  store i64 0, ptr %t3599
  br label %L3602
L3601:
  store i64 1, ptr %t3605
  %r3606 = load i64, ptr %t3522
  %r3607 = load i64, ptr %t3605
  %r3608 = call i64 @rt_wadd(i64 %r3606, i64 %r3607, i64 7)
  store i64 %r3608, ptr %t3609
  %r3610 = load i64, ptr %t3609
  store i64 %r3610, ptr %t3522
  store i64 0, ptr %t3599
  br label %L3602
L3602:
  br label %L3526
L3528:
  %r3611 = load i64, ptr %t3383
  store i64 %r3611, ptr %t3612
  %r3613 = load i64, ptr %t3612
  %r3614 = load i64, ptr %t3519
  store i64 %r3614, ptr %t3615
  %r3616 = load i64, ptr %t3615
  %r3617 = call i64 @rt_str_push_cstr(i64 %r3613,i64 %r3616)
  store i64 %r3617, ptr %t3618
  %r3619 = load i64, ptr %t3519
  store i64 %r3619, ptr %t3620
  %r3621 = load i64, ptr %t3620
  %r3622 = load i64, ptr %t3620
  call void @free(i64 %r3622)
  ret i64 0
}
define i64 @rt_str_push_value(i64 %a105,i64 %a106,i64 %a107) {
entry:
  %t3623 = alloca i64
  %t3624 = alloca i64
  %t3625 = alloca i64
  %t3627 = alloca i64
  %t3628 = alloca i64
  %t3633 = alloca i64
  %t3641 = alloca i64
  %t3644 = alloca i64
  %t3647 = alloca i64
  %t3636 = alloca i64
  %t3651 = alloca i64
  %t3652 = alloca i64
  %t3657 = alloca i64
  %t3665 = alloca i64
  %t3668 = alloca i64
  %t3671 = alloca i64
  %t3660 = alloca i64
  %t3675 = alloca i64
  %t3676 = alloca i64
  %t3681 = alloca i64
  %t3689 = alloca i64
  %t3690 = alloca i64
  %t3695 = alloca i64
  %t3703 = alloca i64
  %t3705 = alloca i64
  %t3708 = alloca i64
  %t3710 = alloca i64
  %t3712 = alloca i64
  %t3715 = alloca i64
  %t3717 = alloca i64
  %t3719 = alloca i64
  %t3722 = alloca i64
  %t3724 = alloca i64
  %t3726 = alloca i64
  %t3729 = alloca i64
  %t3731 = alloca i64
  %t3733 = alloca i64
  %t3736 = alloca i64
  %t3738 = alloca i64
  %t3740 = alloca i64
  %t3743 = alloca i64
  %t3745 = alloca i64
  %t3747 = alloca i64
  %t3750 = alloca i64
  %t3752 = alloca i64
  %t3754 = alloca i64
  %t3757 = alloca i64
  %t3759 = alloca i64
  %t3761 = alloca i64
  %t3764 = alloca i64
  %t3698 = alloca i64
  %t3765 = alloca i64
  %t3684 = alloca i64
  %t3769 = alloca i64
  %t3770 = alloca i64
  %t3775 = alloca i64
  %t3783 = alloca i64
  %t3786 = alloca i64
  %t3788 = alloca i64
  %t3791 = alloca i64
  %t3792 = alloca i64
  %t3778 = alloca i64
  %t3796 = alloca i64
  %t3797 = alloca i64
  %t3802 = alloca i64
  %t3810 = alloca i64
  %t3813 = alloca i64
  %t3815 = alloca i64
  %t3818 = alloca i64
  %t3819 = alloca i64
  %t3805 = alloca i64
  %t3823 = alloca i64
  %t3824 = alloca i64
  %t3829 = alloca i64
  %t3837 = alloca i64
  %t3840 = alloca i64
  %t3842 = alloca i64
  %t3845 = alloca i64
  %t3846 = alloca i64
  %t3832 = alloca i64
  %t3850 = alloca i64
  %t3853 = alloca i64
  %t3855 = alloca i64
  %t3858 = alloca i64
  %t3859 = alloca i64
  store i64 %a105, ptr %t3623
  store i64 %a106, ptr %t3624
  store i64 %a107, ptr %t3625
  %r3626 = load i64, ptr %t3624
  store i64 %r3626, ptr %t3627
  store i64 3, ptr %t3628
  %r3629 = load i64, ptr %t3627
  %r3630 = load i64, ptr %t3628
  %r3631 = icmp eq i64 %r3629, %r3630
  %r3632 = zext i1 %r3631 to i64
  store i64 %r3632, ptr %t3633
  %r3634 = load i64, ptr %t3633
  %r3635 = icmp ne i64 %r3634, 0
  store i64 zeroinitializer, ptr %t3636
  br i1 %r3635, label %L3637, label %L3639
L3637:
  %r3640 = load i64, ptr %t3623
  store i64 %r3640, ptr %t3641
  %r3642 = load i64, ptr %t3641
  %r3643 = load i64, ptr %t3625
  store i64 %r3643, ptr %t3644
  %r3645 = load i64, ptr %t3644
  %r3646 = call i64 @rt_str_push_handle(i64 %r3642,i64 %r3645)
  store i64 %r3646, ptr %t3647
  %r3648 = load i64, ptr %t3647
  ret i64 %r3648
L3649:
  store i64 0, ptr %t3636
  br label %L3639
L3639:
  %r3650 = load i64, ptr %t3624
  store i64 %r3650, ptr %t3651
  store i64 2, ptr %t3652
  %r3653 = load i64, ptr %t3651
  %r3654 = load i64, ptr %t3652
  %r3655 = icmp eq i64 %r3653, %r3654
  %r3656 = zext i1 %r3655 to i64
  store i64 %r3656, ptr %t3657
  %r3658 = load i64, ptr %t3657
  %r3659 = icmp ne i64 %r3658, 0
  store i64 zeroinitializer, ptr %t3660
  br i1 %r3659, label %L3661, label %L3663
L3661:
  %r3664 = load i64, ptr %t3623
  store i64 %r3664, ptr %t3665
  %r3666 = load i64, ptr %t3665
  %r3667 = load i64, ptr %t3625
  store i64 %r3667, ptr %t3668
  %r3669 = load i64, ptr %t3668
  %r3670 = call i64 @rt_str_push_char(i64 %r3666,i64 %r3669)
  store i64 %r3670, ptr %t3671
  %r3672 = load i64, ptr %t3671
  ret i64 %r3672
L3673:
  store i64 0, ptr %t3660
  br label %L3663
L3663:
  %r3674 = load i64, ptr %t3624
  store i64 %r3674, ptr %t3675
  store i64 1, ptr %t3676
  %r3677 = load i64, ptr %t3675
  %r3678 = load i64, ptr %t3676
  %r3679 = icmp eq i64 %r3677, %r3678
  %r3680 = zext i1 %r3679 to i64
  store i64 %r3680, ptr %t3681
  %r3682 = load i64, ptr %t3681
  %r3683 = icmp ne i64 %r3682, 0
  store i64 zeroinitializer, ptr %t3684
  br i1 %r3683, label %L3685, label %L3687
L3685:
  %r3688 = load i64, ptr %t3625
  store i64 %r3688, ptr %t3689
  store i64 0, ptr %t3690
  %r3691 = load i64, ptr %t3689
  %r3692 = load i64, ptr %t3690
  %r3693 = icmp ne i64 %r3691, %r3692
  %r3694 = zext i1 %r3693 to i64
  store i64 %r3694, ptr %t3695
  %r3696 = load i64, ptr %t3695
  %r3697 = icmp ne i64 %r3696, 0
  store i64 zeroinitializer, ptr %t3698
  br i1 %r3697, label %L3699, label %L3700
L3699:
  %r3702 = load i64, ptr %t3623
  store i64 %r3702, ptr %t3703
  %r3704 = load i64, ptr %t3703
  store i64 116, ptr %t3705
  %r3706 = load i64, ptr %t3705
  %r3707 = call i64 @rt_str_push_byte(i64 %r3704,i64 %r3706)
  store i64 %r3707, ptr %t3708
  %r3709 = load i64, ptr %t3623
  store i64 %r3709, ptr %t3710
  %r3711 = load i64, ptr %t3710
  store i64 114, ptr %t3712
  %r3713 = load i64, ptr %t3712
  %r3714 = call i64 @rt_str_push_byte(i64 %r3711,i64 %r3713)
  store i64 %r3714, ptr %t3715
  %r3716 = load i64, ptr %t3623
  store i64 %r3716, ptr %t3717
  %r3718 = load i64, ptr %t3717
  store i64 117, ptr %t3719
  %r3720 = load i64, ptr %t3719
  %r3721 = call i64 @rt_str_push_byte(i64 %r3718,i64 %r3720)
  store i64 %r3721, ptr %t3722
  %r3723 = load i64, ptr %t3623
  store i64 %r3723, ptr %t3724
  %r3725 = load i64, ptr %t3724
  store i64 101, ptr %t3726
  %r3727 = load i64, ptr %t3726
  %r3728 = call i64 @rt_str_push_byte(i64 %r3725,i64 %r3727)
  store i64 %r3728, ptr %t3729
  store i64 0, ptr %t3698
  br label %L3701
L3700:
  %r3730 = load i64, ptr %t3623
  store i64 %r3730, ptr %t3731
  %r3732 = load i64, ptr %t3731
  store i64 102, ptr %t3733
  %r3734 = load i64, ptr %t3733
  %r3735 = call i64 @rt_str_push_byte(i64 %r3732,i64 %r3734)
  store i64 %r3735, ptr %t3736
  %r3737 = load i64, ptr %t3623
  store i64 %r3737, ptr %t3738
  %r3739 = load i64, ptr %t3738
  store i64 97, ptr %t3740
  %r3741 = load i64, ptr %t3740
  %r3742 = call i64 @rt_str_push_byte(i64 %r3739,i64 %r3741)
  store i64 %r3742, ptr %t3743
  %r3744 = load i64, ptr %t3623
  store i64 %r3744, ptr %t3745
  %r3746 = load i64, ptr %t3745
  store i64 108, ptr %t3747
  %r3748 = load i64, ptr %t3747
  %r3749 = call i64 @rt_str_push_byte(i64 %r3746,i64 %r3748)
  store i64 %r3749, ptr %t3750
  %r3751 = load i64, ptr %t3623
  store i64 %r3751, ptr %t3752
  %r3753 = load i64, ptr %t3752
  store i64 115, ptr %t3754
  %r3755 = load i64, ptr %t3754
  %r3756 = call i64 @rt_str_push_byte(i64 %r3753,i64 %r3755)
  store i64 %r3756, ptr %t3757
  %r3758 = load i64, ptr %t3623
  store i64 %r3758, ptr %t3759
  %r3760 = load i64, ptr %t3759
  store i64 101, ptr %t3761
  %r3762 = load i64, ptr %t3761
  %r3763 = call i64 @rt_str_push_byte(i64 %r3760,i64 %r3762)
  store i64 %r3763, ptr %t3764
  store i64 0, ptr %t3698
  br label %L3701
L3701:
  store i64 0, ptr %t3765
  %r3766 = load i64, ptr %t3765
  ret i64 %r3766
L3767:
  store i64 0, ptr %t3684
  br label %L3687
L3687:
  %r3768 = load i64, ptr %t3624
  store i64 %r3768, ptr %t3769
  store i64 111, ptr %t3770
  %r3771 = load i64, ptr %t3769
  %r3772 = load i64, ptr %t3770
  %r3773 = icmp eq i64 %r3771, %r3772
  %r3774 = zext i1 %r3773 to i64
  store i64 %r3774, ptr %t3775
  %r3776 = load i64, ptr %t3775
  %r3777 = icmp ne i64 %r3776, 0
  store i64 zeroinitializer, ptr %t3778
  br i1 %r3777, label %L3779, label %L3781
L3779:
  %r3782 = load i64, ptr %t3623
  store i64 %r3782, ptr %t3783
  %r3784 = load i64, ptr %t3783
  %r3785 = load i64, ptr %t3625
  store i64 %r3785, ptr %t3786
  %r3787 = load i64, ptr %t3786
  store i64 1, ptr %t3788
  %r3789 = load i64, ptr %t3788
  %r3790 = call i64 @rt_push_decimal(i64 %r3784,i64 %r3787,i64 %r3789)
  store i64 %r3790, ptr %t3791
  store i64 0, ptr %t3792
  %r3793 = load i64, ptr %t3792
  ret i64 %r3793
L3794:
  store i64 0, ptr %t3778
  br label %L3781
L3781:
  %r3795 = load i64, ptr %t3624
  store i64 %r3795, ptr %t3796
  store i64 112, ptr %t3797
  %r3798 = load i64, ptr %t3796
  %r3799 = load i64, ptr %t3797
  %r3800 = icmp eq i64 %r3798, %r3799
  %r3801 = zext i1 %r3800 to i64
  store i64 %r3801, ptr %t3802
  %r3803 = load i64, ptr %t3802
  %r3804 = icmp ne i64 %r3803, 0
  store i64 zeroinitializer, ptr %t3805
  br i1 %r3804, label %L3806, label %L3808
L3806:
  %r3809 = load i64, ptr %t3623
  store i64 %r3809, ptr %t3810
  %r3811 = load i64, ptr %t3810
  %r3812 = load i64, ptr %t3625
  store i64 %r3812, ptr %t3813
  %r3814 = load i64, ptr %t3813
  store i64 1, ptr %t3815
  %r3816 = load i64, ptr %t3815
  %r3817 = call i64 @rt_push_float(i64 %r3811,i64 %r3814,i64 %r3816)
  store i64 %r3817, ptr %t3818
  store i64 0, ptr %t3819
  %r3820 = load i64, ptr %t3819
  ret i64 %r3820
L3821:
  store i64 0, ptr %t3805
  br label %L3808
L3808:
  %r3822 = load i64, ptr %t3624
  store i64 %r3822, ptr %t3823
  store i64 113, ptr %t3824
  %r3825 = load i64, ptr %t3823
  %r3826 = load i64, ptr %t3824
  %r3827 = icmp eq i64 %r3825, %r3826
  %r3828 = zext i1 %r3827 to i64
  store i64 %r3828, ptr %t3829
  %r3830 = load i64, ptr %t3829
  %r3831 = icmp ne i64 %r3830, 0
  store i64 zeroinitializer, ptr %t3832
  br i1 %r3831, label %L3833, label %L3835
L3833:
  %r3836 = load i64, ptr %t3623
  store i64 %r3836, ptr %t3837
  %r3838 = load i64, ptr %t3837
  %r3839 = load i64, ptr %t3625
  store i64 %r3839, ptr %t3840
  %r3841 = load i64, ptr %t3840
  store i64 0, ptr %t3842
  %r3843 = load i64, ptr %t3842
  %r3844 = call i64 @rt_push_float(i64 %r3838,i64 %r3841,i64 %r3843)
  store i64 %r3844, ptr %t3845
  store i64 0, ptr %t3846
  %r3847 = load i64, ptr %t3846
  ret i64 %r3847
L3848:
  store i64 0, ptr %t3832
  br label %L3835
L3835:
  %r3849 = load i64, ptr %t3623
  store i64 %r3849, ptr %t3850
  %r3851 = load i64, ptr %t3850
  %r3852 = load i64, ptr %t3625
  store i64 %r3852, ptr %t3853
  %r3854 = load i64, ptr %t3853
  store i64 0, ptr %t3855
  %r3856 = load i64, ptr %t3855
  %r3857 = call i64 @rt_push_decimal(i64 %r3851,i64 %r3854,i64 %r3856)
  store i64 %r3857, ptr %t3858
  store i64 0, ptr %t3859
  %r3860 = load i64, ptr %t3859
  ret i64 %r3860
}
define i64 @rt_str_equal(i64 %a108,i64 %a109) {
entry:
  %t3861 = alloca i64
  %t3862 = alloca i64
  %t3864 = alloca i64
  %t3867 = alloca i64
  %t3869 = alloca i64
  %t3871 = alloca i64
  %t3874 = alloca i64
  %t3876 = alloca i64
  %t3878 = alloca i64
  %t3881 = alloca i64
  %t3883 = alloca i64
  %t3885 = alloca i64
  %t3887 = alloca i64
  %t3890 = alloca i64
  %t3895 = alloca i64
  %t3902 = alloca i64
  %t3898 = alloca i64
  %t3906 = alloca i64
  %t3907 = alloca i64
  %t3912 = alloca i64
  %t3919 = alloca i64
  %t3915 = alloca i64
  %t3923 = alloca i64
  %t3924 = alloca i64
  %t3928 = alloca i64
  %t3931 = alloca i64
  %t3934 = alloca i64
  %t3935 = alloca i64
  %t3939 = alloca i64
  %t3942 = alloca i64
  %t3945 = alloca i64
  %t3952 = alloca i64
  %t3954 = alloca i64
  %t3956 = alloca i64
  %t3957 = alloca i64
  %t3962 = alloca i64
  %t3969 = alloca i64
  %t3965 = alloca i64
  %t3972 = alloca i64
  store i64 %a108, ptr %t3861
  store i64 %a109, ptr %t3862
  %r3863 = load i64, ptr %t3861
  store i64 %r3863, ptr %t3864
  %r3865 = load i64, ptr %t3864
  %r3866 = call i64 @rt_sv_obj(i64 %r3865)
  store i64 %r3866, ptr %t3867
  %r3868 = load i64, ptr %t3867
  store i64 %r3868, ptr %t3869
  %r3870 = load i64, ptr %t3862
  store i64 %r3870, ptr %t3871
  %r3872 = load i64, ptr %t3871
  %r3873 = call i64 @rt_sv_obj(i64 %r3872)
  store i64 %r3873, ptr %t3874
  %r3875 = load i64, ptr %t3874
  store i64 %r3875, ptr %t3876
  %r3877 = load i64, ptr %t3869
  store i64 %r3877, ptr %t3878
  %r3879 = load i64, ptr %t3878
  %r3880 = call i64 @rt_peek(i64 %r3879)
  store i64 %r3880, ptr %t3881
  %r3882 = load i64, ptr %t3881
  store i64 %r3882, ptr %t3883
  %r3884 = load i64, ptr %t3883
  store i64 %r3884, ptr %t3885
  %r3886 = load i64, ptr %t3876
  store i64 %r3886, ptr %t3887
  %r3888 = load i64, ptr %t3887
  %r3889 = call i64 @rt_peek(i64 %r3888)
  store i64 %r3889, ptr %t3890
  %r3891 = load i64, ptr %t3885
  %r3892 = load i64, ptr %t3890
  %r3893 = icmp ne i64 %r3891, %r3892
  %r3894 = zext i1 %r3893 to i64
  store i64 %r3894, ptr %t3895
  %r3896 = load i64, ptr %t3895
  %r3897 = icmp ne i64 %r3896, 0
  store i64 zeroinitializer, ptr %t3898
  br i1 %r3897, label %L3899, label %L3901
L3899:
  store i64 0, ptr %t3902
  %r3903 = load i64, ptr %t3902
  ret i64 %r3903
L3904:
  store i64 0, ptr %t3898
  br label %L3901
L3901:
  %r3905 = load i64, ptr %t3883
  store i64 %r3905, ptr %t3906
  store i64 0, ptr %t3907
  %r3908 = load i64, ptr %t3906
  %r3909 = load i64, ptr %t3907
  %r3910 = icmp eq i64 %r3908, %r3909
  %r3911 = zext i1 %r3910 to i64
  store i64 %r3911, ptr %t3912
  %r3913 = load i64, ptr %t3912
  %r3914 = icmp ne i64 %r3913, 0
  store i64 zeroinitializer, ptr %t3915
  br i1 %r3914, label %L3916, label %L3918
L3916:
  store i64 1, ptr %t3919
  %r3920 = load i64, ptr %t3919
  ret i64 %r3920
L3921:
  store i64 0, ptr %t3915
  br label %L3918
L3918:
  %r3922 = load i64, ptr %t3869
  store i64 %r3922, ptr %t3923
  store i64 16, ptr %t3924
  %r3925 = load i64, ptr %t3923
  %r3926 = load i64, ptr %t3924
  %r3927 = call i64 @rt_wadd(i64 %r3925, i64 %r3926, i64 7)
  store i64 %r3927, ptr %t3928
  %r3929 = load i64, ptr %t3928
  %r3930 = call i64 @rt_peek(i64 %r3929)
  store i64 %r3930, ptr %t3931
  %r3932 = load i64, ptr %t3931
  %r3933 = load i64, ptr %t3876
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
  %r3944 = load i64, ptr %t3883
  store i64 %r3944, ptr %t3945
  %r3946 = load i64, ptr %t3945
  %r3947 = load i64, ptr %t3931
  %r3948 = load i64, ptr %t3942
  %r3949 = load i64, ptr %t3945
  %r3950 = call i32 @memcmp(i64 %r3947, i64 %r3948, i64 %r3949)
  %r3951 = sext i32 %r3950 to i64
  store i64 %r3951, ptr %t3952
  %r3953 = load i64, ptr %t3952
  store i64 %r3953, ptr %t3954
  %r3955 = load i64, ptr %t3954
  store i64 %r3955, ptr %t3956
  store i64 0, ptr %t3957
  %r3958 = load i64, ptr %t3956
  %r3959 = load i64, ptr %t3957
  %r3960 = icmp eq i64 %r3958, %r3959
  %r3961 = zext i1 %r3960 to i64
  store i64 %r3961, ptr %t3962
  %r3963 = load i64, ptr %t3962
  %r3964 = icmp ne i64 %r3963, 0
  store i64 zeroinitializer, ptr %t3965
  br i1 %r3964, label %L3966, label %L3968
L3966:
  store i64 1, ptr %t3969
  %r3970 = load i64, ptr %t3969
  ret i64 %r3970
L3971:
  store i64 0, ptr %t3965
  br label %L3968
L3968:
  store i64 0, ptr %t3972
  %r3973 = load i64, ptr %t3972
  ret i64 %r3973
}
define i64 @rt_str_say(i64 %a110) {
entry:
  %t3974 = alloca i64
  %t3976 = alloca i64
  %t3979 = alloca i64
  %t3981 = alloca i64
  %t3983 = alloca i64
  %t3985 = alloca i64
  %t3988 = alloca i64
  %t3991 = alloca i64
  %t3994 = alloca i64
  %t3997 = alloca i64
  %t4003 = alloca i64
  %t4005 = alloca i64
  %t4007 = alloca i64
  %t4008 = alloca i64
  %t4013 = alloca i64
  %t4020 = alloca i64
  %t4023 = alloca i64
  %t4016 = alloca i64
  %t4024 = alloca i64
  store i64 %a110, ptr %t3974
  %r3975 = load i64, ptr %t3974
  store i64 %r3975, ptr %t3976
  %r3977 = load i64, ptr %t3976
  %r3978 = call i64 @rt_sv_obj(i64 %r3977)
  store i64 %r3978, ptr %t3979
  %r3980 = load i64, ptr %t3979
  store i64 %r3980, ptr %t3981
  %r3982 = load i64, ptr %t3981
  store i64 %r3982, ptr %t3983
  %r3984 = load i64, ptr %t3983
  store i64 2, ptr %t3985
  %r3986 = load i64, ptr %t3985
  %r3987 = call i64 @rt_at(i64 %r3984,i64 %r3986)
  store i64 %r3987, ptr %t3988
  %r3989 = load i64, ptr %t3988
  %r3990 = call i64 @rt_peek(i64 %r3989)
  store i64 %r3990, ptr %t3991
  %r3992 = load i64, ptr %t3991
  %r3993 = load i64, ptr %t3981
  store i64 %r3993, ptr %t3994
  %r3995 = load i64, ptr %t3994
  %r3996 = call i64 @rt_peek(i64 %r3995)
  store i64 %r3996, ptr %t3997
  %r3998 = load i64, ptr %t3997
  %r3999 = load i64, ptr %t3991
  %r4000 = load i64, ptr %t3997
  %r4001 = call i32 @tr_say(i64 %r3999, i64 %r4000)
  %r4002 = sext i32 %r4001 to i64
  store i64 %r4002, ptr %t4003
  %r4004 = load i64, ptr %t4003
  store i64 %r4004, ptr %t4005
  %r4006 = load i64, ptr %t4005
  store i64 %r4006, ptr %t4007
  store i64 0, ptr %t4008
  %r4009 = load i64, ptr %t4007
  %r4010 = load i64, ptr %t4008
  %r4011 = icmp ne i64 %r4009, %r4010
  %r4012 = zext i1 %r4011 to i64
  store i64 %r4012, ptr %t4013
  %r4014 = load i64, ptr %t4013
  %r4015 = icmp ne i64 %r4014, 0
  store i64 zeroinitializer, ptr %t4016
  br i1 %r4015, label %L4017, label %L4019
L4017:
  store i64 102, ptr %t4020
  %r4021 = load i64, ptr %t4020
  %r4022 = call i64 @rt_quit(i64 %r4021)
  store i64 %r4022, ptr %t4023
  store i64 0, ptr %t4016
  br label %L4019
L4019:
  store i64 0, ptr %t4024
  %r4025 = load i64, ptr %t4024
  ret i64 %r4025
}
define i64 @rt_display(i64 %a111,i64 %a112) {
entry:
  %t4026 = alloca i64
  %t4027 = alloca i64
  %t4029 = alloca i64
  %t4031 = alloca i64
  %t4033 = alloca i64
  %t4036 = alloca i64
  %t4039 = alloca i64
  %t4042 = alloca i64
  %t4044 = alloca i64
  %t4047 = alloca i64
  %t4049 = alloca i64
  %t4052 = alloca i64
  %t4053 = alloca i64
  store i64 %a111, ptr %t4026
  store i64 %a112, ptr %t4027
  %r4028 = call i64 @rt_str_new()
  store i64 %r4028, ptr %t4029
  %r4030 = load i64, ptr %t4029
  store i64 %r4030, ptr %t4031
  %r4032 = load i64, ptr %t4031
  store i64 %r4032, ptr %t4033
  %r4034 = load i64, ptr %t4033
  %r4035 = load i64, ptr %t4027
  store i64 %r4035, ptr %t4036
  %r4037 = load i64, ptr %t4036
  %r4038 = load i64, ptr %t4026
  store i64 %r4038, ptr %t4039
  %r4040 = load i64, ptr %t4039
  %r4041 = call i64 @rt_str_push_value(i64 %r4034,i64 %r4037,i64 %r4040)
  store i64 %r4041, ptr %t4042
  %r4043 = load i64, ptr %t4031
  store i64 %r4043, ptr %t4044
  %r4045 = load i64, ptr %t4044
  %r4046 = call i64 @rt_str_say(i64 %r4045)
  store i64 %r4046, ptr %t4047
  %r4048 = load i64, ptr %t4031
  store i64 %r4048, ptr %t4049
  %r4050 = load i64, ptr %t4049
  %r4051 = call i64 @rt_str_free(i64 %r4050)
  store i64 %r4051, ptr %t4052
  store i64 0, ptr %t4053
  %r4054 = load i64, ptr %t4053
  ret i64 %r4054
}
define i64 @rt_v_slot(i64 %a113) {
entry:
  %t4055 = alloca i64
  %t4056 = alloca i64
  %t4059 = alloca i64
  %t4062 = alloca i64
  %t4064 = alloca i64
  %t4067 = alloca i64
  store i64 %a113, ptr %t4055
  store i64 5, ptr %t4056
  %r4057 = load i64, ptr %t4056
  %r4058 = call i64 @rt_st(i64 %r4057)
  store i64 %r4058, ptr %t4059
  %r4060 = load i64, ptr %t4059
  %r4061 = load i64, ptr %t4055
  store i64 %r4061, ptr %t4062
  %r4063 = load i64, ptr %t4062
  store i64 32, ptr %t4064
  %r4065 = load i64, ptr %t4064
  %r4066 = call i64 @rt_slot(i64 %r4060,i64 %r4063,i64 %r4065)
  store i64 %r4066, ptr %t4067
  %r4068 = load i64, ptr %t4067
  ret i64 %r4068
}
define i64 @rt_vec_new() {
entry:
  %t4069 = alloca i64
  %t4071 = alloca i64
  %t4074 = alloca i64
  %t4075 = alloca i64
  %t4079 = alloca i64
  %t4082 = alloca i64
  %t4083 = alloca i64
  %t4086 = alloca i64
  %t4087 = alloca i64
  %t4091 = alloca i64
  %t4093 = alloca i64
  %t4095 = alloca i64
  %t4096 = alloca i64
  %t4101 = alloca i64
  %t4109 = alloca i64
  %t4112 = alloca i64
  %t4114 = alloca i64
  %t4115 = alloca i64
  %t4118 = alloca i64
  %t4121 = alloca i64
  %t4122 = alloca i64
  %t4126 = alloca i64
  %t4129 = alloca i64
  %t4131 = alloca i64
  %t4133 = alloca i64
  %t4136 = alloca i64
  %t4138 = alloca i64
  %t4140 = alloca i64
  %t4143 = alloca i64
  %t4145 = alloca i64
  %t4148 = alloca i64
  %t4150 = alloca i64
  %t4152 = alloca i64
  %t4155 = alloca i64
  %t4157 = alloca i64
  %t4160 = alloca i64
  %t4162 = alloca i64
  %t4164 = alloca i64
  %t4167 = alloca i64
  %t4169 = alloca i64
  %t4172 = alloca i64
  %t4174 = alloca i64
  %t4104 = alloca i64
  %t4177 = alloca i64
  %t4180 = alloca i64
  %t4181 = alloca i64
  %t4184 = alloca i64
  %t4189 = alloca i64
  %t4196 = alloca i64
  %t4199 = alloca i64
  %t4200 = alloca i64
  %t4204 = alloca i64
  %t4206 = alloca i64
  %t4207 = alloca i64
  %t4210 = alloca i64
  %t4211 = alloca i64
  %t4216 = alloca i64
  %t4223 = alloca i64
  %t4219 = alloca i64
  %t4226 = alloca i64
  %t4228 = alloca i64
  %t4229 = alloca i64
  %t4233 = alloca i64
  %t4238 = alloca i64
  %t4246 = alloca i64
  %t4241 = alloca i64
  %t4247 = alloca i64
  %t4249 = alloca i64
  %t4252 = alloca i64
  %t4255 = alloca i64
  %t4256 = alloca i64
  %t4260 = alloca i64
  %t4263 = alloca i64
  %t4266 = alloca i64
  %t4267 = alloca i64
  %t4270 = alloca i64
  %t4273 = alloca i64
  %t4192 = alloca i64
  %t4274 = alloca i64
  %t4277 = alloca i64
  %t4279 = alloca i64
  %t4281 = alloca i64
  %t4284 = alloca i64
  %t4286 = alloca i64
  %t4288 = alloca i64
  %t4290 = alloca i64
  %t4293 = alloca i64
  %t4295 = alloca i64
  %t4297 = alloca i64
  %t4300 = alloca i64
  %t4302 = alloca i64
  %t4305 = alloca i64
  %t4307 = alloca i64
  %t4309 = alloca i64
  %t4312 = alloca i64
  %t4314 = alloca i64
  %t4317 = alloca i64
  %t4319 = alloca i64
  %t4321 = alloca i64
  %t4324 = alloca i64
  %t4326 = alloca i64
  %t4329 = alloca i64
  %t4330 = alloca i64
  %t4333 = alloca i64
  %t4334 = alloca i64
  %t4338 = alloca i64
  %t4341 = alloca i64
  %t4343 = alloca i64
  store i64 9, ptr %t4069
  %r4070 = load i64, ptr %t4069
  store i64 9, ptr %t4071
  %r4072 = load i64, ptr %t4071
  %r4073 = call i64 @rt_st(i64 %r4072)
  store i64 %r4073, ptr %t4074
  store i64 1, ptr %t4075
  %r4076 = load i64, ptr %t4074
  %r4077 = load i64, ptr %t4075
  %r4078 = call i64 @rt_wadd(i64 %r4076, i64 %r4077, i64 7)
  store i64 %r4078, ptr %t4079
  %r4080 = load i64, ptr %t4079
  %r4081 = call i64 @rt_set_st(i64 %r4070,i64 %r4080)
  store i64 %r4081, ptr %t4082
  store i64 8, ptr %t4083
  %r4084 = load i64, ptr %t4083
  %r4085 = call i64 @rt_st(i64 %r4084)
  store i64 %r4085, ptr %t4086
  store i64 1, ptr %t4087
  %r4088 = load i64, ptr %t4086
  %r4089 = load i64, ptr %t4087
  %r4090 = call i64 @rt_wsub(i64 %r4088, i64 %r4089, i64 7)
  store i64 %r4090, ptr %t4091
  %r4092 = load i64, ptr %t4091
  store i64 %r4092, ptr %t4093
  %r4094 = load i64, ptr %t4093
  store i64 %r4094, ptr %t4095
  store i64 0, ptr %t4096
  %r4097 = load i64, ptr %t4095
  %r4098 = load i64, ptr %t4096
  %r4099 = icmp sge i64 %r4097, %r4098
  %r4100 = zext i1 %r4099 to i64
  store i64 %r4100, ptr %t4101
  %r4102 = load i64, ptr %t4101
  %r4103 = icmp ne i64 %r4102, 0
  store i64 zeroinitializer, ptr %t4104
  br i1 %r4103, label %L4105, label %L4107
L4105:
  %r4108 = load i64, ptr %t4093
  store i64 %r4108, ptr %t4109
  %r4110 = load i64, ptr %t4109
  %r4111 = call i64 @rt_v_slot(i64 %r4110)
  store i64 %r4111, ptr %t4112
  %r4113 = load i64, ptr %t4112
  store i64 %r4113, ptr %t4114
  store i64 8, ptr %t4115
  %r4116 = load i64, ptr %t4115
  %r4117 = load i64, ptr %t4114
  store i64 %r4117, ptr %t4118
  %r4119 = load i64, ptr %t4118
  %r4120 = call i64 @rt_peek(i64 %r4119)
  store i64 %r4120, ptr %t4121
  store i64 1, ptr %t4122
  %r4123 = load i64, ptr %t4121
  %r4124 = load i64, ptr %t4122
  %r4125 = call i64 @rt_wadd(i64 %r4123, i64 %r4124, i64 7)
  store i64 %r4125, ptr %t4126
  %r4127 = load i64, ptr %t4126
  %r4128 = call i64 @rt_set_st(i64 %r4116,i64 %r4127)
  store i64 %r4128, ptr %t4129
  %r4130 = load i64, ptr %t4114
  store i64 %r4130, ptr %t4131
  %r4132 = load i64, ptr %t4131
  store i64 0, ptr %t4133
  %r4134 = load i64, ptr %t4133
  %r4135 = call i64 @rt_poke(i64 %r4132,i64 %r4134)
  store i64 %r4135, ptr %t4136
  %r4137 = load i64, ptr %t4114
  store i64 %r4137, ptr %t4138
  %r4139 = load i64, ptr %t4138
  store i64 1, ptr %t4140
  %r4141 = load i64, ptr %t4140
  %r4142 = call i64 @rt_at(i64 %r4139,i64 %r4141)
  store i64 %r4142, ptr %t4143
  %r4144 = load i64, ptr %t4143
  store i64 0, ptr %t4145
  %r4146 = load i64, ptr %t4145
  %r4147 = call i64 @rt_poke(i64 %r4144,i64 %r4146)
  store i64 %r4147, ptr %t4148
  %r4149 = load i64, ptr %t4114
  store i64 %r4149, ptr %t4150
  %r4151 = load i64, ptr %t4150
  store i64 2, ptr %t4152
  %r4153 = load i64, ptr %t4152
  %r4154 = call i64 @rt_at(i64 %r4151,i64 %r4153)
  store i64 %r4154, ptr %t4155
  %r4156 = load i64, ptr %t4155
  store i64 0, ptr %t4157
  %r4158 = load i64, ptr %t4157
  %r4159 = call i64 @rt_poke(i64 %r4156,i64 %r4158)
  store i64 %r4159, ptr %t4160
  %r4161 = load i64, ptr %t4114
  store i64 %r4161, ptr %t4162
  %r4163 = load i64, ptr %t4162
  store i64 3, ptr %t4164
  %r4165 = load i64, ptr %t4164
  %r4166 = call i64 @rt_at(i64 %r4163,i64 %r4165)
  store i64 %r4166, ptr %t4167
  %r4168 = load i64, ptr %t4167
  store i64 0, ptr %t4169
  %r4170 = load i64, ptr %t4169
  %r4171 = call i64 @rt_poke(i64 %r4168,i64 %r4170)
  store i64 %r4171, ptr %t4172
  %r4173 = load i64, ptr %t4093
  store i64 %r4173, ptr %t4174
  %r4175 = load i64, ptr %t4174
  ret i64 %r4175
L4176:
  store i64 0, ptr %t4104
  br label %L4107
L4107:
  store i64 6, ptr %t4177
  %r4178 = load i64, ptr %t4177
  %r4179 = call i64 @rt_st(i64 %r4178)
  store i64 %r4179, ptr %t4180
  store i64 7, ptr %t4181
  %r4182 = load i64, ptr %t4181
  %r4183 = call i64 @rt_st(i64 %r4182)
  store i64 %r4183, ptr %t4184
  %r4185 = load i64, ptr %t4180
  %r4186 = load i64, ptr %t4184
  %r4187 = icmp eq i64 %r4185, %r4186
  %r4188 = zext i1 %r4187 to i64
  store i64 %r4188, ptr %t4189
  %r4190 = load i64, ptr %t4189
  %r4191 = icmp ne i64 %r4190, 0
  store i64 zeroinitializer, ptr %t4192
  br i1 %r4191, label %L4193, label %L4195
L4193:
  store i64 7, ptr %t4196
  %r4197 = load i64, ptr %t4196
  %r4198 = call i64 @rt_st(i64 %r4197)
  store i64 %r4198, ptr %t4199
  store i64 2, ptr %t4200
  %r4201 = load i64, ptr %t4199
  %r4202 = load i64, ptr %t4200
  %r4203 = call i64 @rt_wmul(i64 %r4201, i64 %r4202, i64 7)
  store i64 %r4203, ptr %t4204
  %r4205 = load i64, ptr %t4204
  store i64 %r4205, ptr %t4206
  store i64 7, ptr %t4207
  %r4208 = load i64, ptr %t4207
  %r4209 = call i64 @rt_st(i64 %r4208)
  store i64 %r4209, ptr %t4210
  store i64 16, ptr %t4211
  %r4212 = load i64, ptr %t4210
  %r4213 = load i64, ptr %t4211
  %r4214 = icmp slt i64 %r4212, %r4213
  %r4215 = zext i1 %r4214 to i64
  store i64 %r4215, ptr %t4216
  %r4217 = load i64, ptr %t4216
  %r4218 = icmp ne i64 %r4217, 0
  store i64 zeroinitializer, ptr %t4219
  br i1 %r4218, label %L4220, label %L4222
L4220:
  store i64 16, ptr %t4223
  %r4224 = load i64, ptr %t4223
  store i64 %r4224, ptr %t4206
  store i64 0, ptr %t4219
  br label %L4222
L4222:
  %r4225 = load i64, ptr %t4206
  store i64 %r4225, ptr %t4226
  %r4227 = call i64 @rt_max_word()
  store i64 %r4227, ptr %t4228
  store i64 32, ptr %t4229
  %r4230 = load i64, ptr %t4228
  %r4231 = load i64, ptr %t4229
  %r4232 = call i64 @rt_wquotient(i64 %r4230, i64 %r4231, i64 7)
  store i64 %r4232, ptr %t4233
  %r4234 = load i64, ptr %t4226
  %r4235 = load i64, ptr %t4233
  %r4236 = icmp sgt i64 %r4234, %r4235
  %r4237 = zext i1 %r4236 to i64
  store i64 %r4237, ptr %t4238
  %r4239 = load i64, ptr %t4238
  %r4240 = icmp ne i64 %r4239, 0
  store i64 zeroinitializer, ptr %t4241
  br i1 %r4240, label %L4242, label %L4244
L4242:
  %r4245 = call i64 @rt_sv_fail()
  store i64 %r4245, ptr %t4246
  store i64 0, ptr %t4241
  br label %L4244
L4244:
  store i64 5, ptr %t4247
  %r4248 = load i64, ptr %t4247
  store i64 5, ptr %t4249
  %r4250 = load i64, ptr %t4249
  %r4251 = call i64 @rt_st(i64 %r4250)
  store i64 %r4251, ptr %t4252
  %r4253 = load i64, ptr %t4252
  %r4254 = load i64, ptr %t4206
  store i64 %r4254, ptr %t4255
  store i64 32, ptr %t4256
  %r4257 = load i64, ptr %t4255
  %r4258 = load i64, ptr %t4256
  %r4259 = call i64 @rt_wmul(i64 %r4257, i64 %r4258, i64 7)
  store i64 %r4259, ptr %t4260
  %r4261 = load i64, ptr %t4260
  %r4262 = call i64 @rt_resize(i64 %r4253,i64 %r4261)
  store i64 %r4262, ptr %t4263
  %r4264 = load i64, ptr %t4263
  %r4265 = call i64 @rt_set_st(i64 %r4248,i64 %r4264)
  store i64 %r4265, ptr %t4266
  store i64 7, ptr %t4267
  %r4268 = load i64, ptr %t4267
  %r4269 = load i64, ptr %t4206
  store i64 %r4269, ptr %t4270
  %r4271 = load i64, ptr %t4270
  %r4272 = call i64 @rt_set_st(i64 %r4268,i64 %r4271)
  store i64 %r4272, ptr %t4273
  store i64 0, ptr %t4192
  br label %L4195
L4195:
  store i64 6, ptr %t4274
  %r4275 = load i64, ptr %t4274
  %r4276 = call i64 @rt_st(i64 %r4275)
  store i64 %r4276, ptr %t4277
  %r4278 = load i64, ptr %t4277
  store i64 %r4278, ptr %t4279
  %r4280 = load i64, ptr %t4279
  store i64 %r4280, ptr %t4281
  %r4282 = load i64, ptr %t4281
  %r4283 = call i64 @rt_v_slot(i64 %r4282)
  store i64 %r4283, ptr %t4284
  %r4285 = load i64, ptr %t4284
  store i64 %r4285, ptr %t4286
  %r4287 = load i64, ptr %t4286
  store i64 %r4287, ptr %t4288
  %r4289 = load i64, ptr %t4288
  store i64 0, ptr %t4290
  %r4291 = load i64, ptr %t4290
  %r4292 = call i64 @rt_poke(i64 %r4289,i64 %r4291)
  store i64 %r4292, ptr %t4293
  %r4294 = load i64, ptr %t4286
  store i64 %r4294, ptr %t4295
  %r4296 = load i64, ptr %t4295
  store i64 1, ptr %t4297
  %r4298 = load i64, ptr %t4297
  %r4299 = call i64 @rt_at(i64 %r4296,i64 %r4298)
  store i64 %r4299, ptr %t4300
  %r4301 = load i64, ptr %t4300
  store i64 0, ptr %t4302
  %r4303 = load i64, ptr %t4302
  %r4304 = call i64 @rt_poke(i64 %r4301,i64 %r4303)
  store i64 %r4304, ptr %t4305
  %r4306 = load i64, ptr %t4286
  store i64 %r4306, ptr %t4307
  %r4308 = load i64, ptr %t4307
  store i64 2, ptr %t4309
  %r4310 = load i64, ptr %t4309
  %r4311 = call i64 @rt_at(i64 %r4308,i64 %r4310)
  store i64 %r4311, ptr %t4312
  %r4313 = load i64, ptr %t4312
  store i64 0, ptr %t4314
  %r4315 = load i64, ptr %t4314
  %r4316 = call i64 @rt_poke(i64 %r4313,i64 %r4315)
  store i64 %r4316, ptr %t4317
  %r4318 = load i64, ptr %t4286
  store i64 %r4318, ptr %t4319
  %r4320 = load i64, ptr %t4319
  store i64 3, ptr %t4321
  %r4322 = load i64, ptr %t4321
  %r4323 = call i64 @rt_at(i64 %r4320,i64 %r4322)
  store i64 %r4323, ptr %t4324
  %r4325 = load i64, ptr %t4324
  store i64 0, ptr %t4326
  %r4327 = load i64, ptr %t4326
  %r4328 = call i64 @rt_poke(i64 %r4325,i64 %r4327)
  store i64 %r4328, ptr %t4329
  store i64 6, ptr %t4330
  %r4331 = load i64, ptr %t4330
  %r4332 = load i64, ptr %t4279
  store i64 %r4332, ptr %t4333
  store i64 1, ptr %t4334
  %r4335 = load i64, ptr %t4333
  %r4336 = load i64, ptr %t4334
  %r4337 = call i64 @rt_wadd(i64 %r4335, i64 %r4336, i64 7)
  store i64 %r4337, ptr %t4338
  %r4339 = load i64, ptr %t4338
  %r4340 = call i64 @rt_set_st(i64 %r4331,i64 %r4339)
  store i64 %r4340, ptr %t4341
  %r4342 = load i64, ptr %t4279
  store i64 %r4342, ptr %t4343
  %r4344 = load i64, ptr %t4343
  ret i64 %r4344
}
define i64 @rt_vec_obj(i64 %a114) {
entry:
  %t4345 = alloca i64
  %t4347 = alloca i64
  %t4351 = alloca i64
  store i64 %a114, ptr %t4345
  %r4346 = load i64, ptr %t4345
  store i64 %r4346, ptr %t4347
  %r4348 = load i64, ptr %t4347
  %r4349 = load i64, ptr %t4347
  %r4350 = call i64 @tr_vec_slot(i64 %r4349)
  store i64 %r4350, ptr %t4351
  %r4352 = load i64, ptr %t4351
  ret i64 %r4352
}
define i64 @rt_plain(i64 %a115) {
entry:
  %t4353 = alloca i64
  %t4355 = alloca i64
  %t4356 = alloca i64
  %t4361 = alloca i64
  %t4363 = alloca i64
  %t4369 = alloca i64
  %t4370 = alloca i64
  %t4375 = alloca i64
  store i64 %a115, ptr %t4353
  %r4354 = load i64, ptr %t4353
  store i64 %r4354, ptr %t4355
  store i64 3, ptr %t4356
  %r4357 = load i64, ptr %t4355
  %r4358 = load i64, ptr %t4356
  %r4359 = icmp ne i64 %r4357, %r4358
  %r4360 = zext i1 %r4359 to i64
  store i64 %r4360, ptr %t4361
  %r4362 = load i64, ptr %t4361
  store i64 %r4362, ptr %t4363
  %r4364 = load i64, ptr %t4363
  %r4365 = icmp ne i64 %r4364, 0
  br i1 %r4365, label %L4366, label %L4367
L4366:
  %r4368 = load i64, ptr %t4353
  store i64 %r4368, ptr %t4369
  store i64 1000, ptr %t4370
  %r4371 = load i64, ptr %t4369
  %r4372 = load i64, ptr %t4370
  %r4373 = icmp slt i64 %r4371, %r4372
  %r4374 = zext i1 %r4373 to i64
  store i64 %r4374, ptr %t4375
  %r4376 = load i64, ptr %t4375
  store i64 %r4376, ptr %t4363
  br label %L4367
L4367:
  %r4377 = load i64, ptr %t4363
  ret i64 %r4377
}
define i64 @rt_vec_drop_elem(i64 %a116,i64 %a117) {
entry:
  %t4378 = alloca i64
  %t4379 = alloca i64
  %t4381 = alloca i64
  %t4382 = alloca i64
  %t4387 = alloca i64
  %t4395 = alloca i64
  %t4398 = alloca i64
  %t4400 = alloca i64
  %t4401 = alloca i64
  %t4406 = alloca i64
  %t4414 = alloca i64
  %t4417 = alloca i64
  %t4419 = alloca i64
  %t4420 = alloca i64
  %t4425 = alloca i64
  %t4432 = alloca i64
  %t4435 = alloca i64
  %t4436 = alloca i64
  %t4441 = alloca i64
  %t4449 = alloca i64
  %t4451 = alloca i64
  %t4453 = alloca i64
  %t4444 = alloca i64
  %t4454 = alloca i64
  %t4457 = alloca i64
  %t4460 = alloca i64
  %t4463 = alloca i64
  %t4428 = alloca i64
  %t4409 = alloca i64
  %t4390 = alloca i64
  store i64 %a116, ptr %t4378
  store i64 %a117, ptr %t4379
  %r4380 = load i64, ptr %t4378
  store i64 %r4380, ptr %t4381
  store i64 3, ptr %t4382
  %r4383 = load i64, ptr %t4381
  %r4384 = load i64, ptr %t4382
  %r4385 = icmp eq i64 %r4383, %r4384
  %r4386 = zext i1 %r4385 to i64
  store i64 %r4386, ptr %t4387
  %r4388 = load i64, ptr %t4387
  %r4389 = icmp ne i64 %r4388, 0
  store i64 zeroinitializer, ptr %t4390
  br i1 %r4389, label %L4391, label %L4392
L4391:
  %r4394 = load i64, ptr %t4379
  store i64 %r4394, ptr %t4395
  %r4396 = load i64, ptr %t4395
  %r4397 = call i64 @rt_str_free(i64 %r4396)
  store i64 %r4397, ptr %t4398
  store i64 0, ptr %t4390
  br label %L4393
L4392:
  %r4399 = load i64, ptr %t4378
  store i64 %r4399, ptr %t4400
  store i64 1000000, ptr %t4401
  %r4402 = load i64, ptr %t4400
  %r4403 = load i64, ptr %t4401
  %r4404 = icmp sge i64 %r4402, %r4403
  %r4405 = zext i1 %r4404 to i64
  store i64 %r4405, ptr %t4406
  %r4407 = load i64, ptr %t4406
  %r4408 = icmp ne i64 %r4407, 0
  store i64 zeroinitializer, ptr %t4409
  br i1 %r4408, label %L4410, label %L4411
L4410:
  %r4413 = load i64, ptr %t4379
  store i64 %r4413, ptr %t4414
  %r4415 = load i64, ptr %t4414
  %r4416 = call i64 @rt_vec_free(i64 %r4415)
  store i64 %r4416, ptr %t4417
  store i64 0, ptr %t4409
  br label %L4412
L4411:
  %r4418 = load i64, ptr %t4378
  store i64 %r4418, ptr %t4419
  store i64 1000, ptr %t4420
  %r4421 = load i64, ptr %t4419
  %r4422 = load i64, ptr %t4420
  %r4423 = icmp sge i64 %r4421, %r4422
  %r4424 = zext i1 %r4423 to i64
  store i64 %r4424, ptr %t4425
  %r4426 = load i64, ptr %t4425
  %r4427 = icmp ne i64 %r4426, 0
  store i64 zeroinitializer, ptr %t4428
  br i1 %r4427, label %L4429, label %L4431
L4429:
  store i64 12, ptr %t4432
  %r4433 = load i64, ptr %t4432
  %r4434 = call i64 @rt_st(i64 %r4433)
  store i64 %r4434, ptr %t4435
  store i64 0, ptr %t4436
  %r4437 = load i64, ptr %t4435
  %r4438 = load i64, ptr %t4436
  %r4439 = icmp eq i64 %r4437, %r4438
  %r4440 = zext i1 %r4439 to i64
  store i64 %r4440, ptr %t4441
  %r4442 = load i64, ptr %t4441
  %r4443 = icmp ne i64 %r4442, 0
  store i64 zeroinitializer, ptr %t4444
  br i1 %r4443, label %L4445, label %L4447
L4445:
  %r4448 = call i64 @rt_m_prefix()
  store i64 %r4448, ptr %t4449
  %r4450 = call i64 @rt_m_drop_hook()
  store i64 %r4450, ptr %t4451
  %r4452 = call i64 @rt_die()
  store i64 %r4452, ptr %t4453
  store i64 0, ptr %t4444
  br label %L4447
L4447:
  store i64 12, ptr %t4454
  %r4455 = load i64, ptr %t4454
  %r4456 = call i64 @rt_st(i64 %r4455)
  store i64 %r4456, ptr %t4457
  %r4458 = load i64, ptr %t4457
  %r4459 = load i64, ptr %t4378
  store i64 %r4459, ptr %t4460
  %r4461 = load i64, ptr %t4460
  %r4462 = load i64, ptr %t4379
  store i64 %r4462, ptr %t4463
  %r4464 = load i64, ptr %t4463
  %r4465 = load i64, ptr %t4457
  %r4466 = load i64, ptr %t4460
  %r4467 = load i64, ptr %t4463
  call void @tr_call2v(i64 %r4465, i64 %r4466, i64 %r4467)
  store i64 0, ptr %t4428
  br label %L4431
L4431:
  %r4468 = load i64, ptr %t4428
  store i64 %r4468, ptr %t4409
  br label %L4412
L4412:
  %r4469 = load i64, ptr %t4409
  store i64 %r4469, ptr %t4390
  br label %L4393
L4393:
  %r4470 = load i64, ptr %t4390
  ret i64 %r4470
}
define i64 @rt_vec_copy_elem(i64 %a118,i64 %a119) {
entry:
  %t4471 = alloca i64
  %t4472 = alloca i64
  %t4474 = alloca i64
  %t4475 = alloca i64
  %t4480 = alloca i64
  %t4488 = alloca i64
  %t4491 = alloca i64
  %t4483 = alloca i64
  %t4495 = alloca i64
  %t4496 = alloca i64
  %t4501 = alloca i64
  %t4509 = alloca i64
  %t4512 = alloca i64
  %t4504 = alloca i64
  %t4516 = alloca i64
  %t4517 = alloca i64
  %t4522 = alloca i64
  %t4529 = alloca i64
  %t4532 = alloca i64
  %t4533 = alloca i64
  %t4538 = alloca i64
  %t4546 = alloca i64
  %t4548 = alloca i64
  %t4550 = alloca i64
  %t4541 = alloca i64
  %t4551 = alloca i64
  %t4554 = alloca i64
  %t4557 = alloca i64
  %t4560 = alloca i64
  %t4566 = alloca i64
  %t4525 = alloca i64
  %t4570 = alloca i64
  store i64 %a118, ptr %t4471
  store i64 %a119, ptr %t4472
  %r4473 = load i64, ptr %t4471
  store i64 %r4473, ptr %t4474
  store i64 3, ptr %t4475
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
  %r4487 = load i64, ptr %t4472
  store i64 %r4487, ptr %t4488
  %r4489 = load i64, ptr %t4488
  %r4490 = call i64 @rt_str_copy(i64 %r4489)
  store i64 %r4490, ptr %t4491
  %r4492 = load i64, ptr %t4491
  ret i64 %r4492
L4493:
  store i64 0, ptr %t4483
  br label %L4486
L4486:
  %r4494 = load i64, ptr %t4471
  store i64 %r4494, ptr %t4495
  store i64 1000000, ptr %t4496
  %r4497 = load i64, ptr %t4495
  %r4498 = load i64, ptr %t4496
  %r4499 = icmp sge i64 %r4497, %r4498
  %r4500 = zext i1 %r4499 to i64
  store i64 %r4500, ptr %t4501
  %r4502 = load i64, ptr %t4501
  %r4503 = icmp ne i64 %r4502, 0
  store i64 zeroinitializer, ptr %t4504
  br i1 %r4503, label %L4505, label %L4507
L4505:
  %r4508 = load i64, ptr %t4472
  store i64 %r4508, ptr %t4509
  %r4510 = load i64, ptr %t4509
  %r4511 = call i64 @rt_vec_copy(i64 %r4510)
  store i64 %r4511, ptr %t4512
  %r4513 = load i64, ptr %t4512
  ret i64 %r4513
L4514:
  store i64 0, ptr %t4504
  br label %L4507
L4507:
  %r4515 = load i64, ptr %t4471
  store i64 %r4515, ptr %t4516
  store i64 1000, ptr %t4517
  %r4518 = load i64, ptr %t4516
  %r4519 = load i64, ptr %t4517
  %r4520 = icmp sge i64 %r4518, %r4519
  %r4521 = zext i1 %r4520 to i64
  store i64 %r4521, ptr %t4522
  %r4523 = load i64, ptr %t4522
  %r4524 = icmp ne i64 %r4523, 0
  store i64 zeroinitializer, ptr %t4525
  br i1 %r4524, label %L4526, label %L4528
L4526:
  store i64 11, ptr %t4529
  %r4530 = load i64, ptr %t4529
  %r4531 = call i64 @rt_st(i64 %r4530)
  store i64 %r4531, ptr %t4532
  store i64 0, ptr %t4533
  %r4534 = load i64, ptr %t4532
  %r4535 = load i64, ptr %t4533
  %r4536 = icmp eq i64 %r4534, %r4535
  %r4537 = zext i1 %r4536 to i64
  store i64 %r4537, ptr %t4538
  %r4539 = load i64, ptr %t4538
  %r4540 = icmp ne i64 %r4539, 0
  store i64 zeroinitializer, ptr %t4541
  br i1 %r4540, label %L4542, label %L4544
L4542:
  %r4545 = call i64 @rt_m_prefix()
  store i64 %r4545, ptr %t4546
  %r4547 = call i64 @rt_m_copy_hook()
  store i64 %r4547, ptr %t4548
  %r4549 = call i64 @rt_die()
  store i64 %r4549, ptr %t4550
  store i64 0, ptr %t4541
  br label %L4544
L4544:
  store i64 11, ptr %t4551
  %r4552 = load i64, ptr %t4551
  %r4553 = call i64 @rt_st(i64 %r4552)
  store i64 %r4553, ptr %t4554
  %r4555 = load i64, ptr %t4554
  %r4556 = load i64, ptr %t4471
  store i64 %r4556, ptr %t4557
  %r4558 = load i64, ptr %t4557
  %r4559 = load i64, ptr %t4472
  store i64 %r4559, ptr %t4560
  %r4561 = load i64, ptr %t4560
  %r4562 = load i64, ptr %t4554
  %r4563 = load i64, ptr %t4557
  %r4564 = load i64, ptr %t4560
  %r4565 = call i64 @tr_call2(i64 %r4562, i64 %r4563, i64 %r4564)
  store i64 %r4565, ptr %t4566
  %r4567 = load i64, ptr %t4566
  ret i64 %r4567
L4568:
  store i64 0, ptr %t4525
  br label %L4528
L4528:
  %r4569 = load i64, ptr %t4472
  store i64 %r4569, ptr %t4570
  %r4571 = load i64, ptr %t4570
  ret i64 %r4571
}
define i64 @rt_vec_free(i64 %a120) {
entry:
  %t4572 = alloca i64
  %t4574 = alloca i64
  %t4575 = alloca i64
  %t4580 = alloca i64
  %t4587 = alloca i64
  %t4583 = alloca i64
  %t4591 = alloca i64
  %t4594 = alloca i64
  %t4596 = alloca i64
  %t4598 = alloca i64
  %t4601 = alloca i64
  %t4603 = alloca i64
  %t4605 = alloca i64
  %t4607 = alloca i64
  %t4610 = alloca i64
  %t4613 = alloca i64
  %t4615 = alloca i64
  %t4616 = alloca i64
  %t4618 = alloca i64
  %t4620 = alloca i64
  %t4623 = alloca i64
  %t4631 = alloca i64
  %t4626 = alloca i64
  %t4637 = alloca i64
  %t4639 = alloca i64
  %t4644 = alloca i64
  %t4648 = alloca i64
  %t4651 = alloca i64
  %t4654 = alloca i64
  %t4656 = alloca i64
  %t4659 = alloca i64
  %t4662 = alloca i64
  %t4665 = alloca i64
  %t4668 = alloca i64
  %t4671 = alloca i64
  %t4674 = alloca i64
  %t4675 = alloca i64
  %t4679 = alloca i64
  %t4682 = alloca i64
  %t4685 = alloca i64
  %t4687 = alloca i64
  %t4689 = alloca i64
  %t4691 = alloca i64
  %t4694 = alloca i64
  %t4697 = alloca i64
  %t4701 = alloca i64
  %t4703 = alloca i64
  %t4706 = alloca i64
  %t4708 = alloca i64
  %t4711 = alloca i64
  %t4713 = alloca i64
  %t4715 = alloca i64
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
  store i64 %a120, ptr %t4572
  %r4573 = load i64, ptr %t4572
  store i64 %r4573, ptr %t4574
  store i64 -1, ptr %t4575
  %r4576 = load i64, ptr %t4574
  %r4577 = load i64, ptr %t4575
  %r4578 = icmp eq i64 %r4576, %r4577
  %r4579 = zext i1 %r4578 to i64
  store i64 %r4579, ptr %t4580
  %r4581 = load i64, ptr %t4580
  %r4582 = icmp ne i64 %r4581, 0
  store i64 zeroinitializer, ptr %t4583
  br i1 %r4582, label %L4584, label %L4586
L4584:
  store i64 0, ptr %t4587
  %r4588 = load i64, ptr %t4587
  ret i64 %r4588
L4589:
  store i64 0, ptr %t4583
  br label %L4586
L4586:
  %r4590 = load i64, ptr %t4572
  store i64 %r4590, ptr %t4591
  %r4592 = load i64, ptr %t4591
  %r4593 = call i64 @rt_vec_obj(i64 %r4592)
  store i64 %r4593, ptr %t4594
  %r4595 = load i64, ptr %t4594
  store i64 %r4595, ptr %t4596
  %r4597 = load i64, ptr %t4596
  store i64 %r4597, ptr %t4598
  %r4599 = load i64, ptr %t4598
  %r4600 = call i64 @rt_peek(i64 %r4599)
  store i64 %r4600, ptr %t4601
  %r4602 = load i64, ptr %t4601
  store i64 %r4602, ptr %t4603
  %r4604 = load i64, ptr %t4596
  store i64 %r4604, ptr %t4605
  %r4606 = load i64, ptr %t4605
  store i64 3, ptr %t4607
  %r4608 = load i64, ptr %t4607
  %r4609 = call i64 @rt_at(i64 %r4606,i64 %r4608)
  store i64 %r4609, ptr %t4610
  %r4611 = load i64, ptr %t4610
  %r4612 = call i64 @rt_peek(i64 %r4611)
  store i64 %r4612, ptr %t4613
  %r4614 = load i64, ptr %t4613
  store i64 %r4614, ptr %t4615
  store i64 0, ptr %t4616
  %r4617 = load i64, ptr %t4616
  store i64 %r4617, ptr %t4618
  %r4619 = load i64, ptr %t4615
  store i64 %r4619, ptr %t4620
  %r4621 = load i64, ptr %t4620
  %r4622 = call i64 @rt_plain(i64 %r4621)
  store i64 %r4622, ptr %t4623
  %r4624 = load i64, ptr %t4623
  %r4625 = icmp ne i64 %r4624, 0
  store i64 zeroinitializer, ptr %t4626
  br i1 %r4625, label %L4627, label %L4629
L4627:
  %r4630 = load i64, ptr %t4603
  store i64 %r4630, ptr %t4631
  %r4632 = load i64, ptr %t4631
  store i64 %r4632, ptr %t4618
  store i64 0, ptr %t4626
  br label %L4629
L4629:
  br label %L4633
L4633:
  %r4636 = load i64, ptr %t4618
  store i64 %r4636, ptr %t4637
  %r4638 = load i64, ptr %t4603
  store i64 %r4638, ptr %t4639
  %r4640 = load i64, ptr %t4637
  %r4641 = load i64, ptr %t4639
  %r4642 = icmp slt i64 %r4640, %r4641
  %r4643 = zext i1 %r4642 to i64
  store i64 %r4643, ptr %t4644
  %r4645 = load i64, ptr %t4644
  %r4646 = icmp ne i64 %r4645, 0
  br i1 %r4646, label %L4634, label %L4635
L4634:
  %r4647 = load i64, ptr %t4615
  store i64 %r4647, ptr %t4648
  %r4649 = load i64, ptr %t4648
  %r4650 = load i64, ptr %t4572
  store i64 %r4650, ptr %t4651
  %r4652 = load i64, ptr %t4651
  %r4653 = call i64 @rt_v_slot(i64 %r4652)
  store i64 %r4653, ptr %t4654
  %r4655 = load i64, ptr %t4654
  store i64 2, ptr %t4656
  %r4657 = load i64, ptr %t4656
  %r4658 = call i64 @rt_at(i64 %r4655,i64 %r4657)
  store i64 %r4658, ptr %t4659
  %r4660 = load i64, ptr %t4659
  %r4661 = call i64 @rt_peek(i64 %r4660)
  store i64 %r4661, ptr %t4662
  %r4663 = load i64, ptr %t4662
  %r4664 = load i64, ptr %t4618
  store i64 %r4664, ptr %t4665
  %r4666 = load i64, ptr %t4665
  %r4667 = call i64 @rt_at(i64 %r4663,i64 %r4666)
  store i64 %r4667, ptr %t4668
  %r4669 = load i64, ptr %t4668
  %r4670 = call i64 @rt_peek(i64 %r4669)
  store i64 %r4670, ptr %t4671
  %r4672 = load i64, ptr %t4671
  %r4673 = call i64 @rt_vec_drop_elem(i64 %r4649,i64 %r4672)
  store i64 %r4673, ptr %t4674
  store i64 1, ptr %t4675
  %r4676 = load i64, ptr %t4618
  %r4677 = load i64, ptr %t4675
  %r4678 = call i64 @rt_wadd(i64 %r4676, i64 %r4677, i64 7)
  store i64 %r4678, ptr %t4679
  %r4680 = load i64, ptr %t4679
  store i64 %r4680, ptr %t4618
  br label %L4633
L4635:
  %r4681 = load i64, ptr %t4572
  store i64 %r4681, ptr %t4682
  %r4683 = load i64, ptr %t4682
  %r4684 = call i64 @rt_v_slot(i64 %r4683)
  store i64 %r4684, ptr %t4685
  %r4686 = load i64, ptr %t4685
  store i64 %r4686, ptr %t4687
  %r4688 = load i64, ptr %t4687
  store i64 %r4688, ptr %t4689
  %r4690 = load i64, ptr %t4689
  store i64 2, ptr %t4691
  %r4692 = load i64, ptr %t4691
  %r4693 = call i64 @rt_at(i64 %r4690,i64 %r4692)
  store i64 %r4693, ptr %t4694
  %r4695 = load i64, ptr %t4694
  %r4696 = call i64 @rt_peek(i64 %r4695)
  store i64 %r4696, ptr %t4697
  %r4698 = load i64, ptr %t4697
  %r4699 = load i64, ptr %t4697
  call void @free(i64 %r4699)
  %r4700 = load i64, ptr %t4687
  store i64 %r4700, ptr %t4701
  %r4702 = load i64, ptr %t4701
  store i64 2, ptr %t4703
  %r4704 = load i64, ptr %t4703
  %r4705 = call i64 @rt_at(i64 %r4702,i64 %r4704)
  store i64 %r4705, ptr %t4706
  %r4707 = load i64, ptr %t4706
  store i64 0, ptr %t4708
  %r4709 = load i64, ptr %t4708
  %r4710 = call i64 @rt_poke(i64 %r4707,i64 %r4709)
  store i64 %r4710, ptr %t4711
  %r4712 = load i64, ptr %t4687
  store i64 %r4712, ptr %t4713
  %r4714 = load i64, ptr %t4713
  store i64 1, ptr %t4715
  %r4716 = load i64, ptr %t4715
  %r4717 = call i64 @rt_at(i64 %r4714,i64 %r4716)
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
  %r4741 = load i64, ptr %t4572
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
define i64 @rt_vec_len(i64 %a121) {
entry:
  %t4767 = alloca i64
  %t4769 = alloca i64
  %t4772 = alloca i64
  %t4775 = alloca i64
  store i64 %a121, ptr %t4767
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
define i64 @rt_vec_room(i64 %a122,i64 %a123) {
entry:
  %t4777 = alloca i64
  %t4778 = alloca i64
  %t4780 = alloca i64
  %t4782 = alloca i64
  %t4784 = alloca i64
  %t4787 = alloca i64
  %t4790 = alloca i64
  %t4795 = alloca i64
  %t4803 = alloca i64
  %t4805 = alloca i64
  %t4808 = alloca i64
  %t4811 = alloca i64
  %t4814 = alloca i64
  %t4816 = alloca i64
  %t4819 = alloca i64
  %t4821 = alloca i64
  %t4823 = alloca i64
  %t4825 = alloca i64
  %t4826 = alloca i64
  %t4830 = alloca i64
  %t4835 = alloca i64
  %t4843 = alloca i64
  %t4838 = alloca i64
  %t4845 = alloca i64
  %t4847 = alloca i64
  %t4850 = alloca i64
  %t4853 = alloca i64
  %t4855 = alloca i64
  %t4858 = alloca i64
  %t4861 = alloca i64
  %t4864 = alloca i64
  %t4865 = alloca i64
  %t4869 = alloca i64
  %t4872 = alloca i64
  %t4875 = alloca i64
  %t4877 = alloca i64
  %t4879 = alloca i64
  %t4882 = alloca i64
  %t4885 = alloca i64
  %t4888 = alloca i64
  %t4798 = alloca i64
  store i64 %a122, ptr %t4777
  store i64 %a123, ptr %t4778
  %r4779 = load i64, ptr %t4778
  store i64 %r4779, ptr %t4780
  %r4781 = load i64, ptr %t4777
  store i64 %r4781, ptr %t4782
  %r4783 = load i64, ptr %t4782
  store i64 1, ptr %t4784
  %r4785 = load i64, ptr %t4784
  %r4786 = call i64 @rt_at(i64 %r4783,i64 %r4785)
  store i64 %r4786, ptr %t4787
  %r4788 = load i64, ptr %t4787
  %r4789 = call i64 @rt_peek(i64 %r4788)
  store i64 %r4789, ptr %t4790
  %r4791 = load i64, ptr %t4780
  %r4792 = load i64, ptr %t4790
  %r4793 = icmp sgt i64 %r4791, %r4792
  %r4794 = zext i1 %r4793 to i64
  store i64 %r4794, ptr %t4795
  %r4796 = load i64, ptr %t4795
  %r4797 = icmp ne i64 %r4796, 0
  store i64 zeroinitializer, ptr %t4798
  br i1 %r4797, label %L4799, label %L4801
L4799:
  %r4802 = load i64, ptr %t4777
  store i64 %r4802, ptr %t4803
  %r4804 = load i64, ptr %t4803
  store i64 1, ptr %t4805
  %r4806 = load i64, ptr %t4805
  %r4807 = call i64 @rt_at(i64 %r4804,i64 %r4806)
  store i64 %r4807, ptr %t4808
  %r4809 = load i64, ptr %t4808
  %r4810 = call i64 @rt_peek(i64 %r4809)
  store i64 %r4810, ptr %t4811
  %r4812 = load i64, ptr %t4811
  %r4813 = load i64, ptr %t4778
  store i64 %r4813, ptr %t4814
  %r4815 = load i64, ptr %t4814
  store i64 8, ptr %t4816
  %r4817 = load i64, ptr %t4816
  %r4818 = call i64 @rt_grown_cap(i64 %r4812,i64 %r4815,i64 %r4817)
  store i64 %r4818, ptr %t4819
  %r4820 = load i64, ptr %t4819
  store i64 %r4820, ptr %t4821
  %r4822 = load i64, ptr %t4821
  store i64 %r4822, ptr %t4823
  %r4824 = call i64 @rt_max_word()
  store i64 %r4824, ptr %t4825
  store i64 8, ptr %t4826
  %r4827 = load i64, ptr %t4825
  %r4828 = load i64, ptr %t4826
  %r4829 = call i64 @rt_wquotient(i64 %r4827, i64 %r4828, i64 7)
  store i64 %r4829, ptr %t4830
  %r4831 = load i64, ptr %t4823
  %r4832 = load i64, ptr %t4830
  %r4833 = icmp sgt i64 %r4831, %r4832
  %r4834 = zext i1 %r4833 to i64
  store i64 %r4834, ptr %t4835
  %r4836 = load i64, ptr %t4835
  %r4837 = icmp ne i64 %r4836, 0
  store i64 zeroinitializer, ptr %t4838
  br i1 %r4837, label %L4839, label %L4841
L4839:
  %r4842 = call i64 @rt_sv_fail()
  store i64 %r4842, ptr %t4843
  store i64 0, ptr %t4838
  br label %L4841
L4841:
  %r4844 = load i64, ptr %t4777
  store i64 %r4844, ptr %t4845
  %r4846 = load i64, ptr %t4845
  store i64 2, ptr %t4847
  %r4848 = load i64, ptr %t4847
  %r4849 = call i64 @rt_at(i64 %r4846,i64 %r4848)
  store i64 %r4849, ptr %t4850
  %r4851 = load i64, ptr %t4850
  %r4852 = load i64, ptr %t4777
  store i64 %r4852, ptr %t4853
  %r4854 = load i64, ptr %t4853
  store i64 2, ptr %t4855
  %r4856 = load i64, ptr %t4855
  %r4857 = call i64 @rt_at(i64 %r4854,i64 %r4856)
  store i64 %r4857, ptr %t4858
  %r4859 = load i64, ptr %t4858
  %r4860 = call i64 @rt_peek(i64 %r4859)
  store i64 %r4860, ptr %t4861
  %r4862 = load i64, ptr %t4861
  %r4863 = load i64, ptr %t4821
  store i64 %r4863, ptr %t4864
  store i64 8, ptr %t4865
  %r4866 = load i64, ptr %t4864
  %r4867 = load i64, ptr %t4865
  %r4868 = call i64 @rt_wmul(i64 %r4866, i64 %r4867, i64 7)
  store i64 %r4868, ptr %t4869
  %r4870 = load i64, ptr %t4869
  %r4871 = call i64 @rt_resize(i64 %r4862,i64 %r4870)
  store i64 %r4871, ptr %t4872
  %r4873 = load i64, ptr %t4872
  %r4874 = call i64 @rt_poke(i64 %r4851,i64 %r4873)
  store i64 %r4874, ptr %t4875
  %r4876 = load i64, ptr %t4777
  store i64 %r4876, ptr %t4877
  %r4878 = load i64, ptr %t4877
  store i64 1, ptr %t4879
  %r4880 = load i64, ptr %t4879
  %r4881 = call i64 @rt_at(i64 %r4878,i64 %r4880)
  store i64 %r4881, ptr %t4882
  %r4883 = load i64, ptr %t4882
  %r4884 = load i64, ptr %t4821
  store i64 %r4884, ptr %t4885
  %r4886 = load i64, ptr %t4885
  %r4887 = call i64 @rt_poke(i64 %r4883,i64 %r4886)
  store i64 %r4887, ptr %t4888
  store i64 0, ptr %t4798
  br label %L4801
L4801:
  %r4889 = load i64, ptr %t4798
  ret i64 %r4889
}
define i64 @rt_vec_push(i64 %a124,i64 %a125) {
entry:
  %t4890 = alloca i64
  %t4891 = alloca i64
  %t4893 = alloca i64
  %t4896 = alloca i64
  %t4898 = alloca i64
  %t4900 = alloca i64
  %t4903 = alloca i64
  %t4905 = alloca i64
  %t4907 = alloca i64
  %t4910 = alloca i64
  %t4911 = alloca i64
  %t4915 = alloca i64
  %t4918 = alloca i64
  %t4920 = alloca i64
  %t4922 = alloca i64
  %t4925 = alloca i64
  %t4928 = alloca i64
  %t4931 = alloca i64
  %t4934 = alloca i64
  %t4937 = alloca i64
  %t4940 = alloca i64
  %t4942 = alloca i64
  %t4945 = alloca i64
  %t4946 = alloca i64
  %t4950 = alloca i64
  %t4953 = alloca i64
  %t4954 = alloca i64
  store i64 %a124, ptr %t4890
  store i64 %a125, ptr %t4891
  %r4892 = load i64, ptr %t4890
  store i64 %r4892, ptr %t4893
  %r4894 = load i64, ptr %t4893
  %r4895 = call i64 @rt_vec_obj(i64 %r4894)
  store i64 %r4895, ptr %t4896
  %r4897 = load i64, ptr %t4896
  store i64 %r4897, ptr %t4898
  %r4899 = load i64, ptr %t4898
  store i64 %r4899, ptr %t4900
  %r4901 = load i64, ptr %t4900
  %r4902 = call i64 @rt_peek(i64 %r4901)
  store i64 %r4902, ptr %t4903
  %r4904 = load i64, ptr %t4903
  store i64 %r4904, ptr %t4905
  %r4906 = load i64, ptr %t4898
  store i64 %r4906, ptr %t4907
  %r4908 = load i64, ptr %t4907
  %r4909 = load i64, ptr %t4905
  store i64 %r4909, ptr %t4910
  store i64 1, ptr %t4911
  %r4912 = load i64, ptr %t4910
  %r4913 = load i64, ptr %t4911
  %r4914 = call i64 @rt_wadd(i64 %r4912, i64 %r4913, i64 7)
  store i64 %r4914, ptr %t4915
  %r4916 = load i64, ptr %t4915
  %r4917 = call i64 @rt_vec_room(i64 %r4908,i64 %r4916)
  store i64 %r4917, ptr %t4918
  %r4919 = load i64, ptr %t4898
  store i64 %r4919, ptr %t4920
  %r4921 = load i64, ptr %t4920
  store i64 2, ptr %t4922
  %r4923 = load i64, ptr %t4922
  %r4924 = call i64 @rt_at(i64 %r4921,i64 %r4923)
  store i64 %r4924, ptr %t4925
  %r4926 = load i64, ptr %t4925
  %r4927 = call i64 @rt_peek(i64 %r4926)
  store i64 %r4927, ptr %t4928
  %r4929 = load i64, ptr %t4928
  %r4930 = load i64, ptr %t4905
  store i64 %r4930, ptr %t4931
  %r4932 = load i64, ptr %t4931
  %r4933 = call i64 @rt_at(i64 %r4929,i64 %r4932)
  store i64 %r4933, ptr %t4934
  %r4935 = load i64, ptr %t4934
  %r4936 = load i64, ptr %t4891
  store i64 %r4936, ptr %t4937
  %r4938 = load i64, ptr %t4937
  %r4939 = call i64 @rt_poke(i64 %r4935,i64 %r4938)
  store i64 %r4939, ptr %t4940
  %r4941 = load i64, ptr %t4898
  store i64 %r4941, ptr %t4942
  %r4943 = load i64, ptr %t4942
  %r4944 = load i64, ptr %t4905
  store i64 %r4944, ptr %t4945
  store i64 1, ptr %t4946
  %r4947 = load i64, ptr %t4945
  %r4948 = load i64, ptr %t4946
  %r4949 = call i64 @rt_wadd(i64 %r4947, i64 %r4948, i64 7)
  store i64 %r4949, ptr %t4950
  %r4951 = load i64, ptr %t4950
  %r4952 = call i64 @rt_poke(i64 %r4943,i64 %r4951)
  store i64 %r4952, ptr %t4953
  store i64 0, ptr %t4954
  %r4955 = load i64, ptr %t4954
  ret i64 %r4955
}
define i64 @rt_vec_get(i64 %a126,i64 %a127) {
entry:
  %t4956 = alloca i64
  %t4957 = alloca i64
  %t4959 = alloca i64
  %t4962 = alloca i64
  %t4964 = alloca i64
  %t4966 = alloca i64
  %t4969 = alloca i64
  %t4974 = alloca i64
  %t4977 = alloca i64
  store i64 %a126, ptr %t4956
  store i64 %a127, ptr %t4957
  %r4958 = load i64, ptr %t4956
  store i64 %r4958, ptr %t4959
  %r4960 = load i64, ptr %t4959
  %r4961 = call i64 @rt_vec_obj(i64 %r4960)
  store i64 %r4961, ptr %t4962
  %r4963 = load i64, ptr %t4962
  store i64 %r4963, ptr %t4964
  %r4965 = load i64, ptr %t4964
  store i64 %r4965, ptr %t4966
  %r4967 = load i64, ptr %t4966
  %r4968 = load i64, ptr %t4957
  store i64 %r4968, ptr %t4969
  %r4970 = load i64, ptr %t4969
  %r4971 = load i64, ptr %t4966
  %r4972 = load i64, ptr %t4969
  %r4973 = call i64 @tr_vec_place(i64 %r4971, i64 %r4972)
  store i64 %r4973, ptr %t4974
  %r4975 = load i64, ptr %t4974
  %r4976 = call i64 @rt_peek(i64 %r4975)
  store i64 %r4976, ptr %t4977
  %r4978 = load i64, ptr %t4977
  ret i64 %r4978
}
define i64 @rt_vec_set(i64 %a128,i64 %a129,i64 %a130) {
entry:
  %t4979 = alloca i64
  %t4980 = alloca i64
  %t4981 = alloca i64
  %t4983 = alloca i64
  %t4986 = alloca i64
  %t4988 = alloca i64
  %t4990 = alloca i64
  %t4993 = alloca i64
  %t4998 = alloca i64
  %t5001 = alloca i64
  %t5004 = alloca i64
  %t5005 = alloca i64
  store i64 %a128, ptr %t4979
  store i64 %a129, ptr %t4980
  store i64 %a130, ptr %t4981
  %r4982 = load i64, ptr %t4979
  store i64 %r4982, ptr %t4983
  %r4984 = load i64, ptr %t4983
  %r4985 = call i64 @rt_vec_obj(i64 %r4984)
  store i64 %r4985, ptr %t4986
  %r4987 = load i64, ptr %t4986
  store i64 %r4987, ptr %t4988
  %r4989 = load i64, ptr %t4988
  store i64 %r4989, ptr %t4990
  %r4991 = load i64, ptr %t4990
  %r4992 = load i64, ptr %t4980
  store i64 %r4992, ptr %t4993
  %r4994 = load i64, ptr %t4993
  %r4995 = load i64, ptr %t4990
  %r4996 = load i64, ptr %t4993
  %r4997 = call i64 @tr_vec_place(i64 %r4995, i64 %r4996)
  store i64 %r4997, ptr %t4998
  %r4999 = load i64, ptr %t4998
  %r5000 = load i64, ptr %t4981
  store i64 %r5000, ptr %t5001
  %r5002 = load i64, ptr %t5001
  %r5003 = call i64 @rt_poke(i64 %r4999,i64 %r5002)
  store i64 %r5003, ptr %t5004
  store i64 0, ptr %t5005
  %r5006 = load i64, ptr %t5005
  ret i64 %r5006
}
define i64 @rt_vec_pushk(i64 %a131,i64 %a132,i64 %a133) {
entry:
  %t5007 = alloca i64
  %t5008 = alloca i64
  %t5009 = alloca i64
  %t5011 = alloca i64
  %t5014 = alloca i64
  %t5016 = alloca i64
  %t5019 = alloca i64
  %t5022 = alloca i64
  %t5025 = alloca i64
  %t5027 = alloca i64
  %t5030 = alloca i64
  %t5033 = alloca i64
  store i64 %a131, ptr %t5007
  store i64 %a132, ptr %t5008
  store i64 %a133, ptr %t5009
  %r5010 = load i64, ptr %t5007
  store i64 %r5010, ptr %t5011
  %r5012 = load i64, ptr %t5011
  %r5013 = call i64 @rt_vec_obj(i64 %r5012)
  store i64 %r5013, ptr %t5014
  %r5015 = load i64, ptr %t5014
  store i64 3, ptr %t5016
  %r5017 = load i64, ptr %t5016
  %r5018 = call i64 @rt_at(i64 %r5015,i64 %r5017)
  store i64 %r5018, ptr %t5019
  %r5020 = load i64, ptr %t5019
  %r5021 = load i64, ptr %t5009
  store i64 %r5021, ptr %t5022
  %r5023 = load i64, ptr %t5022
  %r5024 = call i64 @rt_poke(i64 %r5020,i64 %r5023)
  store i64 %r5024, ptr %t5025
  %r5026 = load i64, ptr %t5007
  store i64 %r5026, ptr %t5027
  %r5028 = load i64, ptr %t5027
  %r5029 = load i64, ptr %t5008
  store i64 %r5029, ptr %t5030
  %r5031 = load i64, ptr %t5030
  %r5032 = call i64 @rt_vec_push(i64 %r5028,i64 %r5031)
  store i64 %r5032, ptr %t5033
  %r5034 = load i64, ptr %t5033
  ret i64 %r5034
}
define i64 @rt_vec_set_own(i64 %a134,i64 %a135,i64 %a136,i64 %a137) {
entry:
  %t5035 = alloca i64
  %t5036 = alloca i64
  %t5037 = alloca i64
  %t5038 = alloca i64
  %t5040 = alloca i64
  %t5043 = alloca i64
  %t5045 = alloca i64
  %t5047 = alloca i64
  %t5050 = alloca i64
  %t5055 = alloca i64
  %t5057 = alloca i64
  %t5059 = alloca i64
  %t5061 = alloca i64
  %t5064 = alloca i64
  %t5067 = alloca i64
  %t5070 = alloca i64
  %t5072 = alloca i64
  %t5075 = alloca i64
  %t5083 = alloca i64
  %t5086 = alloca i64
  %t5089 = alloca i64
  %t5091 = alloca i64
  %t5094 = alloca i64
  %t5097 = alloca i64
  %t5100 = alloca i64
  %t5078 = alloca i64
  %t5101 = alloca i64
  store i64 %a134, ptr %t5035
  store i64 %a135, ptr %t5036
  store i64 %a136, ptr %t5037
  store i64 %a137, ptr %t5038
  %r5039 = load i64, ptr %t5035
  store i64 %r5039, ptr %t5040
  %r5041 = load i64, ptr %t5040
  %r5042 = call i64 @rt_vec_obj(i64 %r5041)
  store i64 %r5042, ptr %t5043
  %r5044 = load i64, ptr %t5043
  store i64 %r5044, ptr %t5045
  %r5046 = load i64, ptr %t5045
  store i64 %r5046, ptr %t5047
  %r5048 = load i64, ptr %t5047
  %r5049 = load i64, ptr %t5036
  store i64 %r5049, ptr %t5050
  %r5051 = load i64, ptr %t5050
  %r5052 = load i64, ptr %t5047
  %r5053 = load i64, ptr %t5050
  %r5054 = call i64 @tr_vec_place(i64 %r5052, i64 %r5053)
  store i64 %r5054, ptr %t5055
  %r5056 = load i64, ptr %t5055
  store i64 %r5056, ptr %t5057
  %r5058 = load i64, ptr %t5045
  store i64 %r5058, ptr %t5059
  %r5060 = load i64, ptr %t5059
  store i64 3, ptr %t5061
  %r5062 = load i64, ptr %t5061
  %r5063 = call i64 @rt_at(i64 %r5060,i64 %r5062)
  store i64 %r5063, ptr %t5064
  %r5065 = load i64, ptr %t5064
  %r5066 = load i64, ptr %t5038
  store i64 %r5066, ptr %t5067
  %r5068 = load i64, ptr %t5067
  %r5069 = call i64 @rt_poke(i64 %r5065,i64 %r5068)
  store i64 %r5069, ptr %t5070
  %r5071 = load i64, ptr %t5038
  store i64 %r5071, ptr %t5072
  %r5073 = load i64, ptr %t5072
  %r5074 = call i64 @rt_plain(i64 %r5073)
  store i64 %r5074, ptr %t5075
  %r5076 = load i64, ptr %t5075
  %r5077 = icmp ne i64 %r5076, 0
  store i64 zeroinitializer, ptr %t5078
  br i1 %r5077, label %L5079, label %L5080
L5079:
  %r5082 = load i64, ptr %t5057
  store i64 %r5082, ptr %t5083
  %r5084 = load i64, ptr %t5083
  %r5085 = load i64, ptr %t5037
  store i64 %r5085, ptr %t5086
  %r5087 = load i64, ptr %t5086
  %r5088 = call i64 @rt_poke(i64 %r5084,i64 %r5087)
  store i64 %r5088, ptr %t5089
  store i64 0, ptr %t5078
  br label %L5081
L5080:
  %r5090 = load i64, ptr %t5057
  store i64 %r5090, ptr %t5091
  %r5092 = load i64, ptr %t5091
  %r5093 = load i64, ptr %t5037
  store i64 %r5093, ptr %t5094
  %r5095 = load i64, ptr %t5094
  %r5096 = load i64, ptr %t5038
  store i64 %r5096, ptr %t5097
  %r5098 = load i64, ptr %t5097
  %r5099 = call i64 @rt_vec_replace(i64 %r5092,i64 %r5095,i64 %r5098)
  store i64 %r5099, ptr %t5100
  store i64 0, ptr %t5078
  br label %L5081
L5081:
  store i64 0, ptr %t5101
  %r5102 = load i64, ptr %t5101
  ret i64 %r5102
}
define i64 @rt_vec_replace(i64 %a138,i64 %a139,i64 %a140) {
entry:
  %t5103 = alloca i64
  %t5104 = alloca i64
  %t5105 = alloca i64
  %t5107 = alloca i64
  %t5110 = alloca i64
  %t5112 = alloca i64
  %t5114 = alloca i64
  %t5117 = alloca i64
  %t5120 = alloca i64
  %t5122 = alloca i64
  %t5125 = alloca i64
  %t5128 = alloca i64
  store i64 %a138, ptr %t5103
  store i64 %a139, ptr %t5104
  store i64 %a140, ptr %t5105
  %r5106 = load i64, ptr %t5103
  store i64 %r5106, ptr %t5107
  %r5108 = load i64, ptr %t5107
  %r5109 = call i64 @rt_peek(i64 %r5108)
  store i64 %r5109, ptr %t5110
  %r5111 = load i64, ptr %t5110
  store i64 %r5111, ptr %t5112
  %r5113 = load i64, ptr %t5103
  store i64 %r5113, ptr %t5114
  %r5115 = load i64, ptr %t5114
  %r5116 = load i64, ptr %t5104
  store i64 %r5116, ptr %t5117
  %r5118 = load i64, ptr %t5117
  %r5119 = call i64 @rt_poke(i64 %r5115,i64 %r5118)
  store i64 %r5119, ptr %t5120
  %r5121 = load i64, ptr %t5105
  store i64 %r5121, ptr %t5122
  %r5123 = load i64, ptr %t5122
  %r5124 = load i64, ptr %t5112
  store i64 %r5124, ptr %t5125
  %r5126 = load i64, ptr %t5125
  %r5127 = call i64 @rt_vec_drop_elem(i64 %r5123,i64 %r5126)
  store i64 %r5127, ptr %t5128
  ret i64 0
}
define i64 @rt_vec_repeat(i64 %a141,i64 %a142,i64 %a143,i64 %a144) {
entry:
  %t5129 = alloca i64
  %t5130 = alloca i64
  %t5131 = alloca i64
  %t5132 = alloca i64
  %t5134 = alloca i64
  %t5135 = alloca i64
  %t5140 = alloca i64
  %t5148 = alloca i64
  %t5151 = alloca i64
  %t5154 = alloca i64
  %t5155 = alloca i64
  %t5143 = alloca i64
  %t5159 = alloca i64
  %t5162 = alloca i64
  %t5170 = alloca i64
  %t5173 = alloca i64
  %t5175 = alloca i64
  %t5177 = alloca i64
  %t5180 = alloca i64
  %t5182 = alloca i64
  %t5184 = alloca i64
  %t5186 = alloca i64
  %t5187 = alloca i64
  %t5191 = alloca i64
  %t5193 = alloca i64
  %t5197 = alloca i64
  %t5202 = alloca i64
  %t5210 = alloca i64
  %t5205 = alloca i64
  %t5212 = alloca i64
  %t5214 = alloca i64
  %t5218 = alloca i64
  %t5220 = alloca i64
  %t5222 = alloca i64
  %t5225 = alloca i64
  %t5228 = alloca i64
  %t5230 = alloca i64
  %t5232 = alloca i64
  %t5235 = alloca i64
  %t5238 = alloca i64
  %t5241 = alloca i64
  %t5243 = alloca i64
  %t5245 = alloca i64
  %t5248 = alloca i64
  %t5251 = alloca i64
  %t5254 = alloca i64
  %t5257 = alloca i64
  %t5259 = alloca i64
  %t5261 = alloca i64
  %t5264 = alloca i64
  %t5267 = alloca i64
  %t5268 = alloca i64
  %t5270 = alloca i64
  %t5275 = alloca i64
  %t5277 = alloca i64
  %t5282 = alloca i64
  %t5286 = alloca i64
  %t5288 = alloca i64
  %t5290 = alloca i64
  %t5292 = alloca i64
  %t5294 = alloca i64
  %t5298 = alloca i64
  %t5303 = alloca i64
  %t5311 = alloca i64
  %t5313 = alloca i64
  %t5317 = alloca i64
  %t5306 = alloca i64
  %t5320 = alloca i64
  %t5323 = alloca i64
  %t5326 = alloca i64
  %t5329 = alloca i64
  %t5332 = alloca i64
  %t5333 = alloca i64
  %t5337 = alloca i64
  %t5343 = alloca i64
  %t5345 = alloca i64
  %t5349 = alloca i64
  %t5352 = alloca i64
  %t5355 = alloca i64
  %t5358 = alloca i64
  %t5359 = alloca i64
  %t5165 = alloca i64
  %t5363 = alloca i64
  %t5366 = alloca i64
  %t5369 = alloca i64
  %t5372 = alloca i64
  %t5373 = alloca i64
  %t5375 = alloca i64
  %t5380 = alloca i64
  %t5382 = alloca i64
  %t5387 = alloca i64
  %t5391 = alloca i64
  %t5394 = alloca i64
  %t5397 = alloca i64
  %t5400 = alloca i64
  %t5403 = alloca i64
  %t5404 = alloca i64
  %t5408 = alloca i64
  %t5410 = alloca i64
  store i64 %a141, ptr %t5129
  store i64 %a142, ptr %t5130
  store i64 %a143, ptr %t5131
  store i64 %a144, ptr %t5132
  %r5133 = load i64, ptr %t5132
  store i64 %r5133, ptr %t5134
  store i64 0, ptr %t5135
  %r5136 = load i64, ptr %t5134
  %r5137 = load i64, ptr %t5135
  %r5138 = icmp sle i64 %r5136, %r5137
  %r5139 = zext i1 %r5138 to i64
  store i64 %r5139, ptr %t5140
  %r5141 = load i64, ptr %t5140
  %r5142 = icmp ne i64 %r5141, 0
  store i64 zeroinitializer, ptr %t5143
  br i1 %r5142, label %L5144, label %L5146
L5144:
  %r5147 = load i64, ptr %t5131
  store i64 %r5147, ptr %t5148
  %r5149 = load i64, ptr %t5148
  %r5150 = load i64, ptr %t5130
  store i64 %r5150, ptr %t5151
  %r5152 = load i64, ptr %t5151
  %r5153 = call i64 @rt_vec_drop_elem(i64 %r5149,i64 %r5152)
  store i64 %r5153, ptr %t5154
  store i64 0, ptr %t5155
  %r5156 = load i64, ptr %t5155
  ret i64 %r5156
L5157:
  store i64 0, ptr %t5143
  br label %L5146
L5146:
  %r5158 = load i64, ptr %t5131
  store i64 %r5158, ptr %t5159
  %r5160 = load i64, ptr %t5159
  %r5161 = call i64 @rt_plain(i64 %r5160)
  store i64 %r5161, ptr %t5162
  %r5163 = load i64, ptr %t5162
  %r5164 = icmp ne i64 %r5163, 0
  store i64 zeroinitializer, ptr %t5165
  br i1 %r5164, label %L5166, label %L5168
L5166:
  %r5169 = load i64, ptr %t5129
  store i64 %r5169, ptr %t5170
  %r5171 = load i64, ptr %t5170
  %r5172 = call i64 @rt_vec_obj(i64 %r5171)
  store i64 %r5172, ptr %t5173
  %r5174 = load i64, ptr %t5173
  store i64 %r5174, ptr %t5175
  %r5176 = load i64, ptr %t5175
  store i64 %r5176, ptr %t5177
  %r5178 = load i64, ptr %t5177
  %r5179 = call i64 @rt_peek(i64 %r5178)
  store i64 %r5179, ptr %t5180
  %r5181 = load i64, ptr %t5180
  store i64 %r5181, ptr %t5182
  %r5183 = load i64, ptr %t5132
  store i64 %r5183, ptr %t5184
  %r5185 = call i64 @rt_max_word()
  store i64 %r5185, ptr %t5186
  store i64 8, ptr %t5187
  %r5188 = load i64, ptr %t5186
  %r5189 = load i64, ptr %t5187
  %r5190 = call i64 @rt_wquotient(i64 %r5188, i64 %r5189, i64 7)
  store i64 %r5190, ptr %t5191
  %r5192 = load i64, ptr %t5182
  store i64 %r5192, ptr %t5193
  %r5194 = load i64, ptr %t5191
  %r5195 = load i64, ptr %t5193
  %r5196 = call i64 @rt_wsub(i64 %r5194, i64 %r5195, i64 7)
  store i64 %r5196, ptr %t5197
  %r5198 = load i64, ptr %t5184
  %r5199 = load i64, ptr %t5197
  %r5200 = icmp sgt i64 %r5198, %r5199
  %r5201 = zext i1 %r5200 to i64
  store i64 %r5201, ptr %t5202
  %r5203 = load i64, ptr %t5202
  %r5204 = icmp ne i64 %r5203, 0
  store i64 zeroinitializer, ptr %t5205
  br i1 %r5204, label %L5206, label %L5208
L5206:
  %r5209 = call i64 @rt_sv_fail()
  store i64 %r5209, ptr %t5210
  store i64 0, ptr %t5205
  br label %L5208
L5208:
  %r5211 = load i64, ptr %t5182
  store i64 %r5211, ptr %t5212
  %r5213 = load i64, ptr %t5132
  store i64 %r5213, ptr %t5214
  %r5215 = load i64, ptr %t5212
  %r5216 = load i64, ptr %t5214
  %r5217 = call i64 @rt_wadd(i64 %r5215, i64 %r5216, i64 7)
  store i64 %r5217, ptr %t5218
  %r5219 = load i64, ptr %t5218
  store i64 %r5219, ptr %t5220
  %r5221 = load i64, ptr %t5175
  store i64 %r5221, ptr %t5222
  %r5223 = load i64, ptr %t5222
  %r5224 = load i64, ptr %t5220
  store i64 %r5224, ptr %t5225
  %r5226 = load i64, ptr %t5225
  %r5227 = call i64 @rt_vec_room(i64 %r5223,i64 %r5226)
  store i64 %r5227, ptr %t5228
  %r5229 = load i64, ptr %t5175
  store i64 %r5229, ptr %t5230
  %r5231 = load i64, ptr %t5230
  store i64 3, ptr %t5232
  %r5233 = load i64, ptr %t5232
  %r5234 = call i64 @rt_at(i64 %r5231,i64 %r5233)
  store i64 %r5234, ptr %t5235
  %r5236 = load i64, ptr %t5235
  %r5237 = load i64, ptr %t5131
  store i64 %r5237, ptr %t5238
  %r5239 = load i64, ptr %t5238
  %r5240 = call i64 @rt_poke(i64 %r5236,i64 %r5239)
  store i64 %r5240, ptr %t5241
  %r5242 = load i64, ptr %t5175
  store i64 %r5242, ptr %t5243
  %r5244 = load i64, ptr %t5243
  store i64 2, ptr %t5245
  %r5246 = load i64, ptr %t5245
  %r5247 = call i64 @rt_at(i64 %r5244,i64 %r5246)
  store i64 %r5247, ptr %t5248
  %r5249 = load i64, ptr %t5248
  %r5250 = call i64 @rt_peek(i64 %r5249)
  store i64 %r5250, ptr %t5251
  %r5252 = load i64, ptr %t5251
  %r5253 = load i64, ptr %t5182
  store i64 %r5253, ptr %t5254
  %r5255 = load i64, ptr %t5254
  %r5256 = call i64 @rt_at(i64 %r5252,i64 %r5255)
  store i64 %r5256, ptr %t5257
  %r5258 = load i64, ptr %t5257
  store i64 %r5258, ptr %t5259
  %r5260 = load i64, ptr %t5259
  store i64 %r5260, ptr %t5261
  %r5262 = load i64, ptr %t5261
  %r5263 = load i64, ptr %t5130
  store i64 %r5263, ptr %t5264
  %r5265 = load i64, ptr %t5264
  %r5266 = call i64 @rt_poke(i64 %r5262,i64 %r5265)
  store i64 %r5266, ptr %t5267
  store i64 1, ptr %t5268
  %r5269 = load i64, ptr %t5268
  store i64 %r5269, ptr %t5270
  br label %L5271
L5271:
  %r5274 = load i64, ptr %t5270
  store i64 %r5274, ptr %t5275
  %r5276 = load i64, ptr %t5132
  store i64 %r5276, ptr %t5277
  %r5278 = load i64, ptr %t5275
  %r5279 = load i64, ptr %t5277
  %r5280 = icmp slt i64 %r5278, %r5279
  %r5281 = zext i1 %r5280 to i64
  store i64 %r5281, ptr %t5282
  %r5283 = load i64, ptr %t5282
  %r5284 = icmp ne i64 %r5283, 0
  br i1 %r5284, label %L5272, label %L5273
L5272:
  %r5285 = load i64, ptr %t5270
  store i64 %r5285, ptr %t5286
  %r5287 = load i64, ptr %t5286
  store i64 %r5287, ptr %t5288
  %r5289 = load i64, ptr %t5288
  store i64 %r5289, ptr %t5290
  %r5291 = load i64, ptr %t5132
  store i64 %r5291, ptr %t5292
  %r5293 = load i64, ptr %t5270
  store i64 %r5293, ptr %t5294
  %r5295 = load i64, ptr %t5292
  %r5296 = load i64, ptr %t5294
  %r5297 = call i64 @rt_wsub(i64 %r5295, i64 %r5296, i64 7)
  store i64 %r5297, ptr %t5298
  %r5299 = load i64, ptr %t5290
  %r5300 = load i64, ptr %t5298
  %r5301 = icmp sgt i64 %r5299, %r5300
  %r5302 = zext i1 %r5301 to i64
  store i64 %r5302, ptr %t5303
  %r5304 = load i64, ptr %t5303
  %r5305 = icmp ne i64 %r5304, 0
  store i64 zeroinitializer, ptr %t5306
  br i1 %r5305, label %L5307, label %L5309
L5307:
  %r5310 = load i64, ptr %t5132
  store i64 %r5310, ptr %t5311
  %r5312 = load i64, ptr %t5270
  store i64 %r5312, ptr %t5313
  %r5314 = load i64, ptr %t5311
  %r5315 = load i64, ptr %t5313
  %r5316 = call i64 @rt_wsub(i64 %r5314, i64 %r5315, i64 7)
  store i64 %r5316, ptr %t5317
  %r5318 = load i64, ptr %t5317
  store i64 %r5318, ptr %t5288
  store i64 0, ptr %t5306
  br label %L5309
L5309:
  %r5319 = load i64, ptr %t5259
  store i64 %r5319, ptr %t5320
  %r5321 = load i64, ptr %t5320
  %r5322 = load i64, ptr %t5270
  store i64 %r5322, ptr %t5323
  %r5324 = load i64, ptr %t5323
  %r5325 = call i64 @rt_at(i64 %r5321,i64 %r5324)
  store i64 %r5325, ptr %t5326
  %r5327 = load i64, ptr %t5326
  %r5328 = load i64, ptr %t5259
  store i64 %r5328, ptr %t5329
  %r5330 = load i64, ptr %t5329
  %r5331 = load i64, ptr %t5288
  store i64 %r5331, ptr %t5332
  store i64 8, ptr %t5333
  %r5334 = load i64, ptr %t5332
  %r5335 = load i64, ptr %t5333
  %r5336 = call i64 @rt_wmul(i64 %r5334, i64 %r5335, i64 7)
  store i64 %r5336, ptr %t5337
  %r5338 = load i64, ptr %t5337
  %r5339 = load i64, ptr %t5326
  %r5340 = load i64, ptr %t5329
  %r5341 = load i64, ptr %t5337
  %r5342 = call i64 @memcpy(i64 %r5339, i64 %r5340, i64 %r5341)
  store i64 %r5342, ptr %t5343
  %r5344 = load i64, ptr %t5288
  store i64 %r5344, ptr %t5345
  %r5346 = load i64, ptr %t5270
  %r5347 = load i64, ptr %t5345
  %r5348 = call i64 @rt_wadd(i64 %r5346, i64 %r5347, i64 7)
  store i64 %r5348, ptr %t5349
  %r5350 = load i64, ptr %t5349
  store i64 %r5350, ptr %t5270
  br label %L5271
L5273:
  %r5351 = load i64, ptr %t5175
  store i64 %r5351, ptr %t5352
  %r5353 = load i64, ptr %t5352
  %r5354 = load i64, ptr %t5220
  store i64 %r5354, ptr %t5355
  %r5356 = load i64, ptr %t5355
  %r5357 = call i64 @rt_poke(i64 %r5353,i64 %r5356)
  store i64 %r5357, ptr %t5358
  store i64 0, ptr %t5359
  %r5360 = load i64, ptr %t5359
  ret i64 %r5360
L5361:
  store i64 0, ptr %t5165
  br label %L5168
L5168:
  %r5362 = load i64, ptr %t5129
  store i64 %r5362, ptr %t5363
  %r5364 = load i64, ptr %t5363
  %r5365 = load i64, ptr %t5130
  store i64 %r5365, ptr %t5366
  %r5367 = load i64, ptr %t5366
  %r5368 = load i64, ptr %t5131
  store i64 %r5368, ptr %t5369
  %r5370 = load i64, ptr %t5369
  %r5371 = call i64 @rt_vec_pushk(i64 %r5364,i64 %r5367,i64 %r5370)
  store i64 %r5371, ptr %t5372
  store i64 1, ptr %t5373
  %r5374 = load i64, ptr %t5373
  store i64 %r5374, ptr %t5375
  br label %L5376
L5376:
  %r5379 = load i64, ptr %t5375
  store i64 %r5379, ptr %t5380
  %r5381 = load i64, ptr %t5132
  store i64 %r5381, ptr %t5382
  %r5383 = load i64, ptr %t5380
  %r5384 = load i64, ptr %t5382
  %r5385 = icmp slt i64 %r5383, %r5384
  %r5386 = zext i1 %r5385 to i64
  store i64 %r5386, ptr %t5387
  %r5388 = load i64, ptr %t5387
  %r5389 = icmp ne i64 %r5388, 0
  br i1 %r5389, label %L5377, label %L5378
L5377:
  %r5390 = load i64, ptr %t5129
  store i64 %r5390, ptr %t5391
  %r5392 = load i64, ptr %t5391
  %r5393 = load i64, ptr %t5131
  store i64 %r5393, ptr %t5394
  %r5395 = load i64, ptr %t5394
  %r5396 = load i64, ptr %t5130
  store i64 %r5396, ptr %t5397
  %r5398 = load i64, ptr %t5397
  %r5399 = call i64 @rt_vec_copy_elem(i64 %r5395,i64 %r5398)
  store i64 %r5399, ptr %t5400
  %r5401 = load i64, ptr %t5400
  %r5402 = call i64 @rt_vec_push(i64 %r5392,i64 %r5401)
  store i64 %r5402, ptr %t5403
  store i64 1, ptr %t5404
  %r5405 = load i64, ptr %t5375
  %r5406 = load i64, ptr %t5404
  %r5407 = call i64 @rt_wadd(i64 %r5405, i64 %r5406, i64 7)
  store i64 %r5407, ptr %t5408
  %r5409 = load i64, ptr %t5408
  store i64 %r5409, ptr %t5375
  br label %L5376
L5378:
  store i64 0, ptr %t5410
  %r5411 = load i64, ptr %t5410
  ret i64 %r5411
}
define i64 @rt_vec_equal(i64 %a145,i64 %a146) {
entry:
  %t5412 = alloca i64
  %t5413 = alloca i64
  %t5415 = alloca i64
  %t5418 = alloca i64
  %t5420 = alloca i64
  %t5422 = alloca i64
  %t5425 = alloca i64
  %t5427 = alloca i64
  %t5429 = alloca i64
  %t5432 = alloca i64
  %t5434 = alloca i64
  %t5436 = alloca i64
  %t5438 = alloca i64
  %t5441 = alloca i64
  %t5446 = alloca i64
  %t5453 = alloca i64
  %t5449 = alloca i64
  %t5457 = alloca i64
  %t5458 = alloca i64
  %t5463 = alloca i64
  %t5470 = alloca i64
  %t5466 = alloca i64
  %t5474 = alloca i64
  %t5476 = alloca i64
  %t5479 = alloca i64
  %t5482 = alloca i64
  %t5484 = alloca i64
  %t5486 = alloca i64
  %t5488 = alloca i64
  %t5491 = alloca i64
  %t5494 = alloca i64
  %t5496 = alloca i64
  %t5498 = alloca i64
  %t5500 = alloca i64
  %t5503 = alloca i64
  %t5506 = alloca i64
  %t5508 = alloca i64
  %t5510 = alloca i64
  %t5513 = alloca i64
  %t5521 = alloca i64
  %t5524 = alloca i64
  %t5527 = alloca i64
  %t5528 = alloca i64
  %t5532 = alloca i64
  %t5539 = alloca i64
  %t5540 = alloca i64
  %t5545 = alloca i64
  %t5552 = alloca i64
  %t5548 = alloca i64
  %t5555 = alloca i64
  %t5516 = alloca i64
  %t5558 = alloca i64
  %t5560 = alloca i64
  %t5565 = alloca i64
  %t5567 = alloca i64
  %t5572 = alloca i64
  %t5576 = alloca i64
  %t5579 = alloca i64
  %t5582 = alloca i64
  %t5585 = alloca i64
  %t5587 = alloca i64
  %t5589 = alloca i64
  %t5592 = alloca i64
  %t5595 = alloca i64
  %t5598 = alloca i64
  %t5600 = alloca i64
  %t5602 = alloca i64
  %t5603 = alloca i64
  %t5608 = alloca i64
  %t5616 = alloca i64
  %t5619 = alloca i64
  %t5622 = alloca i64
  %t5623 = alloca i64
  %t5628 = alloca i64
  %t5635 = alloca i64
  %t5631 = alloca i64
  %t5640 = alloca i64
  %t5642 = alloca i64
  %t5647 = alloca i64
  %t5654 = alloca i64
  %t5650 = alloca i64
  %t5611 = alloca i64
  %t5658 = alloca i64
  %t5662 = alloca i64
  %t5664 = alloca i64
  store i64 %a145, ptr %t5412
  store i64 %a146, ptr %t5413
  %r5414 = load i64, ptr %t5412
  store i64 %r5414, ptr %t5415
  %r5416 = load i64, ptr %t5415
  %r5417 = call i64 @rt_vec_obj(i64 %r5416)
  store i64 %r5417, ptr %t5418
  %r5419 = load i64, ptr %t5418
  store i64 %r5419, ptr %t5420
  %r5421 = load i64, ptr %t5413
  store i64 %r5421, ptr %t5422
  %r5423 = load i64, ptr %t5422
  %r5424 = call i64 @rt_vec_obj(i64 %r5423)
  store i64 %r5424, ptr %t5425
  %r5426 = load i64, ptr %t5425
  store i64 %r5426, ptr %t5427
  %r5428 = load i64, ptr %t5420
  store i64 %r5428, ptr %t5429
  %r5430 = load i64, ptr %t5429
  %r5431 = call i64 @rt_peek(i64 %r5430)
  store i64 %r5431, ptr %t5432
  %r5433 = load i64, ptr %t5432
  store i64 %r5433, ptr %t5434
  %r5435 = load i64, ptr %t5434
  store i64 %r5435, ptr %t5436
  %r5437 = load i64, ptr %t5427
  store i64 %r5437, ptr %t5438
  %r5439 = load i64, ptr %t5438
  %r5440 = call i64 @rt_peek(i64 %r5439)
  store i64 %r5440, ptr %t5441
  %r5442 = load i64, ptr %t5436
  %r5443 = load i64, ptr %t5441
  %r5444 = icmp ne i64 %r5442, %r5443
  %r5445 = zext i1 %r5444 to i64
  store i64 %r5445, ptr %t5446
  %r5447 = load i64, ptr %t5446
  %r5448 = icmp ne i64 %r5447, 0
  store i64 zeroinitializer, ptr %t5449
  br i1 %r5448, label %L5450, label %L5452
L5450:
  store i64 0, ptr %t5453
  %r5454 = load i64, ptr %t5453
  ret i64 %r5454
L5455:
  store i64 0, ptr %t5449
  br label %L5452
L5452:
  %r5456 = load i64, ptr %t5434
  store i64 %r5456, ptr %t5457
  store i64 0, ptr %t5458
  %r5459 = load i64, ptr %t5457
  %r5460 = load i64, ptr %t5458
  %r5461 = icmp eq i64 %r5459, %r5460
  %r5462 = zext i1 %r5461 to i64
  store i64 %r5462, ptr %t5463
  %r5464 = load i64, ptr %t5463
  %r5465 = icmp ne i64 %r5464, 0
  store i64 zeroinitializer, ptr %t5466
  br i1 %r5465, label %L5467, label %L5469
L5467:
  store i64 1, ptr %t5470
  %r5471 = load i64, ptr %t5470
  ret i64 %r5471
L5472:
  store i64 0, ptr %t5466
  br label %L5469
L5469:
  %r5473 = load i64, ptr %t5420
  store i64 %r5473, ptr %t5474
  %r5475 = load i64, ptr %t5474
  store i64 3, ptr %t5476
  %r5477 = load i64, ptr %t5476
  %r5478 = call i64 @rt_at(i64 %r5475,i64 %r5477)
  store i64 %r5478, ptr %t5479
  %r5480 = load i64, ptr %t5479
  %r5481 = call i64 @rt_peek(i64 %r5480)
  store i64 %r5481, ptr %t5482
  %r5483 = load i64, ptr %t5482
  store i64 %r5483, ptr %t5484
  %r5485 = load i64, ptr %t5420
  store i64 %r5485, ptr %t5486
  %r5487 = load i64, ptr %t5486
  store i64 2, ptr %t5488
  %r5489 = load i64, ptr %t5488
  %r5490 = call i64 @rt_at(i64 %r5487,i64 %r5489)
  store i64 %r5490, ptr %t5491
  %r5492 = load i64, ptr %t5491
  %r5493 = call i64 @rt_peek(i64 %r5492)
  store i64 %r5493, ptr %t5494
  %r5495 = load i64, ptr %t5494
  store i64 %r5495, ptr %t5496
  %r5497 = load i64, ptr %t5427
  store i64 %r5497, ptr %t5498
  %r5499 = load i64, ptr %t5498
  store i64 2, ptr %t5500
  %r5501 = load i64, ptr %t5500
  %r5502 = call i64 @rt_at(i64 %r5499,i64 %r5501)
  store i64 %r5502, ptr %t5503
  %r5504 = load i64, ptr %t5503
  %r5505 = call i64 @rt_peek(i64 %r5504)
  store i64 %r5505, ptr %t5506
  %r5507 = load i64, ptr %t5506
  store i64 %r5507, ptr %t5508
  %r5509 = load i64, ptr %t5484
  store i64 %r5509, ptr %t5510
  %r5511 = load i64, ptr %t5510
  %r5512 = call i64 @rt_plain(i64 %r5511)
  store i64 %r5512, ptr %t5513
  %r5514 = load i64, ptr %t5513
  %r5515 = icmp ne i64 %r5514, 0
  store i64 zeroinitializer, ptr %t5516
  br i1 %r5515, label %L5517, label %L5519
L5517:
  %r5520 = load i64, ptr %t5496
  store i64 %r5520, ptr %t5521
  %r5522 = load i64, ptr %t5521
  %r5523 = load i64, ptr %t5508
  store i64 %r5523, ptr %t5524
  %r5525 = load i64, ptr %t5524
  %r5526 = load i64, ptr %t5434
  store i64 %r5526, ptr %t5527
  store i64 8, ptr %t5528
  %r5529 = load i64, ptr %t5527
  %r5530 = load i64, ptr %t5528
  %r5531 = call i64 @rt_wmul(i64 %r5529, i64 %r5530, i64 7)
  store i64 %r5531, ptr %t5532
  %r5533 = load i64, ptr %t5532
  %r5534 = load i64, ptr %t5521
  %r5535 = load i64, ptr %t5524
  %r5536 = load i64, ptr %t5532
  %r5537 = call i32 @memcmp(i64 %r5534, i64 %r5535, i64 %r5536)
  %r5538 = sext i32 %r5537 to i64
  store i64 %r5538, ptr %t5539
  store i64 0, ptr %t5540
  %r5541 = load i64, ptr %t5539
  %r5542 = load i64, ptr %t5540
  %r5543 = icmp eq i64 %r5541, %r5542
  %r5544 = zext i1 %r5543 to i64
  store i64 %r5544, ptr %t5545
  %r5546 = load i64, ptr %t5545
  %r5547 = icmp ne i64 %r5546, 0
  store i64 zeroinitializer, ptr %t5548
  br i1 %r5547, label %L5549, label %L5551
L5549:
  store i64 1, ptr %t5552
  %r5553 = load i64, ptr %t5552
  ret i64 %r5553
L5554:
  store i64 0, ptr %t5548
  br label %L5551
L5551:
  store i64 0, ptr %t5555
  %r5556 = load i64, ptr %t5555
  ret i64 %r5556
L5557:
  store i64 0, ptr %t5516
  br label %L5519
L5519:
  store i64 0, ptr %t5558
  %r5559 = load i64, ptr %t5558
  store i64 %r5559, ptr %t5560
  br label %L5561
L5561:
  %r5564 = load i64, ptr %t5560
  store i64 %r5564, ptr %t5565
  %r5566 = load i64, ptr %t5434
  store i64 %r5566, ptr %t5567
  %r5568 = load i64, ptr %t5565
  %r5569 = load i64, ptr %t5567
  %r5570 = icmp slt i64 %r5568, %r5569
  %r5571 = zext i1 %r5570 to i64
  store i64 %r5571, ptr %t5572
  %r5573 = load i64, ptr %t5572
  %r5574 = icmp ne i64 %r5573, 0
  br i1 %r5574, label %L5562, label %L5563
L5562:
  %r5575 = load i64, ptr %t5496
  store i64 %r5575, ptr %t5576
  %r5577 = load i64, ptr %t5576
  %r5578 = load i64, ptr %t5560
  store i64 %r5578, ptr %t5579
  %r5580 = load i64, ptr %t5579
  %r5581 = call i64 @rt_at(i64 %r5577,i64 %r5580)
  store i64 %r5581, ptr %t5582
  %r5583 = load i64, ptr %t5582
  %r5584 = call i64 @rt_peek(i64 %r5583)
  store i64 %r5584, ptr %t5585
  %r5586 = load i64, ptr %t5585
  store i64 %r5586, ptr %t5587
  %r5588 = load i64, ptr %t5508
  store i64 %r5588, ptr %t5589
  %r5590 = load i64, ptr %t5589
  %r5591 = load i64, ptr %t5560
  store i64 %r5591, ptr %t5592
  %r5593 = load i64, ptr %t5592
  %r5594 = call i64 @rt_at(i64 %r5590,i64 %r5593)
  store i64 %r5594, ptr %t5595
  %r5596 = load i64, ptr %t5595
  %r5597 = call i64 @rt_peek(i64 %r5596)
  store i64 %r5597, ptr %t5598
  %r5599 = load i64, ptr %t5598
  store i64 %r5599, ptr %t5600
  %r5601 = load i64, ptr %t5484
  store i64 %r5601, ptr %t5602
  store i64 1000000, ptr %t5603
  %r5604 = load i64, ptr %t5602
  %r5605 = load i64, ptr %t5603
  %r5606 = icmp sge i64 %r5604, %r5605
  %r5607 = zext i1 %r5606 to i64
  store i64 %r5607, ptr %t5608
  %r5609 = load i64, ptr %t5608
  %r5610 = icmp ne i64 %r5609, 0
  store i64 zeroinitializer, ptr %t5611
  br i1 %r5610, label %L5612, label %L5613
L5612:
  %r5615 = load i64, ptr %t5587
  store i64 %r5615, ptr %t5616
  %r5617 = load i64, ptr %t5616
  %r5618 = load i64, ptr %t5600
  store i64 %r5618, ptr %t5619
  %r5620 = load i64, ptr %t5619
  %r5621 = call i64 @rt_vec_equal(i64 %r5617,i64 %r5620)
  store i64 %r5621, ptr %t5622
  store i64 0, ptr %t5623
  %r5624 = load i64, ptr %t5622
  %r5625 = load i64, ptr %t5623
  %r5626 = icmp eq i64 %r5624, %r5625
  %r5627 = zext i1 %r5626 to i64
  store i64 %r5627, ptr %t5628
  %r5629 = load i64, ptr %t5628
  %r5630 = icmp ne i64 %r5629, 0
  store i64 zeroinitializer, ptr %t5631
  br i1 %r5630, label %L5632, label %L5634
L5632:
  store i64 0, ptr %t5635
  %r5636 = load i64, ptr %t5635
  ret i64 %r5636
L5637:
  store i64 0, ptr %t5631
  br label %L5634
L5634:
  %r5638 = load i64, ptr %t5631
  store i64 %r5638, ptr %t5611
  br label %L5614
L5613:
  %r5639 = load i64, ptr %t5587
  store i64 %r5639, ptr %t5640
  %r5641 = load i64, ptr %t5600
  store i64 %r5641, ptr %t5642
  %r5643 = load i64, ptr %t5640
  %r5644 = load i64, ptr %t5642
  %r5645 = icmp ne i64 %r5643, %r5644
  %r5646 = zext i1 %r5645 to i64
  store i64 %r5646, ptr %t5647
  %r5648 = load i64, ptr %t5647
  %r5649 = icmp ne i64 %r5648, 0
  store i64 zeroinitializer, ptr %t5650
  br i1 %r5649, label %L5651, label %L5653
L5651:
  store i64 0, ptr %t5654
  %r5655 = load i64, ptr %t5654
  ret i64 %r5655
L5656:
  store i64 0, ptr %t5650
  br label %L5653
L5653:
  %r5657 = load i64, ptr %t5650
  store i64 %r5657, ptr %t5611
  br label %L5614
L5614:
  store i64 1, ptr %t5658
  %r5659 = load i64, ptr %t5560
  %r5660 = load i64, ptr %t5658
  %r5661 = call i64 @rt_wadd(i64 %r5659, i64 %r5660, i64 7)
  store i64 %r5661, ptr %t5662
  %r5663 = load i64, ptr %t5662
  store i64 %r5663, ptr %t5560
  br label %L5561
L5563:
  store i64 1, ptr %t5664
  %r5665 = load i64, ptr %t5664
  ret i64 %r5665
}
define i64 @rt_vec_pop(i64 %a147) {
entry:
  %t5666 = alloca i64
  %t5668 = alloca i64
  %t5671 = alloca i64
  %t5673 = alloca i64
  %t5675 = alloca i64
  %t5678 = alloca i64
  %t5680 = alloca i64
  %t5682 = alloca i64
  %t5683 = alloca i64
  %t5688 = alloca i64
  %t5696 = alloca i64
  %t5698 = alloca i64
  %t5700 = alloca i64
  %t5691 = alloca i64
  %t5702 = alloca i64
  %t5705 = alloca i64
  %t5706 = alloca i64
  %t5710 = alloca i64
  %t5713 = alloca i64
  %t5715 = alloca i64
  %t5717 = alloca i64
  %t5720 = alloca i64
  %t5723 = alloca i64
  %t5726 = alloca i64
  %t5727 = alloca i64
  %t5731 = alloca i64
  %t5734 = alloca i64
  %t5737 = alloca i64
  store i64 %a147, ptr %t5666
  %r5667 = load i64, ptr %t5666
  store i64 %r5667, ptr %t5668
  %r5669 = load i64, ptr %t5668
  %r5670 = call i64 @rt_vec_obj(i64 %r5669)
  store i64 %r5670, ptr %t5671
  %r5672 = load i64, ptr %t5671
  store i64 %r5672, ptr %t5673
  %r5674 = load i64, ptr %t5673
  store i64 %r5674, ptr %t5675
  %r5676 = load i64, ptr %t5675
  %r5677 = call i64 @rt_peek(i64 %r5676)
  store i64 %r5677, ptr %t5678
  %r5679 = load i64, ptr %t5678
  store i64 %r5679, ptr %t5680
  %r5681 = load i64, ptr %t5680
  store i64 %r5681, ptr %t5682
  store i64 0, ptr %t5683
  %r5684 = load i64, ptr %t5682
  %r5685 = load i64, ptr %t5683
  %r5686 = icmp sle i64 %r5684, %r5685
  %r5687 = zext i1 %r5686 to i64
  store i64 %r5687, ptr %t5688
  %r5689 = load i64, ptr %t5688
  %r5690 = icmp ne i64 %r5689, 0
  store i64 zeroinitializer, ptr %t5691
  br i1 %r5690, label %L5692, label %L5694
L5692:
  %r5695 = call i64 @rt_m_prefix()
  store i64 %r5695, ptr %t5696
  %r5697 = call i64 @rt_m_pop()
  store i64 %r5697, ptr %t5698
  %r5699 = call i64 @rt_die()
  store i64 %r5699, ptr %t5700
  store i64 0, ptr %t5691
  br label %L5694
L5694:
  %r5701 = load i64, ptr %t5673
  store i64 %r5701, ptr %t5702
  %r5703 = load i64, ptr %t5702
  %r5704 = load i64, ptr %t5680
  store i64 %r5704, ptr %t5705
  store i64 1, ptr %t5706
  %r5707 = load i64, ptr %t5705
  %r5708 = load i64, ptr %t5706
  %r5709 = call i64 @rt_wsub(i64 %r5707, i64 %r5708, i64 7)
  store i64 %r5709, ptr %t5710
  %r5711 = load i64, ptr %t5710
  %r5712 = call i64 @rt_poke(i64 %r5703,i64 %r5711)
  store i64 %r5712, ptr %t5713
  %r5714 = load i64, ptr %t5673
  store i64 %r5714, ptr %t5715
  %r5716 = load i64, ptr %t5715
  store i64 2, ptr %t5717
  %r5718 = load i64, ptr %t5717
  %r5719 = call i64 @rt_at(i64 %r5716,i64 %r5718)
  store i64 %r5719, ptr %t5720
  %r5721 = load i64, ptr %t5720
  %r5722 = call i64 @rt_peek(i64 %r5721)
  store i64 %r5722, ptr %t5723
  %r5724 = load i64, ptr %t5723
  %r5725 = load i64, ptr %t5680
  store i64 %r5725, ptr %t5726
  store i64 1, ptr %t5727
  %r5728 = load i64, ptr %t5726
  %r5729 = load i64, ptr %t5727
  %r5730 = call i64 @rt_wsub(i64 %r5728, i64 %r5729, i64 7)
  store i64 %r5730, ptr %t5731
  %r5732 = load i64, ptr %t5731
  %r5733 = call i64 @rt_at(i64 %r5724,i64 %r5732)
  store i64 %r5733, ptr %t5734
  %r5735 = load i64, ptr %t5734
  %r5736 = call i64 @rt_peek(i64 %r5735)
  store i64 %r5736, ptr %t5737
  %r5738 = load i64, ptr %t5737
  ret i64 %r5738
}
define i64 @rt_vec_slice(i64 %a148,i64 %a149,i64 %a150) {
entry:
  %t5739 = alloca i64
  %t5740 = alloca i64
  %t5741 = alloca i64
  %t5743 = alloca i64
  %t5746 = alloca i64
  %t5749 = alloca i64
  %t5751 = alloca i64
  %t5753 = alloca i64
  %t5754 = alloca i64
  %t5759 = alloca i64
  %t5761 = alloca i64
  %t5767 = alloca i64
  %t5769 = alloca i64
  %t5774 = alloca i64
  %t5777 = alloca i64
  %t5783 = alloca i64
  %t5785 = alloca i64
  %t5790 = alloca i64
  %t5799 = alloca i64
  %t5801 = alloca i64
  %t5803 = alloca i64
  %t5794 = alloca i64
  %t5805 = alloca i64
  %t5808 = alloca i64
  %t5810 = alloca i64
  %t5813 = alloca i64
  %t5816 = alloca i64
  %t5818 = alloca i64
  %t5820 = alloca i64
  %t5822 = alloca i64
  %t5824 = alloca i64
  %t5827 = alloca i64
  %t5829 = alloca i64
  %t5832 = alloca i64
  %t5835 = alloca i64
  %t5838 = alloca i64
  %t5840 = alloca i64
  %t5842 = alloca i64
  %t5847 = alloca i64
  %t5855 = alloca i64
  %t5857 = alloca i64
  %t5861 = alloca i64
  %t5863 = alloca i64
  %t5864 = alloca i64
  %t5868 = alloca i64
  %t5873 = alloca i64
  %t5881 = alloca i64
  %t5876 = alloca i64
  %t5883 = alloca i64
  %t5885 = alloca i64
  %t5889 = alloca i64
  %t5890 = alloca i64
  %t5894 = alloca i64
  %t5898 = alloca i64
  %t5900 = alloca i64
  %t5902 = alloca i64
  %t5903 = alloca i64
  %t5908 = alloca i64
  %t5916 = alloca i64
  %t5911 = alloca i64
  %t5918 = alloca i64
  %t5921 = alloca i64
  %t5923 = alloca i64
  %t5926 = alloca i64
  %t5929 = alloca i64
  %t5932 = alloca i64
  %t5934 = alloca i64
  %t5937 = alloca i64
  %t5939 = alloca i64
  %t5942 = alloca i64
  %t5945 = alloca i64
  %t5947 = alloca i64
  %t5951 = alloca i64
  %t5954 = alloca i64
  %t5956 = alloca i64
  %t5958 = alloca i64
  %t5960 = alloca i64
  %t5963 = alloca i64
  %t5971 = alloca i64
  %t5974 = alloca i64
  %t5977 = alloca i64
  %t5979 = alloca i64
  %t5982 = alloca i64
  %t5985 = alloca i64
  %t5988 = alloca i64
  %t5991 = alloca i64
  %t5994 = alloca i64
  %t5996 = alloca i64
  %t6000 = alloca i64
  %t6001 = alloca i64
  %t6005 = alloca i64
  %t6011 = alloca i64
  %t6013 = alloca i64
  %t6016 = alloca i64
  %t6019 = alloca i64
  %t6021 = alloca i64
  %t6025 = alloca i64
  %t6028 = alloca i64
  %t6030 = alloca i64
  %t5966 = alloca i64
  %t6036 = alloca i64
  %t6038 = alloca i64
  %t6043 = alloca i64
  %t6047 = alloca i64
  %t6050 = alloca i64
  %t6053 = alloca i64
  %t6055 = alloca i64
  %t6058 = alloca i64
  %t6061 = alloca i64
  %t6064 = alloca i64
  %t6067 = alloca i64
  %t6070 = alloca i64
  %t6073 = alloca i64
  %t6075 = alloca i64
  %t6077 = alloca i64
  %t6080 = alloca i64
  %t6082 = alloca i64
  %t6086 = alloca i64
  %t6089 = alloca i64
  %t6092 = alloca i64
  %t6095 = alloca i64
  %t6097 = alloca i64
  %t6100 = alloca i64
  %t6103 = alloca i64
  %t6105 = alloca i64
  %t6109 = alloca i64
  %t6110 = alloca i64
  %t6114 = alloca i64
  %t6117 = alloca i64
  %t6118 = alloca i64
  %t6122 = alloca i64
  %t5850 = alloca i64
  %t6125 = alloca i64
  store i64 %a148, ptr %t5739
  store i64 %a149, ptr %t5740
  store i64 %a150, ptr %t5741
  %r5742 = load i64, ptr %t5739
  store i64 %r5742, ptr %t5743
  %r5744 = load i64, ptr %t5743
  %r5745 = call i64 @rt_vec_obj(i64 %r5744)
  store i64 %r5745, ptr %t5746
  %r5747 = load i64, ptr %t5746
  %r5748 = call i64 @rt_peek(i64 %r5747)
  store i64 %r5748, ptr %t5749
  %r5750 = load i64, ptr %t5749
  store i64 %r5750, ptr %t5751
  %r5752 = load i64, ptr %t5740
  store i64 %r5752, ptr %t5753
  store i64 0, ptr %t5754
  %r5755 = load i64, ptr %t5753
  %r5756 = load i64, ptr %t5754
  %r5757 = icmp slt i64 %r5755, %r5756
  %r5758 = zext i1 %r5757 to i64
  store i64 %r5758, ptr %t5759
  %r5760 = load i64, ptr %t5759
  store i64 %r5760, ptr %t5761
  %r5762 = load i64, ptr %t5761
  %r5763 = icmp ne i64 %r5762, 0
  br i1 %r5763, label %L5765, label %L5764
L5764:
  %r5766 = load i64, ptr %t5741
  store i64 %r5766, ptr %t5767
  %r5768 = load i64, ptr %t5740
  store i64 %r5768, ptr %t5769
  %r5770 = load i64, ptr %t5767
  %r5771 = load i64, ptr %t5769
  %r5772 = icmp slt i64 %r5770, %r5771
  %r5773 = zext i1 %r5772 to i64
  store i64 %r5773, ptr %t5774
  %r5775 = load i64, ptr %t5774
  store i64 %r5775, ptr %t5761
  br label %L5765
L5765:
  %r5776 = load i64, ptr %t5761
  store i64 %r5776, ptr %t5777
  %r5778 = load i64, ptr %t5777
  %r5779 = icmp ne i64 %r5778, 0
  br i1 %r5779, label %L5781, label %L5780
L5780:
  %r5782 = load i64, ptr %t5741
  store i64 %r5782, ptr %t5783
  %r5784 = load i64, ptr %t5751
  store i64 %r5784, ptr %t5785
  %r5786 = load i64, ptr %t5783
  %r5787 = load i64, ptr %t5785
  %r5788 = icmp sgt i64 %r5786, %r5787
  %r5789 = zext i1 %r5788 to i64
  store i64 %r5789, ptr %t5790
  %r5791 = load i64, ptr %t5790
  store i64 %r5791, ptr %t5777
  br label %L5781
L5781:
  %r5792 = load i64, ptr %t5777
  %r5793 = icmp ne i64 %r5792, 0
  store i64 zeroinitializer, ptr %t5794
  br i1 %r5793, label %L5795, label %L5797
L5795:
  %r5798 = call i64 @rt_m_prefix()
  store i64 %r5798, ptr %t5799
  %r5800 = call i64 @rt_m_slice()
  store i64 %r5800, ptr %t5801
  %r5802 = call i64 @rt_die()
  store i64 %r5802, ptr %t5803
  store i64 0, ptr %t5794
  br label %L5797
L5797:
  %r5804 = load i64, ptr %t5739
  store i64 %r5804, ptr %t5805
  %r5806 = load i64, ptr %t5805
  %r5807 = call i64 @rt_v_slot(i64 %r5806)
  store i64 %r5807, ptr %t5808
  %r5809 = load i64, ptr %t5808
  store i64 3, ptr %t5810
  %r5811 = load i64, ptr %t5810
  %r5812 = call i64 @rt_at(i64 %r5809,i64 %r5811)
  store i64 %r5812, ptr %t5813
  %r5814 = load i64, ptr %t5813
  %r5815 = call i64 @rt_peek(i64 %r5814)
  store i64 %r5815, ptr %t5816
  %r5817 = load i64, ptr %t5816
  store i64 %r5817, ptr %t5818
  %r5819 = call i64 @rt_vec_new()
  store i64 %r5819, ptr %t5820
  %r5821 = load i64, ptr %t5820
  store i64 %r5821, ptr %t5822
  %r5823 = load i64, ptr %t5822
  store i64 %r5823, ptr %t5824
  %r5825 = load i64, ptr %t5824
  %r5826 = call i64 @rt_v_slot(i64 %r5825)
  store i64 %r5826, ptr %t5827
  %r5828 = load i64, ptr %t5827
  store i64 3, ptr %t5829
  %r5830 = load i64, ptr %t5829
  %r5831 = call i64 @rt_at(i64 %r5828,i64 %r5830)
  store i64 %r5831, ptr %t5832
  %r5833 = load i64, ptr %t5832
  %r5834 = load i64, ptr %t5818
  store i64 %r5834, ptr %t5835
  %r5836 = load i64, ptr %t5835
  %r5837 = call i64 @rt_poke(i64 %r5833,i64 %r5836)
  store i64 %r5837, ptr %t5838
  %r5839 = load i64, ptr %t5741
  store i64 %r5839, ptr %t5840
  %r5841 = load i64, ptr %t5740
  store i64 %r5841, ptr %t5842
  %r5843 = load i64, ptr %t5840
  %r5844 = load i64, ptr %t5842
  %r5845 = icmp sgt i64 %r5843, %r5844
  %r5846 = zext i1 %r5845 to i64
  store i64 %r5846, ptr %t5847
  %r5848 = load i64, ptr %t5847
  %r5849 = icmp ne i64 %r5848, 0
  store i64 zeroinitializer, ptr %t5850
  br i1 %r5849, label %L5851, label %L5853
L5851:
  %r5854 = load i64, ptr %t5741
  store i64 %r5854, ptr %t5855
  %r5856 = load i64, ptr %t5740
  store i64 %r5856, ptr %t5857
  %r5858 = load i64, ptr %t5855
  %r5859 = load i64, ptr %t5857
  %r5860 = call i64 @rt_wsub(i64 %r5858, i64 %r5859, i64 7)
  store i64 %r5860, ptr %t5861
  %r5862 = call i64 @rt_max_word()
  store i64 %r5862, ptr %t5863
  store i64 8, ptr %t5864
  %r5865 = load i64, ptr %t5863
  %r5866 = load i64, ptr %t5864
  %r5867 = call i64 @rt_wquotient(i64 %r5865, i64 %r5866, i64 7)
  store i64 %r5867, ptr %t5868
  %r5869 = load i64, ptr %t5861
  %r5870 = load i64, ptr %t5868
  %r5871 = icmp sgt i64 %r5869, %r5870
  %r5872 = zext i1 %r5871 to i64
  store i64 %r5872, ptr %t5873
  %r5874 = load i64, ptr %t5873
  %r5875 = icmp ne i64 %r5874, 0
  store i64 zeroinitializer, ptr %t5876
  br i1 %r5875, label %L5877, label %L5879
L5877:
  %r5880 = call i64 @rt_sv_fail()
  store i64 %r5880, ptr %t5881
  store i64 0, ptr %t5876
  br label %L5879
L5879:
  %r5882 = load i64, ptr %t5741
  store i64 %r5882, ptr %t5883
  %r5884 = load i64, ptr %t5740
  store i64 %r5884, ptr %t5885
  %r5886 = load i64, ptr %t5883
  %r5887 = load i64, ptr %t5885
  %r5888 = call i64 @rt_wsub(i64 %r5886, i64 %r5887, i64 7)
  store i64 %r5888, ptr %t5889
  store i64 8, ptr %t5890
  %r5891 = load i64, ptr %t5889
  %r5892 = load i64, ptr %t5890
  %r5893 = call i64 @rt_wmul(i64 %r5891, i64 %r5892, i64 7)
  store i64 %r5893, ptr %t5894
  %r5895 = load i64, ptr %t5894
  %r5896 = load i64, ptr %t5894
  %r5897 = call i64 @malloc(i64 %r5896)
  store i64 %r5897, ptr %t5898
  %r5899 = load i64, ptr %t5898
  store i64 %r5899, ptr %t5900
  %r5901 = load i64, ptr %t5900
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
  %r5915 = call i64 @rt_sv_fail()
  store i64 %r5915, ptr %t5916
  store i64 0, ptr %t5911
  br label %L5914
L5914:
  %r5917 = load i64, ptr %t5822
  store i64 %r5917, ptr %t5918
  %r5919 = load i64, ptr %t5918
  %r5920 = call i64 @rt_v_slot(i64 %r5919)
  store i64 %r5920, ptr %t5921
  %r5922 = load i64, ptr %t5921
  store i64 2, ptr %t5923
  %r5924 = load i64, ptr %t5923
  %r5925 = call i64 @rt_at(i64 %r5922,i64 %r5924)
  store i64 %r5925, ptr %t5926
  %r5927 = load i64, ptr %t5926
  %r5928 = load i64, ptr %t5900
  store i64 %r5928, ptr %t5929
  %r5930 = load i64, ptr %t5929
  %r5931 = call i64 @rt_poke(i64 %r5927,i64 %r5930)
  store i64 %r5931, ptr %t5932
  %r5933 = load i64, ptr %t5822
  store i64 %r5933, ptr %t5934
  %r5935 = load i64, ptr %t5934
  %r5936 = call i64 @rt_v_slot(i64 %r5935)
  store i64 %r5936, ptr %t5937
  %r5938 = load i64, ptr %t5937
  store i64 1, ptr %t5939
  %r5940 = load i64, ptr %t5939
  %r5941 = call i64 @rt_at(i64 %r5938,i64 %r5940)
  store i64 %r5941, ptr %t5942
  %r5943 = load i64, ptr %t5942
  %r5944 = load i64, ptr %t5741
  store i64 %r5944, ptr %t5945
  %r5946 = load i64, ptr %t5740
  store i64 %r5946, ptr %t5947
  %r5948 = load i64, ptr %t5945
  %r5949 = load i64, ptr %t5947
  %r5950 = call i64 @rt_wsub(i64 %r5948, i64 %r5949, i64 7)
  store i64 %r5950, ptr %t5951
  %r5952 = load i64, ptr %t5951
  %r5953 = call i64 @rt_poke(i64 %r5943,i64 %r5952)
  store i64 %r5953, ptr %t5954
  %r5955 = load i64, ptr %t5740
  store i64 %r5955, ptr %t5956
  %r5957 = load i64, ptr %t5956
  store i64 %r5957, ptr %t5958
  %r5959 = load i64, ptr %t5818
  store i64 %r5959, ptr %t5960
  %r5961 = load i64, ptr %t5960
  %r5962 = call i64 @rt_plain(i64 %r5961)
  store i64 %r5962, ptr %t5963
  %r5964 = load i64, ptr %t5963
  %r5965 = icmp ne i64 %r5964, 0
  store i64 zeroinitializer, ptr %t5966
  br i1 %r5965, label %L5967, label %L5969
L5967:
  %r5970 = load i64, ptr %t5900
  store i64 %r5970, ptr %t5971
  %r5972 = load i64, ptr %t5971
  %r5973 = load i64, ptr %t5739
  store i64 %r5973, ptr %t5974
  %r5975 = load i64, ptr %t5974
  %r5976 = call i64 @rt_v_slot(i64 %r5975)
  store i64 %r5976, ptr %t5977
  %r5978 = load i64, ptr %t5977
  store i64 2, ptr %t5979
  %r5980 = load i64, ptr %t5979
  %r5981 = call i64 @rt_at(i64 %r5978,i64 %r5980)
  store i64 %r5981, ptr %t5982
  %r5983 = load i64, ptr %t5982
  %r5984 = call i64 @rt_peek(i64 %r5983)
  store i64 %r5984, ptr %t5985
  %r5986 = load i64, ptr %t5985
  %r5987 = load i64, ptr %t5740
  store i64 %r5987, ptr %t5988
  %r5989 = load i64, ptr %t5988
  %r5990 = call i64 @rt_at(i64 %r5986,i64 %r5989)
  store i64 %r5990, ptr %t5991
  %r5992 = load i64, ptr %t5991
  %r5993 = load i64, ptr %t5741
  store i64 %r5993, ptr %t5994
  %r5995 = load i64, ptr %t5740
  store i64 %r5995, ptr %t5996
  %r5997 = load i64, ptr %t5994
  %r5998 = load i64, ptr %t5996
  %r5999 = call i64 @rt_wsub(i64 %r5997, i64 %r5998, i64 7)
  store i64 %r5999, ptr %t6000
  store i64 8, ptr %t6001
  %r6002 = load i64, ptr %t6000
  %r6003 = load i64, ptr %t6001
  %r6004 = call i64 @rt_wmul(i64 %r6002, i64 %r6003, i64 7)
  store i64 %r6004, ptr %t6005
  %r6006 = load i64, ptr %t6005
  %r6007 = load i64, ptr %t5971
  %r6008 = load i64, ptr %t5991
  %r6009 = load i64, ptr %t6005
  %r6010 = call i64 @memcpy(i64 %r6007, i64 %r6008, i64 %r6009)
  store i64 %r6010, ptr %t6011
  %r6012 = load i64, ptr %t5822
  store i64 %r6012, ptr %t6013
  %r6014 = load i64, ptr %t6013
  %r6015 = call i64 @rt_v_slot(i64 %r6014)
  store i64 %r6015, ptr %t6016
  %r6017 = load i64, ptr %t6016
  %r6018 = load i64, ptr %t5741
  store i64 %r6018, ptr %t6019
  %r6020 = load i64, ptr %t5740
  store i64 %r6020, ptr %t6021
  %r6022 = load i64, ptr %t6019
  %r6023 = load i64, ptr %t6021
  %r6024 = call i64 @rt_wsub(i64 %r6022, i64 %r6023, i64 7)
  store i64 %r6024, ptr %t6025
  %r6026 = load i64, ptr %t6025
  %r6027 = call i64 @rt_poke(i64 %r6017,i64 %r6026)
  store i64 %r6027, ptr %t6028
  %r6029 = load i64, ptr %t5741
  store i64 %r6029, ptr %t6030
  %r6031 = load i64, ptr %t6030
  store i64 %r6031, ptr %t5958
  store i64 0, ptr %t5966
  br label %L5969
L5969:
  br label %L6032
L6032:
  %r6035 = load i64, ptr %t5958
  store i64 %r6035, ptr %t6036
  %r6037 = load i64, ptr %t5741
  store i64 %r6037, ptr %t6038
  %r6039 = load i64, ptr %t6036
  %r6040 = load i64, ptr %t6038
  %r6041 = icmp slt i64 %r6039, %r6040
  %r6042 = zext i1 %r6041 to i64
  store i64 %r6042, ptr %t6043
  %r6044 = load i64, ptr %t6043
  %r6045 = icmp ne i64 %r6044, 0
  br i1 %r6045, label %L6033, label %L6034
L6033:
  %r6046 = load i64, ptr %t5818
  store i64 %r6046, ptr %t6047
  %r6048 = load i64, ptr %t6047
  %r6049 = load i64, ptr %t5739
  store i64 %r6049, ptr %t6050
  %r6051 = load i64, ptr %t6050
  %r6052 = call i64 @rt_v_slot(i64 %r6051)
  store i64 %r6052, ptr %t6053
  %r6054 = load i64, ptr %t6053
  store i64 2, ptr %t6055
  %r6056 = load i64, ptr %t6055
  %r6057 = call i64 @rt_at(i64 %r6054,i64 %r6056)
  store i64 %r6057, ptr %t6058
  %r6059 = load i64, ptr %t6058
  %r6060 = call i64 @rt_peek(i64 %r6059)
  store i64 %r6060, ptr %t6061
  %r6062 = load i64, ptr %t6061
  %r6063 = load i64, ptr %t5958
  store i64 %r6063, ptr %t6064
  %r6065 = load i64, ptr %t6064
  %r6066 = call i64 @rt_at(i64 %r6062,i64 %r6065)
  store i64 %r6066, ptr %t6067
  %r6068 = load i64, ptr %t6067
  %r6069 = call i64 @rt_peek(i64 %r6068)
  store i64 %r6069, ptr %t6070
  %r6071 = load i64, ptr %t6070
  %r6072 = call i64 @rt_vec_copy_elem(i64 %r6048,i64 %r6071)
  store i64 %r6072, ptr %t6073
  %r6074 = load i64, ptr %t6073
  store i64 %r6074, ptr %t6075
  %r6076 = load i64, ptr %t5900
  store i64 %r6076, ptr %t6077
  %r6078 = load i64, ptr %t6077
  %r6079 = load i64, ptr %t5958
  store i64 %r6079, ptr %t6080
  %r6081 = load i64, ptr %t5740
  store i64 %r6081, ptr %t6082
  %r6083 = load i64, ptr %t6080
  %r6084 = load i64, ptr %t6082
  %r6085 = call i64 @rt_wsub(i64 %r6083, i64 %r6084, i64 7)
  store i64 %r6085, ptr %t6086
  %r6087 = load i64, ptr %t6086
  %r6088 = call i64 @rt_at(i64 %r6078,i64 %r6087)
  store i64 %r6088, ptr %t6089
  %r6090 = load i64, ptr %t6089
  %r6091 = load i64, ptr %t6075
  store i64 %r6091, ptr %t6092
  %r6093 = load i64, ptr %t6092
  %r6094 = call i64 @rt_poke(i64 %r6090,i64 %r6093)
  store i64 %r6094, ptr %t6095
  %r6096 = load i64, ptr %t5822
  store i64 %r6096, ptr %t6097
  %r6098 = load i64, ptr %t6097
  %r6099 = call i64 @rt_v_slot(i64 %r6098)
  store i64 %r6099, ptr %t6100
  %r6101 = load i64, ptr %t6100
  %r6102 = load i64, ptr %t5958
  store i64 %r6102, ptr %t6103
  %r6104 = load i64, ptr %t5740
  store i64 %r6104, ptr %t6105
  %r6106 = load i64, ptr %t6103
  %r6107 = load i64, ptr %t6105
  %r6108 = call i64 @rt_wsub(i64 %r6106, i64 %r6107, i64 7)
  store i64 %r6108, ptr %t6109
  store i64 1, ptr %t6110
  %r6111 = load i64, ptr %t6109
  %r6112 = load i64, ptr %t6110
  %r6113 = call i64 @rt_wadd(i64 %r6111, i64 %r6112, i64 7)
  store i64 %r6113, ptr %t6114
  %r6115 = load i64, ptr %t6114
  %r6116 = call i64 @rt_poke(i64 %r6101,i64 %r6115)
  store i64 %r6116, ptr %t6117
  store i64 1, ptr %t6118
  %r6119 = load i64, ptr %t5958
  %r6120 = load i64, ptr %t6118
  %r6121 = call i64 @rt_wadd(i64 %r6119, i64 %r6120, i64 7)
  store i64 %r6121, ptr %t6122
  %r6123 = load i64, ptr %t6122
  store i64 %r6123, ptr %t5958
  br label %L6032
L6034:
  store i64 0, ptr %t5850
  br label %L5853
L5853:
  %r6124 = load i64, ptr %t5822
  store i64 %r6124, ptr %t6125
  %r6126 = load i64, ptr %t6125
  ret i64 %r6126
}
define i64 @rt_vec_copy(i64 %a151) {
entry:
  %t6127 = alloca i64
  %t6129 = alloca i64
  %t6131 = alloca i64
  %t6134 = alloca i64
  %t6137 = alloca i64
  %t6140 = alloca i64
  %t6143 = alloca i64
  store i64 %a151, ptr %t6127
  %r6128 = load i64, ptr %t6127
  store i64 %r6128, ptr %t6129
  %r6130 = load i64, ptr %t6129
  store i64 0, ptr %t6131
  %r6132 = load i64, ptr %t6131
  %r6133 = load i64, ptr %t6127
  store i64 %r6133, ptr %t6134
  %r6135 = load i64, ptr %t6134
  %r6136 = call i64 @rt_vec_obj(i64 %r6135)
  store i64 %r6136, ptr %t6137
  %r6138 = load i64, ptr %t6137
  %r6139 = call i64 @rt_peek(i64 %r6138)
  store i64 %r6139, ptr %t6140
  %r6141 = load i64, ptr %t6140
  %r6142 = call i64 @rt_vec_slice(i64 %r6130,i64 %r6132,i64 %r6141)
  store i64 %r6142, ptr %t6143
  %r6144 = load i64, ptr %t6143
  ret i64 %r6144
}
define i64 @rt_box_mem(i64 %a152,i64 %a153) {
entry:
  %t6145 = alloca i64
  %t6146 = alloca i64
  %t6148 = alloca i64
  %t6152 = alloca i64
  %t6154 = alloca i64
  %t6156 = alloca i64
  %t6157 = alloca i64
  %t6162 = alloca i64
  %t6170 = alloca i64
  %t6165 = alloca i64
  %t6171 = alloca i64
  %t6173 = alloca i64
  %t6176 = alloca i64
  %t6177 = alloca i64
  %t6181 = alloca i64
  %t6184 = alloca i64
  %t6186 = alloca i64
  %t6189 = alloca i64
  %t6192 = alloca i64
  %t6198 = alloca i64
  %t6200 = alloca i64
  store i64 %a152, ptr %t6145
  store i64 %a153, ptr %t6146
  %r6147 = load i64, ptr %t6146
  store i64 %r6147, ptr %t6148
  %r6149 = load i64, ptr %t6148
  %r6150 = load i64, ptr %t6148
  %r6151 = call i64 @malloc(i64 %r6150)
  store i64 %r6151, ptr %t6152
  %r6153 = load i64, ptr %t6152
  store i64 %r6153, ptr %t6154
  %r6155 = load i64, ptr %t6154
  store i64 %r6155, ptr %t6156
  store i64 0, ptr %t6157
  %r6158 = load i64, ptr %t6156
  %r6159 = load i64, ptr %t6157
  %r6160 = icmp eq i64 %r6158, %r6159
  %r6161 = zext i1 %r6160 to i64
  store i64 %r6161, ptr %t6162
  %r6163 = load i64, ptr %t6162
  %r6164 = icmp ne i64 %r6163, 0
  store i64 zeroinitializer, ptr %t6165
  br i1 %r6164, label %L6166, label %L6168
L6166:
  %r6169 = call i64 @rt_sv_fail()
  store i64 %r6169, ptr %t6170
  store i64 0, ptr %t6165
  br label %L6168
L6168:
  store i64 10, ptr %t6171
  %r6172 = load i64, ptr %t6171
  store i64 10, ptr %t6173
  %r6174 = load i64, ptr %t6173
  %r6175 = call i64 @rt_st(i64 %r6174)
  store i64 %r6175, ptr %t6176
  store i64 1, ptr %t6177
  %r6178 = load i64, ptr %t6176
  %r6179 = load i64, ptr %t6177
  %r6180 = call i64 @rt_wadd(i64 %r6178, i64 %r6179, i64 7)
  store i64 %r6180, ptr %t6181
  %r6182 = load i64, ptr %t6181
  %r6183 = call i64 @rt_set_st(i64 %r6172,i64 %r6182)
  store i64 %r6183, ptr %t6184
  %r6185 = load i64, ptr %t6154
  store i64 %r6185, ptr %t6186
  %r6187 = load i64, ptr %t6186
  %r6188 = load i64, ptr %t6145
  store i64 %r6188, ptr %t6189
  %r6190 = load i64, ptr %t6189
  %r6191 = load i64, ptr %t6146
  store i64 %r6191, ptr %t6192
  %r6193 = load i64, ptr %t6192
  %r6194 = load i64, ptr %t6186
  %r6195 = load i64, ptr %t6189
  %r6196 = load i64, ptr %t6192
  %r6197 = call i64 @memcpy(i64 %r6194, i64 %r6195, i64 %r6196)
  store i64 %r6197, ptr %t6198
  %r6199 = load i64, ptr %t6154
  store i64 %r6199, ptr %t6200
  %r6201 = load i64, ptr %t6200
  ret i64 %r6201
}
define i64 @rt_box_free(i64 %a154) {
entry:
  %t6202 = alloca i64
  %t6204 = alloca i64
  %t6207 = alloca i64
  %t6209 = alloca i64
  %t6212 = alloca i64
  %t6213 = alloca i64
  %t6217 = alloca i64
  %t6220 = alloca i64
  %t6221 = alloca i64
  store i64 %a154, ptr %t6202
  %r6203 = load i64, ptr %t6202
  store i64 %r6203, ptr %t6204
  %r6205 = load i64, ptr %t6204
  %r6206 = load i64, ptr %t6204
  call void @free(i64 %r6206)
  store i64 10, ptr %t6207
  %r6208 = load i64, ptr %t6207
  store i64 10, ptr %t6209
  %r6210 = load i64, ptr %t6209
  %r6211 = call i64 @rt_st(i64 %r6210)
  store i64 %r6211, ptr %t6212
  store i64 1, ptr %t6213
  %r6214 = load i64, ptr %t6212
  %r6215 = load i64, ptr %t6213
  %r6216 = call i64 @rt_wsub(i64 %r6214, i64 %r6215, i64 7)
  store i64 %r6216, ptr %t6217
  %r6218 = load i64, ptr %t6217
  %r6219 = call i64 @rt_set_st(i64 %r6208,i64 %r6218)
  store i64 %r6219, ptr %t6220
  store i64 0, ptr %t6221
  %r6222 = load i64, ptr %t6221
  ret i64 %r6222
}
define i64 @rt_raw_alloc(i64 %a155) {
entry:
  %t6223 = alloca i64
  %t6225 = alloca i64
  %t6227 = alloca i64
  %t6229 = alloca i64
  %t6230 = alloca i64
  %t6235 = alloca i64
  %t6242 = alloca i64
  %t6238 = alloca i64
  %t6245 = alloca i64
  %t6246 = alloca i64
  %t6251 = alloca i64
  %t6259 = alloca i64
  %t6254 = alloca i64
  %t6260 = alloca i64
  %t6263 = alloca i64
  %t6268 = alloca i64
  %t6270 = alloca i64
  %t6272 = alloca i64
  %t6273 = alloca i64
  %t6278 = alloca i64
  %t6286 = alloca i64
  %t6281 = alloca i64
  %t6287 = alloca i64
  %t6289 = alloca i64
  %t6292 = alloca i64
  %t6293 = alloca i64
  %t6297 = alloca i64
  %t6300 = alloca i64
  %t6302 = alloca i64
  store i64 %a155, ptr %t6223
  %r6224 = load i64, ptr %t6223
  store i64 %r6224, ptr %t6225
  %r6226 = load i64, ptr %t6225
  store i64 %r6226, ptr %t6227
  %r6228 = load i64, ptr %t6227
  store i64 %r6228, ptr %t6229
  store i64 0, ptr %t6230
  %r6231 = load i64, ptr %t6229
  %r6232 = load i64, ptr %t6230
  %r6233 = icmp eq i64 %r6231, %r6232
  %r6234 = zext i1 %r6233 to i64
  store i64 %r6234, ptr %t6235
  %r6236 = load i64, ptr %t6235
  %r6237 = icmp ne i64 %r6236, 0
  store i64 zeroinitializer, ptr %t6238
  br i1 %r6237, label %L6239, label %L6241
L6239:
  store i64 1, ptr %t6242
  %r6243 = load i64, ptr %t6242
  store i64 %r6243, ptr %t6227
  store i64 0, ptr %t6238
  br label %L6241
L6241:
  %r6244 = load i64, ptr %t6227
  store i64 %r6244, ptr %t6245
  store i64 0, ptr %t6246
  %r6247 = load i64, ptr %t6245
  %r6248 = load i64, ptr %t6246
  %r6249 = icmp slt i64 %r6247, %r6248
  %r6250 = zext i1 %r6249 to i64
  store i64 %r6250, ptr %t6251
  %r6252 = load i64, ptr %t6251
  %r6253 = icmp ne i64 %r6252, 0
  store i64 zeroinitializer, ptr %t6254
  br i1 %r6253, label %L6255, label %L6257
L6255:
  %r6258 = call i64 @rt_sv_fail()
  store i64 %r6258, ptr %t6259
  store i64 0, ptr %t6254
  br label %L6257
L6257:
  store i64 1, ptr %t6260
  %r6261 = load i64, ptr %t6260
  %r6262 = load i64, ptr %t6227
  store i64 %r6262, ptr %t6263
  %r6264 = load i64, ptr %t6263
  %r6265 = load i64, ptr %t6260
  %r6266 = load i64, ptr %t6263
  %r6267 = call i64 @calloc(i64 %r6265, i64 %r6266)
  store i64 %r6267, ptr %t6268
  %r6269 = load i64, ptr %t6268
  store i64 %r6269, ptr %t6270
  %r6271 = load i64, ptr %t6270
  store i64 %r6271, ptr %t6272
  store i64 0, ptr %t6273
  %r6274 = load i64, ptr %t6272
  %r6275 = load i64, ptr %t6273
  %r6276 = icmp eq i64 %r6274, %r6275
  %r6277 = zext i1 %r6276 to i64
  store i64 %r6277, ptr %t6278
  %r6279 = load i64, ptr %t6278
  %r6280 = icmp ne i64 %r6279, 0
  store i64 zeroinitializer, ptr %t6281
  br i1 %r6280, label %L6282, label %L6284
L6282:
  %r6285 = call i64 @rt_sv_fail()
  store i64 %r6285, ptr %t6286
  store i64 0, ptr %t6281
  br label %L6284
L6284:
  store i64 10, ptr %t6287
  %r6288 = load i64, ptr %t6287
  store i64 10, ptr %t6289
  %r6290 = load i64, ptr %t6289
  %r6291 = call i64 @rt_st(i64 %r6290)
  store i64 %r6291, ptr %t6292
  store i64 1, ptr %t6293
  %r6294 = load i64, ptr %t6292
  %r6295 = load i64, ptr %t6293
  %r6296 = call i64 @rt_wadd(i64 %r6294, i64 %r6295, i64 7)
  store i64 %r6296, ptr %t6297
  %r6298 = load i64, ptr %t6297
  %r6299 = call i64 @rt_set_st(i64 %r6288,i64 %r6298)
  store i64 %r6299, ptr %t6300
  %r6301 = load i64, ptr %t6270
  store i64 %r6301, ptr %t6302
  %r6303 = load i64, ptr %t6302
  ret i64 %r6303
}
define i64 @rt_raw_free(i64 %a156) {
entry:
  %t6304 = alloca i64
  %t6306 = alloca i64
  %t6309 = alloca i64
  %t6311 = alloca i64
  %t6314 = alloca i64
  %t6315 = alloca i64
  %t6319 = alloca i64
  %t6322 = alloca i64
  %t6323 = alloca i64
  store i64 %a156, ptr %t6304
  %r6305 = load i64, ptr %t6304
  store i64 %r6305, ptr %t6306
  %r6307 = load i64, ptr %t6306
  %r6308 = load i64, ptr %t6306
  call void @free(i64 %r6308)
  store i64 10, ptr %t6309
  %r6310 = load i64, ptr %t6309
  store i64 10, ptr %t6311
  %r6312 = load i64, ptr %t6311
  %r6313 = call i64 @rt_st(i64 %r6312)
  store i64 %r6313, ptr %t6314
  store i64 1, ptr %t6315
  %r6316 = load i64, ptr %t6314
  %r6317 = load i64, ptr %t6315
  %r6318 = call i64 @rt_wsub(i64 %r6316, i64 %r6317, i64 7)
  store i64 %r6318, ptr %t6319
  %r6320 = load i64, ptr %t6319
  %r6321 = call i64 @rt_set_st(i64 %r6310,i64 %r6320)
  store i64 %r6321, ptr %t6322
  store i64 0, ptr %t6323
  %r6324 = load i64, ptr %t6323
  ret i64 %r6324
}
define i64 @rt_raw_read8(i64 %a157) {
entry:
  %t6325 = alloca i64
  %t6327 = alloca i64
  %t6330 = alloca i64
  store i64 %a157, ptr %t6325
  %r6326 = load i64, ptr %t6325
  store i64 %r6326, ptr %t6327
  %r6328 = load i64, ptr %t6327
  %r6329 = call i64 @rt_peek8(i64 %r6328)
  store i64 %r6329, ptr %t6330
  %r6331 = load i64, ptr %t6330
  ret i64 %r6331
}
define i64 @rt_raw_write8(i64 %a158,i64 %a159) {
entry:
  %t6332 = alloca i64
  %t6333 = alloca i64
  %t6335 = alloca i64
  %t6338 = alloca i64
  %t6341 = alloca i64
  %t6342 = alloca i64
  store i64 %a158, ptr %t6332
  store i64 %a159, ptr %t6333
  %r6334 = load i64, ptr %t6332
  store i64 %r6334, ptr %t6335
  %r6336 = load i64, ptr %t6335
  %r6337 = load i64, ptr %t6333
  store i64 %r6337, ptr %t6338
  %r6339 = load i64, ptr %t6338
  %r6340 = call i64 @rt_poke8(i64 %r6336,i64 %r6339)
  store i64 %r6340, ptr %t6341
  store i64 0, ptr %t6342
  %r6343 = load i64, ptr %t6342
  ret i64 %r6343
}
define i64 @rt_raw_read64(i64 %a160) {
entry:
  %t6344 = alloca i64
  %t6346 = alloca i64
  %t6349 = alloca i64
  store i64 %a160, ptr %t6344
  %r6345 = load i64, ptr %t6344
  store i64 %r6345, ptr %t6346
  %r6347 = load i64, ptr %t6346
  %r6348 = call i64 @rt_peek(i64 %r6347)
  store i64 %r6348, ptr %t6349
  %r6350 = load i64, ptr %t6349
  ret i64 %r6350
}
define i64 @rt_raw_write64(i64 %a161,i64 %a162) {
entry:
  %t6351 = alloca i64
  %t6352 = alloca i64
  %t6354 = alloca i64
  %t6357 = alloca i64
  %t6360 = alloca i64
  %t6361 = alloca i64
  store i64 %a161, ptr %t6351
  store i64 %a162, ptr %t6352
  %r6353 = load i64, ptr %t6351
  store i64 %r6353, ptr %t6354
  %r6355 = load i64, ptr %t6354
  %r6356 = load i64, ptr %t6352
  store i64 %r6356, ptr %t6357
  %r6358 = load i64, ptr %t6357
  %r6359 = call i64 @rt_poke(i64 %r6355,i64 %r6358)
  store i64 %r6359, ptr %t6360
  store i64 0, ptr %t6361
  %r6362 = load i64, ptr %t6361
  ret i64 %r6362
}
define i64 @rt_raw_copy(i64 %a163,i64 %a164,i64 %a165) {
entry:
  %t6363 = alloca i64
  %t6364 = alloca i64
  %t6365 = alloca i64
  %t6367 = alloca i64
  %t6370 = alloca i64
  %t6373 = alloca i64
  %t6379 = alloca i64
  %t6380 = alloca i64
  store i64 %a163, ptr %t6363
  store i64 %a164, ptr %t6364
  store i64 %a165, ptr %t6365
  %r6366 = load i64, ptr %t6363
  store i64 %r6366, ptr %t6367
  %r6368 = load i64, ptr %t6367
  %r6369 = load i64, ptr %t6364
  store i64 %r6369, ptr %t6370
  %r6371 = load i64, ptr %t6370
  %r6372 = load i64, ptr %t6365
  store i64 %r6372, ptr %t6373
  %r6374 = load i64, ptr %t6373
  %r6375 = load i64, ptr %t6367
  %r6376 = load i64, ptr %t6370
  %r6377 = load i64, ptr %t6373
  %r6378 = call i64 @memmove(i64 %r6375, i64 %r6376, i64 %r6377)
  store i64 %r6378, ptr %t6379
  store i64 0, ptr %t6380
  %r6381 = load i64, ptr %t6380
  ret i64 %r6381
}
define i64 @rt_raw_string_addr(i64 %a166) {
entry:
  %t6382 = alloca i64
  %t6384 = alloca i64
  %t6387 = alloca i64
  %t6389 = alloca i64
  %t6392 = alloca i64
  %t6395 = alloca i64
  store i64 %a166, ptr %t6382
  %r6383 = load i64, ptr %t6382
  store i64 %r6383, ptr %t6384
  %r6385 = load i64, ptr %t6384
  %r6386 = call i64 @rt_sv_obj(i64 %r6385)
  store i64 %r6386, ptr %t6387
  %r6388 = load i64, ptr %t6387
  store i64 2, ptr %t6389
  %r6390 = load i64, ptr %t6389
  %r6391 = call i64 @rt_at(i64 %r6388,i64 %r6390)
  store i64 %r6391, ptr %t6392
  %r6393 = load i64, ptr %t6392
  %r6394 = call i64 @rt_peek(i64 %r6393)
  store i64 %r6394, ptr %t6395
  %r6396 = load i64, ptr %t6395
  ret i64 %r6396
}
define i64 @rt_raw_string_from(i64 %a167,i64 %a168) {
entry:
  %t6397 = alloca i64
  %t6398 = alloca i64
  %t6400 = alloca i64
  %t6401 = alloca i64
  %t6406 = alloca i64
  %t6414 = alloca i64
  %t6409 = alloca i64
  %t6416 = alloca i64
  %t6418 = alloca i64
  %t6420 = alloca i64
  %t6421 = alloca i64
  %t6426 = alloca i64
  %t6434 = alloca i64
  %t6437 = alloca i64
  %t6439 = alloca i64
  %t6441 = alloca i64
  %t6444 = alloca i64
  %t6447 = alloca i64
  %t6449 = alloca i64
  %t6451 = alloca i64
  %t6454 = alloca i64
  %t6457 = alloca i64
  %t6460 = alloca i64
  %t6463 = alloca i64
  %t6469 = alloca i64
  %t6471 = alloca i64
  %t6474 = alloca i64
  %t6477 = alloca i64
  %t6429 = alloca i64
  %t6479 = alloca i64
  store i64 %a167, ptr %t6397
  store i64 %a168, ptr %t6398
  %r6399 = load i64, ptr %t6398
  store i64 %r6399, ptr %t6400
  store i64 0, ptr %t6401
  %r6402 = load i64, ptr %t6400
  %r6403 = load i64, ptr %t6401
  %r6404 = icmp slt i64 %r6402, %r6403
  %r6405 = zext i1 %r6404 to i64
  store i64 %r6405, ptr %t6406
  %r6407 = load i64, ptr %t6406
  %r6408 = icmp ne i64 %r6407, 0
  store i64 zeroinitializer, ptr %t6409
  br i1 %r6408, label %L6410, label %L6412
L6410:
  %r6413 = call i64 @rt_sv_fail()
  store i64 %r6413, ptr %t6414
  store i64 0, ptr %t6409
  br label %L6412
L6412:
  %r6415 = call i64 @rt_str_new()
  store i64 %r6415, ptr %t6416
  %r6417 = load i64, ptr %t6416
  store i64 %r6417, ptr %t6418
  %r6419 = load i64, ptr %t6398
  store i64 %r6419, ptr %t6420
  store i64 0, ptr %t6421
  %r6422 = load i64, ptr %t6420
  %r6423 = load i64, ptr %t6421
  %r6424 = icmp ne i64 %r6422, %r6423
  %r6425 = zext i1 %r6424 to i64
  store i64 %r6425, ptr %t6426
  %r6427 = load i64, ptr %t6426
  %r6428 = icmp ne i64 %r6427, 0
  store i64 zeroinitializer, ptr %t6429
  br i1 %r6428, label %L6430, label %L6432
L6430:
  %r6433 = load i64, ptr %t6418
  store i64 %r6433, ptr %t6434
  %r6435 = load i64, ptr %t6434
  %r6436 = call i64 @rt_sv_obj(i64 %r6435)
  store i64 %r6436, ptr %t6437
  %r6438 = load i64, ptr %t6437
  store i64 %r6438, ptr %t6439
  %r6440 = load i64, ptr %t6439
  store i64 %r6440, ptr %t6441
  %r6442 = load i64, ptr %t6441
  %r6443 = load i64, ptr %t6398
  store i64 %r6443, ptr %t6444
  %r6445 = load i64, ptr %t6444
  %r6446 = call i64 @rt_s_reserve(i64 %r6442,i64 %r6445)
  store i64 %r6446, ptr %t6447
  %r6448 = load i64, ptr %t6439
  store i64 %r6448, ptr %t6449
  %r6450 = load i64, ptr %t6449
  store i64 2, ptr %t6451
  %r6452 = load i64, ptr %t6451
  %r6453 = call i64 @rt_at(i64 %r6450,i64 %r6452)
  store i64 %r6453, ptr %t6454
  %r6455 = load i64, ptr %t6454
  %r6456 = call i64 @rt_peek(i64 %r6455)
  store i64 %r6456, ptr %t6457
  %r6458 = load i64, ptr %t6457
  %r6459 = load i64, ptr %t6397
  store i64 %r6459, ptr %t6460
  %r6461 = load i64, ptr %t6460
  %r6462 = load i64, ptr %t6398
  store i64 %r6462, ptr %t6463
  %r6464 = load i64, ptr %t6463
  %r6465 = load i64, ptr %t6457
  %r6466 = load i64, ptr %t6460
  %r6467 = load i64, ptr %t6463
  %r6468 = call i64 @memcpy(i64 %r6465, i64 %r6466, i64 %r6467)
  store i64 %r6468, ptr %t6469
  %r6470 = load i64, ptr %t6439
  store i64 %r6470, ptr %t6471
  %r6472 = load i64, ptr %t6471
  %r6473 = load i64, ptr %t6398
  store i64 %r6473, ptr %t6474
  %r6475 = load i64, ptr %t6474
  %r6476 = call i64 @rt_poke(i64 %r6472,i64 %r6475)
  store i64 %r6476, ptr %t6477
  store i64 0, ptr %t6429
  br label %L6432
L6432:
  %r6478 = load i64, ptr %t6418
  store i64 %r6478, ptr %t6479
  %r6480 = load i64, ptr %t6479
  ret i64 %r6480
}
define i64 @rt_fn_copy(i64 %a169) {
entry:
  %t6481 = alloca i64
  %t6483 = alloca i64
  %t6484 = alloca i64
  %t6489 = alloca i64
  %t6491 = alloca i64
  %t6497 = alloca i64
  %t6498 = alloca i64
  %t6503 = alloca i64
  %t6512 = alloca i64
  %t6507 = alloca i64
  %t6516 = alloca i64
  %t6517 = alloca i64
  %t6521 = alloca i64
  %t6524 = alloca i64
  %t6525 = alloca i64
  %t6529 = alloca i64
  %t6532 = alloca i64
  %t6533 = alloca i64
  %t6537 = alloca i64
  %t6540 = alloca i64
  %t6542 = alloca i64
  store i64 %a169, ptr %t6481
  %r6482 = load i64, ptr %t6481
  store i64 %r6482, ptr %t6483
  store i64 0, ptr %t6484
  %r6485 = load i64, ptr %t6483
  %r6486 = load i64, ptr %t6484
  %r6487 = icmp eq i64 %r6485, %r6486
  %r6488 = zext i1 %r6487 to i64
  store i64 %r6488, ptr %t6489
  %r6490 = load i64, ptr %t6489
  store i64 %r6490, ptr %t6491
  %r6492 = load i64, ptr %t6491
  %r6493 = icmp ne i64 %r6492, 0
  br i1 %r6493, label %L6495, label %L6494
L6494:
  %r6496 = load i64, ptr %t6481
  store i64 %r6496, ptr %t6497
  store i64 -1, ptr %t6498
  %r6499 = load i64, ptr %t6497
  %r6500 = load i64, ptr %t6498
  %r6501 = icmp eq i64 %r6499, %r6500
  %r6502 = zext i1 %r6501 to i64
  store i64 %r6502, ptr %t6503
  %r6504 = load i64, ptr %t6503
  store i64 %r6504, ptr %t6491
  br label %L6495
L6495:
  %r6505 = load i64, ptr %t6491
  %r6506 = icmp ne i64 %r6505, 0
  store i64 zeroinitializer, ptr %t6507
  br i1 %r6506, label %L6508, label %L6510
L6508:
  %r6511 = load i64, ptr %t6481
  store i64 %r6511, ptr %t6512
  %r6513 = load i64, ptr %t6512
  ret i64 %r6513
L6514:
  store i64 0, ptr %t6507
  br label %L6510
L6510:
  %r6515 = load i64, ptr %t6481
  store i64 %r6515, ptr %t6516
  store i64 8, ptr %t6517
  %r6518 = load i64, ptr %t6516
  %r6519 = load i64, ptr %t6517
  %r6520 = call i64 @rt_wadd(i64 %r6518, i64 %r6519, i64 7)
  store i64 %r6520, ptr %t6521
  %r6522 = load i64, ptr %t6521
  %r6523 = load i64, ptr %t6481
  store i64 %r6523, ptr %t6524
  store i64 8, ptr %t6525
  %r6526 = load i64, ptr %t6524
  %r6527 = load i64, ptr %t6525
  %r6528 = call i64 @rt_wadd(i64 %r6526, i64 %r6527, i64 7)
  store i64 %r6528, ptr %t6529
  %r6530 = load i64, ptr %t6529
  %r6531 = call i64 @rt_peek(i64 %r6530)
  store i64 %r6531, ptr %t6532
  store i64 1, ptr %t6533
  %r6534 = load i64, ptr %t6532
  %r6535 = load i64, ptr %t6533
  %r6536 = call i64 @rt_wadd(i64 %r6534, i64 %r6535, i64 7)
  store i64 %r6536, ptr %t6537
  %r6538 = load i64, ptr %t6537
  %r6539 = call i64 @rt_poke(i64 %r6522,i64 %r6538)
  store i64 %r6539, ptr %t6540
  %r6541 = load i64, ptr %t6481
  store i64 %r6541, ptr %t6542
  %r6543 = load i64, ptr %t6542
  ret i64 %r6543
}
define i64 @rt_fn_free(i64 %a170) {
entry:
  %t6544 = alloca i64
  %t6546 = alloca i64
  %t6547 = alloca i64
  %t6552 = alloca i64
  %t6554 = alloca i64
  %t6560 = alloca i64
  %t6561 = alloca i64
  %t6566 = alloca i64
  %t6574 = alloca i64
  %t6570 = alloca i64
  %t6578 = alloca i64
  %t6579 = alloca i64
  %t6583 = alloca i64
  %t6586 = alloca i64
  %t6587 = alloca i64
  %t6591 = alloca i64
  %t6593 = alloca i64
  %t6595 = alloca i64
  %t6596 = alloca i64
  %t6601 = alloca i64
  %t6609 = alloca i64
  %t6610 = alloca i64
  %t6614 = alloca i64
  %t6617 = alloca i64
  %t6620 = alloca i64
  %t6621 = alloca i64
  %t6604 = alloca i64
  %t6625 = alloca i64
  %t6626 = alloca i64
  %t6630 = alloca i64
  %t6633 = alloca i64
  %t6635 = alloca i64
  %t6637 = alloca i64
  %t6638 = alloca i64
  %t6643 = alloca i64
  %t6651 = alloca i64
  %t6654 = alloca i64
  %t6656 = alloca i64
  %t6646 = alloca i64
  %t6662 = alloca i64
  %t6665 = alloca i64
  store i64 %a170, ptr %t6544
  %r6545 = load i64, ptr %t6544
  store i64 %r6545, ptr %t6546
  store i64 0, ptr %t6547
  %r6548 = load i64, ptr %t6546
  %r6549 = load i64, ptr %t6547
  %r6550 = icmp eq i64 %r6548, %r6549
  %r6551 = zext i1 %r6550 to i64
  store i64 %r6551, ptr %t6552
  %r6553 = load i64, ptr %t6552
  store i64 %r6553, ptr %t6554
  %r6555 = load i64, ptr %t6554
  %r6556 = icmp ne i64 %r6555, 0
  br i1 %r6556, label %L6558, label %L6557
L6557:
  %r6559 = load i64, ptr %t6544
  store i64 %r6559, ptr %t6560
  store i64 -1, ptr %t6561
  %r6562 = load i64, ptr %t6560
  %r6563 = load i64, ptr %t6561
  %r6564 = icmp eq i64 %r6562, %r6563
  %r6565 = zext i1 %r6564 to i64
  store i64 %r6565, ptr %t6566
  %r6567 = load i64, ptr %t6566
  store i64 %r6567, ptr %t6554
  br label %L6558
L6558:
  %r6568 = load i64, ptr %t6554
  %r6569 = icmp ne i64 %r6568, 0
  store i64 zeroinitializer, ptr %t6570
  br i1 %r6569, label %L6571, label %L6573
L6571:
  store i64 0, ptr %t6574
  %r6575 = load i64, ptr %t6574
  ret i64 %r6575
L6576:
  store i64 0, ptr %t6570
  br label %L6573
L6573:
  %r6577 = load i64, ptr %t6544
  store i64 %r6577, ptr %t6578
  store i64 8, ptr %t6579
  %r6580 = load i64, ptr %t6578
  %r6581 = load i64, ptr %t6579
  %r6582 = call i64 @rt_wadd(i64 %r6580, i64 %r6581, i64 7)
  store i64 %r6582, ptr %t6583
  %r6584 = load i64, ptr %t6583
  %r6585 = call i64 @rt_peek(i64 %r6584)
  store i64 %r6585, ptr %t6586
  store i64 1, ptr %t6587
  %r6588 = load i64, ptr %t6586
  %r6589 = load i64, ptr %t6587
  %r6590 = call i64 @rt_wsub(i64 %r6588, i64 %r6589, i64 7)
  store i64 %r6590, ptr %t6591
  %r6592 = load i64, ptr %t6591
  store i64 %r6592, ptr %t6593
  %r6594 = load i64, ptr %t6593
  store i64 %r6594, ptr %t6595
  store i64 0, ptr %t6596
  %r6597 = load i64, ptr %t6595
  %r6598 = load i64, ptr %t6596
  %r6599 = icmp sgt i64 %r6597, %r6598
  %r6600 = zext i1 %r6599 to i64
  store i64 %r6600, ptr %t6601
  %r6602 = load i64, ptr %t6601
  %r6603 = icmp ne i64 %r6602, 0
  store i64 zeroinitializer, ptr %t6604
  br i1 %r6603, label %L6605, label %L6607
L6605:
  %r6608 = load i64, ptr %t6544
  store i64 %r6608, ptr %t6609
  store i64 8, ptr %t6610
  %r6611 = load i64, ptr %t6609
  %r6612 = load i64, ptr %t6610
  %r6613 = call i64 @rt_wadd(i64 %r6611, i64 %r6612, i64 7)
  store i64 %r6613, ptr %t6614
  %r6615 = load i64, ptr %t6614
  %r6616 = load i64, ptr %t6593
  store i64 %r6616, ptr %t6617
  %r6618 = load i64, ptr %t6617
  %r6619 = call i64 @rt_poke(i64 %r6615,i64 %r6618)
  store i64 %r6619, ptr %t6620
  store i64 0, ptr %t6621
  %r6622 = load i64, ptr %t6621
  ret i64 %r6622
L6623:
  store i64 0, ptr %t6604
  br label %L6607
L6607:
  %r6624 = load i64, ptr %t6544
  store i64 %r6624, ptr %t6625
  store i64 16, ptr %t6626
  %r6627 = load i64, ptr %t6625
  %r6628 = load i64, ptr %t6626
  %r6629 = call i64 @rt_wadd(i64 %r6627, i64 %r6628, i64 7)
  store i64 %r6629, ptr %t6630
  %r6631 = load i64, ptr %t6630
  %r6632 = call i64 @rt_peek(i64 %r6631)
  store i64 %r6632, ptr %t6633
  %r6634 = load i64, ptr %t6633
  store i64 %r6634, ptr %t6635
  %r6636 = load i64, ptr %t6635
  store i64 %r6636, ptr %t6637
  store i64 0, ptr %t6638
  %r6639 = load i64, ptr %t6637
  %r6640 = load i64, ptr %t6638
  %r6641 = icmp ne i64 %r6639, %r6640
  %r6642 = zext i1 %r6641 to i64
  store i64 %r6642, ptr %t6643
  %r6644 = load i64, ptr %t6643
  %r6645 = icmp ne i64 %r6644, 0
  store i64 zeroinitializer, ptr %t6646
  br i1 %r6645, label %L6647, label %L6649
L6647:
  %r6650 = load i64, ptr %t6635
  store i64 %r6650, ptr %t6651
  %r6652 = load i64, ptr %t6651
  %r6653 = load i64, ptr %t6544
  store i64 %r6653, ptr %t6654
  %r6655 = load i64, ptr %t6654
  store i64 0, ptr %t6656
  %r6657 = load i64, ptr %t6656
  %r6658 = load i64, ptr %t6651
  %r6659 = load i64, ptr %t6654
  %r6660 = load i64, ptr %t6656
  call void @tr_call2v(i64 %r6658, i64 %r6659, i64 %r6660)
  store i64 0, ptr %t6646
  br label %L6649
L6649:
  %r6661 = load i64, ptr %t6544
  store i64 %r6661, ptr %t6662
  %r6663 = load i64, ptr %t6662
  %r6664 = call i64 @rt_box_free(i64 %r6663)
  store i64 %r6664, ptr %t6665
  %r6666 = load i64, ptr %t6665
  ret i64 %r6666
}
define i64 @rt_set_hooks(i64 %a171,i64 %a172) {
entry:
  %t6667 = alloca i64
  %t6668 = alloca i64
  %t6669 = alloca i64
  %t6672 = alloca i64
  %t6675 = alloca i64
  %t6676 = alloca i64
  %t6679 = alloca i64
  %t6682 = alloca i64
  store i64 %a171, ptr %t6667
  store i64 %a172, ptr %t6668
  store i64 11, ptr %t6669
  %r6670 = load i64, ptr %t6669
  %r6671 = load i64, ptr %t6667
  store i64 %r6671, ptr %t6672
  %r6673 = load i64, ptr %t6672
  %r6674 = call i64 @rt_set_st(i64 %r6670,i64 %r6673)
  store i64 %r6674, ptr %t6675
  store i64 12, ptr %t6676
  %r6677 = load i64, ptr %t6676
  %r6678 = load i64, ptr %t6668
  store i64 %r6678, ptr %t6679
  %r6680 = load i64, ptr %t6679
  %r6681 = call i64 @rt_set_st(i64 %r6677,i64 %r6680)
  store i64 %r6681, ptr %t6682
  ret i64 0
}
define i64 @rt_export_enter(i64 %a173,i64 %a174) {
entry:
  %t6683 = alloca i64
  %t6684 = alloca i64
  %t6685 = alloca i64
  %t6688 = alloca i64
  %t6689 = alloca i64
  %t6694 = alloca i64
  %t6701 = alloca i64
  %t6697 = alloca i64
  %t6705 = alloca i64
  %t6708 = alloca i64
  %t6711 = alloca i64
  %t6712 = alloca i64
  store i64 %a173, ptr %t6683
  store i64 %a174, ptr %t6684
  store i64 11, ptr %t6685
  %r6686 = load i64, ptr %t6685
  %r6687 = call i64 @rt_st(i64 %r6686)
  store i64 %r6687, ptr %t6688
  store i64 0, ptr %t6689
  %r6690 = load i64, ptr %t6688
  %r6691 = load i64, ptr %t6689
  %r6692 = icmp ne i64 %r6690, %r6691
  %r6693 = zext i1 %r6692 to i64
  store i64 %r6693, ptr %t6694
  %r6695 = load i64, ptr %t6694
  %r6696 = icmp ne i64 %r6695, 0
  store i64 zeroinitializer, ptr %t6697
  br i1 %r6696, label %L6698, label %L6700
L6698:
  store i64 0, ptr %t6701
  %r6702 = load i64, ptr %t6701
  ret i64 %r6702
L6703:
  store i64 0, ptr %t6697
  br label %L6700
L6700:
  %r6704 = load i64, ptr %t6683
  store i64 %r6704, ptr %t6705
  %r6706 = load i64, ptr %t6705
  %r6707 = load i64, ptr %t6684
  store i64 %r6707, ptr %t6708
  %r6709 = load i64, ptr %t6708
  %r6710 = call i64 @rt_set_hooks(i64 %r6706,i64 %r6709)
  store i64 %r6710, ptr %t6711
  store i64 1, ptr %t6712
  %r6713 = load i64, ptr %t6712
  ret i64 %r6713
}
define i64 @rt_export_leave(i64 %a175) {
entry:
  %t6714 = alloca i64
  %t6716 = alloca i64
  %t6717 = alloca i64
  %t6722 = alloca i64
  %t6725 = alloca i64
  %t6730 = alloca i64
  %t6733 = alloca i64
  %t6734 = alloca i64
  %t6739 = alloca i64
  %t6741 = alloca i64
  %t6746 = alloca i64
  %t6749 = alloca i64
  %t6750 = alloca i64
  %t6755 = alloca i64
  %t6758 = alloca i64
  %t6763 = alloca i64
  %t6766 = alloca i64
  %t6767 = alloca i64
  %t6772 = alloca i64
  %t6781 = alloca i64
  %t6783 = alloca i64
  %t6785 = alloca i64
  %t6786 = alloca i64
  %t6791 = alloca i64
  %t6799 = alloca i64
  %t6794 = alloca i64
  %t6776 = alloca i64
  %t6802 = alloca i64
  %t6803 = alloca i64
  %t6805 = alloca i64
  %t6810 = alloca i64
  %t6811 = alloca i64
  %t6816 = alloca i64
  %t6820 = alloca i64
  %t6822 = alloca i64
  %t6825 = alloca i64
  %t6826 = alloca i64
  %t6830 = alloca i64
  store i64 %a175, ptr %t6714
  %r6715 = load i64, ptr %t6714
  store i64 %r6715, ptr %t6716
  store i64 0, ptr %t6717
  %r6718 = load i64, ptr %t6716
  %r6719 = load i64, ptr %t6717
  %r6720 = icmp eq i64 %r6718, %r6719
  %r6721 = zext i1 %r6720 to i64
  store i64 %r6721, ptr %t6722
  %r6723 = load i64, ptr %t6722
  %r6724 = icmp ne i64 %r6723, 0
  store i64 zeroinitializer, ptr %t6725
  br i1 %r6724, label %L6726, label %L6728
L6726:
  ret i64 0
L6729:
  store i64 0, ptr %t6725
  br label %L6728
L6728:
  store i64 4, ptr %t6730
  %r6731 = load i64, ptr %t6730
  %r6732 = call i64 @rt_st(i64 %r6731)
  store i64 %r6732, ptr %t6733
  store i64 0, ptr %t6734
  %r6735 = load i64, ptr %t6733
  %r6736 = load i64, ptr %t6734
  %r6737 = icmp ne i64 %r6735, %r6736
  %r6738 = zext i1 %r6737 to i64
  store i64 %r6738, ptr %t6739
  %r6740 = load i64, ptr %t6739
  store i64 %r6740, ptr %t6741
  %r6742 = load i64, ptr %t6741
  %r6743 = icmp ne i64 %r6742, 0
  br i1 %r6743, label %L6745, label %L6744
L6744:
  store i64 9, ptr %t6746
  %r6747 = load i64, ptr %t6746
  %r6748 = call i64 @rt_st(i64 %r6747)
  store i64 %r6748, ptr %t6749
  store i64 0, ptr %t6750
  %r6751 = load i64, ptr %t6749
  %r6752 = load i64, ptr %t6750
  %r6753 = icmp ne i64 %r6751, %r6752
  %r6754 = zext i1 %r6753 to i64
  store i64 %r6754, ptr %t6755
  %r6756 = load i64, ptr %t6755
  store i64 %r6756, ptr %t6741
  br label %L6745
L6745:
  %r6757 = load i64, ptr %t6741
  store i64 %r6757, ptr %t6758
  %r6759 = load i64, ptr %t6758
  %r6760 = icmp ne i64 %r6759, 0
  br i1 %r6760, label %L6762, label %L6761
L6761:
  store i64 10, ptr %t6763
  %r6764 = load i64, ptr %t6763
  %r6765 = call i64 @rt_st(i64 %r6764)
  store i64 %r6765, ptr %t6766
  store i64 0, ptr %t6767
  %r6768 = load i64, ptr %t6766
  %r6769 = load i64, ptr %t6767
  %r6770 = icmp ne i64 %r6768, %r6769
  %r6771 = zext i1 %r6770 to i64
  store i64 %r6771, ptr %t6772
  %r6773 = load i64, ptr %t6772
  store i64 %r6773, ptr %t6758
  br label %L6762
L6762:
  %r6774 = load i64, ptr %t6758
  %r6775 = icmp ne i64 %r6774, 0
  store i64 zeroinitializer, ptr %t6776
  br i1 %r6775, label %L6777, label %L6779
L6777:
  %r6780 = call i64 @tr_stats_wanted()
  store i64 %r6780, ptr %t6781
  %r6782 = load i64, ptr %t6781
  store i64 %r6782, ptr %t6783
  %r6784 = load i64, ptr %t6783
  store i64 %r6784, ptr %t6785
  store i64 0, ptr %t6786
  %r6787 = load i64, ptr %t6785
  %r6788 = load i64, ptr %t6786
  %r6789 = icmp ne i64 %r6787, %r6788
  %r6790 = zext i1 %r6789 to i64
  store i64 %r6790, ptr %t6791
  %r6792 = load i64, ptr %t6791
  %r6793 = icmp ne i64 %r6792, 0
  store i64 zeroinitializer, ptr %t6794
  br i1 %r6793, label %L6795, label %L6797
L6795:
  %r6798 = call i64 @rt_report_leak()
  store i64 %r6798, ptr %t6799
  store i64 0, ptr %t6794
  br label %L6797
L6797:
  %r6800 = load i64, ptr %t6794
  store i64 %r6800, ptr %t6776
  br label %L6779
L6779:
  %r6801 = call i64 @rt_free_tables()
  store i64 %r6801, ptr %t6802
  store i64 0, ptr %t6803
  %r6804 = load i64, ptr %t6803
  store i64 %r6804, ptr %t6805
  br label %L6806
L6806:
  %r6809 = load i64, ptr %t6805
  store i64 %r6809, ptr %t6810
  store i64 16, ptr %t6811
  %r6812 = load i64, ptr %t6810
  %r6813 = load i64, ptr %t6811
  %r6814 = icmp slt i64 %r6812, %r6813
  %r6815 = zext i1 %r6814 to i64
  store i64 %r6815, ptr %t6816
  %r6817 = load i64, ptr %t6816
  %r6818 = icmp ne i64 %r6817, 0
  br i1 %r6818, label %L6807, label %L6808
L6807:
  %r6819 = load i64, ptr %t6805
  store i64 %r6819, ptr %t6820
  %r6821 = load i64, ptr %t6820
  store i64 0, ptr %t6822
  %r6823 = load i64, ptr %t6822
  %r6824 = call i64 @rt_set_st(i64 %r6821,i64 %r6823)
  store i64 %r6824, ptr %t6825
  store i64 1, ptr %t6826
  %r6827 = load i64, ptr %t6805
  %r6828 = load i64, ptr %t6826
  %r6829 = call i64 @rt_wadd(i64 %r6827, i64 %r6828, i64 7)
  store i64 %r6829, ptr %t6830
  %r6831 = load i64, ptr %t6830
  store i64 %r6831, ptr %t6805
  br label %L6806
L6808:
  ret i64 0
}
define i64 @rt_runtime_init() {
entry:
  %t6833 = alloca i64
  %t6835 = alloca i64
  %t6837 = alloca i64
  %t6838 = alloca i64
  %t6843 = alloca i64
  %t6850 = alloca i64
  %t6852 = alloca i64
  %t6855 = alloca i64
  %t6856 = alloca i64
  %t6858 = alloca i64
  %t6861 = alloca i64
  %t6846 = alloca i64
  %r6832 = call i64 @tr_stats_wanted()
  store i64 %r6832, ptr %t6833
  %r6834 = load i64, ptr %t6833
  store i64 %r6834, ptr %t6835
  %r6836 = load i64, ptr %t6835
  store i64 %r6836, ptr %t6837
  store i64 0, ptr %t6838
  %r6839 = load i64, ptr %t6837
  %r6840 = load i64, ptr %t6838
  %r6841 = icmp ne i64 %r6839, %r6840
  %r6842 = zext i1 %r6841 to i64
  store i64 %r6842, ptr %t6843
  %r6844 = load i64, ptr %t6843
  %r6845 = icmp ne i64 %r6844, 0
  store i64 zeroinitializer, ptr %t6846
  br i1 %r6845, label %L6847, label %L6849
L6847:
  store i64 13, ptr %t6850
  %r6851 = load i64, ptr %t6850
  store i64 1, ptr %t6852
  %r6853 = load i64, ptr %t6852
  %r6854 = call i64 @rt_set_st(i64 %r6851,i64 %r6853)
  store i64 %r6854, ptr %t6855
  store i64 3, ptr %t6856
  %r6857 = load i64, ptr %t6856
  store i64 1, ptr %t6858
  %r6859 = load i64, ptr %t6858
  %r6860 = call i64 @rt_set_shared(i64 %r6857,i64 %r6859)
  store i64 %r6860, ptr %t6861
  call void @tr_at_exit()
  store i64 0, ptr %t6846
  br label %L6849
L6849:
  %r6862 = load i64, ptr %t6846
  ret i64 %r6862
}
define i64 @rt_set_stats(i64 %a176) {
entry:
  %t6863 = alloca i64
  %t6864 = alloca i64
  %t6867 = alloca i64
  %t6870 = alloca i64
  store i64 %a176, ptr %t6863
  store i64 13, ptr %t6864
  %r6865 = load i64, ptr %t6864
  %r6866 = load i64, ptr %t6863
  store i64 %r6866, ptr %t6867
  %r6868 = load i64, ptr %t6867
  %r6869 = call i64 @rt_set_st(i64 %r6865,i64 %r6868)
  store i64 %r6869, ptr %t6870
  ret i64 0
}
define i64 @rt_runtime_finish() {
entry:
  %t6871 = alloca i64
  %t6874 = alloca i64
  %t6875 = alloca i64
  %t6880 = alloca i64
  %t6883 = alloca i64
  %t6889 = alloca i64
  %t6890 = alloca i64
  %t6893 = alloca i64
  %t6896 = alloca i64
  %t6898 = alloca i64
  %t6899 = alloca i64
  %t6902 = alloca i64
  %t6905 = alloca i64
  %t6907 = alloca i64
  %t6908 = alloca i64
  %t6911 = alloca i64
  %t6914 = alloca i64
  %t6916 = alloca i64
  %t6917 = alloca i64
  %t6920 = alloca i64
  %t6923 = alloca i64
  %t6925 = alloca i64
  %t6926 = alloca i64
  %t6929 = alloca i64
  %t6932 = alloca i64
  %t6933 = alloca i64
  %t6936 = alloca i64
  store i64 13, ptr %t6871
  %r6872 = load i64, ptr %t6871
  %r6873 = call i64 @rt_st(i64 %r6872)
  store i64 %r6873, ptr %t6874
  store i64 0, ptr %t6875
  %r6876 = load i64, ptr %t6874
  %r6877 = load i64, ptr %t6875
  %r6878 = icmp eq i64 %r6876, %r6877
  %r6879 = zext i1 %r6878 to i64
  store i64 %r6879, ptr %t6880
  %r6881 = load i64, ptr %t6880
  %r6882 = icmp ne i64 %r6881, 0
  store i64 zeroinitializer, ptr %t6883
  br i1 %r6882, label %L6884, label %L6886
L6884:
  ret i64 0
L6887:
  store i64 0, ptr %t6883
  br label %L6886
L6886:
  %r6888 = call i64 @rt_m_stats_a()
  store i64 %r6888, ptr %t6889
  store i64 4, ptr %t6890
  %r6891 = load i64, ptr %t6890
  %r6892 = call i64 @rt_st(i64 %r6891)
  store i64 %r6892, ptr %t6893
  %r6894 = load i64, ptr %t6893
  %r6895 = call i64 @rt_err_int(i64 %r6894)
  store i64 %r6895, ptr %t6896
  %r6897 = call i64 @rt_m_stats_b()
  store i64 %r6897, ptr %t6898
  store i64 9, ptr %t6899
  %r6900 = load i64, ptr %t6899
  %r6901 = call i64 @rt_st(i64 %r6900)
  store i64 %r6901, ptr %t6902
  %r6903 = load i64, ptr %t6902
  %r6904 = call i64 @rt_err_int(i64 %r6903)
  store i64 %r6904, ptr %t6905
  %r6906 = call i64 @rt_m_stats_c()
  store i64 %r6906, ptr %t6907
  store i64 10, ptr %t6908
  %r6909 = load i64, ptr %t6908
  %r6910 = call i64 @rt_st(i64 %r6909)
  store i64 %r6910, ptr %t6911
  %r6912 = load i64, ptr %t6911
  %r6913 = call i64 @rt_err_int(i64 %r6912)
  store i64 %r6913, ptr %t6914
  %r6915 = call i64 @rt_m_stats_d()
  store i64 %r6915, ptr %t6916
  store i64 1, ptr %t6917
  %r6918 = load i64, ptr %t6917
  %r6919 = call i64 @rt_st(i64 %r6918)
  store i64 %r6919, ptr %t6920
  %r6921 = load i64, ptr %t6920
  %r6922 = call i64 @rt_err_int(i64 %r6921)
  store i64 %r6922, ptr %t6923
  %r6924 = call i64 @rt_m_stats_b()
  store i64 %r6924, ptr %t6925
  store i64 6, ptr %t6926
  %r6927 = load i64, ptr %t6926
  %r6928 = call i64 @rt_st(i64 %r6927)
  store i64 %r6928, ptr %t6929
  %r6930 = load i64, ptr %t6929
  %r6931 = call i64 @rt_err_int(i64 %r6930)
  store i64 %r6931, ptr %t6932
  store i64 10, ptr %t6933
  %r6934 = load i64, ptr %t6933
  %r6935 = call i64 @rt_err(i64 %r6934)
  store i64 %r6935, ptr %t6936
  ret i64 0
}
define i64 @rt_m_task_args() {
entry:
  %t6937 = alloca i64
  %t6940 = alloca i64
  %t6941 = alloca i64
  %t6944 = alloca i64
  %t6945 = alloca i64
  %t6948 = alloca i64
  %t6949 = alloca i64
  %t6952 = alloca i64
  %t6953 = alloca i64
  %t6956 = alloca i64
  %t6957 = alloca i64
  %t6960 = alloca i64
  %t6961 = alloca i64
  %t6964 = alloca i64
  %t6965 = alloca i64
  %t6968 = alloca i64
  %t6969 = alloca i64
  %t6972 = alloca i64
  %t6973 = alloca i64
  %t6976 = alloca i64
  %t6977 = alloca i64
  %t6980 = alloca i64
  %t6981 = alloca i64
  %t6984 = alloca i64
  %t6985 = alloca i64
  %t6988 = alloca i64
  %t6989 = alloca i64
  %t6992 = alloca i64
  %t6993 = alloca i64
  %t6996 = alloca i64
  %t6997 = alloca i64
  %t7000 = alloca i64
  %t7001 = alloca i64
  %t7004 = alloca i64
  %t7005 = alloca i64
  %t7008 = alloca i64
  %t7009 = alloca i64
  %t7012 = alloca i64
  %t7013 = alloca i64
  %t7016 = alloca i64
  %t7017 = alloca i64
  %t7020 = alloca i64
  %t7021 = alloca i64
  %t7024 = alloca i64
  %t7025 = alloca i64
  %t7028 = alloca i64
  %t7029 = alloca i64
  %t7032 = alloca i64
  %t7033 = alloca i64
  %t7036 = alloca i64
  %t7037 = alloca i64
  %t7040 = alloca i64
  %t7041 = alloca i64
  %t7044 = alloca i64
  store i64 105, ptr %t6937
  %r6938 = load i64, ptr %t6937
  %r6939 = call i64 @rt_err(i64 %r6938)
  store i64 %r6939, ptr %t6940
  store i64 110, ptr %t6941
  %r6942 = load i64, ptr %t6941
  %r6943 = call i64 @rt_err(i64 %r6942)
  store i64 %r6943, ptr %t6944
  store i64 118, ptr %t6945
  %r6946 = load i64, ptr %t6945
  %r6947 = call i64 @rt_err(i64 %r6946)
  store i64 %r6947, ptr %t6948
  store i64 97, ptr %t6949
  %r6950 = load i64, ptr %t6949
  %r6951 = call i64 @rt_err(i64 %r6950)
  store i64 %r6951, ptr %t6952
  store i64 108, ptr %t6953
  %r6954 = load i64, ptr %t6953
  %r6955 = call i64 @rt_err(i64 %r6954)
  store i64 %r6955, ptr %t6956
  store i64 105, ptr %t6957
  %r6958 = load i64, ptr %t6957
  %r6959 = call i64 @rt_err(i64 %r6958)
  store i64 %r6959, ptr %t6960
  store i64 100, ptr %t6961
  %r6962 = load i64, ptr %t6961
  %r6963 = call i64 @rt_err(i64 %r6962)
  store i64 %r6963, ptr %t6964
  store i64 32, ptr %t6965
  %r6966 = load i64, ptr %t6965
  %r6967 = call i64 @rt_err(i64 %r6966)
  store i64 %r6967, ptr %t6968
  store i64 116, ptr %t6969
  %r6970 = load i64, ptr %t6969
  %r6971 = call i64 @rt_err(i64 %r6970)
  store i64 %r6971, ptr %t6972
  store i64 97, ptr %t6973
  %r6974 = load i64, ptr %t6973
  %r6975 = call i64 @rt_err(i64 %r6974)
  store i64 %r6975, ptr %t6976
  store i64 115, ptr %t6977
  %r6978 = load i64, ptr %t6977
  %r6979 = call i64 @rt_err(i64 %r6978)
  store i64 %r6979, ptr %t6980
  store i64 107, ptr %t6981
  %r6982 = load i64, ptr %t6981
  %r6983 = call i64 @rt_err(i64 %r6982)
  store i64 %r6983, ptr %t6984
  store i64 32, ptr %t6985
  %r6986 = load i64, ptr %t6985
  %r6987 = call i64 @rt_err(i64 %r6986)
  store i64 %r6987, ptr %t6988
  store i64 97, ptr %t6989
  %r6990 = load i64, ptr %t6989
  %r6991 = call i64 @rt_err(i64 %r6990)
  store i64 %r6991, ptr %t6992
  store i64 114, ptr %t6993
  %r6994 = load i64, ptr %t6993
  %r6995 = call i64 @rt_err(i64 %r6994)
  store i64 %r6995, ptr %t6996
  store i64 103, ptr %t6997
  %r6998 = load i64, ptr %t6997
  %r6999 = call i64 @rt_err(i64 %r6998)
  store i64 %r6999, ptr %t7000
  store i64 117, ptr %t7001
  %r7002 = load i64, ptr %t7001
  %r7003 = call i64 @rt_err(i64 %r7002)
  store i64 %r7003, ptr %t7004
  store i64 109, ptr %t7005
  %r7006 = load i64, ptr %t7005
  %r7007 = call i64 @rt_err(i64 %r7006)
  store i64 %r7007, ptr %t7008
  store i64 101, ptr %t7009
  %r7010 = load i64, ptr %t7009
  %r7011 = call i64 @rt_err(i64 %r7010)
  store i64 %r7011, ptr %t7012
  store i64 110, ptr %t7013
  %r7014 = load i64, ptr %t7013
  %r7015 = call i64 @rt_err(i64 %r7014)
  store i64 %r7015, ptr %t7016
  store i64 116, ptr %t7017
  %r7018 = load i64, ptr %t7017
  %r7019 = call i64 @rt_err(i64 %r7018)
  store i64 %r7019, ptr %t7020
  store i64 32, ptr %t7021
  %r7022 = load i64, ptr %t7021
  %r7023 = call i64 @rt_err(i64 %r7022)
  store i64 %r7023, ptr %t7024
  store i64 97, ptr %t7025
  %r7026 = load i64, ptr %t7025
  %r7027 = call i64 @rt_err(i64 %r7026)
  store i64 %r7027, ptr %t7028
  store i64 114, ptr %t7029
  %r7030 = load i64, ptr %t7029
  %r7031 = call i64 @rt_err(i64 %r7030)
  store i64 %r7031, ptr %t7032
  store i64 114, ptr %t7033
  %r7034 = load i64, ptr %t7033
  %r7035 = call i64 @rt_err(i64 %r7034)
  store i64 %r7035, ptr %t7036
  store i64 97, ptr %t7037
  %r7038 = load i64, ptr %t7037
  %r7039 = call i64 @rt_err(i64 %r7038)
  store i64 %r7039, ptr %t7040
  store i64 121, ptr %t7041
  %r7042 = load i64, ptr %t7041
  %r7043 = call i64 @rt_err(i64 %r7042)
  store i64 %r7043, ptr %t7044
  ret i64 0
}
define i64 @rt_m_task_alloc() {
entry:
  %t7045 = alloca i64
  %t7048 = alloca i64
  %t7049 = alloca i64
  %t7052 = alloca i64
  %t7053 = alloca i64
  %t7056 = alloca i64
  %t7057 = alloca i64
  %t7060 = alloca i64
  %t7061 = alloca i64
  %t7064 = alloca i64
  %t7065 = alloca i64
  %t7068 = alloca i64
  %t7069 = alloca i64
  %t7072 = alloca i64
  %t7073 = alloca i64
  %t7076 = alloca i64
  %t7077 = alloca i64
  %t7080 = alloca i64
  %t7081 = alloca i64
  %t7084 = alloca i64
  %t7085 = alloca i64
  %t7088 = alloca i64
  %t7089 = alloca i64
  %t7092 = alloca i64
  %t7093 = alloca i64
  %t7096 = alloca i64
  %t7097 = alloca i64
  %t7100 = alloca i64
  %t7101 = alloca i64
  %t7104 = alloca i64
  %t7105 = alloca i64
  %t7108 = alloca i64
  %t7109 = alloca i64
  %t7112 = alloca i64
  %t7113 = alloca i64
  %t7116 = alloca i64
  %t7117 = alloca i64
  %t7120 = alloca i64
  %t7121 = alloca i64
  %t7124 = alloca i64
  %t7125 = alloca i64
  %t7128 = alloca i64
  %t7129 = alloca i64
  %t7132 = alloca i64
  store i64 116, ptr %t7045
  %r7046 = load i64, ptr %t7045
  %r7047 = call i64 @rt_err(i64 %r7046)
  store i64 %r7047, ptr %t7048
  store i64 97, ptr %t7049
  %r7050 = load i64, ptr %t7049
  %r7051 = call i64 @rt_err(i64 %r7050)
  store i64 %r7051, ptr %t7052
  store i64 115, ptr %t7053
  %r7054 = load i64, ptr %t7053
  %r7055 = call i64 @rt_err(i64 %r7054)
  store i64 %r7055, ptr %t7056
  store i64 107, ptr %t7057
  %r7058 = load i64, ptr %t7057
  %r7059 = call i64 @rt_err(i64 %r7058)
  store i64 %r7059, ptr %t7060
  store i64 32, ptr %t7061
  %r7062 = load i64, ptr %t7061
  %r7063 = call i64 @rt_err(i64 %r7062)
  store i64 %r7063, ptr %t7064
  store i64 97, ptr %t7065
  %r7066 = load i64, ptr %t7065
  %r7067 = call i64 @rt_err(i64 %r7066)
  store i64 %r7067, ptr %t7068
  store i64 108, ptr %t7069
  %r7070 = load i64, ptr %t7069
  %r7071 = call i64 @rt_err(i64 %r7070)
  store i64 %r7071, ptr %t7072
  store i64 108, ptr %t7073
  %r7074 = load i64, ptr %t7073
  %r7075 = call i64 @rt_err(i64 %r7074)
  store i64 %r7075, ptr %t7076
  store i64 111, ptr %t7077
  %r7078 = load i64, ptr %t7077
  %r7079 = call i64 @rt_err(i64 %r7078)
  store i64 %r7079, ptr %t7080
  store i64 99, ptr %t7081
  %r7082 = load i64, ptr %t7081
  %r7083 = call i64 @rt_err(i64 %r7082)
  store i64 %r7083, ptr %t7084
  store i64 97, ptr %t7085
  %r7086 = load i64, ptr %t7085
  %r7087 = call i64 @rt_err(i64 %r7086)
  store i64 %r7087, ptr %t7088
  store i64 116, ptr %t7089
  %r7090 = load i64, ptr %t7089
  %r7091 = call i64 @rt_err(i64 %r7090)
  store i64 %r7091, ptr %t7092
  store i64 105, ptr %t7093
  %r7094 = load i64, ptr %t7093
  %r7095 = call i64 @rt_err(i64 %r7094)
  store i64 %r7095, ptr %t7096
  store i64 111, ptr %t7097
  %r7098 = load i64, ptr %t7097
  %r7099 = call i64 @rt_err(i64 %r7098)
  store i64 %r7099, ptr %t7100
  store i64 110, ptr %t7101
  %r7102 = load i64, ptr %t7101
  %r7103 = call i64 @rt_err(i64 %r7102)
  store i64 %r7103, ptr %t7104
  store i64 32, ptr %t7105
  %r7106 = load i64, ptr %t7105
  %r7107 = call i64 @rt_err(i64 %r7106)
  store i64 %r7107, ptr %t7108
  store i64 102, ptr %t7109
  %r7110 = load i64, ptr %t7109
  %r7111 = call i64 @rt_err(i64 %r7110)
  store i64 %r7111, ptr %t7112
  store i64 97, ptr %t7113
  %r7114 = load i64, ptr %t7113
  %r7115 = call i64 @rt_err(i64 %r7114)
  store i64 %r7115, ptr %t7116
  store i64 105, ptr %t7117
  %r7118 = load i64, ptr %t7117
  %r7119 = call i64 @rt_err(i64 %r7118)
  store i64 %r7119, ptr %t7120
  store i64 108, ptr %t7121
  %r7122 = load i64, ptr %t7121
  %r7123 = call i64 @rt_err(i64 %r7122)
  store i64 %r7123, ptr %t7124
  store i64 101, ptr %t7125
  %r7126 = load i64, ptr %t7125
  %r7127 = call i64 @rt_err(i64 %r7126)
  store i64 %r7127, ptr %t7128
  store i64 100, ptr %t7129
  %r7130 = load i64, ptr %t7129
  %r7131 = call i64 @rt_err(i64 %r7130)
  store i64 %r7131, ptr %t7132
  ret i64 0
}
define i64 @rt_m_task_input() {
entry:
  %t7133 = alloca i64
  %t7136 = alloca i64
  %t7137 = alloca i64
  %t7140 = alloca i64
  %t7141 = alloca i64
  %t7144 = alloca i64
  %t7145 = alloca i64
  %t7148 = alloca i64
  %t7149 = alloca i64
  %t7152 = alloca i64
  %t7153 = alloca i64
  %t7156 = alloca i64
  %t7157 = alloca i64
  %t7160 = alloca i64
  %t7161 = alloca i64
  %t7164 = alloca i64
  %t7165 = alloca i64
  %t7168 = alloca i64
  %t7169 = alloca i64
  %t7172 = alloca i64
  %t7173 = alloca i64
  %t7176 = alloca i64
  %t7177 = alloca i64
  %t7180 = alloca i64
  %t7181 = alloca i64
  %t7184 = alloca i64
  %t7185 = alloca i64
  %t7188 = alloca i64
  %t7189 = alloca i64
  %t7192 = alloca i64
  %t7193 = alloca i64
  %t7196 = alloca i64
  %t7197 = alloca i64
  %t7200 = alloca i64
  %t7201 = alloca i64
  %t7204 = alloca i64
  %t7205 = alloca i64
  %t7208 = alloca i64
  %t7209 = alloca i64
  %t7212 = alloca i64
  %t7213 = alloca i64
  %t7216 = alloca i64
  %t7217 = alloca i64
  %t7220 = alloca i64
  %t7221 = alloca i64
  %t7224 = alloca i64
  %t7225 = alloca i64
  %t7228 = alloca i64
  %t7229 = alloca i64
  %t7232 = alloca i64
  %t7233 = alloca i64
  %t7236 = alloca i64
  %t7237 = alloca i64
  %t7240 = alloca i64
  %t7241 = alloca i64
  %t7244 = alloca i64
  %t7245 = alloca i64
  %t7248 = alloca i64
  %t7249 = alloca i64
  %t7252 = alloca i64
  %t7253 = alloca i64
  %t7256 = alloca i64
  store i64 116, ptr %t7133
  %r7134 = load i64, ptr %t7133
  %r7135 = call i64 @rt_err(i64 %r7134)
  store i64 %r7135, ptr %t7136
  store i64 97, ptr %t7137
  %r7138 = load i64, ptr %t7137
  %r7139 = call i64 @rt_err(i64 %r7138)
  store i64 %r7139, ptr %t7140
  store i64 115, ptr %t7141
  %r7142 = load i64, ptr %t7141
  %r7143 = call i64 @rt_err(i64 %r7142)
  store i64 %r7143, ptr %t7144
  store i64 107, ptr %t7145
  %r7146 = load i64, ptr %t7145
  %r7147 = call i64 @rt_err(i64 %r7146)
  store i64 %r7147, ptr %t7148
  store i64 32, ptr %t7149
  %r7150 = load i64, ptr %t7149
  %r7151 = call i64 @rt_err(i64 %r7150)
  store i64 %r7151, ptr %t7152
  store i64 97, ptr %t7153
  %r7154 = load i64, ptr %t7153
  %r7155 = call i64 @rt_err(i64 %r7154)
  store i64 %r7155, ptr %t7156
  store i64 114, ptr %t7157
  %r7158 = load i64, ptr %t7157
  %r7159 = call i64 @rt_err(i64 %r7158)
  store i64 %r7159, ptr %t7160
  store i64 103, ptr %t7161
  %r7162 = load i64, ptr %t7161
  %r7163 = call i64 @rt_err(i64 %r7162)
  store i64 %r7163, ptr %t7164
  store i64 117, ptr %t7165
  %r7166 = load i64, ptr %t7165
  %r7167 = call i64 @rt_err(i64 %r7166)
  store i64 %r7167, ptr %t7168
  store i64 109, ptr %t7169
  %r7170 = load i64, ptr %t7169
  %r7171 = call i64 @rt_err(i64 %r7170)
  store i64 %r7171, ptr %t7172
  store i64 101, ptr %t7173
  %r7174 = load i64, ptr %t7173
  %r7175 = call i64 @rt_err(i64 %r7174)
  store i64 %r7175, ptr %t7176
  store i64 110, ptr %t7177
  %r7178 = load i64, ptr %t7177
  %r7179 = call i64 @rt_err(i64 %r7178)
  store i64 %r7179, ptr %t7180
  store i64 116, ptr %t7181
  %r7182 = load i64, ptr %t7181
  %r7183 = call i64 @rt_err(i64 %r7182)
  store i64 %r7183, ptr %t7184
  store i64 32, ptr %t7185
  %r7186 = load i64, ptr %t7185
  %r7187 = call i64 @rt_err(i64 %r7186)
  store i64 %r7187, ptr %t7188
  store i64 97, ptr %t7189
  %r7190 = load i64, ptr %t7189
  %r7191 = call i64 @rt_err(i64 %r7190)
  store i64 %r7191, ptr %t7192
  store i64 108, ptr %t7193
  %r7194 = load i64, ptr %t7193
  %r7195 = call i64 @rt_err(i64 %r7194)
  store i64 %r7195, ptr %t7196
  store i64 108, ptr %t7197
  %r7198 = load i64, ptr %t7197
  %r7199 = call i64 @rt_err(i64 %r7198)
  store i64 %r7199, ptr %t7200
  store i64 111, ptr %t7201
  %r7202 = load i64, ptr %t7201
  %r7203 = call i64 @rt_err(i64 %r7202)
  store i64 %r7203, ptr %t7204
  store i64 99, ptr %t7205
  %r7206 = load i64, ptr %t7205
  %r7207 = call i64 @rt_err(i64 %r7206)
  store i64 %r7207, ptr %t7208
  store i64 97, ptr %t7209
  %r7210 = load i64, ptr %t7209
  %r7211 = call i64 @rt_err(i64 %r7210)
  store i64 %r7211, ptr %t7212
  store i64 116, ptr %t7213
  %r7214 = load i64, ptr %t7213
  %r7215 = call i64 @rt_err(i64 %r7214)
  store i64 %r7215, ptr %t7216
  store i64 105, ptr %t7217
  %r7218 = load i64, ptr %t7217
  %r7219 = call i64 @rt_err(i64 %r7218)
  store i64 %r7219, ptr %t7220
  store i64 111, ptr %t7221
  %r7222 = load i64, ptr %t7221
  %r7223 = call i64 @rt_err(i64 %r7222)
  store i64 %r7223, ptr %t7224
  store i64 110, ptr %t7225
  %r7226 = load i64, ptr %t7225
  %r7227 = call i64 @rt_err(i64 %r7226)
  store i64 %r7227, ptr %t7228
  store i64 32, ptr %t7229
  %r7230 = load i64, ptr %t7229
  %r7231 = call i64 @rt_err(i64 %r7230)
  store i64 %r7231, ptr %t7232
  store i64 102, ptr %t7233
  %r7234 = load i64, ptr %t7233
  %r7235 = call i64 @rt_err(i64 %r7234)
  store i64 %r7235, ptr %t7236
  store i64 97, ptr %t7237
  %r7238 = load i64, ptr %t7237
  %r7239 = call i64 @rt_err(i64 %r7238)
  store i64 %r7239, ptr %t7240
  store i64 105, ptr %t7241
  %r7242 = load i64, ptr %t7241
  %r7243 = call i64 @rt_err(i64 %r7242)
  store i64 %r7243, ptr %t7244
  store i64 108, ptr %t7245
  %r7246 = load i64, ptr %t7245
  %r7247 = call i64 @rt_err(i64 %r7246)
  store i64 %r7247, ptr %t7248
  store i64 101, ptr %t7249
  %r7250 = load i64, ptr %t7249
  %r7251 = call i64 @rt_err(i64 %r7250)
  store i64 %r7251, ptr %t7252
  store i64 100, ptr %t7253
  %r7254 = load i64, ptr %t7253
  %r7255 = call i64 @rt_err(i64 %r7254)
  store i64 %r7255, ptr %t7256
  ret i64 0
}
define i64 @rt_m_task_start() {
entry:
  %t7257 = alloca i64
  %t7260 = alloca i64
  %t7261 = alloca i64
  %t7264 = alloca i64
  %t7265 = alloca i64
  %t7268 = alloca i64
  %t7269 = alloca i64
  %t7272 = alloca i64
  %t7273 = alloca i64
  %t7276 = alloca i64
  %t7277 = alloca i64
  %t7280 = alloca i64
  %t7281 = alloca i64
  %t7284 = alloca i64
  %t7285 = alloca i64
  %t7288 = alloca i64
  %t7289 = alloca i64
  %t7292 = alloca i64
  %t7293 = alloca i64
  %t7296 = alloca i64
  %t7297 = alloca i64
  %t7300 = alloca i64
  %t7301 = alloca i64
  %t7304 = alloca i64
  %t7305 = alloca i64
  %t7308 = alloca i64
  %t7309 = alloca i64
  %t7312 = alloca i64
  %t7313 = alloca i64
  %t7316 = alloca i64
  %t7317 = alloca i64
  %t7320 = alloca i64
  %t7321 = alloca i64
  %t7324 = alloca i64
  %t7325 = alloca i64
  %t7328 = alloca i64
  %t7329 = alloca i64
  %t7332 = alloca i64
  %t7333 = alloca i64
  %t7336 = alloca i64
  %t7337 = alloca i64
  %t7340 = alloca i64
  %t7341 = alloca i64
  %t7344 = alloca i64
  store i64 119, ptr %t7257
  %r7258 = load i64, ptr %t7257
  %r7259 = call i64 @rt_err(i64 %r7258)
  store i64 %r7259, ptr %t7260
  store i64 111, ptr %t7261
  %r7262 = load i64, ptr %t7261
  %r7263 = call i64 @rt_err(i64 %r7262)
  store i64 %r7263, ptr %t7264
  store i64 114, ptr %t7265
  %r7266 = load i64, ptr %t7265
  %r7267 = call i64 @rt_err(i64 %r7266)
  store i64 %r7267, ptr %t7268
  store i64 107, ptr %t7269
  %r7270 = load i64, ptr %t7269
  %r7271 = call i64 @rt_err(i64 %r7270)
  store i64 %r7271, ptr %t7272
  store i64 101, ptr %t7273
  %r7274 = load i64, ptr %t7273
  %r7275 = call i64 @rt_err(i64 %r7274)
  store i64 %r7275, ptr %t7276
  store i64 114, ptr %t7277
  %r7278 = load i64, ptr %t7277
  %r7279 = call i64 @rt_err(i64 %r7278)
  store i64 %r7279, ptr %t7280
  store i64 32, ptr %t7281
  %r7282 = load i64, ptr %t7281
  %r7283 = call i64 @rt_err(i64 %r7282)
  store i64 %r7283, ptr %t7284
  store i64 99, ptr %t7285
  %r7286 = load i64, ptr %t7285
  %r7287 = call i64 @rt_err(i64 %r7286)
  store i64 %r7287, ptr %t7288
  store i64 114, ptr %t7289
  %r7290 = load i64, ptr %t7289
  %r7291 = call i64 @rt_err(i64 %r7290)
  store i64 %r7291, ptr %t7292
  store i64 101, ptr %t7293
  %r7294 = load i64, ptr %t7293
  %r7295 = call i64 @rt_err(i64 %r7294)
  store i64 %r7295, ptr %t7296
  store i64 97, ptr %t7297
  %r7298 = load i64, ptr %t7297
  %r7299 = call i64 @rt_err(i64 %r7298)
  store i64 %r7299, ptr %t7300
  store i64 116, ptr %t7301
  %r7302 = load i64, ptr %t7301
  %r7303 = call i64 @rt_err(i64 %r7302)
  store i64 %r7303, ptr %t7304
  store i64 105, ptr %t7305
  %r7306 = load i64, ptr %t7305
  %r7307 = call i64 @rt_err(i64 %r7306)
  store i64 %r7307, ptr %t7308
  store i64 111, ptr %t7309
  %r7310 = load i64, ptr %t7309
  %r7311 = call i64 @rt_err(i64 %r7310)
  store i64 %r7311, ptr %t7312
  store i64 110, ptr %t7313
  %r7314 = load i64, ptr %t7313
  %r7315 = call i64 @rt_err(i64 %r7314)
  store i64 %r7315, ptr %t7316
  store i64 32, ptr %t7317
  %r7318 = load i64, ptr %t7317
  %r7319 = call i64 @rt_err(i64 %r7318)
  store i64 %r7319, ptr %t7320
  store i64 102, ptr %t7321
  %r7322 = load i64, ptr %t7321
  %r7323 = call i64 @rt_err(i64 %r7322)
  store i64 %r7323, ptr %t7324
  store i64 97, ptr %t7325
  %r7326 = load i64, ptr %t7325
  %r7327 = call i64 @rt_err(i64 %r7326)
  store i64 %r7327, ptr %t7328
  store i64 105, ptr %t7329
  %r7330 = load i64, ptr %t7329
  %r7331 = call i64 @rt_err(i64 %r7330)
  store i64 %r7331, ptr %t7332
  store i64 108, ptr %t7333
  %r7334 = load i64, ptr %t7333
  %r7335 = call i64 @rt_err(i64 %r7334)
  store i64 %r7335, ptr %t7336
  store i64 101, ptr %t7337
  %r7338 = load i64, ptr %t7337
  %r7339 = call i64 @rt_err(i64 %r7338)
  store i64 %r7339, ptr %t7340
  store i64 100, ptr %t7341
  %r7342 = load i64, ptr %t7341
  %r7343 = call i64 @rt_err(i64 %r7342)
  store i64 %r7343, ptr %t7344
  ret i64 0
}
define i64 @rt_m_task_join() {
entry:
  %t7345 = alloca i64
  %t7348 = alloca i64
  %t7349 = alloca i64
  %t7352 = alloca i64
  %t7353 = alloca i64
  %t7356 = alloca i64
  %t7357 = alloca i64
  %t7360 = alloca i64
  %t7361 = alloca i64
  %t7364 = alloca i64
  %t7365 = alloca i64
  %t7368 = alloca i64
  %t7369 = alloca i64
  %t7372 = alloca i64
  %t7373 = alloca i64
  %t7376 = alloca i64
  %t7377 = alloca i64
  %t7380 = alloca i64
  %t7381 = alloca i64
  %t7384 = alloca i64
  %t7385 = alloca i64
  %t7388 = alloca i64
  store i64 106, ptr %t7345
  %r7346 = load i64, ptr %t7345
  %r7347 = call i64 @rt_err(i64 %r7346)
  store i64 %r7347, ptr %t7348
  store i64 111, ptr %t7349
  %r7350 = load i64, ptr %t7349
  %r7351 = call i64 @rt_err(i64 %r7350)
  store i64 %r7351, ptr %t7352
  store i64 105, ptr %t7353
  %r7354 = load i64, ptr %t7353
  %r7355 = call i64 @rt_err(i64 %r7354)
  store i64 %r7355, ptr %t7356
  store i64 110, ptr %t7357
  %r7358 = load i64, ptr %t7357
  %r7359 = call i64 @rt_err(i64 %r7358)
  store i64 %r7359, ptr %t7360
  store i64 32, ptr %t7361
  %r7362 = load i64, ptr %t7361
  %r7363 = call i64 @rt_err(i64 %r7362)
  store i64 %r7363, ptr %t7364
  store i64 102, ptr %t7365
  %r7366 = load i64, ptr %t7365
  %r7367 = call i64 @rt_err(i64 %r7366)
  store i64 %r7367, ptr %t7368
  store i64 97, ptr %t7369
  %r7370 = load i64, ptr %t7369
  %r7371 = call i64 @rt_err(i64 %r7370)
  store i64 %r7371, ptr %t7372
  store i64 105, ptr %t7373
  %r7374 = load i64, ptr %t7373
  %r7375 = call i64 @rt_err(i64 %r7374)
  store i64 %r7375, ptr %t7376
  store i64 108, ptr %t7377
  %r7378 = load i64, ptr %t7377
  %r7379 = call i64 @rt_err(i64 %r7378)
  store i64 %r7379, ptr %t7380
  store i64 101, ptr %t7381
  %r7382 = load i64, ptr %t7381
  %r7383 = call i64 @rt_err(i64 %r7382)
  store i64 %r7383, ptr %t7384
  store i64 100, ptr %t7385
  %r7386 = load i64, ptr %t7385
  %r7387 = call i64 @rt_err(i64 %r7386)
  store i64 %r7387, ptr %t7388
  ret i64 0
}
define i64 @rt_m_sig_alloc() {
entry:
  %t7389 = alloca i64
  %t7392 = alloca i64
  %t7393 = alloca i64
  %t7396 = alloca i64
  %t7397 = alloca i64
  %t7400 = alloca i64
  %t7401 = alloca i64
  %t7404 = alloca i64
  %t7405 = alloca i64
  %t7408 = alloca i64
  %t7409 = alloca i64
  %t7412 = alloca i64
  %t7413 = alloca i64
  %t7416 = alloca i64
  %t7417 = alloca i64
  %t7420 = alloca i64
  %t7421 = alloca i64
  %t7424 = alloca i64
  %t7425 = alloca i64
  %t7428 = alloca i64
  %t7429 = alloca i64
  %t7432 = alloca i64
  %t7433 = alloca i64
  %t7436 = alloca i64
  %t7437 = alloca i64
  %t7440 = alloca i64
  %t7441 = alloca i64
  %t7444 = alloca i64
  %t7445 = alloca i64
  %t7448 = alloca i64
  %t7449 = alloca i64
  %t7452 = alloca i64
  %t7453 = alloca i64
  %t7456 = alloca i64
  %t7457 = alloca i64
  %t7460 = alloca i64
  %t7461 = alloca i64
  %t7464 = alloca i64
  %t7465 = alloca i64
  %t7468 = alloca i64
  %t7469 = alloca i64
  %t7472 = alloca i64
  %t7473 = alloca i64
  %t7476 = alloca i64
  %t7477 = alloca i64
  %t7480 = alloca i64
  %t7481 = alloca i64
  %t7484 = alloca i64
  store i64 115, ptr %t7389
  %r7390 = load i64, ptr %t7389
  %r7391 = call i64 @rt_err(i64 %r7390)
  store i64 %r7391, ptr %t7392
  store i64 105, ptr %t7393
  %r7394 = load i64, ptr %t7393
  %r7395 = call i64 @rt_err(i64 %r7394)
  store i64 %r7395, ptr %t7396
  store i64 103, ptr %t7397
  %r7398 = load i64, ptr %t7397
  %r7399 = call i64 @rt_err(i64 %r7398)
  store i64 %r7399, ptr %t7400
  store i64 110, ptr %t7401
  %r7402 = load i64, ptr %t7401
  %r7403 = call i64 @rt_err(i64 %r7402)
  store i64 %r7403, ptr %t7404
  store i64 97, ptr %t7405
  %r7406 = load i64, ptr %t7405
  %r7407 = call i64 @rt_err(i64 %r7406)
  store i64 %r7407, ptr %t7408
  store i64 108, ptr %t7409
  %r7410 = load i64, ptr %t7409
  %r7411 = call i64 @rt_err(i64 %r7410)
  store i64 %r7411, ptr %t7412
  store i64 32, ptr %t7413
  %r7414 = load i64, ptr %t7413
  %r7415 = call i64 @rt_err(i64 %r7414)
  store i64 %r7415, ptr %t7416
  store i64 97, ptr %t7417
  %r7418 = load i64, ptr %t7417
  %r7419 = call i64 @rt_err(i64 %r7418)
  store i64 %r7419, ptr %t7420
  store i64 108, ptr %t7421
  %r7422 = load i64, ptr %t7421
  %r7423 = call i64 @rt_err(i64 %r7422)
  store i64 %r7423, ptr %t7424
  store i64 108, ptr %t7425
  %r7426 = load i64, ptr %t7425
  %r7427 = call i64 @rt_err(i64 %r7426)
  store i64 %r7427, ptr %t7428
  store i64 111, ptr %t7429
  %r7430 = load i64, ptr %t7429
  %r7431 = call i64 @rt_err(i64 %r7430)
  store i64 %r7431, ptr %t7432
  store i64 99, ptr %t7433
  %r7434 = load i64, ptr %t7433
  %r7435 = call i64 @rt_err(i64 %r7434)
  store i64 %r7435, ptr %t7436
  store i64 97, ptr %t7437
  %r7438 = load i64, ptr %t7437
  %r7439 = call i64 @rt_err(i64 %r7438)
  store i64 %r7439, ptr %t7440
  store i64 116, ptr %t7441
  %r7442 = load i64, ptr %t7441
  %r7443 = call i64 @rt_err(i64 %r7442)
  store i64 %r7443, ptr %t7444
  store i64 105, ptr %t7445
  %r7446 = load i64, ptr %t7445
  %r7447 = call i64 @rt_err(i64 %r7446)
  store i64 %r7447, ptr %t7448
  store i64 111, ptr %t7449
  %r7450 = load i64, ptr %t7449
  %r7451 = call i64 @rt_err(i64 %r7450)
  store i64 %r7451, ptr %t7452
  store i64 110, ptr %t7453
  %r7454 = load i64, ptr %t7453
  %r7455 = call i64 @rt_err(i64 %r7454)
  store i64 %r7455, ptr %t7456
  store i64 32, ptr %t7457
  %r7458 = load i64, ptr %t7457
  %r7459 = call i64 @rt_err(i64 %r7458)
  store i64 %r7459, ptr %t7460
  store i64 102, ptr %t7461
  %r7462 = load i64, ptr %t7461
  %r7463 = call i64 @rt_err(i64 %r7462)
  store i64 %r7463, ptr %t7464
  store i64 97, ptr %t7465
  %r7466 = load i64, ptr %t7465
  %r7467 = call i64 @rt_err(i64 %r7466)
  store i64 %r7467, ptr %t7468
  store i64 105, ptr %t7469
  %r7470 = load i64, ptr %t7469
  %r7471 = call i64 @rt_err(i64 %r7470)
  store i64 %r7471, ptr %t7472
  store i64 108, ptr %t7473
  %r7474 = load i64, ptr %t7473
  %r7475 = call i64 @rt_err(i64 %r7474)
  store i64 %r7475, ptr %t7476
  store i64 101, ptr %t7477
  %r7478 = load i64, ptr %t7477
  %r7479 = call i64 @rt_err(i64 %r7478)
  store i64 %r7479, ptr %t7480
  store i64 100, ptr %t7481
  %r7482 = load i64, ptr %t7481
  %r7483 = call i64 @rt_err(i64 %r7482)
  store i64 %r7483, ptr %t7484
  ret i64 0
}
define i64 @rt_m_sig_wait() {
entry:
  %t7485 = alloca i64
  %t7488 = alloca i64
  %t7489 = alloca i64
  %t7492 = alloca i64
  %t7493 = alloca i64
  %t7496 = alloca i64
  %t7497 = alloca i64
  %t7500 = alloca i64
  %t7501 = alloca i64
  %t7504 = alloca i64
  %t7505 = alloca i64
  %t7508 = alloca i64
  %t7509 = alloca i64
  %t7512 = alloca i64
  %t7513 = alloca i64
  %t7516 = alloca i64
  %t7517 = alloca i64
  %t7520 = alloca i64
  %t7521 = alloca i64
  %t7524 = alloca i64
  %t7525 = alloca i64
  %t7528 = alloca i64
  %t7529 = alloca i64
  %t7532 = alloca i64
  %t7533 = alloca i64
  %t7536 = alloca i64
  %t7537 = alloca i64
  %t7540 = alloca i64
  %t7541 = alloca i64
  %t7544 = alloca i64
  %t7545 = alloca i64
  %t7548 = alloca i64
  %t7549 = alloca i64
  %t7552 = alloca i64
  %t7553 = alloca i64
  %t7556 = alloca i64
  store i64 115, ptr %t7485
  %r7486 = load i64, ptr %t7485
  %r7487 = call i64 @rt_err(i64 %r7486)
  store i64 %r7487, ptr %t7488
  store i64 105, ptr %t7489
  %r7490 = load i64, ptr %t7489
  %r7491 = call i64 @rt_err(i64 %r7490)
  store i64 %r7491, ptr %t7492
  store i64 103, ptr %t7493
  %r7494 = load i64, ptr %t7493
  %r7495 = call i64 @rt_err(i64 %r7494)
  store i64 %r7495, ptr %t7496
  store i64 110, ptr %t7497
  %r7498 = load i64, ptr %t7497
  %r7499 = call i64 @rt_err(i64 %r7498)
  store i64 %r7499, ptr %t7500
  store i64 97, ptr %t7501
  %r7502 = load i64, ptr %t7501
  %r7503 = call i64 @rt_err(i64 %r7502)
  store i64 %r7503, ptr %t7504
  store i64 108, ptr %t7505
  %r7506 = load i64, ptr %t7505
  %r7507 = call i64 @rt_err(i64 %r7506)
  store i64 %r7507, ptr %t7508
  store i64 32, ptr %t7509
  %r7510 = load i64, ptr %t7509
  %r7511 = call i64 @rt_err(i64 %r7510)
  store i64 %r7511, ptr %t7512
  store i64 119, ptr %t7513
  %r7514 = load i64, ptr %t7513
  %r7515 = call i64 @rt_err(i64 %r7514)
  store i64 %r7515, ptr %t7516
  store i64 97, ptr %t7517
  %r7518 = load i64, ptr %t7517
  %r7519 = call i64 @rt_err(i64 %r7518)
  store i64 %r7519, ptr %t7520
  store i64 105, ptr %t7521
  %r7522 = load i64, ptr %t7521
  %r7523 = call i64 @rt_err(i64 %r7522)
  store i64 %r7523, ptr %t7524
  store i64 116, ptr %t7525
  %r7526 = load i64, ptr %t7525
  %r7527 = call i64 @rt_err(i64 %r7526)
  store i64 %r7527, ptr %t7528
  store i64 32, ptr %t7529
  %r7530 = load i64, ptr %t7529
  %r7531 = call i64 @rt_err(i64 %r7530)
  store i64 %r7531, ptr %t7532
  store i64 102, ptr %t7533
  %r7534 = load i64, ptr %t7533
  %r7535 = call i64 @rt_err(i64 %r7534)
  store i64 %r7535, ptr %t7536
  store i64 97, ptr %t7537
  %r7538 = load i64, ptr %t7537
  %r7539 = call i64 @rt_err(i64 %r7538)
  store i64 %r7539, ptr %t7540
  store i64 105, ptr %t7541
  %r7542 = load i64, ptr %t7541
  %r7543 = call i64 @rt_err(i64 %r7542)
  store i64 %r7543, ptr %t7544
  store i64 108, ptr %t7545
  %r7546 = load i64, ptr %t7545
  %r7547 = call i64 @rt_err(i64 %r7546)
  store i64 %r7547, ptr %t7548
  store i64 101, ptr %t7549
  %r7550 = load i64, ptr %t7549
  %r7551 = call i64 @rt_err(i64 %r7550)
  store i64 %r7551, ptr %t7552
  store i64 100, ptr %t7553
  %r7554 = load i64, ptr %t7553
  %r7555 = call i64 @rt_err(i64 %r7554)
  store i64 %r7555, ptr %t7556
  ret i64 0
}
define i64 @rt_m_task_leak() {
entry:
  %t7557 = alloca i64
  %t7560 = alloca i64
  %t7561 = alloca i64
  %t7564 = alloca i64
  %t7565 = alloca i64
  %t7568 = alloca i64
  %t7569 = alloca i64
  %t7572 = alloca i64
  %t7573 = alloca i64
  %t7576 = alloca i64
  %t7577 = alloca i64
  %t7580 = alloca i64
  %t7581 = alloca i64
  %t7584 = alloca i64
  %t7585 = alloca i64
  %t7588 = alloca i64
  %t7589 = alloca i64
  %t7592 = alloca i64
  %t7593 = alloca i64
  %t7596 = alloca i64
  %t7597 = alloca i64
  %t7600 = alloca i64
  %t7601 = alloca i64
  %t7604 = alloca i64
  %t7605 = alloca i64
  %t7608 = alloca i64
  %t7609 = alloca i64
  %t7612 = alloca i64
  %t7613 = alloca i64
  %t7616 = alloca i64
  %t7617 = alloca i64
  %t7620 = alloca i64
  %t7621 = alloca i64
  %t7624 = alloca i64
  %t7625 = alloca i64
  %t7628 = alloca i64
  %t7629 = alloca i64
  %t7632 = alloca i64
  %t7633 = alloca i64
  %t7636 = alloca i64
  %t7637 = alloca i64
  %t7640 = alloca i64
  %t7641 = alloca i64
  %t7644 = alloca i64
  %t7645 = alloca i64
  %t7648 = alloca i64
  %t7649 = alloca i64
  %t7652 = alloca i64
  %t7653 = alloca i64
  %t7656 = alloca i64
  %t7657 = alloca i64
  %t7660 = alloca i64
  %t7661 = alloca i64
  %t7664 = alloca i64
  %t7665 = alloca i64
  %t7668 = alloca i64
  %t7669 = alloca i64
  %t7672 = alloca i64
  %t7673 = alloca i64
  %t7676 = alloca i64
  %t7677 = alloca i64
  %t7680 = alloca i64
  store i64 116, ptr %t7557
  %r7558 = load i64, ptr %t7557
  %r7559 = call i64 @rt_err(i64 %r7558)
  store i64 %r7559, ptr %t7560
  store i64 114, ptr %t7561
  %r7562 = load i64, ptr %t7561
  %r7563 = call i64 @rt_err(i64 %r7562)
  store i64 %r7563, ptr %t7564
  store i64 97, ptr %t7565
  %r7566 = load i64, ptr %t7565
  %r7567 = call i64 @rt_err(i64 %r7566)
  store i64 %r7567, ptr %t7568
  store i64 105, ptr %t7569
  %r7570 = load i64, ptr %t7569
  %r7571 = call i64 @rt_err(i64 %r7570)
  store i64 %r7571, ptr %t7572
  store i64 110, ptr %t7573
  %r7574 = load i64, ptr %t7573
  %r7575 = call i64 @rt_err(i64 %r7574)
  store i64 %r7575, ptr %t7576
  store i64 45, ptr %t7577
  %r7578 = load i64, ptr %t7577
  %r7579 = call i64 @rt_err(i64 %r7578)
  store i64 %r7579, ptr %t7580
  store i64 115, ptr %t7581
  %r7582 = load i64, ptr %t7581
  %r7583 = call i64 @rt_err(i64 %r7582)
  store i64 %r7583, ptr %t7584
  store i64 116, ptr %t7585
  %r7586 = load i64, ptr %t7585
  %r7587 = call i64 @rt_err(i64 %r7586)
  store i64 %r7587, ptr %t7588
  store i64 97, ptr %t7589
  %r7590 = load i64, ptr %t7589
  %r7591 = call i64 @rt_err(i64 %r7590)
  store i64 %r7591, ptr %t7592
  store i64 116, ptr %t7593
  %r7594 = load i64, ptr %t7593
  %r7595 = call i64 @rt_err(i64 %r7594)
  store i64 %r7595, ptr %t7596
  store i64 115, ptr %t7597
  %r7598 = load i64, ptr %t7597
  %r7599 = call i64 @rt_err(i64 %r7598)
  store i64 %r7599, ptr %t7600
  store i64 58, ptr %t7601
  %r7602 = load i64, ptr %t7601
  %r7603 = call i64 @rt_err(i64 %r7602)
  store i64 %r7603, ptr %t7604
  store i64 32, ptr %t7605
  %r7606 = load i64, ptr %t7605
  %r7607 = call i64 @rt_err(i64 %r7606)
  store i64 %r7607, ptr %t7608
  store i64 116, ptr %t7609
  %r7610 = load i64, ptr %t7609
  %r7611 = call i64 @rt_err(i64 %r7610)
  store i64 %r7611, ptr %t7612
  store i64 97, ptr %t7613
  %r7614 = load i64, ptr %t7613
  %r7615 = call i64 @rt_err(i64 %r7614)
  store i64 %r7615, ptr %t7616
  store i64 115, ptr %t7617
  %r7618 = load i64, ptr %t7617
  %r7619 = call i64 @rt_err(i64 %r7618)
  store i64 %r7619, ptr %t7620
  store i64 107, ptr %t7621
  %r7622 = load i64, ptr %t7621
  %r7623 = call i64 @rt_err(i64 %r7622)
  store i64 %r7623, ptr %t7624
  store i64 32, ptr %t7625
  %r7626 = load i64, ptr %t7625
  %r7627 = call i64 @rt_err(i64 %r7626)
  store i64 %r7627, ptr %t7628
  store i64 108, ptr %t7629
  %r7630 = load i64, ptr %t7629
  %r7631 = call i64 @rt_err(i64 %r7630)
  store i64 %r7631, ptr %t7632
  store i64 101, ptr %t7633
  %r7634 = load i64, ptr %t7633
  %r7635 = call i64 @rt_err(i64 %r7634)
  store i64 %r7635, ptr %t7636
  store i64 97, ptr %t7637
  %r7638 = load i64, ptr %t7637
  %r7639 = call i64 @rt_err(i64 %r7638)
  store i64 %r7639, ptr %t7640
  store i64 107, ptr %t7641
  %r7642 = load i64, ptr %t7641
  %r7643 = call i64 @rt_err(i64 %r7642)
  store i64 %r7643, ptr %t7644
  store i64 32, ptr %t7645
  %r7646 = load i64, ptr %t7645
  %r7647 = call i64 @rt_err(i64 %r7646)
  store i64 %r7647, ptr %t7648
  store i64 115, ptr %t7649
  %r7650 = load i64, ptr %t7649
  %r7651 = call i64 @rt_err(i64 %r7650)
  store i64 %r7651, ptr %t7652
  store i64 116, ptr %t7653
  %r7654 = load i64, ptr %t7653
  %r7655 = call i64 @rt_err(i64 %r7654)
  store i64 %r7655, ptr %t7656
  store i64 114, ptr %t7657
  %r7658 = load i64, ptr %t7657
  %r7659 = call i64 @rt_err(i64 %r7658)
  store i64 %r7659, ptr %t7660
  store i64 105, ptr %t7661
  %r7662 = load i64, ptr %t7661
  %r7663 = call i64 @rt_err(i64 %r7662)
  store i64 %r7663, ptr %t7664
  store i64 110, ptr %t7665
  %r7666 = load i64, ptr %t7665
  %r7667 = call i64 @rt_err(i64 %r7666)
  store i64 %r7667, ptr %t7668
  store i64 103, ptr %t7669
  %r7670 = load i64, ptr %t7669
  %r7671 = call i64 @rt_err(i64 %r7670)
  store i64 %r7671, ptr %t7672
  store i64 115, ptr %t7673
  %r7674 = load i64, ptr %t7673
  %r7675 = call i64 @rt_err(i64 %r7674)
  store i64 %r7675, ptr %t7676
  store i64 61, ptr %t7677
  %r7678 = load i64, ptr %t7677
  %r7679 = call i64 @rt_err(i64 %r7678)
  store i64 %r7679, ptr %t7680
  ret i64 0
}
define i64 @rt_task_fail() {
entry:
  %t7682 = alloca i64
  %r7681 = call i64 @rt_die()
  store i64 %r7681, ptr %t7682
  %r7683 = load i64, ptr %t7682
  ret i64 %r7683
}
define i64 @rt_shared(i64 %a177) {
entry:
  %t7684 = alloca i64
  %t7686 = alloca i64
  %t7688 = alloca i64
  %t7690 = alloca i64
  %t7693 = alloca i64
  %t7696 = alloca i64
  %t7699 = alloca i64
  store i64 %a177, ptr %t7684
  %r7685 = call i64 @tr_shared()
  store i64 %r7685, ptr %t7686
  %r7687 = load i64, ptr %t7686
  store i64 %r7687, ptr %t7688
  %r7689 = load i64, ptr %t7688
  store i64 %r7689, ptr %t7690
  %r7691 = load i64, ptr %t7690
  %r7692 = load i64, ptr %t7684
  store i64 %r7692, ptr %t7693
  %r7694 = load i64, ptr %t7693
  %r7695 = call i64 @rt_at(i64 %r7691,i64 %r7694)
  store i64 %r7695, ptr %t7696
  %r7697 = load i64, ptr %t7696
  %r7698 = call i64 @rt_peek(i64 %r7697)
  store i64 %r7698, ptr %t7699
  %r7700 = load i64, ptr %t7699
  ret i64 %r7700
}
define i64 @rt_set_shared(i64 %a178,i64 %a179) {
entry:
  %t7701 = alloca i64
  %t7702 = alloca i64
  %t7704 = alloca i64
  %t7706 = alloca i64
  %t7708 = alloca i64
  %t7711 = alloca i64
  %t7714 = alloca i64
  %t7717 = alloca i64
  %t7720 = alloca i64
  store i64 %a178, ptr %t7701
  store i64 %a179, ptr %t7702
  %r7703 = call i64 @tr_shared()
  store i64 %r7703, ptr %t7704
  %r7705 = load i64, ptr %t7704
  store i64 %r7705, ptr %t7706
  %r7707 = load i64, ptr %t7706
  store i64 %r7707, ptr %t7708
  %r7709 = load i64, ptr %t7708
  %r7710 = load i64, ptr %t7701
  store i64 %r7710, ptr %t7711
  %r7712 = load i64, ptr %t7711
  %r7713 = call i64 @rt_at(i64 %r7709,i64 %r7712)
  store i64 %r7713, ptr %t7714
  %r7715 = load i64, ptr %t7714
  %r7716 = load i64, ptr %t7702
  store i64 %r7716, ptr %t7717
  %r7718 = load i64, ptr %t7717
  %r7719 = call i64 @rt_poke(i64 %r7715,i64 %r7718)
  store i64 %r7719, ptr %t7720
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
  %t7721 = alloca i64
  %t7724 = alloca i64
  %t7725 = alloca i64
  %t7730 = alloca i64
  %t7737 = alloca i64
  %t7739 = alloca i64
  %t7742 = alloca i64
  %t7733 = alloca i64
  store i64 2, ptr %t7721
  %r7722 = load i64, ptr %t7721
  %r7723 = call i64 @rt_shared(i64 %r7722)
  store i64 %r7723, ptr %t7724
  store i64 0, ptr %t7725
  %r7726 = load i64, ptr %t7724
  %r7727 = load i64, ptr %t7725
  %r7728 = icmp eq i64 %r7726, %r7727
  %r7729 = zext i1 %r7728 to i64
  store i64 %r7729, ptr %t7730
  %r7731 = load i64, ptr %t7730
  %r7732 = icmp ne i64 %r7731, 0
  store i64 zeroinitializer, ptr %t7733
  br i1 %r7732, label %L7734, label %L7736
L7734:
  call void @tr_sync_init()
  store i64 2, ptr %t7737
  %r7738 = load i64, ptr %t7737
  store i64 1, ptr %t7739
  %r7740 = load i64, ptr %t7739
  %r7741 = call i64 @rt_set_shared(i64 %r7738,i64 %r7740)
  store i64 %r7741, ptr %t7742
  store i64 0, ptr %t7733
  br label %L7736
L7736:
  %r7743 = load i64, ptr %t7733
  ret i64 %r7743
}
define i64 @rt_task_spawn(i64 %a180,i64 %a181,i64 %a182) {
entry:
  %t7744 = alloca i64
  %t7745 = alloca i64
  %t7746 = alloca i64
  %t7748 = alloca i64
  %t7749 = alloca i64
  %t7754 = alloca i64
  %t7756 = alloca i64
  %t7762 = alloca i64
  %t7763 = alloca i64
  %t7768 = alloca i64
  %t7771 = alloca i64
  %t7777 = alloca i64
  %t7778 = alloca i64
  %t7783 = alloca i64
  %t7785 = alloca i64
  %t7791 = alloca i64
  %t7792 = alloca i64
  %t7797 = alloca i64
  %t7807 = alloca i64
  %t7809 = alloca i64
  %t7811 = alloca i64
  %t7802 = alloca i64
  %t7815 = alloca i64
  %t7816 = alloca i64
  %t7820 = alloca i64
  %t7822 = alloca i64
  %t7824 = alloca i64
  %t7825 = alloca i64
  %t7830 = alloca i64
  %t7838 = alloca i64
  %t7840 = alloca i64
  %t7842 = alloca i64
  %t7833 = alloca i64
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
  %t7872 = alloca i64
  %t7875 = alloca i64
  %t7877 = alloca i64
  %t7878 = alloca i64
  %t7882 = alloca i64
  %t7884 = alloca i64
  %t7887 = alloca i64
  %t7889 = alloca i64
  %t7890 = alloca i64
  %t7894 = alloca i64
  %t7897 = alloca i64
  %t7900 = alloca i64
  %t7902 = alloca i64
  %t7903 = alloca i64
  %t7908 = alloca i64
  %t7916 = alloca i64
  %t7917 = alloca i64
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
  %t7958 = alloca i64
  %t7962 = alloca i64
  %t7968 = alloca i64
  %t7970 = alloca i64
  %t7971 = alloca i64
  %t7975 = alloca i64
  %t7978 = alloca i64
  %t7981 = alloca i64
  %t7911 = alloca i64
  %t7983 = alloca i64
  %t7986 = alloca i64
  %t7991 = alloca i64
  %t7993 = alloca i64
  %t7995 = alloca i64
  %t7996 = alloca i64
  %t8001 = alloca i64
  %t8009 = alloca i64
  %t8011 = alloca i64
  %t8013 = alloca i64
  %t8004 = alloca i64
  %t8017 = alloca i64
  %t8020 = alloca i64
  %t8023 = alloca i64
  %t8025 = alloca i64
  store i64 %a180, ptr %t7744
  store i64 %a181, ptr %t7745
  store i64 %a182, ptr %t7746
  %r7747 = load i64, ptr %t7746
  store i64 %r7747, ptr %t7748
  store i64 0, ptr %t7749
  %r7750 = load i64, ptr %t7748
  %r7751 = load i64, ptr %t7749
  %r7752 = icmp slt i64 %r7750, %r7751
  %r7753 = zext i1 %r7752 to i64
  store i64 %r7753, ptr %t7754
  %r7755 = load i64, ptr %t7754
  store i64 %r7755, ptr %t7756
  %r7757 = load i64, ptr %t7756
  %r7758 = icmp ne i64 %r7757, 0
  br i1 %r7758, label %L7760, label %L7759
L7759:
  %r7761 = load i64, ptr %t7746
  store i64 %r7761, ptr %t7762
  store i64 64, ptr %t7763
  %r7764 = load i64, ptr %t7762
  %r7765 = load i64, ptr %t7763
  %r7766 = icmp sgt i64 %r7764, %r7765
  %r7767 = zext i1 %r7766 to i64
  store i64 %r7767, ptr %t7768
  %r7769 = load i64, ptr %t7768
  store i64 %r7769, ptr %t7756
  br label %L7760
L7760:
  %r7770 = load i64, ptr %t7756
  store i64 %r7770, ptr %t7771
  %r7772 = load i64, ptr %t7771
  %r7773 = icmp ne i64 %r7772, 0
  br i1 %r7773, label %L7775, label %L7774
L7774:
  %r7776 = load i64, ptr %t7746
  store i64 %r7776, ptr %t7777
  store i64 0, ptr %t7778
  %r7779 = load i64, ptr %t7777
  %r7780 = load i64, ptr %t7778
  %r7781 = icmp sgt i64 %r7779, %r7780
  %r7782 = zext i1 %r7781 to i64
  store i64 %r7782, ptr %t7783
  %r7784 = load i64, ptr %t7783
  store i64 %r7784, ptr %t7785
  %r7786 = load i64, ptr %t7785
  %r7787 = icmp ne i64 %r7786, 0
  br i1 %r7787, label %L7788, label %L7789
L7788:
  %r7790 = load i64, ptr %t7745
  store i64 %r7790, ptr %t7791
  store i64 0, ptr %t7792
  %r7793 = load i64, ptr %t7791
  %r7794 = load i64, ptr %t7792
  %r7795 = icmp eq i64 %r7793, %r7794
  %r7796 = zext i1 %r7795 to i64
  store i64 %r7796, ptr %t7797
  %r7798 = load i64, ptr %t7797
  store i64 %r7798, ptr %t7785
  br label %L7789
L7789:
  %r7799 = load i64, ptr %t7785
  store i64 %r7799, ptr %t7771
  br label %L7775
L7775:
  %r7800 = load i64, ptr %t7771
  %r7801 = icmp ne i64 %r7800, 0
  store i64 zeroinitializer, ptr %t7802
  br i1 %r7801, label %L7803, label %L7805
L7803:
  %r7806 = call i64 @rt_m_prefix()
  store i64 %r7806, ptr %t7807
  %r7808 = call i64 @rt_m_task_args()
  store i64 %r7808, ptr %t7809
  %r7810 = call i64 @rt_task_fail()
  store i64 %r7810, ptr %t7811
  %r7812 = load i64, ptr %t7811
  ret i64 %r7812
L7813:
  store i64 0, ptr %t7802
  br label %L7805
L7805:
  %r7814 = call i64 @rt_task_ready()
  store i64 %r7814, ptr %t7815
  store i64 40, ptr %t7816
  %r7817 = load i64, ptr %t7816
  %r7818 = load i64, ptr %t7816
  %r7819 = call i64 @malloc(i64 %r7818)
  store i64 %r7819, ptr %t7820
  %r7821 = load i64, ptr %t7820
  store i64 %r7821, ptr %t7822
  %r7823 = load i64, ptr %t7822
  store i64 %r7823, ptr %t7824
  store i64 0, ptr %t7825
  %r7826 = load i64, ptr %t7824
  %r7827 = load i64, ptr %t7825
  %r7828 = icmp eq i64 %r7826, %r7827
  %r7829 = zext i1 %r7828 to i64
  store i64 %r7829, ptr %t7830
  %r7831 = load i64, ptr %t7830
  %r7832 = icmp ne i64 %r7831, 0
  store i64 zeroinitializer, ptr %t7833
  br i1 %r7832, label %L7834, label %L7836
L7834:
  %r7837 = call i64 @rt_m_prefix()
  store i64 %r7837, ptr %t7838
  %r7839 = call i64 @rt_m_task_alloc()
  store i64 %r7839, ptr %t7840
  %r7841 = call i64 @rt_task_fail()
  store i64 %r7841, ptr %t7842
  %r7843 = load i64, ptr %t7842
  ret i64 %r7843
L7844:
  store i64 0, ptr %t7833
  br label %L7836
L7836:
  %r7845 = load i64, ptr %t7822
  store i64 %r7845, ptr %t7846
  %r7847 = load i64, ptr %t7846
  store i64 0, ptr %t7848
  %r7849 = load i64, ptr %t7848
  %r7850 = call i64 @rt_poke(i64 %r7847,i64 %r7849)
  store i64 %r7850, ptr %t7851
  %r7852 = load i64, ptr %t7822
  store i64 %r7852, ptr %t7853
  store i64 8, ptr %t7854
  %r7855 = load i64, ptr %t7853
  %r7856 = load i64, ptr %t7854
  %r7857 = call i64 @rt_wadd(i64 %r7855, i64 %r7856, i64 7)
  store i64 %r7857, ptr %t7858
  %r7859 = load i64, ptr %t7858
  store i64 0, ptr %t7860
  %r7861 = load i64, ptr %t7860
  %r7862 = call i64 @rt_poke(i64 %r7859,i64 %r7861)
  store i64 %r7862, ptr %t7863
  %r7864 = load i64, ptr %t7822
  store i64 %r7864, ptr %t7865
  store i64 16, ptr %t7866
  %r7867 = load i64, ptr %t7865
  %r7868 = load i64, ptr %t7866
  %r7869 = call i64 @rt_wadd(i64 %r7867, i64 %r7868, i64 7)
  store i64 %r7869, ptr %t7870
  %r7871 = load i64, ptr %t7870
  store i64 0, ptr %t7872
  %r7873 = load i64, ptr %t7872
  %r7874 = call i64 @rt_poke(i64 %r7871,i64 %r7873)
  store i64 %r7874, ptr %t7875
  %r7876 = load i64, ptr %t7822
  store i64 %r7876, ptr %t7877
  store i64 24, ptr %t7878
  %r7879 = load i64, ptr %t7877
  %r7880 = load i64, ptr %t7878
  %r7881 = call i64 @rt_wadd(i64 %r7879, i64 %r7880, i64 7)
  store i64 %r7881, ptr %t7882
  %r7883 = load i64, ptr %t7882
  store i64 0, ptr %t7884
  %r7885 = load i64, ptr %t7884
  %r7886 = call i64 @rt_poke(i64 %r7883,i64 %r7885)
  store i64 %r7886, ptr %t7887
  %r7888 = load i64, ptr %t7822
  store i64 %r7888, ptr %t7889
  store i64 32, ptr %t7890
  %r7891 = load i64, ptr %t7889
  %r7892 = load i64, ptr %t7890
  %r7893 = call i64 @rt_wadd(i64 %r7891, i64 %r7892, i64 7)
  store i64 %r7893, ptr %t7894
  %r7895 = load i64, ptr %t7894
  %r7896 = load i64, ptr %t7746
  store i64 %r7896, ptr %t7897
  %r7898 = load i64, ptr %t7897
  %r7899 = call i64 @rt_poke(i64 %r7895,i64 %r7898)
  store i64 %r7899, ptr %t7900
  %r7901 = load i64, ptr %t7746
  store i64 %r7901, ptr %t7902
  store i64 0, ptr %t7903
  %r7904 = load i64, ptr %t7902
  %r7905 = load i64, ptr %t7903
  %r7906 = icmp sgt i64 %r7904, %r7905
  %r7907 = zext i1 %r7906 to i64
  store i64 %r7907, ptr %t7908
  %r7909 = load i64, ptr %t7908
  %r7910 = icmp ne i64 %r7909, 0
  store i64 zeroinitializer, ptr %t7911
  br i1 %r7910, label %L7912, label %L7914
L7912:
  %r7915 = load i64, ptr %t7746
  store i64 %r7915, ptr %t7916
  store i64 8, ptr %t7917
  %r7918 = load i64, ptr %t7916
  %r7919 = load i64, ptr %t7917
  %r7920 = call i64 @rt_wmul(i64 %r7918, i64 %r7919, i64 7)
  store i64 %r7920, ptr %t7921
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
  %r7944 = call i64 @rt_m_task_input()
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
  %r7953 = load i64, ptr %t7745
  store i64 %r7953, ptr %t7954
  %r7955 = load i64, ptr %t7954
  %r7956 = load i64, ptr %t7746
  store i64 %r7956, ptr %t7957
  store i64 8, ptr %t7958
  %r7959 = load i64, ptr %t7957
  %r7960 = load i64, ptr %t7958
  %r7961 = call i64 @rt_wmul(i64 %r7959, i64 %r7960, i64 7)
  store i64 %r7961, ptr %t7962
  %r7963 = load i64, ptr %t7962
  %r7964 = load i64, ptr %t7951
  %r7965 = load i64, ptr %t7954
  %r7966 = load i64, ptr %t7962
  %r7967 = call i64 @memcpy(i64 %r7964, i64 %r7965, i64 %r7966)
  store i64 %r7967, ptr %t7968
  %r7969 = load i64, ptr %t7822
  store i64 %r7969, ptr %t7970
  store i64 8, ptr %t7971
  %r7972 = load i64, ptr %t7970
  %r7973 = load i64, ptr %t7971
  %r7974 = call i64 @rt_wadd(i64 %r7972, i64 %r7973, i64 7)
  store i64 %r7974, ptr %t7975
  %r7976 = load i64, ptr %t7975
  %r7977 = load i64, ptr %t7927
  store i64 %r7977, ptr %t7978
  %r7979 = load i64, ptr %t7978
  %r7980 = call i64 @rt_poke(i64 %r7976,i64 %r7979)
  store i64 %r7980, ptr %t7981
  store i64 0, ptr %t7911
  br label %L7914
L7914:
  %r7982 = load i64, ptr %t7744
  store i64 %r7982, ptr %t7983
  %r7984 = load i64, ptr %t7983
  %r7985 = load i64, ptr %t7822
  store i64 %r7985, ptr %t7986
  %r7987 = load i64, ptr %t7986
  %r7988 = load i64, ptr %t7983
  %r7989 = load i64, ptr %t7986
  %r7990 = call i64 @tr_thread_start(i64 %r7988, i64 %r7989)
  store i64 %r7990, ptr %t7991
  %r7992 = load i64, ptr %t7991
  store i64 %r7992, ptr %t7993
  %r7994 = load i64, ptr %t7993
  store i64 %r7994, ptr %t7995
  store i64 0, ptr %t7996
  %r7997 = load i64, ptr %t7995
  %r7998 = load i64, ptr %t7996
  %r7999 = icmp eq i64 %r7997, %r7998
  %r8000 = zext i1 %r7999 to i64
  store i64 %r8000, ptr %t8001
  %r8002 = load i64, ptr %t8001
  %r8003 = icmp ne i64 %r8002, 0
  store i64 zeroinitializer, ptr %t8004
  br i1 %r8003, label %L8005, label %L8007
L8005:
  %r8008 = call i64 @rt_m_prefix()
  store i64 %r8008, ptr %t8009
  %r8010 = call i64 @rt_m_task_start()
  store i64 %r8010, ptr %t8011
  %r8012 = call i64 @rt_task_fail()
  store i64 %r8012, ptr %t8013
  %r8014 = load i64, ptr %t8013
  ret i64 %r8014
L8015:
  store i64 0, ptr %t8004
  br label %L8007
L8007:
  %r8016 = load i64, ptr %t7822
  store i64 %r8016, ptr %t8017
  %r8018 = load i64, ptr %t8017
  %r8019 = load i64, ptr %t7993
  store i64 %r8019, ptr %t8020
  %r8021 = load i64, ptr %t8020
  %r8022 = call i64 @rt_poke(i64 %r8018,i64 %r8021)
  store i64 %r8022, ptr %t8023
  %r8024 = load i64, ptr %t7822
  store i64 %r8024, ptr %t8025
  %r8026 = load i64, ptr %t8025
  ret i64 %r8026
}
define i64 @rt_task_join(i64 %a183) {
entry:
  %t8027 = alloca i64
  %t8029 = alloca i64
  %t8032 = alloca i64
  %t8036 = alloca i64
  %t8038 = alloca i64
  %t8040 = alloca i64
  %t8041 = alloca i64
  %t8046 = alloca i64
  %t8054 = alloca i64
  %t8056 = alloca i64
  %t8058 = alloca i64
  %t8049 = alloca i64
  %t8062 = alloca i64
  %t8063 = alloca i64
  %t8067 = alloca i64
  %t8070 = alloca i64
  %t8072 = alloca i64
  %t8074 = alloca i64
  %t8075 = alloca i64
  %t8079 = alloca i64
  %t8082 = alloca i64
  %t8083 = alloca i64
  %t8088 = alloca i64
  %t8096 = alloca i64
  %t8097 = alloca i64
  %t8101 = alloca i64
  %t8104 = alloca i64
  %t8091 = alloca i64
  %t8108 = alloca i64
  %t8112 = alloca i64
  store i64 %a183, ptr %t8027
  %r8028 = load i64, ptr %t8027
  store i64 %r8028, ptr %t8029
  %r8030 = load i64, ptr %t8029
  %r8031 = call i64 @rt_peek(i64 %r8030)
  store i64 %r8031, ptr %t8032
  %r8033 = load i64, ptr %t8032
  %r8034 = load i64, ptr %t8032
  %r8035 = call i64 @tr_thread_join(i64 %r8034)
  store i64 %r8035, ptr %t8036
  %r8037 = load i64, ptr %t8036
  store i64 %r8037, ptr %t8038
  %r8039 = load i64, ptr %t8038
  store i64 %r8039, ptr %t8040
  store i64 0, ptr %t8041
  %r8042 = load i64, ptr %t8040
  %r8043 = load i64, ptr %t8041
  %r8044 = icmp eq i64 %r8042, %r8043
  %r8045 = zext i1 %r8044 to i64
  store i64 %r8045, ptr %t8046
  %r8047 = load i64, ptr %t8046
  %r8048 = icmp ne i64 %r8047, 0
  store i64 zeroinitializer, ptr %t8049
  br i1 %r8048, label %L8050, label %L8052
L8050:
  %r8053 = call i64 @rt_m_prefix()
  store i64 %r8053, ptr %t8054
  %r8055 = call i64 @rt_m_task_join()
  store i64 %r8055, ptr %t8056
  %r8057 = call i64 @rt_task_fail()
  store i64 %r8057, ptr %t8058
  %r8059 = load i64, ptr %t8058
  ret i64 %r8059
L8060:
  store i64 0, ptr %t8049
  br label %L8052
L8052:
  %r8061 = load i64, ptr %t8027
  store i64 %r8061, ptr %t8062
  store i64 16, ptr %t8063
  %r8064 = load i64, ptr %t8062
  %r8065 = load i64, ptr %t8063
  %r8066 = call i64 @rt_wadd(i64 %r8064, i64 %r8065, i64 7)
  store i64 %r8066, ptr %t8067
  %r8068 = load i64, ptr %t8067
  %r8069 = call i64 @rt_peek(i64 %r8068)
  store i64 %r8069, ptr %t8070
  %r8071 = load i64, ptr %t8070
  store i64 %r8071, ptr %t8072
  %r8073 = load i64, ptr %t8027
  store i64 %r8073, ptr %t8074
  store i64 8, ptr %t8075
  %r8076 = load i64, ptr %t8074
  %r8077 = load i64, ptr %t8075
  %r8078 = call i64 @rt_wadd(i64 %r8076, i64 %r8077, i64 7)
  store i64 %r8078, ptr %t8079
  %r8080 = load i64, ptr %t8079
  %r8081 = call i64 @rt_peek(i64 %r8080)
  store i64 %r8081, ptr %t8082
  store i64 0, ptr %t8083
  %r8084 = load i64, ptr %t8082
  %r8085 = load i64, ptr %t8083
  %r8086 = icmp ne i64 %r8084, %r8085
  %r8087 = zext i1 %r8086 to i64
  store i64 %r8087, ptr %t8088
  %r8089 = load i64, ptr %t8088
  %r8090 = icmp ne i64 %r8089, 0
  store i64 zeroinitializer, ptr %t8091
  br i1 %r8090, label %L8092, label %L8094
L8092:
  %r8095 = load i64, ptr %t8027
  store i64 %r8095, ptr %t8096
  store i64 8, ptr %t8097
  %r8098 = load i64, ptr %t8096
  %r8099 = load i64, ptr %t8097
  %r8100 = call i64 @rt_wadd(i64 %r8098, i64 %r8099, i64 7)
  store i64 %r8100, ptr %t8101
  %r8102 = load i64, ptr %t8101
  %r8103 = call i64 @rt_peek(i64 %r8102)
  store i64 %r8103, ptr %t8104
  %r8105 = load i64, ptr %t8104
  %r8106 = load i64, ptr %t8104
  call void @free(i64 %r8106)
  store i64 0, ptr %t8091
  br label %L8094
L8094:
  %r8107 = load i64, ptr %t8027
  store i64 %r8107, ptr %t8108
  %r8109 = load i64, ptr %t8108
  %r8110 = load i64, ptr %t8108
  call void @free(i64 %r8110)
  %r8111 = load i64, ptr %t8072
  store i64 %r8111, ptr %t8112
  %r8113 = load i64, ptr %t8112
  ret i64 %r8113
}
define i64 @rt_task_cancel(i64 %a184) {
entry:
  %t8114 = alloca i64
  %t8116 = alloca i64
  %t8118 = alloca i64
  %t8119 = alloca i64
  %t8123 = alloca i64
  %t8125 = alloca i64
  %t8128 = alloca i64
  %t8130 = alloca i64
  %t8132 = alloca i64
  %t8135 = alloca i64
  %t8136 = alloca i64
  store i64 %a184, ptr %t8114
  %r8115 = call i64 @rt_lock()
  store i64 %r8115, ptr %t8116
  %r8117 = load i64, ptr %t8114
  store i64 %r8117, ptr %t8118
  store i64 24, ptr %t8119
  %r8120 = load i64, ptr %t8118
  %r8121 = load i64, ptr %t8119
  %r8122 = call i64 @rt_wadd(i64 %r8120, i64 %r8121, i64 7)
  store i64 %r8122, ptr %t8123
  %r8124 = load i64, ptr %t8123
  store i64 1, ptr %t8125
  %r8126 = load i64, ptr %t8125
  %r8127 = call i64 @rt_poke(i64 %r8124,i64 %r8126)
  store i64 %r8127, ptr %t8128
  %r8129 = call i64 @rt_unlock()
  store i64 %r8129, ptr %t8130
  %r8131 = load i64, ptr %t8114
  store i64 %r8131, ptr %t8132
  %r8133 = load i64, ptr %t8132
  %r8134 = call i64 @rt_task_join(i64 %r8133)
  store i64 %r8134, ptr %t8135
  store i64 0, ptr %t8136
  %r8137 = load i64, ptr %t8136
  ret i64 %r8137
}
define i64 @rt_task_cancelled() {
entry:
  %t8138 = alloca i64
  %t8141 = alloca i64
  %t8143 = alloca i64
  %t8145 = alloca i64
  %t8146 = alloca i64
  %t8151 = alloca i64
  %t8158 = alloca i64
  %t8154 = alloca i64
  %t8162 = alloca i64
  %t8164 = alloca i64
  %t8165 = alloca i64
  %t8169 = alloca i64
  %t8172 = alloca i64
  %t8174 = alloca i64
  %t8176 = alloca i64
  %t8178 = alloca i64
  %t8179 = alloca i64
  %t8184 = alloca i64
  %t8191 = alloca i64
  %t8187 = alloca i64
  %t8194 = alloca i64
  store i64 14, ptr %t8138
  %r8139 = load i64, ptr %t8138
  %r8140 = call i64 @rt_st(i64 %r8139)
  store i64 %r8140, ptr %t8141
  %r8142 = load i64, ptr %t8141
  store i64 %r8142, ptr %t8143
  %r8144 = load i64, ptr %t8143
  store i64 %r8144, ptr %t8145
  store i64 0, ptr %t8146
  %r8147 = load i64, ptr %t8145
  %r8148 = load i64, ptr %t8146
  %r8149 = icmp eq i64 %r8147, %r8148
  %r8150 = zext i1 %r8149 to i64
  store i64 %r8150, ptr %t8151
  %r8152 = load i64, ptr %t8151
  %r8153 = icmp ne i64 %r8152, 0
  store i64 zeroinitializer, ptr %t8154
  br i1 %r8153, label %L8155, label %L8157
L8155:
  store i64 0, ptr %t8158
  %r8159 = load i64, ptr %t8158
  ret i64 %r8159
L8160:
  store i64 0, ptr %t8154
  br label %L8157
L8157:
  %r8161 = call i64 @rt_lock()
  store i64 %r8161, ptr %t8162
  %r8163 = load i64, ptr %t8143
  store i64 %r8163, ptr %t8164
  store i64 24, ptr %t8165
  %r8166 = load i64, ptr %t8164
  %r8167 = load i64, ptr %t8165
  %r8168 = call i64 @rt_wadd(i64 %r8166, i64 %r8167, i64 7)
  store i64 %r8168, ptr %t8169
  %r8170 = load i64, ptr %t8169
  %r8171 = call i64 @rt_peek(i64 %r8170)
  store i64 %r8171, ptr %t8172
  %r8173 = load i64, ptr %t8172
  store i64 %r8173, ptr %t8174
  %r8175 = call i64 @rt_unlock()
  store i64 %r8175, ptr %t8176
  %r8177 = load i64, ptr %t8174
  store i64 %r8177, ptr %t8178
  store i64 0, ptr %t8179
  %r8180 = load i64, ptr %t8178
  %r8181 = load i64, ptr %t8179
  %r8182 = icmp ne i64 %r8180, %r8181
  %r8183 = zext i1 %r8182 to i64
  store i64 %r8183, ptr %t8184
  %r8185 = load i64, ptr %t8184
  %r8186 = icmp ne i64 %r8185, 0
  store i64 zeroinitializer, ptr %t8187
  br i1 %r8186, label %L8188, label %L8190
L8188:
  store i64 1, ptr %t8191
  %r8192 = load i64, ptr %t8191
  ret i64 %r8192
L8193:
  store i64 0, ptr %t8187
  br label %L8190
L8190:
  store i64 0, ptr %t8194
  %r8195 = load i64, ptr %t8194
  ret i64 %r8195
}
define i64 @rt_task_enter(i64 %a185) {
entry:
  %t8196 = alloca i64
  %t8197 = alloca i64
  %t8200 = alloca i64
  %t8203 = alloca i64
  %t8204 = alloca i64
  store i64 %a185, ptr %t8196
  store i64 14, ptr %t8197
  %r8198 = load i64, ptr %t8197
  %r8199 = load i64, ptr %t8196
  store i64 %r8199, ptr %t8200
  %r8201 = load i64, ptr %t8200
  %r8202 = call i64 @rt_set_st(i64 %r8198,i64 %r8201)
  store i64 %r8202, ptr %t8203
  store i64 0, ptr %t8204
  %r8205 = load i64, ptr %t8204
  ret i64 %r8205
}
define i64 @rt_task_cells(i64 %a186) {
entry:
  %t8206 = alloca i64
  %t8208 = alloca i64
  %t8209 = alloca i64
  %t8213 = alloca i64
  %t8216 = alloca i64
  store i64 %a186, ptr %t8206
  %r8207 = load i64, ptr %t8206
  store i64 %r8207, ptr %t8208
  store i64 8, ptr %t8209
  %r8210 = load i64, ptr %t8208
  %r8211 = load i64, ptr %t8209
  %r8212 = call i64 @rt_wadd(i64 %r8210, i64 %r8211, i64 7)
  store i64 %r8212, ptr %t8213
  %r8214 = load i64, ptr %t8213
  %r8215 = call i64 @rt_peek(i64 %r8214)
  store i64 %r8215, ptr %t8216
  %r8217 = load i64, ptr %t8216
  ret i64 %r8217
}
define i64 @rt_task_leave(i64 %a187,i64 %a188) {
entry:
  %t8218 = alloca i64
  %t8219 = alloca i64
  %t8221 = alloca i64
  %t8222 = alloca i64
  %t8226 = alloca i64
  %t8229 = alloca i64
  %t8232 = alloca i64
  %t8233 = alloca i64
  %t8236 = alloca i64
  %t8237 = alloca i64
  %t8242 = alloca i64
  %t8244 = alloca i64
  %t8249 = alloca i64
  %t8252 = alloca i64
  %t8253 = alloca i64
  %t8258 = alloca i64
  %t8260 = alloca i64
  %t8265 = alloca i64
  %t8268 = alloca i64
  %t8269 = alloca i64
  %t8274 = alloca i64
  %t8277 = alloca i64
  %t8282 = alloca i64
  %t8285 = alloca i64
  %t8286 = alloca i64
  %t8291 = alloca i64
  %t8301 = alloca i64
  %t8296 = alloca i64
  %t8303 = alloca i64
  %t8304 = alloca i64
  store i64 %a187, ptr %t8218
  store i64 %a188, ptr %t8219
  %r8220 = load i64, ptr %t8218
  store i64 %r8220, ptr %t8221
  store i64 16, ptr %t8222
  %r8223 = load i64, ptr %t8221
  %r8224 = load i64, ptr %t8222
  %r8225 = call i64 @rt_wadd(i64 %r8223, i64 %r8224, i64 7)
  store i64 %r8225, ptr %t8226
  %r8227 = load i64, ptr %t8226
  %r8228 = load i64, ptr %t8219
  store i64 %r8228, ptr %t8229
  %r8230 = load i64, ptr %t8229
  %r8231 = call i64 @rt_poke(i64 %r8227,i64 %r8230)
  store i64 %r8231, ptr %t8232
  store i64 3, ptr %t8233
  %r8234 = load i64, ptr %t8233
  %r8235 = call i64 @rt_shared(i64 %r8234)
  store i64 %r8235, ptr %t8236
  store i64 0, ptr %t8237
  %r8238 = load i64, ptr %t8236
  %r8239 = load i64, ptr %t8237
  %r8240 = icmp ne i64 %r8238, %r8239
  %r8241 = zext i1 %r8240 to i64
  store i64 %r8241, ptr %t8242
  %r8243 = load i64, ptr %t8242
  store i64 %r8243, ptr %t8244
  %r8245 = load i64, ptr %t8244
  %r8246 = icmp ne i64 %r8245, 0
  br i1 %r8246, label %L8247, label %L8248
L8247:
  store i64 4, ptr %t8249
  %r8250 = load i64, ptr %t8249
  %r8251 = call i64 @rt_st(i64 %r8250)
  store i64 %r8251, ptr %t8252
  store i64 0, ptr %t8253
  %r8254 = load i64, ptr %t8252
  %r8255 = load i64, ptr %t8253
  %r8256 = icmp ne i64 %r8254, %r8255
  %r8257 = zext i1 %r8256 to i64
  store i64 %r8257, ptr %t8258
  %r8259 = load i64, ptr %t8258
  store i64 %r8259, ptr %t8260
  %r8261 = load i64, ptr %t8260
  %r8262 = icmp ne i64 %r8261, 0
  br i1 %r8262, label %L8264, label %L8263
L8263:
  store i64 9, ptr %t8265
  %r8266 = load i64, ptr %t8265
  %r8267 = call i64 @rt_st(i64 %r8266)
  store i64 %r8267, ptr %t8268
  store i64 0, ptr %t8269
  %r8270 = load i64, ptr %t8268
  %r8271 = load i64, ptr %t8269
  %r8272 = icmp ne i64 %r8270, %r8271
  %r8273 = zext i1 %r8272 to i64
  store i64 %r8273, ptr %t8274
  %r8275 = load i64, ptr %t8274
  store i64 %r8275, ptr %t8260
  br label %L8264
L8264:
  %r8276 = load i64, ptr %t8260
  store i64 %r8276, ptr %t8277
  %r8278 = load i64, ptr %t8277
  %r8279 = icmp ne i64 %r8278, 0
  br i1 %r8279, label %L8281, label %L8280
L8280:
  store i64 10, ptr %t8282
  %r8283 = load i64, ptr %t8282
  %r8284 = call i64 @rt_st(i64 %r8283)
  store i64 %r8284, ptr %t8285
  store i64 0, ptr %t8286
  %r8287 = load i64, ptr %t8285
  %r8288 = load i64, ptr %t8286
  %r8289 = icmp ne i64 %r8287, %r8288
  %r8290 = zext i1 %r8289 to i64
  store i64 %r8290, ptr %t8291
  %r8292 = load i64, ptr %t8291
  store i64 %r8292, ptr %t8277
  br label %L8281
L8281:
  %r8293 = load i64, ptr %t8277
  store i64 %r8293, ptr %t8244
  br label %L8248
L8248:
  %r8294 = load i64, ptr %t8244
  %r8295 = icmp ne i64 %r8294, 0
  store i64 zeroinitializer, ptr %t8296
  br i1 %r8295, label %L8297, label %L8299
L8297:
  %r8300 = call i64 @rt_report_leak()
  store i64 %r8300, ptr %t8301
  store i64 0, ptr %t8296
  br label %L8299
L8299:
  %r8302 = call i64 @rt_free_tables()
  store i64 %r8302, ptr %t8303
  store i64 0, ptr %t8304
  %r8305 = load i64, ptr %t8304
  ret i64 %r8305
}
define i64 @rt_report_leak() {
entry:
  %t8307 = alloca i64
  %t8308 = alloca i64
  %t8311 = alloca i64
  %t8314 = alloca i64
  %t8316 = alloca i64
  %t8317 = alloca i64
  %t8320 = alloca i64
  %t8323 = alloca i64
  %t8325 = alloca i64
  %t8326 = alloca i64
  %t8329 = alloca i64
  %t8332 = alloca i64
  %t8333 = alloca i64
  %t8336 = alloca i64
  %r8306 = call i64 @rt_m_task_leak()
  store i64 %r8306, ptr %t8307
  store i64 4, ptr %t8308
  %r8309 = load i64, ptr %t8308
  %r8310 = call i64 @rt_st(i64 %r8309)
  store i64 %r8310, ptr %t8311
  %r8312 = load i64, ptr %t8311
  %r8313 = call i64 @rt_err_int(i64 %r8312)
  store i64 %r8313, ptr %t8314
  %r8315 = call i64 @rt_m_stats_b()
  store i64 %r8315, ptr %t8316
  store i64 9, ptr %t8317
  %r8318 = load i64, ptr %t8317
  %r8319 = call i64 @rt_st(i64 %r8318)
  store i64 %r8319, ptr %t8320
  %r8321 = load i64, ptr %t8320
  %r8322 = call i64 @rt_err_int(i64 %r8321)
  store i64 %r8322, ptr %t8323
  %r8324 = call i64 @rt_m_stats_c()
  store i64 %r8324, ptr %t8325
  store i64 10, ptr %t8326
  %r8327 = load i64, ptr %t8326
  %r8328 = call i64 @rt_st(i64 %r8327)
  store i64 %r8328, ptr %t8329
  %r8330 = load i64, ptr %t8329
  %r8331 = call i64 @rt_err_int(i64 %r8330)
  store i64 %r8331, ptr %t8332
  store i64 10, ptr %t8333
  %r8334 = load i64, ptr %t8333
  %r8335 = call i64 @rt_err(i64 %r8334)
  store i64 %r8335, ptr %t8336
  ret i64 0
}
define i64 @rt_free_tables() {
entry:
  %t8337 = alloca i64
  %t8340 = alloca i64
  %t8341 = alloca i64
  %t8346 = alloca i64
  %t8353 = alloca i64
  %t8356 = alloca i64
  %t8349 = alloca i64
  %t8359 = alloca i64
  %t8362 = alloca i64
  %t8363 = alloca i64
  %t8368 = alloca i64
  %t8375 = alloca i64
  %t8378 = alloca i64
  %t8371 = alloca i64
  %t8381 = alloca i64
  %t8383 = alloca i64
  %t8386 = alloca i64
  %t8387 = alloca i64
  %t8389 = alloca i64
  %t8392 = alloca i64
  store i64 0, ptr %t8337
  %r8338 = load i64, ptr %t8337
  %r8339 = call i64 @rt_st(i64 %r8338)
  store i64 %r8339, ptr %t8340
  store i64 0, ptr %t8341
  %r8342 = load i64, ptr %t8340
  %r8343 = load i64, ptr %t8341
  %r8344 = icmp ne i64 %r8342, %r8343
  %r8345 = zext i1 %r8344 to i64
  store i64 %r8345, ptr %t8346
  %r8347 = load i64, ptr %t8346
  %r8348 = icmp ne i64 %r8347, 0
  store i64 zeroinitializer, ptr %t8349
  br i1 %r8348, label %L8350, label %L8352
L8350:
  store i64 0, ptr %t8353
  %r8354 = load i64, ptr %t8353
  %r8355 = call i64 @rt_st(i64 %r8354)
  store i64 %r8355, ptr %t8356
  %r8357 = load i64, ptr %t8356
  %r8358 = load i64, ptr %t8356
  call void @free(i64 %r8358)
  store i64 0, ptr %t8349
  br label %L8352
L8352:
  store i64 5, ptr %t8359
  %r8360 = load i64, ptr %t8359
  %r8361 = call i64 @rt_st(i64 %r8360)
  store i64 %r8361, ptr %t8362
  store i64 0, ptr %t8363
  %r8364 = load i64, ptr %t8362
  %r8365 = load i64, ptr %t8363
  %r8366 = icmp ne i64 %r8364, %r8365
  %r8367 = zext i1 %r8366 to i64
  store i64 %r8367, ptr %t8368
  %r8369 = load i64, ptr %t8368
  %r8370 = icmp ne i64 %r8369, 0
  store i64 zeroinitializer, ptr %t8371
  br i1 %r8370, label %L8372, label %L8374
L8372:
  store i64 5, ptr %t8375
  %r8376 = load i64, ptr %t8375
  %r8377 = call i64 @rt_st(i64 %r8376)
  store i64 %r8377, ptr %t8378
  %r8379 = load i64, ptr %t8378
  %r8380 = load i64, ptr %t8378
  call void @free(i64 %r8380)
  store i64 0, ptr %t8371
  br label %L8374
L8374:
  store i64 0, ptr %t8381
  %r8382 = load i64, ptr %t8381
  store i64 0, ptr %t8383
  %r8384 = load i64, ptr %t8383
  %r8385 = call i64 @rt_set_st(i64 %r8382,i64 %r8384)
  store i64 %r8385, ptr %t8386
  store i64 5, ptr %t8387
  %r8388 = load i64, ptr %t8387
  store i64 0, ptr %t8389
  %r8390 = load i64, ptr %t8389
  %r8391 = call i64 @rt_set_st(i64 %r8388,i64 %r8390)
  store i64 %r8391, ptr %t8392
  ret i64 0
}
define i64 @rt_task_emit(i64 %a189,i64 %a190) {
entry:
  %t8393 = alloca i64
  %t8394 = alloca i64
  %t8396 = alloca i64
  %t8397 = alloca i64
  %t8401 = alloca i64
  %t8403 = alloca i64
  %t8405 = alloca i64
  %t8406 = alloca i64
  %t8411 = alloca i64
  %t8419 = alloca i64
  %t8421 = alloca i64
  %t8423 = alloca i64
  %t8414 = alloca i64
  %t8427 = alloca i64
  %t8430 = alloca i64
  %t8433 = alloca i64
  %t8435 = alloca i64
  %t8436 = alloca i64
  %t8440 = alloca i64
  %t8443 = alloca i64
  %t8446 = alloca i64
  %t8448 = alloca i64
  %t8449 = alloca i64
  %t8453 = alloca i64
  %t8455 = alloca i64
  %t8458 = alloca i64
  %t8460 = alloca i64
  %t8461 = alloca i64
  %t8464 = alloca i64
  %t8465 = alloca i64
  %t8470 = alloca i64
  %t8477 = alloca i64
  %t8480 = alloca i64
  %t8483 = alloca i64
  %t8484 = alloca i64
  %t8487 = alloca i64
  %t8488 = alloca i64
  %t8492 = alloca i64
  %t8495 = alloca i64
  %t8498 = alloca i64
  %t8473 = alloca i64
  %t8499 = alloca i64
  %t8502 = alloca i64
  %t8505 = alloca i64
  %t8507 = alloca i64
  %t8508 = alloca i64
  store i64 %a189, ptr %t8393
  store i64 %a190, ptr %t8394
  %r8395 = call i64 @rt_task_ready()
  store i64 %r8395, ptr %t8396
  store i64 24, ptr %t8397
  %r8398 = load i64, ptr %t8397
  %r8399 = load i64, ptr %t8397
  %r8400 = call i64 @malloc(i64 %r8399)
  store i64 %r8400, ptr %t8401
  %r8402 = load i64, ptr %t8401
  store i64 %r8402, ptr %t8403
  %r8404 = load i64, ptr %t8403
  store i64 %r8404, ptr %t8405
  store i64 0, ptr %t8406
  %r8407 = load i64, ptr %t8405
  %r8408 = load i64, ptr %t8406
  %r8409 = icmp eq i64 %r8407, %r8408
  %r8410 = zext i1 %r8409 to i64
  store i64 %r8410, ptr %t8411
  %r8412 = load i64, ptr %t8411
  %r8413 = icmp ne i64 %r8412, 0
  store i64 zeroinitializer, ptr %t8414
  br i1 %r8413, label %L8415, label %L8417
L8415:
  %r8418 = call i64 @rt_m_prefix()
  store i64 %r8418, ptr %t8419
  %r8420 = call i64 @rt_m_sig_alloc()
  store i64 %r8420, ptr %t8421
  %r8422 = call i64 @rt_task_fail()
  store i64 %r8422, ptr %t8423
  %r8424 = load i64, ptr %t8423
  ret i64 %r8424
L8425:
  store i64 0, ptr %t8414
  br label %L8417
L8417:
  %r8426 = load i64, ptr %t8403
  store i64 %r8426, ptr %t8427
  %r8428 = load i64, ptr %t8427
  %r8429 = load i64, ptr %t8393
  store i64 %r8429, ptr %t8430
  %r8431 = load i64, ptr %t8430
  %r8432 = call i64 @rt_poke(i64 %r8428,i64 %r8431)
  store i64 %r8432, ptr %t8433
  %r8434 = load i64, ptr %t8403
  store i64 %r8434, ptr %t8435
  store i64 8, ptr %t8436
  %r8437 = load i64, ptr %t8435
  %r8438 = load i64, ptr %t8436
  %r8439 = call i64 @rt_wadd(i64 %r8437, i64 %r8438, i64 7)
  store i64 %r8439, ptr %t8440
  %r8441 = load i64, ptr %t8440
  %r8442 = load i64, ptr %t8394
  store i64 %r8442, ptr %t8443
  %r8444 = load i64, ptr %t8443
  %r8445 = call i64 @rt_poke(i64 %r8441,i64 %r8444)
  store i64 %r8445, ptr %t8446
  %r8447 = load i64, ptr %t8403
  store i64 %r8447, ptr %t8448
  store i64 16, ptr %t8449
  %r8450 = load i64, ptr %t8448
  %r8451 = load i64, ptr %t8449
  %r8452 = call i64 @rt_wadd(i64 %r8450, i64 %r8451, i64 7)
  store i64 %r8452, ptr %t8453
  %r8454 = load i64, ptr %t8453
  store i64 0, ptr %t8455
  %r8456 = load i64, ptr %t8455
  %r8457 = call i64 @rt_poke(i64 %r8454,i64 %r8456)
  store i64 %r8457, ptr %t8458
  %r8459 = call i64 @rt_lock()
  store i64 %r8459, ptr %t8460
  store i64 1, ptr %t8461
  %r8462 = load i64, ptr %t8461
  %r8463 = call i64 @rt_shared(i64 %r8462)
  store i64 %r8463, ptr %t8464
  store i64 0, ptr %t8465
  %r8466 = load i64, ptr %t8464
  %r8467 = load i64, ptr %t8465
  %r8468 = icmp eq i64 %r8466, %r8467
  %r8469 = zext i1 %r8468 to i64
  store i64 %r8469, ptr %t8470
  %r8471 = load i64, ptr %t8470
  %r8472 = icmp ne i64 %r8471, 0
  store i64 zeroinitializer, ptr %t8473
  br i1 %r8472, label %L8474, label %L8475
L8474:
  store i64 0, ptr %t8477
  %r8478 = load i64, ptr %t8477
  %r8479 = load i64, ptr %t8403
  store i64 %r8479, ptr %t8480
  %r8481 = load i64, ptr %t8480
  %r8482 = call i64 @rt_set_shared(i64 %r8478,i64 %r8481)
  store i64 %r8482, ptr %t8483
  store i64 0, ptr %t8473
  br label %L8476
L8475:
  store i64 1, ptr %t8484
  %r8485 = load i64, ptr %t8484
  %r8486 = call i64 @rt_shared(i64 %r8485)
  store i64 %r8486, ptr %t8487
  store i64 16, ptr %t8488
  %r8489 = load i64, ptr %t8487
  %r8490 = load i64, ptr %t8488
  %r8491 = call i64 @rt_wadd(i64 %r8489, i64 %r8490, i64 7)
  store i64 %r8491, ptr %t8492
  %r8493 = load i64, ptr %t8492
  %r8494 = load i64, ptr %t8403
  store i64 %r8494, ptr %t8495
  %r8496 = load i64, ptr %t8495
  %r8497 = call i64 @rt_poke(i64 %r8493,i64 %r8496)
  store i64 %r8497, ptr %t8498
  store i64 0, ptr %t8473
  br label %L8476
L8476:
  store i64 1, ptr %t8499
  %r8500 = load i64, ptr %t8499
  %r8501 = load i64, ptr %t8403
  store i64 %r8501, ptr %t8502
  %r8503 = load i64, ptr %t8502
  %r8504 = call i64 @rt_set_shared(i64 %r8500,i64 %r8503)
  store i64 %r8504, ptr %t8505
  call void @tr_wake()
  %r8506 = call i64 @rt_unlock()
  store i64 %r8506, ptr %t8507
  store i64 0, ptr %t8508
  %r8509 = load i64, ptr %t8508
  ret i64 %r8509
}
define i64 @rt_task_listen(i64 %a191) {
entry:
  %t8510 = alloca i64
  %t8512 = alloca i64
  %t8514 = alloca i64
  %t8517 = alloca i64
  %t8519 = alloca i64
  %t8520 = alloca i64
  %t8523 = alloca i64
  %t8525 = alloca i64
  %t8530 = alloca i64
  %t8531 = alloca i64
  %t8536 = alloca i64
  %t8540 = alloca i64
  %t8543 = alloca i64
  %t8545 = alloca i64
  %t8550 = alloca i64
  %t8558 = alloca i64
  %t8559 = alloca i64
  %t8564 = alloca i64
  %t8571 = alloca i64
  %t8574 = alloca i64
  %t8575 = alloca i64
  %t8579 = alloca i64
  %t8582 = alloca i64
  %t8585 = alloca i64
  %t8587 = alloca i64
  %t8588 = alloca i64
  %t8592 = alloca i64
  %t8595 = alloca i64
  %t8596 = alloca i64
  %t8600 = alloca i64
  %t8603 = alloca i64
  %t8606 = alloca i64
  %t8567 = alloca i64
  %t8607 = alloca i64
  %t8610 = alloca i64
  %t8612 = alloca i64
  %t8617 = alloca i64
  %t8624 = alloca i64
  %t8627 = alloca i64
  %t8630 = alloca i64
  %t8620 = alloca i64
  %t8632 = alloca i64
  %t8633 = alloca i64
  %t8637 = alloca i64
  %t8640 = alloca i64
  %t8642 = alloca i64
  %t8644 = alloca i64
  %t8648 = alloca i64
  %t8650 = alloca i64
  %t8553 = alloca i64
  %t8654 = alloca i64
  %t8657 = alloca i64
  %t8658 = alloca i64
  %t8662 = alloca i64
  %t8665 = alloca i64
  %t8668 = alloca i64
  %t8670 = alloca i64
  %t8672 = alloca i64
  %t8673 = alloca i64
  %t8678 = alloca i64
  %t8686 = alloca i64
  %t8688 = alloca i64
  %t8690 = alloca i64
  %t8692 = alloca i64
  %t8681 = alloca i64
  store i64 %a191, ptr %t8510
  %r8511 = call i64 @rt_task_ready()
  store i64 %r8511, ptr %t8512
  %r8513 = call i64 @rt_lock()
  store i64 %r8513, ptr %t8514
  br label %L8515
L8515:
  store i64 0, ptr %t8517
  %r8518 = load i64, ptr %t8517
  store i64 %r8518, ptr %t8519
  store i64 0, ptr %t8520
  %r8521 = load i64, ptr %t8520
  %r8522 = call i64 @rt_shared(i64 %r8521)
  store i64 %r8522, ptr %t8523
  %r8524 = load i64, ptr %t8523
  store i64 %r8524, ptr %t8525
  br label %L8526
L8526:
  %r8529 = load i64, ptr %t8525
  store i64 %r8529, ptr %t8530
  store i64 0, ptr %t8531
  %r8532 = load i64, ptr %t8530
  %r8533 = load i64, ptr %t8531
  %r8534 = icmp ne i64 %r8532, %r8533
  %r8535 = zext i1 %r8534 to i64
  store i64 %r8535, ptr %t8536
  %r8537 = load i64, ptr %t8536
  %r8538 = icmp ne i64 %r8537, 0
  br i1 %r8538, label %L8527, label %L8528
L8527:
  %r8539 = load i64, ptr %t8525
  store i64 %r8539, ptr %t8540
  %r8541 = load i64, ptr %t8540
  %r8542 = call i64 @rt_peek(i64 %r8541)
  store i64 %r8542, ptr %t8543
  %r8544 = load i64, ptr %t8510
  store i64 %r8544, ptr %t8545
  %r8546 = load i64, ptr %t8543
  %r8547 = load i64, ptr %t8545
  %r8548 = icmp eq i64 %r8546, %r8547
  %r8549 = zext i1 %r8548 to i64
  store i64 %r8549, ptr %t8550
  %r8551 = load i64, ptr %t8550
  %r8552 = icmp ne i64 %r8551, 0
  store i64 zeroinitializer, ptr %t8553
  br i1 %r8552, label %L8554, label %L8556
L8554:
  %r8557 = load i64, ptr %t8519
  store i64 %r8557, ptr %t8558
  store i64 0, ptr %t8559
  %r8560 = load i64, ptr %t8558
  %r8561 = load i64, ptr %t8559
  %r8562 = icmp eq i64 %r8560, %r8561
  %r8563 = zext i1 %r8562 to i64
  store i64 %r8563, ptr %t8564
  %r8565 = load i64, ptr %t8564
  %r8566 = icmp ne i64 %r8565, 0
  store i64 zeroinitializer, ptr %t8567
  br i1 %r8566, label %L8568, label %L8569
L8568:
  store i64 0, ptr %t8571
  %r8572 = load i64, ptr %t8571
  %r8573 = load i64, ptr %t8525
  store i64 %r8573, ptr %t8574
  store i64 16, ptr %t8575
  %r8576 = load i64, ptr %t8574
  %r8577 = load i64, ptr %t8575
  %r8578 = call i64 @rt_wadd(i64 %r8576, i64 %r8577, i64 7)
  store i64 %r8578, ptr %t8579
  %r8580 = load i64, ptr %t8579
  %r8581 = call i64 @rt_peek(i64 %r8580)
  store i64 %r8581, ptr %t8582
  %r8583 = load i64, ptr %t8582
  %r8584 = call i64 @rt_set_shared(i64 %r8572,i64 %r8583)
  store i64 %r8584, ptr %t8585
  store i64 0, ptr %t8567
  br label %L8570
L8569:
  %r8586 = load i64, ptr %t8519
  store i64 %r8586, ptr %t8587
  store i64 16, ptr %t8588
  %r8589 = load i64, ptr %t8587
  %r8590 = load i64, ptr %t8588
  %r8591 = call i64 @rt_wadd(i64 %r8589, i64 %r8590, i64 7)
  store i64 %r8591, ptr %t8592
  %r8593 = load i64, ptr %t8592
  %r8594 = load i64, ptr %t8525
  store i64 %r8594, ptr %t8595
  store i64 16, ptr %t8596
  %r8597 = load i64, ptr %t8595
  %r8598 = load i64, ptr %t8596
  %r8599 = call i64 @rt_wadd(i64 %r8597, i64 %r8598, i64 7)
  store i64 %r8599, ptr %t8600
  %r8601 = load i64, ptr %t8600
  %r8602 = call i64 @rt_peek(i64 %r8601)
  store i64 %r8602, ptr %t8603
  %r8604 = load i64, ptr %t8603
  %r8605 = call i64 @rt_poke(i64 %r8593,i64 %r8604)
  store i64 %r8605, ptr %t8606
  store i64 0, ptr %t8567
  br label %L8570
L8570:
  store i64 1, ptr %t8607
  %r8608 = load i64, ptr %t8607
  %r8609 = call i64 @rt_shared(i64 %r8608)
  store i64 %r8609, ptr %t8610
  %r8611 = load i64, ptr %t8525
  store i64 %r8611, ptr %t8612
  %r8613 = load i64, ptr %t8610
  %r8614 = load i64, ptr %t8612
  %r8615 = icmp eq i64 %r8613, %r8614
  %r8616 = zext i1 %r8615 to i64
  store i64 %r8616, ptr %t8617
  %r8618 = load i64, ptr %t8617
  %r8619 = icmp ne i64 %r8618, 0
  store i64 zeroinitializer, ptr %t8620
  br i1 %r8619, label %L8621, label %L8623
L8621:
  store i64 1, ptr %t8624
  %r8625 = load i64, ptr %t8624
  %r8626 = load i64, ptr %t8519
  store i64 %r8626, ptr %t8627
  %r8628 = load i64, ptr %t8627
  %r8629 = call i64 @rt_set_shared(i64 %r8625,i64 %r8628)
  store i64 %r8629, ptr %t8630
  store i64 0, ptr %t8620
  br label %L8623
L8623:
  %r8631 = load i64, ptr %t8525
  store i64 %r8631, ptr %t8632
  store i64 8, ptr %t8633
  %r8634 = load i64, ptr %t8632
  %r8635 = load i64, ptr %t8633
  %r8636 = call i64 @rt_wadd(i64 %r8634, i64 %r8635, i64 7)
  store i64 %r8636, ptr %t8637
  %r8638 = load i64, ptr %t8637
  %r8639 = call i64 @rt_peek(i64 %r8638)
  store i64 %r8639, ptr %t8640
  %r8641 = load i64, ptr %t8640
  store i64 %r8641, ptr %t8642
  %r8643 = load i64, ptr %t8525
  store i64 %r8643, ptr %t8644
  %r8645 = load i64, ptr %t8644
  %r8646 = load i64, ptr %t8644
  call void @free(i64 %r8646)
  %r8647 = call i64 @rt_unlock()
  store i64 %r8647, ptr %t8648
  %r8649 = load i64, ptr %t8642
  store i64 %r8649, ptr %t8650
  %r8651 = load i64, ptr %t8650
  ret i64 %r8651
L8652:
  store i64 0, ptr %t8553
  br label %L8556
L8556:
  %r8653 = load i64, ptr %t8525
  store i64 %r8653, ptr %t8654
  %r8655 = load i64, ptr %t8654
  store i64 %r8655, ptr %t8519
  %r8656 = load i64, ptr %t8525
  store i64 %r8656, ptr %t8657
  store i64 16, ptr %t8658
  %r8659 = load i64, ptr %t8657
  %r8660 = load i64, ptr %t8658
  %r8661 = call i64 @rt_wadd(i64 %r8659, i64 %r8660, i64 7)
  store i64 %r8661, ptr %t8662
  %r8663 = load i64, ptr %t8662
  %r8664 = call i64 @rt_peek(i64 %r8663)
  store i64 %r8664, ptr %t8665
  %r8666 = load i64, ptr %t8665
  store i64 %r8666, ptr %t8525
  br label %L8526
L8528:
  %r8667 = call i64 @tr_wait()
  store i64 %r8667, ptr %t8668
  %r8669 = load i64, ptr %t8668
  store i64 %r8669, ptr %t8670
  %r8671 = load i64, ptr %t8670
  store i64 %r8671, ptr %t8672
  store i64 0, ptr %t8673
  %r8674 = load i64, ptr %t8672
  %r8675 = load i64, ptr %t8673
  %r8676 = icmp eq i64 %r8674, %r8675
  %r8677 = zext i1 %r8676 to i64
  store i64 %r8677, ptr %t8678
  %r8679 = load i64, ptr %t8678
  %r8680 = icmp ne i64 %r8679, 0
  store i64 zeroinitializer, ptr %t8681
  br i1 %r8680, label %L8682, label %L8684
L8682:
  %r8685 = call i64 @rt_unlock()
  store i64 %r8685, ptr %t8686
  %r8687 = call i64 @rt_m_prefix()
  store i64 %r8687, ptr %t8688
  %r8689 = call i64 @rt_m_sig_wait()
  store i64 %r8689, ptr %t8690
  %r8691 = call i64 @rt_task_fail()
  store i64 %r8691, ptr %t8692
  %r8693 = load i64, ptr %t8692
  ret i64 %r8693
L8694:
  store i64 0, ptr %t8681
  br label %L8684
L8684:
  br label %L8515
L8516:
  ret i64 0
}
@train_zero = private constant [1 x i64] zeroinitializer

