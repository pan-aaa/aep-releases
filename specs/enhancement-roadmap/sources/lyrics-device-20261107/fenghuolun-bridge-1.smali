.method private final handleCommand(Landroid/content/Intent;)V
    .registers 13

    .line 1
    invoke-virtual {p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    .line 2
    .line 3
    .line 4
    move-result-object v1

    .line 5
    if-eqz v1, :cond_3cf

    .line 6
    .line 7
    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    .line 8
    .line 9
    .line 10
    move-result v2

    .line 11
    const-string v3, "FloatBridgeService"

    .line 12
    .line 13
    const-wide/16 v4, 0x0

    .line 14
    .line 15
    const/4 v6, 0x0

    .line 16
    const-string v7, ""

    .line 17
    .line 18
    const/4 v8, 0x2

    .line 19
    const/4 v9, 0x0

    .line 20
    sparse-switch v2, :sswitch_data_3d0

    .line 21
    .line 22
    .line 23
    goto/16 :goto_3cf

    .line 24
    .line 25
    :sswitch_18
    const-string v2, "com.fenghuolun.audio.player.UPDATE_LYRIC_FULL"

    .line 26
    .line 27
    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 28
    .line 29
    .line 30
    move-result v1

    .line 31
    if-nez v1, :cond_22

    .line 32
    .line 33
    goto/16 :goto_3cf

    .line 34
    .line 35
    :cond_22
    const-string v1, "lyricFull"

    .line 36
    .line 37
    invoke-virtual {p1, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    .line 38
    .line 39
    .line 40
    move-result-object v0

    .line 41
    if-nez v0, :cond_2b

    .line 42
    .line 43
    goto :goto_2c

    .line 44
    :cond_2b
    move-object v7, v0

    .line 45
    :goto_2c
    invoke-virtual {v7}, Ljava/lang/String;->length()I

    .line 46
    .line 47
    .line 48
    move-result v0

    .line 49
    new-instance v1, Ljava/lang/StringBuilder;

    .line 50
    .line 51
    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 52
    .line 53
    .line 54
    const-string v2, "lyric full received: len="

    .line 55
    .line 56
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 57
    .line 58
    .line 59
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 60
    .line 61
    .line 62
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 63
    .line 64
    .line 65
    move-result-object v0

    .line 66
    invoke-static {v3, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 67
    .line 68
    .line 69
    sget-object v0, Lcom/fenghuolun/audio/player/service/MusicMediaService;->Companion:Lcom/fenghuolun/audio/player/service/MusicMediaService$Companion;

    .line 70
    .line 71
    invoke-virtual {v0, v7}, Lcom/fenghuolun/audio/player/service/MusicMediaService$Companion;->setCurrentLyricFull(Ljava/lang/String;)V

    .line 72
    .line 73
    .line 74
    invoke-virtual {v0}, Lcom/fenghuolun/audio/player/service/MusicMediaService$Companion;->getSession()Landroid/support/v4/media/session/MediaSessionCompat;

    .line 75
    .line 76
    .line 77
    move-result-object v1

    .line 78
    if-eqz v1, :cond_3cf

    .line 79
    .line 80
    invoke-static {v0, v1, v6, v8, v9}, Lcom/fenghuolun/audio/player/service/MusicMediaService$Companion;->updateMediaSessionMetadata$default(Lcom/fenghuolun/audio/player/service/MusicMediaService$Companion;Landroid/support/v4/media/session/MediaSessionCompat;ZILjava/lang/Object;)V

    .line 81
    .line 82
    .line 83
    goto/16 :goto_3cf

    .line 84
    .line 85
    :sswitch_54
    const-string v2, "com.fenghuolun.audio.player.UPDATE_PLAY_STATE"

    .line 86
    .line 87
    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 88
    .line 89
    .line 90
    move-result v1

    .line 91
    if-nez v1, :cond_5e

    .line 92
    .line 93
    goto/16 :goto_3cf

    .line 94
    .line 95
    :cond_5e
    const-string v1, "isPlaying"

    .line 96
    .line 97
    invoke-virtual {p1, v1, v6}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    .line 98
    .line 99
    .line 100
    move-result v1

    .line 101
    iput-boolean v1, p0, Lcom/fenghuolun/audio/player/floatwindow/FloatBridgeService;->isPlaying:Z

    .line 102
    .line 103
    invoke-static {p0, p1, v9, v8, v9}, Lcom/fenghuolun/audio/player/floatwindow/FloatBridgeService;->forwardToFireWheel$default(Lcom/fenghuolun/audio/player/floatwindow/FloatBridgeService;Landroid/content/Intent;Ljava/lang/String;ILjava/lang/Object;)V

    .line 104
    .line 105
    .line 106
    sget-object v1, Lcom/fenghuolun/audio/player/service/MusicMediaService;->Companion:Lcom/fenghuolun/audio/player/service/MusicMediaService$Companion;

    .line 107
    .line 108
    iget-boolean v2, p0, Lcom/fenghuolun/audio/player/floatwindow/FloatBridgeService;->isPlaying:Z

    .line 109
    .line 110
    invoke-virtual {v1, v2}, Lcom/fenghuolun/audio/player/service/MusicMediaService$Companion;->setPlaying(Z)V

    .line 111
    .line 112
    .line 113
    const-string v2, "isRadio"

    .line 114
    .line 115
    invoke-virtual {p1, v2}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    .line 116
    .line 117
    .line 118
    move-result v3

    .line 119
    if-eqz v3, :cond_7f

    .line 120
    .line 121
    invoke-virtual {p1, v2, v6}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    .line 122
    .line 123
    .line 124
    move-result v0

    .line 125
    invoke-virtual {v1, v0}, Lcom/fenghuolun/audio/player/service/MusicMediaService$Companion;->setRadioMode(Z)V

    .line 126
    .line 127
    .line 128
    :cond_7f
    invoke-virtual {v1}, Lcom/fenghuolun/audio/player/service/MusicMediaService$Companion;->getSession()Landroid/support/v4/media/session/MediaSessionCompat;

    .line 129
    .line 130
    .line 131
    move-result-object v0

    .line 132
    if-eqz v0, :cond_88

    .line 133
    .line 134
    invoke-virtual {v1, v0}, Lcom/fenghuolun/audio/player/service/MusicMediaService$Companion;->updateMediaSessionPlayState(Landroid/support/v4/media/session/MediaSessionCompat;)V

    .line 135
    .line 136
    .line 137
    :cond_88
    invoke-direct {p0}, Lcom/fenghuolun/audio/player/floatwindow/FloatBridgeService;->updateNotification()V

    .line 138
    .line 139
    .line 140
    goto/16 :goto_3cf

    .line 141
    .line 142
    :sswitch_8d
    const-string v2, "com.fenghuolun.audio.player.UPDATE_PLAY_QUEUE"

    .line 143
    .line 144
    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 145
    .line 146
    .line 147
    move-result v1

    .line 148
    if-nez v1, :cond_97

    .line 149
    .line 150
    goto/16 :goto_3cf

    .line 151
    .line 152
    :cond_97
    sget-object v1, Lcom/fenghuolun/audio/player/service/MusicMediaService;->Companion:Lcom/fenghuolun/audio/player/service/MusicMediaService$Companion;

    .line 153
    .line 154
    const-string v2, "playQueueJson"

    .line 155
    .line 156
    invoke-virtual {p1, v2}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    .line 157
    .line 158
    .line 159
    move-result-object v2

    .line 160
    const-string v3, "playQueueCurrent"

    .line 161
    .line 162
    invoke-virtual {p1, v3}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    .line 163
    .line 164
    .line 165
    move-result-object v0

    .line 166
    invoke-virtual {v1, v2, v0}, Lcom/fenghuolun/audio/player/service/MusicMediaService$Companion;->setPlayQueueFromJs(Ljava/lang/String;Ljava/lang/String;)V

    .line 167
    .line 168
    .line 169
    goto/16 :goto_3cf

    .line 170
    .line 171
    :sswitch_aa
    const-string v2, "com.fenghuolun.audio.player.UPDATE_LYRIC"

    .line 172
    .line 173
    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 174
    .line 175
    .line 176
    move-result v1

    .line 177
    if-nez v1, :cond_b4

    .line 178
    .line 179
    goto/16 :goto_3cf

    .line 180
    .line 181
    :cond_b4
    const-string v1, "lyricVisible"

    .line 182
    .line 183
    invoke-virtual {p1, v1, v6}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    .line 184
    .line 185
    .line 186
    move-result v1

    .line 187
    iput-boolean v1, p0, Lcom/fenghuolun/audio/player/floatwindow/FloatBridgeService;->isCurrentLyricVisible:Z

    .line 188
    .line 189
    if-eqz v1, :cond_c6

    .line 190
    .line 191
    const-string v1, "lyric"

    .line 192
    .line 193
    invoke-virtual {p1, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    .line 194
    .line 195
    .line 196
    move-result-object v1

    .line 197
    if-nez v1, :cond_c7

    .line 198
    .line 199
    :cond_c6
    move-object v1, v7

    .line 200
    :cond_c7
    iput-object v1, p0, Lcom/fenghuolun/audio/player/floatwindow/FloatBridgeService;->currentLyric:Ljava/lang/String;

    .line 201
    .line 202
    const-string v1, "lyricPrev"

    .line 203
    .line 204
    invoke-virtual {p1, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    .line 205
    .line 206
    .line 207
    move-result-object v1

    .line 208
    if-nez v1, :cond_d3

    .line 209
    .line 210
    move-object v2, v7

    .line 211
    goto :goto_d4

    .line 212
    :cond_d3
    move-object v2, v1

    .line 213
    :goto_d4
    const-string v1, "lyricNext"

    .line 214
    .line 215
    invoke-virtual {p1, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    .line 216
    .line 217
    .line 218
    move-result-object v1

    .line 219
    if-nez v1, :cond_de

    .line 220
    .line 221
    move-object v6, v7

    .line 222
    goto :goto_df

    .line 223
    :cond_de
    move-object v6, v1

    .line 224
    :goto_df
    const-string v1, "lyricWords"

    .line 225
    .line 226
    invoke-virtual {p1, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    .line 227
    .line 228
    .line 229
    move-result-object v1

    .line 230
    if-nez v1, :cond_e8

    .line 231
    .line 232
    goto :goto_e9

    .line 233
    :cond_e8
    move-object v7, v1

    .line 234
    :goto_e9
    const-string v1, "lyricTime"

    .line 235
    .line 236
    invoke-virtual {p1, v1, v4, v5}, Landroid/content/Intent;->getLongExtra(Ljava/lang/String;J)J

    .line 237
    .line 238
    .line 239
    move-result-wide v9

    .line 240
    iget-object v3, p0, Lcom/fenghuolun/audio/player/floatwindow/FloatBridgeService;->currentLyric:Ljava/lang/String;

    .line 241
    .line 242
    iget-boolean v5, p0, Lcom/fenghuolun/audio/player/floatwindow/FloatBridgeService;->isCurrentLyricVisible:Z

    .line 243
    .line 244
    move-object v1, p0

    .line 245
    move-object v4, v6

    .line 246
    move-object v6, v7

    .line 247
    move-wide v7, v9

    .line 248
    invoke-direct/range {v1 .. v8}, Lcom/fenghuolun/audio/player/floatwindow/FloatBridgeService;->forwardLyricToFireWheel(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLjava/lang/String;J)V

    .line 249
    .line 250
    .line 251
    iget-boolean v0, p0, Lcom/fenghuolun/audio/player/floatwindow/FloatBridgeService;->isPlaying:Z

    .line 252
    .line 253
    if-eqz v0, :cond_3cf

    .line 254
    .line 255
    iget-object v0, p0, Lcom/fenghuolun/audio/player/floatwindow/FloatBridgeService;->currentLyric:Ljava/lang/String;

    .line 256
    .line 257
    invoke-interface {v0}, Ljava/lang/CharSequence;->length()I

    .line 258
    .line 259
    .line 260
    move-result v0

    .line 261
    if-lez v0, :cond_3cf

    .line 262
    .line 263
    :try_start_106
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    .line 264
    .line 265
    new-instance v0, Landroid/content/Intent;

    .line 266
    .line 267
    const-string v1, "com.fenghuolun.audio.player.PET_SING"

    .line 268
    .line 269
    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 270
    .line 271
    .line 272
    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    .line 273
    .line 274
    .line 275
    move-result-object v1

    .line 276
    invoke-virtual {v0, v1}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    .line 277
    .line 278
    .line 279
    move-result-object v0

    .line 280
    const-string v1, "singText"

    .line 281
    .line 282
    iget-object v2, p0, Lcom/fenghuolun/audio/player/floatwindow/FloatBridgeService;->currentLyric:Ljava/lang/String;

    .line 283
    .line 284
    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 285
    .line 286
    .line 287
    move-result-object v0

    .line 288
    invoke-virtual {p0, v0}, Landroid/content/Context;->sendBroadcast(Landroid/content/Intent;)V

    .line 289
    .line 290
    .line 291
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 292
    .line 293
    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_127
    .catchall {:try_start_106 .. :try_end_127} :catchall_129

    .line 294
    .line 295
    .line 296
    goto/16 :goto_3cf

    .line 297
    .line 298
    :catchall_129
    move-exception v0

    .line 299
    sget-object v1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    .line 300
    .line 301
    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    .line 302
    .line 303
    .line 304
    move-result-object v0

    .line 305
    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    .line 306
    .line 307
    .line 308
    goto/16 :goto_3cf

    .line 309
    .line 310
    :sswitch_135
    const-string v2, "com.fenghuolun.audio.player.UPDATE_TODAY_LISTEN"

    .line 311
    .line 312
    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 313
    .line 314
    .line 315
    move-result v1

    .line 316
    if-nez v1, :cond_13f

    .line 317
    .line 318
    goto/16 :goto_3cf

    .line 319
    .line 320
    :cond_13f
    invoke-static {p0, p1, v9, v8, v9}, Lcom/fenghuolun/audio/player/floatwindow/FloatBridgeService;->forwardToFireWheel$default(Lcom/fenghuolun/audio/player/floatwindow/FloatBridgeService;Landroid/content/Intent;Ljava/lang/String;ILjava/lang/Object;)V

    .line 321
    .line 322
    .line 323
    goto/16 :goto_3cf

    .line 324
    .line 325
    :sswitch_144
    const-string v2, "com.fenghuolun.audio.player.SET_DISPLAY_TARGET"

    .line 326
    .line 327
    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 328
    .line 329
    .line 330
    move-result v1

    .line 331
    if-nez v1, :cond_14e

    .line 332
    .line 333
    goto/16 :goto_3cf

    .line 334
    .line 335
    :cond_14e
    const-string v1, "displayTarget"

    .line 336
    .line 337
    invoke-virtual {p1, v1, v6}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    .line 338
    .line 339
    .line 340
    move-result v1

    .line 341
    invoke-static {p0, p1, v9, v8, v9}, Lcom/fenghuolun/audio/player/floatwindow/FloatBridgeService;->forwardToFireWheel$default(Lcom/fenghuolun/audio/player/floatwindow/FloatBridgeService;Landroid/content/Intent;Ljava/lang/String;ILjava/lang/Object;)V

    .line 342
    .line 343
    .line 344
    new-instance v0, Ljava/lang/StringBuilder;

    .line 345
    .line 346
    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 347
    .line 348
    .line 349
    const-string v2, "SET_DISPLAY_TARGET forwarded to FireWheel requested="

    .line 350
    .line 351
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 352
    .line 353
    .line 354
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 355
    .line 356
    .line 357
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 358
    .line 359
    .line 360
    move-result-object v0

    .line 361
    invoke-static {v3, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 362
    .line 363
    .line 364
    goto/16 :goto_3cf

    .line 365
    .line 366
    :sswitch_16d
    const-string v2, "com.fenghuolun.audio.player.VOICE_ECHO"

    .line 367
    .line 368
    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 369
    .line 370
    .line 371
    move-result v1

    .line 372
    if-nez v1, :cond_177

    .line 373
    .line 374
    goto/16 :goto_3cf

    .line 375
    .line 376
    :cond_177
    invoke-static {p0, p1, v9, v8, v9}, Lcom/fenghuolun/audio/player/floatwindow/FloatBridgeService;->forwardToFireWheel$default(Lcom/fenghuolun/audio/player/floatwindow/FloatBridgeService;Landroid/content/Intent;Ljava/lang/String;ILjava/lang/Object;)V

    .line 377
    .line 378
    .line 379
    goto/16 :goto_3cf

    .line 380
    .line 381
    :sswitch_17c
    const-string v2, "com.fenghuolun.audio.player.UPDATE_DUCK_STATE"

    .line 382
    .line 383
    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 384
    .line 385
    .line 386
    move-result v1

    .line 387
    if-nez v1, :cond_186

    .line 388
    .line 389
    goto/16 :goto_3cf

    .line 390
    .line 391
    :cond_186
    sget-object v1, Lcom/fenghuolun/audio/player/service/MusicMediaService;->Companion:Lcom/fenghuolun/audio/player/service/MusicMediaService$Companion;

    .line 392
    .line 393
    const-string v2, "isDucked"

    .line 394
    .line 395
    invoke-virtual {p1, v2, v6}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    .line 396
    .line 397
    .line 398
    move-result v0

    .line 399
    invoke-virtual {v1, v0}, Lcom/fenghuolun/audio/player/service/MusicMediaService$Companion;->setDucked(Z)V

    .line 400
    .line 401
    .line 402
    invoke-virtual {v1}, Lcom/fenghuolun/audio/player/service/MusicMediaService$Companion;->getSession()Landroid/support/v4/media/session/MediaSessionCompat;

    .line 403
    .line 404
    .line 405
    move-result-object v0

    .line 406
    if-eqz v0, :cond_3cf

    .line 407
    .line 408
    invoke-virtual {v1, v0}, Lcom/fenghuolun/audio/player/service/MusicMediaService$Companion;->updateMediaSessionPlayState(Landroid/support/v4/media/session/MediaSessionCompat;)V

    .line 409
    .line 410
    .line 411
    goto/16 :goto_3cf

    .line 412
    .line 413
    :sswitch_19c
    const-string v0, "com.fenghuolun.audio.player.HIDE_OVERLAYS"

    .line 414
    .line 415
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 416
    .line 417
    .line 418
    move-result v0

    .line 419
    if-nez v0, :cond_1a6

    .line 420
    .line 421
    goto/16 :goto_3cf

    .line 422
    .line 423
    :cond_1a6
    invoke-direct {p0}, Lcom/fenghuolun/audio/player/floatwindow/FloatBridgeService;->removeMuvizBar()V

    .line 424
    .line 425
    .line 426
    invoke-direct {p0}, Lcom/fenghuolun/audio/player/floatwindow/FloatBridgeService;->getMuvizDualBar()Lcom/fenghuolun/audio/player/muvizdesign/MuvizDualBar;

    .line 427
    .line 428
    .line 429
    move-result-object v0

    .line 430
    invoke-virtual {v0}, Lcom/fenghuolun/audio/player/muvizdesign/MuvizDualBar;->remove()V

    .line 431
    .line 432
    .line 433
    goto/16 :goto_3cf

    .line 434
    .line 435
    :sswitch_1b2
    const-string v2, "com.fenghuolun.audio.player.RAISE_TO_TOP"

    .line 436
    .line 437
    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 438
    .line 439
    .line 440
    move-result v1

    .line 441
    if-nez v1, :cond_1bc

    .line 442
    .line 443
    goto/16 :goto_3cf

    .line 444
    .line 445
    :cond_1bc
    invoke-static {p0, p1, v9, v8, v9}, Lcom/fenghuolun/audio/player/floatwindow/FloatBridgeService;->forwardToFireWheel$default(Lcom/fenghuolun/audio/player/floatwindow/FloatBridgeService;Landroid/content/Intent;Ljava/lang/String;ILjava/lang/Object;)V

    .line 446
    .line 447
    .line 448
    goto/16 :goto_3cf

    .line 449
    .line 450
    :sswitch_1c1
    const-string v2, "com.fenghuolun.audio.player.SHOW_FLOAT"

    .line 451
    .line 452
    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 453
    .line 454
    .line 455
    move-result v1

    .line 456
    if-nez v1, :cond_1cb

    .line 457
    .line 458
    goto/16 :goto_3cf

    .line 459
    .line 460
    :cond_1cb
    invoke-static {p0, p1, v9, v8, v9}, Lcom/fenghuolun/audio/player/floatwindow/FloatBridgeService;->forwardToFireWheel$default(Lcom/fenghuolun/audio/player/floatwindow/FloatBridgeService;Landroid/content/Intent;Ljava/lang/String;ILjava/lang/Object;)V

    .line 461
    .line 462
    .line 463
    invoke-direct {p0}, Lcom/fenghuolun/audio/player/floatwindow/FloatBridgeService;->syncMuvizBar()V

    .line 464
    .line 465
    .line 466
    invoke-direct {p0}, Lcom/fenghuolun/audio/player/floatwindow/FloatBridgeService;->updateNotification()V

    .line 467
    .line 468
    .line 469
    goto/16 :goto_3cf

    .line 470
    .line 471
    :sswitch_1d6
    const-string v2, "com.fenghuolun.audio.player.UPDATE_SEARCH_RESULTS"

    .line 472
    .line 473
    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 474
    .line 475
    .line 476
    move-result v1

    .line 477
    if-nez v1, :cond_1e0

    .line 478
    .line 479
    goto/16 :goto_3cf

    .line 480
    .line 481
    :cond_1e0
    invoke-static {p0, p1, v9, v8, v9}, Lcom/fenghuolun/audio/player/floatwindow/FloatBridgeService;->forwardToFireWheel$default(Lcom/fenghuolun/audio/player/floatwindow/FloatBridgeService;Landroid/content/Intent;Ljava/lang/String;ILjava/lang/Object;)V

    .line 482
    .line 483
    .line 484
    goto/16 :goto_3cf

    .line 485
    .line 486
    :sswitch_1e5
    const-string v2, "com.fenghuolun.audio.player.HIDE_FLOAT"

    .line 487
    .line 488
    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 489
    .line 490
    .line 491
    move-result v1

    .line 492
    if-nez v1, :cond_1ef

    .line 493
    .line 494
    goto/16 :goto_3cf

    .line 495
    .line 496
    :cond_1ef
    iput-boolean v6, p0, Lcom/fenghuolun/audio/player/floatwindow/FloatBridgeService;->suppressedByFullscreen:Z

    .line 497
    .line 498
    invoke-static {p0, p1, v9, v8, v9}, Lcom/fenghuolun/audio/player/floatwindow/FloatBridgeService;->forwardToFireWheel$default(Lcom/fenghuolun/audio/player/floatwindow/FloatBridgeService;Landroid/content/Intent;Ljava/lang/String;ILjava/lang/Object;)V

    .line 499
    .line 500
    .line 501
    goto/16 :goto_3cf

    .line 502
    .line 503
    :sswitch_1f6
    const-string v2, "com.fenghuolun.audio.player.UPDATE_SONG"

    .line 504
    .line 505
    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 506
    .line 507
    .line 508
    move-result v1

    .line 509
    if-nez v1, :cond_200

    .line 510
    .line 511
    goto/16 :goto_3cf

    .line 512
    .line 513
    :cond_200
    const-string v1, "title"

    .line 514
    .line 515
    invoke-virtual {p1, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    .line 516
    .line 517
    .line 518
    move-result-object v1

    .line 519
    if-nez v1, :cond_20a

    .line 520
    .line 521
    const-string v1, "\u672a\u77e5\u6b4c\u66f2"

    .line 522
    .line 523
    :cond_20a
    iput-object v1, p0, Lcom/fenghuolun/audio/player/floatwindow/FloatBridgeService;->currentTitle:Ljava/lang/String;

    .line 524
    .line 525
    const-string v1, "artist"

    .line 526
    .line 527
    invoke-virtual {p1, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    .line 528
    .line 529
    .line 530
    move-result-object v1

    .line 531
    if-nez v1, :cond_215

    .line 532
    .line 533
    move-object v1, v7

    .line 534
    :cond_215
    iput-object v1, p0, Lcom/fenghuolun/audio/player/floatwindow/FloatBridgeService;->currentArtist:Ljava/lang/String;

    .line 535
    .line 536
    const-string v1, "album"

    .line 537
    .line 538
    invoke-virtual {p1, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    .line 539
    .line 540
    .line 541
    move-result-object v1

    .line 542
    if-nez v1, :cond_220

    .line 543
    .line 544
    move-object v1, v7

    .line 545
    :cond_220
    iput-object v1, p0, Lcom/fenghuolun/audio/player/floatwindow/FloatBridgeService;->currentAlbum:Ljava/lang/String;

    .line 546
    .line 547
    const-string v1, "cover"

    .line 548
    .line 549
    invoke-virtual {p1, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    .line 550
    .line 551
    .line 552
    move-result-object v1

    .line 553
    if-nez v1, :cond_22b

    .line 554
    .line 555
    move-object v1, v7

    .line 556
    :cond_22b
    iput-object v1, p0, Lcom/fenghuolun/audio/player/floatwindow/FloatBridgeService;->currentCoverUrl:Ljava/lang/String;

    .line 557
    .line 558
    invoke-static {p0, p1, v9, v8, v9}, Lcom/fenghuolun/audio/player/floatwindow/FloatBridgeService;->forwardToFireWheel$default(Lcom/fenghuolun/audio/player/floatwindow/FloatBridgeService;Landroid/content/Intent;Ljava/lang/String;ILjava/lang/Object;)V

    .line 559
    .line 560
    .line 561
    sget-object v1, Lcom/fenghuolun/audio/player/service/MusicMediaService;->Companion:Lcom/fenghuolun/audio/player/service/MusicMediaService$Companion;

    .line 562
    .line 563
    iget-object v2, p0, Lcom/fenghuolun/audio/player/floatwindow/FloatBridgeService;->currentTitle:Ljava/lang/String;

    .line 564
    .line 565
    invoke-virtual {v1, v2}, Lcom/fenghuolun/audio/player/service/MusicMediaService$Companion;->setCurrentTitle(Ljava/lang/String;)V

    .line 566
    .line 567
    .line 568
    iget-object v2, p0, Lcom/fenghuolun/audio/player/floatwindow/FloatBridgeService;->currentArtist:Ljava/lang/String;

    .line 569
    .line 570
    invoke-virtual {v1, v2}, Lcom/fenghuolun/audio/player/service/MusicMediaService$Companion;->setCurrentArtist(Ljava/lang/String;)V

    .line 571
    .line 572
    .line 573
    iget-object v2, p0, Lcom/fenghuolun/audio/player/floatwindow/FloatBridgeService;->currentAlbum:Ljava/lang/String;

    .line 574
    .line 575
    invoke-virtual {v1, v2}, Lcom/fenghuolun/audio/player/service/MusicMediaService$Companion;->setCurrentAlbum(Ljava/lang/String;)V

    .line 576
    .line 577
    .line 578
    iget-object v2, p0, Lcom/fenghuolun/audio/player/floatwindow/FloatBridgeService;->currentCoverUrl:Ljava/lang/String;

    .line 579
    .line 580
    invoke-virtual {v1, v2}, Lcom/fenghuolun/audio/player/service/MusicMediaService$Companion;->setCurrentCoverUrl(Ljava/lang/String;)V

    .line 581
    .line 582
    .line 583
    const-string v2, "mediaUri"

    .line 584
    .line 585
    invoke-virtual {p1, v2}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    .line 586
    .line 587
    .line 588
    move-result-object v2

    .line 589
    if-nez v2, :cond_24f

    .line 590
    .line 591
    move-object v2, v7

    .line 592
    :cond_24f
    invoke-virtual {v1, v2}, Lcom/fenghuolun/audio/player/service/MusicMediaService$Companion;->setCurrentMediaUri(Ljava/lang/String;)V

    .line 593
    .line 594
    .line 595
    iget-object v2, p0, Lcom/fenghuolun/audio/player/floatwindow/FloatBridgeService;->currentCoverUrl:Ljava/lang/String;

    .line 596
    .line 597
    invoke-virtual {v1, v2}, Lcom/fenghuolun/audio/player/service/MusicMediaService$Companion;->onSongChangedForCover(Ljava/lang/String;)V

    .line 598
    .line 599
    .line 600
    const-string v2, "mediaId"

    .line 601
    .line 602
    invoke-virtual {p1, v2}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    .line 603
    .line 604
    .line 605
    move-result v3

    .line 606
    if-eqz v3, :cond_267

    .line 607
    .line 608
    invoke-virtual {p1, v2}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    .line 609
    .line 610
    .line 611
    move-result-object v0

    .line 612
    if-nez v0, :cond_287

    .line 613
    .line 614
    move-object v0, v7

    .line 615
    goto :goto_287

    .line 616
    :cond_267
    iget-object v0, p0, Lcom/fenghuolun/audio/player/floatwindow/FloatBridgeService;->currentTitle:Ljava/lang/String;

    .line 617
    .line 618
    iget-object v2, p0, Lcom/fenghuolun/audio/player/floatwindow/FloatBridgeService;->currentArtist:Ljava/lang/String;

    .line 619
    .line 620
    iget-object v3, p0, Lcom/fenghuolun/audio/player/floatwindow/FloatBridgeService;->currentAlbum:Ljava/lang/String;

    .line 621
    .line 622
    new-instance v4, Ljava/lang/StringBuilder;

    .line 623
    .line 624
    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    .line 625
    .line 626
    .line 627
    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 628
    .line 629
    .line 630
    const-string v0, "\u0000"

    .line 631
    .line 632
    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 633
    .line 634
    .line 635
    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 636
    .line 637
    .line 638
    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 639
    .line 640
    .line 641
    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 642
    .line 643
    .line 644
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 645
    .line 646
    .line 647
    move-result-object v0

    .line 648
    :cond_287
    :goto_287
    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    .line 649
    .line 650
    .line 651
    invoke-virtual {v1}, Lcom/fenghuolun/audio/player/service/MusicMediaService$Companion;->getCurrentMediaId()Ljava/lang/String;

    .line 652
    .line 653
    .line 654
    move-result-object v2

    .line 655
    invoke-static {v0, v2}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 656
    .line 657
    .line 658
    move-result v2

    .line 659
    invoke-virtual {v1, v0}, Lcom/fenghuolun/audio/player/service/MusicMediaService$Companion;->setCurrentMediaId(Ljava/lang/String;)V

    .line 660
    .line 661
    .line 662
    if-nez v2, :cond_29a

    .line 663
    .line 664
    invoke-virtual {v1, v7}, Lcom/fenghuolun/audio/player/service/MusicMediaService$Companion;->setCurrentLyricFull(Ljava/lang/String;)V

    .line 665
    .line 666
    .line 667
    :cond_29a
    invoke-virtual {v1}, Lcom/fenghuolun/audio/player/service/MusicMediaService$Companion;->getSession()Landroid/support/v4/media/session/MediaSessionCompat;

    .line 668
    .line 669
    .line 670
    move-result-object v0

    .line 671
    if-eqz v0, :cond_2a3

    .line 672
    .line 673
    invoke-static {v1, v0, v6, v8, v9}, Lcom/fenghuolun/audio/player/service/MusicMediaService$Companion;->updateMediaSessionMetadata$default(Lcom/fenghuolun/audio/player/service/MusicMediaService$Companion;Landroid/support/v4/media/session/MediaSessionCompat;ZILjava/lang/Object;)V

    .line 674
    .line 675
    .line 676
    :cond_2a3
    invoke-direct {p0}, Lcom/fenghuolun/audio/player/floatwindow/FloatBridgeService;->updateNotification()V

    .line 677
    .line 678
    .line 679
    goto/16 :goto_3cf

    .line 680
    .line 681
    :sswitch_2a8
    const-string v2, "com.fenghuolun.audio.player.UPDATE_LOVE"

    .line 682
    .line 683
    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 684
    .line 685
    .line 686
    move-result v1

    .line 687
    if-nez v1, :cond_2b2

    .line 688
    .line 689
    goto/16 :goto_3cf

    .line 690
    .line 691
    :cond_2b2
    invoke-static {p0, p1, v9, v8, v9}, Lcom/fenghuolun/audio/player/floatwindow/FloatBridgeService;->forwardToFireWheel$default(Lcom/fenghuolun/audio/player/floatwindow/FloatBridgeService;Landroid/content/Intent;Ljava/lang/String;ILjava/lang/Object;)V

    .line 692
    .line 693
    .line 694
    const-string v1, "isLoved"

    .line 695
    .line 696
    invoke-virtual {p1, v1, v6}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    .line 697
    .line 698
    .line 699
    move-result v0

    .line 700
    sget-object v1, Lcom/fenghuolun/audio/player/service/MusicMediaService;->Companion:Lcom/fenghuolun/audio/player/service/MusicMediaService$Companion;

    .line 701
    .line 702
    invoke-virtual {v1, v0}, Lcom/fenghuolun/audio/player/service/MusicMediaService$Companion;->setCurrentIsLoved(Z)V

    .line 703
    .line 704
    .line 705
    invoke-virtual {v1}, Lcom/fenghuolun/audio/player/service/MusicMediaService$Companion;->getSession()Landroid/support/v4/media/session/MediaSessionCompat;

    .line 706
    .line 707
    .line 708
    move-result-object v0

    .line 709
    if-eqz v0, :cond_2cc

    .line 710
    .line 711
    invoke-static {v1, v0, v6, v8, v9}, Lcom/fenghuolun/audio/player/service/MusicMediaService$Companion;->updateMediaSessionMetadata$default(Lcom/fenghuolun/audio/player/service/MusicMediaService$Companion;Landroid/support/v4/media/session/MediaSessionCompat;ZILjava/lang/Object;)V

    .line 712
    .line 713
    .line 714
    invoke-virtual {v1, v0}, Lcom/fenghuolun/audio/player/service/MusicMediaService$Companion;->updateMediaSessionPlayState(Landroid/support/v4/media/session/MediaSessionCompat;)V

    .line 715
    .line 716
    .line 717
    :cond_2cc
    invoke-direct {p0}, Lcom/fenghuolun/audio/player/floatwindow/FloatBridgeService;->updateNotification()V

    .line 718
    .line 719
    .line 720
    goto/16 :goto_3cf

    .line 721
    .line 722
    :sswitch_2d1
    const-string v0, "com.fenghuolun.audio.player.SHOW_OVERLAYS"

    .line 723
    .line 724
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 725
    .line 726
    .line 727
    move-result v0

    .line 728
    if-nez v0, :cond_2db

    .line 729
    .line 730
    goto/16 :goto_3cf

    .line 731
    .line 732
    :cond_2db
    invoke-direct {p0}, Lcom/fenghuolun/audio/player/floatwindow/FloatBridgeService;->syncMuvizBar()V

    .line 733
    .line 734
    .line 735
    invoke-direct {p0}, Lcom/fenghuolun/audio/player/floatwindow/FloatBridgeService;->getMuvizDualBar()Lcom/fenghuolun/audio/player/muvizdesign/MuvizDualBar;

    .line 736
    .line 737
    .line 738
    move-result-object v0

    .line 739
    iget-boolean v1, p0, Lcom/fenghuolun/audio/player/floatwindow/FloatBridgeService;->fullscreenActive:Z

    .line 740
    .line 741
    invoke-virtual {v0, v1}, Lcom/fenghuolun/audio/player/muvizdesign/MuvizDualBar;->sync(Z)V

    .line 742
    .line 743
    .line 744
    goto/16 :goto_3cf

    .line 745
    .line 746
    :sswitch_2e9
    const-string v0, "com.fenghuolun.audio.player.REFRESH_MUVIZ_BAR"

    .line 747
    .line 748
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 749
    .line 750
    .line 751
    move-result v0

    .line 752
    if-nez v0, :cond_2f3

    .line 753
    .line 754
    goto/16 :goto_3cf

    .line 755
    .line 756
    :cond_2f3
    invoke-direct {p0}, Lcom/fenghuolun/audio/player/floatwindow/FloatBridgeService;->syncMuvizBar()V

    .line 757
    .line 758
    .line 759
    invoke-direct {p0}, Lcom/fenghuolun/audio/player/floatwindow/FloatBridgeService;->getMuvizDualBar()Lcom/fenghuolun/audio/player/muvizdesign/MuvizDualBar;

    .line 760
    .line 761
    .line 762
    move-result-object v0

    .line 763
    iget-boolean v1, p0, Lcom/fenghuolun/audio/player/floatwindow/FloatBridgeService;->fullscreenActive:Z

    .line 764
    .line 765
    invoke-virtual {v0, v1}, Lcom/fenghuolun/audio/player/muvizdesign/MuvizDualBar;->sync(Z)V

    .line 766
    .line 767
    .line 768
    goto/16 :goto_3cf

    .line 769
    .line 770
    :sswitch_301
    const-string v2, "com.fenghuolun.audio.player.REFRESH_FLOAT_CONFIG"

    .line 771
    .line 772
    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 773
    .line 774
    .line 775
    move-result v1

    .line 776
    if-nez v1, :cond_30b

    .line 777
    .line 778
    goto/16 :goto_3cf

    .line 779
    .line 780
    :cond_30b
    invoke-static {p0, p1, v9, v8, v9}, Lcom/fenghuolun/audio/player/floatwindow/FloatBridgeService;->forwardToFireWheel$default(Lcom/fenghuolun/audio/player/floatwindow/FloatBridgeService;Landroid/content/Intent;Ljava/lang/String;ILjava/lang/Object;)V

    .line 781
    .line 782
    .line 783
    goto/16 :goto_3cf

    .line 784
    .line 785
    :sswitch_310
    const-string v2, "com.fenghuolun.audio.player.UPDATE_PROGRESS"

    .line 786
    .line 787
    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 788
    .line 789
    .line 790
    move-result v1

    .line 791
    if-nez v1, :cond_31a

    .line 792
    .line 793
    goto/16 :goto_3cf

    .line 794
    .line 795
    :cond_31a
    const-string v1, "progress"

    .line 796
    .line 797
    invoke-virtual {p1, v1, v6}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    .line 798
    .line 799
    .line 800
    move-result v1

    .line 801
    const/16 v2, 0x64

    .line 802
    .line 803
    invoke-static {v1, v6, v2}, Lkotlin/ranges/RangesKt;->coerceIn(III)I

    .line 804
    .line 805
    .line 806
    move-result v1

    .line 807
    iput v1, p0, Lcom/fenghuolun/audio/player/floatwindow/FloatBridgeService;->currentProgress:I

    .line 808
    .line 809
    const-string v1, "positionMs"

    .line 810
    .line 811
    const-wide/16 v6, 0x0

    .line 812
    .line 813
    invoke-virtual {p1, v1, v6, v7}, Landroid/content/Intent;->getDoubleExtra(Ljava/lang/String;D)D

    .line 814
    .line 815
    .line 816
    move-result-wide v1

    .line 817
    double-to-long v1, v1

    .line 818
    invoke-static {v1, v2, v4, v5}, Lkotlin/ranges/RangesKt;->coerceAtLeast(JJ)J

    .line 819
    .line 820
    .line 821
    move-result-wide v1

    .line 822
    iput-wide v1, p0, Lcom/fenghuolun/audio/player/floatwindow/FloatBridgeService;->currentPositionMs:J

    .line 823
    .line 824
    const-string v1, "durationMs"

    .line 825
    .line 826
    invoke-virtual {p1, v1, v6, v7}, Landroid/content/Intent;->getDoubleExtra(Ljava/lang/String;D)D

    .line 827
    .line 828
    .line 829
    move-result-wide v1

    .line 830
    double-to-long v1, v1

    .line 831
    invoke-static {v1, v2, v4, v5}, Lkotlin/ranges/RangesKt;->coerceAtLeast(JJ)J

    .line 832
    .line 833
    .line 834
    move-result-wide v1

    .line 835
    iput-wide v1, p0, Lcom/fenghuolun/audio/player/floatwindow/FloatBridgeService;->currentDurationMs:J

    .line 836
    .line 837
    invoke-static {p0, p1, v9, v8, v9}, Lcom/fenghuolun/audio/player/floatwindow/FloatBridgeService;->forwardToFireWheel$default(Lcom/fenghuolun/audio/player/floatwindow/FloatBridgeService;Landroid/content/Intent;Ljava/lang/String;ILjava/lang/Object;)V

    .line 838
    .line 839
    .line 840
    sget-object v0, Lcom/fenghuolun/audio/player/service/MusicMediaService;->Companion:Lcom/fenghuolun/audio/player/service/MusicMediaService$Companion;

    .line 841
    .line 842
    invoke-virtual {v0}, Lcom/fenghuolun/audio/player/service/MusicMediaService$Companion;->getLastJsPositionMs()J

    .line 843
    .line 844
    .line 845
    move-result-wide v1

    .line 846
    iget-wide v6, p0, Lcom/fenghuolun/audio/player/floatwindow/FloatBridgeService;->currentPositionMs:J

    .line 847
    .line 848
    iget-wide v9, p0, Lcom/fenghuolun/audio/player/floatwindow/FloatBridgeService;->currentDurationMs:J

    .line 849
    .line 850
    invoke-virtual {v0, v6, v7, v9, v10}, Lcom/fenghuolun/audio/player/service/MusicMediaService$Companion;->setProgressFromJs(JJ)V

    .line 851
    .line 852
    .line 853
    invoke-virtual {v0}, Lcom/fenghuolun/audio/player/service/MusicMediaService$Companion;->getSession()Landroid/support/v4/media/session/MediaSessionCompat;

    .line 854
    .line 855
    .line 856
    move-result-object v6

    .line 857
    if-eqz v6, :cond_398

    .line 858
    .line 859
    invoke-virtual {v0, v6}, Lcom/fenghuolun/audio/player/service/MusicMediaService$Companion;->updateMediaSessionPlayState(Landroid/support/v4/media/session/MediaSessionCompat;)V

    .line 860
    .line 861
    .line 862
    cmp-long v4, v1, v4

    .line 863
    .line 864
    if-ltz v4, :cond_398

    .line 865
    .line 866
    iget-wide v4, p0, Lcom/fenghuolun/audio/player/floatwindow/FloatBridgeService;->currentPositionMs:J

    .line 867
    .line 868
    sub-long/2addr v4, v1

    .line 869
    invoke-static {v4, v5}, Ljava/lang/Math;->abs(J)J

    .line 870
    .line 871
    .line 872
    move-result-wide v4

    .line 873
    const-wide/16 v7, 0xbb8

    .line 874
    .line 875
    cmp-long v4, v4, v7

    .line 876
    .line 877
    if-ltz v4, :cond_398

    .line 878
    .line 879
    iget-wide v4, p0, Lcom/fenghuolun/audio/player/floatwindow/FloatBridgeService;->currentPositionMs:J

    .line 880
    .line 881
    new-instance v7, Ljava/lang/StringBuilder;

    .line 882
    .line 883
    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    .line 884
    .line 885
    .line 886
    const-string v8, "seek metadata republish: position "

    .line 887
    .line 888
    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 889
    .line 890
    .line 891
    invoke-virtual {v7, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 892
    .line 893
    .line 894
    const-string v1, " -> "

    .line 895
    .line 896
    invoke-virtual {v7, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 897
    .line 898
    .line 899
    invoke-virtual {v7, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 900
    .line 901
    .line 902
    const-string v1, "\uff08\u6b4c\u8bcd\u52a9\u624b\u540c\u6b65\uff09"

    .line 903
    .line 904
    invoke-virtual {v7, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 905
    .line 906
    .line 907
    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 908
    .line 909
    .line 910
    move-result-object v1

    .line 911
    invoke-static {v3, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 912
    .line 913
    .line 914
    const/4 v1, 0x1

    .line 915
    invoke-virtual {v0, v6, v1}, Lcom/fenghuolun/audio/player/service/MusicMediaService$Companion;->updateMediaSessionMetadata(Landroid/support/v4/media/session/MediaSessionCompat;Z)V

    .line 916
    .line 917
    .line 918
    invoke-virtual {v0, v6}, Lcom/fenghuolun/audio/player/service/MusicMediaService$Companion;->updateMediaSessionPlayState(Landroid/support/v4/media/session/MediaSessionCompat;)V

    .line 919
    .line 920
    .line 921
    :cond_398
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 922
    .line 923
    .line 924
    move-result-wide v0

    .line 925
    iget-wide v2, p0, Lcom/fenghuolun/audio/player/floatwindow/FloatBridgeService;->lastWidgetProgressRefreshMs:J

    .line 926
    .line 927
    sub-long v2, v0, v2

    .line 928
    .line 929
    const-wide/16 v4, 0x1388

    .line 930
    .line 931
    cmp-long v2, v2, v4

    .line 932
    .line 933
    if-ltz v2, :cond_3cf

    .line 934
    .line 935
    iput-wide v0, p0, Lcom/fenghuolun/audio/player/floatwindow/FloatBridgeService;->lastWidgetProgressRefreshMs:J

    .line 936
    .line 937
    sget-object v0, Lcom/fenghuolun/audio/player/widget/MusicWidgetProvider;->Companion:Lcom/fenghuolun/audio/player/widget/MusicWidgetProvider$Companion;

    .line 938
    .line 939
    invoke-virtual {v0, p0}, Lcom/fenghuolun/audio/player/widget/MusicWidgetProvider$Companion;->refreshAll(Landroid/content/Context;)V

    .line 940
    .line 941
    .line 942
    goto :goto_3cf

    .line 943
    :sswitch_3ae
    const-string v2, "com.fenghuolun.audio.player.UPDATE_SEARCH_STATUS"

    .line 944
    .line 945
    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 946
    .line 947
    .line 948
    move-result v1

    .line 949
    if-nez v1, :cond_3b7

    .line 950
    .line 951
    goto :goto_3cf

    .line 952
    :cond_3b7
    invoke-static {p0, p1, v9, v8, v9}, Lcom/fenghuolun/audio/player/floatwindow/FloatBridgeService;->forwardToFireWheel$default(Lcom/fenghuolun/audio/player/floatwindow/FloatBridgeService;Landroid/content/Intent;Ljava/lang/String;ILjava/lang/Object;)V

    .line 953
    .line 954
    .line 955
    goto :goto_3cf

    .line 956
    :sswitch_3bb
    const-string v2, "com.fenghuolun.audio.player.UPDATE_FLOAT_ALPHA"

    .line 957
    .line 958
    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 959
    .line 960
    .line 961
    move-result v1

    .line 962
    if-nez v1, :cond_3c4

    .line 963
    .line 964
    goto :goto_3cf

    .line 965
    :cond_3c4
    const-string v1, "alpha"

    .line 966
    .line 967
    const v2, 0x3f733333    # 0.95f

    .line 968
    .line 969
    .line 970
    invoke-virtual {p1, v1, v2}, Landroid/content/Intent;->getFloatExtra(Ljava/lang/String;F)F

    .line 971
    .line 972
    .line 973
    invoke-static {p0, p1, v9, v8, v9}, Lcom/fenghuolun/audio/player/floatwindow/FloatBridgeService;->forwardToFireWheel$default(Lcom/fenghuolun/audio/player/floatwindow/FloatBridgeService;Landroid/content/Intent;Ljava/lang/String;ILjava/lang/Object;)V

    .line 974
    .line 975
    .line 976
    :cond_3cf
    :goto_3cf
    return-void

    .line 977
    :sswitch_data_3d0
    .sparse-switch
        -0x70cc43cc -> :sswitch_3bb
        -0x6243fd1e -> :sswitch_3ae
        -0x5f2dbdec -> :sswitch_310
        -0x4a4540e8 -> :sswitch_301
        -0x437bba80 -> :sswitch_2e9
        -0x3fed8d6a -> :sswitch_2d1
        -0x3f6aa527 -> :sswitch_2a8
        -0x3f677784 -> :sswitch_1f6
        -0x366b0ad2 -> :sswitch_1e5
        -0x33bc991a -> :sswitch_1d6
        -0x1caa8557 -> :sswitch_1c1
        -0x1589ca4d -> :sswitch_1b2
        -0xadad20f -> :sswitch_19c
        0xaa56392 -> :sswitch_17c
        0x11cc1961 -> :sswitch_16d
        0x14e2729a -> :sswitch_144
        0x1c83850c -> :sswitch_135
        0x521a7db8 -> :sswitch_aa
        0x5c68024d -> :sswitch_8d
        0x5c83adcd -> :sswitch_54
        0x7b4328b6 -> :sswitch_18
    .end sparse-switch
.end method
