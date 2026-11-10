.class public Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;
.super Landroid/widget/RelativeLayout;
.source "SplitConstraintLayout.java"


# static fields
.field public static BIG_CARD_HANDLER_LEFT:I = 0x1

.field public static BIG_CARD_HANDLER_RIGHT:I = 0x2

.field public static SMALL_CARD:I

.field public static isSmallCard:I


# instance fields
.field DRAG_DIRECTION_H:I

.field DRAG_DIRECTION_NONE:I

.field DRAG_DIRECTION_V:I

.field private bezierInterpolator:Lcom/hozonauto/widget/animation/BezierInterpolator;

.field downRawX:F

.field downRawY:F

.field dragDirection:I

.field private fault_root_layout:Landroid/view/View;

.field isDragging:Z

.field mHandler:Landroid/os/Handler;

.field private minTouchSlop:I

.field private moveByUser:Z

.field rawX:F

.field rawY:F

.field private right_fault_frame:Landroid/view/View;

.field private final setUseAlphaRun:Ljava/lang/Runnable;

.field private space_scrollView:Lcom/hozonauto/commonbase/widget/HzHorizontalScrollView;

.field splitDragEndAction:Ljava/lang/String;

.field splitDragStartAction:Ljava/lang/String;

.field splitDraggingAction:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 0

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .registers 3
    .param p1    # Landroid/content/Context;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param

    .line 53
    invoke-direct {p0, p1}, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;)V

    .line 125
    new-instance p1, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-direct {p1, v0}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;->mHandler:Landroid/os/Handler;

    const-string p1, "com.hozonauto.splitDragStart"

    .line 130
    iput-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;->splitDragStartAction:Ljava/lang/String;

    const-string p1, "com.hozonauto.splitDragging"

    .line 131
    iput-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;->splitDraggingAction:Ljava/lang/String;

    const-string p1, "com.hozonauto.splitDragEnd"

    .line 132
    iput-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;->splitDragEndAction:Ljava/lang/String;

    const/4 p1, 0x0

    .line 134
    iput p1, p0, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;->dragDirection:I

    .line 135
    iput p1, p0, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;->DRAG_DIRECTION_NONE:I

    const/4 v0, 0x1

    .line 136
    iput v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;->DRAG_DIRECTION_H:I

    const/4 v0, 0x2

    .line 137
    iput v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;->DRAG_DIRECTION_V:I

    const/16 v0, 0x32

    .line 139
    iput v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;->minTouchSlop:I

    .line 143
    iput-boolean p1, p0, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;->moveByUser:Z

    .line 568
    new-instance p1, Lcom/hozonauto/multiwindow/map/nav/view/-$$Lambda$SplitConstraintLayout$v-byeoBC9dLuCK61tKJfv3Hvl9g;

    invoke-direct {p1, p0}, Lcom/hozonauto/multiwindow/map/nav/view/-$$Lambda$SplitConstraintLayout$v-byeoBC9dLuCK61tKJfv3Hvl9g;-><init>(Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;)V

    iput-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;->setUseAlphaRun:Ljava/lang/Runnable;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 3
    .param p1    # Landroid/content/Context;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Landroid/util/AttributeSet;
        .annotation build Landroidx/annotation/Nullable;
        .end annotation
    .end param

    .line 57
    invoke-direct {p0, p1, p2}, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 125
    new-instance p1, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object p2

    invoke-direct {p1, p2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;->mHandler:Landroid/os/Handler;

    const-string p1, "com.hozonauto.splitDragStart"

    .line 130
    iput-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;->splitDragStartAction:Ljava/lang/String;

    const-string p1, "com.hozonauto.splitDragging"

    .line 131
    iput-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;->splitDraggingAction:Ljava/lang/String;

    const-string p1, "com.hozonauto.splitDragEnd"

    .line 132
    iput-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;->splitDragEndAction:Ljava/lang/String;

    const/4 p1, 0x0

    .line 134
    iput p1, p0, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;->dragDirection:I

    .line 135
    iput p1, p0, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;->DRAG_DIRECTION_NONE:I

    const/4 p2, 0x1

    .line 136
    iput p2, p0, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;->DRAG_DIRECTION_H:I

    const/4 p2, 0x2

    .line 137
    iput p2, p0, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;->DRAG_DIRECTION_V:I

    const/16 p2, 0x32

    .line 139
    iput p2, p0, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;->minTouchSlop:I

    .line 143
    iput-boolean p1, p0, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;->moveByUser:Z

    .line 568
    new-instance p1, Lcom/hozonauto/multiwindow/map/nav/view/-$$Lambda$SplitConstraintLayout$v-byeoBC9dLuCK61tKJfv3Hvl9g;

    invoke-direct {p1, p0}, Lcom/hozonauto/multiwindow/map/nav/view/-$$Lambda$SplitConstraintLayout$v-byeoBC9dLuCK61tKJfv3Hvl9g;-><init>(Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;)V

    iput-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;->setUseAlphaRun:Ljava/lang/Runnable;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .registers 4
    .param p1    # Landroid/content/Context;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Landroid/util/AttributeSet;
        .annotation build Landroidx/annotation/Nullable;
        .end annotation
    .end param

    .line 61
    invoke-direct {p0, p1, p2, p3}, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 125
    new-instance p1, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object p2

    invoke-direct {p1, p2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;->mHandler:Landroid/os/Handler;

    const-string p1, "com.hozonauto.splitDragStart"

    .line 130
    iput-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;->splitDragStartAction:Ljava/lang/String;

    const-string p1, "com.hozonauto.splitDragging"

    .line 131
    iput-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;->splitDraggingAction:Ljava/lang/String;

    const-string p1, "com.hozonauto.splitDragEnd"

    .line 132
    iput-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;->splitDragEndAction:Ljava/lang/String;

    const/4 p1, 0x0

    .line 134
    iput p1, p0, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;->dragDirection:I

    .line 135
    iput p1, p0, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;->DRAG_DIRECTION_NONE:I

    const/4 p2, 0x1

    .line 136
    iput p2, p0, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;->DRAG_DIRECTION_H:I

    const/4 p2, 0x2

    .line 137
    iput p2, p0, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;->DRAG_DIRECTION_V:I

    const/16 p2, 0x32

    .line 139
    iput p2, p0, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;->minTouchSlop:I

    .line 143
    iput-boolean p1, p0, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;->moveByUser:Z

    .line 568
    new-instance p1, Lcom/hozonauto/multiwindow/map/nav/view/-$$Lambda$SplitConstraintLayout$v-byeoBC9dLuCK61tKJfv3Hvl9g;

    invoke-direct {p1, p0}, Lcom/hozonauto/multiwindow/map/nav/view/-$$Lambda$SplitConstraintLayout$v-byeoBC9dLuCK61tKJfv3Hvl9g;-><init>(Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;)V

    iput-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;->setUseAlphaRun:Ljava/lang/Runnable;

    return-void
.end method

.method static synthetic access$000(Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;)Z
    .registers 1

    .line 45
    invoke-direct {p0}, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;->isSrSmallSize()Z

    move-result p0

    return p0
.end method

.method static synthetic access$100(FLandroid/view/View;)V
    .registers 2

    .line 45
    invoke-static {p0, p1}, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;->setViewAlpha(FLandroid/view/View;)V

    return-void
.end method

.method static synthetic access$200(Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;)Landroid/view/View;
    .registers 1

    .line 45
    iget-object p0, p0, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;->fault_root_layout:Landroid/view/View;

    return-object p0
.end method

.method static synthetic access$300(Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;)Lcom/hozonauto/widget/animation/BezierInterpolator;
    .registers 1

    .line 45
    iget-object p0, p0, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;->bezierInterpolator:Lcom/hozonauto/widget/animation/BezierInterpolator;

    return-object p0
.end method

.method static synthetic access$400(Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;)Landroid/view/View;
    .registers 1

    .line 45
    iget-object p0, p0, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;->right_fault_frame:Landroid/view/View;

    return-object p0
.end method

.method static synthetic access$500(Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;)Lcom/hozonauto/commonbase/widget/HzHorizontalScrollView;
    .registers 1

    .line 45
    iget-object p0, p0, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;->space_scrollView:Lcom/hozonauto/commonbase/widget/HzHorizontalScrollView;

    return-object p0
.end method

.method private checkMoveAction()V
    .registers 3

    .line 394
    iget-boolean v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;->isDragging:Z

    if-eqz v0, :cond_5

    return-void

    .line 395
    :cond_5
    invoke-direct {p0}, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;->isSRCard()Z

    move-result v0

    if-eqz v0, :cond_34

    .line 396
    sget v0, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;->isSmallCard:I

    sget v1, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;->SMALL_CARD:I

    if-eq v0, v1, :cond_12

    return-void

    .line 398
    :cond_12
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;->fault_root_layout:Landroid/view/View;

    if-eqz v0, :cond_20

    invoke-virtual {v0}, Landroid/view/View;->getVisibility()I

    move-result v0

    if-nez v0, :cond_20

    .line 399
    invoke-direct {p0}, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;->setFaultViewState()V

    goto :goto_37

    .line 402
    :cond_20
    iget v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;->rawY:F

    invoke-direct {p0, v0}, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;->isInterceptZone(F)Z

    move-result v0

    if-eqz v0, :cond_37

    iget v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;->downRawY:F

    invoke-direct {p0, v0}, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;->isInterceptZone(F)Z

    move-result v0

    if-eqz v0, :cond_37

    .line 403
    invoke-direct {p0}, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;->setFaultViewState()V

    goto :goto_37

    .line 406
    :cond_34
    invoke-direct {p0}, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;->isMediaCard()Z

    :cond_37
    :goto_37
    return-void
.end method

.method private isInterceptZone(F)Z
    .registers 5

    .line 526
    invoke-virtual {p0}, Landroid/widget/RelativeLayout;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/hozonauto/multiwindow/utils/DragUtil;->queryIsSrUp(Landroid/content/Context;)Z

    move-result v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_1b

    const/high16 v0, 0x44320000    # 712.0f

    cmpl-float v0, p1, v0

    if-lez v0, :cond_19

    const/high16 v0, 0x44640000    # 912.0f

    cmpg-float p1, p1, v0

    if-gez p1, :cond_19

    goto :goto_1a

    :cond_19
    move v1, v2

    :goto_1a
    return v1

    :cond_1b
    const/high16 v0, 0x44f10000    # 1928.0f

    cmpl-float v0, p1, v0

    if-lez v0, :cond_28

    const/high16 v0, 0x45050000    # 2128.0f

    cmpg-float p1, p1, v0

    if-gez p1, :cond_28

    goto :goto_29

    :cond_28
    move v1, v2

    :goto_29
    return v1
.end method

.method private isMediaCard()Z
    .registers 3

    .line 522
    invoke-virtual {p0}, Landroid/widget/RelativeLayout;->getId()I

    move-result v0

    const v1, 0x7f0900be

    if-ne v0, v1, :cond_b

    const/4 v0, 0x1

    goto :goto_c

    :cond_b
    const/4 v0, 0x0

    :goto_c
    return v0
.end method

.method private isSRCard()Z
    .registers 3

    .line 518
    invoke-virtual {p0}, Landroid/widget/RelativeLayout;->getId()I

    move-result v0

    const v1, 0x7f0900c0

    if-ne v0, v1, :cond_b

    const/4 v0, 0x1

    goto :goto_c

    :cond_b
    const/4 v0, 0x0

    :goto_c
    return v0
.end method

.method private isSrSmallSize()Z
    .registers 4

    .line 116
    invoke-virtual {p0}, Landroid/widget/RelativeLayout;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v1, "muitiWindowSrSize"

    invoke-static {v0, v1}, Landroid/provider/Settings$Global;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 117
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_16

    const-string v0, "00"

    :cond_16
    const/4 v1, 0x0

    const/4 v2, 0x1

    .line 120
    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    .line 121
    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    if-ne v2, v0, :cond_23

    move v1, v2

    :cond_23
    return v1
.end method

.method private setFaultViewState()V
    .registers 7

    .line 424
    iget v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;->rawX:F

    iget v1, p0, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;->downRawX:F

    sub-float v2, v0, v1

    const/4 v3, 0x0

    cmpl-float v2, v2, v3

    const/4 v4, 0x1

    const/high16 v5, 0x43c80000    # 400.0f

    if-lez v2, :cond_2b

    sub-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    iget v1, p0, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;->minTouchSlop:I

    int-to-float v1, v1

    cmpl-float v0, v0, v1

    if-ltz v0, :cond_2b

    iget v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;->rawY:F

    iget v1, p0, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;->downRawY:F

    sub-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    cmpg-float v0, v0, v5

    if-gez v0, :cond_2b

    .line 425
    invoke-virtual {p0, v4}, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;->faultViewShow(Z)V

    goto :goto_51

    .line 426
    :cond_2b
    iget v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;->rawX:F

    iget v1, p0, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;->downRawX:F

    sub-float v2, v0, v1

    cmpg-float v2, v2, v3

    if-gez v2, :cond_51

    sub-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    iget v1, p0, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;->minTouchSlop:I

    int-to-float v1, v1

    cmpl-float v0, v0, v1

    if-ltz v0, :cond_51

    iget v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;->rawY:F

    iget v1, p0, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;->downRawY:F

    sub-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    cmpg-float v0, v0, v5

    if-gez v0, :cond_51

    .line 427
    invoke-virtual {p0, v4}, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;->faultViewHide(Z)V

    :cond_51
    :goto_51
    return-void
.end method

.method private static setViewAlpha(FLandroid/view/View;)V
    .registers 5

    .line 535
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "setViewAlpha alpha: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "SplitConstraintLayout "

    invoke-static {v1, v0}, Lcom/hozonauto/commonbase/log/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 536
    invoke-static {}, Lcom/hozonauto/commonbase/utils/CarConfig;->isEp40OrEp36()Z

    move-result v0

    if-nez v0, :cond_1d

    return-void

    .line 539
    :cond_1d
    sget v0, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;->isSmallCard:I

    sget v2, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;->SMALL_CARD:I

    if-ne v0, v2, :cond_24

    return-void

    .line 542
    :cond_24
    instance-of v0, p1, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;

    if-eqz v0, :cond_60

    .line 543
    check-cast p1, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;

    .line 544
    invoke-virtual {p1}, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->getCurrentVisualPage()I

    move-result v0

    if-nez v0, :cond_3b

    const/4 v0, 0x0

    cmpl-float v0, p0, v0

    if-nez v0, :cond_3b

    const-string p0, "currentVisualPage == 0 && alaph == 0 return "

    .line 546
    invoke-static {v1, p0}, Lcom/hozonauto/commonbase/log/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_3b
    const v0, 0x7f09014a

    .line 549
    invoke-virtual {p1, v0}, Landroid/widget/RelativeLayout;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/view/ViewGroup;

    if-nez p1, :cond_47

    return-void

    :cond_47
    const/4 v0, 0x0

    .line 551
    invoke-virtual {p1, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/view/ViewGroup;

    if-nez p1, :cond_51

    return-void

    .line 553
    :cond_51
    invoke-virtual {p1, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/view/SurfaceView;

    if-nez p1, :cond_5a

    return-void

    .line 555
    :cond_5a
    invoke-virtual {p1}, Landroid/view/SurfaceView;->setUseAlpha()V

    .line 556
    invoke-virtual {p1, p0}, Landroid/view/SurfaceView;->setAlpha(F)V

    :cond_60
    return-void
.end method

.method public static startCardAnimDown(Landroid/view/View;)V
    .registers 6

    const/4 v0, 0x2

    new-array v1, v0, [F

    .line 146
    fill-array-data v1, :array_38

    const-string v2, "scaleX"

    invoke-static {p0, v2, v1}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v1

    const-wide/16 v2, 0x96

    .line 147
    invoke-virtual {v1, v2, v3}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    new-array v0, v0, [F

    .line 148
    fill-array-data v0, :array_40

    const-string v4, "scaleY"

    invoke-static {p0, v4, v0}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v0

    .line 149
    invoke-virtual {v0, v2, v3}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 150
    new-instance v2, Landroid/animation/AnimatorSet;

    invoke-direct {v2}, Landroid/animation/AnimatorSet;-><init>()V

    .line 151
    invoke-virtual {v2, v1}, Landroid/animation/AnimatorSet;->play(Landroid/animation/Animator;)Landroid/animation/AnimatorSet$Builder;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/animation/AnimatorSet$Builder;->with(Landroid/animation/Animator;)Landroid/animation/AnimatorSet$Builder;

    .line 152
    new-instance v0, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout$2;

    invoke-direct {v0, p0}, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout$2;-><init>(Landroid/view/View;)V

    invoke-virtual {v2, v0}, Landroid/animation/AnimatorSet;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    .line 181
    invoke-virtual {v2}, Landroid/animation/AnimatorSet;->start()V

    return-void

    nop

    :array_38
    .array-data 4
        0x3f800000    # 1.0f
        0x3f7851ec    # 0.97f
    .end array-data

    :array_40
    .array-data 4
        0x3f800000    # 1.0f
        0x3f7851ec    # 0.97f
    .end array-data
.end method


# virtual methods
.method public dispatchTouchEvent(Landroid/view/MotionEvent;)Z
    .registers 14

    .line 251
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "rawX:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;->rawX:F

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v1, " downRawX:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;->downRawX:F

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "dispatchTouchEvent"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 252
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;->space_scrollView:Lcom/hozonauto/commonbase/widget/HzHorizontalScrollView;

    if-eqz v0, :cond_29

    .line 253
    invoke-virtual {v0, p1}, Lcom/hozonauto/commonbase/widget/HzHorizontalScrollView;->onEvent(Landroid/view/MotionEvent;)V

    .line 255
    :cond_29
    invoke-static {}, Lcom/hozonauto/commonbase/utils/CarConfig;->isEp40OrEp36()Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_1bc

    .line 256
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    and-int/lit16 v0, v0, 0xff

    const/4 v2, 0x0

    const/4 v3, 0x5

    const/4 v4, 0x3

    if-eqz v0, :cond_185

    const/4 v5, 0x0

    const-string v6, "positionY"

    const-string v7, "positionX"

    if-eq v0, v1, :cond_119

    const/4 v8, 0x2

    if-eq v0, v8, :cond_4b

    if-eq v0, v4, :cond_119

    if-eq v0, v3, :cond_119

    goto/16 :goto_1ac

    .line 282
    :cond_4b
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawX()F

    move-result v8

    iput v8, p0, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;->rawX:F

    .line 283
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawY()F

    move-result v8

    iput v8, p0, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;->rawY:F

    .line 284
    iget-boolean v8, p0, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;->isDragging:Z

    const/high16 v9, 0x41200000    # 10.0f

    if-eqz v8, :cond_f8

    .line 285
    iget v5, p0, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;->dragDirection:I

    iget v8, p0, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;->DRAG_DIRECTION_NONE:I

    if-ne v5, v8, :cond_92

    const/16 v5, 0xa

    .line 287
    sget v8, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;->isSmallCard:I

    sget v10, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;->SMALL_CARD:I

    if-eq v8, v10, :cond_6e

    const v5, 0x186a0

    .line 290
    :cond_6e
    iget v8, p0, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;->downRawX:F

    iget v10, p0, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;->rawX:F

    sub-float/2addr v8, v10

    invoke-static {v8}, Ljava/lang/Math;->abs(F)F

    move-result v8

    int-to-float v5, v5

    cmpl-float v5, v8, v5

    if-ltz v5, :cond_81

    .line 291
    iget v5, p0, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;->DRAG_DIRECTION_H:I

    iput v5, p0, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;->dragDirection:I

    goto :goto_92

    .line 292
    :cond_81
    iget v5, p0, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;->downRawY:F

    iget v8, p0, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;->rawY:F

    sub-float/2addr v5, v8

    invoke-static {v5}, Ljava/lang/Math;->abs(F)F

    move-result v5

    cmpl-float v5, v5, v9

    if-ltz v5, :cond_92

    .line 293
    iget v5, p0, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;->DRAG_DIRECTION_V:I

    iput v5, p0, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;->dragDirection:I

    .line 296
    :cond_92
    :goto_92
    iget v5, p0, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;->dragDirection:I

    iget v8, p0, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;->DRAG_DIRECTION_H:I

    if-ne v5, v8, :cond_a7

    .line 297
    invoke-virtual {p0}, Landroid/widget/RelativeLayout;->getParent()Landroid/view/ViewParent;

    move-result-object v5

    check-cast v5, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;

    iget v6, p0, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;->rawX:F

    iget v7, p0, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;->rawY:F

    invoke-virtual {v5, v6, v7, p0}, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;->splitDragging(FFLcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;)V

    goto/16 :goto_1ac

    .line 298
    :cond_a7
    iget v8, p0, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;->DRAG_DIRECTION_V:I

    if-ne v5, v8, :cond_cb

    .line 299
    new-instance v5, Landroid/content/Intent;

    iget-object v8, p0, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;->splitDraggingAction:Ljava/lang/String;

    invoke-direct {v5, v8}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 300
    iget v8, p0, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;->rawX:F

    invoke-virtual {v5, v7, v8}, Landroid/content/Intent;->putExtra(Ljava/lang/String;F)Landroid/content/Intent;

    .line 301
    iget v7, p0, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;->rawY:F

    invoke-virtual {v5, v6, v7}, Landroid/content/Intent;->putExtra(Ljava/lang/String;F)Landroid/content/Intent;

    .line 303
    invoke-virtual {p0}, Landroid/widget/RelativeLayout;->getContext()Landroid/content/Context;

    move-result-object v5

    check-cast v5, Lcom/hozonauto/multiwindow/MainActivity;

    iget v6, p0, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;->rawX:F

    iget v7, p0, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;->rawY:F

    invoke-virtual {v5, v6, v7}, Lcom/hozonauto/multiwindow/MainActivity;->splitDragging(FF)V

    goto/16 :goto_1ac

    .line 306
    :cond_cb
    new-instance v5, Landroid/content/Intent;

    iget-object v8, p0, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;->splitDragStartAction:Ljava/lang/String;

    invoke-direct {v5, v8}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 307
    iget v8, p0, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;->rawX:F

    invoke-virtual {v5, v7, v8}, Landroid/content/Intent;->putExtra(Ljava/lang/String;F)Landroid/content/Intent;

    .line 308
    iget v7, p0, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;->rawY:F

    invoke-virtual {v5, v6, v7}, Landroid/content/Intent;->putExtra(Ljava/lang/String;F)Landroid/content/Intent;

    .line 310
    invoke-virtual {p0}, Landroid/widget/RelativeLayout;->getContext()Landroid/content/Context;

    move-result-object v5

    check-cast v5, Lcom/hozonauto/multiwindow/MainActivity;

    iget v6, p0, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;->rawX:F

    iget v7, p0, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;->rawY:F

    invoke-virtual {v5, v6, v7}, Lcom/hozonauto/multiwindow/MainActivity;->splitDragStart(FF)V

    .line 312
    invoke-virtual {p0}, Landroid/widget/RelativeLayout;->getParent()Landroid/view/ViewParent;

    move-result-object v5

    check-cast v5, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;

    iget v6, p0, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;->rawX:F

    iget v7, p0, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;->rawY:F

    invoke-virtual {v5, v6, v7, p0}, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;->splitDragStart(FFLcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;)V

    goto/16 :goto_1ac

    .line 316
    :cond_f8
    iget v6, p0, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;->downRawX:F

    iget v7, p0, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;->rawX:F

    sub-float/2addr v6, v7

    invoke-static {v6}, Ljava/lang/Math;->abs(F)F

    move-result v6

    cmpl-float v6, v6, v9

    if-gez v6, :cond_112

    iget v6, p0, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;->downRawY:F

    iget v7, p0, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;->rawY:F

    sub-float/2addr v6, v7

    invoke-static {v6}, Ljava/lang/Math;->abs(F)F

    move-result v6

    cmpl-float v6, v6, v9

    if-ltz v6, :cond_1ac

    .line 317
    :cond_112
    iget-object v6, p0, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;->mHandler:Landroid/os/Handler;

    invoke-virtual {v6, v5}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    goto/16 :goto_1ac

    .line 324
    :cond_119
    iget-boolean v8, p0, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;->isDragging:Z

    if-eqz v8, :cond_17a

    if-ne v0, v3, :cond_122

    .line 326
    invoke-virtual {p1, v4}, Landroid/view/MotionEvent;->setAction(I)V

    .line 328
    :cond_122
    iget v8, p0, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;->dragDirection:I

    iget v9, p0, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;->DRAG_DIRECTION_H:I

    const-wide/16 v10, 0x12c

    if-ne v8, v9, :cond_140

    .line 329
    invoke-virtual {p0}, Landroid/widget/RelativeLayout;->getParent()Landroid/view/ViewParent;

    move-result-object v6

    check-cast v6, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;

    iget v7, p0, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;->rawX:F

    iget v8, p0, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;->rawY:F

    invoke-virtual {v6, v7, v8, p0}, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;->splitDragEnd(FFLcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;)V

    .line 330
    new-instance v6, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout$5;

    invoke-direct {v6, p0}, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout$5;-><init>(Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;)V

    invoke-virtual {p0, v6, v10, v11}, Landroid/widget/RelativeLayout;->postOnAnimationDelayed(Ljava/lang/Runnable;J)V

    goto :goto_161

    .line 336
    :cond_140
    iget v9, p0, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;->DRAG_DIRECTION_V:I

    if-ne v8, v9, :cond_15e

    .line 337
    new-instance v8, Landroid/content/Intent;

    iget-object v9, p0, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;->splitDragEndAction:Ljava/lang/String;

    invoke-direct {v8, v9}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 338
    iget v9, p0, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;->rawX:F

    invoke-virtual {v8, v7, v9}, Landroid/content/Intent;->putExtra(Ljava/lang/String;F)Landroid/content/Intent;

    .line 339
    iget v7, p0, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;->rawY:F

    invoke-virtual {v8, v6, v7}, Landroid/content/Intent;->putExtra(Ljava/lang/String;F)Landroid/content/Intent;

    .line 342
    new-instance v6, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout$6;

    invoke-direct {v6, p0}, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout$6;-><init>(Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;)V

    invoke-virtual {p0, v6, v10, v11}, Landroid/widget/RelativeLayout;->postOnAnimationDelayed(Ljava/lang/Runnable;J)V

    goto :goto_161

    .line 349
    :cond_15e
    invoke-virtual {p0, p0}, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;->startCardAnimUp(Landroid/view/View;)V

    .line 351
    :goto_161
    invoke-virtual {p0}, Landroid/widget/RelativeLayout;->getContext()Landroid/content/Context;

    move-result-object v6

    check-cast v6, Lcom/hozonauto/multiwindow/MainActivity;

    iget v7, p0, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;->rawX:F

    iget v8, p0, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;->rawY:F

    invoke-virtual {v6, v7, v8}, Lcom/hozonauto/multiwindow/MainActivity;->splitDragEnd(FF)V

    .line 352
    iget-object v6, p0, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;->setUseAlphaRun:Ljava/lang/Runnable;

    invoke-virtual {p0, v6}, Landroid/widget/RelativeLayout;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 353
    iget-object v6, p0, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;->setUseAlphaRun:Ljava/lang/Runnable;

    const-wide/16 v7, 0x64

    invoke-virtual {p0, v6, v7, v8}, Landroid/widget/RelativeLayout;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_17a
    if-ne v0, v1, :cond_17f

    .line 357
    invoke-direct {p0}, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;->checkMoveAction()V

    .line 359
    :cond_17f
    iget-object v6, p0, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;->mHandler:Landroid/os/Handler;

    invoke-virtual {v6, v5}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    goto :goto_1ac

    .line 259
    :cond_185
    iput-boolean v2, p0, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;->isDragging:Z

    .line 261
    iget v5, p0, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;->DRAG_DIRECTION_NONE:I

    iput v5, p0, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;->dragDirection:I

    .line 262
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawX()F

    move-result v5

    iput v5, p0, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;->rawX:F

    .line 263
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawY()F

    move-result v5

    iput v5, p0, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;->rawY:F

    .line 264
    iget v6, p0, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;->rawX:F

    iput v6, p0, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;->downRawX:F

    .line 265
    iput v5, p0, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;->downRawY:F

    .line 266
    iget-object v5, p0, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;->mHandler:Landroid/os/Handler;

    new-instance v6, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout$4;

    invoke-direct {v6, p0}, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout$4;-><init>(Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;)V

    .line 279
    invoke-static {}, Landroid/view/ViewConfiguration;->getLongPressTimeout()I

    move-result v7

    int-to-long v7, v7

    .line 266
    invoke-virtual {v5, v6, v7, v8}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 362
    :cond_1ac
    :goto_1ac
    invoke-super {p0, p1}, Landroid/widget/RelativeLayout;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z

    if-eq v0, v1, :cond_1b5

    if-eq v0, v4, :cond_1b5

    if-ne v0, v3, :cond_1bb

    .line 364
    :cond_1b5
    iput-boolean v2, p0, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;->isDragging:Z

    .line 365
    iget p1, p0, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;->DRAG_DIRECTION_NONE:I

    iput p1, p0, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;->dragDirection:I

    :cond_1bb
    return v1

    .line 386
    :cond_1bc
    invoke-super {p0, p1}, Landroid/widget/RelativeLayout;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z

    return v1
.end method

.method public faultViewHide(Z)V
    .registers 7

    .line 480
    invoke-static {}, Lcom/hozonauto/commonbase/utils/CarConfig;->isEp36()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 483
    :cond_7
    iget-boolean v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;->moveByUser:Z

    if-eqz v0, :cond_e

    if-nez p1, :cond_e

    return-void

    .line 486
    :cond_e
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;->fault_root_layout:Landroid/view/View;

    if-nez v0, :cond_1b

    const v0, 0x7f090138

    .line 487
    invoke-virtual {p0, v0}, Landroid/widget/RelativeLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;->fault_root_layout:Landroid/view/View;

    .line 489
    :cond_1b
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;->right_fault_frame:Landroid/view/View;

    if-nez v0, :cond_28

    const v0, 0x7f090281

    .line 490
    invoke-virtual {p0, v0}, Landroid/widget/RelativeLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;->right_fault_frame:Landroid/view/View;

    .line 492
    :cond_28
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;->bezierInterpolator:Lcom/hozonauto/widget/animation/BezierInterpolator;

    if-nez v0, :cond_3c

    .line 493
    new-instance v0, Lcom/hozonauto/widget/animation/BezierInterpolator;

    const v1, 0x3e2e147b    # 0.17f

    const/4 v2, 0x0

    const v3, 0x3de147ae    # 0.11f

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-direct {v0, v1, v2, v3, v4}, Lcom/hozonauto/widget/animation/BezierInterpolator;-><init>(FFFF)V

    iput-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;->bezierInterpolator:Lcom/hozonauto/widget/animation/BezierInterpolator;

    .line 495
    :cond_3c
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;->fault_root_layout:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "hide"

    invoke-static {v0, v1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_4f

    return-void

    .line 496
    :cond_4f
    iput-boolean p1, p0, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;->moveByUser:Z

    .line 497
    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;->fault_root_layout:Landroid/view/View;

    invoke-virtual {p1, v1}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    .line 498
    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;->space_scrollView:Lcom/hozonauto/commonbase/widget/HzHorizontalScrollView;

    const/4 v0, 0x0

    if-eqz p1, :cond_73

    const/16 v1, 0x8

    .line 499
    invoke-virtual {p1, v1}, Landroid/widget/HorizontalScrollView;->setVisibility(I)V

    const-string p1, "zzy"

    const-string v1, "space_scrollView------GONE---"

    .line 500
    invoke-static {p1, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 501
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object p1

    new-instance v1, Lcom/hozonauto/commonbase/event/ShortcutButtonActionEvent;

    invoke-direct {v1, v0}, Lcom/hozonauto/commonbase/event/ShortcutButtonActionEvent;-><init>(Z)V

    invoke-virtual {p1, v1}, Lorg/greenrobot/eventbus/EventBus;->post(Ljava/lang/Object;)V

    .line 503
    :cond_73
    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;->fault_root_layout:Landroid/view/View;

    new-instance v1, Lcom/hozonauto/multiwindow/map/nav/view/-$$Lambda$SplitConstraintLayout$NxTq9TccBL-bk2E53pt_19_W648;

    invoke-direct {v1, p0}, Lcom/hozonauto/multiwindow/map/nav/view/-$$Lambda$SplitConstraintLayout$NxTq9TccBL-bk2E53pt_19_W648;-><init>(Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;)V

    invoke-virtual {p1, v1}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    .line 513
    invoke-static {}, Lcom/hozonauto/maplibs/navi/manager/CardShowManager;->getInstance()Lcom/hozonauto/maplibs/navi/manager/CardShowManager;

    move-result-object p1

    invoke-virtual {p1, v0}, Lcom/hozonauto/maplibs/navi/manager/CardShowManager;->updateFaultCardShow(Z)V

    return-void
.end method

.method public faultViewShow(Z)V
    .registers 7

    .line 432
    invoke-static {}, Lcom/hozonauto/commonbase/utils/CarConfig;->isEp36()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 434
    :cond_7
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;->fault_root_layout:Landroid/view/View;

    if-nez v0, :cond_14

    const v0, 0x7f090138

    .line 435
    invoke-virtual {p0, v0}, Landroid/widget/RelativeLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;->fault_root_layout:Landroid/view/View;

    .line 437
    :cond_14
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;->right_fault_frame:Landroid/view/View;

    if-nez v0, :cond_21

    const v0, 0x7f090281

    .line 438
    invoke-virtual {p0, v0}, Landroid/widget/RelativeLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;->right_fault_frame:Landroid/view/View;

    .line 440
    :cond_21
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;->bezierInterpolator:Lcom/hozonauto/widget/animation/BezierInterpolator;

    if-nez v0, :cond_35

    .line 441
    new-instance v0, Lcom/hozonauto/widget/animation/BezierInterpolator;

    const v1, 0x3e2e147b    # 0.17f

    const/4 v2, 0x0

    const v3, 0x3de147ae    # 0.11f

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-direct {v0, v1, v2, v3, v4}, Lcom/hozonauto/widget/animation/BezierInterpolator;-><init>(FFFF)V

    iput-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;->bezierInterpolator:Lcom/hozonauto/widget/animation/BezierInterpolator;

    .line 443
    :cond_35
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;->fault_root_layout:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "show"

    invoke-static {v0, v1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_48

    return-void

    .line 444
    :cond_48
    iput-boolean p1, p0, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;->moveByUser:Z

    if-eqz p1, :cond_55

    .line 446
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/cardlist/CardBuriedPointManager;->getInstance()Lcom/hozonauto/netahome/dockcard/cardlist/CardBuriedPointManager;

    move-result-object p1

    const-string v0, "\u8f66\u8f86\u5f02\u5e38\u5361"

    invoke-virtual {p1, v0}, Lcom/hozonauto/netahome/dockcard/cardlist/CardBuriedPointManager;->buriedExchangeCarStatusArea(Ljava/lang/String;)V

    .line 448
    :cond_55
    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;->fault_root_layout:Landroid/view/View;

    invoke-virtual {p1, v1}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    .line 450
    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;->fault_root_layout:Landroid/view/View;

    new-instance v0, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout$7;

    invoke-direct {v0, p0}, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout$7;-><init>(Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    .line 476
    invoke-static {}, Lcom/hozonauto/maplibs/navi/manager/CardShowManager;->getInstance()Lcom/hozonauto/maplibs/navi/manager/CardShowManager;

    move-result-object p1

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Lcom/hozonauto/maplibs/navi/manager/CardShowManager;->updateFaultCardShow(Z)V

    return-void
.end method

.method public bridge synthetic generateLayoutParams(Landroid/util/AttributeSet;)Landroid/view/ViewGroup$LayoutParams;
    .registers 2

    .line 45
    invoke-super {p0, p1}, Landroid/widget/RelativeLayout;->generateLayoutParams(Landroid/util/AttributeSet;)Landroid/widget/RelativeLayout$LayoutParams;

    move-result-object p1

    return-object p1
.end method

.method public bridge synthetic getOverlay()Landroid/view/ViewOverlay;
    .registers 2

    .line 45
    invoke-super {p0}, Landroid/widget/RelativeLayout;->getOverlay()Landroid/view/ViewGroupOverlay;

    move-result-object v0

    return-object v0
.end method

.method public synthetic lambda$faultViewHide$0$SplitConstraintLayout()V
    .registers 4

    .line 505
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;->right_fault_frame:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    iget-object v1, p0, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;->right_fault_frame:Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->getWidth()I

    move-result v1

    neg-int v1, v1

    mul-int/lit8 v1, v1, 0x2

    int-to-float v1, v1

    const/high16 v2, 0x40400000    # 3.0f

    div-float/2addr v1, v2

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->translationX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    iget-object v1, p0, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;->bezierInterpolator:Lcom/hozonauto/widget/animation/BezierInterpolator;

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    new-instance v1, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout$8;

    invoke-direct {v1, p0}, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout$8;-><init>(Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;)V

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->withEndAction(Ljava/lang/Runnable;)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const-wide/16 v1, 0x15e

    .line 510
    invoke-virtual {v0, v1, v2}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 511
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;->right_fault_frame:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    new-instance v1, Landroid/view/animation/LinearInterpolator;

    invoke-direct {v1}, Landroid/view/animation/LinearInterpolator;-><init>()V

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const-wide/16 v1, 0x50

    invoke-virtual {v0, v1, v2}, Landroid/view/ViewPropertyAnimator;->setStartDelay(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const-wide/16 v1, 0x10e

    invoke-virtual {v0, v1, v2}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V

    return-void
.end method

.method public synthetic lambda$new$1$SplitConstraintLayout()V
    .registers 2

    const/high16 v0, 0x3f800000    # 1.0f

    .line 568
    invoke-static {v0, p0}, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;->setViewAlpha(FLandroid/view/View;)V

    return-void
.end method

.method protected onFinishInflate()V
    .registers 3

    .line 66
    invoke-super {p0}, Landroid/widget/RelativeLayout;->onFinishInflate()V

    const v0, 0x7f0902ca

    .line 67
    invoke-virtual {p0, v0}, Landroid/widget/RelativeLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/hozonauto/commonbase/widget/HzHorizontalScrollView;

    iput-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;->space_scrollView:Lcom/hozonauto/commonbase/widget/HzHorizontalScrollView;

    .line 68
    invoke-static {}, Lcom/hozonauto/commonbase/utils/CarConfig;->isEp32()Z

    move-result v0

    if-eqz v0, :cond_5c

    const v0, 0x7f0900ad

    .line 69
    invoke-virtual {p0, v0}, Landroid/widget/RelativeLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;

    if-eqz v0, :cond_5c

    .line 71
    new-instance v1, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout$1;

    invoke-direct {v1, p0, v0}, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout$1;-><init>(Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;)V

    invoke-virtual {v0, v1}, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->setCardScrollChangeListener(Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout$ICardScrollChangeListener;)V

    const v1, 0x7f0902d5

    .line 96
    invoke-virtual {p0, v1}, Landroid/widget/RelativeLayout;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/FrameLayout;

    iput-object v1, v0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->tbtLayout:Landroid/widget/FrameLayout;

    const v1, 0x7f0902d6

    .line 97
    invoke-virtual {p0, v1}, Landroid/widget/RelativeLayout;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lcom/hozonauto/maplibs/tbtfloatcard/SplitGuidanceTbtFloatingView;

    iput-object v1, v0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->tbtView:Lcom/hozonauto/maplibs/tbtfloatcard/SplitGuidanceTbtFloatingView;

    .line 98
    invoke-virtual {v1, v0}, Lcom/hozonauto/maplibs/tbtfloatcard/SplitGuidanceTbtFloatingView;->setCardScrollListsener(Lcom/hozonauto/maplibs/tbtfloatcard/SplitGuidanceTbtFloatingView$ICardScrollListsener;)V

    .line 99
    iput-object p0, v0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->srRootLayout:Landroid/view/ViewGroup;

    .line 100
    invoke-direct {p0}, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;->isSrSmallSize()Z

    move-result v1

    if-eqz v1, :cond_54

    .line 101
    invoke-virtual {v0}, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->changeToSmallCard()V

    .line 102
    iget-object v0, v0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->tbtLayout:Landroid/widget/FrameLayout;

    const v1, 0x7f0704d7

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setBackgroundResource(I)V

    goto :goto_5c

    .line 104
    :cond_54
    iget-object v0, v0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->tbtLayout:Landroid/widget/FrameLayout;

    const v1, 0x7f0704fb

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setBackgroundResource(I)V

    :cond_5c
    :goto_5c
    return-void
.end method

.method public onInterceptTouchEvent(Landroid/view/MotionEvent;)Z
    .registers 5

    .line 230
    invoke-static {}, Lcom/hozonauto/commonbase/utils/CarConfig;->isEp40OrEp36()Z

    move-result v0

    if-eqz v0, :cond_3d

    .line 231
    iget-boolean v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;->isDragging:Z

    const/4 v1, 0x1

    if-eqz v0, :cond_c

    return v1

    .line 234
    :cond_c
    invoke-static {}, Lcom/hozonauto/commonbase/utils/CarConfig;->isEp36()Z

    move-result v0

    if-eqz v0, :cond_17

    invoke-super {p0, p1}, Landroid/widget/RelativeLayout;->onInterceptTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1

    .line 236
    :cond_17
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;->fault_root_layout:Landroid/view/View;

    if-eqz v0, :cond_38

    invoke-virtual {v0}, Landroid/view/View;->getVisibility()I

    move-result v0

    if-eqz v0, :cond_38

    .line 238
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawY()F

    move-result v0

    invoke-direct {p0, v0}, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;->isInterceptZone(F)Z

    move-result v0

    if-eqz v0, :cond_38

    iget v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;->rawX:F

    iget v2, p0, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;->downRawX:F

    sub-float/2addr v0, v2

    iget v2, p0, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;->minTouchSlop:I

    int-to-float v2, v2

    cmpl-float v0, v0, v2

    if-ltz v0, :cond_38

    return v1

    .line 242
    :cond_38
    invoke-super {p0, p1}, Landroid/widget/RelativeLayout;->onInterceptTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1

    .line 245
    :cond_3d
    invoke-super {p0, p1}, Landroid/widget/RelativeLayout;->onInterceptTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1
.end method

.method public startCardAnimUp(Landroid/view/View;)V
    .registers 7

    const/4 v0, 0x2

    new-array v1, v0, [F

    .line 185
    fill-array-data v1, :array_38

    const-string v2, "scaleX"

    invoke-static {p1, v2, v1}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v1

    const-wide/16 v2, 0x96

    .line 186
    invoke-virtual {v1, v2, v3}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    new-array v0, v0, [F

    .line 187
    fill-array-data v0, :array_40

    const-string v4, "scaleY"

    invoke-static {p1, v4, v0}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v0

    .line 188
    invoke-virtual {v0, v2, v3}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 189
    new-instance v2, Landroid/animation/AnimatorSet;

    invoke-direct {v2}, Landroid/animation/AnimatorSet;-><init>()V

    .line 190
    invoke-virtual {v2, v1}, Landroid/animation/AnimatorSet;->play(Landroid/animation/Animator;)Landroid/animation/AnimatorSet$Builder;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/animation/AnimatorSet$Builder;->with(Landroid/animation/Animator;)Landroid/animation/AnimatorSet$Builder;

    .line 191
    invoke-virtual {v2}, Landroid/animation/AnimatorSet;->start()V

    .line 193
    new-instance v0, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout$3;

    invoke-direct {v0, p0, p1}, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout$3;-><init>(Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;Landroid/view/View;)V

    invoke-virtual {v2, v0}, Landroid/animation/AnimatorSet;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    return-void

    nop

    :array_38
    .array-data 4
        0x3f7851ec    # 0.97f
        0x3f800000    # 1.0f
    .end array-data

    :array_40
    .array-data 4
        0x3f7851ec    # 0.97f
        0x3f800000    # 1.0f
    .end array-data
.end method
