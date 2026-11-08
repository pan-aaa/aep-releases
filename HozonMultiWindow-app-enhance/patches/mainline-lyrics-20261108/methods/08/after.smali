.method public updateLyric(ILjava/util/List;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->permitsAnonymousOem()Z
    move-result v0
    if-nez v0, :sources_oem_anonymous
    return-void
    :sources_oem_anonymous
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->beforeHostUpdate(Ljava/lang/Object;)V
    const/4 v0, -0x1

    .line 638
    iput v0, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->newSongAudioSource:I

    .line 641
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;->getInstance()Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;

    move-result-object v0

    invoke-virtual {v0}, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;->getCurrentSourceType()I

    move-result v0

    .line 642
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/MediaManager;->getInstance()Lcom/hozonauto/netahome/dockcard/media/MediaManager;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/hozonauto/netahome/dockcard/media/MediaManager;->getMediaInfo(I)Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;

    move-result-object v0

    if-nez v0, :cond_0

    const-string p1, "DockCardMediaHolder"

    const-string p2, "updateLyric getMediaInfo is null"

    .line 644
    invoke-static {p1, p2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->afterHostUpdate(Ljava/lang/Object;)V

    return-void

    .line 647
    :cond_0
    invoke-virtual {v0, p1, p2}, Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;->setLyricList(ILjava/util/List;)V

    .line 650
    iget-boolean p1, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->isBigMusicCard:Z

    const/4 p2, 0x0

    if-nez p1, :cond_1

    .line 651
    invoke-direct {p0, v0, p2}, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->updateSmallCardByLyric(Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;Z)V

    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->afterHostUpdate(Ljava/lang/Object;)V

    return-void

    .line 655
    :cond_1
    invoke-direct {p0, v0, p2}, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->updateBigCardByLyric(Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;Z)V

    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->afterHostUpdate(Ljava/lang/Object;)V

    return-void
.end method