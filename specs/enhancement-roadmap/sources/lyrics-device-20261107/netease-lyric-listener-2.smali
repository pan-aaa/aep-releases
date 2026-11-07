.method public b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)V
    .registers 11

    .line 1
    const-string v0, "musicId"

    .line 2
    .line 3
    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 4
    .line 5
    .line 6
    invoke-static {}, Luc/b;->e()Lcom/netease/cloudmusic/iot/common/config/meta/IotCarConfigAbilityInfo;

    .line 7
    .line 8
    .line 9
    move-result-object v0

    .line 10
    invoke-virtual {v0}, Lcom/netease/cloudmusic/iot/common/config/meta/IotCarConfigAbilityInfo;->getPlayer()Lcom/netease/cloudmusic/iot/common/config/meta/PlayerConfig;

    .line 11
    .line 12
    .line 13
    move-result-object v0

    .line 14
    const/4 v1, 0x0

    .line 15
    if-eqz v0, :cond_1b

    .line 16
    .line 17
    invoke-virtual {v0}, Lcom/netease/cloudmusic/iot/common/config/meta/PlayerConfig;->getNotifyCurLyricToTitle()Ljava/lang/Boolean;

    .line 18
    .line 19
    .line 20
    move-result-object v0

    .line 21
    sget-object v2, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    .line 22
    .line 23
    invoke-static {v0, v2}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 24
    .line 25
    .line 26
    move-result v0

    .line 27
    goto :goto_1c

    .line 28
    :cond_1b
    const/4 v0, 0x0

    .line 29
    :goto_1c
    const/4 v2, 0x2

    .line 30
    const/4 v3, 0x0

    .line 31
    if-eqz v0, :cond_25

    .line 32
    .line 33
    sget-object v0, Lvc/g;->a:Lvc/g;

    .line 34
    .line 35
    invoke-static {v0, p2, v3, v2, v3}, Lvc/g;->R(Lvc/g;Ljava/lang/String;Ljava/lang/String;ILjava/lang/Object;)V

    .line 36
    .line 37
    .line 38
    :cond_25
    sget-object p2, Lvc/g;->a:Lvc/g;

    .line 39
    .line 40
    const-string v0, "lyric"

    .line 41
    .line 42
    invoke-static {v0, p3}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    .line 43
    .line 44
    .line 45
    move-result-object v0

    .line 46
    invoke-static {v0}, Lkotlin/collections/MapsKt;->mapOf(Lkotlin/Pair;)Ljava/util/Map;

    .line 47
    .line 48
    .line 49
    move-result-object v0

    .line 50
    const-string v4, "get_lyric_action"

    .line 51
    .line 52
    invoke-static {p2, v4, v0}, Lvc/g;->g(Lvc/g;Ljava/lang/String;Ljava/util/Map;)V

    .line 53
    .line 54
    .line 55
    invoke-static {}, Luc/b;->e()Lcom/netease/cloudmusic/iot/common/config/meta/IotCarConfigAbilityInfo;

    .line 56
    .line 57
    .line 58
    move-result-object v0

    .line 59
    invoke-virtual {v0}, Lcom/netease/cloudmusic/iot/common/config/meta/IotCarConfigAbilityInfo;->getPlayer()Lcom/netease/cloudmusic/iot/common/config/meta/PlayerConfig;

    .line 60
    .line 61
    .line 62
    move-result-object v0

    .line 63
    if-eqz v0, :cond_4b

    .line 64
    .line 65
    invoke-virtual {v0}, Lcom/netease/cloudmusic/iot/common/config/meta/PlayerConfig;->getNotifyHudEveryLyrics()Ljava/lang/Boolean;

    .line 66
    .line 67
    .line 68
    move-result-object v0

    .line 69
    sget-object v4, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    .line 70
    .line 71
    invoke-static {v0, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 72
    .line 73
    .line 74
    move-result v0

    .line 75
    goto :goto_4c

    .line 76
    :cond_4b
    const/4 v0, 0x0

    .line 77
    :goto_4c
    if-eqz v0, :cond_eb

    .line 78
    .line 79
    sget-object v0, Lcom/netease/cloudmusic/utils/s0;->a:Lcom/netease/cloudmusic/utils/s0;

    .line 80
    .line 81
    invoke-virtual {v0}, Lcom/netease/cloudmusic/utils/s0;->c()Lcom/netease/appservice/service/IIotServer;

    .line 82
    .line 83
    .line 84
    move-result-object v0

    .line 85
    if-eqz v0, :cond_eb

    .line 86
    .line 87
    const/16 v4, 0x8

    .line 88
    .line 89
    new-array v4, v4, [Lkotlin/Pair;

    .line 90
    .line 91
    invoke-static {p1}, Ljava/util/Objects;->hashCode(Ljava/lang/Object;)I

    .line 92
    .line 93
    .line 94
    move-result p1

    .line 95
    int-to-long v5, p1

    .line 96
    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 97
    .line 98
    .line 99
    move-result-object p1

    .line 100
    const-string v5, "curMusicId"

    .line 101
    .line 102
    invoke-static {v5, p1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    .line 103
    .line 104
    .line 105
    move-result-object p1

    .line 106
    aput-object p1, v4, v1

    .line 107
    .line 108
    invoke-virtual {p2}, Lvc/g;->w()Lcom/netease/cloudmusic/player/IAudioInfo;

    .line 109
    .line 110
    .line 111
    move-result-object p1

    .line 112
    if-eqz p1, :cond_76

    .line 113
    .line 114
    invoke-interface {p1}, Lcom/netease/cloudmusic/player/IAudioInfo;->getAudioName()Ljava/lang/String;

    .line 115
    .line 116
    .line 117
    move-result-object p1

    .line 118
    goto :goto_77

    .line 119
    :cond_76
    move-object p1, v3

    .line 120
    :goto_77
    const-string v5, "musicName"

    .line 121
    .line 122
    invoke-static {v5, p1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    .line 123
    .line 124
    .line 125
    move-result-object p1

    .line 126
    const/4 v5, 0x1

    .line 127
    aput-object p1, v4, v5

    .line 128
    .line 129
    invoke-virtual {p2}, Lvc/g;->w()Lcom/netease/cloudmusic/player/IAudioInfo;

    .line 130
    .line 131
    .line 132
    move-result-object p1

    .line 133
    if-eqz p1, :cond_8a

    .line 134
    .line 135
    invoke-virtual {p2, p1}, Lvc/g;->s(Lcom/netease/cloudmusic/player/IAudioInfo;)Ljava/lang/String;

    .line 136
    .line 137
    .line 138
    move-result-object v3

    .line 139
    :cond_8a
    const-string p1, "singerName"

    .line 140
    .line 141
    invoke-static {p1, v3}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    .line 142
    .line 143
    .line 144
    move-result-object p1

    .line 145
    aput-object p1, v4, v2

    .line 146
    .line 147
    const-string p1, ""

    .line 148
    .line 149
    if-eqz p3, :cond_9a

    .line 150
    .line 151
    aget-object p2, p3, v1

    .line 152
    .line 153
    if-nez p2, :cond_9b

    .line 154
    .line 155
    :cond_9a
    move-object p2, p1

    .line 156
    :cond_9b
    const-string v1, "preRawLyric"

    .line 157
    .line 158
    invoke-static {v1, p2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    .line 159
    .line 160
    .line 161
    move-result-object p2

    .line 162
    const/4 v1, 0x3

    .line 163
    aput-object p2, v4, v1

    .line 164
    .line 165
    if-eqz p3, :cond_aa

    .line 166
    .line 167
    aget-object p2, p3, v5

    .line 168
    .line 169
    if-nez p2, :cond_ab

    .line 170
    .line 171
    :cond_aa
    move-object p2, p1

    .line 172
    :cond_ab
    const-string v3, "currentLyric"

    .line 173
    .line 174
    invoke-static {v3, p2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    .line 175
    .line 176
    .line 177
    move-result-object p2

    .line 178
    const/4 v3, 0x4

    .line 179
    aput-object p2, v4, v3

    .line 180
    .line 181
    if-eqz p3, :cond_ba

    .line 182
    .line 183
    aget-object p2, p3, v2

    .line 184
    .line 185
    if-nez p2, :cond_bb

    .line 186
    .line 187
    :cond_ba
    move-object p2, p1

    .line 188
    :cond_bb
    const-string v2, "nextLyric"

    .line 189
    .line 190
    invoke-static {v2, p2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    .line 191
    .line 192
    .line 193
    move-result-object p2

    .line 194
    const/4 v2, 0x5

    .line 195
    aput-object p2, v4, v2

    .line 196
    .line 197
    if-eqz p3, :cond_cc

    .line 198
    .line 199
    aget-object p2, p3, v1

    .line 200
    .line 201
    if-nez p2, :cond_cb

    .line 202
    .line 203
    goto :goto_cc

    .line 204
    :cond_cb
    move-object p1, p2

    .line 205
    :cond_cc
    :goto_cc
    const-string p2, "nextNextLyric"

    .line 206
    .line 207
    invoke-static {p2, p1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    .line 208
    .line 209
    .line 210
    move-result-object p1

    .line 211
    const/4 p2, 0x6

    .line 212
    aput-object p1, v4, p2

    .line 213
    .line 214
    const-string p1, "playStatus"

    .line 215
    .line 216
    invoke-static {}, Lvc/g;->a()Lcom/netease/cloudmusic/player/PlayState;

    .line 217
    .line 218
    .line 219
    move-result-object p2

    .line 220
    invoke-static {p1, p2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    .line 221
    .line 222
    .line 223
    move-result-object p1

    .line 224
    const/4 p2, 0x7

    .line 225
    aput-object p1, v4, p2

    .line 226
    .line 227
    invoke-static {v4}, Lkotlin/collections/MapsKt;->mapOf([Lkotlin/Pair;)Ljava/util/Map;

    .line 228
    .line 229
    .line 230
    move-result-object p1

    .line 231
    const-string p2, "onEveryLyric"

    .line 232
    .line 233
    invoke-interface {v0, p2, p1}, Lcom/netease/appservice/service/IIotServer;->sendDirective(Ljava/lang/String;Ljava/util/Map;)Ljava/lang/Object;

    .line 234
    .line 235
    .line 236
    :cond_eb
    return-void
.end method
