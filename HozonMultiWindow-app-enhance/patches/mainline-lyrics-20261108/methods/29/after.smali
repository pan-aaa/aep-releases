.method public controlMediaPlay(I)V
    .locals 3

    .line 743
    invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->oem(I)Z
    move-result v0
    if-nez v0, :sources_oem_control
    const/4 v0, 0x0
    const/4 v1, 0x1
    invoke-static {p1, v1, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->control(III)V
    return-void
    :sources_oem_control
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "controlMediaPlay audioSource="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "MediaStatusManager"

    invoke-static {v1, v0}, Lcom/hozonauto/commonbase/utils/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x1

    if-ne p1, v0, :cond_0

    .line 744
    iget v0, p0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->mBtConnectState:I

    if-eqz v0, :cond_1

    :cond_0
    const/4 v0, 0x2

    if-ne p1, v0, :cond_2

    iget v0, p0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->mUsbConnectState:I

    const/16 v2, 0xa

    if-eq v0, v2, :cond_1

    const/16 v2, 0xd

    if-ne v0, v2, :cond_2

    .line 746
    :cond_1
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "controlMediaPlay mBtConnectState="

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v0, p0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->mBtConnectState:I

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ", mUsbConnectState="

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v0, p0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->mUsbConnectState:I

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Lcom/hozonauto/commonbase/utils/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 750
    :cond_2
    new-instance v0, Lcom/hozonauto/netahome/dockcard/media/-$$Lambda$MediaStatusManager$qrKD7Q-_VxXrIilfI0aqho-PUIQ;

    invoke-direct {v0, p0, p1}, Lcom/hozonauto/netahome/dockcard/media/-$$Lambda$MediaStatusManager$qrKD7Q-_VxXrIilfI0aqho-PUIQ;-><init>(Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;I)V

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->guardCurrent(Ljava/lang/Runnable;)Ljava/lang/Runnable;
    move-result-object v0
    invoke-direct {p0, v0}, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->runOnThread(Ljava/lang/Runnable;)V

    return-void
.end method