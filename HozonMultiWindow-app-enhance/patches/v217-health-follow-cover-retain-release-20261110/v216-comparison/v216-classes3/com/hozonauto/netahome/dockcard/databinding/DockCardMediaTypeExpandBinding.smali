.class public final Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaTypeExpandBinding;
.super Ljava/lang/Object;
.source "DockCardMediaTypeExpandBinding.java"

# interfaces
.implements Landroidx/viewbinding/ViewBinding;


# instance fields
.field public final dockCardClTypeExpand:Lcom/hozonauto/commonbase/widget/HzLinearLayout;
    .annotation build Landroidx/annotation/NonNull;
    .end annotation
.end field

.field public final dockCardIvArrowClose:Lcom/hozonauto/commonbase/widget/HzImageView;
    .annotation build Landroidx/annotation/NonNull;
    .end annotation
.end field

.field public final dockCardTypeRv:Landroidx/recyclerview/widget/RecyclerView;
    .annotation build Landroidx/annotation/NonNull;
    .end annotation
.end field

.field private final rootView:Lcom/hozonauto/commonbase/widget/HzLinearLayout;
    .annotation build Landroidx/annotation/NonNull;
    .end annotation
.end field


# direct methods
.method private constructor <init>(Lcom/hozonauto/commonbase/widget/HzLinearLayout;Lcom/hozonauto/commonbase/widget/HzLinearLayout;Lcom/hozonauto/commonbase/widget/HzImageView;Landroidx/recyclerview/widget/RecyclerView;)V
    .registers 5
    .param p1    # Lcom/hozonauto/commonbase/widget/HzLinearLayout;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Lcom/hozonauto/commonbase/widget/HzLinearLayout;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .param p3    # Lcom/hozonauto/commonbase/widget/HzImageView;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .param p4    # Landroidx/recyclerview/widget/RecyclerView;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param

    .line 33
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 34
    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaTypeExpandBinding;->rootView:Lcom/hozonauto/commonbase/widget/HzLinearLayout;

    .line 35
    iput-object p2, p0, Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaTypeExpandBinding;->dockCardClTypeExpand:Lcom/hozonauto/commonbase/widget/HzLinearLayout;

    .line 36
    iput-object p3, p0, Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaTypeExpandBinding;->dockCardIvArrowClose:Lcom/hozonauto/commonbase/widget/HzImageView;

    .line 37
    iput-object p4, p0, Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaTypeExpandBinding;->dockCardTypeRv:Landroidx/recyclerview/widget/RecyclerView;

    return-void
.end method

.method public static bind(Landroid/view/View;)Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaTypeExpandBinding;
    .registers 5
    .param p0    # Landroid/view/View;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroidx/annotation/NonNull;
    .end annotation

    .line 67
    sget v0, Lcom/hozonauto/netahome/dockcard/R$id;->dock_card_cl_type_expand:I

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/hozonauto/commonbase/widget/HzLinearLayout;

    if-eqz v0, :cond_2c

    .line 72
    sget v1, Lcom/hozonauto/netahome/dockcard/R$id;->dock_card_iv_arrow_close:I

    invoke-virtual {p0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lcom/hozonauto/commonbase/widget/HzImageView;

    if-eqz v1, :cond_29

    .line 77
    sget v2, Lcom/hozonauto/netahome/dockcard/R$id;->dock_card_type_rv:I

    invoke-virtual {p0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroidx/recyclerview/widget/RecyclerView;

    if-eqz v2, :cond_26

    .line 82
    new-instance v3, Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaTypeExpandBinding;

    check-cast p0, Lcom/hozonauto/commonbase/widget/HzLinearLayout;

    invoke-direct {v3, p0, v0, v1, v2}, Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaTypeExpandBinding;-><init>(Lcom/hozonauto/commonbase/widget/HzLinearLayout;Lcom/hozonauto/commonbase/widget/HzLinearLayout;Lcom/hozonauto/commonbase/widget/HzImageView;Landroidx/recyclerview/widget/RecyclerView;)V

    return-object v3

    :cond_26
    const-string p0, "dockCardTypeRv"

    goto :goto_2e

    :cond_29
    const-string p0, "dockCardIvArrowClose"

    goto :goto_2e

    :cond_2c
    const-string p0, "dockCardClTypeExpand"

    .line 85
    :goto_2e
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

    .line 18
    invoke-virtual {p0}, Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaTypeExpandBinding;->getRoot()Lcom/hozonauto/commonbase/widget/HzLinearLayout;

    move-result-object v0

    return-object v0
.end method

.method public getRoot()Lcom/hozonauto/commonbase/widget/HzLinearLayout;
    .registers 2
    .annotation build Landroidx/annotation/NonNull;
    .end annotation

    .line 43
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaTypeExpandBinding;->rootView:Lcom/hozonauto/commonbase/widget/HzLinearLayout;

    return-object v0
.end method
