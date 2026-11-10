.class public Lcom/hozonauto/widget/HzWidenSeekBar;
.super Landroid/widget/ProgressBar;
.source "HzWidenSeekBar.java"


# annotations
.annotation build Landroidx/annotation/Keep;
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/hozonauto/widget/HzWidenSeekBar$OnSeekBarChangeListener;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "HzWideSeekBar"


# instance fields
.field private final DEFAULT_PROGRESS_MAX:I

.field private configChangedUtils:Lcom/hozonauto/widget/utils/ConfigChangedUtils;

.field private endTextIsVisible:I

.field private isEnable:Z

.field private mBgBitmap:Landroid/graphics/Bitmap;

.field private mBgPaint:Landroid/graphics/Paint;

.field private mBitmap:Landroid/graphics/Bitmap;

.field private mCanDragable:Z

.field private mContentDescription:Ljava/lang/String;

.field private mContext:Landroid/content/Context;

.field private mCurProgress:I

.field private mCurProgressLineStopX:F

.field private mCurX:F

.field private mDrawX:F

.field private mEndText:Ljava/lang/String;

.field private mEndTextColor:I

.field private mEndTextPaint:Landroid/text/TextPaint;

.field private mEndTextSuffix:Ljava/lang/String;

.field private mHasPop:Z

.field private mMaxProgress:I

.field private mMinControlCurX:F

.field private mMinControlProgress:I

.field private mMinProgress:I

.field private mOnSeekBarChangeListener:Lcom/hozonauto/widget/HzWidenSeekBar$OnSeekBarChangeListener;

.field private mPopHeight:F

.field private mPopTextColor:I

.field private mPopTextPaint:Landroid/text/TextPaint;

.field private mPopWidth:F

.field private mPrePrpogress:I

.field private mProgressBarBgColor:I

.field private mProgressBarColor:I

.field private mProgressBarHeight:F

.field private mProgressBgdrawable:Landroid/graphics/drawable/Drawable;

.field private mProgressBitmap:Landroid/graphics/Bitmap;

.field private mProgressPaint:Landroid/graphics/Paint;

.field private mProgressdrawable:Landroid/graphics/drawable/Drawable;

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

.field private mTouchDown:Z

.field mTypeface:Landroid/graphics/Typeface;

.field private moveSmallThanMinControl:Z

.field private popTotalHeight:F

.field private final strokeWith:F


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

    .line 87
    invoke-direct {p0, p1, v0}, Lcom/hozonauto/widget/HzWidenSeekBar;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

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

    .line 91
    invoke-direct {p0, p1, p2, v0}, Lcom/hozonauto/widget/HzWidenSeekBar;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .registers 9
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

    .line 96
    invoke-direct {p0, p1, p2, p3}, Landroid/widget/ProgressBar;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const/4 p3, 0x0

    .line 46
    iput p3, p0, Lcom/hozonauto/widget/HzWidenSeekBar;->mThumbRadius:F

    const/16 v0, -0x64

    .line 59
    iput v0, p0, Lcom/hozonauto/widget/HzWidenSeekBar;->mPrePrpogress:I

    const/high16 v0, -0x3d380000    # -100.0f

    .line 60
    iput v0, p0, Lcom/hozonauto/widget/HzWidenSeekBar;->mCurProgressLineStopX:F

    const/16 v0, 0x64

    .line 61
    iput v0, p0, Lcom/hozonauto/widget/HzWidenSeekBar;->DEFAULT_PROGRESS_MAX:I

    const/4 v0, 0x0

    .line 62
    iput-boolean v0, p0, Lcom/hozonauto/widget/HzWidenSeekBar;->mStartDragging:Z

    const/4 v1, 0x1

    .line 63
    iput-boolean v1, p0, Lcom/hozonauto/widget/HzWidenSeekBar;->mCanDragable:Z

    const-string v2, ""

    .line 64
    iput-object v2, p0, Lcom/hozonauto/widget/HzWidenSeekBar;->mContentDescription:Ljava/lang/String;

    .line 65
    iput-boolean v0, p0, Lcom/hozonauto/widget/HzWidenSeekBar;->moveSmallThanMinControl:Z

    .line 66
    invoke-virtual {p0}, Landroid/widget/ProgressBar;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    sget v4, Lcom/hozon/R$dimen;->px_22:I

    invoke-virtual {v3, v4}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v3

    iput v3, p0, Lcom/hozonauto/widget/HzWidenSeekBar;->mPopWidth:F

    .line 67
    invoke-virtual {p0}, Landroid/widget/ProgressBar;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    sget v4, Lcom/hozon/R$dimen;->px_28:I

    invoke-virtual {v3, v4}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v3

    iput v3, p0, Lcom/hozonauto/widget/HzWidenSeekBar;->mPopHeight:F

    .line 68
    iput-boolean v1, p0, Lcom/hozonauto/widget/HzWidenSeekBar;->isEnable:Z

    .line 69
    iput-boolean v1, p0, Lcom/hozonauto/widget/HzWidenSeekBar;->mHasPop:Z

    .line 70
    iput p3, p0, Lcom/hozonauto/widget/HzWidenSeekBar;->popTotalHeight:F

    .line 79
    iput-object v2, p0, Lcom/hozonauto/widget/HzWidenSeekBar;->mEndText:Ljava/lang/String;

    .line 80
    iput v0, p0, Lcom/hozonauto/widget/HzWidenSeekBar;->endTextIsVisible:I

    .line 82
    invoke-virtual {p0}, Landroid/widget/ProgressBar;->getResources()Landroid/content/res/Resources;

    move-result-object p3

    sget v2, Lcom/hozon/R$dimen;->px_1:I

    invoke-virtual {p3, v2}, Landroid/content/res/Resources;->getDimension(I)F

    move-result p3

    iput p3, p0, Lcom/hozonauto/widget/HzWidenSeekBar;->strokeWith:F

    .line 326
    invoke-virtual {p0}, Landroid/widget/ProgressBar;->getResources()Landroid/content/res/Resources;

    move-result-object p3

    sget v2, Lcom/hozon/R$font;->fzlt_black_simple:I

    invoke-virtual {p3, v2}, Landroid/content/res/Resources;->getFont(I)Landroid/graphics/Typeface;

    move-result-object p3

    iput-object p3, p0, Lcom/hozonauto/widget/HzWidenSeekBar;->mTypeface:Landroid/graphics/Typeface;

    .line 644
    iput-boolean v0, p0, Lcom/hozonauto/widget/HzWidenSeekBar;->mTouchDown:Z

    .line 97
    new-instance p3, Lcom/hozonauto/widget/utils/ConfigChangedUtils;

    invoke-virtual {p0}, Landroid/widget/ProgressBar;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    invoke-direct {p3, v0}, Lcom/hozonauto/widget/utils/ConfigChangedUtils;-><init>(Landroid/content/res/Configuration;)V

    iput-object p3, p0, Lcom/hozonauto/widget/HzWidenSeekBar;->configChangedUtils:Lcom/hozonauto/widget/utils/ConfigChangedUtils;

    .line 98
    iput-object p1, p0, Lcom/hozonauto/widget/HzWidenSeekBar;->mContext:Landroid/content/Context;

    .line 99
    invoke-direct {p0, p1, p2}, Lcom/hozonauto/widget/HzWidenSeekBar;->initAttrs(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 100
    invoke-virtual {p0}, Landroid/widget/ProgressBar;->getContext()Landroid/content/Context;

    move-result-object p1

    sget p2, Lcom/hozon/R$drawable;->ic_icon_seekbar_pop:I

    invoke-static {p1, p2}, Landroidx/core/content/ContextCompat;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    invoke-static {p1}, Lcom/hozonauto/widget/utils/BitmapUtils;->drawableToBitamp(Landroid/graphics/drawable/Drawable;)Landroid/graphics/Bitmap;

    move-result-object p1

    iput-object p1, p0, Lcom/hozonauto/widget/HzWidenSeekBar;->mBitmap:Landroid/graphics/Bitmap;

    .line 101
    invoke-direct {p0}, Lcom/hozonauto/widget/HzWidenSeekBar;->initPaint()V

    .line 102
    iget-boolean p1, p0, Lcom/hozonauto/widget/HzWidenSeekBar;->mHasPop:Z

    if-eqz p1, :cond_94

    .line 103
    iget p1, p0, Lcom/hozonauto/widget/HzWidenSeekBar;->mPopHeight:F

    invoke-virtual {p0}, Landroid/widget/ProgressBar;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    sget p3, Lcom/hozon/R$dimen;->px_4:I

    invoke-virtual {p2, p3}, Landroid/content/res/Resources;->getDimension(I)F

    move-result p2

    add-float/2addr p1, p2

    iput p1, p0, Lcom/hozonauto/widget/HzWidenSeekBar;->popTotalHeight:F

    .line 105
    :cond_94
    invoke-virtual {p0, v1}, Landroid/widget/ProgressBar;->setClickable(Z)V

    return-void
.end method

.method private caculateProgress(F)V
    .registers 6
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "x"
        }
    .end annotation

    .line 741
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "caculateProgress: x ="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "HzWideSeekBar"

    invoke-static {v1, v0}, Lcom/hozonauto/widget/utils/ULog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 742
    iget v0, p0, Lcom/hozonauto/widget/HzWidenSeekBar;->strokeWith:F

    cmpg-float v2, p1, v0

    if-gez v2, :cond_1d

    move p1, v0

    :cond_1d
    const/4 v0, 0x0

    .line 747
    iget-boolean v2, p0, Lcom/hozonauto/widget/HzWidenSeekBar;->mHasPop:Z

    if-eqz v2, :cond_27

    .line 748
    iget v0, p0, Lcom/hozonauto/widget/HzWidenSeekBar;->mPopWidth:F

    float-to-int v0, v0

    div-int/lit8 v0, v0, 0x2

    :cond_27
    int-to-float v2, v0

    cmpg-float v3, p1, v2

    if-gtz v3, :cond_2d

    move p1, v2

    .line 753
    :cond_2d
    invoke-virtual {p0}, Landroid/widget/ProgressBar;->getWidth()I

    move-result v2

    sub-int/2addr v2, v0

    int-to-float v2, v2

    cmpl-float v2, p1, v2

    if-ltz v2, :cond_3d

    .line 754
    invoke-virtual {p0}, Landroid/widget/ProgressBar;->getWidth()I

    move-result p1

    sub-int/2addr p1, v0

    int-to-float p1, p1

    .line 759
    :cond_3d
    invoke-direct {p0, p1}, Lcom/hozonauto/widget/HzWidenSeekBar;->getProgress(F)I

    move-result v0

    iput v0, p0, Lcom/hozonauto/widget/HzWidenSeekBar;->mCurProgress:I

    .line 760
    invoke-direct {p0, v0}, Lcom/hozonauto/widget/HzWidenSeekBar;->getDrawX(I)F

    move-result v0

    iput v0, p0, Lcom/hozonauto/widget/HzWidenSeekBar;->mDrawX:F

    .line 762
    invoke-virtual {p0}, Landroid/widget/ProgressBar;->invalidate()V

    .line 763
    iget-object v0, p0, Lcom/hozonauto/widget/HzWidenSeekBar;->mOnSeekBarChangeListener:Lcom/hozonauto/widget/HzWidenSeekBar$OnSeekBarChangeListener;

    if-eqz v0, :cond_a9

    iget v0, p0, Lcom/hozonauto/widget/HzWidenSeekBar;->mPrePrpogress:I

    iget v2, p0, Lcom/hozonauto/widget/HzWidenSeekBar;->mCurProgress:I

    if-eq v0, v2, :cond_a9

    .line 764
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "caculateProgress: getWidth="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Landroid/widget/ProgressBar;->getWidth()I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " x="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string p1, " mThumbRadius="

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p1, p0, Lcom/hozonauto/widget/HzWidenSeekBar;->mThumbRadius:F

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string p1, " mMaxProgress = "

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p1, p0, Lcom/hozonauto/widget/HzWidenSeekBar;->mMaxProgress:I

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " mMinProgress="

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p1, p0, Lcom/hozonauto/widget/HzWidenSeekBar;->mMinProgress:I

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " mCurProgress="

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p1, p0, Lcom/hozonauto/widget/HzWidenSeekBar;->mCurProgress:I

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 767
    iget-object p1, p0, Lcom/hozonauto/widget/HzWidenSeekBar;->mOnSeekBarChangeListener:Lcom/hozonauto/widget/HzWidenSeekBar$OnSeekBarChangeListener;

    iget v0, p0, Lcom/hozonauto/widget/HzWidenSeekBar;->mCurProgress:I

    invoke-interface {p1, p0, v0}, Lcom/hozonauto/widget/HzWidenSeekBar$OnSeekBarChangeListener;->onProgressChanged(Landroid/view/View;I)V

    .line 771
    iget p1, p0, Lcom/hozonauto/widget/HzWidenSeekBar;->mCurProgress:I

    iput p1, p0, Lcom/hozonauto/widget/HzWidenSeekBar;->mPrePrpogress:I

    :cond_a9
    return-void
.end method

.method private drawEndText(Landroid/graphics/Canvas;)V
    .registers 8
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "canvas"
        }
    .end annotation

    .line 557
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    .line 558
    iget-object v1, p0, Lcom/hozonauto/widget/HzWidenSeekBar;->mEndText:Ljava/lang/String;

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_2d

    .line 559
    new-instance v1, Ljava/lang/StringBuffer;

    invoke-direct {v1}, Ljava/lang/StringBuffer;-><init>()V

    .line 560
    iget v2, p0, Lcom/hozonauto/widget/HzWidenSeekBar;->mCurProgress:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    .line 561
    iget-object v2, p0, Lcom/hozonauto/widget/HzWidenSeekBar;->mEndTextSuffix:Ljava/lang/String;

    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_24

    .line 562
    iget-object v2, p0, Lcom/hozonauto/widget/HzWidenSeekBar;->mEndTextSuffix:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 564
    :cond_24
    invoke-virtual {v1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    goto :goto_2f

    .line 566
    :cond_2d
    iget-object v1, p0, Lcom/hozonauto/widget/HzWidenSeekBar;->mEndText:Ljava/lang/String;

    .line 568
    :goto_2f
    iget v2, p0, Lcom/hozonauto/widget/HzWidenSeekBar;->endTextIsVisible:I

    if-eqz v2, :cond_35

    const-string v1, ""

    .line 572
    :cond_35
    iget-object v2, p0, Lcom/hozonauto/widget/HzWidenSeekBar;->mEndTextPaint:Landroid/text/TextPaint;

    iget v3, p0, Lcom/hozonauto/widget/HzWidenSeekBar;->mEndTextColor:I

    invoke-virtual {v2, v3}, Landroid/text/TextPaint;->setColor(I)V

    .line 573
    iget-object v2, p0, Lcom/hozonauto/widget/HzWidenSeekBar;->mEndTextPaint:Landroid/text/TextPaint;

    const/4 v3, 0x0

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v4

    invoke-virtual {v2, v1, v3, v4, v0}, Landroid/text/TextPaint;->getTextBounds(Ljava/lang/String;IILandroid/graphics/Rect;)V

    .line 576
    iget-boolean v2, p0, Lcom/hozonauto/widget/HzWidenSeekBar;->mHasPop:Z

    const/high16 v3, 0x40000000    # 2.0f

    if-eqz v2, :cond_65

    .line 577
    invoke-virtual {p0}, Landroid/widget/ProgressBar;->getWidth()I

    move-result v2

    int-to-float v2, v2

    iget v4, p0, Lcom/hozonauto/widget/HzWidenSeekBar;->mPopWidth:F

    div-float/2addr v4, v3

    sub-float/2addr v2, v4

    invoke-virtual {p0}, Landroid/widget/ProgressBar;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    sget v5, Lcom/hozon/R$dimen;->px_7:I

    invoke-virtual {v4, v5}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v4

    sub-float/2addr v2, v4

    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v0

    goto :goto_79

    .line 579
    :cond_65
    invoke-virtual {p0}, Landroid/widget/ProgressBar;->getWidth()I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {p0}, Landroid/widget/ProgressBar;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    sget v5, Lcom/hozon/R$dimen;->px_7:I

    invoke-virtual {v4, v5}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v4

    sub-float/2addr v2, v4

    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v0

    :goto_79
    int-to-float v0, v0

    sub-float/2addr v2, v0

    float-to-int v0, v2

    .line 584
    iget-object v2, p0, Lcom/hozonauto/widget/HzWidenSeekBar;->mPopTextPaint:Landroid/text/TextPaint;

    invoke-virtual {v2}, Landroid/text/TextPaint;->getFontMetricsInt()Landroid/graphics/Paint$FontMetricsInt;

    move-result-object v2

    .line 585
    iget v4, v2, Landroid/graphics/Paint$FontMetricsInt;->bottom:I

    iget v2, v2, Landroid/graphics/Paint$FontMetricsInt;->top:I

    sub-int v2, v4, v2

    div-int/lit8 v2, v2, 0x2

    sub-int/2addr v2, v4

    .line 587
    iget v4, p0, Lcom/hozonauto/widget/HzWidenSeekBar;->mProgressBarHeight:F

    div-float/2addr v4, v3

    iget v3, p0, Lcom/hozonauto/widget/HzWidenSeekBar;->popTotalHeight:F

    add-float/2addr v4, v3

    int-to-float v2, v2

    add-float/2addr v4, v2

    float-to-int v2, v4

    int-to-float v0, v0

    int-to-float v2, v2

    .line 588
    iget-object v3, p0, Lcom/hozonauto/widget/HzWidenSeekBar;->mEndTextPaint:Landroid/text/TextPaint;

    invoke-virtual {p1, v1, v0, v2, v3}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    return-void
.end method

.method private drawPop(Landroid/graphics/Canvas;I)V
    .registers 10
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

    .line 621
    iget-object v0, p0, Lcom/hozonauto/widget/HzWidenSeekBar;->mBitmap:Landroid/graphics/Bitmap;

    if-nez v0, :cond_5

    return-void

    .line 625
    :cond_5
    new-instance v0, Landroid/graphics/Rect;

    iget-object v1, p0, Lcom/hozonauto/widget/HzWidenSeekBar;->mBitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    iget-object v2, p0, Lcom/hozonauto/widget/HzWidenSeekBar;->mBitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v2

    const/4 v3, 0x0

    invoke-direct {v0, v3, v3, v1, v2}, Landroid/graphics/Rect;-><init>(IIII)V

    .line 626
    new-instance v1, Landroid/graphics/Rect;

    int-to-float v2, p2

    iget v4, p0, Lcom/hozonauto/widget/HzWidenSeekBar;->mPopWidth:F

    const/high16 v5, 0x40000000    # 2.0f

    div-float v6, v4, v5

    sub-float v6, v2, v6

    float-to-int v6, v6

    div-float/2addr v4, v5

    add-float/2addr v2, v4

    float-to-int v2, v2

    iget v4, p0, Lcom/hozonauto/widget/HzWidenSeekBar;->mPopHeight:F

    float-to-int v4, v4

    invoke-direct {v1, v6, v3, v2, v4}, Landroid/graphics/Rect;-><init>(IIII)V

    .line 627
    iget-object v2, p0, Lcom/hozonauto/widget/HzWidenSeekBar;->mBitmap:Landroid/graphics/Bitmap;

    iget-object v4, p0, Lcom/hozonauto/widget/HzWidenSeekBar;->mThumbPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v2, v0, v1, v4}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/Rect;Landroid/graphics/Paint;)V

    .line 630
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    .line 631
    iget v1, p0, Lcom/hozonauto/widget/HzWidenSeekBar;->mCurProgress:I

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    .line 632
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "popStr="

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v4, "HzWideSeekBar"

    invoke-static {v4, v2}, Lcom/hozonauto/widget/utils/ULog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 633
    iget-object v2, p0, Lcom/hozonauto/widget/HzWidenSeekBar;->mPopTextPaint:Landroid/text/TextPaint;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v4

    invoke-virtual {v2, v1, v3, v4, v0}, Landroid/text/TextPaint;->getTextBounds(Ljava/lang/String;IILandroid/graphics/Rect;)V

    .line 635
    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v0

    div-int/lit8 v0, v0, 0x2

    sub-int/2addr p2, v0

    .line 636
    iget-object v0, p0, Lcom/hozonauto/widget/HzWidenSeekBar;->mPopTextPaint:Landroid/text/TextPaint;

    iget v2, p0, Lcom/hozonauto/widget/HzWidenSeekBar;->mPopTextColor:I

    invoke-virtual {v0, v2}, Landroid/text/TextPaint;->setColor(I)V

    .line 638
    iget-object v0, p0, Lcom/hozonauto/widget/HzWidenSeekBar;->mPopTextPaint:Landroid/text/TextPaint;

    invoke-virtual {v0}, Landroid/text/TextPaint;->getFontMetricsInt()Landroid/graphics/Paint$FontMetricsInt;

    move-result-object v0

    .line 639
    iget v2, v0, Landroid/graphics/Paint$FontMetricsInt;->bottom:I

    iget v0, v0, Landroid/graphics/Paint$FontMetricsInt;->top:I

    sub-int v0, v2, v0

    div-int/lit8 v0, v0, 0x2

    sub-int/2addr v0, v2

    .line 640
    invoke-virtual {p0}, Landroid/widget/ProgressBar;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    sget v3, Lcom/hozon/R$dimen;->px_11:I

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v2

    float-to-int v2, v2

    add-int/2addr v2, v0

    int-to-float p2, p2

    int-to-float v0, v2

    .line 641
    iget-object v2, p0, Lcom/hozonauto/widget/HzWidenSeekBar;->mPopTextPaint:Landroid/text/TextPaint;

    invoke-virtual {p1, v1, p2, v0, v2}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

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

    .line 538
    iget-object v0, p0, Lcom/hozonauto/widget/HzWidenSeekBar;->mStartIconBitmap:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_60

    .line 539
    new-instance v0, Landroid/graphics/Rect;

    iget-object v1, p0, Lcom/hozonauto/widget/HzWidenSeekBar;->mStartIconBitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    iget-object v2, p0, Lcom/hozonauto/widget/HzWidenSeekBar;->mStartIconBitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v2

    const/4 v3, 0x0

    invoke-direct {v0, v3, v3, v1, v2}, Landroid/graphics/Rect;-><init>(IIII)V

    .line 541
    iget-boolean v1, p0, Lcom/hozonauto/widget/HzWidenSeekBar;->mHasPop:Z

    if-eqz v1, :cond_1f

    .line 542
    iget v1, p0, Lcom/hozonauto/widget/HzWidenSeekBar;->mPopWidth:F

    float-to-int v1, v1

    div-int/lit8 v3, v1, 0x2

    :cond_1f
    int-to-float v1, v3

    .line 544
    invoke-virtual {p0}, Landroid/widget/ProgressBar;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    sget v3, Lcom/hozon/R$dimen;->px_7:I

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v2

    add-float/2addr v1, v2

    float-to-int v1, v1

    .line 545
    iget v2, p0, Lcom/hozonauto/widget/HzWidenSeekBar;->popTotalHeight:F

    invoke-virtual {p0}, Landroid/widget/ProgressBar;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    sget v4, Lcom/hozon/R$dimen;->px_6:I

    invoke-virtual {v3, v4}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v3

    add-float/2addr v2, v3

    float-to-int v2, v2

    int-to-float v3, v1

    .line 546
    invoke-virtual {p0}, Landroid/widget/ProgressBar;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    sget v5, Lcom/hozon/R$dimen;->px_12:I

    invoke-virtual {v4, v5}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v4

    add-float/2addr v3, v4

    float-to-int v3, v3

    int-to-float v4, v2

    .line 547
    invoke-virtual {p0}, Landroid/widget/ProgressBar;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    sget v6, Lcom/hozon/R$dimen;->px_12:I

    invoke-virtual {v5, v6}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v5

    add-float/2addr v4, v5

    float-to-int v4, v4

    .line 548
    new-instance v5, Landroid/graphics/Rect;

    invoke-direct {v5, v1, v2, v3, v4}, Landroid/graphics/Rect;-><init>(IIII)V

    .line 550
    iget-object v1, p0, Lcom/hozonauto/widget/HzWidenSeekBar;->mStartIconBitmap:Landroid/graphics/Bitmap;

    iget-object v2, p0, Lcom/hozonauto/widget/HzWidenSeekBar;->mThumbPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v0, v5, v2}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/Rect;Landroid/graphics/Paint;)V

    :cond_60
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

    .line 592
    iget-object v0, p0, Lcom/hozonauto/widget/HzWidenSeekBar;->mStartTextStr:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_9

    return-void

    .line 595
    :cond_9
    iget-object v0, p0, Lcom/hozonauto/widget/HzWidenSeekBar;->mStartTextPaint:Landroid/text/TextPaint;

    iget v1, p0, Lcom/hozonauto/widget/HzWidenSeekBar;->mStartTextColor:I

    invoke-virtual {v0, v1}, Landroid/text/TextPaint;->setColor(I)V

    .line 596
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    .line 597
    iget-object v1, p0, Lcom/hozonauto/widget/HzWidenSeekBar;->mStartTextPaint:Landroid/text/TextPaint;

    iget-object v2, p0, Lcom/hozonauto/widget/HzWidenSeekBar;->mStartTextStr:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v3

    const/4 v4, 0x0

    invoke-virtual {v1, v2, v4, v3, v0}, Landroid/text/TextPaint;->getTextBounds(Ljava/lang/String;IILandroid/graphics/Rect;)V

    .line 599
    iget-boolean v0, p0, Lcom/hozonauto/widget/HzWidenSeekBar;->mHasPop:Z

    if-eqz v0, :cond_2a

    .line 600
    iget v0, p0, Lcom/hozonauto/widget/HzWidenSeekBar;->mPopWidth:F

    float-to-int v0, v0

    div-int/lit8 v4, v0, 0x2

    :cond_2a
    int-to-float v0, v4

    .line 603
    invoke-virtual {p0}, Landroid/widget/ProgressBar;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sget v2, Lcom/hozon/R$dimen;->px_7:I

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v1

    add-float/2addr v0, v1

    float-to-int v0, v0

    .line 604
    iget-object v1, p0, Lcom/hozonauto/widget/HzWidenSeekBar;->mStartIconBitmap:Landroid/graphics/Bitmap;

    if-eqz v1, :cond_50

    .line 605
    invoke-virtual {p0}, Landroid/widget/ProgressBar;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v1, Lcom/hozon/R$dimen;->px_23:I

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v0

    float-to-int v0, v0

    .line 606
    iget-boolean v1, p0, Lcom/hozonauto/widget/HzWidenSeekBar;->mHasPop:Z

    if-eqz v1, :cond_50

    .line 607
    iget v1, p0, Lcom/hozonauto/widget/HzWidenSeekBar;->mPopWidth:F

    float-to-int v1, v1

    div-int/lit8 v1, v1, 0x2

    add-int/2addr v0, v1

    .line 614
    :cond_50
    iget-object v1, p0, Lcom/hozonauto/widget/HzWidenSeekBar;->mPopTextPaint:Landroid/text/TextPaint;

    invoke-virtual {v1}, Landroid/text/TextPaint;->getFontMetricsInt()Landroid/graphics/Paint$FontMetricsInt;

    move-result-object v1

    .line 615
    iget v2, v1, Landroid/graphics/Paint$FontMetricsInt;->bottom:I

    iget v1, v1, Landroid/graphics/Paint$FontMetricsInt;->top:I

    sub-int v1, v2, v1

    div-int/lit8 v1, v1, 0x2

    sub-int/2addr v1, v2

    .line 616
    iget v2, p0, Lcom/hozonauto/widget/HzWidenSeekBar;->mProgressBarHeight:F

    const/high16 v3, 0x40000000    # 2.0f

    div-float/2addr v2, v3

    iget v3, p0, Lcom/hozonauto/widget/HzWidenSeekBar;->popTotalHeight:F

    add-float/2addr v2, v3

    int-to-float v1, v1

    add-float/2addr v2, v1

    float-to-int v1, v2

    .line 617
    iget-object v2, p0, Lcom/hozonauto/widget/HzWidenSeekBar;->mStartTextStr:Ljava/lang/String;

    int-to-float v0, v0

    int-to-float v1, v1

    iget-object v3, p0, Lcom/hozonauto/widget/HzWidenSeekBar;->mStartTextPaint:Landroid/text/TextPaint;

    invoke-virtual {p1, v2, v0, v1, v3}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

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

    .line 405
    iget v0, p0, Lcom/hozonauto/widget/HzWidenSeekBar;->mMaxProgress:I

    iget v1, p0, Lcom/hozonauto/widget/HzWidenSeekBar;->mMinProgress:I

    if-ne v0, v1, :cond_8

    const/4 p1, 0x0

    return p1

    .line 409
    :cond_8
    iget-boolean v0, p0, Lcom/hozonauto/widget/HzWidenSeekBar;->mHasPop:Z

    if-eqz v0, :cond_3a

    sub-int/2addr p1, v1

    int-to-float p1, p1

    .line 410
    invoke-virtual {p0}, Landroid/widget/ProgressBar;->getWidth()I

    move-result v0

    int-to-float v0, v0

    iget v1, p0, Lcom/hozonauto/widget/HzWidenSeekBar;->mPopWidth:F

    sub-float/2addr v0, v1

    invoke-virtual {p0}, Landroid/widget/ProgressBar;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sget v2, Lcom/hozon/R$dimen;->px_2:I

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v1

    sub-float/2addr v0, v1

    mul-float/2addr p1, v0

    iget v0, p0, Lcom/hozonauto/widget/HzWidenSeekBar;->mMaxProgress:I

    iget v1, p0, Lcom/hozonauto/widget/HzWidenSeekBar;->mMinProgress:I

    sub-int/2addr v0, v1

    int-to-float v0, v0

    div-float/2addr p1, v0

    iget v0, p0, Lcom/hozonauto/widget/HzWidenSeekBar;->mPopWidth:F

    const/high16 v1, 0x40000000    # 2.0f

    div-float/2addr v0, v1

    add-float/2addr p1, v0

    invoke-virtual {p0}, Landroid/widget/ProgressBar;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v1, Lcom/hozon/R$dimen;->px_1:I

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v0

    goto :goto_5e

    :cond_3a
    sub-int/2addr p1, v1

    int-to-float p1, p1

    .line 413
    invoke-virtual {p0}, Landroid/widget/ProgressBar;->getWidth()I

    move-result v0

    int-to-float v0, v0

    invoke-virtual {p0}, Landroid/widget/ProgressBar;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sget v2, Lcom/hozon/R$dimen;->px_2:I

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v1

    sub-float/2addr v0, v1

    mul-float/2addr p1, v0

    iget v0, p0, Lcom/hozonauto/widget/HzWidenSeekBar;->mMaxProgress:I

    iget v1, p0, Lcom/hozonauto/widget/HzWidenSeekBar;->mMinProgress:I

    sub-int/2addr v0, v1

    int-to-float v0, v0

    div-float/2addr p1, v0

    invoke-virtual {p0}, Landroid/widget/ProgressBar;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v1, Lcom/hozon/R$dimen;->px_1:I

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v0

    :goto_5e
    add-float/2addr p1, v0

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

    .line 420
    iget-boolean v0, p0, Lcom/hozonauto/widget/HzWidenSeekBar;->mHasPop:Z

    if-eqz v0, :cond_39

    .line 421
    iget v0, p0, Lcom/hozonauto/widget/HzWidenSeekBar;->mPopWidth:F

    const/high16 v1, 0x40000000    # 2.0f

    div-float/2addr v0, v1

    sub-float/2addr p1, v0

    invoke-virtual {p0}, Landroid/widget/ProgressBar;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v1, Lcom/hozon/R$dimen;->px_1:I

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v0

    sub-float/2addr p1, v0

    iget v0, p0, Lcom/hozonauto/widget/HzWidenSeekBar;->mMaxProgress:I

    iget v1, p0, Lcom/hozonauto/widget/HzWidenSeekBar;->mMinProgress:I

    sub-int/2addr v0, v1

    int-to-float v0, v0

    mul-float/2addr p1, v0

    invoke-virtual {p0}, Landroid/widget/ProgressBar;->getWidth()I

    move-result v0

    int-to-float v0, v0

    iget v1, p0, Lcom/hozonauto/widget/HzWidenSeekBar;->mPopWidth:F

    sub-float/2addr v0, v1

    invoke-virtual {p0}, Landroid/widget/ProgressBar;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sget v2, Lcom/hozon/R$dimen;->px_2:I

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v1

    sub-float/2addr v0, v1

    div-float/2addr p1, v0

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    iget v0, p0, Lcom/hozonauto/widget/HzWidenSeekBar;->mMinProgress:I

    :goto_36
    add-int/2addr p1, v0

    int-to-float p1, p1

    goto :goto_79

    .line 423
    :cond_39
    invoke-virtual {p0}, Landroid/widget/ProgressBar;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v1, Lcom/hozon/R$dimen;->px_1:I

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v0

    sub-float v0, p1, v0

    .line 424
    invoke-virtual {p0}, Landroid/widget/ProgressBar;->getWidth()I

    move-result v1

    int-to-float v1, v1

    cmpl-float v1, p1, v1

    if-nez v1, :cond_5a

    .line 425
    invoke-virtual {p0}, Landroid/widget/ProgressBar;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v1, Lcom/hozon/R$dimen;->px_2:I

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v0

    sub-float v0, p1, v0

    .line 427
    :cond_5a
    iget p1, p0, Lcom/hozonauto/widget/HzWidenSeekBar;->mMaxProgress:I

    iget v1, p0, Lcom/hozonauto/widget/HzWidenSeekBar;->mMinProgress:I

    sub-int/2addr p1, v1

    int-to-float p1, p1

    mul-float/2addr v0, p1

    invoke-virtual {p0}, Landroid/widget/ProgressBar;->getWidth()I

    move-result p1

    int-to-float p1, p1

    invoke-virtual {p0}, Landroid/widget/ProgressBar;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sget v2, Lcom/hozon/R$dimen;->px_2:I

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v1

    sub-float/2addr p1, v1

    div-float/2addr v0, p1

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result p1

    iget v0, p0, Lcom/hozonauto/widget/HzWidenSeekBar;->mMinProgress:I

    goto :goto_36

    .line 429
    :goto_79
    iget v0, p0, Lcom/hozonauto/widget/HzWidenSeekBar;->mMaxProgress:I

    int-to-float v1, v0

    cmpl-float v1, p1, v1

    if-lez v1, :cond_81

    int-to-float p1, v0

    :cond_81
    float-to-int p1, p1

    return p1
.end method

.method private initAttrs(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 7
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

    .line 166
    sget-object v0, Lcom/hozon/R$styleable;->HzSeekBarStyle:[I

    invoke-virtual {p1, p2, v0}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object p2

    .line 167
    invoke-virtual {p0}, Landroid/widget/ProgressBar;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v1, Lcom/hozon/R$dimen;->px_24:I

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I

    move-result v0

    int-to-float v0, v0

    .line 173
    iput v0, p0, Lcom/hozonauto/widget/HzWidenSeekBar;->mProgressBarHeight:F

    .line 177
    sget v0, Lcom/hozon/R$styleable;->HzSeekBarStyle_hz_isEnable:I

    const/4 v1, 0x1

    invoke-virtual {p2, v0, v1}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result v0

    iput-boolean v0, p0, Lcom/hozonauto/widget/HzWidenSeekBar;->isEnable:Z

    .line 178
    sget v0, Lcom/hozon/R$styleable;->HzSeekBarStyle_hz_hasPop:I

    invoke-virtual {p2, v0, v1}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result v0

    iput-boolean v0, p0, Lcom/hozonauto/widget/HzWidenSeekBar;->mHasPop:Z

    .line 179
    iget-boolean v0, p0, Lcom/hozonauto/widget/HzWidenSeekBar;->isEnable:Z

    invoke-virtual {p0, v0}, Lcom/hozonauto/widget/HzWidenSeekBar;->setDragable(Z)V

    .line 180
    invoke-direct {p0}, Lcom/hozonauto/widget/HzWidenSeekBar;->setProgressBarColor()V

    .line 184
    sget v0, Lcom/hozon/R$styleable;->HzSeekBarStyle_android_max:I

    const/16 v1, 0x64

    invoke-virtual {p2, v0, v1}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v0

    iput v0, p0, Lcom/hozonauto/widget/HzWidenSeekBar;->mMaxProgress:I

    .line 185
    sget v0, Lcom/hozon/R$styleable;->HzSeekBarStyle_android_min:I

    const/4 v1, 0x0

    invoke-virtual {p2, v0, v1}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v0

    iput v0, p0, Lcom/hozonauto/widget/HzWidenSeekBar;->mMinProgress:I

    .line 186
    sget v0, Lcom/hozon/R$styleable;->HzSeekBarStyle_hz_startIcon:I

    invoke-virtual {p2, v0, v1}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result v0

    iput v0, p0, Lcom/hozonauto/widget/HzWidenSeekBar;->mStartIconRes:I

    .line 187
    sget v0, Lcom/hozon/R$styleable;->HzSeekBarStyle_hz_endText_suffix:I

    invoke-virtual {p2, v0}, Landroid/content/res/TypedArray;->getString(I)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/widget/HzWidenSeekBar;->mEndTextSuffix:Ljava/lang/String;

    .line 188
    sget v0, Lcom/hozon/R$styleable;->HzSeekBarStyle_hz_endText:I

    invoke-virtual {p2, v0}, Landroid/content/res/TypedArray;->getString(I)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/widget/HzWidenSeekBar;->mEndText:Ljava/lang/String;

    .line 189
    sget v0, Lcom/hozon/R$styleable;->HzSeekBarStyle_hz_popWidth:I

    invoke-virtual {p0}, Landroid/widget/ProgressBar;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    sget v3, Lcom/hozon/R$dimen;->px_22:I

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v2

    float-to-int v2, v2

    invoke-virtual {p2, v0, v2}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v0

    int-to-float v0, v0

    iput v0, p0, Lcom/hozonauto/widget/HzWidenSeekBar;->mPopWidth:F

    .line 191
    invoke-direct {p0}, Lcom/hozonauto/widget/HzWidenSeekBar;->initStartIconBitmap()V

    .line 192
    sget v0, Lcom/hozon/R$styleable;->HzSeekBarStyle_hz_startText:I

    invoke-virtual {p2, v0}, Landroid/content/res/TypedArray;->getString(I)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/widget/HzWidenSeekBar;->mStartTextStr:Ljava/lang/String;

    .line 193
    sget v0, Lcom/hozon/R$styleable;->HzSeekBarStyle_hz_minControl:I

    invoke-virtual {p2, v0, v1}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v0

    iput v0, p0, Lcom/hozonauto/widget/HzWidenSeekBar;->mMinControlProgress:I

    .line 194
    sget v0, Lcom/hozon/R$styleable;->HzSeekBarStyle_android_progress:I

    invoke-virtual {p2, v0, v1}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v0

    iput v0, p0, Lcom/hozonauto/widget/HzWidenSeekBar;->mCurProgress:I

    .line 195
    iget v1, p0, Lcom/hozonauto/widget/HzWidenSeekBar;->mMinControlProgress:I

    if-ge v0, v1, :cond_8c

    .line 196
    iput v1, p0, Lcom/hozonauto/widget/HzWidenSeekBar;->mCurProgress:I

    .line 203
    :cond_8c
    invoke-virtual {p2}, Landroid/content/res/TypedArray;->recycle()V

    .line 204
    sget p2, Lcom/hozon/R$drawable;->neutral_color_background_surface_primary_light_blue:I

    invoke-static {p1, p2}, Landroidx/core/content/ContextCompat;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object p2

    iput-object p2, p0, Lcom/hozonauto/widget/HzWidenSeekBar;->mProgressBgdrawable:Landroid/graphics/drawable/Drawable;

    .line 205
    sget p2, Lcom/hozon/R$drawable;->neutral_color_background_surface_slider:I

    invoke-static {p1, p2}, Landroidx/core/content/ContextCompat;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    iput-object p1, p0, Lcom/hozonauto/widget/HzWidenSeekBar;->mProgressdrawable:Landroid/graphics/drawable/Drawable;

    .line 206
    invoke-virtual {p0}, Landroid/widget/ProgressBar;->getContentDescription()Ljava/lang/CharSequence;

    move-result-object p1

    if-eqz p1, :cond_af

    .line 207
    invoke-virtual {p0}, Landroid/widget/ProgressBar;->getContentDescription()Ljava/lang/CharSequence;

    move-result-object p1

    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/hozonauto/widget/HzWidenSeekBar;->mContentDescription:Ljava/lang/String;

    .line 210
    :cond_af
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object p2, p0, Lcom/hozonauto/widget/HzWidenSeekBar;->mContentDescription:Ljava/lang/String;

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

    .line 336
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    iput-object v0, p0, Lcom/hozonauto/widget/HzWidenSeekBar;->mBgPaint:Landroid/graphics/Paint;

    const/4 v1, 0x1

    .line 337
    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setDither(Z)V

    .line 338
    iget-object v0, p0, Lcom/hozonauto/widget/HzWidenSeekBar;->mBgPaint:Landroid/graphics/Paint;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 339
    iget-object v0, p0, Lcom/hozonauto/widget/HzWidenSeekBar;->mBgPaint:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 340
    iget-object v0, p0, Lcom/hozonauto/widget/HzWidenSeekBar;->mBgPaint:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 343
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    iput-object v0, p0, Lcom/hozonauto/widget/HzWidenSeekBar;->mProgressPaint:Landroid/graphics/Paint;

    .line 344
    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setDither(Z)V

    .line 345
    iget-object v0, p0, Lcom/hozonauto/widget/HzWidenSeekBar;->mProgressPaint:Landroid/graphics/Paint;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 346
    iget-object v0, p0, Lcom/hozonauto/widget/HzWidenSeekBar;->mProgressPaint:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 347
    iget-object v0, p0, Lcom/hozonauto/widget/HzWidenSeekBar;->mProgressPaint:Landroid/graphics/Paint;

    iget v2, p0, Lcom/hozonauto/widget/HzWidenSeekBar;->mProgressBarHeight:F

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 349
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    iput-object v0, p0, Lcom/hozonauto/widget/HzWidenSeekBar;->mThumbPaint:Landroid/graphics/Paint;

    .line 350
    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setDither(Z)V

    .line 351
    iget-object v0, p0, Lcom/hozonauto/widget/HzWidenSeekBar;->mThumbPaint:Landroid/graphics/Paint;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 352
    iget-object v0, p0, Lcom/hozonauto/widget/HzWidenSeekBar;->mThumbPaint:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 353
    iget-object v0, p0, Lcom/hozonauto/widget/HzWidenSeekBar;->mThumbPaint:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 356
    new-instance v0, Landroid/text/TextPaint;

    invoke-direct {v0}, Landroid/text/TextPaint;-><init>()V

    iput-object v0, p0, Lcom/hozonauto/widget/HzWidenSeekBar;->mPopTextPaint:Landroid/text/TextPaint;

    .line 357
    invoke-virtual {p0}, Landroid/widget/ProgressBar;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    sget v3, Lcom/hozon/R$dimen;->font_size_8:I

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {v0, v2}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 358
    iget-object v0, p0, Lcom/hozonauto/widget/HzWidenSeekBar;->mPopTextPaint:Landroid/text/TextPaint;

    iget-object v2, p0, Lcom/hozonauto/widget/HzWidenSeekBar;->mTypeface:Landroid/graphics/Typeface;

    invoke-virtual {v0, v2}, Landroid/text/TextPaint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 359
    iget-object v0, p0, Lcom/hozonauto/widget/HzWidenSeekBar;->mPopTextPaint:Landroid/text/TextPaint;

    sget-object v2, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {v0, v2}, Landroid/text/TextPaint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 360
    iget-object v0, p0, Lcom/hozonauto/widget/HzWidenSeekBar;->mPopTextPaint:Landroid/text/TextPaint;

    invoke-virtual {v0, v1}, Landroid/text/TextPaint;->setDither(Z)V

    .line 361
    iget-object v0, p0, Lcom/hozonauto/widget/HzWidenSeekBar;->mPopTextPaint:Landroid/text/TextPaint;

    invoke-virtual {v0, v1}, Landroid/text/TextPaint;->setAntiAlias(Z)V

    .line 363
    new-instance v0, Landroid/text/TextPaint;

    invoke-direct {v0}, Landroid/text/TextPaint;-><init>()V

    iput-object v0, p0, Lcom/hozonauto/widget/HzWidenSeekBar;->mEndTextPaint:Landroid/text/TextPaint;

    .line 364
    invoke-virtual {p0}, Landroid/widget/ProgressBar;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    sget v3, Lcom/hozon/R$dimen;->font_size_7:I

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {v0, v2}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 365
    iget-object v0, p0, Lcom/hozonauto/widget/HzWidenSeekBar;->mEndTextPaint:Landroid/text/TextPaint;

    iget-object v2, p0, Lcom/hozonauto/widget/HzWidenSeekBar;->mTypeface:Landroid/graphics/Typeface;

    invoke-virtual {v0, v2}, Landroid/text/TextPaint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 366
    iget-object v0, p0, Lcom/hozonauto/widget/HzWidenSeekBar;->mEndTextPaint:Landroid/text/TextPaint;

    sget-object v2, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {v0, v2}, Landroid/text/TextPaint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 367
    iget-object v0, p0, Lcom/hozonauto/widget/HzWidenSeekBar;->mEndTextPaint:Landroid/text/TextPaint;

    invoke-virtual {v0, v1}, Landroid/text/TextPaint;->setDither(Z)V

    .line 368
    iget-object v0, p0, Lcom/hozonauto/widget/HzWidenSeekBar;->mEndTextPaint:Landroid/text/TextPaint;

    invoke-virtual {v0, v1}, Landroid/text/TextPaint;->setAntiAlias(Z)V

    .line 370
    new-instance v0, Landroid/text/TextPaint;

    invoke-direct {v0}, Landroid/text/TextPaint;-><init>()V

    iput-object v0, p0, Lcom/hozonauto/widget/HzWidenSeekBar;->mStartTextPaint:Landroid/text/TextPaint;

    .line 371
    invoke-virtual {p0}, Landroid/widget/ProgressBar;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    sget v3, Lcom/hozon/R$dimen;->font_size_7:I

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {v0, v2}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 373
    iget-object v0, p0, Lcom/hozonauto/widget/HzWidenSeekBar;->mStartTextPaint:Landroid/text/TextPaint;

    invoke-virtual {p0}, Landroid/widget/ProgressBar;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    sget v3, Lcom/hozon/R$dimen;->font_size_8:I

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {v0, v2}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 375
    iget-object v0, p0, Lcom/hozonauto/widget/HzWidenSeekBar;->mStartTextPaint:Landroid/text/TextPaint;

    iget-object v2, p0, Lcom/hozonauto/widget/HzWidenSeekBar;->mTypeface:Landroid/graphics/Typeface;

    invoke-virtual {v0, v2}, Landroid/text/TextPaint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 376
    iget-object v0, p0, Lcom/hozonauto/widget/HzWidenSeekBar;->mStartTextPaint:Landroid/text/TextPaint;

    invoke-virtual {v0, v1}, Landroid/text/TextPaint;->setDither(Z)V

    .line 377
    iget-object v0, p0, Lcom/hozonauto/widget/HzWidenSeekBar;->mStartTextPaint:Landroid/text/TextPaint;

    invoke-virtual {v0, v1}, Landroid/text/TextPaint;->setAntiAlias(Z)V

    return-void
.end method

.method private initStartIconBitmap()V
    .registers 3

    .line 214
    iget v0, p0, Lcom/hozonauto/widget/HzWidenSeekBar;->mStartIconRes:I

    if-eqz v0, :cond_16

    .line 215
    invoke-virtual {p0}, Landroid/widget/ProgressBar;->getContext()Landroid/content/Context;

    move-result-object v0

    iget v1, p0, Lcom/hozonauto/widget/HzWidenSeekBar;->mStartIconRes:I

    invoke-static {v0, v1}, Landroidx/core/content/ContextCompat;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/widget/HzWidenSeekBar;->mStartIconDrawble:Landroid/graphics/drawable/Drawable;

    .line 216
    invoke-static {v0}, Lcom/hozonauto/widget/utils/BitmapUtils;->drawableToBitamp(Landroid/graphics/drawable/Drawable;)Landroid/graphics/Bitmap;

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/widget/HzWidenSeekBar;->mStartIconBitmap:Landroid/graphics/Bitmap;

    :cond_16
    return-void
.end method

.method private setProgressBarColor()V
    .registers 3

    .line 151
    invoke-direct {p0}, Lcom/hozonauto/widget/HzWidenSeekBar;->initStartIconBitmap()V

    .line 152
    invoke-virtual {p0}, Landroid/widget/ProgressBar;->getContext()Landroid/content/Context;

    move-result-object v0

    sget v1, Lcom/hozon/R$color;->com_popup_text_color:I

    invoke-static {v0, v1}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v0

    iput v0, p0, Lcom/hozonauto/widget/HzWidenSeekBar;->mPopTextColor:I

    .line 153
    invoke-virtual {p0}, Landroid/widget/ProgressBar;->getContext()Landroid/content/Context;

    move-result-object v0

    sget v1, Lcom/hozon/R$color;->function_color_link_default:I

    invoke-static {v0, v1}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v0

    iput v0, p0, Lcom/hozonauto/widget/HzWidenSeekBar;->mProgressBarColor:I

    .line 154
    invoke-virtual {p0}, Landroid/widget/ProgressBar;->getContext()Landroid/content/Context;

    move-result-object v0

    sget v1, Lcom/hozon/R$color;->brand_color_on_brand_on_slider:I

    invoke-static {v0, v1}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v0

    iput v0, p0, Lcom/hozonauto/widget/HzWidenSeekBar;->mStartTextColor:I

    .line 155
    invoke-virtual {p0}, Landroid/widget/ProgressBar;->getContext()Landroid/content/Context;

    move-result-object v0

    sget v1, Lcom/hozon/R$color;->brand_color_on_brand_on_slider:I

    invoke-static {v0, v1}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v0

    iput v0, p0, Lcom/hozonauto/widget/HzWidenSeekBar;->mEndTextColor:I

    return-void
.end method


# virtual methods
.method public getCurrentProgress()I
    .registers 2

    .line 793
    iget v0, p0, Lcom/hozonauto/widget/HzWidenSeekBar;->mCurProgress:I

    return v0
.end method

.method public getHasPop()Z
    .registers 2

    .line 238
    iget-boolean v0, p0, Lcom/hozonauto/widget/HzWidenSeekBar;->mHasPop:Z

    return v0
.end method

.method public isEnable()Z
    .registers 2

    .line 221
    iget-boolean v0, p0, Lcom/hozonauto/widget/HzWidenSeekBar;->isEnable:Z

    return v0
.end method

.method protected onAttachedToWindow()V
    .registers 2

    .line 110
    invoke-super {p0}, Landroid/widget/ProgressBar;->onAttachedToWindow()V

    .line 111
    invoke-virtual {p0}, Landroid/widget/ProgressBar;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/hozonauto/widget/HzWidenSeekBar;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    return-void
.end method

.method public onConfigurationChanged(Landroid/content/res/Configuration;)V
    .registers 5
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "newConfig"
        }
    .end annotation

    .line 116
    invoke-super {p0, p1}, Landroid/widget/ProgressBar;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    .line 117
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onConfigurationChanged uiMode:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p1, Landroid/content/res/Configuration;->uiMode:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " startText:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/hozonauto/widget/HzWidenSeekBar;->mStartTextStr:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "HzWideSeekBar"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 118
    iget-object v0, p0, Lcom/hozonauto/widget/HzWidenSeekBar;->configChangedUtils:Lcom/hozonauto/widget/utils/ConfigChangedUtils;

    invoke-virtual {v0, p1}, Lcom/hozonauto/widget/utils/ConfigChangedUtils;->isThemeChanged(Landroid/content/res/Configuration;)Z

    move-result v0

    if-eqz v0, :cond_6d

    .line 119
    invoke-virtual {p0}, Landroid/widget/ProgressBar;->getContext()Landroid/content/Context;

    move-result-object v0

    sget v1, Lcom/hozon/R$drawable;->ic_icon_seekbar_pop:I

    invoke-static {v0, v1}, Landroidx/core/content/ContextCompat;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-static {v0}, Lcom/hozonauto/widget/utils/BitmapUtils;->drawableToBitamp(Landroid/graphics/drawable/Drawable;)Landroid/graphics/Bitmap;

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/widget/HzWidenSeekBar;->mBitmap:Landroid/graphics/Bitmap;

    .line 120
    invoke-direct {p0}, Lcom/hozonauto/widget/HzWidenSeekBar;->initStartIconBitmap()V

    .line 121
    invoke-direct {p0}, Lcom/hozonauto/widget/HzWidenSeekBar;->setProgressBarColor()V

    .line 122
    invoke-virtual {p0}, Landroid/widget/ProgressBar;->getContext()Landroid/content/Context;

    move-result-object v0

    sget v1, Lcom/hozon/R$drawable;->neutral_color_background_surface_primary:I

    invoke-static {v0, v1}, Landroidx/core/content/ContextCompat;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/widget/HzWidenSeekBar;->mProgressBgdrawable:Landroid/graphics/drawable/Drawable;

    .line 123
    invoke-virtual {p0}, Landroid/widget/ProgressBar;->getContext()Landroid/content/Context;

    move-result-object v0

    sget v1, Lcom/hozon/R$drawable;->neutral_color_background_surface_slider:I

    invoke-static {v0, v1}, Landroidx/core/content/ContextCompat;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/widget/HzWidenSeekBar;->mProgressdrawable:Landroid/graphics/drawable/Drawable;

    .line 124
    iget-object v0, p0, Lcom/hozonauto/widget/HzWidenSeekBar;->mProgressBgdrawable:Landroid/graphics/drawable/Drawable;

    invoke-virtual {p0}, Landroid/widget/ProgressBar;->getMeasuredWidth()I

    move-result v1

    iget v2, p0, Lcom/hozonauto/widget/HzWidenSeekBar;->mProgressBarHeight:F

    float-to-int v2, v2

    invoke-static {v0, v1, v2}, Lcom/hozonauto/widget/utils/BitmapUtils;->drawableToBitamp(Landroid/graphics/drawable/Drawable;II)Landroid/graphics/Bitmap;

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/widget/HzWidenSeekBar;->mBgBitmap:Landroid/graphics/Bitmap;

    .line 125
    invoke-virtual {p0}, Landroid/widget/ProgressBar;->invalidate()V

    .line 127
    :cond_6d
    iget-object v0, p0, Lcom/hozonauto/widget/HzWidenSeekBar;->configChangedUtils:Lcom/hozonauto/widget/utils/ConfigChangedUtils;

    invoke-virtual {v0, p1}, Lcom/hozonauto/widget/utils/ConfigChangedUtils;->isScaleChanged(Landroid/content/res/Configuration;)Z

    move-result p1

    if-eqz p1, :cond_b8

    .line 128
    iget-object p1, p0, Lcom/hozonauto/widget/HzWidenSeekBar;->mPopTextPaint:Landroid/text/TextPaint;

    invoke-virtual {p0}, Landroid/widget/ProgressBar;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v1, Lcom/hozon/R$dimen;->font_size_8:I

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v0

    int-to-float v0, v0

    invoke-virtual {p1, v0}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 129
    iget-object p1, p0, Lcom/hozonauto/widget/HzWidenSeekBar;->mEndTextPaint:Landroid/text/TextPaint;

    invoke-virtual {p0}, Landroid/widget/ProgressBar;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v1, Lcom/hozon/R$dimen;->font_size_7:I

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v0

    int-to-float v0, v0

    invoke-virtual {p1, v0}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 130
    iget-object p1, p0, Lcom/hozonauto/widget/HzWidenSeekBar;->mStartTextPaint:Landroid/text/TextPaint;

    invoke-virtual {p0}, Landroid/widget/ProgressBar;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v1, Lcom/hozon/R$dimen;->font_size_7:I

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v0

    int-to-float v0, v0

    invoke-virtual {p1, v0}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 131
    iget-object p1, p0, Lcom/hozonauto/widget/HzWidenSeekBar;->mStartTextPaint:Landroid/text/TextPaint;

    invoke-virtual {p0}, Landroid/widget/ProgressBar;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v1, Lcom/hozon/R$dimen;->font_size_8:I

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v0

    int-to-float v0, v0

    invoke-virtual {p1, v0}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 132
    invoke-virtual {p0}, Landroid/widget/ProgressBar;->invalidate()V

    :cond_b8
    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .registers 12
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "canvas"
        }
    .end annotation

    .line 458
    invoke-virtual {p0}, Landroid/widget/ProgressBar;->getWidth()I

    move-result v0

    int-to-float v0, v0

    .line 459
    iget-boolean v1, p0, Lcom/hozonauto/widget/HzWidenSeekBar;->mHasPop:Z

    if-eqz v1, :cond_19

    .line 460
    iget v0, p0, Lcom/hozonauto/widget/HzWidenSeekBar;->mPopWidth:F

    const/high16 v1, 0x40000000    # 2.0f

    div-float/2addr v0, v1

    .line 461
    invoke-virtual {p0}, Landroid/widget/ProgressBar;->getWidth()I

    move-result v2

    int-to-float v2, v2

    iget v3, p0, Lcom/hozonauto/widget/HzWidenSeekBar;->mPopWidth:F

    div-float/2addr v3, v1

    sub-float v1, v2, v3

    goto :goto_1d

    :cond_19
    const/4 v1, 0x0

    move v9, v1

    move v1, v0

    move v0, v9

    .line 466
    :goto_1d
    iget v2, p0, Lcom/hozonauto/widget/HzWidenSeekBar;->popTotalHeight:F

    .line 467
    iget v3, p0, Lcom/hozonauto/widget/HzWidenSeekBar;->mProgressBarHeight:F

    add-float/2addr v3, v2

    .line 468
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "bgTop="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v5, "bgBottom="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const-string v5, "HzWideSeekBar"

    invoke-static {v5, v4}, Lcom/hozonauto/widget/utils/ULog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 472
    new-instance v4, Landroid/graphics/RectF;

    invoke-direct {v4, v0, v2, v1, v3}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 478
    new-instance v2, Landroid/graphics/Rect;

    invoke-direct {v2}, Landroid/graphics/Rect;-><init>()V

    const/4 v3, 0x0

    .line 479
    iput v3, v2, Landroid/graphics/Rect;->left:I

    .line 480
    iput v3, v2, Landroid/graphics/Rect;->top:I

    .line 481
    iget-object v6, p0, Lcom/hozonauto/widget/HzWidenSeekBar;->mBgBitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v6}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v6

    iput v6, v2, Landroid/graphics/Rect;->right:I

    .line 482
    iget-object v6, p0, Lcom/hozonauto/widget/HzWidenSeekBar;->mBgBitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v6}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v6

    iput v6, v2, Landroid/graphics/Rect;->bottom:I

    .line 483
    iget-object v6, p0, Lcom/hozonauto/widget/HzWidenSeekBar;->mBgBitmap:Landroid/graphics/Bitmap;

    iget-object v7, p0, Lcom/hozonauto/widget/HzWidenSeekBar;->mBgPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v6, v2, v4, v7}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 489
    iget-object v2, p0, Lcom/hozonauto/widget/HzWidenSeekBar;->mProgressPaint:Landroid/graphics/Paint;

    iget v4, p0, Lcom/hozonauto/widget/HzWidenSeekBar;->mProgressBarColor:I

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setColor(I)V

    .line 490
    iget v2, p0, Lcom/hozonauto/widget/HzWidenSeekBar;->mDrawX:F

    float-to-int v2, v2

    int-to-float v4, v2

    cmpg-float v4, v4, v0

    if-gez v4, :cond_76

    float-to-int v2, v0

    .line 494
    :cond_76
    invoke-virtual {p0}, Landroid/widget/ProgressBar;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    sget v6, Lcom/hozon/R$dimen;->px_1:I

    invoke-virtual {v4, v6}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v4

    sub-float/2addr v1, v4

    int-to-float v4, v2

    cmpl-float v4, v4, v1

    if-lez v4, :cond_87

    float-to-int v2, v1

    :cond_87
    int-to-float v1, v2

    cmpl-float v4, v1, v0

    if-lez v4, :cond_172

    .line 500
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "onDraw:stopX > startX stopX= "

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v5, v4}, Lcom/hozonauto/widget/utils/ULog;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 501
    invoke-virtual {p0}, Landroid/widget/ProgressBar;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    sget v6, Lcom/hozon/R$dimen;->px_1:I

    invoke-virtual {v4, v6}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v4

    add-float/2addr v0, v4

    .line 502
    iget v4, p0, Lcom/hozonauto/widget/HzWidenSeekBar;->popTotalHeight:F

    invoke-virtual {p0}, Landroid/widget/ProgressBar;->getResources()Landroid/content/res/Resources;

    move-result-object v6

    sget v7, Lcom/hozon/R$dimen;->px_1:I

    invoke-virtual {v6, v7}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v6

    add-float/2addr v4, v6

    .line 503
    iget v6, p0, Lcom/hozonauto/widget/HzWidenSeekBar;->mProgressBarHeight:F

    add-float/2addr v6, v4

    invoke-virtual {p0}, Landroid/widget/ProgressBar;->getResources()Landroid/content/res/Resources;

    move-result-object v7

    sget v8, Lcom/hozon/R$dimen;->px_2:I

    invoke-virtual {v7, v8}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v7

    sub-float/2addr v6, v7

    .line 504
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "popTotalHeight="

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v8, p0, Lcom/hozonauto/widget/HzWidenSeekBar;->popTotalHeight:F

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v8, "  top="

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v8, "  bottom="

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v8, " stopX="

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v5, v7}, Lcom/hozonauto/widget/utils/ULog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 505
    new-instance v7, Landroid/graphics/RectF;

    invoke-direct {v7, v0, v4, v1, v6}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 509
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "onDraw: stopX-left="

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sub-float/2addr v1, v0

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v0, "mProgressBarHeight= "

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v0, p0, Lcom/hozonauto/widget/HzWidenSeekBar;->mProgressBarHeight:F

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v5, v0}, Lcom/hozonauto/widget/utils/ULog;->d(Ljava/lang/String;Ljava/lang/String;)V

    float-to-int v0, v1

    .line 511
    iget v1, p0, Lcom/hozonauto/widget/HzWidenSeekBar;->mProgressBarHeight:F

    float-to-int v1, v1

    if-lez v0, :cond_172

    if-lez v1, :cond_172

    .line 513
    iget-object v4, p0, Lcom/hozonauto/widget/HzWidenSeekBar;->mProgressdrawable:Landroid/graphics/drawable/Drawable;

    invoke-static {v4, v0, v1}, Lcom/hozonauto/widget/utils/BitmapUtils;->drawableToBitamp(Landroid/graphics/drawable/Drawable;II)Landroid/graphics/Bitmap;

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/widget/HzWidenSeekBar;->mProgressBitmap:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_172

    .line 515
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "mProgressBitmap.WIDTH="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/hozonauto/widget/HzWidenSeekBar;->mProgressBitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "mProgressBitmap.HEIGHT="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/hozonauto/widget/HzWidenSeekBar;->mProgressBitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v5, v0}, Lcom/hozonauto/widget/utils/ULog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 516
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    .line 517
    iput v3, v0, Landroid/graphics/Rect;->left:I

    .line 518
    iput v3, v0, Landroid/graphics/Rect;->top:I

    .line 519
    iget-object v1, p0, Lcom/hozonauto/widget/HzWidenSeekBar;->mProgressBitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    iput v1, v0, Landroid/graphics/Rect;->right:I

    .line 520
    iget-object v1, p0, Lcom/hozonauto/widget/HzWidenSeekBar;->mProgressBitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v1

    iput v1, v0, Landroid/graphics/Rect;->bottom:I

    .line 521
    iget-object v1, p0, Lcom/hozonauto/widget/HzWidenSeekBar;->mProgressBitmap:Landroid/graphics/Bitmap;

    iget-object v3, p0, Lcom/hozonauto/widget/HzWidenSeekBar;->mProgressPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v0, v7, v3}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 527
    :cond_172
    iget-boolean v0, p0, Lcom/hozonauto/widget/HzWidenSeekBar;->mTouchDown:Z

    if-eqz v0, :cond_17d

    iget-boolean v0, p0, Lcom/hozonauto/widget/HzWidenSeekBar;->mHasPop:Z

    if-eqz v0, :cond_17d

    .line 528
    invoke-direct {p0, p1, v2}, Lcom/hozonauto/widget/HzWidenSeekBar;->drawPop(Landroid/graphics/Canvas;I)V

    .line 531
    :cond_17d
    invoke-direct {p0, p1}, Lcom/hozonauto/widget/HzWidenSeekBar;->drawEndText(Landroid/graphics/Canvas;)V

    .line 533
    invoke-direct {p0, p1}, Lcom/hozonauto/widget/HzWidenSeekBar;->drawStartIcon(Landroid/graphics/Canvas;)V

    .line 534
    invoke-direct {p0, p1}, Lcom/hozonauto/widget/HzWidenSeekBar;->drawStartText(Landroid/graphics/Canvas;)V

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

    .line 440
    invoke-super/range {p0 .. p5}, Landroid/widget/ProgressBar;->onLayout(ZIIII)V

    .line 441
    iget-object p1, p0, Lcom/hozonauto/widget/HzWidenSeekBar;->mProgressBgdrawable:Landroid/graphics/drawable/Drawable;

    invoke-virtual {p0}, Landroid/widget/ProgressBar;->getMeasuredWidth()I

    move-result p2

    iget p3, p0, Lcom/hozonauto/widget/HzWidenSeekBar;->mProgressBarHeight:F

    float-to-int p3, p3

    invoke-static {p1, p2, p3}, Lcom/hozonauto/widget/utils/BitmapUtils;->drawableToBitamp(Landroid/graphics/drawable/Drawable;II)Landroid/graphics/Bitmap;

    move-result-object p1

    iput-object p1, p0, Lcom/hozonauto/widget/HzWidenSeekBar;->mBgBitmap:Landroid/graphics/Bitmap;

    .line 444
    iget p1, p0, Lcom/hozonauto/widget/HzWidenSeekBar;->mCurProgress:I

    invoke-direct {p0, p1}, Lcom/hozonauto/widget/HzWidenSeekBar;->getDrawX(I)F

    move-result p1

    iput p1, p0, Lcom/hozonauto/widget/HzWidenSeekBar;->mDrawX:F

    .line 446
    iget p1, p0, Lcom/hozonauto/widget/HzWidenSeekBar;->mMinControlProgress:I

    invoke-direct {p0, p1}, Lcom/hozonauto/widget/HzWidenSeekBar;->getDrawX(I)F

    move-result p1

    iput p1, p0, Lcom/hozonauto/widget/HzWidenSeekBar;->mMinControlCurX:F

    .line 447
    iget p2, p0, Lcom/hozonauto/widget/HzWidenSeekBar;->mDrawX:F

    cmpg-float p2, p2, p1

    if-gez p2, :cond_2a

    .line 448
    iput p1, p0, Lcom/hozonauto/widget/HzWidenSeekBar;->mDrawX:F

    :cond_2a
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

    .line 392
    iget p2, p0, Lcom/hozonauto/widget/HzWidenSeekBar;->mProgressBarHeight:F

    .line 393
    iget-boolean v0, p0, Lcom/hozonauto/widget/HzWidenSeekBar;->mHasPop:Z

    if-eqz v0, :cond_14

    .line 394
    iget v0, p0, Lcom/hozonauto/widget/HzWidenSeekBar;->mPopHeight:F

    add-float/2addr p2, v0

    invoke-virtual {p0}, Landroid/widget/ProgressBar;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v1, Lcom/hozon/R$dimen;->px_4:I

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v0

    add-float/2addr p2, v0

    :cond_14
    float-to-int p2, p2

    const/high16 v0, 0x40000000    # 2.0f

    .line 396
    invoke-static {p2, v0}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result p2

    .line 397
    invoke-super {p0, p1, p2}, Landroid/widget/ProgressBar;->onMeasure(II)V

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

    .line 672
    iget-boolean v0, p0, Lcom/hozonauto/widget/HzWidenSeekBar;->mCanDragable:Z

    const/4 v1, 0x0

    if-nez v0, :cond_6

    return v1

    .line 675
    :cond_6
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    iput v0, p0, Lcom/hozonauto/widget/HzWidenSeekBar;->mCurX:F

    .line 676
    iget v2, p0, Lcom/hozonauto/widget/HzWidenSeekBar;->mMinControlProgress:I

    if-eqz v2, :cond_18

    iget v2, p0, Lcom/hozonauto/widget/HzWidenSeekBar;->mMinControlCurX:F

    cmpg-float v0, v0, v2

    if-gtz v0, :cond_18

    .line 677
    iput v2, p0, Lcom/hozonauto/widget/HzWidenSeekBar;->mCurX:F

    .line 683
    :cond_18
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    const/4 v2, 0x1

    if-eqz v0, :cond_65

    if-eq v0, v2, :cond_49

    const/4 v3, 0x2

    if-eq v0, v3, :cond_2f

    const/4 v2, 0x3

    if-eq v0, v2, :cond_28

    goto :goto_2a

    .line 727
    :cond_28
    iput-boolean v1, p0, Lcom/hozonauto/widget/HzWidenSeekBar;->mTouchDown:Z

    .line 731
    :goto_2a
    invoke-super {p0, p1}, Landroid/widget/ProgressBar;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1

    .line 713
    :cond_2f
    invoke-virtual {p0}, Landroid/widget/ProgressBar;->getParent()Landroid/view/ViewParent;

    move-result-object p1

    invoke-interface {p1, v2}, Landroid/view/ViewParent;->requestDisallowInterceptTouchEvent(Z)V

    .line 714
    iget-boolean p1, p0, Lcom/hozonauto/widget/HzWidenSeekBar;->mStartDragging:Z

    if-nez p1, :cond_43

    .line 715
    iput-boolean v2, p0, Lcom/hozonauto/widget/HzWidenSeekBar;->mStartDragging:Z

    .line 716
    iget-object p1, p0, Lcom/hozonauto/widget/HzWidenSeekBar;->mOnSeekBarChangeListener:Lcom/hozonauto/widget/HzWidenSeekBar$OnSeekBarChangeListener;

    if-eqz p1, :cond_43

    .line 717
    invoke-interface {p1, p0}, Lcom/hozonauto/widget/HzWidenSeekBar$OnSeekBarChangeListener;->onStartTrackingTouch(Lcom/hozonauto/widget/HzWidenSeekBar;)V

    .line 722
    :cond_43
    iget p1, p0, Lcom/hozonauto/widget/HzWidenSeekBar;->mCurX:F

    invoke-direct {p0, p1}, Lcom/hozonauto/widget/HzWidenSeekBar;->caculateProgress(F)V

    return v2

    .line 699
    :cond_49
    iget-object p1, p0, Lcom/hozonauto/widget/HzWidenSeekBar;->mOnSeekBarChangeListener:Lcom/hozonauto/widget/HzWidenSeekBar$OnSeekBarChangeListener;

    if-eqz p1, :cond_50

    .line 700
    invoke-interface {p1, p0}, Lcom/hozonauto/widget/HzWidenSeekBar$OnSeekBarChangeListener;->onActionUp(Lcom/hozonauto/widget/HzWidenSeekBar;)V

    .line 702
    :cond_50
    iput-boolean v1, p0, Lcom/hozonauto/widget/HzWidenSeekBar;->mTouchDown:Z

    .line 703
    iget p1, p0, Lcom/hozonauto/widget/HzWidenSeekBar;->mCurX:F

    invoke-direct {p0, p1}, Lcom/hozonauto/widget/HzWidenSeekBar;->caculateProgress(F)V

    .line 704
    iget-boolean p1, p0, Lcom/hozonauto/widget/HzWidenSeekBar;->mStartDragging:Z

    if-eqz p1, :cond_64

    .line 705
    iput-boolean v1, p0, Lcom/hozonauto/widget/HzWidenSeekBar;->mStartDragging:Z

    .line 706
    iget-object p1, p0, Lcom/hozonauto/widget/HzWidenSeekBar;->mOnSeekBarChangeListener:Lcom/hozonauto/widget/HzWidenSeekBar$OnSeekBarChangeListener;

    if-eqz p1, :cond_64

    .line 707
    invoke-interface {p1, p0}, Lcom/hozonauto/widget/HzWidenSeekBar$OnSeekBarChangeListener;->onEndTrackingTouch(Lcom/hozonauto/widget/HzWidenSeekBar;)V

    :cond_64
    return v2

    .line 685
    :cond_65
    iput-boolean v2, p0, Lcom/hozonauto/widget/HzWidenSeekBar;->mTouchDown:Z

    .line 688
    iget p1, p0, Lcom/hozonauto/widget/HzWidenSeekBar;->mCurX:F

    invoke-direct {p0, p1}, Lcom/hozonauto/widget/HzWidenSeekBar;->caculateProgress(F)V

    .line 689
    iget-object p1, p0, Lcom/hozonauto/widget/HzWidenSeekBar;->mOnSeekBarChangeListener:Lcom/hozonauto/widget/HzWidenSeekBar$OnSeekBarChangeListener;

    if-eqz p1, :cond_73

    .line 690
    invoke-interface {p1, p0}, Lcom/hozonauto/widget/HzWidenSeekBar$OnSeekBarChangeListener;->onActionDown(Lcom/hozonauto/widget/HzWidenSeekBar;)V

    :cond_73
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

    .line 297
    iget v0, p0, Lcom/hozonauto/widget/HzWidenSeekBar;->mMinProgress:I

    .line 298
    iget v1, p0, Lcom/hozonauto/widget/HzWidenSeekBar;->mMinControlProgress:I

    if-le v1, v0, :cond_7

    move v0, v1

    :cond_7
    if-ge p1, v0, :cond_a

    move p1, v0

    .line 302
    :cond_a
    iget v0, p0, Lcom/hozonauto/widget/HzWidenSeekBar;->mMaxProgress:I

    if-le p1, v0, :cond_f

    move p1, v0

    .line 303
    :cond_f
    iput p1, p0, Lcom/hozonauto/widget/HzWidenSeekBar;->mCurProgress:I

    .line 304
    invoke-direct {p0, p1}, Lcom/hozonauto/widget/HzWidenSeekBar;->getDrawX(I)F

    move-result p1

    iput p1, p0, Lcom/hozonauto/widget/HzWidenSeekBar;->mDrawX:F

    .line 305
    invoke-virtual {p0}, Landroid/widget/ProgressBar;->invalidate()V

    .line 306
    iget-object p1, p0, Lcom/hozonauto/widget/HzWidenSeekBar;->mOnSeekBarChangeListener:Lcom/hozonauto/widget/HzWidenSeekBar$OnSeekBarChangeListener;

    if-eqz p1, :cond_27

    .line 307
    iget v0, p0, Lcom/hozonauto/widget/HzWidenSeekBar;->mCurProgress:I

    invoke-interface {p1, p0, v0}, Lcom/hozonauto/widget/HzWidenSeekBar$OnSeekBarChangeListener;->onSetCurProgress(Landroid/view/View;I)V

    .line 308
    iget p1, p0, Lcom/hozonauto/widget/HzWidenSeekBar;->mCurProgress:I

    iput p1, p0, Lcom/hozonauto/widget/HzWidenSeekBar;->mPrePrpogress:I

    :cond_27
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

    .line 784
    iput-boolean p1, p0, Lcom/hozonauto/widget/HzWidenSeekBar;->mCanDragable:Z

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

    .line 285
    iput-boolean p1, p0, Lcom/hozonauto/widget/HzWidenSeekBar;->isEnable:Z

    .line 286
    invoke-virtual {p0, p1}, Lcom/hozonauto/widget/HzWidenSeekBar;->setDragable(Z)V

    .line 287
    invoke-direct {p0}, Lcom/hozonauto/widget/HzWidenSeekBar;->setProgressBarColor()V

    .line 288
    invoke-virtual {p0}, Landroid/widget/ProgressBar;->invalidate()V

    return-void
.end method

.method public setEndText(Ljava/lang/String;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "endText"
        }
    .end annotation

    .line 660
    iput-object p1, p0, Lcom/hozonauto/widget/HzWidenSeekBar;->mEndText:Ljava/lang/String;

    .line 661
    invoke-virtual {p0}, Landroid/widget/ProgressBar;->invalidate()V

    return-void
.end method

.method public setEndTextSuffix(Ljava/lang/String;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "suffix"
        }
    .end annotation

    .line 651
    iput-object p1, p0, Lcom/hozonauto/widget/HzWidenSeekBar;->mEndTextSuffix:Ljava/lang/String;

    .line 652
    invoke-virtual {p0}, Landroid/widget/ProgressBar;->invalidate()V

    return-void
.end method

.method public setEndTextVisible(I)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "visible"
        }
    .end annotation

    .line 666
    iput p1, p0, Lcom/hozonauto/widget/HzWidenSeekBar;->endTextIsVisible:I

    .line 667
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

    .line 230
    iput-boolean p1, p0, Lcom/hozonauto/widget/HzWidenSeekBar;->mHasPop:Z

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

    .line 802
    iput p1, p0, Lcom/hozonauto/widget/HzWidenSeekBar;->mMaxProgress:I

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

    .line 812
    iput p1, p0, Lcom/hozonauto/widget/HzWidenSeekBar;->mMinProgress:I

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

    .line 318
    iput p1, p0, Lcom/hozonauto/widget/HzWidenSeekBar;->mMinControlProgress:I

    .line 319
    iget v0, p0, Lcom/hozonauto/widget/HzWidenSeekBar;->mMinProgress:I

    sub-int/2addr p1, v0

    invoke-virtual {p0}, Landroid/widget/ProgressBar;->getWidth()I

    move-result v0

    mul-int/2addr p1, v0

    iget v0, p0, Lcom/hozonauto/widget/HzWidenSeekBar;->mMaxProgress:I

    iget v1, p0, Lcom/hozonauto/widget/HzWidenSeekBar;->mMinProgress:I

    sub-int/2addr v0, v1

    div-int/2addr p1, v0

    int-to-float p1, p1

    iput p1, p0, Lcom/hozonauto/widget/HzWidenSeekBar;->mMinControlCurX:F

    .line 320
    iget p1, p0, Lcom/hozonauto/widget/HzWidenSeekBar;->mMinControlProgress:I

    invoke-virtual {p0, p1}, Lcom/hozonauto/widget/HzWidenSeekBar;->setCurProgress(I)V

    return-void
.end method

.method public setOnSeekBarChangeListener(Lcom/hozonauto/widget/HzWidenSeekBar$OnSeekBarChangeListener;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "listener"
        }
    .end annotation

    .line 401
    iput-object p1, p0, Lcom/hozonauto/widget/HzWidenSeekBar;->mOnSeekBarChangeListener:Lcom/hozonauto/widget/HzWidenSeekBar$OnSeekBarChangeListener;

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

    .line 248
    iput p1, p0, Lcom/hozonauto/widget/HzWidenSeekBar;->mStartIconRes:I

    if-eqz p1, :cond_16

    .line 250
    invoke-virtual {p0}, Landroid/widget/ProgressBar;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0, p1}, Landroidx/core/content/ContextCompat;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    invoke-static {p1}, Lcom/hozonauto/widget/utils/BitmapUtils;->drawableToBitamp(Landroid/graphics/drawable/Drawable;)Landroid/graphics/Bitmap;

    move-result-object p1

    iput-object p1, p0, Lcom/hozonauto/widget/HzWidenSeekBar;->mStartIconBitmap:Landroid/graphics/Bitmap;

    .line 251
    invoke-virtual {p0}, Landroid/widget/ProgressBar;->invalidate()V

    goto :goto_1b

    :cond_16
    const/16 p1, 0x8

    .line 253
    invoke-virtual {p0, p1}, Lcom/hozonauto/widget/HzWidenSeekBar;->setStartIconVisible(I)V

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

    .line 274
    iput-object p1, p0, Lcom/hozonauto/widget/HzWidenSeekBar;->mStartIconBitmap:Landroid/graphics/Bitmap;

    .line 275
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

    .line 263
    iput-object p1, p0, Lcom/hozonauto/widget/HzWidenSeekBar;->mStartTextStr:Ljava/lang/String;

    .line 264
    invoke-virtual {p0}, Landroid/widget/ProgressBar;->invalidate()V

    return-void
.end method
