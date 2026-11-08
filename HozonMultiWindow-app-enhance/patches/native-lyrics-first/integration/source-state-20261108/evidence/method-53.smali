.method public c(Laf/b;JJ)V
    .registers 12
    .param p1    # Laf/b;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param

    .line 1
    iget-object p1, p0, Lwi/w$b;->a:Lwi/w;

    .line 2
    .line 3
    iget-object p1, p1, Lwi/w;->e:Lcom/netease/cloudmusic/module/player/datasource/IDataSource;

    .line 4
    .line 5
    if-eqz p1, :cond_1a

    .line 6
    .line 7
    invoke-interface {p1}, Lcom/netease/cloudmusic/module/player/datasource/IDataSource;->getBizMusicMeta()Lcom/netease/cloudmusic/module/player/datasource/biz/BizMusicMeta;

    .line 8
    .line 9
    .line 10
    move-result-object p1

    .line 11
    if-eqz p1, :cond_1a

    .line 12
    .line 13
    iget-object p1, p0, Lwi/w$b;->a:Lwi/w;

    .line 14
    .line 15
    iget-object p1, p1, Lwi/w;->e:Lcom/netease/cloudmusic/module/player/datasource/IDataSource;

    .line 16
    .line 17
    invoke-interface {p1}, Lcom/netease/cloudmusic/module/player/datasource/IDataSource;->getBizMusicMeta()Lcom/netease/cloudmusic/module/player/datasource/biz/BizMusicMeta;

    .line 18
    .line 19
    .line 20
    move-result-object p1

    .line 21
    invoke-interface {p1}, Lcom/netease/cloudmusic/module/player/datasource/MusicMeta;->getCurrentBitRate()I

    .line 22
    .line 23
    .line 24
    move-result p1

    .line 25
    move v3, p1

    .line 26
    goto :goto_1e

    .line 27
    :cond_1a
    const/16 p1, -0xa

    .line 28
    .line 29
    const/16 v3, -0xa

    .line 30
    .line 31
    :goto_1e
    iget-object p1, p0, Lwi/w$b;->a:Lwi/w;

    .line 32
    .line 33
    iget-object p1, p1, Lwi/w;->e:Lcom/netease/cloudmusic/module/player/datasource/IDataSource;

    .line 34
    .line 35
    if-eqz p1, :cond_29

    .line 36
    .line 37
    invoke-interface {p1}, Lcom/netease/cloudmusic/module/player/datasource/IBaseDataSource;->getMusicInfoId()J

    .line 38
    .line 39
    .line 40
    move-result-wide p1

    .line 41
    goto :goto_2b

    .line 42
    :cond_29
    const-wide/16 p1, 0x0

    .line 43
    .line 44
    :goto_2b
    move-wide v1, p1

    .line 45
    sget-object p1, Lcom/netease/cloudmusic/iotsdk/sdkbase/utils/CmIotSDKContext;->INSTANCE:Lcom/netease/cloudmusic/iotsdk/sdkbase/utils/CmIotSDKContext;

    .line 46
    .line 47
    invoke-virtual {p1}, Lcom/netease/cloudmusic/iotsdk/sdkbase/utils/CmIotSDKContext;->getSdkConfig()Lcom/netease/cloudmusic/iotsdk/sdkbase/config/SDKConfig;

    .line 48
    .line 49
    .line 50
    move-result-object p1

    .line 51
    invoke-virtual {p1}, Lcom/netease/cloudmusic/iotsdk/sdkbase/config/SDKConfig;->getEnableProgressLog()Z

    .line 52
    .line 53
    .line 54
    move-result p1

    .line 55
    if-eqz p1, :cond_a1

    .line 56
    .line 57
    iget-object p1, p0, Lwi/w$b;->a:Lwi/w;

    .line 58
    .line 59
    iget-object p1, p1, Lwi/w;->a:Ljava/lang/String;

    .line 60
    .line 61
    const-string p2, "mState: "

    .line 62
    .line 63
    invoke-static {p2}, Lwi/x0;->a(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 64
    .line 65
    .line 66
    move-result-object p2

    .line 67
    iget-object p3, p0, Lwi/w$b;->a:Lwi/w;

    .line 68
    .line 69
    iget p3, p3, Lwi/w;->c:I

    .line 70
    .line 71
    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 72
    .line 73
    .line 74
    const-string p3, " onPositionChanged id:"

    .line 75
    .line 76
    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 77
    .line 78
    .line 79
    invoke-virtual {p2, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 80
    .line 81
    .line 82
    const-string p3, " bitrate: "

    .line 83
    .line 84
    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 85
    .line 86
    .line 87
    invoke-virtual {p2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 88
    .line 89
    .line 90
    const-string p3, " curPosition: "

    .line 91
    .line 92
    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 93
    .line 94
    .line 95
    invoke-virtual {p2, p4, p5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 96
    .line 97
    .line 98
    const-string p3, " mSeekPosition : "

    .line 99
    .line 100
    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 101
    .line 102
    .line 103
    iget-object p3, p0, Lwi/w$b;->a:Lwi/w;

    .line 104
    .line 105
    iget p3, p3, Lwi/w;->k:I

    .line 106
    .line 107
    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 108
    .line 109
    .line 110
    const-string p3, " mBufferStartPosition : "

    .line 111
    .line 112
    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 113
    .line 114
    .line 115
    iget-object p3, p0, Lwi/w$b;->a:Lwi/w;

    .line 116
    .line 117
    iget p3, p3, Lwi/w;->l:I

    .line 118
    .line 119
    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 120
    .line 121
    .line 122
    const-string p3, " isplaying\uff1a"

    .line 123
    .line 124
    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 125
    .line 126
    .line 127
    iget-object p3, p0, Lwi/w$b;->a:Lwi/w;

    .line 128
    .line 129
    iget-object p3, p3, Lwi/w;->m:Laf/b;

    .line 130
    .line 131
    invoke-interface {p3}, Laf/b;->isPlaying()Z

    .line 132
    .line 133
    .line 134
    move-result p3

    .line 135
    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    .line 136
    .line 137
    .line 138
    const-string p3, " isBuffering\uff1a"

    .line 139
    .line 140
    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 141
    .line 142
    .line 143
    iget-object p3, p0, Lwi/w$b;->a:Lwi/w;

    .line 144
    .line 145
    iget-object p3, p3, Lwi/w;->m:Laf/b;

    .line 146
    .line 147
    invoke-interface {p3}, Laf/b;->isBuffering()Z

    .line 148
    .line 149
    .line 150
    move-result p3

    .line 151
    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    .line 152
    .line 153
    .line 154
    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 155
    .line 156
    .line 157
    move-result-object p2

    .line 158
    const/4 p3, 0x0

    .line 159
    invoke-static {p1, p2, p3}, Lcom/netease/cloudmusic/player/utils/PlayerLogUtils;->i(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 160
    .line 161
    .line 162
    :cond_a1
    iget-object p1, p0, Lwi/w$b;->a:Lwi/w;

    .line 163
    .line 164
    iget-object p1, p1, Lwi/w;->m:Laf/b;

    .line 165
    .line 166
    invoke-interface {p1}, Laf/b;->isPlaying()Z

    .line 167
    .line 168
    .line 169
    move-result p1

    .line 170
    if-eqz p1, :cond_f0

    .line 171
    .line 172
    iget-object p1, p0, Lwi/w$b;->a:Lwi/w;

    .line 173
    .line 174
    iget-object p1, p1, Lwi/w;->m:Laf/b;

    .line 175
    .line 176
    invoke-interface {p1}, Laf/b;->isBuffering()Z

    .line 177
    .line 178
    .line 179
    move-result p1

    .line 180
    if-nez p1, :cond_f0

    .line 181
    .line 182
    iget-object p1, p0, Lwi/w$b;->a:Lwi/w;

    .line 183
    .line 184
    iget-wide p2, p1, Lwi/w;->i:J

    .line 185
    .line 186
    cmp-long v0, p2, p4

    .line 187
    .line 188
    if-eqz v0, :cond_f0

    .line 189
    .line 190
    iget p2, p1, Lwi/w;->k:I

    .line 191
    .line 192
    int-to-long p2, p2

    .line 193
    cmp-long v0, p4, p2

    .line 194
    .line 195
    if-eqz v0, :cond_f0

    .line 196
    .line 197
    iget p2, p1, Lwi/w;->l:I

    .line 198
    .line 199
    int-to-long p2, p2

    .line 200
    cmp-long v0, p4, p2

    .line 201
    .line 202
    if-eqz v0, :cond_f0

    .line 203
    .line 204
    iput-wide p4, p1, Lwi/w;->i:J

    .line 205
    .line 206
    iget p2, p1, Lwi/w;->c:I

    .line 207
    .line 208
    const/4 p3, 0x5

    .line 209
    if-eq p2, p3, :cond_ea

    .line 210
    .line 211
    invoke-static {p1}, Lwi/w;->A(Lwi/w;)Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 212
    .line 213
    .line 214
    move-result-object p1

    .line 215
    invoke-virtual {p1}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    .line 216
    .line 217
    .line 218
    move-result p1

    .line 219
    if-nez p1, :cond_ea

    .line 220
    .line 221
    iget-object p1, p0, Lwi/w$b;->a:Lwi/w;

    .line 222
    .line 223
    iput p3, p1, Lwi/w;->c:I

    .line 224
    .line 225
    invoke-static {p1, p3}, Lwi/w;->L(Lwi/w;I)V

    .line 226
    .line 227
    .line 228
    iget-object p1, p0, Lwi/w$b;->a:Lwi/w;

    .line 229
    .line 230
    const/4 p2, -0x1

    .line 231
    iput p2, p1, Lwi/w;->k:I

    .line 232
    .line 233
    iput p2, p1, Lwi/w;->l:I

    .line 234
    .line 235
    :cond_ea
    iget-object v0, p0, Lwi/w$b;->a:Lwi/w;

    .line 236
    .line 237
    move-wide v4, p4

    .line 238
    invoke-virtual/range {v0 .. v5}, Lwi/w;->D(JIJ)V

    .line 239
    .line 240
    .line 241
    :cond_f0
    iget-object p1, p0, Lwi/w$b;->a:Lwi/w;

    .line 242
    .line 243
    iget-object p1, p1, Lwi/w;->m:Laf/b;

    .line 244
    .line 245
    invoke-interface {p1}, Laf/b;->isBuffering()Z

    .line 246
    .line 247
    .line 248
    move-result p1

    .line 249
    if-nez p1, :cond_102

    .line 250
    .line 251
    iget-object p1, p0, Lwi/w$b;->a:Lwi/w;

    .line 252
    .line 253
    iget p1, p1, Lwi/w;->c:I

    .line 254
    .line 255
    const/16 p2, 0xa

    .line 256
    .line 257
    if-ne p1, p2, :cond_106

    .line 258
    .line 259
    :cond_102
    iget-object p1, p0, Lwi/w$b;->a:Lwi/w;

    .line 260
    .line 261
    iput-wide p4, p1, Lwi/w;->i:J

    .line 262
    .line 263
    :cond_106
    return-void
.end method
