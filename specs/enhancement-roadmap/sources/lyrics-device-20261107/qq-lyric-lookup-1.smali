.method public static g(Lcom/tencent/qqmusiccar/third/api/apiImpl/OpenApiMethodsImpl;JLcom/tencent/qqmusic/third/api/contract/IQQMusicApiCallback;)V
    .registers 8
    .param p0    # Lcom/tencent/qqmusiccar/third/api/apiImpl/OpenApiMethodsImpl;
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param
    .param p3    # Lcom/tencent/qqmusic/third/api/contract/IQQMusicApiCallback;
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param

    .line 1
    const/4 v0, 0x1

    .line 2
    sget-object v1, Lcom/tencent/qqmusic/sword/SwordSwitches;->switches1:[B

    .line 3
    .line 4
    if-eqz v1, :cond_29

    .line 5
    .line 6
    const/16 v2, 0x27d

    .line 7
    .line 8
    aget-byte v1, v1, v2

    .line 9
    .line 10
    shr-int/lit8 v1, v1, 0x6

    .line 11
    .line 12
    and-int/2addr v1, v0

    .line 13
    if-lez v1, :cond_29

    .line 14
    .line 15
    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 16
    .line 17
    .line 18
    move-result-object v1

    .line 19
    const/4 v2, 0x3

    .line 20
    new-array v2, v2, [Ljava/lang/Object;

    .line 21
    .line 22
    const/4 v3, 0x0

    .line 23
    aput-object p0, v2, v3

    .line 24
    .line 25
    aput-object v1, v2, v0

    .line 26
    .line 27
    const/4 v0, 0x2

    .line 28
    aput-object p3, v2, v0

    .line 29
    .line 30
    const/4 v0, 0x0

    .line 31
    const/16 v1, 0x13ef

    .line 32
    .line 33
    invoke-static {v2, v0, v1}, Lcom/tencent/qqmusic/sword/SwordProxy;->proxyMoreArgs([Ljava/lang/Object;Ljava/lang/Object;I)Lcom/tencent/qqmusic/sword/SwordProxyResult;

    .line 34
    .line 35
    .line 36
    move-result-object v0

    .line 37
    iget-boolean v0, v0, Lcom/tencent/qqmusic/sword/SwordProxyResult;->isSupported:Z

    .line 38
    .line 39
    if-eqz v0, :cond_29

    .line 40
    .line 41
    return-void

    .line 42
    :cond_29
    const-string v0, "callback"

    .line 43
    .line 44
    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 45
    .line 46
    .line 47
    invoke-interface {p0, p3}, Lcom/tencent/qqmusiccar/third/api/apiImpl/DefaultApiMethodsImpl;->f(Lcom/tencent/qqmusic/third/api/contract/IQQMusicApiCallback;)Lkotlin/Unit;

    .line 48
    .line 49
    .line 50
    move-result-object p0

    .line 51
    if-nez p0, :cond_35

    .line 52
    .line 53
    return-void

    .line 54
    :cond_35
    sget-object p0, Lcom/tencent/qqmusiccar/third/api/apiImpl/ThirdApiDataSource;->a:Lcom/tencent/qqmusiccar/third/api/apiImpl/ThirdApiDataSource;

    .line 55
    .line 56
    new-instance v0, Lcom/tencent/qqmusiccar/third/api/apiImpl/OpenApiMethodsImpl$getLyric$1;

    .line 57
    .line 58
    invoke-direct {v0, p3}, Lcom/tencent/qqmusiccar/third/api/apiImpl/OpenApiMethodsImpl$getLyric$1;-><init>(Lcom/tencent/qqmusic/third/api/contract/IQQMusicApiCallback;)V

    .line 59
    .line 60
    .line 61
    invoke-virtual {p0, p1, p2, v0}, Lcom/tencent/qqmusiccar/third/api/apiImpl/ThirdApiDataSource;->e(JLcom/tencent/qqmusiccar/third/api/apiImpl/QMApiGetDataCallback;)V

    .line 62
    .line 63
    .line 64
    return-void
.end method
