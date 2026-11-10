.class public final Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaCoverBinding;
.super Ljava/lang/Object;
.source "DockCardMediaCoverBinding.java"

# interfaces
.implements Landroidx/viewbinding/ViewBinding;


# instance fields
.field private final rootView:Lcom/hozonauto/commonbase/widget/HzRelativeLayout;
    .annotation build Landroidx/annotation/NonNull;
    .end annotation
.end field


# virtual methods
.method public bridge synthetic getRoot()Landroid/view/View;
    .registers 2
    .annotation build Landroidx/annotation/NonNull;
    .end annotation

    .line 18
    invoke-virtual {p0}, Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaCoverBinding;->getRoot()Lcom/hozonauto/commonbase/widget/HzRelativeLayout;

    move-result-object v0

    return-object v0
.end method

.method public getRoot()Lcom/hozonauto/commonbase/widget/HzRelativeLayout;
    .registers 2
    .annotation build Landroidx/annotation/NonNull;
    .end annotation

    .line 43
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/databinding/DockCardMediaCoverBinding;->rootView:Lcom/hozonauto/commonbase/widget/HzRelativeLayout;

    return-object v0
.end method
