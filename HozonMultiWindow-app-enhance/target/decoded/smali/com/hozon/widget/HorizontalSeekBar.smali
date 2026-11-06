.class public Lcom/hozon/widget/HorizontalSeekBar;
.super Landroid/widget/SeekBar;
.source "HorizontalSeekBar.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/hozon/widget/HorizontalSeekBar$DisableTouchCallback;
    }
.end annotation


# instance fields
.field private final MODE_BEGIN:I

.field private final MODE_FOLLOW:I

.field private final MODE_ON_SLIDER:I

.field private final MODE_TOP:I

.field private final TAG:Ljava/lang/String;

.field private final TEXT_DOWN:I

.field private final TEXT_UP:I

.field private clipRect:Landroid/graphics/Rect;

.field private isSelfRefresh:Z

.field private isSettPaddingTop:Z

.field private isShowProgress:Z

.field private isShowRealProgress:Z

.field private isTouched:Z

.field private mContext:Landroid/content/Context;

.field private mDisableTouchCallback:Lcom/hozon/widget/HorizontalSeekBar$DisableTouchCallback;

.field private mDrawablePaddingLeft:I

.field private mHandler:Landroid/os/Handler;

.field private mIconBitmap:Landroid/graphics/Bitmap;

.field private mIconDefaultSize:I

.field private mIconHeight:I

.field private mIconPaddingText:I

.field private mIconWidth:I

.field private mMaxProgressText:Ljava/lang/String;

.field private mMin:I

.field private mMinProgress:I

.field private mMinProgressText:Ljava/lang/String;

.field private mOuterIconPaint:Landroid/graphics/Paint;

.field private mOuterTextPaint:Landroid/graphics/Paint;

.field private mPaint:Landroid/graphics/Paint;

.field private mPaintIcon:Landroid/graphics/Paint;

.field private mPopPaint:Landroid/graphics/Paint;

.field private mProgressEndTitle:Ljava/lang/String;

.field private mProgressTitle:Ljava/lang/String;

.field private mProgressUnit:Ljava/lang/String;

.field private mSeekbarEnabled:Z

.field private mShowProgressMode:I

.field private mSliderPop:Landroid/graphics/Bitmap;

.field private mTextColor:I

.field private mTextLeftDefault:F

.field private mTextLowest:I

.field private mTextMiddle:I

.field private mTextTallest:I

.field private mTitlePaint:Landroid/graphics/Paint;

.field private progressTextLeft:F

.field private progressTextTop:F

.field private titlePadding:I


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

    .line 113
    invoke-direct {p0, p1, v0}, Lcom/hozon/widget/HorizontalSeekBar;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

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

    const v0, 0x101007b

    .line 117
    invoke-direct {p0, p1, p2, v0}, Lcom/hozon/widget/HorizontalSeekBar;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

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

    .line 121
    sget v0, Lcom/hozon/R$style;->HozonTheme_Widget_SeekBar_Horizontal:I

    invoke-direct {p0, p1, p2, p3, v0}, Lcom/hozon/widget/HorizontalSeekBar;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V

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

    .line 125
    invoke-direct {p0, p1, p2, p3, p4}, Landroid/widget/SeekBar;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V

    const-string p3, "HorizontalSeekBar--"

    .line 37
    iput-object p3, p0, Lcom/hozon/widget/HorizontalSeekBar;->TAG:Ljava/lang/String;

    const/4 p3, 0x0

    .line 42
    iput p3, p0, Lcom/hozon/widget/HorizontalSeekBar;->mIconHeight:I

    .line 49
    invoke-virtual {p0}, Landroid/widget/SeekBar;->getResources()Landroid/content/res/Resources;

    move-result-object p4

    sget v0, Lcom/hozon/R$dimen;->dp_4:I

    invoke-virtual {p4, v0}, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I

    move-result p4

    iput p4, p0, Lcom/hozon/widget/HorizontalSeekBar;->mDrawablePaddingLeft:I

    .line 53
    invoke-virtual {p0}, Landroid/widget/SeekBar;->getResources()Landroid/content/res/Resources;

    move-result-object p4

    sget v0, Lcom/hozon/R$dimen;->dp_10:I

    invoke-virtual {p4, v0}, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I

    move-result p4

    iput p4, p0, Lcom/hozon/widget/HorizontalSeekBar;->mIconDefaultSize:I

    .line 57
    iput-boolean p3, p0, Lcom/hozon/widget/HorizontalSeekBar;->isTouched:Z

    .line 58
    iput p3, p0, Lcom/hozon/widget/HorizontalSeekBar;->mMinProgress:I

    const/16 p4, 0x3e9

    .line 59
    iput p4, p0, Lcom/hozon/widget/HorizontalSeekBar;->TEXT_UP:I

    const/16 p4, 0x3ea

    .line 60
    iput p4, p0, Lcom/hozon/widget/HorizontalSeekBar;->TEXT_DOWN:I

    const-string p4, "%"

    .line 61
    iput-object p4, p0, Lcom/hozon/widget/HorizontalSeekBar;->mProgressUnit:Ljava/lang/String;

    .line 62
    iput-boolean p3, p0, Lcom/hozon/widget/HorizontalSeekBar;->isSettPaddingTop:Z

    .line 68
    iput p3, p0, Lcom/hozon/widget/HorizontalSeekBar;->MODE_TOP:I

    const/4 p4, 0x1

    .line 69
    iput p4, p0, Lcom/hozon/widget/HorizontalSeekBar;->MODE_BEGIN:I

    const/4 v0, 0x2

    .line 73
    iput v0, p0, Lcom/hozon/widget/HorizontalSeekBar;->MODE_FOLLOW:I

    const/4 v0, 0x3

    .line 77
    iput v0, p0, Lcom/hozon/widget/HorizontalSeekBar;->MODE_ON_SLIDER:I

    .line 79
    iput p3, p0, Lcom/hozon/widget/HorizontalSeekBar;->mMin:I

    .line 80
    iput-boolean p3, p0, Lcom/hozon/widget/HorizontalSeekBar;->isSelfRefresh:Z

    .line 86
    iput-boolean p4, p0, Lcom/hozon/widget/HorizontalSeekBar;->isShowProgress:Z

    .line 90
    iput-boolean p3, p0, Lcom/hozon/widget/HorizontalSeekBar;->isShowRealProgress:Z

    .line 101
    new-instance p3, Landroid/graphics/Rect;

    invoke-direct {p3}, Landroid/graphics/Rect;-><init>()V

    iput-object p3, p0, Lcom/hozon/widget/HorizontalSeekBar;->clipRect:Landroid/graphics/Rect;

    .line 102
    iput-boolean p4, p0, Lcom/hozon/widget/HorizontalSeekBar;->mSeekbarEnabled:Z

    .line 366
    new-instance p3, Landroid/os/Handler;

    new-instance p4, Lcom/hozon/widget/HorizontalSeekBar$1;

    invoke-direct {p4, p0}, Lcom/hozon/widget/HorizontalSeekBar$1;-><init>(Lcom/hozon/widget/HorizontalSeekBar;)V

    invoke-direct {p3, p4}, Landroid/os/Handler;-><init>(Landroid/os/Handler$Callback;)V

    iput-object p3, p0, Lcom/hozon/widget/HorizontalSeekBar;->mHandler:Landroid/os/Handler;

    .line 126
    iput-object p1, p0, Lcom/hozon/widget/HorizontalSeekBar;->mContext:Landroid/content/Context;

    .line 127
    invoke-direct {p0, p2}, Lcom/hozon/widget/HorizontalSeekBar;->initView(Landroid/util/AttributeSet;)V

    return-void
.end method

.method static synthetic access$000(Lcom/hozon/widget/HorizontalSeekBar;)F
    .locals 0

    .line 36
    iget p0, p0, Lcom/hozon/widget/HorizontalSeekBar;->progressTextTop:F

    return p0
.end method

.method static synthetic access$002(Lcom/hozon/widget/HorizontalSeekBar;F)F
    .locals 0

    .line 36
    iput p1, p0, Lcom/hozon/widget/HorizontalSeekBar;->progressTextTop:F

    return p1
.end method

.method static synthetic access$100(Lcom/hozon/widget/HorizontalSeekBar;)I
    .locals 0

    .line 36
    iget p0, p0, Lcom/hozon/widget/HorizontalSeekBar;->mTextTallest:I

    return p0
.end method

.method static synthetic access$200(Lcom/hozon/widget/HorizontalSeekBar;)Landroid/graphics/Paint;
    .locals 0

    .line 36
    iget-object p0, p0, Lcom/hozon/widget/HorizontalSeekBar;->mPaint:Landroid/graphics/Paint;

    return-object p0
.end method

.method private drawDisplayIcon(Landroid/graphics/Canvas;Landroid/graphics/Paint;IIF)V
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "canvas",
            "paint",
            "left",
            "right",
            "top"
        }
    .end annotation

    .line 580
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    .line 581
    iget-object v0, p0, Lcom/hozon/widget/HorizontalSeekBar;->clipRect:Landroid/graphics/Rect;

    invoke-virtual {p0}, Landroid/widget/SeekBar;->getBottom()I

    move-result v1

    const/4 v2, 0x0

    invoke-virtual {v0, p3, v2, p4, v1}, Landroid/graphics/Rect;->set(IIII)V

    .line 582
    iget-object p3, p0, Lcom/hozon/widget/HorizontalSeekBar;->clipRect:Landroid/graphics/Rect;

    invoke-virtual {p1, p3}, Landroid/graphics/Canvas;->clipRect(Landroid/graphics/Rect;)Z

    .line 583
    iget-object p3, p0, Lcom/hozon/widget/HorizontalSeekBar;->mIconBitmap:Landroid/graphics/Bitmap;

    iget p4, p0, Lcom/hozon/widget/HorizontalSeekBar;->mDrawablePaddingLeft:I

    invoke-virtual {p0}, Landroid/widget/SeekBar;->getPaddingLeft()I

    move-result v0

    add-int/2addr p4, v0

    int-to-float p4, p4

    invoke-virtual {p1, p3, p4, p5, p2}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    .line 584
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    return-void
.end method

.method private drawDisplayText(Landroid/graphics/Canvas;Landroid/graphics/Paint;IIFILjava/lang/String;)V
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "canvas",
            "paint",
            "left",
            "right",
            "top",
            "textLeftPosition",
            "progressText"
        }
    .end annotation

    .line 455
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    .line 456
    iget-object v0, p0, Lcom/hozon/widget/HorizontalSeekBar;->clipRect:Landroid/graphics/Rect;

    invoke-virtual {p0}, Landroid/widget/SeekBar;->getBottom()I

    move-result v1

    const/4 v2, 0x0

    invoke-virtual {v0, p3, v2, p4, v1}, Landroid/graphics/Rect;->set(IIII)V

    .line 457
    iget-boolean p3, p0, Lcom/hozon/widget/HorizontalSeekBar;->mSeekbarEnabled:Z

    if-eqz p3, :cond_0

    const/16 p3, 0xff

    goto :goto_0

    :cond_0
    const/16 p3, 0x33

    :goto_0
    invoke-virtual {p2, p3}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 458
    iget-object p3, p0, Lcom/hozon/widget/HorizontalSeekBar;->clipRect:Landroid/graphics/Rect;

    invoke-virtual {p1, p3}, Landroid/graphics/Canvas;->clipRect(Landroid/graphics/Rect;)Z

    int-to-float p3, p6

    .line 459
    invoke-virtual {p1, p7, p3, p5, p2}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 460
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    return-void
.end method

.method private drawDisplayText(Landroid/graphics/Canvas;Ljava/lang/String;FFLandroid/graphics/Paint;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "canvas",
            "text",
            "x",
            "y",
            "paint"
        }
    .end annotation

    .line 649
    iget-boolean v0, p0, Lcom/hozon/widget/HorizontalSeekBar;->mSeekbarEnabled:Z

    if-eqz v0, :cond_0

    const/16 v0, 0xff

    goto :goto_0

    :cond_0
    const/16 v0, 0x33

    :goto_0
    invoke-virtual {p5, v0}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 650
    invoke-virtual {p1, p2, p3, p4, p5}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    return-void
.end method

.method private drawIcon(Landroid/graphics/Canvas;)V
    .locals 8
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "canvas"
        }
    .end annotation

    .line 568
    iget v0, p0, Lcom/hozon/widget/HorizontalSeekBar;->mTextLowest:I

    int-to-float v0, v0

    iget-object v1, p0, Lcom/hozon/widget/HorizontalSeekBar;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {v1}, Landroid/graphics/Paint;->getTextSize()F

    move-result v1

    const/high16 v2, 0x40400000    # 3.0f

    div-float/2addr v1, v2

    sub-float/2addr v0, v1

    iget v1, p0, Lcom/hozon/widget/HorizontalSeekBar;->mIconHeight:I

    int-to-float v1, v1

    const/high16 v2, 0x40000000    # 2.0f

    div-float/2addr v1, v2

    sub-float/2addr v0, v1

    .line 569
    invoke-virtual {p0}, Landroid/widget/SeekBar;->getProgress()I

    move-result v1

    invoke-virtual {p0}, Landroid/widget/SeekBar;->getMin()I

    move-result v2

    sub-int/2addr v1, v2

    int-to-float v1, v1

    const/high16 v2, 0x3f800000    # 1.0f

    mul-float/2addr v1, v2

    invoke-virtual {p0}, Landroid/widget/SeekBar;->getMax()I

    move-result v2

    invoke-virtual {p0}, Landroid/widget/SeekBar;->getMin()I

    move-result v3

    sub-int/2addr v2, v3

    int-to-float v2, v2

    div-float/2addr v1, v2

    .line 570
    iget v2, p0, Lcom/hozon/widget/HorizontalSeekBar;->mDrawablePaddingLeft:I

    invoke-virtual {p0}, Landroid/widget/SeekBar;->getPaddingLeft()I

    move-result v3

    add-int/2addr v2, v3

    int-to-float v2, v2

    const/4 v3, 0x0

    invoke-direct {p0, v1, v2, v3}, Lcom/hozon/widget/HorizontalSeekBar;->updatePaint(FFZ)V

    .line 571
    invoke-virtual {p0}, Landroid/widget/SeekBar;->getWidth()I

    move-result v2

    int-to-float v2, v2

    mul-float/2addr v2, v1

    iget v3, p0, Lcom/hozon/widget/HorizontalSeekBar;->mDrawablePaddingLeft:I

    invoke-virtual {p0}, Landroid/widget/SeekBar;->getPaddingLeft()I

    move-result v4

    add-int/2addr v3, v4

    int-to-float v3, v3

    cmpg-float v2, v2, v3

    if-gez v2, :cond_0

    .line 572
    iget-object v1, p0, Lcom/hozon/widget/HorizontalSeekBar;->mIconBitmap:Landroid/graphics/Bitmap;

    iget v2, p0, Lcom/hozon/widget/HorizontalSeekBar;->mDrawablePaddingLeft:I

    invoke-virtual {p0}, Landroid/widget/SeekBar;->getPaddingLeft()I

    move-result v3

    add-int/2addr v2, v3

    int-to-float v2, v2

    iget-object v3, p0, Lcom/hozon/widget/HorizontalSeekBar;->mPaintIcon:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v2, v0, v3}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    goto :goto_0

    .line 574
    :cond_0
    iget-object v4, p0, Lcom/hozon/widget/HorizontalSeekBar;->mPaintIcon:Landroid/graphics/Paint;

    iget v2, p0, Lcom/hozon/widget/HorizontalSeekBar;->mDrawablePaddingLeft:I

    invoke-virtual {p0}, Landroid/widget/SeekBar;->getPaddingLeft()I

    move-result v3

    add-int v5, v2, v3

    invoke-virtual {p0}, Landroid/widget/SeekBar;->getWidth()I

    move-result v2

    int-to-float v2, v2

    mul-float/2addr v2, v1

    float-to-int v2, v2

    add-int/lit8 v6, v2, 0x2

    move-object v2, p0

    move-object v3, p1

    move v7, v0

    invoke-direct/range {v2 .. v7}, Lcom/hozon/widget/HorizontalSeekBar;->drawDisplayIcon(Landroid/graphics/Canvas;Landroid/graphics/Paint;IIF)V

    .line 575
    iget-object v4, p0, Lcom/hozon/widget/HorizontalSeekBar;->mOuterIconPaint:Landroid/graphics/Paint;

    invoke-virtual {p0}, Landroid/widget/SeekBar;->getWidth()I

    move-result v2

    int-to-float v2, v2

    mul-float/2addr v1, v2

    float-to-int v1, v1

    add-int/lit8 v5, v1, 0x2

    iget v1, p0, Lcom/hozon/widget/HorizontalSeekBar;->mDrawablePaddingLeft:I

    invoke-virtual {p0}, Landroid/widget/SeekBar;->getPaddingLeft()I

    move-result v2

    add-int/2addr v1, v2

    iget-object v2, p0, Lcom/hozon/widget/HorizontalSeekBar;->mIconBitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    add-int v6, v1, v2

    move-object v2, p0

    invoke-direct/range {v2 .. v7}, Lcom/hozon/widget/HorizontalSeekBar;->drawDisplayIcon(Landroid/graphics/Canvas;Landroid/graphics/Paint;IIF)V

    :goto_0
    return-void
.end method

.method private drawProgressText(Landroid/graphics/Canvas;)V
    .locals 11
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "canvas"
        }
    .end annotation

    .line 591
    invoke-virtual {p0}, Lcom/hozon/widget/HorizontalSeekBar;->getProgressText()Ljava/lang/String;

    move-result-object v8

    .line 592
    invoke-direct {p0}, Lcom/hozon/widget/HorizontalSeekBar;->refreshTextLeft()V

    .line 593
    invoke-virtual {p0}, Landroid/widget/SeekBar;->getThumb()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    .line 594
    invoke-virtual {p0}, Landroid/widget/SeekBar;->getProgress()I

    move-result v1

    invoke-virtual {p0}, Landroid/widget/SeekBar;->getMin()I

    move-result v2

    sub-int/2addr v1, v2

    int-to-float v1, v1

    const/high16 v2, 0x3f800000    # 1.0f

    mul-float/2addr v1, v2

    invoke-virtual {p0}, Landroid/widget/SeekBar;->getMax()I

    move-result v2

    invoke-virtual {p0}, Landroid/widget/SeekBar;->getMin()I

    move-result v3

    sub-int/2addr v2, v3

    int-to-float v2, v2

    div-float v9, v1, v2

    .line 595
    iget v1, p0, Lcom/hozon/widget/HorizontalSeekBar;->progressTextLeft:F

    const/4 v2, 0x1

    invoke-direct {p0, v9, v1, v2}, Lcom/hozon/widget/HorizontalSeekBar;->updatePaint(FFZ)V

    .line 596
    iget v1, p0, Lcom/hozon/widget/HorizontalSeekBar;->mShowProgressMode:I

    const/high16 v2, 0x40000000    # 2.0f

    if-nez v1, :cond_5

    .line 597
    iget v1, p0, Lcom/hozon/widget/HorizontalSeekBar;->progressTextTop:F

    iget v3, p0, Lcom/hozon/widget/HorizontalSeekBar;->mTextTallest:I

    int-to-float v3, v3

    cmpl-float v1, v1, v3

    if-nez v1, :cond_b

    .line 598
    iget v1, p0, Lcom/hozon/widget/HorizontalSeekBar;->progressTextLeft:F

    iget-object v3, p0, Lcom/hozon/widget/HorizontalSeekBar;->mSliderPop:Landroid/graphics/Bitmap;

    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v3

    int-to-float v3, v3

    div-float/2addr v3, v2

    sub-float/2addr v1, v3

    iget-object v3, p0, Lcom/hozon/widget/HorizontalSeekBar;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {v3, v8}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v3

    div-float/2addr v3, v2

    add-float/2addr v1, v3

    if-eqz v0, :cond_0

    .line 600
    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->getBounds()Landroid/graphics/Rect;

    move-result-object v0

    .line 601
    iget-object v1, p0, Lcom/hozon/widget/HorizontalSeekBar;->mSliderPop:Landroid/graphics/Bitmap;

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    iget v3, v0, Landroid/graphics/Rect;->right:I

    sub-int/2addr v1, v3

    iget v0, v0, Landroid/graphics/Rect;->left:I

    add-int/2addr v1, v0

    int-to-float v1, v1

    div-float/2addr v1, v2

    int-to-float v0, v0

    sub-float v1, v0, v1

    :cond_0
    const/4 v0, 0x0

    cmpg-float v3, v1, v0

    if-gez v3, :cond_1

    move v1, v0

    .line 607
    :cond_1
    invoke-virtual {p0}, Landroid/widget/SeekBar;->getMeasuredWidth()I

    move-result v3

    iget-object v4, p0, Lcom/hozon/widget/HorizontalSeekBar;->mSliderPop:Landroid/graphics/Bitmap;

    invoke-virtual {v4}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v4

    sub-int/2addr v3, v4

    int-to-float v3, v3

    cmpl-float v3, v1, v3

    if-lez v3, :cond_2

    .line 608
    invoke-virtual {p0}, Landroid/widget/SeekBar;->getMeasuredWidth()I

    move-result v1

    iget-object v3, p0, Lcom/hozon/widget/HorizontalSeekBar;->mSliderPop:Landroid/graphics/Bitmap;

    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v3

    sub-int/2addr v1, v3

    int-to-float v1, v1

    .line 610
    :cond_2
    iget-object v3, p0, Lcom/hozon/widget/HorizontalSeekBar;->mSliderPop:Landroid/graphics/Bitmap;

    iget-object v4, p0, Lcom/hozon/widget/HorizontalSeekBar;->mPopPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v3, v1, v0, v4}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    .line 611
    iget-object v0, p0, Lcom/hozon/widget/HorizontalSeekBar;->mSliderPop:Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    int-to-float v0, v0

    div-float/2addr v0, v2

    add-float/2addr v1, v0

    iget-object v0, p0, Lcom/hozon/widget/HorizontalSeekBar;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {v0, v8}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v0

    div-float/2addr v0, v2

    sub-float/2addr v1, v0

    iput v1, p0, Lcom/hozon/widget/HorizontalSeekBar;->progressTextLeft:F

    .line 612
    iget-object v0, p0, Lcom/hozon/widget/HorizontalSeekBar;->mSliderPop:Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    int-to-float v0, v0

    div-float/2addr v0, v2

    iget-object v1, p0, Lcom/hozon/widget/HorizontalSeekBar;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v8}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v1

    div-float/2addr v1, v2

    sub-float/2addr v0, v1

    .line 613
    iget v1, p0, Lcom/hozon/widget/HorizontalSeekBar;->progressTextLeft:F

    cmpg-float v1, v1, v0

    if-gez v1, :cond_3

    .line 614
    iput v0, p0, Lcom/hozon/widget/HorizontalSeekBar;->progressTextLeft:F

    .line 616
    :cond_3
    invoke-virtual {p0}, Landroid/widget/SeekBar;->getMeasuredWidth()I

    move-result v0

    int-to-float v0, v0

    iget-object v1, p0, Lcom/hozon/widget/HorizontalSeekBar;->mSliderPop:Landroid/graphics/Bitmap;

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    int-to-float v1, v1

    div-float/2addr v1, v2

    sub-float/2addr v0, v1

    iget-object v1, p0, Lcom/hozon/widget/HorizontalSeekBar;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v8}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v1

    div-float/2addr v1, v2

    sub-float/2addr v0, v1

    .line 617
    iget v1, p0, Lcom/hozon/widget/HorizontalSeekBar;->progressTextLeft:F

    cmpl-float v1, v1, v0

    if-lez v1, :cond_4

    .line 618
    iput v0, p0, Lcom/hozon/widget/HorizontalSeekBar;->progressTextLeft:F

    .line 620
    :cond_4
    iget v3, p0, Lcom/hozon/widget/HorizontalSeekBar;->progressTextLeft:F

    iget-object v0, p0, Lcom/hozon/widget/HorizontalSeekBar;->mSliderPop:Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v0

    int-to-float v0, v0

    div-float v4, v0, v2

    iget-object v5, p0, Lcom/hozon/widget/HorizontalSeekBar;->mPaint:Landroid/graphics/Paint;

    move-object v0, p0

    move-object v1, p1

    move-object v2, v8

    invoke-direct/range {v0 .. v5}, Lcom/hozon/widget/HorizontalSeekBar;->drawDisplayText(Landroid/graphics/Canvas;Ljava/lang/String;FFLandroid/graphics/Paint;)V

    goto/16 :goto_2

    :cond_5
    const/4 v3, 0x3

    if-ne v3, v1, :cond_9

    .line 623
    invoke-virtual {p0}, Landroid/widget/SeekBar;->getProgress()I

    move-result v1

    invoke-virtual {p0}, Landroid/widget/SeekBar;->getMin()I

    move-result v3

    if-ne v1, v3, :cond_6

    iget-object v1, p0, Lcom/hozon/widget/HorizontalSeekBar;->mMinProgressText:Ljava/lang/String;

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_6

    .line 624
    iget-object v1, p0, Lcom/hozon/widget/HorizontalSeekBar;->mMinProgressText:Ljava/lang/String;

    :goto_0
    move-object v8, v1

    goto :goto_1

    .line 625
    :cond_6
    invoke-virtual {p0}, Landroid/widget/SeekBar;->getProgress()I

    move-result v1

    invoke-virtual {p0}, Landroid/widget/SeekBar;->getMax()I

    move-result v3

    if-ne v1, v3, :cond_7

    iget-object v1, p0, Lcom/hozon/widget/HorizontalSeekBar;->mMaxProgressText:Ljava/lang/String;

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_7

    .line 626
    iget-object v1, p0, Lcom/hozon/widget/HorizontalSeekBar;->mMaxProgressText:Ljava/lang/String;

    goto :goto_0

    :cond_7
    :goto_1
    if-eqz v0, :cond_8

    .line 629
    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->getBounds()Landroid/graphics/Rect;

    move-result-object v0

    .line 630
    iget v1, v0, Landroid/graphics/Rect;->right:I

    iget v3, v0, Landroid/graphics/Rect;->left:I

    sub-int/2addr v1, v3

    int-to-float v1, v1

    iget-object v3, p0, Lcom/hozon/widget/HorizontalSeekBar;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {v3, v8}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v3

    sub-float/2addr v1, v3

    div-float/2addr v1, v2

    .line 631
    iget v0, v0, Landroid/graphics/Rect;->left:I

    int-to-float v0, v0

    add-float/2addr v0, v1

    iput v0, p0, Lcom/hozon/widget/HorizontalSeekBar;->progressTextLeft:F

    .line 633
    :cond_8
    iget v0, p0, Lcom/hozon/widget/HorizontalSeekBar;->progressTextLeft:F

    invoke-virtual {p0}, Landroid/widget/SeekBar;->getThumbOffset()I

    move-result v1

    int-to-float v1, v1

    sub-float v3, v0, v1

    iget v4, p0, Lcom/hozon/widget/HorizontalSeekBar;->progressTextTop:F

    iget-object v5, p0, Lcom/hozon/widget/HorizontalSeekBar;->mPaint:Landroid/graphics/Paint;

    move-object v0, p0

    move-object v1, p1

    move-object v2, v8

    invoke-direct/range {v0 .. v5}, Lcom/hozon/widget/HorizontalSeekBar;->drawDisplayText(Landroid/graphics/Canvas;Ljava/lang/String;FFLandroid/graphics/Paint;)V

    goto :goto_2

    .line 635
    :cond_9
    new-instance v10, Landroid/graphics/Rect;

    invoke-direct {v10}, Landroid/graphics/Rect;-><init>()V

    .line 636
    iget-object v0, p0, Lcom/hozon/widget/HorizontalSeekBar;->mTitlePaint:Landroid/graphics/Paint;

    const/4 v1, 0x0

    invoke-virtual {v8}, Ljava/lang/String;->length()I

    move-result v2

    invoke-virtual {v0, v8, v1, v2, v10}, Landroid/graphics/Paint;->getTextBounds(Ljava/lang/String;IILandroid/graphics/Rect;)V

    .line 637
    invoke-virtual {p0}, Landroid/widget/SeekBar;->getWidth()I

    move-result v0

    int-to-float v0, v0

    mul-float/2addr v0, v9

    iget v3, p0, Lcom/hozon/widget/HorizontalSeekBar;->progressTextLeft:F

    cmpg-float v0, v0, v3

    if-gtz v0, :cond_a

    .line 638
    iget v0, p0, Lcom/hozon/widget/HorizontalSeekBar;->progressTextTop:F

    float-to-int v0, v0

    int-to-float v4, v0

    iget-object v5, p0, Lcom/hozon/widget/HorizontalSeekBar;->mTitlePaint:Landroid/graphics/Paint;

    move-object v0, p0

    move-object v1, p1

    move-object v2, v8

    invoke-direct/range {v0 .. v5}, Lcom/hozon/widget/HorizontalSeekBar;->drawDisplayText(Landroid/graphics/Canvas;Ljava/lang/String;FFLandroid/graphics/Paint;)V

    goto :goto_2

    .line 640
    :cond_a
    iget-object v2, p0, Lcom/hozon/widget/HorizontalSeekBar;->mTitlePaint:Landroid/graphics/Paint;

    float-to-int v3, v3

    invoke-virtual {p0}, Landroid/widget/SeekBar;->getWidth()I

    move-result v0

    int-to-float v0, v0

    mul-float/2addr v0, v9

    float-to-int v0, v0

    add-int/lit8 v4, v0, 0x2

    iget v0, p0, Lcom/hozon/widget/HorizontalSeekBar;->progressTextTop:F

    float-to-int v0, v0

    int-to-float v5, v0

    iget v0, p0, Lcom/hozon/widget/HorizontalSeekBar;->progressTextLeft:F

    float-to-int v6, v0

    move-object v0, p0

    move-object v1, p1

    move-object v7, v8

    invoke-direct/range {v0 .. v7}, Lcom/hozon/widget/HorizontalSeekBar;->drawDisplayText(Landroid/graphics/Canvas;Landroid/graphics/Paint;IIFILjava/lang/String;)V

    .line 642
    iget-object v2, p0, Lcom/hozon/widget/HorizontalSeekBar;->mOuterTextPaint:Landroid/graphics/Paint;

    invoke-virtual {p0}, Landroid/widget/SeekBar;->getWidth()I

    move-result v0

    int-to-float v0, v0

    mul-float/2addr v9, v0

    float-to-int v0, v9

    add-int/lit8 v3, v0, 0x2

    iget v0, p0, Lcom/hozon/widget/HorizontalSeekBar;->progressTextLeft:F

    iget v1, v10, Landroid/graphics/Rect;->right:I

    iget v4, v10, Landroid/graphics/Rect;->left:I

    sub-int/2addr v1, v4

    int-to-float v1, v1

    add-float/2addr v1, v0

    float-to-int v1, v1

    add-int/lit8 v4, v1, 0x2

    iget v1, p0, Lcom/hozon/widget/HorizontalSeekBar;->progressTextTop:F

    float-to-int v1, v1

    int-to-float v5, v1

    float-to-int v6, v0

    move-object v0, p0

    move-object v1, p1

    invoke-direct/range {v0 .. v7}, Lcom/hozon/widget/HorizontalSeekBar;->drawDisplayText(Landroid/graphics/Canvas;Landroid/graphics/Paint;IIFILjava/lang/String;)V

    :cond_b
    :goto_2
    return-void
.end method

.method private initView(Landroid/util/AttributeSet;)V
    .locals 7
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "attrs"
        }
    .end annotation

    .line 131
    invoke-virtual {p0}, Landroid/widget/SeekBar;->getContext()Landroid/content/Context;

    move-result-object v0

    sget-object v1, Lcom/hozon/R$styleable;->HorizontalSeekBar:[I

    invoke-virtual {v0, p1, v1}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object p1

    if-nez p1, :cond_0

    return-void

    .line 135
    :cond_0
    sget v0, Lcom/hozon/R$styleable;->HorizontalSeekBar_icon:I

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result v0

    .line 136
    sget v2, Lcom/hozon/R$styleable;->HorizontalSeekBar_showProgressMode:I

    const/4 v3, 0x2

    invoke-virtual {p1, v2, v3}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v2

    iput v2, p0, Lcom/hozon/widget/HorizontalSeekBar;->mShowProgressMode:I

    .line 137
    sget v2, Lcom/hozon/R$styleable;->HorizontalSeekBar_showProgress:I

    const/4 v3, 0x1

    invoke-virtual {p1, v2, v3}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result v2

    iput-boolean v2, p0, Lcom/hozon/widget/HorizontalSeekBar;->isShowProgress:Z

    .line 138
    sget v2, Lcom/hozon/R$styleable;->HorizontalSeekBar_progressTitle:I

    invoke-virtual {p1, v2}, Landroid/content/res/TypedArray;->getString(I)Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Lcom/hozon/widget/HorizontalSeekBar;->mProgressTitle:Ljava/lang/String;

    .line 139
    invoke-virtual {p0}, Landroid/widget/SeekBar;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    sget v4, Lcom/hozon/R$dimen;->seek_bar_horizontal_icon_margin_text:I

    invoke-virtual {v2, v4}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v2

    iput v2, p0, Lcom/hozon/widget/HorizontalSeekBar;->mIconPaddingText:I

    .line 140
    new-instance v2, Landroid/graphics/Paint;

    invoke-direct {v2}, Landroid/graphics/Paint;-><init>()V

    iput-object v2, p0, Lcom/hozon/widget/HorizontalSeekBar;->mPaint:Landroid/graphics/Paint;

    .line 141
    invoke-virtual {p0}, Landroid/widget/SeekBar;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    sget v4, Lcom/hozon/R$dimen;->dp_6:I

    invoke-virtual {v2, v4}, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I

    move-result v2

    iput v2, p0, Lcom/hozon/widget/HorizontalSeekBar;->titlePadding:I

    .line 142
    iget-object v2, p0, Lcom/hozon/widget/HorizontalSeekBar;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {p0}, Landroid/widget/SeekBar;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    sget v5, Lcom/hozon/R$dimen;->seek_bar_horizontal_text_size:I

    invoke-virtual {v4, v5}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v4

    int-to-float v4, v4

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 143
    iget v2, p0, Lcom/hozon/widget/HorizontalSeekBar;->mShowProgressMode:I

    if-eqz v2, :cond_2

    const/4 v4, 0x3

    if-ne v2, v4, :cond_1

    .line 145
    invoke-virtual {p0}, Landroid/widget/SeekBar;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    sget v4, Lcom/hozon/R$color;->black_common:I

    invoke-virtual {v2, v4}, Landroid/content/res/Resources;->getColor(I)I

    move-result v2

    iput v2, p0, Lcom/hozon/widget/HorizontalSeekBar;->mTextColor:I

    .line 146
    iget-object v2, p0, Lcom/hozon/widget/HorizontalSeekBar;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {p0}, Landroid/widget/SeekBar;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    sget v5, Lcom/hozon/R$dimen;->subtitle_small:I

    invoke-virtual {v4, v5}, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I

    move-result v4

    int-to-float v4, v4

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setTextSize(F)V

    goto :goto_0

    .line 148
    :cond_1
    invoke-virtual {p0}, Landroid/widget/SeekBar;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    sget v4, Lcom/hozon/R$color;->color_seek_bar_icon:I

    invoke-virtual {v2, v4}, Landroid/content/res/Resources;->getColor(I)I

    move-result v2

    iput v2, p0, Lcom/hozon/widget/HorizontalSeekBar;->mTextColor:I

    goto :goto_0

    .line 151
    :cond_2
    invoke-virtual {p0}, Landroid/widget/SeekBar;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    sget v4, Lcom/hozon/R$color;->neutral_color_fill_fill6:I

    invoke-virtual {v2, v4}, Landroid/content/res/Resources;->getColor(I)I

    move-result v2

    iput v2, p0, Lcom/hozon/widget/HorizontalSeekBar;->mTextColor:I

    .line 153
    :goto_0
    iget-object v2, p0, Lcom/hozon/widget/HorizontalSeekBar;->mPaint:Landroid/graphics/Paint;

    iget v4, p0, Lcom/hozon/widget/HorizontalSeekBar;->mTextColor:I

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setColor(I)V

    .line 154
    iget-object v2, p0, Lcom/hozon/widget/HorizontalSeekBar;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 156
    new-instance v2, Landroid/graphics/Paint;

    invoke-direct {v2}, Landroid/graphics/Paint;-><init>()V

    iput-object v2, p0, Lcom/hozon/widget/HorizontalSeekBar;->mPopPaint:Landroid/graphics/Paint;

    .line 157
    new-instance v4, Landroid/graphics/PorterDuffColorFilter;

    invoke-virtual {p0}, Landroid/widget/SeekBar;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    sget v6, Lcom/hozon/R$color;->neutral_color_fill_fill2:I

    invoke-virtual {v5, v6}, Landroid/content/res/Resources;->getColor(I)I

    move-result v5

    sget-object v6, Landroid/graphics/PorterDuff$Mode;->SRC_IN:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {v4, v5, v6}, Landroid/graphics/PorterDuffColorFilter;-><init>(ILandroid/graphics/PorterDuff$Mode;)V

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    .line 158
    iget-object v2, p0, Lcom/hozon/widget/HorizontalSeekBar;->mPopPaint:Landroid/graphics/Paint;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 159
    new-instance v2, Landroid/graphics/Paint;

    invoke-direct {v2}, Landroid/graphics/Paint;-><init>()V

    iput-object v2, p0, Lcom/hozon/widget/HorizontalSeekBar;->mTitlePaint:Landroid/graphics/Paint;

    .line 160
    invoke-virtual {p0}, Landroid/widget/SeekBar;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    sget v5, Lcom/hozon/R$dimen;->body_small:I

    invoke-virtual {v4, v5}, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I

    move-result v4

    int-to-float v4, v4

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 161
    iget-object v2, p0, Lcom/hozon/widget/HorizontalSeekBar;->mContext:Landroid/content/Context;

    invoke-static {v2}, Lcom/hozon/utils/ScreenUtils;->isPlatformProduct(Landroid/content/Context;)Z

    move-result v2

    if-eqz v2, :cond_3

    invoke-virtual {p0}, Landroid/widget/SeekBar;->getTag()Ljava/lang/Object;

    move-result-object v2

    if-eqz v2, :cond_3

    .line 162
    iget-object v2, p0, Lcom/hozon/widget/HorizontalSeekBar;->mTitlePaint:Landroid/graphics/Paint;

    invoke-virtual {p0}, Landroid/widget/SeekBar;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    sget v5, Lcom/hozon/R$color;->brand_color_on_brand_on_slider:I

    invoke-virtual {v4, v5}, Landroid/content/res/Resources;->getColor(I)I

    move-result v4

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setColor(I)V

    goto :goto_1

    .line 164
    :cond_3
    iget-object v2, p0, Lcom/hozon/widget/HorizontalSeekBar;->mTitlePaint:Landroid/graphics/Paint;

    invoke-virtual {p0}, Landroid/widget/SeekBar;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    sget v5, Lcom/hozon/R$color;->neutral_color_text_text5:I

    invoke-virtual {v4, v5}, Landroid/content/res/Resources;->getColor(I)I

    move-result v4

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setColor(I)V

    .line 166
    :goto_1
    iget-object v2, p0, Lcom/hozon/widget/HorizontalSeekBar;->mTitlePaint:Landroid/graphics/Paint;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 167
    new-instance v2, Landroid/graphics/Paint;

    invoke-direct {v2}, Landroid/graphics/Paint;-><init>()V

    iput-object v2, p0, Lcom/hozon/widget/HorizontalSeekBar;->mOuterTextPaint:Landroid/graphics/Paint;

    .line 168
    invoke-virtual {p0}, Landroid/widget/SeekBar;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    sget v5, Lcom/hozon/R$dimen;->body_small:I

    invoke-virtual {v4, v5}, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I

    move-result v4

    int-to-float v4, v4

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 169
    iget-object v2, p0, Lcom/hozon/widget/HorizontalSeekBar;->mContext:Landroid/content/Context;

    invoke-static {v2}, Lcom/hozon/utils/ScreenUtils;->isPlatformProduct(Landroid/content/Context;)Z

    move-result v2

    if-eqz v2, :cond_4

    invoke-virtual {p0}, Landroid/widget/SeekBar;->getTag()Ljava/lang/Object;

    move-result-object v2

    if-eqz v2, :cond_4

    .line 170
    iget-object v2, p0, Lcom/hozon/widget/HorizontalSeekBar;->mOuterTextPaint:Landroid/graphics/Paint;

    invoke-virtual {p0}, Landroid/widget/SeekBar;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    sget v5, Lcom/hozon/R$color;->brand_color_on_brand_on_slider:I

    invoke-virtual {v4, v5}, Landroid/content/res/Resources;->getColor(I)I

    move-result v4

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setColor(I)V

    goto :goto_2

    .line 172
    :cond_4
    iget-object v2, p0, Lcom/hozon/widget/HorizontalSeekBar;->mOuterTextPaint:Landroid/graphics/Paint;

    invoke-virtual {p0}, Landroid/widget/SeekBar;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    sget v5, Lcom/hozon/R$color;->neutral_color_text_text5:I

    invoke-virtual {v4, v5}, Landroid/content/res/Resources;->getColor(I)I

    move-result v4

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setColor(I)V

    .line 174
    :goto_2
    iget-object v2, p0, Lcom/hozon/widget/HorizontalSeekBar;->mOuterTextPaint:Landroid/graphics/Paint;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 175
    new-instance v2, Landroid/graphics/Paint;

    invoke-direct {v2}, Landroid/graphics/Paint;-><init>()V

    iput-object v2, p0, Lcom/hozon/widget/HorizontalSeekBar;->mPaintIcon:Landroid/graphics/Paint;

    .line 176
    iget-object v2, p0, Lcom/hozon/widget/HorizontalSeekBar;->mContext:Landroid/content/Context;

    invoke-static {v2}, Lcom/hozon/utils/ScreenUtils;->isPlatformProduct(Landroid/content/Context;)Z

    move-result v2

    if-eqz v2, :cond_5

    invoke-virtual {p0}, Landroid/widget/SeekBar;->getTag()Ljava/lang/Object;

    move-result-object v2

    if-eqz v2, :cond_5

    .line 177
    iget-object v2, p0, Lcom/hozon/widget/HorizontalSeekBar;->mPaintIcon:Landroid/graphics/Paint;

    new-instance v4, Landroid/graphics/PorterDuffColorFilter;

    invoke-virtual {p0}, Landroid/widget/SeekBar;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    sget v6, Lcom/hozon/R$color;->brand_color_on_brand_on_slider:I

    invoke-virtual {v5, v6}, Landroid/content/res/Resources;->getColor(I)I

    move-result v5

    sget-object v6, Landroid/graphics/PorterDuff$Mode;->SRC_IN:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {v4, v5, v6}, Landroid/graphics/PorterDuffColorFilter;-><init>(ILandroid/graphics/PorterDuff$Mode;)V

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    goto :goto_3

    .line 179
    :cond_5
    iget-object v2, p0, Lcom/hozon/widget/HorizontalSeekBar;->mPaintIcon:Landroid/graphics/Paint;

    new-instance v4, Landroid/graphics/PorterDuffColorFilter;

    invoke-virtual {p0}, Landroid/widget/SeekBar;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    sget v6, Lcom/hozon/R$color;->color_seek_bar_icon:I

    invoke-virtual {v5, v6}, Landroid/content/res/Resources;->getColor(I)I

    move-result v5

    sget-object v6, Landroid/graphics/PorterDuff$Mode;->SRC_IN:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {v4, v5, v6}, Landroid/graphics/PorterDuffColorFilter;-><init>(ILandroid/graphics/PorterDuff$Mode;)V

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    .line 181
    :goto_3
    iget-object v2, p0, Lcom/hozon/widget/HorizontalSeekBar;->mPaintIcon:Landroid/graphics/Paint;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 182
    iget-object v2, p0, Lcom/hozon/widget/HorizontalSeekBar;->mPaintIcon:Landroid/graphics/Paint;

    invoke-virtual {p0}, Landroid/widget/SeekBar;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    sget v5, Lcom/hozon/R$dimen;->caption_small:I

    invoke-virtual {v4, v5}, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I

    move-result v4

    int-to-float v4, v4

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 183
    new-instance v2, Landroid/graphics/Paint;

    invoke-direct {v2}, Landroid/graphics/Paint;-><init>()V

    iput-object v2, p0, Lcom/hozon/widget/HorizontalSeekBar;->mOuterIconPaint:Landroid/graphics/Paint;

    .line 184
    iget-object v2, p0, Lcom/hozon/widget/HorizontalSeekBar;->mContext:Landroid/content/Context;

    invoke-static {v2}, Lcom/hozon/utils/ScreenUtils;->isPlatformProduct(Landroid/content/Context;)Z

    move-result v2

    if-eqz v2, :cond_6

    invoke-virtual {p0}, Landroid/widget/SeekBar;->getTag()Ljava/lang/Object;

    move-result-object v2

    if-eqz v2, :cond_6

    .line 185
    iget-object v2, p0, Lcom/hozon/widget/HorizontalSeekBar;->mOuterIconPaint:Landroid/graphics/Paint;

    new-instance v4, Landroid/graphics/PorterDuffColorFilter;

    invoke-virtual {p0}, Landroid/widget/SeekBar;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    sget v6, Lcom/hozon/R$color;->brand_color_on_brand_on_slider:I

    invoke-virtual {v5, v6}, Landroid/content/res/Resources;->getColor(I)I

    move-result v5

    sget-object v6, Landroid/graphics/PorterDuff$Mode;->SRC_IN:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {v4, v5, v6}, Landroid/graphics/PorterDuffColorFilter;-><init>(ILandroid/graphics/PorterDuff$Mode;)V

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    goto :goto_4

    .line 187
    :cond_6
    iget-object v2, p0, Lcom/hozon/widget/HorizontalSeekBar;->mOuterIconPaint:Landroid/graphics/Paint;

    new-instance v4, Landroid/graphics/PorterDuffColorFilter;

    invoke-virtual {p0}, Landroid/widget/SeekBar;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    sget v6, Lcom/hozon/R$color;->color_seek_bar_icon:I

    invoke-virtual {v5, v6}, Landroid/content/res/Resources;->getColor(I)I

    move-result v5

    sget-object v6, Landroid/graphics/PorterDuff$Mode;->SRC_IN:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {v4, v5, v6}, Landroid/graphics/PorterDuffColorFilter;-><init>(ILandroid/graphics/PorterDuff$Mode;)V

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    .line 189
    :goto_4
    iget-object v2, p0, Lcom/hozon/widget/HorizontalSeekBar;->mOuterIconPaint:Landroid/graphics/Paint;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 190
    iget-object v2, p0, Lcom/hozon/widget/HorizontalSeekBar;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {p0}, Landroid/widget/SeekBar;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    sget v4, Lcom/hozon/R$string;->font_family_number_en:I

    invoke-virtual {v3, v4}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3, v1}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 191
    invoke-virtual {p0}, Landroid/widget/SeekBar;->getTag()Ljava/lang/Object;

    move-result-object v2

    if-eqz v2, :cond_7

    .line 192
    invoke-virtual {p0}, Landroid/widget/SeekBar;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    sget v3, Lcom/hozon/R$dimen;->dp_6:I

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I

    move-result v2

    iput v2, p0, Lcom/hozon/widget/HorizontalSeekBar;->mDrawablePaddingLeft:I

    .line 193
    invoke-virtual {p0}, Landroid/widget/SeekBar;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    sget v3, Lcom/hozon/R$dimen;->dp_12:I

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I

    move-result v2

    iput v2, p0, Lcom/hozon/widget/HorizontalSeekBar;->mIconDefaultSize:I

    .line 195
    :cond_7
    sget v2, Lcom/hozon/R$styleable;->HorizontalSeekBar_icon_width:I

    iget v3, p0, Lcom/hozon/widget/HorizontalSeekBar;->mIconDefaultSize:I

    invoke-virtual {p1, v2, v3}, Landroid/content/res/TypedArray;->getDimensionPixelOffset(II)I

    move-result v2

    iput v2, p0, Lcom/hozon/widget/HorizontalSeekBar;->mIconWidth:I

    .line 196
    sget v2, Lcom/hozon/R$styleable;->HorizontalSeekBar_icon_height:I

    iget v3, p0, Lcom/hozon/widget/HorizontalSeekBar;->mIconDefaultSize:I

    invoke-virtual {p1, v2, v3}, Landroid/content/res/TypedArray;->getDimensionPixelOffset(II)I

    move-result v2

    iput v2, p0, Lcom/hozon/widget/HorizontalSeekBar;->mIconHeight:I

    if-eqz v0, :cond_8

    .line 198
    invoke-virtual {p0, v0}, Lcom/hozon/widget/HorizontalSeekBar;->setIconDrawable(I)V

    .line 200
    :cond_8
    invoke-virtual {p0}, Landroid/widget/SeekBar;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    .line 201
    sget v2, Lcom/hozon/R$drawable;->bg_slider_popu:I

    const/4 v3, 0x0

    invoke-virtual {v0, v2, v3}, Landroid/content/res/Resources;->getDrawable(ILandroid/content/res/Resources$Theme;)Landroid/graphics/drawable/Drawable;

    move-result-object v2

    .line 202
    sget v4, Lcom/hozon/R$dimen;->dp_37:I

    invoke-virtual {v0, v4}, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I

    move-result v4

    sget v5, Lcom/hozon/R$dimen;->dp_32:I

    invoke-virtual {v0, v5}, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I

    move-result v5

    sget-object v6, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v4, v5, v6}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v4

    iput-object v4, p0, Lcom/hozon/widget/HorizontalSeekBar;->mSliderPop:Landroid/graphics/Bitmap;

    .line 203
    new-instance v4, Landroid/graphics/Canvas;

    iget-object v5, p0, Lcom/hozon/widget/HorizontalSeekBar;->mSliderPop:Landroid/graphics/Bitmap;

    invoke-direct {v4, v5}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 204
    sget v5, Lcom/hozon/R$dimen;->dp_37:I

    invoke-virtual {v0, v5}, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I

    move-result v5

    sget v6, Lcom/hozon/R$dimen;->dp_32:I

    invoke-virtual {v0, v6}, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I

    move-result v6

    invoke-virtual {v2, v1, v1, v5, v6}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    .line 205
    invoke-virtual {v2, v4}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    .line 206
    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    .line 207
    invoke-virtual {p0}, Landroid/widget/SeekBar;->getProgressDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object p1

    if-nez p1, :cond_9

    .line 208
    sget p1, Lcom/hozon/R$drawable;->bg_seek_bar_horizontal:I

    invoke-static {v0, p1, v3}, Landroidx/core/content/res/ResourcesCompat;->getDrawable(Landroid/content/res/Resources;ILandroid/content/res/Resources$Theme;)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/hozon/widget/HorizontalSeekBar;->setProgressDrawable(Landroid/graphics/drawable/Drawable;)V

    :cond_9
    return-void
.end method

.method private onSeekBarPress()V
    .locals 2

    const/4 v0, 0x1

    .line 541
    iput-boolean v0, p0, Lcom/hozon/widget/HorizontalSeekBar;->isTouched:Z

    const-string v0, "HorizontalSeekBar--"

    const-string v1, "onSeekBarPress"

    .line 542
    invoke-static {v0, v1}, Lcom/hozon/utils/FLog;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 543
    iget v1, p0, Lcom/hozon/widget/HorizontalSeekBar;->mShowProgressMode:I

    if-nez v1, :cond_0

    const-string v1, "onSeekBarPress--mShowProgressMode"

    .line 544
    invoke-static {v0, v1}, Lcom/hozon/utils/FLog;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 545
    iget-object v0, p0, Lcom/hozon/widget/HorizontalSeekBar;->mHandler:Landroid/os/Handler;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    .line 546
    iget-object v0, p0, Lcom/hozon/widget/HorizontalSeekBar;->mHandler:Landroid/os/Handler;

    const/16 v1, 0x3e9

    invoke-virtual {v0, v1}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    :cond_0
    const/4 v0, 0x0

    .line 548
    invoke-virtual {p0, v0}, Landroid/widget/SeekBar;->playSoundEffect(I)V

    return-void
.end method

.method private onSeekBarUnPress()V
    .locals 2

    const/4 v0, 0x0

    .line 555
    iput-boolean v0, p0, Lcom/hozon/widget/HorizontalSeekBar;->isTouched:Z

    const-string v0, "HorizontalSeekBar--"

    const-string v1, "onSeekBarUnPress"

    .line 556
    invoke-static {v0, v1}, Lcom/hozon/utils/FLog;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 557
    iget v0, p0, Lcom/hozon/widget/HorizontalSeekBar;->mShowProgressMode:I

    if-nez v0, :cond_0

    .line 558
    iget-object v0, p0, Lcom/hozon/widget/HorizontalSeekBar;->mHandler:Landroid/os/Handler;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    .line 559
    iget-object v0, p0, Lcom/hozon/widget/HorizontalSeekBar;->mHandler:Landroid/os/Handler;

    const/16 v1, 0x3ea

    invoke-virtual {v0, v1}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    :cond_0
    return-void
.end method

.method private refreshResource()V
    .locals 4

    .line 232
    iget v0, p0, Lcom/hozon/widget/HorizontalSeekBar;->mShowProgressMode:I

    if-eqz v0, :cond_1

    const/4 v1, 0x3

    if-ne v0, v1, :cond_0

    .line 234
    invoke-virtual {p0}, Landroid/widget/SeekBar;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v1, Lcom/hozon/R$color;->black_common:I

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getColor(I)I

    move-result v0

    iput v0, p0, Lcom/hozon/widget/HorizontalSeekBar;->mTextColor:I

    goto :goto_0

    .line 236
    :cond_0
    invoke-virtual {p0}, Landroid/widget/SeekBar;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v1, Lcom/hozon/R$color;->color_seek_bar_icon:I

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getColor(I)I

    move-result v0

    iput v0, p0, Lcom/hozon/widget/HorizontalSeekBar;->mTextColor:I

    goto :goto_0

    .line 239
    :cond_1
    invoke-virtual {p0}, Landroid/widget/SeekBar;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v1, Lcom/hozon/R$color;->neutral_color_fill_fill6:I

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getColor(I)I

    move-result v0

    iput v0, p0, Lcom/hozon/widget/HorizontalSeekBar;->mTextColor:I

    .line 241
    :goto_0
    iget-object v0, p0, Lcom/hozon/widget/HorizontalSeekBar;->mPaint:Landroid/graphics/Paint;

    iget v1, p0, Lcom/hozon/widget/HorizontalSeekBar;->mTextColor:I

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 242
    iget-object v0, p0, Lcom/hozon/widget/HorizontalSeekBar;->mPopPaint:Landroid/graphics/Paint;

    new-instance v1, Landroid/graphics/PorterDuffColorFilter;

    invoke-virtual {p0}, Landroid/widget/SeekBar;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    sget v3, Lcom/hozon/R$color;->neutral_color_fill_fill2:I

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getColor(I)I

    move-result v2

    sget-object v3, Landroid/graphics/PorterDuff$Mode;->SRC_IN:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {v1, v2, v3}, Landroid/graphics/PorterDuffColorFilter;-><init>(ILandroid/graphics/PorterDuff$Mode;)V

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    .line 243
    iget-object v0, p0, Lcom/hozon/widget/HorizontalSeekBar;->mContext:Landroid/content/Context;

    invoke-static {v0}, Lcom/hozon/utils/ScreenUtils;->isPlatformProduct(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-virtual {p0}, Landroid/widget/SeekBar;->getTag()Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 244
    iget-object v0, p0, Lcom/hozon/widget/HorizontalSeekBar;->mTitlePaint:Landroid/graphics/Paint;

    invoke-virtual {p0}, Landroid/widget/SeekBar;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sget v2, Lcom/hozon/R$color;->brand_color_on_brand_on_slider:I

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getColor(I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 245
    iget-object v0, p0, Lcom/hozon/widget/HorizontalSeekBar;->mOuterTextPaint:Landroid/graphics/Paint;

    invoke-virtual {p0}, Landroid/widget/SeekBar;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sget v2, Lcom/hozon/R$color;->brand_color_on_brand_on_slider:I

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getColor(I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 246
    iget-object v0, p0, Lcom/hozon/widget/HorizontalSeekBar;->mPaintIcon:Landroid/graphics/Paint;

    new-instance v1, Landroid/graphics/PorterDuffColorFilter;

    invoke-virtual {p0}, Landroid/widget/SeekBar;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    sget v3, Lcom/hozon/R$color;->brand_color_on_brand_on_slider:I

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getColor(I)I

    move-result v2

    sget-object v3, Landroid/graphics/PorterDuff$Mode;->SRC_IN:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {v1, v2, v3}, Landroid/graphics/PorterDuffColorFilter;-><init>(ILandroid/graphics/PorterDuff$Mode;)V

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    .line 247
    iget-object v0, p0, Lcom/hozon/widget/HorizontalSeekBar;->mOuterIconPaint:Landroid/graphics/Paint;

    new-instance v1, Landroid/graphics/PorterDuffColorFilter;

    invoke-virtual {p0}, Landroid/widget/SeekBar;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    sget v3, Lcom/hozon/R$color;->brand_color_on_brand_on_slider:I

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getColor(I)I

    move-result v2

    sget-object v3, Landroid/graphics/PorterDuff$Mode;->SRC_IN:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {v1, v2, v3}, Landroid/graphics/PorterDuffColorFilter;-><init>(ILandroid/graphics/PorterDuff$Mode;)V

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    .line 249
    :cond_2
    invoke-virtual {p0}, Landroid/widget/SeekBar;->getProgressDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_4

    .line 250
    invoke-virtual {p0}, Landroid/widget/SeekBar;->getTag()Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_3

    .line 251
    invoke-virtual {p0}, Landroid/widget/SeekBar;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v2, Lcom/hozon/R$drawable;->bg_seek_bar:I

    invoke-static {v0, v2, v1}, Landroidx/core/content/res/ResourcesCompat;->getDrawable(Landroid/content/res/Resources;ILandroid/content/res/Resources$Theme;)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/hozon/widget/HorizontalSeekBar;->setProgressDrawable(Landroid/graphics/drawable/Drawable;)V

    goto :goto_1

    .line 253
    :cond_3
    invoke-virtual {p0}, Landroid/widget/SeekBar;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v2, Lcom/hozon/R$drawable;->bg_seek_bar_horizontal:I

    invoke-static {v0, v2, v1}, Landroidx/core/content/res/ResourcesCompat;->getDrawable(Landroid/content/res/Resources;ILandroid/content/res/Resources$Theme;)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/hozon/widget/HorizontalSeekBar;->setProgressDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 256
    :cond_4
    :goto_1
    invoke-virtual {p0}, Landroid/widget/SeekBar;->getThumb()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    if-eqz v0, :cond_5

    .line 257
    invoke-virtual {p0}, Landroid/widget/SeekBar;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v2, Lcom/hozon/R$drawable;->ic_seekbar_thumb_platform:I

    invoke-static {v0, v2, v1}, Landroidx/core/content/res/ResourcesCompat;->getDrawable(Landroid/content/res/Resources;ILandroid/content/res/Resources$Theme;)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-virtual {p0, v0}, Landroid/widget/SeekBar;->setThumb(Landroid/graphics/drawable/Drawable;)V

    .line 258
    invoke-virtual {p0}, Landroid/widget/SeekBar;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v1, Lcom/hozon/R$dimen;->seekbar_thumb_offset:I

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I

    move-result v0

    invoke-virtual {p0, v0}, Landroid/widget/SeekBar;->setThumbOffset(I)V

    .line 260
    :cond_5
    invoke-virtual {p0}, Landroid/widget/SeekBar;->getProgress()I

    move-result v0

    add-int/lit8 v0, v0, 0x1

    invoke-virtual {p0, v0}, Landroid/widget/SeekBar;->setProgress(I)V

    .line 261
    invoke-virtual {p0}, Landroid/widget/SeekBar;->getProgress()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    invoke-virtual {p0, v0}, Landroid/widget/SeekBar;->setProgress(I)V

    .line 262
    invoke-virtual {p0}, Landroid/widget/SeekBar;->invalidate()V

    return-void
.end method

.method private refreshTextLeft()V
    .locals 4

    .line 521
    iget v0, p0, Lcom/hozon/widget/HorizontalSeekBar;->mShowProgressMode:I

    if-eqz v0, :cond_0

    const/4 v1, 0x2

    if-ne v0, v1, :cond_3

    .line 522
    :cond_0
    invoke-virtual {p0}, Landroid/widget/SeekBar;->getPaddingLeft()I

    move-result v0

    int-to-float v0, v0

    invoke-virtual {p0}, Landroid/widget/SeekBar;->getProgress()I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {p0}, Landroid/widget/SeekBar;->getMeasuredWidth()I

    move-result v2

    invoke-virtual {p0}, Landroid/widget/SeekBar;->getPaddingLeft()I

    move-result v3

    sub-int/2addr v2, v3

    invoke-virtual {p0}, Landroid/widget/SeekBar;->getPaddingRight()I

    move-result v3

    sub-int/2addr v2, v3

    int-to-float v2, v2

    mul-float/2addr v1, v2

    const/high16 v2, 0x42c80000    # 100.0f

    div-float/2addr v1, v2

    add-float/2addr v0, v1

    iput v0, p0, Lcom/hozon/widget/HorizontalSeekBar;->progressTextLeft:F

    .line 523
    invoke-virtual {p0}, Landroid/widget/SeekBar;->getMax()I

    move-result v0

    if-eqz v0, :cond_1

    .line 524
    invoke-virtual {p0}, Landroid/widget/SeekBar;->getPaddingLeft()I

    move-result v0

    int-to-float v0, v0

    invoke-virtual {p0}, Landroid/widget/SeekBar;->getMeasuredWidth()I

    move-result v1

    invoke-virtual {p0}, Landroid/widget/SeekBar;->getPaddingLeft()I

    move-result v2

    sub-int/2addr v1, v2

    invoke-virtual {p0}, Landroid/widget/SeekBar;->getPaddingRight()I

    move-result v2

    sub-int/2addr v1, v2

    invoke-virtual {p0}, Landroid/widget/SeekBar;->getProgress()I

    move-result v2

    invoke-virtual {p0}, Landroid/widget/SeekBar;->getMin()I

    move-result v3

    sub-int/2addr v2, v3

    mul-int/2addr v1, v2

    invoke-virtual {p0}, Landroid/widget/SeekBar;->getMax()I

    move-result v2

    invoke-virtual {p0}, Landroid/widget/SeekBar;->getMin()I

    move-result v3

    sub-int/2addr v2, v3

    div-int/2addr v1, v2

    int-to-float v1, v1

    add-float/2addr v0, v1

    iput v0, p0, Lcom/hozon/widget/HorizontalSeekBar;->progressTextLeft:F

    .line 526
    :cond_1
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "get progress : "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Landroid/widget/SeekBar;->getProgress()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", progress text : "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lcom/hozon/widget/HorizontalSeekBar;->getProgressText()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/hozon/utils/FLog;->i(Ljava/lang/String;)V

    .line 527
    invoke-virtual {p0}, Landroid/widget/SeekBar;->getMeasuredWidth()I

    move-result v0

    invoke-virtual {p0}, Landroid/widget/SeekBar;->getPaddingRight()I

    move-result v1

    sub-int/2addr v0, v1

    int-to-float v0, v0

    iget-object v1, p0, Lcom/hozon/widget/HorizontalSeekBar;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {p0}, Lcom/hozon/widget/HorizontalSeekBar;->getProgressText()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v1

    sub-float/2addr v0, v1

    .line 528
    iget v1, p0, Lcom/hozon/widget/HorizontalSeekBar;->progressTextLeft:F

    iget-object v2, p0, Lcom/hozon/widget/HorizontalSeekBar;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {p0}, Lcom/hozon/widget/HorizontalSeekBar;->getProgressText()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v2

    sub-float/2addr v1, v2

    iput v1, p0, Lcom/hozon/widget/HorizontalSeekBar;->progressTextLeft:F

    cmpl-float v2, v1, v0

    if-ltz v2, :cond_2

    .line 530
    iput v0, p0, Lcom/hozon/widget/HorizontalSeekBar;->progressTextLeft:F

    goto :goto_0

    .line 531
    :cond_2
    invoke-virtual {p0}, Landroid/widget/SeekBar;->getPaddingLeft()I

    move-result v0

    int-to-float v0, v0

    cmpg-float v0, v1, v0

    if-gez v0, :cond_3

    .line 532
    invoke-virtual {p0}, Landroid/widget/SeekBar;->getPaddingLeft()I

    move-result v0

    int-to-float v0, v0

    iput v0, p0, Lcom/hozon/widget/HorizontalSeekBar;->progressTextLeft:F

    :cond_3
    :goto_0
    return-void
.end method

.method private updatePaint(FFZ)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "progressPercent",
            "displayLeftPosition",
            "isText"
        }
    .end annotation

    .line 432
    iget-object v0, p0, Lcom/hozon/widget/HorizontalSeekBar;->mContext:Landroid/content/Context;

    invoke-static {v0}, Lcom/hozon/utils/ScreenUtils;->isPlatformProduct(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Landroid/widget/SeekBar;->getTag()Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_0

    return-void

    .line 435
    :cond_0
    invoke-virtual {p0}, Landroid/widget/SeekBar;->getWidth()I

    move-result v0

    int-to-float v0, v0

    mul-float/2addr p1, v0

    cmpg-float p1, p1, p2

    if-gtz p1, :cond_2

    if-eqz p3, :cond_1

    .line 437
    iget-object p1, p0, Lcom/hozon/widget/HorizontalSeekBar;->mTitlePaint:Landroid/graphics/Paint;

    new-instance p2, Landroid/graphics/PorterDuffColorFilter;

    invoke-virtual {p0}, Landroid/widget/SeekBar;->getResources()Landroid/content/res/Resources;

    move-result-object p3

    sget v0, Lcom/hozon/R$color;->neutral_color_text_text5:I

    invoke-virtual {p3, v0}, Landroid/content/res/Resources;->getColor(I)I

    move-result p3

    sget-object v0, Landroid/graphics/PorterDuff$Mode;->SCREEN:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {p2, p3, v0}, Landroid/graphics/PorterDuffColorFilter;-><init>(ILandroid/graphics/PorterDuff$Mode;)V

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    .line 438
    iget-object p1, p0, Lcom/hozon/widget/HorizontalSeekBar;->mOuterTextPaint:Landroid/graphics/Paint;

    new-instance p2, Landroid/graphics/PorterDuffColorFilter;

    invoke-virtual {p0}, Landroid/widget/SeekBar;->getResources()Landroid/content/res/Resources;

    move-result-object p3

    sget v0, Lcom/hozon/R$color;->color_seek_bar_icon:I

    invoke-virtual {p3, v0}, Landroid/content/res/Resources;->getColor(I)I

    move-result p3

    sget-object v0, Landroid/graphics/PorterDuff$Mode;->SCREEN:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {p2, p3, v0}, Landroid/graphics/PorterDuffColorFilter;-><init>(ILandroid/graphics/PorterDuff$Mode;)V

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    goto/16 :goto_0

    .line 440
    :cond_1
    iget-object p1, p0, Lcom/hozon/widget/HorizontalSeekBar;->mPaintIcon:Landroid/graphics/Paint;

    new-instance p2, Landroid/graphics/PorterDuffColorFilter;

    invoke-virtual {p0}, Landroid/widget/SeekBar;->getResources()Landroid/content/res/Resources;

    move-result-object p3

    sget v0, Lcom/hozon/R$color;->neutral_color_fill_fill6:I

    invoke-virtual {p3, v0}, Landroid/content/res/Resources;->getColor(I)I

    move-result p3

    sget-object v0, Landroid/graphics/PorterDuff$Mode;->SRC_IN:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {p2, p3, v0}, Landroid/graphics/PorterDuffColorFilter;-><init>(ILandroid/graphics/PorterDuff$Mode;)V

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    .line 441
    iget-object p1, p0, Lcom/hozon/widget/HorizontalSeekBar;->mOuterIconPaint:Landroid/graphics/Paint;

    new-instance p2, Landroid/graphics/PorterDuffColorFilter;

    invoke-virtual {p0}, Landroid/widget/SeekBar;->getResources()Landroid/content/res/Resources;

    move-result-object p3

    sget v0, Lcom/hozon/R$color;->color_seek_bar_icon:I

    invoke-virtual {p3, v0}, Landroid/content/res/Resources;->getColor(I)I

    move-result p3

    sget-object v0, Landroid/graphics/PorterDuff$Mode;->SRC_IN:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {p2, p3, v0}, Landroid/graphics/PorterDuffColorFilter;-><init>(ILandroid/graphics/PorterDuff$Mode;)V

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    goto :goto_0

    :cond_2
    if-eqz p3, :cond_3

    .line 445
    iget-object p1, p0, Lcom/hozon/widget/HorizontalSeekBar;->mTitlePaint:Landroid/graphics/Paint;

    new-instance p2, Landroid/graphics/PorterDuffColorFilter;

    invoke-virtual {p0}, Landroid/widget/SeekBar;->getResources()Landroid/content/res/Resources;

    move-result-object p3

    sget v0, Lcom/hozon/R$color;->color_seek_bar_icon:I

    invoke-virtual {p3, v0}, Landroid/content/res/Resources;->getColor(I)I

    move-result p3

    sget-object v0, Landroid/graphics/PorterDuff$Mode;->SCREEN:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {p2, p3, v0}, Landroid/graphics/PorterDuffColorFilter;-><init>(ILandroid/graphics/PorterDuff$Mode;)V

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    .line 446
    iget-object p1, p0, Lcom/hozon/widget/HorizontalSeekBar;->mOuterTextPaint:Landroid/graphics/Paint;

    new-instance p2, Landroid/graphics/PorterDuffColorFilter;

    invoke-virtual {p0}, Landroid/widget/SeekBar;->getResources()Landroid/content/res/Resources;

    move-result-object p3

    sget v0, Lcom/hozon/R$color;->neutral_color_text_text5:I

    invoke-virtual {p3, v0}, Landroid/content/res/Resources;->getColor(I)I

    move-result p3

    sget-object v0, Landroid/graphics/PorterDuff$Mode;->SCREEN:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {p2, p3, v0}, Landroid/graphics/PorterDuffColorFilter;-><init>(ILandroid/graphics/PorterDuff$Mode;)V

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    goto :goto_0

    .line 448
    :cond_3
    iget-object p1, p0, Lcom/hozon/widget/HorizontalSeekBar;->mPaintIcon:Landroid/graphics/Paint;

    new-instance p2, Landroid/graphics/PorterDuffColorFilter;

    invoke-virtual {p0}, Landroid/widget/SeekBar;->getResources()Landroid/content/res/Resources;

    move-result-object p3

    sget v0, Lcom/hozon/R$color;->color_seek_bar_icon:I

    invoke-virtual {p3, v0}, Landroid/content/res/Resources;->getColor(I)I

    move-result p3

    sget-object v0, Landroid/graphics/PorterDuff$Mode;->SRC_IN:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {p2, p3, v0}, Landroid/graphics/PorterDuffColorFilter;-><init>(ILandroid/graphics/PorterDuff$Mode;)V

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    .line 449
    iget-object p1, p0, Lcom/hozon/widget/HorizontalSeekBar;->mOuterIconPaint:Landroid/graphics/Paint;

    new-instance p2, Landroid/graphics/PorterDuffColorFilter;

    invoke-virtual {p0}, Landroid/widget/SeekBar;->getResources()Landroid/content/res/Resources;

    move-result-object p3

    sget v0, Lcom/hozon/R$color;->neutral_color_fill_fill6:I

    invoke-virtual {p3, v0}, Landroid/content/res/Resources;->getColor(I)I

    move-result p3

    sget-object v0, Landroid/graphics/PorterDuff$Mode;->SRC_IN:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {p2, p3, v0}, Landroid/graphics/PorterDuffColorFilter;-><init>(ILandroid/graphics/PorterDuff$Mode;)V

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    :goto_0
    return-void
.end method


# virtual methods
.method public dispatchTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "event"
        }
    .end annotation

    .line 214
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    if-eqz v0, :cond_0

    const/4 v1, 0x2

    if-eq v0, v1, :cond_0

    goto :goto_0

    .line 217
    :cond_0
    invoke-virtual {p0}, Landroid/widget/SeekBar;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    const/4 v1, 0x1

    invoke-interface {v0, v1}, Landroid/view/ViewParent;->requestDisallowInterceptTouchEvent(Z)V

    .line 222
    :goto_0
    invoke-super {p0, p1}, Landroid/widget/SeekBar;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1
.end method

.method public getProgressText()Ljava/lang/String;
    .locals 3

    .line 738
    invoke-virtual {p0}, Landroid/widget/SeekBar;->getProgress()I

    move-result v0

    .line 740
    iget-boolean v1, p0, Lcom/hozon/widget/HorizontalSeekBar;->isShowRealProgress:Z

    if-nez v1, :cond_2

    .line 741
    iget v1, p0, Lcom/hozon/widget/HorizontalSeekBar;->mMinProgress:I

    if-ge v0, v1, :cond_0

    move v0, v1

    .line 744
    :cond_0
    invoke-virtual {p0}, Landroid/widget/SeekBar;->getMax()I

    move-result v1

    if-eqz v1, :cond_1

    .line 745
    invoke-virtual {p0}, Landroid/widget/SeekBar;->getMax()I

    move-result v1

    invoke-virtual {p0}, Landroid/widget/SeekBar;->getMin()I

    move-result v2

    if-eq v1, v2, :cond_1

    mul-int/lit8 v0, v0, 0x64

    .line 746
    invoke-virtual {p0}, Landroid/widget/SeekBar;->getMax()I

    move-result v1

    iget v2, p0, Lcom/hozon/widget/HorizontalSeekBar;->mMin:I

    sub-int/2addr v1, v2

    div-int/2addr v0, v1

    add-int/2addr v0, v2

    .line 748
    :cond_1
    invoke-virtual {p0}, Landroid/widget/SeekBar;->getProgress()I

    move-result v1

    if-lez v1, :cond_2

    if-nez v0, :cond_2

    const/4 v0, 0x1

    .line 752
    :cond_2
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/hozon/widget/HorizontalSeekBar;->mProgressUnit:Ljava/lang/String;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public isTouched()Z
    .locals 1

    .line 564
    iget-boolean v0, p0, Lcom/hozon/widget/HorizontalSeekBar;->isTouched:Z

    return v0
.end method

.method protected onConfigurationChanged(Landroid/content/res/Configuration;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "newConfig"
        }
    .end annotation

    .line 227
    invoke-super {p0, p1}, Landroid/widget/SeekBar;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    .line 228
    invoke-direct {p0}, Lcom/hozon/widget/HorizontalSeekBar;->refreshResource()V

    return-void
.end method

.method protected declared-synchronized onDraw(Landroid/graphics/Canvas;)V
    .locals 12
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "DrawAllocation"
        }
    .end annotation

    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "canvas"
        }
    .end annotation

    monitor-enter p0

    .line 387
    :try_start_0
    new-instance v0, Landroid/graphics/PaintFlagsDrawFilter;

    const/4 v1, 0x3

    const/4 v2, 0x0

    invoke-direct {v0, v2, v1}, Landroid/graphics/PaintFlagsDrawFilter;-><init>(II)V

    invoke-virtual {p1, v0}, Landroid/graphics/Canvas;->setDrawFilter(Landroid/graphics/DrawFilter;)V

    .line 388
    invoke-super {p0, p1}, Landroid/widget/SeekBar;->onDraw(Landroid/graphics/Canvas;)V

    .line 389
    iget-object v0, p0, Lcom/hozon/widget/HorizontalSeekBar;->mIconBitmap:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_0

    .line 390
    invoke-direct {p0, p1}, Lcom/hozon/widget/HorizontalSeekBar;->drawIcon(Landroid/graphics/Canvas;)V

    .line 392
    :cond_0
    iget-object v0, p0, Lcom/hozon/widget/HorizontalSeekBar;->mTitlePaint:Landroid/graphics/Paint;

    invoke-virtual {v0}, Landroid/graphics/Paint;->getFontMetrics()Landroid/graphics/Paint$FontMetrics;

    move-result-object v0

    const/high16 v1, 0x40000000    # 2.0f

    if-eqz v0, :cond_1

    .line 395
    iget v3, v0, Landroid/graphics/Paint$FontMetrics;->descent:F

    iget v4, v0, Landroid/graphics/Paint$FontMetrics;->ascent:F

    sub-float/2addr v3, v4

    div-float/2addr v3, v1

    iget v0, v0, Landroid/graphics/Paint$FontMetrics;->descent:F

    sub-float/2addr v3, v0

    goto :goto_0

    .line 397
    :cond_1
    iget-object v0, p0, Lcom/hozon/widget/HorizontalSeekBar;->mTitlePaint:Landroid/graphics/Paint;

    invoke-virtual {v0}, Landroid/graphics/Paint;->getTextSize()F

    move-result v0

    const/high16 v3, 0x40400000    # 3.0f

    div-float v3, v0, v3

    .line 399
    :goto_0
    invoke-virtual {p0}, Landroid/widget/SeekBar;->getPaddingTop()I

    move-result v0

    int-to-float v0, v0

    invoke-virtual {p0}, Landroid/widget/SeekBar;->getProgressDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v4

    invoke-virtual {v4}, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I

    move-result v4

    int-to-float v4, v4

    div-float/2addr v4, v1

    add-float/2addr v0, v4

    add-float/2addr v0, v3

    .line 400
    invoke-virtual {p0}, Landroid/widget/SeekBar;->getProgress()I

    move-result v1

    invoke-virtual {p0}, Landroid/widget/SeekBar;->getMin()I

    move-result v3

    sub-int/2addr v1, v3

    int-to-float v1, v1

    const/high16 v3, 0x3f800000    # 1.0f

    mul-float/2addr v1, v3

    invoke-virtual {p0}, Landroid/widget/SeekBar;->getMax()I

    move-result v3

    invoke-virtual {p0}, Landroid/widget/SeekBar;->getMin()I

    move-result v4

    sub-int/2addr v3, v4

    int-to-float v3, v3

    div-float/2addr v1, v3

    .line 401
    iget v3, p0, Lcom/hozon/widget/HorizontalSeekBar;->mTextLeftDefault:F

    const/4 v4, 0x1

    invoke-direct {p0, v1, v3, v4}, Lcom/hozon/widget/HorizontalSeekBar;->updatePaint(FFZ)V

    .line 402
    iget-object v3, p0, Lcom/hozon/widget/HorizontalSeekBar;->mProgressEndTitle:Ljava/lang/String;

    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_2

    .line 403
    iget-object v6, p0, Lcom/hozon/widget/HorizontalSeekBar;->mProgressEndTitle:Ljava/lang/String;

    invoke-virtual {p0}, Landroid/widget/SeekBar;->getMeasuredWidth()I

    move-result v1

    iget v2, p0, Lcom/hozon/widget/HorizontalSeekBar;->titlePadding:I

    sub-int/2addr v1, v2

    int-to-float v1, v1

    iget-object v2, p0, Lcom/hozon/widget/HorizontalSeekBar;->mTitlePaint:Landroid/graphics/Paint;

    iget-object v3, p0, Lcom/hozon/widget/HorizontalSeekBar;->mProgressEndTitle:Ljava/lang/String;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v2

    sub-float v7, v1, v2

    iget-object v9, p0, Lcom/hozon/widget/HorizontalSeekBar;->mTitlePaint:Landroid/graphics/Paint;

    move-object v4, p0

    move-object v5, p1

    move v8, v0

    invoke-direct/range {v4 .. v9}, Lcom/hozon/widget/HorizontalSeekBar;->drawDisplayText(Landroid/graphics/Canvas;Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 404
    iget-object v1, p0, Lcom/hozon/widget/HorizontalSeekBar;->mProgressTitle:Ljava/lang/String;

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_4

    .line 405
    iget-object v6, p0, Lcom/hozon/widget/HorizontalSeekBar;->mProgressTitle:Ljava/lang/String;

    iget v1, p0, Lcom/hozon/widget/HorizontalSeekBar;->titlePadding:I

    int-to-float v7, v1

    iget-object v9, p0, Lcom/hozon/widget/HorizontalSeekBar;->mTitlePaint:Landroid/graphics/Paint;

    move-object v4, p0

    move-object v5, p1

    move v8, v0

    invoke-direct/range {v4 .. v9}, Lcom/hozon/widget/HorizontalSeekBar;->drawDisplayText(Landroid/graphics/Canvas;Ljava/lang/String;FFLandroid/graphics/Paint;)V

    goto/16 :goto_1

    .line 407
    :cond_2
    iget-object v3, p0, Lcom/hozon/widget/HorizontalSeekBar;->mProgressTitle:Ljava/lang/String;

    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_4

    .line 408
    new-instance v3, Landroid/graphics/Rect;

    invoke-direct {v3}, Landroid/graphics/Rect;-><init>()V

    .line 409
    iget-object v4, p0, Lcom/hozon/widget/HorizontalSeekBar;->mTitlePaint:Landroid/graphics/Paint;

    iget-object v5, p0, Lcom/hozon/widget/HorizontalSeekBar;->mProgressTitle:Ljava/lang/String;

    iget-object v6, p0, Lcom/hozon/widget/HorizontalSeekBar;->mProgressTitle:Ljava/lang/String;

    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v6

    invoke-virtual {v4, v5, v2, v6, v3}, Landroid/graphics/Paint;->getTextBounds(Ljava/lang/String;IILandroid/graphics/Rect;)V

    .line 410
    invoke-virtual {p0}, Landroid/widget/SeekBar;->getWidth()I

    move-result v2

    int-to-float v2, v2

    mul-float/2addr v2, v1

    iget v4, p0, Lcom/hozon/widget/HorizontalSeekBar;->mTextLeftDefault:F

    cmpg-float v2, v2, v4

    if-gtz v2, :cond_3

    .line 411
    iget-object v6, p0, Lcom/hozon/widget/HorizontalSeekBar;->mProgressTitle:Ljava/lang/String;

    iget v7, p0, Lcom/hozon/widget/HorizontalSeekBar;->mTextLeftDefault:F

    iget-object v9, p0, Lcom/hozon/widget/HorizontalSeekBar;->mTitlePaint:Landroid/graphics/Paint;

    move-object v4, p0

    move-object v5, p1

    move v8, v0

    invoke-direct/range {v4 .. v9}, Lcom/hozon/widget/HorizontalSeekBar;->drawDisplayText(Landroid/graphics/Canvas;Ljava/lang/String;FFLandroid/graphics/Paint;)V

    goto :goto_1

    .line 413
    :cond_3
    iget-object v6, p0, Lcom/hozon/widget/HorizontalSeekBar;->mTitlePaint:Landroid/graphics/Paint;

    iget v2, p0, Lcom/hozon/widget/HorizontalSeekBar;->mTextLeftDefault:F

    float-to-int v7, v2

    invoke-virtual {p0}, Landroid/widget/SeekBar;->getWidth()I

    move-result v2

    int-to-float v2, v2

    mul-float/2addr v2, v1

    float-to-int v2, v2

    add-int/lit8 v8, v2, 0x2

    iget v2, p0, Lcom/hozon/widget/HorizontalSeekBar;->mTextLeftDefault:F

    float-to-int v10, v2

    iget-object v11, p0, Lcom/hozon/widget/HorizontalSeekBar;->mProgressTitle:Ljava/lang/String;

    move-object v4, p0

    move-object v5, p1

    move v9, v0

    invoke-direct/range {v4 .. v11}, Lcom/hozon/widget/HorizontalSeekBar;->drawDisplayText(Landroid/graphics/Canvas;Landroid/graphics/Paint;IIFILjava/lang/String;)V

    .line 415
    iget-object v6, p0, Lcom/hozon/widget/HorizontalSeekBar;->mOuterTextPaint:Landroid/graphics/Paint;

    invoke-virtual {p0}, Landroid/widget/SeekBar;->getWidth()I

    move-result v2

    int-to-float v2, v2

    mul-float/2addr v1, v2

    float-to-int v1, v1

    add-int/lit8 v7, v1, 0x2

    iget v1, p0, Lcom/hozon/widget/HorizontalSeekBar;->mTextLeftDefault:F

    iget v2, v3, Landroid/graphics/Rect;->right:I

    iget v3, v3, Landroid/graphics/Rect;->left:I

    sub-int/2addr v2, v3

    int-to-float v2, v2

    add-float/2addr v1, v2

    float-to-int v1, v1

    add-int/lit8 v8, v1, 0x2

    iget v1, p0, Lcom/hozon/widget/HorizontalSeekBar;->mTextLeftDefault:F

    float-to-int v10, v1

    iget-object v11, p0, Lcom/hozon/widget/HorizontalSeekBar;->mProgressTitle:Ljava/lang/String;

    move-object v4, p0

    move-object v5, p1

    move v9, v0

    invoke-direct/range {v4 .. v11}, Lcom/hozon/widget/HorizontalSeekBar;->drawDisplayText(Landroid/graphics/Canvas;Landroid/graphics/Paint;IIFILjava/lang/String;)V

    .line 419
    :cond_4
    :goto_1
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    move-result v0

    .line 420
    invoke-virtual {p0}, Landroid/widget/SeekBar;->getPaddingLeft()I

    move-result v1

    invoke-virtual {p0}, Landroid/widget/SeekBar;->getThumbOffset()I

    move-result v2

    sub-int/2addr v1, v2

    int-to-float v1, v1

    invoke-virtual {p0}, Landroid/widget/SeekBar;->getPaddingTop()I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {p1, v1, v2}, Landroid/graphics/Canvas;->translate(FF)V

    .line 421
    invoke-virtual {p0}, Landroid/widget/SeekBar;->getThumb()Landroid/graphics/drawable/Drawable;

    move-result-object v1

    if-eqz v1, :cond_5

    .line 422
    invoke-virtual {p0}, Landroid/widget/SeekBar;->getThumb()Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {v1, p1}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    .line 424
    :cond_5
    invoke-virtual {p1, v0}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 425
    iget-boolean v1, p0, Lcom/hozon/widget/HorizontalSeekBar;->isShowProgress:Z

    if-eqz v1, :cond_6

    .line 426
    invoke-direct {p0, p1}, Lcom/hozon/widget/HorizontalSeekBar;->drawProgressText(Landroid/graphics/Canvas;)V

    .line 428
    :cond_6
    invoke-virtual {p1, v0}, Landroid/graphics/Canvas;->restoreToCount(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 429
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method protected declared-synchronized onMeasure(II)V
    .locals 3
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

    monitor-enter p0

    .line 673
    :try_start_0
    iget v0, p0, Lcom/hozon/widget/HorizontalSeekBar;->mShowProgressMode:I

    if-nez v0, :cond_0

    .line 674
    iget-object v0, p0, Lcom/hozon/widget/HorizontalSeekBar;->mSliderPop:Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v0

    invoke-virtual {p0}, Landroid/widget/SeekBar;->getProgressDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {v1}, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I

    move-result v1

    add-int/2addr v0, v1

    .line 675
    invoke-static {v0, p2}, Ljava/lang/Math;->max(II)I

    move-result p2

    invoke-super {p0, p1, p2}, Landroid/widget/SeekBar;->onMeasure(II)V

    goto :goto_0

    .line 677
    :cond_0
    invoke-virtual {p0}, Landroid/widget/SeekBar;->getProgressDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object p2

    invoke-virtual {p2}, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I

    move-result p2

    invoke-virtual {p0}, Landroid/widget/SeekBar;->getMeasuredHeight()I

    move-result v0

    invoke-static {p2, v0}, Ljava/lang/Math;->max(II)I

    move-result p2

    invoke-super {p0, p1, p2}, Landroid/widget/SeekBar;->onMeasure(II)V

    .line 680
    :goto_0
    iget p1, p0, Lcom/hozon/widget/HorizontalSeekBar;->mShowProgressMode:I

    if-nez p1, :cond_1

    .line 681
    iget-object p1, p0, Lcom/hozon/widget/HorizontalSeekBar;->mSliderPop:Landroid/graphics/Bitmap;

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result p1

    invoke-virtual {p0}, Landroid/widget/SeekBar;->getProgressDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object p2

    invoke-virtual {p2}, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I

    move-result p2

    add-int/2addr p1, p2

    .line 682
    invoke-virtual {p0}, Landroid/widget/SeekBar;->getMeasuredHeight()I

    move-result p2

    if-le p1, p2, :cond_2

    .line 683
    invoke-virtual {p0}, Landroid/widget/SeekBar;->getMeasuredWidth()I

    move-result p2

    invoke-virtual {p0, p2, p1}, Landroid/widget/SeekBar;->setMeasuredDimension(II)V

    goto :goto_1

    .line 686
    :cond_1
    invoke-virtual {p0}, Landroid/widget/SeekBar;->getProgressDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object p1

    invoke-virtual {p1}, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I

    move-result p1

    invoke-virtual {p0}, Landroid/widget/SeekBar;->getMeasuredHeight()I

    move-result p2

    if-le p1, p2, :cond_2

    .line 687
    invoke-virtual {p0}, Landroid/widget/SeekBar;->getMeasuredWidth()I

    move-result p1

    invoke-virtual {p0}, Landroid/widget/SeekBar;->getProgressDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object p2

    invoke-virtual {p2}, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I

    move-result p2

    invoke-virtual {p0, p1, p2}, Landroid/widget/SeekBar;->setMeasuredDimension(II)V

    .line 690
    :cond_2
    :goto_1
    iget-boolean p1, p0, Lcom/hozon/widget/HorizontalSeekBar;->isSettPaddingTop:Z

    const/4 p2, 0x0

    if-nez p1, :cond_4

    .line 691
    iget p1, p0, Lcom/hozon/widget/HorizontalSeekBar;->mShowProgressMode:I

    if-nez p1, :cond_3

    .line 692
    invoke-virtual {p0}, Landroid/widget/SeekBar;->getMeasuredHeight()I

    move-result p1

    invoke-virtual {p0}, Landroid/widget/SeekBar;->getProgressDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I

    move-result v0

    sub-int/2addr p1, v0

    invoke-virtual {p0}, Landroid/widget/SeekBar;->getPaddingTop()I

    move-result v0

    sub-int/2addr p1, v0

    invoke-virtual {p0}, Landroid/widget/SeekBar;->getPaddingBottom()I

    move-result v0

    sub-int/2addr p1, v0

    goto :goto_2

    :cond_3
    move p1, p2

    .line 694
    :goto_2
    invoke-virtual {p0}, Landroid/widget/SeekBar;->getPaddingTop()I

    move-result v0

    add-int/2addr v0, p1

    invoke-virtual {p0}, Landroid/widget/SeekBar;->getPaddingRight()I

    move-result v1

    invoke-virtual {p0}, Landroid/widget/SeekBar;->getPaddingBottom()I

    move-result v2

    invoke-virtual {p0, p2, v0, v1, v2}, Landroid/widget/SeekBar;->setPadding(IIII)V

    const/4 v0, 0x1

    .line 695
    iput-boolean v0, p0, Lcom/hozon/widget/HorizontalSeekBar;->isSettPaddingTop:Z

    goto :goto_3

    .line 697
    :cond_4
    invoke-virtual {p0}, Landroid/widget/SeekBar;->getPaddingTop()I

    move-result p1

    .line 699
    :goto_3
    iget-boolean v0, p0, Lcom/hozon/widget/HorizontalSeekBar;->isTouched:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v0, :cond_5

    .line 700
    monitor-exit p0

    return-void

    .line 702
    :cond_5
    :try_start_1
    iget v0, p0, Lcom/hozon/widget/HorizontalSeekBar;->mShowProgressMode:I

    const/high16 v1, 0x40400000    # 3.0f

    if-nez v0, :cond_7

    .line 704
    invoke-virtual {p0}, Landroid/widget/SeekBar;->getThumb()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    if-eqz v0, :cond_6

    .line 705
    invoke-virtual {p0}, Landroid/widget/SeekBar;->getThumb()Landroid/graphics/drawable/Drawable;

    move-result-object p2

    invoke-virtual {p2}, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I

    move-result p2

    div-int/lit8 p2, p2, 0x2

    invoke-virtual {p0}, Landroid/widget/SeekBar;->getProgressDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I

    move-result v0

    div-int/lit8 v0, v0, 0x2

    sub-int/2addr p2, v0

    .line 707
    :cond_6
    invoke-virtual {p0}, Landroid/widget/SeekBar;->getProgressDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I

    move-result v0

    div-int/lit8 v0, v0, 0x2

    add-int/2addr p1, v0

    int-to-float p1, p1

    iget-object v0, p0, Lcom/hozon/widget/HorizontalSeekBar;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {v0}, Landroid/graphics/Paint;->getTextSize()F

    move-result v0

    div-float/2addr v0, v1

    add-float/2addr p1, v0

    int-to-float p2, p2

    add-float/2addr p1, p2

    float-to-int p1, p1

    iput p1, p0, Lcom/hozon/widget/HorizontalSeekBar;->mTextLowest:I

    int-to-float p1, p1

    iput p1, p0, Lcom/hozon/widget/HorizontalSeekBar;->progressTextTop:F

    .line 708
    invoke-virtual {p0}, Landroid/widget/SeekBar;->getMeasuredHeight()I

    move-result p1

    div-int/lit8 p1, p1, 0x4

    int-to-float p1, p1

    iget-object p2, p0, Lcom/hozon/widget/HorizontalSeekBar;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {p2}, Landroid/graphics/Paint;->getTextSize()F

    move-result p2

    const/high16 v0, 0x40000000    # 2.0f

    div-float/2addr p2, v0

    add-float/2addr p1, p2

    float-to-int p1, p1

    iput p1, p0, Lcom/hozon/widget/HorizontalSeekBar;->mTextTallest:I

    .line 709
    invoke-virtual {p0}, Landroid/widget/SeekBar;->getMeasuredHeight()I

    move-result p1

    div-int/lit8 p1, p1, 0x2

    int-to-float p1, p1

    iget-object p2, p0, Lcom/hozon/widget/HorizontalSeekBar;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {p2}, Landroid/graphics/Paint;->getTextSize()F

    move-result p2

    div-float/2addr p2, v1

    add-float/2addr p1, p2

    float-to-int p1, p1

    iput p1, p0, Lcom/hozon/widget/HorizontalSeekBar;->mTextMiddle:I

    goto :goto_4

    .line 711
    :cond_7
    invoke-virtual {p0}, Landroid/widget/SeekBar;->getMeasuredHeight()I

    move-result p1

    div-int/lit8 p1, p1, 0x2

    int-to-float p1, p1

    iget-object p2, p0, Lcom/hozon/widget/HorizontalSeekBar;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {p2}, Landroid/graphics/Paint;->getTextSize()F

    move-result p2

    div-float/2addr p2, v1

    add-float/2addr p1, p2

    float-to-int p1, p1

    iput p1, p0, Lcom/hozon/widget/HorizontalSeekBar;->mTextTallest:I

    iput p1, p0, Lcom/hozon/widget/HorizontalSeekBar;->mTextLowest:I

    iput p1, p0, Lcom/hozon/widget/HorizontalSeekBar;->mTextMiddle:I

    int-to-float p1, p1

    iput p1, p0, Lcom/hozon/widget/HorizontalSeekBar;->progressTextTop:F

    .line 713
    :goto_4
    iget p1, p0, Lcom/hozon/widget/HorizontalSeekBar;->mIconWidth:I

    iget p2, p0, Lcom/hozon/widget/HorizontalSeekBar;->mDrawablePaddingLeft:I

    add-int/2addr p1, p2

    iget p2, p0, Lcom/hozon/widget/HorizontalSeekBar;->mIconPaddingText:I

    add-int/2addr p1, p2

    invoke-virtual {p0}, Landroid/widget/SeekBar;->getPaddingLeft()I

    move-result p2

    add-int/2addr p1, p2

    int-to-float p1, p1

    iput p1, p0, Lcom/hozon/widget/HorizontalSeekBar;->mTextLeftDefault:F

    iput p1, p0, Lcom/hozon/widget/HorizontalSeekBar;->progressTextLeft:F

    .line 714
    iget-object p1, p0, Lcom/hozon/widget/HorizontalSeekBar;->mIconBitmap:Landroid/graphics/Bitmap;

    if-nez p1, :cond_8

    .line 715
    iget p1, p0, Lcom/hozon/widget/HorizontalSeekBar;->mDrawablePaddingLeft:I

    invoke-virtual {p0}, Landroid/widget/SeekBar;->getPaddingLeft()I

    move-result p2

    add-int/2addr p1, p2

    int-to-float p1, p1

    iput p1, p0, Lcom/hozon/widget/HorizontalSeekBar;->progressTextLeft:F
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 717
    :cond_8
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 6
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "event"
        }
    .end annotation

    .line 482
    invoke-virtual {p0}, Landroid/widget/SeekBar;->isEnabled()Z

    move-result v0

    const/4 v1, 0x0

    const-string v2, "HorizontalSeekBar--"

    if-nez v0, :cond_0

    .line 483
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "disable ignore touch "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v2, p1}, Lcom/hozon/utils/FLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    return v1

    .line 486
    :cond_0
    iget-boolean v0, p0, Lcom/hozon/widget/HorizontalSeekBar;->mSeekbarEnabled:Z

    const/4 v3, 0x1

    if-nez v0, :cond_2

    .line 487
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result p1

    if-nez p1, :cond_1

    iget-object p1, p0, Lcom/hozon/widget/HorizontalSeekBar;->mDisableTouchCallback:Lcom/hozon/widget/HorizontalSeekBar$DisableTouchCallback;

    if-eqz p1, :cond_1

    const-string p1, "seekbar is disable, onDisableTouch()"

    .line 488
    invoke-static {v2, p1}, Lcom/hozon/utils/FLog;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 489
    iget-object p1, p0, Lcom/hozon/widget/HorizontalSeekBar;->mDisableTouchCallback:Lcom/hozon/widget/HorizontalSeekBar$DisableTouchCallback;

    invoke-interface {p1}, Lcom/hozon/widget/HorizontalSeekBar$DisableTouchCallback;->onDisableTouch()V

    :cond_1
    return v3

    .line 493
    :cond_2
    iget v0, p0, Lcom/hozon/widget/HorizontalSeekBar;->mShowProgressMode:I

    const/4 v4, 0x3

    if-nez v0, :cond_3

    .line 494
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    if-eq v0, v4, :cond_3

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    if-eq v0, v3, :cond_3

    .line 495
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v0

    invoke-virtual {p0}, Landroid/widget/SeekBar;->getPaddingTop()I

    move-result v5

    int-to-float v5, v5

    cmpg-float v0, v0, v5

    if-gez v0, :cond_3

    .line 496
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "ignore touch "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v2, p1}, Lcom/hozon/utils/FLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    return v1

    .line 501
    :cond_3
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    if-eqz v0, :cond_6

    if-eq v0, v3, :cond_5

    const/4 v1, 0x2

    if-eq v0, v1, :cond_4

    if-eq v0, v4, :cond_5

    goto :goto_0

    .line 512
    :cond_4
    invoke-direct {p0}, Lcom/hozon/widget/HorizontalSeekBar;->refreshTextLeft()V

    goto :goto_0

    .line 508
    :cond_5
    invoke-direct {p0}, Lcom/hozon/widget/HorizontalSeekBar;->refreshTextLeft()V

    .line 509
    invoke-direct {p0}, Lcom/hozon/widget/HorizontalSeekBar;->onSeekBarUnPress()V

    goto :goto_0

    .line 503
    :cond_6
    invoke-direct {p0}, Lcom/hozon/widget/HorizontalSeekBar;->refreshTextLeft()V

    .line 504
    invoke-direct {p0}, Lcom/hozon/widget/HorizontalSeekBar;->onSeekBarPress()V

    .line 517
    :goto_0
    invoke-super {p0, p1}, Landroid/widget/SeekBar;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1
.end method

.method public refreshPopuColor()V
    .locals 4

    .line 343
    iget-object v0, p0, Lcom/hozon/widget/HorizontalSeekBar;->mPopPaint:Landroid/graphics/Paint;

    if-eqz v0, :cond_0

    .line 344
    new-instance v1, Landroid/graphics/PorterDuffColorFilter;

    invoke-virtual {p0}, Landroid/widget/SeekBar;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    sget v3, Lcom/hozon/R$color;->neutral_color_fill_fill2:I

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getColor(I)I

    move-result v2

    sget-object v3, Landroid/graphics/PorterDuff$Mode;->SRC_IN:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {v1, v2, v3}, Landroid/graphics/PorterDuffColorFilter;-><init>(ILandroid/graphics/PorterDuff$Mode;)V

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    .line 346
    :cond_0
    invoke-virtual {p0}, Landroid/widget/SeekBar;->postInvalidate()V

    return-void
.end method

.method public setIconDrawable(I)V
    .locals 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "res"
        }
    .end annotation

    .line 659
    invoke-virtual {p0}, Landroid/widget/SeekBar;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, p1, v1}, Landroid/content/res/Resources;->getDrawable(ILandroid/content/res/Resources$Theme;)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    .line 660
    instance-of v1, v0, Landroid/graphics/drawable/VectorDrawable;

    if-eqz v1, :cond_0

    .line 661
    iget p1, p0, Lcom/hozon/widget/HorizontalSeekBar;->mIconWidth:I

    iget v1, p0, Lcom/hozon/widget/HorizontalSeekBar;->mIconHeight:I

    sget-object v2, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {p1, v1, v2}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object p1

    iput-object p1, p0, Lcom/hozon/widget/HorizontalSeekBar;->mIconBitmap:Landroid/graphics/Bitmap;

    .line 662
    new-instance p1, Landroid/graphics/Canvas;

    iget-object v1, p0, Lcom/hozon/widget/HorizontalSeekBar;->mIconBitmap:Landroid/graphics/Bitmap;

    invoke-direct {p1, v1}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 663
    iget v1, p0, Lcom/hozon/widget/HorizontalSeekBar;->mIconWidth:I

    iget v2, p0, Lcom/hozon/widget/HorizontalSeekBar;->mIconHeight:I

    const/4 v3, 0x0

    invoke-virtual {v0, v3, v3, v1, v2}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    .line 664
    invoke-virtual {v0, p1}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    goto :goto_0

    .line 666
    :cond_0
    invoke-virtual {p0}, Landroid/widget/SeekBar;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-static {v0, p1}, Landroid/graphics/BitmapFactory;->decodeResource(Landroid/content/res/Resources;I)Landroid/graphics/Bitmap;

    move-result-object p1

    iget v0, p0, Lcom/hozon/widget/HorizontalSeekBar;->mIconWidth:I

    iget v1, p0, Lcom/hozon/widget/HorizontalSeekBar;->mIconHeight:I

    const/4 v2, 0x1

    invoke-static {p1, v0, v1, v2}, Landroid/graphics/Bitmap;->createScaledBitmap(Landroid/graphics/Bitmap;IIZ)Landroid/graphics/Bitmap;

    move-result-object p1

    iput-object p1, p0, Lcom/hozon/widget/HorizontalSeekBar;->mIconBitmap:Landroid/graphics/Bitmap;

    .line 668
    :goto_0
    invoke-virtual {p0}, Landroid/widget/SeekBar;->invalidate()V

    return-void
.end method

.method public setMaxProgressText(Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "maxProgressText"
        }
    .end annotation

    .line 335
    iput-object p1, p0, Lcom/hozon/widget/HorizontalSeekBar;->mMaxProgressText:Ljava/lang/String;

    .line 336
    invoke-virtual {p0}, Landroid/widget/SeekBar;->postInvalidate()V

    return-void
.end method

.method public setMinProgress(I)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "minProgress"
        }
    .end annotation

    .line 477
    iput p1, p0, Lcom/hozon/widget/HorizontalSeekBar;->mMinProgress:I

    return-void
.end method

.method public setMinProgressText(Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "minProgressText"
        }
    .end annotation

    .line 327
    iput-object p1, p0, Lcom/hozon/widget/HorizontalSeekBar;->mMinProgressText:Ljava/lang/String;

    .line 328
    invoke-virtual {p0}, Landroid/widget/SeekBar;->postInvalidate()V

    return-void
.end method

.method public setProgressDrawable(Landroid/graphics/drawable/Drawable;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "d"
        }
    .end annotation

    const/4 v0, 0x0

    .line 730
    iput-boolean v0, p0, Lcom/hozon/widget/HorizontalSeekBar;->isSettPaddingTop:Z

    .line 731
    invoke-super {p0, p1}, Landroid/widget/SeekBar;->setProgressDrawable(Landroid/graphics/drawable/Drawable;)V

    return-void
.end method

.method public setProgressEndTitle(Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "progressTitle"
        }
    .end annotation

    .line 295
    iput-object p1, p0, Lcom/hozon/widget/HorizontalSeekBar;->mProgressEndTitle:Ljava/lang/String;

    .line 296
    invoke-virtual {p0}, Landroid/widget/SeekBar;->postInvalidate()V

    return-void
.end method

.method public setProgressTextSize(F)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "size"
        }
    .end annotation

    .line 277
    iget-object v0, p0, Lcom/hozon/widget/HorizontalSeekBar;->mPaint:Landroid/graphics/Paint;

    if-eqz v0, :cond_0

    .line 278
    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 279
    invoke-virtual {p0}, Landroid/widget/SeekBar;->invalidate()V

    :cond_0
    return-void
.end method

.method public setProgressTitle(Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "progressTitle"
        }
    .end annotation

    .line 287
    iput-object p1, p0, Lcom/hozon/widget/HorizontalSeekBar;->mProgressTitle:Ljava/lang/String;

    .line 288
    invoke-virtual {p0}, Landroid/widget/SeekBar;->postInvalidate()V

    return-void
.end method

.method public setProgressUnit(Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "progressUnit"
        }
    .end annotation

    .line 725
    iput-object p1, p0, Lcom/hozon/widget/HorizontalSeekBar;->mProgressUnit:Ljava/lang/String;

    return-void
.end method

.method public setSeekBarEnabled(ZLcom/hozon/widget/HorizontalSeekBar$DisableTouchCallback;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "enabled",
            "disableTouchCallback"
        }
    .end annotation

    .line 361
    iput-boolean p1, p0, Lcom/hozon/widget/HorizontalSeekBar;->mSeekbarEnabled:Z

    .line 362
    iput-object p2, p0, Lcom/hozon/widget/HorizontalSeekBar;->mDisableTouchCallback:Lcom/hozon/widget/HorizontalSeekBar$DisableTouchCallback;

    .line 363
    invoke-virtual {p0}, Landroid/widget/SeekBar;->postInvalidate()V

    return-void
.end method

.method public setSelfRefresh(Z)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "selfRefresh"
        }
    .end annotation

    .line 353
    iput-boolean p1, p0, Lcom/hozon/widget/HorizontalSeekBar;->isSelfRefresh:Z

    return-void
.end method

.method public setShowProgress(Z)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "showProgress"
        }
    .end annotation

    .line 467
    iput-boolean p1, p0, Lcom/hozon/widget/HorizontalSeekBar;->isShowProgress:Z

    .line 468
    invoke-virtual {p0}, Landroid/widget/SeekBar;->invalidate()V

    return-void
.end method

.method public setShowRealProgress(Z)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "showRealProgress"
        }
    .end annotation

    .line 760
    iput-boolean p1, p0, Lcom/hozon/widget/HorizontalSeekBar;->isShowRealProgress:Z

    return-void
.end method

.method public setTextColor(I)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "textColor"
        }
    .end annotation

    .line 269
    iput p1, p0, Lcom/hozon/widget/HorizontalSeekBar;->mTextColor:I

    .line 270
    iget-object v0, p0, Lcom/hozon/widget/HorizontalSeekBar;->mPaint:Landroid/graphics/Paint;

    if-eqz v0, :cond_0

    .line 271
    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setColor(I)V

    .line 273
    :cond_0
    invoke-virtual {p0}, Landroid/widget/SeekBar;->postInvalidate()V

    return-void
.end method

.method public setTitlePadding(I)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "titlePadding"
        }
    .end annotation

    .line 303
    iput p1, p0, Lcom/hozon/widget/HorizontalSeekBar;->titlePadding:I

    .line 304
    invoke-virtual {p0}, Landroid/widget/SeekBar;->invalidate()V

    return-void
.end method

.method public setTitleTextColor(I)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "color"
        }
    .end annotation

    .line 319
    iget-object v0, p0, Lcom/hozon/widget/HorizontalSeekBar;->mTitlePaint:Landroid/graphics/Paint;

    invoke-virtual {p0}, Landroid/widget/SeekBar;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1, p1}, Landroid/content/res/Resources;->getColor(I)I

    move-result p1

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setColor(I)V

    .line 320
    invoke-virtual {p0}, Landroid/widget/SeekBar;->invalidate()V

    return-void
.end method

.method public setTitleTextSize(I)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "size"
        }
    .end annotation

    .line 311
    iget-object v0, p0, Lcom/hozon/widget/HorizontalSeekBar;->mTitlePaint:Landroid/graphics/Paint;

    invoke-virtual {p0}, Landroid/widget/SeekBar;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1, p1}, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I

    move-result p1

    int-to-float p1, p1

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 312
    invoke-virtual {p0}, Landroid/widget/SeekBar;->invalidate()V

    return-void
.end method
