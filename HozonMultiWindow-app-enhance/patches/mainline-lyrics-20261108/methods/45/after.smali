.method public onBindViewHolder(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;I)V
    .locals 2

    .line 47
    iget-object p1, p1, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->itemView:Landroid/view/View;

    check-cast p1, Landroid/widget/ImageView;

    .line 48
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/MediaManager;->getInstance()Lcom/hozonauto/netahome/dockcard/media/MediaManager;

    move-result-object v0

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewAdapter;->iconList:Ljava/util/List;

    invoke-interface {v1, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconBean;

    invoke-virtual {v1}, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconBean;->getMediaSource()I

    move-result v1

    invoke-static {p1, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->bindIcon(Landroid/widget/ImageView;I)Z
    move-result v1
    if-nez v1, :sources_icon_bound
    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewAdapter;->iconList:Ljava/util/List;
    invoke-interface {v1, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconBean;
    invoke-virtual {v1}, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconBean;->getMediaSource()I
    move-result v1
    invoke-virtual {v0, v1}, Lcom/hozonauto/netahome/dockcard/media/MediaManager;->getSourceResId(I)I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setImageResource(I)V

    :sources_icon_bound
    if-nez p2, :cond_0

    const/high16 v0, 0x3f800000    # 1.0f

    goto :goto_0

    :cond_0
    const v0, 0x3e99999a    # 0.3f

    .line 49
    :goto_0
    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setAlpha(F)V

    .line 50
    new-instance v0, Lcom/hozonauto/netahome/dockcard/media/voiceanim/-$$Lambda$SoundIconViewAdapter$ItMRFrt3r4q8L6ZzIKYB-WCyav0;

    invoke-direct {v0, p2}, Lcom/hozonauto/netahome/dockcard/media/voiceanim/-$$Lambda$SoundIconViewAdapter$ItMRFrt3r4q8L6ZzIKYB-WCyav0;-><init>(I)V

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method