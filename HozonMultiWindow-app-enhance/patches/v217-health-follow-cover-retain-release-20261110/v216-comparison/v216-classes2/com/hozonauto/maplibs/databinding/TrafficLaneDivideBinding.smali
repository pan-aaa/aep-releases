.class public final Lcom/hozonauto/maplibs/databinding/TrafficLaneDivideBinding;
.super Ljava/lang/Object;
.source "TrafficLaneDivideBinding.java"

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

    .line 15
    invoke-virtual {p0}, Lcom/hozonauto/maplibs/databinding/TrafficLaneDivideBinding;->getRoot()Landroid/widget/LinearLayout;

    move-result-object v0

    return-object v0
.end method

.method public getRoot()Landroid/widget/LinearLayout;
    .registers 2
    .annotation build Landroidx/annotation/NonNull;
    .end annotation

    .line 26
    iget-object v0, p0, Lcom/hozonauto/maplibs/databinding/TrafficLaneDivideBinding;->rootView:Landroid/widget/LinearLayout;

    return-object v0
.end method
