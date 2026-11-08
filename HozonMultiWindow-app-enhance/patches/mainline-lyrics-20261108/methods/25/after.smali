.method public controlChangeFavState(I)V
    .locals 3

    .line 855
    invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->oem(I)Z
    move-result v0
    if-nez v0, :sources_oem_only
    return-void
    :sources_oem_only
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/MediaManager;->getInstance()Lcom/hozonauto/netahome/dockcard/media/MediaManager;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/hozonauto/netahome/dockcard/media/MediaManager;->getMediaInfo(I)Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;

    move-result-object v0

    if-nez v0, :cond_0

    const-string p1, "MediaStatusManager"

    const-string v0, "controlChangeFavState mediaInfo is null"

    .line 857
    invoke-static {p1, v0}, Lcom/hozonauto/commonbase/utils/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 860
    :cond_0
    invoke-virtual {v0}, Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;->isFav()Z

    move-result v0

    .line 861
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/cardlist/CardBuriedPointManager;->getInstance()Lcom/hozonauto/netahome/dockcard/cardlist/CardBuriedPointManager;

    move-result-object v1

    if-nez v0, :cond_1

    const-string v2, "\u6536\u85cf"

    goto :goto_0

    :cond_1
    const-string v2, "\u53d6\u6d88\u6536\u85cf"

    :goto_0
    invoke-virtual {v1, p1, v2}, Lcom/hozonauto/netahome/dockcard/cardlist/CardBuriedPointManager;->buriedMediaCardControl(ILjava/lang/String;)V

    .line 863
    new-instance v1, Lcom/hozonauto/netahome/dockcard/media/-$$Lambda$MediaStatusManager$c4Hpeskr2889xCWIG3iPK6Xe6cY;

    invoke-direct {v1, p0, p1, v0}, Lcom/hozonauto/netahome/dockcard/media/-$$Lambda$MediaStatusManager$c4Hpeskr2889xCWIG3iPK6Xe6cY;-><init>(Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;IZ)V

    invoke-static {v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->guardCurrent(Ljava/lang/Runnable;)Ljava/lang/Runnable;
    move-result-object v1
    invoke-direct {p0, v1}, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->runOnThread(Ljava/lang/Runnable;)V

    return-void
.end method