.method public onMediaSourceChanged(I)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 665
    invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->allowOemSource(I)Z
    move-result v0
    if-nez v0, :sources_source_ingress
    return-void
    :sources_source_ingress
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->onNativeIngress()V
    new-instance v0, Lcom/hozonauto/netahome/dockcard/media/-$$Lambda$MediaStatusManager$5$CH69r2AFfR-hWVuzwa0gzlMxF84;

    invoke-direct {v0, p1}, Lcom/hozonauto/netahome/dockcard/media/-$$Lambda$MediaStatusManager$5$CH69r2AFfR-hWVuzwa0gzlMxF84;-><init>(I)V

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->guardLegacy(Ljava/lang/Runnable;)Ljava/lang/Runnable;
    move-result-object v0
    invoke-static {v0}, Lcom/hozonauto/commonbase/utils/ThreadUtils;->runOnMainThread(Ljava/lang/Runnable;)V

    return-void
.end method