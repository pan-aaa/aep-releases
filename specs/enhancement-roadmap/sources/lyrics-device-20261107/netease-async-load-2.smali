.method public c(Ljava/lang/String;Lcom/netease/cloudmusic/player/lyric/bean/LyricInfo;)V
    .registers 10

    .line 1
    const-string v0, "musicId"

    .line 2
    .line 3
    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 4
    .line 5
    .line 6
    sget-object v0, Lve/i;->a:Lve/i;

    .line 7
    .line 8
    sget-object v1, Lvc/j;->b:Ljava/lang/String;

    .line 9
    .line 10
    const/4 v2, 0x0

    .line 11
    if-eqz p2, :cond_15

    .line 12
    .line 13
    invoke-virtual {p2}, Lcom/netease/cloudmusic/player/lyric/bean/LyricInfo;->getNoLyric()Z

    .line 14
    .line 15
    .line 16
    move-result v3

    .line 17
    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    .line 18
    .line 19
    .line 20
    move-result-object v3

    .line 21
    goto :goto_16

    .line 22
    :cond_15
    move-object v3, v2

    .line 23
    :goto_16
    new-instance v4, Ljava/lang/StringBuilder;

    .line 24
    .line 25
    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    .line 26
    .line 27
    .line 28
    const-string v5, "onLrcLoaded "

    .line 29
    .line 30
    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 31
    .line 32
    .line 33
    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 34
    .line 35
    .line 36
    const-string v5, ",noLyric = "

    .line 37
    .line 38
    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 39
    .line 40
    .line 41
    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 42
    .line 43
    .line 44
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 45
    .line 46
    .line 47
    move-result-object v3

    .line 48
    invoke-virtual {v0, v1, v3}, Lve/i;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 49
    .line 50
    .line 51
    sget-object v1, Lvc/j;->j:Ljava/lang/String;

    .line 52
    .line 53
    invoke-static {p1, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 54
    .line 55
    .line 56
    move-result v1

    .line 57
    if-nez v1, :cond_58

    .line 58
    .line 59
    sget-object p1, Lvc/j;->b:Ljava/lang/String;

    .line 60
    .line 61
    sget-object p2, Lvc/j;->j:Ljava/lang/String;

    .line 62
    .line 63
    new-instance v1, Ljava/lang/StringBuilder;

    .line 64
    .line 65
    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 66
    .line 67
    .line 68
    const-string v2, "musicId changed (current="

    .line 69
    .line 70
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 71
    .line 72
    .line 73
    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 74
    .line 75
    .line 76
    const-string p2, "), ignore callback"

    .line 77
    .line 78
    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 79
    .line 80
    .line 81
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 82
    .line 83
    .line 84
    move-result-object p2

    .line 85
    invoke-virtual {v0, p1, p2}, Lve/i;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 86
    .line 87
    .line 88
    return-void

    .line 89
    :cond_58
    new-instance v0, Ljava/util/ArrayList;

    .line 90
    .line 91
    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 92
    .line 93
    .line 94
    const/4 v1, 0x1

    .line 95
    const/4 v3, 0x0

    .line 96
    if-eqz p2, :cond_69

    .line 97
    .line 98
    invoke-virtual {p2}, Lcom/netease/cloudmusic/player/lyric/bean/LyricInfo;->getNoLyric()Z

    .line 99
    .line 100
    .line 101
    move-result v4

    .line 102
    if-nez v4, :cond_69

    .line 103
    .line 104
    const/4 v4, 0x1

    .line 105
    goto :goto_6a

    .line 106
    :cond_69
    const/4 v4, 0x0

    .line 107
    :goto_6a
    if-eqz v4, :cond_c5

    .line 108
    .line 109
    invoke-virtual {p2}, Lcom/netease/cloudmusic/player/lyric/bean/LyricInfo;->getLyric()Ljava/lang/String;

    .line 110
    .line 111
    .line 112
    move-result-object v4

    .line 113
    if-eqz v4, :cond_7c

    .line 114
    .line 115
    sget-object v5, Lvc/j;->a:Lvc/j;

    .line 116
    .line 117
    new-instance v6, Lvc/j$h;

    .line 118
    .line 119
    invoke-direct {v6, p1, v4}, Lvc/j$h;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 120
    .line 121
    .line 122
    invoke-direct {v5, v6}, Lvc/j;->p(Lkotlin/jvm/functions/Function0;)V

    .line 123
    .line 124
    .line 125
    :cond_7c
    sget-object v4, Lui/a;->a:Lui/a;

    .line 126
    .line 127
    invoke-virtual {p2}, Lcom/netease/cloudmusic/player/lyric/bean/LyricInfo;->getLyric()Ljava/lang/String;

    .line 128
    .line 129
    .line 130
    move-result-object p2

    .line 131
    invoke-virtual {v4, p2}, Lui/a;->f(Ljava/lang/String;)Ljava/util/List;

    .line 132
    .line 133
    .line 134
    move-result-object p2

    .line 135
    if-eqz p2, :cond_a9

    .line 136
    .line 137
    new-instance v2, Ljava/util/ArrayList;

    .line 138
    .line 139
    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 140
    .line 141
    .line 142
    invoke-interface {p2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    .line 143
    .line 144
    .line 145
    move-result-object p2

    .line 146
    :cond_91
    :goto_91
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    .line 147
    .line 148
    .line 149
    move-result v4

    .line 150
    if-eqz v4, :cond_a9

    .line 151
    .line 152
    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 153
    .line 154
    .line 155
    move-result-object v4

    .line 156
    check-cast v4, Ljava/lang/String;

    .line 157
    .line 158
    sget-object v5, Lui/b;->a:Lui/b;

    .line 159
    .line 160
    invoke-virtual {v5, v4}, Lui/b;->b(Ljava/lang/String;)Lcom/netease/cloudmusic/player/lyric/bean/LyricLine;

    .line 161
    .line 162
    .line 163
    move-result-object v4

    .line 164
    if-eqz v4, :cond_91

    .line 165
    .line 166
    invoke-interface {v2, v4}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    .line 167
    .line 168
    .line 169
    goto :goto_91

    .line 170
    :cond_a9
    if-eqz v2, :cond_b3

    .line 171
    .line 172
    invoke-interface {v2}, Ljava/util/Collection;->isEmpty()Z

    .line 173
    .line 174
    .line 175
    move-result p2

    .line 176
    xor-int/2addr p2, v1

    .line 177
    if-ne p2, v1, :cond_b3

    .line 178
    .line 179
    goto :goto_b4

    .line 180
    :cond_b3
    const/4 v1, 0x0

    .line 181
    :goto_b4
    if-eqz v1, :cond_bd

    .line 182
    .line 183
    invoke-static {v2}, Lkotlin/collections/CollectionsKt;->toList(Ljava/lang/Iterable;)Ljava/util/List;

    .line 184
    .line 185
    .line 186
    move-result-object p2

    .line 187
    invoke-interface {v0, p2}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 188
    .line 189
    .line 190
    :cond_bd
    new-instance p2, Lvc/j$a;

    .line 191
    .line 192
    invoke-direct {p2, p1, v0, v3}, Lvc/j$a;-><init>(Ljava/lang/String;Ljava/util/List;I)V

    .line 193
    .line 194
    .line 195
    sput-object p2, Lvc/j;->e:Lvc/j$a;

    .line 196
    .line 197
    goto :goto_cd

    .line 198
    :cond_c5
    new-instance p2, Lvc/j$i;

    .line 199
    .line 200
    invoke-direct {p2, p1}, Lvc/j$i;-><init>(Ljava/lang/String;)V

    .line 201
    .line 202
    .line 203
    invoke-direct {p0, p2}, Lvc/j;->p(Lkotlin/jvm/functions/Function0;)V

    .line 204
    .line 205
    .line 206
    :goto_cd
    sput-boolean v3, Lvc/j;->k:Z

    .line 207
    .line 208
    return-void
.end method
