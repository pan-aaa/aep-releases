.method private mediaInfoChanged(IZ)V
    .locals 3

    if-eqz p2, :cond_0

    .line 694
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->canNewSongRunnable:Ljava/lang/Runnable;

    invoke-static {v0}, Lcom/hozonauto/commonbase/utils/ThreadUtils;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 695
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->canNewSongRunnable:Ljava/lang/Runnable;

    const-wide/16 v1, 0x1388

    invoke-static {v0, v1, v2}, Lcom/hozonauto/commonbase/utils/ThreadUtils;->runOnMainThread(Ljava/lang/Runnable;J)V

    .line 698
    :cond_0
    new-instance v0, Lcom/hozonauto/netahome/dockcard/media/-$$Lambda$MediaStatusManager$4S3g54-M7dmIclR9HaFmr2NqtiE;

    invoke-direct {v0, p2, p1}, Lcom/hozonauto/netahome/dockcard/media/-$$Lambda$MediaStatusManager$4S3g54-M7dmIclR9HaFmr2NqtiE;-><init>(ZI)V

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->guardLegacy(Ljava/lang/Runnable;)Ljava/lang/Runnable;
    move-result-object v0
    invoke-static {v0}, Lcom/hozonauto/commonbase/utils/ThreadUtils;->runOnMainThread(Ljava/lang/Runnable;)V

    return-void
.end method