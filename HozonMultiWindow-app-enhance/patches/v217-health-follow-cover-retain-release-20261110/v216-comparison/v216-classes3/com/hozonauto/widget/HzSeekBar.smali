.class public Lcom/hozonauto/widget/HzSeekBar;
.super Landroid/view/View;
.source "HzSeekBar.java"


# annotations
.annotation build Landroidx/annotation/Keep;
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/hozonauto/widget/HzSeekBar$OnSeekBarChangeListener;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "HzSeekBar"


# instance fields
.field private final DEFAULT_PROGRESS_MAX:I

.field private configChangedUtils:Lcom/hozonauto/widget/utils/ConfigChangedUtils;

.field private hasDrawBg:Z

.field private mBgBitmap:Landroid/graphics/Bitmap;

.field private mBgPaint:Landroid/graphics/Paint;

.field private mCanDragable:Z

.field private mCirclePaint:Landroid/graphics/Paint;

.field private mContentDescription:Ljava/lang/String;

.field private mContext:Landroid/content/Context;

.field private mCurProgress:I

.field private mCurProgressLineStopX:F

.field private mCurX:F

.field private mDrawX:F

.field private mMaxProgress:I

.field private mMinControlCurX:F

.field private mMinControlProgress:I

.field private mMinProgress:I

.field private mOnSeekBarChangeListener:Lcom/hozonauto/widget/HzSeekBar$OnSeekBarChangeListener;

.field private mPrePrpogress:I

.field private mProgressBarBgColor:I

.field private mProgressBarEndColor:I

.field private mProgressBarHeight:F

.field private mProgressBarStartColor:I

.field private mProgressBgdrawable:Landroid/graphics/drawable/Drawable;

.field private mProgressBitmap:Landroid/graphics/Bitmap;

.field private mProgressPaint:Landroid/graphics/Paint;

.field private mProgressdrawable:Landroid/graphics/drawable/Drawable;

.field private mShadowColor:I

.field private mShadowPaint:Landroid/graphics/Paint;

.field private mStartDragging:Z

.field private mThumbCircleColor:I

.field private mThumbColor:I

.field private mThumbPaint:Landroid/graphics/Paint;

.field private mThumbRadius:I

.field private moveSmallThanMinControl:Z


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

    .line 71
    invoke-direct {p0, p1, v0}, Lcom/hozonauto/widget/HzSeekBar;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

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

    .line 75
    invoke-direct {p0, p1, p2, v0}, Lcom/hozonauto/widget/HzSeekBar;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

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

    .line 80
    invoke-direct {p0, p1, p2, p3}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const/4 p3, 0x0

    .line 56
    iput-boolean p3, p0, Lcom/hozonauto/widget/HzSeekBar;->hasDrawBg:Z

    const/16 v0, -0x64

    .line 59
    iput v0, p0, Lcom/hozonauto/widget/HzSeekBar;->mPrePrpogress:I

    const/high16 v0, -0x3d380000    # -100.0f

    .line 60
    iput v0, p0, Lcom/hozonauto/widget/HzSeekBar;->mCurProgressLineStopX:F

    const/16 v0, 0x64

    .line 61
    iput v0, p0, Lcom/hozonauto/widget/HzSeekBar;->DEFAULT_PROGRESS_MAX:I

    .line 62
    iput-boolean p3, p0, Lcom/hozonauto/widget/HzSeekBar;->mStartDragging:Z

    const/4 v0, 0x1

    .line 63
    iput-boolean v0, p0, Lcom/hozonauto/widget/HzSeekBar;->mCanDragable:Z

    const-string v1, ""

    .line 64
    iput-object v1, p0, Lcom/hozonauto/widget/HzSeekBar;->mContentDescription:Ljava/lang/String;

    .line 65
    iput-boolean p3, p0, Lcom/hozonauto/widget/HzSeekBar;->moveSmallThanMinControl:Z

    .line 81
    new-instance p3, Lcom/hozonauto/widget/utils/ConfigChangedUtils;

    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v1

    invoke-direct {p3, v1}, Lcom/hozonauto/widget/utils/ConfigChangedUtils;-><init>(Landroid/content/res/Configuration;)V

    iput-object p3, p0, Lcom/hozonauto/widget/HzSeekBar;->configChangedUtils:Lcom/hozonauto/widget/utils/ConfigChangedUtils;

    .line 82
    iput-object p1, p0, Lcom/hozonauto/widget/HzSeekBar;->mContext:Landroid/content/Context;

    .line 83
    invoke-direct {p0, p1, p2}, Lcom/hozonauto/widget/HzSeekBar;->initAttrs(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 84
    invoke-direct {p0}, Lcom/hozonauto/widget/HzSeekBar;->initPaint()V

    .line 85
    invoke-virtual {p0, v0}, Landroid/view/View;->setClickable(Z)V

    return-void
.end method

.method private caculateProgress(F)V
    .registers 5
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "x"
        }
    .end annotation

    .line 425
    iget v0, p0, Lcom/hozonauto/widget/HzSeekBar;->mThumbRadius:I

    int-to-float v1, v0

    cmpg-float v1, p1, v1

    if-gtz v1, :cond_8

    int-to-float p1, v0

    .line 428
    :cond_8
    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result v0

    iget v1, p0, Lcom/hozonauto/widget/HzSeekBar;->mThumbRadius:I

    sub-int/2addr v0, v1

    int-to-float v0, v0

    cmpl-float v0, p1, v0

    if-ltz v0, :cond_1c

    .line 429
    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result p1

    iget v0, p0, Lcom/hozonauto/widget/HzSeekBar;->mThumbRadius:I

    sub-int/2addr p1, v0

    int-to-float p1, p1

    .line 434
    :cond_1c
    invoke-direct {p0, p1}, Lcom/hozonauto/widget/HzSeekBar;->getProgress(F)I

    move-result v0

    iput v0, p0, Lcom/hozonauto/widget/HzSeekBar;->mCurProgress:I

    .line 435
    invoke-direct {p0, v0}, Lcom/hozonauto/widget/HzSeekBar;->getDrawX(I)F

    move-result v0

    iput v0, p0, Lcom/hozonauto/widget/HzSeekBar;->mDrawX:F

    .line 436
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "caculateProgress: mCurProgress="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/hozonauto/widget/HzSeekBar;->mCurProgress:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "HzSeekBar"

    invoke-static {v1, v0}, Lcom/hozonauto/widget/utils/ULog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 437
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "caculateProgress: mDrawX="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/hozonauto/widget/HzSeekBar;->mDrawX:F

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/hozonauto/widget/utils/ULog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 440
    iget v0, p0, Lcom/hozonauto/widget/HzSeekBar;->mPrePrpogress:I

    iget v2, p0, Lcom/hozonauto/widget/HzSeekBar;->mCurProgress:I

    if-eq v0, v2, :cond_ca

    .line 441
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "caculateProgress: getWidth="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " x="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string p1, " mThumbRadius="

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p1, p0, Lcom/hozonauto/widget/HzSeekBar;->mThumbRadius:I

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " mMaxProgress = "

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p1, p0, Lcom/hozonauto/widget/HzSeekBar;->mMaxProgress:I

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " mMinProgress="

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p1, p0, Lcom/hozonauto/widget/HzSeekBar;->mMinProgress:I

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " mCurProgress="

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p1, p0, Lcom/hozonauto/widget/HzSeekBar;->mCurProgress:I

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Lcom/hozonauto/widget/utils/ULog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 443
    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    .line 444
    iget-object p1, p0, Lcom/hozonauto/widget/HzSeekBar;->mOnSeekBarChangeListener:Lcom/hozonauto/widget/HzSeekBar$OnSeekBarChangeListener;

    if-eqz p1, :cond_b0

    .line 445
    iget v0, p0, Lcom/hozonauto/widget/HzSeekBar;->mCurProgress:I

    invoke-interface {p1, p0, v0}, Lcom/hozonauto/widget/HzSeekBar$OnSeekBarChangeListener;->onProgressChanged(Landroid/view/View;I)V

    .line 448
    :cond_b0
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "caculateProgress mOnSeekBarChangeListener != null: mCurX="

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v0, p0, Lcom/hozonauto/widget/HzSeekBar;->mCurX:F

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Lcom/hozonauto/widget/utils/ULog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 450
    iget p1, p0, Lcom/hozonauto/widget/HzSeekBar;->mCurProgress:I

    iput p1, p0, Lcom/hozonauto/widget/HzSeekBar;->mPrePrpogress:I

    :cond_ca
    return-void
.end method

.method private getDrawX(I)F
    .registers 5
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "curProgress"
        }
    .end annotation

    .line 216
    iget v0, p0, Lcom/hozonauto/widget/HzSeekBar;->mMaxProgress:I

    iget v1, p0, Lcom/hozonauto/widget/HzSeekBar;->mMinProgress:I

    if-ne v0, v1, :cond_8

    const/4 p1, 0x0

    return p1

    :cond_8
    sub-int/2addr p1, v1

    .line 219
    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result v0

    iget v1, p0, Lcom/hozonauto/widget/HzSeekBar;->mThumbRadius:I

    mul-int/lit8 v2, v1, 0x2

    sub-int/2addr v0, v2

    mul-int/2addr p1, v0

    iget v0, p0, Lcom/hozonauto/widget/HzSeekBar;->mMaxProgress:I

    iget v2, p0, Lcom/hozonauto/widget/HzSeekBar;->mMinProgress:I

    sub-int/2addr v0, v2

    div-int/2addr p1, v0

    add-int/2addr p1, v1

    int-to-float p1, p1

    return p1
.end method

.method private getProgress(F)I
    .registers 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "x"
        }
    .end annotation

    .line 223
    iget v0, p0, Lcom/hozonauto/widget/HzSeekBar;->mThumbRadius:I

    int-to-float v0, v0

    sub-float/2addr p1, v0

    iget v0, p0, Lcom/hozonauto/widget/HzSeekBar;->mMaxProgress:I

    iget v1, p0, Lcom/hozonauto/widget/HzSeekBar;->mMinProgress:I

    sub-int/2addr v0, v1

    int-to-float v0, v0

    mul-float/2addr p1, v0

    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result v0

    iget v1, p0, Lcom/hozonauto/widget/HzSeekBar;->mThumbRadius:I

    mul-int/lit8 v1, v1, 0x2

    sub-int/2addr v0, v1

    int-to-float v0, v0

    div-float/2addr p1, v0

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    iget v0, p0, Lcom/hozonauto/widget/HzSeekBar;->mMinProgress:I

    add-int/2addr p1, v0

    return p1
.end method

.method private initAttrs(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 6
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

    .line 106
    sget-object v0, Lcom/hozon/R$styleable;->HzSeekBarStyle:[I

    invoke-virtual {p1, p2, v0}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object p1

    .line 107
    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    sget v0, Lcom/hozon/R$dimen;->px_4:I

    invoke-virtual {p2, v0}, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I

    move-result p2

    .line 108
    sget v0, Lcom/hozon/R$styleable;->HzSeekBarStyle_hz_progressBarHeight:I

    invoke-virtual {p1, v0, p2}, Landroid/content/res/TypedArray;->getDimensionPixelOffset(II)I

    move-result p2

    int-to-float p2, p2

    iput p2, p0, Lcom/hozonauto/widget/HzSeekBar;->mProgressBarHeight:F

    .line 109
    sget p2, Lcom/hozon/R$styleable;->HzSeekBarStyle_hz_startColor:I

    const/4 v0, -0x1

    invoke-virtual {p1, p2, v0}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result p2

    iput p2, p0, Lcom/hozonauto/widget/HzSeekBar;->mProgressBarStartColor:I

    .line 110
    sget p2, Lcom/hozon/R$styleable;->HzSeekBarStyle_hz_endColor:I

    const v1, -0xffff01

    invoke-virtual {p1, p2, v1}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result p2

    iput p2, p0, Lcom/hozonauto/widget/HzSeekBar;->mProgressBarEndColor:I

    .line 111
    sget p2, Lcom/hozon/R$styleable;->HzSeekBarStyle_hz_progressBarBgColor:I

    const v2, -0xbbbbbc

    invoke-virtual {p1, p2, v2}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result p2

    iput p2, p0, Lcom/hozonauto/widget/HzSeekBar;->mProgressBarBgColor:I

    .line 112
    sget p2, Lcom/hozon/R$styleable;->HzSeekBarStyle_hz_thumbColor:I

    invoke-virtual {p1, p2, v0}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result p2

    iput p2, p0, Lcom/hozonauto/widget/HzSeekBar;->mThumbColor:I

    .line 113
    sget p2, Lcom/hozon/R$styleable;->HzSeekBarStyle_hz_thumbCircleColor:I

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    sget v2, Lcom/hozon/R$color;->com_slider_normal_bar_color:I

    invoke-virtual {v0, v2}, Landroid/content/Context;->getColor(I)I

    move-result v0

    invoke-virtual {p1, p2, v0}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result p2

    iput p2, p0, Lcom/hozonauto/widget/HzSeekBar;->mThumbCircleColor:I

    .line 114
    sget p2, Lcom/hozon/R$styleable;->HzSeekBarStyle_android_shadowColor:I

    invoke-virtual {p1, p2, v1}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result p2

    iput p2, p0, Lcom/hozonauto/widget/HzSeekBar;->mShadowColor:I

    .line 115
    sget p2, Lcom/hozon/R$styleable;->HzSeekBarStyle_android_max:I

    const/16 v0, 0x64

    invoke-virtual {p1, p2, v0}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result p2

    iput p2, p0, Lcom/hozonauto/widget/HzSeekBar;->mMaxProgress:I

    .line 116
    sget p2, Lcom/hozon/R$styleable;->HzSeekBarStyle_android_min:I

    const/4 v0, 0x0

    invoke-virtual {p1, p2, v0}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result p2

    iput p2, p0, Lcom/hozonauto/widget/HzSeekBar;->mMinProgress:I

    .line 117
    sget p2, Lcom/hozon/R$styleable;->HzSeekBarStyle_hz_minControl:I

    invoke-virtual {p1, p2, v0}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result p2

    iput p2, p0, Lcom/hozonauto/widget/HzSeekBar;->mMinControlProgress:I

    .line 118
    sget p2, Lcom/hozon/R$styleable;->HzSeekBarStyle_android_progress:I

    invoke-virtual {p1, p2, v0}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result p2

    iput p2, p0, Lcom/hozonauto/widget/HzSeekBar;->mCurProgress:I

    .line 119
    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    sget v0, Lcom/hozon/R$dimen;->px_5:I

    invoke-virtual {p2, v0}, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I

    move-result p2

    .line 120
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    sget v1, Lcom/hozon/R$drawable;->neutral_color_background_surface_secondary:I

    invoke-static {v0, v1}, Landroidx/core/content/ContextCompat;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/widget/HzSeekBar;->mProgressBgdrawable:Landroid/graphics/drawable/Drawable;

    .line 121
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    sget v1, Lcom/hozon/R$drawable;->brand_color_brand_default:I

    invoke-static {v0, v1}, Landroidx/core/content/ContextCompat;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/widget/HzSeekBar;->mProgressdrawable:Landroid/graphics/drawable/Drawable;

    .line 123
    sget v0, Lcom/hozon/R$styleable;->HzSeekBarStyle_hz_thumbCircleRadius:I

    invoke-virtual {p1, v0, p2}, Landroid/content/res/TypedArray;->getDimensionPixelOffset(II)I

    move-result p2

    iput p2, p0, Lcom/hozonauto/widget/HzSeekBar;->mThumbRadius:I

    .line 124
    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    .line 126
    invoke-virtual {p0}, Landroid/view/View;->getContentDescription()Ljava/lang/CharSequence;

    move-result-object p1

    if-eqz p1, :cond_ba

    .line 127
    invoke-virtual {p0}, Landroid/view/View;->getContentDescription()Ljava/lang/CharSequence;

    move-result-object p1

    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/hozonauto/widget/HzSeekBar;->mContentDescription:Ljava/lang/String;

    .line 129
    :cond_ba
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object p2, p0, Lcom/hozonauto/widget/HzSeekBar;->mContentDescription:Ljava/lang/String;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, "$HozonWidget_HzSeekBar"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/view/View;->setContentDescription(Ljava/lang/CharSequence;)V

    return-void
.end method

.method private initPaint()V
    .registers 4

    const-string v0, "HzSeekBar"

    const-string v1, "initPaint: is called"

    .line 166
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 167
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    iput-object v0, p0, Lcom/hozonauto/widget/HzSeekBar;->mShadowPaint:Landroid/graphics/Paint;

    const/4 v1, 0x1

    .line 168
    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setDither(Z)V

    .line 169
    iget-object v0, p0, Lcom/hozonauto/widget/HzSeekBar;->mShadowPaint:Landroid/graphics/Paint;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 170
    iget-object v0, p0, Lcom/hozonauto/widget/HzSeekBar;->mShadowPaint:Landroid/graphics/Paint;

    iget v2, p0, Lcom/hozonauto/widget/HzSeekBar;->mProgressBarBgColor:I

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 171
    iget-object v0, p0, Lcom/hozonauto/widget/HzSeekBar;->mShadowPaint:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 172
    iget-object v0, p0, Lcom/hozonauto/widget/HzSeekBar;->mShadowPaint:Landroid/graphics/Paint;

    iget v2, p0, Lcom/hozonauto/widget/HzSeekBar;->mProgressBarHeight:F

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 174
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    iput-object v0, p0, Lcom/hozonauto/widget/HzSeekBar;->mBgPaint:Landroid/graphics/Paint;

    .line 175
    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setDither(Z)V

    .line 176
    iget-object v0, p0, Lcom/hozonauto/widget/HzSeekBar;->mBgPaint:Landroid/graphics/Paint;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 177
    iget-object v0, p0, Lcom/hozonauto/widget/HzSeekBar;->mBgPaint:Landroid/graphics/Paint;

    iget v2, p0, Lcom/hozonauto/widget/HzSeekBar;->mProgressBarBgColor:I

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 178
    iget-object v0, p0, Lcom/hozonauto/widget/HzSeekBar;->mBgPaint:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 179
    iget-object v0, p0, Lcom/hozonauto/widget/HzSeekBar;->mBgPaint:Landroid/graphics/Paint;

    iget v2, p0, Lcom/hozonauto/widget/HzSeekBar;->mProgressBarHeight:F

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 181
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    iput-object v0, p0, Lcom/hozonauto/widget/HzSeekBar;->mProgressPaint:Landroid/graphics/Paint;

    .line 182
    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setDither(Z)V

    .line 183
    iget-object v0, p0, Lcom/hozonauto/widget/HzSeekBar;->mProgressPaint:Landroid/graphics/Paint;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 184
    iget-object v0, p0, Lcom/hozonauto/widget/HzSeekBar;->mProgressPaint:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 185
    iget-object v0, p0, Lcom/hozonauto/widget/HzSeekBar;->mProgressPaint:Landroid/graphics/Paint;

    iget v2, p0, Lcom/hozonauto/widget/HzSeekBar;->mProgressBarHeight:F

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 187
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    iput-object v0, p0, Lcom/hozonauto/widget/HzSeekBar;->mThumbPaint:Landroid/graphics/Paint;

    .line 188
    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setDither(Z)V

    .line 189
    iget-object v0, p0, Lcom/hozonauto/widget/HzSeekBar;->mThumbPaint:Landroid/graphics/Paint;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 190
    iget-object v0, p0, Lcom/hozonauto/widget/HzSeekBar;->mThumbPaint:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 191
    iget-object v0, p0, Lcom/hozonauto/widget/HzSeekBar;->mThumbPaint:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 193
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    sget v2, Lcom/hozon/R$color;->white_common:I

    invoke-static {v0, v2}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v0

    iput v0, p0, Lcom/hozonauto/widget/HzSeekBar;->mThumbColor:I

    .line 195
    iget-object v2, p0, Lcom/hozonauto/widget/HzSeekBar;->mThumbPaint:Landroid/graphics/Paint;

    invoke-virtual {v2, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 198
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    iput-object v0, p0, Lcom/hozonauto/widget/HzSeekBar;->mCirclePaint:Landroid/graphics/Paint;

    .line 199
    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setDither(Z)V

    .line 200
    iget-object v0, p0, Lcom/hozonauto/widget/HzSeekBar;->mCirclePaint:Landroid/graphics/Paint;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 201
    iget-object v0, p0, Lcom/hozonauto/widget/HzSeekBar;->mCirclePaint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 202
    iget-object v0, p0, Lcom/hozonauto/widget/HzSeekBar;->mCirclePaint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 203
    iget-object v0, p0, Lcom/hozonauto/widget/HzSeekBar;->mCirclePaint:Landroid/graphics/Paint;

    iget v1, p0, Lcom/hozonauto/widget/HzSeekBar;->mThumbCircleColor:I

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 205
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    sget v1, Lcom/hozon/R$color;->function_color_link_default:I

    invoke-static {v0, v1}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v0

    iput v0, p0, Lcom/hozonauto/widget/HzSeekBar;->mThumbCircleColor:I

    .line 207
    iget-object v0, p0, Lcom/hozonauto/widget/HzSeekBar;->mCirclePaint:Landroid/graphics/Paint;

    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sget v2, Lcom/hozon/R$dimen;->seekbar_cirlce_stroke_width:I

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    return-void
.end method


# virtual methods
.method public getCurrentProgress()I
    .registers 2

    .line 472
    iget v0, p0, Lcom/hozonauto/widget/HzSeekBar;->mCurProgress:I

    return v0
.end method

.method public onConfigurationChanged(Landroid/content/res/Configuration;)V
    .registers 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "newConfig"
        }
    .end annotation

    .line 90
    invoke-super {p0, p1}, Landroid/view/View;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    .line 91
    iget-object v0, p0, Lcom/hozonauto/widget/HzSeekBar;->configChangedUtils:Lcom/hozonauto/widget/utils/ConfigChangedUtils;

    invoke-virtual {v0, p1}, Lcom/hozonauto/widget/utils/ConfigChangedUtils;->isThemeChanged(Landroid/content/res/Configuration;)Z

    move-result p1

    if-eqz p1, :cond_35

    .line 92
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    sget v0, Lcom/hozon/R$drawable;->neutral_color_background_surface_secondary:I

    invoke-static {p1, v0}, Landroidx/core/content/ContextCompat;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    iput-object p1, p0, Lcom/hozonauto/widget/HzSeekBar;->mProgressBgdrawable:Landroid/graphics/drawable/Drawable;

    .line 93
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    sget v0, Lcom/hozon/R$drawable;->brand_color_brand_default:I

    invoke-static {p1, v0}, Landroidx/core/content/ContextCompat;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    iput-object p1, p0, Lcom/hozonauto/widget/HzSeekBar;->mProgressdrawable:Landroid/graphics/drawable/Drawable;

    .line 94
    iget-object p1, p0, Lcom/hozonauto/widget/HzSeekBar;->mProgressBgdrawable:Landroid/graphics/drawable/Drawable;

    invoke-virtual {p0}, Landroid/view/View;->getMeasuredWidth()I

    move-result v0

    iget v1, p0, Lcom/hozonauto/widget/HzSeekBar;->mProgressBarHeight:F

    float-to-int v1, v1

    invoke-static {p1, v0, v1}, Lcom/hozonauto/widget/utils/BitmapUtils;->drawableToBitamp(Landroid/graphics/drawable/Drawable;II)Landroid/graphics/Bitmap;

    move-result-object p1

    iput-object p1, p0, Lcom/hozonauto/widget/HzSeekBar;->mBgBitmap:Landroid/graphics/Bitmap;

    .line 95
    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    :cond_35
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

    const-string v0, "HzSeekBar"

    const-string v1, "onDraw is called"

    .line 256
    invoke-static {v0, v1}, Lcom/hozonauto/widget/utils/ULog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 257
    iget v1, p0, Lcom/hozonauto/widget/HzSeekBar;->mProgressBarHeight:F

    const/high16 v2, 0x40000000    # 2.0f

    div-float/2addr v1, v2

    .line 258
    iget-object v3, p0, Lcom/hozonauto/widget/HzSeekBar;->mShadowPaint:Landroid/graphics/Paint;

    if-nez v3, :cond_11

    return-void

    :cond_11
    const/4 v4, 0x0

    .line 263
    iget v5, p0, Lcom/hozonauto/widget/HzSeekBar;->mShadowColor:I

    const/high16 v6, 0x40800000    # 4.0f

    invoke-virtual {v3, v6, v4, v6, v5}, Landroid/graphics/Paint;->setShadowLayer(FFFI)V

    .line 265
    invoke-virtual {p0}, Landroid/view/View;->getHeight()I

    move-result v3

    div-int/lit8 v3, v3, 0x2

    .line 266
    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    .line 267
    invoke-virtual {p0}, Landroid/view/View;->getHeight()I

    move-result v3

    div-int/lit8 v3, v3, 0x2

    .line 270
    iget-object v3, p0, Lcom/hozonauto/widget/HzSeekBar;->mBgBitmap:Landroid/graphics/Bitmap;

    const/4 v4, 0x0

    if-eqz v3, :cond_74

    .line 271
    new-instance v3, Landroid/graphics/Rect;

    invoke-direct {v3}, Landroid/graphics/Rect;-><init>()V

    .line 272
    iput v4, v3, Landroid/graphics/Rect;->left:I

    .line 273
    iput v4, v3, Landroid/graphics/Rect;->top:I

    .line 274
    iget-object v5, p0, Lcom/hozonauto/widget/HzSeekBar;->mBgBitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v5}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v5

    iput v5, v3, Landroid/graphics/Rect;->right:I

    .line 275
    iget-object v5, p0, Lcom/hozonauto/widget/HzSeekBar;->mBgBitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v5}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v5

    iput v5, v3, Landroid/graphics/Rect;->bottom:I

    .line 276
    new-instance v5, Landroid/graphics/Rect;

    invoke-direct {v5}, Landroid/graphics/Rect;-><init>()V

    .line 277
    iput v4, v5, Landroid/graphics/Rect;->left:I

    .line 278
    invoke-virtual {p0}, Landroid/view/View;->getHeight()I

    move-result v6

    int-to-float v6, v6

    iget v7, p0, Lcom/hozonauto/widget/HzSeekBar;->mProgressBarHeight:F

    sub-float/2addr v6, v7

    float-to-int v6, v6

    div-int/lit8 v6, v6, 0x2

    iput v6, v5, Landroid/graphics/Rect;->top:I

    .line 279
    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result v6

    iput v6, v5, Landroid/graphics/Rect;->right:I

    .line 280
    invoke-virtual {p0}, Landroid/view/View;->getHeight()I

    move-result v6

    int-to-float v6, v6

    iget v7, p0, Lcom/hozonauto/widget/HzSeekBar;->mProgressBarHeight:F

    sub-float/2addr v6, v7

    div-float/2addr v6, v2

    add-float/2addr v6, v7

    float-to-int v6, v6

    iput v6, v5, Landroid/graphics/Rect;->bottom:I

    .line 281
    iget-object v6, p0, Lcom/hozonauto/widget/HzSeekBar;->mBgBitmap:Landroid/graphics/Bitmap;

    iget-object v7, p0, Lcom/hozonauto/widget/HzSeekBar;->mBgPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v6, v3, v5, v7}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/Rect;Landroid/graphics/Paint;)V

    .line 294
    :cond_74
    iget-object v3, p0, Lcom/hozonauto/widget/HzSeekBar;->mProgressPaint:Landroid/graphics/Paint;

    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    sget v6, Lcom/hozon/R$color;->com_progress_normal_bar_color:I

    const/4 v7, 0x0

    invoke-virtual {v5, v6, v7}, Landroid/content/res/Resources;->getColor(ILandroid/content/res/Resources$Theme;)I

    move-result v5

    invoke-virtual {v3, v5}, Landroid/graphics/Paint;->setColor(I)V

    .line 298
    iget v3, p0, Lcom/hozonauto/widget/HzSeekBar;->mDrawX:F

    .line 300
    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result v5

    int-to-float v5, v5

    sub-float/2addr v5, v1

    cmpl-float v5, v3, v5

    if-lez v5, :cond_96

    .line 301
    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result v3

    int-to-float v3, v3

    sub-float/2addr v3, v1

    :cond_96
    cmpl-float v5, v3, v1

    if-lez v5, :cond_14d

    .line 305
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, " onDraw:stopX > startX stopX= "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v0, v5}, Lcom/hozonauto/widget/utils/ULog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 309
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "onDraw: stopX="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v6, "mProgressBarHeight= "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v6, p0, Lcom/hozonauto/widget/HzSeekBar;->mProgressBarHeight:F

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v0, v5}, Lcom/hozonauto/widget/utils/ULog;->d(Ljava/lang/String;Ljava/lang/String;)V

    sub-float v5, v3, v1

    float-to-int v5, v5

    .line 311
    iget v6, p0, Lcom/hozonauto/widget/HzSeekBar;->mProgressBarHeight:F

    float-to-int v6, v6

    if-lez v5, :cond_14d

    if-lez v6, :cond_14d

    .line 313
    iget-object v7, p0, Lcom/hozonauto/widget/HzSeekBar;->mProgressdrawable:Landroid/graphics/drawable/Drawable;

    invoke-static {v7, v5, v6}, Lcom/hozonauto/widget/utils/BitmapUtils;->drawableToBitamp(Landroid/graphics/drawable/Drawable;II)Landroid/graphics/Bitmap;

    move-result-object v5

    iput-object v5, p0, Lcom/hozonauto/widget/HzSeekBar;->mProgressBitmap:Landroid/graphics/Bitmap;

    if-eqz v5, :cond_14d

    .line 315
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "mProgressBitmap.WIDTH="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v6, p0, Lcom/hozonauto/widget/HzSeekBar;->mProgressBitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v6}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, "mProgressBitmap.HEIGHT="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v6, p0, Lcom/hozonauto/widget/HzSeekBar;->mProgressBitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v6}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v0, v5}, Lcom/hozonauto/widget/utils/ULog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 316
    new-instance v5, Landroid/graphics/Rect;

    invoke-direct {v5}, Landroid/graphics/Rect;-><init>()V

    .line 317
    iput v4, v5, Landroid/graphics/Rect;->left:I

    .line 318
    iput v4, v5, Landroid/graphics/Rect;->top:I

    .line 319
    iget-object v6, p0, Lcom/hozonauto/widget/HzSeekBar;->mProgressBitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v6}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v6

    iput v6, v5, Landroid/graphics/Rect;->right:I

    .line 320
    iget-object v6, p0, Lcom/hozonauto/widget/HzSeekBar;->mProgressBitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v6}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v6

    iput v6, v5, Landroid/graphics/Rect;->bottom:I

    .line 321
    new-instance v6, Landroid/graphics/Rect;

    invoke-direct {v6}, Landroid/graphics/Rect;-><init>()V

    .line 322
    iput v4, v6, Landroid/graphics/Rect;->left:I

    .line 323
    invoke-virtual {p0}, Landroid/view/View;->getHeight()I

    move-result v4

    int-to-float v4, v4

    iget v7, p0, Lcom/hozonauto/widget/HzSeekBar;->mProgressBarHeight:F

    sub-float/2addr v4, v7

    float-to-int v4, v4

    div-int/lit8 v4, v4, 0x2

    iput v4, v6, Landroid/graphics/Rect;->top:I

    add-float/2addr v3, v1

    float-to-int v1, v3

    .line 324
    iput v1, v6, Landroid/graphics/Rect;->right:I

    .line 325
    invoke-virtual {p0}, Landroid/view/View;->getHeight()I

    move-result v1

    int-to-float v1, v1

    iget v3, p0, Lcom/hozonauto/widget/HzSeekBar;->mProgressBarHeight:F

    sub-float/2addr v1, v3

    div-float/2addr v1, v2

    add-float/2addr v1, v3

    float-to-int v1, v1

    iput v1, v6, Landroid/graphics/Rect;->bottom:I

    .line 326
    iget-object v1, p0, Lcom/hozonauto/widget/HzSeekBar;->mProgressBitmap:Landroid/graphics/Bitmap;

    iget-object v2, p0, Lcom/hozonauto/widget/HzSeekBar;->mProgressPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v5, v6, v2}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/Rect;Landroid/graphics/Paint;)V

    .line 334
    :cond_14d
    iget v1, p0, Lcom/hozonauto/widget/HzSeekBar;->mDrawX:F

    .line 335
    invoke-virtual {p0}, Landroid/view/View;->getHeight()I

    move-result v2

    div-int/lit8 v2, v2, 0x2

    int-to-float v2, v2

    .line 338
    iget v3, p0, Lcom/hozonauto/widget/HzSeekBar;->mThumbRadius:I

    int-to-float v4, v3

    cmpg-float v4, v1, v4

    if-gez v4, :cond_15e

    int-to-float v1, v3

    .line 342
    :cond_15e
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "onDraw: circleCenterX="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Lcom/hozonauto/widget/utils/ULog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 343
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "onDraw: getWidth()="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Lcom/hozonauto/widget/utils/ULog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 344
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "onDraw: mThumbRadius"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v4, p0, Lcom/hozonauto/widget/HzSeekBar;->mThumbRadius:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Lcom/hozonauto/widget/utils/ULog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 346
    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result v3

    iget v4, p0, Lcom/hozonauto/widget/HzSeekBar;->mThumbRadius:I

    sub-int/2addr v3, v4

    int-to-float v3, v3

    cmpl-float v3, v1, v3

    if-lez v3, :cond_1b9

    const-string v1, "onDraw: circleCenterX > (getWidth() - mThumbRadius)"

    .line 347
    invoke-static {v0, v1}, Lcom/hozonauto/widget/utils/ULog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 348
    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result v0

    iget v1, p0, Lcom/hozonauto/widget/HzSeekBar;->mThumbRadius:I

    sub-int/2addr v0, v1

    int-to-float v1, v0

    .line 354
    :cond_1b9
    iget v0, p0, Lcom/hozonauto/widget/HzSeekBar;->mThumbRadius:I

    int-to-float v0, v0

    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    sget v4, Lcom/hozon/R$dimen;->seekbar_cirlce_stroke_half_width:I

    invoke-virtual {v3, v4}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v3

    sub-float/2addr v0, v3

    iget-object v3, p0, Lcom/hozonauto/widget/HzSeekBar;->mThumbPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v2, v0, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 355
    iget v0, p0, Lcom/hozonauto/widget/HzSeekBar;->mThumbRadius:I

    int-to-float v0, v0

    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    sget v4, Lcom/hozon/R$dimen;->seekbar_cirlce_stroke_half_width:I

    invoke-virtual {v3, v4}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v3

    sub-float/2addr v0, v3

    iget-object v3, p0, Lcom/hozonauto/widget/HzSeekBar;->mCirclePaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v2, v0, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    return-void
.end method

.method protected onLayout(ZIIII)V
    .registers 6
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

    .line 239
    invoke-super/range {p0 .. p5}, Landroid/view/View;->onLayout(ZIIII)V

    .line 241
    iget-object p1, p0, Lcom/hozonauto/widget/HzSeekBar;->mProgressBgdrawable:Landroid/graphics/drawable/Drawable;

    invoke-virtual {p0}, Landroid/view/View;->getMeasuredWidth()I

    move-result p2

    iget p3, p0, Lcom/hozonauto/widget/HzSeekBar;->mProgressBarHeight:F

    float-to-int p3, p3

    invoke-static {p1, p2, p3}, Lcom/hozonauto/widget/utils/BitmapUtils;->drawableToBitamp(Landroid/graphics/drawable/Drawable;II)Landroid/graphics/Bitmap;

    move-result-object p1

    iput-object p1, p0, Lcom/hozonauto/widget/HzSeekBar;->mBgBitmap:Landroid/graphics/Bitmap;

    .line 242
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "onLayout: mCurProgress ="

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p2, p0, Lcom/hozonauto/widget/HzSeekBar;->mCurProgress:I

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "HzSeekBar"

    invoke-static {p2, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 243
    iget p1, p0, Lcom/hozonauto/widget/HzSeekBar;->mCurProgress:I

    invoke-direct {p0, p1}, Lcom/hozonauto/widget/HzSeekBar;->getDrawX(I)F

    move-result p1

    iput p1, p0, Lcom/hozonauto/widget/HzSeekBar;->mDrawX:F

    .line 244
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "onLayout: mDrawX ="

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p3, p0, Lcom/hozonauto/widget/HzSeekBar;->mDrawX:F

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p2, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 245
    iget p1, p0, Lcom/hozonauto/widget/HzSeekBar;->mMinControlProgress:I

    invoke-direct {p0, p1}, Lcom/hozonauto/widget/HzSeekBar;->getDrawX(I)F

    move-result p1

    iput p1, p0, Lcom/hozonauto/widget/HzSeekBar;->mMinControlCurX:F

    .line 246
    iget p3, p0, Lcom/hozonauto/widget/HzSeekBar;->mDrawX:F

    cmpg-float p3, p3, p1

    if-gez p3, :cond_6e

    .line 247
    iput p1, p0, Lcom/hozonauto/widget/HzSeekBar;->mDrawX:F

    .line 248
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "onLayout: mMinControlCurX ="

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p3, p0, Lcom/hozonauto/widget/HzSeekBar;->mMinControlCurX:F

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p2, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_6e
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

    .line 230
    invoke-static {p2}, Landroid/view/View$MeasureSpec;->getMode(I)I

    move-result p2

    .line 231
    iget v0, p0, Lcom/hozonauto/widget/HzSeekBar;->mThumbRadius:I

    mul-int/lit8 v0, v0, 0x2

    invoke-static {v0, p2}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result p2

    .line 232
    invoke-super {p0, p1, p2}, Landroid/view/View;->onMeasure(II)V

    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .registers 6
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "event"
        }
    .end annotation

    .line 365
    iget-boolean v0, p0, Lcom/hozonauto/widget/HzSeekBar;->mCanDragable:Z

    const/4 v1, 0x0

    if-nez v0, :cond_6

    return v1

    .line 368
    :cond_6
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    iput v0, p0, Lcom/hozonauto/widget/HzSeekBar;->mCurX:F

    .line 369
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onTouchEvent: mCurX="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/hozonauto/widget/HzSeekBar;->mCurX:F

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v2, "HzSeekBar"

    invoke-static {v2, v0}, Lcom/hozonauto/widget/utils/ULog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 370
    iget v0, p0, Lcom/hozonauto/widget/HzSeekBar;->mMinControlProgress:I

    if-eqz v0, :cond_32

    iget v0, p0, Lcom/hozonauto/widget/HzSeekBar;->mCurX:F

    iget v3, p0, Lcom/hozonauto/widget/HzSeekBar;->mMinControlCurX:F

    cmpg-float v0, v0, v3

    if-gtz v0, :cond_32

    .line 371
    iput v3, p0, Lcom/hozonauto/widget/HzSeekBar;->mCurX:F

    .line 377
    :cond_32
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    const/4 v3, 0x1

    if-eqz v0, :cond_7e

    if-eq v0, v3, :cond_6b

    const/4 v1, 0x2

    if-eq v0, v1, :cond_4c

    const/4 v1, 0x3

    if-eq v0, v1, :cond_42

    goto :goto_47

    :cond_42
    const-string v0, "onTouchEvent: ACTION_CANCEL="

    .line 410
    invoke-static {v2, v0}, Lcom/hozonauto/widget/utils/ULog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 413
    :goto_47
    invoke-super {p0, p1}, Landroid/view/View;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1

    :cond_4c
    const-string p1, "onTouchEvent: ACTION_Move="

    .line 395
    invoke-static {v2, p1}, Lcom/hozonauto/widget/utils/ULog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 396
    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object p1

    invoke-interface {p1, v3}, Landroid/view/ViewParent;->requestDisallowInterceptTouchEvent(Z)V

    .line 397
    iget-boolean p1, p0, Lcom/hozonauto/widget/HzSeekBar;->mStartDragging:Z

    if-nez p1, :cond_65

    .line 398
    iput-boolean v3, p0, Lcom/hozonauto/widget/HzSeekBar;->mStartDragging:Z

    .line 399
    iget-object p1, p0, Lcom/hozonauto/widget/HzSeekBar;->mOnSeekBarChangeListener:Lcom/hozonauto/widget/HzSeekBar$OnSeekBarChangeListener;

    if-eqz p1, :cond_65

    .line 400
    invoke-interface {p1, p0}, Lcom/hozonauto/widget/HzSeekBar$OnSeekBarChangeListener;->onStartTrackingTouch(Lcom/hozonauto/widget/HzSeekBar;)V

    .line 405
    :cond_65
    iget p1, p0, Lcom/hozonauto/widget/HzSeekBar;->mCurX:F

    invoke-direct {p0, p1}, Lcom/hozonauto/widget/HzSeekBar;->caculateProgress(F)V

    return v3

    :cond_6b
    const-string p1, "onTouchEvent: MotionEvent.ACTION_UP"

    .line 385
    invoke-static {v2, p1}, Lcom/hozonauto/widget/utils/ULog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 387
    iget-boolean p1, p0, Lcom/hozonauto/widget/HzSeekBar;->mStartDragging:Z

    if-eqz p1, :cond_7d

    .line 388
    iput-boolean v1, p0, Lcom/hozonauto/widget/HzSeekBar;->mStartDragging:Z

    .line 389
    iget-object p1, p0, Lcom/hozonauto/widget/HzSeekBar;->mOnSeekBarChangeListener:Lcom/hozonauto/widget/HzSeekBar$OnSeekBarChangeListener;

    if-eqz p1, :cond_7d

    .line 390
    invoke-interface {p1, p0}, Lcom/hozonauto/widget/HzSeekBar$OnSeekBarChangeListener;->onEndTrackingTouch(Lcom/hozonauto/widget/HzSeekBar;)V

    :cond_7d
    return v3

    :cond_7e
    const-string p1, "onTouchEvent: MotionEvent.ACTION_DOWN"

    .line 379
    invoke-static {v2, p1}, Lcom/hozonauto/widget/utils/ULog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 381
    iget p1, p0, Lcom/hozonauto/widget/HzSeekBar;->mCurX:F

    invoke-direct {p0, p1}, Lcom/hozonauto/widget/HzSeekBar;->caculateProgress(F)V

    return v3
.end method

.method public setCurProgress(I)V
    .registers 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "progress"
        }
    .end annotation

    .line 140
    iget v0, p0, Lcom/hozonauto/widget/HzSeekBar;->mMinProgress:I

    .line 141
    iget v1, p0, Lcom/hozonauto/widget/HzSeekBar;->mMinControlProgress:I

    if-le v1, v0, :cond_7

    move v0, v1

    :cond_7
    if-ge p1, v0, :cond_a

    move p1, v0

    .line 145
    :cond_a
    iget v0, p0, Lcom/hozonauto/widget/HzSeekBar;->mMaxProgress:I

    if-le p1, v0, :cond_f

    move p1, v0

    .line 146
    :cond_f
    iput p1, p0, Lcom/hozonauto/widget/HzSeekBar;->mCurProgress:I

    .line 147
    invoke-direct {p0, p1}, Lcom/hozonauto/widget/HzSeekBar;->getDrawX(I)F

    move-result p1

    iput p1, p0, Lcom/hozonauto/widget/HzSeekBar;->mDrawX:F

    .line 148
    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    .line 149
    iget-object p1, p0, Lcom/hozonauto/widget/HzSeekBar;->mOnSeekBarChangeListener:Lcom/hozonauto/widget/HzSeekBar$OnSeekBarChangeListener;

    if-eqz p1, :cond_23

    .line 150
    iget v0, p0, Lcom/hozonauto/widget/HzSeekBar;->mCurProgress:I

    invoke-interface {p1, p0, v0}, Lcom/hozonauto/widget/HzSeekBar$OnSeekBarChangeListener;->onSetCurProgress(Landroid/view/View;I)V

    :cond_23
    return-void
.end method

.method public setDragable(Z)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "canDrag"
        }
    .end annotation

    .line 463
    iput-boolean p1, p0, Lcom/hozonauto/widget/HzSeekBar;->mCanDragable:Z

    return-void
.end method

.method public setMax(I)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "maxProgress"
        }
    .end annotation

    .line 481
    iput p1, p0, Lcom/hozonauto/widget/HzSeekBar;->mMaxProgress:I

    return-void
.end method

.method public setMin(I)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "minProgress"
        }
    .end annotation

    .line 491
    iput p1, p0, Lcom/hozonauto/widget/HzSeekBar;->mMinProgress:I

    return-void
.end method

.method public setMinControlProgress(I)V
    .registers 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "minControlProgress"
        }
    .end annotation

    .line 160
    iput p1, p0, Lcom/hozonauto/widget/HzSeekBar;->mMinControlProgress:I

    .line 161
    iget v0, p0, Lcom/hozonauto/widget/HzSeekBar;->mMinProgress:I

    sub-int/2addr p1, v0

    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result v0

    mul-int/2addr p1, v0

    iget v0, p0, Lcom/hozonauto/widget/HzSeekBar;->mMaxProgress:I

    iget v1, p0, Lcom/hozonauto/widget/HzSeekBar;->mMinProgress:I

    sub-int/2addr v0, v1

    div-int/2addr p1, v0

    int-to-float p1, p1

    iput p1, p0, Lcom/hozonauto/widget/HzSeekBar;->mMinControlCurX:F

    .line 162
    iget p1, p0, Lcom/hozonauto/widget/HzSeekBar;->mMinControlProgress:I

    invoke-virtual {p0, p1}, Lcom/hozonauto/widget/HzSeekBar;->setCurProgress(I)V

    return-void
.end method

.method public setOnSeekBarChangeListener(Lcom/hozonauto/widget/HzSeekBar$OnSeekBarChangeListener;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "listener"
        }
    .end annotation

    .line 212
    iput-object p1, p0, Lcom/hozonauto/widget/HzSeekBar;->mOnSeekBarChangeListener:Lcom/hozonauto/widget/HzSeekBar$OnSeekBarChangeListener;

    return-void
.end method
