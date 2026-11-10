.class public Lcom/hozonauto/netahome/dockcard/view/GridRecyclerViewSpacesItemDecoration;
.super Landroidx/recyclerview/widget/RecyclerView$ItemDecoration;
.source "GridRecyclerViewSpacesItemDecoration.java"


# instance fields
.field adapter:Lcom/hozonauto/commonbase/base/DefaultAdapter;

.field private mRect:Landroid/graphics/Rect;


# virtual methods
.method public getItemOffsets(Landroid/graphics/Rect;Landroid/view/View;Landroidx/recyclerview/widget/RecyclerView;Landroidx/recyclerview/widget/RecyclerView$State;)V
    .registers 6

    .line 26
    iget-object p4, p0, Lcom/hozonauto/netahome/dockcard/view/GridRecyclerViewSpacesItemDecoration;->mRect:Landroid/graphics/Rect;

    iget v0, p4, Landroid/graphics/Rect;->left:I

    iput v0, p1, Landroid/graphics/Rect;->left:I

    .line 27
    iget v0, p4, Landroid/graphics/Rect;->top:I

    iput v0, p1, Landroid/graphics/Rect;->top:I

    .line 28
    iget v0, p4, Landroid/graphics/Rect;->right:I

    iput v0, p1, Landroid/graphics/Rect;->right:I

    .line 29
    iget p4, p4, Landroid/graphics/Rect;->bottom:I

    iput p4, p1, Landroid/graphics/Rect;->bottom:I

    .line 30
    invoke-virtual {p2}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object p4

    const-string v0, "map"

    invoke-virtual {v0, p4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p4

    if-eqz p4, :cond_21

    const/4 p4, 0x0

    .line 31
    iput p4, p1, Landroid/graphics/Rect;->right:I

    .line 33
    :cond_21
    iget-object p4, p0, Lcom/hozonauto/netahome/dockcard/view/GridRecyclerViewSpacesItemDecoration;->adapter:Lcom/hozonauto/commonbase/base/DefaultAdapter;

    if-eqz p4, :cond_37

    invoke-virtual {p3, p2}, Landroidx/recyclerview/widget/RecyclerView;->getChildAdapterPosition(Landroid/view/View;)I

    move-result p2

    iget-object p3, p0, Lcom/hozonauto/netahome/dockcard/view/GridRecyclerViewSpacesItemDecoration;->adapter:Lcom/hozonauto/commonbase/base/DefaultAdapter;

    invoke-virtual {p3}, Lcom/hozonauto/commonbase/base/DefaultAdapter;->getItemCount()I

    move-result p3

    add-int/lit8 p3, p3, -0x1

    if-ne p2, p3, :cond_37

    const/16 p2, 0x30

    .line 34
    iput p2, p1, Landroid/graphics/Rect;->right:I

    :cond_37
    return-void
.end method
