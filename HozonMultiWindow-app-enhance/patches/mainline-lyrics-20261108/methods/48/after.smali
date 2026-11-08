.method public initSoundIconView()V
    .locals 2

    const-string v0, "SoundIconViewHelper"

    const-string v1, "initSoundIconView"

    .line 144
    invoke-static {v0, v1}, Lcom/hozonauto/commonbase/utils/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 145
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;->mDockCardItemMediaBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardItemMediaBinding;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/databinding/DockCardItemMediaBinding;->dockCardClTypeExpand:Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaTypeExpandBinding;

    invoke-virtual {v0}, Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaTypeExpandBinding;->getRoot()Lcom/hozonauto/commonbase/widget/HzLinearLayout;

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;->clTypeView:Landroid/view/View;

    const/4 v1, 0x1

    .line 146
    invoke-virtual {v0, v1}, Landroid/view/View;->setClipToOutline(Z)V

    .line 147
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;->clTypeView:Landroid/view/View;

    new-instance v1, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper$1;

    invoke-direct {v1, p0}, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper$1;-><init>(Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOutlineProvider(Landroid/view/ViewOutlineProvider;)V

    .line 154
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;->clTypeView:Landroid/view/View;

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaTypeExpandBinding;->bind(Landroid/view/View;)Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaTypeExpandBinding;

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;->typeBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaTypeExpandBinding;

    .line 155
    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaTypeExpandBinding;->dockCardIvArrowClose:Lcom/hozonauto/commonbase/widget/HzImageView;

    const-string v1, "close"

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setTag(Ljava/lang/Object;)V

    .line 156
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;->typeBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaTypeExpandBinding;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaTypeExpandBinding;->dockCardIvArrowClose:Lcom/hozonauto/commonbase/widget/HzImageView;

    new-instance v1, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper$2;

    invoke-direct {v1, p0}, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper$2;-><init>(Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;)V

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 171
    invoke-direct {p0}, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;->initSoundIconPics()V

    .line 172
    invoke-direct {p0}, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;->initSoundIconRecyclerView()V

    .line 173
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/MediaManager;->getInstance()Lcom/hozonauto/netahome/dockcard/media/MediaManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/hozonauto/netahome/dockcard/media/MediaManager;->getCurrentMode()I

    move-result v0

    invoke-static {p0, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->restoredId(Ljava/lang/Object;I)I
    move-result v0
    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->beforeSelect(I)V
    invoke-virtual {p0, v0}, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;->showCurIcon(I)V

    return-void
.end method