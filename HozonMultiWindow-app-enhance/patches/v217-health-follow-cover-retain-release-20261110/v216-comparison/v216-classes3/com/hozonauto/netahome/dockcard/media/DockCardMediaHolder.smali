.class public Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;
.super Lcom/hozonauto/commonbase/base/BaseHolder;
.source "DockCardMediaHolder.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/hozonauto/commonbase/base/BaseHolder<",
        "Lcom/hozonauto/netahome/dockcard/bean/DockCardItemBean;",
        "Landroid/appwidget/AppWidgetHostView;",
        ">;",
        "Ljava/lang/Object;"
    }
.end annotation


# instance fields
.field private isBigMusicCard:Z

.field private isDragSeekBar:Z

.field private loadingAnim:Landroid/animation/ObjectAnimator;

.field private final mClickListener:Landroid/view/View$OnClickListener;

.field private mClickTime:J

.field private final mDockCardItemMediaBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardItemMediaBinding;

.field private final mMediaCoverOrLyricBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaCoverOrLyricBinding;

.field private final mMediaEmptyBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaEmptyBinding;

.field private final mPlayPanelBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaPlayPanelBinding;

.field private newSongAudioSource:I


# direct methods
.method public constructor <init>(Landroid/view/View;)V
    .registers 5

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

.method static synthetic access$000(Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;)Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaEmptyBinding;
    .registers 1

    .line 61
    iget-object p0, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mMediaEmptyBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaEmptyBinding;

    return-object p0
.end method

.method static synthetic access$100(Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;Landroid/widget/TextView;I)V
    .registers 3

    .line 61
    invoke-direct {p0, p1, p2}, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->setFontTextSize(Landroid/widget/TextView;I)V

    return-void
.end method

.method static synthetic access$200(Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;)Lcom/hozonauto/netahome/dockcard/databinding/DockCardItemMediaBinding;
    .registers 1

    .line 61
    iget-object p0, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mDockCardItemMediaBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardItemMediaBinding;

    return-object p0
.end method

.method static synthetic access$300(Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;)Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaCoverOrLyricBinding;
    .registers 1

    .line 61
    iget-object p0, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mMediaCoverOrLyricBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaCoverOrLyricBinding;

    return-object p0
.end method

.method static synthetic access$402(Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;Z)Z
    .registers 2

    .line 61
    iput-boolean p1, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->isDragSeekBar:Z

    return p1
.end method

.method static synthetic access$500(Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;)J
    .registers 3

    .line 61
    iget-wide v0, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mClickTime:J

    return-wide v0
.end method

.method static synthetic access$502(Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;J)J
    .registers 3

    .line 61
    iput-wide p1, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mClickTime:J

    return-wide p1
.end method

.method static synthetic access$600(Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;)Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaPlayPanelBinding;
    .registers 1

    .line 61
    iget-object p0, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mPlayPanelBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaPlayPanelBinding;

    return-object p0
.end method

.method private initListener()V
    .registers 3
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "ClickableViewAccessibility"
        }
    .end annotation

    .line 249
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mDockCardItemMediaBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardItemMediaBinding;

    invoke-virtual {v0}, Lcom/hozonauto/netahome/dockcard/databinding/DockCardItemMediaBinding;->getRoot()Lcom/hozonauto/commonbase/widget/HzConstraintLayout;

    move-result-object v0

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mClickListener:Landroid/view/View$OnClickListener;

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 250
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mPlayPanelBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaPlayPanelBinding;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaPlayPanelBinding;->dockCardBtnPlayPause:Lcom/hozonauto/commonbase/widget/HzButton;

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mClickListener:Landroid/view/View$OnClickListener;

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 251
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mPlayPanelBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaPlayPanelBinding;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaPlayPanelBinding;->dockCardBtnPrevious:Lcom/hozonauto/commonbase/widget/HzButton;

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mClickListener:Landroid/view/View$OnClickListener;

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 252
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mPlayPanelBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaPlayPanelBinding;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaPlayPanelBinding;->dockCardBtnNext:Lcom/hozonauto/commonbase/widget/HzButton;

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mClickListener:Landroid/view/View$OnClickListener;

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 253
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mPlayPanelBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaPlayPanelBinding;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaPlayPanelBinding;->dockCardBtnLoop:Lcom/hozonauto/commonbase/widget/HzButton;

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mClickListener:Landroid/view/View$OnClickListener;

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 254
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mPlayPanelBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaPlayPanelBinding;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaPlayPanelBinding;->dockCardBtnList:Lcom/hozonauto/commonbase/widget/HzButton;

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mClickListener:Landroid/view/View$OnClickListener;

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 255
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mDockCardItemMediaBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardItemMediaBinding;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/databinding/DockCardItemMediaBinding;->dockCardBtnLyric:Lcom/hozonauto/commonbase/widget/HzButton;

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mClickListener:Landroid/view/View$OnClickListener;

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 256
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mMediaEmptyBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaEmptyBinding;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaEmptyBinding;->emptyBtn:Lcom/hozonauto/commonbase/widget/HzButton;

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mClickListener:Landroid/view/View$OnClickListener;

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 258
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mDockCardItemMediaBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardItemMediaBinding;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/databinding/DockCardItemMediaBinding;->ivSmallCover:Lcom/hozonauto/commonbase/widget/HzCircleImageView;

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mClickListener:Landroid/view/View$OnClickListener;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 259
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mMediaCoverOrLyricBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaCoverOrLyricBinding;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaCoverOrLyricBinding;->mediaCoverView:Lcom/hozonauto/netahome/dockcard/view/MediaCoverView;

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mClickListener:Landroid/view/View$OnClickListener;

    invoke-virtual {v0, v1}, Landroid/widget/RelativeLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 261
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mDockCardItemMediaBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardItemMediaBinding;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/databinding/DockCardItemMediaBinding;->seekBar:Lcom/hozonauto/commonbase/widget/HzSeekBar;

    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/-$$Lambda$DockCardMediaHolder$7d-o29wrcMoz1QdELeryre8DYCU;->INSTANCE:Lcom/hozonauto/netahome/dockcard/media/-$$Lambda$DockCardMediaHolder$7d-o29wrcMoz1QdELeryre8DYCU;

    invoke-virtual {v0, v1}, Landroid/widget/SeekBar;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 280
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mDockCardItemMediaBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardItemMediaBinding;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/databinding/DockCardItemMediaBinding;->seekBar:Lcom/hozonauto/commonbase/widget/HzSeekBar;

    new-instance v1, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder$4;

    invoke-direct {v1, p0}, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder$4;-><init>(Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;)V

    invoke-virtual {v0, v1}, Landroid/widget/SeekBar;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V

    return-void
.end method

.method private initMusicCardSize()V
    .registers 5

    .line 164
    invoke-static {}, Lcom/hozonauto/commonbase/utils/XNContextUtils;->getContext()Landroid/app/Application;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/Application;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v1, "muitiWindowSrSize"

    .line 165
    invoke-static {v1}, Landroid/provider/Settings$Global;->getUriFor(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    new-instance v2, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder$2;

    new-instance v3, Landroid/os/Handler;

    invoke-direct {v3}, Landroid/os/Handler;-><init>()V

    invoke-direct {v2, p0, v3}, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder$2;-><init>(Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;Landroid/os/Handler;)V

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v3, v2}, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V

    const/4 v0, 0x1

    .line 173
    invoke-virtual {p0, v0}, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->onMusicCardSizeChanged(Z)V

    return-void
.end method

.method private initNetEaseSource()V
    .registers 6

    .line 177
    invoke-static {}, Lcom/hozonauto/commonbase/utils/XNContextUtils;->getContext()Landroid/app/Application;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/Application;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v1, "netease_cloudmusic_installed"

    .line 178
    invoke-static {v1}, Landroid/provider/Settings$System;->getUriFor(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v2

    new-instance v3, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder$3;

    new-instance v4, Landroid/os/Handler;

    invoke-direct {v4}, Landroid/os/Handler;-><init>()V

    invoke-direct {v3, p0, v4, v0}, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder$3;-><init>(Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;Landroid/os/Handler;Landroid/content/ContentResolver;)V

    const/4 v4, 0x0

    invoke-virtual {v0, v2, v4, v3}, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V

    .line 200
    invoke-static {v0, v1}, Landroid/provider/Settings$System;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/4 v2, 0x0

    invoke-static {v0, v2}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->neteaseFlag(Ljava/lang/String;Z)V

    .line 201
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "initNetEaseSource init value="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "DockCardMediaHolder"

    invoke-static {v2, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 202
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;->getInstance()Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;

    move-result-object v1

    const-string v2, "1"

    invoke-static {v0, v2}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    invoke-virtual {v1, v0}, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;->setHasNetEaseSource(Z)V

    return-void
.end method

.method static synthetic lambda$initListener$1(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .registers 4

    .line 262
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;->getInstance()Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;

    move-result-object p0

    invoke-virtual {p0}, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;->getCurrentSourceType()I

    move-result p0

    const/4 p1, 0x0

    const/4 v0, 0x1

    const/16 v1, 0xa

    if-ne p0, v1, :cond_21

    .line 264
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/MediaManager;->getInstance()Lcom/hozonauto/netahome/dockcard/media/MediaManager;

    move-result-object v1

    invoke-virtual {v1, p0}, Lcom/hozonauto/netahome/dockcard/media/MediaManager;->getMediaInfo(I)Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;

    move-result-object p0

    if-eqz p0, :cond_20

    .line 265
    invoke-virtual {p0}, Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;->getSubType()I

    move-result p0

    if-ne p0, v0, :cond_1f

    goto :goto_20

    :cond_1f
    return p1

    :cond_20
    :goto_20
    return v0

    :cond_21
    const/4 v1, 0x5

    if-eq p0, v1, :cond_34

    const/16 v1, 0x8

    if-eq p0, v1, :cond_34

    const/4 v1, 0x6

    if-eq p0, v1, :cond_34

    const/4 v1, 0x2

    if-eq p0, v1, :cond_34

    const/16 v1, 0x9

    if-ne p0, v1, :cond_33

    goto :goto_34

    :cond_33
    return v0

    :cond_34
    :goto_34
    return p1
.end method

.method private setFontTextSize(Landroid/widget/TextView;I)V
    .registers 4
    .param p2    # I
        .annotation build Landroidx/annotation/DimenRes;
        .end annotation
    .end param

    .line 143
    invoke-static {}, Lcom/hozonauto/commonbase/utils/XNContextUtils;->getContext()Landroid/app/Application;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/Application;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0, p2}, Landroid/content/res/Resources;->getDimension(I)F

    move-result p2

    const/4 v0, 0x0

    invoke-virtual {p1, v0, p2}, Landroid/widget/TextView;->setTextSize(IF)V

    return-void
.end method

.method private stopBufferingState()V
    .registers 3

    .line 604
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->loadingAnim:Landroid/animation/ObjectAnimator;

    if-eqz v0, :cond_f

    invoke-virtual {v0}, Landroid/animation/ObjectAnimator;->isRunning()Z

    move-result v0

    if-eqz v0, :cond_f

    .line 605
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->loadingAnim:Landroid/animation/ObjectAnimator;

    invoke-virtual {v0}, Landroid/animation/ObjectAnimator;->cancel()V

    .line 607
    :cond_f
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mPlayPanelBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaPlayPanelBinding;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaPlayPanelBinding;->dockCardBtnPlayPause:Lcom/hozonauto/commonbase/widget/HzButton;

    invoke-virtual {v0}, Landroid/widget/Button;->getRotation()F

    move-result v0

    const/4 v1, 0x0

    cmpl-float v0, v0, v1

    if-eqz v0, :cond_23

    .line 609
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mPlayPanelBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaPlayPanelBinding;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaPlayPanelBinding;->dockCardBtnPlayPause:Lcom/hozonauto/commonbase/widget/HzButton;

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setRotation(F)V

    :cond_23
    return-void
.end method

.method private updateBigCardByLyric(Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;Z)V
    .registers 7

    .line 701
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mDockCardItemMediaBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardItemMediaBinding;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/databinding/DockCardItemMediaBinding;->tvMusicTitle:Lcom/hozonauto/commonbase/widget/HzTextView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setMarqueeRepeatLimit(I)V

    .line 702
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mDockCardItemMediaBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardItemMediaBinding;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/databinding/DockCardItemMediaBinding;->tvMusicTitle:Lcom/hozonauto/commonbase/widget/HzTextView;

    sget-object v2, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 703
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mDockCardItemMediaBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardItemMediaBinding;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/databinding/DockCardItemMediaBinding;->tvMusicTitle:Lcom/hozonauto/commonbase/widget/HzTextView;

    invoke-virtual {p1}, Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;->getTitle()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 704
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mDockCardItemMediaBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardItemMediaBinding;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/databinding/DockCardItemMediaBinding;->tvMusicSubtitle:Lcom/hozonauto/commonbase/widget/HzTextView;

    invoke-virtual {p1}, Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;->getArtist()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/16 v0, 0x8

    if-eqz p2, :cond_41

    .line 707
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mMediaCoverOrLyricBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaCoverOrLyricBinding;

    iget-object p1, p1, Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaCoverOrLyricBinding;->lyricView:Lcom/hozonauto/netahome/dockcard/view/LyricView;

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    .line 708
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mMediaCoverOrLyricBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaCoverOrLyricBinding;

    iget-object p1, p1, Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaCoverOrLyricBinding;->mediaCoverView:Lcom/hozonauto/netahome/dockcard/view/MediaCoverView;

    invoke-virtual {p1, v0}, Landroid/widget/RelativeLayout;->setVisibility(I)V

    .line 709
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mMediaCoverOrLyricBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaCoverOrLyricBinding;

    iget-object p1, p1, Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaCoverOrLyricBinding;->lyricProgressBar:Lcom/hozonauto/commonbase/widget/HzProgressBar;

    invoke-virtual {p1, v1}, Landroid/widget/ProgressBar;->setVisibility(I)V

    return-void

    .line 714
    :cond_41
    iget-object p2, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mMediaCoverOrLyricBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaCoverOrLyricBinding;

    iget-object p2, p2, Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaCoverOrLyricBinding;->lyricProgressBar:Lcom/hozonauto/commonbase/widget/HzProgressBar;

    invoke-virtual {p2, v0}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 716
    invoke-virtual {p1}, Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;->getLyricIndex()I

    move-result p2

    .line 717
    new-instance v2, Ljava/util/ArrayList;

    invoke-virtual {p1}, Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;->getLyricList()Ljava/util/List;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    if-ltz p2, :cond_81

    .line 718
    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_81

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v3

    if-lt p2, v3, :cond_64

    goto :goto_81

    .line 732
    :cond_64
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mMediaCoverOrLyricBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaCoverOrLyricBinding;

    iget-object p1, p1, Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaCoverOrLyricBinding;->mediaCoverView:Lcom/hozonauto/netahome/dockcard/view/MediaCoverView;

    invoke-virtual {p1, v0}, Landroid/widget/RelativeLayout;->setVisibility(I)V

    .line 733
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mMediaCoverOrLyricBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaCoverOrLyricBinding;

    iget-object p1, p1, Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaCoverOrLyricBinding;->lyricView:Lcom/hozonauto/netahome/dockcard/view/LyricView;

    invoke-virtual {p1, p2, v2}, Lcom/hozonauto/netahome/dockcard/view/LyricView;->setTextList(ILjava/util/List;)V

    .line 734
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mMediaCoverOrLyricBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaCoverOrLyricBinding;

    iget-object p1, p1, Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaCoverOrLyricBinding;->lyricView:Lcom/hozonauto/netahome/dockcard/view/LyricView;

    invoke-virtual {p1, v1}, Landroid/view/View;->setVisibility(I)V

    .line 735
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mDockCardItemMediaBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardItemMediaBinding;

    iget-object p1, p1, Lcom/hozonauto/netahome/dockcard/databinding/DockCardItemMediaBinding;->ivSmallCover:Lcom/hozonauto/commonbase/widget/HzCircleImageView;

    invoke-virtual {p1, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    return-void

    .line 720
    :cond_81
    :goto_81
    iget-object p2, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mMediaCoverOrLyricBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaCoverOrLyricBinding;

    iget-object p2, p2, Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaCoverOrLyricBinding;->lyricView:Lcom/hozonauto/netahome/dockcard/view/LyricView;

    invoke-virtual {p2, v0}, Landroid/view/View;->setVisibility(I)V

    .line 721
    iget-object p2, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mMediaCoverOrLyricBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaCoverOrLyricBinding;

    iget-object p2, p2, Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaCoverOrLyricBinding;->mediaCoverView:Lcom/hozonauto/netahome/dockcard/view/MediaCoverView;

    invoke-virtual {p2, v1}, Landroid/widget/RelativeLayout;->setVisibility(I)V

    .line 722
    iget-object p2, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mDockCardItemMediaBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardItemMediaBinding;

    iget-object p2, p2, Lcom/hozonauto/netahome/dockcard/databinding/DockCardItemMediaBinding;->ivSmallCover:Lcom/hozonauto/commonbase/widget/HzCircleImageView;

    invoke-virtual {p2, v0}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 724
    iget-object p2, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mDockCardItemMediaBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardItemMediaBinding;

    iget-object p2, p2, Lcom/hozonauto/netahome/dockcard/databinding/DockCardItemMediaBinding;->tvMusicTitle:Lcom/hozonauto/commonbase/widget/HzTextView;

    invoke-virtual {p2, v1}, Landroid/widget/TextView;->setMarqueeRepeatLimit(I)V

    .line 725
    iget-object p2, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mDockCardItemMediaBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardItemMediaBinding;

    iget-object p2, p2, Lcom/hozonauto/netahome/dockcard/databinding/DockCardItemMediaBinding;->tvMusicTitle:Lcom/hozonauto/commonbase/widget/HzTextView;

    sget-object v0, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {p2, v0}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 726
    iget-object p2, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mDockCardItemMediaBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardItemMediaBinding;

    iget-object p2, p2, Lcom/hozonauto/netahome/dockcard/databinding/DockCardItemMediaBinding;->tvMusicTitle:Lcom/hozonauto/commonbase/widget/HzTextView;

    invoke-virtual {p1}, Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;->getTitle()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 727
    iget-object p2, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mDockCardItemMediaBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardItemMediaBinding;

    iget-object p2, p2, Lcom/hozonauto/netahome/dockcard/databinding/DockCardItemMediaBinding;->tvMusicSubtitle:Lcom/hozonauto/commonbase/widget/HzTextView;

    invoke-virtual {p1}, Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;->getArtist()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method private updateEmptyView(I)V
    .registers 6

    .line 739
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mDockCardItemMediaBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardItemMediaBinding;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/databinding/DockCardItemMediaBinding;->rlSmallContent:Landroid/widget/RelativeLayout;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/RelativeLayout;->setVisibility(I)V

    .line 740
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mDockCardItemMediaBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardItemMediaBinding;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/databinding/DockCardItemMediaBinding;->rlMusicProgress:Landroid/widget/RelativeLayout;

    invoke-virtual {v0, v1}, Landroid/widget/RelativeLayout;->setVisibility(I)V

    .line 741
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mMediaCoverOrLyricBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaCoverOrLyricBinding;

    invoke-virtual {v0}, Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaCoverOrLyricBinding;->getRoot()Landroidx/constraintlayout/widget/ConstraintLayout;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->setVisibility(I)V

    .line 742
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mMediaEmptyBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaEmptyBinding;

    invoke-virtual {v0}, Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaEmptyBinding;->getRoot()Landroidx/constraintlayout/widget/ConstraintLayout;

    move-result-object v0

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Landroid/view/ViewGroup;->setVisibility(I)V

    .line 743
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mMediaCoverOrLyricBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaCoverOrLyricBinding;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaCoverOrLyricBinding;->mediaCoverView:Lcom/hozonauto/netahome/dockcard/view/MediaCoverView;

    invoke-virtual {v0}, Lcom/hozonauto/netahome/dockcard/view/MediaCoverView;->resetCoverAnim()V

    .line 744
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mMediaCoverOrLyricBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaCoverOrLyricBinding;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaCoverOrLyricBinding;->mediaCoverView:Lcom/hozonauto/netahome/dockcard/view/MediaCoverView;

    invoke-virtual {v0, v2}, Lcom/hozonauto/netahome/dockcard/view/MediaCoverView;->setPlaying(Z)V

    .line 746
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mDockCardItemMediaBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardItemMediaBinding;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/databinding/DockCardItemMediaBinding;->dockCardBtnLyric:Lcom/hozonauto/commonbase/widget/HzButton;

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setVisibility(I)V

    .line 747
    invoke-direct {p0}, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->stopBufferingState()V

    .line 748
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mPlayPanelBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaPlayPanelBinding;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaPlayPanelBinding;->dockCardBtnPlayPause:Lcom/hozonauto/commonbase/widget/HzButton;

    sget v3, Lcom/hozonauto/netahome/dockcard/R$drawable;->dock_card_button_play_selector:I

    invoke-virtual {v0, v3}, Lcom/hozonauto/commonbase/widget/HzButton;->setBackgroundResource(I)V

    const/4 v0, 0x2

    const/4 v3, 0x1

    if-eq p1, v3, :cond_236

    if-eq p1, v0, :cond_121

    packed-switch p1, :pswitch_data_386

    goto/16 :goto_233

    .line 762
    :pswitch_4f
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mPlayPanelBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaPlayPanelBinding;

    invoke-virtual {p1}, Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaPlayPanelBinding;->getRoot()Landroidx/constraintlayout/widget/ConstraintLayout;

    move-result-object p1

    invoke-virtual {p1, v1}, Landroid/view/ViewGroup;->setVisibility(I)V

    .line 763
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mMediaEmptyBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaEmptyBinding;

    iget-object p1, p1, Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaEmptyBinding;->emptyBtn:Lcom/hozonauto/commonbase/widget/HzButton;

    invoke-virtual {p1, v1}, Landroid/widget/Button;->setVisibility(I)V

    .line 764
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mMediaEmptyBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaEmptyBinding;

    iget-object p1, p1, Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaEmptyBinding;->emptyIv:Lcom/hozonauto/commonbase/widget/HzImageView;

    invoke-virtual {p1, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 765
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mMediaEmptyBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaEmptyBinding;

    iget-object p1, p1, Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaEmptyBinding;->emptyRlPlayer:Landroid/widget/RelativeLayout;

    invoke-virtual {p1, v2}, Landroid/widget/RelativeLayout;->setVisibility(I)V

    .line 766
    invoke-static {}, Lcom/hozonauto/commonbase/utils/XNContextUtils;->getContext()Landroid/app/Application;

    move-result-object p1

    sget v0, Lcom/hozonauto/netahome/dockcard/R$string;->text_notice_kradio:I

    invoke-virtual {p1, v0}, Landroid/app/Application;->getString(I)Ljava/lang/String;

    move-result-object p1

    goto/16 :goto_336

    .line 869
    :pswitch_79
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mPlayPanelBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaPlayPanelBinding;

    invoke-virtual {p1}, Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaPlayPanelBinding;->getRoot()Landroidx/constraintlayout/widget/ConstraintLayout;

    move-result-object p1

    invoke-virtual {p1, v1}, Landroid/view/ViewGroup;->setVisibility(I)V

    .line 870
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mMediaEmptyBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaEmptyBinding;

    iget-object p1, p1, Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaEmptyBinding;->emptyBtn:Lcom/hozonauto/commonbase/widget/HzButton;

    invoke-virtual {p1, v1}, Landroid/widget/Button;->setVisibility(I)V

    .line 871
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mMediaEmptyBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaEmptyBinding;

    iget-object p1, p1, Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaEmptyBinding;->emptyIv:Lcom/hozonauto/commonbase/widget/HzImageView;

    invoke-virtual {p1, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 872
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mMediaEmptyBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaEmptyBinding;

    iget-object p1, p1, Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaEmptyBinding;->emptyRlPlayer:Landroid/widget/RelativeLayout;

    invoke-virtual {p1, v2}, Landroid/widget/RelativeLayout;->setVisibility(I)V

    .line 873
    invoke-static {}, Lcom/hozonauto/commonbase/utils/XNContextUtils;->getContext()Landroid/app/Application;

    move-result-object p1

    sget v0, Lcom/hozonauto/netahome/dockcard/R$string;->text_notice_bilibili:I

    invoke-virtual {p1, v0}, Landroid/app/Application;->getString(I)Ljava/lang/String;

    move-result-object p1

    goto/16 :goto_336

    .line 861
    :pswitch_a3
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mPlayPanelBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaPlayPanelBinding;

    invoke-virtual {p1}, Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaPlayPanelBinding;->getRoot()Landroidx/constraintlayout/widget/ConstraintLayout;

    move-result-object p1

    invoke-virtual {p1, v1}, Landroid/view/ViewGroup;->setVisibility(I)V

    .line 862
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mMediaEmptyBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaEmptyBinding;

    iget-object p1, p1, Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaEmptyBinding;->emptyBtn:Lcom/hozonauto/commonbase/widget/HzButton;

    invoke-virtual {p1, v1}, Landroid/widget/Button;->setVisibility(I)V

    .line 863
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mMediaEmptyBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaEmptyBinding;

    iget-object p1, p1, Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaEmptyBinding;->emptyIv:Lcom/hozonauto/commonbase/widget/HzImageView;

    invoke-virtual {p1, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 864
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mMediaEmptyBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaEmptyBinding;

    iget-object p1, p1, Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaEmptyBinding;->emptyRlPlayer:Landroid/widget/RelativeLayout;

    invoke-virtual {p1, v2}, Landroid/widget/RelativeLayout;->setVisibility(I)V

    .line 865
    invoke-static {}, Lcom/hozonauto/commonbase/utils/XNContextUtils;->getContext()Landroid/app/Application;

    move-result-object p1

    sget v0, Lcom/hozonauto/netahome/dockcard/R$string;->text_notice_vohico:I

    invoke-virtual {p1, v0}, Landroid/app/Application;->getString(I)Ljava/lang/String;

    move-result-object p1

    goto/16 :goto_336

    .line 770
    :pswitch_cd
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mPlayPanelBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaPlayPanelBinding;

    invoke-virtual {p1}, Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaPlayPanelBinding;->getRoot()Landroidx/constraintlayout/widget/ConstraintLayout;

    move-result-object p1

    invoke-virtual {p1, v1}, Landroid/view/ViewGroup;->setVisibility(I)V

    .line 771
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mMediaEmptyBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaEmptyBinding;

    iget-object p1, p1, Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaEmptyBinding;->emptyBtn:Lcom/hozonauto/commonbase/widget/HzButton;

    invoke-virtual {p1, v1}, Landroid/widget/Button;->setVisibility(I)V

    .line 772
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mMediaEmptyBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaEmptyBinding;

    iget-object p1, p1, Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaEmptyBinding;->emptyIv:Lcom/hozonauto/commonbase/widget/HzImageView;

    invoke-virtual {p1, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 773
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mMediaEmptyBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaEmptyBinding;

    iget-object p1, p1, Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaEmptyBinding;->emptyRlPlayer:Landroid/widget/RelativeLayout;

    invoke-virtual {p1, v2}, Landroid/widget/RelativeLayout;->setVisibility(I)V

    .line 774
    invoke-static {}, Lcom/hozonauto/commonbase/utils/XNContextUtils;->getContext()Landroid/app/Application;

    move-result-object p1

    sget v0, Lcom/hozonauto/netahome/dockcard/R$string;->text_notice_xima:I

    invoke-virtual {p1, v0}, Landroid/app/Application;->getString(I)Ljava/lang/String;

    move-result-object p1

    goto/16 :goto_336

    .line 754
    :pswitch_f7
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mPlayPanelBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaPlayPanelBinding;

    invoke-virtual {p1}, Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaPlayPanelBinding;->getRoot()Landroidx/constraintlayout/widget/ConstraintLayout;

    move-result-object p1

    invoke-virtual {p1, v1}, Landroid/view/ViewGroup;->setVisibility(I)V

    .line 755
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mMediaEmptyBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaEmptyBinding;

    iget-object p1, p1, Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaEmptyBinding;->emptyBtn:Lcom/hozonauto/commonbase/widget/HzButton;

    invoke-virtual {p1, v1}, Landroid/widget/Button;->setVisibility(I)V

    .line 756
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mMediaEmptyBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaEmptyBinding;

    iget-object p1, p1, Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaEmptyBinding;->emptyIv:Lcom/hozonauto/commonbase/widget/HzImageView;

    invoke-virtual {p1, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 757
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mMediaEmptyBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaEmptyBinding;

    iget-object p1, p1, Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaEmptyBinding;->emptyRlPlayer:Landroid/widget/RelativeLayout;

    invoke-virtual {p1, v2}, Landroid/widget/RelativeLayout;->setVisibility(I)V

    .line 758
    invoke-static {}, Lcom/hozonauto/commonbase/utils/XNContextUtils;->getContext()Landroid/app/Application;

    move-result-object p1

    sget v0, Lcom/hozonauto/netahome/dockcard/R$string;->text_notice_qq:I

    invoke-virtual {p1, v0}, Landroid/app/Application;->getString(I)Ljava/lang/String;

    move-result-object p1

    goto/16 :goto_336

    .line 821
    :cond_121
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mMediaEmptyBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaEmptyBinding;

    iget-object p1, p1, Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaEmptyBinding;->emptyBtn:Lcom/hozonauto/commonbase/widget/HzButton;

    invoke-virtual {p1, v1}, Landroid/widget/Button;->setVisibility(I)V

    .line 822
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->getInstance()Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;

    move-result-object p1

    invoke-virtual {p1}, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->getUsbConnectState()I

    move-result p1

    const/16 v0, 0xa

    if-ne p1, v0, :cond_160

    .line 824
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mPlayPanelBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaPlayPanelBinding;

    invoke-virtual {p1}, Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaPlayPanelBinding;->getRoot()Landroidx/constraintlayout/widget/ConstraintLayout;

    move-result-object p1

    invoke-virtual {p1, v1}, Landroid/view/ViewGroup;->setVisibility(I)V

    .line 825
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mMediaEmptyBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaEmptyBinding;

    iget-object p1, p1, Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaEmptyBinding;->emptyRlPlayer:Landroid/widget/RelativeLayout;

    invoke-virtual {p1, v1}, Landroid/widget/RelativeLayout;->setVisibility(I)V

    .line 826
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mMediaEmptyBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaEmptyBinding;

    iget-object p1, p1, Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaEmptyBinding;->emptyIv:Lcom/hozonauto/commonbase/widget/HzImageView;

    sget v0, Lcom/hozonauto/netahome/dockcard/R$drawable;->ic_music_empty_usb:I

    invoke-virtual {p1, v0}, Lcom/hozonauto/commonbase/widget/HzImageView;->setImageResource(I)V

    .line 827
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mMediaEmptyBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaEmptyBinding;

    iget-object p1, p1, Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaEmptyBinding;->emptyIv:Lcom/hozonauto/commonbase/widget/HzImageView;

    invoke-virtual {p1, v2}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 828
    invoke-static {}, Lcom/hozonauto/commonbase/utils/XNContextUtils;->getContext()Landroid/app/Application;

    move-result-object p1

    sget v0, Lcom/hozonauto/netahome/dockcard/R$string;->text_usb_disconnected:I

    invoke-virtual {p1, v0}, Landroid/app/Application;->getString(I)Ljava/lang/String;

    move-result-object p1

    goto/16 :goto_336

    :cond_160
    const/16 v0, 0xc

    if-ne p1, v0, :cond_190

    .line 830
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mPlayPanelBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaPlayPanelBinding;

    invoke-virtual {p1}, Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaPlayPanelBinding;->getRoot()Landroidx/constraintlayout/widget/ConstraintLayout;

    move-result-object p1

    invoke-virtual {p1, v1}, Landroid/view/ViewGroup;->setVisibility(I)V

    .line 831
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mMediaEmptyBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaEmptyBinding;

    iget-object p1, p1, Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaEmptyBinding;->emptyRlPlayer:Landroid/widget/RelativeLayout;

    invoke-virtual {p1, v1}, Landroid/widget/RelativeLayout;->setVisibility(I)V

    .line 832
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mMediaEmptyBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaEmptyBinding;

    iget-object p1, p1, Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaEmptyBinding;->emptyIv:Lcom/hozonauto/commonbase/widget/HzImageView;

    sget v0, Lcom/hozonauto/netahome/dockcard/R$drawable;->ic_music_empty_usb:I

    invoke-virtual {p1, v0}, Lcom/hozonauto/commonbase/widget/HzImageView;->setImageResource(I)V

    .line 833
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mMediaEmptyBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaEmptyBinding;

    iget-object p1, p1, Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaEmptyBinding;->emptyIv:Lcom/hozonauto/commonbase/widget/HzImageView;

    invoke-virtual {p1, v2}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 834
    invoke-static {}, Lcom/hozonauto/commonbase/utils/XNContextUtils;->getContext()Landroid/app/Application;

    move-result-object p1

    sget v0, Lcom/hozonauto/netahome/dockcard/R$string;->text_usb_scanning:I

    invoke-virtual {p1, v0}, Landroid/app/Application;->getString(I)Ljava/lang/String;

    move-result-object p1

    goto/16 :goto_336

    :cond_190
    const/16 v0, 0xd

    if-ne p1, v0, :cond_1b7

    .line 836
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mPlayPanelBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaPlayPanelBinding;

    invoke-virtual {p1}, Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaPlayPanelBinding;->getRoot()Landroidx/constraintlayout/widget/ConstraintLayout;

    move-result-object p1

    invoke-virtual {p1, v1}, Landroid/view/ViewGroup;->setVisibility(I)V

    .line 837
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mMediaEmptyBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaEmptyBinding;

    iget-object p1, p1, Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaEmptyBinding;->emptyIv:Lcom/hozonauto/commonbase/widget/HzImageView;

    invoke-virtual {p1, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 838
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mMediaEmptyBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaEmptyBinding;

    iget-object p1, p1, Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaEmptyBinding;->emptyRlPlayer:Landroid/widget/RelativeLayout;

    invoke-virtual {p1, v2}, Landroid/widget/RelativeLayout;->setVisibility(I)V

    .line 839
    invoke-static {}, Lcom/hozonauto/commonbase/utils/XNContextUtils;->getContext()Landroid/app/Application;

    move-result-object p1

    sget v0, Lcom/hozonauto/netahome/dockcard/R$string;->text_usb_no_music:I

    invoke-virtual {p1, v0}, Landroid/app/Application;->getString(I)Ljava/lang/String;

    move-result-object p1

    goto/16 :goto_336

    :cond_1b7
    const/16 v0, 0xe

    if-ne p1, v0, :cond_233

    .line 841
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mPlayPanelBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaPlayPanelBinding;

    invoke-virtual {p1}, Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaPlayPanelBinding;->getRoot()Landroidx/constraintlayout/widget/ConstraintLayout;

    move-result-object p1

    invoke-virtual {p1, v2}, Landroid/view/ViewGroup;->setVisibility(I)V

    .line 842
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->getInstance()Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;

    move-result-object p1

    invoke-virtual {p1}, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->getUsbRepeatMode()I

    move-result p1

    invoke-direct {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->updateRepeatModeView(I)V

    .line 843
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mPlayPanelBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaPlayPanelBinding;

    iget-object p1, p1, Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaPlayPanelBinding;->dockCardBtnLoop:Lcom/hozonauto/commonbase/widget/HzButton;

    invoke-virtual {p1, v2}, Landroid/widget/Button;->setVisibility(I)V

    .line 844
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mPlayPanelBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaPlayPanelBinding;

    iget-object p1, p1, Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaPlayPanelBinding;->dockCardBtnList:Lcom/hozonauto/commonbase/widget/HzButton;

    invoke-virtual {p1, v2}, Landroid/widget/Button;->setVisibility(I)V

    .line 845
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mDockCardItemMediaBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardItemMediaBinding;

    iget-object p1, p1, Lcom/hozonauto/netahome/dockcard/databinding/DockCardItemMediaBinding;->dockCardBtnLyric:Lcom/hozonauto/commonbase/widget/HzButton;

    invoke-virtual {p1, v2}, Landroid/widget/Button;->setVisibility(I)V

    .line 846
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mPlayPanelBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaPlayPanelBinding;

    iget-object p1, p1, Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaPlayPanelBinding;->dockCardBtnPrevious:Lcom/hozonauto/commonbase/widget/HzButton;

    invoke-virtual {p1, v3}, Landroid/widget/Button;->setEnabled(Z)V

    .line 847
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mPlayPanelBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaPlayPanelBinding;

    iget-object p1, p1, Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaPlayPanelBinding;->dockCardBtnNext:Lcom/hozonauto/commonbase/widget/HzButton;

    invoke-virtual {p1, v3}, Landroid/widget/Button;->setEnabled(Z)V

    .line 848
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mPlayPanelBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaPlayPanelBinding;

    iget-object p1, p1, Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaPlayPanelBinding;->dockCardBtnLoop:Lcom/hozonauto/commonbase/widget/HzButton;

    invoke-virtual {p1, v2}, Landroid/widget/Button;->setEnabled(Z)V

    .line 849
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mPlayPanelBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaPlayPanelBinding;

    iget-object p1, p1, Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaPlayPanelBinding;->dockCardBtnList:Lcom/hozonauto/commonbase/widget/HzButton;

    invoke-virtual {p1, v2}, Landroid/widget/Button;->setEnabled(Z)V

    .line 850
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mDockCardItemMediaBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardItemMediaBinding;

    iget-object p1, p1, Lcom/hozonauto/netahome/dockcard/databinding/DockCardItemMediaBinding;->dockCardBtnLyric:Lcom/hozonauto/commonbase/widget/HzButton;

    invoke-virtual {p1, v2}, Landroid/widget/Button;->setEnabled(Z)V

    .line 852
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mPlayPanelBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaPlayPanelBinding;

    iget-object p1, p1, Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaPlayPanelBinding;->dockCardBtnPlayPause:Lcom/hozonauto/commonbase/widget/HzButton;

    sget v0, Lcom/hozonauto/netahome/dockcard/R$drawable;->dock_card_button_play_selector:I

    invoke-virtual {p1, v0}, Lcom/hozonauto/commonbase/widget/HzButton;->setBackgroundResource(I)V

    .line 853
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mPlayPanelBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaPlayPanelBinding;

    iget-object p1, p1, Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaPlayPanelBinding;->dockCardBtnList:Lcom/hozonauto/commonbase/widget/HzButton;

    sget v0, Lcom/hozonauto/netahome/dockcard/R$drawable;->dock_card_button_list:I

    invoke-virtual {p1, v0}, Lcom/hozonauto/commonbase/widget/HzButton;->setBackgroundResource(I)V

    .line 854
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mMediaEmptyBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaEmptyBinding;

    iget-object p1, p1, Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaEmptyBinding;->emptyIv:Lcom/hozonauto/commonbase/widget/HzImageView;

    invoke-virtual {p1, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 855
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mMediaEmptyBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaEmptyBinding;

    iget-object p1, p1, Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaEmptyBinding;->emptyRlPlayer:Landroid/widget/RelativeLayout;

    invoke-virtual {p1, v2}, Landroid/widget/RelativeLayout;->setVisibility(I)V

    .line 856
    invoke-static {}, Lcom/hozonauto/commonbase/utils/XNContextUtils;->getContext()Landroid/app/Application;

    move-result-object p1

    sget v0, Lcom/hozonauto/netahome/dockcard/R$string;->text_unknown_song:I

    invoke-virtual {p1, v0}, Landroid/app/Application;->getString(I)Ljava/lang/String;

    move-result-object p1

    goto/16 :goto_336

    :cond_233
    :goto_233
    const/4 p1, 0x0

    goto/16 :goto_336

    .line 778
    :cond_236
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->getInstance()Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;

    move-result-object p1

    invoke-virtual {p1}, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->getBtConnectState()I

    move-result p1

    if-nez p1, :cond_2b5

    .line 780
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mPlayPanelBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaPlayPanelBinding;

    invoke-virtual {p1}, Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaPlayPanelBinding;->getRoot()Landroidx/constraintlayout/widget/ConstraintLayout;

    move-result-object p1

    invoke-virtual {p1, v1}, Landroid/view/ViewGroup;->setVisibility(I)V

    .line 781
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mMediaEmptyBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaEmptyBinding;

    iget-object p1, p1, Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaEmptyBinding;->emptyBtn:Lcom/hozonauto/commonbase/widget/HzButton;

    invoke-virtual {p1, v2}, Landroid/widget/Button;->setVisibility(I)V

    .line 782
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mMediaEmptyBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaEmptyBinding;

    iget-object p1, p1, Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaEmptyBinding;->emptyRlPlayer:Landroid/widget/RelativeLayout;

    invoke-virtual {p1, v1}, Landroid/widget/RelativeLayout;->setVisibility(I)V

    .line 783
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mMediaEmptyBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaEmptyBinding;

    iget-object p1, p1, Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaEmptyBinding;->emptyIv:Lcom/hozonauto/commonbase/widget/HzImageView;

    sget v0, Lcom/hozonauto/netahome/dockcard/R$drawable;->ic_music_empty_bt:I

    invoke-virtual {p1, v0}, Lcom/hozonauto/commonbase/widget/HzImageView;->setImageResource(I)V

    .line 784
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mMediaEmptyBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaEmptyBinding;

    iget-object p1, p1, Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaEmptyBinding;->emptyIv:Lcom/hozonauto/commonbase/widget/HzImageView;

    invoke-virtual {p1, v2}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 785
    invoke-static {}, Lcom/hozonauto/commonbase/utils/XNContextUtils;->getContext()Landroid/app/Application;

    move-result-object p1

    sget v0, Lcom/hozonauto/netahome/dockcard/R$string;->text_bt_disconnected:I

    invoke-virtual {p1, v0}, Landroid/app/Application;->getString(I)Ljava/lang/String;

    move-result-object p1

    .line 786
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mMediaEmptyBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaEmptyBinding;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaEmptyBinding;->guideLineBtn:Landroidx/constraintlayout/widget/Guideline;

    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroidx/constraintlayout/widget/ConstraintLayout$LayoutParams;

    .line 787
    iget-boolean v2, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->isBigMusicCard:Z

    if-eqz v2, :cond_29a

    .line 788
    invoke-static {}, Lcom/hozonauto/commonbase/utils/XNContextUtils;->getContext()Landroid/app/Application;

    move-result-object v2

    invoke-virtual {v2}, Landroid/app/Application;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    sget v3, Lcom/hozonauto/netahome/dockcard/R$dimen;->px_37:I

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v2

    .line 789
    iget v0, v0, Landroidx/constraintlayout/widget/ConstraintLayout$LayoutParams;->guideEnd:I

    if-eq v0, v2, :cond_336

    .line 790
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mMediaEmptyBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaEmptyBinding;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaEmptyBinding;->guideLineBtn:Landroidx/constraintlayout/widget/Guideline;

    invoke-virtual {v0, v2}, Landroidx/constraintlayout/widget/Guideline;->setGuidelineEnd(I)V

    goto/16 :goto_336

    .line 793
    :cond_29a
    invoke-static {}, Lcom/hozonauto/commonbase/utils/XNContextUtils;->getContext()Landroid/app/Application;

    move-result-object v2

    invoke-virtual {v2}, Landroid/app/Application;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    sget v3, Lcom/hozonauto/netahome/dockcard/R$dimen;->px_16:I

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v2

    .line 794
    iget v0, v0, Landroidx/constraintlayout/widget/ConstraintLayout$LayoutParams;->guideEnd:I

    if-eq v0, v2, :cond_336

    .line 795
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mMediaEmptyBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaEmptyBinding;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaEmptyBinding;->guideLineBtn:Landroidx/constraintlayout/widget/Guideline;

    invoke-virtual {v0, v2}, Landroidx/constraintlayout/widget/Guideline;->setGuidelineEnd(I)V

    goto/16 :goto_336

    :cond_2b5
    if-ne p1, v0, :cond_2e9

    .line 799
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mPlayPanelBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaPlayPanelBinding;

    invoke-virtual {p1}, Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaPlayPanelBinding;->getRoot()Landroidx/constraintlayout/widget/ConstraintLayout;

    move-result-object p1

    invoke-virtual {p1, v1}, Landroid/view/ViewGroup;->setVisibility(I)V

    .line 800
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mMediaEmptyBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaEmptyBinding;

    iget-object p1, p1, Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaEmptyBinding;->emptyBtn:Lcom/hozonauto/commonbase/widget/HzButton;

    invoke-virtual {p1, v1}, Landroid/widget/Button;->setVisibility(I)V

    .line 801
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mMediaEmptyBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaEmptyBinding;

    iget-object p1, p1, Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaEmptyBinding;->emptyRlPlayer:Landroid/widget/RelativeLayout;

    invoke-virtual {p1, v1}, Landroid/widget/RelativeLayout;->setVisibility(I)V

    .line 802
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mMediaEmptyBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaEmptyBinding;

    iget-object p1, p1, Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaEmptyBinding;->emptyIv:Lcom/hozonauto/commonbase/widget/HzImageView;

    sget v0, Lcom/hozonauto/netahome/dockcard/R$drawable;->ic_music_empty_bt:I

    invoke-virtual {p1, v0}, Lcom/hozonauto/commonbase/widget/HzImageView;->setImageResource(I)V

    .line 803
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mMediaEmptyBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaEmptyBinding;

    iget-object p1, p1, Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaEmptyBinding;->emptyIv:Lcom/hozonauto/commonbase/widget/HzImageView;

    invoke-virtual {p1, v2}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 804
    invoke-static {}, Lcom/hozonauto/commonbase/utils/XNContextUtils;->getContext()Landroid/app/Application;

    move-result-object p1

    sget v0, Lcom/hozonauto/netahome/dockcard/R$string;->text_bt_connecting:I

    invoke-virtual {p1, v0}, Landroid/app/Application;->getString(I)Ljava/lang/String;

    move-result-object p1

    goto :goto_336

    .line 806
    :cond_2e9
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mMediaEmptyBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaEmptyBinding;

    iget-object p1, p1, Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaEmptyBinding;->emptyBtn:Lcom/hozonauto/commonbase/widget/HzButton;

    invoke-virtual {p1, v1}, Landroid/widget/Button;->setVisibility(I)V

    .line 807
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mPlayPanelBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaPlayPanelBinding;

    invoke-virtual {p1}, Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaPlayPanelBinding;->getRoot()Landroidx/constraintlayout/widget/ConstraintLayout;

    move-result-object p1

    invoke-virtual {p1, v2}, Landroid/view/ViewGroup;->setVisibility(I)V

    .line 808
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mPlayPanelBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaPlayPanelBinding;

    iget-object p1, p1, Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaPlayPanelBinding;->dockCardBtnPrevious:Lcom/hozonauto/commonbase/widget/HzButton;

    invoke-virtual {p1, v3}, Landroid/widget/Button;->setEnabled(Z)V

    .line 809
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mPlayPanelBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaPlayPanelBinding;

    iget-object p1, p1, Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaPlayPanelBinding;->dockCardBtnNext:Lcom/hozonauto/commonbase/widget/HzButton;

    invoke-virtual {p1, v3}, Landroid/widget/Button;->setEnabled(Z)V

    .line 810
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mPlayPanelBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaPlayPanelBinding;

    iget-object p1, p1, Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaPlayPanelBinding;->dockCardBtnLoop:Lcom/hozonauto/commonbase/widget/HzButton;

    invoke-virtual {p1, v1}, Landroid/widget/Button;->setVisibility(I)V

    .line 811
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mPlayPanelBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaPlayPanelBinding;

    iget-object p1, p1, Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaPlayPanelBinding;->dockCardBtnList:Lcom/hozonauto/commonbase/widget/HzButton;

    invoke-virtual {p1, v1}, Landroid/widget/Button;->setVisibility(I)V

    .line 813
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mPlayPanelBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaPlayPanelBinding;

    iget-object p1, p1, Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaPlayPanelBinding;->dockCardBtnPlayPause:Lcom/hozonauto/commonbase/widget/HzButton;

    sget v0, Lcom/hozonauto/netahome/dockcard/R$drawable;->dock_card_button_play_selector:I

    invoke-virtual {p1, v0}, Lcom/hozonauto/commonbase/widget/HzButton;->setBackgroundResource(I)V

    .line 814
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mMediaEmptyBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaEmptyBinding;

    iget-object p1, p1, Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaEmptyBinding;->emptyIv:Lcom/hozonauto/commonbase/widget/HzImageView;

    invoke-virtual {p1, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 815
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mMediaEmptyBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaEmptyBinding;

    iget-object p1, p1, Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaEmptyBinding;->emptyRlPlayer:Landroid/widget/RelativeLayout;

    invoke-virtual {p1, v2}, Landroid/widget/RelativeLayout;->setVisibility(I)V

    .line 816
    invoke-static {}, Lcom/hozonauto/commonbase/utils/XNContextUtils;->getContext()Landroid/app/Application;

    move-result-object p1

    sget v0, Lcom/hozonauto/netahome/dockcard/R$string;->text_unknown_song:I

    invoke-virtual {p1, v0}, Landroid/app/Application;->getString(I)Ljava/lang/String;

    move-result-object p1

    .line 879
    :cond_336
    :goto_336
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mMediaEmptyBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaEmptyBinding;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaEmptyBinding;->emptyTv:Lcom/hozonauto/commonbase/widget/HzTextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 881
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mMediaEmptyBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaEmptyBinding;

    iget-object p1, p1, Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaEmptyBinding;->guideLineTv:Landroidx/constraintlayout/widget/Guideline;

    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p1

    check-cast p1, Landroidx/constraintlayout/widget/ConstraintLayout$LayoutParams;

    .line 882
    iget-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->isBigMusicCard:Z

    if-eqz v0, :cond_365

    .line 883
    invoke-static {}, Lcom/hozonauto/commonbase/utils/XNContextUtils;->getContext()Landroid/app/Application;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/Application;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v1, Lcom/hozonauto/netahome/dockcard/R$dimen;->px_78:I

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v0

    .line 884
    iget p1, p1, Landroidx/constraintlayout/widget/ConstraintLayout$LayoutParams;->guideEnd:I

    if-eq p1, v0, :cond_385

    .line 885
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mMediaEmptyBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaEmptyBinding;

    iget-object p1, p1, Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaEmptyBinding;->guideLineTv:Landroidx/constraintlayout/widget/Guideline;

    invoke-virtual {p1, v0}, Landroidx/constraintlayout/widget/Guideline;->setGuidelineEnd(I)V

    goto :goto_385

    .line 888
    :cond_365
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mMediaEmptyBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaEmptyBinding;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaEmptyBinding;->emptyIv:Lcom/hozonauto/commonbase/widget/HzImageView;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 889
    invoke-static {}, Lcom/hozonauto/commonbase/utils/XNContextUtils;->getContext()Landroid/app/Application;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/Application;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v1, Lcom/hozonauto/netahome/dockcard/R$dimen;->px_51:I

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v0

    .line 890
    iget p1, p1, Landroidx/constraintlayout/widget/ConstraintLayout$LayoutParams;->guideEnd:I

    if-eq p1, v0, :cond_385

    .line 891
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mMediaEmptyBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaEmptyBinding;

    iget-object p1, p1, Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaEmptyBinding;->guideLineTv:Landroidx/constraintlayout/widget/Guideline;

    invoke-virtual {p1, v0}, Landroidx/constraintlayout/widget/Guideline;->setGuidelineEnd(I)V

    :cond_385
    :goto_385
    return-void

    :pswitch_data_386
    .packed-switch 0x5
        :pswitch_f7
        :pswitch_cd
        :pswitch_a3
        :pswitch_f7
        :pswitch_79
        :pswitch_4f
    .end packed-switch
.end method

.method private updateFavStateView(Z)V
    .registers 3

    if-eqz p1, :cond_5

    .line 927
    sget p1, Lcom/hozonauto/netahome/dockcard/R$drawable;->dock_card_button_collect:I

    goto :goto_7

    :cond_5
    sget p1, Lcom/hozonauto/netahome/dockcard/R$drawable;->dock_card_button_uncollect:I

    .line 928
    :goto_7
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mPlayPanelBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaPlayPanelBinding;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaPlayPanelBinding;->dockCardBtnList:Lcom/hozonauto/commonbase/widget/HzButton;

    invoke-virtual {v0, p1}, Lcom/hozonauto/commonbase/widget/HzButton;->setBackgroundResource(I)V

    return-void
.end method

.method private updatePlayState(ILcom/hozonauto/netahome/dockcard/media/CardMediaInfo;)V
    .registers 7

    const/4 v0, 0x0

    const/4 v1, 0x1

    const/4 v2, 0x5

    if-eq p1, v2, :cond_3b

    const/4 v2, 0x6

    if-eq p1, v2, :cond_3b

    const/16 v2, 0x9

    if-eq p1, v2, :cond_3b

    const/16 v2, 0xa

    if-eq p1, v2, :cond_3b

    .line 566
    invoke-direct {p0}, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->stopBufferingState()V

    .line 567
    invoke-virtual {p2}, Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;->isPlaying()Z

    move-result p1

    if-eqz p1, :cond_2a

    .line 568
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mPlayPanelBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaPlayPanelBinding;

    iget-object p1, p1, Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaPlayPanelBinding;->dockCardBtnPlayPause:Lcom/hozonauto/commonbase/widget/HzButton;

    sget p2, Lcom/hozonauto/netahome/dockcard/R$drawable;->dock_card_button_pause_selector:I

    invoke-virtual {p1, p2}, Lcom/hozonauto/commonbase/widget/HzButton;->setBackgroundResource(I)V

    .line 569
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mMediaCoverOrLyricBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaCoverOrLyricBinding;

    iget-object p1, p1, Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaCoverOrLyricBinding;->mediaCoverView:Lcom/hozonauto/netahome/dockcard/view/MediaCoverView;

    invoke-virtual {p1, v1}, Lcom/hozonauto/netahome/dockcard/view/MediaCoverView;->setPlaying(Z)V

    goto :goto_3a

    .line 571
    :cond_2a
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mPlayPanelBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaPlayPanelBinding;

    iget-object p1, p1, Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaPlayPanelBinding;->dockCardBtnPlayPause:Lcom/hozonauto/commonbase/widget/HzButton;

    sget p2, Lcom/hozonauto/netahome/dockcard/R$drawable;->dock_card_button_play_selector:I

    invoke-virtual {p1, p2}, Lcom/hozonauto/commonbase/widget/HzButton;->setBackgroundResource(I)V

    .line 572
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mMediaCoverOrLyricBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaCoverOrLyricBinding;

    iget-object p1, p1, Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaCoverOrLyricBinding;->mediaCoverView:Lcom/hozonauto/netahome/dockcard/view/MediaCoverView;

    invoke-virtual {p1, v0}, Lcom/hozonauto/netahome/dockcard/view/MediaCoverView;->setPlaying(Z)V

    :goto_3a
    return-void

    .line 577
    :cond_3b
    invoke-virtual {p2}, Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;->getNewPlayState()I

    move-result p1

    if-ne p1, v1, :cond_55

    .line 579
    invoke-direct {p0}, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->stopBufferingState()V

    .line 580
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mPlayPanelBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaPlayPanelBinding;

    iget-object p1, p1, Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaPlayPanelBinding;->dockCardBtnPlayPause:Lcom/hozonauto/commonbase/widget/HzButton;

    sget p2, Lcom/hozonauto/netahome/dockcard/R$drawable;->dock_card_button_pause_selector:I

    invoke-virtual {p1, p2}, Lcom/hozonauto/commonbase/widget/HzButton;->setBackgroundResource(I)V

    .line 581
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mMediaCoverOrLyricBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaCoverOrLyricBinding;

    iget-object p1, p1, Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaCoverOrLyricBinding;->mediaCoverView:Lcom/hozonauto/netahome/dockcard/view/MediaCoverView;

    invoke-virtual {p1, v1}, Lcom/hozonauto/netahome/dockcard/view/MediaCoverView;->setPlaying(Z)V

    goto :goto_b8

    :cond_55
    const/4 p2, 0x3

    if-ne p1, p2, :cond_a5

    .line 583
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mPlayPanelBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaPlayPanelBinding;

    iget-object p1, p1, Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaPlayPanelBinding;->dockCardBtnPlayPause:Lcom/hozonauto/commonbase/widget/HzButton;

    sget p2, Lcom/hozonauto/netahome/dockcard/R$drawable;->ic_launcher_music_loading:I

    invoke-virtual {p1, p2}, Lcom/hozonauto/commonbase/widget/HzButton;->setBackgroundResource(I)V

    .line 584
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mMediaCoverOrLyricBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaCoverOrLyricBinding;

    iget-object p1, p1, Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaCoverOrLyricBinding;->mediaCoverView:Lcom/hozonauto/netahome/dockcard/view/MediaCoverView;

    invoke-virtual {p1, v0}, Lcom/hozonauto/netahome/dockcard/view/MediaCoverView;->setPlaying(Z)V

    .line 585
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->loadingAnim:Landroid/animation/ObjectAnimator;

    if-nez p1, :cond_97

    .line 586
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mPlayPanelBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaPlayPanelBinding;

    iget-object p1, p1, Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaPlayPanelBinding;->dockCardBtnPlayPause:Lcom/hozonauto/commonbase/widget/HzButton;

    const/4 p2, 0x2

    new-array p2, p2, [F

    fill-array-data p2, :array_ba

    const-string v0, "rotation"

    invoke-static {p1, v0, p2}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object p1

    const-wide/16 v2, 0xbb8

    .line 587
    invoke-virtual {p1, v2, v3}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    move-result-object p1

    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->loadingAnim:Landroid/animation/ObjectAnimator;

    .line 588
    new-instance p2, Landroid/view/animation/LinearInterpolator;

    invoke-direct {p2}, Landroid/view/animation/LinearInterpolator;-><init>()V

    invoke-virtual {p1, p2}, Landroid/animation/ObjectAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 589
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->loadingAnim:Landroid/animation/ObjectAnimator;

    const/4 p2, -0x1

    invoke-virtual {p1, p2}, Landroid/animation/ObjectAnimator;->setRepeatCount(I)V

    .line 590
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->loadingAnim:Landroid/animation/ObjectAnimator;

    invoke-virtual {p1, v1}, Landroid/animation/ObjectAnimator;->setRepeatMode(I)V

    .line 593
    :cond_97
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->loadingAnim:Landroid/animation/ObjectAnimator;

    invoke-virtual {p1}, Landroid/animation/ObjectAnimator;->isRunning()Z

    move-result p1

    if-nez p1, :cond_b8

    .line 594
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->loadingAnim:Landroid/animation/ObjectAnimator;

    invoke-virtual {p1}, Landroid/animation/ObjectAnimator;->start()V

    goto :goto_b8

    .line 597
    :cond_a5
    invoke-direct {p0}, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->stopBufferingState()V

    .line 598
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mPlayPanelBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaPlayPanelBinding;

    iget-object p1, p1, Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaPlayPanelBinding;->dockCardBtnPlayPause:Lcom/hozonauto/commonbase/widget/HzButton;

    sget p2, Lcom/hozonauto/netahome/dockcard/R$drawable;->dock_card_button_play_selector:I

    invoke-virtual {p1, p2}, Lcom/hozonauto/commonbase/widget/HzButton;->setBackgroundResource(I)V

    .line 599
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mMediaCoverOrLyricBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaCoverOrLyricBinding;

    iget-object p1, p1, Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaCoverOrLyricBinding;->mediaCoverView:Lcom/hozonauto/netahome/dockcard/view/MediaCoverView;

    invoke-virtual {p1, v0}, Lcom/hozonauto/netahome/dockcard/view/MediaCoverView;->setPlaying(Z)V

    :cond_b8
    :goto_b8
    return-void

    nop

    :array_ba
    .array-data 4
        0x0
        0x43b40000    # 360.0f
    .end array-data
.end method

.method private updateRepeatModeView(I)V
    .registers 3

    const/4 v0, 0x1

    if-eq p1, v0, :cond_c

    const/4 v0, 0x3

    if-eq p1, v0, :cond_9

    .line 918
    sget p1, Lcom/hozonauto/netahome/dockcard/R$drawable;->dock_card_button_cycle_loop:I

    goto :goto_e

    .line 913
    :cond_9
    sget p1, Lcom/hozonauto/netahome/dockcard/R$drawable;->dock_card_button_random_loop:I

    goto :goto_e

    .line 909
    :cond_c
    sget p1, Lcom/hozonauto/netahome/dockcard/R$drawable;->dock_card_button_single_loop:I

    .line 922
    :goto_e
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mPlayPanelBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaPlayPanelBinding;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaPlayPanelBinding;->dockCardBtnLoop:Lcom/hozonauto/commonbase/widget/HzButton;

    invoke-virtual {v0, p1}, Lcom/hozonauto/commonbase/widget/HzButton;->setBackgroundResource(I)V

    return-void
.end method

.method private updateSmallCardByLyric(Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;Z)V
    .registers 8

    .line 659
    invoke-virtual {p1}, Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;->getLyricIndex()I

    move-result v0

    .line 660
    new-instance v1, Ljava/util/ArrayList;

    invoke-virtual {p1}, Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;->getLyricList()Ljava/util/List;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    const/4 v2, 0x0

    if-ltz v0, :cond_a7

    .line 661
    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_a7

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v3

    if-lt v0, v3, :cond_1e

    goto/16 :goto_a7

    .line 673
    :cond_1e
    iget-object p2, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mDockCardItemMediaBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardItemMediaBinding;

    iget-object p2, p2, Lcom/hozonauto/netahome/dockcard/databinding/DockCardItemMediaBinding;->ivSmallCover:Lcom/hozonauto/commonbase/widget/HzCircleImageView;

    const/16 v3, 0x8

    invoke-virtual {p2, v3}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 676
    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/String;

    .line 677
    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    const/4 v4, 0x1

    if-eqz v3, :cond_65

    if-nez v0, :cond_43

    .line 678
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v3

    if-le v3, v4, :cond_43

    .line 679
    invoke-interface {v1, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/String;

    goto :goto_65

    :cond_43
    if-ne v0, v4, :cond_65

    .line 681
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result p2

    const/4 v0, 0x2

    if-le p2, v0, :cond_5f

    .line 682
    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/String;

    .line 683
    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_65

    .line 684
    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/String;

    goto :goto_65

    .line 687
    :cond_5f
    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/String;

    .line 692
    :cond_65
    :goto_65
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mDockCardItemMediaBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardItemMediaBinding;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/databinding/DockCardItemMediaBinding;->tvMusicTitle:Lcom/hozonauto/commonbase/widget/HzTextView;

    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setMarqueeRepeatLimit(I)V

    .line 693
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mDockCardItemMediaBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardItemMediaBinding;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/databinding/DockCardItemMediaBinding;->tvMusicTitle:Lcom/hozonauto/commonbase/widget/HzTextView;

    sget-object v1, Landroid/text/TextUtils$TruncateAt;->MARQUEE:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 694
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mDockCardItemMediaBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardItemMediaBinding;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/databinding/DockCardItemMediaBinding;->tvMusicTitle:Lcom/hozonauto/commonbase/widget/HzTextView;

    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setSelected(Z)V

    .line 696
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mDockCardItemMediaBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardItemMediaBinding;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/databinding/DockCardItemMediaBinding;->tvMusicTitle:Lcom/hozonauto/commonbase/widget/HzTextView;

    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 697
    iget-object p2, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mDockCardItemMediaBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardItemMediaBinding;

    iget-object p2, p2, Lcom/hozonauto/netahome/dockcard/databinding/DockCardItemMediaBinding;->tvMusicSubtitle:Lcom/hozonauto/commonbase/widget/HzTextView;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1}, Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;->getTitle()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "-"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;->getArtist()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void

    :cond_a7
    :goto_a7
    if-nez p2, :cond_b0

    .line 663
    iget-object p2, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mDockCardItemMediaBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardItemMediaBinding;

    iget-object p2, p2, Lcom/hozonauto/netahome/dockcard/databinding/DockCardItemMediaBinding;->ivSmallCover:Lcom/hozonauto/commonbase/widget/HzCircleImageView;

    invoke-virtual {p2, v2}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 666
    :cond_b0
    iget-object p2, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mDockCardItemMediaBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardItemMediaBinding;

    iget-object p2, p2, Lcom/hozonauto/netahome/dockcard/databinding/DockCardItemMediaBinding;->tvMusicTitle:Lcom/hozonauto/commonbase/widget/HzTextView;

    sget-object v0, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {p2, v0}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 667
    iget-object p2, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mDockCardItemMediaBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardItemMediaBinding;

    iget-object p2, p2, Lcom/hozonauto/netahome/dockcard/databinding/DockCardItemMediaBinding;->tvMusicTitle:Lcom/hozonauto/commonbase/widget/HzTextView;

    invoke-virtual {p1}, Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;->getTitle()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 668
    iget-object p2, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mDockCardItemMediaBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardItemMediaBinding;

    iget-object p2, p2, Lcom/hozonauto/netahome/dockcard/databinding/DockCardItemMediaBinding;->tvMusicSubtitle:Lcom/hozonauto/commonbase/widget/HzTextView;

    invoke-virtual {p1}, Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;->getArtist()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method


# virtual methods
.method public synthetic lambda$new$0$DockCardMediaHolder(II)V
    .registers 5

    .line 100
    invoke-static {p0, p1, p2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->selectExternal(Ljava/lang/Object;II)Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    :cond_7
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

    if-nez p1, :cond_49

    .line 110
    new-instance p1, Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;

    invoke-direct {p1, p2}, Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;-><init>(I)V

    .line 111
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/MediaManager;->getInstance()Lcom/hozonauto/netahome/dockcard/media/MediaManager;

    move-result-object v0

    invoke-virtual {v0, p2, p1}, Lcom/hozonauto/netahome/dockcard/media/MediaManager;->addMediaInfo(ILcom/hozonauto/netahome/dockcard/media/CardMediaInfo;)V

    .line 113
    :cond_49
    iget-object p2, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mMediaCoverOrLyricBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaCoverOrLyricBinding;

    iget-object p2, p2, Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaCoverOrLyricBinding;->mediaCoverView:Lcom/hozonauto/netahome/dockcard/view/MediaCoverView;

    invoke-virtual {p2}, Lcom/hozonauto/netahome/dockcard/view/MediaCoverView;->resetCoverAnim()V

    .line 114
    invoke-virtual {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->updateMediaView(Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;)V

    return-void
.end method

.method public onMusicCardSizeChanged(Z)V
    .registers 5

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

    if-eqz p1, :cond_49

    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->afterHostUpdate(Ljava/lang/Object;)V

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->refreshSelected()V

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->refreshOwner()V

    return-void

    .line 221
    :cond_49
    iget-boolean p1, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->isBigMusicCard:Z

    const-string v1, "1"

    .line 223
    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_60

    const-string v1, "00"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5c

    goto :goto_60

    :cond_5c
    const/4 v0, 0x0

    .line 226
    iput-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->isBigMusicCard:Z

    goto :goto_63

    :cond_60
    :goto_60
    const/4 v0, 0x1

    .line 224
    iput-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->isBigMusicCard:Z

    .line 228
    :goto_63
    iget-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->isBigMusicCard:Z

    if-ne v0, p1, :cond_71

    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->afterHostUpdate(Ljava/lang/Object;)V

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->refreshSelected()V

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->refreshOwner()V

    return-void

    .line 232
    :cond_71
    invoke-static {}, Lcom/hozonauto/commonbase/utils/XNContextUtils;->getContext()Landroid/app/Application;

    move-result-object p1

    invoke-virtual {p1}, Landroid/app/Application;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    iget-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->isBigMusicCard:Z

    if-eqz v0, :cond_80

    sget v0, Lcom/hozonauto/netahome/dockcard/R$dimen;->px_58:I

    goto :goto_82

    :cond_80
    sget v0, Lcom/hozonauto/netahome/dockcard/R$dimen;->px_42:I

    .line 233
    :goto_82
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

    if-nez p1, :cond_a9

    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->afterHostUpdate(Ljava/lang/Object;)V

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->refreshSelected()V

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->refreshOwner()V

    return-void

    .line 243
    :cond_a9
    invoke-virtual {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->updateMediaView(Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;)V

    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->afterHostUpdate(Ljava/lang/Object;)V

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->refreshSelected()V

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->refreshOwner()V

    return-void
.end method

.method public repeatModeChanged(II)V
    .registers 4

    .line 897
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;->getInstance()Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;

    move-result-object v0

    invoke-virtual {v0}, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;->getCurrentSourceType()I

    move-result v0

    if-eq v0, p1, :cond_b

    return-void

    .line 902
    :cond_b
    invoke-direct {p0, p2}, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->updateRepeatModeView(I)V

    return-void
.end method

.method public setData(Lcom/hozonauto/netahome/dockcard/bean/DockCardItemBean;I)V
    .registers 3
    .param p1    # Lcom/hozonauto/netahome/dockcard/bean/DockCardItemBean;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param

    return-void
.end method

.method public bridge synthetic setData(Ljava/lang/Object;I)V
    .registers 3
    .param p1    # Ljava/lang/Object;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param

    .line 61
    check-cast p1, Lcom/hozonauto/netahome/dockcard/bean/DockCardItemBean;

    invoke-virtual {p0, p1, p2}, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->setData(Lcom/hozonauto/netahome/dockcard/bean/DockCardItemBean;I)V

    return-void
.end method

.method public setNewSongAudioSource(I)V
    .registers 5

    .line 391
    iget v0, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->newSongAudioSource:I

    const/16 v1, 0x8

    const/4 v2, 0x5

    if-eq v0, v2, :cond_f

    if-eq v0, v1, :cond_f

    const/4 v2, 0x2

    if-eq v0, v2, :cond_f

    .line 392
    iput p1, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->newSongAudioSource:I

    return-void

    .line 396
    :cond_f
    iput p1, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->newSongAudioSource:I

    const/4 v0, -0x1

    if-ne p1, v0, :cond_35

    .line 397
    iget-boolean p1, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->isBigMusicCard:Z

    if-eqz p1, :cond_35

    .line 398
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mMediaCoverOrLyricBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaCoverOrLyricBinding;

    iget-object p1, p1, Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaCoverOrLyricBinding;->lyricProgressBar:Lcom/hozonauto/commonbase/widget/HzProgressBar;

    invoke-virtual {p1, v1}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 399
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mMediaCoverOrLyricBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaCoverOrLyricBinding;

    iget-object p1, p1, Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaCoverOrLyricBinding;->lyricView:Lcom/hozonauto/netahome/dockcard/view/LyricView;

    invoke-virtual {p1, v1}, Landroid/view/View;->setVisibility(I)V

    .line 400
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mDockCardItemMediaBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardItemMediaBinding;

    iget-object p1, p1, Lcom/hozonauto/netahome/dockcard/databinding/DockCardItemMediaBinding;->ivSmallCover:Lcom/hozonauto/commonbase/widget/HzCircleImageView;

    invoke-virtual {p1, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 401
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mMediaCoverOrLyricBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaCoverOrLyricBinding;

    iget-object p1, p1, Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaCoverOrLyricBinding;->mediaCoverView:Lcom/hozonauto/netahome/dockcard/view/MediaCoverView;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/RelativeLayout;->setVisibility(I)V

    :cond_35
    return-void
.end method

.method public setWidget(Landroid/appwidget/AppWidgetHostView;I)V
    .registers 3
    .param p1    # Landroid/appwidget/AppWidgetHostView;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param

    return-void
.end method

.method public bridge synthetic setWidget(Ljava/lang/Object;I)V
    .registers 3
    .param p1    # Ljava/lang/Object;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param

    .line 61
    check-cast p1, Landroid/appwidget/AppWidgetHostView;

    invoke-virtual {p0, p1, p2}, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->setWidget(Landroid/appwidget/AppWidgetHostView;I)V

    return-void
.end method

.method public updateLyric(ILjava/util/List;)V
    .registers 5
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

    if-nez v0, :cond_7

    return-void

    :cond_7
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

    if-nez v0, :cond_2a

    const-string p1, "DockCardMediaHolder"

    const-string p2, "updateLyric getMediaInfo is null"

    .line 644
    invoke-static {p1, p2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->afterHostUpdate(Ljava/lang/Object;)V

    return-void

    .line 647
    :cond_2a
    invoke-virtual {v0, p1, p2}, Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;->setLyricList(ILjava/util/List;)V

    .line 650
    iget-boolean p1, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->isBigMusicCard:Z

    const/4 p2, 0x0

    if-nez p1, :cond_39

    .line 651
    invoke-direct {p0, v0, p2}, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->updateSmallCardByLyric(Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;Z)V

    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->afterHostUpdate(Ljava/lang/Object;)V

    return-void

    .line 655
    :cond_39
    invoke-direct {p0, v0, p2}, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->updateBigCardByLyric(Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;Z)V

    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->afterHostUpdate(Ljava/lang/Object;)V

    return-void
.end method

.method public updateMediaView(Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;)V
    .registers 12
    .param p1    # Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param

    .line 407
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->renderExternal(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_a

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->refreshOwner()V

    return-void

    :cond_a
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->beforeHostUpdate(Ljava/lang/Object;)V

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;->getInstance()Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;

    move-result-object v0

    invoke-virtual {v0}, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;->getCurrentSourceType()I

    move-result v0

    .line 408
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "updateMediaView currentAudioSource="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "DockCardMediaHolder"

    invoke-static {v2, v1}, Lcom/hozonauto/commonbase/utils/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 409
    invoke-virtual {p1}, Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;->getAudioSource()I

    move-result v1

    if-eq v0, v1, :cond_58

    .line 410
    invoke-virtual {p1}, Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;->isPlaying()Z

    move-result v0

    if-nez v0, :cond_46

    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->afterHostUpdate(Ljava/lang/Object;)V

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->refreshOwner()V

    return-void

    .line 415
    :cond_46
    invoke-virtual {p1}, Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;->getAudioSource()I

    move-result v0

    .line 416
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;->getInstance()Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;->showCurIcon(I)V

    .line 418
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/MediaManager;->getInstance()Lcom/hozonauto/netahome/dockcard/media/MediaManager;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/hozonauto/netahome/dockcard/media/MediaManager;->setCurrentMode(I)V

    .line 421
    :cond_58
    invoke-virtual {p1}, Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;->getTitle()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_6c

    .line 422
    invoke-direct {p0, v0}, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->updateEmptyView(I)V

    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->afterHostUpdate(Ljava/lang/Object;)V

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->refreshOwner()V

    return-void

    :cond_6c
    const/4 v1, 0x1

    if-ne v0, v1, :cond_79

    .line 427
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->getInstance()Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;

    move-result-object v3

    invoke-virtual {v3}, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->getBtConnectState()I

    move-result v3

    if-ne v3, v1, :cond_88

    :cond_79
    const/16 v3, 0xa

    const/4 v4, 0x2

    if-ne v0, v4, :cond_92

    .line 428
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->getInstance()Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;

    move-result-object v5

    invoke-virtual {v5}, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->getUsbConnectState()I

    move-result v5

    if-ne v5, v3, :cond_92

    .line 429
    :cond_88
    invoke-direct {p0, v0}, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->updateEmptyView(I)V

    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->afterHostUpdate(Ljava/lang/Object;)V

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->refreshOwner()V

    return-void

    .line 434
    :cond_92
    iget-object v5, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mMediaEmptyBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaEmptyBinding;

    invoke-virtual {v5}, Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaEmptyBinding;->getRoot()Landroidx/constraintlayout/widget/ConstraintLayout;

    move-result-object v5

    const/16 v6, 0x8

    invoke-virtual {v5, v6}, Landroid/view/ViewGroup;->setVisibility(I)V

    .line 435
    iget-object v5, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mPlayPanelBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaPlayPanelBinding;

    invoke-virtual {v5}, Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaPlayPanelBinding;->getRoot()Landroidx/constraintlayout/widget/ConstraintLayout;

    move-result-object v5

    const/4 v7, 0x0

    invoke-virtual {v5, v7}, Landroid/view/ViewGroup;->setVisibility(I)V

    const/4 v5, 0x5

    if-ne v0, v4, :cond_f8

    .line 437
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->getInstance()Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;

    move-result-object v8

    invoke-virtual {v8}, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->getUsbRepeatMode()I

    move-result v8

    invoke-direct {p0, v8}, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->updateRepeatModeView(I)V

    .line 438
    iget-object v8, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mPlayPanelBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaPlayPanelBinding;

    iget-object v8, v8, Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaPlayPanelBinding;->dockCardBtnList:Lcom/hozonauto/commonbase/widget/HzButton;

    sget v9, Lcom/hozonauto/netahome/dockcard/R$drawable;->dock_card_button_list:I

    invoke-virtual {v8, v9}, Lcom/hozonauto/commonbase/widget/HzButton;->setBackgroundResource(I)V

    .line 440
    iget-object v8, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mPlayPanelBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaPlayPanelBinding;

    iget-object v8, v8, Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaPlayPanelBinding;->dockCardBtnLoop:Lcom/hozonauto/commonbase/widget/HzButton;

    invoke-virtual {v8, v7}, Landroid/widget/Button;->setVisibility(I)V

    .line 441
    iget-object v8, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mPlayPanelBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaPlayPanelBinding;

    iget-object v8, v8, Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaPlayPanelBinding;->dockCardBtnList:Lcom/hozonauto/commonbase/widget/HzButton;

    invoke-virtual {v8, v7}, Landroid/widget/Button;->setVisibility(I)V

    .line 442
    iget-object v8, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mDockCardItemMediaBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardItemMediaBinding;

    iget-object v8, v8, Lcom/hozonauto/netahome/dockcard/databinding/DockCardItemMediaBinding;->dockCardBtnLyric:Lcom/hozonauto/commonbase/widget/HzButton;

    invoke-virtual {v8, v7}, Landroid/widget/Button;->setVisibility(I)V

    .line 443
    iget-object v8, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mPlayPanelBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaPlayPanelBinding;

    iget-object v8, v8, Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaPlayPanelBinding;->dockCardBtnLoop:Lcom/hozonauto/commonbase/widget/HzButton;

    invoke-virtual {v8, v1}, Landroid/widget/Button;->setEnabled(Z)V

    .line 444
    iget-object v8, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mPlayPanelBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaPlayPanelBinding;

    iget-object v8, v8, Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaPlayPanelBinding;->dockCardBtnList:Lcom/hozonauto/commonbase/widget/HzButton;

    invoke-virtual {v8, v1}, Landroid/widget/Button;->setEnabled(Z)V

    .line 445
    iget-object v8, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mPlayPanelBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaPlayPanelBinding;

    iget-object v8, v8, Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaPlayPanelBinding;->dockCardBtnPrevious:Lcom/hozonauto/commonbase/widget/HzButton;

    invoke-virtual {v8, v1}, Landroid/widget/Button;->setEnabled(Z)V

    .line 446
    iget-object v8, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mPlayPanelBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaPlayPanelBinding;

    iget-object v8, v8, Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaPlayPanelBinding;->dockCardBtnNext:Lcom/hozonauto/commonbase/widget/HzButton;

    invoke-virtual {v8, v1}, Landroid/widget/Button;->setEnabled(Z)V

    .line 447
    iget-object v8, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mDockCardItemMediaBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardItemMediaBinding;

    iget-object v8, v8, Lcom/hozonauto/netahome/dockcard/databinding/DockCardItemMediaBinding;->dockCardBtnLyric:Lcom/hozonauto/commonbase/widget/HzButton;

    invoke-virtual {v8, v1}, Landroid/widget/Button;->setEnabled(Z)V

    goto/16 :goto_209

    :cond_f8
    if-ne v0, v5, :cond_13f

    .line 449
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->getInstance()Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;

    move-result-object v8

    invoke-virtual {v8}, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->getQQRepeatMode()I

    move-result v8

    invoke-direct {p0, v8}, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->updateRepeatModeView(I)V

    .line 450
    invoke-virtual {p1}, Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;->isFav()Z

    move-result v8

    invoke-direct {p0, v8}, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->updateFavStateView(Z)V

    .line 452
    iget-object v8, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mPlayPanelBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaPlayPanelBinding;

    iget-object v8, v8, Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaPlayPanelBinding;->dockCardBtnLoop:Lcom/hozonauto/commonbase/widget/HzButton;

    invoke-virtual {v8, v7}, Landroid/widget/Button;->setVisibility(I)V

    .line 453
    iget-object v8, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mPlayPanelBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaPlayPanelBinding;

    iget-object v8, v8, Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaPlayPanelBinding;->dockCardBtnList:Lcom/hozonauto/commonbase/widget/HzButton;

    invoke-virtual {v8, v7}, Landroid/widget/Button;->setVisibility(I)V

    .line 454
    iget-object v8, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mPlayPanelBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaPlayPanelBinding;

    iget-object v8, v8, Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaPlayPanelBinding;->dockCardBtnLoop:Lcom/hozonauto/commonbase/widget/HzButton;

    invoke-virtual {v8, v1}, Landroid/widget/Button;->setEnabled(Z)V

    .line 455
    iget-object v8, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mPlayPanelBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaPlayPanelBinding;

    iget-object v8, v8, Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaPlayPanelBinding;->dockCardBtnList:Lcom/hozonauto/commonbase/widget/HzButton;

    invoke-virtual {v8, v1}, Landroid/widget/Button;->setEnabled(Z)V

    .line 456
    iget-object v8, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mPlayPanelBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaPlayPanelBinding;

    iget-object v8, v8, Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaPlayPanelBinding;->dockCardBtnPrevious:Lcom/hozonauto/commonbase/widget/HzButton;

    invoke-virtual {v8, v1}, Landroid/widget/Button;->setEnabled(Z)V

    .line 457
    iget-object v8, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mPlayPanelBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaPlayPanelBinding;

    iget-object v8, v8, Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaPlayPanelBinding;->dockCardBtnNext:Lcom/hozonauto/commonbase/widget/HzButton;

    invoke-virtual {v8, v1}, Landroid/widget/Button;->setEnabled(Z)V

    .line 458
    iget-object v8, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mDockCardItemMediaBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardItemMediaBinding;

    iget-object v8, v8, Lcom/hozonauto/netahome/dockcard/databinding/DockCardItemMediaBinding;->dockCardBtnLyric:Lcom/hozonauto/commonbase/widget/HzButton;

    invoke-virtual {v8, v6}, Landroid/widget/Button;->setVisibility(I)V

    goto/16 :goto_209

    :cond_13f
    if-ne v0, v6, :cond_19a

    .line 460
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->getInstance()Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;

    move-result-object v8

    invoke-virtual {v8}, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->getNetEaseRepeatMode()I

    move-result v8

    invoke-direct {p0, v8}, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->updateRepeatModeView(I)V

    .line 461
    invoke-virtual {p1}, Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;->isFav()Z

    move-result v8

    invoke-direct {p0, v8}, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->updateFavStateView(Z)V

    .line 462
    iget-object v8, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mPlayPanelBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaPlayPanelBinding;

    iget-object v8, v8, Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaPlayPanelBinding;->dockCardBtnList:Lcom/hozonauto/commonbase/widget/HzButton;

    invoke-virtual {v8, v7}, Landroid/widget/Button;->setVisibility(I)V

    .line 463
    iget-object v8, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mPlayPanelBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaPlayPanelBinding;

    iget-object v8, v8, Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaPlayPanelBinding;->dockCardBtnList:Lcom/hozonauto/commonbase/widget/HzButton;

    invoke-virtual {v8, v1}, Landroid/widget/Button;->setEnabled(Z)V

    .line 464
    iget-object v8, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mPlayPanelBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaPlayPanelBinding;

    iget-object v8, v8, Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaPlayPanelBinding;->dockCardBtnNext:Lcom/hozonauto/commonbase/widget/HzButton;

    invoke-virtual {v8, v1}, Landroid/widget/Button;->setEnabled(Z)V

    .line 465
    invoke-virtual {p1}, Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;->getSubType()I

    move-result v8

    if-ne v8, v1, :cond_17d

    .line 466
    iget-object v8, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mPlayPanelBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaPlayPanelBinding;

    iget-object v8, v8, Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaPlayPanelBinding;->dockCardBtnPrevious:Lcom/hozonauto/commonbase/widget/HzButton;

    invoke-virtual {v8, v7}, Landroid/widget/Button;->setEnabled(Z)V

    .line 467
    iget-object v8, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mPlayPanelBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaPlayPanelBinding;

    iget-object v8, v8, Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaPlayPanelBinding;->dockCardBtnLoop:Lcom/hozonauto/commonbase/widget/HzButton;

    invoke-virtual {v8, v7}, Landroid/widget/Button;->setEnabled(Z)V

    goto :goto_18b

    .line 469
    :cond_17d
    iget-object v8, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mPlayPanelBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaPlayPanelBinding;

    iget-object v8, v8, Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaPlayPanelBinding;->dockCardBtnPrevious:Lcom/hozonauto/commonbase/widget/HzButton;

    invoke-virtual {v8, v1}, Landroid/widget/Button;->setEnabled(Z)V

    .line 470
    iget-object v8, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mPlayPanelBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaPlayPanelBinding;

    iget-object v8, v8, Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaPlayPanelBinding;->dockCardBtnLoop:Lcom/hozonauto/commonbase/widget/HzButton;

    invoke-virtual {v8, v1}, Landroid/widget/Button;->setEnabled(Z)V

    .line 472
    :goto_18b
    iget-object v8, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mPlayPanelBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaPlayPanelBinding;

    iget-object v8, v8, Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaPlayPanelBinding;->dockCardBtnLoop:Lcom/hozonauto/commonbase/widget/HzButton;

    invoke-virtual {v8, v7}, Landroid/widget/Button;->setVisibility(I)V

    .line 473
    iget-object v8, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mDockCardItemMediaBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardItemMediaBinding;

    iget-object v8, v8, Lcom/hozonauto/netahome/dockcard/databinding/DockCardItemMediaBinding;->dockCardBtnLyric:Lcom/hozonauto/commonbase/widget/HzButton;

    invoke-virtual {v8, v6}, Landroid/widget/Button;->setVisibility(I)V

    goto :goto_209

    :cond_19a
    if-ne v0, v3, :cond_1e6

    .line 475
    invoke-virtual {p1}, Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;->isFav()Z

    move-result v8

    invoke-direct {p0, v8}, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->updateFavStateView(Z)V

    .line 476
    iget-object v8, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mPlayPanelBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaPlayPanelBinding;

    iget-object v8, v8, Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaPlayPanelBinding;->dockCardBtnLoop:Lcom/hozonauto/commonbase/widget/HzButton;

    sget v9, Lcom/hozonauto/netahome/dockcard/R$drawable;->dock_card_button_list:I

    invoke-virtual {v8, v9}, Lcom/hozonauto/commonbase/widget/HzButton;->setBackgroundResource(I)V

    .line 478
    iget-object v8, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mPlayPanelBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaPlayPanelBinding;

    iget-object v8, v8, Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaPlayPanelBinding;->dockCardBtnLoop:Lcom/hozonauto/commonbase/widget/HzButton;

    invoke-virtual {v8, v7}, Landroid/widget/Button;->setVisibility(I)V

    .line 479
    iget-object v8, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mPlayPanelBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaPlayPanelBinding;

    iget-object v8, v8, Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaPlayPanelBinding;->dockCardBtnList:Lcom/hozonauto/commonbase/widget/HzButton;

    invoke-virtual {v8, v7}, Landroid/widget/Button;->setVisibility(I)V

    .line 480
    iget-object v8, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mPlayPanelBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaPlayPanelBinding;

    iget-object v8, v8, Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaPlayPanelBinding;->dockCardBtnLoop:Lcom/hozonauto/commonbase/widget/HzButton;

    invoke-virtual {v8, v1}, Landroid/widget/Button;->setEnabled(Z)V

    .line 481
    iget-object v8, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mPlayPanelBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaPlayPanelBinding;

    iget-object v8, v8, Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaPlayPanelBinding;->dockCardBtnList:Lcom/hozonauto/commonbase/widget/HzButton;

    invoke-virtual {v8, v1}, Landroid/widget/Button;->setEnabled(Z)V

    .line 482
    iget-object v8, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mPlayPanelBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaPlayPanelBinding;

    iget-object v8, v8, Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaPlayPanelBinding;->dockCardBtnPrevious:Lcom/hozonauto/commonbase/widget/HzButton;

    invoke-virtual {p1}, Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;->isHasPrevious()Z

    move-result v9

    invoke-virtual {v8, v9}, Landroid/widget/Button;->setEnabled(Z)V

    .line 483
    iget-object v8, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mPlayPanelBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaPlayPanelBinding;

    iget-object v8, v8, Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaPlayPanelBinding;->dockCardBtnNext:Lcom/hozonauto/commonbase/widget/HzButton;

    invoke-virtual {p1}, Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;->isHasNext()Z

    move-result v9

    invoke-virtual {v8, v9}, Landroid/widget/Button;->setEnabled(Z)V

    .line 484
    iget-object v8, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mDockCardItemMediaBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardItemMediaBinding;

    iget-object v8, v8, Lcom/hozonauto/netahome/dockcard/databinding/DockCardItemMediaBinding;->dockCardBtnLyric:Lcom/hozonauto/commonbase/widget/HzButton;

    invoke-virtual {v8, v6}, Landroid/widget/Button;->setVisibility(I)V

    goto :goto_209

    .line 486
    :cond_1e6
    iget-object v8, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mPlayPanelBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaPlayPanelBinding;

    iget-object v8, v8, Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaPlayPanelBinding;->dockCardBtnPrevious:Lcom/hozonauto/commonbase/widget/HzButton;

    invoke-virtual {v8, v1}, Landroid/widget/Button;->setEnabled(Z)V

    .line 487
    iget-object v8, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mPlayPanelBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaPlayPanelBinding;

    iget-object v8, v8, Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaPlayPanelBinding;->dockCardBtnNext:Lcom/hozonauto/commonbase/widget/HzButton;

    invoke-virtual {v8, v1}, Landroid/widget/Button;->setEnabled(Z)V

    .line 488
    iget-object v8, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mPlayPanelBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaPlayPanelBinding;

    iget-object v8, v8, Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaPlayPanelBinding;->dockCardBtnLoop:Lcom/hozonauto/commonbase/widget/HzButton;

    invoke-virtual {v8, v6}, Landroid/widget/Button;->setVisibility(I)V

    .line 489
    iget-object v8, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mPlayPanelBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaPlayPanelBinding;

    iget-object v8, v8, Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaPlayPanelBinding;->dockCardBtnList:Lcom/hozonauto/commonbase/widget/HzButton;

    invoke-virtual {v8, v6}, Landroid/widget/Button;->setVisibility(I)V

    .line 490
    iget-object v8, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mDockCardItemMediaBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardItemMediaBinding;

    iget-object v8, v8, Lcom/hozonauto/netahome/dockcard/databinding/DockCardItemMediaBinding;->dockCardBtnLyric:Lcom/hozonauto/commonbase/widget/HzButton;

    invoke-virtual {v8, v6}, Landroid/widget/Button;->setVisibility(I)V

    .line 493
    :goto_209
    iget-object v8, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mDockCardItemMediaBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardItemMediaBinding;

    iget-object v8, v8, Lcom/hozonauto/netahome/dockcard/databinding/DockCardItemMediaBinding;->rlSmallContent:Landroid/widget/RelativeLayout;

    invoke-virtual {v8, v7}, Landroid/widget/RelativeLayout;->setVisibility(I)V

    .line 495
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "currentAudioSource="

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v9, ", newSongAudioSource="

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v9, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->newSongAudioSource:I

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v2, v8}, Lcom/hozonauto/commonbase/utils/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 496
    iget v2, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->newSongAudioSource:I

    if-ne v2, v0, :cond_239

    .line 498
    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mMediaCoverOrLyricBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaCoverOrLyricBinding;

    iget-object v2, v2, Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaCoverOrLyricBinding;->mediaCoverView:Lcom/hozonauto/netahome/dockcard/view/MediaCoverView;

    invoke-virtual {v2}, Lcom/hozonauto/netahome/dockcard/view/MediaCoverView;->resetCoverAnim()V

    .line 501
    :cond_239
    invoke-virtual {p1}, Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;->getArtist()Ljava/lang/String;

    move-result-object v2

    const/4 v8, 0x6

    if-eq v0, v8, :cond_242

    if-ne v0, v3, :cond_246

    .line 503
    :cond_242
    invoke-virtual {p1}, Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;->getAlbum()Ljava/lang/String;

    move-result-object v2

    .line 507
    :cond_246
    iget-boolean v3, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->isBigMusicCard:Z

    if-eqz v3, :cond_2a5

    .line 508
    iget-object v3, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mMediaCoverOrLyricBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaCoverOrLyricBinding;

    invoke-virtual {v3}, Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaCoverOrLyricBinding;->getRoot()Landroidx/constraintlayout/widget/ConstraintLayout;

    move-result-object v3

    invoke-virtual {v3, v7}, Landroid/view/ViewGroup;->setVisibility(I)V

    .line 509
    invoke-virtual {p1}, Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;->isLoadLyric()Z

    move-result v3

    if-nez v3, :cond_29b

    const/4 v1, -0x1

    .line 510
    iput v1, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->newSongAudioSource:I

    .line 511
    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mMediaCoverOrLyricBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaCoverOrLyricBinding;

    iget-object v1, v1, Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaCoverOrLyricBinding;->lyricProgressBar:Lcom/hozonauto/commonbase/widget/HzProgressBar;

    invoke-virtual {v1, v6}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 512
    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mMediaCoverOrLyricBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaCoverOrLyricBinding;

    iget-object v1, v1, Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaCoverOrLyricBinding;->lyricView:Lcom/hozonauto/netahome/dockcard/view/LyricView;

    invoke-virtual {v1, v6}, Landroid/view/View;->setVisibility(I)V

    .line 513
    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mDockCardItemMediaBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardItemMediaBinding;

    iget-object v1, v1, Lcom/hozonauto/netahome/dockcard/databinding/DockCardItemMediaBinding;->ivSmallCover:Lcom/hozonauto/commonbase/widget/HzCircleImageView;

    invoke-virtual {v1, v6}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 514
    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mMediaCoverOrLyricBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaCoverOrLyricBinding;

    iget-object v1, v1, Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaCoverOrLyricBinding;->mediaCoverView:Lcom/hozonauto/netahome/dockcard/view/MediaCoverView;

    invoke-virtual {v1, v7}, Landroid/widget/RelativeLayout;->setVisibility(I)V

    .line 516
    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mDockCardItemMediaBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardItemMediaBinding;

    iget-object v1, v1, Lcom/hozonauto/netahome/dockcard/databinding/DockCardItemMediaBinding;->tvMusicTitle:Lcom/hozonauto/commonbase/widget/HzTextView;

    invoke-virtual {v1, v7}, Landroid/widget/TextView;->setMarqueeRepeatLimit(I)V

    .line 517
    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mDockCardItemMediaBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardItemMediaBinding;

    iget-object v1, v1, Lcom/hozonauto/netahome/dockcard/databinding/DockCardItemMediaBinding;->tvMusicTitle:Lcom/hozonauto/commonbase/widget/HzTextView;

    sget-object v3, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 518
    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mDockCardItemMediaBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardItemMediaBinding;

    iget-object v1, v1, Lcom/hozonauto/netahome/dockcard/databinding/DockCardItemMediaBinding;->tvMusicTitle:Lcom/hozonauto/commonbase/widget/HzTextView;

    invoke-virtual {p1}, Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;->getTitle()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 519
    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mDockCardItemMediaBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardItemMediaBinding;

    iget-object v1, v1, Lcom/hozonauto/netahome/dockcard/databinding/DockCardItemMediaBinding;->tvMusicSubtitle:Lcom/hozonauto/commonbase/widget/HzTextView;

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_2e7

    .line 521
    :cond_29b
    iget v2, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->newSongAudioSource:I

    if-ne v2, v0, :cond_2a0

    goto :goto_2a1

    :cond_2a0
    move v1, v7

    :goto_2a1
    invoke-direct {p0, p1, v1}, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->updateBigCardByLyric(Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;Z)V

    goto :goto_2e7

    .line 524
    :cond_2a5
    iget-object v3, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mMediaCoverOrLyricBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaCoverOrLyricBinding;

    invoke-virtual {v3}, Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaCoverOrLyricBinding;->getRoot()Landroidx/constraintlayout/widget/ConstraintLayout;

    move-result-object v3

    invoke-virtual {v3, v6}, Landroid/view/ViewGroup;->setVisibility(I)V

    if-eq v0, v5, :cond_2de

    if-eq v0, v4, :cond_2de

    if-eq v0, v6, :cond_2de

    .line 526
    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mDockCardItemMediaBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardItemMediaBinding;

    iget-object v1, v1, Lcom/hozonauto/netahome/dockcard/databinding/DockCardItemMediaBinding;->ivSmallCover:Lcom/hozonauto/commonbase/widget/HzCircleImageView;

    invoke-virtual {v1, v7}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 528
    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mDockCardItemMediaBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardItemMediaBinding;

    iget-object v1, v1, Lcom/hozonauto/netahome/dockcard/databinding/DockCardItemMediaBinding;->tvMusicTitle:Lcom/hozonauto/commonbase/widget/HzTextView;

    invoke-virtual {v1, v7}, Landroid/widget/TextView;->setMarqueeRepeatLimit(I)V

    .line 529
    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mDockCardItemMediaBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardItemMediaBinding;

    iget-object v1, v1, Lcom/hozonauto/netahome/dockcard/databinding/DockCardItemMediaBinding;->tvMusicTitle:Lcom/hozonauto/commonbase/widget/HzTextView;

    sget-object v3, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 530
    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mDockCardItemMediaBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardItemMediaBinding;

    iget-object v1, v1, Lcom/hozonauto/netahome/dockcard/databinding/DockCardItemMediaBinding;->tvMusicTitle:Lcom/hozonauto/commonbase/widget/HzTextView;

    invoke-virtual {p1}, Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;->getTitle()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 531
    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mDockCardItemMediaBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardItemMediaBinding;

    iget-object v1, v1, Lcom/hozonauto/netahome/dockcard/databinding/DockCardItemMediaBinding;->tvMusicSubtitle:Lcom/hozonauto/commonbase/widget/HzTextView;

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_2e7

    .line 533
    :cond_2de
    iget v2, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->newSongAudioSource:I

    if-ne v2, v0, :cond_2e3

    goto :goto_2e4

    :cond_2e3
    move v1, v7

    :goto_2e4
    invoke-direct {p0, p1, v1}, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->updateSmallCardByLyric(Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;Z)V

    .line 537
    :goto_2e7
    invoke-direct {p0, v0, p1}, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->updatePlayState(ILcom/hozonauto/netahome/dockcard/media/CardMediaInfo;)V

    .line 539
    invoke-virtual {p1}, Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;->getCover()Landroid/graphics/Bitmap;

    move-result-object v1

    if-eqz v1, :cond_307

    .line 540
    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mDockCardItemMediaBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardItemMediaBinding;

    iget-object v1, v1, Lcom/hozonauto/netahome/dockcard/databinding/DockCardItemMediaBinding;->ivSmallCover:Lcom/hozonauto/commonbase/widget/HzCircleImageView;

    invoke-virtual {p1}, Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;->getCover()Landroid/graphics/Bitmap;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/hozonauto/commonbase/widget/HzImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 541
    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mMediaCoverOrLyricBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaCoverOrLyricBinding;

    iget-object v1, v1, Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaCoverOrLyricBinding;->mediaCoverView:Lcom/hozonauto/netahome/dockcard/view/MediaCoverView;

    invoke-virtual {p1}, Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;->getCover()Landroid/graphics/Bitmap;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/hozonauto/netahome/dockcard/view/MediaCoverView;->setCover(Landroid/graphics/Bitmap;)V

    goto :goto_318

    .line 543
    :cond_307
    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mDockCardItemMediaBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardItemMediaBinding;

    iget-object v1, v1, Lcom/hozonauto/netahome/dockcard/databinding/DockCardItemMediaBinding;->ivSmallCover:Lcom/hozonauto/commonbase/widget/HzCircleImageView;

    sget v2, Lcom/hozonauto/netahome/dockcard/R$drawable;->ic_music_default_cover_ep32:I

    invoke-virtual {v1, v2}, Lcom/hozonauto/commonbase/widget/HzImageView;->setImageResource(I)V

    .line 544
    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mMediaCoverOrLyricBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaCoverOrLyricBinding;

    iget-object v1, v1, Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaCoverOrLyricBinding;->mediaCoverView:Lcom/hozonauto/netahome/dockcard/view/MediaCoverView;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Lcom/hozonauto/netahome/dockcard/view/MediaCoverView;->setCover(Landroid/graphics/Bitmap;)V

    .line 548
    :goto_318
    iget-boolean v1, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->isBigMusicCard:Z

    if-nez v1, :cond_32a

    .line 549
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mDockCardItemMediaBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardItemMediaBinding;

    iget-object p1, p1, Lcom/hozonauto/netahome/dockcard/databinding/DockCardItemMediaBinding;->rlMusicProgress:Landroid/widget/RelativeLayout;

    invoke-virtual {p1, v6}, Landroid/widget/RelativeLayout;->setVisibility(I)V

    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->afterHostUpdate(Ljava/lang/Object;)V

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->refreshOwner()V

    return-void

    .line 552
    :cond_32a
    invoke-virtual {p1}, Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;->getDuration()I

    move-result v1

    const/16 v2, -0x64

    if-ne v1, v2, :cond_342

    if-ne v0, v8, :cond_342

    .line 553
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mDockCardItemMediaBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardItemMediaBinding;

    iget-object p1, p1, Lcom/hozonauto/netahome/dockcard/databinding/DockCardItemMediaBinding;->rlMusicProgress:Landroid/widget/RelativeLayout;

    invoke-virtual {p1, v6}, Landroid/widget/RelativeLayout;->setVisibility(I)V

    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->afterHostUpdate(Ljava/lang/Object;)V

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->refreshOwner()V

    return-void

    .line 556
    :cond_342
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mDockCardItemMediaBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardItemMediaBinding;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/databinding/DockCardItemMediaBinding;->rlMusicProgress:Landroid/widget/RelativeLayout;

    invoke-virtual {v0, v7}, Landroid/widget/RelativeLayout;->setVisibility(I)V

    .line 558
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mDockCardItemMediaBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardItemMediaBinding;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/databinding/DockCardItemMediaBinding;->seekBar:Lcom/hozonauto/commonbase/widget/HzSeekBar;

    invoke-virtual {p1}, Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;->getDuration()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/SeekBar;->setMax(I)V

    .line 559
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mDockCardItemMediaBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardItemMediaBinding;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/databinding/DockCardItemMediaBinding;->seekBar:Lcom/hozonauto/commonbase/widget/HzSeekBar;

    invoke-virtual {p1}, Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;->getProgress()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/SeekBar;->setProgress(I)V

    .line 560
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mDockCardItemMediaBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardItemMediaBinding;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/databinding/DockCardItemMediaBinding;->tvDuration:Lcom/hozonauto/commonbase/widget/HzTextView;

    invoke-virtual {p1}, Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;->getDuration()I

    move-result v1

    div-int/lit16 v1, v1, 0x3e8

    int-to-long v1, v1

    invoke-static {v1, v2}, Landroid/text/format/DateUtils;->formatElapsedTime(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 561
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->mDockCardItemMediaBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardItemMediaBinding;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/databinding/DockCardItemMediaBinding;->tvProgress:Lcom/hozonauto/commonbase/widget/HzTextView;

    invoke-virtual {p1}, Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;->getProgress()I

    move-result p1

    div-int/lit16 p1, p1, 0x3e8

    int-to-long v1, p1

    invoke-static {v1, v2}, Landroid/text/format/DateUtils;->formatElapsedTime(J)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->afterHostUpdate(Ljava/lang/Object;)V

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->refreshOwner()V

    return-void
.end method

.method public updateProgress(I)V
    .registers 5

    .line 615
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->permitsAnonymousOem()Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    :cond_7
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

    if-nez v0, :cond_21

    const-string p1, "mediaProgressChanged getMediaInfo is null"

    .line 618
    invoke-static {v1, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 621
    :cond_21
    invoke-virtual {v0, p1}, Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;->setProgress(I)V

    .line 624
    iget-boolean v2, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->isBigMusicCard:Z

    if-nez v2, :cond_29

    return-void

    .line 628
    :cond_29
    invoke-virtual {v0}, Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;->isPlaying()Z

    move-result v2

    if-eqz v2, :cond_4e

    iget-boolean v2, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->isDragSeekBar:Z

    if-eqz v2, :cond_34

    goto :goto_4e

    .line 633
    :cond_34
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
    :cond_4e
    :goto_4e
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
