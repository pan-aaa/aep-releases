.method public I(Lcom/netease/cloudmusic/module/player/datasource/IDataSource;Lcom/netease/cloudmusic/module/player/datasource/IDataSource;Z)V
    .registers 10
    .param p2    # Lcom/netease/cloudmusic/module/player/datasource/IDataSource;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/netease/cloudmusic/module/player/datasource/IDataSource<",
            "Lcom/netease/cloudmusic/iotsdk/repository/music/song/bean/BizMusicInfo;",
            ">;",
            "Lcom/netease/cloudmusic/module/player/datasource/IDataSource<",
            "Lcom/netease/cloudmusic/iotsdk/repository/music/song/bean/BizMusicInfo;",
            ">;Z)V"
        }
    .end annotation

    .line 1
    iget-object v0, p0, Lwi/w;->m:Laf/b;

    .line 2
    .line 3
    if-eqz v0, :cond_13

    .line 4
    .line 5
    invoke-virtual {p0}, Lwi/w;->k0()Z

    .line 6
    .line 7
    .line 8
    move-result v0

    .line 9
    if-eqz v0, :cond_13

    .line 10
    .line 11
    iget-object v0, p0, Lwi/w;->a:Ljava/lang/String;

    .line 12
    .line 13
    const-string v1, "playing dolby"

    .line 14
    .line 15
    const/4 v2, 0x0

    .line 16
    invoke-static {v0, v1, v2}, Lcom/netease/cloudmusic/player/utils/PlayerLogUtils;->i(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 17
    .line 18
    .line 19
    goto :goto_22

    .line 20
    :cond_13
    iget-object v0, p0, Lwi/w;->m:Laf/b;

    .line 21
    .line 22
    if-eqz v0, :cond_22

    .line 23
    .line 24
    iget-object v0, p0, Lwi/w;->b:Lwi/u;

    .line 25
    .line 26
    invoke-interface {v0}, Lwi/u;->p()Z

    .line 27
    .line 28
    .line 29
    move-result v0

    .line 30
    if-eqz v0, :cond_22

    .line 31
    .line 32
    invoke-virtual {p0}, Lwi/w;->h0()V

    .line 33
    .line 34
    .line 35
    :cond_22
    :goto_22
    iget-object v0, p0, Lwi/w;->F:Lcom/netease/cloudmusic/module/player/audioeffect/core/meta/AudioAdjustEffectInfo;

    .line 36
    .line 37
    if-nez v0, :cond_2c

    .line 38
    .line 39
    invoke-virtual {p0}, Lwi/w;->i0()Z

    .line 40
    .line 41
    .line 42
    move-result v0

    .line 43
    if-eqz v0, :cond_2f

    .line 44
    .line 45
    :cond_2c
    invoke-virtual {p0}, Lwi/w;->e0()V

    .line 46
    .line 47
    .line 48
    :cond_2f
    iput-object p1, p0, Lwi/w;->g:Lcom/netease/cloudmusic/module/player/datasource/IDataSource;

    .line 49
    .line 50
    iput-boolean p3, p0, Lwi/w;->h:Z

    .line 51
    .line 52
    const-string v0, ", md5 ="

    .line 53
    .line 54
    const-string v1, ","

    .line 55
    .line 56
    if-eqz p3, :cond_88

    .line 57
    .line 58
    iget-object v2, p0, Lwi/w;->a:Ljava/lang/String;

    .line 59
    .line 60
    new-instance v3, Ljava/lang/StringBuilder;

    .line 61
    .line 62
    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    .line 63
    .line 64
    .line 65
    const-string v4, ">>>>begin play:"

    .line 66
    .line 67
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 68
    .line 69
    .line 70
    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 71
    .line 72
    .line 73
    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 74
    .line 75
    .line 76
    invoke-interface {p2}, Lcom/netease/cloudmusic/module/player/datasource/IDataSource;->getBizMusicMeta()Lcom/netease/cloudmusic/module/player/datasource/biz/BizMusicMeta;

    .line 77
    .line 78
    .line 79
    move-result-object v4

    .line 80
    invoke-interface {v4}, Lcom/netease/cloudmusic/module/player/datasource/MusicMeta;->getMusicName()Ljava/lang/String;

    .line 81
    .line 82
    .line 83
    move-result-object v4

    .line 84
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 85
    .line 86
    .line 87
    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 88
    .line 89
    .line 90
    invoke-interface {p2}, Lcom/netease/cloudmusic/module/player/datasource/IDataSource;->getBizMusicMeta()Lcom/netease/cloudmusic/module/player/datasource/biz/BizMusicMeta;

    .line 91
    .line 92
    .line 93
    move-result-object v4

    .line 94
    invoke-interface {v4}, Lcom/netease/cloudmusic/module/player/datasource/MusicMeta;->getId()J

    .line 95
    .line 96
    .line 97
    move-result-wide v4

    .line 98
    invoke-virtual {v3, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 99
    .line 100
    .line 101
    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 102
    .line 103
    .line 104
    invoke-interface {p2}, Lcom/netease/cloudmusic/module/player/datasource/IDataSource;->getBizMusicMeta()Lcom/netease/cloudmusic/module/player/datasource/biz/BizMusicMeta;

    .line 105
    .line 106
    .line 107
    move-result-object v1

    .line 108
    invoke-interface {v1}, Lcom/netease/cloudmusic/module/player/datasource/MusicMeta;->getCurrentBitRate()I

    .line 109
    .line 110
    .line 111
    move-result v1

    .line 112
    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 113
    .line 114
    .line 115
    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 116
    .line 117
    .line 118
    invoke-interface {p2}, Lcom/netease/cloudmusic/module/player/datasource/IDataSource;->getBizMusicMeta()Lcom/netease/cloudmusic/module/player/datasource/biz/BizMusicMeta;

    .line 119
    .line 120
    .line 121
    move-result-object v0

    .line 122
    invoke-interface {v0}, Lcom/netease/cloudmusic/module/player/datasource/MusicMeta;->getCurrentMd5()Ljava/lang/String;

    .line 123
    .line 124
    .line 125
    move-result-object v0

    .line 126
    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 127
    .line 128
    .line 129
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 130
    .line 131
    .line 132
    move-result-object v0

    .line 133
    invoke-virtual {p0, v2, v0}, Lwi/w;->K(Ljava/lang/String;Ljava/lang/String;)V

    .line 134
    .line 135
    .line 136
    goto :goto_d6

    .line 137
    :cond_88
    iget-object v2, p0, Lwi/w;->a:Ljava/lang/String;

    .line 138
    .line 139
    new-instance v3, Ljava/lang/StringBuilder;

    .line 140
    .line 141
    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    .line 142
    .line 143
    .line 144
    const-string v4, ">>>>begin play from next part:"

    .line 145
    .line 146
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 147
    .line 148
    .line 149
    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 150
    .line 151
    .line 152
    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 153
    .line 154
    .line 155
    invoke-interface {p2}, Lcom/netease/cloudmusic/module/player/datasource/IDataSource;->getBizMusicMeta()Lcom/netease/cloudmusic/module/player/datasource/biz/BizMusicMeta;

    .line 156
    .line 157
    .line 158
    move-result-object v4

    .line 159
    invoke-interface {v4}, Lcom/netease/cloudmusic/module/player/datasource/MusicMeta;->getMusicName()Ljava/lang/String;

    .line 160
    .line 161
    .line 162
    move-result-object v4

    .line 163
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 164
    .line 165
    .line 166
    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 167
    .line 168
    .line 169
    invoke-interface {p2}, Lcom/netease/cloudmusic/module/player/datasource/IDataSource;->getBizMusicMeta()Lcom/netease/cloudmusic/module/player/datasource/biz/BizMusicMeta;

    .line 170
    .line 171
    .line 172
    move-result-object v4

    .line 173
    invoke-interface {v4}, Lcom/netease/cloudmusic/module/player/datasource/MusicMeta;->getId()J

    .line 174
    .line 175
    .line 176
    move-result-wide v4

    .line 177
    invoke-virtual {v3, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 178
    .line 179
    .line 180
    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 181
    .line 182
    .line 183
    invoke-interface {p2}, Lcom/netease/cloudmusic/module/player/datasource/IDataSource;->getBizMusicMeta()Lcom/netease/cloudmusic/module/player/datasource/biz/BizMusicMeta;

    .line 184
    .line 185
    .line 186
    move-result-object v1

    .line 187
    invoke-interface {v1}, Lcom/netease/cloudmusic/module/player/datasource/MusicMeta;->getCurrentBitRate()I

    .line 188
    .line 189
    .line 190
    move-result v1

    .line 191
    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 192
    .line 193
    .line 194
    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 195
    .line 196
    .line 197
    invoke-interface {p2}, Lcom/netease/cloudmusic/module/player/datasource/IDataSource;->getBizMusicMeta()Lcom/netease/cloudmusic/module/player/datasource/biz/BizMusicMeta;

    .line 198
    .line 199
    .line 200
    move-result-object v0

    .line 201
    invoke-interface {v0}, Lcom/netease/cloudmusic/module/player/datasource/MusicMeta;->getCurrentMd5()Ljava/lang/String;

    .line 202
    .line 203
    .line 204
    move-result-object v0

    .line 205
    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 206
    .line 207
    .line 208
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 209
    .line 210
    .line 211
    move-result-object v0

    .line 212
    invoke-virtual {p0, v2, v0}, Lwi/w;->K(Ljava/lang/String;Ljava/lang/String;)V

    .line 213
    .line 214
    .line 215
    :goto_d6
    :try_start_d6
    iget-object v0, p0, Lwi/w;->m:Laf/b;

    .line 216
    .line 217
    if-eqz v0, :cond_e6

    .line 218
    .line 219
    invoke-interface {v0}, Laf/b;->isEventHandlerThreadAlive()Z

    .line 220
    .line 221
    .line 222
    move-result v0

    .line 223
    if-nez v0, :cond_e6

    .line 224
    .line 225
    invoke-virtual {p0}, Lwi/w;->reset()V

    .line 226
    .line 227
    .line 228
    invoke-virtual {p0}, Lwi/w;->m0()V

    .line 229
    .line 230
    .line 231
    :cond_e6
    invoke-virtual {p0}, Lwi/w;->T()V

    .line 232
    .line 233
    .line 234
    const/4 v0, 0x0

    .line 235
    iput-boolean v0, p0, Lwi/w;->v:Z

    .line 236
    .line 237
    iget v1, p0, Lwi/w;->c:I

    .line 238
    .line 239
    invoke-virtual {p0, p1, p2, p3}, Lwi/w;->Q(Lcom/netease/cloudmusic/module/player/datasource/IDataSource;Lcom/netease/cloudmusic/module/player/datasource/IDataSource;Z)V

    .line 240
    .line 241
    .line 242
    invoke-virtual {p0}, Lwi/w;->t0()V

    .line 243
    .line 244
    .line 245
    const/high16 v2, -0x80000000

    .line 246
    .line 247
    iput v2, p0, Lwi/w;->c:I

    .line 248
    .line 249
    iget-object v3, p0, Lwi/w;->m:Laf/b;

    .line 250
    .line 251
    if-eqz v3, :cond_10a

    .line 252
    .line 253
    iget v4, p0, Lwi/w;->y:I

    .line 254
    .line 255
    invoke-interface {v3, v4}, Laf/b;->setAudioStreamType(I)V

    .line 256
    .line 257
    .line 258
    iget v3, p0, Lwi/w;->y:I

    .line 259
    .line 260
    iput v3, p0, Lwi/w;->z:I

    .line 261
    .line 262
    iget-object v3, p0, Lwi/w;->m:Laf/b;

    .line 263
    .line 264
    invoke-interface {v3, p2}, Laf/b;->setDataSource(Lcom/netease/cloudmusic/module/player/datasource/IBaseDataSource;)V

    .line 265
    .line 266
    .line 267
    :cond_10a
    invoke-virtual {p0, p1, p3}, Lwi/w;->J(Lcom/netease/cloudmusic/module/player/datasource/IDataSource;Z)V

    .line 268
    .line 269
    .line 270
    sget-object p1, Lcom/netease/cloudmusic/module/player/monitor/model/PlayerStageModuleName;->PLAYER_INITIALIZE_MODULE:Lcom/netease/cloudmusic/module/player/monitor/model/PlayerStageModuleName;

    .line 271
    .line 272
    invoke-virtual {p1}, Lcom/netease/cloudmusic/module/player/monitor/model/PlayerStageModuleName;->getModuleName()Ljava/lang/String;

    .line 273
    .line 274
    .line 275
    move-result-object p1

    .line 276
    invoke-static {p1}, Lef/b;->t(Ljava/lang/String;)V

    .line 277
    .line 278
    .line 279
    iget-boolean p1, p0, Lwi/w;->K:Z

    .line 280
    .line 281
    if-eqz p1, :cond_121

    .line 282
    .line 283
    iget-object p1, p0, Lwi/w;->m:Laf/b;

    .line 284
    .line 285
    const/4 p2, 0x2

    .line 286
    invoke-interface {p1, p2}, Laf/b;->setMusicMode(I)V

    .line 287
    .line 288
    .line 289
    goto :goto_126

    .line 290
    :cond_121
    iget-object p1, p0, Lwi/w;->m:Laf/b;

    .line 291
    .line 292
    invoke-interface {p1, v0}, Laf/b;->setMusicMode(I)V

    .line 293
    .line 294
    .line 295
    :goto_126
    iget-object p1, p0, Lwi/w;->m:Laf/b;

    .line 296
    .line 297
    iget-object p2, p0, Lwi/w;->L:Landroid/media/AudioAttributes;

    .line 298
    .line 299
    invoke-interface {p1, p2}, Laf/b;->setAudioAttributes(Landroid/media/AudioAttributes;)V

    .line 300
    .line 301
    .line 302
    iget-object p1, p0, Lwi/w;->m:Laf/b;

    .line 303
    .line 304
    invoke-interface {p1}, Laf/b;->prepareAsync()V

    .line 305
    .line 306
    .line 307
    iget-object p1, p0, Lwi/w;->a:Ljava/lang/String;

    .line 308
    .line 309
    new-instance p2, Ljava/lang/StringBuilder;

    .line 310
    .line 311
    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    .line 312
    .line 313
    .line 314
    const-string p3, "onPreparing(): hasCallback="

    .line 315
    .line 316
    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 317
    .line 318
    .line 319
    iget-object p3, p0, Lwi/w;->d:Lhf/a$b;

    .line 320
    .line 321
    if-eqz p3, :cond_143

    .line 322
    .line 323
    const/4 v0, 0x1

    .line 324
    :cond_143
    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    .line 325
    .line 326
    .line 327
    const-string p3, ", lastState="

    .line 328
    .line 329
    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 330
    .line 331
    .line 332
    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 333
    .line 334
    .line 335
    const-string p3, ", mState="

    .line 336
    .line 337
    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 338
    .line 339
    .line 340
    iget p3, p0, Lwi/w;->c:I

    .line 341
    .line 342
    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 343
    .line 344
    .line 345
    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 346
    .line 347
    .line 348
    move-result-object p2

    .line 349
    invoke-virtual {p0, p1, p2}, Lwi/w;->K(Ljava/lang/String;Ljava/lang/String;)V

    .line 350
    .line 351
    .line 352
    iget-object p1, p0, Lwi/w;->d:Lhf/a$b;

    .line 353
    .line 354
    if-eqz p1, :cond_166

    .line 355
    .line 356
    invoke-virtual {p0, v2}, Lwi/w;->c0(I)V

    .line 357
    .line 358
    .line 359
    :cond_166
    iget-object p1, p0, Lwi/w;->m:Laf/b;

    .line 360
    .line 361
    invoke-static {}, Lcom/netease/cloudmusic/player/ai/NPUPlayerManager;->getPlayerAIInterface()Laf/f;

    .line 362
    .line 363
    .line 364
    move-result-object p2

    .line 365
    invoke-interface {p1, p2}, Laf/b;->setAudioAIProcessor(Laf/f;)V
    :try_end_16f
    .catch Ljava/io/IOException; {:try_start_d6 .. :try_end_16f} :catch_170

    .line 366
    .line 367
    .line 368
    goto :goto_17f

    .line 369
    :catch_170
    move-exception p1

    .line 370
    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    .line 371
    .line 372
    .line 373
    iget-object v1, p0, Lwi/w;->m:Laf/b;

    .line 374
    .line 375
    const/16 v2, -0x3ec

    .line 376
    .line 377
    const/4 v3, 0x0

    .line 378
    const/4 v4, 0x0

    .line 379
    const/4 v5, 0x0

    .line 380
    move-object v0, p0

    .line 381
    invoke-virtual/range {v0 .. v5}, Lwi/w;->O(Laf/b;IIILjava/lang/Object;)Z

    .line 382
    .line 383
    .line 384
    :goto_17f
    return-void
.end method
