.class public final Lcom/hozonauto/sr/databinding/LeftCardRectanglePopupWindowBinding;
.super Ljava/lang/Object;
.source "LeftCardRectanglePopupWindowBinding.java"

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

    .line 18
    invoke-virtual {p0}, Lcom/hozonauto/sr/databinding/LeftCardRectanglePopupWindowBinding;->getRoot()Landroid/widget/RelativeLayout;

    move-result-object v0

    return-object v0
.end method

.method public getRoot()Landroid/widget/RelativeLayout;
    .registers 2
    .annotation build Landroidx/annotation/NonNull;
    .end annotation

    .line 47
    iget-object v0, p0, Lcom/hozonauto/sr/databinding/LeftCardRectanglePopupWindowBinding;->rootView:Landroid/widget/RelativeLayout;

    return-object v0
.end method
