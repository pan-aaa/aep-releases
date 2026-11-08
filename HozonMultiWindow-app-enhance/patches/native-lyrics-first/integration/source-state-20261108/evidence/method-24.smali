.method public N(JIJ)V
    .registers 15

    .line 1
    iget-wide v0, p0, Lwi/j0;->s:J

    .line 2
    .line 3
    const/4 v2, 0x0

    .line 4
    cmp-long v3, p1, v0

    .line 5
    .line 6
    if-nez v3, :cond_b

    .line 7
    .line 8
    iget v0, p0, Lwi/j0;->t:I

    .line 9
    .line 10
    if-eq p3, v0, :cond_43

    .line 11
    .line 12
    :cond_b
    iget-object v0, p0, Lwi/j0;->c:Lcom/netease/cloudmusic/player/IAudioInfo;

    .line 13
    .line 14
    if-eqz v0, :cond_c3

    .line 15
    .line 16
    invoke-interface {v0}, Lcom/netease/cloudmusic/player/IAudioInfo;->getAudioId()Ljava/lang/String;

    .line 17
    .line 18
    .line 19
    move-result-object v7

    .line 20
    if-nez v7, :cond_17

    .line 21
    .line 22
    goto/16 :goto_c3

    .line 23
    .line 24
    :cond_17
    iget-object v0, p0, Lwi/j0;->c:Lcom/netease/cloudmusic/player/IAudioInfo;

    .line 25
    .line 26
    if-eqz v0, :cond_21

    .line 27
    .line 28
    invoke-interface {v0}, Lcom/netease/cloudmusic/player/IAudioInfo;->getAudioBitrate()J

    .line 29
    .line 30
    .line 31
    move-result-wide v0

    .line 32
    long-to-int v1, v0

    .line 33
    goto :goto_22

    .line 34
    :cond_21
    const/4 v1, 0x0

    .line 35
    :goto_22
    invoke-virtual {v7}, Ljava/lang/Object;->hashCode()I

    .line 36
    .line 37
    .line 38
    move-result v0

    .line 39
    int-to-long v3, v0

    .line 40
    cmp-long v0, p1, v3

    .line 41
    .line 42
    if-nez v0, :cond_b9

    .line 43
    .line 44
    if-eq p3, v1, :cond_3f

    .line 45
    .line 46
    invoke-static {}, Lcom/netease/cloudmusic/player/ai/NPUConfiguration;->getSupportEffect()Z

    .line 47
    .line 48
    .line 49
    move-result v0

    .line 50
    if-eqz v0, :cond_b9

    .line 51
    .line 52
    const v0, 0x3d0518

    .line 53
    .line 54
    .line 55
    if-eq v1, v0, :cond_3f

    .line 56
    .line 57
    const v0, 0x4c4758

    .line 58
    .line 59
    .line 60
    if-eq v1, v0, :cond_3f

    .line 61
    .line 62
    goto/16 :goto_b9

    .line 63
    .line 64
    :cond_3f
    iput-wide v3, p0, Lwi/j0;->s:J

    .line 65
    .line 66
    iput v1, p0, Lwi/j0;->t:I

    .line 67
    .line 68
    :cond_43
    iget-object p3, p0, Lwi/j0;->r:Ljava/util/concurrent/ConcurrentHashMap;

    .line 69
    .line 70
    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 71
    .line 72
    .line 73
    move-result-object v0

    .line 74
    invoke-virtual {p3, v0}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 75
    .line 76
    .line 77
    move-result-object p3

    .line 78
    check-cast p3, Ljava/lang/Long;

    .line 79
    .line 80
    if-nez p3, :cond_57

    .line 81
    .line 82
    const-wide/16 v0, 0x0

    .line 83
    .line 84
    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 85
    .line 86
    .line 87
    move-result-object p3

    .line 88
    :cond_57
    invoke-virtual {p3}, Ljava/lang/Number;->longValue()J

    .line 89
    .line 90
    .line 91
    move-result-wide v0

    .line 92
    sub-long v0, p4, v0

    .line 93
    .line 94
    invoke-static {v0, v1}, Ljava/lang/Math;->abs(J)J

    .line 95
    .line 96
    .line 97
    move-result-wide v0

    .line 98
    const-wide/16 v3, 0x32

    .line 99
    .line 100
    cmp-long p3, v0, v3

    .line 101
    .line 102
    if-gez p3, :cond_68

    .line 103
    .line 104
    return-void

    .line 105
    :cond_68
    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 106
    .line 107
    .line 108
    move-result-object p1

    .line 109
    invoke-static {p4, p5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 110
    .line 111
    .line 112
    move-result-object p2

    .line 113
    iget-object p3, p0, Lwi/j0;->r:Ljava/util/concurrent/ConcurrentHashMap;

    .line 114
    .line 115
    invoke-interface {p3, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 116
    .line 117
    .line 118
    invoke-virtual {p0}, Lwi/j0;->isPlaying()Z

    .line 119
    .line 120
    .line 121
    move-result p1

    .line 122
    if-nez p1, :cond_7c

    .line 123
    .line 124
    return-void

    .line 125
    :cond_7c
    sget-object p1, Lcom/netease/cloudmusic/iotsdk/sdkbase/utils/CmIotSDKContext;->INSTANCE:Lcom/netease/cloudmusic/iotsdk/sdkbase/utils/CmIotSDKContext;

    .line 126
    .line 127
    invoke-virtual {p1}, Lcom/netease/cloudmusic/iotsdk/sdkbase/utils/CmIotSDKContext;->getSdkConfig()Lcom/netease/cloudmusic/iotsdk/sdkbase/config/SDKConfig;

    .line 128
    .line 129
    .line 130
    move-result-object p1

    .line 131
    if-eqz p1, :cond_8c

    .line 132
    .line 133
    invoke-virtual {p1}, Lcom/netease/cloudmusic/iotsdk/sdkbase/config/SDKConfig;->getCheckCompleteProgress()Z

    .line 134
    .line 135
    .line 136
    move-result p1

    .line 137
    const/4 p2, 0x1

    .line 138
    if-ne p1, p2, :cond_8c

    .line 139
    .line 140
    const/4 v2, 0x1

    .line 141
    :cond_8c
    if-eqz v2, :cond_ab

    .line 142
    .line 143
    iget-object p1, p0, Lwi/j0;->c:Lcom/netease/cloudmusic/player/IAudioInfo;

    .line 144
    .line 145
    if-eqz p1, :cond_aa

    .line 146
    .line 147
    invoke-interface {p1}, Lcom/netease/cloudmusic/player/IAudioInfo;->getAudioDuration()J

    .line 148
    .line 149
    .line 150
    move-result-wide p1

    .line 151
    const/16 p3, 0x3e8

    .line 152
    .line 153
    int-to-long v0, p3

    .line 154
    add-long/2addr p1, v0

    .line 155
    cmp-long p3, p4, p1

    .line 156
    .line 157
    if-lez p3, :cond_ab

    .line 158
    .line 159
    sget-object p1, Lcom/netease/cloudmusic/player/PlayState;->COMPLETED:Lcom/netease/cloudmusic/player/PlayState;

    .line 160
    .line 161
    invoke-virtual {p0, p1}, Lwi/j0;->V(Lcom/netease/cloudmusic/player/PlayState;)V

    .line 162
    .line 163
    .line 164
    iget-object p1, p0, Lwi/j0;->g:Lcom/netease/cloudmusic/player/OnCompleteListener;

    .line 165
    .line 166
    if-eqz p1, :cond_aa

    .line 167
    .line 168
    invoke-interface {p1}, Lcom/netease/cloudmusic/player/OnCompleteListener;->onComplete()V

    .line 169
    .line 170
    .line 171
    :cond_aa
    return-void

    .line 172
    :cond_ab
    long-to-int p1, p4

    .line 173
    invoke-virtual {p0, p1}, Lwi/j0;->t0(I)V

    .line 174
    .line 175
    .line 176
    invoke-static {p4, p5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 177
    .line 178
    .line 179
    move-result-object p1

    .line 180
    const-string p2, "progress"

    .line 181
    .line 182
    invoke-static {p2, p1}, Lef/b;->C(Ljava/lang/String;Ljava/lang/Object;)V

    .line 183
    .line 184
    .line 185
    return-void

    .line 186
    :cond_b9
    :goto_b9
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 187
    .line 188
    .line 189
    move-result-object v8

    .line 190
    move-object v3, p0

    .line 191
    move-wide v4, p1

    .line 192
    move v6, p3

    .line 193
    invoke-virtual/range {v3 .. v8}, Lwi/j0;->U(JILjava/lang/Object;Ljava/lang/Integer;)V

    .line 194
    .line 195
    .line 196
    :cond_c3
    :goto_c3
    return-void
.end method
