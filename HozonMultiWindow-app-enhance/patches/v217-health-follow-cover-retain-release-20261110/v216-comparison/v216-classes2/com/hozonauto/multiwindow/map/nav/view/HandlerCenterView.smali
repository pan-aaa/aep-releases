.class public Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView;
.super Landroid/widget/RelativeLayout;
.source "HandlerCenterView.java"


# instance fields
.field private SR_IS_LEFT:I

.field private animator:Landroid/animation/ValueAnimator;

.field cardLayout:Landroid/view/View;

.field dockCardMask:Landroid/view/View;

.field dockCardView:Landroid/view/View;

.field downRawX:F

.field downRawY:F

.field public leftMargin:I

.field public leftView:Landroid/view/View;

.field mLastX:I

.field mMotionCorrection:I

.field private mSpf:Landroid/content/SharedPreferences;

.field private mTouchSlop:I

.field private final maskRunnable:Ljava/lang/Runnable;

.field rawX:F

.field rawY:F

.field public rightView:Landroid/view/View;

.field scrollAnim:Landroid/animation/ValueAnimator;

.field private final setUseAlpha:Ljava/lang/Runnable;

.field shouldScroll:Z

.field srLayout:Landroid/view/View;

.field srMask:Landroid/view/View;

.field srView:Landroid/view/View;

.field targetStatus:I

.field targetStatusChanged:Z


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 2

    .line 56
    invoke-direct {p0, p1}, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;)V

    const/4 p1, 0x1

    .line 51
    iput p1, p0, Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView;->SR_IS_LEFT:I

    .line 374
    new-instance p1, Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView$3;

    invoke-direct {p1, p0}, Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView$3;-><init>(Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView;)V

    iput-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView;->maskRunnable:Ljava/lang/Runnable;

    .line 426
    new-instance p1, Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView$4;

    invoke-direct {p1, p0}, Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView$4;-><init>(Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView;)V

    iput-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView;->setUseAlpha:Ljava/lang/Runnable;

    .line 57
    invoke-direct {p0}, Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView;->init()V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 3
    .param p2    # Landroid/util/AttributeSet;
        .annotation build Landroidx/annotation/Nullable;
        .end annotation
    .end param

    .line 61
    invoke-direct {p0, p1, p2}, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/4 p1, 0x1

    .line 51
    iput p1, p0, Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView;->SR_IS_LEFT:I

    .line 374
    new-instance p1, Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView$3;

    invoke-direct {p1, p0}, Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView$3;-><init>(Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView;)V

    iput-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView;->maskRunnable:Ljava/lang/Runnable;

    .line 426
    new-instance p1, Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView$4;

    invoke-direct {p1, p0}, Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView$4;-><init>(Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView;)V

    iput-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView;->setUseAlpha:Ljava/lang/Runnable;

    .line 62
    invoke-direct {p0}, Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView;->init()V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .registers 4
    .param p2    # Landroid/util/AttributeSet;
        .annotation build Landroidx/annotation/Nullable;
        .end annotation
    .end param

    .line 66
    invoke-direct {p0, p1, p2, p3}, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const/4 p1, 0x1

    .line 51
    iput p1, p0, Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView;->SR_IS_LEFT:I

    .line 374
    new-instance p1, Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView$3;

    invoke-direct {p1, p0}, Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView$3;-><init>(Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView;)V

    iput-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView;->maskRunnable:Ljava/lang/Runnable;

    .line 426
    new-instance p1, Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView$4;

    invoke-direct {p1, p0}, Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView$4;-><init>(Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView;)V

    iput-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView;->setUseAlpha:Ljava/lang/Runnable;

    .line 67
    invoke-direct {p0}, Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView;->init()V

    return-void
.end method

.method static synthetic access$000(Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView;)Landroid/content/SharedPreferences;
    .registers 1

    .line 34
    iget-object p0, p0, Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView;->mSpf:Landroid/content/SharedPreferences;

    return-object p0
.end method

.method static synthetic access$100(Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView;)Ljava/lang/Runnable;
    .registers 1

    .line 34
    iget-object p0, p0, Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView;->maskRunnable:Ljava/lang/Runnable;

    return-object p0
.end method

.method static synthetic access$200(Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView;II)V
    .registers 3

    .line 34
    invoke-direct {p0, p1, p2}, Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView;->setSrCardLayoutParams(II)V

    return-void
.end method

.method static synthetic access$300(Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView;)Landroid/animation/ValueAnimator;
    .registers 1

    .line 34
    iget-object p0, p0, Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView;->animator:Landroid/animation/ValueAnimator;

    return-object p0
.end method

.method static synthetic access$302(Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView;Landroid/animation/ValueAnimator;)Landroid/animation/ValueAnimator;
    .registers 2

    .line 34
    iput-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView;->animator:Landroid/animation/ValueAnimator;

    return-object p1
.end method

.method private init()V
    .registers 4

    .line 71
    invoke-virtual {p0}, Landroid/widget/RelativeLayout;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;

    move-result-object v0

    .line 72
    invoke-virtual {v0}, Landroid/view/ViewConfiguration;->getScaledTouchSlop()I

    move-result v0

    iput v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView;->mTouchSlop:I

    .line 73
    invoke-virtual {p0}, Landroid/widget/RelativeLayout;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "DropdownDataHelper"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView;->mSpf:Landroid/content/SharedPreferences;

    return-void
.end method

.method private requestParentDisallowInterceptTouchEvent(Z)V
    .registers 3

    .line 84
    invoke-virtual {p0}, Landroid/widget/RelativeLayout;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    if-eqz v0, :cond_9

    .line 86
    invoke-interface {v0, p1}, Landroid/view/ViewParent;->requestDisallowInterceptTouchEvent(Z)V

    :cond_9
    return-void
.end method

.method private setSrCardLayoutParams(II)V
    .registers 6

    .line 405
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView;->srView:Landroid/view/View;

    if-nez v0, :cond_5

    return-void

    :cond_5
    const v1, 0x7f09014a

    .line 406
    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    if-nez v0, :cond_11

    return-void

    .line 408
    :cond_11
    invoke-virtual {v0}, Landroid/view/ViewGroup;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    iput p1, v1, Landroid/view/ViewGroup$LayoutParams;->width:I

    .line 409
    invoke-virtual {v0}, Landroid/view/ViewGroup;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    iput p2, v1, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 410
    invoke-virtual {v0}, Landroid/view/ViewGroup;->requestLayout()V

    const/4 v1, 0x0

    .line 411
    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    if-nez v0, :cond_2a

    return-void

    .line 413
    :cond_2a
    invoke-virtual {v0}, Landroid/view/ViewGroup;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    iput p1, v2, Landroid/view/ViewGroup$LayoutParams;->width:I

    .line 414
    invoke-virtual {v0}, Landroid/view/ViewGroup;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    iput p2, v2, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 415
    invoke-virtual {v0}, Landroid/view/ViewGroup;->requestLayout()V

    .line 416
    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/view/SurfaceView;

    if-nez v0, :cond_42

    return-void

    .line 418
    :cond_42
    invoke-virtual {v0}, Landroid/view/SurfaceView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    iput p1, v1, Landroid/view/ViewGroup$LayoutParams;->width:I

    .line 419
    invoke-virtual {v0}, Landroid/view/SurfaceView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p1

    iput p2, p1, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 420
    invoke-virtual {v0}, Landroid/view/SurfaceView;->requestLayout()V

    .line 422
    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView;->setUseAlpha:Ljava/lang/Runnable;

    invoke-virtual {p0, p1}, Landroid/widget/RelativeLayout;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 423
    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView;->setUseAlpha:Ljava/lang/Runnable;

    const-wide/16 v0, 0x12c

    invoke-virtual {p0, p1, v0, v1}, Landroid/widget/RelativeLayout;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method


# virtual methods
.method public bridge synthetic generateLayoutParams(Landroid/util/AttributeSet;)Landroid/view/ViewGroup$LayoutParams;
    .registers 2

    .line 34
    invoke-super {p0, p1}, Landroid/widget/RelativeLayout;->generateLayoutParams(Landroid/util/AttributeSet;)Landroid/widget/RelativeLayout$LayoutParams;

    move-result-object p1

    return-object p1
.end method

.method public bridge synthetic getOverlay()Landroid/view/ViewOverlay;
    .registers 2

    .line 34
    invoke-super {p0}, Landroid/widget/RelativeLayout;->getOverlay()Landroid/view/ViewGroupOverlay;

    move-result-object v0

    return-object v0
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .registers 12

    .line 94
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onTouchEvent,event.getAction()="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "zzy"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 95
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    and-int/lit16 v0, v0, 0xff

    const/high16 v2, -0x80000000

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-eqz v0, :cond_1f2

    const/4 v5, 0x2

    const/16 v6, 0x61c

    const/16 v7, -0x14

    if-eq v0, v3, :cond_11f

    if-eq v0, v5, :cond_34

    const/4 p1, 0x3

    if-eq v0, p1, :cond_11f

    goto/16 :goto_20e

    .line 106
    :cond_34
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawX()F

    move-result v0

    iput v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView;->rawX:F

    .line 107
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawY()F

    move-result p1

    iput p1, p0, Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView;->rawY:F

    .line 108
    iget p1, p0, Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView;->rawX:F

    iget v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView;->downRawX:F

    sub-float/2addr p1, v0

    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result p1

    float-to-int p1, p1

    .line 109
    iget v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView;->mTouchSlop:I

    if-le p1, v0, :cond_63

    int-to-float v0, p1

    iget v5, p0, Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView;->rawY:F

    iget v8, p0, Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView;->downRawY:F

    sub-float/2addr v5, v8

    invoke-static {v5}, Ljava/lang/Math;->abs(F)F

    move-result v5

    cmpl-float v0, v0, v5

    if-lez v0, :cond_63

    .line 110
    iput p1, p0, Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView;->mMotionCorrection:I

    .line 111
    invoke-direct {p0, v3}, Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView;->requestParentDisallowInterceptTouchEvent(Z)V

    .line 112
    iput-boolean v3, p0, Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView;->shouldScroll:Z

    .line 114
    :cond_63
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "onTouchEvent,shouldScroll="

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v5, p0, Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView;->shouldScroll:Z

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 115
    iget-boolean v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView;->shouldScroll:Z

    if-eqz v0, :cond_20e

    .line 116
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView;->srMask:Landroid/view/View;

    if-nez v0, :cond_ab

    .line 117
    invoke-virtual {p0}, Landroid/widget/RelativeLayout;->getContext()Landroid/content/Context;

    move-result-object v0

    check-cast v0, Landroid/app/Activity;

    const v1, 0x7f0902da

    .line 118
    invoke-virtual {v0, v1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    iput-object v1, p0, Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView;->srMask:Landroid/view/View;

    const v1, 0x7f0900f2

    .line 119
    invoke-virtual {v0, v1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    iput-object v1, p0, Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView;->dockCardMask:Landroid/view/View;

    const v1, 0x7f0900c0

    .line 120
    invoke-virtual {v0, v1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    iput-object v1, p0, Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView;->srView:Landroid/view/View;

    const v1, 0x7f0900be

    .line 121
    invoke-virtual {v0, v1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView;->dockCardView:Landroid/view/View;

    .line 123
    :cond_ab
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView;->animator:Landroid/animation/ValueAnimator;

    if-eqz v0, :cond_ba

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->isRunning()Z

    move-result v0

    if-eqz v0, :cond_ba

    .line 124
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView;->animator:Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->cancel()V

    .line 126
    :cond_ba
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView;->srMask:Landroid/view/View;

    invoke-virtual {v0, v4}, Landroid/view/View;->setVisibility(I)V

    .line 127
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView;->dockCardMask:Landroid/view/View;

    invoke-virtual {v0, v4}, Landroid/view/View;->setVisibility(I)V

    .line 128
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView;->srMask:Landroid/view/View;

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-virtual {v0, v1}, Landroid/view/View;->setAlpha(F)V

    .line 129
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView;->dockCardMask:Landroid/view/View;

    invoke-virtual {v0, v1}, Landroid/view/View;->setAlpha(F)V

    .line 131
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView;->srView:Landroid/view/View;

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 132
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView;->dockCardView:Landroid/view/View;

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 133
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView;->srView:Landroid/view/View;

    const v1, 0x7f09014a

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    .line 134
    invoke-virtual {v0, v4}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    .line 135
    invoke-virtual {v0, v4}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/view/SurfaceView;

    .line 137
    invoke-virtual {v0}, Landroid/view/SurfaceView;->setUseAlpha()V

    const/4 v1, 0x0

    .line 138
    invoke-virtual {v0, v1}, Landroid/view/SurfaceView;->setAlpha(F)V

    .line 140
    iget v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView;->mMotionCorrection:I

    sub-int/2addr p1, v0

    .line 141
    iget v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView;->mLastX:I

    if-eq v0, v2, :cond_105

    iget p1, p0, Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView;->rawX:F

    int-to-float v0, v0

    sub-float/2addr p1, v0

    float-to-int p1, p1

    .line 142
    :cond_105
    iget v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView;->rawX:F

    float-to-int v0, v0

    iput v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView;->mLastX:I

    .line 143
    iget v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView;->leftMargin:I

    add-int/2addr v0, p1

    iput v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView;->leftMargin:I

    if-gt v0, v7, :cond_114

    .line 145
    iput v7, p0, Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView;->leftMargin:I

    goto :goto_118

    :cond_114
    if-lt v0, v6, :cond_118

    .line 147
    iput v6, p0, Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView;->leftMargin:I

    .line 149
    :cond_118
    :goto_118
    iget p1, p0, Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView;->leftMargin:I

    invoke-virtual {p0, p1}, Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView;->updateLayout(I)V

    goto/16 :goto_20e

    .line 154
    :cond_11f
    iget-boolean p1, p0, Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView;->shouldScroll:Z

    if-eqz p1, :cond_20e

    .line 155
    sget p1, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;->isSmallCard:I

    .line 157
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView;->mSpf:Landroid/content/SharedPreferences;

    iget v1, p0, Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView;->SR_IS_LEFT:I

    const-string v2, "splitMode"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    .line 158
    iget v1, p0, Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView;->SR_IS_LEFT:I

    if-ne v0, v1, :cond_135

    move v0, v3

    goto :goto_136

    :cond_135
    move v0, v4

    .line 159
    :goto_136
    iput-boolean v4, p0, Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView;->targetStatusChanged:Z

    .line 160
    iget v1, p0, Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView;->targetStatus:I

    .line 161
    sget v2, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;->SMALL_CARD:I

    const/16 v8, 0x3c4

    const/16 v9, 0x244

    if-ne p1, v2, :cond_16d

    if-eqz v0, :cond_158

    .line 163
    iget p1, p0, Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView;->leftMargin:I

    const/16 v0, 0x3a6

    if-gt p1, v0, :cond_14f

    .line 165
    sget p1, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;->BIG_CARD_HANDLER_LEFT:I

    iput p1, p0, Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView;->targetStatus:I

    goto :goto_162

    :cond_14f
    const/16 v0, 0x3e2

    if-lt p1, v0, :cond_17d

    .line 168
    sget p1, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;->BIG_CARD_HANDLER_RIGHT:I

    iput p1, p0, Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView;->targetStatus:I

    goto :goto_1a4

    .line 173
    :cond_158
    iget p1, p0, Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView;->leftMargin:I

    const/16 v0, 0x226

    if-gt p1, v0, :cond_164

    .line 175
    sget p1, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;->BIG_CARD_HANDLER_LEFT:I

    iput p1, p0, Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView;->targetStatus:I

    :cond_162
    :goto_162
    move v6, v7

    goto :goto_1a4

    :cond_164
    const/16 v0, 0x262

    if-lt p1, v0, :cond_187

    .line 178
    sget p1, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;->BIG_CARD_HANDLER_RIGHT:I

    iput p1, p0, Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView;->targetStatus:I

    goto :goto_1a4

    .line 183
    :cond_16d
    sget v2, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;->BIG_CARD_HANDLER_LEFT:I

    if-ne p1, v2, :cond_189

    const/16 p1, 0xa

    if-eqz v0, :cond_17f

    .line 185
    iget v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView;->leftMargin:I

    if-lt v0, p1, :cond_162

    .line 187
    sget p1, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;->SMALL_CARD:I

    iput p1, p0, Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView;->targetStatus:I

    :cond_17d
    :goto_17d
    move v6, v8

    goto :goto_1a4

    .line 192
    :cond_17f
    iget v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView;->leftMargin:I

    if-lt v0, p1, :cond_162

    .line 194
    sget p1, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;->SMALL_CARD:I

    iput p1, p0, Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView;->targetStatus:I

    :cond_187
    :goto_187
    move v6, v9

    goto :goto_1a4

    .line 199
    :cond_189
    sget v2, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;->BIG_CARD_HANDLER_RIGHT:I

    if-ne p1, v2, :cond_1a3

    const/16 p1, 0x5fe

    if-eqz v0, :cond_19a

    .line 201
    iget v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView;->leftMargin:I

    if-gt v0, p1, :cond_1a4

    .line 203
    sget p1, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;->SMALL_CARD:I

    iput p1, p0, Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView;->targetStatus:I

    goto :goto_17d

    .line 208
    :cond_19a
    iget v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView;->leftMargin:I

    if-gt v0, p1, :cond_1a4

    .line 210
    sget p1, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;->SMALL_CARD:I

    iput p1, p0, Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView;->targetStatus:I

    goto :goto_187

    :cond_1a3
    move v6, v4

    .line 216
    :cond_1a4
    :goto_1a4
    iget p1, p0, Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView;->targetStatus:I

    if-eq v1, p1, :cond_1aa

    .line 217
    iput-boolean v3, p0, Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView;->targetStatusChanged:Z

    .line 219
    :cond_1aa
    iget p1, p0, Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView;->leftMargin:I

    .line 220
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView;->scrollAnim:Landroid/animation/ValueAnimator;

    if-eqz v0, :cond_1c7

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->isRunning()Z

    move-result v0

    if-eqz v0, :cond_1c7

    .line 221
    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView;->scrollAnim:Landroid/animation/ValueAnimator;

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    .line 222
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView;->scrollAnim:Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->cancel()V

    :cond_1c7
    new-array v0, v5, [I

    aput p1, v0, v4

    aput v6, v0, v3

    .line 224
    invoke-static {v0}, Landroid/animation/ValueAnimator;->ofInt([I)Landroid/animation/ValueAnimator;

    move-result-object p1

    iput-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView;->scrollAnim:Landroid/animation/ValueAnimator;

    const-wide/16 v0, 0xc8

    .line 225
    invoke-virtual {p1, v0, v1}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 226
    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView;->scrollAnim:Landroid/animation/ValueAnimator;

    new-instance v0, Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView$1;

    invoke-direct {v0, p0}, Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView$1;-><init>(Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView;)V

    invoke-virtual {p1, v0}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 233
    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView;->scrollAnim:Landroid/animation/ValueAnimator;

    new-instance v0, Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView$2;

    invoke-direct {v0, p0}, Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView$2;-><init>(Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView;)V

    invoke-virtual {p1, v0}, Landroid/animation/ValueAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    .line 333
    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView;->scrollAnim:Landroid/animation/ValueAnimator;

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->start()V

    goto :goto_20e

    .line 98
    :cond_1f2
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawX()F

    move-result v0

    iput v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView;->downRawX:F

    .line 99
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawY()F

    move-result v0

    iput v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView;->downRawY:F

    .line 100
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawX()F

    move-result v0

    iput v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView;->rawX:F

    .line 101
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawY()F

    move-result p1

    iput p1, p0, Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView;->rawY:F

    .line 102
    iput v2, p0, Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView;->mLastX:I

    .line 103
    iput-boolean v4, p0, Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView;->shouldScroll:Z

    :cond_20e
    :goto_20e
    return v3
.end method

.method public setLeftAndRightView(Landroid/view/View;Landroid/view/View;Landroid/view/View;Landroid/view/View;)V
    .registers 5

    .line 77
    iput-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView;->leftView:Landroid/view/View;

    .line 78
    iput-object p2, p0, Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView;->rightView:Landroid/view/View;

    .line 79
    iput-object p3, p0, Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView;->srLayout:Landroid/view/View;

    .line 80
    iput-object p4, p0, Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView;->cardLayout:Landroid/view/View;

    return-void
.end method

.method public updateLayout(I)V
    .registers 7

    .line 343
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "updateLayout,leftMargin="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "zzy"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 344
    iput p1, p0, Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView;->leftMargin:I

    .line 345
    invoke-virtual {p0}, Landroid/widget/RelativeLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup$MarginLayoutParams;

    .line 346
    iput p1, v0, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I

    .line 348
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView;->leftView:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup$MarginLayoutParams;

    add-int/lit8 v1, p1, 0x14

    const/4 v2, -0x1

    const/4 v3, 0x1

    const/16 v4, 0x10

    if-ge v1, v4, :cond_35

    .line 350
    iput v3, v0, Landroid/view/ViewGroup$MarginLayoutParams;->width:I

    .line 351
    iput v2, v0, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I

    goto :goto_3d

    :cond_35
    add-int/lit8 v1, p1, -0x10

    add-int/lit8 v1, v1, 0x14

    .line 354
    iput v1, v0, Landroid/view/ViewGroup$MarginLayoutParams;->width:I

    .line 355
    iput v4, v0, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I

    .line 359
    :goto_3d
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView;->rightView:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup$MarginLayoutParams;

    .line 360
    iget v1, v0, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I

    rsub-int v1, v1, 0x630

    if-gez v1, :cond_50

    .line 361
    iput v2, v0, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I

    .line 362
    iput v3, v0, Landroid/view/ViewGroup$MarginLayoutParams;->width:I

    goto :goto_59

    :cond_50
    add-int/2addr p1, v4

    add-int/lit8 p1, p1, 0x14

    .line 365
    iput p1, v0, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I

    rsub-int p1, p1, 0x630

    .line 366
    iput p1, v0, Landroid/view/ViewGroup$MarginLayoutParams;->width:I

    .line 370
    :goto_59
    invoke-virtual {p0}, Landroid/widget/RelativeLayout;->requestLayout()V

    .line 371
    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView;->leftView:Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->requestLayout()V

    .line 372
    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView;->rightView:Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->requestLayout()V

    return-void
.end method
