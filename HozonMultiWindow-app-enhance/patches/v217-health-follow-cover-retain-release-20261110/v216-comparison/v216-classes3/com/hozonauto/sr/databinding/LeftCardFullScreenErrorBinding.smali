.class public final Lcom/hozonauto/sr/databinding/LeftCardFullScreenErrorBinding;
.super Ljava/lang/Object;
.source "LeftCardFullScreenErrorBinding.java"

# interfaces
.implements Landroidx/viewbinding/ViewBinding;


# instance fields
.field private final rootView:Landroid/widget/RelativeLayout;
    .annotation build Landroidx/annotation/NonNull;
    .end annotation
.end field


# virtual methods
.method public bridge synthetic getRoot()Landroid/view/View;
    .registers 2
    .annotation build Landroidx/annotation/NonNull;
    .end annotation

    .line 17
    invoke-virtual {p0}, Lcom/hozonauto/sr/databinding/LeftCardFullScreenErrorBinding;->getRoot()Landroid/widget/RelativeLayout;

    move-result-object v0

    return-object v0
.end method

.method public getRoot()Landroid/widget/RelativeLayout;
    .registers 2
    .annotation build Landroidx/annotation/NonNull;
    .end annotation

    .line 37
    iget-object v0, p0, Lcom/hozonauto/sr/databinding/LeftCardFullScreenErrorBinding;->rootView:Landroid/widget/RelativeLayout;

    return-object v0
.end method
