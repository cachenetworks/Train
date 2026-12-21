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
  %t132 = alloca i64
  %t134 = alloca i64
  %t138 = alloca i64
  store i64 %a45, ptr %t132
  %r133 = load i64, ptr %t132
  store i64 %r133, ptr %t134
  %r135 = load i64, ptr %t134
  %r136 = load i64, ptr %t134
  %r137 = call i64 @tr_peek8(i64 %r136)
  store i64 %r137, ptr %t138
  %r139 = load i64, ptr %t138
  ret i64 %r139
}
define i64 @rt_poke8(i64 %a46,i64 %a47) {
entry:
  %t140 = alloca i64
  %t141 = alloca i64
  %t143 = alloca i64
  %t146 = alloca i64
  store i64 %a46, ptr %t140
  store i64 %a47, ptr %t141
  %r142 = load i64, ptr %t140
  store i64 %r142, ptr %t143
  %r144 = load i64, ptr %t143
  %r145 = load i64, ptr %t141
  store i64 %r145, ptr %t146
  %r147 = load i64, ptr %t146
  %r148 = load i64, ptr %t143
  %r149 = load i64, ptr %t146
  call void @tr_poke8(i64 %r148, i64 %r149)
  ret i64 0
}
define i64 @rt_peek(i64 %a48) {
entry:
  %t150 = alloca i64
  %t152 = alloca i64
  %t156 = alloca i64
  store i64 %a48, ptr %t150
  %r151 = load i64, ptr %t150
  store i64 %r151, ptr %t152
  %r153 = load i64, ptr %t152
  %r154 = load i64, ptr %t152
  %r155 = call i64 @tr_peek64(i64 %r154)
  store i64 %r155, ptr %t156
  %r157 = load i64, ptr %t156
  ret i64 %r157
}
define i64 @rt_poke(i64 %a49,i64 %a50) {
entry:
  %t158 = alloca i64
  %t159 = alloca i64
  %t161 = alloca i64
  %t164 = alloca i64
  store i64 %a49, ptr %t158
  store i64 %a50, ptr %t159
  %r160 = load i64, ptr %t158
  store i64 %r160, ptr %t161
  %r162 = load i64, ptr %t161
  %r163 = load i64, ptr %t159
  store i64 %r163, ptr %t164
  %r165 = load i64, ptr %t164
  %r166 = load i64, ptr %t161
  %r167 = load i64, ptr %t164
  call void @tr_poke64(i64 %r166, i64 %r167)
  ret i64 0
}
define i64 @rt_err(i64 %a51) {
entry:
  %t168 = alloca i64
  %t170 = alloca i64
  store i64 %a51, ptr %t168
  %r169 = load i64, ptr %t168
  store i64 %r169, ptr %t170
  %r171 = load i64, ptr %t170
  %r172 = load i64, ptr %t170
  call void @tr_err(i64 %r172)
  ret i64 0
}
define i64 @rt_quit(i64 %a52) {
entry:
  %t173 = alloca i64
  %t175 = alloca i64
  store i64 %a52, ptr %t173
  %r174 = load i64, ptr %t173
  store i64 %r174, ptr %t175
  %r176 = load i64, ptr %t175
  %r177 = load i64, ptr %t175
  %r178 = trunc i64 %r177 to i32
  call void @exit(i32 %r178)
  ret i64 0
}
define i64 @rt_out(i64 %a53) {
entry:
  %t179 = alloca i64
  %t181 = alloca i64
  %t184 = alloca i64
  %t190 = alloca i64
  %t192 = alloca i64
  %t194 = alloca i64
  %t195 = alloca i64
  %t200 = alloca i64
  %t207 = alloca i64
  %t210 = alloca i64
  %t203 = alloca i64
  store i64 %a53, ptr %t179
  %r180 = load i64, ptr %t179
  store i64 %r180, ptr %t181
  %r182 = load i64, ptr %t181
  %r183 = call i64 @rt_wconvert(i64 %r182, i64 7, i64 6)
  store i64 %r183, ptr %t184
  %r185 = load i64, ptr %t184
  %r186 = load i64, ptr %t184
  %r187 = trunc i64 %r186 to i32
  %r188 = call i32 @putchar(i32 %r187)
  %r189 = sext i32 %r188 to i64
  store i64 %r189, ptr %t190
  %r191 = load i64, ptr %t190
  store i64 %r191, ptr %t192
  %r193 = load i64, ptr %t192
  store i64 %r193, ptr %t194
  store i64 0, ptr %t195
  %r196 = load i64, ptr %t194
  %r197 = load i64, ptr %t195
  %r198 = icmp slt i64 %r196, %r197
  %r199 = zext i1 %r198 to i64
  store i64 %r199, ptr %t200
  %r201 = load i64, ptr %t200
  %r202 = icmp ne i64 %r201, 0
  store i64 zeroinitializer, ptr %t203
  br i1 %r202, label %L204, label %L206
L204:
  store i64 102, ptr %t207
  %r208 = load i64, ptr %t207
  %r209 = call i64 @rt_quit(i64 %r208)
  store i64 %r209, ptr %t210
  store i64 0, ptr %t203
  br label %L206
L206:
  %r211 = load i64, ptr %t203
  ret i64 %r211
}
define i64 @rt_st(i64 %a54) {
entry:
  %t212 = alloca i64
  %t214 = alloca i64
  %t216 = alloca i64
  %t218 = alloca i64
  %t220 = alloca i64
  %t221 = alloca i64
  %t225 = alloca i64
  %t229 = alloca i64
  %t232 = alloca i64
  store i64 %a54, ptr %t212
  %r213 = call i64 @tr_state()
  store i64 %r213, ptr %t214
  %r215 = load i64, ptr %t214
  store i64 %r215, ptr %t216
  %r217 = load i64, ptr %t216
  store i64 %r217, ptr %t218
  %r219 = load i64, ptr %t212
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
  %r231 = call i64 @rt_peek(i64 %r230)
  store i64 %r231, ptr %t232
  %r233 = load i64, ptr %t232
  ret i64 %r233
}
define i64 @rt_set_st(i64 %a55,i64 %a56) {
entry:
  %t234 = alloca i64
  %t235 = alloca i64
  %t237 = alloca i64
  %t239 = alloca i64
  %t241 = alloca i64
  %t243 = alloca i64
  %t244 = alloca i64
  %t248 = alloca i64
  %t252 = alloca i64
  %t255 = alloca i64
  %t258 = alloca i64
  store i64 %a55, ptr %t234
  store i64 %a56, ptr %t235
  %r236 = call i64 @tr_state()
  store i64 %r236, ptr %t237
  %r238 = load i64, ptr %t237
  store i64 %r238, ptr %t239
  %r240 = load i64, ptr %t239
  store i64 %r240, ptr %t241
  %r242 = load i64, ptr %t234
  store i64 %r242, ptr %t243
  store i64 8, ptr %t244
  %r245 = load i64, ptr %t243
  %r246 = load i64, ptr %t244
  %r247 = call i64 @rt_wmul(i64 %r245, i64 %r246, i64 7)
  store i64 %r247, ptr %t248
  %r249 = load i64, ptr %t241
  %r250 = load i64, ptr %t248
  %r251 = call i64 @rt_wadd(i64 %r249, i64 %r250, i64 7)
  store i64 %r251, ptr %t252
  %r253 = load i64, ptr %t252
  %r254 = load i64, ptr %t235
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
define i64 @rt_m_vec_range() {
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
  store i64 118, ptr %t515
  %r516 = load i64, ptr %t515
  %r517 = call i64 @rt_err(i64 %r516)
  store i64 %r517, ptr %t518
  store i64 101, ptr %t519
  %r520 = load i64, ptr %t519
  %r521 = call i64 @rt_err(i64 %r520)
  store i64 %r521, ptr %t522
  store i64 99, ptr %t523
  %r524 = load i64, ptr %t523
  %r525 = call i64 @rt_err(i64 %r524)
  store i64 %r525, ptr %t526
  store i64 32, ptr %t527
  %r528 = load i64, ptr %t527
  %r529 = call i64 @rt_err(i64 %r528)
  store i64 %r529, ptr %t530
  store i64 104, ptr %t531
  %r532 = load i64, ptr %t531
  %r533 = call i64 @rt_err(i64 %r532)
  store i64 %r533, ptr %t534
  store i64 97, ptr %t535
  %r536 = load i64, ptr %t535
  %r537 = call i64 @rt_err(i64 %r536)
  store i64 %r537, ptr %t538
  store i64 110, ptr %t539
  %r540 = load i64, ptr %t539
  %r541 = call i64 @rt_err(i64 %r540)
  store i64 %r541, ptr %t542
  store i64 100, ptr %t543
  %r544 = load i64, ptr %t543
  %r545 = call i64 @rt_err(i64 %r544)
  store i64 %r545, ptr %t546
  store i64 108, ptr %t547
  %r548 = load i64, ptr %t547
  %r549 = call i64 @rt_err(i64 %r548)
  store i64 %r549, ptr %t550
  store i64 101, ptr %t551
  %r552 = load i64, ptr %t551
  %r553 = call i64 @rt_err(i64 %r552)
  store i64 %r553, ptr %t554
  store i64 32, ptr %t555
  %r556 = load i64, ptr %t555
  %r557 = call i64 @rt_err(i64 %r556)
  store i64 %r557, ptr %t558
  store i64 111, ptr %t559
  %r560 = load i64, ptr %t559
  %r561 = call i64 @rt_err(i64 %r560)
  store i64 %r561, ptr %t562
  store i64 117, ptr %t563
  %r564 = load i64, ptr %t563
  %r565 = call i64 @rt_err(i64 %r564)
  store i64 %r565, ptr %t566
  store i64 116, ptr %t567
  %r568 = load i64, ptr %t567
  %r569 = call i64 @rt_err(i64 %r568)
  store i64 %r569, ptr %t570
  store i64 32, ptr %t571
  %r572 = load i64, ptr %t571
  %r573 = call i64 @rt_err(i64 %r572)
  store i64 %r573, ptr %t574
  store i64 111, ptr %t575
  %r576 = load i64, ptr %t575
  %r577 = call i64 @rt_err(i64 %r576)
  store i64 %r577, ptr %t578
  store i64 102, ptr %t579
  %r580 = load i64, ptr %t579
  %r581 = call i64 @rt_err(i64 %r580)
  store i64 %r581, ptr %t582
  store i64 32, ptr %t583
  %r584 = load i64, ptr %t583
  %r585 = call i64 @rt_err(i64 %r584)
  store i64 %r585, ptr %t586
  store i64 114, ptr %t587
  %r588 = load i64, ptr %t587
  %r589 = call i64 @rt_err(i64 %r588)
  store i64 %r589, ptr %t590
  store i64 97, ptr %t591
  %r592 = load i64, ptr %t591
  %r593 = call i64 @rt_err(i64 %r592)
  store i64 %r593, ptr %t594
  store i64 110, ptr %t595
  %r596 = load i64, ptr %t595
  %r597 = call i64 @rt_err(i64 %r596)
  store i64 %r597, ptr %t598
  store i64 103, ptr %t599
  %r600 = load i64, ptr %t599
  %r601 = call i64 @rt_err(i64 %r600)
  store i64 %r601, ptr %t602
  store i64 101, ptr %t603
  %r604 = load i64, ptr %t603
  %r605 = call i64 @rt_err(i64 %r604)
  store i64 %r605, ptr %t606
  ret i64 0
}
define i64 @rt_m_vec_freed() {
entry:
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
  store i64 117, ptr %t607
  %r608 = load i64, ptr %t607
  %r609 = call i64 @rt_err(i64 %r608)
  store i64 %r609, ptr %t610
  store i64 115, ptr %t611
  %r612 = load i64, ptr %t611
  %r613 = call i64 @rt_err(i64 %r612)
  store i64 %r613, ptr %t614
  store i64 101, ptr %t615
  %r616 = load i64, ptr %t615
  %r617 = call i64 @rt_err(i64 %r616)
  store i64 %r617, ptr %t618
  store i64 32, ptr %t619
  %r620 = load i64, ptr %t619
  %r621 = call i64 @rt_err(i64 %r620)
  store i64 %r621, ptr %t622
  store i64 111, ptr %t623
  %r624 = load i64, ptr %t623
  %r625 = call i64 @rt_err(i64 %r624)
  store i64 %r625, ptr %t626
  store i64 102, ptr %t627
  %r628 = load i64, ptr %t627
  %r629 = call i64 @rt_err(i64 %r628)
  store i64 %r629, ptr %t630
  store i64 32, ptr %t631
  %r632 = load i64, ptr %t631
  %r633 = call i64 @rt_err(i64 %r632)
  store i64 %r633, ptr %t634
  store i64 97, ptr %t635
  %r636 = load i64, ptr %t635
  %r637 = call i64 @rt_err(i64 %r636)
  store i64 %r637, ptr %t638
  store i64 32, ptr %t639
  %r640 = load i64, ptr %t639
  %r641 = call i64 @rt_err(i64 %r640)
  store i64 %r641, ptr %t642
  store i64 102, ptr %t643
  %r644 = load i64, ptr %t643
  %r645 = call i64 @rt_err(i64 %r644)
  store i64 %r645, ptr %t646
  store i64 114, ptr %t647
  %r648 = load i64, ptr %t647
  %r649 = call i64 @rt_err(i64 %r648)
  store i64 %r649, ptr %t650
  store i64 101, ptr %t651
  %r652 = load i64, ptr %t651
  %r653 = call i64 @rt_err(i64 %r652)
  store i64 %r653, ptr %t654
  store i64 101, ptr %t655
  %r656 = load i64, ptr %t655
  %r657 = call i64 @rt_err(i64 %r656)
  store i64 %r657, ptr %t658
  store i64 100, ptr %t659
  %r660 = load i64, ptr %t659
  %r661 = call i64 @rt_err(i64 %r660)
  store i64 %r661, ptr %t662
  store i64 32, ptr %t663
  %r664 = load i64, ptr %t663
  %r665 = call i64 @rt_err(i64 %r664)
  store i64 %r665, ptr %t666
  store i64 86, ptr %t667
  %r668 = load i64, ptr %t667
  %r669 = call i64 @rt_err(i64 %r668)
  store i64 %r669, ptr %t670
  store i64 101, ptr %t671
  %r672 = load i64, ptr %t671
  %r673 = call i64 @rt_err(i64 %r672)
  store i64 %r673, ptr %t674
  store i64 99, ptr %t675
  %r676 = load i64, ptr %t675
  %r677 = call i64 @rt_err(i64 %r676)
  store i64 %r677, ptr %t678
  ret i64 0
}
define i64 @rt_m_drop_hook() {
entry:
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
  %t739 = alloca i64
  %t742 = alloca i64
  %t743 = alloca i64
  %t746 = alloca i64
  store i64 109, ptr %t679
  %r680 = load i64, ptr %t679
  %r681 = call i64 @rt_err(i64 %r680)
  store i64 %r681, ptr %t682
  store i64 105, ptr %t683
  %r684 = load i64, ptr %t683
  %r685 = call i64 @rt_err(i64 %r684)
  store i64 %r685, ptr %t686
  store i64 115, ptr %t687
  %r688 = load i64, ptr %t687
  %r689 = call i64 @rt_err(i64 %r688)
  store i64 %r689, ptr %t690
  store i64 115, ptr %t691
  %r692 = load i64, ptr %t691
  %r693 = call i64 @rt_err(i64 %r692)
  store i64 %r693, ptr %t694
  store i64 105, ptr %t695
  %r696 = load i64, ptr %t695
  %r697 = call i64 @rt_err(i64 %r696)
  store i64 %r697, ptr %t698
  store i64 110, ptr %t699
  %r700 = load i64, ptr %t699
  %r701 = call i64 @rt_err(i64 %r700)
  store i64 %r701, ptr %t702
  store i64 103, ptr %t703
  %r704 = load i64, ptr %t703
  %r705 = call i64 @rt_err(i64 %r704)
  store i64 %r705, ptr %t706
  store i64 32, ptr %t707
  %r708 = load i64, ptr %t707
  %r709 = call i64 @rt_err(i64 %r708)
  store i64 %r709, ptr %t710
  store i64 100, ptr %t711
  %r712 = load i64, ptr %t711
  %r713 = call i64 @rt_err(i64 %r712)
  store i64 %r713, ptr %t714
  store i64 114, ptr %t715
  %r716 = load i64, ptr %t715
  %r717 = call i64 @rt_err(i64 %r716)
  store i64 %r717, ptr %t718
  store i64 111, ptr %t719
  %r720 = load i64, ptr %t719
  %r721 = call i64 @rt_err(i64 %r720)
  store i64 %r721, ptr %t722
  store i64 112, ptr %t723
  %r724 = load i64, ptr %t723
  %r725 = call i64 @rt_err(i64 %r724)
  store i64 %r725, ptr %t726
  store i64 32, ptr %t727
  %r728 = load i64, ptr %t727
  %r729 = call i64 @rt_err(i64 %r728)
  store i64 %r729, ptr %t730
  store i64 104, ptr %t731
  %r732 = load i64, ptr %t731
  %r733 = call i64 @rt_err(i64 %r732)
  store i64 %r733, ptr %t734
  store i64 111, ptr %t735
  %r736 = load i64, ptr %t735
  %r737 = call i64 @rt_err(i64 %r736)
  store i64 %r737, ptr %t738
  store i64 111, ptr %t739
  %r740 = load i64, ptr %t739
  %r741 = call i64 @rt_err(i64 %r740)
  store i64 %r741, ptr %t742
  store i64 107, ptr %t743
  %r744 = load i64, ptr %t743
  %r745 = call i64 @rt_err(i64 %r744)
  store i64 %r745, ptr %t746
  ret i64 0
}
define i64 @rt_m_copy_hook() {
entry:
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
  store i64 109, ptr %t747
  %r748 = load i64, ptr %t747
  %r749 = call i64 @rt_err(i64 %r748)
  store i64 %r749, ptr %t750
  store i64 105, ptr %t751
  %r752 = load i64, ptr %t751
  %r753 = call i64 @rt_err(i64 %r752)
  store i64 %r753, ptr %t754
  store i64 115, ptr %t755
  %r756 = load i64, ptr %t755
  %r757 = call i64 @rt_err(i64 %r756)
  store i64 %r757, ptr %t758
  store i64 115, ptr %t759
  %r760 = load i64, ptr %t759
  %r761 = call i64 @rt_err(i64 %r760)
  store i64 %r761, ptr %t762
  store i64 105, ptr %t763
  %r764 = load i64, ptr %t763
  %r765 = call i64 @rt_err(i64 %r764)
  store i64 %r765, ptr %t766
  store i64 110, ptr %t767
  %r768 = load i64, ptr %t767
  %r769 = call i64 @rt_err(i64 %r768)
  store i64 %r769, ptr %t770
  store i64 103, ptr %t771
  %r772 = load i64, ptr %t771
  %r773 = call i64 @rt_err(i64 %r772)
  store i64 %r773, ptr %t774
  store i64 32, ptr %t775
  %r776 = load i64, ptr %t775
  %r777 = call i64 @rt_err(i64 %r776)
  store i64 %r777, ptr %t778
  store i64 99, ptr %t779
  %r780 = load i64, ptr %t779
  %r781 = call i64 @rt_err(i64 %r780)
  store i64 %r781, ptr %t782
  store i64 111, ptr %t783
  %r784 = load i64, ptr %t783
  %r785 = call i64 @rt_err(i64 %r784)
  store i64 %r785, ptr %t786
  store i64 112, ptr %t787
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
  store i64 104, ptr %t799
  %r800 = load i64, ptr %t799
  %r801 = call i64 @rt_err(i64 %r800)
  store i64 %r801, ptr %t802
  store i64 111, ptr %t803
  %r804 = load i64, ptr %t803
  %r805 = call i64 @rt_err(i64 %r804)
  store i64 %r805, ptr %t806
  store i64 111, ptr %t807
  %r808 = load i64, ptr %t807
  %r809 = call i64 @rt_err(i64 %r808)
  store i64 %r809, ptr %t810
  store i64 107, ptr %t811
  %r812 = load i64, ptr %t811
  %r813 = call i64 @rt_err(i64 %r812)
  store i64 %r813, ptr %t814
  ret i64 0
}
define i64 @rt_m_oob() {
entry:
  %t815 = alloca i64
  %t818 = alloca i64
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
  store i64 105, ptr %t815
  %r816 = load i64, ptr %t815
  %r817 = call i64 @rt_err(i64 %r816)
  store i64 %r817, ptr %t818
  store i64 110, ptr %t819
  %r820 = load i64, ptr %t819
  %r821 = call i64 @rt_err(i64 %r820)
  store i64 %r821, ptr %t822
  store i64 100, ptr %t823
  %r824 = load i64, ptr %t823
  %r825 = call i64 @rt_err(i64 %r824)
  store i64 %r825, ptr %t826
  store i64 101, ptr %t827
  %r828 = load i64, ptr %t827
  %r829 = call i64 @rt_err(i64 %r828)
  store i64 %r829, ptr %t830
  store i64 120, ptr %t831
  %r832 = load i64, ptr %t831
  %r833 = call i64 @rt_err(i64 %r832)
  store i64 %r833, ptr %t834
  store i64 32, ptr %t835
  %r836 = load i64, ptr %t835
  %r837 = call i64 @rt_err(i64 %r836)
  store i64 %r837, ptr %t838
  store i64 111, ptr %t839
  %r840 = load i64, ptr %t839
  %r841 = call i64 @rt_err(i64 %r840)
  store i64 %r841, ptr %t842
  store i64 117, ptr %t843
  %r844 = load i64, ptr %t843
  %r845 = call i64 @rt_err(i64 %r844)
  store i64 %r845, ptr %t846
  store i64 116, ptr %t847
  %r848 = load i64, ptr %t847
  %r849 = call i64 @rt_err(i64 %r848)
  store i64 %r849, ptr %t850
  store i64 32, ptr %t851
  %r852 = load i64, ptr %t851
  %r853 = call i64 @rt_err(i64 %r852)
  store i64 %r853, ptr %t854
  store i64 111, ptr %t855
  %r856 = load i64, ptr %t855
  %r857 = call i64 @rt_err(i64 %r856)
  store i64 %r857, ptr %t858
  store i64 102, ptr %t859
  %r860 = load i64, ptr %t859
  %r861 = call i64 @rt_err(i64 %r860)
  store i64 %r861, ptr %t862
  store i64 32, ptr %t863
  %r864 = load i64, ptr %t863
  %r865 = call i64 @rt_err(i64 %r864)
  store i64 %r865, ptr %t866
  store i64 98, ptr %t867
  %r868 = load i64, ptr %t867
  %r869 = call i64 @rt_err(i64 %r868)
  store i64 %r869, ptr %t870
  store i64 111, ptr %t871
  %r872 = load i64, ptr %t871
  %r873 = call i64 @rt_err(i64 %r872)
  store i64 %r873, ptr %t874
  store i64 117, ptr %t875
  %r876 = load i64, ptr %t875
  %r877 = call i64 @rt_err(i64 %r876)
  store i64 %r877, ptr %t878
  store i64 110, ptr %t879
  %r880 = load i64, ptr %t879
  %r881 = call i64 @rt_err(i64 %r880)
  store i64 %r881, ptr %t882
  store i64 100, ptr %t883
  %r884 = load i64, ptr %t883
  %r885 = call i64 @rt_err(i64 %r884)
  store i64 %r885, ptr %t886
  store i64 115, ptr %t887
  %r888 = load i64, ptr %t887
  %r889 = call i64 @rt_err(i64 %r888)
  store i64 %r889, ptr %t890
  store i64 58, ptr %t891
  %r892 = load i64, ptr %t891
  %r893 = call i64 @rt_err(i64 %r892)
  store i64 %r893, ptr %t894
  store i64 32, ptr %t895
  %r896 = load i64, ptr %t895
  %r897 = call i64 @rt_err(i64 %r896)
  store i64 %r897, ptr %t898
  store i64 116, ptr %t899
  %r900 = load i64, ptr %t899
  %r901 = call i64 @rt_err(i64 %r900)
  store i64 %r901, ptr %t902
  store i64 104, ptr %t903
  %r904 = load i64, ptr %t903
  %r905 = call i64 @rt_err(i64 %r904)
  store i64 %r905, ptr %t906
  store i64 101, ptr %t907
  %r908 = load i64, ptr %t907
  %r909 = call i64 @rt_err(i64 %r908)
  store i64 %r909, ptr %t910
  store i64 32, ptr %t911
  %r912 = load i64, ptr %t911
  %r913 = call i64 @rt_err(i64 %r912)
  store i64 %r913, ptr %t914
  store i64 108, ptr %t915
  %r916 = load i64, ptr %t915
  %r917 = call i64 @rt_err(i64 %r916)
  store i64 %r917, ptr %t918
  store i64 101, ptr %t919
  %r920 = load i64, ptr %t919
  %r921 = call i64 @rt_err(i64 %r920)
  store i64 %r921, ptr %t922
  store i64 110, ptr %t923
  %r924 = load i64, ptr %t923
  %r925 = call i64 @rt_err(i64 %r924)
  store i64 %r925, ptr %t926
  store i64 103, ptr %t927
  %r928 = load i64, ptr %t927
  %r929 = call i64 @rt_err(i64 %r928)
  store i64 %r929, ptr %t930
  store i64 116, ptr %t931
  %r932 = load i64, ptr %t931
  %r933 = call i64 @rt_err(i64 %r932)
  store i64 %r933, ptr %t934
  store i64 104, ptr %t935
  %r936 = load i64, ptr %t935
  %r937 = call i64 @rt_err(i64 %r936)
  store i64 %r937, ptr %t938
  store i64 32, ptr %t939
  %r940 = load i64, ptr %t939
  %r941 = call i64 @rt_err(i64 %r940)
  store i64 %r941, ptr %t942
  store i64 105, ptr %t943
  %r944 = load i64, ptr %t943
  %r945 = call i64 @rt_err(i64 %r944)
  store i64 %r945, ptr %t946
  store i64 115, ptr %t947
  %r948 = load i64, ptr %t947
  %r949 = call i64 @rt_err(i64 %r948)
  store i64 %r949, ptr %t950
  store i64 32, ptr %t951
  %r952 = load i64, ptr %t951
  %r953 = call i64 @rt_err(i64 %r952)
  store i64 %r953, ptr %t954
  ret i64 0
}
define i64 @rt_m_vec_index() {
entry:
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
  store i64 118, ptr %t955
  %r956 = load i64, ptr %t955
  %r957 = call i64 @rt_err(i64 %r956)
  store i64 %r957, ptr %t958
  store i64 101, ptr %t959
  %r960 = load i64, ptr %t959
  %r961 = call i64 @rt_err(i64 %r960)
  store i64 %r961, ptr %t962
  store i64 99, ptr %t963
  %r964 = load i64, ptr %t963
  %r965 = call i64 @rt_err(i64 %r964)
  store i64 %r965, ptr %t966
  store i64 32, ptr %t967
  %r968 = load i64, ptr %t967
  %r969 = call i64 @rt_err(i64 %r968)
  store i64 %r969, ptr %t970
  store i64 105, ptr %t971
  %r972 = load i64, ptr %t971
  %r973 = call i64 @rt_err(i64 %r972)
  store i64 %r973, ptr %t974
  store i64 110, ptr %t975
  %r976 = load i64, ptr %t975
  %r977 = call i64 @rt_err(i64 %r976)
  store i64 %r977, ptr %t978
  store i64 100, ptr %t979
  %r980 = load i64, ptr %t979
  %r981 = call i64 @rt_err(i64 %r980)
  store i64 %r981, ptr %t982
  store i64 101, ptr %t983
  %r984 = load i64, ptr %t983
  %r985 = call i64 @rt_err(i64 %r984)
  store i64 %r985, ptr %t986
  store i64 120, ptr %t987
  %r988 = load i64, ptr %t987
  %r989 = call i64 @rt_err(i64 %r988)
  store i64 %r989, ptr %t990
  store i64 32, ptr %t991
  %r992 = load i64, ptr %t991
  %r993 = call i64 @rt_err(i64 %r992)
  store i64 %r993, ptr %t994
  store i64 111, ptr %t995
  %r996 = load i64, ptr %t995
  %r997 = call i64 @rt_err(i64 %r996)
  store i64 %r997, ptr %t998
  store i64 117, ptr %t999
  %r1000 = load i64, ptr %t999
  %r1001 = call i64 @rt_err(i64 %r1000)
  store i64 %r1001, ptr %t1002
  store i64 116, ptr %t1003
  %r1004 = load i64, ptr %t1003
  %r1005 = call i64 @rt_err(i64 %r1004)
  store i64 %r1005, ptr %t1006
  store i64 32, ptr %t1007
  %r1008 = load i64, ptr %t1007
  %r1009 = call i64 @rt_err(i64 %r1008)
  store i64 %r1009, ptr %t1010
  store i64 111, ptr %t1011
  %r1012 = load i64, ptr %t1011
  %r1013 = call i64 @rt_err(i64 %r1012)
  store i64 %r1013, ptr %t1014
  store i64 102, ptr %t1015
  %r1016 = load i64, ptr %t1015
  %r1017 = call i64 @rt_err(i64 %r1016)
  store i64 %r1017, ptr %t1018
  store i64 32, ptr %t1019
  %r1020 = load i64, ptr %t1019
  %r1021 = call i64 @rt_err(i64 %r1020)
  store i64 %r1021, ptr %t1022
  store i64 114, ptr %t1023
  %r1024 = load i64, ptr %t1023
  %r1025 = call i64 @rt_err(i64 %r1024)
  store i64 %r1025, ptr %t1026
  store i64 97, ptr %t1027
  %r1028 = load i64, ptr %t1027
  %r1029 = call i64 @rt_err(i64 %r1028)
  store i64 %r1029, ptr %t1030
  store i64 110, ptr %t1031
  %r1032 = load i64, ptr %t1031
  %r1033 = call i64 @rt_err(i64 %r1032)
  store i64 %r1033, ptr %t1034
  store i64 103, ptr %t1035
  %r1036 = load i64, ptr %t1035
  %r1037 = call i64 @rt_err(i64 %r1036)
  store i64 %r1037, ptr %t1038
  store i64 101, ptr %t1039
  %r1040 = load i64, ptr %t1039
  %r1041 = call i64 @rt_err(i64 %r1040)
  store i64 %r1041, ptr %t1042
  ret i64 0
}
define i64 @rt_m_pop() {
entry:
  %t1043 = alloca i64
  %t1046 = alloca i64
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
  store i64 112, ptr %t1043
  %r1044 = load i64, ptr %t1043
  %r1045 = call i64 @rt_err(i64 %r1044)
  store i64 %r1045, ptr %t1046
  store i64 111, ptr %t1047
  %r1048 = load i64, ptr %t1047
  %r1049 = call i64 @rt_err(i64 %r1048)
  store i64 %r1049, ptr %t1050
  store i64 112, ptr %t1051
  %r1052 = load i64, ptr %t1051
  %r1053 = call i64 @rt_err(i64 %r1052)
  store i64 %r1053, ptr %t1054
  store i64 32, ptr %t1055
  %r1056 = load i64, ptr %t1055
  %r1057 = call i64 @rt_err(i64 %r1056)
  store i64 %r1057, ptr %t1058
  store i64 102, ptr %t1059
  %r1060 = load i64, ptr %t1059
  %r1061 = call i64 @rt_err(i64 %r1060)
  store i64 %r1061, ptr %t1062
  store i64 114, ptr %t1063
  %r1064 = load i64, ptr %t1063
  %r1065 = call i64 @rt_err(i64 %r1064)
  store i64 %r1065, ptr %t1066
  store i64 111, ptr %t1067
  %r1068 = load i64, ptr %t1067
  %r1069 = call i64 @rt_err(i64 %r1068)
  store i64 %r1069, ptr %t1070
  store i64 109, ptr %t1071
  %r1072 = load i64, ptr %t1071
  %r1073 = call i64 @rt_err(i64 %r1072)
  store i64 %r1073, ptr %t1074
  store i64 32, ptr %t1075
  %r1076 = load i64, ptr %t1075
  %r1077 = call i64 @rt_err(i64 %r1076)
  store i64 %r1077, ptr %t1078
  store i64 101, ptr %t1079
  %r1080 = load i64, ptr %t1079
  %r1081 = call i64 @rt_err(i64 %r1080)
  store i64 %r1081, ptr %t1082
  store i64 109, ptr %t1083
  %r1084 = load i64, ptr %t1083
  %r1085 = call i64 @rt_err(i64 %r1084)
  store i64 %r1085, ptr %t1086
  store i64 112, ptr %t1087
  %r1088 = load i64, ptr %t1087
  %r1089 = call i64 @rt_err(i64 %r1088)
  store i64 %r1089, ptr %t1090
  store i64 116, ptr %t1091
  %r1092 = load i64, ptr %t1091
  %r1093 = call i64 @rt_err(i64 %r1092)
  store i64 %r1093, ptr %t1094
  store i64 121, ptr %t1095
  %r1096 = load i64, ptr %t1095
  %r1097 = call i64 @rt_err(i64 %r1096)
  store i64 %r1097, ptr %t1098
  store i64 32, ptr %t1099
  %r1100 = load i64, ptr %t1099
  %r1101 = call i64 @rt_err(i64 %r1100)
  store i64 %r1101, ptr %t1102
  store i64 118, ptr %t1103
  %r1104 = load i64, ptr %t1103
  %r1105 = call i64 @rt_err(i64 %r1104)
  store i64 %r1105, ptr %t1106
  store i64 101, ptr %t1107
  %r1108 = load i64, ptr %t1107
  %r1109 = call i64 @rt_err(i64 %r1108)
  store i64 %r1109, ptr %t1110
  store i64 99, ptr %t1111
  %r1112 = load i64, ptr %t1111
  %r1113 = call i64 @rt_err(i64 %r1112)
  store i64 %r1113, ptr %t1114
  store i64 116, ptr %t1115
  %r1116 = load i64, ptr %t1115
  %r1117 = call i64 @rt_err(i64 %r1116)
  store i64 %r1117, ptr %t1118
  store i64 111, ptr %t1119
  %r1120 = load i64, ptr %t1119
  %r1121 = call i64 @rt_err(i64 %r1120)
  store i64 %r1121, ptr %t1122
  store i64 114, ptr %t1123
  %r1124 = load i64, ptr %t1123
  %r1125 = call i64 @rt_err(i64 %r1124)
  store i64 %r1125, ptr %t1126
  ret i64 0
}
define i64 @rt_m_slice() {
entry:
  %t1127 = alloca i64
  %t1130 = alloca i64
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
  store i64 115, ptr %t1127
  %r1128 = load i64, ptr %t1127
  %r1129 = call i64 @rt_err(i64 %r1128)
  store i64 %r1129, ptr %t1130
  store i64 108, ptr %t1131
  %r1132 = load i64, ptr %t1131
  %r1133 = call i64 @rt_err(i64 %r1132)
  store i64 %r1133, ptr %t1134
  store i64 105, ptr %t1135
  %r1136 = load i64, ptr %t1135
  %r1137 = call i64 @rt_err(i64 %r1136)
  store i64 %r1137, ptr %t1138
  store i64 99, ptr %t1139
  %r1140 = load i64, ptr %t1139
  %r1141 = call i64 @rt_err(i64 %r1140)
  store i64 %r1141, ptr %t1142
  store i64 101, ptr %t1143
  %r1144 = load i64, ptr %t1143
  %r1145 = call i64 @rt_err(i64 %r1144)
  store i64 %r1145, ptr %t1146
  store i64 32, ptr %t1147
  %r1148 = load i64, ptr %t1147
  %r1149 = call i64 @rt_err(i64 %r1148)
  store i64 %r1149, ptr %t1150
  store i64 111, ptr %t1151
  %r1152 = load i64, ptr %t1151
  %r1153 = call i64 @rt_err(i64 %r1152)
  store i64 %r1153, ptr %t1154
  store i64 117, ptr %t1155
  %r1156 = load i64, ptr %t1155
  %r1157 = call i64 @rt_err(i64 %r1156)
  store i64 %r1157, ptr %t1158
  store i64 116, ptr %t1159
  %r1160 = load i64, ptr %t1159
  %r1161 = call i64 @rt_err(i64 %r1160)
  store i64 %r1161, ptr %t1162
  store i64 32, ptr %t1163
  %r1164 = load i64, ptr %t1163
  %r1165 = call i64 @rt_err(i64 %r1164)
  store i64 %r1165, ptr %t1166
  store i64 111, ptr %t1167
  %r1168 = load i64, ptr %t1167
  %r1169 = call i64 @rt_err(i64 %r1168)
  store i64 %r1169, ptr %t1170
  store i64 102, ptr %t1171
  %r1172 = load i64, ptr %t1171
  %r1173 = call i64 @rt_err(i64 %r1172)
  store i64 %r1173, ptr %t1174
  store i64 32, ptr %t1175
  %r1176 = load i64, ptr %t1175
  %r1177 = call i64 @rt_err(i64 %r1176)
  store i64 %r1177, ptr %t1178
  store i64 98, ptr %t1179
  %r1180 = load i64, ptr %t1179
  %r1181 = call i64 @rt_err(i64 %r1180)
  store i64 %r1181, ptr %t1182
  store i64 111, ptr %t1183
  %r1184 = load i64, ptr %t1183
  %r1185 = call i64 @rt_err(i64 %r1184)
  store i64 %r1185, ptr %t1186
  store i64 117, ptr %t1187
  %r1188 = load i64, ptr %t1187
  %r1189 = call i64 @rt_err(i64 %r1188)
  store i64 %r1189, ptr %t1190
  store i64 110, ptr %t1191
  %r1192 = load i64, ptr %t1191
  %r1193 = call i64 @rt_err(i64 %r1192)
  store i64 %r1193, ptr %t1194
  store i64 100, ptr %t1195
  %r1196 = load i64, ptr %t1195
  %r1197 = call i64 @rt_err(i64 %r1196)
  store i64 %r1197, ptr %t1198
  store i64 115, ptr %t1199
  %r1200 = load i64, ptr %t1199
  %r1201 = call i64 @rt_err(i64 %r1200)
  store i64 %r1201, ptr %t1202
  ret i64 0
}
define i64 @rt_m_utf8() {
entry:
  %t1203 = alloca i64
  %t1206 = alloca i64
  %t1207 = alloca i64
  %t1210 = alloca i64
  %t1211 = alloca i64
  %t1214 = alloca i64
  %t1215 = alloca i64
  %t1218 = alloca i64
  %t1219 = alloca i64
  %t1222 = alloca i64
  %t1223 = alloca i64
  %t1226 = alloca i64
  %t1227 = alloca i64
  %t1230 = alloca i64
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
  %t1287 = alloca i64
  %t1290 = alloca i64
  store i64 105, ptr %t1203
  %r1204 = load i64, ptr %t1203
  %r1205 = call i64 @rt_err(i64 %r1204)
  store i64 %r1205, ptr %t1206
  store i64 110, ptr %t1207
  %r1208 = load i64, ptr %t1207
  %r1209 = call i64 @rt_err(i64 %r1208)
  store i64 %r1209, ptr %t1210
  store i64 118, ptr %t1211
  %r1212 = load i64, ptr %t1211
  %r1213 = call i64 @rt_err(i64 %r1212)
  store i64 %r1213, ptr %t1214
  store i64 97, ptr %t1215
  %r1216 = load i64, ptr %t1215
  %r1217 = call i64 @rt_err(i64 %r1216)
  store i64 %r1217, ptr %t1218
  store i64 108, ptr %t1219
  %r1220 = load i64, ptr %t1219
  %r1221 = call i64 @rt_err(i64 %r1220)
  store i64 %r1221, ptr %t1222
  store i64 105, ptr %t1223
  %r1224 = load i64, ptr %t1223
  %r1225 = call i64 @rt_err(i64 %r1224)
  store i64 %r1225, ptr %t1226
  store i64 100, ptr %t1227
  %r1228 = load i64, ptr %t1227
  %r1229 = call i64 @rt_err(i64 %r1228)
  store i64 %r1229, ptr %t1230
  store i64 32, ptr %t1231
  %r1232 = load i64, ptr %t1231
  %r1233 = call i64 @rt_err(i64 %r1232)
  store i64 %r1233, ptr %t1234
  store i64 85, ptr %t1235
  %r1236 = load i64, ptr %t1235
  %r1237 = call i64 @rt_err(i64 %r1236)
  store i64 %r1237, ptr %t1238
  store i64 84, ptr %t1239
  %r1240 = load i64, ptr %t1239
  %r1241 = call i64 @rt_err(i64 %r1240)
  store i64 %r1241, ptr %t1242
  store i64 70, ptr %t1243
  %r1244 = load i64, ptr %t1243
  %r1245 = call i64 @rt_err(i64 %r1244)
  store i64 %r1245, ptr %t1246
  store i64 45, ptr %t1247
  %r1248 = load i64, ptr %t1247
  %r1249 = call i64 @rt_err(i64 %r1248)
  store i64 %r1249, ptr %t1250
  store i64 56, ptr %t1251
  %r1252 = load i64, ptr %t1251
  %r1253 = call i64 @rt_err(i64 %r1252)
  store i64 %r1253, ptr %t1254
  store i64 32, ptr %t1255
  %r1256 = load i64, ptr %t1255
  %r1257 = call i64 @rt_err(i64 %r1256)
  store i64 %r1257, ptr %t1258
  store i64 98, ptr %t1259
  %r1260 = load i64, ptr %t1259
  %r1261 = call i64 @rt_err(i64 %r1260)
  store i64 %r1261, ptr %t1262
  store i64 111, ptr %t1263
  %r1264 = load i64, ptr %t1263
  %r1265 = call i64 @rt_err(i64 %r1264)
  store i64 %r1265, ptr %t1266
  store i64 117, ptr %t1267
  %r1268 = load i64, ptr %t1267
  %r1269 = call i64 @rt_err(i64 %r1268)
  store i64 %r1269, ptr %t1270
  store i64 110, ptr %t1271
  %r1272 = load i64, ptr %t1271
  %r1273 = call i64 @rt_err(i64 %r1272)
  store i64 %r1273, ptr %t1274
  store i64 100, ptr %t1275
  %r1276 = load i64, ptr %t1275
  %r1277 = call i64 @rt_err(i64 %r1276)
  store i64 %r1277, ptr %t1278
  store i64 97, ptr %t1279
  %r1280 = load i64, ptr %t1279
  %r1281 = call i64 @rt_err(i64 %r1280)
  store i64 %r1281, ptr %t1282
  store i64 114, ptr %t1283
  %r1284 = load i64, ptr %t1283
  %r1285 = call i64 @rt_err(i64 %r1284)
  store i64 %r1285, ptr %t1286
  store i64 121, ptr %t1287
  %r1288 = load i64, ptr %t1287
  %r1289 = call i64 @rt_err(i64 %r1288)
  store i64 %r1289, ptr %t1290
  ret i64 0
}
define i64 @rt_m_prefix() {
entry:
  %t1291 = alloca i64
  %t1294 = alloca i64
  %t1295 = alloca i64
  %t1300 = alloca i64
  %t1307 = alloca i64
  %t1309 = alloca i64
  %t1312 = alloca i64
  %t1303 = alloca i64
  %t1314 = alloca i64
  store i64 15, ptr %t1291
  %r1292 = load i64, ptr %t1291
  %r1293 = call i64 @rt_st(i64 %r1292)
  store i64 %r1293, ptr %t1294
  store i64 0, ptr %t1295
  %r1296 = load i64, ptr %t1294
  %r1297 = load i64, ptr %t1295
  %r1298 = icmp eq i64 %r1296, %r1297
  %r1299 = zext i1 %r1298 to i64
  store i64 %r1299, ptr %t1300
  %r1301 = load i64, ptr %t1300
  %r1302 = icmp ne i64 %r1301, 0
  store i64 zeroinitializer, ptr %t1303
  br i1 %r1302, label %L1304, label %L1306
L1304:
  store i64 15, ptr %t1307
  %r1308 = load i64, ptr %t1307
  store i64 1, ptr %t1309
  %r1310 = load i64, ptr %t1309
  %r1311 = call i64 @rt_set_st(i64 %r1308,i64 %r1310)
  store i64 %r1311, ptr %t1312
  call void @tr_panic_enter()
  store i64 0, ptr %t1303
  br label %L1306
L1306:
  %r1313 = call i64 @rt_m_prefix_text()
  store i64 %r1313, ptr %t1314
  ret i64 0
}
define i64 @rt_m_prefix_text() {
entry:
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
  store i64 116, ptr %t1315
  %r1316 = load i64, ptr %t1315
  %r1317 = call i64 @rt_err(i64 %r1316)
  store i64 %r1317, ptr %t1318
  store i64 114, ptr %t1319
  %r1320 = load i64, ptr %t1319
  %r1321 = call i64 @rt_err(i64 %r1320)
  store i64 %r1321, ptr %t1322
  store i64 97, ptr %t1323
  %r1324 = load i64, ptr %t1323
  %r1325 = call i64 @rt_err(i64 %r1324)
  store i64 %r1325, ptr %t1326
  store i64 105, ptr %t1327
  %r1328 = load i64, ptr %t1327
  %r1329 = call i64 @rt_err(i64 %r1328)
  store i64 %r1329, ptr %t1330
  store i64 110, ptr %t1331
  %r1332 = load i64, ptr %t1331
  %r1333 = call i64 @rt_err(i64 %r1332)
  store i64 %r1333, ptr %t1334
  store i64 58, ptr %t1335
  %r1336 = load i64, ptr %t1335
  %r1337 = call i64 @rt_err(i64 %r1336)
  store i64 %r1337, ptr %t1338
  store i64 32, ptr %t1339
  %r1340 = load i64, ptr %t1339
  %r1341 = call i64 @rt_err(i64 %r1340)
  store i64 %r1341, ptr %t1342
  store i64 112, ptr %t1343
  %r1344 = load i64, ptr %t1343
  %r1345 = call i64 @rt_err(i64 %r1344)
  store i64 %r1345, ptr %t1346
  store i64 97, ptr %t1347
  %r1348 = load i64, ptr %t1347
  %r1349 = call i64 @rt_err(i64 %r1348)
  store i64 %r1349, ptr %t1350
  store i64 110, ptr %t1351
  %r1352 = load i64, ptr %t1351
  %r1353 = call i64 @rt_err(i64 %r1352)
  store i64 %r1353, ptr %t1354
  store i64 105, ptr %t1355
  %r1356 = load i64, ptr %t1355
  %r1357 = call i64 @rt_err(i64 %r1356)
  store i64 %r1357, ptr %t1358
  store i64 99, ptr %t1359
  %r1360 = load i64, ptr %t1359
  %r1361 = call i64 @rt_err(i64 %r1360)
  store i64 %r1361, ptr %t1362
  store i64 58, ptr %t1363
  %r1364 = load i64, ptr %t1363
  %r1365 = call i64 @rt_err(i64 %r1364)
  store i64 %r1365, ptr %t1366
  store i64 32, ptr %t1367
  %r1368 = load i64, ptr %t1367
  %r1369 = call i64 @rt_err(i64 %r1368)
  store i64 %r1369, ptr %t1370
  ret i64 0
}
define i64 @rt_m_stats_a() {
entry:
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
  store i64 116, ptr %t1371
  %r1372 = load i64, ptr %t1371
  %r1373 = call i64 @rt_err(i64 %r1372)
  store i64 %r1373, ptr %t1374
  store i64 114, ptr %t1375
  %r1376 = load i64, ptr %t1375
  %r1377 = call i64 @rt_err(i64 %r1376)
  store i64 %r1377, ptr %t1378
  store i64 97, ptr %t1379
  %r1380 = load i64, ptr %t1379
  %r1381 = call i64 @rt_err(i64 %r1380)
  store i64 %r1381, ptr %t1382
  store i64 105, ptr %t1383
  %r1384 = load i64, ptr %t1383
  %r1385 = call i64 @rt_err(i64 %r1384)
  store i64 %r1385, ptr %t1386
  store i64 110, ptr %t1387
  %r1388 = load i64, ptr %t1387
  %r1389 = call i64 @rt_err(i64 %r1388)
  store i64 %r1389, ptr %t1390
  store i64 45, ptr %t1391
  %r1392 = load i64, ptr %t1391
  %r1393 = call i64 @rt_err(i64 %r1392)
  store i64 %r1393, ptr %t1394
  store i64 115, ptr %t1395
  %r1396 = load i64, ptr %t1395
  %r1397 = call i64 @rt_err(i64 %r1396)
  store i64 %r1397, ptr %t1398
  store i64 116, ptr %t1399
  %r1400 = load i64, ptr %t1399
  %r1401 = call i64 @rt_err(i64 %r1400)
  store i64 %r1401, ptr %t1402
  store i64 97, ptr %t1403
  %r1404 = load i64, ptr %t1403
  %r1405 = call i64 @rt_err(i64 %r1404)
  store i64 %r1405, ptr %t1406
  store i64 116, ptr %t1407
  %r1408 = load i64, ptr %t1407
  %r1409 = call i64 @rt_err(i64 %r1408)
  store i64 %r1409, ptr %t1410
  store i64 115, ptr %t1411
  %r1412 = load i64, ptr %t1411
  %r1413 = call i64 @rt_err(i64 %r1412)
  store i64 %r1413, ptr %t1414
  store i64 58, ptr %t1415
  %r1416 = load i64, ptr %t1415
  %r1417 = call i64 @rt_err(i64 %r1416)
  store i64 %r1417, ptr %t1418
  store i64 32, ptr %t1419
  %r1420 = load i64, ptr %t1419
  %r1421 = call i64 @rt_err(i64 %r1420)
  store i64 %r1421, ptr %t1422
  store i64 108, ptr %t1423
  %r1424 = load i64, ptr %t1423
  %r1425 = call i64 @rt_err(i64 %r1424)
  store i64 %r1425, ptr %t1426
  store i64 105, ptr %t1427
  %r1428 = load i64, ptr %t1427
  %r1429 = call i64 @rt_err(i64 %r1428)
  store i64 %r1429, ptr %t1430
  store i64 118, ptr %t1431
  %r1432 = load i64, ptr %t1431
  %r1433 = call i64 @rt_err(i64 %r1432)
  store i64 %r1433, ptr %t1434
  store i64 101, ptr %t1435
  %r1436 = load i64, ptr %t1435
  %r1437 = call i64 @rt_err(i64 %r1436)
  store i64 %r1437, ptr %t1438
  store i64 32, ptr %t1439
  %r1440 = load i64, ptr %t1439
  %r1441 = call i64 @rt_err(i64 %r1440)
  store i64 %r1441, ptr %t1442
  store i64 115, ptr %t1443
  %r1444 = load i64, ptr %t1443
  %r1445 = call i64 @rt_err(i64 %r1444)
  store i64 %r1445, ptr %t1446
  store i64 116, ptr %t1447
  %r1448 = load i64, ptr %t1447
  %r1449 = call i64 @rt_err(i64 %r1448)
  store i64 %r1449, ptr %t1450
  store i64 114, ptr %t1451
  %r1452 = load i64, ptr %t1451
  %r1453 = call i64 @rt_err(i64 %r1452)
  store i64 %r1453, ptr %t1454
  store i64 105, ptr %t1455
  %r1456 = load i64, ptr %t1455
  %r1457 = call i64 @rt_err(i64 %r1456)
  store i64 %r1457, ptr %t1458
  store i64 110, ptr %t1459
  %r1460 = load i64, ptr %t1459
  %r1461 = call i64 @rt_err(i64 %r1460)
  store i64 %r1461, ptr %t1462
  store i64 103, ptr %t1463
  %r1464 = load i64, ptr %t1463
  %r1465 = call i64 @rt_err(i64 %r1464)
  store i64 %r1465, ptr %t1466
  store i64 115, ptr %t1467
  %r1468 = load i64, ptr %t1467
  %r1469 = call i64 @rt_err(i64 %r1468)
  store i64 %r1469, ptr %t1470
  store i64 61, ptr %t1471
  %r1472 = load i64, ptr %t1471
  %r1473 = call i64 @rt_err(i64 %r1472)
  store i64 %r1473, ptr %t1474
  ret i64 0
}
define i64 @rt_m_stats_b() {
entry:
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
  store i64 32, ptr %t1475
  %r1476 = load i64, ptr %t1475
  %r1477 = call i64 @rt_err(i64 %r1476)
  store i64 %r1477, ptr %t1478
  store i64 118, ptr %t1479
  %r1480 = load i64, ptr %t1479
  %r1481 = call i64 @rt_err(i64 %r1480)
  store i64 %r1481, ptr %t1482
  store i64 101, ptr %t1483
  %r1484 = load i64, ptr %t1483
  %r1485 = call i64 @rt_err(i64 %r1484)
  store i64 %r1485, ptr %t1486
  store i64 99, ptr %t1487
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
define i64 @rt_m_stats_c() {
entry:
  %t1499 = alloca i64
  %t1502 = alloca i64
  %t1503 = alloca i64
  %t1506 = alloca i64
  %t1507 = alloca i64
  %t1510 = alloca i64
  %t1511 = alloca i64
  %t1514 = alloca i64
  %t1515 = alloca i64
  %t1518 = alloca i64
  %t1519 = alloca i64
  %t1522 = alloca i64
  %t1523 = alloca i64
  %t1526 = alloca i64
  store i64 32, ptr %t1499
  %r1500 = load i64, ptr %t1499
  %r1501 = call i64 @rt_err(i64 %r1500)
  store i64 %r1501, ptr %t1502
  store i64 98, ptr %t1503
  %r1504 = load i64, ptr %t1503
  %r1505 = call i64 @rt_err(i64 %r1504)
  store i64 %r1505, ptr %t1506
  store i64 111, ptr %t1507
  %r1508 = load i64, ptr %t1507
  %r1509 = call i64 @rt_err(i64 %r1508)
  store i64 %r1509, ptr %t1510
  store i64 120, ptr %t1511
  %r1512 = load i64, ptr %t1511
  %r1513 = call i64 @rt_err(i64 %r1512)
  store i64 %r1513, ptr %t1514
  store i64 101, ptr %t1515
  %r1516 = load i64, ptr %t1515
  %r1517 = call i64 @rt_err(i64 %r1516)
  store i64 %r1517, ptr %t1518
  store i64 115, ptr %t1519
  %r1520 = load i64, ptr %t1519
  %r1521 = call i64 @rt_err(i64 %r1520)
  store i64 %r1521, ptr %t1522
  store i64 61, ptr %t1523
  %r1524 = load i64, ptr %t1523
  %r1525 = call i64 @rt_err(i64 %r1524)
  store i64 %r1525, ptr %t1526
  ret i64 0
}
define i64 @rt_m_stats_d() {
entry:
  %t1527 = alloca i64
  %t1530 = alloca i64
  %t1531 = alloca i64
  %t1534 = alloca i64
  %t1535 = alloca i64
  %t1538 = alloca i64
  %t1539 = alloca i64
  %t1542 = alloca i64
  %t1543 = alloca i64
  %t1546 = alloca i64
  %t1547 = alloca i64
  %t1550 = alloca i64
  %t1551 = alloca i64
  %t1554 = alloca i64
  %t1555 = alloca i64
  %t1558 = alloca i64
  %t1559 = alloca i64
  %t1562 = alloca i64
  %t1563 = alloca i64
  %t1566 = alloca i64
  %t1567 = alloca i64
  %t1570 = alloca i64
  %t1571 = alloca i64
  %t1574 = alloca i64
  %t1575 = alloca i64
  %t1578 = alloca i64
  %t1579 = alloca i64
  %t1582 = alloca i64
  store i64 32, ptr %t1527
  %r1528 = load i64, ptr %t1527
  %r1529 = call i64 @rt_err(i64 %r1528)
  store i64 %r1529, ptr %t1530
  store i64 104, ptr %t1531
  %r1532 = load i64, ptr %t1531
  %r1533 = call i64 @rt_err(i64 %r1532)
  store i64 %r1533, ptr %t1534
  store i64 105, ptr %t1535
  %r1536 = load i64, ptr %t1535
  %r1537 = call i64 @rt_err(i64 %r1536)
  store i64 %r1537, ptr %t1538
  store i64 103, ptr %t1539
  %r1540 = load i64, ptr %t1539
  %r1541 = call i64 @rt_err(i64 %r1540)
  store i64 %r1541, ptr %t1542
  store i64 104, ptr %t1543
  %r1544 = load i64, ptr %t1543
  %r1545 = call i64 @rt_err(i64 %r1544)
  store i64 %r1545, ptr %t1546
  store i64 32, ptr %t1547
  %r1548 = load i64, ptr %t1547
  %r1549 = call i64 @rt_err(i64 %r1548)
  store i64 %r1549, ptr %t1550
  store i64 115, ptr %t1551
  %r1552 = load i64, ptr %t1551
  %r1553 = call i64 @rt_err(i64 %r1552)
  store i64 %r1553, ptr %t1554
  store i64 116, ptr %t1555
  %r1556 = load i64, ptr %t1555
  %r1557 = call i64 @rt_err(i64 %r1556)
  store i64 %r1557, ptr %t1558
  store i64 114, ptr %t1559
  %r1560 = load i64, ptr %t1559
  %r1561 = call i64 @rt_err(i64 %r1560)
  store i64 %r1561, ptr %t1562
  store i64 105, ptr %t1563
  %r1564 = load i64, ptr %t1563
  %r1565 = call i64 @rt_err(i64 %r1564)
  store i64 %r1565, ptr %t1566
  store i64 110, ptr %t1567
  %r1568 = load i64, ptr %t1567
  %r1569 = call i64 @rt_err(i64 %r1568)
  store i64 %r1569, ptr %t1570
  store i64 103, ptr %t1571
  %r1572 = load i64, ptr %t1571
  %r1573 = call i64 @rt_err(i64 %r1572)
  store i64 %r1573, ptr %t1574
  store i64 115, ptr %t1575
  %r1576 = load i64, ptr %t1575
  %r1577 = call i64 @rt_err(i64 %r1576)
  store i64 %r1577, ptr %t1578
  store i64 61, ptr %t1579
  %r1580 = load i64, ptr %t1579
  %r1581 = call i64 @rt_err(i64 %r1580)
  store i64 %r1581, ptr %t1582
  ret i64 0
}
define i64 @rt_err_cstr(i64 %a57) {
entry:
  %t1583 = alloca i64
  %t1585 = alloca i64
  %t1587 = alloca i64
  %t1591 = alloca i64
  %t1594 = alloca i64
  %t1596 = alloca i64
  %t1598 = alloca i64
  %t1599 = alloca i64
  %t1604 = alloca i64
  %t1607 = alloca i64
  %t1613 = alloca i64
  %t1616 = alloca i64
  %t1617 = alloca i64
  %t1621 = alloca i64
  store i64 %a57, ptr %t1583
  %r1584 = load i64, ptr %t1583
  store i64 %r1584, ptr %t1585
  %r1586 = load i64, ptr %t1585
  store i64 %r1586, ptr %t1587
  br label %L1588
L1588:
  %r1590 = load i64, ptr %t1587
  store i64 %r1590, ptr %t1591
  %r1592 = load i64, ptr %t1591
  %r1593 = call i64 @rt_peek8(i64 %r1592)
  store i64 %r1593, ptr %t1594
  %r1595 = load i64, ptr %t1594
  store i64 %r1595, ptr %t1596
  %r1597 = load i64, ptr %t1596
  store i64 %r1597, ptr %t1598
  store i64 0, ptr %t1599
  %r1600 = load i64, ptr %t1598
  %r1601 = load i64, ptr %t1599
  %r1602 = icmp eq i64 %r1600, %r1601
  %r1603 = zext i1 %r1602 to i64
  store i64 %r1603, ptr %t1604
  %r1605 = load i64, ptr %t1604
  %r1606 = icmp ne i64 %r1605, 0
  store i64 zeroinitializer, ptr %t1607
  br i1 %r1606, label %L1608, label %L1610
L1608:
  br label %L1589
L1611:
  store i64 0, ptr %t1607
  br label %L1610
L1610:
  %r1612 = load i64, ptr %t1596
  store i64 %r1612, ptr %t1613
  %r1614 = load i64, ptr %t1613
  %r1615 = call i64 @rt_err(i64 %r1614)
  store i64 %r1615, ptr %t1616
  store i64 1, ptr %t1617
  %r1618 = load i64, ptr %t1587
  %r1619 = load i64, ptr %t1617
  %r1620 = call i64 @rt_wadd(i64 %r1618, i64 %r1619, i64 7)
  store i64 %r1620, ptr %t1621
  %r1622 = load i64, ptr %t1621
  store i64 %r1622, ptr %t1587
  br label %L1588
L1589:
  ret i64 0
}
define i64 @rt_err_int(i64 %a58) {
entry:
  %t1623 = alloca i64
  %t1625 = alloca i64
  %t1626 = alloca i64
  %t1631 = alloca i64
  %t1638 = alloca i64
  %t1641 = alloca i64
  %t1643 = alloca i64
  %t1644 = alloca i64
  %t1649 = alloca i64
  %t1657 = alloca i64
  %t1658 = alloca i64
  %t1662 = alloca i64
  %t1665 = alloca i64
  %t1652 = alloca i64
  %t1666 = alloca i64
  %t1668 = alloca i64
  %t1669 = alloca i64
  %t1673 = alloca i64
  %t1677 = alloca i64
  %t1680 = alloca i64
  %t1634 = alloca i64
  %t1683 = alloca i64
  %t1684 = alloca i64
  %t1689 = alloca i64
  %t1697 = alloca i64
  %t1698 = alloca i64
  %t1702 = alloca i64
  %t1705 = alloca i64
  %t1692 = alloca i64
  %t1706 = alloca i64
  %t1708 = alloca i64
  %t1709 = alloca i64
  %t1713 = alloca i64
  %t1717 = alloca i64
  %t1720 = alloca i64
  store i64 %a58, ptr %t1623
  %r1624 = load i64, ptr %t1623
  store i64 %r1624, ptr %t1625
  store i64 0, ptr %t1626
  %r1627 = load i64, ptr %t1625
  %r1628 = load i64, ptr %t1626
  %r1629 = icmp slt i64 %r1627, %r1628
  %r1630 = zext i1 %r1629 to i64
  store i64 %r1630, ptr %t1631
  %r1632 = load i64, ptr %t1631
  %r1633 = icmp ne i64 %r1632, 0
  store i64 zeroinitializer, ptr %t1634
  br i1 %r1633, label %L1635, label %L1637
L1635:
  store i64 45, ptr %t1638
  %r1639 = load i64, ptr %t1638
  %r1640 = call i64 @rt_err(i64 %r1639)
  store i64 %r1640, ptr %t1641
  %r1642 = load i64, ptr %t1623
  store i64 %r1642, ptr %t1643
  store i64 -10, ptr %t1644
  %r1645 = load i64, ptr %t1643
  %r1646 = load i64, ptr %t1644
  %r1647 = icmp sle i64 %r1645, %r1646
  %r1648 = zext i1 %r1647 to i64
  store i64 %r1648, ptr %t1649
  %r1650 = load i64, ptr %t1649
  %r1651 = icmp ne i64 %r1650, 0
  store i64 zeroinitializer, ptr %t1652
  br i1 %r1651, label %L1653, label %L1655
L1653:
  %r1656 = load i64, ptr %t1623
  store i64 %r1656, ptr %t1657
  store i64 10, ptr %t1658
  %r1659 = load i64, ptr %t1657
  %r1660 = load i64, ptr %t1658
  %r1661 = call i64 @rt_wquotient(i64 %r1659, i64 %r1660, i64 7)
  store i64 %r1661, ptr %t1662
  %r1663 = load i64, ptr %t1662
  %r1664 = call i64 @rt_err_digits_neg(i64 %r1663)
  store i64 %r1664, ptr %t1665
  store i64 0, ptr %t1652
  br label %L1655
L1655:
  store i64 48, ptr %t1666
  %r1667 = load i64, ptr %t1623
  store i64 %r1667, ptr %t1668
  store i64 10, ptr %t1669
  %r1670 = load i64, ptr %t1668
  %r1671 = load i64, ptr %t1669
  %r1672 = call i64 @rt_wremainder(i64 %r1670, i64 %r1671, i64 7)
  store i64 %r1672, ptr %t1673
  %r1674 = load i64, ptr %t1666
  %r1675 = load i64, ptr %t1673
  %r1676 = call i64 @rt_wsub(i64 %r1674, i64 %r1675, i64 7)
  store i64 %r1676, ptr %t1677
  %r1678 = load i64, ptr %t1677
  %r1679 = call i64 @rt_err(i64 %r1678)
  store i64 %r1679, ptr %t1680
  ret i64 0
L1681:
  store i64 0, ptr %t1634
  br label %L1637
L1637:
  %r1682 = load i64, ptr %t1623
  store i64 %r1682, ptr %t1683
  store i64 10, ptr %t1684
  %r1685 = load i64, ptr %t1683
  %r1686 = load i64, ptr %t1684
  %r1687 = icmp sge i64 %r1685, %r1686
  %r1688 = zext i1 %r1687 to i64
  store i64 %r1688, ptr %t1689
  %r1690 = load i64, ptr %t1689
  %r1691 = icmp ne i64 %r1690, 0
  store i64 zeroinitializer, ptr %t1692
  br i1 %r1691, label %L1693, label %L1695
L1693:
  %r1696 = load i64, ptr %t1623
  store i64 %r1696, ptr %t1697
  store i64 10, ptr %t1698
  %r1699 = load i64, ptr %t1697
  %r1700 = load i64, ptr %t1698
  %r1701 = call i64 @rt_wquotient(i64 %r1699, i64 %r1700, i64 7)
  store i64 %r1701, ptr %t1702
  %r1703 = load i64, ptr %t1702
  %r1704 = call i64 @rt_err_int(i64 %r1703)
  store i64 %r1704, ptr %t1705
  store i64 0, ptr %t1692
  br label %L1695
L1695:
  store i64 48, ptr %t1706
  %r1707 = load i64, ptr %t1623
  store i64 %r1707, ptr %t1708
  store i64 10, ptr %t1709
  %r1710 = load i64, ptr %t1708
  %r1711 = load i64, ptr %t1709
  %r1712 = call i64 @rt_wremainder(i64 %r1710, i64 %r1711, i64 7)
  store i64 %r1712, ptr %t1713
  %r1714 = load i64, ptr %t1706
  %r1715 = load i64, ptr %t1713
  %r1716 = call i64 @rt_wadd(i64 %r1714, i64 %r1715, i64 7)
  store i64 %r1716, ptr %t1717
  %r1718 = load i64, ptr %t1717
  %r1719 = call i64 @rt_err(i64 %r1718)
  store i64 %r1719, ptr %t1720
  ret i64 0
}
define i64 @rt_err_digits_neg(i64 %a59) {
entry:
  %t1721 = alloca i64
  %t1723 = alloca i64
  %t1724 = alloca i64
  %t1729 = alloca i64
  %t1737 = alloca i64
  %t1738 = alloca i64
  %t1742 = alloca i64
  %t1745 = alloca i64
  %t1732 = alloca i64
  %t1746 = alloca i64
  %t1748 = alloca i64
  %t1749 = alloca i64
  %t1753 = alloca i64
  %t1757 = alloca i64
  %t1760 = alloca i64
  store i64 %a59, ptr %t1721
  %r1722 = load i64, ptr %t1721
  store i64 %r1722, ptr %t1723
  store i64 -10, ptr %t1724
  %r1725 = load i64, ptr %t1723
  %r1726 = load i64, ptr %t1724
  %r1727 = icmp sle i64 %r1725, %r1726
  %r1728 = zext i1 %r1727 to i64
  store i64 %r1728, ptr %t1729
  %r1730 = load i64, ptr %t1729
  %r1731 = icmp ne i64 %r1730, 0
  store i64 zeroinitializer, ptr %t1732
  br i1 %r1731, label %L1733, label %L1735
L1733:
  %r1736 = load i64, ptr %t1721
  store i64 %r1736, ptr %t1737
  store i64 10, ptr %t1738
  %r1739 = load i64, ptr %t1737
  %r1740 = load i64, ptr %t1738
  %r1741 = call i64 @rt_wquotient(i64 %r1739, i64 %r1740, i64 7)
  store i64 %r1741, ptr %t1742
  %r1743 = load i64, ptr %t1742
  %r1744 = call i64 @rt_err_digits_neg(i64 %r1743)
  store i64 %r1744, ptr %t1745
  store i64 0, ptr %t1732
  br label %L1735
L1735:
  store i64 48, ptr %t1746
  %r1747 = load i64, ptr %t1721
  store i64 %r1747, ptr %t1748
  store i64 10, ptr %t1749
  %r1750 = load i64, ptr %t1748
  %r1751 = load i64, ptr %t1749
  %r1752 = call i64 @rt_wremainder(i64 %r1750, i64 %r1751, i64 7)
  store i64 %r1752, ptr %t1753
  %r1754 = load i64, ptr %t1746
  %r1755 = load i64, ptr %t1753
  %r1756 = call i64 @rt_wsub(i64 %r1754, i64 %r1755, i64 7)
  store i64 %r1756, ptr %t1757
  %r1758 = load i64, ptr %t1757
  %r1759 = call i64 @rt_err(i64 %r1758)
  store i64 %r1759, ptr %t1760
  ret i64 0
}
define i64 @rt_die() {
entry:
  %t1761 = alloca i64
  %t1764 = alloca i64
  %t1765 = alloca i64
  %t1768 = alloca i64
  %t1769 = alloca i64
  store i64 10, ptr %t1761
  %r1762 = load i64, ptr %t1761
  %r1763 = call i64 @rt_err(i64 %r1762)
  store i64 %r1763, ptr %t1764
  store i64 101, ptr %t1765
  %r1766 = load i64, ptr %t1765
  %r1767 = call i64 @rt_quit(i64 %r1766)
  store i64 %r1767, ptr %t1768
  store i64 0, ptr %t1769
  %r1770 = load i64, ptr %t1769
  ret i64 %r1770
}
define i64 @rt_panic_train(i64 %a60) {
entry:
  %t1771 = alloca i64
  %t1773 = alloca i64
  %t1775 = alloca i64
  %t1778 = alloca i64
  %t1780 = alloca i64
  store i64 %a60, ptr %t1771
  %r1772 = call i64 @rt_m_prefix()
  store i64 %r1772, ptr %t1773
  %r1774 = load i64, ptr %t1771
  store i64 %r1774, ptr %t1775
  %r1776 = load i64, ptr %t1775
  %r1777 = call i64 @rt_err_cstr(i64 %r1776)
  store i64 %r1777, ptr %t1778
  %r1779 = call i64 @rt_die()
  store i64 %r1779, ptr %t1780
  %r1781 = load i64, ptr %t1780
  ret i64 %r1781
}
define i64 @rt_demand(i64 %a61,i64 %a62) {
entry:
  %t1782 = alloca i64
  %t1783 = alloca i64
  %t1785 = alloca i64
  %t1786 = alloca i64
  %t1791 = alloca i64
  %t1798 = alloca i64
  %t1794 = alloca i64
  %t1802 = alloca i64
  %t1805 = alloca i64
  store i64 %a61, ptr %t1782
  store i64 %a62, ptr %t1783
  %r1784 = load i64, ptr %t1782
  store i64 %r1784, ptr %t1785
  store i64 0, ptr %t1786
  %r1787 = load i64, ptr %t1785
  %r1788 = load i64, ptr %t1786
  %r1789 = icmp ne i64 %r1787, %r1788
  %r1790 = zext i1 %r1789 to i64
  store i64 %r1790, ptr %t1791
  %r1792 = load i64, ptr %t1791
  %r1793 = icmp ne i64 %r1792, 0
  store i64 zeroinitializer, ptr %t1794
  br i1 %r1793, label %L1795, label %L1797
L1795:
  store i64 0, ptr %t1798
  %r1799 = load i64, ptr %t1798
  ret i64 %r1799
L1800:
  store i64 0, ptr %t1794
  br label %L1797
L1797:
  %r1801 = load i64, ptr %t1783
  store i64 %r1801, ptr %t1802
  %r1803 = load i64, ptr %t1802
  %r1804 = call i64 @rt_panic_train(i64 %r1803)
  store i64 %r1804, ptr %t1805
  %r1806 = load i64, ptr %t1805
  ret i64 %r1806
}
define i64 @rt_sv_fail() {
entry:
  %t1808 = alloca i64
  %t1810 = alloca i64
  %t1812 = alloca i64
  %r1807 = call i64 @rt_m_prefix()
  store i64 %r1807, ptr %t1808
  %r1809 = call i64 @rt_m_alloc()
  store i64 %r1809, ptr %t1810
  %r1811 = call i64 @rt_die()
  store i64 %r1811, ptr %t1812
  %r1813 = load i64, ptr %t1812
  ret i64 %r1813
}
define i64 @rt_max_word() {
entry:
  %t1814 = alloca i64
  store i64 9223372036854775807, ptr %t1814
  %r1815 = load i64, ptr %t1814
  ret i64 %r1815
}
define i64 @rt_grown_cap(i64 %a63,i64 %a64,i64 %a65) {
entry:
  %t1816 = alloca i64
  %t1817 = alloca i64
  %t1818 = alloca i64
  %t1820 = alloca i64
  %t1822 = alloca i64
  %t1824 = alloca i64
  %t1826 = alloca i64
  %t1831 = alloca i64
  %t1839 = alloca i64
  %t1834 = alloca i64
  %t1845 = alloca i64
  %t1847 = alloca i64
  %t1852 = alloca i64
  %t1856 = alloca i64
  %t1858 = alloca i64
  %t1859 = alloca i64
  %t1863 = alloca i64
  %t1868 = alloca i64
  %t1876 = alloca i64
  %t1871 = alloca i64
  %t1877 = alloca i64
  %t1881 = alloca i64
  %t1884 = alloca i64
  store i64 %a63, ptr %t1816
  store i64 %a64, ptr %t1817
  store i64 %a65, ptr %t1818
  %r1819 = load i64, ptr %t1816
  store i64 %r1819, ptr %t1820
  %r1821 = load i64, ptr %t1820
  store i64 %r1821, ptr %t1822
  %r1823 = load i64, ptr %t1822
  store i64 %r1823, ptr %t1824
  %r1825 = load i64, ptr %t1818
  store i64 %r1825, ptr %t1826
  %r1827 = load i64, ptr %t1824
  %r1828 = load i64, ptr %t1826
  %r1829 = icmp slt i64 %r1827, %r1828
  %r1830 = zext i1 %r1829 to i64
  store i64 %r1830, ptr %t1831
  %r1832 = load i64, ptr %t1831
  %r1833 = icmp ne i64 %r1832, 0
  store i64 zeroinitializer, ptr %t1834
  br i1 %r1833, label %L1835, label %L1837
L1835:
  %r1838 = load i64, ptr %t1818
  store i64 %r1838, ptr %t1839
  %r1840 = load i64, ptr %t1839
  store i64 %r1840, ptr %t1822
  store i64 0, ptr %t1834
  br label %L1837
L1837:
  br label %L1841
L1841:
  %r1844 = load i64, ptr %t1822
  store i64 %r1844, ptr %t1845
  %r1846 = load i64, ptr %t1817
  store i64 %r1846, ptr %t1847
  %r1848 = load i64, ptr %t1845
  %r1849 = load i64, ptr %t1847
  %r1850 = icmp slt i64 %r1848, %r1849
  %r1851 = zext i1 %r1850 to i64
  store i64 %r1851, ptr %t1852
  %r1853 = load i64, ptr %t1852
  %r1854 = icmp ne i64 %r1853, 0
  br i1 %r1854, label %L1842, label %L1843
L1842:
  %r1855 = load i64, ptr %t1822
  store i64 %r1855, ptr %t1856
  %r1857 = call i64 @rt_max_word()
  store i64 %r1857, ptr %t1858
  store i64 2, ptr %t1859
  %r1860 = load i64, ptr %t1858
  %r1861 = load i64, ptr %t1859
  %r1862 = call i64 @rt_wquotient(i64 %r1860, i64 %r1861, i64 7)
  store i64 %r1862, ptr %t1863
  %r1864 = load i64, ptr %t1856
  %r1865 = load i64, ptr %t1863
  %r1866 = icmp sgt i64 %r1864, %r1865
  %r1867 = zext i1 %r1866 to i64
  store i64 %r1867, ptr %t1868
  %r1869 = load i64, ptr %t1868
  %r1870 = icmp ne i64 %r1869, 0
  store i64 zeroinitializer, ptr %t1871
  br i1 %r1870, label %L1872, label %L1874
L1872:
  %r1875 = call i64 @rt_sv_fail()
  store i64 %r1875, ptr %t1876
  store i64 0, ptr %t1871
  br label %L1874
L1874:
  store i64 2, ptr %t1877
  %r1878 = load i64, ptr %t1822
  %r1879 = load i64, ptr %t1877
  %r1880 = call i64 @rt_wmul(i64 %r1878, i64 %r1879, i64 7)
  store i64 %r1880, ptr %t1881
  %r1882 = load i64, ptr %t1881
  store i64 %r1882, ptr %t1822
  br label %L1841
L1843:
  %r1883 = load i64, ptr %t1822
  store i64 %r1883, ptr %t1884
  %r1885 = load i64, ptr %t1884
  ret i64 %r1885
}
define i64 @rt_resize(i64 %a66,i64 %a67) {
entry:
  %t1886 = alloca i64
  %t1887 = alloca i64
  %t1889 = alloca i64
  %t1892 = alloca i64
  %t1897 = alloca i64
  %t1899 = alloca i64
  %t1901 = alloca i64
  %t1902 = alloca i64
  %t1907 = alloca i64
  %t1915 = alloca i64
  %t1910 = alloca i64
  %t1917 = alloca i64
  store i64 %a66, ptr %t1886
  store i64 %a67, ptr %t1887
  %r1888 = load i64, ptr %t1886
  store i64 %r1888, ptr %t1889
  %r1890 = load i64, ptr %t1889
  %r1891 = load i64, ptr %t1887
  store i64 %r1891, ptr %t1892
  %r1893 = load i64, ptr %t1892
  %r1894 = load i64, ptr %t1889
  %r1895 = load i64, ptr %t1892
  %r1896 = call i64 @realloc(i64 %r1894, i64 %r1895)
  store i64 %r1896, ptr %t1897
  %r1898 = load i64, ptr %t1897
  store i64 %r1898, ptr %t1899
  %r1900 = load i64, ptr %t1899
  store i64 %r1900, ptr %t1901
  store i64 0, ptr %t1902
  %r1903 = load i64, ptr %t1901
  %r1904 = load i64, ptr %t1902
  %r1905 = icmp eq i64 %r1903, %r1904
  %r1906 = zext i1 %r1905 to i64
  store i64 %r1906, ptr %t1907
  %r1908 = load i64, ptr %t1907
  %r1909 = icmp ne i64 %r1908, 0
  store i64 zeroinitializer, ptr %t1910
  br i1 %r1909, label %L1911, label %L1913
L1911:
  %r1914 = call i64 @rt_sv_fail()
  store i64 %r1914, ptr %t1915
  store i64 0, ptr %t1910
  br label %L1913
L1913:
  %r1916 = load i64, ptr %t1899
  store i64 %r1916, ptr %t1917
  %r1918 = load i64, ptr %t1917
  ret i64 %r1918
}
define i64 @rt_s_slot(i64 %a68) {
entry:
  %t1919 = alloca i64
  %t1920 = alloca i64
  %t1923 = alloca i64
  %t1925 = alloca i64
  %t1926 = alloca i64
  %t1930 = alloca i64
  %t1934 = alloca i64
  store i64 %a68, ptr %t1919
  store i64 0, ptr %t1920
  %r1921 = load i64, ptr %t1920
  %r1922 = call i64 @rt_st(i64 %r1921)
  store i64 %r1922, ptr %t1923
  %r1924 = load i64, ptr %t1919
  store i64 %r1924, ptr %t1925
  store i64 24, ptr %t1926
  %r1927 = load i64, ptr %t1925
  %r1928 = load i64, ptr %t1926
  %r1929 = call i64 @rt_wmul(i64 %r1927, i64 %r1928, i64 7)
  store i64 %r1929, ptr %t1930
  %r1931 = load i64, ptr %t1923
  %r1932 = load i64, ptr %t1930
  %r1933 = call i64 @rt_wadd(i64 %r1931, i64 %r1932, i64 7)
  store i64 %r1933, ptr %t1934
  %r1935 = load i64, ptr %t1934
  ret i64 %r1935
}
define i64 @rt_sv_handle() {
entry:
  %t1936 = alloca i64
  %t1938 = alloca i64
  %t1941 = alloca i64
  %t1942 = alloca i64
  %t1946 = alloca i64
  %t1949 = alloca i64
  %t1950 = alloca i64
  %t1953 = alloca i64
  %t1954 = alloca i64
  %t1958 = alloca i64
  %t1960 = alloca i64
  %t1962 = alloca i64
  %t1963 = alloca i64
  %t1968 = alloca i64
  %t1976 = alloca i64
  %t1979 = alloca i64
  %t1981 = alloca i64
  %t1982 = alloca i64
  %t1985 = alloca i64
  %t1988 = alloca i64
  %t1989 = alloca i64
  %t1993 = alloca i64
  %t1996 = alloca i64
  %t1998 = alloca i64
  %t2000 = alloca i64
  %t2003 = alloca i64
  %t2005 = alloca i64
  %t2006 = alloca i64
  %t2010 = alloca i64
  %t2012 = alloca i64
  %t2015 = alloca i64
  %t2017 = alloca i64
  %t2018 = alloca i64
  %t2022 = alloca i64
  %t2024 = alloca i64
  %t2027 = alloca i64
  %t2029 = alloca i64
  %t1971 = alloca i64
  %t2032 = alloca i64
  %t2035 = alloca i64
  %t2036 = alloca i64
  %t2039 = alloca i64
  %t2044 = alloca i64
  %t2051 = alloca i64
  %t2054 = alloca i64
  %t2055 = alloca i64
  %t2059 = alloca i64
  %t2061 = alloca i64
  %t2062 = alloca i64
  %t2065 = alloca i64
  %t2066 = alloca i64
  %t2071 = alloca i64
  %t2078 = alloca i64
  %t2074 = alloca i64
  %t2081 = alloca i64
  %t2083 = alloca i64
  %t2084 = alloca i64
  %t2088 = alloca i64
  %t2093 = alloca i64
  %t2101 = alloca i64
  %t2096 = alloca i64
  %t2102 = alloca i64
  %t2104 = alloca i64
  %t2107 = alloca i64
  %t2110 = alloca i64
  %t2111 = alloca i64
  %t2115 = alloca i64
  %t2118 = alloca i64
  %t2121 = alloca i64
  %t2122 = alloca i64
  %t2125 = alloca i64
  %t2128 = alloca i64
  %t2047 = alloca i64
  %t2129 = alloca i64
  %t2132 = alloca i64
  %t2134 = alloca i64
  %t2136 = alloca i64
  %t2139 = alloca i64
  %t2141 = alloca i64
  %t2143 = alloca i64
  %t2145 = alloca i64
  %t2148 = alloca i64
  %t2150 = alloca i64
  %t2151 = alloca i64
  %t2155 = alloca i64
  %t2157 = alloca i64
  %t2160 = alloca i64
  %t2162 = alloca i64
  %t2163 = alloca i64
  %t2167 = alloca i64
  %t2169 = alloca i64
  %t2172 = alloca i64
  %t2173 = alloca i64
  %t2176 = alloca i64
  %t2177 = alloca i64
  %t2181 = alloca i64
  %t2184 = alloca i64
  %t2186 = alloca i64
  store i64 4, ptr %t1936
  %r1937 = load i64, ptr %t1936
  store i64 4, ptr %t1938
  %r1939 = load i64, ptr %t1938
  %r1940 = call i64 @rt_st(i64 %r1939)
  store i64 %r1940, ptr %t1941
  store i64 1, ptr %t1942
  %r1943 = load i64, ptr %t1941
  %r1944 = load i64, ptr %t1942
  %r1945 = call i64 @rt_wadd(i64 %r1943, i64 %r1944, i64 7)
  store i64 %r1945, ptr %t1946
  %r1947 = load i64, ptr %t1946
  %r1948 = call i64 @rt_set_st(i64 %r1937,i64 %r1947)
  store i64 %r1948, ptr %t1949
  store i64 3, ptr %t1950
  %r1951 = load i64, ptr %t1950
  %r1952 = call i64 @rt_st(i64 %r1951)
  store i64 %r1952, ptr %t1953
  store i64 1, ptr %t1954
  %r1955 = load i64, ptr %t1953
  %r1956 = load i64, ptr %t1954
  %r1957 = call i64 @rt_wsub(i64 %r1955, i64 %r1956, i64 7)
  store i64 %r1957, ptr %t1958
  %r1959 = load i64, ptr %t1958
  store i64 %r1959, ptr %t1960
  %r1961 = load i64, ptr %t1960
  store i64 %r1961, ptr %t1962
  store i64 0, ptr %t1963
  %r1964 = load i64, ptr %t1962
  %r1965 = load i64, ptr %t1963
  %r1966 = icmp sge i64 %r1964, %r1965
  %r1967 = zext i1 %r1966 to i64
  store i64 %r1967, ptr %t1968
  %r1969 = load i64, ptr %t1968
  %r1970 = icmp ne i64 %r1969, 0
  store i64 zeroinitializer, ptr %t1971
  br i1 %r1970, label %L1972, label %L1974
L1972:
  %r1975 = load i64, ptr %t1960
  store i64 %r1975, ptr %t1976
  %r1977 = load i64, ptr %t1976
  %r1978 = call i64 @rt_s_slot(i64 %r1977)
  store i64 %r1978, ptr %t1979
  %r1980 = load i64, ptr %t1979
  store i64 %r1980, ptr %t1981
  store i64 3, ptr %t1982
  %r1983 = load i64, ptr %t1982
  %r1984 = load i64, ptr %t1981
  store i64 %r1984, ptr %t1985
  %r1986 = load i64, ptr %t1985
  %r1987 = call i64 @rt_peek(i64 %r1986)
  store i64 %r1987, ptr %t1988
  store i64 1, ptr %t1989
  %r1990 = load i64, ptr %t1988
  %r1991 = load i64, ptr %t1989
  %r1992 = call i64 @rt_wadd(i64 %r1990, i64 %r1991, i64 7)
  store i64 %r1992, ptr %t1993
  %r1994 = load i64, ptr %t1993
  %r1995 = call i64 @rt_set_st(i64 %r1983,i64 %r1994)
  store i64 %r1995, ptr %t1996
  %r1997 = load i64, ptr %t1981
  store i64 %r1997, ptr %t1998
  %r1999 = load i64, ptr %t1998
  store i64 0, ptr %t2000
  %r2001 = load i64, ptr %t2000
  %r2002 = call i64 @rt_poke(i64 %r1999,i64 %r2001)
  store i64 %r2002, ptr %t2003
  %r2004 = load i64, ptr %t1981
  store i64 %r2004, ptr %t2005
  store i64 8, ptr %t2006
  %r2007 = load i64, ptr %t2005
  %r2008 = load i64, ptr %t2006
  %r2009 = call i64 @rt_wadd(i64 %r2007, i64 %r2008, i64 7)
  store i64 %r2009, ptr %t2010
  %r2011 = load i64, ptr %t2010
  store i64 0, ptr %t2012
  %r2013 = load i64, ptr %t2012
  %r2014 = call i64 @rt_poke(i64 %r2011,i64 %r2013)
  store i64 %r2014, ptr %t2015
  %r2016 = load i64, ptr %t1981
  store i64 %r2016, ptr %t2017
  store i64 16, ptr %t2018
  %r2019 = load i64, ptr %t2017
  %r2020 = load i64, ptr %t2018
  %r2021 = call i64 @rt_wadd(i64 %r2019, i64 %r2020, i64 7)
  store i64 %r2021, ptr %t2022
  %r2023 = load i64, ptr %t2022
  store i64 0, ptr %t2024
  %r2025 = load i64, ptr %t2024
  %r2026 = call i64 @rt_poke(i64 %r2023,i64 %r2025)
  store i64 %r2026, ptr %t2027
  %r2028 = load i64, ptr %t1960
  store i64 %r2028, ptr %t2029
  %r2030 = load i64, ptr %t2029
  ret i64 %r2030
L2031:
  store i64 0, ptr %t1971
  br label %L1974
L1974:
  store i64 1, ptr %t2032
  %r2033 = load i64, ptr %t2032
  %r2034 = call i64 @rt_st(i64 %r2033)
  store i64 %r2034, ptr %t2035
  store i64 2, ptr %t2036
  %r2037 = load i64, ptr %t2036
  %r2038 = call i64 @rt_st(i64 %r2037)
  store i64 %r2038, ptr %t2039
  %r2040 = load i64, ptr %t2035
  %r2041 = load i64, ptr %t2039
  %r2042 = icmp eq i64 %r2040, %r2041
  %r2043 = zext i1 %r2042 to i64
  store i64 %r2043, ptr %t2044
  %r2045 = load i64, ptr %t2044
  %r2046 = icmp ne i64 %r2045, 0
  store i64 zeroinitializer, ptr %t2047
  br i1 %r2046, label %L2048, label %L2050
L2048:
  store i64 2, ptr %t2051
  %r2052 = load i64, ptr %t2051
  %r2053 = call i64 @rt_st(i64 %r2052)
  store i64 %r2053, ptr %t2054
  store i64 2, ptr %t2055
  %r2056 = load i64, ptr %t2054
  %r2057 = load i64, ptr %t2055
  %r2058 = call i64 @rt_wmul(i64 %r2056, i64 %r2057, i64 7)
  store i64 %r2058, ptr %t2059
  %r2060 = load i64, ptr %t2059
  store i64 %r2060, ptr %t2061
  store i64 2, ptr %t2062
  %r2063 = load i64, ptr %t2062
  %r2064 = call i64 @rt_st(i64 %r2063)
  store i64 %r2064, ptr %t2065
  store i64 16, ptr %t2066
  %r2067 = load i64, ptr %t2065
  %r2068 = load i64, ptr %t2066
  %r2069 = icmp slt i64 %r2067, %r2068
  %r2070 = zext i1 %r2069 to i64
  store i64 %r2070, ptr %t2071
  %r2072 = load i64, ptr %t2071
  %r2073 = icmp ne i64 %r2072, 0
  store i64 zeroinitializer, ptr %t2074
  br i1 %r2073, label %L2075, label %L2077
L2075:
  store i64 16, ptr %t2078
  %r2079 = load i64, ptr %t2078
  store i64 %r2079, ptr %t2061
  store i64 0, ptr %t2074
  br label %L2077
L2077:
  %r2080 = load i64, ptr %t2061
  store i64 %r2080, ptr %t2081
  %r2082 = call i64 @rt_max_word()
  store i64 %r2082, ptr %t2083
  store i64 24, ptr %t2084
  %r2085 = load i64, ptr %t2083
  %r2086 = load i64, ptr %t2084
  %r2087 = call i64 @rt_wquotient(i64 %r2085, i64 %r2086, i64 7)
  store i64 %r2087, ptr %t2088
  %r2089 = load i64, ptr %t2081
  %r2090 = load i64, ptr %t2088
  %r2091 = icmp sgt i64 %r2089, %r2090
  %r2092 = zext i1 %r2091 to i64
  store i64 %r2092, ptr %t2093
  %r2094 = load i64, ptr %t2093
  %r2095 = icmp ne i64 %r2094, 0
  store i64 zeroinitializer, ptr %t2096
  br i1 %r2095, label %L2097, label %L2099
L2097:
  %r2100 = call i64 @rt_sv_fail()
  store i64 %r2100, ptr %t2101
  store i64 0, ptr %t2096
  br label %L2099
L2099:
  store i64 0, ptr %t2102
  %r2103 = load i64, ptr %t2102
  store i64 0, ptr %t2104
  %r2105 = load i64, ptr %t2104
  %r2106 = call i64 @rt_st(i64 %r2105)
  store i64 %r2106, ptr %t2107
  %r2108 = load i64, ptr %t2107
  %r2109 = load i64, ptr %t2061
  store i64 %r2109, ptr %t2110
  store i64 24, ptr %t2111
  %r2112 = load i64, ptr %t2110
  %r2113 = load i64, ptr %t2111
  %r2114 = call i64 @rt_wmul(i64 %r2112, i64 %r2113, i64 7)
  store i64 %r2114, ptr %t2115
  %r2116 = load i64, ptr %t2115
  %r2117 = call i64 @rt_resize(i64 %r2108,i64 %r2116)
  store i64 %r2117, ptr %t2118
  %r2119 = load i64, ptr %t2118
  %r2120 = call i64 @rt_set_st(i64 %r2103,i64 %r2119)
  store i64 %r2120, ptr %t2121
  store i64 2, ptr %t2122
  %r2123 = load i64, ptr %t2122
  %r2124 = load i64, ptr %t2061
  store i64 %r2124, ptr %t2125
  %r2126 = load i64, ptr %t2125
  %r2127 = call i64 @rt_set_st(i64 %r2123,i64 %r2126)
  store i64 %r2127, ptr %t2128
  store i64 0, ptr %t2047
  br label %L2050
L2050:
  store i64 1, ptr %t2129
  %r2130 = load i64, ptr %t2129
  %r2131 = call i64 @rt_st(i64 %r2130)
  store i64 %r2131, ptr %t2132
  %r2133 = load i64, ptr %t2132
  store i64 %r2133, ptr %t2134
  %r2135 = load i64, ptr %t2134
  store i64 %r2135, ptr %t2136
  %r2137 = load i64, ptr %t2136
  %r2138 = call i64 @rt_s_slot(i64 %r2137)
  store i64 %r2138, ptr %t2139
  %r2140 = load i64, ptr %t2139
  store i64 %r2140, ptr %t2141
  %r2142 = load i64, ptr %t2141
  store i64 %r2142, ptr %t2143
  %r2144 = load i64, ptr %t2143
  store i64 0, ptr %t2145
  %r2146 = load i64, ptr %t2145
  %r2147 = call i64 @rt_poke(i64 %r2144,i64 %r2146)
  store i64 %r2147, ptr %t2148
  %r2149 = load i64, ptr %t2141
  store i64 %r2149, ptr %t2150
  store i64 8, ptr %t2151
  %r2152 = load i64, ptr %t2150
  %r2153 = load i64, ptr %t2151
  %r2154 = call i64 @rt_wadd(i64 %r2152, i64 %r2153, i64 7)
  store i64 %r2154, ptr %t2155
  %r2156 = load i64, ptr %t2155
  store i64 0, ptr %t2157
  %r2158 = load i64, ptr %t2157
  %r2159 = call i64 @rt_poke(i64 %r2156,i64 %r2158)
  store i64 %r2159, ptr %t2160
  %r2161 = load i64, ptr %t2141
  store i64 %r2161, ptr %t2162
  store i64 16, ptr %t2163
  %r2164 = load i64, ptr %t2162
  %r2165 = load i64, ptr %t2163
  %r2166 = call i64 @rt_wadd(i64 %r2164, i64 %r2165, i64 7)
  store i64 %r2166, ptr %t2167
  %r2168 = load i64, ptr %t2167
  store i64 0, ptr %t2169
  %r2170 = load i64, ptr %t2169
  %r2171 = call i64 @rt_poke(i64 %r2168,i64 %r2170)
  store i64 %r2171, ptr %t2172
  store i64 1, ptr %t2173
  %r2174 = load i64, ptr %t2173
  %r2175 = load i64, ptr %t2134
  store i64 %r2175, ptr %t2176
  store i64 1, ptr %t2177
  %r2178 = load i64, ptr %t2176
  %r2179 = load i64, ptr %t2177
  %r2180 = call i64 @rt_wadd(i64 %r2178, i64 %r2179, i64 7)
  store i64 %r2180, ptr %t2181
  %r2182 = load i64, ptr %t2181
  %r2183 = call i64 @rt_set_st(i64 %r2174,i64 %r2182)
  store i64 %r2183, ptr %t2184
  %r2185 = load i64, ptr %t2134
  store i64 %r2185, ptr %t2186
  %r2187 = load i64, ptr %t2186
  ret i64 %r2187
}
define i64 @rt_sv_obj(i64 %a69) {
entry:
  %t2188 = alloca i64
  %t2190 = alloca i64
  %t2191 = alloca i64
  %t2196 = alloca i64
  %t2198 = alloca i64
  %t2204 = alloca i64
  %t2205 = alloca i64
  %t2208 = alloca i64
  %t2213 = alloca i64
  %t2222 = alloca i64
  %t2224 = alloca i64
  %t2226 = alloca i64
  %t2217 = alloca i64
  %t2228 = alloca i64
  %t2231 = alloca i64
  %t2233 = alloca i64
  %t2235 = alloca i64
  %t2236 = alloca i64
  %t2240 = alloca i64
  %t2243 = alloca i64
  %t2244 = alloca i64
  %t2249 = alloca i64
  %t2257 = alloca i64
  %t2259 = alloca i64
  %t2261 = alloca i64
  %t2252 = alloca i64
  %t2263 = alloca i64
  store i64 %a69, ptr %t2188
  %r2189 = load i64, ptr %t2188
  store i64 %r2189, ptr %t2190
  store i64 0, ptr %t2191
  %r2192 = load i64, ptr %t2190
  %r2193 = load i64, ptr %t2191
  %r2194 = icmp slt i64 %r2192, %r2193
  %r2195 = zext i1 %r2194 to i64
  store i64 %r2195, ptr %t2196
  %r2197 = load i64, ptr %t2196
  store i64 %r2197, ptr %t2198
  %r2199 = load i64, ptr %t2198
  %r2200 = icmp ne i64 %r2199, 0
  br i1 %r2200, label %L2202, label %L2201
L2201:
  %r2203 = load i64, ptr %t2188
  store i64 %r2203, ptr %t2204
  store i64 1, ptr %t2205
  %r2206 = load i64, ptr %t2205
  %r2207 = call i64 @rt_st(i64 %r2206)
  store i64 %r2207, ptr %t2208
  %r2209 = load i64, ptr %t2204
  %r2210 = load i64, ptr %t2208
  %r2211 = icmp sge i64 %r2209, %r2210
  %r2212 = zext i1 %r2211 to i64
  store i64 %r2212, ptr %t2213
  %r2214 = load i64, ptr %t2213
  store i64 %r2214, ptr %t2198
  br label %L2202
L2202:
  %r2215 = load i64, ptr %t2198
  %r2216 = icmp ne i64 %r2215, 0
  store i64 zeroinitializer, ptr %t2217
  br i1 %r2216, label %L2218, label %L2220
L2218:
  %r2221 = call i64 @rt_m_prefix()
  store i64 %r2221, ptr %t2222
  %r2223 = call i64 @rt_m_str_range()
  store i64 %r2223, ptr %t2224
  %r2225 = call i64 @rt_die()
  store i64 %r2225, ptr %t2226
  store i64 0, ptr %t2217
  br label %L2220
L2220:
  %r2227 = load i64, ptr %t2188
  store i64 %r2227, ptr %t2228
  %r2229 = load i64, ptr %t2228
  %r2230 = call i64 @rt_s_slot(i64 %r2229)
  store i64 %r2230, ptr %t2231
  %r2232 = load i64, ptr %t2231
  store i64 %r2232, ptr %t2233
  %r2234 = load i64, ptr %t2233
  store i64 %r2234, ptr %t2235
  store i64 8, ptr %t2236
  %r2237 = load i64, ptr %t2235
  %r2238 = load i64, ptr %t2236
  %r2239 = call i64 @rt_wadd(i64 %r2237, i64 %r2238, i64 7)
  store i64 %r2239, ptr %t2240
  %r2241 = load i64, ptr %t2240
  %r2242 = call i64 @rt_peek(i64 %r2241)
  store i64 %r2242, ptr %t2243
  store i64 -1, ptr %t2244
  %r2245 = load i64, ptr %t2243
  %r2246 = load i64, ptr %t2244
  %r2247 = icmp eq i64 %r2245, %r2246
  %r2248 = zext i1 %r2247 to i64
  store i64 %r2248, ptr %t2249
  %r2250 = load i64, ptr %t2249
  %r2251 = icmp ne i64 %r2250, 0
  store i64 zeroinitializer, ptr %t2252
  br i1 %r2251, label %L2253, label %L2255
L2253:
  %r2256 = call i64 @rt_m_prefix()
  store i64 %r2256, ptr %t2257
  %r2258 = call i64 @rt_m_str_freed()
  store i64 %r2258, ptr %t2259
  %r2260 = call i64 @rt_die()
  store i64 %r2260, ptr %t2261
  store i64 0, ptr %t2252
  br label %L2255
L2255:
  %r2262 = load i64, ptr %t2233
  store i64 %r2262, ptr %t2263
  %r2264 = load i64, ptr %t2263
  ret i64 %r2264
}
define i64 @rt_s_reserve(i64 %a70,i64 %a71) {
entry:
  %t2265 = alloca i64
  %t2266 = alloca i64
  %t2268 = alloca i64
  %t2270 = alloca i64
  %t2271 = alloca i64
  %t2275 = alloca i64
  %t2278 = alloca i64
  %t2283 = alloca i64
  %t2291 = alloca i64
  %t2292 = alloca i64
  %t2296 = alloca i64
  %t2299 = alloca i64
  %t2302 = alloca i64
  %t2304 = alloca i64
  %t2307 = alloca i64
  %t2309 = alloca i64
  %t2311 = alloca i64
  %t2312 = alloca i64
  %t2316 = alloca i64
  %t2319 = alloca i64
  %t2320 = alloca i64
  %t2324 = alloca i64
  %t2327 = alloca i64
  %t2330 = alloca i64
  %t2333 = alloca i64
  %t2336 = alloca i64
  %t2338 = alloca i64
  %t2339 = alloca i64
  %t2343 = alloca i64
  %t2346 = alloca i64
  %t2349 = alloca i64
  %t2286 = alloca i64
  store i64 %a70, ptr %t2265
  store i64 %a71, ptr %t2266
  %r2267 = load i64, ptr %t2266
  store i64 %r2267, ptr %t2268
  %r2269 = load i64, ptr %t2265
  store i64 %r2269, ptr %t2270
  store i64 8, ptr %t2271
  %r2272 = load i64, ptr %t2270
  %r2273 = load i64, ptr %t2271
  %r2274 = call i64 @rt_wadd(i64 %r2272, i64 %r2273, i64 7)
  store i64 %r2274, ptr %t2275
  %r2276 = load i64, ptr %t2275
  %r2277 = call i64 @rt_peek(i64 %r2276)
  store i64 %r2277, ptr %t2278
  %r2279 = load i64, ptr %t2268
  %r2280 = load i64, ptr %t2278
  %r2281 = icmp sgt i64 %r2279, %r2280
  %r2282 = zext i1 %r2281 to i64
  store i64 %r2282, ptr %t2283
  %r2284 = load i64, ptr %t2283
  %r2285 = icmp ne i64 %r2284, 0
  store i64 zeroinitializer, ptr %t2286
  br i1 %r2285, label %L2287, label %L2289
L2287:
  %r2290 = load i64, ptr %t2265
  store i64 %r2290, ptr %t2291
  store i64 8, ptr %t2292
  %r2293 = load i64, ptr %t2291
  %r2294 = load i64, ptr %t2292
  %r2295 = call i64 @rt_wadd(i64 %r2293, i64 %r2294, i64 7)
  store i64 %r2295, ptr %t2296
  %r2297 = load i64, ptr %t2296
  %r2298 = call i64 @rt_peek(i64 %r2297)
  store i64 %r2298, ptr %t2299
  %r2300 = load i64, ptr %t2299
  %r2301 = load i64, ptr %t2266
  store i64 %r2301, ptr %t2302
  %r2303 = load i64, ptr %t2302
  store i64 16, ptr %t2304
  %r2305 = load i64, ptr %t2304
  %r2306 = call i64 @rt_grown_cap(i64 %r2300,i64 %r2303,i64 %r2305)
  store i64 %r2306, ptr %t2307
  %r2308 = load i64, ptr %t2307
  store i64 %r2308, ptr %t2309
  %r2310 = load i64, ptr %t2265
  store i64 %r2310, ptr %t2311
  store i64 16, ptr %t2312
  %r2313 = load i64, ptr %t2311
  %r2314 = load i64, ptr %t2312
  %r2315 = call i64 @rt_wadd(i64 %r2313, i64 %r2314, i64 7)
  store i64 %r2315, ptr %t2316
  %r2317 = load i64, ptr %t2316
  %r2318 = load i64, ptr %t2265
  store i64 %r2318, ptr %t2319
  store i64 16, ptr %t2320
  %r2321 = load i64, ptr %t2319
  %r2322 = load i64, ptr %t2320
  %r2323 = call i64 @rt_wadd(i64 %r2321, i64 %r2322, i64 7)
  store i64 %r2323, ptr %t2324
  %r2325 = load i64, ptr %t2324
  %r2326 = call i64 @rt_peek(i64 %r2325)
  store i64 %r2326, ptr %t2327
  %r2328 = load i64, ptr %t2327
  %r2329 = load i64, ptr %t2309
  store i64 %r2329, ptr %t2330
  %r2331 = load i64, ptr %t2330
  %r2332 = call i64 @rt_resize(i64 %r2328,i64 %r2331)
  store i64 %r2332, ptr %t2333
  %r2334 = load i64, ptr %t2333
  %r2335 = call i64 @rt_poke(i64 %r2317,i64 %r2334)
  store i64 %r2335, ptr %t2336
  %r2337 = load i64, ptr %t2265
  store i64 %r2337, ptr %t2338
  store i64 8, ptr %t2339
  %r2340 = load i64, ptr %t2338
  %r2341 = load i64, ptr %t2339
  %r2342 = call i64 @rt_wadd(i64 %r2340, i64 %r2341, i64 7)
  store i64 %r2342, ptr %t2343
  %r2344 = load i64, ptr %t2343
  %r2345 = load i64, ptr %t2309
  store i64 %r2345, ptr %t2346
  %r2347 = load i64, ptr %t2346
  %r2348 = call i64 @rt_poke(i64 %r2344,i64 %r2347)
  store i64 %r2348, ptr %t2349
  store i64 0, ptr %t2286
  br label %L2289
L2289:
  %r2350 = load i64, ptr %t2286
  ret i64 %r2350
}
define i64 @rt_str_free(i64 %a72) {
entry:
  %t2351 = alloca i64
  %t2353 = alloca i64
  %t2354 = alloca i64
  %t2359 = alloca i64
  %t2366 = alloca i64
  %t2362 = alloca i64
  %t2370 = alloca i64
  %t2373 = alloca i64
  %t2375 = alloca i64
  %t2377 = alloca i64
  %t2378 = alloca i64
  %t2382 = alloca i64
  %t2385 = alloca i64
  %t2389 = alloca i64
  %t2390 = alloca i64
  %t2394 = alloca i64
  %t2396 = alloca i64
  %t2399 = alloca i64
  %t2401 = alloca i64
  %t2402 = alloca i64
  %t2406 = alloca i64
  %t2408 = alloca i64
  %t2411 = alloca i64
  %t2413 = alloca i64
  %t2415 = alloca i64
  %t2418 = alloca i64
  %t2419 = alloca i64
  %t2423 = alloca i64
  %t2426 = alloca i64
  %t2427 = alloca i64
  %t2430 = alloca i64
  %t2431 = alloca i64
  %t2435 = alloca i64
  %t2438 = alloca i64
  %t2439 = alloca i64
  %t2441 = alloca i64
  %t2444 = alloca i64
  %t2445 = alloca i64
  %t2449 = alloca i64
  %t2452 = alloca i64
  %t2453 = alloca i64
  store i64 %a72, ptr %t2351
  %r2352 = load i64, ptr %t2351
  store i64 %r2352, ptr %t2353
  store i64 -1, ptr %t2354
  %r2355 = load i64, ptr %t2353
  %r2356 = load i64, ptr %t2354
  %r2357 = icmp eq i64 %r2355, %r2356
  %r2358 = zext i1 %r2357 to i64
  store i64 %r2358, ptr %t2359
  %r2360 = load i64, ptr %t2359
  %r2361 = icmp ne i64 %r2360, 0
  store i64 zeroinitializer, ptr %t2362
  br i1 %r2361, label %L2363, label %L2365
L2363:
  store i64 0, ptr %t2366
  %r2367 = load i64, ptr %t2366
  ret i64 %r2367
L2368:
  store i64 0, ptr %t2362
  br label %L2365
L2365:
  %r2369 = load i64, ptr %t2351
  store i64 %r2369, ptr %t2370
  %r2371 = load i64, ptr %t2370
  %r2372 = call i64 @rt_sv_obj(i64 %r2371)
  store i64 %r2372, ptr %t2373
  %r2374 = load i64, ptr %t2373
  store i64 %r2374, ptr %t2375
  %r2376 = load i64, ptr %t2375
  store i64 %r2376, ptr %t2377
  store i64 16, ptr %t2378
  %r2379 = load i64, ptr %t2377
  %r2380 = load i64, ptr %t2378
  %r2381 = call i64 @rt_wadd(i64 %r2379, i64 %r2380, i64 7)
  store i64 %r2381, ptr %t2382
  %r2383 = load i64, ptr %t2382
  %r2384 = call i64 @rt_peek(i64 %r2383)
  store i64 %r2384, ptr %t2385
  %r2386 = load i64, ptr %t2385
  %r2387 = load i64, ptr %t2385
  call void @free(i64 %r2387)
  %r2388 = load i64, ptr %t2375
  store i64 %r2388, ptr %t2389
  store i64 16, ptr %t2390
  %r2391 = load i64, ptr %t2389
  %r2392 = load i64, ptr %t2390
  %r2393 = call i64 @rt_wadd(i64 %r2391, i64 %r2392, i64 7)
  store i64 %r2393, ptr %t2394
  %r2395 = load i64, ptr %t2394
  store i64 0, ptr %t2396
  %r2397 = load i64, ptr %t2396
  %r2398 = call i64 @rt_poke(i64 %r2395,i64 %r2397)
  store i64 %r2398, ptr %t2399
  %r2400 = load i64, ptr %t2375
  store i64 %r2400, ptr %t2401
  store i64 8, ptr %t2402
  %r2403 = load i64, ptr %t2401
  %r2404 = load i64, ptr %t2402
  %r2405 = call i64 @rt_wadd(i64 %r2403, i64 %r2404, i64 7)
  store i64 %r2405, ptr %t2406
  %r2407 = load i64, ptr %t2406
  store i64 -1, ptr %t2408
  %r2409 = load i64, ptr %t2408
  %r2410 = call i64 @rt_poke(i64 %r2407,i64 %r2409)
  store i64 %r2410, ptr %t2411
  %r2412 = load i64, ptr %t2375
  store i64 %r2412, ptr %t2413
  %r2414 = load i64, ptr %t2413
  store i64 3, ptr %t2415
  %r2416 = load i64, ptr %t2415
  %r2417 = call i64 @rt_st(i64 %r2416)
  store i64 %r2417, ptr %t2418
  store i64 1, ptr %t2419
  %r2420 = load i64, ptr %t2418
  %r2421 = load i64, ptr %t2419
  %r2422 = call i64 @rt_wsub(i64 %r2420, i64 %r2421, i64 7)
  store i64 %r2422, ptr %t2423
  %r2424 = load i64, ptr %t2423
  %r2425 = call i64 @rt_poke(i64 %r2414,i64 %r2424)
  store i64 %r2425, ptr %t2426
  store i64 3, ptr %t2427
  %r2428 = load i64, ptr %t2427
  %r2429 = load i64, ptr %t2351
  store i64 %r2429, ptr %t2430
  store i64 1, ptr %t2431
  %r2432 = load i64, ptr %t2430
  %r2433 = load i64, ptr %t2431
  %r2434 = call i64 @rt_wadd(i64 %r2432, i64 %r2433, i64 7)
  store i64 %r2434, ptr %t2435
  %r2436 = load i64, ptr %t2435
  %r2437 = call i64 @rt_set_st(i64 %r2428,i64 %r2436)
  store i64 %r2437, ptr %t2438
  store i64 4, ptr %t2439
  %r2440 = load i64, ptr %t2439
  store i64 4, ptr %t2441
  %r2442 = load i64, ptr %t2441
  %r2443 = call i64 @rt_st(i64 %r2442)
  store i64 %r2443, ptr %t2444
  store i64 1, ptr %t2445
  %r2446 = load i64, ptr %t2444
  %r2447 = load i64, ptr %t2445
  %r2448 = call i64 @rt_wsub(i64 %r2446, i64 %r2447, i64 7)
  store i64 %r2448, ptr %t2449
  %r2450 = load i64, ptr %t2449
  %r2451 = call i64 @rt_set_st(i64 %r2440,i64 %r2450)
  store i64 %r2451, ptr %t2452
  store i64 0, ptr %t2453
  %r2454 = load i64, ptr %t2453
  ret i64 %r2454
}
define i64 @rt_str_new() {
entry:
  %t2456 = alloca i64
  %r2455 = call i64 @rt_sv_handle()
  store i64 %r2455, ptr %t2456
  %r2457 = load i64, ptr %t2456
  ret i64 %r2457
}
define i64 @rt_str_copy(i64 %a73) {
entry:
  %t2458 = alloca i64
  %t2460 = alloca i64
  %t2463 = alloca i64
  %t2466 = alloca i64
  %t2468 = alloca i64
  %t2470 = alloca i64
  %t2472 = alloca i64
  %t2474 = alloca i64
  %t2475 = alloca i64
  %t2480 = alloca i64
  %t2488 = alloca i64
  %t2491 = alloca i64
  %t2493 = alloca i64
  %t2495 = alloca i64
  %t2498 = alloca i64
  %t2501 = alloca i64
  %t2503 = alloca i64
  %t2504 = alloca i64
  %t2508 = alloca i64
  %t2511 = alloca i64
  %t2514 = alloca i64
  %t2517 = alloca i64
  %t2518 = alloca i64
  %t2522 = alloca i64
  %t2525 = alloca i64
  %t2528 = alloca i64
  %t2534 = alloca i64
  %t2536 = alloca i64
  %t2539 = alloca i64
  %t2542 = alloca i64
  %t2483 = alloca i64
  %t2544 = alloca i64
  store i64 %a73, ptr %t2458
  %r2459 = load i64, ptr %t2458
  store i64 %r2459, ptr %t2460
  %r2461 = load i64, ptr %t2460
  %r2462 = call i64 @rt_sv_obj(i64 %r2461)
  store i64 %r2462, ptr %t2463
  %r2464 = load i64, ptr %t2463
  %r2465 = call i64 @rt_peek(i64 %r2464)
  store i64 %r2465, ptr %t2466
  %r2467 = load i64, ptr %t2466
  store i64 %r2467, ptr %t2468
  %r2469 = call i64 @rt_sv_handle()
  store i64 %r2469, ptr %t2470
  %r2471 = load i64, ptr %t2470
  store i64 %r2471, ptr %t2472
  %r2473 = load i64, ptr %t2468
  store i64 %r2473, ptr %t2474
  store i64 0, ptr %t2475
  %r2476 = load i64, ptr %t2474
  %r2477 = load i64, ptr %t2475
  %r2478 = icmp sgt i64 %r2476, %r2477
  %r2479 = zext i1 %r2478 to i64
  store i64 %r2479, ptr %t2480
  %r2481 = load i64, ptr %t2480
  %r2482 = icmp ne i64 %r2481, 0
  store i64 zeroinitializer, ptr %t2483
  br i1 %r2482, label %L2484, label %L2486
L2484:
  %r2487 = load i64, ptr %t2472
  store i64 %r2487, ptr %t2488
  %r2489 = load i64, ptr %t2488
  %r2490 = call i64 @rt_sv_obj(i64 %r2489)
  store i64 %r2490, ptr %t2491
  %r2492 = load i64, ptr %t2491
  store i64 %r2492, ptr %t2493
  %r2494 = load i64, ptr %t2493
  store i64 %r2494, ptr %t2495
  %r2496 = load i64, ptr %t2495
  %r2497 = load i64, ptr %t2468
  store i64 %r2497, ptr %t2498
  %r2499 = load i64, ptr %t2498
  %r2500 = call i64 @rt_s_reserve(i64 %r2496,i64 %r2499)
  store i64 %r2500, ptr %t2501
  %r2502 = load i64, ptr %t2493
  store i64 %r2502, ptr %t2503
  store i64 16, ptr %t2504
  %r2505 = load i64, ptr %t2503
  %r2506 = load i64, ptr %t2504
  %r2507 = call i64 @rt_wadd(i64 %r2505, i64 %r2506, i64 7)
  store i64 %r2507, ptr %t2508
  %r2509 = load i64, ptr %t2508
  %r2510 = call i64 @rt_peek(i64 %r2509)
  store i64 %r2510, ptr %t2511
  %r2512 = load i64, ptr %t2511
  %r2513 = load i64, ptr %t2458
  store i64 %r2513, ptr %t2514
  %r2515 = load i64, ptr %t2514
  %r2516 = call i64 @rt_sv_obj(i64 %r2515)
  store i64 %r2516, ptr %t2517
  store i64 16, ptr %t2518
  %r2519 = load i64, ptr %t2517
  %r2520 = load i64, ptr %t2518
  %r2521 = call i64 @rt_wadd(i64 %r2519, i64 %r2520, i64 7)
  store i64 %r2521, ptr %t2522
  %r2523 = load i64, ptr %t2522
  %r2524 = call i64 @rt_peek(i64 %r2523)
  store i64 %r2524, ptr %t2525
  %r2526 = load i64, ptr %t2525
  %r2527 = load i64, ptr %t2468
  store i64 %r2527, ptr %t2528
  %r2529 = load i64, ptr %t2528
  %r2530 = load i64, ptr %t2511
  %r2531 = load i64, ptr %t2525
  %r2532 = load i64, ptr %t2528
  %r2533 = call i64 @memcpy(i64 %r2530, i64 %r2531, i64 %r2532)
  store i64 %r2533, ptr %t2534
  %r2535 = load i64, ptr %t2493
  store i64 %r2535, ptr %t2536
  %r2537 = load i64, ptr %t2536
  %r2538 = load i64, ptr %t2468
  store i64 %r2538, ptr %t2539
  %r2540 = load i64, ptr %t2539
  %r2541 = call i64 @rt_poke(i64 %r2537,i64 %r2540)
  store i64 %r2541, ptr %t2542
  store i64 0, ptr %t2483
  br label %L2486
L2486:
  %r2543 = load i64, ptr %t2472
  store i64 %r2543, ptr %t2544
  %r2545 = load i64, ptr %t2544
  ret i64 %r2545
}
define i64 @rt_str_push_byte(i64 %a74,i64 %a75) {
entry:
  %t2546 = alloca i64
  %t2547 = alloca i64
  %t2549 = alloca i64
  %t2552 = alloca i64
  %t2554 = alloca i64
  %t2556 = alloca i64
  %t2559 = alloca i64
  %t2561 = alloca i64
  %t2563 = alloca i64
  %t2566 = alloca i64
  %t2567 = alloca i64
  %t2571 = alloca i64
  %t2574 = alloca i64
  %t2576 = alloca i64
  %t2577 = alloca i64
  %t2581 = alloca i64
  %t2584 = alloca i64
  %t2586 = alloca i64
  %t2590 = alloca i64
  %t2593 = alloca i64
  %t2596 = alloca i64
  %t2598 = alloca i64
  %t2601 = alloca i64
  %t2602 = alloca i64
  %t2606 = alloca i64
  %t2609 = alloca i64
  %t2610 = alloca i64
  store i64 %a74, ptr %t2546
  store i64 %a75, ptr %t2547
  %r2548 = load i64, ptr %t2546
  store i64 %r2548, ptr %t2549
  %r2550 = load i64, ptr %t2549
  %r2551 = call i64 @rt_sv_obj(i64 %r2550)
  store i64 %r2551, ptr %t2552
  %r2553 = load i64, ptr %t2552
  store i64 %r2553, ptr %t2554
  %r2555 = load i64, ptr %t2554
  store i64 %r2555, ptr %t2556
  %r2557 = load i64, ptr %t2556
  %r2558 = call i64 @rt_peek(i64 %r2557)
  store i64 %r2558, ptr %t2559
  %r2560 = load i64, ptr %t2559
  store i64 %r2560, ptr %t2561
  %r2562 = load i64, ptr %t2554
  store i64 %r2562, ptr %t2563
  %r2564 = load i64, ptr %t2563
  %r2565 = load i64, ptr %t2561
  store i64 %r2565, ptr %t2566
  store i64 1, ptr %t2567
  %r2568 = load i64, ptr %t2566
  %r2569 = load i64, ptr %t2567
  %r2570 = call i64 @rt_wadd(i64 %r2568, i64 %r2569, i64 7)
  store i64 %r2570, ptr %t2571
  %r2572 = load i64, ptr %t2571
  %r2573 = call i64 @rt_s_reserve(i64 %r2564,i64 %r2572)
  store i64 %r2573, ptr %t2574
  %r2575 = load i64, ptr %t2554
  store i64 %r2575, ptr %t2576
  store i64 16, ptr %t2577
  %r2578 = load i64, ptr %t2576
  %r2579 = load i64, ptr %t2577
  %r2580 = call i64 @rt_wadd(i64 %r2578, i64 %r2579, i64 7)
  store i64 %r2580, ptr %t2581
  %r2582 = load i64, ptr %t2581
  %r2583 = call i64 @rt_peek(i64 %r2582)
  store i64 %r2583, ptr %t2584
  %r2585 = load i64, ptr %t2561
  store i64 %r2585, ptr %t2586
  %r2587 = load i64, ptr %t2584
  %r2588 = load i64, ptr %t2586
  %r2589 = call i64 @rt_wadd(i64 %r2587, i64 %r2588, i64 7)
  store i64 %r2589, ptr %t2590
  %r2591 = load i64, ptr %t2590
  %r2592 = load i64, ptr %t2547
  store i64 %r2592, ptr %t2593
  %r2594 = load i64, ptr %t2593
  %r2595 = call i64 @rt_poke8(i64 %r2591,i64 %r2594)
  store i64 %r2595, ptr %t2596
  %r2597 = load i64, ptr %t2554
  store i64 %r2597, ptr %t2598
  %r2599 = load i64, ptr %t2598
  %r2600 = load i64, ptr %t2561
  store i64 %r2600, ptr %t2601
  store i64 1, ptr %t2602
  %r2603 = load i64, ptr %t2601
  %r2604 = load i64, ptr %t2602
  %r2605 = call i64 @rt_wadd(i64 %r2603, i64 %r2604, i64 7)
  store i64 %r2605, ptr %t2606
  %r2607 = load i64, ptr %t2606
  %r2608 = call i64 @rt_poke(i64 %r2599,i64 %r2607)
  store i64 %r2608, ptr %t2609
  store i64 0, ptr %t2610
  %r2611 = load i64, ptr %t2610
  ret i64 %r2611
}
define i64 @rt_str_push_char(i64 %a76,i64 %a77) {
entry:
  %t2612 = alloca i64
  %t2613 = alloca i64
  %t2615 = alloca i64
  %t2616 = alloca i64
  %t2621 = alloca i64
  %t2629 = alloca i64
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
  %t2682 = alloca i64
  %t2685 = alloca i64
  %t2687 = alloca i64
  %t2688 = alloca i64
  %t2693 = alloca i64
  %t2701 = alloca i64
  %t2703 = alloca i64
  %t2705 = alloca i64
  %t2706 = alloca i64
  %t2710 = alloca i64
  %t2714 = alloca i64
  %t2717 = alloca i64
  %t2719 = alloca i64
  %t2721 = alloca i64
  %t2723 = alloca i64
  %t2724 = alloca i64
  %t2728 = alloca i64
  %t2729 = alloca i64
  %t2733 = alloca i64
  %t2737 = alloca i64
  %t2740 = alloca i64
  %t2742 = alloca i64
  %t2744 = alloca i64
  %t2746 = alloca i64
  %t2747 = alloca i64
  %t2751 = alloca i64
  %t2755 = alloca i64
  %t2758 = alloca i64
  %t2760 = alloca i64
  %t2762 = alloca i64
  %t2764 = alloca i64
  %t2765 = alloca i64
  %t2769 = alloca i64
  %t2773 = alloca i64
  %t2776 = alloca i64
  %t2778 = alloca i64
  %t2780 = alloca i64
  %t2782 = alloca i64
  %t2783 = alloca i64
  %t2787 = alloca i64
  %t2788 = alloca i64
  %t2792 = alloca i64
  %t2796 = alloca i64
  %t2799 = alloca i64
  %t2801 = alloca i64
  %t2803 = alloca i64
  %t2805 = alloca i64
  %t2806 = alloca i64
  %t2810 = alloca i64
  %t2811 = alloca i64
  %t2815 = alloca i64
  %t2819 = alloca i64
  %t2822 = alloca i64
  %t2824 = alloca i64
  %t2826 = alloca i64
  %t2828 = alloca i64
  %t2829 = alloca i64
  %t2833 = alloca i64
  %t2837 = alloca i64
  %t2840 = alloca i64
  %t2696 = alloca i64
  %t2646 = alloca i64
  %t2624 = alloca i64
  %t2843 = alloca i64
  store i64 %a76, ptr %t2612
  store i64 %a77, ptr %t2613
  %r2614 = load i64, ptr %t2613
  store i64 %r2614, ptr %t2615
  store i64 128, ptr %t2616
  %r2617 = load i64, ptr %t2615
  %r2618 = load i64, ptr %t2616
  %r2619 = icmp slt i64 %r2617, %r2618
  %r2620 = zext i1 %r2619 to i64
  store i64 %r2620, ptr %t2621
  %r2622 = load i64, ptr %t2621
  %r2623 = icmp ne i64 %r2622, 0
  store i64 zeroinitializer, ptr %t2624
  br i1 %r2623, label %L2625, label %L2626
L2625:
  %r2628 = load i64, ptr %t2612
  store i64 %r2628, ptr %t2629
  %r2630 = load i64, ptr %t2629
  %r2631 = load i64, ptr %t2613
  store i64 %r2631, ptr %t2632
  %r2633 = load i64, ptr %t2632
  %r2634 = call i64 @rt_str_push_byte(i64 %r2630,i64 %r2633)
  store i64 %r2634, ptr %t2635
  store i64 0, ptr %t2624
  br label %L2627
L2626:
  %r2636 = load i64, ptr %t2613
  store i64 %r2636, ptr %t2637
  store i64 2048, ptr %t2638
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
  %r2650 = load i64, ptr %t2612
  store i64 %r2650, ptr %t2651
  %r2652 = load i64, ptr %t2651
  store i64 192, ptr %t2653
  %r2654 = load i64, ptr %t2613
  store i64 %r2654, ptr %t2655
  store i64 64, ptr %t2656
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
  %r2668 = load i64, ptr %t2612
  store i64 %r2668, ptr %t2669
  %r2670 = load i64, ptr %t2669
  store i64 128, ptr %t2671
  %r2672 = load i64, ptr %t2613
  store i64 %r2672, ptr %t2673
  store i64 64, ptr %t2674
  %r2675 = load i64, ptr %t2673
  %r2676 = load i64, ptr %t2674
  %r2677 = call i64 @rt_wremainder(i64 %r2675, i64 %r2676, i64 7)
  store i64 %r2677, ptr %t2678
  %r2679 = load i64, ptr %t2671
  %r2680 = load i64, ptr %t2678
  %r2681 = call i64 @rt_wadd(i64 %r2679, i64 %r2680, i64 7)
  store i64 %r2681, ptr %t2682
  %r2683 = load i64, ptr %t2682
  %r2684 = call i64 @rt_str_push_byte(i64 %r2670,i64 %r2683)
  store i64 %r2684, ptr %t2685
  store i64 0, ptr %t2646
  br label %L2649
L2648:
  %r2686 = load i64, ptr %t2613
  store i64 %r2686, ptr %t2687
  store i64 65536, ptr %t2688
  %r2689 = load i64, ptr %t2687
  %r2690 = load i64, ptr %t2688
  %r2691 = icmp slt i64 %r2689, %r2690
  %r2692 = zext i1 %r2691 to i64
  store i64 %r2692, ptr %t2693
  %r2694 = load i64, ptr %t2693
  %r2695 = icmp ne i64 %r2694, 0
  store i64 zeroinitializer, ptr %t2696
  br i1 %r2695, label %L2697, label %L2698
L2697:
  %r2700 = load i64, ptr %t2612
  store i64 %r2700, ptr %t2701
  %r2702 = load i64, ptr %t2701
  store i64 224, ptr %t2703
  %r2704 = load i64, ptr %t2613
  store i64 %r2704, ptr %t2705
  store i64 4096, ptr %t2706
  %r2707 = load i64, ptr %t2705
  %r2708 = load i64, ptr %t2706
  %r2709 = call i64 @rt_wquotient(i64 %r2707, i64 %r2708, i64 7)
  store i64 %r2709, ptr %t2710
  %r2711 = load i64, ptr %t2703
  %r2712 = load i64, ptr %t2710
  %r2713 = call i64 @rt_wadd(i64 %r2711, i64 %r2712, i64 7)
  store i64 %r2713, ptr %t2714
  %r2715 = load i64, ptr %t2714
  %r2716 = call i64 @rt_str_push_byte(i64 %r2702,i64 %r2715)
  store i64 %r2716, ptr %t2717
  %r2718 = load i64, ptr %t2612
  store i64 %r2718, ptr %t2719
  %r2720 = load i64, ptr %t2719
  store i64 128, ptr %t2721
  %r2722 = load i64, ptr %t2613
  store i64 %r2722, ptr %t2723
  store i64 64, ptr %t2724
  %r2725 = load i64, ptr %t2723
  %r2726 = load i64, ptr %t2724
  %r2727 = call i64 @rt_wquotient(i64 %r2725, i64 %r2726, i64 7)
  store i64 %r2727, ptr %t2728
  store i64 64, ptr %t2729
  %r2730 = load i64, ptr %t2728
  %r2731 = load i64, ptr %t2729
  %r2732 = call i64 @rt_wremainder(i64 %r2730, i64 %r2731, i64 7)
  store i64 %r2732, ptr %t2733
  %r2734 = load i64, ptr %t2721
  %r2735 = load i64, ptr %t2733
  %r2736 = call i64 @rt_wadd(i64 %r2734, i64 %r2735, i64 7)
  store i64 %r2736, ptr %t2737
  %r2738 = load i64, ptr %t2737
  %r2739 = call i64 @rt_str_push_byte(i64 %r2720,i64 %r2738)
  store i64 %r2739, ptr %t2740
  %r2741 = load i64, ptr %t2612
  store i64 %r2741, ptr %t2742
  %r2743 = load i64, ptr %t2742
  store i64 128, ptr %t2744
  %r2745 = load i64, ptr %t2613
  store i64 %r2745, ptr %t2746
  store i64 64, ptr %t2747
  %r2748 = load i64, ptr %t2746
  %r2749 = load i64, ptr %t2747
  %r2750 = call i64 @rt_wremainder(i64 %r2748, i64 %r2749, i64 7)
  store i64 %r2750, ptr %t2751
  %r2752 = load i64, ptr %t2744
  %r2753 = load i64, ptr %t2751
  %r2754 = call i64 @rt_wadd(i64 %r2752, i64 %r2753, i64 7)
  store i64 %r2754, ptr %t2755
  %r2756 = load i64, ptr %t2755
  %r2757 = call i64 @rt_str_push_byte(i64 %r2743,i64 %r2756)
  store i64 %r2757, ptr %t2758
  store i64 0, ptr %t2696
  br label %L2699
L2698:
  %r2759 = load i64, ptr %t2612
  store i64 %r2759, ptr %t2760
  %r2761 = load i64, ptr %t2760
  store i64 240, ptr %t2762
  %r2763 = load i64, ptr %t2613
  store i64 %r2763, ptr %t2764
  store i64 262144, ptr %t2765
  %r2766 = load i64, ptr %t2764
  %r2767 = load i64, ptr %t2765
  %r2768 = call i64 @rt_wquotient(i64 %r2766, i64 %r2767, i64 7)
  store i64 %r2768, ptr %t2769
  %r2770 = load i64, ptr %t2762
  %r2771 = load i64, ptr %t2769
  %r2772 = call i64 @rt_wadd(i64 %r2770, i64 %r2771, i64 7)
  store i64 %r2772, ptr %t2773
  %r2774 = load i64, ptr %t2773
  %r2775 = call i64 @rt_str_push_byte(i64 %r2761,i64 %r2774)
  store i64 %r2775, ptr %t2776
  %r2777 = load i64, ptr %t2612
  store i64 %r2777, ptr %t2778
  %r2779 = load i64, ptr %t2778
  store i64 128, ptr %t2780
  %r2781 = load i64, ptr %t2613
  store i64 %r2781, ptr %t2782
  store i64 4096, ptr %t2783
  %r2784 = load i64, ptr %t2782
  %r2785 = load i64, ptr %t2783
  %r2786 = call i64 @rt_wquotient(i64 %r2784, i64 %r2785, i64 7)
  store i64 %r2786, ptr %t2787
  store i64 64, ptr %t2788
  %r2789 = load i64, ptr %t2787
  %r2790 = load i64, ptr %t2788
  %r2791 = call i64 @rt_wremainder(i64 %r2789, i64 %r2790, i64 7)
  store i64 %r2791, ptr %t2792
  %r2793 = load i64, ptr %t2780
  %r2794 = load i64, ptr %t2792
  %r2795 = call i64 @rt_wadd(i64 %r2793, i64 %r2794, i64 7)
  store i64 %r2795, ptr %t2796
  %r2797 = load i64, ptr %t2796
  %r2798 = call i64 @rt_str_push_byte(i64 %r2779,i64 %r2797)
  store i64 %r2798, ptr %t2799
  %r2800 = load i64, ptr %t2612
  store i64 %r2800, ptr %t2801
  %r2802 = load i64, ptr %t2801
  store i64 128, ptr %t2803
  %r2804 = load i64, ptr %t2613
  store i64 %r2804, ptr %t2805
  store i64 64, ptr %t2806
  %r2807 = load i64, ptr %t2805
  %r2808 = load i64, ptr %t2806
  %r2809 = call i64 @rt_wquotient(i64 %r2807, i64 %r2808, i64 7)
  store i64 %r2809, ptr %t2810
  store i64 64, ptr %t2811
  %r2812 = load i64, ptr %t2810
  %r2813 = load i64, ptr %t2811
  %r2814 = call i64 @rt_wremainder(i64 %r2812, i64 %r2813, i64 7)
  store i64 %r2814, ptr %t2815
  %r2816 = load i64, ptr %t2803
  %r2817 = load i64, ptr %t2815
  %r2818 = call i64 @rt_wadd(i64 %r2816, i64 %r2817, i64 7)
  store i64 %r2818, ptr %t2819
  %r2820 = load i64, ptr %t2819
  %r2821 = call i64 @rt_str_push_byte(i64 %r2802,i64 %r2820)
  store i64 %r2821, ptr %t2822
  %r2823 = load i64, ptr %t2612
  store i64 %r2823, ptr %t2824
  %r2825 = load i64, ptr %t2824
  store i64 128, ptr %t2826
  %r2827 = load i64, ptr %t2613
  store i64 %r2827, ptr %t2828
  store i64 64, ptr %t2829
  %r2830 = load i64, ptr %t2828
  %r2831 = load i64, ptr %t2829
  %r2832 = call i64 @rt_wremainder(i64 %r2830, i64 %r2831, i64 7)
  store i64 %r2832, ptr %t2833
  %r2834 = load i64, ptr %t2826
  %r2835 = load i64, ptr %t2833
  %r2836 = call i64 @rt_wadd(i64 %r2834, i64 %r2835, i64 7)
  store i64 %r2836, ptr %t2837
  %r2838 = load i64, ptr %t2837
  %r2839 = call i64 @rt_str_push_byte(i64 %r2825,i64 %r2838)
  store i64 %r2839, ptr %t2840
  store i64 0, ptr %t2696
  br label %L2699
L2699:
  %r2841 = load i64, ptr %t2696
  store i64 %r2841, ptr %t2646
  br label %L2649
L2649:
  %r2842 = load i64, ptr %t2646
  store i64 %r2842, ptr %t2624
  br label %L2627
L2627:
  store i64 0, ptr %t2843
  %r2844 = load i64, ptr %t2843
  ret i64 %r2844
}
define i64 @rt_str_len(i64 %a78) {
entry:
  %t2845 = alloca i64
  %t2847 = alloca i64
  %t2850 = alloca i64
  %t2853 = alloca i64
  store i64 %a78, ptr %t2845
  %r2846 = load i64, ptr %t2845
  store i64 %r2846, ptr %t2847
  %r2848 = load i64, ptr %t2847
  %r2849 = call i64 @rt_sv_obj(i64 %r2848)
  store i64 %r2849, ptr %t2850
  %r2851 = load i64, ptr %t2850
  %r2852 = call i64 @rt_peek(i64 %r2851)
  store i64 %r2852, ptr %t2853
  %r2854 = load i64, ptr %t2853
  ret i64 %r2854
}
define i64 @rt_str_cstr(i64 %a79) {
entry:
  %t2855 = alloca i64
  %t2857 = alloca i64
  %t2860 = alloca i64
  %t2862 = alloca i64
  %t2864 = alloca i64
  %t2867 = alloca i64
  %t2870 = alloca i64
  %t2871 = alloca i64
  %t2875 = alloca i64
  %t2878 = alloca i64
  %t2880 = alloca i64
  %t2881 = alloca i64
  %t2885 = alloca i64
  %t2888 = alloca i64
  %t2890 = alloca i64
  %t2893 = alloca i64
  %t2897 = alloca i64
  %t2899 = alloca i64
  %t2902 = alloca i64
  %t2904 = alloca i64
  %t2905 = alloca i64
  %t2909 = alloca i64
  %t2912 = alloca i64
  store i64 %a79, ptr %t2855
  %r2856 = load i64, ptr %t2855
  store i64 %r2856, ptr %t2857
  %r2858 = load i64, ptr %t2857
  %r2859 = call i64 @rt_sv_obj(i64 %r2858)
  store i64 %r2859, ptr %t2860
  %r2861 = load i64, ptr %t2860
  store i64 %r2861, ptr %t2862
  %r2863 = load i64, ptr %t2862
  store i64 %r2863, ptr %t2864
  %r2865 = load i64, ptr %t2864
  %r2866 = load i64, ptr %t2862
  store i64 %r2866, ptr %t2867
  %r2868 = load i64, ptr %t2867
  %r2869 = call i64 @rt_peek(i64 %r2868)
  store i64 %r2869, ptr %t2870
  store i64 1, ptr %t2871
  %r2872 = load i64, ptr %t2870
  %r2873 = load i64, ptr %t2871
  %r2874 = call i64 @rt_wadd(i64 %r2872, i64 %r2873, i64 7)
  store i64 %r2874, ptr %t2875
  %r2876 = load i64, ptr %t2875
  %r2877 = call i64 @rt_s_reserve(i64 %r2865,i64 %r2876)
  store i64 %r2877, ptr %t2878
  %r2879 = load i64, ptr %t2862
  store i64 %r2879, ptr %t2880
  store i64 16, ptr %t2881
  %r2882 = load i64, ptr %t2880
  %r2883 = load i64, ptr %t2881
  %r2884 = call i64 @rt_wadd(i64 %r2882, i64 %r2883, i64 7)
  store i64 %r2884, ptr %t2885
  %r2886 = load i64, ptr %t2885
  %r2887 = call i64 @rt_peek(i64 %r2886)
  store i64 %r2887, ptr %t2888
  %r2889 = load i64, ptr %t2862
  store i64 %r2889, ptr %t2890
  %r2891 = load i64, ptr %t2890
  %r2892 = call i64 @rt_peek(i64 %r2891)
  store i64 %r2892, ptr %t2893
  %r2894 = load i64, ptr %t2888
  %r2895 = load i64, ptr %t2893
  %r2896 = call i64 @rt_wadd(i64 %r2894, i64 %r2895, i64 7)
  store i64 %r2896, ptr %t2897
  %r2898 = load i64, ptr %t2897
  store i64 0, ptr %t2899
  %r2900 = load i64, ptr %t2899
  %r2901 = call i64 @rt_poke8(i64 %r2898,i64 %r2900)
  store i64 %r2901, ptr %t2902
  %r2903 = load i64, ptr %t2862
  store i64 %r2903, ptr %t2904
  store i64 16, ptr %t2905
  %r2906 = load i64, ptr %t2904
  %r2907 = load i64, ptr %t2905
  %r2908 = call i64 @rt_wadd(i64 %r2906, i64 %r2907, i64 7)
  store i64 %r2908, ptr %t2909
  %r2910 = load i64, ptr %t2909
  %r2911 = call i64 @rt_peek(i64 %r2910)
  store i64 %r2911, ptr %t2912
  %r2913 = load i64, ptr %t2912
  ret i64 %r2913
}
define i64 @rt_s_append(i64 %a80,i64 %a81,i64 %a82) {
entry:
  %t2914 = alloca i64
  %t2915 = alloca i64
  %t2916 = alloca i64
  %t2918 = alloca i64
  %t2921 = alloca i64
  %t2923 = alloca i64
  %t2925 = alloca i64
  %t2928 = alloca i64
  %t2930 = alloca i64
  %t2932 = alloca i64
  %t2933 = alloca i64
  %t2938 = alloca i64
  %t2946 = alloca i64
  %t2949 = alloca i64
  %t2951 = alloca i64
  %t2955 = alloca i64
  %t2958 = alloca i64
  %t2960 = alloca i64
  %t2961 = alloca i64
  %t2965 = alloca i64
  %t2968 = alloca i64
  %t2970 = alloca i64
  %t2974 = alloca i64
  %t2977 = alloca i64
  %t2980 = alloca i64
  %t2986 = alloca i64
  %t2941 = alloca i64
  %t2988 = alloca i64
  %t2991 = alloca i64
  %t2993 = alloca i64
  %t2997 = alloca i64
  %t3000 = alloca i64
  store i64 %a80, ptr %t2914
  store i64 %a81, ptr %t2915
  store i64 %a82, ptr %t2916
  %r2917 = load i64, ptr %t2914
  store i64 %r2917, ptr %t2918
  %r2919 = load i64, ptr %t2918
  %r2920 = call i64 @rt_sv_obj(i64 %r2919)
  store i64 %r2920, ptr %t2921
  %r2922 = load i64, ptr %t2921
  store i64 %r2922, ptr %t2923
  %r2924 = load i64, ptr %t2923
  store i64 %r2924, ptr %t2925
  %r2926 = load i64, ptr %t2925
  %r2927 = call i64 @rt_peek(i64 %r2926)
  store i64 %r2927, ptr %t2928
  %r2929 = load i64, ptr %t2928
  store i64 %r2929, ptr %t2930
  %r2931 = load i64, ptr %t2916
  store i64 %r2931, ptr %t2932
  store i64 0, ptr %t2933
  %r2934 = load i64, ptr %t2932
  %r2935 = load i64, ptr %t2933
  %r2936 = icmp sgt i64 %r2934, %r2935
  %r2937 = zext i1 %r2936 to i64
  store i64 %r2937, ptr %t2938
  %r2939 = load i64, ptr %t2938
  %r2940 = icmp ne i64 %r2939, 0
  store i64 zeroinitializer, ptr %t2941
  br i1 %r2940, label %L2942, label %L2944
L2942:
  %r2945 = load i64, ptr %t2923
  store i64 %r2945, ptr %t2946
  %r2947 = load i64, ptr %t2946
  %r2948 = load i64, ptr %t2930
  store i64 %r2948, ptr %t2949
  %r2950 = load i64, ptr %t2916
  store i64 %r2950, ptr %t2951
  %r2952 = load i64, ptr %t2949
  %r2953 = load i64, ptr %t2951
  %r2954 = call i64 @rt_wadd(i64 %r2952, i64 %r2953, i64 7)
  store i64 %r2954, ptr %t2955
  %r2956 = load i64, ptr %t2955
  %r2957 = call i64 @rt_s_reserve(i64 %r2947,i64 %r2956)
  store i64 %r2957, ptr %t2958
  %r2959 = load i64, ptr %t2923
  store i64 %r2959, ptr %t2960
  store i64 16, ptr %t2961
  %r2962 = load i64, ptr %t2960
  %r2963 = load i64, ptr %t2961
  %r2964 = call i64 @rt_wadd(i64 %r2962, i64 %r2963, i64 7)
  store i64 %r2964, ptr %t2965
  %r2966 = load i64, ptr %t2965
  %r2967 = call i64 @rt_peek(i64 %r2966)
  store i64 %r2967, ptr %t2968
  %r2969 = load i64, ptr %t2930
  store i64 %r2969, ptr %t2970
  %r2971 = load i64, ptr %t2968
  %r2972 = load i64, ptr %t2970
  %r2973 = call i64 @rt_wadd(i64 %r2971, i64 %r2972, i64 7)
  store i64 %r2973, ptr %t2974
  %r2975 = load i64, ptr %t2974
  %r2976 = load i64, ptr %t2915
  store i64 %r2976, ptr %t2977
  %r2978 = load i64, ptr %t2977
  %r2979 = load i64, ptr %t2916
  store i64 %r2979, ptr %t2980
  %r2981 = load i64, ptr %t2980
  %r2982 = load i64, ptr %t2974
  %r2983 = load i64, ptr %t2977
  %r2984 = load i64, ptr %t2980
  %r2985 = call i64 @memcpy(i64 %r2982, i64 %r2983, i64 %r2984)
  store i64 %r2985, ptr %t2986
  store i64 0, ptr %t2941
  br label %L2944
L2944:
  %r2987 = load i64, ptr %t2923
  store i64 %r2987, ptr %t2988
  %r2989 = load i64, ptr %t2988
  %r2990 = load i64, ptr %t2930
  store i64 %r2990, ptr %t2991
  %r2992 = load i64, ptr %t2916
  store i64 %r2992, ptr %t2993
  %r2994 = load i64, ptr %t2991
  %r2995 = load i64, ptr %t2993
  %r2996 = call i64 @rt_wadd(i64 %r2994, i64 %r2995, i64 7)
  store i64 %r2996, ptr %t2997
  %r2998 = load i64, ptr %t2997
  %r2999 = call i64 @rt_poke(i64 %r2989,i64 %r2998)
  store i64 %r2999, ptr %t3000
  ret i64 0
}
define i64 @rt_str_push_handle(i64 %a83,i64 %a84) {
entry:
  %t3001 = alloca i64
  %t3002 = alloca i64
  %t3004 = alloca i64
  %t3007 = alloca i64
  %t3010 = alloca i64
  %t3012 = alloca i64
  %t3014 = alloca i64
  %t3017 = alloca i64
  %t3019 = alloca i64
  %t3021 = alloca i64
  %t3024 = alloca i64
  %t3026 = alloca i64
  %t3028 = alloca i64
  %t3029 = alloca i64
  %t3034 = alloca i64
  %t3042 = alloca i64
  %t3045 = alloca i64
  %t3047 = alloca i64
  %t3051 = alloca i64
  %t3054 = alloca i64
  %t3056 = alloca i64
  %t3057 = alloca i64
  %t3061 = alloca i64
  %t3064 = alloca i64
  %t3066 = alloca i64
  %t3070 = alloca i64
  %t3073 = alloca i64
  %t3076 = alloca i64
  %t3077 = alloca i64
  %t3081 = alloca i64
  %t3084 = alloca i64
  %t3087 = alloca i64
  %t3093 = alloca i64
  %t3037 = alloca i64
  %t3095 = alloca i64
  %t3098 = alloca i64
  %t3100 = alloca i64
  %t3104 = alloca i64
  %t3107 = alloca i64
  %t3108 = alloca i64
  store i64 %a83, ptr %t3001
  store i64 %a84, ptr %t3002
  %r3003 = load i64, ptr %t3002
  store i64 %r3003, ptr %t3004
  %r3005 = load i64, ptr %t3004
  %r3006 = call i64 @rt_sv_obj(i64 %r3005)
  store i64 %r3006, ptr %t3007
  %r3008 = load i64, ptr %t3007
  %r3009 = call i64 @rt_peek(i64 %r3008)
  store i64 %r3009, ptr %t3010
  %r3011 = load i64, ptr %t3010
  store i64 %r3011, ptr %t3012
  %r3013 = load i64, ptr %t3001
  store i64 %r3013, ptr %t3014
  %r3015 = load i64, ptr %t3014
  %r3016 = call i64 @rt_sv_obj(i64 %r3015)
  store i64 %r3016, ptr %t3017
  %r3018 = load i64, ptr %t3017
  store i64 %r3018, ptr %t3019
  %r3020 = load i64, ptr %t3019
  store i64 %r3020, ptr %t3021
  %r3022 = load i64, ptr %t3021
  %r3023 = call i64 @rt_peek(i64 %r3022)
  store i64 %r3023, ptr %t3024
  %r3025 = load i64, ptr %t3024
  store i64 %r3025, ptr %t3026
  %r3027 = load i64, ptr %t3012
  store i64 %r3027, ptr %t3028
  store i64 0, ptr %t3029
  %r3030 = load i64, ptr %t3028
  %r3031 = load i64, ptr %t3029
  %r3032 = icmp sgt i64 %r3030, %r3031
  %r3033 = zext i1 %r3032 to i64
  store i64 %r3033, ptr %t3034
  %r3035 = load i64, ptr %t3034
  %r3036 = icmp ne i64 %r3035, 0
  store i64 zeroinitializer, ptr %t3037
  br i1 %r3036, label %L3038, label %L3040
L3038:
  %r3041 = load i64, ptr %t3019
  store i64 %r3041, ptr %t3042
  %r3043 = load i64, ptr %t3042
  %r3044 = load i64, ptr %t3026
  store i64 %r3044, ptr %t3045
  %r3046 = load i64, ptr %t3012
  store i64 %r3046, ptr %t3047
  %r3048 = load i64, ptr %t3045
  %r3049 = load i64, ptr %t3047
  %r3050 = call i64 @rt_wadd(i64 %r3048, i64 %r3049, i64 7)
  store i64 %r3050, ptr %t3051
  %r3052 = load i64, ptr %t3051
  %r3053 = call i64 @rt_s_reserve(i64 %r3043,i64 %r3052)
  store i64 %r3053, ptr %t3054
  %r3055 = load i64, ptr %t3019
  store i64 %r3055, ptr %t3056
  store i64 16, ptr %t3057
  %r3058 = load i64, ptr %t3056
  %r3059 = load i64, ptr %t3057
  %r3060 = call i64 @rt_wadd(i64 %r3058, i64 %r3059, i64 7)
  store i64 %r3060, ptr %t3061
  %r3062 = load i64, ptr %t3061
  %r3063 = call i64 @rt_peek(i64 %r3062)
  store i64 %r3063, ptr %t3064
  %r3065 = load i64, ptr %t3026
  store i64 %r3065, ptr %t3066
  %r3067 = load i64, ptr %t3064
  %r3068 = load i64, ptr %t3066
  %r3069 = call i64 @rt_wadd(i64 %r3067, i64 %r3068, i64 7)
  store i64 %r3069, ptr %t3070
  %r3071 = load i64, ptr %t3070
  %r3072 = load i64, ptr %t3002
  store i64 %r3072, ptr %t3073
  %r3074 = load i64, ptr %t3073
  %r3075 = call i64 @rt_sv_obj(i64 %r3074)
  store i64 %r3075, ptr %t3076
  store i64 16, ptr %t3077
  %r3078 = load i64, ptr %t3076
  %r3079 = load i64, ptr %t3077
  %r3080 = call i64 @rt_wadd(i64 %r3078, i64 %r3079, i64 7)
  store i64 %r3080, ptr %t3081
  %r3082 = load i64, ptr %t3081
  %r3083 = call i64 @rt_peek(i64 %r3082)
  store i64 %r3083, ptr %t3084
  %r3085 = load i64, ptr %t3084
  %r3086 = load i64, ptr %t3012
  store i64 %r3086, ptr %t3087
  %r3088 = load i64, ptr %t3087
  %r3089 = load i64, ptr %t3070
  %r3090 = load i64, ptr %t3084
  %r3091 = load i64, ptr %t3087
  %r3092 = call i64 @memcpy(i64 %r3089, i64 %r3090, i64 %r3091)
  store i64 %r3092, ptr %t3093
  store i64 0, ptr %t3037
  br label %L3040
L3040:
  %r3094 = load i64, ptr %t3019
  store i64 %r3094, ptr %t3095
  %r3096 = load i64, ptr %t3095
  %r3097 = load i64, ptr %t3026
  store i64 %r3097, ptr %t3098
  %r3099 = load i64, ptr %t3012
  store i64 %r3099, ptr %t3100
  %r3101 = load i64, ptr %t3098
  %r3102 = load i64, ptr %t3100
  %r3103 = call i64 @rt_wadd(i64 %r3101, i64 %r3102, i64 7)
  store i64 %r3103, ptr %t3104
  %r3105 = load i64, ptr %t3104
  %r3106 = call i64 @rt_poke(i64 %r3096,i64 %r3105)
  store i64 %r3106, ptr %t3107
  store i64 0, ptr %t3108
  %r3109 = load i64, ptr %t3108
  ret i64 %r3109
}
define i64 @rt_str_push_cstr(i64 %a85,i64 %a86) {
entry:
  %t3110 = alloca i64
  %t3111 = alloca i64
  %t3112 = alloca i64
  %t3114 = alloca i64
  %t3119 = alloca i64
  %t3121 = alloca i64
  %t3125 = alloca i64
  %t3128 = alloca i64
  %t3129 = alloca i64
  %t3134 = alloca i64
  %t3137 = alloca i64
  %t3141 = alloca i64
  %t3144 = alloca i64
  %t3147 = alloca i64
  %t3150 = alloca i64
  %t3153 = alloca i64
  %t3154 = alloca i64
  store i64 %a85, ptr %t3110
  store i64 %a86, ptr %t3111
  store i64 0, ptr %t3112
  %r3113 = load i64, ptr %t3112
  store i64 %r3113, ptr %t3114
  br label %L3115
L3115:
  %r3118 = load i64, ptr %t3111
  store i64 %r3118, ptr %t3119
  %r3120 = load i64, ptr %t3114
  store i64 %r3120, ptr %t3121
  %r3122 = load i64, ptr %t3119
  %r3123 = load i64, ptr %t3121
  %r3124 = call i64 @rt_wadd(i64 %r3122, i64 %r3123, i64 7)
  store i64 %r3124, ptr %t3125
  %r3126 = load i64, ptr %t3125
  %r3127 = call i64 @rt_peek8(i64 %r3126)
  store i64 %r3127, ptr %t3128
  store i64 0, ptr %t3129
  %r3130 = load i64, ptr %t3128
  %r3131 = load i64, ptr %t3129
  %r3132 = icmp ne i64 %r3130, %r3131
  %r3133 = zext i1 %r3132 to i64
  store i64 %r3133, ptr %t3134
  %r3135 = load i64, ptr %t3134
  %r3136 = icmp ne i64 %r3135, 0
  br i1 %r3136, label %L3116, label %L3117
L3116:
  store i64 1, ptr %t3137
  %r3138 = load i64, ptr %t3114
  %r3139 = load i64, ptr %t3137
  %r3140 = call i64 @rt_wadd(i64 %r3138, i64 %r3139, i64 7)
  store i64 %r3140, ptr %t3141
  %r3142 = load i64, ptr %t3141
  store i64 %r3142, ptr %t3114
  br label %L3115
L3117:
  %r3143 = load i64, ptr %t3110
  store i64 %r3143, ptr %t3144
  %r3145 = load i64, ptr %t3144
  %r3146 = load i64, ptr %t3111
  store i64 %r3146, ptr %t3147
  %r3148 = load i64, ptr %t3147
  %r3149 = load i64, ptr %t3114
  store i64 %r3149, ptr %t3150
  %r3151 = load i64, ptr %t3150
  %r3152 = call i64 @rt_s_append(i64 %r3145,i64 %r3148,i64 %r3151)
  store i64 %r3152, ptr %t3153
  store i64 0, ptr %t3154
  %r3155 = load i64, ptr %t3154
  ret i64 %r3155
}
define i64 @rt_push_digits(i64 %a87,i64 %a88) {
entry:
  %t3156 = alloca i64
  %t3157 = alloca i64
  %t3159 = alloca i64
  %t3160 = alloca i64
  %t3165 = alloca i64
  %t3173 = alloca i64
  %t3176 = alloca i64
  %t3177 = alloca i64
  %t3181 = alloca i64
  %t3184 = alloca i64
  %t3168 = alloca i64
  %t3186 = alloca i64
  %t3188 = alloca i64
  %t3190 = alloca i64
  %t3191 = alloca i64
  %t3195 = alloca i64
  %t3199 = alloca i64
  %t3202 = alloca i64
  store i64 %a87, ptr %t3156
  store i64 %a88, ptr %t3157
  %r3158 = load i64, ptr %t3157
  store i64 %r3158, ptr %t3159
  store i64 10, ptr %t3160
  %r3161 = load i64, ptr %t3159
  %r3162 = load i64, ptr %t3160
  %r3163 = icmp sge i64 %r3161, %r3162
  %r3164 = zext i1 %r3163 to i64
  store i64 %r3164, ptr %t3165
  %r3166 = load i64, ptr %t3165
  %r3167 = icmp ne i64 %r3166, 0
  store i64 zeroinitializer, ptr %t3168
  br i1 %r3167, label %L3169, label %L3171
L3169:
  %r3172 = load i64, ptr %t3156
  store i64 %r3172, ptr %t3173
  %r3174 = load i64, ptr %t3173
  %r3175 = load i64, ptr %t3157
  store i64 %r3175, ptr %t3176
  store i64 10, ptr %t3177
  %r3178 = load i64, ptr %t3176
  %r3179 = load i64, ptr %t3177
  %r3180 = call i64 @rt_wquotient(i64 %r3178, i64 %r3179, i64 7)
  store i64 %r3180, ptr %t3181
  %r3182 = load i64, ptr %t3181
  %r3183 = call i64 @rt_push_digits(i64 %r3174,i64 %r3182)
  store i64 %r3183, ptr %t3184
  store i64 0, ptr %t3168
  br label %L3171
L3171:
  %r3185 = load i64, ptr %t3156
  store i64 %r3185, ptr %t3186
  %r3187 = load i64, ptr %t3186
  store i64 48, ptr %t3188
  %r3189 = load i64, ptr %t3157
  store i64 %r3189, ptr %t3190
  store i64 10, ptr %t3191
  %r3192 = load i64, ptr %t3190
  %r3193 = load i64, ptr %t3191
  %r3194 = call i64 @rt_wremainder(i64 %r3192, i64 %r3193, i64 7)
  store i64 %r3194, ptr %t3195
  %r3196 = load i64, ptr %t3188
  %r3197 = load i64, ptr %t3195
  %r3198 = call i64 @rt_wadd(i64 %r3196, i64 %r3197, i64 7)
  store i64 %r3198, ptr %t3199
  %r3200 = load i64, ptr %t3199
  %r3201 = call i64 @rt_str_push_byte(i64 %r3187,i64 %r3200)
  store i64 %r3201, ptr %t3202
  ret i64 0
}
define i64 @rt_push_digits_neg(i64 %a89,i64 %a90) {
entry:
  %t3203 = alloca i64
  %t3204 = alloca i64
  %t3206 = alloca i64
  %t3207 = alloca i64
  %t3212 = alloca i64
  %t3220 = alloca i64
  %t3223 = alloca i64
  %t3224 = alloca i64
  %t3228 = alloca i64
  %t3231 = alloca i64
  %t3215 = alloca i64
  %t3233 = alloca i64
  %t3235 = alloca i64
  %t3237 = alloca i64
  %t3238 = alloca i64
  %t3242 = alloca i64
  %t3246 = alloca i64
  %t3249 = alloca i64
  store i64 %a89, ptr %t3203
  store i64 %a90, ptr %t3204
  %r3205 = load i64, ptr %t3204
  store i64 %r3205, ptr %t3206
  store i64 -10, ptr %t3207
  %r3208 = load i64, ptr %t3206
  %r3209 = load i64, ptr %t3207
  %r3210 = icmp sle i64 %r3208, %r3209
  %r3211 = zext i1 %r3210 to i64
  store i64 %r3211, ptr %t3212
  %r3213 = load i64, ptr %t3212
  %r3214 = icmp ne i64 %r3213, 0
  store i64 zeroinitializer, ptr %t3215
  br i1 %r3214, label %L3216, label %L3218
L3216:
  %r3219 = load i64, ptr %t3203
  store i64 %r3219, ptr %t3220
  %r3221 = load i64, ptr %t3220
  %r3222 = load i64, ptr %t3204
  store i64 %r3222, ptr %t3223
  store i64 10, ptr %t3224
  %r3225 = load i64, ptr %t3223
  %r3226 = load i64, ptr %t3224
  %r3227 = call i64 @rt_wquotient(i64 %r3225, i64 %r3226, i64 7)
  store i64 %r3227, ptr %t3228
  %r3229 = load i64, ptr %t3228
  %r3230 = call i64 @rt_push_digits_neg(i64 %r3221,i64 %r3229)
  store i64 %r3230, ptr %t3231
  store i64 0, ptr %t3215
  br label %L3218
L3218:
  %r3232 = load i64, ptr %t3203
  store i64 %r3232, ptr %t3233
  %r3234 = load i64, ptr %t3233
  store i64 48, ptr %t3235
  %r3236 = load i64, ptr %t3204
  store i64 %r3236, ptr %t3237
  store i64 10, ptr %t3238
  %r3239 = load i64, ptr %t3237
  %r3240 = load i64, ptr %t3238
  %r3241 = call i64 @rt_wremainder(i64 %r3239, i64 %r3240, i64 7)
  store i64 %r3241, ptr %t3242
  %r3243 = load i64, ptr %t3235
  %r3244 = load i64, ptr %t3242
  %r3245 = call i64 @rt_wsub(i64 %r3243, i64 %r3244, i64 7)
  store i64 %r3245, ptr %t3246
  %r3247 = load i64, ptr %t3246
  %r3248 = call i64 @rt_str_push_byte(i64 %r3234,i64 %r3247)
  store i64 %r3248, ptr %t3249
  ret i64 0
}
define i64 @rt_push_digits_unsigned(i64 %a91,i64 %a92) {
entry:
  %t3250 = alloca i64
  %t3251 = alloca i64
  %t3253 = alloca i64
  %t3254 = alloca i64
  %t3259 = alloca i64
  %t3267 = alloca i64
  %t3270 = alloca i64
  %t3273 = alloca i64
  %t3262 = alloca i64
  %t3276 = alloca i64
  %t3280 = alloca i64
  %t3282 = alloca i64
  %t3284 = alloca i64
  %t3288 = alloca i64
  %t3290 = alloca i64
  %t3292 = alloca i64
  %t3295 = alloca i64
  %t3298 = alloca i64
  %t3300 = alloca i64
  %t3302 = alloca i64
  %t3304 = alloca i64
  %t3308 = alloca i64
  %t3311 = alloca i64
  store i64 %a91, ptr %t3250
  store i64 %a92, ptr %t3251
  %r3252 = load i64, ptr %t3251
  store i64 %r3252, ptr %t3253
  store i64 0, ptr %t3254
  %r3255 = load i64, ptr %t3253
  %r3256 = load i64, ptr %t3254
  %r3257 = icmp sge i64 %r3255, %r3256
  %r3258 = zext i1 %r3257 to i64
  store i64 %r3258, ptr %t3259
  %r3260 = load i64, ptr %t3259
  %r3261 = icmp ne i64 %r3260, 0
  store i64 zeroinitializer, ptr %t3262
  br i1 %r3261, label %L3263, label %L3265
L3263:
  %r3266 = load i64, ptr %t3250
  store i64 %r3266, ptr %t3267
  %r3268 = load i64, ptr %t3267
  %r3269 = load i64, ptr %t3251
  store i64 %r3269, ptr %t3270
  %r3271 = load i64, ptr %t3270
  %r3272 = call i64 @rt_push_digits(i64 %r3268,i64 %r3271)
  store i64 %r3272, ptr %t3273
  ret i64 0
L3274:
  store i64 0, ptr %t3262
  br label %L3265
L3265:
  %r3275 = load i64, ptr %t3251
  store i64 %r3275, ptr %t3276
  %r3277 = load i64, ptr %t3276
  %r3278 = load i64, ptr %t3276
  %r3279 = call i64 @tr_udiv10(i64 %r3278)
  store i64 %r3279, ptr %t3280
  %r3281 = load i64, ptr %t3280
  store i64 %r3281, ptr %t3282
  %r3283 = load i64, ptr %t3251
  store i64 %r3283, ptr %t3284
  %r3285 = load i64, ptr %t3284
  %r3286 = load i64, ptr %t3284
  %r3287 = call i64 @tr_urem10(i64 %r3286)
  store i64 %r3287, ptr %t3288
  %r3289 = load i64, ptr %t3288
  store i64 %r3289, ptr %t3290
  %r3291 = load i64, ptr %t3250
  store i64 %r3291, ptr %t3292
  %r3293 = load i64, ptr %t3292
  %r3294 = load i64, ptr %t3282
  store i64 %r3294, ptr %t3295
  %r3296 = load i64, ptr %t3295
  %r3297 = call i64 @rt_push_digits(i64 %r3293,i64 %r3296)
  store i64 %r3297, ptr %t3298
  %r3299 = load i64, ptr %t3250
  store i64 %r3299, ptr %t3300
  %r3301 = load i64, ptr %t3300
  store i64 48, ptr %t3302
  %r3303 = load i64, ptr %t3290
  store i64 %r3303, ptr %t3304
  %r3305 = load i64, ptr %t3302
  %r3306 = load i64, ptr %t3304
  %r3307 = call i64 @rt_wadd(i64 %r3305, i64 %r3306, i64 7)
  store i64 %r3307, ptr %t3308
  %r3309 = load i64, ptr %t3308
  %r3310 = call i64 @rt_str_push_byte(i64 %r3301,i64 %r3309)
  store i64 %r3310, ptr %t3311
  ret i64 0
}
define i64 @rt_push_float(i64 %a93,i64 %a94,i64 %a95) {
entry:
  %t3312 = alloca i64
  %t3313 = alloca i64
  %t3314 = alloca i64
  %t3316 = alloca i64
  %t3318 = alloca i64
  %t3320 = alloca i64
  %t3321 = alloca i64
  %t3326 = alloca i64
  %t3334 = alloca i64
  %t3338 = alloca i64
  %t3329 = alloca i64
  %t3341 = alloca i64
  %t3345 = alloca i64
  %t3347 = alloca i64
  %t3349 = alloca i64
  %t3350 = alloca i64
  %t3355 = alloca i64
  %t3363 = alloca i64
  %t3365 = alloca i64
  %t3368 = alloca i64
  %t3370 = alloca i64
  %t3372 = alloca i64
  %t3375 = alloca i64
  %t3377 = alloca i64
  %t3379 = alloca i64
  %t3382 = alloca i64
  %t3358 = alloca i64
  %t3385 = alloca i64
  %t3386 = alloca i64
  %t3391 = alloca i64
  %t3399 = alloca i64
  %t3401 = alloca i64
  %t3404 = alloca i64
  %t3394 = alloca i64
  %t3406 = alloca i64
  %t3407 = alloca i64
  %t3412 = alloca i64
  %t3420 = alloca i64
  %t3422 = alloca i64
  %t3425 = alloca i64
  %t3427 = alloca i64
  %t3429 = alloca i64
  %t3432 = alloca i64
  %t3434 = alloca i64
  %t3436 = alloca i64
  %t3439 = alloca i64
  %t3415 = alloca i64
  %t3441 = alloca i64
  %t3443 = alloca i64
  %t3446 = alloca i64
  %t3448 = alloca i64
  %t3449 = alloca i64
  %t3451 = alloca i64
  %t3452 = alloca i64
  %t3454 = alloca i64
  %t3459 = alloca i64
  %t3463 = alloca i64
  %t3465 = alloca i64
  %t3468 = alloca i64
  %t3471 = alloca i64
  %t3478 = alloca i64
  %t3480 = alloca i64
  %t3484 = alloca i64
  %t3486 = alloca i64
  %t3488 = alloca i64
  %t3491 = alloca i64
  %t3494 = alloca i64
  %t3500 = alloca i64
  %t3502 = alloca i64
  %t3504 = alloca i64
  %t3505 = alloca i64
  %t3510 = alloca i64
  %t3512 = alloca i64
  %t3518 = alloca i64
  %t3519 = alloca i64
  %t3524 = alloca i64
  %t3532 = alloca i64
  %t3534 = alloca i64
  %t3538 = alloca i64
  %t3528 = alloca i64
  %t3541 = alloca i64
  %t3544 = alloca i64
  %t3547 = alloca i64
  %t3549 = alloca i64
  store i64 %a93, ptr %t3312
  store i64 %a94, ptr %t3313
  store i64 %a95, ptr %t3314
  %r3315 = load i64, ptr %t3313
  store i64 %r3315, ptr %t3316
  %r3317 = load i64, ptr %t3316
  store i64 %r3317, ptr %t3318
  %r3319 = load i64, ptr %t3314
  store i64 %r3319, ptr %t3320
  store i64 0, ptr %t3321
  %r3322 = load i64, ptr %t3320
  %r3323 = load i64, ptr %t3321
  %r3324 = icmp ne i64 %r3322, %r3323
  %r3325 = zext i1 %r3324 to i64
  store i64 %r3325, ptr %t3326
  %r3327 = load i64, ptr %t3326
  %r3328 = icmp ne i64 %r3327, 0
  store i64 zeroinitializer, ptr %t3329
  br i1 %r3328, label %L3330, label %L3332
L3330:
  %r3333 = load i64, ptr %t3313
  store i64 %r3333, ptr %t3334
  %r3335 = load i64, ptr %t3334
  %r3336 = load i64, ptr %t3334
  %r3337 = call i64 @tr_fwiden(i64 %r3336)
  store i64 %r3337, ptr %t3338
  %r3339 = load i64, ptr %t3338
  store i64 %r3339, ptr %t3318
  store i64 0, ptr %t3329
  br label %L3332
L3332:
  %r3340 = load i64, ptr %t3318
  store i64 %r3340, ptr %t3341
  %r3342 = load i64, ptr %t3341
  %r3343 = load i64, ptr %t3341
  %r3344 = call i64 @tr_fclass(i64 %r3343)
  store i64 %r3344, ptr %t3345
  %r3346 = load i64, ptr %t3345
  store i64 %r3346, ptr %t3347
  %r3348 = load i64, ptr %t3347
  store i64 %r3348, ptr %t3349
  store i64 1, ptr %t3350
  %r3351 = load i64, ptr %t3349
  %r3352 = load i64, ptr %t3350
  %r3353 = icmp eq i64 %r3351, %r3352
  %r3354 = zext i1 %r3353 to i64
  store i64 %r3354, ptr %t3355
  %r3356 = load i64, ptr %t3355
  %r3357 = icmp ne i64 %r3356, 0
  store i64 zeroinitializer, ptr %t3358
  br i1 %r3357, label %L3359, label %L3361
L3359:
  %r3362 = load i64, ptr %t3312
  store i64 %r3362, ptr %t3363
  %r3364 = load i64, ptr %t3363
  store i64 78, ptr %t3365
  %r3366 = load i64, ptr %t3365
  %r3367 = call i64 @rt_str_push_byte(i64 %r3364,i64 %r3366)
  store i64 %r3367, ptr %t3368
  %r3369 = load i64, ptr %t3312
  store i64 %r3369, ptr %t3370
  %r3371 = load i64, ptr %t3370
  store i64 97, ptr %t3372
  %r3373 = load i64, ptr %t3372
  %r3374 = call i64 @rt_str_push_byte(i64 %r3371,i64 %r3373)
  store i64 %r3374, ptr %t3375
  %r3376 = load i64, ptr %t3312
  store i64 %r3376, ptr %t3377
  %r3378 = load i64, ptr %t3377
  store i64 78, ptr %t3379
  %r3380 = load i64, ptr %t3379
  %r3381 = call i64 @rt_str_push_byte(i64 %r3378,i64 %r3380)
  store i64 %r3381, ptr %t3382
  ret i64 0
L3383:
  store i64 0, ptr %t3358
  br label %L3361
L3361:
  %r3384 = load i64, ptr %t3347
  store i64 %r3384, ptr %t3385
  store i64 3, ptr %t3386
  %r3387 = load i64, ptr %t3385
  %r3388 = load i64, ptr %t3386
  %r3389 = icmp eq i64 %r3387, %r3388
  %r3390 = zext i1 %r3389 to i64
  store i64 %r3390, ptr %t3391
  %r3392 = load i64, ptr %t3391
  %r3393 = icmp ne i64 %r3392, 0
  store i64 zeroinitializer, ptr %t3394
  br i1 %r3393, label %L3395, label %L3397
L3395:
  %r3398 = load i64, ptr %t3312
  store i64 %r3398, ptr %t3399
  %r3400 = load i64, ptr %t3399
  store i64 45, ptr %t3401
  %r3402 = load i64, ptr %t3401
  %r3403 = call i64 @rt_str_push_byte(i64 %r3400,i64 %r3402)
  store i64 %r3403, ptr %t3404
  store i64 0, ptr %t3394
  br label %L3397
L3397:
  %r3405 = load i64, ptr %t3347
  store i64 %r3405, ptr %t3406
  store i64 2, ptr %t3407
  %r3408 = load i64, ptr %t3406
  %r3409 = load i64, ptr %t3407
  %r3410 = icmp sge i64 %r3408, %r3409
  %r3411 = zext i1 %r3410 to i64
  store i64 %r3411, ptr %t3412
  %r3413 = load i64, ptr %t3412
  %r3414 = icmp ne i64 %r3413, 0
  store i64 zeroinitializer, ptr %t3415
  br i1 %r3414, label %L3416, label %L3418
L3416:
  %r3419 = load i64, ptr %t3312
  store i64 %r3419, ptr %t3420
  %r3421 = load i64, ptr %t3420
  store i64 105, ptr %t3422
  %r3423 = load i64, ptr %t3422
  %r3424 = call i64 @rt_str_push_byte(i64 %r3421,i64 %r3423)
  store i64 %r3424, ptr %t3425
  %r3426 = load i64, ptr %t3312
  store i64 %r3426, ptr %t3427
  %r3428 = load i64, ptr %t3427
  store i64 110, ptr %t3429
  %r3430 = load i64, ptr %t3429
  %r3431 = call i64 @rt_str_push_byte(i64 %r3428,i64 %r3430)
  store i64 %r3431, ptr %t3432
  %r3433 = load i64, ptr %t3312
  store i64 %r3433, ptr %t3434
  %r3435 = load i64, ptr %t3434
  store i64 102, ptr %t3436
  %r3437 = load i64, ptr %t3436
  %r3438 = call i64 @rt_str_push_byte(i64 %r3435,i64 %r3437)
  store i64 %r3438, ptr %t3439
  ret i64 0
L3440:
  store i64 0, ptr %t3415
  br label %L3418
L3418:
  store i64 0, ptr %t3441
  %r3442 = load i64, ptr %t3441
  store i64 48, ptr %t3443
  %r3444 = load i64, ptr %t3443
  %r3445 = call i64 @rt_resize(i64 %r3442,i64 %r3444)
  store i64 %r3445, ptr %t3446
  %r3447 = load i64, ptr %t3446
  store i64 %r3447, ptr %t3448
  store i64 1, ptr %t3449
  %r3450 = load i64, ptr %t3449
  store i64 %r3450, ptr %t3451
  store i64 1, ptr %t3452
  %r3453 = load i64, ptr %t3452
  store i64 %r3453, ptr %t3454
  br label %L3455
L3455:
  %r3458 = load i64, ptr %t3454
  store i64 %r3458, ptr %t3459
  %r3460 = load i64, ptr %t3459
  %r3461 = icmp ne i64 %r3460, 0
  br i1 %r3461, label %L3456, label %L3457
L3456:
  %r3462 = load i64, ptr %t3448
  store i64 %r3462, ptr %t3463
  %r3464 = load i64, ptr %t3463
  store i64 48, ptr %t3465
  %r3466 = load i64, ptr %t3465
  %r3467 = load i64, ptr %t3451
  store i64 %r3467, ptr %t3468
  %r3469 = load i64, ptr %t3468
  %r3470 = load i64, ptr %t3318
  store i64 %r3470, ptr %t3471
  %r3472 = load i64, ptr %t3471
  %r3473 = load i64, ptr %t3463
  %r3474 = load i64, ptr %t3465
  %r3475 = load i64, ptr %t3468
  %r3476 = load i64, ptr %t3471
  %r3477 = call i64 @tr_fmt_g(i64 %r3473, i64 %r3474, i64 %r3475, i64 %r3476)
  store i64 %r3477, ptr %t3478
  %r3479 = load i64, ptr %t3448
  store i64 %r3479, ptr %t3480
  %r3481 = load i64, ptr %t3480
  %r3482 = load i64, ptr %t3480
  %r3483 = call i64 @tr_strtod(i64 %r3482)
  store i64 %r3483, ptr %t3484
  %r3485 = load i64, ptr %t3484
  store i64 %r3485, ptr %t3486
  %r3487 = load i64, ptr %t3486
  store i64 %r3487, ptr %t3488
  %r3489 = load i64, ptr %t3488
  %r3490 = load i64, ptr %t3318
  store i64 %r3490, ptr %t3491
  %r3492 = load i64, ptr %t3491
  %r3493 = load i64, ptr %t3314
  store i64 %r3493, ptr %t3494
  %r3495 = load i64, ptr %t3494
  %r3496 = load i64, ptr %t3488
  %r3497 = load i64, ptr %t3491
  %r3498 = load i64, ptr %t3494
  %r3499 = call i64 @tr_fsame(i64 %r3496, i64 %r3497, i64 %r3498)
  store i64 %r3499, ptr %t3500
  %r3501 = load i64, ptr %t3500
  store i64 %r3501, ptr %t3502
  %r3503 = load i64, ptr %t3502
  store i64 %r3503, ptr %t3504
  store i64 0, ptr %t3505
  %r3506 = load i64, ptr %t3504
  %r3507 = load i64, ptr %t3505
  %r3508 = icmp ne i64 %r3506, %r3507
  %r3509 = zext i1 %r3508 to i64
  store i64 %r3509, ptr %t3510
  %r3511 = load i64, ptr %t3510
  store i64 %r3511, ptr %t3512
  %r3513 = load i64, ptr %t3512
  %r3514 = icmp ne i64 %r3513, 0
  br i1 %r3514, label %L3516, label %L3515
L3515:
  %r3517 = load i64, ptr %t3451
  store i64 %r3517, ptr %t3518
  store i64 17, ptr %t3519
  %r3520 = load i64, ptr %t3518
  %r3521 = load i64, ptr %t3519
  %r3522 = icmp sge i64 %r3520, %r3521
  %r3523 = zext i1 %r3522 to i64
  store i64 %r3523, ptr %t3524
  %r3525 = load i64, ptr %t3524
  store i64 %r3525, ptr %t3512
  br label %L3516
L3516:
  %r3526 = load i64, ptr %t3512
  %r3527 = icmp ne i64 %r3526, 0
  store i64 zeroinitializer, ptr %t3528
  br i1 %r3527, label %L3529, label %L3530
L3529:
  store i64 0, ptr %t3532
  %r3533 = load i64, ptr %t3532
  store i64 %r3533, ptr %t3454
  store i64 0, ptr %t3528
  br label %L3531
L3530:
  store i64 1, ptr %t3534
  %r3535 = load i64, ptr %t3451
  %r3536 = load i64, ptr %t3534
  %r3537 = call i64 @rt_wadd(i64 %r3535, i64 %r3536, i64 7)
  store i64 %r3537, ptr %t3538
  %r3539 = load i64, ptr %t3538
  store i64 %r3539, ptr %t3451
  store i64 0, ptr %t3528
  br label %L3531
L3531:
  br label %L3455
L3457:
  %r3540 = load i64, ptr %t3312
  store i64 %r3540, ptr %t3541
  %r3542 = load i64, ptr %t3541
  %r3543 = load i64, ptr %t3448
  store i64 %r3543, ptr %t3544
  %r3545 = load i64, ptr %t3544
  %r3546 = call i64 @rt_str_push_cstr(i64 %r3542,i64 %r3545)
  store i64 %r3546, ptr %t3547
  %r3548 = load i64, ptr %t3448
  store i64 %r3548, ptr %t3549
  %r3550 = load i64, ptr %t3549
  %r3551 = load i64, ptr %t3549
  call void @free(i64 %r3551)
  ret i64 0
}
define i64 @rt_str_push_value(i64 %a96,i64 %a97,i64 %a98) {
entry:
  %t3552 = alloca i64
  %t3553 = alloca i64
  %t3554 = alloca i64
  %t3556 = alloca i64
  %t3557 = alloca i64
  %t3562 = alloca i64
  %t3570 = alloca i64
  %t3573 = alloca i64
  %t3576 = alloca i64
  %t3565 = alloca i64
  %t3580 = alloca i64
  %t3581 = alloca i64
  %t3586 = alloca i64
  %t3594 = alloca i64
  %t3597 = alloca i64
  %t3600 = alloca i64
  %t3589 = alloca i64
  %t3604 = alloca i64
  %t3605 = alloca i64
  %t3610 = alloca i64
  %t3618 = alloca i64
  %t3619 = alloca i64
  %t3624 = alloca i64
  %t3632 = alloca i64
  %t3634 = alloca i64
  %t3637 = alloca i64
  %t3639 = alloca i64
  %t3641 = alloca i64
  %t3644 = alloca i64
  %t3646 = alloca i64
  %t3648 = alloca i64
  %t3651 = alloca i64
  %t3653 = alloca i64
  %t3655 = alloca i64
  %t3658 = alloca i64
  %t3660 = alloca i64
  %t3662 = alloca i64
  %t3665 = alloca i64
  %t3667 = alloca i64
  %t3669 = alloca i64
  %t3672 = alloca i64
  %t3674 = alloca i64
  %t3676 = alloca i64
  %t3679 = alloca i64
  %t3681 = alloca i64
  %t3683 = alloca i64
  %t3686 = alloca i64
  %t3688 = alloca i64
  %t3690 = alloca i64
  %t3693 = alloca i64
  %t3627 = alloca i64
  %t3694 = alloca i64
  %t3613 = alloca i64
  %t3698 = alloca i64
  %t3699 = alloca i64
  %t3704 = alloca i64
  %t3712 = alloca i64
  %t3715 = alloca i64
  %t3718 = alloca i64
  %t3719 = alloca i64
  %t3707 = alloca i64
  %t3723 = alloca i64
  %t3724 = alloca i64
  %t3729 = alloca i64
  %t3737 = alloca i64
  %t3740 = alloca i64
  %t3742 = alloca i64
  %t3745 = alloca i64
  %t3746 = alloca i64
  %t3732 = alloca i64
  %t3750 = alloca i64
  %t3751 = alloca i64
  %t3756 = alloca i64
  %t3764 = alloca i64
  %t3767 = alloca i64
  %t3769 = alloca i64
  %t3772 = alloca i64
  %t3773 = alloca i64
  %t3759 = alloca i64
  %t3777 = alloca i64
  %t3778 = alloca i64
  %t3783 = alloca i64
  %t3791 = alloca i64
  %t3793 = alloca i64
  %t3796 = alloca i64
  %t3798 = alloca i64
  %t3801 = alloca i64
  %t3804 = alloca i64
  %t3805 = alloca i64
  %t3786 = alloca i64
  %t3809 = alloca i64
  %t3812 = alloca i64
  %t3815 = alloca i64
  %t3816 = alloca i64
  store i64 %a96, ptr %t3552
  store i64 %a97, ptr %t3553
  store i64 %a98, ptr %t3554
  %r3555 = load i64, ptr %t3553
  store i64 %r3555, ptr %t3556
  store i64 3, ptr %t3557
  %r3558 = load i64, ptr %t3556
  %r3559 = load i64, ptr %t3557
  %r3560 = icmp eq i64 %r3558, %r3559
  %r3561 = zext i1 %r3560 to i64
  store i64 %r3561, ptr %t3562
  %r3563 = load i64, ptr %t3562
  %r3564 = icmp ne i64 %r3563, 0
  store i64 zeroinitializer, ptr %t3565
  br i1 %r3564, label %L3566, label %L3568
L3566:
  %r3569 = load i64, ptr %t3552
  store i64 %r3569, ptr %t3570
  %r3571 = load i64, ptr %t3570
  %r3572 = load i64, ptr %t3554
  store i64 %r3572, ptr %t3573
  %r3574 = load i64, ptr %t3573
  %r3575 = call i64 @rt_str_push_handle(i64 %r3571,i64 %r3574)
  store i64 %r3575, ptr %t3576
  %r3577 = load i64, ptr %t3576
  ret i64 %r3577
L3578:
  store i64 0, ptr %t3565
  br label %L3568
L3568:
  %r3579 = load i64, ptr %t3553
  store i64 %r3579, ptr %t3580
  store i64 2, ptr %t3581
  %r3582 = load i64, ptr %t3580
  %r3583 = load i64, ptr %t3581
  %r3584 = icmp eq i64 %r3582, %r3583
  %r3585 = zext i1 %r3584 to i64
  store i64 %r3585, ptr %t3586
  %r3587 = load i64, ptr %t3586
  %r3588 = icmp ne i64 %r3587, 0
  store i64 zeroinitializer, ptr %t3589
  br i1 %r3588, label %L3590, label %L3592
L3590:
  %r3593 = load i64, ptr %t3552
  store i64 %r3593, ptr %t3594
  %r3595 = load i64, ptr %t3594
  %r3596 = load i64, ptr %t3554
  store i64 %r3596, ptr %t3597
  %r3598 = load i64, ptr %t3597
  %r3599 = call i64 @rt_str_push_char(i64 %r3595,i64 %r3598)
  store i64 %r3599, ptr %t3600
  %r3601 = load i64, ptr %t3600
  ret i64 %r3601
L3602:
  store i64 0, ptr %t3589
  br label %L3592
L3592:
  %r3603 = load i64, ptr %t3553
  store i64 %r3603, ptr %t3604
  store i64 1, ptr %t3605
  %r3606 = load i64, ptr %t3604
  %r3607 = load i64, ptr %t3605
  %r3608 = icmp eq i64 %r3606, %r3607
  %r3609 = zext i1 %r3608 to i64
  store i64 %r3609, ptr %t3610
  %r3611 = load i64, ptr %t3610
  %r3612 = icmp ne i64 %r3611, 0
  store i64 zeroinitializer, ptr %t3613
  br i1 %r3612, label %L3614, label %L3616
L3614:
  %r3617 = load i64, ptr %t3554
  store i64 %r3617, ptr %t3618
  store i64 0, ptr %t3619
  %r3620 = load i64, ptr %t3618
  %r3621 = load i64, ptr %t3619
  %r3622 = icmp ne i64 %r3620, %r3621
  %r3623 = zext i1 %r3622 to i64
  store i64 %r3623, ptr %t3624
  %r3625 = load i64, ptr %t3624
  %r3626 = icmp ne i64 %r3625, 0
  store i64 zeroinitializer, ptr %t3627
  br i1 %r3626, label %L3628, label %L3629
L3628:
  %r3631 = load i64, ptr %t3552
  store i64 %r3631, ptr %t3632
  %r3633 = load i64, ptr %t3632
  store i64 116, ptr %t3634
  %r3635 = load i64, ptr %t3634
  %r3636 = call i64 @rt_str_push_byte(i64 %r3633,i64 %r3635)
  store i64 %r3636, ptr %t3637
  %r3638 = load i64, ptr %t3552
  store i64 %r3638, ptr %t3639
  %r3640 = load i64, ptr %t3639
  store i64 114, ptr %t3641
  %r3642 = load i64, ptr %t3641
  %r3643 = call i64 @rt_str_push_byte(i64 %r3640,i64 %r3642)
  store i64 %r3643, ptr %t3644
  %r3645 = load i64, ptr %t3552
  store i64 %r3645, ptr %t3646
  %r3647 = load i64, ptr %t3646
  store i64 117, ptr %t3648
  %r3649 = load i64, ptr %t3648
  %r3650 = call i64 @rt_str_push_byte(i64 %r3647,i64 %r3649)
  store i64 %r3650, ptr %t3651
  %r3652 = load i64, ptr %t3552
  store i64 %r3652, ptr %t3653
  %r3654 = load i64, ptr %t3653
  store i64 101, ptr %t3655
  %r3656 = load i64, ptr %t3655
  %r3657 = call i64 @rt_str_push_byte(i64 %r3654,i64 %r3656)
  store i64 %r3657, ptr %t3658
  store i64 0, ptr %t3627
  br label %L3630
L3629:
  %r3659 = load i64, ptr %t3552
  store i64 %r3659, ptr %t3660
  %r3661 = load i64, ptr %t3660
  store i64 102, ptr %t3662
  %r3663 = load i64, ptr %t3662
  %r3664 = call i64 @rt_str_push_byte(i64 %r3661,i64 %r3663)
  store i64 %r3664, ptr %t3665
  %r3666 = load i64, ptr %t3552
  store i64 %r3666, ptr %t3667
  %r3668 = load i64, ptr %t3667
  store i64 97, ptr %t3669
  %r3670 = load i64, ptr %t3669
  %r3671 = call i64 @rt_str_push_byte(i64 %r3668,i64 %r3670)
  store i64 %r3671, ptr %t3672
  %r3673 = load i64, ptr %t3552
  store i64 %r3673, ptr %t3674
  %r3675 = load i64, ptr %t3674
  store i64 108, ptr %t3676
  %r3677 = load i64, ptr %t3676
  %r3678 = call i64 @rt_str_push_byte(i64 %r3675,i64 %r3677)
  store i64 %r3678, ptr %t3679
  %r3680 = load i64, ptr %t3552
  store i64 %r3680, ptr %t3681
  %r3682 = load i64, ptr %t3681
  store i64 115, ptr %t3683
  %r3684 = load i64, ptr %t3683
  %r3685 = call i64 @rt_str_push_byte(i64 %r3682,i64 %r3684)
  store i64 %r3685, ptr %t3686
  %r3687 = load i64, ptr %t3552
  store i64 %r3687, ptr %t3688
  %r3689 = load i64, ptr %t3688
  store i64 101, ptr %t3690
  %r3691 = load i64, ptr %t3690
  %r3692 = call i64 @rt_str_push_byte(i64 %r3689,i64 %r3691)
  store i64 %r3692, ptr %t3693
  store i64 0, ptr %t3627
  br label %L3630
L3630:
  store i64 0, ptr %t3694
  %r3695 = load i64, ptr %t3694
  ret i64 %r3695
L3696:
  store i64 0, ptr %t3613
  br label %L3616
L3616:
  %r3697 = load i64, ptr %t3553
  store i64 %r3697, ptr %t3698
  store i64 111, ptr %t3699
  %r3700 = load i64, ptr %t3698
  %r3701 = load i64, ptr %t3699
  %r3702 = icmp eq i64 %r3700, %r3701
  %r3703 = zext i1 %r3702 to i64
  store i64 %r3703, ptr %t3704
  %r3705 = load i64, ptr %t3704
  %r3706 = icmp ne i64 %r3705, 0
  store i64 zeroinitializer, ptr %t3707
  br i1 %r3706, label %L3708, label %L3710
L3708:
  %r3711 = load i64, ptr %t3552
  store i64 %r3711, ptr %t3712
  %r3713 = load i64, ptr %t3712
  %r3714 = load i64, ptr %t3554
  store i64 %r3714, ptr %t3715
  %r3716 = load i64, ptr %t3715
  %r3717 = call i64 @rt_push_digits_unsigned(i64 %r3713,i64 %r3716)
  store i64 %r3717, ptr %t3718
  store i64 0, ptr %t3719
  %r3720 = load i64, ptr %t3719
  ret i64 %r3720
L3721:
  store i64 0, ptr %t3707
  br label %L3710
L3710:
  %r3722 = load i64, ptr %t3553
  store i64 %r3722, ptr %t3723
  store i64 112, ptr %t3724
  %r3725 = load i64, ptr %t3723
  %r3726 = load i64, ptr %t3724
  %r3727 = icmp eq i64 %r3725, %r3726
  %r3728 = zext i1 %r3727 to i64
  store i64 %r3728, ptr %t3729
  %r3730 = load i64, ptr %t3729
  %r3731 = icmp ne i64 %r3730, 0
  store i64 zeroinitializer, ptr %t3732
  br i1 %r3731, label %L3733, label %L3735
L3733:
  %r3736 = load i64, ptr %t3552
  store i64 %r3736, ptr %t3737
  %r3738 = load i64, ptr %t3737
  %r3739 = load i64, ptr %t3554
  store i64 %r3739, ptr %t3740
  %r3741 = load i64, ptr %t3740
  store i64 1, ptr %t3742
  %r3743 = load i64, ptr %t3742
  %r3744 = call i64 @rt_push_float(i64 %r3738,i64 %r3741,i64 %r3743)
  store i64 %r3744, ptr %t3745
  store i64 0, ptr %t3746
  %r3747 = load i64, ptr %t3746
  ret i64 %r3747
L3748:
  store i64 0, ptr %t3732
  br label %L3735
L3735:
  %r3749 = load i64, ptr %t3553
  store i64 %r3749, ptr %t3750
  store i64 113, ptr %t3751
  %r3752 = load i64, ptr %t3750
  %r3753 = load i64, ptr %t3751
  %r3754 = icmp eq i64 %r3752, %r3753
  %r3755 = zext i1 %r3754 to i64
  store i64 %r3755, ptr %t3756
  %r3757 = load i64, ptr %t3756
  %r3758 = icmp ne i64 %r3757, 0
  store i64 zeroinitializer, ptr %t3759
  br i1 %r3758, label %L3760, label %L3762
L3760:
  %r3763 = load i64, ptr %t3552
  store i64 %r3763, ptr %t3764
  %r3765 = load i64, ptr %t3764
  %r3766 = load i64, ptr %t3554
  store i64 %r3766, ptr %t3767
  %r3768 = load i64, ptr %t3767
  store i64 0, ptr %t3769
  %r3770 = load i64, ptr %t3769
  %r3771 = call i64 @rt_push_float(i64 %r3765,i64 %r3768,i64 %r3770)
  store i64 %r3771, ptr %t3772
  store i64 0, ptr %t3773
  %r3774 = load i64, ptr %t3773
  ret i64 %r3774
L3775:
  store i64 0, ptr %t3759
  br label %L3762
L3762:
  %r3776 = load i64, ptr %t3554
  store i64 %r3776, ptr %t3777
  store i64 0, ptr %t3778
  %r3779 = load i64, ptr %t3777
  %r3780 = load i64, ptr %t3778
  %r3781 = icmp slt i64 %r3779, %r3780
  %r3782 = zext i1 %r3781 to i64
  store i64 %r3782, ptr %t3783
  %r3784 = load i64, ptr %t3783
  %r3785 = icmp ne i64 %r3784, 0
  store i64 zeroinitializer, ptr %t3786
  br i1 %r3785, label %L3787, label %L3789
L3787:
  %r3790 = load i64, ptr %t3552
  store i64 %r3790, ptr %t3791
  %r3792 = load i64, ptr %t3791
  store i64 45, ptr %t3793
  %r3794 = load i64, ptr %t3793
  %r3795 = call i64 @rt_str_push_byte(i64 %r3792,i64 %r3794)
  store i64 %r3795, ptr %t3796
  %r3797 = load i64, ptr %t3552
  store i64 %r3797, ptr %t3798
  %r3799 = load i64, ptr %t3798
  %r3800 = load i64, ptr %t3554
  store i64 %r3800, ptr %t3801
  %r3802 = load i64, ptr %t3801
  %r3803 = call i64 @rt_push_digits_neg(i64 %r3799,i64 %r3802)
  store i64 %r3803, ptr %t3804
  store i64 0, ptr %t3805
  %r3806 = load i64, ptr %t3805
  ret i64 %r3806
L3807:
  store i64 0, ptr %t3786
  br label %L3789
L3789:
  %r3808 = load i64, ptr %t3552
  store i64 %r3808, ptr %t3809
  %r3810 = load i64, ptr %t3809
  %r3811 = load i64, ptr %t3554
  store i64 %r3811, ptr %t3812
  %r3813 = load i64, ptr %t3812
  %r3814 = call i64 @rt_push_digits(i64 %r3810,i64 %r3813)
  store i64 %r3814, ptr %t3815
  store i64 0, ptr %t3816
  %r3817 = load i64, ptr %t3816
  ret i64 %r3817
}
define i64 @rt_str_equal(i64 %a99,i64 %a100) {
entry:
  %t3818 = alloca i64
  %t3819 = alloca i64
  %t3821 = alloca i64
  %t3824 = alloca i64
  %t3826 = alloca i64
  %t3828 = alloca i64
  %t3831 = alloca i64
  %t3833 = alloca i64
  %t3835 = alloca i64
  %t3838 = alloca i64
  %t3840 = alloca i64
  %t3842 = alloca i64
  %t3844 = alloca i64
  %t3847 = alloca i64
  %t3852 = alloca i64
  %t3859 = alloca i64
  %t3855 = alloca i64
  %t3863 = alloca i64
  %t3864 = alloca i64
  %t3869 = alloca i64
  %t3876 = alloca i64
  %t3872 = alloca i64
  %t3880 = alloca i64
  %t3881 = alloca i64
  %t3885 = alloca i64
  %t3888 = alloca i64
  %t3891 = alloca i64
  %t3892 = alloca i64
  %t3896 = alloca i64
  %t3899 = alloca i64
  %t3902 = alloca i64
  %t3909 = alloca i64
  %t3911 = alloca i64
  %t3913 = alloca i64
  %t3914 = alloca i64
  %t3919 = alloca i64
  %t3926 = alloca i64
  %t3922 = alloca i64
  %t3929 = alloca i64
  store i64 %a99, ptr %t3818
  store i64 %a100, ptr %t3819
  %r3820 = load i64, ptr %t3818
  store i64 %r3820, ptr %t3821
  %r3822 = load i64, ptr %t3821
  %r3823 = call i64 @rt_sv_obj(i64 %r3822)
  store i64 %r3823, ptr %t3824
  %r3825 = load i64, ptr %t3824
  store i64 %r3825, ptr %t3826
  %r3827 = load i64, ptr %t3819
  store i64 %r3827, ptr %t3828
  %r3829 = load i64, ptr %t3828
  %r3830 = call i64 @rt_sv_obj(i64 %r3829)
  store i64 %r3830, ptr %t3831
  %r3832 = load i64, ptr %t3831
  store i64 %r3832, ptr %t3833
  %r3834 = load i64, ptr %t3826
  store i64 %r3834, ptr %t3835
  %r3836 = load i64, ptr %t3835
  %r3837 = call i64 @rt_peek(i64 %r3836)
  store i64 %r3837, ptr %t3838
  %r3839 = load i64, ptr %t3838
  store i64 %r3839, ptr %t3840
  %r3841 = load i64, ptr %t3840
  store i64 %r3841, ptr %t3842
  %r3843 = load i64, ptr %t3833
  store i64 %r3843, ptr %t3844
  %r3845 = load i64, ptr %t3844
  %r3846 = call i64 @rt_peek(i64 %r3845)
  store i64 %r3846, ptr %t3847
  %r3848 = load i64, ptr %t3842
  %r3849 = load i64, ptr %t3847
  %r3850 = icmp ne i64 %r3848, %r3849
  %r3851 = zext i1 %r3850 to i64
  store i64 %r3851, ptr %t3852
  %r3853 = load i64, ptr %t3852
  %r3854 = icmp ne i64 %r3853, 0
  store i64 zeroinitializer, ptr %t3855
  br i1 %r3854, label %L3856, label %L3858
L3856:
  store i64 0, ptr %t3859
  %r3860 = load i64, ptr %t3859
  ret i64 %r3860
L3861:
  store i64 0, ptr %t3855
  br label %L3858
L3858:
  %r3862 = load i64, ptr %t3840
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
  %r3879 = load i64, ptr %t3826
  store i64 %r3879, ptr %t3880
  store i64 16, ptr %t3881
  %r3882 = load i64, ptr %t3880
  %r3883 = load i64, ptr %t3881
  %r3884 = call i64 @rt_wadd(i64 %r3882, i64 %r3883, i64 7)
  store i64 %r3884, ptr %t3885
  %r3886 = load i64, ptr %t3885
  %r3887 = call i64 @rt_peek(i64 %r3886)
  store i64 %r3887, ptr %t3888
  %r3889 = load i64, ptr %t3888
  %r3890 = load i64, ptr %t3833
  store i64 %r3890, ptr %t3891
  store i64 16, ptr %t3892
  %r3893 = load i64, ptr %t3891
  %r3894 = load i64, ptr %t3892
  %r3895 = call i64 @rt_wadd(i64 %r3893, i64 %r3894, i64 7)
  store i64 %r3895, ptr %t3896
  %r3897 = load i64, ptr %t3896
  %r3898 = call i64 @rt_peek(i64 %r3897)
  store i64 %r3898, ptr %t3899
  %r3900 = load i64, ptr %t3899
  %r3901 = load i64, ptr %t3840
  store i64 %r3901, ptr %t3902
  %r3903 = load i64, ptr %t3902
  %r3904 = load i64, ptr %t3888
  %r3905 = load i64, ptr %t3899
  %r3906 = load i64, ptr %t3902
  %r3907 = call i32 @memcmp(i64 %r3904, i64 %r3905, i64 %r3906)
  %r3908 = sext i32 %r3907 to i64
  store i64 %r3908, ptr %t3909
  %r3910 = load i64, ptr %t3909
  store i64 %r3910, ptr %t3911
  %r3912 = load i64, ptr %t3911
  store i64 %r3912, ptr %t3913
  store i64 0, ptr %t3914
  %r3915 = load i64, ptr %t3913
  %r3916 = load i64, ptr %t3914
  %r3917 = icmp eq i64 %r3915, %r3916
  %r3918 = zext i1 %r3917 to i64
  store i64 %r3918, ptr %t3919
  %r3920 = load i64, ptr %t3919
  %r3921 = icmp ne i64 %r3920, 0
  store i64 zeroinitializer, ptr %t3922
  br i1 %r3921, label %L3923, label %L3925
L3923:
  store i64 1, ptr %t3926
  %r3927 = load i64, ptr %t3926
  ret i64 %r3927
L3928:
  store i64 0, ptr %t3922
  br label %L3925
L3925:
  store i64 0, ptr %t3929
  %r3930 = load i64, ptr %t3929
  ret i64 %r3930
}
define i64 @rt_str_say(i64 %a101) {
entry:
  %t3931 = alloca i64
  %t3933 = alloca i64
  %t3936 = alloca i64
  %t3938 = alloca i64
  %t3940 = alloca i64
  %t3943 = alloca i64
  %t3945 = alloca i64
  %t3947 = alloca i64
  %t3948 = alloca i64
  %t3952 = alloca i64
  %t3955 = alloca i64
  %t3957 = alloca i64
  %t3958 = alloca i64
  %t3960 = alloca i64
  %t3965 = alloca i64
  %t3967 = alloca i64
  %t3972 = alloca i64
  %t3976 = alloca i64
  %t3978 = alloca i64
  %t3982 = alloca i64
  %t3985 = alloca i64
  %t3988 = alloca i64
  %t3989 = alloca i64
  %t3993 = alloca i64
  %t3995 = alloca i64
  %t3998 = alloca i64
  %t3999 = alloca i64
  store i64 %a101, ptr %t3931
  %r3932 = load i64, ptr %t3931
  store i64 %r3932, ptr %t3933
  %r3934 = load i64, ptr %t3933
  %r3935 = call i64 @rt_sv_obj(i64 %r3934)
  store i64 %r3935, ptr %t3936
  %r3937 = load i64, ptr %t3936
  store i64 %r3937, ptr %t3938
  %r3939 = load i64, ptr %t3938
  store i64 %r3939, ptr %t3940
  %r3941 = load i64, ptr %t3940
  %r3942 = call i64 @rt_peek(i64 %r3941)
  store i64 %r3942, ptr %t3943
  %r3944 = load i64, ptr %t3943
  store i64 %r3944, ptr %t3945
  %r3946 = load i64, ptr %t3938
  store i64 %r3946, ptr %t3947
  store i64 16, ptr %t3948
  %r3949 = load i64, ptr %t3947
  %r3950 = load i64, ptr %t3948
  %r3951 = call i64 @rt_wadd(i64 %r3949, i64 %r3950, i64 7)
  store i64 %r3951, ptr %t3952
  %r3953 = load i64, ptr %t3952
  %r3954 = call i64 @rt_peek(i64 %r3953)
  store i64 %r3954, ptr %t3955
  %r3956 = load i64, ptr %t3955
  store i64 %r3956, ptr %t3957
  store i64 0, ptr %t3958
  %r3959 = load i64, ptr %t3958
  store i64 %r3959, ptr %t3960
  br label %L3961
L3961:
  %r3964 = load i64, ptr %t3960
  store i64 %r3964, ptr %t3965
  %r3966 = load i64, ptr %t3945
  store i64 %r3966, ptr %t3967
  %r3968 = load i64, ptr %t3965
  %r3969 = load i64, ptr %t3967
  %r3970 = icmp slt i64 %r3968, %r3969
  %r3971 = zext i1 %r3970 to i64
  store i64 %r3971, ptr %t3972
  %r3973 = load i64, ptr %t3972
  %r3974 = icmp ne i64 %r3973, 0
  br i1 %r3974, label %L3962, label %L3963
L3962:
  %r3975 = load i64, ptr %t3957
  store i64 %r3975, ptr %t3976
  %r3977 = load i64, ptr %t3960
  store i64 %r3977, ptr %t3978
  %r3979 = load i64, ptr %t3976
  %r3980 = load i64, ptr %t3978
  %r3981 = call i64 @rt_wadd(i64 %r3979, i64 %r3980, i64 7)
  store i64 %r3981, ptr %t3982
  %r3983 = load i64, ptr %t3982
  %r3984 = call i64 @rt_peek8(i64 %r3983)
  store i64 %r3984, ptr %t3985
  %r3986 = load i64, ptr %t3985
  %r3987 = call i64 @rt_out(i64 %r3986)
  store i64 %r3987, ptr %t3988
  store i64 1, ptr %t3989
  %r3990 = load i64, ptr %t3960
  %r3991 = load i64, ptr %t3989
  %r3992 = call i64 @rt_wadd(i64 %r3990, i64 %r3991, i64 7)
  store i64 %r3992, ptr %t3993
  %r3994 = load i64, ptr %t3993
  store i64 %r3994, ptr %t3960
  br label %L3961
L3963:
  store i64 10, ptr %t3995
  %r3996 = load i64, ptr %t3995
  %r3997 = call i64 @rt_out(i64 %r3996)
  store i64 %r3997, ptr %t3998
  store i64 0, ptr %t3999
  %r4000 = load i64, ptr %t3999
  ret i64 %r4000
}
define i64 @rt_display(i64 %a102,i64 %a103) {
entry:
  %t4001 = alloca i64
  %t4002 = alloca i64
  %t4004 = alloca i64
  %t4006 = alloca i64
  %t4008 = alloca i64
  %t4011 = alloca i64
  %t4014 = alloca i64
  %t4017 = alloca i64
  %t4019 = alloca i64
  %t4022 = alloca i64
  %t4024 = alloca i64
  %t4027 = alloca i64
  %t4028 = alloca i64
  store i64 %a102, ptr %t4001
  store i64 %a103, ptr %t4002
  %r4003 = call i64 @rt_str_new()
  store i64 %r4003, ptr %t4004
  %r4005 = load i64, ptr %t4004
  store i64 %r4005, ptr %t4006
  %r4007 = load i64, ptr %t4006
  store i64 %r4007, ptr %t4008
  %r4009 = load i64, ptr %t4008
  %r4010 = load i64, ptr %t4002
  store i64 %r4010, ptr %t4011
  %r4012 = load i64, ptr %t4011
  %r4013 = load i64, ptr %t4001
  store i64 %r4013, ptr %t4014
  %r4015 = load i64, ptr %t4014
  %r4016 = call i64 @rt_str_push_value(i64 %r4009,i64 %r4012,i64 %r4015)
  store i64 %r4016, ptr %t4017
  %r4018 = load i64, ptr %t4006
  store i64 %r4018, ptr %t4019
  %r4020 = load i64, ptr %t4019
  %r4021 = call i64 @rt_str_say(i64 %r4020)
  store i64 %r4021, ptr %t4022
  %r4023 = load i64, ptr %t4006
  store i64 %r4023, ptr %t4024
  %r4025 = load i64, ptr %t4024
  %r4026 = call i64 @rt_str_free(i64 %r4025)
  store i64 %r4026, ptr %t4027
  store i64 0, ptr %t4028
  %r4029 = load i64, ptr %t4028
  ret i64 %r4029
}
define i64 @rt_v_slot(i64 %a104) {
entry:
  %t4030 = alloca i64
  %t4031 = alloca i64
  %t4034 = alloca i64
  %t4036 = alloca i64
  %t4037 = alloca i64
  %t4041 = alloca i64
  %t4045 = alloca i64
  store i64 %a104, ptr %t4030
  store i64 5, ptr %t4031
  %r4032 = load i64, ptr %t4031
  %r4033 = call i64 @rt_st(i64 %r4032)
  store i64 %r4033, ptr %t4034
  %r4035 = load i64, ptr %t4030
  store i64 %r4035, ptr %t4036
  store i64 32, ptr %t4037
  %r4038 = load i64, ptr %t4036
  %r4039 = load i64, ptr %t4037
  %r4040 = call i64 @rt_wmul(i64 %r4038, i64 %r4039, i64 7)
  store i64 %r4040, ptr %t4041
  %r4042 = load i64, ptr %t4034
  %r4043 = load i64, ptr %t4041
  %r4044 = call i64 @rt_wadd(i64 %r4042, i64 %r4043, i64 7)
  store i64 %r4044, ptr %t4045
  %r4046 = load i64, ptr %t4045
  ret i64 %r4046
}
define i64 @rt_vec_new() {
entry:
  %t4047 = alloca i64
  %t4049 = alloca i64
  %t4052 = alloca i64
  %t4053 = alloca i64
  %t4057 = alloca i64
  %t4060 = alloca i64
  %t4061 = alloca i64
  %t4064 = alloca i64
  %t4065 = alloca i64
  %t4069 = alloca i64
  %t4071 = alloca i64
  %t4073 = alloca i64
  %t4074 = alloca i64
  %t4079 = alloca i64
  %t4087 = alloca i64
  %t4090 = alloca i64
  %t4092 = alloca i64
  %t4093 = alloca i64
  %t4096 = alloca i64
  %t4099 = alloca i64
  %t4100 = alloca i64
  %t4104 = alloca i64
  %t4107 = alloca i64
  %t4109 = alloca i64
  %t4111 = alloca i64
  %t4114 = alloca i64
  %t4116 = alloca i64
  %t4117 = alloca i64
  %t4121 = alloca i64
  %t4123 = alloca i64
  %t4126 = alloca i64
  %t4128 = alloca i64
  %t4129 = alloca i64
  %t4133 = alloca i64
  %t4135 = alloca i64
  %t4138 = alloca i64
  %t4140 = alloca i64
  %t4141 = alloca i64
  %t4145 = alloca i64
  %t4147 = alloca i64
  %t4150 = alloca i64
  %t4152 = alloca i64
  %t4082 = alloca i64
  %t4155 = alloca i64
  %t4158 = alloca i64
  %t4159 = alloca i64
  %t4162 = alloca i64
  %t4167 = alloca i64
  %t4174 = alloca i64
  %t4177 = alloca i64
  %t4178 = alloca i64
  %t4182 = alloca i64
  %t4184 = alloca i64
  %t4185 = alloca i64
  %t4188 = alloca i64
  %t4189 = alloca i64
  %t4194 = alloca i64
  %t4201 = alloca i64
  %t4197 = alloca i64
  %t4204 = alloca i64
  %t4206 = alloca i64
  %t4207 = alloca i64
  %t4211 = alloca i64
  %t4216 = alloca i64
  %t4224 = alloca i64
  %t4219 = alloca i64
  %t4225 = alloca i64
  %t4227 = alloca i64
  %t4230 = alloca i64
  %t4233 = alloca i64
  %t4234 = alloca i64
  %t4238 = alloca i64
  %t4241 = alloca i64
  %t4244 = alloca i64
  %t4245 = alloca i64
  %t4248 = alloca i64
  %t4251 = alloca i64
  %t4170 = alloca i64
  %t4252 = alloca i64
  %t4255 = alloca i64
  %t4257 = alloca i64
  %t4259 = alloca i64
  %t4262 = alloca i64
  %t4264 = alloca i64
  %t4266 = alloca i64
  %t4268 = alloca i64
  %t4271 = alloca i64
  %t4273 = alloca i64
  %t4274 = alloca i64
  %t4278 = alloca i64
  %t4280 = alloca i64
  %t4283 = alloca i64
  %t4285 = alloca i64
  %t4286 = alloca i64
  %t4290 = alloca i64
  %t4292 = alloca i64
  %t4295 = alloca i64
  %t4297 = alloca i64
  %t4298 = alloca i64
  %t4302 = alloca i64
  %t4304 = alloca i64
  %t4307 = alloca i64
  %t4308 = alloca i64
  %t4311 = alloca i64
  %t4312 = alloca i64
  %t4316 = alloca i64
  %t4319 = alloca i64
  %t4321 = alloca i64
  store i64 9, ptr %t4047
  %r4048 = load i64, ptr %t4047
  store i64 9, ptr %t4049
  %r4050 = load i64, ptr %t4049
  %r4051 = call i64 @rt_st(i64 %r4050)
  store i64 %r4051, ptr %t4052
  store i64 1, ptr %t4053
  %r4054 = load i64, ptr %t4052
  %r4055 = load i64, ptr %t4053
  %r4056 = call i64 @rt_wadd(i64 %r4054, i64 %r4055, i64 7)
  store i64 %r4056, ptr %t4057
  %r4058 = load i64, ptr %t4057
  %r4059 = call i64 @rt_set_st(i64 %r4048,i64 %r4058)
  store i64 %r4059, ptr %t4060
  store i64 8, ptr %t4061
  %r4062 = load i64, ptr %t4061
  %r4063 = call i64 @rt_st(i64 %r4062)
  store i64 %r4063, ptr %t4064
  store i64 1, ptr %t4065
  %r4066 = load i64, ptr %t4064
  %r4067 = load i64, ptr %t4065
  %r4068 = call i64 @rt_wsub(i64 %r4066, i64 %r4067, i64 7)
  store i64 %r4068, ptr %t4069
  %r4070 = load i64, ptr %t4069
  store i64 %r4070, ptr %t4071
  %r4072 = load i64, ptr %t4071
  store i64 %r4072, ptr %t4073
  store i64 0, ptr %t4074
  %r4075 = load i64, ptr %t4073
  %r4076 = load i64, ptr %t4074
  %r4077 = icmp sge i64 %r4075, %r4076
  %r4078 = zext i1 %r4077 to i64
  store i64 %r4078, ptr %t4079
  %r4080 = load i64, ptr %t4079
  %r4081 = icmp ne i64 %r4080, 0
  store i64 zeroinitializer, ptr %t4082
  br i1 %r4081, label %L4083, label %L4085
L4083:
  %r4086 = load i64, ptr %t4071
  store i64 %r4086, ptr %t4087
  %r4088 = load i64, ptr %t4087
  %r4089 = call i64 @rt_v_slot(i64 %r4088)
  store i64 %r4089, ptr %t4090
  %r4091 = load i64, ptr %t4090
  store i64 %r4091, ptr %t4092
  store i64 8, ptr %t4093
  %r4094 = load i64, ptr %t4093
  %r4095 = load i64, ptr %t4092
  store i64 %r4095, ptr %t4096
  %r4097 = load i64, ptr %t4096
  %r4098 = call i64 @rt_peek(i64 %r4097)
  store i64 %r4098, ptr %t4099
  store i64 1, ptr %t4100
  %r4101 = load i64, ptr %t4099
  %r4102 = load i64, ptr %t4100
  %r4103 = call i64 @rt_wadd(i64 %r4101, i64 %r4102, i64 7)
  store i64 %r4103, ptr %t4104
  %r4105 = load i64, ptr %t4104
  %r4106 = call i64 @rt_set_st(i64 %r4094,i64 %r4105)
  store i64 %r4106, ptr %t4107
  %r4108 = load i64, ptr %t4092
  store i64 %r4108, ptr %t4109
  %r4110 = load i64, ptr %t4109
  store i64 0, ptr %t4111
  %r4112 = load i64, ptr %t4111
  %r4113 = call i64 @rt_poke(i64 %r4110,i64 %r4112)
  store i64 %r4113, ptr %t4114
  %r4115 = load i64, ptr %t4092
  store i64 %r4115, ptr %t4116
  store i64 8, ptr %t4117
  %r4118 = load i64, ptr %t4116
  %r4119 = load i64, ptr %t4117
  %r4120 = call i64 @rt_wadd(i64 %r4118, i64 %r4119, i64 7)
  store i64 %r4120, ptr %t4121
  %r4122 = load i64, ptr %t4121
  store i64 0, ptr %t4123
  %r4124 = load i64, ptr %t4123
  %r4125 = call i64 @rt_poke(i64 %r4122,i64 %r4124)
  store i64 %r4125, ptr %t4126
  %r4127 = load i64, ptr %t4092
  store i64 %r4127, ptr %t4128
  store i64 16, ptr %t4129
  %r4130 = load i64, ptr %t4128
  %r4131 = load i64, ptr %t4129
  %r4132 = call i64 @rt_wadd(i64 %r4130, i64 %r4131, i64 7)
  store i64 %r4132, ptr %t4133
  %r4134 = load i64, ptr %t4133
  store i64 0, ptr %t4135
  %r4136 = load i64, ptr %t4135
  %r4137 = call i64 @rt_poke(i64 %r4134,i64 %r4136)
  store i64 %r4137, ptr %t4138
  %r4139 = load i64, ptr %t4092
  store i64 %r4139, ptr %t4140
  store i64 24, ptr %t4141
  %r4142 = load i64, ptr %t4140
  %r4143 = load i64, ptr %t4141
  %r4144 = call i64 @rt_wadd(i64 %r4142, i64 %r4143, i64 7)
  store i64 %r4144, ptr %t4145
  %r4146 = load i64, ptr %t4145
  store i64 0, ptr %t4147
  %r4148 = load i64, ptr %t4147
  %r4149 = call i64 @rt_poke(i64 %r4146,i64 %r4148)
  store i64 %r4149, ptr %t4150
  %r4151 = load i64, ptr %t4071
  store i64 %r4151, ptr %t4152
  %r4153 = load i64, ptr %t4152
  ret i64 %r4153
L4154:
  store i64 0, ptr %t4082
  br label %L4085
L4085:
  store i64 6, ptr %t4155
  %r4156 = load i64, ptr %t4155
  %r4157 = call i64 @rt_st(i64 %r4156)
  store i64 %r4157, ptr %t4158
  store i64 7, ptr %t4159
  %r4160 = load i64, ptr %t4159
  %r4161 = call i64 @rt_st(i64 %r4160)
  store i64 %r4161, ptr %t4162
  %r4163 = load i64, ptr %t4158
  %r4164 = load i64, ptr %t4162
  %r4165 = icmp eq i64 %r4163, %r4164
  %r4166 = zext i1 %r4165 to i64
  store i64 %r4166, ptr %t4167
  %r4168 = load i64, ptr %t4167
  %r4169 = icmp ne i64 %r4168, 0
  store i64 zeroinitializer, ptr %t4170
  br i1 %r4169, label %L4171, label %L4173
L4171:
  store i64 7, ptr %t4174
  %r4175 = load i64, ptr %t4174
  %r4176 = call i64 @rt_st(i64 %r4175)
  store i64 %r4176, ptr %t4177
  store i64 2, ptr %t4178
  %r4179 = load i64, ptr %t4177
  %r4180 = load i64, ptr %t4178
  %r4181 = call i64 @rt_wmul(i64 %r4179, i64 %r4180, i64 7)
  store i64 %r4181, ptr %t4182
  %r4183 = load i64, ptr %t4182
  store i64 %r4183, ptr %t4184
  store i64 7, ptr %t4185
  %r4186 = load i64, ptr %t4185
  %r4187 = call i64 @rt_st(i64 %r4186)
  store i64 %r4187, ptr %t4188
  store i64 16, ptr %t4189
  %r4190 = load i64, ptr %t4188
  %r4191 = load i64, ptr %t4189
  %r4192 = icmp slt i64 %r4190, %r4191
  %r4193 = zext i1 %r4192 to i64
  store i64 %r4193, ptr %t4194
  %r4195 = load i64, ptr %t4194
  %r4196 = icmp ne i64 %r4195, 0
  store i64 zeroinitializer, ptr %t4197
  br i1 %r4196, label %L4198, label %L4200
L4198:
  store i64 16, ptr %t4201
  %r4202 = load i64, ptr %t4201
  store i64 %r4202, ptr %t4184
  store i64 0, ptr %t4197
  br label %L4200
L4200:
  %r4203 = load i64, ptr %t4184
  store i64 %r4203, ptr %t4204
  %r4205 = call i64 @rt_max_word()
  store i64 %r4205, ptr %t4206
  store i64 32, ptr %t4207
  %r4208 = load i64, ptr %t4206
  %r4209 = load i64, ptr %t4207
  %r4210 = call i64 @rt_wquotient(i64 %r4208, i64 %r4209, i64 7)
  store i64 %r4210, ptr %t4211
  %r4212 = load i64, ptr %t4204
  %r4213 = load i64, ptr %t4211
  %r4214 = icmp sgt i64 %r4212, %r4213
  %r4215 = zext i1 %r4214 to i64
  store i64 %r4215, ptr %t4216
  %r4217 = load i64, ptr %t4216
  %r4218 = icmp ne i64 %r4217, 0
  store i64 zeroinitializer, ptr %t4219
  br i1 %r4218, label %L4220, label %L4222
L4220:
  %r4223 = call i64 @rt_sv_fail()
  store i64 %r4223, ptr %t4224
  store i64 0, ptr %t4219
  br label %L4222
L4222:
  store i64 5, ptr %t4225
  %r4226 = load i64, ptr %t4225
  store i64 5, ptr %t4227
  %r4228 = load i64, ptr %t4227
  %r4229 = call i64 @rt_st(i64 %r4228)
  store i64 %r4229, ptr %t4230
  %r4231 = load i64, ptr %t4230
  %r4232 = load i64, ptr %t4184
  store i64 %r4232, ptr %t4233
  store i64 32, ptr %t4234
  %r4235 = load i64, ptr %t4233
  %r4236 = load i64, ptr %t4234
  %r4237 = call i64 @rt_wmul(i64 %r4235, i64 %r4236, i64 7)
  store i64 %r4237, ptr %t4238
  %r4239 = load i64, ptr %t4238
  %r4240 = call i64 @rt_resize(i64 %r4231,i64 %r4239)
  store i64 %r4240, ptr %t4241
  %r4242 = load i64, ptr %t4241
  %r4243 = call i64 @rt_set_st(i64 %r4226,i64 %r4242)
  store i64 %r4243, ptr %t4244
  store i64 7, ptr %t4245
  %r4246 = load i64, ptr %t4245
  %r4247 = load i64, ptr %t4184
  store i64 %r4247, ptr %t4248
  %r4249 = load i64, ptr %t4248
  %r4250 = call i64 @rt_set_st(i64 %r4246,i64 %r4249)
  store i64 %r4250, ptr %t4251
  store i64 0, ptr %t4170
  br label %L4173
L4173:
  store i64 6, ptr %t4252
  %r4253 = load i64, ptr %t4252
  %r4254 = call i64 @rt_st(i64 %r4253)
  store i64 %r4254, ptr %t4255
  %r4256 = load i64, ptr %t4255
  store i64 %r4256, ptr %t4257
  %r4258 = load i64, ptr %t4257
  store i64 %r4258, ptr %t4259
  %r4260 = load i64, ptr %t4259
  %r4261 = call i64 @rt_v_slot(i64 %r4260)
  store i64 %r4261, ptr %t4262
  %r4263 = load i64, ptr %t4262
  store i64 %r4263, ptr %t4264
  %r4265 = load i64, ptr %t4264
  store i64 %r4265, ptr %t4266
  %r4267 = load i64, ptr %t4266
  store i64 0, ptr %t4268
  %r4269 = load i64, ptr %t4268
  %r4270 = call i64 @rt_poke(i64 %r4267,i64 %r4269)
  store i64 %r4270, ptr %t4271
  %r4272 = load i64, ptr %t4264
  store i64 %r4272, ptr %t4273
  store i64 8, ptr %t4274
  %r4275 = load i64, ptr %t4273
  %r4276 = load i64, ptr %t4274
  %r4277 = call i64 @rt_wadd(i64 %r4275, i64 %r4276, i64 7)
  store i64 %r4277, ptr %t4278
  %r4279 = load i64, ptr %t4278
  store i64 0, ptr %t4280
  %r4281 = load i64, ptr %t4280
  %r4282 = call i64 @rt_poke(i64 %r4279,i64 %r4281)
  store i64 %r4282, ptr %t4283
  %r4284 = load i64, ptr %t4264
  store i64 %r4284, ptr %t4285
  store i64 16, ptr %t4286
  %r4287 = load i64, ptr %t4285
  %r4288 = load i64, ptr %t4286
  %r4289 = call i64 @rt_wadd(i64 %r4287, i64 %r4288, i64 7)
  store i64 %r4289, ptr %t4290
  %r4291 = load i64, ptr %t4290
  store i64 0, ptr %t4292
  %r4293 = load i64, ptr %t4292
  %r4294 = call i64 @rt_poke(i64 %r4291,i64 %r4293)
  store i64 %r4294, ptr %t4295
  %r4296 = load i64, ptr %t4264
  store i64 %r4296, ptr %t4297
  store i64 24, ptr %t4298
  %r4299 = load i64, ptr %t4297
  %r4300 = load i64, ptr %t4298
  %r4301 = call i64 @rt_wadd(i64 %r4299, i64 %r4300, i64 7)
  store i64 %r4301, ptr %t4302
  %r4303 = load i64, ptr %t4302
  store i64 0, ptr %t4304
  %r4305 = load i64, ptr %t4304
  %r4306 = call i64 @rt_poke(i64 %r4303,i64 %r4305)
  store i64 %r4306, ptr %t4307
  store i64 6, ptr %t4308
  %r4309 = load i64, ptr %t4308
  %r4310 = load i64, ptr %t4257
  store i64 %r4310, ptr %t4311
  store i64 1, ptr %t4312
  %r4313 = load i64, ptr %t4311
  %r4314 = load i64, ptr %t4312
  %r4315 = call i64 @rt_wadd(i64 %r4313, i64 %r4314, i64 7)
  store i64 %r4315, ptr %t4316
  %r4317 = load i64, ptr %t4316
  %r4318 = call i64 @rt_set_st(i64 %r4309,i64 %r4317)
  store i64 %r4318, ptr %t4319
  %r4320 = load i64, ptr %t4257
  store i64 %r4320, ptr %t4321
  %r4322 = load i64, ptr %t4321
  ret i64 %r4322
}
define i64 @rt_vec_obj(i64 %a105) {
entry:
  %t4323 = alloca i64
  %t4325 = alloca i64
  %t4326 = alloca i64
  %t4331 = alloca i64
  %t4333 = alloca i64
  %t4339 = alloca i64
  %t4340 = alloca i64
  %t4343 = alloca i64
  %t4348 = alloca i64
  %t4357 = alloca i64
  %t4359 = alloca i64
  %t4361 = alloca i64
  %t4352 = alloca i64
  %t4363 = alloca i64
  %t4366 = alloca i64
  %t4368 = alloca i64
  %t4370 = alloca i64
  %t4371 = alloca i64
  %t4375 = alloca i64
  %t4378 = alloca i64
  %t4379 = alloca i64
  %t4384 = alloca i64
  %t4392 = alloca i64
  %t4394 = alloca i64
  %t4396 = alloca i64
  %t4387 = alloca i64
  %t4398 = alloca i64
  store i64 %a105, ptr %t4323
  %r4324 = load i64, ptr %t4323
  store i64 %r4324, ptr %t4325
  store i64 0, ptr %t4326
  %r4327 = load i64, ptr %t4325
  %r4328 = load i64, ptr %t4326
  %r4329 = icmp slt i64 %r4327, %r4328
  %r4330 = zext i1 %r4329 to i64
  store i64 %r4330, ptr %t4331
  %r4332 = load i64, ptr %t4331
  store i64 %r4332, ptr %t4333
  %r4334 = load i64, ptr %t4333
  %r4335 = icmp ne i64 %r4334, 0
  br i1 %r4335, label %L4337, label %L4336
L4336:
  %r4338 = load i64, ptr %t4323
  store i64 %r4338, ptr %t4339
  store i64 6, ptr %t4340
  %r4341 = load i64, ptr %t4340
  %r4342 = call i64 @rt_st(i64 %r4341)
  store i64 %r4342, ptr %t4343
  %r4344 = load i64, ptr %t4339
  %r4345 = load i64, ptr %t4343
  %r4346 = icmp sge i64 %r4344, %r4345
  %r4347 = zext i1 %r4346 to i64
  store i64 %r4347, ptr %t4348
  %r4349 = load i64, ptr %t4348
  store i64 %r4349, ptr %t4333
  br label %L4337
L4337:
  %r4350 = load i64, ptr %t4333
  %r4351 = icmp ne i64 %r4350, 0
  store i64 zeroinitializer, ptr %t4352
  br i1 %r4351, label %L4353, label %L4355
L4353:
  %r4356 = call i64 @rt_m_prefix()
  store i64 %r4356, ptr %t4357
  %r4358 = call i64 @rt_m_vec_range()
  store i64 %r4358, ptr %t4359
  %r4360 = call i64 @rt_die()
  store i64 %r4360, ptr %t4361
  store i64 0, ptr %t4352
  br label %L4355
L4355:
  %r4362 = load i64, ptr %t4323
  store i64 %r4362, ptr %t4363
  %r4364 = load i64, ptr %t4363
  %r4365 = call i64 @rt_v_slot(i64 %r4364)
  store i64 %r4365, ptr %t4366
  %r4367 = load i64, ptr %t4366
  store i64 %r4367, ptr %t4368
  %r4369 = load i64, ptr %t4368
  store i64 %r4369, ptr %t4370
  store i64 8, ptr %t4371
  %r4372 = load i64, ptr %t4370
  %r4373 = load i64, ptr %t4371
  %r4374 = call i64 @rt_wadd(i64 %r4372, i64 %r4373, i64 7)
  store i64 %r4374, ptr %t4375
  %r4376 = load i64, ptr %t4375
  %r4377 = call i64 @rt_peek(i64 %r4376)
  store i64 %r4377, ptr %t4378
  store i64 -1, ptr %t4379
  %r4380 = load i64, ptr %t4378
  %r4381 = load i64, ptr %t4379
  %r4382 = icmp eq i64 %r4380, %r4381
  %r4383 = zext i1 %r4382 to i64
  store i64 %r4383, ptr %t4384
  %r4385 = load i64, ptr %t4384
  %r4386 = icmp ne i64 %r4385, 0
  store i64 zeroinitializer, ptr %t4387
  br i1 %r4386, label %L4388, label %L4390
L4388:
  %r4391 = call i64 @rt_m_prefix()
  store i64 %r4391, ptr %t4392
  %r4393 = call i64 @rt_m_vec_freed()
  store i64 %r4393, ptr %t4394
  %r4395 = call i64 @rt_die()
  store i64 %r4395, ptr %t4396
  store i64 0, ptr %t4387
  br label %L4390
L4390:
  %r4397 = load i64, ptr %t4368
  store i64 %r4397, ptr %t4398
  %r4399 = load i64, ptr %t4398
  ret i64 %r4399
}
define i64 @rt_vec_drop_elem(i64 %a106,i64 %a107) {
entry:
  %t4400 = alloca i64
  %t4401 = alloca i64
  %t4403 = alloca i64
  %t4404 = alloca i64
  %t4409 = alloca i64
  %t4417 = alloca i64
  %t4420 = alloca i64
  %t4422 = alloca i64
  %t4423 = alloca i64
  %t4428 = alloca i64
  %t4436 = alloca i64
  %t4439 = alloca i64
  %t4441 = alloca i64
  %t4442 = alloca i64
  %t4447 = alloca i64
  %t4454 = alloca i64
  %t4457 = alloca i64
  %t4458 = alloca i64
  %t4463 = alloca i64
  %t4471 = alloca i64
  %t4473 = alloca i64
  %t4475 = alloca i64
  %t4466 = alloca i64
  %t4476 = alloca i64
  %t4479 = alloca i64
  %t4482 = alloca i64
  %t4485 = alloca i64
  %t4450 = alloca i64
  %t4431 = alloca i64
  %t4412 = alloca i64
  store i64 %a106, ptr %t4400
  store i64 %a107, ptr %t4401
  %r4402 = load i64, ptr %t4400
  store i64 %r4402, ptr %t4403
  store i64 3, ptr %t4404
  %r4405 = load i64, ptr %t4403
  %r4406 = load i64, ptr %t4404
  %r4407 = icmp eq i64 %r4405, %r4406
  %r4408 = zext i1 %r4407 to i64
  store i64 %r4408, ptr %t4409
  %r4410 = load i64, ptr %t4409
  %r4411 = icmp ne i64 %r4410, 0
  store i64 zeroinitializer, ptr %t4412
  br i1 %r4411, label %L4413, label %L4414
L4413:
  %r4416 = load i64, ptr %t4401
  store i64 %r4416, ptr %t4417
  %r4418 = load i64, ptr %t4417
  %r4419 = call i64 @rt_str_free(i64 %r4418)
  store i64 %r4419, ptr %t4420
  store i64 0, ptr %t4412
  br label %L4415
L4414:
  %r4421 = load i64, ptr %t4400
  store i64 %r4421, ptr %t4422
  store i64 1000000, ptr %t4423
  %r4424 = load i64, ptr %t4422
  %r4425 = load i64, ptr %t4423
  %r4426 = icmp sge i64 %r4424, %r4425
  %r4427 = zext i1 %r4426 to i64
  store i64 %r4427, ptr %t4428
  %r4429 = load i64, ptr %t4428
  %r4430 = icmp ne i64 %r4429, 0
  store i64 zeroinitializer, ptr %t4431
  br i1 %r4430, label %L4432, label %L4433
L4432:
  %r4435 = load i64, ptr %t4401
  store i64 %r4435, ptr %t4436
  %r4437 = load i64, ptr %t4436
  %r4438 = call i64 @rt_vec_free(i64 %r4437)
  store i64 %r4438, ptr %t4439
  store i64 0, ptr %t4431
  br label %L4434
L4433:
  %r4440 = load i64, ptr %t4400
  store i64 %r4440, ptr %t4441
  store i64 1000, ptr %t4442
  %r4443 = load i64, ptr %t4441
  %r4444 = load i64, ptr %t4442
  %r4445 = icmp sge i64 %r4443, %r4444
  %r4446 = zext i1 %r4445 to i64
  store i64 %r4446, ptr %t4447
  %r4448 = load i64, ptr %t4447
  %r4449 = icmp ne i64 %r4448, 0
  store i64 zeroinitializer, ptr %t4450
  br i1 %r4449, label %L4451, label %L4453
L4451:
  store i64 12, ptr %t4454
  %r4455 = load i64, ptr %t4454
  %r4456 = call i64 @rt_st(i64 %r4455)
  store i64 %r4456, ptr %t4457
  store i64 0, ptr %t4458
  %r4459 = load i64, ptr %t4457
  %r4460 = load i64, ptr %t4458
  %r4461 = icmp eq i64 %r4459, %r4460
  %r4462 = zext i1 %r4461 to i64
  store i64 %r4462, ptr %t4463
  %r4464 = load i64, ptr %t4463
  %r4465 = icmp ne i64 %r4464, 0
  store i64 zeroinitializer, ptr %t4466
  br i1 %r4465, label %L4467, label %L4469
L4467:
  %r4470 = call i64 @rt_m_prefix()
  store i64 %r4470, ptr %t4471
  %r4472 = call i64 @rt_m_drop_hook()
  store i64 %r4472, ptr %t4473
  %r4474 = call i64 @rt_die()
  store i64 %r4474, ptr %t4475
  store i64 0, ptr %t4466
  br label %L4469
L4469:
  store i64 12, ptr %t4476
  %r4477 = load i64, ptr %t4476
  %r4478 = call i64 @rt_st(i64 %r4477)
  store i64 %r4478, ptr %t4479
  %r4480 = load i64, ptr %t4479
  %r4481 = load i64, ptr %t4400
  store i64 %r4481, ptr %t4482
  %r4483 = load i64, ptr %t4482
  %r4484 = load i64, ptr %t4401
  store i64 %r4484, ptr %t4485
  %r4486 = load i64, ptr %t4485
  %r4487 = load i64, ptr %t4479
  %r4488 = load i64, ptr %t4482
  %r4489 = load i64, ptr %t4485
  call void @tr_call2v(i64 %r4487, i64 %r4488, i64 %r4489)
  store i64 0, ptr %t4450
  br label %L4453
L4453:
  %r4490 = load i64, ptr %t4450
  store i64 %r4490, ptr %t4431
  br label %L4434
L4434:
  %r4491 = load i64, ptr %t4431
  store i64 %r4491, ptr %t4412
  br label %L4415
L4415:
  %r4492 = load i64, ptr %t4412
  ret i64 %r4492
}
define i64 @rt_vec_copy_elem(i64 %a108,i64 %a109) {
entry:
  %t4493 = alloca i64
  %t4494 = alloca i64
  %t4496 = alloca i64
  %t4497 = alloca i64
  %t4502 = alloca i64
  %t4510 = alloca i64
  %t4513 = alloca i64
  %t4505 = alloca i64
  %t4517 = alloca i64
  %t4518 = alloca i64
  %t4523 = alloca i64
  %t4531 = alloca i64
  %t4534 = alloca i64
  %t4526 = alloca i64
  %t4538 = alloca i64
  %t4539 = alloca i64
  %t4544 = alloca i64
  %t4551 = alloca i64
  %t4554 = alloca i64
  %t4555 = alloca i64
  %t4560 = alloca i64
  %t4568 = alloca i64
  %t4570 = alloca i64
  %t4572 = alloca i64
  %t4563 = alloca i64
  %t4573 = alloca i64
  %t4576 = alloca i64
  %t4579 = alloca i64
  %t4582 = alloca i64
  %t4588 = alloca i64
  %t4547 = alloca i64
  %t4592 = alloca i64
  store i64 %a108, ptr %t4493
  store i64 %a109, ptr %t4494
  %r4495 = load i64, ptr %t4493
  store i64 %r4495, ptr %t4496
  store i64 3, ptr %t4497
  %r4498 = load i64, ptr %t4496
  %r4499 = load i64, ptr %t4497
  %r4500 = icmp eq i64 %r4498, %r4499
  %r4501 = zext i1 %r4500 to i64
  store i64 %r4501, ptr %t4502
  %r4503 = load i64, ptr %t4502
  %r4504 = icmp ne i64 %r4503, 0
  store i64 zeroinitializer, ptr %t4505
  br i1 %r4504, label %L4506, label %L4508
L4506:
  %r4509 = load i64, ptr %t4494
  store i64 %r4509, ptr %t4510
  %r4511 = load i64, ptr %t4510
  %r4512 = call i64 @rt_str_copy(i64 %r4511)
  store i64 %r4512, ptr %t4513
  %r4514 = load i64, ptr %t4513
  ret i64 %r4514
L4515:
  store i64 0, ptr %t4505
  br label %L4508
L4508:
  %r4516 = load i64, ptr %t4493
  store i64 %r4516, ptr %t4517
  store i64 1000000, ptr %t4518
  %r4519 = load i64, ptr %t4517
  %r4520 = load i64, ptr %t4518
  %r4521 = icmp sge i64 %r4519, %r4520
  %r4522 = zext i1 %r4521 to i64
  store i64 %r4522, ptr %t4523
  %r4524 = load i64, ptr %t4523
  %r4525 = icmp ne i64 %r4524, 0
  store i64 zeroinitializer, ptr %t4526
  br i1 %r4525, label %L4527, label %L4529
L4527:
  %r4530 = load i64, ptr %t4494
  store i64 %r4530, ptr %t4531
  %r4532 = load i64, ptr %t4531
  %r4533 = call i64 @rt_vec_copy(i64 %r4532)
  store i64 %r4533, ptr %t4534
  %r4535 = load i64, ptr %t4534
  ret i64 %r4535
L4536:
  store i64 0, ptr %t4526
  br label %L4529
L4529:
  %r4537 = load i64, ptr %t4493
  store i64 %r4537, ptr %t4538
  store i64 1000, ptr %t4539
  %r4540 = load i64, ptr %t4538
  %r4541 = load i64, ptr %t4539
  %r4542 = icmp sge i64 %r4540, %r4541
  %r4543 = zext i1 %r4542 to i64
  store i64 %r4543, ptr %t4544
  %r4545 = load i64, ptr %t4544
  %r4546 = icmp ne i64 %r4545, 0
  store i64 zeroinitializer, ptr %t4547
  br i1 %r4546, label %L4548, label %L4550
L4548:
  store i64 11, ptr %t4551
  %r4552 = load i64, ptr %t4551
  %r4553 = call i64 @rt_st(i64 %r4552)
  store i64 %r4553, ptr %t4554
  store i64 0, ptr %t4555
  %r4556 = load i64, ptr %t4554
  %r4557 = load i64, ptr %t4555
  %r4558 = icmp eq i64 %r4556, %r4557
  %r4559 = zext i1 %r4558 to i64
  store i64 %r4559, ptr %t4560
  %r4561 = load i64, ptr %t4560
  %r4562 = icmp ne i64 %r4561, 0
  store i64 zeroinitializer, ptr %t4563
  br i1 %r4562, label %L4564, label %L4566
L4564:
  %r4567 = call i64 @rt_m_prefix()
  store i64 %r4567, ptr %t4568
  %r4569 = call i64 @rt_m_copy_hook()
  store i64 %r4569, ptr %t4570
  %r4571 = call i64 @rt_die()
  store i64 %r4571, ptr %t4572
  store i64 0, ptr %t4563
  br label %L4566
L4566:
  store i64 11, ptr %t4573
  %r4574 = load i64, ptr %t4573
  %r4575 = call i64 @rt_st(i64 %r4574)
  store i64 %r4575, ptr %t4576
  %r4577 = load i64, ptr %t4576
  %r4578 = load i64, ptr %t4493
  store i64 %r4578, ptr %t4579
  %r4580 = load i64, ptr %t4579
  %r4581 = load i64, ptr %t4494
  store i64 %r4581, ptr %t4582
  %r4583 = load i64, ptr %t4582
  %r4584 = load i64, ptr %t4576
  %r4585 = load i64, ptr %t4579
  %r4586 = load i64, ptr %t4582
  %r4587 = call i64 @tr_call2(i64 %r4584, i64 %r4585, i64 %r4586)
  store i64 %r4587, ptr %t4588
  %r4589 = load i64, ptr %t4588
  ret i64 %r4589
L4590:
  store i64 0, ptr %t4547
  br label %L4550
L4550:
  %r4591 = load i64, ptr %t4494
  store i64 %r4591, ptr %t4592
  %r4593 = load i64, ptr %t4592
  ret i64 %r4593
}
define i64 @rt_vec_free(i64 %a110) {
entry:
  %t4594 = alloca i64
  %t4596 = alloca i64
  %t4597 = alloca i64
  %t4602 = alloca i64
  %t4609 = alloca i64
  %t4605 = alloca i64
  %t4613 = alloca i64
  %t4616 = alloca i64
  %t4618 = alloca i64
  %t4620 = alloca i64
  %t4623 = alloca i64
  %t4625 = alloca i64
  %t4627 = alloca i64
  %t4628 = alloca i64
  %t4632 = alloca i64
  %t4635 = alloca i64
  %t4637 = alloca i64
  %t4638 = alloca i64
  %t4640 = alloca i64
  %t4645 = alloca i64
  %t4647 = alloca i64
  %t4652 = alloca i64
  %t4656 = alloca i64
  %t4659 = alloca i64
  %t4662 = alloca i64
  %t4663 = alloca i64
  %t4667 = alloca i64
  %t4670 = alloca i64
  %t4672 = alloca i64
  %t4673 = alloca i64
  %t4677 = alloca i64
  %t4681 = alloca i64
  %t4684 = alloca i64
  %t4687 = alloca i64
  %t4688 = alloca i64
  %t4692 = alloca i64
  %t4695 = alloca i64
  %t4698 = alloca i64
  %t4700 = alloca i64
  %t4702 = alloca i64
  %t4703 = alloca i64
  %t4707 = alloca i64
  %t4710 = alloca i64
  %t4714 = alloca i64
  %t4715 = alloca i64
  %t4719 = alloca i64
  %t4721 = alloca i64
  %t4724 = alloca i64
  %t4726 = alloca i64
  %t4727 = alloca i64
  %t4731 = alloca i64
  %t4733 = alloca i64
  %t4736 = alloca i64
  %t4738 = alloca i64
  %t4740 = alloca i64
  %t4743 = alloca i64
  %t4744 = alloca i64
  %t4748 = alloca i64
  %t4751 = alloca i64
  %t4752 = alloca i64
  %t4755 = alloca i64
  %t4756 = alloca i64
  %t4760 = alloca i64
  %t4763 = alloca i64
  %t4764 = alloca i64
  %t4766 = alloca i64
  %t4769 = alloca i64
  %t4770 = alloca i64
  %t4774 = alloca i64
  %t4777 = alloca i64
  %t4778 = alloca i64
  store i64 %a110, ptr %t4594
  %r4595 = load i64, ptr %t4594
  store i64 %r4595, ptr %t4596
  store i64 -1, ptr %t4597
  %r4598 = load i64, ptr %t4596
  %r4599 = load i64, ptr %t4597
  %r4600 = icmp eq i64 %r4598, %r4599
  %r4601 = zext i1 %r4600 to i64
  store i64 %r4601, ptr %t4602
  %r4603 = load i64, ptr %t4602
  %r4604 = icmp ne i64 %r4603, 0
  store i64 zeroinitializer, ptr %t4605
  br i1 %r4604, label %L4606, label %L4608
L4606:
  store i64 0, ptr %t4609
  %r4610 = load i64, ptr %t4609
  ret i64 %r4610
L4611:
  store i64 0, ptr %t4605
  br label %L4608
L4608:
  %r4612 = load i64, ptr %t4594
  store i64 %r4612, ptr %t4613
  %r4614 = load i64, ptr %t4613
  %r4615 = call i64 @rt_vec_obj(i64 %r4614)
  store i64 %r4615, ptr %t4616
  %r4617 = load i64, ptr %t4616
  store i64 %r4617, ptr %t4618
  %r4619 = load i64, ptr %t4618
  store i64 %r4619, ptr %t4620
  %r4621 = load i64, ptr %t4620
  %r4622 = call i64 @rt_peek(i64 %r4621)
  store i64 %r4622, ptr %t4623
  %r4624 = load i64, ptr %t4623
  store i64 %r4624, ptr %t4625
  %r4626 = load i64, ptr %t4618
  store i64 %r4626, ptr %t4627
  store i64 24, ptr %t4628
  %r4629 = load i64, ptr %t4627
  %r4630 = load i64, ptr %t4628
  %r4631 = call i64 @rt_wadd(i64 %r4629, i64 %r4630, i64 7)
  store i64 %r4631, ptr %t4632
  %r4633 = load i64, ptr %t4632
  %r4634 = call i64 @rt_peek(i64 %r4633)
  store i64 %r4634, ptr %t4635
  %r4636 = load i64, ptr %t4635
  store i64 %r4636, ptr %t4637
  store i64 0, ptr %t4638
  %r4639 = load i64, ptr %t4638
  store i64 %r4639, ptr %t4640
  br label %L4641
L4641:
  %r4644 = load i64, ptr %t4640
  store i64 %r4644, ptr %t4645
  %r4646 = load i64, ptr %t4625
  store i64 %r4646, ptr %t4647
  %r4648 = load i64, ptr %t4645
  %r4649 = load i64, ptr %t4647
  %r4650 = icmp slt i64 %r4648, %r4649
  %r4651 = zext i1 %r4650 to i64
  store i64 %r4651, ptr %t4652
  %r4653 = load i64, ptr %t4652
  %r4654 = icmp ne i64 %r4653, 0
  br i1 %r4654, label %L4642, label %L4643
L4642:
  %r4655 = load i64, ptr %t4637
  store i64 %r4655, ptr %t4656
  %r4657 = load i64, ptr %t4656
  %r4658 = load i64, ptr %t4594
  store i64 %r4658, ptr %t4659
  %r4660 = load i64, ptr %t4659
  %r4661 = call i64 @rt_v_slot(i64 %r4660)
  store i64 %r4661, ptr %t4662
  store i64 16, ptr %t4663
  %r4664 = load i64, ptr %t4662
  %r4665 = load i64, ptr %t4663
  %r4666 = call i64 @rt_wadd(i64 %r4664, i64 %r4665, i64 7)
  store i64 %r4666, ptr %t4667
  %r4668 = load i64, ptr %t4667
  %r4669 = call i64 @rt_peek(i64 %r4668)
  store i64 %r4669, ptr %t4670
  %r4671 = load i64, ptr %t4640
  store i64 %r4671, ptr %t4672
  store i64 8, ptr %t4673
  %r4674 = load i64, ptr %t4672
  %r4675 = load i64, ptr %t4673
  %r4676 = call i64 @rt_wmul(i64 %r4674, i64 %r4675, i64 7)
  store i64 %r4676, ptr %t4677
  %r4678 = load i64, ptr %t4670
  %r4679 = load i64, ptr %t4677
  %r4680 = call i64 @rt_wadd(i64 %r4678, i64 %r4679, i64 7)
  store i64 %r4680, ptr %t4681
  %r4682 = load i64, ptr %t4681
  %r4683 = call i64 @rt_peek(i64 %r4682)
  store i64 %r4683, ptr %t4684
  %r4685 = load i64, ptr %t4684
  %r4686 = call i64 @rt_vec_drop_elem(i64 %r4657,i64 %r4685)
  store i64 %r4686, ptr %t4687
  store i64 1, ptr %t4688
  %r4689 = load i64, ptr %t4640
  %r4690 = load i64, ptr %t4688
  %r4691 = call i64 @rt_wadd(i64 %r4689, i64 %r4690, i64 7)
  store i64 %r4691, ptr %t4692
  %r4693 = load i64, ptr %t4692
  store i64 %r4693, ptr %t4640
  br label %L4641
L4643:
  %r4694 = load i64, ptr %t4594
  store i64 %r4694, ptr %t4695
  %r4696 = load i64, ptr %t4695
  %r4697 = call i64 @rt_v_slot(i64 %r4696)
  store i64 %r4697, ptr %t4698
  %r4699 = load i64, ptr %t4698
  store i64 %r4699, ptr %t4700
  %r4701 = load i64, ptr %t4700
  store i64 %r4701, ptr %t4702
  store i64 16, ptr %t4703
  %r4704 = load i64, ptr %t4702
  %r4705 = load i64, ptr %t4703
  %r4706 = call i64 @rt_wadd(i64 %r4704, i64 %r4705, i64 7)
  store i64 %r4706, ptr %t4707
  %r4708 = load i64, ptr %t4707
  %r4709 = call i64 @rt_peek(i64 %r4708)
  store i64 %r4709, ptr %t4710
  %r4711 = load i64, ptr %t4710
  %r4712 = load i64, ptr %t4710
  call void @free(i64 %r4712)
  %r4713 = load i64, ptr %t4700
  store i64 %r4713, ptr %t4714
  store i64 16, ptr %t4715
  %r4716 = load i64, ptr %t4714
  %r4717 = load i64, ptr %t4715
  %r4718 = call i64 @rt_wadd(i64 %r4716, i64 %r4717, i64 7)
  store i64 %r4718, ptr %t4719
  %r4720 = load i64, ptr %t4719
  store i64 0, ptr %t4721
  %r4722 = load i64, ptr %t4721
  %r4723 = call i64 @rt_poke(i64 %r4720,i64 %r4722)
  store i64 %r4723, ptr %t4724
  %r4725 = load i64, ptr %t4700
  store i64 %r4725, ptr %t4726
  store i64 8, ptr %t4727
  %r4728 = load i64, ptr %t4726
  %r4729 = load i64, ptr %t4727
  %r4730 = call i64 @rt_wadd(i64 %r4728, i64 %r4729, i64 7)
  store i64 %r4730, ptr %t4731
  %r4732 = load i64, ptr %t4731
  store i64 -1, ptr %t4733
  %r4734 = load i64, ptr %t4733
  %r4735 = call i64 @rt_poke(i64 %r4732,i64 %r4734)
  store i64 %r4735, ptr %t4736
  %r4737 = load i64, ptr %t4700
  store i64 %r4737, ptr %t4738
  %r4739 = load i64, ptr %t4738
  store i64 8, ptr %t4740
  %r4741 = load i64, ptr %t4740
  %r4742 = call i64 @rt_st(i64 %r4741)
  store i64 %r4742, ptr %t4743
  store i64 1, ptr %t4744
  %r4745 = load i64, ptr %t4743
  %r4746 = load i64, ptr %t4744
  %r4747 = call i64 @rt_wsub(i64 %r4745, i64 %r4746, i64 7)
  store i64 %r4747, ptr %t4748
  %r4749 = load i64, ptr %t4748
  %r4750 = call i64 @rt_poke(i64 %r4739,i64 %r4749)
  store i64 %r4750, ptr %t4751
  store i64 8, ptr %t4752
  %r4753 = load i64, ptr %t4752
  %r4754 = load i64, ptr %t4594
  store i64 %r4754, ptr %t4755
  store i64 1, ptr %t4756
  %r4757 = load i64, ptr %t4755
  %r4758 = load i64, ptr %t4756
  %r4759 = call i64 @rt_wadd(i64 %r4757, i64 %r4758, i64 7)
  store i64 %r4759, ptr %t4760
  %r4761 = load i64, ptr %t4760
  %r4762 = call i64 @rt_set_st(i64 %r4753,i64 %r4761)
  store i64 %r4762, ptr %t4763
  store i64 9, ptr %t4764
  %r4765 = load i64, ptr %t4764
  store i64 9, ptr %t4766
  %r4767 = load i64, ptr %t4766
  %r4768 = call i64 @rt_st(i64 %r4767)
  store i64 %r4768, ptr %t4769
  store i64 1, ptr %t4770
  %r4771 = load i64, ptr %t4769
  %r4772 = load i64, ptr %t4770
  %r4773 = call i64 @rt_wsub(i64 %r4771, i64 %r4772, i64 7)
  store i64 %r4773, ptr %t4774
  %r4775 = load i64, ptr %t4774
  %r4776 = call i64 @rt_set_st(i64 %r4765,i64 %r4775)
  store i64 %r4776, ptr %t4777
  store i64 0, ptr %t4778
  %r4779 = load i64, ptr %t4778
  ret i64 %r4779
}
define i64 @rt_vec_len(i64 %a111) {
entry:
  %t4780 = alloca i64
  %t4782 = alloca i64
  %t4785 = alloca i64
  %t4788 = alloca i64
  store i64 %a111, ptr %t4780
  %r4781 = load i64, ptr %t4780
  store i64 %r4781, ptr %t4782
  %r4783 = load i64, ptr %t4782
  %r4784 = call i64 @rt_vec_obj(i64 %r4783)
  store i64 %r4784, ptr %t4785
  %r4786 = load i64, ptr %t4785
  %r4787 = call i64 @rt_peek(i64 %r4786)
  store i64 %r4787, ptr %t4788
  %r4789 = load i64, ptr %t4788
  ret i64 %r4789
}
define i64 @rt_vec_push(i64 %a112,i64 %a113) {
entry:
  %t4790 = alloca i64
  %t4791 = alloca i64
  %t4793 = alloca i64
  %t4796 = alloca i64
  %t4798 = alloca i64
  %t4800 = alloca i64
  %t4803 = alloca i64
  %t4805 = alloca i64
  %t4807 = alloca i64
  %t4808 = alloca i64
  %t4812 = alloca i64
  %t4814 = alloca i64
  %t4815 = alloca i64
  %t4819 = alloca i64
  %t4822 = alloca i64
  %t4827 = alloca i64
  %t4835 = alloca i64
  %t4836 = alloca i64
  %t4840 = alloca i64
  %t4843 = alloca i64
  %t4846 = alloca i64
  %t4847 = alloca i64
  %t4851 = alloca i64
  %t4853 = alloca i64
  %t4856 = alloca i64
  %t4858 = alloca i64
  %t4860 = alloca i64
  %t4862 = alloca i64
  %t4863 = alloca i64
  %t4867 = alloca i64
  %t4872 = alloca i64
  %t4880 = alloca i64
  %t4875 = alloca i64
  %t4882 = alloca i64
  %t4883 = alloca i64
  %t4887 = alloca i64
  %t4890 = alloca i64
  %t4891 = alloca i64
  %t4895 = alloca i64
  %t4898 = alloca i64
  %t4901 = alloca i64
  %t4902 = alloca i64
  %t4906 = alloca i64
  %t4909 = alloca i64
  %t4912 = alloca i64
  %t4914 = alloca i64
  %t4915 = alloca i64
  %t4919 = alloca i64
  %t4922 = alloca i64
  %t4925 = alloca i64
  %t4830 = alloca i64
  %t4927 = alloca i64
  %t4928 = alloca i64
  %t4932 = alloca i64
  %t4935 = alloca i64
  %t4937 = alloca i64
  %t4938 = alloca i64
  %t4942 = alloca i64
  %t4946 = alloca i64
  %t4949 = alloca i64
  %t4952 = alloca i64
  %t4954 = alloca i64
  %t4957 = alloca i64
  %t4958 = alloca i64
  %t4962 = alloca i64
  %t4965 = alloca i64
  %t4966 = alloca i64
  store i64 %a112, ptr %t4790
  store i64 %a113, ptr %t4791
  %r4792 = load i64, ptr %t4790
  store i64 %r4792, ptr %t4793
  %r4794 = load i64, ptr %t4793
  %r4795 = call i64 @rt_vec_obj(i64 %r4794)
  store i64 %r4795, ptr %t4796
  %r4797 = load i64, ptr %t4796
  store i64 %r4797, ptr %t4798
  %r4799 = load i64, ptr %t4798
  store i64 %r4799, ptr %t4800
  %r4801 = load i64, ptr %t4800
  %r4802 = call i64 @rt_peek(i64 %r4801)
  store i64 %r4802, ptr %t4803
  %r4804 = load i64, ptr %t4803
  store i64 %r4804, ptr %t4805
  %r4806 = load i64, ptr %t4805
  store i64 %r4806, ptr %t4807
  store i64 1, ptr %t4808
  %r4809 = load i64, ptr %t4807
  %r4810 = load i64, ptr %t4808
  %r4811 = call i64 @rt_wadd(i64 %r4809, i64 %r4810, i64 7)
  store i64 %r4811, ptr %t4812
  %r4813 = load i64, ptr %t4798
  store i64 %r4813, ptr %t4814
  store i64 8, ptr %t4815
  %r4816 = load i64, ptr %t4814
  %r4817 = load i64, ptr %t4815
  %r4818 = call i64 @rt_wadd(i64 %r4816, i64 %r4817, i64 7)
  store i64 %r4818, ptr %t4819
  %r4820 = load i64, ptr %t4819
  %r4821 = call i64 @rt_peek(i64 %r4820)
  store i64 %r4821, ptr %t4822
  %r4823 = load i64, ptr %t4812
  %r4824 = load i64, ptr %t4822
  %r4825 = icmp sgt i64 %r4823, %r4824
  %r4826 = zext i1 %r4825 to i64
  store i64 %r4826, ptr %t4827
  %r4828 = load i64, ptr %t4827
  %r4829 = icmp ne i64 %r4828, 0
  store i64 zeroinitializer, ptr %t4830
  br i1 %r4829, label %L4831, label %L4833
L4831:
  %r4834 = load i64, ptr %t4798
  store i64 %r4834, ptr %t4835
  store i64 8, ptr %t4836
  %r4837 = load i64, ptr %t4835
  %r4838 = load i64, ptr %t4836
  %r4839 = call i64 @rt_wadd(i64 %r4837, i64 %r4838, i64 7)
  store i64 %r4839, ptr %t4840
  %r4841 = load i64, ptr %t4840
  %r4842 = call i64 @rt_peek(i64 %r4841)
  store i64 %r4842, ptr %t4843
  %r4844 = load i64, ptr %t4843
  %r4845 = load i64, ptr %t4805
  store i64 %r4845, ptr %t4846
  store i64 1, ptr %t4847
  %r4848 = load i64, ptr %t4846
  %r4849 = load i64, ptr %t4847
  %r4850 = call i64 @rt_wadd(i64 %r4848, i64 %r4849, i64 7)
  store i64 %r4850, ptr %t4851
  %r4852 = load i64, ptr %t4851
  store i64 8, ptr %t4853
  %r4854 = load i64, ptr %t4853
  %r4855 = call i64 @rt_grown_cap(i64 %r4844,i64 %r4852,i64 %r4854)
  store i64 %r4855, ptr %t4856
  %r4857 = load i64, ptr %t4856
  store i64 %r4857, ptr %t4858
  %r4859 = load i64, ptr %t4858
  store i64 %r4859, ptr %t4860
  %r4861 = call i64 @rt_max_word()
  store i64 %r4861, ptr %t4862
  store i64 8, ptr %t4863
  %r4864 = load i64, ptr %t4862
  %r4865 = load i64, ptr %t4863
  %r4866 = call i64 @rt_wquotient(i64 %r4864, i64 %r4865, i64 7)
  store i64 %r4866, ptr %t4867
  %r4868 = load i64, ptr %t4860
  %r4869 = load i64, ptr %t4867
  %r4870 = icmp sgt i64 %r4868, %r4869
  %r4871 = zext i1 %r4870 to i64
  store i64 %r4871, ptr %t4872
  %r4873 = load i64, ptr %t4872
  %r4874 = icmp ne i64 %r4873, 0
  store i64 zeroinitializer, ptr %t4875
  br i1 %r4874, label %L4876, label %L4878
L4876:
  %r4879 = call i64 @rt_sv_fail()
  store i64 %r4879, ptr %t4880
  store i64 0, ptr %t4875
  br label %L4878
L4878:
  %r4881 = load i64, ptr %t4798
  store i64 %r4881, ptr %t4882
  store i64 16, ptr %t4883
  %r4884 = load i64, ptr %t4882
  %r4885 = load i64, ptr %t4883
  %r4886 = call i64 @rt_wadd(i64 %r4884, i64 %r4885, i64 7)
  store i64 %r4886, ptr %t4887
  %r4888 = load i64, ptr %t4887
  %r4889 = load i64, ptr %t4798
  store i64 %r4889, ptr %t4890
  store i64 16, ptr %t4891
  %r4892 = load i64, ptr %t4890
  %r4893 = load i64, ptr %t4891
  %r4894 = call i64 @rt_wadd(i64 %r4892, i64 %r4893, i64 7)
  store i64 %r4894, ptr %t4895
  %r4896 = load i64, ptr %t4895
  %r4897 = call i64 @rt_peek(i64 %r4896)
  store i64 %r4897, ptr %t4898
  %r4899 = load i64, ptr %t4898
  %r4900 = load i64, ptr %t4858
  store i64 %r4900, ptr %t4901
  store i64 8, ptr %t4902
  %r4903 = load i64, ptr %t4901
  %r4904 = load i64, ptr %t4902
  %r4905 = call i64 @rt_wmul(i64 %r4903, i64 %r4904, i64 7)
  store i64 %r4905, ptr %t4906
  %r4907 = load i64, ptr %t4906
  %r4908 = call i64 @rt_resize(i64 %r4899,i64 %r4907)
  store i64 %r4908, ptr %t4909
  %r4910 = load i64, ptr %t4909
  %r4911 = call i64 @rt_poke(i64 %r4888,i64 %r4910)
  store i64 %r4911, ptr %t4912
  %r4913 = load i64, ptr %t4798
  store i64 %r4913, ptr %t4914
  store i64 8, ptr %t4915
  %r4916 = load i64, ptr %t4914
  %r4917 = load i64, ptr %t4915
  %r4918 = call i64 @rt_wadd(i64 %r4916, i64 %r4917, i64 7)
  store i64 %r4918, ptr %t4919
  %r4920 = load i64, ptr %t4919
  %r4921 = load i64, ptr %t4858
  store i64 %r4921, ptr %t4922
  %r4923 = load i64, ptr %t4922
  %r4924 = call i64 @rt_poke(i64 %r4920,i64 %r4923)
  store i64 %r4924, ptr %t4925
  store i64 0, ptr %t4830
  br label %L4833
L4833:
  %r4926 = load i64, ptr %t4798
  store i64 %r4926, ptr %t4927
  store i64 16, ptr %t4928
  %r4929 = load i64, ptr %t4927
  %r4930 = load i64, ptr %t4928
  %r4931 = call i64 @rt_wadd(i64 %r4929, i64 %r4930, i64 7)
  store i64 %r4931, ptr %t4932
  %r4933 = load i64, ptr %t4932
  %r4934 = call i64 @rt_peek(i64 %r4933)
  store i64 %r4934, ptr %t4935
  %r4936 = load i64, ptr %t4805
  store i64 %r4936, ptr %t4937
  store i64 8, ptr %t4938
  %r4939 = load i64, ptr %t4937
  %r4940 = load i64, ptr %t4938
  %r4941 = call i64 @rt_wmul(i64 %r4939, i64 %r4940, i64 7)
  store i64 %r4941, ptr %t4942
  %r4943 = load i64, ptr %t4935
  %r4944 = load i64, ptr %t4942
  %r4945 = call i64 @rt_wadd(i64 %r4943, i64 %r4944, i64 7)
  store i64 %r4945, ptr %t4946
  %r4947 = load i64, ptr %t4946
  %r4948 = load i64, ptr %t4791
  store i64 %r4948, ptr %t4949
  %r4950 = load i64, ptr %t4949
  %r4951 = call i64 @rt_poke(i64 %r4947,i64 %r4950)
  store i64 %r4951, ptr %t4952
  %r4953 = load i64, ptr %t4798
  store i64 %r4953, ptr %t4954
  %r4955 = load i64, ptr %t4954
  %r4956 = load i64, ptr %t4805
  store i64 %r4956, ptr %t4957
  store i64 1, ptr %t4958
  %r4959 = load i64, ptr %t4957
  %r4960 = load i64, ptr %t4958
  %r4961 = call i64 @rt_wadd(i64 %r4959, i64 %r4960, i64 7)
  store i64 %r4961, ptr %t4962
  %r4963 = load i64, ptr %t4962
  %r4964 = call i64 @rt_poke(i64 %r4955,i64 %r4963)
  store i64 %r4964, ptr %t4965
  store i64 0, ptr %t4966
  %r4967 = load i64, ptr %t4966
  ret i64 %r4967
}
define i64 @rt_oob(i64 %a114) {
entry:
  %t4968 = alloca i64
  %t4970 = alloca i64
  %t4972 = alloca i64
  %t4974 = alloca i64
  %t4977 = alloca i64
  %t4979 = alloca i64
  store i64 %a114, ptr %t4968
  %r4969 = call i64 @rt_m_prefix()
  store i64 %r4969, ptr %t4970
  %r4971 = call i64 @rt_m_oob()
  store i64 %r4971, ptr %t4972
  %r4973 = load i64, ptr %t4968
  store i64 %r4973, ptr %t4974
  %r4975 = load i64, ptr %t4974
  %r4976 = call i64 @rt_err_int(i64 %r4975)
  store i64 %r4976, ptr %t4977
  %r4978 = call i64 @rt_die()
  store i64 %r4978, ptr %t4979
  %r4980 = load i64, ptr %t4979
  ret i64 %r4980
}
define i64 @rt_vec_get(i64 %a115,i64 %a116) {
entry:
  %t4981 = alloca i64
  %t4982 = alloca i64
  %t4984 = alloca i64
  %t4987 = alloca i64
  %t4989 = alloca i64
  %t4991 = alloca i64
  %t4992 = alloca i64
  %t4997 = alloca i64
  %t4999 = alloca i64
  %t5005 = alloca i64
  %t5007 = alloca i64
  %t5010 = alloca i64
  %t5015 = alloca i64
  %t5024 = alloca i64
  %t5027 = alloca i64
  %t5030 = alloca i64
  %t5019 = alloca i64
  %t5032 = alloca i64
  %t5033 = alloca i64
  %t5037 = alloca i64
  %t5040 = alloca i64
  %t5042 = alloca i64
  %t5043 = alloca i64
  %t5047 = alloca i64
  %t5051 = alloca i64
  %t5054 = alloca i64
  store i64 %a115, ptr %t4981
  store i64 %a116, ptr %t4982
  %r4983 = load i64, ptr %t4981
  store i64 %r4983, ptr %t4984
  %r4985 = load i64, ptr %t4984
  %r4986 = call i64 @rt_vec_obj(i64 %r4985)
  store i64 %r4986, ptr %t4987
  %r4988 = load i64, ptr %t4987
  store i64 %r4988, ptr %t4989
  %r4990 = load i64, ptr %t4982
  store i64 %r4990, ptr %t4991
  store i64 0, ptr %t4992
  %r4993 = load i64, ptr %t4991
  %r4994 = load i64, ptr %t4992
  %r4995 = icmp slt i64 %r4993, %r4994
  %r4996 = zext i1 %r4995 to i64
  store i64 %r4996, ptr %t4997
  %r4998 = load i64, ptr %t4997
  store i64 %r4998, ptr %t4999
  %r5000 = load i64, ptr %t4999
  %r5001 = icmp ne i64 %r5000, 0
  br i1 %r5001, label %L5003, label %L5002
L5002:
  %r5004 = load i64, ptr %t4982
  store i64 %r5004, ptr %t5005
  %r5006 = load i64, ptr %t4989
  store i64 %r5006, ptr %t5007
  %r5008 = load i64, ptr %t5007
  %r5009 = call i64 @rt_peek(i64 %r5008)
  store i64 %r5009, ptr %t5010
  %r5011 = load i64, ptr %t5005
  %r5012 = load i64, ptr %t5010
  %r5013 = icmp sge i64 %r5011, %r5012
  %r5014 = zext i1 %r5013 to i64
  store i64 %r5014, ptr %t5015
  %r5016 = load i64, ptr %t5015
  store i64 %r5016, ptr %t4999
  br label %L5003
L5003:
  %r5017 = load i64, ptr %t4999
  %r5018 = icmp ne i64 %r5017, 0
  store i64 zeroinitializer, ptr %t5019
  br i1 %r5018, label %L5020, label %L5022
L5020:
  %r5023 = load i64, ptr %t4989
  store i64 %r5023, ptr %t5024
  %r5025 = load i64, ptr %t5024
  %r5026 = call i64 @rt_peek(i64 %r5025)
  store i64 %r5026, ptr %t5027
  %r5028 = load i64, ptr %t5027
  %r5029 = call i64 @rt_oob(i64 %r5028)
  store i64 %r5029, ptr %t5030
  store i64 0, ptr %t5019
  br label %L5022
L5022:
  %r5031 = load i64, ptr %t4989
  store i64 %r5031, ptr %t5032
  store i64 16, ptr %t5033
  %r5034 = load i64, ptr %t5032
  %r5035 = load i64, ptr %t5033
  %r5036 = call i64 @rt_wadd(i64 %r5034, i64 %r5035, i64 7)
  store i64 %r5036, ptr %t5037
  %r5038 = load i64, ptr %t5037
  %r5039 = call i64 @rt_peek(i64 %r5038)
  store i64 %r5039, ptr %t5040
  %r5041 = load i64, ptr %t4982
  store i64 %r5041, ptr %t5042
  store i64 8, ptr %t5043
  %r5044 = load i64, ptr %t5042
  %r5045 = load i64, ptr %t5043
  %r5046 = call i64 @rt_wmul(i64 %r5044, i64 %r5045, i64 7)
  store i64 %r5046, ptr %t5047
  %r5048 = load i64, ptr %t5040
  %r5049 = load i64, ptr %t5047
  %r5050 = call i64 @rt_wadd(i64 %r5048, i64 %r5049, i64 7)
  store i64 %r5050, ptr %t5051
  %r5052 = load i64, ptr %t5051
  %r5053 = call i64 @rt_peek(i64 %r5052)
  store i64 %r5053, ptr %t5054
  %r5055 = load i64, ptr %t5054
  ret i64 %r5055
}
define i64 @rt_vec_set(i64 %a117,i64 %a118,i64 %a119) {
entry:
  %t5056 = alloca i64
  %t5057 = alloca i64
  %t5058 = alloca i64
  %t5060 = alloca i64
  %t5063 = alloca i64
  %t5065 = alloca i64
  %t5067 = alloca i64
  %t5068 = alloca i64
  %t5073 = alloca i64
  %t5075 = alloca i64
  %t5081 = alloca i64
  %t5083 = alloca i64
  %t5086 = alloca i64
  %t5091 = alloca i64
  %t5100 = alloca i64
  %t5103 = alloca i64
  %t5106 = alloca i64
  %t5095 = alloca i64
  %t5108 = alloca i64
  %t5109 = alloca i64
  %t5113 = alloca i64
  %t5116 = alloca i64
  %t5118 = alloca i64
  %t5119 = alloca i64
  %t5123 = alloca i64
  %t5127 = alloca i64
  %t5130 = alloca i64
  %t5133 = alloca i64
  %t5134 = alloca i64
  store i64 %a117, ptr %t5056
  store i64 %a118, ptr %t5057
  store i64 %a119, ptr %t5058
  %r5059 = load i64, ptr %t5056
  store i64 %r5059, ptr %t5060
  %r5061 = load i64, ptr %t5060
  %r5062 = call i64 @rt_vec_obj(i64 %r5061)
  store i64 %r5062, ptr %t5063
  %r5064 = load i64, ptr %t5063
  store i64 %r5064, ptr %t5065
  %r5066 = load i64, ptr %t5057
  store i64 %r5066, ptr %t5067
  store i64 0, ptr %t5068
  %r5069 = load i64, ptr %t5067
  %r5070 = load i64, ptr %t5068
  %r5071 = icmp slt i64 %r5069, %r5070
  %r5072 = zext i1 %r5071 to i64
  store i64 %r5072, ptr %t5073
  %r5074 = load i64, ptr %t5073
  store i64 %r5074, ptr %t5075
  %r5076 = load i64, ptr %t5075
  %r5077 = icmp ne i64 %r5076, 0
  br i1 %r5077, label %L5079, label %L5078
L5078:
  %r5080 = load i64, ptr %t5057
  store i64 %r5080, ptr %t5081
  %r5082 = load i64, ptr %t5065
  store i64 %r5082, ptr %t5083
  %r5084 = load i64, ptr %t5083
  %r5085 = call i64 @rt_peek(i64 %r5084)
  store i64 %r5085, ptr %t5086
  %r5087 = load i64, ptr %t5081
  %r5088 = load i64, ptr %t5086
  %r5089 = icmp sge i64 %r5087, %r5088
  %r5090 = zext i1 %r5089 to i64
  store i64 %r5090, ptr %t5091
  %r5092 = load i64, ptr %t5091
  store i64 %r5092, ptr %t5075
  br label %L5079
L5079:
  %r5093 = load i64, ptr %t5075
  %r5094 = icmp ne i64 %r5093, 0
  store i64 zeroinitializer, ptr %t5095
  br i1 %r5094, label %L5096, label %L5098
L5096:
  %r5099 = load i64, ptr %t5065
  store i64 %r5099, ptr %t5100
  %r5101 = load i64, ptr %t5100
  %r5102 = call i64 @rt_peek(i64 %r5101)
  store i64 %r5102, ptr %t5103
  %r5104 = load i64, ptr %t5103
  %r5105 = call i64 @rt_oob(i64 %r5104)
  store i64 %r5105, ptr %t5106
  store i64 0, ptr %t5095
  br label %L5098
L5098:
  %r5107 = load i64, ptr %t5065
  store i64 %r5107, ptr %t5108
  store i64 16, ptr %t5109
  %r5110 = load i64, ptr %t5108
  %r5111 = load i64, ptr %t5109
  %r5112 = call i64 @rt_wadd(i64 %r5110, i64 %r5111, i64 7)
  store i64 %r5112, ptr %t5113
  %r5114 = load i64, ptr %t5113
  %r5115 = call i64 @rt_peek(i64 %r5114)
  store i64 %r5115, ptr %t5116
  %r5117 = load i64, ptr %t5057
  store i64 %r5117, ptr %t5118
  store i64 8, ptr %t5119
  %r5120 = load i64, ptr %t5118
  %r5121 = load i64, ptr %t5119
  %r5122 = call i64 @rt_wmul(i64 %r5120, i64 %r5121, i64 7)
  store i64 %r5122, ptr %t5123
  %r5124 = load i64, ptr %t5116
  %r5125 = load i64, ptr %t5123
  %r5126 = call i64 @rt_wadd(i64 %r5124, i64 %r5125, i64 7)
  store i64 %r5126, ptr %t5127
  %r5128 = load i64, ptr %t5127
  %r5129 = load i64, ptr %t5058
  store i64 %r5129, ptr %t5130
  %r5131 = load i64, ptr %t5130
  %r5132 = call i64 @rt_poke(i64 %r5128,i64 %r5131)
  store i64 %r5132, ptr %t5133
  store i64 0, ptr %t5134
  %r5135 = load i64, ptr %t5134
  ret i64 %r5135
}
define i64 @rt_vec_pushk(i64 %a120,i64 %a121,i64 %a122) {
entry:
  %t5136 = alloca i64
  %t5137 = alloca i64
  %t5138 = alloca i64
  %t5140 = alloca i64
  %t5143 = alloca i64
  %t5144 = alloca i64
  %t5148 = alloca i64
  %t5151 = alloca i64
  %t5154 = alloca i64
  %t5156 = alloca i64
  %t5159 = alloca i64
  %t5162 = alloca i64
  store i64 %a120, ptr %t5136
  store i64 %a121, ptr %t5137
  store i64 %a122, ptr %t5138
  %r5139 = load i64, ptr %t5136
  store i64 %r5139, ptr %t5140
  %r5141 = load i64, ptr %t5140
  %r5142 = call i64 @rt_vec_obj(i64 %r5141)
  store i64 %r5142, ptr %t5143
  store i64 24, ptr %t5144
  %r5145 = load i64, ptr %t5143
  %r5146 = load i64, ptr %t5144
  %r5147 = call i64 @rt_wadd(i64 %r5145, i64 %r5146, i64 7)
  store i64 %r5147, ptr %t5148
  %r5149 = load i64, ptr %t5148
  %r5150 = load i64, ptr %t5138
  store i64 %r5150, ptr %t5151
  %r5152 = load i64, ptr %t5151
  %r5153 = call i64 @rt_poke(i64 %r5149,i64 %r5152)
  store i64 %r5153, ptr %t5154
  %r5155 = load i64, ptr %t5136
  store i64 %r5155, ptr %t5156
  %r5157 = load i64, ptr %t5156
  %r5158 = load i64, ptr %t5137
  store i64 %r5158, ptr %t5159
  %r5160 = load i64, ptr %t5159
  %r5161 = call i64 @rt_vec_push(i64 %r5157,i64 %r5160)
  store i64 %r5161, ptr %t5162
  %r5163 = load i64, ptr %t5162
  ret i64 %r5163
}
define i64 @rt_vec_set_own(i64 %a123,i64 %a124,i64 %a125,i64 %a126) {
entry:
  %t5164 = alloca i64
  %t5165 = alloca i64
  %t5166 = alloca i64
  %t5167 = alloca i64
  %t5169 = alloca i64
  %t5172 = alloca i64
  %t5174 = alloca i64
  %t5176 = alloca i64
  %t5177 = alloca i64
  %t5182 = alloca i64
  %t5184 = alloca i64
  %t5190 = alloca i64
  %t5192 = alloca i64
  %t5195 = alloca i64
  %t5200 = alloca i64
  %t5209 = alloca i64
  %t5212 = alloca i64
  %t5215 = alloca i64
  %t5204 = alloca i64
  %t5217 = alloca i64
  %t5218 = alloca i64
  %t5222 = alloca i64
  %t5225 = alloca i64
  %t5228 = alloca i64
  %t5230 = alloca i64
  %t5231 = alloca i64
  %t5235 = alloca i64
  %t5238 = alloca i64
  %t5240 = alloca i64
  %t5241 = alloca i64
  %t5245 = alloca i64
  %t5249 = alloca i64
  %t5251 = alloca i64
  %t5253 = alloca i64
  %t5256 = alloca i64
  %t5258 = alloca i64
  %t5260 = alloca i64
  %t5263 = alloca i64
  %t5266 = alloca i64
  %t5268 = alloca i64
  %t5271 = alloca i64
  %t5274 = alloca i64
  %t5275 = alloca i64
  store i64 %a123, ptr %t5164
  store i64 %a124, ptr %t5165
  store i64 %a125, ptr %t5166
  store i64 %a126, ptr %t5167
  %r5168 = load i64, ptr %t5164
  store i64 %r5168, ptr %t5169
  %r5170 = load i64, ptr %t5169
  %r5171 = call i64 @rt_vec_obj(i64 %r5170)
  store i64 %r5171, ptr %t5172
  %r5173 = load i64, ptr %t5172
  store i64 %r5173, ptr %t5174
  %r5175 = load i64, ptr %t5165
  store i64 %r5175, ptr %t5176
  store i64 0, ptr %t5177
  %r5178 = load i64, ptr %t5176
  %r5179 = load i64, ptr %t5177
  %r5180 = icmp slt i64 %r5178, %r5179
  %r5181 = zext i1 %r5180 to i64
  store i64 %r5181, ptr %t5182
  %r5183 = load i64, ptr %t5182
  store i64 %r5183, ptr %t5184
  %r5185 = load i64, ptr %t5184
  %r5186 = icmp ne i64 %r5185, 0
  br i1 %r5186, label %L5188, label %L5187
L5187:
  %r5189 = load i64, ptr %t5165
  store i64 %r5189, ptr %t5190
  %r5191 = load i64, ptr %t5174
  store i64 %r5191, ptr %t5192
  %r5193 = load i64, ptr %t5192
  %r5194 = call i64 @rt_peek(i64 %r5193)
  store i64 %r5194, ptr %t5195
  %r5196 = load i64, ptr %t5190
  %r5197 = load i64, ptr %t5195
  %r5198 = icmp sge i64 %r5196, %r5197
  %r5199 = zext i1 %r5198 to i64
  store i64 %r5199, ptr %t5200
  %r5201 = load i64, ptr %t5200
  store i64 %r5201, ptr %t5184
  br label %L5188
L5188:
  %r5202 = load i64, ptr %t5184
  %r5203 = icmp ne i64 %r5202, 0
  store i64 zeroinitializer, ptr %t5204
  br i1 %r5203, label %L5205, label %L5207
L5205:
  %r5208 = load i64, ptr %t5174
  store i64 %r5208, ptr %t5209
  %r5210 = load i64, ptr %t5209
  %r5211 = call i64 @rt_peek(i64 %r5210)
  store i64 %r5211, ptr %t5212
  %r5213 = load i64, ptr %t5212
  %r5214 = call i64 @rt_oob(i64 %r5213)
  store i64 %r5214, ptr %t5215
  store i64 0, ptr %t5204
  br label %L5207
L5207:
  %r5216 = load i64, ptr %t5174
  store i64 %r5216, ptr %t5217
  store i64 24, ptr %t5218
  %r5219 = load i64, ptr %t5217
  %r5220 = load i64, ptr %t5218
  %r5221 = call i64 @rt_wadd(i64 %r5219, i64 %r5220, i64 7)
  store i64 %r5221, ptr %t5222
  %r5223 = load i64, ptr %t5222
  %r5224 = load i64, ptr %t5167
  store i64 %r5224, ptr %t5225
  %r5226 = load i64, ptr %t5225
  %r5227 = call i64 @rt_poke(i64 %r5223,i64 %r5226)
  store i64 %r5227, ptr %t5228
  %r5229 = load i64, ptr %t5174
  store i64 %r5229, ptr %t5230
  store i64 16, ptr %t5231
  %r5232 = load i64, ptr %t5230
  %r5233 = load i64, ptr %t5231
  %r5234 = call i64 @rt_wadd(i64 %r5232, i64 %r5233, i64 7)
  store i64 %r5234, ptr %t5235
  %r5236 = load i64, ptr %t5235
  %r5237 = call i64 @rt_peek(i64 %r5236)
  store i64 %r5237, ptr %t5238
  %r5239 = load i64, ptr %t5165
  store i64 %r5239, ptr %t5240
  store i64 8, ptr %t5241
  %r5242 = load i64, ptr %t5240
  %r5243 = load i64, ptr %t5241
  %r5244 = call i64 @rt_wmul(i64 %r5242, i64 %r5243, i64 7)
  store i64 %r5244, ptr %t5245
  %r5246 = load i64, ptr %t5238
  %r5247 = load i64, ptr %t5245
  %r5248 = call i64 @rt_wadd(i64 %r5246, i64 %r5247, i64 7)
  store i64 %r5248, ptr %t5249
  %r5250 = load i64, ptr %t5249
  store i64 %r5250, ptr %t5251
  %r5252 = load i64, ptr %t5251
  store i64 %r5252, ptr %t5253
  %r5254 = load i64, ptr %t5253
  %r5255 = call i64 @rt_peek(i64 %r5254)
  store i64 %r5255, ptr %t5256
  %r5257 = load i64, ptr %t5256
  store i64 %r5257, ptr %t5258
  %r5259 = load i64, ptr %t5251
  store i64 %r5259, ptr %t5260
  %r5261 = load i64, ptr %t5260
  %r5262 = load i64, ptr %t5166
  store i64 %r5262, ptr %t5263
  %r5264 = load i64, ptr %t5263
  %r5265 = call i64 @rt_poke(i64 %r5261,i64 %r5264)
  store i64 %r5265, ptr %t5266
  %r5267 = load i64, ptr %t5167
  store i64 %r5267, ptr %t5268
  %r5269 = load i64, ptr %t5268
  %r5270 = load i64, ptr %t5258
  store i64 %r5270, ptr %t5271
  %r5272 = load i64, ptr %t5271
  %r5273 = call i64 @rt_vec_drop_elem(i64 %r5269,i64 %r5272)
  store i64 %r5273, ptr %t5274
  store i64 0, ptr %t5275
  %r5276 = load i64, ptr %t5275
  ret i64 %r5276
}
define i64 @rt_vec_repeat(i64 %a127,i64 %a128,i64 %a129,i64 %a130) {
entry:
  %t5277 = alloca i64
  %t5278 = alloca i64
  %t5279 = alloca i64
  %t5280 = alloca i64
  %t5282 = alloca i64
  %t5283 = alloca i64
  %t5288 = alloca i64
  %t5296 = alloca i64
  %t5299 = alloca i64
  %t5302 = alloca i64
  %t5303 = alloca i64
  %t5291 = alloca i64
  %t5307 = alloca i64
  %t5310 = alloca i64
  %t5313 = alloca i64
  %t5316 = alloca i64
  %t5317 = alloca i64
  %t5319 = alloca i64
  %t5324 = alloca i64
  %t5326 = alloca i64
  %t5331 = alloca i64
  %t5335 = alloca i64
  %t5338 = alloca i64
  %t5341 = alloca i64
  %t5344 = alloca i64
  %t5347 = alloca i64
  %t5348 = alloca i64
  %t5352 = alloca i64
  %t5354 = alloca i64
  store i64 %a127, ptr %t5277
  store i64 %a128, ptr %t5278
  store i64 %a129, ptr %t5279
  store i64 %a130, ptr %t5280
  %r5281 = load i64, ptr %t5280
  store i64 %r5281, ptr %t5282
  store i64 0, ptr %t5283
  %r5284 = load i64, ptr %t5282
  %r5285 = load i64, ptr %t5283
  %r5286 = icmp sle i64 %r5284, %r5285
  %r5287 = zext i1 %r5286 to i64
  store i64 %r5287, ptr %t5288
  %r5289 = load i64, ptr %t5288
  %r5290 = icmp ne i64 %r5289, 0
  store i64 zeroinitializer, ptr %t5291
  br i1 %r5290, label %L5292, label %L5294
L5292:
  %r5295 = load i64, ptr %t5279
  store i64 %r5295, ptr %t5296
  %r5297 = load i64, ptr %t5296
  %r5298 = load i64, ptr %t5278
  store i64 %r5298, ptr %t5299
  %r5300 = load i64, ptr %t5299
  %r5301 = call i64 @rt_vec_drop_elem(i64 %r5297,i64 %r5300)
  store i64 %r5301, ptr %t5302
  store i64 0, ptr %t5303
  %r5304 = load i64, ptr %t5303
  ret i64 %r5304
L5305:
  store i64 0, ptr %t5291
  br label %L5294
L5294:
  %r5306 = load i64, ptr %t5277
  store i64 %r5306, ptr %t5307
  %r5308 = load i64, ptr %t5307
  %r5309 = load i64, ptr %t5278
  store i64 %r5309, ptr %t5310
  %r5311 = load i64, ptr %t5310
  %r5312 = load i64, ptr %t5279
  store i64 %r5312, ptr %t5313
  %r5314 = load i64, ptr %t5313
  %r5315 = call i64 @rt_vec_pushk(i64 %r5308,i64 %r5311,i64 %r5314)
  store i64 %r5315, ptr %t5316
  store i64 1, ptr %t5317
  %r5318 = load i64, ptr %t5317
  store i64 %r5318, ptr %t5319
  br label %L5320
L5320:
  %r5323 = load i64, ptr %t5319
  store i64 %r5323, ptr %t5324
  %r5325 = load i64, ptr %t5280
  store i64 %r5325, ptr %t5326
  %r5327 = load i64, ptr %t5324
  %r5328 = load i64, ptr %t5326
  %r5329 = icmp slt i64 %r5327, %r5328
  %r5330 = zext i1 %r5329 to i64
  store i64 %r5330, ptr %t5331
  %r5332 = load i64, ptr %t5331
  %r5333 = icmp ne i64 %r5332, 0
  br i1 %r5333, label %L5321, label %L5322
L5321:
  %r5334 = load i64, ptr %t5277
  store i64 %r5334, ptr %t5335
  %r5336 = load i64, ptr %t5335
  %r5337 = load i64, ptr %t5279
  store i64 %r5337, ptr %t5338
  %r5339 = load i64, ptr %t5338
  %r5340 = load i64, ptr %t5278
  store i64 %r5340, ptr %t5341
  %r5342 = load i64, ptr %t5341
  %r5343 = call i64 @rt_vec_copy_elem(i64 %r5339,i64 %r5342)
  store i64 %r5343, ptr %t5344
  %r5345 = load i64, ptr %t5344
  %r5346 = call i64 @rt_vec_push(i64 %r5336,i64 %r5345)
  store i64 %r5346, ptr %t5347
  store i64 1, ptr %t5348
  %r5349 = load i64, ptr %t5319
  %r5350 = load i64, ptr %t5348
  %r5351 = call i64 @rt_wadd(i64 %r5349, i64 %r5350, i64 7)
  store i64 %r5351, ptr %t5352
  %r5353 = load i64, ptr %t5352
  store i64 %r5353, ptr %t5319
  br label %L5320
L5322:
  store i64 0, ptr %t5354
  %r5355 = load i64, ptr %t5354
  ret i64 %r5355
}
define i64 @rt_vec_equal(i64 %a131,i64 %a132) {
entry:
  %t5356 = alloca i64
  %t5357 = alloca i64
  %t5359 = alloca i64
  %t5362 = alloca i64
  %t5364 = alloca i64
  %t5366 = alloca i64
  %t5369 = alloca i64
  %t5371 = alloca i64
  %t5373 = alloca i64
  %t5376 = alloca i64
  %t5378 = alloca i64
  %t5380 = alloca i64
  %t5382 = alloca i64
  %t5385 = alloca i64
  %t5390 = alloca i64
  %t5397 = alloca i64
  %t5393 = alloca i64
  %t5401 = alloca i64
  %t5402 = alloca i64
  %t5406 = alloca i64
  %t5409 = alloca i64
  %t5411 = alloca i64
  %t5412 = alloca i64
  %t5414 = alloca i64
  %t5419 = alloca i64
  %t5421 = alloca i64
  %t5426 = alloca i64
  %t5430 = alloca i64
  %t5433 = alloca i64
  %t5434 = alloca i64
  %t5438 = alloca i64
  %t5441 = alloca i64
  %t5443 = alloca i64
  %t5444 = alloca i64
  %t5448 = alloca i64
  %t5452 = alloca i64
  %t5455 = alloca i64
  %t5457 = alloca i64
  %t5459 = alloca i64
  %t5462 = alloca i64
  %t5463 = alloca i64
  %t5467 = alloca i64
  %t5470 = alloca i64
  %t5472 = alloca i64
  %t5473 = alloca i64
  %t5477 = alloca i64
  %t5481 = alloca i64
  %t5484 = alloca i64
  %t5486 = alloca i64
  %t5488 = alloca i64
  %t5489 = alloca i64
  %t5494 = alloca i64
  %t5502 = alloca i64
  %t5505 = alloca i64
  %t5508 = alloca i64
  %t5509 = alloca i64
  %t5514 = alloca i64
  %t5521 = alloca i64
  %t5517 = alloca i64
  %t5526 = alloca i64
  %t5528 = alloca i64
  %t5533 = alloca i64
  %t5540 = alloca i64
  %t5536 = alloca i64
  %t5497 = alloca i64
  %t5544 = alloca i64
  %t5548 = alloca i64
  %t5550 = alloca i64
  store i64 %a131, ptr %t5356
  store i64 %a132, ptr %t5357
  %r5358 = load i64, ptr %t5356
  store i64 %r5358, ptr %t5359
  %r5360 = load i64, ptr %t5359
  %r5361 = call i64 @rt_vec_obj(i64 %r5360)
  store i64 %r5361, ptr %t5362
  %r5363 = load i64, ptr %t5362
  store i64 %r5363, ptr %t5364
  %r5365 = load i64, ptr %t5357
  store i64 %r5365, ptr %t5366
  %r5367 = load i64, ptr %t5366
  %r5368 = call i64 @rt_vec_obj(i64 %r5367)
  store i64 %r5368, ptr %t5369
  %r5370 = load i64, ptr %t5369
  store i64 %r5370, ptr %t5371
  %r5372 = load i64, ptr %t5364
  store i64 %r5372, ptr %t5373
  %r5374 = load i64, ptr %t5373
  %r5375 = call i64 @rt_peek(i64 %r5374)
  store i64 %r5375, ptr %t5376
  %r5377 = load i64, ptr %t5376
  store i64 %r5377, ptr %t5378
  %r5379 = load i64, ptr %t5378
  store i64 %r5379, ptr %t5380
  %r5381 = load i64, ptr %t5371
  store i64 %r5381, ptr %t5382
  %r5383 = load i64, ptr %t5382
  %r5384 = call i64 @rt_peek(i64 %r5383)
  store i64 %r5384, ptr %t5385
  %r5386 = load i64, ptr %t5380
  %r5387 = load i64, ptr %t5385
  %r5388 = icmp ne i64 %r5386, %r5387
  %r5389 = zext i1 %r5388 to i64
  store i64 %r5389, ptr %t5390
  %r5391 = load i64, ptr %t5390
  %r5392 = icmp ne i64 %r5391, 0
  store i64 zeroinitializer, ptr %t5393
  br i1 %r5392, label %L5394, label %L5396
L5394:
  store i64 0, ptr %t5397
  %r5398 = load i64, ptr %t5397
  ret i64 %r5398
L5399:
  store i64 0, ptr %t5393
  br label %L5396
L5396:
  %r5400 = load i64, ptr %t5364
  store i64 %r5400, ptr %t5401
  store i64 24, ptr %t5402
  %r5403 = load i64, ptr %t5401
  %r5404 = load i64, ptr %t5402
  %r5405 = call i64 @rt_wadd(i64 %r5403, i64 %r5404, i64 7)
  store i64 %r5405, ptr %t5406
  %r5407 = load i64, ptr %t5406
  %r5408 = call i64 @rt_peek(i64 %r5407)
  store i64 %r5408, ptr %t5409
  %r5410 = load i64, ptr %t5409
  store i64 %r5410, ptr %t5411
  store i64 0, ptr %t5412
  %r5413 = load i64, ptr %t5412
  store i64 %r5413, ptr %t5414
  br label %L5415
L5415:
  %r5418 = load i64, ptr %t5414
  store i64 %r5418, ptr %t5419
  %r5420 = load i64, ptr %t5378
  store i64 %r5420, ptr %t5421
  %r5422 = load i64, ptr %t5419
  %r5423 = load i64, ptr %t5421
  %r5424 = icmp slt i64 %r5422, %r5423
  %r5425 = zext i1 %r5424 to i64
  store i64 %r5425, ptr %t5426
  %r5427 = load i64, ptr %t5426
  %r5428 = icmp ne i64 %r5427, 0
  br i1 %r5428, label %L5416, label %L5417
L5416:
  %r5429 = load i64, ptr %t5356
  store i64 %r5429, ptr %t5430
  %r5431 = load i64, ptr %t5430
  %r5432 = call i64 @rt_v_slot(i64 %r5431)
  store i64 %r5432, ptr %t5433
  store i64 16, ptr %t5434
  %r5435 = load i64, ptr %t5433
  %r5436 = load i64, ptr %t5434
  %r5437 = call i64 @rt_wadd(i64 %r5435, i64 %r5436, i64 7)
  store i64 %r5437, ptr %t5438
  %r5439 = load i64, ptr %t5438
  %r5440 = call i64 @rt_peek(i64 %r5439)
  store i64 %r5440, ptr %t5441
  %r5442 = load i64, ptr %t5414
  store i64 %r5442, ptr %t5443
  store i64 8, ptr %t5444
  %r5445 = load i64, ptr %t5443
  %r5446 = load i64, ptr %t5444
  %r5447 = call i64 @rt_wmul(i64 %r5445, i64 %r5446, i64 7)
  store i64 %r5447, ptr %t5448
  %r5449 = load i64, ptr %t5441
  %r5450 = load i64, ptr %t5448
  %r5451 = call i64 @rt_wadd(i64 %r5449, i64 %r5450, i64 7)
  store i64 %r5451, ptr %t5452
  %r5453 = load i64, ptr %t5452
  %r5454 = call i64 @rt_peek(i64 %r5453)
  store i64 %r5454, ptr %t5455
  %r5456 = load i64, ptr %t5455
  store i64 %r5456, ptr %t5457
  %r5458 = load i64, ptr %t5357
  store i64 %r5458, ptr %t5459
  %r5460 = load i64, ptr %t5459
  %r5461 = call i64 @rt_v_slot(i64 %r5460)
  store i64 %r5461, ptr %t5462
  store i64 16, ptr %t5463
  %r5464 = load i64, ptr %t5462
  %r5465 = load i64, ptr %t5463
  %r5466 = call i64 @rt_wadd(i64 %r5464, i64 %r5465, i64 7)
  store i64 %r5466, ptr %t5467
  %r5468 = load i64, ptr %t5467
  %r5469 = call i64 @rt_peek(i64 %r5468)
  store i64 %r5469, ptr %t5470
  %r5471 = load i64, ptr %t5414
  store i64 %r5471, ptr %t5472
  store i64 8, ptr %t5473
  %r5474 = load i64, ptr %t5472
  %r5475 = load i64, ptr %t5473
  %r5476 = call i64 @rt_wmul(i64 %r5474, i64 %r5475, i64 7)
  store i64 %r5476, ptr %t5477
  %r5478 = load i64, ptr %t5470
  %r5479 = load i64, ptr %t5477
  %r5480 = call i64 @rt_wadd(i64 %r5478, i64 %r5479, i64 7)
  store i64 %r5480, ptr %t5481
  %r5482 = load i64, ptr %t5481
  %r5483 = call i64 @rt_peek(i64 %r5482)
  store i64 %r5483, ptr %t5484
  %r5485 = load i64, ptr %t5484
  store i64 %r5485, ptr %t5486
  %r5487 = load i64, ptr %t5411
  store i64 %r5487, ptr %t5488
  store i64 1000000, ptr %t5489
  %r5490 = load i64, ptr %t5488
  %r5491 = load i64, ptr %t5489
  %r5492 = icmp sge i64 %r5490, %r5491
  %r5493 = zext i1 %r5492 to i64
  store i64 %r5493, ptr %t5494
  %r5495 = load i64, ptr %t5494
  %r5496 = icmp ne i64 %r5495, 0
  store i64 zeroinitializer, ptr %t5497
  br i1 %r5496, label %L5498, label %L5499
L5498:
  %r5501 = load i64, ptr %t5457
  store i64 %r5501, ptr %t5502
  %r5503 = load i64, ptr %t5502
  %r5504 = load i64, ptr %t5486
  store i64 %r5504, ptr %t5505
  %r5506 = load i64, ptr %t5505
  %r5507 = call i64 @rt_vec_equal(i64 %r5503,i64 %r5506)
  store i64 %r5507, ptr %t5508
  store i64 0, ptr %t5509
  %r5510 = load i64, ptr %t5508
  %r5511 = load i64, ptr %t5509
  %r5512 = icmp eq i64 %r5510, %r5511
  %r5513 = zext i1 %r5512 to i64
  store i64 %r5513, ptr %t5514
  %r5515 = load i64, ptr %t5514
  %r5516 = icmp ne i64 %r5515, 0
  store i64 zeroinitializer, ptr %t5517
  br i1 %r5516, label %L5518, label %L5520
L5518:
  store i64 0, ptr %t5521
  %r5522 = load i64, ptr %t5521
  ret i64 %r5522
L5523:
  store i64 0, ptr %t5517
  br label %L5520
L5520:
  %r5524 = load i64, ptr %t5517
  store i64 %r5524, ptr %t5497
  br label %L5500
L5499:
  %r5525 = load i64, ptr %t5457
  store i64 %r5525, ptr %t5526
  %r5527 = load i64, ptr %t5486
  store i64 %r5527, ptr %t5528
  %r5529 = load i64, ptr %t5526
  %r5530 = load i64, ptr %t5528
  %r5531 = icmp ne i64 %r5529, %r5530
  %r5532 = zext i1 %r5531 to i64
  store i64 %r5532, ptr %t5533
  %r5534 = load i64, ptr %t5533
  %r5535 = icmp ne i64 %r5534, 0
  store i64 zeroinitializer, ptr %t5536
  br i1 %r5535, label %L5537, label %L5539
L5537:
  store i64 0, ptr %t5540
  %r5541 = load i64, ptr %t5540
  ret i64 %r5541
L5542:
  store i64 0, ptr %t5536
  br label %L5539
L5539:
  %r5543 = load i64, ptr %t5536
  store i64 %r5543, ptr %t5497
  br label %L5500
L5500:
  store i64 1, ptr %t5544
  %r5545 = load i64, ptr %t5414
  %r5546 = load i64, ptr %t5544
  %r5547 = call i64 @rt_wadd(i64 %r5545, i64 %r5546, i64 7)
  store i64 %r5547, ptr %t5548
  %r5549 = load i64, ptr %t5548
  store i64 %r5549, ptr %t5414
  br label %L5415
L5417:
  store i64 1, ptr %t5550
  %r5551 = load i64, ptr %t5550
  ret i64 %r5551
}
define i64 @rt_vec_pop(i64 %a133) {
entry:
  %t5552 = alloca i64
  %t5554 = alloca i64
  %t5557 = alloca i64
  %t5559 = alloca i64
  %t5561 = alloca i64
  %t5564 = alloca i64
  %t5566 = alloca i64
  %t5568 = alloca i64
  %t5569 = alloca i64
  %t5574 = alloca i64
  %t5582 = alloca i64
  %t5584 = alloca i64
  %t5586 = alloca i64
  %t5577 = alloca i64
  %t5588 = alloca i64
  %t5591 = alloca i64
  %t5592 = alloca i64
  %t5596 = alloca i64
  %t5599 = alloca i64
  %t5601 = alloca i64
  %t5602 = alloca i64
  %t5606 = alloca i64
  %t5609 = alloca i64
  %t5611 = alloca i64
  %t5612 = alloca i64
  %t5616 = alloca i64
  %t5617 = alloca i64
  %t5621 = alloca i64
  %t5625 = alloca i64
  %t5628 = alloca i64
  store i64 %a133, ptr %t5552
  %r5553 = load i64, ptr %t5552
  store i64 %r5553, ptr %t5554
  %r5555 = load i64, ptr %t5554
  %r5556 = call i64 @rt_vec_obj(i64 %r5555)
  store i64 %r5556, ptr %t5557
  %r5558 = load i64, ptr %t5557
  store i64 %r5558, ptr %t5559
  %r5560 = load i64, ptr %t5559
  store i64 %r5560, ptr %t5561
  %r5562 = load i64, ptr %t5561
  %r5563 = call i64 @rt_peek(i64 %r5562)
  store i64 %r5563, ptr %t5564
  %r5565 = load i64, ptr %t5564
  store i64 %r5565, ptr %t5566
  %r5567 = load i64, ptr %t5566
  store i64 %r5567, ptr %t5568
  store i64 0, ptr %t5569
  %r5570 = load i64, ptr %t5568
  %r5571 = load i64, ptr %t5569
  %r5572 = icmp sle i64 %r5570, %r5571
  %r5573 = zext i1 %r5572 to i64
  store i64 %r5573, ptr %t5574
  %r5575 = load i64, ptr %t5574
  %r5576 = icmp ne i64 %r5575, 0
  store i64 zeroinitializer, ptr %t5577
  br i1 %r5576, label %L5578, label %L5580
L5578:
  %r5581 = call i64 @rt_m_prefix()
  store i64 %r5581, ptr %t5582
  %r5583 = call i64 @rt_m_pop()
  store i64 %r5583, ptr %t5584
  %r5585 = call i64 @rt_die()
  store i64 %r5585, ptr %t5586
  store i64 0, ptr %t5577
  br label %L5580
L5580:
  %r5587 = load i64, ptr %t5559
  store i64 %r5587, ptr %t5588
  %r5589 = load i64, ptr %t5588
  %r5590 = load i64, ptr %t5566
  store i64 %r5590, ptr %t5591
  store i64 1, ptr %t5592
  %r5593 = load i64, ptr %t5591
  %r5594 = load i64, ptr %t5592
  %r5595 = call i64 @rt_wsub(i64 %r5593, i64 %r5594, i64 7)
  store i64 %r5595, ptr %t5596
  %r5597 = load i64, ptr %t5596
  %r5598 = call i64 @rt_poke(i64 %r5589,i64 %r5597)
  store i64 %r5598, ptr %t5599
  %r5600 = load i64, ptr %t5559
  store i64 %r5600, ptr %t5601
  store i64 16, ptr %t5602
  %r5603 = load i64, ptr %t5601
  %r5604 = load i64, ptr %t5602
  %r5605 = call i64 @rt_wadd(i64 %r5603, i64 %r5604, i64 7)
  store i64 %r5605, ptr %t5606
  %r5607 = load i64, ptr %t5606
  %r5608 = call i64 @rt_peek(i64 %r5607)
  store i64 %r5608, ptr %t5609
  %r5610 = load i64, ptr %t5566
  store i64 %r5610, ptr %t5611
  store i64 1, ptr %t5612
  %r5613 = load i64, ptr %t5611
  %r5614 = load i64, ptr %t5612
  %r5615 = call i64 @rt_wsub(i64 %r5613, i64 %r5614, i64 7)
  store i64 %r5615, ptr %t5616
  store i64 8, ptr %t5617
  %r5618 = load i64, ptr %t5616
  %r5619 = load i64, ptr %t5617
  %r5620 = call i64 @rt_wmul(i64 %r5618, i64 %r5619, i64 7)
  store i64 %r5620, ptr %t5621
  %r5622 = load i64, ptr %t5609
  %r5623 = load i64, ptr %t5621
  %r5624 = call i64 @rt_wadd(i64 %r5622, i64 %r5623, i64 7)
  store i64 %r5624, ptr %t5625
  %r5626 = load i64, ptr %t5625
  %r5627 = call i64 @rt_peek(i64 %r5626)
  store i64 %r5627, ptr %t5628
  %r5629 = load i64, ptr %t5628
  ret i64 %r5629
}
define i64 @rt_continuation(i64 %a134) {
entry:
  %t5630 = alloca i64
  %t5632 = alloca i64
  %t5633 = alloca i64
  %t5638 = alloca i64
  %t5640 = alloca i64
  %t5646 = alloca i64
  %t5647 = alloca i64
  %t5652 = alloca i64
  store i64 %a134, ptr %t5630
  %r5631 = load i64, ptr %t5630
  store i64 %r5631, ptr %t5632
  store i64 128, ptr %t5633
  %r5634 = load i64, ptr %t5632
  %r5635 = load i64, ptr %t5633
  %r5636 = icmp sge i64 %r5634, %r5635
  %r5637 = zext i1 %r5636 to i64
  store i64 %r5637, ptr %t5638
  %r5639 = load i64, ptr %t5638
  store i64 %r5639, ptr %t5640
  %r5641 = load i64, ptr %t5640
  %r5642 = icmp ne i64 %r5641, 0
  br i1 %r5642, label %L5643, label %L5644
L5643:
  %r5645 = load i64, ptr %t5630
  store i64 %r5645, ptr %t5646
  store i64 192, ptr %t5647
  %r5648 = load i64, ptr %t5646
  %r5649 = load i64, ptr %t5647
  %r5650 = icmp slt i64 %r5648, %r5649
  %r5651 = zext i1 %r5650 to i64
  store i64 %r5651, ptr %t5652
  %r5653 = load i64, ptr %t5652
  store i64 %r5653, ptr %t5640
  br label %L5644
L5644:
  %r5654 = load i64, ptr %t5640
  ret i64 %r5654
}
define i64 @rt_str_slice(i64 %a135,i64 %a136,i64 %a137) {
entry:
  %t5655 = alloca i64
  %t5656 = alloca i64
  %t5657 = alloca i64
  %t5659 = alloca i64
  %t5662 = alloca i64
  %t5665 = alloca i64
  %t5667 = alloca i64
  %t5669 = alloca i64
  %t5670 = alloca i64
  %t5675 = alloca i64
  %t5677 = alloca i64
  %t5683 = alloca i64
  %t5685 = alloca i64
  %t5690 = alloca i64
  %t5693 = alloca i64
  %t5699 = alloca i64
  %t5701 = alloca i64
  %t5706 = alloca i64
  %t5715 = alloca i64
  %t5717 = alloca i64
  %t5719 = alloca i64
  %t5710 = alloca i64
  %t5721 = alloca i64
  %t5724 = alloca i64
  %t5725 = alloca i64
  %t5729 = alloca i64
  %t5732 = alloca i64
  %t5734 = alloca i64
  %t5735 = alloca i64
  %t5737 = alloca i64
  %t5739 = alloca i64
  %t5741 = alloca i64
  %t5746 = alloca i64
  %t5754 = alloca i64
  %t5756 = alloca i64
  %t5760 = alloca i64
  %t5763 = alloca i64
  %t5766 = alloca i64
  %t5773 = alloca i64
  %t5769 = alloca i64
  %t5749 = alloca i64
  %t5777 = alloca i64
  %t5779 = alloca i64
  %t5784 = alloca i64
  %t5792 = alloca i64
  %t5794 = alloca i64
  %t5798 = alloca i64
  %t5801 = alloca i64
  %t5804 = alloca i64
  %t5811 = alloca i64
  %t5807 = alloca i64
  %t5787 = alloca i64
  %t5815 = alloca i64
  %t5823 = alloca i64
  %t5825 = alloca i64
  %t5827 = alloca i64
  %t5818 = alloca i64
  %t5829 = alloca i64
  %t5831 = alloca i64
  %t5833 = alloca i64
  %t5835 = alloca i64
  %t5840 = alloca i64
  %t5848 = alloca i64
  %t5851 = alloca i64
  %t5853 = alloca i64
  %t5855 = alloca i64
  %t5858 = alloca i64
  %t5860 = alloca i64
  %t5864 = alloca i64
  %t5867 = alloca i64
  %t5869 = alloca i64
  %t5870 = alloca i64
  %t5874 = alloca i64
  %t5877 = alloca i64
  %t5880 = alloca i64
  %t5883 = alloca i64
  %t5884 = alloca i64
  %t5888 = alloca i64
  %t5891 = alloca i64
  %t5893 = alloca i64
  %t5897 = alloca i64
  %t5900 = alloca i64
  %t5902 = alloca i64
  %t5906 = alloca i64
  %t5912 = alloca i64
  %t5914 = alloca i64
  %t5917 = alloca i64
  %t5919 = alloca i64
  %t5923 = alloca i64
  %t5926 = alloca i64
  %t5843 = alloca i64
  %t5928 = alloca i64
  store i64 %a135, ptr %t5655
  store i64 %a136, ptr %t5656
  store i64 %a137, ptr %t5657
  %r5658 = load i64, ptr %t5655
  store i64 %r5658, ptr %t5659
  %r5660 = load i64, ptr %t5659
  %r5661 = call i64 @rt_sv_obj(i64 %r5660)
  store i64 %r5661, ptr %t5662
  %r5663 = load i64, ptr %t5662
  %r5664 = call i64 @rt_peek(i64 %r5663)
  store i64 %r5664, ptr %t5665
  %r5666 = load i64, ptr %t5665
  store i64 %r5666, ptr %t5667
  %r5668 = load i64, ptr %t5656
  store i64 %r5668, ptr %t5669
  store i64 0, ptr %t5670
  %r5671 = load i64, ptr %t5669
  %r5672 = load i64, ptr %t5670
  %r5673 = icmp slt i64 %r5671, %r5672
  %r5674 = zext i1 %r5673 to i64
  store i64 %r5674, ptr %t5675
  %r5676 = load i64, ptr %t5675
  store i64 %r5676, ptr %t5677
  %r5678 = load i64, ptr %t5677
  %r5679 = icmp ne i64 %r5678, 0
  br i1 %r5679, label %L5681, label %L5680
L5680:
  %r5682 = load i64, ptr %t5657
  store i64 %r5682, ptr %t5683
  %r5684 = load i64, ptr %t5656
  store i64 %r5684, ptr %t5685
  %r5686 = load i64, ptr %t5683
  %r5687 = load i64, ptr %t5685
  %r5688 = icmp slt i64 %r5686, %r5687
  %r5689 = zext i1 %r5688 to i64
  store i64 %r5689, ptr %t5690
  %r5691 = load i64, ptr %t5690
  store i64 %r5691, ptr %t5677
  br label %L5681
L5681:
  %r5692 = load i64, ptr %t5677
  store i64 %r5692, ptr %t5693
  %r5694 = load i64, ptr %t5693
  %r5695 = icmp ne i64 %r5694, 0
  br i1 %r5695, label %L5697, label %L5696
L5696:
  %r5698 = load i64, ptr %t5657
  store i64 %r5698, ptr %t5699
  %r5700 = load i64, ptr %t5667
  store i64 %r5700, ptr %t5701
  %r5702 = load i64, ptr %t5699
  %r5703 = load i64, ptr %t5701
  %r5704 = icmp sgt i64 %r5702, %r5703
  %r5705 = zext i1 %r5704 to i64
  store i64 %r5705, ptr %t5706
  %r5707 = load i64, ptr %t5706
  store i64 %r5707, ptr %t5693
  br label %L5697
L5697:
  %r5708 = load i64, ptr %t5693
  %r5709 = icmp ne i64 %r5708, 0
  store i64 zeroinitializer, ptr %t5710
  br i1 %r5709, label %L5711, label %L5713
L5711:
  %r5714 = call i64 @rt_m_prefix()
  store i64 %r5714, ptr %t5715
  %r5716 = call i64 @rt_m_slice()
  store i64 %r5716, ptr %t5717
  %r5718 = call i64 @rt_die()
  store i64 %r5718, ptr %t5719
  store i64 0, ptr %t5710
  br label %L5713
L5713:
  %r5720 = load i64, ptr %t5655
  store i64 %r5720, ptr %t5721
  %r5722 = load i64, ptr %t5721
  %r5723 = call i64 @rt_sv_obj(i64 %r5722)
  store i64 %r5723, ptr %t5724
  store i64 16, ptr %t5725
  %r5726 = load i64, ptr %t5724
  %r5727 = load i64, ptr %t5725
  %r5728 = call i64 @rt_wadd(i64 %r5726, i64 %r5727, i64 7)
  store i64 %r5728, ptr %t5729
  %r5730 = load i64, ptr %t5729
  %r5731 = call i64 @rt_peek(i64 %r5730)
  store i64 %r5731, ptr %t5732
  %r5733 = load i64, ptr %t5732
  store i64 %r5733, ptr %t5734
  store i64 0, ptr %t5735
  %r5736 = load i64, ptr %t5735
  store i64 %r5736, ptr %t5737
  %r5738 = load i64, ptr %t5656
  store i64 %r5738, ptr %t5739
  %r5740 = load i64, ptr %t5667
  store i64 %r5740, ptr %t5741
  %r5742 = load i64, ptr %t5739
  %r5743 = load i64, ptr %t5741
  %r5744 = icmp slt i64 %r5742, %r5743
  %r5745 = zext i1 %r5744 to i64
  store i64 %r5745, ptr %t5746
  %r5747 = load i64, ptr %t5746
  %r5748 = icmp ne i64 %r5747, 0
  store i64 zeroinitializer, ptr %t5749
  br i1 %r5748, label %L5750, label %L5752
L5750:
  %r5753 = load i64, ptr %t5734
  store i64 %r5753, ptr %t5754
  %r5755 = load i64, ptr %t5656
  store i64 %r5755, ptr %t5756
  %r5757 = load i64, ptr %t5754
  %r5758 = load i64, ptr %t5756
  %r5759 = call i64 @rt_wadd(i64 %r5757, i64 %r5758, i64 7)
  store i64 %r5759, ptr %t5760
  %r5761 = load i64, ptr %t5760
  %r5762 = call i64 @rt_peek8(i64 %r5761)
  store i64 %r5762, ptr %t5763
  %r5764 = load i64, ptr %t5763
  %r5765 = call i64 @rt_continuation(i64 %r5764)
  store i64 %r5765, ptr %t5766
  %r5767 = load i64, ptr %t5766
  %r5768 = icmp ne i64 %r5767, 0
  store i64 zeroinitializer, ptr %t5769
  br i1 %r5768, label %L5770, label %L5772
L5770:
  store i64 1, ptr %t5773
  %r5774 = load i64, ptr %t5773
  store i64 %r5774, ptr %t5737
  store i64 0, ptr %t5769
  br label %L5772
L5772:
  %r5775 = load i64, ptr %t5769
  store i64 %r5775, ptr %t5749
  br label %L5752
L5752:
  %r5776 = load i64, ptr %t5657
  store i64 %r5776, ptr %t5777
  %r5778 = load i64, ptr %t5667
  store i64 %r5778, ptr %t5779
  %r5780 = load i64, ptr %t5777
  %r5781 = load i64, ptr %t5779
  %r5782 = icmp slt i64 %r5780, %r5781
  %r5783 = zext i1 %r5782 to i64
  store i64 %r5783, ptr %t5784
  %r5785 = load i64, ptr %t5784
  %r5786 = icmp ne i64 %r5785, 0
  store i64 zeroinitializer, ptr %t5787
  br i1 %r5786, label %L5788, label %L5790
L5788:
  %r5791 = load i64, ptr %t5734
  store i64 %r5791, ptr %t5792
  %r5793 = load i64, ptr %t5657
  store i64 %r5793, ptr %t5794
  %r5795 = load i64, ptr %t5792
  %r5796 = load i64, ptr %t5794
  %r5797 = call i64 @rt_wadd(i64 %r5795, i64 %r5796, i64 7)
  store i64 %r5797, ptr %t5798
  %r5799 = load i64, ptr %t5798
  %r5800 = call i64 @rt_peek8(i64 %r5799)
  store i64 %r5800, ptr %t5801
  %r5802 = load i64, ptr %t5801
  %r5803 = call i64 @rt_continuation(i64 %r5802)
  store i64 %r5803, ptr %t5804
  %r5805 = load i64, ptr %t5804
  %r5806 = icmp ne i64 %r5805, 0
  store i64 zeroinitializer, ptr %t5807
  br i1 %r5806, label %L5808, label %L5810
L5808:
  store i64 1, ptr %t5811
  %r5812 = load i64, ptr %t5811
  store i64 %r5812, ptr %t5737
  store i64 0, ptr %t5807
  br label %L5810
L5810:
  %r5813 = load i64, ptr %t5807
  store i64 %r5813, ptr %t5787
  br label %L5790
L5790:
  %r5814 = load i64, ptr %t5737
  store i64 %r5814, ptr %t5815
  %r5816 = load i64, ptr %t5815
  %r5817 = icmp ne i64 %r5816, 0
  store i64 zeroinitializer, ptr %t5818
  br i1 %r5817, label %L5819, label %L5821
L5819:
  %r5822 = call i64 @rt_m_prefix()
  store i64 %r5822, ptr %t5823
  %r5824 = call i64 @rt_m_utf8()
  store i64 %r5824, ptr %t5825
  %r5826 = call i64 @rt_die()
  store i64 %r5826, ptr %t5827
  store i64 0, ptr %t5818
  br label %L5821
L5821:
  %r5828 = call i64 @rt_str_new()
  store i64 %r5828, ptr %t5829
  %r5830 = load i64, ptr %t5829
  store i64 %r5830, ptr %t5831
  %r5832 = load i64, ptr %t5657
  store i64 %r5832, ptr %t5833
  %r5834 = load i64, ptr %t5656
  store i64 %r5834, ptr %t5835
  %r5836 = load i64, ptr %t5833
  %r5837 = load i64, ptr %t5835
  %r5838 = icmp sgt i64 %r5836, %r5837
  %r5839 = zext i1 %r5838 to i64
  store i64 %r5839, ptr %t5840
  %r5841 = load i64, ptr %t5840
  %r5842 = icmp ne i64 %r5841, 0
  store i64 zeroinitializer, ptr %t5843
  br i1 %r5842, label %L5844, label %L5846
L5844:
  %r5847 = load i64, ptr %t5831
  store i64 %r5847, ptr %t5848
  %r5849 = load i64, ptr %t5848
  %r5850 = call i64 @rt_sv_obj(i64 %r5849)
  store i64 %r5850, ptr %t5851
  %r5852 = load i64, ptr %t5851
  store i64 %r5852, ptr %t5853
  %r5854 = load i64, ptr %t5853
  store i64 %r5854, ptr %t5855
  %r5856 = load i64, ptr %t5855
  %r5857 = load i64, ptr %t5657
  store i64 %r5857, ptr %t5858
  %r5859 = load i64, ptr %t5656
  store i64 %r5859, ptr %t5860
  %r5861 = load i64, ptr %t5858
  %r5862 = load i64, ptr %t5860
  %r5863 = call i64 @rt_wsub(i64 %r5861, i64 %r5862, i64 7)
  store i64 %r5863, ptr %t5864
  %r5865 = load i64, ptr %t5864
  %r5866 = call i64 @rt_s_reserve(i64 %r5856,i64 %r5865)
  store i64 %r5866, ptr %t5867
  %r5868 = load i64, ptr %t5853
  store i64 %r5868, ptr %t5869
  store i64 16, ptr %t5870
  %r5871 = load i64, ptr %t5869
  %r5872 = load i64, ptr %t5870
  %r5873 = call i64 @rt_wadd(i64 %r5871, i64 %r5872, i64 7)
  store i64 %r5873, ptr %t5874
  %r5875 = load i64, ptr %t5874
  %r5876 = call i64 @rt_peek(i64 %r5875)
  store i64 %r5876, ptr %t5877
  %r5878 = load i64, ptr %t5877
  %r5879 = load i64, ptr %t5655
  store i64 %r5879, ptr %t5880
  %r5881 = load i64, ptr %t5880
  %r5882 = call i64 @rt_sv_obj(i64 %r5881)
  store i64 %r5882, ptr %t5883
  store i64 16, ptr %t5884
  %r5885 = load i64, ptr %t5883
  %r5886 = load i64, ptr %t5884
  %r5887 = call i64 @rt_wadd(i64 %r5885, i64 %r5886, i64 7)
  store i64 %r5887, ptr %t5888
  %r5889 = load i64, ptr %t5888
  %r5890 = call i64 @rt_peek(i64 %r5889)
  store i64 %r5890, ptr %t5891
  %r5892 = load i64, ptr %t5656
  store i64 %r5892, ptr %t5893
  %r5894 = load i64, ptr %t5891
  %r5895 = load i64, ptr %t5893
  %r5896 = call i64 @rt_wadd(i64 %r5894, i64 %r5895, i64 7)
  store i64 %r5896, ptr %t5897
  %r5898 = load i64, ptr %t5897
  %r5899 = load i64, ptr %t5657
  store i64 %r5899, ptr %t5900
  %r5901 = load i64, ptr %t5656
  store i64 %r5901, ptr %t5902
  %r5903 = load i64, ptr %t5900
  %r5904 = load i64, ptr %t5902
  %r5905 = call i64 @rt_wsub(i64 %r5903, i64 %r5904, i64 7)
  store i64 %r5905, ptr %t5906
  %r5907 = load i64, ptr %t5906
  %r5908 = load i64, ptr %t5877
  %r5909 = load i64, ptr %t5897
  %r5910 = load i64, ptr %t5906
  %r5911 = call i64 @memcpy(i64 %r5908, i64 %r5909, i64 %r5910)
  store i64 %r5911, ptr %t5912
  %r5913 = load i64, ptr %t5853
  store i64 %r5913, ptr %t5914
  %r5915 = load i64, ptr %t5914
  %r5916 = load i64, ptr %t5657
  store i64 %r5916, ptr %t5917
  %r5918 = load i64, ptr %t5656
  store i64 %r5918, ptr %t5919
  %r5920 = load i64, ptr %t5917
  %r5921 = load i64, ptr %t5919
  %r5922 = call i64 @rt_wsub(i64 %r5920, i64 %r5921, i64 7)
  store i64 %r5922, ptr %t5923
  %r5924 = load i64, ptr %t5923
  %r5925 = call i64 @rt_poke(i64 %r5915,i64 %r5924)
  store i64 %r5925, ptr %t5926
  store i64 0, ptr %t5843
  br label %L5846
L5846:
  %r5927 = load i64, ptr %t5831
  store i64 %r5927, ptr %t5928
  %r5929 = load i64, ptr %t5928
  ret i64 %r5929
}
define i64 @rt_vec_slice(i64 %a138,i64 %a139,i64 %a140) {
entry:
  %t5930 = alloca i64
  %t5931 = alloca i64
  %t5932 = alloca i64
  %t5934 = alloca i64
  %t5937 = alloca i64
  %t5940 = alloca i64
  %t5942 = alloca i64
  %t5944 = alloca i64
  %t5945 = alloca i64
  %t5950 = alloca i64
  %t5952 = alloca i64
  %t5958 = alloca i64
  %t5960 = alloca i64
  %t5965 = alloca i64
  %t5968 = alloca i64
  %t5974 = alloca i64
  %t5976 = alloca i64
  %t5981 = alloca i64
  %t5990 = alloca i64
  %t5992 = alloca i64
  %t5994 = alloca i64
  %t5985 = alloca i64
  %t5996 = alloca i64
  %t5999 = alloca i64
  %t6000 = alloca i64
  %t6004 = alloca i64
  %t6007 = alloca i64
  %t6009 = alloca i64
  %t6011 = alloca i64
  %t6013 = alloca i64
  %t6015 = alloca i64
  %t6018 = alloca i64
  %t6019 = alloca i64
  %t6023 = alloca i64
  %t6026 = alloca i64
  %t6029 = alloca i64
  %t6031 = alloca i64
  %t6033 = alloca i64
  %t6038 = alloca i64
  %t6046 = alloca i64
  %t6048 = alloca i64
  %t6052 = alloca i64
  %t6054 = alloca i64
  %t6055 = alloca i64
  %t6059 = alloca i64
  %t6064 = alloca i64
  %t6072 = alloca i64
  %t6067 = alloca i64
  %t6074 = alloca i64
  %t6076 = alloca i64
  %t6080 = alloca i64
  %t6081 = alloca i64
  %t6085 = alloca i64
  %t6089 = alloca i64
  %t6091 = alloca i64
  %t6093 = alloca i64
  %t6094 = alloca i64
  %t6099 = alloca i64
  %t6107 = alloca i64
  %t6102 = alloca i64
  %t6109 = alloca i64
  %t6112 = alloca i64
  %t6113 = alloca i64
  %t6117 = alloca i64
  %t6120 = alloca i64
  %t6123 = alloca i64
  %t6125 = alloca i64
  %t6128 = alloca i64
  %t6129 = alloca i64
  %t6133 = alloca i64
  %t6136 = alloca i64
  %t6138 = alloca i64
  %t6142 = alloca i64
  %t6145 = alloca i64
  %t6147 = alloca i64
  %t6149 = alloca i64
  %t6154 = alloca i64
  %t6156 = alloca i64
  %t6161 = alloca i64
  %t6165 = alloca i64
  %t6168 = alloca i64
  %t6171 = alloca i64
  %t6172 = alloca i64
  %t6176 = alloca i64
  %t6179 = alloca i64
  %t6181 = alloca i64
  %t6182 = alloca i64
  %t6186 = alloca i64
  %t6190 = alloca i64
  %t6193 = alloca i64
  %t6196 = alloca i64
  %t6198 = alloca i64
  %t6200 = alloca i64
  %t6202 = alloca i64
  %t6204 = alloca i64
  %t6208 = alloca i64
  %t6209 = alloca i64
  %t6213 = alloca i64
  %t6217 = alloca i64
  %t6220 = alloca i64
  %t6223 = alloca i64
  %t6225 = alloca i64
  %t6228 = alloca i64
  %t6231 = alloca i64
  %t6233 = alloca i64
  %t6237 = alloca i64
  %t6238 = alloca i64
  %t6242 = alloca i64
  %t6245 = alloca i64
  %t6246 = alloca i64
  %t6250 = alloca i64
  %t6041 = alloca i64
  %t6253 = alloca i64
  store i64 %a138, ptr %t5930
  store i64 %a139, ptr %t5931
  store i64 %a140, ptr %t5932
  %r5933 = load i64, ptr %t5930
  store i64 %r5933, ptr %t5934
  %r5935 = load i64, ptr %t5934
  %r5936 = call i64 @rt_vec_obj(i64 %r5935)
  store i64 %r5936, ptr %t5937
  %r5938 = load i64, ptr %t5937
  %r5939 = call i64 @rt_peek(i64 %r5938)
  store i64 %r5939, ptr %t5940
  %r5941 = load i64, ptr %t5940
  store i64 %r5941, ptr %t5942
  %r5943 = load i64, ptr %t5931
  store i64 %r5943, ptr %t5944
  store i64 0, ptr %t5945
  %r5946 = load i64, ptr %t5944
  %r5947 = load i64, ptr %t5945
  %r5948 = icmp slt i64 %r5946, %r5947
  %r5949 = zext i1 %r5948 to i64
  store i64 %r5949, ptr %t5950
  %r5951 = load i64, ptr %t5950
  store i64 %r5951, ptr %t5952
  %r5953 = load i64, ptr %t5952
  %r5954 = icmp ne i64 %r5953, 0
  br i1 %r5954, label %L5956, label %L5955
L5955:
  %r5957 = load i64, ptr %t5932
  store i64 %r5957, ptr %t5958
  %r5959 = load i64, ptr %t5931
  store i64 %r5959, ptr %t5960
  %r5961 = load i64, ptr %t5958
  %r5962 = load i64, ptr %t5960
  %r5963 = icmp slt i64 %r5961, %r5962
  %r5964 = zext i1 %r5963 to i64
  store i64 %r5964, ptr %t5965
  %r5966 = load i64, ptr %t5965
  store i64 %r5966, ptr %t5952
  br label %L5956
L5956:
  %r5967 = load i64, ptr %t5952
  store i64 %r5967, ptr %t5968
  %r5969 = load i64, ptr %t5968
  %r5970 = icmp ne i64 %r5969, 0
  br i1 %r5970, label %L5972, label %L5971
L5971:
  %r5973 = load i64, ptr %t5932
  store i64 %r5973, ptr %t5974
  %r5975 = load i64, ptr %t5942
  store i64 %r5975, ptr %t5976
  %r5977 = load i64, ptr %t5974
  %r5978 = load i64, ptr %t5976
  %r5979 = icmp sgt i64 %r5977, %r5978
  %r5980 = zext i1 %r5979 to i64
  store i64 %r5980, ptr %t5981
  %r5982 = load i64, ptr %t5981
  store i64 %r5982, ptr %t5968
  br label %L5972
L5972:
  %r5983 = load i64, ptr %t5968
  %r5984 = icmp ne i64 %r5983, 0
  store i64 zeroinitializer, ptr %t5985
  br i1 %r5984, label %L5986, label %L5988
L5986:
  %r5989 = call i64 @rt_m_prefix()
  store i64 %r5989, ptr %t5990
  %r5991 = call i64 @rt_m_slice()
  store i64 %r5991, ptr %t5992
  %r5993 = call i64 @rt_die()
  store i64 %r5993, ptr %t5994
  store i64 0, ptr %t5985
  br label %L5988
L5988:
  %r5995 = load i64, ptr %t5930
  store i64 %r5995, ptr %t5996
  %r5997 = load i64, ptr %t5996
  %r5998 = call i64 @rt_v_slot(i64 %r5997)
  store i64 %r5998, ptr %t5999
  store i64 24, ptr %t6000
  %r6001 = load i64, ptr %t5999
  %r6002 = load i64, ptr %t6000
  %r6003 = call i64 @rt_wadd(i64 %r6001, i64 %r6002, i64 7)
  store i64 %r6003, ptr %t6004
  %r6005 = load i64, ptr %t6004
  %r6006 = call i64 @rt_peek(i64 %r6005)
  store i64 %r6006, ptr %t6007
  %r6008 = load i64, ptr %t6007
  store i64 %r6008, ptr %t6009
  %r6010 = call i64 @rt_vec_new()
  store i64 %r6010, ptr %t6011
  %r6012 = load i64, ptr %t6011
  store i64 %r6012, ptr %t6013
  %r6014 = load i64, ptr %t6013
  store i64 %r6014, ptr %t6015
  %r6016 = load i64, ptr %t6015
  %r6017 = call i64 @rt_v_slot(i64 %r6016)
  store i64 %r6017, ptr %t6018
  store i64 24, ptr %t6019
  %r6020 = load i64, ptr %t6018
  %r6021 = load i64, ptr %t6019
  %r6022 = call i64 @rt_wadd(i64 %r6020, i64 %r6021, i64 7)
  store i64 %r6022, ptr %t6023
  %r6024 = load i64, ptr %t6023
  %r6025 = load i64, ptr %t6009
  store i64 %r6025, ptr %t6026
  %r6027 = load i64, ptr %t6026
  %r6028 = call i64 @rt_poke(i64 %r6024,i64 %r6027)
  store i64 %r6028, ptr %t6029
  %r6030 = load i64, ptr %t5932
  store i64 %r6030, ptr %t6031
  %r6032 = load i64, ptr %t5931
  store i64 %r6032, ptr %t6033
  %r6034 = load i64, ptr %t6031
  %r6035 = load i64, ptr %t6033
  %r6036 = icmp sgt i64 %r6034, %r6035
  %r6037 = zext i1 %r6036 to i64
  store i64 %r6037, ptr %t6038
  %r6039 = load i64, ptr %t6038
  %r6040 = icmp ne i64 %r6039, 0
  store i64 zeroinitializer, ptr %t6041
  br i1 %r6040, label %L6042, label %L6044
L6042:
  %r6045 = load i64, ptr %t5932
  store i64 %r6045, ptr %t6046
  %r6047 = load i64, ptr %t5931
  store i64 %r6047, ptr %t6048
  %r6049 = load i64, ptr %t6046
  %r6050 = load i64, ptr %t6048
  %r6051 = call i64 @rt_wsub(i64 %r6049, i64 %r6050, i64 7)
  store i64 %r6051, ptr %t6052
  %r6053 = call i64 @rt_max_word()
  store i64 %r6053, ptr %t6054
  store i64 8, ptr %t6055
  %r6056 = load i64, ptr %t6054
  %r6057 = load i64, ptr %t6055
  %r6058 = call i64 @rt_wquotient(i64 %r6056, i64 %r6057, i64 7)
  store i64 %r6058, ptr %t6059
  %r6060 = load i64, ptr %t6052
  %r6061 = load i64, ptr %t6059
  %r6062 = icmp sgt i64 %r6060, %r6061
  %r6063 = zext i1 %r6062 to i64
  store i64 %r6063, ptr %t6064
  %r6065 = load i64, ptr %t6064
  %r6066 = icmp ne i64 %r6065, 0
  store i64 zeroinitializer, ptr %t6067
  br i1 %r6066, label %L6068, label %L6070
L6068:
  %r6071 = call i64 @rt_sv_fail()
  store i64 %r6071, ptr %t6072
  store i64 0, ptr %t6067
  br label %L6070
L6070:
  %r6073 = load i64, ptr %t5932
  store i64 %r6073, ptr %t6074
  %r6075 = load i64, ptr %t5931
  store i64 %r6075, ptr %t6076
  %r6077 = load i64, ptr %t6074
  %r6078 = load i64, ptr %t6076
  %r6079 = call i64 @rt_wsub(i64 %r6077, i64 %r6078, i64 7)
  store i64 %r6079, ptr %t6080
  store i64 8, ptr %t6081
  %r6082 = load i64, ptr %t6080
  %r6083 = load i64, ptr %t6081
  %r6084 = call i64 @rt_wmul(i64 %r6082, i64 %r6083, i64 7)
  store i64 %r6084, ptr %t6085
  %r6086 = load i64, ptr %t6085
  %r6087 = load i64, ptr %t6085
  %r6088 = call i64 @malloc(i64 %r6087)
  store i64 %r6088, ptr %t6089
  %r6090 = load i64, ptr %t6089
  store i64 %r6090, ptr %t6091
  %r6092 = load i64, ptr %t6091
  store i64 %r6092, ptr %t6093
  store i64 0, ptr %t6094
  %r6095 = load i64, ptr %t6093
  %r6096 = load i64, ptr %t6094
  %r6097 = icmp eq i64 %r6095, %r6096
  %r6098 = zext i1 %r6097 to i64
  store i64 %r6098, ptr %t6099
  %r6100 = load i64, ptr %t6099
  %r6101 = icmp ne i64 %r6100, 0
  store i64 zeroinitializer, ptr %t6102
  br i1 %r6101, label %L6103, label %L6105
L6103:
  %r6106 = call i64 @rt_sv_fail()
  store i64 %r6106, ptr %t6107
  store i64 0, ptr %t6102
  br label %L6105
L6105:
  %r6108 = load i64, ptr %t6013
  store i64 %r6108, ptr %t6109
  %r6110 = load i64, ptr %t6109
  %r6111 = call i64 @rt_v_slot(i64 %r6110)
  store i64 %r6111, ptr %t6112
  store i64 16, ptr %t6113
  %r6114 = load i64, ptr %t6112
  %r6115 = load i64, ptr %t6113
  %r6116 = call i64 @rt_wadd(i64 %r6114, i64 %r6115, i64 7)
  store i64 %r6116, ptr %t6117
  %r6118 = load i64, ptr %t6117
  %r6119 = load i64, ptr %t6091
  store i64 %r6119, ptr %t6120
  %r6121 = load i64, ptr %t6120
  %r6122 = call i64 @rt_poke(i64 %r6118,i64 %r6121)
  store i64 %r6122, ptr %t6123
  %r6124 = load i64, ptr %t6013
  store i64 %r6124, ptr %t6125
  %r6126 = load i64, ptr %t6125
  %r6127 = call i64 @rt_v_slot(i64 %r6126)
  store i64 %r6127, ptr %t6128
  store i64 8, ptr %t6129
  %r6130 = load i64, ptr %t6128
  %r6131 = load i64, ptr %t6129
  %r6132 = call i64 @rt_wadd(i64 %r6130, i64 %r6131, i64 7)
  store i64 %r6132, ptr %t6133
  %r6134 = load i64, ptr %t6133
  %r6135 = load i64, ptr %t5932
  store i64 %r6135, ptr %t6136
  %r6137 = load i64, ptr %t5931
  store i64 %r6137, ptr %t6138
  %r6139 = load i64, ptr %t6136
  %r6140 = load i64, ptr %t6138
  %r6141 = call i64 @rt_wsub(i64 %r6139, i64 %r6140, i64 7)
  store i64 %r6141, ptr %t6142
  %r6143 = load i64, ptr %t6142
  %r6144 = call i64 @rt_poke(i64 %r6134,i64 %r6143)
  store i64 %r6144, ptr %t6145
  %r6146 = load i64, ptr %t5931
  store i64 %r6146, ptr %t6147
  %r6148 = load i64, ptr %t6147
  store i64 %r6148, ptr %t6149
  br label %L6150
L6150:
  %r6153 = load i64, ptr %t6149
  store i64 %r6153, ptr %t6154
  %r6155 = load i64, ptr %t5932
  store i64 %r6155, ptr %t6156
  %r6157 = load i64, ptr %t6154
  %r6158 = load i64, ptr %t6156
  %r6159 = icmp slt i64 %r6157, %r6158
  %r6160 = zext i1 %r6159 to i64
  store i64 %r6160, ptr %t6161
  %r6162 = load i64, ptr %t6161
  %r6163 = icmp ne i64 %r6162, 0
  br i1 %r6163, label %L6151, label %L6152
L6151:
  %r6164 = load i64, ptr %t6009
  store i64 %r6164, ptr %t6165
  %r6166 = load i64, ptr %t6165
  %r6167 = load i64, ptr %t5930
  store i64 %r6167, ptr %t6168
  %r6169 = load i64, ptr %t6168
  %r6170 = call i64 @rt_v_slot(i64 %r6169)
  store i64 %r6170, ptr %t6171
  store i64 16, ptr %t6172
  %r6173 = load i64, ptr %t6171
  %r6174 = load i64, ptr %t6172
  %r6175 = call i64 @rt_wadd(i64 %r6173, i64 %r6174, i64 7)
  store i64 %r6175, ptr %t6176
  %r6177 = load i64, ptr %t6176
  %r6178 = call i64 @rt_peek(i64 %r6177)
  store i64 %r6178, ptr %t6179
  %r6180 = load i64, ptr %t6149
  store i64 %r6180, ptr %t6181
  store i64 8, ptr %t6182
  %r6183 = load i64, ptr %t6181
  %r6184 = load i64, ptr %t6182
  %r6185 = call i64 @rt_wmul(i64 %r6183, i64 %r6184, i64 7)
  store i64 %r6185, ptr %t6186
  %r6187 = load i64, ptr %t6179
  %r6188 = load i64, ptr %t6186
  %r6189 = call i64 @rt_wadd(i64 %r6187, i64 %r6188, i64 7)
  store i64 %r6189, ptr %t6190
  %r6191 = load i64, ptr %t6190
  %r6192 = call i64 @rt_peek(i64 %r6191)
  store i64 %r6192, ptr %t6193
  %r6194 = load i64, ptr %t6193
  %r6195 = call i64 @rt_vec_copy_elem(i64 %r6166,i64 %r6194)
  store i64 %r6195, ptr %t6196
  %r6197 = load i64, ptr %t6196
  store i64 %r6197, ptr %t6198
  %r6199 = load i64, ptr %t6091
  store i64 %r6199, ptr %t6200
  %r6201 = load i64, ptr %t6149
  store i64 %r6201, ptr %t6202
  %r6203 = load i64, ptr %t5931
  store i64 %r6203, ptr %t6204
  %r6205 = load i64, ptr %t6202
  %r6206 = load i64, ptr %t6204
  %r6207 = call i64 @rt_wsub(i64 %r6205, i64 %r6206, i64 7)
  store i64 %r6207, ptr %t6208
  store i64 8, ptr %t6209
  %r6210 = load i64, ptr %t6208
  %r6211 = load i64, ptr %t6209
  %r6212 = call i64 @rt_wmul(i64 %r6210, i64 %r6211, i64 7)
  store i64 %r6212, ptr %t6213
  %r6214 = load i64, ptr %t6200
  %r6215 = load i64, ptr %t6213
  %r6216 = call i64 @rt_wadd(i64 %r6214, i64 %r6215, i64 7)
  store i64 %r6216, ptr %t6217
  %r6218 = load i64, ptr %t6217
  %r6219 = load i64, ptr %t6198
  store i64 %r6219, ptr %t6220
  %r6221 = load i64, ptr %t6220
  %r6222 = call i64 @rt_poke(i64 %r6218,i64 %r6221)
  store i64 %r6222, ptr %t6223
  %r6224 = load i64, ptr %t6013
  store i64 %r6224, ptr %t6225
  %r6226 = load i64, ptr %t6225
  %r6227 = call i64 @rt_v_slot(i64 %r6226)
  store i64 %r6227, ptr %t6228
  %r6229 = load i64, ptr %t6228
  %r6230 = load i64, ptr %t6149
  store i64 %r6230, ptr %t6231
  %r6232 = load i64, ptr %t5931
  store i64 %r6232, ptr %t6233
  %r6234 = load i64, ptr %t6231
  %r6235 = load i64, ptr %t6233
  %r6236 = call i64 @rt_wsub(i64 %r6234, i64 %r6235, i64 7)
  store i64 %r6236, ptr %t6237
  store i64 1, ptr %t6238
  %r6239 = load i64, ptr %t6237
  %r6240 = load i64, ptr %t6238
  %r6241 = call i64 @rt_wadd(i64 %r6239, i64 %r6240, i64 7)
  store i64 %r6241, ptr %t6242
  %r6243 = load i64, ptr %t6242
  %r6244 = call i64 @rt_poke(i64 %r6229,i64 %r6243)
  store i64 %r6244, ptr %t6245
  store i64 1, ptr %t6246
  %r6247 = load i64, ptr %t6149
  %r6248 = load i64, ptr %t6246
  %r6249 = call i64 @rt_wadd(i64 %r6247, i64 %r6248, i64 7)
  store i64 %r6249, ptr %t6250
  %r6251 = load i64, ptr %t6250
  store i64 %r6251, ptr %t6149
  br label %L6150
L6152:
  store i64 0, ptr %t6041
  br label %L6044
L6044:
  %r6252 = load i64, ptr %t6013
  store i64 %r6252, ptr %t6253
  %r6254 = load i64, ptr %t6253
  ret i64 %r6254
}
define i64 @rt_vec_copy(i64 %a141) {
entry:
  %t6255 = alloca i64
  %t6257 = alloca i64
  %t6259 = alloca i64
  %t6262 = alloca i64
  %t6265 = alloca i64
  %t6268 = alloca i64
  %t6271 = alloca i64
  store i64 %a141, ptr %t6255
  %r6256 = load i64, ptr %t6255
  store i64 %r6256, ptr %t6257
  %r6258 = load i64, ptr %t6257
  store i64 0, ptr %t6259
  %r6260 = load i64, ptr %t6259
  %r6261 = load i64, ptr %t6255
  store i64 %r6261, ptr %t6262
  %r6263 = load i64, ptr %t6262
  %r6264 = call i64 @rt_vec_obj(i64 %r6263)
  store i64 %r6264, ptr %t6265
  %r6266 = load i64, ptr %t6265
  %r6267 = call i64 @rt_peek(i64 %r6266)
  store i64 %r6267, ptr %t6268
  %r6269 = load i64, ptr %t6268
  %r6270 = call i64 @rt_vec_slice(i64 %r6258,i64 %r6260,i64 %r6269)
  store i64 %r6270, ptr %t6271
  %r6272 = load i64, ptr %t6271
  ret i64 %r6272
}
define i64 @rt_box_mem(i64 %a142,i64 %a143) {
entry:
  %t6273 = alloca i64
  %t6274 = alloca i64
  %t6276 = alloca i64
  %t6280 = alloca i64
  %t6282 = alloca i64
  %t6284 = alloca i64
  %t6285 = alloca i64
  %t6290 = alloca i64
  %t6298 = alloca i64
  %t6293 = alloca i64
  %t6299 = alloca i64
  %t6301 = alloca i64
  %t6304 = alloca i64
  %t6305 = alloca i64
  %t6309 = alloca i64
  %t6312 = alloca i64
  %t6314 = alloca i64
  %t6317 = alloca i64
  %t6320 = alloca i64
  %t6326 = alloca i64
  %t6328 = alloca i64
  store i64 %a142, ptr %t6273
  store i64 %a143, ptr %t6274
  %r6275 = load i64, ptr %t6274
  store i64 %r6275, ptr %t6276
  %r6277 = load i64, ptr %t6276
  %r6278 = load i64, ptr %t6276
  %r6279 = call i64 @malloc(i64 %r6278)
  store i64 %r6279, ptr %t6280
  %r6281 = load i64, ptr %t6280
  store i64 %r6281, ptr %t6282
  %r6283 = load i64, ptr %t6282
  store i64 %r6283, ptr %t6284
  store i64 0, ptr %t6285
  %r6286 = load i64, ptr %t6284
  %r6287 = load i64, ptr %t6285
  %r6288 = icmp eq i64 %r6286, %r6287
  %r6289 = zext i1 %r6288 to i64
  store i64 %r6289, ptr %t6290
  %r6291 = load i64, ptr %t6290
  %r6292 = icmp ne i64 %r6291, 0
  store i64 zeroinitializer, ptr %t6293
  br i1 %r6292, label %L6294, label %L6296
L6294:
  %r6297 = call i64 @rt_sv_fail()
  store i64 %r6297, ptr %t6298
  store i64 0, ptr %t6293
  br label %L6296
L6296:
  store i64 10, ptr %t6299
  %r6300 = load i64, ptr %t6299
  store i64 10, ptr %t6301
  %r6302 = load i64, ptr %t6301
  %r6303 = call i64 @rt_st(i64 %r6302)
  store i64 %r6303, ptr %t6304
  store i64 1, ptr %t6305
  %r6306 = load i64, ptr %t6304
  %r6307 = load i64, ptr %t6305
  %r6308 = call i64 @rt_wadd(i64 %r6306, i64 %r6307, i64 7)
  store i64 %r6308, ptr %t6309
  %r6310 = load i64, ptr %t6309
  %r6311 = call i64 @rt_set_st(i64 %r6300,i64 %r6310)
  store i64 %r6311, ptr %t6312
  %r6313 = load i64, ptr %t6282
  store i64 %r6313, ptr %t6314
  %r6315 = load i64, ptr %t6314
  %r6316 = load i64, ptr %t6273
  store i64 %r6316, ptr %t6317
  %r6318 = load i64, ptr %t6317
  %r6319 = load i64, ptr %t6274
  store i64 %r6319, ptr %t6320
  %r6321 = load i64, ptr %t6320
  %r6322 = load i64, ptr %t6314
  %r6323 = load i64, ptr %t6317
  %r6324 = load i64, ptr %t6320
  %r6325 = call i64 @memcpy(i64 %r6322, i64 %r6323, i64 %r6324)
  store i64 %r6325, ptr %t6326
  %r6327 = load i64, ptr %t6282
  store i64 %r6327, ptr %t6328
  %r6329 = load i64, ptr %t6328
  ret i64 %r6329
}
define i64 @rt_box_free(i64 %a144) {
entry:
  %t6330 = alloca i64
  %t6332 = alloca i64
  %t6335 = alloca i64
  %t6337 = alloca i64
  %t6340 = alloca i64
  %t6341 = alloca i64
  %t6345 = alloca i64
  %t6348 = alloca i64
  %t6349 = alloca i64
  store i64 %a144, ptr %t6330
  %r6331 = load i64, ptr %t6330
  store i64 %r6331, ptr %t6332
  %r6333 = load i64, ptr %t6332
  %r6334 = load i64, ptr %t6332
  call void @free(i64 %r6334)
  store i64 10, ptr %t6335
  %r6336 = load i64, ptr %t6335
  store i64 10, ptr %t6337
  %r6338 = load i64, ptr %t6337
  %r6339 = call i64 @rt_st(i64 %r6338)
  store i64 %r6339, ptr %t6340
  store i64 1, ptr %t6341
  %r6342 = load i64, ptr %t6340
  %r6343 = load i64, ptr %t6341
  %r6344 = call i64 @rt_wsub(i64 %r6342, i64 %r6343, i64 7)
  store i64 %r6344, ptr %t6345
  %r6346 = load i64, ptr %t6345
  %r6347 = call i64 @rt_set_st(i64 %r6336,i64 %r6346)
  store i64 %r6347, ptr %t6348
  store i64 0, ptr %t6349
  %r6350 = load i64, ptr %t6349
  ret i64 %r6350
}
define i64 @rt_raw_alloc(i64 %a145) {
entry:
  %t6351 = alloca i64
  %t6353 = alloca i64
  %t6355 = alloca i64
  %t6357 = alloca i64
  %t6358 = alloca i64
  %t6363 = alloca i64
  %t6370 = alloca i64
  %t6366 = alloca i64
  %t6372 = alloca i64
  %t6375 = alloca i64
  %t6380 = alloca i64
  %t6382 = alloca i64
  %t6384 = alloca i64
  %t6385 = alloca i64
  %t6390 = alloca i64
  %t6398 = alloca i64
  %t6393 = alloca i64
  %t6399 = alloca i64
  %t6401 = alloca i64
  %t6404 = alloca i64
  %t6405 = alloca i64
  %t6409 = alloca i64
  %t6412 = alloca i64
  %t6414 = alloca i64
  store i64 %a145, ptr %t6351
  %r6352 = load i64, ptr %t6351
  store i64 %r6352, ptr %t6353
  %r6354 = load i64, ptr %t6353
  store i64 %r6354, ptr %t6355
  %r6356 = load i64, ptr %t6355
  store i64 %r6356, ptr %t6357
  store i64 0, ptr %t6358
  %r6359 = load i64, ptr %t6357
  %r6360 = load i64, ptr %t6358
  %r6361 = icmp eq i64 %r6359, %r6360
  %r6362 = zext i1 %r6361 to i64
  store i64 %r6362, ptr %t6363
  %r6364 = load i64, ptr %t6363
  %r6365 = icmp ne i64 %r6364, 0
  store i64 zeroinitializer, ptr %t6366
  br i1 %r6365, label %L6367, label %L6369
L6367:
  store i64 1, ptr %t6370
  %r6371 = load i64, ptr %t6370
  store i64 %r6371, ptr %t6355
  store i64 0, ptr %t6366
  br label %L6369
L6369:
  store i64 1, ptr %t6372
  %r6373 = load i64, ptr %t6372
  %r6374 = load i64, ptr %t6355
  store i64 %r6374, ptr %t6375
  %r6376 = load i64, ptr %t6375
  %r6377 = load i64, ptr %t6372
  %r6378 = load i64, ptr %t6375
  %r6379 = call i64 @calloc(i64 %r6377, i64 %r6378)
  store i64 %r6379, ptr %t6380
  %r6381 = load i64, ptr %t6380
  store i64 %r6381, ptr %t6382
  %r6383 = load i64, ptr %t6382
  store i64 %r6383, ptr %t6384
  store i64 0, ptr %t6385
  %r6386 = load i64, ptr %t6384
  %r6387 = load i64, ptr %t6385
  %r6388 = icmp eq i64 %r6386, %r6387
  %r6389 = zext i1 %r6388 to i64
  store i64 %r6389, ptr %t6390
  %r6391 = load i64, ptr %t6390
  %r6392 = icmp ne i64 %r6391, 0
  store i64 zeroinitializer, ptr %t6393
  br i1 %r6392, label %L6394, label %L6396
L6394:
  %r6397 = call i64 @rt_sv_fail()
  store i64 %r6397, ptr %t6398
  store i64 0, ptr %t6393
  br label %L6396
L6396:
  store i64 10, ptr %t6399
  %r6400 = load i64, ptr %t6399
  store i64 10, ptr %t6401
  %r6402 = load i64, ptr %t6401
  %r6403 = call i64 @rt_st(i64 %r6402)
  store i64 %r6403, ptr %t6404
  store i64 1, ptr %t6405
  %r6406 = load i64, ptr %t6404
  %r6407 = load i64, ptr %t6405
  %r6408 = call i64 @rt_wadd(i64 %r6406, i64 %r6407, i64 7)
  store i64 %r6408, ptr %t6409
  %r6410 = load i64, ptr %t6409
  %r6411 = call i64 @rt_set_st(i64 %r6400,i64 %r6410)
  store i64 %r6411, ptr %t6412
  %r6413 = load i64, ptr %t6382
  store i64 %r6413, ptr %t6414
  %r6415 = load i64, ptr %t6414
  ret i64 %r6415
}
define i64 @rt_raw_free(i64 %a146) {
entry:
  %t6416 = alloca i64
  %t6418 = alloca i64
  %t6421 = alloca i64
  %t6423 = alloca i64
  %t6426 = alloca i64
  %t6427 = alloca i64
  %t6431 = alloca i64
  %t6434 = alloca i64
  %t6435 = alloca i64
  store i64 %a146, ptr %t6416
  %r6417 = load i64, ptr %t6416
  store i64 %r6417, ptr %t6418
  %r6419 = load i64, ptr %t6418
  %r6420 = load i64, ptr %t6418
  call void @free(i64 %r6420)
  store i64 10, ptr %t6421
  %r6422 = load i64, ptr %t6421
  store i64 10, ptr %t6423
  %r6424 = load i64, ptr %t6423
  %r6425 = call i64 @rt_st(i64 %r6424)
  store i64 %r6425, ptr %t6426
  store i64 1, ptr %t6427
  %r6428 = load i64, ptr %t6426
  %r6429 = load i64, ptr %t6427
  %r6430 = call i64 @rt_wsub(i64 %r6428, i64 %r6429, i64 7)
  store i64 %r6430, ptr %t6431
  %r6432 = load i64, ptr %t6431
  %r6433 = call i64 @rt_set_st(i64 %r6422,i64 %r6432)
  store i64 %r6433, ptr %t6434
  store i64 0, ptr %t6435
  %r6436 = load i64, ptr %t6435
  ret i64 %r6436
}
define i64 @rt_raw_read8(i64 %a147) {
entry:
  %t6437 = alloca i64
  %t6439 = alloca i64
  %t6442 = alloca i64
  store i64 %a147, ptr %t6437
  %r6438 = load i64, ptr %t6437
  store i64 %r6438, ptr %t6439
  %r6440 = load i64, ptr %t6439
  %r6441 = call i64 @rt_peek8(i64 %r6440)
  store i64 %r6441, ptr %t6442
  %r6443 = load i64, ptr %t6442
  ret i64 %r6443
}
define i64 @rt_raw_write8(i64 %a148,i64 %a149) {
entry:
  %t6444 = alloca i64
  %t6445 = alloca i64
  %t6447 = alloca i64
  %t6450 = alloca i64
  %t6453 = alloca i64
  %t6454 = alloca i64
  store i64 %a148, ptr %t6444
  store i64 %a149, ptr %t6445
  %r6446 = load i64, ptr %t6444
  store i64 %r6446, ptr %t6447
  %r6448 = load i64, ptr %t6447
  %r6449 = load i64, ptr %t6445
  store i64 %r6449, ptr %t6450
  %r6451 = load i64, ptr %t6450
  %r6452 = call i64 @rt_poke8(i64 %r6448,i64 %r6451)
  store i64 %r6452, ptr %t6453
  store i64 0, ptr %t6454
  %r6455 = load i64, ptr %t6454
  ret i64 %r6455
}
define i64 @rt_raw_read64(i64 %a150) {
entry:
  %t6456 = alloca i64
  %t6458 = alloca i64
  %t6461 = alloca i64
  store i64 %a150, ptr %t6456
  %r6457 = load i64, ptr %t6456
  store i64 %r6457, ptr %t6458
  %r6459 = load i64, ptr %t6458
  %r6460 = call i64 @rt_peek(i64 %r6459)
  store i64 %r6460, ptr %t6461
  %r6462 = load i64, ptr %t6461
  ret i64 %r6462
}
define i64 @rt_raw_write64(i64 %a151,i64 %a152) {
entry:
  %t6463 = alloca i64
  %t6464 = alloca i64
  %t6466 = alloca i64
  %t6469 = alloca i64
  %t6472 = alloca i64
  %t6473 = alloca i64
  store i64 %a151, ptr %t6463
  store i64 %a152, ptr %t6464
  %r6465 = load i64, ptr %t6463
  store i64 %r6465, ptr %t6466
  %r6467 = load i64, ptr %t6466
  %r6468 = load i64, ptr %t6464
  store i64 %r6468, ptr %t6469
  %r6470 = load i64, ptr %t6469
  %r6471 = call i64 @rt_poke(i64 %r6467,i64 %r6470)
  store i64 %r6471, ptr %t6472
  store i64 0, ptr %t6473
  %r6474 = load i64, ptr %t6473
  ret i64 %r6474
}
define i64 @rt_raw_copy(i64 %a153,i64 %a154,i64 %a155) {
entry:
  %t6475 = alloca i64
  %t6476 = alloca i64
  %t6477 = alloca i64
  %t6479 = alloca i64
  %t6482 = alloca i64
  %t6485 = alloca i64
  %t6491 = alloca i64
  %t6492 = alloca i64
  store i64 %a153, ptr %t6475
  store i64 %a154, ptr %t6476
  store i64 %a155, ptr %t6477
  %r6478 = load i64, ptr %t6475
  store i64 %r6478, ptr %t6479
  %r6480 = load i64, ptr %t6479
  %r6481 = load i64, ptr %t6476
  store i64 %r6481, ptr %t6482
  %r6483 = load i64, ptr %t6482
  %r6484 = load i64, ptr %t6477
  store i64 %r6484, ptr %t6485
  %r6486 = load i64, ptr %t6485
  %r6487 = load i64, ptr %t6479
  %r6488 = load i64, ptr %t6482
  %r6489 = load i64, ptr %t6485
  %r6490 = call i64 @memmove(i64 %r6487, i64 %r6488, i64 %r6489)
  store i64 %r6490, ptr %t6491
  store i64 0, ptr %t6492
  %r6493 = load i64, ptr %t6492
  ret i64 %r6493
}
define i64 @rt_fn_copy(i64 %a156) {
entry:
  %t6494 = alloca i64
  %t6496 = alloca i64
  %t6497 = alloca i64
  %t6502 = alloca i64
  %t6504 = alloca i64
  %t6510 = alloca i64
  %t6511 = alloca i64
  %t6516 = alloca i64
  %t6525 = alloca i64
  %t6520 = alloca i64
  %t6529 = alloca i64
  %t6530 = alloca i64
  %t6534 = alloca i64
  %t6537 = alloca i64
  %t6538 = alloca i64
  %t6542 = alloca i64
  %t6545 = alloca i64
  %t6546 = alloca i64
  %t6550 = alloca i64
  %t6553 = alloca i64
  %t6555 = alloca i64
  store i64 %a156, ptr %t6494
  %r6495 = load i64, ptr %t6494
  store i64 %r6495, ptr %t6496
  store i64 0, ptr %t6497
  %r6498 = load i64, ptr %t6496
  %r6499 = load i64, ptr %t6497
  %r6500 = icmp eq i64 %r6498, %r6499
  %r6501 = zext i1 %r6500 to i64
  store i64 %r6501, ptr %t6502
  %r6503 = load i64, ptr %t6502
  store i64 %r6503, ptr %t6504
  %r6505 = load i64, ptr %t6504
  %r6506 = icmp ne i64 %r6505, 0
  br i1 %r6506, label %L6508, label %L6507
L6507:
  %r6509 = load i64, ptr %t6494
  store i64 %r6509, ptr %t6510
  store i64 -1, ptr %t6511
  %r6512 = load i64, ptr %t6510
  %r6513 = load i64, ptr %t6511
  %r6514 = icmp eq i64 %r6512, %r6513
  %r6515 = zext i1 %r6514 to i64
  store i64 %r6515, ptr %t6516
  %r6517 = load i64, ptr %t6516
  store i64 %r6517, ptr %t6504
  br label %L6508
L6508:
  %r6518 = load i64, ptr %t6504
  %r6519 = icmp ne i64 %r6518, 0
  store i64 zeroinitializer, ptr %t6520
  br i1 %r6519, label %L6521, label %L6523
L6521:
  %r6524 = load i64, ptr %t6494
  store i64 %r6524, ptr %t6525
  %r6526 = load i64, ptr %t6525
  ret i64 %r6526
L6527:
  store i64 0, ptr %t6520
  br label %L6523
L6523:
  %r6528 = load i64, ptr %t6494
  store i64 %r6528, ptr %t6529
  store i64 8, ptr %t6530
  %r6531 = load i64, ptr %t6529
  %r6532 = load i64, ptr %t6530
  %r6533 = call i64 @rt_wadd(i64 %r6531, i64 %r6532, i64 7)
  store i64 %r6533, ptr %t6534
  %r6535 = load i64, ptr %t6534
  %r6536 = load i64, ptr %t6494
  store i64 %r6536, ptr %t6537
  store i64 8, ptr %t6538
  %r6539 = load i64, ptr %t6537
  %r6540 = load i64, ptr %t6538
  %r6541 = call i64 @rt_wadd(i64 %r6539, i64 %r6540, i64 7)
  store i64 %r6541, ptr %t6542
  %r6543 = load i64, ptr %t6542
  %r6544 = call i64 @rt_peek(i64 %r6543)
  store i64 %r6544, ptr %t6545
  store i64 1, ptr %t6546
  %r6547 = load i64, ptr %t6545
  %r6548 = load i64, ptr %t6546
  %r6549 = call i64 @rt_wadd(i64 %r6547, i64 %r6548, i64 7)
  store i64 %r6549, ptr %t6550
  %r6551 = load i64, ptr %t6550
  %r6552 = call i64 @rt_poke(i64 %r6535,i64 %r6551)
  store i64 %r6552, ptr %t6553
  %r6554 = load i64, ptr %t6494
  store i64 %r6554, ptr %t6555
  %r6556 = load i64, ptr %t6555
  ret i64 %r6556
}
define i64 @rt_fn_free(i64 %a157) {
entry:
  %t6557 = alloca i64
  %t6559 = alloca i64
  %t6560 = alloca i64
  %t6565 = alloca i64
  %t6567 = alloca i64
  %t6573 = alloca i64
  %t6574 = alloca i64
  %t6579 = alloca i64
  %t6587 = alloca i64
  %t6583 = alloca i64
  %t6591 = alloca i64
  %t6592 = alloca i64
  %t6596 = alloca i64
  %t6599 = alloca i64
  %t6600 = alloca i64
  %t6604 = alloca i64
  %t6606 = alloca i64
  %t6608 = alloca i64
  %t6609 = alloca i64
  %t6614 = alloca i64
  %t6622 = alloca i64
  %t6623 = alloca i64
  %t6627 = alloca i64
  %t6630 = alloca i64
  %t6633 = alloca i64
  %t6634 = alloca i64
  %t6617 = alloca i64
  %t6638 = alloca i64
  %t6639 = alloca i64
  %t6643 = alloca i64
  %t6646 = alloca i64
  %t6648 = alloca i64
  %t6650 = alloca i64
  %t6651 = alloca i64
  %t6656 = alloca i64
  %t6664 = alloca i64
  %t6667 = alloca i64
  %t6669 = alloca i64
  %t6659 = alloca i64
  %t6675 = alloca i64
  %t6678 = alloca i64
  store i64 %a157, ptr %t6557
  %r6558 = load i64, ptr %t6557
  store i64 %r6558, ptr %t6559
  store i64 0, ptr %t6560
  %r6561 = load i64, ptr %t6559
  %r6562 = load i64, ptr %t6560
  %r6563 = icmp eq i64 %r6561, %r6562
  %r6564 = zext i1 %r6563 to i64
  store i64 %r6564, ptr %t6565
  %r6566 = load i64, ptr %t6565
  store i64 %r6566, ptr %t6567
  %r6568 = load i64, ptr %t6567
  %r6569 = icmp ne i64 %r6568, 0
  br i1 %r6569, label %L6571, label %L6570
L6570:
  %r6572 = load i64, ptr %t6557
  store i64 %r6572, ptr %t6573
  store i64 -1, ptr %t6574
  %r6575 = load i64, ptr %t6573
  %r6576 = load i64, ptr %t6574
  %r6577 = icmp eq i64 %r6575, %r6576
  %r6578 = zext i1 %r6577 to i64
  store i64 %r6578, ptr %t6579
  %r6580 = load i64, ptr %t6579
  store i64 %r6580, ptr %t6567
  br label %L6571
L6571:
  %r6581 = load i64, ptr %t6567
  %r6582 = icmp ne i64 %r6581, 0
  store i64 zeroinitializer, ptr %t6583
  br i1 %r6582, label %L6584, label %L6586
L6584:
  store i64 0, ptr %t6587
  %r6588 = load i64, ptr %t6587
  ret i64 %r6588
L6589:
  store i64 0, ptr %t6583
  br label %L6586
L6586:
  %r6590 = load i64, ptr %t6557
  store i64 %r6590, ptr %t6591
  store i64 8, ptr %t6592
  %r6593 = load i64, ptr %t6591
  %r6594 = load i64, ptr %t6592
  %r6595 = call i64 @rt_wadd(i64 %r6593, i64 %r6594, i64 7)
  store i64 %r6595, ptr %t6596
  %r6597 = load i64, ptr %t6596
  %r6598 = call i64 @rt_peek(i64 %r6597)
  store i64 %r6598, ptr %t6599
  store i64 1, ptr %t6600
  %r6601 = load i64, ptr %t6599
  %r6602 = load i64, ptr %t6600
  %r6603 = call i64 @rt_wsub(i64 %r6601, i64 %r6602, i64 7)
  store i64 %r6603, ptr %t6604
  %r6605 = load i64, ptr %t6604
  store i64 %r6605, ptr %t6606
  %r6607 = load i64, ptr %t6606
  store i64 %r6607, ptr %t6608
  store i64 0, ptr %t6609
  %r6610 = load i64, ptr %t6608
  %r6611 = load i64, ptr %t6609
  %r6612 = icmp sgt i64 %r6610, %r6611
  %r6613 = zext i1 %r6612 to i64
  store i64 %r6613, ptr %t6614
  %r6615 = load i64, ptr %t6614
  %r6616 = icmp ne i64 %r6615, 0
  store i64 zeroinitializer, ptr %t6617
  br i1 %r6616, label %L6618, label %L6620
L6618:
  %r6621 = load i64, ptr %t6557
  store i64 %r6621, ptr %t6622
  store i64 8, ptr %t6623
  %r6624 = load i64, ptr %t6622
  %r6625 = load i64, ptr %t6623
  %r6626 = call i64 @rt_wadd(i64 %r6624, i64 %r6625, i64 7)
  store i64 %r6626, ptr %t6627
  %r6628 = load i64, ptr %t6627
  %r6629 = load i64, ptr %t6606
  store i64 %r6629, ptr %t6630
  %r6631 = load i64, ptr %t6630
  %r6632 = call i64 @rt_poke(i64 %r6628,i64 %r6631)
  store i64 %r6632, ptr %t6633
  store i64 0, ptr %t6634
  %r6635 = load i64, ptr %t6634
  ret i64 %r6635
L6636:
  store i64 0, ptr %t6617
  br label %L6620
L6620:
  %r6637 = load i64, ptr %t6557
  store i64 %r6637, ptr %t6638
  store i64 16, ptr %t6639
  %r6640 = load i64, ptr %t6638
  %r6641 = load i64, ptr %t6639
  %r6642 = call i64 @rt_wadd(i64 %r6640, i64 %r6641, i64 7)
  store i64 %r6642, ptr %t6643
  %r6644 = load i64, ptr %t6643
  %r6645 = call i64 @rt_peek(i64 %r6644)
  store i64 %r6645, ptr %t6646
  %r6647 = load i64, ptr %t6646
  store i64 %r6647, ptr %t6648
  %r6649 = load i64, ptr %t6648
  store i64 %r6649, ptr %t6650
  store i64 0, ptr %t6651
  %r6652 = load i64, ptr %t6650
  %r6653 = load i64, ptr %t6651
  %r6654 = icmp ne i64 %r6652, %r6653
  %r6655 = zext i1 %r6654 to i64
  store i64 %r6655, ptr %t6656
  %r6657 = load i64, ptr %t6656
  %r6658 = icmp ne i64 %r6657, 0
  store i64 zeroinitializer, ptr %t6659
  br i1 %r6658, label %L6660, label %L6662
L6660:
  %r6663 = load i64, ptr %t6648
  store i64 %r6663, ptr %t6664
  %r6665 = load i64, ptr %t6664
  %r6666 = load i64, ptr %t6557
  store i64 %r6666, ptr %t6667
  %r6668 = load i64, ptr %t6667
  store i64 0, ptr %t6669
  %r6670 = load i64, ptr %t6669
  %r6671 = load i64, ptr %t6664
  %r6672 = load i64, ptr %t6667
  %r6673 = load i64, ptr %t6669
  call void @tr_call2v(i64 %r6671, i64 %r6672, i64 %r6673)
  store i64 0, ptr %t6659
  br label %L6662
L6662:
  %r6674 = load i64, ptr %t6557
  store i64 %r6674, ptr %t6675
  %r6676 = load i64, ptr %t6675
  %r6677 = call i64 @rt_box_free(i64 %r6676)
  store i64 %r6677, ptr %t6678
  %r6679 = load i64, ptr %t6678
  ret i64 %r6679
}
define i64 @rt_set_hooks(i64 %a158,i64 %a159) {
entry:
  %t6680 = alloca i64
  %t6681 = alloca i64
  %t6682 = alloca i64
  %t6685 = alloca i64
  %t6688 = alloca i64
  %t6689 = alloca i64
  %t6692 = alloca i64
  %t6695 = alloca i64
  store i64 %a158, ptr %t6680
  store i64 %a159, ptr %t6681
  store i64 11, ptr %t6682
  %r6683 = load i64, ptr %t6682
  %r6684 = load i64, ptr %t6680
  store i64 %r6684, ptr %t6685
  %r6686 = load i64, ptr %t6685
  %r6687 = call i64 @rt_set_st(i64 %r6683,i64 %r6686)
  store i64 %r6687, ptr %t6688
  store i64 12, ptr %t6689
  %r6690 = load i64, ptr %t6689
  %r6691 = load i64, ptr %t6681
  store i64 %r6691, ptr %t6692
  %r6693 = load i64, ptr %t6692
  %r6694 = call i64 @rt_set_st(i64 %r6690,i64 %r6693)
  store i64 %r6694, ptr %t6695
  ret i64 0
}
define i64 @rt_runtime_init() {
entry:
  %t6697 = alloca i64
  %t6699 = alloca i64
  %t6701 = alloca i64
  %t6702 = alloca i64
  %t6707 = alloca i64
  %t6714 = alloca i64
  %t6716 = alloca i64
  %t6719 = alloca i64
  %t6720 = alloca i64
  %t6722 = alloca i64
  %t6725 = alloca i64
  %t6710 = alloca i64
  %r6696 = call i64 @tr_stats_wanted()
  store i64 %r6696, ptr %t6697
  %r6698 = load i64, ptr %t6697
  store i64 %r6698, ptr %t6699
  %r6700 = load i64, ptr %t6699
  store i64 %r6700, ptr %t6701
  store i64 0, ptr %t6702
  %r6703 = load i64, ptr %t6701
  %r6704 = load i64, ptr %t6702
  %r6705 = icmp ne i64 %r6703, %r6704
  %r6706 = zext i1 %r6705 to i64
  store i64 %r6706, ptr %t6707
  %r6708 = load i64, ptr %t6707
  %r6709 = icmp ne i64 %r6708, 0
  store i64 zeroinitializer, ptr %t6710
  br i1 %r6709, label %L6711, label %L6713
L6711:
  store i64 13, ptr %t6714
  %r6715 = load i64, ptr %t6714
  store i64 1, ptr %t6716
  %r6717 = load i64, ptr %t6716
  %r6718 = call i64 @rt_set_st(i64 %r6715,i64 %r6717)
  store i64 %r6718, ptr %t6719
  store i64 3, ptr %t6720
  %r6721 = load i64, ptr %t6720
  store i64 1, ptr %t6722
  %r6723 = load i64, ptr %t6722
  %r6724 = call i64 @rt_set_shared(i64 %r6721,i64 %r6723)
  store i64 %r6724, ptr %t6725
  call void @tr_at_exit()
  store i64 0, ptr %t6710
  br label %L6713
L6713:
  %r6726 = load i64, ptr %t6710
  ret i64 %r6726
}
define i64 @rt_set_stats(i64 %a160) {
entry:
  %t6727 = alloca i64
  %t6728 = alloca i64
  %t6731 = alloca i64
  %t6734 = alloca i64
  store i64 %a160, ptr %t6727
  store i64 13, ptr %t6728
  %r6729 = load i64, ptr %t6728
  %r6730 = load i64, ptr %t6727
  store i64 %r6730, ptr %t6731
  %r6732 = load i64, ptr %t6731
  %r6733 = call i64 @rt_set_st(i64 %r6729,i64 %r6732)
  store i64 %r6733, ptr %t6734
  ret i64 0
}
define i64 @rt_runtime_finish() {
entry:
  %t6735 = alloca i64
  %t6738 = alloca i64
  %t6739 = alloca i64
  %t6744 = alloca i64
  %t6747 = alloca i64
  %t6753 = alloca i64
  %t6754 = alloca i64
  %t6757 = alloca i64
  %t6760 = alloca i64
  %t6762 = alloca i64
  %t6763 = alloca i64
  %t6766 = alloca i64
  %t6769 = alloca i64
  %t6771 = alloca i64
  %t6772 = alloca i64
  %t6775 = alloca i64
  %t6778 = alloca i64
  %t6780 = alloca i64
  %t6781 = alloca i64
  %t6784 = alloca i64
  %t6787 = alloca i64
  %t6789 = alloca i64
  %t6790 = alloca i64
  %t6793 = alloca i64
  %t6796 = alloca i64
  %t6797 = alloca i64
  %t6800 = alloca i64
  store i64 13, ptr %t6735
  %r6736 = load i64, ptr %t6735
  %r6737 = call i64 @rt_st(i64 %r6736)
  store i64 %r6737, ptr %t6738
  store i64 0, ptr %t6739
  %r6740 = load i64, ptr %t6738
  %r6741 = load i64, ptr %t6739
  %r6742 = icmp eq i64 %r6740, %r6741
  %r6743 = zext i1 %r6742 to i64
  store i64 %r6743, ptr %t6744
  %r6745 = load i64, ptr %t6744
  %r6746 = icmp ne i64 %r6745, 0
  store i64 zeroinitializer, ptr %t6747
  br i1 %r6746, label %L6748, label %L6750
L6748:
  ret i64 0
L6751:
  store i64 0, ptr %t6747
  br label %L6750
L6750:
  %r6752 = call i64 @rt_m_stats_a()
  store i64 %r6752, ptr %t6753
  store i64 4, ptr %t6754
  %r6755 = load i64, ptr %t6754
  %r6756 = call i64 @rt_st(i64 %r6755)
  store i64 %r6756, ptr %t6757
  %r6758 = load i64, ptr %t6757
  %r6759 = call i64 @rt_err_int(i64 %r6758)
  store i64 %r6759, ptr %t6760
  %r6761 = call i64 @rt_m_stats_b()
  store i64 %r6761, ptr %t6762
  store i64 9, ptr %t6763
  %r6764 = load i64, ptr %t6763
  %r6765 = call i64 @rt_st(i64 %r6764)
  store i64 %r6765, ptr %t6766
  %r6767 = load i64, ptr %t6766
  %r6768 = call i64 @rt_err_int(i64 %r6767)
  store i64 %r6768, ptr %t6769
  %r6770 = call i64 @rt_m_stats_c()
  store i64 %r6770, ptr %t6771
  store i64 10, ptr %t6772
  %r6773 = load i64, ptr %t6772
  %r6774 = call i64 @rt_st(i64 %r6773)
  store i64 %r6774, ptr %t6775
  %r6776 = load i64, ptr %t6775
  %r6777 = call i64 @rt_err_int(i64 %r6776)
  store i64 %r6777, ptr %t6778
  %r6779 = call i64 @rt_m_stats_d()
  store i64 %r6779, ptr %t6780
  store i64 1, ptr %t6781
  %r6782 = load i64, ptr %t6781
  %r6783 = call i64 @rt_st(i64 %r6782)
  store i64 %r6783, ptr %t6784
  %r6785 = load i64, ptr %t6784
  %r6786 = call i64 @rt_err_int(i64 %r6785)
  store i64 %r6786, ptr %t6787
  %r6788 = call i64 @rt_m_stats_b()
  store i64 %r6788, ptr %t6789
  store i64 6, ptr %t6790
  %r6791 = load i64, ptr %t6790
  %r6792 = call i64 @rt_st(i64 %r6791)
  store i64 %r6792, ptr %t6793
  %r6794 = load i64, ptr %t6793
  %r6795 = call i64 @rt_err_int(i64 %r6794)
  store i64 %r6795, ptr %t6796
  store i64 10, ptr %t6797
  %r6798 = load i64, ptr %t6797
  %r6799 = call i64 @rt_err(i64 %r6798)
  store i64 %r6799, ptr %t6800
  ret i64 0
}
define i64 @rt_m_task_args() {
entry:
  %t6801 = alloca i64
  %t6804 = alloca i64
  %t6805 = alloca i64
  %t6808 = alloca i64
  %t6809 = alloca i64
  %t6812 = alloca i64
  %t6813 = alloca i64
  %t6816 = alloca i64
  %t6817 = alloca i64
  %t6820 = alloca i64
  %t6821 = alloca i64
  %t6824 = alloca i64
  %t6825 = alloca i64
  %t6828 = alloca i64
  %t6829 = alloca i64
  %t6832 = alloca i64
  %t6833 = alloca i64
  %t6836 = alloca i64
  %t6837 = alloca i64
  %t6840 = alloca i64
  %t6841 = alloca i64
  %t6844 = alloca i64
  %t6845 = alloca i64
  %t6848 = alloca i64
  %t6849 = alloca i64
  %t6852 = alloca i64
  %t6853 = alloca i64
  %t6856 = alloca i64
  %t6857 = alloca i64
  %t6860 = alloca i64
  %t6861 = alloca i64
  %t6864 = alloca i64
  %t6865 = alloca i64
  %t6868 = alloca i64
  %t6869 = alloca i64
  %t6872 = alloca i64
  %t6873 = alloca i64
  %t6876 = alloca i64
  %t6877 = alloca i64
  %t6880 = alloca i64
  %t6881 = alloca i64
  %t6884 = alloca i64
  %t6885 = alloca i64
  %t6888 = alloca i64
  %t6889 = alloca i64
  %t6892 = alloca i64
  %t6893 = alloca i64
  %t6896 = alloca i64
  %t6897 = alloca i64
  %t6900 = alloca i64
  %t6901 = alloca i64
  %t6904 = alloca i64
  %t6905 = alloca i64
  %t6908 = alloca i64
  store i64 105, ptr %t6801
  %r6802 = load i64, ptr %t6801
  %r6803 = call i64 @rt_err(i64 %r6802)
  store i64 %r6803, ptr %t6804
  store i64 110, ptr %t6805
  %r6806 = load i64, ptr %t6805
  %r6807 = call i64 @rt_err(i64 %r6806)
  store i64 %r6807, ptr %t6808
  store i64 118, ptr %t6809
  %r6810 = load i64, ptr %t6809
  %r6811 = call i64 @rt_err(i64 %r6810)
  store i64 %r6811, ptr %t6812
  store i64 97, ptr %t6813
  %r6814 = load i64, ptr %t6813
  %r6815 = call i64 @rt_err(i64 %r6814)
  store i64 %r6815, ptr %t6816
  store i64 108, ptr %t6817
  %r6818 = load i64, ptr %t6817
  %r6819 = call i64 @rt_err(i64 %r6818)
  store i64 %r6819, ptr %t6820
  store i64 105, ptr %t6821
  %r6822 = load i64, ptr %t6821
  %r6823 = call i64 @rt_err(i64 %r6822)
  store i64 %r6823, ptr %t6824
  store i64 100, ptr %t6825
  %r6826 = load i64, ptr %t6825
  %r6827 = call i64 @rt_err(i64 %r6826)
  store i64 %r6827, ptr %t6828
  store i64 32, ptr %t6829
  %r6830 = load i64, ptr %t6829
  %r6831 = call i64 @rt_err(i64 %r6830)
  store i64 %r6831, ptr %t6832
  store i64 116, ptr %t6833
  %r6834 = load i64, ptr %t6833
  %r6835 = call i64 @rt_err(i64 %r6834)
  store i64 %r6835, ptr %t6836
  store i64 97, ptr %t6837
  %r6838 = load i64, ptr %t6837
  %r6839 = call i64 @rt_err(i64 %r6838)
  store i64 %r6839, ptr %t6840
  store i64 115, ptr %t6841
  %r6842 = load i64, ptr %t6841
  %r6843 = call i64 @rt_err(i64 %r6842)
  store i64 %r6843, ptr %t6844
  store i64 107, ptr %t6845
  %r6846 = load i64, ptr %t6845
  %r6847 = call i64 @rt_err(i64 %r6846)
  store i64 %r6847, ptr %t6848
  store i64 32, ptr %t6849
  %r6850 = load i64, ptr %t6849
  %r6851 = call i64 @rt_err(i64 %r6850)
  store i64 %r6851, ptr %t6852
  store i64 97, ptr %t6853
  %r6854 = load i64, ptr %t6853
  %r6855 = call i64 @rt_err(i64 %r6854)
  store i64 %r6855, ptr %t6856
  store i64 114, ptr %t6857
  %r6858 = load i64, ptr %t6857
  %r6859 = call i64 @rt_err(i64 %r6858)
  store i64 %r6859, ptr %t6860
  store i64 103, ptr %t6861
  %r6862 = load i64, ptr %t6861
  %r6863 = call i64 @rt_err(i64 %r6862)
  store i64 %r6863, ptr %t6864
  store i64 117, ptr %t6865
  %r6866 = load i64, ptr %t6865
  %r6867 = call i64 @rt_err(i64 %r6866)
  store i64 %r6867, ptr %t6868
  store i64 109, ptr %t6869
  %r6870 = load i64, ptr %t6869
  %r6871 = call i64 @rt_err(i64 %r6870)
  store i64 %r6871, ptr %t6872
  store i64 101, ptr %t6873
  %r6874 = load i64, ptr %t6873
  %r6875 = call i64 @rt_err(i64 %r6874)
  store i64 %r6875, ptr %t6876
  store i64 110, ptr %t6877
  %r6878 = load i64, ptr %t6877
  %r6879 = call i64 @rt_err(i64 %r6878)
  store i64 %r6879, ptr %t6880
  store i64 116, ptr %t6881
  %r6882 = load i64, ptr %t6881
  %r6883 = call i64 @rt_err(i64 %r6882)
  store i64 %r6883, ptr %t6884
  store i64 32, ptr %t6885
  %r6886 = load i64, ptr %t6885
  %r6887 = call i64 @rt_err(i64 %r6886)
  store i64 %r6887, ptr %t6888
  store i64 97, ptr %t6889
  %r6890 = load i64, ptr %t6889
  %r6891 = call i64 @rt_err(i64 %r6890)
  store i64 %r6891, ptr %t6892
  store i64 114, ptr %t6893
  %r6894 = load i64, ptr %t6893
  %r6895 = call i64 @rt_err(i64 %r6894)
  store i64 %r6895, ptr %t6896
  store i64 114, ptr %t6897
  %r6898 = load i64, ptr %t6897
  %r6899 = call i64 @rt_err(i64 %r6898)
  store i64 %r6899, ptr %t6900
  store i64 97, ptr %t6901
  %r6902 = load i64, ptr %t6901
  %r6903 = call i64 @rt_err(i64 %r6902)
  store i64 %r6903, ptr %t6904
  store i64 121, ptr %t6905
  %r6906 = load i64, ptr %t6905
  %r6907 = call i64 @rt_err(i64 %r6906)
  store i64 %r6907, ptr %t6908
  ret i64 0
}
define i64 @rt_m_task_alloc() {
entry:
  %t6909 = alloca i64
  %t6912 = alloca i64
  %t6913 = alloca i64
  %t6916 = alloca i64
  %t6917 = alloca i64
  %t6920 = alloca i64
  %t6921 = alloca i64
  %t6924 = alloca i64
  %t6925 = alloca i64
  %t6928 = alloca i64
  %t6929 = alloca i64
  %t6932 = alloca i64
  %t6933 = alloca i64
  %t6936 = alloca i64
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
  store i64 116, ptr %t6909
  %r6910 = load i64, ptr %t6909
  %r6911 = call i64 @rt_err(i64 %r6910)
  store i64 %r6911, ptr %t6912
  store i64 97, ptr %t6913
  %r6914 = load i64, ptr %t6913
  %r6915 = call i64 @rt_err(i64 %r6914)
  store i64 %r6915, ptr %t6916
  store i64 115, ptr %t6917
  %r6918 = load i64, ptr %t6917
  %r6919 = call i64 @rt_err(i64 %r6918)
  store i64 %r6919, ptr %t6920
  store i64 107, ptr %t6921
  %r6922 = load i64, ptr %t6921
  %r6923 = call i64 @rt_err(i64 %r6922)
  store i64 %r6923, ptr %t6924
  store i64 32, ptr %t6925
  %r6926 = load i64, ptr %t6925
  %r6927 = call i64 @rt_err(i64 %r6926)
  store i64 %r6927, ptr %t6928
  store i64 97, ptr %t6929
  %r6930 = load i64, ptr %t6929
  %r6931 = call i64 @rt_err(i64 %r6930)
  store i64 %r6931, ptr %t6932
  store i64 108, ptr %t6933
  %r6934 = load i64, ptr %t6933
  %r6935 = call i64 @rt_err(i64 %r6934)
  store i64 %r6935, ptr %t6936
  store i64 108, ptr %t6937
  %r6938 = load i64, ptr %t6937
  %r6939 = call i64 @rt_err(i64 %r6938)
  store i64 %r6939, ptr %t6940
  store i64 111, ptr %t6941
  %r6942 = load i64, ptr %t6941
  %r6943 = call i64 @rt_err(i64 %r6942)
  store i64 %r6943, ptr %t6944
  store i64 99, ptr %t6945
  %r6946 = load i64, ptr %t6945
  %r6947 = call i64 @rt_err(i64 %r6946)
  store i64 %r6947, ptr %t6948
  store i64 97, ptr %t6949
  %r6950 = load i64, ptr %t6949
  %r6951 = call i64 @rt_err(i64 %r6950)
  store i64 %r6951, ptr %t6952
  store i64 116, ptr %t6953
  %r6954 = load i64, ptr %t6953
  %r6955 = call i64 @rt_err(i64 %r6954)
  store i64 %r6955, ptr %t6956
  store i64 105, ptr %t6957
  %r6958 = load i64, ptr %t6957
  %r6959 = call i64 @rt_err(i64 %r6958)
  store i64 %r6959, ptr %t6960
  store i64 111, ptr %t6961
  %r6962 = load i64, ptr %t6961
  %r6963 = call i64 @rt_err(i64 %r6962)
  store i64 %r6963, ptr %t6964
  store i64 110, ptr %t6965
  %r6966 = load i64, ptr %t6965
  %r6967 = call i64 @rt_err(i64 %r6966)
  store i64 %r6967, ptr %t6968
  store i64 32, ptr %t6969
  %r6970 = load i64, ptr %t6969
  %r6971 = call i64 @rt_err(i64 %r6970)
  store i64 %r6971, ptr %t6972
  store i64 102, ptr %t6973
  %r6974 = load i64, ptr %t6973
  %r6975 = call i64 @rt_err(i64 %r6974)
  store i64 %r6975, ptr %t6976
  store i64 97, ptr %t6977
  %r6978 = load i64, ptr %t6977
  %r6979 = call i64 @rt_err(i64 %r6978)
  store i64 %r6979, ptr %t6980
  store i64 105, ptr %t6981
  %r6982 = load i64, ptr %t6981
  %r6983 = call i64 @rt_err(i64 %r6982)
  store i64 %r6983, ptr %t6984
  store i64 108, ptr %t6985
  %r6986 = load i64, ptr %t6985
  %r6987 = call i64 @rt_err(i64 %r6986)
  store i64 %r6987, ptr %t6988
  store i64 101, ptr %t6989
  %r6990 = load i64, ptr %t6989
  %r6991 = call i64 @rt_err(i64 %r6990)
  store i64 %r6991, ptr %t6992
  store i64 100, ptr %t6993
  %r6994 = load i64, ptr %t6993
  %r6995 = call i64 @rt_err(i64 %r6994)
  store i64 %r6995, ptr %t6996
  ret i64 0
}
define i64 @rt_m_task_input() {
entry:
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
  store i64 116, ptr %t6997
  %r6998 = load i64, ptr %t6997
  %r6999 = call i64 @rt_err(i64 %r6998)
  store i64 %r6999, ptr %t7000
  store i64 97, ptr %t7001
  %r7002 = load i64, ptr %t7001
  %r7003 = call i64 @rt_err(i64 %r7002)
  store i64 %r7003, ptr %t7004
  store i64 115, ptr %t7005
  %r7006 = load i64, ptr %t7005
  %r7007 = call i64 @rt_err(i64 %r7006)
  store i64 %r7007, ptr %t7008
  store i64 107, ptr %t7009
  %r7010 = load i64, ptr %t7009
  %r7011 = call i64 @rt_err(i64 %r7010)
  store i64 %r7011, ptr %t7012
  store i64 32, ptr %t7013
  %r7014 = load i64, ptr %t7013
  %r7015 = call i64 @rt_err(i64 %r7014)
  store i64 %r7015, ptr %t7016
  store i64 97, ptr %t7017
  %r7018 = load i64, ptr %t7017
  %r7019 = call i64 @rt_err(i64 %r7018)
  store i64 %r7019, ptr %t7020
  store i64 114, ptr %t7021
  %r7022 = load i64, ptr %t7021
  %r7023 = call i64 @rt_err(i64 %r7022)
  store i64 %r7023, ptr %t7024
  store i64 103, ptr %t7025
  %r7026 = load i64, ptr %t7025
  %r7027 = call i64 @rt_err(i64 %r7026)
  store i64 %r7027, ptr %t7028
  store i64 117, ptr %t7029
  %r7030 = load i64, ptr %t7029
  %r7031 = call i64 @rt_err(i64 %r7030)
  store i64 %r7031, ptr %t7032
  store i64 109, ptr %t7033
  %r7034 = load i64, ptr %t7033
  %r7035 = call i64 @rt_err(i64 %r7034)
  store i64 %r7035, ptr %t7036
  store i64 101, ptr %t7037
  %r7038 = load i64, ptr %t7037
  %r7039 = call i64 @rt_err(i64 %r7038)
  store i64 %r7039, ptr %t7040
  store i64 110, ptr %t7041
  %r7042 = load i64, ptr %t7041
  %r7043 = call i64 @rt_err(i64 %r7042)
  store i64 %r7043, ptr %t7044
  store i64 116, ptr %t7045
  %r7046 = load i64, ptr %t7045
  %r7047 = call i64 @rt_err(i64 %r7046)
  store i64 %r7047, ptr %t7048
  store i64 32, ptr %t7049
  %r7050 = load i64, ptr %t7049
  %r7051 = call i64 @rt_err(i64 %r7050)
  store i64 %r7051, ptr %t7052
  store i64 97, ptr %t7053
  %r7054 = load i64, ptr %t7053
  %r7055 = call i64 @rt_err(i64 %r7054)
  store i64 %r7055, ptr %t7056
  store i64 108, ptr %t7057
  %r7058 = load i64, ptr %t7057
  %r7059 = call i64 @rt_err(i64 %r7058)
  store i64 %r7059, ptr %t7060
  store i64 108, ptr %t7061
  %r7062 = load i64, ptr %t7061
  %r7063 = call i64 @rt_err(i64 %r7062)
  store i64 %r7063, ptr %t7064
  store i64 111, ptr %t7065
  %r7066 = load i64, ptr %t7065
  %r7067 = call i64 @rt_err(i64 %r7066)
  store i64 %r7067, ptr %t7068
  store i64 99, ptr %t7069
  %r7070 = load i64, ptr %t7069
  %r7071 = call i64 @rt_err(i64 %r7070)
  store i64 %r7071, ptr %t7072
  store i64 97, ptr %t7073
  %r7074 = load i64, ptr %t7073
  %r7075 = call i64 @rt_err(i64 %r7074)
  store i64 %r7075, ptr %t7076
  store i64 116, ptr %t7077
  %r7078 = load i64, ptr %t7077
  %r7079 = call i64 @rt_err(i64 %r7078)
  store i64 %r7079, ptr %t7080
  store i64 105, ptr %t7081
  %r7082 = load i64, ptr %t7081
  %r7083 = call i64 @rt_err(i64 %r7082)
  store i64 %r7083, ptr %t7084
  store i64 111, ptr %t7085
  %r7086 = load i64, ptr %t7085
  %r7087 = call i64 @rt_err(i64 %r7086)
  store i64 %r7087, ptr %t7088
  store i64 110, ptr %t7089
  %r7090 = load i64, ptr %t7089
  %r7091 = call i64 @rt_err(i64 %r7090)
  store i64 %r7091, ptr %t7092
  store i64 32, ptr %t7093
  %r7094 = load i64, ptr %t7093
  %r7095 = call i64 @rt_err(i64 %r7094)
  store i64 %r7095, ptr %t7096
  store i64 102, ptr %t7097
  %r7098 = load i64, ptr %t7097
  %r7099 = call i64 @rt_err(i64 %r7098)
  store i64 %r7099, ptr %t7100
  store i64 97, ptr %t7101
  %r7102 = load i64, ptr %t7101
  %r7103 = call i64 @rt_err(i64 %r7102)
  store i64 %r7103, ptr %t7104
  store i64 105, ptr %t7105
  %r7106 = load i64, ptr %t7105
  %r7107 = call i64 @rt_err(i64 %r7106)
  store i64 %r7107, ptr %t7108
  store i64 108, ptr %t7109
  %r7110 = load i64, ptr %t7109
  %r7111 = call i64 @rt_err(i64 %r7110)
  store i64 %r7111, ptr %t7112
  store i64 101, ptr %t7113
  %r7114 = load i64, ptr %t7113
  %r7115 = call i64 @rt_err(i64 %r7114)
  store i64 %r7115, ptr %t7116
  store i64 100, ptr %t7117
  %r7118 = load i64, ptr %t7117
  %r7119 = call i64 @rt_err(i64 %r7118)
  store i64 %r7119, ptr %t7120
  ret i64 0
}
define i64 @rt_m_task_start() {
entry:
  %t7121 = alloca i64
  %t7124 = alloca i64
  %t7125 = alloca i64
  %t7128 = alloca i64
  %t7129 = alloca i64
  %t7132 = alloca i64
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
  store i64 119, ptr %t7121
  %r7122 = load i64, ptr %t7121
  %r7123 = call i64 @rt_err(i64 %r7122)
  store i64 %r7123, ptr %t7124
  store i64 111, ptr %t7125
  %r7126 = load i64, ptr %t7125
  %r7127 = call i64 @rt_err(i64 %r7126)
  store i64 %r7127, ptr %t7128
  store i64 114, ptr %t7129
  %r7130 = load i64, ptr %t7129
  %r7131 = call i64 @rt_err(i64 %r7130)
  store i64 %r7131, ptr %t7132
  store i64 107, ptr %t7133
  %r7134 = load i64, ptr %t7133
  %r7135 = call i64 @rt_err(i64 %r7134)
  store i64 %r7135, ptr %t7136
  store i64 101, ptr %t7137
  %r7138 = load i64, ptr %t7137
  %r7139 = call i64 @rt_err(i64 %r7138)
  store i64 %r7139, ptr %t7140
  store i64 114, ptr %t7141
  %r7142 = load i64, ptr %t7141
  %r7143 = call i64 @rt_err(i64 %r7142)
  store i64 %r7143, ptr %t7144
  store i64 32, ptr %t7145
  %r7146 = load i64, ptr %t7145
  %r7147 = call i64 @rt_err(i64 %r7146)
  store i64 %r7147, ptr %t7148
  store i64 99, ptr %t7149
  %r7150 = load i64, ptr %t7149
  %r7151 = call i64 @rt_err(i64 %r7150)
  store i64 %r7151, ptr %t7152
  store i64 114, ptr %t7153
  %r7154 = load i64, ptr %t7153
  %r7155 = call i64 @rt_err(i64 %r7154)
  store i64 %r7155, ptr %t7156
  store i64 101, ptr %t7157
  %r7158 = load i64, ptr %t7157
  %r7159 = call i64 @rt_err(i64 %r7158)
  store i64 %r7159, ptr %t7160
  store i64 97, ptr %t7161
  %r7162 = load i64, ptr %t7161
  %r7163 = call i64 @rt_err(i64 %r7162)
  store i64 %r7163, ptr %t7164
  store i64 116, ptr %t7165
  %r7166 = load i64, ptr %t7165
  %r7167 = call i64 @rt_err(i64 %r7166)
  store i64 %r7167, ptr %t7168
  store i64 105, ptr %t7169
  %r7170 = load i64, ptr %t7169
  %r7171 = call i64 @rt_err(i64 %r7170)
  store i64 %r7171, ptr %t7172
  store i64 111, ptr %t7173
  %r7174 = load i64, ptr %t7173
  %r7175 = call i64 @rt_err(i64 %r7174)
  store i64 %r7175, ptr %t7176
  store i64 110, ptr %t7177
  %r7178 = load i64, ptr %t7177
  %r7179 = call i64 @rt_err(i64 %r7178)
  store i64 %r7179, ptr %t7180
  store i64 32, ptr %t7181
  %r7182 = load i64, ptr %t7181
  %r7183 = call i64 @rt_err(i64 %r7182)
  store i64 %r7183, ptr %t7184
  store i64 102, ptr %t7185
  %r7186 = load i64, ptr %t7185
  %r7187 = call i64 @rt_err(i64 %r7186)
  store i64 %r7187, ptr %t7188
  store i64 97, ptr %t7189
  %r7190 = load i64, ptr %t7189
  %r7191 = call i64 @rt_err(i64 %r7190)
  store i64 %r7191, ptr %t7192
  store i64 105, ptr %t7193
  %r7194 = load i64, ptr %t7193
  %r7195 = call i64 @rt_err(i64 %r7194)
  store i64 %r7195, ptr %t7196
  store i64 108, ptr %t7197
  %r7198 = load i64, ptr %t7197
  %r7199 = call i64 @rt_err(i64 %r7198)
  store i64 %r7199, ptr %t7200
  store i64 101, ptr %t7201
  %r7202 = load i64, ptr %t7201
  %r7203 = call i64 @rt_err(i64 %r7202)
  store i64 %r7203, ptr %t7204
  store i64 100, ptr %t7205
  %r7206 = load i64, ptr %t7205
  %r7207 = call i64 @rt_err(i64 %r7206)
  store i64 %r7207, ptr %t7208
  ret i64 0
}
define i64 @rt_m_task_join() {
entry:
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
  store i64 106, ptr %t7209
  %r7210 = load i64, ptr %t7209
  %r7211 = call i64 @rt_err(i64 %r7210)
  store i64 %r7211, ptr %t7212
  store i64 111, ptr %t7213
  %r7214 = load i64, ptr %t7213
  %r7215 = call i64 @rt_err(i64 %r7214)
  store i64 %r7215, ptr %t7216
  store i64 105, ptr %t7217
  %r7218 = load i64, ptr %t7217
  %r7219 = call i64 @rt_err(i64 %r7218)
  store i64 %r7219, ptr %t7220
  store i64 110, ptr %t7221
  %r7222 = load i64, ptr %t7221
  %r7223 = call i64 @rt_err(i64 %r7222)
  store i64 %r7223, ptr %t7224
  store i64 32, ptr %t7225
  %r7226 = load i64, ptr %t7225
  %r7227 = call i64 @rt_err(i64 %r7226)
  store i64 %r7227, ptr %t7228
  store i64 102, ptr %t7229
  %r7230 = load i64, ptr %t7229
  %r7231 = call i64 @rt_err(i64 %r7230)
  store i64 %r7231, ptr %t7232
  store i64 97, ptr %t7233
  %r7234 = load i64, ptr %t7233
  %r7235 = call i64 @rt_err(i64 %r7234)
  store i64 %r7235, ptr %t7236
  store i64 105, ptr %t7237
  %r7238 = load i64, ptr %t7237
  %r7239 = call i64 @rt_err(i64 %r7238)
  store i64 %r7239, ptr %t7240
  store i64 108, ptr %t7241
  %r7242 = load i64, ptr %t7241
  %r7243 = call i64 @rt_err(i64 %r7242)
  store i64 %r7243, ptr %t7244
  store i64 101, ptr %t7245
  %r7246 = load i64, ptr %t7245
  %r7247 = call i64 @rt_err(i64 %r7246)
  store i64 %r7247, ptr %t7248
  store i64 100, ptr %t7249
  %r7250 = load i64, ptr %t7249
  %r7251 = call i64 @rt_err(i64 %r7250)
  store i64 %r7251, ptr %t7252
  ret i64 0
}
define i64 @rt_m_sig_alloc() {
entry:
  %t7253 = alloca i64
  %t7256 = alloca i64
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
  %t7345 = alloca i64
  %t7348 = alloca i64
  store i64 115, ptr %t7253
  %r7254 = load i64, ptr %t7253
  %r7255 = call i64 @rt_err(i64 %r7254)
  store i64 %r7255, ptr %t7256
  store i64 105, ptr %t7257
  %r7258 = load i64, ptr %t7257
  %r7259 = call i64 @rt_err(i64 %r7258)
  store i64 %r7259, ptr %t7260
  store i64 103, ptr %t7261
  %r7262 = load i64, ptr %t7261
  %r7263 = call i64 @rt_err(i64 %r7262)
  store i64 %r7263, ptr %t7264
  store i64 110, ptr %t7265
  %r7266 = load i64, ptr %t7265
  %r7267 = call i64 @rt_err(i64 %r7266)
  store i64 %r7267, ptr %t7268
  store i64 97, ptr %t7269
  %r7270 = load i64, ptr %t7269
  %r7271 = call i64 @rt_err(i64 %r7270)
  store i64 %r7271, ptr %t7272
  store i64 108, ptr %t7273
  %r7274 = load i64, ptr %t7273
  %r7275 = call i64 @rt_err(i64 %r7274)
  store i64 %r7275, ptr %t7276
  store i64 32, ptr %t7277
  %r7278 = load i64, ptr %t7277
  %r7279 = call i64 @rt_err(i64 %r7278)
  store i64 %r7279, ptr %t7280
  store i64 97, ptr %t7281
  %r7282 = load i64, ptr %t7281
  %r7283 = call i64 @rt_err(i64 %r7282)
  store i64 %r7283, ptr %t7284
  store i64 108, ptr %t7285
  %r7286 = load i64, ptr %t7285
  %r7287 = call i64 @rt_err(i64 %r7286)
  store i64 %r7287, ptr %t7288
  store i64 108, ptr %t7289
  %r7290 = load i64, ptr %t7289
  %r7291 = call i64 @rt_err(i64 %r7290)
  store i64 %r7291, ptr %t7292
  store i64 111, ptr %t7293
  %r7294 = load i64, ptr %t7293
  %r7295 = call i64 @rt_err(i64 %r7294)
  store i64 %r7295, ptr %t7296
  store i64 99, ptr %t7297
  %r7298 = load i64, ptr %t7297
  %r7299 = call i64 @rt_err(i64 %r7298)
  store i64 %r7299, ptr %t7300
  store i64 97, ptr %t7301
  %r7302 = load i64, ptr %t7301
  %r7303 = call i64 @rt_err(i64 %r7302)
  store i64 %r7303, ptr %t7304
  store i64 116, ptr %t7305
  %r7306 = load i64, ptr %t7305
  %r7307 = call i64 @rt_err(i64 %r7306)
  store i64 %r7307, ptr %t7308
  store i64 105, ptr %t7309
  %r7310 = load i64, ptr %t7309
  %r7311 = call i64 @rt_err(i64 %r7310)
  store i64 %r7311, ptr %t7312
  store i64 111, ptr %t7313
  %r7314 = load i64, ptr %t7313
  %r7315 = call i64 @rt_err(i64 %r7314)
  store i64 %r7315, ptr %t7316
  store i64 110, ptr %t7317
  %r7318 = load i64, ptr %t7317
  %r7319 = call i64 @rt_err(i64 %r7318)
  store i64 %r7319, ptr %t7320
  store i64 32, ptr %t7321
  %r7322 = load i64, ptr %t7321
  %r7323 = call i64 @rt_err(i64 %r7322)
  store i64 %r7323, ptr %t7324
  store i64 102, ptr %t7325
  %r7326 = load i64, ptr %t7325
  %r7327 = call i64 @rt_err(i64 %r7326)
  store i64 %r7327, ptr %t7328
  store i64 97, ptr %t7329
  %r7330 = load i64, ptr %t7329
  %r7331 = call i64 @rt_err(i64 %r7330)
  store i64 %r7331, ptr %t7332
  store i64 105, ptr %t7333
  %r7334 = load i64, ptr %t7333
  %r7335 = call i64 @rt_err(i64 %r7334)
  store i64 %r7335, ptr %t7336
  store i64 108, ptr %t7337
  %r7338 = load i64, ptr %t7337
  %r7339 = call i64 @rt_err(i64 %r7338)
  store i64 %r7339, ptr %t7340
  store i64 101, ptr %t7341
  %r7342 = load i64, ptr %t7341
  %r7343 = call i64 @rt_err(i64 %r7342)
  store i64 %r7343, ptr %t7344
  store i64 100, ptr %t7345
  %r7346 = load i64, ptr %t7345
  %r7347 = call i64 @rt_err(i64 %r7346)
  store i64 %r7347, ptr %t7348
  ret i64 0
}
define i64 @rt_m_sig_wait() {
entry:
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
  store i64 115, ptr %t7349
  %r7350 = load i64, ptr %t7349
  %r7351 = call i64 @rt_err(i64 %r7350)
  store i64 %r7351, ptr %t7352
  store i64 105, ptr %t7353
  %r7354 = load i64, ptr %t7353
  %r7355 = call i64 @rt_err(i64 %r7354)
  store i64 %r7355, ptr %t7356
  store i64 103, ptr %t7357
  %r7358 = load i64, ptr %t7357
  %r7359 = call i64 @rt_err(i64 %r7358)
  store i64 %r7359, ptr %t7360
  store i64 110, ptr %t7361
  %r7362 = load i64, ptr %t7361
  %r7363 = call i64 @rt_err(i64 %r7362)
  store i64 %r7363, ptr %t7364
  store i64 97, ptr %t7365
  %r7366 = load i64, ptr %t7365
  %r7367 = call i64 @rt_err(i64 %r7366)
  store i64 %r7367, ptr %t7368
  store i64 108, ptr %t7369
  %r7370 = load i64, ptr %t7369
  %r7371 = call i64 @rt_err(i64 %r7370)
  store i64 %r7371, ptr %t7372
  store i64 32, ptr %t7373
  %r7374 = load i64, ptr %t7373
  %r7375 = call i64 @rt_err(i64 %r7374)
  store i64 %r7375, ptr %t7376
  store i64 119, ptr %t7377
  %r7378 = load i64, ptr %t7377
  %r7379 = call i64 @rt_err(i64 %r7378)
  store i64 %r7379, ptr %t7380
  store i64 97, ptr %t7381
  %r7382 = load i64, ptr %t7381
  %r7383 = call i64 @rt_err(i64 %r7382)
  store i64 %r7383, ptr %t7384
  store i64 105, ptr %t7385
  %r7386 = load i64, ptr %t7385
  %r7387 = call i64 @rt_err(i64 %r7386)
  store i64 %r7387, ptr %t7388
  store i64 116, ptr %t7389
  %r7390 = load i64, ptr %t7389
  %r7391 = call i64 @rt_err(i64 %r7390)
  store i64 %r7391, ptr %t7392
  store i64 32, ptr %t7393
  %r7394 = load i64, ptr %t7393
  %r7395 = call i64 @rt_err(i64 %r7394)
  store i64 %r7395, ptr %t7396
  store i64 102, ptr %t7397
  %r7398 = load i64, ptr %t7397
  %r7399 = call i64 @rt_err(i64 %r7398)
  store i64 %r7399, ptr %t7400
  store i64 97, ptr %t7401
  %r7402 = load i64, ptr %t7401
  %r7403 = call i64 @rt_err(i64 %r7402)
  store i64 %r7403, ptr %t7404
  store i64 105, ptr %t7405
  %r7406 = load i64, ptr %t7405
  %r7407 = call i64 @rt_err(i64 %r7406)
  store i64 %r7407, ptr %t7408
  store i64 108, ptr %t7409
  %r7410 = load i64, ptr %t7409
  %r7411 = call i64 @rt_err(i64 %r7410)
  store i64 %r7411, ptr %t7412
  store i64 101, ptr %t7413
  %r7414 = load i64, ptr %t7413
  %r7415 = call i64 @rt_err(i64 %r7414)
  store i64 %r7415, ptr %t7416
  store i64 100, ptr %t7417
  %r7418 = load i64, ptr %t7417
  %r7419 = call i64 @rt_err(i64 %r7418)
  store i64 %r7419, ptr %t7420
  ret i64 0
}
define i64 @rt_m_task_leak() {
entry:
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
  store i64 116, ptr %t7421
  %r7422 = load i64, ptr %t7421
  %r7423 = call i64 @rt_err(i64 %r7422)
  store i64 %r7423, ptr %t7424
  store i64 114, ptr %t7425
  %r7426 = load i64, ptr %t7425
  %r7427 = call i64 @rt_err(i64 %r7426)
  store i64 %r7427, ptr %t7428
  store i64 97, ptr %t7429
  %r7430 = load i64, ptr %t7429
  %r7431 = call i64 @rt_err(i64 %r7430)
  store i64 %r7431, ptr %t7432
  store i64 105, ptr %t7433
  %r7434 = load i64, ptr %t7433
  %r7435 = call i64 @rt_err(i64 %r7434)
  store i64 %r7435, ptr %t7436
  store i64 110, ptr %t7437
  %r7438 = load i64, ptr %t7437
  %r7439 = call i64 @rt_err(i64 %r7438)
  store i64 %r7439, ptr %t7440
  store i64 45, ptr %t7441
  %r7442 = load i64, ptr %t7441
  %r7443 = call i64 @rt_err(i64 %r7442)
  store i64 %r7443, ptr %t7444
  store i64 115, ptr %t7445
  %r7446 = load i64, ptr %t7445
  %r7447 = call i64 @rt_err(i64 %r7446)
  store i64 %r7447, ptr %t7448
  store i64 116, ptr %t7449
  %r7450 = load i64, ptr %t7449
  %r7451 = call i64 @rt_err(i64 %r7450)
  store i64 %r7451, ptr %t7452
  store i64 97, ptr %t7453
  %r7454 = load i64, ptr %t7453
  %r7455 = call i64 @rt_err(i64 %r7454)
  store i64 %r7455, ptr %t7456
  store i64 116, ptr %t7457
  %r7458 = load i64, ptr %t7457
  %r7459 = call i64 @rt_err(i64 %r7458)
  store i64 %r7459, ptr %t7460
  store i64 115, ptr %t7461
  %r7462 = load i64, ptr %t7461
  %r7463 = call i64 @rt_err(i64 %r7462)
  store i64 %r7463, ptr %t7464
  store i64 58, ptr %t7465
  %r7466 = load i64, ptr %t7465
  %r7467 = call i64 @rt_err(i64 %r7466)
  store i64 %r7467, ptr %t7468
  store i64 32, ptr %t7469
  %r7470 = load i64, ptr %t7469
  %r7471 = call i64 @rt_err(i64 %r7470)
  store i64 %r7471, ptr %t7472
  store i64 116, ptr %t7473
  %r7474 = load i64, ptr %t7473
  %r7475 = call i64 @rt_err(i64 %r7474)
  store i64 %r7475, ptr %t7476
  store i64 97, ptr %t7477
  %r7478 = load i64, ptr %t7477
  %r7479 = call i64 @rt_err(i64 %r7478)
  store i64 %r7479, ptr %t7480
  store i64 115, ptr %t7481
  %r7482 = load i64, ptr %t7481
  %r7483 = call i64 @rt_err(i64 %r7482)
  store i64 %r7483, ptr %t7484
  store i64 107, ptr %t7485
  %r7486 = load i64, ptr %t7485
  %r7487 = call i64 @rt_err(i64 %r7486)
  store i64 %r7487, ptr %t7488
  store i64 32, ptr %t7489
  %r7490 = load i64, ptr %t7489
  %r7491 = call i64 @rt_err(i64 %r7490)
  store i64 %r7491, ptr %t7492
  store i64 108, ptr %t7493
  %r7494 = load i64, ptr %t7493
  %r7495 = call i64 @rt_err(i64 %r7494)
  store i64 %r7495, ptr %t7496
  store i64 101, ptr %t7497
  %r7498 = load i64, ptr %t7497
  %r7499 = call i64 @rt_err(i64 %r7498)
  store i64 %r7499, ptr %t7500
  store i64 97, ptr %t7501
  %r7502 = load i64, ptr %t7501
  %r7503 = call i64 @rt_err(i64 %r7502)
  store i64 %r7503, ptr %t7504
  store i64 107, ptr %t7505
  %r7506 = load i64, ptr %t7505
  %r7507 = call i64 @rt_err(i64 %r7506)
  store i64 %r7507, ptr %t7508
  store i64 32, ptr %t7509
  %r7510 = load i64, ptr %t7509
  %r7511 = call i64 @rt_err(i64 %r7510)
  store i64 %r7511, ptr %t7512
  store i64 115, ptr %t7513
  %r7514 = load i64, ptr %t7513
  %r7515 = call i64 @rt_err(i64 %r7514)
  store i64 %r7515, ptr %t7516
  store i64 116, ptr %t7517
  %r7518 = load i64, ptr %t7517
  %r7519 = call i64 @rt_err(i64 %r7518)
  store i64 %r7519, ptr %t7520
  store i64 114, ptr %t7521
  %r7522 = load i64, ptr %t7521
  %r7523 = call i64 @rt_err(i64 %r7522)
  store i64 %r7523, ptr %t7524
  store i64 105, ptr %t7525
  %r7526 = load i64, ptr %t7525
  %r7527 = call i64 @rt_err(i64 %r7526)
  store i64 %r7527, ptr %t7528
  store i64 110, ptr %t7529
  %r7530 = load i64, ptr %t7529
  %r7531 = call i64 @rt_err(i64 %r7530)
  store i64 %r7531, ptr %t7532
  store i64 103, ptr %t7533
  %r7534 = load i64, ptr %t7533
  %r7535 = call i64 @rt_err(i64 %r7534)
  store i64 %r7535, ptr %t7536
  store i64 115, ptr %t7537
  %r7538 = load i64, ptr %t7537
  %r7539 = call i64 @rt_err(i64 %r7538)
  store i64 %r7539, ptr %t7540
  store i64 61, ptr %t7541
  %r7542 = load i64, ptr %t7541
  %r7543 = call i64 @rt_err(i64 %r7542)
  store i64 %r7543, ptr %t7544
  ret i64 0
}
define i64 @rt_task_fail() {
entry:
  %t7546 = alloca i64
  %r7545 = call i64 @rt_die()
  store i64 %r7545, ptr %t7546
  %r7547 = load i64, ptr %t7546
  ret i64 %r7547
}
define i64 @rt_shared(i64 %a161) {
entry:
  %t7548 = alloca i64
  %t7550 = alloca i64
  %t7552 = alloca i64
  %t7554 = alloca i64
  %t7556 = alloca i64
  %t7557 = alloca i64
  %t7561 = alloca i64
  %t7565 = alloca i64
  %t7568 = alloca i64
  store i64 %a161, ptr %t7548
  %r7549 = call i64 @tr_shared()
  store i64 %r7549, ptr %t7550
  %r7551 = load i64, ptr %t7550
  store i64 %r7551, ptr %t7552
  %r7553 = load i64, ptr %t7552
  store i64 %r7553, ptr %t7554
  %r7555 = load i64, ptr %t7548
  store i64 %r7555, ptr %t7556
  store i64 8, ptr %t7557
  %r7558 = load i64, ptr %t7556
  %r7559 = load i64, ptr %t7557
  %r7560 = call i64 @rt_wmul(i64 %r7558, i64 %r7559, i64 7)
  store i64 %r7560, ptr %t7561
  %r7562 = load i64, ptr %t7554
  %r7563 = load i64, ptr %t7561
  %r7564 = call i64 @rt_wadd(i64 %r7562, i64 %r7563, i64 7)
  store i64 %r7564, ptr %t7565
  %r7566 = load i64, ptr %t7565
  %r7567 = call i64 @rt_peek(i64 %r7566)
  store i64 %r7567, ptr %t7568
  %r7569 = load i64, ptr %t7568
  ret i64 %r7569
}
define i64 @rt_set_shared(i64 %a162,i64 %a163) {
entry:
  %t7570 = alloca i64
  %t7571 = alloca i64
  %t7573 = alloca i64
  %t7575 = alloca i64
  %t7577 = alloca i64
  %t7579 = alloca i64
  %t7580 = alloca i64
  %t7584 = alloca i64
  %t7588 = alloca i64
  %t7591 = alloca i64
  %t7594 = alloca i64
  store i64 %a162, ptr %t7570
  store i64 %a163, ptr %t7571
  %r7572 = call i64 @tr_shared()
  store i64 %r7572, ptr %t7573
  %r7574 = load i64, ptr %t7573
  store i64 %r7574, ptr %t7575
  %r7576 = load i64, ptr %t7575
  store i64 %r7576, ptr %t7577
  %r7578 = load i64, ptr %t7570
  store i64 %r7578, ptr %t7579
  store i64 8, ptr %t7580
  %r7581 = load i64, ptr %t7579
  %r7582 = load i64, ptr %t7580
  %r7583 = call i64 @rt_wmul(i64 %r7581, i64 %r7582, i64 7)
  store i64 %r7583, ptr %t7584
  %r7585 = load i64, ptr %t7577
  %r7586 = load i64, ptr %t7584
  %r7587 = call i64 @rt_wadd(i64 %r7585, i64 %r7586, i64 7)
  store i64 %r7587, ptr %t7588
  %r7589 = load i64, ptr %t7588
  %r7590 = load i64, ptr %t7571
  store i64 %r7590, ptr %t7591
  %r7592 = load i64, ptr %t7591
  %r7593 = call i64 @rt_poke(i64 %r7589,i64 %r7592)
  store i64 %r7593, ptr %t7594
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
  %t7595 = alloca i64
  %t7598 = alloca i64
  %t7599 = alloca i64
  %t7604 = alloca i64
  %t7611 = alloca i64
  %t7613 = alloca i64
  %t7616 = alloca i64
  %t7607 = alloca i64
  store i64 2, ptr %t7595
  %r7596 = load i64, ptr %t7595
  %r7597 = call i64 @rt_shared(i64 %r7596)
  store i64 %r7597, ptr %t7598
  store i64 0, ptr %t7599
  %r7600 = load i64, ptr %t7598
  %r7601 = load i64, ptr %t7599
  %r7602 = icmp eq i64 %r7600, %r7601
  %r7603 = zext i1 %r7602 to i64
  store i64 %r7603, ptr %t7604
  %r7605 = load i64, ptr %t7604
  %r7606 = icmp ne i64 %r7605, 0
  store i64 zeroinitializer, ptr %t7607
  br i1 %r7606, label %L7608, label %L7610
L7608:
  call void @tr_sync_init()
  store i64 2, ptr %t7611
  %r7612 = load i64, ptr %t7611
  store i64 1, ptr %t7613
  %r7614 = load i64, ptr %t7613
  %r7615 = call i64 @rt_set_shared(i64 %r7612,i64 %r7614)
  store i64 %r7615, ptr %t7616
  store i64 0, ptr %t7607
  br label %L7610
L7610:
  %r7617 = load i64, ptr %t7607
  ret i64 %r7617
}
define i64 @rt_task_spawn(i64 %a164,i64 %a165,i64 %a166) {
entry:
  %t7618 = alloca i64
  %t7619 = alloca i64
  %t7620 = alloca i64
  %t7622 = alloca i64
  %t7623 = alloca i64
  %t7628 = alloca i64
  %t7630 = alloca i64
  %t7636 = alloca i64
  %t7637 = alloca i64
  %t7642 = alloca i64
  %t7645 = alloca i64
  %t7651 = alloca i64
  %t7652 = alloca i64
  %t7657 = alloca i64
  %t7659 = alloca i64
  %t7665 = alloca i64
  %t7666 = alloca i64
  %t7671 = alloca i64
  %t7681 = alloca i64
  %t7683 = alloca i64
  %t7685 = alloca i64
  %t7676 = alloca i64
  %t7689 = alloca i64
  %t7690 = alloca i64
  %t7694 = alloca i64
  %t7696 = alloca i64
  %t7698 = alloca i64
  %t7699 = alloca i64
  %t7704 = alloca i64
  %t7712 = alloca i64
  %t7714 = alloca i64
  %t7716 = alloca i64
  %t7707 = alloca i64
  %t7720 = alloca i64
  %t7722 = alloca i64
  %t7725 = alloca i64
  %t7727 = alloca i64
  %t7728 = alloca i64
  %t7732 = alloca i64
  %t7734 = alloca i64
  %t7737 = alloca i64
  %t7739 = alloca i64
  %t7740 = alloca i64
  %t7744 = alloca i64
  %t7746 = alloca i64
  %t7749 = alloca i64
  %t7751 = alloca i64
  %t7752 = alloca i64
  %t7756 = alloca i64
  %t7758 = alloca i64
  %t7761 = alloca i64
  %t7763 = alloca i64
  %t7764 = alloca i64
  %t7768 = alloca i64
  %t7771 = alloca i64
  %t7774 = alloca i64
  %t7776 = alloca i64
  %t7777 = alloca i64
  %t7782 = alloca i64
  %t7790 = alloca i64
  %t7791 = alloca i64
  %t7795 = alloca i64
  %t7799 = alloca i64
  %t7801 = alloca i64
  %t7803 = alloca i64
  %t7804 = alloca i64
  %t7809 = alloca i64
  %t7817 = alloca i64
  %t7819 = alloca i64
  %t7821 = alloca i64
  %t7812 = alloca i64
  %t7825 = alloca i64
  %t7828 = alloca i64
  %t7831 = alloca i64
  %t7832 = alloca i64
  %t7836 = alloca i64
  %t7842 = alloca i64
  %t7844 = alloca i64
  %t7845 = alloca i64
  %t7849 = alloca i64
  %t7852 = alloca i64
  %t7855 = alloca i64
  %t7785 = alloca i64
  %t7857 = alloca i64
  %t7860 = alloca i64
  %t7865 = alloca i64
  %t7867 = alloca i64
  %t7869 = alloca i64
  %t7870 = alloca i64
  %t7875 = alloca i64
  %t7883 = alloca i64
  %t7885 = alloca i64
  %t7887 = alloca i64
  %t7878 = alloca i64
  %t7891 = alloca i64
  %t7894 = alloca i64
  %t7897 = alloca i64
  %t7899 = alloca i64
  store i64 %a164, ptr %t7618
  store i64 %a165, ptr %t7619
  store i64 %a166, ptr %t7620
  %r7621 = load i64, ptr %t7620
  store i64 %r7621, ptr %t7622
  store i64 0, ptr %t7623
  %r7624 = load i64, ptr %t7622
  %r7625 = load i64, ptr %t7623
  %r7626 = icmp slt i64 %r7624, %r7625
  %r7627 = zext i1 %r7626 to i64
  store i64 %r7627, ptr %t7628
  %r7629 = load i64, ptr %t7628
  store i64 %r7629, ptr %t7630
  %r7631 = load i64, ptr %t7630
  %r7632 = icmp ne i64 %r7631, 0
  br i1 %r7632, label %L7634, label %L7633
L7633:
  %r7635 = load i64, ptr %t7620
  store i64 %r7635, ptr %t7636
  store i64 64, ptr %t7637
  %r7638 = load i64, ptr %t7636
  %r7639 = load i64, ptr %t7637
  %r7640 = icmp sgt i64 %r7638, %r7639
  %r7641 = zext i1 %r7640 to i64
  store i64 %r7641, ptr %t7642
  %r7643 = load i64, ptr %t7642
  store i64 %r7643, ptr %t7630
  br label %L7634
L7634:
  %r7644 = load i64, ptr %t7630
  store i64 %r7644, ptr %t7645
  %r7646 = load i64, ptr %t7645
  %r7647 = icmp ne i64 %r7646, 0
  br i1 %r7647, label %L7649, label %L7648
L7648:
  %r7650 = load i64, ptr %t7620
  store i64 %r7650, ptr %t7651
  store i64 0, ptr %t7652
  %r7653 = load i64, ptr %t7651
  %r7654 = load i64, ptr %t7652
  %r7655 = icmp sgt i64 %r7653, %r7654
  %r7656 = zext i1 %r7655 to i64
  store i64 %r7656, ptr %t7657
  %r7658 = load i64, ptr %t7657
  store i64 %r7658, ptr %t7659
  %r7660 = load i64, ptr %t7659
  %r7661 = icmp ne i64 %r7660, 0
  br i1 %r7661, label %L7662, label %L7663
L7662:
  %r7664 = load i64, ptr %t7619
  store i64 %r7664, ptr %t7665
  store i64 0, ptr %t7666
  %r7667 = load i64, ptr %t7665
  %r7668 = load i64, ptr %t7666
  %r7669 = icmp eq i64 %r7667, %r7668
  %r7670 = zext i1 %r7669 to i64
  store i64 %r7670, ptr %t7671
  %r7672 = load i64, ptr %t7671
  store i64 %r7672, ptr %t7659
  br label %L7663
L7663:
  %r7673 = load i64, ptr %t7659
  store i64 %r7673, ptr %t7645
  br label %L7649
L7649:
  %r7674 = load i64, ptr %t7645
  %r7675 = icmp ne i64 %r7674, 0
  store i64 zeroinitializer, ptr %t7676
  br i1 %r7675, label %L7677, label %L7679
L7677:
  %r7680 = call i64 @rt_m_prefix()
  store i64 %r7680, ptr %t7681
  %r7682 = call i64 @rt_m_task_args()
  store i64 %r7682, ptr %t7683
  %r7684 = call i64 @rt_task_fail()
  store i64 %r7684, ptr %t7685
  %r7686 = load i64, ptr %t7685
  ret i64 %r7686
L7687:
  store i64 0, ptr %t7676
  br label %L7679
L7679:
  %r7688 = call i64 @rt_task_ready()
  store i64 %r7688, ptr %t7689
  store i64 40, ptr %t7690
  %r7691 = load i64, ptr %t7690
  %r7692 = load i64, ptr %t7690
  %r7693 = call i64 @malloc(i64 %r7692)
  store i64 %r7693, ptr %t7694
  %r7695 = load i64, ptr %t7694
  store i64 %r7695, ptr %t7696
  %r7697 = load i64, ptr %t7696
  store i64 %r7697, ptr %t7698
  store i64 0, ptr %t7699
  %r7700 = load i64, ptr %t7698
  %r7701 = load i64, ptr %t7699
  %r7702 = icmp eq i64 %r7700, %r7701
  %r7703 = zext i1 %r7702 to i64
  store i64 %r7703, ptr %t7704
  %r7705 = load i64, ptr %t7704
  %r7706 = icmp ne i64 %r7705, 0
  store i64 zeroinitializer, ptr %t7707
  br i1 %r7706, label %L7708, label %L7710
L7708:
  %r7711 = call i64 @rt_m_prefix()
  store i64 %r7711, ptr %t7712
  %r7713 = call i64 @rt_m_task_alloc()
  store i64 %r7713, ptr %t7714
  %r7715 = call i64 @rt_task_fail()
  store i64 %r7715, ptr %t7716
  %r7717 = load i64, ptr %t7716
  ret i64 %r7717
L7718:
  store i64 0, ptr %t7707
  br label %L7710
L7710:
  %r7719 = load i64, ptr %t7696
  store i64 %r7719, ptr %t7720
  %r7721 = load i64, ptr %t7720
  store i64 0, ptr %t7722
  %r7723 = load i64, ptr %t7722
  %r7724 = call i64 @rt_poke(i64 %r7721,i64 %r7723)
  store i64 %r7724, ptr %t7725
  %r7726 = load i64, ptr %t7696
  store i64 %r7726, ptr %t7727
  store i64 8, ptr %t7728
  %r7729 = load i64, ptr %t7727
  %r7730 = load i64, ptr %t7728
  %r7731 = call i64 @rt_wadd(i64 %r7729, i64 %r7730, i64 7)
  store i64 %r7731, ptr %t7732
  %r7733 = load i64, ptr %t7732
  store i64 0, ptr %t7734
  %r7735 = load i64, ptr %t7734
  %r7736 = call i64 @rt_poke(i64 %r7733,i64 %r7735)
  store i64 %r7736, ptr %t7737
  %r7738 = load i64, ptr %t7696
  store i64 %r7738, ptr %t7739
  store i64 16, ptr %t7740
  %r7741 = load i64, ptr %t7739
  %r7742 = load i64, ptr %t7740
  %r7743 = call i64 @rt_wadd(i64 %r7741, i64 %r7742, i64 7)
  store i64 %r7743, ptr %t7744
  %r7745 = load i64, ptr %t7744
  store i64 0, ptr %t7746
  %r7747 = load i64, ptr %t7746
  %r7748 = call i64 @rt_poke(i64 %r7745,i64 %r7747)
  store i64 %r7748, ptr %t7749
  %r7750 = load i64, ptr %t7696
  store i64 %r7750, ptr %t7751
  store i64 24, ptr %t7752
  %r7753 = load i64, ptr %t7751
  %r7754 = load i64, ptr %t7752
  %r7755 = call i64 @rt_wadd(i64 %r7753, i64 %r7754, i64 7)
  store i64 %r7755, ptr %t7756
  %r7757 = load i64, ptr %t7756
  store i64 0, ptr %t7758
  %r7759 = load i64, ptr %t7758
  %r7760 = call i64 @rt_poke(i64 %r7757,i64 %r7759)
  store i64 %r7760, ptr %t7761
  %r7762 = load i64, ptr %t7696
  store i64 %r7762, ptr %t7763
  store i64 32, ptr %t7764
  %r7765 = load i64, ptr %t7763
  %r7766 = load i64, ptr %t7764
  %r7767 = call i64 @rt_wadd(i64 %r7765, i64 %r7766, i64 7)
  store i64 %r7767, ptr %t7768
  %r7769 = load i64, ptr %t7768
  %r7770 = load i64, ptr %t7620
  store i64 %r7770, ptr %t7771
  %r7772 = load i64, ptr %t7771
  %r7773 = call i64 @rt_poke(i64 %r7769,i64 %r7772)
  store i64 %r7773, ptr %t7774
  %r7775 = load i64, ptr %t7620
  store i64 %r7775, ptr %t7776
  store i64 0, ptr %t7777
  %r7778 = load i64, ptr %t7776
  %r7779 = load i64, ptr %t7777
  %r7780 = icmp sgt i64 %r7778, %r7779
  %r7781 = zext i1 %r7780 to i64
  store i64 %r7781, ptr %t7782
  %r7783 = load i64, ptr %t7782
  %r7784 = icmp ne i64 %r7783, 0
  store i64 zeroinitializer, ptr %t7785
  br i1 %r7784, label %L7786, label %L7788
L7786:
  %r7789 = load i64, ptr %t7620
  store i64 %r7789, ptr %t7790
  store i64 8, ptr %t7791
  %r7792 = load i64, ptr %t7790
  %r7793 = load i64, ptr %t7791
  %r7794 = call i64 @rt_wmul(i64 %r7792, i64 %r7793, i64 7)
  store i64 %r7794, ptr %t7795
  %r7796 = load i64, ptr %t7795
  %r7797 = load i64, ptr %t7795
  %r7798 = call i64 @malloc(i64 %r7797)
  store i64 %r7798, ptr %t7799
  %r7800 = load i64, ptr %t7799
  store i64 %r7800, ptr %t7801
  %r7802 = load i64, ptr %t7801
  store i64 %r7802, ptr %t7803
  store i64 0, ptr %t7804
  %r7805 = load i64, ptr %t7803
  %r7806 = load i64, ptr %t7804
  %r7807 = icmp eq i64 %r7805, %r7806
  %r7808 = zext i1 %r7807 to i64
  store i64 %r7808, ptr %t7809
  %r7810 = load i64, ptr %t7809
  %r7811 = icmp ne i64 %r7810, 0
  store i64 zeroinitializer, ptr %t7812
  br i1 %r7811, label %L7813, label %L7815
L7813:
  %r7816 = call i64 @rt_m_prefix()
  store i64 %r7816, ptr %t7817
  %r7818 = call i64 @rt_m_task_input()
  store i64 %r7818, ptr %t7819
  %r7820 = call i64 @rt_task_fail()
  store i64 %r7820, ptr %t7821
  %r7822 = load i64, ptr %t7821
  ret i64 %r7822
L7823:
  store i64 0, ptr %t7812
  br label %L7815
L7815:
  %r7824 = load i64, ptr %t7801
  store i64 %r7824, ptr %t7825
  %r7826 = load i64, ptr %t7825
  %r7827 = load i64, ptr %t7619
  store i64 %r7827, ptr %t7828
  %r7829 = load i64, ptr %t7828
  %r7830 = load i64, ptr %t7620
  store i64 %r7830, ptr %t7831
  store i64 8, ptr %t7832
  %r7833 = load i64, ptr %t7831
  %r7834 = load i64, ptr %t7832
  %r7835 = call i64 @rt_wmul(i64 %r7833, i64 %r7834, i64 7)
  store i64 %r7835, ptr %t7836
  %r7837 = load i64, ptr %t7836
  %r7838 = load i64, ptr %t7825
  %r7839 = load i64, ptr %t7828
  %r7840 = load i64, ptr %t7836
  %r7841 = call i64 @memcpy(i64 %r7838, i64 %r7839, i64 %r7840)
  store i64 %r7841, ptr %t7842
  %r7843 = load i64, ptr %t7696
  store i64 %r7843, ptr %t7844
  store i64 8, ptr %t7845
  %r7846 = load i64, ptr %t7844
  %r7847 = load i64, ptr %t7845
  %r7848 = call i64 @rt_wadd(i64 %r7846, i64 %r7847, i64 7)
  store i64 %r7848, ptr %t7849
  %r7850 = load i64, ptr %t7849
  %r7851 = load i64, ptr %t7801
  store i64 %r7851, ptr %t7852
  %r7853 = load i64, ptr %t7852
  %r7854 = call i64 @rt_poke(i64 %r7850,i64 %r7853)
  store i64 %r7854, ptr %t7855
  store i64 0, ptr %t7785
  br label %L7788
L7788:
  %r7856 = load i64, ptr %t7618
  store i64 %r7856, ptr %t7857
  %r7858 = load i64, ptr %t7857
  %r7859 = load i64, ptr %t7696
  store i64 %r7859, ptr %t7860
  %r7861 = load i64, ptr %t7860
  %r7862 = load i64, ptr %t7857
  %r7863 = load i64, ptr %t7860
  %r7864 = call i64 @tr_thread_start(i64 %r7862, i64 %r7863)
  store i64 %r7864, ptr %t7865
  %r7866 = load i64, ptr %t7865
  store i64 %r7866, ptr %t7867
  %r7868 = load i64, ptr %t7867
  store i64 %r7868, ptr %t7869
  store i64 0, ptr %t7870
  %r7871 = load i64, ptr %t7869
  %r7872 = load i64, ptr %t7870
  %r7873 = icmp eq i64 %r7871, %r7872
  %r7874 = zext i1 %r7873 to i64
  store i64 %r7874, ptr %t7875
  %r7876 = load i64, ptr %t7875
  %r7877 = icmp ne i64 %r7876, 0
  store i64 zeroinitializer, ptr %t7878
  br i1 %r7877, label %L7879, label %L7881
L7879:
  %r7882 = call i64 @rt_m_prefix()
  store i64 %r7882, ptr %t7883
  %r7884 = call i64 @rt_m_task_start()
  store i64 %r7884, ptr %t7885
  %r7886 = call i64 @rt_task_fail()
  store i64 %r7886, ptr %t7887
  %r7888 = load i64, ptr %t7887
  ret i64 %r7888
L7889:
  store i64 0, ptr %t7878
  br label %L7881
L7881:
  %r7890 = load i64, ptr %t7696
  store i64 %r7890, ptr %t7891
  %r7892 = load i64, ptr %t7891
  %r7893 = load i64, ptr %t7867
  store i64 %r7893, ptr %t7894
  %r7895 = load i64, ptr %t7894
  %r7896 = call i64 @rt_poke(i64 %r7892,i64 %r7895)
  store i64 %r7896, ptr %t7897
  %r7898 = load i64, ptr %t7696
  store i64 %r7898, ptr %t7899
  %r7900 = load i64, ptr %t7899
  ret i64 %r7900
}
define i64 @rt_task_join(i64 %a167) {
entry:
  %t7901 = alloca i64
  %t7903 = alloca i64
  %t7906 = alloca i64
  %t7910 = alloca i64
  %t7912 = alloca i64
  %t7914 = alloca i64
  %t7915 = alloca i64
  %t7920 = alloca i64
  %t7928 = alloca i64
  %t7930 = alloca i64
  %t7932 = alloca i64
  %t7923 = alloca i64
  %t7936 = alloca i64
  %t7937 = alloca i64
  %t7941 = alloca i64
  %t7944 = alloca i64
  %t7946 = alloca i64
  %t7948 = alloca i64
  %t7949 = alloca i64
  %t7953 = alloca i64
  %t7956 = alloca i64
  %t7957 = alloca i64
  %t7962 = alloca i64
  %t7970 = alloca i64
  %t7971 = alloca i64
  %t7975 = alloca i64
  %t7978 = alloca i64
  %t7965 = alloca i64
  %t7982 = alloca i64
  %t7986 = alloca i64
  store i64 %a167, ptr %t7901
  %r7902 = load i64, ptr %t7901
  store i64 %r7902, ptr %t7903
  %r7904 = load i64, ptr %t7903
  %r7905 = call i64 @rt_peek(i64 %r7904)
  store i64 %r7905, ptr %t7906
  %r7907 = load i64, ptr %t7906
  %r7908 = load i64, ptr %t7906
  %r7909 = call i64 @tr_thread_join(i64 %r7908)
  store i64 %r7909, ptr %t7910
  %r7911 = load i64, ptr %t7910
  store i64 %r7911, ptr %t7912
  %r7913 = load i64, ptr %t7912
  store i64 %r7913, ptr %t7914
  store i64 0, ptr %t7915
  %r7916 = load i64, ptr %t7914
  %r7917 = load i64, ptr %t7915
  %r7918 = icmp eq i64 %r7916, %r7917
  %r7919 = zext i1 %r7918 to i64
  store i64 %r7919, ptr %t7920
  %r7921 = load i64, ptr %t7920
  %r7922 = icmp ne i64 %r7921, 0
  store i64 zeroinitializer, ptr %t7923
  br i1 %r7922, label %L7924, label %L7926
L7924:
  %r7927 = call i64 @rt_m_prefix()
  store i64 %r7927, ptr %t7928
  %r7929 = call i64 @rt_m_task_join()
  store i64 %r7929, ptr %t7930
  %r7931 = call i64 @rt_task_fail()
  store i64 %r7931, ptr %t7932
  %r7933 = load i64, ptr %t7932
  ret i64 %r7933
L7934:
  store i64 0, ptr %t7923
  br label %L7926
L7926:
  %r7935 = load i64, ptr %t7901
  store i64 %r7935, ptr %t7936
  store i64 16, ptr %t7937
  %r7938 = load i64, ptr %t7936
  %r7939 = load i64, ptr %t7937
  %r7940 = call i64 @rt_wadd(i64 %r7938, i64 %r7939, i64 7)
  store i64 %r7940, ptr %t7941
  %r7942 = load i64, ptr %t7941
  %r7943 = call i64 @rt_peek(i64 %r7942)
  store i64 %r7943, ptr %t7944
  %r7945 = load i64, ptr %t7944
  store i64 %r7945, ptr %t7946
  %r7947 = load i64, ptr %t7901
  store i64 %r7947, ptr %t7948
  store i64 8, ptr %t7949
  %r7950 = load i64, ptr %t7948
  %r7951 = load i64, ptr %t7949
  %r7952 = call i64 @rt_wadd(i64 %r7950, i64 %r7951, i64 7)
  store i64 %r7952, ptr %t7953
  %r7954 = load i64, ptr %t7953
  %r7955 = call i64 @rt_peek(i64 %r7954)
  store i64 %r7955, ptr %t7956
  store i64 0, ptr %t7957
  %r7958 = load i64, ptr %t7956
  %r7959 = load i64, ptr %t7957
  %r7960 = icmp ne i64 %r7958, %r7959
  %r7961 = zext i1 %r7960 to i64
  store i64 %r7961, ptr %t7962
  %r7963 = load i64, ptr %t7962
  %r7964 = icmp ne i64 %r7963, 0
  store i64 zeroinitializer, ptr %t7965
  br i1 %r7964, label %L7966, label %L7968
L7966:
  %r7969 = load i64, ptr %t7901
  store i64 %r7969, ptr %t7970
  store i64 8, ptr %t7971
  %r7972 = load i64, ptr %t7970
  %r7973 = load i64, ptr %t7971
  %r7974 = call i64 @rt_wadd(i64 %r7972, i64 %r7973, i64 7)
  store i64 %r7974, ptr %t7975
  %r7976 = load i64, ptr %t7975
  %r7977 = call i64 @rt_peek(i64 %r7976)
  store i64 %r7977, ptr %t7978
  %r7979 = load i64, ptr %t7978
  %r7980 = load i64, ptr %t7978
  call void @free(i64 %r7980)
  store i64 0, ptr %t7965
  br label %L7968
L7968:
  %r7981 = load i64, ptr %t7901
  store i64 %r7981, ptr %t7982
  %r7983 = load i64, ptr %t7982
  %r7984 = load i64, ptr %t7982
  call void @free(i64 %r7984)
  %r7985 = load i64, ptr %t7946
  store i64 %r7985, ptr %t7986
  %r7987 = load i64, ptr %t7986
  ret i64 %r7987
}
define i64 @rt_task_cancel(i64 %a168) {
entry:
  %t7988 = alloca i64
  %t7990 = alloca i64
  %t7992 = alloca i64
  %t7993 = alloca i64
  %t7997 = alloca i64
  %t7999 = alloca i64
  %t8002 = alloca i64
  %t8004 = alloca i64
  %t8006 = alloca i64
  %t8009 = alloca i64
  %t8010 = alloca i64
  store i64 %a168, ptr %t7988
  %r7989 = call i64 @rt_lock()
  store i64 %r7989, ptr %t7990
  %r7991 = load i64, ptr %t7988
  store i64 %r7991, ptr %t7992
  store i64 24, ptr %t7993
  %r7994 = load i64, ptr %t7992
  %r7995 = load i64, ptr %t7993
  %r7996 = call i64 @rt_wadd(i64 %r7994, i64 %r7995, i64 7)
  store i64 %r7996, ptr %t7997
  %r7998 = load i64, ptr %t7997
  store i64 1, ptr %t7999
  %r8000 = load i64, ptr %t7999
  %r8001 = call i64 @rt_poke(i64 %r7998,i64 %r8000)
  store i64 %r8001, ptr %t8002
  %r8003 = call i64 @rt_unlock()
  store i64 %r8003, ptr %t8004
  %r8005 = load i64, ptr %t7988
  store i64 %r8005, ptr %t8006
  %r8007 = load i64, ptr %t8006
  %r8008 = call i64 @rt_task_join(i64 %r8007)
  store i64 %r8008, ptr %t8009
  store i64 0, ptr %t8010
  %r8011 = load i64, ptr %t8010
  ret i64 %r8011
}
define i64 @rt_task_cancelled() {
entry:
  %t8012 = alloca i64
  %t8015 = alloca i64
  %t8017 = alloca i64
  %t8019 = alloca i64
  %t8020 = alloca i64
  %t8025 = alloca i64
  %t8032 = alloca i64
  %t8028 = alloca i64
  %t8036 = alloca i64
  %t8038 = alloca i64
  %t8039 = alloca i64
  %t8043 = alloca i64
  %t8046 = alloca i64
  %t8048 = alloca i64
  %t8050 = alloca i64
  %t8052 = alloca i64
  %t8053 = alloca i64
  %t8058 = alloca i64
  %t8065 = alloca i64
  %t8061 = alloca i64
  %t8068 = alloca i64
  store i64 14, ptr %t8012
  %r8013 = load i64, ptr %t8012
  %r8014 = call i64 @rt_st(i64 %r8013)
  store i64 %r8014, ptr %t8015
  %r8016 = load i64, ptr %t8015
  store i64 %r8016, ptr %t8017
  %r8018 = load i64, ptr %t8017
  store i64 %r8018, ptr %t8019
  store i64 0, ptr %t8020
  %r8021 = load i64, ptr %t8019
  %r8022 = load i64, ptr %t8020
  %r8023 = icmp eq i64 %r8021, %r8022
  %r8024 = zext i1 %r8023 to i64
  store i64 %r8024, ptr %t8025
  %r8026 = load i64, ptr %t8025
  %r8027 = icmp ne i64 %r8026, 0
  store i64 zeroinitializer, ptr %t8028
  br i1 %r8027, label %L8029, label %L8031
L8029:
  store i64 0, ptr %t8032
  %r8033 = load i64, ptr %t8032
  ret i64 %r8033
L8034:
  store i64 0, ptr %t8028
  br label %L8031
L8031:
  %r8035 = call i64 @rt_lock()
  store i64 %r8035, ptr %t8036
  %r8037 = load i64, ptr %t8017
  store i64 %r8037, ptr %t8038
  store i64 24, ptr %t8039
  %r8040 = load i64, ptr %t8038
  %r8041 = load i64, ptr %t8039
  %r8042 = call i64 @rt_wadd(i64 %r8040, i64 %r8041, i64 7)
  store i64 %r8042, ptr %t8043
  %r8044 = load i64, ptr %t8043
  %r8045 = call i64 @rt_peek(i64 %r8044)
  store i64 %r8045, ptr %t8046
  %r8047 = load i64, ptr %t8046
  store i64 %r8047, ptr %t8048
  %r8049 = call i64 @rt_unlock()
  store i64 %r8049, ptr %t8050
  %r8051 = load i64, ptr %t8048
  store i64 %r8051, ptr %t8052
  store i64 0, ptr %t8053
  %r8054 = load i64, ptr %t8052
  %r8055 = load i64, ptr %t8053
  %r8056 = icmp ne i64 %r8054, %r8055
  %r8057 = zext i1 %r8056 to i64
  store i64 %r8057, ptr %t8058
  %r8059 = load i64, ptr %t8058
  %r8060 = icmp ne i64 %r8059, 0
  store i64 zeroinitializer, ptr %t8061
  br i1 %r8060, label %L8062, label %L8064
L8062:
  store i64 1, ptr %t8065
  %r8066 = load i64, ptr %t8065
  ret i64 %r8066
L8067:
  store i64 0, ptr %t8061
  br label %L8064
L8064:
  store i64 0, ptr %t8068
  %r8069 = load i64, ptr %t8068
  ret i64 %r8069
}
define i64 @rt_task_enter(i64 %a169) {
entry:
  %t8070 = alloca i64
  %t8071 = alloca i64
  %t8074 = alloca i64
  %t8077 = alloca i64
  %t8078 = alloca i64
  store i64 %a169, ptr %t8070
  store i64 14, ptr %t8071
  %r8072 = load i64, ptr %t8071
  %r8073 = load i64, ptr %t8070
  store i64 %r8073, ptr %t8074
  %r8075 = load i64, ptr %t8074
  %r8076 = call i64 @rt_set_st(i64 %r8072,i64 %r8075)
  store i64 %r8076, ptr %t8077
  store i64 0, ptr %t8078
  %r8079 = load i64, ptr %t8078
  ret i64 %r8079
}
define i64 @rt_task_cells(i64 %a170) {
entry:
  %t8080 = alloca i64
  %t8082 = alloca i64
  %t8083 = alloca i64
  %t8087 = alloca i64
  %t8090 = alloca i64
  store i64 %a170, ptr %t8080
  %r8081 = load i64, ptr %t8080
  store i64 %r8081, ptr %t8082
  store i64 8, ptr %t8083
  %r8084 = load i64, ptr %t8082
  %r8085 = load i64, ptr %t8083
  %r8086 = call i64 @rt_wadd(i64 %r8084, i64 %r8085, i64 7)
  store i64 %r8086, ptr %t8087
  %r8088 = load i64, ptr %t8087
  %r8089 = call i64 @rt_peek(i64 %r8088)
  store i64 %r8089, ptr %t8090
  %r8091 = load i64, ptr %t8090
  ret i64 %r8091
}
define i64 @rt_task_leave(i64 %a171,i64 %a172) {
entry:
  %t8092 = alloca i64
  %t8093 = alloca i64
  %t8095 = alloca i64
  %t8096 = alloca i64
  %t8100 = alloca i64
  %t8103 = alloca i64
  %t8106 = alloca i64
  %t8107 = alloca i64
  %t8110 = alloca i64
  %t8111 = alloca i64
  %t8116 = alloca i64
  %t8118 = alloca i64
  %t8123 = alloca i64
  %t8126 = alloca i64
  %t8127 = alloca i64
  %t8132 = alloca i64
  %t8134 = alloca i64
  %t8139 = alloca i64
  %t8142 = alloca i64
  %t8143 = alloca i64
  %t8148 = alloca i64
  %t8151 = alloca i64
  %t8156 = alloca i64
  %t8159 = alloca i64
  %t8160 = alloca i64
  %t8165 = alloca i64
  %t8175 = alloca i64
  %t8176 = alloca i64
  %t8179 = alloca i64
  %t8182 = alloca i64
  %t8184 = alloca i64
  %t8185 = alloca i64
  %t8188 = alloca i64
  %t8191 = alloca i64
  %t8193 = alloca i64
  %t8194 = alloca i64
  %t8197 = alloca i64
  %t8200 = alloca i64
  %t8201 = alloca i64
  %t8204 = alloca i64
  %t8170 = alloca i64
  %t8205 = alloca i64
  %t8208 = alloca i64
  %t8209 = alloca i64
  %t8214 = alloca i64
  %t8221 = alloca i64
  %t8224 = alloca i64
  %t8217 = alloca i64
  %t8227 = alloca i64
  %t8230 = alloca i64
  %t8231 = alloca i64
  %t8236 = alloca i64
  %t8243 = alloca i64
  %t8246 = alloca i64
  %t8239 = alloca i64
  %t8249 = alloca i64
  %t8251 = alloca i64
  %t8254 = alloca i64
  %t8255 = alloca i64
  %t8257 = alloca i64
  %t8260 = alloca i64
  %t8261 = alloca i64
  store i64 %a171, ptr %t8092
  store i64 %a172, ptr %t8093
  %r8094 = load i64, ptr %t8092
  store i64 %r8094, ptr %t8095
  store i64 16, ptr %t8096
  %r8097 = load i64, ptr %t8095
  %r8098 = load i64, ptr %t8096
  %r8099 = call i64 @rt_wadd(i64 %r8097, i64 %r8098, i64 7)
  store i64 %r8099, ptr %t8100
  %r8101 = load i64, ptr %t8100
  %r8102 = load i64, ptr %t8093
  store i64 %r8102, ptr %t8103
  %r8104 = load i64, ptr %t8103
  %r8105 = call i64 @rt_poke(i64 %r8101,i64 %r8104)
  store i64 %r8105, ptr %t8106
  store i64 3, ptr %t8107
  %r8108 = load i64, ptr %t8107
  %r8109 = call i64 @rt_shared(i64 %r8108)
  store i64 %r8109, ptr %t8110
  store i64 0, ptr %t8111
  %r8112 = load i64, ptr %t8110
  %r8113 = load i64, ptr %t8111
  %r8114 = icmp ne i64 %r8112, %r8113
  %r8115 = zext i1 %r8114 to i64
  store i64 %r8115, ptr %t8116
  %r8117 = load i64, ptr %t8116
  store i64 %r8117, ptr %t8118
  %r8119 = load i64, ptr %t8118
  %r8120 = icmp ne i64 %r8119, 0
  br i1 %r8120, label %L8121, label %L8122
L8121:
  store i64 4, ptr %t8123
  %r8124 = load i64, ptr %t8123
  %r8125 = call i64 @rt_st(i64 %r8124)
  store i64 %r8125, ptr %t8126
  store i64 0, ptr %t8127
  %r8128 = load i64, ptr %t8126
  %r8129 = load i64, ptr %t8127
  %r8130 = icmp ne i64 %r8128, %r8129
  %r8131 = zext i1 %r8130 to i64
  store i64 %r8131, ptr %t8132
  %r8133 = load i64, ptr %t8132
  store i64 %r8133, ptr %t8134
  %r8135 = load i64, ptr %t8134
  %r8136 = icmp ne i64 %r8135, 0
  br i1 %r8136, label %L8138, label %L8137
L8137:
  store i64 9, ptr %t8139
  %r8140 = load i64, ptr %t8139
  %r8141 = call i64 @rt_st(i64 %r8140)
  store i64 %r8141, ptr %t8142
  store i64 0, ptr %t8143
  %r8144 = load i64, ptr %t8142
  %r8145 = load i64, ptr %t8143
  %r8146 = icmp ne i64 %r8144, %r8145
  %r8147 = zext i1 %r8146 to i64
  store i64 %r8147, ptr %t8148
  %r8149 = load i64, ptr %t8148
  store i64 %r8149, ptr %t8134
  br label %L8138
L8138:
  %r8150 = load i64, ptr %t8134
  store i64 %r8150, ptr %t8151
  %r8152 = load i64, ptr %t8151
  %r8153 = icmp ne i64 %r8152, 0
  br i1 %r8153, label %L8155, label %L8154
L8154:
  store i64 10, ptr %t8156
  %r8157 = load i64, ptr %t8156
  %r8158 = call i64 @rt_st(i64 %r8157)
  store i64 %r8158, ptr %t8159
  store i64 0, ptr %t8160
  %r8161 = load i64, ptr %t8159
  %r8162 = load i64, ptr %t8160
  %r8163 = icmp ne i64 %r8161, %r8162
  %r8164 = zext i1 %r8163 to i64
  store i64 %r8164, ptr %t8165
  %r8166 = load i64, ptr %t8165
  store i64 %r8166, ptr %t8151
  br label %L8155
L8155:
  %r8167 = load i64, ptr %t8151
  store i64 %r8167, ptr %t8118
  br label %L8122
L8122:
  %r8168 = load i64, ptr %t8118
  %r8169 = icmp ne i64 %r8168, 0
  store i64 zeroinitializer, ptr %t8170
  br i1 %r8169, label %L8171, label %L8173
L8171:
  %r8174 = call i64 @rt_m_task_leak()
  store i64 %r8174, ptr %t8175
  store i64 4, ptr %t8176
  %r8177 = load i64, ptr %t8176
  %r8178 = call i64 @rt_st(i64 %r8177)
  store i64 %r8178, ptr %t8179
  %r8180 = load i64, ptr %t8179
  %r8181 = call i64 @rt_err_int(i64 %r8180)
  store i64 %r8181, ptr %t8182
  %r8183 = call i64 @rt_m_stats_b()
  store i64 %r8183, ptr %t8184
  store i64 9, ptr %t8185
  %r8186 = load i64, ptr %t8185
  %r8187 = call i64 @rt_st(i64 %r8186)
  store i64 %r8187, ptr %t8188
  %r8189 = load i64, ptr %t8188
  %r8190 = call i64 @rt_err_int(i64 %r8189)
  store i64 %r8190, ptr %t8191
  %r8192 = call i64 @rt_m_stats_c()
  store i64 %r8192, ptr %t8193
  store i64 10, ptr %t8194
  %r8195 = load i64, ptr %t8194
  %r8196 = call i64 @rt_st(i64 %r8195)
  store i64 %r8196, ptr %t8197
  %r8198 = load i64, ptr %t8197
  %r8199 = call i64 @rt_err_int(i64 %r8198)
  store i64 %r8199, ptr %t8200
  store i64 10, ptr %t8201
  %r8202 = load i64, ptr %t8201
  %r8203 = call i64 @rt_err(i64 %r8202)
  store i64 %r8203, ptr %t8204
  store i64 0, ptr %t8170
  br label %L8173
L8173:
  store i64 0, ptr %t8205
  %r8206 = load i64, ptr %t8205
  %r8207 = call i64 @rt_st(i64 %r8206)
  store i64 %r8207, ptr %t8208
  store i64 0, ptr %t8209
  %r8210 = load i64, ptr %t8208
  %r8211 = load i64, ptr %t8209
  %r8212 = icmp ne i64 %r8210, %r8211
  %r8213 = zext i1 %r8212 to i64
  store i64 %r8213, ptr %t8214
  %r8215 = load i64, ptr %t8214
  %r8216 = icmp ne i64 %r8215, 0
  store i64 zeroinitializer, ptr %t8217
  br i1 %r8216, label %L8218, label %L8220
L8218:
  store i64 0, ptr %t8221
  %r8222 = load i64, ptr %t8221
  %r8223 = call i64 @rt_st(i64 %r8222)
  store i64 %r8223, ptr %t8224
  %r8225 = load i64, ptr %t8224
  %r8226 = load i64, ptr %t8224
  call void @free(i64 %r8226)
  store i64 0, ptr %t8217
  br label %L8220
L8220:
  store i64 5, ptr %t8227
  %r8228 = load i64, ptr %t8227
  %r8229 = call i64 @rt_st(i64 %r8228)
  store i64 %r8229, ptr %t8230
  store i64 0, ptr %t8231
  %r8232 = load i64, ptr %t8230
  %r8233 = load i64, ptr %t8231
  %r8234 = icmp ne i64 %r8232, %r8233
  %r8235 = zext i1 %r8234 to i64
  store i64 %r8235, ptr %t8236
  %r8237 = load i64, ptr %t8236
  %r8238 = icmp ne i64 %r8237, 0
  store i64 zeroinitializer, ptr %t8239
  br i1 %r8238, label %L8240, label %L8242
L8240:
  store i64 5, ptr %t8243
  %r8244 = load i64, ptr %t8243
  %r8245 = call i64 @rt_st(i64 %r8244)
  store i64 %r8245, ptr %t8246
  %r8247 = load i64, ptr %t8246
  %r8248 = load i64, ptr %t8246
  call void @free(i64 %r8248)
  store i64 0, ptr %t8239
  br label %L8242
L8242:
  store i64 0, ptr %t8249
  %r8250 = load i64, ptr %t8249
  store i64 0, ptr %t8251
  %r8252 = load i64, ptr %t8251
  %r8253 = call i64 @rt_set_st(i64 %r8250,i64 %r8252)
  store i64 %r8253, ptr %t8254
  store i64 5, ptr %t8255
  %r8256 = load i64, ptr %t8255
  store i64 0, ptr %t8257
  %r8258 = load i64, ptr %t8257
  %r8259 = call i64 @rt_set_st(i64 %r8256,i64 %r8258)
  store i64 %r8259, ptr %t8260
  store i64 0, ptr %t8261
  %r8262 = load i64, ptr %t8261
  ret i64 %r8262
}
define i64 @rt_task_emit(i64 %a173,i64 %a174) {
entry:
  %t8263 = alloca i64
  %t8264 = alloca i64
  %t8266 = alloca i64
  %t8267 = alloca i64
  %t8271 = alloca i64
  %t8273 = alloca i64
  %t8275 = alloca i64
  %t8276 = alloca i64
  %t8281 = alloca i64
  %t8289 = alloca i64
  %t8291 = alloca i64
  %t8293 = alloca i64
  %t8284 = alloca i64
  %t8297 = alloca i64
  %t8300 = alloca i64
  %t8303 = alloca i64
  %t8305 = alloca i64
  %t8306 = alloca i64
  %t8310 = alloca i64
  %t8313 = alloca i64
  %t8316 = alloca i64
  %t8318 = alloca i64
  %t8319 = alloca i64
  %t8323 = alloca i64
  %t8325 = alloca i64
  %t8328 = alloca i64
  %t8330 = alloca i64
  %t8331 = alloca i64
  %t8334 = alloca i64
  %t8335 = alloca i64
  %t8340 = alloca i64
  %t8347 = alloca i64
  %t8350 = alloca i64
  %t8353 = alloca i64
  %t8354 = alloca i64
  %t8357 = alloca i64
  %t8358 = alloca i64
  %t8362 = alloca i64
  %t8365 = alloca i64
  %t8368 = alloca i64
  %t8343 = alloca i64
  %t8369 = alloca i64
  %t8372 = alloca i64
  %t8375 = alloca i64
  %t8377 = alloca i64
  %t8378 = alloca i64
  store i64 %a173, ptr %t8263
  store i64 %a174, ptr %t8264
  %r8265 = call i64 @rt_task_ready()
  store i64 %r8265, ptr %t8266
  store i64 24, ptr %t8267
  %r8268 = load i64, ptr %t8267
  %r8269 = load i64, ptr %t8267
  %r8270 = call i64 @malloc(i64 %r8269)
  store i64 %r8270, ptr %t8271
  %r8272 = load i64, ptr %t8271
  store i64 %r8272, ptr %t8273
  %r8274 = load i64, ptr %t8273
  store i64 %r8274, ptr %t8275
  store i64 0, ptr %t8276
  %r8277 = load i64, ptr %t8275
  %r8278 = load i64, ptr %t8276
  %r8279 = icmp eq i64 %r8277, %r8278
  %r8280 = zext i1 %r8279 to i64
  store i64 %r8280, ptr %t8281
  %r8282 = load i64, ptr %t8281
  %r8283 = icmp ne i64 %r8282, 0
  store i64 zeroinitializer, ptr %t8284
  br i1 %r8283, label %L8285, label %L8287
L8285:
  %r8288 = call i64 @rt_m_prefix()
  store i64 %r8288, ptr %t8289
  %r8290 = call i64 @rt_m_sig_alloc()
  store i64 %r8290, ptr %t8291
  %r8292 = call i64 @rt_task_fail()
  store i64 %r8292, ptr %t8293
  %r8294 = load i64, ptr %t8293
  ret i64 %r8294
L8295:
  store i64 0, ptr %t8284
  br label %L8287
L8287:
  %r8296 = load i64, ptr %t8273
  store i64 %r8296, ptr %t8297
  %r8298 = load i64, ptr %t8297
  %r8299 = load i64, ptr %t8263
  store i64 %r8299, ptr %t8300
  %r8301 = load i64, ptr %t8300
  %r8302 = call i64 @rt_poke(i64 %r8298,i64 %r8301)
  store i64 %r8302, ptr %t8303
  %r8304 = load i64, ptr %t8273
  store i64 %r8304, ptr %t8305
  store i64 8, ptr %t8306
  %r8307 = load i64, ptr %t8305
  %r8308 = load i64, ptr %t8306
  %r8309 = call i64 @rt_wadd(i64 %r8307, i64 %r8308, i64 7)
  store i64 %r8309, ptr %t8310
  %r8311 = load i64, ptr %t8310
  %r8312 = load i64, ptr %t8264
  store i64 %r8312, ptr %t8313
  %r8314 = load i64, ptr %t8313
  %r8315 = call i64 @rt_poke(i64 %r8311,i64 %r8314)
  store i64 %r8315, ptr %t8316
  %r8317 = load i64, ptr %t8273
  store i64 %r8317, ptr %t8318
  store i64 16, ptr %t8319
  %r8320 = load i64, ptr %t8318
  %r8321 = load i64, ptr %t8319
  %r8322 = call i64 @rt_wadd(i64 %r8320, i64 %r8321, i64 7)
  store i64 %r8322, ptr %t8323
  %r8324 = load i64, ptr %t8323
  store i64 0, ptr %t8325
  %r8326 = load i64, ptr %t8325
  %r8327 = call i64 @rt_poke(i64 %r8324,i64 %r8326)
  store i64 %r8327, ptr %t8328
  %r8329 = call i64 @rt_lock()
  store i64 %r8329, ptr %t8330
  store i64 1, ptr %t8331
  %r8332 = load i64, ptr %t8331
  %r8333 = call i64 @rt_shared(i64 %r8332)
  store i64 %r8333, ptr %t8334
  store i64 0, ptr %t8335
  %r8336 = load i64, ptr %t8334
  %r8337 = load i64, ptr %t8335
  %r8338 = icmp eq i64 %r8336, %r8337
  %r8339 = zext i1 %r8338 to i64
  store i64 %r8339, ptr %t8340
  %r8341 = load i64, ptr %t8340
  %r8342 = icmp ne i64 %r8341, 0
  store i64 zeroinitializer, ptr %t8343
  br i1 %r8342, label %L8344, label %L8345
L8344:
  store i64 0, ptr %t8347
  %r8348 = load i64, ptr %t8347
  %r8349 = load i64, ptr %t8273
  store i64 %r8349, ptr %t8350
  %r8351 = load i64, ptr %t8350
  %r8352 = call i64 @rt_set_shared(i64 %r8348,i64 %r8351)
  store i64 %r8352, ptr %t8353
  store i64 0, ptr %t8343
  br label %L8346
L8345:
  store i64 1, ptr %t8354
  %r8355 = load i64, ptr %t8354
  %r8356 = call i64 @rt_shared(i64 %r8355)
  store i64 %r8356, ptr %t8357
  store i64 16, ptr %t8358
  %r8359 = load i64, ptr %t8357
  %r8360 = load i64, ptr %t8358
  %r8361 = call i64 @rt_wadd(i64 %r8359, i64 %r8360, i64 7)
  store i64 %r8361, ptr %t8362
  %r8363 = load i64, ptr %t8362
  %r8364 = load i64, ptr %t8273
  store i64 %r8364, ptr %t8365
  %r8366 = load i64, ptr %t8365
  %r8367 = call i64 @rt_poke(i64 %r8363,i64 %r8366)
  store i64 %r8367, ptr %t8368
  store i64 0, ptr %t8343
  br label %L8346
L8346:
  store i64 1, ptr %t8369
  %r8370 = load i64, ptr %t8369
  %r8371 = load i64, ptr %t8273
  store i64 %r8371, ptr %t8372
  %r8373 = load i64, ptr %t8372
  %r8374 = call i64 @rt_set_shared(i64 %r8370,i64 %r8373)
  store i64 %r8374, ptr %t8375
  call void @tr_wake()
  %r8376 = call i64 @rt_unlock()
  store i64 %r8376, ptr %t8377
  store i64 0, ptr %t8378
  %r8379 = load i64, ptr %t8378
  ret i64 %r8379
}
define i64 @rt_task_listen(i64 %a175) {
entry:
  %t8380 = alloca i64
  %t8382 = alloca i64
  %t8384 = alloca i64
  %t8387 = alloca i64
  %t8389 = alloca i64
  %t8390 = alloca i64
  %t8393 = alloca i64
  %t8395 = alloca i64
  %t8400 = alloca i64
  %t8401 = alloca i64
  %t8406 = alloca i64
  %t8410 = alloca i64
  %t8413 = alloca i64
  %t8415 = alloca i64
  %t8420 = alloca i64
  %t8428 = alloca i64
  %t8429 = alloca i64
  %t8434 = alloca i64
  %t8441 = alloca i64
  %t8444 = alloca i64
  %t8445 = alloca i64
  %t8449 = alloca i64
  %t8452 = alloca i64
  %t8455 = alloca i64
  %t8457 = alloca i64
  %t8458 = alloca i64
  %t8462 = alloca i64
  %t8465 = alloca i64
  %t8466 = alloca i64
  %t8470 = alloca i64
  %t8473 = alloca i64
  %t8476 = alloca i64
  %t8437 = alloca i64
  %t8477 = alloca i64
  %t8480 = alloca i64
  %t8482 = alloca i64
  %t8487 = alloca i64
  %t8494 = alloca i64
  %t8497 = alloca i64
  %t8500 = alloca i64
  %t8490 = alloca i64
  %t8502 = alloca i64
  %t8503 = alloca i64
  %t8507 = alloca i64
  %t8510 = alloca i64
  %t8512 = alloca i64
  %t8514 = alloca i64
  %t8518 = alloca i64
  %t8520 = alloca i64
  %t8423 = alloca i64
  %t8524 = alloca i64
  %t8527 = alloca i64
  %t8528 = alloca i64
  %t8532 = alloca i64
  %t8535 = alloca i64
  %t8538 = alloca i64
  %t8540 = alloca i64
  %t8542 = alloca i64
  %t8543 = alloca i64
  %t8548 = alloca i64
  %t8556 = alloca i64
  %t8558 = alloca i64
  %t8560 = alloca i64
  %t8562 = alloca i64
  %t8551 = alloca i64
  store i64 %a175, ptr %t8380
  %r8381 = call i64 @rt_task_ready()
  store i64 %r8381, ptr %t8382
  %r8383 = call i64 @rt_lock()
  store i64 %r8383, ptr %t8384
  br label %L8385
L8385:
  store i64 0, ptr %t8387
  %r8388 = load i64, ptr %t8387
  store i64 %r8388, ptr %t8389
  store i64 0, ptr %t8390
  %r8391 = load i64, ptr %t8390
  %r8392 = call i64 @rt_shared(i64 %r8391)
  store i64 %r8392, ptr %t8393
  %r8394 = load i64, ptr %t8393
  store i64 %r8394, ptr %t8395
  br label %L8396
L8396:
  %r8399 = load i64, ptr %t8395
  store i64 %r8399, ptr %t8400
  store i64 0, ptr %t8401
  %r8402 = load i64, ptr %t8400
  %r8403 = load i64, ptr %t8401
  %r8404 = icmp ne i64 %r8402, %r8403
  %r8405 = zext i1 %r8404 to i64
  store i64 %r8405, ptr %t8406
  %r8407 = load i64, ptr %t8406
  %r8408 = icmp ne i64 %r8407, 0
  br i1 %r8408, label %L8397, label %L8398
L8397:
  %r8409 = load i64, ptr %t8395
  store i64 %r8409, ptr %t8410
  %r8411 = load i64, ptr %t8410
  %r8412 = call i64 @rt_peek(i64 %r8411)
  store i64 %r8412, ptr %t8413
  %r8414 = load i64, ptr %t8380
  store i64 %r8414, ptr %t8415
  %r8416 = load i64, ptr %t8413
  %r8417 = load i64, ptr %t8415
  %r8418 = icmp eq i64 %r8416, %r8417
  %r8419 = zext i1 %r8418 to i64
  store i64 %r8419, ptr %t8420
  %r8421 = load i64, ptr %t8420
  %r8422 = icmp ne i64 %r8421, 0
  store i64 zeroinitializer, ptr %t8423
  br i1 %r8422, label %L8424, label %L8426
L8424:
  %r8427 = load i64, ptr %t8389
  store i64 %r8427, ptr %t8428
  store i64 0, ptr %t8429
  %r8430 = load i64, ptr %t8428
  %r8431 = load i64, ptr %t8429
  %r8432 = icmp eq i64 %r8430, %r8431
  %r8433 = zext i1 %r8432 to i64
  store i64 %r8433, ptr %t8434
  %r8435 = load i64, ptr %t8434
  %r8436 = icmp ne i64 %r8435, 0
  store i64 zeroinitializer, ptr %t8437
  br i1 %r8436, label %L8438, label %L8439
L8438:
  store i64 0, ptr %t8441
  %r8442 = load i64, ptr %t8441
  %r8443 = load i64, ptr %t8395
  store i64 %r8443, ptr %t8444
  store i64 16, ptr %t8445
  %r8446 = load i64, ptr %t8444
  %r8447 = load i64, ptr %t8445
  %r8448 = call i64 @rt_wadd(i64 %r8446, i64 %r8447, i64 7)
  store i64 %r8448, ptr %t8449
  %r8450 = load i64, ptr %t8449
  %r8451 = call i64 @rt_peek(i64 %r8450)
  store i64 %r8451, ptr %t8452
  %r8453 = load i64, ptr %t8452
  %r8454 = call i64 @rt_set_shared(i64 %r8442,i64 %r8453)
  store i64 %r8454, ptr %t8455
  store i64 0, ptr %t8437
  br label %L8440
L8439:
  %r8456 = load i64, ptr %t8389
  store i64 %r8456, ptr %t8457
  store i64 16, ptr %t8458
  %r8459 = load i64, ptr %t8457
  %r8460 = load i64, ptr %t8458
  %r8461 = call i64 @rt_wadd(i64 %r8459, i64 %r8460, i64 7)
  store i64 %r8461, ptr %t8462
  %r8463 = load i64, ptr %t8462
  %r8464 = load i64, ptr %t8395
  store i64 %r8464, ptr %t8465
  store i64 16, ptr %t8466
  %r8467 = load i64, ptr %t8465
  %r8468 = load i64, ptr %t8466
  %r8469 = call i64 @rt_wadd(i64 %r8467, i64 %r8468, i64 7)
  store i64 %r8469, ptr %t8470
  %r8471 = load i64, ptr %t8470
  %r8472 = call i64 @rt_peek(i64 %r8471)
  store i64 %r8472, ptr %t8473
  %r8474 = load i64, ptr %t8473
  %r8475 = call i64 @rt_poke(i64 %r8463,i64 %r8474)
  store i64 %r8475, ptr %t8476
  store i64 0, ptr %t8437
  br label %L8440
L8440:
  store i64 1, ptr %t8477
  %r8478 = load i64, ptr %t8477
  %r8479 = call i64 @rt_shared(i64 %r8478)
  store i64 %r8479, ptr %t8480
  %r8481 = load i64, ptr %t8395
  store i64 %r8481, ptr %t8482
  %r8483 = load i64, ptr %t8480
  %r8484 = load i64, ptr %t8482
  %r8485 = icmp eq i64 %r8483, %r8484
  %r8486 = zext i1 %r8485 to i64
  store i64 %r8486, ptr %t8487
  %r8488 = load i64, ptr %t8487
  %r8489 = icmp ne i64 %r8488, 0
  store i64 zeroinitializer, ptr %t8490
  br i1 %r8489, label %L8491, label %L8493
L8491:
  store i64 1, ptr %t8494
  %r8495 = load i64, ptr %t8494
  %r8496 = load i64, ptr %t8389
  store i64 %r8496, ptr %t8497
  %r8498 = load i64, ptr %t8497
  %r8499 = call i64 @rt_set_shared(i64 %r8495,i64 %r8498)
  store i64 %r8499, ptr %t8500
  store i64 0, ptr %t8490
  br label %L8493
L8493:
  %r8501 = load i64, ptr %t8395
  store i64 %r8501, ptr %t8502
  store i64 8, ptr %t8503
  %r8504 = load i64, ptr %t8502
  %r8505 = load i64, ptr %t8503
  %r8506 = call i64 @rt_wadd(i64 %r8504, i64 %r8505, i64 7)
  store i64 %r8506, ptr %t8507
  %r8508 = load i64, ptr %t8507
  %r8509 = call i64 @rt_peek(i64 %r8508)
  store i64 %r8509, ptr %t8510
  %r8511 = load i64, ptr %t8510
  store i64 %r8511, ptr %t8512
  %r8513 = load i64, ptr %t8395
  store i64 %r8513, ptr %t8514
  %r8515 = load i64, ptr %t8514
  %r8516 = load i64, ptr %t8514
  call void @free(i64 %r8516)
  %r8517 = call i64 @rt_unlock()
  store i64 %r8517, ptr %t8518
  %r8519 = load i64, ptr %t8512
  store i64 %r8519, ptr %t8520
  %r8521 = load i64, ptr %t8520
  ret i64 %r8521
L8522:
  store i64 0, ptr %t8423
  br label %L8426
L8426:
  %r8523 = load i64, ptr %t8395
  store i64 %r8523, ptr %t8524
  %r8525 = load i64, ptr %t8524
  store i64 %r8525, ptr %t8389
  %r8526 = load i64, ptr %t8395
  store i64 %r8526, ptr %t8527
  store i64 16, ptr %t8528
  %r8529 = load i64, ptr %t8527
  %r8530 = load i64, ptr %t8528
  %r8531 = call i64 @rt_wadd(i64 %r8529, i64 %r8530, i64 7)
  store i64 %r8531, ptr %t8532
  %r8533 = load i64, ptr %t8532
  %r8534 = call i64 @rt_peek(i64 %r8533)
  store i64 %r8534, ptr %t8535
  %r8536 = load i64, ptr %t8535
  store i64 %r8536, ptr %t8395
  br label %L8396
L8398:
  %r8537 = call i64 @tr_wait()
  store i64 %r8537, ptr %t8538
  %r8539 = load i64, ptr %t8538
  store i64 %r8539, ptr %t8540
  %r8541 = load i64, ptr %t8540
  store i64 %r8541, ptr %t8542
  store i64 0, ptr %t8543
  %r8544 = load i64, ptr %t8542
  %r8545 = load i64, ptr %t8543
  %r8546 = icmp eq i64 %r8544, %r8545
  %r8547 = zext i1 %r8546 to i64
  store i64 %r8547, ptr %t8548
  %r8549 = load i64, ptr %t8548
  %r8550 = icmp ne i64 %r8549, 0
  store i64 zeroinitializer, ptr %t8551
  br i1 %r8550, label %L8552, label %L8554
L8552:
  %r8555 = call i64 @rt_unlock()
  store i64 %r8555, ptr %t8556
  %r8557 = call i64 @rt_m_prefix()
  store i64 %r8557, ptr %t8558
  %r8559 = call i64 @rt_m_sig_wait()
  store i64 %r8559, ptr %t8560
  %r8561 = call i64 @rt_task_fail()
  store i64 %r8561, ptr %t8562
  %r8563 = load i64, ptr %t8562
  ret i64 %r8563
L8564:
  store i64 0, ptr %t8551
  br label %L8554
L8554:
  br label %L8385
L8386:
  ret i64 0
}
@train_zero = private constant [1 x i64] zeroinitializer

