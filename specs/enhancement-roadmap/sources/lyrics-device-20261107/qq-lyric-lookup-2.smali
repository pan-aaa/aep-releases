.method public static h(Lcom/tencent/qqmusiccar/third/api/apiImpl/OpenApiMethodsImpl;Ljava/lang/String;Lcom/tencent/qqmusic/third/api/contract/IQQMusicApiCallback;)V
    .registers 11
    .param p0    # Lcom/tencent/qqmusiccar/third/api/apiImpl/OpenApiMethodsImpl;
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param
    .param p1    # Ljava/lang/String;
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param
    .param p2    # Lcom/tencent/qqmusic/third/api/contract/IQQMusicApiCallback;
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param

    .line 1
    const/4 v0, 0x0

    .line 2
    const/4 v1, 0x1

    .line 3
    sget-object v2, Lcom/tencent/qqmusic/sword/SwordSwitches;->switches1:[B

    .line 4
    .line 5
    if-eqz v2, :cond_25

    .line 6
    .line 7
    const/16 v3, 0x27d

    .line 8
    .line 9
    aget-byte v2, v2, v3

    .line 10
    .line 11
    shr-int/lit8 v2, v2, 0x5

    .line 12
    .line 13
    and-int/2addr v2, v1

    .line 14
    if-lez v2, :cond_25

    .line 15
    .line 16
    const/4 v2, 0x3

    .line 17
    new-array v2, v2, [Ljava/lang/Object;

    .line 18
    .line 19
    aput-object p0, v2, v0

    .line 20
    .line 21
    aput-object p1, v2, v1

    .line 22
    .line 23
    const/4 v1, 0x2

    .line 24
    aput-object p2, v2, v1

    .line 25
    .line 26
    const/4 v1, 0x0

    .line 27
    const/16 v3, 0x13ee

    .line 28
    .line 29
    invoke-static {v2, v1, v3}, Lcom/tencent/qqmusic/sword/SwordProxy;->proxyMoreArgs([Ljava/lang/Object;Ljava/lang/Object;I)Lcom/tencent/qqmusic/sword/SwordProxyResult;

    .line 30
    .line 31
    .line 32
    move-result-object v1

    .line 33
    iget-boolean v1, v1, Lcom/tencent/qqmusic/sword/SwordProxyResult;->isSupported:Z

    .line 34
    .line 35
    if-eqz v1, :cond_25

    .line 36
    .line 37
    return-void

    .line 38
    :cond_25
    const-string v1, "id"

    .line 39
    .line 40
    invoke-static {p1, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 41
    .line 42
    .line 43
    const-string v1, "callback"

    .line 44
    .line 45
    invoke-static {p2, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 46
    .line 47
    .line 48
    :try_start_2f
    const-string v1, "|"

    .line 49
    .line 50
    filled-new-array {v1}, [Ljava/lang/String;

    .line 51
    .line 52
    .line 53
    move-result-object v3

    .line 54
    const/4 v6, 0x6

    .line 55
    const/4 v7, 0x0

    .line 56
    const/4 v4, 0x0

    .line 57
    const/4 v5, 0x0

    .line 58
    move-object v2, p1

    .line 59
    invoke-static/range {v2 .. v7}, Lkotlin/text/StringsKt;->split$default(Ljava/lang/CharSequence;[Ljava/lang/String;ZIILjava/lang/Object;)Ljava/util/List;

    .line 60
    .line 61
    .line 62
    move-result-object v1

    .line 63
    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 64
    .line 65
    .line 66
    move-result-object v0

    .line 67
    check-cast v0, Ljava/lang/String;

    .line 68
    .line 69
    invoke-static {v0}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    .line 70
    .line 71
    .line 72
    move-result-wide v0
    :try_end_48
    .catch Ljava/lang/Exception; {:try_start_2f .. :try_end_48} :catch_4c

    .line 73
    invoke-interface {p0, v0, v1, p2}, Lcom/tencent/qqmusiccar/third/api/apiImpl/OpenApiMethodsImpl;->getLyric(JLcom/tencent/qqmusic/third/api/contract/IQQMusicApiCallback;)V

    .line 74
    .line 75
    .line 76
    return-void

    .line 77
    :catch_4c
    new-instance p0, Ljava/lang/StringBuilder;

    .line 78
    .line 79
    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    .line 80
    .line 81
    .line 82
    const-string v0, "id\u683c\u5f0f\u4e0d\u6b63\u786e, id="

    .line 83
    .line 84
    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 85
    .line 86
    .line 87
    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 88
    .line 89
    .line 90
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 91
    .line 92
    .line 93
    move-result-object v3

    .line 94
    const/4 v5, 0x4

    .line 95
    const/4 v6, 0x0

    .line 96
    const/4 v2, 0x4

    .line 97
    const/4 v4, 0x0

    .line 98
    move-object v1, p2

    .line 99
    invoke-static/range {v1 .. v6}, Lcom/tencent/qqmusiccar/third/api/QQMusicApiCallbackUtilKt;->d(Lcom/tencent/qqmusic/third/api/contract/IQQMusicApiCallback;ILjava/lang/String;Lkotlin/jvm/functions/Function1;ILjava/lang/Object;)V

    .line 100
    .line 101
    .line 102
    return-void
.end method
