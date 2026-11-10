.class public Lcom/hozonauto/widget/progressbarlayout/HzWidenSeekBar;
.super Landroid/widget/ProgressBar;
.source "HzWidenSeekBar.java"


# annotations
.annotation build Landroidx/annotation/Keep;
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/hozonauto/widget/progressbarlayout/HzWidenSeekBar$OnPopChangeListener;,
        Lcom/hozonauto/widget/progressbarlayout/HzWidenSeekBar$OnSeekBarChangeListener;
    }
.end annotation

.annotation runtime Ljava/lang/Deprecated;
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "HzWideSeekBar"


# instance fields
.field private final DEFAULT_PROGRESS_MAX:I

.field private configChangedUtils:Lcom/hozonauto/widget/utils/ConfigChangedUtils;

.field private isEnable:Z

.field private mBgPaint:Landroid/graphics/Paint;

.field mBitmap:Landroid/graphics/Bitmap;

.field private mCanDragable:Z

.field private mContentDescription:Ljava/lang/String;

.field private mContext:Landroid/content/Context;

.field private mCurProgress:I

.field private mCurProgressLineStopX:F

.field private mCurX:F

.field private mDrawX:F

.field private mEndTextColor:I

.field private mEndTextPaint:Landroid/text/TextPaint;

.field private mHasPop:Z

.field private mMaxProgress:I

.field private mMinControlCurX:F

.field private mMinControlProgress:I

.field private mMinProgress:I

.field private mOnPopChangeListener:Lcom/hozonauto/widget/progressbarlayout/HzWidenSeekBar$OnPopChangeListener;

.field private mOnSeekBarChangeListener:Lcom/hozonauto/widget/progressbarlayout/HzWidenSeekBar$OnSeekBarChangeListener;

.field private mPopHeight:F

.field private mPopTextColor:I

.field private mPopTextPaint:Landroid/text/TextPaint;

.field private mPopWidth:F

.field private mPrePrpogress:I

.field private mProgressBarBgColor:I

.field private mProgressBarColor:I

.field private mProgressBarHeight:F

.field private mProgressPaint:Landroid/graphics/Paint;

.field private mShadowPaint:Landroid/graphics/Paint;

.field private mStartDragging:Z

.field private mStartIconBitmap:Landroid/graphics/Bitmap;

.field private mStartIconDrawble:Landroid/graphics/drawable/Drawable;

.field private mStartIconRes:I

.field private mStartTextColor:I

.field private mStartTextPaint:Landroid/text/TextPaint;

.field private mStartTextStr:Ljava/lang/String;

.field private mThumbPaint:Landroid/graphics/Paint;

.field private mThumbRadius:F

.field private mTouchActionIsUp:Z

.field mTypeface:Landroid/graphics/Typeface;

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

    .line 74
    invoke-direct {p0, p1, v0}, Lcom/hozonauto/widget/progressbarlayout/HzWidenSeekBar;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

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

    .line 78
    invoke-direct {p0, p1, p2, v0}, Lcom/hozonauto/widget/progressbarlayout/HzWidenSeekBar;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 79
    new-instance p1, Lcom/hozonauto/widget/utils/ConfigChangedUtils;

    invoke-virtual {p0}, Landroid/widget/ProgressBar;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    invoke-virtual {p2}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object p2

    invoke-direct {p1, p2}, Lcom/hozonauto/widget/utils/ConfigChangedUtils;-><init>(Landroid/content/res/Configuration;)V

    iput-object p1, p0, Lcom/hozonauto/widget/progressbarlayout/HzWidenSeekBar;->configChangedUtils:Lcom/hozonauto/widget/utils/ConfigChangedUtils;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .registers 7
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

    .line 85
    invoke-direct {p0, p1, p2, p3}, Landroid/widget/ProgressBar;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const/4 p3, 0x0

    .line 43
    iput p3, p0, Lcom/hozonauto/widget/progressbarlayout/HzWidenSeekBar;->mThumbRadius:F

    const/16 v0, -0x64

    .line 56
    iput v0, p0, Lcom/hozonauto/widget/progressbarlayout/HzWidenSeekBar;->mPrePrpogress:I

    const/high16 v0, -0x3d380000    # -100.0f

    .line 57
    iput v0, p0, Lcom/hozonauto/widget/progressbarlayout/HzWidenSeekBar;->mCurProgressLineStopX:F

    const/16 v0, 0x64

    .line 58
    iput v0, p0, Lcom/hozonauto/widget/progressbarlayout/HzWidenSeekBar;->DEFAULT_PROGRESS_MAX:I

    const/4 v0, 0x0

    .line 59
    iput-boolean v0, p0, Lcom/hozonauto/widget/progressbarlayout/HzWidenSeekBar;->mStartDragging:Z

    const/4 v1, 0x1

    .line 60
    iput-boolean v1, p0, Lcom/hozonauto/widget/progressbarlayout/HzWidenSeekBar;->mCanDragable:Z

    const-string v2, ""

    .line 61
    iput-object v2, p0, Lcom/hozonauto/widget/progressbarlayout/HzWidenSeekBar;->mContentDescription:Ljava/lang/String;

    .line 62
    iput-boolean v0, p0, Lcom/hozonauto/widget/progressbarlayout/HzWidenSeekBar;->moveSmallThanMinControl:Z

    .line 63
    invoke-virtual {p0}, Landroid/widget/ProgressBar;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v2, Lcom/hozon/R$dimen;->px_22:I

    invoke-virtual {v0, v2}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v0

    iput v0, p0, Lcom/hozonauto/widget/progressbarlayout/HzWidenSeekBar;->mPopWidth:F

    .line 64
    iput p3, p0, Lcom/hozonauto/widget/progressbarlayout/HzWidenSeekBar;->mPopHeight:F

    .line 65
    iput-boolean v1, p0, Lcom/hozonauto/widget/progressbarlayout/HzWidenSeekBar;->isEnable:Z

    .line 66
    iput-boolean v1, p0, Lcom/hozonauto/widget/progressbarlayout/HzWidenSeekBar;->mHasPop:Z

    .line 282
    invoke-virtual {p0}, Landroid/widget/ProgressBar;->getResources()Landroid/content/res/Resources;

    move-result-object p3

    sget v0, Lcom/hozon/R$font;->fzlt_black_simple:I

    invoke-virtual {p3, v0}, Landroid/content/res/Resources;->getFont(I)Landroid/graphics/Typeface;

    move-result-object p3

    iput-object p3, p0, Lcom/hozonauto/widget/progressbarlayout/HzWidenSeekBar;->mTypeface:Landroid/graphics/Typeface;

    .line 530
    iput-boolean v1, p0, Lcom/hozonauto/widget/progressbarlayout/HzWidenSeekBar;->mTouchActionIsUp:Z

    .line 86
    iput-object p1, p0, Lcom/hozonauto/widget/progressbarlayout/HzWidenSeekBar;->mContext:Landroid/content/Context;

    .line 87
    invoke-direct {p0, p1, p2}, Lcom/hozonauto/widget/progressbarlayout/HzWidenSeekBar;->initAttrs(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 88
    invoke-virtual {p0}, Landroid/widget/ProgressBar;->getContext()Landroid/content/Context;

    move-result-object p1

    sget p2, Lcom/hozon/R$drawable;->ic_icon_seekbar_pop:I

    invoke-static {p1, p2}, Landroidx/core/content/ContextCompat;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/hozonauto/widget/progressbarlayout/HzWidenSeekBar;->drawableToBitamp(Landroid/graphics/drawable/Drawable;)Landroid/graphics/Bitmap;

    move-result-object p1

    iput-object p1, p0, Lcom/hozonauto/widget/progressbarlayout/HzWidenSeekBar;->mBitmap:Landroid/graphics/Bitmap;

    .line 89
    invoke-direct {p0}, Lcom/hozonauto/widget/progressbarlayout/HzWidenSeekBar;->initPaint()V

    .line 90
    invoke-virtual {p0, v1}, Landroid/widget/ProgressBar;->setClickable(Z)V

    return-void
.end method

.method private caculateProgress(F)V
    .registers 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "x"
        }
    .end annotation

    const/4 v0, 0x0

    cmpg-float v1, p1, v0

    if-gtz v1, :cond_6

    move p1, v0

    .line 602
    :cond_6
    invoke-virtual {p0}, Landroid/widget/ProgressBar;->getWidth()I

    move-result v0

    int-to-float v0, v0

    cmpl-float v0, p1, v0

    if-ltz v0, :cond_14

    .line 603
    invoke-virtual {p0}, Landroid/widget/ProgressBar;->getWidth()I

    move-result p1

    int-to-float p1, p1

    .line 608
    :cond_14
    invoke-direct {p0, p1}, Lcom/hozonauto/widget/progressbarlayout/HzWidenSeekBar;->getProgress(F)I

    move-result p1

    iput p1, p0, Lcom/hozonauto/widget/progressbarlayout/HzWidenSeekBar;->mCurProgress:I

    .line 609
    invoke-direct {p0, p1}, Lcom/hozonauto/widget/progressbarlayout/HzWidenSeekBar;->getDrawX(I)F

    move-result p1

    iput p1, p0, Lcom/hozonauto/widget/progressbarlayout/HzWidenSeekBar;->mDrawX:F

    .line 614
    invoke-virtual {p0}, Landroid/widget/ProgressBar;->invalidate()V

    .line 615
    iget-object p1, p0, Lcom/hozonauto/widget/progressbarlayout/HzWidenSeekBar;->mOnSeekBarChangeListener:Lcom/hozonauto/widget/progressbarlayout/HzWidenSeekBar$OnSeekBarChangeListener;

    if-eqz p1, :cond_34

    iget v0, p0, Lcom/hozonauto/widget/progressbarlayout/HzWidenSeekBar;->mPrePrpogress:I

    iget v1, p0, Lcom/hozonauto/widget/progressbarlayout/HzWidenSeekBar;->mCurProgress:I

    if-eq v0, v1, :cond_34

    .line 619
    invoke-interface {p1, p0, v1}, Lcom/hozonauto/widget/progressbarlayout/HzWidenSeekBar$OnSeekBarChangeListener;->onProgressChanged(Landroid/view/View;I)V

    .line 623
    iget p1, p0, Lcom/hozonauto/widget/progressbarlayout/HzWidenSeekBar;->mCurProgress:I

    iput p1, p0, Lcom/hozonauto/widget/progressbarlayout/HzWidenSeekBar;->mPrePrpogress:I

    :cond_34
    return-void
.end method

.method private drawEndText(Landroid/graphics/Canvas;)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "canvas"
        }
    .end annotation

    .line 467
    iget p1, p0, Lcom/hozonauto/widget/progressbarlayout/HzWidenSeekBar;->mCurProgress:I

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    .line 478
    iget-object v0, p0, Lcom/hozonauto/widget/progressbarlayout/HzWidenSeekBar;->mOnPopChangeListener:Lcom/hozonauto/widget/progressbarlayout/HzWidenSeekBar$OnPopChangeListener;

    if-eqz v0, :cond_d

    .line 479
    invoke-interface {v0, p1}, Lcom/hozonauto/widget/progressbarlayout/HzWidenSeekBar$OnPopChangeListener;->showEndTextView(Ljava/lang/String;)V

    :cond_d
    return-void
.end method

.method private drawPop(Landroid/graphics/Canvas;I)V
    .registers 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "canvas",
            "stopX"
        }
    .end annotation

    .line 505
    iget-object p1, p0, Lcom/hozonauto/widget/progressbarlayout/HzWidenSeekBar;->mBitmap:Landroid/graphics/Bitmap;

    if-nez p1, :cond_5

    return-void

    .line 515
    :cond_5
    iget p1, p0, Lcom/hozonauto/widget/progressbarlayout/HzWidenSeekBar;->mCurProgress:I

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    .line 525
    iget-object v0, p0, Lcom/hozonauto/widget/progressbarlayout/HzWidenSeekBar;->mOnPopChangeListener:Lcom/hozonauto/widget/progressbarlayout/HzWidenSeekBar$OnPopChangeListener;

    if-eqz v0, :cond_12

    .line 526
    invoke-interface {v0, p1, p2}, Lcom/hozonauto/widget/progressbarlayout/HzWidenSeekBar$OnPopChangeListener;->showPopWindow(Ljava/lang/String;I)V

    :cond_12
    return-void
.end method

.method private drawStartIcon(Landroid/graphics/Canvas;)V
    .registers 9
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "canvas"
        }
    .end annotation

    .line 431
    iget-object v0, p0, Lcom/hozonauto/widget/progressbarlayout/HzWidenSeekBar;->mStartIconBitmap:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_66

    .line 432
    new-instance v0, Landroid/graphics/Rect;

    iget-object v1, p0, Lcom/hozonauto/widget/progressbarlayout/HzWidenSeekBar;->mStartIconBitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    iget-object v2, p0, Lcom/hozonauto/widget/progressbarlayout/HzWidenSeekBar;->mStartIconBitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v2

    const/4 v3, 0x0

    invoke-direct {v0, v3, v3, v1, v2}, Landroid/graphics/Rect;-><init>(IIII)V

    .line 433
    iget v1, p0, Lcom/hozonauto/widget/progressbarlayout/HzWidenSeekBar;->mPopWidth:F

    const/high16 v2, 0x40000000    # 2.0f

    div-float/2addr v1, v2

    invoke-virtual {p0}, Landroid/widget/ProgressBar;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    sget v3, Lcom/hozon/R$dimen;->px_7:I

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v2

    add-float/2addr v1, v2

    float-to-int v1, v1

    .line 434
    iget v2, p0, Lcom/hozonauto/widget/progressbarlayout/HzWidenSeekBar;->mPopHeight:F

    invoke-virtual {p0}, Landroid/widget/ProgressBar;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    sget v4, Lcom/hozon/R$dimen;->px_4:I

    invoke-virtual {v3, v4}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v3

    add-float/2addr v2, v3

    invoke-virtual {p0}, Landroid/widget/ProgressBar;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    sget v4, Lcom/hozon/R$dimen;->px_6:I

    invoke-virtual {v3, v4}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v3

    add-float/2addr v2, v3

    float-to-int v2, v2

    int-to-float v3, v1

    .line 435
    invoke-virtual {p0}, Landroid/widget/ProgressBar;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    sget v5, Lcom/hozon/R$dimen;->px_12:I

    invoke-virtual {v4, v5}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v4

    add-float/2addr v3, v4

    float-to-int v3, v3

    int-to-float v4, v2

    .line 436
    invoke-virtual {p0}, Landroid/widget/ProgressBar;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    sget v6, Lcom/hozon/R$dimen;->px_12:I

    invoke-virtual {v5, v6}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v5

    add-float/2addr v4, v5

    float-to-int v4, v4

    .line 437
    new-instance v5, Landroid/graphics/Rect;

    invoke-direct {v5, v1, v2, v3, v4}, Landroid/graphics/Rect;-><init>(IIII)V

    .line 439
    iget-object v1, p0, Lcom/hozonauto/widget/progressbarlayout/HzWidenSeekBar;->mStartIconBitmap:Landroid/graphics/Bitmap;

    iget-object v2, p0, Lcom/hozonauto/widget/progressbarlayout/HzWidenSeekBar;->mThumbPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v0, v5, v2}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/Rect;Landroid/graphics/Paint;)V

    :cond_66
    return-void
.end method

.method private drawStartText(Landroid/graphics/Canvas;)V
    .registers 7
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "canvas"
        }
    .end annotation

    .line 484
    iget-object v0, p0, Lcom/hozonauto/widget/progressbarlayout/HzWidenSeekBar;->mStartTextStr:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_9

    return-void

    .line 487
    :cond_9
    iget-object v0, p0, Lcom/hozonauto/widget/progressbarlayout/HzWidenSeekBar;->mStartTextPaint:Landroid/text/TextPaint;

    iget v1, p0, Lcom/hozonauto/widget/progressbarlayout/HzWidenSeekBar;->mStartTextColor:I

    invoke-virtual {v0, v1}, Landroid/text/TextPaint;->setColor(I)V

    .line 488
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    .line 489
    iget-object v1, p0, Lcom/hozonauto/widget/progressbarlayout/HzWidenSeekBar;->mStartTextPaint:Landroid/text/TextPaint;

    iget-object v2, p0, Lcom/hozonauto/widget/progressbarlayout/HzWidenSeekBar;->mStartTextStr:Ljava/lang/String;

    const/4 v3, 0x0

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v4

    invoke-virtual {v1, v2, v3, v4, v0}, Landroid/text/TextPaint;->getTextBounds(Ljava/lang/String;IILandroid/graphics/Rect;)V

    .line 491
    iget v0, p0, Lcom/hozonauto/widget/progressbarlayout/HzWidenSeekBar;->mPopWidth:F

    const/high16 v1, 0x40000000    # 2.0f

    div-float/2addr v0, v1

    invoke-virtual {p0}, Landroid/widget/ProgressBar;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    sget v3, Lcom/hozon/R$dimen;->px_7:I

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v2

    add-float/2addr v0, v2

    float-to-int v0, v0

    .line 492
    iget-object v2, p0, Lcom/hozonauto/widget/progressbarlayout/HzWidenSeekBar;->mStartIconBitmap:Landroid/graphics/Bitmap;

    if-eqz v2, :cond_45

    .line 493
    iget v0, p0, Lcom/hozonauto/widget/progressbarlayout/HzWidenSeekBar;->mPopWidth:F

    div-float/2addr v0, v1

    invoke-virtual {p0}, Landroid/widget/ProgressBar;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    sget v3, Lcom/hozon/R$dimen;->px_23:I

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v2

    add-float/2addr v0, v2

    float-to-int v0, v0

    .line 498
    :cond_45
    iget-object v2, p0, Lcom/hozonauto/widget/progressbarlayout/HzWidenSeekBar;->mPopTextPaint:Landroid/text/TextPaint;

    invoke-virtual {v2}, Landroid/text/TextPaint;->getFontMetricsInt()Landroid/graphics/Paint$FontMetricsInt;

    move-result-object v2

    .line 499
    iget v3, v2, Landroid/graphics/Paint$FontMetricsInt;->bottom:I

    iget v2, v2, Landroid/graphics/Paint$FontMetricsInt;->top:I

    sub-int v2, v3, v2

    div-int/lit8 v2, v2, 0x2

    sub-int/2addr v2, v3

    .line 500
    iget v3, p0, Lcom/hozonauto/widget/progressbarlayout/HzWidenSeekBar;->mProgressBarHeight:F

    div-float/2addr v3, v1

    invoke-virtual {p0}, Landroid/widget/ProgressBar;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sget v4, Lcom/hozon/R$dimen;->px_4:I

    invoke-virtual {v1, v4}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v1

    add-float/2addr v3, v1

    iget v1, p0, Lcom/hozonauto/widget/progressbarlayout/HzWidenSeekBar;->mPopHeight:F

    add-float/2addr v3, v1

    int-to-float v1, v2

    add-float/2addr v3, v1

    float-to-int v1, v3

    .line 501
    iget-object v2, p0, Lcom/hozonauto/widget/progressbarlayout/HzWidenSeekBar;->mStartTextStr:Ljava/lang/String;

    int-to-float v0, v0

    int-to-float v1, v1

    iget-object v3, p0, Lcom/hozonauto/widget/progressbarlayout/HzWidenSeekBar;->mStartTextPaint:Landroid/text/TextPaint;

    invoke-virtual {p1, v2, v0, v1, v3}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    return-void
.end method

.method private drawableToBitamp(Landroid/graphics/drawable/Drawable;)Landroid/graphics/Bitmap;
    .registers 7
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "drawable"
        }
    .end annotation

    .line 448
    invoke-virtual {p1}, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I

    move-result v0

    .line 450
    invoke-virtual {p1}, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I

    move-result v1

    .line 452
    invoke-virtual {p1}, Landroid/graphics/drawable/Drawable;->getOpacity()I

    move-result v2

    const/4 v3, -0x1

    if-eq v2, v3, :cond_12

    sget-object v2, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    goto :goto_14

    :cond_12
    sget-object v2, Landroid/graphics/Bitmap$Config;->RGB_565:Landroid/graphics/Bitmap$Config;

    .line 454
    :goto_14
    invoke-static {v0, v1, v2}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v2

    .line 456
    new-instance v3, Landroid/graphics/Canvas;

    invoke-direct {v3, v2}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    const/4 v4, 0x0

    .line 458
    invoke-virtual {p1, v4, v4, v0, v1}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    .line 460
    invoke-virtual {p1, v3}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    return-object v2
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

    .line 354
    iget v0, p0, Lcom/hozonauto/widget/progressbarlayout/HzWidenSeekBar;->mMaxProgress:I

    iget v1, p0, Lcom/hozonauto/widget/progressbarlayout/HzWidenSeekBar;->mMinProgress:I

    if-ne v0, v1, :cond_8

    const/4 p1, 0x0

    return p1

    :cond_8
    sub-int/2addr p1, v1

    int-to-float p1, p1

    .line 357
    invoke-virtual {p0}, Landroid/widget/ProgressBar;->getWidth()I

    move-result v0

    int-to-float v0, v0

    iget v1, p0, Lcom/hozonauto/widget/progressbarlayout/HzWidenSeekBar;->mThumbRadius:F

    const/high16 v2, 0x40000000    # 2.0f

    mul-float/2addr v2, v1

    sub-float/2addr v0, v2

    mul-float/2addr p1, v0

    iget v0, p0, Lcom/hozonauto/widget/progressbarlayout/HzWidenSeekBar;->mMaxProgress:I

    iget v2, p0, Lcom/hozonauto/widget/progressbarlayout/HzWidenSeekBar;->mMinProgress:I

    sub-int/2addr v0, v2

    int-to-float v0, v0

    div-float/2addr p1, v0

    add-float/2addr p1, v1

    return p1
.end method

.method private getProgress(F)I
    .registers 5
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "x"
        }
    .end annotation

    .line 361
    iget v0, p0, Lcom/hozonauto/widget/progressbarlayout/HzWidenSeekBar;->mThumbRadius:F

    sub-float/2addr p1, v0

    iget v0, p0, Lcom/hozonauto/widget/progressbarlayout/HzWidenSeekBar;->mMaxProgress:I

    iget v1, p0, Lcom/hozonauto/widget/progressbarlayout/HzWidenSeekBar;->mMinProgress:I

    sub-int/2addr v0, v1

    int-to-float v0, v0

    mul-float/2addr p1, v0

    invoke-virtual {p0}, Landroid/widget/ProgressBar;->getWidth()I

    move-result v0

    int-to-float v0, v0

    iget v1, p0, Lcom/hozonauto/widget/progressbarlayout/HzWidenSeekBar;->mThumbRadius:F

    const/high16 v2, 0x40000000    # 2.0f

    mul-float/2addr v1, v2

    sub-float/2addr v0, v1

    div-float/2addr p1, v0

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    iget v0, p0, Lcom/hozonauto/widget/progressbarlayout/HzWidenSeekBar;->mMinProgress:I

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

    .line 131
    sget-object v0, Lcom/hozon/R$styleable;->HzSeekBarStyle:[I

    invoke-virtual {p1, p2, v0}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object p1

    .line 132
    invoke-virtual {p0}, Landroid/widget/ProgressBar;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    sget v0, Lcom/hozon/R$dimen;->px_24:I

    invoke-virtual {p2, v0}, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I

    move-result p2

    int-to-float p2, p2

    .line 138
    iput p2, p0, Lcom/hozonauto/widget/progressbarlayout/HzWidenSeekBar;->mProgressBarHeight:F

    .line 142
    sget p2, Lcom/hozon/R$styleable;->HzSeekBarStyle_hz_isEnable:I

    const/4 v0, 0x1

    invoke-virtual {p1, p2, v0}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result p2

    iput-boolean p2, p0, Lcom/hozonauto/widget/progressbarlayout/HzWidenSeekBar;->isEnable:Z

    .line 143
    sget p2, Lcom/hozon/R$styleable;->HzSeekBarStyle_hz_hasPop:I

    invoke-virtual {p1, p2, v0}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result p2

    iput-boolean p2, p0, Lcom/hozonauto/widget/progressbarlayout/HzWidenSeekBar;->mHasPop:Z

    .line 144
    iget-boolean p2, p0, Lcom/hozonauto/widget/progressbarlayout/HzWidenSeekBar;->isEnable:Z

    invoke-virtual {p0, p2}, Lcom/hozonauto/widget/progressbarlayout/HzWidenSeekBar;->setDragable(Z)V

    .line 145
    invoke-direct {p0}, Lcom/hozonauto/widget/progressbarlayout/HzWidenSeekBar;->setProgressBarColor()V

    .line 149
    sget p2, Lcom/hozon/R$styleable;->HzSeekBarStyle_android_max:I

    const/16 v0, 0x64

    invoke-virtual {p1, p2, v0}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result p2

    iput p2, p0, Lcom/hozonauto/widget/progressbarlayout/HzWidenSeekBar;->mMaxProgress:I

    .line 150
    sget p2, Lcom/hozon/R$styleable;->HzSeekBarStyle_android_min:I

    const/4 v0, 0x0

    invoke-virtual {p1, p2, v0}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result p2

    iput p2, p0, Lcom/hozonauto/widget/progressbarlayout/HzWidenSeekBar;->mMinProgress:I

    .line 151
    sget p2, Lcom/hozon/R$styleable;->HzSeekBarStyle_hz_startIcon:I

    invoke-virtual {p1, p2, v0}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result p2

    iput p2, p0, Lcom/hozonauto/widget/progressbarlayout/HzWidenSeekBar;->mStartIconRes:I

    .line 152
    sget p2, Lcom/hozon/R$styleable;->HzSeekBarStyle_hz_popWidth:I

    invoke-virtual {p0}, Landroid/widget/ProgressBar;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sget v2, Lcom/hozon/R$dimen;->px_22:I

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v1

    float-to-int v1, v1

    invoke-virtual {p1, p2, v1}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result p2

    int-to-float p2, p2

    iput p2, p0, Lcom/hozonauto/widget/progressbarlayout/HzWidenSeekBar;->mPopWidth:F

    .line 154
    iget p2, p0, Lcom/hozonauto/widget/progressbarlayout/HzWidenSeekBar;->mStartIconRes:I

    if-eqz p2, :cond_71

    .line 155
    invoke-virtual {p0}, Landroid/widget/ProgressBar;->getContext()Landroid/content/Context;

    move-result-object p2

    iget v1, p0, Lcom/hozonauto/widget/progressbarlayout/HzWidenSeekBar;->mStartIconRes:I

    invoke-static {p2, v1}, Landroidx/core/content/ContextCompat;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object p2

    iput-object p2, p0, Lcom/hozonauto/widget/progressbarlayout/HzWidenSeekBar;->mStartIconDrawble:Landroid/graphics/drawable/Drawable;

    .line 156
    invoke-direct {p0, p2}, Lcom/hozonauto/widget/progressbarlayout/HzWidenSeekBar;->drawableToBitamp(Landroid/graphics/drawable/Drawable;)Landroid/graphics/Bitmap;

    move-result-object p2

    iput-object p2, p0, Lcom/hozonauto/widget/progressbarlayout/HzWidenSeekBar;->mStartIconBitmap:Landroid/graphics/Bitmap;

    .line 158
    :cond_71
    sget p2, Lcom/hozon/R$styleable;->HzSeekBarStyle_hz_startText:I

    invoke-virtual {p1, p2}, Landroid/content/res/TypedArray;->getString(I)Ljava/lang/String;

    move-result-object p2

    iput-object p2, p0, Lcom/hozonauto/widget/progressbarlayout/HzWidenSeekBar;->mStartTextStr:Ljava/lang/String;

    .line 159
    sget p2, Lcom/hozon/R$styleable;->HzSeekBarStyle_hz_minControl:I

    invoke-virtual {p1, p2, v0}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result p2

    iput p2, p0, Lcom/hozonauto/widget/progressbarlayout/HzWidenSeekBar;->mMinControlProgress:I

    .line 160
    sget p2, Lcom/hozon/R$styleable;->HzSeekBarStyle_android_progress:I

    invoke-virtual {p1, p2, v0}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result p2

    iput p2, p0, Lcom/hozonauto/widget/progressbarlayout/HzWidenSeekBar;->mCurProgress:I

    .line 161
    iget v0, p0, Lcom/hozonauto/widget/progressbarlayout/HzWidenSeekBar;->mMinControlProgress:I

    if-ge p2, v0, :cond_8f

    .line 162
    iput v0, p0, Lcom/hozonauto/widget/progressbarlayout/HzWidenSeekBar;->mCurProgress:I

    .line 169
    :cond_8f
    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    .line 171
    invoke-virtual {p0}, Landroid/widget/ProgressBar;->getContentDescription()Ljava/lang/CharSequence;

    move-result-object p1

    if-eqz p1, :cond_a2

    .line 172
    invoke-virtual {p0}, Landroid/widget/ProgressBar;->getContentDescription()Ljava/lang/CharSequence;

    move-result-object p1

    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/hozonauto/widget/progressbarlayout/HzWidenSeekBar;->mContentDescription:Ljava/lang/String;

    .line 174
    :cond_a2
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object p2, p0, Lcom/hozonauto/widget/progressbarlayout/HzWidenSeekBar;->mContentDescription:Ljava/lang/String;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, "$HozonWidget_HzWideSeekBar"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/widget/ProgressBar;->setContentDescription(Ljava/lang/CharSequence;)V

    return-void
.end method

.method private initPaint()V
    .registers 5

    .line 292
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    iput-object v0, p0, Lcom/hozonauto/widget/progressbarlayout/HzWidenSeekBar;->mBgPaint:Landroid/graphics/Paint;

    const/4 v1, 0x1

    .line 293
    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setDither(Z)V

    .line 294
    iget-object v0, p0, Lcom/hozonauto/widget/progressbarlayout/HzWidenSeekBar;->mBgPaint:Landroid/graphics/Paint;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 295
    iget-object v0, p0, Lcom/hozonauto/widget/progressbarlayout/HzWidenSeekBar;->mBgPaint:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 296
    iget-object v0, p0, Lcom/hozonauto/widget/progressbarlayout/HzWidenSeekBar;->mBgPaint:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 299
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    iput-object v0, p0, Lcom/hozonauto/widget/progressbarlayout/HzWidenSeekBar;->mProgressPaint:Landroid/graphics/Paint;

    .line 300
    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setDither(Z)V

    .line 301
    iget-object v0, p0, Lcom/hozonauto/widget/progressbarlayout/HzWidenSeekBar;->mProgressPaint:Landroid/graphics/Paint;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 302
    iget-object v0, p0, Lcom/hozonauto/widget/progressbarlayout/HzWidenSeekBar;->mProgressPaint:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 303
    iget-object v0, p0, Lcom/hozonauto/widget/progressbarlayout/HzWidenSeekBar;->mProgressPaint:Landroid/graphics/Paint;

    iget v2, p0, Lcom/hozonauto/widget/progressbarlayout/HzWidenSeekBar;->mProgressBarHeight:F

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 305
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    iput-object v0, p0, Lcom/hozonauto/widget/progressbarlayout/HzWidenSeekBar;->mThumbPaint:Landroid/graphics/Paint;

    .line 306
    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setDither(Z)V

    .line 307
    iget-object v0, p0, Lcom/hozonauto/widget/progressbarlayout/HzWidenSeekBar;->mThumbPaint:Landroid/graphics/Paint;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 308
    iget-object v0, p0, Lcom/hozonauto/widget/progressbarlayout/HzWidenSeekBar;->mThumbPaint:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 309
    iget-object v0, p0, Lcom/hozonauto/widget/progressbarlayout/HzWidenSeekBar;->mThumbPaint:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 312
    new-instance v0, Landroid/text/TextPaint;

    invoke-direct {v0}, Landroid/text/TextPaint;-><init>()V

    iput-object v0, p0, Lcom/hozonauto/widget/progressbarlayout/HzWidenSeekBar;->mPopTextPaint:Landroid/text/TextPaint;

    .line 313
    invoke-virtual {p0}, Landroid/widget/ProgressBar;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    sget v3, Lcom/hozon/R$dimen;->px_8:I

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v2

    invoke-virtual {v0, v2}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 314
    iget-object v0, p0, Lcom/hozonauto/widget/progressbarlayout/HzWidenSeekBar;->mPopTextPaint:Landroid/text/TextPaint;

    iget-object v2, p0, Lcom/hozonauto/widget/progressbarlayout/HzWidenSeekBar;->mTypeface:Landroid/graphics/Typeface;

    invoke-virtual {v0, v2}, Landroid/text/TextPaint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 315
    iget-object v0, p0, Lcom/hozonauto/widget/progressbarlayout/HzWidenSeekBar;->mPopTextPaint:Landroid/text/TextPaint;

    sget-object v2, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {v0, v2}, Landroid/text/TextPaint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 316
    iget-object v0, p0, Lcom/hozonauto/widget/progressbarlayout/HzWidenSeekBar;->mPopTextPaint:Landroid/text/TextPaint;

    invoke-virtual {v0, v1}, Landroid/text/TextPaint;->setDither(Z)V

    .line 317
    iget-object v0, p0, Lcom/hozonauto/widget/progressbarlayout/HzWidenSeekBar;->mPopTextPaint:Landroid/text/TextPaint;

    invoke-virtual {v0, v1}, Landroid/text/TextPaint;->setAntiAlias(Z)V

    .line 319
    new-instance v0, Landroid/text/TextPaint;

    invoke-direct {v0}, Landroid/text/TextPaint;-><init>()V

    iput-object v0, p0, Lcom/hozonauto/widget/progressbarlayout/HzWidenSeekBar;->mEndTextPaint:Landroid/text/TextPaint;

    .line 320
    invoke-virtual {p0}, Landroid/widget/ProgressBar;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    sget v3, Lcom/hozon/R$dimen;->px_7:I

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v2

    invoke-virtual {v0, v2}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 321
    iget-object v0, p0, Lcom/hozonauto/widget/progressbarlayout/HzWidenSeekBar;->mEndTextPaint:Landroid/text/TextPaint;

    iget-object v2, p0, Lcom/hozonauto/widget/progressbarlayout/HzWidenSeekBar;->mTypeface:Landroid/graphics/Typeface;

    invoke-virtual {v0, v2}, Landroid/text/TextPaint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 322
    iget-object v0, p0, Lcom/hozonauto/widget/progressbarlayout/HzWidenSeekBar;->mEndTextPaint:Landroid/text/TextPaint;

    sget-object v2, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {v0, v2}, Landroid/text/TextPaint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 323
    iget-object v0, p0, Lcom/hozonauto/widget/progressbarlayout/HzWidenSeekBar;->mEndTextPaint:Landroid/text/TextPaint;

    invoke-virtual {v0, v1}, Landroid/text/TextPaint;->setDither(Z)V

    .line 324
    iget-object v0, p0, Lcom/hozonauto/widget/progressbarlayout/HzWidenSeekBar;->mEndTextPaint:Landroid/text/TextPaint;

    invoke-virtual {v0, v1}, Landroid/text/TextPaint;->setAntiAlias(Z)V

    .line 326
    new-instance v0, Landroid/text/TextPaint;

    invoke-direct {v0}, Landroid/text/TextPaint;-><init>()V

    iput-object v0, p0, Lcom/hozonauto/widget/progressbarlayout/HzWidenSeekBar;->mStartTextPaint:Landroid/text/TextPaint;

    .line 327
    invoke-virtual {p0}, Landroid/widget/ProgressBar;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    sget v3, Lcom/hozon/R$dimen;->px_7:I

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v2

    invoke-virtual {v0, v2}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 328
    iget-object v0, p0, Lcom/hozonauto/widget/progressbarlayout/HzWidenSeekBar;->mStartTextPaint:Landroid/text/TextPaint;

    iget-object v2, p0, Lcom/hozonauto/widget/progressbarlayout/HzWidenSeekBar;->mTypeface:Landroid/graphics/Typeface;

    invoke-virtual {v0, v2}, Landroid/text/TextPaint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 329
    iget-object v0, p0, Lcom/hozonauto/widget/progressbarlayout/HzWidenSeekBar;->mStartTextPaint:Landroid/text/TextPaint;

    invoke-virtual {v0, v1}, Landroid/text/TextPaint;->setDither(Z)V

    .line 330
    iget-object v0, p0, Lcom/hozonauto/widget/progressbarlayout/HzWidenSeekBar;->mStartTextPaint:Landroid/text/TextPaint;

    invoke-virtual {v0, v1}, Landroid/text/TextPaint;->setAntiAlias(Z)V

    return-void
.end method

.method private setProgressBarColor()V
    .registers 3

    .line 105
    iget-boolean v0, p0, Lcom/hozonauto/widget/progressbarlayout/HzWidenSeekBar;->isEnable:Z

    if-eqz v0, :cond_41

    .line 106
    invoke-virtual {p0}, Landroid/widget/ProgressBar;->getContext()Landroid/content/Context;

    move-result-object v0

    sget v1, Lcom/hozon/R$color;->com_slider_normal_bg_color:I

    invoke-static {v0, v1}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v0

    iput v0, p0, Lcom/hozonauto/widget/progressbarlayout/HzWidenSeekBar;->mProgressBarBgColor:I

    .line 107
    invoke-virtual {p0}, Landroid/widget/ProgressBar;->getContext()Landroid/content/Context;

    move-result-object v0

    sget v1, Lcom/hozon/R$color;->com_slider_normal_bar_color:I

    invoke-static {v0, v1}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v0

    iput v0, p0, Lcom/hozonauto/widget/progressbarlayout/HzWidenSeekBar;->mProgressBarColor:I

    .line 108
    invoke-virtual {p0}, Landroid/widget/ProgressBar;->getContext()Landroid/content/Context;

    move-result-object v0

    sget v1, Lcom/hozon/R$color;->com_popup_text_color:I

    invoke-static {v0, v1}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v0

    iput v0, p0, Lcom/hozonauto/widget/progressbarlayout/HzWidenSeekBar;->mPopTextColor:I

    .line 109
    invoke-virtual {p0}, Landroid/widget/ProgressBar;->getContext()Landroid/content/Context;

    move-result-object v0

    sget v1, Lcom/hozon/R$color;->com_slider_normal_text_color:I

    invoke-static {v0, v1}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v0

    iput v0, p0, Lcom/hozonauto/widget/progressbarlayout/HzWidenSeekBar;->mEndTextColor:I

    .line 110
    invoke-virtual {p0}, Landroid/widget/ProgressBar;->getContext()Landroid/content/Context;

    move-result-object v0

    sget v1, Lcom/hozon/R$color;->com_slider_normal_text_color:I

    invoke-static {v0, v1}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v0

    iput v0, p0, Lcom/hozonauto/widget/progressbarlayout/HzWidenSeekBar;->mStartTextColor:I

    goto :goto_71

    .line 112
    :cond_41
    invoke-virtual {p0}, Landroid/widget/ProgressBar;->getContext()Landroid/content/Context;

    move-result-object v0

    sget v1, Lcom/hozon/R$color;->com_slider_disable_bg_color:I

    invoke-static {v0, v1}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v0

    iput v0, p0, Lcom/hozonauto/widget/progressbarlayout/HzWidenSeekBar;->mProgressBarBgColor:I

    .line 113
    invoke-virtual {p0}, Landroid/widget/ProgressBar;->getContext()Landroid/content/Context;

    move-result-object v0

    sget v1, Lcom/hozon/R$color;->com_slider_disable_bar_color:I

    invoke-static {v0, v1}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v0

    iput v0, p0, Lcom/hozonauto/widget/progressbarlayout/HzWidenSeekBar;->mProgressBarColor:I

    .line 114
    invoke-virtual {p0}, Landroid/widget/ProgressBar;->getContext()Landroid/content/Context;

    move-result-object v0

    sget v1, Lcom/hozon/R$color;->com_slider_disable_text_color:I

    invoke-static {v0, v1}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v0

    iput v0, p0, Lcom/hozonauto/widget/progressbarlayout/HzWidenSeekBar;->mEndTextColor:I

    .line 115
    invoke-virtual {p0}, Landroid/widget/ProgressBar;->getContext()Landroid/content/Context;

    move-result-object v0

    sget v1, Lcom/hozon/R$color;->com_slider_disable_text_color:I

    invoke-static {v0, v1}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v0

    iput v0, p0, Lcom/hozonauto/widget/progressbarlayout/HzWidenSeekBar;->mStartTextColor:I

    :goto_71
    return-void
.end method


# virtual methods
.method public getCurrentProgress()I
    .registers 2

    .line 645
    iget v0, p0, Lcom/hozonauto/widget/progressbarlayout/HzWidenSeekBar;->mCurProgress:I

    return v0
.end method

.method public getHasPop()Z
    .registers 2

    .line 195
    iget-boolean v0, p0, Lcom/hozonauto/widget/progressbarlayout/HzWidenSeekBar;->mHasPop:Z

    return v0
.end method

.method public isEnable()Z
    .registers 2

    .line 178
    iget-boolean v0, p0, Lcom/hozonauto/widget/progressbarlayout/HzWidenSeekBar;->isEnable:Z

    return v0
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

    .line 96
    invoke-super {p0, p1}, Landroid/widget/ProgressBar;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    .line 97
    iget-object v0, p0, Lcom/hozonauto/widget/progressbarlayout/HzWidenSeekBar;->configChangedUtils:Lcom/hozonauto/widget/utils/ConfigChangedUtils;

    invoke-virtual {v0, p1}, Lcom/hozonauto/widget/utils/ConfigChangedUtils;->isThemeChanged(Landroid/content/res/Configuration;)Z

    move-result p1

    if-eqz p1, :cond_21

    .line 98
    invoke-virtual {p0}, Landroid/widget/ProgressBar;->getContext()Landroid/content/Context;

    move-result-object p1

    sget v0, Lcom/hozon/R$drawable;->ic_icon_seekbar_pop:I

    invoke-static {p1, v0}, Landroidx/core/content/ContextCompat;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/hozonauto/widget/progressbarlayout/HzWidenSeekBar;->drawableToBitamp(Landroid/graphics/drawable/Drawable;)Landroid/graphics/Bitmap;

    move-result-object p1

    iput-object p1, p0, Lcom/hozonauto/widget/progressbarlayout/HzWidenSeekBar;->mBitmap:Landroid/graphics/Bitmap;

    .line 99
    invoke-direct {p0}, Lcom/hozonauto/widget/progressbarlayout/HzWidenSeekBar;->setProgressBarColor()V

    .line 100
    invoke-virtual {p0}, Landroid/widget/ProgressBar;->invalidate()V

    :cond_21
    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .registers 9
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "canvas"
        }
    .end annotation

    .line 383
    iget v0, p0, Lcom/hozonauto/widget/progressbarlayout/HzWidenSeekBar;->mPopWidth:F

    const/high16 v1, 0x40000000    # 2.0f

    div-float/2addr v0, v1

    .line 384
    invoke-virtual {p0}, Landroid/widget/ProgressBar;->getWidth()I

    move-result v2

    int-to-float v2, v2

    iget v3, p0, Lcom/hozonauto/widget/progressbarlayout/HzWidenSeekBar;->mPopWidth:F

    div-float/2addr v3, v1

    sub-float/2addr v2, v3

    .line 387
    iget v1, p0, Lcom/hozonauto/widget/progressbarlayout/HzWidenSeekBar;->mPopHeight:F

    invoke-virtual {p0}, Landroid/widget/ProgressBar;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    sget v4, Lcom/hozon/R$dimen;->px_4:I

    invoke-virtual {v3, v4}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v3

    add-float/2addr v1, v3

    .line 388
    iget v3, p0, Lcom/hozonauto/widget/progressbarlayout/HzWidenSeekBar;->mProgressBarHeight:F

    iget v4, p0, Lcom/hozonauto/widget/progressbarlayout/HzWidenSeekBar;->mPopHeight:F

    add-float/2addr v3, v4

    invoke-virtual {p0}, Landroid/widget/ProgressBar;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    sget v5, Lcom/hozon/R$dimen;->px_4:I

    invoke-virtual {v4, v5}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v4

    add-float/2addr v3, v4

    .line 392
    new-instance v4, Landroid/graphics/RectF;

    invoke-direct {v4, v0, v1, v2, v3}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 393
    iget-object v1, p0, Lcom/hozonauto/widget/progressbarlayout/HzWidenSeekBar;->mBgPaint:Landroid/graphics/Paint;

    iget v3, p0, Lcom/hozonauto/widget/progressbarlayout/HzWidenSeekBar;->mProgressBarBgColor:I

    invoke-virtual {v1, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 394
    invoke-virtual {p0}, Landroid/widget/ProgressBar;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sget v3, Lcom/hozon/R$dimen;->px_4:I

    invoke-virtual {v1, v3}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v1

    float-to-int v1, v1

    int-to-float v1, v1

    invoke-virtual {p0}, Landroid/widget/ProgressBar;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    sget v5, Lcom/hozon/R$dimen;->px_4:I

    invoke-virtual {v3, v5}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v3

    float-to-int v3, v3

    int-to-float v3, v3

    iget-object v5, p0, Lcom/hozonauto/widget/progressbarlayout/HzWidenSeekBar;->mBgPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v4, v1, v3, v5}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 397
    iget-object v1, p0, Lcom/hozonauto/widget/progressbarlayout/HzWidenSeekBar;->mProgressPaint:Landroid/graphics/Paint;

    iget v3, p0, Lcom/hozonauto/widget/progressbarlayout/HzWidenSeekBar;->mProgressBarColor:I

    invoke-virtual {v1, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 398
    iget v1, p0, Lcom/hozonauto/widget/progressbarlayout/HzWidenSeekBar;->mDrawX:F

    float-to-int v1, v1

    int-to-float v3, v1

    cmpg-float v3, v3, v0

    if-gez v3, :cond_64

    float-to-int v1, v0

    .line 402
    :cond_64
    invoke-virtual {p0}, Landroid/widget/ProgressBar;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    sget v4, Lcom/hozon/R$dimen;->px_1:I

    invoke-virtual {v3, v4}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v3

    sub-float/2addr v2, v3

    int-to-float v3, v1

    cmpl-float v3, v3, v2

    if-lez v3, :cond_75

    float-to-int v1, v2

    :cond_75
    int-to-float v2, v1

    cmpl-float v3, v2, v0

    if-lez v3, :cond_cf

    .line 409
    invoke-virtual {p0}, Landroid/widget/ProgressBar;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    sget v4, Lcom/hozon/R$dimen;->px_1:I

    invoke-virtual {v3, v4}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v3

    add-float/2addr v0, v3

    .line 410
    iget v3, p0, Lcom/hozonauto/widget/progressbarlayout/HzWidenSeekBar;->mPopHeight:F

    invoke-virtual {p0}, Landroid/widget/ProgressBar;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    sget v5, Lcom/hozon/R$dimen;->px_5:I

    invoke-virtual {v4, v5}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v4

    add-float/2addr v3, v4

    .line 411
    iget v4, p0, Lcom/hozonauto/widget/progressbarlayout/HzWidenSeekBar;->mProgressBarHeight:F

    iget v5, p0, Lcom/hozonauto/widget/progressbarlayout/HzWidenSeekBar;->mPopHeight:F

    add-float/2addr v4, v5

    invoke-virtual {p0}, Landroid/widget/ProgressBar;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    sget v6, Lcom/hozon/R$dimen;->px_4:I

    invoke-virtual {v5, v6}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v5

    add-float/2addr v4, v5

    invoke-virtual {p0}, Landroid/widget/ProgressBar;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    sget v6, Lcom/hozon/R$dimen;->px_1:I

    invoke-virtual {v5, v6}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v5

    sub-float/2addr v4, v5

    .line 412
    new-instance v5, Landroid/graphics/RectF;

    invoke-direct {v5, v0, v3, v2, v4}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 413
    invoke-virtual {p0}, Landroid/widget/ProgressBar;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v2, Lcom/hozon/R$dimen;->px_4:I

    invoke-virtual {v0, v2}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v0

    float-to-int v0, v0

    int-to-float v0, v0

    invoke-virtual {p0}, Landroid/widget/ProgressBar;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    sget v3, Lcom/hozon/R$dimen;->px_4:I

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v2

    float-to-int v2, v2

    int-to-float v2, v2

    iget-object v3, p0, Lcom/hozonauto/widget/progressbarlayout/HzWidenSeekBar;->mProgressPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v5, v0, v2, v3}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 416
    :cond_cf
    iget-boolean v0, p0, Lcom/hozonauto/widget/progressbarlayout/HzWidenSeekBar;->mTouchActionIsUp:Z

    if-nez v0, :cond_db

    iget-boolean v0, p0, Lcom/hozonauto/widget/progressbarlayout/HzWidenSeekBar;->mHasPop:Z

    if-eqz v0, :cond_db

    .line 417
    invoke-direct {p0, p1, v1}, Lcom/hozonauto/widget/progressbarlayout/HzWidenSeekBar;->drawPop(Landroid/graphics/Canvas;I)V

    goto :goto_de

    .line 419
    :cond_db
    invoke-direct {p0, p1}, Lcom/hozonauto/widget/progressbarlayout/HzWidenSeekBar;->drawEndText(Landroid/graphics/Canvas;)V

    .line 426
    :goto_de
    invoke-direct {p0, p1}, Lcom/hozonauto/widget/progressbarlayout/HzWidenSeekBar;->drawStartIcon(Landroid/graphics/Canvas;)V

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

    .line 369
    invoke-super/range {p0 .. p5}, Landroid/widget/ProgressBar;->onLayout(ZIIII)V

    .line 372
    iget p1, p0, Lcom/hozonauto/widget/progressbarlayout/HzWidenSeekBar;->mCurProgress:I

    invoke-direct {p0, p1}, Lcom/hozonauto/widget/progressbarlayout/HzWidenSeekBar;->getDrawX(I)F

    move-result p1

    iput p1, p0, Lcom/hozonauto/widget/progressbarlayout/HzWidenSeekBar;->mDrawX:F

    .line 374
    iget p1, p0, Lcom/hozonauto/widget/progressbarlayout/HzWidenSeekBar;->mMinControlProgress:I

    invoke-direct {p0, p1}, Lcom/hozonauto/widget/progressbarlayout/HzWidenSeekBar;->getDrawX(I)F

    move-result p1

    iput p1, p0, Lcom/hozonauto/widget/progressbarlayout/HzWidenSeekBar;->mMinControlCurX:F

    .line 375
    iget p2, p0, Lcom/hozonauto/widget/progressbarlayout/HzWidenSeekBar;->mDrawX:F

    cmpg-float p2, p2, p1

    if-gez p2, :cond_1b

    .line 376
    iput p1, p0, Lcom/hozonauto/widget/progressbarlayout/HzWidenSeekBar;->mDrawX:F

    :cond_1b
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

    .line 345
    iget p2, p0, Lcom/hozonauto/widget/progressbarlayout/HzWidenSeekBar;->mProgressBarHeight:F

    iget v0, p0, Lcom/hozonauto/widget/progressbarlayout/HzWidenSeekBar;->mPopHeight:F

    add-float/2addr p2, v0

    invoke-virtual {p0}, Landroid/widget/ProgressBar;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v1, Lcom/hozon/R$dimen;->px_4:I

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v0

    add-float/2addr p2, v0

    float-to-int p2, p2

    const/high16 v0, 0x40000000    # 2.0f

    invoke-static {p2, v0}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result p2

    .line 346
    invoke-super {p0, p1, p2}, Landroid/widget/ProgressBar;->onMeasure(II)V

    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .registers 5
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "event"
        }
    .end annotation

    .line 534
    iget-boolean v0, p0, Lcom/hozonauto/widget/progressbarlayout/HzWidenSeekBar;->mCanDragable:Z

    const/4 v1, 0x0

    if-nez v0, :cond_6

    return v1

    .line 537
    :cond_6
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    iput v0, p0, Lcom/hozonauto/widget/progressbarlayout/HzWidenSeekBar;->mCurX:F

    .line 539
    iget v2, p0, Lcom/hozonauto/widget/progressbarlayout/HzWidenSeekBar;->mMinControlProgress:I

    if-eqz v2, :cond_18

    iget v2, p0, Lcom/hozonauto/widget/progressbarlayout/HzWidenSeekBar;->mMinControlCurX:F

    cmpg-float v0, v0, v2

    if-gtz v0, :cond_18

    .line 540
    iput v2, p0, Lcom/hozonauto/widget/progressbarlayout/HzWidenSeekBar;->mCurX:F

    .line 546
    :cond_18
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    const/4 v2, 0x1

    if-eqz v0, :cond_5e

    if-eq v0, v2, :cond_49

    const/4 v1, 0x2

    if-eq v0, v1, :cond_2f

    const/4 v1, 0x3

    if-eq v0, v1, :cond_28

    goto :goto_2a

    .line 583
    :cond_28
    iput-boolean v2, p0, Lcom/hozonauto/widget/progressbarlayout/HzWidenSeekBar;->mTouchActionIsUp:Z

    .line 587
    :goto_2a
    invoke-super {p0, p1}, Landroid/widget/ProgressBar;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1

    .line 569
    :cond_2f
    invoke-virtual {p0}, Landroid/widget/ProgressBar;->getParent()Landroid/view/ViewParent;

    move-result-object p1

    invoke-interface {p1, v2}, Landroid/view/ViewParent;->requestDisallowInterceptTouchEvent(Z)V

    .line 570
    iget-boolean p1, p0, Lcom/hozonauto/widget/progressbarlayout/HzWidenSeekBar;->mStartDragging:Z

    if-nez p1, :cond_43

    .line 571
    iput-boolean v2, p0, Lcom/hozonauto/widget/progressbarlayout/HzWidenSeekBar;->mStartDragging:Z

    .line 572
    iget-object p1, p0, Lcom/hozonauto/widget/progressbarlayout/HzWidenSeekBar;->mOnSeekBarChangeListener:Lcom/hozonauto/widget/progressbarlayout/HzWidenSeekBar$OnSeekBarChangeListener;

    if-eqz p1, :cond_43

    .line 573
    invoke-interface {p1, p0}, Lcom/hozonauto/widget/progressbarlayout/HzWidenSeekBar$OnSeekBarChangeListener;->onStartTrackingTouch(Lcom/hozonauto/widget/progressbarlayout/HzWidenSeekBar;)V

    .line 578
    :cond_43
    iget p1, p0, Lcom/hozonauto/widget/progressbarlayout/HzWidenSeekBar;->mCurX:F

    invoke-direct {p0, p1}, Lcom/hozonauto/widget/progressbarlayout/HzWidenSeekBar;->caculateProgress(F)V

    return v2

    .line 558
    :cond_49
    iput-boolean v2, p0, Lcom/hozonauto/widget/progressbarlayout/HzWidenSeekBar;->mTouchActionIsUp:Z

    .line 559
    iget p1, p0, Lcom/hozonauto/widget/progressbarlayout/HzWidenSeekBar;->mCurX:F

    invoke-direct {p0, p1}, Lcom/hozonauto/widget/progressbarlayout/HzWidenSeekBar;->caculateProgress(F)V

    .line 560
    iget-boolean p1, p0, Lcom/hozonauto/widget/progressbarlayout/HzWidenSeekBar;->mStartDragging:Z

    if-eqz p1, :cond_5d

    .line 561
    iput-boolean v1, p0, Lcom/hozonauto/widget/progressbarlayout/HzWidenSeekBar;->mStartDragging:Z

    .line 562
    iget-object p1, p0, Lcom/hozonauto/widget/progressbarlayout/HzWidenSeekBar;->mOnSeekBarChangeListener:Lcom/hozonauto/widget/progressbarlayout/HzWidenSeekBar$OnSeekBarChangeListener;

    if-eqz p1, :cond_5d

    .line 563
    invoke-interface {p1, p0}, Lcom/hozonauto/widget/progressbarlayout/HzWidenSeekBar$OnSeekBarChangeListener;->onEndTrackingTouch(Lcom/hozonauto/widget/progressbarlayout/HzWidenSeekBar;)V

    :cond_5d
    return v2

    .line 548
    :cond_5e
    iput-boolean v1, p0, Lcom/hozonauto/widget/progressbarlayout/HzWidenSeekBar;->mTouchActionIsUp:Z

    .line 551
    iget p1, p0, Lcom/hozonauto/widget/progressbarlayout/HzWidenSeekBar;->mCurX:F

    invoke-direct {p0, p1}, Lcom/hozonauto/widget/progressbarlayout/HzWidenSeekBar;->caculateProgress(F)V

    return v2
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

    .line 254
    iget v0, p0, Lcom/hozonauto/widget/progressbarlayout/HzWidenSeekBar;->mMinProgress:I

    .line 255
    iget v1, p0, Lcom/hozonauto/widget/progressbarlayout/HzWidenSeekBar;->mMinControlProgress:I

    if-le v1, v0, :cond_7

    move v0, v1

    :cond_7
    if-ge p1, v0, :cond_a

    move p1, v0

    .line 259
    :cond_a
    iget v0, p0, Lcom/hozonauto/widget/progressbarlayout/HzWidenSeekBar;->mMaxProgress:I

    if-le p1, v0, :cond_f

    move p1, v0

    .line 260
    :cond_f
    iput p1, p0, Lcom/hozonauto/widget/progressbarlayout/HzWidenSeekBar;->mCurProgress:I

    .line 261
    invoke-direct {p0, p1}, Lcom/hozonauto/widget/progressbarlayout/HzWidenSeekBar;->getDrawX(I)F

    move-result p1

    iput p1, p0, Lcom/hozonauto/widget/progressbarlayout/HzWidenSeekBar;->mDrawX:F

    .line 262
    invoke-virtual {p0}, Landroid/widget/ProgressBar;->invalidate()V

    .line 263
    iget-object p1, p0, Lcom/hozonauto/widget/progressbarlayout/HzWidenSeekBar;->mOnSeekBarChangeListener:Lcom/hozonauto/widget/progressbarlayout/HzWidenSeekBar$OnSeekBarChangeListener;

    if-eqz p1, :cond_23

    .line 264
    iget v0, p0, Lcom/hozonauto/widget/progressbarlayout/HzWidenSeekBar;->mCurProgress:I

    invoke-interface {p1, p0, v0}, Lcom/hozonauto/widget/progressbarlayout/HzWidenSeekBar$OnSeekBarChangeListener;->onSetCurProgress(Landroid/view/View;I)V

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

    .line 636
    iput-boolean p1, p0, Lcom/hozonauto/widget/progressbarlayout/HzWidenSeekBar;->mCanDragable:Z

    return-void
.end method

.method public setEnable(Z)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "enable"
        }
    .end annotation

    .line 242
    iput-boolean p1, p0, Lcom/hozonauto/widget/progressbarlayout/HzWidenSeekBar;->isEnable:Z

    .line 243
    invoke-virtual {p0, p1}, Lcom/hozonauto/widget/progressbarlayout/HzWidenSeekBar;->setDragable(Z)V

    .line 244
    invoke-direct {p0}, Lcom/hozonauto/widget/progressbarlayout/HzWidenSeekBar;->setProgressBarColor()V

    .line 245
    invoke-virtual {p0}, Landroid/widget/ProgressBar;->invalidate()V

    return-void
.end method

.method public setHasPop(Z)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "hasPop"
        }
    .end annotation

    .line 187
    iput-boolean p1, p0, Lcom/hozonauto/widget/progressbarlayout/HzWidenSeekBar;->mHasPop:Z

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

    .line 654
    iput p1, p0, Lcom/hozonauto/widget/progressbarlayout/HzWidenSeekBar;->mMaxProgress:I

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

    .line 664
    iput p1, p0, Lcom/hozonauto/widget/progressbarlayout/HzWidenSeekBar;->mMinProgress:I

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

    .line 274
    iput p1, p0, Lcom/hozonauto/widget/progressbarlayout/HzWidenSeekBar;->mMinControlProgress:I

    .line 275
    iget v0, p0, Lcom/hozonauto/widget/progressbarlayout/HzWidenSeekBar;->mMinProgress:I

    sub-int/2addr p1, v0

    invoke-virtual {p0}, Landroid/widget/ProgressBar;->getWidth()I

    move-result v0

    mul-int/2addr p1, v0

    iget v0, p0, Lcom/hozonauto/widget/progressbarlayout/HzWidenSeekBar;->mMaxProgress:I

    iget v1, p0, Lcom/hozonauto/widget/progressbarlayout/HzWidenSeekBar;->mMinProgress:I

    sub-int/2addr v0, v1

    div-int/2addr p1, v0

    int-to-float p1, p1

    iput p1, p0, Lcom/hozonauto/widget/progressbarlayout/HzWidenSeekBar;->mMinControlCurX:F

    .line 276
    iget p1, p0, Lcom/hozonauto/widget/progressbarlayout/HzWidenSeekBar;->mMinControlProgress:I

    invoke-virtual {p0, p1}, Lcom/hozonauto/widget/progressbarlayout/HzWidenSeekBar;->setCurProgress(I)V

    return-void
.end method

.method public setOnPopChangeListener(Lcom/hozonauto/widget/progressbarlayout/HzWidenSeekBar$OnPopChangeListener;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "onPopChangeListener"
        }
    .end annotation

    .line 689
    iput-object p1, p0, Lcom/hozonauto/widget/progressbarlayout/HzWidenSeekBar;->mOnPopChangeListener:Lcom/hozonauto/widget/progressbarlayout/HzWidenSeekBar$OnPopChangeListener;

    return-void
.end method

.method public setOnSeekBarChangeListener(Lcom/hozonauto/widget/progressbarlayout/HzWidenSeekBar$OnSeekBarChangeListener;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "listener"
        }
    .end annotation

    .line 350
    iput-object p1, p0, Lcom/hozonauto/widget/progressbarlayout/HzWidenSeekBar;->mOnSeekBarChangeListener:Lcom/hozonauto/widget/progressbarlayout/HzWidenSeekBar$OnSeekBarChangeListener;

    return-void
.end method

.method public setStartIconRes(I)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "iconRes"
        }
    .end annotation

    if-eqz p1, :cond_16

    .line 206
    iput p1, p0, Lcom/hozonauto/widget/progressbarlayout/HzWidenSeekBar;->mStartIconRes:I

    .line 207
    invoke-virtual {p0}, Landroid/widget/ProgressBar;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0, p1}, Landroidx/core/content/ContextCompat;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/hozonauto/widget/progressbarlayout/HzWidenSeekBar;->drawableToBitamp(Landroid/graphics/drawable/Drawable;)Landroid/graphics/Bitmap;

    move-result-object p1

    iput-object p1, p0, Lcom/hozonauto/widget/progressbarlayout/HzWidenSeekBar;->mStartIconBitmap:Landroid/graphics/Bitmap;

    .line 208
    invoke-virtual {p0}, Landroid/widget/ProgressBar;->invalidate()V

    goto :goto_1b

    :cond_16
    const/16 p1, 0x8

    .line 210
    invoke-virtual {p0, p1}, Lcom/hozonauto/widget/progressbarlayout/HzWidenSeekBar;->setStartIconVisible(I)V

    :goto_1b
    return-void
.end method

.method public setStartIconVisible(I)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "visible"
        }
    .end annotation

    if-eqz p1, :cond_8

    const/4 p1, 0x0

    .line 231
    iput-object p1, p0, Lcom/hozonauto/widget/progressbarlayout/HzWidenSeekBar;->mStartIconBitmap:Landroid/graphics/Bitmap;

    .line 232
    invoke-virtual {p0}, Landroid/widget/ProgressBar;->invalidate()V

    :cond_8
    return-void
.end method

.method public setStartText(Ljava/lang/String;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "startText"
        }
    .end annotation

    .line 220
    iput-object p1, p0, Lcom/hozonauto/widget/progressbarlayout/HzWidenSeekBar;->mStartTextStr:Ljava/lang/String;

    .line 221
    invoke-virtual {p0}, Landroid/widget/ProgressBar;->invalidate()V

    return-void
.end method
