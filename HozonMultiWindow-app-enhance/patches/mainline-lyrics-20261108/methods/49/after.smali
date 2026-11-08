.method public setCurrentSource(I)V
    .locals 5

    .line 108
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;->iconList:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 111
    :cond_0
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;->iconList:Ljava/util/ArrayList;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconBean;

    invoke-virtual {v0}, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconBean;->getMediaSource()I

    move-result v0

    if-ne v0, p1, :cond_1

    return-void

    :cond_1
    const/4 v0, 0x0

    .line 116
    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;->iconList:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_2
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_3

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconBean;

    .line 117
    invoke-virtual {v3}, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconBean;->getMediaSource()I

    move-result v4

    if-ne v4, p1, :cond_2

    move-object v0, v3

    :cond_3
    if-nez v0, :cond_4

    return-void

    .line 125
    :cond_4
    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;->iconList:Ljava/util/ArrayList;

    invoke-virtual {v2, v0}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    .line 126
    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;->iconList:Ljava/util/ArrayList;

    invoke-virtual {v2, v1, v0}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    const/4 v0, 0x1

    .line 127
    invoke-direct {p0, v0, v1, v0}, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;->showIconView(ZZZ)V

    .line 129
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;->mOnAudioSourceSelect:Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper$OnAudioSourceSelect;

    if-eqz v0, :cond_5

    .line 131
    invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->beforeSelect(I)V
    invoke-interface {v0, p1, p1}, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper$OnAudioSourceSelect;->onPageSelect(II)V

    :cond_5
    return-void
.end method