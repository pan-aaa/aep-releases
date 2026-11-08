.method public controlMediaPosition(II)V
    .locals 2

    .line 803
    invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->oem(I)Z
    move-result v0
    if-nez v0, :sources_oem_control
    const/4 v1, 0x5
    invoke-static {p1, v1, p2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->control(III)V
    return-void
    :sources_oem_control
    invoke-static {p1, p2}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->onSeek(II)V
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "controlMediaPosition audioSource="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "MediaStatusManager"

    invoke-static {v1, v0}, Lcom/hozonauto/commonbase/utils/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 804
    new-instance v0, Lcom/hozonauto/netahome/dockcard/media/-$$Lambda$MediaStatusManager$d6Z8E9LzJ9NJgJwmyHxb50w6GCs;

    invoke-direct {v0, p0, p1, p2}, Lcom/hozonauto/netahome/dockcard/media/-$$Lambda$MediaStatusManager$d6Z8E9LzJ9NJgJwmyHxb50w6GCs;-><init>(Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;II)V

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->guardCurrent(Ljava/lang/Runnable;)Ljava/lang/Runnable;
    move-result-object v0
    invoke-direct {p0, v0}, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->runOnThread(Ljava/lang/Runnable;)V

    return-void
.end method