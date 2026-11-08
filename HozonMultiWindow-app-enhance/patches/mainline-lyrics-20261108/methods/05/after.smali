.method public constructor <init>(Landroid/view/View;)V
    .locals 3

    .line 85
    invoke-direct {p0, p1}, Lcom/hozonauto/commonbase/base/BaseHolder;-><init>(Landroid/view/View;)V

    const/4 v0, 0x0

    .line 64
    iput-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->isBigMusicCard:Z

    .line 74
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v1

    iput-wide v1, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mClickTime:J

    const/4 v1, -0x1

    .line 77
    iput v1, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->newSongAudioSource:I

    .line 82
    iput-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->isDragSeekBar:Z

    .line 307
    new-instance v0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder$5;

    invoke-direct {v0, p0}, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder$5;-><init>(Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;)V

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mClickListener:Landroid/view/View$OnClickListener;

    .line 86
    invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/databinding/DockCardItemMediaBinding;->bind(Landroid/view/View;)Lcom/hozonauto/netahome/dockcard/databinding/DockCardItemMediaBinding;

    move-result-object p1

    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mDockCardItemMediaBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardItemMediaBinding;

    .line 87
    iget-object p1, p1, Lcom/hozonauto/netahome/dockcard/databinding/DockCardItemMediaBinding;->dockCardClPlayPanel:Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaPlayPanelBinding;

    invoke-virtual {p1}, Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaPlayPanelBinding;->getRoot()Landroidx/constraintlayout/widget/ConstraintLayout;

    move-result-object p1

    invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaPlayPanelBinding;->bind(Landroid/view/View;)Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaPlayPanelBinding;

    move-result-object p1

    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mPlayPanelBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaPlayPanelBinding;

    .line 88
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mDockCardItemMediaBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardItemMediaBinding;

    iget-object p1, p1, Lcom/hozonauto/netahome/dockcard/databinding/DockCardItemMediaBinding;->dockCardMediaEmpty:Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaEmptyBinding;

    invoke-virtual {p1}, Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaEmptyBinding;->getRoot()Landroidx/constraintlayout/widget/ConstraintLayout;

    move-result-object p1

    invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaEmptyBinding;->bind(Landroid/view/View;)Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaEmptyBinding;

    move-result-object p1

    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mMediaEmptyBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaEmptyBinding;

    .line 89
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mDockCardItemMediaBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardItemMediaBinding;

    iget-object p1, p1, Lcom/hozonauto/netahome/dockcard/databinding/DockCardItemMediaBinding;->dockCardMediaCover:Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaCoverOrLyricBinding;

    invoke-virtual {p1}, Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaCoverOrLyricBinding;->getRoot()Landroidx/constraintlayout/widget/ConstraintLayout;

    move-result-object p1

    invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaCoverOrLyricBinding;->bind(Landroid/view/View;)Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaCoverOrLyricBinding;

    move-result-object p1

    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mMediaCoverOrLyricBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaCoverOrLyricBinding;

    .line 91
    invoke-direct {p0}, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->initMusicCardSize()V

    .line 92
    invoke-direct {p0}, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->initNetEaseSource()V

    .line 95
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->getInstance()Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;

    move-result-object p1

    invoke-static {}, Lcom/hozonauto/commonbase/utils/XNContextUtils;->getContext()Landroid/app/Application;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->bindAndRegister(Landroid/content/Context;)V

    .line 97
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;->getInstance()Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;

    move-result-object p1

    sget-object v0, Lcom/hozonauto/commonbase/base/BaseApplication;->baseApplicationInstace:Lcom/hozonauto/commonbase/base/BaseApplication;

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mDockCardItemMediaBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardItemMediaBinding;

    invoke-virtual {p1, v0, v1}, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;->init(Landroid/content/Context;Lcom/hozonauto/netahome/dockcard/databinding/DockCardItemMediaBinding;)V

    .line 99
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;->getInstance()Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;

    move-result-object p1

    new-instance v0, Lcom/hozonauto/netahome/dockcard/media/-$$Lambda$DockCardMediaHolder$xrqjMjY3aiYuAedhv-f8MD_qyuA;

    invoke-direct {v0, p0}, Lcom/hozonauto/netahome/dockcard/media/-$$Lambda$DockCardMediaHolder$xrqjMjY3aiYuAedhv-f8MD_qyuA;-><init>(Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;)V

    invoke-virtual {p1, v0}, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;->setOnAudioSourceSelect(Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper$OnAudioSourceSelect;)V

    .line 117
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/MediaManager;->getInstance()Lcom/hozonauto/netahome/dockcard/media/MediaManager;

    move-result-object p1

    invoke-virtual {p1, p0}, Lcom/hozonauto/netahome/dockcard/media/MediaManager;->setMediaHolder(Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;)V

    .line 119
    invoke-direct {p0}, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->initListener()V

    .line 121
    invoke-static {}, Lcom/hozonauto/commonbase/utils/FontScaleManager;->getInstance()Lcom/hozonauto/commonbase/utils/FontScaleManager;

    move-result-object p1

    new-instance v0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder$1;

    invoke-direct {v0, p0}, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder$1;-><init>(Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;)V

    invoke-virtual {p1, v0}, Lcom/hozonauto/commonbase/utils/FontScaleManager;->addFontScaleChangedListener(Lcom/hozonauto/commonbase/utils/FontScaleManager$FontScaleChangedListener;)V

    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->bind(Ljava/lang/Object;)V

    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->bind(Ljava/lang/Object;)V
    return-void
.end method