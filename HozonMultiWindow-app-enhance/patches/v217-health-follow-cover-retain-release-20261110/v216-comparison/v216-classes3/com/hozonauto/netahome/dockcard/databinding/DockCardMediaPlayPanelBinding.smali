.class public final Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaPlayPanelBinding;
.super Ljava/lang/Object;
.source "DockCardMediaPlayPanelBinding.java"

# interfaces
.implements Landroidx/viewbinding/ViewBinding;


# instance fields
.field public final dockCardBtnList:Lcom/hozonauto/commonbase/widget/HzButton;
    .annotation build Landroidx/annotation/NonNull;
    .end annotation
.end field

.field public final dockCardBtnLoop:Lcom/hozonauto/commonbase/widget/HzButton;
    .annotation build Landroidx/annotation/NonNull;
    .end annotation
.end field

.field public final dockCardBtnNext:Lcom/hozonauto/commonbase/widget/HzButton;
    .annotation build Landroidx/annotation/NonNull;
    .end annotation
.end field

.field public final dockCardBtnPlayPause:Lcom/hozonauto/commonbase/widget/HzButton;
    .annotation build Landroidx/annotation/NonNull;
    .end annotation
.end field

.field public final dockCardBtnPrevious:Lcom/hozonauto/commonbase/widget/HzButton;
    .annotation build Landroidx/annotation/NonNull;
    .end annotation
.end field

.field public final dockCardClPlayPanel:Landroidx/constraintlayout/widget/ConstraintLayout;
    .annotation build Landroidx/annotation/NonNull;
    .end annotation
.end field

.field private final rootView:Landroidx/constraintlayout/widget/ConstraintLayout;
    .annotation build Landroidx/annotation/NonNull;
    .end annotation
.end field


# direct methods
.method private constructor <init>(Landroidx/constraintlayout/widget/ConstraintLayout;Lcom/hozonauto/commonbase/widget/HzButton;Lcom/hozonauto/commonbase/widget/HzButton;Lcom/hozonauto/commonbase/widget/HzButton;Lcom/hozonauto/commonbase/widget/HzButton;Lcom/hozonauto/commonbase/widget/HzButton;Landroidx/constraintlayout/widget/ConstraintLayout;)V
    .registers 8
    .param p1    # Landroidx/constraintlayout/widget/ConstraintLayout;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Lcom/hozonauto/commonbase/widget/HzButton;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .param p3    # Lcom/hozonauto/commonbase/widget/HzButton;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .param p4    # Lcom/hozonauto/commonbase/widget/HzButton;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .param p5    # Lcom/hozonauto/commonbase/widget/HzButton;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .param p6    # Lcom/hozonauto/commonbase/widget/HzButton;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .param p7    # Landroidx/constraintlayout/widget/ConstraintLayout;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param

    .line 42
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 43
    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaPlayPanelBinding;->rootView:Landroidx/constraintlayout/widget/ConstraintLayout;

    .line 44
    iput-object p2, p0, Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaPlayPanelBinding;->dockCardBtnList:Lcom/hozonauto/commonbase/widget/HzButton;

    .line 45
    iput-object p3, p0, Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaPlayPanelBinding;->dockCardBtnLoop:Lcom/hozonauto/commonbase/widget/HzButton;

    .line 46
    iput-object p4, p0, Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaPlayPanelBinding;->dockCardBtnNext:Lcom/hozonauto/commonbase/widget/HzButton;

    .line 47
    iput-object p5, p0, Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaPlayPanelBinding;->dockCardBtnPlayPause:Lcom/hozonauto/commonbase/widget/HzButton;

    .line 48
    iput-object p6, p0, Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaPlayPanelBinding;->dockCardBtnPrevious:Lcom/hozonauto/commonbase/widget/HzButton;

    .line 49
    iput-object p7, p0, Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaPlayPanelBinding;->dockCardClPlayPanel:Landroidx/constraintlayout/widget/ConstraintLayout;

    return-void
.end method

.method public static bind(Landroid/view/View;)Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaPlayPanelBinding;
    .registers 10
    .param p0    # Landroid/view/View;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroidx/annotation/NonNull;
    .end annotation

    .line 79
    sget v0, Lcom/hozonauto/netahome/dockcard/R$id;->dock_card_btn_list:I

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    move-object v3, v0

    check-cast v3, Lcom/hozonauto/commonbase/widget/HzButton;

    if-eqz v3, :cond_5b

    .line 84
    sget v0, Lcom/hozonauto/netahome/dockcard/R$id;->dock_card_btn_loop:I

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    move-object v4, v0

    check-cast v4, Lcom/hozonauto/commonbase/widget/HzButton;

    if-eqz v4, :cond_58

    .line 89
    sget v0, Lcom/hozonauto/netahome/dockcard/R$id;->dock_card_btn_next:I

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    move-object v5, v0

    check-cast v5, Lcom/hozonauto/commonbase/widget/HzButton;

    if-eqz v5, :cond_55

    .line 94
    sget v0, Lcom/hozonauto/netahome/dockcard/R$id;->dock_card_btn_play_pause:I

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    move-object v6, v0

    check-cast v6, Lcom/hozonauto/commonbase/widget/HzButton;

    if-eqz v6, :cond_52

    .line 99
    sget v0, Lcom/hozonauto/netahome/dockcard/R$id;->dock_card_btn_previous:I

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    move-object v7, v0

    check-cast v7, Lcom/hozonauto/commonbase/widget/HzButton;

    if-eqz v7, :cond_4f

    .line 104
    sget v0, Lcom/hozonauto/netahome/dockcard/R$id;->dock_card_cl_play_panel:I

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    move-object v8, v0

    check-cast v8, Landroidx/constraintlayout/widget/ConstraintLayout;

    if-eqz v8, :cond_4c

    .line 109
    new-instance v0, Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaPlayPanelBinding;

    move-object v2, p0

    check-cast v2, Landroidx/constraintlayout/widget/ConstraintLayout;

    move-object v1, v0

    invoke-direct/range {v1 .. v8}, Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaPlayPanelBinding;-><init>(Landroidx/constraintlayout/widget/ConstraintLayout;Lcom/hozonauto/commonbase/widget/HzButton;Lcom/hozonauto/commonbase/widget/HzButton;Lcom/hozonauto/commonbase/widget/HzButton;Lcom/hozonauto/commonbase/widget/HzButton;Lcom/hozonauto/commonbase/widget/HzButton;Landroidx/constraintlayout/widget/ConstraintLayout;)V

    return-object v0

    :cond_4c
    const-string p0, "dockCardClPlayPanel"

    goto :goto_5d

    :cond_4f
    const-string p0, "dockCardBtnPrevious"

    goto :goto_5d

    :cond_52
    const-string p0, "dockCardBtnPlayPause"

    goto :goto_5d

    :cond_55
    const-string p0, "dockCardBtnNext"

    goto :goto_5d

    :cond_58
    const-string p0, "dockCardBtnLoop"

    goto :goto_5d

    :cond_5b
    const-string p0, "dockCardBtnList"

    .line 113
    :goto_5d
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

    .line 17
    invoke-virtual {p0}, Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaPlayPanelBinding;->getRoot()Landroidx/constraintlayout/widget/ConstraintLayout;

    move-result-object v0

    return-object v0
.end method

.method public getRoot()Landroidx/constraintlayout/widget/ConstraintLayout;
    .registers 2
    .annotation build Landroidx/annotation/NonNull;
    .end annotation

    .line 55
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaPlayPanelBinding;->rootView:Landroidx/constraintlayout/widget/ConstraintLayout;

    return-object v0
.end method
