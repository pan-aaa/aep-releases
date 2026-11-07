.method public final updateMediaSessionMetadata(Landroid/support/v4/media/session/MediaSessionCompat;Z)V
    .registers 13

    .line 1
    const/4 v0, 0x0

    .line 2
    const/4 v1, 0x1

    .line 3
    const-string v2, "s"

    .line 4
    .line 5
    invoke-static {p1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 6
    .line 7
    .line 8
    new-instance v2, Landroid/support/v4/media/MediaMetadataCompat$b;

    .line 9
    .line 10
    invoke-direct {v2}, Landroid/support/v4/media/MediaMetadataCompat$b;-><init>()V

    .line 11
    .line 12
    .line 13
    const-string v3, "android.media.metadata.TITLE"

    .line 14
    .line 15
    invoke-virtual {p0}, Lcom/fenghuolun/audio/player/service/MusicMediaService$Companion;->getCurrentTitle()Ljava/lang/String;

    .line 16
    .line 17
    .line 18
    move-result-object v4

    .line 19
    invoke-virtual {v2, v3, v4}, Landroid/support/v4/media/MediaMetadataCompat$b;->e(Ljava/lang/String;Ljava/lang/String;)Landroid/support/v4/media/MediaMetadataCompat$b;

    .line 20
    .line 21
    .line 22
    move-result-object v2

    .line 23
    const-string v3, "android.media.metadata.ARTIST"

    .line 24
    .line 25
    invoke-virtual {p0}, Lcom/fenghuolun/audio/player/service/MusicMediaService$Companion;->getCurrentArtist()Ljava/lang/String;

    .line 26
    .line 27
    .line 28
    move-result-object v4

    .line 29
    invoke-virtual {v2, v3, v4}, Landroid/support/v4/media/MediaMetadataCompat$b;->e(Ljava/lang/String;Ljava/lang/String;)Landroid/support/v4/media/MediaMetadataCompat$b;

    .line 30
    .line 31
    .line 32
    move-result-object v2

    .line 33
    invoke-virtual {p0}, Lcom/fenghuolun/audio/player/service/MusicMediaService$Companion;->getCurrentAlbum()Ljava/lang/String;

    .line 34
    .line 35
    .line 36
    move-result-object v3

    .line 37
    invoke-interface {v3}, Ljava/lang/CharSequence;->length()I

    .line 38
    .line 39
    .line 40
    move-result v4

    .line 41
    if-nez v4, :cond_2c

    .line 42
    .line 43
    const-string v3, "\u98ce\u706b\u8f6e\u97f3\u4e50"

    .line 44
    .line 45
    :cond_2c
    const-string v4, "android.media.metadata.ALBUM"

    .line 46
    .line 47
    invoke-virtual {v2, v4, v3}, Landroid/support/v4/media/MediaMetadataCompat$b;->e(Ljava/lang/String;Ljava/lang/String;)Landroid/support/v4/media/MediaMetadataCompat$b;

    .line 48
    .line 49
    .line 50
    move-result-object v2

    .line 51
    invoke-virtual {p0}, Lcom/fenghuolun/audio/player/service/MusicMediaService$Companion;->getCurrentDurationMs()J

    .line 52
    .line 53
    .line 54
    move-result-wide v3

    .line 55
    const-wide/16 v5, 0x0

    .line 56
    .line 57
    invoke-static {v3, v4, v5, v6}, Lkotlin/ranges/RangesKt;->coerceAtLeast(JJ)J

    .line 58
    .line 59
    .line 60
    move-result-wide v3

    .line 61
    const-string v5, "android.media.metadata.DURATION"

    .line 62
    .line 63
    invoke-virtual {v2, v5, v3, v4}, Landroid/support/v4/media/MediaMetadataCompat$b;->c(Ljava/lang/String;J)Landroid/support/v4/media/MediaMetadataCompat$b;

    .line 64
    .line 65
    .line 66
    move-result-object v2

    .line 67
    invoke-virtual {p0}, Lcom/fenghuolun/audio/player/service/MusicMediaService$Companion;->getCurrentMediaId()Ljava/lang/String;

    .line 68
    .line 69
    .line 70
    move-result-object v3

    .line 71
    invoke-interface {v3}, Ljava/lang/CharSequence;->length()I

    .line 72
    .line 73
    .line 74
    move-result v3

    .line 75
    if-lez v3, :cond_55

    .line 76
    .line 77
    const-string v3, "android.media.metadata.MEDIA_ID"

    .line 78
    .line 79
    invoke-virtual {p0}, Lcom/fenghuolun/audio/player/service/MusicMediaService$Companion;->getCurrentMediaId()Ljava/lang/String;

    .line 80
    .line 81
    .line 82
    move-result-object v4

    .line 83
    invoke-virtual {v2, v3, v4}, Landroid/support/v4/media/MediaMetadataCompat$b;->e(Ljava/lang/String;Ljava/lang/String;)Landroid/support/v4/media/MediaMetadataCompat$b;

    .line 84
    .line 85
    .line 86
    :cond_55
    invoke-virtual {p0}, Lcom/fenghuolun/audio/player/service/MusicMediaService$Companion;->getCurrentIsLoved()Z

    .line 87
    .line 88
    .line 89
    move-result v3

    .line 90
    invoke-static {v3}, Landroid/support/v4/media/RatingCompat;->j(Z)Landroid/support/v4/media/RatingCompat;

    .line 91
    .line 92
    .line 93
    move-result-object v3

    .line 94
    const-string v4, "android.media.metadata.USER_RATING"

    .line 95
    .line 96
    invoke-virtual {v2, v4, v3}, Landroid/support/v4/media/MediaMetadataCompat$b;->d(Ljava/lang/String;Landroid/support/v4/media/RatingCompat;)Landroid/support/v4/media/MediaMetadataCompat$b;

    .line 97
    .line 98
    .line 99
    invoke-virtual {p0}, Lcom/fenghuolun/audio/player/service/MusicMediaService$Companion;->getCurrentCoverUrl()Ljava/lang/String;

    .line 100
    .line 101
    .line 102
    move-result-object v3

    .line 103
    invoke-interface {v3}, Ljava/lang/CharSequence;->length()I

    .line 104
    .line 105
    .line 106
    move-result v3

    .line 107
    if-lez v3, :cond_75

    .line 108
    .line 109
    const-string v3, "android.media.metadata.ART_URI"

    .line 110
    .line 111
    invoke-virtual {p0}, Lcom/fenghuolun/audio/player/service/MusicMediaService$Companion;->getCurrentCoverUrl()Ljava/lang/String;

    .line 112
    .line 113
    .line 114
    move-result-object v4

    .line 115
    invoke-virtual {v2, v3, v4}, Landroid/support/v4/media/MediaMetadataCompat$b;->e(Ljava/lang/String;Ljava/lang/String;)Landroid/support/v4/media/MediaMetadataCompat$b;

    .line 116
    .line 117
    .line 118
    :cond_75
    invoke-virtual {p0}, Lcom/fenghuolun/audio/player/service/MusicMediaService$Companion;->getCurrentCoverBitmap()Landroid/graphics/Bitmap;

    .line 119
    .line 120
    .line 121
    move-result-object v3

    .line 122
    if-eqz v3, :cond_80

    .line 123
    .line 124
    const-string v4, "android.media.metadata.ALBUM_ART"

    .line 125
    .line 126
    invoke-virtual {v2, v4, v3}, Landroid/support/v4/media/MediaMetadataCompat$b;->b(Ljava/lang/String;Landroid/graphics/Bitmap;)Landroid/support/v4/media/MediaMetadataCompat$b;

    .line 127
    .line 128
    .line 129
    :cond_80
    invoke-virtual {p0}, Lcom/fenghuolun/audio/player/service/MusicMediaService$Companion;->getCurrentLyricFull()Ljava/lang/String;

    .line 130
    .line 131
    .line 132
    move-result-object v3

    .line 133
    invoke-interface {v3}, Ljava/lang/CharSequence;->length()I

    .line 134
    .line 135
    .line 136
    move-result v3

    .line 137
    if-lez v3, :cond_9b

    .line 138
    .line 139
    invoke-virtual {p0}, Lcom/fenghuolun/audio/player/service/MusicMediaService$Companion;->getCurrentLyricFull()Ljava/lang/String;

    .line 140
    .line 141
    .line 142
    move-result-object v3

    .line 143
    invoke-virtual {p0}, Lcom/fenghuolun/audio/player/service/MusicMediaService$Companion;->getCurrentTitle()Ljava/lang/String;

    .line 144
    .line 145
    .line 146
    move-result-object v4

    .line 147
    invoke-virtual {p0}, Lcom/fenghuolun/audio/player/service/MusicMediaService$Companion;->getCurrentArtist()Ljava/lang/String;

    .line 148
    .line 149
    .line 150
    move-result-object v5

    .line 151
    invoke-direct {p0, v3, v4, v5}, Lcom/fenghuolun/audio/player/service/MusicMediaService$Companion;->ensureLyricHeaders(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 152
    .line 153
    .line 154
    move-result-object v3

    .line 155
    goto :goto_9d

    .line 156
    :cond_9b
    const-string v3, ""

    .line 157
    .line 158
    :goto_9d
    invoke-interface {v3}, Ljava/lang/CharSequence;->length()I

    .line 159
    .line 160
    .line 161
    move-result v4

    .line 162
    if-lez v4, :cond_ad

    .line 163
    .line 164
    const-string v4, "android.media.metadata.LYRIC"

    .line 165
    .line 166
    invoke-virtual {v2, v4, v3}, Landroid/support/v4/media/MediaMetadataCompat$b;->e(Ljava/lang/String;Ljava/lang/String;)Landroid/support/v4/media/MediaMetadataCompat$b;

    .line 167
    .line 168
    .line 169
    const-string v4, "android.media.metadata.LYRICS"

    .line 170
    .line 171
    invoke-virtual {v2, v4, v3}, Landroid/support/v4/media/MediaMetadataCompat$b;->e(Ljava/lang/String;Ljava/lang/String;)Landroid/support/v4/media/MediaMetadataCompat$b;

    .line 172
    .line 173
    .line 174
    :cond_ad
    invoke-virtual {p0}, Lcom/fenghuolun/audio/player/service/MusicMediaService$Companion;->getCurrentMediaUri()Ljava/lang/String;

    .line 175
    .line 176
    .line 177
    move-result-object v4

    .line 178
    invoke-interface {v4}, Ljava/lang/CharSequence;->length()I

    .line 179
    .line 180
    .line 181
    move-result v4

    .line 182
    if-lez v4, :cond_c0

    .line 183
    .line 184
    const-string v4, "android.media.metadata.MEDIA_URI"

    .line 185
    .line 186
    invoke-virtual {p0}, Lcom/fenghuolun/audio/player/service/MusicMediaService$Companion;->getCurrentMediaUri()Ljava/lang/String;

    .line 187
    .line 188
    .line 189
    move-result-object v5

    .line 190
    invoke-virtual {v2, v4, v5}, Landroid/support/v4/media/MediaMetadataCompat$b;->e(Ljava/lang/String;Ljava/lang/String;)Landroid/support/v4/media/MediaMetadataCompat$b;

    .line 191
    .line 192
    .line 193
    :cond_c0
    new-instance v4, Ljava/lang/StringBuilder;

    .line 194
    .line 195
    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    .line 196
    .line 197
    .line 198
    sget-object v5, Lcom/fenghuolun/audio/player/service/MusicMediaService;->Companion:Lcom/fenghuolun/audio/player/service/MusicMediaService$Companion;

    .line 199
    .line 200
    invoke-virtual {v5}, Lcom/fenghuolun/audio/player/service/MusicMediaService$Companion;->getCurrentTitle()Ljava/lang/String;

    .line 201
    .line 202
    .line 203
    move-result-object v6

    .line 204
    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 205
    .line 206
    .line 207
    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 208
    .line 209
    .line 210
    invoke-virtual {v5}, Lcom/fenghuolun/audio/player/service/MusicMediaService$Companion;->getCurrentArtist()Ljava/lang/String;

    .line 211
    .line 212
    .line 213
    move-result-object v6

    .line 214
    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 215
    .line 216
    .line 217
    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 218
    .line 219
    .line 220
    invoke-virtual {v5}, Lcom/fenghuolun/audio/player/service/MusicMediaService$Companion;->getCurrentAlbum()Ljava/lang/String;

    .line 221
    .line 222
    .line 223
    move-result-object v6

    .line 224
    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 225
    .line 226
    .line 227
    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 228
    .line 229
    .line 230
    invoke-virtual {v5}, Lcom/fenghuolun/audio/player/service/MusicMediaService$Companion;->getCurrentDurationMs()J

    .line 231
    .line 232
    .line 233
    move-result-wide v6

    .line 234
    invoke-virtual {v4, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 235
    .line 236
    .line 237
    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 238
    .line 239
    .line 240
    invoke-virtual {v5}, Lcom/fenghuolun/audio/player/service/MusicMediaService$Companion;->getCurrentMediaId()Ljava/lang/String;

    .line 241
    .line 242
    .line 243
    move-result-object v6

    .line 244
    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 245
    .line 246
    .line 247
    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 248
    .line 249
    .line 250
    invoke-virtual {v5}, Lcom/fenghuolun/audio/player/service/MusicMediaService$Companion;->getCurrentIsLoved()Z

    .line 251
    .line 252
    .line 253
    move-result v6

    .line 254
    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    .line 255
    .line 256
    .line 257
    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 258
    .line 259
    .line 260
    invoke-virtual {v5}, Lcom/fenghuolun/audio/player/service/MusicMediaService$Companion;->getCurrentCoverUrl()Ljava/lang/String;

    .line 261
    .line 262
    .line 263
    move-result-object v6

    .line 264
    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 265
    .line 266
    .line 267
    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 268
    .line 269
    .line 270
    invoke-static {}, Lcom/fenghuolun/audio/player/service/MusicMediaService;->access$getCoverBitmapGeneration$cp()I

    .line 271
    .line 272
    .line 273
    move-result v6

    .line 274
    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 275
    .line 276
    .line 277
    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 278
    .line 279
    .line 280
    invoke-virtual {v5}, Lcom/fenghuolun/audio/player/service/MusicMediaService$Companion;->getCurrentMediaUri()Ljava/lang/String;

    .line 281
    .line 282
    .line 283
    move-result-object v5

    .line 284
    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 285
    .line 286
    .line 287
    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 288
    .line 289
    .line 290
    invoke-interface {v3}, Ljava/lang/CharSequence;->length()I

    .line 291
    .line 292
    .line 293
    move-result v5

    .line 294
    if-lez v5, :cond_178

    .line 295
    .line 296
    :try_start_127
    const-string v5, "SHA-256"

    .line 297
    .line 298
    invoke-static {v5}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    .line 299
    .line 300
    .line 301
    move-result-object v5

    .line 302
    sget-object v6, Lkotlin/text/Charsets;->UTF_8:Ljava/nio/charset/Charset;

    .line 303
    .line 304
    invoke-virtual {v3, v6}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    .line 305
    .line 306
    .line 307
    move-result-object v6

    .line 308
    const-string v7, "getBytes(...)"

    .line 309
    .line 310
    invoke-static {v6, v7}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 311
    .line 312
    .line 313
    invoke-virtual {v5, v6}, Ljava/security/MessageDigest;->digest([B)[B

    .line 314
    .line 315
    .line 316
    move-result-object v5

    .line 317
    move v6, v0

    .line 318
    :goto_13d
    const/16 v7, 0x8

    .line 319
    .line 320
    if-ge v6, v7, :cond_17d

    .line 321
    .line 322
    const-string v7, "%02x"

    .line 323
    .line 324
    aget-byte v8, v5, v6

    .line 325
    .line 326
    invoke-static {v8}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    .line 327
    .line 328
    .line 329
    move-result-object v8

    .line 330
    new-array v9, v1, [Ljava/lang/Object;

    .line 331
    .line 332
    aput-object v8, v9, v0

    .line 333
    .line 334
    invoke-static {v9, v1}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    .line 335
    .line 336
    .line 337
    move-result-object v8

    .line 338
    invoke-static {v7, v8}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    .line 339
    .line 340
    .line 341
    move-result-object v7

    .line 342
    const-string v8, "format(...)"

    .line 343
    .line 344
    invoke-static {v7, v8}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 345
    .line 346
    .line 347
    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    :try_end_15d
    .catch Ljava/lang/Exception; {:try_start_127 .. :try_end_15d} :catch_15f

    .line 348
    .line 349
    .line 350
    add-int/2addr v6, v1

    .line 351
    goto :goto_13d

    .line 352
    :catch_15f
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    .line 353
    .line 354
    .line 355
    move-result v0

    .line 356
    new-instance v1, Ljava/lang/StringBuilder;

    .line 357
    .line 358
    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 359
    .line 360
    .line 361
    const-string v5, "lyric_"

    .line 362
    .line 363
    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 364
    .line 365
    .line 366
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 367
    .line 368
    .line 369
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 370
    .line 371
    .line 372
    move-result-object v0

    .line 373
    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 374
    .line 375
    .line 376
    goto :goto_17d

    .line 377
    :cond_178
    const-string v0, "empty"

    .line 378
    .line 379
    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 380
    .line 381
    .line 382
    :cond_17d
    :goto_17d
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 383
    .line 384
    .line 385
    move-result-object v0

    .line 386
    const-string v1, "MusicMediaService"

    .line 387
    .line 388
    if-nez p2, :cond_195

    .line 389
    .line 390
    invoke-static {}, Lcom/fenghuolun/audio/player/service/MusicMediaService;->access$getLastMetadataFingerprint$cp()Ljava/lang/String;

    .line 391
    .line 392
    .line 393
    move-result-object v4

    .line 394
    invoke-static {v0, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 395
    .line 396
    .line 397
    move-result v4

    .line 398
    if-eqz v4, :cond_195

    .line 399
    .line 400
    const-string p1, "metadata dedup skipped (identical content, lyric reset suppressed)"

    .line 401
    .line 402
    invoke-static {v1, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 403
    .line 404
    .line 405
    return-void

    .line 406
    :cond_195
    invoke-static {v0}, Lcom/fenghuolun/audio/player/service/MusicMediaService;->access$setLastMetadataFingerprint$cp(Ljava/lang/String;)V

    .line 407
    .line 408
    .line 409
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    .line 410
    .line 411
    .line 412
    move-result v0

    .line 413
    invoke-static {}, Lcom/fenghuolun/audio/player/service/MusicMediaService;->access$getCoverBitmapGeneration$cp()I

    .line 414
    .line 415
    .line 416
    move-result v3

    .line 417
    new-instance v4, Ljava/lang/StringBuilder;

    .line 418
    .line 419
    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    .line 420
    .line 421
    .line 422
    const-string v5, "metadata published force="

    .line 423
    .line 424
    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 425
    .line 426
    .line 427
    invoke-virtual {v4, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    .line 428
    .line 429
    .line 430
    const-string p2, " lyricLen="

    .line 431
    .line 432
    invoke-virtual {v4, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 433
    .line 434
    .line 435
    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 436
    .line 437
    .line 438
    const-string p2, " coverGen="

    .line 439
    .line 440
    invoke-virtual {v4, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 441
    .line 442
    .line 443
    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 444
    .line 445
    .line 446
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 447
    .line 448
    .line 449
    move-result-object p2

    .line 450
    invoke-static {v1, p2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 451
    .line 452
    .line 453
    invoke-virtual {v2}, Landroid/support/v4/media/MediaMetadataCompat$b;->a()Landroid/support/v4/media/MediaMetadataCompat;

    .line 454
    .line 455
    .line 456
    move-result-object p2

    .line 457
    invoke-virtual {p1, p2}, Landroid/support/v4/media/session/MediaSessionCompat;->k(Landroid/support/v4/media/MediaMetadataCompat;)V

    .line 458
    .line 459
    .line 460
    return-void
.end method
