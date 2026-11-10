.class public final Lcom/hozonauto/multiwindow/databinding/ActivityMainBinding;
.super Ljava/lang/Object;
.source "ActivityMainBinding.java"

# interfaces
.implements Landroidx/viewbinding/ViewBinding;


# instance fields
.field private final rootView:Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;
    .annotation build Landroidx/annotation/NonNull;
    .end annotation
.end field


# virtual methods
.method public bridge synthetic getRoot()Landroid/view/View;
    .registers 2
    .annotation build Landroidx/annotation/NonNull;
    .end annotation

    .line 34
    invoke-virtual {p0}, Lcom/hozonauto/multiwindow/databinding/ActivityMainBinding;->getRoot()Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;

    move-result-object v0

    return-object v0
.end method

.method public getRoot()Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;
    .registers 2
    .annotation build Landroidx/annotation/NonNull;
    .end annotation

    .line 227
    iget-object v0, p0, Lcom/hozonauto/multiwindow/databinding/ActivityMainBinding;->rootView:Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;

    return-object v0
.end method
