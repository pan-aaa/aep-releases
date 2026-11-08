.method public updateProgress(I)V
    .locals 3

    .line 615
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->permitsAnonymousOem()Z
    move-result v0
    if-nez v0, :sources_oem_anonymous
    return-void
    :sources_oem_anonymous
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;->getInstance()Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;

    move-result-object v0

    invoke-virtual {v0}, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;->getCurrentSourceType()I

    move-result v0

    .line 616
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/MediaManager;->getInstance()Lcom/hozonauto/netahome/dockcard/media/MediaManager;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/hozonauto/netahome/dockcard/media/MediaManager;->getMediaInfo(I)Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;

    move-result-object v0

    const-string v1, "DockCardMediaHolder"

    if-nez v0, :cond_0

    const-string p1, "mediaProgressChanged getMediaInfo is null"

    .line 618
    invoke-static {v1, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 621
    :cond_0
    invoke-virtual {v0, p1}, Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;->setProgress(I)V

    .line 624
    iget-boolean v2, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->isBigMusicCard:Z

    if-nez v2, :cond_1

    return-void

    .line 628
    :cond_1
    invoke-virtual {v0}, Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;->isPlaying()Z

    move-result v2

    if-eqz v2, :cond_3

    iget-boolean v2, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->isDragSeekBar:Z

    if-eqz v2, :cond_2

    goto :goto_0

    .line 633
    :cond_2
    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mDockCardItemMediaBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardItemMediaBinding;

    iget-object v1, v1, Lcom/hozonauto/netahome/dockcard/databinding/DockCardItemMediaBinding;->seekBar:Lcom/hozonauto/commonbase/widget/HzSeekBar;

    invoke-virtual {v1, p1}, Landroid/widget/SeekBar;->setProgress(I)V

    .line 634
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mDockCardItemMediaBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardItemMediaBinding;

    iget-object p1, p1, Lcom/hozonauto/netahome/dockcard/databinding/DockCardItemMediaBinding;->tvProgress:Lcom/hozonauto/commonbase/widget/HzTextView;

    invoke-virtual {v0}, Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;->getProgress()I

    move-result v0

    div-int/lit16 v0, v0, 0x3e8

    int-to-long v0, v0

    invoke-static {v0, v1}, Landroid/text/format/DateUtils;->formatElapsedTime(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void

    .line 629
    :cond_3
    :goto_0
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "mediaProgressChanged no need, isDragSeekBar="

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->isDragSeekBar:Z

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Lcom/hozonauto/commonbase/utils/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method