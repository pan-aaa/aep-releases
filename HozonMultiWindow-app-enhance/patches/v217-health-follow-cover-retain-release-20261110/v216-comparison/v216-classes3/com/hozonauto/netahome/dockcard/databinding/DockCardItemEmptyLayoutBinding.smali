.class public final Lcom/hozonauto/netahome/dockcard/databinding/DockCardItemEmptyLayoutBinding;
.super Ljava/lang/Object;
.source "DockCardItemEmptyLayoutBinding.java"

# interfaces
.implements Landroidx/viewbinding/ViewBinding;


# instance fields
.field private final rootView:Landroid/widget/Space;
    .annotation build Landroidx/annotation/NonNull;
    .end annotation
.end field


# virtual methods
.method public bridge synthetic getRoot()Landroid/view/View;
    .registers 2
    .annotation build Landroidx/annotation/NonNull;
    .end annotation

    .line 15
    invoke-virtual {p0}, Lcom/hozonauto/netahome/dockcard/databinding/DockCardItemEmptyLayoutBinding;->getRoot()Landroid/widget/Space;

    move-result-object v0

    return-object v0
.end method

.method public getRoot()Landroid/widget/Space;
    .registers 2
    .annotation build Landroidx/annotation/NonNull;
    .end annotation

    .line 26
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/databinding/DockCardItemEmptyLayoutBinding;->rootView:Landroid/widget/Space;

    return-object v0
.end method
