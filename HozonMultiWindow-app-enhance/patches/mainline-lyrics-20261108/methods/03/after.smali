.method public onStopTrackingTouch(Landroid/widget/SeekBar;)V
    .locals 3

    .line 295
    invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->finishSeek(Landroid/widget/SeekBar;)Z
    move-result v0
    if-eqz v0, :sources_oem_seek
    return-void
    :sources_oem_seek
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder$4;->this$0:Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->access$402(Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;Z)Z

    .line 296
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;->getInstance()Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;

    move-result-object v0

    invoke-virtual {v0}, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;->getCurrentSourceType()I

    move-result v0

    .line 297
    invoke-virtual {p1}, Landroid/widget/SeekBar;->getProgress()I

    move-result p1

    .line 298
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onStopTrackingTouch progress="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "DockCardMediaHolder"

    invoke-static {v2, v1}, Lcom/hozonauto/commonbase/utils/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 299
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/cardlist/CardBuriedPointManager;->getInstance()Lcom/hozonauto/netahome/dockcard/cardlist/CardBuriedPointManager;

    move-result-object v1

    const-string v2, "\u62d6\u52a8\u8fdb\u5ea6\u6761"

    invoke-virtual {v1, v0, v2}, Lcom/hozonauto/netahome/dockcard/cardlist/CardBuriedPointManager;->buriedMediaCardControl(ILjava/lang/String;)V

    .line 300
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->getInstance()Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;

    move-result-object v1

    invoke-virtual {v1, v0, p1}, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->controlMediaPosition(II)V

    return-void
.end method