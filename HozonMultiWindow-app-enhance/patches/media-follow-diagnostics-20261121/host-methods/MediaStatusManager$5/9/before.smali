.method public onLyricChanged(ILjava/util/List;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 500
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->permitsAnonymousOem()Z
    move-result v0
    if-nez v0, :sources_lyric_ingress
    return-void
    :sources_lyric_ingress
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "notifyLyricChanged line="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " listLyric="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "MediaStatusManager"

    invoke-static {v1, v0}, Lcom/hozonauto/commonbase/utils/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 501
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager$5;->this$0:Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->access$2100(Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;)Ljava/lang/Runnable;

    move-result-object v0

    invoke-static {v0}, Lcom/hozonauto/commonbase/utils/ThreadUtils;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 502
    invoke-static {p1, p2}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->queueNativeLyric(ILjava/util/List;)V

    return-void
.end method
