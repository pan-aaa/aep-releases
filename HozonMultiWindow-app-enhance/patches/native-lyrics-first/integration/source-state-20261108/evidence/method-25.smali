.method public final V(Lcom/netease/cloudmusic/player/PlayState;)V
    .registers 8

    .line 1
    invoke-virtual {p0}, Lwi/j0;->O()Ljava/lang/String;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    const-string v1, "notifyPlayStateChanged curAudioInfo = "

    .line 6
    .line 7
    invoke-static {v1}, Lwi/x0;->a(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 8
    .line 9
    .line 10
    move-result-object v1

    .line 11
    iget-object v2, p0, Lwi/j0;->c:Lcom/netease/cloudmusic/player/IAudioInfo;

    .line 12
    .line 13
    const/4 v3, 0x0

    .line 14
    if-eqz v2, :cond_14

    .line 15
    .line 16
    invoke-interface {v2}, Lcom/netease/cloudmusic/player/IAudioInfo;->getAudioId()Ljava/lang/String;

    .line 17
    .line 18
    .line 19
    move-result-object v2

    .line 20
    goto :goto_15

    .line 21
    :cond_14
    move-object v2, v3

    .line 22
    :goto_15
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 23
    .line 24
    .line 25
    const/16 v2, 0x5b

    .line 26
    .line 27
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 28
    .line 29
    .line 30
    iget-object v2, p0, Lwi/j0;->c:Lcom/netease/cloudmusic/player/IAudioInfo;

    .line 31
    .line 32
    if-eqz v2, :cond_26

    .line 33
    .line 34
    invoke-interface {v2}, Lcom/netease/cloudmusic/player/IAudioInfo;->getAudioName()Ljava/lang/String;

    .line 35
    .line 36
    .line 37
    move-result-object v2

    .line 38
    goto :goto_27

    .line 39
    :cond_26
    move-object v2, v3

    .line 40
    :goto_27
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 41
    .line 42
    .line 43
    const-string v2, "], br= "

    .line 44
    .line 45
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 46
    .line 47
    .line 48
    iget-object v2, p0, Lwi/j0;->c:Lcom/netease/cloudmusic/player/IAudioInfo;

    .line 49
    .line 50
    if-eqz v2, :cond_3c

    .line 51
    .line 52
    invoke-interface {v2}, Lcom/netease/cloudmusic/player/IAudioInfo;->getAudioBitrate()J

    .line 53
    .line 54
    .line 55
    move-result-wide v4

    .line 56
    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 57
    .line 58
    .line 59
    move-result-object v2

    .line 60
    goto :goto_3d

    .line 61
    :cond_3c
    move-object v2, v3

    .line 62
    :goto_3d
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 63
    .line 64
    .line 65
    const-string v2, ", id.HashCode="

    .line 66
    .line 67
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 68
    .line 69
    .line 70
    iget-object v2, p0, Lwi/j0;->c:Lcom/netease/cloudmusic/player/IAudioInfo;

    .line 71
    .line 72
    if-eqz v2, :cond_58

    .line 73
    .line 74
    invoke-interface {v2}, Lcom/netease/cloudmusic/player/IAudioInfo;->getAudioId()Ljava/lang/String;

    .line 75
    .line 76
    .line 77
    move-result-object v2

    .line 78
    if-eqz v2, :cond_58

    .line 79
    .line 80
    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    .line 81
    .line 82
    .line 83
    move-result v2

    .line 84
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 85
    .line 86
    .line 87
    move-result-object v2

    .line 88
    goto :goto_5a

    .line 89
    :cond_58
    const-string v2, ""

    .line 90
    .line 91
    :goto_5a
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 92
    .line 93
    .line 94
    const-string v2, " playState = "

    .line 95
    .line 96
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 97
    .line 98
    .line 99
    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 100
    .line 101
    .line 102
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 103
    .line 104
    .line 105
    move-result-object v1

    .line 106
    const/4 v2, 0x4

    .line 107
    invoke-static {v0, v1, v3, v2, v3}, Lcom/netease/cloudmusic/player/utils/PlayerLogUtils;->i$default(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;ILjava/lang/Object;)V

    .line 108
    .line 109
    .line 110
    iget-object v0, p0, Lwi/j0;->c:Lcom/netease/cloudmusic/player/IAudioInfo;

    .line 111
    .line 112
    if-eqz v0, :cond_75

    .line 113
    .line 114
    invoke-interface {v0}, Lcom/netease/cloudmusic/player/IAudioInfo;->snapshot()Lcom/netease/cloudmusic/player/IAudioInfo;

    .line 115
    .line 116
    .line 117
    move-result-object v3

    .line 118
    :cond_75
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    .line 119
    .line 120
    .line 121
    move-result-object v0

    .line 122
    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    .line 123
    .line 124
    .line 125
    move-result-object v1

    .line 126
    if-ne v0, v1, :cond_98

    .line 127
    .line 128
    iget-object v0, p0, Lwi/j0;->f:Ljava/util/List;

    .line 129
    .line 130
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    .line 131
    .line 132
    .line 133
    move-result-object v0

    .line 134
    :goto_85
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    .line 135
    .line 136
    .line 137
    move-result v1

    .line 138
    if-eqz v1, :cond_b5

    .line 139
    .line 140
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 141
    .line 142
    .line 143
    move-result-object v1

    .line 144
    check-cast v1, Lcom/netease/cloudmusic/player/StateObserver;

    .line 145
    .line 146
    invoke-interface {v1, p1}, Lcom/netease/cloudmusic/player/StateObserver;->onPlayStateChanged(Lcom/netease/cloudmusic/player/PlayState;)V

    .line 147
    .line 148
    .line 149
    invoke-interface {v1, p1, v3}, Lcom/netease/cloudmusic/player/StateObserver;->onPlayStateChangedWithAudioInfo(Lcom/netease/cloudmusic/player/PlayState;Lcom/netease/cloudmusic/player/IAudioInfo;)V

    .line 150
    .line 151
    .line 152
    goto :goto_85

    .line 153
    :cond_98
    iget-object v0, p0, Lwi/j0;->f:Ljava/util/List;

    .line 154
    .line 155
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    .line 156
    .line 157
    .line 158
    move-result-object v0

    .line 159
    :goto_9e
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    .line 160
    .line 161
    .line 162
    move-result v1

    .line 163
    if-eqz v1, :cond_b5

    .line 164
    .line 165
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 166
    .line 167
    .line 168
    move-result-object v1

    .line 169
    check-cast v1, Lcom/netease/cloudmusic/player/StateObserver;

    .line 170
    .line 171
    iget-object v2, p0, Lwi/j0;->k:Landroid/os/Handler;

    .line 172
    .line 173
    new-instance v4, Lwi/d0;

    .line 174
    .line 175
    invoke-direct {v4, v1, p1, v3}, Lwi/d0;-><init>(Lcom/netease/cloudmusic/player/StateObserver;Lcom/netease/cloudmusic/player/PlayState;Lcom/netease/cloudmusic/player/IAudioInfo;)V

    .line 176
    .line 177
    .line 178
    invoke-virtual {v2, v4}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 179
    .line 180
    .line 181
    goto :goto_9e

    .line 182
    :cond_b5
    return-void
.end method
