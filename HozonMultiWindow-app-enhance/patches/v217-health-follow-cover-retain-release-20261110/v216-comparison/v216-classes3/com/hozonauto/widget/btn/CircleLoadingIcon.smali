.class public Lcom/hozonauto/widget/btn/CircleLoadingIcon;
.super Landroid/view/View;
.source "CircleLoadingIcon.java"


# annotations
.annotation runtime Ljava/lang/Deprecated;
.end annotation


# instance fields
.field private gradientColors:[I

.field private mArcPaint:Landroid/graphics/Paint;

.field private mBackCirclColor:I

.field private mCirclePaint:Landroid/graphics/Paint;

.field private mEndColor:I

.field private mStartColor:I

.field private mStrokeWidth:I


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "context"
        }
    .end annotation

    const/4 v0, 0x0

    .line 36
    invoke-direct {p0, p1, v0}, Lcom/hozonauto/widget/btn/CircleLoadingIcon;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 4
    .param p2    # Landroid/util/AttributeSet;
        .annotation build Landroidx/annotation/Nullable;
        .end annotation
    .end param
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

    .line 40
    invoke-direct {p0, p1, p2, v0}, Lcom/hozonauto/widget/btn/CircleLoadingIcon;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .registers 6
    .param p2    # Landroid/util/AttributeSet;
        .annotation build Landroidx/annotation/Nullable;
        .end annotation
    .end param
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

    .line 44
    invoke-direct {p0, p1, p2, p3}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 46
    sget-object p3, Lcom/hozon/R$styleable;->CircleRingStyle:[I

    invoke-virtual {p1, p2, p3}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object p1

    .line 47
    sget p2, Lcom/hozon/R$styleable;->CircleRingStyle_hz_arcStrokeWidth:I

    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object p3

    sget v0, Lcom/hozon/R$dimen;->px_1:I

    invoke-virtual {p3, v0}, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I

    move-result p3

    invoke-virtual {p1, p2, p3}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result p2

    iput p2, p0, Lcom/hozonauto/widget/btn/CircleLoadingIcon;->mStrokeWidth:I

    .line 48
    sget p2, Lcom/hozon/R$styleable;->CircleRingStyle_hz_arcGradientStartColor:I

    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object p3

    sget v0, Lcom/hozon/R$color;->arc_gradient_start_color:I

    const/4 v1, 0x0

    invoke-virtual {p3, v0, v1}, Landroid/content/res/Resources;->getColor(ILandroid/content/res/Resources$Theme;)I

    move-result p3

    invoke-virtual {p1, p2, p3}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result p2

    iput p2, p0, Lcom/hozonauto/widget/btn/CircleLoadingIcon;->mStartColor:I

    .line 49
    sget p2, Lcom/hozon/R$styleable;->CircleRingStyle_hz_arcGradientEndColor:I

    const p3, -0xffff01

    invoke-virtual {p1, p2, p3}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result p2

    iput p2, p0, Lcom/hozonauto/widget/btn/CircleLoadingIcon;->mEndColor:I

    .line 50
    sget p2, Lcom/hozon/R$styleable;->CircleRingStyle_hz_backCircleColor:I

    invoke-virtual {p1, p2, p3}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result p1

    iput p1, p0, Lcom/hozonauto/widget/btn/CircleLoadingIcon;->mBackCirclColor:I

    .line 51
    invoke-virtual {p0}, Lcom/hozonauto/widget/btn/CircleLoadingIcon;->initPaint()V

    return-void
.end method


# virtual methods
.method public initPaint()V
    .registers 4

    const/4 v0, 0x2

    new-array v0, v0, [I

    .line 95
    iget v1, p0, Lcom/hozonauto/widget/btn/CircleLoadingIcon;->mStartColor:I

    const/4 v2, 0x0

    aput v1, v0, v2

    iget v1, p0, Lcom/hozonauto/widget/btn/CircleLoadingIcon;->mEndColor:I

    const/4 v2, 0x1

    aput v1, v0, v2

    iput-object v0, p0, Lcom/hozonauto/widget/btn/CircleLoadingIcon;->gradientColors:[I

    .line 96
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    iput-object v0, p0, Lcom/hozonauto/widget/btn/CircleLoadingIcon;->mCirclePaint:Landroid/graphics/Paint;

    .line 97
    iget v1, p0, Lcom/hozonauto/widget/btn/CircleLoadingIcon;->mBackCirclColor:I

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 98
    iget-object v0, p0, Lcom/hozonauto/widget/btn/CircleLoadingIcon;->mCirclePaint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 99
    iget-object v0, p0, Lcom/hozonauto/widget/btn/CircleLoadingIcon;->mCirclePaint:Landroid/graphics/Paint;

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setDither(Z)V

    .line 100
    iget-object v0, p0, Lcom/hozonauto/widget/btn/CircleLoadingIcon;->mCirclePaint:Landroid/graphics/Paint;

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 101
    iget-object v0, p0, Lcom/hozonauto/widget/btn/CircleLoadingIcon;->mCirclePaint:Landroid/graphics/Paint;

    iget v1, p0, Lcom/hozonauto/widget/btn/CircleLoadingIcon;->mStrokeWidth:I

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 102
    iget-object v0, p0, Lcom/hozonauto/widget/btn/CircleLoadingIcon;->mCirclePaint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 104
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    iput-object v0, p0, Lcom/hozonauto/widget/btn/CircleLoadingIcon;->mArcPaint:Landroid/graphics/Paint;

    .line 105
    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 106
    iget-object v0, p0, Lcom/hozonauto/widget/btn/CircleLoadingIcon;->mArcPaint:Landroid/graphics/Paint;

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setDither(Z)V

    .line 107
    iget-object v0, p0, Lcom/hozonauto/widget/btn/CircleLoadingIcon;->mArcPaint:Landroid/graphics/Paint;

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 108
    iget-object v0, p0, Lcom/hozonauto/widget/btn/CircleLoadingIcon;->mArcPaint:Landroid/graphics/Paint;

    iget v1, p0, Lcom/hozonauto/widget/btn/CircleLoadingIcon;->mStrokeWidth:I

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 109
    iget-object v0, p0, Lcom/hozonauto/widget/btn/CircleLoadingIcon;->mArcPaint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .registers 15
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "canvas"
        }
    .end annotation

    .line 128
    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result v0

    .line 129
    invoke-virtual {p0}, Landroid/view/View;->getHeight()I

    move-result v1

    .line 130
    div-int/lit8 v2, v0, 0x2

    int-to-float v3, v2

    div-int/lit8 v4, v1, 0x2

    int-to-float v4, v4

    iget v5, p0, Lcom/hozonauto/widget/btn/CircleLoadingIcon;->mStrokeWidth:I

    sub-int/2addr v2, v5

    int-to-float v2, v2

    iget-object v5, p0, Lcom/hozonauto/widget/btn/CircleLoadingIcon;->mCirclePaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v3, v4, v2, v5}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    const/4 v2, 0x2

    new-array v3, v2, [F

    .line 131
    fill-array-data v3, :array_4c

    .line 132
    new-instance v4, Landroid/graphics/SweepGradient;

    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result v5

    div-int/2addr v5, v2

    int-to-float v5, v5

    invoke-virtual {p0}, Landroid/view/View;->getHeight()I

    move-result v6

    div-int/2addr v6, v2

    int-to-float v6, v6

    iget-object v7, p0, Lcom/hozonauto/widget/btn/CircleLoadingIcon;->gradientColors:[I

    invoke-direct {v4, v5, v6, v7, v3}, Landroid/graphics/SweepGradient;-><init>(FF[I[F)V

    .line 133
    iget-object v3, p0, Lcom/hozonauto/widget/btn/CircleLoadingIcon;->mArcPaint:Landroid/graphics/Paint;

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 135
    iget v3, p0, Lcom/hozonauto/widget/btn/CircleLoadingIcon;->mStrokeWidth:I

    sub-int/2addr v0, v3

    sub-int/2addr v1, v3

    int-to-float v5, v3

    int-to-float v6, v3

    int-to-float v7, v0

    int-to-float v8, v1

    add-int/lit8 v0, v3, 0x2

    int-to-float v9, v0

    rsub-int/lit8 v0, v3, 0x5a

    sub-int/2addr v0, v2

    int-to-float v10, v0

    .line 139
    iget-object v12, p0, Lcom/hozonauto/widget/btn/CircleLoadingIcon;->mArcPaint:Landroid/graphics/Paint;

    const/4 v11, 0x0

    move-object v4, p1

    invoke-virtual/range {v4 .. v12}, Landroid/graphics/Canvas;->drawArc(FFFFFFZLandroid/graphics/Paint;)V

    return-void

    :array_4c
    .array-data 4
        0x0
        0x3e800000    # 0.25f
    .end array-data
.end method

.method public setBackCirclColor(I)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "mBackCirclColor"
        }
    .end annotation

    .line 79
    iput p1, p0, Lcom/hozonauto/widget/btn/CircleLoadingIcon;->mBackCirclColor:I

    return-void
.end method

.method public setEndColor(I)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "mEndColor"
        }
    .end annotation

    .line 71
    iput p1, p0, Lcom/hozonauto/widget/btn/CircleLoadingIcon;->mEndColor:I

    return-void
.end method

.method public setStartColor(I)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "mStartColor"
        }
    .end annotation

    .line 63
    iput p1, p0, Lcom/hozonauto/widget/btn/CircleLoadingIcon;->mStartColor:I

    return-void
.end method

.method public setStrokeWidth(I)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "mStrokeWidth"
        }
    .end annotation

    .line 55
    iput p1, p0, Lcom/hozonauto/widget/btn/CircleLoadingIcon;->mStrokeWidth:I

    return-void
.end method
