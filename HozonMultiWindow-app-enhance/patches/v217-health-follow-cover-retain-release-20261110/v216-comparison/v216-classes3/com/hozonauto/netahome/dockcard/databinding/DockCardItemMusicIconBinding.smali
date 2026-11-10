.class public final Lcom/hozonauto/netahome/dockcard/databinding/DockCardItemMusicIconBinding;
.super Ljava/lang/Object;
.source "DockCardItemMusicIconBinding.java"

# interfaces
.implements Landroidx/viewbinding/ViewBinding;


# instance fields
.field private final rootView:Lcom/hozonauto/commonbase/widget/HzImageView;
    .annotation build Landroidx/annotation/NonNull;
    .end annotation
.end field


# virtual methods
.method public bridge synthetic getRoot()Landroid/view/View;
    .registers 2
    .annotation build Landroidx/annotation/NonNull;
    .end annotation

    .line 15
    invoke-virtual {p0}, Lcom/hozonauto/netahome/dockcard/databinding/DockCardItemMusicIconBinding;->getRoot()Lcom/hozonauto/commonbase/widget/HzImageView;

    move-result-object v0

    return-object v0
.end method

.method public getRoot()Lcom/hozonauto/commonbase/widget/HzImageView;
    .registers 2
    .annotation build Landroidx/annotation/NonNull;
    .end annotation

    .line 26
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/databinding/DockCardItemMusicIconBinding;->rootView:Lcom/hozonauto/commonbase/widget/HzImageView;

    return-object v0
.end method
