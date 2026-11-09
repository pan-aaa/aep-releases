.method public synthetic lambda$onMediaServiceConnected$2$MediaStatusManager()V
    .locals 6

    const-string v0, "MediaStatusManager"

    .line 394
    :try_start_0
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/MediaManager;->getInstance()Lcom/hozonauto/netahome/dockcard/media/MediaManager;

    move-result-object v1

    invoke-virtual {v1}, Lcom/hozonauto/netahome/dockcard/media/MediaManager;->getCurrentMode()I

    move-result v1

    iput v1, p0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->mCurrentPlaySource:I

    .line 395
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onMediaServiceConnected mCurrentPlaySource="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->mCurrentPlaySource:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/hozonauto/commonbase/utils/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 396
    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->mIMediaSourceCommonCMDAidlInterface:Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDAidlInterface;

    iget v2, p0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->mCurrentPlaySource:I

    invoke-static {v2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->oem(I)Z
    move-result v4
    if-eqz v4, :sources_skip_reconnect_select
    invoke-interface {v1, v2}, Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDAidlInterface;->setMediaSource(I)V
    :sources_skip_reconnect_select

    const/4 v1, 0x0

    .line 398
    iput v1, p0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->mBtConnectState:I

    .line 399
    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->mIMediaSourceCommonCMDAidlInterface:Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDAidlInterface;

    const/4 v3, 0x1

    invoke-interface {v2, v3, v1}, Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDAidlInterface;->getMediaSourceState(II)I

    move-result v2

    const/16 v4, 0x14

    if-eq v2, v4, :cond_0

    .line 401
    iput v3, p0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->mBtConnectState:I

    .line 403
    :cond_0
    sget-object v3, Lcom/hozonauto/netahome/dockcard/media/-$$Lambda$MediaStatusManager$gEaox2g3GXvbOy0Uq1FOsHJUxFY;->INSTANCE:Lcom/hozonauto/netahome/dockcard/media/-$$Lambda$MediaStatusManager$gEaox2g3GXvbOy0Uq1FOsHJUxFY;

    invoke-static {v3}, Lcom/hozonauto/commonbase/utils/ThreadUtils;->runOnMainThread(Ljava/lang/Runnable;)V

    .line 405
    iget-object v3, p0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->mIMediaSourceCommonCMDAidlInterface:Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDAidlInterface;

    const/4 v4, 0x2

    invoke-interface {v3, v4, v1}, Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDAidlInterface;->getMediaSourceState(II)I

    move-result v3

    const/4 v4, -0x1

    if-eq v3, v4, :cond_1

    .line 407
    iput v3, p0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->mUsbConnectState:I

    .line 408
    sget-object v4, Lcom/hozonauto/netahome/dockcard/media/-$$Lambda$MediaStatusManager$fuqRp6TwVdyBQgfJKIJwAWmZo1o;->INSTANCE:Lcom/hozonauto/netahome/dockcard/media/-$$Lambda$MediaStatusManager$fuqRp6TwVdyBQgfJKIJwAWmZo1o;

    invoke-static {v4}, Lcom/hozonauto/commonbase/utils/ThreadUtils;->runOnMainThread(Ljava/lang/Runnable;)V

    .line 410
    :cond_1
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "onMediaServiceConnected btState="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", usbState="

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Lcom/hozonauto/commonbase/utils/LogUtils;->i(Ljava/lang/String;Ljava/lang/String;)V

    const/16 v2, 0xe

    if-ne v3, v2, :cond_2

    .line 413
    invoke-direct {p0}, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->syncUsbRepeatMode()V

    .line 416
    :cond_2
    invoke-direct {p0}, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->syncQQRepeatMode()V

    .line 417
    invoke-direct {p0}, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->syncNetEaseRepeatMode()V

    .line 419
    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->mIMediaSourceCommonCMDAidlInterface:Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDAidlInterface;

    iget v3, p0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->mCurrentPlaySource:I

    invoke-static {v3}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->oem(I)Z
    move-result v4
    if-eqz v4, :sources_skip_reconnect_info
    invoke-interface {v2, v1, v3}, Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDAidlInterface;->getMediaInfo(II)Lof/mediaserver/hz/HzMediaInfo;

    move-result-object v1

    .line 420
    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->mIAudioSourceCallback:Lof/mediaserver/hz/IAudioSourceInfoCallbackInterface;

    invoke-interface {v2, v1}, Lof/mediaserver/hz/IAudioSourceInfoCallbackInterface;->onMediaInfoChanged(Lof/mediaserver/hz/HzMediaInfo;)V
    :sources_skip_reconnect_info
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v1

    .line 422
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "onMediaServiceConnectedException"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/hozonauto/commonbase/utils/LogUtils;->e(Ljava/lang/String;Ljava/lang/String;)V

    :goto_0
    return-void
.end method
