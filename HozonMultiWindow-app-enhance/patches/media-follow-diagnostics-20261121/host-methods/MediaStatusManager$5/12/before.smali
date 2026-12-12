.method public onPlayStateChanged(IZ)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->allowOemMetadata(I)Z
    move-result v0
    if-nez v0, :sources_state_ingress
    return-void
    :sources_state_ingress
    invoke-static {p1, p2}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->onPlaybackState(IZ)V
    return-void
.end method
