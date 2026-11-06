.class public Lcom/hozon/view/GridSpacingItemDecoration;
.super Landroidx/recyclerview/widget/RecyclerView$ItemDecoration;
.source "GridSpacingItemDecoration.java"


# instance fields
.field private isShowFootDecoration:Z

.field private spacing:I

.field private spanCount:I


# direct methods
.method public constructor <init>(II)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "spacing",
            "spanCount"
        }
    .end annotation

    const/4 v0, 0x0

    .line 29
    invoke-direct {p0, p1, p2, v0}, Lcom/hozon/view/GridSpacingItemDecoration;-><init>(IIZ)V

    .line 30
    iput p1, p0, Lcom/hozon/view/GridSpacingItemDecoration;->spacing:I

    .line 31
    iput p2, p0, Lcom/hozon/view/GridSpacingItemDecoration;->spanCount:I

    return-void
.end method

.method public constructor <init>(IIZ)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "spacing",
            "spanCount",
            "isShowFootDecoration"
        }
    .end annotation

    .line 34
    invoke-direct {p0}, Landroidx/recyclerview/widget/RecyclerView$ItemDecoration;-><init>()V

    .line 35
    iput p1, p0, Lcom/hozon/view/GridSpacingItemDecoration;->spacing:I

    .line 36
    iput p2, p0, Lcom/hozon/view/GridSpacingItemDecoration;->spanCount:I

    .line 37
    iput-boolean p3, p0, Lcom/hozon/view/GridSpacingItemDecoration;->isShowFootDecoration:Z

    return-void
.end method

.method private getSpanCount(Landroidx/recyclerview/widget/RecyclerView;)I
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "parent"
        }
    .end annotation

    .line 76
    invoke-virtual {p1}, Landroidx/recyclerview/widget/RecyclerView;->getLayoutManager()Landroidx/recyclerview/widget/RecyclerView$LayoutManager;

    move-result-object p1

    .line 77
    instance-of v0, p1, Landroidx/recyclerview/widget/GridLayoutManager;

    if-eqz v0, :cond_0

    .line 78
    check-cast p1, Landroidx/recyclerview/widget/GridLayoutManager;

    invoke-virtual {p1}, Landroidx/recyclerview/widget/GridLayoutManager;->getSpanCount()I

    move-result p1

    goto :goto_0

    .line 79
    :cond_0
    instance-of v0, p1, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;

    if-eqz v0, :cond_1

    .line 80
    check-cast p1, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;

    invoke-virtual {p1}, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->getSpanCount()I

    move-result p1

    goto :goto_0

    :cond_1
    const/4 p1, -0x1

    :goto_0
    return p1
.end method

.method private isLastColumn(Landroidx/recyclerview/widget/RecyclerView;III)Z
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "parent",
            "pos",
            "spanCount",
            "childCount"
        }
    .end annotation

    .line 89
    invoke-virtual {p1}, Landroidx/recyclerview/widget/RecyclerView;->getLayoutManager()Landroidx/recyclerview/widget/RecyclerView$LayoutManager;

    move-result-object p1

    .line 90
    instance-of v0, p1, Landroidx/recyclerview/widget/GridLayoutManager;

    if-eqz v0, :cond_4

    .line 91
    check-cast p1, Landroidx/recyclerview/widget/GridLayoutManager;

    invoke-virtual {p1}, Landroidx/recyclerview/widget/LinearLayoutManager;->getOrientation()I

    move-result p1

    const/4 v0, 0x1

    if-ne p1, v0, :cond_0

    if-eqz p2, :cond_4

    add-int/2addr p2, v0

    .line 92
    rem-int/2addr p2, p3

    if-nez p2, :cond_4

    return v0

    :cond_0
    if-gt p4, p3, :cond_1

    return v0

    .line 99
    :cond_1
    rem-int p1, p4, p3

    if-nez p1, :cond_2

    add-int/lit8 p1, p2, 0x1

    add-int/2addr p1, p3

    if-le p1, p4, :cond_3

    return v0

    :cond_2
    add-int/lit8 p3, p2, 0x1

    sub-int p1, p4, p1

    if-le p3, p1, :cond_3

    return v0

    :cond_3
    add-int/2addr p2, v0

    if-ne p2, p4, :cond_4

    return v0

    :cond_4
    const/4 p1, 0x0

    return p1
.end method

.method private isLastRaw(Landroidx/recyclerview/widget/RecyclerView;III)Z
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "parent",
            "pos",
            "spanCount",
            "childCount"
        }
    .end annotation

    .line 119
    invoke-virtual {p1}, Landroidx/recyclerview/widget/RecyclerView;->getLayoutManager()Landroidx/recyclerview/widget/RecyclerView$LayoutManager;

    move-result-object p1

    .line 120
    instance-of v0, p1, Landroidx/recyclerview/widget/GridLayoutManager;

    if-eqz v0, :cond_3

    .line 121
    check-cast p1, Landroidx/recyclerview/widget/GridLayoutManager;

    invoke-virtual {p1}, Landroidx/recyclerview/widget/LinearLayoutManager;->getOrientation()I

    move-result p1

    const/4 v0, 0x1

    if-ne p1, v0, :cond_2

    if-gt p4, p3, :cond_0

    return v0

    :cond_0
    add-int/2addr p2, v0

    sub-int p1, p4, p2

    if-gt p3, p1, :cond_1

    if-ne p2, p4, :cond_3

    :cond_1
    return v0

    :cond_2
    if-eqz p2, :cond_3

    add-int/2addr p2, v0

    .line 130
    rem-int/2addr p2, p3

    if-nez p2, :cond_3

    return v0

    :cond_3
    const/4 p1, 0x0

    return p1
.end method


# virtual methods
.method public getItemOffsets(Landroid/graphics/Rect;Landroid/view/View;Landroidx/recyclerview/widget/RecyclerView;Landroidx/recyclerview/widget/RecyclerView$State;)V
    .locals 3
    .param p1    # Landroid/graphics/Rect;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Landroid/view/View;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .param p3    # Landroidx/recyclerview/widget/RecyclerView;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .param p4    # Landroidx/recyclerview/widget/RecyclerView$State;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "outRect",
            "view",
            "parent",
            "state"
        }
    .end annotation

    .line 42
    invoke-super {p0, p1, p2, p3, p4}, Landroidx/recyclerview/widget/RecyclerView$ItemDecoration;->getItemOffsets(Landroid/graphics/Rect;Landroid/view/View;Landroidx/recyclerview/widget/RecyclerView;Landroidx/recyclerview/widget/RecyclerView$State;)V

    .line 43
    invoke-virtual {p2}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p2

    check-cast p2, Landroidx/recyclerview/widget/RecyclerView$LayoutParams;

    invoke-virtual {p2}, Landroidx/recyclerview/widget/RecyclerView$LayoutParams;->getViewLayoutPosition()I

    move-result p2

    .line 44
    invoke-direct {p0, p3}, Lcom/hozon/view/GridSpacingItemDecoration;->getSpanCount(Landroidx/recyclerview/widget/RecyclerView;)I

    move-result p4

    .line 45
    invoke-virtual {p3}, Landroidx/recyclerview/widget/RecyclerView;->getAdapter()Landroidx/recyclerview/widget/RecyclerView$Adapter;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroidx/recyclerview/widget/RecyclerView$Adapter;

    invoke-virtual {v0}, Landroidx/recyclerview/widget/RecyclerView$Adapter;->getItemCount()I

    move-result v0

    .line 46
    iget v1, p0, Lcom/hozon/view/GridSpacingItemDecoration;->spacing:I

    const/4 v2, 0x0

    invoke-virtual {p1, v2, v2, v1, v1}, Landroid/graphics/Rect;->set(IIII)V

    .line 47
    iget-boolean v1, p0, Lcom/hozon/view/GridSpacingItemDecoration;->isShowFootDecoration:Z

    if-nez v1, :cond_3

    .line 48
    invoke-direct {p0, p3, p2, p4, v0}, Lcom/hozon/view/GridSpacingItemDecoration;->isLastRaw(Landroidx/recyclerview/widget/RecyclerView;III)Z

    move-result v1

    .line 49
    invoke-direct {p0, p3, p2, p4, v0}, Lcom/hozon/view/GridSpacingItemDecoration;->isLastColumn(Landroidx/recyclerview/widget/RecyclerView;III)Z

    move-result p2

    if-eqz v1, :cond_0

    .line 51
    iput v2, p1, Landroid/graphics/Rect;->bottom:I

    :cond_0
    if-eqz p2, :cond_1

    .line 54
    iput v2, p1, Landroid/graphics/Rect;->right:I

    :cond_1
    if-eqz p2, :cond_3

    if-eqz v1, :cond_3

    .line 57
    invoke-virtual {p3}, Landroidx/recyclerview/widget/RecyclerView;->getLayoutManager()Landroidx/recyclerview/widget/RecyclerView$LayoutManager;

    move-result-object p1

    .line 58
    instance-of p2, p1, Landroidx/recyclerview/widget/GridLayoutManager;

    if-eqz p2, :cond_3

    .line 59
    check-cast p1, Landroidx/recyclerview/widget/GridLayoutManager;

    invoke-virtual {p1}, Landroidx/recyclerview/widget/LinearLayoutManager;->getOrientation()I

    move-result p1

    const/4 p2, 0x1

    if-ne p1, p2, :cond_2

    .line 61
    invoke-virtual {p3}, Landroid/view/ViewGroup;->getPaddingLeft()I

    move-result p1

    invoke-virtual {p3}, Landroid/view/ViewGroup;->getPaddingTop()I

    move-result p2

    invoke-virtual {p3}, Landroid/view/ViewGroup;->getPaddingRight()I

    move-result p4

    iget v0, p0, Lcom/hozon/view/GridSpacingItemDecoration;->spacing:I

    sub-int/2addr p4, v0

    invoke-virtual {p3}, Landroid/view/ViewGroup;->getPaddingBottom()I

    move-result v0

    invoke-virtual {p3, p1, p2, p4, v0}, Landroid/view/ViewGroup;->setPadding(IIII)V

    goto :goto_0

    :cond_2
    if-nez p1, :cond_3

    .line 63
    invoke-virtual {p3}, Landroid/view/ViewGroup;->getPaddingLeft()I

    move-result p1

    invoke-virtual {p3}, Landroid/view/ViewGroup;->getPaddingTop()I

    move-result p2

    invoke-virtual {p3}, Landroid/view/ViewGroup;->getPaddingRight()I

    move-result p4

    invoke-virtual {p3}, Landroid/view/ViewGroup;->getPaddingBottom()I

    move-result v0

    iget v1, p0, Lcom/hozon/view/GridSpacingItemDecoration;->spacing:I

    sub-int/2addr v0, v1

    invoke-virtual {p3, p1, p2, p4, v0}, Landroid/view/ViewGroup;->setPadding(IIII)V

    :cond_3
    :goto_0
    return-void
.end method
