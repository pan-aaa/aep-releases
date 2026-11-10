.class public Lcom/hozonauto/widget/CircleProgressView;
.super Landroid/view/View;
.source "CircleProgressView.java"


# instance fields
.field private failBitmap:Landroid/graphics/Bitmap;

.field private failColor:I

.field private isDownFail:Z

.field private mArcPaint:Landroid/graphics/Paint;

.field private mBitmapPaint:Landroid/graphics/Paint;

.field private mCenterPoint:Landroid/graphics/Point;

.field private mContentDescription:Ljava/lang/String;

.field private mContext:Landroid/content/Context;

.field private mMaxProgress:F

.field private mPaint:Landroid/graphics/Paint;

.field private mProgress:F

.field private mRectF:Landroid/graphics/RectF;

.field private normalColor:I

.field private valueAnimator:Landroid/animation/ValueAnimator;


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

    .line 48
    invoke-direct {p0, p1, v0}, Lcom/hozonauto/widget/CircleProgressView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 4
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

    .line 52
    invoke-direct {p0, p1, p2}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/4 v0, 0x0

    .line 40
    iput-boolean v0, p0, Lcom/hozonauto/widget/CircleProgressView;->isDownFail:Z

    const-string v0, ""

    .line 45
    iput-object v0, p0, Lcom/hozonauto/widget/CircleProgressView;->mContentDescription:Ljava/lang/String;

    .line 53
    invoke-direct {p0, p1, p2}, Lcom/hozonauto/widget/CircleProgressView;->init(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method private drawArc(Landroid/graphics/Canvas;)V
    .registers 10
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "canvas"
        }
    .end annotation

    .line 166
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    .line 168
    iget-object v1, p0, Lcom/hozonauto/widget/CircleProgressView;->mRectF:Landroid/graphics/RectF;

    iget-object v5, p0, Lcom/hozonauto/widget/CircleProgressView;->mPaint:Landroid/graphics/Paint;

    const/4 v2, 0x0

    const/high16 v3, 0x43b40000    # 360.0f

    const/4 v4, 0x0

    move-object v0, p1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawArc(Landroid/graphics/RectF;FFZLandroid/graphics/Paint;)V

    .line 170
    iget v0, p0, Lcom/hozonauto/widget/CircleProgressView;->mMaxProgress:F

    const/4 v1, 0x0

    cmpl-float v2, v0, v1

    if-nez v2, :cond_17

    goto :goto_1a

    :cond_17
    iget v1, p0, Lcom/hozonauto/widget/CircleProgressView;->mProgress:F

    div-float/2addr v1, v0

    :goto_1a
    const/high16 v0, 0x43b40000    # 360.0f

    mul-float v5, v1, v0

    const/high16 v0, -0x3d4c0000    # -90.0f

    .line 172
    iget-object v1, p0, Lcom/hozonauto/widget/CircleProgressView;->mCenterPoint:Landroid/graphics/Point;

    iget v2, v1, Landroid/graphics/Point;->x:I

    int-to-float v2, v2

    iget v1, v1, Landroid/graphics/Point;->y:I

    int-to-float v1, v1

    invoke-virtual {p1, v0, v2, v1}, Landroid/graphics/Canvas;->rotate(FFF)V

    .line 178
    iget-object v3, p0, Lcom/hozonauto/widget/CircleProgressView;->mRectF:Landroid/graphics/RectF;

    const/4 v4, 0x0

    const/4 v6, 0x0

    iget-object v7, p0, Lcom/hozonauto/widget/CircleProgressView;->mArcPaint:Landroid/graphics/Paint;

    move-object v2, p1

    invoke-virtual/range {v2 .. v7}, Landroid/graphics/Canvas;->drawArc(Landroid/graphics/RectF;FFZLandroid/graphics/Paint;)V

    .line 179
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    return-void
.end method

.method private drawFail(Landroid/graphics/Canvas;)V
    .registers 7
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "canvas"
        }
    .end annotation

    .line 183
    iget-boolean v0, p0, Lcom/hozonauto/widget/CircleProgressView;->isDownFail:Z

    if-eqz v0, :cond_2a

    iget-object v0, p0, Lcom/hozonauto/widget/CircleProgressView;->failBitmap:Landroid/graphics/Bitmap;

    if-nez v0, :cond_9

    goto :goto_2a

    .line 184
    :cond_9
    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result v1

    iget-object v2, p0, Lcom/hozonauto/widget/CircleProgressView;->failBitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    sub-int/2addr v1, v2

    int-to-float v1, v1

    const/high16 v2, 0x40000000    # 2.0f

    div-float/2addr v1, v2

    invoke-virtual {p0}, Landroid/view/View;->getHeight()I

    move-result v3

    iget-object v4, p0, Lcom/hozonauto/widget/CircleProgressView;->failBitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v4}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v4

    sub-int/2addr v3, v4

    int-to-float v3, v3

    div-float/2addr v3, v2

    iget-object v2, p0, Lcom/hozonauto/widget/CircleProgressView;->mBitmapPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1, v3, v2}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    :cond_2a
    :goto_2a
    return-void
.end method

.method private init(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 3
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

    .line 57
    iput-object p1, p0, Lcom/hozonauto/widget/CircleProgressView;->mContext:Landroid/content/Context;

    .line 58
    new-instance p1, Landroid/graphics/RectF;

    invoke-direct {p1}, Landroid/graphics/RectF;-><init>()V

    iput-object p1, p0, Lcom/hozonauto/widget/CircleProgressView;->mRectF:Landroid/graphics/RectF;

    .line 59
    new-instance p1, Landroid/graphics/Point;

    invoke-direct {p1}, Landroid/graphics/Point;-><init>()V

    iput-object p1, p0, Lcom/hozonauto/widget/CircleProgressView;->mCenterPoint:Landroid/graphics/Point;

    .line 60
    invoke-direct {p0}, Lcom/hozonauto/widget/CircleProgressView;->initDefault()V

    .line 61
    invoke-direct {p0, p2}, Lcom/hozonauto/widget/CircleProgressView;->initAttrs(Landroid/util/AttributeSet;)V

    .line 62
    invoke-direct {p0}, Lcom/hozonauto/widget/CircleProgressView;->initPaint()V

    return-void
.end method

.method private initAttrs(Landroid/util/AttributeSet;)V
    .registers 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "attrs"
        }
    .end annotation

    if-nez p1, :cond_3

    return-void

    .line 77
    :cond_3
    iget-object v0, p0, Lcom/hozonauto/widget/CircleProgressView;->mContext:Landroid/content/Context;

    sget-object v1, Lcom/hozon/R$styleable;->CircleProgressView:[I

    invoke-virtual {v0, p1, v1}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object p1

    .line 79
    sget v0, Lcom/hozon/R$styleable;->CircleProgressView_hz_maxProgress:I

    const/high16 v1, 0x42c80000    # 100.0f

    invoke-virtual {p1, v0, v1}, Landroid/content/res/TypedArray;->getFloat(IF)F

    move-result v0

    iput v0, p0, Lcom/hozonauto/widget/CircleProgressView;->mMaxProgress:F

    .line 80
    sget v0, Lcom/hozon/R$styleable;->CircleProgressView_hz_progress:I

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/content/res/TypedArray;->getFloat(IF)F

    move-result v0

    iput v0, p0, Lcom/hozonauto/widget/CircleProgressView;->mProgress:F

    .line 81
    invoke-virtual {p0}, Landroid/view/View;->getContentDescription()Ljava/lang/CharSequence;

    move-result-object v0

    if-eqz v0, :cond_2e

    .line 82
    invoke-virtual {p0}, Landroid/view/View;->getContentDescription()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/widget/CircleProgressView;->mContentDescription:Ljava/lang/String;

    .line 84
    :cond_2e
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/hozonauto/widget/CircleProgressView;->mContentDescription:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "$HozonWidget_CircleProgressView"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Landroid/view/View;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 85
    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    return-void
.end method

.method private initDefault()V
    .registers 3

    const/high16 v0, 0x42c80000    # 100.0f

    .line 66
    iput v0, p0, Lcom/hozonauto/widget/CircleProgressView;->mMaxProgress:F

    const/4 v0, 0x0

    .line 67
    iput v0, p0, Lcom/hozonauto/widget/CircleProgressView;->mProgress:F

    .line 68
    invoke-direct {p0}, Lcom/hozonauto/widget/CircleProgressView;->vectorToBitmap()Landroid/graphics/Bitmap;

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/widget/CircleProgressView;->failBitmap:Landroid/graphics/Bitmap;

    .line 69
    iget-object v0, p0, Lcom/hozonauto/widget/CircleProgressView;->mContext:Landroid/content/Context;

    sget v1, Lcom/hozon/R$color;->progress_normal_start:I

    invoke-static {v0, v1}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v0

    iput v0, p0, Lcom/hozonauto/widget/CircleProgressView;->normalColor:I

    .line 70
    iget-object v0, p0, Lcom/hozonauto/widget/CircleProgressView;->mContext:Landroid/content/Context;

    sget v1, Lcom/hozon/R$color;->circle_pro_fail:I

    invoke-static {v0, v1}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v0

    iput v0, p0, Lcom/hozonauto/widget/CircleProgressView;->failColor:I

    return-void
.end method

.method private initPaint()V
    .registers 6

    .line 90
    iget-object v0, p0, Lcom/hozonauto/widget/CircleProgressView;->mPaint:Landroid/graphics/Paint;

    const/high16 v1, 0x40a00000    # 5.0f

    const/4 v2, 0x1

    if-nez v0, :cond_2b

    .line 91
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    iput-object v0, p0, Lcom/hozonauto/widget/CircleProgressView;->mPaint:Landroid/graphics/Paint;

    .line 92
    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 93
    iget-object v0, p0, Lcom/hozonauto/widget/CircleProgressView;->mPaint:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 94
    iget-object v0, p0, Lcom/hozonauto/widget/CircleProgressView;->mPaint:Landroid/graphics/Paint;

    iget-object v3, p0, Lcom/hozonauto/widget/CircleProgressView;->mContext:Landroid/content/Context;

    invoke-static {v3, v1}, Lcom/hozonauto/widget/utils/LibUtils;->dpToPx(Landroid/content/Context;F)I

    move-result v3

    int-to-float v3, v3

    invoke-virtual {v0, v3}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 95
    iget-object v0, p0, Lcom/hozonauto/widget/CircleProgressView;->mPaint:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Cap;->BUTT:Landroid/graphics/Paint$Cap;

    invoke-virtual {v0, v3}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 97
    :cond_2b
    iget-object v0, p0, Lcom/hozonauto/widget/CircleProgressView;->mPaint:Landroid/graphics/Paint;

    iget-object v3, p0, Lcom/hozonauto/widget/CircleProgressView;->mContext:Landroid/content/Context;

    sget v4, Lcom/hozon/R$color;->progress_bg:I

    invoke-static {v3, v4}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v3

    invoke-virtual {v0, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 99
    iget-object v0, p0, Lcom/hozonauto/widget/CircleProgressView;->mArcPaint:Landroid/graphics/Paint;

    if-nez v0, :cond_60

    .line 100
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    iput-object v0, p0, Lcom/hozonauto/widget/CircleProgressView;->mArcPaint:Landroid/graphics/Paint;

    .line 101
    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 103
    iget-object v0, p0, Lcom/hozonauto/widget/CircleProgressView;->mArcPaint:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 105
    iget-object v0, p0, Lcom/hozonauto/widget/CircleProgressView;->mArcPaint:Landroid/graphics/Paint;

    iget-object v3, p0, Lcom/hozonauto/widget/CircleProgressView;->mContext:Landroid/content/Context;

    invoke-static {v3, v1}, Lcom/hozonauto/widget/utils/LibUtils;->dpToPx(Landroid/content/Context;F)I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 108
    iget-object v0, p0, Lcom/hozonauto/widget/CircleProgressView;->mArcPaint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 111
    :cond_60
    iget-object v0, p0, Lcom/hozonauto/widget/CircleProgressView;->mBitmapPaint:Landroid/graphics/Paint;

    if-nez v0, :cond_78

    .line 112
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    iput-object v0, p0, Lcom/hozonauto/widget/CircleProgressView;->mBitmapPaint:Landroid/graphics/Paint;

    .line 113
    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 114
    iget-object v0, p0, Lcom/hozonauto/widget/CircleProgressView;->mBitmapPaint:Landroid/graphics/Paint;

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setFilterBitmap(Z)V

    .line 115
    iget-object v0, p0, Lcom/hozonauto/widget/CircleProgressView;->mBitmapPaint:Landroid/graphics/Paint;

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setDither(Z)V

    :cond_78
    return-void
.end method

.method private vectorToBitmap()Landroid/graphics/Bitmap;
    .registers 7

    .line 188
    iget-object v0, p0, Lcom/hozonauto/widget/CircleProgressView;->mContext:Landroid/content/Context;

    sget v1, Lcom/hozon/R$drawable;->down_fail_vc:I

    invoke-static {v0, v1}, Landroidx/core/content/ContextCompat;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    if-nez v0, :cond_c

    const/4 v0, 0x0

    return-object v0

    .line 190
    :cond_c
    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I

    move-result v1

    .line 191
    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I

    move-result v2

    sget-object v3, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    .line 190
    invoke-static {v1, v2, v3}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v1

    .line 192
    new-instance v2, Landroid/graphics/Canvas;

    invoke-direct {v2, v1}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 193
    invoke-virtual {v2}, Landroid/graphics/Canvas;->getWidth()I

    move-result v3

    invoke-virtual {v2}, Landroid/graphics/Canvas;->getHeight()I

    move-result v4

    const/4 v5, 0x0

    invoke-virtual {v0, v5, v5, v3, v4}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    .line 194
    invoke-virtual {v0, v2}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    return-object v1
.end method


# virtual methods
.method public getProgress()F
    .registers 2

    .line 226
    iget v0, p0, Lcom/hozonauto/widget/CircleProgressView;->mProgress:F

    return v0
.end method

.method public synthetic lambda$setProgress$0$CircleProgressView(Landroid/animation/ValueAnimator;)V
    .registers 3

    .line 215
    iget-object v0, p0, Lcom/hozonauto/widget/CircleProgressView;->valueAnimator:Landroid/animation/ValueAnimator;

    if-nez v0, :cond_5

    return-void

    .line 216
    :cond_5
    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Float;

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    iput p1, p0, Lcom/hozonauto/widget/CircleProgressView;->mProgress:F

    .line 217
    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    return-void
.end method

.method public onConfigurationChanged(Landroid/content/res/Configuration;)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "newConfig"
        }
    .end annotation

    .line 121
    invoke-super {p0, p1}, Landroid/view/View;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    .line 122
    iget-object p1, p0, Lcom/hozonauto/widget/CircleProgressView;->mContext:Landroid/content/Context;

    sget v0, Lcom/hozon/R$color;->progress_normal_start:I

    invoke-static {p1, v0}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result p1

    iput p1, p0, Lcom/hozonauto/widget/CircleProgressView;->normalColor:I

    .line 123
    iget-object p1, p0, Lcom/hozonauto/widget/CircleProgressView;->mContext:Landroid/content/Context;

    sget v0, Lcom/hozon/R$color;->circle_pro_fail:I

    invoke-static {p1, v0}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result p1

    iput p1, p0, Lcom/hozonauto/widget/CircleProgressView;->failColor:I

    .line 124
    invoke-direct {p0}, Lcom/hozonauto/widget/CircleProgressView;->initPaint()V

    .line 125
    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "canvas"
        }
    .end annotation

    .line 158
    invoke-super {p0, p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    .line 159
    invoke-direct {p0, p1}, Lcom/hozonauto/widget/CircleProgressView;->drawArc(Landroid/graphics/Canvas;)V

    .line 160
    invoke-direct {p0, p1}, Lcom/hozonauto/widget/CircleProgressView;->drawFail(Landroid/graphics/Canvas;)V

    return-void
.end method

.method protected onMeasure(II)V
    .registers 4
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

    .line 130
    invoke-super {p0, p1, p2}, Landroid/view/View;->onMeasure(II)V

    .line 131
    iget-object p1, p0, Lcom/hozonauto/widget/CircleProgressView;->mContext:Landroid/content/Context;

    const/high16 p2, 0x42800000    # 64.0f

    invoke-static {p1, p2}, Lcom/hozonauto/widget/utils/LibUtils;->dpToPx(Landroid/content/Context;F)I

    move-result p1

    iget-object v0, p0, Lcom/hozonauto/widget/CircleProgressView;->mContext:Landroid/content/Context;

    invoke-static {v0, p2}, Lcom/hozonauto/widget/utils/LibUtils;->dpToPx(Landroid/content/Context;F)I

    move-result p2

    invoke-virtual {p0, p1, p2}, Landroid/view/View;->setMeasuredDimension(II)V

    return-void
.end method

.method protected onSizeChanged(IIII)V
    .registers 7
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "w",
            "h",
            "oldw",
            "oldh"
        }
    .end annotation

    .line 136
    invoke-super {p0, p1, p2, p3, p4}, Landroid/view/View;->onSizeChanged(IIII)V

    .line 140
    invoke-virtual {p0}, Landroid/view/View;->getPaddingLeft()I

    move-result p3

    sub-int p3, p1, p3

    invoke-virtual {p0}, Landroid/view/View;->getPaddingRight()I

    move-result p4

    sub-int/2addr p3, p4

    const/high16 p4, 0x40a00000    # 5.0f

    float-to-int p4, p4

    mul-int/lit8 p4, p4, 0x2

    sub-int/2addr p3, p4

    .line 141
    invoke-virtual {p0}, Landroid/view/View;->getPaddingTop()I

    move-result v0

    sub-int v0, p2, v0

    invoke-virtual {p0}, Landroid/view/View;->getPaddingBottom()I

    move-result v1

    sub-int/2addr v0, v1

    sub-int/2addr v0, p4

    .line 140
    invoke-static {p3, v0}, Ljava/lang/Math;->min(II)I

    move-result p3

    int-to-float p3, p3

    const/high16 p4, 0x40000000    # 2.0f

    div-float/2addr p3, p4

    .line 145
    iget-object p4, p0, Lcom/hozonauto/widget/CircleProgressView;->mCenterPoint:Landroid/graphics/Point;

    div-int/lit8 p1, p1, 0x2

    iput p1, p4, Landroid/graphics/Point;->x:I

    .line 146
    div-int/lit8 p2, p2, 0x2

    iput p2, p4, Landroid/graphics/Point;->y:I

    .line 148
    iget-object p4, p0, Lcom/hozonauto/widget/CircleProgressView;->mRectF:Landroid/graphics/RectF;

    int-to-float v0, p1

    sub-float/2addr v0, p3

    const/high16 v1, 0x40200000    # 2.5f

    sub-float/2addr v0, v1

    iput v0, p4, Landroid/graphics/RectF;->left:F

    int-to-float v0, p2

    sub-float/2addr v0, p3

    sub-float/2addr v0, v1

    .line 149
    iput v0, p4, Landroid/graphics/RectF;->top:F

    int-to-float p1, p1

    add-float/2addr p1, p3

    add-float/2addr p1, v1

    .line 150
    iput p1, p4, Landroid/graphics/RectF;->right:F

    int-to-float p1, p2

    add-float/2addr p1, p3

    add-float/2addr p1, v1

    .line 151
    iput p1, p4, Landroid/graphics/RectF;->bottom:F

    .line 153
    iget-object p1, p0, Lcom/hozonauto/widget/CircleProgressView;->mArcPaint:Landroid/graphics/Paint;

    iget-boolean p2, p0, Lcom/hozonauto/widget/CircleProgressView;->isDownFail:Z

    if-eqz p2, :cond_53

    iget p2, p0, Lcom/hozonauto/widget/CircleProgressView;->failColor:I

    goto :goto_55

    :cond_53
    iget p2, p0, Lcom/hozonauto/widget/CircleProgressView;->normalColor:I

    :goto_55
    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setColor(I)V

    return-void
.end method

.method public setMaxPro(F)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "maxValue"
        }
    .end annotation

    .line 233
    iget v0, p0, Lcom/hozonauto/widget/CircleProgressView;->mMaxProgress:F

    cmpl-float v0, v0, p1

    if-nez v0, :cond_7

    return-void

    .line 234
    :cond_7
    iput p1, p0, Lcom/hozonauto/widget/CircleProgressView;->mMaxProgress:F

    .line 235
    iget p1, p0, Lcom/hozonauto/widget/CircleProgressView;->mProgress:F

    const/4 v0, 0x0

    cmpl-float p1, p1, v0

    if-lez p1, :cond_13

    .line 236
    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    :cond_13
    return-void
.end method

.method public setProgress(F)V
    .registers 7
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "value"
        }
    .end annotation

    .line 202
    iget-boolean v0, p0, Lcom/hozonauto/widget/CircleProgressView;->isDownFail:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_e

    .line 203
    iput-boolean v1, p0, Lcom/hozonauto/widget/CircleProgressView;->isDownFail:Z

    .line 204
    iget-object v0, p0, Lcom/hozonauto/widget/CircleProgressView;->mArcPaint:Landroid/graphics/Paint;

    iget v2, p0, Lcom/hozonauto/widget/CircleProgressView;->normalColor:I

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 206
    :cond_e
    iget v0, p0, Lcom/hozonauto/widget/CircleProgressView;->mMaxProgress:F

    const/4 v2, 0x0

    cmpl-float v2, v0, v2

    if-eqz v2, :cond_5f

    iget v2, p0, Lcom/hozonauto/widget/CircleProgressView;->mProgress:F

    cmpl-float v2, v2, p1

    if-nez v2, :cond_1c

    goto :goto_5f

    :cond_1c
    cmpl-float v2, p1, v0

    if-lez v2, :cond_21

    move p1, v0

    .line 210
    :cond_21
    iget-object v0, p0, Lcom/hozonauto/widget/CircleProgressView;->valueAnimator:Landroid/animation/ValueAnimator;

    const/4 v2, 0x1

    const/4 v3, 0x2

    if-nez v0, :cond_4f

    new-array v0, v3, [F

    .line 211
    iget v3, p0, Lcom/hozonauto/widget/CircleProgressView;->mProgress:F

    aput v3, v0, v1

    aput p1, v0, v2

    invoke-static {v0}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object p1

    iput-object p1, p0, Lcom/hozonauto/widget/CircleProgressView;->valueAnimator:Landroid/animation/ValueAnimator;

    const-wide/16 v0, 0x12c

    .line 212
    invoke-virtual {p1, v0, v1}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 213
    iget-object p1, p0, Lcom/hozonauto/widget/CircleProgressView;->valueAnimator:Landroid/animation/ValueAnimator;

    new-instance v0, Landroid/view/animation/LinearInterpolator;

    invoke-direct {v0}, Landroid/view/animation/LinearInterpolator;-><init>()V

    invoke-virtual {p1, v0}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 214
    iget-object p1, p0, Lcom/hozonauto/widget/CircleProgressView;->valueAnimator:Landroid/animation/ValueAnimator;

    new-instance v0, Lcom/hozonauto/widget/-$$Lambda$CircleProgressView$xW7TPSRRSM01Kkywpgn0_kZDGmU;

    invoke-direct {v0, p0}, Lcom/hozonauto/widget/-$$Lambda$CircleProgressView$xW7TPSRRSM01Kkywpgn0_kZDGmU;-><init>(Lcom/hozonauto/widget/CircleProgressView;)V

    invoke-virtual {p1, v0}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    goto :goto_5a

    :cond_4f
    new-array v3, v3, [F

    .line 220
    iget v4, p0, Lcom/hozonauto/widget/CircleProgressView;->mProgress:F

    aput v4, v3, v1

    aput p1, v3, v2

    invoke-virtual {v0, v3}, Landroid/animation/ValueAnimator;->setFloatValues([F)V

    .line 222
    :goto_5a
    iget-object p1, p0, Lcom/hozonauto/widget/CircleProgressView;->valueAnimator:Landroid/animation/ValueAnimator;

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->start()V

    :cond_5f
    :goto_5f
    return-void
.end method
