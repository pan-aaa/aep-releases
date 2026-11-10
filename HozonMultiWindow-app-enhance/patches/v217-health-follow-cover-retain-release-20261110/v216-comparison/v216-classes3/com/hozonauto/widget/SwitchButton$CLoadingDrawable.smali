.class Lcom/hozonauto/widget/SwitchButton$CLoadingDrawable;
.super Landroid/graphics/drawable/Drawable;
.source "SwitchButton.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/widget/SwitchButton;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "CLoadingDrawable"
.end annotation


# instance fields
.field private mArcPaint:Landroid/graphics/Paint;

.field private mBackCirclColor:I

.field private mCirclePaint:Landroid/graphics/Paint;

.field private mEndColor:I

.field private mGradientColors:[I

.field private mRadius:F

.field private mStartColor:I

.field private mStrokeWidth:I

.field final synthetic this$0:Lcom/hozonauto/widget/SwitchButton;


# direct methods
.method public constructor <init>(Lcom/hozonauto/widget/SwitchButton;IIIIF)V
    .registers 7
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "this$0",
            "strokeWidth",
            "bgColor",
            "startColor",
            "endColor",
            "radius"
        }
    .end annotation

    .line 1552
    iput-object p1, p0, Lcom/hozonauto/widget/SwitchButton$CLoadingDrawable;->this$0:Lcom/hozonauto/widget/SwitchButton;

    invoke-direct {p0}, Landroid/graphics/drawable/Drawable;-><init>()V

    .line 1553
    iput p2, p0, Lcom/hozonauto/widget/SwitchButton$CLoadingDrawable;->mStrokeWidth:I

    .line 1554
    iput p4, p0, Lcom/hozonauto/widget/SwitchButton$CLoadingDrawable;->mStartColor:I

    .line 1555
    iput p5, p0, Lcom/hozonauto/widget/SwitchButton$CLoadingDrawable;->mEndColor:I

    .line 1556
    iput p3, p0, Lcom/hozonauto/widget/SwitchButton$CLoadingDrawable;->mBackCirclColor:I

    .line 1557
    iput p6, p0, Lcom/hozonauto/widget/SwitchButton$CLoadingDrawable;->mRadius:F

    .line 1558
    invoke-direct {p0}, Lcom/hozonauto/widget/SwitchButton$CLoadingDrawable;->initPaint()V

    return-void
.end method

.method private initPaint()V
    .registers 5

    const/4 v0, 0x2

    new-array v1, v0, [I

    .line 1565
    iget v2, p0, Lcom/hozonauto/widget/SwitchButton$CLoadingDrawable;->mStartColor:I

    const/4 v3, 0x0

    aput v2, v1, v3

    iget v2, p0, Lcom/hozonauto/widget/SwitchButton$CLoadingDrawable;->mEndColor:I

    const/4 v3, 0x1

    aput v2, v1, v3

    iput-object v1, p0, Lcom/hozonauto/widget/SwitchButton$CLoadingDrawable;->mGradientColors:[I

    .line 1566
    new-instance v1, Landroid/graphics/Paint;

    invoke-direct {v1}, Landroid/graphics/Paint;-><init>()V

    iput-object v1, p0, Lcom/hozonauto/widget/SwitchButton$CLoadingDrawable;->mCirclePaint:Landroid/graphics/Paint;

    .line 1567
    iget v2, p0, Lcom/hozonauto/widget/SwitchButton$CLoadingDrawable;->mBackCirclColor:I

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 1568
    iget-object v1, p0, Lcom/hozonauto/widget/SwitchButton$CLoadingDrawable;->mCirclePaint:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 1569
    iget-object v1, p0, Lcom/hozonauto/widget/SwitchButton$CLoadingDrawable;->mCirclePaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v3}, Landroid/graphics/Paint;->setDither(Z)V

    .line 1570
    iget-object v1, p0, Lcom/hozonauto/widget/SwitchButton$CLoadingDrawable;->mCirclePaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v3}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 1571
    iget-object v1, p0, Lcom/hozonauto/widget/SwitchButton$CLoadingDrawable;->mCirclePaint:Landroid/graphics/Paint;

    iget v2, p0, Lcom/hozonauto/widget/SwitchButton$CLoadingDrawable;->mStrokeWidth:I

    int-to-float v2, v2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 1572
    iget-object v1, p0, Lcom/hozonauto/widget/SwitchButton$CLoadingDrawable;->mCirclePaint:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 1574
    new-instance v1, Landroid/graphics/Paint;

    invoke-direct {v1}, Landroid/graphics/Paint;-><init>()V

    iput-object v1, p0, Lcom/hozonauto/widget/SwitchButton$CLoadingDrawable;->mArcPaint:Landroid/graphics/Paint;

    .line 1575
    sget-object v2, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 1576
    iget-object v1, p0, Lcom/hozonauto/widget/SwitchButton$CLoadingDrawable;->mArcPaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v3}, Landroid/graphics/Paint;->setDither(Z)V

    .line 1577
    iget-object v1, p0, Lcom/hozonauto/widget/SwitchButton$CLoadingDrawable;->mArcPaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v3}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 1578
    iget-object v1, p0, Lcom/hozonauto/widget/SwitchButton$CLoadingDrawable;->mArcPaint:Landroid/graphics/Paint;

    iget v2, p0, Lcom/hozonauto/widget/SwitchButton$CLoadingDrawable;->mStrokeWidth:I

    int-to-float v2, v2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 1579
    iget-object v1, p0, Lcom/hozonauto/widget/SwitchButton$CLoadingDrawable;->mArcPaint:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    new-array v0, v0, [F

    .line 1581
    fill-array-data v0, :array_74

    .line 1582
    new-instance v1, Landroid/graphics/SweepGradient;

    iget v2, p0, Lcom/hozonauto/widget/SwitchButton$CLoadingDrawable;->mRadius:F

    iget-object v3, p0, Lcom/hozonauto/widget/SwitchButton$CLoadingDrawable;->mGradientColors:[I

    invoke-direct {v1, v2, v2, v3, v0}, Landroid/graphics/SweepGradient;-><init>(FF[I[F)V

    .line 1583
    iget-object v0, p0, Lcom/hozonauto/widget/SwitchButton$CLoadingDrawable;->mArcPaint:Landroid/graphics/Paint;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    return-void

    :array_74
    .array-data 4
        0x0
        0x3e800000    # 0.25f
    .end array-data
.end method


# virtual methods
.method public draw(Landroid/graphics/Canvas;)V
    .registers 16
    .param p1    # Landroid/graphics/Canvas;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "canvas"
        }
    .end annotation

    .line 1597
    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->getBounds()Landroid/graphics/Rect;

    move-result-object v0

    .line 1599
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    move-result v1

    .line 1600
    iget v2, v0, Landroid/graphics/Rect;->left:I

    int-to-float v2, v2

    iget v0, v0, Landroid/graphics/Rect;->top:I

    int-to-float v0, v0

    invoke-virtual {p1, v2, v0}, Landroid/graphics/Canvas;->translate(FF)V

    .line 1602
    iget v0, p0, Lcom/hozonauto/widget/SwitchButton$CLoadingDrawable;->mRadius:F

    iget v2, p0, Lcom/hozonauto/widget/SwitchButton$CLoadingDrawable;->mStrokeWidth:I

    int-to-float v2, v2

    sub-float v2, v0, v2

    iget-object v3, p0, Lcom/hozonauto/widget/SwitchButton$CLoadingDrawable;->mCirclePaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v0, v2, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 1604
    iget v0, p0, Lcom/hozonauto/widget/SwitchButton$CLoadingDrawable;->mStrokeWidth:I

    .line 1606
    invoke-virtual {p0}, Lcom/hozonauto/widget/SwitchButton$CLoadingDrawable;->getIntrinsicWidth()I

    move-result v2

    iget v3, p0, Lcom/hozonauto/widget/SwitchButton$CLoadingDrawable;->mStrokeWidth:I

    sub-int/2addr v2, v3

    .line 1607
    invoke-virtual {p0}, Lcom/hozonauto/widget/SwitchButton$CLoadingDrawable;->getIntrinsicHeight()I

    move-result v3

    iget v4, p0, Lcom/hozonauto/widget/SwitchButton$CLoadingDrawable;->mStrokeWidth:I

    sub-int/2addr v3, v4

    int-to-float v6, v0

    int-to-float v7, v0

    int-to-float v8, v2

    int-to-float v9, v3

    add-int/lit8 v0, v4, 0x2

    int-to-float v10, v0

    rsub-int/lit8 v0, v4, 0x5a

    add-int/lit8 v0, v0, -0x2

    int-to-float v11, v0

    .line 1608
    iget-object v13, p0, Lcom/hozonauto/widget/SwitchButton$CLoadingDrawable;->mArcPaint:Landroid/graphics/Paint;

    const/4 v12, 0x0

    move-object v5, p1

    invoke-virtual/range {v5 .. v13}, Landroid/graphics/Canvas;->drawArc(FFFFFFZLandroid/graphics/Paint;)V

    .line 1610
    invoke-virtual {p1, v1}, Landroid/graphics/Canvas;->restoreToCount(I)V

    return-void
.end method

.method public getIntrinsicHeight()I
    .registers 3

    .line 1636
    iget v0, p0, Lcom/hozonauto/widget/SwitchButton$CLoadingDrawable;->mRadius:F

    const/high16 v1, 0x40000000    # 2.0f

    mul-float/2addr v0, v1

    float-to-int v0, v0

    return v0
.end method

.method public getIntrinsicWidth()I
    .registers 3

    .line 1631
    iget v0, p0, Lcom/hozonauto/widget/SwitchButton$CLoadingDrawable;->mRadius:F

    const/high16 v1, 0x40000000    # 2.0f

    mul-float/2addr v0, v1

    float-to-int v0, v0

    return v0
.end method

.method public getOpacity()I
    .registers 2

    const/4 v0, -0x3

    return v0
.end method

.method public setAlpha(I)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "alpha"
        }
    .end annotation

    return-void
.end method

.method public setColorFilter(Landroid/graphics/ColorFilter;)V
    .registers 2
    .param p1    # Landroid/graphics/ColorFilter;
        .annotation build Landroidx/annotation/Nullable;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "colorFilter"
        }
    .end annotation

    return-void
.end method
