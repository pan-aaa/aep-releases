.method public removeMediaInfo(I)V
    .locals 1

    .line 143
    invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->onMetadataRemoved(I)V
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/MediaManager;->mMediaInfoMap:Ljava/util/HashMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method