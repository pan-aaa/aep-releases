.method public updateCurCard(I)V
    .locals 2

    .line 714
    invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->oem(I)Z
    move-result v0
    if-nez v0, :sources_oem_only
    return-void
    :sources_oem_only
    iput p1, p0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->mCurrentPlaySource:I

    .line 715
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "updateCurCard setMediaSource="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "MediaStatusManager"

    invoke-static {v1, v0}, Lcom/hozonauto/commonbase/utils/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 716
    new-instance v0, Lcom/hozonauto/netahome/dockcard/media/-$$Lambda$MediaStatusManager$sJVvaz6CDGgJJHrP0UL7u7KMNUU;

    invoke-direct {v0, p0, p1}, Lcom/hozonauto/netahome/dockcard/media/-$$Lambda$MediaStatusManager$sJVvaz6CDGgJJHrP0UL7u7KMNUU;-><init>(Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;I)V

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->guardCurrent(Ljava/lang/Runnable;)Ljava/lang/Runnable;
    move-result-object v0
    invoke-direct {p0, v0}, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->runOnThread(Ljava/lang/Runnable;)V

    return-void
.end method