.class public Lcom/hozonauto/widget/HorizontalProgress;
.super Landroid/view/View;
.source "HorizontalProgress.java"


# instance fields
.field private bgGradient:Landroid/graphics/LinearGradient;

.field private configChangedUtils:Lcom/hozonauto/widget/utils/ConfigChangedUtils;

.field private isDownFail:Z

.field private mContentDescription:Ljava/lang/String;

.field private final mContext:Landroid/content/Context;

.field private mMaxProgress:F

.field private mPaint:Landroid/graphics/Paint;

.field private mProgress:F

.field private mSize:I

.field private pMode:Ljava/lang/String;

.field private pPaint:Landroid/graphics/Paint;

.field private pWidth:I

.field private progressGradient:Landroid/graphics/LinearGradient;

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

    .line 61
    invoke-direct {p0, p1, v0}, Lcom/hozonauto/widget/HorizontalProgress;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 5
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

    .line 65
    invoke-direct {p0, p1, p2}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/4 v0, 0x0

    .line 47
    iput-boolean v0, p0, Lcom/hozonauto/widget/HorizontalProgress;->isDownFail:Z

    const-string v0, ""

    .line 56
    iput-object v0, p0, Lcom/hozonauto/widget/HorizontalProgress;->mContentDescription:Ljava/lang/String;

    .line 66
    new-instance v0, Lcom/hozonauto/widget/utils/ConfigChangedUtils;

    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/hozonauto/widget/utils/ConfigChangedUtils;-><init>(Landroid/content/res/Configuration;)V

    iput-object v0, p0, Lcom/hozonauto/widget/HorizontalProgress;->configChangedUtils:Lcom/hozonauto/widget/utils/ConfigChangedUtils;

    .line 67
    iput-object p1, p0, Lcom/hozonauto/widget/HorizontalProgress;->mContext:Landroid/content/Context;

    .line 68
    invoke-direct {p0}, Lcom/hozonauto/widget/HorizontalProgress;->initDefault()V

    .line 69
    invoke-direct {p0, p2}, Lcom/hozonauto/widget/HorizontalProgress;->initAttrs(Landroid/util/AttributeSet;)V

    .line 70
    invoke-direct {p0}, Lcom/hozonauto/widget/HorizontalProgress;->initGradient()V

    .line 71
    invoke-direct {p0}, Lcom/hozonauto/widget/HorizontalProgress;->initPaint()V

    return-void
.end method

.method private initAttrs(Landroid/util/AttributeSet;)V
    .registers 5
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

    .line 86
    :cond_3
    iget-object v0, p0, Lcom/hozonauto/widget/HorizontalProgress;->mContext:Landroid/content/Context;

    sget-object v1, Lcom/hozon/R$styleable;->HorizontalProgress:[I

    invoke-virtual {v0, p1, v1}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object p1

    .line 87
    sget v0, Lcom/hozon/R$styleable;->HorizontalProgress_hz_progress_mode:I

    invoke-virtual {p1, v0}, Landroid/content/res/TypedArray;->getString(I)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/widget/HorizontalProgress;->pMode:Ljava/lang/String;

    .line 88
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const-string v1, "1"

    if-eqz v0, :cond_1d

    move-object v0, v1

    goto :goto_1f

    :cond_1d
    const-string v0, "0"

    :goto_1f
    iput-object v0, p0, Lcom/hozonauto/widget/HorizontalProgress;->pMode:Ljava/lang/String;

    .line 89
    iget-object v2, p0, Lcom/hozonauto/widget/HorizontalProgress;->mContext:Landroid/content/Context;

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2c

    const/high16 v0, 0x43b90000    # 370.0f

    goto :goto_2e

    :cond_2c
    const/high16 v0, 0x44610000    # 900.0f

    :goto_2e
    invoke-static {v2, v0}, Lcom/hozonauto/widget/utils/LibUtils;->dpToPx(Landroid/content/Context;F)I

    move-result v0

    iput v0, p0, Lcom/hozonauto/widget/HorizontalProgress;->pWidth:I

    .line 90
    sget v0, Lcom/hozon/R$styleable;->CircleProgressView_hz_maxProgress:I

    const/high16 v1, 0x42c80000    # 100.0f

    invoke-virtual {p1, v0, v1}, Landroid/content/res/TypedArray;->getFloat(IF)F

    move-result v0

    iput v0, p0, Lcom/hozonauto/widget/HorizontalProgress;->mMaxProgress:F

    .line 91
    sget v0, Lcom/hozon/R$styleable;->CircleProgressView_hz_progress:I

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/content/res/TypedArray;->getFloat(IF)F

    move-result v0

    iput v0, p0, Lcom/hozonauto/widget/HorizontalProgress;->mProgress:F

    .line 92
    invoke-virtual {p0}, Landroid/view/View;->getContentDescription()Ljava/lang/CharSequence;

    move-result-object v0

    if-eqz v0, :cond_57

    .line 93
    invoke-virtual {p0}, Landroid/view/View;->getContentDescription()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/widget/HorizontalProgress;->mContentDescription:Ljava/lang/String;

    .line 95
    :cond_57
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/hozonauto/widget/HorizontalProgress;->mContentDescription:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "$HozonWidget_HorizontalProgress"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Landroid/view/View;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 96
    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    return-void
.end method

.method private initDefault()V
    .registers 3

    const-string v0, "1"

    .line 75
    iput-object v0, p0, Lcom/hozonauto/widget/HorizontalProgress;->pMode:Ljava/lang/String;

    .line 76
    iget-object v0, p0, Lcom/hozonauto/widget/HorizontalProgress;->mContext:Landroid/content/Context;

    const/high16 v1, 0x43b90000    # 370.0f

    invoke-static {v0, v1}, Lcom/hozonauto/widget/utils/LibUtils;->dpToPx(Landroid/content/Context;F)I

    move-result v0

    iput v0, p0, Lcom/hozonauto/widget/HorizontalProgress;->pWidth:I

    const/high16 v0, 0x42c80000    # 100.0f

    .line 77
    iput v0, p0, Lcom/hozonauto/widget/HorizontalProgress;->mMaxProgress:F

    const/4 v0, 0x0

    .line 78
    iput v0, p0, Lcom/hozonauto/widget/HorizontalProgress;->mProgress:F

    .line 79
    iget-object v0, p0, Lcom/hozonauto/widget/HorizontalProgress;->mContext:Landroid/content/Context;

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lcom/hozon/utils/ScreenUtils;->isLandProduct(Landroid/content/Context;)Z

    move-result v1

    if-eqz v1, :cond_24

    const/high16 v1, 0x41400000    # 12.0f

    goto :goto_26

    :cond_24
    const/high16 v1, 0x41a00000    # 20.0f

    :goto_26
    invoke-static {v0, v1}, Lcom/hozonauto/widget/utils/LibUtils;->dpToPx(Landroid/content/Context;F)I

    move-result v0

    iput v0, p0, Lcom/hozonauto/widget/HorizontalProgress;->mSize:I

    return-void
.end method

.method private initGradient()V
    .registers 22

    move-object/from16 v0, p0

    .line 101
    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    sget v2, Lcom/hozon/R$drawable;->neutral_color_background_surface_secondary:I

    invoke-static {v1, v2}, Landroidx/core/content/ContextCompat;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    check-cast v1, Landroid/graphics/drawable/GradientDrawable;

    .line 102
    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    sget v3, Lcom/hozon/R$drawable;->brand_color_brand_default:I

    invoke-static {v2, v3}, Landroidx/core/content/ContextCompat;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v2

    check-cast v2, Landroid/graphics/drawable/GradientDrawable;

    .line 104
    invoke-virtual {v2}, Landroid/graphics/drawable/GradientDrawable;->getColors()[I

    move-result-object v8

    const/4 v11, 0x2

    const/4 v12, 0x3

    if-eqz v8, :cond_42

    .line 107
    array-length v2, v8

    if-ne v2, v12, :cond_2b

    new-array v2, v12, [F

    .line 108
    fill-array-data v2, :array_a2

    goto :goto_30

    :cond_2b
    new-array v2, v11, [F

    .line 110
    fill-array-data v2, :array_ac

    :goto_30
    move-object v9, v2

    .line 112
    new-instance v2, Landroid/graphics/LinearGradient;

    const/4 v4, 0x0

    const/4 v5, 0x0

    iget v3, v0, Lcom/hozonauto/widget/HorizontalProgress;->pWidth:I

    int-to-float v6, v3

    const/4 v7, 0x0

    sget-object v10, Landroid/graphics/Shader$TileMode;->MIRROR:Landroid/graphics/Shader$TileMode;

    move-object v3, v2

    invoke-direct/range {v3 .. v10}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    iput-object v2, v0, Lcom/hozonauto/widget/HorizontalProgress;->progressGradient:Landroid/graphics/LinearGradient;

    goto :goto_5b

    .line 114
    :cond_42
    invoke-virtual {v2}, Landroid/graphics/drawable/GradientDrawable;->getColor()Landroid/content/res/ColorStateList;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/ColorStateList;->getDefaultColor()I

    move-result v9

    .line 115
    new-instance v2, Landroid/graphics/LinearGradient;

    const/4 v4, 0x0

    const/4 v5, 0x0

    iget v3, v0, Lcom/hozonauto/widget/HorizontalProgress;->pWidth:I

    int-to-float v6, v3

    const/4 v7, 0x0

    sget-object v10, Landroid/graphics/Shader$TileMode;->MIRROR:Landroid/graphics/Shader$TileMode;

    move-object v3, v2

    move v8, v9

    invoke-direct/range {v3 .. v10}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    iput-object v2, v0, Lcom/hozonauto/widget/HorizontalProgress;->progressGradient:Landroid/graphics/LinearGradient;

    .line 119
    :goto_5b
    invoke-virtual {v1}, Landroid/graphics/drawable/GradientDrawable;->getColors()[I

    move-result-object v2

    if-eqz v2, :cond_87

    .line 122
    array-length v1, v2

    if-ne v1, v12, :cond_6a

    new-array v1, v12, [F

    .line 123
    fill-array-data v1, :array_b4

    goto :goto_6f

    :cond_6a
    new-array v1, v11, [F

    .line 125
    fill-array-data v1, :array_be

    :goto_6f
    move-object/from16 v19, v1

    .line 127
    new-instance v1, Landroid/graphics/LinearGradient;

    const/4 v14, 0x0

    const/4 v15, 0x0

    iget v3, v0, Lcom/hozonauto/widget/HorizontalProgress;->pWidth:I

    int-to-float v3, v3

    const/16 v17, 0x0

    sget-object v20, Landroid/graphics/Shader$TileMode;->MIRROR:Landroid/graphics/Shader$TileMode;

    move-object v13, v1

    move/from16 v16, v3

    move-object/from16 v18, v2

    invoke-direct/range {v13 .. v20}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    iput-object v1, v0, Lcom/hozonauto/widget/HorizontalProgress;->bgGradient:Landroid/graphics/LinearGradient;

    goto :goto_a0

    .line 129
    :cond_87
    invoke-virtual {v1}, Landroid/graphics/drawable/GradientDrawable;->getColor()Landroid/content/res/ColorStateList;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/ColorStateList;->getDefaultColor()I

    move-result v8

    .line 130
    new-instance v1, Landroid/graphics/LinearGradient;

    const/4 v3, 0x0

    const/4 v4, 0x0

    iget v2, v0, Lcom/hozonauto/widget/HorizontalProgress;->pWidth:I

    int-to-float v5, v2

    const/4 v6, 0x0

    sget-object v9, Landroid/graphics/Shader$TileMode;->MIRROR:Landroid/graphics/Shader$TileMode;

    move-object v2, v1

    move v7, v8

    invoke-direct/range {v2 .. v9}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    iput-object v1, v0, Lcom/hozonauto/widget/HorizontalProgress;->bgGradient:Landroid/graphics/LinearGradient;

    :goto_a0
    return-void

    nop

    :array_a2
    .array-data 4
        0x0
        0x3f000000    # 0.5f
        0x3f800000    # 1.0f
    .end array-data

    :array_ac
    .array-data 4
        0x0
        0x3f800000    # 1.0f
    .end array-data

    :array_b4
    .array-data 4
        0x0
        0x3f000000    # 0.5f
        0x3f800000    # 1.0f
    .end array-data

    :array_be
    .array-data 4
        0x0
        0x3f800000    # 1.0f
    .end array-data
.end method

.method private initPaint()V
    .registers 4

    .line 141
    iget-object v0, p0, Lcom/hozonauto/widget/HorizontalProgress;->mPaint:Landroid/graphics/Paint;

    if-nez v0, :cond_b

    .line 142
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    iput-object v0, p0, Lcom/hozonauto/widget/HorizontalProgress;->mPaint:Landroid/graphics/Paint;

    .line 144
    :cond_b
    iget-object v0, p0, Lcom/hozonauto/widget/HorizontalProgress;->mPaint:Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 145
    iget-object v0, p0, Lcom/hozonauto/widget/HorizontalProgress;->mPaint:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 146
    iget-object v0, p0, Lcom/hozonauto/widget/HorizontalProgress;->mPaint:Landroid/graphics/Paint;

    iget-object v2, p0, Lcom/hozonauto/widget/HorizontalProgress;->bgGradient:Landroid/graphics/LinearGradient;

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 147
    iget-object v0, p0, Lcom/hozonauto/widget/HorizontalProgress;->mPaint:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 148
    iget-object v0, p0, Lcom/hozonauto/widget/HorizontalProgress;->mPaint:Landroid/graphics/Paint;

    iget v2, p0, Lcom/hozonauto/widget/HorizontalProgress;->mSize:I

    int-to-float v2, v2

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 150
    iget-object v0, p0, Lcom/hozonauto/widget/HorizontalProgress;->pPaint:Landroid/graphics/Paint;

    if-nez v0, :cond_39

    .line 151
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    iput-object v0, p0, Lcom/hozonauto/widget/HorizontalProgress;->pPaint:Landroid/graphics/Paint;

    .line 153
    :cond_39
    iget-object v0, p0, Lcom/hozonauto/widget/HorizontalProgress;->pPaint:Landroid/graphics/Paint;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 154
    iget-object v0, p0, Lcom/hozonauto/widget/HorizontalProgress;->pPaint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 155
    iget-object v0, p0, Lcom/hozonauto/widget/HorizontalProgress;->pPaint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 156
    iget-object v0, p0, Lcom/hozonauto/widget/HorizontalProgress;->pPaint:Landroid/graphics/Paint;

    iget v1, p0, Lcom/hozonauto/widget/HorizontalProgress;->mSize:I

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 157
    iget-object v0, p0, Lcom/hozonauto/widget/HorizontalProgress;->pPaint:Landroid/graphics/Paint;

    iget-object v1, p0, Lcom/hozonauto/widget/HorizontalProgress;->progressGradient:Landroid/graphics/LinearGradient;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    return-void
.end method


# virtual methods
.method public getProgress()F
    .registers 2

    .line 229
    iget v0, p0, Lcom/hozonauto/widget/HorizontalProgress;->mProgress:F

    return v0
.end method

.method public synthetic lambda$setProgress$0$HorizontalProgress(Landroid/animation/ValueAnimator;)V
    .registers 3

    .line 218
    iget-object v0, p0, Lcom/hozonauto/widget/HorizontalProgress;->valueAnimator:Landroid/animation/ValueAnimator;

    if-nez v0, :cond_5

    return-void

    .line 219
    :cond_5
    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Float;

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    iput p1, p0, Lcom/hozonauto/widget/HorizontalProgress;->mProgress:F

    .line 220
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

    .line 262
    invoke-super {p0, p1}, Landroid/view/View;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    .line 263
    iget-object v0, p0, Lcom/hozonauto/widget/HorizontalProgress;->configChangedUtils:Lcom/hozonauto/widget/utils/ConfigChangedUtils;

    invoke-virtual {v0, p1}, Lcom/hozonauto/widget/utils/ConfigChangedUtils;->isThemeChanged(Landroid/content/res/Configuration;)Z

    move-result p1

    if-eqz p1, :cond_14

    .line 264
    invoke-direct {p0}, Lcom/hozonauto/widget/HorizontalProgress;->initGradient()V

    .line 265
    invoke-direct {p0}, Lcom/hozonauto/widget/HorizontalProgress;->initPaint()V

    .line 266
    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    :cond_14
    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .registers 10
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "canvas"
        }
    .end annotation

    .line 177
    invoke-super {p0, p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    .line 178
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    .line 180
    iget v0, p0, Lcom/hozonauto/widget/HorizontalProgress;->mSize:I

    int-to-float v0, v0

    const/high16 v1, 0x40000000    # 2.0f

    div-float/2addr v0, v1

    .line 181
    iget v1, p0, Lcom/hozonauto/widget/HorizontalProgress;->pWidth:I

    int-to-float v1, v1

    sub-float v5, v1, v0

    iget-object v7, p0, Lcom/hozonauto/widget/HorizontalProgress;->mPaint:Landroid/graphics/Paint;

    move-object v2, p1

    move v3, v0

    move v4, v0

    move v6, v0

    invoke-virtual/range {v2 .. v7}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 182
    iget v1, p0, Lcom/hozonauto/widget/HorizontalProgress;->mMaxProgress:F

    const/4 v2, 0x0

    cmpl-float v3, v1, v2

    if-nez v3, :cond_23

    move v3, v2

    goto :goto_26

    :cond_23
    iget v3, p0, Lcom/hozonauto/widget/HorizontalProgress;->mProgress:F

    div-float/2addr v3, v1

    :goto_26
    cmpl-float v1, v3, v2

    if-lez v1, :cond_3c

    .line 184
    iget v1, p0, Lcom/hozonauto/widget/HorizontalProgress;->pWidth:I

    int-to-float v1, v1

    sub-float/2addr v1, v0

    mul-float/2addr v3, v1

    invoke-static {v0, v3}, Ljava/lang/Math;->max(FF)F

    move-result v5

    iget-object v7, p0, Lcom/hozonauto/widget/HorizontalProgress;->pPaint:Landroid/graphics/Paint;

    move-object v2, p1

    move v3, v0

    move v4, v0

    move v6, v0

    invoke-virtual/range {v2 .. v7}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 187
    :cond_3c
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    return-void
.end method

.method protected onMeasure(II)V
    .registers 5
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

    .line 162
    invoke-super {p0, p1, p2}, Landroid/view/View;->onMeasure(II)V

    .line 163
    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getMode(I)I

    move-result p1

    const-string p2, "HorizontalProgress"

    const/high16 v0, -0x80000000

    if-ne p1, v0, :cond_13

    const-string v0, "mWidthMode is AT_MOST:"

    .line 165
    invoke-static {p2, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_25

    :cond_13
    const/high16 v0, 0x40000000    # 2.0f

    if-ne p1, v0, :cond_25

    const-string v0, "mWidthMode is EXACTLY:"

    .line 167
    invoke-static {p2, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 168
    invoke-virtual {p0}, Landroid/view/View;->getMeasuredWidth()I

    move-result v0

    iput v0, p0, Lcom/hozonauto/widget/HorizontalProgress;->pWidth:I

    .line 169
    invoke-direct {p0}, Lcom/hozonauto/widget/HorizontalProgress;->initGradient()V

    .line 171
    :cond_25
    :goto_25
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onMeasure--mWidthMode:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " pWidth:"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p1, p0, Lcom/hozonauto/widget/HorizontalProgress;->pWidth:I

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p2, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 172
    iget p1, p0, Lcom/hozonauto/widget/HorizontalProgress;->pWidth:I

    iget p2, p0, Lcom/hozonauto/widget/HorizontalProgress;->mSize:I

    invoke-virtual {p0, p1, p2}, Landroid/view/View;->setMeasuredDimension(II)V

    return-void
.end method

.method public setMaxPro(F)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "maxPro"
        }
    .end annotation

    .line 198
    iget v0, p0, Lcom/hozonauto/widget/HorizontalProgress;->mMaxProgress:F

    cmpl-float v0, v0, p1

    if-nez v0, :cond_7

    return-void

    .line 199
    :cond_7
    iput p1, p0, Lcom/hozonauto/widget/HorizontalProgress;->mMaxProgress:F

    .line 200
    iget p1, p0, Lcom/hozonauto/widget/HorizontalProgress;->mProgress:F

    const/4 v0, 0x0

    cmpl-float p1, p1, v0

    if-lez p1, :cond_13

    .line 201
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
            "progress"
        }
    .end annotation

    .line 206
    iget-boolean v0, p0, Lcom/hozonauto/widget/HorizontalProgress;->isDownFail:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_7

    .line 207
    iput-boolean v1, p0, Lcom/hozonauto/widget/HorizontalProgress;->isDownFail:Z

    .line 209
    :cond_7
    iget v0, p0, Lcom/hozonauto/widget/HorizontalProgress;->mMaxProgress:F

    const/4 v2, 0x0

    cmpl-float v2, v0, v2

    if-eqz v2, :cond_58

    iget v2, p0, Lcom/hozonauto/widget/HorizontalProgress;->mProgress:F

    cmpl-float v2, p1, v2

    if-nez v2, :cond_15

    goto :goto_58

    :cond_15
    cmpl-float v2, p1, v0

    if-lez v2, :cond_1a

    move p1, v0

    .line 213
    :cond_1a
    iget-object v0, p0, Lcom/hozonauto/widget/HorizontalProgress;->valueAnimator:Landroid/animation/ValueAnimator;

    const/4 v2, 0x1

    const/4 v3, 0x2

    if-nez v0, :cond_48

    new-array v0, v3, [F

    .line 214
    iget v3, p0, Lcom/hozonauto/widget/HorizontalProgress;->mProgress:F

    aput v3, v0, v1

    aput p1, v0, v2

    invoke-static {v0}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object p1

    iput-object p1, p0, Lcom/hozonauto/widget/HorizontalProgress;->valueAnimator:Landroid/animation/ValueAnimator;

    const-wide/16 v0, 0x12c

    .line 215
    invoke-virtual {p1, v0, v1}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 216
    iget-object p1, p0, Lcom/hozonauto/widget/HorizontalProgress;->valueAnimator:Landroid/animation/ValueAnimator;

    new-instance v0, Landroid/view/animation/LinearInterpolator;

    invoke-direct {v0}, Landroid/view/animation/LinearInterpolator;-><init>()V

    invoke-virtual {p1, v0}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 217
    iget-object p1, p0, Lcom/hozonauto/widget/HorizontalProgress;->valueAnimator:Landroid/animation/ValueAnimator;

    new-instance v0, Lcom/hozonauto/widget/-$$Lambda$HorizontalProgress$UT1j0oUyG3tXOXZEZBW5ZccYiD4;

    invoke-direct {v0, p0}, Lcom/hozonauto/widget/-$$Lambda$HorizontalProgress$UT1j0oUyG3tXOXZEZBW5ZccYiD4;-><init>(Lcom/hozonauto/widget/HorizontalProgress;)V

    invoke-virtual {p1, v0}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    goto :goto_53

    :cond_48
    new-array v3, v3, [F

    .line 223
    iget v4, p0, Lcom/hozonauto/widget/HorizontalProgress;->mProgress:F

    aput v4, v3, v1

    aput p1, v3, v2

    invoke-virtual {v0, v3}, Landroid/animation/ValueAnimator;->setFloatValues([F)V

    .line 225
    :goto_53
    iget-object p1, p0, Lcom/hozonauto/widget/HorizontalProgress;->valueAnimator:Landroid/animation/ValueAnimator;

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->start()V

    :cond_58
    :goto_58
    return-void
.end method

.method public setProgressMode(Ljava/lang/String;)V
    .registers 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "mode"
        }
    .end annotation

    .line 191
    iput-object p1, p0, Lcom/hozonauto/widget/HorizontalProgress;->pMode:Ljava/lang/String;

    .line 192
    iget-object v0, p0, Lcom/hozonauto/widget/HorizontalProgress;->mContext:Landroid/content/Context;

    const-string v1, "1"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_f

    const/high16 p1, 0x43b90000    # 370.0f

    goto :goto_11

    :cond_f
    const/high16 p1, 0x44610000    # 900.0f

    :goto_11
    invoke-static {v0, p1}, Lcom/hozonauto/widget/utils/LibUtils;->dpToPx(Landroid/content/Context;F)I

    move-result p1

    iput p1, p0, Lcom/hozonauto/widget/HorizontalProgress;->pWidth:I

    .line 193
    invoke-direct {p0}, Lcom/hozonauto/widget/HorizontalProgress;->initGradient()V

    .line 194
    iget-object p1, p0, Lcom/hozonauto/widget/HorizontalProgress;->pPaint:Landroid/graphics/Paint;

    iget-object v0, p0, Lcom/hozonauto/widget/HorizontalProgress;->progressGradient:Landroid/graphics/LinearGradient;

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    return-void
.end method
