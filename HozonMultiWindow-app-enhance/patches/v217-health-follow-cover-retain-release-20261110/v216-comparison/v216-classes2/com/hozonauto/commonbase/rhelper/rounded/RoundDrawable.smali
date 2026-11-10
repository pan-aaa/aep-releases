.class public Lcom/hozonauto/commonbase/rhelper/rounded/RoundDrawable;
.super Landroid/graphics/drawable/Drawable;
.source "RoundDrawable.java"


# instance fields
.field private mBitmap:Landroid/graphics/Bitmap;

.field private final mBitmapHeight:I

.field private final mBitmapPaint:Landroid/graphics/Paint;

.field private final mBitmapRect:Landroid/graphics/RectF;

.field private final mBitmapWidth:I

.field private mBorderColor:I

.field private final mBorderPaint:Landroid/graphics/Paint;

.field private final mBorderRect:Landroid/graphics/RectF;

.field private mBorderWidth:F

.field private final mBounds:Landroid/graphics/RectF;

.field private final mBoundsFinal:Landroid/graphics/RectF;

.field private mCircle:Z

.field private mCorner:F

.field private mCornerBottomLeft:F

.field private mCornerBottomRight:F

.field private mCornerRadii:[F

.field private mCornerTopLeft:F

.field private mCornerTopRight:F

.field private final mDrawableRect:Landroid/graphics/RectF;

.field private mPath:Landroid/graphics/Path;

.field private mRebuildShader:Z

.field private mRectF:Landroid/graphics/RectF;

.field private mScaleType:Landroid/widget/ImageView$ScaleType;

.field private final mShaderMatrix:Landroid/graphics/Matrix;


# direct methods
.method public constructor <init>(Landroid/graphics/Bitmap;)V
    .registers 6

    .line 63
    invoke-direct {p0}, Landroid/graphics/drawable/Drawable;-><init>()V

    .line 33
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lcom/hozonauto/commonbase/rhelper/rounded/RoundDrawable;->mBitmapRect:Landroid/graphics/RectF;

    .line 38
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lcom/hozonauto/commonbase/rhelper/rounded/RoundDrawable;->mBorderRect:Landroid/graphics/RectF;

    .line 39
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lcom/hozonauto/commonbase/rhelper/rounded/RoundDrawable;->mDrawableRect:Landroid/graphics/RectF;

    .line 41
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    iput-object v0, p0, Lcom/hozonauto/commonbase/rhelper/rounded/RoundDrawable;->mPath:Landroid/graphics/Path;

    .line 42
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lcom/hozonauto/commonbase/rhelper/rounded/RoundDrawable;->mRectF:Landroid/graphics/RectF;

    .line 43
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lcom/hozonauto/commonbase/rhelper/rounded/RoundDrawable;->mBounds:Landroid/graphics/RectF;

    .line 44
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lcom/hozonauto/commonbase/rhelper/rounded/RoundDrawable;->mBoundsFinal:Landroid/graphics/RectF;

    const/4 v0, 0x1

    .line 46
    iput-boolean v0, p0, Lcom/hozonauto/commonbase/rhelper/rounded/RoundDrawable;->mRebuildShader:Z

    .line 47
    new-instance v1, Landroid/graphics/Matrix;

    invoke-direct {v1}, Landroid/graphics/Matrix;-><init>()V

    iput-object v1, p0, Lcom/hozonauto/commonbase/rhelper/rounded/RoundDrawable;->mShaderMatrix:Landroid/graphics/Matrix;

    .line 48
    sget-object v1, Landroid/widget/ImageView$ScaleType;->FIT_CENTER:Landroid/widget/ImageView$ScaleType;

    iput-object v1, p0, Lcom/hozonauto/commonbase/rhelper/rounded/RoundDrawable;->mScaleType:Landroid/widget/ImageView$ScaleType;

    const/high16 v1, -0x40800000    # -1.0f

    .line 51
    iput v1, p0, Lcom/hozonauto/commonbase/rhelper/rounded/RoundDrawable;->mCorner:F

    const/4 v1, 0x0

    .line 52
    iput v1, p0, Lcom/hozonauto/commonbase/rhelper/rounded/RoundDrawable;->mCornerTopLeft:F

    .line 53
    iput v1, p0, Lcom/hozonauto/commonbase/rhelper/rounded/RoundDrawable;->mCornerTopRight:F

    .line 54
    iput v1, p0, Lcom/hozonauto/commonbase/rhelper/rounded/RoundDrawable;->mCornerBottomLeft:F

    .line 55
    iput v1, p0, Lcom/hozonauto/commonbase/rhelper/rounded/RoundDrawable;->mCornerBottomRight:F

    const/16 v2, 0x8

    new-array v2, v2, [F

    .line 56
    iput-object v2, p0, Lcom/hozonauto/commonbase/rhelper/rounded/RoundDrawable;->mCornerRadii:[F

    .line 58
    iput v1, p0, Lcom/hozonauto/commonbase/rhelper/rounded/RoundDrawable;->mBorderWidth:F

    const/high16 v2, -0x1000000

    .line 59
    iput v2, p0, Lcom/hozonauto/commonbase/rhelper/rounded/RoundDrawable;->mBorderColor:I

    .line 61
    iput-boolean v0, p0, Lcom/hozonauto/commonbase/rhelper/rounded/RoundDrawable;->mCircle:Z

    .line 64
    iput-object p1, p0, Lcom/hozonauto/commonbase/rhelper/rounded/RoundDrawable;->mBitmap:Landroid/graphics/Bitmap;

    .line 65
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    iput v2, p0, Lcom/hozonauto/commonbase/rhelper/rounded/RoundDrawable;->mBitmapWidth:I

    .line 66
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result p1

    iput p1, p0, Lcom/hozonauto/commonbase/rhelper/rounded/RoundDrawable;->mBitmapHeight:I

    .line 67
    iget-object v2, p0, Lcom/hozonauto/commonbase/rhelper/rounded/RoundDrawable;->mBitmapRect:Landroid/graphics/RectF;

    iget v3, p0, Lcom/hozonauto/commonbase/rhelper/rounded/RoundDrawable;->mBitmapWidth:I

    int-to-float v3, v3

    int-to-float p1, p1

    invoke-virtual {v2, v1, v1, v3, p1}, Landroid/graphics/RectF;->set(FFFF)V

    .line 69
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lcom/hozonauto/commonbase/rhelper/rounded/RoundDrawable;->mBitmapPaint:Landroid/graphics/Paint;

    .line 70
    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 71
    iget-object p1, p0, Lcom/hozonauto/commonbase/rhelper/rounded/RoundDrawable;->mBitmapPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 73
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lcom/hozonauto/commonbase/rhelper/rounded/RoundDrawable;->mBorderPaint:Landroid/graphics/Paint;

    .line 74
    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 75
    iget-object p1, p0, Lcom/hozonauto/commonbase/rhelper/rounded/RoundDrawable;->mBorderPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 76
    invoke-direct {p0}, Lcom/hozonauto/commonbase/rhelper/rounded/RoundDrawable;->updateBorder()V

    return-void
.end method

.method public static drawableToBitmap(Landroid/graphics/drawable/Drawable;)Landroid/graphics/Bitmap;
    .registers 6

    .line 410
    instance-of v0, p0, Landroid/graphics/drawable/BitmapDrawable;

    if-eqz v0, :cond_b

    .line 411
    check-cast p0, Landroid/graphics/drawable/BitmapDrawable;

    invoke-virtual {p0}, Landroid/graphics/drawable/BitmapDrawable;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object p0

    return-object p0

    .line 415
    :cond_b
    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I

    move-result v0

    const/4 v1, 0x2

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    .line 416
    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I

    move-result v2

    invoke-static {v2, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    .line 418
    :try_start_1c
    sget-object v2, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v0, v1, v2}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 419
    new-instance v1, Landroid/graphics/Canvas;

    invoke-direct {v1, v0}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 420
    invoke-virtual {v1}, Landroid/graphics/Canvas;->getWidth()I

    move-result v2

    invoke-virtual {v1}, Landroid/graphics/Canvas;->getHeight()I

    move-result v3

    const/4 v4, 0x0

    invoke-virtual {p0, v4, v4, v2, v3}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    .line 421
    invoke-virtual {p0, v1}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V
    :try_end_36
    .catchall {:try_start_1c .. :try_end_36} :catchall_37

    goto :goto_3c

    :catchall_37
    move-exception p0

    .line 423
    invoke-virtual {p0}, Ljava/lang/Throwable;->printStackTrace()V

    const/4 v0, 0x0

    :goto_3c
    return-object v0
.end method

.method public static fromBitmap(Landroid/graphics/Bitmap;)Lcom/hozonauto/commonbase/rhelper/rounded/RoundDrawable;
    .registers 2

    if-eqz p0, :cond_8

    .line 375
    new-instance v0, Lcom/hozonauto/commonbase/rhelper/rounded/RoundDrawable;

    invoke-direct {v0, p0}, Lcom/hozonauto/commonbase/rhelper/rounded/RoundDrawable;-><init>(Landroid/graphics/Bitmap;)V

    return-object v0

    :cond_8
    const/4 p0, 0x0

    return-object p0
.end method

.method public static fromDrawable(Landroid/graphics/drawable/Drawable;)Landroid/graphics/drawable/Drawable;
    .registers 5

    if-eqz p0, :cond_40

    .line 383
    instance-of v0, p0, Lcom/hozonauto/commonbase/rhelper/rounded/RoundDrawable;

    if-eqz v0, :cond_7

    return-object p0

    .line 386
    :cond_7
    instance-of v0, p0, Landroid/graphics/drawable/LayerDrawable;

    if-eqz v0, :cond_35

    .line 387
    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->mutate()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->getConstantState()Landroid/graphics/drawable/Drawable$ConstantState;

    move-result-object v0

    if-eqz v0, :cond_19

    .line 388
    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable$ConstantState;->newDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object p0

    :cond_19
    check-cast p0, Landroid/graphics/drawable/LayerDrawable;

    .line 390
    invoke-virtual {p0}, Landroid/graphics/drawable/LayerDrawable;->getNumberOfLayers()I

    move-result v0

    const/4 v1, 0x0

    :goto_20
    if-ge v1, v0, :cond_34

    .line 394
    invoke-virtual {p0, v1}, Landroid/graphics/drawable/LayerDrawable;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v2

    .line 395
    invoke-virtual {p0, v1}, Landroid/graphics/drawable/LayerDrawable;->getId(I)I

    move-result v3

    invoke-static {v2}, Lcom/hozonauto/commonbase/rhelper/rounded/RoundDrawable;->fromDrawable(Landroid/graphics/drawable/Drawable;)Landroid/graphics/drawable/Drawable;

    move-result-object v2

    invoke-virtual {p0, v3, v2}, Landroid/graphics/drawable/LayerDrawable;->setDrawableByLayerId(ILandroid/graphics/drawable/Drawable;)Z

    add-int/lit8 v1, v1, 0x1

    goto :goto_20

    :cond_34
    return-object p0

    .line 401
    :cond_35
    invoke-static {p0}, Lcom/hozonauto/commonbase/rhelper/rounded/RoundDrawable;->drawableToBitmap(Landroid/graphics/drawable/Drawable;)Landroid/graphics/Bitmap;

    move-result-object v0

    if-eqz v0, :cond_40

    .line 403
    new-instance p0, Lcom/hozonauto/commonbase/rhelper/rounded/RoundDrawable;

    invoke-direct {p0, v0}, Lcom/hozonauto/commonbase/rhelper/rounded/RoundDrawable;-><init>(Landroid/graphics/Bitmap;)V

    :cond_40
    return-object p0
.end method

.method private static scaleTypeToScaleToFit(Landroid/widget/ImageView$ScaleType;)Landroid/graphics/Matrix$ScaleToFit;
    .registers 2

    .line 434
    sget-object v0, Lcom/hozonauto/commonbase/rhelper/rounded/RoundDrawable$1;->$SwitchMap$android$widget$ImageView$ScaleType:[I

    invoke-virtual {p0}, Landroid/widget/ImageView$ScaleType;->ordinal()I

    move-result p0

    aget p0, v0, p0

    const/4 v0, 0x4

    if-eq p0, v0, :cond_20

    const/4 v0, 0x5

    if-eq p0, v0, :cond_1d

    const/4 v0, 0x6

    if-eq p0, v0, :cond_1a

    const/4 v0, 0x7

    if-eq p0, v0, :cond_17

    .line 444
    sget-object p0, Landroid/graphics/Matrix$ScaleToFit;->CENTER:Landroid/graphics/Matrix$ScaleToFit;

    return-object p0

    .line 436
    :cond_17
    sget-object p0, Landroid/graphics/Matrix$ScaleToFit;->FILL:Landroid/graphics/Matrix$ScaleToFit;

    return-object p0

    .line 438
    :cond_1a
    sget-object p0, Landroid/graphics/Matrix$ScaleToFit;->START:Landroid/graphics/Matrix$ScaleToFit;

    return-object p0

    .line 440
    :cond_1d
    sget-object p0, Landroid/graphics/Matrix$ScaleToFit;->END:Landroid/graphics/Matrix$ScaleToFit;

    return-object p0

    .line 442
    :cond_20
    sget-object p0, Landroid/graphics/Matrix$ScaleToFit;->CENTER:Landroid/graphics/Matrix$ScaleToFit;

    return-object p0
.end method

.method private updateBorder()V
    .registers 3

    .line 286
    iget-object v0, p0, Lcom/hozonauto/commonbase/rhelper/rounded/RoundDrawable;->mBorderPaint:Landroid/graphics/Paint;

    iget v1, p0, Lcom/hozonauto/commonbase/rhelper/rounded/RoundDrawable;->mBorderColor:I

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 287
    iget-object v0, p0, Lcom/hozonauto/commonbase/rhelper/rounded/RoundDrawable;->mBorderPaint:Landroid/graphics/Paint;

    iget v1, p0, Lcom/hozonauto/commonbase/rhelper/rounded/RoundDrawable;->mBorderWidth:F

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    return-void
.end method

.method private updateBorderPath()V
    .registers 5

    .line 181
    iget-object v0, p0, Lcom/hozonauto/commonbase/rhelper/rounded/RoundDrawable;->mPath:Landroid/graphics/Path;

    invoke-virtual {v0}, Landroid/graphics/Path;->reset()V

    .line 182
    iget-object v0, p0, Lcom/hozonauto/commonbase/rhelper/rounded/RoundDrawable;->mPath:Landroid/graphics/Path;

    iget-object v1, p0, Lcom/hozonauto/commonbase/rhelper/rounded/RoundDrawable;->mBorderRect:Landroid/graphics/RectF;

    iget-object v2, p0, Lcom/hozonauto/commonbase/rhelper/rounded/RoundDrawable;->mCornerRadii:[F

    sget-object v3, Landroid/graphics/Path$Direction;->CCW:Landroid/graphics/Path$Direction;

    invoke-virtual {v0, v1, v2, v3}, Landroid/graphics/Path;->addRoundRect(Landroid/graphics/RectF;[FLandroid/graphics/Path$Direction;)V

    return-void
.end method

.method private updateConner()V
    .registers 5

    .line 149
    iget v0, p0, Lcom/hozonauto/commonbase/rhelper/rounded/RoundDrawable;->mCorner:F

    const/4 v1, 0x0

    cmpl-float v2, v0, v1

    const/4 v3, 0x0

    if-ltz v2, :cond_15

    .line 150
    :goto_8
    iget-object v0, p0, Lcom/hozonauto/commonbase/rhelper/rounded/RoundDrawable;->mCornerRadii:[F

    array-length v1, v0

    if-ge v3, v1, :cond_14

    .line 151
    iget v1, p0, Lcom/hozonauto/commonbase/rhelper/rounded/RoundDrawable;->mCorner:F

    aput v1, v0, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_8

    :cond_14
    return-void

    :cond_15
    cmpg-float v0, v0, v1

    if-gez v0, :cond_3a

    .line 157
    iget-object v0, p0, Lcom/hozonauto/commonbase/rhelper/rounded/RoundDrawable;->mCornerRadii:[F

    iget v1, p0, Lcom/hozonauto/commonbase/rhelper/rounded/RoundDrawable;->mCornerTopLeft:F

    aput v1, v0, v3

    const/4 v2, 0x1

    .line 158
    aput v1, v0, v2

    const/4 v1, 0x2

    .line 159
    iget v2, p0, Lcom/hozonauto/commonbase/rhelper/rounded/RoundDrawable;->mCornerTopRight:F

    aput v2, v0, v1

    const/4 v1, 0x3

    .line 160
    aput v2, v0, v1

    const/4 v1, 0x4

    .line 161
    iget v2, p0, Lcom/hozonauto/commonbase/rhelper/rounded/RoundDrawable;->mCornerBottomRight:F

    aput v2, v0, v1

    const/4 v1, 0x5

    .line 162
    aput v2, v0, v1

    const/4 v1, 0x6

    .line 163
    iget v2, p0, Lcom/hozonauto/commonbase/rhelper/rounded/RoundDrawable;->mCornerBottomLeft:F

    aput v2, v0, v1

    const/4 v1, 0x7

    .line 164
    aput v2, v0, v1

    :cond_3a
    return-void
.end method

.method private updateDrawablePath()V
    .registers 5

    .line 173
    iget-object v0, p0, Lcom/hozonauto/commonbase/rhelper/rounded/RoundDrawable;->mPath:Landroid/graphics/Path;

    invoke-virtual {v0}, Landroid/graphics/Path;->reset()V

    .line 174
    iget-object v0, p0, Lcom/hozonauto/commonbase/rhelper/rounded/RoundDrawable;->mPath:Landroid/graphics/Path;

    iget-object v1, p0, Lcom/hozonauto/commonbase/rhelper/rounded/RoundDrawable;->mDrawableRect:Landroid/graphics/RectF;

    iget-object v2, p0, Lcom/hozonauto/commonbase/rhelper/rounded/RoundDrawable;->mCornerRadii:[F

    sget-object v3, Landroid/graphics/Path$Direction;->CCW:Landroid/graphics/Path$Direction;

    invoke-virtual {v0, v1, v2, v3}, Landroid/graphics/Path;->addRoundRect(Landroid/graphics/RectF;[FLandroid/graphics/Path$Direction;)V

    return-void
.end method

.method private updateShaderMatrix()V
    .registers 12

    .line 193
    iget v0, p0, Lcom/hozonauto/commonbase/rhelper/rounded/RoundDrawable;->mBorderWidth:F

    const/high16 v1, 0x40000000    # 2.0f

    div-float/2addr v0, v1

    .line 194
    iget-object v2, p0, Lcom/hozonauto/commonbase/rhelper/rounded/RoundDrawable;->mBounds:Landroid/graphics/RectF;

    iget-object v3, p0, Lcom/hozonauto/commonbase/rhelper/rounded/RoundDrawable;->mBoundsFinal:Landroid/graphics/RectF;

    invoke-virtual {v2, v3}, Landroid/graphics/RectF;->set(Landroid/graphics/RectF;)V

    .line 195
    sget-object v2, Lcom/hozonauto/commonbase/rhelper/rounded/RoundDrawable$1;->$SwitchMap$android$widget$ImageView$ScaleType:[I

    iget-object v3, p0, Lcom/hozonauto/commonbase/rhelper/rounded/RoundDrawable;->mScaleType:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v3}, Landroid/widget/ImageView$ScaleType;->ordinal()I

    move-result v3

    aget v2, v2, v3

    const/4 v3, 0x1

    const/high16 v4, 0x3f000000    # 0.5f

    if-eq v2, v3, :cond_187

    const/4 v5, 0x2

    const/4 v6, 0x0

    if-eq v2, v5, :cond_10f

    const/4 v1, 0x3

    if-eq v2, v1, :cond_92

    const/4 v1, 0x7

    if-eq v2, v1, :cond_64

    .line 259
    iget-object v1, p0, Lcom/hozonauto/commonbase/rhelper/rounded/RoundDrawable;->mBounds:Landroid/graphics/RectF;

    iget-boolean v2, p0, Lcom/hozonauto/commonbase/rhelper/rounded/RoundDrawable;->mCircle:Z

    if-eqz v2, :cond_2e

    iget v2, p0, Lcom/hozonauto/commonbase/rhelper/rounded/RoundDrawable;->mBorderWidth:F

    goto :goto_2f

    :cond_2e
    move v2, v0

    :goto_2f
    iget-boolean v4, p0, Lcom/hozonauto/commonbase/rhelper/rounded/RoundDrawable;->mCircle:Z

    if-eqz v4, :cond_36

    iget v4, p0, Lcom/hozonauto/commonbase/rhelper/rounded/RoundDrawable;->mBorderWidth:F

    goto :goto_37

    :cond_36
    move v4, v0

    :goto_37
    invoke-virtual {v1, v2, v4}, Landroid/graphics/RectF;->inset(FF)V

    .line 260
    iget-object v1, p0, Lcom/hozonauto/commonbase/rhelper/rounded/RoundDrawable;->mRectF:Landroid/graphics/RectF;

    iget-object v2, p0, Lcom/hozonauto/commonbase/rhelper/rounded/RoundDrawable;->mBitmapRect:Landroid/graphics/RectF;

    invoke-virtual {v1, v2}, Landroid/graphics/RectF;->set(Landroid/graphics/RectF;)V

    .line 261
    iget-object v1, p0, Lcom/hozonauto/commonbase/rhelper/rounded/RoundDrawable;->mShaderMatrix:Landroid/graphics/Matrix;

    iget-object v2, p0, Lcom/hozonauto/commonbase/rhelper/rounded/RoundDrawable;->mBitmapRect:Landroid/graphics/RectF;

    iget-object v4, p0, Lcom/hozonauto/commonbase/rhelper/rounded/RoundDrawable;->mBounds:Landroid/graphics/RectF;

    iget-object v5, p0, Lcom/hozonauto/commonbase/rhelper/rounded/RoundDrawable;->mScaleType:Landroid/widget/ImageView$ScaleType;

    invoke-static {v5}, Lcom/hozonauto/commonbase/rhelper/rounded/RoundDrawable;->scaleTypeToScaleToFit(Landroid/widget/ImageView$ScaleType;)Landroid/graphics/Matrix$ScaleToFit;

    move-result-object v5

    invoke-virtual {v1, v2, v4, v5}, Landroid/graphics/Matrix;->setRectToRect(Landroid/graphics/RectF;Landroid/graphics/RectF;Landroid/graphics/Matrix$ScaleToFit;)Z

    .line 262
    iget-object v1, p0, Lcom/hozonauto/commonbase/rhelper/rounded/RoundDrawable;->mShaderMatrix:Landroid/graphics/Matrix;

    iget-object v2, p0, Lcom/hozonauto/commonbase/rhelper/rounded/RoundDrawable;->mRectF:Landroid/graphics/RectF;

    invoke-virtual {v1, v2}, Landroid/graphics/Matrix;->mapRect(Landroid/graphics/RectF;)Z

    .line 263
    iget-object v1, p0, Lcom/hozonauto/commonbase/rhelper/rounded/RoundDrawable;->mShaderMatrix:Landroid/graphics/Matrix;

    iget-object v2, p0, Lcom/hozonauto/commonbase/rhelper/rounded/RoundDrawable;->mBitmapRect:Landroid/graphics/RectF;

    iget-object v4, p0, Lcom/hozonauto/commonbase/rhelper/rounded/RoundDrawable;->mRectF:Landroid/graphics/RectF;

    sget-object v5, Landroid/graphics/Matrix$ScaleToFit;->FILL:Landroid/graphics/Matrix$ScaleToFit;

    invoke-virtual {v1, v2, v4, v5}, Landroid/graphics/Matrix;->setRectToRect(Landroid/graphics/RectF;Landroid/graphics/RectF;Landroid/graphics/Matrix$ScaleToFit;)Z

    goto/16 :goto_248

    .line 266
    :cond_64
    iget-object v1, p0, Lcom/hozonauto/commonbase/rhelper/rounded/RoundDrawable;->mBounds:Landroid/graphics/RectF;

    iget-boolean v2, p0, Lcom/hozonauto/commonbase/rhelper/rounded/RoundDrawable;->mCircle:Z

    if-eqz v2, :cond_6d

    iget v2, p0, Lcom/hozonauto/commonbase/rhelper/rounded/RoundDrawable;->mBorderWidth:F

    goto :goto_6e

    :cond_6d
    move v2, v0

    :goto_6e
    iget-boolean v4, p0, Lcom/hozonauto/commonbase/rhelper/rounded/RoundDrawable;->mCircle:Z

    if-eqz v4, :cond_75

    iget v4, p0, Lcom/hozonauto/commonbase/rhelper/rounded/RoundDrawable;->mBorderWidth:F

    goto :goto_76

    :cond_75
    move v4, v0

    :goto_76
    invoke-virtual {v1, v2, v4}, Landroid/graphics/RectF;->inset(FF)V

    .line 267
    iget-object v1, p0, Lcom/hozonauto/commonbase/rhelper/rounded/RoundDrawable;->mRectF:Landroid/graphics/RectF;

    iget-object v2, p0, Lcom/hozonauto/commonbase/rhelper/rounded/RoundDrawable;->mBounds:Landroid/graphics/RectF;

    invoke-virtual {v1, v2}, Landroid/graphics/RectF;->set(Landroid/graphics/RectF;)V

    .line 268
    iget-object v1, p0, Lcom/hozonauto/commonbase/rhelper/rounded/RoundDrawable;->mShaderMatrix:Landroid/graphics/Matrix;

    invoke-virtual {v1}, Landroid/graphics/Matrix;->reset()V

    .line 269
    iget-object v1, p0, Lcom/hozonauto/commonbase/rhelper/rounded/RoundDrawable;->mShaderMatrix:Landroid/graphics/Matrix;

    iget-object v2, p0, Lcom/hozonauto/commonbase/rhelper/rounded/RoundDrawable;->mBitmapRect:Landroid/graphics/RectF;

    iget-object v4, p0, Lcom/hozonauto/commonbase/rhelper/rounded/RoundDrawable;->mRectF:Landroid/graphics/RectF;

    sget-object v5, Landroid/graphics/Matrix$ScaleToFit;->FILL:Landroid/graphics/Matrix$ScaleToFit;

    invoke-virtual {v1, v2, v4, v5}, Landroid/graphics/Matrix;->setRectToRect(Landroid/graphics/RectF;Landroid/graphics/RectF;Landroid/graphics/Matrix$ScaleToFit;)Z

    goto/16 :goto_248

    .line 242
    :cond_92
    iget-object v1, p0, Lcom/hozonauto/commonbase/rhelper/rounded/RoundDrawable;->mRectF:Landroid/graphics/RectF;

    iget-object v2, p0, Lcom/hozonauto/commonbase/rhelper/rounded/RoundDrawable;->mBounds:Landroid/graphics/RectF;

    invoke-virtual {v1, v2}, Landroid/graphics/RectF;->set(Landroid/graphics/RectF;)V

    .line 243
    iget-object v1, p0, Lcom/hozonauto/commonbase/rhelper/rounded/RoundDrawable;->mRectF:Landroid/graphics/RectF;

    iget-boolean v2, p0, Lcom/hozonauto/commonbase/rhelper/rounded/RoundDrawable;->mCircle:Z

    if-eqz v2, :cond_a2

    iget v2, p0, Lcom/hozonauto/commonbase/rhelper/rounded/RoundDrawable;->mBorderWidth:F

    goto :goto_a3

    :cond_a2
    move v2, v0

    :goto_a3
    iget-boolean v5, p0, Lcom/hozonauto/commonbase/rhelper/rounded/RoundDrawable;->mCircle:Z

    if-eqz v5, :cond_aa

    iget v5, p0, Lcom/hozonauto/commonbase/rhelper/rounded/RoundDrawable;->mBorderWidth:F

    goto :goto_ab

    :cond_aa
    move v5, v0

    :goto_ab
    invoke-virtual {v1, v2, v5}, Landroid/graphics/RectF;->inset(FF)V

    .line 244
    iget v1, p0, Lcom/hozonauto/commonbase/rhelper/rounded/RoundDrawable;->mBitmapWidth:I

    int-to-float v1, v1

    iget-object v2, p0, Lcom/hozonauto/commonbase/rhelper/rounded/RoundDrawable;->mRectF:Landroid/graphics/RectF;

    invoke-virtual {v2}, Landroid/graphics/RectF;->height()F

    move-result v2

    mul-float/2addr v1, v2

    iget-object v2, p0, Lcom/hozonauto/commonbase/rhelper/rounded/RoundDrawable;->mRectF:Landroid/graphics/RectF;

    invoke-virtual {v2}, Landroid/graphics/RectF;->width()F

    move-result v2

    iget v5, p0, Lcom/hozonauto/commonbase/rhelper/rounded/RoundDrawable;->mBitmapHeight:I

    int-to-float v5, v5

    mul-float/2addr v2, v5

    cmpl-float v1, v1, v2

    if-lez v1, :cond_e0

    .line 245
    iget-object v1, p0, Lcom/hozonauto/commonbase/rhelper/rounded/RoundDrawable;->mRectF:Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->height()F

    move-result v1

    iget v2, p0, Lcom/hozonauto/commonbase/rhelper/rounded/RoundDrawable;->mBitmapHeight:I

    int-to-float v2, v2

    div-float/2addr v1, v2

    .line 246
    iget-object v2, p0, Lcom/hozonauto/commonbase/rhelper/rounded/RoundDrawable;->mRectF:Landroid/graphics/RectF;

    invoke-virtual {v2}, Landroid/graphics/RectF;->width()F

    move-result v2

    iget v5, p0, Lcom/hozonauto/commonbase/rhelper/rounded/RoundDrawable;->mBitmapWidth:I

    int-to-float v5, v5

    mul-float/2addr v5, v1

    sub-float/2addr v2, v5

    mul-float/2addr v2, v4

    move v10, v6

    move v6, v2

    move v2, v10

    goto :goto_f6

    .line 248
    :cond_e0
    iget-object v1, p0, Lcom/hozonauto/commonbase/rhelper/rounded/RoundDrawable;->mRectF:Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->width()F

    move-result v1

    iget v2, p0, Lcom/hozonauto/commonbase/rhelper/rounded/RoundDrawable;->mBitmapWidth:I

    int-to-float v2, v2

    div-float/2addr v1, v2

    .line 249
    iget-object v2, p0, Lcom/hozonauto/commonbase/rhelper/rounded/RoundDrawable;->mRectF:Landroid/graphics/RectF;

    invoke-virtual {v2}, Landroid/graphics/RectF;->height()F

    move-result v2

    iget v5, p0, Lcom/hozonauto/commonbase/rhelper/rounded/RoundDrawable;->mBitmapHeight:I

    int-to-float v5, v5

    mul-float/2addr v5, v1

    sub-float/2addr v2, v5

    mul-float/2addr v2, v4

    .line 251
    :goto_f6
    iget-object v5, p0, Lcom/hozonauto/commonbase/rhelper/rounded/RoundDrawable;->mShaderMatrix:Landroid/graphics/Matrix;

    invoke-virtual {v5}, Landroid/graphics/Matrix;->reset()V

    .line 252
    iget-object v5, p0, Lcom/hozonauto/commonbase/rhelper/rounded/RoundDrawable;->mShaderMatrix:Landroid/graphics/Matrix;

    invoke-virtual {v5, v1, v1}, Landroid/graphics/Matrix;->setScale(FF)V

    .line 253
    iget-object v1, p0, Lcom/hozonauto/commonbase/rhelper/rounded/RoundDrawable;->mShaderMatrix:Landroid/graphics/Matrix;

    add-float/2addr v6, v4

    float-to-int v5, v6

    int-to-float v5, v5

    add-float/2addr v5, v0

    add-float/2addr v2, v4

    float-to-int v2, v2

    int-to-float v2, v2

    add-float/2addr v2, v0

    invoke-virtual {v1, v5, v2}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    goto/16 :goto_248

    .line 225
    :cond_10f
    iget-object v2, p0, Lcom/hozonauto/commonbase/rhelper/rounded/RoundDrawable;->mBounds:Landroid/graphics/RectF;

    invoke-virtual {v2}, Landroid/graphics/RectF;->height()F

    move-result v2

    iget-object v5, p0, Lcom/hozonauto/commonbase/rhelper/rounded/RoundDrawable;->mBitmapRect:Landroid/graphics/RectF;

    invoke-virtual {v5}, Landroid/graphics/RectF;->height()F

    move-result v5

    invoke-static {v2, v5}, Ljava/lang/Math;->min(FF)F

    move-result v2

    .line 226
    iget-object v5, p0, Lcom/hozonauto/commonbase/rhelper/rounded/RoundDrawable;->mBounds:Landroid/graphics/RectF;

    invoke-virtual {v5}, Landroid/graphics/RectF;->width()F

    move-result v5

    iget-object v7, p0, Lcom/hozonauto/commonbase/rhelper/rounded/RoundDrawable;->mBitmapRect:Landroid/graphics/RectF;

    invoke-virtual {v7}, Landroid/graphics/RectF;->width()F

    move-result v7

    invoke-static {v5, v7}, Ljava/lang/Math;->min(FF)F

    move-result v5

    .line 228
    iget-object v7, p0, Lcom/hozonauto/commonbase/rhelper/rounded/RoundDrawable;->mBounds:Landroid/graphics/RectF;

    invoke-virtual {v7}, Landroid/graphics/RectF;->height()F

    move-result v7

    iget-object v8, p0, Lcom/hozonauto/commonbase/rhelper/rounded/RoundDrawable;->mBitmapRect:Landroid/graphics/RectF;

    invoke-virtual {v8}, Landroid/graphics/RectF;->height()F

    move-result v8

    sub-float/2addr v7, v8

    .line 229
    iget-object v8, p0, Lcom/hozonauto/commonbase/rhelper/rounded/RoundDrawable;->mBounds:Landroid/graphics/RectF;

    invoke-virtual {v8}, Landroid/graphics/RectF;->width()F

    move-result v8

    iget-object v9, p0, Lcom/hozonauto/commonbase/rhelper/rounded/RoundDrawable;->mBitmapRect:Landroid/graphics/RectF;

    invoke-virtual {v9}, Landroid/graphics/RectF;->width()F

    move-result v9

    sub-float/2addr v8, v9

    div-float/2addr v7, v1

    div-float/2addr v8, v1

    cmpl-float v1, v7, v6

    if-lez v1, :cond_151

    move v1, v7

    goto :goto_152

    :cond_151
    move v1, v6

    :goto_152
    cmpl-float v9, v8, v6

    if-lez v9, :cond_157

    move v6, v8

    .line 236
    :cond_157
    new-instance v9, Landroid/graphics/RectF;

    add-float/2addr v5, v6

    add-float/2addr v2, v1

    invoke-direct {v9, v6, v1, v5, v2}, Landroid/graphics/RectF;-><init>(FFFF)V

    iput-object v9, p0, Lcom/hozonauto/commonbase/rhelper/rounded/RoundDrawable;->mRectF:Landroid/graphics/RectF;

    .line 237
    iget-boolean v1, p0, Lcom/hozonauto/commonbase/rhelper/rounded/RoundDrawable;->mCircle:Z

    if-eqz v1, :cond_167

    iget v1, p0, Lcom/hozonauto/commonbase/rhelper/rounded/RoundDrawable;->mBorderWidth:F

    goto :goto_168

    :cond_167
    move v1, v0

    :goto_168
    iget-boolean v2, p0, Lcom/hozonauto/commonbase/rhelper/rounded/RoundDrawable;->mCircle:Z

    if-eqz v2, :cond_16f

    iget v2, p0, Lcom/hozonauto/commonbase/rhelper/rounded/RoundDrawable;->mBorderWidth:F

    goto :goto_170

    :cond_16f
    move v2, v0

    :goto_170
    invoke-virtual {v9, v1, v2}, Landroid/graphics/RectF;->inset(FF)V

    .line 238
    iget-object v1, p0, Lcom/hozonauto/commonbase/rhelper/rounded/RoundDrawable;->mShaderMatrix:Landroid/graphics/Matrix;

    invoke-virtual {v1}, Landroid/graphics/Matrix;->reset()V

    .line 239
    iget-object v1, p0, Lcom/hozonauto/commonbase/rhelper/rounded/RoundDrawable;->mShaderMatrix:Landroid/graphics/Matrix;

    add-float/2addr v8, v4

    float-to-int v2, v8

    int-to-float v2, v2

    add-float/2addr v2, v0

    add-float/2addr v7, v4

    float-to-int v4, v7

    int-to-float v4, v4

    add-float/2addr v4, v0

    invoke-virtual {v1, v2, v4}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    goto/16 :goto_248

    .line 197
    :cond_187
    iget v1, p0, Lcom/hozonauto/commonbase/rhelper/rounded/RoundDrawable;->mBitmapWidth:I

    int-to-float v1, v1

    iget-object v2, p0, Lcom/hozonauto/commonbase/rhelper/rounded/RoundDrawable;->mBounds:Landroid/graphics/RectF;

    invoke-virtual {v2}, Landroid/graphics/RectF;->width()F

    move-result v2

    cmpg-float v1, v1, v2

    if-gtz v1, :cond_1aa

    iget v1, p0, Lcom/hozonauto/commonbase/rhelper/rounded/RoundDrawable;->mBitmapHeight:I

    int-to-float v1, v1

    iget-object v2, p0, Lcom/hozonauto/commonbase/rhelper/rounded/RoundDrawable;->mBounds:Landroid/graphics/RectF;

    invoke-virtual {v2}, Landroid/graphics/RectF;->height()F

    move-result v2

    cmpg-float v1, v1, v2

    if-gtz v1, :cond_1aa

    const/high16 v1, 0x3f800000    # 1.0f

    .line 199
    iget v2, p0, Lcom/hozonauto/commonbase/rhelper/rounded/RoundDrawable;->mBitmapHeight:I

    int-to-float v2, v2

    .line 200
    iget v5, p0, Lcom/hozonauto/commonbase/rhelper/rounded/RoundDrawable;->mBitmapWidth:I

    int-to-float v5, v5

    goto :goto_1ff

    .line 202
    :cond_1aa
    iget-object v1, p0, Lcom/hozonauto/commonbase/rhelper/rounded/RoundDrawable;->mBounds:Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->width()F

    move-result v1

    iget v2, p0, Lcom/hozonauto/commonbase/rhelper/rounded/RoundDrawable;->mBitmapWidth:I

    int-to-float v2, v2

    div-float/2addr v1, v2

    iget-object v2, p0, Lcom/hozonauto/commonbase/rhelper/rounded/RoundDrawable;->mBounds:Landroid/graphics/RectF;

    invoke-virtual {v2}, Landroid/graphics/RectF;->height()F

    move-result v2

    iget v5, p0, Lcom/hozonauto/commonbase/rhelper/rounded/RoundDrawable;->mBitmapHeight:I

    int-to-float v5, v5

    div-float/2addr v2, v5

    invoke-static {v1, v2}, Ljava/lang/Math;->min(FF)F

    move-result v1

    .line 203
    iget-object v2, p0, Lcom/hozonauto/commonbase/rhelper/rounded/RoundDrawable;->mBounds:Landroid/graphics/RectF;

    invoke-virtual {v2}, Landroid/graphics/RectF;->height()F

    move-result v2

    iget-object v5, p0, Lcom/hozonauto/commonbase/rhelper/rounded/RoundDrawable;->mBounds:Landroid/graphics/RectF;

    invoke-virtual {v5}, Landroid/graphics/RectF;->width()F

    move-result v5

    cmpg-float v2, v2, v5

    if-gez v2, :cond_1dd

    .line 204
    iget-object v2, p0, Lcom/hozonauto/commonbase/rhelper/rounded/RoundDrawable;->mBounds:Landroid/graphics/RectF;

    invoke-virtual {v2}, Landroid/graphics/RectF;->height()F

    move-result v2

    .line 205
    iget v5, p0, Lcom/hozonauto/commonbase/rhelper/rounded/RoundDrawable;->mBitmapWidth:I

    :goto_1da
    int-to-float v5, v5

    mul-float/2addr v5, v1

    goto :goto_1ff

    .line 206
    :cond_1dd
    iget-object v2, p0, Lcom/hozonauto/commonbase/rhelper/rounded/RoundDrawable;->mBounds:Landroid/graphics/RectF;

    invoke-virtual {v2}, Landroid/graphics/RectF;->height()F

    move-result v2

    iget-object v5, p0, Lcom/hozonauto/commonbase/rhelper/rounded/RoundDrawable;->mBounds:Landroid/graphics/RectF;

    invoke-virtual {v5}, Landroid/graphics/RectF;->width()F

    move-result v5

    cmpl-float v2, v2, v5

    if-lez v2, :cond_1f8

    .line 207
    iget v2, p0, Lcom/hozonauto/commonbase/rhelper/rounded/RoundDrawable;->mBitmapHeight:I

    int-to-float v2, v2

    mul-float/2addr v2, v1

    .line 208
    iget-object v5, p0, Lcom/hozonauto/commonbase/rhelper/rounded/RoundDrawable;->mBounds:Landroid/graphics/RectF;

    invoke-virtual {v5}, Landroid/graphics/RectF;->width()F

    move-result v5

    goto :goto_1ff

    .line 210
    :cond_1f8
    iget v2, p0, Lcom/hozonauto/commonbase/rhelper/rounded/RoundDrawable;->mBitmapHeight:I

    int-to-float v2, v2

    mul-float/2addr v2, v1

    .line 211
    iget v5, p0, Lcom/hozonauto/commonbase/rhelper/rounded/RoundDrawable;->mBitmapWidth:I

    goto :goto_1da

    .line 215
    :goto_1ff
    iget-object v6, p0, Lcom/hozonauto/commonbase/rhelper/rounded/RoundDrawable;->mBounds:Landroid/graphics/RectF;

    invoke-virtual {v6}, Landroid/graphics/RectF;->width()F

    move-result v6

    iget v7, p0, Lcom/hozonauto/commonbase/rhelper/rounded/RoundDrawable;->mBitmapWidth:I

    int-to-float v7, v7

    mul-float/2addr v7, v1

    sub-float/2addr v6, v7

    mul-float/2addr v6, v4

    add-float/2addr v6, v4

    float-to-int v6, v6

    int-to-float v6, v6

    .line 216
    iget-object v7, p0, Lcom/hozonauto/commonbase/rhelper/rounded/RoundDrawable;->mBounds:Landroid/graphics/RectF;

    invoke-virtual {v7}, Landroid/graphics/RectF;->height()F

    move-result v7

    iget v8, p0, Lcom/hozonauto/commonbase/rhelper/rounded/RoundDrawable;->mBitmapHeight:I

    int-to-float v8, v8

    mul-float/2addr v8, v1

    sub-float/2addr v7, v8

    mul-float/2addr v7, v4

    add-float/2addr v7, v4

    float-to-int v4, v7

    int-to-float v4, v4

    .line 218
    new-instance v7, Landroid/graphics/RectF;

    add-float/2addr v5, v6

    add-float/2addr v2, v4

    invoke-direct {v7, v6, v4, v5, v2}, Landroid/graphics/RectF;-><init>(FFFF)V

    iput-object v7, p0, Lcom/hozonauto/commonbase/rhelper/rounded/RoundDrawable;->mRectF:Landroid/graphics/RectF;

    .line 219
    iget-boolean v2, p0, Lcom/hozonauto/commonbase/rhelper/rounded/RoundDrawable;->mCircle:Z

    if-eqz v2, :cond_22d

    iget v2, p0, Lcom/hozonauto/commonbase/rhelper/rounded/RoundDrawable;->mBorderWidth:F

    goto :goto_22e

    :cond_22d
    move v2, v0

    :goto_22e
    iget-boolean v5, p0, Lcom/hozonauto/commonbase/rhelper/rounded/RoundDrawable;->mCircle:Z

    if-eqz v5, :cond_235

    iget v5, p0, Lcom/hozonauto/commonbase/rhelper/rounded/RoundDrawable;->mBorderWidth:F

    goto :goto_236

    :cond_235
    move v5, v0

    :goto_236
    invoke-virtual {v7, v2, v5}, Landroid/graphics/RectF;->inset(FF)V

    .line 220
    iget-object v2, p0, Lcom/hozonauto/commonbase/rhelper/rounded/RoundDrawable;->mShaderMatrix:Landroid/graphics/Matrix;

    invoke-virtual {v2}, Landroid/graphics/Matrix;->reset()V

    .line 221
    iget-object v2, p0, Lcom/hozonauto/commonbase/rhelper/rounded/RoundDrawable;->mShaderMatrix:Landroid/graphics/Matrix;

    invoke-virtual {v2, v1, v1}, Landroid/graphics/Matrix;->setScale(FF)V

    .line 222
    iget-object v1, p0, Lcom/hozonauto/commonbase/rhelper/rounded/RoundDrawable;->mShaderMatrix:Landroid/graphics/Matrix;

    invoke-virtual {v1, v6, v4}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    .line 272
    :goto_248
    iget-boolean v1, p0, Lcom/hozonauto/commonbase/rhelper/rounded/RoundDrawable;->mCircle:Z

    if-eqz v1, :cond_260

    .line 273
    iget-object v1, p0, Lcom/hozonauto/commonbase/rhelper/rounded/RoundDrawable;->mBorderRect:Landroid/graphics/RectF;

    iget-object v2, p0, Lcom/hozonauto/commonbase/rhelper/rounded/RoundDrawable;->mRectF:Landroid/graphics/RectF;

    iget v4, v2, Landroid/graphics/RectF;->left:F

    sub-float/2addr v4, v0

    iget v5, v2, Landroid/graphics/RectF;->top:F

    sub-float/2addr v5, v0

    iget v6, v2, Landroid/graphics/RectF;->right:F

    add-float/2addr v6, v0

    iget v2, v2, Landroid/graphics/RectF;->bottom:F

    add-float/2addr v2, v0

    invoke-virtual {v1, v4, v5, v6, v2}, Landroid/graphics/RectF;->set(FFFF)V

    goto :goto_26c

    .line 275
    :cond_260
    iget-object v1, p0, Lcom/hozonauto/commonbase/rhelper/rounded/RoundDrawable;->mBorderRect:Landroid/graphics/RectF;

    iget-object v2, p0, Lcom/hozonauto/commonbase/rhelper/rounded/RoundDrawable;->mBoundsFinal:Landroid/graphics/RectF;

    invoke-virtual {v1, v2}, Landroid/graphics/RectF;->set(Landroid/graphics/RectF;)V

    .line 276
    iget-object v1, p0, Lcom/hozonauto/commonbase/rhelper/rounded/RoundDrawable;->mBorderRect:Landroid/graphics/RectF;

    invoke-virtual {v1, v0, v0}, Landroid/graphics/RectF;->inset(FF)V

    .line 278
    :goto_26c
    iget-object v0, p0, Lcom/hozonauto/commonbase/rhelper/rounded/RoundDrawable;->mDrawableRect:Landroid/graphics/RectF;

    iget-object v1, p0, Lcom/hozonauto/commonbase/rhelper/rounded/RoundDrawable;->mRectF:Landroid/graphics/RectF;

    invoke-virtual {v0, v1}, Landroid/graphics/RectF;->set(Landroid/graphics/RectF;)V

    .line 279
    iput-boolean v3, p0, Lcom/hozonauto/commonbase/rhelper/rounded/RoundDrawable;->mRebuildShader:Z

    return-void
.end method


# virtual methods
.method public draw(Landroid/graphics/Canvas;)V
    .registers 9
    .param p1    # Landroid/graphics/Canvas;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param

    .line 107
    iget-boolean v0, p0, Lcom/hozonauto/commonbase/rhelper/rounded/RoundDrawable;->mRebuildShader:Z

    if-eqz v0, :cond_1a

    .line 108
    new-instance v0, Landroid/graphics/BitmapShader;

    iget-object v1, p0, Lcom/hozonauto/commonbase/rhelper/rounded/RoundDrawable;->mBitmap:Landroid/graphics/Bitmap;

    sget-object v2, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    invoke-direct {v0, v1, v2, v2}, Landroid/graphics/BitmapShader;-><init>(Landroid/graphics/Bitmap;Landroid/graphics/Shader$TileMode;Landroid/graphics/Shader$TileMode;)V

    .line 109
    iget-object v1, p0, Lcom/hozonauto/commonbase/rhelper/rounded/RoundDrawable;->mShaderMatrix:Landroid/graphics/Matrix;

    invoke-virtual {v0, v1}, Landroid/graphics/BitmapShader;->setLocalMatrix(Landroid/graphics/Matrix;)V

    .line 110
    iget-object v1, p0, Lcom/hozonauto/commonbase/rhelper/rounded/RoundDrawable;->mBitmapPaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v0}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    const/4 v0, 0x0

    .line 111
    iput-boolean v0, p0, Lcom/hozonauto/commonbase/rhelper/rounded/RoundDrawable;->mRebuildShader:Z

    .line 114
    :cond_1a
    iget-boolean v0, p0, Lcom/hozonauto/commonbase/rhelper/rounded/RoundDrawable;->mCircle:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_98

    .line 116
    iget-object v0, p0, Lcom/hozonauto/commonbase/rhelper/rounded/RoundDrawable;->mDrawableRect:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->width()F

    move-result v0

    const/high16 v2, 0x40000000    # 2.0f

    div-float/2addr v0, v2

    iget-object v3, p0, Lcom/hozonauto/commonbase/rhelper/rounded/RoundDrawable;->mDrawableRect:Landroid/graphics/RectF;

    iget v4, v3, Landroid/graphics/RectF;->left:F

    add-float/2addr v0, v4

    .line 117
    invoke-virtual {v3}, Landroid/graphics/RectF;->height()F

    move-result v3

    div-float/2addr v3, v2

    iget-object v4, p0, Lcom/hozonauto/commonbase/rhelper/rounded/RoundDrawable;->mDrawableRect:Landroid/graphics/RectF;

    iget v5, v4, Landroid/graphics/RectF;->top:F

    add-float/2addr v3, v5

    .line 118
    invoke-virtual {v4}, Landroid/graphics/RectF;->width()F

    move-result v4

    div-float/2addr v4, v2

    .line 119
    iget-object v5, p0, Lcom/hozonauto/commonbase/rhelper/rounded/RoundDrawable;->mDrawableRect:Landroid/graphics/RectF;

    invoke-virtual {v5}, Landroid/graphics/RectF;->height()F

    move-result v5

    div-float/2addr v5, v2

    .line 120
    invoke-static {v4, v5}, Ljava/lang/Math;->min(FF)F

    move-result v4

    .line 121
    iget v5, p0, Lcom/hozonauto/commonbase/rhelper/rounded/RoundDrawable;->mBitmapHeight:I

    iget v6, p0, Lcom/hozonauto/commonbase/rhelper/rounded/RoundDrawable;->mBitmapWidth:I

    invoke-static {v5, v6}, Ljava/lang/Math;->min(II)I

    move-result v5

    int-to-float v5, v5

    .line 122
    invoke-static {v5, v4}, Ljava/lang/Math;->min(FF)F

    move-result v4

    .line 123
    iget-object v5, p0, Lcom/hozonauto/commonbase/rhelper/rounded/RoundDrawable;->mBitmapPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v3, v4, v5}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 125
    iget v0, p0, Lcom/hozonauto/commonbase/rhelper/rounded/RoundDrawable;->mBorderWidth:F

    cmpl-float v0, v0, v1

    if-lez v0, :cond_b2

    .line 126
    iget-object v0, p0, Lcom/hozonauto/commonbase/rhelper/rounded/RoundDrawable;->mBorderRect:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->width()F

    move-result v0

    div-float/2addr v0, v2

    iget-object v1, p0, Lcom/hozonauto/commonbase/rhelper/rounded/RoundDrawable;->mBorderRect:Landroid/graphics/RectF;

    iget v3, v1, Landroid/graphics/RectF;->left:F

    add-float/2addr v0, v3

    .line 127
    invoke-virtual {v1}, Landroid/graphics/RectF;->height()F

    move-result v1

    div-float/2addr v1, v2

    iget-object v3, p0, Lcom/hozonauto/commonbase/rhelper/rounded/RoundDrawable;->mBorderRect:Landroid/graphics/RectF;

    iget v4, v3, Landroid/graphics/RectF;->top:F

    add-float/2addr v1, v4

    .line 128
    invoke-virtual {v3}, Landroid/graphics/RectF;->width()F

    move-result v3

    div-float/2addr v3, v2

    .line 129
    iget-object v4, p0, Lcom/hozonauto/commonbase/rhelper/rounded/RoundDrawable;->mBorderRect:Landroid/graphics/RectF;

    invoke-virtual {v4}, Landroid/graphics/RectF;->height()F

    move-result v4

    div-float/2addr v4, v2

    .line 130
    invoke-static {v3, v4}, Ljava/lang/Math;->min(FF)F

    move-result v2

    .line 131
    iget v3, p0, Lcom/hozonauto/commonbase/rhelper/rounded/RoundDrawable;->mBitmapHeight:I

    iget v4, p0, Lcom/hozonauto/commonbase/rhelper/rounded/RoundDrawable;->mBitmapWidth:I

    invoke-static {v3, v4}, Ljava/lang/Math;->min(II)I

    move-result v3

    int-to-float v3, v3

    .line 132
    invoke-static {v3, v2}, Ljava/lang/Math;->min(FF)F

    move-result v2

    .line 133
    iget-object v3, p0, Lcom/hozonauto/commonbase/rhelper/rounded/RoundDrawable;->mBorderPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1, v2, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    goto :goto_b2

    .line 136
    :cond_98
    invoke-direct {p0}, Lcom/hozonauto/commonbase/rhelper/rounded/RoundDrawable;->updateDrawablePath()V

    .line 137
    iget-object v0, p0, Lcom/hozonauto/commonbase/rhelper/rounded/RoundDrawable;->mPath:Landroid/graphics/Path;

    iget-object v2, p0, Lcom/hozonauto/commonbase/rhelper/rounded/RoundDrawable;->mBitmapPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v2}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 138
    iget v0, p0, Lcom/hozonauto/commonbase/rhelper/rounded/RoundDrawable;->mBorderWidth:F

    cmpl-float v0, v0, v1

    if-lez v0, :cond_b2

    .line 139
    invoke-direct {p0}, Lcom/hozonauto/commonbase/rhelper/rounded/RoundDrawable;->updateBorderPath()V

    .line 140
    iget-object v0, p0, Lcom/hozonauto/commonbase/rhelper/rounded/RoundDrawable;->mPath:Landroid/graphics/Path;

    iget-object v1, p0, Lcom/hozonauto/commonbase/rhelper/rounded/RoundDrawable;->mBorderPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    :cond_b2
    :goto_b2
    return-void
.end method

.method public getOpacity()I
    .registers 2

    const/4 v0, -0x3

    return v0
.end method

.method protected onBoundsChange(Landroid/graphics/Rect;)V
    .registers 3

    .line 81
    invoke-super {p0, p1}, Landroid/graphics/drawable/Drawable;->onBoundsChange(Landroid/graphics/Rect;)V

    .line 82
    iget-object v0, p0, Lcom/hozonauto/commonbase/rhelper/rounded/RoundDrawable;->mBoundsFinal:Landroid/graphics/RectF;

    invoke-virtual {v0, p1}, Landroid/graphics/RectF;->set(Landroid/graphics/Rect;)V

    .line 83
    invoke-direct {p0}, Lcom/hozonauto/commonbase/rhelper/rounded/RoundDrawable;->updateShaderMatrix()V

    .line 84
    invoke-direct {p0}, Lcom/hozonauto/commonbase/rhelper/rounded/RoundDrawable;->updateConner()V

    return-void
.end method

.method public setAlpha(I)V
    .registers 3

    .line 89
    iget-object v0, p0, Lcom/hozonauto/commonbase/rhelper/rounded/RoundDrawable;->mBitmapPaint:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 90
    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->invalidateSelf()V

    return-void
.end method

.method public setColorFilter(Landroid/graphics/ColorFilter;)V
    .registers 3
    .param p1    # Landroid/graphics/ColorFilter;
        .annotation build Landroidx/annotation/Nullable;
        .end annotation
    .end param

    .line 95
    iget-object v0, p0, Lcom/hozonauto/commonbase/rhelper/rounded/RoundDrawable;->mBitmapPaint:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    .line 96
    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->invalidateSelf()V

    return-void
.end method

.method public setParams(Landroid/widget/ImageView$ScaleType;FIZFFFFF)V
    .registers 11

    if-nez p1, :cond_4

    .line 300
    sget-object p1, Landroid/widget/ImageView$ScaleType;->FIT_CENTER:Landroid/widget/ImageView$ScaleType;

    .line 302
    :cond_4
    iget-object v0, p0, Lcom/hozonauto/commonbase/rhelper/rounded/RoundDrawable;->mScaleType:Landroid/widget/ImageView$ScaleType;

    if-eq v0, p1, :cond_a

    .line 303
    iput-object p1, p0, Lcom/hozonauto/commonbase/rhelper/rounded/RoundDrawable;->mScaleType:Landroid/widget/ImageView$ScaleType;

    .line 307
    :cond_a
    iput p2, p0, Lcom/hozonauto/commonbase/rhelper/rounded/RoundDrawable;->mBorderWidth:F

    .line 309
    iput p3, p0, Lcom/hozonauto/commonbase/rhelper/rounded/RoundDrawable;->mBorderColor:I

    .line 310
    invoke-direct {p0}, Lcom/hozonauto/commonbase/rhelper/rounded/RoundDrawable;->updateBorder()V

    .line 313
    iput-boolean p4, p0, Lcom/hozonauto/commonbase/rhelper/rounded/RoundDrawable;->mCircle:Z

    .line 316
    iput p5, p0, Lcom/hozonauto/commonbase/rhelper/rounded/RoundDrawable;->mCorner:F

    .line 317
    iput p6, p0, Lcom/hozonauto/commonbase/rhelper/rounded/RoundDrawable;->mCornerTopLeft:F

    .line 318
    iput p7, p0, Lcom/hozonauto/commonbase/rhelper/rounded/RoundDrawable;->mCornerTopRight:F

    .line 319
    iput p8, p0, Lcom/hozonauto/commonbase/rhelper/rounded/RoundDrawable;->mCornerBottomLeft:F

    .line 320
    iput p9, p0, Lcom/hozonauto/commonbase/rhelper/rounded/RoundDrawable;->mCornerBottomRight:F

    .line 321
    invoke-direct {p0}, Lcom/hozonauto/commonbase/rhelper/rounded/RoundDrawable;->updateConner()V

    .line 324
    invoke-direct {p0}, Lcom/hozonauto/commonbase/rhelper/rounded/RoundDrawable;->updateShaderMatrix()V

    .line 325
    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->invalidateSelf()V

    return-void
.end method
