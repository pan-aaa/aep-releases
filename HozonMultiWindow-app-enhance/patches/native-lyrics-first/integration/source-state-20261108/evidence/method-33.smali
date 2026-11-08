.method public onPrepared()V
    .registers 7

    .line 1
    iget-object v0, p0, Lwi/j0$b;->a:Lwi/j0;

    .line 2
    .line 3
    sget-object v1, Lcom/netease/cloudmusic/player/PlayState;->PREPARED:Lcom/netease/cloudmusic/player/PlayState;

    .line 4
    .line 5
    invoke-static {v0, v1}, Lwi/j0;->d0(Lwi/j0;Lcom/netease/cloudmusic/player/PlayState;)V

    .line 6
    .line 7
    .line 8
    iget-object v0, p0, Lwi/j0$b;->a:Lwi/j0;

    .line 9
    .line 10
    invoke-virtual {v0}, Lwi/j0;->O()Ljava/lang/String;

    .line 11
    .line 12
    .line 13
    move-result-object v0

    .line 14
    const-string v1, "onPrepared playWhenPrepared = "

    .line 15
    .line 16
    invoke-static {v1}, Lwi/x0;->a(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 17
    .line 18
    .line 19
    move-result-object v1

    .line 20
    iget-object v2, p0, Lwi/j0$b;->a:Lwi/j0;

    .line 21
    .line 22
    invoke-static {v2}, Lwi/j0;->j0(Lwi/j0;)Z

    .line 23
    .line 24
    .line 25
    move-result v2

    .line 26
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    .line 27
    .line 28
    .line 29
    const-string v2, " isPause = "

    .line 30
    .line 31
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 32
    .line 33
    .line 34
    iget-object v2, p0, Lwi/j0$b;->a:Lwi/j0;

    .line 35
    .line 36
    invoke-static {v2}, Lwi/j0;->r0(Lwi/j0;)Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 37
    .line 38
    .line 39
    move-result-object v2

    .line 40
    invoke-virtual {v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    .line 41
    .line 42
    .line 43
    move-result v2

    .line 44
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    .line 45
    .line 46
    .line 47
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 48
    .line 49
    .line 50
    move-result-object v1

    .line 51
    const/4 v2, 0x0

    .line 52
    const/4 v3, 0x4

    .line 53
    invoke-static {v0, v1, v2, v3, v2}, Lcom/netease/cloudmusic/player/utils/PlayerLogUtils;->i$default(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;ILjava/lang/Object;)V

    .line 54
    .line 55
    .line 56
    iget-object v0, p0, Lwi/j0$b;->a:Lwi/j0;

    .line 57
    .line 58
    invoke-static {v0}, Lwi/j0;->o0(Lwi/j0;)Lwi/s;

    .line 59
    .line 60
    .line 61
    move-result-object v0

    .line 62
    if-eqz v0, :cond_44

    .line 63
    .line 64
    invoke-interface {v0}, Lhf/a;->o()Lcom/netease/cloudmusic/module/player/datasource/IDataSource;

    .line 65
    .line 66
    .line 67
    move-result-object v0

    .line 68
    goto :goto_45

    .line 69
    :cond_44
    move-object v0, v2

    .line 70
    :goto_45
    if-eqz v0, :cond_64

    .line 71
    .line 72
    invoke-interface {v0}, Lcom/netease/cloudmusic/module/player/datasource/IDataSource;->getDataSourceType()Lcom/netease/cloudmusic/module/player/datasource/IDataSource$a;

    .line 73
    .line 74
    .line 75
    move-result-object v1

    .line 76
    sget-object v4, Lcom/netease/cloudmusic/module/player/datasource/IDataSource$a;->a:Lcom/netease/cloudmusic/module/player/datasource/IDataSource$a;

    .line 77
    .line 78
    if-ne v1, v4, :cond_52

    .line 79
    .line 80
    const-string v1, "remote"

    .line 81
    .line 82
    goto :goto_5f

    .line 83
    :cond_52
    invoke-interface {v0}, Lcom/netease/cloudmusic/module/player/datasource/IDataSource;->getDataSourceType()Lcom/netease/cloudmusic/module/player/datasource/IDataSource$a;

    .line 84
    .line 85
    .line 86
    move-result-object v1

    .line 87
    sget-object v4, Lcom/netease/cloudmusic/module/player/datasource/IDataSource$a;->b:Lcom/netease/cloudmusic/module/player/datasource/IDataSource$a;

    .line 88
    .line 89
    if-ne v1, v4, :cond_5d

    .line 90
    .line 91
    const-string v1, "local"

    .line 92
    .line 93
    goto :goto_5f

    .line 94
    :cond_5d
    const-string v1, "complexLocal"

    .line 95
    .line 96
    :goto_5f
    const-string v4, "audioFileType"

    .line 97
    .line 98
    invoke-static {v4, v1}, Lef/b;->C(Ljava/lang/String;Ljava/lang/Object;)V

    .line 99
    .line 100
    .line 101
    :cond_64
    if-eqz v0, :cond_7a

    .line 102
    .line 103
    invoke-interface {v0}, Lcom/netease/cloudmusic/module/player/datasource/IDataSource;->getBizMusicMeta()Lcom/netease/cloudmusic/module/player/datasource/biz/BizMusicMeta;

    .line 104
    .line 105
    .line 106
    move-result-object v0

    .line 107
    if-eqz v0, :cond_7a

    .line 108
    .line 109
    iget-boolean v1, v0, Lcom/netease/cloudmusic/module/player/datasource/biz/BizMusicMeta;->isPrefetch:Z

    .line 110
    .line 111
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    .line 112
    .line 113
    .line 114
    move-result-object v1

    .line 115
    const-string v4, "preload"

    .line 116
    .line 117
    invoke-static {v4, v1}, Lef/b;->C(Ljava/lang/String;Ljava/lang/Object;)V

    .line 118
    .line 119
    .line 120
    invoke-static {v0}, Lef/b;->F(Lcom/netease/cloudmusic/module/player/datasource/MusicMeta;)V

    .line 121
    .line 122
    .line 123
    :cond_7a
    iget-object v0, p0, Lwi/j0$b;->a:Lwi/j0;

    .line 124
    .line 125
    invoke-static {v0}, Lwi/j0;->j0(Lwi/j0;)Z

    .line 126
    .line 127
    .line 128
    move-result v0

    .line 129
    const/4 v1, 0x0

    .line 130
    if-eqz v0, :cond_dd

    .line 131
    .line 132
    sget-object v0, Lcom/netease/cloudmusic/player/focus/AudioFocusChangeListenerHolder;->INSTANCE:Lcom/netease/cloudmusic/player/focus/AudioFocusChangeListenerHolder;

    .line 133
    .line 134
    invoke-virtual {v0}, Lcom/netease/cloudmusic/player/focus/AudioFocusChangeListenerHolder;->getFocusState()I

    .line 135
    .line 136
    .line 137
    move-result v4

    .line 138
    const/4 v5, -0x1

    .line 139
    if-eq v4, v5, :cond_cb

    .line 140
    .line 141
    invoke-virtual {v0}, Lcom/netease/cloudmusic/player/focus/AudioFocusChangeListenerHolder;->getFocusState()I

    .line 142
    .line 143
    .line 144
    move-result v0

    .line 145
    const/4 v4, -0x2

    .line 146
    if-ne v0, v4, :cond_94

    .line 147
    .line 148
    goto :goto_cb

    .line 149
    :cond_94
    iget-object v0, p0, Lwi/j0$b;->a:Lwi/j0;

    .line 150
    .line 151
    invoke-static {v0}, Lwi/j0;->r0(Lwi/j0;)Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 152
    .line 153
    .line 154
    move-result-object v0

    .line 155
    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    .line 156
    .line 157
    .line 158
    move-result v0

    .line 159
    if-nez v0, :cond_c5

    .line 160
    .line 161
    iget-object v0, p0, Lwi/j0$b;->a:Lwi/j0;

    .line 162
    .line 163
    invoke-virtual {v0}, Lwi/j0;->c()I

    .line 164
    .line 165
    .line 166
    move-result v0

    .line 167
    if-lez v0, :cond_b9

    .line 168
    .line 169
    iget-object v0, p0, Lwi/j0$b;->a:Lwi/j0;

    .line 170
    .line 171
    invoke-static {v0}, Lwi/j0;->o0(Lwi/j0;)Lwi/s;

    .line 172
    .line 173
    .line 174
    move-result-object v0

    .line 175
    if-eqz v0, :cond_b9

    .line 176
    .line 177
    iget-object v1, p0, Lwi/j0$b;->a:Lwi/j0;

    .line 178
    .line 179
    invoke-virtual {v1}, Lwi/j0;->c()I

    .line 180
    .line 181
    .line 182
    move-result v1

    .line 183
    invoke-interface {v0, v1}, Lhf/a;->seekTo(I)V

    .line 184
    .line 185
    .line 186
    :cond_b9
    iget-object v0, p0, Lwi/j0$b;->a:Lwi/j0;

    .line 187
    .line 188
    invoke-static {v0}, Lwi/j0;->o0(Lwi/j0;)Lwi/s;

    .line 189
    .line 190
    .line 191
    move-result-object v0

    .line 192
    if-eqz v0, :cond_ed

    .line 193
    .line 194
    invoke-interface {v0}, Lhf/a;->start()V

    .line 195
    .line 196
    .line 197
    goto :goto_ed

    .line 198
    :cond_c5
    iget-object v0, p0, Lwi/j0$b;->a:Lwi/j0;

    .line 199
    .line 200
    invoke-virtual {v0, v1}, Lwi/j0;->h(Z)V

    .line 201
    .line 202
    .line 203
    goto :goto_ed

    .line 204
    :cond_cb
    :goto_cb
    iget-object v0, p0, Lwi/j0$b;->a:Lwi/j0;

    .line 205
    .line 206
    invoke-virtual {v0}, Lwi/j0;->O()Ljava/lang/String;

    .line 207
    .line 208
    .line 209
    move-result-object v0

    .line 210
    const-string/jumbo v4, "\u6ca1\u6709\u7126\u70b9\uff0c\u4e0d\u81ea\u52a8\u64ad\u653e"

    .line 211
    .line 212
    .line 213
    invoke-static {v0, v4, v2, v3, v2}, Lcom/netease/cloudmusic/player/utils/PlayerLogUtils;->e$default(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;ILjava/lang/Object;)V

    .line 214
    .line 215
    .line 216
    iget-object v0, p0, Lwi/j0$b;->a:Lwi/j0;

    .line 217
    .line 218
    invoke-virtual {v0, v1}, Lwi/j0;->h(Z)V

    .line 219
    .line 220
    .line 221
    return-void

    .line 222
    :cond_dd
    iget-object v0, p0, Lwi/j0$b;->a:Lwi/j0;

    .line 223
    .line 224
    invoke-virtual {v0}, Lwi/j0;->O()Ljava/lang/String;

    .line 225
    .line 226
    .line 227
    move-result-object v0

    .line 228
    const-string v4, "onPrepared playWhenPrepared = false  to pause"

    .line 229
    .line 230
    invoke-static {v0, v4, v2, v3, v2}, Lcom/netease/cloudmusic/player/utils/PlayerLogUtils;->i$default(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;ILjava/lang/Object;)V

    .line 231
    .line 232
    .line 233
    iget-object v0, p0, Lwi/j0$b;->a:Lwi/j0;

    .line 234
    .line 235
    invoke-virtual {v0, v1}, Lwi/j0;->h(Z)V

    .line 236
    .line 237
    .line 238
    :cond_ed
    :goto_ed
    return-void
.end method
