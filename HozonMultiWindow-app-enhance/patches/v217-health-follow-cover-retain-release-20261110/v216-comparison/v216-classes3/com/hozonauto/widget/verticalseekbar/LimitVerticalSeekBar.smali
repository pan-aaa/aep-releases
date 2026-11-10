.class public Lcom/hozonauto/widget/verticalseekbar/LimitVerticalSeekBar;
.super Landroid/widget/SeekBar;
.source "LimitVerticalSeekBar.java"


# instance fields
.field private RotateValue:I

.field private TAG:Ljava/lang/String;

.field private final clipPath:Landroid/graphics/Path;

.field private final cornerRadius:F

.field private limit:Z

.field private mIsMinZero:Z

.field private mOnSeekBarChangeListener1:Landroid/widget/SeekBar$OnSeekBarChangeListener;

.field private mScaledTouchSlop:I

.field private mTouchDownX:F

.field private mTouchDownY:F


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

    .line 69
    invoke-direct {p0, p1}, Landroid/widget/SeekBar;-><init>(Landroid/content/Context;)V

    const/4 p1, 0x0

    .line 21
    iput-boolean p1, p0, Lcom/hozonauto/widget/verticalseekbar/LimitVerticalSeekBar;->limit:Z

    const/4 p1, 0x1

    .line 32
    iput-boolean p1, p0, Lcom/hozonauto/widget/verticalseekbar/LimitVerticalSeekBar;->mIsMinZero:Z

    const/4 p1, 0x3

    .line 53
    iput p1, p0, Lcom/hozonauto/widget/verticalseekbar/LimitVerticalSeekBar;->mScaledTouchSlop:I

    const/16 p1, -0x5a

    .line 54
    iput p1, p0, Lcom/hozonauto/widget/verticalseekbar/LimitVerticalSeekBar;->RotateValue:I

    .line 55
    const-class p1, Lcom/hozonauto/widget/verticalseekbar/LimitVerticalSeekBar;

    invoke-virtual {p1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/hozonauto/widget/verticalseekbar/LimitVerticalSeekBar;->TAG:Ljava/lang/String;

    .line 57
    new-instance p1, Landroid/graphics/Path;

    invoke-direct {p1}, Landroid/graphics/Path;-><init>()V

    iput-object p1, p0, Lcom/hozonauto/widget/verticalseekbar/LimitVerticalSeekBar;->clipPath:Landroid/graphics/Path;

    .line 58
    invoke-virtual {p0}, Landroid/widget/SeekBar;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    sget v0, Lcom/hozon/R$dimen;->px_3:I

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getDimension(I)F

    move-result p1

    iput p1, p0, Lcom/hozonauto/widget/verticalseekbar/LimitVerticalSeekBar;->cornerRadius:F

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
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

    .line 65
    invoke-direct {p0, p1, p2}, Landroid/widget/SeekBar;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/4 p1, 0x0

    .line 21
    iput-boolean p1, p0, Lcom/hozonauto/widget/verticalseekbar/LimitVerticalSeekBar;->limit:Z

    const/4 p1, 0x1

    .line 32
    iput-boolean p1, p0, Lcom/hozonauto/widget/verticalseekbar/LimitVerticalSeekBar;->mIsMinZero:Z

    const/4 p1, 0x3

    .line 53
    iput p1, p0, Lcom/hozonauto/widget/verticalseekbar/LimitVerticalSeekBar;->mScaledTouchSlop:I

    const/16 p1, -0x5a

    .line 54
    iput p1, p0, Lcom/hozonauto/widget/verticalseekbar/LimitVerticalSeekBar;->RotateValue:I

    .line 55
    const-class p1, Lcom/hozonauto/widget/verticalseekbar/LimitVerticalSeekBar;

    invoke-virtual {p1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/hozonauto/widget/verticalseekbar/LimitVerticalSeekBar;->TAG:Ljava/lang/String;

    .line 57
    new-instance p1, Landroid/graphics/Path;

    invoke-direct {p1}, Landroid/graphics/Path;-><init>()V

    iput-object p1, p0, Lcom/hozonauto/widget/verticalseekbar/LimitVerticalSeekBar;->clipPath:Landroid/graphics/Path;

    .line 58
    invoke-virtual {p0}, Landroid/widget/SeekBar;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    sget p2, Lcom/hozon/R$dimen;->px_3:I

    invoke-virtual {p1, p2}, Landroid/content/res/Resources;->getDimension(I)F

    move-result p1

    iput p1, p0, Lcom/hozonauto/widget/verticalseekbar/LimitVerticalSeekBar;->cornerRadius:F

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .registers 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "context",
            "attrs",
            "defStyle"
        }
    .end annotation

    .line 61
    invoke-direct {p0, p1, p2, p3}, Landroid/widget/SeekBar;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const/4 p1, 0x0

    .line 21
    iput-boolean p1, p0, Lcom/hozonauto/widget/verticalseekbar/LimitVerticalSeekBar;->limit:Z

    const/4 p1, 0x1

    .line 32
    iput-boolean p1, p0, Lcom/hozonauto/widget/verticalseekbar/LimitVerticalSeekBar;->mIsMinZero:Z

    const/4 p1, 0x3

    .line 53
    iput p1, p0, Lcom/hozonauto/widget/verticalseekbar/LimitVerticalSeekBar;->mScaledTouchSlop:I

    const/16 p1, -0x5a

    .line 54
    iput p1, p0, Lcom/hozonauto/widget/verticalseekbar/LimitVerticalSeekBar;->RotateValue:I

    .line 55
    const-class p1, Lcom/hozonauto/widget/verticalseekbar/LimitVerticalSeekBar;

    invoke-virtual {p1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/hozonauto/widget/verticalseekbar/LimitVerticalSeekBar;->TAG:Ljava/lang/String;

    .line 57
    new-instance p1, Landroid/graphics/Path;

    invoke-direct {p1}, Landroid/graphics/Path;-><init>()V

    iput-object p1, p0, Lcom/hozonauto/widget/verticalseekbar/LimitVerticalSeekBar;->clipPath:Landroid/graphics/Path;

    .line 58
    invoke-virtual {p0}, Landroid/widget/SeekBar;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    sget p2, Lcom/hozon/R$dimen;->px_3:I

    invoke-virtual {p1, p2}, Landroid/content/res/Resources;->getDimension(I)F

    move-result p1

    iput p1, p0, Lcom/hozonauto/widget/verticalseekbar/LimitVerticalSeekBar;->cornerRadius:F

    return-void
.end method

.method private attemptClaimDrag()V
    .registers 3

    .line 209
    invoke-virtual {p0}, Landroid/widget/SeekBar;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    if-eqz v0, :cond_a

    const/4 v1, 0x1

    .line 211
    invoke-interface {v0, v1}, Landroid/view/ViewParent;->requestDisallowInterceptTouchEvent(Z)V

    :cond_a
    return-void
.end method

.method private drawThumb(Landroid/graphics/Canvas;)V
    .registers 5
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "canvas"
        }
    .end annotation

    .line 100
    iget v0, p0, Lcom/hozonauto/widget/verticalseekbar/LimitVerticalSeekBar;->RotateValue:I

    const/4 v1, 0x0

    const/16 v2, -0x5a

    if-ne v0, v2, :cond_16

    const/high16 v0, -0x3d4c0000    # -90.0f

    .line 102
    invoke-virtual {p1, v0}, Landroid/graphics/Canvas;->rotate(F)V

    .line 103
    invoke-virtual {p0}, Landroid/widget/SeekBar;->getHeight()I

    move-result v0

    neg-int v0, v0

    int-to-float v0, v0

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->translate(FF)V

    goto :goto_28

    :cond_16
    const/16 v2, 0x5a

    if-ne v0, v2, :cond_28

    const/high16 v0, 0x42b40000    # 90.0f

    .line 106
    invoke-virtual {p1, v0}, Landroid/graphics/Canvas;->rotate(F)V

    .line 107
    invoke-virtual {p0}, Landroid/widget/SeekBar;->getWidth()I

    move-result v0

    neg-int v0, v0

    int-to-float v0, v0

    invoke-virtual {p1, v1, v0}, Landroid/graphics/Canvas;->translate(FF)V

    .line 109
    :cond_28
    :goto_28
    invoke-virtual {p0}, Landroid/widget/SeekBar;->getWidth()I

    move-result p1

    invoke-virtual {p0}, Landroid/widget/SeekBar;->getHeight()I

    move-result v0

    const/4 v1, 0x0

    invoke-virtual {p0, p1, v0, v1, v1}, Lcom/hozonauto/widget/verticalseekbar/LimitVerticalSeekBar;->onSizeChanged(IIII)V

    return-void
.end method

.method private trackTouchEvent(Landroid/view/MotionEvent;)V
    .registers 8
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "event"
        }
    .end annotation

    .line 161
    invoke-virtual {p0}, Landroid/widget/SeekBar;->getHeight()I

    move-result v0

    .line 162
    invoke-virtual {p0}, Landroid/widget/SeekBar;->getPaddingTop()I

    move-result v1

    .line 163
    invoke-virtual {p0}, Landroid/widget/SeekBar;->getPaddingBottom()I

    move-result v2

    sub-int v3, v0, v1

    sub-int/2addr v3, v2

    .line 166
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    float-to-int p1, p1

    .line 168
    invoke-virtual {p0}, Landroid/widget/SeekBar;->getMin()I

    move-result v4

    int-to-float v4, v4

    sub-int/2addr v0, v2

    const/high16 v2, 0x3f800000    # 1.0f

    const/4 v5, 0x0

    if-le p1, v0, :cond_21

    move p1, v5

    goto :goto_30

    :cond_21
    if-ge p1, v1, :cond_25

    move p1, v2

    goto :goto_30

    :cond_25
    sub-int p1, v3, p1

    add-int/2addr p1, v1

    int-to-float p1, p1

    int-to-float v0, v3

    div-float/2addr p1, v0

    .line 176
    invoke-virtual {p0}, Landroid/widget/SeekBar;->getMin()I

    move-result v0

    int-to-float v4, v0

    .line 179
    :goto_30
    invoke-virtual {p0}, Landroid/widget/SeekBar;->getMax()I

    move-result v0

    int-to-float v0, v0

    mul-float/2addr p1, v0

    add-float/2addr v4, p1

    .line 181
    iget p1, p0, Lcom/hozonauto/widget/verticalseekbar/LimitVerticalSeekBar;->RotateValue:I

    const/16 v1, 0x5a

    if-ne p1, v1, :cond_3f

    sub-float v4, v0, v4

    :cond_3f
    float-to-double v0, v4

    .line 185
    :try_start_40
    invoke-static {v0, v1}, Ljava/math/BigDecimal;->valueOf(D)Ljava/math/BigDecimal;

    move-result-object p1

    const/4 v0, 0x0

    const/4 v1, 0x4

    invoke-virtual {p1, v0, v1}, Ljava/math/BigDecimal;->setScale(II)Ljava/math/BigDecimal;

    move-result-object p1

    .line 186
    invoke-virtual {p1}, Ljava/math/BigDecimal;->floatValue()F

    move-result v4
    :try_end_4e
    .catch Ljava/lang/NumberFormatException; {:try_start_40 .. :try_end_4e} :catch_4f

    goto :goto_6a

    :catch_4f
    move-exception p1

    .line 188
    iget-object v0, p0, Lcom/hozonauto/widget/verticalseekbar/LimitVerticalSeekBar;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "trackTouchEvent: "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/NumberFormatException;->getCause()Ljava/lang/Throwable;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/hozonauto/widget/utils/ULog;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 190
    :goto_6a
    iget-boolean p1, p0, Lcom/hozonauto/widget/verticalseekbar/LimitVerticalSeekBar;->mIsMinZero:Z

    const/4 v0, 0x1

    if-nez p1, :cond_7d

    cmpl-float p1, v4, v5

    if-nez p1, :cond_7a

    .line 191
    invoke-virtual {p0}, Landroid/widget/SeekBar;->getProgress()I

    move-result v1

    if-ne v1, v0, :cond_7a

    return-void

    :cond_7a
    if-nez p1, :cond_7d

    goto :goto_7e

    :cond_7d
    move v2, v4

    .line 199
    :goto_7e
    iget-boolean p1, p0, Lcom/hozonauto/widget/verticalseekbar/LimitVerticalSeekBar;->limit:Z

    if-eqz p1, :cond_89

    const/high16 p1, 0x40a00000    # 5.0f

    cmpg-float p1, v2, p1

    if-gez p1, :cond_89

    return-void

    :cond_89
    float-to-int p1, v2

    .line 202
    invoke-virtual {p0, p1}, Lcom/hozonauto/widget/verticalseekbar/LimitVerticalSeekBar;->setProgress(I)V

    .line 203
    iget-object v1, p0, Lcom/hozonauto/widget/verticalseekbar/LimitVerticalSeekBar;->mOnSeekBarChangeListener1:Landroid/widget/SeekBar$OnSeekBarChangeListener;

    if-eqz v1, :cond_94

    .line 204
    invoke-interface {v1, p0, p1, v0}, Landroid/widget/SeekBar$OnSeekBarChangeListener;->onProgressChanged(Landroid/widget/SeekBar;IZ)V

    :cond_94
    return-void
.end method


# virtual methods
.method public getmTouchDownX()F
    .registers 2

    .line 45
    iget v0, p0, Lcom/hozonauto/widget/verticalseekbar/LimitVerticalSeekBar;->mTouchDownX:F

    return v0
.end method

.method public getmTouchDownY()F
    .registers 2

    .line 35
    iget v0, p0, Lcom/hozonauto/widget/verticalseekbar/LimitVerticalSeekBar;->mTouchDownY:F

    return v0
.end method

.method protected declared-synchronized onDraw(Landroid/graphics/Canvas;)V
    .registers 11
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "canvas"
        }
    .end annotation

    monitor-enter p0

    .line 85
    :try_start_1
    invoke-virtual {p0}, Landroid/widget/SeekBar;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/hozon/utils/ScreenUtils;->isPortProduct(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_39

    .line 86
    iget-object v0, p0, Lcom/hozonauto/widget/verticalseekbar/LimitVerticalSeekBar;->clipPath:Landroid/graphics/Path;

    invoke-virtual {v0}, Landroid/graphics/Path;->reset()V

    .line 87
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    .line 88
    iget-object v1, p0, Lcom/hozonauto/widget/verticalseekbar/LimitVerticalSeekBar;->clipPath:Landroid/graphics/Path;

    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-virtual {p0}, Landroid/widget/SeekBar;->getWidth()I

    move-result v0

    int-to-float v4, v0

    invoke-virtual {p0}, Landroid/widget/SeekBar;->getHeight()I

    move-result v0

    int-to-float v5, v0

    iget v6, p0, Lcom/hozonauto/widget/verticalseekbar/LimitVerticalSeekBar;->cornerRadius:F

    iget v7, p0, Lcom/hozonauto/widget/verticalseekbar/LimitVerticalSeekBar;->cornerRadius:F

    sget-object v8, Landroid/graphics/Path$Direction;->CCW:Landroid/graphics/Path$Direction;

    invoke-virtual/range {v1 .. v8}, Landroid/graphics/Path;->addRoundRect(FFFFFFLandroid/graphics/Path$Direction;)V

    .line 89
    iget-object v0, p0, Lcom/hozonauto/widget/verticalseekbar/LimitVerticalSeekBar;->clipPath:Landroid/graphics/Path;

    invoke-virtual {p1, v0}, Landroid/graphics/Canvas;->clipPath(Landroid/graphics/Path;)Z

    .line 90
    invoke-direct {p0, p1}, Lcom/hozonauto/widget/verticalseekbar/LimitVerticalSeekBar;->drawThumb(Landroid/graphics/Canvas;)V

    .line 91
    invoke-super {p0, p1}, Landroid/widget/SeekBar;->onDraw(Landroid/graphics/Canvas;)V

    .line 92
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    goto :goto_3f

    .line 94
    :cond_39
    invoke-direct {p0, p1}, Lcom/hozonauto/widget/verticalseekbar/LimitVerticalSeekBar;->drawThumb(Landroid/graphics/Canvas;)V

    .line 95
    invoke-super {p0, p1}, Landroid/widget/SeekBar;->onDraw(Landroid/graphics/Canvas;)V
    :try_end_3f
    .catchall {:try_start_1 .. :try_end_3f} :catchall_41

    .line 97
    :goto_3f
    monitor-exit p0

    return-void

    :catchall_41
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method protected declared-synchronized onMeasure(II)V
    .registers 3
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

    .line 79
    :try_start_1
    invoke-super {p0, p2, p1}, Landroid/widget/SeekBar;->onMeasure(II)V

    .line 80
    invoke-virtual {p0}, Landroid/widget/SeekBar;->getMeasuredHeight()I

    move-result p1

    invoke-virtual {p0}, Landroid/widget/SeekBar;->getMeasuredWidth()I

    move-result p2

    invoke-virtual {p0, p1, p2}, Landroid/widget/SeekBar;->setMeasuredDimension(II)V
    :try_end_f
    .catchall {:try_start_1 .. :try_end_f} :catchall_11

    .line 81
    monitor-exit p0

    return-void

    :catchall_11
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method protected onSizeChanged(IIII)V
    .registers 5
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

    .line 74
    invoke-super {p0, p2, p1, p4, p3}, Landroid/widget/SeekBar;->onSizeChanged(IIII)V

    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .registers 8
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "event"
        }
    .end annotation

    .line 114
    iget-object v0, p0, Lcom/hozonauto/widget/verticalseekbar/LimitVerticalSeekBar;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, " onTouchEvent: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/hozonauto/widget/utils/ULog;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 115
    invoke-virtual {p0}, Landroid/widget/SeekBar;->isEnabled()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_22

    return v1

    .line 119
    :cond_22
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    const/4 v2, 0x1

    if-eqz v0, :cond_74

    if-eq v0, v2, :cond_6c

    const/4 v3, 0x2

    if-eq v0, v3, :cond_30

    goto/16 :goto_d0

    .line 136
    :cond_30
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v0

    .line 137
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v3

    .line 138
    iget v4, p0, Lcom/hozonauto/widget/verticalseekbar/LimitVerticalSeekBar;->mTouchDownX:F

    sub-float/2addr v3, v4

    invoke-static {v3}, Ljava/lang/Math;->abs(F)F

    move-result v3

    const/high16 v4, 0x42480000    # 50.0f

    cmpl-float v3, v3, v4

    if-lez v3, :cond_46

    return v1

    .line 142
    :cond_46
    iget v3, p0, Lcom/hozonauto/widget/verticalseekbar/LimitVerticalSeekBar;->mTouchDownY:F

    sub-float/2addr v0, v3

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    iget v3, p0, Lcom/hozonauto/widget/verticalseekbar/LimitVerticalSeekBar;->mScaledTouchSlop:I

    int-to-float v3, v3

    cmpl-float v0, v0, v3

    if-lez v0, :cond_60

    .line 143
    invoke-virtual {p0, v2}, Landroid/widget/SeekBar;->setPressed(Z)V

    .line 144
    invoke-virtual {p0}, Landroid/widget/SeekBar;->invalidate()V

    .line 145
    invoke-direct {p0, p1}, Lcom/hozonauto/widget/verticalseekbar/LimitVerticalSeekBar;->trackTouchEvent(Landroid/view/MotionEvent;)V

    .line 146
    invoke-direct {p0}, Lcom/hozonauto/widget/verticalseekbar/LimitVerticalSeekBar;->attemptClaimDrag()V

    .line 148
    :cond_60
    invoke-virtual {p0}, Landroid/widget/SeekBar;->getWidth()I

    move-result p1

    invoke-virtual {p0}, Landroid/widget/SeekBar;->getHeight()I

    move-result v0

    invoke-virtual {p0, p1, v0, v1, v1}, Lcom/hozonauto/widget/verticalseekbar/LimitVerticalSeekBar;->onSizeChanged(IIII)V

    goto :goto_d0

    .line 152
    :cond_6c
    iget-object p1, p0, Lcom/hozonauto/widget/verticalseekbar/LimitVerticalSeekBar;->mOnSeekBarChangeListener1:Landroid/widget/SeekBar$OnSeekBarChangeListener;

    if-eqz p1, :cond_d0

    .line 153
    invoke-interface {p1, p0}, Landroid/widget/SeekBar$OnSeekBarChangeListener;->onStopTrackingTouch(Landroid/widget/SeekBar;)V

    goto :goto_d0

    .line 121
    :cond_74
    iget-object v0, p0, Lcom/hozonauto/widget/verticalseekbar/LimitVerticalSeekBar;->TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "progress:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Landroid/widget/SeekBar;->getProgress()I

    move-result v5

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Lcom/hozonauto/widget/utils/ULog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 122
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v0

    iput v0, p0, Lcom/hozonauto/widget/verticalseekbar/LimitVerticalSeekBar;->mTouchDownY:F

    .line 123
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    iput v0, p0, Lcom/hozonauto/widget/verticalseekbar/LimitVerticalSeekBar;->mTouchDownX:F

    .line 124
    invoke-virtual {p0, v2}, Landroid/widget/SeekBar;->setPressed(Z)V

    .line 125
    invoke-virtual {p0}, Landroid/widget/SeekBar;->invalidate()V

    .line 126
    invoke-direct {p0, p1}, Lcom/hozonauto/widget/verticalseekbar/LimitVerticalSeekBar;->trackTouchEvent(Landroid/view/MotionEvent;)V

    .line 127
    iget-object p1, p0, Lcom/hozonauto/widget/verticalseekbar/LimitVerticalSeekBar;->TAG:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Landroid/widget/SeekBar;->getProgress()I

    move-result v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/hozonauto/widget/utils/ULog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 128
    invoke-direct {p0}, Lcom/hozonauto/widget/verticalseekbar/LimitVerticalSeekBar;->attemptClaimDrag()V

    .line 129
    invoke-virtual {p0}, Landroid/widget/SeekBar;->getWidth()I

    move-result p1

    invoke-virtual {p0}, Landroid/widget/SeekBar;->getHeight()I

    move-result v0

    invoke-virtual {p0, p1, v0, v1, v1}, Lcom/hozonauto/widget/verticalseekbar/LimitVerticalSeekBar;->onSizeChanged(IIII)V

    .line 130
    iget-object p1, p0, Lcom/hozonauto/widget/verticalseekbar/LimitVerticalSeekBar;->mOnSeekBarChangeListener1:Landroid/widget/SeekBar$OnSeekBarChangeListener;

    if-eqz p1, :cond_d0

    .line 131
    invoke-interface {p1, p0}, Landroid/widget/SeekBar$OnSeekBarChangeListener;->onStartTrackingTouch(Landroid/widget/SeekBar;)V

    :cond_d0
    :goto_d0
    return v2
.end method

.method public setLimit(Z)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "limit"
        }
    .end annotation

    .line 233
    iput-boolean p1, p0, Lcom/hozonauto/widget/verticalseekbar/LimitVerticalSeekBar;->limit:Z

    return-void
.end method

.method public setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "l"
        }
    .end annotation

    .line 228
    iput-object p1, p0, Lcom/hozonauto/widget/verticalseekbar/LimitVerticalSeekBar;->mOnSeekBarChangeListener1:Landroid/widget/SeekBar$OnSeekBarChangeListener;

    .line 229
    invoke-super {p0, p1}, Landroid/widget/SeekBar;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V

    return-void
.end method

.method public declared-synchronized setProgress(I)V
    .registers 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "progress"
        }
    .end annotation

    monitor-enter p0

    .line 217
    :try_start_1
    invoke-super {p0, p1}, Landroid/widget/SeekBar;->setProgress(I)V

    .line 218
    invoke-virtual {p0}, Landroid/widget/SeekBar;->getWidth()I

    move-result p1

    invoke-virtual {p0}, Landroid/widget/SeekBar;->getHeight()I

    move-result v0

    const/4 v1, 0x0

    invoke-virtual {p0, p1, v0, v1, v1}, Lcom/hozonauto/widget/verticalseekbar/LimitVerticalSeekBar;->onSizeChanged(IIII)V
    :try_end_10
    .catchall {:try_start_1 .. :try_end_10} :catchall_12

    .line 219
    monitor-exit p0

    return-void

    :catchall_12
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public setRotateValue(I)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "value"
        }
    .end annotation

    .line 222
    iput p1, p0, Lcom/hozonauto/widget/verticalseekbar/LimitVerticalSeekBar;->RotateValue:I

    .line 223
    invoke-virtual {p0}, Landroid/widget/SeekBar;->invalidate()V

    return-void
.end method

.method public setmIsMinZero(Z)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "mIsMinZero"
        }
    .end annotation

    .line 28
    iput-boolean p1, p0, Lcom/hozonauto/widget/verticalseekbar/LimitVerticalSeekBar;->mIsMinZero:Z

    return-void
.end method

.method public setmTouchDownX(F)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "mTouchDownX"
        }
    .end annotation

    .line 49
    iput p1, p0, Lcom/hozonauto/widget/verticalseekbar/LimitVerticalSeekBar;->mTouchDownX:F

    return-void
.end method

.method public setmTouchDownY(F)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "mTouchDownY"
        }
    .end annotation

    .line 39
    iput p1, p0, Lcom/hozonauto/widget/verticalseekbar/LimitVerticalSeekBar;->mTouchDownY:F

    return-void
.end method
