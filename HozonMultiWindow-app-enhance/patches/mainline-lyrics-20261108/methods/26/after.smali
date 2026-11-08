.method public controlChangeRepeatMode(I)V
    .locals 5

    invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->oem(I)Z
    move-result v0
    if-nez v0, :sources_oem_only
    return-void
    :sources_oem_only
    const/4 v0, 0x2

    if-ne p1, v0, :cond_0

    .line 818
    iget v1, p0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->usbRepeatMode:I

    goto :goto_0

    :cond_0
    const/4 v1, 0x5

    if-ne p1, v1, :cond_1

    .line 820
    iget v1, p0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->qqRepeatMode:I

    goto :goto_0

    :cond_1
    const/16 v1, 0x8

    if-ne p1, v1, :cond_5

    .line 822
    iget v1, p0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->netEaseRepeatMode:I

    :goto_0
    const/4 v2, 0x3

    const/4 v3, 0x1

    if-ne v1, v3, :cond_2

    const-string v0, "\u968f\u673a\u64ad\u653e"

    move-object v1, v0

    move v0, v2

    goto :goto_1

    :cond_2
    if-ne v1, v2, :cond_3

    const-string v1, "\u987a\u5e8f\u64ad\u653e"

    goto :goto_1

    :cond_3
    if-ne v1, v0, :cond_4

    const-string v0, "\u5355\u66f2\u5faa\u73af"

    move-object v1, v0

    move v0, v3

    goto :goto_1

    :cond_4
    const-string v0, ""

    move v4, v1

    move-object v1, v0

    move v0, v4

    .line 840
    :goto_1
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "controlRepeatMode audioSource="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, ", newRepeatMode="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "MediaStatusManager"

    invoke-static {v3, v2}, Lcom/hozonauto/commonbase/utils/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 841
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/cardlist/CardBuriedPointManager;->getInstance()Lcom/hozonauto/netahome/dockcard/cardlist/CardBuriedPointManager;

    move-result-object v2

    invoke-virtual {v2, p1, v1}, Lcom/hozonauto/netahome/dockcard/cardlist/CardBuriedPointManager;->buriedMediaCardControl(ILjava/lang/String;)V

    .line 843
    new-instance v1, Lcom/hozonauto/netahome/dockcard/media/-$$Lambda$MediaStatusManager$z7xFiDPuBjcBUVPFkvtZvkSMYGU;

    invoke-direct {v1, p0, p1, v0}, Lcom/hozonauto/netahome/dockcard/media/-$$Lambda$MediaStatusManager$z7xFiDPuBjcBUVPFkvtZvkSMYGU;-><init>(Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;II)V

    invoke-static {v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->guardCurrent(Ljava/lang/Runnable;)Ljava/lang/Runnable;
    move-result-object v1
    invoke-direct {p0, v1}, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->runOnThread(Ljava/lang/Runnable;)V

    :cond_5
    return-void
.end method