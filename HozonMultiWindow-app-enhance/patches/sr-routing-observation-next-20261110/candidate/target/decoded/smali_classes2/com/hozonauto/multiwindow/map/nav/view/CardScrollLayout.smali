.class public Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;
.super Landroid/widget/FrameLayout;
.source "CardScrollLayout.java"

# interfaces
.implements Lcom/hozonauto/maplibs/tbtfloatcard/SplitGuidanceTbtFloatingView$ICardScrollListsener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout$ICardScrollChangeListener;,
        Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout$FlingRunnable;
    }
.end annotation


# static fields
.field static LEVEL0:I = 0x0

.field static LEVEL1:I = 0x1

.field static LEVEL2:I = 0x2

.field static LEVEL3:I = 0x3

.field static LEVEL4:I = 0x4

.field static LEVEL5:I = 0x5

.field static LEVEL6:I = 0x6

.field static LEVELM1:I = -0x1

.field static LEVELM2:I = -0x2

.field static LEVELM3:I = -0x3

.field static LEVELM4:I = -0x4

.field static LEVELM5:I = -0x5

.field static LEVELM6:I = -0x6

.field public static srLoactionLevel:I = -0x3e8


# instance fields
.field BigHalfLength:I

.field HGap:I

.field SmallHalfLength:I

.field cardScrollChangeListener:Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout$ICardScrollChangeListener;

.field compassCardSrollLayout:Landroid/widget/FrameLayout;

.field public currentPage:I

.field fl_unity_frame:Landroid/widget/FrameLayout;

.field interceptChildEvent:Z

.field public isInBigLayout:Z

.field isMoveFromUser:Z

.field public lastPage:I

.field private mActivePointerId:I

.field private mFlingRunnable:Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout$FlingRunnable;

.field mLastX:I

.field private mMaximumVelocity:I

.field private mMinimumVelocity:I

.field mMotionCorrection:I

.field mMotionDownX:I

.field mMotionDownY:I

.field private mTouchSlop:I

.field private mVelocityTracker:Landroid/view/VelocityTracker;

.field mainHandler:Landroid/os/Handler;

.field mediaCardSrollLayout:Landroid/widget/FrameLayout;

.field private moveDirection:I

.field overridePage:I

.field paint:Landroid/graphics/Paint;

.field raceCardSrollLayout:Landroid/widget/FrameLayout;

.field shouldIntercept:Z

.field srRootLayout:Landroid/view/ViewGroup;

.field tbtLayout:Landroid/widget/FrameLayout;

.field tbtView:Lcom/hozonauto/maplibs/tbtfloatcard/SplitGuidanceTbtFloatingView;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 3

    .line 75
    invoke-direct {p0, p1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    const/4 p1, 0x0

    .line 47
    iput p1, p0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->moveDirection:I

    .line 53
    iput-boolean p1, p0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->shouldIntercept:Z

    const/4 v0, -0x1

    .line 57
    iput v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->mActivePointerId:I

    .line 59
    new-instance v1, Landroid/os/Handler;

    invoke-direct {v1}, Landroid/os/Handler;-><init>()V

    iput-object v1, p0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->mainHandler:Landroid/os/Handler;

    const/4 v1, 0x1

    .line 63
    iput-boolean v1, p0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->isInBigLayout:Z

    .line 64
    iput p1, p0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->currentPage:I

    .line 65
    iput p1, p0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->lastPage:I

    .line 66
    new-instance v2, Landroid/graphics/Paint;

    invoke-direct {v2}, Landroid/graphics/Paint;-><init>()V

    iput-object v2, p0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->paint:Landroid/graphics/Paint;

    const/4 v2, 0x4

    .line 67
    iput v2, p0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->SmallHalfLength:I

    const/16 v2, 0xc

    .line 68
    iput v2, p0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->BigHalfLength:I

    .line 69
    iput v2, p0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->HGap:I

    .line 70
    iput v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->overridePage:I

    .line 71
    iput-boolean p1, p0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->isMoveFromUser:Z

    .line 72
    iput-boolean v1, p0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->interceptChildEvent:Z

    .line 76
    invoke-direct {p0}, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->init()V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 2

    .line 80
    invoke-direct {p0, p1, p2}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/4 p1, 0x0

    .line 47
    iput p1, p0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->moveDirection:I

    .line 53
    iput-boolean p1, p0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->shouldIntercept:Z

    const/4 p2, -0x1

    .line 57
    iput p2, p0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->mActivePointerId:I

    .line 59
    new-instance v0, Landroid/os/Handler;

    invoke-direct {v0}, Landroid/os/Handler;-><init>()V

    iput-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->mainHandler:Landroid/os/Handler;

    const/4 v0, 0x1

    .line 63
    iput-boolean v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->isInBigLayout:Z

    .line 64
    iput p1, p0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->currentPage:I

    .line 65
    iput p1, p0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->lastPage:I

    .line 66
    new-instance v1, Landroid/graphics/Paint;

    invoke-direct {v1}, Landroid/graphics/Paint;-><init>()V

    iput-object v1, p0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->paint:Landroid/graphics/Paint;

    const/4 v1, 0x4

    .line 67
    iput v1, p0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->SmallHalfLength:I

    const/16 v1, 0xc

    .line 68
    iput v1, p0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->BigHalfLength:I

    .line 69
    iput v1, p0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->HGap:I

    .line 70
    iput p2, p0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->overridePage:I

    .line 71
    iput-boolean p1, p0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->isMoveFromUser:Z

    .line 72
    iput-boolean v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->interceptChildEvent:Z

    .line 81
    invoke-direct {p0}, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->init()V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 1

    .line 85
    invoke-direct {p0, p1, p2, p3}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const/4 p1, 0x0

    .line 47
    iput p1, p0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->moveDirection:I

    .line 53
    iput-boolean p1, p0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->shouldIntercept:Z

    const/4 p2, -0x1

    .line 57
    iput p2, p0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->mActivePointerId:I

    .line 59
    new-instance p3, Landroid/os/Handler;

    invoke-direct {p3}, Landroid/os/Handler;-><init>()V

    iput-object p3, p0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->mainHandler:Landroid/os/Handler;

    const/4 p3, 0x1

    .line 63
    iput-boolean p3, p0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->isInBigLayout:Z

    .line 64
    iput p1, p0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->currentPage:I

    .line 65
    iput p1, p0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->lastPage:I

    .line 66
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    iput-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->paint:Landroid/graphics/Paint;

    const/4 v0, 0x4

    .line 67
    iput v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->SmallHalfLength:I

    const/16 v0, 0xc

    .line 68
    iput v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->BigHalfLength:I

    .line 69
    iput v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->HGap:I

    .line 70
    iput p2, p0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->overridePage:I

    .line 71
    iput-boolean p1, p0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->isMoveFromUser:Z

    .line 72
    iput-boolean p3, p0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->interceptChildEvent:Z

    .line 86
    invoke-direct {p0}, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->init()V

    return-void
.end method

.method static synthetic access$200(Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;)I
    .locals 0

    .line 43
    iget p0, p0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->mMinimumVelocity:I

    return p0
.end method

.method static synthetic access$300(Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;)I
    .locals 0

    .line 43
    iget p0, p0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->moveDirection:I

    return p0
.end method

.method private changeToBigCard()V
    .locals 4

    const/4 v0, 0x1

    .line 128
    iput-boolean v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->isInBigLayout:Z

    .line 130
    iget-object v1, p0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->tbtLayout:Landroid/widget/FrameLayout;

    invoke-virtual {v1}, Landroid/widget/FrameLayout;->getVisibility()I

    move-result v1

    if-nez v1, :cond_1

    .line 131
    iget v1, p0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->currentPage:I

    const/4 v2, 0x2

    const/4 v3, 0x0

    if-ne v1, v2, :cond_0

    move v1, v0

    goto :goto_0

    :cond_0
    move v1, v3

    .line 136
    :goto_0
    iput-boolean v3, p0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->isMoveFromUser:Z

    goto :goto_1

    .line 138
    :cond_1
    iget v1, p0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->currentPage:I

    .line 140
    :goto_1
    iget-object v2, p0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->tbtLayout:Landroid/widget/FrameLayout;

    invoke-virtual {v2}, Landroid/widget/FrameLayout;->getParent()Landroid/view/ViewParent;

    move-result-object v2

    check-cast v2, Landroid/view/ViewGroup;

    iget-object v3, p0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->tbtLayout:Landroid/widget/FrameLayout;

    invoke-virtual {v2, v3}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    .line 141
    iget-object v2, p0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->srRootLayout:Landroid/view/ViewGroup;

    iget-object v3, p0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->tbtLayout:Landroid/widget/FrameLayout;

    invoke-virtual {v2, v3, v0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;I)V

    .line 142
    invoke-virtual {p0}, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->requestLayout()V

    .line 143
    iput v1, p0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->overridePage:I

    .line 144
    iput v1, p0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->currentPage:I
    # sr_display_040_begin
    invoke-direct {p0}, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->sSrPageWrite()V
    # sr_display_040_end

    .line 145
    iput v1, p0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->lastPage:I

    .line 146
    sget v0, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;->isSmallCard:I

    sget v1, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;->SMALL_CARD:I

    if-ne v0, v1, :cond_2

    .line 147
    invoke-virtual {p0}, Landroid/widget/FrameLayout;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    invoke-virtual {p0}, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->getCurrentVisualPage()I

    move-result v1

    const-string v2, "smallCardIndex"

    invoke-static {v0, v2, v1}, Landroid/provider/Settings$Global;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z

    .line 149
    :cond_2
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->cardScrollChangeListener:Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout$ICardScrollChangeListener;

    if-eqz v0, :cond_3

    .line 150
    invoke-virtual {p0}, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->getCurrentVisualPage()I

    move-result v1

    invoke-interface {v0, v1}, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout$ICardScrollChangeListener;->onPageChanged(I)V

    :cond_3
    return-void
.end method

.method private init()V
    .locals 3

    .line 90
    invoke-virtual {p0}, Landroid/widget/FrameLayout;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v1, "smallCardIndex"

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Landroid/provider/Settings$Global;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z

    .line 91
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->paint:Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 92
    invoke-virtual {p0}, Landroid/widget/FrameLayout;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;

    move-result-object v0

    .line 93
    invoke-virtual {v0}, Landroid/view/ViewConfiguration;->getScaledTouchSlop()I

    move-result v1

    iput v1, p0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->mTouchSlop:I

    const/16 v1, 0x4b0

    .line 94
    iput v1, p0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->mMinimumVelocity:I

    .line 95
    invoke-virtual {v0}, Landroid/view/ViewConfiguration;->getScaledMaximumFlingVelocity()I

    move-result v0

    iput v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->mMaximumVelocity:I

    .line 96
    invoke-virtual {p0}, Landroid/widget/FrameLayout;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    return-void
.end method

.method private isMoving()Z
    .locals 3

    .line 220
    iget v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->moveDirection:I

    const/4 v1, 0x1

    if-eq v0, v1, :cond_1

    const/4 v2, 0x2

    if-ne v0, v2, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :cond_1
    :goto_0
    return v1
.end method

.method private requestParentDisallowInterceptTouchEvent(Z)V
    .locals 1

    .line 244
    invoke-virtual {p0}, Landroid/widget/FrameLayout;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 246
    invoke-interface {v0, p1}, Landroid/view/ViewParent;->requestDisallowInterceptTouchEvent(Z)V

    :cond_0
    return-void
.end method

.method private updateSrLoactionX()V
    .locals 16

    move-object/from16 v0, p0

    const/4 v1, 0x2

    new-array v1, v1, [I

    .line 307
    iget-object v2, v0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->fl_unity_frame:Landroid/widget/FrameLayout;

    if-eqz v2, :cond_0

    .line 308
    invoke-virtual {v2, v1}, Landroid/widget/FrameLayout;->getLocationOnScreen([I)V

    :cond_0
    const/4 v2, 0x0

    .line 311
    aget v3, v1, v2

    const/16 v4, -0x1f4

    if-gt v3, v4, :cond_1

    .line 312
    sget v3, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->LEVELM6:I

    goto/16 :goto_0

    .line 313
    :cond_1
    aget v3, v1, v2

    const/16 v4, -0x190

    if-gt v3, v4, :cond_2

    .line 314
    sget v3, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->LEVELM5:I

    goto :goto_0

    .line 315
    :cond_2
    aget v3, v1, v2

    const/16 v4, -0x12c

    if-gt v3, v4, :cond_3

    .line 316
    sget v3, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->LEVELM4:I

    goto :goto_0

    .line 317
    :cond_3
    aget v3, v1, v2

    const/16 v4, -0xc8

    if-gt v3, v4, :cond_4

    .line 318
    sget v3, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->LEVELM3:I

    goto :goto_0

    .line 319
    :cond_4
    aget v3, v1, v2

    const/16 v4, -0x64

    if-gt v3, v4, :cond_5

    .line 320
    sget v3, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->LEVELM2:I

    goto :goto_0

    .line 321
    :cond_5
    aget v3, v1, v2

    if-gez v3, :cond_6

    .line 322
    sget v3, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->LEVELM1:I

    goto :goto_0

    .line 323
    :cond_6
    aget v3, v1, v2

    if-nez v3, :cond_7

    .line 324
    sget v3, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->LEVEL0:I

    goto :goto_0

    .line 325
    :cond_7
    aget v3, v1, v2

    const/16 v4, 0x64

    if-gt v3, v4, :cond_8

    .line 326
    sget v3, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->LEVEL1:I

    goto :goto_0

    .line 327
    :cond_8
    aget v3, v1, v2

    const/16 v4, 0xc8

    if-gt v3, v4, :cond_9

    .line 328
    sget v3, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->LEVEL2:I

    goto :goto_0

    .line 329
    :cond_9
    aget v3, v1, v2

    const/16 v4, 0x12c

    if-gt v3, v4, :cond_a

    .line 330
    sget v3, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->LEVEL3:I

    goto :goto_0

    .line 331
    :cond_a
    aget v3, v1, v2

    const/16 v4, 0x190

    if-gt v3, v4, :cond_b

    .line 332
    sget v3, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->LEVEL4:I

    goto :goto_0

    .line 333
    :cond_b
    aget v3, v1, v2

    const/16 v4, 0x1f4

    if-gt v3, v4, :cond_c

    .line 334
    sget v3, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->LEVEL5:I

    goto :goto_0

    .line 336
    :cond_c
    sget v3, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->LEVEL6:I

    .line 339
    :goto_0
    sget v4, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->srLoactionLevel:I

    if-eq v4, v3, :cond_18

    .line 340
    aget v4, v1, v2

    const/16 v5, 0x64

    const/16 v9, 0xd4

    const/16 v12, 0xf2

    const/16 v13, 0xbe

    const/16 v14, 0xf5

    const/16 v6, 0xd7

    const/16 v10, 0x1a

    const/16 v8, 0x31

    const/16 v7, 0x11

    const/16 v11, 0x12

    const/16 v15, 0xff

    if-gt v4, v5, :cond_d

    .line 341
    new-instance v4, Landroid/graphics/PorterDuffColorFilter;

    invoke-static {v15, v10, v7, v8}, Landroid/graphics/Color;->argb(IIII)I

    move-result v5

    sget-object v7, Landroid/graphics/PorterDuff$Mode;->SRC_ATOP:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {v4, v5, v7}, Landroid/graphics/PorterDuffColorFilter;-><init>(ILandroid/graphics/PorterDuff$Mode;)V

    sput-object v4, Lcom/hozonauto/sr/view/RoundCornerDrawable;->filter1:Landroid/graphics/PorterDuffColorFilter;

    .line 342
    new-instance v4, Landroid/graphics/PorterDuffColorFilter;

    const/16 v5, 0x32

    invoke-static {v15, v10, v11, v5}, Landroid/graphics/Color;->argb(IIII)I

    move-result v5

    sget-object v7, Landroid/graphics/PorterDuff$Mode;->SRC_ATOP:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {v4, v5, v7}, Landroid/graphics/PorterDuffColorFilter;-><init>(ILandroid/graphics/PorterDuff$Mode;)V

    sput-object v4, Lcom/hozonauto/sr/view/RoundCornerDrawable;->filter5:Landroid/graphics/PorterDuffColorFilter;

    .line 344
    new-instance v4, Landroid/graphics/PorterDuffColorFilter;

    const/16 v5, 0xc1

    invoke-static {v15, v5, v6, v14}, Landroid/graphics/Color;->argb(IIII)I

    move-result v5

    sget-object v7, Landroid/graphics/PorterDuff$Mode;->SRC_ATOP:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {v4, v5, v7}, Landroid/graphics/PorterDuffColorFilter;-><init>(ILandroid/graphics/PorterDuff$Mode;)V

    sput-object v4, Lcom/hozonauto/sr/view/RoundCornerDrawable;->filter7:Landroid/graphics/PorterDuffColorFilter;

    .line 345
    new-instance v4, Landroid/graphics/PorterDuffColorFilter;

    invoke-static {v15, v13, v9, v12}, Landroid/graphics/Color;->argb(IIII)I

    move-result v5

    sget-object v7, Landroid/graphics/PorterDuff$Mode;->SRC_ATOP:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {v4, v5, v7}, Landroid/graphics/PorterDuffColorFilter;-><init>(ILandroid/graphics/PorterDuff$Mode;)V

    sput-object v4, Lcom/hozonauto/sr/view/RoundCornerDrawable;->filter9:Landroid/graphics/PorterDuffColorFilter;

    goto/16 :goto_1

    .line 346
    :cond_d
    aget v4, v1, v2

    const/16 v5, 0xc8

    if-gt v4, v5, :cond_e

    .line 347
    new-instance v4, Landroid/graphics/PorterDuffColorFilter;

    const/16 v5, 0x19

    invoke-static {v15, v5, v11, v8}, Landroid/graphics/Color;->argb(IIII)I

    move-result v7

    sget-object v5, Landroid/graphics/PorterDuff$Mode;->SRC_ATOP:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {v4, v7, v5}, Landroid/graphics/PorterDuffColorFilter;-><init>(ILandroid/graphics/PorterDuff$Mode;)V

    sput-object v4, Lcom/hozonauto/sr/view/RoundCornerDrawable;->filter1:Landroid/graphics/PorterDuffColorFilter;

    .line 348
    new-instance v4, Landroid/graphics/PorterDuffColorFilter;

    const/16 v5, 0x18

    const/16 v7, 0x30

    invoke-static {v15, v5, v11, v7}, Landroid/graphics/Color;->argb(IIII)I

    move-result v10

    sget-object v5, Landroid/graphics/PorterDuff$Mode;->SRC_ATOP:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {v4, v10, v5}, Landroid/graphics/PorterDuffColorFilter;-><init>(ILandroid/graphics/PorterDuff$Mode;)V

    sput-object v4, Lcom/hozonauto/sr/view/RoundCornerDrawable;->filter5:Landroid/graphics/PorterDuffColorFilter;

    .line 350
    new-instance v4, Landroid/graphics/PorterDuffColorFilter;

    const/16 v5, 0xf6

    const/16 v7, 0xd8

    invoke-static {v15, v13, v7, v5}, Landroid/graphics/Color;->argb(IIII)I

    move-result v5

    sget-object v7, Landroid/graphics/PorterDuff$Mode;->SRC_ATOP:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {v4, v5, v7}, Landroid/graphics/PorterDuffColorFilter;-><init>(ILandroid/graphics/PorterDuff$Mode;)V

    sput-object v4, Lcom/hozonauto/sr/view/RoundCornerDrawable;->filter7:Landroid/graphics/PorterDuffColorFilter;

    .line 351
    new-instance v4, Landroid/graphics/PorterDuffColorFilter;

    const/16 v5, 0xbb

    const/16 v7, 0xd5

    invoke-static {v15, v5, v7, v12}, Landroid/graphics/Color;->argb(IIII)I

    move-result v5

    sget-object v7, Landroid/graphics/PorterDuff$Mode;->SRC_ATOP:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {v4, v5, v7}, Landroid/graphics/PorterDuffColorFilter;-><init>(ILandroid/graphics/PorterDuff$Mode;)V

    sput-object v4, Lcom/hozonauto/sr/view/RoundCornerDrawable;->filter9:Landroid/graphics/PorterDuffColorFilter;

    goto/16 :goto_1

    .line 352
    :cond_e
    aget v4, v1, v2

    const/16 v5, 0x12c

    if-gt v4, v5, :cond_f

    .line 353
    new-instance v4, Landroid/graphics/PorterDuffColorFilter;

    const/16 v5, 0x19

    invoke-static {v15, v5, v11, v8}, Landroid/graphics/Color;->argb(IIII)I

    move-result v7

    sget-object v5, Landroid/graphics/PorterDuff$Mode;->SRC_ATOP:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {v4, v7, v5}, Landroid/graphics/PorterDuffColorFilter;-><init>(ILandroid/graphics/PorterDuff$Mode;)V

    sput-object v4, Lcom/hozonauto/sr/view/RoundCornerDrawable;->filter1:Landroid/graphics/PorterDuffColorFilter;

    .line 354
    new-instance v4, Landroid/graphics/PorterDuffColorFilter;

    const/16 v5, 0x18

    const/16 v7, 0x30

    const/16 v10, 0x11

    invoke-static {v15, v5, v10, v7}, Landroid/graphics/Color;->argb(IIII)I

    move-result v12

    sget-object v5, Landroid/graphics/PorterDuff$Mode;->SRC_ATOP:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {v4, v12, v5}, Landroid/graphics/PorterDuffColorFilter;-><init>(ILandroid/graphics/PorterDuff$Mode;)V

    sput-object v4, Lcom/hozonauto/sr/view/RoundCornerDrawable;->filter5:Landroid/graphics/PorterDuffColorFilter;

    .line 356
    new-instance v4, Landroid/graphics/PorterDuffColorFilter;

    const/16 v5, 0xbb

    const/16 v7, 0xd9

    const/16 v10, 0xf7

    invoke-static {v15, v5, v7, v10}, Landroid/graphics/Color;->argb(IIII)I

    move-result v5

    sget-object v7, Landroid/graphics/PorterDuff$Mode;->SRC_ATOP:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {v4, v5, v7}, Landroid/graphics/PorterDuffColorFilter;-><init>(ILandroid/graphics/PorterDuff$Mode;)V

    sput-object v4, Lcom/hozonauto/sr/view/RoundCornerDrawable;->filter7:Landroid/graphics/PorterDuffColorFilter;

    .line 357
    new-instance v4, Landroid/graphics/PorterDuffColorFilter;

    const/16 v5, 0xb8

    const/16 v7, 0xd6

    const/16 v10, 0xf3

    invoke-static {v15, v5, v7, v10}, Landroid/graphics/Color;->argb(IIII)I

    move-result v5

    sget-object v7, Landroid/graphics/PorterDuff$Mode;->SRC_ATOP:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {v4, v5, v7}, Landroid/graphics/PorterDuffColorFilter;-><init>(ILandroid/graphics/PorterDuff$Mode;)V

    sput-object v4, Lcom/hozonauto/sr/view/RoundCornerDrawable;->filter9:Landroid/graphics/PorterDuffColorFilter;

    goto/16 :goto_1

    .line 358
    :cond_f
    aget v4, v1, v2

    const/16 v5, 0x190

    if-gt v4, v5, :cond_10

    .line 359
    new-instance v4, Landroid/graphics/PorterDuffColorFilter;

    const/16 v5, 0x19

    const/16 v7, 0x30

    invoke-static {v15, v5, v11, v7}, Landroid/graphics/Color;->argb(IIII)I

    move-result v10

    sget-object v5, Landroid/graphics/PorterDuff$Mode;->SRC_ATOP:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {v4, v10, v5}, Landroid/graphics/PorterDuffColorFilter;-><init>(ILandroid/graphics/PorterDuff$Mode;)V

    sput-object v4, Lcom/hozonauto/sr/view/RoundCornerDrawable;->filter1:Landroid/graphics/PorterDuffColorFilter;

    .line 360
    new-instance v4, Landroid/graphics/PorterDuffColorFilter;

    const/16 v5, 0x17

    const/16 v10, 0x11

    invoke-static {v15, v5, v10, v7}, Landroid/graphics/Color;->argb(IIII)I

    move-result v12

    sget-object v5, Landroid/graphics/PorterDuff$Mode;->SRC_ATOP:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {v4, v12, v5}, Landroid/graphics/PorterDuffColorFilter;-><init>(ILandroid/graphics/PorterDuff$Mode;)V

    sput-object v4, Lcom/hozonauto/sr/view/RoundCornerDrawable;->filter5:Landroid/graphics/PorterDuffColorFilter;

    .line 362
    new-instance v4, Landroid/graphics/PorterDuffColorFilter;

    const/16 v5, 0xb8

    const/16 v7, 0xf8

    const/16 v10, 0xda

    invoke-static {v15, v5, v10, v7}, Landroid/graphics/Color;->argb(IIII)I

    move-result v5

    sget-object v7, Landroid/graphics/PorterDuff$Mode;->SRC_ATOP:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {v4, v5, v7}, Landroid/graphics/PorterDuffColorFilter;-><init>(ILandroid/graphics/PorterDuff$Mode;)V

    sput-object v4, Lcom/hozonauto/sr/view/RoundCornerDrawable;->filter7:Landroid/graphics/PorterDuffColorFilter;

    .line 363
    new-instance v4, Landroid/graphics/PorterDuffColorFilter;

    const/16 v5, 0xb5

    const/16 v7, 0xf3

    invoke-static {v15, v5, v6, v7}, Landroid/graphics/Color;->argb(IIII)I

    move-result v5

    sget-object v7, Landroid/graphics/PorterDuff$Mode;->SRC_ATOP:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {v4, v5, v7}, Landroid/graphics/PorterDuffColorFilter;-><init>(ILandroid/graphics/PorterDuff$Mode;)V

    sput-object v4, Lcom/hozonauto/sr/view/RoundCornerDrawable;->filter9:Landroid/graphics/PorterDuffColorFilter;

    goto/16 :goto_1

    .line 364
    :cond_10
    aget v4, v1, v2

    const/16 v5, 0x1f4

    if-gt v4, v5, :cond_11

    .line 365
    new-instance v4, Landroid/graphics/PorterDuffColorFilter;

    const/16 v5, 0x18

    const/16 v7, 0x30

    const/16 v10, 0x11

    invoke-static {v15, v5, v10, v7}, Landroid/graphics/Color;->argb(IIII)I

    move-result v12

    sget-object v5, Landroid/graphics/PorterDuff$Mode;->SRC_ATOP:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {v4, v12, v5}, Landroid/graphics/PorterDuffColorFilter;-><init>(ILandroid/graphics/PorterDuff$Mode;)V

    sput-object v4, Lcom/hozonauto/sr/view/RoundCornerDrawable;->filter1:Landroid/graphics/PorterDuffColorFilter;

    .line 366
    new-instance v4, Landroid/graphics/PorterDuffColorFilter;

    const/16 v5, 0x2f

    const/16 v7, 0x17

    invoke-static {v15, v7, v10, v5}, Landroid/graphics/Color;->argb(IIII)I

    move-result v12

    sget-object v5, Landroid/graphics/PorterDuff$Mode;->SRC_ATOP:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {v4, v12, v5}, Landroid/graphics/PorterDuffColorFilter;-><init>(ILandroid/graphics/PorterDuff$Mode;)V

    sput-object v4, Lcom/hozonauto/sr/view/RoundCornerDrawable;->filter5:Landroid/graphics/PorterDuffColorFilter;

    .line 368
    new-instance v4, Landroid/graphics/PorterDuffColorFilter;

    const/16 v5, 0xb5

    const/16 v7, 0xdb

    const/16 v10, 0xf8

    invoke-static {v15, v5, v7, v10}, Landroid/graphics/Color;->argb(IIII)I

    move-result v5

    sget-object v7, Landroid/graphics/PorterDuff$Mode;->SRC_ATOP:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {v4, v5, v7}, Landroid/graphics/PorterDuffColorFilter;-><init>(ILandroid/graphics/PorterDuff$Mode;)V

    sput-object v4, Lcom/hozonauto/sr/view/RoundCornerDrawable;->filter7:Landroid/graphics/PorterDuffColorFilter;

    .line 369
    new-instance v4, Landroid/graphics/PorterDuffColorFilter;

    const/16 v5, 0xb1

    const/16 v7, 0xf4

    const/16 v10, 0xd8

    invoke-static {v15, v5, v10, v7}, Landroid/graphics/Color;->argb(IIII)I

    move-result v5

    sget-object v7, Landroid/graphics/PorterDuff$Mode;->SRC_ATOP:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {v4, v5, v7}, Landroid/graphics/PorterDuffColorFilter;-><init>(ILandroid/graphics/PorterDuff$Mode;)V

    sput-object v4, Lcom/hozonauto/sr/view/RoundCornerDrawable;->filter9:Landroid/graphics/PorterDuffColorFilter;

    goto :goto_1

    .line 371
    :cond_11
    new-instance v4, Landroid/graphics/PorterDuffColorFilter;

    const/16 v5, 0x2e

    const/16 v7, 0x17

    const/16 v10, 0x11

    invoke-static {v15, v7, v10, v5}, Landroid/graphics/Color;->argb(IIII)I

    move-result v5

    sget-object v12, Landroid/graphics/PorterDuff$Mode;->SRC_ATOP:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {v4, v5, v12}, Landroid/graphics/PorterDuffColorFilter;-><init>(ILandroid/graphics/PorterDuff$Mode;)V

    sput-object v4, Lcom/hozonauto/sr/view/RoundCornerDrawable;->filter1:Landroid/graphics/PorterDuffColorFilter;

    .line 372
    new-instance v4, Landroid/graphics/PorterDuffColorFilter;

    const/16 v5, 0x2f

    invoke-static {v15, v7, v10, v5}, Landroid/graphics/Color;->argb(IIII)I

    move-result v12

    sget-object v5, Landroid/graphics/PorterDuff$Mode;->SRC_ATOP:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {v4, v12, v5}, Landroid/graphics/PorterDuffColorFilter;-><init>(ILandroid/graphics/PorterDuff$Mode;)V

    sput-object v4, Lcom/hozonauto/sr/view/RoundCornerDrawable;->filter5:Landroid/graphics/PorterDuffColorFilter;

    .line 374
    new-instance v4, Landroid/graphics/PorterDuffColorFilter;

    const/16 v5, 0xb3

    const/16 v7, 0xdb

    const/16 v10, 0xf8

    invoke-static {v15, v5, v7, v10}, Landroid/graphics/Color;->argb(IIII)I

    move-result v5

    sget-object v7, Landroid/graphics/PorterDuff$Mode;->SRC_ATOP:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {v4, v5, v7}, Landroid/graphics/PorterDuffColorFilter;-><init>(ILandroid/graphics/PorterDuff$Mode;)V

    sput-object v4, Lcom/hozonauto/sr/view/RoundCornerDrawable;->filter7:Landroid/graphics/PorterDuffColorFilter;

    .line 375
    new-instance v4, Landroid/graphics/PorterDuffColorFilter;

    const/16 v5, 0xae

    const/16 v7, 0xf4

    const/16 v10, 0xd8

    invoke-static {v15, v5, v10, v7}, Landroid/graphics/Color;->argb(IIII)I

    move-result v12

    sget-object v5, Landroid/graphics/PorterDuff$Mode;->SRC_ATOP:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {v4, v12, v5}, Landroid/graphics/PorterDuffColorFilter;-><init>(ILandroid/graphics/PorterDuff$Mode;)V

    sput-object v4, Lcom/hozonauto/sr/view/RoundCornerDrawable;->filter9:Landroid/graphics/PorterDuffColorFilter;

    .line 378
    :goto_1
    aget v4, v1, v2

    const/16 v5, -0x64

    if-lt v4, v5, :cond_12

    .line 379
    new-instance v1, Landroid/graphics/PorterDuffColorFilter;

    const/16 v2, 0x2e

    const/16 v4, 0x17

    const/16 v5, 0x11

    invoke-static {v15, v4, v5, v2}, Landroid/graphics/Color;->argb(IIII)I

    move-result v2

    sget-object v6, Landroid/graphics/PorterDuff$Mode;->SRC_ATOP:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {v1, v2, v6}, Landroid/graphics/PorterDuffColorFilter;-><init>(ILandroid/graphics/PorterDuff$Mode;)V

    sput-object v1, Lcom/hozonauto/sr/view/RoundCornerDrawable;->filter2:Landroid/graphics/PorterDuffColorFilter;

    .line 380
    new-instance v1, Landroid/graphics/PorterDuffColorFilter;

    const/16 v2, 0x30

    invoke-static {v15, v4, v11, v2}, Landroid/graphics/Color;->argb(IIII)I

    move-result v2

    sget-object v6, Landroid/graphics/PorterDuff$Mode;->SRC_ATOP:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {v1, v2, v6}, Landroid/graphics/PorterDuffColorFilter;-><init>(ILandroid/graphics/PorterDuff$Mode;)V

    sput-object v1, Lcom/hozonauto/sr/view/RoundCornerDrawable;->filter4:Landroid/graphics/PorterDuffColorFilter;

    .line 381
    new-instance v1, Landroid/graphics/PorterDuffColorFilter;

    const/16 v2, 0x2f

    invoke-static {v15, v4, v5, v2}, Landroid/graphics/Color;->argb(IIII)I

    move-result v2

    sget-object v4, Landroid/graphics/PorterDuff$Mode;->SRC_ATOP:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {v1, v2, v4}, Landroid/graphics/PorterDuffColorFilter;-><init>(ILandroid/graphics/PorterDuff$Mode;)V

    sput-object v1, Lcom/hozonauto/sr/view/RoundCornerDrawable;->filter6:Landroid/graphics/PorterDuffColorFilter;

    .line 383
    new-instance v1, Landroid/graphics/PorterDuffColorFilter;

    const/16 v2, 0xb4

    const/16 v4, 0xf9

    const/16 v5, 0xda

    invoke-static {v15, v2, v5, v4}, Landroid/graphics/Color;->argb(IIII)I

    move-result v2

    sget-object v4, Landroid/graphics/PorterDuff$Mode;->SRC_ATOP:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {v1, v2, v4}, Landroid/graphics/PorterDuffColorFilter;-><init>(ILandroid/graphics/PorterDuff$Mode;)V

    sput-object v1, Lcom/hozonauto/sr/view/RoundCornerDrawable;->filter8:Landroid/graphics/PorterDuffColorFilter;

    .line 384
    new-instance v1, Landroid/graphics/PorterDuffColorFilter;

    const/16 v2, 0xae

    const/16 v4, 0xf4

    const/16 v5, 0xd8

    invoke-static {v15, v2, v5, v4}, Landroid/graphics/Color;->argb(IIII)I

    move-result v2

    sget-object v4, Landroid/graphics/PorterDuff$Mode;->SRC_ATOP:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {v1, v2, v4}, Landroid/graphics/PorterDuffColorFilter;-><init>(ILandroid/graphics/PorterDuff$Mode;)V

    sput-object v1, Lcom/hozonauto/sr/view/RoundCornerDrawable;->filter10:Landroid/graphics/PorterDuffColorFilter;

    .line 385
    new-instance v1, Landroid/graphics/PorterDuffColorFilter;

    const/16 v2, 0xaa

    const/16 v4, 0xf0

    const/16 v5, 0xd5

    invoke-static {v15, v2, v5, v4}, Landroid/graphics/Color;->argb(IIII)I

    move-result v2

    sget-object v4, Landroid/graphics/PorterDuff$Mode;->SRC_ATOP:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {v1, v2, v4}, Landroid/graphics/PorterDuffColorFilter;-><init>(ILandroid/graphics/PorterDuff$Mode;)V

    sput-object v1, Lcom/hozonauto/sr/view/RoundCornerDrawable;->filter12:Landroid/graphics/PorterDuffColorFilter;

    goto/16 :goto_2

    .line 386
    :cond_12
    aget v4, v1, v2

    const/16 v5, -0xc8

    if-lt v4, v5, :cond_13

    .line 387
    new-instance v1, Landroid/graphics/PorterDuffColorFilter;

    const/16 v2, 0x18

    const/16 v4, 0x30

    const/16 v5, 0x11

    invoke-static {v15, v2, v5, v4}, Landroid/graphics/Color;->argb(IIII)I

    move-result v2

    sget-object v6, Landroid/graphics/PorterDuff$Mode;->SRC_ATOP:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {v1, v2, v6}, Landroid/graphics/PorterDuffColorFilter;-><init>(ILandroid/graphics/PorterDuff$Mode;)V

    sput-object v1, Lcom/hozonauto/sr/view/RoundCornerDrawable;->filter2:Landroid/graphics/PorterDuffColorFilter;

    .line 388
    new-instance v1, Landroid/graphics/PorterDuffColorFilter;

    const/16 v2, 0x17

    invoke-static {v15, v2, v11, v4}, Landroid/graphics/Color;->argb(IIII)I

    move-result v4

    sget-object v6, Landroid/graphics/PorterDuff$Mode;->SRC_ATOP:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {v1, v4, v6}, Landroid/graphics/PorterDuffColorFilter;-><init>(ILandroid/graphics/PorterDuff$Mode;)V

    sput-object v1, Lcom/hozonauto/sr/view/RoundCornerDrawable;->filter4:Landroid/graphics/PorterDuffColorFilter;

    .line 389
    new-instance v1, Landroid/graphics/PorterDuffColorFilter;

    const/16 v4, 0x2f

    invoke-static {v15, v2, v5, v4}, Landroid/graphics/Color;->argb(IIII)I

    move-result v2

    sget-object v4, Landroid/graphics/PorterDuff$Mode;->SRC_ATOP:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {v1, v2, v4}, Landroid/graphics/PorterDuffColorFilter;-><init>(ILandroid/graphics/PorterDuff$Mode;)V

    sput-object v1, Lcom/hozonauto/sr/view/RoundCornerDrawable;->filter6:Landroid/graphics/PorterDuffColorFilter;

    .line 391
    new-instance v1, Landroid/graphics/PorterDuffColorFilter;

    const/16 v2, 0xb7

    const/16 v4, 0xf7

    const/16 v5, 0xda

    invoke-static {v15, v2, v5, v4}, Landroid/graphics/Color;->argb(IIII)I

    move-result v2

    sget-object v4, Landroid/graphics/PorterDuff$Mode;->SRC_ATOP:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {v1, v2, v4}, Landroid/graphics/PorterDuffColorFilter;-><init>(ILandroid/graphics/PorterDuff$Mode;)V

    sput-object v1, Lcom/hozonauto/sr/view/RoundCornerDrawable;->filter8:Landroid/graphics/PorterDuffColorFilter;

    .line 392
    new-instance v1, Landroid/graphics/PorterDuffColorFilter;

    const/16 v2, 0xb1

    const/16 v4, 0xf4

    const/16 v5, 0xd8

    invoke-static {v15, v2, v5, v4}, Landroid/graphics/Color;->argb(IIII)I

    move-result v2

    sget-object v4, Landroid/graphics/PorterDuff$Mode;->SRC_ATOP:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {v1, v2, v4}, Landroid/graphics/PorterDuffColorFilter;-><init>(ILandroid/graphics/PorterDuff$Mode;)V

    sput-object v1, Lcom/hozonauto/sr/view/RoundCornerDrawable;->filter10:Landroid/graphics/PorterDuffColorFilter;

    .line 393
    new-instance v1, Landroid/graphics/PorterDuffColorFilter;

    const/16 v2, 0xf0

    const/16 v4, 0xae

    const/16 v5, 0xd5

    invoke-static {v15, v4, v5, v2}, Landroid/graphics/Color;->argb(IIII)I

    move-result v2

    sget-object v4, Landroid/graphics/PorterDuff$Mode;->SRC_ATOP:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {v1, v2, v4}, Landroid/graphics/PorterDuffColorFilter;-><init>(ILandroid/graphics/PorterDuff$Mode;)V

    sput-object v1, Lcom/hozonauto/sr/view/RoundCornerDrawable;->filter12:Landroid/graphics/PorterDuffColorFilter;

    goto/16 :goto_2

    .line 394
    :cond_13
    aget v4, v1, v2

    const/16 v5, -0x12c

    if-lt v4, v5, :cond_14

    .line 395
    new-instance v1, Landroid/graphics/PorterDuffColorFilter;

    const/16 v2, 0x19

    const/16 v4, 0x30

    invoke-static {v15, v2, v11, v4}, Landroid/graphics/Color;->argb(IIII)I

    move-result v2

    sget-object v5, Landroid/graphics/PorterDuff$Mode;->SRC_ATOP:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {v1, v2, v5}, Landroid/graphics/PorterDuffColorFilter;-><init>(ILandroid/graphics/PorterDuff$Mode;)V

    sput-object v1, Lcom/hozonauto/sr/view/RoundCornerDrawable;->filter2:Landroid/graphics/PorterDuffColorFilter;

    .line 396
    new-instance v1, Landroid/graphics/PorterDuffColorFilter;

    const/16 v2, 0x17

    invoke-static {v15, v2, v11, v4}, Landroid/graphics/Color;->argb(IIII)I

    move-result v4

    sget-object v5, Landroid/graphics/PorterDuff$Mode;->SRC_ATOP:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {v1, v4, v5}, Landroid/graphics/PorterDuffColorFilter;-><init>(ILandroid/graphics/PorterDuff$Mode;)V

    sput-object v1, Lcom/hozonauto/sr/view/RoundCornerDrawable;->filter4:Landroid/graphics/PorterDuffColorFilter;

    .line 397
    new-instance v1, Landroid/graphics/PorterDuffColorFilter;

    const/16 v4, 0x2f

    const/16 v5, 0x11

    invoke-static {v15, v2, v5, v4}, Landroid/graphics/Color;->argb(IIII)I

    move-result v2

    sget-object v4, Landroid/graphics/PorterDuff$Mode;->SRC_ATOP:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {v1, v2, v4}, Landroid/graphics/PorterDuffColorFilter;-><init>(ILandroid/graphics/PorterDuff$Mode;)V

    sput-object v1, Lcom/hozonauto/sr/view/RoundCornerDrawable;->filter6:Landroid/graphics/PorterDuffColorFilter;

    .line 399
    new-instance v1, Landroid/graphics/PorterDuffColorFilter;

    const/16 v2, 0xb9

    const/16 v4, 0xd9

    const/16 v5, 0xf6

    invoke-static {v15, v2, v4, v5}, Landroid/graphics/Color;->argb(IIII)I

    move-result v2

    sget-object v4, Landroid/graphics/PorterDuff$Mode;->SRC_ATOP:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {v1, v2, v4}, Landroid/graphics/PorterDuffColorFilter;-><init>(ILandroid/graphics/PorterDuff$Mode;)V

    sput-object v1, Lcom/hozonauto/sr/view/RoundCornerDrawable;->filter8:Landroid/graphics/PorterDuffColorFilter;

    .line 400
    new-instance v1, Landroid/graphics/PorterDuffColorFilter;

    const/16 v2, 0xb4

    const/16 v4, 0xf3

    invoke-static {v15, v2, v6, v4}, Landroid/graphics/Color;->argb(IIII)I

    move-result v2

    sget-object v4, Landroid/graphics/PorterDuff$Mode;->SRC_ATOP:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {v1, v2, v4}, Landroid/graphics/PorterDuffColorFilter;-><init>(ILandroid/graphics/PorterDuff$Mode;)V

    sput-object v1, Lcom/hozonauto/sr/view/RoundCornerDrawable;->filter10:Landroid/graphics/PorterDuffColorFilter;

    .line 401
    new-instance v1, Landroid/graphics/PorterDuffColorFilter;

    const/16 v2, 0xb2

    const/16 v4, 0xf0

    invoke-static {v15, v2, v9, v4}, Landroid/graphics/Color;->argb(IIII)I

    move-result v2

    sget-object v4, Landroid/graphics/PorterDuff$Mode;->SRC_ATOP:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {v1, v2, v4}, Landroid/graphics/PorterDuffColorFilter;-><init>(ILandroid/graphics/PorterDuff$Mode;)V

    sput-object v1, Lcom/hozonauto/sr/view/RoundCornerDrawable;->filter12:Landroid/graphics/PorterDuffColorFilter;

    goto/16 :goto_2

    .line 402
    :cond_14
    aget v4, v1, v2

    const/16 v5, -0x190

    if-lt v4, v5, :cond_15

    .line 403
    new-instance v1, Landroid/graphics/PorterDuffColorFilter;

    const/16 v2, 0x19

    invoke-static {v15, v2, v11, v8}, Landroid/graphics/Color;->argb(IIII)I

    move-result v2

    sget-object v4, Landroid/graphics/PorterDuff$Mode;->SRC_ATOP:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {v1, v2, v4}, Landroid/graphics/PorterDuffColorFilter;-><init>(ILandroid/graphics/PorterDuff$Mode;)V

    sput-object v1, Lcom/hozonauto/sr/view/RoundCornerDrawable;->filter2:Landroid/graphics/PorterDuffColorFilter;

    .line 404
    new-instance v1, Landroid/graphics/PorterDuffColorFilter;

    const/16 v2, 0x18

    invoke-static {v15, v2, v11, v8}, Landroid/graphics/Color;->argb(IIII)I

    move-result v4

    sget-object v5, Landroid/graphics/PorterDuff$Mode;->SRC_ATOP:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {v1, v4, v5}, Landroid/graphics/PorterDuffColorFilter;-><init>(ILandroid/graphics/PorterDuff$Mode;)V

    sput-object v1, Lcom/hozonauto/sr/view/RoundCornerDrawable;->filter4:Landroid/graphics/PorterDuffColorFilter;

    .line 405
    new-instance v1, Landroid/graphics/PorterDuffColorFilter;

    const/16 v4, 0x30

    const/16 v5, 0x11

    invoke-static {v15, v2, v5, v4}, Landroid/graphics/Color;->argb(IIII)I

    move-result v2

    sget-object v4, Landroid/graphics/PorterDuff$Mode;->SRC_ATOP:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {v1, v2, v4}, Landroid/graphics/PorterDuffColorFilter;-><init>(ILandroid/graphics/PorterDuff$Mode;)V

    sput-object v1, Lcom/hozonauto/sr/view/RoundCornerDrawable;->filter6:Landroid/graphics/PorterDuffColorFilter;

    .line 407
    new-instance v1, Landroid/graphics/PorterDuffColorFilter;

    const/16 v2, 0xbc

    const/16 v4, 0xd8

    invoke-static {v15, v2, v4, v14}, Landroid/graphics/Color;->argb(IIII)I

    move-result v2

    sget-object v4, Landroid/graphics/PorterDuff$Mode;->SRC_ATOP:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {v1, v2, v4}, Landroid/graphics/PorterDuffColorFilter;-><init>(ILandroid/graphics/PorterDuff$Mode;)V

    sput-object v1, Lcom/hozonauto/sr/view/RoundCornerDrawable;->filter8:Landroid/graphics/PorterDuffColorFilter;

    .line 408
    new-instance v1, Landroid/graphics/PorterDuffColorFilter;

    const/16 v2, 0xb7

    const/16 v4, 0xd6

    const/16 v5, 0xf3

    invoke-static {v15, v2, v4, v5}, Landroid/graphics/Color;->argb(IIII)I

    move-result v2

    sget-object v4, Landroid/graphics/PorterDuff$Mode;->SRC_ATOP:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {v1, v2, v4}, Landroid/graphics/PorterDuffColorFilter;-><init>(ILandroid/graphics/PorterDuff$Mode;)V

    sput-object v1, Lcom/hozonauto/sr/view/RoundCornerDrawable;->filter10:Landroid/graphics/PorterDuffColorFilter;

    .line 409
    new-instance v1, Landroid/graphics/PorterDuffColorFilter;

    const/16 v2, 0xb6

    const/16 v4, 0xd3

    const/16 v5, 0xef

    invoke-static {v15, v2, v4, v5}, Landroid/graphics/Color;->argb(IIII)I

    move-result v2

    sget-object v4, Landroid/graphics/PorterDuff$Mode;->SRC_ATOP:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {v1, v2, v4}, Landroid/graphics/PorterDuffColorFilter;-><init>(ILandroid/graphics/PorterDuff$Mode;)V

    sput-object v1, Lcom/hozonauto/sr/view/RoundCornerDrawable;->filter12:Landroid/graphics/PorterDuffColorFilter;

    goto/16 :goto_2

    .line 410
    :cond_15
    aget v1, v1, v2

    const/16 v2, -0x1f4

    if-lt v1, v2, :cond_16

    .line 411
    new-instance v1, Landroid/graphics/PorterDuffColorFilter;

    const/16 v2, 0x19

    invoke-static {v15, v2, v11, v8}, Landroid/graphics/Color;->argb(IIII)I

    move-result v2

    sget-object v4, Landroid/graphics/PorterDuff$Mode;->SRC_ATOP:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {v1, v2, v4}, Landroid/graphics/PorterDuffColorFilter;-><init>(ILandroid/graphics/PorterDuff$Mode;)V

    sput-object v1, Lcom/hozonauto/sr/view/RoundCornerDrawable;->filter2:Landroid/graphics/PorterDuffColorFilter;

    .line 412
    new-instance v1, Landroid/graphics/PorterDuffColorFilter;

    const/16 v2, 0x18

    invoke-static {v15, v2, v11, v8}, Landroid/graphics/Color;->argb(IIII)I

    move-result v4

    sget-object v5, Landroid/graphics/PorterDuff$Mode;->SRC_ATOP:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {v1, v4, v5}, Landroid/graphics/PorterDuffColorFilter;-><init>(ILandroid/graphics/PorterDuff$Mode;)V

    sput-object v1, Lcom/hozonauto/sr/view/RoundCornerDrawable;->filter4:Landroid/graphics/PorterDuffColorFilter;

    .line 413
    new-instance v1, Landroid/graphics/PorterDuffColorFilter;

    const/16 v4, 0x30

    invoke-static {v15, v2, v11, v4}, Landroid/graphics/Color;->argb(IIII)I

    move-result v2

    sget-object v4, Landroid/graphics/PorterDuff$Mode;->SRC_ATOP:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {v1, v2, v4}, Landroid/graphics/PorterDuffColorFilter;-><init>(ILandroid/graphics/PorterDuff$Mode;)V

    sput-object v1, Lcom/hozonauto/sr/view/RoundCornerDrawable;->filter6:Landroid/graphics/PorterDuffColorFilter;

    .line 415
    new-instance v1, Landroid/graphics/PorterDuffColorFilter;

    invoke-static {v15, v13, v6, v14}, Landroid/graphics/Color;->argb(IIII)I

    move-result v2

    sget-object v4, Landroid/graphics/PorterDuff$Mode;->SRC_ATOP:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {v1, v2, v4}, Landroid/graphics/PorterDuffColorFilter;-><init>(ILandroid/graphics/PorterDuff$Mode;)V

    sput-object v1, Lcom/hozonauto/sr/view/RoundCornerDrawable;->filter8:Landroid/graphics/PorterDuffColorFilter;

    .line 416
    new-instance v1, Landroid/graphics/PorterDuffColorFilter;

    const/16 v2, 0xba

    const/16 v4, 0xf2

    const/16 v5, 0xd8

    invoke-static {v15, v2, v5, v4}, Landroid/graphics/Color;->argb(IIII)I

    move-result v2

    sget-object v4, Landroid/graphics/PorterDuff$Mode;->SRC_ATOP:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {v1, v2, v4}, Landroid/graphics/PorterDuffColorFilter;-><init>(ILandroid/graphics/PorterDuff$Mode;)V

    sput-object v1, Lcom/hozonauto/sr/view/RoundCornerDrawable;->filter10:Landroid/graphics/PorterDuffColorFilter;

    .line 417
    new-instance v1, Landroid/graphics/PorterDuffColorFilter;

    const/16 v2, 0xb9

    const/16 v4, 0xd2

    const/16 v5, 0xef

    invoke-static {v15, v2, v4, v5}, Landroid/graphics/Color;->argb(IIII)I

    move-result v2

    sget-object v4, Landroid/graphics/PorterDuff$Mode;->SRC_ATOP:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {v1, v2, v4}, Landroid/graphics/PorterDuffColorFilter;-><init>(ILandroid/graphics/PorterDuff$Mode;)V

    sput-object v1, Lcom/hozonauto/sr/view/RoundCornerDrawable;->filter12:Landroid/graphics/PorterDuffColorFilter;

    goto :goto_2

    .line 419
    :cond_16
    new-instance v1, Landroid/graphics/PorterDuffColorFilter;

    const/16 v2, 0x1a

    const/16 v4, 0x11

    invoke-static {v15, v2, v4, v8}, Landroid/graphics/Color;->argb(IIII)I

    move-result v4

    sget-object v5, Landroid/graphics/PorterDuff$Mode;->SRC_ATOP:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {v1, v4, v5}, Landroid/graphics/PorterDuffColorFilter;-><init>(ILandroid/graphics/PorterDuff$Mode;)V

    sput-object v1, Lcom/hozonauto/sr/view/RoundCornerDrawable;->filter2:Landroid/graphics/PorterDuffColorFilter;

    .line 420
    new-instance v1, Landroid/graphics/PorterDuffColorFilter;

    const/16 v4, 0x33

    invoke-static {v15, v2, v11, v4}, Landroid/graphics/Color;->argb(IIII)I

    move-result v4

    sget-object v5, Landroid/graphics/PorterDuff$Mode;->SRC_ATOP:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {v1, v4, v5}, Landroid/graphics/PorterDuffColorFilter;-><init>(ILandroid/graphics/PorterDuff$Mode;)V

    sput-object v1, Lcom/hozonauto/sr/view/RoundCornerDrawable;->filter4:Landroid/graphics/PorterDuffColorFilter;

    .line 421
    new-instance v1, Landroid/graphics/PorterDuffColorFilter;

    const/16 v4, 0x32

    invoke-static {v15, v2, v11, v4}, Landroid/graphics/Color;->argb(IIII)I

    move-result v2

    sget-object v4, Landroid/graphics/PorterDuff$Mode;->SRC_ATOP:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {v1, v2, v4}, Landroid/graphics/PorterDuffColorFilter;-><init>(ILandroid/graphics/PorterDuff$Mode;)V

    sput-object v1, Lcom/hozonauto/sr/view/RoundCornerDrawable;->filter6:Landroid/graphics/PorterDuffColorFilter;

    .line 423
    new-instance v1, Landroid/graphics/PorterDuffColorFilter;

    const/16 v2, 0xc1

    invoke-static {v15, v2, v6, v14}, Landroid/graphics/Color;->argb(IIII)I

    move-result v2

    sget-object v4, Landroid/graphics/PorterDuff$Mode;->SRC_ATOP:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {v1, v2, v4}, Landroid/graphics/PorterDuffColorFilter;-><init>(ILandroid/graphics/PorterDuff$Mode;)V

    sput-object v1, Lcom/hozonauto/sr/view/RoundCornerDrawable;->filter8:Landroid/graphics/PorterDuffColorFilter;

    .line 424
    new-instance v1, Landroid/graphics/PorterDuffColorFilter;

    const/16 v2, 0xf2

    invoke-static {v15, v13, v9, v2}, Landroid/graphics/Color;->argb(IIII)I

    move-result v2

    sget-object v4, Landroid/graphics/PorterDuff$Mode;->SRC_ATOP:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {v1, v2, v4}, Landroid/graphics/PorterDuffColorFilter;-><init>(ILandroid/graphics/PorterDuff$Mode;)V

    sput-object v1, Lcom/hozonauto/sr/view/RoundCornerDrawable;->filter10:Landroid/graphics/PorterDuffColorFilter;

    .line 425
    new-instance v1, Landroid/graphics/PorterDuffColorFilter;

    const/16 v2, 0xbd

    const/16 v4, 0xd2

    const/16 v5, 0xef

    invoke-static {v15, v2, v4, v5}, Landroid/graphics/Color;->argb(IIII)I

    move-result v2

    sget-object v4, Landroid/graphics/PorterDuff$Mode;->SRC_ATOP:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {v1, v2, v4}, Landroid/graphics/PorterDuffColorFilter;-><init>(ILandroid/graphics/PorterDuff$Mode;)V

    sput-object v1, Lcom/hozonauto/sr/view/RoundCornerDrawable;->filter12:Landroid/graphics/PorterDuffColorFilter;

    .line 427
    :goto_2
    iget-object v1, v0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->fl_unity_frame:Landroid/widget/FrameLayout;

    if-eqz v1, :cond_17

    .line 428
    invoke-virtual {v1}, Landroid/widget/FrameLayout;->invalidate()V

    .line 430
    :cond_17
    sput v3, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->srLoactionLevel:I

    :cond_18
    return-void
.end method


# virtual methods
.method public cardSizeChanged(Lcom/hozonauto/commonbase/bean/CardSizeChangeBean;)V
    .locals 1
    .annotation runtime Lorg/greenrobot/eventbus/Subscribe;
        threadMode = .enum Lorg/greenrobot/eventbus/ThreadMode;->MAIN:Lorg/greenrobot/eventbus/ThreadMode;
    .end annotation

    .line 156
    iget-boolean v0, p1, Lcom/hozonauto/commonbase/bean/CardSizeChangeBean;->isStart:Z

    if-eqz v0, :cond_0

    iget-boolean v0, p1, Lcom/hozonauto/commonbase/bean/CardSizeChangeBean;->isSrBig:Z

    if-eqz v0, :cond_0

    .line 157
    invoke-direct {p0}, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->changeToBigCard()V

    goto :goto_0

    .line 158
    :cond_0
    iget-boolean v0, p1, Lcom/hozonauto/commonbase/bean/CardSizeChangeBean;->isStart:Z

    if-nez v0, :cond_1

    iget-boolean p1, p1, Lcom/hozonauto/commonbase/bean/CardSizeChangeBean;->isSrBig:Z

    if-nez p1, :cond_1

    .line 159
    invoke-virtual {p0}, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->changeToSmallCard()V

    :cond_1
    :goto_0
    return-void
.end method

.method public changeToSmallCard()V
    .locals 4

    const/4 v0, 0x0

    .line 100
    iput-boolean v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->isInBigLayout:Z

    .line 102
    iget-object v1, p0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->tbtLayout:Landroid/widget/FrameLayout;

    invoke-virtual {v1}, Landroid/widget/FrameLayout;->getVisibility()I

    move-result v1

    if-nez v1, :cond_0

    .line 109
    iput-boolean v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->isMoveFromUser:Z

    move v1, v0

    goto :goto_0

    .line 111
    :cond_0
    iget v1, p0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->currentPage:I

    .line 113
    :goto_0
    iget-object v2, p0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->tbtLayout:Landroid/widget/FrameLayout;

    invoke-virtual {v2}, Landroid/widget/FrameLayout;->getParent()Landroid/view/ViewParent;

    move-result-object v2

    check-cast v2, Landroid/view/ViewGroup;

    iget-object v3, p0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->tbtLayout:Landroid/widget/FrameLayout;

    invoke-virtual {v2, v3}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    .line 114
    iget-object v2, p0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->tbtLayout:Landroid/widget/FrameLayout;

    invoke-virtual {p0, v2, v0}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;I)V

    .line 115
    invoke-virtual {p0}, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->requestLayout()V

    .line 116
    iput v1, p0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->overridePage:I

    .line 117
    iput v1, p0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->currentPage:I
    # sr_display_041_begin
    invoke-direct {p0}, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->sSrPageWrite()V
    # sr_display_041_end

    .line 118
    iput v1, p0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->lastPage:I

    .line 119
    sget v0, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;->isSmallCard:I

    sget v1, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;->SMALL_CARD:I

    if-ne v0, v1, :cond_1

    .line 120
    invoke-virtual {p0}, Landroid/widget/FrameLayout;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    invoke-virtual {p0}, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->getCurrentVisualPage()I

    move-result v1

    const-string v2, "smallCardIndex"

    invoke-static {v0, v2, v1}, Landroid/provider/Settings$Global;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z

    .line 122
    :cond_1
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->cardScrollChangeListener:Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout$ICardScrollChangeListener;

    if-eqz v0, :cond_2

    .line 123
    invoke-virtual {p0}, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->getCurrentVisualPage()I

    move-result v1

    invoke-interface {v0, v1}, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout$ICardScrollChangeListener;->onPageChanged(I)V

    :cond_2
    return-void
.end method

.method protected dispatchDraw(Landroid/graphics/Canvas;)V
    .locals 13

    .line 451
    invoke-super {p0, p1}, Landroid/widget/FrameLayout;->dispatchDraw(Landroid/graphics/Canvas;)V

    .line 452
    invoke-static {}, Lcom/hozonauto/commonbase/utils/CarConfig;->isEp40OrEp36()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x0

    move v1, v0

    move v2, v1

    .line 456
    :goto_0
    invoke-virtual {p0}, Landroid/widget/FrameLayout;->getChildCount()I

    move-result v3

    if-ge v1, v3, :cond_2

    .line 457
    invoke-virtual {p0, v1}, Landroid/widget/FrameLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    invoke-virtual {v3}, Landroid/view/View;->getVisibility()I

    move-result v3

    if-nez v3, :cond_1

    add-int/lit8 v2, v2, 0x1

    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 461
    :cond_2
    iget v1, p0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->BigHalfLength:I

    mul-int/lit8 v1, v1, 0x2

    add-int/lit8 v3, v2, -0x1

    iget v4, p0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->SmallHalfLength:I

    mul-int/lit8 v4, v4, 0x2

    iget v5, p0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->HGap:I

    add-int/2addr v4, v5

    mul-int/2addr v3, v4

    add-int/2addr v1, v3

    .line 462
    invoke-virtual {p0}, Landroid/widget/FrameLayout;->getWidth()I

    move-result v3

    sub-int/2addr v3, v1

    div-int/lit8 v3, v3, 0x2

    :goto_1
    if-ge v0, v2, :cond_4

    .line 464
    iget v1, p0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->currentPage:I

    if-ne v0, v1, :cond_3

    .line 465
    iget-object v1, p0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->paint:Landroid/graphics/Paint;

    invoke-virtual {p0}, Landroid/widget/FrameLayout;->getContext()Landroid/content/Context;

    move-result-object v4

    const v5, 0x7f050096

    invoke-static {v4, v5}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v4

    invoke-virtual {v1, v4}, Landroid/graphics/Paint;->setColor(I)V

    int-to-float v6, v3

    .line 466
    invoke-virtual {p0}, Landroid/widget/FrameLayout;->getHeight()I

    move-result v1

    add-int/lit8 v1, v1, -0xc

    iget v4, p0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->SmallHalfLength:I

    mul-int/lit8 v4, v4, 0x2

    sub-int/2addr v1, v4

    int-to-float v7, v1

    iget v1, p0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->BigHalfLength:I

    mul-int/lit8 v1, v1, 0x2

    add-int/2addr v1, v3

    int-to-float v8, v1

    .line 467
    invoke-virtual {p0}, Landroid/widget/FrameLayout;->getHeight()I

    move-result v1

    add-int/lit8 v1, v1, -0xc

    int-to-float v9, v1

    iget v1, p0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->SmallHalfLength:I

    int-to-float v10, v1

    int-to-float v11, v1

    iget-object v12, p0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->paint:Landroid/graphics/Paint;

    move-object v5, p1

    .line 466
    invoke-virtual/range {v5 .. v12}, Landroid/graphics/Canvas;->drawRoundRect(FFFFFFLandroid/graphics/Paint;)V

    .line 468
    iget v1, p0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->BigHalfLength:I

    mul-int/lit8 v1, v1, 0x2

    iget v4, p0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->HGap:I

    goto :goto_2

    .line 470
    :cond_3
    iget-object v1, p0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->paint:Landroid/graphics/Paint;

    invoke-virtual {p0}, Landroid/widget/FrameLayout;->getContext()Landroid/content/Context;

    move-result-object v4

    const v5, 0x7f050095

    invoke-static {v4, v5}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v4

    invoke-virtual {v1, v4}, Landroid/graphics/Paint;->setColor(I)V

    .line 471
    iget v1, p0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->SmallHalfLength:I

    add-int/2addr v1, v3

    int-to-float v1, v1

    invoke-virtual {p0}, Landroid/widget/FrameLayout;->getHeight()I

    move-result v4

    add-int/lit8 v4, v4, -0xc

    iget v5, p0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->SmallHalfLength:I

    sub-int/2addr v4, v5

    int-to-float v4, v4

    int-to-float v5, v5

    iget-object v6, p0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v4, v5, v6}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 472
    iget v1, p0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->SmallHalfLength:I

    mul-int/lit8 v1, v1, 0x2

    iget v4, p0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->HGap:I

    :goto_2
    add-int/2addr v1, v4

    add-int/2addr v3, v1

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_4
    return-void
.end method

.method public dispatchTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 7

    .line 560
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->mVelocityTracker:Landroid/view/VelocityTracker;

    if-nez v0, :cond_0

    .line 561
    invoke-static {}, Landroid/view/VelocityTracker;->obtain()Landroid/view/VelocityTracker;

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->mVelocityTracker:Landroid/view/VelocityTracker;

    .line 563
    :cond_0
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->mVelocityTracker:Landroid/view/VelocityTracker;

    invoke-virtual {v0, p1}, Landroid/view/VelocityTracker;->addMovement(Landroid/view/MotionEvent;)V

    .line 564
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    and-int/lit16 v0, v0, 0xff

    const/4 v1, 0x0

    const/high16 v2, -0x80000000

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-eqz v0, :cond_f

    if-eq v0, v4, :cond_b

    const/4 v5, 0x2

    if-eq v0, v5, :cond_3

    const/4 v5, 0x3

    if-eq v0, v5, :cond_b

    const/4 v1, 0x6

    if-eq v0, v1, :cond_1

    goto/16 :goto_3

    .line 642
    :cond_1
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    const v1, 0xff00

    and-int/2addr v0, v1

    shr-int/lit8 v0, v0, 0x8

    .line 643
    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->getPointerId(I)I

    move-result v1

    .line 644
    iget v5, p0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->mActivePointerId:I

    if-ne v1, v5, :cond_11

    if-nez v0, :cond_2

    move v0, v4

    goto :goto_0

    :cond_2
    move v0, v3

    .line 649
    :goto_0
    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->getX(I)F

    move-result v1

    float-to-int v1, v1

    iput v1, p0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->mMotionDownX:I

    .line 650
    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->getY(I)F

    move-result v1

    float-to-int v1, v1

    iput v1, p0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->mMotionDownY:I

    .line 651
    iput v3, p0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->mMotionCorrection:I

    .line 652
    iput v2, p0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->mLastX:I

    .line 653
    iput v3, p0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->moveDirection:I

    .line 654
    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->getPointerId(I)I

    move-result v0

    iput v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->mActivePointerId:I

    .line 655
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->mVelocityTracker:Landroid/view/VelocityTracker;

    if-eqz v0, :cond_11

    .line 656
    invoke-virtual {v0}, Landroid/view/VelocityTracker;->clear()V

    goto/16 :goto_3

    .line 586
    :cond_3
    iget v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->mActivePointerId:I

    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->findPointerIndex(I)I

    move-result v0

    .line 587
    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->getX(I)F

    move-result v1

    float-to-int v1, v1

    .line 588
    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->getY(I)F

    move-result v0

    float-to-int v0, v0

    .line 589
    iget v3, p0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->mMotionDownX:I

    sub-int v3, v1, v3

    invoke-static {v3}, Ljava/lang/Math;->abs(I)I

    move-result v3

    .line 590
    iget-boolean v6, p0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->shouldIntercept:Z

    if-nez v6, :cond_4

    iget v6, p0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->mTouchSlop:I

    if-le v3, v6, :cond_4

    iget v6, p0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->mMotionDownY:I

    sub-int/2addr v0, v6

    invoke-static {v0}, Ljava/lang/Math;->abs(I)I

    move-result v0

    if-le v3, v0, :cond_4

    iget-boolean v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->interceptChildEvent:Z

    if-eqz v0, :cond_4

    .line 591
    iput-boolean v4, p0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->shouldIntercept:Z

    .line 592
    iput v3, p0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->mMotionCorrection:I

    .line 593
    invoke-direct {p0, v4}, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->requestParentDisallowInterceptTouchEvent(Z)V

    .line 595
    :cond_4
    iget-boolean v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->shouldIntercept:Z

    if-eqz v0, :cond_11

    .line 596
    iget v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->mMotionCorrection:I

    sub-int/2addr v3, v0

    .line 597
    iget v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->mLastX:I

    if-eq v0, v2, :cond_5

    sub-int v3, v1, v0

    .line 598
    :cond_5
    iput v1, p0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->mLastX:I

    if-gez v3, :cond_6

    .line 600
    iput v5, p0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->moveDirection:I

    goto :goto_1

    .line 602
    :cond_6
    iput v4, p0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->moveDirection:I

    .line 605
    :goto_1
    invoke-static {}, Lcom/hozonauto/commonbase/utils/CarConfig;->isEp40OrEp36()Z

    move-result v0

    const/4 v1, -0x1

    if-eqz v0, :cond_7

    .line 606
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->raceCardSrollLayout:Landroid/widget/FrameLayout;

    .line 607
    invoke-virtual {v0}, Landroid/view/View;->getX()F

    move-result v0

    float-to-int v0, v0

    goto :goto_2

    :cond_7
    move v0, v1

    .line 609
    :goto_2
    invoke-virtual {p0, v3, v4}, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->trackMotionScroll(IZ)Z

    .line 610
    invoke-static {}, Lcom/hozonauto/commonbase/utils/CarConfig;->isEp40OrEp36()Z

    move-result v2

    if-eqz v2, :cond_8

    .line 611
    iget-object v1, p0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->raceCardSrollLayout:Landroid/widget/FrameLayout;

    .line 612
    invoke-virtual {v1}, Landroid/view/View;->getX()F

    move-result v1

    float-to-int v1, v1

    :cond_8
    const/16 v2, 0x248

    if-lt v0, v2, :cond_9

    if-le v1, v2, :cond_a

    :cond_9
    const/16 v2, -0x248

    if-gt v0, v2, :cond_11

    if-lt v1, v2, :cond_11

    .line 616
    :cond_a
    new-instance v0, Landroid/content/Intent;

    const-string v1, "com.multiwindow.widgetAttached"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v1, "name"

    const-string v2, "com.hozon.profile/com.hozon.profile.widget.RaceWidgetProvider"

    .line 617
    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 618
    invoke-virtual {p0}, Landroid/widget/FrameLayout;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/content/Context;->sendBroadcast(Landroid/content/Intent;)V

    goto/16 :goto_3

    .line 624
    :cond_b
    iget-boolean v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->shouldIntercept:Z

    if-eqz v0, :cond_d

    .line 625
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->mVelocityTracker:Landroid/view/VelocityTracker;

    const/16 v2, 0x3e8

    iget v5, p0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->mMaximumVelocity:I

    int-to-float v5, v5

    invoke-virtual {v0, v2, v5}, Landroid/view/VelocityTracker;->computeCurrentVelocity(IF)V

    .line 626
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->mVelocityTracker:Landroid/view/VelocityTracker;

    iget v2, p0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->mActivePointerId:I

    invoke-virtual {v0, v2}, Landroid/view/VelocityTracker;->getXVelocity(I)F

    move-result v0

    float-to-int v0, v0

    .line 628
    iget-object v2, p0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->mFlingRunnable:Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout$FlingRunnable;

    if-nez v2, :cond_c

    .line 629
    new-instance v2, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout$FlingRunnable;

    invoke-direct {v2, p0, v1}, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout$FlingRunnable;-><init>(Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout$1;)V

    iput-object v2, p0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->mFlingRunnable:Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout$FlingRunnable;

    .line 631
    :cond_c
    iget-object v2, p0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->mFlingRunnable:Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout$FlingRunnable;

    neg-int v0, v0

    invoke-virtual {v2, v0}, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout$FlingRunnable;->start(I)V

    .line 634
    :cond_d
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->mVelocityTracker:Landroid/view/VelocityTracker;

    if-eqz v0, :cond_e

    .line 635
    invoke-virtual {v0}, Landroid/view/VelocityTracker;->recycle()V

    .line 636
    iput-object v1, p0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->mVelocityTracker:Landroid/view/VelocityTracker;

    .line 638
    :cond_e
    iput-boolean v4, p0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->interceptChildEvent:Z

    .line 639
    iput v3, p0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->moveDirection:I

    goto :goto_3

    .line 567
    :cond_f
    iput v3, p0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->moveDirection:I

    .line 568
    invoke-virtual {p1, v3}, Landroid/view/MotionEvent;->getPointerId(I)I

    move-result v0

    iput v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->mActivePointerId:I

    .line 569
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    float-to-int v0, v0

    iput v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->mMotionDownX:I

    .line 570
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v0

    float-to-int v0, v0

    iput v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->mMotionDownY:I

    .line 571
    iput v2, p0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->mLastX:I

    .line 573
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->mFlingRunnable:Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout$FlingRunnable;

    if-nez v0, :cond_10

    .line 574
    new-instance v0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout$FlingRunnable;

    invoke-direct {v0, p0, v1}, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout$FlingRunnable;-><init>(Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout$1;)V

    iput-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->mFlingRunnable:Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout$FlingRunnable;

    .line 576
    :cond_10
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->mFlingRunnable:Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout$FlingRunnable;

    invoke-virtual {v0}, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout$FlingRunnable;->isFinished()Z

    move-result v0

    if-nez v0, :cond_11

    .line 577
    iput-boolean v4, p0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->shouldIntercept:Z

    .line 578
    iput v3, p0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->mMotionCorrection:I

    .line 579
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->mainHandler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->mFlingRunnable:Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout$FlingRunnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 580
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->mFlingRunnable:Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout$FlingRunnable;

    invoke-static {v0}, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout$FlingRunnable;->access$100(Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout$FlingRunnable;)Landroid/widget/Scroller;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Scroller;->abortAnimation()V

    .line 581
    invoke-direct {p0, v4}, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->requestParentDisallowInterceptTouchEvent(Z)V

    .line 582
    invoke-virtual {p0}, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->requestLayout()V

    .line 661
    :cond_11
    :goto_3
    invoke-super {p0, p1}, Landroid/widget/FrameLayout;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z

    return v4
.end method

.method protected bridge synthetic generateDefaultLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    .locals 1

    .line 43
    invoke-super {p0}, Landroid/widget/FrameLayout;->generateDefaultLayoutParams()Landroid/widget/FrameLayout$LayoutParams;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic generateLayoutParams(Landroid/util/AttributeSet;)Landroid/view/ViewGroup$LayoutParams;
    .locals 0

    .line 43
    invoke-super {p0, p1}, Landroid/widget/FrameLayout;->generateLayoutParams(Landroid/util/AttributeSet;)Landroid/widget/FrameLayout$LayoutParams;

    move-result-object p1

    return-object p1
.end method

.method public getCurrentVisualPage()I
    .locals 6

    .line 708
    invoke-static {}, Lcom/hozonauto/commonbase/utils/CarConfig;->isEp40OrEp36()Z

    move-result v0

    if-eqz v0, :cond_6

    .line 709
    iget v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->currentPage:I

    const/4 v1, 0x0

    const/4 v2, 0x2

    const/4 v3, 0x1

    if-nez v0, :cond_1

    .line 711
    invoke-virtual {p0, v1}, Landroid/widget/FrameLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v4

    iget-object v5, p0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->raceCardSrollLayout:Landroid/widget/FrameLayout;

    if-ne v4, v5, :cond_0

    :goto_0
    move v0, v3

    goto :goto_3

    .line 713
    :cond_0
    invoke-virtual {p0, v1}, Landroid/widget/FrameLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    iget-object v3, p0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->compassCardSrollLayout:Landroid/widget/FrameLayout;

    if-ne v1, v3, :cond_5

    :goto_1
    move v0, v2

    goto :goto_3

    :cond_1
    if-ne v0, v3, :cond_3

    .line 717
    invoke-virtual {p0, v3}, Landroid/widget/FrameLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v4

    iget-object v5, p0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->mediaCardSrollLayout:Landroid/widget/FrameLayout;

    if-ne v4, v5, :cond_2

    :goto_2
    move v0, v1

    goto :goto_3

    .line 719
    :cond_2
    invoke-virtual {p0, v3}, Landroid/widget/FrameLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    iget-object v3, p0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->compassCardSrollLayout:Landroid/widget/FrameLayout;

    if-ne v1, v3, :cond_5

    goto :goto_1

    :cond_3
    if-ne v0, v2, :cond_5

    .line 723
    invoke-virtual {p0, v2}, Landroid/widget/FrameLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v4

    iget-object v5, p0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->mediaCardSrollLayout:Landroid/widget/FrameLayout;

    if-ne v4, v5, :cond_4

    goto :goto_2

    .line 725
    :cond_4
    invoke-virtual {p0, v2}, Landroid/widget/FrameLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    iget-object v2, p0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->raceCardSrollLayout:Landroid/widget/FrameLayout;

    if-ne v1, v2, :cond_5

    goto :goto_0

    :cond_5
    :goto_3
    return v0

    .line 731
    :cond_6
    iget v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->currentPage:I

    return v0
.end method

.method public bridge synthetic getOverlay()Landroid/view/ViewOverlay;
    .locals 1

    .line 43
    invoke-super {p0}, Landroid/widget/FrameLayout;->getOverlay()Landroid/view/ViewGroupOverlay;

    move-result-object v0

    return-object v0
.end method

.method public getPageAfterTbtChanged(Z)I
    .locals 1

    const/4 v0, 0x0

    if-nez p1, :cond_2

    .line 688
    iget-boolean p1, p0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->isInBigLayout:Z

    if-eqz p1, :cond_0

    .line 689
    iget v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->currentPage:I

    goto :goto_0

    .line 691
    :cond_0
    iget p1, p0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->currentPage:I

    add-int/lit8 p1, p1, -0x1

    if-gez p1, :cond_1

    goto :goto_0

    :cond_1
    move v0, p1

    goto :goto_0

    .line 697
    :cond_2
    iget-boolean p1, p0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->isInBigLayout:Z

    if-eqz p1, :cond_3

    .line 698
    iget v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->currentPage:I

    :cond_3
    :goto_0
    return v0
.end method

.method protected onAttachedToWindow()V
    .locals 1

    .line 667
    invoke-super {p0}, Landroid/widget/FrameLayout;->onAttachedToWindow()V
    # sr_display_043_begin
    const/16 v0, 0x1b
    invoke-direct {p0, v0}, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->sSrPage(I)V
    # sr_display_043_end

    .line 668
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object v0

    invoke-virtual {v0, p0}, Lorg/greenrobot/eventbus/EventBus;->register(Ljava/lang/Object;)V

    return-void
.end method

.method protected onConfigurationChanged(Landroid/content/res/Configuration;)V
    .locals 3

    .line 679
    invoke-super {p0, p1}, Landroid/widget/FrameLayout;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    .line 680
    invoke-virtual {p0}, Landroid/widget/FrameLayout;->getHeight()I

    move-result p1

    add-int/lit8 p1, p1, -0xc

    iget v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->SmallHalfLength:I

    mul-int/lit8 v0, v0, 0x2

    sub-int/2addr p1, v0

    invoke-virtual {p0}, Landroid/widget/FrameLayout;->getWidth()I

    move-result v0

    invoke-virtual {p0}, Landroid/widget/FrameLayout;->getHeight()I

    move-result v1

    add-int/lit8 v1, v1, -0xc

    const/4 v2, 0x0

    invoke-virtual {p0, v2, p1, v0, v1}, Landroid/widget/FrameLayout;->invalidate(IIII)V

    return-void
.end method

.method protected onDetachedFromWindow()V
    .locals 1

    .line 673
    invoke-super {p0}, Landroid/widget/FrameLayout;->onDetachedFromWindow()V
    # sr_display_044_begin
    const/16 v0, 0x1c
    invoke-direct {p0, v0}, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->sSrPage(I)V
    # sr_display_044_end

    .line 674
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object v0

    invoke-virtual {v0, p0}, Lorg/greenrobot/eventbus/EventBus;->unregister(Ljava/lang/Object;)V

    # sr_position_003_begin
    invoke-direct {p0}, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->sPositionDetach()V
    # sr_position_003_end
    return-void
.end method

.method protected onFinishInflate()V
    .locals 3

    .line 199
    invoke-super {p0}, Landroid/widget/FrameLayout;->onFinishInflate()V

    .line 200
    invoke-virtual {p0}, Landroid/widget/FrameLayout;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v1, "muitiWindowSrSize"

    invoke-static {v0, v1}, Landroid/provider/Settings$Global;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 201
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_0

    const-string v0, "00"

    :cond_0
    const/4 v1, 0x0

    const/4 v2, 0x1

    .line 204
    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    .line 205
    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    const v0, 0x7f09014b

    .line 206
    invoke-virtual {p0, v0}, Landroid/widget/FrameLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/FrameLayout;

    iput-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->fl_unity_frame:Landroid/widget/FrameLayout;

    .line 207
    invoke-static {}, Lcom/hozonauto/commonbase/utils/CarConfig;->isEp40OrEp36()Z

    move-result v0

    if-eqz v0, :cond_1

    const v0, 0x7f090204

    .line 208
    invoke-virtual {p0, v0}, Landroid/widget/FrameLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/FrameLayout;

    iput-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->mediaCardSrollLayout:Landroid/widget/FrameLayout;

    const v0, 0x7f090270

    .line 209
    invoke-virtual {p0, v0}, Landroid/widget/FrameLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/FrameLayout;

    iput-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->raceCardSrollLayout:Landroid/widget/FrameLayout;

    const v0, 0x7f0900c8

    .line 210
    invoke-virtual {p0, v0}, Landroid/widget/FrameLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/FrameLayout;

    iput-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->compassCardSrollLayout:Landroid/widget/FrameLayout;

    :cond_1
    return-void
.end method

.method public onInterceptTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 0

    .line 479
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result p1

    and-int/lit16 p1, p1, 0xff

    if-eqz p1, :cond_0

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    .line 482
    iput-boolean p1, p0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->shouldIntercept:Z

    const/4 p1, 0x1

    .line 483
    iput-boolean p1, p0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->interceptChildEvent:Z

    .line 486
    :goto_0
    iget-boolean p1, p0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->shouldIntercept:Z

    return p1
.end method

.method protected onLayout(ZIIII)V
    .locals 2

    const/4 p1, 0x0

    move p2, p1

    .line 270
    :goto_0
    invoke-virtual {p0}, Landroid/widget/FrameLayout;->getChildCount()I

    move-result p3

    const/16 p4, 0x8

    if-ge p2, p3, :cond_1

    .line 271
    invoke-virtual {p0, p2}, Landroid/widget/FrameLayout;->getChildAt(I)Landroid/view/View;

    move-result-object p3

    .line 272
    invoke-virtual {p3}, Landroid/view/View;->getVisibility()I

    move-result p3

    if-eq p3, p4, :cond_0

    goto :goto_1

    :cond_0
    add-int/lit8 p2, p2, 0x1

    goto :goto_0

    :cond_1
    move p2, p1

    .line 277
    :goto_1
    invoke-virtual {p0, p2}, Landroid/widget/FrameLayout;->getChildAt(I)Landroid/view/View;

    move-result-object p2

    invoke-virtual {p2}, Landroid/view/View;->getLeft()I

    move-result p2

    .line 278
    iget p3, p0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->overridePage:I

    const/4 p5, -0x1

    if-eq p3, p5, :cond_2

    .line 279
    invoke-virtual {p0}, Landroid/widget/FrameLayout;->getWidth()I

    move-result p2

    iget p3, p0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->overridePage:I

    mul-int/2addr p2, p3

    mul-int/2addr p2, p5

    .line 280
    iput p5, p0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->overridePage:I

    :cond_2
    move p3, p1

    .line 282
    :goto_2
    invoke-virtual {p0}, Landroid/widget/FrameLayout;->getChildCount()I

    move-result p5

    if-ge p3, p5, :cond_4

    .line 283
    invoke-virtual {p0, p3}, Landroid/widget/FrameLayout;->getChildAt(I)Landroid/view/View;

    move-result-object p5

    .line 284
    invoke-virtual {p5}, Landroid/view/View;->getVisibility()I

    move-result v0

    if-eq v0, p4, :cond_3

    .line 285
    invoke-virtual {p5}, Landroid/view/View;->getMeasuredWidth()I

    move-result v0

    add-int/2addr v0, p2

    invoke-virtual {p5}, Landroid/view/View;->getMeasuredHeight()I

    move-result v1

    invoke-virtual {p5, p2, p1, v0, v1}, Landroid/view/View;->layout(IIII)V

    .line 286
    invoke-virtual {p5}, Landroid/view/View;->getMeasuredWidth()I

    move-result p5

    add-int/2addr p2, p5

    :cond_3
    add-int/lit8 p3, p3, 0x1

    goto :goto_2

    .line 290
    :cond_4
    invoke-virtual {p0}, Landroid/widget/FrameLayout;->getChildCount()I

    move-result p2

    add-int/lit8 p2, p2, -0x1

    :goto_3
    if-ltz p2, :cond_6

    .line 291
    invoke-virtual {p0, p2}, Landroid/widget/FrameLayout;->getChildAt(I)Landroid/view/View;

    move-result-object p3

    .line 292
    invoke-virtual {p3}, Landroid/view/View;->getVisibility()I

    move-result p5

    if-eq p5, p4, :cond_5

    .line 293
    invoke-virtual {p3}, Landroid/view/View;->getLeft()I

    move-result p2

    invoke-virtual {p3}, Landroid/view/View;->getRight()I

    move-result p4

    if-eq p2, p4, :cond_6

    invoke-virtual {p3}, Landroid/view/View;->getRight()I

    move-result p2

    invoke-virtual {p0}, Landroid/widget/FrameLayout;->getWidth()I

    move-result p4

    if-ge p2, p4, :cond_6

    .line 294
    invoke-virtual {p0}, Landroid/widget/FrameLayout;->getWidth()I

    move-result p1

    invoke-virtual {p3}, Landroid/view/View;->getRight()I

    move-result p2

    sub-int/2addr p1, p2

    goto :goto_4

    :cond_5
    add-int/lit8 p2, p2, -0x1

    goto :goto_3

    :cond_6
    :goto_4
    if-eqz p1, :cond_7

    .line 300
    invoke-virtual {p0, p1}, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->tryOffsetChildrenLeftAndRight(I)V

    .line 302
    :cond_7
    invoke-direct {p0}, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->updateSrLoactionX()V

    # sr_position_002_begin
    invoke-direct {p0}, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->sPositionLayout()V
    # sr_position_002_end
    # sr_route_candidate_begin
    invoke-direct {p0}, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->sRouteLayout()V
    # sr_route_candidate_end
    return-void
.end method

.method protected onMeasure(II)V
    .locals 4

    .line 252
    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result p1

    .line 253
    invoke-static {}, Lcom/hozonauto/commonbase/utils/CarConfig;->isEp40OrEp36()Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 p1, 0x248

    .line 256
    :cond_0
    invoke-static {p2}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result p2

    .line 257
    invoke-virtual {p0, p1, p2}, Landroid/widget/FrameLayout;->setMeasuredDimension(II)V

    const/4 v0, 0x0

    .line 258
    :goto_0
    invoke-virtual {p0}, Landroid/widget/FrameLayout;->getChildCount()I

    move-result v1

    if-ge v0, v1, :cond_2

    .line 259
    invoke-virtual {p0, v0}, Landroid/widget/FrameLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    .line 260
    invoke-virtual {v1}, Landroid/view/View;->getVisibility()I

    move-result v2

    const/16 v3, 0x8

    if-eq v2, v3, :cond_1

    const/high16 v2, 0x40000000    # 2.0f

    .line 261
    invoke-static {p1, v2}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v3

    .line 262
    invoke-static {p2, v2}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v2

    .line 261
    invoke-virtual {v1, v3, v2}, Landroid/view/View;->measure(II)V

    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_2
    return-void
.end method

.method public requestLayout()V
    .locals 4

    .line 225
    invoke-super {p0}, Landroid/widget/FrameLayout;->requestLayout()V

    .line 226
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->mFlingRunnable:Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout$FlingRunnable;

    if-nez v0, :cond_0

    .line 227
    new-instance v0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout$FlingRunnable;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout$FlingRunnable;-><init>(Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout$1;)V

    iput-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->mFlingRunnable:Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout$FlingRunnable;

    .line 231
    :cond_0
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->mFlingRunnable:Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout$FlingRunnable;

    invoke-static {v0}, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout$FlingRunnable;->access$100(Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout$FlingRunnable;)Landroid/widget/Scroller;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Scroller;->isFinished()Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-direct {p0}, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->isMoving()Z

    move-result v0

    if-eqz v0, :cond_1

    goto :goto_0

    .line 234
    :cond_1
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->mainHandler:Landroid/os/Handler;

    if-eqz v0, :cond_2

    .line 235
    iget-object v1, p0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->mFlingRunnable:Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout$FlingRunnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 237
    :cond_2
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->mFlingRunnable:Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout$FlingRunnable;

    invoke-static {v0}, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout$FlingRunnable;->access$100(Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout$FlingRunnable;)Landroid/widget/Scroller;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Scroller;->abortAnimation()V

    .line 238
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->mFlingRunnable:Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout$FlingRunnable;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout$FlingRunnable;->updateCurrentPage(I)V

    .line 239
    iget v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->currentPage:I

    iput v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->overridePage:I

    .line 240
    invoke-virtual {p0}, Landroid/widget/FrameLayout;->getHeight()I

    move-result v0

    add-int/lit8 v0, v0, -0xc

    iget v2, p0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->SmallHalfLength:I

    mul-int/lit8 v2, v2, 0x2

    sub-int/2addr v0, v2

    invoke-virtual {p0}, Landroid/widget/FrameLayout;->getWidth()I

    move-result v2

    invoke-virtual {p0}, Landroid/widget/FrameLayout;->getHeight()I

    move-result v3

    add-int/lit8 v3, v3, -0xc

    invoke-virtual {p0, v1, v0, v2, v3}, Landroid/widget/FrameLayout;->invalidate(IIII)V

    :cond_3
    :goto_0
    return-void
.end method

.method public setCardScrollChangeListener(Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout$ICardScrollChangeListener;)V
    .locals 0

    .line 914
    iput-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->cardScrollChangeListener:Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout$ICardScrollChangeListener;

    return-void
.end method

.method public setInterceptChildEvent(Z)V
    .locals 0

    .line 904
    iput-boolean p1, p0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->interceptChildEvent:Z

    return-void
.end method

.method public setOverridePage(IZ)V
    .locals 4
    # sr_route_candidate_begin
    const/16 v3, 5
    invoke-static {p0, v3, p1, p2}, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->sRouteEnter(Ljava/lang/Object;III)Ljava/lang/Object;
    move-result-object v2
    :sr_business_start
    # sr_route_candidate_end
    # sr_display_037_begin
    invoke-direct {p0, p1, p2}, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->sSrPageRequest(IZ)V
    # sr_display_037_end

    .line 165
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "setOverridePage,page="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ",isMoveFromUser="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->isMoveFromUser:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ",currentPage="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->currentPage:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ",force="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "zzy"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    if-nez p2, :cond_1

    .line 166
    iget-boolean p2, p0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->isMoveFromUser:Z
    # sr_route_candidate_begin
    const/16 v3, 10
    invoke-static {v2, v3, p2}, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->sRoutePage(Ljava/lang/Object;II)V
    # sr_route_candidate_end

    if-nez p2, :cond_0

    iget p2, p0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->currentPage:I
    # sr_route_candidate_begin
    const/16 v3, 11
    invoke-static {v2, v3, p2}, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->sRoutePage(Ljava/lang/Object;II)V
    # sr_route_candidate_end

    if-ne p1, p2, :cond_1

    :cond_0
    # sr_display_038_begin
    const/16 v0, 0x1e
    invoke-direct {p0, v0}, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->sSrPage(I)V
    # sr_display_038_end
    # sr_route_candidate_begin
    const/16 v3, 1
    invoke-static {v2, v3}, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->sRouteExit(Ljava/lang/Object;I)V
    # sr_route_candidate_end
    return-void

    .line 169
    :cond_1
    invoke-static {}, Lcom/hozonauto/commonbase/utils/CarConfig;->isEp40OrEp36()Z

    move-result p2

    if-eqz p2, :cond_2

    .line 170
    iget-object p2, p0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->mediaCardSrollLayout:Landroid/widget/FrameLayout;

    invoke-virtual {p0, p2}, Landroid/widget/FrameLayout;->detachViewFromParent(Landroid/view/View;)V

    .line 171
    iget-object p2, p0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->raceCardSrollLayout:Landroid/widget/FrameLayout;

    invoke-virtual {p0, p2}, Landroid/widget/FrameLayout;->detachViewFromParent(Landroid/view/View;)V

    .line 172
    iget-object p2, p0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->compassCardSrollLayout:Landroid/widget/FrameLayout;

    invoke-virtual {p0, p2}, Landroid/widget/FrameLayout;->detachViewFromParent(Landroid/view/View;)V

    .line 173
    iget-object p2, p0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->mediaCardSrollLayout:Landroid/widget/FrameLayout;

    const/4 v0, 0x0

    invoke-virtual {p2}, Landroid/widget/FrameLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    invoke-virtual {p0, p2, v0, v1}, Landroid/widget/FrameLayout;->attachViewToParent(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    .line 174
    iget-object p2, p0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->raceCardSrollLayout:Landroid/widget/FrameLayout;

    const/4 v0, 0x1

    invoke-virtual {p2}, Landroid/widget/FrameLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    invoke-virtual {p0, p2, v0, v1}, Landroid/widget/FrameLayout;->attachViewToParent(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    .line 175
    iget-object p2, p0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->compassCardSrollLayout:Landroid/widget/FrameLayout;

    const/4 v0, 0x2

    invoke-virtual {p2}, Landroid/widget/FrameLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    invoke-virtual {p0, p2, v0, v1}, Landroid/widget/FrameLayout;->attachViewToParent(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    .line 177
    :cond_2
    iget-object p2, p0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->mFlingRunnable:Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout$FlingRunnable;

    if-nez p2, :cond_3

    .line 178
    new-instance p2, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout$FlingRunnable;

    const/4 v0, 0x0

    invoke-direct {p2, p0, v0}, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout$FlingRunnable;-><init>(Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout$1;)V

    iput-object p2, p0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->mFlingRunnable:Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout$FlingRunnable;

    .line 180
    :cond_3
    iget-object p2, p0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->mainHandler:Landroid/os/Handler;

    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->mFlingRunnable:Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout$FlingRunnable;

    invoke-virtual {p2, v0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 181
    iget-object p2, p0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->mFlingRunnable:Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout$FlingRunnable;

    invoke-static {p2}, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout$FlingRunnable;->access$100(Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout$FlingRunnable;)Landroid/widget/Scroller;

    move-result-object p2

    invoke-virtual {p2}, Landroid/widget/Scroller;->abortAnimation()V

    .line 182
    invoke-virtual {p0}, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->requestLayout()V

    .line 183
    iget p2, p0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->currentPage:I

    iput p2, p0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->lastPage:I

    .line 184
    iput p1, p0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->overridePage:I

    .line 185
    iput p1, p0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->currentPage:I
    # sr_route_candidate_begin
    const/16 v3, 12
    invoke-static {v2, v3, p1}, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->sRoutePage(Ljava/lang/Object;II)V
    const/4 v3, 0x1
    invoke-direct {p0, v2, v3}, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->sRouteCapture(Ljava/lang/Object;I)V
    # sr_route_candidate_end
    # sr_position_001_begin
    invoke-direct {p0}, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->sPositionRequest()V
    # sr_position_001_end
    # sr_display_042_begin
    invoke-direct {p0}, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->sSrPageWrite()V
    # sr_display_042_end

    .line 186
    sget p1, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;->isSmallCard:I

    sget p2, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;->SMALL_CARD:I

    if-ne p1, p2, :cond_4

    .line 187
    invoke-virtual {p0}, Landroid/widget/FrameLayout;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p1

    invoke-virtual {p0}, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->getCurrentVisualPage()I

    move-result p2

    const-string v0, "smallCardIndex"

    invoke-static {p1, v0, p2}, Landroid/provider/Settings$Global;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z

    .line 189
    :cond_4
    invoke-static {}, Lcom/hozonauto/commonbase/utils/CarConfig;->isEp40OrEp36()Z

    move-result p1

    if-eqz p1, :cond_5

    .line 190
    invoke-virtual {p0}, Landroid/widget/FrameLayout;->getContext()Landroid/content/Context;

    move-result-object p1

    check-cast p1, Lcom/hozonauto/multiwindow/MainActivity;

    invoke-virtual {p1}, Lcom/hozonauto/multiwindow/MainActivity;->sendCompassWidgetBroadcast()V

    .line 192
    :cond_5
    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->cardScrollChangeListener:Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout$ICardScrollChangeListener;

    if-eqz p1, :cond_6

    .line 193
    invoke-virtual {p0}, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->getCurrentVisualPage()I

    move-result p2

    invoke-interface {p1, p2}, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout$ICardScrollChangeListener;->onPageChanged(I)V

    :cond_6
    # sr_display_039_begin
    const/16 v0, 0x1e
    invoke-direct {p0, v0}, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->sSrPage(I)V
    # sr_display_039_end
    # sr_route_candidate_begin
    const/16 v3, 2
    invoke-static {v2, v3}, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->sRouteExit(Ljava/lang/Object;I)V
    # sr_route_candidate_end
    return-void
    # sr_route_candidate_begin
    :sr_business_end
    .catchall {:sr_business_start .. :sr_business_end} :sr_business_throw
    :sr_business_throw
    move-exception v3
    const/4 v0, -0x1
    invoke-static {v2, v0}, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->sRouteExit(Ljava/lang/Object;I)V
    throw v3
    # sr_route_candidate_end
.end method

.method trackMotionScroll(IZ)Z
    .locals 6

    .line 490
    invoke-virtual {p0, p1}, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->tryOffsetChildrenLeftAndRight(I)V

    const/4 p1, 0x0

    move v0, p1

    .line 492
    :goto_0
    invoke-virtual {p0}, Landroid/widget/FrameLayout;->getChildCount()I

    move-result v1

    const/16 v2, 0x8

    if-ge v0, v1, :cond_1

    .line 493
    invoke-virtual {p0, v0}, Landroid/widget/FrameLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    .line 494
    invoke-virtual {v1}, Landroid/view/View;->getVisibility()I

    move-result v1

    if-eq v1, v2, :cond_0

    goto :goto_1

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    move v0, p1

    .line 499
    :goto_1
    invoke-virtual {p0, v0}, Landroid/widget/FrameLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    const/4 v1, 0x2

    const/4 v3, 0x1

    if-eqz p2, :cond_3

    .line 502
    iget p2, p0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->currentPage:I

    if-ne p2, v1, :cond_2

    invoke-virtual {v0}, Landroid/view/View;->getLeft()I

    move-result p2

    invoke-virtual {p0}, Landroid/widget/FrameLayout;->getWidth()I

    move-result v4

    neg-int v4, v4

    if-le p2, v4, :cond_2

    .line 503
    invoke-virtual {p0}, Landroid/widget/FrameLayout;->getWidth()I

    move-result p1

    neg-int p1, p1

    invoke-virtual {v0}, Landroid/view/View;->getLeft()I

    move-result p2

    sub-int/2addr p1, p2

    invoke-virtual {p0, p1}, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->tryOffsetChildrenLeftAndRight(I)V

    return v3

    .line 505
    :cond_2
    iget p2, p0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->currentPage:I

    if-nez p2, :cond_3

    invoke-virtual {v0}, Landroid/view/View;->getLeft()I

    move-result p2

    invoke-virtual {p0}, Landroid/widget/FrameLayout;->getWidth()I

    move-result v4

    neg-int v4, v4

    if-ge p2, v4, :cond_3

    .line 506
    invoke-virtual {p0}, Landroid/widget/FrameLayout;->getWidth()I

    move-result p1

    neg-int p1, p1

    invoke-virtual {v0}, Landroid/view/View;->getLeft()I

    move-result p2

    sub-int/2addr p1, p2

    invoke-virtual {p0, p1}, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->tryOffsetChildrenLeftAndRight(I)V

    return v3

    .line 510
    :cond_3
    invoke-virtual {v0}, Landroid/view/View;->getLeft()I

    move-result p2

    if-lez p2, :cond_5

    .line 511
    invoke-static {}, Lcom/hozonauto/commonbase/utils/CarConfig;->isEp40OrEp36()Z

    move-result p2

    if-eqz p2, :cond_4

    .line 512
    invoke-virtual {p0, v1}, Landroid/widget/FrameLayout;->getChildAt(I)Landroid/view/View;

    move-result-object p2

    .line 513
    invoke-virtual {v0}, Landroid/view/View;->getLeft()I

    move-result v0

    invoke-virtual {p2}, Landroid/view/View;->getRight()I

    move-result v1

    sub-int/2addr v0, v1

    .line 514
    invoke-virtual {p2, v0}, Landroid/view/View;->offsetLeftAndRight(I)V

    .line 515
    invoke-virtual {p0, p2}, Landroid/widget/FrameLayout;->detachViewFromParent(Landroid/view/View;)V

    .line 516
    invoke-virtual {p2}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    invoke-virtual {p0, p2, p1, v0}, Landroid/widget/FrameLayout;->attachViewToParent(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    goto :goto_2

    .line 518
    :cond_4
    invoke-virtual {v0}, Landroid/view/View;->getLeft()I

    move-result p1

    neg-int p1, p1

    invoke-virtual {p0, p1}, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->tryOffsetChildrenLeftAndRight(I)V

    :goto_2
    return v3

    .line 523
    :cond_5
    invoke-virtual {p0}, Landroid/widget/FrameLayout;->getChildCount()I

    move-result p2

    sub-int/2addr p2, v3

    :goto_3
    if-ltz p2, :cond_8

    .line 524
    invoke-virtual {p0, p2}, Landroid/widget/FrameLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v4

    .line 526
    invoke-virtual {v4}, Landroid/view/View;->getVisibility()I

    move-result v5

    if-eq v5, v2, :cond_7

    .line 527
    invoke-virtual {v4}, Landroid/view/View;->getRight()I

    move-result p2

    invoke-virtual {p0}, Landroid/widget/FrameLayout;->getWidth()I

    move-result v2

    if-ge p2, v2, :cond_8

    .line 529
    invoke-static {}, Lcom/hozonauto/commonbase/utils/CarConfig;->isEp40OrEp36()Z

    move-result p1

    if-eqz p1, :cond_6

    .line 530
    invoke-virtual {v4}, Landroid/view/View;->getRight()I

    move-result p1

    invoke-virtual {v0}, Landroid/view/View;->getLeft()I

    move-result p2

    sub-int/2addr p1, p2

    .line 531
    invoke-virtual {v0, p1}, Landroid/view/View;->offsetLeftAndRight(I)V

    .line 532
    invoke-virtual {p0, v0}, Landroid/widget/FrameLayout;->detachViewFromParent(Landroid/view/View;)V

    .line 533
    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p1

    invoke-virtual {p0, v0, v1, p1}, Landroid/widget/FrameLayout;->attachViewToParent(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    goto :goto_4

    .line 535
    :cond_6
    invoke-virtual {p0}, Landroid/widget/FrameLayout;->getWidth()I

    move-result p1

    invoke-virtual {v4}, Landroid/view/View;->getRight()I

    move-result p2

    sub-int/2addr p1, p2

    invoke-virtual {p0, p1}, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->tryOffsetChildrenLeftAndRight(I)V

    :goto_4
    return v3

    :cond_7
    add-int/lit8 p2, p2, -0x1

    goto :goto_3

    :cond_8
    return p1
.end method

.method protected tryOffsetChildrenLeftAndRight(I)V
    .locals 5

    .line 546
    invoke-virtual {p0}, Landroid/widget/FrameLayout;->getChildCount()I

    move-result v0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_1

    .line 548
    invoke-virtual {p0, v1}, Landroid/widget/FrameLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    .line 549
    invoke-virtual {v2}, Landroid/view/View;->getVisibility()I

    move-result v3

    const/16 v4, 0x8

    if-eq v3, v4, :cond_0

    .line 550
    invoke-virtual {v2, p1}, Landroid/view/View;->offsetLeftAndRight(I)V

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 553
    :cond_1
    invoke-direct {p0}, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->updateSrLoactionX()V

    return-void
.end method

.method private sSrPage(I)V
    .locals 2
    :try_start_sr
    iget v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->currentPage:I
    iget-boolean v1, p0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->isInBigLayout:Z
    invoke-static {p0, p1, v0, v1}, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics;->srPoint(Ljava/lang/Object;III)V
    :try_end_sr
    .catch Ljava/lang/Throwable; {:try_start_sr .. :try_end_sr} :catch_sr
    return-void
    :catch_sr
    move-exception v0
    return-void
.end method

.method private sSrPageRequest(IZ)V
    .locals 1
    :try_start_sr
    const/16 v0, 0x1d
    invoke-static {p0, v0, p1, p2}, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics;->srPoint(Ljava/lang/Object;III)V
    :try_end_sr
    .catch Ljava/lang/Throwable; {:try_start_sr .. :try_end_sr} :catch_sr
    return-void
    :catch_sr
    move-exception v0
    return-void
.end method

.method private sSrPageWrite()V
    .locals 1
    :try_start_sr
    const/16 v0, 0x20
    invoke-direct {p0, v0}, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->sSrPage(I)V
    :try_end_sr
    .catch Ljava/lang/Throwable; {:try_start_sr .. :try_end_sr} :catch_sr
    return-void
    :catch_sr
    move-exception v0
    return-void
.end method

.method final sPosition(I)V
    .locals 7
    :try_start_position
    invoke-static {}, Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics;->isUiThread()Z
    move-result v0
    if-eqz v0, :position_done
    move-object v0, p0
    iget-object v1, p0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->fl_unity_frame:Landroid/widget/FrameLayout;
    move v2, p1
    iget v3, p0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->currentPage:I
    iget v4, p0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->overridePage:I
    invoke-direct {p0}, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->isMoving()Z
    move-result v5
    iget-object v6, p0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->mFlingRunnable:Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout$FlingRunnable;
    if-eqz v6, :position_no_fling
    invoke-virtual {v6}, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout$FlingRunnable;->isFinished()Z
    move-result v6
    goto :position_fling_ready
    :position_no_fling
    const/4 v6, -0x1
    :position_fling_ready
    invoke-static/range {v0 .. v6}, Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics;->card(Landroid/view/View;Landroid/view/View;IIIII)V
    :position_done
    :try_end_position
    .catch Ljava/lang/Throwable; {:try_start_position .. :try_end_position} :catch_position
    return-void
    :catch_position
    move-exception v0
    return-void
.end method

.method private sPositionRequest()V
    .locals 1
    :try_start_position
    const/4 v0, 1
    invoke-virtual {p0, v0}, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->sPosition(I)V
    :try_end_position
    .catch Ljava/lang/Throwable; {:try_start_position .. :try_end_position} :catch_position
    return-void
    :catch_position
    move-exception v0
    return-void
.end method

.method private sPositionLayout()V
    .locals 1
    :try_start_position
    const/4 v0, 3
    invoke-virtual {p0, v0}, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->sPosition(I)V
    :try_end_position
    .catch Ljava/lang/Throwable; {:try_start_position .. :try_end_position} :catch_position
    return-void
    :catch_position
    move-exception v0
    return-void
.end method

.method private sPositionDetach()V
    .locals 1
    :try_start_position
    invoke-static {p0}, Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics;->detach(Ljava/lang/Object;)V
    :try_end_position
    .catch Ljava/lang/Throwable; {:try_start_position .. :try_end_position} :catch_position
    return-void
    :catch_position
    move-exception v0
    return-void
.end method

.method private sRouteCapture(Ljava/lang/Object;I)V
    .locals 1
    :sr_try
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->fl_unity_frame:Landroid/widget/FrameLayout;
    invoke-static {p1, p0, v0, p2}, Lcom/hozonauto/sr/util/SrRoutingDiagnostics;->capture(Ljava/lang/Object;Landroid/view/View;Landroid/view/View;I)V
    :sr_end
    .catch Ljava/lang/Throwable; {:sr_try .. :sr_end} :sr_catch
    return-void
    :sr_catch
    move-exception v0
    return-void
.end method

.method private sRouteLayout()V
    .locals 2
    :sr_try
    const/4 v0, 0x0
    const/4 v1, 0x2
    invoke-direct {p0, v0, v1}, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->sRouteCapture(Ljava/lang/Object;I)V
    :sr_end
    .catch Ljava/lang/Throwable; {:sr_try .. :sr_end} :sr_catch
    return-void
    :sr_catch
    move-exception v0
    return-void
.end method

.method private static sRouteEnter(Ljava/lang/Object;III)Ljava/lang/Object;
    .locals 1
    :sr_try
    invoke-static {p0, p1, p2, p3}, Lcom/hozonauto/sr/util/SrRoutingDiagnostics;->enter(Ljava/lang/Object;III)Ljava/lang/Object;
    move-result-object v0
    return-object v0
    :sr_end
    .catch Ljava/lang/Throwable; {:sr_try .. :sr_end} :sr_catch
    :sr_catch
    move-exception v0
    const/4 v0, 0x0
    return-object v0
.end method

.method private static sRouteExit(Ljava/lang/Object;I)V
    .locals 1
    :sr_try
    invoke-static {p0, p1}, Lcom/hozonauto/sr/util/SrRoutingDiagnostics;->exit(Ljava/lang/Object;I)V
    return-void
    :sr_end
    .catch Ljava/lang/Throwable; {:sr_try .. :sr_end} :sr_catch
    :sr_catch
    move-exception v0
    return-void
.end method

.method private static sRoutePage(Ljava/lang/Object;II)V
    .locals 1
    :sr_try
    invoke-static {p0, p1, p2}, Lcom/hozonauto/sr/util/SrRoutingDiagnostics;->page(Ljava/lang/Object;II)V
    return-void
    :sr_end
    .catch Ljava/lang/Throwable; {:sr_try .. :sr_end} :sr_catch
    :sr_catch
    move-exception v0
    return-void
.end method
