.method public onMusicCardSizeChanged(Z)V
    .locals 3

    .line 216
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->beforeHostUpdate(Ljava/lang/Object;)V
    invoke-static {}, Lcom/hozonauto/commonbase/utils/XNContextUtils;->getContext()Landroid/app/Application;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/Application;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v1, "muitiWindowSrSize"

    invoke-static {v0, v1}, Landroid/provider/Settings$Global;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 217
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onMusicCardSizeChanged multiWindowSrSize="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ", isFirst="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string p1, ", isBigMusicCard="

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean p1, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->isBigMusicCard:Z

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v1, "DockCardMediaHolder"

    invoke-static {v1, p1}, Lcom/hozonauto/commonbase/utils/LogUtils;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 218
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_0

    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->afterHostUpdate(Ljava/lang/Object;)V

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->refreshSelected()V
    return-void

    .line 221
    :cond_0
    iget-boolean p1, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->isBigMusicCard:Z

    const-string v1, "1"

    .line 223
    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_2

    const-string v1, "00"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    .line 226
    iput-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->isBigMusicCard:Z

    goto :goto_1

    :cond_2
    :goto_0
    const/4 v0, 0x1

    .line 224
    iput-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->isBigMusicCard:Z

    .line 228
    :goto_1
    iget-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->isBigMusicCard:Z

    if-ne v0, p1, :cond_3

    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->afterHostUpdate(Ljava/lang/Object;)V

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->refreshSelected()V
    return-void

    .line 232
    :cond_3
    invoke-static {}, Lcom/hozonauto/commonbase/utils/XNContextUtils;->getContext()Landroid/app/Application;

    move-result-object p1

    invoke-virtual {p1}, Landroid/app/Application;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    iget-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->isBigMusicCard:Z

    if-eqz v0, :cond_4

    sget v0, Lcom/hozonauto/netahome/dockcard/R$dimen;->px_58:I

    goto :goto_2

    :cond_4
    sget v0, Lcom/hozonauto/netahome/dockcard/R$dimen;->px_42:I

    .line 233
    :goto_2
    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p1

    .line 234
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mDockCardItemMediaBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardItemMediaBinding;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/databinding/DockCardItemMediaBinding;->guideLineSmallContent:Landroidx/constraintlayout/widget/Guideline;

    invoke-virtual {v0, p1}, Landroidx/constraintlayout/widget/Guideline;->setGuidelineEnd(I)V

    .line 236
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;->getInstance()Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;

    move-result-object p1

    invoke-virtual {p1}, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;->getCurrentSourceType()I

    move-result p1

    .line 239
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/MediaManager;->getInstance()Lcom/hozonauto/netahome/dockcard/media/MediaManager;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/hozonauto/netahome/dockcard/media/MediaManager;->getMediaInfo(I)Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;

    move-result-object p1

    if-nez p1, :cond_5

    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->afterHostUpdate(Ljava/lang/Object;)V

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->refreshSelected()V
    return-void

    .line 243
    :cond_5
    invoke-virtual {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->updateMediaView(Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;)V

    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->afterHostUpdate(Ljava/lang/Object;)V

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->refreshSelected()V
    return-void
.end method