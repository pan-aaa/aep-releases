.class public Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;
.super Ljava/lang/Object;
.source "SoundIconViewHelper.java"


# annotations
.annotation build Landroid/annotation/SuppressLint;
    value = {
        "NotifyDataSetChanged"
    }
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper$DelayRunnable;,
        Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper$OnAudioSourceSelect;,
        Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper$HelpHolder;
    }
.end annotation


# instance fields
.field private clTypeView:Landroid/view/View;

.field private hasNetEaseSource:Z

.field private iconList:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconBean;",
            ">;"
        }
    .end annotation
.end field

.field private isIconExp:Z

.field private mContext:Landroid/content/Context;

.field private mDelayRunnable:Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper$DelayRunnable;

.field private mDockCardItemMediaBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardItemMediaBinding;

.field private mHandler:Landroid/os/Handler;

.field private mOnAudioSourceSelect:Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper$OnAudioSourceSelect;

.field private netEaseIcon:Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconBean;

.field private soundIconViewAdapter:Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewAdapter;

.field private typeBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaTypeExpandBinding;


# direct methods
.method public constructor <init>()V
    .locals 3

    .line 69
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 52
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;->iconList:Ljava/util/ArrayList;

    const/4 v0, 0x0

    .line 55
    iput-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;->hasNetEaseSource:Z

    .line 56
    new-instance v0, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconBean;

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/MediaManager;->getInstance()Lcom/hozonauto/netahome/dockcard/media/MediaManager;

    move-result-object v1

    const/16 v2, 0x8

    invoke-virtual {v1, v2}, Lcom/hozonauto/netahome/dockcard/media/MediaManager;->getSourceName(I)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v2, v1}, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconBean;-><init>(ILjava/lang/String;)V

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;->netEaseIcon:Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconBean;

    .line 58
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;->mHandler:Landroid/os/Handler;

    .line 59
    new-instance v0, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper$DelayRunnable;

    invoke-direct {v0, p0}, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper$DelayRunnable;-><init>(Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;)V

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;->mDelayRunnable:Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper$DelayRunnable;

    return-void
.end method

.method static synthetic access$100(Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;)Landroid/content/Context;
    .locals 0

    .line 41
    iget-object p0, p0, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;->mContext:Landroid/content/Context;

    return-object p0
.end method

.method static synthetic access$200(Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;)Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaTypeExpandBinding;
    .locals 0

    .line 41
    iget-object p0, p0, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;->typeBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaTypeExpandBinding;

    return-object p0
.end method

.method static synthetic access$300(Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;ZZZ)V
    .locals 0

    .line 41
    invoke-direct {p0, p1, p2, p3}, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;->showIconView(ZZZ)V

    return-void
.end method

.method static synthetic access$400(Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;)Landroid/os/Handler;
    .locals 0

    .line 41
    iget-object p0, p0, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;->mHandler:Landroid/os/Handler;

    return-object p0
.end method

.method static synthetic access$500(Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;)Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper$DelayRunnable;
    .locals 0

    .line 41
    iget-object p0, p0, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;->mDelayRunnable:Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper$DelayRunnable;

    return-object p0
.end method

.method static synthetic access$600(Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;I)V
    .locals 0

    .line 41
    invoke-direct {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;->soundItemSelect(I)V

    return-void
.end method

.method public static getInstance()Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;
    .locals 1

    .line 66
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper$HelpHolder;->access$000()Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;

    move-result-object v0

    return-object v0
.end method

.method private initSoundData()V
    .locals 7

    .line 235
    new-instance v0, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconBean;

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/MediaManager;->getInstance()Lcom/hozonauto/netahome/dockcard/media/MediaManager;

    move-result-object v1

    const/4 v2, 0x5

    invoke-virtual {v1, v2}, Lcom/hozonauto/netahome/dockcard/media/MediaManager;->getSourceName(I)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v2, v1}, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconBean;-><init>(ILjava/lang/String;)V

    .line 236
    new-instance v1, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconBean;

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/MediaManager;->getInstance()Lcom/hozonauto/netahome/dockcard/media/MediaManager;

    move-result-object v2

    const/4 v3, 0x6

    invoke-virtual {v2, v3}, Lcom/hozonauto/netahome/dockcard/media/MediaManager;->getSourceName(I)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v3, v2}, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconBean;-><init>(ILjava/lang/String;)V

    .line 237
    new-instance v2, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconBean;

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/MediaManager;->getInstance()Lcom/hozonauto/netahome/dockcard/media/MediaManager;

    move-result-object v3

    const/4 v4, 0x1

    invoke-virtual {v3, v4}, Lcom/hozonauto/netahome/dockcard/media/MediaManager;->getSourceName(I)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v4, v3}, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconBean;-><init>(ILjava/lang/String;)V

    .line 238
    new-instance v3, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconBean;

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/MediaManager;->getInstance()Lcom/hozonauto/netahome/dockcard/media/MediaManager;

    move-result-object v4

    const/4 v5, 0x2

    invoke-virtual {v4, v5}, Lcom/hozonauto/netahome/dockcard/media/MediaManager;->getSourceName(I)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v5, v4}, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconBean;-><init>(ILjava/lang/String;)V

    .line 239
    new-instance v4, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconBean;

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/MediaManager;->getInstance()Lcom/hozonauto/netahome/dockcard/media/MediaManager;

    move-result-object v5

    const/16 v6, 0xa

    invoke-virtual {v5, v6}, Lcom/hozonauto/netahome/dockcard/media/MediaManager;->getSourceName(I)Ljava/lang/String;

    move-result-object v5

    invoke-direct {v4, v6, v5}, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconBean;-><init>(ILjava/lang/String;)V

    .line 241
    iget-object v5, p0, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;->iconList:Ljava/util/ArrayList;

    invoke-virtual {v5}, Ljava/util/ArrayList;->clear()V

    .line 242
    iget-object v5, p0, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;->iconList:Ljava/util/ArrayList;

    invoke-virtual {v5, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 243
    iget-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;->hasNetEaseSource:Z

    if-eqz v0, :cond_0

    .line 244
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;->iconList:Ljava/util/ArrayList;

    iget-object v5, p0, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;->netEaseIcon:Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconBean;

    invoke-virtual {v0, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 246
    :cond_0
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;->iconList:Ljava/util/ArrayList;

    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 247
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;->iconList:Ljava/util/ArrayList;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 248
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;->iconList:Ljava/util/ArrayList;

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 249
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;->iconList:Ljava/util/ArrayList;

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method private initSoundIconPics()V
    .locals 9

    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->init(Ljava/lang/Object;)V
    const-string v0, "sound.mode.sp_1.0"

    .line 198
    invoke-static {v0}, Lcom/hozonauto/commonbase/utils/ProtectedSpUtils;->getInstance(Ljava/lang/String;)Lcom/hozonauto/commonbase/utils/ProtectedSpUtils;

    move-result-object v1

    const-string v2, ""

    invoke-virtual {v1, v0, v2}, Lcom/hozonauto/commonbase/utils/ProtectedSpUtils;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 199
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "initSoundIconPics--soundList:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "SoundIconViewHelper"

    invoke-static {v2, v1}, Lcom/hozonauto/commonbase/utils/LogUtils;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 200
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 201
    invoke-direct {p0}, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;->initSoundData()V

    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->merge(Ljava/lang/Object;)V
    return-void

    .line 205
    :cond_0
    const-class v1, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconBean;

    invoke-static {v0, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->restoreLegacy(Ljava/lang/String;Ljava/lang/Class;)Ljava/util/ArrayList;

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;->iconList:Ljava/util/ArrayList;

    .line 206
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v1, 0x4

    if-ge v0, v1, :cond_1

    .line 207
    invoke-direct {p0}, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;->initSoundData()V

    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->merge(Ljava/lang/Object;)V
    return-void

    :cond_1
    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 213
    iget-object v3, p0, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;->iconList:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_2
    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    const/4 v5, 0x1

    const/16 v6, 0xa

    if-eqz v4, :cond_4

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconBean;

    .line 214
    invoke-virtual {v4}, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconBean;->getMediaSource()I

    move-result v7

    const/16 v8, 0x8

    if-ne v7, v8, :cond_3

    move-object v0, v4

    goto :goto_0

    .line 216
    :cond_3
    invoke-virtual {v4}, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconBean;->getMediaSource()I

    move-result v4

    if-ne v4, v6, :cond_2

    move v1, v5

    goto :goto_0

    :cond_4
    if-nez v1, :cond_5

    .line 222
    new-instance v1, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconBean;

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/MediaManager;->getInstance()Lcom/hozonauto/netahome/dockcard/media/MediaManager;

    move-result-object v3

    invoke-virtual {v3, v6}, Lcom/hozonauto/netahome/dockcard/media/MediaManager;->getSourceName(I)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v1, v6, v3}, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconBean;-><init>(ILjava/lang/String;)V

    .line 223
    iget-object v3, p0, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;->iconList:Ljava/util/ArrayList;

    invoke-virtual {v3, v5, v1}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    .line 225
    :cond_5
    iget-boolean v1, p0, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;->hasNetEaseSource:Z

    if-eqz v1, :cond_6

    if-nez v0, :cond_6

    .line 226
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;->iconList:Ljava/util/ArrayList;

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;->netEaseIcon:Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconBean;

    invoke-virtual {v0, v5, v1}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    goto :goto_1

    .line 227
    :cond_6
    iget-boolean v1, p0, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;->hasNetEaseSource:Z

    if-nez v1, :cond_7

    if-eqz v0, :cond_7

    .line 228
    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;->iconList:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    .line 231
    :cond_7
    :goto_1
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "initSoundIconPics--iconList:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;->iconList:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Lcom/hozonauto/commonbase/utils/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->merge(Ljava/lang/Object;)V
    return-void
.end method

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

    invoke-static {v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->legacyJson(Ljava/lang/Object;)Ljava/lang/String;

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

.method private soundItemSelect(I)V
    .locals 3

    .line 281
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "soundItemSelect position="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "SoundIconViewHelper"

    invoke-static {v1, v0}, Lcom/hozonauto/commonbase/utils/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 282
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;->mHandler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;->mDelayRunnable:Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper$DelayRunnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 284
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;->iconList:Ljava/util/ArrayList;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconBean;

    invoke-virtual {v0}, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconBean;->getMediaSource()I

    move-result v0

    .line 287
    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;->iconList:Ljava/util/ArrayList;

    invoke-virtual {v2, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconBean;

    .line 288
    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;->iconList:Ljava/util/ArrayList;

    invoke-virtual {v2, p1}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    .line 289
    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;->iconList:Ljava/util/ArrayList;

    invoke-virtual {v2, v1, p1}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    const/4 v2, 0x1

    .line 291
    invoke-direct {p0, v2, v1, v2}, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;->showIconView(ZZZ)V

    .line 294
    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;->mOnAudioSourceSelect:Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper$OnAudioSourceSelect;

    if-eqz v1, :cond_0

    .line 295
    invoke-virtual {p1}, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconBean;->getMediaSource()I

    move-result p1

    invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->beforeSelect(I)V
    invoke-interface {v1, v0, p1}, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper$OnAudioSourceSelect;->onPageSelect(II)V

    :cond_0
    return-void
.end method


# virtual methods
.method public getCurrentSourceType()I
    .locals 2

    .line 268
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;->iconList:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    return v1

    .line 272
    :cond_0
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;->iconList:Ljava/util/ArrayList;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconBean;

    invoke-virtual {v0}, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconBean;->getMediaSource()I

    move-result v0

    return v0
.end method

.method public getNextSourceName(I)Ljava/lang/String;
    .locals 1

    .line 276
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;->iconList:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconBean;

    invoke-virtual {p1}, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconBean;->getSourceName()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public init(Landroid/content/Context;Lcom/hozonauto/netahome/dockcard/databinding/DockCardItemMediaBinding;)V
    .locals 0

    .line 74
    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;->mContext:Landroid/content/Context;

    .line 75
    iput-object p2, p0, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;->mDockCardItemMediaBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardItemMediaBinding;

    .line 76
    invoke-virtual {p0}, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;->initSoundIconView()V

    return-void
.end method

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

.method public synthetic lambda$setOnAudioSourceSelect$0$SoundIconViewHelper(Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper$OnAudioSourceSelect;)V
    .locals 2

    .line 139
    invoke-virtual {p0}, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;->getCurrentSourceType()I

    move-result v0

    invoke-virtual {p0}, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;->getCurrentSourceType()I

    move-result v1

    invoke-interface {p1, v0, v1}, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper$OnAudioSourceSelect;->onPageSelect(II)V

    return-void
.end method

.method public onDestroy()V
    .locals 0

    return-void
.end method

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

.method public setHasNetEaseSource(Z)V
    .locals 4

    .line 81
    iget-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;->hasNetEaseSource:Z
    iput-boolean p1, p0, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;->hasNetEaseSource:Z
    invoke-static {v0, p1}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->neteaseHelper(ZZ)V

    .line 82
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;->iconList:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_0

    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->merge(Ljava/lang/Object;)V
    return-void

    :cond_0
    const/4 p1, 0x0

    .line 87
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;->iconList:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_1
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconBean;

    .line 88
    invoke-virtual {v1}, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconBean;->getMediaSource()I

    move-result v2

    const/16 v3, 0x8

    if-ne v2, v3, :cond_1

    move-object p1, v1

    goto :goto_0

    .line 92
    :cond_2
    iget-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;->hasNetEaseSource:Z

    const/4 v1, 0x1

    if-eqz v0, :cond_3

    if-nez p1, :cond_3

    .line 93
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;->iconList:Ljava/util/ArrayList;

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;->netEaseIcon:Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconBean;

    invoke-virtual {p1, v1, v0}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    goto :goto_1

    .line 94
    :cond_3
    iget-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;->hasNetEaseSource:Z

    if-nez v0, :cond_4

    if-eqz p1, :cond_4

    .line 95
    invoke-virtual {p0}, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;->getCurrentSourceType()I

    move-result v0

    .line 96
    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;->iconList:Ljava/util/ArrayList;

    invoke-virtual {v2, p1}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    .line 97
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/MediaManager;->getInstance()Lcom/hozonauto/netahome/dockcard/media/MediaManager;

    move-result-object v2

    invoke-virtual {p1}, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconBean;->getMediaSource()I

    move-result p1

    invoke-virtual {v2, p1}, Lcom/hozonauto/netahome/dockcard/media/MediaManager;->removeMediaInfo(I)V

    .line 98
    invoke-virtual {p0}, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;->getCurrentSourceType()I

    move-result p1

    if-eq v0, p1, :cond_4

    .line 100
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/MediaManager;->getInstance()Lcom/hozonauto/netahome/dockcard/media/MediaManager;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/hozonauto/netahome/dockcard/media/MediaManager;->setCurrentMode(I)V

    :cond_4
    :goto_1
    const-string p1, "sound.mode.sp_1.0"

    .line 103
    invoke-static {p1}, Lcom/hozonauto/commonbase/utils/ProtectedSpUtils;->getInstance(Ljava/lang/String;)Lcom/hozonauto/commonbase/utils/ProtectedSpUtils;

    move-result-object v0

    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;->iconList:Ljava/util/ArrayList;

    invoke-static {v2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->legacyJson(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, p1, v2}, Lcom/hozonauto/commonbase/utils/ProtectedSpUtils;->putString(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p1, 0x0

    .line 104
    invoke-direct {p0, v1, p1, p1}, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;->showIconView(ZZZ)V

    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->merge(Ljava/lang/Object;)V
    return-void
.end method

.method public setOnAudioSourceSelect(Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper$OnAudioSourceSelect;)V
    .locals 1

    .line 136
    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;->mOnAudioSourceSelect:Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper$OnAudioSourceSelect;

    .line 138
    new-instance v0, Lcom/hozonauto/netahome/dockcard/media/voiceanim/-$$Lambda$SoundIconViewHelper$-PxrjilJysBbj5RnjTN8l_X0Cmw;

    invoke-direct {v0, p0, p1}, Lcom/hozonauto/netahome/dockcard/media/voiceanim/-$$Lambda$SoundIconViewHelper$-PxrjilJysBbj5RnjTN8l_X0Cmw;-><init>(Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper$OnAudioSourceSelect;)V

    invoke-static {v0}, Lcom/hozonauto/commonbase/utils/ThreadUtils;->runOnMainThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public showCurIcon(I)V
    .locals 4

    .line 180
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "showCurIcon audioSource="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "SoundIconViewHelper"

    invoke-static {v1, v0}, Lcom/hozonauto/commonbase/utils/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 183
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;->iconList:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v1, 0x0

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconBean;

    .line 184
    invoke-virtual {v2}, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconBean;->getMediaSource()I

    move-result v3

    if-ne p1, v3, :cond_0

    move-object v1, v2

    goto :goto_0

    :cond_1
    if-eqz v1, :cond_2

    .line 189
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;->iconList:Ljava/util/ArrayList;

    invoke-virtual {p1, v1}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    goto :goto_1

    .line 191
    :cond_2
    new-instance v1, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconBean;

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/MediaManager;->getInstance()Lcom/hozonauto/netahome/dockcard/media/MediaManager;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/hozonauto/netahome/dockcard/media/MediaManager;->getSourceName(I)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, p1, v0}, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconBean;-><init>(ILjava/lang/String;)V

    .line 193
    :goto_1
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;->iconList:Ljava/util/ArrayList;

    const/4 v0, 0x0

    invoke-virtual {p1, v0, v1}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    const/4 p1, 0x1

    .line 194
    invoke-direct {p0, v0, v0, p1}, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;->showIconView(ZZZ)V

    return-void
.end method
