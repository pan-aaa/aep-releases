.method private handleMessageInner(Landroid/os/Message;)V
    .registers 19

    .line 1
    move-object/from16 v1, p0

    .line 2
    .line 3
    move-object/from16 v0, p1

    .line 4
    .line 5
    iget-object v2, v1, Lcom/netease/cloudmusic/media/audioplayer/NCMAudioPlayer$EventHandler;->mMediaPlayer:Lcom/netease/cloudmusic/media/audioplayer/NCMAudioPlayer;

    .line 6
    .line 7
    invoke-static {v2}, Lcom/netease/cloudmusic/media/audioplayer/NCMAudioPlayer;->access$400(Lcom/netease/cloudmusic/media/audioplayer/NCMAudioPlayer;)Lcom/netease/cloudmusic/media/audioplayer/NCMNativeAudioPlayer;

    .line 8
    .line 9
    .line 10
    move-result-object v2

    .line 11
    iget-wide v2, v2, Lcom/netease/cloudmusic/media/audioplayer/NCMNativeAudioPlayer;->mNativeContext:J

    .line 12
    .line 13
    const-wide/16 v4, 0x0

    .line 14
    .line 15
    cmp-long v6, v2, v4

    .line 16
    .line 17
    if-nez v6, :cond_23

    .line 18
    .line 19
    invoke-static {}, Lcom/netease/cloudmusic/media/audioplayer/NCMAudioPlayer;->access$200()Ldf/d;

    .line 20
    .line 21
    .line 22
    move-result-object v0

    .line 23
    iget-object v2, v1, Lcom/netease/cloudmusic/media/audioplayer/NCMAudioPlayer$EventHandler;->this$0:Lcom/netease/cloudmusic/media/audioplayer/NCMAudioPlayer;

    .line 24
    .line 25
    invoke-static {v2}, Lcom/netease/cloudmusic/media/audioplayer/NCMAudioPlayer;->access$100(Lcom/netease/cloudmusic/media/audioplayer/NCMAudioPlayer;)Ljava/lang/String;

    .line 26
    .line 27
    .line 28
    move-result-object v2

    .line 29
    const-string v3, "mediaPlayer went away with unhandled events"

    .line 30
    .line 31
    const/4 v4, 0x0

    .line 32
    invoke-interface {v0, v2, v3, v4}, Ldf/d;->e(Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)V

    .line 33
    .line 34
    .line 35
    return-void

    .line 36
    :cond_23
    iget v2, v0, Landroid/os/Message;->what:I

    .line 37
    .line 38
    const/4 v3, 0x3

    .line 39
    const-string v4, "volume"

    .line 40
    .line 41
    const-string v5, "currentPosition"

    .line 42
    .line 43
    const/4 v6, 0x0

    .line 44
    const/4 v7, 0x4

    .line 45
    const/4 v8, 0x2

    .line 46
    const/4 v9, 0x1

    .line 47
    if-eq v2, v9, :cond_343

    .line 48
    .line 49
    if-eq v2, v8, :cond_2f9

    .line 50
    .line 51
    if-eq v2, v7, :cond_2af

    .line 52
    .line 53
    const/4 v10, 0x5

    .line 54
    if-eq v2, v10, :cond_29a

    .line 55
    .line 56
    const/4 v11, 0x6

    .line 57
    if-eq v2, v11, :cond_24c

    .line 58
    .line 59
    const/4 v12, 0x7

    .line 60
    if-eq v2, v12, :cond_200

    .line 61
    .line 62
    const/16 v13, 0x64

    .line 63
    .line 64
    const/16 v14, 0x66

    .line 65
    .line 66
    if-eq v2, v13, :cond_153

    .line 67
    .line 68
    if-eq v2, v14, :cond_153

    .line 69
    .line 70
    const/16 v10, 0xc8

    .line 71
    .line 72
    if-eq v2, v10, :cond_13a

    .line 73
    .line 74
    const/16 v10, 0x12c

    .line 75
    .line 76
    if-eq v2, v10, :cond_38b

    .line 77
    .line 78
    const/16 v10, 0x2bc

    .line 79
    .line 80
    if-eq v2, v10, :cond_123

    .line 81
    .line 82
    const/16 v10, 0x3e8

    .line 83
    .line 84
    if-eq v2, v10, :cond_c1

    .line 85
    .line 86
    const/16 v10, 0x7d0

    .line 87
    .line 88
    if-eq v2, v10, :cond_a7

    .line 89
    .line 90
    invoke-static {}, Lcom/netease/cloudmusic/media/audioplayer/NCMAudioPlayer;->access$200()Ldf/d;

    .line 91
    .line 92
    .line 93
    move-result-object v2

    .line 94
    iget-object v10, v1, Lcom/netease/cloudmusic/media/audioplayer/NCMAudioPlayer$EventHandler;->this$0:Lcom/netease/cloudmusic/media/audioplayer/NCMAudioPlayer;

    .line 95
    .line 96
    invoke-static {v10}, Lcom/netease/cloudmusic/media/audioplayer/NCMAudioPlayer;->access$100(Lcom/netease/cloudmusic/media/audioplayer/NCMAudioPlayer;)Ljava/lang/String;

    .line 97
    .line 98
    .line 99
    move-result-object v10

    .line 100
    invoke-static {}, Lcom/netease/cloudmusic/media/audioplayer/NCMAudioPlayer;->access$200()Ldf/d;

    .line 101
    .line 102
    .line 103
    move-result-object v11

    .line 104
    new-array v7, v7, [Ljava/lang/Object;

    .line 105
    .line 106
    aput-object v5, v7, v6

    .line 107
    .line 108
    iget-object v5, v1, Lcom/netease/cloudmusic/media/audioplayer/NCMAudioPlayer$EventHandler;->this$0:Lcom/netease/cloudmusic/media/audioplayer/NCMAudioPlayer;

    .line 109
    .line 110
    invoke-virtual {v5}, Lcom/netease/cloudmusic/media/audioplayer/NCMAudioPlayer;->getCurrentPosition()I

    .line 111
    .line 112
    .line 113
    move-result v5

    .line 114
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 115
    .line 116
    .line 117
    move-result-object v5

    .line 118
    aput-object v5, v7, v9

    .line 119
    .line 120
    aput-object v4, v7, v8

    .line 121
    .line 122
    iget-object v4, v1, Lcom/netease/cloudmusic/media/audioplayer/NCMAudioPlayer$EventHandler;->this$0:Lcom/netease/cloudmusic/media/audioplayer/NCMAudioPlayer;

    .line 123
    .line 124
    invoke-virtual {v4}, Lcom/netease/cloudmusic/media/audioplayer/NCMAudioPlayer;->getVolume()F

    .line 125
    .line 126
    .line 127
    move-result v4

    .line 128
    invoke-static {v4}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    .line 129
    .line 130
    .line 131
    move-result-object v4

    .line 132
    aput-object v4, v7, v3

    .line 133
    .line 134
    invoke-interface {v11, v7}, Ldf/d;->a([Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 135
    .line 136
    .line 137
    move-result-object v3

    .line 138
    const-string v4, "handleMessage default MEDIA_INFO"

    .line 139
    .line 140
    invoke-interface {v2, v10, v4, v3}, Ldf/d;->d(Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)V

    .line 141
    .line 142
    .line 143
    iget-object v2, v1, Lcom/netease/cloudmusic/media/audioplayer/NCMAudioPlayer$EventHandler;->this$0:Lcom/netease/cloudmusic/media/audioplayer/NCMAudioPlayer;

    .line 144
    .line 145
    invoke-static {v2}, Lcom/netease/cloudmusic/media/audioplayer/NCMAudioPlayer;->access$300(Lcom/netease/cloudmusic/media/audioplayer/NCMAudioPlayer;)Laf/d;

    .line 146
    .line 147
    .line 148
    move-result-object v2

    .line 149
    if-eqz v2, :cond_3c7

    .line 150
    .line 151
    iget-object v2, v1, Lcom/netease/cloudmusic/media/audioplayer/NCMAudioPlayer$EventHandler;->this$0:Lcom/netease/cloudmusic/media/audioplayer/NCMAudioPlayer;

    .line 152
    .line 153
    invoke-static {v2}, Lcom/netease/cloudmusic/media/audioplayer/NCMAudioPlayer;->access$300(Lcom/netease/cloudmusic/media/audioplayer/NCMAudioPlayer;)Laf/d;

    .line 154
    .line 155
    .line 156
    move-result-object v2

    .line 157
    iget-object v3, v1, Lcom/netease/cloudmusic/media/audioplayer/NCMAudioPlayer$EventHandler;->mMediaPlayer:Lcom/netease/cloudmusic/media/audioplayer/NCMAudioPlayer;

    .line 158
    .line 159
    iget v4, v0, Landroid/os/Message;->arg1:I

    .line 160
    .line 161
    iget v0, v0, Landroid/os/Message;->arg2:I

    .line 162
    .line 163
    invoke-interface {v2, v3, v4, v0}, Laf/d;->k(Laf/b;II)Z

    .line 164
    .line 165
    .line 166
    goto/16 :goto_3c7

    .line 167
    .line 168
    :cond_a7
    iget v0, v0, Landroid/os/Message;->arg1:I

    .line 169
    .line 170
    int-to-long v6, v0

    .line 171
    iget-object v0, v1, Lcom/netease/cloudmusic/media/audioplayer/NCMAudioPlayer$EventHandler;->this$0:Lcom/netease/cloudmusic/media/audioplayer/NCMAudioPlayer;

    .line 172
    .line 173
    invoke-static {v0}, Lcom/netease/cloudmusic/media/audioplayer/NCMAudioPlayer;->access$300(Lcom/netease/cloudmusic/media/audioplayer/NCMAudioPlayer;)Laf/d;

    .line 174
    .line 175
    .line 176
    move-result-object v0

    .line 177
    if-eqz v0, :cond_3c7

    .line 178
    .line 179
    iget-object v0, v1, Lcom/netease/cloudmusic/media/audioplayer/NCMAudioPlayer$EventHandler;->this$0:Lcom/netease/cloudmusic/media/audioplayer/NCMAudioPlayer;

    .line 180
    .line 181
    invoke-static {v0}, Lcom/netease/cloudmusic/media/audioplayer/NCMAudioPlayer;->access$300(Lcom/netease/cloudmusic/media/audioplayer/NCMAudioPlayer;)Laf/d;

    .line 182
    .line 183
    .line 184
    move-result-object v2

    .line 185
    iget-object v3, v1, Lcom/netease/cloudmusic/media/audioplayer/NCMAudioPlayer$EventHandler;->mMediaPlayer:Lcom/netease/cloudmusic/media/audioplayer/NCMAudioPlayer;

    .line 186
    .line 187
    const-wide/16 v4, 0x0

    .line 188
    .line 189
    invoke-interface/range {v2 .. v7}, Laf/d;->c(Laf/b;JJ)V

    .line 190
    .line 191
    .line 192
    goto/16 :goto_3c7

    .line 193
    .line 194
    :cond_c1
    invoke-static {}, Lcom/netease/cloudmusic/media/audioplayer/NCMAudioPlayer;->access$200()Ldf/d;

    .line 195
    .line 196
    .line 197
    move-result-object v2

    .line 198
    iget-object v10, v1, Lcom/netease/cloudmusic/media/audioplayer/NCMAudioPlayer$EventHandler;->this$0:Lcom/netease/cloudmusic/media/audioplayer/NCMAudioPlayer;

    .line 199
    .line 200
    invoke-static {v10}, Lcom/netease/cloudmusic/media/audioplayer/NCMAudioPlayer;->access$100(Lcom/netease/cloudmusic/media/audioplayer/NCMAudioPlayer;)Ljava/lang/String;

    .line 201
    .line 202
    .line 203
    move-result-object v10

    .line 204
    invoke-static {}, Lcom/netease/cloudmusic/media/audioplayer/NCMAudioPlayer;->access$200()Ldf/d;

    .line 205
    .line 206
    .line 207
    move-result-object v11

    .line 208
    new-array v7, v7, [Ljava/lang/Object;

    .line 209
    .line 210
    aput-object v5, v7, v6

    .line 211
    .line 212
    iget-object v5, v1, Lcom/netease/cloudmusic/media/audioplayer/NCMAudioPlayer$EventHandler;->this$0:Lcom/netease/cloudmusic/media/audioplayer/NCMAudioPlayer;

    .line 213
    .line 214
    invoke-virtual {v5}, Lcom/netease/cloudmusic/media/audioplayer/NCMAudioPlayer;->getCurrentPosition()I

    .line 215
    .line 216
    .line 217
    move-result v5

    .line 218
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 219
    .line 220
    .line 221
    move-result-object v5

    .line 222
    aput-object v5, v7, v9

    .line 223
    .line 224
    aput-object v4, v7, v8

    .line 225
    .line 226
    iget-object v4, v1, Lcom/netease/cloudmusic/media/audioplayer/NCMAudioPlayer$EventHandler;->this$0:Lcom/netease/cloudmusic/media/audioplayer/NCMAudioPlayer;

    .line 227
    .line 228
    invoke-virtual {v4}, Lcom/netease/cloudmusic/media/audioplayer/NCMAudioPlayer;->getVolume()F

    .line 229
    .line 230
    .line 231
    move-result v4

    .line 232
    invoke-static {v4}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    .line 233
    .line 234
    .line 235
    move-result-object v4

    .line 236
    aput-object v4, v7, v3

    .line 237
    .line 238
    invoke-interface {v11, v7}, Ldf/d;->a([Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 239
    .line 240
    .line 241
    move-result-object v3

    .line 242
    const-string v4, "handleMessage MEDIA_TRACK_CHANGE"

    .line 243
    .line 244
    invoke-interface {v2, v10, v4, v3}, Ldf/d;->d(Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)V

    .line 245
    .line 246
    .line 247
    iget-object v2, v1, Lcom/netease/cloudmusic/media/audioplayer/NCMAudioPlayer$EventHandler;->this$0:Lcom/netease/cloudmusic/media/audioplayer/NCMAudioPlayer;

    .line 248
    .line 249
    invoke-static {v2}, Lcom/netease/cloudmusic/media/audioplayer/NCMAudioPlayer;->access$300(Lcom/netease/cloudmusic/media/audioplayer/NCMAudioPlayer;)Laf/d;

    .line 250
    .line 251
    .line 252
    move-result-object v2

    .line 253
    if-eqz v2, :cond_3c7

    .line 254
    .line 255
    iget-object v0, v0, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 256
    .line 257
    if-eqz v0, :cond_10c

    .line 258
    .line 259
    :try_start_102
    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    .line 260
    .line 261
    .line 262
    move-result-object v0
    :try_end_106
    .catch Ljava/lang/ClassCastException; {:try_start_102 .. :try_end_106} :catch_107

    .line 263
    goto :goto_10e

    .line 264
    :catch_107
    move-exception v0

    .line 265
    move-object v2, v0

    .line 266
    invoke-virtual {v2}, Ljava/lang/Throwable;->printStackTrace()V

    .line 267
    .line 268
    .line 269
    :cond_10c
    const-string v0, ""

    .line 270
    .line 271
    :goto_10e
    iget-object v2, v1, Lcom/netease/cloudmusic/media/audioplayer/NCMAudioPlayer$EventHandler;->this$0:Lcom/netease/cloudmusic/media/audioplayer/NCMAudioPlayer;

    .line 272
    .line 273
    invoke-static {v2}, Lcom/netease/cloudmusic/media/audioplayer/NCMAudioPlayer;->access$300(Lcom/netease/cloudmusic/media/audioplayer/NCMAudioPlayer;)Laf/d;

    .line 274
    .line 275
    .line 276
    move-result-object v2

    .line 277
    iget-object v3, v1, Lcom/netease/cloudmusic/media/audioplayer/NCMAudioPlayer$EventHandler;->mMediaPlayer:Lcom/netease/cloudmusic/media/audioplayer/NCMAudioPlayer;

    .line 278
    .line 279
    invoke-static {v0}, Ljava/lang/Long;->valueOf(Ljava/lang/String;)Ljava/lang/Long;

    .line 280
    .line 281
    .line 282
    move-result-object v0

    .line 283
    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    .line 284
    .line 285
    .line 286
    move-result-wide v4

    .line 287
    invoke-interface {v2, v3, v4, v5}, Laf/d;->e(Laf/b;J)V

    .line 288
    .line 289
    .line 290
    goto/16 :goto_3c7

    .line 291
    .line 292
    :cond_123
    iget-object v2, v1, Lcom/netease/cloudmusic/media/audioplayer/NCMAudioPlayer$EventHandler;->this$0:Lcom/netease/cloudmusic/media/audioplayer/NCMAudioPlayer;

    .line 293
    .line 294
    invoke-static {v2}, Lcom/netease/cloudmusic/media/audioplayer/NCMAudioPlayer;->access$300(Lcom/netease/cloudmusic/media/audioplayer/NCMAudioPlayer;)Laf/d;

    .line 295
    .line 296
    .line 297
    move-result-object v2

    .line 298
    if-eqz v2, :cond_3c7

    .line 299
    .line 300
    iget-object v2, v1, Lcom/netease/cloudmusic/media/audioplayer/NCMAudioPlayer$EventHandler;->this$0:Lcom/netease/cloudmusic/media/audioplayer/NCMAudioPlayer;

    .line 301
    .line 302
    invoke-static {v2}, Lcom/netease/cloudmusic/media/audioplayer/NCMAudioPlayer;->access$300(Lcom/netease/cloudmusic/media/audioplayer/NCMAudioPlayer;)Laf/d;

    .line 303
    .line 304
    .line 305
    move-result-object v2

    .line 306
    iget-object v3, v1, Lcom/netease/cloudmusic/media/audioplayer/NCMAudioPlayer$EventHandler;->mMediaPlayer:Lcom/netease/cloudmusic/media/audioplayer/NCMAudioPlayer;

    .line 307
    .line 308
    iget v0, v0, Landroid/os/Message;->arg1:I

    .line 309
    .line 310
    invoke-interface {v2, v3, v0}, Laf/d;->d(Laf/b;I)V

    .line 311
    .line 312
    .line 313
    goto/16 :goto_3c7

    .line 314
    .line 315
    :cond_13a
    iget v2, v0, Landroid/os/Message;->arg1:I

    .line 316
    .line 317
    iget-object v3, v1, Lcom/netease/cloudmusic/media/audioplayer/NCMAudioPlayer$EventHandler;->this$0:Lcom/netease/cloudmusic/media/audioplayer/NCMAudioPlayer;

    .line 318
    .line 319
    invoke-static {v3}, Lcom/netease/cloudmusic/media/audioplayer/NCMAudioPlayer;->access$300(Lcom/netease/cloudmusic/media/audioplayer/NCMAudioPlayer;)Laf/d;

    .line 320
    .line 321
    .line 322
    move-result-object v3

    .line 323
    if-eqz v3, :cond_3c7

    .line 324
    .line 325
    iget-object v3, v1, Lcom/netease/cloudmusic/media/audioplayer/NCMAudioPlayer$EventHandler;->this$0:Lcom/netease/cloudmusic/media/audioplayer/NCMAudioPlayer;

    .line 326
    .line 327
    invoke-static {v3}, Lcom/netease/cloudmusic/media/audioplayer/NCMAudioPlayer;->access$300(Lcom/netease/cloudmusic/media/audioplayer/NCMAudioPlayer;)Laf/d;

    .line 328
    .line 329
    .line 330
    move-result-object v3

    .line 331
    iget-object v4, v1, Lcom/netease/cloudmusic/media/audioplayer/NCMAudioPlayer$EventHandler;->mMediaPlayer:Lcom/netease/cloudmusic/media/audioplayer/NCMAudioPlayer;

    .line 332
    .line 333
    iget v0, v0, Landroid/os/Message;->arg2:I

    .line 334
    .line 335
    invoke-interface {v3, v4, v2, v0}, Laf/d;->g(Laf/b;II)Z

    .line 336
    .line 337
    .line 338
    goto/16 :goto_3c7

    .line 339
    .line 340
    :cond_153
    invoke-static {}, Lcom/netease/cloudmusic/media/audioplayer/NCMAudioPlayer;->access$200()Ldf/d;

    .line 341
    .line 342
    .line 343
    move-result-object v15

    .line 344
    iget-object v13, v1, Lcom/netease/cloudmusic/media/audioplayer/NCMAudioPlayer$EventHandler;->this$0:Lcom/netease/cloudmusic/media/audioplayer/NCMAudioPlayer;

    .line 345
    .line 346
    invoke-static {v13}, Lcom/netease/cloudmusic/media/audioplayer/NCMAudioPlayer;->access$100(Lcom/netease/cloudmusic/media/audioplayer/NCMAudioPlayer;)Ljava/lang/String;

    .line 347
    .line 348
    .line 349
    move-result-object v13

    .line 350
    invoke-static {}, Lcom/netease/cloudmusic/media/audioplayer/NCMAudioPlayer;->access$200()Ldf/d;

    .line 351
    .line 352
    .line 353
    move-result-object v14

    .line 354
    const/16 v12, 0xc

    .line 355
    .line 356
    new-array v12, v12, [Ljava/lang/Object;

    .line 357
    .line 358
    const-string v16, "what"

    .line 359
    .line 360
    aput-object v16, v12, v6

    .line 361
    .line 362
    iget v6, v0, Landroid/os/Message;->what:I

    .line 363
    .line 364
    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 365
    .line 366
    .line 367
    move-result-object v6

    .line 368
    aput-object v6, v12, v9

    .line 369
    .line 370
    const-string v6, "arg1"

    .line 371
    .line 372
    aput-object v6, v12, v8

    .line 373
    .line 374
    iget v6, v0, Landroid/os/Message;->arg1:I

    .line 375
    .line 376
    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 377
    .line 378
    .line 379
    move-result-object v6

    .line 380
    aput-object v6, v12, v3

    .line 381
    .line 382
    const-string v3, "arg2"

    .line 383
    .line 384
    aput-object v3, v12, v7

    .line 385
    .line 386
    iget v3, v0, Landroid/os/Message;->arg2:I

    .line 387
    .line 388
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 389
    .line 390
    .line 391
    move-result-object v3

    .line 392
    aput-object v3, v12, v10

    .line 393
    .line 394
    const-string v3, "id"

    .line 395
    .line 396
    aput-object v3, v12, v11

    .line 397
    .line 398
    iget-object v3, v0, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 399
    .line 400
    const/4 v6, 0x7

    .line 401
    aput-object v3, v12, v6

    .line 402
    .line 403
    const/16 v3, 0x8

    .line 404
    .line 405
    aput-object v5, v12, v3

    .line 406
    .line 407
    iget-object v3, v1, Lcom/netease/cloudmusic/media/audioplayer/NCMAudioPlayer$EventHandler;->this$0:Lcom/netease/cloudmusic/media/audioplayer/NCMAudioPlayer;

    .line 408
    .line 409
    invoke-virtual {v3}, Lcom/netease/cloudmusic/media/audioplayer/NCMAudioPlayer;->getCurrentPosition()I

    .line 410
    .line 411
    .line 412
    move-result v3

    .line 413
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 414
    .line 415
    .line 416
    move-result-object v3

    .line 417
    const/16 v5, 0x9

    .line 418
    .line 419
    aput-object v3, v12, v5

    .line 420
    .line 421
    const/16 v3, 0xa

    .line 422
    .line 423
    aput-object v4, v12, v3

    .line 424
    .line 425
    iget-object v4, v1, Lcom/netease/cloudmusic/media/audioplayer/NCMAudioPlayer$EventHandler;->this$0:Lcom/netease/cloudmusic/media/audioplayer/NCMAudioPlayer;

    .line 426
    .line 427
    invoke-virtual {v4}, Lcom/netease/cloudmusic/media/audioplayer/NCMAudioPlayer;->getVolume()F

    .line 428
    .line 429
    .line 430
    move-result v4

    .line 431
    invoke-static {v4}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    .line 432
    .line 433
    .line 434
    move-result-object v4

    .line 435
    const/16 v5, 0xb

    .line 436
    .line 437
    aput-object v4, v12, v5

    .line 438
    .line 439
    invoke-interface {v14, v12}, Ldf/d;->a([Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 440
    .line 441
    .line 442
    move-result-object v4

    .line 443
    const-string v5, "handleMessage MEDIA_PLAY_ERROR"

    .line 444
    .line 445
    invoke-interface {v15, v13, v5, v4}, Ldf/d;->c(Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)V

    .line 446
    .line 447
    .line 448
    iget-object v4, v1, Lcom/netease/cloudmusic/media/audioplayer/NCMAudioPlayer$EventHandler;->this$0:Lcom/netease/cloudmusic/media/audioplayer/NCMAudioPlayer;

    .line 449
    .line 450
    invoke-static {v4}, Lcom/netease/cloudmusic/media/audioplayer/NCMAudioPlayer;->access$300(Lcom/netease/cloudmusic/media/audioplayer/NCMAudioPlayer;)Laf/d;

    .line 451
    .line 452
    .line 453
    move-result-object v4

    .line 454
    if-eqz v4, :cond_3c7

    .line 455
    .line 456
    const/16 v4, 0x66

    .line 457
    .line 458
    if-ne v2, v4, :cond_1ce

    .line 459
    .line 460
    const/16 v6, 0x66

    .line 461
    .line 462
    goto :goto_1d3

    .line 463
    :cond_1ce
    invoke-static/range {p1 .. p1}, Lcom/netease/cloudmusic/media/audioplayer/NCMAudioPlayer;->access$600(Landroid/os/Message;)I

    .line 464
    .line 465
    .line 466
    move-result v14

    .line 467
    move v6, v14

    .line 468
    :goto_1d3
    iget-object v2, v1, Lcom/netease/cloudmusic/media/audioplayer/NCMAudioPlayer$EventHandler;->this$0:Lcom/netease/cloudmusic/media/audioplayer/NCMAudioPlayer;

    .line 469
    .line 470
    invoke-static {v2}, Lcom/netease/cloudmusic/media/audioplayer/NCMAudioPlayer;->access$300(Lcom/netease/cloudmusic/media/audioplayer/NCMAudioPlayer;)Laf/d;

    .line 471
    .line 472
    .line 473
    move-result-object v4

    .line 474
    iget-object v5, v1, Lcom/netease/cloudmusic/media/audioplayer/NCMAudioPlayer$EventHandler;->mMediaPlayer:Lcom/netease/cloudmusic/media/audioplayer/NCMAudioPlayer;

    .line 475
    .line 476
    iget v7, v0, Landroid/os/Message;->arg2:I

    .line 477
    .line 478
    iget v8, v0, Landroid/os/Message;->arg1:I

    .line 479
    .line 480
    iget-object v9, v0, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 481
    .line 482
    invoke-interface/range {v4 .. v9}, Laf/d;->l(Laf/b;IIILjava/lang/Object;)Z

    .line 483
    .line 484
    .line 485
    iget v2, v0, Landroid/os/Message;->arg1:I

    .line 486
    .line 487
    if-ne v2, v3, :cond_3c7

    .line 488
    .line 489
    iget v2, v0, Landroid/os/Message;->arg2:I

    .line 490
    .line 491
    const v3, -0x45574150

    .line 492
    .line 493
    .line 494
    if-ne v2, v3, :cond_3c7

    .line 495
    .line 496
    iget-object v2, v1, Lcom/netease/cloudmusic/media/audioplayer/NCMAudioPlayer$EventHandler;->this$0:Lcom/netease/cloudmusic/media/audioplayer/NCMAudioPlayer;

    .line 497
    .line 498
    invoke-static {v2}, Lcom/netease/cloudmusic/media/audioplayer/NCMAudioPlayer;->access$300(Lcom/netease/cloudmusic/media/audioplayer/NCMAudioPlayer;)Laf/d;

    .line 499
    .line 500
    .line 501
    move-result-object v2

    .line 502
    iget v3, v0, Landroid/os/Message;->arg1:I

    .line 503
    .line 504
    iget v0, v0, Landroid/os/Message;->arg2:I

    .line 505
    .line 506
    const/16 v4, 0x64

    .line 507
    .line 508
    invoke-interface {v2, v4, v3, v0}, Laf/d;->f(III)V

    .line 509
    .line 510
    .line 511
    goto/16 :goto_3c7

    .line 512
    .line 513
    :cond_200
    invoke-static {}, Lcom/netease/cloudmusic/media/audioplayer/NCMAudioPlayer;->access$200()Ldf/d;

    .line 514
    .line 515
    .line 516
    move-result-object v2

    .line 517
    iget-object v10, v1, Lcom/netease/cloudmusic/media/audioplayer/NCMAudioPlayer$EventHandler;->this$0:Lcom/netease/cloudmusic/media/audioplayer/NCMAudioPlayer;

    .line 518
    .line 519
    invoke-static {v10}, Lcom/netease/cloudmusic/media/audioplayer/NCMAudioPlayer;->access$100(Lcom/netease/cloudmusic/media/audioplayer/NCMAudioPlayer;)Ljava/lang/String;

    .line 520
    .line 521
    .line 522
    move-result-object v10

    .line 523
    invoke-static {}, Lcom/netease/cloudmusic/media/audioplayer/NCMAudioPlayer;->access$200()Ldf/d;

    .line 524
    .line 525
    .line 526
    move-result-object v11

    .line 527
    new-array v7, v7, [Ljava/lang/Object;

    .line 528
    .line 529
    aput-object v5, v7, v6

    .line 530
    .line 531
    iget-object v5, v1, Lcom/netease/cloudmusic/media/audioplayer/NCMAudioPlayer$EventHandler;->this$0:Lcom/netease/cloudmusic/media/audioplayer/NCMAudioPlayer;

    .line 532
    .line 533
    invoke-virtual {v5}, Lcom/netease/cloudmusic/media/audioplayer/NCMAudioPlayer;->getCurrentPosition()I

    .line 534
    .line 535
    .line 536
    move-result v5

    .line 537
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 538
    .line 539
    .line 540
    move-result-object v5

    .line 541
    aput-object v5, v7, v9

    .line 542
    .line 543
    aput-object v4, v7, v8

    .line 544
    .line 545
    iget-object v4, v1, Lcom/netease/cloudmusic/media/audioplayer/NCMAudioPlayer$EventHandler;->this$0:Lcom/netease/cloudmusic/media/audioplayer/NCMAudioPlayer;

    .line 546
    .line 547
    invoke-virtual {v4}, Lcom/netease/cloudmusic/media/audioplayer/NCMAudioPlayer;->getVolume()F

    .line 548
    .line 549
    .line 550
    move-result v4

    .line 551
    invoke-static {v4}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    .line 552
    .line 553
    .line 554
    move-result-object v4

    .line 555
    aput-object v4, v7, v3

    .line 556
    .line 557
    invoke-interface {v11, v7}, Ldf/d;->a([Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 558
    .line 559
    .line 560
    move-result-object v3

    .line 561
    const-string v4, "handleMessage MEDIA_AUDIO_DRUATION"

    .line 562
    .line 563
    invoke-interface {v2, v10, v4, v3}, Ldf/d;->d(Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)V

    .line 564
    .line 565
    .line 566
    iget-object v2, v1, Lcom/netease/cloudmusic/media/audioplayer/NCMAudioPlayer$EventHandler;->this$0:Lcom/netease/cloudmusic/media/audioplayer/NCMAudioPlayer;

    .line 567
    .line 568
    invoke-static {v2}, Lcom/netease/cloudmusic/media/audioplayer/NCMAudioPlayer;->access$300(Lcom/netease/cloudmusic/media/audioplayer/NCMAudioPlayer;)Laf/d;

    .line 569
    .line 570
    .line 571
    move-result-object v2

    .line 572
    if-eqz v2, :cond_3c7

    .line 573
    .line 574
    iget-object v2, v1, Lcom/netease/cloudmusic/media/audioplayer/NCMAudioPlayer$EventHandler;->this$0:Lcom/netease/cloudmusic/media/audioplayer/NCMAudioPlayer;

    .line 575
    .line 576
    invoke-static {v2}, Lcom/netease/cloudmusic/media/audioplayer/NCMAudioPlayer;->access$300(Lcom/netease/cloudmusic/media/audioplayer/NCMAudioPlayer;)Laf/d;

    .line 577
    .line 578
    .line 579
    move-result-object v2

    .line 580
    iget-object v3, v1, Lcom/netease/cloudmusic/media/audioplayer/NCMAudioPlayer$EventHandler;->mMediaPlayer:Lcom/netease/cloudmusic/media/audioplayer/NCMAudioPlayer;

    .line 581
    .line 582
    iget v0, v0, Landroid/os/Message;->arg1:I

    .line 583
    .line 584
    invoke-interface {v2, v3, v0}, Laf/d;->m(Laf/b;I)V

    .line 585
    .line 586
    .line 587
    goto/16 :goto_3c7

    .line 588
    .line 589
    :cond_24c
    invoke-static {}, Lcom/netease/cloudmusic/media/audioplayer/NCMAudioPlayer;->access$200()Ldf/d;

    .line 590
    .line 591
    .line 592
    move-result-object v2

    .line 593
    iget-object v10, v1, Lcom/netease/cloudmusic/media/audioplayer/NCMAudioPlayer$EventHandler;->this$0:Lcom/netease/cloudmusic/media/audioplayer/NCMAudioPlayer;

    .line 594
    .line 595
    invoke-static {v10}, Lcom/netease/cloudmusic/media/audioplayer/NCMAudioPlayer;->access$100(Lcom/netease/cloudmusic/media/audioplayer/NCMAudioPlayer;)Ljava/lang/String;

    .line 596
    .line 597
    .line 598
    move-result-object v10

    .line 599
    invoke-static {}, Lcom/netease/cloudmusic/media/audioplayer/NCMAudioPlayer;->access$200()Ldf/d;

    .line 600
    .line 601
    .line 602
    move-result-object v11

    .line 603
    new-array v7, v7, [Ljava/lang/Object;

    .line 604
    .line 605
    aput-object v5, v7, v6

    .line 606
    .line 607
    iget-object v5, v1, Lcom/netease/cloudmusic/media/audioplayer/NCMAudioPlayer$EventHandler;->this$0:Lcom/netease/cloudmusic/media/audioplayer/NCMAudioPlayer;

    .line 608
    .line 609
    invoke-virtual {v5}, Lcom/netease/cloudmusic/media/audioplayer/NCMAudioPlayer;->getCurrentPosition()I

    .line 610
    .line 611
    .line 612
    move-result v5

    .line 613
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 614
    .line 615
    .line 616
    move-result-object v5

    .line 617
    aput-object v5, v7, v9

    .line 618
    .line 619
    aput-object v4, v7, v8

    .line 620
    .line 621
    iget-object v4, v1, Lcom/netease/cloudmusic/media/audioplayer/NCMAudioPlayer$EventHandler;->this$0:Lcom/netease/cloudmusic/media/audioplayer/NCMAudioPlayer;

    .line 622
    .line 623
    invoke-virtual {v4}, Lcom/netease/cloudmusic/media/audioplayer/NCMAudioPlayer;->getVolume()F

    .line 624
    .line 625
    .line 626
    move-result v4

    .line 627
    invoke-static {v4}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    .line 628
    .line 629
    .line 630
    move-result-object v4

    .line 631
    aput-object v4, v7, v3

    .line 632
    .line 633
    invoke-interface {v11, v7}, Ldf/d;->a([Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 634
    .line 635
    .line 636
    move-result-object v3

    .line 637
    const-string v4, "handleMessage MEDIA_AUDIO_FORMAT"

    .line 638
    .line 639
    invoke-interface {v2, v10, v4, v3}, Ldf/d;->d(Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)V

    .line 640
    .line 641
    .line 642
    iget-object v2, v1, Lcom/netease/cloudmusic/media/audioplayer/NCMAudioPlayer$EventHandler;->this$0:Lcom/netease/cloudmusic/media/audioplayer/NCMAudioPlayer;

    .line 643
    .line 644
    invoke-static {v2}, Lcom/netease/cloudmusic/media/audioplayer/NCMAudioPlayer;->access$300(Lcom/netease/cloudmusic/media/audioplayer/NCMAudioPlayer;)Laf/d;

    .line 645
    .line 646
    .line 647
    move-result-object v2

    .line 648
    if-eqz v2, :cond_3c7

    .line 649
    .line 650
    iget-object v2, v1, Lcom/netease/cloudmusic/media/audioplayer/NCMAudioPlayer$EventHandler;->this$0:Lcom/netease/cloudmusic/media/audioplayer/NCMAudioPlayer;

    .line 651
    .line 652
    invoke-static {v2}, Lcom/netease/cloudmusic/media/audioplayer/NCMAudioPlayer;->access$300(Lcom/netease/cloudmusic/media/audioplayer/NCMAudioPlayer;)Laf/d;

    .line 653
    .line 654
    .line 655
    move-result-object v2

    .line 656
    iget-object v3, v1, Lcom/netease/cloudmusic/media/audioplayer/NCMAudioPlayer$EventHandler;->mMediaPlayer:Lcom/netease/cloudmusic/media/audioplayer/NCMAudioPlayer;

    .line 657
    .line 658
    iget v4, v0, Landroid/os/Message;->arg1:I

    .line 659
    .line 660
    iget v0, v0, Landroid/os/Message;->arg2:I

    .line 661
    .line 662
    invoke-interface {v2, v3, v4, v0}, Laf/d;->onAudioFrameChanged(Laf/b;II)V

    .line 663
    .line 664
    .line 665
    goto/16 :goto_3c7

    .line 666
    .line 667
    :cond_29a
    iget-object v0, v1, Lcom/netease/cloudmusic/media/audioplayer/NCMAudioPlayer$EventHandler;->this$0:Lcom/netease/cloudmusic/media/audioplayer/NCMAudioPlayer;

    .line 668
    .line 669
    invoke-static {v0}, Lcom/netease/cloudmusic/media/audioplayer/NCMAudioPlayer;->access$300(Lcom/netease/cloudmusic/media/audioplayer/NCMAudioPlayer;)Laf/d;

    .line 670
    .line 671
    .line 672
    move-result-object v0

    .line 673
    if-eqz v0, :cond_3c7

    .line 674
    .line 675
    iget-object v0, v1, Lcom/netease/cloudmusic/media/audioplayer/NCMAudioPlayer$EventHandler;->this$0:Lcom/netease/cloudmusic/media/audioplayer/NCMAudioPlayer;

    .line 676
    .line 677
    invoke-static {v0}, Lcom/netease/cloudmusic/media/audioplayer/NCMAudioPlayer;->access$300(Lcom/netease/cloudmusic/media/audioplayer/NCMAudioPlayer;)Laf/d;

    .line 678
    .line 679
    .line 680
    move-result-object v0

    .line 681
    iget-object v2, v1, Lcom/netease/cloudmusic/media/audioplayer/NCMAudioPlayer$EventHandler;->mMediaPlayer:Lcom/netease/cloudmusic/media/audioplayer/NCMAudioPlayer;

    .line 682
    .line 683
    invoke-interface {v0, v2}, Laf/d;->b(Laf/b;)V

    .line 684
    .line 685
    .line 686
    goto/16 :goto_3c7

    .line 687
    .line 688
    :cond_2af
    invoke-static {}, Lcom/netease/cloudmusic/media/audioplayer/NCMAudioPlayer;->access$200()Ldf/d;

    .line 689
    .line 690
    .line 691
    move-result-object v0

    .line 692
    iget-object v2, v1, Lcom/netease/cloudmusic/media/audioplayer/NCMAudioPlayer$EventHandler;->this$0:Lcom/netease/cloudmusic/media/audioplayer/NCMAudioPlayer;

    .line 693
    .line 694
    invoke-static {v2}, Lcom/netease/cloudmusic/media/audioplayer/NCMAudioPlayer;->access$100(Lcom/netease/cloudmusic/media/audioplayer/NCMAudioPlayer;)Ljava/lang/String;

    .line 695
    .line 696
    .line 697
    move-result-object v2

    .line 698
    invoke-static {}, Lcom/netease/cloudmusic/media/audioplayer/NCMAudioPlayer;->access$200()Ldf/d;

    .line 699
    .line 700
    .line 701
    move-result-object v10

    .line 702
    new-array v7, v7, [Ljava/lang/Object;

    .line 703
    .line 704
    aput-object v5, v7, v6

    .line 705
    .line 706
    iget-object v5, v1, Lcom/netease/cloudmusic/media/audioplayer/NCMAudioPlayer$EventHandler;->this$0:Lcom/netease/cloudmusic/media/audioplayer/NCMAudioPlayer;

    .line 707
    .line 708
    invoke-virtual {v5}, Lcom/netease/cloudmusic/media/audioplayer/NCMAudioPlayer;->getCurrentPosition()I

    .line 709
    .line 710
    .line 711
    move-result v5

    .line 712
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 713
    .line 714
    .line 715
    move-result-object v5

    .line 716
    aput-object v5, v7, v9

    .line 717
    .line 718
    aput-object v4, v7, v8

    .line 719
    .line 720
    iget-object v4, v1, Lcom/netease/cloudmusic/media/audioplayer/NCMAudioPlayer$EventHandler;->this$0:Lcom/netease/cloudmusic/media/audioplayer/NCMAudioPlayer;

    .line 721
    .line 722
    invoke-virtual {v4}, Lcom/netease/cloudmusic/media/audioplayer/NCMAudioPlayer;->getVolume()F

    .line 723
    .line 724
    .line 725
    move-result v4

    .line 726
    invoke-static {v4}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    .line 727
    .line 728
    .line 729
    move-result-object v4

    .line 730
    aput-object v4, v7, v3

    .line 731
    .line 732
    invoke-interface {v10, v7}, Ldf/d;->a([Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 733
    .line 734
    .line 735
    move-result-object v3

    .line 736
    const-string v4, "handleMessage MEDIA_SEEK_COMPLETED"

    .line 737
    .line 738
    invoke-interface {v0, v2, v4, v3}, Ldf/d;->d(Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)V

    .line 739
    .line 740
    .line 741
    iget-object v0, v1, Lcom/netease/cloudmusic/media/audioplayer/NCMAudioPlayer$EventHandler;->this$0:Lcom/netease/cloudmusic/media/audioplayer/NCMAudioPlayer;

    .line 742
    .line 743
    invoke-static {v0}, Lcom/netease/cloudmusic/media/audioplayer/NCMAudioPlayer;->access$300(Lcom/netease/cloudmusic/media/audioplayer/NCMAudioPlayer;)Laf/d;

    .line 744
    .line 745
    .line 746
    move-result-object v0

    .line 747
    if-eqz v0, :cond_3c7

    .line 748
    .line 749
    iget-object v0, v1, Lcom/netease/cloudmusic/media/audioplayer/NCMAudioPlayer$EventHandler;->this$0:Lcom/netease/cloudmusic/media/audioplayer/NCMAudioPlayer;

    .line 750
    .line 751
    invoke-static {v0}, Lcom/netease/cloudmusic/media/audioplayer/NCMAudioPlayer;->access$300(Lcom/netease/cloudmusic/media/audioplayer/NCMAudioPlayer;)Laf/d;

    .line 752
    .line 753
    .line 754
    move-result-object v0

    .line 755
    iget-object v2, v1, Lcom/netease/cloudmusic/media/audioplayer/NCMAudioPlayer$EventHandler;->mMediaPlayer:Lcom/netease/cloudmusic/media/audioplayer/NCMAudioPlayer;

    .line 756
    .line 757
    invoke-interface {v0, v2}, Laf/d;->i(Laf/b;)V

    .line 758
    .line 759
    .line 760
    goto/16 :goto_3c7

    .line 761
    .line 762
    :cond_2f9
    invoke-static {}, Lcom/netease/cloudmusic/media/audioplayer/NCMAudioPlayer;->access$200()Ldf/d;

    .line 763
    .line 764
    .line 765
    move-result-object v0

    .line 766
    iget-object v2, v1, Lcom/netease/cloudmusic/media/audioplayer/NCMAudioPlayer$EventHandler;->this$0:Lcom/netease/cloudmusic/media/audioplayer/NCMAudioPlayer;

    .line 767
    .line 768
    invoke-static {v2}, Lcom/netease/cloudmusic/media/audioplayer/NCMAudioPlayer;->access$100(Lcom/netease/cloudmusic/media/audioplayer/NCMAudioPlayer;)Ljava/lang/String;

    .line 769
    .line 770
    .line 771
    move-result-object v2

    .line 772
    invoke-static {}, Lcom/netease/cloudmusic/media/audioplayer/NCMAudioPlayer;->access$200()Ldf/d;

    .line 773
    .line 774
    .line 775
    move-result-object v10

    .line 776
    new-array v7, v7, [Ljava/lang/Object;

    .line 777
    .line 778
    aput-object v5, v7, v6

    .line 779
    .line 780
    iget-object v5, v1, Lcom/netease/cloudmusic/media/audioplayer/NCMAudioPlayer$EventHandler;->this$0:Lcom/netease/cloudmusic/media/audioplayer/NCMAudioPlayer;

    .line 781
    .line 782
    invoke-virtual {v5}, Lcom/netease/cloudmusic/media/audioplayer/NCMAudioPlayer;->getCurrentPosition()I

    .line 783
    .line 784
    .line 785
    move-result v5

    .line 786
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 787
    .line 788
    .line 789
    move-result-object v5

    .line 790
    aput-object v5, v7, v9

    .line 791
    .line 792
    aput-object v4, v7, v8

    .line 793
    .line 794
    iget-object v4, v1, Lcom/netease/cloudmusic/media/audioplayer/NCMAudioPlayer$EventHandler;->this$0:Lcom/netease/cloudmusic/media/audioplayer/NCMAudioPlayer;

    .line 795
    .line 796
    invoke-virtual {v4}, Lcom/netease/cloudmusic/media/audioplayer/NCMAudioPlayer;->getVolume()F

    .line 797
    .line 798
    .line 799
    move-result v4

    .line 800
    invoke-static {v4}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    .line 801
    .line 802
    .line 803
    move-result-object v4

    .line 804
    aput-object v4, v7, v3

    .line 805
    .line 806
    invoke-interface {v10, v7}, Ldf/d;->a([Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 807
    .line 808
    .line 809
    move-result-object v3

    .line 810
    const-string v4, "handleMessage MEDIA_PLAY_COMPLETED"

    .line 811
    .line 812
    invoke-interface {v0, v2, v4, v3}, Ldf/d;->d(Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)V

    .line 813
    .line 814
    .line 815
    iget-object v0, v1, Lcom/netease/cloudmusic/media/audioplayer/NCMAudioPlayer$EventHandler;->this$0:Lcom/netease/cloudmusic/media/audioplayer/NCMAudioPlayer;

    .line 816
    .line 817
    invoke-static {v0}, Lcom/netease/cloudmusic/media/audioplayer/NCMAudioPlayer;->access$300(Lcom/netease/cloudmusic/media/audioplayer/NCMAudioPlayer;)Laf/d;

    .line 818
    .line 819
    .line 820
    move-result-object v0

    .line 821
    if-eqz v0, :cond_3c7

    .line 822
    .line 823
    iget-object v0, v1, Lcom/netease/cloudmusic/media/audioplayer/NCMAudioPlayer$EventHandler;->this$0:Lcom/netease/cloudmusic/media/audioplayer/NCMAudioPlayer;

    .line 824
    .line 825
    invoke-static {v0}, Lcom/netease/cloudmusic/media/audioplayer/NCMAudioPlayer;->access$300(Lcom/netease/cloudmusic/media/audioplayer/NCMAudioPlayer;)Laf/d;

    .line 826
    .line 827
    .line 828
    move-result-object v0

    .line 829
    iget-object v2, v1, Lcom/netease/cloudmusic/media/audioplayer/NCMAudioPlayer$EventHandler;->mMediaPlayer:Lcom/netease/cloudmusic/media/audioplayer/NCMAudioPlayer;

    .line 830
    .line 831
    invoke-interface {v0, v2}, Laf/d;->j(Laf/b;)V

    .line 832
    .line 833
    .line 834
    goto/16 :goto_3c7

    .line 835
    .line 836
    :cond_343
    invoke-static {}, Lcom/netease/cloudmusic/media/audioplayer/NCMAudioPlayer;->access$200()Ldf/d;

    .line 837
    .line 838
    .line 839
    move-result-object v2

    .line 840
    iget-object v10, v1, Lcom/netease/cloudmusic/media/audioplayer/NCMAudioPlayer$EventHandler;->this$0:Lcom/netease/cloudmusic/media/audioplayer/NCMAudioPlayer;

    .line 841
    .line 842
    invoke-static {v10}, Lcom/netease/cloudmusic/media/audioplayer/NCMAudioPlayer;->access$100(Lcom/netease/cloudmusic/media/audioplayer/NCMAudioPlayer;)Ljava/lang/String;

    .line 843
    .line 844
    .line 845
    move-result-object v10

    .line 846
    invoke-static {}, Lcom/netease/cloudmusic/media/audioplayer/NCMAudioPlayer;->access$200()Ldf/d;

    .line 847
    .line 848
    .line 849
    move-result-object v11

    .line 850
    new-array v12, v7, [Ljava/lang/Object;

    .line 851
    .line 852
    aput-object v5, v12, v6

    .line 853
    .line 854
    iget-object v13, v1, Lcom/netease/cloudmusic/media/audioplayer/NCMAudioPlayer$EventHandler;->this$0:Lcom/netease/cloudmusic/media/audioplayer/NCMAudioPlayer;

    .line 855
    .line 856
    invoke-virtual {v13}, Lcom/netease/cloudmusic/media/audioplayer/NCMAudioPlayer;->getCurrentPosition()I

    .line 857
    .line 858
    .line 859
    move-result v13

    .line 860
    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 861
    .line 862
    .line 863
    move-result-object v13

    .line 864
    aput-object v13, v12, v9

    .line 865
    .line 866
    aput-object v4, v12, v8

    .line 867
    .line 868
    iget-object v13, v1, Lcom/netease/cloudmusic/media/audioplayer/NCMAudioPlayer$EventHandler;->this$0:Lcom/netease/cloudmusic/media/audioplayer/NCMAudioPlayer;

    .line 869
    .line 870
    invoke-virtual {v13}, Lcom/netease/cloudmusic/media/audioplayer/NCMAudioPlayer;->getVolume()F

    .line 871
    .line 872
    .line 873
    move-result v13

    .line 874
    invoke-static {v13}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    .line 875
    .line 876
    .line 877
    move-result-object v13

    .line 878
    aput-object v13, v12, v3

    .line 879
    .line 880
    invoke-interface {v11, v12}, Ldf/d;->a([Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 881
    .line 882
    .line 883
    move-result-object v11

    .line 884
    const-string v12, "handleMessage MEDIA_PREPARED"

    .line 885
    .line 886
    invoke-interface {v2, v10, v12, v11}, Ldf/d;->d(Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)V

    .line 887
    .line 888
    .line 889
    iget-object v2, v1, Lcom/netease/cloudmusic/media/audioplayer/NCMAudioPlayer$EventHandler;->this$0:Lcom/netease/cloudmusic/media/audioplayer/NCMAudioPlayer;

    .line 890
    .line 891
    invoke-static {v2}, Lcom/netease/cloudmusic/media/audioplayer/NCMAudioPlayer;->access$300(Lcom/netease/cloudmusic/media/audioplayer/NCMAudioPlayer;)Laf/d;

    .line 892
    .line 893
    .line 894
    move-result-object v2

    .line 895
    if-eqz v2, :cond_38b

    .line 896
    .line 897
    iget-object v2, v1, Lcom/netease/cloudmusic/media/audioplayer/NCMAudioPlayer$EventHandler;->this$0:Lcom/netease/cloudmusic/media/audioplayer/NCMAudioPlayer;

    .line 898
    .line 899
    invoke-static {v2}, Lcom/netease/cloudmusic/media/audioplayer/NCMAudioPlayer;->access$300(Lcom/netease/cloudmusic/media/audioplayer/NCMAudioPlayer;)Laf/d;

    .line 900
    .line 901
    .line 902
    move-result-object v2

    .line 903
    iget-object v10, v1, Lcom/netease/cloudmusic/media/audioplayer/NCMAudioPlayer$EventHandler;->mMediaPlayer:Lcom/netease/cloudmusic/media/audioplayer/NCMAudioPlayer;

    .line 904
    .line 905
    invoke-interface {v2, v10}, Laf/d;->a(Laf/b;)V

    .line 906
    .line 907
    .line 908
    :cond_38b
    invoke-static {}, Lcom/netease/cloudmusic/media/audioplayer/NCMAudioPlayer;->access$200()Ldf/d;

    .line 909
    .line 910
    .line 911
    move-result-object v2

    .line 912
    iget-object v10, v1, Lcom/netease/cloudmusic/media/audioplayer/NCMAudioPlayer$EventHandler;->this$0:Lcom/netease/cloudmusic/media/audioplayer/NCMAudioPlayer;

    .line 913
    .line 914
    invoke-static {v10}, Lcom/netease/cloudmusic/media/audioplayer/NCMAudioPlayer;->access$100(Lcom/netease/cloudmusic/media/audioplayer/NCMAudioPlayer;)Ljava/lang/String;

    .line 915
    .line 916
    .line 917
    move-result-object v10

    .line 918
    invoke-static {}, Lcom/netease/cloudmusic/media/audioplayer/NCMAudioPlayer;->access$200()Ldf/d;

    .line 919
    .line 920
    .line 921
    move-result-object v11

    .line 922
    new-array v7, v7, [Ljava/lang/Object;

    .line 923
    .line 924
    aput-object v5, v7, v6

    .line 925
    .line 926
    iget-object v5, v1, Lcom/netease/cloudmusic/media/audioplayer/NCMAudioPlayer$EventHandler;->this$0:Lcom/netease/cloudmusic/media/audioplayer/NCMAudioPlayer;

    .line 927
    .line 928
    invoke-virtual {v5}, Lcom/netease/cloudmusic/media/audioplayer/NCMAudioPlayer;->getCurrentPosition()I

    .line 929
    .line 930
    .line 931
    move-result v5

    .line 932
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 933
    .line 934
    .line 935
    move-result-object v5

    .line 936
    aput-object v5, v7, v9

    .line 937
    .line 938
    aput-object v4, v7, v8

    .line 939
    .line 940
    iget-object v4, v1, Lcom/netease/cloudmusic/media/audioplayer/NCMAudioPlayer$EventHandler;->this$0:Lcom/netease/cloudmusic/media/audioplayer/NCMAudioPlayer;

    .line 941
    .line 942
    invoke-virtual {v4}, Lcom/netease/cloudmusic/media/audioplayer/NCMAudioPlayer;->getVolume()F

    .line 943
    .line 944
    .line 945
    move-result v4

    .line 946
    invoke-static {v4}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    .line 947
    .line 948
    .line 949
    move-result-object v4

    .line 950
    aput-object v4, v7, v3

    .line 951
    .line 952
    invoke-interface {v11, v7}, Ldf/d;->a([Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 953
    .line 954
    .line 955
    move-result-object v3

    .line 956
    const-string v4, "handleMessage MEDIA_STATUS_CHANGED"

    .line 957
    .line 958
    invoke-interface {v2, v10, v4, v3}, Ldf/d;->d(Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)V

    .line 959
    .line 960
    .line 961
    iget-object v2, v1, Lcom/netease/cloudmusic/media/audioplayer/NCMAudioPlayer$EventHandler;->this$0:Lcom/netease/cloudmusic/media/audioplayer/NCMAudioPlayer;

    .line 962
    .line 963
    iget v0, v0, Landroid/os/Message;->arg1:I

    .line 964
    .line 965
    invoke-static {v2, v0}, Lcom/netease/cloudmusic/media/audioplayer/NCMAudioPlayer;->access$502(Lcom/netease/cloudmusic/media/audioplayer/NCMAudioPlayer;I)I

    .line 966
    .line 967
    .line 968
    :cond_3c7
    :goto_3c7
    return-void
.end method
