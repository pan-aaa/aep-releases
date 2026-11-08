.method public mediaInfoChanged(I)V
    .locals 4

    .line 205
    invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->allowOemMetadata(I)Z
    move-result v0
    if-nez v0, :sources_oem_only
    return-void
    :sources_oem_only
    invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->onMetadataChanged(I)V
    invoke-virtual {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/MediaManager;->getMediaInfo(I)Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;

    move-result-object v0

    if-nez v0, :cond_0

    const-string p1, "MediaManager"

    const-string v0, "mediaInfoChanged getMediaInfo is null"

    .line 207
    invoke-static {p1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 212
    :cond_0
    invoke-virtual {v0}, Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;->isPlaying()Z

    move-result v1

    if-eqz v1, :cond_2

    .line 213
    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/MediaManager;->mMediaInfoMap:Ljava/util/HashMap;

    invoke-virtual {v1}, Ljava/util/HashMap;->values()Ljava/util/Collection;

    move-result-object v1

    .line 214
    invoke-interface {v1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_1
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;

    .line 215
    invoke-virtual {v2}, Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;->isPlaying()Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-virtual {v2}, Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;->getAudioSource()I

    move-result v3

    if-eq v3, p1, :cond_1

    const/4 v3, 0x0

    .line 216
    invoke-virtual {v2, v3}, Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;->setPlaying(Z)V

    goto :goto_0

    .line 222
    :cond_2
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/MediaManager;->mMediaHolder:Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;

    if-eqz p1, :cond_3

    .line 223
    invoke-virtual {p1, v0}, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->updateMediaView(Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;)V

    :cond_3
    return-void
.end method