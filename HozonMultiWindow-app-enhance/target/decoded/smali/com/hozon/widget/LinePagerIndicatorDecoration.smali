.class public Lcom/hozon/widget/LinePagerIndicatorDecoration;
.super Landroidx/recyclerview/widget/RecyclerView$ItemDecoration;
.source "LinePagerIndicatorDecoration.java"


# static fields
.field private static final DP:F


# instance fields
.field private colorActive:I

.field private colorInactive:I

.field private mIndicatorItemLength:F

.field private mIndicatorItemPadding:F

.field private mIndicatorPaddingRight:F

.field private mIndicatorRoundCorner:I

.field private mIndicatorWidth:I

.field private final mPaint:Landroid/graphics/Paint;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 20
    invoke-static {}, Landroid/content/res/Resources;->getSystem()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    sput v0, Lcom/hozon/widget/LinePagerIndicatorDecoration;->DP:F

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "context"
        }
    .end annotation

    .line 36
    invoke-direct {p0}, Landroidx/recyclerview/widget/RecyclerView$ItemDecoration;-><init>()V

    .line 34
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    iput-object v0, p0, Lcom/hozon/widget/LinePagerIndicatorDecoration;->mPaint:Landroid/graphics/Paint;

    .line 37
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v1, Lcom/hozon/R$dimen;->dp_30:I

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I

    move-result v0

    int-to-float v0, v0

    iput v0, p0, Lcom/hozon/widget/LinePagerIndicatorDecoration;->mIndicatorPaddingRight:F

    .line 38
    invoke-direct {p0, p1}, Lcom/hozon/widget/LinePagerIndicatorDecoration;->initPaint(Landroid/content/Context;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;F)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "context",
            "marginRight"
        }
    .end annotation

    .line 41
    invoke-direct {p0}, Landroidx/recyclerview/widget/RecyclerView$ItemDecoration;-><init>()V

    .line 34
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    iput-object v0, p0, Lcom/hozon/widget/LinePagerIndicatorDecoration;->mPaint:Landroid/graphics/Paint;

    .line 42
    iput p2, p0, Lcom/hozon/widget/LinePagerIndicatorDecoration;->mIndicatorPaddingRight:F

    .line 43
    invoke-direct {p0, p1}, Lcom/hozon/widget/LinePagerIndicatorDecoration;->initPaint(Landroid/content/Context;)V

    return-void
.end method

.method private drawIndicatorsH(Landroid/graphics/Canvas;FFII)V
    .locals 9
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "c",
            "indicatorStartX",
            "indicatorPosY",
            "itemCount",
            "activePosition"
        }
    .end annotation

    const/4 v0, 0x0

    :goto_0
    if-ge v0, p4, :cond_1

    .line 135
    iget-object v1, p0, Lcom/hozon/widget/LinePagerIndicatorDecoration;->mPaint:Landroid/graphics/Paint;

    iget v2, p0, Lcom/hozon/widget/LinePagerIndicatorDecoration;->colorInactive:I

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    if-ne v0, p5, :cond_0

    .line 137
    iget-object v1, p0, Lcom/hozon/widget/LinePagerIndicatorDecoration;->mPaint:Landroid/graphics/Paint;

    iget v2, p0, Lcom/hozon/widget/LinePagerIndicatorDecoration;->colorActive:I

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 138
    iget v1, p0, Lcom/hozon/widget/LinePagerIndicatorDecoration;->mIndicatorItemLength:F

    add-float v4, p2, v1

    iget v1, p0, Lcom/hozon/widget/LinePagerIndicatorDecoration;->mIndicatorWidth:I

    int-to-float v1, v1

    add-float v5, p3, v1

    iget v1, p0, Lcom/hozon/widget/LinePagerIndicatorDecoration;->mIndicatorRoundCorner:I

    int-to-float v6, v1

    int-to-float v7, v1

    iget-object v8, p0, Lcom/hozon/widget/LinePagerIndicatorDecoration;->mPaint:Landroid/graphics/Paint;

    move-object v1, p1

    move v2, p2

    move v3, p3

    invoke-virtual/range {v1 .. v8}, Landroid/graphics/Canvas;->drawRoundRect(FFFFFFLandroid/graphics/Paint;)V

    .line 141
    iget v1, p0, Lcom/hozon/widget/LinePagerIndicatorDecoration;->mIndicatorItemLength:F

    iget v2, p0, Lcom/hozon/widget/LinePagerIndicatorDecoration;->mIndicatorItemPadding:F

    goto :goto_1

    .line 144
    :cond_0
    iget v1, p0, Lcom/hozon/widget/LinePagerIndicatorDecoration;->mIndicatorWidth:I

    div-int/lit8 v2, v1, 0x2

    int-to-float v2, v2

    add-float/2addr v2, p2

    div-int/lit8 v3, v1, 0x2

    int-to-float v3, v3

    add-float/2addr v3, p3

    div-int/lit8 v1, v1, 0x2

    int-to-float v1, v1

    iget-object v4, p0, Lcom/hozon/widget/LinePagerIndicatorDecoration;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v2, v3, v1, v4}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 146
    iget v1, p0, Lcom/hozon/widget/LinePagerIndicatorDecoration;->mIndicatorWidth:I

    int-to-float v1, v1

    iget v2, p0, Lcom/hozon/widget/LinePagerIndicatorDecoration;->mIndicatorItemPadding:F

    :goto_1
    add-float/2addr v1, v2

    add-float/2addr p2, v1

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method private drawIndicatorsV(Landroid/graphics/Canvas;FFII)V
    .locals 9
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "c",
            "indicatorStartX",
            "indicatorPosY",
            "itemCount",
            "activePosition"
        }
    .end annotation

    const/4 v0, 0x0

    :goto_0
    if-ge v0, p4, :cond_1

    .line 115
    iget-object v1, p0, Lcom/hozon/widget/LinePagerIndicatorDecoration;->mPaint:Landroid/graphics/Paint;

    iget v2, p0, Lcom/hozon/widget/LinePagerIndicatorDecoration;->colorInactive:I

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    if-ne v0, p5, :cond_0

    .line 117
    iget-object v1, p0, Lcom/hozon/widget/LinePagerIndicatorDecoration;->mPaint:Landroid/graphics/Paint;

    iget v2, p0, Lcom/hozon/widget/LinePagerIndicatorDecoration;->colorActive:I

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 118
    iget v1, p0, Lcom/hozon/widget/LinePagerIndicatorDecoration;->mIndicatorWidth:I

    int-to-float v1, v1

    add-float v4, p2, v1

    iget v1, p0, Lcom/hozon/widget/LinePagerIndicatorDecoration;->mIndicatorItemLength:F

    add-float v5, p3, v1

    iget v1, p0, Lcom/hozon/widget/LinePagerIndicatorDecoration;->mIndicatorRoundCorner:I

    int-to-float v6, v1

    int-to-float v7, v1

    iget-object v8, p0, Lcom/hozon/widget/LinePagerIndicatorDecoration;->mPaint:Landroid/graphics/Paint;

    move-object v1, p1

    move v2, p2

    move v3, p3

    invoke-virtual/range {v1 .. v8}, Landroid/graphics/Canvas;->drawRoundRect(FFFFFFLandroid/graphics/Paint;)V

    .line 121
    iget v1, p0, Lcom/hozon/widget/LinePagerIndicatorDecoration;->mIndicatorItemLength:F

    iget v2, p0, Lcom/hozon/widget/LinePagerIndicatorDecoration;->mIndicatorItemPadding:F

    goto :goto_1

    .line 124
    :cond_0
    iget v1, p0, Lcom/hozon/widget/LinePagerIndicatorDecoration;->mIndicatorWidth:I

    div-int/lit8 v2, v1, 0x2

    int-to-float v2, v2

    add-float/2addr v2, p2

    div-int/lit8 v3, v1, 0x2

    int-to-float v3, v3

    add-float/2addr v3, p3

    div-int/lit8 v1, v1, 0x2

    int-to-float v1, v1

    iget-object v4, p0, Lcom/hozon/widget/LinePagerIndicatorDecoration;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v2, v3, v1, v4}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 126
    iget v1, p0, Lcom/hozon/widget/LinePagerIndicatorDecoration;->mIndicatorWidth:I

    int-to-float v1, v1

    iget v2, p0, Lcom/hozon/widget/LinePagerIndicatorDecoration;->mIndicatorItemPadding:F

    :goto_1
    add-float/2addr v1, v2

    add-float/2addr p3, v1

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method private initPaint(Landroid/content/Context;)V
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "context"
        }
    .end annotation

    .line 48
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v1, Lcom/hozon/R$dimen;->page_indicator_point_large_width:I

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I

    move-result v0

    int-to-float v0, v0

    iput v0, p0, Lcom/hozon/widget/LinePagerIndicatorDecoration;->mIndicatorItemLength:F

    .line 49
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v1, Lcom/hozon/R$dimen;->page_indicator_point_padding:I

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I

    move-result v0

    int-to-float v0, v0

    iput v0, p0, Lcom/hozon/widget/LinePagerIndicatorDecoration;->mIndicatorItemPadding:F

    .line 50
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v1, Lcom/hozon/R$dimen;->page_indicator_point_small_width:I

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I

    move-result v0

    iput v0, p0, Lcom/hozon/widget/LinePagerIndicatorDecoration;->mIndicatorWidth:I

    .line 51
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v1, Lcom/hozon/R$dimen;->page_indicator_point_large_radius:I

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I

    move-result v0

    iput v0, p0, Lcom/hozon/widget/LinePagerIndicatorDecoration;->mIndicatorRoundCorner:I

    .line 52
    iget-object v0, p0, Lcom/hozon/widget/LinePagerIndicatorDecoration;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sget v2, Lcom/hozon/R$dimen;->dp_1:I

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 53
    iget-object v0, p0, Lcom/hozon/widget/LinePagerIndicatorDecoration;->mPaint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 54
    iget-object v0, p0, Lcom/hozon/widget/LinePagerIndicatorDecoration;->mPaint:Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 55
    sget v0, Lcom/hozon/R$color;->page_indicator_active:I

    invoke-virtual {p1, v0}, Landroid/content/Context;->getColor(I)I

    move-result v0

    iput v0, p0, Lcom/hozon/widget/LinePagerIndicatorDecoration;->colorActive:I

    .line 56
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    sget v0, Lcom/hozon/R$color;->page_indicator_inactive:I

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getColor(I)I

    move-result p1

    iput p1, p0, Lcom/hozon/widget/LinePagerIndicatorDecoration;->colorInactive:I

    return-void
.end method


# virtual methods
.method public getCurrentPosition(Landroidx/recyclerview/widget/RecyclerView;)I
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "rlv"
        }
    .end annotation

    .line 100
    invoke-virtual {p1}, Landroidx/recyclerview/widget/RecyclerView;->getLayoutManager()Landroidx/recyclerview/widget/RecyclerView$LayoutManager;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;->canScrollHorizontally()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 101
    invoke-static {p1}, Lcom/hozon/utils/ViewUtils;->getCenterXChildPosition(Landroidx/recyclerview/widget/RecyclerView;)I

    move-result p1

    goto :goto_0

    .line 103
    :cond_0
    invoke-static {p1}, Lcom/hozon/utils/ViewUtils;->getCenterYChildPosition(Landroidx/recyclerview/widget/RecyclerView;)I

    move-result p1

    :goto_0
    if-gez p1, :cond_1

    const/4 p1, 0x0

    :cond_1
    return p1
.end method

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

    .line 154
    invoke-super {p0, p1, p2, p3, p4}, Landroidx/recyclerview/widget/RecyclerView$ItemDecoration;->getItemOffsets(Landroid/graphics/Rect;Landroid/view/View;Landroidx/recyclerview/widget/RecyclerView;Landroidx/recyclerview/widget/RecyclerView$State;)V

    const/4 p2, 0x0

    .line 155
    iput p2, p1, Landroid/graphics/Rect;->bottom:I

    return-void
.end method

.method public onDrawOver(Landroid/graphics/Canvas;Landroidx/recyclerview/widget/RecyclerView;Landroidx/recyclerview/widget/RecyclerView$State;)V
    .locals 8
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

    .line 61
    invoke-super {p0, p1, p2, p3}, Landroidx/recyclerview/widget/RecyclerView$ItemDecoration;->onDrawOver(Landroid/graphics/Canvas;Landroidx/recyclerview/widget/RecyclerView;Landroidx/recyclerview/widget/RecyclerView$State;)V

    .line 63
    invoke-virtual {p2}, Landroidx/recyclerview/widget/RecyclerView;->getLayoutManager()Landroidx/recyclerview/widget/RecyclerView$LayoutManager;

    move-result-object p3

    instance-of p3, p3, Landroidx/recyclerview/widget/LinearLayoutManager;

    if-eqz p3, :cond_3

    .line 64
    invoke-virtual {p2}, Landroidx/recyclerview/widget/RecyclerView;->getLayoutManager()Landroidx/recyclerview/widget/RecyclerView$LayoutManager;

    move-result-object p3

    check-cast p3, Landroidx/recyclerview/widget/LinearLayoutManager;

    .line 65
    invoke-virtual {p3}, Landroidx/recyclerview/widget/LinearLayoutManager;->getOrientation()I

    move-result v0

    .line 67
    invoke-virtual {p2}, Landroidx/recyclerview/widget/RecyclerView;->getAdapter()Landroidx/recyclerview/widget/RecyclerView$Adapter;

    move-result-object v1

    invoke-virtual {v1}, Landroidx/recyclerview/widget/RecyclerView$Adapter;->getItemCount()I

    move-result v6

    .line 69
    iget v1, p0, Lcom/hozon/widget/LinePagerIndicatorDecoration;->mIndicatorItemLength:F

    iget v2, p0, Lcom/hozon/widget/LinePagerIndicatorDecoration;->mIndicatorWidth:I

    add-int/lit8 v3, v6, -0x1

    mul-int/2addr v2, v3

    int-to-float v2, v2

    add-float/2addr v1, v2

    const/4 v2, 0x0

    .line 70
    invoke-static {v2, v3}, Ljava/lang/Math;->max(II)I

    move-result v2

    int-to-float v2, v2

    iget v3, p0, Lcom/hozon/widget/LinePagerIndicatorDecoration;->mIndicatorItemPadding:F

    mul-float/2addr v2, v3

    .line 71
    invoke-virtual {p0, p2}, Lcom/hozon/widget/LinePagerIndicatorDecoration;->getCurrentPosition(Landroidx/recyclerview/widget/RecyclerView;)I

    move-result v3

    const/4 v4, -0x1

    if-ne v3, v4, :cond_0

    return-void

    .line 76
    :cond_0
    invoke-virtual {p3, v3}, Landroidx/recyclerview/widget/LinearLayoutManager;->findViewByPosition(I)Landroid/view/View;

    move-result-object v4

    if-nez v4, :cond_1

    .line 78
    invoke-virtual {p3}, Landroidx/recyclerview/widget/LinearLayoutManager;->findFirstVisibleItemPosition()I

    move-result v3

    .line 79
    invoke-virtual {p3, v3}, Landroidx/recyclerview/widget/LinearLayoutManager;->findViewByPosition(I)Landroid/view/View;

    :cond_1
    move v7, v3

    const/high16 p3, 0x40000000    # 2.0f

    const/4 v3, 0x1

    if-ne v0, v3, :cond_2

    add-float/2addr v1, v2

    .line 83
    invoke-virtual {p2}, Landroid/view/ViewGroup;->getWidth()I

    move-result v0

    int-to-float v0, v0

    iget v2, p0, Lcom/hozon/widget/LinePagerIndicatorDecoration;->mIndicatorPaddingRight:F

    sub-float v4, v0, v2

    .line 84
    invoke-virtual {p2}, Landroid/view/ViewGroup;->getHeight()I

    move-result p2

    int-to-float p2, p2

    sub-float/2addr p2, v1

    div-float v5, p2, p3

    move-object v2, p0

    move-object v3, p1

    .line 85
    invoke-direct/range {v2 .. v7}, Lcom/hozon/widget/LinePagerIndicatorDecoration;->drawIndicatorsV(Landroid/graphics/Canvas;FFII)V

    goto :goto_0

    :cond_2
    if-nez v0, :cond_3

    .line 87
    invoke-virtual {p2}, Landroid/view/ViewGroup;->getMeasuredWidth()I

    move-result v0

    div-int/lit8 v0, v0, 0x2

    int-to-float v0, v0

    div-float/2addr v1, p3

    sub-float v4, v0, v1

    .line 88
    invoke-virtual {p2}, Landroid/view/ViewGroup;->getMeasuredHeight()I

    move-result p2

    int-to-float p2, p2

    iget p3, p0, Lcom/hozon/widget/LinePagerIndicatorDecoration;->mIndicatorPaddingRight:F

    sub-float v5, p2, p3

    move-object v2, p0

    move-object v3, p1

    .line 89
    invoke-direct/range {v2 .. v7}, Lcom/hozon/widget/LinePagerIndicatorDecoration;->drawIndicatorsH(Landroid/graphics/Canvas;FFII)V

    :cond_3
    :goto_0
    return-void
.end method
