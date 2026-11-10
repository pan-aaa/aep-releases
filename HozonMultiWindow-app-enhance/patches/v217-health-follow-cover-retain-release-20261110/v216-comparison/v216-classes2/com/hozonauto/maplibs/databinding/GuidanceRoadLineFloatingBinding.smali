.class public final Lcom/hozonauto/maplibs/databinding/GuidanceRoadLineFloatingBinding;
.super Ljava/lang/Object;
.source "GuidanceRoadLineFloatingBinding.java"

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

    .line 18
    invoke-virtual {p0}, Lcom/hozonauto/maplibs/databinding/GuidanceRoadLineFloatingBinding;->getRoot()Landroid/widget/FrameLayout;

    move-result-object v0

    return-object v0
.end method

.method public getRoot()Landroid/widget/FrameLayout;
    .registers 2
    .annotation build Landroidx/annotation/NonNull;
    .end annotation

    .line 38
    iget-object v0, p0, Lcom/hozonauto/maplibs/databinding/GuidanceRoadLineFloatingBinding;->rootView:Landroid/widget/FrameLayout;

    return-object v0
.end method
