.class public final Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaCoverOrLyricBinding;
.super Ljava/lang/Object;
.source "DockCardMediaCoverOrLyricBinding.java"

# interfaces
.implements Landroidx/viewbinding/ViewBinding;


# instance fields
.field public final dockCardMediaCover:Landroidx/constraintlayout/widget/ConstraintLayout;
    .annotation build Landroidx/annotation/NonNull;
    .end annotation
.end field

.field public final lyricProgressBar:Lcom/hozonauto/commonbase/widget/HzProgressBar;
    .annotation build Landroidx/annotation/NonNull;
    .end annotation
.end field

.field public final lyricView:Lcom/hozonauto/netahome/dockcard/view/LyricView;
    .annotation build Landroidx/annotation/NonNull;
    .end annotation
.end field

.field public final mediaCoverView:Lcom/hozonauto/netahome/dockcard/view/MediaCoverView;
    .annotation build Landroidx/annotation/NonNull;
    .end annotation
.end field

.field private final rootView:Landroidx/constraintlayout/widget/ConstraintLayout;
    .annotation build Landroidx/annotation/NonNull;
    .end annotation
.end field


# direct methods
.method private constructor <init>(Landroidx/constraintlayout/widget/ConstraintLayout;Landroidx/constraintlayout/widget/ConstraintLayout;Lcom/hozonauto/commonbase/widget/HzProgressBar;Lcom/hozonauto/netahome/dockcard/view/LyricView;Lcom/hozonauto/netahome/dockcard/view/MediaCoverView;)V
    .registers 6
    .param p1    # Landroidx/constraintlayout/widget/ConstraintLayout;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Landroidx/constraintlayout/widget/ConstraintLayout;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .param p3    # Lcom/hozonauto/commonbase/widget/HzProgressBar;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .param p4    # Lcom/hozonauto/netahome/dockcard/view/LyricView;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .param p5    # Lcom/hozonauto/netahome/dockcard/view/MediaCoverView;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param

    .line 37
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 38
    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaCoverOrLyricBinding;->rootView:Landroidx/constraintlayout/widget/ConstraintLayout;

    .line 39
    iput-object p2, p0, Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaCoverOrLyricBinding;->dockCardMediaCover:Landroidx/constraintlayout/widget/ConstraintLayout;

    .line 40
    iput-object p3, p0, Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaCoverOrLyricBinding;->lyricProgressBar:Lcom/hozonauto/commonbase/widget/HzProgressBar;

    .line 41
    iput-object p4, p0, Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaCoverOrLyricBinding;->lyricView:Lcom/hozonauto/netahome/dockcard/view/LyricView;

    .line 42
    iput-object p5, p0, Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaCoverOrLyricBinding;->mediaCoverView:Lcom/hozonauto/netahome/dockcard/view/MediaCoverView;

    return-void
.end method

.method public static bind(Landroid/view/View;)Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaCoverOrLyricBinding;
    .registers 8
    .param p0    # Landroid/view/View;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroidx/annotation/NonNull;
    .end annotation

    .line 72
    sget v0, Lcom/hozonauto/netahome/dockcard/R$id;->dock_card_media_cover:I

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    move-object v3, v0

    check-cast v3, Landroidx/constraintlayout/widget/ConstraintLayout;

    if-eqz v3, :cond_3f

    .line 77
    sget v0, Lcom/hozonauto/netahome/dockcard/R$id;->lyric_progress_bar:I

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    move-object v4, v0

    check-cast v4, Lcom/hozonauto/commonbase/widget/HzProgressBar;

    if-eqz v4, :cond_3c

    .line 82
    sget v0, Lcom/hozonauto/netahome/dockcard/R$id;->lyric_view:I

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    move-object v5, v0

    check-cast v5, Lcom/hozonauto/netahome/dockcard/view/LyricView;

    if-eqz v5, :cond_39

    .line 87
    sget v0, Lcom/hozonauto/netahome/dockcard/R$id;->media_cover_view:I

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    move-object v6, v0

    check-cast v6, Lcom/hozonauto/netahome/dockcard/view/MediaCoverView;

    if-eqz v6, :cond_36

    .line 92
    new-instance v0, Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaCoverOrLyricBinding;

    move-object v2, p0

    check-cast v2, Landroidx/constraintlayout/widget/ConstraintLayout;

    move-object v1, v0

    invoke-direct/range {v1 .. v6}, Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaCoverOrLyricBinding;-><init>(Landroidx/constraintlayout/widget/ConstraintLayout;Landroidx/constraintlayout/widget/ConstraintLayout;Lcom/hozonauto/commonbase/widget/HzProgressBar;Lcom/hozonauto/netahome/dockcard/view/LyricView;Lcom/hozonauto/netahome/dockcard/view/MediaCoverView;)V

    return-object v0

    :cond_36
    const-string p0, "mediaCoverView"

    goto :goto_41

    :cond_39
    const-string p0, "lyricView"

    goto :goto_41

    :cond_3c
    const-string p0, "lyricProgressBar"

    goto :goto_41

    :cond_3f
    const-string p0, "dockCardMediaCover"

    .line 95
    :goto_41
    new-instance v0, Ljava/lang/NullPointerException;

    const-string v1, "Missing required view with ID: "

    invoke-virtual {v1, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw v0
.end method


# virtual methods
.method public bridge synthetic getRoot()Landroid/view/View;
    .registers 2
    .annotation build Landroidx/annotation/NonNull;
    .end annotation

    .line 19
    invoke-virtual {p0}, Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaCoverOrLyricBinding;->getRoot()Landroidx/constraintlayout/widget/ConstraintLayout;

    move-result-object v0

    return-object v0
.end method

.method public getRoot()Landroidx/constraintlayout/widget/ConstraintLayout;
    .registers 2
    .annotation build Landroidx/annotation/NonNull;
    .end annotation

    .line 48
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaCoverOrLyricBinding;->rootView:Landroidx/constraintlayout/widget/ConstraintLayout;

    return-object v0
.end method
