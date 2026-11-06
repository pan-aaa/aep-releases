.class public Lcom/hozon/widget/CircularProgressView;
.super Landroid/widget/ProgressBar;
.source "CircularProgressView.java"


# instance fields
.field private mInnerRadio:F

.field private mPaint:Landroid/graphics/Paint;

.field private mProgressBackground:I

.field private mProgressColor:I

.field private mRectF:Landroid/graphics/RectF;

.field private mRingWidth:F

.field private mViewCenterX:I

.field private mViewCenterY:I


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

    .line 46
    invoke-direct {p0, p1, v0}, Lcom/hozon/widget/CircularProgressView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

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

    .line 50
    invoke-direct {p0, p1, p2, v0}, Lcom/hozon/widget/CircularProgressView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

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

    .line 55
    invoke-direct {p0, p1, p2, p3, v0}, Lcom/hozon/widget/CircularProgressView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V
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
            "attrs",
            "defStyleAttr",
            "defStyleRes"
        }
    .end annotation

    .line 60
    invoke-direct {p0, p1, p2, p3, p4}, Landroid/widget/ProgressBar;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V

    .line 61
    sget-object p3, Lcom/hozon/R$styleable;->CircularProgressView:[I

    invoke-virtual {p1, p2, p3}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object p2

    .line 62
    sget p3, Lcom/hozon/R$styleable;->CircularProgressView_circle_thickness:I

    .line 63
    invoke-virtual {p0}, Landroid/widget/ProgressBar;->getResources()Landroid/content/res/Resources;

    move-result-object p4

    sget v0, Lcom/hozon/R$dimen;->circular_thickness:I

    invoke-virtual {p4, v0}, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I

    move-result p4

    int-to-float p4, p4

    .line 62
    invoke-virtual {p2, p3, p4}, Landroid/content/res/TypedArray;->getDimension(IF)F

    move-result p3

    iput p3, p0, Lcom/hozon/widget/CircularProgressView;->mRingWidth:F

    .line 64
    sget p3, Lcom/hozon/R$styleable;->CircularProgressView_circle_background_color:I

    .line 65
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    sget p4, Lcom/hozon/R$color;->text_color_gray_10:I

    const/4 v0, 0x0

    invoke-virtual {p1, p4, v0}, Landroid/content/res/Resources;->getColor(ILandroid/content/res/Resources$Theme;)I

    move-result p1

    .line 64
    invoke-virtual {p2, p3, p1}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result p1

    iput p1, p0, Lcom/hozon/widget/CircularProgressView;->mProgressBackground:I

    .line 66
    invoke-virtual {p2}, Landroid/content/res/TypedArray;->recycle()V

    .line 67
    new-instance p1, Landroid/graphics/Paint;

    const/4 p2, 0x1

    invoke-direct {p1, p2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lcom/hozon/widget/CircularProgressView;->mPaint:Landroid/graphics/Paint;

    .line 68
    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    const/4 p1, 0x0

    .line 69
    invoke-virtual {p0, p1}, Landroid/widget/ProgressBar;->setWillNotDraw(Z)V

    .line 70
    invoke-virtual {p0}, Landroid/widget/ProgressBar;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    sget p2, Lcom/hozon/R$color;->color_success:I

    invoke-virtual {p1, p2, v0}, Landroid/content/res/Resources;->getColor(ILandroid/content/res/Resources$Theme;)I

    move-result p1

    iput p1, p0, Lcom/hozon/widget/CircularProgressView;->mProgressColor:I

    return-void
.end method

.method private drawColorRing(Landroid/graphics/Canvas;)V
    .locals 7
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "canvas"
        }
    .end annotation

    .line 111
    new-instance v6, Landroid/graphics/Paint;

    iget-object v0, p0, Lcom/hozon/widget/CircularProgressView;->mPaint:Landroid/graphics/Paint;

    invoke-direct {v6, v0}, Landroid/graphics/Paint;-><init>(Landroid/graphics/Paint;)V

    .line 112
    sget-object v0, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v6, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 113
    iget v0, p0, Lcom/hozon/widget/CircularProgressView;->mRingWidth:F

    invoke-virtual {v6, v0}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 114
    iget v0, p0, Lcom/hozon/widget/CircularProgressView;->mProgressColor:I

    invoke-virtual {v6, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 116
    iget v0, p0, Lcom/hozon/widget/CircularProgressView;->mViewCenterX:I

    int-to-float v0, v0

    iget v1, p0, Lcom/hozon/widget/CircularProgressView;->mViewCenterY:I

    int-to-float v1, v1

    const/high16 v2, -0x3d4c0000    # -90.0f

    invoke-virtual {p1, v2, v0, v1}, Landroid/graphics/Canvas;->rotate(FFF)V

    .line 117
    iget-object v1, p0, Lcom/hozon/widget/CircularProgressView;->mRectF:Landroid/graphics/RectF;

    invoke-virtual {p0}, Landroid/widget/ProgressBar;->getProgress()I

    move-result v0

    int-to-double v2, v0

    const-wide v4, 0x400ccccccccccccdL    # 3.6

    mul-double/2addr v2, v4

    double-to-float v3, v2

    const/high16 v2, 0x43b40000    # 360.0f

    const/4 v4, 0x0

    move-object v0, p1

    move-object v5, v6

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawArc(Landroid/graphics/RectF;FFZLandroid/graphics/Paint;)V

    const/4 p1, 0x0

    .line 118
    invoke-virtual {v6, p1}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    return-void
.end method

.method private drawNormalRing(Landroid/graphics/Canvas;)V
    .locals 6
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "canvas"
        }
    .end annotation

    .line 100
    new-instance v5, Landroid/graphics/Paint;

    iget-object v0, p0, Lcom/hozon/widget/CircularProgressView;->mPaint:Landroid/graphics/Paint;

    invoke-direct {v5, v0}, Landroid/graphics/Paint;-><init>(Landroid/graphics/Paint;)V

    .line 101
    sget-object v0, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v5, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 102
    iget v0, p0, Lcom/hozon/widget/CircularProgressView;->mRingWidth:F

    invoke-virtual {v5, v0}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 103
    iget v0, p0, Lcom/hozon/widget/CircularProgressView;->mProgressBackground:I

    invoke-virtual {v5, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 104
    iget-object v1, p0, Lcom/hozon/widget/CircularProgressView;->mRectF:Landroid/graphics/RectF;

    const/high16 v2, 0x43b40000    # 360.0f

    const/high16 v3, 0x43b40000    # 360.0f

    const/4 v4, 0x0

    move-object v0, p1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawArc(Landroid/graphics/RectF;FFZLandroid/graphics/Paint;)V

    return-void
.end method


# virtual methods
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

    .line 89
    invoke-super {p0, p1}, Landroid/widget/ProgressBar;->onDraw(Landroid/graphics/Canvas;)V

    .line 91
    invoke-direct {p0, p1}, Lcom/hozon/widget/CircularProgressView;->drawNormalRing(Landroid/graphics/Canvas;)V

    .line 93
    invoke-direct {p0, p1}, Lcom/hozon/widget/CircularProgressView;->drawColorRing(Landroid/graphics/Canvas;)V

    return-void
.end method

.method protected onLayout(ZIIII)V
    .locals 3
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "DrawAllocation"
        }
    .end annotation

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
            "left",
            "top",
            "right",
            "bottom"
        }
    .end annotation

    .line 76
    invoke-super/range {p0 .. p5}, Landroid/widget/ProgressBar;->onLayout(ZIIII)V

    .line 77
    invoke-virtual {p0}, Landroid/widget/ProgressBar;->getMeasuredWidth()I

    move-result p1

    div-int/lit8 p1, p1, 0x2

    invoke-virtual {p0}, Landroid/widget/ProgressBar;->getMeasuredHeight()I

    move-result p2

    div-int/lit8 p2, p2, 0x2

    invoke-static {p1, p2}, Ljava/lang/Math;->min(II)I

    move-result p1

    int-to-float p1, p1

    iget p2, p0, Lcom/hozon/widget/CircularProgressView;->mRingWidth:F

    sub-float/2addr p1, p2

    iput p1, p0, Lcom/hozon/widget/CircularProgressView;->mInnerRadio:F

    .line 78
    invoke-virtual {p0}, Landroid/widget/ProgressBar;->getMeasuredWidth()I

    move-result p1

    div-int/lit8 p1, p1, 0x2

    iput p1, p0, Lcom/hozon/widget/CircularProgressView;->mViewCenterX:I

    .line 79
    invoke-virtual {p0}, Landroid/widget/ProgressBar;->getMeasuredHeight()I

    move-result p1

    div-int/lit8 p1, p1, 0x2

    iput p1, p0, Lcom/hozon/widget/CircularProgressView;->mViewCenterY:I

    .line 81
    new-instance p1, Landroid/graphics/RectF;

    iget p2, p0, Lcom/hozon/widget/CircularProgressView;->mRingWidth:F

    iget p3, p0, Lcom/hozon/widget/CircularProgressView;->mViewCenterY:I

    int-to-float p4, p3

    iget p5, p0, Lcom/hozon/widget/CircularProgressView;->mInnerRadio:F

    sub-float/2addr p4, p5

    const/high16 v0, 0x40000000    # 2.0f

    div-float v1, p2, v0

    sub-float/2addr p4, v1

    iget v1, p0, Lcom/hozon/widget/CircularProgressView;->mViewCenterX:I

    int-to-float v1, v1

    add-float/2addr v1, p5

    div-float v2, p2, v0

    add-float/2addr v1, v2

    int-to-float p3, p3

    add-float/2addr p3, p5

    div-float p5, p2, v0

    add-float/2addr p3, p5

    invoke-direct {p1, p2, p4, v1, p3}, Landroid/graphics/RectF;-><init>(FFFF)V

    iput-object p1, p0, Lcom/hozon/widget/CircularProgressView;->mRectF:Landroid/graphics/RectF;

    return-void
.end method

.method public setProgress(I)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "progress"
        }
    .end annotation

    .line 124
    invoke-super {p0, p1}, Landroid/widget/ProgressBar;->setProgress(I)V

    return-void
.end method
