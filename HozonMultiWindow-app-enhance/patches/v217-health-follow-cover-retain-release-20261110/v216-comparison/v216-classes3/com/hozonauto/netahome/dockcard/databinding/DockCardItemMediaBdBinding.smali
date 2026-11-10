.class public final Lcom/hozonauto/netahome/dockcard/databinding/DockCardItemMediaBdBinding;
.super Ljava/lang/Object;
.source "DockCardItemMediaBdBinding.java"

# interfaces
.implements Landroidx/viewbinding/ViewBinding;


# instance fields
.field private final rootView:Landroid/widget/FrameLayout;
    .annotation build Landroidx/annotation/NonNull;
    .end annotation
.end field


# virtual methods
.method public bridge synthetic getRoot()Landroid/view/View;
    .registers 2
    .annotation build Landroidx/annotation/NonNull;
    .end annotation

    .line 16
    invoke-virtual {p0}, Lcom/hozonauto/netahome/dockcard/databinding/DockCardItemMediaBdBinding;->getRoot()Landroid/widget/FrameLayout;

    move-result-object v0

    return-object v0
.end method

.method public getRoot()Landroid/widget/FrameLayout;
    .registers 2
    .annotation build Landroidx/annotation/NonNull;
    .end annotation

    .line 37
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/databinding/DockCardItemMediaBdBinding;->rootView:Landroid/widget/FrameLayout;

    return-object v0
.end method
