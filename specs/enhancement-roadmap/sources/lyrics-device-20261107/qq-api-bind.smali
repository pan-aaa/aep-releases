.method public onBind(Landroid/content/Intent;)Landroid/os/IBinder;
    .registers 4
    .param p1    # Landroid/content/Intent;
        .annotation build Lorg/jetbrains/annotations/Nullable;
        .end annotation
    .end param
    .annotation build Lorg/jetbrains/annotations/NotNull;
    .end annotation

    .line 1
    sget-object v0, Lcom/tencent/qqmusic/sword/SwordSwitches;->switches1:[B

    .line 2
    .line 3
    if-eqz v0, :cond_1b

    .line 4
    .line 5
    const/16 v1, 0x288

    .line 6
    .line 7
    aget-byte v0, v0, v1

    .line 8
    .line 9
    and-int/lit8 v0, v0, 0x1

    .line 10
    .line 11
    if-lez v0, :cond_1b

    .line 12
    .line 13
    const/16 v0, 0x1441

    .line 14
    .line 15
    invoke-static {p1, p0, v0}, Lcom/tencent/qqmusic/sword/SwordProxy;->proxyOneArg(Ljava/lang/Object;Ljava/lang/Object;I)Lcom/tencent/qqmusic/sword/SwordProxyResult;

    .line 16
    .line 17
    .line 18
    move-result-object p1

    .line 19
    iget-boolean v0, p1, Lcom/tencent/qqmusic/sword/SwordProxyResult;->isSupported:Z

    .line 20
    .line 21
    if-eqz v0, :cond_1b

    .line 22
    .line 23
    iget-object p1, p1, Lcom/tencent/qqmusic/sword/SwordProxyResult;->result:Ljava/lang/Object;

    .line 24
    .line 25
    check-cast p1, Landroid/os/IBinder;

    .line 26
    .line 27
    return-object p1

    .line 28
    :cond_1b
    iget-object p1, p0, Lcom/tencent/qqmusiccar/third/api/QQMusicApiService;->d:Ljava/lang/String;

    .line 29
    .line 30
    const-string v0, "QQMusicApiService onBind."

    .line 31
    .line 32
    invoke-static {p1, v0}, Lcom/tencent/qqmusic/innovation/common/logging/MLog;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 33
    .line 34
    .line 35
    iget-object p1, p0, Lcom/tencent/qqmusiccar/third/api/QQMusicApiService;->e:Lcom/tencent/qqmusiccar/third/api/QQMusicApiImpl;

    .line 36
    .line 37
    return-object p1
.end method
