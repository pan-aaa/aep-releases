.method public onStartTrackingTouch(Landroid/widget/SeekBar;)V
    .locals 1

    .line 290
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->beginSeek()V
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder$4;->this$0:Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;

    const/4 v0, 0x1

    invoke-static {p1, v0}, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->access$402(Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;Z)Z

    return-void
.end method