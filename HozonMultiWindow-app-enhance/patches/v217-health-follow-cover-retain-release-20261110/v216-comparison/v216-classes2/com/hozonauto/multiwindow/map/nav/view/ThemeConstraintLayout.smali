.class public Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;
.super Landroid/widget/RelativeLayout;
.source "ThemeConstraintLayout.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout$ThemeReceiver;
    }
.end annotation


# instance fields
.field DRAG_DIRECTION_TO_LEFT:I

.field DRAG_DIRECTION_TO_RIGHT:I

.field private SR_IS_LEFT:I

.field private SR_IS_RIGHT:I

.field cardLayout:Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;

.field deltaX:F

.field downRawX:F

.field downRawY:F

.field dragDirection:I

.field dragEndAnimator:Landroid/animation/ValueAnimator;

.field draggingAnimator:Landroid/animation/ValueAnimator;

.field handlerView:Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView;

.field private isActivity:Z

.field leftLayout:Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;

.field private mFlingDistance:I

.field private mMaximumVelocity:I

.field private mMinimumVelocity:I

.field private mSpf:Landroid/content/SharedPreferences;

.field private mThemeReceiver:Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout$ThemeReceiver;

.field rawX:F

.field rawY:F

.field private requestDisallowInterceptTouch:Z

.field rightLayout:Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;

.field srBig:Z

.field srLayout:Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;

.field srSizeChanged:Z

.field startX:F

.field x:F


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 4
    .param p1    # Landroid/content/Context;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param

    .line 67
    invoke-direct {p0, p1}, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;)V

    const/4 p1, 0x1

    .line 63
    iput-boolean p1, p0, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;->isActivity:Z

    .line 162
    new-instance v0, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout$ThemeReceiver;

    invoke-direct {v0, p0}, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout$ThemeReceiver;-><init>(Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;)V

    iput-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;->mThemeReceiver:Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout$ThemeReceiver;

    .line 167
    iput p1, p0, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;->SR_IS_LEFT:I

    const/4 v0, 0x2

    .line 168
    iput v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;->SR_IS_RIGHT:I

    const/4 v1, 0x0

    .line 174
    iput v1, p0, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;->dragDirection:I

    .line 175
    iput p1, p0, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;->DRAG_DIRECTION_TO_RIGHT:I

    .line 176
    iput v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;->DRAG_DIRECTION_TO_LEFT:I

    .line 534
    iput-boolean p1, p0, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;->srBig:Z

    .line 535
    iput-boolean v1, p0, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;->srSizeChanged:Z

    .line 539
    iput-boolean v1, p0, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;->requestDisallowInterceptTouch:Z

    .line 68
    invoke-direct {p0}, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;->init()V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 4
    .param p1    # Landroid/content/Context;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Landroid/util/AttributeSet;
        .annotation build Landroidx/annotation/Nullable;
        .end annotation
    .end param

    .line 72
    invoke-direct {p0, p1, p2}, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/4 p1, 0x1

    .line 63
    iput-boolean p1, p0, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;->isActivity:Z

    .line 162
    new-instance p2, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout$ThemeReceiver;

    invoke-direct {p2, p0}, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout$ThemeReceiver;-><init>(Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;)V

    iput-object p2, p0, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;->mThemeReceiver:Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout$ThemeReceiver;

    .line 167
    iput p1, p0, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;->SR_IS_LEFT:I

    const/4 p2, 0x2

    .line 168
    iput p2, p0, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;->SR_IS_RIGHT:I

    const/4 v0, 0x0

    .line 174
    iput v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;->dragDirection:I

    .line 175
    iput p1, p0, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;->DRAG_DIRECTION_TO_RIGHT:I

    .line 176
    iput p2, p0, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;->DRAG_DIRECTION_TO_LEFT:I

    .line 534
    iput-boolean p1, p0, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;->srBig:Z

    .line 535
    iput-boolean v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;->srSizeChanged:Z

    .line 539
    iput-boolean v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;->requestDisallowInterceptTouch:Z

    .line 73
    invoke-direct {p0}, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;->init()V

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

    .line 77
    invoke-direct {p0, p1, p2, p3}, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const/4 p1, 0x1

    .line 63
    iput-boolean p1, p0, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;->isActivity:Z

    .line 162
    new-instance p2, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout$ThemeReceiver;

    invoke-direct {p2, p0}, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout$ThemeReceiver;-><init>(Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;)V

    iput-object p2, p0, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;->mThemeReceiver:Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout$ThemeReceiver;

    .line 167
    iput p1, p0, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;->SR_IS_LEFT:I

    const/4 p2, 0x2

    .line 168
    iput p2, p0, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;->SR_IS_RIGHT:I

    const/4 p3, 0x0

    .line 174
    iput p3, p0, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;->dragDirection:I

    .line 175
    iput p1, p0, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;->DRAG_DIRECTION_TO_RIGHT:I

    .line 176
    iput p2, p0, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;->DRAG_DIRECTION_TO_LEFT:I

    .line 534
    iput-boolean p1, p0, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;->srBig:Z

    .line 535
    iput-boolean p3, p0, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;->srSizeChanged:Z

    .line 539
    iput-boolean p3, p0, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;->requestDisallowInterceptTouch:Z

    .line 78
    invoke-direct {p0}, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;->init()V

    return-void
.end method

.method static synthetic access$000(Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;Landroid/view/View;)V
    .registers 2

    .line 57
    invoke-virtual {p0, p1}, Landroid/widget/RelativeLayout;->detachViewFromParent(Landroid/view/View;)V

    return-void
.end method

.method static synthetic access$100(Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V
    .registers 4

    .line 57
    invoke-virtual {p0, p1, p2, p3}, Landroid/widget/RelativeLayout;->attachViewToParent(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method static synthetic access$200(Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;)I
    .registers 1

    .line 57
    iget p0, p0, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;->SR_IS_LEFT:I

    return p0
.end method

.method static synthetic access$300(Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;)I
    .registers 1

    .line 57
    iget p0, p0, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;->SR_IS_RIGHT:I

    return p0
.end method

.method static synthetic access$400(Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;)Landroid/content/SharedPreferences;
    .registers 1

    .line 57
    iget-object p0, p0, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;->mSpf:Landroid/content/SharedPreferences;

    return-object p0
.end method

.method private animteChangeSize()V
    .registers 13

    .line 624
    iget-boolean v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;->srBig:Z

    const-wide/16 v1, 0xc8

    const/4 v3, 0x2

    const v4, 0x7f06121c

    const v5, 0x7f06012c

    if-nez v0, :cond_73

    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;->srLayout:Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;

    invoke-virtual {v0}, Landroid/widget/RelativeLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    iget v0, v0, Landroid/view/ViewGroup$LayoutParams;->height:I

    invoke-virtual {p0}, Landroid/widget/RelativeLayout;->getContext()Landroid/content/Context;

    move-result-object v6

    invoke-virtual {v6}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v6

    invoke-virtual {v6, v5}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v6

    if-ne v0, v6, :cond_73

    const/4 v0, 0x1

    .line 625
    iput-boolean v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;->srBig:Z

    .line 626
    invoke-direct {p0, v0}, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;->unityChangeCardSize(Z)V

    new-array v0, v3, [I

    .line 627
    fill-array-data v0, :array_de

    invoke-static {v0}, Landroid/animation/ValueAnimator;->ofInt([I)Landroid/animation/ValueAnimator;

    move-result-object v0

    .line 628
    invoke-virtual {v0, v1, v2}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 629
    invoke-virtual {p0}, Landroid/widget/RelativeLayout;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1, v4}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v8

    .line 630
    iget-object v1, p0, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;->srLayout:Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;

    invoke-virtual {v1}, Landroid/widget/RelativeLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    iget v9, v1, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 631
    invoke-virtual {p0}, Landroid/widget/RelativeLayout;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1, v5}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v10

    .line 632
    iget-object v1, p0, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;->cardLayout:Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;

    invoke-virtual {v1}, Landroid/widget/RelativeLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    iget v11, v1, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 633
    new-instance v1, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout$8;

    move-object v6, v1

    move-object v7, p0

    invoke-direct/range {v6 .. v11}, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout$8;-><init>(Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;IIII)V

    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 643
    new-instance v1, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout$9;

    invoke-direct {v1, p0}, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout$9;-><init>(Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;)V

    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    .line 668
    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->start()V

    goto :goto_dc

    .line 669
    :cond_73
    iget-boolean v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;->srBig:Z

    if-eqz v0, :cond_dc

    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;->srLayout:Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;

    invoke-virtual {v0}, Landroid/widget/RelativeLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    iget v0, v0, Landroid/view/ViewGroup$LayoutParams;->height:I

    invoke-virtual {p0}, Landroid/widget/RelativeLayout;->getContext()Landroid/content/Context;

    move-result-object v6

    invoke-virtual {v6}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v6

    invoke-virtual {v6, v4}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v6

    if-ne v0, v6, :cond_dc

    const/4 v0, 0x0

    .line 670
    iput-boolean v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;->srBig:Z

    .line 671
    invoke-direct {p0, v0}, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;->unityChangeCardSize(Z)V

    new-array v0, v3, [I

    .line 672
    fill-array-data v0, :array_e6

    invoke-static {v0}, Landroid/animation/ValueAnimator;->ofInt([I)Landroid/animation/ValueAnimator;

    move-result-object v0

    .line 673
    invoke-virtual {v0, v1, v2}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 674
    invoke-virtual {p0}, Landroid/widget/RelativeLayout;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1, v5}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v8

    .line 675
    iget-object v1, p0, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;->srLayout:Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;

    invoke-virtual {v1}, Landroid/widget/RelativeLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    iget v9, v1, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 676
    invoke-virtual {p0}, Landroid/widget/RelativeLayout;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1, v4}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v10

    .line 677
    iget-object v1, p0, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;->cardLayout:Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;

    invoke-virtual {v1}, Landroid/widget/RelativeLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    iget v11, v1, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 678
    new-instance v1, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout$10;

    move-object v6, v1

    move-object v7, p0

    invoke-direct/range {v6 .. v11}, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout$10;-><init>(Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;IIII)V

    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 688
    new-instance v1, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout$11;

    invoke-direct {v1, p0}, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout$11;-><init>(Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;)V

    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    .line 713
    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->start()V

    :cond_dc
    :goto_dc
    return-void

    nop

    :array_de
    .array-data 4
        0x0
        0x1
    .end array-data

    :array_e6
    .array-data 4
        0x0
        0x1
    .end array-data
.end method

.method private init()V
    .registers 5

    .line 85
    invoke-virtual {p0}, Landroid/widget/RelativeLayout;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;

    move-result-object v0

    .line 86
    invoke-virtual {v0}, Landroid/view/ViewConfiguration;->getScaledMaximumFlingVelocity()I

    move-result v1

    iput v1, p0, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;->mMaximumVelocity:I

    .line 87
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "mMaximumVelocity="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;->mMaximumVelocity:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "zzy"

    invoke-static {v2, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 88
    invoke-virtual {p0}, Landroid/widget/RelativeLayout;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v1, v1, Landroid/util/DisplayMetrics;->density:F

    .line 89
    invoke-virtual {v0}, Landroid/view/ViewConfiguration;->getScaledMinimumFlingVelocity()I

    move-result v0

    iput v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;->mMinimumVelocity:I

    .line 90
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "mMinimumVelocity="

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v3, p0, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;->mMinimumVelocity:I

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const/high16 v0, 0x42960000    # 75.0f

    mul-float/2addr v1, v0

    float-to-int v0, v1

    .line 91
    iput v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;->mFlingDistance:I

    .line 92
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "mFlingDistance="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;->mFlingDistance:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v0, 0x0

    .line 93
    invoke-virtual {p0, v0}, Landroid/widget/RelativeLayout;->setMotionEventSplittingEnabled(Z)V

    .line 94
    invoke-virtual {p0}, Landroid/widget/RelativeLayout;->getContext()Landroid/content/Context;

    move-result-object v1

    const-string v2, "DropdownDataHelper"

    invoke-virtual {v1, v2, v0}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;->mSpf:Landroid/content/SharedPreferences;

    .line 95
    invoke-static {}, Lcom/hozonauto/commonbase/res/theme/ThemesUtil;->isNightMode()Z

    .line 96
    invoke-static {}, Lcom/hozonauto/commonbase/utils/CarConfig;->isEp40OrEp36()Z

    return-void
.end method

.method private registerThemeReceiver()V
    .registers 4

    .line 135
    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    const-string v1, "com.hozonauto.thememanager.ACTION_HOZON_THEME_CHANGED"

    .line 136
    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 137
    invoke-virtual {p0}, Landroid/widget/RelativeLayout;->getContext()Landroid/content/Context;

    move-result-object v1

    iget-object v2, p0, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;->mThemeReceiver:Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout$ThemeReceiver;

    invoke-virtual {v1, v2, v0}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    return-void
.end method

.method private unityChangeCardSize(Z)V
    .registers 7

    .line 610
    sput p1, Lcom/hozonauto/sr/unity/data/UnityConfig;->isBigCard:I

    .line 612
    new-instance v0, Lcom/hozonauto/bridge/bean/CarSettingData;

    invoke-direct {v0}, Lcom/hozonauto/bridge/bean/CarSettingData;-><init>()V

    const-string v1, "0x00111"

    .line 613
    iput-object v1, v0, Lcom/hozonauto/bridge/bean/CarSettingData;->action:Ljava/lang/String;

    const-string v1, "1"

    const-string v2, "0"

    if-eqz p1, :cond_13

    move-object v3, v1

    goto :goto_14

    :cond_13
    move-object v3, v2

    .line 614
    :goto_14
    iput-object v3, v0, Lcom/hozonauto/bridge/bean/CarSettingData;->value:Ljava/lang/String;

    .line 615
    invoke-static {}, Lcom/hozonauto/bridge/bean/manager/MultiWindowDataManager;->getInstance()Lcom/hozonauto/bridge/bean/manager/MultiWindowDataManager;

    move-result-object v3

    const-string v4, "VehicleSetting"

    invoke-virtual {v3, v4, v0}, Lcom/hozonauto/bridge/bean/manager/MultiWindowDataManager;->sendData2Unity(Ljava/lang/String;Ljava/lang/Object;)V

    .line 617
    new-instance v0, Lcom/hozonauto/bridge/bean/CarMapData;

    invoke-direct {v0}, Lcom/hozonauto/bridge/bean/CarMapData;-><init>()V

    if-eqz p1, :cond_27

    goto :goto_28

    :cond_27
    move-object v1, v2

    .line 618
    :goto_28
    iput-object v1, v0, Lcom/hozonauto/bridge/bean/CarMapData;->cardMode:Ljava/lang/String;

    const-string p1, "CARD_SIZE_MODE"

    .line 619
    iput-object p1, v0, Lcom/hozonauto/bridge/bean/CarMapData;->action:Ljava/lang/String;

    .line 620
    invoke-static {}, Lcom/hozonauto/bridge/bean/manager/MultiWindowDataManager;->getInstance()Lcom/hozonauto/bridge/bean/manager/MultiWindowDataManager;

    move-result-object p1

    const-string v1, "SR"

    invoke-virtual {p1, v1, v0}, Lcom/hozonauto/bridge/bean/manager/MultiWindowDataManager;->sendData2Unity(Ljava/lang/String;Ljava/lang/Object;)V

    return-void
.end method

.method private unregisterThemeReceiver()V
    .registers 3

    .line 141
    invoke-virtual {p0}, Landroid/widget/RelativeLayout;->getContext()Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;->mThemeReceiver:Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout$ThemeReceiver;

    invoke-virtual {v0, v1}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    return-void
.end method


# virtual methods
.method public dispatchTouchEvent(Landroid/view/MotionEvent;)Z
    .registers 6

    .line 566
    invoke-static {}, Lcom/hozonauto/commonbase/utils/CarConfig;->isEp32()Z

    move-result v0

    if-eqz v0, :cond_bb

    .line 567
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    and-int/lit16 v0, v0, 0xff

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_a1

    if-eq v0, v2, :cond_71

    const/4 v3, 0x2

    if-eq v0, v3, :cond_1a

    const/4 v3, 0x3

    if-eq v0, v3, :cond_71

    goto/16 :goto_b7

    .line 578
    :cond_1a
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawX()F

    move-result v0

    iput v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;->rawX:F

    .line 579
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawY()F

    move-result v0

    iput v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;->rawY:F

    .line 580
    iget-boolean v1, p0, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;->srBig:Z

    if-eqz v1, :cond_4e

    .line 581
    iget v1, p0, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;->downRawY:F

    sub-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    iget v1, p0, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;->rawX:F

    iget v3, p0, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;->downRawX:F

    sub-float/2addr v1, v3

    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v1

    cmpl-float v0, v0, v1

    if-lez v0, :cond_b7

    iget v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;->rawY:F

    iget v1, p0, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;->downRawY:F

    sub-float/2addr v0, v1

    iget v1, p0, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;->mFlingDistance:I

    neg-int v1, v1

    int-to-float v1, v1

    cmpg-float v0, v0, v1

    if-gez v0, :cond_b7

    .line 582
    iput-boolean v2, p0, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;->srSizeChanged:Z

    goto :goto_b7

    .line 585
    :cond_4e
    iget v1, p0, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;->downRawY:F

    sub-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    iget v1, p0, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;->rawX:F

    iget v3, p0, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;->downRawX:F

    sub-float/2addr v1, v3

    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v1

    cmpl-float v0, v0, v1

    if-lez v0, :cond_b7

    iget v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;->rawY:F

    iget v1, p0, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;->downRawY:F

    sub-float/2addr v0, v1

    iget v1, p0, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;->mFlingDistance:I

    int-to-float v1, v1

    cmpl-float v0, v0, v1

    if-lez v0, :cond_b7

    .line 586
    iput-boolean v2, p0, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;->srSizeChanged:Z

    goto :goto_b7

    .line 592
    :cond_71
    iget-boolean v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;->requestDisallowInterceptTouch:Z

    if-eqz v0, :cond_77

    .line 593
    iput-boolean v1, p0, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;->srSizeChanged:Z

    .line 595
    :cond_77
    iget-boolean v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;->srSizeChanged:Z

    if-eqz v0, :cond_b7

    .line 596
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "srSizeChanged="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;->srSizeChanged:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ",srBig"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;->srBig:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "zzy"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 597
    invoke-direct {p0}, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;->animteChangeSize()V

    goto :goto_b7

    .line 570
    :cond_a1
    iput-boolean v1, p0, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;->requestDisallowInterceptTouch:Z

    .line 571
    iput-boolean v1, p0, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;->srSizeChanged:Z

    .line 572
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawX()F

    move-result v0

    iput v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;->rawX:F

    .line 573
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawY()F

    move-result v0

    iput v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;->rawY:F

    .line 574
    iget v1, p0, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;->rawX:F

    iput v1, p0, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;->downRawX:F

    .line 575
    iput v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;->downRawY:F

    .line 601
    :cond_b7
    :goto_b7
    invoke-super {p0, p1}, Landroid/widget/RelativeLayout;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z

    return v2

    .line 604
    :cond_bb
    invoke-super {p0, p1}, Landroid/widget/RelativeLayout;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1
.end method

.method public bridge synthetic generateLayoutParams(Landroid/util/AttributeSet;)Landroid/view/ViewGroup$LayoutParams;
    .registers 2

    .line 57
    invoke-super {p0, p1}, Landroid/widget/RelativeLayout;->generateLayoutParams(Landroid/util/AttributeSet;)Landroid/widget/RelativeLayout$LayoutParams;

    move-result-object p1

    return-object p1
.end method

.method public bridge synthetic getOverlay()Landroid/view/ViewOverlay;
    .registers 2

    .line 57
    invoke-super {p0}, Landroid/widget/RelativeLayout;->getOverlay()Landroid/view/ViewGroupOverlay;

    move-result-object v0

    return-object v0
.end method

.method protected onAttachedToWindow()V
    .registers 2

    .line 107
    invoke-super {p0}, Landroid/widget/RelativeLayout;->onAttachedToWindow()V

    .line 108
    invoke-direct {p0}, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;->registerThemeReceiver()V

    .line 109
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object v0

    invoke-virtual {v0, p0}, Lorg/greenrobot/eventbus/EventBus;->register(Ljava/lang/Object;)V

    return-void
.end method

.method protected onDetachedFromWindow()V
    .registers 2

    .line 114
    invoke-super {p0}, Landroid/widget/RelativeLayout;->onDetachedFromWindow()V

    .line 115
    invoke-direct {p0}, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;->unregisterThemeReceiver()V

    .line 116
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object v0

    invoke-virtual {v0, p0}, Lorg/greenrobot/eventbus/EventBus;->unregister(Ljava/lang/Object;)V

    return-void
.end method

.method protected onFinishInflate()V
    .registers 6

    .line 183
    invoke-super {p0}, Landroid/widget/RelativeLayout;->onFinishInflate()V

    const v0, 0x7f090174

    .line 184
    invoke-virtual {p0, v0}, Landroid/widget/RelativeLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView;

    iput-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;->handlerView:Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView;

    const v0, 0x7f0900c0

    .line 185
    invoke-virtual {p0, v0}, Landroid/widget/RelativeLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;

    iput-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;->srLayout:Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;

    const v0, 0x7f0900be

    .line 186
    invoke-virtual {p0, v0}, Landroid/widget/RelativeLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;

    iput-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;->cardLayout:Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;

    .line 188
    invoke-static {}, Lcom/hozonauto/commonbase/utils/CarConfig;->isEp40OrEp36()Z

    move-result v0

    const-string v1, "zzy"

    if-eqz v0, :cond_d0

    .line 189
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;->mSpf:Landroid/content/SharedPreferences;

    iget v2, p0, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;->SR_IS_LEFT:I

    const-string v3, "splitMode"

    invoke-interface {v0, v3, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    .line 190
    iget v2, p0, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;->SR_IS_LEFT:I

    const/16 v3, 0x10

    if-ne v0, v2, :cond_73

    .line 191
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;->srLayout:Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;

    invoke-virtual {v0}, Landroid/widget/RelativeLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup$MarginLayoutParams;

    .line 192
    iput v3, v0, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I

    .line 193
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;->cardLayout:Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;

    invoke-virtual {v0}, Landroid/widget/RelativeLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup$MarginLayoutParams;

    const/16 v2, 0x3e8

    .line 194
    iput v2, v0, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I

    .line 196
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;->handlerView:Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView;

    invoke-virtual {v0}, Landroid/widget/RelativeLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup$MarginLayoutParams;

    const/16 v2, 0x3c4

    .line 197
    iput v2, v0, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I

    .line 198
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;->handlerView:Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView;

    iput v2, v0, Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView;->leftMargin:I

    .line 199
    invoke-virtual {v0}, Landroid/widget/RelativeLayout;->requestLayout()V

    const-string v0, "handleView.requestLayout1"

    .line 200
    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 202
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;->srLayout:Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;

    iput-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;->leftLayout:Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;

    .line 203
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;->cardLayout:Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;

    iput-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;->rightLayout:Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;

    goto :goto_a9

    .line 205
    :cond_73
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;->srLayout:Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;

    invoke-virtual {v0}, Landroid/widget/RelativeLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup$MarginLayoutParams;

    const/16 v2, 0x268

    .line 206
    iput v2, v0, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I

    .line 207
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;->cardLayout:Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;

    invoke-virtual {v0}, Landroid/widget/RelativeLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup$MarginLayoutParams;

    .line 208
    iput v3, v0, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I

    .line 210
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;->handlerView:Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView;

    invoke-virtual {v0}, Landroid/widget/RelativeLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup$MarginLayoutParams;

    const/16 v2, 0x244

    .line 211
    iput v2, v0, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I

    .line 212
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;->handlerView:Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView;

    iput v2, v0, Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView;->leftMargin:I

    .line 213
    invoke-virtual {v0}, Landroid/widget/RelativeLayout;->requestLayout()V

    const-string v0, "handleView.requestLayout2"

    .line 214
    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 216
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;->cardLayout:Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;

    iput-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;->leftLayout:Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;

    .line 217
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;->srLayout:Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;

    iput-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;->rightLayout:Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;

    .line 219
    :goto_a9
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;->handlerView:Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView;

    iget-object v1, p0, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;->leftLayout:Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;

    iget-object v2, p0, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;->rightLayout:Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;

    iget-object v3, p0, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;->srLayout:Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;

    iget-object v4, p0, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;->cardLayout:Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;

    invoke-virtual {v0, v1, v2, v3, v4}, Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView;->setLeftAndRightView(Landroid/view/View;Landroid/view/View;Landroid/view/View;Landroid/view/View;)V

    .line 220
    sget v0, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;->isSmallCard:I

    sget v1, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;->BIG_CARD_HANDLER_LEFT:I

    if-eq v0, v1, :cond_c2

    sget v0, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;->isSmallCard:I

    sget v1, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;->BIG_CARD_HANDLER_RIGHT:I

    if-ne v0, v1, :cond_146

    .line 222
    :cond_c2
    new-instance v0, Landroid/os/Handler;

    invoke-direct {v0}, Landroid/os/Handler;-><init>()V

    new-instance v1, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout$1;

    invoke-direct {v1, p0}, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout$1;-><init>(Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_146

    .line 274
    :cond_d0
    invoke-static {}, Lcom/hozonauto/commonbase/utils/CarConfig;->isEp32()Z

    move-result v0

    if-eqz v0, :cond_146

    .line 275
    invoke-virtual {p0}, Landroid/widget/RelativeLayout;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v2, "muitiWindowSrSize"

    invoke-static {v0, v2}, Landroid/provider/Settings$Global;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 276
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "onFinishInflate,SRSize="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 277
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_100

    const-string v0, "00"

    :cond_100
    const/4 v1, 0x1

    const/4 v2, 0x0

    .line 280
    invoke-virtual {v0, v2, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    .line 281
    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    if-ne v1, v0, :cond_146

    .line 283
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;->srLayout:Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;

    invoke-virtual {v0}, Landroid/widget/RelativeLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    invoke-virtual {p0}, Landroid/widget/RelativeLayout;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v3, 0x7f06012c

    invoke-virtual {v1, v3}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v1

    iput v1, v0, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 284
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;->cardLayout:Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;

    invoke-virtual {v0}, Landroid/widget/RelativeLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    invoke-virtual {p0}, Landroid/widget/RelativeLayout;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v3, 0x7f06121c

    invoke-virtual {v1, v3}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v1

    iput v1, v0, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 285
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;->srLayout:Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;

    invoke-virtual {v0}, Landroid/widget/RelativeLayout;->requestLayout()V

    .line 286
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;->cardLayout:Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;

    invoke-virtual {v0}, Landroid/widget/RelativeLayout;->requestLayout()V

    .line 287
    iput-boolean v2, p0, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;->srBig:Z

    :cond_146
    :goto_146
    return-void
.end method

.method public onInterceptTouchEvent(Landroid/view/MotionEvent;)Z
    .registers 5

    .line 543
    invoke-static {}, Lcom/hozonauto/commonbase/utils/CarConfig;->isEp32()Z

    move-result v0

    if-eqz v0, :cond_9

    .line 544
    iget-boolean p1, p0, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;->srSizeChanged:Z

    return p1

    .line 546
    :cond_9
    iget-boolean v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;->isActivity:Z

    if-nez v0, :cond_3c

    .line 547
    invoke-virtual {p0}, Landroid/widget/RelativeLayout;->getContext()Landroid/content/Context;

    move-result-object v0

    const/4 v1, 0x0

    const-string v2, "persist.hozon.car.activation"

    invoke-static {v0, v2, v1}, Lcom/hozonauto/commonbase/utils/SystemPropertyUtils;->getBoolean(Landroid/content/Context;Ljava/lang/String;Z)Ljava/lang/Boolean;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    iput-boolean v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;->isActivity:Z

    .line 548
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "isActivity "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;->isActivity:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "ThemeConstraintLayout"

    invoke-static {v1, v0}, Lcom/hozonauto/commonbase/log/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 549
    iget-boolean v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;->isActivity:Z

    if-nez v0, :cond_3c

    const/4 p1, 0x1

    return p1

    .line 553
    :cond_3c
    invoke-super {p0, p1}, Landroid/widget/RelativeLayout;->onInterceptTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1
.end method

.method public requestDisallowInterceptTouchEvent(Z)V
    .registers 3

    .line 559
    invoke-super {p0, p1}, Landroid/widget/RelativeLayout;->requestDisallowInterceptTouchEvent(Z)V

    .line 560
    iput-boolean p1, p0, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;->requestDisallowInterceptTouch:Z

    .line 561
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "ThemeConstraintLayout,requestDisallowInterceptTouch="

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;->requestDisallowInterceptTouch:Z

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "zzy"

    invoke-static {v0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public sendDuriedData()V
    .registers 5

    .line 526
    invoke-virtual {p0}, Landroid/widget/RelativeLayout;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/hozonauto/multiwindow/utils/DragUtil;->queryIsSrUp(Landroid/content/Context;)Z

    move-result v0

    .line 527
    iget-object v1, p0, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;->mSpf:Landroid/content/SharedPreferences;

    iget v2, p0, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;->SR_IS_LEFT:I

    const-string v3, "splitMode"

    invoke-interface {v1, v3, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v1

    iget v2, p0, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;->SR_IS_LEFT:I

    if-ne v1, v2, :cond_18

    const/4 v1, 0x1

    goto :goto_19

    :cond_18
    const/4 v1, 0x0

    .line 528
    :goto_19
    invoke-static {v0, v1}, Lcom/hozonauto/multiwindow/utils/DragUtil;->sendDragBuriedData(ZZ)V

    return-void
.end method

.method public setIsActivity(Z)V
    .registers 2

    .line 718
    iput-boolean p1, p0, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;->isActivity:Z

    return-void
.end method

.method public splitDragEnd(FFLcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;)V
    .registers 6

    .line 433
    invoke-static {}, Lcom/hozonauto/commonbase/utils/CarConfig;->isEp40OrEp36()Z

    move-result p1

    if-nez p1, :cond_7

    return-void

    .line 436
    :cond_7
    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;->dragEndAnimator:Landroid/animation/ValueAnimator;

    if-eqz p1, :cond_e

    .line 437
    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->cancel()V

    :cond_e
    const/4 p1, 0x2

    new-array p1, p1, [I

    .line 439
    fill-array-data p1, :array_3e

    invoke-static {p1}, Landroid/animation/ValueAnimator;->ofInt([I)Landroid/animation/ValueAnimator;

    move-result-object p1

    iput-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;->dragEndAnimator:Landroid/animation/ValueAnimator;

    const-wide/16 v0, 0x12c

    .line 440
    invoke-virtual {p1, v0, v1}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 441
    invoke-virtual {p3}, Landroid/widget/RelativeLayout;->getLeft()I

    move-result p1

    .line 442
    iget-object p2, p0, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;->dragEndAnimator:Landroid/animation/ValueAnimator;

    new-instance v0, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout$6;

    invoke-direct {v0, p0, p3, p1}, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout$6;-><init>(Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;I)V

    invoke-virtual {p2, v0}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 460
    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;->dragEndAnimator:Landroid/animation/ValueAnimator;

    new-instance p2, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout$7;

    invoke-direct {p2, p0, p3}, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout$7;-><init>(Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;)V

    invoke-virtual {p1, p2}, Landroid/animation/ValueAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    .line 522
    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;->dragEndAnimator:Landroid/animation/ValueAnimator;

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->start()V

    return-void

    nop

    :array_3e
    .array-data 4
        0x0
        0x1
    .end array-data
.end method

.method public splitDragStart(FFLcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;)V
    .registers 4

    .line 299
    invoke-static {}, Lcom/hozonauto/commonbase/utils/CarConfig;->isEp40OrEp36()Z

    move-result p2

    if-nez p2, :cond_7

    return-void

    .line 302
    :cond_7
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "splitDragStart,x="

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string p3, ",deltaX="

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p3, p0, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;->deltaX:F

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    const-string p3, "zzy"

    invoke-static {p3, p2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 303
    iput p1, p0, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;->x:F

    const/4 p1, 0x0

    .line 305
    iput p1, p0, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;->deltaX:F

    const/4 p1, 0x0

    .line 306
    iput p1, p0, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;->dragDirection:I

    return-void
.end method

.method public splitDragging(FFLcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;)V
    .registers 11

    .line 310
    invoke-static {}, Lcom/hozonauto/commonbase/utils/CarConfig;->isEp40OrEp36()Z

    move-result p2

    if-nez p2, :cond_7

    return-void

    .line 313
    :cond_7
    invoke-virtual {p0, p3}, Landroid/widget/RelativeLayout;->indexOfChild(Landroid/view/View;)I

    move-result p2

    const/4 v0, 0x1

    if-eq p2, v0, :cond_18

    .line 316
    invoke-virtual {p0, p3}, Landroid/widget/RelativeLayout;->detachViewFromParent(Landroid/view/View;)V

    .line 317
    invoke-virtual {p3}, Landroid/widget/RelativeLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p2

    invoke-virtual {p0, p3, v0, p2}, Landroid/widget/RelativeLayout;->attachViewToParent(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    .line 319
    :cond_18
    iget-object p2, p0, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;->leftLayout:Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;

    if-ne p3, p2, :cond_1e

    iget-object p2, p0, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;->rightLayout:Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;

    .line 320
    :cond_1e
    iget v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;->x:F

    sub-float v0, p1, v0

    iput v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;->deltaX:F

    .line 321
    invoke-virtual {p3}, Landroid/widget/RelativeLayout;->getLeft()I

    move-result v0

    int-to-float v0, v0

    .line 322
    iget v1, p0, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;->deltaX:F

    add-float/2addr v0, v1

    float-to-int v0, v0

    .line 323
    invoke-virtual {p3}, Landroid/widget/RelativeLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    check-cast v1, Landroid/view/ViewGroup$MarginLayoutParams;

    .line 324
    iput v0, v1, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I

    .line 326
    invoke-virtual {p3}, Landroid/widget/RelativeLayout;->getWidth()I

    move-result v2

    add-int/2addr v0, v2

    const/16 v2, 0x640

    if-le v0, v2, :cond_45

    .line 327
    invoke-virtual {p3}, Landroid/widget/RelativeLayout;->getWidth()I

    move-result v0

    sub-int/2addr v2, v0

    iput v2, v1, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I

    .line 329
    :cond_45
    invoke-virtual {p3}, Landroid/widget/RelativeLayout;->requestLayout()V

    .line 330
    iput p1, p0, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;->x:F

    .line 332
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;->mSpf:Landroid/content/SharedPreferences;

    iget v1, p0, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;->SR_IS_LEFT:I

    const-string v2, "splitMode"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    .line 334
    iget-object v1, p0, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;->srLayout:Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;

    const/4 v2, 0x2

    if-ne p3, v1, :cond_6a

    .line 335
    iget v1, p0, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;->SR_IS_LEFT:I

    if-ne v0, v1, :cond_65

    .line 336
    invoke-virtual {p3}, Landroid/widget/RelativeLayout;->getWidth()I

    move-result v0

    div-int/2addr v0, v2

    add-int/lit8 v0, v0, 0x10

    goto :goto_67

    :cond_65
    const/16 v0, 0x84

    .line 340
    :goto_67
    iget-object v1, p0, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;->srLayout:Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;

    goto :goto_7a

    .line 342
    :cond_6a
    iget v1, p0, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;->SR_IS_LEFT:I

    if-ne v0, v1, :cond_71

    const/16 v0, 0x2c4

    goto :goto_78

    .line 345
    :cond_71
    invoke-virtual {p3}, Landroid/widget/RelativeLayout;->getWidth()I

    move-result v0

    div-int/2addr v0, v2

    add-int/lit8 v0, v0, 0x10

    .line 347
    :goto_78
    iget-object v1, p0, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;->cardLayout:Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;

    .line 349
    :goto_7a
    iget v3, p0, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;->dragDirection:I

    iget v4, p0, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;->DRAG_DIRECTION_TO_RIGHT:I

    const-wide/16 v5, 0x12c

    if-eq v3, v4, :cond_c3

    iget-object v3, p0, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;->leftLayout:Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;

    if-ne p3, v3, :cond_c3

    invoke-virtual {v1}, Landroid/view/View;->getLeft()I

    move-result v3

    if-lt v3, v0, :cond_c3

    .line 350
    iget v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;->DRAG_DIRECTION_TO_RIGHT:I

    iput v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;->dragDirection:I

    .line 351
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;->draggingAnimator:Landroid/animation/ValueAnimator;

    if-eqz v0, :cond_97

    .line 352
    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->cancel()V

    :cond_97
    new-array v0, v2, [I

    .line 354
    fill-array-data v0, :array_10a

    invoke-static {v0}, Landroid/animation/ValueAnimator;->ofInt([I)Landroid/animation/ValueAnimator;

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;->draggingAnimator:Landroid/animation/ValueAnimator;

    .line 355
    invoke-virtual {v0, v5, v6}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 356
    invoke-virtual {p2}, Landroid/widget/RelativeLayout;->getLeft()I

    move-result v0

    .line 357
    iget-object v1, p0, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;->draggingAnimator:Landroid/animation/ValueAnimator;

    new-instance v2, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout$2;

    invoke-direct {v2, p0, p2, v0}, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout$2;-><init>(Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;I)V

    invoke-virtual {v1, v2}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 365
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;->draggingAnimator:Landroid/animation/ValueAnimator;

    new-instance v1, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout$3;

    invoke-direct {v1, p0, p2, p3, p1}, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout$3;-><init>(Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;F)V

    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    .line 388
    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;->draggingAnimator:Landroid/animation/ValueAnimator;

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->start()V

    goto :goto_109

    .line 389
    :cond_c3
    iget v3, p0, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;->dragDirection:I

    iget v4, p0, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;->DRAG_DIRECTION_TO_LEFT:I

    if-eq v3, v4, :cond_109

    iget-object v3, p0, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;->rightLayout:Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;

    if-ne p3, v3, :cond_109

    invoke-virtual {v1}, Landroid/view/View;->getLeft()I

    move-result v1

    if-gt v1, v0, :cond_109

    .line 390
    iget v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;->DRAG_DIRECTION_TO_LEFT:I

    iput v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;->dragDirection:I

    .line 391
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;->draggingAnimator:Landroid/animation/ValueAnimator;

    if-eqz v0, :cond_de

    .line 392
    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->cancel()V

    :cond_de
    new-array v0, v2, [I

    .line 394
    fill-array-data v0, :array_112

    invoke-static {v0}, Landroid/animation/ValueAnimator;->ofInt([I)Landroid/animation/ValueAnimator;

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;->draggingAnimator:Landroid/animation/ValueAnimator;

    .line 395
    invoke-virtual {v0, v5, v6}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 396
    invoke-virtual {p2}, Landroid/widget/RelativeLayout;->getLeft()I

    move-result v0

    .line 397
    iget-object v1, p0, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;->draggingAnimator:Landroid/animation/ValueAnimator;

    new-instance v2, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout$4;

    invoke-direct {v2, p0, p2, p3, v0}, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout$4;-><init>(Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;I)V

    invoke-virtual {v1, v2}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 405
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;->draggingAnimator:Landroid/animation/ValueAnimator;

    new-instance v1, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout$5;

    invoke-direct {v1, p0, p3, p2, p1}, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout$5;-><init>(Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;F)V

    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    .line 428
    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;->draggingAnimator:Landroid/animation/ValueAnimator;

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->start()V

    :cond_109
    :goto_109
    return-void

    :array_10a
    .array-data 4
        0x0
        0x1
    .end array-data

    :array_112
    .array-data 4
        0x0
        0x1
    .end array-data
.end method

.method public updateCardAnimator(Lcom/hozonauto/commonbase/bean/AutoChangeCardSizeBean;)V
    .registers 5
    .annotation runtime Lorg/greenrobot/eventbus/Subscribe;
        threadMode = .enum Lorg/greenrobot/eventbus/ThreadMode;->MAIN:Lorg/greenrobot/eventbus/ThreadMode;
    .end annotation

    .line 121
    iget-boolean p1, p1, Lcom/hozonauto/commonbase/bean/AutoChangeCardSizeBean;->toBig:Z

    const/4 v0, 0x0

    if-eqz p1, :cond_28

    .line 122
    iget-boolean p1, p0, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;->srBig:Z

    if-nez p1, :cond_4a

    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;->srLayout:Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;

    invoke-virtual {p1}, Landroid/widget/RelativeLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p1

    iget p1, p1, Landroid/view/ViewGroup$LayoutParams;->height:I

    invoke-virtual {p0}, Landroid/widget/RelativeLayout;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f06012c

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v1

    if-ne p1, v1, :cond_4a

    .line 123
    iput-boolean v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;->srSizeChanged:Z

    .line 124
    invoke-direct {p0}, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;->animteChangeSize()V

    goto :goto_4a

    .line 127
    :cond_28
    iget-boolean p1, p0, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;->srBig:Z

    if-eqz p1, :cond_4a

    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;->srLayout:Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;

    invoke-virtual {p1}, Landroid/widget/RelativeLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p1

    iget p1, p1, Landroid/view/ViewGroup$LayoutParams;->height:I

    invoke-virtual {p0}, Landroid/widget/RelativeLayout;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f06121c

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v1

    if-ne p1, v1, :cond_4a

    .line 128
    iput-boolean v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;->srSizeChanged:Z

    .line 129
    invoke-direct {p0}, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;->animteChangeSize()V

    :cond_4a
    :goto_4a
    return-void
.end method
