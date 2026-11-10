.class public final Lcom/hozonauto/multiwindow/databinding/MultiSystemTimeVsBinding;
.super Ljava/lang/Object;
.source "MultiSystemTimeVsBinding.java"

# interfaces
.implements Landroidx/viewbinding/ViewBinding;


# instance fields
.field private final rootView:Lcom/hozonauto/multiwindow/map/nav/view/MultiSystemTimeView;
    .annotation build Landroidx/annotation/NonNull;
    .end annotation
.end field


# virtual methods
.method public bridge synthetic getRoot()Landroid/view/View;
    .registers 2
    .annotation build Landroidx/annotation/NonNull;
    .end annotation

    .line 16
    invoke-virtual {p0}, Lcom/hozonauto/multiwindow/databinding/MultiSystemTimeVsBinding;->getRoot()Lcom/hozonauto/multiwindow/map/nav/view/MultiSystemTimeView;

    move-result-object v0

    return-object v0
.end method

.method public getRoot()Lcom/hozonauto/multiwindow/map/nav/view/MultiSystemTimeView;
    .registers 2
    .annotation build Landroidx/annotation/NonNull;
    .end annotation

    .line 32
    iget-object v0, p0, Lcom/hozonauto/multiwindow/databinding/MultiSystemTimeVsBinding;->rootView:Lcom/hozonauto/multiwindow/map/nav/view/MultiSystemTimeView;

    return-object v0
.end method
