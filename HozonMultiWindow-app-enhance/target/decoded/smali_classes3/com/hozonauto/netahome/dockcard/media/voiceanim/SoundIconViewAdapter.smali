.class public Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewAdapter;
.super Landroidx/recyclerview/widget/RecyclerView$Adapter;
.source "SoundIconViewAdapter.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewAdapter$SoundIconCallBack;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroidx/recyclerview/widget/RecyclerView$Adapter<",
        "Landroidx/recyclerview/widget/RecyclerView$ViewHolder;",
        ">;"
    }
.end annotation


# static fields
.field public static iconCallBack:Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewAdapter$SoundIconCallBack;


# instance fields
.field private final selectedLease:Ljava/lang/Object;

.field private iconList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconBean;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    .line 25
    invoke-direct {p0}, Landroidx/recyclerview/widget/RecyclerView$Adapter;-><init>()V

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->captureCardLease()Ljava/lang/Object;
    move-result-object v0
    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewAdapter;->selectedLease:Ljava/lang/Object;
    return-void
.end method

.method static synthetic lambda$onBindViewHolder$0(ILandroid/view/View;)V
    .locals 2

    .line 51
    invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->sourceItemCurrent(Landroid/view/View;)Z
    move-result v0
    if-nez v0, :selected_source_view_current
    return-void
    :selected_source_view_current
    move-object v1, p1
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "select sound index:"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "SoundIconViewAdapter"

    invoke-static {v0, p1}, Lcom/hozonauto/commonbase/utils/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    if-nez p0, :cond_0

    return-void

    .line 53
    :cond_0
    sget-object p1, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewAdapter;->iconCallBack:Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewAdapter$SoundIconCallBack;

    invoke-static {v1, p0, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->pauseRestoredForSourceClick(Landroid/view/View;ILjava/lang/Object;)V
    invoke-interface {p1, p0}, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewAdapter$SoundIconCallBack;->onSoundTypeSelect(I)V

    return-void
.end method

.method public static setSoundIconCallBack(Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewAdapter$SoundIconCallBack;)V
    .locals 0

    .line 30
    sput-object p0, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewAdapter;->iconCallBack:Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewAdapter$SoundIconCallBack;

    return-void
.end method


# virtual methods
.method public getItemCount()I
    .locals 1

    .line 64
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewAdapter;->iconList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    return v0
.end method

.method public getItemViewType(I)I
    .locals 0

    return p1
.end method

.method public onBindViewHolder(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;I)V
    .locals 2

    .line 47
    iget-object p1, p1, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->itemView:Landroid/view/View;

    check-cast p1, Landroid/widget/ImageView;

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewAdapter;->selectedLease:Ljava/lang/Object;
    invoke-static {p1, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->sourceItemBound(Landroid/view/View;Ljava/lang/Object;)V

    .line 48
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/MediaManager;->getInstance()Lcom/hozonauto/netahome/dockcard/media/MediaManager;

    move-result-object v0

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewAdapter;->iconList:Ljava/util/List;

    invoke-interface {v1, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconBean;

    invoke-virtual {v1}, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconBean;->getMediaSource()I

    move-result v1

    invoke-static {p1, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->sourceItemTargetBound(Landroid/view/View;I)V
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

.method public onCreateViewHolder(Landroid/view/ViewGroup;I)Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
    .locals 2

    .line 40
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-static {p2}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p2

    sget v0, Lcom/hozonauto/netahome/dockcard/R$layout;->dock_card_item_music_icon:I

    const/4 v1, 0x0

    invoke-virtual {p2, v0, p1, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    .line 41
    new-instance p2, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewAdapter$1;

    invoke-direct {p2, p0, p1}, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewAdapter$1;-><init>(Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewAdapter;Landroid/view/View;)V

    return-object p2
.end method

.method public setData(Ljava/util/List;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconBean;",
            ">;)V"
        }
    .end annotation

    .line 34
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "setData "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "SoundIconViewAdapter"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 35
    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewAdapter;->iconList:Ljava/util/List;

    return-void
.end method
