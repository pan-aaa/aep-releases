.method public final h0(Lcom/netease/cloudmusic/player/IAudioInfo;Lcom/netease/cloudmusic/player/IAudioInfo;ZI)V
    .registers 22

    invoke-static/range {p0 .. p1}, Lcom/netamade/lyrics/NeteaseLyricBridge;->begin(Ljava/lang/Object;Lcom/netease/cloudmusic/player/IAudioInfo;)V

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    move-object/from16 v1, p1

    .line 4
    .line 5
    move-object/from16 v2, p2

    .line 6
    .line 7
    move/from16 v3, p3

    .line 8
    .line 9
    iget-object v4, v0, Lwi/j0;->n:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 10
    .line 11
    const/4 v5, 0x1

    .line 12
    const/4 v6, 0x0

    .line 13
    invoke-virtual {v4, v5, v6}, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z

    .line 14
    .line 15
    .line 16
    iput-boolean v3, v0, Lwi/j0;->o:Z

    .line 17
    .line 18
    new-instance v4, Lcom/netease/cloudmusic/module/player/datasource/ComplexBaseDataSource$d;

    .line 19
    .line 20
    invoke-direct {v4}, Lcom/netease/cloudmusic/module/player/datasource/ComplexBaseDataSource$d;-><init>()V

    .line 21
    .line 22
    .line 23
    sget-object v7, Lcom/netease/cloudmusic/player/cache/PlayerCacheUtils;->INSTANCE:Lcom/netease/cloudmusic/player/cache/PlayerCacheUtils;

    .line 24
    .line 25
    invoke-virtual {v7, v1}, Lcom/netease/cloudmusic/player/cache/PlayerCacheUtils;->cacheCompleted(Lcom/netease/cloudmusic/player/IAudioInfo;)Z

    .line 26
    .line 27
    .line 28
    move-result v8

    .line 29
    const/4 v9, 0x0

    .line 30
    if-eqz v8, :cond_23

    .line 31
    .line 32
    iput v5, v4, Lcom/netease/cloudmusic/module/player/datasource/ComplexBaseDataSource$d;->a:I

    .line 33
    .line 34
    move-object v8, v9

    .line 35
    goto :goto_6d

    .line 36
    :cond_23
    iput v6, v4, Lcom/netease/cloudmusic/module/player/datasource/ComplexBaseDataSource$d;->a:I

    .line 37
    .line 38
    sget-object v8, Lcom/netease/cloudmusic/iotsdk/repository/music/song/bean/SongUrlInfo;->Companion:Lcom/netease/cloudmusic/iotsdk/repository/music/song/bean/SongUrlInfo$Companion;

    .line 39
    .line 40
    invoke-virtual {v8, v1}, Lcom/netease/cloudmusic/iotsdk/repository/music/song/bean/SongUrlInfo$Companion;->fromAudioInfo(Lcom/netease/cloudmusic/player/IAudioInfo;)Lcom/netease/cloudmusic/iotsdk/repository/music/song/bean/SongUrlInfo;

    .line 41
    .line 42
    .line 43
    move-result-object v8

    .line 44
    sget-object v10, Lcom/netease/cloudmusic/iotsdk/sdkbase/utils/CmIotSDKContext;->INSTANCE:Lcom/netease/cloudmusic/iotsdk/sdkbase/utils/CmIotSDKContext;

    .line 45
    .line 46
    invoke-virtual {v10}, Lcom/netease/cloudmusic/iotsdk/sdkbase/utils/CmIotSDKContext;->getSdkConfig()Lcom/netease/cloudmusic/iotsdk/sdkbase/config/SDKConfig;

    .line 47
    .line 48
    .line 49
    move-result-object v10

    .line 50
    if-eqz v10, :cond_3b

    .line 51
    .line 52
    invoke-virtual {v10}, Lcom/netease/cloudmusic/iotsdk/sdkbase/config/SDKConfig;->getPlayUrlHttps()Z

    .line 53
    .line 54
    .line 55
    move-result v10

    .line 56
    if-nez v10, :cond_3b

    .line 57
    .line 58
    const/4 v10, 0x1

    .line 59
    goto :goto_3c

    .line 60
    :cond_3b
    const/4 v10, 0x0

    .line 61
    :goto_3c
    if-eqz v10, :cond_56

    .line 62
    .line 63
    invoke-virtual {v8}, Lcom/netease/cloudmusic/meta/virtual/UrlInfo;->getUrl()Ljava/lang/String;

    .line 64
    .line 65
    .line 66
    move-result-object v11

    .line 67
    if-eqz v11, :cond_51

    .line 68
    .line 69
    const-string v12, "https://"

    .line 70
    .line 71
    const-string v13, "http://"

    .line 72
    .line 73
    const/4 v14, 0x0

    .line 74
    const/4 v15, 0x4

    .line 75
    const/16 v16, 0x0

    .line 76
    .line 77
    invoke-static/range {v11 .. v16}, Lkotlin/text/StringsKt;->replace$default(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Ljava/lang/String;

    .line 78
    .line 79
    .line 80
    move-result-object v10

    .line 81
    goto :goto_52

    .line 82
    :cond_51
    move-object v10, v9

    .line 83
    :goto_52
    invoke-virtual {v8, v10}, Lcom/netease/cloudmusic/meta/virtual/UrlInfo;->setUrl(Ljava/lang/String;)V

    .line 84
    .line 85
    .line 86
    goto :goto_6d

    .line 87
    :cond_56
    invoke-virtual {v8}, Lcom/netease/cloudmusic/meta/virtual/UrlInfo;->getUrl()Ljava/lang/String;

    .line 88
    .line 89
    .line 90
    move-result-object v11

    .line 91
    if-eqz v11, :cond_69

    .line 92
    .line 93
    const-string v12, "http://"

    .line 94
    .line 95
    const-string v13, "https://"

    .line 96
    .line 97
    const/4 v14, 0x0

    .line 98
    const/4 v15, 0x4

    .line 99
    const/16 v16, 0x0

    .line 100
    .line 101
    invoke-static/range {v11 .. v16}, Lkotlin/text/StringsKt;->replace$default(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Ljava/lang/String;

    .line 102
    .line 103
    .line 104
    move-result-object v10

    .line 105
    goto :goto_6a

    .line 106
    :cond_69
    move-object v10, v9

    .line 107
    :goto_6a
    invoke-virtual {v8, v10}, Lcom/netease/cloudmusic/meta/virtual/UrlInfo;->setUrl(Ljava/lang/String;)V

    .line 108
    .line 109
    .line 110
    :goto_6d
    iget-object v10, v0, Lwi/j0;->c:Lcom/netease/cloudmusic/player/IAudioInfo;

    .line 111
    .line 112
    if-eqz v10, :cond_9d

    .line 113
    .line 114
    sget-object v11, Lcom/netease/cloudmusic/iotsdk/sdkbase/utils/CmIotSDKContext;->INSTANCE:Lcom/netease/cloudmusic/iotsdk/sdkbase/utils/CmIotSDKContext;

    .line 115
    .line 116
    invoke-virtual {v11}, Lcom/netease/cloudmusic/iotsdk/sdkbase/utils/CmIotSDKContext;->getSdkConfig()Lcom/netease/cloudmusic/iotsdk/sdkbase/config/SDKConfig;

    .line 117
    .line 118
    .line 119
    move-result-object v11

    .line 120
    if-eqz v11, :cond_80

    .line 121
    .line 122
    invoke-virtual {v11}, Lcom/netease/cloudmusic/iotsdk/sdkbase/config/SDKConfig;->getEnableInjectApm()Z

    .line 123
    .line 124
    .line 125
    move-result v11

    .line 126
    if-ne v11, v5, :cond_80

    .line 127
    .line 128
    goto :goto_81

    .line 129
    :cond_80
    const/4 v5, 0x0

    .line 130
    :goto_81
    if-nez v5, :cond_98

    .line 131
    .line 132
    invoke-virtual {v7, v10}, Lcom/netease/cloudmusic/player/cache/PlayerCacheUtils;->getCacheSize(Lcom/netease/cloudmusic/player/IAudioInfo;)J

    .line 133
    .line 134
    .line 135
    move-result-wide v5

    .line 136
    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 137
    .line 138
    .line 139
    move-result-object v5

    .line 140
    const-string v6, "cacheSize"

    .line 141
    .line 142
    invoke-static {v6, v5}, Lef/b;->C(Ljava/lang/String;Ljava/lang/Object;)V

    .line 143
    .line 144
    .line 145
    new-instance v5, Lcom/netease/cloudmusic/iotsdk/repository/music/song/bean/BizMusicInfo;

    .line 146
    .line 147
    invoke-direct {v5, v10}, Lcom/netease/cloudmusic/iotsdk/repository/music/song/bean/BizMusicInfo;-><init>(Lcom/netease/cloudmusic/player/IAudioInfo;)V

    .line 148
    .line 149
    .line 150
    invoke-static {v5}, Lef/b;->G(Lcom/netease/cloudmusic/module/player/datasource/MusicMeta;)V

    .line 151
    .line 152
    .line 153
    :cond_98
    sget-object v5, Lcom/netease/cloudmusic/iotsdk/sdkbase/base/network/ned/IotAudioDiagnoseManager;->INSTANCE:Lcom/netease/cloudmusic/iotsdk/sdkbase/base/network/ned/IotAudioDiagnoseManager;

    .line 154
    .line 155
    invoke-virtual {v5}, Lcom/netease/cloudmusic/iotsdk/sdkbase/base/network/ned/IotAudioDiagnoseManager;->callAudioPlayEnd()V

    .line 156
    .line 157
    .line 158
    :cond_9d
    iput-object v1, v0, Lwi/j0;->c:Lcom/netease/cloudmusic/player/IAudioInfo;

    .line 159
    .line 160
    iget-object v5, v0, Lwi/j0;->d:Lwi/s;

    .line 161
    .line 162
    if-nez v5, :cond_a4

    .line 163
    .line 164
    goto :goto_a9

    .line 165
    :cond_a4
    move/from16 v6, p4

    .line 166
    .line 167
    invoke-interface {v5, v6}, Lhf/a;->x(I)V

    .line 168
    .line 169
    .line 170
    :goto_a9
    invoke-virtual/range {p0 .. p0}, Lwi/j0;->O()Ljava/lang/String;

    .line 171
    .line 172
    .line 173
    move-result-object v5

    .line 174
    const-string v6, "realStart_audioId="

    .line 175
    .line 176
    invoke-static {v6}, Lwi/x0;->a(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 177
    .line 178
    .line 179
    move-result-object v6

    .line 180
    invoke-interface/range {p1 .. p1}, Lcom/netease/cloudmusic/player/IAudioInfo;->getAudioId()Ljava/lang/String;

    .line 181
    .line 182
    .line 183
    move-result-object v10

    .line 184
    invoke-virtual {v6, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 185
    .line 186
    .line 187
    const-string v10, ", id.HashCode="

    .line 188
    .line 189
    invoke-virtual {v6, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 190
    .line 191
    .line 192
    invoke-interface/range {p1 .. p1}, Lcom/netease/cloudmusic/player/IAudioInfo;->getAudioId()Ljava/lang/String;

    .line 193
    .line 194
    .line 195
    move-result-object v10

    .line 196
    invoke-virtual {v10}, Ljava/lang/String;->hashCode()I

    .line 197
    .line 198
    .line 199
    move-result v10

    .line 200
    invoke-virtual {v6, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 201
    .line 202
    .line 203
    const-string v10, ", name="

    .line 204
    .line 205
    invoke-virtual {v6, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 206
    .line 207
    .line 208
    invoke-interface/range {p1 .. p1}, Lcom/netease/cloudmusic/player/IAudioInfo;->getAudioName()Ljava/lang/String;

    .line 209
    .line 210
    .line 211
    move-result-object v10

    .line 212
    invoke-virtual {v6, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 213
    .line 214
    .line 215
    const-string v10, ", br="

    .line 216
    .line 217
    invoke-virtual {v6, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 218
    .line 219
    .line 220
    invoke-interface/range {p1 .. p1}, Lcom/netease/cloudmusic/player/IAudioInfo;->getAudioBitrate()J

    .line 221
    .line 222
    .line 223
    move-result-wide v10

    .line 224
    invoke-virtual {v6, v10, v11}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 225
    .line 226
    .line 227
    const-string v10, ", md5="

    .line 228
    .line 229
    invoke-virtual {v6, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 230
    .line 231
    .line 232
    invoke-interface/range {p1 .. p1}, Lcom/netease/cloudmusic/player/IAudioInfo;->getMd5()Ljava/lang/String;

    .line 233
    .line 234
    .line 235
    move-result-object v10

    .line 236
    invoke-virtual {v6, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 237
    .line 238
    .line 239
    const-string v10, ", config.loadType="

    .line 240
    .line 241
    invoke-virtual {v6, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 242
    .line 243
    .line 244
    iget v10, v4, Lcom/netease/cloudmusic/module/player/datasource/ComplexBaseDataSource$d;->a:I

    .line 245
    .line 246
    invoke-virtual {v6, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 247
    .line 248
    .line 249
    const-string v10, ", playWhenPrepared="

    .line 250
    .line 251
    invoke-virtual {v6, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 252
    .line 253
    .line 254
    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    .line 255
    .line 256
    .line 257
    const-string v3, ", ksong="

    .line 258
    .line 259
    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 260
    .line 261
    .line 262
    invoke-interface/range {p1 .. p1}, Lcom/netease/cloudmusic/player/IAudioInfo;->isKSongAudio()Z

    .line 263
    .line 264
    .line 265
    move-result v3

    .line 266
    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    .line 267
    .line 268
    .line 269
    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 270
    .line 271
    .line 272
    move-result-object v3

    .line 273
    const/4 v6, 0x4

    .line 274
    invoke-static {v5, v3, v9, v6, v9}, Lcom/netease/cloudmusic/player/utils/PlayerLogUtils;->w$default(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;ILjava/lang/Object;)V

    .line 275
    .line 276
    .line 277
    iget-object v3, v0, Lwi/j0;->d:Lwi/s;

    .line 278
    .line 279
    if-eqz v3, :cond_123

    .line 280
    .line 281
    invoke-interface {v3}, Lhf/a;->o()Lcom/netease/cloudmusic/module/player/datasource/IDataSource;

    .line 282
    .line 283
    .line 284
    move-result-object v3

    .line 285
    if-eqz v3, :cond_123

    .line 286
    .line 287
    invoke-interface {v3}, Lcom/netease/cloudmusic/module/player/datasource/IDataSource;->getNextMusicMeta()Lcom/netease/cloudmusic/module/player/datasource/biz/BizMusicMeta;

    .line 288
    .line 289
    .line 290
    move-result-object v3

    .line 291
    goto :goto_124

    .line 292
    :cond_123
    move-object v3, v9

    .line 293
    :goto_124
    if-eqz v3, :cond_13e

    .line 294
    .line 295
    invoke-interface {v3}, Lcom/netease/cloudmusic/module/player/datasource/MusicMeta;->getId()J

    .line 296
    .line 297
    .line 298
    move-result-wide v5

    .line 299
    new-instance v10, Lcom/netease/cloudmusic/iotsdk/repository/music/song/bean/BizMusicInfo;

    .line 300
    .line 301
    invoke-direct {v10, v1}, Lcom/netease/cloudmusic/iotsdk/repository/music/song/bean/BizMusicInfo;-><init>(Lcom/netease/cloudmusic/player/IAudioInfo;)V

    .line 302
    .line 303
    .line 304
    invoke-virtual {v10}, Lcom/netease/cloudmusic/iotsdk/repository/music/song/bean/BizMusicInfo;->getId()J

    .line 305
    .line 306
    .line 307
    move-result-wide v10

    .line 308
    cmp-long v12, v5, v10

    .line 309
    .line 310
    if-nez v12, :cond_13e

    .line 311
    .line 312
    sget-object v5, Lcom/netease/cloudmusic/player/ofs/j;->c:Lcom/netease/cloudmusic/player/ofs/j$a;

    .line 313
    .line 314
    invoke-virtual {v5, v3, v4, v8}, Lcom/netease/cloudmusic/player/ofs/j$a;->a(Lcom/netease/cloudmusic/module/player/datasource/biz/BizMusicMeta;Lcom/netease/cloudmusic/module/player/datasource/ComplexBaseDataSource$d;Lcom/netease/cloudmusic/meta/virtual/UrlInfo;)Lcom/netease/cloudmusic/player/ofs/j;

    .line 315
    .line 316
    .line 317
    move-result-object v3

    .line 318
    goto :goto_144

    .line 319
    :cond_13e
    sget-object v3, Lcom/netease/cloudmusic/player/ofs/j;->c:Lcom/netease/cloudmusic/player/ofs/j$a;

    .line 320
    .line 321
    invoke-virtual {v3, v1, v4, v8}, Lcom/netease/cloudmusic/player/ofs/j$a;->b(Lcom/netease/cloudmusic/player/IAudioInfo;Lcom/netease/cloudmusic/module/player/datasource/ComplexBaseDataSource$d;Lcom/netease/cloudmusic/meta/virtual/UrlInfo;)Lcom/netease/cloudmusic/player/ofs/j;

    .line 322
    .line 323
    .line 324
    move-result-object v3

    .line 325
    :goto_144
    if-eqz v2, :cond_162

    .line 326
    .line 327
    invoke-interface/range {p1 .. p1}, Lcom/netease/cloudmusic/player/IAudioInfo;->getAudioId()Ljava/lang/String;

    .line 328
    .line 329
    .line 330
    move-result-object v4

    .line 331
    invoke-interface/range {p2 .. p2}, Lcom/netease/cloudmusic/player/IAudioInfo;->getAudioId()Ljava/lang/String;

    .line 332
    .line 333
    .line 334
    move-result-object v5

    .line 335
    invoke-static {v4, v5}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 336
    .line 337
    .line 338
    move-result v4

    .line 339
    if-nez v4, :cond_162

    .line 340
    .line 341
    invoke-virtual {v7, v2}, Lcom/netease/cloudmusic/player/cache/PlayerCacheUtils;->cacheCompleted(Lcom/netease/cloudmusic/player/IAudioInfo;)Z

    .line 342
    .line 343
    .line 344
    move-result v4

    .line 345
    if-nez v4, :cond_162

    .line 346
    .line 347
    new-instance v4, Lcom/netease/cloudmusic/iotsdk/repository/music/song/bean/BizMusicInfo;

    .line 348
    .line 349
    invoke-direct {v4, v2}, Lcom/netease/cloudmusic/iotsdk/repository/music/song/bean/BizMusicInfo;-><init>(Lcom/netease/cloudmusic/player/IAudioInfo;)V

    .line 350
    .line 351
    .line 352
    invoke-virtual {v3, v4}, Lcom/netease/cloudmusic/module/player/datasource/ComplexBaseDataSource;->setNextMusicMeta(Lcom/netease/cloudmusic/module/player/datasource/biz/BizMusicMeta;)V

    .line 353
    .line 354
    .line 355
    :cond_162
    iput-object v3, v0, Lwi/j0;->j:Lcom/netease/cloudmusic/module/player/datasource/IDataSource;

    .line 356
    .line 357
    sget-object v2, Lcom/netease/cloudmusic/module/player/monitor/model/PlayerStageName;->PLAYER_STAGE:Lcom/netease/cloudmusic/module/player/monitor/model/PlayerStageName;

    .line 358
    .line 359
    invoke-virtual {v2}, Lcom/netease/cloudmusic/module/player/monitor/model/PlayerStageName;->getStageName()Ljava/lang/String;

    .line 360
    .line 361
    .line 362
    move-result-object v2

    .line 363
    invoke-static {v2}, Lef/b;->p(Ljava/lang/String;)V

    .line 364
    .line 365
    .line 366
    sget-object v2, Lcom/netease/cloudmusic/module/player/monitor/model/PlayerStageModuleName;->PLAYER_INITIALIZE_MODULE:Lcom/netease/cloudmusic/module/player/monitor/model/PlayerStageModuleName;

    .line 367
    .line 368
    invoke-virtual {v2}, Lcom/netease/cloudmusic/module/player/monitor/model/PlayerStageModuleName;->getModuleName()Ljava/lang/String;

    .line 369
    .line 370
    .line 371
    move-result-object v2

    .line 372
    invoke-static {v2}, Lef/b;->o(Ljava/lang/String;)V

    .line 373
    .line 374
    .line 375
    iget-object v2, v0, Lwi/j0;->d:Lwi/s;

    .line 376
    .line 377
    if-eqz v2, :cond_1be

    .line 378
    .line 379
    invoke-interface {v2}, Lhf/a;->o()Lcom/netease/cloudmusic/module/player/datasource/IDataSource;

    .line 380
    .line 381
    .line 382
    move-result-object v2

    .line 383
    if-eqz v2, :cond_1be

    .line 384
    .line 385
    iget-object v2, v0, Lwi/j0;->d:Lwi/s;

    .line 386
    .line 387
    if-eqz v2, :cond_189

    .line 388
    .line 389
    invoke-interface {v2}, Lhf/a;->o()Lcom/netease/cloudmusic/module/player/datasource/IDataSource;

    .line 390
    .line 391
    .line 392
    move-result-object v2

    .line 393
    goto :goto_18a

    .line 394
    :cond_189
    move-object v2, v9

    .line 395
    :goto_18a
    if-eqz v2, :cond_191

    .line 396
    .line 397
    invoke-interface {v2}, Lcom/netease/cloudmusic/module/player/datasource/IDataSource;->getDataSourceType()Lcom/netease/cloudmusic/module/player/datasource/IDataSource$a;

    .line 398
    .line 399
    .line 400
    move-result-object v4

    .line 401
    goto :goto_192

    .line 402
    :cond_191
    move-object v4, v9

    .line 403
    :goto_192
    sget-object v5, Lcom/netease/cloudmusic/module/player/datasource/IDataSource$a;->a:Lcom/netease/cloudmusic/module/player/datasource/IDataSource$a;

    .line 404
    .line 405
    if-ne v4, v5, :cond_199

    .line 406
    .line 407
    const-string v4, "remote"

    .line 408
    .line 409
    goto :goto_1aa

    .line 410
    :cond_199
    if-eqz v2, :cond_1a0

    .line 411
    .line 412
    invoke-interface {v2}, Lcom/netease/cloudmusic/module/player/datasource/IDataSource;->getDataSourceType()Lcom/netease/cloudmusic/module/player/datasource/IDataSource$a;

    .line 413
    .line 414
    .line 415
    move-result-object v4

    .line 416
    goto :goto_1a1

    .line 417
    :cond_1a0
    move-object v4, v9

    .line 418
    :goto_1a1
    sget-object v5, Lcom/netease/cloudmusic/module/player/datasource/IDataSource$a;->b:Lcom/netease/cloudmusic/module/player/datasource/IDataSource$a;

    .line 419
    .line 420
    if-ne v4, v5, :cond_1a8

    .line 421
    .line 422
    const-string v4, "local"

    .line 423
    .line 424
    goto :goto_1aa

    .line 425
    :cond_1a8
    const-string v4, "complexLocal"

    .line 426
    .line 427
    :goto_1aa
    const-string v5, "audioFileType"

    .line 428
    .line 429
    invoke-static {v5, v4}, Lef/b;->C(Ljava/lang/String;Ljava/lang/Object;)V

    .line 430
    .line 431
    .line 432
    if-eqz v2, :cond_1b9

    .line 433
    .line 434
    invoke-interface {v2}, Lcom/netease/cloudmusic/module/player/datasource/IBaseDataSource;->getSize()J

    .line 435
    .line 436
    .line 437
    move-result-wide v4

    .line 438
    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 439
    .line 440
    .line 441
    move-result-object v9

    .line 442
    :cond_1b9
    const-string v2, "songSizeFromDatasource"

    .line 443
    .line 444
    invoke-static {v2, v9}, Lef/b;->C(Ljava/lang/String;Ljava/lang/Object;)V

    .line 445
    .line 446
    .line 447
    :cond_1be
    new-instance v2, Lcom/netease/cloudmusic/iotsdk/repository/music/song/bean/BizMusicInfo;

    .line 448
    .line 449
    invoke-direct {v2, v1}, Lcom/netease/cloudmusic/iotsdk/repository/music/song/bean/BizMusicInfo;-><init>(Lcom/netease/cloudmusic/player/IAudioInfo;)V

    .line 450
    .line 451
    .line 452
    invoke-virtual {v2}, Lcom/netease/cloudmusic/iotsdk/repository/music/song/bean/BizMusicInfo;->getId()J

    .line 453
    .line 454
    .line 455
    move-result-wide v4

    .line 456
    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 457
    .line 458
    .line 459
    move-result-object v2

    .line 460
    const-string v4, "datasourceSongId"

    .line 461
    .line 462
    invoke-static {v4, v2}, Lef/b;->C(Ljava/lang/String;Ljava/lang/Object;)V

    .line 463
    .line 464
    .line 465
    sget-object v2, Lcom/netease/cloudmusic/player/AudioAgent;->INSTANCE:Lcom/netease/cloudmusic/player/AudioAgent;

    .line 466
    .line 467
    invoke-virtual {v2}, Lcom/netease/cloudmusic/player/AudioAgent;->getPlayMode()Lkotlinx/coroutines/flow/t;

    .line 468
    .line 469
    .line 470
    move-result-object v2

    .line 471
    invoke-interface {v2}, Lkotlinx/coroutines/flow/t;->getValue()Ljava/lang/Object;

    .line 472
    .line 473
    .line 474
    move-result-object v2

    .line 475
    const-string v4, "playMode"

    .line 476
    .line 477
    invoke-static {v4, v2}, Lef/b;->C(Ljava/lang/String;Ljava/lang/Object;)V

    .line 478
    .line 479
    .line 480
    invoke-virtual/range {p0 .. p1}, Lwi/j0;->S(Lcom/netease/cloudmusic/player/IAudioInfo;)Ljava/lang/String;

    .line 481
    .line 482
    .line 483
    move-result-object v2

    .line 484
    const-string v4, "audioType"

    .line 485
    .line 486
    invoke-static {v4, v2}, Lef/b;->C(Ljava/lang/String;Ljava/lang/Object;)V

    .line 487
    .line 488
    .line 489
    sget-object v2, Lcom/netease/cloudmusic/iotsdk/repository/utils/auto/AudioBitrateValue;->Companion:Lcom/netease/cloudmusic/iotsdk/repository/utils/auto/AudioBitrateValue$Companion;

    .line 490
    .line 491
    invoke-interface/range {p1 .. p1}, Lcom/netease/cloudmusic/player/IAudioInfo;->getAudioBitrate()J

    .line 492
    .line 493
    .line 494
    move-result-wide v4

    .line 495
    invoke-virtual {v2, v4, v5}, Lcom/netease/cloudmusic/iotsdk/repository/utils/auto/AudioBitrateValue$Companion;->fromBitrate(J)Lcom/netease/cloudmusic/iotsdk/repository/utils/auto/AudioBitrateValue;

    .line 496
    .line 497
    .line 498
    move-result-object v2

    .line 499
    invoke-virtual {v2}, Lcom/netease/cloudmusic/iotsdk/repository/utils/auto/AudioBitrateValue;->getReadname()Ljava/lang/String;

    .line 500
    .line 501
    .line 502
    move-result-object v2

    .line 503
    const-string v4, "audioQuality"

    .line 504
    .line 505
    invoke-static {v4, v2}, Lef/b;->C(Ljava/lang/String;Ljava/lang/Object;)V

    .line 506
    .line 507
    .line 508
    iget-object v2, v0, Lwi/j0;->d:Lwi/s;

    .line 509
    .line 510
    if-eqz v2, :cond_206

    .line 511
    .line 512
    invoke-interface/range {p1 .. p1}, Lcom/netease/cloudmusic/player/IAudioInfo;->isKSongAudio()Z

    .line 513
    .line 514
    .line 515
    move-result v4

    .line 516
    invoke-interface {v2, v4}, Lwi/s;->j(Z)V

    .line 517
    .line 518
    .line 519
    :cond_206
    iget-object v2, v0, Lwi/j0;->d:Lwi/s;

    .line 520
    .line 521
    if-eqz v2, :cond_212

    .line 522
    .line 523
    new-instance v4, Lwi/j0$d;

    .line 524
    .line 525
    invoke-direct {v4, v1, v0}, Lwi/j0$d;-><init>(Lcom/netease/cloudmusic/player/IAudioInfo;Lwi/j0;)V

    .line 526
    .line 527
    .line 528
    invoke-interface {v2, v3, v4}, Lhf/a;->q(Lcom/netease/cloudmusic/module/player/datasource/IDataSource;Lhf/a$a;)V

    .line 529
    .line 530
    .line 531
    :cond_212
    iget-object v1, v0, Lwi/j0;->e:Lkotlinx/coroutines/flow/m;

    .line 532
    .line 533
    sget-object v2, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    .line 534
    .line 535
    invoke-interface {v1, v2}, Lkotlinx/coroutines/flow/m;->setValue(Ljava/lang/Object;)V

    .line 536
    .line 537
    .line 538
    return-void
.end method
