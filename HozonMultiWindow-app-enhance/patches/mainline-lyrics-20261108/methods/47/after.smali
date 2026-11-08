.method private initSoundIconRecyclerView()V
    .locals 3

    .line 253
    new-instance v0, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewAdapter;

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;->mContext:Landroid/content/Context;

    invoke-direct {v0, v1}, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewAdapter;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;->soundIconViewAdapter:Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewAdapter;

    .line 254
    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;->iconList:Ljava/util/ArrayList;

    invoke-virtual {v0, v1}, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewAdapter;->setData(Ljava/util/List;)V

    .line 255
    new-instance v0, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper$3;

    invoke-direct {v0, p0}, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper$3;-><init>(Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;)V

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewAdapter;->setSoundIconCallBack(Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewAdapter$SoundIconCallBack;)V

    .line 262
    new-instance v0, Landroidx/recyclerview/widget/LinearLayoutManager;

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;->mContext:Landroid/content/Context;

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2, v2}, Landroidx/recyclerview/widget/LinearLayoutManager;-><init>(Landroid/content/Context;IZ)V

    .line 263
    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;->typeBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaTypeExpandBinding;

    iget-object v1, v1, Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaTypeExpandBinding;->dockCardTypeRv:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {v1, v0}, Landroidx/recyclerview/widget/RecyclerView;->setLayoutManager(Landroidx/recyclerview/widget/RecyclerView$LayoutManager;)V

    .line 264
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;->typeBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaTypeExpandBinding;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaTypeExpandBinding;->dockCardTypeRv:Landroidx/recyclerview/widget/RecyclerView;

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;->soundIconViewAdapter:Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewAdapter;

    invoke-virtual {v0, v1}, Landroidx/recyclerview/widget/RecyclerView;->setAdapter(Landroidx/recyclerview/widget/RecyclerView$Adapter;)V

    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->bind(Ljava/lang/Object;)V
    return-void
.end method