.class public Lcom/hozonauto/adas/view/CircleProgressBar;
.super Landroid/view/View;
.source "CircleProgressBar.java"


# instance fields
.field private center:I

.field private mArcPaint:Landroid/graphics/Paint;

.field private mPaint:Landroid/graphics/Paint;

.field private mRectF:Landroid/graphics/RectF;

.field private max:I

.field private progress:I

.field private radius:F

.field private roundColor:I

.field private roundProgressColor:I

.field private roundWidth:F


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 3

    const/4 v0, 0x0

    .line 30
    invoke-direct {p0, p1, v0}, Lcom/hozonauto/adas/view/CircleProgressBar;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 4
    .param p2    # Landroid/util/AttributeSet;
        .annotation build Landroidx/annotation/Nullable;
        .end annotation
    .end param

    .line 34
    invoke-direct {p0, p1, p2}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 35
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lcom/hozonauto/adas/view/CircleProgressBar;->mRectF:Landroid/graphics/RectF;

    .line 36
    invoke-direct {p0, p1, p2}, Lcom/hozonauto/adas/view/CircleProgressBar;->initAttrs(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 37
    invoke-direct {p0}, Lcom/hozonauto/adas/view/CircleProgressBar;->initPaint()V

    return-void
.end method

.method private initAttrs(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 4
    .param p2    # Landroid/util/AttributeSet;
        .annotation build Landroidx/annotation/Nullable;
        .end annotation
    .end param

    .line 63
    sget-object v0, Lcom/hozonauto/adas/R$styleable;->CustomProgressBar:[I

    invoke-virtual {p1, p2, v0}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object p1

    .line 64
    sget p2, Lcom/hozonauto/adas/R$styleable;->CustomProgressBar_max:I

    const/16 v0, 0x64

    invoke-virtual {p1, p2, v0}, Landroid/content/res/TypedArray;->getInteger(II)I

    move-result p2

    iput p2, p0, Lcom/hozonauto/adas/view/CircleProgressBar;->max:I

    .line 65
    sget p2, Lcom/hozonauto/adas/R$styleable;->CustomProgressBar_roundColor:I

    const/high16 v0, -0x10000

    invoke-virtual {p1, p2, v0}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result p2

    iput p2, p0, Lcom/hozonauto/adas/view/CircleProgressBar;->roundColor:I

    .line 66
    sget p2, Lcom/hozonauto/adas/R$styleable;->CustomProgressBar_roundProgressColor:I

    const v0, -0xffff01

    invoke-virtual {p1, p2, v0}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result p2

    iput p2, p0, Lcom/hozonauto/adas/view/CircleProgressBar;->roundProgressColor:I

    .line 67
    sget p2, Lcom/hozonauto/adas/R$styleable;->CustomProgressBar_roundWidth:I

    const/high16 v0, 0x41200000    # 10.0f

    invoke-virtual {p1, p2, v0}, Landroid/content/res/TypedArray;->getDimension(IF)F

    move-result p2

    iput p2, p0, Lcom/hozonauto/adas/view/CircleProgressBar;->roundWidth:F

    .line 68
    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    return-void
.end method

.method private initPaint()V
    .registers 4

    .line 42
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    iput-object v0, p0, Lcom/hozonauto/adas/view/CircleProgressBar;->mPaint:Landroid/graphics/Paint;

    .line 44
    iget v1, p0, Lcom/hozonauto/adas/view/CircleProgressBar;->roundColor:I

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 45
    iget-object v0, p0, Lcom/hozonauto/adas/view/CircleProgressBar;->mPaint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 47
    iget-object v0, p0, Lcom/hozonauto/adas/view/CircleProgressBar;->mPaint:Landroid/graphics/Paint;

    iget v1, p0, Lcom/hozonauto/adas/view/CircleProgressBar;->roundWidth:F

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 49
    iget-object v0, p0, Lcom/hozonauto/adas/view/CircleProgressBar;->mPaint:Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 52
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    iput-object v0, p0, Lcom/hozonauto/adas/view/CircleProgressBar;->mArcPaint:Landroid/graphics/Paint;

    .line 53
    iget v2, p0, Lcom/hozonauto/adas/view/CircleProgressBar;->roundProgressColor:I

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 54
    iget-object v0, p0, Lcom/hozonauto/adas/view/CircleProgressBar;->mArcPaint:Landroid/graphics/Paint;

    iget v2, p0, Lcom/hozonauto/adas/view/CircleProgressBar;->roundWidth:F

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 55
    iget-object v0, p0, Lcom/hozonauto/adas/view/CircleProgressBar;->mArcPaint:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 57
    iget-object v0, p0, Lcom/hozonauto/adas/view/CircleProgressBar;->mArcPaint:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Cap;->SQUARE:Landroid/graphics/Paint$Cap;

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 58
    iget-object v0, p0, Lcom/hozonauto/adas/view/CircleProgressBar;->mArcPaint:Landroid/graphics/Paint;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .registers 12

    .line 86
    invoke-super {p0, p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    .line 88
    iget v0, p0, Lcom/hozonauto/adas/view/CircleProgressBar;->center:I

    int-to-float v1, v0

    int-to-float v0, v0

    iget v2, p0, Lcom/hozonauto/adas/view/CircleProgressBar;->radius:F

    iget-object v3, p0, Lcom/hozonauto/adas/view/CircleProgressBar;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v0, v2, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 90
    iget-object v5, p0, Lcom/hozonauto/adas/view/CircleProgressBar;->mRectF:Landroid/graphics/RectF;

    iget v0, p0, Lcom/hozonauto/adas/view/CircleProgressBar;->progress:I

    mul-int/lit16 v0, v0, 0x168

    iget v1, p0, Lcom/hozonauto/adas/view/CircleProgressBar;->max:I

    div-int/2addr v0, v1

    int-to-float v7, v0

    iget-object v9, p0, Lcom/hozonauto/adas/view/CircleProgressBar;->mArcPaint:Landroid/graphics/Paint;

    const/4 v6, 0x0

    const/4 v8, 0x0

    move-object v4, p1

    invoke-virtual/range {v4 .. v9}, Landroid/graphics/Canvas;->drawArc(Landroid/graphics/RectF;FFZLandroid/graphics/Paint;)V

    return-void
.end method

.method protected onSizeChanged(IIII)V
    .registers 5

    .line 73
    invoke-super {p0, p1, p2, p3, p4}, Landroid/view/View;->onSizeChanged(IIII)V

    .line 74
    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result p1

    div-int/lit8 p1, p1, 0x2

    iput p1, p0, Lcom/hozonauto/adas/view/CircleProgressBar;->center:I

    int-to-float p2, p1

    .line 76
    iget p3, p0, Lcom/hozonauto/adas/view/CircleProgressBar;->roundWidth:F

    const/high16 p4, 0x40000000    # 2.0f

    div-float/2addr p3, p4

    sub-float/2addr p2, p3

    iput p2, p0, Lcom/hozonauto/adas/view/CircleProgressBar;->radius:F

    .line 78
    iget-object p3, p0, Lcom/hozonauto/adas/view/CircleProgressBar;->mRectF:Landroid/graphics/RectF;

    int-to-float p4, p1

    sub-float/2addr p4, p2

    iput p4, p3, Landroid/graphics/RectF;->left:F

    int-to-float p4, p1

    sub-float/2addr p4, p2

    .line 79
    iput p4, p3, Landroid/graphics/RectF;->top:F

    int-to-float p4, p1

    add-float/2addr p4, p2

    .line 80
    iput p4, p3, Landroid/graphics/RectF;->right:F

    int-to-float p1, p1

    add-float/2addr p1, p2

    .line 81
    iput p1, p3, Landroid/graphics/RectF;->bottom:F

    return-void
.end method

.method public setProgress(I)V
    .registers 3

    .line 94
    iget v0, p0, Lcom/hozonauto/adas/view/CircleProgressBar;->max:I

    if-le p1, v0, :cond_5

    move p1, v0

    .line 97
    :cond_5
    iput p1, p0, Lcom/hozonauto/adas/view/CircleProgressBar;->progress:I

    .line 98
    invoke-virtual {p0}, Landroid/view/View;->postInvalidate()V

    return-void
.end method
