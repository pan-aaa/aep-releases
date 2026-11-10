.class public Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;
.super Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;
.source "WidgetVScrollLayout.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout$ICardScrollChangeListener;,
        Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout$FlingRunnable;
    }
.end annotation


# instance fields
.field private bottomValue:I

.field cardScrollChangeListener:Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout$ICardScrollChangeListener;

.field public currentPage:I

.field private downInFaultBigArea:Z

.field private downInTbtBigArea:Z

.field faultBigCardLayout:Landroid/widget/FrameLayout;

.field faultBigHeight:I

.field faultBigLeft:I

.field faultBigTop:I

.field faultBigWidth:I

.field faultHMoveAnim:Landroid/animation/ValueAnimator;

.field isFaultBigLayoutDragging:Z

.field isTbtBigCardDragging:Z

.field private mActivePointerId:I

.field private mFlingRunnable:Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout$FlingRunnable;

.field mLastX:I

.field mLastY:I

.field private mMaximumVelocity:I

.field private mMinimumVelocity:I

.field mMotionCorrection:I

.field mMotionDownX:I

.field mMotionDownY:I

.field private mTouchSlop:I

.field private mVelocityTracker:Landroid/view/VelocityTracker;

.field mainActivityConstraint:Landroid/view/ViewGroup;

.field mainHandler:Landroid/os/Handler;

.field mediaContainerLayout:Landroid/view/ViewGroup;

.field private moveDirection:I

.field overridePage:I

.field paint:Landroid/graphics/Paint;

.field shouldIntercept:Z

.field tbtBigCardLayout:Landroid/widget/FrameLayout;

.field tbtBigHeight:I

.field tbtBigLeft:I

.field tbtBigTop:I

.field tbtBigWidth:I

.field tbtHMoveAnim:Landroid/animation/ValueAnimator;

.field vcWidgetButtonLayout:Landroid/widget/FrameLayout;

.field widgetContainerLayout:Landroid/view/ViewGroup;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 3

    .line 46
    invoke-direct {p0, p1}, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;-><init>(Landroid/content/Context;)V

    const/4 p1, 0x0

    .line 43
    iput p1, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->bottomValue:I

    .line 184
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    iput-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->paint:Landroid/graphics/Paint;

    .line 268
    iput p1, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->tbtBigLeft:I

    const/16 v0, 0xb0

    .line 269
    iput v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->tbtBigTop:I

    const/16 v0, 0x1f8

    .line 270
    iput v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->tbtBigWidth:I

    const/16 v0, 0x118

    .line 271
    iput v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->tbtBigHeight:I

    const/16 v0, 0x20

    .line 273
    iput v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->faultBigLeft:I

    const/16 v0, 0x210

    .line 274
    iput v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->faultBigTop:I

    const/16 v0, 0x170

    .line 275
    iput v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->faultBigWidth:I

    const/16 v0, 0xf0

    .line 276
    iput v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->faultBigHeight:I

    .line 789
    new-instance v0, Landroid/os/Handler;

    invoke-direct {v0}, Landroid/os/Handler;-><init>()V

    iput-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->mainHandler:Landroid/os/Handler;

    const/4 v0, -0x1

    .line 790
    iput v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->overridePage:I

    .line 792
    iput-boolean p1, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->shouldIntercept:Z

    .line 793
    iput-boolean p1, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->isTbtBigCardDragging:Z

    .line 794
    iput-boolean p1, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->isFaultBigLayoutDragging:Z

    .line 801
    iput p1, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->moveDirection:I

    .line 812
    iput v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->mActivePointerId:I

    .line 814
    iput p1, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->currentPage:I

    .line 47
    invoke-direct {p0}, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->initForVLayout()V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 3

    .line 51
    invoke-direct {p0, p1, p2}, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/4 p1, 0x0

    .line 43
    iput p1, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->bottomValue:I

    .line 184
    new-instance p2, Landroid/graphics/Paint;

    invoke-direct {p2}, Landroid/graphics/Paint;-><init>()V

    iput-object p2, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->paint:Landroid/graphics/Paint;

    .line 268
    iput p1, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->tbtBigLeft:I

    const/16 p2, 0xb0

    .line 269
    iput p2, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->tbtBigTop:I

    const/16 p2, 0x1f8

    .line 270
    iput p2, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->tbtBigWidth:I

    const/16 p2, 0x118

    .line 271
    iput p2, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->tbtBigHeight:I

    const/16 p2, 0x20

    .line 273
    iput p2, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->faultBigLeft:I

    const/16 p2, 0x210

    .line 274
    iput p2, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->faultBigTop:I

    const/16 p2, 0x170

    .line 275
    iput p2, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->faultBigWidth:I

    const/16 p2, 0xf0

    .line 276
    iput p2, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->faultBigHeight:I

    .line 789
    new-instance p2, Landroid/os/Handler;

    invoke-direct {p2}, Landroid/os/Handler;-><init>()V

    iput-object p2, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->mainHandler:Landroid/os/Handler;

    const/4 p2, -0x1

    .line 790
    iput p2, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->overridePage:I

    .line 792
    iput-boolean p1, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->shouldIntercept:Z

    .line 793
    iput-boolean p1, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->isTbtBigCardDragging:Z

    .line 794
    iput-boolean p1, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->isFaultBigLayoutDragging:Z

    .line 801
    iput p1, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->moveDirection:I

    .line 812
    iput p2, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->mActivePointerId:I

    .line 814
    iput p1, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->currentPage:I

    .line 52
    invoke-direct {p0}, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->initForVLayout()V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .registers 4

    .line 56
    invoke-direct {p0, p1, p2, p3}, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const/4 p1, 0x0

    .line 43
    iput p1, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->bottomValue:I

    .line 184
    new-instance p2, Landroid/graphics/Paint;

    invoke-direct {p2}, Landroid/graphics/Paint;-><init>()V

    iput-object p2, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->paint:Landroid/graphics/Paint;

    .line 268
    iput p1, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->tbtBigLeft:I

    const/16 p2, 0xb0

    .line 269
    iput p2, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->tbtBigTop:I

    const/16 p2, 0x1f8

    .line 270
    iput p2, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->tbtBigWidth:I

    const/16 p2, 0x118

    .line 271
    iput p2, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->tbtBigHeight:I

    const/16 p2, 0x20

    .line 273
    iput p2, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->faultBigLeft:I

    const/16 p2, 0x210

    .line 274
    iput p2, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->faultBigTop:I

    const/16 p2, 0x170

    .line 275
    iput p2, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->faultBigWidth:I

    const/16 p2, 0xf0

    .line 276
    iput p2, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->faultBigHeight:I

    .line 789
    new-instance p2, Landroid/os/Handler;

    invoke-direct {p2}, Landroid/os/Handler;-><init>()V

    iput-object p2, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->mainHandler:Landroid/os/Handler;

    const/4 p2, -0x1

    .line 790
    iput p2, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->overridePage:I

    .line 792
    iput-boolean p1, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->shouldIntercept:Z

    .line 793
    iput-boolean p1, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->isTbtBigCardDragging:Z

    .line 794
    iput-boolean p1, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->isFaultBigLayoutDragging:Z

    .line 801
    iput p1, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->moveDirection:I

    .line 812
    iput p2, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->mActivePointerId:I

    .line 814
    iput p1, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->currentPage:I

    .line 57
    invoke-direct {p0}, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->initForVLayout()V

    return-void
.end method

.method static synthetic access$200(Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;)I
    .registers 1

    .line 36
    iget p0, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->mMinimumVelocity:I

    return p0
.end method

.method static synthetic access$300(Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;)I
    .registers 1

    .line 36
    iget p0, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->moveDirection:I

    return p0
.end method

.method private initForVLayout()V
    .registers 4

    .line 61
    invoke-virtual {p0}, Landroid/widget/RelativeLayout;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f060ec9

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v0

    iput v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->bottomValue:I

    .line 62
    invoke-virtual {p0}, Landroid/widget/RelativeLayout;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v1, "bigCardIndex"

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Landroid/provider/Settings$Global;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z

    .line 65
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->paint:Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 66
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->paint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Align;->RIGHT:Landroid/graphics/Paint$Align;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 67
    invoke-virtual {p0}, Landroid/widget/RelativeLayout;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;

    move-result-object v0

    .line 68
    invoke-virtual {v0}, Landroid/view/ViewConfiguration;->getScaledTouchSlop()I

    move-result v1

    iput v1, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->mTouchSlop:I

    const/16 v1, 0x4b0

    .line 69
    iput v1, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->mMinimumVelocity:I

    .line 70
    invoke-virtual {v0}, Landroid/view/ViewConfiguration;->getScaledMaximumFlingVelocity()I

    move-result v0

    iput v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->mMaximumVelocity:I

    .line 71
    invoke-virtual {p0}, Landroid/widget/RelativeLayout;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    return-void
.end method

.method private isMoving()Z
    .registers 4

    .line 238
    iget v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->moveDirection:I

    const/4 v1, 0x1

    if-eq v0, v1, :cond_a

    const/4 v2, 0x2

    if-ne v0, v2, :cond_9

    goto :goto_a

    :cond_9
    const/4 v1, 0x0

    :cond_a
    :goto_a
    return v1
.end method

.method private requestParentDisallowInterceptTouchEvent(Z)V
    .registers 3

    .line 623
    invoke-virtual {p0}, Landroid/widget/RelativeLayout;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    if-eqz v0, :cond_9

    .line 625
    invoke-interface {v0, p1}, Landroid/view/ViewParent;->requestDisallowInterceptTouchEvent(Z)V

    :cond_9
    return-void
.end method


# virtual methods
.method public dispatchTouchEvent(Landroid/view/MotionEvent;)Z
    .registers 12

    .line 353
    sget v0, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;->isSmallCard:I

    sget v1, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;->SMALL_CARD:I

    if-ne v0, v1, :cond_b

    .line 354
    invoke-super {p0, p1}, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1

    .line 356
    :cond_b
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->mVelocityTracker:Landroid/view/VelocityTracker;

    if-nez v0, :cond_15

    .line 357
    invoke-static {}, Landroid/view/VelocityTracker;->obtain()Landroid/view/VelocityTracker;

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->mVelocityTracker:Landroid/view/VelocityTracker;

    .line 359
    :cond_15
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->mVelocityTracker:Landroid/view/VelocityTracker;

    invoke-virtual {v0, p1}, Landroid/view/VelocityTracker;->addMovement(Landroid/view/MotionEvent;)V

    .line 360
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    and-int/lit16 v0, v0, 0xff

    const/4 v1, 0x0

    const/high16 v2, -0x80000000

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-eqz v0, :cond_2a8

    const/4 v5, 0x2

    if-eq v0, v4, :cond_1cc

    if-eq v0, v5, :cond_70

    const/4 v6, 0x3

    if-eq v0, v6, :cond_1cc

    const/4 v1, 0x6

    if-eq v0, v1, :cond_34

    goto/16 :goto_2ef

    .line 512
    :cond_34
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v1

    const v5, 0xff00

    and-int/2addr v1, v5

    shr-int/lit8 v1, v1, 0x8

    .line 513
    invoke-virtual {p1, v1}, Landroid/view/MotionEvent;->getPointerId(I)I

    move-result v5

    .line 514
    iget v6, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->mActivePointerId:I

    if-ne v5, v6, :cond_2ef

    if-nez v1, :cond_4a

    move v1, v4

    goto :goto_4b

    :cond_4a
    move v1, v3

    .line 519
    :goto_4b
    invoke-virtual {p1, v1}, Landroid/view/MotionEvent;->getX(I)F

    move-result v5

    float-to-int v5, v5

    iput v5, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->mMotionDownX:I

    .line 520
    invoke-virtual {p1, v1}, Landroid/view/MotionEvent;->getY(I)F

    move-result v5

    float-to-int v5, v5

    iput v5, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->mMotionDownY:I

    .line 521
    iput v3, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->mMotionCorrection:I

    .line 522
    iput v2, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->mLastY:I

    .line 523
    iput v2, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->mLastX:I

    .line 524
    iput v3, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->moveDirection:I

    .line 525
    invoke-virtual {p1, v1}, Landroid/view/MotionEvent;->getPointerId(I)I

    move-result v1

    iput v1, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->mActivePointerId:I

    .line 526
    iget-object v1, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->mVelocityTracker:Landroid/view/VelocityTracker;

    if-eqz v1, :cond_2ef

    .line 527
    invoke-virtual {v1}, Landroid/view/VelocityTracker;->clear()V

    goto/16 :goto_2ef

    .line 383
    :cond_70
    iget v1, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->mActivePointerId:I

    invoke-virtual {p1, v1}, Landroid/view/MotionEvent;->findPointerIndex(I)I

    move-result v1

    .line 384
    invoke-virtual {p1, v1}, Landroid/view/MotionEvent;->getX(I)F

    move-result v6

    float-to-int v6, v6

    .line 385
    invoke-virtual {p1, v1}, Landroid/view/MotionEvent;->getY(I)F

    move-result v1

    float-to-int v1, v1

    .line 386
    iget v7, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->mMotionDownY:I

    sub-int v7, v1, v7

    invoke-static {v7}, Ljava/lang/Math;->abs(I)I

    move-result v7

    .line 387
    iget v8, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->mMotionDownX:I

    sub-int v8, v6, v8

    invoke-static {v8}, Ljava/lang/Math;->abs(I)I

    move-result v8

    .line 388
    iget-boolean v9, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->isTbtBigCardDragging:Z

    if-nez v9, :cond_ba

    iget-boolean v9, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->isFaultBigLayoutDragging:Z

    if-nez v9, :cond_ba

    iget-boolean v9, p0, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;->isDragging:Z

    if-nez v9, :cond_ba

    iget-boolean v9, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->shouldIntercept:Z

    if-nez v9, :cond_ba

    iget v9, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->mTouchSlop:I

    if-le v8, v9, :cond_ba

    iget v9, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->mMotionDownY:I

    sub-int v9, v1, v9

    invoke-static {v9}, Ljava/lang/Math;->abs(I)I

    move-result v9

    if-le v8, v9, :cond_ba

    iget-boolean v9, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->downInTbtBigArea:Z

    if-eqz v9, :cond_ba

    .line 389
    iput-boolean v4, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->isTbtBigCardDragging:Z

    .line 390
    iput v8, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->mMotionCorrection:I

    .line 391
    invoke-direct {p0, v4}, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->requestParentDisallowInterceptTouchEvent(Z)V

    goto :goto_119

    .line 392
    :cond_ba
    iget-boolean v9, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->isTbtBigCardDragging:Z

    if-nez v9, :cond_f4

    iget-boolean v9, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->isFaultBigLayoutDragging:Z

    if-nez v9, :cond_f4

    iget-boolean v9, p0, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;->isDragging:Z

    if-nez v9, :cond_f4

    iget-boolean v9, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->shouldIntercept:Z

    if-nez v9, :cond_f4

    iget-boolean v9, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->downInFaultBigArea:Z

    if-eqz v9, :cond_f4

    .line 393
    iget v9, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->mTouchSlop:I

    if-le v8, v9, :cond_e4

    iget v9, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->mMotionDownY:I

    sub-int v9, v1, v9

    invoke-static {v9}, Ljava/lang/Math;->abs(I)I

    move-result v9

    if-le v8, v9, :cond_e4

    .line 394
    iput-boolean v4, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->isFaultBigLayoutDragging:Z

    .line 395
    iput v8, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->mMotionCorrection:I

    .line 396
    invoke-direct {p0, v4}, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->requestParentDisallowInterceptTouchEvent(Z)V

    goto :goto_119

    .line 397
    :cond_e4
    iget v9, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->mTouchSlop:I

    if-le v7, v9, :cond_119

    iget v9, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->mMotionDownX:I

    sub-int v9, v6, v9

    invoke-static {v9}, Ljava/lang/Math;->abs(I)I

    move-result v9

    if-le v7, v9, :cond_119

    goto/16 :goto_2ef

    .line 400
    :cond_f4
    iget-boolean v9, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->isTbtBigCardDragging:Z

    if-nez v9, :cond_119

    iget-boolean v9, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->isFaultBigLayoutDragging:Z

    if-nez v9, :cond_119

    iget-boolean v9, p0, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;->isDragging:Z

    if-nez v9, :cond_119

    iget-boolean v9, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->shouldIntercept:Z

    if-nez v9, :cond_119

    iget v9, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->mTouchSlop:I

    if-le v7, v9, :cond_119

    iget v9, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->mMotionDownX:I

    sub-int v9, v6, v9

    invoke-static {v9}, Ljava/lang/Math;->abs(I)I

    move-result v9

    if-le v7, v9, :cond_119

    .line 401
    iput-boolean v4, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->shouldIntercept:Z

    .line 402
    iput v7, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->mMotionCorrection:I

    .line 403
    invoke-direct {p0, v4}, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->requestParentDisallowInterceptTouchEvent(Z)V

    .line 406
    :cond_119
    :goto_119
    iget-boolean v9, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->isTbtBigCardDragging:Z

    if-eqz v9, :cond_165

    .line 407
    iget v1, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->mMotionCorrection:I

    sub-int/2addr v8, v1

    .line 408
    iget v1, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->mLastX:I

    if-eq v1, v2, :cond_126

    sub-int v8, v6, v1

    .line 409
    :cond_126
    iput v6, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->mLastX:I

    .line 410
    iget-object v1, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->tbtBigCardLayout:Landroid/widget/FrameLayout;

    invoke-virtual {v1}, Landroid/widget/FrameLayout;->getVisibility()I

    move-result v1

    if-nez v1, :cond_161

    .line 411
    iget v1, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->tbtBigLeft:I

    add-int/2addr v1, v8

    iput v1, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->tbtBigLeft:I

    if-gez v1, :cond_13c

    neg-int v1, v1

    add-int/2addr v8, v1

    .line 414
    iput v3, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->tbtBigLeft:I

    goto :goto_15a

    .line 415
    :cond_13c
    iget v2, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->tbtBigWidth:I

    add-int/2addr v1, v2

    invoke-virtual {p0}, Landroid/widget/RelativeLayout;->getWidth()I

    move-result v2

    if-le v1, v2, :cond_15a

    .line 416
    iget v1, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->tbtBigLeft:I

    iget v2, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->tbtBigWidth:I

    add-int/2addr v1, v2

    invoke-virtual {p0}, Landroid/widget/RelativeLayout;->getWidth()I

    move-result v2

    sub-int/2addr v1, v2

    neg-int v1, v1

    add-int/2addr v8, v1

    .line 417
    invoke-virtual {p0}, Landroid/widget/RelativeLayout;->getWidth()I

    move-result v1

    iget v2, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->tbtBigWidth:I

    sub-int/2addr v1, v2

    iput v1, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->tbtBigLeft:I

    .line 419
    :cond_15a
    :goto_15a
    iget-object v1, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->tbtBigCardLayout:Landroid/widget/FrameLayout;

    invoke-virtual {v1, v8}, Landroid/widget/FrameLayout;->offsetLeftAndRight(I)V

    goto/16 :goto_2ef

    .line 421
    :cond_161
    iput-boolean v3, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->isTbtBigCardDragging:Z

    goto/16 :goto_2ef

    .line 423
    :cond_165
    iget-boolean v9, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->isFaultBigLayoutDragging:Z

    if-eqz v9, :cond_1b1

    .line 424
    iget v1, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->mMotionCorrection:I

    sub-int/2addr v8, v1

    .line 425
    iget v1, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->mLastX:I

    if-eq v1, v2, :cond_172

    sub-int v8, v6, v1

    .line 426
    :cond_172
    iput v6, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->mLastX:I

    .line 427
    iget-object v1, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->faultBigCardLayout:Landroid/widget/FrameLayout;

    invoke-virtual {v1}, Landroid/widget/FrameLayout;->getVisibility()I

    move-result v1

    if-nez v1, :cond_1ad

    .line 428
    iget v1, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->faultBigLeft:I

    add-int/2addr v1, v8

    iput v1, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->faultBigLeft:I

    if-gez v1, :cond_188

    neg-int v1, v1

    add-int/2addr v8, v1

    .line 431
    iput v3, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->faultBigLeft:I

    goto :goto_1a6

    .line 432
    :cond_188
    iget v2, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->faultBigWidth:I

    add-int/2addr v1, v2

    invoke-virtual {p0}, Landroid/widget/RelativeLayout;->getWidth()I

    move-result v2

    if-le v1, v2, :cond_1a6

    .line 433
    iget v1, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->faultBigLeft:I

    iget v2, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->faultBigWidth:I

    add-int/2addr v1, v2

    invoke-virtual {p0}, Landroid/widget/RelativeLayout;->getWidth()I

    move-result v2

    sub-int/2addr v1, v2

    neg-int v1, v1

    add-int/2addr v8, v1

    .line 434
    invoke-virtual {p0}, Landroid/widget/RelativeLayout;->getWidth()I

    move-result v1

    iget v2, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->faultBigWidth:I

    sub-int/2addr v1, v2

    iput v1, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->faultBigLeft:I

    .line 436
    :cond_1a6
    :goto_1a6
    iget-object v1, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->faultBigCardLayout:Landroid/widget/FrameLayout;

    invoke-virtual {v1, v8}, Landroid/widget/FrameLayout;->offsetLeftAndRight(I)V

    goto/16 :goto_2ef

    .line 438
    :cond_1ad
    iput-boolean v3, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->isFaultBigLayoutDragging:Z

    goto/16 :goto_2ef

    .line 440
    :cond_1b1
    iget-boolean v6, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->shouldIntercept:Z

    if-eqz v6, :cond_2ef

    .line 441
    iget v6, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->mMotionCorrection:I

    sub-int/2addr v7, v6

    .line 442
    iget v6, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->mLastY:I

    if-eq v6, v2, :cond_1be

    sub-int v7, v1, v6

    .line 443
    :cond_1be
    iput v1, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->mLastY:I

    if-gez v7, :cond_1c5

    .line 445
    iput v5, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->moveDirection:I

    goto :goto_1c7

    .line 447
    :cond_1c5
    iput v4, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->moveDirection:I

    .line 450
    :goto_1c7
    invoke-virtual {p0, v7, v4}, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->trackMotionScroll(IZ)Z

    goto/16 :goto_2ef

    .line 455
    :cond_1cc
    iget-boolean v2, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->isTbtBigCardDragging:Z

    const-wide/16 v6, 0xc8

    if-eqz v2, :cond_220

    .line 456
    iget-object v2, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->tbtHMoveAnim:Landroid/animation/ValueAnimator;

    if-eqz v2, :cond_1d9

    .line 457
    invoke-virtual {v2}, Landroid/animation/ValueAnimator;->cancel()V

    .line 459
    :cond_1d9
    iget v2, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->tbtBigLeft:I

    invoke-virtual {p0}, Landroid/widget/RelativeLayout;->getWidth()I

    move-result v8

    div-int/2addr v8, v5

    iget v9, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->tbtBigWidth:I

    div-int/2addr v9, v5

    sub-int/2addr v8, v9

    if-ge v2, v8, :cond_1f5

    new-array v2, v5, [I

    .line 460
    iget v5, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->tbtBigLeft:I

    aput v5, v2, v3

    aput v3, v2, v4

    invoke-static {v2}, Landroid/animation/ValueAnimator;->ofInt([I)Landroid/animation/ValueAnimator;

    move-result-object v2

    iput-object v2, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->tbtHMoveAnim:Landroid/animation/ValueAnimator;

    goto :goto_20a

    :cond_1f5
    new-array v2, v5, [I

    .line 462
    iget v5, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->tbtBigLeft:I

    aput v5, v2, v3

    invoke-virtual {p0}, Landroid/widget/RelativeLayout;->getWidth()I

    move-result v5

    iget v8, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->tbtBigWidth:I

    sub-int/2addr v5, v8

    aput v5, v2, v4

    invoke-static {v2}, Landroid/animation/ValueAnimator;->ofInt([I)Landroid/animation/ValueAnimator;

    move-result-object v2

    iput-object v2, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->tbtHMoveAnim:Landroid/animation/ValueAnimator;

    .line 464
    :goto_20a
    iget-object v2, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->tbtHMoveAnim:Landroid/animation/ValueAnimator;

    new-instance v5, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout$1;

    invoke-direct {v5, p0}, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout$1;-><init>(Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;)V

    invoke-virtual {v2, v5}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 473
    iget-object v2, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->tbtHMoveAnim:Landroid/animation/ValueAnimator;

    invoke-virtual {v2, v6, v7}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 474
    iget-object v2, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->tbtHMoveAnim:Landroid/animation/ValueAnimator;

    invoke-virtual {v2}, Landroid/animation/ValueAnimator;->start()V

    goto/16 :goto_29c

    .line 475
    :cond_220
    iget-boolean v2, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->isFaultBigLayoutDragging:Z

    if-eqz v2, :cond_274

    .line 476
    iget-object v2, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->faultHMoveAnim:Landroid/animation/ValueAnimator;

    if-eqz v2, :cond_22b

    .line 477
    invoke-virtual {v2}, Landroid/animation/ValueAnimator;->cancel()V

    .line 479
    :cond_22b
    iget v2, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->faultBigLeft:I

    invoke-virtual {p0}, Landroid/widget/RelativeLayout;->getWidth()I

    move-result v8

    div-int/2addr v8, v5

    iget v9, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->faultBigWidth:I

    div-int/2addr v9, v5

    sub-int/2addr v8, v9

    const/16 v9, 0x20

    if-ge v2, v8, :cond_249

    new-array v2, v5, [I

    .line 480
    iget v5, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->faultBigLeft:I

    aput v5, v2, v3

    aput v9, v2, v4

    invoke-static {v2}, Landroid/animation/ValueAnimator;->ofInt([I)Landroid/animation/ValueAnimator;

    move-result-object v2

    iput-object v2, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->faultHMoveAnim:Landroid/animation/ValueAnimator;

    goto :goto_25f

    :cond_249
    new-array v2, v5, [I

    .line 482
    iget v5, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->faultBigLeft:I

    aput v5, v2, v3

    invoke-virtual {p0}, Landroid/widget/RelativeLayout;->getWidth()I

    move-result v5

    iget v8, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->faultBigWidth:I

    sub-int/2addr v5, v8

    sub-int/2addr v5, v9

    aput v5, v2, v4

    invoke-static {v2}, Landroid/animation/ValueAnimator;->ofInt([I)Landroid/animation/ValueAnimator;

    move-result-object v2

    iput-object v2, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->faultHMoveAnim:Landroid/animation/ValueAnimator;

    .line 484
    :goto_25f
    iget-object v2, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->faultHMoveAnim:Landroid/animation/ValueAnimator;

    new-instance v5, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout$2;

    invoke-direct {v5, p0}, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout$2;-><init>(Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;)V

    invoke-virtual {v2, v5}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 493
    iget-object v2, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->faultHMoveAnim:Landroid/animation/ValueAnimator;

    invoke-virtual {v2, v6, v7}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 494
    iget-object v2, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->faultHMoveAnim:Landroid/animation/ValueAnimator;

    invoke-virtual {v2}, Landroid/animation/ValueAnimator;->start()V

    goto :goto_29c

    .line 495
    :cond_274
    iget-boolean v2, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->shouldIntercept:Z

    if-eqz v2, :cond_29c

    .line 496
    iget-object v2, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->mVelocityTracker:Landroid/view/VelocityTracker;

    const/16 v5, 0x3e8

    iget v6, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->mMaximumVelocity:I

    int-to-float v6, v6

    invoke-virtual {v2, v5, v6}, Landroid/view/VelocityTracker;->computeCurrentVelocity(IF)V

    .line 497
    iget-object v2, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->mVelocityTracker:Landroid/view/VelocityTracker;

    iget v5, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->mActivePointerId:I

    invoke-virtual {v2, v5}, Landroid/view/VelocityTracker;->getYVelocity(I)F

    move-result v2

    float-to-int v2, v2

    .line 499
    iget-object v5, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->mFlingRunnable:Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout$FlingRunnable;

    if-nez v5, :cond_296

    .line 500
    new-instance v5, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout$FlingRunnable;

    invoke-direct {v5, p0, v1}, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout$FlingRunnable;-><init>(Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout$1;)V

    iput-object v5, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->mFlingRunnable:Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout$FlingRunnable;

    .line 502
    :cond_296
    iget-object v5, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->mFlingRunnable:Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout$FlingRunnable;

    neg-int v2, v2

    invoke-virtual {v5, v2}, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout$FlingRunnable;->start(I)V

    .line 505
    :cond_29c
    :goto_29c
    iget-object v2, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->mVelocityTracker:Landroid/view/VelocityTracker;

    if-eqz v2, :cond_2a5

    .line 506
    invoke-virtual {v2}, Landroid/view/VelocityTracker;->recycle()V

    .line 507
    iput-object v1, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->mVelocityTracker:Landroid/view/VelocityTracker;

    .line 509
    :cond_2a5
    iput v3, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->moveDirection:I

    goto :goto_2ef

    .line 363
    :cond_2a8
    iput v3, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->moveDirection:I

    .line 364
    invoke-virtual {p1, v3}, Landroid/view/MotionEvent;->getPointerId(I)I

    move-result v5

    iput v5, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->mActivePointerId:I

    .line 365
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v5

    float-to-int v5, v5

    iput v5, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->mMotionDownX:I

    .line 366
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v5

    float-to-int v5, v5

    iput v5, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->mMotionDownY:I

    .line 367
    iput v2, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->mLastY:I

    .line 368
    iput v2, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->mLastX:I

    .line 370
    iget-object v2, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->mFlingRunnable:Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout$FlingRunnable;

    if-nez v2, :cond_2cd

    .line 371
    new-instance v2, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout$FlingRunnable;

    invoke-direct {v2, p0, v1}, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout$FlingRunnable;-><init>(Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout$1;)V

    iput-object v2, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->mFlingRunnable:Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout$FlingRunnable;

    .line 373
    :cond_2cd
    iget-object v1, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->mFlingRunnable:Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout$FlingRunnable;

    invoke-virtual {v1}, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout$FlingRunnable;->isFinished()Z

    move-result v1

    if-nez v1, :cond_2ef

    .line 374
    iput-boolean v4, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->shouldIntercept:Z

    .line 375
    iput v3, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->mMotionCorrection:I

    .line 376
    iget-object v1, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->mainHandler:Landroid/os/Handler;

    iget-object v2, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->mFlingRunnable:Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout$FlingRunnable;

    invoke-virtual {v1, v2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 377
    iget-object v1, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->mFlingRunnable:Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout$FlingRunnable;

    invoke-static {v1}, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout$FlingRunnable;->access$100(Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout$FlingRunnable;)Landroid/widget/Scroller;

    move-result-object v1

    invoke-virtual {v1}, Landroid/widget/Scroller;->abortAnimation()V

    .line 378
    invoke-direct {p0, v4}, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->requestParentDisallowInterceptTouchEvent(Z)V

    .line 379
    invoke-virtual {p0}, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->requestLayout()V

    .line 532
    :cond_2ef
    :goto_2ef
    invoke-super {p0, p1}, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z

    if-nez v0, :cond_338

    .line 534
    iget p1, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->mMotionDownX:I

    iget v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->tbtBigLeft:I

    if-le p1, v0, :cond_314

    iget v1, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->tbtBigWidth:I

    add-int/2addr v0, v1

    if-ge p1, v0, :cond_314

    iget p1, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->mMotionDownY:I

    iget v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->tbtBigTop:I

    if-le p1, v0, :cond_314

    iget v1, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->tbtBigHeight:I

    add-int/2addr v0, v1

    if-ge p1, v0, :cond_314

    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->tbtBigCardLayout:Landroid/widget/FrameLayout;

    .line 536
    invoke-virtual {p1}, Landroid/widget/FrameLayout;->getVisibility()I

    move-result p1

    if-nez p1, :cond_314

    move p1, v4

    goto :goto_315

    :cond_314
    move p1, v3

    :goto_315
    iput-boolean p1, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->downInTbtBigArea:Z

    .line 537
    iget p1, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->mMotionDownX:I

    iget v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->faultBigLeft:I

    if-le p1, v0, :cond_336

    iget v1, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->faultBigWidth:I

    add-int/2addr v0, v1

    if-ge p1, v0, :cond_336

    iget p1, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->mMotionDownY:I

    iget v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->faultBigTop:I

    if-le p1, v0, :cond_336

    iget v1, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->faultBigHeight:I

    add-int/2addr v0, v1

    if-ge p1, v0, :cond_336

    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->faultBigCardLayout:Landroid/widget/FrameLayout;

    .line 539
    invoke-virtual {p1}, Landroid/widget/FrameLayout;->getVisibility()I

    move-result p1

    if-nez p1, :cond_336

    move v3, v4

    :cond_336
    iput-boolean v3, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->downInFaultBigArea:Z

    :cond_338
    return v4
.end method

.method protected drawChild(Landroid/graphics/Canvas;Landroid/view/View;J)Z
    .registers 26

    move-object/from16 v0, p0

    move-object/from16 v9, p1

    .line 104
    invoke-virtual/range {p0 .. p0}, Landroid/widget/RelativeLayout;->getContext()Landroid/content/Context;

    move-result-object v1

    const/4 v10, 0x0

    const-string v2, "persist.hozon.car.activation"

    invoke-static {v1, v2, v10}, Lcom/hozonauto/commonbase/utils/SystemPropertyUtils;->getBoolean(Landroid/content/Context;Ljava/lang/String;Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    if-nez v1, :cond_1a

    .line 106
    invoke-super/range {p0 .. p4}, Landroid/widget/RelativeLayout;->drawChild(Landroid/graphics/Canvas;Landroid/view/View;J)Z

    move-result v1

    return v1

    .line 108
    :cond_1a
    iget-object v1, v0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->vcWidgetButtonLayout:Landroid/widget/FrameLayout;

    move-object/from16 v11, p2

    if-ne v11, v1, :cond_343

    .line 109
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->save()I

    const/4 v1, 0x0

    .line 110
    invoke-virtual {v9, v1, v1}, Landroid/graphics/Canvas;->translate(FF)V

    .line 111
    invoke-virtual/range {p0 .. p0}, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->getCurrentVisualPage()I

    move-result v1

    .line 112
    sget v2, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;->isSmallCard:I

    sget v3, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;->BIG_CARD_HANDLER_LEFT:I

    if-eq v2, v3, :cond_37

    sget v2, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;->isSmallCard:I

    sget v3, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;->BIG_CARD_HANDLER_RIGHT:I

    if-ne v2, v3, :cond_340

    :cond_37
    const-string v14, "\u8d5b\u9053\u6a21\u5f0f"

    const-string v15, "\u5a92\u4f53"

    const v8, 0x7f050245

    const-string v2, "\u8f66\u8f86"

    const v7, 0x7f060ea2

    const v6, 0x7f050574

    const/4 v5, 0x1

    const v4, 0x7f050575

    const v12, 0x7f050573

    const v13, 0x44bb8000    # 1500.0f

    if-nez v1, :cond_140

    .line 115
    iget-object v1, v0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->paint:Landroid/graphics/Paint;

    invoke-virtual/range {p0 .. p0}, Landroid/widget/RelativeLayout;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-static {v3, v6}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v3

    invoke-virtual {v1, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 116
    iget-object v1, v0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->paint:Landroid/graphics/Paint;

    invoke-virtual {v1, v5}, Landroid/graphics/Paint;->setFakeBoldText(Z)V

    .line 117
    iget-object v1, v0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->paint:Landroid/graphics/Paint;

    invoke-virtual/range {p0 .. p0}, Landroid/widget/RelativeLayout;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3, v7}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v3

    invoke-virtual {v1, v3}, Landroid/graphics/Paint;->setTextSize(F)V

    const v1, 0x44278000    # 670.0f

    .line 118
    iget-object v3, v0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->paint:Landroid/graphics/Paint;

    invoke-virtual {v9, v2, v13, v1, v3}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 119
    iget-object v1, v0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->paint:Landroid/graphics/Paint;

    invoke-virtual/range {p0 .. p0}, Landroid/widget/RelativeLayout;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-static {v2, v8}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    const v2, 0x44bd6000    # 1515.0f

    const v3, 0x441f8000    # 638.0f

    const v5, 0x44be6000    # 1523.0f

    const v6, 0x44278000    # 670.0f

    const/high16 v7, 0x41000000    # 8.0f

    const/high16 v8, 0x41000000    # 8.0f

    .line 120
    iget-object v1, v0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->paint:Landroid/graphics/Paint;

    move-object/from16 v18, v1

    move-object/from16 v1, p1

    const v13, 0x7f060e9e

    move v4, v5

    move v5, v6

    move v6, v7

    move v7, v8

    move-object/from16 v8, v18

    invoke-virtual/range {v1 .. v8}, Landroid/graphics/Canvas;->drawRoundRect(FFFFFFLandroid/graphics/Paint;)V

    .line 122
    iget-object v1, v0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->paint:Landroid/graphics/Paint;

    invoke-virtual/range {p0 .. p0}, Landroid/widget/RelativeLayout;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-static {v2, v12}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 123
    iget-object v1, v0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->paint:Landroid/graphics/Paint;

    invoke-virtual {v1, v10}, Landroid/graphics/Paint;->setFakeBoldText(Z)V

    .line 124
    iget-object v1, v0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->paint:Landroid/graphics/Paint;

    invoke-virtual/range {p0 .. p0}, Landroid/widget/RelativeLayout;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2, v13}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 125
    iget-object v1, v0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->paint:Landroid/graphics/Paint;

    const v2, 0x4432c000    # 715.0f

    const v3, 0x44bb8000    # 1500.0f

    invoke-virtual {v9, v15, v3, v2, v1}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 126
    iget-object v1, v0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->paint:Landroid/graphics/Paint;

    invoke-virtual/range {p0 .. p0}, Landroid/widget/RelativeLayout;->getContext()Landroid/content/Context;

    move-result-object v2

    const v15, 0x7f050575

    invoke-static {v2, v15}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    const v2, 0x44bd6000    # 1515.0f

    const/high16 v3, 0x442c0000    # 688.0f

    const v4, 0x44be6000    # 1523.0f

    const/high16 v5, 0x44340000    # 720.0f

    const/high16 v6, 0x41000000    # 8.0f

    const/high16 v7, 0x41000000    # 8.0f

    .line 127
    iget-object v8, v0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->paint:Landroid/graphics/Paint;

    move-object/from16 v1, p1

    invoke-virtual/range {v1 .. v8}, Landroid/graphics/Canvas;->drawRoundRect(FFFFFFLandroid/graphics/Paint;)V

    .line 129
    iget-object v1, v0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->paint:Landroid/graphics/Paint;

    invoke-virtual/range {p0 .. p0}, Landroid/widget/RelativeLayout;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-static {v2, v12}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 130
    iget-object v1, v0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->paint:Landroid/graphics/Paint;

    invoke-virtual {v1, v10}, Landroid/graphics/Paint;->setFakeBoldText(Z)V

    .line 131
    iget-object v1, v0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->paint:Landroid/graphics/Paint;

    invoke-virtual/range {p0 .. p0}, Landroid/widget/RelativeLayout;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2, v13}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 132
    iget-object v1, v0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->paint:Landroid/graphics/Paint;

    const v2, 0x443ec000    # 763.0f

    const v3, 0x44bb8000    # 1500.0f

    invoke-virtual {v9, v14, v3, v2, v1}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 133
    iget-object v1, v0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->paint:Landroid/graphics/Paint;

    invoke-virtual/range {p0 .. p0}, Landroid/widget/RelativeLayout;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-static {v2, v15}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    const v2, 0x44bd6000    # 1515.0f

    const v3, 0x44384000    # 737.0f

    const v5, 0x44418000    # 774.0f

    .line 134
    iget-object v8, v0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->paint:Landroid/graphics/Paint;

    move-object/from16 v1, p1

    invoke-virtual/range {v1 .. v8}, Landroid/graphics/Canvas;->drawRoundRect(FFFFFFLandroid/graphics/Paint;)V

    goto/16 :goto_340

    :cond_140
    const v13, 0x7f060e9e

    const v3, 0x44258000    # 662.0f

    if-ne v1, v5, :cond_245

    .line 136
    iget-object v1, v0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->paint:Landroid/graphics/Paint;

    invoke-virtual/range {p0 .. p0}, Landroid/widget/RelativeLayout;->getContext()Landroid/content/Context;

    move-result-object v5

    invoke-static {v5, v12}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v5

    invoke-virtual {v1, v5}, Landroid/graphics/Paint;->setColor(I)V

    .line 137
    iget-object v1, v0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->paint:Landroid/graphics/Paint;

    invoke-virtual {v1, v10}, Landroid/graphics/Paint;->setFakeBoldText(Z)V

    .line 138
    iget-object v1, v0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->paint:Landroid/graphics/Paint;

    invoke-virtual/range {p0 .. p0}, Landroid/widget/RelativeLayout;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    invoke-virtual {v5, v13}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v5

    invoke-virtual {v1, v5}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 139
    iget-object v1, v0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->paint:Landroid/graphics/Paint;

    const v5, 0x44bb8000    # 1500.0f

    invoke-virtual {v9, v2, v5, v3, v1}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 140
    iget-object v1, v0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->paint:Landroid/graphics/Paint;

    invoke-virtual/range {p0 .. p0}, Landroid/widget/RelativeLayout;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-static {v2, v4}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    const v2, 0x44bd6000    # 1515.0f

    const v3, 0x441f8000    # 638.0f

    const v5, 0x44be6000    # 1523.0f

    const v17, 0x44278000    # 670.0f

    const/high16 v18, 0x41000000    # 8.0f

    const/high16 v19, 0x41000000    # 8.0f

    .line 141
    iget-object v1, v0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->paint:Landroid/graphics/Paint;

    move-object/from16 v20, v1

    move-object/from16 v1, p1

    move v4, v5

    const/4 v13, 0x1

    move/from16 v5, v17

    move v10, v6

    move/from16 v6, v18

    move v12, v7

    move/from16 v7, v19

    move-object/from16 v8, v20

    invoke-virtual/range {v1 .. v8}, Landroid/graphics/Canvas;->drawRoundRect(FFFFFFLandroid/graphics/Paint;)V

    .line 143
    iget-object v1, v0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->paint:Landroid/graphics/Paint;

    invoke-virtual/range {p0 .. p0}, Landroid/widget/RelativeLayout;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-static {v2, v10}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 144
    iget-object v1, v0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->paint:Landroid/graphics/Paint;

    invoke-virtual {v1, v13}, Landroid/graphics/Paint;->setFakeBoldText(Z)V

    .line 145
    iget-object v1, v0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->paint:Landroid/graphics/Paint;

    invoke-virtual/range {p0 .. p0}, Landroid/widget/RelativeLayout;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2, v12}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setTextSize(F)V

    const v1, 0x44334000    # 717.0f

    .line 146
    iget-object v2, v0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->paint:Landroid/graphics/Paint;

    const v3, 0x44bb8000    # 1500.0f

    invoke-virtual {v9, v15, v3, v1, v2}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 147
    iget-object v1, v0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->paint:Landroid/graphics/Paint;

    invoke-virtual/range {p0 .. p0}, Landroid/widget/RelativeLayout;->getContext()Landroid/content/Context;

    move-result-object v2

    const v8, 0x7f050245

    invoke-static {v2, v8}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    const v2, 0x44bd6000    # 1515.0f

    const/high16 v3, 0x442c0000    # 688.0f

    const v4, 0x44be6000    # 1523.0f

    const/high16 v5, 0x44340000    # 720.0f

    const/high16 v6, 0x41000000    # 8.0f

    const/high16 v7, 0x41000000    # 8.0f

    .line 148
    iget-object v8, v0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->paint:Landroid/graphics/Paint;

    move-object/from16 v1, p1

    invoke-virtual/range {v1 .. v8}, Landroid/graphics/Canvas;->drawRoundRect(FFFFFFLandroid/graphics/Paint;)V

    .line 150
    iget-object v1, v0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->paint:Landroid/graphics/Paint;

    invoke-virtual/range {p0 .. p0}, Landroid/widget/RelativeLayout;->getContext()Landroid/content/Context;

    move-result-object v2

    const v3, 0x7f050573

    invoke-static {v2, v3}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 151
    iget-object v1, v0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->paint:Landroid/graphics/Paint;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setFakeBoldText(Z)V

    .line 152
    iget-object v1, v0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->paint:Landroid/graphics/Paint;

    invoke-virtual/range {p0 .. p0}, Landroid/widget/RelativeLayout;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f060e9e

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 153
    iget-object v1, v0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->paint:Landroid/graphics/Paint;

    const v2, 0x443ec000    # 763.0f

    const v3, 0x44bb8000    # 1500.0f

    invoke-virtual {v9, v14, v3, v2, v1}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 154
    iget-object v1, v0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->paint:Landroid/graphics/Paint;

    invoke-virtual/range {p0 .. p0}, Landroid/widget/RelativeLayout;->getContext()Landroid/content/Context;

    move-result-object v2

    const v7, 0x7f050575

    invoke-static {v2, v7}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    const v2, 0x44bd6000    # 1515.0f

    const v3, 0x44384000    # 737.0f

    const v5, 0x44418000    # 774.0f

    const/high16 v7, 0x41000000    # 8.0f

    .line 155
    iget-object v8, v0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->paint:Landroid/graphics/Paint;

    move-object/from16 v1, p1

    invoke-virtual/range {v1 .. v8}, Landroid/graphics/Canvas;->drawRoundRect(FFFFFFLandroid/graphics/Paint;)V

    goto/16 :goto_340

    :cond_245
    move v13, v5

    move v10, v6

    move v12, v7

    move v7, v4

    const/4 v4, 0x2

    if-ne v1, v4, :cond_340

    .line 157
    iget-object v1, v0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->paint:Landroid/graphics/Paint;

    invoke-virtual/range {p0 .. p0}, Landroid/widget/RelativeLayout;->getContext()Landroid/content/Context;

    move-result-object v4

    const v5, 0x7f050573

    invoke-static {v4, v5}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v4

    invoke-virtual {v1, v4}, Landroid/graphics/Paint;->setColor(I)V

    .line 158
    iget-object v1, v0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->paint:Landroid/graphics/Paint;

    const/4 v4, 0x0

    invoke-virtual {v1, v4}, Landroid/graphics/Paint;->setFakeBoldText(Z)V

    .line 159
    iget-object v1, v0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->paint:Landroid/graphics/Paint;

    invoke-virtual/range {p0 .. p0}, Landroid/widget/RelativeLayout;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    const v5, 0x7f060e9e

    invoke-virtual {v4, v5}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v4

    invoke-virtual {v1, v4}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 160
    iget-object v1, v0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->paint:Landroid/graphics/Paint;

    const v4, 0x44bb8000    # 1500.0f

    invoke-virtual {v9, v2, v4, v3, v1}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 161
    iget-object v1, v0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->paint:Landroid/graphics/Paint;

    invoke-virtual/range {p0 .. p0}, Landroid/widget/RelativeLayout;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-static {v2, v7}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    const v2, 0x44bd6000    # 1515.0f

    const v3, 0x441f8000    # 638.0f

    const v4, 0x44be6000    # 1523.0f

    const v5, 0x44278000    # 670.0f

    const/high16 v6, 0x41000000    # 8.0f

    const/high16 v16, 0x41000000    # 8.0f

    .line 162
    iget-object v1, v0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->paint:Landroid/graphics/Paint;

    move-object/from16 v19, v1

    move-object/from16 v1, p1

    move v12, v7

    move/from16 v7, v16

    move-object/from16 v8, v19

    invoke-virtual/range {v1 .. v8}, Landroid/graphics/Canvas;->drawRoundRect(FFFFFFLandroid/graphics/Paint;)V

    .line 164
    iget-object v1, v0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->paint:Landroid/graphics/Paint;

    invoke-virtual/range {p0 .. p0}, Landroid/widget/RelativeLayout;->getContext()Landroid/content/Context;

    move-result-object v2

    const v3, 0x7f050573

    invoke-static {v2, v3}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 165
    iget-object v1, v0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->paint:Landroid/graphics/Paint;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setFakeBoldText(Z)V

    .line 166
    iget-object v1, v0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->paint:Landroid/graphics/Paint;

    invoke-virtual/range {p0 .. p0}, Landroid/widget/RelativeLayout;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f060e9e

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 167
    iget-object v1, v0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->paint:Landroid/graphics/Paint;

    const v2, 0x4432c000    # 715.0f

    const v3, 0x44bb8000    # 1500.0f

    invoke-virtual {v9, v15, v3, v2, v1}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 168
    iget-object v1, v0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->paint:Landroid/graphics/Paint;

    invoke-virtual/range {p0 .. p0}, Landroid/widget/RelativeLayout;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-static {v2, v12}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    const v2, 0x44bd6000    # 1515.0f

    const/high16 v3, 0x442c0000    # 688.0f

    const/high16 v5, 0x44340000    # 720.0f

    const/high16 v7, 0x41000000    # 8.0f

    .line 169
    iget-object v8, v0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->paint:Landroid/graphics/Paint;

    move-object/from16 v1, p1

    invoke-virtual/range {v1 .. v8}, Landroid/graphics/Canvas;->drawRoundRect(FFFFFFLandroid/graphics/Paint;)V

    .line 171
    iget-object v1, v0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->paint:Landroid/graphics/Paint;

    invoke-virtual/range {p0 .. p0}, Landroid/widget/RelativeLayout;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-static {v2, v10}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 172
    iget-object v1, v0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->paint:Landroid/graphics/Paint;

    invoke-virtual {v1, v13}, Landroid/graphics/Paint;->setFakeBoldText(Z)V

    .line 173
    iget-object v1, v0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->paint:Landroid/graphics/Paint;

    invoke-virtual/range {p0 .. p0}, Landroid/widget/RelativeLayout;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f060ea2

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setTextSize(F)V

    const v1, 0x44408000    # 770.0f

    .line 174
    iget-object v2, v0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->paint:Landroid/graphics/Paint;

    const v3, 0x44bb8000    # 1500.0f

    invoke-virtual {v9, v14, v3, v1, v2}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 175
    iget-object v1, v0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->paint:Landroid/graphics/Paint;

    invoke-virtual/range {p0 .. p0}, Landroid/widget/RelativeLayout;->getContext()Landroid/content/Context;

    move-result-object v2

    const v3, 0x7f050245

    invoke-static {v2, v3}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    const v2, 0x44bd6000    # 1515.0f

    const v3, 0x44384000    # 737.0f

    const v5, 0x44418000    # 774.0f

    .line 176
    iget-object v8, v0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->paint:Landroid/graphics/Paint;

    move-object/from16 v1, p1

    invoke-virtual/range {v1 .. v8}, Landroid/graphics/Canvas;->drawRoundRect(FFFFFFLandroid/graphics/Paint;)V

    .line 179
    :cond_340
    :goto_340
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->restore()V

    .line 181
    :cond_343
    invoke-super/range {p0 .. p4}, Landroid/widget/RelativeLayout;->drawChild(Landroid/graphics/Canvas;Landroid/view/View;J)Z

    move-result v1

    return v1
.end method

.method public getCurrentVisualPage()I
    .registers 7

    .line 599
    iget v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->currentPage:I

    const/4 v1, 0x0

    const/4 v2, 0x2

    const/4 v3, 0x1

    if-nez v0, :cond_1b

    .line 601
    invoke-virtual {p0, v1}, Landroid/widget/RelativeLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v4

    iget-object v5, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->mediaContainerLayout:Landroid/view/ViewGroup;

    if-ne v4, v5, :cond_11

    :goto_f
    move v0, v3

    goto :goto_44

    .line 603
    :cond_11
    invoke-virtual {p0, v1}, Landroid/widget/RelativeLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    iget-object v3, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->widgetContainerLayout:Landroid/view/ViewGroup;

    if-ne v1, v3, :cond_44

    :goto_19
    move v0, v2

    goto :goto_44

    :cond_1b
    if-ne v0, v3, :cond_30

    .line 607
    invoke-virtual {p0, v3}, Landroid/widget/RelativeLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v4

    iget-object v5, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->mainActivityConstraint:Landroid/view/ViewGroup;

    if-ne v4, v5, :cond_27

    :goto_25
    move v0, v1

    goto :goto_44

    .line 609
    :cond_27
    invoke-virtual {p0, v3}, Landroid/widget/RelativeLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    iget-object v3, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->widgetContainerLayout:Landroid/view/ViewGroup;

    if-ne v1, v3, :cond_44

    goto :goto_19

    :cond_30
    if-ne v0, v2, :cond_44

    .line 613
    invoke-virtual {p0, v2}, Landroid/widget/RelativeLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v4

    iget-object v5, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->mainActivityConstraint:Landroid/view/ViewGroup;

    if-ne v4, v5, :cond_3b

    goto :goto_25

    .line 615
    :cond_3b
    invoke-virtual {p0, v2}, Landroid/widget/RelativeLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    iget-object v2, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->mediaContainerLayout:Landroid/view/ViewGroup;

    if-ne v1, v2, :cond_44

    goto :goto_f

    :cond_44
    :goto_44
    return v0
.end method

.method protected onAttachedToWindow()V
    .registers 2

    .line 87
    invoke-super {p0}, Landroid/widget/RelativeLayout;->onAttachedToWindow()V

    .line 88
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object v0

    invoke-virtual {v0, p0}, Lorg/greenrobot/eventbus/EventBus;->register(Ljava/lang/Object;)V

    return-void
.end method

.method protected onConfigurationChanged(Landroid/content/res/Configuration;)V
    .registers 2

    .line 631
    invoke-super {p0, p1}, Landroid/widget/RelativeLayout;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    .line 632
    invoke-virtual {p0}, Landroid/widget/RelativeLayout;->invalidate()V

    return-void
.end method

.method protected onDetachedFromWindow()V
    .registers 2

    .line 93
    invoke-super {p0}, Landroid/widget/RelativeLayout;->onDetachedFromWindow()V

    .line 94
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object v0

    invoke-virtual {v0, p0}, Lorg/greenrobot/eventbus/EventBus;->unregister(Ljava/lang/Object;)V

    return-void
.end method

.method protected onFinishInflate()V
    .registers 2

    .line 76
    invoke-super {p0}, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;->onFinishInflate()V

    const v0, 0x7f0901ee

    .line 77
    invoke-virtual {p0, v0}, Landroid/widget/RelativeLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    iput-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->mainActivityConstraint:Landroid/view/ViewGroup;

    const v0, 0x7f090205

    .line 78
    invoke-virtual {p0, v0}, Landroid/widget/RelativeLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    iput-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->mediaContainerLayout:Landroid/view/ViewGroup;

    const v0, 0x7f0903b2

    .line 79
    invoke-virtual {p0, v0}, Landroid/widget/RelativeLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    iput-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->widgetContainerLayout:Landroid/view/ViewGroup;

    const v0, 0x7f0903a3

    .line 80
    invoke-virtual {p0, v0}, Landroid/widget/RelativeLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/FrameLayout;

    iput-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->vcWidgetButtonLayout:Landroid/widget/FrameLayout;

    const v0, 0x7f090307

    .line 81
    invoke-virtual {p0, v0}, Landroid/widget/RelativeLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/FrameLayout;

    iput-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->tbtBigCardLayout:Landroid/widget/FrameLayout;

    const v0, 0x7f090136

    .line 82
    invoke-virtual {p0, v0}, Landroid/widget/RelativeLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/FrameLayout;

    iput-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->faultBigCardLayout:Landroid/widget/FrameLayout;

    return-void
.end method

.method public onInterceptTouchEvent(Landroid/view/MotionEvent;)Z
    .registers 4

    .line 336
    sget v0, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;->isSmallCard:I

    sget v1, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;->SMALL_CARD:I

    if-ne v0, v1, :cond_b

    .line 337
    invoke-super {p0, p1}, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;->onInterceptTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1

    .line 339
    :cond_b
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result p1

    and-int/lit16 p1, p1, 0xff

    const/4 v0, 0x0

    if-eqz p1, :cond_15

    goto :goto_1b

    .line 342
    :cond_15
    iput-boolean v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->shouldIntercept:Z

    .line 343
    iput-boolean v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->isTbtBigCardDragging:Z

    .line 344
    iput-boolean v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->isFaultBigLayoutDragging:Z

    .line 347
    :goto_1b
    iget-boolean p1, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->shouldIntercept:Z

    if-nez p1, :cond_2f

    iget-boolean p1, p0, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;->isDragging:Z

    if-nez p1, :cond_2f

    iget-boolean p1, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->isTbtBigCardDragging:Z

    if-nez p1, :cond_2f

    iget-boolean p1, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->isFaultBigLayoutDragging:Z

    if-nez p1, :cond_2f

    iget-boolean p1, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->downInFaultBigArea:Z

    if-eqz p1, :cond_30

    :cond_2f
    const/4 v0, 0x1

    :cond_30
    return v0
.end method

.method protected onLayout(ZIIII)V
    .registers 11

    const/4 p1, 0x0

    move p2, p1

    .line 281
    :goto_2
    invoke-virtual {p0}, Landroid/widget/RelativeLayout;->getChildCount()I

    move-result p3

    const/16 p4, 0x8

    if-ge p2, p3, :cond_18

    .line 282
    invoke-virtual {p0, p2}, Landroid/widget/RelativeLayout;->getChildAt(I)Landroid/view/View;

    move-result-object p3

    .line 283
    invoke-virtual {p3}, Landroid/view/View;->getVisibility()I

    move-result p3

    if-eq p3, p4, :cond_15

    goto :goto_19

    :cond_15
    add-int/lit8 p2, p2, 0x1

    goto :goto_2

    :cond_18
    move p2, p1

    .line 288
    :goto_19
    invoke-virtual {p0, p2}, Landroid/widget/RelativeLayout;->getChildAt(I)Landroid/view/View;

    move-result-object p2

    invoke-virtual {p2}, Landroid/view/View;->getTop()I

    move-result p2

    .line 290
    iget p3, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->overridePage:I

    const/4 p5, -0x1

    if-eq p3, p5, :cond_30

    .line 291
    invoke-virtual {p0}, Landroid/widget/RelativeLayout;->getHeight()I

    move-result p2

    iget p3, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->overridePage:I

    mul-int/2addr p2, p3

    mul-int/2addr p2, p5

    .line 292
    iput p5, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->overridePage:I

    :cond_30
    move p3, p1

    .line 295
    :goto_31
    invoke-virtual {p0}, Landroid/widget/RelativeLayout;->getChildCount()I

    move-result p5

    if-ge p3, p5, :cond_da

    .line 296
    invoke-virtual {p0, p3}, Landroid/widget/RelativeLayout;->getChildAt(I)Landroid/view/View;

    move-result-object p5

    .line 297
    invoke-virtual {p5}, Landroid/view/View;->getVisibility()I

    move-result v0

    if-eq v0, p4, :cond_60

    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->vcWidgetButtonLayout:Landroid/widget/FrameLayout;

    if-eq p5, v0, :cond_60

    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->tbtBigCardLayout:Landroid/widget/FrameLayout;

    if-eq p5, v0, :cond_60

    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->faultBigCardLayout:Landroid/widget/FrameLayout;

    if-eq p5, v0, :cond_60

    .line 298
    invoke-virtual {p5}, Landroid/view/View;->getMeasuredWidth()I

    move-result v0

    invoke-virtual {p5}, Landroid/view/View;->getMeasuredHeight()I

    move-result v1

    add-int/2addr v1, p2

    invoke-virtual {p5, p1, p2, v0, v1}, Landroid/view/View;->layout(IIII)V

    .line 299
    invoke-virtual {p5}, Landroid/view/View;->getMeasuredHeight()I

    move-result p5

    add-int/2addr p2, p5

    goto/16 :goto_d6

    .line 300
    :cond_60
    invoke-virtual {p5}, Landroid/view/View;->getVisibility()I

    move-result v0

    if-eq v0, p4, :cond_9b

    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->vcWidgetButtonLayout:Landroid/widget/FrameLayout;

    if-ne p5, v0, :cond_9b

    .line 301
    invoke-virtual {p0}, Landroid/widget/RelativeLayout;->getMeasuredWidth()I

    move-result v0

    div-int/lit8 v0, v0, 0x2

    invoke-virtual {p5}, Landroid/view/View;->getMeasuredWidth()I

    move-result v1

    div-int/lit8 v1, v1, 0x2

    sub-int/2addr v0, v1

    invoke-virtual {p0}, Landroid/widget/RelativeLayout;->getMeasuredHeight()I

    move-result v1

    iget v2, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->bottomValue:I

    sub-int/2addr v1, v2

    invoke-virtual {p5}, Landroid/view/View;->getMeasuredHeight()I

    move-result v2

    sub-int/2addr v1, v2

    invoke-virtual {p0}, Landroid/widget/RelativeLayout;->getMeasuredWidth()I

    move-result v2

    div-int/lit8 v2, v2, 0x2

    invoke-virtual {p5}, Landroid/view/View;->getMeasuredWidth()I

    move-result v3

    div-int/lit8 v3, v3, 0x2

    add-int/2addr v2, v3

    .line 302
    invoke-virtual {p0}, Landroid/widget/RelativeLayout;->getMeasuredHeight()I

    move-result v3

    iget v4, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->bottomValue:I

    sub-int/2addr v3, v4

    .line 301
    invoke-virtual {p5, v0, v1, v2, v3}, Landroid/view/View;->layout(IIII)V

    goto :goto_d6

    .line 303
    :cond_9b
    invoke-virtual {p5}, Landroid/view/View;->getVisibility()I

    move-result v0

    if-eq v0, p4, :cond_b9

    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->tbtBigCardLayout:Landroid/widget/FrameLayout;

    if-ne p5, v0, :cond_b9

    .line 304
    iget v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->tbtBigLeft:I

    iget v1, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->tbtBigTop:I

    invoke-virtual {p5}, Landroid/view/View;->getMeasuredWidth()I

    move-result v2

    add-int/2addr v2, v0

    iget v3, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->tbtBigTop:I

    invoke-virtual {p5}, Landroid/view/View;->getMeasuredHeight()I

    move-result v4

    add-int/2addr v3, v4

    invoke-virtual {p5, v0, v1, v2, v3}, Landroid/view/View;->layout(IIII)V

    goto :goto_d6

    .line 305
    :cond_b9
    invoke-virtual {p5}, Landroid/view/View;->getVisibility()I

    move-result v0

    if-eq v0, p4, :cond_d6

    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->faultBigCardLayout:Landroid/widget/FrameLayout;

    if-ne p5, v0, :cond_d6

    .line 306
    iget v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->faultBigLeft:I

    iget v1, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->faultBigTop:I

    invoke-virtual {p5}, Landroid/view/View;->getMeasuredWidth()I

    move-result v2

    add-int/2addr v2, v0

    iget v3, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->faultBigTop:I

    invoke-virtual {p5}, Landroid/view/View;->getMeasuredHeight()I

    move-result v4

    add-int/2addr v3, v4

    invoke-virtual {p5, v0, v1, v2, v3}, Landroid/view/View;->layout(IIII)V

    :cond_d6
    :goto_d6
    add-int/lit8 p3, p3, 0x1

    goto/16 :goto_31

    .line 310
    :cond_da
    invoke-virtual {p0}, Landroid/widget/RelativeLayout;->getChildCount()I

    move-result p2

    add-int/lit8 p2, p2, -0x1

    :goto_e0
    if-ltz p2, :cond_119

    .line 311
    invoke-virtual {p0, p2}, Landroid/widget/RelativeLayout;->getChildAt(I)Landroid/view/View;

    move-result-object p3

    .line 312
    invoke-virtual {p3}, Landroid/view/View;->getVisibility()I

    move-result p5

    if-eq p5, p4, :cond_116

    iget-object p5, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->vcWidgetButtonLayout:Landroid/widget/FrameLayout;

    if-eq p3, p5, :cond_116

    iget-object p5, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->tbtBigCardLayout:Landroid/widget/FrameLayout;

    if-eq p3, p5, :cond_116

    iget-object p5, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->faultBigCardLayout:Landroid/widget/FrameLayout;

    if-eq p3, p5, :cond_116

    .line 313
    invoke-virtual {p3}, Landroid/view/View;->getTop()I

    move-result p2

    invoke-virtual {p3}, Landroid/view/View;->getBottom()I

    move-result p4

    if-eq p2, p4, :cond_119

    invoke-virtual {p3}, Landroid/view/View;->getBottom()I

    move-result p2

    invoke-virtual {p0}, Landroid/widget/RelativeLayout;->getHeight()I

    move-result p4

    if-ge p2, p4, :cond_119

    .line 314
    invoke-virtual {p0}, Landroid/widget/RelativeLayout;->getHeight()I

    move-result p1

    invoke-virtual {p3}, Landroid/view/View;->getBottom()I

    move-result p2

    sub-int/2addr p1, p2

    goto :goto_119

    :cond_116
    add-int/lit8 p2, p2, -0x1

    goto :goto_e0

    :cond_119
    :goto_119
    if-eqz p1, :cond_11e

    .line 320
    invoke-virtual {p0, p1}, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->tryOffsetChildrenTopAndBottom(I)V

    :cond_11e
    return-void
.end method

.method protected onMeasure(II)V
    .registers 8

    .line 243
    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result p1

    .line 244
    invoke-static {p2}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result p2

    .line 245
    invoke-virtual {p0, p1, p2}, Landroid/widget/RelativeLayout;->setMeasuredDimension(II)V

    const/4 v0, 0x0

    .line 246
    :goto_c
    invoke-virtual {p0}, Landroid/widget/RelativeLayout;->getChildCount()I

    move-result v1

    if-ge v0, v1, :cond_70

    .line 247
    invoke-virtual {p0, v0}, Landroid/widget/RelativeLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    .line 248
    invoke-virtual {v1}, Landroid/view/View;->getVisibility()I

    move-result v2

    const/16 v3, 0x8

    if-eq v2, v3, :cond_6d

    .line 249
    iget-object v2, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->vcWidgetButtonLayout:Landroid/widget/FrameLayout;

    const/high16 v3, 0x40000000    # 2.0f

    if-eq v1, v2, :cond_38

    iget-object v2, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->tbtBigCardLayout:Landroid/widget/FrameLayout;

    if-eq v1, v2, :cond_38

    iget-object v2, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->faultBigCardLayout:Landroid/widget/FrameLayout;

    if-eq v1, v2, :cond_38

    .line 250
    invoke-static {p1, v3}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v2

    .line 251
    invoke-static {p2, v3}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v3

    .line 250
    invoke-virtual {v1, v2, v3}, Landroid/view/View;->measure(II)V

    goto :goto_6d

    .line 253
    :cond_38
    iget-object v2, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->vcWidgetButtonLayout:Landroid/widget/FrameLayout;

    if-ne v1, v2, :cond_4a

    const/high16 v2, -0x80000000

    .line 254
    invoke-static {p1, v2}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v3

    .line 255
    invoke-static {p2, v2}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v2

    .line 254
    invoke-virtual {v1, v3, v2}, Landroid/view/View;->measure(II)V

    goto :goto_6d

    .line 256
    :cond_4a
    iget-object v2, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->tbtBigCardLayout:Landroid/widget/FrameLayout;

    if-ne v1, v2, :cond_5e

    .line 257
    iget v2, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->tbtBigWidth:I

    invoke-static {v2, v3}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v2

    iget v4, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->tbtBigHeight:I

    .line 258
    invoke-static {v4, v3}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v3

    .line 257
    invoke-virtual {v1, v2, v3}, Landroid/view/View;->measure(II)V

    goto :goto_6d

    .line 260
    :cond_5e
    iget v2, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->faultBigWidth:I

    invoke-static {v2, v3}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v2

    iget v4, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->faultBigHeight:I

    .line 261
    invoke-static {v4, v3}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v3

    .line 260
    invoke-virtual {v1, v2, v3}, Landroid/view/View;->measure(II)V

    :cond_6d
    :goto_6d
    add-int/lit8 v0, v0, 0x1

    goto :goto_c

    :cond_70
    return-void
.end method

.method public refreshSelf(Lcom/hozonauto/commonbase/bean/CardSizeChange40Bean;)V
    .registers 2
    .annotation runtime Lorg/greenrobot/eventbus/Subscribe;
        threadMode = .enum Lorg/greenrobot/eventbus/ThreadMode;->MAIN:Lorg/greenrobot/eventbus/ThreadMode;
    .end annotation

    .line 99
    invoke-virtual {p0}, Landroid/widget/RelativeLayout;->invalidate()V

    return-void
.end method

.method public requestLayout()V
    .registers 3

    .line 217
    invoke-super {p0}, Landroid/widget/RelativeLayout;->requestLayout()V

    .line 218
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->mFlingRunnable:Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout$FlingRunnable;

    if-nez v0, :cond_f

    .line 219
    new-instance v0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout$FlingRunnable;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout$FlingRunnable;-><init>(Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout$1;)V

    iput-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->mFlingRunnable:Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout$FlingRunnable;

    .line 223
    :cond_f
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->mFlingRunnable:Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout$FlingRunnable;

    invoke-static {v0}, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout$FlingRunnable;->access$100(Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout$FlingRunnable;)Landroid/widget/Scroller;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Scroller;->isFinished()Z

    move-result v0

    if-eqz v0, :cond_41

    invoke-direct {p0}, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->isMoving()Z

    move-result v0

    if-eqz v0, :cond_22

    goto :goto_41

    .line 226
    :cond_22
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->mainHandler:Landroid/os/Handler;

    if-eqz v0, :cond_2b

    .line 227
    iget-object v1, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->mFlingRunnable:Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout$FlingRunnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 229
    :cond_2b
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->mFlingRunnable:Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout$FlingRunnable;

    invoke-static {v0}, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout$FlingRunnable;->access$100(Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout$FlingRunnable;)Landroid/widget/Scroller;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Scroller;->abortAnimation()V

    .line 230
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->mFlingRunnable:Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout$FlingRunnable;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout$FlingRunnable;->updateCurrentPage(I)V

    .line 231
    iget v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->currentPage:I

    iput v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->overridePage:I

    .line 233
    invoke-virtual {p0}, Landroid/widget/RelativeLayout;->invalidate()V

    :cond_41
    :goto_41
    return-void
.end method

.method public setCardScrollChangeListener(Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout$ICardScrollChangeListener;)V
    .registers 2

    .line 823
    iput-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->cardScrollChangeListener:Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout$ICardScrollChangeListener;

    return-void
.end method

.method public setOverridePage(IZ)V
    .registers 5

    if-nez p2, :cond_7

    .line 188
    iget p2, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->currentPage:I

    if-ne p1, p2, :cond_7

    return-void

    .line 191
    :cond_7
    iget-object p2, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->mainActivityConstraint:Landroid/view/ViewGroup;

    invoke-virtual {p0, p2}, Landroid/widget/RelativeLayout;->detachViewFromParent(Landroid/view/View;)V

    .line 192
    iget-object p2, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->mediaContainerLayout:Landroid/view/ViewGroup;

    invoke-virtual {p0, p2}, Landroid/widget/RelativeLayout;->detachViewFromParent(Landroid/view/View;)V

    .line 193
    iget-object p2, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->widgetContainerLayout:Landroid/view/ViewGroup;

    invoke-virtual {p0, p2}, Landroid/widget/RelativeLayout;->detachViewFromParent(Landroid/view/View;)V

    .line 194
    iget-object p2, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->mainActivityConstraint:Landroid/view/ViewGroup;

    const/4 v0, 0x0

    invoke-virtual {p2}, Landroid/view/ViewGroup;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    invoke-virtual {p0, p2, v0, v1}, Landroid/widget/RelativeLayout;->attachViewToParent(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    .line 195
    iget-object p2, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->mediaContainerLayout:Landroid/view/ViewGroup;

    const/4 v0, 0x1

    invoke-virtual {p2}, Landroid/view/ViewGroup;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    invoke-virtual {p0, p2, v0, v1}, Landroid/widget/RelativeLayout;->attachViewToParent(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    .line 196
    iget-object p2, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->widgetContainerLayout:Landroid/view/ViewGroup;

    const/4 v0, 0x2

    invoke-virtual {p2}, Landroid/view/ViewGroup;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    invoke-virtual {p0, p2, v0, v1}, Landroid/widget/RelativeLayout;->attachViewToParent(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    .line 197
    iget-object p2, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->mFlingRunnable:Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout$FlingRunnable;

    if-nez p2, :cond_40

    .line 198
    new-instance p2, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout$FlingRunnable;

    const/4 v0, 0x0

    invoke-direct {p2, p0, v0}, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout$FlingRunnable;-><init>(Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout$1;)V

    iput-object p2, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->mFlingRunnable:Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout$FlingRunnable;

    .line 200
    :cond_40
    iget-object p2, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->mainHandler:Landroid/os/Handler;

    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->mFlingRunnable:Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout$FlingRunnable;

    invoke-virtual {p2, v0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 201
    iget-object p2, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->mFlingRunnable:Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout$FlingRunnable;

    invoke-static {p2}, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout$FlingRunnable;->access$100(Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout$FlingRunnable;)Landroid/widget/Scroller;

    move-result-object p2

    invoke-virtual {p2}, Landroid/widget/Scroller;->abortAnimation()V

    .line 202
    invoke-virtual {p0}, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->requestLayout()V

    .line 203
    iput p1, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->overridePage:I

    .line 205
    iput p1, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->currentPage:I

    .line 206
    sget p1, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;->isSmallCard:I

    sget p2, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;->SMALL_CARD:I

    if-eq p1, p2, :cond_6e

    .line 207
    invoke-virtual {p0}, Landroid/widget/RelativeLayout;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p1

    invoke-virtual {p0}, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->getCurrentVisualPage()I

    move-result p2

    const-string v0, "bigCardIndex"

    invoke-static {p1, v0, p2}, Landroid/provider/Settings$Global;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z

    .line 209
    :cond_6e
    invoke-virtual {p0}, Landroid/widget/RelativeLayout;->getContext()Landroid/content/Context;

    move-result-object p1

    check-cast p1, Lcom/hozonauto/multiwindow/MainActivity;

    invoke-virtual {p1}, Lcom/hozonauto/multiwindow/MainActivity;->sendCompassWidgetBroadcast()V

    .line 210
    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->cardScrollChangeListener:Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout$ICardScrollChangeListener;

    if-eqz p1, :cond_82

    .line 211
    invoke-virtual {p0}, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->getCurrentVisualPage()I

    move-result p2

    invoke-interface {p1, p2}, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout$ICardScrollChangeListener;->onPageChanged(I)V

    :cond_82
    return-void
.end method

.method trackMotionScroll(IZ)Z
    .registers 9

    .line 549
    invoke-virtual {p0, p1}, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->tryOffsetChildrenTopAndBottom(I)V

    const/4 p1, 0x0

    move v0, p1

    .line 551
    :goto_5
    invoke-virtual {p0}, Landroid/widget/RelativeLayout;->getChildCount()I

    move-result v1

    const/16 v2, 0x8

    if-ge v0, v1, :cond_27

    .line 552
    invoke-virtual {p0, v0}, Landroid/widget/RelativeLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    .line 553
    invoke-virtual {v1}, Landroid/view/View;->getVisibility()I

    move-result v3

    if-eq v3, v2, :cond_24

    iget-object v3, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->vcWidgetButtonLayout:Landroid/widget/FrameLayout;

    if-eq v1, v3, :cond_24

    iget-object v3, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->tbtBigCardLayout:Landroid/widget/FrameLayout;

    if-eq v1, v3, :cond_24

    iget-object v3, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->faultBigCardLayout:Landroid/widget/FrameLayout;

    if-eq v1, v3, :cond_24

    goto :goto_28

    :cond_24
    add-int/lit8 v0, v0, 0x1

    goto :goto_5

    :cond_27
    move v0, p1

    .line 558
    :goto_28
    invoke-virtual {p0, v0}, Landroid/widget/RelativeLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    const/4 v1, 0x2

    const/4 v3, 0x1

    if-eqz p2, :cond_6a

    .line 561
    iget p2, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->currentPage:I

    if-ne p2, v1, :cond_4d

    invoke-virtual {v0}, Landroid/view/View;->getTop()I

    move-result p2

    invoke-virtual {p0}, Landroid/widget/RelativeLayout;->getHeight()I

    move-result v4

    neg-int v4, v4

    if-le p2, v4, :cond_4d

    .line 562
    invoke-virtual {p0}, Landroid/widget/RelativeLayout;->getHeight()I

    move-result p1

    neg-int p1, p1

    invoke-virtual {v0}, Landroid/view/View;->getTop()I

    move-result p2

    sub-int/2addr p1, p2

    invoke-virtual {p0, p1}, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->tryOffsetChildrenTopAndBottom(I)V

    return v3

    .line 564
    :cond_4d
    iget p2, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->currentPage:I

    if-nez p2, :cond_6a

    invoke-virtual {v0}, Landroid/view/View;->getTop()I

    move-result p2

    invoke-virtual {p0}, Landroid/widget/RelativeLayout;->getHeight()I

    move-result v4

    neg-int v4, v4

    if-ge p2, v4, :cond_6a

    .line 565
    invoke-virtual {p0}, Landroid/widget/RelativeLayout;->getHeight()I

    move-result p1

    neg-int p1, p1

    invoke-virtual {v0}, Landroid/view/View;->getTop()I

    move-result p2

    sub-int/2addr p1, p2

    invoke-virtual {p0, p1}, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->tryOffsetChildrenTopAndBottom(I)V

    return v3

    .line 569
    :cond_6a
    invoke-virtual {v0}, Landroid/view/View;->getTop()I

    move-result p2

    if-lez p2, :cond_8b

    .line 571
    invoke-virtual {p0, v1}, Landroid/widget/RelativeLayout;->getChildAt(I)Landroid/view/View;

    move-result-object p2

    .line 572
    invoke-virtual {v0}, Landroid/view/View;->getTop()I

    move-result v0

    invoke-virtual {p2}, Landroid/view/View;->getBottom()I

    move-result v1

    sub-int/2addr v0, v1

    .line 573
    invoke-virtual {p2, v0}, Landroid/view/View;->offsetTopAndBottom(I)V

    .line 574
    invoke-virtual {p0, p2}, Landroid/widget/RelativeLayout;->detachViewFromParent(Landroid/view/View;)V

    .line 575
    invoke-virtual {p2}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    invoke-virtual {p0, p2, p1, v0}, Landroid/widget/RelativeLayout;->attachViewToParent(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    return v3

    .line 579
    :cond_8b
    invoke-virtual {p0}, Landroid/widget/RelativeLayout;->getChildCount()I

    move-result p2

    sub-int/2addr p2, v3

    :goto_90
    if-ltz p2, :cond_cc

    .line 580
    invoke-virtual {p0, p2}, Landroid/widget/RelativeLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v4

    .line 582
    invoke-virtual {v4}, Landroid/view/View;->getVisibility()I

    move-result v5

    if-eq v5, v2, :cond_c9

    iget-object v5, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->vcWidgetButtonLayout:Landroid/widget/FrameLayout;

    if-eq v4, v5, :cond_c9

    iget-object v5, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->tbtBigCardLayout:Landroid/widget/FrameLayout;

    if-eq v4, v5, :cond_c9

    iget-object v5, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->faultBigCardLayout:Landroid/widget/FrameLayout;

    if-eq v4, v5, :cond_c9

    .line 583
    invoke-virtual {v4}, Landroid/view/View;->getBottom()I

    move-result p2

    invoke-virtual {p0}, Landroid/widget/RelativeLayout;->getHeight()I

    move-result v2

    if-ge p2, v2, :cond_cc

    .line 586
    invoke-virtual {v4}, Landroid/view/View;->getBottom()I

    move-result p1

    invoke-virtual {v0}, Landroid/view/View;->getTop()I

    move-result p2

    sub-int/2addr p1, p2

    .line 587
    invoke-virtual {v0, p1}, Landroid/view/View;->offsetTopAndBottom(I)V

    .line 588
    invoke-virtual {p0, v0}, Landroid/widget/RelativeLayout;->detachViewFromParent(Landroid/view/View;)V

    .line 589
    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p1

    invoke-virtual {p0, v0, v1, p1}, Landroid/widget/RelativeLayout;->attachViewToParent(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    return v3

    :cond_c9
    add-int/lit8 p2, p2, -0x1

    goto :goto_90

    :cond_cc
    return p1
.end method

.method protected tryOffsetChildrenTopAndBottom(I)V
    .registers 7

    .line 325
    invoke-virtual {p0}, Landroid/widget/RelativeLayout;->getChildCount()I

    move-result v0

    const/4 v1, 0x0

    :goto_5
    if-ge v1, v0, :cond_25

    .line 327
    invoke-virtual {p0, v1}, Landroid/widget/RelativeLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    .line 328
    invoke-virtual {v2}, Landroid/view/View;->getVisibility()I

    move-result v3

    const/16 v4, 0x8

    if-eq v3, v4, :cond_22

    iget-object v3, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->vcWidgetButtonLayout:Landroid/widget/FrameLayout;

    if-eq v2, v3, :cond_22

    iget-object v3, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->tbtBigCardLayout:Landroid/widget/FrameLayout;

    if-eq v2, v3, :cond_22

    iget-object v3, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->faultBigCardLayout:Landroid/widget/FrameLayout;

    if-eq v2, v3, :cond_22

    .line 329
    invoke-virtual {v2, p1}, Landroid/view/View;->offsetTopAndBottom(I)V

    :cond_22
    add-int/lit8 v1, v1, 0x1

    goto :goto_5

    :cond_25
    return-void
.end method
