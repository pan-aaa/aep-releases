.class public final Lcom/hozonauto/adas/databinding/AccDistanceCardViewBinding;
.super Ljava/lang/Object;
.source "AccDistanceCardViewBinding.java"

# interfaces
.implements Landroidx/viewbinding/ViewBinding;


# instance fields
.field private final rootView:Landroid/widget/LinearLayout;
    .annotation build Landroidx/annotation/NonNull;
    .end annotation
.end field


# virtual methods
.method public bridge synthetic getRoot()Landroid/view/View;
    .registers 2
    .annotation build Landroidx/annotation/NonNull;
    .end annotation

    .line 18
    invoke-virtual {p0}, Lcom/hozonauto/adas/databinding/AccDistanceCardViewBinding;->getRoot()Landroid/widget/LinearLayout;

    move-result-object v0

    return-object v0
.end method

.method public getRoot()Landroid/widget/LinearLayout;
    .registers 2
    .annotation build Landroidx/annotation/NonNull;
    .end annotation

    .line 47
    iget-object v0, p0, Lcom/hozonauto/adas/databinding/AccDistanceCardViewBinding;->rootView:Landroid/widget/LinearLayout;

    return-object v0
.end method
