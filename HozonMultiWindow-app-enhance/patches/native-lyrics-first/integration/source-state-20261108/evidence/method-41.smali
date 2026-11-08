.method public final T()V
    .registers 8

    .line 1
    iget-object v0, p0, Lwi/w;->m:Laf/b;

    .line 2
    .line 3
    if-eqz v0, :cond_10

    .line 4
    .line 5
    iget v0, p0, Lwi/w;->z:I

    .line 6
    .line 7
    iget v1, p0, Lwi/w;->y:I

    .line 8
    .line 9
    if-eq v0, v1, :cond_b

    .line 10
    .line 11
    goto :goto_10

    .line 12
    :cond_b
    invoke-virtual {p0}, Lwi/w;->n0()V

    .line 13
    .line 14
    .line 15
    goto/16 :goto_119

    .line 16
    .line 17
    :cond_10
    :goto_10
    iget-object v0, p0, Lwi/w;->m:Laf/b;

    .line 18
    .line 19
    if-eqz v0, :cond_1a

    .line 20
    .line 21
    invoke-virtual {p0}, Lwi/w;->reset()V

    .line 22
    .line 23
    .line 24
    invoke-virtual {p0}, Lwi/w;->m0()V

    .line 25
    .line 26
    .line 27
    :cond_1a
    new-instance v0, Lcom/netease/cloudmusic/media/audioplayer/NCMAudioPlayer;

    .line 28
    .line 29
    iget-object v1, p0, Lwi/w;->s:Landroid/content/Context;

    .line 30
    .line 31
    new-instance v2, Lwi/w$a;

    .line 32
    .line 33
    invoke-direct {v2, p0}, Lwi/w$a;-><init>(Lwi/w;)V

    .line 34
    .line 35
    .line 36
    const-wide/16 v3, -0x1

    .line 37
    .line 38
    invoke-direct {v0, v1, v3, v4, v2}, Lcom/netease/cloudmusic/media/audioplayer/NCMAudioPlayer;-><init>(Landroid/content/Context;JLaf/e;)V

    .line 39
    .line 40
    .line 41
    iput-object v0, p0, Lwi/w;->m:Laf/b;

    .line 42
    .line 43
    sget-object v0, Lcom/netease/cloudmusic/iotsdk/sdkbase/utils/CmIotSDKContext;->INSTANCE:Lcom/netease/cloudmusic/iotsdk/sdkbase/utils/CmIotSDKContext;

    .line 44
    .line 45
    invoke-virtual {v0}, Lcom/netease/cloudmusic/iotsdk/sdkbase/utils/CmIotSDKContext;->getSdkConfig()Lcom/netease/cloudmusic/iotsdk/sdkbase/config/SDKConfig;

    .line 46
    .line 47
    .line 48
    move-result-object v1

    .line 49
    const/4 v2, 0x0

    .line 50
    const/4 v3, 0x0

    .line 51
    if-eqz v1, :cond_5a

    .line 52
    .line 53
    invoke-virtual {v0}, Lcom/netease/cloudmusic/iotsdk/sdkbase/utils/CmIotSDKContext;->getSdkConfig()Lcom/netease/cloudmusic/iotsdk/sdkbase/config/SDKConfig;

    .line 54
    .line 55
    .line 56
    move-result-object v1

    .line 57
    invoke-virtual {v1}, Lcom/netease/cloudmusic/iotsdk/sdkbase/config/SDKConfig;->getEnableFloatPCM()Z

    .line 58
    .line 59
    .line 60
    move-result v1

    .line 61
    invoke-virtual {v0}, Lcom/netease/cloudmusic/iotsdk/sdkbase/utils/CmIotSDKContext;->getSdkConfig()Lcom/netease/cloudmusic/iotsdk/sdkbase/config/SDKConfig;

    .line 62
    .line 63
    .line 64
    move-result-object v4

    .line 65
    invoke-virtual {v4}, Lcom/netease/cloudmusic/iotsdk/sdkbase/config/SDKConfig;->getABTestKeyValue()Ljava/util/Map;

    .line 66
    .line 67
    .line 68
    move-result-object v4

    .line 69
    iget-object v5, p0, Lwi/w;->m:Laf/b;

    .line 70
    .line 71
    invoke-virtual {v0}, Lcom/netease/cloudmusic/iotsdk/sdkbase/utils/CmIotSDKContext;->getSdkConfig()Lcom/netease/cloudmusic/iotsdk/sdkbase/config/SDKConfig;

    .line 72
    .line 73
    .line 74
    move-result-object v6

    .line 75
    invoke-virtual {v6}, Lcom/netease/cloudmusic/iotsdk/sdkbase/config/SDKConfig;->getN51Type()I

    .line 76
    .line 77
    .line 78
    move-result v6

    .line 79
    invoke-virtual {v0}, Lcom/netease/cloudmusic/iotsdk/sdkbase/utils/CmIotSDKContext;->getSdkConfig()Lcom/netease/cloudmusic/iotsdk/sdkbase/config/SDKConfig;

    .line 80
    .line 81
    .line 82
    move-result-object v0

    .line 83
    invoke-virtual {v0}, Lcom/netease/cloudmusic/iotsdk/sdkbase/config/SDKConfig;->getN71Type()I

    .line 84
    .line 85
    .line 86
    move-result v0

    .line 87
    invoke-interface {v5, v6, v0}, Laf/b;->set5171ChannelLayoutInfo(II)V

    .line 88
    .line 89
    .line 90
    goto :goto_5c

    .line 91
    :cond_5a
    move-object v4, v2

    .line 92
    const/4 v1, 0x0

    .line 93
    :goto_5c
    iget-object v0, p0, Lwi/w;->m:Laf/b;

    .line 94
    .line 95
    invoke-interface {v0, v1}, Laf/b;->enableFloatPCM(Z)V

    .line 96
    .line 97
    .line 98
    if-eqz v4, :cond_89

    .line 99
    .line 100
    invoke-interface {v4}, Ljava/util/Map;->keySet()Ljava/util/Set;

    .line 101
    .line 102
    .line 103
    move-result-object v0

    .line 104
    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    .line 105
    .line 106
    .line 107
    move-result-object v0

    .line 108
    :cond_6b
    :goto_6b
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    .line 109
    .line 110
    .line 111
    move-result v1

    .line 112
    if-eqz v1, :cond_89

    .line 113
    .line 114
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 115
    .line 116
    .line 117
    move-result-object v1

    .line 118
    check-cast v1, Ljava/lang/String;

    .line 119
    .line 120
    invoke-interface {v4, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 121
    .line 122
    .line 123
    move-result-object v5

    .line 124
    check-cast v5, Ljava/lang/Integer;

    .line 125
    .line 126
    if-eqz v5, :cond_6b

    .line 127
    .line 128
    iget-object v6, p0, Lwi/w;->m:Laf/b;

    .line 129
    .line 130
    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    .line 131
    .line 132
    .line 133
    move-result v5

    .line 134
    invoke-interface {v6, v1, v5}, Laf/b;->setABTestStringKeyValueInfo(Ljava/lang/String;I)V

    .line 135
    .line 136
    .line 137
    goto :goto_6b

    .line 138
    :cond_89
    invoke-static {}, Lcom/netease/cloudmusic/player/utils/PlayerLogUtils;->nativeLogEnabled()Z

    .line 139
    .line 140
    .line 141
    move-result v0

    .line 142
    const/4 v1, 0x2

    .line 143
    if-eqz v0, :cond_96

    .line 144
    .line 145
    iget-object v0, p0, Lwi/w;->m:Laf/b;

    .line 146
    .line 147
    invoke-interface {v0, v1}, Laf/b;->setLogOutputLevel(I)V

    .line 148
    .line 149
    .line 150
    goto :goto_9c

    .line 151
    :cond_96
    iget-object v0, p0, Lwi/w;->m:Laf/b;

    .line 152
    .line 153
    const/4 v4, 0x3

    .line 154
    invoke-interface {v0, v4}, Laf/b;->setLogOutputLevel(I)V

    .line 155
    .line 156
    .line 157
    :goto_9c
    iget-boolean v0, p0, Lwi/w;->o:Z

    .line 158
    .line 159
    if-nez v0, :cond_be

    .line 160
    .line 161
    iget-object v0, p0, Lwi/w;->a:Ljava/lang/String;

    .line 162
    .line 163
    const-string v4, "supportDolby = "

    .line 164
    .line 165
    invoke-static {v4}, Lwi/x0;->a(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 166
    .line 167
    .line 168
    move-result-object v4

    .line 169
    iget-boolean v5, p0, Lwi/w;->o:Z

    .line 170
    .line 171
    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    .line 172
    .line 173
    .line 174
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 175
    .line 176
    .line 177
    move-result-object v4

    .line 178
    invoke-static {v0, v4, v2}, Lcom/netease/cloudmusic/player/utils/PlayerLogUtils;->i(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 179
    .line 180
    .line 181
    iget-object v0, p0, Lwi/w;->m:Laf/b;

    .line 182
    .line 183
    new-array v1, v1, [I

    .line 184
    .line 185
    fill-array-data v1, :array_11a

    .line 186
    .line 187
    .line 188
    invoke-interface {v0, v1}, Laf/b;->setBlackCodecIds([I)V

    .line 189
    .line 190
    .line 191
    :cond_be
    iget-object v0, p0, Lwi/w;->m:Laf/b;

    .line 192
    .line 193
    const/16 v1, 0x1388

    .line 194
    .line 195
    invoke-interface {v0, v1}, Laf/b;->setBlockDetectThreshold(I)V

    .line 196
    .line 197
    .line 198
    iget-object v0, p0, Lwi/w;->m:Laf/b;

    .line 199
    .line 200
    iget v1, p0, Lwi/w;->A:I

    .line 201
    .line 202
    invoke-interface {v0, v1}, Laf/b;->setPositionNotification(I)V

    .line 203
    .line 204
    .line 205
    iget-object v0, p0, Lwi/w;->m:Laf/b;

    .line 206
    .line 207
    invoke-interface {v0, v3}, Laf/b;->setGetPlayedTimeType(I)V

    .line 208
    .line 209
    .line 210
    invoke-virtual {p0}, Lwi/w;->p0()V

    .line 211
    .line 212
    .line 213
    invoke-virtual {p0}, Lwi/w;->e0()V

    .line 214
    .line 215
    .line 216
    iget-object v0, p0, Lwi/w;->b:Lwi/u;

    .line 217
    .line 218
    invoke-interface {v0}, Lwi/u;->p()Z

    .line 219
    .line 220
    .line 221
    move-result v0

    .line 222
    if-eqz v0, :cond_e3

    .line 223
    .line 224
    invoke-virtual {p0}, Lwi/w;->h0()V

    .line 225
    .line 226
    .line 227
    goto :goto_ea

    .line 228
    :cond_e3
    iget-object v0, p0, Lwi/w;->a:Ljava/lang/String;

    .line 229
    .line 230
    const-string v1, "createMediaPlayerIfNeeded: \u4e0d\u652f\u6301\u97f3\u6548"

    .line 231
    .line 232
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 233
    .line 234
    .line 235
    :goto_ea
    iget-object v0, p0, Lwi/w;->m:Laf/b;

    .line 236
    .line 237
    iget-object v1, p0, Lwi/w;->N:Laf/d;

    .line 238
    .line 239
    invoke-interface {v0, v1}, Laf/b;->setAudioCallback(Laf/d;)V

    .line 240
    .line 241
    .line 242
    sget-object v0, Lcom/netease/cloudmusic/iotsdk/sdkbase/utils/CmIotSDKContext;->INSTANCE:Lcom/netease/cloudmusic/iotsdk/sdkbase/utils/CmIotSDKContext;

    .line 243
    .line 244
    invoke-virtual {v0}, Lcom/netease/cloudmusic/iotsdk/sdkbase/utils/CmIotSDKContext;->getSdkConfig()Lcom/netease/cloudmusic/iotsdk/sdkbase/config/SDKConfig;

    .line 245
    .line 246
    .line 247
    move-result-object v1

    .line 248
    invoke-virtual {v1}, Lcom/netease/cloudmusic/iotsdk/sdkbase/config/SDKConfig;->getRestartAudioTrackTime()J

    .line 249
    .line 250
    .line 251
    move-result-wide v1

    .line 252
    const-wide/16 v3, 0x0

    .line 253
    .line 254
    cmp-long v5, v1, v3

    .line 255
    .line 256
    if-lez v5, :cond_10e

    .line 257
    .line 258
    iget-object v1, p0, Lwi/w;->m:Laf/b;

    .line 259
    .line 260
    invoke-virtual {v0}, Lcom/netease/cloudmusic/iotsdk/sdkbase/utils/CmIotSDKContext;->getSdkConfig()Lcom/netease/cloudmusic/iotsdk/sdkbase/config/SDKConfig;

    .line 261
    .line 262
    .line 263
    move-result-object v0

    .line 264
    invoke-virtual {v0}, Lcom/netease/cloudmusic/iotsdk/sdkbase/config/SDKConfig;->getRestartAudioTrackTime()J

    .line 265
    .line 266
    .line 267
    move-result-wide v2

    .line 268
    invoke-interface {v1, v2, v3}, Laf/b;->setDeviceRestartMaxTime(J)V

    .line 269
    .line 270
    .line 271
    :cond_10e
    iget-object v0, p0, Lwi/w;->x:Ljava/lang/Boolean;

    .line 272
    .line 273
    if-eqz v0, :cond_119

    .line 274
    .line 275
    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    .line 276
    .line 277
    .line 278
    move-result v0

    .line 279
    invoke-virtual {p0, v0}, Lwi/w;->f(Z)V

    .line 280
    .line 281
    .line 282
    :cond_119
    :goto_119
    return-void

    .line 283
    :array_11a
    .array-data 4
        0x15028
        0x1581b
    .end array-data
.end method
