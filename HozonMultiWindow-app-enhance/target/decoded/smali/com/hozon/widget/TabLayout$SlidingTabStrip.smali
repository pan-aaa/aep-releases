.class Lcom/hozon/widget/TabLayout$SlidingTabStrip;
.super Landroid/widget/LinearLayout;
.source "TabLayout.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozon/widget/TabLayout;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "SlidingTabStrip"
.end annotation


# instance fields
.field private mIndicatorAnimator:Landroid/animation/ValueAnimator;

.field private mIndicatorLeft:I

.field private mIndicatorRight:I

.field private mLayoutDirection:I

.field private mSelectedIndicatorHeight:F

.field private final mSelectedIndicatorPaint:Landroid/graphics/Paint;

.field mSelectedPosition:I

.field mSelectionOffset:F

.field final synthetic this$0:Lcom/hozon/widget/TabLayout;


# direct methods
.method constructor <init>(Lcom/hozon/widget/TabLayout;Landroid/content/Context;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010,
            0x0
        }
        names = {
            "this$0",
            "context"
        }
    .end annotation

    .line 1885
    iput-object p1, p0, Lcom/hozon/widget/TabLayout$SlidingTabStrip;->this$0:Lcom/hozon/widget/TabLayout;

    .line 1886
    invoke-direct {p0, p2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 p1, -0x1

    .line 1875
    iput p1, p0, Lcom/hozon/widget/TabLayout$SlidingTabStrip;->mSelectedPosition:I

    .line 1878
    iput p1, p0, Lcom/hozon/widget/TabLayout$SlidingTabStrip;->mLayoutDirection:I

    .line 1880
    iput p1, p0, Lcom/hozon/widget/TabLayout$SlidingTabStrip;->mIndicatorLeft:I

    .line 1881
    iput p1, p0, Lcom/hozon/widget/TabLayout$SlidingTabStrip;->mIndicatorRight:I

    const/4 p1, 0x0

    .line 1887
    invoke-virtual {p0, p1}, Landroid/widget/LinearLayout;->setWillNotDraw(Z)V

    .line 1888
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1}, Landroid/graphics/Paint;-><init>()V

    iput-object p1, p0, Lcom/hozon/widget/TabLayout$SlidingTabStrip;->mSelectedIndicatorPaint:Landroid/graphics/Paint;

    return-void
.end method

.method private updateIndicatorPosition()V
    .locals 7

    .line 2017
    iget v0, p0, Lcom/hozon/widget/TabLayout$SlidingTabStrip;->mSelectedPosition:I

    invoke-virtual {p0, v0}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 2020
    invoke-virtual {v0}, Landroid/view/View;->getWidth()I

    move-result v1

    if-lez v1, :cond_0

    .line 2021
    invoke-virtual {v0}, Landroid/view/View;->getLeft()I

    move-result v1

    .line 2022
    invoke-virtual {v0}, Landroid/view/View;->getRight()I

    move-result v0

    .line 2024
    iget v2, p0, Lcom/hozon/widget/TabLayout$SlidingTabStrip;->mSelectionOffset:F

    const/4 v3, 0x0

    cmpl-float v2, v2, v3

    if-lez v2, :cond_1

    iget v2, p0, Lcom/hozon/widget/TabLayout$SlidingTabStrip;->mSelectedPosition:I

    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v3

    add-int/lit8 v3, v3, -0x1

    if-ge v2, v3, :cond_1

    .line 2026
    iget v2, p0, Lcom/hozon/widget/TabLayout$SlidingTabStrip;->mSelectedPosition:I

    add-int/lit8 v2, v2, 0x1

    invoke-virtual {p0, v2}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    .line 2027
    iget v3, p0, Lcom/hozon/widget/TabLayout$SlidingTabStrip;->mSelectionOffset:F

    invoke-virtual {v2}, Landroid/view/View;->getLeft()I

    move-result v4

    int-to-float v4, v4

    mul-float/2addr v3, v4

    iget v4, p0, Lcom/hozon/widget/TabLayout$SlidingTabStrip;->mSelectionOffset:F

    const/high16 v5, 0x3f800000    # 1.0f

    sub-float v6, v5, v4

    int-to-float v1, v1

    mul-float/2addr v6, v1

    add-float/2addr v3, v6

    float-to-int v1, v3

    .line 2028
    invoke-virtual {v2}, Landroid/view/View;->getRight()I

    move-result v2

    int-to-float v2, v2

    mul-float/2addr v4, v2

    iget v2, p0, Lcom/hozon/widget/TabLayout$SlidingTabStrip;->mSelectionOffset:F

    sub-float/2addr v5, v2

    int-to-float v0, v0

    mul-float/2addr v5, v0

    add-float/2addr v4, v5

    float-to-int v0, v4

    goto :goto_0

    :cond_0
    const/4 v1, -0x1

    move v0, v1

    .line 2034
    :cond_1
    :goto_0
    iget-object v2, p0, Lcom/hozon/widget/TabLayout$SlidingTabStrip;->this$0:Lcom/hozon/widget/TabLayout;

    invoke-static {v2}, Lcom/hozon/widget/TabLayout;->access$200(Lcom/hozon/widget/TabLayout;)I

    move-result v2

    add-int/2addr v1, v2

    iget-object v2, p0, Lcom/hozon/widget/TabLayout$SlidingTabStrip;->this$0:Lcom/hozon/widget/TabLayout;

    invoke-static {v2}, Lcom/hozon/widget/TabLayout;->access$300(Lcom/hozon/widget/TabLayout;)I

    move-result v2

    sub-int/2addr v0, v2

    invoke-virtual {p0, v1, v0}, Lcom/hozon/widget/TabLayout$SlidingTabStrip;->setIndicatorPosition(II)V

    return-void
.end method


# virtual methods
.method animateIndicatorToPosition(II)V
    .locals 10
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x10,
            0x0
        }
        names = {
            "position",
            "duration"
        }
    .end annotation

    .line 2047
    iget-object v0, p0, Lcom/hozon/widget/TabLayout$SlidingTabStrip;->mIndicatorAnimator:Landroid/animation/ValueAnimator;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->isRunning()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 2048
    iget-object v0, p0, Lcom/hozon/widget/TabLayout$SlidingTabStrip;->mIndicatorAnimator:Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->cancel()V

    .line 2051
    :cond_0
    invoke-static {p0}, Landroidx/core/view/ViewCompat;->getLayoutDirection(Landroid/view/View;)I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-ne v0, v2, :cond_1

    move v0, v2

    goto :goto_0

    :cond_1
    move v0, v1

    .line 2053
    :goto_0
    invoke-virtual {p0, p1}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    if-nez v3, :cond_2

    .line 2056
    invoke-direct {p0}, Lcom/hozon/widget/TabLayout$SlidingTabStrip;->updateIndicatorPosition()V

    return-void

    .line 2060
    :cond_2
    invoke-virtual {v3}, Landroid/view/View;->getLeft()I

    move-result v7

    .line 2061
    invoke-virtual {v3}, Landroid/view/View;->getRight()I

    move-result v9

    .line 2065
    iget v3, p0, Lcom/hozon/widget/TabLayout$SlidingTabStrip;->mSelectedPosition:I

    sub-int v3, p1, v3

    invoke-static {v3}, Ljava/lang/Math;->abs(I)I

    move-result v3

    if-gt v3, v2, :cond_3

    .line 2067
    iget v0, p0, Lcom/hozon/widget/TabLayout$SlidingTabStrip;->mIndicatorLeft:I

    .line 2068
    iget v3, p0, Lcom/hozon/widget/TabLayout$SlidingTabStrip;->mIndicatorRight:I

    move v6, v0

    move v8, v3

    goto :goto_3

    .line 2071
    :cond_3
    iget-object v3, p0, Lcom/hozon/widget/TabLayout$SlidingTabStrip;->this$0:Lcom/hozon/widget/TabLayout;

    sget v4, Lcom/hozon/widget/TabLayout;->MOTION_NON_ADJACENT_OFFSET:I

    invoke-virtual {v3, v4}, Lcom/hozon/widget/TabLayout;->dpToPx(I)I

    move-result v3

    .line 2072
    iget v4, p0, Lcom/hozon/widget/TabLayout$SlidingTabStrip;->mSelectedPosition:I

    if-ge p1, v4, :cond_4

    if-eqz v0, :cond_5

    goto :goto_1

    :cond_4
    if-eqz v0, :cond_6

    :cond_5
    add-int/2addr v3, v9

    move v6, v3

    goto :goto_2

    :cond_6
    :goto_1
    sub-int v0, v7, v3

    move v6, v0

    :goto_2
    move v8, v6

    :goto_3
    if-ne v6, v7, :cond_7

    if-eq v8, v9, :cond_9

    .line 2091
    :cond_7
    :try_start_0
    new-instance v0, Landroid/animation/ValueAnimator;

    invoke-direct {v0}, Landroid/animation/ValueAnimator;-><init>()V

    iput-object v0, p0, Lcom/hozon/widget/TabLayout$SlidingTabStrip;->mIndicatorAnimator:Landroid/animation/ValueAnimator;

    .line 2092
    new-instance v3, Landroid/view/animation/OvershootInterpolator;

    invoke-direct {v3}, Landroid/view/animation/OvershootInterpolator;-><init>()V

    invoke-virtual {v0, v3}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    if-gez p2, :cond_8

    move p2, v1

    :cond_8
    int-to-long v3, p2

    .line 2096
    invoke-virtual {v0, v3, v4}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    const/4 p2, 0x2

    new-array p2, p2, [F

    const/4 v3, 0x0

    aput v3, p2, v1

    const/high16 v1, 0x3f800000    # 1.0f

    aput v1, p2, v2

    .line 2097
    invoke-virtual {v0, p2}, Landroid/animation/ValueAnimator;->setFloatValues([F)V

    .line 2098
    new-instance p2, Lcom/hozon/widget/TabLayout$SlidingTabStrip$1;

    move-object v4, p2

    move-object v5, p0

    invoke-direct/range {v4 .. v9}, Lcom/hozon/widget/TabLayout$SlidingTabStrip$1;-><init>(Lcom/hozon/widget/TabLayout$SlidingTabStrip;IIII)V

    invoke-virtual {v0, p2}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 2109
    new-instance p2, Lcom/hozon/widget/TabLayout$SlidingTabStrip$2;

    invoke-direct {p2, p0, p1}, Lcom/hozon/widget/TabLayout$SlidingTabStrip$2;-><init>(Lcom/hozon/widget/TabLayout$SlidingTabStrip;I)V

    invoke-virtual {v0, p2}, Landroid/animation/ValueAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    .line 2116
    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->start()V
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_4

    :catch_0
    move-exception p1

    .line 2118
    invoke-virtual {p1}, Ljava/lang/IllegalArgumentException;->printStackTrace()V

    :cond_9
    :goto_4
    return-void
.end method

.method childrenNeedLayout()Z
    .locals 4

    .line 1906
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v0

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    if-ge v2, v0, :cond_1

    .line 1907
    invoke-virtual {p0, v2}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    .line 1908
    invoke-virtual {v3}, Landroid/view/View;->getWidth()I

    move-result v3

    if-gtz v3, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    return v1
.end method

.method public draw(Landroid/graphics/Canvas;)V
    .locals 8
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "canvas"
        }
    .end annotation

    .line 2125
    invoke-super {p0, p1}, Landroid/widget/LinearLayout;->draw(Landroid/graphics/Canvas;)V

    .line 2127
    iget v0, p0, Lcom/hozon/widget/TabLayout$SlidingTabStrip;->mIndicatorLeft:I

    if-ltz v0, :cond_0

    iget v1, p0, Lcom/hozon/widget/TabLayout$SlidingTabStrip;->mIndicatorRight:I

    if-le v1, v0, :cond_0

    int-to-float v3, v0

    .line 2130
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getHeight()I

    move-result v0

    int-to-float v0, v0

    iget v1, p0, Lcom/hozon/widget/TabLayout$SlidingTabStrip;->mSelectedIndicatorHeight:F

    sub-float v4, v0, v1

    iget v0, p0, Lcom/hozon/widget/TabLayout$SlidingTabStrip;->mIndicatorRight:I

    int-to-float v5, v0

    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getHeight()I

    move-result v0

    int-to-float v6, v0

    iget-object v7, p0, Lcom/hozon/widget/TabLayout$SlidingTabStrip;->mSelectedIndicatorPaint:Landroid/graphics/Paint;

    move-object v2, p1

    invoke-virtual/range {v2 .. v7}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    :cond_0
    return-void
.end method

.method getIndicatorPosition()F
    .locals 2

    .line 1926
    iget v0, p0, Lcom/hozon/widget/TabLayout$SlidingTabStrip;->mSelectedPosition:I

    int-to-float v0, v0

    iget v1, p0, Lcom/hozon/widget/TabLayout$SlidingTabStrip;->mSelectionOffset:F

    add-float/2addr v0, v1

    return v0
.end method

.method protected onLayout(ZIIII)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "changed",
            "l",
            "t",
            "r",
            "b"
        }
    .end annotation

    .line 2002
    invoke-super/range {p0 .. p5}, Landroid/widget/LinearLayout;->onLayout(ZIIII)V

    .line 2004
    iget-object p1, p0, Lcom/hozon/widget/TabLayout$SlidingTabStrip;->mIndicatorAnimator:Landroid/animation/ValueAnimator;

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->isRunning()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 2007
    iget-object p1, p0, Lcom/hozon/widget/TabLayout$SlidingTabStrip;->mIndicatorAnimator:Landroid/animation/ValueAnimator;

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->cancel()V

    .line 2008
    iget-object p1, p0, Lcom/hozon/widget/TabLayout$SlidingTabStrip;->mIndicatorAnimator:Landroid/animation/ValueAnimator;

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getDuration()J

    move-result-wide p1

    .line 2009
    iget p3, p0, Lcom/hozon/widget/TabLayout$SlidingTabStrip;->mSelectedPosition:I

    const/high16 p4, 0x3f800000    # 1.0f

    iget-object p5, p0, Lcom/hozon/widget/TabLayout$SlidingTabStrip;->mIndicatorAnimator:Landroid/animation/ValueAnimator;

    invoke-virtual {p5}, Landroid/animation/ValueAnimator;->getAnimatedFraction()F

    move-result p5

    sub-float/2addr p4, p5

    long-to-float p1, p1

    mul-float/2addr p4, p1

    invoke-static {p4}, Ljava/lang/Math;->round(F)I

    move-result p1

    invoke-virtual {p0, p3, p1}, Lcom/hozon/widget/TabLayout$SlidingTabStrip;->animateIndicatorToPosition(II)V

    goto :goto_0

    .line 2012
    :cond_0
    invoke-direct {p0}, Lcom/hozon/widget/TabLayout$SlidingTabStrip;->updateIndicatorPosition()V

    :goto_0
    return-void
.end method

.method protected onMeasure(II)V
    .locals 8
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x10,
            0x10
        }
        names = {
            "widthMeasureSpec",
            "heightMeasureSpec"
        }
    .end annotation

    .line 1946
    invoke-super {p0, p1, p2}, Landroid/widget/LinearLayout;->onMeasure(II)V

    .line 1948
    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getMode(I)I

    move-result v0

    const/high16 v1, 0x40000000    # 2.0f

    if-eq v0, v1, :cond_0

    return-void

    .line 1954
    :cond_0
    iget-object v0, p0, Lcom/hozon/widget/TabLayout$SlidingTabStrip;->this$0:Lcom/hozon/widget/TabLayout;

    iget v1, v0, Lcom/hozon/widget/TabLayout;->mMode:I

    const/4 v2, 0x1

    if-ne v1, v2, :cond_8

    iget v0, v0, Lcom/hozon/widget/TabLayout;->mTabGravity:I

    if-ne v0, v2, :cond_8

    .line 1955
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v0

    const/4 v1, 0x0

    move v3, v1

    move v4, v3

    :goto_0
    if-ge v3, v0, :cond_2

    .line 1960
    invoke-virtual {p0, v3}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v5

    .line 1961
    invoke-virtual {v5}, Landroid/view/View;->getVisibility()I

    move-result v6

    if-nez v6, :cond_1

    .line 1962
    invoke-virtual {v5}, Landroid/view/View;->getMeasuredWidth()I

    move-result v5

    invoke-static {v4, v5}, Ljava/lang/Math;->max(II)I

    move-result v4

    :cond_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_2
    if-gtz v4, :cond_3

    return-void

    .line 1971
    :cond_3
    iget-object v3, p0, Lcom/hozon/widget/TabLayout$SlidingTabStrip;->this$0:Lcom/hozon/widget/TabLayout;

    sget v5, Lcom/hozon/widget/TabLayout;->FIXED_WRAP_GUTTER_MIN:I

    invoke-virtual {v3, v5}, Lcom/hozon/widget/TabLayout;->dpToPx(I)I

    move-result v3

    mul-int v5, v4, v0

    .line 1974
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getMeasuredWidth()I

    move-result v6

    mul-int/lit8 v3, v3, 0x2

    sub-int/2addr v6, v3

    if-gt v5, v6, :cond_7

    move v3, v1

    :goto_1
    if-ge v1, v0, :cond_6

    .line 1978
    invoke-virtual {p0, v1}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v5

    invoke-virtual {v5}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v5

    check-cast v5, Landroid/widget/LinearLayout$LayoutParams;

    .line 1979
    iget v6, v5, Landroid/widget/LinearLayout$LayoutParams;->width:I

    const/4 v7, 0x0

    if-ne v6, v4, :cond_4

    iget v6, v5, Landroid/widget/LinearLayout$LayoutParams;->weight:F

    cmpl-float v6, v6, v7

    if-eqz v6, :cond_5

    .line 1980
    :cond_4
    iput v4, v5, Landroid/widget/LinearLayout$LayoutParams;->width:I

    .line 1981
    iput v7, v5, Landroid/widget/LinearLayout$LayoutParams;->weight:F

    move v3, v2

    :cond_5
    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    :cond_6
    move v2, v3

    goto :goto_2

    .line 1988
    :cond_7
    iget-object v0, p0, Lcom/hozon/widget/TabLayout$SlidingTabStrip;->this$0:Lcom/hozon/widget/TabLayout;

    iput v1, v0, Lcom/hozon/widget/TabLayout;->mTabGravity:I

    .line 1989
    invoke-virtual {v0, v1}, Lcom/hozon/widget/TabLayout;->updateTabViews(Z)V

    :goto_2
    if-eqz v2, :cond_8

    .line 1995
    invoke-super {p0, p1, p2}, Landroid/widget/LinearLayout;->onMeasure(II)V

    :cond_8
    return-void
.end method

.method public onRtlPropertiesChanged(I)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "layoutDirection"
        }
    .end annotation

    .line 1931
    invoke-super {p0, p1}, Landroid/widget/LinearLayout;->onRtlPropertiesChanged(I)V

    .line 1935
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x17

    if-ge v0, v1, :cond_0

    .line 1937
    iget v0, p0, Lcom/hozon/widget/TabLayout$SlidingTabStrip;->mLayoutDirection:I

    if-eq v0, p1, :cond_0

    .line 1938
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->requestLayout()V

    .line 1939
    iput p1, p0, Lcom/hozon/widget/TabLayout$SlidingTabStrip;->mLayoutDirection:I

    :cond_0
    return-void
.end method

.method setIndicatorPosition(II)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "left",
            "right"
        }
    .end annotation

    .line 2038
    iget v0, p0, Lcom/hozon/widget/TabLayout$SlidingTabStrip;->mIndicatorLeft:I

    if-ne p1, v0, :cond_0

    iget v0, p0, Lcom/hozon/widget/TabLayout$SlidingTabStrip;->mIndicatorRight:I

    if-eq p2, v0, :cond_1

    .line 2040
    :cond_0
    iput p1, p0, Lcom/hozon/widget/TabLayout$SlidingTabStrip;->mIndicatorLeft:I

    .line 2041
    iput p2, p0, Lcom/hozon/widget/TabLayout$SlidingTabStrip;->mIndicatorRight:I

    .line 2042
    invoke-static {p0}, Landroidx/core/view/ViewCompat;->postInvalidateOnAnimation(Landroid/view/View;)V

    :cond_1
    return-void
.end method

.method setIndicatorPositionFromTabPosition(IF)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "position",
            "positionOffset"
        }
    .end annotation

    .line 1920
    iput p1, p0, Lcom/hozon/widget/TabLayout$SlidingTabStrip;->mSelectedPosition:I

    .line 1921
    iput p2, p0, Lcom/hozon/widget/TabLayout$SlidingTabStrip;->mSelectionOffset:F

    .line 1922
    invoke-direct {p0}, Lcom/hozon/widget/TabLayout$SlidingTabStrip;->updateIndicatorPosition()V

    return-void
.end method

.method setSelectedIndicatorColor(I)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "color"
        }
    .end annotation

    .line 1892
    iget-object v0, p0, Lcom/hozon/widget/TabLayout$SlidingTabStrip;->mSelectedIndicatorPaint:Landroid/graphics/Paint;

    invoke-virtual {v0}, Landroid/graphics/Paint;->getColor()I

    move-result v0

    if-eq v0, p1, :cond_0

    .line 1893
    iget-object v0, p0, Lcom/hozon/widget/TabLayout$SlidingTabStrip;->mSelectedIndicatorPaint:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setColor(I)V

    .line 1894
    invoke-static {p0}, Landroidx/core/view/ViewCompat;->postInvalidateOnAnimation(Landroid/view/View;)V

    :cond_0
    return-void
.end method

.method setSelectedIndicatorHeight(F)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "height"
        }
    .end annotation

    .line 1899
    iget v0, p0, Lcom/hozon/widget/TabLayout$SlidingTabStrip;->mSelectedIndicatorHeight:F

    cmpl-float v0, v0, p1

    if-eqz v0, :cond_0

    .line 1900
    iput p1, p0, Lcom/hozon/widget/TabLayout$SlidingTabStrip;->mSelectedIndicatorHeight:F

    .line 1901
    invoke-static {p0}, Landroidx/core/view/ViewCompat;->postInvalidateOnAnimation(Landroid/view/View;)V

    :cond_0
    return-void
.end method
