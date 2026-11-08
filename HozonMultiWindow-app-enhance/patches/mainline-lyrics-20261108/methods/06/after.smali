.method public synthetic lambda$new$0$DockCardMediaHolder(II)V
    .locals 2

    .line 100
    invoke-static {p0, p1, p2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->selectExternal(Ljava/lang/Object;II)Z
    move-result v0
    if-eqz v0, :sources_oem_selection
    return-void
    :sources_oem_selection
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "soundIconViewHelper onPageSelect fromSource="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", toSource="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "DockCardMediaHolder"

    invoke-static {v1, v0}, Lcom/hozonauto/commonbase/utils/LogUtils;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 102
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/MediaManager;->getInstance()Lcom/hozonauto/netahome/dockcard/media/MediaManager;

    move-result-object v0

    invoke-virtual {v0, p2}, Lcom/hozonauto/netahome/dockcard/media/MediaManager;->setCurrentMode(I)V

    .line 105
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/MediaManager;->getInstance()Lcom/hozonauto/netahome/dockcard/media/MediaManager;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lcom/hozonauto/netahome/dockcard/media/MediaManager;->pauseAndPlaySource(II)V

    .line 108
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/MediaManager;->getInstance()Lcom/hozonauto/netahome/dockcard/media/MediaManager;

    move-result-object p1

    invoke-virtual {p1, p2}, Lcom/hozonauto/netahome/dockcard/media/MediaManager;->getMediaInfo(I)Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;

    move-result-object p1

    if-nez p1, :cond_0

    .line 110
    new-instance p1, Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;

    invoke-direct {p1, p2}, Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;-><init>(I)V

    .line 111
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/MediaManager;->getInstance()Lcom/hozonauto/netahome/dockcard/media/MediaManager;

    move-result-object v0

    invoke-virtual {v0, p2, p1}, Lcom/hozonauto/netahome/dockcard/media/MediaManager;->addMediaInfo(ILcom/hozonauto/netahome/dockcard/media/CardMediaInfo;)V

    .line 113
    :cond_0
    iget-object p2, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mMediaCoverOrLyricBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaCoverOrLyricBinding;

    iget-object p2, p2, Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaCoverOrLyricBinding;->mediaCoverView:Lcom/hozonauto/netahome/dockcard/view/MediaCoverView;

    invoke-virtual {p2}, Lcom/hozonauto/netahome/dockcard/view/MediaCoverView;->resetCoverAnim()V

    .line 114
    invoke-virtual {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->updateMediaView(Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;)V

    return-void
.end method