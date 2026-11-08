.method private showIconView(ZZZ)V
    .locals 3

    .line 300
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "showIconView-forceRefresh:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, " isIconExp:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;->isIconExp:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, " iconExp:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, " deleteTempIcon:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "SoundIconViewHelper"

    invoke-static {v1, v0}, Lcom/hozonauto/commonbase/utils/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    if-eqz p3, :cond_4

    .line 303
    new-instance p3, Ljava/util/ArrayList;

    invoke-direct {p3}, Ljava/util/ArrayList;-><init>()V

    const/4 v0, 0x1

    .line 305
    :goto_0
    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;->iconList:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-ge v0, v1, :cond_2

    .line 306
    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;->iconList:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconBean;

    invoke-virtual {v1}, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconBean;->getMediaSource()I

    move-result v1

    const/4 v2, 0x7

    if-eq v1, v2, :cond_0

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;->iconList:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconBean;

    invoke-virtual {v1}, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconBean;->getMediaSource()I

    move-result v1

    const/16 v2, 0x9

    if-ne v1, v2, :cond_1

    .line 307
    :cond_0
    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;->iconList:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    invoke-interface {p3, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 308
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/MediaManager;->getInstance()Lcom/hozonauto/netahome/dockcard/media/MediaManager;

    move-result-object v1

    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;->iconList:Ljava/util/ArrayList;

    invoke-virtual {v2, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconBean;

    invoke-virtual {v2}, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconBean;->getMediaSource()I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/hozonauto/netahome/dockcard/media/MediaManager;->removeMediaInfo(I)V

    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 311
    :cond_2
    invoke-interface {p3}, Ljava/util/List;->size()I

    move-result v0

    if-lez v0, :cond_3

    .line 312
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;->iconList:Ljava/util/ArrayList;

    invoke-virtual {v0, p3}, Ljava/util/ArrayList;->removeAll(Ljava/util/Collection;)Z

    :cond_3
    const-string p3, "sound.mode.sp_1.0"

    .line 314
    invoke-static {p3}, Lcom/hozonauto/commonbase/utils/ProtectedSpUtils;->getInstance(Ljava/lang/String;)Lcom/hozonauto/commonbase/utils/ProtectedSpUtils;

    move-result-object v0

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;->iconList:Ljava/util/ArrayList;

    invoke-static {v1}, Lcom/hozonauto/commonbase/utils/XNGsonUtils;->toJson(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, p3, v1}, Lcom/hozonauto/commonbase/utils/ProtectedSpUtils;->putString(Ljava/lang/String;Ljava/lang/String;)V

    :cond_4
    const/4 p3, 0x2

    const/4 v0, 0x0

    if-eqz p1, :cond_6

    if-eqz p2, :cond_5

    .line 320
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;->soundIconViewAdapter:Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewAdapter;

    iget-object p3, p0, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;->iconList:Ljava/util/ArrayList;

    invoke-virtual {p1, p3}, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewAdapter;->setData(Ljava/util/List;)V

    goto :goto_1

    .line 322
    :cond_5
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;->soundIconViewAdapter:Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewAdapter;

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;->iconList:Ljava/util/ArrayList;

    invoke-virtual {v1, v0, p3}, Ljava/util/ArrayList;->subList(II)Ljava/util/List;

    move-result-object p3

    invoke-virtual {p1, p3}, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewAdapter;->setData(Ljava/util/List;)V

    .line 324
    :goto_1
    iput-boolean p2, p0, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;->isIconExp:Z

    goto :goto_2

    .line 326
    :cond_6
    iget-boolean p1, p0, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;->isIconExp:Z

    if-eqz p1, :cond_7

    .line 327
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;->soundIconViewAdapter:Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewAdapter;

    iget-object p2, p0, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;->iconList:Ljava/util/ArrayList;

    invoke-virtual {p1, p2}, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewAdapter;->setData(Ljava/util/List;)V

    goto :goto_2

    .line 329
    :cond_7
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;->soundIconViewAdapter:Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewAdapter;

    iget-object p2, p0, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;->iconList:Ljava/util/ArrayList;

    invoke-virtual {p2, v0, p3}, Ljava/util/ArrayList;->subList(II)Ljava/util/List;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewAdapter;->setData(Ljava/util/List;)V

    .line 332
    :goto_2
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;->typeBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaTypeExpandBinding;

    iget-object p1, p1, Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaTypeExpandBinding;->dockCardIvArrowClose:Lcom/hozonauto/commonbase/widget/HzImageView;

    iget-boolean p2, p0, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;->isIconExp:Z

    if-eqz p2, :cond_8

    sget p2, Lcom/hozonauto/netahome/dockcard/R$drawable;->ic_music_collapse_nor_ep32:I

    goto :goto_3

    :cond_8
    sget p2, Lcom/hozonauto/netahome/dockcard/R$drawable;->ic_music_expand_nor_ep32:I

    :goto_3
    invoke-virtual {p1, p2}, Lcom/hozonauto/commonbase/widget/HzImageView;->setImageResource(I)V

    .line 333
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;->typeBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaTypeExpandBinding;

    iget-object p1, p1, Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaTypeExpandBinding;->dockCardIvArrowClose:Lcom/hozonauto/commonbase/widget/HzImageView;

    iget-boolean p2, p0, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;->isIconExp:Z

    if-eqz p2, :cond_9

    const-string p2, "open"

    goto :goto_4

    :cond_9
    const-string p2, "close"

    :goto_4
    invoke-virtual {p1, p2}, Landroid/widget/ImageView;->setTag(Ljava/lang/Object;)V

    .line 334
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;->soundIconViewAdapter:Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewAdapter;

    invoke-virtual {p1}, Landroidx/recyclerview/widget/RecyclerView$Adapter;->notifyDataSetChanged()V

    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->refresh(Ljava/lang/Object;)V
    return-void
.end method