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
    .registers 4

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
    .registers 1

    .line 41
    iget-object p0, p0, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;->mContext:Landroid/content/Context;

    return-object p0
.end method

.method static synthetic access$200(Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;)Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaTypeExpandBinding;
    .registers 1

    .line 41
    iget-object p0, p0, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;->typeBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaTypeExpandBinding;

    return-object p0
.end method

.method static synthetic access$300(Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;ZZZ)V
    .registers 4

    .line 41
    invoke-direct {p0, p1, p2, p3}, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;->showIconView(ZZZ)V

    return-void
.end method

.method static synthetic access$400(Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;)Landroid/os/Handler;
    .registers 1

    .line 41
    iget-object p0, p0, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;->mHandler:Landroid/os/Handler;

    return-object p0
.end method

.method static synthetic access$500(Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;)Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper$DelayRunnable;
    .registers 1

    .line 41
    iget-object p0, p0, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;->mDelayRunnable:Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper$DelayRunnable;

    return-object p0
.end method

.method static synthetic access$600(Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;I)V
    .registers 2

    .line 41
    invoke-direct {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;->soundItemSelect(I)V

    return-void
.end method

.method public static getInstance()Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;
    .registers 1

    .line 66
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper$HelpHolder;->access$000()Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;

    move-result-object v0

    return-object v0
.end method

.method private initSoundData()V
    .registers 8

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

    if-eqz v0, :cond_5c

    .line 244
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;->iconList:Ljava/util/ArrayList;

    iget-object v5, p0, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;->netEaseIcon:Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconBean;

    invoke-virtual {v0, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 246
    :cond_5c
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
    .registers 10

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

    if-eqz v1, :cond_32

    .line 201
    invoke-direct {p0}, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;->initSoundData()V

    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->merge(Ljava/lang/Object;)V

    return-void

    .line 205
    :cond_32
    const-class v1, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconBean;

    invoke-static {v0, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->restoreLegacy(Ljava/lang/String;Ljava/lang/Class;)Ljava/util/ArrayList;

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;->iconList:Ljava/util/ArrayList;

    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->merge(Ljava/lang/Object;)V

    return-void
.end method

.method private initSoundIconRecyclerView()V
    .registers 4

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
    .registers 7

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

    if-eqz p3, :cond_41

    const-string p3, "sound.mode.sp_1.0"

    .line 314
    invoke-static {p3}, Lcom/hozonauto/commonbase/utils/ProtectedSpUtils;->getInstance(Ljava/lang/String;)Lcom/hozonauto/commonbase/utils/ProtectedSpUtils;

    move-result-object v0

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;->iconList:Ljava/util/ArrayList;

    invoke-static {v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->legacyJson(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, p3, v1}, Lcom/hozonauto/commonbase/utils/ProtectedSpUtils;->putString(Ljava/lang/String;Ljava/lang/String;)V

    :cond_41
    const/4 p3, 0x2

    const/4 v0, 0x0

    if-eqz p1, :cond_5d

    if-eqz p2, :cond_4f

    .line 320
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;->soundIconViewAdapter:Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewAdapter;

    iget-object p3, p0, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;->iconList:Ljava/util/ArrayList;

    invoke-virtual {p1, p3}, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewAdapter;->setData(Ljava/util/List;)V

    goto :goto_5a

    .line 322
    :cond_4f
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;->soundIconViewAdapter:Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewAdapter;

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;->iconList:Ljava/util/ArrayList;

    invoke-static {v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->compact(Ljava/lang/Object;)Ljava/util/List;

    move-result-object p3

    invoke-virtual {p1, p3}, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewAdapter;->setData(Ljava/util/List;)V

    .line 324
    :goto_5a
    iput-boolean p2, p0, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;->isIconExp:Z

    goto :goto_74

    .line 326
    :cond_5d
    iget-boolean p1, p0, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;->isIconExp:Z

    if-eqz p1, :cond_69

    .line 327
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;->soundIconViewAdapter:Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewAdapter;

    iget-object p2, p0, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;->iconList:Ljava/util/ArrayList;

    invoke-virtual {p1, p2}, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewAdapter;->setData(Ljava/util/List;)V

    goto :goto_74

    .line 329
    :cond_69
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;->soundIconViewAdapter:Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewAdapter;

    iget-object p2, p0, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;->iconList:Ljava/util/ArrayList;

    invoke-static {p2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->compact(Ljava/lang/Object;)Ljava/util/List;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewAdapter;->setData(Ljava/util/List;)V

    .line 332
    :goto_74
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;->typeBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaTypeExpandBinding;

    iget-object p1, p1, Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaTypeExpandBinding;->dockCardIvArrowClose:Lcom/hozonauto/commonbase/widget/HzImageView;

    iget-boolean p2, p0, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;->isIconExp:Z

    if-eqz p2, :cond_7f

    sget p2, Lcom/hozonauto/netahome/dockcard/R$drawable;->ic_music_collapse_nor_ep32:I

    goto :goto_81

    :cond_7f
    sget p2, Lcom/hozonauto/netahome/dockcard/R$drawable;->ic_music_expand_nor_ep32:I

    :goto_81
    invoke-virtual {p1, p2}, Lcom/hozonauto/commonbase/widget/HzImageView;->setImageResource(I)V

    .line 333
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;->typeBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaTypeExpandBinding;

    iget-object p1, p1, Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaTypeExpandBinding;->dockCardIvArrowClose:Lcom/hozonauto/commonbase/widget/HzImageView;

    iget-boolean p2, p0, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;->isIconExp:Z

    if-eqz p2, :cond_8f

    const-string p2, "open"

    goto :goto_91

    :cond_8f
    const-string p2, "close"

    :goto_91
    invoke-virtual {p1, p2}, Landroid/widget/ImageView;->setTag(Ljava/lang/Object;)V

    .line 334
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;->soundIconViewAdapter:Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewAdapter;

    invoke-virtual {p1}, Landroidx/recyclerview/widget/RecyclerView$Adapter;->notifyDataSetChanged()V

    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->refresh(Ljava/lang/Object;)V

    return-void
.end method

.method private soundItemSelect(I)V
    .registers 5

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;->iconList:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-ltz p1, :cond_a

    if-lt p1, v0, :cond_b

    :cond_a
    return-void

    .line 281
    :cond_b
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

    if-eqz v1, :cond_59

    .line 295
    invoke-virtual {p1}, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconBean;->getMediaSource()I

    move-result p1

    invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->beforeSelect(I)V

    invoke-interface {v1, v0, p1}, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper$OnAudioSourceSelect;->onPageSelect(II)V

    :cond_59
    return-void
.end method


# virtual methods
.method public getCurrentSourceType()I
    .registers 3

    .line 268
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;->iconList:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_a

    return v1

    .line 272
    :cond_a
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;->iconList:Ljava/util/ArrayList;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconBean;

    invoke-virtual {v0}, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconBean;->getMediaSource()I

    move-result v0

    return v0
.end method

.method public getNextSourceName(I)Ljava/lang/String;
    .registers 3

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;->iconList:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-ltz p1, :cond_a

    if-lt p1, v0, :cond_d

    :cond_a
    const-string v0, ""

    return-object v0

    .line 276
    :cond_d
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;->iconList:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconBean;

    invoke-virtual {p1}, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconBean;->getSourceName()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public init(Landroid/content/Context;Lcom/hozonauto/netahome/dockcard/databinding/DockCardItemMediaBinding;)V
    .registers 3

    .line 74
    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;->mContext:Landroid/content/Context;

    .line 75
    iput-object p2, p0, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;->mDockCardItemMediaBinding:Lcom/hozonauto/netahome/dockcard/databinding/DockCardItemMediaBinding;

    .line 76
    invoke-virtual {p0}, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;->initSoundIconView()V

    return-void
.end method

.method public initSoundIconView()V
    .registers 3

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
    .registers 4

    .line 139
    invoke-virtual {p0}, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;->getCurrentSourceType()I

    move-result v0

    invoke-virtual {p0}, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;->getCurrentSourceType()I

    move-result v1

    invoke-interface {p1, v0, v1}, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper$OnAudioSourceSelect;->onPageSelect(II)V

    return-void
.end method

.method public onDestroy()V
    .registers 1

    return-void
.end method

.method public setCurrentSource(I)V
    .registers 7

    .line 108
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;->iconList:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_9

    return-void

    .line 111
    :cond_9
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;->iconList:Ljava/util/ArrayList;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconBean;

    invoke-virtual {v0}, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconBean;->getMediaSource()I

    move-result v0

    if-ne v0, p1, :cond_19

    return-void

    :cond_19
    const/4 v0, 0x0

    .line 116
    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;->iconList:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_20
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_33

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconBean;

    .line 117
    invoke-virtual {v3}, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconBean;->getMediaSource()I

    move-result v4

    if-ne v4, p1, :cond_20

    move-object v0, v3

    :cond_33
    if-nez v0, :cond_36

    return-void

    .line 125
    :cond_36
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

    if-eqz v0, :cond_4e

    .line 131
    invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->beforeSelect(I)V

    invoke-interface {v0, p1, p1}, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper$OnAudioSourceSelect;->onPageSelect(II)V

    :cond_4e
    return-void
.end method

.method public setHasNetEaseSource(Z)V
    .registers 3

    iget-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;->hasNetEaseSource:Z

    iput-boolean p1, p0, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;->hasNetEaseSource:Z

    invoke-static {v0, p1}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->neteaseHelper(ZZ)V

    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->merge(Ljava/lang/Object;)V

    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->refreshView(Ljava/lang/Object;)V

    return-void
.end method

.method public setOnAudioSourceSelect(Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper$OnAudioSourceSelect;)V
    .registers 3

    .line 136
    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;->mOnAudioSourceSelect:Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper$OnAudioSourceSelect;

    .line 138
    new-instance v0, Lcom/hozonauto/netahome/dockcard/media/voiceanim/-$$Lambda$SoundIconViewHelper$-PxrjilJysBbj5RnjTN8l_X0Cmw;

    invoke-direct {v0, p0, p1}, Lcom/hozonauto/netahome/dockcard/media/voiceanim/-$$Lambda$SoundIconViewHelper$-PxrjilJysBbj5RnjTN8l_X0Cmw;-><init>(Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper$OnAudioSourceSelect;)V

    invoke-static {v0}, Lcom/hozonauto/commonbase/utils/ThreadUtils;->runOnMainThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public showCurIcon(I)V
    .registers 6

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

    :cond_1d
    :goto_1d
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_31

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconBean;

    .line 184
    invoke-virtual {v2}, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconBean;->getMediaSource()I

    move-result v3

    if-ne p1, v3, :cond_1d

    move-object v1, v2

    goto :goto_1d

    :cond_31
    if-eqz v1, :cond_39

    .line 189
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;->iconList:Ljava/util/ArrayList;

    invoke-virtual {p1, v1}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    goto :goto_3f

    .line 191
    :cond_39
    const/4 v0, 0x1

    const/4 v1, 0x0

    invoke-direct {p0, v0, v1, v1}, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;->showIconView(ZZZ)V

    return-void

    .line 193
    :goto_3f
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;->iconList:Ljava/util/ArrayList;

    const/4 v0, 0x0

    invoke-virtual {p1, v0, v1}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    const/4 p1, 0x1

    .line 194
    invoke-direct {p0, v0, v0, p1}, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;->showIconView(ZZZ)V

    return-void
.end method
