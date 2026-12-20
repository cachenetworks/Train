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
  %t104 = alloca i64
  %t106 = alloca i64
  %t110 = alloca i64
  store i64 %a37, ptr %t104
  %r105 = load i64, ptr %t104
  store i64 %r105, ptr %t106
  %r107 = load i64, ptr %t106
  %r108 = load i64, ptr %t106
  %r109 = call i64 @tr_peek8(i64 %r108)
  store i64 %r109, ptr %t110
  %r111 = load i64, ptr %t110
  ret i64 %r111
}
define i64 @rt_poke8(i64 %a38,i64 %a39) {
entry:
  %t112 = alloca i64
  %t113 = alloca i64
  %t115 = alloca i64
  %t118 = alloca i64
  store i64 %a38, ptr %t112
  store i64 %a39, ptr %t113
  %r114 = load i64, ptr %t112
  store i64 %r114, ptr %t115
  %r116 = load i64, ptr %t115
  %r117 = load i64, ptr %t113
  store i64 %r117, ptr %t118
  %r119 = load i64, ptr %t118
  %r120 = load i64, ptr %t115
  %r121 = load i64, ptr %t118
  call void @tr_poke8(i64 %r120, i64 %r121)
  ret i64 0
}
define i64 @rt_peek(i64 %a40) {
entry:
  %t122 = alloca i64
  %t124 = alloca i64
  %t128 = alloca i64
  store i64 %a40, ptr %t122
  %r123 = load i64, ptr %t122
  store i64 %r123, ptr %t124
  %r125 = load i64, ptr %t124
  %r126 = load i64, ptr %t124
  %r127 = call i64 @tr_peek64(i64 %r126)
  store i64 %r127, ptr %t128
  %r129 = load i64, ptr %t128
  ret i64 %r129
}
define i64 @rt_poke(i64 %a41,i64 %a42) {
entry:
  %t130 = alloca i64
  %t131 = alloca i64
  %t133 = alloca i64
  %t136 = alloca i64
  store i64 %a41, ptr %t130
  store i64 %a42, ptr %t131
  %r132 = load i64, ptr %t130
  store i64 %r132, ptr %t133
  %r134 = load i64, ptr %t133
  %r135 = load i64, ptr %t131
  store i64 %r135, ptr %t136
  %r137 = load i64, ptr %t136
  %r138 = load i64, ptr %t133
  %r139 = load i64, ptr %t136
  call void @tr_poke64(i64 %r138, i64 %r139)
  ret i64 0
}
define i64 @rt_err(i64 %a43) {
entry:
  %t140 = alloca i64
  %t142 = alloca i64
  store i64 %a43, ptr %t140
  %r141 = load i64, ptr %t140
  store i64 %r141, ptr %t142
  %r143 = load i64, ptr %t142
  %r144 = load i64, ptr %t142
  call void @tr_err(i64 %r144)
  ret i64 0
}
define i64 @rt_quit(i64 %a44) {
entry:
  %t145 = alloca i64
  %t147 = alloca i64
  store i64 %a44, ptr %t145
  %r146 = load i64, ptr %t145
  store i64 %r146, ptr %t147
  %r148 = load i64, ptr %t147
  %r149 = load i64, ptr %t147
  %r150 = trunc i64 %r149 to i32
  call void @exit(i32 %r150)
  ret i64 0
}
define i64 @rt_out(i64 %a45) {
entry:
  %t151 = alloca i64
  %t153 = alloca i64
  %t156 = alloca i64
  %t162 = alloca i64
  %t164 = alloca i64
  %t166 = alloca i64
  %t167 = alloca i64
  %t172 = alloca i64
  %t179 = alloca i64
  %t182 = alloca i64
  %t175 = alloca i64
  store i64 %a45, ptr %t151
  %r152 = load i64, ptr %t151
  store i64 %r152, ptr %t153
  %r154 = load i64, ptr %t153
  %r155 = call i64 @rt_wconvert(i64 %r154, i64 7, i64 6)
  store i64 %r155, ptr %t156
  %r157 = load i64, ptr %t156
  %r158 = load i64, ptr %t156
  %r159 = trunc i64 %r158 to i32
  %r160 = call i32 @putchar(i32 %r159)
  %r161 = sext i32 %r160 to i64
  store i64 %r161, ptr %t162
  %r163 = load i64, ptr %t162
  store i64 %r163, ptr %t164
  %r165 = load i64, ptr %t164
  store i64 %r165, ptr %t166
  store i64 0, ptr %t167
  %r168 = load i64, ptr %t166
  %r169 = load i64, ptr %t167
  %r170 = icmp slt i64 %r168, %r169
  %r171 = zext i1 %r170 to i64
  store i64 %r171, ptr %t172
  %r173 = load i64, ptr %t172
  %r174 = icmp ne i64 %r173, 0
  store i64 zeroinitializer, ptr %t175
  br i1 %r174, label %L176, label %L178
L176:
  store i64 102, ptr %t179
  %r180 = load i64, ptr %t179
  %r181 = call i64 @rt_quit(i64 %r180)
  store i64 %r181, ptr %t182
  store i64 0, ptr %t175
  br label %L178
L178:
  %r183 = load i64, ptr %t175
  ret i64 %r183
}
define i64 @rt_st(i64 %a46) {
entry:
  %t184 = alloca i64
  %t186 = alloca i64
  %t188 = alloca i64
  %t190 = alloca i64
  %t192 = alloca i64
  %t193 = alloca i64
  %t197 = alloca i64
  %t201 = alloca i64
  %t204 = alloca i64
  store i64 %a46, ptr %t184
  %r185 = call i64 @tr_state()
  store i64 %r185, ptr %t186
  %r187 = load i64, ptr %t186
  store i64 %r187, ptr %t188
  %r189 = load i64, ptr %t188
  store i64 %r189, ptr %t190
  %r191 = load i64, ptr %t184
  store i64 %r191, ptr %t192
  store i64 8, ptr %t193
  %r194 = load i64, ptr %t192
  %r195 = load i64, ptr %t193
  %r196 = call i64 @rt_wmul(i64 %r194, i64 %r195, i64 7)
  store i64 %r196, ptr %t197
  %r198 = load i64, ptr %t190
  %r199 = load i64, ptr %t197
  %r200 = call i64 @rt_wadd(i64 %r198, i64 %r199, i64 7)
  store i64 %r200, ptr %t201
  %r202 = load i64, ptr %t201
  %r203 = call i64 @rt_peek(i64 %r202)
  store i64 %r203, ptr %t204
  %r205 = load i64, ptr %t204
  ret i64 %r205
}
define i64 @rt_set_st(i64 %a47,i64 %a48) {
entry:
  %t206 = alloca i64
  %t207 = alloca i64
  %t209 = alloca i64
  %t211 = alloca i64
  %t213 = alloca i64
  %t215 = alloca i64
  %t216 = alloca i64
  %t220 = alloca i64
  %t224 = alloca i64
  %t227 = alloca i64
  %t230 = alloca i64
  store i64 %a47, ptr %t206
  store i64 %a48, ptr %t207
  %r208 = call i64 @tr_state()
  store i64 %r208, ptr %t209
  %r210 = load i64, ptr %t209
  store i64 %r210, ptr %t211
  %r212 = load i64, ptr %t211
  store i64 %r212, ptr %t213
  %r214 = load i64, ptr %t206
  store i64 %r214, ptr %t215
  store i64 8, ptr %t216
  %r217 = load i64, ptr %t215
  %r218 = load i64, ptr %t216
  %r219 = call i64 @rt_wmul(i64 %r217, i64 %r218, i64 7)
  store i64 %r219, ptr %t220
  %r221 = load i64, ptr %t213
  %r222 = load i64, ptr %t220
  %r223 = call i64 @rt_wadd(i64 %r221, i64 %r222, i64 7)
  store i64 %r223, ptr %t224
  %r225 = load i64, ptr %t224
  %r226 = load i64, ptr %t207
  store i64 %r226, ptr %t227
  %r228 = load i64, ptr %t227
  %r229 = call i64 @rt_poke(i64 %r225,i64 %r228)
  store i64 %r229, ptr %t230
  ret i64 0
}
define i64 @rt_m_alloc() {
entry:
  %t231 = alloca i64
  %t234 = alloca i64
  %t235 = alloca i64
  %t238 = alloca i64
  %t239 = alloca i64
  %t242 = alloca i64
  %t243 = alloca i64
  %t246 = alloca i64
  %t247 = alloca i64
  %t250 = alloca i64
  %t251 = alloca i64
  %t254 = alloca i64
  %t255 = alloca i64
  %t258 = alloca i64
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
  store i64 97, ptr %t231
  %r232 = load i64, ptr %t231
  %r233 = call i64 @rt_err(i64 %r232)
  store i64 %r233, ptr %t234
  store i64 108, ptr %t235
  %r236 = load i64, ptr %t235
  %r237 = call i64 @rt_err(i64 %r236)
  store i64 %r237, ptr %t238
  store i64 108, ptr %t239
  %r240 = load i64, ptr %t239
  %r241 = call i64 @rt_err(i64 %r240)
  store i64 %r241, ptr %t242
  store i64 111, ptr %t243
  %r244 = load i64, ptr %t243
  %r245 = call i64 @rt_err(i64 %r244)
  store i64 %r245, ptr %t246
  store i64 99, ptr %t247
  %r248 = load i64, ptr %t247
  %r249 = call i64 @rt_err(i64 %r248)
  store i64 %r249, ptr %t250
  store i64 97, ptr %t251
  %r252 = load i64, ptr %t251
  %r253 = call i64 @rt_err(i64 %r252)
  store i64 %r253, ptr %t254
  store i64 116, ptr %t255
  %r256 = load i64, ptr %t255
  %r257 = call i64 @rt_err(i64 %r256)
  store i64 %r257, ptr %t258
  store i64 105, ptr %t259
  %r260 = load i64, ptr %t259
  %r261 = call i64 @rt_err(i64 %r260)
  store i64 %r261, ptr %t262
  store i64 111, ptr %t263
  %r264 = load i64, ptr %t263
  %r265 = call i64 @rt_err(i64 %r264)
  store i64 %r265, ptr %t266
  store i64 110, ptr %t267
  %r268 = load i64, ptr %t267
  %r269 = call i64 @rt_err(i64 %r268)
  store i64 %r269, ptr %t270
  store i64 32, ptr %t271
  %r272 = load i64, ptr %t271
  %r273 = call i64 @rt_err(i64 %r272)
  store i64 %r273, ptr %t274
  store i64 102, ptr %t275
  %r276 = load i64, ptr %t275
  %r277 = call i64 @rt_err(i64 %r276)
  store i64 %r277, ptr %t278
  store i64 97, ptr %t279
  %r280 = load i64, ptr %t279
  %r281 = call i64 @rt_err(i64 %r280)
  store i64 %r281, ptr %t282
  store i64 105, ptr %t283
  %r284 = load i64, ptr %t283
  %r285 = call i64 @rt_err(i64 %r284)
  store i64 %r285, ptr %t286
  store i64 108, ptr %t287
  %r288 = load i64, ptr %t287
  %r289 = call i64 @rt_err(i64 %r288)
  store i64 %r289, ptr %t290
  store i64 101, ptr %t291
  %r292 = load i64, ptr %t291
  %r293 = call i64 @rt_err(i64 %r292)
  store i64 %r293, ptr %t294
  store i64 100, ptr %t295
  %r296 = load i64, ptr %t295
  %r297 = call i64 @rt_err(i64 %r296)
  store i64 %r297, ptr %t298
  ret i64 0
}
define i64 @rt_m_str_range() {
entry:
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
  store i64 115, ptr %t299
  %r300 = load i64, ptr %t299
  %r301 = call i64 @rt_err(i64 %r300)
  store i64 %r301, ptr %t302
  store i64 116, ptr %t303
  %r304 = load i64, ptr %t303
  %r305 = call i64 @rt_err(i64 %r304)
  store i64 %r305, ptr %t306
  store i64 114, ptr %t307
  %r308 = load i64, ptr %t307
  %r309 = call i64 @rt_err(i64 %r308)
  store i64 %r309, ptr %t310
  store i64 105, ptr %t311
  %r312 = load i64, ptr %t311
  %r313 = call i64 @rt_err(i64 %r312)
  store i64 %r313, ptr %t314
  store i64 110, ptr %t315
  %r316 = load i64, ptr %t315
  %r317 = call i64 @rt_err(i64 %r316)
  store i64 %r317, ptr %t318
  store i64 103, ptr %t319
  %r320 = load i64, ptr %t319
  %r321 = call i64 @rt_err(i64 %r320)
  store i64 %r321, ptr %t322
  store i64 32, ptr %t323
  %r324 = load i64, ptr %t323
  %r325 = call i64 @rt_err(i64 %r324)
  store i64 %r325, ptr %t326
  store i64 104, ptr %t327
  %r328 = load i64, ptr %t327
  %r329 = call i64 @rt_err(i64 %r328)
  store i64 %r329, ptr %t330
  store i64 97, ptr %t331
  %r332 = load i64, ptr %t331
  %r333 = call i64 @rt_err(i64 %r332)
  store i64 %r333, ptr %t334
  store i64 110, ptr %t335
  %r336 = load i64, ptr %t335
  %r337 = call i64 @rt_err(i64 %r336)
  store i64 %r337, ptr %t338
  store i64 100, ptr %t339
  %r340 = load i64, ptr %t339
  %r341 = call i64 @rt_err(i64 %r340)
  store i64 %r341, ptr %t342
  store i64 108, ptr %t343
  %r344 = load i64, ptr %t343
  %r345 = call i64 @rt_err(i64 %r344)
  store i64 %r345, ptr %t346
  store i64 101, ptr %t347
  %r348 = load i64, ptr %t347
  %r349 = call i64 @rt_err(i64 %r348)
  store i64 %r349, ptr %t350
  store i64 32, ptr %t351
  %r352 = load i64, ptr %t351
  %r353 = call i64 @rt_err(i64 %r352)
  store i64 %r353, ptr %t354
  store i64 111, ptr %t355
  %r356 = load i64, ptr %t355
  %r357 = call i64 @rt_err(i64 %r356)
  store i64 %r357, ptr %t358
  store i64 117, ptr %t359
  %r360 = load i64, ptr %t359
  %r361 = call i64 @rt_err(i64 %r360)
  store i64 %r361, ptr %t362
  store i64 116, ptr %t363
  %r364 = load i64, ptr %t363
  %r365 = call i64 @rt_err(i64 %r364)
  store i64 %r365, ptr %t366
  store i64 32, ptr %t367
  %r368 = load i64, ptr %t367
  %r369 = call i64 @rt_err(i64 %r368)
  store i64 %r369, ptr %t370
  store i64 111, ptr %t371
  %r372 = load i64, ptr %t371
  %r373 = call i64 @rt_err(i64 %r372)
  store i64 %r373, ptr %t374
  store i64 102, ptr %t375
  %r376 = load i64, ptr %t375
  %r377 = call i64 @rt_err(i64 %r376)
  store i64 %r377, ptr %t378
  store i64 32, ptr %t379
  %r380 = load i64, ptr %t379
  %r381 = call i64 @rt_err(i64 %r380)
  store i64 %r381, ptr %t382
  store i64 114, ptr %t383
  %r384 = load i64, ptr %t383
  %r385 = call i64 @rt_err(i64 %r384)
  store i64 %r385, ptr %t386
  store i64 97, ptr %t387
  %r388 = load i64, ptr %t387
  %r389 = call i64 @rt_err(i64 %r388)
  store i64 %r389, ptr %t390
  store i64 110, ptr %t391
  %r392 = load i64, ptr %t391
  %r393 = call i64 @rt_err(i64 %r392)
  store i64 %r393, ptr %t394
  store i64 103, ptr %t395
  %r396 = load i64, ptr %t395
  %r397 = call i64 @rt_err(i64 %r396)
  store i64 %r397, ptr %t398
  store i64 101, ptr %t399
  %r400 = load i64, ptr %t399
  %r401 = call i64 @rt_err(i64 %r400)
  store i64 %r401, ptr %t402
  ret i64 0
}
define i64 @rt_m_str_freed() {
entry:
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
  store i64 117, ptr %t403
  %r404 = load i64, ptr %t403
  %r405 = call i64 @rt_err(i64 %r404)
  store i64 %r405, ptr %t406
  store i64 115, ptr %t407
  %r408 = load i64, ptr %t407
  %r409 = call i64 @rt_err(i64 %r408)
  store i64 %r409, ptr %t410
  store i64 101, ptr %t411
  %r412 = load i64, ptr %t411
  %r413 = call i64 @rt_err(i64 %r412)
  store i64 %r413, ptr %t414
  store i64 32, ptr %t415
  %r416 = load i64, ptr %t415
  %r417 = call i64 @rt_err(i64 %r416)
  store i64 %r417, ptr %t418
  store i64 111, ptr %t419
  %r420 = load i64, ptr %t419
  %r421 = call i64 @rt_err(i64 %r420)
  store i64 %r421, ptr %t422
  store i64 102, ptr %t423
  %r424 = load i64, ptr %t423
  %r425 = call i64 @rt_err(i64 %r424)
  store i64 %r425, ptr %t426
  store i64 32, ptr %t427
  %r428 = load i64, ptr %t427
  %r429 = call i64 @rt_err(i64 %r428)
  store i64 %r429, ptr %t430
  store i64 97, ptr %t431
  %r432 = load i64, ptr %t431
  %r433 = call i64 @rt_err(i64 %r432)
  store i64 %r433, ptr %t434
  store i64 32, ptr %t435
  %r436 = load i64, ptr %t435
  %r437 = call i64 @rt_err(i64 %r436)
  store i64 %r437, ptr %t438
  store i64 102, ptr %t439
  %r440 = load i64, ptr %t439
  %r441 = call i64 @rt_err(i64 %r440)
  store i64 %r441, ptr %t442
  store i64 114, ptr %t443
  %r444 = load i64, ptr %t443
  %r445 = call i64 @rt_err(i64 %r444)
  store i64 %r445, ptr %t446
  store i64 101, ptr %t447
  %r448 = load i64, ptr %t447
  %r449 = call i64 @rt_err(i64 %r448)
  store i64 %r449, ptr %t450
  store i64 101, ptr %t451
  %r452 = load i64, ptr %t451
  %r453 = call i64 @rt_err(i64 %r452)
  store i64 %r453, ptr %t454
  store i64 100, ptr %t455
  %r456 = load i64, ptr %t455
  %r457 = call i64 @rt_err(i64 %r456)
  store i64 %r457, ptr %t458
  store i64 32, ptr %t459
  %r460 = load i64, ptr %t459
  %r461 = call i64 @rt_err(i64 %r460)
  store i64 %r461, ptr %t462
  store i64 83, ptr %t463
  %r464 = load i64, ptr %t463
  %r465 = call i64 @rt_err(i64 %r464)
  store i64 %r465, ptr %t466
  store i64 116, ptr %t467
  %r468 = load i64, ptr %t467
  %r469 = call i64 @rt_err(i64 %r468)
  store i64 %r469, ptr %t470
  store i64 114, ptr %t471
  %r472 = load i64, ptr %t471
  %r473 = call i64 @rt_err(i64 %r472)
  store i64 %r473, ptr %t474
  store i64 105, ptr %t475
  %r476 = load i64, ptr %t475
  %r477 = call i64 @rt_err(i64 %r476)
  store i64 %r477, ptr %t478
  store i64 110, ptr %t479
  %r480 = load i64, ptr %t479
  %r481 = call i64 @rt_err(i64 %r480)
  store i64 %r481, ptr %t482
  store i64 103, ptr %t483
  %r484 = load i64, ptr %t483
  %r485 = call i64 @rt_err(i64 %r484)
  store i64 %r485, ptr %t486
  ret i64 0
}
define i64 @rt_m_vec_range() {
entry:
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
  store i64 118, ptr %t487
  %r488 = load i64, ptr %t487
  %r489 = call i64 @rt_err(i64 %r488)
  store i64 %r489, ptr %t490
  store i64 101, ptr %t491
  %r492 = load i64, ptr %t491
  %r493 = call i64 @rt_err(i64 %r492)
  store i64 %r493, ptr %t494
  store i64 99, ptr %t495
  %r496 = load i64, ptr %t495
  %r497 = call i64 @rt_err(i64 %r496)
  store i64 %r497, ptr %t498
  store i64 32, ptr %t499
  %r500 = load i64, ptr %t499
  %r501 = call i64 @rt_err(i64 %r500)
  store i64 %r501, ptr %t502
  store i64 104, ptr %t503
  %r504 = load i64, ptr %t503
  %r505 = call i64 @rt_err(i64 %r504)
  store i64 %r505, ptr %t506
  store i64 97, ptr %t507
  %r508 = load i64, ptr %t507
  %r509 = call i64 @rt_err(i64 %r508)
  store i64 %r509, ptr %t510
  store i64 110, ptr %t511
  %r512 = load i64, ptr %t511
  %r513 = call i64 @rt_err(i64 %r512)
  store i64 %r513, ptr %t514
  store i64 100, ptr %t515
  %r516 = load i64, ptr %t515
  %r517 = call i64 @rt_err(i64 %r516)
  store i64 %r517, ptr %t518
  store i64 108, ptr %t519
  %r520 = load i64, ptr %t519
  %r521 = call i64 @rt_err(i64 %r520)
  store i64 %r521, ptr %t522
  store i64 101, ptr %t523
  %r524 = load i64, ptr %t523
  %r525 = call i64 @rt_err(i64 %r524)
  store i64 %r525, ptr %t526
  store i64 32, ptr %t527
  %r528 = load i64, ptr %t527
  %r529 = call i64 @rt_err(i64 %r528)
  store i64 %r529, ptr %t530
  store i64 111, ptr %t531
  %r532 = load i64, ptr %t531
  %r533 = call i64 @rt_err(i64 %r532)
  store i64 %r533, ptr %t534
  store i64 117, ptr %t535
  %r536 = load i64, ptr %t535
  %r537 = call i64 @rt_err(i64 %r536)
  store i64 %r537, ptr %t538
  store i64 116, ptr %t539
  %r540 = load i64, ptr %t539
  %r541 = call i64 @rt_err(i64 %r540)
  store i64 %r541, ptr %t542
  store i64 32, ptr %t543
  %r544 = load i64, ptr %t543
  %r545 = call i64 @rt_err(i64 %r544)
  store i64 %r545, ptr %t546
  store i64 111, ptr %t547
  %r548 = load i64, ptr %t547
  %r549 = call i64 @rt_err(i64 %r548)
  store i64 %r549, ptr %t550
  store i64 102, ptr %t551
  %r552 = load i64, ptr %t551
  %r553 = call i64 @rt_err(i64 %r552)
  store i64 %r553, ptr %t554
  store i64 32, ptr %t555
  %r556 = load i64, ptr %t555
  %r557 = call i64 @rt_err(i64 %r556)
  store i64 %r557, ptr %t558
  store i64 114, ptr %t559
  %r560 = load i64, ptr %t559
  %r561 = call i64 @rt_err(i64 %r560)
  store i64 %r561, ptr %t562
  store i64 97, ptr %t563
  %r564 = load i64, ptr %t563
  %r565 = call i64 @rt_err(i64 %r564)
  store i64 %r565, ptr %t566
  store i64 110, ptr %t567
  %r568 = load i64, ptr %t567
  %r569 = call i64 @rt_err(i64 %r568)
  store i64 %r569, ptr %t570
  store i64 103, ptr %t571
  %r572 = load i64, ptr %t571
  %r573 = call i64 @rt_err(i64 %r572)
  store i64 %r573, ptr %t574
  store i64 101, ptr %t575
  %r576 = load i64, ptr %t575
  %r577 = call i64 @rt_err(i64 %r576)
  store i64 %r577, ptr %t578
  ret i64 0
}
define i64 @rt_m_vec_freed() {
entry:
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
  store i64 117, ptr %t579
  %r580 = load i64, ptr %t579
  %r581 = call i64 @rt_err(i64 %r580)
  store i64 %r581, ptr %t582
  store i64 115, ptr %t583
  %r584 = load i64, ptr %t583
  %r585 = call i64 @rt_err(i64 %r584)
  store i64 %r585, ptr %t586
  store i64 101, ptr %t587
  %r588 = load i64, ptr %t587
  %r589 = call i64 @rt_err(i64 %r588)
  store i64 %r589, ptr %t590
  store i64 32, ptr %t591
  %r592 = load i64, ptr %t591
  %r593 = call i64 @rt_err(i64 %r592)
  store i64 %r593, ptr %t594
  store i64 111, ptr %t595
  %r596 = load i64, ptr %t595
  %r597 = call i64 @rt_err(i64 %r596)
  store i64 %r597, ptr %t598
  store i64 102, ptr %t599
  %r600 = load i64, ptr %t599
  %r601 = call i64 @rt_err(i64 %r600)
  store i64 %r601, ptr %t602
  store i64 32, ptr %t603
  %r604 = load i64, ptr %t603
  %r605 = call i64 @rt_err(i64 %r604)
  store i64 %r605, ptr %t606
  store i64 97, ptr %t607
  %r608 = load i64, ptr %t607
  %r609 = call i64 @rt_err(i64 %r608)
  store i64 %r609, ptr %t610
  store i64 32, ptr %t611
  %r612 = load i64, ptr %t611
  %r613 = call i64 @rt_err(i64 %r612)
  store i64 %r613, ptr %t614
  store i64 102, ptr %t615
  %r616 = load i64, ptr %t615
  %r617 = call i64 @rt_err(i64 %r616)
  store i64 %r617, ptr %t618
  store i64 114, ptr %t619
  %r620 = load i64, ptr %t619
  %r621 = call i64 @rt_err(i64 %r620)
  store i64 %r621, ptr %t622
  store i64 101, ptr %t623
  %r624 = load i64, ptr %t623
  %r625 = call i64 @rt_err(i64 %r624)
  store i64 %r625, ptr %t626
  store i64 101, ptr %t627
  %r628 = load i64, ptr %t627
  %r629 = call i64 @rt_err(i64 %r628)
  store i64 %r629, ptr %t630
  store i64 100, ptr %t631
  %r632 = load i64, ptr %t631
  %r633 = call i64 @rt_err(i64 %r632)
  store i64 %r633, ptr %t634
  store i64 32, ptr %t635
  %r636 = load i64, ptr %t635
  %r637 = call i64 @rt_err(i64 %r636)
  store i64 %r637, ptr %t638
  store i64 86, ptr %t639
  %r640 = load i64, ptr %t639
  %r641 = call i64 @rt_err(i64 %r640)
  store i64 %r641, ptr %t642
  store i64 101, ptr %t643
  %r644 = load i64, ptr %t643
  %r645 = call i64 @rt_err(i64 %r644)
  store i64 %r645, ptr %t646
  store i64 99, ptr %t647
  %r648 = load i64, ptr %t647
  %r649 = call i64 @rt_err(i64 %r648)
  store i64 %r649, ptr %t650
  ret i64 0
}
define i64 @rt_m_drop_hook() {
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
  store i64 109, ptr %t651
  %r652 = load i64, ptr %t651
  %r653 = call i64 @rt_err(i64 %r652)
  store i64 %r653, ptr %t654
  store i64 105, ptr %t655
  %r656 = load i64, ptr %t655
  %r657 = call i64 @rt_err(i64 %r656)
  store i64 %r657, ptr %t658
  store i64 115, ptr %t659
  %r660 = load i64, ptr %t659
  %r661 = call i64 @rt_err(i64 %r660)
  store i64 %r661, ptr %t662
  store i64 115, ptr %t663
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
  store i64 103, ptr %t675
  %r676 = load i64, ptr %t675
  %r677 = call i64 @rt_err(i64 %r676)
  store i64 %r677, ptr %t678
  store i64 32, ptr %t679
  %r680 = load i64, ptr %t679
  %r681 = call i64 @rt_err(i64 %r680)
  store i64 %r681, ptr %t682
  store i64 100, ptr %t683
  %r684 = load i64, ptr %t683
  %r685 = call i64 @rt_err(i64 %r684)
  store i64 %r685, ptr %t686
  store i64 114, ptr %t687
  %r688 = load i64, ptr %t687
  %r689 = call i64 @rt_err(i64 %r688)
  store i64 %r689, ptr %t690
  store i64 111, ptr %t691
  %r692 = load i64, ptr %t691
  %r693 = call i64 @rt_err(i64 %r692)
  store i64 %r693, ptr %t694
  store i64 112, ptr %t695
  %r696 = load i64, ptr %t695
  %r697 = call i64 @rt_err(i64 %r696)
  store i64 %r697, ptr %t698
  store i64 32, ptr %t699
  %r700 = load i64, ptr %t699
  %r701 = call i64 @rt_err(i64 %r700)
  store i64 %r701, ptr %t702
  store i64 104, ptr %t703
  %r704 = load i64, ptr %t703
  %r705 = call i64 @rt_err(i64 %r704)
  store i64 %r705, ptr %t706
  store i64 111, ptr %t707
  %r708 = load i64, ptr %t707
  %r709 = call i64 @rt_err(i64 %r708)
  store i64 %r709, ptr %t710
  store i64 111, ptr %t711
  %r712 = load i64, ptr %t711
  %r713 = call i64 @rt_err(i64 %r712)
  store i64 %r713, ptr %t714
  store i64 107, ptr %t715
  %r716 = load i64, ptr %t715
  %r717 = call i64 @rt_err(i64 %r716)
  store i64 %r717, ptr %t718
  ret i64 0
}
define i64 @rt_m_copy_hook() {
entry:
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
  store i64 109, ptr %t719
  %r720 = load i64, ptr %t719
  %r721 = call i64 @rt_err(i64 %r720)
  store i64 %r721, ptr %t722
  store i64 105, ptr %t723
  %r724 = load i64, ptr %t723
  %r725 = call i64 @rt_err(i64 %r724)
  store i64 %r725, ptr %t726
  store i64 115, ptr %t727
  %r728 = load i64, ptr %t727
  %r729 = call i64 @rt_err(i64 %r728)
  store i64 %r729, ptr %t730
  store i64 115, ptr %t731
  %r732 = load i64, ptr %t731
  %r733 = call i64 @rt_err(i64 %r732)
  store i64 %r733, ptr %t734
  store i64 105, ptr %t735
  %r736 = load i64, ptr %t735
  %r737 = call i64 @rt_err(i64 %r736)
  store i64 %r737, ptr %t738
  store i64 110, ptr %t739
  %r740 = load i64, ptr %t739
  %r741 = call i64 @rt_err(i64 %r740)
  store i64 %r741, ptr %t742
  store i64 103, ptr %t743
  %r744 = load i64, ptr %t743
  %r745 = call i64 @rt_err(i64 %r744)
  store i64 %r745, ptr %t746
  store i64 32, ptr %t747
  %r748 = load i64, ptr %t747
  %r749 = call i64 @rt_err(i64 %r748)
  store i64 %r749, ptr %t750
  store i64 99, ptr %t751
  %r752 = load i64, ptr %t751
  %r753 = call i64 @rt_err(i64 %r752)
  store i64 %r753, ptr %t754
  store i64 111, ptr %t755
  %r756 = load i64, ptr %t755
  %r757 = call i64 @rt_err(i64 %r756)
  store i64 %r757, ptr %t758
  store i64 112, ptr %t759
  %r760 = load i64, ptr %t759
  %r761 = call i64 @rt_err(i64 %r760)
  store i64 %r761, ptr %t762
  store i64 121, ptr %t763
  %r764 = load i64, ptr %t763
  %r765 = call i64 @rt_err(i64 %r764)
  store i64 %r765, ptr %t766
  store i64 32, ptr %t767
  %r768 = load i64, ptr %t767
  %r769 = call i64 @rt_err(i64 %r768)
  store i64 %r769, ptr %t770
  store i64 104, ptr %t771
  %r772 = load i64, ptr %t771
  %r773 = call i64 @rt_err(i64 %r772)
  store i64 %r773, ptr %t774
  store i64 111, ptr %t775
  %r776 = load i64, ptr %t775
  %r777 = call i64 @rt_err(i64 %r776)
  store i64 %r777, ptr %t778
  store i64 111, ptr %t779
  %r780 = load i64, ptr %t779
  %r781 = call i64 @rt_err(i64 %r780)
  store i64 %r781, ptr %t782
  store i64 107, ptr %t783
  %r784 = load i64, ptr %t783
  %r785 = call i64 @rt_err(i64 %r784)
  store i64 %r785, ptr %t786
  ret i64 0
}
define i64 @rt_m_oob() {
entry:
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
  store i64 105, ptr %t787
  %r788 = load i64, ptr %t787
  %r789 = call i64 @rt_err(i64 %r788)
  store i64 %r789, ptr %t790
  store i64 110, ptr %t791
  %r792 = load i64, ptr %t791
  %r793 = call i64 @rt_err(i64 %r792)
  store i64 %r793, ptr %t794
  store i64 100, ptr %t795
  %r796 = load i64, ptr %t795
  %r797 = call i64 @rt_err(i64 %r796)
  store i64 %r797, ptr %t798
  store i64 101, ptr %t799
  %r800 = load i64, ptr %t799
  %r801 = call i64 @rt_err(i64 %r800)
  store i64 %r801, ptr %t802
  store i64 120, ptr %t803
  %r804 = load i64, ptr %t803
  %r805 = call i64 @rt_err(i64 %r804)
  store i64 %r805, ptr %t806
  store i64 32, ptr %t807
  %r808 = load i64, ptr %t807
  %r809 = call i64 @rt_err(i64 %r808)
  store i64 %r809, ptr %t810
  store i64 111, ptr %t811
  %r812 = load i64, ptr %t811
  %r813 = call i64 @rt_err(i64 %r812)
  store i64 %r813, ptr %t814
  store i64 117, ptr %t815
  %r816 = load i64, ptr %t815
  %r817 = call i64 @rt_err(i64 %r816)
  store i64 %r817, ptr %t818
  store i64 116, ptr %t819
  %r820 = load i64, ptr %t819
  %r821 = call i64 @rt_err(i64 %r820)
  store i64 %r821, ptr %t822
  store i64 32, ptr %t823
  %r824 = load i64, ptr %t823
  %r825 = call i64 @rt_err(i64 %r824)
  store i64 %r825, ptr %t826
  store i64 111, ptr %t827
  %r828 = load i64, ptr %t827
  %r829 = call i64 @rt_err(i64 %r828)
  store i64 %r829, ptr %t830
  store i64 102, ptr %t831
  %r832 = load i64, ptr %t831
  %r833 = call i64 @rt_err(i64 %r832)
  store i64 %r833, ptr %t834
  store i64 32, ptr %t835
  %r836 = load i64, ptr %t835
  %r837 = call i64 @rt_err(i64 %r836)
  store i64 %r837, ptr %t838
  store i64 98, ptr %t839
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
  store i64 110, ptr %t851
  %r852 = load i64, ptr %t851
  %r853 = call i64 @rt_err(i64 %r852)
  store i64 %r853, ptr %t854
  store i64 100, ptr %t855
  %r856 = load i64, ptr %t855
  %r857 = call i64 @rt_err(i64 %r856)
  store i64 %r857, ptr %t858
  store i64 115, ptr %t859
  %r860 = load i64, ptr %t859
  %r861 = call i64 @rt_err(i64 %r860)
  store i64 %r861, ptr %t862
  store i64 58, ptr %t863
  %r864 = load i64, ptr %t863
  %r865 = call i64 @rt_err(i64 %r864)
  store i64 %r865, ptr %t866
  store i64 32, ptr %t867
  %r868 = load i64, ptr %t867
  %r869 = call i64 @rt_err(i64 %r868)
  store i64 %r869, ptr %t870
  store i64 116, ptr %t871
  %r872 = load i64, ptr %t871
  %r873 = call i64 @rt_err(i64 %r872)
  store i64 %r873, ptr %t874
  store i64 104, ptr %t875
  %r876 = load i64, ptr %t875
  %r877 = call i64 @rt_err(i64 %r876)
  store i64 %r877, ptr %t878
  store i64 101, ptr %t879
  %r880 = load i64, ptr %t879
  %r881 = call i64 @rt_err(i64 %r880)
  store i64 %r881, ptr %t882
  store i64 32, ptr %t883
  %r884 = load i64, ptr %t883
  %r885 = call i64 @rt_err(i64 %r884)
  store i64 %r885, ptr %t886
  store i64 108, ptr %t887
  %r888 = load i64, ptr %t887
  %r889 = call i64 @rt_err(i64 %r888)
  store i64 %r889, ptr %t890
  store i64 101, ptr %t891
  %r892 = load i64, ptr %t891
  %r893 = call i64 @rt_err(i64 %r892)
  store i64 %r893, ptr %t894
  store i64 110, ptr %t895
  %r896 = load i64, ptr %t895
  %r897 = call i64 @rt_err(i64 %r896)
  store i64 %r897, ptr %t898
  store i64 103, ptr %t899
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
  store i64 32, ptr %t911
  %r912 = load i64, ptr %t911
  %r913 = call i64 @rt_err(i64 %r912)
  store i64 %r913, ptr %t914
  store i64 105, ptr %t915
  %r916 = load i64, ptr %t915
  %r917 = call i64 @rt_err(i64 %r916)
  store i64 %r917, ptr %t918
  store i64 115, ptr %t919
  %r920 = load i64, ptr %t919
  %r921 = call i64 @rt_err(i64 %r920)
  store i64 %r921, ptr %t922
  store i64 32, ptr %t923
  %r924 = load i64, ptr %t923
  %r925 = call i64 @rt_err(i64 %r924)
  store i64 %r925, ptr %t926
  ret i64 0
}
define i64 @rt_m_vec_index() {
entry:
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
  %t1003 = alloca i64
  %t1006 = alloca i64
  %t1007 = alloca i64
  %t1010 = alloca i64
  %t1011 = alloca i64
  %t1014 = alloca i64
  store i64 118, ptr %t927
  %r928 = load i64, ptr %t927
  %r929 = call i64 @rt_err(i64 %r928)
  store i64 %r929, ptr %t930
  store i64 101, ptr %t931
  %r932 = load i64, ptr %t931
  %r933 = call i64 @rt_err(i64 %r932)
  store i64 %r933, ptr %t934
  store i64 99, ptr %t935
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
  store i64 110, ptr %t947
  %r948 = load i64, ptr %t947
  %r949 = call i64 @rt_err(i64 %r948)
  store i64 %r949, ptr %t950
  store i64 100, ptr %t951
  %r952 = load i64, ptr %t951
  %r953 = call i64 @rt_err(i64 %r952)
  store i64 %r953, ptr %t954
  store i64 101, ptr %t955
  %r956 = load i64, ptr %t955
  %r957 = call i64 @rt_err(i64 %r956)
  store i64 %r957, ptr %t958
  store i64 120, ptr %t959
  %r960 = load i64, ptr %t959
  %r961 = call i64 @rt_err(i64 %r960)
  store i64 %r961, ptr %t962
  store i64 32, ptr %t963
  %r964 = load i64, ptr %t963
  %r965 = call i64 @rt_err(i64 %r964)
  store i64 %r965, ptr %t966
  store i64 111, ptr %t967
  %r968 = load i64, ptr %t967
  %r969 = call i64 @rt_err(i64 %r968)
  store i64 %r969, ptr %t970
  store i64 117, ptr %t971
  %r972 = load i64, ptr %t971
  %r973 = call i64 @rt_err(i64 %r972)
  store i64 %r973, ptr %t974
  store i64 116, ptr %t975
  %r976 = load i64, ptr %t975
  %r977 = call i64 @rt_err(i64 %r976)
  store i64 %r977, ptr %t978
  store i64 32, ptr %t979
  %r980 = load i64, ptr %t979
  %r981 = call i64 @rt_err(i64 %r980)
  store i64 %r981, ptr %t982
  store i64 111, ptr %t983
  %r984 = load i64, ptr %t983
  %r985 = call i64 @rt_err(i64 %r984)
  store i64 %r985, ptr %t986
  store i64 102, ptr %t987
  %r988 = load i64, ptr %t987
  %r989 = call i64 @rt_err(i64 %r988)
  store i64 %r989, ptr %t990
  store i64 32, ptr %t991
  %r992 = load i64, ptr %t991
  %r993 = call i64 @rt_err(i64 %r992)
  store i64 %r993, ptr %t994
  store i64 114, ptr %t995
  %r996 = load i64, ptr %t995
  %r997 = call i64 @rt_err(i64 %r996)
  store i64 %r997, ptr %t998
  store i64 97, ptr %t999
  %r1000 = load i64, ptr %t999
  %r1001 = call i64 @rt_err(i64 %r1000)
  store i64 %r1001, ptr %t1002
  store i64 110, ptr %t1003
  %r1004 = load i64, ptr %t1003
  %r1005 = call i64 @rt_err(i64 %r1004)
  store i64 %r1005, ptr %t1006
  store i64 103, ptr %t1007
  %r1008 = load i64, ptr %t1007
  %r1009 = call i64 @rt_err(i64 %r1008)
  store i64 %r1009, ptr %t1010
  store i64 101, ptr %t1011
  %r1012 = load i64, ptr %t1011
  %r1013 = call i64 @rt_err(i64 %r1012)
  store i64 %r1013, ptr %t1014
  ret i64 0
}
define i64 @rt_m_pop() {
entry:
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
  store i64 112, ptr %t1015
  %r1016 = load i64, ptr %t1015
  %r1017 = call i64 @rt_err(i64 %r1016)
  store i64 %r1017, ptr %t1018
  store i64 111, ptr %t1019
  %r1020 = load i64, ptr %t1019
  %r1021 = call i64 @rt_err(i64 %r1020)
  store i64 %r1021, ptr %t1022
  store i64 112, ptr %t1023
  %r1024 = load i64, ptr %t1023
  %r1025 = call i64 @rt_err(i64 %r1024)
  store i64 %r1025, ptr %t1026
  store i64 32, ptr %t1027
  %r1028 = load i64, ptr %t1027
  %r1029 = call i64 @rt_err(i64 %r1028)
  store i64 %r1029, ptr %t1030
  store i64 102, ptr %t1031
  %r1032 = load i64, ptr %t1031
  %r1033 = call i64 @rt_err(i64 %r1032)
  store i64 %r1033, ptr %t1034
  store i64 114, ptr %t1035
  %r1036 = load i64, ptr %t1035
  %r1037 = call i64 @rt_err(i64 %r1036)
  store i64 %r1037, ptr %t1038
  store i64 111, ptr %t1039
  %r1040 = load i64, ptr %t1039
  %r1041 = call i64 @rt_err(i64 %r1040)
  store i64 %r1041, ptr %t1042
  store i64 109, ptr %t1043
  %r1044 = load i64, ptr %t1043
  %r1045 = call i64 @rt_err(i64 %r1044)
  store i64 %r1045, ptr %t1046
  store i64 32, ptr %t1047
  %r1048 = load i64, ptr %t1047
  %r1049 = call i64 @rt_err(i64 %r1048)
  store i64 %r1049, ptr %t1050
  store i64 101, ptr %t1051
  %r1052 = load i64, ptr %t1051
  %r1053 = call i64 @rt_err(i64 %r1052)
  store i64 %r1053, ptr %t1054
  store i64 109, ptr %t1055
  %r1056 = load i64, ptr %t1055
  %r1057 = call i64 @rt_err(i64 %r1056)
  store i64 %r1057, ptr %t1058
  store i64 112, ptr %t1059
  %r1060 = load i64, ptr %t1059
  %r1061 = call i64 @rt_err(i64 %r1060)
  store i64 %r1061, ptr %t1062
  store i64 116, ptr %t1063
  %r1064 = load i64, ptr %t1063
  %r1065 = call i64 @rt_err(i64 %r1064)
  store i64 %r1065, ptr %t1066
  store i64 121, ptr %t1067
  %r1068 = load i64, ptr %t1067
  %r1069 = call i64 @rt_err(i64 %r1068)
  store i64 %r1069, ptr %t1070
  store i64 32, ptr %t1071
  %r1072 = load i64, ptr %t1071
  %r1073 = call i64 @rt_err(i64 %r1072)
  store i64 %r1073, ptr %t1074
  store i64 118, ptr %t1075
  %r1076 = load i64, ptr %t1075
  %r1077 = call i64 @rt_err(i64 %r1076)
  store i64 %r1077, ptr %t1078
  store i64 101, ptr %t1079
  %r1080 = load i64, ptr %t1079
  %r1081 = call i64 @rt_err(i64 %r1080)
  store i64 %r1081, ptr %t1082
  store i64 99, ptr %t1083
  %r1084 = load i64, ptr %t1083
  %r1085 = call i64 @rt_err(i64 %r1084)
  store i64 %r1085, ptr %t1086
  store i64 116, ptr %t1087
  %r1088 = load i64, ptr %t1087
  %r1089 = call i64 @rt_err(i64 %r1088)
  store i64 %r1089, ptr %t1090
  store i64 111, ptr %t1091
  %r1092 = load i64, ptr %t1091
  %r1093 = call i64 @rt_err(i64 %r1092)
  store i64 %r1093, ptr %t1094
  store i64 114, ptr %t1095
  %r1096 = load i64, ptr %t1095
  %r1097 = call i64 @rt_err(i64 %r1096)
  store i64 %r1097, ptr %t1098
  ret i64 0
}
define i64 @rt_m_slice() {
entry:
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
  store i64 115, ptr %t1099
  %r1100 = load i64, ptr %t1099
  %r1101 = call i64 @rt_err(i64 %r1100)
  store i64 %r1101, ptr %t1102
  store i64 108, ptr %t1103
  %r1104 = load i64, ptr %t1103
  %r1105 = call i64 @rt_err(i64 %r1104)
  store i64 %r1105, ptr %t1106
  store i64 105, ptr %t1107
  %r1108 = load i64, ptr %t1107
  %r1109 = call i64 @rt_err(i64 %r1108)
  store i64 %r1109, ptr %t1110
  store i64 99, ptr %t1111
  %r1112 = load i64, ptr %t1111
  %r1113 = call i64 @rt_err(i64 %r1112)
  store i64 %r1113, ptr %t1114
  store i64 101, ptr %t1115
  %r1116 = load i64, ptr %t1115
  %r1117 = call i64 @rt_err(i64 %r1116)
  store i64 %r1117, ptr %t1118
  store i64 32, ptr %t1119
  %r1120 = load i64, ptr %t1119
  %r1121 = call i64 @rt_err(i64 %r1120)
  store i64 %r1121, ptr %t1122
  store i64 111, ptr %t1123
  %r1124 = load i64, ptr %t1123
  %r1125 = call i64 @rt_err(i64 %r1124)
  store i64 %r1125, ptr %t1126
  store i64 117, ptr %t1127
  %r1128 = load i64, ptr %t1127
  %r1129 = call i64 @rt_err(i64 %r1128)
  store i64 %r1129, ptr %t1130
  store i64 116, ptr %t1131
  %r1132 = load i64, ptr %t1131
  %r1133 = call i64 @rt_err(i64 %r1132)
  store i64 %r1133, ptr %t1134
  store i64 32, ptr %t1135
  %r1136 = load i64, ptr %t1135
  %r1137 = call i64 @rt_err(i64 %r1136)
  store i64 %r1137, ptr %t1138
  store i64 111, ptr %t1139
  %r1140 = load i64, ptr %t1139
  %r1141 = call i64 @rt_err(i64 %r1140)
  store i64 %r1141, ptr %t1142
  store i64 102, ptr %t1143
  %r1144 = load i64, ptr %t1143
  %r1145 = call i64 @rt_err(i64 %r1144)
  store i64 %r1145, ptr %t1146
  store i64 32, ptr %t1147
  %r1148 = load i64, ptr %t1147
  %r1149 = call i64 @rt_err(i64 %r1148)
  store i64 %r1149, ptr %t1150
  store i64 114, ptr %t1151
  %r1152 = load i64, ptr %t1151
  %r1153 = call i64 @rt_err(i64 %r1152)
  store i64 %r1153, ptr %t1154
  store i64 97, ptr %t1155
  %r1156 = load i64, ptr %t1155
  %r1157 = call i64 @rt_err(i64 %r1156)
  store i64 %r1157, ptr %t1158
  store i64 110, ptr %t1159
  %r1160 = load i64, ptr %t1159
  %r1161 = call i64 @rt_err(i64 %r1160)
  store i64 %r1161, ptr %t1162
  store i64 103, ptr %t1163
  %r1164 = load i64, ptr %t1163
  %r1165 = call i64 @rt_err(i64 %r1164)
  store i64 %r1165, ptr %t1166
  store i64 101, ptr %t1167
  %r1168 = load i64, ptr %t1167
  %r1169 = call i64 @rt_err(i64 %r1168)
  store i64 %r1169, ptr %t1170
  ret i64 0
}
define i64 @rt_m_utf8() {
entry:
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
  store i64 105, ptr %t1171
  %r1172 = load i64, ptr %t1171
  %r1173 = call i64 @rt_err(i64 %r1172)
  store i64 %r1173, ptr %t1174
  store i64 110, ptr %t1175
  %r1176 = load i64, ptr %t1175
  %r1177 = call i64 @rt_err(i64 %r1176)
  store i64 %r1177, ptr %t1178
  store i64 118, ptr %t1179
  %r1180 = load i64, ptr %t1179
  %r1181 = call i64 @rt_err(i64 %r1180)
  store i64 %r1181, ptr %t1182
  store i64 97, ptr %t1183
  %r1184 = load i64, ptr %t1183
  %r1185 = call i64 @rt_err(i64 %r1184)
  store i64 %r1185, ptr %t1186
  store i64 108, ptr %t1187
  %r1188 = load i64, ptr %t1187
  %r1189 = call i64 @rt_err(i64 %r1188)
  store i64 %r1189, ptr %t1190
  store i64 105, ptr %t1191
  %r1192 = load i64, ptr %t1191
  %r1193 = call i64 @rt_err(i64 %r1192)
  store i64 %r1193, ptr %t1194
  store i64 100, ptr %t1195
  %r1196 = load i64, ptr %t1195
  %r1197 = call i64 @rt_err(i64 %r1196)
  store i64 %r1197, ptr %t1198
  store i64 32, ptr %t1199
  %r1200 = load i64, ptr %t1199
  %r1201 = call i64 @rt_err(i64 %r1200)
  store i64 %r1201, ptr %t1202
  store i64 85, ptr %t1203
  %r1204 = load i64, ptr %t1203
  %r1205 = call i64 @rt_err(i64 %r1204)
  store i64 %r1205, ptr %t1206
  store i64 84, ptr %t1207
  %r1208 = load i64, ptr %t1207
  %r1209 = call i64 @rt_err(i64 %r1208)
  store i64 %r1209, ptr %t1210
  store i64 70, ptr %t1211
  %r1212 = load i64, ptr %t1211
  %r1213 = call i64 @rt_err(i64 %r1212)
  store i64 %r1213, ptr %t1214
  store i64 45, ptr %t1215
  %r1216 = load i64, ptr %t1215
  %r1217 = call i64 @rt_err(i64 %r1216)
  store i64 %r1217, ptr %t1218
  store i64 56, ptr %t1219
  %r1220 = load i64, ptr %t1219
  %r1221 = call i64 @rt_err(i64 %r1220)
  store i64 %r1221, ptr %t1222
  store i64 32, ptr %t1223
  %r1224 = load i64, ptr %t1223
  %r1225 = call i64 @rt_err(i64 %r1224)
  store i64 %r1225, ptr %t1226
  store i64 98, ptr %t1227
  %r1228 = load i64, ptr %t1227
  %r1229 = call i64 @rt_err(i64 %r1228)
  store i64 %r1229, ptr %t1230
  store i64 111, ptr %t1231
  %r1232 = load i64, ptr %t1231
  %r1233 = call i64 @rt_err(i64 %r1232)
  store i64 %r1233, ptr %t1234
  store i64 117, ptr %t1235
  %r1236 = load i64, ptr %t1235
  %r1237 = call i64 @rt_err(i64 %r1236)
  store i64 %r1237, ptr %t1238
  store i64 110, ptr %t1239
  %r1240 = load i64, ptr %t1239
  %r1241 = call i64 @rt_err(i64 %r1240)
  store i64 %r1241, ptr %t1242
  store i64 100, ptr %t1243
  %r1244 = load i64, ptr %t1243
  %r1245 = call i64 @rt_err(i64 %r1244)
  store i64 %r1245, ptr %t1246
  store i64 97, ptr %t1247
  %r1248 = load i64, ptr %t1247
  %r1249 = call i64 @rt_err(i64 %r1248)
  store i64 %r1249, ptr %t1250
  store i64 114, ptr %t1251
  %r1252 = load i64, ptr %t1251
  %r1253 = call i64 @rt_err(i64 %r1252)
  store i64 %r1253, ptr %t1254
  store i64 121, ptr %t1255
  %r1256 = load i64, ptr %t1255
  %r1257 = call i64 @rt_err(i64 %r1256)
  store i64 %r1257, ptr %t1258
  ret i64 0
}
define i64 @rt_m_prefix() {
entry:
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
  store i64 116, ptr %t1259
  %r1260 = load i64, ptr %t1259
  %r1261 = call i64 @rt_err(i64 %r1260)
  store i64 %r1261, ptr %t1262
  store i64 114, ptr %t1263
  %r1264 = load i64, ptr %t1263
  %r1265 = call i64 @rt_err(i64 %r1264)
  store i64 %r1265, ptr %t1266
  store i64 97, ptr %t1267
  %r1268 = load i64, ptr %t1267
  %r1269 = call i64 @rt_err(i64 %r1268)
  store i64 %r1269, ptr %t1270
  store i64 105, ptr %t1271
  %r1272 = load i64, ptr %t1271
  %r1273 = call i64 @rt_err(i64 %r1272)
  store i64 %r1273, ptr %t1274
  store i64 110, ptr %t1275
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
  store i64 112, ptr %t1287
  %r1288 = load i64, ptr %t1287
  %r1289 = call i64 @rt_err(i64 %r1288)
  store i64 %r1289, ptr %t1290
  store i64 97, ptr %t1291
  %r1292 = load i64, ptr %t1291
  %r1293 = call i64 @rt_err(i64 %r1292)
  store i64 %r1293, ptr %t1294
  store i64 110, ptr %t1295
  %r1296 = load i64, ptr %t1295
  %r1297 = call i64 @rt_err(i64 %r1296)
  store i64 %r1297, ptr %t1298
  store i64 105, ptr %t1299
  %r1300 = load i64, ptr %t1299
  %r1301 = call i64 @rt_err(i64 %r1300)
  store i64 %r1301, ptr %t1302
  store i64 99, ptr %t1303
  %r1304 = load i64, ptr %t1303
  %r1305 = call i64 @rt_err(i64 %r1304)
  store i64 %r1305, ptr %t1306
  store i64 58, ptr %t1307
  %r1308 = load i64, ptr %t1307
  %r1309 = call i64 @rt_err(i64 %r1308)
  store i64 %r1309, ptr %t1310
  store i64 32, ptr %t1311
  %r1312 = load i64, ptr %t1311
  %r1313 = call i64 @rt_err(i64 %r1312)
  store i64 %r1313, ptr %t1314
  ret i64 0
}
define i64 @rt_m_stats_a() {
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
  store i64 45, ptr %t1335
  %r1336 = load i64, ptr %t1335
  %r1337 = call i64 @rt_err(i64 %r1336)
  store i64 %r1337, ptr %t1338
  store i64 115, ptr %t1339
  %r1340 = load i64, ptr %t1339
  %r1341 = call i64 @rt_err(i64 %r1340)
  store i64 %r1341, ptr %t1342
  store i64 116, ptr %t1343
  %r1344 = load i64, ptr %t1343
  %r1345 = call i64 @rt_err(i64 %r1344)
  store i64 %r1345, ptr %t1346
  store i64 97, ptr %t1347
  %r1348 = load i64, ptr %t1347
  %r1349 = call i64 @rt_err(i64 %r1348)
  store i64 %r1349, ptr %t1350
  store i64 116, ptr %t1351
  %r1352 = load i64, ptr %t1351
  %r1353 = call i64 @rt_err(i64 %r1352)
  store i64 %r1353, ptr %t1354
  store i64 115, ptr %t1355
  %r1356 = load i64, ptr %t1355
  %r1357 = call i64 @rt_err(i64 %r1356)
  store i64 %r1357, ptr %t1358
  store i64 58, ptr %t1359
  %r1360 = load i64, ptr %t1359
  %r1361 = call i64 @rt_err(i64 %r1360)
  store i64 %r1361, ptr %t1362
  store i64 32, ptr %t1363
  %r1364 = load i64, ptr %t1363
  %r1365 = call i64 @rt_err(i64 %r1364)
  store i64 %r1365, ptr %t1366
  store i64 108, ptr %t1367
  %r1368 = load i64, ptr %t1367
  %r1369 = call i64 @rt_err(i64 %r1368)
  store i64 %r1369, ptr %t1370
  store i64 105, ptr %t1371
  %r1372 = load i64, ptr %t1371
  %r1373 = call i64 @rt_err(i64 %r1372)
  store i64 %r1373, ptr %t1374
  store i64 118, ptr %t1375
  %r1376 = load i64, ptr %t1375
  %r1377 = call i64 @rt_err(i64 %r1376)
  store i64 %r1377, ptr %t1378
  store i64 101, ptr %t1379
  %r1380 = load i64, ptr %t1379
  %r1381 = call i64 @rt_err(i64 %r1380)
  store i64 %r1381, ptr %t1382
  store i64 32, ptr %t1383
  %r1384 = load i64, ptr %t1383
  %r1385 = call i64 @rt_err(i64 %r1384)
  store i64 %r1385, ptr %t1386
  store i64 115, ptr %t1387
  %r1388 = load i64, ptr %t1387
  %r1389 = call i64 @rt_err(i64 %r1388)
  store i64 %r1389, ptr %t1390
  store i64 116, ptr %t1391
  %r1392 = load i64, ptr %t1391
  %r1393 = call i64 @rt_err(i64 %r1392)
  store i64 %r1393, ptr %t1394
  store i64 114, ptr %t1395
  %r1396 = load i64, ptr %t1395
  %r1397 = call i64 @rt_err(i64 %r1396)
  store i64 %r1397, ptr %t1398
  store i64 105, ptr %t1399
  %r1400 = load i64, ptr %t1399
  %r1401 = call i64 @rt_err(i64 %r1400)
  store i64 %r1401, ptr %t1402
  store i64 110, ptr %t1403
  %r1404 = load i64, ptr %t1403
  %r1405 = call i64 @rt_err(i64 %r1404)
  store i64 %r1405, ptr %t1406
  store i64 103, ptr %t1407
  %r1408 = load i64, ptr %t1407
  %r1409 = call i64 @rt_err(i64 %r1408)
  store i64 %r1409, ptr %t1410
  store i64 115, ptr %t1411
  %r1412 = load i64, ptr %t1411
  %r1413 = call i64 @rt_err(i64 %r1412)
  store i64 %r1413, ptr %t1414
  store i64 61, ptr %t1415
  %r1416 = load i64, ptr %t1415
  %r1417 = call i64 @rt_err(i64 %r1416)
  store i64 %r1417, ptr %t1418
  ret i64 0
}
define i64 @rt_m_stats_b() {
entry:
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
  store i64 32, ptr %t1419
  %r1420 = load i64, ptr %t1419
  %r1421 = call i64 @rt_err(i64 %r1420)
  store i64 %r1421, ptr %t1422
  store i64 118, ptr %t1423
  %r1424 = load i64, ptr %t1423
  %r1425 = call i64 @rt_err(i64 %r1424)
  store i64 %r1425, ptr %t1426
  store i64 101, ptr %t1427
  %r1428 = load i64, ptr %t1427
  %r1429 = call i64 @rt_err(i64 %r1428)
  store i64 %r1429, ptr %t1430
  store i64 99, ptr %t1431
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
define i64 @rt_m_stats_c() {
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
  store i64 32, ptr %t1443
  %r1444 = load i64, ptr %t1443
  %r1445 = call i64 @rt_err(i64 %r1444)
  store i64 %r1445, ptr %t1446
  store i64 98, ptr %t1447
  %r1448 = load i64, ptr %t1447
  %r1449 = call i64 @rt_err(i64 %r1448)
  store i64 %r1449, ptr %t1450
  store i64 111, ptr %t1451
  %r1452 = load i64, ptr %t1451
  %r1453 = call i64 @rt_err(i64 %r1452)
  store i64 %r1453, ptr %t1454
  store i64 120, ptr %t1455
  %r1456 = load i64, ptr %t1455
  %r1457 = call i64 @rt_err(i64 %r1456)
  store i64 %r1457, ptr %t1458
  store i64 101, ptr %t1459
  %r1460 = load i64, ptr %t1459
  %r1461 = call i64 @rt_err(i64 %r1460)
  store i64 %r1461, ptr %t1462
  store i64 115, ptr %t1463
  %r1464 = load i64, ptr %t1463
  %r1465 = call i64 @rt_err(i64 %r1464)
  store i64 %r1465, ptr %t1466
  store i64 61, ptr %t1467
  %r1468 = load i64, ptr %t1467
  %r1469 = call i64 @rt_err(i64 %r1468)
  store i64 %r1469, ptr %t1470
  ret i64 0
}
define i64 @rt_m_stats_d() {
entry:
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
  store i64 32, ptr %t1471
  %r1472 = load i64, ptr %t1471
  %r1473 = call i64 @rt_err(i64 %r1472)
  store i64 %r1473, ptr %t1474
  store i64 104, ptr %t1475
  %r1476 = load i64, ptr %t1475
  %r1477 = call i64 @rt_err(i64 %r1476)
  store i64 %r1477, ptr %t1478
  store i64 105, ptr %t1479
  %r1480 = load i64, ptr %t1479
  %r1481 = call i64 @rt_err(i64 %r1480)
  store i64 %r1481, ptr %t1482
  store i64 103, ptr %t1483
  %r1484 = load i64, ptr %t1483
  %r1485 = call i64 @rt_err(i64 %r1484)
  store i64 %r1485, ptr %t1486
  store i64 104, ptr %t1487
  %r1488 = load i64, ptr %t1487
  %r1489 = call i64 @rt_err(i64 %r1488)
  store i64 %r1489, ptr %t1490
  store i64 32, ptr %t1491
  %r1492 = load i64, ptr %t1491
  %r1493 = call i64 @rt_err(i64 %r1492)
  store i64 %r1493, ptr %t1494
  store i64 115, ptr %t1495
  %r1496 = load i64, ptr %t1495
  %r1497 = call i64 @rt_err(i64 %r1496)
  store i64 %r1497, ptr %t1498
  store i64 116, ptr %t1499
  %r1500 = load i64, ptr %t1499
  %r1501 = call i64 @rt_err(i64 %r1500)
  store i64 %r1501, ptr %t1502
  store i64 114, ptr %t1503
  %r1504 = load i64, ptr %t1503
  %r1505 = call i64 @rt_err(i64 %r1504)
  store i64 %r1505, ptr %t1506
  store i64 105, ptr %t1507
  %r1508 = load i64, ptr %t1507
  %r1509 = call i64 @rt_err(i64 %r1508)
  store i64 %r1509, ptr %t1510
  store i64 110, ptr %t1511
  %r1512 = load i64, ptr %t1511
  %r1513 = call i64 @rt_err(i64 %r1512)
  store i64 %r1513, ptr %t1514
  store i64 103, ptr %t1515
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
define i64 @rt_err_cstr(i64 %a49) {
entry:
  %t1527 = alloca i64
  %t1529 = alloca i64
  %t1531 = alloca i64
  %t1535 = alloca i64
  %t1538 = alloca i64
  %t1540 = alloca i64
  %t1542 = alloca i64
  %t1543 = alloca i64
  %t1548 = alloca i64
  %t1551 = alloca i64
  %t1557 = alloca i64
  %t1560 = alloca i64
  %t1561 = alloca i64
  %t1565 = alloca i64
  store i64 %a49, ptr %t1527
  %r1528 = load i64, ptr %t1527
  store i64 %r1528, ptr %t1529
  %r1530 = load i64, ptr %t1529
  store i64 %r1530, ptr %t1531
  br label %L1532
L1532:
  %r1534 = load i64, ptr %t1531
  store i64 %r1534, ptr %t1535
  %r1536 = load i64, ptr %t1535
  %r1537 = call i64 @rt_peek8(i64 %r1536)
  store i64 %r1537, ptr %t1538
  %r1539 = load i64, ptr %t1538
  store i64 %r1539, ptr %t1540
  %r1541 = load i64, ptr %t1540
  store i64 %r1541, ptr %t1542
  store i64 0, ptr %t1543
  %r1544 = load i64, ptr %t1542
  %r1545 = load i64, ptr %t1543
  %r1546 = icmp eq i64 %r1544, %r1545
  %r1547 = zext i1 %r1546 to i64
  store i64 %r1547, ptr %t1548
  %r1549 = load i64, ptr %t1548
  %r1550 = icmp ne i64 %r1549, 0
  store i64 zeroinitializer, ptr %t1551
  br i1 %r1550, label %L1552, label %L1554
L1552:
  br label %L1533
L1555:
  store i64 0, ptr %t1551
  br label %L1554
L1554:
  %r1556 = load i64, ptr %t1540
  store i64 %r1556, ptr %t1557
  %r1558 = load i64, ptr %t1557
  %r1559 = call i64 @rt_err(i64 %r1558)
  store i64 %r1559, ptr %t1560
  store i64 1, ptr %t1561
  %r1562 = load i64, ptr %t1531
  %r1563 = load i64, ptr %t1561
  %r1564 = call i64 @rt_wadd(i64 %r1562, i64 %r1563, i64 7)
  store i64 %r1564, ptr %t1565
  %r1566 = load i64, ptr %t1565
  store i64 %r1566, ptr %t1531
  br label %L1532
L1533:
  ret i64 0
}
define i64 @rt_err_int(i64 %a50) {
entry:
  %t1567 = alloca i64
  %t1569 = alloca i64
  %t1570 = alloca i64
  %t1575 = alloca i64
  %t1582 = alloca i64
  %t1585 = alloca i64
  %t1587 = alloca i64
  %t1588 = alloca i64
  %t1593 = alloca i64
  %t1601 = alloca i64
  %t1602 = alloca i64
  %t1606 = alloca i64
  %t1609 = alloca i64
  %t1596 = alloca i64
  %t1610 = alloca i64
  %t1612 = alloca i64
  %t1613 = alloca i64
  %t1617 = alloca i64
  %t1621 = alloca i64
  %t1624 = alloca i64
  %t1578 = alloca i64
  %t1627 = alloca i64
  %t1628 = alloca i64
  %t1633 = alloca i64
  %t1641 = alloca i64
  %t1642 = alloca i64
  %t1646 = alloca i64
  %t1649 = alloca i64
  %t1636 = alloca i64
  %t1650 = alloca i64
  %t1652 = alloca i64
  %t1653 = alloca i64
  %t1657 = alloca i64
  %t1661 = alloca i64
  %t1664 = alloca i64
  store i64 %a50, ptr %t1567
  %r1568 = load i64, ptr %t1567
  store i64 %r1568, ptr %t1569
  store i64 0, ptr %t1570
  %r1571 = load i64, ptr %t1569
  %r1572 = load i64, ptr %t1570
  %r1573 = icmp slt i64 %r1571, %r1572
  %r1574 = zext i1 %r1573 to i64
  store i64 %r1574, ptr %t1575
  %r1576 = load i64, ptr %t1575
  %r1577 = icmp ne i64 %r1576, 0
  store i64 zeroinitializer, ptr %t1578
  br i1 %r1577, label %L1579, label %L1581
L1579:
  store i64 45, ptr %t1582
  %r1583 = load i64, ptr %t1582
  %r1584 = call i64 @rt_err(i64 %r1583)
  store i64 %r1584, ptr %t1585
  %r1586 = load i64, ptr %t1567
  store i64 %r1586, ptr %t1587
  store i64 -10, ptr %t1588
  %r1589 = load i64, ptr %t1587
  %r1590 = load i64, ptr %t1588
  %r1591 = icmp sle i64 %r1589, %r1590
  %r1592 = zext i1 %r1591 to i64
  store i64 %r1592, ptr %t1593
  %r1594 = load i64, ptr %t1593
  %r1595 = icmp ne i64 %r1594, 0
  store i64 zeroinitializer, ptr %t1596
  br i1 %r1595, label %L1597, label %L1599
L1597:
  %r1600 = load i64, ptr %t1567
  store i64 %r1600, ptr %t1601
  store i64 10, ptr %t1602
  %r1603 = load i64, ptr %t1601
  %r1604 = load i64, ptr %t1602
  %r1605 = call i64 @rt_wquotient(i64 %r1603, i64 %r1604, i64 7)
  store i64 %r1605, ptr %t1606
  %r1607 = load i64, ptr %t1606
  %r1608 = call i64 @rt_err_digits_neg(i64 %r1607)
  store i64 %r1608, ptr %t1609
  store i64 0, ptr %t1596
  br label %L1599
L1599:
  store i64 48, ptr %t1610
  %r1611 = load i64, ptr %t1567
  store i64 %r1611, ptr %t1612
  store i64 10, ptr %t1613
  %r1614 = load i64, ptr %t1612
  %r1615 = load i64, ptr %t1613
  %r1616 = call i64 @rt_wremainder(i64 %r1614, i64 %r1615, i64 7)
  store i64 %r1616, ptr %t1617
  %r1618 = load i64, ptr %t1610
  %r1619 = load i64, ptr %t1617
  %r1620 = call i64 @rt_wsub(i64 %r1618, i64 %r1619, i64 7)
  store i64 %r1620, ptr %t1621
  %r1622 = load i64, ptr %t1621
  %r1623 = call i64 @rt_err(i64 %r1622)
  store i64 %r1623, ptr %t1624
  ret i64 0
L1625:
  store i64 0, ptr %t1578
  br label %L1581
L1581:
  %r1626 = load i64, ptr %t1567
  store i64 %r1626, ptr %t1627
  store i64 10, ptr %t1628
  %r1629 = load i64, ptr %t1627
  %r1630 = load i64, ptr %t1628
  %r1631 = icmp sge i64 %r1629, %r1630
  %r1632 = zext i1 %r1631 to i64
  store i64 %r1632, ptr %t1633
  %r1634 = load i64, ptr %t1633
  %r1635 = icmp ne i64 %r1634, 0
  store i64 zeroinitializer, ptr %t1636
  br i1 %r1635, label %L1637, label %L1639
L1637:
  %r1640 = load i64, ptr %t1567
  store i64 %r1640, ptr %t1641
  store i64 10, ptr %t1642
  %r1643 = load i64, ptr %t1641
  %r1644 = load i64, ptr %t1642
  %r1645 = call i64 @rt_wquotient(i64 %r1643, i64 %r1644, i64 7)
  store i64 %r1645, ptr %t1646
  %r1647 = load i64, ptr %t1646
  %r1648 = call i64 @rt_err_int(i64 %r1647)
  store i64 %r1648, ptr %t1649
  store i64 0, ptr %t1636
  br label %L1639
L1639:
  store i64 48, ptr %t1650
  %r1651 = load i64, ptr %t1567
  store i64 %r1651, ptr %t1652
  store i64 10, ptr %t1653
  %r1654 = load i64, ptr %t1652
  %r1655 = load i64, ptr %t1653
  %r1656 = call i64 @rt_wremainder(i64 %r1654, i64 %r1655, i64 7)
  store i64 %r1656, ptr %t1657
  %r1658 = load i64, ptr %t1650
  %r1659 = load i64, ptr %t1657
  %r1660 = call i64 @rt_wadd(i64 %r1658, i64 %r1659, i64 7)
  store i64 %r1660, ptr %t1661
  %r1662 = load i64, ptr %t1661
  %r1663 = call i64 @rt_err(i64 %r1662)
  store i64 %r1663, ptr %t1664
  ret i64 0
}
define i64 @rt_err_digits_neg(i64 %a51) {
entry:
  %t1665 = alloca i64
  %t1667 = alloca i64
  %t1668 = alloca i64
  %t1673 = alloca i64
  %t1681 = alloca i64
  %t1682 = alloca i64
  %t1686 = alloca i64
  %t1689 = alloca i64
  %t1676 = alloca i64
  %t1690 = alloca i64
  %t1692 = alloca i64
  %t1693 = alloca i64
  %t1697 = alloca i64
  %t1701 = alloca i64
  %t1704 = alloca i64
  store i64 %a51, ptr %t1665
  %r1666 = load i64, ptr %t1665
  store i64 %r1666, ptr %t1667
  store i64 -10, ptr %t1668
  %r1669 = load i64, ptr %t1667
  %r1670 = load i64, ptr %t1668
  %r1671 = icmp sle i64 %r1669, %r1670
  %r1672 = zext i1 %r1671 to i64
  store i64 %r1672, ptr %t1673
  %r1674 = load i64, ptr %t1673
  %r1675 = icmp ne i64 %r1674, 0
  store i64 zeroinitializer, ptr %t1676
  br i1 %r1675, label %L1677, label %L1679
L1677:
  %r1680 = load i64, ptr %t1665
  store i64 %r1680, ptr %t1681
  store i64 10, ptr %t1682
  %r1683 = load i64, ptr %t1681
  %r1684 = load i64, ptr %t1682
  %r1685 = call i64 @rt_wquotient(i64 %r1683, i64 %r1684, i64 7)
  store i64 %r1685, ptr %t1686
  %r1687 = load i64, ptr %t1686
  %r1688 = call i64 @rt_err_digits_neg(i64 %r1687)
  store i64 %r1688, ptr %t1689
  store i64 0, ptr %t1676
  br label %L1679
L1679:
  store i64 48, ptr %t1690
  %r1691 = load i64, ptr %t1665
  store i64 %r1691, ptr %t1692
  store i64 10, ptr %t1693
  %r1694 = load i64, ptr %t1692
  %r1695 = load i64, ptr %t1693
  %r1696 = call i64 @rt_wremainder(i64 %r1694, i64 %r1695, i64 7)
  store i64 %r1696, ptr %t1697
  %r1698 = load i64, ptr %t1690
  %r1699 = load i64, ptr %t1697
  %r1700 = call i64 @rt_wsub(i64 %r1698, i64 %r1699, i64 7)
  store i64 %r1700, ptr %t1701
  %r1702 = load i64, ptr %t1701
  %r1703 = call i64 @rt_err(i64 %r1702)
  store i64 %r1703, ptr %t1704
  ret i64 0
}
define i64 @rt_die() {
entry:
  %t1705 = alloca i64
  %t1708 = alloca i64
  %t1709 = alloca i64
  %t1712 = alloca i64
  %t1713 = alloca i64
  store i64 10, ptr %t1705
  %r1706 = load i64, ptr %t1705
  %r1707 = call i64 @rt_err(i64 %r1706)
  store i64 %r1707, ptr %t1708
  store i64 101, ptr %t1709
  %r1710 = load i64, ptr %t1709
  %r1711 = call i64 @rt_quit(i64 %r1710)
  store i64 %r1711, ptr %t1712
  store i64 0, ptr %t1713
  %r1714 = load i64, ptr %t1713
  ret i64 %r1714
}
define i64 @rt_panic_train(i64 %a52) {
entry:
  %t1715 = alloca i64
  %t1717 = alloca i64
  %t1719 = alloca i64
  %t1722 = alloca i64
  %t1724 = alloca i64
  store i64 %a52, ptr %t1715
  %r1716 = call i64 @rt_m_prefix()
  store i64 %r1716, ptr %t1717
  %r1718 = load i64, ptr %t1715
  store i64 %r1718, ptr %t1719
  %r1720 = load i64, ptr %t1719
  %r1721 = call i64 @rt_err_cstr(i64 %r1720)
  store i64 %r1721, ptr %t1722
  %r1723 = call i64 @rt_die()
  store i64 %r1723, ptr %t1724
  %r1725 = load i64, ptr %t1724
  ret i64 %r1725
}
define i64 @rt_demand(i64 %a53,i64 %a54) {
entry:
  %t1726 = alloca i64
  %t1727 = alloca i64
  %t1729 = alloca i64
  %t1730 = alloca i64
  %t1735 = alloca i64
  %t1742 = alloca i64
  %t1738 = alloca i64
  %t1746 = alloca i64
  %t1749 = alloca i64
  store i64 %a53, ptr %t1726
  store i64 %a54, ptr %t1727
  %r1728 = load i64, ptr %t1726
  store i64 %r1728, ptr %t1729
  store i64 0, ptr %t1730
  %r1731 = load i64, ptr %t1729
  %r1732 = load i64, ptr %t1730
  %r1733 = icmp ne i64 %r1731, %r1732
  %r1734 = zext i1 %r1733 to i64
  store i64 %r1734, ptr %t1735
  %r1736 = load i64, ptr %t1735
  %r1737 = icmp ne i64 %r1736, 0
  store i64 zeroinitializer, ptr %t1738
  br i1 %r1737, label %L1739, label %L1741
L1739:
  store i64 0, ptr %t1742
  %r1743 = load i64, ptr %t1742
  ret i64 %r1743
L1744:
  store i64 0, ptr %t1738
  br label %L1741
L1741:
  %r1745 = load i64, ptr %t1727
  store i64 %r1745, ptr %t1746
  %r1747 = load i64, ptr %t1746
  %r1748 = call i64 @rt_panic_train(i64 %r1747)
  store i64 %r1748, ptr %t1749
  %r1750 = load i64, ptr %t1749
  ret i64 %r1750
}
define i64 @rt_sv_fail() {
entry:
  %t1752 = alloca i64
  %t1754 = alloca i64
  %t1756 = alloca i64
  %r1751 = call i64 @rt_m_prefix()
  store i64 %r1751, ptr %t1752
  %r1753 = call i64 @rt_m_alloc()
  store i64 %r1753, ptr %t1754
  %r1755 = call i64 @rt_die()
  store i64 %r1755, ptr %t1756
  %r1757 = load i64, ptr %t1756
  ret i64 %r1757
}
define i64 @rt_max_word() {
entry:
  %t1758 = alloca i64
  store i64 9223372036854775807, ptr %t1758
  %r1759 = load i64, ptr %t1758
  ret i64 %r1759
}
define i64 @rt_grown_cap(i64 %a55,i64 %a56,i64 %a57) {
entry:
  %t1760 = alloca i64
  %t1761 = alloca i64
  %t1762 = alloca i64
  %t1764 = alloca i64
  %t1766 = alloca i64
  %t1768 = alloca i64
  %t1770 = alloca i64
  %t1775 = alloca i64
  %t1783 = alloca i64
  %t1778 = alloca i64
  %t1789 = alloca i64
  %t1791 = alloca i64
  %t1796 = alloca i64
  %t1800 = alloca i64
  %t1802 = alloca i64
  %t1803 = alloca i64
  %t1807 = alloca i64
  %t1812 = alloca i64
  %t1820 = alloca i64
  %t1815 = alloca i64
  %t1821 = alloca i64
  %t1825 = alloca i64
  %t1828 = alloca i64
  store i64 %a55, ptr %t1760
  store i64 %a56, ptr %t1761
  store i64 %a57, ptr %t1762
  %r1763 = load i64, ptr %t1760
  store i64 %r1763, ptr %t1764
  %r1765 = load i64, ptr %t1764
  store i64 %r1765, ptr %t1766
  %r1767 = load i64, ptr %t1766
  store i64 %r1767, ptr %t1768
  %r1769 = load i64, ptr %t1762
  store i64 %r1769, ptr %t1770
  %r1771 = load i64, ptr %t1768
  %r1772 = load i64, ptr %t1770
  %r1773 = icmp slt i64 %r1771, %r1772
  %r1774 = zext i1 %r1773 to i64
  store i64 %r1774, ptr %t1775
  %r1776 = load i64, ptr %t1775
  %r1777 = icmp ne i64 %r1776, 0
  store i64 zeroinitializer, ptr %t1778
  br i1 %r1777, label %L1779, label %L1781
L1779:
  %r1782 = load i64, ptr %t1762
  store i64 %r1782, ptr %t1783
  %r1784 = load i64, ptr %t1783
  store i64 %r1784, ptr %t1766
  store i64 0, ptr %t1778
  br label %L1781
L1781:
  br label %L1785
L1785:
  %r1788 = load i64, ptr %t1766
  store i64 %r1788, ptr %t1789
  %r1790 = load i64, ptr %t1761
  store i64 %r1790, ptr %t1791
  %r1792 = load i64, ptr %t1789
  %r1793 = load i64, ptr %t1791
  %r1794 = icmp slt i64 %r1792, %r1793
  %r1795 = zext i1 %r1794 to i64
  store i64 %r1795, ptr %t1796
  %r1797 = load i64, ptr %t1796
  %r1798 = icmp ne i64 %r1797, 0
  br i1 %r1798, label %L1786, label %L1787
L1786:
  %r1799 = load i64, ptr %t1766
  store i64 %r1799, ptr %t1800
  %r1801 = call i64 @rt_max_word()
  store i64 %r1801, ptr %t1802
  store i64 2, ptr %t1803
  %r1804 = load i64, ptr %t1802
  %r1805 = load i64, ptr %t1803
  %r1806 = call i64 @rt_wquotient(i64 %r1804, i64 %r1805, i64 7)
  store i64 %r1806, ptr %t1807
  %r1808 = load i64, ptr %t1800
  %r1809 = load i64, ptr %t1807
  %r1810 = icmp sgt i64 %r1808, %r1809
  %r1811 = zext i1 %r1810 to i64
  store i64 %r1811, ptr %t1812
  %r1813 = load i64, ptr %t1812
  %r1814 = icmp ne i64 %r1813, 0
  store i64 zeroinitializer, ptr %t1815
  br i1 %r1814, label %L1816, label %L1818
L1816:
  %r1819 = call i64 @rt_sv_fail()
  store i64 %r1819, ptr %t1820
  store i64 0, ptr %t1815
  br label %L1818
L1818:
  store i64 2, ptr %t1821
  %r1822 = load i64, ptr %t1766
  %r1823 = load i64, ptr %t1821
  %r1824 = call i64 @rt_wmul(i64 %r1822, i64 %r1823, i64 7)
  store i64 %r1824, ptr %t1825
  %r1826 = load i64, ptr %t1825
  store i64 %r1826, ptr %t1766
  br label %L1785
L1787:
  %r1827 = load i64, ptr %t1766
  store i64 %r1827, ptr %t1828
  %r1829 = load i64, ptr %t1828
  ret i64 %r1829
}
define i64 @rt_resize(i64 %a58,i64 %a59) {
entry:
  %t1830 = alloca i64
  %t1831 = alloca i64
  %t1833 = alloca i64
  %t1836 = alloca i64
  %t1841 = alloca i64
  %t1843 = alloca i64
  %t1845 = alloca i64
  %t1846 = alloca i64
  %t1851 = alloca i64
  %t1859 = alloca i64
  %t1854 = alloca i64
  %t1861 = alloca i64
  store i64 %a58, ptr %t1830
  store i64 %a59, ptr %t1831
  %r1832 = load i64, ptr %t1830
  store i64 %r1832, ptr %t1833
  %r1834 = load i64, ptr %t1833
  %r1835 = load i64, ptr %t1831
  store i64 %r1835, ptr %t1836
  %r1837 = load i64, ptr %t1836
  %r1838 = load i64, ptr %t1833
  %r1839 = load i64, ptr %t1836
  %r1840 = call i64 @realloc(i64 %r1838, i64 %r1839)
  store i64 %r1840, ptr %t1841
  %r1842 = load i64, ptr %t1841
  store i64 %r1842, ptr %t1843
  %r1844 = load i64, ptr %t1843
  store i64 %r1844, ptr %t1845
  store i64 0, ptr %t1846
  %r1847 = load i64, ptr %t1845
  %r1848 = load i64, ptr %t1846
  %r1849 = icmp eq i64 %r1847, %r1848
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
  %r1860 = load i64, ptr %t1843
  store i64 %r1860, ptr %t1861
  %r1862 = load i64, ptr %t1861
  ret i64 %r1862
}
define i64 @rt_s_slot(i64 %a60) {
entry:
  %t1863 = alloca i64
  %t1864 = alloca i64
  %t1867 = alloca i64
  %t1869 = alloca i64
  %t1870 = alloca i64
  %t1874 = alloca i64
  %t1878 = alloca i64
  store i64 %a60, ptr %t1863
  store i64 0, ptr %t1864
  %r1865 = load i64, ptr %t1864
  %r1866 = call i64 @rt_st(i64 %r1865)
  store i64 %r1866, ptr %t1867
  %r1868 = load i64, ptr %t1863
  store i64 %r1868, ptr %t1869
  store i64 24, ptr %t1870
  %r1871 = load i64, ptr %t1869
  %r1872 = load i64, ptr %t1870
  %r1873 = call i64 @rt_wmul(i64 %r1871, i64 %r1872, i64 7)
  store i64 %r1873, ptr %t1874
  %r1875 = load i64, ptr %t1867
  %r1876 = load i64, ptr %t1874
  %r1877 = call i64 @rt_wadd(i64 %r1875, i64 %r1876, i64 7)
  store i64 %r1877, ptr %t1878
  %r1879 = load i64, ptr %t1878
  ret i64 %r1879
}
define i64 @rt_sv_handle() {
entry:
  %t1880 = alloca i64
  %t1882 = alloca i64
  %t1885 = alloca i64
  %t1886 = alloca i64
  %t1890 = alloca i64
  %t1893 = alloca i64
  %t1894 = alloca i64
  %t1897 = alloca i64
  %t1898 = alloca i64
  %t1902 = alloca i64
  %t1904 = alloca i64
  %t1906 = alloca i64
  %t1907 = alloca i64
  %t1912 = alloca i64
  %t1920 = alloca i64
  %t1923 = alloca i64
  %t1925 = alloca i64
  %t1926 = alloca i64
  %t1929 = alloca i64
  %t1932 = alloca i64
  %t1933 = alloca i64
  %t1937 = alloca i64
  %t1940 = alloca i64
  %t1942 = alloca i64
  %t1944 = alloca i64
  %t1947 = alloca i64
  %t1949 = alloca i64
  %t1950 = alloca i64
  %t1954 = alloca i64
  %t1956 = alloca i64
  %t1959 = alloca i64
  %t1961 = alloca i64
  %t1962 = alloca i64
  %t1966 = alloca i64
  %t1968 = alloca i64
  %t1971 = alloca i64
  %t1973 = alloca i64
  %t1915 = alloca i64
  %t1976 = alloca i64
  %t1979 = alloca i64
  %t1980 = alloca i64
  %t1983 = alloca i64
  %t1988 = alloca i64
  %t1995 = alloca i64
  %t1998 = alloca i64
  %t1999 = alloca i64
  %t2003 = alloca i64
  %t2005 = alloca i64
  %t2006 = alloca i64
  %t2009 = alloca i64
  %t2010 = alloca i64
  %t2015 = alloca i64
  %t2022 = alloca i64
  %t2018 = alloca i64
  %t2025 = alloca i64
  %t2027 = alloca i64
  %t2028 = alloca i64
  %t2032 = alloca i64
  %t2037 = alloca i64
  %t2045 = alloca i64
  %t2040 = alloca i64
  %t2046 = alloca i64
  %t2048 = alloca i64
  %t2051 = alloca i64
  %t2054 = alloca i64
  %t2055 = alloca i64
  %t2059 = alloca i64
  %t2062 = alloca i64
  %t2065 = alloca i64
  %t2066 = alloca i64
  %t2069 = alloca i64
  %t2072 = alloca i64
  %t1991 = alloca i64
  %t2073 = alloca i64
  %t2076 = alloca i64
  %t2078 = alloca i64
  %t2080 = alloca i64
  %t2083 = alloca i64
  %t2085 = alloca i64
  %t2087 = alloca i64
  %t2089 = alloca i64
  %t2092 = alloca i64
  %t2094 = alloca i64
  %t2095 = alloca i64
  %t2099 = alloca i64
  %t2101 = alloca i64
  %t2104 = alloca i64
  %t2106 = alloca i64
  %t2107 = alloca i64
  %t2111 = alloca i64
  %t2113 = alloca i64
  %t2116 = alloca i64
  %t2117 = alloca i64
  %t2120 = alloca i64
  %t2121 = alloca i64
  %t2125 = alloca i64
  %t2128 = alloca i64
  %t2130 = alloca i64
  store i64 4, ptr %t1880
  %r1881 = load i64, ptr %t1880
  store i64 4, ptr %t1882
  %r1883 = load i64, ptr %t1882
  %r1884 = call i64 @rt_st(i64 %r1883)
  store i64 %r1884, ptr %t1885
  store i64 1, ptr %t1886
  %r1887 = load i64, ptr %t1885
  %r1888 = load i64, ptr %t1886
  %r1889 = call i64 @rt_wadd(i64 %r1887, i64 %r1888, i64 7)
  store i64 %r1889, ptr %t1890
  %r1891 = load i64, ptr %t1890
  %r1892 = call i64 @rt_set_st(i64 %r1881,i64 %r1891)
  store i64 %r1892, ptr %t1893
  store i64 3, ptr %t1894
  %r1895 = load i64, ptr %t1894
  %r1896 = call i64 @rt_st(i64 %r1895)
  store i64 %r1896, ptr %t1897
  store i64 1, ptr %t1898
  %r1899 = load i64, ptr %t1897
  %r1900 = load i64, ptr %t1898
  %r1901 = call i64 @rt_wsub(i64 %r1899, i64 %r1900, i64 7)
  store i64 %r1901, ptr %t1902
  %r1903 = load i64, ptr %t1902
  store i64 %r1903, ptr %t1904
  %r1905 = load i64, ptr %t1904
  store i64 %r1905, ptr %t1906
  store i64 0, ptr %t1907
  %r1908 = load i64, ptr %t1906
  %r1909 = load i64, ptr %t1907
  %r1910 = icmp sge i64 %r1908, %r1909
  %r1911 = zext i1 %r1910 to i64
  store i64 %r1911, ptr %t1912
  %r1913 = load i64, ptr %t1912
  %r1914 = icmp ne i64 %r1913, 0
  store i64 zeroinitializer, ptr %t1915
  br i1 %r1914, label %L1916, label %L1918
L1916:
  %r1919 = load i64, ptr %t1904
  store i64 %r1919, ptr %t1920
  %r1921 = load i64, ptr %t1920
  %r1922 = call i64 @rt_s_slot(i64 %r1921)
  store i64 %r1922, ptr %t1923
  %r1924 = load i64, ptr %t1923
  store i64 %r1924, ptr %t1925
  store i64 3, ptr %t1926
  %r1927 = load i64, ptr %t1926
  %r1928 = load i64, ptr %t1925
  store i64 %r1928, ptr %t1929
  %r1930 = load i64, ptr %t1929
  %r1931 = call i64 @rt_peek(i64 %r1930)
  store i64 %r1931, ptr %t1932
  store i64 1, ptr %t1933
  %r1934 = load i64, ptr %t1932
  %r1935 = load i64, ptr %t1933
  %r1936 = call i64 @rt_wadd(i64 %r1934, i64 %r1935, i64 7)
  store i64 %r1936, ptr %t1937
  %r1938 = load i64, ptr %t1937
  %r1939 = call i64 @rt_set_st(i64 %r1927,i64 %r1938)
  store i64 %r1939, ptr %t1940
  %r1941 = load i64, ptr %t1925
  store i64 %r1941, ptr %t1942
  %r1943 = load i64, ptr %t1942
  store i64 0, ptr %t1944
  %r1945 = load i64, ptr %t1944
  %r1946 = call i64 @rt_poke(i64 %r1943,i64 %r1945)
  store i64 %r1946, ptr %t1947
  %r1948 = load i64, ptr %t1925
  store i64 %r1948, ptr %t1949
  store i64 8, ptr %t1950
  %r1951 = load i64, ptr %t1949
  %r1952 = load i64, ptr %t1950
  %r1953 = call i64 @rt_wadd(i64 %r1951, i64 %r1952, i64 7)
  store i64 %r1953, ptr %t1954
  %r1955 = load i64, ptr %t1954
  store i64 0, ptr %t1956
  %r1957 = load i64, ptr %t1956
  %r1958 = call i64 @rt_poke(i64 %r1955,i64 %r1957)
  store i64 %r1958, ptr %t1959
  %r1960 = load i64, ptr %t1925
  store i64 %r1960, ptr %t1961
  store i64 16, ptr %t1962
  %r1963 = load i64, ptr %t1961
  %r1964 = load i64, ptr %t1962
  %r1965 = call i64 @rt_wadd(i64 %r1963, i64 %r1964, i64 7)
  store i64 %r1965, ptr %t1966
  %r1967 = load i64, ptr %t1966
  store i64 0, ptr %t1968
  %r1969 = load i64, ptr %t1968
  %r1970 = call i64 @rt_poke(i64 %r1967,i64 %r1969)
  store i64 %r1970, ptr %t1971
  %r1972 = load i64, ptr %t1904
  store i64 %r1972, ptr %t1973
  %r1974 = load i64, ptr %t1973
  ret i64 %r1974
L1975:
  store i64 0, ptr %t1915
  br label %L1918
L1918:
  store i64 1, ptr %t1976
  %r1977 = load i64, ptr %t1976
  %r1978 = call i64 @rt_st(i64 %r1977)
  store i64 %r1978, ptr %t1979
  store i64 2, ptr %t1980
  %r1981 = load i64, ptr %t1980
  %r1982 = call i64 @rt_st(i64 %r1981)
  store i64 %r1982, ptr %t1983
  %r1984 = load i64, ptr %t1979
  %r1985 = load i64, ptr %t1983
  %r1986 = icmp eq i64 %r1984, %r1985
  %r1987 = zext i1 %r1986 to i64
  store i64 %r1987, ptr %t1988
  %r1989 = load i64, ptr %t1988
  %r1990 = icmp ne i64 %r1989, 0
  store i64 zeroinitializer, ptr %t1991
  br i1 %r1990, label %L1992, label %L1994
L1992:
  store i64 2, ptr %t1995
  %r1996 = load i64, ptr %t1995
  %r1997 = call i64 @rt_st(i64 %r1996)
  store i64 %r1997, ptr %t1998
  store i64 2, ptr %t1999
  %r2000 = load i64, ptr %t1998
  %r2001 = load i64, ptr %t1999
  %r2002 = call i64 @rt_wmul(i64 %r2000, i64 %r2001, i64 7)
  store i64 %r2002, ptr %t2003
  %r2004 = load i64, ptr %t2003
  store i64 %r2004, ptr %t2005
  store i64 2, ptr %t2006
  %r2007 = load i64, ptr %t2006
  %r2008 = call i64 @rt_st(i64 %r2007)
  store i64 %r2008, ptr %t2009
  store i64 16, ptr %t2010
  %r2011 = load i64, ptr %t2009
  %r2012 = load i64, ptr %t2010
  %r2013 = icmp slt i64 %r2011, %r2012
  %r2014 = zext i1 %r2013 to i64
  store i64 %r2014, ptr %t2015
  %r2016 = load i64, ptr %t2015
  %r2017 = icmp ne i64 %r2016, 0
  store i64 zeroinitializer, ptr %t2018
  br i1 %r2017, label %L2019, label %L2021
L2019:
  store i64 16, ptr %t2022
  %r2023 = load i64, ptr %t2022
  store i64 %r2023, ptr %t2005
  store i64 0, ptr %t2018
  br label %L2021
L2021:
  %r2024 = load i64, ptr %t2005
  store i64 %r2024, ptr %t2025
  %r2026 = call i64 @rt_max_word()
  store i64 %r2026, ptr %t2027
  store i64 24, ptr %t2028
  %r2029 = load i64, ptr %t2027
  %r2030 = load i64, ptr %t2028
  %r2031 = call i64 @rt_wquotient(i64 %r2029, i64 %r2030, i64 7)
  store i64 %r2031, ptr %t2032
  %r2033 = load i64, ptr %t2025
  %r2034 = load i64, ptr %t2032
  %r2035 = icmp sgt i64 %r2033, %r2034
  %r2036 = zext i1 %r2035 to i64
  store i64 %r2036, ptr %t2037
  %r2038 = load i64, ptr %t2037
  %r2039 = icmp ne i64 %r2038, 0
  store i64 zeroinitializer, ptr %t2040
  br i1 %r2039, label %L2041, label %L2043
L2041:
  %r2044 = call i64 @rt_sv_fail()
  store i64 %r2044, ptr %t2045
  store i64 0, ptr %t2040
  br label %L2043
L2043:
  store i64 0, ptr %t2046
  %r2047 = load i64, ptr %t2046
  store i64 0, ptr %t2048
  %r2049 = load i64, ptr %t2048
  %r2050 = call i64 @rt_st(i64 %r2049)
  store i64 %r2050, ptr %t2051
  %r2052 = load i64, ptr %t2051
  %r2053 = load i64, ptr %t2005
  store i64 %r2053, ptr %t2054
  store i64 24, ptr %t2055
  %r2056 = load i64, ptr %t2054
  %r2057 = load i64, ptr %t2055
  %r2058 = call i64 @rt_wmul(i64 %r2056, i64 %r2057, i64 7)
  store i64 %r2058, ptr %t2059
  %r2060 = load i64, ptr %t2059
  %r2061 = call i64 @rt_resize(i64 %r2052,i64 %r2060)
  store i64 %r2061, ptr %t2062
  %r2063 = load i64, ptr %t2062
  %r2064 = call i64 @rt_set_st(i64 %r2047,i64 %r2063)
  store i64 %r2064, ptr %t2065
  store i64 2, ptr %t2066
  %r2067 = load i64, ptr %t2066
  %r2068 = load i64, ptr %t2005
  store i64 %r2068, ptr %t2069
  %r2070 = load i64, ptr %t2069
  %r2071 = call i64 @rt_set_st(i64 %r2067,i64 %r2070)
  store i64 %r2071, ptr %t2072
  store i64 0, ptr %t1991
  br label %L1994
L1994:
  store i64 1, ptr %t2073
  %r2074 = load i64, ptr %t2073
  %r2075 = call i64 @rt_st(i64 %r2074)
  store i64 %r2075, ptr %t2076
  %r2077 = load i64, ptr %t2076
  store i64 %r2077, ptr %t2078
  %r2079 = load i64, ptr %t2078
  store i64 %r2079, ptr %t2080
  %r2081 = load i64, ptr %t2080
  %r2082 = call i64 @rt_s_slot(i64 %r2081)
  store i64 %r2082, ptr %t2083
  %r2084 = load i64, ptr %t2083
  store i64 %r2084, ptr %t2085
  %r2086 = load i64, ptr %t2085
  store i64 %r2086, ptr %t2087
  %r2088 = load i64, ptr %t2087
  store i64 0, ptr %t2089
  %r2090 = load i64, ptr %t2089
  %r2091 = call i64 @rt_poke(i64 %r2088,i64 %r2090)
  store i64 %r2091, ptr %t2092
  %r2093 = load i64, ptr %t2085
  store i64 %r2093, ptr %t2094
  store i64 8, ptr %t2095
  %r2096 = load i64, ptr %t2094
  %r2097 = load i64, ptr %t2095
  %r2098 = call i64 @rt_wadd(i64 %r2096, i64 %r2097, i64 7)
  store i64 %r2098, ptr %t2099
  %r2100 = load i64, ptr %t2099
  store i64 0, ptr %t2101
  %r2102 = load i64, ptr %t2101
  %r2103 = call i64 @rt_poke(i64 %r2100,i64 %r2102)
  store i64 %r2103, ptr %t2104
  %r2105 = load i64, ptr %t2085
  store i64 %r2105, ptr %t2106
  store i64 16, ptr %t2107
  %r2108 = load i64, ptr %t2106
  %r2109 = load i64, ptr %t2107
  %r2110 = call i64 @rt_wadd(i64 %r2108, i64 %r2109, i64 7)
  store i64 %r2110, ptr %t2111
  %r2112 = load i64, ptr %t2111
  store i64 0, ptr %t2113
  %r2114 = load i64, ptr %t2113
  %r2115 = call i64 @rt_poke(i64 %r2112,i64 %r2114)
  store i64 %r2115, ptr %t2116
  store i64 1, ptr %t2117
  %r2118 = load i64, ptr %t2117
  %r2119 = load i64, ptr %t2078
  store i64 %r2119, ptr %t2120
  store i64 1, ptr %t2121
  %r2122 = load i64, ptr %t2120
  %r2123 = load i64, ptr %t2121
  %r2124 = call i64 @rt_wadd(i64 %r2122, i64 %r2123, i64 7)
  store i64 %r2124, ptr %t2125
  %r2126 = load i64, ptr %t2125
  %r2127 = call i64 @rt_set_st(i64 %r2118,i64 %r2126)
  store i64 %r2127, ptr %t2128
  %r2129 = load i64, ptr %t2078
  store i64 %r2129, ptr %t2130
  %r2131 = load i64, ptr %t2130
  ret i64 %r2131
}
define i64 @rt_sv_obj(i64 %a61) {
entry:
  %t2132 = alloca i64
  %t2134 = alloca i64
  %t2135 = alloca i64
  %t2140 = alloca i64
  %t2142 = alloca i64
  %t2148 = alloca i64
  %t2149 = alloca i64
  %t2152 = alloca i64
  %t2157 = alloca i64
  %t2166 = alloca i64
  %t2168 = alloca i64
  %t2170 = alloca i64
  %t2161 = alloca i64
  %t2172 = alloca i64
  %t2175 = alloca i64
  %t2177 = alloca i64
  %t2179 = alloca i64
  %t2180 = alloca i64
  %t2184 = alloca i64
  %t2187 = alloca i64
  %t2188 = alloca i64
  %t2193 = alloca i64
  %t2201 = alloca i64
  %t2203 = alloca i64
  %t2205 = alloca i64
  %t2196 = alloca i64
  %t2207 = alloca i64
  store i64 %a61, ptr %t2132
  %r2133 = load i64, ptr %t2132
  store i64 %r2133, ptr %t2134
  store i64 0, ptr %t2135
  %r2136 = load i64, ptr %t2134
  %r2137 = load i64, ptr %t2135
  %r2138 = icmp slt i64 %r2136, %r2137
  %r2139 = zext i1 %r2138 to i64
  store i64 %r2139, ptr %t2140
  %r2141 = load i64, ptr %t2140
  store i64 %r2141, ptr %t2142
  %r2143 = load i64, ptr %t2142
  %r2144 = icmp ne i64 %r2143, 0
  br i1 %r2144, label %L2146, label %L2145
L2145:
  %r2147 = load i64, ptr %t2132
  store i64 %r2147, ptr %t2148
  store i64 1, ptr %t2149
  %r2150 = load i64, ptr %t2149
  %r2151 = call i64 @rt_st(i64 %r2150)
  store i64 %r2151, ptr %t2152
  %r2153 = load i64, ptr %t2148
  %r2154 = load i64, ptr %t2152
  %r2155 = icmp sge i64 %r2153, %r2154
  %r2156 = zext i1 %r2155 to i64
  store i64 %r2156, ptr %t2157
  %r2158 = load i64, ptr %t2157
  store i64 %r2158, ptr %t2142
  br label %L2146
L2146:
  %r2159 = load i64, ptr %t2142
  %r2160 = icmp ne i64 %r2159, 0
  store i64 zeroinitializer, ptr %t2161
  br i1 %r2160, label %L2162, label %L2164
L2162:
  %r2165 = call i64 @rt_m_prefix()
  store i64 %r2165, ptr %t2166
  %r2167 = call i64 @rt_m_str_range()
  store i64 %r2167, ptr %t2168
  %r2169 = call i64 @rt_die()
  store i64 %r2169, ptr %t2170
  store i64 0, ptr %t2161
  br label %L2164
L2164:
  %r2171 = load i64, ptr %t2132
  store i64 %r2171, ptr %t2172
  %r2173 = load i64, ptr %t2172
  %r2174 = call i64 @rt_s_slot(i64 %r2173)
  store i64 %r2174, ptr %t2175
  %r2176 = load i64, ptr %t2175
  store i64 %r2176, ptr %t2177
  %r2178 = load i64, ptr %t2177
  store i64 %r2178, ptr %t2179
  store i64 8, ptr %t2180
  %r2181 = load i64, ptr %t2179
  %r2182 = load i64, ptr %t2180
  %r2183 = call i64 @rt_wadd(i64 %r2181, i64 %r2182, i64 7)
  store i64 %r2183, ptr %t2184
  %r2185 = load i64, ptr %t2184
  %r2186 = call i64 @rt_peek(i64 %r2185)
  store i64 %r2186, ptr %t2187
  store i64 -1, ptr %t2188
  %r2189 = load i64, ptr %t2187
  %r2190 = load i64, ptr %t2188
  %r2191 = icmp eq i64 %r2189, %r2190
  %r2192 = zext i1 %r2191 to i64
  store i64 %r2192, ptr %t2193
  %r2194 = load i64, ptr %t2193
  %r2195 = icmp ne i64 %r2194, 0
  store i64 zeroinitializer, ptr %t2196
  br i1 %r2195, label %L2197, label %L2199
L2197:
  %r2200 = call i64 @rt_m_prefix()
  store i64 %r2200, ptr %t2201
  %r2202 = call i64 @rt_m_str_freed()
  store i64 %r2202, ptr %t2203
  %r2204 = call i64 @rt_die()
  store i64 %r2204, ptr %t2205
  store i64 0, ptr %t2196
  br label %L2199
L2199:
  %r2206 = load i64, ptr %t2177
  store i64 %r2206, ptr %t2207
  %r2208 = load i64, ptr %t2207
  ret i64 %r2208
}
define i64 @rt_s_reserve(i64 %a62,i64 %a63) {
entry:
  %t2209 = alloca i64
  %t2210 = alloca i64
  %t2212 = alloca i64
  %t2214 = alloca i64
  %t2215 = alloca i64
  %t2219 = alloca i64
  %t2222 = alloca i64
  %t2227 = alloca i64
  %t2235 = alloca i64
  %t2236 = alloca i64
  %t2240 = alloca i64
  %t2243 = alloca i64
  %t2246 = alloca i64
  %t2248 = alloca i64
  %t2251 = alloca i64
  %t2253 = alloca i64
  %t2255 = alloca i64
  %t2256 = alloca i64
  %t2260 = alloca i64
  %t2263 = alloca i64
  %t2264 = alloca i64
  %t2268 = alloca i64
  %t2271 = alloca i64
  %t2274 = alloca i64
  %t2277 = alloca i64
  %t2280 = alloca i64
  %t2282 = alloca i64
  %t2283 = alloca i64
  %t2287 = alloca i64
  %t2290 = alloca i64
  %t2293 = alloca i64
  %t2230 = alloca i64
  store i64 %a62, ptr %t2209
  store i64 %a63, ptr %t2210
  %r2211 = load i64, ptr %t2210
  store i64 %r2211, ptr %t2212
  %r2213 = load i64, ptr %t2209
  store i64 %r2213, ptr %t2214
  store i64 8, ptr %t2215
  %r2216 = load i64, ptr %t2214
  %r2217 = load i64, ptr %t2215
  %r2218 = call i64 @rt_wadd(i64 %r2216, i64 %r2217, i64 7)
  store i64 %r2218, ptr %t2219
  %r2220 = load i64, ptr %t2219
  %r2221 = call i64 @rt_peek(i64 %r2220)
  store i64 %r2221, ptr %t2222
  %r2223 = load i64, ptr %t2212
  %r2224 = load i64, ptr %t2222
  %r2225 = icmp sgt i64 %r2223, %r2224
  %r2226 = zext i1 %r2225 to i64
  store i64 %r2226, ptr %t2227
  %r2228 = load i64, ptr %t2227
  %r2229 = icmp ne i64 %r2228, 0
  store i64 zeroinitializer, ptr %t2230
  br i1 %r2229, label %L2231, label %L2233
L2231:
  %r2234 = load i64, ptr %t2209
  store i64 %r2234, ptr %t2235
  store i64 8, ptr %t2236
  %r2237 = load i64, ptr %t2235
  %r2238 = load i64, ptr %t2236
  %r2239 = call i64 @rt_wadd(i64 %r2237, i64 %r2238, i64 7)
  store i64 %r2239, ptr %t2240
  %r2241 = load i64, ptr %t2240
  %r2242 = call i64 @rt_peek(i64 %r2241)
  store i64 %r2242, ptr %t2243
  %r2244 = load i64, ptr %t2243
  %r2245 = load i64, ptr %t2210
  store i64 %r2245, ptr %t2246
  %r2247 = load i64, ptr %t2246
  store i64 16, ptr %t2248
  %r2249 = load i64, ptr %t2248
  %r2250 = call i64 @rt_grown_cap(i64 %r2244,i64 %r2247,i64 %r2249)
  store i64 %r2250, ptr %t2251
  %r2252 = load i64, ptr %t2251
  store i64 %r2252, ptr %t2253
  %r2254 = load i64, ptr %t2209
  store i64 %r2254, ptr %t2255
  store i64 16, ptr %t2256
  %r2257 = load i64, ptr %t2255
  %r2258 = load i64, ptr %t2256
  %r2259 = call i64 @rt_wadd(i64 %r2257, i64 %r2258, i64 7)
  store i64 %r2259, ptr %t2260
  %r2261 = load i64, ptr %t2260
  %r2262 = load i64, ptr %t2209
  store i64 %r2262, ptr %t2263
  store i64 16, ptr %t2264
  %r2265 = load i64, ptr %t2263
  %r2266 = load i64, ptr %t2264
  %r2267 = call i64 @rt_wadd(i64 %r2265, i64 %r2266, i64 7)
  store i64 %r2267, ptr %t2268
  %r2269 = load i64, ptr %t2268
  %r2270 = call i64 @rt_peek(i64 %r2269)
  store i64 %r2270, ptr %t2271
  %r2272 = load i64, ptr %t2271
  %r2273 = load i64, ptr %t2253
  store i64 %r2273, ptr %t2274
  %r2275 = load i64, ptr %t2274
  %r2276 = call i64 @rt_resize(i64 %r2272,i64 %r2275)
  store i64 %r2276, ptr %t2277
  %r2278 = load i64, ptr %t2277
  %r2279 = call i64 @rt_poke(i64 %r2261,i64 %r2278)
  store i64 %r2279, ptr %t2280
  %r2281 = load i64, ptr %t2209
  store i64 %r2281, ptr %t2282
  store i64 8, ptr %t2283
  %r2284 = load i64, ptr %t2282
  %r2285 = load i64, ptr %t2283
  %r2286 = call i64 @rt_wadd(i64 %r2284, i64 %r2285, i64 7)
  store i64 %r2286, ptr %t2287
  %r2288 = load i64, ptr %t2287
  %r2289 = load i64, ptr %t2253
  store i64 %r2289, ptr %t2290
  %r2291 = load i64, ptr %t2290
  %r2292 = call i64 @rt_poke(i64 %r2288,i64 %r2291)
  store i64 %r2292, ptr %t2293
  store i64 0, ptr %t2230
  br label %L2233
L2233:
  %r2294 = load i64, ptr %t2230
  ret i64 %r2294
}
define i64 @rt_str_free(i64 %a64) {
entry:
  %t2295 = alloca i64
  %t2297 = alloca i64
  %t2298 = alloca i64
  %t2303 = alloca i64
  %t2310 = alloca i64
  %t2306 = alloca i64
  %t2314 = alloca i64
  %t2317 = alloca i64
  %t2319 = alloca i64
  %t2321 = alloca i64
  %t2322 = alloca i64
  %t2326 = alloca i64
  %t2329 = alloca i64
  %t2333 = alloca i64
  %t2334 = alloca i64
  %t2338 = alloca i64
  %t2340 = alloca i64
  %t2343 = alloca i64
  %t2345 = alloca i64
  %t2346 = alloca i64
  %t2350 = alloca i64
  %t2352 = alloca i64
  %t2355 = alloca i64
  %t2357 = alloca i64
  %t2359 = alloca i64
  %t2362 = alloca i64
  %t2363 = alloca i64
  %t2367 = alloca i64
  %t2370 = alloca i64
  %t2371 = alloca i64
  %t2374 = alloca i64
  %t2375 = alloca i64
  %t2379 = alloca i64
  %t2382 = alloca i64
  %t2383 = alloca i64
  %t2385 = alloca i64
  %t2388 = alloca i64
  %t2389 = alloca i64
  %t2393 = alloca i64
  %t2396 = alloca i64
  %t2397 = alloca i64
  store i64 %a64, ptr %t2295
  %r2296 = load i64, ptr %t2295
  store i64 %r2296, ptr %t2297
  store i64 -1, ptr %t2298
  %r2299 = load i64, ptr %t2297
  %r2300 = load i64, ptr %t2298
  %r2301 = icmp eq i64 %r2299, %r2300
  %r2302 = zext i1 %r2301 to i64
  store i64 %r2302, ptr %t2303
  %r2304 = load i64, ptr %t2303
  %r2305 = icmp ne i64 %r2304, 0
  store i64 zeroinitializer, ptr %t2306
  br i1 %r2305, label %L2307, label %L2309
L2307:
  store i64 0, ptr %t2310
  %r2311 = load i64, ptr %t2310
  ret i64 %r2311
L2312:
  store i64 0, ptr %t2306
  br label %L2309
L2309:
  %r2313 = load i64, ptr %t2295
  store i64 %r2313, ptr %t2314
  %r2315 = load i64, ptr %t2314
  %r2316 = call i64 @rt_sv_obj(i64 %r2315)
  store i64 %r2316, ptr %t2317
  %r2318 = load i64, ptr %t2317
  store i64 %r2318, ptr %t2319
  %r2320 = load i64, ptr %t2319
  store i64 %r2320, ptr %t2321
  store i64 16, ptr %t2322
  %r2323 = load i64, ptr %t2321
  %r2324 = load i64, ptr %t2322
  %r2325 = call i64 @rt_wadd(i64 %r2323, i64 %r2324, i64 7)
  store i64 %r2325, ptr %t2326
  %r2327 = load i64, ptr %t2326
  %r2328 = call i64 @rt_peek(i64 %r2327)
  store i64 %r2328, ptr %t2329
  %r2330 = load i64, ptr %t2329
  %r2331 = load i64, ptr %t2329
  call void @free(i64 %r2331)
  %r2332 = load i64, ptr %t2319
  store i64 %r2332, ptr %t2333
  store i64 16, ptr %t2334
  %r2335 = load i64, ptr %t2333
  %r2336 = load i64, ptr %t2334
  %r2337 = call i64 @rt_wadd(i64 %r2335, i64 %r2336, i64 7)
  store i64 %r2337, ptr %t2338
  %r2339 = load i64, ptr %t2338
  store i64 0, ptr %t2340
  %r2341 = load i64, ptr %t2340
  %r2342 = call i64 @rt_poke(i64 %r2339,i64 %r2341)
  store i64 %r2342, ptr %t2343
  %r2344 = load i64, ptr %t2319
  store i64 %r2344, ptr %t2345
  store i64 8, ptr %t2346
  %r2347 = load i64, ptr %t2345
  %r2348 = load i64, ptr %t2346
  %r2349 = call i64 @rt_wadd(i64 %r2347, i64 %r2348, i64 7)
  store i64 %r2349, ptr %t2350
  %r2351 = load i64, ptr %t2350
  store i64 -1, ptr %t2352
  %r2353 = load i64, ptr %t2352
  %r2354 = call i64 @rt_poke(i64 %r2351,i64 %r2353)
  store i64 %r2354, ptr %t2355
  %r2356 = load i64, ptr %t2319
  store i64 %r2356, ptr %t2357
  %r2358 = load i64, ptr %t2357
  store i64 3, ptr %t2359
  %r2360 = load i64, ptr %t2359
  %r2361 = call i64 @rt_st(i64 %r2360)
  store i64 %r2361, ptr %t2362
  store i64 1, ptr %t2363
  %r2364 = load i64, ptr %t2362
  %r2365 = load i64, ptr %t2363
  %r2366 = call i64 @rt_wsub(i64 %r2364, i64 %r2365, i64 7)
  store i64 %r2366, ptr %t2367
  %r2368 = load i64, ptr %t2367
  %r2369 = call i64 @rt_poke(i64 %r2358,i64 %r2368)
  store i64 %r2369, ptr %t2370
  store i64 3, ptr %t2371
  %r2372 = load i64, ptr %t2371
  %r2373 = load i64, ptr %t2295
  store i64 %r2373, ptr %t2374
  store i64 1, ptr %t2375
  %r2376 = load i64, ptr %t2374
  %r2377 = load i64, ptr %t2375
  %r2378 = call i64 @rt_wadd(i64 %r2376, i64 %r2377, i64 7)
  store i64 %r2378, ptr %t2379
  %r2380 = load i64, ptr %t2379
  %r2381 = call i64 @rt_set_st(i64 %r2372,i64 %r2380)
  store i64 %r2381, ptr %t2382
  store i64 4, ptr %t2383
  %r2384 = load i64, ptr %t2383
  store i64 4, ptr %t2385
  %r2386 = load i64, ptr %t2385
  %r2387 = call i64 @rt_st(i64 %r2386)
  store i64 %r2387, ptr %t2388
  store i64 1, ptr %t2389
  %r2390 = load i64, ptr %t2388
  %r2391 = load i64, ptr %t2389
  %r2392 = call i64 @rt_wsub(i64 %r2390, i64 %r2391, i64 7)
  store i64 %r2392, ptr %t2393
  %r2394 = load i64, ptr %t2393
  %r2395 = call i64 @rt_set_st(i64 %r2384,i64 %r2394)
  store i64 %r2395, ptr %t2396
  store i64 0, ptr %t2397
  %r2398 = load i64, ptr %t2397
  ret i64 %r2398
}
define i64 @rt_str_new() {
entry:
  %t2400 = alloca i64
  %r2399 = call i64 @rt_sv_handle()
  store i64 %r2399, ptr %t2400
  %r2401 = load i64, ptr %t2400
  ret i64 %r2401
}
define i64 @rt_str_copy(i64 %a65) {
entry:
  %t2402 = alloca i64
  %t2404 = alloca i64
  %t2407 = alloca i64
  %t2410 = alloca i64
  %t2412 = alloca i64
  %t2414 = alloca i64
  %t2416 = alloca i64
  %t2418 = alloca i64
  %t2419 = alloca i64
  %t2424 = alloca i64
  %t2432 = alloca i64
  %t2435 = alloca i64
  %t2437 = alloca i64
  %t2439 = alloca i64
  %t2442 = alloca i64
  %t2445 = alloca i64
  %t2447 = alloca i64
  %t2448 = alloca i64
  %t2452 = alloca i64
  %t2455 = alloca i64
  %t2458 = alloca i64
  %t2461 = alloca i64
  %t2462 = alloca i64
  %t2466 = alloca i64
  %t2469 = alloca i64
  %t2472 = alloca i64
  %t2478 = alloca i64
  %t2480 = alloca i64
  %t2483 = alloca i64
  %t2486 = alloca i64
  %t2427 = alloca i64
  %t2488 = alloca i64
  store i64 %a65, ptr %t2402
  %r2403 = load i64, ptr %t2402
  store i64 %r2403, ptr %t2404
  %r2405 = load i64, ptr %t2404
  %r2406 = call i64 @rt_sv_obj(i64 %r2405)
  store i64 %r2406, ptr %t2407
  %r2408 = load i64, ptr %t2407
  %r2409 = call i64 @rt_peek(i64 %r2408)
  store i64 %r2409, ptr %t2410
  %r2411 = load i64, ptr %t2410
  store i64 %r2411, ptr %t2412
  %r2413 = call i64 @rt_sv_handle()
  store i64 %r2413, ptr %t2414
  %r2415 = load i64, ptr %t2414
  store i64 %r2415, ptr %t2416
  %r2417 = load i64, ptr %t2412
  store i64 %r2417, ptr %t2418
  store i64 0, ptr %t2419
  %r2420 = load i64, ptr %t2418
  %r2421 = load i64, ptr %t2419
  %r2422 = icmp sgt i64 %r2420, %r2421
  %r2423 = zext i1 %r2422 to i64
  store i64 %r2423, ptr %t2424
  %r2425 = load i64, ptr %t2424
  %r2426 = icmp ne i64 %r2425, 0
  store i64 zeroinitializer, ptr %t2427
  br i1 %r2426, label %L2428, label %L2430
L2428:
  %r2431 = load i64, ptr %t2416
  store i64 %r2431, ptr %t2432
  %r2433 = load i64, ptr %t2432
  %r2434 = call i64 @rt_sv_obj(i64 %r2433)
  store i64 %r2434, ptr %t2435
  %r2436 = load i64, ptr %t2435
  store i64 %r2436, ptr %t2437
  %r2438 = load i64, ptr %t2437
  store i64 %r2438, ptr %t2439
  %r2440 = load i64, ptr %t2439
  %r2441 = load i64, ptr %t2412
  store i64 %r2441, ptr %t2442
  %r2443 = load i64, ptr %t2442
  %r2444 = call i64 @rt_s_reserve(i64 %r2440,i64 %r2443)
  store i64 %r2444, ptr %t2445
  %r2446 = load i64, ptr %t2437
  store i64 %r2446, ptr %t2447
  store i64 16, ptr %t2448
  %r2449 = load i64, ptr %t2447
  %r2450 = load i64, ptr %t2448
  %r2451 = call i64 @rt_wadd(i64 %r2449, i64 %r2450, i64 7)
  store i64 %r2451, ptr %t2452
  %r2453 = load i64, ptr %t2452
  %r2454 = call i64 @rt_peek(i64 %r2453)
  store i64 %r2454, ptr %t2455
  %r2456 = load i64, ptr %t2455
  %r2457 = load i64, ptr %t2402
  store i64 %r2457, ptr %t2458
  %r2459 = load i64, ptr %t2458
  %r2460 = call i64 @rt_sv_obj(i64 %r2459)
  store i64 %r2460, ptr %t2461
  store i64 16, ptr %t2462
  %r2463 = load i64, ptr %t2461
  %r2464 = load i64, ptr %t2462
  %r2465 = call i64 @rt_wadd(i64 %r2463, i64 %r2464, i64 7)
  store i64 %r2465, ptr %t2466
  %r2467 = load i64, ptr %t2466
  %r2468 = call i64 @rt_peek(i64 %r2467)
  store i64 %r2468, ptr %t2469
  %r2470 = load i64, ptr %t2469
  %r2471 = load i64, ptr %t2412
  store i64 %r2471, ptr %t2472
  %r2473 = load i64, ptr %t2472
  %r2474 = load i64, ptr %t2455
  %r2475 = load i64, ptr %t2469
  %r2476 = load i64, ptr %t2472
  %r2477 = call i64 @memcpy(i64 %r2474, i64 %r2475, i64 %r2476)
  store i64 %r2477, ptr %t2478
  %r2479 = load i64, ptr %t2437
  store i64 %r2479, ptr %t2480
  %r2481 = load i64, ptr %t2480
  %r2482 = load i64, ptr %t2412
  store i64 %r2482, ptr %t2483
  %r2484 = load i64, ptr %t2483
  %r2485 = call i64 @rt_poke(i64 %r2481,i64 %r2484)
  store i64 %r2485, ptr %t2486
  store i64 0, ptr %t2427
  br label %L2430
L2430:
  %r2487 = load i64, ptr %t2416
  store i64 %r2487, ptr %t2488
  %r2489 = load i64, ptr %t2488
  ret i64 %r2489
}
define i64 @rt_str_push_byte(i64 %a66,i64 %a67) {
entry:
  %t2490 = alloca i64
  %t2491 = alloca i64
  %t2493 = alloca i64
  %t2496 = alloca i64
  %t2498 = alloca i64
  %t2500 = alloca i64
  %t2503 = alloca i64
  %t2505 = alloca i64
  %t2507 = alloca i64
  %t2510 = alloca i64
  %t2511 = alloca i64
  %t2515 = alloca i64
  %t2518 = alloca i64
  %t2520 = alloca i64
  %t2521 = alloca i64
  %t2525 = alloca i64
  %t2528 = alloca i64
  %t2530 = alloca i64
  %t2534 = alloca i64
  %t2537 = alloca i64
  %t2540 = alloca i64
  %t2542 = alloca i64
  %t2545 = alloca i64
  %t2546 = alloca i64
  %t2550 = alloca i64
  %t2553 = alloca i64
  %t2554 = alloca i64
  store i64 %a66, ptr %t2490
  store i64 %a67, ptr %t2491
  %r2492 = load i64, ptr %t2490
  store i64 %r2492, ptr %t2493
  %r2494 = load i64, ptr %t2493
  %r2495 = call i64 @rt_sv_obj(i64 %r2494)
  store i64 %r2495, ptr %t2496
  %r2497 = load i64, ptr %t2496
  store i64 %r2497, ptr %t2498
  %r2499 = load i64, ptr %t2498
  store i64 %r2499, ptr %t2500
  %r2501 = load i64, ptr %t2500
  %r2502 = call i64 @rt_peek(i64 %r2501)
  store i64 %r2502, ptr %t2503
  %r2504 = load i64, ptr %t2503
  store i64 %r2504, ptr %t2505
  %r2506 = load i64, ptr %t2498
  store i64 %r2506, ptr %t2507
  %r2508 = load i64, ptr %t2507
  %r2509 = load i64, ptr %t2505
  store i64 %r2509, ptr %t2510
  store i64 1, ptr %t2511
  %r2512 = load i64, ptr %t2510
  %r2513 = load i64, ptr %t2511
  %r2514 = call i64 @rt_wadd(i64 %r2512, i64 %r2513, i64 7)
  store i64 %r2514, ptr %t2515
  %r2516 = load i64, ptr %t2515
  %r2517 = call i64 @rt_s_reserve(i64 %r2508,i64 %r2516)
  store i64 %r2517, ptr %t2518
  %r2519 = load i64, ptr %t2498
  store i64 %r2519, ptr %t2520
  store i64 16, ptr %t2521
  %r2522 = load i64, ptr %t2520
  %r2523 = load i64, ptr %t2521
  %r2524 = call i64 @rt_wadd(i64 %r2522, i64 %r2523, i64 7)
  store i64 %r2524, ptr %t2525
  %r2526 = load i64, ptr %t2525
  %r2527 = call i64 @rt_peek(i64 %r2526)
  store i64 %r2527, ptr %t2528
  %r2529 = load i64, ptr %t2505
  store i64 %r2529, ptr %t2530
  %r2531 = load i64, ptr %t2528
  %r2532 = load i64, ptr %t2530
  %r2533 = call i64 @rt_wadd(i64 %r2531, i64 %r2532, i64 7)
  store i64 %r2533, ptr %t2534
  %r2535 = load i64, ptr %t2534
  %r2536 = load i64, ptr %t2491
  store i64 %r2536, ptr %t2537
  %r2538 = load i64, ptr %t2537
  %r2539 = call i64 @rt_poke8(i64 %r2535,i64 %r2538)
  store i64 %r2539, ptr %t2540
  %r2541 = load i64, ptr %t2498
  store i64 %r2541, ptr %t2542
  %r2543 = load i64, ptr %t2542
  %r2544 = load i64, ptr %t2505
  store i64 %r2544, ptr %t2545
  store i64 1, ptr %t2546
  %r2547 = load i64, ptr %t2545
  %r2548 = load i64, ptr %t2546
  %r2549 = call i64 @rt_wadd(i64 %r2547, i64 %r2548, i64 7)
  store i64 %r2549, ptr %t2550
  %r2551 = load i64, ptr %t2550
  %r2552 = call i64 @rt_poke(i64 %r2543,i64 %r2551)
  store i64 %r2552, ptr %t2553
  store i64 0, ptr %t2554
  %r2555 = load i64, ptr %t2554
  ret i64 %r2555
}
define i64 @rt_str_push_char(i64 %a68,i64 %a69) {
entry:
  %t2556 = alloca i64
  %t2557 = alloca i64
  %t2559 = alloca i64
  %t2560 = alloca i64
  %t2565 = alloca i64
  %t2573 = alloca i64
  %t2576 = alloca i64
  %t2579 = alloca i64
  %t2581 = alloca i64
  %t2582 = alloca i64
  %t2587 = alloca i64
  %t2595 = alloca i64
  %t2597 = alloca i64
  %t2599 = alloca i64
  %t2600 = alloca i64
  %t2604 = alloca i64
  %t2608 = alloca i64
  %t2611 = alloca i64
  %t2613 = alloca i64
  %t2615 = alloca i64
  %t2617 = alloca i64
  %t2618 = alloca i64
  %t2622 = alloca i64
  %t2626 = alloca i64
  %t2629 = alloca i64
  %t2631 = alloca i64
  %t2632 = alloca i64
  %t2637 = alloca i64
  %t2645 = alloca i64
  %t2647 = alloca i64
  %t2649 = alloca i64
  %t2650 = alloca i64
  %t2654 = alloca i64
  %t2658 = alloca i64
  %t2661 = alloca i64
  %t2663 = alloca i64
  %t2665 = alloca i64
  %t2667 = alloca i64
  %t2668 = alloca i64
  %t2672 = alloca i64
  %t2673 = alloca i64
  %t2677 = alloca i64
  %t2681 = alloca i64
  %t2684 = alloca i64
  %t2686 = alloca i64
  %t2688 = alloca i64
  %t2690 = alloca i64
  %t2691 = alloca i64
  %t2695 = alloca i64
  %t2699 = alloca i64
  %t2702 = alloca i64
  %t2704 = alloca i64
  %t2706 = alloca i64
  %t2708 = alloca i64
  %t2709 = alloca i64
  %t2713 = alloca i64
  %t2717 = alloca i64
  %t2720 = alloca i64
  %t2722 = alloca i64
  %t2724 = alloca i64
  %t2726 = alloca i64
  %t2727 = alloca i64
  %t2731 = alloca i64
  %t2732 = alloca i64
  %t2736 = alloca i64
  %t2740 = alloca i64
  %t2743 = alloca i64
  %t2745 = alloca i64
  %t2747 = alloca i64
  %t2749 = alloca i64
  %t2750 = alloca i64
  %t2754 = alloca i64
  %t2755 = alloca i64
  %t2759 = alloca i64
  %t2763 = alloca i64
  %t2766 = alloca i64
  %t2768 = alloca i64
  %t2770 = alloca i64
  %t2772 = alloca i64
  %t2773 = alloca i64
  %t2777 = alloca i64
  %t2781 = alloca i64
  %t2784 = alloca i64
  %t2640 = alloca i64
  %t2590 = alloca i64
  %t2568 = alloca i64
  %t2787 = alloca i64
  store i64 %a68, ptr %t2556
  store i64 %a69, ptr %t2557
  %r2558 = load i64, ptr %t2557
  store i64 %r2558, ptr %t2559
  store i64 128, ptr %t2560
  %r2561 = load i64, ptr %t2559
  %r2562 = load i64, ptr %t2560
  %r2563 = icmp slt i64 %r2561, %r2562
  %r2564 = zext i1 %r2563 to i64
  store i64 %r2564, ptr %t2565
  %r2566 = load i64, ptr %t2565
  %r2567 = icmp ne i64 %r2566, 0
  store i64 zeroinitializer, ptr %t2568
  br i1 %r2567, label %L2569, label %L2570
L2569:
  %r2572 = load i64, ptr %t2556
  store i64 %r2572, ptr %t2573
  %r2574 = load i64, ptr %t2573
  %r2575 = load i64, ptr %t2557
  store i64 %r2575, ptr %t2576
  %r2577 = load i64, ptr %t2576
  %r2578 = call i64 @rt_str_push_byte(i64 %r2574,i64 %r2577)
  store i64 %r2578, ptr %t2579
  store i64 0, ptr %t2568
  br label %L2571
L2570:
  %r2580 = load i64, ptr %t2557
  store i64 %r2580, ptr %t2581
  store i64 2048, ptr %t2582
  %r2583 = load i64, ptr %t2581
  %r2584 = load i64, ptr %t2582
  %r2585 = icmp slt i64 %r2583, %r2584
  %r2586 = zext i1 %r2585 to i64
  store i64 %r2586, ptr %t2587
  %r2588 = load i64, ptr %t2587
  %r2589 = icmp ne i64 %r2588, 0
  store i64 zeroinitializer, ptr %t2590
  br i1 %r2589, label %L2591, label %L2592
L2591:
  %r2594 = load i64, ptr %t2556
  store i64 %r2594, ptr %t2595
  %r2596 = load i64, ptr %t2595
  store i64 192, ptr %t2597
  %r2598 = load i64, ptr %t2557
  store i64 %r2598, ptr %t2599
  store i64 64, ptr %t2600
  %r2601 = load i64, ptr %t2599
  %r2602 = load i64, ptr %t2600
  %r2603 = call i64 @rt_wquotient(i64 %r2601, i64 %r2602, i64 7)
  store i64 %r2603, ptr %t2604
  %r2605 = load i64, ptr %t2597
  %r2606 = load i64, ptr %t2604
  %r2607 = call i64 @rt_wadd(i64 %r2605, i64 %r2606, i64 7)
  store i64 %r2607, ptr %t2608
  %r2609 = load i64, ptr %t2608
  %r2610 = call i64 @rt_str_push_byte(i64 %r2596,i64 %r2609)
  store i64 %r2610, ptr %t2611
  %r2612 = load i64, ptr %t2556
  store i64 %r2612, ptr %t2613
  %r2614 = load i64, ptr %t2613
  store i64 128, ptr %t2615
  %r2616 = load i64, ptr %t2557
  store i64 %r2616, ptr %t2617
  store i64 64, ptr %t2618
  %r2619 = load i64, ptr %t2617
  %r2620 = load i64, ptr %t2618
  %r2621 = call i64 @rt_wremainder(i64 %r2619, i64 %r2620, i64 7)
  store i64 %r2621, ptr %t2622
  %r2623 = load i64, ptr %t2615
  %r2624 = load i64, ptr %t2622
  %r2625 = call i64 @rt_wadd(i64 %r2623, i64 %r2624, i64 7)
  store i64 %r2625, ptr %t2626
  %r2627 = load i64, ptr %t2626
  %r2628 = call i64 @rt_str_push_byte(i64 %r2614,i64 %r2627)
  store i64 %r2628, ptr %t2629
  store i64 0, ptr %t2590
  br label %L2593
L2592:
  %r2630 = load i64, ptr %t2557
  store i64 %r2630, ptr %t2631
  store i64 65536, ptr %t2632
  %r2633 = load i64, ptr %t2631
  %r2634 = load i64, ptr %t2632
  %r2635 = icmp slt i64 %r2633, %r2634
  %r2636 = zext i1 %r2635 to i64
  store i64 %r2636, ptr %t2637
  %r2638 = load i64, ptr %t2637
  %r2639 = icmp ne i64 %r2638, 0
  store i64 zeroinitializer, ptr %t2640
  br i1 %r2639, label %L2641, label %L2642
L2641:
  %r2644 = load i64, ptr %t2556
  store i64 %r2644, ptr %t2645
  %r2646 = load i64, ptr %t2645
  store i64 224, ptr %t2647
  %r2648 = load i64, ptr %t2557
  store i64 %r2648, ptr %t2649
  store i64 4096, ptr %t2650
  %r2651 = load i64, ptr %t2649
  %r2652 = load i64, ptr %t2650
  %r2653 = call i64 @rt_wquotient(i64 %r2651, i64 %r2652, i64 7)
  store i64 %r2653, ptr %t2654
  %r2655 = load i64, ptr %t2647
  %r2656 = load i64, ptr %t2654
  %r2657 = call i64 @rt_wadd(i64 %r2655, i64 %r2656, i64 7)
  store i64 %r2657, ptr %t2658
  %r2659 = load i64, ptr %t2658
  %r2660 = call i64 @rt_str_push_byte(i64 %r2646,i64 %r2659)
  store i64 %r2660, ptr %t2661
  %r2662 = load i64, ptr %t2556
  store i64 %r2662, ptr %t2663
  %r2664 = load i64, ptr %t2663
  store i64 128, ptr %t2665
  %r2666 = load i64, ptr %t2557
  store i64 %r2666, ptr %t2667
  store i64 64, ptr %t2668
  %r2669 = load i64, ptr %t2667
  %r2670 = load i64, ptr %t2668
  %r2671 = call i64 @rt_wquotient(i64 %r2669, i64 %r2670, i64 7)
  store i64 %r2671, ptr %t2672
  store i64 64, ptr %t2673
  %r2674 = load i64, ptr %t2672
  %r2675 = load i64, ptr %t2673
  %r2676 = call i64 @rt_wremainder(i64 %r2674, i64 %r2675, i64 7)
  store i64 %r2676, ptr %t2677
  %r2678 = load i64, ptr %t2665
  %r2679 = load i64, ptr %t2677
  %r2680 = call i64 @rt_wadd(i64 %r2678, i64 %r2679, i64 7)
  store i64 %r2680, ptr %t2681
  %r2682 = load i64, ptr %t2681
  %r2683 = call i64 @rt_str_push_byte(i64 %r2664,i64 %r2682)
  store i64 %r2683, ptr %t2684
  %r2685 = load i64, ptr %t2556
  store i64 %r2685, ptr %t2686
  %r2687 = load i64, ptr %t2686
  store i64 128, ptr %t2688
  %r2689 = load i64, ptr %t2557
  store i64 %r2689, ptr %t2690
  store i64 64, ptr %t2691
  %r2692 = load i64, ptr %t2690
  %r2693 = load i64, ptr %t2691
  %r2694 = call i64 @rt_wremainder(i64 %r2692, i64 %r2693, i64 7)
  store i64 %r2694, ptr %t2695
  %r2696 = load i64, ptr %t2688
  %r2697 = load i64, ptr %t2695
  %r2698 = call i64 @rt_wadd(i64 %r2696, i64 %r2697, i64 7)
  store i64 %r2698, ptr %t2699
  %r2700 = load i64, ptr %t2699
  %r2701 = call i64 @rt_str_push_byte(i64 %r2687,i64 %r2700)
  store i64 %r2701, ptr %t2702
  store i64 0, ptr %t2640
  br label %L2643
L2642:
  %r2703 = load i64, ptr %t2556
  store i64 %r2703, ptr %t2704
  %r2705 = load i64, ptr %t2704
  store i64 240, ptr %t2706
  %r2707 = load i64, ptr %t2557
  store i64 %r2707, ptr %t2708
  store i64 262144, ptr %t2709
  %r2710 = load i64, ptr %t2708
  %r2711 = load i64, ptr %t2709
  %r2712 = call i64 @rt_wquotient(i64 %r2710, i64 %r2711, i64 7)
  store i64 %r2712, ptr %t2713
  %r2714 = load i64, ptr %t2706
  %r2715 = load i64, ptr %t2713
  %r2716 = call i64 @rt_wadd(i64 %r2714, i64 %r2715, i64 7)
  store i64 %r2716, ptr %t2717
  %r2718 = load i64, ptr %t2717
  %r2719 = call i64 @rt_str_push_byte(i64 %r2705,i64 %r2718)
  store i64 %r2719, ptr %t2720
  %r2721 = load i64, ptr %t2556
  store i64 %r2721, ptr %t2722
  %r2723 = load i64, ptr %t2722
  store i64 128, ptr %t2724
  %r2725 = load i64, ptr %t2557
  store i64 %r2725, ptr %t2726
  store i64 4096, ptr %t2727
  %r2728 = load i64, ptr %t2726
  %r2729 = load i64, ptr %t2727
  %r2730 = call i64 @rt_wquotient(i64 %r2728, i64 %r2729, i64 7)
  store i64 %r2730, ptr %t2731
  store i64 64, ptr %t2732
  %r2733 = load i64, ptr %t2731
  %r2734 = load i64, ptr %t2732
  %r2735 = call i64 @rt_wremainder(i64 %r2733, i64 %r2734, i64 7)
  store i64 %r2735, ptr %t2736
  %r2737 = load i64, ptr %t2724
  %r2738 = load i64, ptr %t2736
  %r2739 = call i64 @rt_wadd(i64 %r2737, i64 %r2738, i64 7)
  store i64 %r2739, ptr %t2740
  %r2741 = load i64, ptr %t2740
  %r2742 = call i64 @rt_str_push_byte(i64 %r2723,i64 %r2741)
  store i64 %r2742, ptr %t2743
  %r2744 = load i64, ptr %t2556
  store i64 %r2744, ptr %t2745
  %r2746 = load i64, ptr %t2745
  store i64 128, ptr %t2747
  %r2748 = load i64, ptr %t2557
  store i64 %r2748, ptr %t2749
  store i64 64, ptr %t2750
  %r2751 = load i64, ptr %t2749
  %r2752 = load i64, ptr %t2750
  %r2753 = call i64 @rt_wquotient(i64 %r2751, i64 %r2752, i64 7)
  store i64 %r2753, ptr %t2754
  store i64 64, ptr %t2755
  %r2756 = load i64, ptr %t2754
  %r2757 = load i64, ptr %t2755
  %r2758 = call i64 @rt_wremainder(i64 %r2756, i64 %r2757, i64 7)
  store i64 %r2758, ptr %t2759
  %r2760 = load i64, ptr %t2747
  %r2761 = load i64, ptr %t2759
  %r2762 = call i64 @rt_wadd(i64 %r2760, i64 %r2761, i64 7)
  store i64 %r2762, ptr %t2763
  %r2764 = load i64, ptr %t2763
  %r2765 = call i64 @rt_str_push_byte(i64 %r2746,i64 %r2764)
  store i64 %r2765, ptr %t2766
  %r2767 = load i64, ptr %t2556
  store i64 %r2767, ptr %t2768
  %r2769 = load i64, ptr %t2768
  store i64 128, ptr %t2770
  %r2771 = load i64, ptr %t2557
  store i64 %r2771, ptr %t2772
  store i64 64, ptr %t2773
  %r2774 = load i64, ptr %t2772
  %r2775 = load i64, ptr %t2773
  %r2776 = call i64 @rt_wremainder(i64 %r2774, i64 %r2775, i64 7)
  store i64 %r2776, ptr %t2777
  %r2778 = load i64, ptr %t2770
  %r2779 = load i64, ptr %t2777
  %r2780 = call i64 @rt_wadd(i64 %r2778, i64 %r2779, i64 7)
  store i64 %r2780, ptr %t2781
  %r2782 = load i64, ptr %t2781
  %r2783 = call i64 @rt_str_push_byte(i64 %r2769,i64 %r2782)
  store i64 %r2783, ptr %t2784
  store i64 0, ptr %t2640
  br label %L2643
L2643:
  %r2785 = load i64, ptr %t2640
  store i64 %r2785, ptr %t2590
  br label %L2593
L2593:
  %r2786 = load i64, ptr %t2590
  store i64 %r2786, ptr %t2568
  br label %L2571
L2571:
  store i64 0, ptr %t2787
  %r2788 = load i64, ptr %t2787
  ret i64 %r2788
}
define i64 @rt_str_len(i64 %a70) {
entry:
  %t2789 = alloca i64
  %t2791 = alloca i64
  %t2794 = alloca i64
  %t2797 = alloca i64
  store i64 %a70, ptr %t2789
  %r2790 = load i64, ptr %t2789
  store i64 %r2790, ptr %t2791
  %r2792 = load i64, ptr %t2791
  %r2793 = call i64 @rt_sv_obj(i64 %r2792)
  store i64 %r2793, ptr %t2794
  %r2795 = load i64, ptr %t2794
  %r2796 = call i64 @rt_peek(i64 %r2795)
  store i64 %r2796, ptr %t2797
  %r2798 = load i64, ptr %t2797
  ret i64 %r2798
}
define i64 @rt_str_cstr(i64 %a71) {
entry:
  %t2799 = alloca i64
  %t2801 = alloca i64
  %t2804 = alloca i64
  %t2806 = alloca i64
  %t2808 = alloca i64
  %t2811 = alloca i64
  %t2814 = alloca i64
  %t2815 = alloca i64
  %t2819 = alloca i64
  %t2822 = alloca i64
  %t2824 = alloca i64
  %t2825 = alloca i64
  %t2829 = alloca i64
  %t2832 = alloca i64
  %t2834 = alloca i64
  %t2837 = alloca i64
  %t2841 = alloca i64
  %t2843 = alloca i64
  %t2846 = alloca i64
  %t2848 = alloca i64
  %t2849 = alloca i64
  %t2853 = alloca i64
  %t2856 = alloca i64
  store i64 %a71, ptr %t2799
  %r2800 = load i64, ptr %t2799
  store i64 %r2800, ptr %t2801
  %r2802 = load i64, ptr %t2801
  %r2803 = call i64 @rt_sv_obj(i64 %r2802)
  store i64 %r2803, ptr %t2804
  %r2805 = load i64, ptr %t2804
  store i64 %r2805, ptr %t2806
  %r2807 = load i64, ptr %t2806
  store i64 %r2807, ptr %t2808
  %r2809 = load i64, ptr %t2808
  %r2810 = load i64, ptr %t2806
  store i64 %r2810, ptr %t2811
  %r2812 = load i64, ptr %t2811
  %r2813 = call i64 @rt_peek(i64 %r2812)
  store i64 %r2813, ptr %t2814
  store i64 1, ptr %t2815
  %r2816 = load i64, ptr %t2814
  %r2817 = load i64, ptr %t2815
  %r2818 = call i64 @rt_wadd(i64 %r2816, i64 %r2817, i64 7)
  store i64 %r2818, ptr %t2819
  %r2820 = load i64, ptr %t2819
  %r2821 = call i64 @rt_s_reserve(i64 %r2809,i64 %r2820)
  store i64 %r2821, ptr %t2822
  %r2823 = load i64, ptr %t2806
  store i64 %r2823, ptr %t2824
  store i64 16, ptr %t2825
  %r2826 = load i64, ptr %t2824
  %r2827 = load i64, ptr %t2825
  %r2828 = call i64 @rt_wadd(i64 %r2826, i64 %r2827, i64 7)
  store i64 %r2828, ptr %t2829
  %r2830 = load i64, ptr %t2829
  %r2831 = call i64 @rt_peek(i64 %r2830)
  store i64 %r2831, ptr %t2832
  %r2833 = load i64, ptr %t2806
  store i64 %r2833, ptr %t2834
  %r2835 = load i64, ptr %t2834
  %r2836 = call i64 @rt_peek(i64 %r2835)
  store i64 %r2836, ptr %t2837
  %r2838 = load i64, ptr %t2832
  %r2839 = load i64, ptr %t2837
  %r2840 = call i64 @rt_wadd(i64 %r2838, i64 %r2839, i64 7)
  store i64 %r2840, ptr %t2841
  %r2842 = load i64, ptr %t2841
  store i64 0, ptr %t2843
  %r2844 = load i64, ptr %t2843
  %r2845 = call i64 @rt_poke8(i64 %r2842,i64 %r2844)
  store i64 %r2845, ptr %t2846
  %r2847 = load i64, ptr %t2806
  store i64 %r2847, ptr %t2848
  store i64 16, ptr %t2849
  %r2850 = load i64, ptr %t2848
  %r2851 = load i64, ptr %t2849
  %r2852 = call i64 @rt_wadd(i64 %r2850, i64 %r2851, i64 7)
  store i64 %r2852, ptr %t2853
  %r2854 = load i64, ptr %t2853
  %r2855 = call i64 @rt_peek(i64 %r2854)
  store i64 %r2855, ptr %t2856
  %r2857 = load i64, ptr %t2856
  ret i64 %r2857
}
define i64 @rt_s_append(i64 %a72,i64 %a73,i64 %a74) {
entry:
  %t2858 = alloca i64
  %t2859 = alloca i64
  %t2860 = alloca i64
  %t2862 = alloca i64
  %t2865 = alloca i64
  %t2867 = alloca i64
  %t2869 = alloca i64
  %t2872 = alloca i64
  %t2874 = alloca i64
  %t2876 = alloca i64
  %t2877 = alloca i64
  %t2882 = alloca i64
  %t2890 = alloca i64
  %t2893 = alloca i64
  %t2895 = alloca i64
  %t2899 = alloca i64
  %t2902 = alloca i64
  %t2904 = alloca i64
  %t2905 = alloca i64
  %t2909 = alloca i64
  %t2912 = alloca i64
  %t2914 = alloca i64
  %t2918 = alloca i64
  %t2921 = alloca i64
  %t2924 = alloca i64
  %t2930 = alloca i64
  %t2885 = alloca i64
  %t2932 = alloca i64
  %t2935 = alloca i64
  %t2937 = alloca i64
  %t2941 = alloca i64
  %t2944 = alloca i64
  store i64 %a72, ptr %t2858
  store i64 %a73, ptr %t2859
  store i64 %a74, ptr %t2860
  %r2861 = load i64, ptr %t2858
  store i64 %r2861, ptr %t2862
  %r2863 = load i64, ptr %t2862
  %r2864 = call i64 @rt_sv_obj(i64 %r2863)
  store i64 %r2864, ptr %t2865
  %r2866 = load i64, ptr %t2865
  store i64 %r2866, ptr %t2867
  %r2868 = load i64, ptr %t2867
  store i64 %r2868, ptr %t2869
  %r2870 = load i64, ptr %t2869
  %r2871 = call i64 @rt_peek(i64 %r2870)
  store i64 %r2871, ptr %t2872
  %r2873 = load i64, ptr %t2872
  store i64 %r2873, ptr %t2874
  %r2875 = load i64, ptr %t2860
  store i64 %r2875, ptr %t2876
  store i64 0, ptr %t2877
  %r2878 = load i64, ptr %t2876
  %r2879 = load i64, ptr %t2877
  %r2880 = icmp sgt i64 %r2878, %r2879
  %r2881 = zext i1 %r2880 to i64
  store i64 %r2881, ptr %t2882
  %r2883 = load i64, ptr %t2882
  %r2884 = icmp ne i64 %r2883, 0
  store i64 zeroinitializer, ptr %t2885
  br i1 %r2884, label %L2886, label %L2888
L2886:
  %r2889 = load i64, ptr %t2867
  store i64 %r2889, ptr %t2890
  %r2891 = load i64, ptr %t2890
  %r2892 = load i64, ptr %t2874
  store i64 %r2892, ptr %t2893
  %r2894 = load i64, ptr %t2860
  store i64 %r2894, ptr %t2895
  %r2896 = load i64, ptr %t2893
  %r2897 = load i64, ptr %t2895
  %r2898 = call i64 @rt_wadd(i64 %r2896, i64 %r2897, i64 7)
  store i64 %r2898, ptr %t2899
  %r2900 = load i64, ptr %t2899
  %r2901 = call i64 @rt_s_reserve(i64 %r2891,i64 %r2900)
  store i64 %r2901, ptr %t2902
  %r2903 = load i64, ptr %t2867
  store i64 %r2903, ptr %t2904
  store i64 16, ptr %t2905
  %r2906 = load i64, ptr %t2904
  %r2907 = load i64, ptr %t2905
  %r2908 = call i64 @rt_wadd(i64 %r2906, i64 %r2907, i64 7)
  store i64 %r2908, ptr %t2909
  %r2910 = load i64, ptr %t2909
  %r2911 = call i64 @rt_peek(i64 %r2910)
  store i64 %r2911, ptr %t2912
  %r2913 = load i64, ptr %t2874
  store i64 %r2913, ptr %t2914
  %r2915 = load i64, ptr %t2912
  %r2916 = load i64, ptr %t2914
  %r2917 = call i64 @rt_wadd(i64 %r2915, i64 %r2916, i64 7)
  store i64 %r2917, ptr %t2918
  %r2919 = load i64, ptr %t2918
  %r2920 = load i64, ptr %t2859
  store i64 %r2920, ptr %t2921
  %r2922 = load i64, ptr %t2921
  %r2923 = load i64, ptr %t2860
  store i64 %r2923, ptr %t2924
  %r2925 = load i64, ptr %t2924
  %r2926 = load i64, ptr %t2918
  %r2927 = load i64, ptr %t2921
  %r2928 = load i64, ptr %t2924
  %r2929 = call i64 @memcpy(i64 %r2926, i64 %r2927, i64 %r2928)
  store i64 %r2929, ptr %t2930
  store i64 0, ptr %t2885
  br label %L2888
L2888:
  %r2931 = load i64, ptr %t2867
  store i64 %r2931, ptr %t2932
  %r2933 = load i64, ptr %t2932
  %r2934 = load i64, ptr %t2874
  store i64 %r2934, ptr %t2935
  %r2936 = load i64, ptr %t2860
  store i64 %r2936, ptr %t2937
  %r2938 = load i64, ptr %t2935
  %r2939 = load i64, ptr %t2937
  %r2940 = call i64 @rt_wadd(i64 %r2938, i64 %r2939, i64 7)
  store i64 %r2940, ptr %t2941
  %r2942 = load i64, ptr %t2941
  %r2943 = call i64 @rt_poke(i64 %r2933,i64 %r2942)
  store i64 %r2943, ptr %t2944
  ret i64 0
}
define i64 @rt_str_push_handle(i64 %a75,i64 %a76) {
entry:
  %t2945 = alloca i64
  %t2946 = alloca i64
  %t2948 = alloca i64
  %t2951 = alloca i64
  %t2954 = alloca i64
  %t2956 = alloca i64
  %t2958 = alloca i64
  %t2961 = alloca i64
  %t2963 = alloca i64
  %t2965 = alloca i64
  %t2968 = alloca i64
  %t2970 = alloca i64
  %t2972 = alloca i64
  %t2973 = alloca i64
  %t2978 = alloca i64
  %t2986 = alloca i64
  %t2989 = alloca i64
  %t2991 = alloca i64
  %t2995 = alloca i64
  %t2998 = alloca i64
  %t3000 = alloca i64
  %t3001 = alloca i64
  %t3005 = alloca i64
  %t3008 = alloca i64
  %t3010 = alloca i64
  %t3014 = alloca i64
  %t3017 = alloca i64
  %t3020 = alloca i64
  %t3021 = alloca i64
  %t3025 = alloca i64
  %t3028 = alloca i64
  %t3031 = alloca i64
  %t3037 = alloca i64
  %t2981 = alloca i64
  %t3039 = alloca i64
  %t3042 = alloca i64
  %t3044 = alloca i64
  %t3048 = alloca i64
  %t3051 = alloca i64
  %t3052 = alloca i64
  store i64 %a75, ptr %t2945
  store i64 %a76, ptr %t2946
  %r2947 = load i64, ptr %t2946
  store i64 %r2947, ptr %t2948
  %r2949 = load i64, ptr %t2948
  %r2950 = call i64 @rt_sv_obj(i64 %r2949)
  store i64 %r2950, ptr %t2951
  %r2952 = load i64, ptr %t2951
  %r2953 = call i64 @rt_peek(i64 %r2952)
  store i64 %r2953, ptr %t2954
  %r2955 = load i64, ptr %t2954
  store i64 %r2955, ptr %t2956
  %r2957 = load i64, ptr %t2945
  store i64 %r2957, ptr %t2958
  %r2959 = load i64, ptr %t2958
  %r2960 = call i64 @rt_sv_obj(i64 %r2959)
  store i64 %r2960, ptr %t2961
  %r2962 = load i64, ptr %t2961
  store i64 %r2962, ptr %t2963
  %r2964 = load i64, ptr %t2963
  store i64 %r2964, ptr %t2965
  %r2966 = load i64, ptr %t2965
  %r2967 = call i64 @rt_peek(i64 %r2966)
  store i64 %r2967, ptr %t2968
  %r2969 = load i64, ptr %t2968
  store i64 %r2969, ptr %t2970
  %r2971 = load i64, ptr %t2956
  store i64 %r2971, ptr %t2972
  store i64 0, ptr %t2973
  %r2974 = load i64, ptr %t2972
  %r2975 = load i64, ptr %t2973
  %r2976 = icmp sgt i64 %r2974, %r2975
  %r2977 = zext i1 %r2976 to i64
  store i64 %r2977, ptr %t2978
  %r2979 = load i64, ptr %t2978
  %r2980 = icmp ne i64 %r2979, 0
  store i64 zeroinitializer, ptr %t2981
  br i1 %r2980, label %L2982, label %L2984
L2982:
  %r2985 = load i64, ptr %t2963
  store i64 %r2985, ptr %t2986
  %r2987 = load i64, ptr %t2986
  %r2988 = load i64, ptr %t2970
  store i64 %r2988, ptr %t2989
  %r2990 = load i64, ptr %t2956
  store i64 %r2990, ptr %t2991
  %r2992 = load i64, ptr %t2989
  %r2993 = load i64, ptr %t2991
  %r2994 = call i64 @rt_wadd(i64 %r2992, i64 %r2993, i64 7)
  store i64 %r2994, ptr %t2995
  %r2996 = load i64, ptr %t2995
  %r2997 = call i64 @rt_s_reserve(i64 %r2987,i64 %r2996)
  store i64 %r2997, ptr %t2998
  %r2999 = load i64, ptr %t2963
  store i64 %r2999, ptr %t3000
  store i64 16, ptr %t3001
  %r3002 = load i64, ptr %t3000
  %r3003 = load i64, ptr %t3001
  %r3004 = call i64 @rt_wadd(i64 %r3002, i64 %r3003, i64 7)
  store i64 %r3004, ptr %t3005
  %r3006 = load i64, ptr %t3005
  %r3007 = call i64 @rt_peek(i64 %r3006)
  store i64 %r3007, ptr %t3008
  %r3009 = load i64, ptr %t2970
  store i64 %r3009, ptr %t3010
  %r3011 = load i64, ptr %t3008
  %r3012 = load i64, ptr %t3010
  %r3013 = call i64 @rt_wadd(i64 %r3011, i64 %r3012, i64 7)
  store i64 %r3013, ptr %t3014
  %r3015 = load i64, ptr %t3014
  %r3016 = load i64, ptr %t2946
  store i64 %r3016, ptr %t3017
  %r3018 = load i64, ptr %t3017
  %r3019 = call i64 @rt_sv_obj(i64 %r3018)
  store i64 %r3019, ptr %t3020
  store i64 16, ptr %t3021
  %r3022 = load i64, ptr %t3020
  %r3023 = load i64, ptr %t3021
  %r3024 = call i64 @rt_wadd(i64 %r3022, i64 %r3023, i64 7)
  store i64 %r3024, ptr %t3025
  %r3026 = load i64, ptr %t3025
  %r3027 = call i64 @rt_peek(i64 %r3026)
  store i64 %r3027, ptr %t3028
  %r3029 = load i64, ptr %t3028
  %r3030 = load i64, ptr %t2956
  store i64 %r3030, ptr %t3031
  %r3032 = load i64, ptr %t3031
  %r3033 = load i64, ptr %t3014
  %r3034 = load i64, ptr %t3028
  %r3035 = load i64, ptr %t3031
  %r3036 = call i64 @memcpy(i64 %r3033, i64 %r3034, i64 %r3035)
  store i64 %r3036, ptr %t3037
  store i64 0, ptr %t2981
  br label %L2984
L2984:
  %r3038 = load i64, ptr %t2963
  store i64 %r3038, ptr %t3039
  %r3040 = load i64, ptr %t3039
  %r3041 = load i64, ptr %t2970
  store i64 %r3041, ptr %t3042
  %r3043 = load i64, ptr %t2956
  store i64 %r3043, ptr %t3044
  %r3045 = load i64, ptr %t3042
  %r3046 = load i64, ptr %t3044
  %r3047 = call i64 @rt_wadd(i64 %r3045, i64 %r3046, i64 7)
  store i64 %r3047, ptr %t3048
  %r3049 = load i64, ptr %t3048
  %r3050 = call i64 @rt_poke(i64 %r3040,i64 %r3049)
  store i64 %r3050, ptr %t3051
  store i64 0, ptr %t3052
  %r3053 = load i64, ptr %t3052
  ret i64 %r3053
}
define i64 @rt_str_push_cstr(i64 %a77,i64 %a78) {
entry:
  %t3054 = alloca i64
  %t3055 = alloca i64
  %t3056 = alloca i64
  %t3058 = alloca i64
  %t3063 = alloca i64
  %t3065 = alloca i64
  %t3069 = alloca i64
  %t3072 = alloca i64
  %t3073 = alloca i64
  %t3078 = alloca i64
  %t3081 = alloca i64
  %t3085 = alloca i64
  %t3088 = alloca i64
  %t3091 = alloca i64
  %t3094 = alloca i64
  %t3097 = alloca i64
  %t3098 = alloca i64
  store i64 %a77, ptr %t3054
  store i64 %a78, ptr %t3055
  store i64 0, ptr %t3056
  %r3057 = load i64, ptr %t3056
  store i64 %r3057, ptr %t3058
  br label %L3059
L3059:
  %r3062 = load i64, ptr %t3055
  store i64 %r3062, ptr %t3063
  %r3064 = load i64, ptr %t3058
  store i64 %r3064, ptr %t3065
  %r3066 = load i64, ptr %t3063
  %r3067 = load i64, ptr %t3065
  %r3068 = call i64 @rt_wadd(i64 %r3066, i64 %r3067, i64 7)
  store i64 %r3068, ptr %t3069
  %r3070 = load i64, ptr %t3069
  %r3071 = call i64 @rt_peek8(i64 %r3070)
  store i64 %r3071, ptr %t3072
  store i64 0, ptr %t3073
  %r3074 = load i64, ptr %t3072
  %r3075 = load i64, ptr %t3073
  %r3076 = icmp ne i64 %r3074, %r3075
  %r3077 = zext i1 %r3076 to i64
  store i64 %r3077, ptr %t3078
  %r3079 = load i64, ptr %t3078
  %r3080 = icmp ne i64 %r3079, 0
  br i1 %r3080, label %L3060, label %L3061
L3060:
  store i64 1, ptr %t3081
  %r3082 = load i64, ptr %t3058
  %r3083 = load i64, ptr %t3081
  %r3084 = call i64 @rt_wadd(i64 %r3082, i64 %r3083, i64 7)
  store i64 %r3084, ptr %t3085
  %r3086 = load i64, ptr %t3085
  store i64 %r3086, ptr %t3058
  br label %L3059
L3061:
  %r3087 = load i64, ptr %t3054
  store i64 %r3087, ptr %t3088
  %r3089 = load i64, ptr %t3088
  %r3090 = load i64, ptr %t3055
  store i64 %r3090, ptr %t3091
  %r3092 = load i64, ptr %t3091
  %r3093 = load i64, ptr %t3058
  store i64 %r3093, ptr %t3094
  %r3095 = load i64, ptr %t3094
  %r3096 = call i64 @rt_s_append(i64 %r3089,i64 %r3092,i64 %r3095)
  store i64 %r3096, ptr %t3097
  store i64 0, ptr %t3098
  %r3099 = load i64, ptr %t3098
  ret i64 %r3099
}
define i64 @rt_push_digits(i64 %a79,i64 %a80) {
entry:
  %t3100 = alloca i64
  %t3101 = alloca i64
  %t3103 = alloca i64
  %t3104 = alloca i64
  %t3109 = alloca i64
  %t3117 = alloca i64
  %t3120 = alloca i64
  %t3121 = alloca i64
  %t3125 = alloca i64
  %t3128 = alloca i64
  %t3112 = alloca i64
  %t3130 = alloca i64
  %t3132 = alloca i64
  %t3134 = alloca i64
  %t3135 = alloca i64
  %t3139 = alloca i64
  %t3143 = alloca i64
  %t3146 = alloca i64
  store i64 %a79, ptr %t3100
  store i64 %a80, ptr %t3101
  %r3102 = load i64, ptr %t3101
  store i64 %r3102, ptr %t3103
  store i64 10, ptr %t3104
  %r3105 = load i64, ptr %t3103
  %r3106 = load i64, ptr %t3104
  %r3107 = icmp sge i64 %r3105, %r3106
  %r3108 = zext i1 %r3107 to i64
  store i64 %r3108, ptr %t3109
  %r3110 = load i64, ptr %t3109
  %r3111 = icmp ne i64 %r3110, 0
  store i64 zeroinitializer, ptr %t3112
  br i1 %r3111, label %L3113, label %L3115
L3113:
  %r3116 = load i64, ptr %t3100
  store i64 %r3116, ptr %t3117
  %r3118 = load i64, ptr %t3117
  %r3119 = load i64, ptr %t3101
  store i64 %r3119, ptr %t3120
  store i64 10, ptr %t3121
  %r3122 = load i64, ptr %t3120
  %r3123 = load i64, ptr %t3121
  %r3124 = call i64 @rt_wquotient(i64 %r3122, i64 %r3123, i64 7)
  store i64 %r3124, ptr %t3125
  %r3126 = load i64, ptr %t3125
  %r3127 = call i64 @rt_push_digits(i64 %r3118,i64 %r3126)
  store i64 %r3127, ptr %t3128
  store i64 0, ptr %t3112
  br label %L3115
L3115:
  %r3129 = load i64, ptr %t3100
  store i64 %r3129, ptr %t3130
  %r3131 = load i64, ptr %t3130
  store i64 48, ptr %t3132
  %r3133 = load i64, ptr %t3101
  store i64 %r3133, ptr %t3134
  store i64 10, ptr %t3135
  %r3136 = load i64, ptr %t3134
  %r3137 = load i64, ptr %t3135
  %r3138 = call i64 @rt_wremainder(i64 %r3136, i64 %r3137, i64 7)
  store i64 %r3138, ptr %t3139
  %r3140 = load i64, ptr %t3132
  %r3141 = load i64, ptr %t3139
  %r3142 = call i64 @rt_wadd(i64 %r3140, i64 %r3141, i64 7)
  store i64 %r3142, ptr %t3143
  %r3144 = load i64, ptr %t3143
  %r3145 = call i64 @rt_str_push_byte(i64 %r3131,i64 %r3144)
  store i64 %r3145, ptr %t3146
  ret i64 0
}
define i64 @rt_push_digits_neg(i64 %a81,i64 %a82) {
entry:
  %t3147 = alloca i64
  %t3148 = alloca i64
  %t3150 = alloca i64
  %t3151 = alloca i64
  %t3156 = alloca i64
  %t3164 = alloca i64
  %t3167 = alloca i64
  %t3168 = alloca i64
  %t3172 = alloca i64
  %t3175 = alloca i64
  %t3159 = alloca i64
  %t3177 = alloca i64
  %t3179 = alloca i64
  %t3181 = alloca i64
  %t3182 = alloca i64
  %t3186 = alloca i64
  %t3190 = alloca i64
  %t3193 = alloca i64
  store i64 %a81, ptr %t3147
  store i64 %a82, ptr %t3148
  %r3149 = load i64, ptr %t3148
  store i64 %r3149, ptr %t3150
  store i64 -10, ptr %t3151
  %r3152 = load i64, ptr %t3150
  %r3153 = load i64, ptr %t3151
  %r3154 = icmp sle i64 %r3152, %r3153
  %r3155 = zext i1 %r3154 to i64
  store i64 %r3155, ptr %t3156
  %r3157 = load i64, ptr %t3156
  %r3158 = icmp ne i64 %r3157, 0
  store i64 zeroinitializer, ptr %t3159
  br i1 %r3158, label %L3160, label %L3162
L3160:
  %r3163 = load i64, ptr %t3147
  store i64 %r3163, ptr %t3164
  %r3165 = load i64, ptr %t3164
  %r3166 = load i64, ptr %t3148
  store i64 %r3166, ptr %t3167
  store i64 10, ptr %t3168
  %r3169 = load i64, ptr %t3167
  %r3170 = load i64, ptr %t3168
  %r3171 = call i64 @rt_wquotient(i64 %r3169, i64 %r3170, i64 7)
  store i64 %r3171, ptr %t3172
  %r3173 = load i64, ptr %t3172
  %r3174 = call i64 @rt_push_digits_neg(i64 %r3165,i64 %r3173)
  store i64 %r3174, ptr %t3175
  store i64 0, ptr %t3159
  br label %L3162
L3162:
  %r3176 = load i64, ptr %t3147
  store i64 %r3176, ptr %t3177
  %r3178 = load i64, ptr %t3177
  store i64 48, ptr %t3179
  %r3180 = load i64, ptr %t3148
  store i64 %r3180, ptr %t3181
  store i64 10, ptr %t3182
  %r3183 = load i64, ptr %t3181
  %r3184 = load i64, ptr %t3182
  %r3185 = call i64 @rt_wremainder(i64 %r3183, i64 %r3184, i64 7)
  store i64 %r3185, ptr %t3186
  %r3187 = load i64, ptr %t3179
  %r3188 = load i64, ptr %t3186
  %r3189 = call i64 @rt_wsub(i64 %r3187, i64 %r3188, i64 7)
  store i64 %r3189, ptr %t3190
  %r3191 = load i64, ptr %t3190
  %r3192 = call i64 @rt_str_push_byte(i64 %r3178,i64 %r3191)
  store i64 %r3192, ptr %t3193
  ret i64 0
}
define i64 @rt_push_digits_unsigned(i64 %a83,i64 %a84) {
entry:
  %t3194 = alloca i64
  %t3195 = alloca i64
  %t3197 = alloca i64
  %t3198 = alloca i64
  %t3203 = alloca i64
  %t3211 = alloca i64
  %t3214 = alloca i64
  %t3217 = alloca i64
  %t3206 = alloca i64
  %t3220 = alloca i64
  %t3224 = alloca i64
  %t3226 = alloca i64
  %t3228 = alloca i64
  %t3232 = alloca i64
  %t3234 = alloca i64
  %t3236 = alloca i64
  %t3239 = alloca i64
  %t3242 = alloca i64
  %t3244 = alloca i64
  %t3246 = alloca i64
  %t3248 = alloca i64
  %t3252 = alloca i64
  %t3255 = alloca i64
  store i64 %a83, ptr %t3194
  store i64 %a84, ptr %t3195
  %r3196 = load i64, ptr %t3195
  store i64 %r3196, ptr %t3197
  store i64 0, ptr %t3198
  %r3199 = load i64, ptr %t3197
  %r3200 = load i64, ptr %t3198
  %r3201 = icmp sge i64 %r3199, %r3200
  %r3202 = zext i1 %r3201 to i64
  store i64 %r3202, ptr %t3203
  %r3204 = load i64, ptr %t3203
  %r3205 = icmp ne i64 %r3204, 0
  store i64 zeroinitializer, ptr %t3206
  br i1 %r3205, label %L3207, label %L3209
L3207:
  %r3210 = load i64, ptr %t3194
  store i64 %r3210, ptr %t3211
  %r3212 = load i64, ptr %t3211
  %r3213 = load i64, ptr %t3195
  store i64 %r3213, ptr %t3214
  %r3215 = load i64, ptr %t3214
  %r3216 = call i64 @rt_push_digits(i64 %r3212,i64 %r3215)
  store i64 %r3216, ptr %t3217
  ret i64 0
L3218:
  store i64 0, ptr %t3206
  br label %L3209
L3209:
  %r3219 = load i64, ptr %t3195
  store i64 %r3219, ptr %t3220
  %r3221 = load i64, ptr %t3220
  %r3222 = load i64, ptr %t3220
  %r3223 = call i64 @tr_udiv10(i64 %r3222)
  store i64 %r3223, ptr %t3224
  %r3225 = load i64, ptr %t3224
  store i64 %r3225, ptr %t3226
  %r3227 = load i64, ptr %t3195
  store i64 %r3227, ptr %t3228
  %r3229 = load i64, ptr %t3228
  %r3230 = load i64, ptr %t3228
  %r3231 = call i64 @tr_urem10(i64 %r3230)
  store i64 %r3231, ptr %t3232
  %r3233 = load i64, ptr %t3232
  store i64 %r3233, ptr %t3234
  %r3235 = load i64, ptr %t3194
  store i64 %r3235, ptr %t3236
  %r3237 = load i64, ptr %t3236
  %r3238 = load i64, ptr %t3226
  store i64 %r3238, ptr %t3239
  %r3240 = load i64, ptr %t3239
  %r3241 = call i64 @rt_push_digits(i64 %r3237,i64 %r3240)
  store i64 %r3241, ptr %t3242
  %r3243 = load i64, ptr %t3194
  store i64 %r3243, ptr %t3244
  %r3245 = load i64, ptr %t3244
  store i64 48, ptr %t3246
  %r3247 = load i64, ptr %t3234
  store i64 %r3247, ptr %t3248
  %r3249 = load i64, ptr %t3246
  %r3250 = load i64, ptr %t3248
  %r3251 = call i64 @rt_wadd(i64 %r3249, i64 %r3250, i64 7)
  store i64 %r3251, ptr %t3252
  %r3253 = load i64, ptr %t3252
  %r3254 = call i64 @rt_str_push_byte(i64 %r3245,i64 %r3253)
  store i64 %r3254, ptr %t3255
  ret i64 0
}
define i64 @rt_push_float(i64 %a85,i64 %a86,i64 %a87) {
entry:
  %t3256 = alloca i64
  %t3257 = alloca i64
  %t3258 = alloca i64
  %t3260 = alloca i64
  %t3262 = alloca i64
  %t3264 = alloca i64
  %t3265 = alloca i64
  %t3270 = alloca i64
  %t3278 = alloca i64
  %t3282 = alloca i64
  %t3273 = alloca i64
  %t3285 = alloca i64
  %t3289 = alloca i64
  %t3291 = alloca i64
  %t3293 = alloca i64
  %t3294 = alloca i64
  %t3299 = alloca i64
  %t3307 = alloca i64
  %t3309 = alloca i64
  %t3312 = alloca i64
  %t3314 = alloca i64
  %t3316 = alloca i64
  %t3319 = alloca i64
  %t3321 = alloca i64
  %t3323 = alloca i64
  %t3326 = alloca i64
  %t3302 = alloca i64
  %t3329 = alloca i64
  %t3330 = alloca i64
  %t3335 = alloca i64
  %t3343 = alloca i64
  %t3345 = alloca i64
  %t3348 = alloca i64
  %t3338 = alloca i64
  %t3350 = alloca i64
  %t3351 = alloca i64
  %t3356 = alloca i64
  %t3364 = alloca i64
  %t3366 = alloca i64
  %t3369 = alloca i64
  %t3371 = alloca i64
  %t3373 = alloca i64
  %t3376 = alloca i64
  %t3378 = alloca i64
  %t3380 = alloca i64
  %t3383 = alloca i64
  %t3359 = alloca i64
  %t3385 = alloca i64
  %t3387 = alloca i64
  %t3390 = alloca i64
  %t3392 = alloca i64
  %t3393 = alloca i64
  %t3395 = alloca i64
  %t3396 = alloca i64
  %t3398 = alloca i64
  %t3403 = alloca i64
  %t3407 = alloca i64
  %t3409 = alloca i64
  %t3412 = alloca i64
  %t3415 = alloca i64
  %t3422 = alloca i64
  %t3424 = alloca i64
  %t3428 = alloca i64
  %t3430 = alloca i64
  %t3432 = alloca i64
  %t3435 = alloca i64
  %t3438 = alloca i64
  %t3444 = alloca i64
  %t3446 = alloca i64
  %t3448 = alloca i64
  %t3449 = alloca i64
  %t3454 = alloca i64
  %t3456 = alloca i64
  %t3462 = alloca i64
  %t3463 = alloca i64
  %t3468 = alloca i64
  %t3476 = alloca i64
  %t3478 = alloca i64
  %t3482 = alloca i64
  %t3472 = alloca i64
  %t3485 = alloca i64
  %t3488 = alloca i64
  %t3491 = alloca i64
  %t3493 = alloca i64
  store i64 %a85, ptr %t3256
  store i64 %a86, ptr %t3257
  store i64 %a87, ptr %t3258
  %r3259 = load i64, ptr %t3257
  store i64 %r3259, ptr %t3260
  %r3261 = load i64, ptr %t3260
  store i64 %r3261, ptr %t3262
  %r3263 = load i64, ptr %t3258
  store i64 %r3263, ptr %t3264
  store i64 0, ptr %t3265
  %r3266 = load i64, ptr %t3264
  %r3267 = load i64, ptr %t3265
  %r3268 = icmp ne i64 %r3266, %r3267
  %r3269 = zext i1 %r3268 to i64
  store i64 %r3269, ptr %t3270
  %r3271 = load i64, ptr %t3270
  %r3272 = icmp ne i64 %r3271, 0
  store i64 zeroinitializer, ptr %t3273
  br i1 %r3272, label %L3274, label %L3276
L3274:
  %r3277 = load i64, ptr %t3257
  store i64 %r3277, ptr %t3278
  %r3279 = load i64, ptr %t3278
  %r3280 = load i64, ptr %t3278
  %r3281 = call i64 @tr_fwiden(i64 %r3280)
  store i64 %r3281, ptr %t3282
  %r3283 = load i64, ptr %t3282
  store i64 %r3283, ptr %t3262
  store i64 0, ptr %t3273
  br label %L3276
L3276:
  %r3284 = load i64, ptr %t3262
  store i64 %r3284, ptr %t3285
  %r3286 = load i64, ptr %t3285
  %r3287 = load i64, ptr %t3285
  %r3288 = call i64 @tr_fclass(i64 %r3287)
  store i64 %r3288, ptr %t3289
  %r3290 = load i64, ptr %t3289
  store i64 %r3290, ptr %t3291
  %r3292 = load i64, ptr %t3291
  store i64 %r3292, ptr %t3293
  store i64 1, ptr %t3294
  %r3295 = load i64, ptr %t3293
  %r3296 = load i64, ptr %t3294
  %r3297 = icmp eq i64 %r3295, %r3296
  %r3298 = zext i1 %r3297 to i64
  store i64 %r3298, ptr %t3299
  %r3300 = load i64, ptr %t3299
  %r3301 = icmp ne i64 %r3300, 0
  store i64 zeroinitializer, ptr %t3302
  br i1 %r3301, label %L3303, label %L3305
L3303:
  %r3306 = load i64, ptr %t3256
  store i64 %r3306, ptr %t3307
  %r3308 = load i64, ptr %t3307
  store i64 78, ptr %t3309
  %r3310 = load i64, ptr %t3309
  %r3311 = call i64 @rt_str_push_byte(i64 %r3308,i64 %r3310)
  store i64 %r3311, ptr %t3312
  %r3313 = load i64, ptr %t3256
  store i64 %r3313, ptr %t3314
  %r3315 = load i64, ptr %t3314
  store i64 97, ptr %t3316
  %r3317 = load i64, ptr %t3316
  %r3318 = call i64 @rt_str_push_byte(i64 %r3315,i64 %r3317)
  store i64 %r3318, ptr %t3319
  %r3320 = load i64, ptr %t3256
  store i64 %r3320, ptr %t3321
  %r3322 = load i64, ptr %t3321
  store i64 78, ptr %t3323
  %r3324 = load i64, ptr %t3323
  %r3325 = call i64 @rt_str_push_byte(i64 %r3322,i64 %r3324)
  store i64 %r3325, ptr %t3326
  ret i64 0
L3327:
  store i64 0, ptr %t3302
  br label %L3305
L3305:
  %r3328 = load i64, ptr %t3291
  store i64 %r3328, ptr %t3329
  store i64 3, ptr %t3330
  %r3331 = load i64, ptr %t3329
  %r3332 = load i64, ptr %t3330
  %r3333 = icmp eq i64 %r3331, %r3332
  %r3334 = zext i1 %r3333 to i64
  store i64 %r3334, ptr %t3335
  %r3336 = load i64, ptr %t3335
  %r3337 = icmp ne i64 %r3336, 0
  store i64 zeroinitializer, ptr %t3338
  br i1 %r3337, label %L3339, label %L3341
L3339:
  %r3342 = load i64, ptr %t3256
  store i64 %r3342, ptr %t3343
  %r3344 = load i64, ptr %t3343
  store i64 45, ptr %t3345
  %r3346 = load i64, ptr %t3345
  %r3347 = call i64 @rt_str_push_byte(i64 %r3344,i64 %r3346)
  store i64 %r3347, ptr %t3348
  store i64 0, ptr %t3338
  br label %L3341
L3341:
  %r3349 = load i64, ptr %t3291
  store i64 %r3349, ptr %t3350
  store i64 2, ptr %t3351
  %r3352 = load i64, ptr %t3350
  %r3353 = load i64, ptr %t3351
  %r3354 = icmp sge i64 %r3352, %r3353
  %r3355 = zext i1 %r3354 to i64
  store i64 %r3355, ptr %t3356
  %r3357 = load i64, ptr %t3356
  %r3358 = icmp ne i64 %r3357, 0
  store i64 zeroinitializer, ptr %t3359
  br i1 %r3358, label %L3360, label %L3362
L3360:
  %r3363 = load i64, ptr %t3256
  store i64 %r3363, ptr %t3364
  %r3365 = load i64, ptr %t3364
  store i64 105, ptr %t3366
  %r3367 = load i64, ptr %t3366
  %r3368 = call i64 @rt_str_push_byte(i64 %r3365,i64 %r3367)
  store i64 %r3368, ptr %t3369
  %r3370 = load i64, ptr %t3256
  store i64 %r3370, ptr %t3371
  %r3372 = load i64, ptr %t3371
  store i64 110, ptr %t3373
  %r3374 = load i64, ptr %t3373
  %r3375 = call i64 @rt_str_push_byte(i64 %r3372,i64 %r3374)
  store i64 %r3375, ptr %t3376
  %r3377 = load i64, ptr %t3256
  store i64 %r3377, ptr %t3378
  %r3379 = load i64, ptr %t3378
  store i64 102, ptr %t3380
  %r3381 = load i64, ptr %t3380
  %r3382 = call i64 @rt_str_push_byte(i64 %r3379,i64 %r3381)
  store i64 %r3382, ptr %t3383
  ret i64 0
L3384:
  store i64 0, ptr %t3359
  br label %L3362
L3362:
  store i64 0, ptr %t3385
  %r3386 = load i64, ptr %t3385
  store i64 48, ptr %t3387
  %r3388 = load i64, ptr %t3387
  %r3389 = call i64 @rt_resize(i64 %r3386,i64 %r3388)
  store i64 %r3389, ptr %t3390
  %r3391 = load i64, ptr %t3390
  store i64 %r3391, ptr %t3392
  store i64 1, ptr %t3393
  %r3394 = load i64, ptr %t3393
  store i64 %r3394, ptr %t3395
  store i64 1, ptr %t3396
  %r3397 = load i64, ptr %t3396
  store i64 %r3397, ptr %t3398
  br label %L3399
L3399:
  %r3402 = load i64, ptr %t3398
  store i64 %r3402, ptr %t3403
  %r3404 = load i64, ptr %t3403
  %r3405 = icmp ne i64 %r3404, 0
  br i1 %r3405, label %L3400, label %L3401
L3400:
  %r3406 = load i64, ptr %t3392
  store i64 %r3406, ptr %t3407
  %r3408 = load i64, ptr %t3407
  store i64 48, ptr %t3409
  %r3410 = load i64, ptr %t3409
  %r3411 = load i64, ptr %t3395
  store i64 %r3411, ptr %t3412
  %r3413 = load i64, ptr %t3412
  %r3414 = load i64, ptr %t3262
  store i64 %r3414, ptr %t3415
  %r3416 = load i64, ptr %t3415
  %r3417 = load i64, ptr %t3407
  %r3418 = load i64, ptr %t3409
  %r3419 = load i64, ptr %t3412
  %r3420 = load i64, ptr %t3415
  %r3421 = call i64 @tr_fmt_g(i64 %r3417, i64 %r3418, i64 %r3419, i64 %r3420)
  store i64 %r3421, ptr %t3422
  %r3423 = load i64, ptr %t3392
  store i64 %r3423, ptr %t3424
  %r3425 = load i64, ptr %t3424
  %r3426 = load i64, ptr %t3424
  %r3427 = call i64 @tr_strtod(i64 %r3426)
  store i64 %r3427, ptr %t3428
  %r3429 = load i64, ptr %t3428
  store i64 %r3429, ptr %t3430
  %r3431 = load i64, ptr %t3430
  store i64 %r3431, ptr %t3432
  %r3433 = load i64, ptr %t3432
  %r3434 = load i64, ptr %t3262
  store i64 %r3434, ptr %t3435
  %r3436 = load i64, ptr %t3435
  %r3437 = load i64, ptr %t3258
  store i64 %r3437, ptr %t3438
  %r3439 = load i64, ptr %t3438
  %r3440 = load i64, ptr %t3432
  %r3441 = load i64, ptr %t3435
  %r3442 = load i64, ptr %t3438
  %r3443 = call i64 @tr_fsame(i64 %r3440, i64 %r3441, i64 %r3442)
  store i64 %r3443, ptr %t3444
  %r3445 = load i64, ptr %t3444
  store i64 %r3445, ptr %t3446
  %r3447 = load i64, ptr %t3446
  store i64 %r3447, ptr %t3448
  store i64 0, ptr %t3449
  %r3450 = load i64, ptr %t3448
  %r3451 = load i64, ptr %t3449
  %r3452 = icmp ne i64 %r3450, %r3451
  %r3453 = zext i1 %r3452 to i64
  store i64 %r3453, ptr %t3454
  %r3455 = load i64, ptr %t3454
  store i64 %r3455, ptr %t3456
  %r3457 = load i64, ptr %t3456
  %r3458 = icmp ne i64 %r3457, 0
  br i1 %r3458, label %L3460, label %L3459
L3459:
  %r3461 = load i64, ptr %t3395
  store i64 %r3461, ptr %t3462
  store i64 17, ptr %t3463
  %r3464 = load i64, ptr %t3462
  %r3465 = load i64, ptr %t3463
  %r3466 = icmp sge i64 %r3464, %r3465
  %r3467 = zext i1 %r3466 to i64
  store i64 %r3467, ptr %t3468
  %r3469 = load i64, ptr %t3468
  store i64 %r3469, ptr %t3456
  br label %L3460
L3460:
  %r3470 = load i64, ptr %t3456
  %r3471 = icmp ne i64 %r3470, 0
  store i64 zeroinitializer, ptr %t3472
  br i1 %r3471, label %L3473, label %L3474
L3473:
  store i64 0, ptr %t3476
  %r3477 = load i64, ptr %t3476
  store i64 %r3477, ptr %t3398
  store i64 0, ptr %t3472
  br label %L3475
L3474:
  store i64 1, ptr %t3478
  %r3479 = load i64, ptr %t3395
  %r3480 = load i64, ptr %t3478
  %r3481 = call i64 @rt_wadd(i64 %r3479, i64 %r3480, i64 7)
  store i64 %r3481, ptr %t3482
  %r3483 = load i64, ptr %t3482
  store i64 %r3483, ptr %t3395
  store i64 0, ptr %t3472
  br label %L3475
L3475:
  br label %L3399
L3401:
  %r3484 = load i64, ptr %t3256
  store i64 %r3484, ptr %t3485
  %r3486 = load i64, ptr %t3485
  %r3487 = load i64, ptr %t3392
  store i64 %r3487, ptr %t3488
  %r3489 = load i64, ptr %t3488
  %r3490 = call i64 @rt_str_push_cstr(i64 %r3486,i64 %r3489)
  store i64 %r3490, ptr %t3491
  %r3492 = load i64, ptr %t3392
  store i64 %r3492, ptr %t3493
  %r3494 = load i64, ptr %t3493
  %r3495 = load i64, ptr %t3493
  call void @free(i64 %r3495)
  ret i64 0
}
define i64 @rt_str_push_value(i64 %a88,i64 %a89,i64 %a90) {
entry:
  %t3496 = alloca i64
  %t3497 = alloca i64
  %t3498 = alloca i64
  %t3500 = alloca i64
  %t3501 = alloca i64
  %t3506 = alloca i64
  %t3514 = alloca i64
  %t3517 = alloca i64
  %t3520 = alloca i64
  %t3509 = alloca i64
  %t3524 = alloca i64
  %t3525 = alloca i64
  %t3530 = alloca i64
  %t3538 = alloca i64
  %t3541 = alloca i64
  %t3544 = alloca i64
  %t3533 = alloca i64
  %t3548 = alloca i64
  %t3549 = alloca i64
  %t3554 = alloca i64
  %t3562 = alloca i64
  %t3563 = alloca i64
  %t3568 = alloca i64
  %t3576 = alloca i64
  %t3578 = alloca i64
  %t3581 = alloca i64
  %t3583 = alloca i64
  %t3585 = alloca i64
  %t3588 = alloca i64
  %t3590 = alloca i64
  %t3592 = alloca i64
  %t3595 = alloca i64
  %t3597 = alloca i64
  %t3599 = alloca i64
  %t3602 = alloca i64
  %t3604 = alloca i64
  %t3606 = alloca i64
  %t3609 = alloca i64
  %t3611 = alloca i64
  %t3613 = alloca i64
  %t3616 = alloca i64
  %t3618 = alloca i64
  %t3620 = alloca i64
  %t3623 = alloca i64
  %t3625 = alloca i64
  %t3627 = alloca i64
  %t3630 = alloca i64
  %t3632 = alloca i64
  %t3634 = alloca i64
  %t3637 = alloca i64
  %t3571 = alloca i64
  %t3638 = alloca i64
  %t3557 = alloca i64
  %t3642 = alloca i64
  %t3643 = alloca i64
  %t3648 = alloca i64
  %t3656 = alloca i64
  %t3659 = alloca i64
  %t3662 = alloca i64
  %t3663 = alloca i64
  %t3651 = alloca i64
  %t3667 = alloca i64
  %t3668 = alloca i64
  %t3673 = alloca i64
  %t3681 = alloca i64
  %t3684 = alloca i64
  %t3686 = alloca i64
  %t3689 = alloca i64
  %t3690 = alloca i64
  %t3676 = alloca i64
  %t3694 = alloca i64
  %t3695 = alloca i64
  %t3700 = alloca i64
  %t3708 = alloca i64
  %t3711 = alloca i64
  %t3713 = alloca i64
  %t3716 = alloca i64
  %t3717 = alloca i64
  %t3703 = alloca i64
  %t3721 = alloca i64
  %t3722 = alloca i64
  %t3727 = alloca i64
  %t3735 = alloca i64
  %t3737 = alloca i64
  %t3740 = alloca i64
  %t3742 = alloca i64
  %t3745 = alloca i64
  %t3748 = alloca i64
  %t3749 = alloca i64
  %t3730 = alloca i64
  %t3753 = alloca i64
  %t3756 = alloca i64
  %t3759 = alloca i64
  %t3760 = alloca i64
  store i64 %a88, ptr %t3496
  store i64 %a89, ptr %t3497
  store i64 %a90, ptr %t3498
  %r3499 = load i64, ptr %t3497
  store i64 %r3499, ptr %t3500
  store i64 3, ptr %t3501
  %r3502 = load i64, ptr %t3500
  %r3503 = load i64, ptr %t3501
  %r3504 = icmp eq i64 %r3502, %r3503
  %r3505 = zext i1 %r3504 to i64
  store i64 %r3505, ptr %t3506
  %r3507 = load i64, ptr %t3506
  %r3508 = icmp ne i64 %r3507, 0
  store i64 zeroinitializer, ptr %t3509
  br i1 %r3508, label %L3510, label %L3512
L3510:
  %r3513 = load i64, ptr %t3496
  store i64 %r3513, ptr %t3514
  %r3515 = load i64, ptr %t3514
  %r3516 = load i64, ptr %t3498
  store i64 %r3516, ptr %t3517
  %r3518 = load i64, ptr %t3517
  %r3519 = call i64 @rt_str_push_handle(i64 %r3515,i64 %r3518)
  store i64 %r3519, ptr %t3520
  %r3521 = load i64, ptr %t3520
  ret i64 %r3521
L3522:
  store i64 0, ptr %t3509
  br label %L3512
L3512:
  %r3523 = load i64, ptr %t3497
  store i64 %r3523, ptr %t3524
  store i64 2, ptr %t3525
  %r3526 = load i64, ptr %t3524
  %r3527 = load i64, ptr %t3525
  %r3528 = icmp eq i64 %r3526, %r3527
  %r3529 = zext i1 %r3528 to i64
  store i64 %r3529, ptr %t3530
  %r3531 = load i64, ptr %t3530
  %r3532 = icmp ne i64 %r3531, 0
  store i64 zeroinitializer, ptr %t3533
  br i1 %r3532, label %L3534, label %L3536
L3534:
  %r3537 = load i64, ptr %t3496
  store i64 %r3537, ptr %t3538
  %r3539 = load i64, ptr %t3538
  %r3540 = load i64, ptr %t3498
  store i64 %r3540, ptr %t3541
  %r3542 = load i64, ptr %t3541
  %r3543 = call i64 @rt_str_push_char(i64 %r3539,i64 %r3542)
  store i64 %r3543, ptr %t3544
  %r3545 = load i64, ptr %t3544
  ret i64 %r3545
L3546:
  store i64 0, ptr %t3533
  br label %L3536
L3536:
  %r3547 = load i64, ptr %t3497
  store i64 %r3547, ptr %t3548
  store i64 1, ptr %t3549
  %r3550 = load i64, ptr %t3548
  %r3551 = load i64, ptr %t3549
  %r3552 = icmp eq i64 %r3550, %r3551
  %r3553 = zext i1 %r3552 to i64
  store i64 %r3553, ptr %t3554
  %r3555 = load i64, ptr %t3554
  %r3556 = icmp ne i64 %r3555, 0
  store i64 zeroinitializer, ptr %t3557
  br i1 %r3556, label %L3558, label %L3560
L3558:
  %r3561 = load i64, ptr %t3498
  store i64 %r3561, ptr %t3562
  store i64 0, ptr %t3563
  %r3564 = load i64, ptr %t3562
  %r3565 = load i64, ptr %t3563
  %r3566 = icmp ne i64 %r3564, %r3565
  %r3567 = zext i1 %r3566 to i64
  store i64 %r3567, ptr %t3568
  %r3569 = load i64, ptr %t3568
  %r3570 = icmp ne i64 %r3569, 0
  store i64 zeroinitializer, ptr %t3571
  br i1 %r3570, label %L3572, label %L3573
L3572:
  %r3575 = load i64, ptr %t3496
  store i64 %r3575, ptr %t3576
  %r3577 = load i64, ptr %t3576
  store i64 116, ptr %t3578
  %r3579 = load i64, ptr %t3578
  %r3580 = call i64 @rt_str_push_byte(i64 %r3577,i64 %r3579)
  store i64 %r3580, ptr %t3581
  %r3582 = load i64, ptr %t3496
  store i64 %r3582, ptr %t3583
  %r3584 = load i64, ptr %t3583
  store i64 114, ptr %t3585
  %r3586 = load i64, ptr %t3585
  %r3587 = call i64 @rt_str_push_byte(i64 %r3584,i64 %r3586)
  store i64 %r3587, ptr %t3588
  %r3589 = load i64, ptr %t3496
  store i64 %r3589, ptr %t3590
  %r3591 = load i64, ptr %t3590
  store i64 117, ptr %t3592
  %r3593 = load i64, ptr %t3592
  %r3594 = call i64 @rt_str_push_byte(i64 %r3591,i64 %r3593)
  store i64 %r3594, ptr %t3595
  %r3596 = load i64, ptr %t3496
  store i64 %r3596, ptr %t3597
  %r3598 = load i64, ptr %t3597
  store i64 101, ptr %t3599
  %r3600 = load i64, ptr %t3599
  %r3601 = call i64 @rt_str_push_byte(i64 %r3598,i64 %r3600)
  store i64 %r3601, ptr %t3602
  store i64 0, ptr %t3571
  br label %L3574
L3573:
  %r3603 = load i64, ptr %t3496
  store i64 %r3603, ptr %t3604
  %r3605 = load i64, ptr %t3604
  store i64 102, ptr %t3606
  %r3607 = load i64, ptr %t3606
  %r3608 = call i64 @rt_str_push_byte(i64 %r3605,i64 %r3607)
  store i64 %r3608, ptr %t3609
  %r3610 = load i64, ptr %t3496
  store i64 %r3610, ptr %t3611
  %r3612 = load i64, ptr %t3611
  store i64 97, ptr %t3613
  %r3614 = load i64, ptr %t3613
  %r3615 = call i64 @rt_str_push_byte(i64 %r3612,i64 %r3614)
  store i64 %r3615, ptr %t3616
  %r3617 = load i64, ptr %t3496
  store i64 %r3617, ptr %t3618
  %r3619 = load i64, ptr %t3618
  store i64 108, ptr %t3620
  %r3621 = load i64, ptr %t3620
  %r3622 = call i64 @rt_str_push_byte(i64 %r3619,i64 %r3621)
  store i64 %r3622, ptr %t3623
  %r3624 = load i64, ptr %t3496
  store i64 %r3624, ptr %t3625
  %r3626 = load i64, ptr %t3625
  store i64 115, ptr %t3627
  %r3628 = load i64, ptr %t3627
  %r3629 = call i64 @rt_str_push_byte(i64 %r3626,i64 %r3628)
  store i64 %r3629, ptr %t3630
  %r3631 = load i64, ptr %t3496
  store i64 %r3631, ptr %t3632
  %r3633 = load i64, ptr %t3632
  store i64 101, ptr %t3634
  %r3635 = load i64, ptr %t3634
  %r3636 = call i64 @rt_str_push_byte(i64 %r3633,i64 %r3635)
  store i64 %r3636, ptr %t3637
  store i64 0, ptr %t3571
  br label %L3574
L3574:
  store i64 0, ptr %t3638
  %r3639 = load i64, ptr %t3638
  ret i64 %r3639
L3640:
  store i64 0, ptr %t3557
  br label %L3560
L3560:
  %r3641 = load i64, ptr %t3497
  store i64 %r3641, ptr %t3642
  store i64 111, ptr %t3643
  %r3644 = load i64, ptr %t3642
  %r3645 = load i64, ptr %t3643
  %r3646 = icmp eq i64 %r3644, %r3645
  %r3647 = zext i1 %r3646 to i64
  store i64 %r3647, ptr %t3648
  %r3649 = load i64, ptr %t3648
  %r3650 = icmp ne i64 %r3649, 0
  store i64 zeroinitializer, ptr %t3651
  br i1 %r3650, label %L3652, label %L3654
L3652:
  %r3655 = load i64, ptr %t3496
  store i64 %r3655, ptr %t3656
  %r3657 = load i64, ptr %t3656
  %r3658 = load i64, ptr %t3498
  store i64 %r3658, ptr %t3659
  %r3660 = load i64, ptr %t3659
  %r3661 = call i64 @rt_push_digits_unsigned(i64 %r3657,i64 %r3660)
  store i64 %r3661, ptr %t3662
  store i64 0, ptr %t3663
  %r3664 = load i64, ptr %t3663
  ret i64 %r3664
L3665:
  store i64 0, ptr %t3651
  br label %L3654
L3654:
  %r3666 = load i64, ptr %t3497
  store i64 %r3666, ptr %t3667
  store i64 112, ptr %t3668
  %r3669 = load i64, ptr %t3667
  %r3670 = load i64, ptr %t3668
  %r3671 = icmp eq i64 %r3669, %r3670
  %r3672 = zext i1 %r3671 to i64
  store i64 %r3672, ptr %t3673
  %r3674 = load i64, ptr %t3673
  %r3675 = icmp ne i64 %r3674, 0
  store i64 zeroinitializer, ptr %t3676
  br i1 %r3675, label %L3677, label %L3679
L3677:
  %r3680 = load i64, ptr %t3496
  store i64 %r3680, ptr %t3681
  %r3682 = load i64, ptr %t3681
  %r3683 = load i64, ptr %t3498
  store i64 %r3683, ptr %t3684
  %r3685 = load i64, ptr %t3684
  store i64 1, ptr %t3686
  %r3687 = load i64, ptr %t3686
  %r3688 = call i64 @rt_push_float(i64 %r3682,i64 %r3685,i64 %r3687)
  store i64 %r3688, ptr %t3689
  store i64 0, ptr %t3690
  %r3691 = load i64, ptr %t3690
  ret i64 %r3691
L3692:
  store i64 0, ptr %t3676
  br label %L3679
L3679:
  %r3693 = load i64, ptr %t3497
  store i64 %r3693, ptr %t3694
  store i64 113, ptr %t3695
  %r3696 = load i64, ptr %t3694
  %r3697 = load i64, ptr %t3695
  %r3698 = icmp eq i64 %r3696, %r3697
  %r3699 = zext i1 %r3698 to i64
  store i64 %r3699, ptr %t3700
  %r3701 = load i64, ptr %t3700
  %r3702 = icmp ne i64 %r3701, 0
  store i64 zeroinitializer, ptr %t3703
  br i1 %r3702, label %L3704, label %L3706
L3704:
  %r3707 = load i64, ptr %t3496
  store i64 %r3707, ptr %t3708
  %r3709 = load i64, ptr %t3708
  %r3710 = load i64, ptr %t3498
  store i64 %r3710, ptr %t3711
  %r3712 = load i64, ptr %t3711
  store i64 0, ptr %t3713
  %r3714 = load i64, ptr %t3713
  %r3715 = call i64 @rt_push_float(i64 %r3709,i64 %r3712,i64 %r3714)
  store i64 %r3715, ptr %t3716
  store i64 0, ptr %t3717
  %r3718 = load i64, ptr %t3717
  ret i64 %r3718
L3719:
  store i64 0, ptr %t3703
  br label %L3706
L3706:
  %r3720 = load i64, ptr %t3498
  store i64 %r3720, ptr %t3721
  store i64 0, ptr %t3722
  %r3723 = load i64, ptr %t3721
  %r3724 = load i64, ptr %t3722
  %r3725 = icmp slt i64 %r3723, %r3724
  %r3726 = zext i1 %r3725 to i64
  store i64 %r3726, ptr %t3727
  %r3728 = load i64, ptr %t3727
  %r3729 = icmp ne i64 %r3728, 0
  store i64 zeroinitializer, ptr %t3730
  br i1 %r3729, label %L3731, label %L3733
L3731:
  %r3734 = load i64, ptr %t3496
  store i64 %r3734, ptr %t3735
  %r3736 = load i64, ptr %t3735
  store i64 45, ptr %t3737
  %r3738 = load i64, ptr %t3737
  %r3739 = call i64 @rt_str_push_byte(i64 %r3736,i64 %r3738)
  store i64 %r3739, ptr %t3740
  %r3741 = load i64, ptr %t3496
  store i64 %r3741, ptr %t3742
  %r3743 = load i64, ptr %t3742
  %r3744 = load i64, ptr %t3498
  store i64 %r3744, ptr %t3745
  %r3746 = load i64, ptr %t3745
  %r3747 = call i64 @rt_push_digits_neg(i64 %r3743,i64 %r3746)
  store i64 %r3747, ptr %t3748
  store i64 0, ptr %t3749
  %r3750 = load i64, ptr %t3749
  ret i64 %r3750
L3751:
  store i64 0, ptr %t3730
  br label %L3733
L3733:
  %r3752 = load i64, ptr %t3496
  store i64 %r3752, ptr %t3753
  %r3754 = load i64, ptr %t3753
  %r3755 = load i64, ptr %t3498
  store i64 %r3755, ptr %t3756
  %r3757 = load i64, ptr %t3756
  %r3758 = call i64 @rt_push_digits(i64 %r3754,i64 %r3757)
  store i64 %r3758, ptr %t3759
  store i64 0, ptr %t3760
  %r3761 = load i64, ptr %t3760
  ret i64 %r3761
}
define i64 @rt_str_equal(i64 %a91,i64 %a92) {
entry:
  %t3762 = alloca i64
  %t3763 = alloca i64
  %t3765 = alloca i64
  %t3768 = alloca i64
  %t3770 = alloca i64
  %t3772 = alloca i64
  %t3775 = alloca i64
  %t3777 = alloca i64
  %t3779 = alloca i64
  %t3782 = alloca i64
  %t3784 = alloca i64
  %t3786 = alloca i64
  %t3788 = alloca i64
  %t3791 = alloca i64
  %t3796 = alloca i64
  %t3803 = alloca i64
  %t3799 = alloca i64
  %t3807 = alloca i64
  %t3808 = alloca i64
  %t3813 = alloca i64
  %t3820 = alloca i64
  %t3816 = alloca i64
  %t3824 = alloca i64
  %t3825 = alloca i64
  %t3829 = alloca i64
  %t3832 = alloca i64
  %t3835 = alloca i64
  %t3836 = alloca i64
  %t3840 = alloca i64
  %t3843 = alloca i64
  %t3846 = alloca i64
  %t3853 = alloca i64
  %t3855 = alloca i64
  %t3857 = alloca i64
  %t3858 = alloca i64
  %t3863 = alloca i64
  %t3870 = alloca i64
  %t3866 = alloca i64
  %t3873 = alloca i64
  store i64 %a91, ptr %t3762
  store i64 %a92, ptr %t3763
  %r3764 = load i64, ptr %t3762
  store i64 %r3764, ptr %t3765
  %r3766 = load i64, ptr %t3765
  %r3767 = call i64 @rt_sv_obj(i64 %r3766)
  store i64 %r3767, ptr %t3768
  %r3769 = load i64, ptr %t3768
  store i64 %r3769, ptr %t3770
  %r3771 = load i64, ptr %t3763
  store i64 %r3771, ptr %t3772
  %r3773 = load i64, ptr %t3772
  %r3774 = call i64 @rt_sv_obj(i64 %r3773)
  store i64 %r3774, ptr %t3775
  %r3776 = load i64, ptr %t3775
  store i64 %r3776, ptr %t3777
  %r3778 = load i64, ptr %t3770
  store i64 %r3778, ptr %t3779
  %r3780 = load i64, ptr %t3779
  %r3781 = call i64 @rt_peek(i64 %r3780)
  store i64 %r3781, ptr %t3782
  %r3783 = load i64, ptr %t3782
  store i64 %r3783, ptr %t3784
  %r3785 = load i64, ptr %t3784
  store i64 %r3785, ptr %t3786
  %r3787 = load i64, ptr %t3777
  store i64 %r3787, ptr %t3788
  %r3789 = load i64, ptr %t3788
  %r3790 = call i64 @rt_peek(i64 %r3789)
  store i64 %r3790, ptr %t3791
  %r3792 = load i64, ptr %t3786
  %r3793 = load i64, ptr %t3791
  %r3794 = icmp ne i64 %r3792, %r3793
  %r3795 = zext i1 %r3794 to i64
  store i64 %r3795, ptr %t3796
  %r3797 = load i64, ptr %t3796
  %r3798 = icmp ne i64 %r3797, 0
  store i64 zeroinitializer, ptr %t3799
  br i1 %r3798, label %L3800, label %L3802
L3800:
  store i64 0, ptr %t3803
  %r3804 = load i64, ptr %t3803
  ret i64 %r3804
L3805:
  store i64 0, ptr %t3799
  br label %L3802
L3802:
  %r3806 = load i64, ptr %t3784
  store i64 %r3806, ptr %t3807
  store i64 0, ptr %t3808
  %r3809 = load i64, ptr %t3807
  %r3810 = load i64, ptr %t3808
  %r3811 = icmp eq i64 %r3809, %r3810
  %r3812 = zext i1 %r3811 to i64
  store i64 %r3812, ptr %t3813
  %r3814 = load i64, ptr %t3813
  %r3815 = icmp ne i64 %r3814, 0
  store i64 zeroinitializer, ptr %t3816
  br i1 %r3815, label %L3817, label %L3819
L3817:
  store i64 1, ptr %t3820
  %r3821 = load i64, ptr %t3820
  ret i64 %r3821
L3822:
  store i64 0, ptr %t3816
  br label %L3819
L3819:
  %r3823 = load i64, ptr %t3770
  store i64 %r3823, ptr %t3824
  store i64 16, ptr %t3825
  %r3826 = load i64, ptr %t3824
  %r3827 = load i64, ptr %t3825
  %r3828 = call i64 @rt_wadd(i64 %r3826, i64 %r3827, i64 7)
  store i64 %r3828, ptr %t3829
  %r3830 = load i64, ptr %t3829
  %r3831 = call i64 @rt_peek(i64 %r3830)
  store i64 %r3831, ptr %t3832
  %r3833 = load i64, ptr %t3832
  %r3834 = load i64, ptr %t3777
  store i64 %r3834, ptr %t3835
  store i64 16, ptr %t3836
  %r3837 = load i64, ptr %t3835
  %r3838 = load i64, ptr %t3836
  %r3839 = call i64 @rt_wadd(i64 %r3837, i64 %r3838, i64 7)
  store i64 %r3839, ptr %t3840
  %r3841 = load i64, ptr %t3840
  %r3842 = call i64 @rt_peek(i64 %r3841)
  store i64 %r3842, ptr %t3843
  %r3844 = load i64, ptr %t3843
  %r3845 = load i64, ptr %t3784
  store i64 %r3845, ptr %t3846
  %r3847 = load i64, ptr %t3846
  %r3848 = load i64, ptr %t3832
  %r3849 = load i64, ptr %t3843
  %r3850 = load i64, ptr %t3846
  %r3851 = call i32 @memcmp(i64 %r3848, i64 %r3849, i64 %r3850)
  %r3852 = sext i32 %r3851 to i64
  store i64 %r3852, ptr %t3853
  %r3854 = load i64, ptr %t3853
  store i64 %r3854, ptr %t3855
  %r3856 = load i64, ptr %t3855
  store i64 %r3856, ptr %t3857
  store i64 0, ptr %t3858
  %r3859 = load i64, ptr %t3857
  %r3860 = load i64, ptr %t3858
  %r3861 = icmp eq i64 %r3859, %r3860
  %r3862 = zext i1 %r3861 to i64
  store i64 %r3862, ptr %t3863
  %r3864 = load i64, ptr %t3863
  %r3865 = icmp ne i64 %r3864, 0
  store i64 zeroinitializer, ptr %t3866
  br i1 %r3865, label %L3867, label %L3869
L3867:
  store i64 1, ptr %t3870
  %r3871 = load i64, ptr %t3870
  ret i64 %r3871
L3872:
  store i64 0, ptr %t3866
  br label %L3869
L3869:
  store i64 0, ptr %t3873
  %r3874 = load i64, ptr %t3873
  ret i64 %r3874
}
define i64 @rt_str_say(i64 %a93) {
entry:
  %t3875 = alloca i64
  %t3877 = alloca i64
  %t3880 = alloca i64
  %t3882 = alloca i64
  %t3884 = alloca i64
  %t3887 = alloca i64
  %t3889 = alloca i64
  %t3891 = alloca i64
  %t3892 = alloca i64
  %t3896 = alloca i64
  %t3899 = alloca i64
  %t3901 = alloca i64
  %t3902 = alloca i64
  %t3904 = alloca i64
  %t3909 = alloca i64
  %t3911 = alloca i64
  %t3916 = alloca i64
  %t3920 = alloca i64
  %t3922 = alloca i64
  %t3926 = alloca i64
  %t3929 = alloca i64
  %t3932 = alloca i64
  %t3933 = alloca i64
  %t3937 = alloca i64
  %t3939 = alloca i64
  %t3942 = alloca i64
  %t3943 = alloca i64
  store i64 %a93, ptr %t3875
  %r3876 = load i64, ptr %t3875
  store i64 %r3876, ptr %t3877
  %r3878 = load i64, ptr %t3877
  %r3879 = call i64 @rt_sv_obj(i64 %r3878)
  store i64 %r3879, ptr %t3880
  %r3881 = load i64, ptr %t3880
  store i64 %r3881, ptr %t3882
  %r3883 = load i64, ptr %t3882
  store i64 %r3883, ptr %t3884
  %r3885 = load i64, ptr %t3884
  %r3886 = call i64 @rt_peek(i64 %r3885)
  store i64 %r3886, ptr %t3887
  %r3888 = load i64, ptr %t3887
  store i64 %r3888, ptr %t3889
  %r3890 = load i64, ptr %t3882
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
  store i64 %r3900, ptr %t3901
  store i64 0, ptr %t3902
  %r3903 = load i64, ptr %t3902
  store i64 %r3903, ptr %t3904
  br label %L3905
L3905:
  %r3908 = load i64, ptr %t3904
  store i64 %r3908, ptr %t3909
  %r3910 = load i64, ptr %t3889
  store i64 %r3910, ptr %t3911
  %r3912 = load i64, ptr %t3909
  %r3913 = load i64, ptr %t3911
  %r3914 = icmp slt i64 %r3912, %r3913
  %r3915 = zext i1 %r3914 to i64
  store i64 %r3915, ptr %t3916
  %r3917 = load i64, ptr %t3916
  %r3918 = icmp ne i64 %r3917, 0
  br i1 %r3918, label %L3906, label %L3907
L3906:
  %r3919 = load i64, ptr %t3901
  store i64 %r3919, ptr %t3920
  %r3921 = load i64, ptr %t3904
  store i64 %r3921, ptr %t3922
  %r3923 = load i64, ptr %t3920
  %r3924 = load i64, ptr %t3922
  %r3925 = call i64 @rt_wadd(i64 %r3923, i64 %r3924, i64 7)
  store i64 %r3925, ptr %t3926
  %r3927 = load i64, ptr %t3926
  %r3928 = call i64 @rt_peek8(i64 %r3927)
  store i64 %r3928, ptr %t3929
  %r3930 = load i64, ptr %t3929
  %r3931 = call i64 @rt_out(i64 %r3930)
  store i64 %r3931, ptr %t3932
  store i64 1, ptr %t3933
  %r3934 = load i64, ptr %t3904
  %r3935 = load i64, ptr %t3933
  %r3936 = call i64 @rt_wadd(i64 %r3934, i64 %r3935, i64 7)
  store i64 %r3936, ptr %t3937
  %r3938 = load i64, ptr %t3937
  store i64 %r3938, ptr %t3904
  br label %L3905
L3907:
  store i64 10, ptr %t3939
  %r3940 = load i64, ptr %t3939
  %r3941 = call i64 @rt_out(i64 %r3940)
  store i64 %r3941, ptr %t3942
  store i64 0, ptr %t3943
  %r3944 = load i64, ptr %t3943
  ret i64 %r3944
}
define i64 @rt_display(i64 %a94,i64 %a95) {
entry:
  %t3945 = alloca i64
  %t3946 = alloca i64
  %t3948 = alloca i64
  %t3950 = alloca i64
  %t3952 = alloca i64
  %t3955 = alloca i64
  %t3958 = alloca i64
  %t3961 = alloca i64
  %t3963 = alloca i64
  %t3966 = alloca i64
  %t3968 = alloca i64
  %t3971 = alloca i64
  %t3972 = alloca i64
  store i64 %a94, ptr %t3945
  store i64 %a95, ptr %t3946
  %r3947 = call i64 @rt_str_new()
  store i64 %r3947, ptr %t3948
  %r3949 = load i64, ptr %t3948
  store i64 %r3949, ptr %t3950
  %r3951 = load i64, ptr %t3950
  store i64 %r3951, ptr %t3952
  %r3953 = load i64, ptr %t3952
  %r3954 = load i64, ptr %t3946
  store i64 %r3954, ptr %t3955
  %r3956 = load i64, ptr %t3955
  %r3957 = load i64, ptr %t3945
  store i64 %r3957, ptr %t3958
  %r3959 = load i64, ptr %t3958
  %r3960 = call i64 @rt_str_push_value(i64 %r3953,i64 %r3956,i64 %r3959)
  store i64 %r3960, ptr %t3961
  %r3962 = load i64, ptr %t3950
  store i64 %r3962, ptr %t3963
  %r3964 = load i64, ptr %t3963
  %r3965 = call i64 @rt_str_say(i64 %r3964)
  store i64 %r3965, ptr %t3966
  %r3967 = load i64, ptr %t3950
  store i64 %r3967, ptr %t3968
  %r3969 = load i64, ptr %t3968
  %r3970 = call i64 @rt_str_free(i64 %r3969)
  store i64 %r3970, ptr %t3971
  store i64 0, ptr %t3972
  %r3973 = load i64, ptr %t3972
  ret i64 %r3973
}
define i64 @rt_v_slot(i64 %a96) {
entry:
  %t3974 = alloca i64
  %t3975 = alloca i64
  %t3978 = alloca i64
  %t3980 = alloca i64
  %t3981 = alloca i64
  %t3985 = alloca i64
  %t3989 = alloca i64
  store i64 %a96, ptr %t3974
  store i64 5, ptr %t3975
  %r3976 = load i64, ptr %t3975
  %r3977 = call i64 @rt_st(i64 %r3976)
  store i64 %r3977, ptr %t3978
  %r3979 = load i64, ptr %t3974
  store i64 %r3979, ptr %t3980
  store i64 32, ptr %t3981
  %r3982 = load i64, ptr %t3980
  %r3983 = load i64, ptr %t3981
  %r3984 = call i64 @rt_wmul(i64 %r3982, i64 %r3983, i64 7)
  store i64 %r3984, ptr %t3985
  %r3986 = load i64, ptr %t3978
  %r3987 = load i64, ptr %t3985
  %r3988 = call i64 @rt_wadd(i64 %r3986, i64 %r3987, i64 7)
  store i64 %r3988, ptr %t3989
  %r3990 = load i64, ptr %t3989
  ret i64 %r3990
}
define i64 @rt_vec_new() {
entry:
  %t3991 = alloca i64
  %t3993 = alloca i64
  %t3996 = alloca i64
  %t3997 = alloca i64
  %t4001 = alloca i64
  %t4004 = alloca i64
  %t4005 = alloca i64
  %t4008 = alloca i64
  %t4009 = alloca i64
  %t4013 = alloca i64
  %t4015 = alloca i64
  %t4017 = alloca i64
  %t4018 = alloca i64
  %t4023 = alloca i64
  %t4031 = alloca i64
  %t4034 = alloca i64
  %t4036 = alloca i64
  %t4037 = alloca i64
  %t4040 = alloca i64
  %t4043 = alloca i64
  %t4044 = alloca i64
  %t4048 = alloca i64
  %t4051 = alloca i64
  %t4053 = alloca i64
  %t4055 = alloca i64
  %t4058 = alloca i64
  %t4060 = alloca i64
  %t4061 = alloca i64
  %t4065 = alloca i64
  %t4067 = alloca i64
  %t4070 = alloca i64
  %t4072 = alloca i64
  %t4073 = alloca i64
  %t4077 = alloca i64
  %t4079 = alloca i64
  %t4082 = alloca i64
  %t4084 = alloca i64
  %t4085 = alloca i64
  %t4089 = alloca i64
  %t4091 = alloca i64
  %t4094 = alloca i64
  %t4096 = alloca i64
  %t4026 = alloca i64
  %t4099 = alloca i64
  %t4102 = alloca i64
  %t4103 = alloca i64
  %t4106 = alloca i64
  %t4111 = alloca i64
  %t4118 = alloca i64
  %t4121 = alloca i64
  %t4122 = alloca i64
  %t4126 = alloca i64
  %t4128 = alloca i64
  %t4129 = alloca i64
  %t4132 = alloca i64
  %t4133 = alloca i64
  %t4138 = alloca i64
  %t4145 = alloca i64
  %t4141 = alloca i64
  %t4148 = alloca i64
  %t4150 = alloca i64
  %t4151 = alloca i64
  %t4155 = alloca i64
  %t4160 = alloca i64
  %t4168 = alloca i64
  %t4163 = alloca i64
  %t4169 = alloca i64
  %t4171 = alloca i64
  %t4174 = alloca i64
  %t4177 = alloca i64
  %t4178 = alloca i64
  %t4182 = alloca i64
  %t4185 = alloca i64
  %t4188 = alloca i64
  %t4189 = alloca i64
  %t4192 = alloca i64
  %t4195 = alloca i64
  %t4114 = alloca i64
  %t4196 = alloca i64
  %t4199 = alloca i64
  %t4201 = alloca i64
  %t4203 = alloca i64
  %t4206 = alloca i64
  %t4208 = alloca i64
  %t4210 = alloca i64
  %t4212 = alloca i64
  %t4215 = alloca i64
  %t4217 = alloca i64
  %t4218 = alloca i64
  %t4222 = alloca i64
  %t4224 = alloca i64
  %t4227 = alloca i64
  %t4229 = alloca i64
  %t4230 = alloca i64
  %t4234 = alloca i64
  %t4236 = alloca i64
  %t4239 = alloca i64
  %t4241 = alloca i64
  %t4242 = alloca i64
  %t4246 = alloca i64
  %t4248 = alloca i64
  %t4251 = alloca i64
  %t4252 = alloca i64
  %t4255 = alloca i64
  %t4256 = alloca i64
  %t4260 = alloca i64
  %t4263 = alloca i64
  %t4265 = alloca i64
  store i64 9, ptr %t3991
  %r3992 = load i64, ptr %t3991
  store i64 9, ptr %t3993
  %r3994 = load i64, ptr %t3993
  %r3995 = call i64 @rt_st(i64 %r3994)
  store i64 %r3995, ptr %t3996
  store i64 1, ptr %t3997
  %r3998 = load i64, ptr %t3996
  %r3999 = load i64, ptr %t3997
  %r4000 = call i64 @rt_wadd(i64 %r3998, i64 %r3999, i64 7)
  store i64 %r4000, ptr %t4001
  %r4002 = load i64, ptr %t4001
  %r4003 = call i64 @rt_set_st(i64 %r3992,i64 %r4002)
  store i64 %r4003, ptr %t4004
  store i64 8, ptr %t4005
  %r4006 = load i64, ptr %t4005
  %r4007 = call i64 @rt_st(i64 %r4006)
  store i64 %r4007, ptr %t4008
  store i64 1, ptr %t4009
  %r4010 = load i64, ptr %t4008
  %r4011 = load i64, ptr %t4009
  %r4012 = call i64 @rt_wsub(i64 %r4010, i64 %r4011, i64 7)
  store i64 %r4012, ptr %t4013
  %r4014 = load i64, ptr %t4013
  store i64 %r4014, ptr %t4015
  %r4016 = load i64, ptr %t4015
  store i64 %r4016, ptr %t4017
  store i64 0, ptr %t4018
  %r4019 = load i64, ptr %t4017
  %r4020 = load i64, ptr %t4018
  %r4021 = icmp sge i64 %r4019, %r4020
  %r4022 = zext i1 %r4021 to i64
  store i64 %r4022, ptr %t4023
  %r4024 = load i64, ptr %t4023
  %r4025 = icmp ne i64 %r4024, 0
  store i64 zeroinitializer, ptr %t4026
  br i1 %r4025, label %L4027, label %L4029
L4027:
  %r4030 = load i64, ptr %t4015
  store i64 %r4030, ptr %t4031
  %r4032 = load i64, ptr %t4031
  %r4033 = call i64 @rt_v_slot(i64 %r4032)
  store i64 %r4033, ptr %t4034
  %r4035 = load i64, ptr %t4034
  store i64 %r4035, ptr %t4036
  store i64 8, ptr %t4037
  %r4038 = load i64, ptr %t4037
  %r4039 = load i64, ptr %t4036
  store i64 %r4039, ptr %t4040
  %r4041 = load i64, ptr %t4040
  %r4042 = call i64 @rt_peek(i64 %r4041)
  store i64 %r4042, ptr %t4043
  store i64 1, ptr %t4044
  %r4045 = load i64, ptr %t4043
  %r4046 = load i64, ptr %t4044
  %r4047 = call i64 @rt_wadd(i64 %r4045, i64 %r4046, i64 7)
  store i64 %r4047, ptr %t4048
  %r4049 = load i64, ptr %t4048
  %r4050 = call i64 @rt_set_st(i64 %r4038,i64 %r4049)
  store i64 %r4050, ptr %t4051
  %r4052 = load i64, ptr %t4036
  store i64 %r4052, ptr %t4053
  %r4054 = load i64, ptr %t4053
  store i64 0, ptr %t4055
  %r4056 = load i64, ptr %t4055
  %r4057 = call i64 @rt_poke(i64 %r4054,i64 %r4056)
  store i64 %r4057, ptr %t4058
  %r4059 = load i64, ptr %t4036
  store i64 %r4059, ptr %t4060
  store i64 8, ptr %t4061
  %r4062 = load i64, ptr %t4060
  %r4063 = load i64, ptr %t4061
  %r4064 = call i64 @rt_wadd(i64 %r4062, i64 %r4063, i64 7)
  store i64 %r4064, ptr %t4065
  %r4066 = load i64, ptr %t4065
  store i64 0, ptr %t4067
  %r4068 = load i64, ptr %t4067
  %r4069 = call i64 @rt_poke(i64 %r4066,i64 %r4068)
  store i64 %r4069, ptr %t4070
  %r4071 = load i64, ptr %t4036
  store i64 %r4071, ptr %t4072
  store i64 16, ptr %t4073
  %r4074 = load i64, ptr %t4072
  %r4075 = load i64, ptr %t4073
  %r4076 = call i64 @rt_wadd(i64 %r4074, i64 %r4075, i64 7)
  store i64 %r4076, ptr %t4077
  %r4078 = load i64, ptr %t4077
  store i64 0, ptr %t4079
  %r4080 = load i64, ptr %t4079
  %r4081 = call i64 @rt_poke(i64 %r4078,i64 %r4080)
  store i64 %r4081, ptr %t4082
  %r4083 = load i64, ptr %t4036
  store i64 %r4083, ptr %t4084
  store i64 24, ptr %t4085
  %r4086 = load i64, ptr %t4084
  %r4087 = load i64, ptr %t4085
  %r4088 = call i64 @rt_wadd(i64 %r4086, i64 %r4087, i64 7)
  store i64 %r4088, ptr %t4089
  %r4090 = load i64, ptr %t4089
  store i64 0, ptr %t4091
  %r4092 = load i64, ptr %t4091
  %r4093 = call i64 @rt_poke(i64 %r4090,i64 %r4092)
  store i64 %r4093, ptr %t4094
  %r4095 = load i64, ptr %t4015
  store i64 %r4095, ptr %t4096
  %r4097 = load i64, ptr %t4096
  ret i64 %r4097
L4098:
  store i64 0, ptr %t4026
  br label %L4029
L4029:
  store i64 6, ptr %t4099
  %r4100 = load i64, ptr %t4099
  %r4101 = call i64 @rt_st(i64 %r4100)
  store i64 %r4101, ptr %t4102
  store i64 7, ptr %t4103
  %r4104 = load i64, ptr %t4103
  %r4105 = call i64 @rt_st(i64 %r4104)
  store i64 %r4105, ptr %t4106
  %r4107 = load i64, ptr %t4102
  %r4108 = load i64, ptr %t4106
  %r4109 = icmp eq i64 %r4107, %r4108
  %r4110 = zext i1 %r4109 to i64
  store i64 %r4110, ptr %t4111
  %r4112 = load i64, ptr %t4111
  %r4113 = icmp ne i64 %r4112, 0
  store i64 zeroinitializer, ptr %t4114
  br i1 %r4113, label %L4115, label %L4117
L4115:
  store i64 7, ptr %t4118
  %r4119 = load i64, ptr %t4118
  %r4120 = call i64 @rt_st(i64 %r4119)
  store i64 %r4120, ptr %t4121
  store i64 2, ptr %t4122
  %r4123 = load i64, ptr %t4121
  %r4124 = load i64, ptr %t4122
  %r4125 = call i64 @rt_wmul(i64 %r4123, i64 %r4124, i64 7)
  store i64 %r4125, ptr %t4126
  %r4127 = load i64, ptr %t4126
  store i64 %r4127, ptr %t4128
  store i64 7, ptr %t4129
  %r4130 = load i64, ptr %t4129
  %r4131 = call i64 @rt_st(i64 %r4130)
  store i64 %r4131, ptr %t4132
  store i64 16, ptr %t4133
  %r4134 = load i64, ptr %t4132
  %r4135 = load i64, ptr %t4133
  %r4136 = icmp slt i64 %r4134, %r4135
  %r4137 = zext i1 %r4136 to i64
  store i64 %r4137, ptr %t4138
  %r4139 = load i64, ptr %t4138
  %r4140 = icmp ne i64 %r4139, 0
  store i64 zeroinitializer, ptr %t4141
  br i1 %r4140, label %L4142, label %L4144
L4142:
  store i64 16, ptr %t4145
  %r4146 = load i64, ptr %t4145
  store i64 %r4146, ptr %t4128
  store i64 0, ptr %t4141
  br label %L4144
L4144:
  %r4147 = load i64, ptr %t4128
  store i64 %r4147, ptr %t4148
  %r4149 = call i64 @rt_max_word()
  store i64 %r4149, ptr %t4150
  store i64 32, ptr %t4151
  %r4152 = load i64, ptr %t4150
  %r4153 = load i64, ptr %t4151
  %r4154 = call i64 @rt_wquotient(i64 %r4152, i64 %r4153, i64 7)
  store i64 %r4154, ptr %t4155
  %r4156 = load i64, ptr %t4148
  %r4157 = load i64, ptr %t4155
  %r4158 = icmp sgt i64 %r4156, %r4157
  %r4159 = zext i1 %r4158 to i64
  store i64 %r4159, ptr %t4160
  %r4161 = load i64, ptr %t4160
  %r4162 = icmp ne i64 %r4161, 0
  store i64 zeroinitializer, ptr %t4163
  br i1 %r4162, label %L4164, label %L4166
L4164:
  %r4167 = call i64 @rt_sv_fail()
  store i64 %r4167, ptr %t4168
  store i64 0, ptr %t4163
  br label %L4166
L4166:
  store i64 5, ptr %t4169
  %r4170 = load i64, ptr %t4169
  store i64 5, ptr %t4171
  %r4172 = load i64, ptr %t4171
  %r4173 = call i64 @rt_st(i64 %r4172)
  store i64 %r4173, ptr %t4174
  %r4175 = load i64, ptr %t4174
  %r4176 = load i64, ptr %t4128
  store i64 %r4176, ptr %t4177
  store i64 32, ptr %t4178
  %r4179 = load i64, ptr %t4177
  %r4180 = load i64, ptr %t4178
  %r4181 = call i64 @rt_wmul(i64 %r4179, i64 %r4180, i64 7)
  store i64 %r4181, ptr %t4182
  %r4183 = load i64, ptr %t4182
  %r4184 = call i64 @rt_resize(i64 %r4175,i64 %r4183)
  store i64 %r4184, ptr %t4185
  %r4186 = load i64, ptr %t4185
  %r4187 = call i64 @rt_set_st(i64 %r4170,i64 %r4186)
  store i64 %r4187, ptr %t4188
  store i64 7, ptr %t4189
  %r4190 = load i64, ptr %t4189
  %r4191 = load i64, ptr %t4128
  store i64 %r4191, ptr %t4192
  %r4193 = load i64, ptr %t4192
  %r4194 = call i64 @rt_set_st(i64 %r4190,i64 %r4193)
  store i64 %r4194, ptr %t4195
  store i64 0, ptr %t4114
  br label %L4117
L4117:
  store i64 6, ptr %t4196
  %r4197 = load i64, ptr %t4196
  %r4198 = call i64 @rt_st(i64 %r4197)
  store i64 %r4198, ptr %t4199
  %r4200 = load i64, ptr %t4199
  store i64 %r4200, ptr %t4201
  %r4202 = load i64, ptr %t4201
  store i64 %r4202, ptr %t4203
  %r4204 = load i64, ptr %t4203
  %r4205 = call i64 @rt_v_slot(i64 %r4204)
  store i64 %r4205, ptr %t4206
  %r4207 = load i64, ptr %t4206
  store i64 %r4207, ptr %t4208
  %r4209 = load i64, ptr %t4208
  store i64 %r4209, ptr %t4210
  %r4211 = load i64, ptr %t4210
  store i64 0, ptr %t4212
  %r4213 = load i64, ptr %t4212
  %r4214 = call i64 @rt_poke(i64 %r4211,i64 %r4213)
  store i64 %r4214, ptr %t4215
  %r4216 = load i64, ptr %t4208
  store i64 %r4216, ptr %t4217
  store i64 8, ptr %t4218
  %r4219 = load i64, ptr %t4217
  %r4220 = load i64, ptr %t4218
  %r4221 = call i64 @rt_wadd(i64 %r4219, i64 %r4220, i64 7)
  store i64 %r4221, ptr %t4222
  %r4223 = load i64, ptr %t4222
  store i64 0, ptr %t4224
  %r4225 = load i64, ptr %t4224
  %r4226 = call i64 @rt_poke(i64 %r4223,i64 %r4225)
  store i64 %r4226, ptr %t4227
  %r4228 = load i64, ptr %t4208
  store i64 %r4228, ptr %t4229
  store i64 16, ptr %t4230
  %r4231 = load i64, ptr %t4229
  %r4232 = load i64, ptr %t4230
  %r4233 = call i64 @rt_wadd(i64 %r4231, i64 %r4232, i64 7)
  store i64 %r4233, ptr %t4234
  %r4235 = load i64, ptr %t4234
  store i64 0, ptr %t4236
  %r4237 = load i64, ptr %t4236
  %r4238 = call i64 @rt_poke(i64 %r4235,i64 %r4237)
  store i64 %r4238, ptr %t4239
  %r4240 = load i64, ptr %t4208
  store i64 %r4240, ptr %t4241
  store i64 24, ptr %t4242
  %r4243 = load i64, ptr %t4241
  %r4244 = load i64, ptr %t4242
  %r4245 = call i64 @rt_wadd(i64 %r4243, i64 %r4244, i64 7)
  store i64 %r4245, ptr %t4246
  %r4247 = load i64, ptr %t4246
  store i64 0, ptr %t4248
  %r4249 = load i64, ptr %t4248
  %r4250 = call i64 @rt_poke(i64 %r4247,i64 %r4249)
  store i64 %r4250, ptr %t4251
  store i64 6, ptr %t4252
  %r4253 = load i64, ptr %t4252
  %r4254 = load i64, ptr %t4201
  store i64 %r4254, ptr %t4255
  store i64 1, ptr %t4256
  %r4257 = load i64, ptr %t4255
  %r4258 = load i64, ptr %t4256
  %r4259 = call i64 @rt_wadd(i64 %r4257, i64 %r4258, i64 7)
  store i64 %r4259, ptr %t4260
  %r4261 = load i64, ptr %t4260
  %r4262 = call i64 @rt_set_st(i64 %r4253,i64 %r4261)
  store i64 %r4262, ptr %t4263
  %r4264 = load i64, ptr %t4201
  store i64 %r4264, ptr %t4265
  %r4266 = load i64, ptr %t4265
  ret i64 %r4266
}
define i64 @rt_vec_obj(i64 %a97) {
entry:
  %t4267 = alloca i64
  %t4269 = alloca i64
  %t4270 = alloca i64
  %t4275 = alloca i64
  %t4277 = alloca i64
  %t4283 = alloca i64
  %t4284 = alloca i64
  %t4287 = alloca i64
  %t4292 = alloca i64
  %t4301 = alloca i64
  %t4303 = alloca i64
  %t4305 = alloca i64
  %t4296 = alloca i64
  %t4307 = alloca i64
  %t4310 = alloca i64
  %t4312 = alloca i64
  %t4314 = alloca i64
  %t4315 = alloca i64
  %t4319 = alloca i64
  %t4322 = alloca i64
  %t4323 = alloca i64
  %t4328 = alloca i64
  %t4336 = alloca i64
  %t4338 = alloca i64
  %t4340 = alloca i64
  %t4331 = alloca i64
  %t4342 = alloca i64
  store i64 %a97, ptr %t4267
  %r4268 = load i64, ptr %t4267
  store i64 %r4268, ptr %t4269
  store i64 0, ptr %t4270
  %r4271 = load i64, ptr %t4269
  %r4272 = load i64, ptr %t4270
  %r4273 = icmp slt i64 %r4271, %r4272
  %r4274 = zext i1 %r4273 to i64
  store i64 %r4274, ptr %t4275
  %r4276 = load i64, ptr %t4275
  store i64 %r4276, ptr %t4277
  %r4278 = load i64, ptr %t4277
  %r4279 = icmp ne i64 %r4278, 0
  br i1 %r4279, label %L4281, label %L4280
L4280:
  %r4282 = load i64, ptr %t4267
  store i64 %r4282, ptr %t4283
  store i64 6, ptr %t4284
  %r4285 = load i64, ptr %t4284
  %r4286 = call i64 @rt_st(i64 %r4285)
  store i64 %r4286, ptr %t4287
  %r4288 = load i64, ptr %t4283
  %r4289 = load i64, ptr %t4287
  %r4290 = icmp sge i64 %r4288, %r4289
  %r4291 = zext i1 %r4290 to i64
  store i64 %r4291, ptr %t4292
  %r4293 = load i64, ptr %t4292
  store i64 %r4293, ptr %t4277
  br label %L4281
L4281:
  %r4294 = load i64, ptr %t4277
  %r4295 = icmp ne i64 %r4294, 0
  store i64 zeroinitializer, ptr %t4296
  br i1 %r4295, label %L4297, label %L4299
L4297:
  %r4300 = call i64 @rt_m_prefix()
  store i64 %r4300, ptr %t4301
  %r4302 = call i64 @rt_m_vec_range()
  store i64 %r4302, ptr %t4303
  %r4304 = call i64 @rt_die()
  store i64 %r4304, ptr %t4305
  store i64 0, ptr %t4296
  br label %L4299
L4299:
  %r4306 = load i64, ptr %t4267
  store i64 %r4306, ptr %t4307
  %r4308 = load i64, ptr %t4307
  %r4309 = call i64 @rt_v_slot(i64 %r4308)
  store i64 %r4309, ptr %t4310
  %r4311 = load i64, ptr %t4310
  store i64 %r4311, ptr %t4312
  %r4313 = load i64, ptr %t4312
  store i64 %r4313, ptr %t4314
  store i64 8, ptr %t4315
  %r4316 = load i64, ptr %t4314
  %r4317 = load i64, ptr %t4315
  %r4318 = call i64 @rt_wadd(i64 %r4316, i64 %r4317, i64 7)
  store i64 %r4318, ptr %t4319
  %r4320 = load i64, ptr %t4319
  %r4321 = call i64 @rt_peek(i64 %r4320)
  store i64 %r4321, ptr %t4322
  store i64 -1, ptr %t4323
  %r4324 = load i64, ptr %t4322
  %r4325 = load i64, ptr %t4323
  %r4326 = icmp eq i64 %r4324, %r4325
  %r4327 = zext i1 %r4326 to i64
  store i64 %r4327, ptr %t4328
  %r4329 = load i64, ptr %t4328
  %r4330 = icmp ne i64 %r4329, 0
  store i64 zeroinitializer, ptr %t4331
  br i1 %r4330, label %L4332, label %L4334
L4332:
  %r4335 = call i64 @rt_m_prefix()
  store i64 %r4335, ptr %t4336
  %r4337 = call i64 @rt_m_vec_freed()
  store i64 %r4337, ptr %t4338
  %r4339 = call i64 @rt_die()
  store i64 %r4339, ptr %t4340
  store i64 0, ptr %t4331
  br label %L4334
L4334:
  %r4341 = load i64, ptr %t4312
  store i64 %r4341, ptr %t4342
  %r4343 = load i64, ptr %t4342
  ret i64 %r4343
}
define i64 @rt_vec_drop_elem(i64 %a98,i64 %a99) {
entry:
  %t4344 = alloca i64
  %t4345 = alloca i64
  %t4347 = alloca i64
  %t4348 = alloca i64
  %t4353 = alloca i64
  %t4361 = alloca i64
  %t4364 = alloca i64
  %t4366 = alloca i64
  %t4367 = alloca i64
  %t4372 = alloca i64
  %t4380 = alloca i64
  %t4383 = alloca i64
  %t4385 = alloca i64
  %t4386 = alloca i64
  %t4391 = alloca i64
  %t4398 = alloca i64
  %t4401 = alloca i64
  %t4402 = alloca i64
  %t4407 = alloca i64
  %t4415 = alloca i64
  %t4417 = alloca i64
  %t4419 = alloca i64
  %t4410 = alloca i64
  %t4420 = alloca i64
  %t4423 = alloca i64
  %t4426 = alloca i64
  %t4429 = alloca i64
  %t4394 = alloca i64
  %t4375 = alloca i64
  %t4356 = alloca i64
  store i64 %a98, ptr %t4344
  store i64 %a99, ptr %t4345
  %r4346 = load i64, ptr %t4344
  store i64 %r4346, ptr %t4347
  store i64 3, ptr %t4348
  %r4349 = load i64, ptr %t4347
  %r4350 = load i64, ptr %t4348
  %r4351 = icmp eq i64 %r4349, %r4350
  %r4352 = zext i1 %r4351 to i64
  store i64 %r4352, ptr %t4353
  %r4354 = load i64, ptr %t4353
  %r4355 = icmp ne i64 %r4354, 0
  store i64 zeroinitializer, ptr %t4356
  br i1 %r4355, label %L4357, label %L4358
L4357:
  %r4360 = load i64, ptr %t4345
  store i64 %r4360, ptr %t4361
  %r4362 = load i64, ptr %t4361
  %r4363 = call i64 @rt_str_free(i64 %r4362)
  store i64 %r4363, ptr %t4364
  store i64 0, ptr %t4356
  br label %L4359
L4358:
  %r4365 = load i64, ptr %t4344
  store i64 %r4365, ptr %t4366
  store i64 1000000, ptr %t4367
  %r4368 = load i64, ptr %t4366
  %r4369 = load i64, ptr %t4367
  %r4370 = icmp sge i64 %r4368, %r4369
  %r4371 = zext i1 %r4370 to i64
  store i64 %r4371, ptr %t4372
  %r4373 = load i64, ptr %t4372
  %r4374 = icmp ne i64 %r4373, 0
  store i64 zeroinitializer, ptr %t4375
  br i1 %r4374, label %L4376, label %L4377
L4376:
  %r4379 = load i64, ptr %t4345
  store i64 %r4379, ptr %t4380
  %r4381 = load i64, ptr %t4380
  %r4382 = call i64 @rt_vec_free(i64 %r4381)
  store i64 %r4382, ptr %t4383
  store i64 0, ptr %t4375
  br label %L4378
L4377:
  %r4384 = load i64, ptr %t4344
  store i64 %r4384, ptr %t4385
  store i64 1000, ptr %t4386
  %r4387 = load i64, ptr %t4385
  %r4388 = load i64, ptr %t4386
  %r4389 = icmp sge i64 %r4387, %r4388
  %r4390 = zext i1 %r4389 to i64
  store i64 %r4390, ptr %t4391
  %r4392 = load i64, ptr %t4391
  %r4393 = icmp ne i64 %r4392, 0
  store i64 zeroinitializer, ptr %t4394
  br i1 %r4393, label %L4395, label %L4397
L4395:
  store i64 12, ptr %t4398
  %r4399 = load i64, ptr %t4398
  %r4400 = call i64 @rt_st(i64 %r4399)
  store i64 %r4400, ptr %t4401
  store i64 0, ptr %t4402
  %r4403 = load i64, ptr %t4401
  %r4404 = load i64, ptr %t4402
  %r4405 = icmp eq i64 %r4403, %r4404
  %r4406 = zext i1 %r4405 to i64
  store i64 %r4406, ptr %t4407
  %r4408 = load i64, ptr %t4407
  %r4409 = icmp ne i64 %r4408, 0
  store i64 zeroinitializer, ptr %t4410
  br i1 %r4409, label %L4411, label %L4413
L4411:
  %r4414 = call i64 @rt_m_prefix()
  store i64 %r4414, ptr %t4415
  %r4416 = call i64 @rt_m_drop_hook()
  store i64 %r4416, ptr %t4417
  %r4418 = call i64 @rt_die()
  store i64 %r4418, ptr %t4419
  store i64 0, ptr %t4410
  br label %L4413
L4413:
  store i64 12, ptr %t4420
  %r4421 = load i64, ptr %t4420
  %r4422 = call i64 @rt_st(i64 %r4421)
  store i64 %r4422, ptr %t4423
  %r4424 = load i64, ptr %t4423
  %r4425 = load i64, ptr %t4344
  store i64 %r4425, ptr %t4426
  %r4427 = load i64, ptr %t4426
  %r4428 = load i64, ptr %t4345
  store i64 %r4428, ptr %t4429
  %r4430 = load i64, ptr %t4429
  %r4431 = load i64, ptr %t4423
  %r4432 = load i64, ptr %t4426
  %r4433 = load i64, ptr %t4429
  call void @tr_call2v(i64 %r4431, i64 %r4432, i64 %r4433)
  store i64 0, ptr %t4394
  br label %L4397
L4397:
  %r4434 = load i64, ptr %t4394
  store i64 %r4434, ptr %t4375
  br label %L4378
L4378:
  %r4435 = load i64, ptr %t4375
  store i64 %r4435, ptr %t4356
  br label %L4359
L4359:
  %r4436 = load i64, ptr %t4356
  ret i64 %r4436
}
define i64 @rt_vec_copy_elem(i64 %a100,i64 %a101) {
entry:
  %t4437 = alloca i64
  %t4438 = alloca i64
  %t4440 = alloca i64
  %t4441 = alloca i64
  %t4446 = alloca i64
  %t4454 = alloca i64
  %t4457 = alloca i64
  %t4449 = alloca i64
  %t4461 = alloca i64
  %t4462 = alloca i64
  %t4467 = alloca i64
  %t4475 = alloca i64
  %t4478 = alloca i64
  %t4470 = alloca i64
  %t4482 = alloca i64
  %t4483 = alloca i64
  %t4488 = alloca i64
  %t4495 = alloca i64
  %t4498 = alloca i64
  %t4499 = alloca i64
  %t4504 = alloca i64
  %t4512 = alloca i64
  %t4514 = alloca i64
  %t4516 = alloca i64
  %t4507 = alloca i64
  %t4517 = alloca i64
  %t4520 = alloca i64
  %t4523 = alloca i64
  %t4526 = alloca i64
  %t4532 = alloca i64
  %t4491 = alloca i64
  %t4536 = alloca i64
  store i64 %a100, ptr %t4437
  store i64 %a101, ptr %t4438
  %r4439 = load i64, ptr %t4437
  store i64 %r4439, ptr %t4440
  store i64 3, ptr %t4441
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
  %r4453 = load i64, ptr %t4438
  store i64 %r4453, ptr %t4454
  %r4455 = load i64, ptr %t4454
  %r4456 = call i64 @rt_str_copy(i64 %r4455)
  store i64 %r4456, ptr %t4457
  %r4458 = load i64, ptr %t4457
  ret i64 %r4458
L4459:
  store i64 0, ptr %t4449
  br label %L4452
L4452:
  %r4460 = load i64, ptr %t4437
  store i64 %r4460, ptr %t4461
  store i64 1000000, ptr %t4462
  %r4463 = load i64, ptr %t4461
  %r4464 = load i64, ptr %t4462
  %r4465 = icmp sge i64 %r4463, %r4464
  %r4466 = zext i1 %r4465 to i64
  store i64 %r4466, ptr %t4467
  %r4468 = load i64, ptr %t4467
  %r4469 = icmp ne i64 %r4468, 0
  store i64 zeroinitializer, ptr %t4470
  br i1 %r4469, label %L4471, label %L4473
L4471:
  %r4474 = load i64, ptr %t4438
  store i64 %r4474, ptr %t4475
  %r4476 = load i64, ptr %t4475
  %r4477 = call i64 @rt_vec_copy(i64 %r4476)
  store i64 %r4477, ptr %t4478
  %r4479 = load i64, ptr %t4478
  ret i64 %r4479
L4480:
  store i64 0, ptr %t4470
  br label %L4473
L4473:
  %r4481 = load i64, ptr %t4437
  store i64 %r4481, ptr %t4482
  store i64 1000, ptr %t4483
  %r4484 = load i64, ptr %t4482
  %r4485 = load i64, ptr %t4483
  %r4486 = icmp sge i64 %r4484, %r4485
  %r4487 = zext i1 %r4486 to i64
  store i64 %r4487, ptr %t4488
  %r4489 = load i64, ptr %t4488
  %r4490 = icmp ne i64 %r4489, 0
  store i64 zeroinitializer, ptr %t4491
  br i1 %r4490, label %L4492, label %L4494
L4492:
  store i64 11, ptr %t4495
  %r4496 = load i64, ptr %t4495
  %r4497 = call i64 @rt_st(i64 %r4496)
  store i64 %r4497, ptr %t4498
  store i64 0, ptr %t4499
  %r4500 = load i64, ptr %t4498
  %r4501 = load i64, ptr %t4499
  %r4502 = icmp eq i64 %r4500, %r4501
  %r4503 = zext i1 %r4502 to i64
  store i64 %r4503, ptr %t4504
  %r4505 = load i64, ptr %t4504
  %r4506 = icmp ne i64 %r4505, 0
  store i64 zeroinitializer, ptr %t4507
  br i1 %r4506, label %L4508, label %L4510
L4508:
  %r4511 = call i64 @rt_m_prefix()
  store i64 %r4511, ptr %t4512
  %r4513 = call i64 @rt_m_copy_hook()
  store i64 %r4513, ptr %t4514
  %r4515 = call i64 @rt_die()
  store i64 %r4515, ptr %t4516
  store i64 0, ptr %t4507
  br label %L4510
L4510:
  store i64 11, ptr %t4517
  %r4518 = load i64, ptr %t4517
  %r4519 = call i64 @rt_st(i64 %r4518)
  store i64 %r4519, ptr %t4520
  %r4521 = load i64, ptr %t4520
  %r4522 = load i64, ptr %t4437
  store i64 %r4522, ptr %t4523
  %r4524 = load i64, ptr %t4523
  %r4525 = load i64, ptr %t4438
  store i64 %r4525, ptr %t4526
  %r4527 = load i64, ptr %t4526
  %r4528 = load i64, ptr %t4520
  %r4529 = load i64, ptr %t4523
  %r4530 = load i64, ptr %t4526
  %r4531 = call i64 @tr_call2(i64 %r4528, i64 %r4529, i64 %r4530)
  store i64 %r4531, ptr %t4532
  %r4533 = load i64, ptr %t4532
  ret i64 %r4533
L4534:
  store i64 0, ptr %t4491
  br label %L4494
L4494:
  %r4535 = load i64, ptr %t4438
  store i64 %r4535, ptr %t4536
  %r4537 = load i64, ptr %t4536
  ret i64 %r4537
}
define i64 @rt_vec_free(i64 %a102) {
entry:
  %t4538 = alloca i64
  %t4540 = alloca i64
  %t4541 = alloca i64
  %t4546 = alloca i64
  %t4553 = alloca i64
  %t4549 = alloca i64
  %t4557 = alloca i64
  %t4560 = alloca i64
  %t4562 = alloca i64
  %t4564 = alloca i64
  %t4567 = alloca i64
  %t4569 = alloca i64
  %t4571 = alloca i64
  %t4572 = alloca i64
  %t4576 = alloca i64
  %t4579 = alloca i64
  %t4581 = alloca i64
  %t4582 = alloca i64
  %t4584 = alloca i64
  %t4589 = alloca i64
  %t4591 = alloca i64
  %t4596 = alloca i64
  %t4600 = alloca i64
  %t4603 = alloca i64
  %t4606 = alloca i64
  %t4607 = alloca i64
  %t4611 = alloca i64
  %t4614 = alloca i64
  %t4616 = alloca i64
  %t4617 = alloca i64
  %t4621 = alloca i64
  %t4625 = alloca i64
  %t4628 = alloca i64
  %t4631 = alloca i64
  %t4632 = alloca i64
  %t4636 = alloca i64
  %t4639 = alloca i64
  %t4642 = alloca i64
  %t4644 = alloca i64
  %t4646 = alloca i64
  %t4647 = alloca i64
  %t4651 = alloca i64
  %t4654 = alloca i64
  %t4658 = alloca i64
  %t4659 = alloca i64
  %t4663 = alloca i64
  %t4665 = alloca i64
  %t4668 = alloca i64
  %t4670 = alloca i64
  %t4671 = alloca i64
  %t4675 = alloca i64
  %t4677 = alloca i64
  %t4680 = alloca i64
  %t4682 = alloca i64
  %t4684 = alloca i64
  %t4687 = alloca i64
  %t4688 = alloca i64
  %t4692 = alloca i64
  %t4695 = alloca i64
  %t4696 = alloca i64
  %t4699 = alloca i64
  %t4700 = alloca i64
  %t4704 = alloca i64
  %t4707 = alloca i64
  %t4708 = alloca i64
  %t4710 = alloca i64
  %t4713 = alloca i64
  %t4714 = alloca i64
  %t4718 = alloca i64
  %t4721 = alloca i64
  %t4722 = alloca i64
  store i64 %a102, ptr %t4538
  %r4539 = load i64, ptr %t4538
  store i64 %r4539, ptr %t4540
  store i64 -1, ptr %t4541
  %r4542 = load i64, ptr %t4540
  %r4543 = load i64, ptr %t4541
  %r4544 = icmp eq i64 %r4542, %r4543
  %r4545 = zext i1 %r4544 to i64
  store i64 %r4545, ptr %t4546
  %r4547 = load i64, ptr %t4546
  %r4548 = icmp ne i64 %r4547, 0
  store i64 zeroinitializer, ptr %t4549
  br i1 %r4548, label %L4550, label %L4552
L4550:
  store i64 0, ptr %t4553
  %r4554 = load i64, ptr %t4553
  ret i64 %r4554
L4555:
  store i64 0, ptr %t4549
  br label %L4552
L4552:
  %r4556 = load i64, ptr %t4538
  store i64 %r4556, ptr %t4557
  %r4558 = load i64, ptr %t4557
  %r4559 = call i64 @rt_vec_obj(i64 %r4558)
  store i64 %r4559, ptr %t4560
  %r4561 = load i64, ptr %t4560
  store i64 %r4561, ptr %t4562
  %r4563 = load i64, ptr %t4562
  store i64 %r4563, ptr %t4564
  %r4565 = load i64, ptr %t4564
  %r4566 = call i64 @rt_peek(i64 %r4565)
  store i64 %r4566, ptr %t4567
  %r4568 = load i64, ptr %t4567
  store i64 %r4568, ptr %t4569
  %r4570 = load i64, ptr %t4562
  store i64 %r4570, ptr %t4571
  store i64 24, ptr %t4572
  %r4573 = load i64, ptr %t4571
  %r4574 = load i64, ptr %t4572
  %r4575 = call i64 @rt_wadd(i64 %r4573, i64 %r4574, i64 7)
  store i64 %r4575, ptr %t4576
  %r4577 = load i64, ptr %t4576
  %r4578 = call i64 @rt_peek(i64 %r4577)
  store i64 %r4578, ptr %t4579
  %r4580 = load i64, ptr %t4579
  store i64 %r4580, ptr %t4581
  store i64 0, ptr %t4582
  %r4583 = load i64, ptr %t4582
  store i64 %r4583, ptr %t4584
  br label %L4585
L4585:
  %r4588 = load i64, ptr %t4584
  store i64 %r4588, ptr %t4589
  %r4590 = load i64, ptr %t4569
  store i64 %r4590, ptr %t4591
  %r4592 = load i64, ptr %t4589
  %r4593 = load i64, ptr %t4591
  %r4594 = icmp slt i64 %r4592, %r4593
  %r4595 = zext i1 %r4594 to i64
  store i64 %r4595, ptr %t4596
  %r4597 = load i64, ptr %t4596
  %r4598 = icmp ne i64 %r4597, 0
  br i1 %r4598, label %L4586, label %L4587
L4586:
  %r4599 = load i64, ptr %t4581
  store i64 %r4599, ptr %t4600
  %r4601 = load i64, ptr %t4600
  %r4602 = load i64, ptr %t4538
  store i64 %r4602, ptr %t4603
  %r4604 = load i64, ptr %t4603
  %r4605 = call i64 @rt_v_slot(i64 %r4604)
  store i64 %r4605, ptr %t4606
  store i64 16, ptr %t4607
  %r4608 = load i64, ptr %t4606
  %r4609 = load i64, ptr %t4607
  %r4610 = call i64 @rt_wadd(i64 %r4608, i64 %r4609, i64 7)
  store i64 %r4610, ptr %t4611
  %r4612 = load i64, ptr %t4611
  %r4613 = call i64 @rt_peek(i64 %r4612)
  store i64 %r4613, ptr %t4614
  %r4615 = load i64, ptr %t4584
  store i64 %r4615, ptr %t4616
  store i64 8, ptr %t4617
  %r4618 = load i64, ptr %t4616
  %r4619 = load i64, ptr %t4617
  %r4620 = call i64 @rt_wmul(i64 %r4618, i64 %r4619, i64 7)
  store i64 %r4620, ptr %t4621
  %r4622 = load i64, ptr %t4614
  %r4623 = load i64, ptr %t4621
  %r4624 = call i64 @rt_wadd(i64 %r4622, i64 %r4623, i64 7)
  store i64 %r4624, ptr %t4625
  %r4626 = load i64, ptr %t4625
  %r4627 = call i64 @rt_peek(i64 %r4626)
  store i64 %r4627, ptr %t4628
  %r4629 = load i64, ptr %t4628
  %r4630 = call i64 @rt_vec_drop_elem(i64 %r4601,i64 %r4629)
  store i64 %r4630, ptr %t4631
  store i64 1, ptr %t4632
  %r4633 = load i64, ptr %t4584
  %r4634 = load i64, ptr %t4632
  %r4635 = call i64 @rt_wadd(i64 %r4633, i64 %r4634, i64 7)
  store i64 %r4635, ptr %t4636
  %r4637 = load i64, ptr %t4636
  store i64 %r4637, ptr %t4584
  br label %L4585
L4587:
  %r4638 = load i64, ptr %t4538
  store i64 %r4638, ptr %t4639
  %r4640 = load i64, ptr %t4639
  %r4641 = call i64 @rt_v_slot(i64 %r4640)
  store i64 %r4641, ptr %t4642
  %r4643 = load i64, ptr %t4642
  store i64 %r4643, ptr %t4644
  %r4645 = load i64, ptr %t4644
  store i64 %r4645, ptr %t4646
  store i64 16, ptr %t4647
  %r4648 = load i64, ptr %t4646
  %r4649 = load i64, ptr %t4647
  %r4650 = call i64 @rt_wadd(i64 %r4648, i64 %r4649, i64 7)
  store i64 %r4650, ptr %t4651
  %r4652 = load i64, ptr %t4651
  %r4653 = call i64 @rt_peek(i64 %r4652)
  store i64 %r4653, ptr %t4654
  %r4655 = load i64, ptr %t4654
  %r4656 = load i64, ptr %t4654
  call void @free(i64 %r4656)
  %r4657 = load i64, ptr %t4644
  store i64 %r4657, ptr %t4658
  store i64 16, ptr %t4659
  %r4660 = load i64, ptr %t4658
  %r4661 = load i64, ptr %t4659
  %r4662 = call i64 @rt_wadd(i64 %r4660, i64 %r4661, i64 7)
  store i64 %r4662, ptr %t4663
  %r4664 = load i64, ptr %t4663
  store i64 0, ptr %t4665
  %r4666 = load i64, ptr %t4665
  %r4667 = call i64 @rt_poke(i64 %r4664,i64 %r4666)
  store i64 %r4667, ptr %t4668
  %r4669 = load i64, ptr %t4644
  store i64 %r4669, ptr %t4670
  store i64 8, ptr %t4671
  %r4672 = load i64, ptr %t4670
  %r4673 = load i64, ptr %t4671
  %r4674 = call i64 @rt_wadd(i64 %r4672, i64 %r4673, i64 7)
  store i64 %r4674, ptr %t4675
  %r4676 = load i64, ptr %t4675
  store i64 -1, ptr %t4677
  %r4678 = load i64, ptr %t4677
  %r4679 = call i64 @rt_poke(i64 %r4676,i64 %r4678)
  store i64 %r4679, ptr %t4680
  %r4681 = load i64, ptr %t4644
  store i64 %r4681, ptr %t4682
  %r4683 = load i64, ptr %t4682
  store i64 8, ptr %t4684
  %r4685 = load i64, ptr %t4684
  %r4686 = call i64 @rt_st(i64 %r4685)
  store i64 %r4686, ptr %t4687
  store i64 1, ptr %t4688
  %r4689 = load i64, ptr %t4687
  %r4690 = load i64, ptr %t4688
  %r4691 = call i64 @rt_wsub(i64 %r4689, i64 %r4690, i64 7)
  store i64 %r4691, ptr %t4692
  %r4693 = load i64, ptr %t4692
  %r4694 = call i64 @rt_poke(i64 %r4683,i64 %r4693)
  store i64 %r4694, ptr %t4695
  store i64 8, ptr %t4696
  %r4697 = load i64, ptr %t4696
  %r4698 = load i64, ptr %t4538
  store i64 %r4698, ptr %t4699
  store i64 1, ptr %t4700
  %r4701 = load i64, ptr %t4699
  %r4702 = load i64, ptr %t4700
  %r4703 = call i64 @rt_wadd(i64 %r4701, i64 %r4702, i64 7)
  store i64 %r4703, ptr %t4704
  %r4705 = load i64, ptr %t4704
  %r4706 = call i64 @rt_set_st(i64 %r4697,i64 %r4705)
  store i64 %r4706, ptr %t4707
  store i64 9, ptr %t4708
  %r4709 = load i64, ptr %t4708
  store i64 9, ptr %t4710
  %r4711 = load i64, ptr %t4710
  %r4712 = call i64 @rt_st(i64 %r4711)
  store i64 %r4712, ptr %t4713
  store i64 1, ptr %t4714
  %r4715 = load i64, ptr %t4713
  %r4716 = load i64, ptr %t4714
  %r4717 = call i64 @rt_wsub(i64 %r4715, i64 %r4716, i64 7)
  store i64 %r4717, ptr %t4718
  %r4719 = load i64, ptr %t4718
  %r4720 = call i64 @rt_set_st(i64 %r4709,i64 %r4719)
  store i64 %r4720, ptr %t4721
  store i64 0, ptr %t4722
  %r4723 = load i64, ptr %t4722
  ret i64 %r4723
}
define i64 @rt_vec_len(i64 %a103) {
entry:
  %t4724 = alloca i64
  %t4726 = alloca i64
  %t4729 = alloca i64
  %t4732 = alloca i64
  store i64 %a103, ptr %t4724
  %r4725 = load i64, ptr %t4724
  store i64 %r4725, ptr %t4726
  %r4727 = load i64, ptr %t4726
  %r4728 = call i64 @rt_vec_obj(i64 %r4727)
  store i64 %r4728, ptr %t4729
  %r4730 = load i64, ptr %t4729
  %r4731 = call i64 @rt_peek(i64 %r4730)
  store i64 %r4731, ptr %t4732
  %r4733 = load i64, ptr %t4732
  ret i64 %r4733
}
define i64 @rt_vec_push(i64 %a104,i64 %a105) {
entry:
  %t4734 = alloca i64
  %t4735 = alloca i64
  %t4737 = alloca i64
  %t4740 = alloca i64
  %t4742 = alloca i64
  %t4744 = alloca i64
  %t4747 = alloca i64
  %t4749 = alloca i64
  %t4751 = alloca i64
  %t4752 = alloca i64
  %t4756 = alloca i64
  %t4758 = alloca i64
  %t4759 = alloca i64
  %t4763 = alloca i64
  %t4766 = alloca i64
  %t4771 = alloca i64
  %t4779 = alloca i64
  %t4780 = alloca i64
  %t4784 = alloca i64
  %t4787 = alloca i64
  %t4790 = alloca i64
  %t4791 = alloca i64
  %t4795 = alloca i64
  %t4797 = alloca i64
  %t4800 = alloca i64
  %t4802 = alloca i64
  %t4804 = alloca i64
  %t4806 = alloca i64
  %t4807 = alloca i64
  %t4811 = alloca i64
  %t4816 = alloca i64
  %t4824 = alloca i64
  %t4819 = alloca i64
  %t4826 = alloca i64
  %t4827 = alloca i64
  %t4831 = alloca i64
  %t4834 = alloca i64
  %t4835 = alloca i64
  %t4839 = alloca i64
  %t4842 = alloca i64
  %t4845 = alloca i64
  %t4846 = alloca i64
  %t4850 = alloca i64
  %t4853 = alloca i64
  %t4856 = alloca i64
  %t4858 = alloca i64
  %t4859 = alloca i64
  %t4863 = alloca i64
  %t4866 = alloca i64
  %t4869 = alloca i64
  %t4774 = alloca i64
  %t4871 = alloca i64
  %t4872 = alloca i64
  %t4876 = alloca i64
  %t4879 = alloca i64
  %t4881 = alloca i64
  %t4882 = alloca i64
  %t4886 = alloca i64
  %t4890 = alloca i64
  %t4893 = alloca i64
  %t4896 = alloca i64
  %t4898 = alloca i64
  %t4901 = alloca i64
  %t4902 = alloca i64
  %t4906 = alloca i64
  %t4909 = alloca i64
  %t4910 = alloca i64
  store i64 %a104, ptr %t4734
  store i64 %a105, ptr %t4735
  %r4736 = load i64, ptr %t4734
  store i64 %r4736, ptr %t4737
  %r4738 = load i64, ptr %t4737
  %r4739 = call i64 @rt_vec_obj(i64 %r4738)
  store i64 %r4739, ptr %t4740
  %r4741 = load i64, ptr %t4740
  store i64 %r4741, ptr %t4742
  %r4743 = load i64, ptr %t4742
  store i64 %r4743, ptr %t4744
  %r4745 = load i64, ptr %t4744
  %r4746 = call i64 @rt_peek(i64 %r4745)
  store i64 %r4746, ptr %t4747
  %r4748 = load i64, ptr %t4747
  store i64 %r4748, ptr %t4749
  %r4750 = load i64, ptr %t4749
  store i64 %r4750, ptr %t4751
  store i64 1, ptr %t4752
  %r4753 = load i64, ptr %t4751
  %r4754 = load i64, ptr %t4752
  %r4755 = call i64 @rt_wadd(i64 %r4753, i64 %r4754, i64 7)
  store i64 %r4755, ptr %t4756
  %r4757 = load i64, ptr %t4742
  store i64 %r4757, ptr %t4758
  store i64 8, ptr %t4759
  %r4760 = load i64, ptr %t4758
  %r4761 = load i64, ptr %t4759
  %r4762 = call i64 @rt_wadd(i64 %r4760, i64 %r4761, i64 7)
  store i64 %r4762, ptr %t4763
  %r4764 = load i64, ptr %t4763
  %r4765 = call i64 @rt_peek(i64 %r4764)
  store i64 %r4765, ptr %t4766
  %r4767 = load i64, ptr %t4756
  %r4768 = load i64, ptr %t4766
  %r4769 = icmp sgt i64 %r4767, %r4768
  %r4770 = zext i1 %r4769 to i64
  store i64 %r4770, ptr %t4771
  %r4772 = load i64, ptr %t4771
  %r4773 = icmp ne i64 %r4772, 0
  store i64 zeroinitializer, ptr %t4774
  br i1 %r4773, label %L4775, label %L4777
L4775:
  %r4778 = load i64, ptr %t4742
  store i64 %r4778, ptr %t4779
  store i64 8, ptr %t4780
  %r4781 = load i64, ptr %t4779
  %r4782 = load i64, ptr %t4780
  %r4783 = call i64 @rt_wadd(i64 %r4781, i64 %r4782, i64 7)
  store i64 %r4783, ptr %t4784
  %r4785 = load i64, ptr %t4784
  %r4786 = call i64 @rt_peek(i64 %r4785)
  store i64 %r4786, ptr %t4787
  %r4788 = load i64, ptr %t4787
  %r4789 = load i64, ptr %t4749
  store i64 %r4789, ptr %t4790
  store i64 1, ptr %t4791
  %r4792 = load i64, ptr %t4790
  %r4793 = load i64, ptr %t4791
  %r4794 = call i64 @rt_wadd(i64 %r4792, i64 %r4793, i64 7)
  store i64 %r4794, ptr %t4795
  %r4796 = load i64, ptr %t4795
  store i64 8, ptr %t4797
  %r4798 = load i64, ptr %t4797
  %r4799 = call i64 @rt_grown_cap(i64 %r4788,i64 %r4796,i64 %r4798)
  store i64 %r4799, ptr %t4800
  %r4801 = load i64, ptr %t4800
  store i64 %r4801, ptr %t4802
  %r4803 = load i64, ptr %t4802
  store i64 %r4803, ptr %t4804
  %r4805 = call i64 @rt_max_word()
  store i64 %r4805, ptr %t4806
  store i64 8, ptr %t4807
  %r4808 = load i64, ptr %t4806
  %r4809 = load i64, ptr %t4807
  %r4810 = call i64 @rt_wquotient(i64 %r4808, i64 %r4809, i64 7)
  store i64 %r4810, ptr %t4811
  %r4812 = load i64, ptr %t4804
  %r4813 = load i64, ptr %t4811
  %r4814 = icmp sgt i64 %r4812, %r4813
  %r4815 = zext i1 %r4814 to i64
  store i64 %r4815, ptr %t4816
  %r4817 = load i64, ptr %t4816
  %r4818 = icmp ne i64 %r4817, 0
  store i64 zeroinitializer, ptr %t4819
  br i1 %r4818, label %L4820, label %L4822
L4820:
  %r4823 = call i64 @rt_sv_fail()
  store i64 %r4823, ptr %t4824
  store i64 0, ptr %t4819
  br label %L4822
L4822:
  %r4825 = load i64, ptr %t4742
  store i64 %r4825, ptr %t4826
  store i64 16, ptr %t4827
  %r4828 = load i64, ptr %t4826
  %r4829 = load i64, ptr %t4827
  %r4830 = call i64 @rt_wadd(i64 %r4828, i64 %r4829, i64 7)
  store i64 %r4830, ptr %t4831
  %r4832 = load i64, ptr %t4831
  %r4833 = load i64, ptr %t4742
  store i64 %r4833, ptr %t4834
  store i64 16, ptr %t4835
  %r4836 = load i64, ptr %t4834
  %r4837 = load i64, ptr %t4835
  %r4838 = call i64 @rt_wadd(i64 %r4836, i64 %r4837, i64 7)
  store i64 %r4838, ptr %t4839
  %r4840 = load i64, ptr %t4839
  %r4841 = call i64 @rt_peek(i64 %r4840)
  store i64 %r4841, ptr %t4842
  %r4843 = load i64, ptr %t4842
  %r4844 = load i64, ptr %t4802
  store i64 %r4844, ptr %t4845
  store i64 8, ptr %t4846
  %r4847 = load i64, ptr %t4845
  %r4848 = load i64, ptr %t4846
  %r4849 = call i64 @rt_wmul(i64 %r4847, i64 %r4848, i64 7)
  store i64 %r4849, ptr %t4850
  %r4851 = load i64, ptr %t4850
  %r4852 = call i64 @rt_resize(i64 %r4843,i64 %r4851)
  store i64 %r4852, ptr %t4853
  %r4854 = load i64, ptr %t4853
  %r4855 = call i64 @rt_poke(i64 %r4832,i64 %r4854)
  store i64 %r4855, ptr %t4856
  %r4857 = load i64, ptr %t4742
  store i64 %r4857, ptr %t4858
  store i64 8, ptr %t4859
  %r4860 = load i64, ptr %t4858
  %r4861 = load i64, ptr %t4859
  %r4862 = call i64 @rt_wadd(i64 %r4860, i64 %r4861, i64 7)
  store i64 %r4862, ptr %t4863
  %r4864 = load i64, ptr %t4863
  %r4865 = load i64, ptr %t4802
  store i64 %r4865, ptr %t4866
  %r4867 = load i64, ptr %t4866
  %r4868 = call i64 @rt_poke(i64 %r4864,i64 %r4867)
  store i64 %r4868, ptr %t4869
  store i64 0, ptr %t4774
  br label %L4777
L4777:
  %r4870 = load i64, ptr %t4742
  store i64 %r4870, ptr %t4871
  store i64 16, ptr %t4872
  %r4873 = load i64, ptr %t4871
  %r4874 = load i64, ptr %t4872
  %r4875 = call i64 @rt_wadd(i64 %r4873, i64 %r4874, i64 7)
  store i64 %r4875, ptr %t4876
  %r4877 = load i64, ptr %t4876
  %r4878 = call i64 @rt_peek(i64 %r4877)
  store i64 %r4878, ptr %t4879
  %r4880 = load i64, ptr %t4749
  store i64 %r4880, ptr %t4881
  store i64 8, ptr %t4882
  %r4883 = load i64, ptr %t4881
  %r4884 = load i64, ptr %t4882
  %r4885 = call i64 @rt_wmul(i64 %r4883, i64 %r4884, i64 7)
  store i64 %r4885, ptr %t4886
  %r4887 = load i64, ptr %t4879
  %r4888 = load i64, ptr %t4886
  %r4889 = call i64 @rt_wadd(i64 %r4887, i64 %r4888, i64 7)
  store i64 %r4889, ptr %t4890
  %r4891 = load i64, ptr %t4890
  %r4892 = load i64, ptr %t4735
  store i64 %r4892, ptr %t4893
  %r4894 = load i64, ptr %t4893
  %r4895 = call i64 @rt_poke(i64 %r4891,i64 %r4894)
  store i64 %r4895, ptr %t4896
  %r4897 = load i64, ptr %t4742
  store i64 %r4897, ptr %t4898
  %r4899 = load i64, ptr %t4898
  %r4900 = load i64, ptr %t4749
  store i64 %r4900, ptr %t4901
  store i64 1, ptr %t4902
  %r4903 = load i64, ptr %t4901
  %r4904 = load i64, ptr %t4902
  %r4905 = call i64 @rt_wadd(i64 %r4903, i64 %r4904, i64 7)
  store i64 %r4905, ptr %t4906
  %r4907 = load i64, ptr %t4906
  %r4908 = call i64 @rt_poke(i64 %r4899,i64 %r4907)
  store i64 %r4908, ptr %t4909
  store i64 0, ptr %t4910
  %r4911 = load i64, ptr %t4910
  ret i64 %r4911
}
define i64 @rt_oob(i64 %a106) {
entry:
  %t4912 = alloca i64
  %t4914 = alloca i64
  %t4916 = alloca i64
  %t4918 = alloca i64
  %t4921 = alloca i64
  %t4923 = alloca i64
  store i64 %a106, ptr %t4912
  %r4913 = call i64 @rt_m_prefix()
  store i64 %r4913, ptr %t4914
  %r4915 = call i64 @rt_m_oob()
  store i64 %r4915, ptr %t4916
  %r4917 = load i64, ptr %t4912
  store i64 %r4917, ptr %t4918
  %r4919 = load i64, ptr %t4918
  %r4920 = call i64 @rt_err_int(i64 %r4919)
  store i64 %r4920, ptr %t4921
  %r4922 = call i64 @rt_die()
  store i64 %r4922, ptr %t4923
  %r4924 = load i64, ptr %t4923
  ret i64 %r4924
}
define i64 @rt_vec_get(i64 %a107,i64 %a108) {
entry:
  %t4925 = alloca i64
  %t4926 = alloca i64
  %t4928 = alloca i64
  %t4931 = alloca i64
  %t4933 = alloca i64
  %t4935 = alloca i64
  %t4936 = alloca i64
  %t4941 = alloca i64
  %t4943 = alloca i64
  %t4949 = alloca i64
  %t4951 = alloca i64
  %t4954 = alloca i64
  %t4959 = alloca i64
  %t4968 = alloca i64
  %t4971 = alloca i64
  %t4974 = alloca i64
  %t4963 = alloca i64
  %t4976 = alloca i64
  %t4977 = alloca i64
  %t4981 = alloca i64
  %t4984 = alloca i64
  %t4986 = alloca i64
  %t4987 = alloca i64
  %t4991 = alloca i64
  %t4995 = alloca i64
  %t4998 = alloca i64
  store i64 %a107, ptr %t4925
  store i64 %a108, ptr %t4926
  %r4927 = load i64, ptr %t4925
  store i64 %r4927, ptr %t4928
  %r4929 = load i64, ptr %t4928
  %r4930 = call i64 @rt_vec_obj(i64 %r4929)
  store i64 %r4930, ptr %t4931
  %r4932 = load i64, ptr %t4931
  store i64 %r4932, ptr %t4933
  %r4934 = load i64, ptr %t4926
  store i64 %r4934, ptr %t4935
  store i64 0, ptr %t4936
  %r4937 = load i64, ptr %t4935
  %r4938 = load i64, ptr %t4936
  %r4939 = icmp slt i64 %r4937, %r4938
  %r4940 = zext i1 %r4939 to i64
  store i64 %r4940, ptr %t4941
  %r4942 = load i64, ptr %t4941
  store i64 %r4942, ptr %t4943
  %r4944 = load i64, ptr %t4943
  %r4945 = icmp ne i64 %r4944, 0
  br i1 %r4945, label %L4947, label %L4946
L4946:
  %r4948 = load i64, ptr %t4926
  store i64 %r4948, ptr %t4949
  %r4950 = load i64, ptr %t4933
  store i64 %r4950, ptr %t4951
  %r4952 = load i64, ptr %t4951
  %r4953 = call i64 @rt_peek(i64 %r4952)
  store i64 %r4953, ptr %t4954
  %r4955 = load i64, ptr %t4949
  %r4956 = load i64, ptr %t4954
  %r4957 = icmp sge i64 %r4955, %r4956
  %r4958 = zext i1 %r4957 to i64
  store i64 %r4958, ptr %t4959
  %r4960 = load i64, ptr %t4959
  store i64 %r4960, ptr %t4943
  br label %L4947
L4947:
  %r4961 = load i64, ptr %t4943
  %r4962 = icmp ne i64 %r4961, 0
  store i64 zeroinitializer, ptr %t4963
  br i1 %r4962, label %L4964, label %L4966
L4964:
  %r4967 = load i64, ptr %t4933
  store i64 %r4967, ptr %t4968
  %r4969 = load i64, ptr %t4968
  %r4970 = call i64 @rt_peek(i64 %r4969)
  store i64 %r4970, ptr %t4971
  %r4972 = load i64, ptr %t4971
  %r4973 = call i64 @rt_oob(i64 %r4972)
  store i64 %r4973, ptr %t4974
  store i64 0, ptr %t4963
  br label %L4966
L4966:
  %r4975 = load i64, ptr %t4933
  store i64 %r4975, ptr %t4976
  store i64 16, ptr %t4977
  %r4978 = load i64, ptr %t4976
  %r4979 = load i64, ptr %t4977
  %r4980 = call i64 @rt_wadd(i64 %r4978, i64 %r4979, i64 7)
  store i64 %r4980, ptr %t4981
  %r4982 = load i64, ptr %t4981
  %r4983 = call i64 @rt_peek(i64 %r4982)
  store i64 %r4983, ptr %t4984
  %r4985 = load i64, ptr %t4926
  store i64 %r4985, ptr %t4986
  store i64 8, ptr %t4987
  %r4988 = load i64, ptr %t4986
  %r4989 = load i64, ptr %t4987
  %r4990 = call i64 @rt_wmul(i64 %r4988, i64 %r4989, i64 7)
  store i64 %r4990, ptr %t4991
  %r4992 = load i64, ptr %t4984
  %r4993 = load i64, ptr %t4991
  %r4994 = call i64 @rt_wadd(i64 %r4992, i64 %r4993, i64 7)
  store i64 %r4994, ptr %t4995
  %r4996 = load i64, ptr %t4995
  %r4997 = call i64 @rt_peek(i64 %r4996)
  store i64 %r4997, ptr %t4998
  %r4999 = load i64, ptr %t4998
  ret i64 %r4999
}
define i64 @rt_vec_set(i64 %a109,i64 %a110,i64 %a111) {
entry:
  %t5000 = alloca i64
  %t5001 = alloca i64
  %t5002 = alloca i64
  %t5004 = alloca i64
  %t5007 = alloca i64
  %t5009 = alloca i64
  %t5011 = alloca i64
  %t5012 = alloca i64
  %t5017 = alloca i64
  %t5019 = alloca i64
  %t5025 = alloca i64
  %t5027 = alloca i64
  %t5030 = alloca i64
  %t5035 = alloca i64
  %t5044 = alloca i64
  %t5047 = alloca i64
  %t5050 = alloca i64
  %t5039 = alloca i64
  %t5052 = alloca i64
  %t5053 = alloca i64
  %t5057 = alloca i64
  %t5060 = alloca i64
  %t5062 = alloca i64
  %t5063 = alloca i64
  %t5067 = alloca i64
  %t5071 = alloca i64
  %t5074 = alloca i64
  %t5077 = alloca i64
  %t5078 = alloca i64
  store i64 %a109, ptr %t5000
  store i64 %a110, ptr %t5001
  store i64 %a111, ptr %t5002
  %r5003 = load i64, ptr %t5000
  store i64 %r5003, ptr %t5004
  %r5005 = load i64, ptr %t5004
  %r5006 = call i64 @rt_vec_obj(i64 %r5005)
  store i64 %r5006, ptr %t5007
  %r5008 = load i64, ptr %t5007
  store i64 %r5008, ptr %t5009
  %r5010 = load i64, ptr %t5001
  store i64 %r5010, ptr %t5011
  store i64 0, ptr %t5012
  %r5013 = load i64, ptr %t5011
  %r5014 = load i64, ptr %t5012
  %r5015 = icmp slt i64 %r5013, %r5014
  %r5016 = zext i1 %r5015 to i64
  store i64 %r5016, ptr %t5017
  %r5018 = load i64, ptr %t5017
  store i64 %r5018, ptr %t5019
  %r5020 = load i64, ptr %t5019
  %r5021 = icmp ne i64 %r5020, 0
  br i1 %r5021, label %L5023, label %L5022
L5022:
  %r5024 = load i64, ptr %t5001
  store i64 %r5024, ptr %t5025
  %r5026 = load i64, ptr %t5009
  store i64 %r5026, ptr %t5027
  %r5028 = load i64, ptr %t5027
  %r5029 = call i64 @rt_peek(i64 %r5028)
  store i64 %r5029, ptr %t5030
  %r5031 = load i64, ptr %t5025
  %r5032 = load i64, ptr %t5030
  %r5033 = icmp sge i64 %r5031, %r5032
  %r5034 = zext i1 %r5033 to i64
  store i64 %r5034, ptr %t5035
  %r5036 = load i64, ptr %t5035
  store i64 %r5036, ptr %t5019
  br label %L5023
L5023:
  %r5037 = load i64, ptr %t5019
  %r5038 = icmp ne i64 %r5037, 0
  store i64 zeroinitializer, ptr %t5039
  br i1 %r5038, label %L5040, label %L5042
L5040:
  %r5043 = load i64, ptr %t5009
  store i64 %r5043, ptr %t5044
  %r5045 = load i64, ptr %t5044
  %r5046 = call i64 @rt_peek(i64 %r5045)
  store i64 %r5046, ptr %t5047
  %r5048 = load i64, ptr %t5047
  %r5049 = call i64 @rt_oob(i64 %r5048)
  store i64 %r5049, ptr %t5050
  store i64 0, ptr %t5039
  br label %L5042
L5042:
  %r5051 = load i64, ptr %t5009
  store i64 %r5051, ptr %t5052
  store i64 16, ptr %t5053
  %r5054 = load i64, ptr %t5052
  %r5055 = load i64, ptr %t5053
  %r5056 = call i64 @rt_wadd(i64 %r5054, i64 %r5055, i64 7)
  store i64 %r5056, ptr %t5057
  %r5058 = load i64, ptr %t5057
  %r5059 = call i64 @rt_peek(i64 %r5058)
  store i64 %r5059, ptr %t5060
  %r5061 = load i64, ptr %t5001
  store i64 %r5061, ptr %t5062
  store i64 8, ptr %t5063
  %r5064 = load i64, ptr %t5062
  %r5065 = load i64, ptr %t5063
  %r5066 = call i64 @rt_wmul(i64 %r5064, i64 %r5065, i64 7)
  store i64 %r5066, ptr %t5067
  %r5068 = load i64, ptr %t5060
  %r5069 = load i64, ptr %t5067
  %r5070 = call i64 @rt_wadd(i64 %r5068, i64 %r5069, i64 7)
  store i64 %r5070, ptr %t5071
  %r5072 = load i64, ptr %t5071
  %r5073 = load i64, ptr %t5002
  store i64 %r5073, ptr %t5074
  %r5075 = load i64, ptr %t5074
  %r5076 = call i64 @rt_poke(i64 %r5072,i64 %r5075)
  store i64 %r5076, ptr %t5077
  store i64 0, ptr %t5078
  %r5079 = load i64, ptr %t5078
  ret i64 %r5079
}
define i64 @rt_vec_pushk(i64 %a112,i64 %a113,i64 %a114) {
entry:
  %t5080 = alloca i64
  %t5081 = alloca i64
  %t5082 = alloca i64
  %t5084 = alloca i64
  %t5087 = alloca i64
  %t5088 = alloca i64
  %t5092 = alloca i64
  %t5095 = alloca i64
  %t5098 = alloca i64
  %t5100 = alloca i64
  %t5103 = alloca i64
  %t5106 = alloca i64
  store i64 %a112, ptr %t5080
  store i64 %a113, ptr %t5081
  store i64 %a114, ptr %t5082
  %r5083 = load i64, ptr %t5080
  store i64 %r5083, ptr %t5084
  %r5085 = load i64, ptr %t5084
  %r5086 = call i64 @rt_vec_obj(i64 %r5085)
  store i64 %r5086, ptr %t5087
  store i64 24, ptr %t5088
  %r5089 = load i64, ptr %t5087
  %r5090 = load i64, ptr %t5088
  %r5091 = call i64 @rt_wadd(i64 %r5089, i64 %r5090, i64 7)
  store i64 %r5091, ptr %t5092
  %r5093 = load i64, ptr %t5092
  %r5094 = load i64, ptr %t5082
  store i64 %r5094, ptr %t5095
  %r5096 = load i64, ptr %t5095
  %r5097 = call i64 @rt_poke(i64 %r5093,i64 %r5096)
  store i64 %r5097, ptr %t5098
  %r5099 = load i64, ptr %t5080
  store i64 %r5099, ptr %t5100
  %r5101 = load i64, ptr %t5100
  %r5102 = load i64, ptr %t5081
  store i64 %r5102, ptr %t5103
  %r5104 = load i64, ptr %t5103
  %r5105 = call i64 @rt_vec_push(i64 %r5101,i64 %r5104)
  store i64 %r5105, ptr %t5106
  %r5107 = load i64, ptr %t5106
  ret i64 %r5107
}
define i64 @rt_vec_set_own(i64 %a115,i64 %a116,i64 %a117,i64 %a118) {
entry:
  %t5108 = alloca i64
  %t5109 = alloca i64
  %t5110 = alloca i64
  %t5111 = alloca i64
  %t5113 = alloca i64
  %t5116 = alloca i64
  %t5118 = alloca i64
  %t5120 = alloca i64
  %t5121 = alloca i64
  %t5126 = alloca i64
  %t5128 = alloca i64
  %t5134 = alloca i64
  %t5136 = alloca i64
  %t5139 = alloca i64
  %t5144 = alloca i64
  %t5153 = alloca i64
  %t5156 = alloca i64
  %t5159 = alloca i64
  %t5148 = alloca i64
  %t5161 = alloca i64
  %t5162 = alloca i64
  %t5166 = alloca i64
  %t5169 = alloca i64
  %t5172 = alloca i64
  %t5174 = alloca i64
  %t5175 = alloca i64
  %t5179 = alloca i64
  %t5182 = alloca i64
  %t5184 = alloca i64
  %t5185 = alloca i64
  %t5189 = alloca i64
  %t5193 = alloca i64
  %t5195 = alloca i64
  %t5197 = alloca i64
  %t5200 = alloca i64
  %t5202 = alloca i64
  %t5204 = alloca i64
  %t5207 = alloca i64
  %t5210 = alloca i64
  %t5212 = alloca i64
  %t5215 = alloca i64
  %t5218 = alloca i64
  %t5219 = alloca i64
  store i64 %a115, ptr %t5108
  store i64 %a116, ptr %t5109
  store i64 %a117, ptr %t5110
  store i64 %a118, ptr %t5111
  %r5112 = load i64, ptr %t5108
  store i64 %r5112, ptr %t5113
  %r5114 = load i64, ptr %t5113
  %r5115 = call i64 @rt_vec_obj(i64 %r5114)
  store i64 %r5115, ptr %t5116
  %r5117 = load i64, ptr %t5116
  store i64 %r5117, ptr %t5118
  %r5119 = load i64, ptr %t5109
  store i64 %r5119, ptr %t5120
  store i64 0, ptr %t5121
  %r5122 = load i64, ptr %t5120
  %r5123 = load i64, ptr %t5121
  %r5124 = icmp slt i64 %r5122, %r5123
  %r5125 = zext i1 %r5124 to i64
  store i64 %r5125, ptr %t5126
  %r5127 = load i64, ptr %t5126
  store i64 %r5127, ptr %t5128
  %r5129 = load i64, ptr %t5128
  %r5130 = icmp ne i64 %r5129, 0
  br i1 %r5130, label %L5132, label %L5131
L5131:
  %r5133 = load i64, ptr %t5109
  store i64 %r5133, ptr %t5134
  %r5135 = load i64, ptr %t5118
  store i64 %r5135, ptr %t5136
  %r5137 = load i64, ptr %t5136
  %r5138 = call i64 @rt_peek(i64 %r5137)
  store i64 %r5138, ptr %t5139
  %r5140 = load i64, ptr %t5134
  %r5141 = load i64, ptr %t5139
  %r5142 = icmp sge i64 %r5140, %r5141
  %r5143 = zext i1 %r5142 to i64
  store i64 %r5143, ptr %t5144
  %r5145 = load i64, ptr %t5144
  store i64 %r5145, ptr %t5128
  br label %L5132
L5132:
  %r5146 = load i64, ptr %t5128
  %r5147 = icmp ne i64 %r5146, 0
  store i64 zeroinitializer, ptr %t5148
  br i1 %r5147, label %L5149, label %L5151
L5149:
  %r5152 = load i64, ptr %t5118
  store i64 %r5152, ptr %t5153
  %r5154 = load i64, ptr %t5153
  %r5155 = call i64 @rt_peek(i64 %r5154)
  store i64 %r5155, ptr %t5156
  %r5157 = load i64, ptr %t5156
  %r5158 = call i64 @rt_oob(i64 %r5157)
  store i64 %r5158, ptr %t5159
  store i64 0, ptr %t5148
  br label %L5151
L5151:
  %r5160 = load i64, ptr %t5118
  store i64 %r5160, ptr %t5161
  store i64 24, ptr %t5162
  %r5163 = load i64, ptr %t5161
  %r5164 = load i64, ptr %t5162
  %r5165 = call i64 @rt_wadd(i64 %r5163, i64 %r5164, i64 7)
  store i64 %r5165, ptr %t5166
  %r5167 = load i64, ptr %t5166
  %r5168 = load i64, ptr %t5111
  store i64 %r5168, ptr %t5169
  %r5170 = load i64, ptr %t5169
  %r5171 = call i64 @rt_poke(i64 %r5167,i64 %r5170)
  store i64 %r5171, ptr %t5172
  %r5173 = load i64, ptr %t5118
  store i64 %r5173, ptr %t5174
  store i64 16, ptr %t5175
  %r5176 = load i64, ptr %t5174
  %r5177 = load i64, ptr %t5175
  %r5178 = call i64 @rt_wadd(i64 %r5176, i64 %r5177, i64 7)
  store i64 %r5178, ptr %t5179
  %r5180 = load i64, ptr %t5179
  %r5181 = call i64 @rt_peek(i64 %r5180)
  store i64 %r5181, ptr %t5182
  %r5183 = load i64, ptr %t5109
  store i64 %r5183, ptr %t5184
  store i64 8, ptr %t5185
  %r5186 = load i64, ptr %t5184
  %r5187 = load i64, ptr %t5185
  %r5188 = call i64 @rt_wmul(i64 %r5186, i64 %r5187, i64 7)
  store i64 %r5188, ptr %t5189
  %r5190 = load i64, ptr %t5182
  %r5191 = load i64, ptr %t5189
  %r5192 = call i64 @rt_wadd(i64 %r5190, i64 %r5191, i64 7)
  store i64 %r5192, ptr %t5193
  %r5194 = load i64, ptr %t5193
  store i64 %r5194, ptr %t5195
  %r5196 = load i64, ptr %t5195
  store i64 %r5196, ptr %t5197
  %r5198 = load i64, ptr %t5197
  %r5199 = call i64 @rt_peek(i64 %r5198)
  store i64 %r5199, ptr %t5200
  %r5201 = load i64, ptr %t5200
  store i64 %r5201, ptr %t5202
  %r5203 = load i64, ptr %t5195
  store i64 %r5203, ptr %t5204
  %r5205 = load i64, ptr %t5204
  %r5206 = load i64, ptr %t5110
  store i64 %r5206, ptr %t5207
  %r5208 = load i64, ptr %t5207
  %r5209 = call i64 @rt_poke(i64 %r5205,i64 %r5208)
  store i64 %r5209, ptr %t5210
  %r5211 = load i64, ptr %t5111
  store i64 %r5211, ptr %t5212
  %r5213 = load i64, ptr %t5212
  %r5214 = load i64, ptr %t5202
  store i64 %r5214, ptr %t5215
  %r5216 = load i64, ptr %t5215
  %r5217 = call i64 @rt_vec_drop_elem(i64 %r5213,i64 %r5216)
  store i64 %r5217, ptr %t5218
  store i64 0, ptr %t5219
  %r5220 = load i64, ptr %t5219
  ret i64 %r5220
}
define i64 @rt_vec_repeat(i64 %a119,i64 %a120,i64 %a121,i64 %a122) {
entry:
  %t5221 = alloca i64
  %t5222 = alloca i64
  %t5223 = alloca i64
  %t5224 = alloca i64
  %t5226 = alloca i64
  %t5227 = alloca i64
  %t5232 = alloca i64
  %t5240 = alloca i64
  %t5243 = alloca i64
  %t5246 = alloca i64
  %t5247 = alloca i64
  %t5235 = alloca i64
  %t5251 = alloca i64
  %t5254 = alloca i64
  %t5257 = alloca i64
  %t5260 = alloca i64
  %t5261 = alloca i64
  %t5263 = alloca i64
  %t5268 = alloca i64
  %t5270 = alloca i64
  %t5275 = alloca i64
  %t5279 = alloca i64
  %t5282 = alloca i64
  %t5285 = alloca i64
  %t5288 = alloca i64
  %t5291 = alloca i64
  %t5292 = alloca i64
  %t5296 = alloca i64
  %t5298 = alloca i64
  store i64 %a119, ptr %t5221
  store i64 %a120, ptr %t5222
  store i64 %a121, ptr %t5223
  store i64 %a122, ptr %t5224
  %r5225 = load i64, ptr %t5224
  store i64 %r5225, ptr %t5226
  store i64 0, ptr %t5227
  %r5228 = load i64, ptr %t5226
  %r5229 = load i64, ptr %t5227
  %r5230 = icmp sle i64 %r5228, %r5229
  %r5231 = zext i1 %r5230 to i64
  store i64 %r5231, ptr %t5232
  %r5233 = load i64, ptr %t5232
  %r5234 = icmp ne i64 %r5233, 0
  store i64 zeroinitializer, ptr %t5235
  br i1 %r5234, label %L5236, label %L5238
L5236:
  %r5239 = load i64, ptr %t5223
  store i64 %r5239, ptr %t5240
  %r5241 = load i64, ptr %t5240
  %r5242 = load i64, ptr %t5222
  store i64 %r5242, ptr %t5243
  %r5244 = load i64, ptr %t5243
  %r5245 = call i64 @rt_vec_drop_elem(i64 %r5241,i64 %r5244)
  store i64 %r5245, ptr %t5246
  store i64 0, ptr %t5247
  %r5248 = load i64, ptr %t5247
  ret i64 %r5248
L5249:
  store i64 0, ptr %t5235
  br label %L5238
L5238:
  %r5250 = load i64, ptr %t5221
  store i64 %r5250, ptr %t5251
  %r5252 = load i64, ptr %t5251
  %r5253 = load i64, ptr %t5222
  store i64 %r5253, ptr %t5254
  %r5255 = load i64, ptr %t5254
  %r5256 = load i64, ptr %t5223
  store i64 %r5256, ptr %t5257
  %r5258 = load i64, ptr %t5257
  %r5259 = call i64 @rt_vec_pushk(i64 %r5252,i64 %r5255,i64 %r5258)
  store i64 %r5259, ptr %t5260
  store i64 1, ptr %t5261
  %r5262 = load i64, ptr %t5261
  store i64 %r5262, ptr %t5263
  br label %L5264
L5264:
  %r5267 = load i64, ptr %t5263
  store i64 %r5267, ptr %t5268
  %r5269 = load i64, ptr %t5224
  store i64 %r5269, ptr %t5270
  %r5271 = load i64, ptr %t5268
  %r5272 = load i64, ptr %t5270
  %r5273 = icmp slt i64 %r5271, %r5272
  %r5274 = zext i1 %r5273 to i64
  store i64 %r5274, ptr %t5275
  %r5276 = load i64, ptr %t5275
  %r5277 = icmp ne i64 %r5276, 0
  br i1 %r5277, label %L5265, label %L5266
L5265:
  %r5278 = load i64, ptr %t5221
  store i64 %r5278, ptr %t5279
  %r5280 = load i64, ptr %t5279
  %r5281 = load i64, ptr %t5223
  store i64 %r5281, ptr %t5282
  %r5283 = load i64, ptr %t5282
  %r5284 = load i64, ptr %t5222
  store i64 %r5284, ptr %t5285
  %r5286 = load i64, ptr %t5285
  %r5287 = call i64 @rt_vec_copy_elem(i64 %r5283,i64 %r5286)
  store i64 %r5287, ptr %t5288
  %r5289 = load i64, ptr %t5288
  %r5290 = call i64 @rt_vec_push(i64 %r5280,i64 %r5289)
  store i64 %r5290, ptr %t5291
  store i64 1, ptr %t5292
  %r5293 = load i64, ptr %t5263
  %r5294 = load i64, ptr %t5292
  %r5295 = call i64 @rt_wadd(i64 %r5293, i64 %r5294, i64 7)
  store i64 %r5295, ptr %t5296
  %r5297 = load i64, ptr %t5296
  store i64 %r5297, ptr %t5263
  br label %L5264
L5266:
  store i64 0, ptr %t5298
  %r5299 = load i64, ptr %t5298
  ret i64 %r5299
}
define i64 @rt_vec_equal(i64 %a123,i64 %a124) {
entry:
  %t5300 = alloca i64
  %t5301 = alloca i64
  %t5303 = alloca i64
  %t5306 = alloca i64
  %t5308 = alloca i64
  %t5310 = alloca i64
  %t5313 = alloca i64
  %t5315 = alloca i64
  %t5317 = alloca i64
  %t5320 = alloca i64
  %t5322 = alloca i64
  %t5324 = alloca i64
  %t5326 = alloca i64
  %t5329 = alloca i64
  %t5334 = alloca i64
  %t5341 = alloca i64
  %t5337 = alloca i64
  %t5345 = alloca i64
  %t5346 = alloca i64
  %t5350 = alloca i64
  %t5353 = alloca i64
  %t5355 = alloca i64
  %t5356 = alloca i64
  %t5358 = alloca i64
  %t5363 = alloca i64
  %t5365 = alloca i64
  %t5370 = alloca i64
  %t5374 = alloca i64
  %t5377 = alloca i64
  %t5378 = alloca i64
  %t5382 = alloca i64
  %t5385 = alloca i64
  %t5387 = alloca i64
  %t5388 = alloca i64
  %t5392 = alloca i64
  %t5396 = alloca i64
  %t5399 = alloca i64
  %t5401 = alloca i64
  %t5403 = alloca i64
  %t5406 = alloca i64
  %t5407 = alloca i64
  %t5411 = alloca i64
  %t5414 = alloca i64
  %t5416 = alloca i64
  %t5417 = alloca i64
  %t5421 = alloca i64
  %t5425 = alloca i64
  %t5428 = alloca i64
  %t5430 = alloca i64
  %t5432 = alloca i64
  %t5433 = alloca i64
  %t5438 = alloca i64
  %t5446 = alloca i64
  %t5449 = alloca i64
  %t5452 = alloca i64
  %t5453 = alloca i64
  %t5458 = alloca i64
  %t5465 = alloca i64
  %t5461 = alloca i64
  %t5470 = alloca i64
  %t5472 = alloca i64
  %t5477 = alloca i64
  %t5484 = alloca i64
  %t5480 = alloca i64
  %t5441 = alloca i64
  %t5488 = alloca i64
  %t5492 = alloca i64
  %t5494 = alloca i64
  store i64 %a123, ptr %t5300
  store i64 %a124, ptr %t5301
  %r5302 = load i64, ptr %t5300
  store i64 %r5302, ptr %t5303
  %r5304 = load i64, ptr %t5303
  %r5305 = call i64 @rt_vec_obj(i64 %r5304)
  store i64 %r5305, ptr %t5306
  %r5307 = load i64, ptr %t5306
  store i64 %r5307, ptr %t5308
  %r5309 = load i64, ptr %t5301
  store i64 %r5309, ptr %t5310
  %r5311 = load i64, ptr %t5310
  %r5312 = call i64 @rt_vec_obj(i64 %r5311)
  store i64 %r5312, ptr %t5313
  %r5314 = load i64, ptr %t5313
  store i64 %r5314, ptr %t5315
  %r5316 = load i64, ptr %t5308
  store i64 %r5316, ptr %t5317
  %r5318 = load i64, ptr %t5317
  %r5319 = call i64 @rt_peek(i64 %r5318)
  store i64 %r5319, ptr %t5320
  %r5321 = load i64, ptr %t5320
  store i64 %r5321, ptr %t5322
  %r5323 = load i64, ptr %t5322
  store i64 %r5323, ptr %t5324
  %r5325 = load i64, ptr %t5315
  store i64 %r5325, ptr %t5326
  %r5327 = load i64, ptr %t5326
  %r5328 = call i64 @rt_peek(i64 %r5327)
  store i64 %r5328, ptr %t5329
  %r5330 = load i64, ptr %t5324
  %r5331 = load i64, ptr %t5329
  %r5332 = icmp ne i64 %r5330, %r5331
  %r5333 = zext i1 %r5332 to i64
  store i64 %r5333, ptr %t5334
  %r5335 = load i64, ptr %t5334
  %r5336 = icmp ne i64 %r5335, 0
  store i64 zeroinitializer, ptr %t5337
  br i1 %r5336, label %L5338, label %L5340
L5338:
  store i64 0, ptr %t5341
  %r5342 = load i64, ptr %t5341
  ret i64 %r5342
L5343:
  store i64 0, ptr %t5337
  br label %L5340
L5340:
  %r5344 = load i64, ptr %t5308
  store i64 %r5344, ptr %t5345
  store i64 24, ptr %t5346
  %r5347 = load i64, ptr %t5345
  %r5348 = load i64, ptr %t5346
  %r5349 = call i64 @rt_wadd(i64 %r5347, i64 %r5348, i64 7)
  store i64 %r5349, ptr %t5350
  %r5351 = load i64, ptr %t5350
  %r5352 = call i64 @rt_peek(i64 %r5351)
  store i64 %r5352, ptr %t5353
  %r5354 = load i64, ptr %t5353
  store i64 %r5354, ptr %t5355
  store i64 0, ptr %t5356
  %r5357 = load i64, ptr %t5356
  store i64 %r5357, ptr %t5358
  br label %L5359
L5359:
  %r5362 = load i64, ptr %t5358
  store i64 %r5362, ptr %t5363
  %r5364 = load i64, ptr %t5322
  store i64 %r5364, ptr %t5365
  %r5366 = load i64, ptr %t5363
  %r5367 = load i64, ptr %t5365
  %r5368 = icmp slt i64 %r5366, %r5367
  %r5369 = zext i1 %r5368 to i64
  store i64 %r5369, ptr %t5370
  %r5371 = load i64, ptr %t5370
  %r5372 = icmp ne i64 %r5371, 0
  br i1 %r5372, label %L5360, label %L5361
L5360:
  %r5373 = load i64, ptr %t5300
  store i64 %r5373, ptr %t5374
  %r5375 = load i64, ptr %t5374
  %r5376 = call i64 @rt_v_slot(i64 %r5375)
  store i64 %r5376, ptr %t5377
  store i64 16, ptr %t5378
  %r5379 = load i64, ptr %t5377
  %r5380 = load i64, ptr %t5378
  %r5381 = call i64 @rt_wadd(i64 %r5379, i64 %r5380, i64 7)
  store i64 %r5381, ptr %t5382
  %r5383 = load i64, ptr %t5382
  %r5384 = call i64 @rt_peek(i64 %r5383)
  store i64 %r5384, ptr %t5385
  %r5386 = load i64, ptr %t5358
  store i64 %r5386, ptr %t5387
  store i64 8, ptr %t5388
  %r5389 = load i64, ptr %t5387
  %r5390 = load i64, ptr %t5388
  %r5391 = call i64 @rt_wmul(i64 %r5389, i64 %r5390, i64 7)
  store i64 %r5391, ptr %t5392
  %r5393 = load i64, ptr %t5385
  %r5394 = load i64, ptr %t5392
  %r5395 = call i64 @rt_wadd(i64 %r5393, i64 %r5394, i64 7)
  store i64 %r5395, ptr %t5396
  %r5397 = load i64, ptr %t5396
  %r5398 = call i64 @rt_peek(i64 %r5397)
  store i64 %r5398, ptr %t5399
  %r5400 = load i64, ptr %t5399
  store i64 %r5400, ptr %t5401
  %r5402 = load i64, ptr %t5301
  store i64 %r5402, ptr %t5403
  %r5404 = load i64, ptr %t5403
  %r5405 = call i64 @rt_v_slot(i64 %r5404)
  store i64 %r5405, ptr %t5406
  store i64 16, ptr %t5407
  %r5408 = load i64, ptr %t5406
  %r5409 = load i64, ptr %t5407
  %r5410 = call i64 @rt_wadd(i64 %r5408, i64 %r5409, i64 7)
  store i64 %r5410, ptr %t5411
  %r5412 = load i64, ptr %t5411
  %r5413 = call i64 @rt_peek(i64 %r5412)
  store i64 %r5413, ptr %t5414
  %r5415 = load i64, ptr %t5358
  store i64 %r5415, ptr %t5416
  store i64 8, ptr %t5417
  %r5418 = load i64, ptr %t5416
  %r5419 = load i64, ptr %t5417
  %r5420 = call i64 @rt_wmul(i64 %r5418, i64 %r5419, i64 7)
  store i64 %r5420, ptr %t5421
  %r5422 = load i64, ptr %t5414
  %r5423 = load i64, ptr %t5421
  %r5424 = call i64 @rt_wadd(i64 %r5422, i64 %r5423, i64 7)
  store i64 %r5424, ptr %t5425
  %r5426 = load i64, ptr %t5425
  %r5427 = call i64 @rt_peek(i64 %r5426)
  store i64 %r5427, ptr %t5428
  %r5429 = load i64, ptr %t5428
  store i64 %r5429, ptr %t5430
  %r5431 = load i64, ptr %t5355
  store i64 %r5431, ptr %t5432
  store i64 1000000, ptr %t5433
  %r5434 = load i64, ptr %t5432
  %r5435 = load i64, ptr %t5433
  %r5436 = icmp sge i64 %r5434, %r5435
  %r5437 = zext i1 %r5436 to i64
  store i64 %r5437, ptr %t5438
  %r5439 = load i64, ptr %t5438
  %r5440 = icmp ne i64 %r5439, 0
  store i64 zeroinitializer, ptr %t5441
  br i1 %r5440, label %L5442, label %L5443
L5442:
  %r5445 = load i64, ptr %t5401
  store i64 %r5445, ptr %t5446
  %r5447 = load i64, ptr %t5446
  %r5448 = load i64, ptr %t5430
  store i64 %r5448, ptr %t5449
  %r5450 = load i64, ptr %t5449
  %r5451 = call i64 @rt_vec_equal(i64 %r5447,i64 %r5450)
  store i64 %r5451, ptr %t5452
  store i64 0, ptr %t5453
  %r5454 = load i64, ptr %t5452
  %r5455 = load i64, ptr %t5453
  %r5456 = icmp eq i64 %r5454, %r5455
  %r5457 = zext i1 %r5456 to i64
  store i64 %r5457, ptr %t5458
  %r5459 = load i64, ptr %t5458
  %r5460 = icmp ne i64 %r5459, 0
  store i64 zeroinitializer, ptr %t5461
  br i1 %r5460, label %L5462, label %L5464
L5462:
  store i64 0, ptr %t5465
  %r5466 = load i64, ptr %t5465
  ret i64 %r5466
L5467:
  store i64 0, ptr %t5461
  br label %L5464
L5464:
  %r5468 = load i64, ptr %t5461
  store i64 %r5468, ptr %t5441
  br label %L5444
L5443:
  %r5469 = load i64, ptr %t5401
  store i64 %r5469, ptr %t5470
  %r5471 = load i64, ptr %t5430
  store i64 %r5471, ptr %t5472
  %r5473 = load i64, ptr %t5470
  %r5474 = load i64, ptr %t5472
  %r5475 = icmp ne i64 %r5473, %r5474
  %r5476 = zext i1 %r5475 to i64
  store i64 %r5476, ptr %t5477
  %r5478 = load i64, ptr %t5477
  %r5479 = icmp ne i64 %r5478, 0
  store i64 zeroinitializer, ptr %t5480
  br i1 %r5479, label %L5481, label %L5483
L5481:
  store i64 0, ptr %t5484
  %r5485 = load i64, ptr %t5484
  ret i64 %r5485
L5486:
  store i64 0, ptr %t5480
  br label %L5483
L5483:
  %r5487 = load i64, ptr %t5480
  store i64 %r5487, ptr %t5441
  br label %L5444
L5444:
  store i64 1, ptr %t5488
  %r5489 = load i64, ptr %t5358
  %r5490 = load i64, ptr %t5488
  %r5491 = call i64 @rt_wadd(i64 %r5489, i64 %r5490, i64 7)
  store i64 %r5491, ptr %t5492
  %r5493 = load i64, ptr %t5492
  store i64 %r5493, ptr %t5358
  br label %L5359
L5361:
  store i64 1, ptr %t5494
  %r5495 = load i64, ptr %t5494
  ret i64 %r5495
}
define i64 @rt_vec_pop(i64 %a125) {
entry:
  %t5496 = alloca i64
  %t5498 = alloca i64
  %t5501 = alloca i64
  %t5503 = alloca i64
  %t5505 = alloca i64
  %t5508 = alloca i64
  %t5510 = alloca i64
  %t5512 = alloca i64
  %t5513 = alloca i64
  %t5518 = alloca i64
  %t5526 = alloca i64
  %t5528 = alloca i64
  %t5530 = alloca i64
  %t5521 = alloca i64
  %t5532 = alloca i64
  %t5535 = alloca i64
  %t5536 = alloca i64
  %t5540 = alloca i64
  %t5543 = alloca i64
  %t5545 = alloca i64
  %t5546 = alloca i64
  %t5550 = alloca i64
  %t5553 = alloca i64
  %t5555 = alloca i64
  %t5556 = alloca i64
  %t5560 = alloca i64
  %t5561 = alloca i64
  %t5565 = alloca i64
  %t5569 = alloca i64
  %t5572 = alloca i64
  store i64 %a125, ptr %t5496
  %r5497 = load i64, ptr %t5496
  store i64 %r5497, ptr %t5498
  %r5499 = load i64, ptr %t5498
  %r5500 = call i64 @rt_vec_obj(i64 %r5499)
  store i64 %r5500, ptr %t5501
  %r5502 = load i64, ptr %t5501
  store i64 %r5502, ptr %t5503
  %r5504 = load i64, ptr %t5503
  store i64 %r5504, ptr %t5505
  %r5506 = load i64, ptr %t5505
  %r5507 = call i64 @rt_peek(i64 %r5506)
  store i64 %r5507, ptr %t5508
  %r5509 = load i64, ptr %t5508
  store i64 %r5509, ptr %t5510
  %r5511 = load i64, ptr %t5510
  store i64 %r5511, ptr %t5512
  store i64 0, ptr %t5513
  %r5514 = load i64, ptr %t5512
  %r5515 = load i64, ptr %t5513
  %r5516 = icmp sle i64 %r5514, %r5515
  %r5517 = zext i1 %r5516 to i64
  store i64 %r5517, ptr %t5518
  %r5519 = load i64, ptr %t5518
  %r5520 = icmp ne i64 %r5519, 0
  store i64 zeroinitializer, ptr %t5521
  br i1 %r5520, label %L5522, label %L5524
L5522:
  %r5525 = call i64 @rt_m_prefix()
  store i64 %r5525, ptr %t5526
  %r5527 = call i64 @rt_m_pop()
  store i64 %r5527, ptr %t5528
  %r5529 = call i64 @rt_die()
  store i64 %r5529, ptr %t5530
  store i64 0, ptr %t5521
  br label %L5524
L5524:
  %r5531 = load i64, ptr %t5503
  store i64 %r5531, ptr %t5532
  %r5533 = load i64, ptr %t5532
  %r5534 = load i64, ptr %t5510
  store i64 %r5534, ptr %t5535
  store i64 1, ptr %t5536
  %r5537 = load i64, ptr %t5535
  %r5538 = load i64, ptr %t5536
  %r5539 = call i64 @rt_wsub(i64 %r5537, i64 %r5538, i64 7)
  store i64 %r5539, ptr %t5540
  %r5541 = load i64, ptr %t5540
  %r5542 = call i64 @rt_poke(i64 %r5533,i64 %r5541)
  store i64 %r5542, ptr %t5543
  %r5544 = load i64, ptr %t5503
  store i64 %r5544, ptr %t5545
  store i64 16, ptr %t5546
  %r5547 = load i64, ptr %t5545
  %r5548 = load i64, ptr %t5546
  %r5549 = call i64 @rt_wadd(i64 %r5547, i64 %r5548, i64 7)
  store i64 %r5549, ptr %t5550
  %r5551 = load i64, ptr %t5550
  %r5552 = call i64 @rt_peek(i64 %r5551)
  store i64 %r5552, ptr %t5553
  %r5554 = load i64, ptr %t5510
  store i64 %r5554, ptr %t5555
  store i64 1, ptr %t5556
  %r5557 = load i64, ptr %t5555
  %r5558 = load i64, ptr %t5556
  %r5559 = call i64 @rt_wsub(i64 %r5557, i64 %r5558, i64 7)
  store i64 %r5559, ptr %t5560
  store i64 8, ptr %t5561
  %r5562 = load i64, ptr %t5560
  %r5563 = load i64, ptr %t5561
  %r5564 = call i64 @rt_wmul(i64 %r5562, i64 %r5563, i64 7)
  store i64 %r5564, ptr %t5565
  %r5566 = load i64, ptr %t5553
  %r5567 = load i64, ptr %t5565
  %r5568 = call i64 @rt_wadd(i64 %r5566, i64 %r5567, i64 7)
  store i64 %r5568, ptr %t5569
  %r5570 = load i64, ptr %t5569
  %r5571 = call i64 @rt_peek(i64 %r5570)
  store i64 %r5571, ptr %t5572
  %r5573 = load i64, ptr %t5572
  ret i64 %r5573
}
define i64 @rt_continuation(i64 %a126) {
entry:
  %t5574 = alloca i64
  %t5576 = alloca i64
  %t5577 = alloca i64
  %t5582 = alloca i64
  %t5584 = alloca i64
  %t5590 = alloca i64
  %t5591 = alloca i64
  %t5596 = alloca i64
  store i64 %a126, ptr %t5574
  %r5575 = load i64, ptr %t5574
  store i64 %r5575, ptr %t5576
  store i64 128, ptr %t5577
  %r5578 = load i64, ptr %t5576
  %r5579 = load i64, ptr %t5577
  %r5580 = icmp sge i64 %r5578, %r5579
  %r5581 = zext i1 %r5580 to i64
  store i64 %r5581, ptr %t5582
  %r5583 = load i64, ptr %t5582
  store i64 %r5583, ptr %t5584
  %r5585 = load i64, ptr %t5584
  %r5586 = icmp ne i64 %r5585, 0
  br i1 %r5586, label %L5587, label %L5588
L5587:
  %r5589 = load i64, ptr %t5574
  store i64 %r5589, ptr %t5590
  store i64 192, ptr %t5591
  %r5592 = load i64, ptr %t5590
  %r5593 = load i64, ptr %t5591
  %r5594 = icmp slt i64 %r5592, %r5593
  %r5595 = zext i1 %r5594 to i64
  store i64 %r5595, ptr %t5596
  %r5597 = load i64, ptr %t5596
  store i64 %r5597, ptr %t5584
  br label %L5588
L5588:
  %r5598 = load i64, ptr %t5584
  ret i64 %r5598
}
define i64 @rt_str_slice(i64 %a127,i64 %a128,i64 %a129) {
entry:
  %t5599 = alloca i64
  %t5600 = alloca i64
  %t5601 = alloca i64
  %t5603 = alloca i64
  %t5606 = alloca i64
  %t5609 = alloca i64
  %t5611 = alloca i64
  %t5613 = alloca i64
  %t5614 = alloca i64
  %t5619 = alloca i64
  %t5621 = alloca i64
  %t5627 = alloca i64
  %t5629 = alloca i64
  %t5634 = alloca i64
  %t5637 = alloca i64
  %t5643 = alloca i64
  %t5645 = alloca i64
  %t5650 = alloca i64
  %t5659 = alloca i64
  %t5661 = alloca i64
  %t5663 = alloca i64
  %t5654 = alloca i64
  %t5665 = alloca i64
  %t5668 = alloca i64
  %t5669 = alloca i64
  %t5673 = alloca i64
  %t5676 = alloca i64
  %t5678 = alloca i64
  %t5679 = alloca i64
  %t5681 = alloca i64
  %t5683 = alloca i64
  %t5685 = alloca i64
  %t5690 = alloca i64
  %t5698 = alloca i64
  %t5700 = alloca i64
  %t5704 = alloca i64
  %t5707 = alloca i64
  %t5710 = alloca i64
  %t5717 = alloca i64
  %t5713 = alloca i64
  %t5693 = alloca i64
  %t5721 = alloca i64
  %t5723 = alloca i64
  %t5728 = alloca i64
  %t5736 = alloca i64
  %t5738 = alloca i64
  %t5742 = alloca i64
  %t5745 = alloca i64
  %t5748 = alloca i64
  %t5755 = alloca i64
  %t5751 = alloca i64
  %t5731 = alloca i64
  %t5759 = alloca i64
  %t5767 = alloca i64
  %t5769 = alloca i64
  %t5771 = alloca i64
  %t5762 = alloca i64
  %t5773 = alloca i64
  %t5775 = alloca i64
  %t5777 = alloca i64
  %t5779 = alloca i64
  %t5784 = alloca i64
  %t5792 = alloca i64
  %t5795 = alloca i64
  %t5797 = alloca i64
  %t5799 = alloca i64
  %t5802 = alloca i64
  %t5804 = alloca i64
  %t5808 = alloca i64
  %t5811 = alloca i64
  %t5813 = alloca i64
  %t5814 = alloca i64
  %t5818 = alloca i64
  %t5821 = alloca i64
  %t5824 = alloca i64
  %t5827 = alloca i64
  %t5828 = alloca i64
  %t5832 = alloca i64
  %t5835 = alloca i64
  %t5837 = alloca i64
  %t5841 = alloca i64
  %t5844 = alloca i64
  %t5846 = alloca i64
  %t5850 = alloca i64
  %t5856 = alloca i64
  %t5858 = alloca i64
  %t5861 = alloca i64
  %t5863 = alloca i64
  %t5867 = alloca i64
  %t5870 = alloca i64
  %t5787 = alloca i64
  %t5872 = alloca i64
  store i64 %a127, ptr %t5599
  store i64 %a128, ptr %t5600
  store i64 %a129, ptr %t5601
  %r5602 = load i64, ptr %t5599
  store i64 %r5602, ptr %t5603
  %r5604 = load i64, ptr %t5603
  %r5605 = call i64 @rt_sv_obj(i64 %r5604)
  store i64 %r5605, ptr %t5606
  %r5607 = load i64, ptr %t5606
  %r5608 = call i64 @rt_peek(i64 %r5607)
  store i64 %r5608, ptr %t5609
  %r5610 = load i64, ptr %t5609
  store i64 %r5610, ptr %t5611
  %r5612 = load i64, ptr %t5600
  store i64 %r5612, ptr %t5613
  store i64 0, ptr %t5614
  %r5615 = load i64, ptr %t5613
  %r5616 = load i64, ptr %t5614
  %r5617 = icmp slt i64 %r5615, %r5616
  %r5618 = zext i1 %r5617 to i64
  store i64 %r5618, ptr %t5619
  %r5620 = load i64, ptr %t5619
  store i64 %r5620, ptr %t5621
  %r5622 = load i64, ptr %t5621
  %r5623 = icmp ne i64 %r5622, 0
  br i1 %r5623, label %L5625, label %L5624
L5624:
  %r5626 = load i64, ptr %t5601
  store i64 %r5626, ptr %t5627
  %r5628 = load i64, ptr %t5600
  store i64 %r5628, ptr %t5629
  %r5630 = load i64, ptr %t5627
  %r5631 = load i64, ptr %t5629
  %r5632 = icmp slt i64 %r5630, %r5631
  %r5633 = zext i1 %r5632 to i64
  store i64 %r5633, ptr %t5634
  %r5635 = load i64, ptr %t5634
  store i64 %r5635, ptr %t5621
  br label %L5625
L5625:
  %r5636 = load i64, ptr %t5621
  store i64 %r5636, ptr %t5637
  %r5638 = load i64, ptr %t5637
  %r5639 = icmp ne i64 %r5638, 0
  br i1 %r5639, label %L5641, label %L5640
L5640:
  %r5642 = load i64, ptr %t5601
  store i64 %r5642, ptr %t5643
  %r5644 = load i64, ptr %t5611
  store i64 %r5644, ptr %t5645
  %r5646 = load i64, ptr %t5643
  %r5647 = load i64, ptr %t5645
  %r5648 = icmp sgt i64 %r5646, %r5647
  %r5649 = zext i1 %r5648 to i64
  store i64 %r5649, ptr %t5650
  %r5651 = load i64, ptr %t5650
  store i64 %r5651, ptr %t5637
  br label %L5641
L5641:
  %r5652 = load i64, ptr %t5637
  %r5653 = icmp ne i64 %r5652, 0
  store i64 zeroinitializer, ptr %t5654
  br i1 %r5653, label %L5655, label %L5657
L5655:
  %r5658 = call i64 @rt_m_prefix()
  store i64 %r5658, ptr %t5659
  %r5660 = call i64 @rt_m_slice()
  store i64 %r5660, ptr %t5661
  %r5662 = call i64 @rt_die()
  store i64 %r5662, ptr %t5663
  store i64 0, ptr %t5654
  br label %L5657
L5657:
  %r5664 = load i64, ptr %t5599
  store i64 %r5664, ptr %t5665
  %r5666 = load i64, ptr %t5665
  %r5667 = call i64 @rt_sv_obj(i64 %r5666)
  store i64 %r5667, ptr %t5668
  store i64 16, ptr %t5669
  %r5670 = load i64, ptr %t5668
  %r5671 = load i64, ptr %t5669
  %r5672 = call i64 @rt_wadd(i64 %r5670, i64 %r5671, i64 7)
  store i64 %r5672, ptr %t5673
  %r5674 = load i64, ptr %t5673
  %r5675 = call i64 @rt_peek(i64 %r5674)
  store i64 %r5675, ptr %t5676
  %r5677 = load i64, ptr %t5676
  store i64 %r5677, ptr %t5678
  store i64 0, ptr %t5679
  %r5680 = load i64, ptr %t5679
  store i64 %r5680, ptr %t5681
  %r5682 = load i64, ptr %t5600
  store i64 %r5682, ptr %t5683
  %r5684 = load i64, ptr %t5611
  store i64 %r5684, ptr %t5685
  %r5686 = load i64, ptr %t5683
  %r5687 = load i64, ptr %t5685
  %r5688 = icmp slt i64 %r5686, %r5687
  %r5689 = zext i1 %r5688 to i64
  store i64 %r5689, ptr %t5690
  %r5691 = load i64, ptr %t5690
  %r5692 = icmp ne i64 %r5691, 0
  store i64 zeroinitializer, ptr %t5693
  br i1 %r5692, label %L5694, label %L5696
L5694:
  %r5697 = load i64, ptr %t5678
  store i64 %r5697, ptr %t5698
  %r5699 = load i64, ptr %t5600
  store i64 %r5699, ptr %t5700
  %r5701 = load i64, ptr %t5698
  %r5702 = load i64, ptr %t5700
  %r5703 = call i64 @rt_wadd(i64 %r5701, i64 %r5702, i64 7)
  store i64 %r5703, ptr %t5704
  %r5705 = load i64, ptr %t5704
  %r5706 = call i64 @rt_peek8(i64 %r5705)
  store i64 %r5706, ptr %t5707
  %r5708 = load i64, ptr %t5707
  %r5709 = call i64 @rt_continuation(i64 %r5708)
  store i64 %r5709, ptr %t5710
  %r5711 = load i64, ptr %t5710
  %r5712 = icmp ne i64 %r5711, 0
  store i64 zeroinitializer, ptr %t5713
  br i1 %r5712, label %L5714, label %L5716
L5714:
  store i64 1, ptr %t5717
  %r5718 = load i64, ptr %t5717
  store i64 %r5718, ptr %t5681
  store i64 0, ptr %t5713
  br label %L5716
L5716:
  %r5719 = load i64, ptr %t5713
  store i64 %r5719, ptr %t5693
  br label %L5696
L5696:
  %r5720 = load i64, ptr %t5601
  store i64 %r5720, ptr %t5721
  %r5722 = load i64, ptr %t5611
  store i64 %r5722, ptr %t5723
  %r5724 = load i64, ptr %t5721
  %r5725 = load i64, ptr %t5723
  %r5726 = icmp slt i64 %r5724, %r5725
  %r5727 = zext i1 %r5726 to i64
  store i64 %r5727, ptr %t5728
  %r5729 = load i64, ptr %t5728
  %r5730 = icmp ne i64 %r5729, 0
  store i64 zeroinitializer, ptr %t5731
  br i1 %r5730, label %L5732, label %L5734
L5732:
  %r5735 = load i64, ptr %t5678
  store i64 %r5735, ptr %t5736
  %r5737 = load i64, ptr %t5601
  store i64 %r5737, ptr %t5738
  %r5739 = load i64, ptr %t5736
  %r5740 = load i64, ptr %t5738
  %r5741 = call i64 @rt_wadd(i64 %r5739, i64 %r5740, i64 7)
  store i64 %r5741, ptr %t5742
  %r5743 = load i64, ptr %t5742
  %r5744 = call i64 @rt_peek8(i64 %r5743)
  store i64 %r5744, ptr %t5745
  %r5746 = load i64, ptr %t5745
  %r5747 = call i64 @rt_continuation(i64 %r5746)
  store i64 %r5747, ptr %t5748
  %r5749 = load i64, ptr %t5748
  %r5750 = icmp ne i64 %r5749, 0
  store i64 zeroinitializer, ptr %t5751
  br i1 %r5750, label %L5752, label %L5754
L5752:
  store i64 1, ptr %t5755
  %r5756 = load i64, ptr %t5755
  store i64 %r5756, ptr %t5681
  store i64 0, ptr %t5751
  br label %L5754
L5754:
  %r5757 = load i64, ptr %t5751
  store i64 %r5757, ptr %t5731
  br label %L5734
L5734:
  %r5758 = load i64, ptr %t5681
  store i64 %r5758, ptr %t5759
  %r5760 = load i64, ptr %t5759
  %r5761 = icmp ne i64 %r5760, 0
  store i64 zeroinitializer, ptr %t5762
  br i1 %r5761, label %L5763, label %L5765
L5763:
  %r5766 = call i64 @rt_m_prefix()
  store i64 %r5766, ptr %t5767
  %r5768 = call i64 @rt_m_utf8()
  store i64 %r5768, ptr %t5769
  %r5770 = call i64 @rt_die()
  store i64 %r5770, ptr %t5771
  store i64 0, ptr %t5762
  br label %L5765
L5765:
  %r5772 = call i64 @rt_str_new()
  store i64 %r5772, ptr %t5773
  %r5774 = load i64, ptr %t5773
  store i64 %r5774, ptr %t5775
  %r5776 = load i64, ptr %t5601
  store i64 %r5776, ptr %t5777
  %r5778 = load i64, ptr %t5600
  store i64 %r5778, ptr %t5779
  %r5780 = load i64, ptr %t5777
  %r5781 = load i64, ptr %t5779
  %r5782 = icmp sgt i64 %r5780, %r5781
  %r5783 = zext i1 %r5782 to i64
  store i64 %r5783, ptr %t5784
  %r5785 = load i64, ptr %t5784
  %r5786 = icmp ne i64 %r5785, 0
  store i64 zeroinitializer, ptr %t5787
  br i1 %r5786, label %L5788, label %L5790
L5788:
  %r5791 = load i64, ptr %t5775
  store i64 %r5791, ptr %t5792
  %r5793 = load i64, ptr %t5792
  %r5794 = call i64 @rt_sv_obj(i64 %r5793)
  store i64 %r5794, ptr %t5795
  %r5796 = load i64, ptr %t5795
  store i64 %r5796, ptr %t5797
  %r5798 = load i64, ptr %t5797
  store i64 %r5798, ptr %t5799
  %r5800 = load i64, ptr %t5799
  %r5801 = load i64, ptr %t5601
  store i64 %r5801, ptr %t5802
  %r5803 = load i64, ptr %t5600
  store i64 %r5803, ptr %t5804
  %r5805 = load i64, ptr %t5802
  %r5806 = load i64, ptr %t5804
  %r5807 = call i64 @rt_wsub(i64 %r5805, i64 %r5806, i64 7)
  store i64 %r5807, ptr %t5808
  %r5809 = load i64, ptr %t5808
  %r5810 = call i64 @rt_s_reserve(i64 %r5800,i64 %r5809)
  store i64 %r5810, ptr %t5811
  %r5812 = load i64, ptr %t5797
  store i64 %r5812, ptr %t5813
  store i64 16, ptr %t5814
  %r5815 = load i64, ptr %t5813
  %r5816 = load i64, ptr %t5814
  %r5817 = call i64 @rt_wadd(i64 %r5815, i64 %r5816, i64 7)
  store i64 %r5817, ptr %t5818
  %r5819 = load i64, ptr %t5818
  %r5820 = call i64 @rt_peek(i64 %r5819)
  store i64 %r5820, ptr %t5821
  %r5822 = load i64, ptr %t5821
  %r5823 = load i64, ptr %t5599
  store i64 %r5823, ptr %t5824
  %r5825 = load i64, ptr %t5824
  %r5826 = call i64 @rt_sv_obj(i64 %r5825)
  store i64 %r5826, ptr %t5827
  store i64 16, ptr %t5828
  %r5829 = load i64, ptr %t5827
  %r5830 = load i64, ptr %t5828
  %r5831 = call i64 @rt_wadd(i64 %r5829, i64 %r5830, i64 7)
  store i64 %r5831, ptr %t5832
  %r5833 = load i64, ptr %t5832
  %r5834 = call i64 @rt_peek(i64 %r5833)
  store i64 %r5834, ptr %t5835
  %r5836 = load i64, ptr %t5600
  store i64 %r5836, ptr %t5837
  %r5838 = load i64, ptr %t5835
  %r5839 = load i64, ptr %t5837
  %r5840 = call i64 @rt_wadd(i64 %r5838, i64 %r5839, i64 7)
  store i64 %r5840, ptr %t5841
  %r5842 = load i64, ptr %t5841
  %r5843 = load i64, ptr %t5601
  store i64 %r5843, ptr %t5844
  %r5845 = load i64, ptr %t5600
  store i64 %r5845, ptr %t5846
  %r5847 = load i64, ptr %t5844
  %r5848 = load i64, ptr %t5846
  %r5849 = call i64 @rt_wsub(i64 %r5847, i64 %r5848, i64 7)
  store i64 %r5849, ptr %t5850
  %r5851 = load i64, ptr %t5850
  %r5852 = load i64, ptr %t5821
  %r5853 = load i64, ptr %t5841
  %r5854 = load i64, ptr %t5850
  %r5855 = call i64 @memcpy(i64 %r5852, i64 %r5853, i64 %r5854)
  store i64 %r5855, ptr %t5856
  %r5857 = load i64, ptr %t5797
  store i64 %r5857, ptr %t5858
  %r5859 = load i64, ptr %t5858
  %r5860 = load i64, ptr %t5601
  store i64 %r5860, ptr %t5861
  %r5862 = load i64, ptr %t5600
  store i64 %r5862, ptr %t5863
  %r5864 = load i64, ptr %t5861
  %r5865 = load i64, ptr %t5863
  %r5866 = call i64 @rt_wsub(i64 %r5864, i64 %r5865, i64 7)
  store i64 %r5866, ptr %t5867
  %r5868 = load i64, ptr %t5867
  %r5869 = call i64 @rt_poke(i64 %r5859,i64 %r5868)
  store i64 %r5869, ptr %t5870
  store i64 0, ptr %t5787
  br label %L5790
L5790:
  %r5871 = load i64, ptr %t5775
  store i64 %r5871, ptr %t5872
  %r5873 = load i64, ptr %t5872
  ret i64 %r5873
}
define i64 @rt_vec_slice(i64 %a130,i64 %a131,i64 %a132) {
entry:
  %t5874 = alloca i64
  %t5875 = alloca i64
  %t5876 = alloca i64
  %t5878 = alloca i64
  %t5881 = alloca i64
  %t5884 = alloca i64
  %t5886 = alloca i64
  %t5888 = alloca i64
  %t5889 = alloca i64
  %t5894 = alloca i64
  %t5896 = alloca i64
  %t5902 = alloca i64
  %t5904 = alloca i64
  %t5909 = alloca i64
  %t5912 = alloca i64
  %t5918 = alloca i64
  %t5920 = alloca i64
  %t5925 = alloca i64
  %t5934 = alloca i64
  %t5936 = alloca i64
  %t5938 = alloca i64
  %t5929 = alloca i64
  %t5940 = alloca i64
  %t5943 = alloca i64
  %t5944 = alloca i64
  %t5948 = alloca i64
  %t5951 = alloca i64
  %t5953 = alloca i64
  %t5955 = alloca i64
  %t5957 = alloca i64
  %t5959 = alloca i64
  %t5962 = alloca i64
  %t5963 = alloca i64
  %t5967 = alloca i64
  %t5970 = alloca i64
  %t5973 = alloca i64
  %t5975 = alloca i64
  %t5977 = alloca i64
  %t5982 = alloca i64
  %t5990 = alloca i64
  %t5992 = alloca i64
  %t5996 = alloca i64
  %t5998 = alloca i64
  %t5999 = alloca i64
  %t6003 = alloca i64
  %t6008 = alloca i64
  %t6016 = alloca i64
  %t6011 = alloca i64
  %t6018 = alloca i64
  %t6020 = alloca i64
  %t6024 = alloca i64
  %t6025 = alloca i64
  %t6029 = alloca i64
  %t6033 = alloca i64
  %t6035 = alloca i64
  %t6037 = alloca i64
  %t6038 = alloca i64
  %t6043 = alloca i64
  %t6051 = alloca i64
  %t6046 = alloca i64
  %t6053 = alloca i64
  %t6056 = alloca i64
  %t6057 = alloca i64
  %t6061 = alloca i64
  %t6064 = alloca i64
  %t6067 = alloca i64
  %t6069 = alloca i64
  %t6072 = alloca i64
  %t6073 = alloca i64
  %t6077 = alloca i64
  %t6080 = alloca i64
  %t6082 = alloca i64
  %t6086 = alloca i64
  %t6089 = alloca i64
  %t6091 = alloca i64
  %t6093 = alloca i64
  %t6098 = alloca i64
  %t6100 = alloca i64
  %t6105 = alloca i64
  %t6109 = alloca i64
  %t6112 = alloca i64
  %t6115 = alloca i64
  %t6116 = alloca i64
  %t6120 = alloca i64
  %t6123 = alloca i64
  %t6125 = alloca i64
  %t6126 = alloca i64
  %t6130 = alloca i64
  %t6134 = alloca i64
  %t6137 = alloca i64
  %t6140 = alloca i64
  %t6142 = alloca i64
  %t6144 = alloca i64
  %t6146 = alloca i64
  %t6148 = alloca i64
  %t6152 = alloca i64
  %t6153 = alloca i64
  %t6157 = alloca i64
  %t6161 = alloca i64
  %t6164 = alloca i64
  %t6167 = alloca i64
  %t6169 = alloca i64
  %t6172 = alloca i64
  %t6175 = alloca i64
  %t6177 = alloca i64
  %t6181 = alloca i64
  %t6182 = alloca i64
  %t6186 = alloca i64
  %t6189 = alloca i64
  %t6190 = alloca i64
  %t6194 = alloca i64
  %t5985 = alloca i64
  %t6197 = alloca i64
  store i64 %a130, ptr %t5874
  store i64 %a131, ptr %t5875
  store i64 %a132, ptr %t5876
  %r5877 = load i64, ptr %t5874
  store i64 %r5877, ptr %t5878
  %r5879 = load i64, ptr %t5878
  %r5880 = call i64 @rt_vec_obj(i64 %r5879)
  store i64 %r5880, ptr %t5881
  %r5882 = load i64, ptr %t5881
  %r5883 = call i64 @rt_peek(i64 %r5882)
  store i64 %r5883, ptr %t5884
  %r5885 = load i64, ptr %t5884
  store i64 %r5885, ptr %t5886
  %r5887 = load i64, ptr %t5875
  store i64 %r5887, ptr %t5888
  store i64 0, ptr %t5889
  %r5890 = load i64, ptr %t5888
  %r5891 = load i64, ptr %t5889
  %r5892 = icmp slt i64 %r5890, %r5891
  %r5893 = zext i1 %r5892 to i64
  store i64 %r5893, ptr %t5894
  %r5895 = load i64, ptr %t5894
  store i64 %r5895, ptr %t5896
  %r5897 = load i64, ptr %t5896
  %r5898 = icmp ne i64 %r5897, 0
  br i1 %r5898, label %L5900, label %L5899
L5899:
  %r5901 = load i64, ptr %t5876
  store i64 %r5901, ptr %t5902
  %r5903 = load i64, ptr %t5875
  store i64 %r5903, ptr %t5904
  %r5905 = load i64, ptr %t5902
  %r5906 = load i64, ptr %t5904
  %r5907 = icmp slt i64 %r5905, %r5906
  %r5908 = zext i1 %r5907 to i64
  store i64 %r5908, ptr %t5909
  %r5910 = load i64, ptr %t5909
  store i64 %r5910, ptr %t5896
  br label %L5900
L5900:
  %r5911 = load i64, ptr %t5896
  store i64 %r5911, ptr %t5912
  %r5913 = load i64, ptr %t5912
  %r5914 = icmp ne i64 %r5913, 0
  br i1 %r5914, label %L5916, label %L5915
L5915:
  %r5917 = load i64, ptr %t5876
  store i64 %r5917, ptr %t5918
  %r5919 = load i64, ptr %t5886
  store i64 %r5919, ptr %t5920
  %r5921 = load i64, ptr %t5918
  %r5922 = load i64, ptr %t5920
  %r5923 = icmp sgt i64 %r5921, %r5922
  %r5924 = zext i1 %r5923 to i64
  store i64 %r5924, ptr %t5925
  %r5926 = load i64, ptr %t5925
  store i64 %r5926, ptr %t5912
  br label %L5916
L5916:
  %r5927 = load i64, ptr %t5912
  %r5928 = icmp ne i64 %r5927, 0
  store i64 zeroinitializer, ptr %t5929
  br i1 %r5928, label %L5930, label %L5932
L5930:
  %r5933 = call i64 @rt_m_prefix()
  store i64 %r5933, ptr %t5934
  %r5935 = call i64 @rt_m_slice()
  store i64 %r5935, ptr %t5936
  %r5937 = call i64 @rt_die()
  store i64 %r5937, ptr %t5938
  store i64 0, ptr %t5929
  br label %L5932
L5932:
  %r5939 = load i64, ptr %t5874
  store i64 %r5939, ptr %t5940
  %r5941 = load i64, ptr %t5940
  %r5942 = call i64 @rt_v_slot(i64 %r5941)
  store i64 %r5942, ptr %t5943
  store i64 24, ptr %t5944
  %r5945 = load i64, ptr %t5943
  %r5946 = load i64, ptr %t5944
  %r5947 = call i64 @rt_wadd(i64 %r5945, i64 %r5946, i64 7)
  store i64 %r5947, ptr %t5948
  %r5949 = load i64, ptr %t5948
  %r5950 = call i64 @rt_peek(i64 %r5949)
  store i64 %r5950, ptr %t5951
  %r5952 = load i64, ptr %t5951
  store i64 %r5952, ptr %t5953
  %r5954 = call i64 @rt_vec_new()
  store i64 %r5954, ptr %t5955
  %r5956 = load i64, ptr %t5955
  store i64 %r5956, ptr %t5957
  %r5958 = load i64, ptr %t5957
  store i64 %r5958, ptr %t5959
  %r5960 = load i64, ptr %t5959
  %r5961 = call i64 @rt_v_slot(i64 %r5960)
  store i64 %r5961, ptr %t5962
  store i64 24, ptr %t5963
  %r5964 = load i64, ptr %t5962
  %r5965 = load i64, ptr %t5963
  %r5966 = call i64 @rt_wadd(i64 %r5964, i64 %r5965, i64 7)
  store i64 %r5966, ptr %t5967
  %r5968 = load i64, ptr %t5967
  %r5969 = load i64, ptr %t5953
  store i64 %r5969, ptr %t5970
  %r5971 = load i64, ptr %t5970
  %r5972 = call i64 @rt_poke(i64 %r5968,i64 %r5971)
  store i64 %r5972, ptr %t5973
  %r5974 = load i64, ptr %t5876
  store i64 %r5974, ptr %t5975
  %r5976 = load i64, ptr %t5875
  store i64 %r5976, ptr %t5977
  %r5978 = load i64, ptr %t5975
  %r5979 = load i64, ptr %t5977
  %r5980 = icmp sgt i64 %r5978, %r5979
  %r5981 = zext i1 %r5980 to i64
  store i64 %r5981, ptr %t5982
  %r5983 = load i64, ptr %t5982
  %r5984 = icmp ne i64 %r5983, 0
  store i64 zeroinitializer, ptr %t5985
  br i1 %r5984, label %L5986, label %L5988
L5986:
  %r5989 = load i64, ptr %t5876
  store i64 %r5989, ptr %t5990
  %r5991 = load i64, ptr %t5875
  store i64 %r5991, ptr %t5992
  %r5993 = load i64, ptr %t5990
  %r5994 = load i64, ptr %t5992
  %r5995 = call i64 @rt_wsub(i64 %r5993, i64 %r5994, i64 7)
  store i64 %r5995, ptr %t5996
  %r5997 = call i64 @rt_max_word()
  store i64 %r5997, ptr %t5998
  store i64 8, ptr %t5999
  %r6000 = load i64, ptr %t5998
  %r6001 = load i64, ptr %t5999
  %r6002 = call i64 @rt_wquotient(i64 %r6000, i64 %r6001, i64 7)
  store i64 %r6002, ptr %t6003
  %r6004 = load i64, ptr %t5996
  %r6005 = load i64, ptr %t6003
  %r6006 = icmp sgt i64 %r6004, %r6005
  %r6007 = zext i1 %r6006 to i64
  store i64 %r6007, ptr %t6008
  %r6009 = load i64, ptr %t6008
  %r6010 = icmp ne i64 %r6009, 0
  store i64 zeroinitializer, ptr %t6011
  br i1 %r6010, label %L6012, label %L6014
L6012:
  %r6015 = call i64 @rt_sv_fail()
  store i64 %r6015, ptr %t6016
  store i64 0, ptr %t6011
  br label %L6014
L6014:
  %r6017 = load i64, ptr %t5876
  store i64 %r6017, ptr %t6018
  %r6019 = load i64, ptr %t5875
  store i64 %r6019, ptr %t6020
  %r6021 = load i64, ptr %t6018
  %r6022 = load i64, ptr %t6020
  %r6023 = call i64 @rt_wsub(i64 %r6021, i64 %r6022, i64 7)
  store i64 %r6023, ptr %t6024
  store i64 8, ptr %t6025
  %r6026 = load i64, ptr %t6024
  %r6027 = load i64, ptr %t6025
  %r6028 = call i64 @rt_wmul(i64 %r6026, i64 %r6027, i64 7)
  store i64 %r6028, ptr %t6029
  %r6030 = load i64, ptr %t6029
  %r6031 = load i64, ptr %t6029
  %r6032 = call i64 @malloc(i64 %r6031)
  store i64 %r6032, ptr %t6033
  %r6034 = load i64, ptr %t6033
  store i64 %r6034, ptr %t6035
  %r6036 = load i64, ptr %t6035
  store i64 %r6036, ptr %t6037
  store i64 0, ptr %t6038
  %r6039 = load i64, ptr %t6037
  %r6040 = load i64, ptr %t6038
  %r6041 = icmp eq i64 %r6039, %r6040
  %r6042 = zext i1 %r6041 to i64
  store i64 %r6042, ptr %t6043
  %r6044 = load i64, ptr %t6043
  %r6045 = icmp ne i64 %r6044, 0
  store i64 zeroinitializer, ptr %t6046
  br i1 %r6045, label %L6047, label %L6049
L6047:
  %r6050 = call i64 @rt_sv_fail()
  store i64 %r6050, ptr %t6051
  store i64 0, ptr %t6046
  br label %L6049
L6049:
  %r6052 = load i64, ptr %t5957
  store i64 %r6052, ptr %t6053
  %r6054 = load i64, ptr %t6053
  %r6055 = call i64 @rt_v_slot(i64 %r6054)
  store i64 %r6055, ptr %t6056
  store i64 16, ptr %t6057
  %r6058 = load i64, ptr %t6056
  %r6059 = load i64, ptr %t6057
  %r6060 = call i64 @rt_wadd(i64 %r6058, i64 %r6059, i64 7)
  store i64 %r6060, ptr %t6061
  %r6062 = load i64, ptr %t6061
  %r6063 = load i64, ptr %t6035
  store i64 %r6063, ptr %t6064
  %r6065 = load i64, ptr %t6064
  %r6066 = call i64 @rt_poke(i64 %r6062,i64 %r6065)
  store i64 %r6066, ptr %t6067
  %r6068 = load i64, ptr %t5957
  store i64 %r6068, ptr %t6069
  %r6070 = load i64, ptr %t6069
  %r6071 = call i64 @rt_v_slot(i64 %r6070)
  store i64 %r6071, ptr %t6072
  store i64 8, ptr %t6073
  %r6074 = load i64, ptr %t6072
  %r6075 = load i64, ptr %t6073
  %r6076 = call i64 @rt_wadd(i64 %r6074, i64 %r6075, i64 7)
  store i64 %r6076, ptr %t6077
  %r6078 = load i64, ptr %t6077
  %r6079 = load i64, ptr %t5876
  store i64 %r6079, ptr %t6080
  %r6081 = load i64, ptr %t5875
  store i64 %r6081, ptr %t6082
  %r6083 = load i64, ptr %t6080
  %r6084 = load i64, ptr %t6082
  %r6085 = call i64 @rt_wsub(i64 %r6083, i64 %r6084, i64 7)
  store i64 %r6085, ptr %t6086
  %r6087 = load i64, ptr %t6086
  %r6088 = call i64 @rt_poke(i64 %r6078,i64 %r6087)
  store i64 %r6088, ptr %t6089
  %r6090 = load i64, ptr %t5875
  store i64 %r6090, ptr %t6091
  %r6092 = load i64, ptr %t6091
  store i64 %r6092, ptr %t6093
  br label %L6094
L6094:
  %r6097 = load i64, ptr %t6093
  store i64 %r6097, ptr %t6098
  %r6099 = load i64, ptr %t5876
  store i64 %r6099, ptr %t6100
  %r6101 = load i64, ptr %t6098
  %r6102 = load i64, ptr %t6100
  %r6103 = icmp slt i64 %r6101, %r6102
  %r6104 = zext i1 %r6103 to i64
  store i64 %r6104, ptr %t6105
  %r6106 = load i64, ptr %t6105
  %r6107 = icmp ne i64 %r6106, 0
  br i1 %r6107, label %L6095, label %L6096
L6095:
  %r6108 = load i64, ptr %t5953
  store i64 %r6108, ptr %t6109
  %r6110 = load i64, ptr %t6109
  %r6111 = load i64, ptr %t5874
  store i64 %r6111, ptr %t6112
  %r6113 = load i64, ptr %t6112
  %r6114 = call i64 @rt_v_slot(i64 %r6113)
  store i64 %r6114, ptr %t6115
  store i64 16, ptr %t6116
  %r6117 = load i64, ptr %t6115
  %r6118 = load i64, ptr %t6116
  %r6119 = call i64 @rt_wadd(i64 %r6117, i64 %r6118, i64 7)
  store i64 %r6119, ptr %t6120
  %r6121 = load i64, ptr %t6120
  %r6122 = call i64 @rt_peek(i64 %r6121)
  store i64 %r6122, ptr %t6123
  %r6124 = load i64, ptr %t6093
  store i64 %r6124, ptr %t6125
  store i64 8, ptr %t6126
  %r6127 = load i64, ptr %t6125
  %r6128 = load i64, ptr %t6126
  %r6129 = call i64 @rt_wmul(i64 %r6127, i64 %r6128, i64 7)
  store i64 %r6129, ptr %t6130
  %r6131 = load i64, ptr %t6123
  %r6132 = load i64, ptr %t6130
  %r6133 = call i64 @rt_wadd(i64 %r6131, i64 %r6132, i64 7)
  store i64 %r6133, ptr %t6134
  %r6135 = load i64, ptr %t6134
  %r6136 = call i64 @rt_peek(i64 %r6135)
  store i64 %r6136, ptr %t6137
  %r6138 = load i64, ptr %t6137
  %r6139 = call i64 @rt_vec_copy_elem(i64 %r6110,i64 %r6138)
  store i64 %r6139, ptr %t6140
  %r6141 = load i64, ptr %t6140
  store i64 %r6141, ptr %t6142
  %r6143 = load i64, ptr %t6035
  store i64 %r6143, ptr %t6144
  %r6145 = load i64, ptr %t6093
  store i64 %r6145, ptr %t6146
  %r6147 = load i64, ptr %t5875
  store i64 %r6147, ptr %t6148
  %r6149 = load i64, ptr %t6146
  %r6150 = load i64, ptr %t6148
  %r6151 = call i64 @rt_wsub(i64 %r6149, i64 %r6150, i64 7)
  store i64 %r6151, ptr %t6152
  store i64 8, ptr %t6153
  %r6154 = load i64, ptr %t6152
  %r6155 = load i64, ptr %t6153
  %r6156 = call i64 @rt_wmul(i64 %r6154, i64 %r6155, i64 7)
  store i64 %r6156, ptr %t6157
  %r6158 = load i64, ptr %t6144
  %r6159 = load i64, ptr %t6157
  %r6160 = call i64 @rt_wadd(i64 %r6158, i64 %r6159, i64 7)
  store i64 %r6160, ptr %t6161
  %r6162 = load i64, ptr %t6161
  %r6163 = load i64, ptr %t6142
  store i64 %r6163, ptr %t6164
  %r6165 = load i64, ptr %t6164
  %r6166 = call i64 @rt_poke(i64 %r6162,i64 %r6165)
  store i64 %r6166, ptr %t6167
  %r6168 = load i64, ptr %t5957
  store i64 %r6168, ptr %t6169
  %r6170 = load i64, ptr %t6169
  %r6171 = call i64 @rt_v_slot(i64 %r6170)
  store i64 %r6171, ptr %t6172
  %r6173 = load i64, ptr %t6172
  %r6174 = load i64, ptr %t6093
  store i64 %r6174, ptr %t6175
  %r6176 = load i64, ptr %t5875
  store i64 %r6176, ptr %t6177
  %r6178 = load i64, ptr %t6175
  %r6179 = load i64, ptr %t6177
  %r6180 = call i64 @rt_wsub(i64 %r6178, i64 %r6179, i64 7)
  store i64 %r6180, ptr %t6181
  store i64 1, ptr %t6182
  %r6183 = load i64, ptr %t6181
  %r6184 = load i64, ptr %t6182
  %r6185 = call i64 @rt_wadd(i64 %r6183, i64 %r6184, i64 7)
  store i64 %r6185, ptr %t6186
  %r6187 = load i64, ptr %t6186
  %r6188 = call i64 @rt_poke(i64 %r6173,i64 %r6187)
  store i64 %r6188, ptr %t6189
  store i64 1, ptr %t6190
  %r6191 = load i64, ptr %t6093
  %r6192 = load i64, ptr %t6190
  %r6193 = call i64 @rt_wadd(i64 %r6191, i64 %r6192, i64 7)
  store i64 %r6193, ptr %t6194
  %r6195 = load i64, ptr %t6194
  store i64 %r6195, ptr %t6093
  br label %L6094
L6096:
  store i64 0, ptr %t5985
  br label %L5988
L5988:
  %r6196 = load i64, ptr %t5957
  store i64 %r6196, ptr %t6197
  %r6198 = load i64, ptr %t6197
  ret i64 %r6198
}
define i64 @rt_vec_copy(i64 %a133) {
entry:
  %t6199 = alloca i64
  %t6201 = alloca i64
  %t6203 = alloca i64
  %t6206 = alloca i64
  %t6209 = alloca i64
  %t6212 = alloca i64
  %t6215 = alloca i64
  store i64 %a133, ptr %t6199
  %r6200 = load i64, ptr %t6199
  store i64 %r6200, ptr %t6201
  %r6202 = load i64, ptr %t6201
  store i64 0, ptr %t6203
  %r6204 = load i64, ptr %t6203
  %r6205 = load i64, ptr %t6199
  store i64 %r6205, ptr %t6206
  %r6207 = load i64, ptr %t6206
  %r6208 = call i64 @rt_vec_obj(i64 %r6207)
  store i64 %r6208, ptr %t6209
  %r6210 = load i64, ptr %t6209
  %r6211 = call i64 @rt_peek(i64 %r6210)
  store i64 %r6211, ptr %t6212
  %r6213 = load i64, ptr %t6212
  %r6214 = call i64 @rt_vec_slice(i64 %r6202,i64 %r6204,i64 %r6213)
  store i64 %r6214, ptr %t6215
  %r6216 = load i64, ptr %t6215
  ret i64 %r6216
}
define i64 @rt_box_mem(i64 %a134,i64 %a135) {
entry:
  %t6217 = alloca i64
  %t6218 = alloca i64
  %t6220 = alloca i64
  %t6224 = alloca i64
  %t6226 = alloca i64
  %t6228 = alloca i64
  %t6229 = alloca i64
  %t6234 = alloca i64
  %t6242 = alloca i64
  %t6237 = alloca i64
  %t6243 = alloca i64
  %t6245 = alloca i64
  %t6248 = alloca i64
  %t6249 = alloca i64
  %t6253 = alloca i64
  %t6256 = alloca i64
  %t6258 = alloca i64
  %t6261 = alloca i64
  %t6264 = alloca i64
  %t6270 = alloca i64
  %t6272 = alloca i64
  store i64 %a134, ptr %t6217
  store i64 %a135, ptr %t6218
  %r6219 = load i64, ptr %t6218
  store i64 %r6219, ptr %t6220
  %r6221 = load i64, ptr %t6220
  %r6222 = load i64, ptr %t6220
  %r6223 = call i64 @malloc(i64 %r6222)
  store i64 %r6223, ptr %t6224
  %r6225 = load i64, ptr %t6224
  store i64 %r6225, ptr %t6226
  %r6227 = load i64, ptr %t6226
  store i64 %r6227, ptr %t6228
  store i64 0, ptr %t6229
  %r6230 = load i64, ptr %t6228
  %r6231 = load i64, ptr %t6229
  %r6232 = icmp eq i64 %r6230, %r6231
  %r6233 = zext i1 %r6232 to i64
  store i64 %r6233, ptr %t6234
  %r6235 = load i64, ptr %t6234
  %r6236 = icmp ne i64 %r6235, 0
  store i64 zeroinitializer, ptr %t6237
  br i1 %r6236, label %L6238, label %L6240
L6238:
  %r6241 = call i64 @rt_sv_fail()
  store i64 %r6241, ptr %t6242
  store i64 0, ptr %t6237
  br label %L6240
L6240:
  store i64 10, ptr %t6243
  %r6244 = load i64, ptr %t6243
  store i64 10, ptr %t6245
  %r6246 = load i64, ptr %t6245
  %r6247 = call i64 @rt_st(i64 %r6246)
  store i64 %r6247, ptr %t6248
  store i64 1, ptr %t6249
  %r6250 = load i64, ptr %t6248
  %r6251 = load i64, ptr %t6249
  %r6252 = call i64 @rt_wadd(i64 %r6250, i64 %r6251, i64 7)
  store i64 %r6252, ptr %t6253
  %r6254 = load i64, ptr %t6253
  %r6255 = call i64 @rt_set_st(i64 %r6244,i64 %r6254)
  store i64 %r6255, ptr %t6256
  %r6257 = load i64, ptr %t6226
  store i64 %r6257, ptr %t6258
  %r6259 = load i64, ptr %t6258
  %r6260 = load i64, ptr %t6217
  store i64 %r6260, ptr %t6261
  %r6262 = load i64, ptr %t6261
  %r6263 = load i64, ptr %t6218
  store i64 %r6263, ptr %t6264
  %r6265 = load i64, ptr %t6264
  %r6266 = load i64, ptr %t6258
  %r6267 = load i64, ptr %t6261
  %r6268 = load i64, ptr %t6264
  %r6269 = call i64 @memcpy(i64 %r6266, i64 %r6267, i64 %r6268)
  store i64 %r6269, ptr %t6270
  %r6271 = load i64, ptr %t6226
  store i64 %r6271, ptr %t6272
  %r6273 = load i64, ptr %t6272
  ret i64 %r6273
}
define i64 @rt_box_free(i64 %a136) {
entry:
  %t6274 = alloca i64
  %t6276 = alloca i64
  %t6279 = alloca i64
  %t6281 = alloca i64
  %t6284 = alloca i64
  %t6285 = alloca i64
  %t6289 = alloca i64
  %t6292 = alloca i64
  %t6293 = alloca i64
  store i64 %a136, ptr %t6274
  %r6275 = load i64, ptr %t6274
  store i64 %r6275, ptr %t6276
  %r6277 = load i64, ptr %t6276
  %r6278 = load i64, ptr %t6276
  call void @free(i64 %r6278)
  store i64 10, ptr %t6279
  %r6280 = load i64, ptr %t6279
  store i64 10, ptr %t6281
  %r6282 = load i64, ptr %t6281
  %r6283 = call i64 @rt_st(i64 %r6282)
  store i64 %r6283, ptr %t6284
  store i64 1, ptr %t6285
  %r6286 = load i64, ptr %t6284
  %r6287 = load i64, ptr %t6285
  %r6288 = call i64 @rt_wsub(i64 %r6286, i64 %r6287, i64 7)
  store i64 %r6288, ptr %t6289
  %r6290 = load i64, ptr %t6289
  %r6291 = call i64 @rt_set_st(i64 %r6280,i64 %r6290)
  store i64 %r6291, ptr %t6292
  store i64 0, ptr %t6293
  %r6294 = load i64, ptr %t6293
  ret i64 %r6294
}
define i64 @rt_set_hooks(i64 %a137,i64 %a138) {
entry:
  %t6295 = alloca i64
  %t6296 = alloca i64
  %t6297 = alloca i64
  %t6300 = alloca i64
  %t6303 = alloca i64
  %t6304 = alloca i64
  %t6307 = alloca i64
  %t6310 = alloca i64
  store i64 %a137, ptr %t6295
  store i64 %a138, ptr %t6296
  store i64 11, ptr %t6297
  %r6298 = load i64, ptr %t6297
  %r6299 = load i64, ptr %t6295
  store i64 %r6299, ptr %t6300
  %r6301 = load i64, ptr %t6300
  %r6302 = call i64 @rt_set_st(i64 %r6298,i64 %r6301)
  store i64 %r6302, ptr %t6303
  store i64 12, ptr %t6304
  %r6305 = load i64, ptr %t6304
  %r6306 = load i64, ptr %t6296
  store i64 %r6306, ptr %t6307
  %r6308 = load i64, ptr %t6307
  %r6309 = call i64 @rt_set_st(i64 %r6305,i64 %r6308)
  store i64 %r6309, ptr %t6310
  ret i64 0
}
define i64 @rt_runtime_init() {
entry:
  %t6312 = alloca i64
  %t6314 = alloca i64
  %t6316 = alloca i64
  %t6317 = alloca i64
  %t6322 = alloca i64
  %t6329 = alloca i64
  %t6331 = alloca i64
  %t6334 = alloca i64
  %t6325 = alloca i64
  %r6311 = call i64 @tr_stats_wanted()
  store i64 %r6311, ptr %t6312
  %r6313 = load i64, ptr %t6312
  store i64 %r6313, ptr %t6314
  %r6315 = load i64, ptr %t6314
  store i64 %r6315, ptr %t6316
  store i64 0, ptr %t6317
  %r6318 = load i64, ptr %t6316
  %r6319 = load i64, ptr %t6317
  %r6320 = icmp ne i64 %r6318, %r6319
  %r6321 = zext i1 %r6320 to i64
  store i64 %r6321, ptr %t6322
  %r6323 = load i64, ptr %t6322
  %r6324 = icmp ne i64 %r6323, 0
  store i64 zeroinitializer, ptr %t6325
  br i1 %r6324, label %L6326, label %L6328
L6326:
  store i64 13, ptr %t6329
  %r6330 = load i64, ptr %t6329
  store i64 1, ptr %t6331
  %r6332 = load i64, ptr %t6331
  %r6333 = call i64 @rt_set_st(i64 %r6330,i64 %r6332)
  store i64 %r6333, ptr %t6334
  call void @tr_at_exit()
  store i64 0, ptr %t6325
  br label %L6328
L6328:
  %r6335 = load i64, ptr %t6325
  ret i64 %r6335
}
define i64 @rt_set_stats(i64 %a139) {
entry:
  %t6336 = alloca i64
  %t6337 = alloca i64
  %t6340 = alloca i64
  %t6343 = alloca i64
  store i64 %a139, ptr %t6336
  store i64 13, ptr %t6337
  %r6338 = load i64, ptr %t6337
  %r6339 = load i64, ptr %t6336
  store i64 %r6339, ptr %t6340
  %r6341 = load i64, ptr %t6340
  %r6342 = call i64 @rt_set_st(i64 %r6338,i64 %r6341)
  store i64 %r6342, ptr %t6343
  ret i64 0
}
define i64 @rt_runtime_finish() {
entry:
  %t6344 = alloca i64
  %t6347 = alloca i64
  %t6348 = alloca i64
  %t6353 = alloca i64
  %t6356 = alloca i64
  %t6362 = alloca i64
  %t6363 = alloca i64
  %t6366 = alloca i64
  %t6369 = alloca i64
  %t6371 = alloca i64
  %t6372 = alloca i64
  %t6375 = alloca i64
  %t6378 = alloca i64
  %t6380 = alloca i64
  %t6381 = alloca i64
  %t6384 = alloca i64
  %t6387 = alloca i64
  %t6389 = alloca i64
  %t6390 = alloca i64
  %t6393 = alloca i64
  %t6396 = alloca i64
  %t6398 = alloca i64
  %t6399 = alloca i64
  %t6402 = alloca i64
  %t6405 = alloca i64
  %t6406 = alloca i64
  %t6409 = alloca i64
  store i64 13, ptr %t6344
  %r6345 = load i64, ptr %t6344
  %r6346 = call i64 @rt_st(i64 %r6345)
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
  ret i64 0
L6360:
  store i64 0, ptr %t6356
  br label %L6359
L6359:
  %r6361 = call i64 @rt_m_stats_a()
  store i64 %r6361, ptr %t6362
  store i64 4, ptr %t6363
  %r6364 = load i64, ptr %t6363
  %r6365 = call i64 @rt_st(i64 %r6364)
  store i64 %r6365, ptr %t6366
  %r6367 = load i64, ptr %t6366
  %r6368 = call i64 @rt_err_int(i64 %r6367)
  store i64 %r6368, ptr %t6369
  %r6370 = call i64 @rt_m_stats_b()
  store i64 %r6370, ptr %t6371
  store i64 9, ptr %t6372
  %r6373 = load i64, ptr %t6372
  %r6374 = call i64 @rt_st(i64 %r6373)
  store i64 %r6374, ptr %t6375
  %r6376 = load i64, ptr %t6375
  %r6377 = call i64 @rt_err_int(i64 %r6376)
  store i64 %r6377, ptr %t6378
  %r6379 = call i64 @rt_m_stats_c()
  store i64 %r6379, ptr %t6380
  store i64 10, ptr %t6381
  %r6382 = load i64, ptr %t6381
  %r6383 = call i64 @rt_st(i64 %r6382)
  store i64 %r6383, ptr %t6384
  %r6385 = load i64, ptr %t6384
  %r6386 = call i64 @rt_err_int(i64 %r6385)
  store i64 %r6386, ptr %t6387
  %r6388 = call i64 @rt_m_stats_d()
  store i64 %r6388, ptr %t6389
  store i64 1, ptr %t6390
  %r6391 = load i64, ptr %t6390
  %r6392 = call i64 @rt_st(i64 %r6391)
  store i64 %r6392, ptr %t6393
  %r6394 = load i64, ptr %t6393
  %r6395 = call i64 @rt_err_int(i64 %r6394)
  store i64 %r6395, ptr %t6396
  %r6397 = call i64 @rt_m_stats_b()
  store i64 %r6397, ptr %t6398
  store i64 6, ptr %t6399
  %r6400 = load i64, ptr %t6399
  %r6401 = call i64 @rt_st(i64 %r6400)
  store i64 %r6401, ptr %t6402
  %r6403 = load i64, ptr %t6402
  %r6404 = call i64 @rt_err_int(i64 %r6403)
  store i64 %r6404, ptr %t6405
  store i64 10, ptr %t6406
  %r6407 = load i64, ptr %t6406
  %r6408 = call i64 @rt_err(i64 %r6407)
  store i64 %r6408, ptr %t6409
  ret i64 0
}
@train_zero = private constant [1 x i64] zeroinitializer

