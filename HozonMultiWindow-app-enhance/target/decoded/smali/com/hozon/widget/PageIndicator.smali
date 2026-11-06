.class public Lcom/hozon/widget/PageIndicator;
.super Landroid/view/View;
.source "PageIndicator.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/hozon/widget/PageIndicator$OrientationMode;
    }
.end annotation


# static fields
.field public static final HORIZONTAL:I = 0x1

.field public static final VERTICAL:I


# instance fields
.field private POINT_COUNT:I

.field private mColorActive:I

.field private mColorActiveResId:I

.field private mColorInActiveResId:I

.field private mColorInactive:I

.field private mCurrentPageIndex:I

.field private final mIndicatorItemLength:F

.field private final mIndicatorItemPadding:F

.field private final mIndicatorRoundCorner:I

.field private final mIndicatorWidth:I

.field private mOrientation:I

.field private final mPaint:Landroid/graphics/Paint;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "context"
        }
    .end annotation

    const/4 v0, 0x0

    .line 56
    invoke-direct {p0, p1, v0}, Lcom/hozon/widget/PageIndicator;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "context",
            "attrs"
        }
    .end annotation

    const/4 v0, 0x0

    .line 60
    invoke-direct {p0, p1, p2, v0}, Lcom/hozon/widget/PageIndicator;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "context",
            "attrs",
            "defStyleAttr"
        }
    .end annotation

    const/4 v0, 0x0

    .line 64
    invoke-direct {p0, p1, p2, p3, v0}, Lcom/hozon/widget/PageIndicator;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "context",
            "attrs",
            "defStyleAttr",
            "defStyleRes"
        }
    .end annotation

    .line 68
    invoke-direct {p0, p1, p2, p3, p4}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V

    const/4 p3, 0x1

    .line 21
    iput p3, p0, Lcom/hozon/widget/PageIndicator;->POINT_COUNT:I

    const/4 p4, 0x0

    .line 25
    iput p4, p0, Lcom/hozon/widget/PageIndicator;->mCurrentPageIndex:I

    .line 45
    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v1, Lcom/hozon/R$dimen;->page_indicator_point_large_width:I

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I

    move-result v0

    int-to-float v0, v0

    iput v0, p0, Lcom/hozon/widget/PageIndicator;->mIndicatorItemLength:F

    .line 49
    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v1, Lcom/hozon/R$dimen;->page_indicator_point_padding:I

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I

    move-result v0

    int-to-float v0, v0

    iput v0, p0, Lcom/hozon/widget/PageIndicator;->mIndicatorItemPadding:F

    .line 51
    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v1, Lcom/hozon/R$dimen;->page_indicator_point_small_width:I

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I

    move-result v0

    iput v0, p0, Lcom/hozon/widget/PageIndicator;->mIndicatorWidth:I

    .line 52
    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v1, Lcom/hozon/R$dimen;->page_indicator_point_large_radius:I

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I

    move-result v0

    iput v0, p0, Lcom/hozon/widget/PageIndicator;->mIndicatorRoundCorner:I

    .line 53
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    iput-object v0, p0, Lcom/hozon/widget/PageIndicator;->mPaint:Landroid/graphics/Paint;

    .line 69
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v1, Lcom/hozon/R$color;->page_indicator_active:I

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getColor(I)I

    move-result v0

    iput v0, p0, Lcom/hozon/widget/PageIndicator;->mColorActive:I

    .line 70
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    sget v0, Lcom/hozon/R$color;->page_indicator_inactive:I

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getColor(I)I

    move-result p1

    iput p1, p0, Lcom/hozon/widget/PageIndicator;->mColorInactive:I

    .line 71
    iget-object p1, p0, Lcom/hozon/widget/PageIndicator;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v1, Lcom/hozon/R$dimen;->dp_1:I

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I

    move-result v0

    int-to-float v0, v0

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 72
    iget-object p1, p0, Lcom/hozon/widget/PageIndicator;->mPaint:Landroid/graphics/Paint;

    sget-object v0, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 73
    iget-object p1, p0, Lcom/hozon/widget/PageIndicator;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, p3}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 74
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    sget-object p3, Lcom/hozon/R$styleable;->PageIndicator:[I

    invoke-virtual {p1, p2, p3}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object p1

    if-nez p1, :cond_0

    return-void

    .line 78
    :cond_0
    sget p2, Lcom/hozon/R$styleable;->PageIndicator_orientation:I

    invoke-virtual {p1, p2, p4}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result p2

    iput p2, p0, Lcom/hozon/widget/PageIndicator;->mOrientation:I

    .line 79
    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    return-void
.end method

.method private drawIndicators(Landroid/graphics/Canvas;)V
    .locals 11
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "c"
        }
    .end annotation

    const/4 v0, 0x0

    const/4 v1, 0x0

    move v10, v1

    move v1, v0

    .line 161
    :goto_0
    iget v2, p0, Lcom/hozon/widget/PageIndicator;->POINT_COUNT:I

    if-ge v10, v2, :cond_3

    .line 162
    iget-object v2, p0, Lcom/hozon/widget/PageIndicator;->mPaint:Landroid/graphics/Paint;

    iget v3, p0, Lcom/hozon/widget/PageIndicator;->mColorInactive:I

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 163
    iget v2, p0, Lcom/hozon/widget/PageIndicator;->mCurrentPageIndex:I

    if-ne v10, v2, :cond_1

    .line 164
    iget-object v2, p0, Lcom/hozon/widget/PageIndicator;->mPaint:Landroid/graphics/Paint;

    iget v3, p0, Lcom/hozon/widget/PageIndicator;->mColorActive:I

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 165
    iget v2, p0, Lcom/hozon/widget/PageIndicator;->mOrientation:I

    if-nez v2, :cond_0

    .line 166
    iget v2, p0, Lcom/hozon/widget/PageIndicator;->mIndicatorWidth:I

    int-to-float v5, v2

    iget v2, p0, Lcom/hozon/widget/PageIndicator;->mIndicatorItemLength:F

    add-float v6, v1, v2

    iget v2, p0, Lcom/hozon/widget/PageIndicator;->mIndicatorRoundCorner:I

    int-to-float v7, v2

    int-to-float v8, v2

    iget-object v9, p0, Lcom/hozon/widget/PageIndicator;->mPaint:Landroid/graphics/Paint;

    move-object v2, p1

    move v3, v0

    move v4, v1

    invoke-virtual/range {v2 .. v9}, Landroid/graphics/Canvas;->drawRoundRect(FFFFFFLandroid/graphics/Paint;)V

    .line 167
    iget v2, p0, Lcom/hozon/widget/PageIndicator;->mIndicatorItemLength:F

    iget v3, p0, Lcom/hozon/widget/PageIndicator;->mIndicatorItemPadding:F

    goto :goto_1

    :cond_0
    const/4 v4, 0x0

    .line 169
    iget v2, p0, Lcom/hozon/widget/PageIndicator;->mIndicatorItemLength:F

    add-float v5, v0, v2

    iget v2, p0, Lcom/hozon/widget/PageIndicator;->mIndicatorWidth:I

    int-to-float v6, v2

    iget v2, p0, Lcom/hozon/widget/PageIndicator;->mIndicatorRoundCorner:I

    int-to-float v7, v2

    int-to-float v8, v2

    iget-object v9, p0, Lcom/hozon/widget/PageIndicator;->mPaint:Landroid/graphics/Paint;

    move-object v2, p1

    move v3, v0

    invoke-virtual/range {v2 .. v9}, Landroid/graphics/Canvas;->drawRoundRect(FFFFFFLandroid/graphics/Paint;)V

    .line 170
    iget v2, p0, Lcom/hozon/widget/PageIndicator;->mIndicatorItemLength:F

    iget v3, p0, Lcom/hozon/widget/PageIndicator;->mIndicatorItemPadding:F

    goto :goto_2

    .line 174
    :cond_1
    iget v2, p0, Lcom/hozon/widget/PageIndicator;->mOrientation:I

    if-nez v2, :cond_2

    .line 175
    iget v2, p0, Lcom/hozon/widget/PageIndicator;->mIndicatorWidth:I

    div-int/lit8 v3, v2, 0x2

    int-to-float v3, v3

    div-int/lit8 v4, v2, 0x2

    int-to-float v4, v4

    add-float/2addr v4, v1

    div-int/lit8 v2, v2, 0x2

    int-to-float v2, v2

    iget-object v5, p0, Lcom/hozon/widget/PageIndicator;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v3, v4, v2, v5}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 176
    iget v2, p0, Lcom/hozon/widget/PageIndicator;->mIndicatorWidth:I

    int-to-float v2, v2

    iget v3, p0, Lcom/hozon/widget/PageIndicator;->mIndicatorItemPadding:F

    :goto_1
    add-float/2addr v2, v3

    add-float/2addr v1, v2

    goto :goto_3

    .line 178
    :cond_2
    iget v2, p0, Lcom/hozon/widget/PageIndicator;->mIndicatorWidth:I

    div-int/lit8 v3, v2, 0x2

    int-to-float v3, v3

    add-float/2addr v3, v0

    div-int/lit8 v4, v2, 0x2

    int-to-float v4, v4

    div-int/lit8 v2, v2, 0x2

    int-to-float v2, v2

    iget-object v5, p0, Lcom/hozon/widget/PageIndicator;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v3, v4, v2, v5}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 179
    iget v2, p0, Lcom/hozon/widget/PageIndicator;->mIndicatorWidth:I

    int-to-float v2, v2

    iget v3, p0, Lcom/hozon/widget/PageIndicator;->mIndicatorItemPadding:F

    :goto_2
    add-float/2addr v2, v3

    add-float/2addr v0, v2

    :goto_3
    add-int/lit8 v10, v10, 0x1

    goto/16 :goto_0

    :cond_3
    return-void
.end method


# virtual methods
.method protected onConfigurationChanged(Landroid/content/res/Configuration;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "newConfig"
        }
    .end annotation

    .line 85
    invoke-super {p0, p1}, Landroid/view/View;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    .line 86
    iget p1, p0, Lcom/hozon/widget/PageIndicator;->mColorActiveResId:I

    if-eqz p1, :cond_0

    .line 87
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    iget v0, p0, Lcom/hozon/widget/PageIndicator;->mColorActiveResId:I

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getColor(I)I

    move-result p1

    iput p1, p0, Lcom/hozon/widget/PageIndicator;->mColorActive:I

    goto :goto_0

    .line 89
    :cond_0
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    sget v0, Lcom/hozon/R$color;->page_indicator_active:I

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getColor(I)I

    move-result p1

    iput p1, p0, Lcom/hozon/widget/PageIndicator;->mColorActive:I

    .line 91
    :goto_0
    iget p1, p0, Lcom/hozon/widget/PageIndicator;->mColorInActiveResId:I

    if-eqz p1, :cond_1

    .line 92
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    iget v0, p0, Lcom/hozon/widget/PageIndicator;->mColorInActiveResId:I

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getColor(I)I

    move-result p1

    iput p1, p0, Lcom/hozon/widget/PageIndicator;->mColorInactive:I

    goto :goto_1

    .line 94
    :cond_1
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    sget v0, Lcom/hozon/R$color;->page_indicator_inactive:I

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getColor(I)I

    move-result p1

    iput p1, p0, Lcom/hozon/widget/PageIndicator;->mColorInactive:I

    .line 96
    :goto_1
    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "canvas"
        }
    .end annotation

    .line 138
    invoke-super {p0, p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    .line 139
    invoke-direct {p0, p1}, Lcom/hozon/widget/PageIndicator;->drawIndicators(Landroid/graphics/Canvas;)V

    return-void
.end method

.method protected onMeasure(II)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "widthMeasureSpec",
            "heightMeasureSpec"
        }
    .end annotation

    .line 121
    invoke-super {p0, p1, p2}, Landroid/view/View;->onMeasure(II)V

    .line 124
    iget v0, p0, Lcom/hozon/widget/PageIndicator;->POINT_COUNT:I

    if-lez v0, :cond_1

    .line 125
    iget p1, p0, Lcom/hozon/widget/PageIndicator;->mOrientation:I

    if-nez p1, :cond_0

    .line 126
    iget p1, p0, Lcom/hozon/widget/PageIndicator;->mIndicatorWidth:I

    .line 127
    iget p2, p0, Lcom/hozon/widget/PageIndicator;->mIndicatorItemPadding:F

    int-to-float v1, p1

    add-float/2addr p2, v1

    add-int/lit8 v0, v0, -0x1

    int-to-float v0, v0

    mul-float/2addr p2, v0

    iget v0, p0, Lcom/hozon/widget/PageIndicator;->mIndicatorItemLength:F

    add-float/2addr p2, v0

    float-to-int p2, p2

    goto :goto_0

    .line 129
    :cond_0
    iget p1, p0, Lcom/hozon/widget/PageIndicator;->mIndicatorItemPadding:F

    iget p2, p0, Lcom/hozon/widget/PageIndicator;->mIndicatorWidth:I

    int-to-float v1, p2

    add-float/2addr p1, v1

    add-int/lit8 v0, v0, -0x1

    int-to-float v0, v0

    mul-float/2addr p1, v0

    iget v0, p0, Lcom/hozon/widget/PageIndicator;->mIndicatorItemLength:F

    add-float/2addr p1, v0

    float-to-int p1, p1

    .line 133
    :cond_1
    :goto_0
    invoke-virtual {p0, p1, p2}, Landroid/view/View;->setMeasuredDimension(II)V

    return-void
.end method

.method public selectPageIndex(I)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "pageIndex"
        }
    .end annotation

    .line 146
    iput p1, p0, Lcom/hozon/widget/PageIndicator;->mCurrentPageIndex:I

    .line 147
    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    return-void
.end method

.method public setIndicatorColor(II)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "activeColorResId",
            "inactiveColorResId"
        }
    .end annotation

    .line 112
    iput p1, p0, Lcom/hozon/widget/PageIndicator;->mColorActiveResId:I

    .line 113
    iput p2, p0, Lcom/hozon/widget/PageIndicator;->mColorInActiveResId:I

    .line 114
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    iget p2, p0, Lcom/hozon/widget/PageIndicator;->mColorActiveResId:I

    invoke-virtual {p1, p2}, Landroid/content/res/Resources;->getColor(I)I

    move-result p1

    iput p1, p0, Lcom/hozon/widget/PageIndicator;->mColorActive:I

    .line 115
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    iget p2, p0, Lcom/hozon/widget/PageIndicator;->mColorInActiveResId:I

    invoke-virtual {p1, p2}, Landroid/content/res/Resources;->getColor(I)I

    move-result p1

    iput p1, p0, Lcom/hozon/widget/PageIndicator;->mColorInactive:I

    .line 116
    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    return-void
.end method

.method public setOrientation(I)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "orientation"
        }
    .end annotation

    .line 103
    iput p1, p0, Lcom/hozon/widget/PageIndicator;->mOrientation:I

    return-void
.end method

.method public setPageCount(I)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "pageCount"
        }
    .end annotation

    .line 154
    iput p1, p0, Lcom/hozon/widget/PageIndicator;->POINT_COUNT:I

    .line 155
    invoke-virtual {p0}, Landroid/view/View;->requestLayout()V

    return-void
.end method
