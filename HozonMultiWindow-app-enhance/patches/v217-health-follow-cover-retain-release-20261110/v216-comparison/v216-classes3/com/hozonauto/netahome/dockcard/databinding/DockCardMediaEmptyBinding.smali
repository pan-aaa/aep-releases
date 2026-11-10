.class public final Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaEmptyBinding;
.super Ljava/lang/Object;
.source "DockCardMediaEmptyBinding.java"

# interfaces
.implements Landroidx/viewbinding/ViewBinding;


# instance fields
.field public final dockCardMediaEmpty:Landroidx/constraintlayout/widget/ConstraintLayout;
    .annotation build Landroidx/annotation/NonNull;
    .end annotation
.end field

.field public final emptyBtn:Lcom/hozonauto/commonbase/widget/HzButton;
    .annotation build Landroidx/annotation/NonNull;
    .end annotation
.end field

.field public final emptyIv:Lcom/hozonauto/commonbase/widget/HzImageView;
    .annotation build Landroidx/annotation/NonNull;
    .end annotation
.end field

.field public final emptyRlPlayer:Landroid/widget/RelativeLayout;
    .annotation build Landroidx/annotation/NonNull;
    .end annotation
.end field

.field public final emptyTv:Lcom/hozonauto/commonbase/widget/HzTextView;
    .annotation build Landroidx/annotation/NonNull;
    .end annotation
.end field

.field public final guideLineBtn:Landroidx/constraintlayout/widget/Guideline;
    .annotation build Landroidx/annotation/NonNull;
    .end annotation
.end field

.field public final guideLineTv:Landroidx/constraintlayout/widget/Guideline;
    .annotation build Landroidx/annotation/NonNull;
    .end annotation
.end field

.field public final musicDefaultCover:Lcom/hozonauto/commonbase/widget/HzCircleImageView;
    .annotation build Landroidx/annotation/NonNull;
    .end annotation
.end field

.field public final musicDefaultPlayer:Lcom/hozonauto/commonbase/widget/HzImageView;
    .annotation build Landroidx/annotation/NonNull;
    .end annotation
.end field

.field private final rootView:Landroidx/constraintlayout/widget/ConstraintLayout;
    .annotation build Landroidx/annotation/NonNull;
    .end annotation
.end field


# direct methods
.method private constructor <init>(Landroidx/constraintlayout/widget/ConstraintLayout;Landroidx/constraintlayout/widget/ConstraintLayout;Lcom/hozonauto/commonbase/widget/HzButton;Lcom/hozonauto/commonbase/widget/HzImageView;Landroid/widget/RelativeLayout;Lcom/hozonauto/commonbase/widget/HzTextView;Landroidx/constraintlayout/widget/Guideline;Landroidx/constraintlayout/widget/Guideline;Lcom/hozonauto/commonbase/widget/HzCircleImageView;Lcom/hozonauto/commonbase/widget/HzImageView;)V
    .registers 11
    .param p1    # Landroidx/constraintlayout/widget/ConstraintLayout;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Landroidx/constraintlayout/widget/ConstraintLayout;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .param p3    # Lcom/hozonauto/commonbase/widget/HzButton;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .param p4    # Lcom/hozonauto/commonbase/widget/HzImageView;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .param p5    # Landroid/widget/RelativeLayout;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .param p6    # Lcom/hozonauto/commonbase/widget/HzTextView;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .param p7    # Landroidx/constraintlayout/widget/Guideline;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .param p8    # Landroidx/constraintlayout/widget/Guideline;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .param p9    # Lcom/hozonauto/commonbase/widget/HzCircleImageView;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .param p10    # Lcom/hozonauto/commonbase/widget/HzImageView;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param

    .line 57
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 58
    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaEmptyBinding;->rootView:Landroidx/constraintlayout/widget/ConstraintLayout;

    .line 59
    iput-object p2, p0, Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaEmptyBinding;->dockCardMediaEmpty:Landroidx/constraintlayout/widget/ConstraintLayout;

    .line 60
    iput-object p3, p0, Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaEmptyBinding;->emptyBtn:Lcom/hozonauto/commonbase/widget/HzButton;

    .line 61
    iput-object p4, p0, Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaEmptyBinding;->emptyIv:Lcom/hozonauto/commonbase/widget/HzImageView;

    .line 62
    iput-object p5, p0, Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaEmptyBinding;->emptyRlPlayer:Landroid/widget/RelativeLayout;

    .line 63
    iput-object p6, p0, Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaEmptyBinding;->emptyTv:Lcom/hozonauto/commonbase/widget/HzTextView;

    .line 64
    iput-object p7, p0, Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaEmptyBinding;->guideLineBtn:Landroidx/constraintlayout/widget/Guideline;

    .line 65
    iput-object p8, p0, Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaEmptyBinding;->guideLineTv:Landroidx/constraintlayout/widget/Guideline;

    .line 66
    iput-object p9, p0, Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaEmptyBinding;->musicDefaultCover:Lcom/hozonauto/commonbase/widget/HzCircleImageView;

    .line 67
    iput-object p10, p0, Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaEmptyBinding;->musicDefaultPlayer:Lcom/hozonauto/commonbase/widget/HzImageView;

    return-void
.end method

.method public static bind(Landroid/view/View;)Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaEmptyBinding;
    .registers 13
    .param p0    # Landroid/view/View;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroidx/annotation/NonNull;
    .end annotation

    .line 97
    sget v0, Lcom/hozonauto/netahome/dockcard/R$id;->dock_card_media_empty:I

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    move-object v3, v0

    check-cast v3, Landroidx/constraintlayout/widget/ConstraintLayout;

    if-eqz v3, :cond_85

    .line 102
    sget v0, Lcom/hozonauto/netahome/dockcard/R$id;->empty_btn:I

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    move-object v4, v0

    check-cast v4, Lcom/hozonauto/commonbase/widget/HzButton;

    if-eqz v4, :cond_82

    .line 107
    sget v0, Lcom/hozonauto/netahome/dockcard/R$id;->empty_iv:I

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    move-object v5, v0

    check-cast v5, Lcom/hozonauto/commonbase/widget/HzImageView;

    if-eqz v5, :cond_7f

    .line 112
    sget v0, Lcom/hozonauto/netahome/dockcard/R$id;->empty_rl_player:I

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    move-object v6, v0

    check-cast v6, Landroid/widget/RelativeLayout;

    if-eqz v6, :cond_7c

    .line 117
    sget v0, Lcom/hozonauto/netahome/dockcard/R$id;->empty_tv:I

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    move-object v7, v0

    check-cast v7, Lcom/hozonauto/commonbase/widget/HzTextView;

    if-eqz v7, :cond_79

    .line 122
    sget v0, Lcom/hozonauto/netahome/dockcard/R$id;->guide_line_btn:I

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    move-object v8, v0

    check-cast v8, Landroidx/constraintlayout/widget/Guideline;

    if-eqz v8, :cond_76

    .line 127
    sget v0, Lcom/hozonauto/netahome/dockcard/R$id;->guide_line_tv:I

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    move-object v9, v0

    check-cast v9, Landroidx/constraintlayout/widget/Guideline;

    if-eqz v9, :cond_73

    .line 132
    sget v0, Lcom/hozonauto/netahome/dockcard/R$id;->music_default_cover:I

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    move-object v10, v0

    check-cast v10, Lcom/hozonauto/commonbase/widget/HzCircleImageView;

    if-eqz v10, :cond_70

    .line 137
    sget v0, Lcom/hozonauto/netahome/dockcard/R$id;->music_default_player:I

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    move-object v11, v0

    check-cast v11, Lcom/hozonauto/commonbase/widget/HzImageView;

    if-eqz v11, :cond_6d

    .line 142
    new-instance v0, Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaEmptyBinding;

    move-object v2, p0

    check-cast v2, Landroidx/constraintlayout/widget/ConstraintLayout;

    move-object v1, v0

    invoke-direct/range {v1 .. v11}, Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaEmptyBinding;-><init>(Landroidx/constraintlayout/widget/ConstraintLayout;Landroidx/constraintlayout/widget/ConstraintLayout;Lcom/hozonauto/commonbase/widget/HzButton;Lcom/hozonauto/commonbase/widget/HzImageView;Landroid/widget/RelativeLayout;Lcom/hozonauto/commonbase/widget/HzTextView;Landroidx/constraintlayout/widget/Guideline;Landroidx/constraintlayout/widget/Guideline;Lcom/hozonauto/commonbase/widget/HzCircleImageView;Lcom/hozonauto/commonbase/widget/HzImageView;)V

    return-object v0

    :cond_6d
    const-string p0, "musicDefaultPlayer"

    goto :goto_87

    :cond_70
    const-string p0, "musicDefaultCover"

    goto :goto_87

    :cond_73
    const-string p0, "guideLineTv"

    goto :goto_87

    :cond_76
    const-string p0, "guideLineBtn"

    goto :goto_87

    :cond_79
    const-string p0, "emptyTv"

    goto :goto_87

    :cond_7c
    const-string p0, "emptyRlPlayer"

    goto :goto_87

    :cond_7f
    const-string p0, "emptyIv"

    goto :goto_87

    :cond_82
    const-string p0, "emptyBtn"

    goto :goto_87

    :cond_85
    const-string p0, "dockCardMediaEmpty"

    .line 146
    :goto_87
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

    .line 22
    invoke-virtual {p0}, Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaEmptyBinding;->getRoot()Landroidx/constraintlayout/widget/ConstraintLayout;

    move-result-object v0

    return-object v0
.end method

.method public getRoot()Landroidx/constraintlayout/widget/ConstraintLayout;
    .registers 2
    .annotation build Landroidx/annotation/NonNull;
    .end annotation

    .line 73
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaEmptyBinding;->rootView:Landroidx/constraintlayout/widget/ConstraintLayout;

    return-object v0
.end method
