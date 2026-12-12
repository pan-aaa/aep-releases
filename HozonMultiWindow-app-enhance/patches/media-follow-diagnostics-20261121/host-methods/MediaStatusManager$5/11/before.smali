.method public onMediaSourceChanged(I)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager$5;->this$0:Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;
    invoke-static {v0, p0, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->onOemSourceChanged(Ljava/lang/Object;Ljava/lang/Object;I)V
    return-void
.end method
