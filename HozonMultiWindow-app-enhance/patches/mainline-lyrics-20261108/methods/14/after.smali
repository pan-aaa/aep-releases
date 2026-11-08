.method public mediaProgressChanged(I)V
    .locals 1

    .line 228
    invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->onProgress(I)V
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/MediaManager;->mMediaHolder:Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;

    if-eqz v0, :cond_0

    .line 229
    invoke-virtual {v0, p1}, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->updateProgress(I)V

    :cond_0
    return-void
.end method