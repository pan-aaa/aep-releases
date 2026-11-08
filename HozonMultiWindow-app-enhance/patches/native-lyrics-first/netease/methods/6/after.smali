.method public onCommand(Ljava/lang/String;Landroid/os/Bundle;Landroid/os/ResultReceiver;)V
    .registers 12

    invoke-static {p1, p2, p3}, Lcom/netamade/lyrics/NeteaseLyricBridge;->onCommand(Ljava/lang/String;Landroid/os/Bundle;Landroid/os/ResultReceiver;)V

    .line 1
    if-nez p1, :cond_3

    .line 2
    .line 3
    return-void

    .line 4
    :cond_3
    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    .line 5
    .line 6
    .line 7
    move-result p3

    .line 8
    const-string v0, "mediaSession"

    .line 9
    .line 10
    const-string v1, " ; uuid = "

    .line 11
    .line 12
    const-string v2, "uuid"

    .line 13
    .line 14
    const-string v3, "token"

    .line 15
    .line 16
    const-string v4, "logout"

    .line 17
    .line 18
    const/4 v5, 0x0

    .line 19
    sparse-switch p3, :sswitch_data_130

    .line 20
    .line 21
    .line 22
    goto/16 :goto_12f

    .line 23
    .line 24
    :sswitch_17
    const-string p3, "unbinding"

    .line 25
    .line 26
    invoke-virtual {p1, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 27
    .line 28
    .line 29
    move-result p1

    .line 30
    if-nez p1, :cond_21

    .line 31
    .line 32
    goto/16 :goto_12f

    .line 33
    .line 34
    :cond_21
    if-eqz p2, :cond_28

    .line 35
    .line 36
    invoke-virtual {p2, v3}, Landroid/os/BaseBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    .line 37
    .line 38
    .line 39
    move-result-object p1

    .line 40
    goto :goto_29

    .line 41
    :cond_28
    move-object p1, v5

    .line 42
    :goto_29
    if-eqz p2, :cond_30

    .line 43
    .line 44
    invoke-virtual {p2, v2}, Landroid/os/BaseBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    .line 45
    .line 46
    .line 47
    move-result-object p3

    .line 48
    goto :goto_31

    .line 49
    :cond_30
    move-object p3, v5

    .line 50
    :goto_31
    sget-object v2, Lve/i;->a:Lve/i;

    .line 51
    .line 52
    invoke-static {}, Lvc/g;->f()Ljava/lang/String;

    .line 53
    .line 54
    .line 55
    move-result-object v3

    .line 56
    new-instance v6, Ljava/lang/StringBuilder;

    .line 57
    .line 58
    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    .line 59
    .line 60
    .line 61
    const-string v7, "unbinding token = "

    .line 62
    .line 63
    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 64
    .line 65
    .line 66
    invoke-virtual {v6, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 67
    .line 68
    .line 69
    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 70
    .line 71
    .line 72
    invoke-virtual {v6, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 73
    .line 74
    .line 75
    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 76
    .line 77
    .line 78
    move-result-object p1

    .line 79
    invoke-virtual {v2, v3, p1}, Lve/i;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 80
    .line 81
    .line 82
    invoke-static {}, Lvc/g;->d()Landroid/support/v4/media/session/MediaSessionCompat;

    .line 83
    .line 84
    .line 85
    move-result-object p1

    .line 86
    if-nez p1, :cond_5b

    .line 87
    .line 88
    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    .line 89
    .line 90
    .line 91
    goto :goto_5c

    .line 92
    :cond_5b
    move-object v5, p1

    .line 93
    :goto_5c
    sget-object p1, Lvc/g;->a:Lvc/g;

    .line 94
    .line 95
    invoke-static {p1}, Lvc/g;->c(Lvc/g;)Lyc/p;

    .line 96
    .line 97
    .line 98
    move-result-object p1

    .line 99
    invoke-virtual {p1, v5, v4, p2}, Lyc/p;->b(Landroid/support/v4/media/session/MediaSessionCompat;Ljava/lang/String;Landroid/os/Bundle;)Li5/a;

    .line 100
    .line 101
    .line 102
    goto/16 :goto_12f

    .line 103
    .line 104
    :sswitch_67
    const-string p3, "lyrics_toggle"

    .line 105
    .line 106
    invoke-virtual {p1, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 107
    .line 108
    .line 109
    move-result p1

    .line 110
    if-nez p1, :cond_71

    .line 111
    .line 112
    goto/16 :goto_12f

    .line 113
    .line 114
    :cond_71
    if-eqz p2, :cond_12f

    .line 115
    .line 116
    const-string p1, "open"

    .line 117
    .line 118
    const/4 p3, 0x0

    .line 119
    invoke-virtual {p2, p1, p3}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;Z)Z

    .line 120
    .line 121
    .line 122
    goto/16 :goto_12f

    .line 123
    .line 124
    :sswitch_7b
    const-string p3, "login"

    .line 125
    .line 126
    invoke-virtual {p1, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 127
    .line 128
    .line 129
    move-result p1

    .line 130
    if-nez p1, :cond_85

    .line 131
    .line 132
    goto/16 :goto_12f

    .line 133
    .line 134
    :cond_85
    if-eqz p2, :cond_8c

    .line 135
    .line 136
    invoke-virtual {p2, v3}, Landroid/os/BaseBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    .line 137
    .line 138
    .line 139
    move-result-object p1

    .line 140
    goto :goto_8d

    .line 141
    :cond_8c
    move-object p1, v5

    .line 142
    :goto_8d
    if-eqz p2, :cond_94

    .line 143
    .line 144
    invoke-virtual {p2, v2}, Landroid/os/BaseBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    .line 145
    .line 146
    .line 147
    move-result-object v2

    .line 148
    goto :goto_95

    .line 149
    :cond_94
    move-object v2, v5

    .line 150
    :goto_95
    sget-object v3, Lve/i;->a:Lve/i;

    .line 151
    .line 152
    invoke-static {}, Lvc/g;->f()Ljava/lang/String;

    .line 153
    .line 154
    .line 155
    move-result-object v4

    .line 156
    new-instance v6, Ljava/lang/StringBuilder;

    .line 157
    .line 158
    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    .line 159
    .line 160
    .line 161
    const-string v7, "login token = "

    .line 162
    .line 163
    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 164
    .line 165
    .line 166
    invoke-virtual {v6, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 167
    .line 168
    .line 169
    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 170
    .line 171
    .line 172
    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 173
    .line 174
    .line 175
    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 176
    .line 177
    .line 178
    move-result-object p1

    .line 179
    invoke-virtual {v3, v4, p1}, Lve/i;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 180
    .line 181
    .line 182
    invoke-static {}, Lvc/g;->d()Landroid/support/v4/media/session/MediaSessionCompat;

    .line 183
    .line 184
    .line 185
    move-result-object p1

    .line 186
    if-nez p1, :cond_bf

    .line 187
    .line 188
    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    .line 189
    .line 190
    .line 191
    goto :goto_c0

    .line 192
    :cond_bf
    move-object v5, p1

    .line 193
    :goto_c0
    sget-object p1, Lvc/g;->a:Lvc/g;

    .line 194
    .line 195
    invoke-static {p1}, Lvc/g;->c(Lvc/g;)Lyc/p;

    .line 196
    .line 197
    .line 198
    move-result-object p1

    .line 199
    invoke-virtual {p1, v5, p3, p2}, Lyc/p;->b(Landroid/support/v4/media/session/MediaSessionCompat;Ljava/lang/String;Landroid/os/Bundle;)Li5/a;

    .line 200
    .line 201
    .line 202
    goto/16 :goto_12f

    .line 203
    .line 204
    :sswitch_cb
    const-string p3, "search"

    .line 205
    .line 206
    invoke-virtual {p1, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 207
    .line 208
    .line 209
    move-result p1

    .line 210
    if-nez p1, :cond_d4

    .line 211
    .line 212
    goto :goto_12f

    .line 213
    :cond_d4
    if-eqz p2, :cond_dc

    .line 214
    .line 215
    const-string p1, "keywords"

    .line 216
    .line 217
    invoke-virtual {p2, p1}, Landroid/os/BaseBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    .line 218
    .line 219
    .line 220
    move-result-object v5

    .line 221
    :cond_dc
    if-eqz v5, :cond_12f

    .line 222
    .line 223
    sget-object p1, Lvc/g;->a:Lvc/g;

    .line 224
    .line 225
    invoke-virtual {p1, v5}, Lvc/g;->q(Ljava/lang/String;)V

    .line 226
    .line 227
    .line 228
    goto :goto_12f

    .line 229
    :sswitch_e4
    invoke-virtual {p1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 230
    .line 231
    .line 232
    move-result p1

    .line 233
    if-nez p1, :cond_eb

    .line 234
    .line 235
    goto :goto_12f

    .line 236
    :cond_eb
    if-eqz p2, :cond_f2

    .line 237
    .line 238
    invoke-virtual {p2, v3}, Landroid/os/BaseBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    .line 239
    .line 240
    .line 241
    move-result-object p1

    .line 242
    goto :goto_f3

    .line 243
    :cond_f2
    move-object p1, v5

    .line 244
    :goto_f3
    if-eqz p2, :cond_fa

    .line 245
    .line 246
    invoke-virtual {p2, v2}, Landroid/os/BaseBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    .line 247
    .line 248
    .line 249
    move-result-object p3

    .line 250
    goto :goto_fb

    .line 251
    :cond_fa
    move-object p3, v5

    .line 252
    :goto_fb
    sget-object v2, Lve/i;->a:Lve/i;

    .line 253
    .line 254
    invoke-static {}, Lvc/g;->f()Ljava/lang/String;

    .line 255
    .line 256
    .line 257
    move-result-object v3

    .line 258
    new-instance v6, Ljava/lang/StringBuilder;

    .line 259
    .line 260
    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    .line 261
    .line 262
    .line 263
    const-string v7, "logout token = "

    .line 264
    .line 265
    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 266
    .line 267
    .line 268
    invoke-virtual {v6, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 269
    .line 270
    .line 271
    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 272
    .line 273
    .line 274
    invoke-virtual {v6, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 275
    .line 276
    .line 277
    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 278
    .line 279
    .line 280
    move-result-object p1

    .line 281
    invoke-virtual {v2, v3, p1}, Lve/i;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 282
    .line 283
    .line 284
    invoke-static {}, Lvc/g;->d()Landroid/support/v4/media/session/MediaSessionCompat;

    .line 285
    .line 286
    .line 287
    move-result-object p1

    .line 288
    if-nez p1, :cond_125

    .line 289
    .line 290
    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    .line 291
    .line 292
    .line 293
    goto :goto_126

    .line 294
    :cond_125
    move-object v5, p1

    .line 295
    :goto_126
    sget-object p1, Lvc/g;->a:Lvc/g;

    .line 296
    .line 297
    invoke-static {p1}, Lvc/g;->c(Lvc/g;)Lyc/p;

    .line 298
    .line 299
    .line 300
    move-result-object p1

    .line 301
    invoke-virtual {p1, v5, v4, p2}, Lyc/p;->b(Landroid/support/v4/media/session/MediaSessionCompat;Ljava/lang/String;Landroid/os/Bundle;)Li5/a;

    .line 302
    .line 303
    .line 304
    :cond_12f
    :goto_12f
    return-void

    .line 305
    :sswitch_data_130
    .sparse-switch
        -0x4167ea76 -> :sswitch_e4
        -0x36059a58 -> :sswitch_cb
        0x625ef69 -> :sswitch_7b
        0x3081b5ff -> :sswitch_67
        0x5f94b1cc -> :sswitch_17
    .end sparse-switch
.end method
