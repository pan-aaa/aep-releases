.method public declared-synchronized onLyricListChanged(ILjava/util/List;)V
    .registers 6
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "index",
            "lyricList"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    monitor-enter p0

    .line 451
    :try_start_1
    invoke-static {}, Lof/mediaserver/hz/utils/CommUtils;->isMainUser()Z

    move-result v0
    :try_end_5
    .catchall {:try_start_1 .. :try_end_5} :catchall_9c

    if-nez v0, :cond_9

    .line 452
    monitor-exit p0

    return-void

    :cond_9
    :try_start_9
    const-string v0, "MediaService"

    .line 455
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onLyricListChanged index="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ", lyricList="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/16 v0, -0x64

    if-eq p1, v0, :cond_54

    if-eqz p2, :cond_4c

    .line 457
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v0

    if-nez v0, :cond_38

    goto :goto_4c

    :cond_38
    if-ltz p1, :cond_54

    .line 460
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v0

    if-ge p1, v0, :cond_54

    .line 461
    iget-object v0, p0, Lof/mediaserver/hz/service/MediaService$1;->this$0:Lof/mediaserver/hz/service/MediaService;

    invoke-interface {p2, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-static {v0, v1}, Lof/mediaserver/hz/service/MediaService;->access$700(Lof/mediaserver/hz/service/MediaService;Ljava/lang/String;)V

    goto :goto_54

    .line 458
    :cond_4c
    :goto_4c
    iget-object p1, p0, Lof/mediaserver/hz/service/MediaService$1;->this$0:Lof/mediaserver/hz/service/MediaService;

    const/4 p2, 0x0

    invoke-static {p1, p2}, Lof/mediaserver/hz/service/MediaService;->access$700(Lof/mediaserver/hz/service/MediaService;Ljava/lang/String;)V
    :try_end_52
    .catchall {:try_start_9 .. :try_end_52} :catchall_9c

    .line 459
    monitor-exit p0

    return-void

    .line 466
    :cond_54
    :goto_54
    :try_start_54
    iget-object v0, p0, Lof/mediaserver/hz/service/MediaService$1;->this$0:Lof/mediaserver/hz/service/MediaService;

    invoke-static {v0}, Lof/mediaserver/hz/service/MediaService;->access$100(Lof/mediaserver/hz/service/MediaService;)Landroid/os/RemoteCallbackList;

    move-result-object v0

    invoke-virtual {v0}, Landroid/os/RemoteCallbackList;->beginBroadcast()I

    move-result v0

    const/4 v1, 0x0

    :goto_5f
    if-ge v1, v0, :cond_75

    .line 468
    iget-object v2, p0, Lof/mediaserver/hz/service/MediaService$1;->this$0:Lof/mediaserver/hz/service/MediaService;

    invoke-static {v2}, Lof/mediaserver/hz/service/MediaService;->access$100(Lof/mediaserver/hz/service/MediaService;)Landroid/os/RemoteCallbackList;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/os/RemoteCallbackList;->getBroadcastItem(I)Landroid/os/IInterface;

    move-result-object v2

    check-cast v2, Lof/mediaserver/hz/IAudioSourceInfoCallbackInterface;

    if-eqz v2, :cond_72

    .line 470
    invoke-interface {v2, p1, p2}, Lof/mediaserver/hz/IAudioSourceInfoCallbackInterface;->onLyricChanged(ILjava/util/List;)V
    :try_end_72
    .catch Ljava/lang/Exception; {:try_start_54 .. :try_end_72} :catch_81
    .catchall {:try_start_54 .. :try_end_72} :catchall_7f

    :cond_72
    add-int/lit8 v1, v1, 0x1

    goto :goto_5f

    .line 476
    :cond_75
    :try_start_75
    iget-object p1, p0, Lof/mediaserver/hz/service/MediaService$1;->this$0:Lof/mediaserver/hz/service/MediaService;

    invoke-static {p1}, Lof/mediaserver/hz/service/MediaService;->access$100(Lof/mediaserver/hz/service/MediaService;)Landroid/os/RemoteCallbackList;

    move-result-object p1

    :goto_7b
    invoke-virtual {p1}, Landroid/os/RemoteCallbackList;->finishBroadcast()V
    :try_end_7e
    .catchall {:try_start_75 .. :try_end_7e} :catchall_9c

    goto :goto_90

    :catchall_7f
    move-exception p1

    goto :goto_92

    :catch_81
    move-exception p1

    :try_start_82
    const-string p2, "MediaService"

    const-string v0, "updateLyricListException"

    .line 474
    invoke-static {p2, v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_89
    .catchall {:try_start_82 .. :try_end_89} :catchall_7f

    .line 476
    :try_start_89
    iget-object p1, p0, Lof/mediaserver/hz/service/MediaService$1;->this$0:Lof/mediaserver/hz/service/MediaService;

    invoke-static {p1}, Lof/mediaserver/hz/service/MediaService;->access$100(Lof/mediaserver/hz/service/MediaService;)Landroid/os/RemoteCallbackList;

    move-result-object p1
    :try_end_8f
    .catchall {:try_start_89 .. :try_end_8f} :catchall_9c

    goto :goto_7b

    .line 478
    :goto_90
    monitor-exit p0

    return-void

    .line 476
    :goto_92
    :try_start_92
    iget-object p2, p0, Lof/mediaserver/hz/service/MediaService$1;->this$0:Lof/mediaserver/hz/service/MediaService;

    invoke-static {p2}, Lof/mediaserver/hz/service/MediaService;->access$100(Lof/mediaserver/hz/service/MediaService;)Landroid/os/RemoteCallbackList;

    move-result-object p2

    invoke-virtual {p2}, Landroid/os/RemoteCallbackList;->finishBroadcast()V

    .line 477
    throw p1
    :try_end_9c
    .catchall {:try_start_92 .. :try_end_9c} :catchall_9c

    :catchall_9c
    move-exception p1

    monitor-exit p0

    throw p1
.end method
