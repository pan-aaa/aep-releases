.method private final m(Ljava/lang/String;Landroid/os/Bundle;Lcom/tencent/qqmusic/third/api/contract/IQQMusicApiCallback;)Landroid/os/Bundle;
    .registers 20

    .line 1
    move-object/from16 v1, p0

    .line 2
    .line 3
    move-object/from16 v0, p1

    .line 4
    .line 5
    move-object/from16 v6, p2

    .line 6
    .line 7
    move-object/from16 v8, p3

    .line 8
    .line 9
    const/4 v2, 0x2

    .line 10
    const/4 v9, 0x0

    .line 11
    const/4 v10, 0x3

    .line 12
    sget-object v3, Lcom/tencent/qqmusic/sword/SwordSwitches;->switches1:[B

    .line 13
    .line 14
    const/4 v11, 0x1

    .line 15
    if-eqz v3, :cond_2e

    .line 16
    .line 17
    const/16 v4, 0x28a

    .line 18
    .line 19
    aget-byte v3, v3, v4

    .line 20
    .line 21
    and-int/2addr v3, v11

    .line 22
    if-lez v3, :cond_2e

    .line 23
    .line 24
    new-array v3, v10, [Ljava/lang/Object;

    .line 25
    .line 26
    aput-object v0, v3, v9

    .line 27
    .line 28
    aput-object v6, v3, v11

    .line 29
    .line 30
    aput-object v8, v3, v2

    .line 31
    .line 32
    const/16 v4, 0x1451

    .line 33
    .line 34
    invoke-static {v3, v1, v4}, Lcom/tencent/qqmusic/sword/SwordProxy;->proxyMoreArgs([Ljava/lang/Object;Ljava/lang/Object;I)Lcom/tencent/qqmusic/sword/SwordProxyResult;

    .line 35
    .line 36
    .line 37
    move-result-object v3

    .line 38
    iget-boolean v4, v3, Lcom/tencent/qqmusic/sword/SwordProxyResult;->isSupported:Z

    .line 39
    .line 40
    if-eqz v4, :cond_2e

    .line 41
    .line 42
    iget-object v0, v3, Lcom/tencent/qqmusic/sword/SwordProxyResult;->result:Ljava/lang/Object;

    .line 43
    .line 44
    check-cast v0, Landroid/os/Bundle;

    .line 45
    .line 46
    return-object v0

    .line 47
    :cond_2e
    new-instance v3, Ljava/lang/StringBuilder;

    .line 48
    .line 49
    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    .line 50
    .line 51
    .line 52
    const-string v4, "[dispatch] dispatch action: "

    .line 53
    .line 54
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 55
    .line 56
    .line 57
    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 58
    .line 59
    .line 60
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 61
    .line 62
    .line 63
    move-result-object v3

    .line 64
    const-string v12, "QQMusicApiImpl"

    .line 65
    .line 66
    invoke-static {v12, v3}, Lcom/tencent/qqmusic/innovation/common/logging/MLog;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 67
    .line 68
    .line 69
    new-instance v13, Landroid/os/Bundle;

    .line 70
    .line 71
    invoke-direct {v13}, Landroid/os/Bundle;-><init>()V

    .line 72
    .line 73
    .line 74
    invoke-direct/range {p0 .. p0}, Lcom/tencent/qqmusiccar/third/api/QQMusicApiImpl;->n()Lcom/tencent/qqmusic/third/api/component/IActionDispatcher;

    .line 75
    .line 76
    .line 77
    move-result-object v3

    .line 78
    :try_start_4d
    const-string v4, "hi"

    .line 79
    .line 80
    invoke-virtual {v4, v0}, Ljava/lang/String;->compareTo(Ljava/lang/String;)I

    .line 81
    .line 82
    .line 83
    move-result v4

    .line 84
    if-nez v4, :cond_69

    .line 85
    .line 86
    invoke-direct {v1, v6}, Lcom/tencent/qqmusiccar/third/api/QQMusicApiImpl;->p(Landroid/os/Bundle;)V

    .line 87
    .line 88
    .line 89
    goto :goto_69

    .line 90
    :catchall_59
    move-exception v0

    .line 91
    move-object v14, v0

    .line 92
    goto/16 :goto_10a

    .line 93
    .line 94
    :catch_5d
    move-exception v0

    .line 95
    move-object v14, v0

    .line 96
    goto/16 :goto_122

    .line 97
    .line 98
    :catch_61
    move-exception v0

    .line 99
    move-object v14, v0

    .line 100
    goto/16 :goto_13b

    .line 101
    .line 102
    :catch_65
    move-exception v0

    .line 103
    move-object v14, v0

    .line 104
    goto/16 :goto_153

    .line 105
    .line 106
    :cond_69
    :goto_69
    invoke-direct/range {p0 .. p1}, Lcom/tencent/qqmusiccar/third/api/QQMusicApiImpl;->q(Ljava/lang/String;)Z

    .line 107
    .line 108
    .line 109
    move-result v4

    .line 110
    if-eqz v4, :cond_78

    .line 111
    .line 112
    invoke-static {}, Lcom/tencent/config/QQMusicConfig;->m()Z

    .line 113
    .line 114
    .line 115
    move-result v4

    .line 116
    if-eqz v4, :cond_78

    .line 117
    .line 118
    invoke-direct {v1, v6}, Lcom/tencent/qqmusiccar/third/api/QQMusicApiImpl;->r(Landroid/os/Bundle;)V

    .line 119
    .line 120
    .line 121
    :cond_78
    const-wide/16 v4, 0x2710

    .line 122
    .line 123
    invoke-direct {v1, v4, v5}, Lcom/tencent/qqmusiccar/third/api/QQMusicApiImpl;->c(J)Z

    .line 124
    .line 125
    .line 126
    move-result v4

    .line 127
    const/4 v14, 0x0

    .line 128
    if-nez v4, :cond_8a

    .line 129
    .line 130
    const-string v0, "Timeout caused by waiting for main process"

    .line 131
    .line 132
    const/16 v2, 0x9

    .line 133
    .line 134
    :goto_85
    move-object v15, v14

    .line 135
    move-object v14, v0

    .line 136
    move-object v0, v15

    .line 137
    goto/16 :goto_17f

    .line 138
    .line 139
    :cond_8a
    if-nez v3, :cond_8f

    .line 140
    .line 141
    const-string v0, "Api is not initialized! Maybe QQMusic failed to create api interfaces!"

    .line 142
    .line 143
    goto :goto_85

    .line 144
    :cond_8f
    const-string v2, "report"

    .line 145
    .line 146
    invoke-virtual {v2, v0}, Ljava/lang/String;->compareTo(Ljava/lang/String;)I

    .line 147
    .line 148
    .line 149
    move-result v2

    .line 150
    if-nez v2, :cond_b6

    .line 151
    .line 152
    if-eqz v8, :cond_aa

    .line 153
    .line 154
    iget-object v4, v1, Lcom/tencent/qqmusiccar/third/api/QQMusicApiImpl;->e:Lcom/tencent/qqmusiccar/third/api/apiImpl/ApiMethodsImpl;

    .line 155
    .line 156
    move-object v2, v3

    .line 157
    move-object v3, v4

    .line 158
    move-object v4, v13

    .line 159
    move-object/from16 v5, p1

    .line 160
    .line 161
    move-object/from16 v6, p2

    .line 162
    .line 163
    move-object/from16 v7, p3

    .line 164
    .line 165
    invoke-interface/range {v2 .. v7}, Lcom/tencent/qqmusic/third/api/component/IActionDispatcher;->dispatch(Lcom/tencent/qqmusic/third/api/contract/Methods;Landroid/os/Bundle;Ljava/lang/String;Landroid/os/Bundle;Lcom/tencent/qqmusic/third/api/contract/IQQMusicApiCallback;)V

    .line 166
    .line 167
    .line 168
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 169
    .line 170
    goto :goto_ab

    .line 171
    :cond_aa
    move-object v0, v14

    .line 172
    :goto_ab
    if-nez v0, :cond_b2

    .line 173
    .line 174
    const-string v0, "callback is null!"

    .line 175
    .line 176
    invoke-static {v12, v0}, Lcom/tencent/qqmusic/innovation/common/logging/MLog;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 177
    .line 178
    .line 179
    :cond_b2
    :goto_b2
    move-object v0, v14

    .line 180
    const/4 v2, 0x0

    .line 181
    goto/16 :goto_17f

    .line 182
    .line 183
    :cond_b6
    const-string v2, "verify"

    .line 184
    .line 185
    invoke-static {v2, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 186
    .line 187
    .line 188
    move-result v2

    .line 189
    if-eqz v2, :cond_cb

    .line 190
    .line 191
    invoke-direct {v1, v6, v8}, Lcom/tencent/qqmusiccar/third/api/QQMusicApiImpl;->l(Landroid/os/Bundle;Lcom/tencent/qqmusic/third/api/contract/IQQMusicApiCallback;)I

    .line 192
    .line 193
    .line 194
    move-result v2

    .line 195
    const/16 v0, 0xc

    .line 196
    .line 197
    if-ne v2, v0, :cond_c9

    .line 198
    .line 199
    const-string v0, "Privacy policy not agreed!"

    .line 200
    .line 201
    goto :goto_85

    .line 202
    :cond_c9
    move-object v0, v14

    .line 203
    goto :goto_85

    .line 204
    :cond_cb
    invoke-direct/range {p0 .. p0}, Lcom/tencent/qqmusiccar/third/api/QQMusicApiImpl;->j()Z

    .line 205
    .line 206
    .line 207
    move-result v2

    .line 208
    if-nez v2, :cond_d5

    .line 209
    .line 210
    const-string v0, "No permission!"

    .line 211
    .line 212
    const/4 v2, 0x5

    .line 213
    goto :goto_85

    .line 214
    :cond_d5
    invoke-direct/range {p0 .. p1}, Lcom/tencent/qqmusiccar/third/api/QQMusicApiImpl;->d(Ljava/lang/String;)Z

    .line 215
    .line 216
    .line 217
    move-result v2

    .line 218
    if-nez v2, :cond_e0

    .line 219
    .line 220
    const-string v0, "Api is not ready! Try to call method later!"

    .line 221
    .line 222
    const/16 v2, 0xb

    .line 223
    .line 224
    goto :goto_85

    .line 225
    :cond_e0
    sget-object v2, Lcom/tencent/qqmusiccar/third/ThirdManagerProxy;->b:Lcom/tencent/qqmusiccar/third/IThirdManager;

    .line 226
    .line 227
    invoke-virtual {v2, v13, v0, v6, v8}, Lcom/tencent/qqmusiccar/third/IThirdManager;->b(Landroid/os/Bundle;Ljava/lang/String;Landroid/os/Bundle;Lcom/tencent/qqmusic/third/api/contract/IQQMusicApiCallback;)Z

    .line 228
    .line 229
    .line 230
    move-result v2

    .line 231
    if-eqz v2, :cond_ee

    .line 232
    .line 233
    sget-object v2, Lcom/tencent/qqmusiccar/third/api/LogQQMusicApiCallback;->e:Lcom/tencent/qqmusiccar/third/api/LogQQMusicApiCallback$Companion;

    .line 234
    .line 235
    invoke-virtual {v2, v0, v6, v13}, Lcom/tencent/qqmusiccar/third/api/LogQQMusicApiCallback$Companion;->c(Ljava/lang/String;Landroid/os/Bundle;Landroid/os/Bundle;)V

    .line 236
    .line 237
    .line 238
    goto :goto_b2

    .line 239
    :cond_ee
    if-nez v8, :cond_fb

    .line 240
    .line 241
    iget-object v2, v1, Lcom/tencent/qqmusiccar/third/api/QQMusicApiImpl;->e:Lcom/tencent/qqmusiccar/third/api/apiImpl/ApiMethodsImpl;

    .line 242
    .line 243
    invoke-interface {v3, v2, v13, v0, v6}, Lcom/tencent/qqmusic/third/api/component/IActionDispatcher;->dispatch(Lcom/tencent/qqmusic/third/api/contract/Methods;Landroid/os/Bundle;Ljava/lang/String;Landroid/os/Bundle;)V

    .line 244
    .line 245
    .line 246
    sget-object v2, Lcom/tencent/qqmusiccar/third/api/LogQQMusicApiCallback;->e:Lcom/tencent/qqmusiccar/third/api/LogQQMusicApiCallback$Companion;

    .line 247
    .line 248
    invoke-virtual {v2, v0, v6, v13}, Lcom/tencent/qqmusiccar/third/api/LogQQMusicApiCallback$Companion;->c(Ljava/lang/String;Landroid/os/Bundle;Landroid/os/Bundle;)V

    .line 249
    .line 250
    .line 251
    goto :goto_b2

    .line 252
    :cond_fb
    iget-object v4, v1, Lcom/tencent/qqmusiccar/third/api/QQMusicApiImpl;->e:Lcom/tencent/qqmusiccar/third/api/apiImpl/ApiMethodsImpl;

    .line 253
    .line 254
    move-object v2, v3

    .line 255
    move-object v3, v4

    .line 256
    move-object v4, v13

    .line 257
    move-object/from16 v5, p1

    .line 258
    .line 259
    move-object/from16 v6, p2

    .line 260
    .line 261
    move-object/from16 v7, p3

    .line 262
    .line 263
    invoke-interface/range {v2 .. v7}, Lcom/tencent/qqmusic/third/api/component/IActionDispatcher;->dispatch(Lcom/tencent/qqmusic/third/api/contract/Methods;Landroid/os/Bundle;Ljava/lang/String;Landroid/os/Bundle;Lcom/tencent/qqmusic/third/api/contract/IQQMusicApiCallback;)V
    :try_end_109
    .catch Lcom/tencent/qqmusic/third/api/component/ActionNotSupportedException; {:try_start_4d .. :try_end_109} :catch_65
    .catch Ljava/lang/IllegalArgumentException; {:try_start_4d .. :try_end_109} :catch_61
    .catch Ljava/lang/InterruptedException; {:try_start_4d .. :try_end_109} :catch_5d
    .catchall {:try_start_4d .. :try_end_109} :catchall_59

    .line 264
    .line 265
    .line 266
    goto :goto_b2

    .line 267
    :goto_10a
    invoke-virtual {v14}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    .line 268
    .line 269
    .line 270
    move-result-object v0

    .line 271
    new-instance v2, Ljava/lang/StringBuilder;

    .line 272
    .line 273
    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    .line 274
    .line 275
    .line 276
    const-string v3, "Unknown exception: "

    .line 277
    .line 278
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 279
    .line 280
    .line 281
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 282
    .line 283
    .line 284
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 285
    .line 286
    .line 287
    move-result-object v0

    .line 288
    const/4 v2, 0x1

    .line 289
    goto/16 :goto_85

    .line 290
    .line 291
    :goto_122
    invoke-virtual {v14}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    .line 292
    .line 293
    .line 294
    move-result-object v0

    .line 295
    new-instance v2, Ljava/lang/StringBuilder;

    .line 296
    .line 297
    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    .line 298
    .line 299
    .line 300
    const-string v3, "Interrupted: "

    .line 301
    .line 302
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 303
    .line 304
    .line 305
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 306
    .line 307
    .line 308
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 309
    .line 310
    .line 311
    move-result-object v0

    .line 312
    const/16 v2, 0x8

    .line 313
    .line 314
    goto/16 :goto_85

    .line 315
    .line 316
    :goto_13b
    invoke-virtual {v14}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    .line 317
    .line 318
    .line 319
    move-result-object v0

    .line 320
    new-instance v2, Ljava/lang/StringBuilder;

    .line 321
    .line 322
    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    .line 323
    .line 324
    .line 325
    const-string v3, "Illegal argument: "

    .line 326
    .line 327
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 328
    .line 329
    .line 330
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 331
    .line 332
    .line 333
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 334
    .line 335
    .line 336
    move-result-object v0

    .line 337
    const/4 v2, 0x4

    .line 338
    goto/16 :goto_85

    .line 339
    .line 340
    :goto_153
    invoke-virtual {v14}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    .line 341
    .line 342
    .line 343
    move-result-object v0

    .line 344
    if-nez v8, :cond_15c

    .line 345
    .line 346
    const-string v2, "sync"

    .line 347
    .line 348
    goto :goto_15e

    .line 349
    :cond_15c
    const-string v2, "async"

    .line 350
    .line 351
    :goto_15e
    new-instance v3, Ljava/lang/StringBuilder;

    .line 352
    .line 353
    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    .line 354
    .line 355
    .line 356
    const-string v4, "Action ["

    .line 357
    .line 358
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 359
    .line 360
    .line 361
    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 362
    .line 363
    .line 364
    const-string v0, "] is not supported in "

    .line 365
    .line 366
    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 367
    .line 368
    .line 369
    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 370
    .line 371
    .line 372
    const-string v0, " execution"

    .line 373
    .line 374
    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 375
    .line 376
    .line 377
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 378
    .line 379
    .line 380
    move-result-object v0

    .line 381
    const/4 v2, 0x3

    .line 382
    goto/16 :goto_85

    .line 383
    .line 384
    :goto_17f
    const-string v3, "version"

    .line 385
    .line 386
    invoke-static {}, Lcom/tencent/config/QQMusicConfig;->a()I

    .line 387
    .line 388
    .line 389
    move-result v4

    .line 390
    invoke-virtual {v13, v3, v4}, Landroid/os/BaseBundle;->putInt(Ljava/lang/String;I)V

    .line 391
    .line 392
    .line 393
    const-string v3, "code"

    .line 394
    .line 395
    invoke-virtual {v13, v3, v2}, Landroid/os/BaseBundle;->putInt(Ljava/lang/String;I)V

    .line 396
    .line 397
    .line 398
    if-nez v2, :cond_195

    .line 399
    .line 400
    const-string v0, "[dispatch] dispatch succeeded."

    .line 401
    .line 402
    invoke-static {v12, v0}, Lcom/tencent/qqmusic/innovation/common/logging/MLog;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 403
    .line 404
    .line 405
    goto :goto_1b6

    .line 406
    :cond_195
    const-string v3, "error"

    .line 407
    .line 408
    invoke-virtual {v13, v3, v14}, Landroid/os/BaseBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 409
    .line 410
    .line 411
    new-instance v3, Ljava/lang/StringBuilder;

    .line 412
    .line 413
    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    .line 414
    .line 415
    .line 416
    const-string v4, "[dispatch] dispatch error: "

    .line 417
    .line 418
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 419
    .line 420
    .line 421
    invoke-virtual {v3, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 422
    .line 423
    .line 424
    const-string v4, ". code: "

    .line 425
    .line 426
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 427
    .line 428
    .line 429
    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 430
    .line 431
    .line 432
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 433
    .line 434
    .line 435
    move-result-object v2

    .line 436
    invoke-static {v12, v2, v0}, Lcom/tencent/qqmusic/innovation/common/logging/MLog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 437
    .line 438
    .line 439
    :goto_1b6
    return-object v13
.end method
