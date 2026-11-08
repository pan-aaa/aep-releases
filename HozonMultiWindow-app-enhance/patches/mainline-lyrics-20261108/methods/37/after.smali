.method public synthetic lambda$controlMediaPosition$14$MediaStatusManager(II)V
    .locals 4

    .line 806
    invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->oem(I)Z
    move-result v0
    if-nez v0, :sources_oem_only
    return-void
    :sources_oem_only
    :try_start_0
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->mIMediaSourceCommonCMDAidlInterface:Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDAidlInterface;

    if-eqz v0, :cond_0

    .line 807
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->mIMediaSourceCommonCMDAidlInterface:Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDAidlInterface;

    const/4 v1, 0x0

    int-to-long v2, p2

    invoke-interface {v0, v1, p1, v2, v3}, Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDAidlInterface;->skipToPosition(IIJ)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 810
    invoke-virtual {p1}, Landroid/os/RemoteException;->printStackTrace()V

    :cond_0
    :goto_0
    return-void
.end method