.class public Lcom/hozon/widget/CommonDecoration;
.super Landroidx/recyclerview/widget/RecyclerView$ItemDecoration;
.source "CommonDecoration.java"


# instance fields
.field private isShowFootDecoration:Z

.field private isShowHeadDecoration:Z

.field private mContext:Landroid/content/Context;

.field private mDrawable:Landroid/graphics/drawable/Drawable;

.field private mTotalItems:I


# direct methods
.method public constructor <init>(Landroid/content/Context;IZ)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "context",
            "drawableId",
            "showFootDecoration"
        }
    .end annotation

    .line 29
    invoke-direct {p0}, Landroidx/recyclerview/widget/RecyclerView$ItemDecoration;-><init>()V

    const/4 v0, 0x0

    .line 20
    iput-boolean v0, p0, Lcom/hozon/widget/CommonDecoration;->isShowFootDecoration:Z

    .line 24
    iput-boolean v0, p0, Lcom/hozon/widget/CommonDecoration;->isShowHeadDecoration:Z

    .line 30
    iput-object p1, p0, Lcom/hozon/widget/CommonDecoration;->mContext:Landroid/content/Context;

    .line 31
    invoke-static {p1, p2}, Landroidx/core/content/ContextCompat;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    iput-object p1, p0, Lcom/hozon/widget/CommonDecoration;->mDrawable:Landroid/graphics/drawable/Drawable;

    .line 32
    iput-boolean p3, p0, Lcom/hozon/widget/CommonDecoration;->isShowFootDecoration:Z

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;IZZ)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "context",
            "drawableId",
            "showFootDecoration",
            "isShowHeadDecoration"
        }
    .end annotation

    .line 36
    invoke-direct {p0}, Landroidx/recyclerview/widget/RecyclerView$ItemDecoration;-><init>()V

    const/4 v0, 0x0

    .line 20
    iput-boolean v0, p0, Lcom/hozon/widget/CommonDecoration;->isShowFootDecoration:Z

    .line 24
    iput-boolean v0, p0, Lcom/hozon/widget/CommonDecoration;->isShowHeadDecoration:Z

    .line 37
    iput-object p1, p0, Lcom/hozon/widget/CommonDecoration;->mContext:Landroid/content/Context;

    .line 38
    invoke-static {p1, p2}, Landroidx/core/content/ContextCompat;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    iput-object p1, p0, Lcom/hozon/widget/CommonDecoration;->mDrawable:Landroid/graphics/drawable/Drawable;

    .line 39
    iput-boolean p3, p0, Lcom/hozon/widget/CommonDecoration;->isShowFootDecoration:Z

    .line 40
    iput-boolean p4, p0, Lcom/hozon/widget/CommonDecoration;->isShowHeadDecoration:Z

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Z)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "context",
            "showFootDecoration"
        }
    .end annotation

    .line 43
    invoke-direct {p0}, Landroidx/recyclerview/widget/RecyclerView$ItemDecoration;-><init>()V

    const/4 v0, 0x0

    .line 20
    iput-boolean v0, p0, Lcom/hozon/widget/CommonDecoration;->isShowFootDecoration:Z

    .line 24
    iput-boolean v0, p0, Lcom/hozon/widget/CommonDecoration;->isShowHeadDecoration:Z

    .line 44
    iput-object p1, p0, Lcom/hozon/widget/CommonDecoration;->mContext:Landroid/content/Context;

    .line 45
    sget v0, Lcom/hozon/R$drawable;->divider_line:I

    invoke-static {p1, v0}, Landroidx/core/content/ContextCompat;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    iput-object p1, p0, Lcom/hozon/widget/CommonDecoration;->mDrawable:Landroid/graphics/drawable/Drawable;

    .line 46
    iput-boolean p2, p0, Lcom/hozon/widget/CommonDecoration;->isShowFootDecoration:Z

    return-void
.end method

.method private drawHorizontalDecoration(Landroid/graphics/Canvas;Landroid/view/View;)V
    .locals 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "canvas",
            "childView"
        }
    .end annotation

    .line 82
    invoke-virtual {p2}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroidx/recyclerview/widget/RecyclerView$LayoutParams;

    invoke-virtual {v0}, Landroidx/recyclerview/widget/RecyclerView$LayoutParams;->getViewLayoutPosition()I

    move-result v0

    .line 83
    iget v1, p0, Lcom/hozon/widget/CommonDecoration;->mTotalItems:I

    invoke-direct {p0, v0, v1}, Lcom/hozon/widget/CommonDecoration;->isLastRow(II)Z

    move-result v1

    if-eqz v1, :cond_0

    iget-boolean v1, p0, Lcom/hozon/widget/CommonDecoration;->isShowFootDecoration:Z

    if-nez v1, :cond_0

    return-void

    .line 85
    :cond_0
    iget v1, p0, Lcom/hozon/widget/CommonDecoration;->mTotalItems:I

    add-int/lit8 v1, v1, -0x1

    invoke-direct {p0, v0, v1}, Lcom/hozon/widget/CommonDecoration;->isLastRow(II)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    iget-boolean v0, p0, Lcom/hozon/widget/CommonDecoration;->isShowFootDecoration:Z

    if-eqz v0, :cond_1

    .line 86
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0, v1, v1, v1, v1}, Landroid/graphics/Rect;-><init>(IIII)V

    .line 87
    invoke-virtual {p2}, Landroid/view/View;->getBottom()I

    move-result v2

    iput v2, v0, Landroid/graphics/Rect;->top:I

    .line 88
    iget-object v3, p0, Lcom/hozon/widget/CommonDecoration;->mDrawable:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v3}, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I

    move-result v3

    add-int/2addr v2, v3

    iput v2, v0, Landroid/graphics/Rect;->bottom:I

    .line 89
    invoke-virtual {p2}, Landroid/view/View;->getLeft()I

    move-result v2

    iput v2, v0, Landroid/graphics/Rect;->left:I

    .line 90
    invoke-virtual {p2}, Landroid/view/View;->getRight()I

    move-result v2

    iput v2, v0, Landroid/graphics/Rect;->right:I

    .line 91
    iget-object v2, p0, Lcom/hozon/widget/CommonDecoration;->mDrawable:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v2, v0}, Landroid/graphics/drawable/Drawable;->setBounds(Landroid/graphics/Rect;)V

    .line 92
    iget-object v0, p0, Lcom/hozon/widget/CommonDecoration;->mDrawable:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    .line 95
    :cond_1
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0, v1, v1, v1, v1}, Landroid/graphics/Rect;-><init>(IIII)V

    .line 96
    iget-boolean v1, p0, Lcom/hozon/widget/CommonDecoration;->isShowHeadDecoration:Z

    if-eqz v1, :cond_2

    .line 97
    invoke-virtual {p2}, Landroid/view/View;->getTop()I

    move-result v1

    iput v1, v0, Landroid/graphics/Rect;->top:I

    goto :goto_0

    .line 99
    :cond_2
    invoke-virtual {p2}, Landroid/view/View;->getBottom()I

    move-result v1

    iput v1, v0, Landroid/graphics/Rect;->top:I

    .line 101
    :goto_0
    iget v1, v0, Landroid/graphics/Rect;->top:I

    iget-object v2, p0, Lcom/hozon/widget/CommonDecoration;->mDrawable:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v2}, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I

    move-result v2

    add-int/2addr v1, v2

    iput v1, v0, Landroid/graphics/Rect;->bottom:I

    .line 102
    invoke-virtual {p2}, Landroid/view/View;->getLeft()I

    move-result v1

    iput v1, v0, Landroid/graphics/Rect;->left:I

    .line 103
    invoke-virtual {p2}, Landroid/view/View;->getRight()I

    move-result p2

    iput p2, v0, Landroid/graphics/Rect;->right:I

    .line 104
    iget-object p2, p0, Lcom/hozon/widget/CommonDecoration;->mDrawable:Landroid/graphics/drawable/Drawable;

    invoke-virtual {p2, v0}, Landroid/graphics/drawable/Drawable;->setBounds(Landroid/graphics/Rect;)V

    .line 105
    iget-object p2, p0, Lcom/hozon/widget/CommonDecoration;->mDrawable:Landroid/graphics/drawable/Drawable;

    invoke-virtual {p2, p1}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    return-void
.end method

.method private isLastRow(II)Z
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "currentItemPosition",
            "totalItems"
        }
    .end annotation

    const/4 v0, 0x1

    add-int/2addr p1, v0

    if-lt p1, p2, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method


# virtual methods
.method public getItemOffsets(Landroid/graphics/Rect;Landroid/view/View;Landroidx/recyclerview/widget/RecyclerView;Landroidx/recyclerview/widget/RecyclerView$State;)V
    .locals 0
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

    .line 58
    iget p4, p0, Lcom/hozon/widget/CommonDecoration;->mTotalItems:I

    if-nez p4, :cond_0

    .line 59
    invoke-virtual {p3}, Landroidx/recyclerview/widget/RecyclerView;->getAdapter()Landroidx/recyclerview/widget/RecyclerView$Adapter;

    move-result-object p3

    invoke-virtual {p3}, Landroidx/recyclerview/widget/RecyclerView$Adapter;->getItemCount()I

    move-result p3

    iput p3, p0, Lcom/hozon/widget/CommonDecoration;->mTotalItems:I

    .line 60
    iget-boolean p4, p0, Lcom/hozon/widget/CommonDecoration;->isShowHeadDecoration:Z

    if-eqz p4, :cond_0

    add-int/lit8 p3, p3, 0x1

    .line 61
    iput p3, p0, Lcom/hozon/widget/CommonDecoration;->mTotalItems:I

    .line 65
    :cond_0
    invoke-virtual {p2}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p2

    check-cast p2, Landroidx/recyclerview/widget/RecyclerView$LayoutParams;

    invoke-virtual {p2}, Landroidx/recyclerview/widget/RecyclerView$LayoutParams;->getViewLayoutPosition()I

    move-result p2

    .line 66
    iget p3, p0, Lcom/hozon/widget/CommonDecoration;->mTotalItems:I

    invoke-direct {p0, p2, p3}, Lcom/hozon/widget/CommonDecoration;->isLastRow(II)Z

    move-result p2

    if-eqz p2, :cond_2

    iget-boolean p2, p0, Lcom/hozon/widget/CommonDecoration;->isShowFootDecoration:Z

    if-eqz p2, :cond_1

    goto :goto_0

    :cond_1
    const/4 p2, 0x0

    .line 69
    iput p2, p1, Landroid/graphics/Rect;->bottom:I

    goto :goto_1

    .line 67
    :cond_2
    :goto_0
    iget-object p2, p0, Lcom/hozon/widget/CommonDecoration;->mDrawable:Landroid/graphics/drawable/Drawable;

    invoke-virtual {p2}, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I

    move-result p2

    iput p2, p1, Landroid/graphics/Rect;->bottom:I

    :goto_1
    return-void
.end method

.method public onDraw(Landroid/graphics/Canvas;Landroidx/recyclerview/widget/RecyclerView;Landroidx/recyclerview/widget/RecyclerView$State;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "c",
            "parent",
            "state"
        }
    .end annotation

    const/4 p3, 0x0

    .line 75
    :goto_0
    invoke-virtual {p2}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    if-ge p3, v0, :cond_0

    .line 76
    invoke-virtual {p2, p3}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    invoke-direct {p0, p1, v0}, Lcom/hozon/widget/CommonDecoration;->drawHorizontalDecoration(Landroid/graphics/Canvas;Landroid/view/View;)V

    add-int/lit8 p3, p3, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public setShowFootDecoration(Z)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "showFootDecoration"
        }
    .end annotation

    .line 112
    iput-boolean p1, p0, Lcom/hozon/widget/CommonDecoration;->isShowFootDecoration:Z

    return-void
.end method

.method public setShowHeadDecoration(Z)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "showHeadDecoration"
        }
    .end annotation

    .line 119
    iput-boolean p1, p0, Lcom/hozon/widget/CommonDecoration;->isShowHeadDecoration:Z

    return-void
.end method
