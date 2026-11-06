.class public Lcom/hozon/widget/CircleProgressBar;
.super Landroid/widget/ProgressBar;
.source "CircleProgressBar.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/hozon/widget/CircleProgressBar$ProgressMode;
    }
.end annotation


# instance fields
.field private mIconBitmap:Landroid/graphics/Bitmap;

.field private final mIconSize:I

.field private mInnerRadio:F

.field private mProgress:I

.field private final mProgressBackground:I

.field private final mProgressColor:I

.field private mProgressMode:I

.field private mRectF:Landroid/graphics/RectF;

.field private final mRingWidth:F

.field private mViewCenterX:I

.field private mViewCenterY:I

.field private ringBackground:Landroid/graphics/Paint;

.field private ringProgressPaint:Landroid/graphics/Paint;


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

    .line 82
    invoke-direct {p0, p1}, Landroid/widget/ProgressBar;-><init>(Landroid/content/Context;)V

    .line 40
    invoke-virtual {p0}, Landroid/widget/ProgressBar;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    sget v0, Lcom/hozon/R$dimen;->dp_1:I

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I

    move-result p1

    int-to-float p1, p1

    iput p1, p0, Lcom/hozon/widget/CircleProgressBar;->mRingWidth:F

    const/high16 p1, 0x33000000

    .line 44
    iput p1, p0, Lcom/hozon/widget/CircleProgressBar;->mProgressBackground:I

    const/4 p1, -0x1

    .line 45
    iput p1, p0, Lcom/hozon/widget/CircleProgressBar;->mProgressColor:I

    .line 46
    invoke-virtual {p0}, Landroid/widget/ProgressBar;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    sget v0, Lcom/hozon/R$dimen;->dp_9:I

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I

    move-result p1

    iput p1, p0, Lcom/hozon/widget/CircleProgressBar;->mIconSize:I

    const/4 p1, 0x0

    .line 47
    iput p1, p0, Lcom/hozon/widget/CircleProgressBar;->mProgress:I

    .line 57
    iput p1, p0, Lcom/hozon/widget/CircleProgressBar;->mProgressMode:I

    .line 83
    invoke-direct {p0}, Lcom/hozon/widget/CircleProgressBar;->initPaint()V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0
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

    .line 87
    invoke-direct {p0, p1, p2}, Landroid/widget/ProgressBar;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 40
    invoke-virtual {p0}, Landroid/widget/ProgressBar;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    sget p2, Lcom/hozon/R$dimen;->dp_1:I

    invoke-virtual {p1, p2}, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I

    move-result p1

    int-to-float p1, p1

    iput p1, p0, Lcom/hozon/widget/CircleProgressBar;->mRingWidth:F

    const/high16 p1, 0x33000000

    .line 44
    iput p1, p0, Lcom/hozon/widget/CircleProgressBar;->mProgressBackground:I

    const/4 p1, -0x1

    .line 45
    iput p1, p0, Lcom/hozon/widget/CircleProgressBar;->mProgressColor:I

    .line 46
    invoke-virtual {p0}, Landroid/widget/ProgressBar;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    sget p2, Lcom/hozon/R$dimen;->dp_9:I

    invoke-virtual {p1, p2}, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I

    move-result p1

    iput p1, p0, Lcom/hozon/widget/CircleProgressBar;->mIconSize:I

    const/4 p1, 0x0

    .line 47
    iput p1, p0, Lcom/hozon/widget/CircleProgressBar;->mProgress:I

    .line 57
    iput p1, p0, Lcom/hozon/widget/CircleProgressBar;->mProgressMode:I

    .line 88
    invoke-direct {p0}, Lcom/hozon/widget/CircleProgressBar;->initPaint()V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0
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

    .line 93
    invoke-direct {p0, p1, p2, p3}, Landroid/widget/ProgressBar;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 40
    invoke-virtual {p0}, Landroid/widget/ProgressBar;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    sget p2, Lcom/hozon/R$dimen;->dp_1:I

    invoke-virtual {p1, p2}, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I

    move-result p1

    int-to-float p1, p1

    iput p1, p0, Lcom/hozon/widget/CircleProgressBar;->mRingWidth:F

    const/high16 p1, 0x33000000

    .line 44
    iput p1, p0, Lcom/hozon/widget/CircleProgressBar;->mProgressBackground:I

    const/4 p1, -0x1

    .line 45
    iput p1, p0, Lcom/hozon/widget/CircleProgressBar;->mProgressColor:I

    .line 46
    invoke-virtual {p0}, Landroid/widget/ProgressBar;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    sget p2, Lcom/hozon/R$dimen;->dp_9:I

    invoke-virtual {p1, p2}, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I

    move-result p1

    iput p1, p0, Lcom/hozon/widget/CircleProgressBar;->mIconSize:I

    const/4 p1, 0x0

    .line 47
    iput p1, p0, Lcom/hozon/widget/CircleProgressBar;->mProgress:I

    .line 57
    iput p1, p0, Lcom/hozon/widget/CircleProgressBar;->mProgressMode:I

    .line 94
    invoke-direct {p0}, Lcom/hozon/widget/CircleProgressBar;->initPaint()V

    return-void
.end method

.method private drawColorRing(Landroid/graphics/Canvas;)V
    .locals 6
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "canvas"
        }
    .end annotation

    .line 184
    iget-object v1, p0, Lcom/hozon/widget/CircleProgressBar;->mRectF:Landroid/graphics/RectF;

    invoke-virtual {p0}, Lcom/hozon/widget/CircleProgressBar;->getProgress()I

    move-result v0

    int-to-double v2, v0

    const-wide v4, 0x400ccccccccccccdL    # 3.6

    mul-double/2addr v2, v4

    double-to-float v3, v2

    iget-object v5, p0, Lcom/hozon/widget/CircleProgressBar;->ringProgressPaint:Landroid/graphics/Paint;

    const/high16 v2, -0x3d4c0000    # -90.0f

    const/4 v4, 0x0

    move-object v0, p1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawArc(Landroid/graphics/RectF;FFZLandroid/graphics/Paint;)V

    .line 185
    iget-object p1, p0, Lcom/hozon/widget/CircleProgressBar;->ringProgressPaint:Landroid/graphics/Paint;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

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

    .line 177
    iget-object v1, p0, Lcom/hozon/widget/CircleProgressBar;->mRectF:Landroid/graphics/RectF;

    iget-object v5, p0, Lcom/hozon/widget/CircleProgressBar;->ringBackground:Landroid/graphics/Paint;

    const/high16 v2, 0x43b40000    # 360.0f

    const/high16 v3, 0x43b40000    # 360.0f

    const/4 v4, 0x0

    move-object v0, p1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawArc(Landroid/graphics/RectF;FFZLandroid/graphics/Paint;)V

    return-void
.end method

.method private initPaint()V
    .locals 3

    .line 98
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    .line 99
    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 100
    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 101
    iget v1, p0, Lcom/hozon/widget/CircleProgressBar;->mRingWidth:F

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 102
    new-instance v1, Landroid/graphics/Paint;

    invoke-direct {v1, v0}, Landroid/graphics/Paint;-><init>(Landroid/graphics/Paint;)V

    iput-object v1, p0, Lcom/hozon/widget/CircleProgressBar;->ringBackground:Landroid/graphics/Paint;

    const/high16 v2, 0x33000000

    .line 103
    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 104
    new-instance v1, Landroid/graphics/Paint;

    invoke-direct {v1, v0}, Landroid/graphics/Paint;-><init>(Landroid/graphics/Paint;)V

    iput-object v1, p0, Lcom/hozon/widget/CircleProgressBar;->ringProgressPaint:Landroid/graphics/Paint;

    const/4 v0, -0x1

    .line 105
    invoke-virtual {v1, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 106
    sget v0, Lcom/hozon/R$drawable;->ic_progress_install:I

    invoke-virtual {p0, v0}, Lcom/hozon/widget/CircleProgressBar;->setIconDrawable(I)V

    .line 107
    invoke-virtual {p0}, Landroid/widget/ProgressBar;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v1, Lcom/hozon/R$drawable;->ic_round_progress:I

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-virtual {p0, v0}, Landroid/widget/ProgressBar;->setIndeterminateDrawable(Landroid/graphics/drawable/Drawable;)V

    return-void
.end method


# virtual methods
.method public getProgress()I
    .locals 1

    .line 197
    iget v0, p0, Lcom/hozon/widget/CircleProgressBar;->mProgress:I

    return v0
.end method

.method public getProgressMode()I
    .locals 1

    .line 170
    iget v0, p0, Lcom/hozon/widget/CircleProgressBar;->mProgressMode:I

    return v0
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 5
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "canvas"
        }
    .end annotation

    .line 123
    iget v0, p0, Lcom/hozon/widget/CircleProgressBar;->mProgressMode:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_0

    .line 124
    invoke-super {p0, p1}, Landroid/widget/ProgressBar;->onDraw(Landroid/graphics/Canvas;)V

    goto :goto_0

    .line 126
    :cond_0
    invoke-direct {p0, p1}, Lcom/hozon/widget/CircleProgressBar;->drawNormalRing(Landroid/graphics/Canvas;)V

    .line 127
    invoke-direct {p0, p1}, Lcom/hozon/widget/CircleProgressBar;->drawColorRing(Landroid/graphics/Canvas;)V

    .line 128
    iget-object v0, p0, Lcom/hozon/widget/CircleProgressBar;->ringBackground:Landroid/graphics/Paint;

    const/4 v2, -0x1

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 130
    iget-object v0, p0, Lcom/hozon/widget/CircleProgressBar;->mIconBitmap:Landroid/graphics/Bitmap;

    iget v2, p0, Lcom/hozon/widget/CircleProgressBar;->mViewCenterX:I

    iget v3, p0, Lcom/hozon/widget/CircleProgressBar;->mIconSize:I

    div-int/lit8 v4, v3, 0x2

    sub-int/2addr v2, v4

    int-to-float v2, v2

    iget v4, p0, Lcom/hozon/widget/CircleProgressBar;->mViewCenterY:I

    div-int/2addr v3, v1

    sub-int/2addr v4, v3

    int-to-float v1, v4

    iget-object v3, p0, Lcom/hozon/widget/CircleProgressBar;->ringBackground:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v2, v1, v3}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    .line 131
    iget-object p1, p0, Lcom/hozon/widget/CircleProgressBar;->ringBackground:Landroid/graphics/Paint;

    const/high16 v0, 0x33000000

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setColor(I)V

    :goto_0
    return-void
.end method

.method protected onLayout(ZIIII)V
    .locals 4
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

    .line 113
    invoke-super/range {p0 .. p5}, Landroid/widget/ProgressBar;->onLayout(ZIIII)V

    .line 114
    invoke-virtual {p0}, Landroid/widget/ProgressBar;->getMeasuredWidth()I

    move-result p1

    int-to-float p1, p1

    iget p2, p0, Lcom/hozon/widget/CircleProgressBar;->mRingWidth:F

    const/high16 p3, 0x40000000    # 2.0f

    mul-float p4, p2, p3

    sub-float/2addr p1, p4

    div-float/2addr p1, p3

    iput p1, p0, Lcom/hozon/widget/CircleProgressBar;->mInnerRadio:F

    add-float/2addr p1, p2

    float-to-int p1, p1

    .line 115
    iput p1, p0, Lcom/hozon/widget/CircleProgressBar;->mViewCenterX:I

    iput p1, p0, Lcom/hozon/widget/CircleProgressBar;->mViewCenterY:I

    .line 116
    new-instance p1, Landroid/graphics/RectF;

    iget p2, p0, Lcom/hozon/widget/CircleProgressBar;->mRingWidth:F

    div-float p4, p2, p3

    iget p5, p0, Lcom/hozon/widget/CircleProgressBar;->mViewCenterY:I

    int-to-float v0, p5

    iget v1, p0, Lcom/hozon/widget/CircleProgressBar;->mInnerRadio:F

    sub-float/2addr v0, v1

    div-float v2, p2, p3

    sub-float/2addr v0, v2

    iget v2, p0, Lcom/hozon/widget/CircleProgressBar;->mViewCenterX:I

    int-to-float v2, v2

    add-float/2addr v2, v1

    div-float v3, p2, p3

    add-float/2addr v2, v3

    int-to-float p5, p5

    add-float/2addr p5, v1

    div-float/2addr p2, p3

    add-float/2addr p5, p2

    invoke-direct {p1, p4, v0, v2, p5}, Landroid/graphics/RectF;-><init>(FFFF)V

    iput-object p1, p0, Lcom/hozon/widget/CircleProgressBar;->mRectF:Landroid/graphics/RectF;

    return-void
.end method

.method public setIconDrawable(I)V
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "res"
        }
    .end annotation

    .line 141
    invoke-virtual {p0}, Landroid/widget/ProgressBar;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, p1, v1}, Landroid/content/res/Resources;->getDrawable(ILandroid/content/res/Resources$Theme;)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    .line 142
    instance-of v1, v0, Landroid/graphics/drawable/VectorDrawable;

    if-eqz v1, :cond_0

    .line 143
    iget p1, p0, Lcom/hozon/widget/CircleProgressBar;->mIconSize:I

    sget-object v1, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {p1, p1, v1}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object p1

    iput-object p1, p0, Lcom/hozon/widget/CircleProgressBar;->mIconBitmap:Landroid/graphics/Bitmap;

    .line 144
    new-instance p1, Landroid/graphics/Canvas;

    iget-object v1, p0, Lcom/hozon/widget/CircleProgressBar;->mIconBitmap:Landroid/graphics/Bitmap;

    invoke-direct {p1, v1}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 145
    iget v1, p0, Lcom/hozon/widget/CircleProgressBar;->mIconSize:I

    const/4 v2, 0x0

    invoke-virtual {v0, v2, v2, v1, v1}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    .line 146
    invoke-virtual {v0, p1}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    goto :goto_0

    .line 149
    :cond_0
    invoke-virtual {p0}, Landroid/widget/ProgressBar;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-static {v0, p1}, Landroid/graphics/BitmapFactory;->decodeResource(Landroid/content/res/Resources;I)Landroid/graphics/Bitmap;

    move-result-object p1

    iget v0, p0, Lcom/hozon/widget/CircleProgressBar;->mIconSize:I

    const/4 v1, 0x1

    .line 148
    invoke-static {p1, v0, v0, v1}, Landroid/graphics/Bitmap;->createScaledBitmap(Landroid/graphics/Bitmap;IIZ)Landroid/graphics/Bitmap;

    move-result-object p1

    iput-object p1, p0, Lcom/hozon/widget/CircleProgressBar;->mIconBitmap:Landroid/graphics/Bitmap;

    .line 152
    :goto_0
    invoke-virtual {p0}, Landroid/widget/ProgressBar;->invalidate()V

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

    .line 191
    iput p1, p0, Lcom/hozon/widget/CircleProgressBar;->mProgress:I

    .line 192
    invoke-super {p0, p1}, Landroid/widget/ProgressBar;->setProgress(I)V

    return-void
.end method

.method public setProgressMode(I)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "mProgressMode"
        }
    .end annotation

    .line 159
    iput p1, p0, Lcom/hozon/widget/CircleProgressBar;->mProgressMode:I

    if-nez p1, :cond_0

    .line 161
    sget p1, Lcom/hozon/R$drawable;->ic_progress_install:I

    invoke-virtual {p0, p1}, Lcom/hozon/widget/CircleProgressBar;->setIconDrawable(I)V

    goto :goto_0

    :cond_0
    const/4 v0, 0x1

    if-ne p1, v0, :cond_1

    .line 163
    sget p1, Lcom/hozon/R$drawable;->ic_progress_pasue:I

    invoke-virtual {p0, p1}, Lcom/hozon/widget/CircleProgressBar;->setIconDrawable(I)V

    .line 165
    :cond_1
    :goto_0
    invoke-virtual {p0}, Landroid/widget/ProgressBar;->invalidate()V

    return-void
.end method
