.method private final j()Z
    .registers 12

    .line 1
    sget-object v0, Lcom/tencent/qqmusic/sword/SwordSwitches;->switches1:[B

    .line 2
    .line 3
    if-eqz v0, :cond_22

    .line 4
    .line 5
    const/16 v1, 0x28a

    .line 6
    .line 7
    aget-byte v0, v0, v1

    .line 8
    .line 9
    shr-int/lit8 v0, v0, 0x4

    .line 10
    .line 11
    and-int/lit8 v0, v0, 0x1

    .line 12
    .line 13
    if-lez v0, :cond_22

    .line 14
    .line 15
    const/4 v0, 0x0

    .line 16
    const/16 v1, 0x1455

    .line 17
    .line 18
    invoke-static {v0, p0, v1}, Lcom/tencent/qqmusic/sword/SwordProxy;->proxyOneArg(Ljava/lang/Object;Ljava/lang/Object;I)Lcom/tencent/qqmusic/sword/SwordProxyResult;

    .line 19
    .line 20
    .line 21
    move-result-object v0

    .line 22
    iget-boolean v1, v0, Lcom/tencent/qqmusic/sword/SwordProxyResult;->isSupported:Z

    .line 23
    .line 24
    if-eqz v1, :cond_22

    .line 25
    .line 26
    iget-object v0, v0, Lcom/tencent/qqmusic/sword/SwordProxyResult;->result:Ljava/lang/Object;

    .line 27
    .line 28
    check-cast v0, Ljava/lang/Boolean;

    .line 29
    .line 30
    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    .line 31
    .line 32
    .line 33
    move-result v0

    .line 34
    return v0

    .line 35
    :cond_22
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    .line 36
    .line 37
    .line 38
    move-result v0

    .line 39
    invoke-static {}, Lcom/tencent/qqmusiccar/MusicApplication;->getContext()Landroid/content/Context;

    .line 40
    .line 41
    .line 42
    move-result-object v1

    .line 43
    invoke-virtual {v1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    .line 44
    .line 45
    .line 46
    move-result-object v1

    .line 47
    invoke-virtual {v1, v0}, Landroid/content/pm/PackageManager;->getPackagesForUid(I)[Ljava/lang/String;

    .line 48
    .line 49
    .line 50
    move-result-object v1

    .line 51
    const-string v2, "QQMusicApiImpl"

    .line 52
    .line 53
    if-nez v1, :cond_4c

    .line 54
    .line 55
    new-instance v1, Ljava/lang/StringBuilder;

    .line 56
    .line 57
    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 58
    .line 59
    .line 60
    const-string v3, "[checkPermission] null packageNames! callingUid: "

    .line 61
    .line 62
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 63
    .line 64
    .line 65
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 66
    .line 67
    .line 68
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 69
    .line 70
    .line 71
    move-result-object v0

    .line 72
    invoke-static {v2, v0}, Lcom/tencent/qqmusic/innovation/common/logging/MLog;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 73
    .line 74
    .line 75
    const/4 v0, 0x0

    .line 76
    return v0

    .line 77
    :cond_4c
    sget-object v3, Lcom/tencent/qqmusic/third/api/component/openid/OpenIDPermissionCache;->e:Lcom/tencent/qqmusic/third/api/component/openid/OpenIDPermissionCache$Companion;

    .line 78
    .line 79
    invoke-static {}, Lcom/tencent/qqmusiccar/MusicApplication;->getContext()Landroid/content/Context;

    .line 80
    .line 81
    .line 82
    move-result-object v4

    .line 83
    const-string v5, "getContext(...)"

    .line 84
    .line 85
    invoke-static {v4, v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 86
    .line 87
    .line 88
    invoke-virtual {v3, v4}, Lcom/tencent/qqmusic/third/api/component/SingletonHolder;->a(Ljava/lang/Object;)Ljava/lang/Object;

    .line 89
    .line 90
    .line 91
    move-result-object v3

    .line 92
    check-cast v3, Lcom/tencent/qqmusic/third/api/component/openid/OpenIDPermissionCache;

    .line 93
    .line 94
    invoke-virtual {v3, v1}, Lcom/tencent/qqmusic/third/api/component/openid/OpenIDPermissionCache;->b([Ljava/lang/String;)Z

    .line 95
    .line 96
    .line 97
    move-result v3

    .line 98
    iput-boolean v3, p0, Lcom/tencent/qqmusiccar/third/api/QQMusicApiImpl;->g:Z

    .line 99
    .line 100
    invoke-static {v1}, Lcom/tencent/qqmusiccar/openid/OpenIDAuthController;->h([Ljava/lang/String;)Z

    .line 101
    .line 102
    .line 103
    move-result v3

    .line 104
    iput-boolean v3, p0, Lcom/tencent/qqmusiccar/third/api/QQMusicApiImpl;->f:Z

    .line 105
    .line 106
    iget-boolean v4, p0, Lcom/tencent/qqmusiccar/third/api/QQMusicApiImpl;->g:Z

    .line 107
    .line 108
    array-length v5, v1

    .line 109
    new-instance v6, Ljava/lang/StringBuilder;

    .line 110
    .line 111
    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    .line 112
    .line 113
    .line 114
    const-string v7, "checkPermission mOpenQQMusicChecked : "

    .line 115
    .line 116
    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 117
    .line 118
    .line 119
    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    .line 120
    .line 121
    .line 122
    const-string v4, " , mPermissionChecked : "

    .line 123
    .line 124
    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 125
    .line 126
    .line 127
    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    .line 128
    .line 129
    .line 130
    const-string v3, ", mCallingUid: "

    .line 131
    .line 132
    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 133
    .line 134
    .line 135
    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 136
    .line 137
    .line 138
    const-string v0, ", packageNames size: "

    .line 139
    .line 140
    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 141
    .line 142
    .line 143
    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 144
    .line 145
    .line 146
    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 147
    .line 148
    .line 149
    move-result-object v0

    .line 150
    invoke-static {v2, v0}, Lcom/tencent/qqmusic/innovation/common/logging/MLog;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 151
    .line 152
    .line 153
    iget-boolean v0, p0, Lcom/tencent/qqmusiccar/third/api/QQMusicApiImpl;->f:Z

    .line 154
    .line 155
    if-nez v0, :cond_a9

    .line 156
    .line 157
    invoke-static {}, Lcom/tencent/qqmusiccar/third/api/ActiveAppManager;->a()Lcom/tencent/qqmusiccar/third/api/ActiveAppManager;

    .line 158
    .line 159
    .line 160
    move-result-object v0

    .line 161
    invoke-virtual {v0, v1}, Lcom/tencent/qqmusiccar/third/api/ActiveAppManager;->d([Ljava/lang/String;)Z

    .line 162
    .line 163
    .line 164
    move-result v0

    .line 165
    if-nez v0, :cond_a9

    .line 166
    .line 167
    invoke-static {v1}, Lcom/tencent/qqmusiccar/openid/OpenIDAuthController;->r([Ljava/lang/String;)V

    .line 168
    .line 169
    .line 170
    :cond_a9
    invoke-static {}, Lcom/tencent/qqmusicplayerprocess/service/QQPlayerPreferences;->e()Lcom/tencent/qqmusicplayerprocess/service/QQPlayerPreferences;

    .line 171
    .line 172
    .line 173
    move-result-object v0

    .line 174
    const/16 v9, 0x3f

    .line 175
    .line 176
    const/4 v10, 0x0

    .line 177
    const/4 v3, 0x0

    .line 178
    const/4 v4, 0x0

    .line 179
    const/4 v5, 0x0

    .line 180
    const/4 v6, 0x0

    .line 181
    const/4 v7, 0x0

    .line 182
    const/4 v8, 0x0

    .line 183
    move-object v2, v1

    .line 184
    invoke-static/range {v2 .. v10}, Lkotlin/collections/ArraysKt;->joinToString$default([Ljava/lang/Object;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;ILjava/lang/CharSequence;Lkotlin/jvm/functions/Function1;ILjava/lang/Object;)Ljava/lang/String;

    .line 185
    .line 186
    .line 187
    move-result-object v2

    .line 188
    invoke-virtual {v0, v2}, Lcom/tencent/qqmusicplayerprocess/service/QQPlayerPreferences;->s(Ljava/lang/String;)V

    .line 189
    .line 190
    .line 191
    invoke-static {}, Lcom/tencent/qqmusiccar/third/api/ActiveAppManager;->a()Lcom/tencent/qqmusiccar/third/api/ActiveAppManager;

    .line 192
    .line 193
    .line 194
    move-result-object v0

    .line 195
    move-object v2, v1

    .line 196
    invoke-static/range {v2 .. v10}, Lkotlin/collections/ArraysKt;->joinToString$default([Ljava/lang/Object;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;ILjava/lang/CharSequence;Lkotlin/jvm/functions/Function1;ILjava/lang/Object;)Ljava/lang/String;

    .line 197
    .line 198
    .line 199
    move-result-object v2

    .line 200
    invoke-virtual {v0, v2}, Lcom/tencent/qqmusiccar/third/api/ActiveAppManager;->f(Ljava/lang/String;)V

    .line 201
    .line 202
    .line 203
    invoke-static {}, Lcom/tencent/qqmusiccar/third/api/ActiveAppManager;->a()Lcom/tencent/qqmusiccar/third/api/ActiveAppManager;

    .line 204
    .line 205
    .line 206
    move-result-object v0

    .line 207
    invoke-virtual {v0, v1}, Lcom/tencent/qqmusiccar/third/api/ActiveAppManager;->g([Ljava/lang/String;)V

    .line 208
    .line 209
    .line 210
    iget-boolean v0, p0, Lcom/tencent/qqmusiccar/third/api/QQMusicApiImpl;->f:Z

    .line 211
    .line 212
    return v0
.end method
